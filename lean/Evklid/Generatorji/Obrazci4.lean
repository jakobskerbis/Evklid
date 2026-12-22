/-
Obrazci generatorjev nalog, četrti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci3.lean. Tu: algebra, enačbe in sistemi, koreni, funkcije in grafi, sinusoida,
limite, odvod, integral in diferencialne enačbe; teorija števil, neenakosti, polinomi in finančna matematika so v
Obrazci5.lean. Dogovori zapisa so v Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: realna števila (ℝ). Kot v stopinjah je zapisan v radianih (180° = π, 360° = 2π, 90° = π/2).
Šolski pomen pojmov: n-ti koren pri lihem n je edina realna rešitev xⁿ = a (obstoj in enoličnost sta dokazana), pri
sodem n in a ≥ 0 je a^(1/n); »∫ f dx = F + C« pomeni, da je F primitivna in da je vsaka primitivna F + C; aritmetična
sredina je x̄ = (∑xᵢ)/n, varianca σ² = (1/n)∑(xᵢ − x̄)²; verjetnost je poljubna verjetnostna mera (Mathlib), pri
klasični verjetnosti enakomerna mera na končni množici; pogojna verjetnost je P(B | A) = P(A ∩ B)/P(A).
Šolski pogoji so izpuščeni tam, kjer izrek velja tudi brez njih (izrek je le močnejši).
Ni v Leanu: definicije (aⁿ kot produkt n faktorjev, tan = sin/cos, pretvorba stopinj v radiane, sredinski kot tortnega
diagrama α = k/N · 360°, komplementarni kot, presek rešitev sistema, definicijsko območje korena, razdelitev anuitete
na obresti in razdolžnino, D_k = D_{k−1} − R_k, relativna napaka, zveznost kot lim = f(c), tangenta s k = f'(x₀),
premik (x, y) ↦ (x + p, y + q)), arccot in arccsc (Mathlib ju nima), Ceva, Menelaj, Mantel, število nalog SSA.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci4

open Real Filter Topology MeasureTheory ProbabilityTheory Polynomial

/-! ## Algebra in ulomki -/

/-- Razmerje se ne spremeni, če oba člena delimo z istim k ≠ 0. Razmerje a : b je količnik a/b (v šoli b ≠ 0; pri b = 0
sta v Leanu obe strani 0, ker je x/0 = 0).
obrazec: »a : b = (a : k) : (b : k)« -/
theorem krajsanje_razmerja (a b k : ℝ) (hk : k ≠ 0) : a / b = (a / k) / (b / k) := by
  rw [div_div_div_cancel_right₀ hk]

/-- Del celote: n/d od X je (n/d) · X.
obrazec: »\dfrac{n}{d} \text{ od } X = X : d \cdot n«
obrazec: »\dfrac{n}{d} \text{ od } X = \dfrac{X}{d} \cdot n« -/
theorem del_celote (n d X : ℝ) : n / d * X = X / d * n := by ring

/-- Vsota in razlika na kvadrat (obe izbiri predznaka).
obrazec: »(x \pm a)^2 = x^2 \pm 2ax + a^2«
obrazec: »(u \pm v)^2 = u^2 \pm 2uv + v^2« -/
theorem kvadrat_pm (x a : ℝ) : (x + a) ^ 2 = x ^ 2 + 2 * a * x + a ^ 2 ∧ (x - a) ^ 2 = x ^ 2 - 2 * a * x + a ^ 2 :=
  ⟨by ring, by ring⟩

/-- Produkt monomov.
obrazec: »a x^m \cdot b x^n = ab\,x^{m + n}« -/
theorem produkt_monomov (a b x : ℝ) (m n : ℕ) : a * x ^ m * (b * x ^ n) = a * b * x ^ (m + n) := by ring

/-- Vsota lihih potenc (n lih): a^n + b^n = (a + b)(a^{n−1} − a^{n−2}b + … + b^{n−1}), v vsakem komutativnem kolobarju.
obrazec: »a^n + b^n = (a + b)(a^{n-1} - a^{n-2}b + \ldots + b^{n-1}),\ n \text{ lih}« -/
theorem vsota_lihih_potenc {R : Type*} [CommRing R] (a b : R) (n : ℕ) (hn : Odd n) :
    a ^ n + b ^ n = (a + b) * ∑ i ∈ Finset.range n, (-1) ^ i * a ^ (n - 1 - i) * b ^ i := by
  have h := geom_sum₂_mul (-b) a n
  rw [hn.neg_pow] at h
  have e : ∑ i ∈ Finset.range n, (-1) ^ i * a ^ (n - 1 - i) * b ^ i =
      ∑ i ∈ Finset.range n, (-b) ^ i * a ^ (n - 1 - i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [neg_pow]
    ring
  rw [e]
  linear_combination h

/-- Ulomek je pozitiven natanko tedaj, ko sta števec in imenovalec istega predznaka.
obrazec: »\frac{p}{q} > 0 \iff p, q \text{ istega predznaka}« -/
theorem pozitiven_ulomek (p q : ℝ) : p / q > 0 ↔ (0 < p ∧ 0 < q) ∨ (p < 0 ∧ q < 0) := div_pos_iff

/-- Pravila predznakov pri množenju.
obrazec: »(-) \cdot (-) = (+),\quad (-) \cdot (+) = (-)« -/
theorem pravila_predznakov (a b : ℝ) : (a < 0 → b < 0 → 0 < a * b) ∧ (a < 0 → 0 < b → a * b < 0) :=
  ⟨fun ha hb => mul_pos_of_neg_of_neg ha hb, fun ha hb => mul_neg_of_neg_of_pos ha hb⟩

/-- Med racionalnima številoma p < q leži racionalno število (p + q)/2.
obrazec: »s = \dfrac{p + q}{2}« -/
theorem sredina_med (p q : ℚ) (h : p < q) : p < (p + q) / 2 ∧ (p + q) / 2 < q := ⟨by linarith, by linarith⟩

/-- Ulomljeni izraz zmanjšan za c (q ≠ 0).
obrazec: »\dfrac{p(x)}{q(x)} - c = \dfrac{p(x) - c\,q(x)}{q(x)}« -/
theorem ulomek_minus_c (p q c : ℝ) (hq : q ≠ 0) : p / q - c = (p - c * q) / q := by
  field_simp

/-- Razcep na parcialne ulomke pri različnih ničlah x₁ ≠ x₂ imenovalca.
obrazec: »\dfrac{px + q}{(x - x_1)(x - x_2)} = \dfrac{A}{x - x_1} + \dfrac{B}{x - x_2}« -/
theorem parcialni_ulomki (p q x₁ x₂ : ℝ) (h : x₁ ≠ x₂) :
    ∃ A B : ℝ, ∀ x, x ≠ x₁ → x ≠ x₂ → (p * x + q) / ((x - x₁) * (x - x₂)) = A / (x - x₁) + B / (x - x₂) := by
  have h' : x₁ - x₂ ≠ 0 := sub_ne_zero.2 h
  refine ⟨(p * x₁ + q) / (x₁ - x₂), (p * x₂ + q) / (x₂ - x₁), fun x hx1 hx2 => ?_⟩
  have e1 : x - x₁ ≠ 0 := sub_ne_zero.2 hx1
  have e2 : x - x₂ ≠ 0 := sub_ne_zero.2 hx2
  have e3 : x₂ - x₁ ≠ 0 := sub_ne_zero.2 h.symm
  field_simp
  ring

/-! ## Enačbe -/

/-- Število realnih rešitev kvadratne enačbe ax² + bx + c = 0 (a ≠ 0) glede na diskriminanto D = b² − 4ac.
obrazec: »D > 0: 2,\ D = 0: 1,\ D < 0: 0 \text{ realnih rešitev}« -/
theorem stevilo_resitev (a b c : ℝ) (ha : a ≠ 0) :
    (0 < b ^ 2 - 4 * a * c → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 2) ∧
    (b ^ 2 - 4 * a * c = 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 1) ∧
    (b ^ 2 - 4 * a * c < 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0} = ∅) := by
  have hx : ∀ x : ℝ, a * x ^ 2 + b * x + c = a * (x * x) + b * x + c := fun x => by ring
  have h2a : 2 * a ≠ 0 := mul_ne_zero two_ne_zero ha
  refine ⟨fun hD => ?_, fun hD => ?_, fun hD => ?_⟩
  · have hs : discrim a b c = √(b ^ 2 - 4 * a * c) * √(b ^ 2 - 4 * a * c) := by
      rw [Real.mul_self_sqrt hD.le, discrim]
    have e : {x : ℝ | a * x ^ 2 + b * x + c = 0} =
        {(-b + √(b ^ 2 - 4 * a * c)) / (2 * a), (-b - √(b ^ 2 - 4 * a * c)) / (2 * a)} := by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, hx]
      exact quadratic_eq_zero_iff ha hs x
    rw [e, Set.ncard_pair]
    intro h
    rw [div_left_inj₀ h2a] at h
    have := Real.sqrt_pos.2 hD
    linarith
  · have e : {x : ℝ | a * x ^ 2 + b * x + c = 0} = {-b / (2 * a)} := by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, hx]
      exact quadratic_eq_zero_iff_of_discrim_eq_zero ha (by rw [discrim]; linarith) x
    rw [e, Set.ncard_singleton]
  · refine Set.eq_empty_iff_forall_notMem.2 fun x h => ?_
    simp only [Set.mem_ofPred_eq, hx] at h
    refine quadratic_ne_zero_of_discrim_ne_sq (fun s hs => ?_) x h
    rw [discrim] at hs
    nlinarith [sq_nonneg s]

/-- Linearna enačba ax = b z a ≠ 0 ima natanko eno rešitev.
obrazec: »a \ne 0: \text{ ena rešitev}« -/
theorem linearna_ena_resitev (a b : ℝ) (ha : a ≠ 0) : ∃! x : ℝ, a * x = b :=
  ⟨b / a, by field_simp, fun y hy => by rw [← hy]; field_simp⟩

