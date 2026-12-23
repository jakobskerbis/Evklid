/-
vir: content/lessons/UNI-ULFKKT-MAT/realna-in-kompleksna-stevila.md
sha256: 29b9d5ccc6987f84fbaba05a1926357c5c9668f68216b65eada9384dd2fd162b
Model: ℂ in ℝ sta Mathlibova obsega (`Complex.I` = i, `starRingEnd ℂ` = konjugiranje, ‖z‖ = |z|, `Complex.arg` = glavna vrednost argumenta
na (−π, π]); e^{iφ} je `cexp (φ * I)`. Supremum/infimum sta `IsLUB`/`IsGLB`, maksimum/minimum `IsGreatest`/`IsLeast`; številske množice so
podmnožice ℂ. n-ti koren pozitivnega r je r^(1/n), `W n r φ k` je k-ti koren iz formule. Vrtenje za kot α pomeni, da se argument poveča za α.
Stopinje so π/180; enote (Ω, V, A, Hz) so izpuščene (s faktorji 10⁻⁶ in 10³), približki so dokazani z mejami.
Ni v Leanu: periodičnost decimalnega zapisa racionalnih števil, sodo število nerealnih ničel realnega
polinoma (dokazana je realna ničla pri lihi stopnji), risbe v kompleksni ravnini, impedanca in
fazni zamik kot fizikalna modela (samo račun), Nyquistov diagram, Fourierova analiza signalov NMR/FTIR, napotki in cilji za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.RealnaInKompleksnaStevila

open Complex ComplexConjugate
open Real (pi_pos)

local notation "π" => Real.pi

/-- pomozno -/
theorem ep (φ : ℝ) : cexp (φ * I) = Real.cos φ + Real.sin φ * I := by
  rw [exp_mul_I, ofReal_cos, ofReal_sin]

/-- pomozno -/
theorem ex (φ c s : ℝ) (t : ℂ) (ht : t = φ * I) (hc : Real.cos φ = c) (hs : Real.sin φ = s) : cexp t = c + s * I := by
  rw [ht, ep, hc, hs]

/-- pomozno -/
theorem nz (z : ℂ) (a b c : ℝ) (hz : z = a + b * I) (hc : 0 ≤ c) (h : a ^ 2 + b ^ 2 = c ^ 2) : ‖z‖ = c := by
  rw [hz, norm_add_mul_I, h, Real.sqrt_sq hc]

/-- pomozno -/
theorem s3 : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by
  rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num

/-- pomozno -/
theorem e3 : cexp (π / 3 * I) = 1 / 2 + √3 / 2 * I := by
  have := ex (π / 3) _ _ (π / 3 * I) (by push_cast; ring) (Real.cos_pi_div_three) (Real.sin_pi_div_three)
  rw [this]; push_cast; ring

/-- pomozno -/
theorem e2 : cexp (π / 2 * I) = I := by
  rw [ex (π / 2) 0 1 _ (by push_cast; ring) Real.cos_pi_div_two Real.sin_pi_div_two]; simp

/-- pomozno -/
theorem e2pi : cexp (2 * π * I) = 1 := exp_two_pi_mul_I

/-- pomozno -/
theorem ag (z : ℂ) (r φ : ℝ) (hr : 0 < r) (hφ : φ ∈ Set.Ioc (-π) π) (h : z = r * cexp (φ * I)) : arg z = φ := by
  rw [h, exp_mul_I]; exact arg_mul_cos_add_sin_mul_I hr hφ

/-- Enakost eksponentov do večkratnika 2π.
pomozno -/
theorem ekv (φ ψ : ℝ) : cexp (φ * I) = cexp (ψ * I) ↔ ∃ k : ℤ, φ = ψ + k * (2 * π) := by
  rw [exp_eq_exp_iff_exists_int]
  refine exists_congr fun k => ⟨fun h => ?_, fun h => ?_⟩
  · have := congrArg Complex.im h
    simpa using this
  · rw [h]; push_cast; ring

/-! ## Uvod in realna števila -/

/-- Vsako zaporedje, ki se zgošča (Cauchyjevo), ima realno limito.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#zgoscajoce
besedilo: »realna števila nimajo »lukenj«: vsako zaporedje, ki se zgošča, ima limito med realnimi števili.« -/
theorem zgoscajoce (a : ℕ → ℝ) (h : ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, |a m - a n| < ε) : ∃ L, Filter.Tendsto a Filter.atTop (nhds L) :=
  cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.2 fun ε he => by simpa [Real.dist_eq] using h ε he)

example := zgoscajoce (fun n => 1 / ((n : ℝ) + 1)) fun ε he => by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt he
  have k : ∀ n ≥ N, 0 < 1 / ((n : ℝ) + 1) ∧ 1 / ((n : ℝ) + 1) < ε := fun n hn =>
    ⟨by positivity, (one_div_le_one_div_of_le (by positivity) (by have : (N : ℝ) ≤ n := by exact_mod_cast hn
                                                                  linarith)).trans_lt hN⟩
  exact ⟨N, fun m hm n hn => abs_sub_lt_iff.2 ⟨by linarith [(k m hm).2, (k n hn).1], by linarith [(k n hn).2, (k m hm).1]⟩⟩

/-- x² + 1 = 0 nima realne rešitve; v ℂ ima vsaka polinomska enačba (stopnje ≥ 1) rešitev.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#uvod
besedilo: »Enačba $x^2 + 1 = 0$ nima realne rešitve. Ko dodamo število $i$ z lastnostjo $i^2 = -1$, dobimo **kompleksna števila**, v katerih ima vsaka polinomska enačba rešitev.« -/
theorem uvod : (¬ ∃ x : ℝ, x ^ 2 + 1 = 0) ∧ I ^ 2 = -1 ∧
    ∀ p : Polynomial ℂ, 1 ≤ p.natDegree → ∃ z, p.eval z = 0 :=
  ⟨fun ⟨x, h⟩ => by nlinarith [sq_nonneg x], I_sq, fun p h =>
    Complex.exists_root (Polynomial.natDegree_pos_iff_degree_pos.mp h)⟩

example := uvod.2.2 Polynomial.X (by simp)

/-- Naravna števila (brez 0) v ℂ. -/
def sN : Set ℂ := {z | ∃ n : ℕ, 0 < n ∧ z = n}
/-- Cela števila v ℂ. -/
def sZ : Set ℂ := {z | ∃ n : ℤ, z = n}
/-- Racionalna števila v ℂ. -/
def sQ : Set ℂ := {z | ∃ q : ℚ, z = q}
/-- Realna števila v ℂ. -/
def sR : Set ℂ := {z | ∃ x : ℝ, z = x}

/-- pomozno -/
theorem mnoz : sN ⊂ sZ ∧ sZ ⊂ sQ ∧ sQ ⊂ sR ∧ sR ⊂ Set.univ := by
  refine ⟨⟨?_, fun h => ?_⟩, ⟨?_, fun h => ?_⟩, ⟨?_, fun h => ?_⟩, ⟨fun _ _ => trivial, fun h => ?_⟩⟩
  · rintro _ ⟨n, _, rfl⟩; exact ⟨n, by simp⟩
  · obtain ⟨n, hn, h⟩ := h (show (0 : ℂ) ∈ sZ from ⟨0, by simp⟩)
    have : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    exact this h.symm
  · rintro _ ⟨n, rfl⟩; exact ⟨n, by simp⟩
  · obtain ⟨n, h⟩ := h (show ((1 / 2 : ℚ) : ℂ) ∈ sQ from ⟨1 / 2, rfl⟩)
    have h2 : ((1 / 2 : ℚ)) = (n : ℚ) := by exact_mod_cast h
    have h3 : (1 : ℚ) = ((2 * n : ℤ) : ℚ) := by push_cast; linarith
    have : (1 : ℤ) = 2 * n := by exact_mod_cast h3
    omega
  · rintro _ ⟨q, rfl⟩; exact ⟨q, by simp⟩
  · obtain ⟨q, h⟩ := h (show ((√2 : ℝ) : ℂ) ∈ sR from ⟨√2, rfl⟩)
    have h2 : (√2 : ℝ) = (q : ℝ) := by exact_mod_cast h
    exact irrational_sqrt_two ⟨q, h2.symm⟩
  · obtain ⟨x, h⟩ := h (Set.mem_univ I)
    have := congrArg Complex.im h
    simp at this

