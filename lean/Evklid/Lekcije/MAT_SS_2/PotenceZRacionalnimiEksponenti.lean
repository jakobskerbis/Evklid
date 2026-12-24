/-
vir: content/lessons/MAT-SS-2/potence-z-racionalnimi-eksponenti.md
sha256: 521e001abcbe9fdace1747aa13fad20145c7af77530537f68362d4218b3ed3e7
Model: »ⁿ√a = b« pomeni `JeKoren n a b`: b ≥ 0 in bⁿ = a (n ≥ 1; tak b je en sam, `jeKoren_iff`). Enote (kg, kcal, cm) so izpuščene.
Ni v Leanu: zgodovina (Wallis, Newton) in uvodne zgodbe; besedila nalog, vprašanja, ponujeni odgovori in navodila; uvodni
stavki pred obrazci (»Za a, b ≠ 0 … velja:«; pogoji so v izrekih); seznam simbolov; besedne utemeljitve (»obe obliki dasta isto
število« je dokazano kot enakost, ne pa razlaga, zakaj je računanje na pamet lažje); trditev »zapis (−27)^(1/3) ni definiran«: v Leanu je potenca z negativno osnovo
definirana drugače (x^y = exp(log|x|·y)·cos(yπ)), zato je dokazano le, da bi zapisa 1/3 in 2/6 dala
različna korena (−2 in 2); trditev »za vsoto √a + ∛a ni pravila« je dokazana kot: noben eksponent c ne
da a^(1/2) + a^(1/3) = a^c za vse a > 0; opis grafov (»upogiba navzdol«, »raste vedno hitreje« je dokazano kot
stroga konkavnost/konveksnost), simulacija; analogija s klikom kot pojav (dokazan je račun s faktorji); točkovanje;
veterinarski/medicinski modeli kot modeli (dokazani so le računi).
Dogovori Leana: x^y je `Real.rpow`; ⁿ√a je zapisan kot a^(1/n) in dokazano je, da je to edino
nenegativno število z n-to potenco a (`koren_enolicen`). Pravila za racionalne r, s so dokazana kar za
vse realne r, s (močnejša trditev). »≈ v« pomeni, da število leži v intervalu pol enote zadnjega mesta
okoli v (dokazani sta obe meji).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.PotenceZRacionalnimiEksponenti

/-! ## Pomožne trditve -/

/-- Pomožno (za vse približke): če je e·q = p in aᵠ < yᵖ < bᵠ (y > 0, a, b ≥ 0), potem leži y^e
med a in b, ker je (y^e)^q = y^p (a < 0 je trivialno).
pomozno -/
theorem koren_med {y a b e : ℝ} {p : ℤ} {q : ℕ} (hy : 0 < y)
    (hb : 0 ≤ b) (he : e * q = p) (h1 : a ^ q < y ^ p) (h2 : y ^ p < b ^ q) :
    a < y ^ e ∧ y ^ e < b := by
  have hz0 : 0 ≤ y ^ e := Real.rpow_nonneg hy.le e
  have hz : (y ^ e) ^ q = y ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, he, Real.rpow_intCast]
  constructor
  · by_contra h
    have := pow_le_pow_left₀ hz0 (not_lt.mp h) q
    linarith
  · by_contra h
    have := pow_le_pow_left₀ hb (not_lt.mp h) q
    linarith
/-- Predpostavke trditve `koren_med` se dajo izpolniti (y = 4, e = 1/2, p = 1, q = 2, a = 1, b = 3; a ≥ 0 ni pogoj). -/
example : (0 : ℝ) < 4 ∧ (0 : ℝ) ≤ 3 ∧ (1 / 2 : ℝ) * ((2 : ℕ) : ℝ) = ((1 : ℤ) : ℝ)
    ∧ (1 : ℝ) ^ 2 < (4 : ℝ) ^ (1 : ℤ) ∧ (4 : ℝ) ^ (1 : ℤ) < 3 ^ 2 := by norm_num

/-- Razlaga 3 in 4: n-ti koren. Za a ≥ 0, b ≥ 0 in n ≥ 1 je bⁿ = a natanko tedaj, ko je b = a^(1/n);
a^(1/n) je torej edino nenegativno število, katerega n-ta potenca je a, to je ⁿ√a.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#koren-enolicen
besedilo: »Število $a^{\frac{1}{2}}$ je torej število, katerega kvadrat je $a$. To je ravno $\sqrt{a}$. Enako velja za $n$-ti koren: ker mora biti $\left(a^{\frac{1}{n}}\right)^n = a$, je $a^{\frac{1}{n}} = \sqrt[n]{a}$.« -/
theorem koren_enolicen {a b : ℝ} {n : ℕ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hn : n ≠ 0) :
    b ^ n = a ↔ b = a ^ ((1 : ℝ) / n) := by
  constructor
  · intro h
    rw [← h, one_div, Real.pow_rpow_inv_natCast hb hn]
  · intro h
    rw [h, one_div, Real.rpow_inv_natCast_pow ha hn]
/-- n-ti koren kot lastnost: b je n-ti koren števila a, če je b ≥ 0 in bⁿ = a.
pomozno -/
def JeKoren (n : ℕ) (a b : ℝ) : Prop := 0 ≤ b ∧ b ^ n = a

/-- Pomožno: za a ≥ 0 in n ≥ 1 je n-ti koren en sam, to je a^(1/n).
pomozno -/
theorem jeKoren_iff {a b : ℝ} {n : ℕ} (ha : 0 ≤ a) (hn : n ≠ 0) : JeKoren n a b ↔ b = a ^ ((1 : ℝ) / n) :=
  ⟨fun h => (koren_enolicen ha h.1 hn).mp h.2, fun h => by
    have hb : 0 ≤ b := h ▸ Real.rpow_nonneg ha _
    exact ⟨hb, (koren_enolicen ha hb hn).mpr h⟩⟩
example := jeKoren_iff (a := 16) (b := 2) (n := 4) (by norm_num) (by norm_num)

/-- Pomožno: za a > 0, celo m in n ≥ 1 je a^(m/n) n-ti koren števila aᵐ.
pomozno -/
theorem koren_potence {a : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : n ≠ 0) : JeKoren n (a ^ m) (a ^ ((m : ℝ) / n)) := by
  refine ⟨Real.rpow_nonneg ha.le _, ?_⟩
  rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le, div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr hn), Real.rpow_intCast]
example := koren_potence (a := 8) (by norm_num) 2 (n := 3) (by norm_num)
/-- Predpostavke trditve `koren_enolicen` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 16 ∧ (0 : ℝ) ≤ 2 ∧ (4 : ℕ) ≠ 0 := by norm_num
  koren_enolicen (ha := w.1) (hb := w.2.1) (hn := w.2.2)

/-! ## Razlaga 1: lestev potenc -/