/-- Ploščina trapeza, izražena na osnovnico c (v ≠ 0).
obrazec: »S = \dfrac{(a + c)\,v}{2} \;\Rightarrow\; c = \dfrac{2S}{v} - a« -/
theorem trapez_osnovnica (S a c v : ℝ) (hv : v ≠ 0) (h : S = (a + c) * v / 2) : c = 2 * S / v - a := by
  rw [h]
  field_simp
  ring

/-- Čas iz poti in hitrosti (v ≠ 0).
iz: »v = \dfrac{s}{t}«
obrazec: »t = \dfrac{s}{v}« -/
theorem cas_iz_hitrosti (s v t : ℝ) (hv : v ≠ 0) (h : v = s / t) : t = s / v := by
  have ht : t ≠ 0 := by rintro rfl; simp at h; exact hv h
  have hs : s ≠ 0 := by rintro rfl; simp at h; exact hv h
  rw [h]
  field_simp

/-- Sistem dveh linearnih enačb a₁x + b₁y = c₁, a₂x + b₂y = c₂ z neničelnimi koeficienti: število rešitev glede na
razmerja koeficientov. Pri c₁ = c₂ = 0 (razmerje 0/0) šteje sistem s sorazmernima a, b za »neskončno rešitev«; pri
»ni rešitve« je vsaj en c neničeln.
obrazec: »\dfrac{a_1}{a_2} \ne \dfrac{b_1}{b_2}: \text{ ena rešitev}«
obrazec: »\dfrac{a_1}{a_2} = \dfrac{b_1}{b_2} \ne \dfrac{c_1}{c_2}: \text{ ni rešitve}«
obrazec: »\dfrac{a_1}{a_2} = \dfrac{b_1}{b_2} = \dfrac{c_1}{c_2}: \text{ neskončno rešitev}« -/
theorem sistem_dveh_enacb (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (ha₂ : a₂ ≠ 0) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) :
    (a₁ / a₂ ≠ b₁ / b₂ → ∃! p : ℝ × ℝ, a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂) ∧
    (c₁ ≠ 0 ∨ c₂ ≠ 0 → a₁ / a₂ = b₁ / b₂ → b₁ / b₂ ≠ c₁ / c₂ →
      {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂} = ∅) ∧
    (a₁ / a₂ = b₁ / b₂ → b₁ / b₂ = c₁ / c₂ ∨ c₁ = 0 ∧ c₂ = 0 →
      {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂}.Infinite) := by
  refine ⟨fun h => ?_, fun hc0 h hc => ?_, fun h hc => ?_⟩
  · have hD : a₁ * b₂ - a₂ * b₁ ≠ 0 := by
      intro hD
      exact h ((div_eq_div_iff ha₂ hb₂).2 (by linarith))
    refine ⟨((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁), (a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁)),
      ⟨?_, ?_⟩, ?_⟩
    · change a₁ * (_ / _) + b₁ * (_ / _) = c₁
      rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]
      ring
    · change a₂ * (_ / _) + b₂ * (_ / _) = c₂
      rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]
      ring
    · rintro ⟨x, y⟩ ⟨h1, h2⟩
      refine Prod.ext ?_ ?_
      · change x = _
        rw [eq_div_iff hD]
        linear_combination b₂ * h1 - b₁ * h2
      · change y = _
        rw [eq_div_iff hD]
        linear_combination a₁ * h2 - a₂ * h1
  · have h' := (div_eq_div_iff ha₂ hb₂).1 h
    refine Set.eq_empty_iff_forall_notMem.2 fun ⟨x, y⟩ ⟨h1, h2⟩ => hc ?_
    rcases eq_or_ne c₂ 0 with rfl | hc₂
    · exfalso
      apply hc0.resolve_right (by simp)
      have e : b₂ * (a₁ * x + b₁ * y) = b₁ * (a₂ * x + b₂ * y) := by linear_combination x * h'
      rw [h1, h2, mul_zero] at e
      exact (mul_eq_zero.1 e).resolve_left hb₂
    · rw [div_eq_div_iff hb₂ hc₂, ← h1, ← h2]
      linear_combination (-x) * h'
  · have h' := (div_eq_div_iff ha₂ hb₂).1 h
    have hc' : b₁ * c₂ = c₁ * b₂ := by
      rcases hc with hc | ⟨rfl, rfl⟩
      · have hc₂ : c₂ ≠ 0 := by
          rintro rfl
          rw [div_zero, div_eq_zero_iff] at hc
          exact hc.elim hb₁ hb₂
        exact (div_eq_div_iff hb₂ hc₂).1 hc
      · ring
    refine Set.infinite_of_injective_forall_mem (f := fun x : ℝ => (x, (c₁ - a₁ * x) / b₁)) ?_ ?_
    · intro x y hxy
      exact (Prod.mk.inj hxy).1
    · intro x
      have e : b₁ * ((c₁ - a₁ * x) / b₁) = c₁ - a₁ * x := by field_simp
      refine ⟨by linear_combination e, ?_⟩
      apply mul_left_cancel₀ hb₁
      linear_combination b₂ * e + (-x) * h' - hc'

/-- Isti izrek z razmerji a₂ : a₁ (vrstni red enačb ne spremeni množice rešitev).
obrazec: »\frac{a_2}{a_1} = \frac{b_2}{b_1} = \frac{c_2}{c_1} \Rightarrow \text{neskončno rešitev}«
obrazec: »\frac{a_2}{a_1} = \frac{b_2}{b_1} \ne \frac{c_2}{c_1} \Rightarrow \text{ni rešitve}« -/
theorem sistem_dveh_enacb' (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (ha₁ : a₁ ≠ 0) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) :
    (c₂ ≠ 0 ∨ c₁ ≠ 0 → a₂ / a₁ = b₂ / b₁ → b₂ / b₁ ≠ c₂ / c₁ → {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂} = ∅) ∧
    (a₂ / a₁ = b₂ / b₁ → b₂ / b₁ = c₂ / c₁ ∨ c₂ = 0 ∧ c₁ = 0 →
      {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂}.Infinite) := by
  have e : {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂} =
      {p : ℝ × ℝ | a₂ * p.1 + b₂ * p.2 = c₂ ∧ a₁ * p.1 + b₁ * p.2 = c₁} := Set.ext fun _ => And.comm
  rw [e]
  have s := sistem_dveh_enacb a₂ b₂ c₂ a₁ b₁ c₁ ha₁ hb₂ hb₁
  exact ⟨s.2.1, s.2.2⟩

/-- Sistem dveh linearnih enačb brez pogojev na koeficiente: natanko ena rešitev ⇔ determinanta
D = a₁b₂ − a₂b₁ ≠ 0. Pri D = 0 in b₁c₂ ≠ b₂c₁ (ali a₁c₂ ≠ a₂c₁) rešitve ni; pri D = 0, b₁c₂ = b₂c₁ in b₁ ≠ 0 je
rešitev neskončno (navzkrižna oblika razmerij, brez deljenja z 0). -/
theorem sistem_determinanta (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) :
    (a₁ * b₂ - a₂ * b₁ ≠ 0 ↔ ∃! p : ℝ × ℝ, a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂) ∧
    (a₁ * b₂ = a₂ * b₁ → (b₁ * c₂ ≠ b₂ * c₁ ∨ a₁ * c₂ ≠ a₂ * c₁) →
      {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂} = ∅) ∧
    (b₁ ≠ 0 → a₁ * b₂ = a₂ * b₁ → b₁ * c₂ = b₂ * c₁ →
      {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂}.Infinite) := by
  refine ⟨⟨fun hD => ?_, fun hu => ?_⟩, fun hD hc => ?_, fun hb₁ hD hc => ?_⟩
  · refine ⟨((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁), (a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁)),
      ⟨?_, ?_⟩, ?_⟩
    · change a₁ * (_ / _) + b₁ * (_ / _) = c₁
      rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]
      ring
    · change a₂ * (_ / _) + b₂ * (_ / _) = c₂
      rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]
      ring
    · rintro ⟨x, y⟩ ⟨h1, h2⟩
      refine Prod.ext ?_ ?_
      · change x = _
        rw [eq_div_iff hD]
        linear_combination b₂ * h1 - b₁ * h2
      · change y = _
        rw [eq_div_iff hD]
        linear_combination a₁ * h2 - a₂ * h1
  · intro hD
    obtain ⟨⟨x, y⟩, ⟨h1, h2⟩, huniq⟩ := hu
    -- neničeln vektor jedra (u, w): a₁u + b₁w = 0, a₂u + b₂w = 0
    obtain ⟨u, w, hne, k1, k2⟩ : ∃ u w : ℝ, (u, w) ≠ (0, 0) ∧ a₁ * u + b₁ * w = 0 ∧ a₂ * u + b₂ * w = 0 := by
      by_cases h₁ : a₁ = 0 ∧ b₁ = 0
      · by_cases h₂ : a₂ = 0 ∧ b₂ = 0
        · exact ⟨1, 0, by simp, by simp [h₁.1, h₁.2], by simp [h₂.1, h₂.2]⟩
        · refine ⟨-b₂, a₂, fun h => h₂ ?_, by simp [h₁.1, h₁.2], by ring⟩
          simp only [Prod.mk.injEq, neg_eq_zero] at h
          exact ⟨h.2, h.1⟩
      · refine ⟨-b₁, a₁, fun h => h₁ ?_, by ring, by linear_combination hD⟩
        simp only [Prod.mk.injEq, neg_eq_zero] at h
        exact ⟨h.2, h.1⟩
    have e := huniq (x + u, y + w) ⟨by simp only; linear_combination h1 + k1, by simp only; linear_combination h2 + k2⟩
    apply hne
    have := congrArg Prod.fst e
    have := congrArg Prod.snd e
    simp only at *
    exact Prod.ext (by simp; linarith) (by simp; linarith)
  · refine Set.eq_empty_iff_forall_notMem.2 fun ⟨x, y⟩ ⟨h1, h2⟩ => ?_
    simp only at h1 h2
    rcases hc with hc | hc
    · exact hc (by linear_combination b₂ * h1 - b₁ * h2 - x * hD)
    · exact hc (by linear_combination a₂ * h1 - a₁ * h2 + y * hD)
  · refine Set.infinite_of_injective_forall_mem (f := fun x : ℝ => (x, (c₁ - a₁ * x) / b₁)) ?_ ?_
    · intro x y hxy
      exact (Prod.mk.inj hxy).1
    · intro x
      have e : b₁ * ((c₁ - a₁ * x) / b₁) = c₁ - a₁ * x := by field_simp
      refine ⟨by simp only; linear_combination e, ?_⟩
      simp only
      apply mul_left_cancel₀ hb₁
      linear_combination b₂ * e + (-x) * hD - hc

