/-
vir: content/lessons/MAT-OS-8/razstavljanje.md
sha256: 8254f5a299491f99b81aceba7818c73cbb9aaa94ddb8f7a5659984939db58c62
Model: izrazi so realni (x, y, a, b, c, d ∈ ℝ); NSD koeficientov je `Nat.gcd` v ℕ. Razstavitev je dokazana kot
enakost izrazov za vse x (in y); »druga stranica« (primer 3, Preveri se 5) je dokazana tudi kot edina rešitev
(pri x ≠ 0, ker stranica 4x oz. 3x ni 0). Kvadratki karo papirja so pari (vrstica, stolpec), njihovo število je moč
množice. »Potenco xᵏ lahko izpostavimo iz vseh členov« pomeni, da Xᵏ deli vse člene kot polinome (`Polynomial ℝ`).
Ploščina na sliki je Lebesgueova mera pravokotnika v ℝ².
Ni v Leanu: karo papir, škarje, risba in simulacija z algebrskimi ploščicami (dokazane so ustrezne enakosti, npr.
x² + 3x = x(x + 3), 4x(2x + 3) = 8x² + 12x); pojma »vsota / produkt« in »izraz je razstavljen« (oblika zapisa,
hitra preizkušnja 1); postopek v štirih korakih in nasvet »vedno preveri z množenjem« (navodila); »običajno
izpostavimo negativen faktor« (dogovor); trditev, da se 3x² + 5y z izpostavljanjem ne da razstaviti (»razstaviti«
ni formaliziran pojem; dokazano je le, da je NSD koeficientov 3 in 5 enak 1); »ne smemo izpustiti enice«, »skupna višina je skupni faktor« (razlaga).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.Razstavljanje

open MeasureTheory

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: pravokotnik 3 × 5 ima 3 · 5 = 15 kvadratkov, pravokotnik 3 × 7 pa 3 · 7 = 21, skupaj 36.
trditev: MAT-OS-8/razstavljanje#karo-dva
besedilo: »Prvi ima $3 \cdot 5 = 15$ kvadratkov, drugi $3 \cdot 7 = 21$, skupaj $36$.« -/
theorem karo_dva :
    (Finset.range 3 ×ˢ Finset.range 5).card = 3 * 5 ∧ 3 * 5 = 15 ∧
      (Finset.range 3 ×ˢ Finset.range 7).card = 3 * 7 ∧ 3 * 7 = 21 ∧
      (Finset.range 3 ×ˢ Finset.range 5).card + (Finset.range 3 ×ˢ Finset.range 7).card = 36 := by decide

/-- Zakaj se tega učimo: pravokotnika 3 × 5 (stolpci 0–4) in 3 × 7 (stolpci 5–11), položena tesno skupaj, se ne prekrivata
in sestavita en pravokotnik 3 × 12; 5 + 7 = 12 in kvadratkov je 3 · 12 = 36.
trditev: MAT-OS-8/razstavljanje#karo-en
besedilo: »Dobiš **en** pravokotnik, visok $3$ in širok $5 + 7 = 12$. Kvadratkov je spet $3 \cdot 12 = 36$.« -/
theorem karo_en :
    (Finset.range 3 ×ˢ Finset.range 5) ∪ (Finset.range 3 ×ˢ Finset.Ico 5 12) = Finset.range 3 ×ˢ Finset.range 12 ∧
      Disjoint (Finset.range 3 ×ˢ Finset.range 5) (Finset.range 3 ×ˢ Finset.Ico 5 12) ∧
      (Finset.Ico 5 12).card = 7 ∧ 5 + 7 = 12 ∧
      (Finset.range 3 ×ˢ Finset.range 12).card = 3 * 12 ∧ 3 * 12 = 36 := by decide

/-- Zakaj se tega učimo: 3 · 5 = 15, 3 · 7 = 21, skupaj 36; 5 + 7 = 12 in 3 · 12 = 36; torej
3 · 5 + 3 · 7 = 3 · (5 + 7).
trditev: MAT-OS-8/razstavljanje#karo-papir
besedilo: »$$3 \cdot 5 + 3 \cdot 7 = 3 \cdot (5 + 7)$$« -/
theorem karo_papir :
    3 * 5 = 15 ∧ 3 * 7 = 21 ∧ 15 + 21 = 36 ∧ 5 + 7 = 12 ∧ 3 * 12 = 36 ∧ 3 * 5 + 3 * 7 = 3 * (5 + 7) := by
  norm_num

/-- Zakaj se tega učimo: 3(2x + 5) = 6x + 15 (in obratno).
trditev: MAT-OS-8/razstavljanje#uvod
besedilo: »$3(2x + 5) = 6x + 15$« -/
theorem uvod (x : ℝ) : 3 * (2 * x + 5) = 6 * x + 15 := by ring

/-- Zakaj se tega učimo (na pamet): 37 · 15 + 37 · 85 = 37 · 100 = 3700.
trditev: MAT-OS-8/razstavljanje#na-pamet
besedilo: »$37 \cdot 15 + 37 \cdot 85 = 37 \cdot 100 = 3700$« -/
theorem na_pamet : 37 * 15 + 37 * 85 = 37 * 100 ∧ 37 * 100 = 3700 := by norm_num

/-! ## Razlaga -/

/-- Razlaga 2, Povzetek in Bolj natančno (izpostavljanje skupnega faktorja): ab + ac = a(b + c) za vse a, b, c.
trditev: MAT-OS-8/razstavljanje#izpostavljanje
besedilo: »Izpostavljanje skupnega faktorja je obrnjen zakon o razčlenjevanju: $ab + ac = a(b + c)$.« -/
theorem izpostavljanje (a b c : ℝ) : a * b + a * c = a * (b + c) := by ring

/-- Razlaga 2, obrazec: skupni faktor a zapišemo pred oklepaj: ab + ac = a(b + c) za vsa števila a, b, c.
trditev: MAT-OS-8/razstavljanje#izpostavljanje-obrazec
besedilo: »$$ab + ac = a(b + c)$$« -/
theorem izpostavljanje_obrazec (a b c : ℝ) : a * b + a * c = a * (b + c) := (mul_add a b c).symm

/-- Primer 2 (formula): ab + ac + ad = a(b + c + d).
trditev: MAT-OS-8/razstavljanje#izpostavljanje3
besedilo: »$ab + ac + ad = a(b + c + d)$« -/
theorem izpostavljanje3 (a b c d : ℝ) : a * b + a * c + a * d = a * (b + c + d) := by ring

