/-
Obrazci generatorjev nalog, peti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci4.lean. Tu: teorija števil, napake in zaokroževanje, neenakosti, polinomi in
racionalne funkcije, binomski izrek in vrste, finančna matematika, povprečna hitrost, kazalca ure in tortni
prikaz. Dogovori zapisa so v Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: realna števila (ℝ); naravna števila (ℕ) pri deljivosti in štetju. Kot v stopinjah je zapisan v radianih
(360° = 2π, 3,6° = 2π/100, 30° = π/6, 6° = π/30, 0,5° = π/360).
Šolski pomen pojmov: D(a, b) je največji skupni delitelj (IsGreatest), v(a, b) najmanjši pozitivni skupni večkratnik
(IsLeast), za a, b ≠ 0 sta to Mathlibova `Nat.gcd` in `Nat.lcm`; v_p(n) je večkratnost praštevila p v n
(`multiplicity`); ostanek pri deljenju polinoma je ostanek iz deljenja z ostankom (`%ₘ`, enoličen); vrsta je
konvergentna, kadar imajo delne vsote limito.
Šolski pogoji so izpuščeni tam, kjer izrek velja tudi brez njih (izrek je le močnejši).
Ni v Leanu: definicije (D_k = D_{k−1} − R_k, R_k = a − o_k, relativna napaka ΔS = S·δS, presek rešitev sistema),
permutacije s ponavljanjem (Mathlib nima štetja razporeditev multimnožice v tej obliki), hipergeometrična verjetnost,
v₂(aⁿ − 1) za lihi n, Mantelov izrek.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci5

open Real Filter Topology MeasureTheory ProbabilityTheory Polynomial

/-! ## Števila in števke -/

/-- Naravno število z več števkami (v desetiškem zapisu) je večje.
obrazec: »\text{več števk} \Rightarrow \text{večje število}« -/
theorem vec_stevk (m n : ℕ) (h : (Nat.digits 10 m).length < (Nat.digits 10 n).length) : m < n := by
  have h1 : m < 10 ^ (Nat.digits 10 m).length := Nat.lt_base_pow_length_digits (by norm_num)
  have h2 : 10 ^ (Nat.digits 10 m).length ≤ n :=
    (Nat.lt_digits_length_iff (by norm_num) n).1 (by omega)
  have h3 : 10 ^ (Nat.digits 10 m).length ≤ 10 ^ (Nat.digits 10 n).length := Nat.pow_le_pow_right (by norm_num) h.le
  omega

/-- Dvojiški zapis 1 0…0 (k = n − 1 ničel; Mathlib zapisuje števke od najnižje) ima vrednost 2ᵏ.
obrazec: »1\underbrace{0\ldots0}_{n - 1}{}_{(2)} = 2^{n - 1}« -/
theorem dvojiski_ena_nicle (k : ℕ) : Nat.ofDigits 2 (List.replicate k 0 ++ [1]) = 2 ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, Nat.ofDigits_cons, ih, pow_succ]
    ring

/-- Število x z 2ᵏ ≤ x < 2ᵏ⁺¹ ima v dvojiškem zapisu k + 1 števk.
obrazec: »2^k \le x < 2^{k + 1} \Rightarrow k + 1 \text{ števk}« -/
theorem dvojiske_stevke (k x : ℕ) (h1 : 2 ^ k ≤ x) (h2 : x < 2 ^ (k + 1)) : (Nat.digits 2 x).length = k + 1 :=
  le_antisymm ((Nat.digits_length_le_iff (by norm_num) x).2 h2) ((Nat.lt_digits_length_iff (by norm_num) x).2 h1)

/-- Napaka zaokroževanja na mesto z enoto u > 0 (x ↦ u · round(x/u)) je največ u/2.
obrazec: »\Delta x \le \tfrac{1}{2} \text{ enote zadnjega mesta}« -/
theorem napaka_zaokrozevanja (x u : ℝ) (hu : 0 < u) : |x - u * round (x / u)| ≤ 1 / 2 * u := by
  have h := abs_sub_round (x / u)
  have e : x - u * round (x / u) = u * (x / u - round (x / u)) := by
    rw [mul_sub, mul_div_cancel₀ x hu.ne']
  rw [e, abs_mul, abs_of_pos hu, mul_comm]
  exact mul_le_mul_of_nonneg_right h hu.le

/-- Največja absolutna napaka vsote in razlike (|a' − a| ≤ Δa, |b' − b| ≤ Δb) je Δa + Δb; pri obsegu o = 2a + 2b je
2Δa + 2Δb.
obrazec: »\Delta(a \pm b) = \Delta a + \Delta b«
obrazec: »\Delta o = 2\Delta a + 2\Delta b« -/
theorem napaka_vsote (a b Δa Δb : ℝ) (ha : 0 ≤ Δa) (hb : 0 ≤ Δb) :
    IsGreatest {e | ∃ a' b', |a' - a| ≤ Δa ∧ |b' - b| ≤ Δb ∧ e = |(a' + b') - (a + b)|} (Δa + Δb) ∧
    IsGreatest {e | ∃ a' b', |a' - a| ≤ Δa ∧ |b' - b| ≤ Δb ∧ e = |(a' - b') - (a - b)|} (Δa + Δb) ∧
    IsGreatest {e | ∃ a' b', |a' - a| ≤ Δa ∧ |b' - b| ≤ Δb ∧ e = |(2 * a' + 2 * b') - (2 * a + 2 * b)|}
      (2 * Δa + 2 * Δb) := by
  have hA : |a + Δa - a| ≤ Δa := by rw [add_sub_cancel_left, abs_of_nonneg ha]
  have hB : |b + Δb - b| ≤ Δb := by rw [add_sub_cancel_left, abs_of_nonneg hb]
  have hB' : |b - Δb - b| ≤ Δb := by rw [sub_sub_cancel_left, abs_neg, abs_of_nonneg hb]
  refine ⟨⟨⟨a + Δa, b + Δb, hA, hB, ?_⟩, ?_⟩, ⟨⟨a + Δa, b - Δb, hA, hB', ?_⟩, ?_⟩,
    ⟨⟨a + Δa, b + Δb, hA, hB, ?_⟩, ?_⟩⟩
  · rw [show a + Δa + (b + Δb) - (a + b) = Δa + Δb by ring, abs_of_nonneg (add_nonneg ha hb)]
  · rintro _ ⟨a', b', h1, h2, rfl⟩
    rw [abs_le] at h1 h2 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  · rw [show a + Δa - (b - Δb) - (a - b) = Δa + Δb by ring, abs_of_nonneg (add_nonneg ha hb)]
  · rintro _ ⟨a', b', h1, h2, rfl⟩
    rw [abs_le] at h1 h2 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  · rw [show 2 * (a + Δa) + 2 * (b + Δb) - (2 * a + 2 * b) = 2 * Δa + 2 * Δb by ring,
      abs_of_nonneg (by positivity)]
  · rintro _ ⟨a', b', h1, h2, rfl⟩
    rw [abs_le] at h1 h2 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-! ## Deljivost in praštevila -/

private lemma nsd_je_gcd (a b D : ℕ) (ha : 0 < a) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b} D) : D = Nat.gcd a b :=
  le_antisymm (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left b ha) (Nat.dvd_gcd hD.1.1 hD.1.2))
    (hD.2 ⟨Nat.gcd_dvd_left a b, Nat.gcd_dvd_right a b⟩)

