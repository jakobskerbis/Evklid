/-
vir: content/lessons/MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti.md
sha256: 0d4b3dfa63f77be4f92ff2ea9320556b4a03bedd631e49068ae6ea444fa49133
Model: osnove so realna števila, naravni eksponent je v ℕ, celi v ℤ (zpow), decimalna števila so točna racionalna
števila v ℝ. »n enakih faktorjev a« je zmnožek seznama `List.replicate n a`; `Znan x a n` pomeni znanstveni zapis
x = a · 10ⁿ z 1 ≤ a < 10. V Leanu je 0⁰ = 1 in 0⁻ⁿ = 0, zato vsa pravila s celimi eksponenti nosijo lekcijin pogoj
a ≠ 0 (b ≠ 0), čeprav ga Lean pri nekaterih ne potrebuje; dokazano je, da pri a ≠ 0 iz pravila za deljenje oz. množenje
sledi a⁰ = 1, pri a = 0 pa 0ⁿ · y = 0ⁿ za n ≥ 1 velja za vsak y, zato a⁰ ne določi. Možnosti (met kocke,
ključavnica) so funkcije Fin k → Fin m. Stolpnica: v nadstropju k piše `nad k` = 10ᵏ. Enote so faktorji ali izpuščene
(t = 10³ kg, km = 10³ m); podatki naloge so definicije ali predpostavke. »≈« je dokazan kot napaka največ pol
enote zadnjega mesta.
Ni v Leanu: poimenovanja (osnova, eksponent, vrednost potence, branje »a na n«), vrstni red računskih operacij in
postopek poenostavljanja kot navodila (dokazani so računi, npr. 3 + 2·4² = 35); »0⁰ in 0⁻ⁿ nista definirana« in »ničta
potenca in negativni eksponent sta dogovor« (dokazano: dogovor je edini, ki ohrani pravila); definicijski stavek
»za a ≠ 0 in naravno n definiramo«; »aᵐ + aⁿ v splošnem ne moremo zapisati kot eno potenco« (dokazano za primer
10² + 10³ = 1100); resničnost podatkov iz besedila (razdalja do Sonca, premer atoma, število žogic, količina krvi, obseg Zemlje);
»podatki imajo dve veljavni mesti« kot pravilo zaokroževanja; opis analogije s stolpnico in simulacije; besedila nalog,
vprašanja, ponujeni odgovori in točkovanje maturitetnih nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.PotenceZNaravnimiInCelimiEksponenti

open Finset

/-- Znanstveni zapis: x = a · 10ⁿ, kjer je 1 ≤ a < 10 in n celo število. -/
def Znan (x a : ℝ) (n : ℤ) : Prop := x = a * 10 ^ n ∧ 1 ≤ a ∧ a < 10

/-! ## Zakaj se tega učimo in Razlaga 1 -/

/-- Zakaj se tega učimo: 128 = 2·2·2·2·2·2·2; po k krogih ostane 128/2ᵏ igralcev in to je 1 (zmagovalec) natanko po
k = 7 krogih.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#turnir-krogi
besedilo: »Ker je $128 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2$, je krogov sedem, za vsako dvojko eden.« -/
theorem turnir_krogi (k : ℕ) : (128 : ℝ) = 2 * 2 * 2 * 2 * 2 * 2 * 2 ∧ ((128 : ℝ) / 2 ^ k = 1 ↔ k = 7) := by
  refine ⟨by norm_num, ?_⟩
  rw [div_eq_one_iff_eq (by positivity), show (128 : ℝ) = 2 ^ 7 by norm_num,
    pow_right_inj₀ (by norm_num) (by norm_num)]
  exact eq_comm

/-- Zakaj se tega učimo: en met kocke ima 6 izidov, zaporedij treh metov je 6 · 6 · 6 = 216.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#kocka
besedilo: »Vsak met ima $6$ izidov, zato je vseh možnih zaporedij $6 \cdot 6 \cdot 6 = 216$.« -/
theorem kocka : Fintype.card (Fin 6) = 6 ∧ Fintype.card (Fin 6 × Fin 6 × Fin 6) = 6 * 6 * 6 ∧ 6 * 6 * 6 = 216 := by
  simp [Fintype.card_prod]

/-- Zakaj se tega učimo: 128 = 2·2·2·2·2·2·2 = 2⁷ (po sedmih krogih ostane 128/2⁷ = 1 igralec, prej 64, 32, …, 2);
6·6·6 = 216 = 6³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#turnir
besedilo: »Na turnirju smo sedem enakih faktorjev $2$ zapisali krajše kot $2^7 = 128$, pri kocki pa $6^3 = 216$.« -/
theorem turnir : (128 : ℝ) = 2 * 2 * 2 * 2 * 2 * 2 * 2 ∧ (2 : ℝ) ^ 7 = 128 ∧ (128 : ℝ) / 2 ^ 7 = 1 ∧
    (128 : ℝ) / 2 = 64 ∧ (64 : ℝ) / 2 = 32 ∧ (128 : ℝ) / 2 ^ 6 = 2 ∧ (6 * 6 * 6 : ℝ) = 216 ∧
    (6 : ℝ) ^ 3 = 216 := by norm_num

/-- Razlaga 1: aⁿ je zmnožek n enakih faktorjev a (∏_{i<n} a = aⁿ); a¹ = a.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#potenca-zmnozek
besedilo: »**Potenca** $a^n$ je zmnožek $n$ faktorjev $a$« -/
theorem potenca_zmnozek (a : ℝ) (n : ℕ) : ∏ _i ∈ range n, a = a ^ n ∧ a ^ 1 = a :=
  ⟨by rw [prod_const, card_range], pow_one a⟩

/-- Razlaga 1: aⁿ je zmnožek n faktorjev, od katerih je vsak enak a.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#potenca-obrazec
besedilo: »$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n\ \text{faktorjev}}$$« -/
theorem potenca_obrazec (a : ℝ) (n : ℕ) : a ^ n = (List.replicate n a).prod := by rw [List.prod_replicate]

/-- Razlaga 1: 2⁵ = 2·2·2·2·2 = 32, (2/3)³ = 2/3·2/3·2/3 = 8/27, 0,1² = 0,1·0,1 = 0,01.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga1
besedilo: »$2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$, $\left(\dfrac{2}{3}\right)^3 = \dfrac{2}{3} \cdot \dfrac{2}{3} \cdot \dfrac{2}{3} = \dfrac{8}{27}$ in $0{,}1^2 = 0{,}1 \cdot 0{,}1 = 0{,}01$« -/
theorem razlaga1 : (2 : ℝ) ^ 5 = 2 * 2 * 2 * 2 * 2 ∧ (2 * 2 * 2 * 2 * 2 : ℝ) = 32 ∧
    ((2 : ℝ) / 3) ^ 3 = 2 / 3 * (2 / 3) * (2 / 3) ∧ (2 / 3 * (2 / 3) * (2 / 3) : ℝ) = 8 / 27 ∧
    (0.1 : ℝ) ^ 2 = 0.1 * 0.1 ∧ (0.1 * 0.1 : ℝ) = 0.01 := by norm_num

/-- Bolj natančno: rekurzivna definicija a¹ = a, aⁿ⁺¹ = aⁿ·a.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#rekurzija
besedilo: »Potenco z naravnim eksponentom določimo rekurzivno: $a^1 = a$ in $a^{n+1} = a^n \cdot a$.« -/
theorem rekurzija (a : ℝ) (n : ℕ) : a ^ 1 = a ∧ a ^ (n + 1) = a ^ n * a := ⟨pow_one a, pow_succ a n⟩

/-! ## Razlaga 2: predznak -/

/-- Razlaga 2, Povzetek, Ustno vprašanje 3: pozitivna osnova da pozitivno potenco; negativna osnova s sodim
eksponentom pozitivno, z lihim negativno.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#predznak
besedilo: »Potenca negativne osnove je pozitivna, če je eksponent sod, in negativna, če je eksponent lih.« -/
theorem predznak (a : ℝ) (n : ℕ) : (0 < a → 0 < a ^ n) ∧ (a < 0 → Even n → 0 < a ^ n) ∧
    (a < 0 → Odd n → a ^ n < 0) := by
  refine ⟨fun h => pow_pos h n, fun h hn => ?_, fun h hn => hn.pow_neg h⟩
  rw [← hn.neg_pow]; exact pow_pos (neg_pos.mpr h) n

/-- Predpostavke `predznak` se dajo izpolniti (a = 2 in a = −2). -/
example : (0 : ℝ) < 2 ^ 4 ∧ (0 : ℝ) < (-2) ^ 4 ∧ (-2 : ℝ) ^ 3 < 0 :=
  ⟨(predznak 2 4).1 (by norm_num), (predznak (-2) 4).2.1 (by norm_num) (by decide),
    (predznak (-2) 3).2.2 (by norm_num) (by decide)⟩

/-- Razlaga 2: pozitivna osnova ima pri vsakem naravnem eksponentu pozitivno potenco, npr. 2³ = 8.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#predznak-poz
besedilo: »pozitivna osnova, poljuben eksponent: potenca je pozitivna, npr. $2^3 = 8$;« -/
theorem predznak_poz (a : ℝ) (n : ℕ) (ha : 0 < a) : 0 < a ^ n ∧ (2 : ℝ) ^ 3 = 8 :=
  ⟨(predznak a n).1 ha, by norm_num⟩

/-- Predpostavka `predznak_poz` se da izpolniti (a = 2, n = 3). -/
example := predznak_poz 2 3 (by norm_num)

/-- Razlaga 2: negativna osnova in sod eksponent data pozitivno potenco, npr. (−2)⁴ = 16.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#predznak-sod
besedilo: »negativna osnova, sod eksponent: potenca je pozitivna, npr. $(-2)^4 = 16$;« -/
theorem predznak_sod (a : ℝ) (n : ℕ) (ha : a < 0) (hn : Even n) : 0 < a ^ n ∧ (-2 : ℝ) ^ 4 = 16 :=
  ⟨(predznak a n).2.1 ha hn, by norm_num⟩

/-- Predpostavki `predznak_sod` se dajo izpolniti (a = −2, n = 4). -/
example := predznak_sod (-2) 4 (by norm_num) (by decide)

/-- Razlaga 2: negativna osnova in lih eksponent data negativno potenco, npr. (−2)³ = −8.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#predznak-lih
besedilo: »negativna osnova, lih eksponent: potenca je negativna, npr. $(-2)^3 = -8$.« -/
theorem predznak_lih (a : ℝ) (n : ℕ) (ha : a < 0) (hn : Odd n) : a ^ n < 0 ∧ (-2 : ℝ) ^ 3 = -8 :=
  ⟨(predznak a n).2.2 ha hn, by norm_num⟩

/-- Predpostavki `predznak_lih` se dajo izpolniti (a = −2, n = 3). -/
example := predznak_lih (-2) 3 (by norm_num) (by decide)

/-- Razlaga 2: 2³ = 8, (−2)⁴ = 16, (−2)³ = −8, −2⁴ = −(2⁴) = −16, 3 + 2·4² = 3 + 2·16 = 35.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga2
besedilo: »Pri $-2^4$ potenciramo samo število $2$, minus pa je predznak rezultata: $-2^4 = -(2^4) = -16$.« -/
theorem razlaga2 : (2 : ℝ) ^ 3 = 8 ∧ (-2 : ℝ) ^ 4 = 16 ∧ (-2 : ℝ) ^ 3 = -8 ∧ -(2 : ℝ) ^ 4 = -(2 ^ 4) ∧
    -(2 : ℝ) ^ 4 = -16 ∧ (3 : ℝ) + 2 * 4 ^ 2 = 3 + 2 * 16 ∧ (3 + 2 * 16 : ℝ) = 35 := by norm_num

/-- Razlaga 2, Premisli: (−1)²⁰²⁵ = −1 in −1²⁰²⁶ = −1.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#premisli-predznak
besedilo: »Obe sta $-1$. Pri $(-1)^{2025}$ je osnova negativna, eksponent pa lih.« -/
theorem premisli_predznak : (-1 : ℝ) ^ 2025 = -1 ∧ -(1 : ℝ) ^ 2026 = -1 := by norm_num

/-- Bolj natančno: (−a)ⁿ = (−1)ⁿaⁿ, (−1)ⁿ = 1 pri sodem in −1 pri lihem n; Ustno vprašanje 3: pri sodem n je
(−a)ⁿ = aⁿ, pri lihem (−a)ⁿ = −aⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#minus-osnova
besedilo: »Splošno je $(-a)^n = (-1)^n \cdot a^n$, kjer je $(-1)^n$ enak $1$ pri sodem in $-1$ pri lihem $n$.« -/
theorem minus_osnova (a : ℝ) (n : ℕ) : (-a) ^ n = (-1) ^ n * a ^ n ∧ (Even n → (-1 : ℝ) ^ n = 1) ∧
    (Odd n → (-1 : ℝ) ^ n = -1) ∧ (Even n → (-a) ^ n = a ^ n) ∧ (Odd n → (-a) ^ n = -a ^ n) :=
  ⟨neg_pow a n, fun h => h.neg_one_pow, fun h => h.neg_one_pow, fun h => h.neg_pow a,
    fun h => h.neg_pow a⟩

/-- Predpostavke `minus_osnova` se dajo izpolniti (a = 2; n = 4 in n = 3). -/
example := And.intro ((minus_osnova 2 4).2.1 (by decide)) (And.intro ((minus_osnova 2 3).2.2.1 (by decide))
  (And.intro ((minus_osnova 2 4).2.2.2.1 (by decide)) ((minus_osnova 2 3).2.2.2.2 (by decide))))

/-- Ustno vprašanje 3, Povzetek: (−2)⁴ = 16 ≠ −2⁴ = −16; pri lihem eksponentu (−2)³ = −2³ = −8.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ustno3
besedilo: »Pri $(-2)^4$ je osnova $-2$ in vrednost je $16$, pri $-2^4$ pa potenciramo le število $2$ in dobimo $-16$.« -/
theorem ustno3 : (-2 : ℝ) ^ 4 = 16 ∧ -(2 : ℝ) ^ 4 = -16 ∧ (-2 : ℝ) ^ 4 ≠ -2 ^ 4 ∧ (-2 : ℝ) ^ 3 = -2 ^ 3 ∧
    -(2 : ℝ) ^ 3 = -8 := by norm_num

/-! ## Razlaga 3: pravila za naravne eksponente -/

/-- Razlaga 3: (2·2·2)·(2·2) = 2⁵ = 2³·2².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga3-uvod
besedilo: »$(2 \cdot 2 \cdot 2) \cdot (2 \cdot 2) = 2^5$« -/
theorem razlaga3_uvod : (2 : ℝ) ^ 3 * 2 ^ 2 = (2 * 2 * 2) * (2 * 2) ∧ ((2 * 2 * 2) * (2 * 2) : ℝ) = 2 ^ 5 := by
  norm_num

/-- Razlaga 3, Ustno vprašanje 2, Povzetek: za a, b ≠ 0 in naravna m, n: aᵐaⁿ = aᵐ⁺ⁿ; aᵐ : aⁿ = aᵐ⁻ⁿ (m > n);
(aᵐ)ⁿ = aᵐⁿ; (ab)ⁿ = aⁿbⁿ; (a/b)ⁿ = aⁿ/bⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravila-naravni
besedilo: »$a^m \cdot a^n = a^{m+n}$, $a^m : a^n = a^{m-n}$« -/
theorem pravila_naravni (a b : ℝ) (ha : a ≠ 0) (_hb : b ≠ 0) (m n : ℕ) :
    a ^ m * a ^ n = a ^ (m + n) ∧ (n < m → a ^ m / a ^ n = a ^ (m - n)) ∧ (a ^ m) ^ n = a ^ (m * n) ∧
    (a * b) ^ n = a ^ n * b ^ n ∧ (a / b) ^ n = a ^ n / b ^ n :=
  ⟨(pow_add a m n).symm, fun h => (pow_sub₀ a ha h.le).symm, (pow_mul a m n).symm, mul_pow a b n,
    div_pow a b n⟩

/-- Predpostavke `pravila_naravni` se dajo izpolniti (a = 2, b = 5). -/
example : (2 : ℝ) ^ 3 * 2 ^ 2 = 2 ^ (3 + 2) := (pravila_naravni 2 5 two_ne_zero (by norm_num) 3 2).1