/-- Pomožno: ∜16 = 2.
pomozno -/
theorem k16_4 : (16 : ℝ) ^ (1 / 4 : ℝ) = 2 := by
  rw [show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Razlaga 1: 16¹ = 16, 16⁰ = 1, 16¹ = 16⁰ · 16; štirje enaki koraki s faktorjem q > 0 dajo 16 natanko pri q = 2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#lestev-faktor
besedilo: »**1. Lestev potenc.** Število $16$ je $16^1$, število $1$ pa $16^0$. Od eksponenta $0$ do eksponenta $1$ se vrednost pomnoži s $16$. Razdelimo to pot na štiri enake korake, pri katerih vsak korak vrednost pomnoži z istim faktorjem. Ker je $2 \cdot 2 \cdot 2 \cdot 2 = 16$, je ta faktor $2$:« -/
theorem lestev_faktor : (16 : ℝ) ^ (1 : ℝ) = 16 ∧ (16 : ℝ) ^ (0 : ℝ) = 1 ∧ (16 : ℝ) ^ (1 : ℝ) = (16 : ℝ) ^ (0 : ℝ) * 16 ∧
    (2 : ℝ) * 2 * 2 * 2 = 16 ∧ ∀ q : ℝ, 0 < q → ((16 : ℝ) ^ (0 : ℝ) * q * q * q * q = (16 : ℝ) ^ (1 : ℝ) ↔ q = 2) := by
  refine ⟨Real.rpow_one _, Real.rpow_zero _, by rw [Real.rpow_one, Real.rpow_zero]; norm_num, by norm_num, fun q hq => ?_⟩
  rw [Real.rpow_one, Real.rpow_zero]
  refine ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩
  exact (pow_left_inj₀ hq.le (by norm_num) (by norm_num : (4 : ℕ) ≠ 0)).mp (by linear_combination h)
example := (lestev_faktor.2.2.2.2) 2 (by norm_num)

/-- Razlaga 1, tabela: 16⁰ = 1, 16^(1/4) = 2, 16^(1/2) = 4, 16^(3/4) = 8, 16¹ = 16; na sredini je
4 = √16.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#lestev
besedilo: »| $0$ | $16^0$ | $1$ | | $\frac{1}{4}$ | $16^{\frac{1}{4}}$ | $2$ | | $\frac{1}{2}$ | $16^{\frac{1}{2}}$ | $4$ | | $\frac{3}{4}$ | $16^{\frac{3}{4}}$ | $8$ | | $1$ | $16^1$ | $16$ |« -/
theorem lestev :
    (16 : ℝ) ^ (0 : ℝ) = 1 ∧ (16 : ℝ) ^ (1 / 4 : ℝ) = 2 ∧ (16 : ℝ) ^ (1 / 2 : ℝ) = 4 ∧
    (16 : ℝ) ^ (3 / 4 : ℝ) = 8 ∧ (16 : ℝ) ^ (1 : ℝ) = 16 ∧ Real.sqrt 16 = 4 := by
  refine ⟨by norm_num, k16_4, ?_, ?_, by norm_num, ?_⟩
  · rw [show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Razlaga 1: eksponent zraste za 1/4, vrednost se podvoji: 16^(r + 1/4) = 16^r · 2 za vsak r.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#lestev-korak
besedilo: »Eksponent raste za $\frac{1}{4}$, vrednost pa se vsakič podvoji.« -/
theorem lestev_korak (r : ℝ) : (16 : ℝ) ^ (r + 1 / 4) = (16 : ℝ) ^ r * 2 := by
  rw [Real.rpow_add (by norm_num), k16_4]

/-- Razlaga 1, premisli: 16^(5/4) = 16 · 2 = 32 in 16^(−1/4) = 1/2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#lestev-naprej
besedilo: »Korak navzgor pomnoži z $2$: $16^{\frac{5}{4}} = 16 \cdot 2 = 32$. Korak navzdol od $16^0 = 1$ deli z $2$: $16^{-\frac{1}{4}} = \frac{1}{2}$.« -/
theorem lestev_naprej : (16 : ℝ) ^ (5 / 4 : ℝ) = 16 * 2 ∧ (16 : ℝ) * 2 = 32 ∧
    (16 : ℝ) ^ (-1 / 4 : ℝ) = 1 / 2 := by
  refine ⟨?_, by norm_num, ?_⟩
  · rw [show (5 / 4 : ℝ) = 1 + 1 / 4 by norm_num, Real.rpow_add (by norm_num), k16_4,
      Real.rpow_one]
  · rw [show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num [Real.rpow_neg]

/-! ## Razlaga 2: pravila za cele eksponente -/

/-- Razlaga 2: za a ≠ 0 in cela m, n velja aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ : aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ,
(a·b)ⁿ = aⁿ·bⁿ, a⁰ = 1 in a⁻ⁿ = 1/aⁿ (pravila brez a ≠ 0 veljajo za vsak a, b).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravila-cela
besedilo: »$$a^m \cdot a^n = a^{m+n}, \qquad a^m : a^n = a^{m-n}, \qquad \left(a^m\right)^n = a^{m \cdot n},$$ $$(a \cdot b)^n = a^n \cdot b^n, \qquad a^0 = 1, \qquad a^{-n} = \frac{1}{a^n}.$$« -/
theorem pravila_cela (a b : ℝ) (ha : a ≠ 0) (m n : ℤ) :
    a ^ m * a ^ n = a ^ (m + n) ∧ a ^ m / a ^ n = a ^ (m - n) ∧ (a ^ m) ^ n = a ^ (m * n) ∧
    (a * b) ^ n = a ^ n * b ^ n ∧ a ^ (0 : ℤ) = 1 ∧ a ^ (-n) = 1 / a ^ n :=
  ⟨(zpow_add₀ ha m n).symm, (zpow_sub₀ ha m n).symm, (zpow_mul a m n).symm, mul_zpow a b n,
    zpow_zero a, by rw [zpow_neg, one_div]⟩
/-- Razlaga 2, prva vrstica pravil: za a ≠ 0 in cela m, n.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravila-cela-1
besedilo: »$$a^m \cdot a^n = a^{m+n}, \qquad a^m : a^n = a^{m-n}, \qquad \left(a^m\right)^n = a^{m \cdot n},$$« -/
theorem pravila_cela_1 (a : ℝ) (ha : a ≠ 0) (m n : ℤ) :
    a ^ m * a ^ n = a ^ (m + n) ∧ a ^ m / a ^ n = a ^ (m - n) ∧ (a ^ m) ^ n = a ^ (m * n) :=
  have h := pravila_cela a 1 ha m n
  ⟨h.1, h.2.1, h.2.2.1⟩
example := pravila_cela_1 (-2) (by norm_num) 3 (-1)

/-- Razlaga 2, druga vrstica pravil: za a, b ≠ 0 in celo n.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravila-cela-2
besedilo: »$$(a \cdot b)^n = a^n \cdot b^n, \qquad a^0 = 1, \qquad a^{-n} = \frac{1}{a^n}.$$« -/
theorem pravila_cela_2 (a b : ℝ) (ha : a ≠ 0) (_hb : b ≠ 0) (n : ℤ) :
    (a * b) ^ n = a ^ n * b ^ n ∧ a ^ (0 : ℤ) = 1 ∧ a ^ (-n) = 1 / a ^ n :=
  (pravila_cela a b ha 0 n).2.2.2
example := pravila_cela_2 (-2) 3 (by norm_num) (by norm_num) 2
/-- Predpostavke trditve `pravila_cela` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) ≠ 0 := by norm_num
  pravila_cela (ha := w)

/-! ## Razlaga 3: a^(1/2) = √a -/

/-- Razlaga 3: (a^(1/2))² = a^(1/2·2) = a¹ = a, zato je a^(1/2) = √a (a ≥ 0).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#polovica
besedilo: »$$\left(a^{\frac{1}{2}}\right)^2 = a^{\frac{1}{2} \cdot 2} = a^1 = a.$$« -/
theorem polovica (a : ℝ) (ha : 0 ≤ a) :
    (a ^ (1 / 2 : ℝ)) ^ 2 = a ^ ((1 / 2 : ℝ) * 2) ∧ a ^ ((1 / 2 : ℝ) * 2) = a ^ (1 : ℝ) ∧
    a ^ (1 : ℝ) = a ∧ a ^ (1 / 2 : ℝ) = Real.sqrt a := by
  refine ⟨?_, by norm_num, Real.rpow_one a, (Real.sqrt_eq_rpow a).symm⟩
  rw [← Real.rpow_natCast, ← Real.rpow_mul ha]; norm_num
/-- Predpostavke trditve `polovica` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 9 := by norm_num
  polovica (ha := w)

/-- Razlaga 3: (a^(1/n))ⁿ = a za a ≥ 0, n ≥ 1.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#n-ti-koren
besedilo: »Enako velja za $n$-ti koren: ker mora biti $\left(a^{\frac{1}{n}}\right)^n = a$, je $a^{\frac{1}{n}} = \sqrt[n]{a}$.« -/
theorem n_ti_koren (a : ℝ) (ha : 0 ≤ a) (n : ℕ) (hn : n ≠ 0) : (a ^ ((1 : ℝ) / n)) ^ n = a := by
  rw [one_div, Real.rpow_inv_natCast_pow ha hn]
/-- Predpostavke trditve `n_ti_koren` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 8 ∧ (3 : ℕ) ≠ 0 := by norm_num
  n_ti_koren (ha := w.1) (hn := w.2)

/-! ## Razlaga 4: definicija -/

/-- Razlaga 4 (definicija): za a > 0, celo m in naravno n je a^(m/n) = ⁿ√(aᵐ) = (ⁿ√a)ᵐ
(ⁿ√ zapisan kot ^(1/n)); velja za vsak n ≥ 1, ne le n ≥ 2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#definicija
besedilo: »Naj bo $a > 0$, $m$ celo število in $n$ naravno število ($n \ge 2$). Potem je $$a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m.$$« -/
theorem definicija (a : ℝ) (ha : 0 < a) (m : ℤ) (n : ℕ) (hn : n ≠ 0) :
    a ^ ((m : ℝ) / n) = (a ^ m) ^ ((1 : ℝ) / n) ∧ a ^ ((m : ℝ) / n) = (a ^ ((1 : ℝ) / n)) ^ m := by
  have _hn := hn
  constructor
  · rw [← Real.rpow_intCast, ← Real.rpow_mul ha.le]; congr 1; ring
  · rw [← Real.rpow_intCast, ← Real.rpow_mul ha.le]; congr 1; ring
/-- Predpostavke trditve `definicija` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 8 ∧ (3 : ℕ) ≠ 0 := by norm_num
  definicija (ha := w.1) (hn := w.2)

/-- Razlaga 4, Povzetek in Ponovitev: za a > 0, celo m in n ≥ 2 je a^(m/n) edini n-ti koren števila aᵐ in hkrati m-ta potenca
edinega n-tega korena števila a.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#definicija-koren
besedilo: »a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m« -/
theorem definicija_koren {a : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : 2 ≤ n) :
    (∀ b : ℝ, JeKoren n (a ^ m) b ↔ b = a ^ ((m : ℝ) / n)) ∧ ∀ c : ℝ, JeKoren n a c → a ^ ((m : ℝ) / n) = c ^ m := by
  have h0 : n ≠ 0 := by omega
  refine ⟨fun b => ?_, fun c hc => ?_⟩
  · rw [jeKoren_iff (zpow_pos ha m).le h0, (definicija a ha m n h0).1]
  · rw [(jeKoren_iff ha.le h0).mp hc, (definicija a ha m n h0).2]
example := ((definicija_koren (a := 8) (by norm_num) 2 (n := 3) (by norm_num)).2) 2 ⟨by norm_num, by norm_num⟩

/-- Pomožno: ∛8 = 2.
pomozno -/
theorem k8_3 : (8 : ℝ) ^ (1 / 3 : ℝ) = 2 := by
  rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Razlaga 4: 8^(2/3) = (∛8)² = 2² = 4.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#osem-dve-tretjini
besedilo: »$8^{\frac{2}{3}} = \left(\sqrt[3]{8}\right)^2 = 2^2 = 4$« -/
theorem osem_dve_tretjini : (8 : ℝ) ^ (2 / 3 : ℝ) = 4 := by
  calc (8 : ℝ) ^ (2 / 3 : ℝ) = ((8 : ℝ) ^ (1 / 3 : ℝ)) ^ 2 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    _ = 2 ^ 2 := by rw [k8_3]
    _ = 4 := by norm_num

/-- Razlaga 4: za osnovo 0 in pozitiven eksponent je 0^(m/n) = 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#nic-osnova
besedilo: »Za osnovo $0$ in pozitiven eksponent je $0^{\frac{m}{n}} = 0$.« -/
theorem nic_osnova (r : ℝ) (hr : 0 < r) : (0 : ℝ) ^ r = 0 := Real.zero_rpow hr.ne'
/-- Predpostavke trditve `nic_osnova` se dajo izpolniti (r = 2/3). -/
example : (0 : ℝ) < 2 / 3 := by norm_num
/-- Predpostavke trditve `nic_osnova` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 / 3 := by norm_num
  nic_osnova (hr := w)

/-- Razlaga 4, premisli: 0,25^(1/2) = √0,25 = 0,5, kar je več od 0,25 (0,5·0,5 = 0,25 < 0,5).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#cetrtina
besedilo: »Večje: $0{,}25^{\frac{1}{2}} = \sqrt{0{,}25} = 0{,}5$. Pri osnovi med $0$ in $1$ koren število poveča, ker je $0{,}5 \cdot 0{,}5 = 0{,}25$ manj od $0{,}5$.« -/
theorem cetrtina : (0.25 : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt 0.25 ∧ Real.sqrt 0.25 = 0.5 ∧
    (0.25 : ℝ) < 0.5 ∧ (0.5 : ℝ) * 0.5 = 0.25 := by
  refine ⟨(Real.sqrt_eq_rpow _).symm, ?_, by norm_num, by norm_num⟩
  rw [show (0.25 : ℝ) = 0.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Razlaga 5: negativni eksponent -/

/-- Razlaga 5: a^(−r) = 1/a^r (a > 0), torej tudi a^(−m/n) = 1/a^(m/n).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#negativni
besedilo: »$$a^{-\frac{m}{n}} = \frac{1}{a^{\frac{m}{n}}}.$$« -/
theorem negativni (a : ℝ) (ha : 0 < a) (r : ℝ) : a ^ (-r) = 1 / a ^ r := by
  rw [Real.rpow_neg ha.le, inv_eq_one_div]
/-- Predpostavke trditve `negativni` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 25 := by norm_num
  negativni (ha := w)

/-- Razlaga 5: 25^(−1/2) = 1/√25 = 1/5.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#petindvajset
besedilo: »$25^{-\frac{1}{2}} = \dfrac{1}{\sqrt{25}} = \dfrac{1}{5}$« -/
theorem petindvajset : (25 : ℝ) ^ (-1 / 2 : ℝ) = 1 / 5 := by
  calc (25 : ℝ) ^ (-1 / 2 : ℝ) = 1 / (25 : ℝ) ^ (1 / 2 : ℝ) := by
        rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div]
    _ = 1 / Real.sqrt 25 := by rw [Real.sqrt_eq_rpow]
    _ = 1 / 5 := by rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Razlaga 6: zakaj a > 0 -/

/-- Razlaga 6 in ustno vprašanje 2: 1/3 = 2/6, a edini realni kubični koren števila −8 je −2, edini
nenegativni šesti koren števila (−8)² = 64 pa je 2; zapisa bi torej dala različni vrednosti.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#negativna-osnova
besedilo: »Za negativno osnovo pa bi dobili protislovje: po prvem zapisu bi bilo $(-8)^{\frac{1}{3}} = \sqrt[3]{-8} = -2$, po drugem pa $(-8)^{\frac{2}{6}} = \sqrt[6]{(-8)^2} = \sqrt[6]{64} = 2$.« -/
theorem negativna_osnova : (1 / 3 : ℝ) = 2 / 6 ∧ (∀ x : ℝ, x ^ 3 = -8 ↔ x = -2) ∧
    (-8 : ℝ) ^ 2 = 64 ∧ (∀ x : ℝ, 0 ≤ x → (x ^ 6 = (-8) ^ 2 ↔ x = 2)) := by
  refine ⟨by norm_num, fun x => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num,
    fun x hx => ?_⟩
  · have e : (x + 2) * ((x - 1) ^ 2 + 3) = x ^ 3 + 8 := by ring
    have h0 : (x + 2) * ((x - 1) ^ 2 + 3) = 0 := by rw [e, h]; norm_num
    rcases mul_eq_zero.mp h0 with h1 | h1
    · linarith
    · have := sq_nonneg (x - 1); linarith
  · rw [show ((-8 : ℝ)) ^ 2 = 2 ^ 6 by norm_num]
    exact pow_left_inj₀ hx (by norm_num) (by norm_num)
example := (negativna_osnova.2.2.2) 2 (by norm_num)

/-- Pogoste napake (negativna osnova) in Ponovitev: ∛(−27) = −3, tj. −3 je edino realno število,
katerega kub je −27.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kubicni-koren-m27
besedilo: »Kadar potrebuješ kubični koren negativnega števila, ga piši s korenom: $\sqrt[3]{-27} = -3$.« -/
theorem kubicni_koren_m27 (x : ℝ) : x ^ 3 = -27 ↔ x = -3 := by
  constructor
  · intro h
    have e : (x + 3) * ((x - 3 / 2) ^ 2 + 27 / 4) = x ^ 3 + 27 := by ring
    have h0 : (x + 3) * ((x - 3 / 2) ^ 2 + 27 / 4) = 0 := by rw [e, h]; norm_num
    rcases mul_eq_zero.mp h0 with h1 | h1
    · linarith
    · have := sq_nonneg (x - 3 / 2); linarith
  · intro h; rw [h]; norm_num

/-! ## Razlaga 7: pravila za racionalne eksponente -/

/-- Razlaga 7 (in Povzetek): za a, b > 0 velja a^r·a^s = a^(r+s), a^r : a^s = a^(r−s),
(a^r)^s = a^(r·s), (a·b)^r = a^r·b^r in (a/b)^r = a^r/b^r (dokazano za vse realne r, s).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravila
besedilo: »$$(a^r)^s = a^{rs}, \quad (ab)^r = a^r b^r$$« -/
theorem pravila (a b r s : ℝ) (ha : 0 < a) (hb : 0 < b) :
    a ^ r * a ^ s = a ^ (r + s) ∧ a ^ r / a ^ s = a ^ (r - s) ∧ (a ^ r) ^ s = a ^ (r * s) ∧
    (a * b) ^ r = a ^ r * b ^ r ∧ (a / b) ^ r = a ^ r / b ^ r :=
  ⟨(Real.rpow_add ha r s).symm, (Real.rpow_sub ha r s).symm, (Real.rpow_mul ha.le r s).symm,
    Real.mul_rpow ha.le hb.le, Real.div_rpow ha.le hb.le r⟩
/-- Predpostavke trditve `pravila` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 8 ∧ (0 : ℝ) < 27 := by norm_num
  pravila (ha := w.1) (hb := w.2)

/-- Pomožno: ∛27 = 3.
pomozno -/
theorem k27_3 : (27 : ℝ) ^ (1 / 3 : ℝ) = 3 := by
  rw [show (27 : ℝ) = 3 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Pomožno: √4 = 4^(1/2) = 2.
pomozno -/
theorem k4_2 : (4 : ℝ) ^ (1 / 2 : ℝ) = 2 := by
  rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Razlaga 7, primeri v tabeli (a > 0, x ≥ 0): a^(1/2)·a^(1/3) = a^(5/6), a^(3/4) : a^(1/4) = a^(1/2),
(a^(2/3))^(3/4) = a^(1/2), (4x)^(1/2) = 2x^(1/2), (8/27)^(1/3) = 2/3.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravila-primeri
besedilo: »$a^{\frac{1}{2}} \cdot a^{\frac{1}{3}} = a^{\frac{5}{6}}$ |« -/
theorem pravila_primeri (a x : ℝ) (ha : 0 < a) (hx : 0 ≤ x) :
    a ^ (1 / 2 : ℝ) * a ^ (1 / 3 : ℝ) = a ^ (5 / 6 : ℝ) ∧
    a ^ (3 / 4 : ℝ) / a ^ (1 / 4 : ℝ) = a ^ (1 / 2 : ℝ) ∧
    (a ^ (2 / 3 : ℝ)) ^ (3 / 4 : ℝ) = a ^ (1 / 2 : ℝ) ∧
    (4 * x) ^ (1 / 2 : ℝ) = 2 * x ^ (1 / 2 : ℝ) ∧
    ((8 : ℝ) / 27) ^ (1 / 3 : ℝ) = 2 / 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [← Real.rpow_add ha]; norm_num
  · rw [← Real.rpow_sub ha]; norm_num
  · rw [← Real.rpow_mul ha.le]; norm_num
  · rw [Real.mul_rpow (by norm_num) hx, k4_2]
  · rw [Real.div_rpow (by norm_num) (by norm_num), k8_3, k27_3]
/-- Razlaga 7, tabela, produkt: a^r · a^s = a^(r+s) za a > 0; zgled a^(1/2) · a^(1/3) = a^(5/6).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vrstica-produkt
besedilo: »| $a^r \cdot a^s = a^{r+s}$ | $a^{\frac{1}{2}} \cdot a^{\frac{1}{3}} = a^{\frac{5}{6}}$ |« -/
theorem vrstica_produkt (a : ℝ) (ha : 0 < a) : (∀ r s : ℝ, a ^ r * a ^ s = a ^ (r + s)) ∧
    a ^ (1 / 2 : ℝ) * a ^ (1 / 3 : ℝ) = a ^ (5 / 6 : ℝ) :=
  ⟨fun r s => (pravila a a r s ha ha).1, (pravila_primeri a 1 ha (by norm_num)).1⟩
example := vrstica_produkt 64 (by norm_num)

/-- Razlaga 7, tabela, količnik: a^r : a^s = a^(r−s) za a > 0; zgled a^(3/4) : a^(1/4) = a^(1/2).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vrstica-kolicnik
besedilo: »| $a^r : a^s = a^{r-s}$ | $a^{\frac{3}{4}} : a^{\frac{1}{4}} = a^{\frac{1}{2}}$ |« -/
theorem vrstica_kolicnik (a : ℝ) (ha : 0 < a) : (∀ r s : ℝ, a ^ r / a ^ s = a ^ (r - s)) ∧
    a ^ (3 / 4 : ℝ) / a ^ (1 / 4 : ℝ) = a ^ (1 / 2 : ℝ) :=
  ⟨fun r s => (pravila a a r s ha ha).2.1, (pravila_primeri a 1 ha (by norm_num)).2.1⟩
example := vrstica_kolicnik 16 (by norm_num)

/-- Razlaga 7, tabela, potenca potence: (a^r)^s = a^(r·s) za a > 0; zgled (a^(2/3))^(3/4) = a^(1/2).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vrstica-potenca
besedilo: »| $\left(a^r\right)^s = a^{r \cdot s}$ | $\left(a^{\frac{2}{3}}\right)^{\frac{3}{4}} = a^{\frac{1}{2}}$ |« -/
theorem vrstica_potenca (a : ℝ) (ha : 0 < a) : (∀ r s : ℝ, (a ^ r) ^ s = a ^ (r * s)) ∧
    (a ^ (2 / 3 : ℝ)) ^ (3 / 4 : ℝ) = a ^ (1 / 2 : ℝ) :=
  ⟨fun r s => (pravila a a r s ha ha).2.2.1, (pravila_primeri a 1 ha (by norm_num)).2.2.1⟩
example := vrstica_potenca 9 (by norm_num)

/-- Razlaga 7, tabela, potenca produkta: (a·b)^r = a^r · b^r za a, b > 0; zgled (4x)^(1/2) = 2x^(1/2) za x > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vrstica-potenca-produkta
besedilo: »| $(a \cdot b)^r = a^r \cdot b^r$ | $(4x)^{\frac{1}{2}} = 2x^{\frac{1}{2}}$ |« -/
theorem vrstica_potenca_produkta (a b x : ℝ) (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) :
    (∀ r : ℝ, (a * b) ^ r = a ^ r * b ^ r) ∧ (4 * x) ^ (1 / 2 : ℝ) = 2 * x ^ (1 / 2 : ℝ) :=
  ⟨fun r => (pravila a b r r ha hb).2.2.2.1, (pravila_primeri a x ha hx.le).2.2.2.1⟩
example := vrstica_potenca_produkta 4 9 9 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7, tabela, potenca količnika: (a/b)^r = a^r/b^r za a, b > 0; zgled (8/27)^(1/3) = 2/3.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vrstica-potenca-kolicnika
besedilo: »| $\left(\dfrac{a}{b}\right)^r = \dfrac{a^r}{b^r}$ | $\left(\dfrac{8}{27}\right)^{\frac{1}{3}} = \dfrac{2}{3}$ |« -/
theorem vrstica_potenca_kolicnika (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (∀ r : ℝ, (a / b) ^ r = a ^ r / b ^ r) ∧ ((8 : ℝ) / 27) ^ (1 / 3 : ℝ) = 2 / 3 :=
  ⟨fun r => (pravila a b r r ha hb).2.2.2.2, (pravila_primeri a 1 ha (by norm_num)).2.2.2.2⟩
example := vrstica_potenca_kolicnika 4 9 (by norm_num) (by norm_num)
/-- Predpostavke trditve `pravila_primeri` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 ∧ (0 : ℝ) ≤ 9 := by norm_num
  pravila_primeri (ha := w.1) (hx := w.2)

/-! ## Razlaga 8: koreni kot potence -/

/-- Razlaga 8: ᵐ√(ⁿ√a) = (a^(1/n))^(1/m) = a^(1/(mn)) = ᵐⁿ√a (a ≥ 0, m, n ≥ 1).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#koren-korena
besedilo: »$\sqrt[m]{\sqrt[n]{a}} = \left(a^{\frac{1}{n}}\right)^{\frac{1}{m}} = a^{\frac{1}{mn}} = \sqrt[mn]{a}$« -/
theorem koren_korena (a : ℝ) (ha : 0 ≤ a) (m n : ℕ) (hm : m ≠ 0) (hn : n ≠ 0) :
    (a ^ ((1 : ℝ) / n)) ^ ((1 : ℝ) / m) = a ^ ((1 : ℝ) / (m * n)) := by
  have _h := And.intro hm hn
  rw [← Real.rpow_mul ha]; congr 1; ring
/-- Predpostavke trditve `koren_korena` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 64 ∧ (2 : ℕ) ≠ 0 ∧ (3 : ℕ) ≠ 0 := by norm_num
  koren_korena (ha := w.1) (hm := w.2.1) (hn := w.2.2)

/-- Razlaga 8: √a·∛a = a^(1/2 + 1/3) = a^(5/6) = ⁶√(a⁵) (a > 0).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#razlicne-stopnje
besedilo: »$\sqrt{a} \cdot \sqrt[3]{a} = a^{\frac{1}{2}+\frac{1}{3}} = a^{\frac{5}{6}} = \sqrt[6]{a^5}$« -/
theorem razlicne_stopnje (a : ℝ) (ha : 0 < a) :
    Real.sqrt a * a ^ (1 / 3 : ℝ) = (a ^ 5) ^ (1 / 6 : ℝ) := by
  calc Real.sqrt a * a ^ (1 / 3 : ℝ) = a ^ (1 / 2 : ℝ) * a ^ (1 / 3 : ℝ) := by
        rw [Real.sqrt_eq_rpow]
    _ = a ^ ((1 / 2 : ℝ) + 1 / 3) := by rw [Real.rpow_add ha]
    _ = a ^ (5 / 6 : ℝ) := by norm_num
    _ = (a ^ 5) ^ (1 / 6 : ℝ) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
/-- Predpostavke trditve `razlicne_stopnje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  razlicne_stopnje (ha := w)

/-! ## Primer 1 -/

/-- Formula primera 1: za a > 0, celo m, n ≥ 2 je a^(m/n) = cᵐ, kjer je c = ⁿ√a, in a^(−r) = 1/a^r.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#formula1
besedilo: »$a^{\frac{m}{n}} = \left(\sqrt[n]{a}\right)^m$ in $\;a^{-r} = \dfrac{1}{a^r}$« -/
theorem formula1 {a c : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : 2 ≤ n) (hc : JeKoren n a c) (r : ℝ) :
    a ^ ((m : ℝ) / n) = c ^ m ∧ a ^ (-r) = 1 / a ^ r :=
  ⟨(definicija_koren ha m hn).2 c hc, negativni a ha r⟩
example := formula1 (a := 27) (c := 3) (by norm_num) 2 (n := 3) (by norm_num) ⟨by norm_num, by norm_num⟩ (3 / 4)

/-- Primer 1 a): 27^(2/3) = (∛27)² = 3² = 9.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer1a
besedilo: »a) $27^{\frac{2}{3}} = \left(\sqrt[3]{27}\right)^2 = 3^2 = 9$.« -/
theorem primer1a : (27 : ℝ) ^ (2 / 3 : ℝ) = 9 := by
  calc (27 : ℝ) ^ (2 / 3 : ℝ) = ((27 : ℝ) ^ (1 / 3 : ℝ)) ^ 2 := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    _ = 3 ^ 2 := by rw [k27_3]
    _ = 9 := by norm_num

/-- Primer 1 b): 16^(−3/4) = 1/16^(3/4), 16^(3/4) = (∜16)³ = 2³ = 8, torej 16^(−3/4) = 1/8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer1b
besedilo: »b) Najprej negativni eksponent: $16^{-\frac{3}{4}} = \dfrac{1}{16^{\frac{3}{4}}}$. Nato $16^{\frac{3}{4}} = \left(\sqrt[4]{16}\right)^3 = 2^3 = 8$. Torej je $16^{-\frac{3}{4}} = \dfrac{1}{8}$.« -/
theorem primer1b : (16 : ℝ) ^ (-3 / 4 : ℝ) = 1 / (16 : ℝ) ^ (3 / 4 : ℝ) ∧
    (16 : ℝ) ^ (3 / 4 : ℝ) = 8 ∧ (16 : ℝ) ^ (-3 / 4 : ℝ) = 1 / 8 := by
  have h1 : (16 : ℝ) ^ (-3 / 4 : ℝ) = 1 / (16 : ℝ) ^ (3 / 4 : ℝ) := by
    rw [show (-3 / 4 : ℝ) = -(3 / 4) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div]
  have h2 : (16 : ℝ) ^ (3 / 4 : ℝ) = 8 := by
    calc (16 : ℝ) ^ (3 / 4 : ℝ) = ((16 : ℝ) ^ (1 / 4 : ℝ)) ^ 3 := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
      _ = 2 ^ 3 := by rw [k16_4]
      _ = 8 := by norm_num
  exact ⟨h1, h2, by rw [h1, h2]⟩

/-- Primer 1 c): (4/9)^(3/2) = (√4)³/(√9)³ = 2³/3³ = 8/27.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer1c
besedilo: »$\left(\dfrac{4}{9}\right)^{\frac{3}{2}} = \dfrac{\left(\sqrt{4}\right)^3}{\left(\sqrt{9}\right)^3} = \dfrac{2^3}{3^3} = \dfrac{8}{27}$« -/
theorem primer1c : ((4 : ℝ) / 9) ^ (3 / 2 : ℝ) = 8 / 27 := by
  calc ((4 : ℝ) / 9) ^ (3 / 2 : ℝ) = (Real.sqrt 4) ^ 3 / (Real.sqrt 9) ^ 3 := by
        rw [Real.div_rpow (by norm_num) (by norm_num), Real.sqrt_eq_rpow, Real.sqrt_eq_rpow,
          ← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num),
          ← Real.rpow_mul (by norm_num)]
        norm_num
    _ = 2 ^ 3 / 3 ^ 3 := by
        rw [show (4 : ℝ) = 2 ^ 2 by norm_num, show (9 : ℝ) = 3 ^ 2 by norm_num,
          Real.sqrt_sq (by norm_num), Real.sqrt_sq (by norm_num)]
    _ = 8 / 27 := by norm_num

/-- Primer 1, odgovor: 27^(2/3) = 9, 16^(−3/4) = 1/8, (4/9)^(3/2) = 8/27.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer1-odgovor
besedilo: »Odgovor: $27^{\frac{2}{3}} = 9$, $16^{-\frac{3}{4}} = \dfrac{1}{8}$ in $\left(\dfrac{4}{9}\right)^{\frac{3}{2}} = \dfrac{8}{27}$.« -/
theorem primer1_odgovor : (27 : ℝ) ^ (2 / 3 : ℝ) = 9 ∧ (16 : ℝ) ^ (-(3 / 4) : ℝ) = 1 / 8 ∧ ((4 : ℝ) / 9) ^ (3 / 2 : ℝ) = 8 / 27 :=
  ⟨primer1a, by rw [← primer1b.2.2]; norm_num, primer1c⟩

/-! ## Primer 2 -/

/-- Formula primera 2: za a > 0, celo m in n ≥ 2 je a^(m/n) edini n-ti koren števila aᵐ; a^r · a^s = a^(r+s), a^r : a^s = a^(r−s).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#formula2
besedilo: »$\sqrt[n]{a^m} = a^{\frac{m}{n}}$, $\;a^r \cdot a^s = a^{r+s}$, $\;a^r : a^s = a^{r-s}$« -/
theorem formula2 {a : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : 2 ≤ n) (r s : ℝ) :
    (∀ b : ℝ, JeKoren n (a ^ m) b ↔ b = a ^ ((m : ℝ) / n)) ∧ a ^ r * a ^ s = a ^ (r + s) ∧ a ^ r / a ^ s = a ^ (r - s) :=
  ⟨(definicija_koren ha m hn).1, (pravila a a r s ha ha).1, (pravila a a r s ha ha).2.1⟩
example := formula2 (a := 2) (by norm_num) 3 (n := 4) (by norm_num) (1 / 2) (2 / 3)

/-- Primer 2, korak 1: √a = a^(1/2), ∛(a²) = a^(2/3), ∜(a³) = a^(3/4) za a > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer2-potence
besedilo: »Korene zapišemo kot potence: $\sqrt{a} = a^{\frac{1}{2}}$, $\sqrt[3]{a^2} = a^{\frac{2}{3}}$, $\sqrt[4]{a^3} = a^{\frac{3}{4}}$.« -/
theorem primer2_potence (a : ℝ) (ha : 0 < a) : Real.sqrt a = a ^ (1 / 2 : ℝ) ∧ JeKoren 3 (a ^ 2) (a ^ (2 / 3 : ℝ)) ∧
    JeKoren 4 (a ^ 3) (a ^ (3 / 4 : ℝ)) :=
  ⟨Real.sqrt_eq_rpow a, by simpa using koren_potence ha 2 (n := 3) (by norm_num),
    by simpa using koren_potence ha 3 (n := 4) (by norm_num)⟩
example := primer2_potence 2 (by norm_num)

/-- Primer 2, korak 2: eksponent izraza a^(1/2) · a^(2/3) : a^(3/4) je 1/2 + 2/3 − 3/4 = 6/12 + 8/12 − 9/12 = 5/12;
12 je najmanjši skupni imenovalec.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer2-eksponent
besedilo: »Eksponent rezultata: $\dfrac{1}{2} + \dfrac{2}{3} - \dfrac{3}{4}$. Skupni imenovalec je $12$: $\dfrac{6}{12} + \dfrac{8}{12} - \dfrac{9}{12} = \dfrac{5}{12}$.« -/
theorem primer2_eksponent (a : ℝ) (ha : 0 < a) :
    a ^ (1 / 2 : ℝ) * a ^ (2 / 3 : ℝ) / a ^ (3 / 4 : ℝ) = a ^ (1 / 2 + 2 / 3 - 3 / 4 : ℝ) ∧ Nat.lcm (Nat.lcm 2 3) 4 = 12 ∧
    (1 / 2 + 2 / 3 - 3 / 4 : ℝ) = 6 / 12 + 8 / 12 - 9 / 12 ∧ (6 / 12 + 8 / 12 - 9 / 12 : ℝ) = 5 / 12 :=
  ⟨by rw [Real.rpow_sub ha, Real.rpow_add ha], by decide, by norm_num, by norm_num⟩
example := primer2_eksponent 2 (by norm_num)

/-- Primer 2: za a > 0 je √a·∛(a²)/∜(a³) = a^(1/2)·a^(2/3)/a^(3/4) = a^(1/2 + 2/3 − 3/4)
= a^(6/12 + 8/12 − 9/12) = a^(5/12) = ¹²√(a⁵).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer2
besedilo: »Izraz je enak $a^{\frac{5}{12}} = \sqrt[12]{a^5}$.« -/
theorem primer2 (a : ℝ) (ha : 0 < a) :
    Real.sqrt a * (a ^ 2) ^ (1 / 3 : ℝ) / (a ^ 3) ^ (1 / 4 : ℝ) = (a ^ 5) ^ (1 / 12 : ℝ) := by
  calc Real.sqrt a * (a ^ 2) ^ (1 / 3 : ℝ) / (a ^ 3) ^ (1 / 4 : ℝ)
      = a ^ (1 / 2 : ℝ) * a ^ (2 / 3 : ℝ) / a ^ (3 / 4 : ℝ) := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast a 2, ← Real.rpow_natCast a 3,
          ← Real.rpow_mul ha.le, ← Real.rpow_mul ha.le]
        norm_num
    _ = a ^ ((1 / 2 : ℝ) + 2 / 3 - 3 / 4) := by rw [Real.rpow_sub ha, Real.rpow_add ha]
    _ = a ^ ((6 / 12 : ℝ) + 8 / 12 - 9 / 12) := by norm_num
    _ = a ^ (5 / 12 : ℝ) := by norm_num
    _ = (a ^ 5) ^ (1 / 12 : ℝ) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
/-- Predpostavke trditve `primer2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  primer2 (ha := w)

/-- Primer 2, preverjanje za a = 2: √2 ≈ 1,4142, ∛4 = 2^(2/3) ≈ 1,5874, ∜8 = 2^(3/4) ≈ 1,6818,
1,4142·1,5874/1,6818 ≈ 1,3348 in 2^(5/12) ≈ 1,3348.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer2-preizkus
besedilo: »Preverjanje za $a = 2$: $\dfrac{1{,}4142 \cdot 1{,}5874}{1{,}6818} \approx 1{,}3348$ in $2^{\frac{5}{12}} \approx 1{,}3348$.« -/
theorem primer2_preizkus :
    (1.41415 < Real.sqrt 2 ∧ Real.sqrt 2 < 1.41425) ∧
    (1.58735 < (2 : ℝ) ^ (2 / 3 : ℝ) ∧ (2 : ℝ) ^ (2 / 3 : ℝ) < 1.58745) ∧
    (1.68175 < (2 : ℝ) ^ (3 / 4 : ℝ) ∧ (2 : ℝ) ^ (3 / 4 : ℝ) < 1.68185) ∧
    (1.33475 < (1.4142 : ℝ) * 1.5874 / 1.6818 ∧ (1.4142 : ℝ) * 1.5874 / 1.6818 < 1.33485) ∧
    (1.33475 < (2 : ℝ) ^ (5 / 12 : ℝ) ∧ (2 : ℝ) ^ (5 / 12 : ℝ) < 1.33485) := by
  refine ⟨?_, ?_, ?_, by norm_num, ?_⟩
  · rw [Real.sqrt_eq_rpow]
    exact koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 2) (q := 3) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 3) (q := 4) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 5) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)

/-! ## Primer 3: energija v mirovanju -/

/-- Pomožno: ∜81 = 3.
pomozno -/
theorem k81_4 : (81 : ℝ) ^ (1 / 4 : ℝ) = 3 := by
  rw [show (81 : ℝ) = 3 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Dnevna potreba po energiji v mirovanju (kcal/dan) za maso M (kg): P = 70 · M^(3/4).
pomozno -/
noncomputable def energija (M : ℝ) : ℝ := 70 * M ^ (3 / 4 : ℝ)

/-- Formula primera 3: P = 70 · M^(3/4) = 70 · c³, kjer je c = ∜M, po pravilu a^(m/n) = (ⁿ√a)ᵐ.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#formula3
besedilo: »$P = 70 \cdot M^{\frac{3}{4}}$ in $\;a^{\frac{m}{n}} = \left(\sqrt[n]{a}\right)^m$« -/
theorem formula3 {M c : ℝ} (hM : 0 < M) (hc : JeKoren 4 M c) : energija M = 70 * M ^ (3 / 4 : ℝ) ∧ energija M = 70 * c ^ 3 ∧
    ∀ (a d : ℝ) (m : ℤ) (n : ℕ), 0 < a → 2 ≤ n → JeKoren n a d → a ^ ((m : ℝ) / n) = d ^ m := by
  refine ⟨rfl, ?_, fun a d m n ha hn hd => (definicija_koren ha m hn).2 d hd⟩
  have := (definicija_koren hM 3 (n := 4) (by norm_num)).2 c hc
  rw [energija, show c ^ 3 = c ^ (3 : ℤ) by norm_cast, ← this]; norm_num
example := ((formula3 (M := 16) (c := 2) (by norm_num) ⟨by norm_num, by norm_num⟩).2.2) 81 3 3 4 (by norm_num) (by norm_num)
  ⟨by norm_num, by norm_num⟩

/-- Primer 3, korak 1: ∜16 = 2, zato je 16^(3/4) = 2³ = 8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer3-koren16
besedilo: »Najprej korenimo, ker so števila manjša: $\sqrt[4]{16} = 2$, zato je $16^{\frac{3}{4}} = 2^3 = 8$.« -/
theorem primer3_koren16 : JeKoren 4 16 2 ∧ (16 : ℝ) ^ (3 / 4 : ℝ) = 2 ^ 3 ∧ (2 : ℝ) ^ 3 = 8 :=
  ⟨⟨by norm_num, by norm_num⟩, by rw [primer1b.2.1]; norm_num, by norm_num⟩

/-- Primer 3, korak 2: P₁ = 70 · 16^(3/4) = 70 · 8 = 560.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer3-pes
besedilo: »Energija za psa: $P_1 = 70 \cdot 8 = 560$, torej $560\,\mathrm{kcal/dan}$.« -/
theorem primer3_pes : energija 16 = 70 * 8 ∧ (70 : ℝ) * 8 = 560 := ⟨by rw [energija, primer1b.2.1], by norm_num⟩

/-- Primer 3, korak 3: ∜81 = 3, 81^(3/4) = 3³ = 27, P₂ = 70 · 27 = 1890.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer3-tezja
besedilo: »Enako za težjo žival: $\sqrt[4]{81} = 3$, zato je $81^{\frac{3}{4}} = 3^3 = 27$ in $P_2 = 70 \cdot 27 = 1890$, torej $1890\,\mathrm{kcal/dan}$.« -/
theorem primer3_tezja : JeKoren 4 81 3 ∧ (81 : ℝ) ^ (3 / 4 : ℝ) = 3 ^ 3 ∧ (3 : ℝ) ^ 3 = 27 ∧ energija 81 = 70 * 27 ∧
    (70 : ℝ) * 27 = 1890 := by
  have k : JeKoren 4 81 3 := ⟨by norm_num, by norm_num⟩
  exact ⟨k, by have := (definicija_koren (a := 81) (by norm_num) 3 (n := 4) (by norm_num)).2 3 k; norm_num at this ⊢,
    by norm_num, by rw [(formula3 (by norm_num) k).2.1]; norm_num, by norm_num⟩

/-- Primer 3, korak 4: P₂/P₁ = 1890/560 = 3,375, M₂/M₁ = 81/16 = 5,0625.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer3-razmerji
besedilo: »Razmerje energij: $\dfrac{1890}{560} = 3{,}375$; razmerje mas: $\dfrac{81}{16} = 5{,}0625$.« -/
theorem primer3_razmerji : energija 81 / energija 16 = 1890 / 560 ∧ (1890 : ℝ) / 560 = 3.375 ∧ (81 : ℝ) / 16 = 5.0625 := by
  rw [primer3_pes.1, primer3_tezja.2.2.2.1]; norm_num

/-- Primer 3: ∜16 = 2, 16^(3/4) = 2³ = 8, P₁ = 70·8 = 560; ∜81 = 3, 81^(3/4) = 3³ = 27,
P₂ = 70·27 = 1890; 1890/560 = 3,375 ≈ 3,4 in 81/16 = 5,0625 ≈ 5.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer3
besedilo: »Odgovor: pes potrebuje približno $560\,\mathrm{kcal}$ na dan, težja žival $1890\,\mathrm{kcal}$. Težja žival je približno $5$-krat težja, energije pa potrebuje le približno $3{,}4$-krat več.« -/
theorem primer3 :
    (70 : ℝ) * (16 : ℝ) ^ (3 / 4 : ℝ) = 560 ∧ (70 : ℝ) * (81 : ℝ) ^ (3 / 4 : ℝ) = 1890 ∧
    (1890 : ℝ) / 560 = 3.375 ∧ (81 : ℝ) / 16 = 5.0625 ∧
    (3.35 : ℝ) < 3.375 ∧ (3.375 : ℝ) < 3.45 ∧ (4.5 : ℝ) < 5.0625 ∧ (5.0625 : ℝ) < 5.5 := by
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · calc (70 : ℝ) * (16 : ℝ) ^ (3 / 4 : ℝ) = 70 * ((16 : ℝ) ^ (1 / 4 : ℝ)) ^ 3 := by
          rw [← Real.rpow_natCast ((16 : ℝ) ^ (1 / 4 : ℝ)), ← Real.rpow_mul (by norm_num)]
          norm_num
      _ = 70 * 2 ^ 3 := by rw [k16_4]
      _ = 70 * 8 := by norm_num
      _ = 560 := by norm_num
  · calc (70 : ℝ) * (81 : ℝ) ^ (3 / 4 : ℝ) = 70 * ((81 : ℝ) ^ (1 / 4 : ℝ)) ^ 3 := by
          rw [← Real.rpow_natCast ((81 : ℝ) ^ (1 / 4 : ℝ)), ← Real.rpow_mul (by norm_num)]
          norm_num
      _ = 70 * 3 ^ 3 := by rw [k81_4]
      _ = 70 * 27 := by norm_num
      _ = 1890 := by norm_num

/-! ## Primer 4 -/

/-- Formula primera 4: a^r : a^s = a^(r−s), (a^r)^s = a^(r·s), (a·b)^r = a^r · b^r za a, b > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#formula4
besedilo: »$a^r : a^s = a^{r-s}$, $\;(a^r)^s = a^{r \cdot s}$, $\;(a \cdot b)^r = a^r \cdot b^r$« -/
theorem formula4 (a b r s : ℝ) (ha : 0 < a) (hb : 0 < b) : a ^ r / a ^ s = a ^ (r - s) ∧ (a ^ r) ^ s = a ^ (r * s) ∧
    (a * b) ^ r = a ^ r * b ^ r :=
  ⟨(pravila a b r s ha hb).2.1, (pravila a b r s ha hb).2.2.1, (pravila a b r s ha hb).2.2.2.1⟩
example := formula4 4 8 (1 / 2) (3 / 2) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: eksponent pri x je 3/4 − (−1/4) = 4/4 = 1, pri y −1/2 − 1/6 = −3/6 − 1/6 = −2/3; ulomek v oklepaju je zato
x¹ · y^(−2/3).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer4-eksponenta
besedilo: »Najprej uredimo ulomek v oklepaju; pri deljenju eksponente odštejemo. Pri $x$: $\dfrac{3}{4} - \left(-\dfrac{1}{4}\right) = \dfrac{4}{4} = 1$. Pri $y$: $-\dfrac{1}{2} - \dfrac{1}{6} = -\dfrac{3}{6} - \dfrac{1}{6} = -\dfrac{2}{3}$.« -/
theorem primer4_eksponenta (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    (x ^ (3 / 4 : ℝ) * y ^ (-(1 / 2) : ℝ)) / (x ^ (-(1 / 4) : ℝ) * y ^ (1 / 6 : ℝ)) =
      x ^ (3 / 4 - -(1 / 4) : ℝ) * y ^ (-(1 / 2) - 1 / 6 : ℝ) ∧
    (3 / 4 - -(1 / 4) : ℝ) = 4 / 4 ∧ (4 / 4 : ℝ) = 1 ∧ (-(1 / 2) - 1 / 6 : ℝ) = -(3 / 6) - 1 / 6 ∧
    (-(3 / 6) - 1 / 6 : ℝ) = -(2 / 3) ∧
    (x ^ (3 / 4 : ℝ) * y ^ (-(1 / 2) : ℝ)) / (x ^ (-(1 / 4) : ℝ) * y ^ (1 / 6 : ℝ)) = x ^ (1 : ℝ) * y ^ (-(2 / 3) : ℝ) := by
  have h : (x ^ (3 / 4 : ℝ) * y ^ (-(1 / 2) : ℝ)) / (x ^ (-(1 / 4) : ℝ) * y ^ (1 / 6 : ℝ)) =
      x ^ (3 / 4 - -(1 / 4) : ℝ) * y ^ (-(1 / 2) - 1 / 6 : ℝ) := by
    rw [mul_div_mul_comm, ← Real.rpow_sub hx, ← Real.rpow_sub hy]
  exact ⟨h, by norm_num, by norm_num, by norm_num, by norm_num, by rw [h]; norm_num⟩
example := primer4_eksponenta 4 8 (by norm_num) (by norm_num)

/-- Primer 4, korak 3: (x¹ · y^(−2/3))^(3/2) = x^(1·3/2) · y^(−2/3·3/2) = x^(3/2) · y⁻¹ = x^(3/2)/y.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer4-potenciranje
besedilo: »Potenciramo s $\dfrac{3}{2}$: $x^{1 \cdot \frac{3}{2}} \cdot y^{-\frac{2}{3} \cdot \frac{3}{2}} = x^{\frac{3}{2}} \cdot y^{-1} = \dfrac{x^{\frac{3}{2}}}{y}$.« -/
theorem primer4_potenciranje (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    (x ^ (1 : ℝ) * y ^ (-(2 / 3) : ℝ)) ^ (3 / 2 : ℝ) = x ^ (1 * (3 / 2) : ℝ) * y ^ (-(2 / 3) * (3 / 2) : ℝ) ∧
    x ^ (1 * (3 / 2) : ℝ) * y ^ (-(2 / 3) * (3 / 2) : ℝ) = x ^ (3 / 2 : ℝ) * y ^ (-1 : ℝ) ∧
    x ^ (3 / 2 : ℝ) * y ^ (-1 : ℝ) = x ^ (3 / 2 : ℝ) / y := by
  refine ⟨?_, by norm_num, by rw [Real.rpow_neg_one, ← div_eq_mul_inv]⟩
  rw [Real.mul_rpow (Real.rpow_nonneg hx.le _) (Real.rpow_nonneg hy.le _), ← Real.rpow_mul hx.le, ← Real.rpow_mul hy.le]
example := primer4_potenciranje 4 8 (by norm_num) (by norm_num)

/-- Primer 4: za x, y > 0 je (x^(3/4)·y^(−1/2) / (x^(−1/4)·y^(1/6)))^(3/2)
= (x^(3/4 − (−1/4))·y^(−1/2 − 1/6))^(3/2) = (x^(4/4)·y^(−3/6 − 1/6))^(3/2) = (x¹·y^(−2/3))^(3/2)
= x^(1·3/2)·y^(−2/3·3/2) = x^(3/2)·y⁻¹ = x^(3/2)/y = x√x/y.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer4
besedilo: »S korenom: $x^{\frac{3}{2}} = x^{1 + \frac{1}{2}} = x\sqrt{x}$, zato je izraz enak $\dfrac{x\sqrt{x}}{y}$.« -/
theorem primer4 (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    ((x ^ (3 / 4 : ℝ) * y ^ (-1 / 2 : ℝ)) / (x ^ (-1 / 4 : ℝ) * y ^ (1 / 6 : ℝ))) ^ (3 / 2 : ℝ)
      = x * Real.sqrt x / y := by
  calc ((x ^ (3 / 4 : ℝ) * y ^ (-1 / 2 : ℝ)) / (x ^ (-1 / 4 : ℝ) * y ^ (1 / 6 : ℝ))) ^ (3 / 2 : ℝ)
      = (x ^ ((3 / 4 : ℝ) - (-1 / 4)) * y ^ ((-1 / 2 : ℝ) - 1 / 6)) ^ (3 / 2 : ℝ) := by
        rw [mul_div_mul_comm, ← Real.rpow_sub hx, ← Real.rpow_sub hy]
    _ = (x ^ (4 / 4 : ℝ) * y ^ ((-3 / 6 : ℝ) - 1 / 6)) ^ (3 / 2 : ℝ) := by norm_num
    _ = (x ^ (1 : ℝ) * y ^ (-2 / 3 : ℝ)) ^ (3 / 2 : ℝ) := by norm_num
    _ = x ^ ((1 : ℝ) * (3 / 2)) * y ^ ((-2 / 3 : ℝ) * (3 / 2)) := by
        rw [Real.mul_rpow (Real.rpow_nonneg hx.le _) (Real.rpow_nonneg hy.le _),
          ← Real.rpow_mul hx.le, ← Real.rpow_mul hy.le]
    _ = x ^ (3 / 2 : ℝ) * y ^ (-1 : ℝ) := by norm_num
    _ = x ^ (3 / 2 : ℝ) / y := by rw [Real.rpow_neg_one, ← div_eq_mul_inv]
    _ = x * Real.sqrt x / y := by
        rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hx, Real.rpow_one,
          Real.sqrt_eq_rpow]
/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 4 ∧ (0 : ℝ) < 8 := by norm_num
  primer4 (hx := w.1) (hy := w.2)

/-- Primer 4, premisli: pri x = 4, y = 8 je 4·√4/8 = 4·2/8 = 1, zato ima prvotni izraz vrednost 1.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer4-vrednost
besedilo: »$\dfrac{4 \cdot \sqrt{4}}{8} = \dfrac{4 \cdot 2}{8} = 1$.« -/
theorem primer4_vrednost :
    (4 : ℝ) * Real.sqrt 4 / 8 = 4 * 2 / 8 ∧ (4 : ℝ) * 2 / 8 = 1 ∧
    (((4 : ℝ) ^ (3 / 4 : ℝ) * (8 : ℝ) ^ (-1 / 2 : ℝ)) / ((4 : ℝ) ^ (-1 / 4 : ℝ) * (8 : ℝ) ^ (1 / 6 : ℝ)))
      ^ (3 / 2 : ℝ) = 1 := by
  have hs : Real.sqrt 4 = 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by rw [hs], by norm_num, ?_⟩
  rw [primer4 4 8 (by norm_num) (by norm_num), hs]; norm_num

/-- Primer 4, premisli (preverjanje): 4^(3/4) ≈ 2,8284, 8^(−1/2) ≈ 0,3536, 4^(−1/4) ≈ 0,7071,
8^(1/6) ≈ 1,4142 ter 2,8284·0,3536 ≈ 1,000 in 0,7071·1,4142 ≈ 1,000.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#primer4-preizkus
besedilo: »števec $4^{\frac{3}{4}} \cdot 8^{-\frac{1}{2}} \approx 2{,}8284 \cdot 0{,}3536 \approx 1{,}000$, imenovalec $4^{-\frac{1}{4}} \cdot 8^{\frac{1}{6}} \approx 0{,}7071 \cdot 1{,}4142 \approx 1{,}000$« -/
theorem primer4_preizkus :
    (2.82835 < (4 : ℝ) ^ (3 / 4 : ℝ) ∧ (4 : ℝ) ^ (3 / 4 : ℝ) < 2.82845) ∧
    (0.35355 < (8 : ℝ) ^ (-1 / 2 : ℝ) ∧ (8 : ℝ) ^ (-1 / 2 : ℝ) < 0.35365) ∧
    (0.70705 < (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ (4 : ℝ) ^ (-1 / 4 : ℝ) < 0.70715) ∧
    (1.41415 < (8 : ℝ) ^ (1 / 6 : ℝ) ∧ (8 : ℝ) ^ (1 / 6 : ℝ) < 1.41425) ∧
    (0.9995 < (2.8284 : ℝ) * 0.3536 ∧ (2.8284 : ℝ) * 0.3536 < 1.0005) ∧
    (0.9995 < (0.7071 : ℝ) * 1.4142 ∧ (0.7071 : ℝ) * 1.4142 < 1.0005) := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · exact koren_med (p := 3) (q := 4) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := -1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := -1) (q := 4) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 1) (q := 6) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 8^(1/3) = ∛8 = 2, ne 8/3.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#napaka-deljenje
besedilo: »$8^{\frac{1}{3}} = \dfrac{8}{3}$ je napačno. Eksponent $\dfrac{1}{3}$ pomeni kubični koren, zato je $8^{\frac{1}{3}} = \sqrt[3]{8} = 2$.« -/
theorem napaka_deljenje : (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧ (2 : ℝ) ≠ 8 / 3 := ⟨k8_3, by norm_num⟩

/-- Pogoste napake 2: 25^(−1/2) = 1/25^(1/2) = 1/5 ≠ −5; potenca s pozitivno osnovo je vedno
pozitivna.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#napaka-negativni
besedilo: »$25^{-\frac{1}{2}} = -5$ ni res. Minus v eksponentu pomeni obratno vrednost: $25^{-\frac{1}{2}} = \dfrac{1}{25^{\frac{1}{2}}} = \dfrac{1}{5}$. Potenca s pozitivno osnovo je vedno pozitivna.« -/
theorem napaka_negativni : (25 : ℝ) ^ (-1 / 2 : ℝ) = 1 / (25 : ℝ) ^ (1 / 2 : ℝ) ∧
    (25 : ℝ) ^ (-1 / 2 : ℝ) = 1 / 5 ∧ (1 / 5 : ℝ) ≠ -5 ∧
    ∀ a r : ℝ, 0 < a → 0 < a ^ r := by
  refine ⟨?_, petindvajset, by norm_num, fun a r ha => Real.rpow_pos_of_pos ha r⟩
  rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div]

/-- Pogoste napake 3: a^(2/3) = ∛(a²) (a ≥ 0); za a = 8 je ∛64 = 4, √512 ≈ 22,6 pa ni 4.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#napaka-zamenjava
besedilo: »$a^{\frac{2}{3}} = \sqrt{a^3}$ je napačno. Imenovalec je stopnja korena, števec eksponent: $a^{\frac{2}{3}} = \sqrt[3]{a^2}$. Preizkus z $a = 8$: $\sqrt[3]{64} = 4$, toda $\sqrt{512} \approx 22{,}6$.« -/
theorem napaka_zamenjava (a : ℝ) (ha : 0 ≤ a) :
    a ^ (2 / 3 : ℝ) = (a ^ 2) ^ (1 / 3 : ℝ) ∧ ((8 : ℝ) ^ 2) ^ (1 / 3 : ℝ) = 4 ∧
    (22.55 < Real.sqrt (8 ^ 3) ∧ Real.sqrt (8 ^ 3) < 22.65) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha]; norm_num
  · rw [show ((8 : ℝ) ^ 2) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [Real.sqrt_eq_rpow, show ((8 : ℝ) ^ 3) = 512 by norm_num]
    exact koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
/-- Predpostavke trditve `napaka_zamenjava` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 8 := by norm_num
  napaka_zamenjava (ha := w)

/-- Pogoste napake 4: a^(1/2) + a^(1/3) = a^(5/6) ne velja: za a = 64 je 8 + 4 = 12, 64^(5/6) pa 32.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#napaka-vsota
besedilo: »$a^{\frac{1}{2}} + a^{\frac{1}{3}} = a^{\frac{5}{6}}$ ni res.« -/
theorem napaka_vsota : (64 : ℝ) ^ (1 / 2 : ℝ) = 8 ∧ (64 : ℝ) ^ (1 / 3 : ℝ) = 4 ∧
    (64 : ℝ) ^ (5 / 6 : ℝ) = 32 ∧
    (64 : ℝ) ^ (1 / 2 : ℝ) + (64 : ℝ) ^ (1 / 3 : ℝ) ≠ (64 : ℝ) ^ (5 / 6 : ℝ) := by
  have h1 : (64 : ℝ) ^ (1 / 2 : ℝ) = 8 := by
    rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  have h2 : (64 : ℝ) ^ (1 / 3 : ℝ) = 4 := by
    rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  have h3 : (64 : ℝ) ^ (5 / 6 : ℝ) = 32 := by
    rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  exact ⟨h1, h2, h3, by rw [h1, h2, h3]; norm_num⟩

/-- Pogoste napake 4 (»za vsoto √a + ∛a ni pravila, ki bi jo zapisalo kot eno potenco z osnovo a«):
noben eksponent c ne da a^(1/2) + a^(1/3) = a^c za vse a > 0 (že pri a = 1 je levo 2, desno 1).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#vsota-ni-potenca
besedilo: »Za vsoto $\sqrt{a} + \sqrt[3]{a}$ ni pravila, ki bi jo zapisalo kot eno potenco z osnovo $a$.« -/
theorem vsota_ni_potenca : ¬ ∃ c : ℝ, ∀ a : ℝ, 0 < a → a ^ (1 / 2 : ℝ) + a ^ (1 / 3 : ℝ) = a ^ c := by
  rintro ⟨c, h⟩
  have := h 1 one_pos
  simp only [Real.one_rpow] at this
  norm_num at this

/-! ## Povzetek in ponovitev -/

/-- Povzetek: za a > 0 in n ≥ 2 je a^(1/n) edini n-ti koren števila a, a^(1/2) = √a.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#povzetek-koren
besedilo: »$$a^{\frac{1}{n}} = \sqrt[n]{a}, \quad a^{\frac{1}{2}} = \sqrt{a}$$« -/
theorem povzetek_koren {a : ℝ} (ha : 0 < a) {n : ℕ} (hn : 2 ≤ n) :
    (∀ b : ℝ, JeKoren n a b ↔ b = a ^ ((1 : ℝ) / n)) ∧ a ^ (1 / 2 : ℝ) = Real.sqrt a :=
  ⟨fun _ => jeKoren_iff ha.le (by omega), (Real.sqrt_eq_rpow a).symm⟩
example := povzetek_koren (a := 9) (by norm_num) (n := 3) (by norm_num)

/-- Povzetek: a^(−m/n) = 1/a^(m/n) za a > 0, celo m in n ≥ 2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#povzetek-negativni
besedilo: »$$a^{-\frac{m}{n}} = \frac{1}{a^{\frac{m}{n}}}$$« -/
theorem povzetek_negativni {a : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (_hn : 2 ≤ n) :
    a ^ (-((m : ℝ) / n)) = 1 / a ^ ((m : ℝ) / n) := negativni a ha _
example := povzetek_negativni (a := 16) (by norm_num) 3 (n := 4) (by norm_num)

/-- Povzetek: a^r · a^s = a^(r+s) in a^r : a^s = a^(r−s) za a > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#povzetek-pravila
besedilo: »$$a^r a^s = a^{r+s}, \quad a^r : a^s = a^{r-s}$$« -/
theorem povzetek_pravila (a r s : ℝ) (ha : 0 < a) : a ^ r * a ^ s = a ^ (r + s) ∧ a ^ r / a ^ s = a ^ (r - s) :=
  ⟨(pravila a a r s ha ha).1, (pravila a a r s ha ha).2.1⟩
example := povzetek_pravila 2 (1 / 2) (1 / 3) (by norm_num)

/-- Ponovitev: obratna vrednost pri negativnem ulomku v eksponentu, zapisana s korenom: a^(−m/n) · bᵐ = 1 za b = ⁿ√a.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ponovitev-negativni
besedilo: »$a^{-\frac{m}{n}} = \dfrac{1}{a^{\frac{m}{n}}}$ (na pamet)« -/
theorem ponovitev_negativni {a b : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : 2 ≤ n) (hb : JeKoren n a b) :
    a ^ (-((m : ℝ) / n)) = 1 / a ^ ((m : ℝ) / n) ∧ a ^ (-((m : ℝ) / n)) = 1 / b ^ m :=
  ⟨negativni a ha _, by rw [negativni a ha, (definicija_koren ha m hn).2 b hb]⟩
example := ponovitev_negativni (a := 16) (b := 2) (by norm_num) 3 (n := 4) (by norm_num) ⟨by norm_num, by norm_num⟩

/-- Ponovitev: produkt in količnik potenc z isto osnovo a > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ponovitev-produkt
besedilo: »$a^r a^s = a^{r+s}$, $\;a^r : a^s = a^{r-s}$ (na pamet)« -/
theorem ponovitev_produkt (a r s : ℝ) (ha : 0 < a) : a ^ r * a ^ s = a ^ (r + s) ∧ a ^ r / a ^ s = a ^ (r - s) :=
  povzetek_pravila a r s ha
example := ponovitev_produkt 3 (3 / 4) (1 / 4) (by norm_num)

/-- Ponovitev: potenca potence in potenca produkta za a, b > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ponovitev-potenca
besedilo: »$(a^r)^s = a^{rs}$, $\;(ab)^r = a^r b^r$ (na pamet)« -/
theorem ponovitev_potenca (a b r s : ℝ) (ha : 0 < a) (hb : 0 < b) : (a ^ r) ^ s = a ^ (r * s) ∧ (a * b) ^ r = a ^ r * b ^ r :=
  (formula4 a b r s ha hb).2
example := ponovitev_potenca 4 9 (1 / 2) (3 / 2) (by norm_num) (by norm_num)

/-- Ponovitev, korak 5: ∛(−27) je −3; zapis 1/3 = 2/6 bi za (−27)^(2/6) dal ⁶√((−27)²) = 3, torej drugo vrednost.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ponovitev-negativna-osnova
besedilo: »Pri negativni osnovi ostani pri korenu: $\sqrt[3]{-27} = -3$, ne $(-27)^{\frac{1}{3}}$.« -/
theorem ponovitev_negativna_osnova : (∀ x : ℝ, x ^ 3 = -27 ↔ x = -3) ∧ (1 / 3 : ℝ) = 2 / 6 ∧
    (∀ x : ℝ, JeKoren 6 ((-27) ^ 2) x ↔ x = 3) ∧ (3 : ℝ) ≠ -3 := by
  refine ⟨kubicni_koren_m27, by norm_num, fun x => ⟨fun h => ?_, fun h => by subst h; exact ⟨by norm_num, by norm_num⟩⟩, by norm_num⟩
  exact (pow_left_inj₀ h.1 (by norm_num) (by norm_num : (6 : ℕ) ≠ 0)).mp (by rw [h.2]; norm_num)

/-- Pazi na: 8^(1/3) = ∛8 = 2, deljenje 8 : 3 pa da drugo število.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pazi-deljenje
besedilo: »Ulomek v eksponentu ni deljenje: $8^{\frac{1}{3}} = \sqrt[3]{8} = 2$.« -/
theorem pazi_deljenje : JeKoren 3 8 ((8 : ℝ) ^ (1 / 3 : ℝ)) ∧ (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧ (8 : ℝ) ^ (1 / 3 : ℝ) ≠ 8 / 3 :=
  ⟨by rw [k8_3]; exact ⟨by norm_num, by norm_num⟩, k8_3, by rw [k8_3]; norm_num⟩

/-- Pazi na: 25^(−1/2) = 1/25^(1/2) = 1/5, obratna vrednost števila 25^(1/2) = 5.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pazi-negativni
besedilo: »Negativni eksponent da obratno vrednost: $25^{-\frac{1}{2}} = \dfrac{1}{5}$.« -/
theorem pazi_negativni : (25 : ℝ) ^ (-(1 / 2) : ℝ) = 1 / 5 ∧ (25 : ℝ) ^ (-(1 / 2) : ℝ) = 1 / (25 : ℝ) ^ (1 / 2 : ℝ) ∧
    ∀ a r : ℝ, 0 < a → a ^ (-r) = 1 / a ^ r :=
  ⟨by rw [← petindvajset]; norm_num, negativni 25 (by norm_num) _, fun a r ha => negativni a ha r⟩
example := (pazi_negativni.2.2) 25 (1 / 2) (by norm_num)

/-- Pazi na: a^(2/3) je edini kubični koren števila a² (a > 0).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pazi-imenovalec
besedilo: »Imenovalec je stopnja korena: $a^{\frac{2}{3}} = \sqrt[3]{a^2}$.« -/
theorem pazi_imenovalec (a : ℝ) (ha : 0 < a) (b : ℝ) : JeKoren 3 (a ^ 2) b ↔ b = a ^ (2 / 3 : ℝ) := by
  simpa using (definicija_koren ha 2 (n := 3) (by norm_num)).1 b
example := pazi_imenovalec 8 (by norm_num) 4

/-! ## Za maturo -/

/-- Naloga 1, korak 1: ∛2 = 2^(1/3), 8 = 2³ in ∜8 = 2^(3/4).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura1-potenci
besedilo: »Korena zapišemo s potencama: $\sqrt[3]{2} = 2^{\frac{1}{3}}$ in $\sqrt[4]{8} = \sqrt[4]{2^3} = 2^{\frac{3}{4}}$.« -/
theorem matura1_potenci : JeKoren 3 2 ((2 : ℝ) ^ (1 / 3 : ℝ)) ∧ (8 : ℝ) = 2 ^ 3 ∧ JeKoren 4 8 ((2 : ℝ) ^ (3 / 4 : ℝ)) := by
  refine ⟨by have := koren_potence (a := 2) (by norm_num) 1 (n := 3) (by norm_num); norm_num at this ⊢; exact this, by norm_num, ?_⟩
  have := (primer2_potence 2 (by norm_num)).2.2
  rwa [show (2 : ℝ) ^ 3 = 8 by norm_num] at this

/-- Naloga 1, korak 2: 1/3 + 3/4 = 4/12 + 9/12 = 13/12, zato je ∛2 · ∜8 = 2^(1/3) · 2^(3/4) = 2^(13/12).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura1-eksponent
besedilo: »Pri množenju potenc z isto osnovo eksponente seštejemo: $\dfrac{1}{3} + \dfrac{3}{4} = \dfrac{4}{12} + \dfrac{9}{12} = \dfrac{13}{12}$, torej je izraz enak $2^{\frac{13}{12}}$.« -/
theorem matura1_eksponent : (1 / 3 + 3 / 4 : ℝ) = 4 / 12 + 9 / 12 ∧ (4 / 12 + 9 / 12 : ℝ) = 13 / 12 ∧
    (2 : ℝ) ^ (1 / 3 : ℝ) * (2 : ℝ) ^ (3 / 4 : ℝ) = (2 : ℝ) ^ (1 / 3 + 3 / 4 : ℝ) ∧
    ∀ b c : ℝ, JeKoren 3 2 b → JeKoren 4 8 c → b * c = (2 : ℝ) ^ (13 / 12 : ℝ) := by
  have h : (2 : ℝ) ^ (1 / 3 : ℝ) * (2 : ℝ) ^ (3 / 4 : ℝ) = (2 : ℝ) ^ (1 / 3 + 3 / 4 : ℝ) := (Real.rpow_add (by norm_num) _ _).symm
  refine ⟨by norm_num, by norm_num, h, fun b c hb hc => ?_⟩
  have e1 : b = (2 : ℝ) ^ (1 / 3 : ℝ) := by
    rw [(jeKoren_iff (by norm_num) (by norm_num)).mp hb, (jeKoren_iff (by norm_num) (by norm_num)).mp matura1_potenci.1]
  have e2 : c = (2 : ℝ) ^ (3 / 4 : ℝ) := by
    rw [(jeKoren_iff (by norm_num) (by norm_num)).mp hc, (jeKoren_iff (by norm_num) (by norm_num)).mp matura1_potenci.2.2]
  rw [e1, e2, h]; norm_num
example := (matura1_eksponent.2.2.2) _ _ matura1_potenci.1 matura1_potenci.2.2

/-- Naloga 1, korak 3: 13/12 = 1 + 1/12, 2^(13/12) = 2¹ · 2^(1/12) = 2 · ¹²√2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura1-produkt
besedilo: »Ker je $\dfrac{13}{12} = 1 + \dfrac{1}{12}$, je $2^{\frac{13}{12}} = 2^1 \cdot 2^{\frac{1}{12}} = 2\sqrt[12]{2}$.« -/
theorem matura1_produkt : (13 / 12 : ℝ) = 1 + 1 / 12 ∧ (2 : ℝ) ^ (13 / 12 : ℝ) = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (1 / 12 : ℝ) ∧
    JeKoren 12 2 ((2 : ℝ) ^ (1 / 12 : ℝ)) ∧ (2 : ℝ) ^ (13 / 12 : ℝ) = 2 * (2 : ℝ) ^ (1 / 12 : ℝ) := by
  have h : (2 : ℝ) ^ (13 / 12 : ℝ) = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (1 / 12 : ℝ) := by
    rw [← Real.rpow_add (by norm_num)]; norm_num
  refine ⟨by norm_num, h, ?_, by rw [h, Real.rpow_one]⟩
  have := koren_potence (a := 2) (by norm_num) 1 (n := 12) (by norm_num); norm_num at this ⊢; exact this

/-- Za maturo, naloga 1: ∛2·∜8 = 2^(1/3)·(2³)^(1/4) = 2^(1/3)·2^(3/4) = 2^(1/3 + 3/4)
= 2^(4/12 + 9/12) = 2^(13/12) = 2^(1 + 1/12) = 2¹·2^(1/12) = 2·¹²√2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura1
besedilo: »Odgovor: $\sqrt[3]{2} \cdot \sqrt[4]{8} = 2^{\frac{13}{12}} = 2\sqrt[12]{2}$.« -/
theorem matura1 : (2 : ℝ) ^ (1 / 3 : ℝ) * (8 : ℝ) ^ (1 / 4 : ℝ) = 2 * (2 : ℝ) ^ (1 / 12 : ℝ) := by
  calc (2 : ℝ) ^ (1 / 3 : ℝ) * (8 : ℝ) ^ (1 / 4 : ℝ)
      = (2 : ℝ) ^ (1 / 3 : ℝ) * ((2 : ℝ) ^ 3) ^ (1 / 4 : ℝ) := by norm_num
    _ = (2 : ℝ) ^ (1 / 3 : ℝ) * (2 : ℝ) ^ (3 / 4 : ℝ) := by
        rw [← Real.rpow_natCast (2 : ℝ) 3, ← Real.rpow_mul (by norm_num)]; norm_num
    _ = (2 : ℝ) ^ ((1 / 3 : ℝ) + 3 / 4) := by rw [Real.rpow_add (by norm_num)]
    _ = (2 : ℝ) ^ ((4 / 12 : ℝ) + 9 / 12) := by norm_num
    _ = (2 : ℝ) ^ (13 / 12 : ℝ) := by norm_num
    _ = (2 : ℝ) ^ ((1 : ℝ) + 1 / 12) := by norm_num
    _ = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (1 / 12 : ℝ) := by rw [Real.rpow_add (by norm_num)]
    _ = 2 * (2 : ℝ) ^ (1 / 12 : ℝ) := by rw [Real.rpow_one]

/-- RAČUN: 2^(1/3)·8^(1/4) = 2^(13/12) in 2^(13/12) = 2·2^(1/12).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#racun-matura1
besedilo: »$\sqrt[3]{2} \cdot \sqrt[4]{8} = 2^{\frac{13}{12}} = 2\sqrt[12]{2}$« -/
theorem racun_matura1 : (2 : ℝ) ^ (1 / 3 : ℝ) * (8 : ℝ) ^ (1 / 4 : ℝ) = (2 : ℝ) ^ (13 / 12 : ℝ) ∧
    (2 : ℝ) ^ (13 / 12 : ℝ) = 2 * (2 : ℝ) ^ (1 / 12 : ℝ) := by
  have h : (2 : ℝ) ^ (13 / 12 : ℝ) = 2 * (2 : ℝ) ^ (1 / 12 : ℝ) := by
    rw [show (13 / 12 : ℝ) = 1 + 1 / 12 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one]
  exact ⟨by rw [matura1, h], h⟩

/-- Za maturo, naloga 2 a): 4^(−1/4) = 1/∜4 = 1/√2 ≈ 0,70711, f = 240·4^(−1/4) ≈ 169,706, torej
približno 170 udarcev na minuto.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura2a
besedilo: »a) $4^{-\frac{1}{4}} = \dfrac{1}{\sqrt[4]{4}} = \dfrac{1}{\sqrt{2}} \approx 0{,}70711$, zato je $f = 240 \cdot 4^{-\frac{1}{4}} \approx 169{,}706$, torej približno $170$ udarcev na minuto.« -/
theorem matura2a : (4 : ℝ) ^ (-1 / 4 : ℝ) = 1 / (4 : ℝ) ^ (1 / 4 : ℝ) ∧
    (4 : ℝ) ^ (1 / 4 : ℝ) = Real.sqrt 2 ∧
    (0.707105 < (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ (4 : ℝ) ^ (-1 / 4 : ℝ) < 0.707115) ∧
    (169.7055 < 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) < 169.7065) ∧
    (169.5 < 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) < 170.5) := by
  have hb : 169.7055 / 240 < (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ (4 : ℝ) ^ (-1 / 4 : ℝ) < 169.7065 / 240 :=
    koren_med (p := -1) (q := 4) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  refine ⟨?_, ?_, ⟨by linarith [hb.1], by linarith [hb.2]⟩, ⟨by linarith [hb.1], by linarith [hb.2]⟩,
    ⟨by linarith [hb.1], by linarith [hb.2]⟩⟩
  · rw [show (-1 / 4 : ℝ) = -(1 / 4) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div]
  · rw [Real.sqrt_eq_rpow, show (4 : ℝ) ^ (1 / 4 : ℝ) = ((2 : ℝ) ^ (2 : ℝ)) ^ (1 / 4 : ℝ) by norm_num,
      ← Real.rpow_mul (by norm_num)]
    norm_num

/-- RAČUN: 240·4^(−1/4) ≈ 169,706.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#racun-utrip
besedilo: »$f = 240 \cdot 4^{-\frac{1}{4}} \approx 169{,}706$« -/
theorem racun_utrip : 169.7055 < 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) ∧ 240 * (4 : ℝ) ^ (-1 / 4 : ℝ) < 169.7065 :=
  matura2a.2.2.2.1

/-- Pomožno: za M, c ≥ 0 je M^(1/4) = c natanko tedaj, ko je M = c⁴.
pomozno -/
theorem cetrti_koren {M c : ℝ} (hM : 0 ≤ M) (hc : 0 ≤ c) : M ^ (1 / 4 : ℝ) = c ↔ M = c ^ 4 := by
  constructor
  · intro h
    rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hM]; norm_num
  · intro h
    rw [h, ← Real.rpow_natCast, ← Real.rpow_mul hc]; norm_num
example := cetrti_koren (M := 16) (c := 2) (by norm_num) (by norm_num)

/-- Naloga 2 b), korak 2: za M > 0 je 240 · M^(−1/4) = 50 enakovredno M^(−1/4) = 50/240 in to M^(1/4) = 240/50 = 4,8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura2b-koren
besedilo: »b) Iz $240 \cdot M^{-\frac{1}{4}} = 50$ dobimo $M^{-\frac{1}{4}} = \dfrac{50}{240}$, torej $M^{\frac{1}{4}} = \dfrac{240}{50} = 4{,}8$.« -/
theorem matura2b_koren (M : ℝ) (hM : 0 < M) : (240 * M ^ (-(1 / 4) : ℝ) = 50 ↔ M ^ (-(1 / 4) : ℝ) = 50 / 240) ∧
    (M ^ (-(1 / 4) : ℝ) = 50 / 240 ↔ M ^ (1 / 4 : ℝ) = 240 / 50) ∧ (240 / 50 : ℝ) = 4.8 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, by norm_num⟩
  rw [Real.rpow_neg hM.le, inv_eq_iff_eq_inv]; norm_num