private lemma nsv_je_lcm (a b v : ℕ) (ha : 0 < a) (hb : 0 < b) (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} v) :
    v = Nat.lcm a b :=
  le_antisymm (hv.2 ⟨Nat.lcm_pos ha hb, Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩)
    (Nat.le_of_dvd hv.1.1 (Nat.lcm_dvd hv.1.2.1 hv.1.2.2))

/-- D(a, b) in v(a, b) iz razcepov na prafaktorje (a, b > 0): eksponent praštevila je v D(a, b) manjši, v v(a, b) večji
od eksponentov v a in b (praštevilo, ki ga v številu ni, ima eksponent 0, zato v D ostanejo le skupni prafaktorji).
obrazec: »D(a, b) = \text{zmnožek skupnih prafaktorjev z najmanjšimi eksponenti}«
obrazec: »v(a, b) = \text{zmnožek vseh prafaktorjev z največjimi eksponenti}«
obrazec: »\text{HCF} = \text{product of the smallest powers of the common primes}«
obrazec: »\text{LCM} = \text{product of the greatest powers of all primes}«
obrazec: »\text{HCF} = \prod p^{\min},\quad \text{LCM} = \prod p^{\max}«
obrazec: »\text{LCM} = \prod p^{\max}«
obrazec: »\text{HCF} = \prod p^{\min}« -/
theorem nsd_nsv_razcep (a b D v : ℕ) (ha : 0 < a) (hb : 0 < b) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b} D)
    (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} v) :
    D = (a.factorization ⊓ b.factorization).prod (fun p e => p ^ e) ∧
    v = (a.factorization ⊔ b.factorization).prod (fun p e => p ^ e) := by
  rw [nsd_je_gcd a b D ha hD, nsv_je_lcm a b v ha hb hv]
  constructor
  · rw [← Nat.factorization_gcd ha.ne' hb.ne', Nat.prod_factorization_pow_eq_self (Nat.gcd_pos_of_pos_left b ha).ne']
  · rw [← Nat.factorization_lcm ha.ne' hb.ne', Nat.prod_factorization_pow_eq_self (Nat.lcm_ne_zero ha.ne' hb.ne')]

/-- obrazec: »\text{HCF}(a, b) \times \text{LCM}(a, b) = a \times b« -/
theorem hcf_krat_lcm (a b D v : ℕ) (ha : 0 < a) (hb : 0 < b) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b} D)
    (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} v) : D * v = a * b := by
  rw [nsd_je_gcd a b D ha hD, nsv_je_lcm a b v ha hb hv, Nat.gcd_mul_lcm]

/-- obrazec: »\text{HCF}(a, b, c) = \text{HCF}(\text{HCF}(a, b), c)« -/
theorem hcf_treh (a b c D : ℕ) (ha : 0 < a) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b ∧ d ∣ c} D) :
    D = Nat.gcd (Nat.gcd a b) c :=
  le_antisymm
    (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left c (Nat.gcd_pos_of_pos_left b ha))
      (Nat.dvd_gcd (Nat.dvd_gcd hD.1.1 hD.1.2.1) hD.1.2.2))
    (hD.2 ⟨(Nat.gcd_dvd_left _ c).trans (Nat.gcd_dvd_left a b), (Nat.gcd_dvd_left _ c).trans (Nat.gcd_dvd_right a b),
      Nat.gcd_dvd_right _ c⟩)

/-- Osnovni izrek aritmetike: n ≠ 0 je produkt potenc praštevil z eksponenti n.factorization in razcep je enoličen.
obrazec: »N = p_1^{a_1} \times p_2^{a_2} \times \dots« -/
theorem osnovni_izrek (n : ℕ) (hn : n ≠ 0) :
    n.factorization.prod (fun p e => p ^ e) = n ∧
    ∀ f : ℕ →₀ ℕ, (∀ p ∈ f.support, p.Prime) → f.prod (fun p e => p ^ e) = n → f = n.factorization :=
  ⟨Nat.prod_factorization_pow_eq_self hn, fun _ hf h => (Nat.eq_factorization_iff hn hf).2 h⟩

/-- Število deliteljev n = p₁^{e₁} p₂^{e₂} ⋯ (n ≠ 0).
obrazec: »n = p_1^{e_1} \cdot p_2^{e_2} \cdots \;\Rightarrow\; \text{deliteljev je } (e_1 + 1)(e_2 + 1)\cdots« -/
theorem stevilo_deliteljev_splosno (n : ℕ) (hn : n ≠ 0) :
    n.divisors.card = ∏ p ∈ n.primeFactors, (n.factorization p + 1) :=
  Nat.card_divisors hn