/-- e je iracionalen: iz e = p/q bi bilo q!·(e − ∑_{m ≤ q} 1/m!) celo število med 0 in 1.
pomozno -/
theorem e_irac : Irrational (Real.exp 1) := by
  rintro ⟨r, hr⟩
  obtain ⟨q, hq⟩ : ∃ q, r.den = q + 1 := ⟨r.den - 1, by have := r.pos; omega⟩
  have b := Real.exp_bound (x := 1) (by simp) (n := q + 2) (by omega)
  have l := Real.sum_le_exp_of_nonneg (zero_le_one) (q + 3)
  rw [Finset.sum_range_succ] at l
  have f0 : (0 : ℝ) < (q + 1).factorial := by positivity
  have i1 : ((q + 1).factorial : ℝ) * Real.exp 1 = ((q.factorial * r.num : ℤ) : ℝ) := by
    have h : (r : ℝ) * (q + 1) = r.num := by
      have := Rat.mul_den_eq_num r
      rw [hq] at this; exact_mod_cast this
    rw [← hr, Nat.factorial_succ]; push_cast; rw [← h]; ring
  obtain ⟨B, i2⟩ : ∃ B : ℤ, ((q + 1).factorial : ℝ) * ∑ m ∈ Finset.range (q + 2), (1 : ℝ) ^ m / m.factorial = B := by
    refine ⟨((∑ m ∈ Finset.range (q + 2), (q + 1).factorial / m.factorial : ℕ) : ℤ), ?_⟩
    rw [Finset.mul_sum, Int.cast_natCast, Nat.cast_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    have hm := Finset.mem_range.1 hm
    rw [Nat.cast_div (Nat.factorial_dvd_factorial (by omega)) (by positivity), one_pow, mul_one_div]
  have p1 : 0 < ((q + 1).factorial : ℝ) * Real.exp 1 - (q + 1).factorial * ∑ m ∈ Finset.range (q + 2), (1 : ℝ) ^ m / m.factorial := by
    rw [← mul_sub]
    refine mul_pos f0 ?_
    have : (0 : ℝ) < 1 ^ (q + 2) / (q + 2).factorial := by positivity
    linarith
  have p2 : ((q + 1).factorial : ℝ) * Real.exp 1 - (q + 1).factorial * ∑ m ∈ Finset.range (q + 2), (1 : ℝ) ^ m / m.factorial < 1 := by
    rw [← mul_sub]
    refine (mul_le_mul_of_nonneg_left ((le_abs_self _).trans b) f0.le).trans_lt ?_
    rw [abs_one, one_pow, one_mul, Nat.factorial_succ (q + 1), ← mul_div_assoc, div_lt_one (by positivity)]
    push_cast
    nlinarith [mul_pos f0 (show (0 : ℝ) < q ^ 2 + 3 * q + 1 by positivity)]
  rw [i1, i2] at p1 p2
  have p1 : (0 : ℤ) < q.factorial * r.num - B := by exact_mod_cast p1
  have p2 : (q.factorial * r.num - B : ℤ) < 1 := by exact_mod_cast p2
  omega

/-- √2, π in e so iracionalna; vsako realno število je racionalno ali iracionalno, nobeno oboje.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#iracionalni
besedilo: »Števila, kot so $\sqrt{2}$, $\pi$ in $e$, niso racionalna (so **iracionalna**); skupaj z racionalnimi tvorijo **realna števila** $\mathbb{R}$.« -/
theorem iracionalni : Irrational √2 ∧ Irrational π ∧ Irrational (Real.exp 1) ∧ Set.range ((↑) : ℚ → ℝ) ∪ {x | Irrational x} = Set.univ ∧
    Disjoint (Set.range ((↑) : ℚ → ℝ)) {x | Irrational x} :=
  ⟨irrational_sqrt_two, irrational_pi, e_irac, Set.union_compl_self _, disjoint_compl_right⟩

/-- ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ ⊂ ℂ (prave podmnožice).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#stevilske-mnozice
besedilo: »Velja $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \subset \mathbb{C}$.« -/
theorem stevilske_mnozice : sN ⊂ sZ ∧ sZ ⊂ sQ ∧ sQ ⊂ sR ∧ sR ⊂ Set.univ := mnoz

/-- pomozno -/
theorem sodi {p q : ℕ} (h : p ^ 2 = 2 * q ^ 2) : Even p ∧ Even q := by
  have hp : Even p := (Nat.even_pow.mp (⟨q ^ 2, by omega⟩ : Even (p ^ 2))).1
  obtain ⟨m, rfl⟩ := hp
  exact ⟨⟨m, rfl⟩, (Nat.even_pow.mp (⟨m ^ 2, by nlinarith⟩ : Even (q ^ 2))).1⟩

/-- pomozno -/
theorem kor2 (p q : ℕ) (hq : 0 < q) (h : √2 = (p : ℝ) / q) : p ^ 2 = 2 * q ^ 2 := by
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  rw [h, div_pow, div_eq_iff (by positivity)] at h2
  exact_mod_cast h2

/-- Iracionalnost √2 s koraki dokaza.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koren-dva
besedilo: »**Trditev.** $\sqrt{2}$ ni racionalno število. *Dokaz (s protislovjem).* Recimo, da je $\sqrt{2} = \frac{p}{q}$ z okrajšanim ulomkom ($p, q \in \mathbb{N}$ tuji). Tedaj je $p^2 = 2q^2$, zato je $p^2$ sod in s tem tudi $p$ (kvadrat lihega števila je lih). Pišemo $p = 2m$ in dobimo $4m^2 = 2q^2$, torej $q^2 = 2m^2$ in je sod tudi $q$. Števili $p$ in $q$ sta obe sodi, kar nasprotuje okrajšanosti ulomka. $\square$« -/
theorem koren_dva : Irrational √2 ∧ (∀ p q : ℕ, 0 < q → √2 = (p : ℝ) / q → p ^ 2 = 2 * q ^ 2) ∧
    (∀ p : ℕ, Odd p → Odd (p ^ 2)) ∧ (∀ p q : ℕ, p ^ 2 = 2 * q ^ 2 → Even (p ^ 2) ∧ Even p) ∧
    (∀ m q : ℕ, (2 * m) ^ 2 = 2 * q ^ 2 → 4 * m ^ 2 = 2 * q ^ 2 ∧ q ^ 2 = 2 * m ^ 2 ∧ Even q) ∧
    ¬ ∃ p q : ℕ, 0 < q ∧ Nat.Coprime p q ∧ √2 = (p : ℝ) / q := by
  refine ⟨irrational_sqrt_two, kor2, fun p h => h.pow, fun p q h => ⟨⟨q ^ 2, by omega⟩, (sodi h).1⟩,
    fun m q h => ⟨by nlinarith, by nlinarith, (sodi h).2⟩, ?_⟩
  rintro ⟨p, q, hq, hc, h⟩
  obtain ⟨h1, h2⟩ := sodi (kor2 p q hq h)
  have := Nat.dvd_gcd h1.two_dvd h2.two_dvd
  rw [hc] at this
  omega

example := koren_dva.2.2.1 3 (by decide)
example := koren_dva.2.2.2.1 0 0 (by norm_num)
example := koren_dva.2.2.2.2.1 0 0 (by norm_num)

/-- Trihotomija in usklajenost urejenosti z računskimi operacijami.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#urejen-obseg
besedilo: »za vsaki dve števili velja $a < b$, $a = b$ ali $a > b$, urejenost pa je usklajena z računskimi operacijami.« -/
theorem urejen_obseg (a b : ℝ) : (a < b ∨ a = b ∨ a > b) ∧ (∀ c, a < b ↔ a + c < b + c) ∧
    ∀ c, 0 < c → (a < b ↔ a * c < b * c) :=
  ⟨lt_trichotomy a b, fun c => (add_lt_add_iff_right c).symm, fun _ hc => (mul_lt_mul_iff_left₀ hc).symm⟩

example := (urejen_obseg 1 2).2.2 3 (by norm_num)

/-- pomozno -/
theorem lub (A : Set ℝ) (s : ℝ) : IsLUB A s ↔ (∀ a ∈ A, a ≤ s) ∧ ∀ ε, 0 < ε → ∃ a ∈ A, a > s - ε := by
  constructor
  · intro h
    refine ⟨fun a ha => h.1 ha, fun ε hε => ?_⟩
    by_contra hc
    push Not at hc
    have := h.2 (show s - ε ∈ upperBounds A from fun a ha => hc a ha)
    linarith
  · rintro ⟨h1, h2⟩
    refine ⟨fun a ha => h1 a ha, fun t ht => ?_⟩
    by_contra hc
    obtain ⟨a, ha, h⟩ := h2 (s - t) (by linarith)
    have := ht ha
    linarith

/-- pomozno -/
theorem glb (A : Set ℝ) (s : ℝ) : IsGLB A s ↔ (∀ a ∈ A, s ≤ a) ∧ ∀ ε, 0 < ε → ∃ a ∈ A, a < s + ε := by
  constructor
  · intro h
    refine ⟨fun a ha => h.1 ha, fun ε hε => ?_⟩
    by_contra hc
    push Not at hc
    have := h.2 (show s + ε ∈ lowerBounds A from fun a ha => hc a ha)
    linarith
  · rintro ⟨h1, h2⟩
    refine ⟨fun a ha => h1 a ha, fun t ht => ?_⟩
    by_contra hc
    obtain ⟨a, ha, h⟩ := h2 (t - s) (by linarith)
    have := ht ha
    linarith

/-- Zgornja meja in navzgor omejena množica.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#zgornja-meja
besedilo: »Število $M$ je **zgornja meja** množice $A$, če je $a \le M$ za vsak $a \in A$; množica je **navzgor omejena**, če ima kakšno zgornjo mejo.« -/
theorem zgornja_meja (A : Set ℝ) : (∀ M, M ∈ upperBounds A ↔ ∀ a ∈ A, a ≤ M) ∧
    (BddAbove A ↔ ∃ M, ∀ a ∈ A, a ≤ M) := ⟨fun _ => Iff.rfl, Iff.rfl⟩

example := (zgornja_meja (Set.Ioo 0 1)).1 1

/-- Pogoj (ii) supremuma: nobeno manjše število ni zgornja meja; (i) in (ii) skupaj povesta natanko, da je s supremum.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#supremum-pogoj
besedilo: »(ii) za vsak $\varepsilon > 0$ obstaja $a \in A$ z $a > s - \varepsilon$ (nobeno manjše število ni zgornja meja).« -/
theorem supremum_pogoj (A : Set ℝ) (s : ℝ) :
    ((∀ ε, 0 < ε → ∃ a ∈ A, a > s - ε) ↔ ∀ t, t < s → t ∉ upperBounds A) ∧
    (IsLUB A s ↔ (∀ a ∈ A, a ≤ s) ∧ ∀ ε, 0 < ε → ∃ a ∈ A, a > s - ε) := by
  refine ⟨⟨fun h t ht hu => ?_, fun h ε hε => ?_⟩, lub A s⟩
  · obtain ⟨a, ha, h⟩ := h (s - t) (by linarith)
    have := hu ha
    linarith
  · by_contra hc
    push Not at hc
    exact h (s - ε) (by linarith) fun a ha => hc a ha

example := (supremum_pogoj (Set.Ioo 0 1) 1).2.mp (isLUB_Ioo one_pos)

/-- pomozno -/
theorem brezmax : ¬ ∃ m : ℝ, IsGreatest (Set.Ioo (0 : ℝ) 1) m := by
  rintro ⟨m, ⟨h1, h2⟩, h3⟩
  have := h3 (show (m + 1) / 2 ∈ Set.Ioo (0 : ℝ) 1 from ⟨by linarith, by linarith⟩)
  linarith

/-- Maksimum = supremum, ki pripada množici; analogno infimum in minimum; sup (0,1) = 1, maksimuma ni.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#maksimum
besedilo: »Če $\sup A$ pripada $A$, je to **maksimum**. Analogno definiramo **infimum** (natančno spodnjo mejo) in minimum. Primer: $\sup\,(0, 1) = 1$, maksimuma pa interval $(0, 1)$ nima.« -/
theorem maksimum (A : Set ℝ) (s : ℝ) : (IsGreatest A s ↔ IsLUB A s ∧ s ∈ A) ∧
    (IsGLB A s ↔ (∀ a ∈ A, s ≤ a) ∧ ∀ ε, 0 < ε → ∃ a ∈ A, a < s + ε) ∧ (IsLeast A s ↔ IsGLB A s ∧ s ∈ A) ∧
    IsLUB (Set.Ioo (0 : ℝ) 1) 1 ∧ ¬ ∃ m : ℝ, IsGreatest (Set.Ioo (0 : ℝ) 1) m :=
  ⟨⟨fun h => ⟨h.isLUB, h.1⟩, fun h => ⟨h.2, h.1.1⟩⟩, glb A s, ⟨fun h => ⟨h.isGLB, h.1⟩, fun h => ⟨h.2, h.1.1⟩⟩,
    isLUB_Ioo one_pos, brezmax⟩

example := (maksimum (Set.Ioo 0 1) 0).2.1.mp (isGLB_Ioo one_pos)

/-- pomozno -/
theorem ubq (q : ℚ) : q ∈ upperBounds {x : ℚ | x ^ 2 < 2} ↔ √2 < q := by
  have sm : ∀ x : ℚ, x ^ 2 < 2 → (x : ℝ) < √2 := fun x hx => by
    have : ((x : ℝ)) ^ 2 < 2 := by exact_mod_cast hx
    exact (abs_lt.mp (Real.sqrt_sq_eq_abs (x : ℝ) ▸ Real.sqrt_lt_sqrt (sq_nonneg _) this)).2
  constructor
  · intro h
    by_contra hc
    have h1 : (q : ℝ) < √2 := lt_of_le_of_ne (not_lt.mp hc) fun e => irrational_sqrt_two ⟨q, e⟩
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (max_lt h1 (Real.sqrt_pos.mpr two_pos))
    have h0 : (0 : ℝ) < r := (le_max_right _ _).trans_lt hr1
    have h3 : (q : ℝ) < r := (le_max_left _ _).trans_lt hr1
    have h2 : (r : ℝ) ^ 2 < 2 := (Real.lt_sqrt h0.le).mp hr2
    have h4 : r ≤ q := h (show r ^ 2 < 2 by exact_mod_cast h2)
    have : (r : ℝ) ≤ q := by exact_mod_cast h4
    linarith
  · intro h x hx
    have := (sm x hx).trans h
    exact_mod_cast this.le

/-- pomozno -/
theorem supq : IsLUB ((fun x : ℚ => (x : ℝ)) '' {x : ℚ | x ^ 2 < 2}) √2 := by
  refine ⟨?_, fun t ht => ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    have h2 : (x : ℝ) ^ 2 < 2 := by exact_mod_cast (show x ^ 2 < 2 from hx)
    exact Real.le_sqrt_of_sq_le h2.le
  · by_contra hc
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (max_lt (not_le.mp hc) (Real.sqrt_pos.mpr two_pos))
    have h0 : (0 : ℝ) < r := (le_max_right _ _).trans_lt hr1
    have h2 : (r : ℝ) ^ 2 < 2 := (Real.lt_sqrt h0.le).mp hr2
    have := ht ⟨r, (show r ^ 2 < 2 by exact_mod_cast h2), rfl⟩
    exact absurd ((le_max_left _ _).trans_lt hr1) (not_lt.mpr this)

/-- pomozno -/
theorem brezq : (2 : ℚ) ∈ upperBounds {x : ℚ | x ^ 2 < 2} ∧ Irrational √2 ∧
    (∀ q ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q ∧ ∃ q' ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q' ∧ q' < q) ∧
    ¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s := by
  have k : ∀ q ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q ∧ ∃ q' ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q' ∧ q' < q :=
    fun q hq => by
      have h := (ubq q).mp hq
      obtain ⟨r, h1, h2⟩ := exists_rat_btwn h
      exact ⟨h, r, (ubq r).mpr h1, h1, by exact_mod_cast h2⟩
  refine ⟨(ubq 2).mpr ?_, irrational_sqrt_two, k, ?_⟩
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · rintro ⟨s, h1, h2⟩
    obtain ⟨_, q', hq, _, h⟩ := k s h1
    exact absurd (h2 hq) (not_le.mpr h)

/-- Aksiom o supremumu v ℝ; {x ∈ ℚ : x² < 2} v ℚ nima supremuma.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#polnost
besedilo: »**Aksiom o supremumu (polnost).** Vsaka neprazna navzgor omejena množica realnih števil ima supremum v $\mathbb{R}$. Racionalna števila te lastnosti nimajo: množica $\{x \in \mathbb{Q} : x^2 < 2\}$ je navzgor omejena (z $2$), njen supremum v $\mathbb{R}$ pa je iracionalni $\sqrt{2}$. Vsaka racionalna zgornja meja $q$ je zato večja od $\sqrt{2}$, med $\sqrt{2}$ in $q$ pa leži manjše racionalno število, ki je tudi zgornja meja; najmanjše racionalne zgornje meje torej ni.« -/
theorem polnost : (∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s) ∧
    (2 : ℚ) ∈ upperBounds {x : ℚ | x ^ 2 < 2} ∧ IsLUB ((fun x : ℚ => (x : ℝ)) '' {x : ℚ | x ^ 2 < 2}) √2 ∧ Irrational √2 ∧
    (∀ q ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q ∧ ∃ q' ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q' ∧ q' < q) ∧
    ¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s :=
  ⟨fun _ h1 h2 => ⟨_, isLUB_csSup h1 h2⟩, brezq.1, supq, brezq.2.1, brezq.2.2.1, brezq.2.2.2⟩

example := polnost.1 (Set.Ioo 0 1) ⟨1 / 2, by norm_num, by norm_num⟩ ⟨1, fun _ h => h.2.le⟩
example := polnost.2.2.2.2.1 2 brezq.1

/-- Absolutna vrednost, razdalja, trikotniška neenakost z dokazom, okolica.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#absolutna-vrednost
besedilo: »**Absolutna vrednost** je $|x| = x$ za $x \ge 0$ in $|x| = -x$ za $x < 0$; $|x|$ je razdalja števila $x$ od $0$, $|a - b|$ pa razdalja med $a$ in $b$. Velja **trikotniška neenakost** $|a + b| \le |a| + |b|$. *Dokaz:* seštejemo $-|a| \le a \le |a|$ in $-|b| \le b \le |b|$ v $-(|a| + |b|) \le a + b \le |a| + |b|$, kar je natanko $|a + b| \le |a| + |b|$. Neenačbo $|x - a| < r$ rešijo natanko števila na intervalu $(a - r, a + r)$, to je **okolica** točke $a$.« -/
theorem absolutna_vrednost (x a b r : ℝ) : (0 ≤ x → |x| = x) ∧ (x < 0 → |x| = -x) ∧ dist x 0 = |x| ∧ dist a b = |a - b| ∧
    |a + b| ≤ |a| + |b| ∧ (-|a| ≤ a ∧ a ≤ |a|) ∧ (-|b| ≤ b ∧ b ≤ |b|) ∧ (-(|a| + |b|) ≤ a + b ∧ a + b ≤ |a| + |b|) ∧
    ((-(|a| + |b|) ≤ a + b ∧ a + b ≤ |a| + |b|) ↔ |a + b| ≤ |a| + |b|) ∧ (|x - a| < r ↔ x ∈ Set.Ioo (a - r) (a + r)) := by
  refine ⟨abs_of_nonneg, abs_of_neg, by simp, Real.dist_eq a b, abs_add_le a b, ⟨neg_abs_le a, le_abs_self a⟩,
    ⟨neg_abs_le b, le_abs_self b⟩, abs_le.mp (abs_add_le a b), abs_le.symm, ?_⟩
  rw [abs_lt, Set.mem_Ioo]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := (absolutna_vrednost 1 2 3 4).1 (by norm_num)
example := (absolutna_vrednost (-1) 2 3 4).2.1 (by norm_num)

/-! ## Kompleksna števila -/

/-- i² = −1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#imaginarna-enota
besedilo: »**Imaginarna enota** $i$ je število z lastnostjo $i^2 = -1$.« -/
theorem imaginarna_enota : I ^ 2 = -1 := I_sq

/-- Algebrska oblika: vsako kompleksno število je na en sam način a + bi z realnima a in b.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#algebrska-oblika
besedilo: »$$z = a + bi, \qquad a, b \in \mathbb{R}.$$« -/
theorem algebrska_oblika (z : ℂ) : ∃! p : ℝ × ℝ, z = p.1 + p.2 * I := by
  refine ⟨(z.re, z.im), (re_add_im z).symm, ?_⟩
  rintro ⟨a, b⟩ rfl
  simp

/-- Realni in imaginarni del, enakost kompleksnih števil.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#realni-imaginarni-del
besedilo: »Število $a = \operatorname{Re} z$ je **realni del**, $b = \operatorname{Im} z$ pa **imaginarni del** (realno število, brez $i$). Dve kompleksni števili sta enaki, če imata enaka realna in enaka imaginarna dela.« -/
theorem realni_imaginarni_del (a b : ℝ) (z w : ℂ) : (a + b * I : ℂ).re = a ∧ (a + b * I : ℂ).im = b ∧
    (z = w ↔ z.re = w.re ∧ z.im = w.im) := ⟨by simp, by simp, Complex.ext_iff⟩

/-- Vsota in razlika.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#vsota-razlika
besedilo: »$(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)i$,« -/
theorem vsota_razlika (a b c d : ℝ) : (a + b * I) + (c + d * I) = ((a + c : ℝ) : ℂ) + ((b + d : ℝ) : ℂ) * I ∧
    (a + b * I) - (c + d * I) = ((a - c : ℝ) : ℂ) + ((b - d : ℝ) : ℂ) * I := by
  constructor <;> push_cast <;> ring

/-- pomozno -/
theorem prod (a b c d : ℂ) : (a + b * I) * (c + d * I) = (a * c - b * d) + (a * d + b * c) * I := by
  linear_combination b * d * I_sq

/-- Produkt.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#produkt
besedilo: »$(a + bi)(c + di) = (ac - bd) + (ad + bc)i$.« -/
theorem produkt (a b c d : ℝ) : (a + b * I) * (c + d * I) = ((a * c - b * d : ℝ) : ℂ) + ((a * d + b * c : ℝ) : ℂ) * I := by
  push_cast; exact prod a b c d

/-- Potence i s periodo 4.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#potence-i
besedilo: »Potence enote se ponavljajo s periodo $4$: $i^1 = i$, $i^2 = -1$, $i^3 = -i$, $i^4 = 1$.« -/
theorem potence_i : I ^ 1 = I ∧ I ^ 2 = -1 ∧ I ^ 3 = -I ∧ I ^ 4 = 1 ∧ ∀ n : ℕ, I ^ (n + 4) = I ^ n := by
  refine ⟨pow_one I, I_sq, I_pow_three, I_pow_four, fun n => by rw [pow_add, I_pow_four, mul_one]⟩

/-- pomozno -/
theorem zcz (z : ℂ) : z * conj z = ((z.re ^ 2 + z.im ^ 2 : ℝ) : ℂ) := by
  rw [mul_conj, normSq_apply]; push_cast; ring

/-- pomozno -/
theorem nrm (z : ℂ) : ‖z‖ = √(z.re ^ 2 + z.im ^ 2) := by
  rw [← norm_add_mul_I, re_add_im]

/-- Konjugirano število in absolutna vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#konjugirano
besedilo: »**Konjugirano število** k $z = a + bi$ je $\bar z = a - bi$. Velja $z \bar z = a^2 + b^2$, kar je realno in nenegativno. **Absolutna vrednost** (modul) je $|z| = \sqrt{a^2 + b^2} = \sqrt{z \bar z}$.« -/
theorem konjugirano (a b : ℝ) : conj (a + b * I : ℂ) = a - b * I ∧ (a + b * I : ℂ) * conj (a + b * I : ℂ) = ((a ^ 2 + b ^ 2 : ℝ) : ℂ) ∧
    0 ≤ a ^ 2 + b ^ 2 ∧ ‖(a + b * I : ℂ)‖ = √(a ^ 2 + b ^ 2) ∧
    √(a ^ 2 + b ^ 2) = √(((a + b * I : ℂ) * conj (a + b * I : ℂ)).re) := by
  have h : (a + b * I : ℂ) * conj (a + b * I : ℂ) = ((a ^ 2 + b ^ 2 : ℝ) : ℂ) := by rw [zcz]; simp
  refine ⟨by simp [sub_eq_add_neg], h, by positivity, norm_add_mul_I a b, by rw [h, ofReal_re]⟩

/-- pomozno -/
theorem recon (z : ℂ) : (z.re : ℂ) = (z + conj z) / 2 ∧ (z.im : ℂ) = (z - conj z) / (2 * I) := by
  constructor
  · rw [add_conj]; push_cast; ring
  · rw [sub_conj]; push_cast; field_simp

/-- Pravila za konjugiranje in absolutno vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#pravila-konjugiranja
besedilo: »$$\overline{z \pm w} = \bar z \pm \bar w, \qquad \overline{zw} = \bar z\,\bar w, \qquad |zw| = |z|\,|w|, \qquad \operatorname{Re} z = \frac{z + \bar z}{2}, \qquad \operatorname{Im} z = \frac{z - \bar z}{2i}.$$« -/
theorem pravila_konjugiranja (z w : ℂ) : conj (z + w) = conj z + conj w ∧ conj (z - w) = conj z - conj w ∧
    conj (z * w) = conj z * conj w ∧ ‖z * w‖ = ‖z‖ * ‖w‖ ∧ (z.re : ℂ) = (z + conj z) / 2 ∧ (z.im : ℂ) = (z - conj z) / (2 * I) :=
  ⟨map_add _ z w, map_sub _ z w, map_mul _ z w, norm_mul z w, recon z⟩

/-- Preverjanje pravila za konjugiranje produkta in absolutne vrednosti produkta.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#konjugiranje-produkta
besedilo: »Pravilo $\overline{zw} = \bar z\,\bar w$ preverimo z razpisom: za $z = a + bi$, $w = c + di$ sta obe strani enaki $(ac - bd) - (ad + bc)i$. Od tod $|zw|^2 = zw\,\overline{zw} = z\bar z\,w\bar w = |z|^2|w|^2$.« -/
theorem konjugiranje_produkta (a b c d : ℝ) (z w : ℂ) :
    (conj ((a + b * I) * (c + d * I) : ℂ) = (a * c - b * d) - (a * d + b * c) * I ∧
      conj (a + b * I : ℂ) * conj (c + d * I : ℂ) = (a * c - b * d) - (a * d + b * c) * I) ∧
    ((‖z * w‖ ^ 2 : ℝ) : ℂ) = z * w * conj (z * w) ∧ z * w * conj (z * w) = z * conj z * (w * conj w) ∧
    z * conj z * (w * conj w) = ((‖z‖ ^ 2 * ‖w‖ ^ 2 : ℝ) : ℂ) := by
  have h : conj (a + b * I : ℂ) * conj (c + d * I : ℂ) = (a * c - b * d) - (a * d + b * c) * I := by
    simp only [map_add, map_mul, conj_ofReal, conj_I]; linear_combination (b * d : ℂ) * I_sq
  have n : ∀ z : ℂ, z * conj z = ((‖z‖ ^ 2 : ℝ) : ℂ) := fun z => by rw [mul_conj, normSq_eq_norm_sq]
  refine ⟨⟨by rw [map_mul, h], h⟩, (n _).symm, by rw [map_mul]; ring, by rw [n, n, ← ofReal_mul]⟩

/-- pomozno -/
theorem delj (a b c d : ℝ) (h : (c + d * I : ℂ) ≠ 0) :
    (a + b * I : ℂ) / (c + d * I) = (a + b * I) * (c - d * I) / (c ^ 2 + d ^ 2) := by
  have k : (c + d * I : ℂ) * (c - d * I) = c ^ 2 + d ^ 2 := by linear_combination (-(d : ℂ) ^ 2) * I_sq
  have h2 : (c - d * I : ℂ) ≠ 0 := fun e => h (by
    have := congrArg conj e
    simpa using this)
  rw [← k, mul_div_mul_right _ _ h2]

/-- Deljenje z razširitvijo s konjugiranim imenovalcem.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#deljenje
besedilo: »$$\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{c^2 + d^2}.$$« -/
theorem deljenje (a b c d : ℝ) (h : (c + d * I : ℂ) ≠ 0) :
    (a + b * I : ℂ) / (c + d * I) = (a + b * I) * (c - d * I) / (c ^ 2 + d ^ 2) := delj a b c d h

example := deljenje 1 2 1 0 (by simp)

/-- Kompleksna ravnina: seštevanje po komponentah, konjugiranje = zrcaljenje čez realno os, |z| = razdalja od izhodišča.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kompleksna-ravnina
besedilo: »Seštevanje ustreza seštevanju vektorjev, konjugiranje zrcaljenju čez realno os, $|z|$ pa razdalji od izhodišča.« -/
theorem kompleksna_ravnina (z w : ℂ) : ((z + w).re, (z + w).im) = (z.re, z.im) + (w.re, w.im) ∧
    ((conj z).re, (conj z).im) = (z.re, -z.im) ∧ ‖z‖ = √((z.re - 0) ^ 2 + (z.im - 0) ^ 2) := by
  refine ⟨by simp, by simp, ?_⟩
  rw [sub_zero, sub_zero]; exact nrm z

/-- pomozno -/
theorem simetrala (z : ℂ) : ‖z - 1‖ = ‖z + 1‖ ↔ z.re = 0 := by
  rw [nrm, nrm, Real.sqrt_inj (by positivity) (by positivity)]
  simp only [sub_re, sub_im, add_re, add_im, one_re, one_im]
  constructor <;> intro h
  · linarith
  · rw [h]; ring

/-- Krožnica, odprti krog, simetrala, desna polravnina.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#mnozice-v-ravnini
besedilo: »Ker je $|z - w|$ razdalja med točkama $z$ in $w$, lahko z enačbami in neenačbami opišemo like. Enačba $|z - i| = 2$ opisuje krožnico s središčem v točki $i$ in polmerom $2$, neenačba $|z - i| < 2$ pa notranjost tega kroga. Enačba $|z - 1| = |z + 1|$ opisuje točke, ki so enako oddaljene od $1$ in $-1$, torej imaginarno os. Pogoj $\operatorname{Re} z > 0$ pomeni desno polravnino.« -/
theorem mnozice_v_ravnini (z w : ℂ) : ‖z - w‖ = √((z.re - w.re) ^ 2 + (z.im - w.im) ^ 2) ∧
    (‖z - I‖ = 2 ↔ z ∈ Metric.sphere I 2) ∧ (‖z - I‖ < 2 ↔ z ∈ Metric.ball I 2) ∧
    (‖z - 1‖ = ‖z - (-1)‖ ↔ z.re = 0) ∧ (‖z - 1‖ = ‖z + 1‖ ↔ z.re = 0) ∧
    {z : ℂ | z.re > 0} = {z : ℂ | z.re ∈ Set.Ioi 0} := by
  refine ⟨by rw [nrm]; simp, ?_, ?_, ?_, simetrala z, rfl⟩
  · rw [mem_sphere_iff_norm]
  · rw [mem_ball_iff_norm]
  · rw [sub_neg_eq_add]; exact simetrala z

/-! ## Polarni zapis -/

/-- pomozno -/
theorem polar (z : ℂ) : z = ‖z‖ * (Real.cos (arg z) + Real.sin (arg z) * I) := by
  rw [← ep, norm_mul_exp_arg_mul_I]

/-- a = r cos φ, b = r sin φ.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#argument
besedilo: »Ker je $a = r\cos\varphi$ in $b = r\sin\varphi$, je« -/
theorem argument (z : ℂ) : z.re = ‖z‖ * Real.cos (arg z) ∧ z.im = ‖z‖ * Real.sin (arg z) :=
  ⟨(norm_mul_cos_arg z).symm, (norm_mul_sin_arg z).symm⟩

/-- Polarni zapis obstaja za vsak z; za r ≥ 0 je r res absolutna vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#polarni-zapis
besedilo: »$$z = r(\cos\varphi + i\sin\varphi).$$« -/
theorem polarni_zapis : (∀ z : ℂ, z = ‖z‖ * (Real.cos (arg z) + Real.sin (arg z) * I)) ∧
    ∀ r φ : ℝ, 0 ≤ r → ‖(r * (Real.cos φ + Real.sin φ * I) : ℂ)‖ = r := by
  refine ⟨polar, fun r φ hr => ?_⟩
  rw [← ep, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hr]

example := polarni_zapis.2 2 1 (by norm_num)

/-- pomozno -/
theorem enolarg (z : ℂ) (hz : z ≠ 0) (a : ℝ) : (∃! φ : ℝ, φ ∈ Set.Ioc a (a + 2 * π) ∧ z = ‖z‖ * cexp (φ * I)) ∧
    ∃! φ : ℝ, φ ∈ Set.Ico a (a + 2 * π) ∧ z = ‖z‖ * cexp (φ * I) := by
  have hn : (‖z‖ : ℂ) ≠ 0 := by simpa using hz
  have h0 : z = ‖z‖ * cexp (arg z * I) := (norm_mul_exp_arg_mul_I z).symm
  have key : ∀ φ : ℝ, z = ‖z‖ * cexp (φ * I) ↔ ∃ k : ℤ, φ = arg z + k * (2 * π) := fun φ => by
    rw [← ekv]
    constructor
    · intro h; exact mul_left_cancel₀ hn (h.symm.trans h0)
    · intro h; rw [h]; exact h0
  constructor
  · obtain ⟨m, hm, hu⟩ := existsUnique_add_zsmul_mem_Ioc Real.two_pi_pos (arg z) a
    simp only [zsmul_eq_mul] at hm hu
    refine ⟨_, ⟨hm, (key _).mpr ⟨m, rfl⟩⟩, ?_⟩
    rintro φ ⟨h1, h2⟩
    obtain ⟨k, rfl⟩ := (key φ).mp h2
    rw [hu k h1]
  · obtain ⟨m, hm, hu⟩ := existsUnique_add_zsmul_mem_Ico Real.two_pi_pos (arg z) a
    simp only [zsmul_eq_mul] at hm hu
    refine ⟨_, ⟨hm, (key _).mpr ⟨m, rfl⟩⟩, ?_⟩
    rintro φ ⟨h1, h2⟩
    obtain ⟨k, rfl⟩ := (key φ).mp h2
    rw [hu k h1]

/-- Argument je določen do večkratnika 2π, na (−π, π] in na [0, 2π) enolično; cos φ = a/r, sin φ = b/r; tan φ = b/a ne zadošča
(1 + i in −1 − i imata enak b/a, a različna argumenta).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#glavna-vrednost
besedilo: »Argument je določen do večkratnika $2\pi$ natančno; **glavno vrednost** izberemo na intervalu $(-\pi, \pi]$ ali $[0, 2\pi)$. Izračunamo ga iz $\cos\varphi = \frac{a}{r}$, $\sin\varphi = \frac{b}{r}$. Formula $\tan\varphi = \frac{b}{a}$ sama ne zadošča: kvadrant moramo določiti iz predznakov $a$ in $b$.« -/
theorem glavna_vrednost (z : ℂ) (hz : z ≠ 0) :
    (∀ φ ψ : ℝ, z = ‖z‖ * cexp (φ * I) → (z = ‖z‖ * cexp (ψ * I) ↔ ∃ k : ℤ, ψ = φ + k * (2 * π))) ∧
    (∃! φ : ℝ, φ ∈ Set.Ioc (-π) π ∧ z = ‖z‖ * cexp (φ * I)) ∧ (∃! φ : ℝ, φ ∈ Set.Ico 0 (2 * π) ∧ z = ‖z‖ * cexp (φ * I)) ∧
    (∀ φ : ℝ, z = ‖z‖ * cexp (φ * I) ↔ Real.cos φ = z.re / ‖z‖ ∧ Real.sin φ = z.im / ‖z‖) ∧
    (1 + I : ℂ).im / (1 + I : ℂ).re = (-1 - I : ℂ).im / (-1 - I : ℂ).re ∧
    ¬ ∃ φ : ℝ, (1 + I : ℂ) = ‖(1 + I : ℂ)‖ * cexp (φ * I) ∧ (-1 - I : ℂ) = ‖(-1 - I : ℂ)‖ * cexp (φ * I) := by
  have hn : (‖z‖ : ℂ) ≠ 0 := by simpa using hz
  have hn' : ‖z‖ ≠ 0 := by simpa using hz
  refine ⟨fun φ ψ h => ?_, ?_, ?_, fun φ => ?_, by simp, ?_⟩
  · rw [← ekv]
    constructor
    · intro h'; exact mul_left_cancel₀ hn (h'.symm.trans h)
    · intro h'; rw [h']; exact h
  · have := (enolarg z hz (-π)).1
    rwa [show -π + 2 * π = π by ring] at this
  · have := (enolarg z hz 0).2
    rwa [zero_add] at this
  · rw [eq_div_iff hn', eq_div_iff hn', ep, Complex.ext_iff]
    simp only [mul_re, mul_im, add_re, add_im, ofReal_re, ofReal_im, I_re, I_im]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rintro ⟨φ, h1, h2⟩
    have e : (-1 - I : ℂ) = -(1 + I) := by ring
    rw [e, norm_neg, ← h1] at h2
    have := congrArg Complex.re h2
    norm_num at this

example := glavna_vrednost 1 one_ne_zero
example := (glavna_vrednost 1 one_ne_zero).1 0 0 (by simp)

/-- Eulerjeva formula.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#eulerjeva-formula
besedilo: »$$e^{i\varphi} = \cos\varphi + i\sin\varphi.$$« -/
theorem eulerjeva_formula (φ : ℝ) : cexp (φ * I) = Real.cos φ + Real.sin φ * I := ep φ

/-- Eksponentna oblika, e^{iπ} + 1 = 0, |e^{iφ}| = 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#eksponentna-oblika
besedilo: »Zato je polarni zapis krajše $z = r e^{i\varphi}$ (eksponentna oblika). Za $\varphi = \pi$ dobimo znamenito enakost $e^{i\pi} + 1 = 0$. Število $e^{i\varphi}$ leži na enotski krožnici« -/
theorem eksponentna_oblika : (∀ r φ : ℝ, (r * (Real.cos φ + Real.sin φ * I) : ℂ) = r * cexp (φ * I)) ∧
    cexp (I * π) + 1 = 0 ∧ ∀ φ : ℝ, ‖cexp (φ * I)‖ = 1 :=
  ⟨fun r φ => by rw [ep], by rw [mul_comm, exp_pi_mul_I]; ring, norm_exp_ofReal_mul_I⟩

/-- pomozno -/
theorem mulpol (r s φ ψ : ℝ) : (r * cexp (φ * I)) * (s * cexp (ψ * I)) = (r * s : ℂ) * cexp ((φ + ψ) * I) ∧
    (r * cexp (φ * I)) / (s * cexp (ψ * I)) = (r / s : ℂ) * cexp ((φ - ψ) * I) := by
  constructor
  · rw [add_mul, exp_add]; ring
  · rw [sub_mul, exp_sub, mul_div_mul_comm]

/-- Množenje in deljenje v polarni obliki.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#mnozenje-polarno
besedilo: »$$r_1 e^{i\varphi_1} \cdot r_2 e^{i\varphi_2} = r_1 r_2\, e^{i(\varphi_1 + \varphi_2)}, \qquad \frac{r_1 e^{i\varphi_1}}{r_2 e^{i\varphi_2}} = \frac{r_1}{r_2}\, e^{i(\varphi_1 - \varphi_2)}.$$« -/
theorem mnozenje_polarno (r₁ r₂ φ₁ φ₂ : ℝ) :
    (r₁ * cexp (φ₁ * I)) * (r₂ * cexp (φ₂ * I)) = (r₁ * r₂ : ℂ) * cexp ((φ₁ + φ₂) * I) ∧
    (r₁ * cexp (φ₁ * I)) / (r₂ * cexp (φ₂ * I)) = (r₁ / r₂ : ℂ) * cexp ((φ₁ - φ₂) * I) := mulpol r₁ r₂ φ₁ φ₂

/-- pomozno -/
theorem vrti (r φ : ℝ) : I * (r * cexp (φ * I)) = r * cexp ((φ + π / 2) * I) := by
  rw [add_mul, exp_add, e2]; ring

/-- Absolutni vrednosti se množita, argumenta seštejeta; množenje z i je vrtenje za 90°.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#vrtenje-i
besedilo: »Pri množenju se absolutni vrednosti pomnožita, argumenta pa seštejeta. Množenje z $i = e^{i\pi/2}$ je vrtenje za $90^\circ$ v pozitivni smeri.« -/
theorem vrtenje_i (r s φ ψ : ℝ) : ‖(r * cexp (φ * I)) * (s * cexp (ψ * I))‖ = ‖(r * cexp (φ * I))‖ * ‖(s * cexp (ψ * I))‖ ∧
    (r * cexp (φ * I)) * (s * cexp (ψ * I)) = (r * s : ℂ) * cexp ((φ + ψ) * I) ∧ I = cexp (π / 2 * I) ∧
    I * (r * cexp (φ * I)) = r * cexp ((φ + π / 2) * I) ∧ 90 * (π / 180) = π / 2 :=
  ⟨norm_mul _ _, (mulpol r s φ ψ).1, e2.symm, vrti r φ, by ring⟩

/-- Množenje z −i je vrtenje za −90°, dvakratno množenje z i za 180° (z ↦ −z).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#premisli-vrtenje
besedilo: »$-i = e^{-i\pi/2}$, zato je to vrtenje za $90^\circ$ v smeri urinega kazalca. Dvakratno množenje z $i$ je vrtenje za $180^\circ$: točka preide v $-z$, kar se ujema z $i^2 = -1$.« -/
theorem premisli_vrtenje (r φ : ℝ) (z : ℂ) : -I = cexp (-(π / 2) * I) ∧
    -I * (r * cexp (φ * I)) = r * cexp ((φ - π / 2) * I) ∧ I * (I * (r * cexp (φ * I))) = r * cexp ((φ + π) * I) ∧
    I * (I * z) = -z ∧ I ^ 2 = -1 := by
  have h : -I = cexp (-(π / 2) * I) := by rw [neg_mul, exp_neg, e2, inv_I]
  refine ⟨h, ?_, ?_, by linear_combination z * I_sq, I_sq⟩
  · rw [sub_eq_add_neg, add_mul, exp_add, ← h]; ring
  · rw [add_mul, exp_add, exp_pi_mul_I]; linear_combination (r * cexp (φ * I)) * I_sq

/-- pomozno -/
theorem moiv (r φ : ℝ) (n : ℕ) : (r * cexp (φ * I)) ^ n = (r : ℂ) ^ n * cexp (n * φ * I) := by
  rw [mul_pow, ← exp_nat_mul, mul_assoc]

/-- De Moivrova formula.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#de-moivre
besedilo: »$$z^n = r^n e^{in\varphi} = r^n(\cos n\varphi + i\sin n\varphi).$$« -/
theorem de_moivre (r φ : ℝ) (n : ℕ) (z : ℂ) (hz : z = r * (Real.cos φ + Real.sin φ * I)) :
    z ^ n = (r : ℂ) ^ n * cexp (n * φ * I) ∧
    (r : ℂ) ^ n * cexp (n * φ * I) = (r : ℂ) ^ n * (Real.cos (n * φ) + Real.sin (n * φ) * I) := by
  refine ⟨by rw [hz, ← ep, moiv], ?_⟩
  have := ep (n * φ)
  push_cast at this ⊢
  rw [this]

example := de_moivre 2 1 3 _ rfl

/-- Indukcijski dokaz: n = 1, korak n → n + 1; razširitev na cele n.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#de-moivre-dokaz
besedilo: »*Dokaz z indukcijo.* Za $n = 1$ formula velja. Če velja za $n$, je po pravilu za množenje (absolutni vrednosti se množita, argumenta seštejeta) $z^{n+1} = z^n \cdot z = r^n r\,(\cos(n\varphi + \varphi) + i\sin(n\varphi + \varphi))$, kar je formula za $n + 1$. Formula velja tudi za cele $n$, saj je $z^{-1} = r^{-1}e^{-i\varphi}$ za $z \neq 0$.« -/
theorem de_moivre_dokaz (r φ : ℝ) (z : ℂ) (hz : z = r * (Real.cos φ + Real.sin φ * I)) :
    z ^ 1 = (r : ℂ) ^ 1 * (Real.cos ((1 : ℕ) * φ) + Real.sin ((1 : ℕ) * φ) * I) ∧
    (∀ n : ℕ, z ^ n = (r : ℂ) ^ n * (Real.cos (n * φ) + Real.sin (n * φ) * I) → z ^ (n + 1) = z ^ n * z ∧
      z ^ n * z = (r : ℂ) ^ n * r * (Real.cos (n * φ + φ) + Real.sin (n * φ + φ) * I) ∧
      z ^ (n + 1) = (r : ℂ) ^ (n + 1) * (Real.cos ((n + 1 : ℕ) * φ) + Real.sin ((n + 1 : ℕ) * φ) * I)) ∧
    (z ≠ 0 → z⁻¹ = (r : ℂ)⁻¹ * cexp (-φ * I) ∧ ∀ n : ℤ, z ^ n = (r : ℂ) ^ n * cexp (n * φ * I)) := by
  have hz' : z = r * cexp (φ * I) := by rw [hz, ep]
  refine ⟨by simpa using hz, fun n h => ?_, fun _ => ⟨?_, fun n => ?_⟩⟩
  · have k : z ^ n * z = (r : ℂ) ^ n * r * (Real.cos (n * φ + φ) + Real.sin (n * φ + φ) * I) := by
      rw [h, hz, Real.cos_add, Real.sin_add]; push_cast
      linear_combination ((r : ℂ) ^ n * r * Complex.sin (n * φ) * Complex.sin φ) * I_sq
    refine ⟨pow_succ z n, k, ?_⟩
    rw [pow_succ, k, pow_succ, show ((n + 1 : ℕ) : ℝ) * φ = n * φ + φ by push_cast; ring]
  · rw [hz', mul_inv, ← exp_neg, neg_mul]
  · rw [hz', mul_zpow, ← exp_int_mul, mul_assoc]

example := (de_moivre_dokaz 2 1 _ rfl).2.1 1 (by simp)
example := (de_moivre_dokaz 1 0 1 (by simp)).2.2 one_ne_zero

/-! ## Koreni -/

/-- k-ti koren iz formule: r^(1/n) · e^{i(φ + 2kπ)/n}. -/
noncomputable def W (n : ℕ) (r φ : ℝ) (k : ℕ) : ℂ := ((r ^ (1 / (n : ℝ)) : ℝ) : ℂ) * cexp (((φ + 2 * k * π) / n : ℝ) * I)

/-- pomozno -/
theorem kor {r : ℝ} (hr : 0 < r) (φ : ℝ) {n : ℕ} (hn : 0 < n) (w : ℂ) :
    w ^ n = r * cexp (φ * I) ↔ ∃ k < n, w = W n r φ k := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  constructor
  · intro h
    have hρ : ‖w‖ ^ n = r := by
      have := congrArg norm h
      rwa [norm_pow, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hr.le] at this
    have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    have h2 : (‖w‖ : ℂ) ^ n * cexp (((n * arg w : ℝ) : ℂ) * I) = r * cexp (φ * I) := by
      rw [← h]; conv_rhs => rw [← norm_mul_exp_arg_mul_I w]
      rw [moiv]; push_cast; ring_nf
    rw [← ofReal_pow, hρ] at h2
    obtain ⟨m, hm⟩ := (ekv _ _).mp (mul_left_cancel₀ hr' h2)
    have hb : ((m % n).toNat : ℤ) = m % n := Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
    have hlt : (m % n).toNat < n := by have := Int.emod_lt_of_pos m (show (0 : ℤ) < n by omega); omega
    have hd : m = n * (m / n) + ((m % n).toNat : ℤ) := by rw [hb]; exact (Int.mul_ediv_add_emod m n).symm
    refine ⟨(m % n).toNat, hlt, ?_⟩
    generalize (m % n).toNat = k at *
    generalize m / n = q at *
    have hd' : (m : ℝ) = n * q + k := by exact_mod_cast hd
    have hnorm : r ^ (1 / (n : ℝ)) = ‖w‖ := by
      rw [← hρ, one_div, Real.pow_rpow_inv_natCast (norm_nonneg _) hn.ne']
    have ha : cexp (arg w * I) = cexp (((φ + 2 * k * π) / n : ℝ) * I) := by
      rw [ekv]; refine ⟨q, ?_⟩
      rw [hd'] at hm
      field_simp
      linarith
    unfold W
    rw [hnorm, ← ha, norm_mul_exp_arg_mul_I]
  · rintro ⟨k, _, rfl⟩
    unfold W
    rw [moiv, ← ofReal_pow, one_div, Real.rpow_inv_natCast_pow hr.le hn.ne']
    congr 1
    have := (ekv (n * ((φ + 2 * k * π) / n)) φ).mpr ⟨k, by push_cast; field_simp⟩
    rw [← this]; push_cast; ring_nf

/-- pomozno -/
theorem korinj {r : ℝ} (hr : 0 < r) (φ : ℝ) {n : ℕ} (hn : 0 < n) {k j : ℕ} (hk : k < n) (hj : j < n)
    (h : W n r φ k = W n r φ j) : k = j := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hr' : ((r ^ (1 / (n : ℝ)) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.rpow_pos_of_pos hr _).ne'
  obtain ⟨m, hm⟩ := (ekv _ _).mp (mul_left_cancel₀ hr' h)
  have hp := pi_pos.ne'
  have h1 : (k : ℝ) = j + m * n := by
    field_simp at hm
    have : 2 * π * ((k : ℝ) - (j + m * n)) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h Real.two_pi_pos.ne'
    · linarith
  have h2 : (k : ℤ) = j + m * n := by exact_mod_cast h1
  have : m = 0 := by
    rcases lt_trichotomy m 0 with h | h | h
    · nlinarith
    · exact h
    · nlinarith
  rw [this] at h2; omega

/-- pomozno -/
theorem stkor {r : ℝ} (hr : 0 < r) (φ : ℝ) {n : ℕ} (hn : 0 < n) : {w : ℂ | w ^ n = r * cexp (φ * I)}.ncard = n := by
  have : {w : ℂ | w ^ n = r * cexp (φ * I)} = W n r φ '' (Finset.range n : Set ℕ) := by
    ext w
    rw [Set.mem_ofPred_eq, kor hr φ hn]
    constructor
    · rintro ⟨k, h1, h2⟩; exact ⟨k, by simpa using h1, h2.symm⟩
    · rintro ⟨k, h1, h2⟩; exact ⟨k, by simpa using h1, h2.symm⟩
  rw [this, Set.InjOn.ncard_image, Set.ncard_coe_finset, Finset.card_range]
  intro k hk j hj h
  exact korinj hr φ hn (by simpa using hk) (by simpa using hj) h

/-- wⁿ = z ≠ 0 ima natanko n različnih rešitev.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koreni-stevilo
besedilo: »Naj bo $z = r e^{i\varphi} \neq 0$ in $n \in \mathbb{N}$. Potem ima enačba $w^n = z$ natanko $n$ različnih rešitev« -/
theorem koreni_stevilo (r φ : ℝ) (z : ℂ) (hz : z = r * cexp (φ * I)) (h0 : z ≠ 0) (hr : 0 ≤ r) (n : ℕ) (hn : 0 < n) :
    {w : ℂ | w ^ n = z}.ncard = n := by
  have : 0 < r := lt_of_le_of_ne hr fun e => h0 (by rw [hz, ← e]; simp)
  rw [hz]; exact stkor this φ hn

example := koreni_stevilo 1 0 1 (by simp) one_ne_zero zero_le_one 5 (by norm_num)

/-- Formula za korene: rešitve enačbe wⁿ = re^{iφ} so natanko w₀, …, w_{n−1}.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koreni-formula
besedilo: »$$w_k = \sqrt[n]{r}\, e^{i\frac{\varphi + 2k\pi}{n}}, \qquad k = 0, 1, \dots, n - 1.$$« -/
theorem koreni_formula (r φ : ℝ) (hr : 0 < r) (n : ℕ) (hn : 0 < n) (w : ℂ) : w ^ n = r * cexp (φ * I) ↔
    ∃ k < n, w = ((r ^ (1 / (n : ℝ)) : ℝ) : ℂ) * cexp (((φ + 2 * k * π) / n : ℝ) * I) := kor hr φ hn w

example := koreni_formula 1 0 one_pos 2 two_pos 1

/-- Izpeljava: ρⁿ = r in nψ = φ + 2kπ; k in k + n dasta isto število, k = 0, …, n − 1 pa različna.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koreni-izpeljava
besedilo: »*Izpeljava.* Iščemo $w = \rho e^{i\psi}$. Iz $\rho^n e^{in\psi} = re^{i\varphi}$ sledi $\rho^n = r$ (enaki absolutni vrednosti) in $n\psi = \varphi + 2k\pi$ za neki $k \in \mathbb{Z}$ (argumenta se ujemata do večkratnika $2\pi$). Torej $\rho = \sqrt[n]{r}$, $\psi = \frac{\varphi + 2k\pi}{n}$; $k$ in $k + n$ dasta isto število, za $k = 0, 1, \dots, n - 1$ pa se argumenti razlikujejo za manj kot $2\pi$, zato so ta števila različna; rešitev je torej natanko $n$.« -/
theorem koreni_izpeljava (r φ : ℝ) (hr : 0 < r) (n : ℕ) (hn : 0 < n) :
    (∀ ρ ψ : ℝ, 0 < ρ → ((ρ * cexp (ψ * I)) ^ n = r * cexp (φ * I) ↔ ρ ^ n = r ∧ ∃ k : ℤ, n * ψ = φ + 2 * k * π)) ∧
    (∀ ρ : ℝ, 0 < ρ → (ρ ^ n = r ↔ ρ = r ^ (1 / (n : ℝ)))) ∧ (∀ (ψ : ℝ) (k : ℤ), n * ψ = φ + 2 * k * π ↔ ψ = (φ + 2 * k * π) / n) ∧
    (∀ k, W n r φ (k + n) = W n r φ k) ∧
    (∀ k < n, ∀ j < n, |(φ + 2 * k * π) / n - (φ + 2 * j * π) / n| < 2 * π ∧ (W n r φ k = W n r φ j → k = j)) ∧
    {w : ℂ | w ^ n = r * cexp (φ * I)}.ncard = n := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  refine ⟨fun ρ ψ hρ => ?_, fun ρ hρ => ?_, fun ψ k => ?_, fun k => ?_, fun k hk j hj => ⟨?_, korinj hr φ hn hk hj⟩, stkor hr φ hn⟩
  · have e : cexp (n * ψ * I) = cexp (((n * ψ : ℝ) : ℂ) * I) := by push_cast; rfl
    rw [moiv, e]
    constructor
    · intro h
      have h1 : ρ ^ n = r := by
        have := congrArg norm h
        rwa [norm_mul, norm_mul, norm_exp_ofReal_mul_I, norm_exp_ofReal_mul_I, mul_one, mul_one, norm_pow, norm_real, norm_real,
          Real.norm_of_nonneg hr.le, Real.norm_of_nonneg hρ.le] at this
      rw [← ofReal_pow, h1] at h
      obtain ⟨k, hk⟩ := (ekv _ _).mp (mul_left_cancel₀ hr' h)
      exact ⟨h1, k, by linarith⟩
    · rintro ⟨h1, k, hk⟩
      rw [← ofReal_pow, h1, (ekv (n * ψ) φ).mpr ⟨k, by linarith⟩]
  · constructor
    · rintro rfl; rw [one_div, Real.pow_rpow_inv_natCast hρ.le hn.ne']
    · rintro rfl; rw [one_div, Real.rpow_inv_natCast_pow hr.le hn.ne']
  · rw [eq_div_iff hn', mul_comm]
  · unfold W
    congr 1
    rw [ekv]
    exact ⟨1, by push_cast; field_simp; ring⟩
  · have h1 : (k : ℝ) < n := by exact_mod_cast hk
    have h2 : (j : ℝ) < n := by exact_mod_cast hj
    have h3 : (0 : ℝ) ≤ k := k.cast_nonneg
    have h4 : (0 : ℝ) ≤ j := j.cast_nonneg
    have e : (φ + 2 * k * π) / n - (φ + 2 * j * π) / n = 2 * π * ((k - j) / n) := by field_simp; ring
    rw [e, abs_mul, abs_of_pos Real.two_pi_pos]
    have : |((k : ℝ) - j) / n| < 1 := by
      rw [abs_div, abs_of_pos hn0, div_lt_one hn0, abs_lt]; constructor <;> linarith
    nlinarith [Real.two_pi_pos]

example := koreni_izpeljava 1 0 one_pos 2 two_pos
example := (koreni_izpeljava 1 0 one_pos 2 two_pos).1 1 0 one_pos
example := (koreni_izpeljava 1 0 one_pos 2 two_pos).2.1 1 one_pos
example := (koreni_izpeljava 1 0 one_pos 2 two_pos).2.2.2.2.1 0 two_pos 1 one_lt_two

/-- pomozno -/
theorem krozW {r : ℝ} (hr : 0 < r) (φ : ℝ) {n : ℕ} (hn : 0 < n) (k : ℕ) : ‖W n r φ k‖ = r ^ (1 / (n : ℝ)) ∧
    W n r φ (k + 1) = W n r φ k * cexp ((2 * π / n : ℝ) * I) ∧ ‖W n r φ (k + 1) - W n r φ k‖ = ‖W n r φ 1 - W n r φ 0‖ := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have a : ∀ k, ‖W n r φ k‖ = r ^ (1 / (n : ℝ)) := fun k => by
    unfold W
    rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg (Real.rpow_nonneg hr.le _)]
  have b : ∀ k, W n r φ (k + 1) = W n r φ k * cexp ((2 * π / n : ℝ) * I) := fun k => by
    have e : (φ + 2 * (k + 1 : ℕ) * π) / n = (φ + 2 * k * π) / n + 2 * π / n := by push_cast; field_simp; ring
    unfold W
    rw [e, ofReal_add, add_mul, exp_add, ← mul_assoc]
  refine ⟨a k, b k, ?_⟩
  have c : ∀ k, ‖W n r φ (k + 1) - W n r φ k‖ = r ^ (1 / (n : ℝ)) * ‖cexp ((2 * π / n : ℝ) * I) - 1‖ := fun k => by
    rw [b k, show W n r φ k * cexp ((2 * π / n : ℝ) * I) - W n r φ k = W n r φ k * (cexp ((2 * π / n : ℝ) * I) - 1) by ring,
      norm_mul, a k]
  rw [c k, c 0]

/-- Koreni ležijo na krožnici s polmerom r^(1/n); sosednja se razlikujeta za vrtenje za 2π/n (enaki središčni koti in enake stranice:
pravilni n-kotnik); koreni enote so e^{2kπi/n}.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#pravilni-n-kotnik
besedilo: »Vsi koreni ležijo na krožnici s polmerom $\sqrt[n]{r}$ in tvorijo oglišča pravilnega $n$-kotnika. Posebej imajo **$n$-ti koreni enote** ($w^n = 1$) argumente $\frac{2k\pi}{n}$.« -/
theorem pravilni_n_kotnik (r φ : ℝ) (hr : 0 < r) (n : ℕ) (hn : 0 < n) : (∀ k, ‖W n r φ k‖ = r ^ (1 / (n : ℝ)) ∧
      W n r φ (k + 1) = W n r φ k * cexp ((2 * π / n : ℝ) * I) ∧ ‖W n r φ (k + 1) - W n r φ k‖ = ‖W n r φ 1 - W n r φ 0‖) ∧
    ∀ w : ℂ, w ^ n = 1 ↔ ∃ k < n, w = cexp ((2 * k * π / n : ℝ) * I) := by
  refine ⟨krozW hr φ hn, fun w => ?_⟩
  have := kor one_pos 0 hn w
  simpa [W] using this

example := pravilni_n_kotnik 1 0 one_pos 2 two_pos

/-- pomozno -/
theorem cetrti (w : ℂ) (h : w ^ 4 = -1) : w.re ≠ 0 ∧ w.im ≠ 0 ∧ ‖w‖ = 1 := by
  refine ⟨fun e => ?_, fun e => ?_, ?_⟩
  · have hw : w = w.im * I := by conv_lhs => rw [← re_add_im w, e]; simp
    rw [hw, mul_pow, I_pow_four, mul_one] at h
    have h2 : w.im ^ 4 = -1 := by exact_mod_cast h
    nlinarith [sq_nonneg (w.im ^ 2)]
  · have hw : w = w.re := by conv_lhs => rw [← re_add_im w, e]; simp
    rw [hw] at h
    have h2 : w.re ^ 4 = -1 := by exact_mod_cast h
    nlinarith [sq_nonneg (w.re ^ 2)]
  · have := congrArg norm h
    rw [norm_pow, norm_neg, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg w) (by norm_num)).mp this

/-- w⁴ = −1: argumenti π/4 + kπ/2, absolutna vrednost 1, nobena rešitev ni na oseh.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#premisli-cetrti-koren
besedilo: »Realne nima, ker je četrta potenca realnega števila nenegativna. Iz $-1 = e^{i\pi}$ dobimo argumente $\frac{\pi}{4} + \frac{k\pi}{2}$, torej $45^\circ$, $135^\circ$, $225^\circ$ in $315^\circ$: oglišča kvadrata na enotski krožnici, nobeno na oseh.« -/
theorem premisli_cetrti_koren : (∀ x : ℝ, 0 ≤ x ^ 4) ∧ (¬ ∃ x : ℝ, x ^ 4 = -1) ∧ -1 = cexp (π * I) ∧
    (∀ w : ℂ, w ^ 4 = -1 ↔ ∃ k < 4, w = cexp ((π / 4 + (k : ℕ) * π / 2 : ℝ) * I)) ∧
    (45 * (π / 180) = π / 4 + 0 * π / 2 ∧ 135 * (π / 180) = π / 4 + 1 * π / 2 ∧ 225 * (π / 180) = π / 4 + 2 * π / 2 ∧
      315 * (π / 180) = π / 4 + 3 * π / 2) ∧ ∀ w : ℂ, w ^ 4 = -1 → w.re ≠ 0 ∧ w.im ≠ 0 ∧ ‖w‖ = 1 := by
  refine ⟨fun x => by positivity, fun ⟨x, h⟩ => by nlinarith [sq_nonneg (x ^ 2)], exp_pi_mul_I.symm, fun w => ?_,
    ⟨by ring, by ring, by ring, by ring⟩, cetrti⟩
  have := kor one_pos π (show 0 < 4 by norm_num) w
  rw [ofReal_one, one_mul, exp_pi_mul_I] at this
  rw [this]
  refine exists_congr fun k => and_congr_right fun _ => ?_
  unfold W
  rw [Real.one_rpow, ofReal_one, one_mul]
  rw [show (π + 2 * k * π) / (4 : ℕ) = π / 4 + k * π / 2 by push_cast; ring]

example := premisli_cetrti_koren.2.2.2.2.2 (cexp ((π / 4 + (0 : ℕ) * π / 2 : ℝ) * I))
  ((premisli_cetrti_koren.2.2.2.1 _).mpr ⟨0, by norm_num, rfl⟩)

/-! ## Osnovni izrek algebre -/

/-- Osnovni izrek algebre in razcep na linearne faktorje (`p.roots` so ničle, štete z večkratnostjo; je jih n).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#osnovni-izrek-algebre
besedilo: »**Izrek.** Vsak polinom $p(z) = a_nz^n + \dots + a_1z + a_0$ stopnje $n \ge 1$ s kompleksnimi koeficienti ima v $\mathbb{C}$ vsaj eno ničlo. Posledica: $p(z) = a_n(z - z_1)(z - z_2)\cdots(z - z_n)$, kjer so $z_1, \dots, z_n$ ničle, šteto z večkratnostjo« -/
theorem osnovni_izrek_algebre (p : Polynomial ℂ) (hp : 1 ≤ p.natDegree) : (∃ z, p.eval z = 0) ∧ p.roots.card = p.natDegree ∧
    ∀ z, p.eval z = p.leadingCoeff * (p.roots.map fun a => z - a).prod := by
  have hs : p.Splits := IsAlgClosed.splits p
  exact ⟨Complex.exists_root (Polynomial.natDegree_pos_iff_degree_pos.mp hp), hs.natDegree_eq_card_roots.symm,
    fun z => hs.eval_eq_prod_roots z⟩

example := osnovni_izrek_algebre Polynomial.X (by simp)

/-- pomozno -/
theorem konjnic (p : Polynomial ℝ) (z : ℂ) : (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * conj z ^ k =
      conj (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * z ^ k)) ∧
    ∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * z ^ k = Polynomial.aeval z p := by
  refine ⟨by simp, ?_⟩
  rw [Polynomial.aeval_eq_sum_range]
  simp

/-- pomozno -/
theorem kvad (a b c : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c < 0) (z : ℂ) : a * z ^ 2 + b * z + c = 0 ↔
    z = (-b + I * √(-(b ^ 2 - 4 * a * c))) / (2 * a) ∨ z = (-b - I * √(-(b ^ 2 - 4 * a * c))) / (2 * a) := by
  have ha' : (a : ℂ) ≠ 0 := by exact_mod_cast ha
  have hs : ((√(-(b ^ 2 - 4 * a * c)) : ℝ) : ℂ) ^ 2 = -(b ^ 2 - 4 * a * c) := by
    rw [← ofReal_pow, Real.sq_sqrt (by linarith)]; push_cast; ring
  generalize ((√(-(b ^ 2 - 4 * a * c)) : ℝ) : ℂ) = s at *
  rw [eq_div_iff (by simpa using ha'), eq_div_iff (by simpa using ha')]
  constructor
  · intro h
    have : (z * (2 * a) - (-b + I * s)) * (z * (2 * a) - (-b - I * s)) = 0 := by
      linear_combination 4 * a * h - s ^ 2 * I_sq + hs
    rcases mul_eq_zero.mp this with h | h
    · left; linear_combination h
    · right; linear_combination h
  · intro h
    have : 4 * (a : ℂ) * (a * z ^ 2 + b * z + c) = 0 := by
      rcases h with h | h
      · linear_combination (z * (2 * a) + b + I * s) * h + s ^ 2 * I_sq - hs
      · linear_combination (z * (2 * a) + b - I * s) * h + s ^ 2 * I_sq - hs
    simpa [ha'] using this

/-- pomozno -/
theorem enk (z : ℂ) : z ^ 2 + 2 * z + 5 = 0 ↔ z = -1 + 2 * I ∨ z = -1 - 2 * I := by
  have : z ^ 2 + 2 * z + 5 = (z - (-1 + 2 * I)) * (z - (-1 - 2 * I)) := by linear_combination 4 * I_sq
  rw [this, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- pomozno -/
theorem par (z w : ℂ) : (z - w) * (z - conj w) = z ^ 2 - 2 * w.re * z + (‖w‖ ^ 2 : ℝ) := by
  have h1 := add_conj w
  have h2 : w * conj w = ((‖w‖ ^ 2 : ℝ) : ℂ) := by rw [mul_conj, normSq_eq_norm_sq]
  push_cast at h1 ⊢
  push_cast at h2
  linear_combination (-z) * h1 + h2

/-- Ničle realnega polinoma so v konjugiranih parih; realni kvadratni faktor; kvadratna enačba z D < 0.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#konjugirani-pari
besedilo: »**Trditev.** Če ima $p$ realne koeficiente in je $p(z_0) = 0$, je tudi $p(\bar z_0) = 0$. *Dokaz:* ker je konjugiranje usklajeno z vsoto in produktom in je $\bar a_k = a_k$, je $p(\bar z_0) = \sum a_k\bar z_0^{\,k} = \overline{\sum a_kz_0^k} = \overline{p(z_0)} = \bar 0 = 0$. Nerealne ničle realnega polinoma torej nastopajo v konjugiranih parih, par pa da realni kvadratni faktor $(z - z_0)(z - \bar z_0) = z^2 - 2\operatorname{Re} z_0\, z + |z_0|^2$. Kvadratna enačba z negativno diskriminanto ima rešitvi $z = \frac{-b \pm i\sqrt{-D}}{2a}$; na primer $z^2 + 2z + 5 = 0$ ima $D = -16$ in rešitvi $z = -1 \pm 2i$.« -/
theorem konjugirani_pari (p : Polynomial ℝ) (z₀ : ℂ) (h : Polynomial.aeval z₀ p = 0) :
    (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * conj z₀ ^ k = Polynomial.aeval (conj z₀) p ∧
      ∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * conj z₀ ^ k =
        conj (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * z₀ ^ k) ∧
      Polynomial.aeval (conj z₀) p = conj (Polynomial.aeval z₀ p)) ∧ Polynomial.aeval (conj z₀) p = 0 ∧
    (∀ z : ℂ, (z - z₀) * (z - conj z₀) = z ^ 2 - 2 * z₀.re * z + (‖z₀‖ ^ 2 : ℝ)) ∧
    (∀ a b c : ℝ, a ≠ 0 → b ^ 2 - 4 * a * c < 0 → ∀ z : ℂ, a * z ^ 2 + b * z + c = 0 ↔
      z = (-b + I * √(-(b ^ 2 - 4 * a * c))) / (2 * a) ∨ z = (-b - I * √(-(b ^ 2 - 4 * a * c))) / (2 * a)) ∧
    (2 : ℝ) ^ 2 - 4 * 1 * 5 = -16 ∧ ∀ z : ℂ, z ^ 2 + 2 * z + 5 = 0 ↔ z = -1 + 2 * I ∨ z = -1 - 2 * I := by
  have k := Polynomial.aeval_conj p z₀
  refine ⟨⟨(konjnic p (conj z₀)).2, (konjnic p z₀).1, k⟩, by rw [k, h, map_zero], fun z => par z z₀, kvad, by norm_num, enk⟩

example := konjugirani_pari Polynomial.X 0 (by simp)
example := (konjugirani_pari Polynomial.X 0 (by simp)).2.2.2.1 1 0 1 one_ne_zero (by norm_num)

/-! ## Primer 1 -/

/-- Uporabljene formule.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-formule
besedilo: »$(a + bi)(c + di) = (ac - bd) + (ad + bc)i$; $\dfrac{z}{w} = \dfrac{z \bar w}{|w|^2}$; $|a + bi| = \sqrt{a^2 + b^2}$.« -/
theorem primer1_formule (a b c d : ℝ) (z w : ℂ) (hw : w ≠ 0) :
    (a + b * I : ℂ) * (c + d * I) = (a * c - b * d) + (a * d + b * c) * I ∧ z / w = z * conj w / (‖w‖ ^ 2 : ℝ) ∧
    ‖(a + b * I : ℂ)‖ = √(a ^ 2 + b ^ 2) := by
  refine ⟨prod _ _ _ _, ?_, norm_add_mul_I a b⟩
  have : ((‖w‖ ^ 2 : ℝ) : ℂ) = w * conj w := by rw [mul_conj, normSq_eq_norm_sq]
  rw [this, mul_div_mul_right _ _ (by simpa using hw)]

example := primer1_formule 1 2 3 4 1 1 one_ne_zero

/-- Vsota.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-vsota
besedilo: »Vsota: $z + w = (3 + 1) + (4 - 2)i = 4 + 2i$.« -/
theorem primer1_vsota : (3 + 4 * I) + (1 - 2 * I) = (3 + 1) + (4 - 2) * I ∧ (3 + 1) + (4 - 2) * I = 4 + 2 * I := by
  constructor <;> ring

/-- pomozno -/
theorem p1p : (3 + 4 * I) * (1 - 2 * I) = 11 - 2 * I := by linear_combination (-8) * I_sq

/-- Produkt.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-produkt
besedilo: »Produkt: $zw = 3 - 6i + 4i - 8i^2 = 3 - 2i + 8 = 11 - 2i$.« -/
theorem primer1_produkt : (3 + 4 * I) * (1 - 2 * I) = 3 - 6 * I + 4 * I - 8 * I ^ 2 ∧
    3 - 6 * I + 4 * I - 8 * I ^ 2 = 3 - 2 * I + 8 ∧ 3 - 2 * I + 8 = 11 - 2 * I :=
  ⟨by ring, by linear_combination (-8) * I_sq, by ring⟩

/-- pomozno -/
theorem p1n : (1 - 2 * I : ℂ) ≠ 0 := fun h => by
  have := congrArg Complex.re h
  simp at this

/-- pomozno -/
theorem p1k : (3 + 4 * I) / (1 - 2 * I) = -1 + 2 * I := by
  rw [div_eq_iff p1n]; linear_combination 4 * I_sq

/-- Kvocient.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-kvocient
besedilo: »Kvocient: $\bar w = 1 + 2i$, $|w|^2 = 1 + 4 = 5$. Števec: $(3 + 4i)(1 + 2i) = 3 + 6i + 4i + 8i^2 = -5 + 10i$. Torej $\frac{z}{w} = \frac{-5 + 10i}{5} = -1 + 2i$.« -/
theorem primer1_kvocient : conj (1 - 2 * I) = 1 + 2 * I ∧ ‖(1 - 2 * I : ℂ)‖ ^ 2 = 1 + 4 ∧ (1 : ℝ) + 4 = 5 ∧
    (3 + 4 * I) * (1 + 2 * I) = 3 + 6 * I + 4 * I + 8 * I ^ 2 ∧ 3 + 6 * I + 4 * I + 8 * I ^ 2 = -5 + 10 * I ∧
    (3 + 4 * I) / (1 - 2 * I) = (-5 + 10 * I) / 5 ∧ (-5 + 10 * I) / 5 = -1 + 2 * I := by
  refine ⟨?_, ?_, by norm_num, by ring, by linear_combination 8 * I_sq, ?_, by ring⟩
  · rw [Complex.ext_iff]; constructor <;> simp
  · rw [← normSq_eq_norm_sq, normSq_apply]; norm_num
  · rw [p1k]; ring

/-- Preizkus kvocienta.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-preizkus
besedilo: »Preizkus kvocienta: $(-1 + 2i)(1 - 2i) = -1 + 2i + 2i - 4i^2 = 3 + 4i = z$.« -/
theorem primer1_preizkus : (-1 + 2 * I) * (1 - 2 * I) = -1 + 2 * I + 2 * I - 4 * I ^ 2 ∧
    -1 + 2 * I + 2 * I - 4 * I ^ 2 = 3 + 4 * I := ⟨by ring, by linear_combination (-4) * I_sq⟩

/-- pomozno -/
theorem n34 : ‖(3 + 4 * I : ℂ)‖ = 5 := nz _ 3 4 5 (by push_cast; ring) (by norm_num) (by norm_num)

/-- Absolutna vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-absolutna
besedilo: »Absolutna vrednost: $|z| = \sqrt{9 + 16} = 5$.« -/
theorem primer1_absolutna : ‖(3 + 4 * I : ℂ)‖ = √(9 + 16) ∧ √(9 + 16) = 5 := by
  have : √(9 + 16) = 5 := by rw [show (9 : ℝ) + 16 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨by rw [this, n34], this⟩

/-- Odgovor primera 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer1-odgovor
besedilo: »Odgovor: $z + w = 4 + 2i$, $zw = 11 - 2i$, $\frac{z}{w} = -1 + 2i$, $|z| = 5$.« -/
theorem primer1_odgovor : (3 + 4 * I) + (1 - 2 * I) = 4 + 2 * I ∧ (3 + 4 * I) * (1 - 2 * I) = 11 - 2 * I ∧
    (3 + 4 * I) / (1 - 2 * I) = -1 + 2 * I ∧ ‖(3 + 4 * I : ℂ)‖ = 5 := ⟨by ring, p1p, p1k, n34⟩

/-! ## Primer 2 -/

/-- pomozno -/
theorem pf (z : ℂ) (hz : z ≠ 0) (φ : ℝ) : z = ‖z‖ * cexp (φ * I) ↔ Real.cos φ = z.re / ‖z‖ ∧ Real.sin φ = z.im / ‖z‖ :=
  (glavna_vrednost z hz).2.2.2.1 φ

/-- Formule za r in φ ter de Moivrova formula.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-formule
besedilo: »$r = \sqrt{a^2 + b^2}$, $\cos\varphi = \dfrac{a}{r}$, $\sin\varphi = \dfrac{b}{r}$; de Moivre: $z^n = r^n e^{in\varphi}$.« -/
theorem primer2_formule (z : ℂ) (hz : z ≠ 0) (φ : ℝ) : ‖z‖ = √(z.re ^ 2 + z.im ^ 2) ∧
    (z = ‖z‖ * cexp (φ * I) ↔ Real.cos φ = z.re / ‖z‖ ∧ Real.sin φ = z.im / ‖z‖) ∧
    ∀ (r : ℝ) (n : ℕ), z = r * cexp (φ * I) → z ^ n = (r : ℂ) ^ n * cexp (n * φ * I) :=
  ⟨nrm z, pf z hz φ, fun r n h => by rw [h, moiv]⟩

example := (primer2_formule 1 one_ne_zero 0).2.2 1 3 (by simp)

/-- pomozno -/
theorem z0e : (1 + I * √3 : ℂ) = 2 * cexp (π / 3 * I) := by rw [e3]; ring

/-- pomozno -/
theorem n13 : ‖(1 + I * √3 : ℂ)‖ = 2 :=
  nz _ 1 √3 2 (by push_cast; ring) (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- pomozno -/
theorem k3 : (1 + I * √3 : ℂ) ^ 3 = -8 ∧ (1 - I * √3 : ℂ) ^ 3 = -8 := by
  have h := s3
  generalize ((√3 : ℝ) : ℂ) = s at *
  constructor
  · linear_combination (3 * s ^ 2 + I * s ^ 3) * I_sq - (3 + I * s) * h
  · linear_combination (3 * s ^ 2 - I * s ^ 3) * I_sq - (3 - I * s) * h

/-- pomozno -/
theorem k6 : (1 + I * √3 : ℂ) ^ 6 = 64 ∧ (1 - I * √3 : ℂ) ^ 6 = 64 := by
  constructor
  · rw [show (6 : ℕ) = 3 * 2 by norm_num, pow_mul, k3.1]; norm_num
  · rw [show (6 : ℕ) = 3 * 2 by norm_num, pow_mul, k3.2]; norm_num

/-- Absolutna vrednost r = 2.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-r
besedilo: »$r = \sqrt{1 + 3} = 2$.« -/
theorem primer2_r : ‖(1 + I * √3 : ℂ)‖ = √(1 + 3) ∧ √(1 + 3) = 2 := by
  have : √(1 + 3) = 2 := by rw [show (1 : ℝ) + 3 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨by rw [this, n13], this⟩

/-- Argument π/3.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-argument
besedilo: »$\cos\varphi = \frac{1}{2}$, $\sin\varphi = \frac{\sqrt{3}}{2}$; obe vrednosti sta pozitivni, zato je $\varphi$ v prvem kvadrantu: $\varphi = \frac{\pi}{3}$.« -/
theorem primer2_argument : (1 + I * √3 : ℂ).re / 2 = 1 / 2 ∧ (1 + I * √3 : ℂ).im / 2 = √3 / 2 ∧
    Real.cos (π / 3) = 1 / 2 ∧ Real.sin (π / 3) = √3 / 2 ∧ (0 : ℝ) < 1 / 2 ∧ 0 < √3 / 2 ∧ arg (1 + I * √3) = π / 3 := by
  refine ⟨by simp, by simp, Real.cos_pi_div_three, Real.sin_pi_div_three, by norm_num, by positivity, ?_⟩
  exact ag _ 2 (π / 3) two_pos ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ (by rw [z0e]; push_cast; ring)

/-- Polarna oblika.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-polarna
besedilo: »Polarna oblika: $z = 2\left(\cos\frac{\pi}{3} + i\sin\frac{\pi}{3}\right) = 2e^{i\pi/3}$.« -/
theorem primer2_polarna : (1 + I * √3 : ℂ) = 2 * (Real.cos (π / 3) + I * Real.sin (π / 3)) ∧
    (1 + I * √3 : ℂ) = 2 * cexp (I * π / 3) := by
  constructor
  · rw [Real.cos_pi_div_three, Real.sin_pi_div_three]; push_cast; ring
  · rw [z0e]; ring_nf

/-- pomozno -/
theorem p6 : (1 + I * √3 : ℂ) ^ 6 = 2 ^ 6 * cexp (I * 6 * π / 3) := by
  rw [z0e, mul_pow, ← exp_nat_mul]; push_cast; ring_nf

/-- Potenca.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-potenca
besedilo: »Potenca: $z^6 = 2^6 e^{i \cdot 6 \cdot \pi/3} = 64\, e^{2\pi i}$.« -/
theorem primer2_potenca : (1 + I * √3 : ℂ) ^ 6 = 2 ^ 6 * cexp (I * 6 * π / 3) ∧
    2 ^ 6 * cexp (I * 6 * π / 3) = 64 * cexp (2 * π * I) := by
  refine ⟨p6, ?_⟩
  rw [show I * 6 * π / 3 = 2 * π * I by ring]; norm_num

/-- e^{2πi} = 1, z⁶ = 64.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-vrednost
besedilo: »Ker je $e^{2\pi i} = \cos 2\pi + i\sin 2\pi = 1$, je $z^6 = 64$.« -/
theorem primer2_vrednost : cexp (2 * π * I) = Real.cos (2 * π) + I * Real.sin (2 * π) ∧
    (Real.cos (2 * π) + I * Real.sin (2 * π) : ℂ) = 1 ∧ (1 + I * √3 : ℂ) ^ 6 = 64 := by
  have h : (Real.cos (2 * π) + I * Real.sin (2 * π) : ℂ) = 1 := by rw [Real.cos_two_pi, Real.sin_two_pi]; simp
  exact ⟨by rw [h, e2pi], h, k6.1⟩

/-- Odgovor primera 2.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer2-odgovor
besedilo: »Odgovor: $z = 2e^{i\pi/3}$ in $z^6 = 64$.« -/
theorem primer2_odgovor : (1 + I * √3 : ℂ) = 2 * cexp (I * π / 3) ∧ (1 + I * √3 : ℂ) ^ 6 = 64 := ⟨primer2_polarna.2, k6.1⟩

/-! ## Primer 3 -/

/-- pomozno -/
theorem s3r : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

/-- pomozno -/
theorem s3m : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨(Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Formule: koreni, realni kvadratni faktor, ploščina enakostraničnega trikotnika (osnovnica l, višina v z v² + (l/2)² = l²).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-formule
besedilo: »$w_k = \sqrt[n]{r}\, e^{i\frac{\varphi + 2k\pi}{n}}$, $k = 0, 1, \dots, n - 1$, kjer je $z = r e^{i\varphi}$; $(z - z_0)(z - \bar z_0) = z^2 - 2\operatorname{Re} z_0\, z + |z_0|^2$; ploščina enakostraničnega trikotnika s stranico $l$ je $S = \frac{\sqrt{3}}{4}l^2$.« -/
theorem primer3_formule : (∀ (r φ : ℝ), 0 < r → ∀ n : ℕ, 0 < n → ∀ w : ℂ, w ^ n = r * cexp (φ * I) ↔
      ∃ k < n, w = ((r ^ (1 / (n : ℝ)) : ℝ) : ℂ) * cexp (((φ + 2 * k * π) / n : ℝ) * I)) ∧
    (∀ z z₀ : ℂ, (z - z₀) * (z - conj z₀) = z ^ 2 - 2 * z₀.re * z + (‖z₀‖ ^ 2 : ℝ)) ∧
    ∀ l v : ℝ, 0 < l → 0 < v → v ^ 2 + (l / 2) ^ 2 = l ^ 2 → l * v / 2 = √3 / 4 * l ^ 2 := by
  refine ⟨fun r φ hr n hn w => kor hr φ hn w, par, fun l v hl hv h => ?_⟩
  have : v = √3 / 2 * l := by
    refine (pow_left_inj₀ hv.le (by positivity) two_ne_zero).mp ?_
    rw [mul_pow, div_pow, s3r]; linarith
  rw [this]; ring

example := primer3_formule.1 1 0 one_pos 2 two_pos 1
example := primer3_formule.2.2 2 √3 two_pos (by positivity) (by rw [s3r]; norm_num)

/-- −8 = 8e^{iπ}.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-desna-stran
besedilo: »Desna stran v polarni obliki: $-8$ leži na negativni realni osi, zato $r = 8$, $\varphi = \pi$, torej $-8 = 8e^{i\pi}$.« -/
theorem primer3_desna_stran : ‖(-8 : ℂ)‖ = 8 ∧ arg (-8) = π ∧ (-8 : ℂ) = 8 * cexp (I * π) := by
  have h : (-8 : ℂ) = 8 * cexp (π * I) := by rw [exp_pi_mul_I]; ring
  refine ⟨by simp, ag _ 8 π (by norm_num) ⟨by linarith [pi_pos], le_rfl⟩ (by push_cast; exact h), by rw [mul_comm I]; exact h⟩

/-- Kubični koren iz 8.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-koren
besedilo: »Absolutna vrednost rešitev: $\sqrt[3]{8} = 2$.« -/
theorem primer3_koren : (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧ ∀ z : ℂ, z ^ 3 = -8 → ‖z‖ = 2 := by
  constructor
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · intro z h
    have := congrArg norm h
    rw [norm_pow, norm_neg, show ‖(8 : ℂ)‖ = 2 ^ 3 by norm_num] at this
    exact (pow_left_inj₀ (norm_nonneg z) (by norm_num) (by norm_num)).mp this

example := primer3_koren.2 (-2) (by norm_num)

/-- z₀.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-z0
besedilo: »$k = 0$: $z_0 = 2e^{i\pi/3} = 2\left(\frac{1}{2} + i\frac{\sqrt{3}}{2}\right) = 1 + i\sqrt{3}$.« -/
theorem primer3_z0 : 2 * cexp (I * π / 3) = 2 * (1 / 2 + I * (√3 / 2)) ∧ 2 * (1 / 2 + I * (√3 / 2)) = (1 + I * √3 : ℂ) := by
  have h : 2 * (1 / 2 + I * (√3 / 2)) = (1 + I * √3 : ℂ) := by ring
  exact ⟨by rw [h, ← primer2_polarna.2], h⟩

/-- z₁ = −2 (kot za k = 1: (π + 2π)/3 = π).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-z1
besedilo: »$k = 1$: $z_1 = 2e^{i\pi} = -2$.« -/
theorem primer3_z1 : (π + 2 * 1 * π) / 3 = π ∧ 2 * cexp (I * π) = -2 := by
  refine ⟨by ring, by rw [mul_comm I, exp_pi_mul_I]; ring⟩

/-- pomozno -/
theorem z2e : 2 * cexp (I * 5 * π / 3) = (1 - I * √3 : ℂ) := by
  have h := ex (-(π / 3)) (1 / 2) (-(√3 / 2)) (-(π / 3) * I) (by push_cast; ring) (by rw [Real.cos_neg, Real.cos_pi_div_three])
    (by rw [Real.sin_neg, Real.sin_pi_div_three])
  rw [show I * 5 * π / 3 = 2 * π * I + -(π / 3) * I by ring, exp_add, e2pi, h]; push_cast; ring

/-- z₂ (kot za k = 2: (π + 4π)/3 = 5π/3).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-z2
besedilo: »$k = 2$: $z_2 = 2e^{i5\pi/3} = 2\left(\frac{1}{2} - i\frac{\sqrt{3}}{2}\right) = 1 - i\sqrt{3}$.« -/
theorem primer3_z2 : (π + 2 * 2 * π) / 3 = 5 * π / 3 ∧ 2 * cexp (I * 5 * π / 3) = 2 * (1 / 2 - I * (√3 / 2)) ∧
    2 * (1 / 2 - I * (√3 / 2)) = (1 - I * √3 : ℂ) := by
  have h : 2 * (1 / 2 - I * (√3 / 2)) = (1 - I * √3 : ℂ) := by ring
  exact ⟨by ring, by rw [h, z2e], h⟩

/-- Preizkus rešitev.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-preizkus
besedilo: »Preizkus: $(-2)^3 = -8$; iz Primera 2 je $(1 + i\sqrt{3})^3 = 2^3 e^{i\pi} = -8$.« -/
theorem primer3_preizkus : (-2 : ℂ) ^ 3 = -8 ∧ (1 + I * √3 : ℂ) ^ 3 = 2 ^ 3 * cexp (I * π) ∧ 2 ^ 3 * cexp (I * π) = -8 := by
  have h : 2 ^ 3 * cexp (I * π) = -8 := by rw [mul_comm I, exp_pi_mul_I]; norm_num
  exact ⟨by norm_num, by rw [h, k3.1], h⟩

/-- pomozno -/
theorem raz (z : ℂ) : z ^ 3 + 8 = (z + 2) * (z - 1 - I * √3) * (z - 1 + I * √3) := by
  have h := s3
  generalize ((√3 : ℝ) : ℂ) = s at *
  linear_combination (z + 2) * s ^ 2 * I_sq - (z + 2) * h

/-- pomozno -/
theorem res3 (z : ℂ) : z ^ 3 = -8 ↔ z = 1 + I * √3 ∨ z = -2 ∨ z = 1 - I * √3 := by
  have : z ^ 3 = -8 ↔ z ^ 3 + 8 = 0 := by
    constructor <;> intro h <;> linear_combination h
  rw [this, raz, mul_eq_zero, mul_eq_zero]
  constructor
  · rintro ((h | h) | h)
    · right; left; linear_combination h
    · left; linear_combination h
    · right; right; linear_combination h
  · rintro (h | h | h)
    · left; right; linear_combination h
    · left; left; linear_combination h
    · right; linear_combination h

/-- pomozno -/
theorem konj02 : conj (1 + I * √3 : ℂ) = 1 - I * √3 := by rw [Complex.ext_iff]; constructor <;> simp

/-- pomozno -/
theorem raz02 : ‖(1 + I * √3 : ℂ) - (1 - I * √3)‖ = 2 * √3 := by
  rw [show (1 + I * √3 : ℂ) - (1 - I * √3) = 2 * I * √3 by ring]; simp [abs_of_pos]

/-- Rešitve so oglišča enakostraničnega trikotnika na krožnici s polmerom 2; z₀ in z₂ sta konjugirani.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-trikotnik
besedilo: »Na sliki so rešitve oglišča enakostraničnega trikotnika, včrtanega v krožnico s polmerom $2$; $z_0$ in $z_2$ sta konjugirani par, kot mora biti pri realni enačbi.« -/
theorem primer3_trikotnik : ‖(1 + I * √3 : ℂ)‖ = 2 ∧ ‖(-2 : ℂ)‖ = 2 ∧ ‖(1 - I * √3 : ℂ)‖ = 2 ∧
    ‖(1 + I * √3 : ℂ) - (1 - I * √3)‖ = 2 * √3 ∧ ‖(1 + I * √3 : ℂ) - (-2)‖ = 2 * √3 ∧ ‖(1 - I * √3 : ℂ) - (-2)‖ = 2 * √3 ∧
    conj (1 + I * √3 : ℂ) = 1 - I * √3 := by
  have h : ‖(1 - I * √3 : ℂ)‖ = 2 := by rw [← konj02, norm_conj, n13]
  refine ⟨n13, by simp, h, raz02, ?_, ?_, konj02⟩
  · exact nz _ 3 √3 _ (by push_cast; ring) (by positivity) (by rw [mul_pow, s3r]; norm_num)
  · exact nz _ 3 (-√3) _ (by push_cast; ring) (by positivity) (by rw [mul_pow, neg_sq, s3r]; norm_num)

/-- Razcep nad ℂ.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-razcep-c
besedilo: »Razcep nad $\mathbb{C}$ (osnovni izrek algebre, vodilni koeficient $1$): $z^3 + 8 = (z + 2)(z - 1 - i\sqrt{3})(z - 1 + i\sqrt{3})$.« -/
theorem primer3_razcep_c (z : ℂ) : z ^ 3 + 8 = (z + 2) * (z - 1 - I * √3) * (z - 1 + I * √3) := raz z

/-- Razcep nad ℝ; kvadratni faktor nima realne ničle.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-razcep-r
besedilo: »Nad $\mathbb{R}$ združimo konjugirani par: $\operatorname{Re} z_0 = 1$, $|z_0|^2 = 4$, zato $(z - z_0)(z - \bar z_0) = z^2 - 2z + 4$ in $z^3 + 8 = (z + 2)(z^2 - 2z + 4)$. Kvadratni faktor ima diskriminanto $4 - 16 = -12 < 0$, zato je nad $\mathbb{R}$ nerazcepen. Preizkus z razpisom: $(z + 2)(z^2 - 2z + 4) = z^3 - 2z^2 + 4z + 2z^2 - 4z + 8 = z^3 + 8$ ✓.« -/
theorem primer3_razcep_r : (1 + I * √3 : ℂ).re = 1 ∧ ‖(1 + I * √3 : ℂ)‖ ^ 2 = 4 ∧
    (∀ z : ℂ, (z - (1 + I * √3)) * (z - conj (1 + I * √3)) = z ^ 2 - 2 * z + 4) ∧
    (∀ z : ℂ, z ^ 3 + 8 = (z + 2) * (z ^ 2 - 2 * z + 4)) ∧ (4 : ℝ) - 16 = -12 ∧ (-12 : ℝ) < 0 ∧
    (¬ ∃ x : ℝ, x ^ 2 - 2 * x + 4 = 0) ∧
    (∀ z : ℂ, (z + 2) * (z ^ 2 - 2 * z + 4) = z ^ 3 - 2 * z ^ 2 + 4 * z + 2 * z ^ 2 - 4 * z + 8 ∧
      z ^ 3 - 2 * z ^ 2 + 4 * z + 2 * z ^ 2 - 4 * z + 8 = z ^ 3 + 8) := by
  refine ⟨by simp, by rw [n13]; norm_num, fun z => ?_, fun z => by ring, by norm_num, by norm_num,
    fun ⟨x, h⟩ => by nlinarith [sq_nonneg (x - 1)], fun z => ⟨by ring, by ring⟩⟩
  rw [par, n13]; simp; norm_num

/-- pomozno -/
theorem p520 : |3 * √3 - 5.20| < 0.005 := by
  rw [abs_lt]; constructor <;> linarith [s3m.1, s3m.2]

/-- Ploščina.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-ploscina
besedilo: »Ploščina: stranica je $l = |z_0 - z_2| = |2i\sqrt{3}| = 2\sqrt{3}$, zato $S = \frac{\sqrt{3}}{4} \cdot 12 = 3\sqrt{3} \approx 5{,}20$.« -/
theorem primer3_ploscina : ‖(1 + I * √3 : ℂ) - (1 - I * √3)‖ = ‖(2 * I * √3 : ℂ)‖ ∧ ‖(2 * I * √3 : ℂ)‖ = 2 * √3 ∧
    √3 / 4 * (2 * √3) ^ 2 = √3 / 4 * 12 ∧ √3 / 4 * 12 = 3 * √3 ∧ |3 * √3 - 5.20| < 0.005 := by
  have h : (1 + I * √3 : ℂ) - (1 - I * √3) = 2 * I * √3 := by ring
  refine ⟨by rw [h], by rw [← h, raz02], by rw [mul_pow, s3r]; norm_num, by ring, p520⟩

/-- Odgovor primera 3 (cela množica rešitev).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#primer3-odgovor
besedilo: »Odgovor: rešitve so $z_0 = 1 + i\sqrt{3}$, $z_1 = -2$ in $z_2 = 1 - i\sqrt{3}$; $z^3 + 8 = (z + 2)(z^2 - 2z + 4)$ nad $\mathbb{R}$; trikotnik ima ploščino $3\sqrt{3} \approx 5{,}20$.« -/
theorem primer3_odgovor : (∀ z : ℂ, z ^ 3 = -8 ↔ z = 1 + I * √3 ∨ z = -2 ∨ z = 1 - I * √3) ∧
    (∀ z : ℝ, z ^ 3 + 8 = (z + 2) * (z ^ 2 - 2 * z + 4)) ∧
    √3 / 4 * ‖(1 + I * √3 : ℂ) - (1 - I * √3)‖ ^ 2 = 3 * √3 ∧ |3 * √3 - 5.20| < 0.005 :=
  ⟨res3, fun z => by ring, by rw [raz02, mul_pow, s3r]; ring, p520⟩

/-! ## Pogoste napake in povzetek -/

/-- Imaginarni del je realno število b.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-im
besedilo: »Imaginarni del je realno število $b$, brez $i$. Za $z = 3 - 4i$ je $\operatorname{Im} z = -4$.« -/
theorem napaka_im : (∀ a b : ℝ, (a + b * I : ℂ).im = b) ∧ (3 - 4 * I : ℂ).im = -4 := ⟨fun a b => by simp, by simp⟩

/-- pomozno -/
theorem n13b : ‖(-5 + 12 * I : ℂ)‖ = 13 := nz _ (-5) 12 13 (by push_cast; ring) (by norm_num) (by norm_num)

/-- Absolutna vrednost, |−5 + 12i| = 13.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-abs
besedilo: »Pravilno je $\sqrt{a^2 + b^2}$. Za $-5 + 12i$ je $|z| = 13$.« -/
theorem napaka_abs : (∀ a b : ℝ, ‖(a + b * I : ℂ)‖ = √(a ^ 2 + b ^ 2)) ∧ ‖(-5 + 12 * I : ℂ)‖ = 13 := ⟨norm_add_mul_I, n13b⟩

/-- Kvadrant argumenta števila −1 − i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-kvadrant
besedilo: »Za $z = -1 - i$ je $\arctan\frac{-1}{-1} = \frac{\pi}{4}$, a število leži v tretjem kvadrantu: $\arg z = -\frac{3\pi}{4}$ (ali $\frac{5\pi}{4}$).« -/
theorem napaka_kvadrant : Real.arctan (-1 / -1) = π / 4 ∧ (-1 - I : ℂ).re < 0 ∧ (-1 - I : ℂ).im < 0 ∧
    arg (-1 - I) = -(3 * π / 4) ∧ -(3 * π / 4) + 2 * π = 5 * π / 4 := by
  refine ⟨by rw [div_self (by norm_num), Real.arctan_one], by simp, by simp, ?_, by ring⟩
  refine ag _ √2 _ (by positivity) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ ?_
  have c : Real.cos (-(3 * π / 4)) = -(√2 / 2) := by
    rw [Real.cos_neg, show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]
  have s : Real.sin (-(3 * π / 4)) = -(√2 / 2) := by
    rw [Real.sin_neg, show 3 * π / 4 = π - π / 4 by ring, Real.sin_pi_sub, Real.sin_pi_div_four]
  rw [ex _ _ _ _ rfl c s]
  have h : ((√2 : ℝ) : ℂ) ^ 2 = 2 := by rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  push_cast
  linear_combination ((1 + I) / 2) * h

/-- pomozno -/
theorem z416 (z : ℂ) : z ^ 4 = 16 ↔ z = 2 ∨ z = 2 * I ∨ z = -2 ∨ z = -(2 * I) := by
  have : z ^ 4 = 16 ↔ (z - 2) * (z - 2 * I) * (z + 2) * (z + 2 * I) = 0 := by
    constructor <;> intro h
    · linear_combination h - 4 * (z ^ 2 - 4) * I_sq
    · linear_combination h + 4 * (z ^ 2 - 4) * I_sq
  rw [this, mul_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]
  tauto

/-- pomozno -/
theorem nres (w : ℂ) (hw : w ≠ 0) (n : ℕ) (hn : 0 < n) : {z : ℂ | z ^ n = w}.ncard = n := by
  have h := stkor (norm_pos_iff.mpr hw) (arg w) hn
  rwa [norm_mul_exp_arg_mul_I] at h

/-- z⁴ = 16 ima rešitve ±2, ±2i; zⁿ = w ≠ 0 ima n različnih rešitev.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-koreni
besedilo: »Enačba $z^4 = 16$ nima le rešitev $\pm 2$, temveč še $\pm 2i$. Enačba $z^n = w$ ima vedno $n$ različnih rešitev, ko je $w \neq 0$.« -/
theorem napaka_koreni : (∀ z : ℂ, z ^ 4 = 16 ↔ z = 2 ∨ z = 2 * I ∨ z = -2 ∨ z = -(2 * I)) ∧
    ∀ w : ℂ, w ≠ 0 → ∀ n : ℕ, 0 < n → {z : ℂ | z ^ n = w}.ncard = n := ⟨z416, nres⟩

example := napaka_koreni.2 1 one_ne_zero 3 (by norm_num)

/-- pomozno -/
theorem glk (b : ℝ) (hb : 0 < b) : ((b * I) ^ 2 : ℂ) ^ ((2 : ℕ)⁻¹ : ℂ) = b * I := by
  have h : arg (b * I) = π / 2 := ag _ b _ hb ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ (by push_cast; rw [e2])
  refine pow_cpow_nat_inv (n := 2) ?_ ?_ <;> rw [h] <;> push_cast <;> linarith [pi_pos]

/-- Glavni kvadratni koren (potenca 1/2 v ℂ): √−4 = 2i, √−9 = 3i, produkt je −6, ne 6.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-koren-negativnega
besedilo: »Pravilo $\sqrt{a}\sqrt{b} = \sqrt{ab}$ v kompleksnem ne velja: $\sqrt{-4} = 2i$, $\sqrt{-9} = 3i$, produkt je $6i^2 = -6$.« -/
theorem napaka_koren_negativnega : (-4 : ℂ) ^ ((2 : ℕ)⁻¹ : ℂ) = 2 * I ∧ (-9 : ℂ) ^ ((2 : ℕ)⁻¹ : ℂ) = 3 * I ∧
    2 * I * (3 * I) = 6 * I ^ 2 ∧ 6 * I ^ 2 = -6 ∧
    ¬ ∀ a b : ℂ, a ^ ((2 : ℕ)⁻¹ : ℂ) * b ^ ((2 : ℕ)⁻¹ : ℂ) = (a * b) ^ ((2 : ℕ)⁻¹ : ℂ) := by
  have h4 : (-4 : ℂ) ^ ((2 : ℕ)⁻¹ : ℂ) = 2 * I := by
    have := glk 2 two_pos
    rw [show (((2 : ℝ) : ℂ) * I) ^ 2 = -4 by push_cast; linear_combination 4 * I_sq] at this
    rw [this]; push_cast; ring
  have h9 : (-9 : ℂ) ^ ((2 : ℕ)⁻¹ : ℂ) = 3 * I := by
    have := glk 3 three_pos
    rw [show (((3 : ℝ) : ℂ) * I) ^ 2 = -9 by push_cast; linear_combination 9 * I_sq] at this
    rw [this]; push_cast; ring
  refine ⟨h4, h9, by ring, by linear_combination 6 * I_sq, fun h => ?_⟩
  have h1 := h (-4) (-9)
  have h6 : (6 : ℂ) ^ 2 = -4 * -9 := by norm_num
  have a6 : arg 6 = 0 := by simp
  rw [h4, h9, ← h6, pow_cpow_nat_inv (n := 2) (by rw [a6]; push_cast; linarith [pi_pos])
    (by rw [a6]; positivity)] at h1
  have := congrArg Complex.re h1
  norm_num at this

/-- 1/(a + bi) ≠ 1/a + 1/(bi) (za a, b ≠ 0).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#napaka-deljenje
besedilo: »$\frac{1}{a + bi} \neq \frac{1}{a} + \frac{1}{bi}$« -/
theorem napaka_deljenje (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : (1 : ℂ) / (a + b * I) ≠ 1 / a + 1 / (b * I) := by
  intro h
  have ha' : (a : ℂ) ≠ 0 := by exact_mod_cast ha
  have hb' : (b : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast hb) I_ne_zero
  have hz : (a + b * I : ℂ) ≠ 0 := fun e => ha (by simpa using congrArg Complex.re e)
  rw [div_add_div _ _ ha' hb', div_eq_div_iff hz (mul_ne_zero ha' hb')] at h
  have h1 : ((a ^ 2 - b ^ 2 : ℝ) : ℂ) + ((a * b : ℝ) : ℂ) * I = 0 := by
    push_cast; linear_combination -h - b ^ 2 * I_sq
  have := congrArg Complex.im h1
  rw [(realni_imaginarni_del _ _ 0 0).2.1, zero_im] at this
  exact (mul_ne_zero ha hb) this

example := napaka_deljenje 1 1 one_ne_zero one_ne_zero

/-- ℝ je poln urejen obseg; veriga množic.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#povzetek-mnozice
besedilo: »$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \subset \mathbb{C}$; $\mathbb{R}$ je poln urejen obseg (aksiom o supremumu).« -/
theorem povzetek_mnozice : (sN ⊂ sZ ∧ sZ ⊂ sQ ∧ sQ ⊂ sR ∧ sR ⊂ Set.univ) ∧ IsStrictOrderedRing ℝ ∧ IsField ℝ ∧
    ∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s :=
  ⟨mnoz, inferInstance, Field.toIsField ℝ, polnost.1⟩

example := povzetek_mnozice.2.2.2 (Set.Ioo 0 1) ⟨1 / 2, by norm_num, by norm_num⟩ ⟨1, fun _ h => h.2.le⟩

/-- Povzetek algebrske oblike.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#povzetek-algebrska
besedilo: »$z = a + bi$, $i^2 = -1$, $\operatorname{Re} z = a$, $\operatorname{Im} z = b$, $\bar z = a - bi$, $|z| = \sqrt{a^2 + b^2}$, $z\bar z = |z|^2$.« -/
theorem povzetek_algebrska (a b : ℝ) (z : ℂ) (hz : z = a + b * I) : I ^ 2 = -1 ∧ z.re = a ∧ z.im = b ∧ conj z = a - b * I ∧
    ‖z‖ = √(a ^ 2 + b ^ 2) ∧ z * conj z = (‖z‖ ^ 2 : ℝ) := by
  refine ⟨I_sq, by rw [hz]; simp, by rw [hz]; simp, by rw [hz]; simp [sub_eq_add_neg], by rw [hz]; exact norm_add_mul_I a b, ?_⟩
  rw [mul_conj, normSq_eq_norm_sq]

example := povzetek_algebrska 1 2 _ rfl

/-- Povzetek polarnega zapisa.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#povzetek-polarni
besedilo: »Polarni zapis: $z = r(\cos\varphi + i\sin\varphi) = re^{i\varphi}$; Eulerjeva formula $e^{i\varphi} = \cos\varphi + i\sin\varphi$.« -/
theorem povzetek_polarni : (∀ z : ℂ, ∃ r φ : ℝ, 0 ≤ r ∧ z = r * (Real.cos φ + I * Real.sin φ) ∧ z = r * cexp (I * φ)) ∧
    ∀ φ : ℝ, cexp (I * φ) = Real.cos φ + I * Real.sin φ := by
  refine ⟨fun z => ⟨‖z‖, arg z, norm_nonneg z, ?_, ?_⟩, fun φ => by rw [mul_comm I, ep, mul_comm I]⟩
  · rw [mul_comm I]; exact polar z
  · rw [mul_comm I]; exact (norm_mul_exp_arg_mul_I z).symm

/-- Povzetek množenja in potenc.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#povzetek-mnozenje
besedilo: »Pri množenju se absolutni vrednosti množita, argumenta seštevata; $z^n = r^n e^{in\varphi}$.« -/
theorem povzetek_mnozenje (r s φ ψ : ℝ) (n : ℕ) : (r * cexp (φ * I)) * (s * cexp (ψ * I)) = (r * s : ℂ) * cexp ((φ + ψ) * I) ∧
    (r * cexp (φ * I)) ^ n = (r : ℂ) ^ n * cexp (n * φ * I) := ⟨(mulpol r s φ ψ).1, moiv r φ n⟩

/-- Povzetek korenov (enake razdalje in enaki središčni koti: pravilni n-kotnik).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#povzetek-koreni
besedilo: »$n$-ti koreni: $\sqrt[n]{r}\, e^{i(\varphi + 2k\pi)/n}$, $k = 0, \dots, n - 1$; oglišča pravilnega $n$-kotnika.« -/
theorem povzetek_koreni (r φ : ℝ) (hr : 0 < r) (n : ℕ) (hn : 0 < n) : (∀ w : ℂ, w ^ n = r * cexp (φ * I) ↔
      ∃ k < n, w = ((r ^ (1 / (n : ℝ)) : ℝ) : ℂ) * cexp (((φ + 2 * k * π) / n : ℝ) * I)) ∧
    ∀ k, ‖W n r φ k‖ = r ^ (1 / (n : ℝ)) ∧ W n r φ (k + 1) = W n r φ k * cexp ((2 * π / n : ℝ) * I) ∧
      ‖W n r φ (k + 1) - W n r φ k‖ = ‖W n r φ 1 - W n r φ 0‖ := ⟨kor hr φ hn, krozW hr φ hn⟩

example := povzetek_koreni 1 0 one_pos 2 two_pos

/-- Lastnosti konjugiranja in absolutne vrednosti.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#izpit-konjugiranje
besedilo: »lastnosti konjugiranja in absolutne vrednosti kompleksnih števil ($\overline{zw} = \bar z\bar w$, $|zw| = |z||w|$);« -/
theorem izpit_konjugiranje (z w : ℂ) : conj (z * w) = conj z * conj w ∧ ‖z * w‖ = ‖z‖ * ‖w‖ := ⟨map_mul _ z w, norm_mul z w⟩

/-! ## Naloga 1 -/

/-- pomozno -/
theorem nabs (z : ℂ) (h : z ^ 3 = 4 * conj z) : ‖z‖ ^ 3 = 4 * ‖z‖ ∧ ‖z‖ * (‖z‖ ^ 2 - 4) = 0 ∧ (‖z‖ = 0 ∨ ‖z‖ = 2) := by
  have h1 : ‖z‖ ^ 3 = 4 * ‖z‖ := by
    have := congrArg norm h
    rwa [norm_pow, norm_mul, norm_conj, show ‖(4 : ℂ)‖ = 4 by simp] at this
  have h2 : ‖z‖ * (‖z‖ ^ 2 - 4) = 0 := by linarith
  refine ⟨h1, h2, ?_⟩
  rcases mul_eq_zero.mp h2 with h | h
  · exact Or.inl h
  · right; nlinarith [norm_nonneg z]

/-- Absolutna vrednost obeh strani.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-absolutna
besedilo: »$|z|^3 = 4|\bar z| = 4|z|$, torej $|z|\,(|z|^2 - 4) = 0$ in $|z| = 0$ ali $|z| = 2$.« -/
theorem naloga1_absolutna (z : ℂ) (h : z ^ 3 = 4 * conj z) : ‖z‖ ^ 3 = 4 * ‖conj z‖ ∧ 4 * ‖conj z‖ = 4 * ‖z‖ ∧
    ‖z‖ * (‖z‖ ^ 2 - 4) = 0 ∧ (‖z‖ = 0 ∨ ‖z‖ = 2) := by
  rw [norm_conj]; exact ⟨(nabs z h).1, rfl, (nabs z h).2⟩

example := naloga1_absolutna 0 (by simp)

/-- |z| = 0 da rešitev z = 0.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-nic
besedilo: »$|z| = 0$ da rešitev $z = 0$.« -/
theorem naloga1_nic : (∀ z : ℂ, ‖z‖ = 0 ↔ z = 0) ∧ (0 : ℂ) ^ 3 = 4 * conj 0 := ⟨fun _ => norm_eq_zero, by simp⟩

/-- pomozno -/
theorem konje (φ : ℝ) : conj (2 * cexp (φ * I)) = 2 * cexp (-φ * I) := by
  rw [map_mul, ← exp_conj, map_ofNat]; simp

/-- Za z = 2e^{iφ} je enačba enakovredna e^{4iφ} = 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-dva
besedilo: »Za $|z| = 2$ pišemo $z = 2e^{i\varphi}$, $\bar z = 2e^{-i\varphi}$: $8e^{3i\varphi} = 8e^{-i\varphi}$, torej $e^{4i\varphi} = 1$.« -/
theorem naloga1_dva (φ : ℝ) : conj (2 * cexp (φ * I)) = 2 * cexp (-φ * I) ∧ (2 * cexp (φ * I)) ^ 3 = 8 * cexp (3 * φ * I) ∧
    4 * conj (2 * cexp (φ * I)) = 8 * cexp (-φ * I) ∧ (8 * cexp (3 * φ * I) = 8 * cexp (-φ * I) ↔ cexp (4 * φ * I) = 1) := by
  refine ⟨konje φ, ?_, by rw [konje]; ring, ?_⟩
  · rw [mul_pow, ← exp_nat_mul]; push_cast; ring_nf
  · have h : cexp (3 * φ * I) = cexp (4 * φ * I) * cexp (-φ * I) := by rw [← exp_add]; ring_nf
    rw [h]
    constructor
    · intro e
      have : (cexp (4 * φ * I) - 1) * cexp (-φ * I) = 0 := by linear_combination e / 8
      rcases mul_eq_zero.mp this with h | h
      · linear_combination h
      · exact absurd h (exp_ne_zero _)
    · intro e; rw [e]; ring

/-- pomozno -/
theorem e32 : cexp (3 * π / 2 * I) = -I := by
  rw [show (3 * π / 2 * I : ℂ) = π * I + π / 2 * I by ring, exp_add, exp_pi_mul_I, e2]; ring

/-- 4φ = 2kπ, φ = kπ/2; k = 0, 1, 2, 3 da 2, 2i, −2, −2i, k + 4 pa isto število kot k.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-koti
besedilo: »Od tod $4\varphi = 2k\pi$, $\varphi = \frac{k\pi}{2}$ za $k = 0, 1, 2, 3$ (druge vrednosti $k$ ponovijo ista števila): $z = 2$, $2i$, $-2$, $-2i$.« -/
theorem naloga1_koti : (∀ φ : ℝ, cexp ((4 * φ : ℝ) * I) = 1 ↔ ∃ k : ℤ, 4 * φ = 2 * k * π) ∧
    (∀ (φ : ℝ) (k : ℤ), 4 * φ = 2 * k * π ↔ φ = k * π / 2) ∧
    (∀ k : ℤ, 2 * cexp (((k + 4 : ℤ) * π / 2 : ℝ) * I) = 2 * cexp ((k * π / 2 : ℝ) * I)) ∧
    2 * cexp ((0 * π / 2 : ℝ) * I) = 2 ∧ 2 * cexp ((1 * π / 2 : ℝ) * I) = 2 * I ∧ 2 * cexp ((2 * π / 2 : ℝ) * I) = -2 ∧
    2 * cexp ((3 * π / 2 : ℝ) * I) = -(2 * I) := by
  refine ⟨fun φ => ?_, fun φ k => ?_, fun k => ?_, by simp, ?_, ?_, ?_⟩
  · have := ekv (4 * φ) 0
    rw [show cexp (((0 : ℝ) : ℂ) * I) = 1 by simp] at this
    rw [this]
    exact exists_congr fun k => by constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · congr 1; rw [ekv]; exact ⟨1, by push_cast; ring⟩
  · push_cast; rw [one_mul, e2]
  · rw [show 2 * π / 2 = π by ring, exp_pi_mul_I]; ring
  · push_cast; rw [e32]; ring

/-- Preizkus za z = 2i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-preizkus
besedilo: »Preizkus za $z = 2i$: $(2i)^3 = -8i$ in $4 \cdot \overline{2i} = 4 \cdot (-2i) = -8i$ ✓.« -/
theorem naloga1_preizkus : (2 * I) ^ 3 = -(8 * I) ∧ 4 * conj (2 * I) = 4 * (-(2 * I)) ∧ 4 * (-(2 * I)) = -(8 * I) := by
  refine ⟨by linear_combination 8 * I * I_sq, by rw [map_mul, map_ofNat, conj_I, mul_neg], by ring⟩

/-- pomozno -/
theorem s2c : ((√2 : ℝ) : ℂ) ^ 2 = 2 := by rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num

/-- pomozno -/
theorem e4 : (1 + I : ℂ) = √2 * cexp (π / 4 * I) := by
  rw [ex (π / 4) _ _ (π / 4 * I) (by push_cast; ring) Real.cos_pi_div_four Real.sin_pi_div_four]
  push_cast; linear_combination (-(1 + I) / 2) * s2c

/-- pomozno -/
theorem s210 : ((√2 : ℝ) : ℂ) ^ 10 = 32 := by
  rw [show (10 : ℕ) = 2 * 5 by norm_num, pow_mul, s2c]; norm_num

/-- pomozno -/
theorem e52 : 32 * cexp (5 * π / 2 * I) = 32 * cexp (π / 2 * I) := by
  rw [show (5 * π / 2 * I : ℂ) = 2 * π * I + π / 2 * I by ring, exp_add, e2pi, one_mul]

/-- Števec (1 + i)¹⁰.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-stevec
besedilo: »Števec: $1 + i = \sqrt{2}\,e^{i\pi/4}$, zato $(1 + i)^{10} = (\sqrt{2})^{10}e^{i10\pi/4} = 32\,e^{i5\pi/2} = 32\,e^{i\pi/2} = 32i$.« -/
theorem naloga1_stevec : (1 + I : ℂ) = √2 * cexp (π / 4 * I) ∧ (1 + I : ℂ) ^ 10 = (√2 : ℂ) ^ 10 * cexp (10 * π / 4 * I) ∧
    (√2 : ℂ) ^ 10 * cexp (10 * π / 4 * I) = 32 * cexp (5 * π / 2 * I) ∧ 32 * cexp (5 * π / 2 * I) = 32 * cexp (π / 2 * I) ∧
    32 * cexp (π / 2 * I) = 32 * I := by
  refine ⟨e4, ?_, ?_, e52, by rw [e2]⟩
  · rw [e4, mul_pow, ← exp_nat_mul]; push_cast; ring_nf
  · rw [s210]; ring_nf

/-- pomozno -/
theorem z2m : (1 - I * √3 : ℂ) = (2 : ℝ) * cexp ((-(π / 3) : ℝ) * I) := by
  rw [ex (-(π / 3)) (1 / 2) (-(√3 / 2)) _ rfl (by rw [Real.cos_neg, Real.cos_pi_div_three])
    (by rw [Real.sin_neg, Real.sin_pi_div_three])]
  push_cast; ring

/-- Imenovalec (1 − i√3)⁶.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-imenovalec
besedilo: »Imenovalec: $|1 - i\sqrt{3}| = 2$, število je v četrtem kvadrantu z argumentom $-\frac{\pi}{3}$, zato $(1 - i\sqrt{3})^6 = 64\,e^{-2\pi i} = 64$.« -/
theorem naloga1_imenovalec : ‖(1 - I * √3 : ℂ)‖ = 2 ∧ 0 < (1 - I * √3 : ℂ).re ∧ (1 - I * √3 : ℂ).im < 0 ∧
    arg (1 - I * √3) = -(π / 3) ∧ (1 - I * √3 : ℂ) ^ 6 = 64 * cexp (-2 * π * I) ∧ 64 * cexp (-2 * π * I) = 64 := by
  have h : 64 * cexp (-2 * π * I) = 64 := by
    rw [show (-2 * π * I : ℂ) = -(2 * π * I) by ring, exp_neg, e2pi]; simp
  exact ⟨by rw [← konj02, norm_conj, n13], by simp, by simp,
    ag _ 2 _ two_pos ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ z2m, by rw [h, k6.2], h⟩

/-- pomozno -/
theorem d10 : (1 + I : ℂ) ^ 10 = 32 * I := by
  rw [naloga1_stevec.2.1, naloga1_stevec.2.2.1, e52, e2]

/-- Kvocient w.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-kvocient
besedilo: »$w = \frac{32i}{64} = \frac{i}{2}$.« -/
theorem naloga1_kvocient : (1 + I : ℂ) ^ 10 / (1 - I * √3) ^ 6 = 32 * I / 64 ∧ 32 * I / 64 = I / 2 := by
  rw [d10, k6.2]; exact ⟨rfl, by ring⟩

/-- pomozno -/
theorem res4 (z : ℂ) : z ^ 3 = 4 * conj z ↔ z = 0 ∨ z = 2 ∨ z = 2 * I ∨ z = -2 ∨ z = -(2 * I) := by
  constructor
  · intro h
    rcases (nabs z h).2.2 with h0 | h2
    · exact Or.inl (norm_eq_zero.mp h0)
    · right
      rw [← z416]
      have k : z * conj z = 4 := by rw [mul_conj, normSq_eq_norm_sq, h2]; norm_num
      linear_combination z * h + 4 * k
  · rintro (rfl | rfl | rfl | rfl | rfl)
    · simp
    · rw [show conj (2 : ℂ) = 2 by rw [Complex.ext_iff]; simp]; norm_num
    · rw [naloga1_preizkus.1, naloga1_preizkus.2.1]; ring
    · rw [show conj (-2 : ℂ) = -2 by rw [Complex.ext_iff]; simp]; norm_num
    · rw [map_neg]
      have := naloga1_preizkus
      linear_combination -this.1 + this.2.1 + this.2.2

/-- Odgovor naloge 1 (cela množica rešitev; neničelne so na krožnici s polmerom 2 v razmiku 90°).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga1-odgovor
besedilo: »Odgovor: rešitve enačbe so $0$, $2$, $2i$, $-2$ in $-2i$ (izhodišče in oglišča kvadrata na krožnici s polmerom $2$); $w = \frac{1}{2}i$.« -/
theorem naloga1_odgovor : (∀ z : ℂ, z ^ 3 = 4 * conj z ↔ z = 0 ∨ z = 2 ∨ z = 2 * I ∨ z = -2 ∨ z = -(2 * I)) ∧
    (‖(2 : ℂ)‖ = 2 ∧ ‖(2 * I : ℂ)‖ = 2 ∧ ‖(-2 : ℂ)‖ = 2 ∧ ‖(-(2 * I) : ℂ)‖ = 2 ∧ 2 * I = I * 2 ∧ -2 = I * (2 * I) ∧
      -(2 * I) = I * (-2) ∧ 2 = I * (-(2 * I))) ∧ (1 + I : ℂ) ^ 10 / (1 - I * √3) ^ 6 = 1 / 2 * I := by
  refine ⟨res4, ⟨by simp, by simp, by simp, by simp, by ring, by linear_combination (-2) * I_sq, by ring,
    by linear_combination 2 * I_sq⟩, ?_⟩
  rw [d10, k6.2]; ring

/-! ## Naloga 2 -/

/-- Množica A = {n/(n + 1) : n ∈ ℕ}. -/
def A : Set ℝ := {x | ∃ n : ℕ, 0 < n ∧ x = (n : ℝ) / (n + 1)}

/-- Definicija supremuma.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-definicija
besedilo: »Definicija: $s = \sup A$, če je (i) $a \le s$ za vsak $a \in A$ in (ii) za vsak $\varepsilon > 0$ obstaja $a \in A$ z $a > s - \varepsilon$.« -/
theorem naloga2_definicija (A : Set ℝ) (s : ℝ) : IsLUB A s ↔ (∀ a ∈ A, a ≤ s) ∧ ∀ ε, 0 < ε → ∃ a ∈ A, a > s - ε := lub A s

example := (naloga2_definicija (Set.Ioo 0 1) 1).mp (isLUB_Ioo one_pos)

/-- pomozno -/
theorem ulo (n : ℕ) : (n : ℝ) / (n + 1) = 1 - 1 / (n + 1) ∧ 1 - 1 / ((n : ℝ) + 1) < 1 := by
  have h : (0 : ℝ) < n + 1 := by positivity
  refine ⟨by field_simp; ring, ?_⟩
  have : 0 < 1 / ((n : ℝ) + 1) := by positivity
  linarith

/-- 1 je zgornja meja.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-zgornja-meja
besedilo: »Ker je $\frac{n}{n + 1} = 1 - \frac{1}{n + 1} < 1$, je $1$ zgornja meja; pogoj (i) velja za $s = 1$.« -/
theorem naloga2_zgornja_meja : (∀ n : ℕ, (n : ℝ) / (n + 1) = 1 - 1 / (n + 1) ∧ 1 - 1 / ((n : ℝ) + 1) < 1) ∧ ∀ a ∈ A, a ≤ 1 := by
  refine ⟨ulo, ?_⟩
  rintro _ ⟨n, _, rfl⟩
  rw [(ulo n).1]; exact (ulo n).2.le

example := naloga2_zgornja_meja.2 (((1 : ℕ) : ℝ) / ((1 : ℕ) + 1)) ⟨1, one_pos, rfl⟩

/-- pomozno -/
theorem pog (ε : ℝ) (hε : 0 < ε) : (∀ n : ℕ, 1 - 1 / ((n : ℝ) + 1) > 1 - ε ↔ (n : ℝ) + 1 > 1 / ε) ∧
    ∃ n : ℕ, 0 < n ∧ (n : ℝ) + 1 > 1 / ε := by
  refine ⟨fun n => ?_, ?_⟩
  · have h : (0 : ℝ) < n + 1 := by positivity
    rw [gt_iff_lt, gt_iff_lt, sub_lt_sub_iff_left, one_div_lt h hε]
  · obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
    exact ⟨n + 1, Nat.succ_pos n, by push_cast; linarith⟩

/-- pomozno -/
theorem supA : IsLUB A 1 := by
  rw [lub]
  refine ⟨naloga2_zgornja_meja.2, fun ε hε => ?_⟩
  obtain ⟨n, h0, hn⟩ := (pog ε hε).2
  exact ⟨_, ⟨n, h0, rfl⟩, by rw [(ulo n).1]; exact ((pog ε hε).1 n).mpr hn⟩

/-- Pogoj (ii) in sup A = 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-pogoj
besedilo: »Pogoj (ii): neenakost $1 - \frac{1}{n + 1} > 1 - \varepsilon$ je ekvivalentna $n + 1 > \frac{1}{\varepsilon}$, tak $n \in \mathbb{N}$ pa obstaja (naravna števila niso navzgor omejena). Torej $\sup A = 1$.« -/
theorem naloga2_pogoj : (∀ ε : ℝ, 0 < ε → (∀ n : ℕ, 1 - 1 / ((n : ℝ) + 1) > 1 - ε ↔ (n : ℝ) + 1 > 1 / ε) ∧
    ∃ n : ℕ, 0 < n ∧ (n : ℝ) + 1 > 1 / ε) ∧ (¬ ∃ M : ℝ, ∀ n : ℕ, (n : ℝ) ≤ M) ∧ IsLUB A 1 :=
  ⟨pog, fun ⟨M, h⟩ => by obtain ⟨n, hn⟩ := exists_nat_gt M; exact absurd (h n) (not_le.mpr hn), supA⟩

example := naloga2_pogoj.1 1 one_pos

/-- pomozno -/
theorem brezA : (∀ n : ℕ, (n : ℝ) / (n + 1) ≠ 1) ∧ (1 : ℝ) ∉ A ∧ ¬ ∃ m, IsGreatest A m := by
  have h : ∀ n : ℕ, (n : ℝ) / (n + 1) ≠ 1 := fun n e => by
    have := ulo n; rw [e] at this; linarith [this.1, this.2]
  have h1 : (1 : ℝ) ∉ A := fun ⟨n, _, e⟩ => h n e.symm
  exact ⟨h, h1, fun ⟨m, hm⟩ => h1 (hm.isLUB.unique supA ▸ hm.1)⟩

/-- A nima maksimuma.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-brez-maksimuma
besedilo: »Enačba $\frac{n}{n + 1} = 1$ nima rešitve, zato $1 \notin A$ in $A$ nima maksimuma.« -/
theorem naloga2_brez_maksimuma : (∀ n : ℕ, (n : ℝ) / (n + 1) ≠ 1) ∧ (1 : ℝ) ∉ A ∧ ¬ ∃ m, IsGreatest A m := brezA

/-- pomozno -/
theorem minA : IsLeast A (1 / 2) := by
  refine ⟨⟨1, one_pos, by norm_num⟩, ?_⟩
  rintro _ ⟨n, h, rfl⟩
  have : (1 : ℝ) ≤ n := by exact_mod_cast h
  rw [div_le_div_iff₀ two_pos (by positivity)]; linarith

/-- Zaporedje je naraščajoče; najmanjši element je 1/2.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-narascajoce
besedilo: »Zaporedje je naraščajoče: $\frac{n + 1}{n + 2} - \frac{n}{n + 1} = \frac{1}{(n + 1)(n + 2)} > 0$. Najmanjši element je $\frac{1}{2}$ pri $n = 1$, zato $\inf A = \min A = \frac{1}{2}$.« -/
theorem naloga2_narascajoce : (∀ n : ℕ, ((n : ℝ) + 1) / (n + 2) - n / (n + 1) = 1 / ((n + 1) * (n + 2)) ∧
    (0 : ℝ) < 1 / ((n + 1) * (n + 2))) ∧ (((1 : ℕ) : ℝ) / ((1 : ℕ) + 1) = 1 / 2) ∧ IsGLB A (1 / 2) ∧ IsLeast A (1 / 2) := by
  refine ⟨fun n => ⟨?_, by positivity⟩, by norm_num, minA.isGLB, minA⟩
  have h1 : (n : ℝ) + 1 ≠ 0 := by positivity
  have h2 : (n : ℝ) + 2 ≠ 0 := by positivity
  field_simp; ring

/-- ℚ ni poln.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-racionalna
besedilo: »Za $\mathbb{Q}$ odgovor ni pritrdilen: $B = \{x \in \mathbb{Q} : x^2 < 2\}$ je neprazna in navzgor omejena z $2$, njen supremum v $\mathbb{R}$ je $\sqrt{2}$, ki ni racionalen. Vsaka racionalna zgornja meja $q$ je torej večja od $\sqrt{2}$, med njima pa leži racionalno število $q' < q$, ki je tudi zgornja meja, zato v $\mathbb{Q}$ najmanjše zgornje meje ni.« -/
theorem naloga2_racionalna : {x : ℚ | x ^ 2 < 2}.Nonempty ∧ (2 : ℚ) ∈ upperBounds {x : ℚ | x ^ 2 < 2} ∧
    IsLUB ((fun x : ℚ => (x : ℝ)) '' {x : ℚ | x ^ 2 < 2}) √2 ∧ Irrational √2 ∧
    (∀ q ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q ∧ ∃ q' ∈ upperBounds {x : ℚ | x ^ 2 < 2}, √2 < q' ∧ q' < q) ∧
    ¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s :=
  ⟨⟨0, by simp⟩, brezq.1, supq, brezq.2.1, brezq.2.2.1, brezq.2.2.2⟩

example := naloga2_racionalna.2.2.2.2.1 2 brezq.1

/-- Odgovor naloge 2.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga2-odgovor
besedilo: »Odgovor: $\sup A = 1$ (ni maksimum), $\inf A = \min A = \frac{1}{2}$; $\mathbb{Q}$ nima lastnosti polnosti.« -/
theorem naloga2_odgovor : IsLUB A 1 ∧ (¬ ∃ m, IsGreatest A m) ∧ IsGLB A (1 / 2) ∧ IsLeast A (1 / 2) ∧
    ¬ ∀ B : Set ℚ, B.Nonempty → BddAbove B → ∃ s, IsLUB B s :=
  ⟨supA, brezA.2.2, minA.isGLB, minA, fun h => brezq.2.2.2 (h _ ⟨0, by simp⟩ ⟨2, brezq.1⟩)⟩

/-! ## Naloga 3 -/

/-- Ničla polinoma z realnimi koeficienti je tudi konjugirana vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-dokaz
besedilo: »Dokaz: $p(\bar z_0) = \sum_k a_k\bar z_0^{\,k} = \overline{\sum_k a_kz_0^k} = \overline{p(z_0)} = 0$, ker je $\bar a_k = a_k$ ter $\overline{z + w} = \bar z + \bar w$ in $\overline{zw} = \bar z\bar w$.« -/
theorem naloga3_dokaz (p : Polynomial ℝ) (z₀ z w : ℂ) (h : Polynomial.aeval z₀ p = 0) :
    (Polynomial.aeval (conj z₀) p = ∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * conj z₀ ^ k ∧
      ∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * conj z₀ ^ k =
        conj (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * z₀ ^ k) ∧
      conj (∑ k ∈ Finset.range (p.natDegree + 1), (p.coeff k : ℂ) * z₀ ^ k) = conj (Polynomial.aeval z₀ p)) ∧
    conj (Polynomial.aeval z₀ p) = 0 ∧ (∀ k, conj (p.coeff k : ℂ) = p.coeff k) ∧ conj (z + w) = conj z + conj w ∧
    conj (z * w) = conj z * conj w :=
  ⟨⟨(konjnic p (conj z₀)).2.symm, (konjnic p z₀).1, by rw [(konjnic p z₀).2]⟩, by rw [h, map_zero],
    fun _ => conj_ofReal _, map_add _ z w, map_mul _ z w⟩

example := naloga3_dokaz Polynomial.X 0 1 1 (by simp)

/-- Realni polinom lihe stopnje ima realno ničlo.
pomozno -/
theorem liha (n : ℕ) : ∀ p : Polynomial ℝ, p.natDegree = n → Odd n → ∃ x : ℝ, p.eval x = 0 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro p hp hn
    have hpos : 0 < (p.map (algebraMap ℝ ℂ)).degree := by
      rw [Polynomial.degree_map]; exact Polynomial.natDegree_pos_iff_degree_pos.mp (hp ▸ hn.pos)
    obtain ⟨z, hz⟩ := Complex.exists_root hpos
    have hz : Polynomial.aeval z p = 0 := by rwa [Polynomial.IsRoot, Polynomial.eval_map_algebraMap] at hz
    by_cases him : z.im = 0
    · refine ⟨z.re, ?_⟩
      have : z = (z.re : ℂ) := by apply Complex.ext <;> simp [him]
      rw [this] at hz
      have h2 : ((Polynomial.eval z.re p : ℝ) : ℂ) = 0 := by
        rw [← hz]; exact (Polynomial.aeval_algebraMap_apply_eq_algebraMap_eval z.re p).symm
      exact_mod_cast h2
    · obtain ⟨q, hq⟩ := Polynomial.quadratic_dvd_of_aeval_eq_zero_im_ne_zero p hz him
      have hp0 : p ≠ 0 := by rintro rfl; simp at hp; rw [← hp] at hn; exact absurd hn (by decide)
      have hd : (Polynomial.X ^ 2 - Polynomial.C (2 * z.re) * Polynomial.X + Polynomial.C (‖z‖ ^ 2) : Polynomial ℝ).natDegree = 2 := by
        compute_degree!
      have h1 := hq ▸ hp0
      have hq0 := right_ne_zero_of_mul h1
      have h2 := left_ne_zero_of_mul h1
      have : n = 2 + q.natDegree := by rw [← hp, hq, Polynomial.natDegree_mul h2 hq0, hd]
      obtain ⟨x, hx⟩ := ih q.natDegree (by omega) q rfl (by
        rw [this] at hn; exact (Nat.odd_add'.mp hn).mpr (by decide))
      exact ⟨x, by rw [hq, Polynomial.eval_mul, hx, mul_zero]⟩

/-- Realni polinom lihe stopnje ima vsaj eno realno ničlo.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-liha-stopnja
besedilo: »pri lihem $n$ mora biti vsaj ena ničla realna.« -/
theorem naloga3_liha_stopnja (p : Polynomial ℝ) (hp : Odd p.natDegree) : ∃ x : ℝ, p.eval x = 0 := liha _ p rfl hp

example := naloga3_liha_stopnja Polynomial.X (by simp)

/-- Preizkus ničle 1 + 2i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-preizkus
besedilo: »Preizkus: $(1 + 2i)^2 = -3 + 4i$, $(1 + 2i)^3 = -11 - 2i$, zato $p(1 + 2i) = -11 - 2i + 9 - 12i + 7 + 14i - 5 = 0$ ✓.« -/
theorem naloga3_preizkus : (1 + 2 * I) ^ 2 = -3 + 4 * I ∧ (1 + 2 * I) ^ 3 = -11 - 2 * I ∧
    (1 + 2 * I) ^ 3 - 3 * (1 + 2 * I) ^ 2 + 7 * (1 + 2 * I) - 5 = -11 - 2 * I + 9 - 12 * I + 7 + 14 * I - 5 ∧
    -11 - 2 * I + 9 - 12 * I + 7 + 14 * I - 5 = 0 := by
  have h1 : (1 + 2 * I) ^ 2 = -3 + 4 * I := by linear_combination 4 * I_sq
  have h2 : (1 + 2 * I) ^ 3 = -11 - 2 * I := by linear_combination (12 + 8 * I) * I_sq
  exact ⟨h1, h2, by rw [h1, h2]; ring, by ring⟩

/-- pomozno -/
theorem n3f (z : ℂ) : (z - 1 - 2 * I) * (z - 1 + 2 * I) = z ^ 2 - 2 * z + 5 := by linear_combination (-4) * I_sq

/-- Konjugirana ničla in realni faktor.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-faktor
besedilo: »Tudi $1 - 2i$ je ničla; njun faktor je $(z - 1 - 2i)(z - 1 + 2i) = z^2 - 2z + 5$.« -/
theorem naloga3_faktor : (1 - 2 * I) ^ 3 - 3 * (1 - 2 * I) ^ 2 + 7 * (1 - 2 * I) - 5 = 0 ∧
    ∀ z : ℂ, (z - 1 - 2 * I) * (z - 1 + 2 * I) = z ^ 2 - 2 * z + 5 :=
  ⟨by linear_combination (-8 * I) * I_sq, n3f⟩

/-- Deljenje.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-deljenje
besedilo: »Deljenje: $p(z) = (z^2 - 2z + 5)(z - 1)$; razpis $z^3 - z^2 - 2z^2 + 2z + 5z - 5 = z^3 - 3z^2 + 7z - 5$ ✓.« -/
theorem naloga3_deljenje (z : ℂ) : z ^ 3 - 3 * z ^ 2 + 7 * z - 5 = (z ^ 2 - 2 * z + 5) * (z - 1) ∧
    (z ^ 2 - 2 * z + 5) * (z - 1) = z ^ 3 - z ^ 2 - 2 * z ^ 2 + 2 * z + 5 * z - 5 ∧
    z ^ 3 - z ^ 2 - 2 * z ^ 2 + 2 * z + 5 * z - 5 = z ^ 3 - 3 * z ^ 2 + 7 * z - 5 := ⟨by ring, by ring, by ring⟩

/-- Vse ničle.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#naloga3-odgovor
besedilo: »Odgovor: ničle so $1$, $1 + 2i$ in $1 - 2i$.« -/
theorem naloga3_odgovor (z : ℂ) : z ^ 3 - 3 * z ^ 2 + 7 * z - 5 = 0 ↔ z = 1 ∨ z = 1 + 2 * I ∨ z = 1 - 2 * I := by
  rw [(naloga3_deljenje z).1, ← n3f, mul_eq_zero, mul_eq_zero]
  constructor
  · rintro ((h | h) | h)
    · right; left; linear_combination h
    · right; right; linear_combination h
    · left; linear_combination h
  · rintro (h | h | h)
    · right; linear_combination h
    · left; left; linear_combination h
    · left; right; linear_combination h

/-! ## Drugače -/

/-- Točka 3 + 4i, razdalja 5, konjugirano število.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#slika-tocka
besedilo: »Število $3 + 4i$ je točka $(3, 4)$; njena razdalja od izhodišča je $5$ (pravokotni trikotnik s katetama $3$ in $4$). Konjugirano število $3 - 4i$ je zrcalna slika čez realno os.« -/
theorem slika_tocka : ((3 + 4 * I : ℂ).re, (3 + 4 * I : ℂ).im) = (3, 4) ∧ ‖(3 + 4 * I : ℂ)‖ = 5 ∧ (3 : ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 ∧
    conj (3 + 4 * I) = 3 - 4 * I ∧ ((3 - 4 * I : ℂ).re, (3 - 4 * I : ℂ).im) = (3, -4) := by
  refine ⟨by simp, n34, by norm_num, ?_, by simp⟩
  rw [Complex.ext_iff]; constructor <;> simp

/-- Množenje z i (vrtenje za 90°) in z 2e^{iπ/3} (vrtenje za 60° in dvojna razdalja).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#slika-vrtenje
besedilo: »Množenje z $i$ zavrti točko za $90^\circ$ v nasprotni smeri urinega kazalca: $i(3 + 4i) = -4 + 3i$, točka se iz prvega kvadranta premakne v drugi. Množenje z $2e^{i\pi/3}$ točko zavrti za $60^\circ$ in jo oddalji od izhodišča na dvojno razdaljo.« -/
theorem slika_vrtenje (r φ : ℝ) (z : ℂ) : I * (r * cexp (φ * I)) = r * cexp ((φ + π / 2) * I) ∧ 90 * (π / 180) = π / 2 ∧
    I * (3 + 4 * I) = -4 + 3 * I ∧ (0 < (3 + 4 * I : ℂ).re ∧ 0 < (3 + 4 * I : ℂ).im) ∧
    ((-4 + 3 * I : ℂ).re < 0 ∧ 0 < (-4 + 3 * I : ℂ).im) ∧
    2 * cexp (I * π / 3) * (r * cexp (φ * I)) = 2 * r * cexp ((φ + π / 3) * I) ∧ 60 * (π / 180) = π / 3 ∧
    ‖2 * cexp (I * π / 3) * z‖ = 2 * ‖z‖ := by
  refine ⟨vrti r φ, by ring, by linear_combination 4 * I_sq, by simp, by simp, ?_, by ring, ?_⟩
  · rw [add_mul, exp_add, show I * π / 3 = π / 3 * I by ring]; ring
  · rw [norm_mul, ← primer2_polarna.2, n13]

/-- Rešitve z⁶ = 1: koti 0°, 60°, …, 300°, vse na enotski krožnici v enakih razmikih; k = 0 da 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#slika-sestkotnik
besedilo: »Rešitve enačbe $z^6 = 1$ so oglišča pravilnega šestkotnika na enotski krožnici, z oglišči pri kotih $0^\circ$, $60^\circ$, $120^\circ$, $180^\circ$, $240^\circ$ in $300^\circ$. Eno oglišče je vedno pri $1$.« -/
theorem slika_sestkotnik : (∀ z : ℂ, z ^ 6 = 1 ↔ ∃ k < 6, z = cexp ((60 * (k : ℕ) * (π / 180) : ℝ) * I)) ∧
    (∀ k : ℕ, ‖cexp ((60 * k * (π / 180) : ℝ) * I)‖ = 1 ∧ cexp ((60 * (k + 1 : ℕ) * (π / 180) : ℝ) * I) =
      cexp ((60 * k * (π / 180) : ℝ) * I) * cexp ((60 * (π / 180) : ℝ) * I)) ∧ cexp ((60 * (0 : ℕ) * (π / 180) : ℝ) * I) = 1 := by
  refine ⟨fun z => ?_, fun k => ⟨norm_exp_ofReal_mul_I _, ?_⟩, by simp⟩
  · rw [(pravilni_n_kotnik 1 0 one_pos 6 (by norm_num)).2 z]
    refine exists_congr fun k => and_congr_right fun _ => ?_
    rw [show 2 * k * π / (6 : ℕ) = 60 * k * (π / 180) by push_cast; ring]
  · rw [← exp_add]; congr 1; push_cast; ring

/-- Meje za arctan pri x ≥ 0.
pomozno -/
theorem atn {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 ≤ Real.arctan x ∧ Real.arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 := by
  have h1 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => Real.arctan x - (x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7))
      (1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7)) x := fun x => by
    have := (Real.hasDerivAt_arctan x).fun_sub ((((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub ((hasDerivAt_pow 7 x).div_const 7))
    simpa using this
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (x - x ^ 3 / 3 + x ^ 5 / 5) - Real.arctan x)
      ((1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2)) x := fun x => by
    have := (((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub (Real.hasDerivAt_arctan x)
    simpa using this
  have m1 := monotone_of_deriv_nonneg (fun x => (h1 x).differentiableAt) fun x => by
    rw [(h1 x).deriv, show 1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7) = x ^ 8 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have m2 := monotone_of_deriv_nonneg (fun x => (h2 x).differentiableAt) fun x => by
    rw [(h2 x).deriv, show (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2) = x ^ 6 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have h1 := m1 hx
  have h2 := m2 hx
  simp at h1 h2
  constructor <;> linarith

/-- pomozno -/
theorem stop (φ d e : ℝ) (h1 : (d - e) * π < 180 * φ) (h2 : 180 * φ < (d + e) * π) : |φ * (180 / π) - d| < e := by
  have : φ * (180 / π) = 180 * φ / π := by ring
  rw [this, abs_lt]
  constructor
  · have := (lt_div_iff₀ pi_pos).mpr h1; linarith
  · have := (div_lt_iff₀ pi_pos).mpr h2; linarith

/-- pomozno -/
theorem kot53 : |Real.arctan (40 / 30) * (180 / π) - 53.1| < 0.05 := by
  have h1 : Real.arctan (40 / 30) = π / 2 - 2 * Real.arctan (1 / 3) := by
    rw [Real.two_mul_arctan (by norm_num) (by norm_num), ← Real.arctan_inv_of_pos (by norm_num)]; norm_num
  have h2 := atn (x := 1 / 3) (by norm_num)
  norm_num at h2
  rw [h1]
  apply stop <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4, h2.1, h2.2]

/-- Impedanca Z = 30 + 40i: |Z| = 50, fazni kot, tok 230/50 = 4,6.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#stroka-impedanca
besedilo: »Za upornik z $R = 30\,\Omega$ in tuljavo z reaktanco $X_L = 40\,\Omega$ je $Z = (30 + 40i)\,\Omega$, njena absolutna vrednost $|Z| = 50\,\Omega$ in fazni kot $\varphi = \arctan\frac{40}{30} \approx 53{,}1^\circ$. Pri efektivni napetosti $230\,\mathrm{V}$ teče tok $\frac{230\,\mathrm{V}}{50\,\Omega} = 4{,}6\,\mathrm{A}$« -/
theorem stroka_impedanca : ‖(30 + 40 * I : ℂ)‖ = 50 ∧ |Real.arctan (40 / 30) * (180 / π) - 53.1| < 0.05 ∧ (230 : ℝ) / 50 = 4.6 :=
  ⟨nz _ 30 40 50 (by push_cast; ring) (by norm_num) (by norm_num), kot53, by norm_num⟩

/-- Kondenzator: 1/(iωC) = −i/(ωC); C = 10·10⁻⁶, f = 10³: ω ≈ 6283, |Z_C| ≈ 15,9, |20 + Z_C| ≈ 25,6, kot ≈ −38,5°.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#stroka-kondenzator
besedilo: »Kondenzator ima impedanco $Z_C = \frac{1}{i\omega C} = -\frac{i}{\omega C}$. Za dvojno plast s $C = 10\,\mu\mathrm{F}$ pri $f = 1\,\mathrm{kHz}$ je $\omega = 2\pi f \approx 6283\,\mathrm{s^{-1}}$ in $|Z_C| \approx 15{,}9\,\Omega$; zaporedno z uporom elektrolita $20\,\Omega$ dobimo $Z \approx (20 - 15{,}9i)\,\Omega$, $|Z| \approx 25{,}6\,\Omega$ in fazni kot okoli $-38{,}5^\circ$« -/
theorem stroka_kondenzator : (∀ ω C : ℝ, 0 < ω → 0 < C → 1 / (I * ω * C) = -I / (ω * C)) ∧
    |2 * π * 1000 - 6283| < 0.5 ∧ ‖(1 / (I * (2 * π * 1000 : ℝ) * (10 * 10⁻¹ ^ 6 : ℝ)) : ℂ)‖ = 1 / (2 * π * 1000 * (10 * 10⁻¹ ^ 6)) ∧
    |1 / (2 * π * 1000 * (10 * 10⁻¹ ^ 6)) - 15.9| < 0.05 ∧
    |‖(20 - (1 / (2 * π * 1000 * (10 * 10⁻¹ ^ 6)) : ℝ) * I : ℂ)‖ - 25.6| < 0.05 ∧
    |Real.arctan (-(1 / (2 * π * 1000 * (10 * 10⁻¹ ^ 6))) / 20) * (180 / π) - -38.5| < 0.05 := by
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  have x : 1 / (2 * π * 1000 * (10 * 10⁻¹ ^ 6)) = 50 / π := by field_simp; norm_num
  have x1 : 15.915 < 50 / π := by rw [lt_div_iff₀ pi_pos]; linarith
  have x2 : 50 / π < 15.916 := by rw [div_lt_iff₀ pi_pos]; linarith
  refine ⟨fun ω C h1 h2 => ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h1 : (ω : ℂ) ≠ 0 := by exact_mod_cast h1.ne'
    have h2 : (C : ℂ) ≠ 0 := by exact_mod_cast h2.ne'
    field_simp; linear_combination I_sq
  · rw [abs_lt]; constructor <;> linarith
  · rw [norm_div, norm_mul, norm_mul, norm_I, norm_real, norm_real, norm_one, Real.norm_of_nonneg (by positivity),
      Real.norm_of_nonneg (by positivity), one_mul]
  · rw [x, abs_lt]; constructor <;> linarith
  · rw [x, show (20 - (50 / π : ℝ) * I : ℂ) = (20 : ℝ) + (-(50 / π) : ℝ) * I by push_cast; ring, norm_add_mul_I, abs_lt]
    have a1 : 25.55 < √(20 ^ 2 + (-(50 / π)) ^ 2) := by rw [Real.lt_sqrt (by norm_num)]; nlinarith
    have a2 : √(20 ^ 2 + (-(50 / π)) ^ 2) < 25.65 := by rw [Real.sqrt_lt' (by norm_num)]; nlinarith
    constructor <;> linarith
  · rw [x, neg_div, Real.arctan_neg]
    have b1 : Real.arctan 0.7957 + Real.arctan (2043 / 17957) = π / 4 := by
      rw [Real.arctan_add (by norm_num), ← Real.arctan_one]; norm_num
    have b2 : Real.arctan 0.7958 + Real.arctan (2042 / 17958) = π / 4 := by
      rw [Real.arctan_add (by norm_num), ← Real.arctan_one]; norm_num
    have c1 := (atn (x := 2043 / 17957) (by norm_num)).2
    have c2 := (atn (x := 2042 / 17958) (by norm_num)).1
    norm_num at c1 c2
    have d1 : Real.arctan 0.7957 < Real.arctan (50 / π / 20) := Real.arctan_strictMono (by linarith)
    have d2 : Real.arctan (50 / π / 20) < Real.arctan 0.7958 := Real.arctan_strictMono (by linarith)
    apply stop <;> linarith

example := stroka_kondenzator.1 1 1 one_pos one_pos

/-- Nihanje kot realni del kompleksnega eksponenta.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#stroka-signal
besedilo: »$A\cos(\omega t + \delta)$, ki jih zapišemo kot realne dele $Ae^{i(\omega t + \delta)}$« -/
theorem stroka_signal (A ω t δ : ℝ) : A * Real.cos (ω * t + δ) = (A * cexp ((ω * t + δ : ℝ) * I)).re := by
  rw [re_ofReal_mul, exp_ofReal_mul_I_re]

/-- λ² + 2λ + 5 = 0.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#stroka-karakteristicna
besedilo: »$\lambda^2 + 2\lambda + 5 = 0$ z rešitvama $\lambda = -1 \pm 2i$« -/
theorem stroka_karakteristicna (l : ℂ) : l ^ 2 + 2 * l + 5 = 0 ↔ l = -1 + 2 * I ∨ l = -1 - 2 * I := enk l

/-- pomozno -/
theorem s8 : √((-2) ^ 2 + 2 ^ 2) = √8 ∧ √8 = 2 * √2 := by
  refine ⟨by norm_num, ?_⟩
  rw [show (8 : ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]

/-- pomozno -/
theorem s2m : 1.41421 < √2 ∧ √2 < 1.41422 :=
  ⟨(Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Absolutna vrednost.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-absolutna
besedilo: »**Absolutna vrednost.** $r = \sqrt{(-2)^2 + 2^2} = \sqrt{8} = 2\sqrt{2} \approx 2{,}828$.« -/
theorem koraki_absolutna : ‖(-2 + 2 * I : ℂ)‖ = √((-2) ^ 2 + 2 ^ 2) ∧ √((-2) ^ 2 + 2 ^ 2) = √8 ∧ √8 = 2 * √2 ∧ |2 * √2 - 2.828| < 0.0005 := by
  refine ⟨?_, s8.1, s8.2, by rw [abs_lt]; constructor <;> linarith [s2m.1, s2m.2]⟩
  have := norm_add_mul_I (-2) 2
  push_cast at this; exact this

/-- Kvadrant.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-kvadrant
besedilo: »**Kvadrant.** Realni del je negativen, imaginarni pozitiven: drugi kvadrant.« -/
theorem koraki_kvadrant : (-2 + 2 * I : ℂ).re < 0 ∧ 0 < (-2 + 2 * I : ℂ).im := by constructor <;> simp

/-- pomozno -/
theorem k34 : Real.cos (3 * π / 4) = -(√2 / 2) ∧ Real.sin (3 * π / 4) = √2 / 2 := by
  constructor
  · rw [show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]
  · rw [show 3 * π / 4 = π - π / 4 by ring, Real.sin_pi_sub, Real.sin_pi_div_four]

/-- pomozno -/
theorem p34 : (-2 + 2 * I : ℂ) = (2 * √2 : ℝ) * cexp ((3 * π / 4 : ℝ) * I) := by
  rw [ex _ _ _ _ rfl k34.1 k34.2]; push_cast; linear_combination (1 - I) * s2c

/-- Argument 3π/4 = 135°.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-argument
besedilo: »**Argument.** $\cos\varphi = \frac{-2}{2\sqrt{2}} = -\frac{\sqrt{2}}{2}$, $\sin\varphi = \frac{\sqrt{2}}{2}$, torej $\varphi = \frac{3\pi}{4}$ (to je $135^\circ$).« -/
theorem koraki_argument : -2 / (2 * √2) = -(√2 / 2) ∧ 2 / (2 * √2) = √2 / 2 ∧ Real.cos (3 * π / 4) = -2 / (2 * √2) ∧
    Real.sin (3 * π / 4) = √2 / 2 ∧ arg (-2 + 2 * I) = 3 * π / 4 ∧ 135 * (π / 180) = 3 * π / 4 := by
  have h : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h0 : √2 ≠ 0 := by positivity
  have h1 : -2 / (2 * √2) = -(√2 / 2) := by field_simp; linarith
  refine ⟨h1, by field_simp; linarith, by rw [h1, k34.1], k34.2, ?_, by ring⟩
  exact ag _ (2 * √2) _ (by positivity) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ p34

/-- Polarna oblika.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-polarna
besedilo: »**Polarna oblika.** $z = 2\sqrt{2}\, e^{i3\pi/4}$.« -/
theorem koraki_polarna : (-2 + 2 * I : ℂ) = 2 * √2 * cexp (I * 3 * π / 4) := by
  rw [p34]; push_cast; ring_nf

/-- pomozno -/
theorem e3pi : cexp (I * 3 * π) = cexp (I * π) ∧ cexp (I * π) = -1 := by
  refine ⟨?_, by rw [mul_comm I, exp_pi_mul_I]⟩
  rw [show I * 3 * π = 2 * π * I + I * π by ring, exp_add, e2pi, one_mul]

/-- Potenca.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-potenca
besedilo: »**Potenca.** $z^4 = (2\sqrt{2})^4 e^{i \cdot 3\pi} = 64\, e^{i3\pi}$.« -/
theorem koraki_potenca : (-2 + 2 * I : ℂ) ^ 4 = (2 * √2 : ℂ) ^ 4 * cexp (I * 3 * π) ∧
    (2 * √2 : ℂ) ^ 4 * cexp (I * 3 * π) = 64 * cexp (I * 3 * π) := by
  constructor
  · rw [koraki_polarna, mul_pow, ← exp_nat_mul]; push_cast; ring_nf
  · rw [show (2 * √2 : ℂ) ^ 4 = 16 * ((√2 : ℂ) ^ 2) ^ 2 by ring, s2c]; norm_num

/-- pomozno -/
theorem m64 : (-2 + 2 * I : ℂ) ^ 2 = -(8 * I) ∧ (-2 + 2 * I : ℂ) ^ 4 = -64 := by
  have h : (-2 + 2 * I : ℂ) ^ 2 = -(8 * I) := by linear_combination 4 * I_sq
  refine ⟨h, ?_⟩
  rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, h]; linear_combination 64 * I_sq

/-- Poenostavitev.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-poenostavitev
besedilo: »**Poenostavitev.** $e^{i3\pi} = e^{i\pi} = -1$, ker se kot razlikuje za $2\pi$. Torej $z^4 = -64$.« -/
theorem koraki_poenostavitev : cexp (I * 3 * π) = cexp (I * π) ∧ cexp (I * π) = -1 ∧ 3 * π - π = 2 * π ∧ (-2 + 2 * I : ℂ) ^ 4 = -64 :=
  ⟨e3pi.1, e3pi.2, by ring, m64.2⟩

/-- Algebrski preizkus.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#koraki-preizkus
besedilo: »**Preizkus algebrsko.** $z^2 = (-2 + 2i)^2 = 4 - 8i + 4i^2 = -8i$, $z^4 = (-8i)^2 = 64i^2 = -64$.« -/
theorem koraki_preizkus : (-2 + 2 * I : ℂ) ^ 2 = 4 - 8 * I + 4 * I ^ 2 ∧ 4 - 8 * I + 4 * I ^ 2 = -(8 * I) ∧
    (-2 + 2 * I : ℂ) ^ 4 = (-(8 * I)) ^ 2 ∧ (-(8 * I)) ^ 2 = 64 * I ^ 2 ∧ 64 * I ^ 2 = -64 := by
  refine ⟨by ring, by linear_combination 4 * I_sq, ?_, by ring, by linear_combination 64 * I_sq⟩
  rw [m64.2]; linear_combination (-64) * I_sq

/-- ℂ kot urejeni pari ⟨a, b⟩: operaciji, obseg, ⟨a, 0⟩ = a, ⟨0, 1⟩ = i, i² = −1; ℂ ni urejen obseg.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#konstrukcija
besedilo: »**Konstrukcija $\mathbb{C}$.** Kompleksna števila lahko vpeljemo brez »skrivnostnega« $i$: so urejeni pari realnih števil $(a, b)$ z operacijama $(a, b) + (c, d) = (a + c, b + d)$ in $(a, b)(c, d) = (ac - bd, ad + bc)$. Preverimo lahko, da je to obseg; par $(a, 0)$ identificiramo z realnim številom $a$, par $(0, 1)$ pa označimo z $i$. Tedaj je $i^2 = (0, 1)(0, 1) = (-1, 0) = -1$. Obseg $\mathbb{C}$ ni urejen: v urejenem obsegu je vsak kvadrat nenegativen, zato bi bilo $-1 = i^2 \ge 0$, kar je protislovje.« -/
theorem konstrukcija (a b c d : ℝ) : (⟨a, b⟩ + ⟨c, d⟩ : ℂ) = ⟨a + c, b + d⟩ ∧ (⟨a, b⟩ * ⟨c, d⟩ : ℂ) = ⟨a * c - b * d, a * d + b * c⟩ ∧
    IsField ℂ ∧ (⟨a, 0⟩ : ℂ) = a ∧ (⟨0, 1⟩ : ℂ) = I ∧ I ^ 2 = (⟨0, 1⟩ * ⟨0, 1⟩ : ℂ) ∧ (⟨0, 1⟩ * ⟨0, 1⟩ : ℂ) = ⟨-1, 0⟩ ∧ (⟨-1, 0⟩ : ℂ) = -1 ∧
    (¬ ∃ o : LinearOrder ℂ, @IsStrictOrderedRing ℂ _ o.toPartialOrder) := by
  refine ⟨by apply Complex.ext <;> simp, by apply Complex.ext <;> simp, Field.toIsField ℂ, rfl, rfl, ?_,
    by apply Complex.ext <;> simp, by apply Complex.ext <;> simp, ?_⟩
  · rw [sq]; rfl
  · rintro ⟨o, h⟩
    let _ := o
    have h1 : (0 : ℂ) ≤ I ^ 2 := sq_nonneg I
    rw [I_sq] at h1
    exact absurd h1 (not_le.mpr neg_one_lt_zero)

/-- Trikotniška neenakost v ℂ z dokazom.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#trikotniska-kompleksna
besedilo: »**Trikotniška neenakost** velja tudi v $\mathbb{C}$: $|z + w| \le |z| + |w|$. Dokaz: $|z + w|^2 = (z + w)(\bar z + \bar w) = |z|^2 + |w|^2 + 2\operatorname{Re}(z\bar w) \le |z|^2 + |w|^2 + 2|z||w| = (|z| + |w|)^2$.« -/
theorem trikotniska_kompleksna (z w : ℂ) : ‖z + w‖ ≤ ‖z‖ + ‖w‖ ∧ ((‖z + w‖ ^ 2 : ℝ) : ℂ) = (z + w) * (conj z + conj w) ∧
    (z + w) * (conj z + conj w) = ((‖z‖ ^ 2 + ‖w‖ ^ 2 + 2 * (z * conj w).re : ℝ) : ℂ) ∧
    ‖z‖ ^ 2 + ‖w‖ ^ 2 + 2 * (z * conj w).re ≤ ‖z‖ ^ 2 + ‖w‖ ^ 2 + 2 * ‖z‖ * ‖w‖ ∧
    ‖z‖ ^ 2 + ‖w‖ ^ 2 + 2 * ‖z‖ * ‖w‖ = (‖z‖ + ‖w‖) ^ 2 := by
  have h1 : ((‖z + w‖ ^ 2 : ℝ) : ℂ) = (z + w) * (conj z + conj w) := by
    rw [← map_add, mul_conj, normSq_eq_norm_sq]
  refine ⟨norm_add_le z w, h1, ?_, ?_, by ring⟩
  · rw [← map_add, mul_conj, normSq_add, normSq_eq_norm_sq, normSq_eq_norm_sq]
  · have := re_le_norm (z * conj w)
    rw [norm_mul, norm_conj] at this
    linarith

/-- pomozno -/
theorem expvr (z : ℂ) : HasSum (fun n : ℕ => z ^ n / n.factorial) (cexp z) := by
  rw [exp_eq_exp_ℂ]; exact NormedSpace.expSeries_div_hasSum_exp z

/-- Vrsta za e^z; i^{2k} = (−1)^k, zato (iφ)^{2k} = (−1)^k φ^{2k} in (iφ)^{2k+1} = i(−1)^k φ^{2k+1}.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#euler-vrsta
besedilo: »**Utemeljitev Eulerjeve formule.** Eksponentno funkcijo za kompleksne argumente definiramo z vrsto $e^z = \sum_{n \ge 0} \frac{z^n}{n!}$. Vstavimo $z = i\varphi$ in ločimo sode in lihe potence; ker je $i^{2k} = (-1)^k$, dobimo« -/
theorem euler_vrsta : (∀ z : ℂ, HasSum (fun n : ℕ => z ^ n / n.factorial) (cexp z)) ∧ (∀ k : ℕ, I ^ (2 * k) = (-1) ^ k) ∧
    ∀ (φ : ℝ) (k : ℕ), (I * φ) ^ (2 * k) = (-1) ^ k * φ ^ (2 * k) ∧ (I * φ) ^ (2 * k + 1) = I * ((-1) ^ k * φ ^ (2 * k + 1)) := by
  have h : ∀ k : ℕ, I ^ (2 * k) = (-1) ^ k := fun k => by rw [pow_mul, I_sq]
  refine ⟨expvr, h, fun φ k => ⟨by rw [mul_pow, h], by rw [mul_pow, pow_succ, h]; ring⟩⟩

/-- Eulerjeva formula iz vrst za kosinus in sinus.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#euler-izpeljava
besedilo: »$$e^{i\varphi} = \sum_{k \ge 0} \frac{(-1)^k \varphi^{2k}}{(2k)!} + i\sum_{k \ge 0} \frac{(-1)^k \varphi^{2k+1}}{(2k + 1)!} = \cos\varphi + i\sin\varphi,$$« -/
theorem euler_izpeljava (φ : ℝ) : cexp (I * φ) = ((∑' k : ℕ, (-1) ^ k * φ ^ (2 * k) / (2 * k).factorial : ℝ) : ℂ) +
      I * ((∑' k : ℕ, (-1) ^ k * φ ^ (2 * k + 1) / (2 * k + 1).factorial : ℝ) : ℂ) ∧
    HasSum (fun k : ℕ => (-1) ^ k * φ ^ (2 * k) / (2 * k).factorial) (Real.cos φ) ∧
    HasSum (fun k : ℕ => (-1) ^ k * φ ^ (2 * k + 1) / (2 * k + 1).factorial) (Real.sin φ) ∧
    cexp (I * φ) = Real.cos φ + I * Real.sin φ := by
  have e : cexp (I * φ) = Real.cos φ + I * Real.sin φ := by rw [mul_comm I, ep, mul_comm I]
  refine ⟨?_, Real.hasSum_cos φ, Real.hasSum_sin φ, e⟩
  rw [(Real.hasSum_cos φ).tsum_eq, (Real.hasSum_sin φ).tsum_eq, e]

/-- e^{z+w} = e^z e^w, seštevanje argumentov in adicijska izreka.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#adicijska-izreka
besedilo: »Iz $e^{z + w} = e^z e^w$ sledi pravilo o seštevanju argumentov pri množenju, iz tega pa adicijska izreka za sinus in kosinus.« -/
theorem adicijska_izreka (z w : ℂ) (α β : ℝ) : cexp (z + w) = cexp z * cexp w ∧
    cexp ((α + β : ℝ) * I) = cexp (α * I) * cexp (β * I) ∧ Real.cos (α + β) = Real.cos α * Real.cos β - Real.sin α * Real.sin β ∧
    Real.sin (α + β) = Real.sin α * Real.cos β + Real.cos α * Real.sin β :=
  ⟨exp_add z w, by rw [← exp_add]; push_cast; ring_nf, Real.cos_add α β, Real.sin_add α β⟩

/-! ## Preveri se -/

/-- pomozno -/
theorem imod (n : ℕ) : (I ^ n = 1 ↔ n % 4 = 0) ∧ (I ^ n = I ↔ n % 4 = 1) ∧ (I ^ n = -I ↔ n % 4 = 3) := by
  rw [I_pow_eq_pow_mod]
  have : n % 4 < 4 := Nat.mod_lt _ (by norm_num)
  generalize n % 4 = m at *
  interval_cases m <;> simp [I_pow_three, Complex.ext_iff] <;> norm_num

/-- iⁿ = 1 natanko pri ostanku 0; 2026 ima ostanek 2.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-ostanek-nic
besedilo: »$i^n = 1$ velja pri ostanku $0$ pri deljenju s $4$; tu je ostanek $2$.« -/
theorem kviz_ostanek_nic (n : ℕ) : (I ^ n = 1 ↔ n % 4 = 0) ∧ 2026 % 4 = 2 := ⟨(imod n).1, by norm_num⟩

/-- iⁿ = i natanko pri ostanku 1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-ostanek-ena
besedilo: »$i^n = i$ velja pri ostanku $1$.« -/
theorem kviz_ostanek_ena (n : ℕ) : I ^ n = I ↔ n % 4 = 1 := (imod n).2.1

/-- iⁿ = −i natanko pri ostanku 3.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-ostanek-tri
besedilo: »$i^n = -i$ velja pri ostanku $3$.« -/
theorem kviz_ostanek_tri (n : ℕ) : I ^ n = -I ↔ n % 4 = 3 := (imod n).2.2

/-- i²⁰²⁶ = −1.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-potenca
besedilo: »Potence $i$ se ponavljajo s periodo $4$. Ker je $2026 = 4 \cdot 506 + 2$, je $i^{2026} = i^2 = -1$.« -/
theorem kviz_potenca : (∀ n : ℕ, I ^ (n + 4) = I ^ n) ∧ 2026 = 4 * 506 + 2 ∧ I ^ 2026 = I ^ 2 ∧ I ^ 2 = -1 := by
  refine ⟨potence_i.2.2.2.2, by norm_num, ?_, I_sq⟩
  rw [I_pow_eq_pow_mod]

/-- Absolutna vrednost ni a + b.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-vsota
besedilo: »To je $a + b$; modul je $\sqrt{a^2 + b^2}$.« -/
theorem kviz_vsota : (-5 : ℝ) + 12 = 7 ∧ ∀ a b : ℝ, ‖(a + b * I : ℂ)‖ = √(a ^ 2 + b ^ 2) := ⟨by norm_num, norm_add_mul_I⟩

/-- √119 = √(12² − 5²).
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-razlika
besedilo: »To je $\sqrt{12^2 - 5^2}$; kvadrata se seštejeta.« -/
theorem kviz_razlika : √119 = √(12 ^ 2 - 5 ^ 2) ∧ ‖(-5 + 12 * I : ℂ)‖ = √(12 ^ 2 + 5 ^ 2) := by
  refine ⟨by norm_num, ?_⟩
  rw [n13b, show (12 : ℝ) ^ 2 + 5 ^ 2 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- |−5 + 12i| = 13.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-modul
besedilo: »$|z| = \sqrt{(-5)^2 + 12^2} = \sqrt{25 + 144} = \sqrt{169} = 13$.« -/
theorem kviz_modul : ‖(-5 + 12 * I : ℂ)‖ = √((-5) ^ 2 + 12 ^ 2) ∧ √((-5) ^ 2 + 12 ^ 2) = √(25 + 144) ∧ √(25 + 144) = √169 ∧ √169 = 13 := by
  have h : √169 = 13 := by rw [show (169 : ℝ) = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h1 : √((-5) ^ 2 + 12 ^ 2) = √169 := by norm_num
  exact ⟨by rw [h1, h, n13b], by norm_num, by norm_num, h⟩

/-- −1 = e^{iπ}; π/2 je četrt obrata 2π.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-pi
besedilo: »To je $e^{i\pi}$; kot $\frac{\pi}{2}$ je le četrt obrata.« -/
theorem kviz_pi : cexp (I * π) = -1 ∧ π / 2 = 2 * π / 4 := ⟨e3pi.2, by ring⟩

/-- 1 = e⁰ = e^{2πi}.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-ena
besedilo: »To je $e^{0} = e^{2\pi i}$.« -/
theorem kviz_ena : cexp 0 = 1 ∧ cexp (2 * π * I) = 1 ∧ cexp 0 = cexp (2 * π * I) := ⟨exp_zero, e2pi, by rw [exp_zero, e2pi]⟩

/-- e^{iπ/2} = i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-euler
besedilo: »Po Eulerjevi formuli je $e^{i\pi/2} = \cos\frac{\pi}{2} + i\sin\frac{\pi}{2} = 0 + i \cdot 1 = i$.« -/
theorem kviz_euler : cexp (I * π / 2) = Real.cos (π / 2) + I * Real.sin (π / 2) ∧
    (Real.cos (π / 2) + I * Real.sin (π / 2) : ℂ) = 0 + I * 1 ∧ 0 + I * 1 = I := by
  have h : (Real.cos (π / 2) + I * Real.sin (π / 2) : ℂ) = 0 + I * 1 := by rw [Real.cos_pi_div_two, Real.sin_pi_div_two]; simp
  exact ⟨by rw [h, show I * π / 2 = π / 2 * I by ring, e2]; ring, h, by ring⟩

/-- Realna rešitev 2 ni edina.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-ni-edina
besedilo: »Realna rešitev $2$ ni edina.« -/
theorem kviz_ni_edina : (2 : ℂ) ^ 4 = 16 ∧ (-2 : ℂ) ^ 4 = 16 ∧ (2 * I) ^ 4 = 16 ∧ (2 : ℂ) ≠ -2 ∧ (2 : ℂ) ≠ 2 * I := by
  refine ⟨by norm_num, by norm_num, (z416 _).mpr (by tauto), by norm_num, fun h => ?_⟩
  have := congrArg Complex.re h
  simp at this

/-- Realni rešitvi sta natanko ±2; manjkata ±2i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-realni
besedilo: »To sta le realni rešitvi $\pm 2$; manjkata $\pm 2i$.« -/
theorem kviz_realni : (∀ x : ℝ, x ^ 4 = 16 ↔ x = 2 ∨ x = -2) ∧ (2 * I) ^ 4 = 16 ∧ (-(2 * I)) ^ 4 = 16 := by
  refine ⟨fun x => ⟨fun h => ?_, ?_⟩, (z416 _).mpr (by tauto), (z416 _).mpr (by tauto)⟩
  · have : (x - 2) * (x + 2) = 0 := by nlinarith [sq_nonneg x]
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- zⁿ = w ≠ 0 ima n različnih rešitev; pri z⁴ = 16 so to 2, 2i, −2, −2i.
trditev: UNI-ULFKKT-MAT/realna-in-kompleksna-stevila#kviz-stevilo
besedilo: »Enačba $z^n = w$ z $w \neq 0$ ima $n$ različnih rešitev; tu so to $2$, $2i$, $-2$ in $-2i$.« -/
theorem kviz_stevilo : (∀ w : ℂ, w ≠ 0 → ∀ n : ℕ, 0 < n → {z : ℂ | z ^ n = w}.ncard = n) ∧
    ∀ z : ℂ, z ^ 4 = 16 ↔ z = 2 ∨ z = 2 * I ∨ z = -2 ∨ z = -(2 * I) := ⟨nres, z416⟩

example := kviz_stevilo.1 1 one_ne_zero 3 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_MAT.RealnaInKompleksnaStevila