/-- Primer 4 (formula) in Povzetek: −ab − ac = −a(b + c); pri negativnem faktorju se predznaki v oklepaju obrnejo.
trditev: MAT-OS-8/razstavljanje#negativni-faktor
besedilo: »$-ab - ac = -a(b + c)$« -/
theorem negativni_faktor (a b c : ℝ) : -(a * b) - a * c = -a * (b + c) := by ring

/-- Razlaga 2, hitra preizkušnja: 5 · 4 + 5 · 6 = 5 · (4 + 6) in 4 + 6 = 10.
trditev: MAT-OS-8/razstavljanje#preizkusnja2
besedilo: »$5 \cdot 4 + 5 \cdot 6 = 5 \cdot (\ldots)$. (V oklepaj gre $4 + 6 = 10$.)« -/
theorem preizkusnja2 : 5 * 4 + 5 * 6 = 5 * (4 + 6) ∧ 4 + 6 = 10 := by norm_num

/-- Razlaga 3: D(12, 18) = 6; 6 deli 12 in 18, vsak skupni delitelj pa je ≤ 6. Hitra preizkušnja: D(8, 12) = 4.
trditev: MAT-OS-8/razstavljanje#nsd
besedilo: »Za $12$ in $18$ je to $D(12, 18) = 6$, saj $6$ deli oba, večje število pa ne.« -/
theorem nsd :
    Nat.gcd 12 18 = 6 ∧ 6 ∣ 12 ∧ 6 ∣ 18 ∧ (∀ d : ℕ, d ∣ 12 → d ∣ 18 → d ≤ 6) ∧ Nat.gcd 8 12 = 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num⟩
  intro d h1 h2
  exact Nat.le_of_dvd (by norm_num) (Nat.dvd_gcd h1 h2)
/-- Predpostavke trditve `nsd` se dajo izpolniti. -/
example := nsd.2.2.2.1 3 (by norm_num) (by norm_num)

/-- Razlaga 4, tabela, koeficienta: 6 je največje med števili, ki delijo 12 in 18.
trditev: MAT-OS-8/razstavljanje#tabela-koeficient
besedilo: »| koeficient | $12$ | $18$ | $\text{NSD} = 6$ |« -/
theorem tabela_koeficient : IsGreatest {d : ℕ | d ∣ 12 ∧ d ∣ 18} 6 ∧ Nat.gcd 12 18 = 6 :=
  ⟨⟨⟨by norm_num, by norm_num⟩, fun d h => nsd.2.2.2.1 d h.1 h.2⟩, by norm_num⟩