/-- Razlaga 3, množenje: aᵐ · aⁿ = aᵐ⁺ⁿ, npr. 3⁴ · 3² = 3⁶.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravilo-mnozenje
besedilo: »**množenje potenc z isto osnovo**: $a^m \cdot a^n = a^{m+n}$, npr. $3^4 \cdot 3^2 = 3^6$;« -/
theorem pravilo_mnozenje (a : ℝ) (_ha : a ≠ 0) (m n : ℕ) : a ^ m * a ^ n = a ^ (m + n) ∧
    (3 : ℝ) ^ 4 * 3 ^ 2 = 3 ^ 6 := ⟨(pow_add a m n).symm, by norm_num⟩

/-- Predpostavka `pravilo_mnozenje` se da izpolniti (a = 3). -/
example := pravilo_mnozenje 3 (by norm_num) 4 2

/-- Razlaga 3, deljenje: aᵐ : aⁿ = aᵐ⁻ⁿ za m > n, npr. 5⁷ : 5⁴ = 5³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravilo-deljenje
besedilo: »**deljenje potenc z isto osnovo** ($m > n$): $a^m : a^n = a^{m-n}$, npr. $5^7 : 5^4 = 5^3$;« -/
theorem pravilo_deljenje (a : ℝ) (ha : a ≠ 0) (m n : ℕ) (hmn : m > n) : a ^ m / a ^ n = a ^ (m - n) ∧
    (5 : ℝ) ^ 7 / 5 ^ 4 = 5 ^ 3 := ⟨(pow_sub₀ a ha hmn.le).symm, by norm_num⟩

/-- Predpostavki `pravilo_deljenje` se dajo izpolniti (a = 5, m = 7, n = 4). -/
example := pravilo_deljenje 5 (by norm_num) 7 4 (by norm_num)

/-- Razlaga 3, potenca potence: (aᵐ)ⁿ = aᵐⁿ, npr. (2³)² = 2⁶.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravilo-potenca
besedilo: »**potenca potence**: $(a^m)^n = a^{m \cdot n}$, npr. $(2^3)^2 = 2^6$;« -/
theorem pravilo_potenca (a : ℝ) (_ha : a ≠ 0) (m n : ℕ) : (a ^ m) ^ n = a ^ (m * n) ∧ ((2 : ℝ) ^ 3) ^ 2 = 2 ^ 6 :=
  ⟨(pow_mul a m n).symm, by norm_num⟩

/-- Predpostavka `pravilo_potenca` se da izpolniti (a = 2). -/
example := pravilo_potenca 2 two_ne_zero 3 2

/-- Razlaga 3, potenca zmnožka: (ab)ⁿ = aⁿbⁿ, npr. (2 · 5)³ = 2³ · 5³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravilo-zmnozek
besedilo: »**potenca zmnožka**: $(a \cdot b)^n = a^n \cdot b^n$, npr. $(2 \cdot 5)^3 = 2^3 \cdot 5^3$;« -/
theorem pravilo_zmnozek (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (n : ℕ) : (a * b) ^ n = a ^ n * b ^ n ∧
    ((2 : ℝ) * 5) ^ 3 = 2 ^ 3 * 5 ^ 3 := ⟨mul_pow a b n, by norm_num⟩

/-- Predpostavki `pravilo_zmnozek` se dajo izpolniti (a = 2, b = 5). -/
example := pravilo_zmnozek 2 5 (by norm_num) (by norm_num) 3

/-- Razlaga 3, potenca količnika: (a/b)ⁿ = aⁿ/bⁿ, npr. (3/2)² = 9/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravilo-kolicnik
besedilo: »**potenca količnika**: $\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$, npr. $\left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$.« -/
theorem pravilo_kolicnik (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (n : ℕ) : (a / b) ^ n = a ^ n / b ^ n ∧
    ((3 : ℝ) / 2) ^ 2 = 9 / 4 := ⟨div_pow a b n, by norm_num⟩

/-- Predpostavki `pravilo_kolicnik` se dajo izpolniti (a = 3, b = 2). -/
example := pravilo_kolicnik 3 2 (by norm_num) (by norm_num) 2

/-- Razlaga 3, primeri: 3⁴·3² = 3⁶, 5⁷ : 5⁴ = 5³, (2³)² = 2⁶, (2·5)³ = 2³·5³, (3/2)² = 9/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga3-primeri
besedilo: »npr. $5^7 : 5^4 = 5^3$« -/
theorem razlaga3_primeri : (3 : ℝ) ^ 4 * 3 ^ 2 = 3 ^ 6 ∧ (5 : ℝ) ^ 7 / 5 ^ 4 = 5 ^ 3 ∧ ((2 : ℝ) ^ 3) ^ 2 = 2 ^ 6 ∧
    ((2 : ℝ) * 5) ^ 3 = 2 ^ 3 * 5 ^ 3 ∧ ((3 : ℝ) / 2) ^ 2 = 9 / 4 := by norm_num

/-- Razlaga 3: 4 = 2², 8 = 2³, 9 = 3², 27 = 3³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#iste-osnove
besedilo: »$4 = 2^2$, $8 = 2^3$, $9 = 3^2$, $27 = 3^3$« -/
theorem iste_osnove : (4 : ℝ) = 2 ^ 2 ∧ (8 : ℝ) = 2 ^ 3 ∧ (9 : ℝ) = 3 ^ 2 ∧ (27 : ℝ) = 3 ^ 3 := by norm_num

/-- Razlaga 3, Pogoste napake 3, Ustno vprašanje 2, Povzetek: (a + b)ⁿ ni aⁿ + bⁿ: (2 + 3)² = 25, 2² + 3² = 13;
(1 + 1)² = 4, 1² + 1² = 2.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#potenca-vsote
besedilo: »Preizkus s številkami: $(2 + 3)^2 = 25$, vendar $2^2 + 3^2 = 13$.« -/
theorem potenca_vsote : (2 + 3 : ℝ) ^ 2 = 25 ∧ (2 : ℝ) ^ 2 + 3 ^ 2 = 13 ∧ (1 + 1 : ℝ) ^ 2 = 4 ∧
    (1 : ℝ) ^ 2 + 1 ^ 2 = 2 ∧ ¬ ∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + b ^ 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun h => ?_⟩
  have := h 1 1; norm_num at this

/-- Razlaga 3 in Analogija: 10² + 10³ = 1100 ni potenca števila 10 s celim eksponentom.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#vsota-ni-potenca
besedilo: »Analogija ima mejo: vsota $10^2 + 10^3 = 1100$ ni nobena vožnja, zato tudi ni ena potenca števila $10$.« -/
theorem vsota_ni_potenca : (10 : ℝ) ^ 2 + 10 ^ 3 = 1100 ∧ ¬ ∃ k : ℤ, (10 : ℝ) ^ k = 1100 := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨k, hk⟩
  rcases le_or_gt k 3 with h | h
  · have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 10 by norm_num) h
    rw [hk] at this; norm_num at this
  · have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 10 by norm_num) (show (4 : ℤ) ≤ k by omega)
    rw [hk] at this; norm_num at this

/-! ## Razlaga 4–6: ničta in negativna potenca -/

/-- Razlaga 4, Ustno vprašanje 1: za a ≠ 0 je a³ : a³ = a³⁻³ = a⁰ in a³ : a³ = 1, zato a⁰ = 1.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#nicta
besedilo: »Količnik dveh enakih števil pa je $1$, zato mora biti $a^0 = 1$.« -/
theorem nicta (a : ℝ) (ha : a ≠ 0) : a ^ (3 : ℤ) / a ^ (3 : ℤ) = a ^ ((3 : ℤ) - 3) ∧
    a ^ (3 : ℤ) / a ^ (3 : ℤ) = 1 ∧ a ^ (0 : ℤ) = 1 :=
  ⟨(zpow_sub₀ ha 3 3).symm, div_self (zpow_ne_zero 3 ha), by
    rw [show (0 : ℤ) = 3 - 3 by norm_num, zpow_sub₀ ha 3 3]; exact div_self (zpow_ne_zero 3 ha)⟩

/-- Predpostavka `nicta` se da izpolniti (a = 7). -/
example : (7 : ℝ) ^ (0 : ℤ) = 1 := (nicta 7 (by norm_num)).2.2

/-- Bolj natančno, Ustno vprašanje 1: dogovor a⁰ = 1 je edini, ki ohrani pravilo aⁿ·a⁰ = aⁿ (a ≠ 0), in
a⁻ⁿ = 1/aⁿ je edini, ki ohrani aⁿ·a⁻ⁿ = 1.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#dogovor
besedilo: »Če naj velja $a^n \cdot a^0 = a^{n+0} = a^n$, mora biti $a^0 = 1$. Če naj velja $a^n \cdot a^{-n} = a^0 = 1$, je $a^{-n}$ obratna vrednost potence $a^n$, torej $\dfrac{1}{a^n}$.« -/
theorem dogovor (a y : ℝ) (ha : a ≠ 0) (n : ℕ) : (a ^ n * y = a ^ n ↔ y = 1) ∧ (a ^ n * y = 1 ↔ y = 1 / a ^ n) := by
  have h : a ^ n ≠ 0 := pow_ne_zero n ha
  constructor
  · constructor
    · intro e; exact mul_left_cancel₀ h (by rw [e, mul_one])
    · rintro rfl; rw [mul_one]
  · rw [eq_div_iff h, mul_comm]

/-- Bolj natančno: pri a = 0 pravilo aⁿ·y = aⁿ (n ≥ 1) velja za vsak y, zato vrednosti 0⁰ ne določi.
pomozno – lekcija pove le »0⁰ ni definiran« (z dvema praviloma); izrek dokaže, da pravilo za množenje pri a = 0 vrednosti 0⁰ ne določi, tega stavka v lekciji ni -/
theorem dogovor_nic (n : ℕ) (hn : 1 ≤ n) (y : ℝ) : (0 : ℝ) ^ n * y = 0 ^ n := by
  rw [zero_pow (by omega), zero_mul]

/-- Predpostavka `dogovor_nic` se da izpolniti (n = 3, y = 5). -/
example : (0 : ℝ) ^ 3 * 5 = 0 ^ 3 := dogovor_nic 3 (by norm_num) 5

/-- Predpostavka `dogovor` se da izpolniti (a = 2). -/
example : ((2 : ℝ) ^ 3 * 1 = 2 ^ 3 ↔ (1 : ℝ) = 1) ∧ ((2 : ℝ) ^ 3 * (1 / 8) = 1 ↔ (1 / 8 : ℝ) = 1 / 2 ^ 3) :=
  dogovor 2 (1 / 8) two_ne_zero 3 |> fun h => ⟨(dogovor 2 1 two_ne_zero 3).1, h.2⟩

/-- Razlaga 4: 2⁷ : 2⁷ = 2⁰ = 1; 7⁰ = 1, (−4)⁰ = 1, (2/3)⁰ = 1.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga4
besedilo: »Torej $7^0 = 1$, $(-4)^0 = 1$ in $\left(\dfrac{2}{3}\right)^0 = 1$.« -/
theorem razlaga4 : (2 : ℝ) ^ (7 : ℤ) / 2 ^ (7 : ℤ) = 2 ^ (0 : ℤ) ∧ (2 : ℝ) ^ (0 : ℤ) = 1 ∧ (7 : ℝ) ^ (0 : ℤ) = 1 ∧
    (-4 : ℝ) ^ (0 : ℤ) = 1 ∧ ((2 : ℝ) / 3) ^ (0 : ℤ) = 1 := by norm_num