example := matura2b_koren 530.8416 (by norm_num)

/-- Za maturo, naloga 2 b): za M > 0 je 240·M^(−1/4) = 50 ⟺ M^(−1/4) = 50/240 ⟺ M^(1/4) = 240/50
⟺ M = 4,8⁴ = 530,8416 (edina rešitev, ≈ 531 kg).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura2b
besedilo: »Iz $240 \cdot M^{-\frac{1}{4}} = 50$ dobimo $M^{-\frac{1}{4}} = \dfrac{50}{240}$, torej $M^{\frac{1}{4}} = \dfrac{240}{50} = 4{,}8$. 3. b) Potenciramo s $4$: $M = 4{,}8^4 = 530{,}8416$« -/
theorem matura2b (M : ℝ) (hM : 0 < M) : 240 * M ^ (-1 / 4 : ℝ) = 50 ↔ M = 530.8416 := by
  calc 240 * M ^ (-1 / 4 : ℝ) = 50 ↔ M ^ (-1 / 4 : ℝ) = 50 / 240 := by
        constructor
        · intro h; linarith
        · intro h; rw [h]; norm_num
    _ ↔ M ^ (1 / 4 : ℝ) = 240 / 50 := by
        rw [show (-1 / 4 : ℝ) = -(1 / 4) by norm_num, Real.rpow_neg hM.le, inv_eq_iff_eq_inv]
        norm_num
    _ ↔ M = (240 / 50) ^ 4 := cetrti_koren hM.le (by norm_num)
    _ ↔ M = 4.8 ^ 4 := by norm_num
    _ ↔ M = 530.8416 := by norm_num