/-! ## Koreni -/

/-- Pri lihem n ima xⁿ = a natanko eno realno rešitev (to je ⁿ√a); ⁿ√(aⁿ) = a.
obrazec: »n \text{ lih: } x^n = a \Rightarrow x = \sqrt[n]{a}«
obrazec: »n \text{ lih: } x = \sqrt[n]{a}«
obrazec: »y^n = c \Rightarrow y = \sqrt[n]{c} \ (n \text{ lih})«
obrazec: »\sqrt[n]{a^n} = a \ (n \text{ lih})« -/
theorem lihi_koren (n : ℕ) (hn : Odd n) (a : ℝ) : (∃! x : ℝ, x ^ n = a) ∧ ∀ y : ℝ, y ^ n = a ^ n → y = a := by
  have hinj := hn.strictMono_pow (R := ℝ) |>.injective
  have hn0 : n ≠ 0 := by rintro rfl; exact (Nat.not_odd_zero hn)
  refine ⟨?_, fun y hy => hinj hy⟩
  rcases le_or_gt 0 a with ha | ha
  · exact ⟨a ^ ((n : ℝ)⁻¹), Real.rpow_inv_natCast_pow ha hn0, fun y hy =>
      hinj (by simp only; rw [hy, Real.rpow_inv_natCast_pow ha hn0])⟩
  · have h : (-(-a) ^ ((n : ℝ)⁻¹)) ^ n = a := by
      rw [hn.neg_pow, Real.rpow_inv_natCast_pow (by linarith) hn0, neg_neg]
    exact ⟨_, h, fun y hy => hinj (by simp only; rw [hy, h])⟩

/-- Pri sodem n: (aⁿ)^(1/n) = |a|; pri lihem je ⁿ√(aⁿ) = a (edina rešitev yⁿ = aⁿ).
obrazec: »\sqrt[n]{a^n} = |a| \ (n \text{ sod}), \quad \sqrt[n]{a^n} = a \ (n \text{ lih})« -/
theorem koren_potence (n : ℕ) (a : ℝ) :
    (Even n → n ≠ 0 → (a ^ n) ^ (1 / (n : ℝ)) = |a|) ∧ (Odd n → ∀ y : ℝ, y ^ n = a ^ n → y = a) := by
  refine ⟨fun hn hn0 => ?_, fun hn => (lihi_koren n hn a).2⟩
  rw [← hn.pow_abs, one_div, Real.pow_rpow_inv_natCast (abs_nonneg a) hn0]

/-- Pri sodem n ≠ 0: za a > 0 sta rešitvi xⁿ = a natanko ±a^(1/n), za a < 0 rešitve ni, za a = 0 je edina rešitev 0.
obrazec: »n \text{ sod},\ a > 0: x = \pm\sqrt[n]{a}«
obrazec: »n \text{ sod},\ a > 0: x^n = a \Rightarrow x = \pm\sqrt[n]{a}«
obrazec: »n \text{ sod},\ a < 0: \text{ni rešitev}« -/
theorem sodi_koren (n : ℕ) (hn : Even n) (hn0 : n ≠ 0) (a x : ℝ) :
    (0 < a → (x ^ n = a ↔ x = a ^ (1 / (n : ℝ)) ∨ x = -a ^ (1 / (n : ℝ)))) ∧ (a < 0 → x ^ n ≠ a) ∧
    (a = 0 → (x ^ n = a ↔ x = 0)) := by
  refine ⟨fun ha => ?_, fun ha h => ?_, fun ha => by rw [ha, pow_eq_zero_iff hn0]⟩
  · have hr : 0 ≤ a ^ (1 / (n : ℝ)) := Real.rpow_nonneg ha.le _
    have hrn : (a ^ (1 / (n : ℝ))) ^ n = a := by rw [one_div, Real.rpow_inv_natCast_pow ha.le hn0]
    rw [← abs_eq hr, ← hn.pow_abs, ← pow_left_inj₀ (abs_nonneg x) hr hn0, hrn]
  · have := hn.pow_nonneg x
    linarith

/-- Kubični koren: če je c realni kubični koren A (edina rešitev x³ = A, `lihi_koren`), je A = c³; za A ≥ 0 je
∛A = A^(1/3).
obrazec: »\sqrt[3]{A} = c \Rightarrow A = c^3«
obrazec: »\sqrt[3]{u} = q \Rightarrow u = q^3« -/
theorem kubicni_koren (A c : ℝ) :
    ((∀ x : ℝ, x ^ 3 = A → x = c) → A = c ^ 3) ∧ (0 ≤ A → A ^ (1 / 3 : ℝ) = c → A = c ^ 3) := by
  refine ⟨fun h => ?_, fun hA h => ?_⟩
  · obtain ⟨x, hx, -⟩ := (lihi_koren 3 (by decide) A).1
    rw [← h x hx, hx]
  · rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hA]
    norm_num

/-- Rob kocke iz prostornine V = a³ (a ≥ 0).
obrazec: »a = \sqrt[3]{V}« -/
theorem rob_kocke (a V : ℝ) (ha : 0 ≤ a) (h : V = a ^ 3) : a = V ^ (1 / 3 : ℝ) := by
  rw [h, ← Real.rpow_natCast, ← Real.rpow_mul ha]
  norm_num

/-- Korenska enačba: √A = B (A ≥ 0) natanko tedaj, ko je B ≥ 0 in A = B².
obrazec: »\sqrt{A} = B:\ A \ge 0,\ B \ge 0« -/
theorem korenska_pogoja (A B : ℝ) (hA : 0 ≤ A) : √A = B ↔ 0 ≤ B ∧ A = B ^ 2 := by
  constructor
  · rintro rfl
    exact ⟨Real.sqrt_nonneg A, (Real.sq_sqrt hA).symm⟩
  · rintro ⟨hB, rfl⟩
    exact Real.sqrt_sq hB