/-- Število deliteljev pᵃ qᵇ rᶜ za različna praštevila p, q, r.
obrazec: »n = p^a q^b r^c \Rightarrow \text{deliteljev je } (a+1)(b+1)(c+1)« -/
theorem stevilo_deliteljev_treh (p q r a b c : ℕ) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hpq : p ≠ q)
    (hpr : p ≠ r) (hqr : q ≠ r) : (p ^ a * q ^ b * r ^ c).divisors.card = (a + 1) * (b + 1) * (c + 1) := by
  have h1 : Nat.Coprime (p ^ a) (q ^ b) := Nat.Coprime.pow a b ((Nat.coprime_primes hp hq).2 hpq)
  have h2 : Nat.Coprime (p ^ a * q ^ b) (r ^ c) :=
    Nat.Coprime.mul_left (Nat.Coprime.pow a c ((Nat.coprime_primes hp hr).2 hpr))
      (Nat.Coprime.pow b c ((Nat.coprime_primes hq hr).2 hqr))
  rw [Nat.Coprime.card_divisors_mul h2, Nat.Coprime.card_divisors_mul h1, Nat.divisors_prime_pow hp,
    Nat.divisors_prime_pow hq, Nat.divisors_prime_pow hr]
  simp

/-- Legendrova formula: v_p(n!) = ⌊n/p⌋ + ⌊n/p²⌋ + … (vsota do potence, ki preseže n).
obrazec: »v_p(n!) = \left\lfloor \tfrac{n}{p} \right\rfloor + \left\lfloor \tfrac{n}{p^2} \right\rfloor + \ldots« -/
theorem legendre (p n b : ℕ) (hp : p.Prime) (hb : Nat.log p n < b) :
    multiplicity p n.factorial = ∑ i ∈ Finset.Ico 1 b, n / p ^ i :=
  haveI := Fact.mk hp
  multiplicity_factorial hb

/-- Dvig eksponenta za p = 2 pri sodem n (a > 1 lih).
obrazec: »v_2(a^n - 1) = v_2(a-1) + v_2(a+1) + v_2(n) - 1«
pogoj: »a \text{ lih},\ n \text{ sod}« -/
theorem dvig_eksponenta (a n : ℕ) (ha : 1 < a) (hodd : ¬2 ∣ a) (hn : n ≠ 0) (he : Even n) :
    multiplicity 2 (a ^ n - 1) = multiplicity 2 (a - 1) + multiplicity 2 (a + 1) + multiplicity 2 n - 1 := by
  have := Nat.multiplicity_pow_two_sub_one ha hodd hn he
  omega

/-- Vsako naravno x ≠ 0 je 2ᵏ · m z lihim m.
obrazec: »x = 2^k m, \; m \text{ lih}« -/
theorem dve_na_k_krat_liho (x : ℕ) (hx : x ≠ 0) : ∃ k m, Odd m ∧ x = 2 ^ k * m := Nat.exists_eq_two_pow_mul_odd hx

/-- Dirichletov princip: n > p(k − 1) predmetov (s) v p predalih (t) ⇒ v nekem predalu je vsaj k predmetov.
obrazec: »n > p(k - 1) \Rightarrow \text{v nekem predalu je vsaj } k« -/
theorem dirichlet {α β : Type*} [DecidableEq β] (s : Finset α) (t : Finset β) (f : α → β) (k : ℕ)
    (hf : ∀ a ∈ s, f a ∈ t) (h : s.card > t.card * (k - 1)) : ∃ y ∈ t, k ≤ (s.filter fun x => f x = y).card := by
  obtain ⟨y, hy, hc⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to hf h
  exact ⟨y, hy, by omega⟩

/-- Funkcija na pozitivnih naravnih številih s f(xy) = f(x) + f(y).
obrazec: »f(xy) = f(x) + f(y) \Rightarrow f(2^i 3^j) = i f(2) + j f(3)« -/
theorem logaritemska_funkcija (f : ℕ → ℝ) (hf : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y) (i j : ℕ) :
    f (2 ^ i * 3 ^ j) = i * f 2 + j * f 3 := by
  have h1 : f 1 = 0 := by
    have := hf 1 1 one_pos one_pos
    rw [mul_one] at this
    linarith
  have hp : ∀ p : ℕ, 0 < p → ∀ n : ℕ, f (p ^ n) = n * f p := by
    intro p hp n
    induction n with
    | zero => simp [h1]
    | succ n ih =>
      rw [pow_succ, hf _ _ (pow_pos hp n) hp, ih]
      push_cast
      ring
  rw [hf _ _ (by positivity) (by positivity), hp 2 (by norm_num), hp 3 (by norm_num)]

/-- Linearna rekurzija a_{n+1} = m·a_n + c (m ≠ 1).
obrazec: »a_n + \tfrac{c}{m-1} = \left(a_1 + \tfrac{c}{m-1}\right) m^{n-1}« -/
theorem linearna_rekurzija (a : ℕ → ℝ) (m c : ℝ) (hm : m ≠ 1) (h : ∀ n, a (n + 1) = m * a n + c) (n : ℕ)
    (hn : 1 ≤ n) : a n + c / (m - 1) = (a 1 + c / (m - 1)) * m ^ (n - 1) := by
  have hm' : m - 1 ≠ 0 := sub_ne_zero.2 hm
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  rw [Nat.add_sub_cancel_left]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← add_assoc, h, pow_succ, ← mul_assoc, ← ih]
    field_simp
    ring

/-! ## Neenakosti -/

/-- AG neenakost za dve nenegativni števili.
obrazec: »u + v \ge 2\sqrt{uv}«
pogoj: »u, v \ge 0« -/
theorem ag_dve (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) : u + v ≥ 2 * √(u * v) := by
  rw [Real.sqrt_mul hu]
  nlinarith [sq_nonneg (√u - √v), Real.sq_sqrt hu, Real.sq_sqrt hv]

/-- obrazec: »uv \le \left(\dfrac{u + v}{2}\right)^2« -/
theorem produkt_le_kvadrat_sredine (u v : ℝ) : u * v ≤ ((u + v) / 2) ^ 2 := by
  nlinarith [sq_nonneg (u - v)]

/-- AG neenakost za tri nenegativna števila (∛ kot potenca 1/3).
obrazec: »u + v + w \ge 3\sqrt[3]{uvw}«
pogoj: »u, v, w \ge 0« -/
theorem ag_tri (u v w : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) : u + v + w ≥ 3 * (u * v * w) ^ (1 / 3 : ℝ) := by
  have h := Real.geom_mean_le_arith_mean3_weighted (w₁ := 1 / 3) (w₂ := 1 / 3) (w₃ := 1 / 3) (by norm_num)
    (by norm_num) (by norm_num) hu hv hw (by norm_num)
  rw [Real.mul_rpow (mul_nonneg hu hv) hw, Real.mul_rpow hu hv]
  linarith