/-- Predpostavke trditve `matura2b` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 530.8416 := by norm_num
  matura2b (hM := w)

/-- Za maturo, naloga 2 b) in RAČUN: (240/50)⁴ = 530,8416, kar je zaokroženo 531.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#racun-masa
besedilo: »$M = 4{,}8^4 = 530{,}8416$, torej približno $531\,\mathrm{kg}$.« -/
theorem racun_masa : ((240 : ℝ) / 50) ^ 4 = 530.8416 ∧ (530.5 : ℝ) < 530.8416 ∧
    (530.8416 : ℝ) < 531.5 := by norm_num

/-- Za maturo, naloga 2 c): za M > 0 je 240·(10M)^(−1/4) / (240·M^(−1/4)) = 10^(−1/4) ≈ 0,56234,
zmanjšanje 1 − 10^(−1/4) ≈ 0,43766, to je približno 43,8 % (glej `racun_razmerje`).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#matura2c
besedilo: »Razmerje utripov pri masah $10M$ in $M$: $\dfrac{240 \cdot (10M)^{-\frac{1}{4}}}{240 \cdot M^{-\frac{1}{4}}} = 10^{-\frac{1}{4}} \approx 0{,}56234$.« -/
theorem matura2c (M : ℝ) (hM : 0 < M) :
    240 * (10 * M) ^ (-1 / 4 : ℝ) / (240 * M ^ (-1 / 4 : ℝ)) = (10 : ℝ) ^ (-1 / 4 : ℝ) ∧
    0.562335 < (10 : ℝ) ^ (-1 / 4 : ℝ) ∧ (10 : ℝ) ^ (-1 / 4 : ℝ) < 0.562345 := by
  refine ⟨?_, koren_med (p := -1) (q := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  have h0 : M ^ (-1 / 4 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos hM _).ne'
  rw [Real.mul_rpow (by norm_num) hM.le, mul_div_mul_left _ _ (by norm_num : (240 : ℝ) ≠ 0),
    mul_div_assoc, div_self h0, mul_one]
/-- Predpostavke trditve `matura2c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 4 := by norm_num
  matura2c (hM := w)

/-- Za maturo, naloga 2 c) in RAČUN: 10^(−1/4) ≈ 0,56234, 1 − 10^(−1/4) ≈ 0,43766 ≈ 43,8 %.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#racun-razmerje
besedilo: »c) Utrip se zmanjša za $1 - 0{,}56234 = 0{,}43766$ dela, to je za približno $43{,}8\,\%$.« -/
theorem racun_razmerje :
    (0.562335 < (10 : ℝ) ^ (-1 / 4 : ℝ) ∧ (10 : ℝ) ^ (-1 / 4 : ℝ) < 0.562345) ∧
    (0.437655 < 1 - (10 : ℝ) ^ (-1 / 4 : ℝ) ∧ 1 - (10 : ℝ) ^ (-1 / 4 : ℝ) < 0.437665) ∧
    (0.4375 < 1 - (10 : ℝ) ^ (-1 / 4 : ℝ) ∧ 1 - (10 : ℝ) ^ (-1 / 4 : ℝ) < 0.4385) := by
  have hb : 0.562335 < (10 : ℝ) ^ (-1 / 4 : ℝ) ∧ (10 : ℝ) ^ (-1 / 4 : ℝ) < 0.562345 :=
    koren_med (p := -1) (q := 4) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  exact ⟨hb, ⟨by linarith [hb.2], by linarith [hb.1]⟩, ⟨by linarith [hb.2], by linarith [hb.1]⟩⟩

/-- Ustno vprašanje 1: za a > 0, celo m in n ≥ 2 je a^(m/n) n-ti koren števila aᵐ in m-ta potenca n-tega korena števila a; pravilo
(a^r)^s = a^(r·s) velja za vse racionalne r, s, zato je (a^(1/n))ⁿ = a¹ = a in je a^(1/n) pozitivni n-ti koren števila a.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ustno1
besedilo: »Za $a > 0$, celo število $m$ in naravno število $n \ge 2$ je $a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m$. Imenovalec eksponenta je stopnja korena, števec pa eksponent potence. Definicijo izberemo tako, da še naprej velja pravilo $\left(a^r\right)^s = a^{r \cdot s}$. Iz njega sledi $\left(a^{\frac{1}{n}}\right)^n = a^1 = a$, zato je $a^{\frac{1}{n}}$ pozitivno število, katerega $n$-ta potenca je $a$, torej $\sqrt[n]{a}$.« -/
theorem ustno1 {a : ℝ} (ha : 0 < a) (m : ℤ) {n : ℕ} (hn : 2 ≤ n) :
    (∀ b : ℝ, JeKoren n (a ^ m) b ↔ b = a ^ ((m : ℝ) / n)) ∧ (∀ c : ℝ, JeKoren n a c → a ^ ((m : ℝ) / n) = c ^ m) ∧
    (∀ r s : ℚ, (a ^ (r : ℝ)) ^ (s : ℝ) = a ^ ((r : ℝ) * s)) ∧ (a ^ ((1 : ℝ) / n)) ^ n = a ^ (1 : ℝ) ∧ a ^ (1 : ℝ) = a ∧
    0 < a ^ ((1 : ℝ) / n) ∧ ∀ b : ℝ, JeKoren n a b ↔ b = a ^ ((1 : ℝ) / n) :=
  ⟨(definicija_koren ha m hn).1, (definicija_koren ha m hn).2, fun r s => (Real.rpow_mul ha.le _ _).symm,
    by rw [n_ti_koren a ha.le n (by omega), Real.rpow_one], Real.rpow_one a, Real.rpow_pos_of_pos ha _,
    fun _ => jeKoren_iff ha.le (by omega)⟩
example := ((ustno1 (a := 8) (by norm_num) 2 (n := 3) (by norm_num)).2.1) 2 ⟨by norm_num, by norm_num⟩

/-- Ustno vprašanje 2: 1/3 = 2/6; edini kubični koren števila −8 je −2, edini šesti koren števila (−8)² = 64 je 2, zato
nobeno število ne more biti hkrati vrednost po obeh zapisih.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ustno2
besedilo: »Ulomek $\frac{1}{3}$ lahko zapišemo tudi kot $\frac{2}{6}$. Za osnovo $-8$ bi po prvem zapisu dobili $(-8)^{\frac{1}{3}} = \sqrt[3]{-8} = -2$, po drugem pa $(-8)^{\frac{2}{6}} = \sqrt[6]{(-8)^2} = \sqrt[6]{64} = 2$. Ista potenca bi imela dve različni vrednosti« -/
theorem ustno2 : (1 / 3 : ℝ) = 2 / 6 ∧ (∀ x : ℝ, x ^ 3 = -8 ↔ x = -2) ∧ (-8 : ℝ) ^ 2 = 64 ∧
    (∀ x : ℝ, JeKoren 6 ((-8) ^ 2) x ↔ x = 2) ∧ ¬ ∃ c : ℝ, c ^ 3 = -8 ∧ JeKoren 6 ((-8) ^ 2) c := by
  have h : ∀ x : ℝ, JeKoren 6 ((-8) ^ 2) x ↔ x = 2 := fun x =>
    ⟨fun h => (negativna_osnova.2.2.2 x h.1).mp h.2, fun h => by subst h; exact ⟨by norm_num, by norm_num⟩⟩
  refine ⟨negativna_osnova.1, negativna_osnova.2.1, by norm_num, h, fun ⟨c, h1, h2⟩ => ?_⟩
  have e1 := (negativna_osnova.2.1 c).mp h1; have e2 := (h c).mp h2
  rw [e1] at e2; norm_num at e2

/-- Pomožno: racionalni števili imata skupni imenovalec, r = p/n in s = q/n.
pomozno -/
theorem skupni_imenovalec (r s : ℚ) : ∃ (p q : ℤ) (n : ℕ), n ≠ 0 ∧ (r : ℝ) = (p : ℝ) / n ∧ (s : ℝ) = (q : ℝ) / n := by
  refine ⟨r.num * s.den, s.num * r.den, r.den * s.den, Nat.mul_ne_zero r.den_nz s.den_nz, ?_, ?_⟩
  · have h1 : (r.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr r.den_nz
    have h2 : (s.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr s.den_nz
    rw [Rat.cast_def r]; push_cast; field_simp
  · have h1 : (r.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr r.den_nz
    have h2 : (s.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr s.den_nz
    rw [Rat.cast_def s]; push_cast; field_simp

/-- Pomožno (dokaz pravila za produkt po korakih, brez uporabe pravila za realne eksponente): c = a^(p/n) · a^(q/n) je pozitiven,
cⁿ = (a^(p/n))ⁿ · (a^(q/n))ⁿ = aᵖ · a^q = a^(p+q), zato je c = a^((p+q)/n).
pomozno -/
theorem produkt_koraki {a : ℝ} (ha : 0 < a) (p q : ℤ) {n : ℕ} (hn : n ≠ 0) :
    0 < a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n) ∧
    (a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n)) ^ n = (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n ∧
    (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n = a ^ p * a ^ q ∧ a ^ p * a ^ q = a ^ (p + q) ∧
    JeKoren n (a ^ (p + q)) (a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n)) ∧
    a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n) = a ^ (((p + q : ℤ) : ℝ) / n) := by
  have h0 : 0 < a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n) := mul_pos (Real.rpow_pos_of_pos ha _) (Real.rpow_pos_of_pos ha _)
  have h1 := mul_pow (a ^ ((p : ℝ) / n)) (a ^ ((q : ℝ) / n)) n
  have h2 : (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n = a ^ p * a ^ q := by
    rw [(koren_potence ha p hn).2, (koren_potence ha q hn).2]
  have h3 : a ^ p * a ^ q = a ^ (p + q) := (zpow_add₀ ha.ne' p q).symm
  have k : JeKoren n (a ^ (p + q)) (a ^ ((p : ℝ) / n) * a ^ ((q : ℝ) / n)) := ⟨h0.le, by rw [h1, h2, h3]⟩
  refine ⟨h0, h1, h2, h3, k, ?_⟩
  exact (pow_left_inj₀ h0.le (Real.rpow_nonneg ha.le _) hn).mp (by rw [k.2, (koren_potence ha (p + q) hn).2])
example := produkt_koraki (a := 2) (by norm_num) 4 9 (n := 12) (by norm_num)

/-- Ustno vprašanje 3 (dokaz): racionalni r, s zapišemo kot p/n, q/n; c = a^r · a^s > 0, cⁿ = (a^(p/n))ⁿ · (a^(q/n))ⁿ = aᵖ · a^q =
a^(p+q), torej je c n-ti koren števila a^(p+q) in c = a^((p+q)/n) = a^(r+s).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#ustno3
besedilo: »Ulomka zapišemo s skupnim imenovalcem: $r = \frac{p}{n}$ in $s = \frac{q}{n}$, kjer sta $p$ in $q$ celi števili, $n$ pa naravno število. Število $c = a^r \cdot a^s$ je pozitivno. Po pravilih za cele eksponente je $c^n = \left(a^{\frac{p}{n}}\right)^n \cdot \left(a^{\frac{q}{n}}\right)^n = a^p \cdot a^q = a^{p+q}$. Zato je $c$ pozitivni $n$-ti koren števila $a^{p+q}$, torej $c = a^{\frac{p+q}{n}} = a^{r+s}$.« -/
theorem ustno3 {a : ℝ} (ha : 0 < a) (r s : ℚ) : ∃ (p q : ℤ) (n : ℕ), n ≠ 0 ∧ (r : ℝ) = (p : ℝ) / n ∧ (s : ℝ) = (q : ℝ) / n ∧
    0 < a ^ (r : ℝ) * a ^ (s : ℝ) ∧
    (a ^ (r : ℝ) * a ^ (s : ℝ)) ^ n = (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n ∧
    (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n = a ^ p * a ^ q ∧ a ^ p * a ^ q = a ^ (p + q) ∧
    JeKoren n (a ^ (p + q)) (a ^ (r : ℝ) * a ^ (s : ℝ)) ∧ a ^ (r : ℝ) * a ^ (s : ℝ) = a ^ (((p + q : ℤ) : ℝ) / n) ∧
    a ^ (((p + q : ℤ) : ℝ) / n) = a ^ ((r : ℝ) + s) := by
  obtain ⟨p, q, n, hn, hr, hs⟩ := skupni_imenovalec r s
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := produkt_koraki ha p q hn
  refine ⟨p, q, n, hn, hr, hs, ?_, ?_, h3, h4, ?_, ?_, ?_⟩
  · rw [hr, hs]; exact h1
  · rw [hr, hs]; exact h2
  · rw [hr, hs]; exact h5
  · rw [hr, hs]; exact h6
  · rw [hr, hs]; push_cast; rw [add_div]
example := ustno3 (a := 2) (by norm_num) (1 / 3) (3 / 4)

/-! ## Drugače -/

/-- Drugače, z analogijo: q³ = 8 ⟺ q = 2 = 8^(1/3); dve tretjini: 2·2 = 4 = 8^(2/3);
8^(−1/3) = 1/2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#analogija
besedilo: »mora veljati $q \cdot q \cdot q = 8$, torej $q = 2 = 8^{\frac{1}{3}}$. Dve tretjini klika povečata za $2 \cdot 2 = 4 = 8^{\frac{2}{3}}$. Minus v eksponentu je klik nazaj: $8^{-\frac{1}{3}}$ sliko pomanjša na polovico« -/
theorem analogija : (∀ q : ℝ, q ^ 3 = 8 ↔ q = 2) ∧ (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧
    (2 : ℝ) * 2 = (8 : ℝ) ^ (2 / 3 : ℝ) ∧ (8 : ℝ) ^ (-1 / 3 : ℝ) = 1 / 2 := by
  refine ⟨fun q => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, k8_3, ?_, ?_⟩
  · have e : (q - 2) * ((q + 1) ^ 2 + 3) = q ^ 3 - 8 := by ring
    have h0 : (q - 2) * ((q + 1) ^ 2 + 3) = 0 := by rw [e, h]; norm_num
    rcases mul_eq_zero.mp h0 with h1 | h1
    · linarith
    · have := sq_nonneg (q + 1); linarith
  · rw [osem_dve_tretjini]; norm_num
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num [Real.rpow_neg]

/-- Drugače, z analogijo: q · q · q = 8 ⟺ q = 2 (realna rešitev je ena sama), 2 = 8^(1/3); 2 · 2 = 4 = 8^(2/3).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#analogija-klik
besedilo: »Če tretjina klika poveča za faktor $q$, mora veljati $q \cdot q \cdot q = 8$, torej $q = 2 = 8^{\frac{1}{3}}$. Dve tretjini klika povečata za $2 \cdot 2 = 4 = 8^{\frac{2}{3}}$.« -/
theorem analogija_klik : (∀ q : ℝ, q * q * q = 8 ↔ q = 2) ∧ (2 : ℝ) = (8 : ℝ) ^ (1 / 3 : ℝ) ∧ (2 : ℝ) * 2 = 4 ∧
    (4 : ℝ) = (8 : ℝ) ^ (2 / 3 : ℝ) :=
  ⟨fun q => by rw [show q * q * q = q ^ 3 by ring]; exact analogija.1 q, k8_3.symm, by norm_num, osem_dve_tretjini.symm⟩

/-- Drugače, na sliki (tabela): √0 = 0, √1 = 1, √4 = 2, √9 = 3 ter 0·√0 = 0, 1·√1 = 1, 4·√4 = 8,
9·√9 = 27; vsi grafi gredo skozi (1, 1) (1^r = 1) in pri r > 0 skozi (0, 0).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#slika-tabela
besedilo: »| $0$ | $0$ | $0$ | $0$ | | $1$ | $1$ | $1$ | $1$ | | $4$ | $2$ | $4$ | $8$ | | $9$ | $3$ | $9$ | $27$ | Vsi trije grafi gredo skozi točki $(0, 0)$ in $(1, 1)$, ker je $1^r = 1$ za vsak eksponent.« -/
theorem slika_tabela :
    Real.sqrt 0 = 0 ∧ Real.sqrt 1 = 1 ∧ Real.sqrt 4 = 2 ∧ Real.sqrt 9 = 3 ∧
    (0 : ℝ) * Real.sqrt 0 = 0 ∧ (1 : ℝ) * Real.sqrt 1 = 1 ∧ (4 : ℝ) * Real.sqrt 4 = 8 ∧
    (9 : ℝ) * Real.sqrt 9 = 27 ∧ (∀ r : ℝ, (1 : ℝ) ^ r = 1) ∧ (∀ r : ℝ, 0 < r → (0 : ℝ) ^ r = 0) := by
  have h4 : Real.sqrt 4 = 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h9 : Real.sqrt 9 = 3 := by
    rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨Real.sqrt_zero, Real.sqrt_one, h4, h9, by simp, by simp, by rw [h4]; norm_num,
    by rw [h9]; norm_num, fun r => Real.one_rpow r, fun r hr => Real.zero_rpow hr.ne'⟩
example := (slika_tabela.2.2.2.2.2.2.2.2.2) (1 / 2) (by norm_num)

/-- Drugače, na sliki: za x > 1 je graf višje, čim večji je eksponent (r < s ⟹ x^r < x^s); med 0 in 1
je obratno (r < s ⟹ x^s < x^r); posebej je za 0 < x < 1 √x nad premico y = x, x√x pa pod njo.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#slika-primerjava
besedilo: »Za $x > 1$ je graf višje, čim večji je eksponent. Med $0$ in $1$ je ravno obratno: tam je $\sqrt{x}$ nad premico $y = x$, $x\sqrt{x}$ pa pod njo.« -/
theorem slika_primerjava (x r s : ℝ) (hrs : r < s) :
    (1 < x → x ^ r < x ^ s) ∧ (0 < x → x < 1 → x ^ s < x ^ r) ∧
    (0 < x → x < 1 → x < Real.sqrt x ∧ x * Real.sqrt x < x) := by
  refine ⟨fun hx => (Real.rpow_lt_rpow_left_iff hx).mpr hrs,
    fun hx0 hx1 => (Real.rpow_lt_rpow_left_iff_of_base_lt_one hx0 hx1).mpr hrs,
    fun hx0 hx1 => ?_⟩
  have hs : Real.sqrt x < 1 := by
    rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
    exact Real.sqrt_lt_sqrt hx0.le hx1
  have hsx : x = Real.sqrt x * Real.sqrt x := (Real.mul_self_sqrt hx0.le).symm
  have hs0 : 0 < Real.sqrt x := Real.sqrt_pos.mpr hx0
  constructor
  · nlinarith
  · nlinarith
/-- Predpostavke trditve `slika_primerjava` se dajo izpolniti (x = 1/4 ali x = 4, r = 1/2, s = 3/2). -/
example : (1 / 2 : ℝ) < 3 / 2 ∧ (1 : ℝ) < 4 ∧ (0 : ℝ) < 1 / 4 ∧ (1 / 4 : ℝ) < 1 := by norm_num
/-- Predpostavke trditve `slika_primerjava` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 / 2 : ℝ) < 3 / 2 ∧ (1 : ℝ) < 4 ∧ (0 : ℝ) < 1 / 4 ∧ (1 / 4 : ℝ) < 1 := by norm_num
  slika_primerjava (hrs := w.1)

/-- Drugače, na sliki: pri eksponentu med 0 in 1 graf raste vedno počasneje (strogo konkavna funkcija
na [0, ∞)), pri eksponentu nad 1 pa vedno hitreje (strogo konveksna).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#slika-ukrivljenost
besedilo: »Pri eksponentu med $0$ in $1$ graf raste vedno počasneje in se upogiba navzdol, pri eksponentu nad $1$ pa raste vedno hitreje.« -/
theorem slika_ukrivljenost (p : ℝ) :
    (0 < p → p < 1 → StrictConcaveOn ℝ (Set.Ici 0) fun x : ℝ => x ^ p) ∧
    (1 < p → StrictConvexOn ℝ (Set.Ici 0) fun x : ℝ => x ^ p) :=
  ⟨fun h0 h1 => Real.strictConcaveOn_rpow h0 h1, fun h => strictConvexOn_rpow h⟩
/-- Predpostavke trditve `slika_ukrivljenost` se dajo izpolniti (p = 1/2 in p = 3/2). -/
example : (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1 ∧ (1 : ℝ) < 3 / 2 := by norm_num
example := And.intro (((slika_ukrivljenost (1 / 2)).1) (by norm_num) (by norm_num)) (((slika_ukrivljenost (3 / 2)).2) (by norm_num))

/-- Drugače, glasba: za q > 0 je q¹² = 2 ⟺ q = 2^(1/12); 2^(1/12) ≈ 1,0595; 440·1,0595 ≈ 466,2;
kvinta 2^(7/12) ≈ 1,498, kar je za manj kot 0,002 oddaljeno od 3/2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#glasba
besedilo: »za katerega velja $q^{12} = 2$. Torej je $q = 2^{\frac{1}{12}} = \sqrt[12]{2} \approx 1{,}0595$. Če ima ton A frekvenco $440\,\text{Hz}$, ima ton pol tona višje frekvenco približno $440\,\text{Hz} \cdot 1{,}0595 \approx 466{,}2\,\text{Hz}$. Kvinta je $7$ poltonov, zato je razmerje frekvenc $2^{\frac{7}{12}} \approx 1{,}498$, kar je zelo blizu razmerja $\dfrac{3}{2}$« -/
theorem glasba :
    (∀ q : ℝ, 0 < q → (q ^ 12 = 2 ↔ q = (2 : ℝ) ^ (1 / 12 : ℝ))) ∧
    (1.05945 < (2 : ℝ) ^ (1 / 12 : ℝ) ∧ (2 : ℝ) ^ (1 / 12 : ℝ) < 1.05955) ∧
    (466.15 < (440 : ℝ) * 1.0595 ∧ (440 : ℝ) * 1.0595 < 466.25) ∧
    (1.4975 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.4985) ∧
    |(2 : ℝ) ^ (7 / 12 : ℝ) - 3 / 2| < 0.002 := by
  have h7 : 1.4975 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.4985 :=
    koren_med (p := 7) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  have h7' : 1.4983 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.4984 :=
    koren_med (p := 7) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  refine ⟨fun q hq => ⟨fun h => ?_, fun h => ?_⟩, ?_, by norm_num, h7, ?_⟩
  · rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hq.le]; norm_num
  · rw [h, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  · exact koren_med (p := 1) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · rw [abs_lt]; constructor <;> linarith [h7'.1, h7'.2]
example := (glasba.1) ((2 : ℝ) ^ (1 / 12 : ℝ)) (by positivity)

/-- Drugače, planeti: za T, a > 0 je T² = a³ ⟺ a = T^(2/3); za Mars 1,88^(2/3) ≈ 1,52.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kepler
besedilo: »$T^2 = a^3$. Od tod je $a = T^{\frac{2}{3}}$. Mars obkroži Sonce v $1{,}88$ leta, zato je od Sonca oddaljen približno $1{,}88^{\frac{2}{3}} \approx 1{,}52$ astronomske enote.« -/
theorem kepler :
    (∀ T a : ℝ, 0 < T → 0 < a → (T ^ 2 = a ^ 3 ↔ a = T ^ (2 / 3 : ℝ))) ∧
    (1.515 < (1.88 : ℝ) ^ (2 / 3 : ℝ) ∧ (1.88 : ℝ) ^ (2 / 3 : ℝ) < 1.525) := by
  refine ⟨fun T a hT ha => ⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · have e : a = (a ^ 3) ^ (1 / 3 : ℝ) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
    rw [e, ← h, ← Real.rpow_natCast, ← Real.rpow_mul hT.le]; norm_num
  · rw [h, ← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul hT.le]; norm_num
  · exact koren_med (p := 2) (q := 3) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
example := (kepler.1) 8 4 (by norm_num) (by norm_num)

/-- Drugače, korak za korakom, 1: 32^(−3/5) = 1/32^(3/5) (obratna vrednost).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak32-minus
besedilo: »Minus v eksponentu pomeni obratno vrednost: $32^{-\frac{3}{5}} = \dfrac{1}{32^{\frac{3}{5}}}$.« -/
theorem korak32_minus : (32 : ℝ) ^ (-(3 / 5) : ℝ) = 1 / (32 : ℝ) ^ (3 / 5 : ℝ) ∧ ∀ a r : ℝ, 0 < a → a ^ (-r) = 1 / a ^ r :=
  ⟨negativni 32 (by norm_num) _, fun a r ha => negativni a ha r⟩
example := (korak32_minus.2) 32 (3 / 5) (by norm_num)

/-- Drugače, korak za korakom, 2: ⁵√32 = 2, ker je 2⁵ = 32; 2 je tudi edini peti koren.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak32-koren
besedilo: »Imenovalec ulomka v eksponentu je $5$, zato potrebujemo peti koren: $\sqrt[5]{32} = 2$, ker je $2^5 = 32$.« -/
theorem korak32_koren : (2 : ℝ) ^ 5 = 32 ∧ ∀ b : ℝ, JeKoren 5 32 b ↔ b = 2 := by
  refine ⟨by norm_num, fun b => ⟨fun h => ?_, fun h => by subst h; exact ⟨by norm_num, by norm_num⟩⟩⟩
  exact (pow_left_inj₀ h.1 (by norm_num) (by norm_num : (5 : ℕ) ≠ 0)).mp (by rw [h.2]; norm_num)

/-- Drugače, korak za korakom, 3: 32^(3/5) = (⁵√32)³ = 2³ = 8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak32-potenca
besedilo: »Števec je $3$, zato rezultat korena potenciramo na tretjo: $2^3 = 8$.« -/
theorem korak32_potenca : (32 : ℝ) ^ (3 / 5 : ℝ) = 2 ^ 3 ∧ (2 : ℝ) ^ 3 = 8 := by
  have := (definicija_koren (a := 32) (by norm_num) 3 (n := 5) (by norm_num)).2 2 ⟨by norm_num, by norm_num⟩
  exact ⟨by norm_num at this ⊢, by norm_num⟩

/-- Drugače, korak za korakom: 32^(−3/5) = 1/32^(3/5), ⁵√32 = 2, 32^(3/5) = 2³ = 8,
32^(−3/5) = 1/8 = 0,125.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak32
besedilo: »Torej je $32^{\frac{3}{5}} = 8$ in $32^{-\frac{3}{5}} = \dfrac{1}{8} = 0{,}125$.« -/
theorem korak32 : (32 : ℝ) ^ (-3 / 5 : ℝ) = 0.125 := by
  have k : (32 : ℝ) ^ (1 / 5 : ℝ) = 2 := by
    rw [show (32 : ℝ) = 2 ^ (5 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  calc (32 : ℝ) ^ (-3 / 5 : ℝ) = 1 / (32 : ℝ) ^ (3 / 5 : ℝ) := by
        rw [show (-3 / 5 : ℝ) = -(3 / 5) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div]
    _ = 1 / ((32 : ℝ) ^ (1 / 5 : ℝ)) ^ 3 := by
        rw [← Real.rpow_natCast ((32 : ℝ) ^ (1 / 5 : ℝ)), ← Real.rpow_mul (by norm_num)]; norm_num
    _ = 1 / 2 ^ 3 := by rw [k]
    _ = 1 / 8 := by norm_num
    _ = 0.125 := by norm_num

/-- Drugače, korak za korakom: ∛x·⁶√x = x^(1/3)·x^(1/6) = x^(2/6 + 1/6) = x^(3/6) = x^(1/2) = √x
(x > 0); preverjanje za x = 64: 4·2 = 8 = √64.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak-koreni
besedilo: »Prevedemo v potence: $x^{\frac{1}{3}} \cdot x^{\frac{1}{6}}$. 2. Pri množenju seštejemo eksponente: $\dfrac{1}{3} + \dfrac{1}{6} = \dfrac{2}{6} + \dfrac{1}{6} = \dfrac{3}{6} = \dfrac{1}{2}$. 3. Rezultat je $x^{\frac{1}{2}} = \sqrt{x}$.« -/
theorem korak_koreni (x : ℝ) (hx : 0 < x) :
    x ^ (1 / 3 : ℝ) * x ^ (1 / 6 : ℝ) = Real.sqrt x := by
  calc x ^ (1 / 3 : ℝ) * x ^ (1 / 6 : ℝ) = x ^ ((2 / 6 : ℝ) + 1 / 6) := by
        rw [← Real.rpow_add hx]; norm_num
    _ = x ^ (3 / 6 : ℝ) := by norm_num
    _ = x ^ (1 / 2 : ℝ) := by norm_num
    _ = Real.sqrt x := (Real.sqrt_eq_rpow x).symm
/-- Predpostavke trditve `korak_koreni` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 64 := by norm_num
  korak_koreni (hx := w)

/-- Drugače, korak za korakom, 2: 1/3 + 1/6 = 2/6 + 1/6 = 3/6 = 1/2, zato je x^(1/3) · x^(1/6) = x^(1/2).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak-eksponent
besedilo: »Pri množenju seštejemo eksponente: $\dfrac{1}{3} + \dfrac{1}{6} = \dfrac{2}{6} + \dfrac{1}{6} = \dfrac{3}{6} = \dfrac{1}{2}$.« -/
theorem korak_eksponent (x : ℝ) (hx : 0 < x) : x ^ (1 / 3 : ℝ) * x ^ (1 / 6 : ℝ) = x ^ (1 / 3 + 1 / 6 : ℝ) ∧
    (1 / 3 + 1 / 6 : ℝ) = 2 / 6 + 1 / 6 ∧ (2 / 6 + 1 / 6 : ℝ) = 3 / 6 ∧ (3 / 6 : ℝ) = 1 / 2 :=
  ⟨(Real.rpow_add hx _ _).symm, by norm_num, by norm_num, by norm_num⟩
example := korak_eksponent 64 (by norm_num)

/-- Drugače, korak za korakom, 3: ∛x · ⁶√x = x^(1/2) = √x za x > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak-rezultat
besedilo: »Rezultat je $x^{\frac{1}{2}} = \sqrt{x}$.« -/
theorem korak_rezultat {x b c : ℝ} (hx : 0 < x) (hb : JeKoren 3 x b) (hc : JeKoren 6 x c) :
    b * c = x ^ (1 / 2 : ℝ) ∧ x ^ (1 / 2 : ℝ) = Real.sqrt x := by
  have e1 := (jeKoren_iff hx.le (by norm_num)).mp hb
  have e2 := (jeKoren_iff hx.le (by norm_num)).mp hc
  push_cast at e1 e2
  exact ⟨by rw [e1, e2, korak_koreni x hx, Real.sqrt_eq_rpow], (Real.sqrt_eq_rpow x).symm⟩
example := korak_rezultat (x := 64) (b := 4) (c := 2) (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Drugače, korak za korakom (preverjanje za x = 64): ∛64 = 4, ⁶√64 = 2, 4·2 = 8 in √64 = 8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#korak64
besedilo: »Preverjanje za $x = 64$: $\sqrt[3]{64} \cdot \sqrt[6]{64} = 4 \cdot 2 = 8$ in $\sqrt{64} = 8$.« -/
theorem korak64 : (64 : ℝ) ^ (1 / 3 : ℝ) = 4 ∧ (64 : ℝ) ^ (1 / 6 : ℝ) = 2 ∧ (4 : ℝ) * 2 = 8 ∧
    Real.sqrt 64 = 8 := by
  refine ⟨?_, ?_, by norm_num, ?_⟩
  · rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  · rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Drugače, bolj natančno (definicija je dobra): če je b ≥ 0 in bⁿ = aᵐ (n, k ≥ 1), je tudi
b^(nk) = a^(mk); po `koren_enolicen` je b torej n-ti koren števila aᵐ in hkrati nk-ti koren števila
a^(mk). Eksponenta m/n in mk/(nk) sta enaka.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#dobra-definicija
besedilo: »Potem je $b^{nk} = \left(b^n\right)^k = a^{mk}$, zato je $b$ tudi pozitivni $nk$-ti koren števila $a^{mk}$, torej $\sqrt[nk]{a^{mk}} = b$.« -/
theorem dobra_definicija (a b : ℝ) (m : ℤ) (n k : ℕ) (hb : 0 ≤ b) (hn : n ≠ 0)
    (h : b ^ n = a ^ m) (hk : k ≠ 0) :
    b ^ (n * k) = a ^ (m * k) ∧ b = (a ^ m) ^ ((1 : ℝ) / n) ∧
      b = (a ^ (m * k)) ^ ((1 : ℝ) / ((n * k : ℕ) : ℝ)) ∧
      ((m : ℝ) * k) / ((n : ℝ) * k) = (m : ℝ) / n := by
  have h1 : b ^ (n * k) = a ^ (m * k) := by rw [pow_mul, h, zpow_mul, zpow_natCast]
  have hnk : n * k ≠ 0 := Nat.mul_ne_zero hn hk
  refine ⟨h1, ?_, ?_, ?_⟩
  · exact (koren_enolicen (h ▸ pow_nonneg hb n) hb hn).mp h
  · exact (koren_enolicen (h1 ▸ pow_nonneg hb (n * k)) hb hnk).mp h1
  · have hk' : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hk
    rw [mul_div_mul_right _ _ hk']
/-- Predpostavke trditve `dobra_definicija` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 4 ∧ (3 : ℕ) ≠ 0 ∧ (4 : ℝ) ^ 3 = (8 : ℝ) ^ (2 : ℤ) ∧ (2 : ℕ) ≠ 0 := by norm_num
  dobra_definicija (hb := w.1) (hn := w.2.1) (h := w.2.2.1) (hk := w.2.2.2)

/-- Drugače, bolj natančno: pri r = p/n, s = q/n je c = a^r · a^s > 0, cⁿ = (a^(p/n))ⁿ · (a^(q/n))ⁿ = aᵖ · a^q = a^(p+q), zato je c =
ⁿ√(a^(p+q)) = a^((p+q)/n) = a^(r+s); vsaki racionalni števili imata skupni imenovalec.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#pravilo-produkt-dokaz
besedilo: »**Pravilo za produkt potenc.** Naj bo $r = \dfrac{p}{n}$ in $s = \dfrac{q}{n}$ (ulomka vedno lahko zapišemo s skupnim imenovalcem). Število $c = a^r \cdot a^s$ je pozitivno in velja $c^n = \left(a^{\frac{p}{n}}\right)^n \cdot \left(a^{\frac{q}{n}}\right)^n = a^p \cdot a^q = a^{p+q}$. Zato je $c = \sqrt[n]{a^{p+q}} = a^{\frac{p+q}{n}} = a^{r+s}$.« -/
theorem pravilo_produkt_dokaz {a r s : ℝ} (ha : 0 < a) (p q : ℤ) {n : ℕ} (hn : n ≠ 0) (hr : r = (p : ℝ) / n) (hs : s = (q : ℝ) / n) :
    0 < a ^ r * a ^ s ∧ (a ^ r * a ^ s) ^ n = (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n ∧
    (a ^ ((p : ℝ) / n)) ^ n * (a ^ ((q : ℝ) / n)) ^ n = a ^ p * a ^ q ∧ a ^ p * a ^ q = a ^ (p + q) ∧
    JeKoren n (a ^ (p + q)) (a ^ r * a ^ s) ∧ a ^ r * a ^ s = a ^ (((p + q : ℤ) : ℝ) / n) ∧
    a ^ (((p + q : ℤ) : ℝ) / n) = a ^ (r + s) ∧
    ∀ u v : ℚ, ∃ (p' q' : ℤ) (n' : ℕ), n' ≠ 0 ∧ (u : ℝ) = (p' : ℝ) / n' ∧ (v : ℝ) = (q' : ℝ) / n' := by
  subst hr hs
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := produkt_koraki ha p q hn
  exact ⟨h1, h2, h3, h4, h5, h6, by push_cast; rw [add_div], skupni_imenovalec⟩
example := pravilo_produkt_dokaz (a := 2) (r := 4 / 12) (s := 9 / 12) (by norm_num) 4 9 (n := 12) (by norm_num) (by norm_num) (by norm_num)

/-- Drugače, bolj natančno (iracionalni eksponenti): 2^1,4 < 2^1,41 < 2^1,414 < 2^√2 (potence naraščajo proti 2^√2, vsaka je
torej bližje) in vse so manjše od 2^1,5.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#iracionalni
besedilo: »Potenco $2^{\sqrt{2}}$ lahko razumemo kot število, ki ga vedno bolj natančno približujejo potence $2^{1{,}4}$, $2^{1{,}41}$, $2^{1{,}414}$, … z racionalnimi eksponenti.« -/
theorem iracionalni : (2 : ℝ) ^ (1.4 : ℝ) < (2 : ℝ) ^ (1.41 : ℝ) ∧
    (2 : ℝ) ^ (1.41 : ℝ) < (2 : ℝ) ^ (1.414 : ℝ) ∧ (2 : ℝ) ^ (1.414 : ℝ) < (2 : ℝ) ^ (1.5 : ℝ) ∧
    (2 : ℝ) ^ (1.414 : ℝ) < (2 : ℝ) ^ Real.sqrt 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> refine (Real.rpow_lt_rpow_left_iff (by norm_num)).mpr ?_
  · norm_num
  · norm_num
  · norm_num
  · rw [Real.lt_sqrt (by norm_num)]; norm_num

/-- Drugače, bolj natančno: 2^√2 leži med 2^1,414 in 2^1,415 (1,414 < √2 < 1,415, potenca z osnovo 2 narašča); zaporedje potenc 2^d, kjer je
d = ⌊√2 · 10ᵏ⌋/10ᵏ racionalni približek števila √2 na k decimalk (k = 1, 2, 3: 1,4, 1,41, 1,414), konvergira k 2^√2.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#iracionalni-meje
besedilo: »Potenco $2^{\sqrt{2}}$ lahko razumemo kot število, ki ga vedno bolj natančno približujejo potence $2^{1{,}4}$, $2^{1{,}41}$, $2^{1{,}414}$, … z racionalnimi eksponenti.« -/
theorem iracionalni_meje : (2 : ℝ) ^ (1.414 : ℝ) < (2 : ℝ) ^ Real.sqrt 2 ∧
    (2 : ℝ) ^ Real.sqrt 2 < (2 : ℝ) ^ (1.415 : ℝ) ∧
    (⌊Real.sqrt 2 * 10 ^ 1⌋₊ = 14 ∧ ⌊Real.sqrt 2 * 10 ^ 2⌋₊ = 141 ∧ ⌊Real.sqrt 2 * 10 ^ 3⌋₊ = 1414) ∧
    Filter.Tendsto (fun k : ℕ => (2 : ℝ) ^ ((⌊Real.sqrt 2 * 10 ^ k⌋₊ : ℝ) / 10 ^ k)) Filter.atTop (nhds ((2 : ℝ) ^ Real.sqrt 2)) := by
  have h1 : (1.414 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : Real.sqrt 2 < 1.415 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hm : Filter.Tendsto (fun k : ℕ => (⌊Real.sqrt 2 * 10 ^ k⌋₊ : ℝ) / 10 ^ k) Filter.atTop (nhds (Real.sqrt 2)) :=
    (tendsto_nat_floor_mul_div_atTop (Real.sqrt_nonneg 2)).comp (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 10))
  refine ⟨(Real.rpow_lt_rpow_left_iff (by norm_num)).mpr h1, (Real.rpow_lt_rpow_left_iff (by norm_num)).mpr h2, ⟨?_, ?_, ?_⟩,
    (Real.continuous_const_rpow (by norm_num : (2 : ℝ) ≠ 0)).continuousAt.tendsto.comp hm⟩ <;>
  · rw [Nat.floor_eq_iff (by positivity)]; constructor <;> push_cast <;> linarith

/-! ## Preveri se -/

/-- Preveri se 1: ∜(a³) = a^(3/4) = (∜a)³ = a^(6/8) (a > 0), a^(4/3) = ∛(a⁴) pa ni enako
(npr. za a = 2 je 2^(3/4) < 2^(4/3)).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz1
besedilo: »V $a^{\frac{4}{3}}$ sta števec in imenovalec zamenjana: to je $\sqrt[3]{a^4}$. Imenovalec eksponenta je stopnja korena.« -/
theorem kviz1 (a : ℝ) (ha : 0 < a) :
    (a ^ 3) ^ (1 / 4 : ℝ) = a ^ (3 / 4 : ℝ) ∧ a ^ (3 / 4 : ℝ) = (a ^ (1 / 4 : ℝ)) ^ 3 ∧
    a ^ (3 / 4 : ℝ) = a ^ (6 / 8 : ℝ) ∧ a ^ (4 / 3 : ℝ) = (a ^ 4) ^ (1 / 3 : ℝ) ∧
    (2 : ℝ) ^ (3 / 4 : ℝ) < (2 : ℝ) ^ (4 / 3 : ℝ) := by
  refine ⟨?_, ?_, by norm_num, ?_, (Real.rpow_lt_rpow_left_iff (by norm_num)).mpr (by norm_num)⟩
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le]; norm_num
/-- Predpostavke trditve `kviz1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 2 := by norm_num
  kviz1 (ha := w)

/-- Preveri se 1 (povratna informacija): 6/8 = 3/4, zato je a^(6/8) = a^(3/4) = ∜(a³); razširitev ulomka m/n s k ≥ 1 potence ne spremeni.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz1-razsirjen
besedilo: »To je enako, ker je $\frac{6}{8} = \frac{3}{4}$; okrajšan ali razširjen ulomek da isto potenco.« -/
theorem kviz1_razsirjen (a : ℝ) (ha : 0 < a) : (6 / 8 : ℝ) = 3 / 4 ∧ JeKoren 4 (a ^ 3) (a ^ (6 / 8 : ℝ)) ∧
    ∀ (m : ℤ) (n k : ℕ), k ≠ 0 → a ^ (((m * k : ℤ) : ℝ) / ((n * k : ℕ) : ℝ)) = a ^ ((m : ℝ) / n) := by
  refine ⟨by norm_num, by rw [show (6 / 8 : ℝ) = 3 / 4 by norm_num]; exact (primer2_potence a ha).2.2, fun m n k hk => ?_⟩
  push_cast; rw [mul_div_mul_right _ _ (Nat.cast_ne_zero.mpr hk)]
example := ((kviz1_razsirjen 2 (by norm_num)).2.2) 3 4 2 (by norm_num)

/-- Preveri se 2: 64^(2/3) = (∛64)² = 4² = 16; napačni odgovori: 64·2/3 ≈ 42,7, √64 = 8,
64^(3/2) = 512.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz2
besedilo: »$64^{\frac{2}{3}} = \left(\sqrt[3]{64}\right)^2 = 4^2 = 16$.« -/
theorem kviz2 : (64 : ℝ) ^ (2 / 3 : ℝ) = 16 ∧ (42.65 : ℝ) < 64 * (2 / 3) ∧ (64 : ℝ) * (2 / 3) < 42.75 ∧
    Real.sqrt 64 = 8 ∧ (64 : ℝ) ^ (3 / 2 : ℝ) = 512 := by
  refine ⟨?_, by norm_num, by norm_num, ?_, ?_⟩
  · calc (64 : ℝ) ^ (2 / 3 : ℝ) = ((64 : ℝ) ^ (1 / 3 : ℝ)) ^ 2 := by
          rw [← Real.rpow_natCast ((64 : ℝ) ^ (1 / 3 : ℝ)), ← Real.rpow_mul (by norm_num)]
          norm_num
      _ = 4 ^ 2 := by rw [korak64.1]
      _ = 16 := by norm_num
  · exact korak64.2.2.2
  · rw [show (64 : ℝ) = 2 ^ (6 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num

/-- Preveri se 2 (napačna pot 8): √64 = 8, kar ni 64^(2/3) = 16; kvadratni koren je potenca 64^(1/2).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz2-kvadratni
besedilo: »$8 = \sqrt{64}$: vzel si kvadratni koren in pozabil na števec $2$ ter stopnjo $3$.« -/
theorem kviz2_kvadratni : (8 : ℝ) = Real.sqrt 64 ∧ Real.sqrt 64 = (64 : ℝ) ^ (1 / 2 : ℝ) ∧ (64 : ℝ) ^ (2 / 3 : ℝ) ≠ 8 :=
  ⟨kviz2.2.2.2.1.symm, Real.sqrt_eq_rpow 64, by rw [kviz2.1]; norm_num⟩

/-- Preveri se 2 (napačna pot 512): 64^(3/2) = 512, kar ni 64^(2/3) = 16.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz2-zamenjava
besedilo: »$512 = 64^{\frac{3}{2}}$: števec in imenovalec sta zamenjana.« -/
theorem kviz2_zamenjava : (512 : ℝ) = (64 : ℝ) ^ (3 / 2 : ℝ) ∧ (64 : ℝ) ^ (2 / 3 : ℝ) ≠ 512 :=
  ⟨kviz2.2.2.2.2.symm, by rw [kviz2.1]; norm_num⟩

/-- Preveri se 3: a^(−r) = 1/a^r (a > 0); 49^(−1/2) = 1/√49 = 1/7; 4^(1/2) = 2, 4^(−1/2) = 1/2;
vrednost se ne spremeni (a^(−r) = a^r) natanko pri a = 1 ali r = 0 (`kviz3_enako`).
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz3
besedilo: »Velja $a^{-r} = \dfrac{1}{a^r}$, zato je na primer $49^{-\frac{1}{2}} = \dfrac{1}{\sqrt{49}} = \dfrac{1}{7}$.« -/
theorem kviz3 : (∀ a r : ℝ, 0 < a → a ^ (-r) = 1 / a ^ r) ∧
    (49 : ℝ) ^ (-1 / 2 : ℝ) = 1 / Real.sqrt 49 ∧ Real.sqrt 49 = 7 ∧
    (4 : ℝ) ^ (1 / 2 : ℝ) = 2 ∧ (4 : ℝ) ^ (-1 / 2 : ℝ) = 1 / 2 := by
  refine ⟨fun a r ha => negativni a ha r, ?_, ?_, k4_2, ?_⟩
  · rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg (by norm_num), inv_eq_one_div,
      Real.sqrt_eq_rpow]
  · rw [show (49 : ℝ) = 7 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg (by norm_num), k4_2]; norm_num
example := (kviz3.1) 4 (1 / 2) (by norm_num)

/-- Preveri se 3: za a > 0 je a^(−r) = a^r natanko tedaj, ko je a = 1 ali r = 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz3-enako
besedilo: »Spremeni se, razen pri $a = 1$ ali $r = 0$« -/
theorem kviz3_enako (a r : ℝ) (ha : 0 < a) : a ^ (-r) = a ^ r ↔ a = 1 ∨ r = 0 := by
  rw [Real.rpow_def_of_pos ha, Real.rpow_def_of_pos ha, Real.exp_eq_exp]
  constructor
  · intro h
    have h2 : Real.log a * r = 0 := by linarith
    rcases mul_eq_zero.mp h2 with h3 | h3
    · left
      rcases Real.log_eq_zero.mp h3 with h4 | h4 | h4 <;> [linarith; exact h4; linarith]
    · exact Or.inr h3
  · rintro (h | h)
    · simp [h]
    · simp [h]
/-- Predpostavke trditve `kviz3_enako` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 4 := by norm_num
  kviz3_enako (ha := w)

/-- Preveri se 4: √a·∜a = a^(1/2 + 1/4) = a^(3/4) (a > 0), ne a^(1/8); za a = 16 je √16·∜16 = 4·2 = 8,
16^(1/8) = √2 pa ni 8.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz4
besedilo: »Pri množenju potenc z isto osnovo eksponente **seštejemo**: $a^{\frac{1}{2} + \frac{1}{4}} = a^{\frac{3}{4}} = \sqrt[4]{a^3}$.« -/
theorem kviz4 (a : ℝ) (ha : 0 < a) :
    Real.sqrt a * a ^ (1 / 4 : ℝ) = a ^ (3 / 4 : ℝ) ∧ (16 : ℝ) ^ (1 / 8 : ℝ) = Real.sqrt 2 ∧
    Real.sqrt 16 * (16 : ℝ) ^ (1 / 4 : ℝ) = 8 ∧ Real.sqrt 2 ≠ 8 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Real.sqrt_eq_rpow, ← Real.rpow_add ha]; norm_num
  · rw [Real.sqrt_eq_rpow, show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  · rw [lestev.2.2.2.2.2, k16_4]; norm_num
  · intro h
    have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    rw [h] at h2; norm_num at h2
/-- Predpostavke trditve `kviz4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 16 := by norm_num
  kviz4 (ha := w)

/-- Preveri se 4 (povratna informacija, korak 1): √a = a^(1/2) in ∜a = a^(1/4) za a > 0.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz4-korak1
besedilo: »Korak 1 je pravilen: $\sqrt{a} = a^{\frac{1}{2}}$ in $\sqrt[4]{a} = a^{\frac{1}{4}}$.« -/
theorem kviz4_korak1 (a : ℝ) (ha : 0 < a) : Real.sqrt a = a ^ (1 / 2 : ℝ) ∧ ∀ b : ℝ, JeKoren 4 a b ↔ b = a ^ (1 / 4 : ℝ) :=
  ⟨Real.sqrt_eq_rpow a, fun _ => by rw [jeKoren_iff ha.le (by norm_num)]; norm_num⟩
example := kviz4_korak1 16 (by norm_num)

/-- Preveri se 4 (povratna informacija, preizkus): √16 = 4, ∜16 = 2, 4 · 2 = 8, ⁸√16 = √2 ≠ 8; zato √a · ∜a = ⁸√a ne velja.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz4-preizkus
besedilo: »Preizkus z $a = 16$: $\sqrt{16} \cdot \sqrt[4]{16} = 4 \cdot 2 = 8$, $\sqrt[8]{16} = \sqrt{2}$ pa ni $8$.« -/
theorem kviz4_preizkus : Real.sqrt 16 = 4 ∧ JeKoren 4 16 2 ∧ Real.sqrt 16 * 2 = 4 * 2 ∧ (4 : ℝ) * 2 = 8 ∧
    JeKoren 8 16 (Real.sqrt 2) ∧ Real.sqrt 2 ≠ 8 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨lestev.2.2.2.2.2, ⟨by norm_num, by norm_num⟩, by rw [lestev.2.2.2.2.2], by norm_num, ⟨Real.sqrt_nonneg 2, ?_⟩,
    (kviz4 1 one_pos).2.2.2⟩
  rw [show Real.sqrt 2 ^ 8 = (Real.sqrt 2 ^ 2) ^ 4 by ring, h2]; norm_num

/-- Preveri se 5: 162·50/3600 = 8100/3600 = 2,25 in 2,25^(1/2) = √2,25 = 1,5 m²; napačni odgovori:
2,25/2 ≈ 1,1 in 2,25² ≈ 5,1.
trditev: MAT-SS-2/potence-z-racionalnimi-eksponenti#kviz5
besedilo: »$\dfrac{162 \cdot 50}{3600} = \dfrac{8100}{3600} = 2{,}25$ in $2{,}25^{\frac{1}{2}} = \sqrt{2{,}25} = 1{,}5$, torej $S = 1{,}5\,\mathrm{m^2}$.« -/
theorem kviz5 : (162 : ℝ) * 50 / 3600 = 8100 / 3600 ∧ (8100 : ℝ) / 3600 = 2.25 ∧
    (2.25 : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt 2.25 ∧ Real.sqrt 2.25 = 1.5 ∧
    (1.05 : ℝ) < 2.25 / 2 ∧ (2.25 : ℝ) / 2 < 1.15 ∧ (5.05 : ℝ) < 2.25 ^ 2 ∧ (2.25 : ℝ) ^ 2 < 5.15 := by
  refine ⟨by norm_num, by norm_num, (Real.sqrt_eq_rpow _).symm, ?_, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  rw [show (2.25 : ℝ) = 1.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `napaka_negativni` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  napaka_negativni.2.2.2 25 (1 / 2) (by norm_num)

end Evklid.Lekcije.MAT_SS_2.PotenceZRacionalnimiEksponenti