/-- Razlaga 5, Povzetek: a⁻ⁿ = 1/aⁿ, posebej a⁻¹ = 1/a (a ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#negativni
besedilo: »a^{-n} = \frac{1}{a^n}.« -/
theorem negativni (a : ℝ) (_ha : a ≠ 0) (n : ℕ) : a ^ (-(n : ℤ)) = 1 / a ^ n ∧ a ^ (-1 : ℤ) = 1 / a := by
  constructor
  · rw [zpow_neg, zpow_natCast, one_div]
  · rw [zpow_neg, zpow_one, one_div]

/-- Predpostavka `negativni` se da izpolniti (a = 2, n = 3: 2⁻³ = 1/8). -/
example : (2 : ℝ) ^ (-((3 : ℕ) : ℤ)) = 1 / 2 ^ 3 := (negativni 2 two_ne_zero 3).1

/-- Razlaga 5: a²/a⁵ = a²⁻⁵ = a⁻³ in (a·a)/(a·a·a·a·a) = 1/a³ (a ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga5-izpeljava
besedilo: »Obe poti se ujemata, če je $a^{-3} = \dfrac{1}{a^3}$.« -/
theorem razlaga5_izpeljava (a : ℝ) (ha : a ≠ 0) : a ^ (2 : ℤ) / a ^ (5 : ℤ) = a ^ ((2 : ℤ) - 5) ∧
    a ^ ((2 : ℤ) - 5) = a ^ (-3 : ℤ) ∧ (a * a) / (a * a * a * a * a) = 1 / a ^ 3 ∧
    a ^ (-3 : ℤ) = 1 / a ^ 3 := by
  refine ⟨(zpow_sub₀ ha 2 5).symm, by norm_num, by field_simp, ?_⟩
  rw [zpow_neg, one_div]; norm_cast

/-- Predpostavka `razlaga5_izpeljava` se da izpolniti (a = 2). -/
example : (2 : ℝ) ^ (-3 : ℤ) = 1 / 2 ^ 3 := (razlaga5_izpeljava 2 two_ne_zero).2.2.2

/-- Razlaga 5: 2⁻³ = 1/8, 10⁻² = 1/100 = 0,01, (−2)⁻³ = 1/(−2)³ = −1/8; tabela 2³ … 2⁻³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga5-primeri
besedilo: »Primeri: $2^{-3} = \dfrac{1}{8}$, $10^{-2} = \dfrac{1}{100} = 0{,}01$ in $(-2)^{-3} = \dfrac{1}{(-2)^3} = -\dfrac{1}{8}$.« -/
theorem razlaga5_primeri : (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ (10 : ℝ) ^ (-2 : ℤ) = 1 / 100 ∧ (1 / 100 : ℝ) = 0.01 ∧
    (-2 : ℝ) ^ (-3 : ℤ) = 1 / (-2) ^ 3 ∧ (1 / (-2) ^ 3 : ℝ) = -1 / 8 ∧
    (2 : ℝ) ^ (3 : ℤ) = 8 ∧ (2 : ℝ) ^ (2 : ℤ) = 4 ∧ (2 : ℝ) ^ (1 : ℤ) = 2 ∧ (2 : ℝ) ^ (0 : ℤ) = 1 ∧
    (2 : ℝ) ^ (-1 : ℤ) = 1 / 2 ∧ (2 : ℝ) ^ (-2 : ℤ) = 1 / 4 := by norm_num

/-- Razlaga 5 (tabela, simulacija): vsak korak navzdol po eksponentu razpolovi vrednost, 2ⁿ⁻¹ = 2ⁿ/2, in 2ⁿ je za
vsak celi n pozitiven (nikoli 0 ali negativen).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razpolovi
besedilo: »da se vrednost na vsakem koraku razpolovi, a nikoli ne postane $0$ ali negativna« -/
theorem razpolovi (n : ℤ) : (2 : ℝ) ^ (n - 1) = 2 ^ n / 2 ∧ 0 < (2 : ℝ) ^ n := by
  refine ⟨by rw [zpow_sub₀ two_ne_zero, zpow_one], zpow_pos two_pos n⟩

/-- Razlaga 5, Premisli: 10⁻³ = 1/1000 = 0,001 > 10⁻⁶ = 1/1000000.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#premisli-10
besedilo: »$10^{-3} = \dfrac{1}{1000} = 0{,}001$ je večje od $10^{-6} = \dfrac{1}{1\,000\,000}$.« -/
theorem premisli_10 : (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 ∧ (1 / 1000 : ℝ) = 0.001 ∧
    (10 : ℝ) ^ (-6 : ℤ) = 1 / 1000000 ∧ (10 : ℝ) ^ (-6 : ℤ) < 10 ^ (-3 : ℤ) := by norm_num

/-- Razlaga 5, Povzetek, Primer 1: (a/b)⁻ⁿ = (b/a)ⁿ; 1/a⁻ⁿ = aⁿ; a⁻ⁿ/b⁻ᵐ = bᵐ/aⁿ (a, b ≠ 0, n, m celi).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#obrni
besedilo: »$\dfrac{1}{a^{-n}} = a^n$ in $\dfrac{a^{-n}}{b^{-m}} = \dfrac{b^m}{a^n}$« -/
theorem obrni (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (m n : ℤ) : (a / b) ^ (-n) = (b / a) ^ n ∧
    1 / a ^ (-n) = a ^ n ∧ a ^ (-n) / b ^ (-m) = b ^ m / a ^ n := by
  refine ⟨by rw [zpow_neg, ← inv_zpow, inv_div], by rw [zpow_neg, one_div, inv_inv], ?_⟩
  rw [zpow_neg, zpow_neg, div_eq_mul_inv, inv_inv, mul_comm, div_eq_mul_inv]

/-- Predpostavke `obrni` se dajo izpolniti (a = 2, b = 3). -/
example : ((2 : ℝ) / 3) ^ (-(2 : ℤ)) = (3 / 2) ^ (2 : ℤ) := (obrni 2 3 two_ne_zero (by norm_num) 0 2).1

/-- Razlaga 5: (2/3)⁻² = (3/2)² = 9/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#dve-tretjini
besedilo: »na primer $\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$« -/
theorem dve_tretjini : ((2 : ℝ) / 3) ^ (-2 : ℤ) = (3 / 2) ^ (2 : ℤ) ∧ ((3 : ℝ) / 2) ^ (2 : ℤ) = 9 / 4 := by
  norm_num

/-- Razlaga 6, Povzetek: za a, b ≠ 0 in cela m, n veljajo vsa pravila: aᵐaⁿ = aᵐ⁺ⁿ, aᵐ : aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ,
(ab)ⁿ = aⁿbⁿ, (a/b)ⁿ = aⁿ/bⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#pravila-cela
besedilo: »Vsa pravila iz tretje točke zdaj veljajo za poljubna cela eksponenta $m$ in $n$.« -/
theorem pravila_cela (a b : ℝ) (ha : a ≠ 0) (_hb : b ≠ 0) (m n : ℤ) :
    a ^ m * a ^ n = a ^ (m + n) ∧ a ^ m / a ^ n = a ^ (m - n) ∧ (a ^ m) ^ n = a ^ (m * n) ∧
    (a * b) ^ n = a ^ n * b ^ n ∧ (a / b) ^ n = a ^ n / b ^ n :=
  ⟨(zpow_add₀ ha m n).symm, (zpow_sub₀ ha m n).symm, (zpow_mul a m n).symm, mul_zpow a b n, div_zpow a b n⟩

/-- Predpostavke `pravila_cela` se dajo izpolniti (a = 5, b = 1). -/
example : (5 : ℝ) ^ (4 : ℤ) / 5 ^ (7 : ℤ) = 5 ^ ((4 : ℤ) - 7) :=
  (pravila_cela 5 1 (by norm_num) one_ne_zero 4 7).2.1

/-- Razlaga 6: 5⁴ : 5⁷ = 5⁻³ = 1/125; 3⁵·3⁻⁷ = 3⁵⁻⁷ = 3⁻² = 1/9.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga6
besedilo: »$5^4 : 5^7 = 5^{-3} = \dfrac{1}{125}$. Pa še en primer: $3^5 \cdot 3^{-7} = 3^{5-7} = 3^{-2} = \dfrac{1}{9}$.« -/
theorem razlaga6 : (5 : ℝ) ^ (4 : ℤ) / 5 ^ (7 : ℤ) = 5 ^ (-3 : ℤ) ∧ (5 : ℝ) ^ (-3 : ℤ) = 1 / 125 ∧
    (3 : ℝ) ^ (5 : ℤ) * 3 ^ (-7 : ℤ) = 3 ^ ((5 : ℤ) - 7) ∧ (3 : ℝ) ^ ((5 : ℤ) - 7) = 3 ^ (-2 : ℤ) ∧
    (3 : ℝ) ^ (-2 : ℤ) = 1 / 9 := by norm_num

/-! ## Razlaga 7: potence števila 10 in znanstveni zapis -/

/-- Razlaga 7: 10³ = 1000 ima tri ničle (števke 0, 0, 0, 1 od desne), 10⁻³ = 1/1000 = 0,001 ima tri decimalna mesta
(tisočkratnik je celo število, stokratnik ne).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#deset-na-tri
besedilo: »$10^3 = 1000$ (tri ničle), $10^{-3} = \dfrac{1}{1000} = 0{,}001$ (tri decimalna mesta)« -/
theorem deset_na_tri : (10 : ℝ) ^ 3 = 1000 ∧ Nat.digits 10 1000 = [0, 0, 0, 1] ∧ (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 ∧
    (1 / 1000 : ℝ) = 0.001 ∧ (∃ m : ℤ, (0.001 : ℝ) * 10 ^ 3 = m) ∧ ¬ ∃ m : ℤ, (0.001 : ℝ) * 10 ^ 2 = m := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ⟨1, by norm_num⟩, ?_⟩
  rintro ⟨m, hm⟩
  have h1 : (0 : ℝ) < m := by rw [← hm]; norm_num
  have h2 : (m : ℝ) < 1 := by rw [← hm]; norm_num
  have h3 : 0 < m := by exact_mod_cast h1
  have h4 : m < 1 := by exact_mod_cast h2
  omega

/-- Razlaga 7: pri danem n je 1 ≤ x/10ⁿ < 10 natanko tedaj, ko je 10ⁿ ≤ x < 10ⁿ⁺¹.
pomozno -/
theorem znan_pas (x : ℝ) (n : ℤ) : (∃ a, Znan x a n) ↔ 10 ^ n ≤ x ∧ x < 10 ^ (n + 1) := by
  have h : (0 : ℝ) < 10 ^ n := zpow_pos (by norm_num) n
  rw [zpow_add_one₀ (by norm_num : (10 : ℝ) ≠ 0)]
  constructor
  · rintro ⟨a, rfl, h1, h2⟩; constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    refine ⟨x / 10 ^ n, (div_mul_cancel₀ x h.ne').symm, (one_le_div h).mpr h1, ?_⟩
    rw [div_lt_iff₀ h]; linarith

/-- Razlaga 7: znanstveni zapis je en sam: iz a · 10ⁿ = b · 10ᵐ z 1 ≤ a, b < 10 sledi a = b in n = m.
pomozno -/
theorem znan_enolicen (x a b : ℝ) (n m : ℤ) (h1 : Znan x a n) (h2 : Znan x b m) : a = b ∧ n = m := by
  have p := (znan_pas x n).1 ⟨a, h1⟩
  have q := (znan_pas x m).1 ⟨b, h2⟩
  have h10 : (1 : ℝ) < 10 := by norm_num
  have i := (zpow_lt_zpow_iff_right₀ h10).1 (p.1.trans_lt q.2)
  have j := (zpow_lt_zpow_iff_right₀ h10).1 (q.1.trans_lt p.2)
  obtain rfl : n = m := by omega
  exact ⟨mul_right_cancel₀ (zpow_ne_zero n (by norm_num : (10 : ℝ) ≠ 0)) (h1.1.symm.trans h2.1), rfl⟩

/-- Razlaga 7: vsako pozitivno število x ima natanko en znanstveni zapis x = a · 10ⁿ z 1 ≤ a < 10 in celim n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#znanstveni-zapis
besedilo: »$$a \cdot 10^n, \qquad 1 \le a < 10, \quad n \in \mathbb{Z}.$$« -/
theorem znanstveni_zapis (x : ℝ) (hx : 0 < x) : ∃! p : ℝ × ℤ, x = p.1 * 10 ^ p.2 ∧ 1 ≤ p.1 ∧ p.1 < 10 := by
  obtain ⟨n, hn⟩ := exists_mem_Ico_zpow hx (by norm_num : (1 : ℝ) < 10)
  obtain ⟨a, ha⟩ := (znan_pas x n).2 ⟨hn.1, hn.2⟩
  refine ⟨(a, n), ha, fun q hq => ?_⟩
  obtain ⟨e1, e2⟩ := znan_enolicen x q.1 a q.2 n hq ha
  exact Prod.ext e1 e2

/-- Predpostavka `znanstveni_zapis` se da izpolniti (x = 3 500 000). -/
example := znanstveni_zapis 3500000 (by norm_num)

/-- Razlaga 7: 10³ = 1000, 10⁻³ = 1/1000 = 0,001; 3500000 = 3,5·10⁶, 0,00042 = 4,2·10⁻⁴ (1 ≤ 3,5 < 10,
1 ≤ 4,2 < 10); (3·10⁵)(2·10⁻²) = 6·10³; 12·10³ = 1,2·10⁴.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#razlaga7
besedilo: »Na primer $3\,500\,000 = 3{,}5 \cdot 10^6$ in $0{,}00042 = 4{,}2 \cdot 10^{-4}$.« -/
theorem razlaga7 : (10 : ℝ) ^ 3 = 1000 ∧ (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 ∧ (1 / 1000 : ℝ) = 0.001 ∧
    (3500000 : ℝ) = 3.5 * 10 ^ (6 : ℤ) ∧ (1 : ℝ) ≤ 3.5 ∧ (3.5 : ℝ) < 10 ∧
    (0.00042 : ℝ) = 4.2 * 10 ^ (-4 : ℤ) ∧ (1 : ℝ) ≤ 4.2 ∧ (4.2 : ℝ) < 10 ∧
    (3 * 10 ^ (5 : ℤ)) * (2 * 10 ^ (-2 : ℤ)) = (6 : ℝ) * 10 ^ (3 : ℤ) ∧
    (12 : ℝ) * 10 ^ (3 : ℤ) = 1.2 * 10 ^ (4 : ℤ) := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, obrazci: aⁿ je zmnožek n faktorjev a; a⁻ⁿ = 1/aⁿ; (a/b)⁻ⁿ = (b/a)ⁿ (a, b ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1-obrazci
besedilo: »$a^n = a \cdot a \cdot \ldots \cdot a$ ($n$ faktorjev), $a^{-n} = \dfrac{1}{a^n}$, $\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$« -/
theorem primer1_obrazci (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (n : ℕ) : a ^ n = (List.replicate n a).prod ∧
    a ^ (-(n : ℤ)) = 1 / a ^ n ∧ (a / b) ^ (-(n : ℤ)) = (b / a) ^ n :=
  ⟨potenca_obrazec a n, (negativni a ha n).1, by rw [(obrni a b ha hb 0 n).1, zpow_natCast]⟩

/-- Predpostavki `primer1_obrazci` se dajo izpolniti (a = 2, b = 3, n = 2). -/
example := primer1_obrazci 2 3 (by norm_num) (by norm_num) 2

/-- Primer 1, korak 1: (−2)³ = (−2)(−2)(−2) = 4 · (−2) = −8; osnova je negativna, eksponent lih, potenca negativna.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1-a
besedilo: »$(-2)^3 = (-2) \cdot (-2) \cdot (-2) = 4 \cdot (-2) = -8$. Osnova je negativna, eksponent lih, zato je rezultat negativen.« -/
theorem primer1_a : (-2 : ℝ) ^ 3 = (-2) * (-2) * (-2) ∧ ((-2) * (-2) * (-2) : ℝ) = 4 * (-2) ∧
    (4 * (-2) : ℝ) = -8 ∧ (-2 : ℝ) < 0 ∧ Odd 3 ∧ (-2 : ℝ) ^ 3 < 0 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by decide, by norm_num⟩

/-- Primer 1, korak 2: −2⁴ = −(2 · 2 · 2 · 2) = −16.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1-b
besedilo: »Pri $-2^4$ potenciramo samo število $2$: $-2^4 = -(2 \cdot 2 \cdot 2 \cdot 2) = -16$.« -/
theorem primer1_b : -(2 : ℝ) ^ 4 = -(2 * 2 * 2 * 2) ∧ (-(2 * 2 * 2 * 2) : ℝ) = -16 := by norm_num

/-- Primer 1, korak 3: 4⁻² = 1/4² = 1/16.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1-c
besedilo: »$4^{-2} = \dfrac{1}{4^2} = \dfrac{1}{16}$.« -/
theorem primer1_c : (4 : ℝ) ^ (-2 : ℤ) = 1 / 4 ^ 2 ∧ (1 / 4 ^ 2 : ℝ) = 1 / 16 := by norm_num

/-- Primer 1, korak 4: (2/3)⁻² = (3/2)² = 3²/2² = 9/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1-d
besedilo: »$\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{3^2}{2^2} = \dfrac{9}{4}$.« -/
theorem primer1_d : ((2 : ℝ) / 3) ^ (-2 : ℤ) = (3 / 2) ^ 2 ∧ ((3 : ℝ) / 2) ^ 2 = 3 ^ 2 / 2 ^ 2 ∧
    ((3 : ℝ) ^ 2 / 2 ^ 2) = 9 / 4 := by norm_num

/-- Primer 1: (−2)³ = (−2)(−2)(−2) = 4·(−2) = −8; −2⁴ = −(2·2·2·2) = −16; 4⁻² = 1/4² = 1/16;
(2/3)⁻² = (3/2)² = 3²/2² = 9/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer1
besedilo: »Odgovor: $(-2)^3 = -8$, $-2^4 = -16$, $4^{-2} = \dfrac{1}{16}$ in $\left(\dfrac{2}{3}\right)^{-2} = \dfrac{9}{4}$.« -/
theorem primer1 : (-2 : ℝ) ^ 3 = (-2) * (-2) * (-2) ∧ ((-2) * (-2) * (-2) : ℝ) = 4 * (-2) ∧ (4 * (-2) : ℝ) = -8 ∧
    -(2 : ℝ) ^ 4 = -(2 * 2 * 2 * 2) ∧ (-(2 * 2 * 2 * 2) : ℝ) = -16 ∧ (4 : ℝ) ^ (-2 : ℤ) = 1 / 4 ^ 2 ∧
    (1 / 4 ^ 2 : ℝ) = 1 / 16 ∧ ((2 : ℝ) / 3) ^ (-2 : ℤ) = (3 / 2) ^ 2 ∧ ((3 : ℝ) / 2) ^ 2 = 3 ^ 2 / 2 ^ 2 ∧
    ((3 : ℝ) ^ 2 / 2 ^ 2) = 9 / 4 := by norm_num

/-- Primer 2, korak 1: 9 = 3² in 27 = 3³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2-osnove
besedilo: »Vse osnove zapišemo kot potence števila $3$: $9 = 3^2$ in $27 = 3^3$.« -/
theorem primer2_osnove : (9 : ℝ) = 3 ^ 2 ∧ (27 : ℝ) = 3 ^ 3 := by norm_num

/-- Primer 2, korak 2: 9² = (3²)² = 3⁴ in 27⁻¹ = (3³)⁻¹ = 3⁻³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2-potence
besedilo: »Potenca potence: $9^2 = (3^2)^2 = 3^4$ in $27^{-1} = (3^3)^{-1} = 3^{-3}$.« -/
theorem primer2_potence : (9 : ℝ) ^ 2 = (3 ^ 2) ^ 2 ∧ ((3 : ℝ) ^ 2) ^ 2 = 3 ^ 4 ∧
    (27 : ℝ) ^ (-1 : ℤ) = (3 ^ 3) ^ (-1 : ℤ) ∧ ((3 : ℝ) ^ 3) ^ (-1 : ℤ) = 3 ^ (-3 : ℤ) := by norm_num

/-- Primer 2, korak 3: števec 9² · 3⁻³ = 3⁴ · 3⁻³ = 3⁴⁺⁽⁻³⁾ = 3¹.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2-stevec
besedilo: »Števec: $3^4 \cdot 3^{-3} = 3^{4 + (-3)} = 3^1$.« -/
theorem primer2_stevec : (9 : ℝ) ^ 2 * 3 ^ (-3 : ℤ) = 3 ^ (4 : ℤ) * 3 ^ (-3 : ℤ) ∧
    (3 : ℝ) ^ (4 : ℤ) * 3 ^ (-3 : ℤ) = 3 ^ ((4 : ℤ) + -3) ∧ (3 : ℝ) ^ ((4 : ℤ) + -3) = 3 ^ (1 : ℤ) := by norm_num

/-- Primer 2, korak 4: izraz je 3¹ : 3⁻³ = 3¹⁻⁽⁻³⁾ = 3⁴ = 81.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2-kolicnik
besedilo: »Izraz je zdaj $3^1 : 3^{-3} = 3^{1 - (-3)} = 3^4 = 81$.« -/
theorem primer2_kolicnik : (9 : ℝ) ^ 2 * 3 ^ (-3 : ℤ) / 27 ^ (-1 : ℤ) = 3 ^ (1 : ℤ) / 3 ^ (-3 : ℤ) ∧
    (3 : ℝ) ^ (1 : ℤ) / 3 ^ (-3 : ℤ) = 3 ^ ((1 : ℤ) - -3) ∧ (3 : ℝ) ^ ((1 : ℤ) - -3) = 3 ^ (4 : ℤ) ∧
    (3 : ℝ) ^ (4 : ℤ) = 81 := by norm_num

/-- Primer 2: 9 = 3², 27 = 3³; 9²·3⁻³/27⁻¹ = (3²)²·3⁻³/(3³)⁻¹ = 3⁴·3⁻³/3⁻³ = 3¹/3⁻³ = 3⁴ = 81.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2
besedilo: »Odgovor: vrednost izraza je $81$.« -/
theorem primer2 : (9 : ℝ) ^ (2 : ℤ) * 3 ^ (-3 : ℤ) / 27 ^ (-1 : ℤ) = 81 := by
  calc (9 : ℝ) ^ (2 : ℤ) * 3 ^ (-3 : ℤ) / 27 ^ (-1 : ℤ)
      = ((3 : ℝ) ^ (2 : ℤ)) ^ (2 : ℤ) * 3 ^ (-3 : ℤ) / ((3 : ℝ) ^ (3 : ℤ)) ^ (-1 : ℤ) := by norm_num
    _ = (3 : ℝ) ^ (4 : ℤ) * 3 ^ (-3 : ℤ) / 3 ^ (-3 : ℤ) := by rw [← zpow_mul, ← zpow_mul]; norm_num
    _ = (3 : ℝ) ^ ((4 : ℤ) + -3) / 3 ^ (-3 : ℤ) := by rw [zpow_add₀ (by norm_num : (3 : ℝ) ≠ 0)]
    _ = (3 : ℝ) ^ (1 : ℤ) / 3 ^ (-3 : ℤ) := by norm_num
    _ = (3 : ℝ) ^ ((1 : ℤ) - -3) := by rw [zpow_sub₀ (by norm_num : (3 : ℝ) ≠ 0)]
    _ = (3 : ℝ) ^ (4 : ℤ) := by norm_num
    _ = 81 := by norm_num

/-- Primer 2, preizkus: 9² = 81, 3⁻³ = 1/27, 81·1/27 = 3, 27⁻¹ = 1/27, 3 : 1/27 = 3·27 = 81.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer2-preizkus
besedilo: »Preizkus brez pravil: $9^2 = 81$ in $3^{-3} = \dfrac{1}{27}$, zato je števec $81 \cdot \dfrac{1}{27} = 3$. Imenovalec je $27^{-1} = \dfrac{1}{27}$ in $3 : \dfrac{1}{27} = 3 \cdot 27 = 81$.« -/
theorem primer2_preizkus : (9 : ℝ) ^ 2 = 81 ∧ (3 : ℝ) ^ (-3 : ℤ) = 1 / 27 ∧ (81 * (1 / 27) : ℝ) = 3 ∧
    (27 : ℝ) ^ (-1 : ℤ) = 1 / 27 ∧ (3 / (1 / 27) : ℝ) = 3 * 27 ∧ (3 * 27 : ℝ) = 81 := by norm_num

/-- Primer 3: skupna masa N žogic z maso m₀ je N · m₀ (v kg). -/
noncomputable def masa (N m₀ : ℝ) : ℝ := N * m₀

/-- Primer 3, obrazec: 10ᵐ · 10ⁿ = 10ᵐ⁺ⁿ za cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-obrazec
besedilo: »$10^m \cdot 10^n = 10^{m+n}$« -/
theorem primer3_obrazec (m n : ℤ) : (10 : ℝ) ^ m * 10 ^ n = 10 ^ (m + n) :=
  (zpow_add₀ (by norm_num) m n).symm

/-- Primer 3, korak 1: vsota mas N enakih žogic je N · m₀ (`masa`), tu M = 5,5 · 10⁴ · 5,8 · 10⁻² kg.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-masa
besedilo: »Skupna masa je število žogic, pomnoženo z maso ene žogice: $M = 5{,}5 \cdot 10^4 \cdot 5{,}8 \cdot 10^{-2}\,\text{kg}$.« -/
theorem primer3_masa : (∀ (N : ℕ) (m₀ : ℝ), ∑ _i : Fin N, m₀ = masa N m₀) ∧
    masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ)) = 5.5 * 10 ^ (4 : ℤ) * 5.8 * 10 ^ (-2 : ℤ) :=
  ⟨fun N m₀ => by simp [masa], by rw [masa]; norm_num⟩

/-- Primer 3, korak 2: faktorje preuredimo, (5,5 · 10⁴)(5,8 · 10⁻²) = (5,5 · 5,8)(10⁴ · 10⁻²), in 5,5 · 5,8 = 31,9.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-stevili
besedilo: »Ker smemo faktorje preurediti, zmnožimo najprej števili: $5{,}5 \cdot 5{,}8 = 31{,}9$.« -/
theorem primer3_stevili : masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ)) =
    (5.5 * 5.8) * (10 ^ (4 : ℤ) * 10 ^ (-2 : ℤ)) ∧ (5.5 * 5.8 : ℝ) = 31.9 := by
  rw [masa]; norm_num

/-- Primer 3, korak 3: 10⁴ · 10⁻² = 10⁴⁺⁽⁻²⁾ = 10² in M = 31,9 · 10² kg.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-potenci
besedilo: »Potenci imata isto osnovo, zato eksponenta seštejemo: $10^{4} \cdot 10^{-2} = 10^{4 + (-2)} = 10^{2}$. Dobimo $M = 31{,}9 \cdot 10^2\,\text{kg}$.« -/
theorem primer3_potenci : (10 : ℝ) ^ (4 : ℤ) * 10 ^ (-2 : ℤ) = 10 ^ ((4 : ℤ) + -2) ∧
    (10 : ℝ) ^ ((4 : ℤ) + -2) = 10 ^ (2 : ℤ) ∧
    masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ)) = 31.9 * 10 ^ (2 : ℤ) := by
  rw [masa]; norm_num

/-- Primer 3, korak 4: 31,9 ≥ 10, zato 31,9 · 10² ni znanstveni zapis; 31,9 = 3,19 · 10¹ in znanstveni zapis mase je
M = 3,19 · 10³ kg.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-zapis
besedilo: »Ker je $31{,}9 \ge 10$, zapis popravimo: $31{,}9 = 3{,}19 \cdot 10^1$, zato je $M = 3{,}19 \cdot 10^3\,\text{kg}$.« -/
theorem primer3_zapis : (31.9 : ℝ) ≥ 10 ∧ (31.9 : ℝ) = 3.19 * 10 ^ (1 : ℤ) ∧
    Znan (masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ))) 3.19 3 := by
  rw [Znan, masa]; norm_num

/-- Primer 3, korak 5: če je tona t = 10³ kg, je M = 3,19 t.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3-tone
besedilo: »Ker je $10^3\,\text{kg} = 1\,\text{t}$, je $M = 3{,}19\,\text{t}$.« -/
theorem primer3_tone (kg t : ℝ) (ht : 10 ^ 3 * kg = 1 * t) :
    masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ)) * kg = 3.19 * t := by
  rw [show masa (5.5 * 10 ^ (4 : ℤ)) (5.8 * 10 ^ (-2 : ℤ)) = 3190 by rw [masa]; norm_num]
  linarith

