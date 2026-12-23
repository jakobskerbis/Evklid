/-
Obrazci generatorjev nalog, tretji sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci2.lean (deljivost, kombinatorika, statistika, premica, odvod, integral,
geometrija, merjenje, verjetnost). Dogovori zapisa so v Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: realna števila (ℝ). Geometrija: evklidski prostor iz Mathliba (`EuclideanGeometry`, `∠`, `dist`); izrek velja
v vsakem realnem prostoru s skalarnim produktom, ravnina in prostor sta posebna primera, primeri so v kompleksni
ravnini ℂ; obstoj trikotnika z danimi stranicami je dokazan v ℂ. Koordinate: `EuclideanSpace ℝ (Fin 2)` (zapis !₂[x, y]). Ploščina in prostornina sta Lebesguova mera
(`volume`). Kot v stopinjah je zapisan v radianih (180° = π, 90° = π/2).
Šolski pomen pojmov: D(a, b) je največji skupni delitelj (IsGreatest), v(a, b) najmanjši pozitivni skupni večkratnik
(IsLeast); nedoločeni integral ∫ f dx = F + C pomeni, da so primitivne funkcije f natanko F + C; pogojna verjetnost
je P(B | A) = P(A ∩ B)/P(A); verjetnostni prostor je poljubna verjetnostna mera (Mathlib).
Šolski pogoji so izpuščeni tam, kjer izrek velja tudi brez njih (izrek je le močnejši).
Ni v Leanu: definicije (obseg kot vsota stranic, aritmetična sredina, P(B | A)), obrazci, ki bi zahtevali lasten
model (ploščina trikotnika ali štirikotnika, površine teles, obseg kroga, stožec, mnogokotniki).
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci3

open Real EuclideanGeometry InnerProductGeometry Filter Topology MeasureTheory

/-! ## Deljivost -/

/-- Največji skupni delitelj (šolski pomen: največji med skupnimi delitelji) je Mathlibov `Nat.gcd`. -/
private lemma nsd_je_gcd (a b D : ℕ) (ha : 0 < a) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b} D) : D = Nat.gcd a b :=
  le_antisymm (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left b ha) (Nat.dvd_gcd hD.1.1 hD.1.2))
    (hD.2 ⟨Nat.gcd_dvd_left a b, Nat.gcd_dvd_right a b⟩)

/-- Najmanjši pozitivni skupni večkratnik je Mathlibov `Nat.lcm`. -/
private lemma nsv_je_lcm (a b v : ℕ) (ha : 0 < a) (hb : 0 < b) (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} v) :
    v = Nat.lcm a b :=
  le_antisymm (hv.2 ⟨Nat.lcm_pos ha hb, Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩)
    (Nat.le_of_dvd hv.1.1 (Nat.lcm_dvd hv.1.2.1 hv.1.2.2))

/-- D(a, b) največji skupni delitelj, v(a, b) najmanjši skupni večkratnik, a, b > 0.
obrazec: »a \cdot b = D(a, b) \cdot v(a, b)«
obrazec: »v(a, b) = \dfrac{a \cdot b}{D(a, b)}«
obrazec: »b = \dfrac{D(a, b) \cdot v(a, b)}{a}« -/
theorem nsd_krat_nsv (a b D v : ℕ) (ha : 0 < a) (hb : 0 < b) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b} D)
    (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m} v) : a * b = D * v ∧ v = a * b / D ∧ b = D * v / a := by
  rw [nsd_je_gcd a b D ha hD, nsv_je_lcm a b v ha hb hv, Nat.gcd_mul_lcm]
  refine ⟨rfl, ?_, (Nat.mul_div_cancel_left b ha).symm⟩
  rw [← Nat.gcd_mul_lcm, Nat.mul_div_cancel_left _ (Nat.gcd_pos_of_pos_left b ha)]

/-- D(a, b, c) največji skupni delitelj treh števil (a > 0).
obrazec: »D(a, b, c) = D(D(a, b), c)« -/
theorem nsd_treh (a b c D : ℕ) (ha : 0 < a) (hD : IsGreatest {d | d ∣ a ∧ d ∣ b ∧ d ∣ c} D) :
    D = Nat.gcd (Nat.gcd a b) c :=
  le_antisymm
    (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left c (Nat.gcd_pos_of_pos_left b ha))
      (Nat.dvd_gcd (Nat.dvd_gcd hD.1.1 hD.1.2.1) hD.1.2.2))
    (hD.2 ⟨(Nat.gcd_dvd_left _ c).trans (Nat.gcd_dvd_left a b), (Nat.gcd_dvd_left _ c).trans (Nat.gcd_dvd_right a b),
      Nat.gcd_dvd_right _ c⟩)

/-- v(a, b, c) najmanjši pozitivni skupni večkratnik treh števil (a, b, c > 0).
obrazec: »v(a, b, c) = v(v(a, b), c)« -/
theorem nsv_treh (a b c v : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hv : IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m ∧ c ∣ m} v) : v = Nat.lcm (Nat.lcm a b) c :=
  le_antisymm
    (hv.2 ⟨Nat.lcm_pos (Nat.lcm_pos ha hb) hc, (Nat.dvd_lcm_left a b).trans (Nat.dvd_lcm_left _ c),
      (Nat.dvd_lcm_right a b).trans (Nat.dvd_lcm_left _ c), Nat.dvd_lcm_right _ c⟩)
    (Nat.le_of_dvd hv.1.1 (Nat.lcm_dvd (Nat.lcm_dvd hv.1.2.1 hv.1.2.2.1) hv.1.2.2.2))

/-- Evklidov korak: a in b imata iste skupne delitelje kot b in a mod b, zato tudi isti največji.
obrazec: »D(a, b) = D(b, a \bmod b)« -/
theorem evklidov_korak (a b : ℕ) :
    {d | d ∣ a ∧ d ∣ b} = {d | d ∣ b ∧ d ∣ a % b} ∧ Nat.gcd a b = Nat.gcd b (a % b) := by
  refine ⟨?_, by rw [Nat.gcd_comm, Nat.gcd_rec, Nat.gcd_comm]⟩
  ext d
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨ha, hb⟩
    exact ⟨hb, (Nat.dvd_mod_iff hb).2 ha⟩
  · rintro ⟨hb, hm⟩
    exact ⟨(Nat.dvd_mod_iff hb).1 hm, hb⟩

/-- Zaporedni števili sta tuji.
obrazec: »D(k, k+1) = 1« -/
theorem zaporedni_tuji (k : ℕ) : Nat.gcd k (k + 1) = 1 := by
  simp

/-- Deljenje z ostankom (b > 0): količnik in ostanek obstajata in sta enolična.
obrazec: »a = bq + r,\quad 0 \le r < b«
obrazec: »n = k \cdot q + o« -/
theorem deljenje_z_ostankom (a b : ℕ) (hb : 0 < b) :
    (a = b * (a / b) + a % b ∧ a % b < b) ∧ ∀ q r, a = b * q + r → r < b → q = a / b ∧ r = a % b := by
  refine ⟨⟨(Nat.div_add_mod a b).symm, Nat.mod_lt a hb⟩, fun q r h hr => ?_⟩
  subst h
  constructor
  · rw [Nat.add_comm, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt hr, zero_add]
  · rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]

/-- Število je deljivo z a in b natanko tedaj, ko je deljivo z v(a, b) (Mathlibov `Nat.lcm`, ki je najmanjši
skupni večkratnik).
obrazec: »\text{deljivo z } a \text{ in } b \iff \text{deljivo z } v(a, b)« -/
theorem deljivo_z_nsv (a b n : ℕ) : a ∣ n ∧ b ∣ n ↔ Nat.lcm a b ∣ n := Nat.lcm_dvd_iff.symm

/-- obrazec: »d \mid x, \; d \mid y \Rightarrow d \mid (px - qy)« -/
theorem deli_kombinacijo (d x y p q : ℤ) (hx : d ∣ x) (hy : d ∣ y) : d ∣ p * x - q * y :=
  (hx.mul_left p).sub (hy.mul_left q)

/-- obrazec: »a \equiv b \pmod m \Rightarrow a^n \equiv b^n \pmod m« -/
theorem kongruenca_potenc (a b m : ℤ) (n : ℕ) (h : a ≡ b [ZMOD m]) : a ^ n ≡ b ^ n [ZMOD m] := h.pow n

/-- obrazec: »(i + m)^k \equiv i^k \pmod m« -/
theorem kongruenca_premik (i m : ℤ) (k : ℕ) : (i + m) ^ k ≡ i ^ k [ZMOD m] := Int.add_modEq_right.pow k

/-- obrazec: »(m - n)^2 \equiv n^2 \pmod m« -/
theorem kongruenca_zrcaljenje (m n : ℤ) : (m - n) ^ 2 ≡ n ^ 2 [ZMOD m] := by
  have h : m - n ≡ -n [ZMOD m] := Int.modEq_iff_dvd.2 ⟨-1, by ring⟩
  simpa using h.pow 2

/-- obrazec: »n \equiv n' \pmod m \Rightarrow n^2 + n + 1 \equiv n'^2 + n' + 1« -/
theorem kongruenca_polinoma (n n' m : ℤ) (h : n ≡ n' [ZMOD m]) : n ^ 2 + n + 1 ≡ n' ^ 2 + n' + 1 [ZMOD m] :=
  ((h.pow 2).add h).add_right 1

/-- Mali Fermatov izrek (p praštevilo, p ∤ a); k je red a po modulu p.
obrazec: »a^{p-1} \equiv 1 \pmod p, \quad k \mid p - 1«
pogoj: »p \text{ praštevilo},\ p \nmid a« -/
theorem mali_fermat (p : ℕ) (hp : p.Prime) (a : ℤ) (ha : ¬ (p : ℤ) ∣ a) :
    a ^ (p - 1) ≡ 1 [ZMOD p] ∧ orderOf (a : ZMod p) ∣ p - 1 := by
  have := Fact.mk hp
  have ha' : (a : ZMod p) ≠ 0 := fun h => ha ((ZMod.intCast_zmod_eq_zero_iff_dvd a p).1 h)
  refine ⟨(ZMod.intCast_eq_intCast_iff _ _ p).1 ?_, ZMod.orderOf_dvd_card_sub_one ha'⟩
  push_cast
  exact ZMod.pow_card_sub_one_eq_one ha'

/-- Število deliteljev pⁿ·qᵐ za različni praštevili p, q.
obrazec: »n = p^a q^b \Rightarrow d(n) = (a+1)(b+1)« -/
theorem stevilo_deliteljev (p q a b : ℕ) (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) :
    (p ^ a * q ^ b).divisors.card = (a + 1) * (b + 1) := by
  have h : Nat.Coprime (p ^ a) (q ^ b) := Nat.Coprime.pow a b ((Nat.coprime_primes hp hq).2 hpq)
  rw [Nat.Coprime.card_divisors_mul h, Nat.divisors_prime_pow hp, Nat.divisors_prime_pow hq]
  simp

/-- Vsota deliteljev σ(pᵃ qᵇ) za različni praštevili p, q.
obrazec: »\sigma(p^a q^b) = (1 + p + \ldots + p^a)(1 + q + \ldots + q^b)« -/
theorem vsota_deliteljev (p q a b : ℕ) (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) :
    ArithmeticFunction.sigma 1 (p ^ a * q ^ b) =
      (∑ i ∈ Finset.range (a + 1), p ^ i) * ∑ i ∈ Finset.range (b + 1), q ^ i := by
  have h : Nat.Coprime (p ^ a) (q ^ b) := Nat.Coprime.pow a b ((Nat.coprime_primes hp hq).2 hpq)
  rw [ArithmeticFunction.isMultiplicative_sigma.map_mul_of_coprime h,
    ArithmeticFunction.sigma_one_apply_prime_pow hp, ArithmeticFunction.sigma_one_apply_prime_pow hq]

/-- Eulerjeva funkcija (v ℚ).
obrazec: »\varphi(n) = n \prod_{p \mid n} \left(1 - \tfrac{1}{p}\right)« -/
theorem eulerjeva_funkcija (n : ℕ) : (Nat.totient n : ℚ) = n * ∏ p ∈ n.primeFactors, (1 - (p : ℚ)⁻¹) :=
  Nat.totient_eq_mul_prod_factors n

/-- Vse celoštevilske rešitve ax + by = c, če je (x₀, y₀) ena rešitev, a in b tuji, b ≠ 0.
obrazec: »x = x_0 + b t, \; y = y_0 - a t«
pogoj: »D(a, b) = 1« -/
theorem diofantska (a b c x₀ y₀ : ℤ) (hab : IsCoprime a b) (hb : b ≠ 0) (h₀ : a * x₀ + b * y₀ = c) (x y : ℤ) :
    a * x + b * y = c ↔ ∃ t : ℤ, x = x₀ + b * t ∧ y = y₀ - a * t := by
  constructor
  · intro h
    have h1 : a * (x - x₀) = b * (y₀ - y) := by linear_combination h - h₀
    obtain ⟨t, ht⟩ : b ∣ x - x₀ := hab.symm.dvd_of_dvd_mul_left ⟨y₀ - y, by linear_combination h1⟩
    refine ⟨t, by linarith, ?_⟩
    have h2 : b * (a * t) = b * (y₀ - y) := by rw [← h1, ht]; ring
    have := mul_left_cancel₀ hb h2
    linarith
  · rintro ⟨t, rfl, rfl⟩
    linear_combination h₀