/-- Potenca Xᵏ deli člen c · Xⁿ s koeficientom c ≠ 0 natanko tedaj, ko je k ≤ n.
pomozno -/
theorem potenca_deli (c : ℝ) (hc : c ≠ 0) (k n : ℕ) :
    (Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C c * Polynomial.X ^ n ↔ k ≤ n := by
  rw [IsUnit.dvd_mul_left (Polynomial.isUnit_C.2 hc.isUnit),
    pow_dvd_pow_iff Polynomial.X_ne_zero Polynomial.not_isUnit_X]

/-- Razlaga 4, tabela, eksponenta: xᵏ je faktor obeh členov 12x³ in 18x² natanko pri k ≤ 2; najmanjši eksponent je 2.
trditev: MAT-OS-8/razstavljanje#tabela-eksponent
besedilo: »| eksponent pri $x$ | $3$ | $2$ | najmanjši: $x^2$ |« -/
theorem tabela_eksponent : (∀ k : ℕ,
    ((Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C 12 * Polynomial.X ^ 3 ∧
      (Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C 18 * Polynomial.X ^ 2) ↔ k ≤ 2) ∧ min 3 2 = 2 := by
  refine ⟨fun k => ?_, by norm_num⟩
  rw [potenca_deli 12 (by norm_num), potenca_deli 18 (by norm_num)]; omega

/-- Razlaga 4 in Bolj natančno (najmanjši eksponent): x³ = x² · x in x², zato 12x³ + 18x² = 6x²(2x + 3).
trditev: MAT-OS-8/razstavljanje#tabela-x
besedilo: »Skupni faktor je $6x^2$.« -/
theorem tabela_x (x : ℝ) : x ^ 3 = x ^ 2 * x ∧ 12 * x ^ 3 + 18 * x ^ 2 = 6 * x ^ 2 * (2 * x + 3) :=
  ⟨by ring, by ring⟩

/-- Razlaga 4 in Povzetek (splošno): pri m ≤ n se iz xᵐa + xⁿb izpostavi xᵐ (najmanjši eksponent):
xᵐa + xⁿb = xᵐ(a + xⁿ⁻ᵐb).
trditev: MAT-OS-8/razstavljanje#najmanjsi-eksponent
besedilo: »Izpostavimo samo spremenljivko, ki je v **vseh** členih, in sicer z **najmanjšim** eksponentom.« -/
theorem najmanjsi_eksponent (x a b : ℝ) (m n : ℕ) (h : m ≤ n) :
    x ^ m * a + x ^ n * b = x ^ m * (a + x ^ (n - m) * b) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.add_sub_cancel_left, pow_add]; ring

/-- Predpostavka `najmanjsi_eksponent` se da izpolniti (m = 2, n = 3). -/
example := najmanjsi_eksponent 2 12 18 2 3 (by norm_num)

/-- Razlaga 4, hitra preizkušnja: skupni faktor x² in 5x je x: x² + 5x = x(x + 5).
trditev: MAT-OS-8/razstavljanje#preizkusnja4
besedilo: »kaj je skupni faktor izrazov $x^2$ in $5x$? (To je $x$.)« -/
theorem preizkusnja4 (x : ℝ) : x ^ 2 + 5 * x = x * (x + 5) := by ring

/-- Razlaga 5, Premisli: 4x + 4 = 4(x + 1); 4(x + 0) = 4x pa ni 4x + 4 (drugi člen bi izginil).
trditev: MAT-OS-8/razstavljanje#premisli-enica
besedilo: »Na pike gre $1$, ker je $4 \cdot 1 = 4$. Če bi napisal $4(x + 0)$ ali samo $4x$, bi po množenju dobil $4x$ in drugi člen bi izginil.« -/
theorem premisli_enica (x : ℝ) : 4 * x + 4 = 4 * (x + 1) ∧ 4 * (x + 0) ≠ 4 * x + 4 := by
  refine ⟨by ring, ?_⟩
  intro h; linarith

/-- Razlaga 5 (simulacija, p = 3): x² + 3x = x(x + 3).
trditev: MAT-OS-8/razstavljanje#ploscice
besedilo: »$x^2 + 3x = x(x + 3)$« -/
theorem ploscice (x : ℝ) : x ^ 2 + 3 * x = x * (x + 3) := by ring

/-- Razlaga 6: −4x² − 10x = −2x(2x + 5); preverimo −2x · 2x = −4x² in −2x · 5 = −10x.
trditev: MAT-OS-8/razstavljanje#razlaga6
besedilo: »$$-4x^2 - 10x = -2x(2x + 5)$$ Preverimo: $-2x \cdot 2x = -4x^2$ in $-2x \cdot 5 = -10x$.« -/
theorem razlaga6 (x : ℝ) :
    -4 * x ^ 2 - 10 * x = -2 * x * (2 * x + 5) ∧ -2 * x * (2 * x) = -4 * x ^ 2 ∧ -2 * x * 5 = -10 * x :=
  ⟨by ring, by ring, by ring⟩

/-- Razlaga 6, obrazec: −4x² − 10x = −2x(2x + 5) za vsak x; v oklepaju sta oba predznaka obrnjena.
trditev: MAT-OS-8/razstavljanje#razlaga6-obrazec
besedilo: »$$-4x^2 - 10x = -2x(2x + 5)$$« -/
theorem razlaga6_obrazec (x : ℝ) : -4 * x ^ 2 - 10 * x = -2 * x * (2 * x + 5) := by ring

/-- Razlaga 6, preverjanje: −2x · 2x = −4x² in −2x · 5 = −10x, vsota je začetni izraz −4x² − 10x.
trditev: MAT-OS-8/razstavljanje#razlaga6-preverba
besedilo: »Preverimo: $-2x \cdot 2x = -4x^2$ in $-2x \cdot 5 = -10x$.« -/
theorem razlaga6_preverba (x : ℝ) : -2 * x * (2 * x) = -4 * x ^ 2 ∧ -2 * x * 5 = -10 * x ∧
    -2 * x * (2 * x) + -2 * x * 5 = -4 * x ^ 2 - 10 * x := ⟨by ring, by ring, by ring⟩

/-- Razlaga 6, Premisli: −6x + 9 = −3(2x − 3), ker je −3 · (−3) = 9.
trditev: MAT-OS-8/razstavljanje#razlaga6-premisli
besedilo: »$-6x + 9 = -3(2x - 3)$. Prvi člen je bil negativen in v oklepaju postane pozitiven; drugi je bil pozitiven in postane negativen, ker je $-3 \cdot (-3) = 9$.« -/
theorem razlaga6_premisli (x : ℝ) : -6 * x + 9 = -3 * (2 * x - 3) ∧ (-3 : ℝ) * (-3) = 9 :=
  ⟨by ring, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 3 je največje število, ki deli 6 in 9 (D(6, 9) = 3).
trditev: MAT-OS-8/razstavljanje#primer1-nsd
besedilo: »Največji skupni delitelj koeficientov: $D(6, 9) = 3$.« -/
theorem primer1_nsd : Nat.gcd 6 9 = 3 ∧ IsGreatest {d : ℕ | d ∣ 6 ∧ d ∣ 9} 3 :=
  ⟨by norm_num, ⟨by norm_num, by norm_num⟩, fun _ h => Nat.le_of_dvd (by norm_num) (Nat.dvd_gcd h.1 h.2)⟩

/-- Primer 1, korak 3: 3 · 2x = 6x in 3 · 3 = 9; 2x in 3 sta edina izraza, ki pomnožena s 3 data člena 6x in 9.
trditev: MAT-OS-8/razstavljanje#primer1-oklepaj
besedilo: »V oklepaj gre $2x$, ker je $3 \cdot 2x = 6x$, in $3$, ker je $3 \cdot 3 = 9$.« -/
theorem primer1_oklepaj (x : ℝ) : 3 * (2 * x) = 6 * x ∧ (3 : ℝ) * 3 = 9 ∧
    (∀ u : ℝ, 3 * u = 6 * x ↔ u = 2 * x) ∧ ∀ v : ℝ, 3 * v = 9 ↔ v = 3 :=
  ⟨by ring, by norm_num, fun u => ⟨fun h => by linarith, fun h => by linarith⟩,
    fun v => ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 1, korak 4: 3(2x + 3) = 3 · 2x + 3 · 3 = 6x + 9.
trditev: MAT-OS-8/razstavljanje#primer1-preverba
besedilo: »Preverimo: $3 \cdot 2x + 3 \cdot 3 = 6x + 9$.« -/
theorem primer1_preverba (x : ℝ) : 3 * (2 * x + 3) = 3 * (2 * x) + 3 * 3 ∧ 3 * (2 * x) + 3 * 3 = 6 * x + 9 :=
  ⟨by ring, by ring⟩

/-- Primer 1: D(6, 9) = 3; 3 · 2x = 6x, 3 · 3 = 9; 6x + 9 = 3 · 2x + 3 · 3 = 3(2x + 3).
trditev: MAT-OS-8/razstavljanje#primer1
besedilo: »Odgovor: $6x + 9 = 3(2x + 3)$.« -/
theorem primer1 (x : ℝ) :
    Nat.gcd 6 9 = 3 ∧ 3 * (2 * x) = 6 * x ∧ 6 * x + 9 = 3 * (2 * x + 3) := by
  refine ⟨by norm_num, by ring, ?_⟩
  calc 6 * x + 9 = 3 * (2 * x) + 3 * 3 := by ring
    _ = 3 * (2 * x + 3) := by ring

/-- Primer 2, korak 1: 6 je največje število, ki deli vse tri koeficiente 12, 18 in 6.
trditev: MAT-OS-8/razstavljanje#primer2-nsd
besedilo: »Koeficienti: $D(12, 18, 6) = 6$.« -/
theorem primer2_nsd : Nat.gcd (Nat.gcd 12 18) 6 = 6 ∧ IsGreatest {d : ℕ | d ∣ 12 ∧ d ∣ 18 ∧ d ∣ 6} 6 :=
  ⟨by norm_num, ⟨by norm_num, by norm_num, by norm_num⟩, fun _ h => Nat.le_of_dvd (by norm_num) h.2.2⟩

/-- Primer 2, korak 4, prvi člen: 6xy · 2x = 12x²y.
trditev: MAT-OS-8/razstavljanje#primer2-clen1
besedilo: »$6xy \cdot 2x = 12x^2y$, torej $2x$;« -/
theorem primer2_clen1 (x y : ℝ) : 6 * x * y * (2 * x) = 12 * x ^ 2 * y := by ring

/-- Primer 2, korak 4, drugi člen: 6xy · 3y = 18xy²; z minusom 6xy · (−3y) = −18xy².
trditev: MAT-OS-8/razstavljanje#primer2-clen2
besedilo: »$6xy \cdot 3y = 18xy^2$, torej $3y$, predznak minus ostane;« -/
theorem primer2_clen2 (x y : ℝ) : 6 * x * y * (3 * y) = 18 * x * y ^ 2 ∧
    6 * x * y * (-(3 * y)) = -(18 * x * y ^ 2) := ⟨by ring, by ring⟩

/-- Primer 2, korak 4, tretji člen: 6xy · 1 = 6xy; brez enice bi po množenju dobili 12x²y − 18xy², kar je za x, y ≠ 0
različno od začetnega izraza.
trditev: MAT-OS-8/razstavljanje#primer2-clen3
besedilo: »$6xy \cdot 1 = 6xy$, torej $1$. Enice ne smemo izpustiti.« -/
theorem primer2_clen3 (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) : 6 * x * y * 1 = 6 * x * y ∧
    6 * x * y * (2 * x - 3 * y) ≠ 12 * x ^ 2 * y - 18 * x * y ^ 2 + 6 * x * y := by
  refine ⟨mul_one _, fun h => mul_ne_zero (mul_ne_zero (by norm_num : (6 : ℝ) ≠ 0) hx) hy ?_⟩
  linear_combination -h
/-- Predpostavki trditve `primer2_clen3` se dasta izpolniti (x = 2, y = 1). -/
example := primer2_clen3 2 1 (by norm_num) (by norm_num)

/-- Primer 2, korak 5: množenje nazaj: 6xy(2x − 3y + 1) = 12x²y − 18xy² + 6xy.
trditev: MAT-OS-8/razstavljanje#primer2-preverba
besedilo: »Preverimo: $6xy(2x - 3y + 1) = 12x^2y - 18xy^2 + 6xy$.« -/
theorem primer2_preverba (x y : ℝ) :
    6 * x * y * (2 * x - 3 * y + 1) = 12 * x ^ 2 * y - 18 * x * y ^ 2 + 6 * x * y := by ring

/-- Primer 2: D(12, 18, 6) = 6; 6xy · 2x = 12x²y, 6xy · 3y = 18xy², 6xy · 1 = 6xy;
12x²y − 18xy² + 6xy = 6xy(2x − 3y + 1). V oklepaju imajo koeficienti 2, 3, 1 NSD 1.
trditev: MAT-OS-8/razstavljanje#primer2
besedilo: »Odgovor: $12x^2y - 18xy^2 + 6xy = 6xy(2x - 3y + 1)$.« -/
theorem primer2 (x y : ℝ) :
    Nat.gcd (Nat.gcd 12 18) 6 = 6 ∧ 6 * x * y * (2 * x) = 12 * x ^ 2 * y ∧ 6 * x * y * (3 * y) = 18 * x * y ^ 2 ∧
      6 * x * y * 1 = 6 * x * y ∧
      12 * x ^ 2 * y - 18 * x * y ^ 2 + 6 * x * y = 6 * x * y * (2 * x - 3 * y + 1) ∧
      Nat.gcd (Nat.gcd 2 3) 1 = 1 :=
  ⟨by norm_num, by ring, by ring, by ring, by ring, by norm_num⟩

/-- Primer 3, obrazec: ploščina S = 8x² + 12x je produkt stranic 4x in s; če je S = 4x · t, je druga stranica s natanko
izraz t v oklepaju (x > 0).
trditev: MAT-OS-8/razstavljanje#primer3-obrazec
besedilo: »$S = \text{stranica} \cdot \text{stranica}$; ker je $8x^2 + 12x = 4x(\ldots)$, je druga stranica izraz v oklepaju.« -/
theorem primer3_obrazec (x S s t : ℝ) (hx : 0 < x) (hS : S = 8 * x ^ 2 + 12 * x)
    (ht : 8 * x ^ 2 + 12 * x = 4 * x * t) : S = 4 * x * s ↔ s = t := by
  rw [hS, ht]
  constructor
  · intro h; exact (mul_left_cancel₀ (by positivity : (4 * x) ≠ 0) h).symm
  · rintro rfl; rfl
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti (x = 5, S = 260, t = 13). -/
example := primer3_obrazec 5 260 13 13 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2: D(8, 12) = 4, xᵏ pa je faktor obeh členov 8x² in 12x natanko pri k ≤ 1; 4x je res skupni faktor.
trditev: MAT-OS-8/razstavljanje#primer3-skupni-faktor
besedilo: »$4x$ je res skupni faktor: $D(8, 12) = 4$, najmanjši eksponent pri $x$ je $1$.« -/
theorem primer3_skupni_faktor : Nat.gcd 8 12 = 4 ∧ (∀ k : ℕ,
    ((Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C 8 * Polynomial.X ^ 2 ∧
      (Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C 12 * Polynomial.X ^ 1) ↔ k ≤ 1) ∧
    ∀ x : ℝ, 8 * x ^ 2 = 4 * x * (2 * x) ∧ 12 * x = 4 * x * 3 := by
  refine ⟨by norm_num, fun k => ?_, fun x => ⟨by ring, by ring⟩⟩
  rw [potenca_deli 8 (by norm_num), potenca_deli 12 (by norm_num)]; omega

/-- Primer 3 (terasa): D(8, 12) = 4; 4x · 2x = 8x², 4x · 3 = 12x, zato 8x² + 12x = 4x(2x + 3).
trditev: MAT-OS-8/razstavljanje#primer3
besedilo: »$4x \cdot 2x = 8x^2$ in $4x \cdot 3 = 12x$, zato je $S = 4x(2x + 3)$.« -/
theorem primer3 (x : ℝ) :
    Nat.gcd 8 12 = 4 ∧ 4 * x * (2 * x) = 8 * x ^ 2 ∧ 4 * x * 3 = 12 * x ∧ 8 * x ^ 2 + 12 * x = 4 * x * (2 * x + 3) :=
  ⟨by norm_num, by ring, by ring, by ring⟩

/-- Primer 3: druga stranica je natanko 2x + 3: če je 4x · s = 8x² + 12x in x ≠ 0, je s = 2x + 3.
trditev: MAT-OS-8/razstavljanje#primer3-stranica
besedilo: »Odgovor: druga stranica je dolga $(2x + 3)$ metrov« -/
theorem primer3_stranica (x s : ℝ) (hx : x ≠ 0) : 4 * x * s = 8 * x ^ 2 + 12 * x ↔ s = 2 * x + 3 := by
  constructor
  · intro h
    have h4 : 4 * x ≠ 0 := mul_ne_zero (by norm_num) hx
    apply mul_left_cancel₀ h4
    linarith
  · rintro rfl; ring

/-- Predpostavka `primer3_stranica` se da izpolniti (x = 5). -/
example := primer3_stranica 5 13 (by norm_num)

/-- Primer 3, preverjanje pri x = 5: 8 · 25 + 12 · 5 = 200 + 60 = 260, 4 · 5 · 13 = 260; terasa 20 m × 13 m.
trditev: MAT-OS-8/razstavljanje#primer3-x5
besedilo: »Preverimo s številom $x = 5$: $8 \cdot 25 + 12 \cdot 5 = 200 + 60 = 260$ in $4 \cdot 5 \cdot 13 = 260$.« -/
theorem primer3_x5 :
    (8 : ℝ) * 25 + 12 * 5 = 200 + 60 ∧ (200 : ℝ) + 60 = 260 ∧ (4 : ℝ) * 5 * 13 = 260 ∧
      (5 : ℝ) ^ 2 = 25 ∧ (4 : ℝ) * 5 = 20 ∧ (2 : ℝ) * 5 + 3 = 13 := by norm_num

/-- Primer 4, korak 1: D(6, 15) = 3, xᵏ pa je faktor obeh členov −6x² in −15x natanko pri k ≤ 1.
trditev: MAT-OS-8/razstavljanje#primer4-skupni-faktor
besedilo: »$D(6, 15) = 3$, spremenljivka $x$ je v obeh členih z najmanjšim eksponentom $1$.« -/
theorem primer4_skupni_faktor : Nat.gcd 6 15 = 3 ∧ ∀ k : ℕ,
    ((Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C (-6) * Polynomial.X ^ 2 ∧
      (Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.C (-15) * Polynomial.X ^ 1) ↔ k ≤ 1 := by
  refine ⟨by norm_num, fun k => ?_⟩
  rw [potenca_deli (-6) (by norm_num), potenca_deli (-15) (by norm_num)]; omega

/-- Primer 4, Premisli: D(6, 15) = 3; −6x² − 15x = −3x(2x + 5); −3x · 2x = −6x², −3x · 5 = −15x.
trditev: MAT-OS-8/razstavljanje#primer4
besedilo: »$-6x^2 - 15x = -3x(2x + 5)$. Preverimo: $-3x \cdot 2x = -6x^2$ in $-3x \cdot 5 = -15x$.« -/
theorem primer4 (x : ℝ) :
    Nat.gcd 6 15 = 3 ∧ -6 * x ^ 2 - 15 * x = -3 * x * (2 * x + 5) ∧ -3 * x * (2 * x) = -6 * x ^ 2 ∧
      -3 * x * 5 = -15 * x :=
  ⟨by norm_num, by ring, by ring, by ring⟩

/-! ## Pogoste napake -/

/-- Pogoste napake (pozabljena enica): 3x + 3 = 3(x + 1), napačni 3x pa ni nikoli enak 3x + 3.
trditev: MAT-OS-8/razstavljanje#pozabljena-enica
besedilo: »Ne izgine, ker je $3 = 3 \cdot 1$. Pravilno: $3x + 3 = 3(x + 1)$.« -/
theorem pozabljena_enica (x : ℝ) : 3 * x + 3 = 3 * (x + 1) ∧ 3 * x + 3 ≠ 3 * x := by
  refine ⟨by ring, ?_⟩
  intro h; linarith

/-- Pogoste napake (faktor le pri enem členu) in Preveri se 1: 5x + 20 = 5(x + 4); 5x + 4 in 5 · x · 4 nista
5(x + 4) (npr. pri x = 1: 9 in 20 proti 25).
trditev: MAT-OS-8/razstavljanje#le-en-clen
besedilo: »Pravilno: $5x + 20 = 5(x + 4)$.« -/
theorem le_en_clen (x : ℝ) :
    5 * x + 20 = 5 * (x + 4) ∧ 5 * x + 4 ≠ 5 * (x + 4) ∧ (5 : ℝ) * 1 * 4 ≠ 5 * (1 + 4) := by
  refine ⟨by ring, ?_, by norm_num⟩
  intro h; linarith

/-- Pogoste napake in Preveri se 3 (nepopolno izpostavljanje): 12x + 18 = 2(6x + 9) je pravilno, a
6x + 9 = 3(2x + 3) (D(6, 9) = 3), zato 12x + 18 = 2 · 3 · (2x + 3) = 6(2x + 3); D(12, 18) = 6 in D(2, 3) = 1.
trditev: MAT-OS-8/razstavljanje#nepopolno
besedilo: »$$12x + 18 = 2 \cdot 3 \cdot (2x + 3) = 6(2x + 3)$$« -/
theorem nepopolno (x : ℝ) :
    12 * x + 18 = 2 * (6 * x + 9) ∧ 6 * x + 9 = 3 * (2 * x + 3) ∧ Nat.gcd 6 9 = 3 ∧
      Nat.gcd 12 18 = 6 ∧ Nat.gcd 2 3 = 1 ∧ 12 * x + 18 = 6 * (2 * x + 3) := by
  refine ⟨by ring, by ring, by norm_num, by norm_num, by norm_num, ?_⟩
  calc 12 * x + 18 = 2 * (6 * x + 9) := by ring
    _ = 2 * 3 * (2 * x + 3) := by ring
    _ = 6 * (2 * x + 3) := by ring

/-- Pogoste napake (nepopolno izpostavljanje): 12x + 18 = 2(6x + 9) je pravilna enakost, a 6x = 3 · 2x in 9 = 3 · 3 imata še
skupni faktor 3; največji skupni faktor je D(12, 18) = 6 in 12x + 18 = 6(2x + 3).
trditev: MAT-OS-8/razstavljanje#nepopolno-napaka
besedilo: »$12x + 18 = 2(6x + 9)$ je pravilna enakost, a $6x$ in $9$ imata še skupni faktor $3$. Izpostavi **največji** skupni faktor: $12x + 18 = 6(2x + 3)$.« -/
theorem nepopolno_napaka : (∀ x : ℝ, 12 * x + 18 = 2 * (6 * x + 9) ∧ 6 * x = 3 * (2 * x) ∧
    12 * x + 18 = 6 * (2 * x + 3)) ∧ (9 : ℝ) = 3 * 3 ∧ IsGreatest {d : ℕ | d ∣ 12 ∧ d ∣ 18} 6 :=
  ⟨fun x => ⟨by ring, by ring, by ring⟩, by norm_num, tabela_koeficient.1⟩

/-- Pogoste napake (napačni predznaki): −2(x − 3) = −2x + 6, kar ni −2x − 6; pravilno −2x − 6 = −2(x + 3).
trditev: MAT-OS-8/razstavljanje#napacni-predznaki
besedilo: »Minus krat minus je plus, zato pravilno: $-2x - 6 = -2(x + 3)$.« -/
theorem napacni_predznaki (x : ℝ) :
    -2 * (x - 3) = -2 * x + 6 ∧ -2 * x - 6 ≠ -2 * (x - 3) ∧ -2 * x - 6 = -2 * (x + 3) := by
  refine ⟨by ring, ?_, by ring⟩
  intro h; linarith

/-- Pogoste napake (3x² + 5y): NSD koeficientov 3 in 5 je 1.
trditev: MAT-OS-8/razstavljanje#brez-skupnega
besedilo: »NSD koeficientov pa je $1$« -/
theorem brez_skupnega : Nat.gcd 3 5 = 1 := by norm_num

/-! ## Drugače -/

/-- Ploščina pravokotnika [a, b] × [0, v] je v · (b − a) (a ≤ b, v ≥ 0).
pomozno -/
theorem pravokotnik_ploscina (a b v : ℝ) (h : a ≤ b) (hv : 0 ≤ v) :
    volume.real (Set.Icc a b ×ˢ Set.Icc 0 v : Set (ℝ × ℝ)) = v * (b - a) := by
  rw [Measure.volume_eq_prod, measureReal_prod_prod, Real.volume_real_Icc_of_le h, Real.volume_real_Icc_of_le hv]
  ring

/-- Na sliki: levi del [0, 2x] × [0, 4x] ima ploščino 4x · 2x = 8x², desni [2x, 2x + 3] × [0, 4x] ploščino 4x · 3 = 12x;
skupaj je to 8x² + 12x (x > 0).
trditev: MAT-OS-8/razstavljanje#slika-dela
besedilo: »Levi del je širok $2x$ in ima ploščino $4x \cdot 2x = 8x^2$. Desni del je širok $3$ in ima ploščino $4x \cdot 3 = 12x$. Skupaj je to $8x^2 + 12x$.« -/
theorem slika_dela (x : ℝ) (hx : 0 < x) :
    (volume.real (Set.Icc 0 (2 * x) ×ˢ Set.Icc 0 (4 * x) : Set (ℝ × ℝ)) = 4 * x * (2 * x) ∧
      4 * x * (2 * x) = 8 * x ^ 2) ∧
    (volume.real (Set.Icc (2 * x) (2 * x + 3) ×ˢ Set.Icc 0 (4 * x) : Set (ℝ × ℝ)) = 4 * x * 3 ∧
      4 * x * 3 = 12 * x) ∧
    volume.real (Set.Icc 0 (2 * x) ×ˢ Set.Icc 0 (4 * x) : Set (ℝ × ℝ)) +
      volume.real (Set.Icc (2 * x) (2 * x + 3) ×ˢ Set.Icc 0 (4 * x) : Set (ℝ × ℝ)) = 8 * x ^ 2 + 12 * x := by
  rw [pravokotnik_ploscina _ _ _ (by linarith) (by linarith), pravokotnik_ploscina _ _ _ (by linarith) (by linarith)]
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, by ring⟩
/-- Predpostavka trditve `slika_dela` se da izpolniti (x = 5). -/
example := slika_dela 5 (by norm_num)

/-- Na sliki: levi del 4x · 2x = 8x², desni 4x · 3 = 12x, skupaj 8x² + 12x = 4x(2x + 3).
trditev: MAT-OS-8/razstavljanje#na-sliki
besedilo: »Levi del je širok $2x$ in ima ploščino $4x \cdot 2x = 8x^2$. Desni del je širok $3$ in ima ploščino $4x \cdot 3 = 12x$. Skupaj je to $8x^2 + 12x$. Isti lik pa je tudi **en** velik pravokotnik z višino $4x$ in širino $2x + 3$. Njegova ploščina je $4x(2x + 3)$.« -/
theorem na_sliki (x : ℝ) :
    4 * x * (2 * x) = 8 * x ^ 2 ∧ 4 * x * 3 = 12 * x ∧ 4 * x * (2 * x) + 4 * x * 3 = 4 * x * (2 * x + 3) :=
  ⟨by ring, by ring, by ring⟩

/-- Bolj natančno: zakon o razčlenjevanju a(b + c) = ab + ac (od leve proti desni odpravljamo oklepaj).
trditev: MAT-OS-8/razstavljanje#razclenjevanje
besedilo: »Zakon o razčlenjevanju velja za poljubna števila ali izraze: $a(b + c) = ab + ac$.« -/
theorem razclenjevanje (a b c : ℝ) : a * (b + c) = a * b + a * c := by ring

/-- Bolj natančno (zakaj največji): iz 12x + 18 lahko izpostavimo tudi 2, saj 2 deli oba koeficienta: 12x + 18 = 2(6x + 9).
trditev: MAT-OS-8/razstavljanje#manjsi-faktor
besedilo: »$$12x + 18 = 2(6x + 9)$$« -/
theorem manjsi_faktor (x : ℝ) : 2 ∣ 12 ∧ 2 ∣ 18 ∧ 12 * x + 18 = 2 * (6 * x + 9) :=
  ⟨by norm_num, by norm_num, by ring⟩

/-- Bolj natančno: 6x + 9 = 3(2x + 3), ker v oklepaju ostane skupni faktor 3.
trditev: MAT-OS-8/razstavljanje#ostane-tri
besedilo: »Toda $6x + 9 = 3(2x + 3)$, torej:« -/
theorem ostane_tri (x : ℝ) : 6 * x + 9 = 3 * (2 * x + 3) ∧ Nat.gcd 6 9 = 3 := ⟨by ring, by norm_num⟩

/-- Bolj natančno: ko iz koeficientov a, b (ne oba 0) izpostavimo NSD, količnika nimata skupnega delitelja, večjega od 1; ko
izpostavimo manjši skupni delitelj d, imata količnika še skupni delitelj D(a, b) : d, večji od 1.
trditev: MAT-OS-8/razstavljanje#po-nsd
besedilo: »Če izpostavimo manjši faktor, v oklepaju ostane še en skupni faktor in razstavljanje ni končano. Šele ko izpostavimo NSD, členi v oklepaju nimajo več skupnega delitelja, večjega od $1$.« -/
theorem po_nsd (a b d : ℕ) (h : 0 < Nat.gcd a b) (ha : d ∣ a) (hb : d ∣ b) :
    (∀ e : ℕ, e ∣ a / Nat.gcd a b → e ∣ b / Nat.gcd a b → e = 1) ∧
      (d < Nat.gcd a b → 1 < Nat.gcd (a / d) (b / d)) := by
  refine ⟨fun e h1 h2 => Nat.eq_one_of_dvd_one (Nat.coprime_div_gcd_div_gcd h ▸ Nat.dvd_gcd h1 h2), fun hd => ?_⟩
  rw [Nat.gcd_div ha hb]
  have hd0 : 0 < d := Nat.pos_of_dvd_of_pos (Nat.dvd_gcd ha hb) h
  obtain ⟨k, hk⟩ := Nat.dvd_gcd ha hb
  rw [hk, Nat.mul_div_cancel_left _ hd0]
  rw [hk] at hd
  exact (Nat.lt_mul_iff_one_lt_right hd0).1 hd
/-- Predpostavke trditve `po_nsd` se dajo izpolniti (12 in 18, manjši faktor 2; po NSD ostaneta 2 in 3). -/
example : (1 : ℕ) = 1 ∧ 1 < Nat.gcd (12 / 2) (18 / 2) :=
  ⟨(po_nsd 12 18 2 (by norm_num) (by norm_num) (by norm_num)).1 1 (by norm_num) (by norm_num),
    (po_nsd 12 18 2 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)⟩

/-- Bolj natančno (zakaj najmanjši eksponent): x³ = x · x · x in x² = x · x; xᵏ je faktor obeh natanko pri k ≤ 2, zato
potence, večje od x², ne moremo izpostaviti.
trditev: MAT-OS-8/razstavljanje#najmanjsi-zakaj
besedilo: »Člen $x^3$ vsebuje tri faktorje $x$, člen $x^2$ pa dva. Vsem členom sta skupna le dva faktorja $x$, torej $x^2$. Večje potence ne moremo izpostaviti, ker je ni v vsakem členu.« -/
theorem najmanjsi_zakaj : (∀ x : ℝ, x ^ 3 = x * x * x ∧ x ^ 2 = x * x) ∧ ∀ k : ℕ,
    ((Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.X ^ 3 ∧ (Polynomial.X : Polynomial ℝ) ^ k ∣ Polynomial.X ^ 2) ↔
      k ≤ 2 := by
  refine ⟨fun x => ⟨by ring, by ring⟩, fun k => ?_⟩
  rw [pow_dvd_pow_iff Polynomial.X_ne_zero Polynomial.not_isUnit_X,
    pow_dvd_pow_iff Polynomial.X_ne_zero Polynomial.not_isUnit_X]; omega

/-! ## Preveri se -/

/-- Preveri se 1: pravokotnik iz delov 5 × x in 5 × 4 ima ploščino 5(x + 4) = 5x + 20 (5 · 4 = 20).
trditev: MAT-OS-8/razstavljanje#kviz1
besedilo: »zato je ploščina $5(x + 4) = 5x + 20$« -/
theorem kviz1 (x : ℝ) : 5 * x + 5 * 4 = 5 * (x + 4) ∧ 5 * (x + 4) = 5 * x + 20 := ⟨by ring, by ring⟩

/-- Preveri se 1, napačni odgovor 5x + 4: višina 5 velja za oba dela, 5 · 4 = 20 in ploščina je 5 · x + 5 · 4 = 5x + 20,
kar ni 5x + 4 za noben x.
trditev: MAT-OS-8/razstavljanje#kviz1-napacni
besedilo: »Faktor $5$ si pomnožil samo s prvo širino. Višina $5$ velja za oba dela, zato $5 \cdot 4 = 20$.« -/
theorem kviz1_napacni (x : ℝ) : (5 : ℝ) * 4 = 20 ∧ 5 * x + 5 * 4 = 5 * x + 20 ∧ 5 * x + 5 * 4 ≠ 5 * x + 4 :=
  ⟨by norm_num, by ring, fun h => by linarith⟩

/-- Preveri se 2: 49 · 13 + 49 · 7 = 49 · (13 + 7) = 49 · 20 = 980; napačna: 49 + 13 + 7 = 69,
49 · 13 · 7 = 4459.
trditev: MAT-OS-8/razstavljanje#kviz2
besedilo: »Izpostavimo $49$: $49 \cdot (13 + 7) = 49 \cdot 20 = 980$.« -/
theorem kviz2 :
    49 * 13 + 49 * 7 = 49 * (13 + 7) ∧ 49 * (13 + 7) = 49 * 20 ∧ 49 * 20 = 980 ∧ 49 + 13 + 7 = 69 ∧
      49 * 13 * 7 = 4459 := by norm_num

/-- Preveri se 3: 2 · 6x + 2 · 9 = 12x + 18 (enakost je pravilna); 18 nima x.
trditev: MAT-OS-8/razstavljanje#kviz3
besedilo: »Enakost je pravilna: $2 \cdot 6x + 2 \cdot 9 = 12x + 18$.« -/
theorem kviz3 (x : ℝ) : 2 * (6 * x) + 2 * 9 = 12 * x + 18 := by ring

/-- Preveri se 3, razlaga: največji skupni faktor je 6 (največji skupni delitelj 12 in 18): 12x + 18 = 6(2x + 3).
trditev: MAT-OS-8/razstavljanje#kviz3-razlaga
besedilo: »Izpostaviti moramo največji skupni faktor $6$: $12x + 18 = 6(2x + 3)$.« -/
theorem kviz3_razlaga : IsGreatest {d : ℕ | d ∣ 12 ∧ d ∣ 18} 6 ∧ ∀ x : ℝ, 12 * x + 18 = 6 * (2 * x + 3) :=
  ⟨tabela_koeficient.1, fun x => by ring⟩

/-- Preveri se 4: −3x(2x − 5) = −6x² + 15x (−3x · 2x = −6x², −3x · (−5) = 15x); napačna −6x² − 15x (pri x = 1) in
−6x + 15 (pri x = 0) nista enaka.
trditev: MAT-OS-8/razstavljanje#kviz4
besedilo: »$-3x \cdot 2x = -6x^2$ in $-3x \cdot (-5) = 15x$, torej $-6x^2 + 15x$.« -/
theorem kviz4 (x : ℝ) :
    -3 * x * (2 * x - 5) = -6 * x ^ 2 + 15 * x ∧ -3 * x * (-5) = 15 * x ∧
      (-6 : ℝ) * 1 ^ 2 - 15 * 1 ≠ -6 * 1 ^ 2 + 15 * 1 ∧ (-6 : ℝ) * 0 + 15 ≠ -6 * 0 ^ 2 + 15 * 0 :=
  ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Preveri se 4, napačni odgovor −6x² − 15x: −3x · (−5) = +15x, zato je −3x(2x − 5) enako −6x² − 15x le pri x = 0.
trditev: MAT-OS-8/razstavljanje#kviz4-predznak
besedilo: »Pozabil si, da je minus krat minus plus: $-3x \cdot (-5) = +15x$.« -/
theorem kviz4_predznak (x : ℝ) : -3 * x * (-5) = 15 * x ∧ (-3 * x * (2 * x - 5) = -6 * x ^ 2 - 15 * x ↔ x = 0) :=
  ⟨by ring, ⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩⟩

/-- Preveri se 4, napačni odgovor −6x + 15: to je −3(2x − 5) brez faktorja x; pravilno je −3x · 2x = −6x² in izraza nista
enaka (npr. pri x = 0).
trditev: MAT-OS-8/razstavljanje#kviz4-brez-x
besedilo: »Pomnožil si samo s $-3$ in pozabil faktor $x$. Pravilno je $-3x \cdot 2x = -6x^2$.« -/
theorem kviz4_brez_x : (∀ x : ℝ, -3 * (2 * x - 5) = -6 * x + 15 ∧ -3 * x * (2 * x) = -6 * x ^ 2) ∧
    ¬ ∀ x : ℝ, -3 * x * (2 * x - 5) = -6 * x + 15 :=
  ⟨fun x => ⟨by ring, by ring⟩, fun h => by have := h 0; norm_num at this⟩

/-- Preveri se 5: 6x² + 9x = 3x(2x + 3) (3x · 2x = 6x², 3x · 3 = 9x).
trditev: MAT-OS-8/razstavljanje#kviz5
besedilo: »$6x^2 + 9x = 3x(2x + 3)$, ker je $3x \cdot 2x = 6x^2$ in $3x \cdot 3 = 9x$.« -/
theorem kviz5 (x : ℝ) : 6 * x ^ 2 + 9 * x = 3 * x * (2 * x + 3) ∧ 3 * x * 3 = 9 * x := ⟨by ring, by ring⟩

/-- Preveri se 5: pri višini 3x (x ≠ 0) je dolžina natanko 2x + 3, torej ne 2x + 9 in ne 2x² + 3x.
trditev: MAT-OS-8/razstavljanje#kviz5-dolzina
besedilo: »Stena je dolga $(2x + 3)$ dm.« -/
theorem kviz5_dolzina (x s : ℝ) (hx : x ≠ 0) : 3 * x * s = 6 * x ^ 2 + 9 * x ↔ s = 2 * x + 3 := by
  constructor
  · intro h
    have h3 : 3 * x ≠ 0 := mul_ne_zero (by norm_num) hx
    apply mul_left_cancel₀ h3
    linarith
  · rintro rfl; ring

/-- Predpostavka `kviz5_dolzina` se da izpolniti (x = 1). -/
example := kviz5_dolzina 2 7 (by norm_num)

/-- Preveri se 5, napačni odgovor 2x + 9: faktor 3x množi vse člene, 3x · 3 = 9x; pri dolžini 2x + 9 bi bila ploščina
6x² + 27x, kar za x ≠ 0 ni 6x² + 9x.
trditev: MAT-OS-8/razstavljanje#kviz5-le-prvi
besedilo: »S $3x$ si delil le prvi člen. Faktor pred oklepajem množi vse člene, zato $3x \cdot 3 = 9x$.« -/
theorem kviz5_le_prvi (x : ℝ) (hx : x ≠ 0) : 3 * x * 3 = 9 * x ∧ 3 * x * (2 * x + 9) = 6 * x ^ 2 + 27 * x ∧
    3 * x * (2 * x + 9) ≠ 6 * x ^ 2 + 9 * x :=
  ⟨by ring, by ring, fun h => hx (by nlinarith)⟩
/-- Predpostavka trditve `kviz5_le_prvi` se da izpolniti (x = 2). -/
example := kviz5_le_prvi 2 (by norm_num)

/-- Preveri se 5, napačna odgovora: 2x + 9 in 2x² + 3x nista izraz 2x + 3; pri x = 2 sta 13 in 14, 2x + 3 pa 7.
pomozno – razlaga kviza 5 ne navaja vrednosti napačnih odgovorov (pri x = 2) -/
theorem kviz5_napacna : (2 : ℝ) * 2 + 9 ≠ 2 * 2 + 3 ∧ (2 : ℝ) * 2 ^ 2 + 3 * 2 ≠ 2 * 2 + 3 := by norm_num

end Evklid.Lekcije.MAT_OS_8.Razstavljanje