/-- Predpostavka `primer3_tone` se da izpolniti (kg = 1, t = 1000). -/
example := primer3_tone 1 1000 (by norm_num)

/-- Primer 3: M = 5,5·10⁴·5,8·10⁻² = 31,9·10² = 3,19·10³ kg = 3,19 t (10³ kg = 1 t); zaokroženo na dve mesti
3,2·10³ kg z napako največ pol enote zadnjega mesta.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer3
besedilo: »žogice skupaj tehtajo približno $3{,}2 \cdot 10^3\,\text{kg}$« -/
theorem primer3 : (5.5 : ℝ) * 5.8 = 31.9 ∧ (10 : ℝ) ^ (4 : ℤ) * 10 ^ (-2 : ℤ) = 10 ^ ((4 : ℤ) + -2) ∧
    (5.5 : ℝ) * 10 ^ (4 : ℤ) * (5.8 * 10 ^ (-2 : ℤ)) = 31.9 * 10 ^ (2 : ℤ) ∧
    (31.9 : ℝ) * 10 ^ (2 : ℤ) = 3.19 * 10 ^ (3 : ℤ) ∧ (3.19 : ℝ) * 10 ^ (3 : ℤ) / 10 ^ 3 = 3.19 ∧
    |(3.19 : ℝ) * 10 ^ (3 : ℤ) - 3.2 * 10 ^ (3 : ℤ)| ≤ 0.05 * 10 ^ (3 : ℤ) := by
  refine ⟨by norm_num, (zpow_add₀ (by norm_num) 4 (-2)).symm, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_le]; constructor <;> norm_num