/-- Neenakost Cauchy–Schwarz v treh razsežnostih.
obrazec: »(ax + by + cz)^2 \le (a^2 + b^2 + c^2)(x^2 + y^2 + z^2)« -/
theorem cauchy_schwarz_3 (a b c x y z : ℝ) :
    (a * x + b * y + c * z) ^ 2 ≤ (a ^ 2 + b ^ 2 + c ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2) := by
  nlinarith [sq_nonneg (a * y - b * x), sq_nonneg (a * z - c * x), sq_nonneg (b * z - c * y)]

/-- Engelova oblika (Titu), x, y > 0.
obrazec: »\dfrac{u^2}{x} + \dfrac{v^2}{y} \ge \dfrac{(u+v)^2}{x+y}«
pogoj: »x, y > 0« -/
theorem titu (u v x y : ℝ) (hx : 0 < x) (hy : 0 < y) : u ^ 2 / x + v ^ 2 / y ≥ (u + v) ^ 2 / (x + y) := by
  rw [ge_iff_le, div_add_div _ _ hx.ne' hy.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [sq_nonneg (u * y - v * x), mul_pos hx hy]

/-- Neenakost o preurejanju: pri enako urejenih a, b je ∑ aᵢ b_{σ(i)} med obratno in enako urejeno vsoto.
obrazec: »a_1 \le \ldots \le a_n, \; b_1 \le \ldots \le b_n \Rightarrow \sum a_i b_{n+1-i} \le \sum a_i b_{\sigma(i)} \le \sum a_i b_i« -/
theorem preurejanje {n : ℕ} (a b : Fin n → ℝ) (ha : Monotone a) (hb : Monotone b) (σ : Equiv.Perm (Fin n)) :
    ∑ i, a i * b (Fin.rev i) ≤ ∑ i, a i * b (σ i) ∧ ∑ i, a i * b (σ i) ≤ ∑ i, a i * b i := by
  constructor
  · have hanti : Antivary a (b ∘ Fin.rev) := fun i j hij =>
      ha (Fin.rev_lt_rev.1 (lt_of_not_ge fun h => hij.not_ge (hb h))).le
    have := hanti.sum_smul_le_sum_smul_comp_perm (σ := σ.trans Fin.revPerm)
    simpa [Function.comp, smul_eq_mul] using this
  · have := (ha.monovary hb).sum_smul_comp_perm_le_sum_smul (σ := σ)
    simpa [smul_eq_mul] using this

/-! ## Polinomi in racionalne funkcije -/

/-- Izrek o ostanku: p(x) = (x − c)k(x) + o z ostankom o = p(c) (deljenje z ostankom je enolično: vsak zapis
p = (x − c)k + o s konstanto o ima o = p(c)); c je ničla natanko tedaj, ko p = (x − c)k(x).
obrazec: »p(x) = (x - c)\,k(x) + p(c)«
obrazec: »p(x) = (x - c)\,k(x) + o«
obrazec: »p(c) = \text{ostanek pri deljenju z } x - c«
obrazec: »\text{remainder} = p(a)«
obrazec: »p(a) = \text{remainder}«
obrazec: »p(x) = (x - x_1)\,k(x)« -/
theorem izrek_o_ostanku (p : ℝ[X]) (c : ℝ) :
    p = (X - C c) * (p /ₘ (X - C c)) + C (p.eval c) ∧ p %ₘ (X - C c) = C (p.eval c) ∧
    (∀ k : ℝ[X], ∀ o : ℝ, p = (X - C c) * k + C o → o = p.eval c) ∧
    (p.IsRoot c ↔ (X - C c) * (p /ₘ (X - C c)) = p) := by
  refine ⟨?_, modByMonic_X_sub_C_eq_C_eval p c, fun k o h => ?_, mul_divByMonic_eq_iff_isRoot.symm⟩
  · rw [← modByMonic_X_sub_C_eq_C_eval, add_comm, modByMonic_add_div p (X - C c)]
  · have := congrArg (eval c) h
    simp only [eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, zero_add] at this
    exact this.symm

/-- Ostanek pri deljenju z ax − b (a ≠ 0) je p(b/a).
obrazec: »\text{remainder} = p\left(\dfrac{b}{a}\right)« -/
theorem ostanek_linearni (p : ℝ[X]) (a b : ℝ) (ha : a ≠ 0) :
    (∃ k : ℝ[X], p = (C a * X - C b) * k + C (p.eval (b / a))) ∧
    ∀ k : ℝ[X], ∀ o : ℝ, p = (C a * X - C b) * k + C o → o = p.eval (b / a) := by
  have e1 : C a * X - C b = C a * (X - C (b / a)) := by
    rw [mul_sub, ← C_mul, ← mul_div_assoc, mul_div_cancel_left₀ b ha]
  have e2 : C a * C a⁻¹ = (1 : ℝ[X]) := by rw [← C_mul, mul_inv_cancel₀ ha, C_1]
  constructor
  · refine ⟨C a⁻¹ * (p /ₘ (X - C (b / a))), ?_⟩
    have h := (izrek_o_ostanku p (b / a)).1
    rw [e1]
    linear_combination h + (-((X - C (b / a)) * (p /ₘ (X - C (b / a))))) * e2
  · intro k o h
    have := congrArg (eval (b / a)) h
    rw [e1] at this
    simp only [eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, mul_zero, zero_mul, zero_add] at this
    exact this.symm

/-- Prosti člen in vsota koeficientov polinoma.
obrazec: »a_0 = p(0)«
obrazec: »a_n + a_{n-1} + \ldots + a_0 = p(1)«
obrazec: »\text{vsota koeficientov} = p(1)«
obrazec: »\text{sum of coefficients} = f(1)« -/
theorem koeficienti (p : ℝ[X]) :
    p.coeff 0 = p.eval 0 ∧ ∑ i ∈ Finset.range (p.natDegree + 1), p.coeff i = p.eval 1 := by
  refine ⟨coeff_zero_eq_eval_zero p, ?_⟩
  rw [eval_eq_sum_range]
  simp

/-- Vsota koeficientov polinoma dveh spremenljivk je f(1, 1).
obrazec: »\text{sum of coefficients} = f(1, 1)« -/
theorem koeficienti_dveh (f : MvPolynomial (Fin 2) ℝ) :
    ∑ d ∈ f.support, f.coeff d = MvPolynomial.eval (fun _ => 1) f := by
  rw [MvPolynomial.eval_eq]
  simp

/-- Stopnja in vodilni koeficient produkta neničelnih polinomov.
obrazec: »\text{st}(p \cdot q) = \text{st}(p) + \text{st}(q)«
obrazec: »a_n(p \cdot q) = a_n(p) \cdot a_n(q)« -/
theorem stopnja_produkta (p q : ℝ[X]) (hp : p ≠ 0) (hq : q ≠ 0) :
    (p * q).natDegree = p.natDegree + q.natDegree ∧ (p * q).leadingCoeff = p.leadingCoeff * q.leadingCoeff :=
  ⟨natDegree_mul hp hq, leadingCoeff_mul p q⟩

/-- Polinom stopnje 3 s tremi različnimi ničlami je a(x − x₁)(x − x₂)(x − x₃), a vodilni koeficient.
obrazec: »p(x) = a(x - x_1)(x - x_2)(x - x_3)«
pogoj: »x_1, x_2, x_3 \text{ različne}« -/
theorem kubicni_razcep (p : ℝ[X]) (x₁ x₂ x₃ : ℝ) (hd : p.natDegree = 3) (h12 : x₁ ≠ x₂) (h13 : x₁ ≠ x₃)
    (h23 : x₂ ≠ x₃) (h1 : p.IsRoot x₁) (h2 : p.IsRoot x₂) (h3 : p.IsRoot x₃) :
    p = C p.leadingCoeff * ((X - C x₁) * (X - C x₂) * (X - C x₃)) := by
  have hp : p ≠ 0 := by rintro rfl; simp at hd
  have hs : ({x₁, x₂, x₃} : Multiset ℝ) ≤ p.roots := by
    rw [Multiset.le_iff_subset (by simp [h12, h13, h23])]
    intro x hx
    simp only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hx
    rw [mem_roots hp]
    rcases hx with rfl | rfl | rfl <;> assumption
  have hc : Multiset.card p.roots = p.natDegree := by
    refine le_antisymm (card_roots' p) ?_
    rw [hd]
    simpa using Multiset.card_le_card hs
  have he : p.roots = {x₁, x₂, x₃} := (Multiset.eq_of_le_of_card_le hs (by rw [hc, hd]; simp)).symm
  conv_lhs => rw [← C_leadingCoeff_mul_prod_multiset_X_sub_C hc, he]
  simp [mul_assoc]

/-- Vodoravna asimptota racionalne funkcije p/q (v +∞ in v −∞): pri st(p) < st(q) je y = 0, pri st(p) = st(q) je y = aₙ/bₙ
(količnik vodilnih koeficientov). Pri q = 0 (ni racionalna funkcija) velja trivialno, ker je x/0 = 0.
obrazec: »\text{st}(p) < \text{st}(q):\ y = 0«
obrazec: »\text{st}(p) = \text{st}(q):\ y = \dfrac{a_n}{b_n}« -/
theorem asimptota_racionalne (p q : ℝ[X]) :
    (p.degree < q.degree → Tendsto (fun x => p.eval x / q.eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => p.eval x / q.eval x) atBot (𝓝 0)) ∧
    (p.natDegree = q.natDegree →
      Tendsto (fun x => p.eval x / q.eval x) atTop (𝓝 (p.leadingCoeff / q.leadingCoeff)) ∧
      Tendsto (fun x => p.eval x / q.eval x) atBot (𝓝 (p.leadingCoeff / q.leadingCoeff))) := by
  refine ⟨fun h => ⟨(isLittleO_atTop_of_degree_lt (P := p) (Q := q) h).tendsto_div_nhds_zero,
    (isLittleO_atBot_of_degree_lt (P := p) (Q := q) h).tendsto_div_nhds_zero⟩, fun hd => ⟨?_, ?_⟩⟩
  · have h := (isEquivalent_atTop_div (P := p) (Q := q)).symm
    simp only [hd, sub_self, zpow_zero, mul_one] at h
    exact h.tendsto_nhds tendsto_const_nhds
  · have h := (isEquivalent_atBot_div (P := p) (Q := q)).symm
    simp only [hd, sub_self, zpow_zero, mul_one] at h
    exact h.tendsto_nhds tendsto_const_nhds

/-- Obrazec y = aₙ/bₙ brez pogoja velja le pri enakih stopnjah števca in imenovalca.
obrazec: »y = \dfrac{a_n}{b_n}«
pogoj: »\text{st}(p) = \text{st}(q)« -/
theorem asimptota_enake_stopnje (p q : ℝ[X]) (_hq : q ≠ 0) (hd : p.natDegree = q.natDegree) :
    Tendsto (fun x => p.eval x / q.eval x) atTop (𝓝 (p.leadingCoeff / q.leadingCoeff)) ∧
    Tendsto (fun x => p.eval x / q.eval x) atBot (𝓝 (p.leadingCoeff / q.leadingCoeff)) :=
  (asimptota_racionalne p q).2 hd

/-- Poševna asimptota, zadnji korak: pri f = k + o/q s st(o) < st(q) gre f − k proti 0 v +∞ in v −∞. Povezavo s
količnikom deljenja p : q in st(k) = 1 dokaže `posevna_asimptota_kolicnik`.
obrazec: »f(x) = k(x) + \dfrac{o}{q(x)}\ \Rightarrow\ y = k(x)« -/
theorem posevna_asimptota (k o q : ℝ[X]) (h : o.degree < q.degree) :
    Tendsto (fun x => (k.eval x + o.eval x / q.eval x) - k.eval x) atTop (𝓝 0) ∧
    Tendsto (fun x => (k.eval x + o.eval x / q.eval x) - k.eval x) atBot (𝓝 0) := by
  simpa using (asimptota_racionalne o q).1 h

/-- Racionalna funkcija p/q (q ≠ 0) z deljenjem p = q·k + o, st(o) < st(q): graf se v ±∞ približuje grafu količnika
k; pri st(p) = st(q) + 1 je st(k) = 1, torej je asimptota premica (poševna asimptota).
obrazec: »f(x) = k(x) + \dfrac{o}{q(x)}\ \Rightarrow\ y = k(x)« -/
theorem posevna_asimptota_kolicnik (p q k o : ℝ[X]) (hq : q ≠ 0) (hp : p = q * k + o) (ho : o.degree < q.degree) :
    Tendsto (fun x => p.eval x / q.eval x - k.eval x) atTop (𝓝 0) ∧
    Tendsto (fun x => p.eval x / q.eval x - k.eval x) atBot (𝓝 0) ∧
    (p.natDegree = q.natDegree + 1 → k.natDegree = 1) := by
  have hf : ∀ x, q.eval x ≠ 0 → p.eval x / q.eval x - k.eval x = o.eval x / q.eval x := fun x hx => by
    rw [hp, eval_add, eval_mul]
    field_simp
    ring
  have h := (asimptota_racionalne o q).1 ho
  refine ⟨h.1.congr' ?_, h.2.congr' ?_, fun hd => ?_⟩
  · filter_upwards [eventually_atTop_not_isRoot hq] with x hx
    exact (hf x hx).symm
  · filter_upwards [eventually_atBot_not_isRoot hq] with x hx
    exact (hf x hx).symm
  · have hk : k ≠ 0 := by
      rintro rfl
      rw [mul_zero, zero_add] at hp
      rw [hp] at hd
      have := natDegree_lt_natDegree (p := o) (by rintro rfl; simp at hd) ho
      omega
    have hdeg : (q * k).degree = q.degree + k.degree := degree_mul
    have hlt : o.degree < (q * k).degree := by
      rw [hdeg]
      calc o.degree < q.degree := ho
        _ ≤ q.degree + k.degree := by
          rw [degree_eq_natDegree hq, degree_eq_natDegree hk]
          exact_mod_cast Nat.le_add_right _ _
    rw [hp, natDegree_add_eq_left_of_degree_lt hlt, natDegree_mul hq hk] at hd
    omega

/-! ## Binomski izrek in vrste -/

/-- Splošni člen binomskega razvoja: (a + b)ⁿ = ∑ T_{k+1}, T_{k+1} = C(n, k) a^{n−k} b^k.
obrazec: »T_{k+1} = \dbinom{n}{k} a^{n-k} b^k«
obrazec: »T_{r+1} = \binom{n}{r} a^{n-r} b^{r}« -/
theorem splosni_clen (a b : ℝ) (n : ℕ) :
    (a + b) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * a ^ (n - k) * b ^ k := by
  rw [add_comm, add_pow]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- obrazec: »(1 + ax)^n = 1 + \dbinom{n}{1}ax + \dbinom{n}{2}a^2x^2 + \dots« -/
theorem binom_1_ax (a x : ℝ) (n : ℕ) :
    (1 + a * x) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * a ^ k * x ^ k := by
  rw [add_comm, add_pow]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- obrazec: »\binom{n}{r} = \binom{n}{n-r}« -/
theorem simetrija_binoma (n r : ℕ) (h : r ≤ n) : n.choose r = n.choose (n - r) := (Nat.choose_symm h).symm

/-- Geometrijska vrsta a + aq + aq² + … (a ≠ 0) je konvergentna (delne vsote imajo limito) natanko tedaj, ko |q| < 1.
obrazec: »\text{vrsta je konvergentna} \iff |q| < 1« -/
theorem geometrijska_konvergenca (a q : ℝ) (ha : a ≠ 0) :
    (∃ S, Tendsto (fun n => ∑ i ∈ Finset.range n, a * q ^ i) atTop (𝓝 S)) ↔ |q| < 1 := by
  constructor
  · rintro ⟨S, hS⟩
    have h1 : Tendsto (fun n => a * q ^ n) atTop (𝓝 0) := by
      have := (hS.comp (tendsto_add_atTop_nat 1)).sub hS
      rw [sub_self] at this
      refine this.congr fun n => ?_
      simp [Function.comp, Finset.sum_range_succ]
    have h2 : Tendsto (fun n => q ^ n) atTop (𝓝 0) := by
      simpa [ha] using h1.const_mul a⁻¹
    by_contra hq
    have h3 : ∀ n, 1 ≤ |q ^ n| := fun n => by
      rw [abs_pow]
      exact one_le_pow₀ (not_lt.1 hq)
    have h4 := ge_of_tendsto' ((continuous_abs.tendsto 0).comp h2) fun n => h3 n
    norm_num at h4
  · intro hq
    have := (summable_geometric_iff_norm_lt_one.2 (by rwa [Real.norm_eq_abs])).mul_left a
    exact ⟨_, this.hasSum.tendsto_sum_nat⟩

/-! ## Finančna matematika -/

/-- Varčevanje: vloga V na začetku vsakega od n let, obrestovalni faktor r ≠ 1; stanje ob koncu n-tega leta.
obrazec: »G_n = V r \dfrac{r^n - 1}{r - 1}« -/
theorem varcevanje (V r : ℝ) (n : ℕ) (hr : r ≠ 1) :
    ∑ k ∈ Finset.range n, V * r ^ (k + 1) = V * r * ((r ^ n - 1) / (r - 1)) := by
  rw [← geom_sum_eq hr n, Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- Sedanja vrednost: G = G₀rᵏ (r ≠ 0).
obrazec: »G_0 = \dfrac{G}{r^k}« -/
theorem sedanja_vrednost (G G₀ r : ℝ) (k : ℕ) (hr : r ≠ 0) (h : G = G₀ * r ^ k) : G₀ = G / r ^ k := by
  rw [h, mul_div_cancel_right₀ _ (pow_ne_zero k hr)]

/-- Anuitetno odplačevanje posojila G₀ z obrokom a ob koncu obdobja (r ≠ 1): dolg D₀ = G₀, D_{k+1} = D_k r − a;
obresti v (k+1)-tem obdobju o_{k+1} = D_k(r − 1), razdolžnina R_{k+1} = a − o_{k+1}. Če je D_n = 0 (posojilo
odplačano), sledijo enačba anuitete, vsota razdolžnin G₀ in vsota obresti na − G₀.
obrazec: »D_k = G_0 r^k - a \cdot \dfrac{r^k - 1}{r - 1}«
obrazec: »G_0 r^n = a \cdot \dfrac{r^n - 1}{r - 1}«
obrazec: »a = G_0 \cdot \dfrac{r^n (r - 1)}{r^n - 1}«
obrazec: »R_1 + R_2 + \dots + R_n = G_0«
obrazec: »o = n \cdot a - G_0« -/
theorem anuiteta (G₀ a r : ℝ) (D : ℕ → ℝ) (hr : r ≠ 1) (h0 : D 0 = G₀) (hD : ∀ k, D (k + 1) = D k * r - a)
    (n : ℕ) :
    (∀ k, D k = G₀ * r ^ k - a * ((r ^ k - 1) / (r - 1))) ∧
    (D n = 0 → G₀ * r ^ n = a * ((r ^ n - 1) / (r - 1))) ∧
    (D n = 0 → r ^ n ≠ 1 → a = G₀ * (r ^ n * (r - 1) / (r ^ n - 1))) ∧
    (D n = 0 → ∑ k ∈ Finset.range n, (a - D k * (r - 1)) = G₀) ∧
    (D n = 0 → ∑ k ∈ Finset.range n, D k * (r - 1) = n * a - G₀) := by
  have hr1 : r - 1 ≠ 0 := sub_ne_zero.2 hr
  have hk : ∀ k, D k = G₀ * r ^ k - a * ((r ^ k - 1) / (r - 1)) := by
    intro k
    induction k with
    | zero => simp [h0]
    | succ k ih =>
      rw [hD, ih]
      field_simp
      ring
  have h2 : D n = 0 → G₀ * r ^ n = a * ((r ^ n - 1) / (r - 1)) := fun h => by
    have := hk n
    linarith
  have hR : D n = 0 → ∑ k ∈ Finset.range n, (a - D k * (r - 1)) = G₀ := fun h => by
    have e : ∀ k, a - D k * (r - 1) = D k - D (k + 1) := fun k => by rw [hD]; ring
    simp only [e]
    rw [Finset.sum_range_sub', h0, h, sub_zero]
  refine ⟨hk, h2, fun h hn => ?_, hR, fun h => ?_⟩
  · have h2' : G₀ * r ^ n * (r - 1) = a * (r ^ n - 1) := by
      rw [h2 h, mul_assoc, div_mul_cancel₀ _ hr1]
    rw [mul_div_assoc', eq_div_iff (sub_ne_zero.2 hn)]
    linear_combination -h2'
  · have e := hR h
    have e2 : ∑ k ∈ Finset.range n, D k * (r - 1) =
        ∑ k ∈ Finset.range n, (a - (a - D k * (r - 1))) := Finset.sum_congr rfl fun k _ => by ring
    rw [e2, Finset.sum_sub_distrib, e, Finset.sum_const, Finset.card_range, nsmul_eq_mul]

/-! ## Gibanje, kazalci, tortni prikaz -/

/-- Povprečna hitrost na poti s tja (v₁) in s nazaj (v₂), s, v₁, v₂ > 0: celotna pot deljeno s celotnim časom.
obrazec: »\bar{v} = \dfrac{2s}{\frac{s}{v_1} + \frac{s}{v_2}} = \dfrac{2 v_1 v_2}{v_1 + v_2}« -/
theorem povprecna_hitrost (s v₁ v₂ : ℝ) (hs : 0 < s) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    2 * s / (s / v₁ + s / v₂) = 2 * v₁ * v₂ / (v₁ + v₂) := by
  field_simp
  ring

/-- Kazalca se vrtita enakomerno: minutni naredi poln krog (2π) v 60 minutah, urni v 12 urah (720 minutah); ob h:m je
od številke 12 minuli čas 60h + m minut (minutni kazalec: m minut). Kot v radianih (30° = π/6, 0,5° = π/360, 6° = π/30).
obrazec: »\alpha_{\text{urni}} = 30^\circ \cdot h + 0{,}5^\circ \cdot m«
obrazec: »\alpha_{\text{minutni}} = 6^\circ \cdot m«
obrazec: »\varphi_{\text{min}} = 6^\circ \cdot m«
obrazec: »\varphi_{\text{ura}} = 30^\circ \cdot h + 0{,}5^\circ \cdot m« -/
theorem kazalca (h m φu φm : ℝ) (hu : φu = 2 * π * ((60 * h + m) / 720)) (hm : φm = 2 * π * (m / 60)) :
    φu = π / 6 * h + π / 360 * m ∧ φm = π / 30 * m := by
  constructor
  · rw [hu]
    ring
  · rw [hm]
    ring

/-- Tortni prikaz: izsek s frekvenco k od N podatkov ima sredinski kot α = (k/N)·360° (definicija); od tod k in N, pri
deležu p = (k/N)·100 % pa α = p·3,6°. N, k ≠ 0.
obrazec: »k = \dfrac{\alpha}{360^\circ} \cdot N«
obrazec: »N = \dfrac{360^\circ}{\alpha} \cdot k«
obrazec: »\alpha = p \cdot 3{,}6^\circ« -/
theorem tortni_prikaz (α k N p : ℝ) (hN : N ≠ 0) (hk : k ≠ 0) (h : α = k / N * (2 * π)) (hp : p = k / N * 100) :
    k = α / (2 * π) * N ∧ N = 2 * π / α * k ∧ α = p * (2 * π / 100) := by
  have hπ : π ≠ 0 := pi_pos.ne'
  refine ⟨?_, ?_, ?_⟩
  · rw [h]
    field_simp
  · rw [h]
    field_simp
  · rw [h, hp]
    ring

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

private lemma narasca_12 : Monotone ![(1 : ℝ), 2] :=
  Fin.monotone_iff_le_succ.2 fun i => by fin_cases i; norm_num

private lemma narasca_34 : Monotone ![(3 : ℝ), 4] :=
  Fin.monotone_iff_le_succ.2 fun i => by fin_cases i; norm_num

private lemma gcd_najvecji (a b : ℕ) (ha : 0 < a) : IsGreatest {d | d ∣ a ∧ d ∣ b} (Nat.gcd a b) :=
  ⟨⟨Nat.gcd_dvd_left a b, Nat.gcd_dvd_right a b⟩,
    fun _ hd => Nat.le_of_dvd (Nat.gcd_pos_of_pos_left b ha) (Nat.dvd_gcd hd.1 hd.2)⟩

private lemma lcm_najmanjsi (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} (Nat.lcm a b) :=
  ⟨⟨Nat.lcm_pos ha hb, Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩,
    fun _ hm => Nat.le_of_dvd hm.1 (Nat.lcm_dvd hm.2.1 hm.2.2)⟩

private lemma gcd3_najvecji (a b c : ℕ) (ha : 0 < a) :
    IsGreatest {d | d ∣ a ∧ d ∣ b ∧ d ∣ c} (Nat.gcd (Nat.gcd a b) c) :=
  ⟨⟨(Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_left _ _), (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _),
      Nat.gcd_dvd_right _ _⟩,
    fun _ hd => Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ (Nat.gcd_pos_of_pos_left b ha))
      (Nat.dvd_gcd (Nat.dvd_gcd hd.1 hd.2.1) hd.2.2)⟩

example := vec_stevk 9 10 (by norm_num)
example := dvojiske_stevke 2 5 (by norm_num) (by norm_num)
example := napaka_zaokrozevanja 1.26 0.1 (by norm_num)
example := napaka_vsote 1 2 0.1 0.2 (by norm_num) (by norm_num)
example := nsd_nsv_razcep 4 6 (Nat.gcd 4 6) (Nat.lcm 4 6) (by norm_num) (by norm_num) (gcd_najvecji 4 6 (by norm_num))
  (lcm_najmanjsi 4 6 (by norm_num) (by norm_num))
example := hcf_krat_lcm 4 6 (Nat.gcd 4 6) (Nat.lcm 4 6) (by norm_num) (by norm_num) (gcd_najvecji 4 6 (by norm_num))
  (lcm_najmanjsi 4 6 (by norm_num) (by norm_num))
example := hcf_treh 4 6 8 (Nat.gcd (Nat.gcd 4 6) 8) (by norm_num) (gcd3_najvecji 4 6 8 (by norm_num))
example := osnovni_izrek 12 (by norm_num)
example := stevilo_deliteljev_splosno 12 (by norm_num)
example := stevilo_deliteljev_treh 2 3 5 1 1 1 Nat.prime_two Nat.prime_three Nat.prime_five (by norm_num) (by norm_num)
  (by norm_num)
example := legendre 2 10 4 Nat.prime_two (Nat.log_lt_of_lt_pow (by norm_num) (by norm_num))
example := dvig_eksponenta 3 2 (by norm_num) (by norm_num) (by norm_num) (by decide)
example := dve_na_k_krat_liho 12 (by norm_num)
example := dirichlet ({1, 2, 3} : Finset ℕ) ({0, 1} : Finset ℕ) (fun x => x % 2) 2 (by decide) (by decide)
example := logaritemska_funkcija (fun n => Real.log n) (fun x y hx hy => by
  push_cast
  exact Real.log_mul (Nat.cast_ne_zero.2 hx.ne') (Nat.cast_ne_zero.2 hy.ne')) 1 1
example := linearna_rekurzija (fun n => 2 ^ n - 1) 2 1 (by norm_num) (fun n => by ring) 3 (by norm_num)
example := ag_dve 1 4 (by norm_num) (by norm_num)
example := ag_tri 1 2 3 (by norm_num) (by norm_num) (by norm_num)
example := titu 1 2 3 4 (by norm_num) (by norm_num)
example := preurejanje (![1, 2]) (![3, 4]) narasca_12 narasca_34 (Equiv.swap 0 1)
example := (izrek_o_ostanku (X ^ 2) 1).2.2.1 (X + 1) 1 (by simp only [map_one]; ring)
example := (izrek_o_ostanku (X ^ 2 - 1) 1).2.2.2.1 (by simp)
example := ostanek_linearni (X ^ 2) 2 1 (by norm_num)
example := stopnja_produkta X X X_ne_zero X_ne_zero
example := kubicni_razcep (X * (X - C 1) * (X - C 2)) 0 1 2
  (by compute_degree!)
  (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp) (by simp)
example := (asimptota_racionalne 1 X).1 (by rw [degree_one, degree_X]; norm_num)
example := (asimptota_racionalne X (2 * X)).2 (by rw [natDegree_X, natDegree_mul (by norm_num) X_ne_zero]; simp)
example := posevna_asimptota X 1 X (by rw [degree_one, degree_X]; norm_num)
example := asimptota_enake_stopnje X (2 * X) (mul_ne_zero two_ne_zero X_ne_zero) (by rw [natDegree_X, natDegree_mul (by norm_num) X_ne_zero]; simp)
example := posevna_asimptota_kolicnik (X ^ 2 + 1) X X 1 X_ne_zero (by ring) (by rw [degree_one, degree_X]; norm_num)
example := simetrija_binoma 5 2 (by norm_num)
example := geometrijska_konvergenca 1 (1 / 2) one_ne_zero
example := varcevanje 100 1.02 3 (by norm_num)
example := sedanja_vrednost 4 1 2 2 (by norm_num) (by norm_num)
example := (anuiteta 1 2 2 (fun k => (2 : ℝ) - 2 ^ k) (by norm_num) (by norm_num) (fun k => by ring) 1).1 0
example := (anuiteta 1 2 2 (fun k => (2 : ℝ) - 2 ^ k) (by norm_num) (by norm_num) (fun k => by ring) 1).2.1
  (by norm_num)
example := (anuiteta 1 2 2 (fun k => (2 : ℝ) - 2 ^ k) (by norm_num) (by norm_num) (fun k => by ring) 1).2.2.1
  (by norm_num) (by norm_num)
example := (anuiteta 1 2 2 (fun k => (2 : ℝ) - 2 ^ k) (by norm_num) (by norm_num) (fun k => by ring) 1).2.2.2.1
  (by norm_num)
example := (anuiteta 1 2 2 (fun k => (2 : ℝ) - 2 ^ k) (by norm_num) (by norm_num) (fun k => by ring) 1).2.2.2.2
  (by norm_num)
example := povprecna_hitrost 1 40 60 (by norm_num) (by norm_num) (by norm_num)
example := kazalca 3 30 (2 * π * ((60 * 3 + 30) / 720)) (2 * π * (30 / 60)) rfl rfl
example := tortni_prikaz (1 / 4 * (2 * π)) 1 4 25 (by norm_num) (by norm_num) rfl (by norm_num)

end Evklid.Generatorji.Obrazci5