/-- Zadnja števka je n mod 10.
obrazec: »2 \mid n \iff \text{zadnja števka je soda}« -/
theorem deljivost_z_2 (n : ℕ) : 2 ∣ n ↔ 2 ∣ n % 10 := by omega

/-- Zadnji dve števki sta n mod 100.
obrazec: »4 \mid n \iff \text{zadnji dve števki tvorita število, deljivo s 4}« -/
theorem deljivost_s_4 (n : ℕ) : 4 ∣ n ↔ 4 ∣ n % 100 := by omega

/-- obrazec: »3 \mid n \iff \text{vsota števk je deljiva s 3}« -/
theorem deljivost_s_3 (n : ℕ) : 3 ∣ n ↔ 3 ∣ (Nat.digits 10 n).sum := Nat.three_dvd_iff n

/-- obrazec: »9 \mid n \iff \text{vsota števk je deljiva z 9}« -/
theorem deljivost_z_9 (n : ℕ) : 9 ∣ n ↔ 9 ∣ (Nat.digits 10 n).sum := Nat.nine_dvd_iff n

/-! ## Kombinatorika in množice -/

/-- obrazec: »|A \cup B| = |A| + |B| - |A \cap B|«
obrazec: »n(A \cup B) = n(A) + n(B) - n(A \cap B)«
obrazec: »|X \cup Y| = |X| + |Y| - |X \cap Y|« -/
theorem moc_unije {α : Type*} [DecidableEq α] (A B : Finset α) : (A ∪ B).card = A.card + B.card - (A ∩ B).card :=
  Finset.card_union A B

/-- obrazec: »|A \cup B \cup C| = |A| + |B| + |C| - |A \cap B| - |A \cap C| - |B \cap C| + |A \cap B \cap C|«
obrazec: »n(A \cup B \cup C) = \sum n(A) - \sum n(A \cap B) + n(A \cap B \cap C)« -/
theorem moc_unije_treh {α : Type*} [DecidableEq α] (A B C : Finset α) :
    ((A ∪ B ∪ C).card : ℤ) = A.card + B.card + C.card - (A ∩ B).card - (A ∩ C).card - (B ∩ C).card +
      (A ∩ B ∩ C).card := by
  have h1 := Finset.card_union_add_card_inter (A ∪ B) C
  have h2 := Finset.card_union_add_card_inter A B
  have h3 := Finset.card_union_add_card_inter (A ∩ C) (B ∩ C)
  have e1 : (A ∪ B) ∩ C = A ∩ C ∪ B ∩ C := by ext x; simp only [Finset.mem_inter, Finset.mem_union]; tauto
  have e2 : A ∩ C ∩ (B ∩ C) = A ∩ B ∩ C := by ext x; simp only [Finset.mem_inter]; tauto
  rw [e1] at h1
  rw [e2] at h3
  omega

/-- obrazec: »|A \setminus B| = |A| - |A \cap B|« -/
theorem moc_razlike {α : Type*} [DecidableEq α] (A B : Finset α) : (A \ B).card = A.card - (A ∩ B).card := by
  have := Finset.card_sdiff_add_card_inter A B
  omega

/-- obrazec: »|A \times B| = |A| \cdot |B|« -/
theorem moc_produkta {α β : Type*} (A : Finset α) (B : Finset β) : (A ×ˢ B).card = A.card * B.card :=
  Finset.card_product A B

/-- obrazec: »|\mathcal{P}(A)| = 2^{|A|}« -/
theorem moc_potencne {α : Type*} (A : Finset α) : A.powerset.card = 2 ^ A.card := Finset.card_powerset A

/-- obrazec: »(A \times B) \cap (B \times A) = (A \cap B) \times (A \cap B)« -/
theorem presek_produktov {α : Type*} (A B : Set α) : A ×ˢ B ∩ B ×ˢ A = (A ∩ B) ×ˢ (A ∩ B) := by
  rw [Set.prod_inter_prod, Set.inter_comm B A]

/-- Pravilo produkta: izbira iz m in nato iz n možnosti.
obrazec: »\text{možnosti} = m \cdot n« -/
theorem pravilo_produkta (m n : ℕ) : Fintype.card (Fin m × Fin n) = m * n := by simp

/-- obrazec: »N = n_1 \cdot n_2 \cdot n_3«
obrazec: »N = a \cdot b \cdot c«
obrazec: »\text{možnosti} = a \cdot b \cdot c« -/
theorem pravilo_produkta_tri (a b c : ℕ) : Fintype.card (Fin a × Fin b × Fin c) = a * b * c := by
  simp [mul_assoc]

/-- Pravilo vsote za disjunktni množici.
obrazec: »N = N_1 + N_2« -/
theorem pravilo_vsote {α : Type*} [DecidableEq α] (A B : Finset α) (h : Disjoint A B) :
    (A ∪ B).card = A.card + B.card := Finset.card_union_of_disjoint h

/-- Variacije brez ponavljanja: injektivne preslikave {1..r} → {1..n} (r ≤ n).
obrazec: »V_n^r = \dfrac{n!}{(n - r)!}«
obrazec: »V_n^k = \dfrac{n!}{(n-k)!}« -/
theorem variacije (n r : ℕ) (h : r ≤ n) : Fintype.card (Fin r ↪ Fin n) = n.factorial / (n - r).factorial := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin, Nat.descFactorial_eq_div h]

/-- obrazec: »V_n^2 = n(n - 1)« -/
theorem variacije_2 (n : ℕ) : Fintype.card (Fin 2 ↪ Fin n) = n * (n - 1) := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
  simp [Nat.descFactorial]
  ring

/-- Variacije s ponavljanjem: vse preslikave {1..r} → {1..n}.
obrazec: »\overline{V}_n^r = n^r« -/
theorem variacije_s_ponavljanjem (n r : ℕ) : Fintype.card (Fin r → Fin n) = n ^ r := by simp

/-- Kombinacije: r-elementne podmnožice n-elementne množice (r ≤ n).
obrazec: »C_n^r = \dbinom{n}{r} = \dfrac{n!}{r!(n - r)!}«
obrazec: »\binom{n}{k} = \dfrac{n!}{k!\,(n-k)!}« -/
theorem kombinacije (n r : ℕ) (h : r ≤ n) :
    (Finset.powersetCard r (Finset.range n)).card = n.choose r ∧
      n.choose r = n.factorial / (r.factorial * (n - r).factorial) := by
  refine ⟨by rw [Finset.card_powersetCard, Finset.card_range], Nat.choose_eq_factorial_div_factorial h⟩

/-- Število parov (dvoelementnih podmnožic) n elementov.
obrazec: »\dbinom{n}{2} = \dfrac{n(n - 1)}{2}«
obrazec: »N = \dbinom{n}{2} = \dfrac{n(n - 1)}{2}«
obrazec: »\text{število parov} = \dfrac{n \cdot (n - 1)}{2}« -/
theorem stevilo_parov (n : ℕ) :
    (Finset.powersetCard 2 (Finset.range n)).card = n.choose 2 ∧ n.choose 2 = n * (n - 1) / 2 := by
  refine ⟨by rw [Finset.card_powersetCard, Finset.card_range], Nat.choose_two_right n⟩

/-- obrazec: »\dbinom{n}{3} = \dfrac{n(n - 1)(n - 2)}{3!}« -/
theorem binom_3 (n : ℕ) : n.choose 3 = n * (n - 1) * (n - 2) / Nat.factorial 3 := by
  rw [Nat.choose_eq_descFactorial_div_factorial]
  congr 1
  simp [Nat.descFactorial]
  ring

/-- obrazec: »n! = n \cdot (n - 1)!« -/
theorem fakulteta_rekurzija (n : ℕ) (hn : n ≠ 0) : n.factorial = n * (n - 1).factorial :=
  (Nat.mul_factorial_pred hn).symm

/-- Binomski izrek.
obrazec: »(a + b)^n = \sum_{k=0}^{n} \binom{n}{k} a^{n-k} b^k« -/
theorem binomski_izrek (a b : ℝ) (n : ℕ) :
    (a + b) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * a ^ (n - k) * b ^ k := by
  rw [add_comm, add_pow]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- obrazec: »(ax + b)^n = \sum_{k=0}^{n} \binom{n}{k}(ax)^k b^{n-k}« -/
theorem binomski_izrek_ax_b (a b x : ℝ) (n : ℕ) :
    (a * x + b) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * (a * x) ^ k * b ^ (n - k) := by
  rw [add_pow]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- obrazec: »(1+x)^n=\sum_{r=0}^{n}\binom{n}{r}x^r« -/
theorem binomski_izrek_1_x (x : ℝ) (n : ℕ) :
    (1 + x) ^ n = ∑ r ∈ Finset.range (n + 1), (n.choose r : ℝ) * x ^ r := by
  rw [add_comm, add_pow]
  exact Finset.sum_congr rfl fun r _ => by rw [one_pow]; ring

/-- obrazec: »\binom{n}{0} + \binom{n}{1} + \dots + \binom{n}{n} = 2^n« -/
theorem vsota_binomskih (n : ℕ) : ∑ k ∈ Finset.range (n + 1), n.choose k = 2 ^ n := Nat.sum_range_choose n

/-- Število razmestitev brez negibnih točk D_n (D_n = število permutacij n elementov brez negibne točke), n = m + 2.
obrazec: »D_n = (n-1)(D_{n-1} + D_{n-2}), \; D_1 = 0, \; D_2 = 1« -/
theorem razmestitve (m : ℕ) :
    Fintype.card (derangements (Fin (m + 2))) =
        (m + 1) * (Fintype.card (derangements (Fin m)) + Fintype.card (derangements (Fin (m + 1)))) ∧
      Fintype.card (derangements (Fin 1)) = 0 ∧ Fintype.card (derangements (Fin 2)) = 1 := by
  simp only [card_derangements_eq_numDerangements, Fintype.card_fin]
  exact ⟨numDerangements_add_two m, rfl, rfl⟩

/-- Lema o rokovanju.
obrazec: »\sum \deg(v) = 2 |E|« -/
theorem rokovanje {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * G.edgeFinset.card := G.sum_degrees_eq_twice_card_edges

/-- Bernoullijevo zaporedje n poskusov: izid je množica s uspešnih poskusov, njegova verjetnost p^|s| q^(n−|s|)
(neodvisni poskusi, q = 1 − p). Vsota po vseh izidih je 1, po izidih z natanko k uspehi pa C(n, k) p^k q^(n−k).
obrazec: »P_n(k) = \dbinom{n}{k} p^k q^{n-k}«
obrazec: »P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}« -/
theorem bernoullijeva_formula (n k : ℕ) (p : ℝ) :
    ∑ s ∈ (Finset.univ : Finset (Fin n)).powerset, p ^ s.card * (1 - p) ^ (n - s.card) = 1 ∧
      ∑ s ∈ Finset.powersetCard k (Finset.univ : Finset (Fin n)), p ^ s.card * (1 - p) ^ (n - s.card) =
        n.choose k * p ^ k * (1 - p) ^ (n - k) := by
  constructor
  · have := Finset.sum_pow_mul_eq_add_pow p (1 - p) (Finset.univ : Finset (Fin n))
    simpa using this
  · rw [Finset.sum_congr rfl fun s hs => by rw [(Finset.mem_powersetCard.1 hs).2], Finset.sum_const,
      Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring

/-- Logika izjav (klasična).
obrazec: »\neg(A \wedge B) \equiv \neg A \vee \neg B« -/
theorem de_morgan_in (A B : Prop) : ¬(A ∧ B) ↔ ¬A ∨ ¬B := not_and_or

/-- obrazec: »\neg(A \vee B) \equiv \neg A \wedge \neg B« -/
theorem de_morgan_ali (A B : Prop) : ¬(A ∨ B) ↔ ¬A ∧ ¬B := not_or

/-- obrazec: »\neg(A \Rightarrow B) \equiv A \wedge \neg B« -/
theorem negacija_implikacije (A B : Prop) : ¬(A → B) ↔ A ∧ ¬B := not_imp

/-! ## Statistika -/

/-- Varianca σ² = (1/n)∑(xᵢ − x̄)² z x̄ = (1/n)∑xᵢ (n ≥ 1).
obrazec: »\sigma^2 = \frac{\sum x^2}{n} - \bar{x}^2« -/
theorem varianca (n : ℕ) (hn : n ≠ 0) (x : Fin n → ℝ) :
    (∑ i, (x i - (∑ j, x j) / n) ^ 2) / n = (∑ i, x i ^ 2) / n - ((∑ j, x j) / n) ^ 2 := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn
  simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  field_simp
  ring

/-- Skupna aritmetična sredina dveh skupin (n₁, n₂ ≥ 1).
obrazec: »\bar{x} = \dfrac{n_1 \bar{x}_1 + n_2 \bar{x}_2}{n_1 + n_2}«
obrazec: »\bar{x} = \dfrac{n_A \bar{x}_A + n_B \bar{x}_B}{n_A + n_B}« -/
theorem skupna_sredina (n₁ n₂ : ℕ) (h₁ : n₁ ≠ 0) (h₂ : n₂ ≠ 0) (x : Fin n₁ → ℝ) (y : Fin n₂ → ℝ) :
    (∑ i, Fin.append x y i) / ((n₁ + n₂ : ℕ) : ℝ) =
      (n₁ * ((∑ i, x i) / n₁) + n₂ * ((∑ i, y i) / n₂)) / (n₁ + n₂) := by
  have h₁' : (n₁ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 h₁
  have h₂' : (n₂ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 h₂
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left, Fin.append_right]
  push_cast
  field_simp