/-- Primer 4, obrazci: aᵐ : aⁿ = aᵐ⁻ⁿ, (ab)ⁿ = aⁿbⁿ, (aᵐ)ⁿ = aᵐⁿ, a⁻ⁿ = 1/aⁿ za a, b ≠ 0 in cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer4-obrazci
besedilo: »$a^m : a^n = a^{m-n}$, $(a \cdot b)^n = a^n \cdot b^n$, $(a^m)^n = a^{m \cdot n}$, $a^{-n} = \dfrac{1}{a^n}$« -/
theorem primer4_obrazci (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (m n : ℤ) : a ^ m / a ^ n = a ^ (m - n) ∧
    (a * b) ^ n = a ^ n * b ^ n ∧ (a ^ m) ^ n = a ^ (m * n) ∧ a ^ (-n) = 1 / a ^ n := by
  have h := pravila_cela a b ha hb m n
  exact ⟨h.2.1, h.2.2.2.1, h.2.2.1, by rw [zpow_neg, one_div]⟩

/-- Predpostavki `primer4_obrazci` se dajo izpolniti (a = 2, b = 3, m = 3, n = −1). -/
example := primer4_obrazci 2 3 (by norm_num) (by norm_num) 3 (-1)

/-- Primer 4, korak 1: a³ : a⁻¹ = a³⁻⁽⁻¹⁾ = a⁴, b⁻² : b¹ = b⁻²⁻¹ = b⁻³, oklepaj je 2a⁴b⁻³ (a, b ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer4-oklepaj
besedilo: »Za $a$ je $a^3 : a^{-1} = a^{3 - (-1)} = a^4$. Za $b$ je $b^{-2} : b^1 = b^{-2-1} = b^{-3}$. Oklepaj je enak $2a^4b^{-3}$.« -/
theorem primer4_oklepaj (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    a ^ (3 : ℤ) / a ^ (-1 : ℤ) = a ^ ((3 : ℤ) - -1) ∧ a ^ ((3 : ℤ) - -1) = a ^ (4 : ℤ) ∧
    b ^ (-2 : ℤ) / b ^ (1 : ℤ) = b ^ ((-2 : ℤ) - 1) ∧ b ^ ((-2 : ℤ) - 1) = b ^ (-3 : ℤ) ∧
    2 * a ^ (3 : ℤ) * b ^ (-2 : ℤ) / (a ^ (-1 : ℤ) * b) = 2 * a ^ (4 : ℤ) * b ^ (-3 : ℤ) := by
  have h1 : a ^ (3 : ℤ) / a ^ (-1 : ℤ) = a ^ (4 : ℤ) := by rw [← zpow_sub₀ ha]; norm_num
  have h2 : b ^ (-2 : ℤ) / b ^ (1 : ℤ) = b ^ (-3 : ℤ) := by rw [← zpow_sub₀ hb]; norm_num
  refine ⟨(zpow_sub₀ ha _ _).symm, by norm_num, (zpow_sub₀ hb _ _).symm, by norm_num, ?_⟩
  rw [← h1, ← h2, zpow_one, mul_div_mul_comm, mul_div_assoc]

/-- Predpostavki `primer4_oklepaj` se dajo izpolniti (a = 3, b = 2). -/
example := primer4_oklepaj 3 2 (by norm_num) (by norm_num)

/-- Primer 4, korak 2: (2a⁴b⁻³)⁻² = 2⁻² · (a⁴)⁻² · (b⁻³)⁻² (a, b ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer4-faktorji
besedilo: »Potenco $-2$ uporabimo na vsakem faktorju: $(2a^4b^{-3})^{-2} = 2^{-2} \cdot (a^4)^{-2} \cdot (b^{-3})^{-2}$.« -/
theorem primer4_faktorji (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) : (2 * a ^ (4 : ℤ) * b ^ (-3 : ℤ)) ^ (-2 : ℤ) =
    2 ^ (-2 : ℤ) * (a ^ (4 : ℤ)) ^ (-2 : ℤ) * (b ^ (-3 : ℤ)) ^ (-2 : ℤ) := by rw [mul_zpow, mul_zpow]

/-- Predpostavki `primer4_faktorji` se dajo izpolniti (a = 3, b = 2). -/
example := primer4_faktorji 3 2 (by norm_num) (by norm_num)

/-- Primer 4: za a, b ≠ 0: a³ : a⁻¹ = a⁴, b⁻² : b¹ = b⁻³, (2a³b⁻²/(a⁻¹b))⁻² = (2a⁴b⁻³)⁻² = 2⁻²(a⁴)⁻²(b⁻³)⁻²
= 1/4 · a⁻⁸ · b⁶ = b⁶/(4a⁸).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer4
besedilo: »torej $\dfrac{1}{4} \cdot a^{-8} \cdot b^6 = \dfrac{b^6}{4a^8}$« -/
theorem primer4 (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    a ^ (3 : ℤ) / a ^ (-1 : ℤ) = a ^ (4 : ℤ) ∧ b ^ (-2 : ℤ) / b ^ (1 : ℤ) = b ^ (-3 : ℤ) ∧
    (2 * a ^ (3 : ℤ) * b ^ (-2 : ℤ) / (a ^ (-1 : ℤ) * b)) ^ (-2 : ℤ) = b ^ 6 / (4 * a ^ 8) := by
  have h1 : a ^ (3 : ℤ) / a ^ (-1 : ℤ) = a ^ (4 : ℤ) := by rw [← zpow_sub₀ ha]; norm_num
  have h2 : b ^ (-2 : ℤ) / b ^ (1 : ℤ) = b ^ (-3 : ℤ) := by rw [← zpow_sub₀ hb]; norm_num
  refine ⟨h1, h2, ?_⟩
  calc (2 * a ^ (3 : ℤ) * b ^ (-2 : ℤ) / (a ^ (-1 : ℤ) * b)) ^ (-2 : ℤ)
      = (2 * (a ^ (3 : ℤ) / a ^ (-1 : ℤ)) * (b ^ (-2 : ℤ) / b ^ (1 : ℤ))) ^ (-2 : ℤ) := by
        rw [zpow_one]; ring_nf
    _ = (2 * a ^ (4 : ℤ) * b ^ (-3 : ℤ)) ^ (-2 : ℤ) := by rw [h1, h2]
    _ = 2 ^ (-2 : ℤ) * (a ^ (4 : ℤ)) ^ (-2 : ℤ) * (b ^ (-3 : ℤ)) ^ (-2 : ℤ) := by rw [mul_zpow, mul_zpow]
    _ = 1 / 4 * a ^ (-8 : ℤ) * b ^ (6 : ℤ) := by rw [← zpow_mul, ← zpow_mul]; norm_num
    _ = b ^ 6 / (4 * a ^ 8) := by
      rw [zpow_neg, zpow_ofNat, zpow_ofNat]; field_simp

/-- Predpostavki `primer4` se dajo izpolniti (a = 1, b = 2). -/
example : (2 * (1 : ℝ) ^ (3 : ℤ) * 2 ^ (-2 : ℤ) / (1 ^ (-1 : ℤ) * 2)) ^ (-2 : ℤ) = 2 ^ 6 / (4 * 1 ^ 8) :=
  (primer4 1 2 one_ne_zero two_ne_zero).2.2

/-- Primer 4, Premisli: 2⁻² = 1/4; preizkus pri a = 1, b = 2: oklepaj 2·2⁻²/2 = 1/4, (1/4)⁻² = 16 in
2⁶/4 = 64/4 = 16.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#primer4-preizkus
besedilo: »Preizkus za $a = 1$, $b = 2$: oklepaj je $\dfrac{2 \cdot 2^{-2}}{2} = \dfrac{1}{4}$ in $\left(\dfrac{1}{4}\right)^{-2} = 16$, rezultat pa $\dfrac{2^6}{4} = \dfrac{64}{4} = 16$.« -/
theorem primer4_preizkus : (2 : ℝ) ^ (-2 : ℤ) = 1 / 4 ∧ (2 * 2 ^ (-2 : ℤ) / 2 : ℝ) = 1 / 4 ∧
    ((1 : ℝ) / 4) ^ (-2 : ℤ) = 16 ∧ ((2 : ℝ) ^ 6 / 4) = 64 / 4 ∧ (64 / 4 : ℝ) = 16 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1, Ponovitev: −3² = −(3·3) = −9 ≠ 9, (−3)² = (−3)(−3) = 9.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#napaka-minus
besedilo: »Pravilno: $-3^2 = -(3 \cdot 3) = -9$, medtem ko je $(-3)^2 = (-3) \cdot (-3) = 9$.« -/
theorem napaka_minus : -(3 : ℝ) ^ 2 = -(3 * 3) ∧ (-(3 * 3) : ℝ) = -9 ∧ (-9 : ℝ) ≠ 9 ∧
    (-3 : ℝ) ^ 2 = (-3) * (-3) ∧ ((-3) * (-3) : ℝ) = 9 := by norm_num

/-- Pogoste napake 2, Ponovitev, Analogija: 2³·2⁴ = 2⁷ = 128, ne 2¹² ne 4⁷; (2³)⁴ = 2¹²; 3 + 4 = 7 faktorjev.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#napaka-eksponenti
besedilo: »Pravilno: $2^3 \cdot 2^4 = 2^7 = 128$.« -/
theorem napaka_eksponenti : (2 : ℝ) ^ 3 * 2 ^ 4 = 2 ^ 7 ∧ (2 : ℝ) ^ 7 = 128 ∧ (2 : ℝ) ^ 3 * 2 ^ 4 ≠ 2 ^ 12 ∧
    (2 : ℝ) ^ 3 * 2 ^ 4 ≠ 4 ^ 7 ∧ ((2 : ℝ) ^ 3) ^ 4 = 2 ^ 12 := by norm_num

/-- Pogoste napake 4, Ponovitev: 2⁻³ = 1/2³ = 1/8, ni −8 ne −1/8; 5⁰ = 1 ≠ 0.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#napaka-negativni
besedilo: »Pravilno: $2^{-3} = \dfrac{1}{2^3} = \dfrac{1}{8}$.« -/
theorem napaka_negativni : (2 : ℝ) ^ (-3 : ℤ) = 1 / 2 ^ 3 ∧ (1 / 2 ^ 3 : ℝ) = 1 / 8 ∧ (2 : ℝ) ^ (-3 : ℤ) ≠ -8 ∧
    (2 : ℝ) ^ (-3 : ℤ) ≠ -1 / 8 ∧ (5 : ℝ) ^ (0 : ℤ) = 1 ∧ (5 : ℝ) ^ (0 : ℤ) ≠ 0 := by norm_num

/-- Pogoste napake 5: 3·2² = 3·4 = 12 ≠ 6² = 36; 2a⁻³ = 2·1/a³ = 2/a³ (a ≠ 0), ni 1/(2a³) (pri a = 1).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#napaka-obseg
besedilo: »Pravilno: $3 \cdot 2^2 = 3 \cdot 4 = 12$, medtem ko je $6^2 = 36$.« -/
theorem napaka_obseg : (3 : ℝ) * 2 ^ 2 = 3 * 4 ∧ (3 * 4 : ℝ) = 12 ∧ (6 : ℝ) ^ 2 = 36 ∧ (12 : ℝ) ≠ 36 ∧
    (∀ a : ℝ, a ≠ 0 → 2 * a ^ (-3 : ℤ) = 2 * (1 / a ^ 3) ∧ 2 * (1 / a ^ 3) = 2 / a ^ 3) ∧
    2 * (1 : ℝ) ^ (-3 : ℤ) ≠ 1 / (2 * 1 ^ 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun a _ => ⟨?_, by ring⟩, by norm_num⟩
  rw [zpow_neg, one_div]; norm_cast

/-- Predpostavka `napaka_obseg` se da izpolniti (a = 2). -/
example := napaka_obseg.2.2.2.2.1 2 two_ne_zero

/-! ## Povzetek in ponovitev -/

/-- Povzetek: −2⁴ = −16 in (−2)⁴ = 16 nista enaka.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-minus
besedilo: »$-2^4 \neq (-2)^4$.« -/
theorem povzetek_minus : -(2 : ℝ) ^ 4 ≠ (-2) ^ 4 := by norm_num

/-- Povzetek: a⁰ = 1 in a⁻ⁿ = 1/aⁿ za a ≠ 0.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-nicta
besedilo: »$$a^0 = 1 \qquad a^{-n} = \dfrac{1}{a^n}$$« -/
theorem povzetek_nicta (a : ℝ) (ha : a ≠ 0) (n : ℕ) : a ^ (0 : ℤ) = 1 ∧ a ^ (-(n : ℤ)) = 1 / a ^ n :=
  ⟨zpow_zero a, (negativni a ha n).1⟩

/-- Predpostavka `povzetek_nicta` se da izpolniti (a = 5, n = 2). -/
example := povzetek_nicta 5 (by norm_num) 2

/-- Povzetek: (a/b)⁻ⁿ = (b/a)ⁿ za a, b ≠ 0 in celo n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-obrni
besedilo: »$$\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$$« -/
theorem povzetek_obrni (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (n : ℤ) : (a / b) ^ (-n) = (b / a) ^ n :=
  (obrni a b ha hb 0 n).1

/-- Predpostavki `povzetek_obrni` se dajo izpolniti (a = 3, b = 5, n = 2). -/
example := povzetek_obrni 3 5 (by norm_num) (by norm_num) 2

/-- Povzetek: aᵐ · aⁿ = aᵐ⁺ⁿ za a ≠ 0 in cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-mnozenje
besedilo: »$$a^m \cdot a^n = a^{m+n}$$« -/
theorem povzetek_mnozenje (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : a ^ m * a ^ n = a ^ (m + n) := (zpow_add₀ ha m n).symm

/-- Predpostavka `povzetek_mnozenje` se da izpolniti (a = 3, m = 5, n = −7). -/
example := povzetek_mnozenje 3 (by norm_num) 5 (-7)

/-- Povzetek: aᵐ : aⁿ = aᵐ⁻ⁿ za a ≠ 0 in cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-deljenje
besedilo: »$$a^m : a^n = a^{m-n}$$« -/
theorem povzetek_deljenje (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : a ^ m / a ^ n = a ^ (m - n) := (zpow_sub₀ ha m n).symm

/-- Predpostavka `povzetek_deljenje` se da izpolniti (a = 5, m = 4, n = 7). -/
example := povzetek_deljenje 5 (by norm_num) 4 7

/-- Povzetek: (aᵐ)ⁿ = aᵐⁿ za a ≠ 0 in cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-potenca
besedilo: »$$(a^m)^n = a^{m \cdot n}$$« -/
theorem povzetek_potenca (a : ℝ) (_ha : a ≠ 0) (m n : ℤ) : (a ^ m) ^ n = a ^ (m * n) := (zpow_mul a m n).symm

/-- Predpostavka `povzetek_potenca` se da izpolniti (a = 2, m = −1, n = 3). -/
example := povzetek_potenca 2 (by norm_num) (-1) 3

/-- Povzetek: (ab)ⁿ = aⁿbⁿ za a, b ≠ 0 in celo n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-zmnozek
besedilo: »$$(a \cdot b)^n = a^n \cdot b^n$$« -/
theorem povzetek_zmnozek (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (n : ℤ) : (a * b) ^ n = a ^ n * b ^ n := mul_zpow a b n

/-- Predpostavki `povzetek_zmnozek` se dajo izpolniti (a = 2, b = 5, n = −3). -/
example := povzetek_zmnozek 2 5 (by norm_num) (by norm_num) (-3)

/-- Povzetek: (a/b)ⁿ = aⁿ/bⁿ za a, b ≠ 0 in celo n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-kolicnik
besedilo: »$$\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$$« -/
theorem povzetek_kolicnik (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (n : ℤ) : (a / b) ^ n = a ^ n / b ^ n := div_zpow a b n

/-- Predpostavki `povzetek_kolicnik` se dajo izpolniti (a = 3, b = 2, n = −2). -/
example := povzetek_kolicnik 3 2 (by norm_num) (by norm_num) (-2)

/-- Povzetek: pravila (a + b)ⁿ = aⁿ + bⁿ ni; za a, b > 0 in n ≥ 2 je celo vedno (a + b)ⁿ > aⁿ + bⁿ, torej različno.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-vsota
besedilo: »Za vsoto takega pravila ni: v splošnem je $(a + b)^n \neq a^n + b^n$.« -/
theorem povzetek_vsota (a b : ℝ) (n : ℕ) (ha : 0 < a) (hb : 0 < b) (hn : 2 ≤ n) :
    a ^ n + b ^ n < (a + b) ^ n ∧ (a + b) ^ n ≠ a ^ n + b ^ n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h1 : a ^ (1 + k) + b ^ (1 + k) ≤ (a + b) ^ (1 + k) := pow_add_pow_le ha.le hb.le (by omega)
  have h2 : a ^ (2 + k) + b ^ (2 + k) < (a + b) ^ (2 + k) := by
    have e : ∀ x : ℝ, x ^ (2 + k) = x ^ (1 + k) * x := fun x => by rw [← pow_succ]; congr 1; omega
    have p1 : 0 < a ^ (1 + k) * b := by positivity
    have p2 : 0 < b ^ (1 + k) * a := by positivity
    have p3 := mul_le_mul_of_nonneg_right h1 (add_pos ha hb).le
    rw [e, e, e]; linarith
  exact ⟨h2, h2.ne'⟩

/-- Predpostavke `povzetek_vsota` se dajo izpolniti ((2 + 3)² > 2² + 3²). -/
example := povzetek_vsota 2 3 2 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: število x ima znanstveni zapis a · 10ⁿ (1 ≤ a < 10, n celo) natanko tedaj, ko je 10ⁿ ≤ x < 10ⁿ⁺¹; tedaj je
a = x/10ⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#povzetek-znanstveni
besedilo: »**Znanstveni zapis**: $a \cdot 10^n$ z $1 \le a < 10$ in celim $n$.« -/
theorem povzetek_znanstveni (x a : ℝ) (n : ℤ) :
    (x = a * 10 ^ n ∧ 1 ≤ a ∧ a < 10) ↔ a = x / 10 ^ n ∧ 10 ^ n ≤ x ∧ x < 10 ^ (n + 1) := by
  have h : (10 : ℝ) ^ n ≠ 0 := zpow_ne_zero n (by norm_num)
  constructor
  · intro p
    exact ⟨by rw [eq_div_iff h]; exact p.1.symm, (znan_pas x n).1 ⟨a, p⟩⟩
  · rintro ⟨rfl, q⟩
    obtain ⟨b, hb⟩ := (znan_pas x n).2 q
    have e : x / 10 ^ n = b := by rw [div_eq_iff h]; exact hb.1
    rw [e]; exact hb

/-- Ponovitev: (aᵐ)ⁿ = aᵐⁿ za a ≠ 0 in cela m, n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-potenca
besedilo: »$(a^m)^n = a^{m \cdot n}$ (na pamet)« -/
theorem ponovitev_potenca (a : ℝ) (ha : a ≠ 0) (m n : ℤ) : (a ^ m) ^ n = a ^ (m * n) := povzetek_potenca a ha m n

/-- Predpostavka `ponovitev_potenca` se da izpolniti (a = 10, m = 2, n = 3). -/
example := ponovitev_potenca 10 (by norm_num) 2 3

/-- Ponovitev: (ab)ⁿ = aⁿbⁿ in (a/b)ⁿ = aⁿ/bⁿ za a, b ≠ 0 in celo n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-zmnozek
besedilo: »$(a \cdot b)^n = a^n \cdot b^n$, $\left(\frac{a}{b}\right)^n = \frac{a^n}{b^n}$ (na pamet)« -/
theorem ponovitev_zmnozek (a b : ℝ) (_ha : a ≠ 0) (_hb : b ≠ 0) (n : ℤ) : (a * b) ^ n = a ^ n * b ^ n ∧
    (a / b) ^ n = a ^ n / b ^ n := ⟨mul_zpow a b n, div_zpow a b n⟩

/-- Predpostavki `ponovitev_zmnozek` se dajo izpolniti (a = 3, b = 2, n = 2). -/
example := ponovitev_zmnozek 3 2 (by norm_num) (by norm_num) 2

/-- Ponovitev: a⁰ = 1 in a⁻ⁿ = 1/aⁿ za a ≠ 0.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-nicta
besedilo: »$a^0 = 1$ in $a^{-n} = \frac{1}{a^n}$ za $a \neq 0$ (na pamet)« -/
theorem ponovitev_nicta (a : ℝ) (ha : a ≠ 0) (n : ℕ) : a ^ (0 : ℤ) = 1 ∧ a ^ (-(n : ℤ)) = 1 / a ^ n :=
  povzetek_nicta a ha n

/-- Predpostavka `ponovitev_nicta` se da izpolniti (a = −4, n = 3). -/
example := ponovitev_nicta (-4) (by norm_num) 3

/-- Ponovitev: (a/b)⁻ⁿ = (b/a)ⁿ za a, b ≠ 0 in celo n.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-obrni
besedilo: »$\left(\frac{a}{b}\right)^{-n} = \left(\frac{b}{a}\right)^n$ (na pamet)« -/
theorem ponovitev_obrni (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (n : ℤ) : (a / b) ^ (-n) = (b / a) ^ n :=
  povzetek_obrni a b ha hb n

/-- Predpostavki `ponovitev_obrni` se dajo izpolniti (a = 2, b = 5, n = 2). -/
example := ponovitev_obrni 2 5 (by norm_num) (by norm_num) 2

/-- Ponovitev: znanstveni zapis z 1 ≤ a < 10 je enoličen: iz a · 10ⁿ = b · 10ᵐ sledi a = b in n = m.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-znanstveni
besedilo: »znanstveni zapis: $a \cdot 10^n$ z $1 \le a < 10$ (na pamet)« -/
theorem ponovitev_znanstveni (a b : ℝ) (n m : ℤ) (ha : 1 ≤ a ∧ a < 10) (hb : 1 ≤ b ∧ b < 10)
    (h : a * 10 ^ n = b * 10 ^ m) : a = b ∧ n = m := znan_enolicen _ a b n m ⟨rfl, ha⟩ ⟨h, hb⟩

/-- Predpostavke `ponovitev_znanstveni` se dajo izpolniti (6 · 10³). -/
example := ponovitev_znanstveni 6 6 3 3 (by norm_num) (by norm_num) rfl

/-- Ponovitev: −3² = −9 in (−3)² = 9.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-minus
besedilo: »Minus brez oklepaja ni del osnove: $-3^2 = -9$, $(-3)^2 = 9$.« -/
theorem ponovitev_minus : -(3 : ℝ) ^ 2 = -9 ∧ (-3 : ℝ) ^ 2 = 9 := by norm_num

/-- Ponovitev: pri množenju se eksponenta seštejeta, 2³ · 2⁴ = 2³⁺⁴ = 2⁷; pri potenci potence se zmnožita, (2³)⁴ = 2³·⁴;
2³ · 2⁴ ni 2³·⁴.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-eksponenti
besedilo: »Pri množenju eksponente seštevaš, množiš jih le pri potenci potence: $2^3 \cdot 2^4 = 2^7$.« -/
theorem ponovitev_eksponenti : (2 : ℝ) ^ 3 * 2 ^ 4 = 2 ^ (3 + 4) ∧ (2 : ℝ) ^ 3 * 2 ^ 4 = 2 ^ 7 ∧
    ((2 : ℝ) ^ 3) ^ 4 = 2 ^ (3 * 4) ∧ (2 : ℝ) ^ 3 * 2 ^ 4 ≠ 2 ^ (3 * 4) := by norm_num

/-- Ponovitev: 2⁻³ = 1/8, obratna vrednost števila 2³ (njun zmnožek je 1), in ni negativno število.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ponovitev-negativni
besedilo: »Negativni eksponent da obratno vrednost, ne negativnega števila: $2^{-3} = \frac{1}{8}$.« -/
theorem ponovitev_negativni : (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ (2 : ℝ) ^ (-3 : ℤ) * 2 ^ 3 = 1 ∧
    ¬ (2 : ℝ) ^ (-3 : ℤ) < 0 := by norm_num

/-! ## Za maturo -/

/-- Naloga 1: za x, y ≠ 0 je (x⁻²y³)² = x⁻⁴y⁶, števec x⁻⁴y⁶·x⁵ = x⁻⁴⁺⁵y⁶ = xy⁶, imenovalec (xy⁻¹)³ = x³y⁻³,
količnik x¹⁻³y⁶⁻⁽⁻³⁾ = x⁻²y⁹ = y⁹/x².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1
besedilo: »Odgovor: $\dfrac{(x^{-2}y^3)^2 \cdot x^5}{(xy^{-1})^3} = \dfrac{y^9}{x^2}$.« -/
theorem naloga1 (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    (x ^ (-2 : ℤ) * y ^ (3 : ℤ)) ^ (2 : ℤ) = x ^ (-4 : ℤ) * y ^ (6 : ℤ) ∧
    x ^ (-4 : ℤ) * y ^ (6 : ℤ) * x ^ (5 : ℤ) = x * y ^ (6 : ℤ) ∧
    (x * y ^ (-1 : ℤ)) ^ (3 : ℤ) = x ^ (3 : ℤ) * y ^ (-3 : ℤ) ∧
    (x * y ^ (6 : ℤ)) / (x ^ (3 : ℤ) * y ^ (-3 : ℤ)) = x ^ (-2 : ℤ) * y ^ (9 : ℤ) ∧
    x ^ (-2 : ℤ) * y ^ (9 : ℤ) = y ^ 9 / x ^ 2 ∧
    (x ^ (-2 : ℤ) * y ^ (3 : ℤ)) ^ (2 : ℤ) * x ^ (5 : ℤ) / (x * y ^ (-1 : ℤ)) ^ (3 : ℤ) = y ^ 9 / x ^ 2 := by
  have e1 : (x ^ (-2 : ℤ) * y ^ (3 : ℤ)) ^ (2 : ℤ) = x ^ (-4 : ℤ) * y ^ (6 : ℤ) := by
    rw [mul_zpow, ← zpow_mul, ← zpow_mul]; norm_num
  have e2 : x ^ (-4 : ℤ) * y ^ (6 : ℤ) * x ^ (5 : ℤ) = x * y ^ (6 : ℤ) := by
    rw [mul_right_comm, ← zpow_add₀ hx]; norm_num
  have e3 : (x * y ^ (-1 : ℤ)) ^ (3 : ℤ) = x ^ (3 : ℤ) * y ^ (-3 : ℤ) := by
    rw [mul_zpow, ← zpow_mul]; norm_num
  have e4 : (x * y ^ (6 : ℤ)) / (x ^ (3 : ℤ) * y ^ (-3 : ℤ)) = x ^ (-2 : ℤ) * y ^ (9 : ℤ) := by
    rw [mul_div_mul_comm, ← zpow_sub₀ hy,
      show x / x ^ (3 : ℤ) = x ^ ((1 : ℤ) - 3) by rw [zpow_sub₀ hx, zpow_one]]
    norm_num
  have e5 : x ^ (-2 : ℤ) * y ^ (9 : ℤ) = y ^ 9 / x ^ 2 := by
    rw [zpow_neg, zpow_ofNat, zpow_ofNat]; field_simp
  refine ⟨e1, e2, e3, e4, e5, ?_⟩
  rw [e1, e2, e3, e4, e5]

/-- Predpostavki `naloga1` se dajo izpolniti (x = 1, y = 2). -/
example : ((1 : ℝ) ^ (-2 : ℤ) * 2 ^ (3 : ℤ)) ^ (2 : ℤ) * 1 ^ (5 : ℤ) / (1 * 2 ^ (-1 : ℤ)) ^ (3 : ℤ) = 2 ^ 9 / 1 ^ 2 :=
  (naloga1 1 2 one_ne_zero two_ne_zero).2.2.2.2.2

/-- Naloga 1, korak 1: (x⁻²y³)² = x⁻⁴y⁶ in števec x⁻⁴y⁶ · x⁵ = x⁻⁴⁺⁵y⁶ = xy⁶ (x, y ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1-stevec
besedilo: »Števec: po pravilih za potenco zmnožka in potenco potence je $(x^{-2}y^3)^2 = x^{-4}y^6$, zato je števec $x^{-4}y^6 \cdot x^5 = x^{-4+5}y^6 = xy^6$.« -/
theorem naloga1_stevec (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    (x ^ (-2 : ℤ) * y ^ (3 : ℤ)) ^ (2 : ℤ) = x ^ (-4 : ℤ) * y ^ (6 : ℤ) ∧
    x ^ (-4 : ℤ) * y ^ (6 : ℤ) * x ^ (5 : ℤ) = x ^ ((-4 : ℤ) + 5) * y ^ (6 : ℤ) ∧
    x ^ ((-4 : ℤ) + 5) * y ^ (6 : ℤ) = x * y ^ (6 : ℤ) := by
  have h := naloga1 x y hx hy
  exact ⟨h.1, by rw [zpow_add₀ hx, mul_right_comm], by norm_num⟩

/-- Predpostavki `naloga1_stevec` se dajo izpolniti (x = 3, y = 2). -/
example := naloga1_stevec 3 2 (by norm_num) (by norm_num)

/-- Naloga 1, korak 2: (xy⁻¹)³ = x³y⁻³ (x, y ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1-imenovalec
besedilo: »Imenovalec: $(xy^{-1})^3 = x^3y^{-3}$.« -/
theorem naloga1_imenovalec (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    (x * y ^ (-1 : ℤ)) ^ (3 : ℤ) = x ^ (3 : ℤ) * y ^ (-3 : ℤ) := (naloga1 x y hx hy).2.2.1

/-- Predpostavki `naloga1_imenovalec` se dajo izpolniti (x = 3, y = 2). -/
example := naloga1_imenovalec 3 2 (by norm_num) (by norm_num)

/-- Naloga 1, korak 3: xy⁶/(x³y⁻³) = x¹⁻³y⁶⁻⁽⁻³⁾ = x⁻²y⁹ (x, y ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1-deljenje
besedilo: »Deljenje potenc z isto osnovo: $\dfrac{xy^6}{x^3y^{-3}} = x^{1-3}y^{6-(-3)} = x^{-2}y^9$.« -/
theorem naloga1_deljenje (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    x * y ^ (6 : ℤ) / (x ^ (3 : ℤ) * y ^ (-3 : ℤ)) = x ^ ((1 : ℤ) - 3) * y ^ ((6 : ℤ) - -3) ∧
    x ^ ((1 : ℤ) - 3) * y ^ ((6 : ℤ) - -3) = x ^ (-2 : ℤ) * y ^ (9 : ℤ) := by
  have e : x ^ ((1 : ℤ) - 3) * y ^ ((6 : ℤ) - -3) = x ^ (-2 : ℤ) * y ^ (9 : ℤ) := by norm_num
  exact ⟨(naloga1 x y hx hy).2.2.2.1.trans e.symm, e⟩

/-- Predpostavki `naloga1_deljenje` se dajo izpolniti (x = 3, y = 2). -/
example := naloga1_deljenje 3 2 (by norm_num) (by norm_num)

/-- Naloga 1, korak 4: x⁻²y⁹ = y⁹/x² (x, y ≠ 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1-brez-negativnih
besedilo: »Brez negativnih eksponentov: $x^{-2}y^9 = \dfrac{y^9}{x^2}$.« -/
theorem naloga1_brez_negativnih (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    x ^ (-2 : ℤ) * y ^ (9 : ℤ) = y ^ 9 / x ^ 2 := (naloga1 x y hx hy).2.2.2.2.1

/-- Predpostavki `naloga1_brez_negativnih` se dajo izpolniti (x = 3, y = 2). -/
example := naloga1_brez_negativnih 3 2 (by norm_num) (by norm_num)

/-- Naloga 1, preizkus pri x = 1, y = 2: 8²·1/(1/2)³ = 64·8 = 512 = 2⁹.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga1-preizkus
besedilo: »izvirni izraz je $\dfrac{8^2 \cdot 1}{\left(\frac{1}{2}\right)^3} = 64 \cdot 8 = 512$, rezultat pa $2^9 = 512$« -/
theorem naloga1_preizkus : ((8 : ℝ) ^ 2 * 1) / (1 / 2) ^ 3 = 64 * 8 ∧ (64 * 8 : ℝ) = 512 ∧ (2 : ℝ) ^ 9 = 512 := by
  norm_num

/-- Naloga 2: prostornina krvi V v mm³ (5,2 L, 1 L = 10⁶ mm³). -/
noncomputable def V : ℝ := 5.2 * 10 ^ 6

/-- Naloga 2: število krvničk K (4,8 · 10⁶ na mm³). -/
noncomputable def K : ℝ := V * (4.8 * 10 ^ 6)

/-- Naloga 2: dolžina vrste s v metrih (premer krvničke 7,6 · 10⁻⁶ m). -/
noncomputable def s : ℝ := K * (7.6 * 10 ^ (-6 : ℤ))

/-- Naloga 2 a), korak 1: iz 1 L = 1 dm³ in 1 dm = 10² mm sledi 1 dm³ = (10²)³ mm³ = 10⁶ mm³, torej 1 L = 10⁶ mm³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2a-pretvorba
besedilo: »a) $1\,\text{L} = 1\,\text{dm}^3$ in $1\,\text{dm} = 10^2\,\text{mm}$, zato je $1\,\text{dm}^3 = (10^2)^3\,\text{mm}^3 = 10^6\,\text{mm}^3$.« -/
theorem naloga2a_pretvorba (L dm mm : ℝ) (hL : L = dm ^ 3) (hdm : dm = 10 ^ 2 * mm) :
    dm ^ 3 = (10 ^ 2) ^ 3 * mm ^ 3 ∧ (10 ^ 2) ^ 3 * mm ^ 3 = 10 ^ 6 * mm ^ 3 ∧ L = 10 ^ 6 * mm ^ 3 := by
  subst hL hdm
  refine ⟨by ring, by ring, by ring⟩

/-- Predpostavki `naloga2a_pretvorba` se dajo izpolniti (mm = 1, dm = 100, L = 10⁶). -/
example := naloga2a_pretvorba (10 ^ 6) 100 1 (by norm_num) (by norm_num)

/-- Naloga 2 a): 1 dm³ = (10²)³ mm³ = 10⁶ mm³, V = 5,2·10⁶ mm³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2a
besedilo: »$V = 5{,}2\,\text{dm}^3 = 5{,}2 \cdot 10^6\,\text{mm}^3$.« -/
theorem naloga2a : ((10 : ℝ) ^ 2) ^ 3 = 10 ^ 6 ∧ (5.2 : ℝ) * 10 ^ 6 = 5200000 := by norm_num

/-- Naloga 2 b), korak 3: K = 5,2 · 10⁶ · 4,8 · 10⁶ = (5,2 · 4,8) · 10⁶⁺⁶ = 24,96 · 10¹².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2b-zmnozek
besedilo: »b) $K = 5{,}2 \cdot 10^6 \cdot 4{,}8 \cdot 10^6 = (5{,}2 \cdot 4{,}8) \cdot 10^{6+6} = 24{,}96 \cdot 10^{12}$.« -/
theorem naloga2b_zmnozek : K = 5.2 * 10 ^ 6 * (4.8 * 10 ^ 6) ∧ K = (5.2 * 4.8) * 10 ^ (6 + 6) ∧
    K = 24.96 * 10 ^ 12 := by
  rw [K, V]; norm_num

/-- Naloga 2 b): K = 5,2·10⁶·4,8·10⁶ = 24,96·10¹² = 2,496·10¹³ ≈ 2,5·10¹³ (napaka pod pol enote zadnjega mesta).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2b
besedilo: »Popravimo zapis: $24{,}96 \cdot 10^{12} = 2{,}496 \cdot 10^{13} \approx 2{,}5 \cdot 10^{13}$.« -/
theorem naloga2b : (5.2 : ℝ) * 4.8 = 24.96 ∧ (5.2 : ℝ) * 10 ^ 6 * (4.8 * 10 ^ 6) = 24.96 * 10 ^ 12 ∧
    (24.96 : ℝ) * 10 ^ 12 = 2.496 * 10 ^ 13 ∧ |(2.496 : ℝ) - 2.5| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Naloga 2 c): s = 2,496·10¹³·7,6·10⁻⁶ m = 18,9696·10⁷ m = 1,89696·10⁸ m = 1,89696·10⁵ km ≈ 1,9·10⁵ km;
razmerje 1,89696·10⁵/(4,0·10⁴) = 4,7424 ≈ 5.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2c
besedilo: »Razmerje: $\dfrac{1{,}89696 \cdot 10^5}{4{,}0 \cdot 10^4} = 4{,}7424 \approx 5$.« -/
theorem naloga2c : (2.496 : ℝ) * 10 ^ (13 : ℤ) * (7.6 * 10 ^ (-6 : ℤ)) = 18.9696 * 10 ^ (7 : ℤ) ∧
    (18.9696 : ℝ) * 10 ^ (7 : ℤ) = 1.89696 * 10 ^ (8 : ℤ) ∧
    (1.89696 : ℝ) * 10 ^ (8 : ℤ) / 10 ^ (3 : ℤ) = 1.89696 * 10 ^ (5 : ℤ) ∧ |(1.89696 : ℝ) - 1.9| < 0.05 ∧
    (1.89696 : ℝ) * 10 ^ (5 : ℤ) / (4.0 * 10 ^ (4 : ℤ)) = 4.7424 ∧ |(4.7424 : ℝ) - 5| < 0.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Naloga 2 c), korak 5: s = K · d = 2,496 · 10¹³ · 7,6 · 10⁻⁶ m = 18,9696 · 10⁷ m = 1,89696 · 10⁸ m.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2c-dolzina
besedilo: »$s = K \cdot d = 2{,}496 \cdot 10^{13} \cdot 7{,}6 \cdot 10^{-6}\,\text{m} = 18{,}9696 \cdot 10^{7}\,\text{m} = 1{,}89696 \cdot 10^{8}\,\text{m}$,« -/
theorem naloga2c_dolzina : s = K * (7.6 * 10 ^ (-6 : ℤ)) ∧ K = 2.496 * 10 ^ 13 ∧
    s = 2.496 * 10 ^ 13 * 7.6 * 10 ^ (-6 : ℤ) ∧ s = 18.9696 * 10 ^ 7 ∧ s = 1.89696 * 10 ^ 8 := by
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> simp only [s, K, V] <;> norm_num

/-- Naloga 2 c), korak 6: iz 1 km = 10³ m sledi s = 1,89696 · 10⁵ km, zaokroženo 1,9 · 10⁵ km (napaka največ pol enote
zadnjega mesta).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2c-km
besedilo: »c) Ker je $1\,\text{km} = 10^3\,\text{m}$, je $s = 1{,}89696 \cdot 10^{5}\,\text{km} \approx 1{,}9 \cdot 10^5\,\text{km}$.« -/
theorem naloga2c_km (km m : ℝ) (hkm : 1 * km = 10 ^ 3 * m) : s * m = 1.89696 * 10 ^ 5 * km ∧
    |(1.89696 : ℝ) - 1.9| ≤ 0.05 := by
  refine ⟨?_, naloga2c.2.2.2.1.le⟩
  rw [naloga2c_dolzina.2.2.2.2, ← one_mul km, hkm]
  generalize hc : (1.89696 : ℝ) = c
  ring

/-- Predpostavka `naloga2c_km` se da izpolniti (m = 1, km = 1000). -/
example := naloga2c_km 1000 1 (by norm_num)

/-- Naloga 2, odgovor iz podatkov naloge: V = 5,2 · 10⁶ mm³; K ≈ 2,5 · 10¹³ in s ≈ 1,9 · 10⁵ km (s je v metrih, zato s/10³;
napaki največ pol enote zadnjega mesta); razmerje z obsegom 4,0 · 10⁴ km se zaokroži na 5.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#naloga2-odgovor
besedilo: »Odgovor: $V = 5{,}2 \cdot 10^6\,\text{mm}^3$, $K \approx 2{,}5 \cdot 10^{13}$, $s \approx 1{,}9 \cdot 10^5\,\text{km}$; vrsta je približno petkrat daljša od obsega Zemlje.« -/
theorem naloga2_odgovor : V = 5.2 * 10 ^ 6 ∧ |K - 2.5 * 10 ^ 13| ≤ 0.05 * 10 ^ 13 ∧
    |s / 10 ^ 3 - 1.9 * 10 ^ 5| ≤ 0.05 * 10 ^ 5 ∧ |s / 10 ^ 3 / (4.0 * 10 ^ 4) - 5| ≤ 0.5 := by
  rw [naloga2c_dolzina.2.2.2.2, naloga2c_dolzina.2.1]
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

/-! ## Ustna vprašanja in »Drugače« -/

/-- Ustno vprašanje 1: za a ≠ 0 je aⁿ : aⁿ = aⁿ⁻ⁿ = a⁰ in aⁿ : aⁿ = 1, zato a⁰ = 1; aⁿ · a⁻ⁿ = a⁰ = 1, zato je a⁻ⁿ = 1/aⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ustno1-izpeljava
besedilo: »Iz $a^n : a^n = a^{n-n} = a^0$ in iz tega, da je količnik dveh enakih števil enak $1$, sledi $a^0 = 1$. Iz $a^n \cdot a^{-n} = a^0 = 1$ sledi, da je $a^{-n}$ obratna vrednost potence $a^n$, torej $a^{-n} = \dfrac{1}{a^n}$.« -/
theorem ustno1_izpeljava (a : ℝ) (ha : a ≠ 0) (n : ℤ) : a ^ n / a ^ n = a ^ (n - n) ∧ a ^ (n - n) = a ^ (0 : ℤ) ∧
    a ^ n / a ^ n = 1 ∧ a ^ (0 : ℤ) = 1 ∧ a ^ n * a ^ (-n) = a ^ (0 : ℤ) ∧ a ^ n * a ^ (-n) = 1 ∧
    a ^ (-n) = 1 / a ^ n := by
  have h : a ^ n ≠ 0 := zpow_ne_zero n ha
  refine ⟨(zpow_sub₀ ha n n).symm, by rw [sub_self], div_self h, zpow_zero a, ?_, ?_, by rw [zpow_neg, one_div]⟩
  · rw [← zpow_add₀ ha, add_neg_cancel]
  · rw [← zpow_add₀ ha, add_neg_cancel, zpow_zero]

/-- Predpostavka `ustno1_izpeljava` se da izpolniti (a = 2, n = 3). -/
example := ustno1_izpeljava 2 two_ne_zero 3

/-- Ustno vprašanje 2: aᵐ je zmnožek m faktorjev a, aⁿ zmnožek n faktorjev a; ko ju združimo, imamo m + n faktorjev a,
zato je aᵐ · aⁿ = aᵐ⁺ⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#ustno2-stetje
besedilo: »Potenca $a^m$ je zmnožek $m$ faktorjev $a$, potenca $a^n$ pa zmnožek $n$ faktorjev $a$. V zmnožku $a^m \cdot a^n$ je zato skupaj $m + n$ enakih faktorjev $a$, torej $a^m \cdot a^n = a^{m+n}$.« -/
theorem ustno2_stetje (a : ℝ) (m n : ℕ) : a ^ m = (List.replicate m a).prod ∧ a ^ n = (List.replicate n a).prod ∧
    a ^ m * a ^ n = (List.replicate m a ++ List.replicate n a).prod ∧
    List.replicate m a ++ List.replicate n a = List.replicate (m + n) a ∧ a ^ m * a ^ n = a ^ (m + n) := by
  refine ⟨potenca_obrazec a m, potenca_obrazec a n, ?_, List.replicate_append_replicate, (pow_add a m n).symm⟩
  rw [List.prod_append, ← potenca_obrazec, ← potenca_obrazec]

/-- Analogija (stolpnica): v nadstropju k piše 10ᵏ (klet: k < 0). -/
noncomputable def nad (k : ℤ) : ℝ := 10 ^ k

/-- Analogija: v pritličju piše 1, nadstropje više je desetkrat več (v 3. piše 1000), nadstropje niže desetkrat manj
(v 2. kleti piše 0,01).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#stolpnica-nadstropja
besedilo: »V pritličju (nadstropje $0$) piše $10^0 = 1$. Vsako nadstropje navzgor pomnoži z $10$, zato v 3. nadstropju piše $10^3 = 1000$. Vsako nadstropje navzdol, v klet, deli z $10$, zato v 2. kleti (nadstropje $-2$) piše $10^{-2} = 0{,}01$.« -/
theorem stolpnica_nadstropja : nad 0 = 1 ∧ (∀ k, nad (k + 1) = nad k * 10) ∧ nad 3 = 1000 ∧
    (∀ k, nad (k - 1) = nad k / 10) ∧ nad (-2) = 0.01 := by
  have h : (10 : ℝ) ≠ 0 := by norm_num
  refine ⟨by norm_num [nad], fun k => zpow_add_one₀ h k, by norm_num [nad], fun k => ?_, by norm_num [nad]⟩
  rw [nad, zpow_sub_one₀ h, nad, div_eq_mul_inv]

/-- Analogija, vožnja navzgor: iz k-tega nadstropja j nadstropij gor pomeni množenje z 10ʲ, ker se poti seštejeta;
10³ · 10² = 10⁵.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#stolpnica-gor
besedilo: »**Množenje je vožnja navzgor.** Iz 3. nadstropja se pelješ 2 nadstropji gor in prideš v 5.: $10^{3} \cdot 10^{2} = 10^{5}$. Eksponenta se seštejeta, ker se seštejeta poti.« -/
theorem stolpnica_gor : (∀ k j, nad k * nad j = nad (k + j)) ∧ (3 + 2 : ℤ) = 5 ∧
    (10 : ℝ) ^ 3 * 10 ^ 2 = 10 ^ 5 :=
  ⟨fun k j => (zpow_add₀ (by norm_num) k j).symm, by norm_num, by norm_num⟩

/-- Analogija, vožnja navzdol: j nadstropij dol pomeni deljenje z 10ʲ; 5 − 7 = −2 in 10⁵ : 10⁷ = 10⁻².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#stolpnica-dol
besedilo: »**Deljenje je vožnja navzdol.** Iz 5. nadstropja se pelješ 7 nadstropij dol in prideš v 2. klet: $10^5 : 10^7 = 10^{-2}$.« -/
theorem stolpnica_dol : (∀ k j, nad k / nad j = nad (k - j)) ∧ (5 - 7 : ℤ) = -2 ∧
    (10 : ℝ) ^ 5 / 10 ^ 7 = 10 ^ (-2 : ℤ) :=
  ⟨fun k j => (zpow_sub₀ (by norm_num) k j).symm, by norm_num, by norm_num⟩

/-- Analogija, enake vožnje: (10²)³ = 10² · 10² · 10² = 10²·³ = 10⁶, 2 · 3 = 2 + 2 + 2 = 6 nadstropij.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#stolpnica-potenca
besedilo: »**Potenca potence so enake vožnje.** $(10^2)^3$ pomeni trikrat po 2 nadstropji gor, skupaj $2 \cdot 3 = 6$ nadstropij: $10^6$.« -/
theorem stolpnica_potenca : nad 2 ^ 3 = nad 2 * nad 2 * nad 2 ∧ nad 2 ^ 3 = nad (2 + 2 + 2) ∧ (2 * 3 : ℤ) = 2 + 2 + 2 ∧
    (2 * 3 : ℤ) = 6 ∧ ((10 : ℝ) ^ 2) ^ 3 = 10 ^ 6 := by norm_num [nad]

/-- Analogija (stolpnica): 10⁰ = 1, 10³ = 1000, 10⁻² = 0,01; 10³·10² = 10⁵; 10⁵ : 10⁷ = 10⁻²; (10²)³ = 10⁶;
tudi v kleti je 10ⁿ pozitivno in manj kot 1 (n < 0).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#stolpnica
besedilo: »Tudi v kleti so zapisana pozitivna števila, le manjša od $1$.« -/
theorem stolpnica : (10 : ℝ) ^ (0 : ℤ) = 1 ∧ (10 : ℝ) ^ (3 : ℤ) = 1000 ∧ (10 : ℝ) ^ (-2 : ℤ) = 0.01 ∧
    (10 : ℝ) ^ (3 : ℤ) * 10 ^ (2 : ℤ) = 10 ^ (5 : ℤ) ∧ (10 : ℝ) ^ (5 : ℤ) / 10 ^ (7 : ℤ) = 10 ^ (-2 : ℤ) ∧
    ((10 : ℝ) ^ (2 : ℤ)) ^ (3 : ℤ) = 10 ^ (6 : ℤ) ∧ (∀ n : ℤ, n < 0 → 0 < (10 : ℝ) ^ n ∧ (10 : ℝ) ^ n < 1) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun n hn => ?_⟩
  refine ⟨zpow_pos (by norm_num) n, ?_⟩
  have := zpow_lt_zpow_right₀ (show (1 : ℝ) < 10 by norm_num) hn
  simpa using this

/-- Predpostavka `stolpnica` se da izpolniti (n = −2). -/
example := stolpnica.2.2.2.2.2.2 (-2) (by norm_num)

/-- Korak za korakom 1: 4 = 2², izraz ((2⁻¹)³ · 4²)/2⁻⁵ postane ((2⁻¹)³ · (2²)²)/2⁻⁵.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-1
besedilo: »| 1 | Izberem skupno osnovo $2$ in zapišem $4 = 2^2$ | $\dfrac{(2^{-1})^3 \cdot (2^2)^2}{2^{-5}}$ |« -/
theorem korak_1 : (4 : ℝ) = 2 ^ 2 ∧ ((2 : ℝ) ^ (-1 : ℤ)) ^ 3 * 4 ^ 2 / 2 ^ (-5 : ℤ) =
    ((2 : ℝ) ^ (-1 : ℤ)) ^ 3 * (2 ^ 2) ^ 2 / 2 ^ (-5 : ℤ) := by norm_num

/-- Korak za korakom 2: eksponente zmnožimo, −1 · 3 = −3 in 2 · 2 = 4; izraz je (2⁻³ · 2⁴)/2⁻⁵.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-2
besedilo: »| 2 | Potenca potence: eksponente zmnožim | $\dfrac{2^{-3} \cdot 2^{4}}{2^{-5}}$ |« -/
theorem korak_2 : (-1 * 3 : ℤ) = -3 ∧ (2 * 2 : ℤ) = 4 ∧ ((2 : ℝ) ^ (-1 : ℤ)) ^ 3 * (2 ^ 2) ^ 2 / 2 ^ (-5 : ℤ) =
    (2 : ℝ) ^ (-3 : ℤ) * 2 ^ (4 : ℤ) / 2 ^ (-5 : ℤ) := by norm_num

/-- Korak za korakom 3: −3 + 4 = 1, izraz je 2¹/2⁻⁵.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-3
besedilo: »| 3 | Števec: eksponente seštejem, $-3 + 4 = 1$ | $\dfrac{2^{1}}{2^{-5}}$ |« -/
theorem korak_3 : (-3 + 4 : ℤ) = 1 ∧ (2 : ℝ) ^ (-3 : ℤ) * 2 ^ (4 : ℤ) / 2 ^ (-5 : ℤ) =
    (2 : ℝ) ^ (1 : ℤ) / 2 ^ (-5 : ℤ) := by norm_num

/-- Korak za korakom 4: 1 − (−5) = 6, izraz je 2⁶.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-4
besedilo: »| 4 | Deljenje: eksponente odštejem, $1 - (-5) = 6$ | $2^{6}$ |« -/
theorem korak_4 : (1 - (-5) : ℤ) = 6 ∧ (2 : ℝ) ^ (1 : ℤ) / 2 ^ (-5 : ℤ) = 2 ^ (6 : ℤ) := by norm_num

/-- Korak za korakom, past: odštevanje števila −n je prištevanje n; 1 − (−5) = 6 in ne −4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-past
besedilo: »odštevanje negativnega eksponenta je prištevanje. Zato je $1 - (-5) = 6$ in ne $-4$« -/
theorem korak_past : (∀ m n : ℤ, m - -n = m + n) ∧ (1 - (-5) : ℤ) = 6 ∧ (1 - (-5) : ℤ) ≠ -4 :=
  ⟨fun m n => sub_neg_eq_add m n, by norm_num, by norm_num⟩

/-- Korak za korakom: (2⁻¹)³·4²/2⁻⁵ = (2⁻¹)³·(2²)²/2⁻⁵ = 2⁻³·2⁴/2⁻⁵ = 2¹/2⁻⁵ = 2⁶ = 64; −3 + 4 = 1,
1 − (−5) = 6 ≠ −4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak
besedilo: »| 5 | Izračunam potenco | $2^6 = 64$ |« -/
theorem korak : ((2 : ℝ) ^ (-1 : ℤ)) ^ (3 : ℤ) * 4 ^ (2 : ℤ) / 2 ^ (-5 : ℤ) = 64 ∧ (-3 + 4 : ℤ) = 1 ∧
    (1 - (-5) : ℤ) = 6 ∧ (6 : ℤ) ≠ -4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  have h2 : (2 : ℝ) ≠ 0 := two_ne_zero
  calc ((2 : ℝ) ^ (-1 : ℤ)) ^ (3 : ℤ) * 4 ^ (2 : ℤ) / 2 ^ (-5 : ℤ)
      = ((2 : ℝ) ^ (-1 : ℤ)) ^ (3 : ℤ) * ((2 : ℝ) ^ (2 : ℤ)) ^ (2 : ℤ) / 2 ^ (-5 : ℤ) := by norm_num
    _ = (2 : ℝ) ^ (-3 : ℤ) * 2 ^ (4 : ℤ) / 2 ^ (-5 : ℤ) := by rw [← zpow_mul, ← zpow_mul]; norm_num
    _ = (2 : ℝ) ^ (1 : ℤ) / 2 ^ (-5 : ℤ) := by rw [← zpow_add₀ h2]; norm_num
    _ = (2 : ℝ) ^ (6 : ℤ) := by rw [← zpow_sub₀ h2]; norm_num
    _ = 64 := by norm_num

/-- Korak za korakom, preizkus: (1/2)³ = 1/8, 4² = 16, 16/8 = 2, 2⁻⁵ = 1/32, 2 : 1/32 = 2·32 = 64.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#korak-preizkus
besedilo: »Količnik je $2 : \dfrac{1}{32} = 2 \cdot 32 = 64$.« -/
theorem korak_preizkus : ((1 : ℝ) / 2) ^ 3 = 1 / 8 ∧ (4 : ℝ) ^ 2 = 16 ∧ (16 / 8 : ℝ) = 2 ∧
    (2 : ℝ) ^ (-5 : ℤ) = 1 / 32 ∧ (2 / (1 / 32) : ℝ) = 2 * 32 ∧ (2 * 32 : ℝ) = 64 := by norm_num

/-- Bolj natančno: pri a > 1 večji celi eksponent da večjo potenco, pri 0 < a < 1 manjšo; 2⁻³ = 1/8 < 4 = 2²;
(1/2)⁻³ = 8 > 1/4 = (1/2)².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#rast
besedilo: »Pri osnovi $a > 1$ večji eksponent pomeni večjo potenco« -/
theorem rast (a : ℝ) (m n : ℤ) (hmn : m < n) : (1 < a → a ^ m < a ^ n) ∧ (0 < a → a < 1 → a ^ n < a ^ m) :=
  ⟨fun h => zpow_lt_zpow_right₀ h hmn, fun h0 h1 => zpow_lt_zpow_right_of_lt_one₀ h0 h1 hmn⟩

/-- Predpostavke `rast` se dajo izpolniti (a = 2 in a = 1/2, m = −3, n = 2). -/
example : (2 : ℝ) ^ (-3 : ℤ) < 2 ^ (2 : ℤ) ∧ ((1 : ℝ) / 2) ^ (2 : ℤ) < (1 / 2) ^ (-3 : ℤ) :=
  ⟨(rast 2 (-3) 2 (by norm_num)).1 (by norm_num), (rast (1 / 2) (-3) 2 (by norm_num)).2 (by norm_num) (by norm_num)⟩

/-- Bolj natančno: 2⁻³ = 1/8 < 4 = 2²; (1/2)⁻³ = 8, (1/2)² = 1/4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#rast-primeri
besedilo: »$\left(\dfrac{1}{2}\right)^{-3} = 8$ je večje od $\left(\dfrac{1}{2}\right)^2 = \dfrac{1}{4}$« -/
theorem rast_primeri : (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ (1 / 8 : ℝ) < 4 ∧ (2 : ℝ) ^ 2 = 4 ∧ ((1 : ℝ) / 2) ^ (-3 : ℤ) = 8 ∧
    ((1 : ℝ) / 2) ^ 2 = 1 / 4 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 1: 10⁴ = 10·10·10·10 = 10000, ne 10·4 = 40.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri1
besedilo: »Eksponent šteje enake faktorje: $10^4 = 10 \cdot 10 \cdot 10 \cdot 10$« -/
theorem preveri1 : (10 : ℝ) ^ 4 = 10 * 10 * 10 * 10 ∧ (10 * 10 * 10 * 10 : ℝ) = 10000 ∧ (10 : ℝ) ^ 4 ≠ 10 * 4 := by
  norm_num

/-- Preveri se 1, napačna pot: vseh kombinacij štirih kolesc s po 10 števkami je 10⁴ = 10 000, to ni eksponent 4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri1-kombinacije
besedilo: »Število vseh kombinacij je vrednost potence, $10^4 = 10\,000$, ne eksponent.« -/
theorem preveri1_kombinacije : Fintype.card (Fin 4 → Fin 10) = 10 ^ 4 ∧ 10 ^ 4 = 10000 ∧ 10000 ≠ 4 := by
  simp

/-- Preveri se 1, napačna pot: 10⁴ ni 10 · 4 = 40; 10⁴ je zmnožek štirih faktorjev 10.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri1-stirideset
besedilo: »$10^4$ ni $10 \cdot 4 = 40$. Eksponent pove število enakih faktorjev.« -/
theorem preveri1_stirideset : (10 : ℝ) ^ 4 ≠ 10 * 4 ∧ (10 * 4 : ℝ) = 40 ∧
    (10 : ℝ) ^ 4 = (List.replicate 4 10).prod := ⟨by norm_num, by norm_num, potenca_obrazec 10 4⟩

/-- Preveri se 2, napačna pot: 2⁻³ = 1/8 > 0, zato 2⁻³ ni manjše od (−2)³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri2-negativno
besedilo: »Negativni eksponent ne da negativnega števila: $2^{-3} = \dfrac{1}{8} > 0$.« -/
theorem preveri2_negativno : (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ (1 / 8 : ℝ) > 0 ∧ ¬ (2 : ℝ) ^ (-3 : ℤ) < (-2) ^ 3 := by
  norm_num

/-- Preveri se 2, napačna pot: −2² = −4, ne 4, zato 2⁰ ni manjše od −2².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri2-oklepaj
besedilo: »Brez oklepaja potenciramo samo $2$, zato je $-2^2 = -4$, ne $4$.« -/
theorem preveri2_oklepaj : -(2 : ℝ) ^ 2 = -4 ∧ -(2 : ℝ) ^ 2 ≠ 4 ∧ ¬ (2 : ℝ) ^ (0 : ℤ) < -2 ^ 2 := by norm_num

/-- Preveri se 2, napačna pot: 2⁰ = 1 > 1/8 = 2⁻³ (in ne 0), zato 2⁰ ni manjše od 2⁻³.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri2-nicta
besedilo: »Ničta potenca ni $0$: $2^0 = 1$, kar je več od $\dfrac{1}{8}$.« -/
theorem preveri2_nicta : (2 : ℝ) ^ (0 : ℤ) ≠ 0 ∧ (2 : ℝ) ^ (0 : ℤ) = 1 ∧ (1 : ℝ) > 1 / 8 ∧
    ¬ (2 : ℝ) ^ (0 : ℤ) < 2 ^ (-3 : ℤ) := by norm_num

/-- Preveri se 2: (−2)³ = −8 < −2² = −4 < 2⁻³ = 1/8 < 2⁰ = 1.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri2
besedilo: »$(-2)^3 = -8$, $-2^2 = -4$, $2^{-3} = \dfrac{1}{8}$ in $2^0 = 1$.« -/
theorem preveri2 : (-2 : ℝ) ^ 3 = -8 ∧ -(2 : ℝ) ^ 2 = -4 ∧ (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ (2 : ℝ) ^ (0 : ℤ) = 1 ∧
    (-2 : ℝ) ^ 3 < -2 ^ 2 ∧ -(2 : ℝ) ^ 2 < 2 ^ (-3 : ℤ) ∧ (2 : ℝ) ^ (-3 : ℤ) < 2 ^ (0 : ℤ) := by norm_num

/-- Preveri se 3: 2ⁿ⁺¹ = 2ⁿ·2 (število igralcev se podvoji), ni 2ⁿ + 1 (za n ≥ 1) ne 2ⁿ + 2 (za n ≥ 2);
(2ⁿ)² = 2²ⁿ in za n ≥ 2 (pogoj lekcije) je 2ⁿ⁺¹ ≠ 2²ⁿ, torej se ne kvadrira; 2⁷ = 2·2⁶ = 128 namesto 64.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri3
besedilo: »$2^{n+1} = 2^n \cdot 2$, torej je igralcev dvakrat več, na primer $128$ namesto $64$.« -/
theorem preveri3 (n : ℕ) : (2 : ℝ) ^ (n + 1) = 2 ^ n * 2 ∧ (1 ≤ n → (2 : ℝ) ^ (n + 1) ≠ 2 ^ n + 1) ∧
    (2 ≤ n → (2 : ℝ) ^ (n + 1) ≠ 2 ^ n + 2) ∧ (2 ≤ n → (2 : ℝ) ^ (n + 1) ≠ 2 ^ (2 * n)) ∧
    ((2 : ℝ) ^ n) ^ 2 = 2 ^ (2 * n) ∧ (2 : ℝ) ^ 6 = 64 ∧
    (2 : ℝ) ^ 7 = 128 := by
  refine ⟨pow_succ 2 n, fun h => ?_, fun h => ?_, fun h e => ?_, by rw [← pow_mul, mul_comm], by norm_num,
    by norm_num⟩
  · have : (2 : ℝ) ^ 1 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ]; intro e; linarith
  · have : (2 : ℝ) ^ 2 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ]; intro e; nlinarith
  · have := (pow_right_inj₀ (by norm_num : (0 : ℝ) < 2) (by norm_num)).mp e; omega

/-- Predpostavki `preveri3` se dajo izpolniti (n = 6). -/
example : (2 : ℝ) ^ (6 + 1) ≠ 2 ^ 6 + 1 ∧ (2 : ℝ) ^ (6 + 1) ≠ 2 ^ 6 + 2 ∧ (2 : ℝ) ^ (6 + 1) ≠ 2 ^ (2 * 6) :=
  ⟨(preveri3 6).2.1 (by norm_num), (preveri3 6).2.2.1 (by norm_num), (preveri3 6).2.2.2.1 (by norm_num)⟩

/-- Preveri se 3, napačna pot: 2ⁿ⁺¹ ni 2ⁿ + 1 (n ≥ 2, pogoj naloge).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri3-ena
besedilo: »Za $1$ se poveča eksponent, ne vrednost: $2^{n+1}$ ni $2^n + 1$.« -/
theorem preveri3_ena (n : ℕ) (hn : 2 ≤ n) : (2 : ℝ) ^ (n + 1) ≠ 2 ^ n + 1 := (preveri3 n).2.1 (by omega)

/-- Predpostavka `preveri3_ena` se da izpolniti (n = 6). -/
example := preveri3_ena 6 (by norm_num)

/-- Preveri se 3, napačna pot: 2ⁿ⁺¹ = 2ⁿ · 2 in ne 2ⁿ + 2 (n ≥ 2, pogoj naloge).
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri3-dva
besedilo: »$2^{n+1} = 2^n \cdot 2$: dodani faktor $2$ množi, ne prišteva.« -/
theorem preveri3_dva (n : ℕ) (hn : 2 ≤ n) : (2 : ℝ) ^ (n + 1) = 2 ^ n * 2 ∧ (2 : ℝ) ^ (n + 1) ≠ 2 ^ n + 2 :=
  ⟨(preveri3 n).1, (preveri3 n).2.2.1 hn⟩

/-- Predpostavka `preveri3_dva` se da izpolniti (n = 6). -/
example := preveri3_dva 6 (by norm_num)

/-- Preveri se 3, napačna pot: kvadrat je (2ⁿ)² = 2²ⁿ; pri n ≥ 2 (pogoj naloge) je 2n ≠ n + 1 in 2ⁿ⁺¹ ≠ 2²ⁿ.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri3-kvadrat
besedilo: »Kvadrat bi bil $(2^n)^2 = 2^{2n}$: eksponent bi se podvojil, ne povečal za $1$.« -/
theorem preveri3_kvadrat (n : ℕ) (hn : 2 ≤ n) : ((2 : ℝ) ^ n) ^ 2 = 2 ^ (2 * n) ∧ 2 * n ≠ n + 1 ∧
    (2 : ℝ) ^ (n + 1) ≠ (2 ^ n) ^ 2 := by
  have h := preveri3 n
  exact ⟨h.2.2.2.2.1, by omega, by rw [h.2.2.2.2.1]; exact h.2.2.2.1 hn⟩

/-- Predpostavka `preveri3_kvadrat` se da izpolniti (n = 6). -/
example := preveri3_kvadrat 6 (by norm_num)

/-- Preveri se 4: (2/5)⁻² = (5/2)² = 25/4 = 6,25; ni 0,16, −0,16 ne 2,5.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri4
besedilo: »$\left(\dfrac{2}{5}\right)^{-2} = \left(\dfrac{5}{2}\right)^2 = \dfrac{25}{4} = 6{,}25$.« -/
theorem preveri4 : ((2 : ℝ) / 5) ^ (-2 : ℤ) = (5 / 2) ^ 2 ∧ ((5 : ℝ) / 2) ^ 2 = 25 / 4 ∧ (25 / 4 : ℝ) = 6.25 ∧
    ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ 0.16 ∧ ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ -0.16 ∧ ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ 2.5 := by
  norm_num

/-- Preveri se 4, napačna pot: brez obračanja dobiš (2/5)² = 4/25 = 0,16; (2/5)⁻² je obratna vrednost tega in ni 0,16.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri4-obrni
besedilo: »Pozabiš obrniti ulomek: $\dfrac{4}{25} = 0{,}16$. Negativni eksponent pomeni obratno vrednost.« -/
theorem preveri4_obrni : ((2 : ℝ) / 5) ^ 2 = 4 / 25 ∧ (4 / 25 : ℝ) = 0.16 ∧
    ((2 : ℝ) / 5) ^ (-2 : ℤ) = 1 / (2 / 5) ^ 2 ∧ ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ 0.16 := by norm_num

/-- Preveri se 4, napačna pot: rezultat (2/5)⁻² ni negativen, ulomek se obrne: (2/5)⁻² = (5/2)².
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri4-minus
besedilo: »Negativni eksponent ne naredi rezultata negativnega, ulomek pa je treba obrniti.« -/
theorem preveri4_minus : 0 < ((2 : ℝ) / 5) ^ (-2 : ℤ) ∧ ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ -0.16 ∧
    ((2 : ℝ) / 5) ^ (-2 : ℤ) = (5 / 2) ^ 2 := by norm_num

/-- Preveri se 4, napačna pot: obrnjeni ulomek je 5/2 = 2,5, a brez kvadrata; (2/5)⁻² = (5/2)² ≠ 5/2.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri4-kvadrat
besedilo: »Ulomek si obrnil, $\dfrac{5}{2} = 2{,}5$, a pozabil kvadrirati.« -/
theorem preveri4_kvadrat : (5 / 2 : ℝ) = 2.5 ∧ ((2 : ℝ) / 5) ^ (-2 : ℤ) = (5 / 2) ^ 2 ∧
    ((2 : ℝ) / 5) ^ (-2 : ℤ) ≠ 5 / 2 := by norm_num

/-- Preveri se 5: 2³·2⁻⁵/2⁻⁴ = 2³⁺⁽⁻⁵⁾/2⁻⁴ = 2⁻²/2⁻⁴ = 2⁻²⁻⁽⁻⁴⁾ = 2² = 4; ni 2⁻⁶ = 1/64 ne −4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri5
besedilo: »Števec: $2^{3 + (-5)} = 2^{-2}$. Deljenje: $2^{-2 - (-4)} = 2^2 = 4$.« -/
theorem preveri5 : (2 : ℝ) ^ (3 : ℤ) * 2 ^ (-5 : ℤ) / 2 ^ (-4 : ℤ) = 4 ∧ (2 : ℝ) ^ (-6 : ℤ) = 1 / 64 ∧
    (4 : ℝ) ≠ 1 / 64 ∧ (4 : ℝ) ≠ -4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  have h2 : (2 : ℝ) ≠ 0 := two_ne_zero
  calc (2 : ℝ) ^ (3 : ℤ) * 2 ^ (-5 : ℤ) / 2 ^ (-4 : ℤ) = 2 ^ ((3 : ℤ) + -5) / 2 ^ (-4 : ℤ) := by
        rw [zpow_add₀ h2]
    _ = 2 ^ (-2 : ℤ) / 2 ^ (-4 : ℤ) := by norm_num
    _ = 2 ^ ((-2 : ℤ) - -4) := by rw [zpow_sub₀ h2]
    _ = 4 := by norm_num

/-- Preveri se 5, napačna pot: 2⁻⁶ = 1/64 ≈ 0,016 (napaka največ pol tisočinke); pravilno je −2 − (−4) = 2, ne −6, in
2⁻⁶ ni vrednost izraza.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri5-sestevanje
besedilo: »To je $2^{-6} = \dfrac{1}{64} \approx 0{,}016$. Pri deljenju odšteješ $-4$, kar je prištevanje: $-2 - (-4) = 2$, ne $-6$.« -/
theorem preveri5_sestevanje : (2 : ℝ) ^ (-6 : ℤ) = 1 / 64 ∧ |(1 / 64 : ℝ) - 0.016| ≤ 0.0005 ∧
    (-2 - (-4) : ℤ) = 2 ∧ (-2 - (-4) : ℤ) ≠ -6 ∧
    (2 : ℝ) ^ (3 : ℤ) * 2 ^ (-5 : ℤ) / 2 ^ (-4 : ℤ) ≠ 2 ^ (-6 : ℤ) := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

/-- Preveri se 5, napačna pot: potenca pozitivne osnove je pri vsakem celem eksponentu pozitivna, zato izraz ni −4.
trditev: MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti#preveri5-pozitivno
besedilo: »Negativni eksponenti ne dajo negativnega rezultata: potenca pozitivne osnove je vedno pozitivna.« -/
theorem preveri5_pozitivno (a : ℝ) (ha : 0 < a) (n : ℤ) : 0 < a ^ n ∧
    (2 : ℝ) ^ (3 : ℤ) * 2 ^ (-5 : ℤ) / 2 ^ (-4 : ℤ) ≠ -4 := ⟨zpow_pos ha n, by norm_num⟩

/-- Predpostavka `preveri5_pozitivno` se da izpolniti (a = 2, n = −3). -/
example := preveri5_pozitivno 2 (by norm_num) (-3)

/-! ## RACUN -/

/-- Blok RACUN: vrstice z x, y so v `naloga1` (pogoj x, y ≠ 0; (xy⁻¹)³ = x³/y³ je `racun_xy`), vrednosti tu.
pomozno – vrednosti skritega bloka RACUN (ni vidno besedilo) -/
theorem racun : ((8 : ℝ) ^ 2 * 1) / (1 / 2) ^ 3 = 512 ∧ (5.2 : ℝ) * 4.8 = 24.96 ∧
    (5.2 : ℝ) * 10 ^ 6 * 4.8 * 10 ^ 6 = 2.496 * 10 ^ 13 ∧
    (2.496 : ℝ) * 10 ^ 13 * 7.6 * 10 ^ (-6 : ℤ) = 1.89696 * 10 ^ 8 ∧
    (1.89696 : ℝ) * 10 ^ 5 / (4.0 * 10 ^ 4) = 4.7424 := by norm_num

/-- Blok RACUN: (x·y⁻¹)³ = x³/y³ za x, y ≠ 0.
pomozno – vrstica skritega bloka RACUN (ni vidno besedilo) -/
theorem racun_xy (x y : ℝ) (_hx : x ≠ 0) (_hy : y ≠ 0) : (x * y ^ (-1 : ℤ)) ^ (3 : ℤ) = x ^ 3 / y ^ 3 := by
  rw [zpow_neg, zpow_one, zpow_ofNat, mul_pow, inv_pow, div_eq_mul_inv]

/-- Predpostavki `racun_xy` se dajo izpolniti (x = 1, y = 2). -/
example : ((1 : ℝ) * 2 ^ (-1 : ℤ)) ^ (3 : ℤ) = 1 ^ 3 / 2 ^ 3 := racun_xy 1 2 one_ne_zero two_ne_zero

end Evklid.Lekcije.MAT_SS_1.PotenceZNaravnimiInCelimiEksponenti