/-- Med zaporednima kvadratoma (a ≥ 0).
obrazec: »a^2 < n < (a + 1)^2 \;\Rightarrow\; a < \sqrt{n} < a + 1« -/
theorem koren_med_kvadratoma (a n : ℝ) (ha : 0 ≤ a) (h1 : a ^ 2 < n) (h2 : n < (a + 1) ^ 2) :
    a < √n ∧ √n < a + 1 :=
  ⟨(Real.lt_sqrt ha).2 h1, (Real.sqrt_lt' (by linarith)).2 h2⟩

/-- Potence korenov (a, b ≥ 0; ∛ je a^(1/3), kar je v Leanu realni kubični koren le za a ≥ 0).
obrazec: »\left(\sqrt[3]{a}\right)^6 = a^2, \quad \left(\sqrt{b}\right)^6 = b^3«
pogoj: »a \ge 0« -/
theorem potenci_korenov (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : (a ^ (1 / 3 : ℝ)) ^ 6 = a ^ 2 ∧ (√b) ^ 6 = b ^ 3 := by
  constructor
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha]
    norm_num
  · rw [show (6 : ℕ) = 2 * 3 from rfl, pow_mul, Real.sq_sqrt hb]

/-- Produkt kubičnih korenov (b ≥ 0; ∛ je b^(1/3), kar je v Leanu realni kubični koren le za b ≥ 0).
obrazec: »\sqrt[3]{b} \cdot \sqrt[3]{b^2} = \sqrt[3]{b^3} = b«
pogoj: »b \ge 0« -/
theorem produkt_kubicnih (b : ℝ) (hb : 0 ≤ b) :
    b ^ (1 / 3 : ℝ) * (b ^ 2) ^ (1 / 3 : ℝ) = (b ^ 3) ^ (1 / 3 : ℝ) ∧ (b ^ 3) ^ (1 / 3 : ℝ) = b := by
  have e : (b ^ 3) ^ (1 / 3 : ℝ) = b := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hb]
    norm_num
  refine ⟨?_, e⟩
  rw [← Real.mul_rpow hb (by positivity), ← pow_succ']

/-- Potenca negativnega števila.
obrazec: »(-a)^{n} = a^{n} \text{ za sodi } n«
obrazec: »(-a)^{n} = -a^{n} \text{ za lihi } n« -/
theorem potenca_negativnega (a : ℝ) (n : ℕ) : (Even n → (-a) ^ n = a ^ n) ∧ (Odd n → (-a) ^ n = -a ^ n) :=
  ⟨fun h => h.neg_pow a, fun h => h.neg_pow a⟩

/-- obrazec: »A \cdot B = 0 \iff A = 0 \text{ ali } B = 0« -/
theorem produkt_enak_nic (A B : ℝ) : A * B = 0 ↔ A = 0 ∨ B = 0 := mul_eq_zero

/-- Ulomek (definiran le pri B ≠ 0) je enak 0 natanko tedaj, ko je števec 0.
obrazec: »\dfrac{A}{B} = 0 \iff A = 0 \text{ in } B \ne 0« -/
theorem ulomek_nic (A B : ℝ) : (B ≠ 0 ∧ A / B = 0) ↔ (A = 0 ∧ B ≠ 0) := by
  constructor
  · rintro ⟨hB, h⟩
    exact ⟨(div_eq_zero_iff.1 h).resolve_right hB, hB⟩
  · rintro ⟨rfl, hB⟩
    exact ⟨hB, zero_div B⟩

/-- Rešitve ulomljene enačbe so rešitve enačbe brez imenovalca, kjer je imenovalec ≠ 0.
obrazec: »\dfrac{p(x)}{q(x)} = k \iff p(x) = k\,q(x),\ q(x) \ne 0«
obrazec: »\dfrac{p(x)}{q(x)} = \dfrac{r(x)}{q(x)} \iff p(x) = r(x),\ q(x) \ne 0« -/
theorem ulomljena_enacba (p q r : ℝ → ℝ) (k : ℝ) :
    {x | q x ≠ 0 ∧ p x / q x = k} = {x | p x = k * q x ∧ q x ≠ 0} ∧
    {x | q x ≠ 0 ∧ p x / q x = r x / q x} = {x | p x = r x ∧ q x ≠ 0} := by
  constructor <;> ext x <;> simp only [Set.mem_ofPred_eq] <;> constructor
  · rintro ⟨hq, h⟩; exact ⟨(div_eq_iff hq).1 h, hq⟩
  · rintro ⟨h, hq⟩; exact ⟨hq, (div_eq_iff hq).2 h⟩
  · rintro ⟨hq, h⟩; exact ⟨(div_left_inj₀ hq).1 h, hq⟩
  · rintro ⟨h, hq⟩; exact ⟨hq, by rw [h]⟩

/-- obrazec: »(x - q)^2 > 0 \text{ za } x \ne q« -/
theorem kvadrat_pozitiven (x q : ℝ) (h : x ≠ q) : (x - q) ^ 2 > 0 := by
  have : x - q ≠ 0 := sub_ne_zero.2 h
  positivity

/-- Eksponentna funkcija z osnovo a > 0 je pozitivna.
obrazec: »a^x > 0 \ \text{za vsak } x« -/
theorem eksponentna_pozitivna (a : ℝ) (ha : 0 < a) (x : ℝ) : a ^ x > 0 := Real.rpow_pos_of_pos ha x

/-! ## Kompleksna števila in vektorji v koordinatah -/

/-- obrazec: »\overline{a + bi} = a - bi« -/
theorem konjugirano (a b : ℝ) : (starRingEnd ℂ) (a + b * Complex.I) = a - b * Complex.I := by
  simp [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
  ring

/-- obrazec: »-\overline{a + bi} = -a + bi« -/
theorem minus_konjugirano (a b : ℝ) : -(starRingEnd ℂ) (a + b * Complex.I) = -a + b * Complex.I := by
  rw [konjugirano]
  ring

/-- Razdalja točk z₁ = (x₁, y₁), z₂ = (x₂, y₂) v ravnini je |z₁ − z₂|.
obrazec: »d = |z_1 - z_2|« -/
theorem razdalja_kompleksnih (z₁ z₂ : ℂ) :
    √((z₁.re - z₂.re) ^ 2 + (z₁.im - z₂.im) ^ 2) = ‖z₁ - z₂‖ := by
  rw [← Complex.dist_eq, Complex.dist_eq_re_im]

/-- Linearna kombinacija vektorjev po komponentah (v ℝⁿ).
obrazec: »k\vec a + l\vec b = (k a_1 + l b_1,\ k a_2 + l b_2,\ \ldots)« -/
theorem linearna_kombinacija {n : ℕ} (k l : ℝ) (a b : Fin n → ℝ) (i : Fin n) :
    (k • a + l • b) i = k * a i + l * b i := by
  simp

/-- Vektor med točkama v koordinatah.
obrazec: »\vec{AB} = (b_1 - a_1, b_2 - a_2, b_3 - a_3)« -/
theorem vektor_med_tockama (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    !₂[b₁, b₂, b₃] - !₂[a₁, a₂, a₃] = !₂[b₁ - a₁, b₂ - a₂, b₃ - a₃] := by
  ext i
  fin_cases i <;> simp

/-- Delo kot skalarni produkt v ravnini.
obrazec: »W = \vec F \cdot \vec s = F_x s_x + F_y s_y« -/
theorem delo_skalarni (F_x F_y s_x s_y : ℝ) : inner ℝ !₂[F_x, F_y] !₂[s_x, s_y] = F_x * s_x + F_y * s_y := by
  rw [EuclideanSpace.inner_toLp_toLp]
  simp [dotProduct, Fin.sum_univ_two]
  ring

/-- Paralelogram ABCD (AB = DC kot vektorja): AD = BC in D = A + C − B.
obrazec: »\vec{AD} = \vec{BC}«
obrazec: »D = A + C - B« -/
theorem paralelogram_vektorji {V : Type*} [AddCommGroup V] (A B C D : V) (h : B - A = C - D) :
    D - A = C - B ∧ D = A + C - B := by
  constructor
  · rw [← sub_eq_zero] at h ⊢
    rw [← h]
    abel
  · rw [← sub_eq_zero] at h ⊢
    rw [← h]
    abel

/-! ## Funkcije in grafi -/

/-- Inverzna funkcija g (g ∘ f = id): iz f(x) = k sledi x = g(k).
obrazec: »f(x) = k \Rightarrow x = f^{-1}(k)« -/
theorem inverzna_funkcija {α β : Type*} (f : α → β) (g : β → α) (hg : Function.LeftInverse g f) (x : α) (k : β)
    (h : f x = k) : x = g k := by
  rw [← h, hg x]

/-- Graf g(x) = a f(x − p) + q je slika grafa f s preslikavo (x, y) ↦ (x + p, ay + q).
obrazec: »g(x) = a\,f(x - p) + q«
obrazec: »(x, y) \mapsto (x + p,\ a y + q)« -/
theorem transformacija_grafa (f : ℝ → ℝ) (a p q : ℝ) :
    {P : ℝ × ℝ | P.2 = a * f (P.1 - p) + q} = (fun P : ℝ × ℝ => (P.1 + p, a * P.2 + q)) '' {P | P.2 = f P.1} := by
  ext ⟨x, y⟩
  simp only [Set.mem_ofPred_eq, Set.mem_image, Prod.exists, Prod.mk.injEq]
  constructor
  · intro h
    exact ⟨x - p, f (x - p), rfl, by ring, h.symm⟩
  · rintro ⟨u, v, hv, hx, hy⟩
    rw [← hy, ← hx, hv, add_sub_cancel_right]

/-- Graf g(x) = f(x − p) + q je graf f, premaknjen za p v desno in za q navzgor.
obrazec: »g(x) = f(x - p) + q«
obrazec: »g(x) = f(x - p) + q:\ (x, y) \mapsto (x + p,\ y + q)«
obrazec: »y = f(x - c):\ \text{premik za } c \text{ v desno}« -/
theorem premik_grafa (f : ℝ → ℝ) (p q : ℝ) :
    {P : ℝ × ℝ | P.2 = f (P.1 - p) + q} = (fun P : ℝ × ℝ => (P.1 + p, P.2 + q)) '' {P | P.2 = f P.1} := by
  simpa using transformacija_grafa f 1 p q

/-- Premaknjena hiperbola g(x) = a/(x − p) + q (a ≠ 0): vodoravna asimptota y = q (limita v ±∞) in navpična x = p
(|g| → ∞ pri x → p).
obrazec: »g(x) = \dfrac{a}{x - p} + q:\ x = p,\ y = q« -/
theorem asimptoti_hiperbole (a p q : ℝ) (ha : a ≠ 0) :
    Tendsto (fun x => a / (x - p) + q) atTop (𝓝 q) ∧ Tendsto (fun x => a / (x - p) + q) atBot (𝓝 q) ∧
    Tendsto (fun x => |a / (x - p) + q|) (𝓝[≠] p) atTop := by
  have hT : Tendsto (fun x : ℝ => x - p) atTop atTop := tendsto_atTop_add_const_right _ (-p) tendsto_id
  have hB : Tendsto (fun x : ℝ => x - p) atBot atBot := tendsto_atBot_add_const_right _ (-p) tendsto_id
  refine ⟨?_, ?_, ?_⟩
  · simpa using (tendsto_const_nhds (x := a)).div_atTop hT |>.add_const q
  · simpa using (tendsto_const_nhds (x := a)).div_atBot hB |>.add_const q
  · have h1 : Tendsto (fun x => |x - p|) (𝓝[≠] p) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : Tendsto (fun x => |x - p|) (𝓝 p) (𝓝 (|p - p|)) :=
          ((continuous_id.sub continuous_const).abs).tendsto p
        simpa using this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx
        exact abs_pos.2 (sub_ne_zero.2 hx)
    have h2 : Tendsto (fun x => |a| * |x - p|⁻¹ + -|q|) (𝓝[≠] p) atTop :=
      tendsto_atTop_add_const_right _ _ ((tendsto_inv_nhdsGT_zero.comp h1).const_mul_atTop (abs_pos.2 ha))
    refine tendsto_atTop_mono (fun x => ?_) h2
    calc |a| * |x - p|⁻¹ + -|q| = |a / (x - p)| - |-q| := by rw [abs_div, abs_neg, div_eq_mul_inv]; ring
      _ ≤ |a / (x - p) - -q| := abs_sub_abs_le_abs_sub _ _
      _ = |a / (x - p) + q| := by rw [sub_neg_eq_add]

/-- Eksponentna funkcija f(x) = a·bˣ + c ima vodoravno asimptoto y = c (pri b > 1 v −∞, pri 0 < b < 1 v +∞).
obrazec: »f(x) = a \cdot b^x + c: \ y = c \text{ je vodoravna asimptota}« -/
theorem asimptota_eksponentne (a b c : ℝ) :
    (1 < b → Tendsto (fun x : ℝ => a * b ^ x + c) atBot (𝓝 c)) ∧
    (0 < b → b < 1 → Tendsto (fun x : ℝ => a * b ^ x + c) atTop (𝓝 c)) := by
  refine ⟨fun hb => ?_, fun hb0 hb1 => ?_⟩
  · simpa using ((tendsto_rpow_atBot_of_base_gt_one b hb).const_mul a).add_const c
  · simpa using ((tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1).const_mul a).add_const c

/-! ## Sinusoida in tangens -/

/-- f(x) = a sin(bx + e) + d (b ≠ 0): največja vrednost |a| + d, najmanjša d − |a|; amplituda je polovica razlike,
srednja črta (v drugih nalogah označena s c) povprečje obeh.
obrazec: »f_{\max} = |a| + d«
obrazec: »f_{\min} = d - |a|«
obrazec: »A = |a|«
obrazec: »c = \dfrac{f_{\max} + f_{\min}}{2}« -/
theorem amplituda_sinusoide (a b e d : ℝ) (hb : b ≠ 0) :
    IsGreatest (Set.range fun x => a * sin (b * x + e) + d) (|a| + d) ∧
    IsLeast (Set.range fun x => a * sin (b * x + e) + d) (d - |a|) ∧
    ((|a| + d) - (d - |a|)) / 2 = |a| ∧ ((|a| + d) + (d - |a|)) / 2 = d := by
  have hle : ∀ x, |a * sin (b * x + e)| ≤ |a| := fun x => by
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg a) (abs_sin_le_one _)
  have hx : ∀ t, b * ((t - e) / b) + e = t := fun t => by (field_simp; ring)
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, by ring, by ring⟩
  · rcases le_or_gt 0 a with ha | ha
    · exact ⟨(π / 2 - e) / b, by simp only [hx, sin_pi_div_two, mul_one, abs_of_nonneg ha]⟩
    · exact ⟨(-(π / 2) - e) / b, by simp only [hx, sin_neg, sin_pi_div_two, abs_of_neg ha, mul_neg, mul_one]⟩
  · rintro _ ⟨x, rfl⟩
    have := (abs_le.1 (hle x)).2
    simp only
    linarith
  · rcases le_or_gt 0 a with ha | ha
    · exact ⟨(-(π / 2) - e) / b, by
        simp only [hx, sin_neg, sin_pi_div_two, abs_of_nonneg ha, mul_neg, mul_one]; ring⟩
    · exact ⟨(π / 2 - e) / b, by simp only [hx, sin_pi_div_two, mul_one, abs_of_neg ha]; ring⟩
  · rintro _ ⟨x, rfl⟩
    have := (abs_le.1 (hle x)).1
    simp only
    linarith

/-- Pri a > 0 je amplituda a sama: a = (f_max − f_min)/2 (pri a < 0 je to |a|, glej `amplituda_sinusoide`).
obrazec: »a = \dfrac{f_{\max} - f_{\min}}{2}«
pogoj: »a > 0« -/
theorem amplituda_pozitivna (a b e d : ℝ) (hb : b ≠ 0) (ha : 0 < a) :
    IsGreatest (Set.range fun x => a * sin (b * x + e) + d) (a + d) ∧
    IsLeast (Set.range fun x => a * sin (b * x + e) + d) (d - a) ∧ ((a + d) - (d - a)) / 2 = a := by
  have h := amplituda_sinusoide a b e d hb
  rw [abs_of_pos ha] at h
  exact ⟨h.1, h.2.1, by ring⟩

/-- Osnovna perioda f(x) = a sin(bx + e) + d (a ≠ 0, b > 0) je najmanjša pozitivna perioda T = 2π/b; zato b = 2π/T.
obrazec: »T = \dfrac{2\pi}{b}«
obrazec: »b = \dfrac{2\pi}{T}«
pogoj: »b > 0« -/
theorem perioda_sinusoide (a b e d : ℝ) (ha : a ≠ 0) (hb : 0 < b) :
    IsLeast {T : ℝ | 0 < T ∧ ∀ x, a * sin (b * (x + T) + e) + d = a * sin (b * x + e) + d} (2 * π / b) ∧
    ∀ T, T = 2 * π / b → b = 2 * π / T := by
  refine ⟨⟨⟨by positivity, fun x => ?_⟩, ?_⟩, fun T hT => ?_⟩
  · rw [show b * (x + 2 * π / b) + e = b * x + e + 2 * π by (field_simp; ring), sin_add_two_pi]
  · rintro T ⟨hT, h⟩
    have h2 : sin (b * ((π / 2 - e) / b + T) + e) = sin (b * ((π / 2 - e) / b) + e) :=
      mul_left_cancel₀ ha (by linarith [h ((π / 2 - e) / b)])
    rw [show b * ((π / 2 - e) / b + T) + e = b * T + π / 2 by (field_simp; ring),
      show b * ((π / 2 - e) / b) + e = π / 2 by (field_simp; ring), sin_add_pi_div_two, sin_pi_div_two] at h2
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).1 h2
    have hbT : 0 < b * T := mul_pos hb hT
    have hn0 : (0 : ℝ) < n := by
      by_contra hneg
      have hneg' := not_lt.1 hneg
      nlinarith [pi_pos]
    have hn0' : 0 < n := by exact_mod_cast hn0
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (show (1 : ℤ) ≤ n by omega)
    rw [div_le_iff₀ hb]
    nlinarith [pi_pos]
  · have hT0 : T ≠ 0 := by rw [hT]; positivity
    rw [hT]
    field_simp

/-- Osnovna perioda f(x) = a tan(bx + e) + d (a ≠ 0, b > 0) je T = π/b.
obrazec: »T = \dfrac{\pi}{b}«
pogoj: »b > 0« -/
theorem perioda_tangensa (a b e d : ℝ) (ha : a ≠ 0) (hb : 0 < b) :
    IsLeast {T : ℝ | 0 < T ∧ ∀ x, a * tan (b * (x + T) + e) + d = a * tan (b * x + e) + d} (π / b) := by
  refine ⟨⟨by positivity, fun x => ?_⟩, ?_⟩
  · rw [show b * (x + π / b) + e = b * x + e + π by (field_simp; ring), Real.tan_periodic]
  · rintro T ⟨hT, h⟩
    have hbT : 0 < b * T := mul_pos hb hT
    have key : ∀ t, tan (t + b * T) = tan t := fun t => by
      have h1 := h ((t - e) / b)
      rw [show b * ((t - e) / b + T) + e = t + b * T by (field_simp; ring),
        show b * ((t - e) / b) + e = t by (field_simp; ring)] at h1
      exact mul_left_cancel₀ ha (by linarith)
    have h0 := key 0
    rw [zero_add, tan_zero, Real.tan_eq_zero_iff] at h0
    obtain ⟨k, hk⟩ := h0
    have hk0 : (0 : ℝ) < k := by
      by_contra hneg
      have hneg' := not_lt.1 hneg
      nlinarith [pi_pos]
    have hk0' : 0 < k := by exact_mod_cast hk0
    have hk1 : k ≠ 1 := by
      rintro rfl
      have h4 := key (π / 4)
      rw [← hk, Int.cast_one, one_mul, Real.tan_eq_sin_div_cos, Real.tan_eq_sin_div_cos, sin_add_pi_div_two,
        cos_add_pi_div_two, sin_pi_div_four, cos_pi_div_four] at h4
      have h5 : √2 / 2 ≠ 0 := by positivity
      rw [div_neg, div_self h5] at h4
      norm_num at h4
    have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast (show (2 : ℤ) ≤ k by omega)
    rw [div_le_iff₀ hb]
    nlinarith [pi_pos]

/-- Osnovna zveza in tangens kot kvocient (v Mathlibu izrek).
obrazec: »\sin^2\theta + \cos^2\theta = 1«
obrazec: »\sin^2\theta + \cos^2\theta = 1, \quad \tan\theta = \dfrac{\sin\theta}{\cos\theta}« -/
theorem osnovna_zveza_theta (θ : ℝ) : sin θ ^ 2 + cos θ ^ 2 = 1 ∧ tan θ = sin θ / cos θ :=
  ⟨sin_sq_add_cos_sq θ, Real.tan_eq_sin_div_cos θ⟩

/-- Posebne vrednosti tangensa (30° = π/6, 45° = π/4, 60° = π/3).
obrazec: »\tan 30^\circ = \frac{\sqrt{3}}{3},\ \tan 45^\circ = 1,\ \tan 60^\circ = \sqrt{3}«
obrazec: »\tan 45^\circ = 1« -/
theorem tangens_posebni : tan (π / 6) = √3 / 3 ∧ tan (π / 4) = 1 ∧ tan (π / 3) = √3 := by
  refine ⟨?_, Real.tan_pi_div_four, ?_⟩
  · rw [Real.tan_eq_sin_div_cos, sin_pi_div_six, cos_pi_div_six]
    have h3 : (0 : ℝ) < √3 := by positivity
    field_simp
    rw [Real.sq_sqrt (by norm_num)]
  · rw [Real.tan_eq_sin_div_cos, sin_pi_div_three, cos_pi_div_three]
    ring

/-! ## Limite, zveznost, odvod -/

/-- Zveznost v c: leva in desna limita sta enaki f(c).
obrazec: »\lim_{x \to c^-} f(x) = \lim_{x \to c^+} f(x) = f(c)« -/
theorem zveznost_leva_desna (f : ℝ → ℝ) (c : ℝ) :
    ContinuousAt f c ↔ Tendsto f (𝓝[<] c) (𝓝 (f c)) ∧ Tendsto f (𝓝[>] c) (𝓝 (f c)) := by
  rw [continuousAt_iff_continuous_left_right, ← continuousWithinAt_Iio_iff_Iic, ← continuousWithinAt_Ioi_iff_Ici]
  rfl

/-- Funkcija, sestavljena iz zveznih f₁ (x < a) in f₂ (x ≥ a), je zvezna v a natanko tedaj, ko f₁(a) = f₂(a).
obrazec: »f_1(a) = f_2(a) \Rightarrow \text{zvezna}« -/
theorem zvezna_odsekoma (f₁ f₂ : ℝ → ℝ) (a : ℝ) (h₁ : Continuous f₁) (h₂ : Continuous f₂) :
    ContinuousAt (fun x => if x < a then f₁ x else f₂ x) a ↔ f₁ a = f₂ a := by
  rw [zveznost_leva_desna]
  simp only [lt_irrefl, ite_false]
  have hl : Tendsto (fun x => if x < a then f₁ x else f₂ x) (𝓝[<] a) (𝓝 (f₁ a)) :=
    (h₁.tendsto a |>.mono_left nhdsWithin_le_nhds).congr'
      (eventually_nhdsWithin_of_forall fun x hx => by rw [Set.mem_Iio] at hx; simp [hx])
  have hr : Tendsto (fun x => if x < a then f₁ x else f₂ x) (𝓝[>] a) (𝓝 (f₂ a)) :=
    (h₂.tendsto a |>.mono_left nhdsWithin_le_nhds).congr'
      (eventually_nhdsWithin_of_forall fun x hx => by rw [Set.mem_Ioi] at hx; simp [not_lt.2 hx.le])
  constructor
  · rintro ⟨h, -⟩
    exact tendsto_nhds_unique hl h
  · intro h
    exact ⟨h ▸ hl, hr⟩

/-- Različna levi in desni odvod: funkcija v a ni odvedljiva.
obrazec: »f'_-(a) \ne f'_+(a) \Rightarrow f \text{ v } a \text{ ni odvedljiva}« -/
theorem ni_odvedljiva (f : ℝ → ℝ) (a L R : ℝ) (hL : HasDerivWithinAt f L (Set.Iic a) a)
    (hR : HasDerivWithinAt f R (Set.Ici a) a) (h : L ≠ R) : ¬DifferentiableAt ℝ f a := by
  intro hd
  have h1 := UniqueDiffWithinAt.eq_deriv _ (uniqueDiffWithinAt_Iic a) hL hd.hasDerivAt.hasDerivWithinAt
  have h2 := UniqueDiffWithinAt.eq_deriv _ (uniqueDiffWithinAt_Ici a) hR hd.hasDerivAt.hasDerivWithinAt
  exact h (h1.trans h2.symm)

/-- Implicitno odvajanje produkta x · y(x).
obrazec: »(xy)' = y + x\,y'« -/
theorem odvod_xy (y : ℝ → ℝ) (y' x : ℝ) (hy : HasDerivAt y y' x) :
    HasDerivAt (fun t => t * y t) (y x + x * y') x := by
  convert (hasDerivAt_id' x).mul hy using 1
  ring

/-- obrazec: »\lim_{t \to 0} \dfrac{\log(1 + t)}{t} = 1« -/
theorem limita_log : Tendsto (fun t : ℝ => Real.log (1 + t) / t) (𝓝[≠] 0) (𝓝 1) := by
  have h := (Real.hasDerivAt_log (one_ne_zero (α := ℝ))).tendsto_slope_zero
  simp only [inv_one, Real.log_one, sub_zero, smul_eq_mul] at h
  refine h.congr fun t => ?_
  rw [div_eq_inv_mul]

/-- obrazec: »\lim_{t \to 0}(1 + t)^{1/t} = e« -/
theorem limita_e : Tendsto (fun t : ℝ => (1 + t) ^ (1 / t)) (𝓝[≠] 0) (𝓝 (exp 1)) := by
  have h := (Real.continuous_exp.tendsto 1).comp limita_log
  refine h.congr' ?_
  have : ∀ᶠ t in 𝓝[≠] (0 : ℝ), -1 < t :=
    eventually_nhdsWithin_of_eventually_nhds (eventually_gt_nhds (by norm_num))
  filter_upwards [this] with t ht
  show exp (Real.log (1 + t) / t) = (1 + t) ^ (1 / t)
  rw [Real.rpow_def_of_pos (by linarith), div_eq_mul_one_div]

/-- obrazec: »1 - \cos\theta = 2\sin^2\dfrac{\theta}{2},\quad \lim_{t \to 0}\dfrac{\sin t}{t} = 1« -/
theorem ena_minus_cos (θ : ℝ) :
    1 - cos θ = 2 * sin (θ / 2) ^ 2 ∧ Tendsto (fun t : ℝ => sin t / t) (𝓝[≠] 0) (𝓝 1) := by
  refine ⟨?_, tendsto_sin_div_nhdsNE_zero⟩
  have h : cos θ = 2 * cos (θ / 2) ^ 2 - 1 := by rw [← cos_two_mul]; ring_nf
  have h2 := sin_sq_add_cos_sq (θ / 2)
  linarith

/-! ## Primitivne funkcije in diferencialne enačbe -/

private lemma konstanta (F G f : ℝ → ℝ) (hF : ∀ x, HasDerivAt F (f x) x) (hG : ∀ x, HasDerivAt G (f x) x) :
    ∃ C, ∀ x, G x = F x + C := by
  refine ⟨G 0 - F 0, fun x => ?_⟩
  have h := is_const_of_deriv_eq_zero (f := fun x => G x - F x)
    (fun x => ((hG x).sub (hF x)).differentiableAt) (fun x => ((hG x).sub (hF x)).deriv.trans (sub_self _)) x 0
  have h' : G x - F x = G 0 - F 0 := h
  linarith

/-- Nedoločeni integral: če je F' = f, je vsaka primitivna funkcija f enaka F + C (pot iz hitrosti, hitrost iz
pospeška, f iz f', f' iz f''; rešitve y' = f).
obrazec: »s(t) = \int v(t)\,dt«
obrazec: »v(t) = \int a(t)\,dt«
obrazec: »f(x) = \int f'(x)\,dx«
obrazec: »f'(x) = \int f''(x)\,dx«
obrazec: »y = \int f(x)\,dx + C« -/
theorem primitivna (F f : ℝ → ℝ) (hF : ∀ x, HasDerivAt F (f x) x) :
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (f x) x) → ∃ C, ∀ x, G x = F x + C :=
  fun G hG => konstanta F G f hF hG

/-- ∫xⁿ dx: za naravni n na vsem ℝ, za realni n ≠ −1 (tudi negativni in ulomljeni, npr. x^{−1/2}) na x > 0; v obeh
primerih obe smeri: x^{n+1}/(n+1) + C je primitivna funkcija in vsaka primitivna funkcija je te oblike.
obrazec: »\int x^n\,dx = \dfrac{x^{n+1}}{n + 1} + C,\ n \ne -1« -/
theorem integral_xn (n : ℕ) (r : ℝ) (hr : r ≠ -1) :
    (∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (x ^ n) x) → ∃ C, ∀ x, G x = x ^ (n + 1) / (n + 1) + C) ∧
    (∀ C x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => x ^ (r + 1) / (r + 1) + C) (x ^ r) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (x ^ r) x) →
      ∃ C, ∀ x, 0 < x → G x = x ^ (r + 1) / (r + 1) + C) := by
  have hF : ∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ (n + 1) / (n + 1) + C) (x ^ n) x := by
    intro C x
    have h := ((hasDerivAt_pow (n + 1) x).div_const ((n : ℝ) + 1)).add_const C
    convert h using 1
    push_cast
    field_simp
  have hR : ∀ C x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => x ^ (r + 1) / (r + 1) + C) (x ^ r) x := by
    intro C x hx
    have hr1 : r + 1 ≠ 0 := fun h => hr (by linarith)
    have h := ((Real.hasDerivAt_rpow_const (p := r + 1) (Or.inl hx.ne')).div_const (r + 1)).add_const C
    convert h using 1
    rw [add_sub_cancel_right]
    field_simp
  refine ⟨hF, fun G hG => ?_, hR, fun G hG => ?_⟩
  · obtain ⟨C, hC⟩ := konstanta _ G _ (hF 0) hG
    exact ⟨C, fun x => by rw [hC x, add_zero]⟩
  · obtain ⟨C, hC⟩ := (isOpen_Ioi (a := (0 : ℝ))).exists_eq_add_of_deriv_eq isPreconnected_Ioi
      (g := fun x : ℝ => x ^ (r + 1) / (r + 1) + 0)
      (fun x hx => (hG x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hR 0 x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hG x hx).deriv.trans (hR 0 x hx).deriv.symm)
    exact ⟨C, fun x hx => by rw [hC hx]; simp⟩

/-- ∫√x dx = (2/3) x√x + C na x > 0: (2/3)x√x + C je primitivna funkcija (obe smeri v `integral_korena_vse`). -/
theorem integral_korena (C x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => 2 / 3 * x * √x + C) (√x) x := by
  have hs : 0 < √x := Real.sqrt_pos.2 hx
  have h : HasDerivAt (fun x => 2 / 3 * x * √x + C) _ x :=
    (((hasDerivAt_id' x).const_mul (2 / 3 : ℝ)).mul (Real.hasDerivAt_sqrt hx.ne')).add_const C
  refine h.congr_deriv ?_
  set s := √x with hs_def
  have hxs : x = s * s := (Real.mul_self_sqrt hx.le).symm
  rw [hxs]
  field_simp
  ring

/-- ∫√x dx = (2/3) x√x + C na x > 0, obe smeri: vsak (2/3)x√x + C je primitivna funkcija √x in vsaka primitivna
funkcija √x na x > 0 je te oblike.
obrazec: »\int \sqrt{x}\,dx = \dfrac{2}{3}x\sqrt{x} + C« -/
theorem integral_korena_vse :
    (∀ C x : ℝ, 0 < x → HasDerivAt (fun x => 2 / 3 * x * √x + C) (√x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (√x) x) → ∃ C, ∀ x, 0 < x → G x = 2 / 3 * x * √x + C := by
  refine ⟨fun C x hx => integral_korena C x hx, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := (isOpen_Ioi (a := (0 : ℝ))).exists_eq_add_of_deriv_eq isPreconnected_Ioi
    (g := fun x : ℝ => 2 / 3 * x * √x + 0)
    (fun x hx => (hG x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (integral_korena 0 x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hG x hx).deriv.trans (integral_korena 0 x hx).deriv.symm)
  exact ⟨C, fun x hx => by rw [hC hx]; simp⟩

/-- ∫xⁿ dx za celi n ≠ −1 (tudi negativni, npr. x⁻²) na x ≠ 0, obe smeri: x^{n+1}/(n+1) + C je primitivna funkcija in
vsaka primitivna funkcija je na x > 0 in na x < 0 (vsak interval posebej) te oblike.
obrazec: »\int x^n\,dx = \dfrac{x^{n+1}}{n + 1} + C,\ n \ne -1« -/
theorem integral_xn_celi (m : ℤ) (hm : m ≠ -1) :
    (∀ C x : ℝ, x ≠ 0 → HasDerivAt (fun x : ℝ => x ^ (m + 1) / ((m : ℝ) + 1) + C) (x ^ m) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, x ≠ 0 → HasDerivAt G (x ^ m) x) →
      (∃ C, ∀ x, 0 < x → G x = x ^ (m + 1) / ((m : ℝ) + 1) + C) ∧
      (∃ C, ∀ x, x < 0 → G x = x ^ (m + 1) / ((m : ℝ) + 1) + C) := by
  have hm1 : (m : ℝ) + 1 ≠ 0 := by
    intro h
    apply hm
    exact_mod_cast (show (m : ℝ) = -1 by linarith)
  have hF : ∀ C x : ℝ, x ≠ 0 → HasDerivAt (fun x : ℝ => x ^ (m + 1) / ((m : ℝ) + 1) + C) (x ^ m) x := by
    intro C x hx
    have h := ((hasDerivAt_zpow (m + 1) x (Or.inl hx)).div_const ((m : ℝ) + 1)).add_const C
    convert h using 1
    rw [add_sub_cancel_right]
    push_cast
    field_simp
  refine ⟨hF, fun G hG => ⟨?_, ?_⟩⟩
  · obtain ⟨C, hC⟩ := (isOpen_Ioi (a := (0 : ℝ))).exists_eq_add_of_deriv_eq isPreconnected_Ioi
      (g := fun x : ℝ => x ^ (m + 1) / ((m : ℝ) + 1) + 0)
      (fun x hx => (hG x (ne_of_gt hx)).differentiableAt.differentiableWithinAt)
      (fun x hx => (hF 0 x (ne_of_gt hx)).differentiableAt.differentiableWithinAt)
      (fun x hx => (hG x (ne_of_gt hx)).deriv.trans (hF 0 x (ne_of_gt hx)).deriv.symm)
    exact ⟨C, fun x hx => by rw [hC hx]; simp⟩
  · obtain ⟨C, hC⟩ := (isOpen_Iio (a := (0 : ℝ))).exists_eq_add_of_deriv_eq isPreconnected_Iio
      (g := fun x : ℝ => x ^ (m + 1) / ((m : ℝ) + 1) + 0)
      (fun x hx => (hG x (ne_of_lt hx)).differentiableAt.differentiableWithinAt)
      (fun x hx => (hF 0 x (ne_of_lt hx)).differentiableAt.differentiableWithinAt)
      (fun x hx => (hG x (ne_of_lt hx)).deriv.trans (hF 0 x (ne_of_lt hx)).deriv.symm)
    exact ⟨C, fun x hx => by rw [hC hx]; simp⟩

/-- Premik v času od 0 do T je ∫₀ᵀ v dt (s' = v, v integrabilna): s(T) − s(0) = ∫₀ᵀ v dt. Obrazec s = ∫₀ᵀ v dt je
to pri s(0) = 0; prevožena pot (dolžina) je enaka le pri v ≥ 0, sicer je pot ∫₀ᵀ |v| dt.
obrazec: »s = \int_0^T v(t)\,dt«
pogoj: »s(0) = 0,\ v \ge 0« -/
theorem pot_iz_hitrosti (s v : ℝ → ℝ) (T : ℝ) (hs : ∀ t, HasDerivAt s (v t) t)
    (hv : IntervalIntegrable v volume 0 T) : s T - s 0 = ∫ t in (0 : ℝ)..T, v t :=
  (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hs t) hv).symm

/-- Diferencialna enačba y' = ky: rešitve so natanko y = y₀e^{kx} (y₀ = y(0)).
obrazec: »y = y_0\,e^{kx}«
obrazec: »N = N_0 e^{kt}«
obrazec: »P = P_0e^{rt}« -/
theorem eksponentna_rast (k : ℝ) :
    (∀ y₀ x : ℝ, HasDerivAt (fun x => y₀ * exp (k * x)) (k * (y₀ * exp (k * x))) x) ∧
    ∀ y : ℝ → ℝ, (∀ x, HasDerivAt y (k * y x) x) → ∀ x, y x = y 0 * exp (k * x) := by
  refine ⟨fun y₀ x => ?_, fun y hy x => ?_⟩
  · have h : HasDerivAt (fun x => y₀ * exp (k * x)) _ x := (((hasDerivAt_id' x).const_mul k).exp).const_mul y₀
    exact h.congr_deriv (by ring)
  · have hg : ∀ t, HasDerivAt (fun t => y t * exp (-(k * t))) 0 t := fun t => by
      have h1 : HasDerivAt (fun t => y t * exp (-(k * t))) _ t :=
        (hy t).mul (((hasDerivAt_id' t).const_mul k).neg.exp)
      exact h1.congr_deriv (by simp only [Pi.neg_apply]; ring)
    have hc := is_const_of_deriv_eq_zero (fun t => (hg t).differentiableAt) (fun t => (hg t).deriv) x 0
    simp only [mul_zero, neg_zero, exp_zero, mul_one] at hc
    rw [← hc, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]

/-- Pri y' = ky je y(t) = y(0)·qᵗ s faktorjem q = eᵏ > 0 na enoto časa.
obrazec: »m = m_0 \cdot q^t«
obrazec: »N = N_0 \cdot q^t« -/
theorem eksponentni_model (y : ℝ → ℝ) (k : ℝ) (hy : ∀ x, HasDerivAt y (k * y x) x) (t : ℝ) :
    y t = y 0 * exp k ^ t := by
  rw [(eksponentna_rast k).2 y hy t, Real.exp_mul]

/-- Newtonov zakon ohlajanja T' = k(T − Tₛ): T − Tₛ = (T₀ − Tₛ)·qᵗ, q = eᵏ.
obrazec: »T - T_s = (T_0 - T_s) \cdot q^t« -/
theorem ohlajanje (T : ℝ → ℝ) (k Ts : ℝ) (hT : ∀ t, HasDerivAt T (k * (T t - Ts)) t) (t : ℝ) :
    T t - Ts = (T 0 - Ts) * exp k ^ t :=
  eksponentni_model (fun t => T t - Ts) k (fun x => (hT x).sub_const Ts) t

/-- Rast s podvojitvenim časom T (y(T) = 2y(0)) in razpad z razpolovnim časom T (y(T) = y(0)/2) pri y' = ky.
obrazec: »N(t) = N_0 \cdot 2^{\frac{t}{T}}«
obrazec: »m = m_0 \cdot \left(\dfrac{1}{2}\right)^{\frac{t}{T_{1/2}}}«
obrazec: »N = N_0 \left(\dfrac{1}{2}\right)^{t/T}« -/
theorem podvojitev_razpolovitev (N : ℝ → ℝ) (k T : ℝ) (hN : ∀ x, HasDerivAt N (k * N x) x) (h0 : N 0 ≠ 0)
    (hT : T ≠ 0) :
    (N T = 2 * N 0 → ∀ t, N t = N 0 * 2 ^ (t / T)) ∧ (N T = N 0 / 2 → ∀ t, N t = N 0 * (1 / 2) ^ (t / T)) := by
  have hr := (eksponentna_rast k).2 N hN
  refine ⟨fun h t => ?_, fun h t => ?_⟩
  · have e : exp (k * T) = 2 := by
      rw [hr T] at h
      exact mul_left_cancel₀ h0 (by linarith)
    have hk : k * T = Real.log 2 := by rw [← e, Real.log_exp]
    rw [hr t, Real.rpow_def_of_pos (by norm_num), ← hk]
    congr 2
    field_simp
  · have e : exp (k * T) = 1 / 2 := by
      rw [hr T] at h
      exact mul_left_cancel₀ h0 (by linarith)
    have hk : k * T = Real.log (1 / 2) := by rw [← e, Real.log_exp]
    rw [hr t, Real.rpow_def_of_pos (by norm_num), ← hk]
    congr 2
    field_simp

/-- Čas iz razpada N = N₀(1/2)^{t/T} (N₀ > 0, T ≠ 0).
obrazec: »t = T \cdot \dfrac{\log(N_0/N)}{\log 2}« -/
theorem cas_razpada (N N₀ T t : ℝ) (hN₀ : 0 < N₀) (hT : T ≠ 0) (h : N = N₀ * (1 / 2) ^ (t / T)) :
    t = T * (Real.log (N₀ / N) / Real.log 2) := by
  have hp : 0 < (1 / 2 : ℝ) ^ (t / T) := Real.rpow_pos_of_pos (by norm_num) _
  have hN : 0 < N := by rw [h]; exact mul_pos hN₀ hp
  have e : Real.log (N₀ / N) = t / T * Real.log 2 := by
    rw [Real.log_div hN₀.ne' hN.ne', h, Real.log_mul hN₀.ne' hp.ne', Real.log_rpow (by norm_num), one_div,
      Real.log_inv]
    ring
  have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  rw [e]
  field_simp

/-- Integrirajoči faktor IF = e^{F} (F' = P): pri y' + Py = Q je y·IF primitivna funkcija Q·IF, zato
y·IF = ∫Q·IF dx + C.
obrazec: »y \cdot \text{IF} = \int Q \cdot \text{IF}\,dx + C,\quad \text{IF} = e^{\int P\,dx}«
obrazec: »y \cdot \text{IF} = \int Q \cdot \text{IF}\,dx + C« -/
theorem integrirajoci_faktor (y P Q F : ℝ → ℝ) (hF : ∀ x, HasDerivAt F (P x) x)
    (hy : ∀ x, HasDerivAt y (Q x - P x * y x) x) :
    (∀ x, HasDerivAt (fun x => y x * exp (F x)) (Q x * exp (F x)) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (Q x * exp (F x)) x) → ∃ C, ∀ x, y x * exp (F x) = G x + C := by
  have h : ∀ x, HasDerivAt (fun x => y x * exp (F x)) (Q x * exp (F x)) x := fun x => by
    convert (hy x).mul (hF x).exp using 1
    ring
  exact ⟨h, fun G hG => konstanta G _ _ hG h⟩

private lemma eksp_odvod (k x : ℝ) : HasDerivAt (fun x => exp (k * x)) (k * exp (k * x)) x :=
  ((hasDerivAt_id' x).const_mul k).exp.congr_deriv (by ring)

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

example := krajsanje_razmerja 1 2 3 (by norm_num)
example := (pravila_predznakov (-1) (-2)).1 (by norm_num) (by norm_num)
example := (pravila_predznakov (-1) 2).2 (by norm_num) (by norm_num)
example := sredina_med 0 1 (by norm_num)
example := ulomek_minus_c 1 2 3 (by norm_num)
example := vsota_lihih_potenc (2 : ℝ) 3 3 (by decide)
example := parcialni_ulomki 1 2 0 1 (by norm_num)
example := (stevilo_resitev 1 0 (-1) one_ne_zero).1 (by norm_num)
example := (stevilo_resitev 1 2 1 one_ne_zero).2.1 (by norm_num)
example := (stevilo_resitev 1 0 1 one_ne_zero).2.2 (by norm_num)
example := linearna_ena_resitev 2 4 (by norm_num)
example := trapez_osnovnica 6 1 2 4 (by norm_num) (by norm_num)
example := cas_iz_hitrosti 6 2 3 (by norm_num) (by norm_num)
example := (sistem_dveh_enacb 1 1 2 1 2 3 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (sistem_dveh_enacb 1 1 2 1 2 0 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (sistem_dveh_enacb 1 1 1 2 2 3 (by norm_num) (by norm_num) (by norm_num)).2.1
  (Or.inl one_ne_zero) (by norm_num) (by norm_num)
example := (sistem_dveh_enacb 1 2 1 2 4 0 (by norm_num) (by norm_num) (by norm_num)).2.1
  (Or.inl one_ne_zero) (by norm_num) (by norm_num)
example := (sistem_dveh_enacb 1 1 1 2 2 2 (by norm_num) (by norm_num) (by norm_num)).2.2
  (by norm_num) (Or.inl (by norm_num))
example := (sistem_dveh_enacb 1 2 0 2 4 0 (by norm_num) (by norm_num) (by norm_num)).2.2
  (by norm_num) (Or.inr ⟨rfl, rfl⟩)
example := (sistem_dveh_enacb' 1 1 1 2 2 3 (by norm_num) (by norm_num) (by norm_num)).1
  (Or.inl (by norm_num)) (by norm_num) (by norm_num)
example := (sistem_dveh_enacb' 1 1 1 2 2 2 (by norm_num) (by norm_num) (by norm_num)).2
  (by norm_num) (Or.inl (by norm_num))
example := (sistem_determinanta 1 1 2 1 2 3).1.1 (by norm_num)
example := (sistem_determinanta 1 1 2 1 1 3).2.1 (by norm_num) (Or.inl (by norm_num))
example := (sistem_determinanta 1 2 0 2 4 0).2.2 (by norm_num) (by norm_num) (by norm_num)
example := lihi_koren 3 (by decide) (-8)
example := (koren_potence 2 (-3)).1 (by decide) (by norm_num)
example := (koren_potence 3 (-2)).2 (by decide)
example := (sodi_koren 2 (by decide) (by norm_num) 4 2).1 (by norm_num)
example := (sodi_koren 2 (by decide) (by norm_num) (-1) 0).2.1 (by norm_num)
example := (sodi_koren 2 (by decide) (by norm_num) 0 0).2.2 rfl
example := (kubicni_koren 8 2).1 fun x hx => (lihi_koren 3 (by decide) 2).2 x (by rw [hx]; norm_num)
example := (kubicni_koren 8 2).2 (by norm_num) (by
  rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num)
example := rob_kocke 2 8 (by norm_num) (by norm_num)
example := korenska_pogoja 4 2 (by norm_num)
example := koren_med_kvadratoma 2 5 (by norm_num) (by norm_num) (by norm_num)
example := potenci_korenov 1 1 (by norm_num) (by norm_num)
example := produkt_kubicnih 2 (by norm_num)
example := (potenca_negativnega 2 2).1 (by decide)
example := (potenca_negativnega 2 3).2 (by decide)
example := kvadrat_pozitiven 1 0 (by norm_num)
example := eksponentna_pozitivna 2 (by norm_num) 1
example := paralelogram_vektorji (0 : ℂ) 1 (1 + Complex.I) Complex.I (by ring)

example := inverzna_funkcija (fun x : ℝ => x + 1) (fun x => x - 1) (fun x => by ring) 2 3 (by norm_num)
example := asimptoti_hiperbole 1 0 0 one_ne_zero
example := (asimptota_eksponentne 1 2 0).1 (by norm_num)
example := (asimptota_eksponentne 1 (1 / 2) 0).2 (by norm_num) (by norm_num)
example := amplituda_sinusoide 1 1 0 0 one_ne_zero
example := amplituda_pozitivna 2 1 0 0 one_ne_zero two_pos
example := perioda_sinusoide 1 1 0 0 one_ne_zero one_pos
example := (perioda_sinusoide 1 1 0 0 one_ne_zero one_pos).2 (2 * π / 1) rfl
example := perioda_tangensa 1 1 0 0 one_ne_zero one_pos
example := zvezna_odsekoma id id 0 continuous_id continuous_id
example := ni_odvedljiva (fun x : ℝ => |x|) 0 (-1) 1
  (((hasDerivAt_id' (0 : ℝ)).neg.hasDerivWithinAt).congr (fun x hx => abs_of_nonpos hx) (by simp))
  (((hasDerivAt_id' (0 : ℝ)).hasDerivWithinAt).congr (fun x hx => abs_of_nonneg hx) (by simp)) (by norm_num)
example := odvod_xy id 1 2 (hasDerivAt_id 2)
example := primitivna sin cos hasDerivAt_sin
example := (integral_xn 2 (1 / 2) (by norm_num)).2.1 (fun x => x ^ (2 + 1) / ((2 : ℕ) + 1 : ℝ) + 5)
  ((integral_xn 2 (1 / 2) (by norm_num)).1 5)
example := (integral_xn 2 (1 / 2) (by norm_num)).2.2.1 0 1 one_pos
example := (integral_xn 2 (-1 / 2) (by norm_num)).2.2.2 (fun x => x ^ ((-1 / 2 : ℝ) + 1) / ((-1 / 2 : ℝ) + 1) + 7)
  ((integral_xn 2 (-1 / 2) (by norm_num)).2.2.1 7)
example := integral_korena 0 1 one_pos
example := integral_korena_vse
example := (integral_korena_vse.2 (fun x => 2 / 3 * x * √x + 4) (fun x hx => integral_korena 4 x hx))
example := (integral_xn_celi (-3) (by norm_num)).1 0 (-1) (by norm_num)
example := (integral_xn_celi (-3) (by norm_num)).2 _ ((integral_xn_celi (-3) (by norm_num)).1 2)
example := pot_iz_hitrosti id (fun _ => 1) 1 (fun t => hasDerivAt_id t) intervalIntegrable_const
example := (eksponentna_rast 1).2 (fun x => exp (1 * x)) (eksp_odvod 1) 0
example := eksponentni_model (fun x => exp (1 * x)) 1 (eksp_odvod 1) 2
example := ohlajanje (fun t => exp (1 * t) + 20) 1 20 (fun t => ((eksp_odvod 1 t).add_const 20).congr_deriv (by ring)) 2
example := (podvojitev_razpolovitev (fun x => exp (Real.log 2 * x)) (Real.log 2) 1 (eksp_odvod _) (by simp)
  one_ne_zero).1 (by norm_num [Real.exp_log])
example := (podvojitev_razpolovitev (fun x => exp (-Real.log 2 * x)) (-Real.log 2) 1 (eksp_odvod _) (by simp)
  one_ne_zero).2 (by norm_num [Real.exp_neg, Real.exp_log])
example := cas_razpada (1 / 4) 1 1 2 one_pos one_ne_zero (by rw [div_one, Real.rpow_two]; norm_num)
example := (integrirajoci_faktor id (fun _ => 0) (fun _ => 1) (fun _ => 0) (fun x => hasDerivAt_const x 0)
  (fun x => (hasDerivAt_id x).congr_deriv (by ring))).2 (fun x => id x * exp 0)
  (integrirajoci_faktor id (fun _ => 0) (fun _ => 1) (fun _ => 0) (fun x => hasDerivAt_const x 0)
    (fun x => (hasDerivAt_id x).congr_deriv (by ring))).1

end Evklid.Generatorji.Obrazci4