/-- Nova sredina po dodani vrednosti x k n vrednostim (n ≥ 1).
obrazec: »\bar{x}_{\text{novo}} = \dfrac{n \cdot \bar{x} + x}{n + 1}« -/
theorem nova_sredina (n : ℕ) (hn : n ≠ 0) (y : Fin n → ℝ) (x : ℝ) :
    (∑ i, (Fin.snoc y x : Fin (n + 1) → ℝ) i) / ((n + 1 : ℕ) : ℝ) = (n * ((∑ i, y i) / n) + x) / (n + 1) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.snoc_castSucc, Fin.snoc_last]
  push_cast
  field_simp

/-! ## Linearna funkcija in premica -/

/-- Točka (x₀, y₀) leži na premici y = kx + n.
obrazec: »n = y_0 - k x_0«
obrazec: »n = y_1 - k \cdot x_1«
obrazec: »n = y_1 - k x_1«
obrazec: »y = kx + n \;\Rightarrow\; n = y_1 - k \cdot x_1« -/
theorem zacetna_vrednost (k n x₀ y₀ : ℝ) (h : y₀ = k * x₀ + n) : n = y₀ - k * x₀ := by linarith

/-- obrazec: »n = f(0)« -/
theorem zacetna_vrednost_f (f : ℝ → ℝ) (k n : ℝ) (hf : ∀ x, f x = k * x + n) : n = f 0 := by
  rw [hf]
  ring

/-- Ničla linearne funkcije (k ≠ 0).
obrazec: »x_0 = -\dfrac{n}{k}«
obrazec: »f(x_0) = 0 \;\Rightarrow\; x_0 = -\dfrac{n}{k}«
obrazec: »kx_0 + n = 0 \Rightarrow x_0 = -\dfrac{n}{k}«
obrazec: »N(0, n),\ x_0 = -\dfrac{n}{k}« -/
theorem nicla_linearne (k n x₀ : ℝ) (hk : k ≠ 0) : k * x₀ + n = 0 ↔ x₀ = -n / k := by
  rw [eq_div_iff hk]
  constructor <;> intro h <;> linarith

/-- obrazec: »x = \dfrac{y - n}{k}«
obrazec: »kx + n = c \;\Rightarrow\; x = \dfrac{c - n}{k}« -/
theorem inverz_linearne (k n x y : ℝ) (hk : k ≠ 0) : k * x + n = y ↔ x = (y - n) / k := by
  rw [eq_div_iff hk]
  constructor <;> intro h <;> linarith

/-- Premica y = kx + n skozi (x₀, y₀).
obrazec: »y - y_0 = k(x - x_0)«
obrazec: »y = y_B + k(x - x_B)« -/
theorem premica_skozi_tocko (k n x₀ y₀ x y : ℝ) (h₀ : y₀ = k * x₀ + n) :
    (y = k * x + n ↔ y - y₀ = k * (x - x₀)) ∧ (y = k * x + n ↔ y = y₀ + k * (x - x₀)) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Linearna funkcija z ničlo x₀.
obrazec: »f(x) = k\,(x - x_0)« -/
theorem linearna_z_niclo (k n x₀ : ℝ) (h : k * x₀ + n = 0) (x : ℝ) : k * x + n = k * (x - x₀) := by
  linear_combination h

/-- Smerni koeficient premice y = kx + n skozi (x₁, y₁) in (x₂, y₂), x₁ ≠ x₂.
obrazec: »k = \dfrac{\Delta y}{\Delta x}«
obrazec: »k = \dfrac{y_B - y_A}{x_B - x_A}«
obrazec: »k = \frac{y_2 - y_1}{x_2 - x_1}« -/
theorem smerni_koeficient (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₁ ≠ x₂) (h₁ : y₁ = k * x₁ + n)
    (h₂ : y₂ = k * x₂ + n) : k = (y₂ - y₁) / (x₂ - x₁) := by
  rw [eq_div_iff (sub_ne_zero.mpr (Ne.symm hx)), h₁, h₂]
  ring

/-- Implicitna oblika ax + by + c = 0 (b ≠ 0) je premica y = kx + n s k = −a/b, n = −c/b.
obrazec: »ax + by + c = 0 \Rightarrow y = -\frac{a}{b}x - \frac{c}{b}«
obrazec: »k = -\frac{a}{b},\ n = -\frac{c}{b}«
obrazec: »k = -\frac{a}{b}«
obrazec: »Ax + By + C = 0 \;\Rightarrow\; k = -\dfrac{A}{B}« -/
theorem implicitna_premica (a b c x y : ℝ) (hb : b ≠ 0) : a * x + b * y + c = 0 ↔ y = -a / b * x + -c / b := by
  rw [show -a / b * x + -c / b = (-a * x - c) / b by ring, eq_div_iff hb]
  constructor <;> intro h <;> linarith

/-- Odseka na oseh premice ax + by + c = 0 (a, b ≠ 0).
obrazec: »m = -\frac{c}{a},\ n = -\frac{c}{b}« -/
theorem odseka (a b c x y : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a * x + b * 0 + c = 0 ↔ x = -c / a) ∧ (a * 0 + b * y + c = 0 ↔ y = -c / b) := by
  rw [eq_div_iff ha, eq_div_iff hb]
  constructor <;> constructor <;> intro h <;> linarith

/-! ## Odvod -/

/-- Odvod produkta (u, v odvedljivi v x).
obrazec: »(uv)' = u'v + uv'« -/
theorem odvod_produkta (u v : ℝ → ℝ) (u' v' x : ℝ) (hu : HasDerivAt u u' x) (hv : HasDerivAt v v' x) :
    HasDerivAt (fun y => u y * v y) (u' * v x + u x * v') x :=
  hu.mul hv

/-- Odvod količnika (v(x) ≠ 0).
obrazec: »\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^2}« -/
theorem odvod_kolicnika (u v : ℝ → ℝ) (u' v' x : ℝ) (hu : HasDerivAt u u' x) (hv : HasDerivAt v v' x)
    (hx : v x ≠ 0) : HasDerivAt (fun y => u y / v y) ((u' * v x - u x * v') / v x ^ 2) x :=
  hu.div hv hx

/-- Verižno pravilo (g odvedljiva v h(x), h odvedljiva v x).
obrazec: »\big(g(h(x))\big)' = g'(h(x)) \cdot h'(x)« -/
theorem verizno_pravilo (g h : ℝ → ℝ) (g' h' x : ℝ) (hg : HasDerivAt g g' (h x)) (hh : HasDerivAt h h' x) :
    HasDerivAt (fun y => g (h y)) (g' * h') x :=
  hg.comp x hh

/-- obrazec: »(\ln u)' = \dfrac{u'}{u}« -/
theorem odvod_ln_u (u : ℝ → ℝ) (u' x : ℝ) (hu : HasDerivAt u u' x) (hx : u x ≠ 0) :
    HasDerivAt (fun y => Real.log (u y)) (u' / u x) x :=
  hu.log hx

/-- obrazec: »(\sqrt{u})' = \dfrac{u'}{2\sqrt{u}}« -/
theorem odvod_korena_u (u : ℝ → ℝ) (u' x : ℝ) (hu : HasDerivAt u u' x) (hx : u x ≠ 0) :
    HasDerivAt (fun y => √(u y)) (u' / (2 * √(u x))) x :=
  hu.sqrt hx

/-- obrazec: »(e^{u})' = u'e^{u}« -/
theorem odvod_e_u (u : ℝ → ℝ) (u' x : ℝ) (hu : HasDerivAt u u' x) :
    HasDerivAt (fun y => exp (u y)) (u' * exp (u x)) x := by
  rw [mul_comm]
  exact hu.exp

/-- obrazec: »(\sin u)' = u'\cos u« -/
theorem odvod_sin_u (u : ℝ → ℝ) (u' x : ℝ) (hu : HasDerivAt u u' x) :
    HasDerivAt (fun y => sin (u y)) (u' * cos (u x)) x := by
  rw [mul_comm]
  exact hu.sin

/-- obrazec: »(u^2)' = 2uu'«
obrazec: »(y^2)' = 2y\,y'« -/
theorem odvod_kvadrata_u (u : ℝ → ℝ) (u' x : ℝ) (hu : HasDerivAt u u' x) :
    HasDerivAt (fun y => u y ^ 2) (2 * u x * u') x := by
  convert hu.pow 2 using 1
  norm_num

/-- obrazec: »(e^{kx})' = ke^{kx}« -/
theorem odvod_e_kx (k x : ℝ) : HasDerivAt (fun x => exp (k * x)) (k * exp (k * x)) x := by
  convert ((hasDerivAt_id' x).const_mul k).exp using 1
  ring

/-- obrazec: »\big((ax + b)^n\big)' = n(ax + b)^{n-1} \cdot a« -/
theorem odvod_linearne_potence (a b x : ℝ) (n : ℕ) :
    HasDerivAt (fun x => (a * x + b) ^ n) (n * (a * x + b) ^ (n - 1) * a) x := by
  have h : HasDerivAt (fun x => a * x + b) a x := by
    simpa using ((hasDerivAt_id' x).const_mul a).add_const b
  exact h.pow n

/-- obrazec: »(\sin x)' = \cos x« -/
theorem odvod_sin (x : ℝ) : HasDerivAt sin (cos x) x := hasDerivAt_sin x

/-- obrazec: »(\cos x)' = -\sin x« -/
theorem odvod_cos (x : ℝ) : HasDerivAt cos (-sin x) x := hasDerivAt_cos x

/-- Pri x ≠ 0 (šolsko x > 0, kjer je ln definiran; izrek je močnejši).
obrazec: »(\ln x)' = \dfrac{1}{x}« -/
theorem odvod_ln (x : ℝ) (hx : x ≠ 0) : HasDerivAt Real.log (1 / x) x := by
  rw [one_div]
  exact Real.hasDerivAt_log hx

/-- obrazec: »\left(\dfrac{1}{x}\right)' = -\dfrac{1}{x^2}« -/
theorem odvod_1_x (x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun y => 1 / y) (-(1 / x ^ 2)) x := by
  simpa [one_div] using hasDerivAt_inv hx

/-- Pri x > 0 (v x = 0 √x ni odvedljiva).
obrazec: »(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}« -/
theorem odvod_korena (x : ℝ) (hx : 0 < x) : HasDerivAt (fun y => √y) (1 / (2 * √x)) x :=
  Real.hasDerivAt_sqrt hx.ne'

/-- Test z drugim odvodom: f'(a) = 0 in f''(a) > 0 (f zvezna v a) da lokalni minimum, f''(a) < 0 maksimum.
obrazec: »f'(a) = 0,\ f''(a) > 0 \Rightarrow \text{minimum}«
obrazec: »f'(a) = 0,\ f''(a) < 0 \Rightarrow \text{maksimum}«
obrazec: »f''(x) < 0 \Rightarrow \max,\ f''(x) > 0 \Rightarrow \min« -/
theorem ekstrem_drugi_odvod (f : ℝ → ℝ) (a : ℝ) (hc : ContinuousAt f a) (hd : deriv f a = 0) :
    (deriv (deriv f) a > 0 → IsLocalMin f a) ∧ (deriv (deriv f) a < 0 → IsLocalMax f a) :=
  ⟨fun h => isLocalMin_of_deriv_deriv_pos h hd hc, fun h => isLocalMax_of_deriv_deriv_neg h hd hc⟩

/-- Na intervalu I (konveksna množica), kjer je f zvezna in f'' > 0 v notranjosti, je f (strogo) konveksna.
obrazec: »f'' > 0 \Rightarrow \text{konveksna}«
obrazec: »f''(x) > 0 \Rightarrow f \text{ konveksna}« -/
theorem konveksna (f : ℝ → ℝ) (I : Set ℝ) (hI : Convex ℝ I) (hf : ContinuousOn f I)
    (h : ∀ x ∈ interior I, 0 < deriv^[2] f x) : StrictConvexOn ℝ I f :=
  strictConvexOn_of_deriv2_pos hI hf h

/-- obrazec: »f'' < 0 \Rightarrow \text{konkavna}« -/
theorem konkavna (f : ℝ → ℝ) (I : Set ℝ) (hI : Convex ℝ I) (hf : ContinuousOn f I)
    (h : ∀ x ∈ interior I, deriv^[2] f x < 0) : StrictConcaveOn ℝ I f :=
  strictConcaveOn_of_deriv2_neg hI hf h

/-- Bolzanov izrek: zvezna f na [a, b] z f(a)·f(b) < 0 ima ničlo na (a, b).
obrazec: »f(a) \cdot f(b) < 0 \Rightarrow f(\xi) = 0 \text{ za neki } \xi \in (a, b)«
obrazec: »f(k) \cdot f(k + 1) < 0 \Rightarrow \text{ničla na } (k, k + 1)«
pogoj: »f \text{ zvezna na } [a, b]« -/
theorem nicla_na_intervalu (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (h : f a * f b < 0) : ∃ ξ ∈ Set.Ioo a b, f ξ = 0 := by
  rcases mul_neg_iff.1 h with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · exact intermediate_value_Ioo' hab hf ⟨hb, ha⟩
  · exact intermediate_value_Ioo hab hf ⟨ha, hb⟩

/-- Izrek o vmesni vrednosti.
obrazec: »y \text{ med } f(a) \text{ in } f(b) \Rightarrow f(\xi) = y \text{ za neki } \xi \in [a, b]«
pogoj: »f \text{ zvezna na } [a, b]« -/
theorem vmesna_vrednost (f : ℝ → ℝ) (a b y : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hy : y ∈ Set.uIcc (f a) (f b)) : ∃ ξ ∈ Set.Icc a b, f ξ = y := by
  rw [← Set.uIcc_of_le hab] at hf ⊢
  exact intermediate_value_uIcc hf hy

/-! ## Integral -/

/-- Enoličnost primitivne funkcije na odprtem povezanem območju (kot `primitivna_do_konstante` v Obrazci.lean). -/
private lemma nedoloceni (s : Set ℝ) (hs : IsOpen s) (hs' : IsPreconnected s) (F f : ℝ → ℝ)
    (hF : ∀ x ∈ s, HasDerivAt F (f x) x) :
    (∀ C, ∀ x ∈ s, HasDerivAt (fun x => F x + C) (f x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x ∈ s, HasDerivAt G (f x) x) → ∃ C, ∀ x ∈ s, G x = F x + C := by
  refine ⟨fun C x hx => (hF x hx).add_const C, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := hs.exists_eq_add_of_deriv_eq hs' (fun x hx => (hG x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hF x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => by simp only [(hG x hx).deriv, (hF x hx).deriv])
  exact ⟨C, fun x hx => hC hx⟩

/-- Na vsem ℝ. -/
private lemma nedoloceni_R (F f : ℝ → ℝ) (hF : ∀ x, HasDerivAt F (f x) x) :
    (∀ C x, HasDerivAt (fun x => F x + C) (f x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (f x) x) → ∃ C, ∀ x, G x = F x + C := by
  obtain ⟨h1, h2⟩ := nedoloceni Set.univ isOpen_univ isPreconnected_univ F f (fun x _ => hF x)
  refine ⟨fun C x => h1 C x trivial, fun G hG => ?_⟩
  obtain ⟨C, hC⟩ := h2 G (fun x _ => hG x)
  exact ⟨C, fun x => hC x trivial⟩

/-- Na x > 0. -/
private lemma nedoloceni_poz (F f : ℝ → ℝ) (hF : ∀ x, 0 < x → HasDerivAt F (f x) x) :
    (∀ C x, 0 < x → HasDerivAt (fun x => F x + C) (f x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (f x) x) → ∃ C, ∀ x, 0 < x → G x = F x + C :=
  nedoloceni (Set.Ioi 0) isOpen_Ioi isPreconnected_Ioi F f hF

/-- Obe smeri: e^x + C je primitivna e^x in vsaka primitivna je te oblike.
obrazec: »\int e^x\,dx = e^x + C« -/
theorem integral_ex :
    (∀ C x : ℝ, HasDerivAt (fun x => exp x + C) (exp x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (exp x) x) → ∃ C, ∀ x, G x = exp x + C :=
  nedoloceni_R exp exp hasDerivAt_exp

/-- k ≠ 0, obe smeri.
obrazec: »\int e^{kx}\,dx = \dfrac{1}{k}e^{kx} + C« -/
theorem integral_ekx (k : ℝ) (hk : k ≠ 0) :
    (∀ C x : ℝ, HasDerivAt (fun x => 1 / k * exp (k * x) + C) (exp (k * x)) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (exp (k * x)) x) → ∃ C, ∀ x, G x = 1 / k * exp (k * x) + C := by
  refine nedoloceni_R (fun x => 1 / k * exp (k * x)) (fun x => exp (k * x)) fun x => ?_
  convert (odvod_e_kx k x).const_mul (1 / k) using 1
  field_simp

/-- k ≠ 0, obe smeri.
obrazec: »\int \cos kx\,dx = \dfrac{1}{k}\sin kx + C« -/
theorem integral_cos_kx (k : ℝ) (hk : k ≠ 0) :
    (∀ C x : ℝ, HasDerivAt (fun x => 1 / k * sin (k * x) + C) (cos (k * x)) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (cos (k * x)) x) → ∃ C, ∀ x, G x = 1 / k * sin (k * x) + C := by
  refine nedoloceni_R (fun x => 1 / k * sin (k * x)) (fun x => cos (k * x)) fun x => ?_
  convert (((hasDerivAt_id' x).const_mul k).sin).const_mul (1 / k) using 1
  field_simp

/-- obrazec: »\int x\,dx = \dfrac{x^2}{2} + C« -/
theorem integral_x :
    (∀ C x : ℝ, HasDerivAt (fun x => x ^ 2 / 2 + C) x x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G x x) → ∃ C, ∀ x, G x = x ^ 2 / 2 + C := by
  refine nedoloceni_R (fun x => x ^ 2 / 2) (fun x => x) fun x => ?_
  convert (hasDerivAt_pow 2 x).div_const 2 using 1
  ring

/-- obrazec: »\int t^n\,dt = \dfrac{t^{n+1}}{n + 1} + C« -/
theorem integral_tn (n : ℕ) :
    (∀ C t : ℝ, HasDerivAt (fun t : ℝ => t ^ (n + 1) / (n + 1) + C) (t ^ n) t) ∧
    ∀ G : ℝ → ℝ, (∀ t, HasDerivAt G (t ^ n) t) → ∃ C, ∀ t, G t = t ^ (n + 1) / (n + 1) + C := by
  refine nedoloceni_R (fun t : ℝ => t ^ (n + 1) / (n + 1)) (fun t => t ^ n) fun t => ?_
  convert (hasDerivAt_pow (n + 1) t).div_const ((n : ℝ) + 1) using 1
  push_cast
  field_simp

/-- Na x > 0 (x^{1/2} = √x), obe smeri; oba zapisa primitivne funkcije sta ista funkcija.
obrazec: »\int x^{1/2}\,dx = \dfrac{x^{3/2}}{3/2} + C«
obrazec: »\int x^{1/2}\,dx = \dfrac{2}{3}x^{3/2} + C« -/
theorem integral_x_pol :
    (∀ C x : ℝ, 0 < x → HasDerivAt (fun x => x ^ (3 / 2 : ℝ) / (3 / 2) + C) (x ^ (1 / 2 : ℝ)) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (x ^ (1 / 2 : ℝ)) x) →
      ∃ C, ∀ x, 0 < x → G x = x ^ (3 / 2 : ℝ) / (3 / 2) + C) ∧
    ∀ x : ℝ, x ^ (3 / 2 : ℝ) / (3 / 2) = 2 / 3 * x ^ (3 / 2 : ℝ) := by
  refine ⟨(nedoloceni_poz (fun x => x ^ (3 / 2 : ℝ) / (3 / 2)) (fun x => x ^ (1 / 2 : ℝ)) fun x hx => ?_).1,
    (nedoloceni_poz (fun x => x ^ (3 / 2 : ℝ) / (3 / 2)) (fun x => x ^ (1 / 2 : ℝ)) fun x hx => ?_).2,
    fun x => by ring⟩ <;>
  · convert (Real.hasDerivAt_rpow_const (p := 3 / 2) (Or.inl hx.ne')).div_const (3 / 2) using 1
    rw [show (3 / 2 : ℝ) - 1 = 1 / 2 by norm_num]
    field_simp

/-- x^{-2} pri x ≠ 0: primitivna je x^{-1}/(−1) = −1/x = −x^{-1}; na x > 0 in na x < 0 je vsaka primitivna te oblike.
obrazec: »\int x^{-2}\,dx = \dfrac{x^{-1}}{-1} + C«
obrazec: »\int x^{-2}\,dx = -\dfrac{1}{x} + C«
obrazec: »\int x^{-2}\,dx = -x^{-1} + C« -/
theorem integral_x_minus2 :
    (∀ C x : ℝ, x ≠ 0 → HasDerivAt (fun x => x ^ (-1 : ℤ) / (-1) + C) (x ^ (-2 : ℤ)) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (x ^ (-2 : ℤ)) x) →
      ∃ C, ∀ x, 0 < x → G x = x ^ (-1 : ℤ) / (-1) + C) ∧
    (∀ G : ℝ → ℝ, (∀ x, x < 0 → HasDerivAt G (x ^ (-2 : ℤ)) x) →
      ∃ C, ∀ x, x < 0 → G x = x ^ (-1 : ℤ) / (-1) + C) ∧
    ∀ x : ℝ, x ^ (-1 : ℤ) / (-1) = -(1 / x) ∧ -(1 / x) = -x ^ (-1 : ℤ) := by
  have hF : ∀ x : ℝ, x ≠ 0 → HasDerivAt (fun x => x ^ (-1 : ℤ) / (-1)) (x ^ (-2 : ℤ)) x := by
    intro x hx
    convert (hasDerivAt_zpow (-1) x (Or.inl hx)).div_const (-1) using 1
    norm_num
  refine ⟨fun C x hx => (hF x hx).add_const C,
    (nedoloceni (Set.Ioi 0) isOpen_Ioi isPreconnected_Ioi _ _ fun x hx => hF x (ne_of_gt hx)).2,
    (nedoloceni (Set.Iio 0) isOpen_Iio isPreconnected_Iio _ _ fun x hx => hF x (ne_of_lt hx)).2,
    fun x => ⟨by simp [div_neg, one_div], by simp [one_div]⟩⟩

/-- Na x > 0, obe smeri.
obrazec: »\int \ln x\,dx = x\ln x - x + C« -/
theorem integral_ln :
    (∀ C x : ℝ, 0 < x → HasDerivAt (fun x => x * Real.log x - x + C) (Real.log x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, 0 < x → HasDerivAt G (Real.log x) x) →
      ∃ C, ∀ x, 0 < x → G x = x * Real.log x - x + C := by
  refine nedoloceni_poz (fun x => x * Real.log x - x) Real.log fun x hx => ?_
  convert ((hasDerivAt_id' x).mul (Real.hasDerivAt_log hx.ne')).sub (hasDerivAt_id' x) using 1
  rw [mul_inv_cancel₀ hx.ne']
  ring

/-- Obe smeri.
obrazec: »\int x\,e^x\,dx = (x - 1)e^x + C« -/
theorem integral_xex :
    (∀ C x : ℝ, HasDerivAt (fun x => (x - 1) * exp x + C) (x * exp x) x) ∧
    ∀ G : ℝ → ℝ, (∀ x, HasDerivAt G (x * exp x) x) → ∃ C, ∀ x, G x = (x - 1) * exp x + C := by
  refine nedoloceni_R (fun x => (x - 1) * exp x) (fun x => x * exp x) fun x => ?_
  convert ((hasDerivAt_id' x).sub_const 1).mul (hasDerivAt_exp x) using 1
  ring

/-- Pri x ≠ a je k ln|x − a| + C primitivna k/(x − a); na x > a in na x < a je vsaka primitivna te oblike.
obrazec: »\int \dfrac{k}{x - a}\,dx = k\ln\lvert x - a\rvert + C« -/
theorem integral_k_x_a (k a : ℝ) :
    (∀ C x : ℝ, x ≠ a → HasDerivAt (fun x => k * Real.log |x - a| + C) (k / (x - a)) x) ∧
    (∀ G : ℝ → ℝ, (∀ x, a < x → HasDerivAt G (k / (x - a)) x) →
      ∃ C, ∀ x, a < x → G x = k * Real.log |x - a| + C) ∧
    ∀ G : ℝ → ℝ, (∀ x, x < a → HasDerivAt G (k / (x - a)) x) →
      ∃ C, ∀ x, x < a → G x = k * Real.log |x - a| + C := by
  have hF : ∀ x, x ≠ a → HasDerivAt (fun x => k * Real.log |x - a|) (k / (x - a)) x := by
    intro x hx
    simp only [Real.log_abs]
    convert (((hasDerivAt_id' x).sub_const a).log (sub_ne_zero.2 hx)).const_mul k using 1
    field_simp
  exact ⟨fun C x hx => (hF x hx).add_const C,
    (nedoloceni (Set.Ioi a) isOpen_Ioi isPreconnected_Ioi _ _ fun x hx => hF x (ne_of_gt hx)).2,
    (nedoloceni (Set.Iio a) isOpen_Iio isPreconnected_Iio _ _ fun x hx => hF x (ne_of_lt hx)).2⟩

/-- Pri t ≠ 0 je ln|t| + C primitivna 1/t; na t > 0 in na t < 0 je vsaka primitivna te oblike.
obrazec: »\int \dfrac{dt}{t} = \ln|t| + C« -/
theorem integral_dt_t :
    (∀ C t : ℝ, t ≠ 0 → HasDerivAt (fun t => Real.log |t| + C) (1 / t) t) ∧
    (∀ G : ℝ → ℝ, (∀ t, 0 < t → HasDerivAt G (1 / t) t) → ∃ C, ∀ t, 0 < t → G t = Real.log |t| + C) ∧
    ∀ G : ℝ → ℝ, (∀ t, t < 0 → HasDerivAt G (1 / t) t) → ∃ C, ∀ t, t < 0 → G t = Real.log |t| + C := by
  simpa using integral_k_x_a 1 0

/-- Per partes (določeni integral; u, v zvezno odvedljivi na [a, b]); nedoločeni: `per_partes_nedoloceni`.
obrazec: »\int u\,v'\,dx = u\,v - \int u'\,v\,dx« -/
theorem per_partes (u v u' v' : ℝ → ℝ) (a b : ℝ) (hu : ∀ x ∈ Set.uIcc a b, HasDerivAt u (u' x) x)
    (hv : ∀ x ∈ Set.uIcc a b, HasDerivAt v (v' x) x) (hu' : IntervalIntegrable u' volume a b)
    (hv' : IntervalIntegrable v' volume a b) :
    ∫ x in a..b, u x * v' x = (u b * v b - u a * v a) - ∫ x in a..b, u' x * v x :=
  intervalIntegral.integral_mul_deriv_eq_deriv_mul hu hv hu' hv'

/-- Per partes (nedoločeni integral): če je G primitivna funkcija u'·v (u, v odvedljivi), je u·v − G primitivna
funkcija u·v'.
obrazec: »\int u\,v'\,dx = u\,v - \int u'\,v\,dx« -/
theorem per_partes_nedoloceni (u v u' v' G : ℝ → ℝ) (hu : ∀ x, HasDerivAt u (u' x) x)
    (hv : ∀ x, HasDerivAt v (v' x) x) (hG : ∀ x, HasDerivAt G (u' x * v x) x) (x : ℝ) :
    HasDerivAt (fun x => u x * v x - G x) (u x * v' x) x := by
  convert ((hu x).mul (hv x)).sub (hG x) using 1
  ring

/-- obrazec: »\int_b^a f\,dx = -\int_a^b f\,dx« -/
theorem integral_zamenjava_mej (f : ℝ → ℝ) (a b : ℝ) : ∫ x in b..a, f x = -∫ x in a..b, f x :=
  intervalIntegral.integral_symm a b

/-- obrazec: »\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx« -/
theorem integral_aditivnost (f : ℝ → ℝ) (a b c : ℝ) (hab : IntervalIntegrable f volume a b)
    (hbc : IntervalIntegrable f volume b c) : (∫ x in a..b, f x) + ∫ x in b..c, f x = ∫ x in a..c, f x :=
  intervalIntegral.integral_add_adjacent_intervals hab hbc

/-- obrazec: »\int_a^b \big(f + g\big)\,dx = \int_a^b f\,dx + \int_a^b g\,dx« -/
theorem integral_vsote (f g : ℝ → ℝ) (a b : ℝ) (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) : ∫ x in a..b, (f x + g x) = (∫ x in a..b, f x) + ∫ x in a..b, g x :=
  intervalIntegral.integral_add hf hg

/-- obrazec: »\int_a^b \big(kf(x) + m\big)\,dx = k\int_a^b f(x)\,dx + m(b - a)« -/
theorem integral_kf_m (f : ℝ → ℝ) (a b k m : ℝ) (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, (k * f x + m) = k * (∫ x in a..b, f x) + m * (b - a) := by
  rw [intervalIntegral.integral_add (hf.const_mul k) intervalIntegrable_const, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const, smul_eq_mul]
  ring

/-- Newton–Leibniz od 0 do b (F' = f na [0, b], f integrabilna).
obrazec: »\int_0^b f(x)\,dx = F(b) - F(0)« -/
theorem newton_leibniz_0 (f F : ℝ → ℝ) (b : ℝ) (hF : ∀ x ∈ Set.uIcc 0 b, HasDerivAt F (f x) x)
    (hf : IntervalIntegrable f volume 0 b) : ∫ x in (0 : ℝ)..b, f x = F b - F 0 :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt hF hf

/-! ## Geometrija v ravnini (evklidski prostor) -/

section Geometrija

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Pitagorov izrek z obratom: kot pri C je pravi natanko tedaj, ko c² = a² + b² (c = |AB|, a = |BC|, b = |CA|).
Diagonala pravokotnika d je hipotenuza pravokotnega trikotnika s stranicama a in b.
obrazec: »c^2 = a^2 + b^2«
obrazec: »a^2 + b^2 = c^2«
obrazec: »d^2 = a^2 + b^2« -/
theorem pitagora (A B C : P) : ∠ A C B = π / 2 ↔ dist A B ^ 2 = dist B C ^ 2 + dist C A ^ 2 := by
  rw [← EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A C B, dist_comm C A,
    dist_comm B C]
  constructor <;> intro h <;> linarith

/-- obrazec: »c = \sqrt{a^2 + b^2}«
obrazec: »d = \sqrt{a^2 + b^2}« -/
theorem pitagora_hipotenuza (A B C : P) (h : ∠ A C B = π / 2) : dist A B = √(dist B C ^ 2 + dist C A ^ 2) := by
  rw [← (pitagora A B C).1 h, Real.sqrt_sq dist_nonneg]

/-- obrazec: »b = \sqrt{c^2 - a^2}« -/
theorem pitagora_kateta (A B C : P) (h : ∠ A C B = π / 2) : dist C A = √(dist A B ^ 2 - dist B C ^ 2) := by
  rw [(pitagora A B C).1 h, add_sub_cancel_left, Real.sqrt_sq dist_nonneg]

/-- Kosinusni izrek: a = |BC| leži nasproti kota α = ∠BAC (b = |CA|, c = |AB|). Izrek z drugimi oznakami je isti
(stranica nasproti kota med drugima stranicama; diagonala paralelograma, s₁ in s₂ s kotom φ).
obrazec: »a^2 = b^2 + c^2 - 2bc\cos\alpha«
obrazec: »c^2 = a^2 + b^2 - 2ab\cos\gamma«
obrazec: »f^2 = a^2 + b^2 - 2ab\cos\alpha«
obrazec: »d^2 = s_1^2 + s_2^2 - 2s_1s_2\cos\varphi« -/
theorem kosinusni_izrek (A B C : P) :
    dist B C ^ 2 = dist C A ^ 2 + dist A B ^ 2 - 2 * dist C A * dist A B * cos (∠ B A C) := by
  have h := EuclideanGeometry.law_cos B A C
  rw [dist_comm B A] at h
  rw [sq, sq, sq, h]
  ring

/-- Kot iz stranic (a, b ≠ 0): γ = ∠ACB, c = |AB|.
obrazec: »\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab}« -/
theorem kosinus_kota (A B C : P) (ha : B ≠ C) (hb : C ≠ A) :
    cos (∠ A C B) = (dist B C ^ 2 + dist C A ^ 2 - dist A B ^ 2) / (2 * dist B C * dist C A) := by
  have h := EuclideanGeometry.law_cos A C B
  have ha' : dist B C ≠ 0 := dist_ne_zero.2 ha
  have hb' : dist C A ≠ 0 := dist_ne_zero.2 hb
  rw [dist_comm A C] at h
  rw [eq_div_iff (mul_ne_zero (mul_ne_zero two_ne_zero ha') hb')]
  linear_combination h

/-- Vsota notranjih kotov trikotnika je π (180°); A ≠ B (izrek velja tudi za izrojeni trikotnik).
obrazec: »\alpha + \beta + \gamma = 180^\circ«
obrazec: »\text{vsota kotov v trikotniku} = 180^\circ«
obrazec: »\gamma = 180^\circ - \alpha - \beta« -/
theorem vsota_kotov (A B C : P) (hAB : A ≠ B) :
    ∠ B A C + ∠ A B C + ∠ A C B = π ∧ ∠ A C B = π - ∠ B A C - ∠ A B C := by
  have h := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (p₁ := B) (p₂ := A) C hAB
  have h1 := EuclideanGeometry.angle_comm A B C
  constructor <;> linarith

/-- Zunanji kot pri C (D leži na podaljšku AC čez C, ∠ACD = π) je γ' = 180° − γ = α + β.
obrazec: »\gamma' = \alpha + \beta«
obrazec: »\gamma' = 180^\circ - \gamma«
obrazec: »\gamma' = 180^\circ - \gamma = \alpha + \beta« -/
theorem zunanji_kot (A B C D : P) (hAB : A ≠ B) (hD : ∠ A C D = π) :
    ∠ B C D = π - ∠ A C B ∧ ∠ B C D = ∠ B A C + ∠ A B C := by
  have h1 := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi B hD
  have h2 := (vsota_kotov A B C hAB).1
  have h3 := EuclideanGeometry.angle_comm B C A
  constructor <;> linarith

/-- Enakokraki trikotnik (|CA| = |CB|): kota ob osnovnici sta enaka, α = β = (180° − γ)/2.
obrazec: »\alpha = \beta = \dfrac{180^\circ - \gamma}{2}«
obrazec: »2\alpha + \gamma = 180^\circ« -/
theorem enakokraki (A B C : P) (hAB : A ≠ B) (h : dist C A = dist C B) :
    ∠ B A C = ∠ A B C ∧ ∠ A B C = (π - ∠ A C B) / 2 ∧ 2 * ∠ B A C + ∠ A C B = π := by
  have he := EuclideanGeometry.angle_eq_angle_of_dist_eq h
  have h1 := EuclideanGeometry.angle_comm C A B
  have h2 := EuclideanGeometry.angle_comm C B A
  have hs := (vsota_kotov A B C hAB).1
  refine ⟨?_, ?_, ?_⟩ <;> linarith

private lemma strogo {A B C : P} (h : ¬Collinear ℝ {A, B, C}) : dist A B < dist A C + dist C B := by
  refine lt_of_le_of_ne (dist_triangle A C B) fun he => h ?_
  have hc := (dist_add_dist_eq_iff.1 he.symm).collinear
  rwa [Set.pair_comm] at hc

/-- Trikotniška neenakost za nekolinearne A, B, C (c = |AB|, a = |BC|, b = |CA|); obrat je `trikotnik_obstaja`. -/
theorem trikotniska (A B C : P) (h : ¬Collinear ℝ {A, B, C}) :
    |dist B C - dist C A| < dist A B ∧ dist A B < dist B C + dist C A := by
  have h1 : dist A B < dist A C + dist C B := strogo h
  have h2 : dist B C < dist B A + dist A C := strogo (by
    rwa [Set.insert_comm, Set.pair_comm] at h)
  have h3 : dist C A < dist C B + dist B A := strogo (by
    rwa [Set.pair_comm, Set.insert_comm] at h)
  rw [dist_comm A C, dist_comm C B] at h1
  rw [dist_comm B A, dist_comm A C] at h2
  rw [dist_comm C B, dist_comm B A] at h3
  refine ⟨abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩, by linarith⟩

/-- Stroge trikotniške neenakosti izključujejo kolinearnost (pri kolinearnih je ena točka med drugima). -/
theorem nekolinearne_iz_strogih {A B C : P} (h₁ : dist A B < dist B C + dist C A)
    (h₂ : dist B C < dist C A + dist A B) (h₃ : dist C A < dist A B + dist B C) : ¬Collinear ℝ {A, B, C} := by
  intro hc
  rcases hc.wbtw_or_wbtw_or_wbtw with h | h | h
  · have := h.dist_add_dist; rw [dist_comm A C] at this; linarith
  · have := h.dist_add_dist; rw [dist_comm B A] at this; linarith
  · have := h.dist_add_dist; rw [dist_comm C B] at this; linarith

/-- Trikotnik s stranicami a, b, c (c = |AB|, a = |BC|, b = |CA|, oglišča nekolinearna) obstaja natanko tedaj,
ko je |a − b| < c < a + b (od tod sledi a, b, c > 0). Ravnina je kompleksna ravnina ℂ.
obrazec: »|a - b| < c < a + b« -/
theorem trikotnik_obstaja (a b c : ℝ) :
    (∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = c ∧ dist B C = a ∧ dist C A = b) ↔
      |a - b| < c ∧ c < a + b := by
  constructor
  · rintro ⟨A, B, C, h, hc, ha, hb⟩
    rw [← ha, ← hb, ← hc]
    exact trikotniska A B C h
  · rintro ⟨h₁, h₂⟩
    obtain ⟨h₃, h₄⟩ := abs_sub_lt_iff.1 h₁
    have hc : 0 < c := by linarith
    -- A = 0, B = c, C = x + iy z x = (b² + c² − a²)/(2c), y = √(b² − x²) > 0
    set x := (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) with hx
    have hxb : x ^ 2 < b ^ 2 := by
      rw [hx, div_pow, div_lt_iff₀ (by positivity)]
      nlinarith [mul_pos (by linarith : (0 : ℝ) < a + b - c) (by linarith : (0 : ℝ) < a - b + c),
        mul_pos (by linarith : (0 : ℝ) < b - a + c) (by linarith : (0 : ℝ) < a + b + c)]
    have hy : 0 < b ^ 2 - x ^ 2 := by linarith
    have hxc : (c - x) ^ 2 + (b ^ 2 - x ^ 2) = a ^ 2 := by
      rw [hx]; field_simp; ring
    have dAB : dist (0 : ℂ) c = c := by simp [Complex.dist_eq, abs_of_pos hc]
    have dBC : dist (c : ℂ) ⟨x, √(b ^ 2 - x ^ 2)⟩ = a := by
      rw [Complex.dist_eq_re_im]; simp only [Complex.ofReal_re, Complex.ofReal_im]
      rw [zero_sub, neg_sq, sq_sqrt hy.le, hxc, sqrt_sq (by linarith)]
    have dCA : dist (⟨x, √(b ^ 2 - x ^ 2)⟩ : ℂ) 0 = b := by
      rw [Complex.dist_eq_re_im]; simp only [Complex.zero_re, Complex.zero_im, sub_zero]
      rw [sq_sqrt hy.le, add_sub_cancel, sqrt_sq (by linarith)]
    refine ⟨0, c, ⟨x, √(b ^ 2 - x ^ 2)⟩, nekolinearne_iz_strogih ?_ ?_ ?_, dAB, dBC, dCA⟩ <;>
      rw [dAB, dBC, dCA] <;> linarith

/-- Pri najdaljši stranici c (a, b > 0, c ≥ a, c ≥ b) iz a + b > c sledi |a − b| < c < a + b. -/
theorem najdaljsa_stranica (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hca : a ≤ c) (hcb : b ≤ c) (h : a + b > c) :
    |a - b| < c ∧ c < a + b :=
  ⟨abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩, h⟩

/-- Pri najdaljši stranici c (a, b > 0, c ≥ a, c ≥ b) trikotnik obstaja natanko tedaj, ko je a + b > c.
obrazec: »a + b > c \text{ (za najdaljšo stranico } c)« -/
theorem trikotnik_najdaljsa (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hca : a ≤ c) (hcb : b ≤ c) :
    (∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = c ∧ dist B C = a ∧ dist C A = b) ↔ a + b > c := by
  rw [trikotnik_obstaja]
  exact ⟨fun h => h.2, najdaljsa_stranica a b c ha hb hca hcb⟩

/-- Sinusni izrek za nekolinearne A, B, C: a/sin α = b/sin β (a = |BC|, b = |CA|, α = ∠BAC, β = ∠ABC).
obrazec: »\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta}« -/
theorem sinusni_izrek (A B C : P) (h : ¬Collinear ℝ {A, B, C}) :
    dist B C / sin (∠ B A C) = dist C A / sin (∠ A B C) := by
  have hα : sin (∠ B A C) ≠ 0 := EuclideanGeometry.sin_ne_zero_of_not_collinear (by
    rwa [Set.insert_comm] at h)
  have hβ : sin (∠ A B C) ≠ 0 := EuclideanGeometry.sin_ne_zero_of_not_collinear h
  have hl := EuclideanGeometry.law_sin A B C
  rw [EuclideanGeometry.angle_comm C A B] at hl
  rw [div_eq_div_iff hα hβ]
  linarith

/-- obrazec: »\sin\beta = \dfrac{b\sin\alpha}{a}« -/
theorem sinus_beta (A B C : P) (hBC : B ≠ C) : sin (∠ A B C) = dist C A * sin (∠ B A C) / dist B C := by
  have hl := EuclideanGeometry.law_sin A B C
  rw [EuclideanGeometry.angle_comm C A B] at hl
  rw [eq_div_iff (dist_ne_zero.2 hBC)]
  linarith

/-- obrazec: »c = \dfrac{a\sin\gamma}{\sin\alpha}« -/
theorem stranica_c (A B C : P) (h : ¬Collinear ℝ {A, B, C}) :
    dist A B = dist B C * sin (∠ A C B) / sin (∠ B A C) := by
  have hα : sin (∠ B A C) ≠ 0 := EuclideanGeometry.sin_ne_zero_of_not_collinear (by
    rwa [Set.insert_comm] at h)
  have hl := EuclideanGeometry.law_sin A C B
  rw [eq_div_iff hα]
  rw [dist_comm C B, dist_comm B A] at hl
  linarith

/-- Dolžina težiščnice t_a = |AA₁| (A₁ razpolovišče BC).
obrazec: »t_a = \tfrac{1}{2}\sqrt{2b^2 + 2c^2 - a^2}« -/
theorem teziscnica (A B C : P) :
    dist A (midpoint ℝ B C) = 1 / 2 * √(2 * dist C A ^ 2 + 2 * dist A B ^ 2 - dist B C ^ 2) := by
  have h := EuclideanGeometry.dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq A B C
  rw [dist_comm C A, show 2 * dist A C ^ 2 + 2 * dist A B ^ 2 - dist B C ^ 2 =
    (2 * dist A (midpoint ℝ B C)) ^ 2 by linarith, Real.sqrt_sq (by positivity)]
  ring

end Geometrija

/-! ## Vektorji in težišče -/

section Vektorji

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Točka, ki deli vsako težiščnico v razmerju 2 : 1 od oglišča, je T = (A + B + C)/3 (vse tri težiščnice se
sekajo v T); zato |AT| = 2/3 t_a in |AT| : |TA₁| = 2 : 1 (enako za B in C, ker je T simetričen v A, B, C).
obrazec: »\vec r_T = \dfrac{\vec r_A + \vec r_B + \vec r_C}{3}«
obrazec: »|AT| = \dfrac{2}{3}\, t_a«
obrazec: »|AT| : |TA_1| = 2 : 1«
obrazec: »|BT| : |TB_1| = 2 : 1«
obrazec: »|CT| : |TC_1| = 2 : 1« -/
theorem tezisce (A B C : E) :
    A + (2 / 3 : ℝ) • (midpoint ℝ B C - A) = (1 / 3 : ℝ) • (A + B + C) ∧
    B + (2 / 3 : ℝ) • (midpoint ℝ C A - B) = (1 / 3 : ℝ) • (A + B + C) ∧
    C + (2 / 3 : ℝ) • (midpoint ℝ A B - C) = (1 / 3 : ℝ) • (A + B + C) ∧
    dist A ((1 / 3 : ℝ) • (A + B + C)) = 2 / 3 * dist A (midpoint ℝ B C) ∧
    dist A ((1 / 3 : ℝ) • (A + B + C)) = 2 * dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) := by
  simp only [midpoint_eq_smul_add, invOf_eq_inv, dist_eq_norm]
  have h1 : A - (1 / 3 : ℝ) • (A + B + C) = (2 / 3 : ℝ) • (A - (2⁻¹ : ℝ) • (B + C)) := by module
  have h2 : (1 / 3 : ℝ) • (A + B + C) - (2⁻¹ : ℝ) • (B + C) = (1 / 3 : ℝ) • (A - (2⁻¹ : ℝ) • (B + C)) := by
    module
  rw [h1, h2, norm_smul, norm_smul]
  refine ⟨by module, by module, by module, by norm_num, by norm_num; ring⟩

/-- Delilna točka D daljice AB v razmerju |AD| : |DB| = m : n (m, n ≥ 0, m + n > 0).
obrazec: »\vec r_D = \dfrac{n\,\vec r_A + m\,\vec r_B}{m + n}«
obrazec: »\vec{r}_T = \vec{r}_A + \dfrac{m}{m + n}\vec{AB}« -/
theorem delilna_tocka (A B : E) (m n : ℝ) (hm : 0 ≤ m) (hn : 0 ≤ n) (h : 0 < m + n) :
    A + (m / (m + n)) • (B - A) = (1 / (m + n)) • (n • A + m • B) ∧
    n * dist A (A + (m / (m + n)) • (B - A)) = m * dist (A + (m / (m + n)) • (B - A)) B := by
  have hne : m + n ≠ 0 := h.ne'
  refine ⟨?_, ?_⟩
  · rw [div_eq_mul_inv, one_div]
    have : (1 : ℝ) = (m + n) * (m + n)⁻¹ := (mul_inv_cancel₀ hne).symm
    calc A + (m * (m + n)⁻¹) • (B - A) = ((m + n) * (m + n)⁻¹) • A + (m * (m + n)⁻¹) • (B - A) := by
          rw [← this, one_smul]
      _ = (m + n)⁻¹ • (n • A + m • B) := by module
  · have e1 : A - (A + (m / (m + n)) • (B - A)) = -((m / (m + n)) • (B - A)) := by abel
    have e2 : A + (m / (m + n)) • (B - A) - B = -((n / (m + n)) • (B - A)) := by
      have : m / (m + n) = 1 - n / (m + n) := by field_simp; ring
      rw [this]
      module
    rw [dist_eq_norm, dist_eq_norm, e1, e2, norm_neg, norm_neg, norm_smul, norm_smul,
      Real.norm_of_nonneg (div_nonneg hm h.le), Real.norm_of_nonneg (div_nonneg hn h.le)]
    ring

/-- obrazec: »\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a||\vec b|}« -/
theorem kosinus_kota_vektorjev (a b : E) : cos (InnerProductGeometry.angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) :=
  InnerProductGeometry.cos_angle a b

/-- obrazec: »\cos\alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}||\vec{AC}|}« -/
theorem kosinus_kota_tock (A B C : E) :
    cos (∠ B A C) = inner ℝ (B - A) (C - A) / (‖B - A‖ * ‖C - A‖) :=
  InnerProductGeometry.cos_angle (B -ᵥ A) (C -ᵥ A)

/-- obrazec: »\vec a \perp \vec b \iff \vec a \cdot \vec b = 0« -/
theorem pravokotna_vektorja (a b : E) : InnerProductGeometry.angle a b = π / 2 ↔ inner ℝ a b = 0 :=
  InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two a b |>.symm

/-- obrazec: »|\vec a + \vec b|^2 = |\vec a|^2 + 2\,\vec a \cdot \vec b + |\vec b|^2« -/
theorem kvadrat_vsote_vektorjev (a b : E) : ‖a + b‖ ^ 2 = ‖a‖ ^ 2 + 2 * inner ℝ a b + ‖b‖ ^ 2 :=
  norm_add_sq_real a b

/-- obrazec: »|\vec a - \vec b|^2 = |\vec a|^2 - 2\,\vec a \cdot \vec b + |\vec b|^2« -/
theorem kvadrat_razlike_vektorjev (a b : E) : ‖a - b‖ ^ 2 = ‖a‖ ^ 2 - 2 * inner ℝ a b + ‖b‖ ^ 2 :=
  norm_sub_sq_real a b

/-- φ je kot med vektorjema.
obrazec: »|\vec a + \vec b|^2 = |\vec a|^2 + 2|\vec a||\vec b|\cos\varphi + |\vec b|^2« -/
theorem kvadrat_vsote_kot (a b : E) :
    ‖a + b‖ ^ 2 = ‖a‖ ^ 2 + 2 * ‖a‖ * ‖b‖ * cos (InnerProductGeometry.angle a b) + ‖b‖ ^ 2 := by
  rw [norm_add_sq_real, ← InnerProductGeometry.cos_angle_mul_norm_mul_norm]
  ring

/-- obrazec: »|\vec a - \vec b|^2 = |\vec a|^2 - 2|\vec a||\vec b|\cos\varphi + |\vec b|^2« -/
theorem kvadrat_razlike_kot (a b : E) :
    ‖a - b‖ ^ 2 = ‖a‖ ^ 2 - 2 * ‖a‖ * ‖b‖ * cos (InnerProductGeometry.angle a b) + ‖b‖ ^ 2 := by
  rw [norm_sub_sq_real, ← InnerProductGeometry.cos_angle_mul_norm_mul_norm]
  ring

/-- obrazec: »\vec a \cdot \vec a = |\vec a|^2« -/
theorem skalarni_kvadrat (a : E) : inner ℝ a a = ‖a‖ ^ 2 := real_inner_self_eq_norm_sq a

/-- Pravokotna projekcija b na premico vektorja a.
obrazec: »\vec b_a = \dfrac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a« -/
theorem projekcija (a b : E) : (ℝ ∙ a).starProjection b = (inner ℝ a b / ‖a‖ ^ 2) • a := by
  simpa using Submodule.starProjection_singleton ℝ (v := a) b

/-- Dolžina projekcije (a ≠ 0).
obrazec: »|\vec b_a| = \dfrac{|\vec a \cdot \vec b|}{|\vec a|}« -/
theorem projekcija_dolzina (a b : E) (ha : a ≠ 0) : ‖(ℝ ∙ a).starProjection b‖ = |inner ℝ a b| / ‖a‖ := by
  have hn : ‖a‖ ≠ 0 := norm_ne_zero_iff.2 ha
  rw [projekcija, norm_smul, Real.norm_eq_abs, abs_div, abs_of_nonneg (sq_nonneg ‖a‖)]
  field_simp

end Vektorji

/-! ## Koordinate -/

/-- Razdalja točk v ravnini (`EuclideanSpace ℝ (Fin 2)`, točka !₂[x, y]).
obrazec: »d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}«
obrazec: »d(A, B) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}«
obrazec: »d(P, Q) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}«
obrazec: »|AB| = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}« -/
theorem razdalja_tock (x₁ y₁ x₂ y₂ : ℝ) :
    dist !₂[x₁, y₁] !₂[x₂, y₂] = √((x₂ - x₁) ^ 2 + (y₂ - y₁) ^ 2) := by
  rw [EuclideanSpace.dist_eq]
  congr 1
  simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]
  ring

/-- obrazec: »d^2 = (x - x_A)^2 + (y - y_A)^2« -/
theorem kvadrat_razdalje (x y x_A y_A : ℝ) : dist !₂[x_A, y_A] !₂[x, y] ^ 2 = (x - x_A) ^ 2 + (y - y_A) ^ 2 := by
  rw [razdalja_tock, Real.sq_sqrt (by positivity)]

/-- Razdalja v prostoru (`EuclideanSpace ℝ (Fin 3)`).
obrazec: »|\vec{AB}| = \sqrt{(b_1 - a_1)^2 + (b_2 - a_2)^2 + (b_3 - a_3)^2}« -/
theorem razdalja_tock_3 (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    dist !₂[a₁, a₂, a₃] !₂[b₁, b₂, b₃] = √((b₁ - a₁) ^ 2 + (b₂ - a₂) ^ 2 + (b₃ - a₃) ^ 2) := by
  rw [EuclideanSpace.dist_eq]
  congr 1
  simp [Fin.sum_univ_three, Real.dist_eq, sq_abs]
  ring

/-- Telesna diagonala kvadra z robovi a, b, c (od oglišča 0 do nasprotnega oglišča).
obrazec: »D^2 = a^2 + b^2 + c^2« -/
theorem telesna_diagonala (a b c : ℝ) : dist !₂[0, 0, 0] !₂[a, b, c] ^ 2 = a ^ 2 + b ^ 2 + c ^ 2 := by
  rw [razdalja_tock_3, Real.sq_sqrt (by positivity)]
  ring

/-- Razpolovišče daljice v koordinatah.
obrazec: »S = \left(\dfrac{x_A + x_B}{2}, \dfrac{y_A + y_B}{2}\right)«
obrazec: »x_S = \dfrac{x_1 + x_2}{2}«
obrazec: »y_S = \dfrac{y_1 + y_2}{2}« -/
theorem razpolovisce (x₁ y₁ x₂ y₂ : ℝ) :
    midpoint ℝ !₂[x₁, y₁] !₂[x₂, y₂] = !₂[(x₁ + x₂) / 2, (y₁ + y₂) / 2] := by
  ext i
  fin_cases i <;> simp [midpoint_eq_smul_add] <;> ring

/-- obrazec: »x_S = \dfrac{x_A + x_B}{2} \Rightarrow x_B = 2x_S - x_A«
obrazec: »y_S = \dfrac{y_A + y_B}{2} \Rightarrow y_B = 2y_S - y_A« -/
theorem krajisce_iz_razpolovisca (s a b : ℝ) (h : s = (a + b) / 2) : b = 2 * s - a := by
  rw [h]
  ring

/-- Krožnica s središčem S(p, q) in polmerom r ≥ 0.
obrazec: »(x - p)^2 + (y - q)^2 = r^2« -/
theorem kroznica (p q r x y : ℝ) (hr : 0 ≤ r) :
    !₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 := by
  rw [mem_sphere_iff_norm, ← dist_eq_norm, dist_comm, razdalja_tock]
  constructor
  · intro h
    rw [← h, Real.sq_sqrt (by positivity)]
  · intro h
    rw [h, Real.sqrt_sq hr]

/-- Premici s smernima koeficientoma k₁, k₂ (smerna vektorja (1, k₁), (1, k₂)) sta pravokotni natanko tedaj,
ko je k₁k₂ = −1.
obrazec: »k_1 k_2 = -1 \Leftrightarrow \text{premici sta pravokotni}«
obrazec: »k_1 k_2 = -1«
obrazec: »k_1 \cdot k_2 = -1« -/
theorem pravokotni_premici (k₁ k₂ : ℝ) :
    InnerProductGeometry.angle !₂[1, k₁] !₂[1, k₂] = π / 2 ↔ k₁ * k₂ = -1 := by
  rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, EuclideanSpace.inner_toLp_toLp]
  simp [dotProduct, Fin.sum_univ_two]
  constructor <;> intro h <;> linarith

/-- Skalarni produkt v koordinatah.
obrazec: »\vec a \cdot \vec b = a_1b_1 + a_2b_2 + a_3b_3« -/
theorem skalarni_koordinate (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    inner ℝ !₂[a₁, a₂, a₃] !₂[b₁, b₂, b₃] = a₁ * b₁ + a₂ * b₂ + a₃ * b₃ := by
  rw [EuclideanSpace.inner_toLp_toLp]
  simp [dotProduct, Fin.sum_univ_three]
  ring

/-! ## Ploščina in prostornina (Lebesguova mera) -/

/-- Ploščina kroga s polmerom r ≥ 0.
obrazec: »p = \pi r^2«
obrazec: »S = \pi r^2«
obrazec: »A = \pi r^2«
obrazec: »S_{\text{krog}} = \pi r^2« -/
theorem ploscina_kroga (S : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) :
    (volume (Metric.ball S r)).toReal = π * r ^ 2 := by
  rw [EuclideanSpace.volume_ball_fin_two]
  simp [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal pi_pos.le]
  ring

/-- Prostornina krogle s polmerom r ≥ 0.
obrazec: »V = \dfrac{4}{3}\pi r^3«
obrazec: »V = \tfrac{4}{3}\pi r^3« -/
theorem prostornina_krogle (S : EuclideanSpace ℝ (Fin 3)) (r : ℝ) (hr : 0 ≤ r) :
    (volume (Metric.ball S r)).toReal = 4 / 3 * π * r ^ 3 := by
  rw [EuclideanSpace.volume_ball_fin_three]
  simp [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr,
    ENNReal.toReal_ofReal (by positivity : (0 : ℝ) ≤ π * 4 / 3)]
  ring

/-- Polmer krogle iz prostornine.
obrazec: »r = \sqrt[3]{\dfrac{3V}{4\pi}}« -/
theorem polmer_krogle (V r : ℝ) (hr : 0 ≤ r) (h : V = 4 / 3 * π * r ^ 3) : r = (3 * V / (4 * π)) ^ (1 / 3 : ℝ) := by
  rw [show 3 * V / (4 * π) = r ^ 3 by rw [h]; field_simp, ← Real.rpow_natCast, ← Real.rpow_mul hr]
  norm_num

/-- Prostornina kvadra z robovi a, b, c ≥ 0 (kvader [0, a] × [0, b] × [0, c]).
obrazec: »V = a \cdot b \cdot c«
obrazec: »V = a\,b\,c« -/
theorem prostornina_kvadra (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    (volume (Set.Icc (0 : Fin 3 → ℝ) ![a, b, c])).toReal = a * b * c := by
  rw [Real.volume_Icc_pi]
  simp [Fin.prod_univ_three, ENNReal.toReal_mul, ENNReal.toReal_ofReal ha, ENNReal.toReal_ofReal hb,
    ENNReal.toReal_ofReal hc]

/-- Prostornina kocke z robom a ≥ 0.
obrazec: »V = a^3 = a \cdot a \cdot a« -/
theorem prostornina_kocke (a : ℝ) (ha : 0 ≤ a) :
    (volume (Set.Icc (0 : Fin 3 → ℝ) ![a, a, a])).toReal = a ^ 3 ∧ a ^ 3 = a * a * a := by
  rw [prostornina_kvadra a a a ha ha ha]
  constructor <;> ring

/-- Prostornina valja s polmerom osnovne ploskve r ≥ 0 in višino v ≥ 0 (krog × [0, v]); enakostranični valj v = 2r.
obrazec: »V = \pi r^2 v«
obrazec: »V = \pi r^2 h«
obrazec: »V = \pi r^2 \cdot 2r« -/
theorem prostornina_valja (S : EuclideanSpace ℝ (Fin 2)) (r v : ℝ) (hr : 0 ≤ r) (hv : 0 ≤ v) :
    (volume (Metric.ball S r ×ˢ Set.Icc (0 : ℝ) v)).toReal = π * r ^ 2 * v := by
  rw [Measure.volume_eq_prod, Measure.prod_prod, ENNReal.toReal_mul]
  rw [ploscina_kroga S r hr, Real.volume_Icc, ENNReal.toReal_ofReal (by linarith)]
  ring

/-! ## Verjetnost (verjetnostna mera μ, dogodki so merljive množice) -/

section Verjetnost

variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]

/-- Nasprotni dogodek.
obrazec: »P(\overline{A}) = 1 - P(A)«
obrazec: »P(A) = 1 - P(\overline{A})«
obrazec: »P(\text{not } A) = 1 - P(A)« -/
theorem nasprotni_dogodek (A : Set Ω) (hA : MeasurableSet A) :
    μ.real Aᶜ = 1 - μ.real A ∧ μ.real A = 1 - μ.real Aᶜ := by
  have h := probReal_compl_eq_one_sub (μ := μ) hA
  constructor <;> linarith

/-- Verjetnost vsote (unije) dogodkov; A + B = A ∪ B, A · B = A ∩ B.
obrazec: »P(A + B) = P(A) + P(B) - P(A \cdot B)«
obrazec: »P(A \cup B) = P(A) + P(B) - P(A \cap B)« -/
theorem verjetnost_unije (A B : Set Ω) (hB : MeasurableSet B) :
    μ.real (A ∪ B) = μ.real A + μ.real B - μ.real (A ∩ B) := by
  have h := measureReal_union_add_inter (μ := μ) (s := A) hB
  linarith

/-- Nezdružljiva dogodka (A ∩ B = ∅).
obrazec: »P(A + B) = P(A) + P(B) \quad (A \cdot B = \emptyset)« -/
theorem verjetnost_nezdruzljivih (A B : Set Ω) (hB : MeasurableSet B) (h : A ∩ B = ∅) :
    μ.real (A ∪ B) = μ.real A + μ.real B :=
  measureReal_union (Set.disjoint_iff_inter_eq_empty.2 h) hB

/-- Popolna verjetnost za razbitje S, S̄ (S₂ = S̄₁); pogojna verjetnost P(R | S) = P(S ∩ R)/P(S), P(S), P(S̄) ≠ 0.
obrazec: »P(R) = P(S_1) \cdot P(R \mid S_1) + P(S_2) \cdot P(R \mid S_2)«
obrazec: »P(N) = P(A) \cdot P(N \mid A) + P(B) \cdot P(N \mid B)«
obrazec: »P(E) = P(E_1)P(E \mid E_1) + P(E_2)P(E \mid E_2)«
obrazec: »P(D_2) = P(D_1) \cdot P(D_2 \mid D_1) + P(\overline{D_1}) \cdot P(D_2 \mid \overline{D_1})« -/
theorem popolna_verjetnost (S R : Set Ω) (hS : MeasurableSet S) (h0 : μ.real S ≠ 0) (h1 : μ.real Sᶜ ≠ 0) :
    μ.real R = μ.real S * (μ.real (S ∩ R) / μ.real S) + μ.real Sᶜ * (μ.real (Sᶜ ∩ R) / μ.real Sᶜ) := by
  rw [mul_div_cancel₀ _ h0, mul_div_cancel₀ _ h1, Set.inter_comm S R, Set.inter_comm Sᶜ R, ← Set.sdiff_eq]
  exact (measureReal_inter_add_sdiff (μ := μ) (s := R) hS).symm

/-- Bayesova formula: P(D | +) = P(D ∩ +)/P(+), P(+ | D) = P(D ∩ +)/P(D) (P(D), P(D̄) ≠ 0).
obrazec: »P(D \mid +) = \dfrac{P(D)P(+ \mid D)}{P(D)P(+ \mid D) + P(\bar D)P(+ \mid \bar D)}«
obrazec: »P(D \mid +) = \dfrac{P(D)P(+ \mid D)}{P(D)P(+ \mid D) + P(\bar{D})P(+ \mid \bar{D})}« -/
theorem bayes (D T : Set Ω) (hD : MeasurableSet D) (h0 : μ.real D ≠ 0) (h1 : μ.real Dᶜ ≠ 0) :
    μ.real (D ∩ T) / μ.real T = μ.real D * (μ.real (D ∩ T) / μ.real D) /
      (μ.real D * (μ.real (D ∩ T) / μ.real D) + μ.real Dᶜ * (μ.real (Dᶜ ∩ T) / μ.real Dᶜ)) := by
  rw [← popolna_verjetnost μ D T hD h0 h1, mul_div_cancel₀ _ h0]

end Verjetnost

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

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

private lemma lcm3_najmanjsi (a b c : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    IsLeast {m | 0 < m ∧ a ∣ m ∧ b ∣ m ∧ c ∣ m} (Nat.lcm (Nat.lcm a b) c) :=
  ⟨⟨Nat.lcm_pos (Nat.lcm_pos ha hb) hc, (Nat.dvd_lcm_left a b).trans (Nat.dvd_lcm_left _ _),
      (Nat.dvd_lcm_right a b).trans (Nat.dvd_lcm_left _ _), Nat.dvd_lcm_right _ _⟩,
    fun _ hm => Nat.le_of_dvd hm.1 (Nat.lcm_dvd (Nat.lcm_dvd hm.2.1 hm.2.2.1) hm.2.2.2)⟩

/-- Pravi kot v kompleksni ravnini: ∠(1, 0, i) = π/2. -/
private lemma pravi_kot_C : ∠ (1 : ℂ) 0 Complex.I = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]

/-- Točke 0, 1, i niso kolinearne. -/
private lemma nekolinearne_C : ¬Collinear ℝ ({0, 1, Complex.I} : Set ℂ) := by
  rw [collinear_iff_of_mem (p₀ := (0 : ℂ)) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨r, hr⟩ := hv 1 (by simp)
  obtain ⟨s, hs⟩ := hv Complex.I (by simp)
  have h1 := congrArg Complex.re hr
  have h2 := congrArg Complex.im hr
  have h3 := congrArg Complex.re hs
  have h4 := congrArg Complex.im hs
  simp only [vadd_eq_add, add_zero, Complex.smul_re, Complex.smul_im, smul_eq_mul, Complex.one_re,
    Complex.one_im, Complex.I_re, Complex.I_im] at h1 h2 h3 h4
  have : (1 : ℝ) = 0 := by linear_combination h4 + (s * v.im) * h1 - (s * v.re) * h2
  exact one_ne_zero this

/-- Pošten kovanec: Bernoullijeva porazdelitev na Bool z verjetnostjo 1/2. -/
local notation "kovanec" => ProbabilityTheory.bernoulliMeasure true false ⟨1 / 2, by norm_num, by norm_num⟩

private lemma kovanec_t : (kovanec).real {true} ≠ 0 := by
  rw [ProbabilityTheory.bernoulliMeasure_real_apply_of_mem_of_notMem _ (measurableSet_singleton true)
    (Set.mem_singleton true) (by simp)]
  norm_num

private lemma kovanec_f : (kovanec).real {true}ᶜ ≠ 0 := by
  rw [ProbabilityTheory.bernoulliMeasure_real_apply_of_notMem_of_mem _ (measurableSet_singleton true).compl
    (by simp) (by simp)]
  norm_num

example := nsd_krat_nsv 4 6 (Nat.gcd 4 6) (Nat.lcm 4 6) (by norm_num) (by norm_num) (gcd_najvecji 4 6 (by norm_num))
  (lcm_najmanjsi 4 6 (by norm_num) (by norm_num))
example := nsd_treh 4 6 8 (Nat.gcd (Nat.gcd 4 6) 8) (by norm_num) (gcd3_najvecji 4 6 8 (by norm_num))
example := nsv_treh 2 3 4 (Nat.lcm (Nat.lcm 2 3) 4) (by norm_num) (by norm_num) (by norm_num)
  (lcm3_najmanjsi 2 3 4 (by norm_num) (by norm_num) (by norm_num))
example := deljenje_z_ostankom 7 2 (by norm_num)
example := deli_kombinacijo 2 4 6 1 1 (by norm_num) (by norm_num)
example := kongruenca_potenc 7 1 3 2 (by decide)
example := kongruenca_polinoma 7 1 3 (by decide)
example := mali_fermat 5 (by norm_num) 2 (by norm_num)
example := stevilo_deliteljev 2 3 1 1 (by norm_num) (by norm_num) (by norm_num)
example := vsota_deliteljev 2 3 1 1 (by norm_num) (by norm_num) (by norm_num)
example := diofantska 1 1 2 1 1 isCoprime_one_left (by norm_num) (by norm_num) 0 2
example := pravilo_vsote ({1} : Finset ℕ) {2} (by simp)
example := variacije 3 2 (by norm_num)
example := kombinacije 3 2 (by norm_num)
example := fakulteta_rekurzija 3 (by norm_num)
example := varianca 2 (by norm_num) ![1, 3]
example := skupna_sredina 1 1 (by norm_num) (by norm_num) ![1] ![3]
example := nova_sredina 1 (by norm_num) ![1] 3
example := zacetna_vrednost 2 1 1 3 (by norm_num)
example := zacetna_vrednost_f (fun x => 2 * x + 1) 2 1 (fun _ => rfl)
example := nicla_linearne 2 4 (-2) (by norm_num)
example := inverz_linearne 2 1 1 3 (by norm_num)
example := premica_skozi_tocko 2 1 1 3 0 1 (by norm_num)
example := linearna_z_niclo 2 (-2) 1 (by norm_num) 0
example := smerni_koeficient 2 1 0 1 1 3 (by norm_num) (by norm_num) (by norm_num)
example := implicitna_premica 1 1 (-2) 1 1 (by norm_num)
example := odseka 1 1 (-2) 2 2 (by norm_num) (by norm_num)
example := odvod_produkta id id 1 1 2 (hasDerivAt_id 2) (hasDerivAt_id 2)
example := odvod_kolicnika id (fun _ => 2) 1 0 3 (hasDerivAt_id 3) (hasDerivAt_const 3 2) (by norm_num)
example := verizno_pravilo sin id (cos 1) 1 1 (hasDerivAt_sin 1) (hasDerivAt_id 1)
example := odvod_ln_u id 1 2 (hasDerivAt_id 2) (by norm_num)
example := odvod_korena_u id 1 4 (hasDerivAt_id 4) (by norm_num)
example := odvod_e_u id 1 0 (hasDerivAt_id 0)
example := odvod_sin_u id 1 0 (hasDerivAt_id 0)
example := odvod_kvadrata_u id 1 3 (hasDerivAt_id 3)
example := odvod_ln 2 (by norm_num)
example := odvod_1_x 2 (by norm_num)
example := odvod_korena 4 (by norm_num)
example := ekstrem_drugi_odvod (fun _ => 0) 0 continuousAt_const (by simp)
private lemma drugi_odvod_kvadrata (c : ℝ) : deriv (deriv (fun x : ℝ => c * x ^ 2)) = fun _ => 2 * c := by
  have h1 : deriv (fun x : ℝ => c * x ^ 2) = fun x => c * (2 * x) := by
    funext x; simp
  rw [h1]; funext x
  have : (fun x : ℝ => c * (2 * x)) = fun x => (2 * c) * x := by funext y; ring
  rw [this]; simp
example : IsLocalMin (fun x : ℝ => 1 * x ^ 2) 0 :=
  (ekstrem_drugi_odvod (fun x => 1 * x ^ 2) 0 (by fun_prop) (by simp)).1 (by rw [drugi_odvod_kvadrata]; norm_num)
example : IsLocalMax (fun x : ℝ => -1 * x ^ 2) 0 :=
  (ekstrem_drugi_odvod (fun x => -1 * x ^ 2) 0 (by fun_prop) (by simp)).2 (by rw [drugi_odvod_kvadrata]; norm_num)
example := konveksna (fun x => x ^ 2) Set.univ convex_univ (Continuous.continuousOn (continuous_pow 2))
  (fun x _ => by norm_num [Finset.prod_range_succ])
example := konkavna (fun x => -x ^ 2) Set.univ convex_univ (Continuous.continuousOn (continuous_pow 2).neg)
  (fun x _ => by norm_num [Finset.prod_range_succ])
example := nicla_na_intervalu (fun x => x) (-1) 1 (by norm_num) continuousOn_id (by norm_num)
example := vmesna_vrednost (fun x => x) 0 1 (1 / 2) (by norm_num) continuousOn_id
  (Set.mem_uIcc.2 (Or.inl ⟨by norm_num, by norm_num⟩))
example := integral_ex.2 (fun x => exp x + 5) (integral_ex.1 5)
example := (integral_ekx 2 (by norm_num)).2 (fun x => 1 / 2 * exp (2 * x) + 5) ((integral_ekx 2 (by norm_num)).1 5)
example := (integral_cos_kx 2 (by norm_num)).2 (fun x => 1 / 2 * sin (2 * x) + 5)
  ((integral_cos_kx 2 (by norm_num)).1 5)
example := integral_x.2 (fun x => x ^ 2 / 2 + 5) (integral_x.1 5)
example := (integral_tn 2).2 (fun t : ℝ => t ^ (2 + 1) / ((2 : ℕ) + 1 : ℝ) + 5) ((integral_tn 2).1 5)
example := integral_x_pol.2.1 (fun x => x ^ (3 / 2 : ℝ) / (3 / 2) + 5) (integral_x_pol.1 5)
example := integral_x_minus2.2.1 (fun x => x ^ (-1 : ℤ) / (-1) + 5) (fun x hx => integral_x_minus2.1 5 x hx.ne')
example := integral_x_minus2.2.2.1 (fun x => x ^ (-1 : ℤ) / (-1) + 5) (fun x hx => integral_x_minus2.1 5 x hx.ne)
example := integral_ln.2 (fun x => x * Real.log x - x + 5) (integral_ln.1 5)
example := integral_xex.2 (fun x => (x - 1) * exp x + 5) (integral_xex.1 5)
example := (integral_k_x_a 2 1).2.1 (fun x => 2 * Real.log |x - 1| + 5)
  (fun x hx => (integral_k_x_a 2 1).1 5 x hx.ne')
example := (integral_k_x_a 2 1).2.2 (fun x => 2 * Real.log |x - 1| + 5)
  (fun x hx => (integral_k_x_a 2 1).1 5 x hx.ne)
example := integral_dt_t.2.1 (fun t => Real.log |t| + 5) (fun t ht => integral_dt_t.1 5 t ht.ne')
example := integral_dt_t.2.2 (fun t => Real.log |t| + 5) (fun t ht => integral_dt_t.1 5 t ht.ne)
example := per_partes id id (fun _ => 1) (fun _ => 1) 0 1 (fun x _ => hasDerivAt_id x) (fun x _ => hasDerivAt_id x)
  intervalIntegrable_const intervalIntegrable_const
example := per_partes_nedoloceni id (fun _ => 1) (fun _ => 1) (fun _ => 0) id (fun x => hasDerivAt_id x)
  (fun x => hasDerivAt_const x 1) (fun x => by simpa using hasDerivAt_id x) 0
example := integral_aditivnost (fun _ => 1) 0 1 2 intervalIntegrable_const intervalIntegrable_const
example := integral_vsote (fun _ => 1) (fun _ => 2) 0 1 intervalIntegrable_const intervalIntegrable_const
example := integral_kf_m (fun _ => 1) 0 1 2 3 intervalIntegrable_const
example := newton_leibniz_0 (fun _ => 1) id 2 (fun x _ => hasDerivAt_id x) intervalIntegrable_const
example := pitagora_hipotenuza (1 : ℂ) Complex.I 0 pravi_kot_C
example := pitagora_kateta (1 : ℂ) Complex.I 0 pravi_kot_C
example := kosinus_kota (1 : ℂ) Complex.I 0 Complex.I_ne_zero (by norm_num)
example := vsota_kotov (0 : ℂ) 1 Complex.I (by norm_num)
example := zunanji_kot (0 : ℂ) Complex.I (midpoint ℝ 0 2) 2 Complex.I_ne_zero.symm
  (EuclideanGeometry.angle_midpoint_eq_pi 0 2 (by norm_num))
example := enakokraki (1 : ℂ) (-1) 0 (by norm_num [Complex.ext_iff]) (by norm_num [Complex.dist_eq])
example := trikotniska (0 : ℂ) 1 Complex.I nekolinearne_C
example := nekolinearne_iz_strogih (A := (0 : ℂ)) (B := 3) (C := ⟨0, 4⟩)
  (by simp only [Complex.dist_eq_re_im]; norm_num) (by simp only [Complex.dist_eq_re_im]; norm_num)
  (by simp only [Complex.dist_eq_re_im]; norm_num)
example := (trikotnik_obstaja 3 4 5).2 ⟨by norm_num [abs_of_neg], by norm_num⟩
example := najdaljsa_stranica 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := trikotnik_najdaljsa 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := sinusni_izrek (0 : ℂ) 1 Complex.I nekolinearne_C
example := sinus_beta (0 : ℂ) 1 Complex.I (by norm_num [Complex.ext_iff])
example := stranica_c (0 : ℂ) 1 Complex.I nekolinearne_C
example := delilna_tocka (0 : ℂ) 1 1 1 (by norm_num) (by norm_num) (by norm_num)
example := projekcija_dolzina (1 : ℂ) Complex.I one_ne_zero
example := krajisce_iz_razpolovisca 2 1 3 (by norm_num)
example := kroznica 0 0 1 1 0 (by norm_num)
example := ploscina_kroga 0 1 (by norm_num)
example := prostornina_krogle 0 1 (by norm_num)
example := polmer_krogle (4 / 3 * π) 1 (by norm_num) (by ring)
example := prostornina_kvadra 1 2 3 (by norm_num) (by norm_num) (by norm_num)
example := prostornina_kocke 2 (by norm_num)
example := prostornina_valja 0 1 2 (by norm_num) (by norm_num)
example := nasprotni_dogodek kovanec {true} (measurableSet_singleton true)
example := verjetnost_unije kovanec {true} {false} (measurableSet_singleton false)
example := verjetnost_nezdruzljivih kovanec {true} {false}
  (measurableSet_singleton false) (by simp)
example := popolna_verjetnost kovanec {true} Set.univ (measurableSet_singleton true)
  kovanec_t kovanec_f
example := bayes kovanec {true} Set.univ (measurableSet_singleton true)
  kovanec_t kovanec_f

end Evklid.Generatorji.Obrazci3
