/-
vir: content/lessons/MAT-SS-4/binomski-izrek.md
sha256: 1332421e17217c8e1a6feac399eaa61d8e19699b95c25bf36a92784249940e39
Model: a in b sta elementa poljubnega komutativnega kolobarja. Kjer gre za člene in koeficiente razvoja, je (a + b)ⁿ polinom
`razvoj n` v dveh spremenljivkah s celimi koeficienti, člen aⁿ⁻ᵏbᵏ pa eksponenta `eksp n k`; »razvoj ima n + 1 členov« pomeni
n + 1 neničelnih koeficientov. Potence dvočlenikov z x so polinomi v ℤ[X] (`coeff` = koeficient, `support` = eksponenti
členov). `T a b n j` je j-ti člen razvoja (štejemo od 1). Izrazi z 1/x veljajo za realne x ≠ 0.
Ni v Leanu: risbe (zemljevid, Pascalov trikotnik), simulacija »Kombinacije in binomski simbol«, analogija z
menzo in primer z vlaki kot besedilna razlaga (dokazana so le njuna števila), trditev »pri 11^5 se zatakne«
(opis prenosa pri zapisu števk; dokazan je le razvoj 11^5), vrstni red korakov v nalogi »Razvrsti korake«
(postopek, ne trditev; dokazano je število 84), navodila v »Postopku«, ponujeni odgovori kviza in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.BinomskiIzrek

open Finset

/-! ## Členi in koeficienti razvoja (pomožne definicije) -/

/-- Polinom (a + b)ⁿ v spremenljivkah a = X 0, b = X 1 s celimi koeficienti. -/
noncomputable def razvoj (n : ℕ) : MvPolynomial (Fin 2) ℤ := (MvPolynomial.X 0 + MvPolynomial.X 1) ^ n

/-- Eksponenta člena aⁿ⁻ᵏbᵏ. -/
noncomputable def eksp (n k : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 (n - k) + Finsupp.single 1 k

/-- Zapis z eksponenti: pri a je n − k, pri b je k; k je z njima določen.
pomozno -/
theorem eksp_vr (n k : ℕ) : eksp n k 0 = n - k ∧ eksp n k 1 = k := by simp [eksp]

/-- Polinom (a + b)ⁿ kot vsota členov z različnimi eksponenti.
pomozno -/
theorem razvoj_monom (n : ℕ) :
    razvoj n = ∑ k ∈ range (n + 1), MvPolynomial.monomial (eksp n k) (Nat.choose n k : ℤ) := by
  rw [razvoj, add_comm, add_pow]
  refine sum_congr rfl fun k _ => ?_
  have h : ((Nat.choose n k : ℕ) : MvPolynomial (Fin 2) ℤ) = MvPolynomial.C (Nat.choose n k : ℤ) := by simp
  rw [h, MvPolynomial.X_pow_eq_monomial, MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul_monomial, mul_comm,
    MvPolynomial.C_mul_monomial, eksp, add_comm]
  simp

/-- Koeficient polinoma (a + b)ⁿ pri aⁿ⁻ᵏbᵏ je n nad k.
pomozno -/
theorem razvoj_koef (n k : ℕ) (hk : k ≤ n) : (razvoj n).coeff (eksp n k) = Nat.choose n k := by
  rw [razvoj_monom, MvPolynomial.coeff_sum, sum_eq_single k]
  · simp
  · intro j _ hj
    rw [MvPolynomial.coeff_monomial, ite_eq_right]
    exact fun e => absurd ((eksp_vr n j).2 ▸ (eksp_vr n k).2 ▸ congrArg (fun f => f 1) e) hj
  · intro h; exact absurd (mem_range.2 (by omega)) h

/-- Členi polinoma (a + b)ⁿ so natanko aⁿ, aⁿ⁻¹b, …, bⁿ; teh je n + 1.
pomozno -/
theorem razvoj_cleni (n : ℕ) : (razvoj n).support = (range (n + 1)).image (eksp n) ∧ #(razvoj n).support = n + 1 := by
  have s : (razvoj n).support = (range (n + 1)).image (eksp n) := by
    ext m
    rw [MvPolynomial.mem_support_iff, mem_image]
    constructor
    · intro h
      by_contra hc
      refine h ?_
      rw [razvoj_monom, MvPolynomial.coeff_sum]
      refine sum_eq_zero fun k hk => ?_
      rw [MvPolynomial.coeff_monomial, ite_eq_right]
      exact fun e => hc ⟨k, hk, e⟩
    · rintro ⟨k, hk, rfl⟩
      have hk : k ≤ n := by rw [mem_range] at hk; omega
      rw [razvoj_koef n k hk]
      exact_mod_cast (Nat.choose_pos hk).ne'
  refine ⟨s, ?_⟩
  rw [s, card_image_of_injective _ fun j k e => ?_, card_range]
  rw [← (eksp_vr n j).2, ← (eksp_vr n k).2, e]

/-! ## Razlaga 1: štetje poti -/

/-- Zakaj se tega učimo: do muzeja 4 odseke vzhodno in 4 severno vodi 70 najkrajših poti (izberemo, katere 4
od 8 korakov so severne), kar je `C(8,4) = 8!/(4!·4!) = 70`.
trditev: MAT-SS-4/binomski-izrek#poti-manhattan
besedilo: »Pravih je $70$.« -/
theorem poti_manhattan : #((range 8).powersetCard 4) = 70 ∧
    Nat.factorial 8 / (Nat.factorial 4 * Nat.factorial 4) = 70 := by
  refine ⟨?_, by decide⟩
  rw [card_powersetCard, card_range]; rfl

/-- Zakaj se tega učimo: v razvoju (a+b)⁸ je koeficient pred a⁴b⁴ enak 70 (člen k = 4 binomskega izreka).
trditev: MAT-SS-4/binomski-izrek#koeficient-a4b4
besedilo: »Še bolj nenavadno je, kje se isto število pojavi drugič: ko z množenjem razviješ $(a+b)^8$, stoji pred členom $a^4 b^4$ natanko koeficient $70$.« -/
theorem koeficient_a4b4 : (razvoj 8).coeff (eksp 8 4) = 70 ∧ eksp 8 4 0 = 4 ∧ eksp 8 4 1 = 4 :=
  ⟨by rw [razvoj_koef 8 4 (by norm_num)]; decide, (eksp_vr 8 4).1, (eksp_vr 8 4).2⟩

/-- Razlaga 1: pot 3 vzhodno, 2 severno je določena z izbiro 2 severnih od 5 korakov: `C(5,2) = 10`
(`5!/(2!·3!) = 10`).
trditev: MAT-SS-4/binomski-izrek#poti-muzej
besedilo: »Isto število da kombinatorika. Pot do muzeja je $5$ odsekov, od tega $2$ proti severu. Ko izberemo, kateri $2$ od $5$ korakov sta severna, je pot določena. Takih izbir je $C_5^2 = \binom{5}{2} = 10$.« -/
theorem poti_muzej : #((range 5).powersetCard 2) = 10 ∧
    Nat.factorial 5 / (Nat.factorial 2 * Nat.factorial 3) = 10 := by
  refine ⟨?_, by decide⟩
  rw [card_powersetCard, card_range]; rfl

/-- Razlaga 1: do križišča i odsekov vzhodno in j severno vodi `C(i+j, j)` poti; na robu je ena pot,
notranje število je vsota števila levo (od zahoda) in spodaj (od juga).
trditev: MAT-SS-4/binomski-izrek#pravilo-krizisca
besedilo: »Do križišča na robu (samo vzhodno ali samo severno) vodi ena pot. Do vsakega drugega križišča prideš ali od zahoda ali od juga. Zato je število ob križišču **vsota števil levo in spodaj**« -/
theorem pravilo_krizisca (i j : ℕ) :
    Nat.choose (i + 0) 0 = 1 ∧ Nat.choose (0 + j) j = 1 ∧
    Nat.choose ((i + 1) + (j + 1)) (j + 1) =
      Nat.choose (i + (j + 1)) (j + 1) + Nat.choose ((i + 1) + j) j := by
  refine ⟨by simp, by simp, ?_⟩
  have h := Nat.choose_succ_succ' (i + j + 1) j
  rw [show (i + 1) + (j + 1) = i + j + 1 + 1 by omega, h,
    show i + (j + 1) = i + j + 1 by omega, show (i + 1) + j = i + j + 1 by omega]
  ring

/-- Razlaga 1, risba: števila ob križiščih po pravilu sosedov: 3 + 3 = 6, nato 6 + 4 = 10.
trditev: MAT-SS-4/binomski-izrek#krizisca-risba
besedilo: »Zato je število ob križišču **vsota števil levo in spodaj**: $3 + 3 = 6$, nato $6 + 4 = 10$.« -/
theorem krizisca_risba : Nat.choose 4 2 = 3 + 3 ∧ Nat.choose 5 2 = 6 + 4 := by decide

/-! ## Razlaga 2: Pascalov trikotnik -/

/-- Razlaga 2, risba: vrstica 4 je 1, 4, 6, 4, 1, vrstica 5 je 1, 5, 10, 10, 5, 1, vrstica 6 je
1, 6, 15, 20, 15, 6, 1; 4 + 6 = 10.
trditev: MAT-SS-4/binomski-izrek#vrstice-4-5-6
besedilo: »**Pravilo sosedov:** vsako notranje število je vsota obeh sosedov, ki stojita nad njim ($4 + 6 = 10$).« -/
theorem vrstice_4_5_6 :
    (List.range 5).map (Nat.choose 4) = [1, 4, 6, 4, 1] ∧
    (List.range 6).map (Nat.choose 5) = [1, 5, 10, 10, 5, 1] ∧
    (List.range 7).map (Nat.choose 6) = [1, 6, 15, 20, 15, 6, 1] ∧
    Nat.choose 4 1 + Nat.choose 4 2 = Nat.choose 5 2 := by decide

/-- Razlaga 2 in 5, pravilo sosedov: `C(n,k) + C(n,k+1) = C(n+1,k+1)`.
trditev: MAT-SS-4/binomski-izrek#pravilo-sosedov
besedilo: »Pravilo sosedov v simbolih je $\binom{n}{k} + \binom{n}{k+1} = \binom{n+1}{k+1}$,« -/
theorem pravilo_sosedov (n k : ℕ) : Nat.choose n k + Nat.choose n (k + 1) = Nat.choose (n + 1) (k + 1) :=
  (Nat.choose_succ_succ' n k).symm

/-- Razlaga 2, robovi: na robu vsake vrstice sta enici, `C(n,0) = C(n,n) = 1`.
trditev: MAT-SS-4/binomski-izrek#robovi
besedilo: »Na vrhu trikotnika, v vrstici $0$, stoji $1$, na robovih vsake vrstice pa so enice.« -/
theorem robovi (n : ℕ) : Nat.choose n 0 = 1 ∧ Nat.choose n n = 1 := by simp

/-- Razlaga 2 in 5, simetrija: `C(n,k) = C(n,n-k)` za `k ≤ n`.
trditev: MAT-SS-4/binomski-izrek#simetrija
besedilo: »simetrija pa $\binom{n}{k} = \binom{n}{n-k}$.« -/
theorem simetrija (n k : ℕ) (hk : k ≤ n) : Nat.choose n k = Nat.choose n (n - k) :=
  (Nat.choose_symm hk).symm
/-- Predpostavka trditve `simetrija` se da izpolniti. -/
example : (2 : ℕ) ≤ 5 := by norm_num
/-- Predpostavke trditve `simetrija` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℕ) ≤ 5 := by norm_num
  simetrija (hk := w)

/-- Razlaga 2, vsota vrstice: `C(n,0) + … + C(n,n) = 2ⁿ`.
trditev: MAT-SS-4/binomski-izrek#vsota-vrstice
besedilo: »Vrstica $n$ (štejemo od $0$) ima vsoto $2^n$.« -/
theorem vsota_vrstice (n : ℕ) : ∑ k ∈ range (n + 1), Nat.choose n k = 2 ^ n := Nat.sum_range_choose n

/-- Razlaga 2: 1 + 6 + 15 + 20 + 15 + 6 + 1 = 64 = 2⁶ (vrstica 6).
trditev: MAT-SS-4/binomski-izrek#vsota-vrstice-6
besedilo: »$1 + 6 + 15 + 20 + 15 + 6 + 1 = 64 = 2^6$« -/
theorem vsota_vrstice_6 : 1 + 6 + 15 + 20 + 15 + 6 + 1 = 64 ∧ (64 : ℕ) = 2 ^ 6 := by norm_num

/-- Razlaga 2, »Premisli«: vrstica 7 je 1, 7, 21, 35, 35, 21, 7, 1 (6 + 15 = 21, 15 + 20 = 35), njena vsota je
2⁷ = 128, dvakratnik vsote vrstice 6.
trditev: MAT-SS-4/binomski-izrek#vrstica-7
besedilo: »$1, 7, 21, 35, 35, 21, 7, 1$ (na primer $6 + 15 = 21$ in $15 + 20 = 35$). Vsota je $2^7 = 128$, kar je dvakratnik vsote vrstice $6$: vsako število vrstice $6$ prispeva k dvema sosedoma spodaj.« -/
theorem vrstica_7 :
    (List.range 8).map (Nat.choose 7) = [1, 7, 21, 35, 35, 21, 7, 1] ∧ 6 + 15 = 21 ∧ 15 + 20 = 35 ∧
    ∑ k ∈ range 8, Nat.choose 7 k = 128 ∧ (128 : ℕ) = 2 ^ 7 ∧ (128 : ℕ) = 2 * 64 := by decide

/-! ## Razlaga 3 in 4: razvoj potenc -/

/-- Razlaga 3: (V+S)² = (V+S)(V+S); iz vsakega od obeh oklepajev vzamemo V ali S (vsota po vseh izbirah, vrstni red šteje).
trditev: MAT-SS-4/binomski-izrek#oklepaja
besedilo: »$(V+S)^2 = (V+S)(V+S)$. Iz vsakega oklepaja vzamemo $V$ ali $S$« -/
theorem oklepaja {R : Type*} [Ring R] (V S : R) : (V + S) ^ 2 = (V + S) * (V + S) ∧
    (V + S) * (V + S) = ∑ i : Fin 2, ∑ j : Fin 2, ![V, S] i * ![V, S] j := by
  refine ⟨sq _, ?_⟩
  simp [Fin.sum_univ_two, mul_add, add_mul]; abel

/-- Razlaga 3: (V+S)² = VV + VS + SV + SS, tudi ko vrstni red šteje (nekomutativni kolobar).
trditev: MAT-SS-4/binomski-izrek#kvadrat-poti
besedilo: »(V+S)^2 = VV + VS + SV + SS« -/
theorem kvadrat_poti {R : Type*} [Ring R] (V S : R) : (V + S) ^ 2 = V * V + V * S + S * V + S * S := by
  rw [sq]; noncomm_ring

/-- Razlaga 3: (V+S)² = VV + VS + SV + SS = V² + 2VS + S² (komutativno).
trditev: MAT-SS-4/binomski-izrek#kvadrat
besedilo: »$$(V+S)^2 = VV + VS + SV + SS = V^2 + 2VS + S^2$$« -/
theorem kvadrat {R : Type*} [CommRing R] (V S : R) : (V + S) ^ 2 = V ^ 2 + 2 * V * S + S ^ 2 := by
  calc (V + S) ^ 2 = V * V + V * S + S * V + S * S := kvadrat_poti V S
    _ = V ^ 2 + 2 * V * S + S ^ 2 := by ring

/-- Razlaga 4: (a+b)⁴ = a⁴ + 4a³b + 6a²b² + 4ab³ + b⁴.
trditev: MAT-SS-4/binomski-izrek#cetrta-potenca
besedilo: »$$(a+b)^4 = a^4 + 4a^3b + 6a^2b^2 + 4ab^3 + b^4$$« -/
theorem cetrta_potenca {R : Type*} [CommRing R] (a b : R) :
    (a + b) ^ 4 = a ^ 4 + 4 * a ^ 3 * b + 6 * a ^ 2 * b ^ 2 + 4 * a * b ^ 3 + b ^ 4 := by ring

/-! ## Razlaga 5: binomski izrek -/

/-- Razlaga 5 (in Povzetek, Ustno vprašanje 1): binomski izrek
`(a+b)ⁿ = Σ_{k=0}^{n} C(n,k)·a^(n-k)·b^k`.
trditev: MAT-SS-4/binomski-izrek#binomski-izrek
besedilo: »$$(a+b)^n = \binom{n}{0}a^n + \binom{n}{1}a^{n-1}b + \binom{n}{2}a^{n-2}b^2 + \dots + \binom{n}{n}b^n$$« -/
theorem binomski_izrek {R : Type*} [CommRing R] (a b : R) (n : ℕ) :
    (a + b) ^ n = ∑ k ∈ range (n + 1), (Nat.choose n k : R) * a ^ (n - k) * b ^ k := by
  rw [add_comm a b, add_pow]
  refine sum_congr rfl fun k _ => ?_
  ring

/-- Splošni člen: j-ti člen (štejemo od 1) razvoja (a + b)ⁿ po padajočih potencah a. -/
def T {R : Type*} [CommRing R] (a b : R) (n j : ℕ) : R := (Nat.choose n (j - 1) : R) * a ^ (n - (j - 1)) * b ^ (j - 1)

/-- Splošni člen: (k + 1)-ti člen je (n nad k)·aⁿ⁻ᵏbᵏ, vsota vseh n + 1 členov pa je (a + b)ⁿ.
trditev: MAT-SS-4/binomski-izrek#splosni-clen
besedilo: »$T_{k+1} = \binom{n}{k}a^{n-k}b^k$« -/
theorem splosni_clen {R : Type*} [CommRing R] (a b : R) (n : ℕ) :
    (∀ k, T a b n (k + 1) = (Nat.choose n k : R) * a ^ (n - k) * b ^ k) ∧ (a + b) ^ n = ∑ j ∈ Icc 1 (n + 1), T a b n j := by
  refine ⟨fun k => rfl, ?_⟩
  rw [binomski_izrek, ← Ico_add_one_right_eq_Icc, sum_Ico_eq_sum_range]
  exact sum_congr rfl fun k _ => by rw [T, Nat.add_sub_cancel_left]

/-- Povzetek, binomski izrek po členih: prvi člen (n nad 0)aⁿ, vmesni členi, zadnji člen (n nad n)bⁿ (n ≥ 1).
trditev: MAT-SS-4/binomski-izrek#izrek-skrajna-clena
besedilo: »$(a+b)^n = \binom{n}{0}a^n + \dots + \binom{n}{n}b^n$« -/
theorem izrek_skrajna_clena {R : Type*} [CommRing R] (a b : R) (n : ℕ) (hn : 1 ≤ n) :
    (a + b) ^ n = (Nat.choose n 0 : R) * a ^ n + ∑ k ∈ Ico 1 n, (Nat.choose n k : R) * a ^ (n - k) * b ^ k +
      (Nat.choose n n : R) * b ^ n := by
  rw [binomski_izrek, sum_range_succ, range_eq_Ico, sum_eq_sum_Ico_succ_bot (by omega)]
  simp
/-- Predpostavka trditve `izrek_skrajna_clena` se da izpolniti (n = 4). -/
example := izrek_skrajna_clena (1 : ℤ) 2 4 (by norm_num)

/-- Ustno vprašanje 1: binomski izrek za vsak n; členi razvoja so natanko aⁿ⁻ᵏbᵏ za k = 0, 1, …, n (eksponent pri a pada od n
do 0, pri b raste od 0 do n, njuna vsota je n), torej jih je n + 1.
trditev: MAT-SS-4/binomski-izrek#ustno1
besedilo: »Za vsako naravno število $n$ velja $(a+b)^n = \binom{n}{0}a^n + \binom{n}{1}a^{n-1}b + \dots + \binom{n}{n}b^n$. Razvoj ima $n + 1$ členov, eksponent pri $a$ pada od $n$ do $0$, eksponent pri $b$ raste od $0$ do $n$, vsota eksponentov v vsakem členu je $n$.« -/
theorem ustno1 (n : ℕ) :
    (∀ a b : ℝ, (a + b) ^ n = ∑ k ∈ range (n + 1), (Nat.choose n k : ℝ) * a ^ (n - k) * b ^ k) ∧
    (razvoj n).support = (range (n + 1)).image (eksp n) ∧ #(razvoj n).support = n + 1 ∧
    ∀ k ∈ range (n + 1), eksp n k 0 = n - k ∧ eksp n k 1 = k ∧ eksp n k 0 + eksp n k 1 = n := by
  refine ⟨fun a b => binomski_izrek a b n, (razvoj_cleni n).1, (razvoj_cleni n).2, fun k hk => ?_⟩
  rw [mem_range] at hk
  rw [(eksp_vr n k).1, (eksp_vr n k).2]
  omega
/-- Predpostavka trditve `ustno1` se da izpolniti (n = 4, k = 1). -/
example := (ustno1 4).2.2.2 1 (by decide)

/-- pomozno
Razvoj je vsota zmnožkov izbir (iz vsakega oklepaja a ali b), zmnožek izbire je aⁿ⁻ᵏbᵏ natanko pri k izbranih b. -/
theorem izbire (n k : ℕ) :
    (razvoj n = ∑ s ∈ (range n).powerset, ∏ i ∈ range n, if i ∈ s then MvPolynomial.X 1 else MvPolynomial.X 0) ∧
    ∀ s ∈ (range n).powerset, (∏ i ∈ range n, if i ∈ s then MvPolynomial.X 1 else MvPolynomial.X 0 : MvPolynomial (Fin 2) ℤ) =
      MvPolynomial.X 0 ^ (n - k) * MvPolynomial.X 1 ^ k ↔ #s = k := by
  have p : ∀ s ∈ (range n).powerset, (∏ i ∈ range n, if i ∈ s then MvPolynomial.X 1 else MvPolynomial.X 0 :
      MvPolynomial (Fin 2) ℤ) = MvPolynomial.X 0 ^ (n - #s) * MvPolynomial.X 1 ^ #s := by
    intro s hs
    rw [mem_powerset] at hs
    rw [prod_ite, prod_const, prod_const, filter_mem_eq_inter, inter_eq_right.2 hs, filter_notMem_eq_sdiff,
      card_sdiff_of_subset hs, card_range, mul_comm]
  refine ⟨?_, fun s hs => ⟨fun h => ?_, fun h => by rw [p s hs, h]⟩⟩
  · rw [sum_congr rfl p, razvoj, add_comm]
    have h := sum_pow_mul_eq_add_pow (MvPolynomial.X 1 : MvPolynomial (Fin 2) ℤ) (MvPolynomial.X 0) (range n)
    rw [card_range] at h
    rw [← h]; exact sum_congr rfl fun s _ => mul_comm _ _
  · rw [p s hs] at h
    have e := congrArg (MvPolynomial.eval ![1, 2]) h
    simp at e
    exact e

/-- Ustno vprašanje 2: vsaka izbira oklepajev s, iz katerih vzamemo b, da zmnožek a^(n − #s)·b^#s, vsota vseh je (a + b)ⁿ; izbir s
k oklepaji je n nad k in toliko je koeficient pri aⁿ⁻ᵏbᵏ.
trditev: MAT-SS-4/binomski-izrek#ustno2
besedilo: »Zmnožek $a^{n-k}b^k$ dobimo natanko takrat, ko iz $k$ oklepajev vzamemo $b$, iz preostalih $n - k$ pa $a$. Teh $k$ oklepajev lahko izmed $n$ izberemo na $\binom{n}{k}$ načinov, zato se $\binom{n}{k}$ enakih zmnožkov sešteje v koeficient $\binom{n}{k}$.« -/
theorem ustno2 (n k : ℕ) (hk : k ≤ n) :
    (∀ a b : ℝ, (a + b) ^ n = ∑ s ∈ (range n).powerset, a ^ (n - #s) * b ^ #s) ∧
    #{s ∈ (range n).powerset | #s = k} = Nat.choose n k ∧ (razvoj n).coeff (eksp n k) = Nat.choose n k ∧
    (razvoj n = ∑ s ∈ (range n).powerset, ∏ i ∈ range n, if i ∈ s then MvPolynomial.X 1 else MvPolynomial.X 0) ∧
    ∀ s ∈ (range n).powerset, (∏ i ∈ range n, if i ∈ s then MvPolynomial.X 1 else MvPolynomial.X 0 : MvPolynomial (Fin 2) ℤ) =
      MvPolynomial.X 0 ^ (n - k) * MvPolynomial.X 1 ^ k ↔ #s = k := by
  refine ⟨fun a b => ?_, ?_, razvoj_koef n k hk, izbire n k⟩
  · have h := sum_pow_mul_eq_add_pow b a (range n)
    rw [card_range] at h
    rw [add_comm a b, ← h]
    exact sum_congr rfl fun s _ => mul_comm _ _
  · rw [← powersetCard_eq_filter, card_powersetCard, card_range]
/-- Predpostavka trditve `ustno2` se da izpolniti (n = 4, k = 2). -/
example := ustno2 4 2 (by norm_num)

/-- Pazi na: (a+b)ⁿ in aⁿ + bⁿ sta za n ≥ 2 različna polinoma, za pozitivna a in b je (a+b)ⁿ celo vedno večje; razvoj ima
n + 1 členov. Pri n = 1 sta enaka.
trditev: MAT-SS-4/binomski-izrek#ne-razdeli-se
besedilo: »Za $n \ge 2$ je v splošnem $(a+b)^n \ne a^n + b^n$: razvoj ima $n + 1$ členov.« -/
theorem ne_razdeli_se (n : ℕ) (hn : 2 ≤ n) : razvoj n ≠ MvPolynomial.X 0 ^ n + MvPolynomial.X 1 ^ n ∧
    (∀ a b : ℝ, 0 < a → 0 < b → a ^ n + b ^ n < (a + b) ^ n) ∧ #(razvoj n).support = n + 1 := by
  have p : ∀ a b : ℝ, 0 < a → 0 < b → a ^ n + b ^ n < (a + b) ^ n := by
    intro a b ha hb
    induction n, hn using Nat.le_induction with
    | base => nlinarith [mul_pos ha hb]
    | succ n hn ih =>
      have := pow_pos ha n
      have := pow_pos hb n
      calc a ^ (n + 1) + b ^ (n + 1) < (a ^ n + b ^ n) * (a + b) := by rw [pow_succ, pow_succ]; nlinarith
        _ < (a + b) ^ n * (a + b) := mul_lt_mul_of_pos_right ih (by linarith)
        _ = (a + b) ^ (n + 1) := (pow_succ _ _).symm
  refine ⟨fun h => ?_, p, (razvoj_cleni n).2⟩
  have e := congrArg (MvPolynomial.eval₂ (Int.castRingHom ℝ) fun _ => (1 : ℝ)) h
  have := p 1 1 one_pos one_pos
  simp only [razvoj, MvPolynomial.eval₂_pow, MvPolynomial.eval₂_add, MvPolynomial.eval₂_X] at e
  linarith
/-- Predpostavke trditve `ne_razdeli_se` se dajo izpolniti (n = 3, a = b = 1). -/
example := (ne_razdeli_se 3 (by norm_num)).2.1 1 1 one_pos one_pos

/-- Razlaga 4: polinom (a + b)ⁿ ima natanko n + 1 (neničelnih) členov.
trditev: MAT-SS-4/binomski-izrek#stevilo-clenov
besedilo: »razvoj ima $n + 1$ členov;« -/
theorem stevilo_clenov (n : ℕ) : #(razvoj n).support = n + 1 := (razvoj_cleni n).2

/-- Razlaga 4: v vsakem členu je vsota eksponentov (n − k) + k enaka n.
trditev: MAT-SS-4/binomski-izrek#vsota-eksponentov
besedilo: »v vsakem členu je vsota eksponentov enaka $n$;« -/
theorem vsota_eksponentov (n k : ℕ) (hk : k ∈ range (n + 1)) : (n - k) + k = n := by
  rw [mem_range] at hk; omega
/-- Predpostavka trditve `vsota_eksponentov` se da izpolniti. -/
example : (2 : ℕ) ∈ range (5 + 1) := by decide
/-- Predpostavke trditve `vsota_eksponentov` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℕ) ∈ range (5 + 1) := by decide
  vsota_eksponentov (hk := w)

/-- Razlaga 5 (in Povzetek): binomski simbol je `C(n,k) = n!/(k!·(n−k)!)` za `k ≤ n` (deljenje je točno).
trditev: MAT-SS-4/binomski-izrek#binomski-simbol
besedilo: »$\binom{n}{k} = C_n^k = \frac{n!}{k!\,(n-k)!}$« -/
theorem binomski_simbol (n k : ℕ) (hk : k ≤ n) :
    Nat.choose n k = Nat.factorial n / (Nat.factorial k * Nat.factorial (n - k)) ∧
    Nat.choose n k * (Nat.factorial k * Nat.factorial (n - k)) = Nat.factorial n := by
  refine ⟨Nat.choose_eq_factorial_div_factorial hk, ?_⟩
  rw [← mul_assoc]; exact Nat.choose_mul_factorial_mul_factorial hk
/-- Predpostavka trditve `binomski_simbol` se da izpolniti. -/
example : (2 : ℕ) ≤ 5 := by norm_num
/-- Predpostavke trditve `binomski_simbol` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℕ) ≤ 5 := by norm_num
  binomski_simbol (hk := w)

/-- Povzetek: binomski simbol je ulomek n!/(k!·(n − k)!) za k ≤ n (v ℚ, brez zaokroževanja).
trditev: MAT-SS-4/binomski-izrek#simbol-ulomek
besedilo: »$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$« -/
theorem simbol_ulomek (n k : ℕ) (hk : k ≤ n) :
    (Nat.choose n k : ℚ) = Nat.factorial n / (Nat.factorial k * Nat.factorial (n - k)) := Nat.cast_choose ℚ hk
/-- Predpostavka trditve `simbol_ulomek` se da izpolniti (n = 5, k = 2). -/
example := simbol_ulomek 5 2 (by norm_num)

/-- Povzetek, pravilo sosedov: izborov k + 1 izmed n + 1 elementov je toliko kot izborov z zadnjim elementom (k izmed
preostalih n) in izborov brez njega (k + 1 izmed n) skupaj.
trditev: MAT-SS-4/binomski-izrek#pravilo-sosedov-izbori
besedilo: »$\binom{n}{k} + \binom{n}{k+1} = \binom{n+1}{k+1}$« -/
theorem pravilo_sosedov_izbori (n k : ℕ) :
    #{s ∈ (range (n + 1)).powersetCard (k + 1) | n ∈ s} = Nat.choose n k ∧
    #{s ∈ (range (n + 1)).powersetCard (k + 1) | n ∉ s} = Nat.choose n (k + 1) ∧
    Nat.choose n k + Nat.choose n (k + 1) = Nat.choose (n + 1) (k + 1) := by
  have h2 : #{s ∈ (range (n + 1)).powersetCard (k + 1) | n ∉ s} = Nat.choose n (k + 1) := by
    rw [show {s ∈ (range (n + 1)).powersetCard (k + 1) | n ∉ s} = (range n).powersetCard (k + 1) from ?_,
      card_powersetCard, card_range]
    ext s
    simp only [mem_filter, mem_powersetCard]
    refine ⟨fun ⟨⟨h, c⟩, hn⟩ => ⟨fun x hx => ?_, c⟩, fun ⟨h, c⟩ => ⟨⟨fun x hx => ?_, c⟩, fun hn => by simpa using h hn⟩⟩
    · have := mem_range.1 (h hx)
      have : x ≠ n := fun e => hn (e ▸ hx)
      exact mem_range.2 (by omega)
    · have := mem_range.1 (h hx)
      exact mem_range.2 (by omega)
  have h := card_filter_add_card_filter_not (s := (range (n + 1)).powersetCard (k + 1)) (fun s => n ∈ s)
  rw [card_powersetCard, card_range, h2] at h
  have p := pravilo_sosedov n k
  exact ⟨by omega, h2, p⟩

/-- Razlaga 5: binomski simbol `C(n,k)` je število izborov k elementov izmed n (kombinacij).
trditev: MAT-SS-4/binomski-izrek#binomski-simbol-steje
besedilo: »$\binom{n}{k}$ (beri »$n$ nad $k$«) je število kombinacij $C_n^k« -/
theorem binomski_simbol_steje (n k : ℕ) : #((range n).powersetCard k) = Nat.choose n k := by
  rw [card_powersetCard, card_range]

/-- Razlaga 5 (simulacija): `C(5,2) = 10 = C(5,3)`.
trditev: MAT-SS-4/binomski-izrek#simulacija-5-2
besedilo: »simulacija našteje vseh $\binom{5}{2} = 10$ izborov. Nato nastavi k = 3 in opazuj, da jih je spet $10$.« -/
theorem simulacija_5_2 : Nat.choose 5 2 = 10 ∧ Nat.choose 5 3 = 10 := by decide

/-! ## Razlaga 6: dvočlenik z minusom -/

/-- Razlaga 6: `(a−b)ⁿ = (a+(−b))ⁿ = Σ (−1)^k·C(n,k)·a^(n−k)·b^k`; člen z liho potenco b dobi minus, člen s sodo ostane enak
(predznaki se izmenjujejo).
trditev: MAT-SS-4/binomski-izrek#binomski-izrek-minus
besedilo: »$(a-b)^n$ zapišemo kot $(a+(-b))^n$. Pri lihi potenci minus ostane, $(-b)^3 = -b^3$, pri sodi izgine, $(-b)^2 = b^2$, zato se predznaki izmenjujejo« -/
theorem binomski_izrek_minus {R : Type*} [CommRing R] (a b : R) (n : ℕ) :
    (a - b) ^ n = (a + (-b)) ^ n ∧ (∀ k, Odd k → (-b) ^ k = -b ^ k) ∧ (-b) ^ 3 = -b ^ 3 ∧
    (∀ k, Even k → (-b) ^ k = b ^ k) ∧ (-b) ^ 2 = b ^ 2 ∧
    (a - b) ^ n = ∑ k ∈ range (n + 1), (-1) ^ k * (Nat.choose n k : R) * a ^ (n - k) * b ^ k := by
  refine ⟨by rw [sub_eq_add_neg], fun k hk => hk.neg_pow b, by ring, fun k hk => hk.neg_pow b, by ring, ?_⟩
  rw [sub_eq_add_neg, binomski_izrek]
  refine sum_congr rfl fun k _ => ?_
  rw [neg_pow]; ring
example := And.intro ((binomski_izrek_minus (1 : ℤ) 2 5).2.1 5 (by decide)) ((binomski_izrek_minus (1 : ℤ) 2 5).2.2.2.1 4 (by decide))

/-- Razlaga 6: liha potenca ohrani minus, (−b)ᵏ = −bᵏ, soda ga izniči, (−b)ᵏ = bᵏ; (−b)³ = −b³ in (−b)² = b². Za realni b > 0 je
zato liha potenca števila −b negativna, soda pozitivna.
trditev: MAT-SS-4/binomski-izrek#predznak-potence
besedilo: »Pri lihi potenci minus ostane, $(-b)^3 = -b^3$, pri sodi izgine, $(-b)^2 = b^2$« -/
theorem predznak_potence (b : ℝ) (k : ℕ) : (Odd k → (-b) ^ k = -b ^ k) ∧ (Even k → (-b) ^ k = b ^ k) ∧
    (-b) ^ 3 = -b ^ 3 ∧ (-b) ^ 2 = b ^ 2 ∧ (0 < b → (Odd k → (-b) ^ k < 0) ∧ (Even k → 0 < (-b) ^ k)) :=
  ⟨fun h => h.neg_pow b, fun h => h.neg_pow b, by ring, by ring,
    fun hb => ⟨fun h => h.pow_neg (by linarith), fun h => h.pow_pos (by linarith)⟩⟩
example := And.intro ((predznak_potence 2 3).1 (by decide)) ((predznak_potence 2 2).2.1 (by decide))
example := And.intro (((predznak_potence 2 3).2.2.2.2 (by norm_num)).1 (by decide)) (((predznak_potence 2 2).2.2.2.2 (by norm_num)).2 (by decide))

/-- Pazi na: (2x)³ = 8x³ (potenciramo cel člen, 2x³ je premalo); (a − b)ⁿ = (a + (−b))ⁿ.
trditev: MAT-SS-4/binomski-izrek#potenciraj-cel-clen
besedilo: »Potenciraj cel člen: $(2x)^3 = 8x^3$; pri $(a-b)^n$ piši $(a+(-b))^n$.« -/
theorem potenciraj_cel_clen {R : Type*} [CommRing R] (x a b : R) (n : ℕ) :
    (2 * x) ^ 3 = 8 * x ^ 3 ∧ (a - b) ^ n = (a + (-b)) ^ n ∧ (2 * 1 : ℤ) ^ 3 ≠ 2 * 1 ^ 3 :=
  ⟨by ring, by rw [sub_eq_add_neg], by norm_num⟩

/-- Razlaga 6: (a−b)³ = a³ − 3a²b + 3ab² − b³.
trditev: MAT-SS-4/binomski-izrek#tretja-minus
besedilo: »$$(a-b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$« -/
theorem tretja_minus {R : Type*} [CommRing R] (a b : R) :
    (a - b) ^ 3 = a ^ 3 - 3 * a ^ 2 * b + 3 * a * b ^ 2 - b ^ 3 := by ring

/-- Razlaga 6, »Premisli«: vsota koeficientov razvoja (x−1)⁷ je (1−1)⁷ = 0, tj.
`Σ C(7,k)·(−1)^(7−k) = 0`.
trditev: MAT-SS-4/binomski-izrek#vsota-koeficientov-x-minus-1
besedilo: »Vsoto koeficientov dobiš, če vstaviš $x = 1$, in $(1-1)^7 = 0$.« -/
theorem vsota_koeficientov_x_minus_1 :
    ∑ k ∈ range 8, (Nat.choose 7 k : ℤ) * (-1) ^ (7 - k) = 0 ∧ ((1 : ℤ) - 1) ^ 7 = 0 := by
  refine ⟨?_, by norm_num⟩
  simp only [sum_range_succ, sum_range_zero]
  norm_num [Nat.choose]

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec za a = V, b = S: v (V+S)⁶ je (k + 1)-ti člen (6 nad k)·V⁶⁻ᵏSᵏ, tretji (k = 2) je 15V⁴S².
trditev: MAT-SS-4/binomski-izrek#primer1-obrazec
besedilo: »$T_{k+1} = \binom{n}{k}a^{n-k}b^k$, tu $a = V$, $b = S$« -/
theorem primer1_obrazec {R : Type*} [CommRing R] (V S : R) :
    (∀ n k, T V S n (k + 1) = (Nat.choose n k : R) * V ^ (n - k) * S ^ k) ∧ T V S 6 3 = 15 * V ^ 4 * S ^ 2 := by
  refine ⟨fun n k => rfl, ?_⟩
  rw [T, show Nat.choose 6 (3 - 1) = 15 by decide]; norm_num

/-- Primer 1, korak 1: pot iz 6 korakov (S = true) je določena z množico severnih korakov; poti z natanko 2 severnima je
toliko kot izborov 2 od 6, torej 15.
trditev: MAT-SS-4/binomski-izrek#primer1-pot
besedilo: »Pot je določena, ko izberemo, katera $2$ od $6$ korakov sta severna, zato $k = 2$.« -/
theorem primer1_pot : Function.Injective (fun p : Fin 6 → Bool => ({i | p i = true} : Finset (Fin 6))) ∧
    #{p : Fin 6 → Bool | #{i | p i = true} = 2} = Nat.choose 6 2 ∧ Nat.choose 6 2 = 15 := by
  refine ⟨fun p q h => funext fun i => ?_, by decide +kernel, by decide⟩
  have := congrArg (i ∈ ·) h
  simp only [mem_filter, Finset.mem_univ, true_and, eq_iff_iff] at this
  exact Bool.eq_iff_iff.2 this

/-- Primer 1: `C(6,2) = 6·5/2 = 15` (izberemo 2 severna od 6 korakov).
trditev: MAT-SS-4/binomski-izrek#primer1
besedilo: »$\binom{6}{2} = \frac{6 \cdot 5}{2} = 15$« -/
theorem primer1 : Nat.choose 6 2 = 6 * 5 / 2 ∧ 6 * 5 / 2 = 15 := by decide

/-- Primer 1: v razvoju (V+S)⁶ je koeficient pri V⁴S² enak 15 (vrstica 6 Pascalovega trikotnika).
trditev: MAT-SS-4/binomski-izrek#primer1-razvoj
besedilo: »V razvoju $(V+S)^6$ je to koeficient člena $15V^4S^2$.« -/
theorem primer1_razvoj {R : Type*} [CommRing R] (V S : R) :
    (V + S) ^ 6 = V ^ 6 + 6 * V ^ 5 * S + 15 * V ^ 4 * S ^ 2 + 20 * V ^ 3 * S ^ 3 + 15 * V ^ 2 * S ^ 4 +
      6 * V * S ^ 5 + S ^ 6 := by ring

/-- Primer 2, obrazec: (a+b)⁵ = a⁵ + 5a⁴b + 10a³b² + 10a²b³ + 5ab⁴ + b⁵.
trditev: MAT-SS-4/binomski-izrek#primer2-obrazec
besedilo: »$(a+b)^5 = a^5 + 5a^4b + 10a^3b^2 + 10a^2b^3 + 5ab^4 + b^5$« -/
theorem primer2_obrazec {R : Type*} [CommRing R] (a b : R) :
    (a + b) ^ 5 = a ^ 5 + 5 * a ^ 4 * b + 10 * a ^ 3 * b ^ 2 + 10 * a ^ 2 * b ^ 3 + 5 * a * b ^ 4 + b ^ 5 := by ring

/-- Primer 2, korak 2: potence števila −2 so 1, −2, 4, −8, 16, −32; negativne so natanko lihe.
trditev: MAT-SS-4/binomski-izrek#primer2-korak2
besedilo: »Potence $b = -2$: $1$; $-2$; $4$; $-8$; $16$; $-32$ (liha potenca negativna).« -/
theorem primer2_korak2 : (List.range 6).map (fun k => (-2 : ℤ) ^ k) = [1, -2, 4, -8, 16, -32] ∧
    ∀ k : ℕ, (-2 : ℤ) ^ k < 0 ↔ Odd k := by
  refine ⟨by decide, fun k => ⟨fun h => ?_, fun h => h.pow_neg (by norm_num)⟩⟩
  by_contra hc
  exact absurd (Even.pow_nonneg (Nat.not_odd_iff_even.1 hc) (-2 : ℤ)) (not_le.2 h)

/-- Primer 2, korak 3: zmnožki koeficientov (5 nad k) s potencami (−2)ᵏ so 1, −10, 40, −80, 80, −32.
trditev: MAT-SS-4/binomski-izrek#primer2-korak3
besedilo: »Zmnožimo po vrsti: $5 \cdot (-2) = -10$, $10 \cdot 4 = 40$, $10 \cdot (-8) = -80$, $5 \cdot 16 = 80$.« -/
theorem primer2_korak3 : ((5 : ℤ) * (-2) = -10 ∧ (10 : ℤ) * 4 = 40 ∧ (10 : ℤ) * (-8) = -80 ∧ (5 : ℤ) * 16 = 80) ∧
    (List.range 6).map (fun k => (Nat.choose 5 k : ℤ) * (-2) ^ k) = [1, -10, 40, -80, 80, -32] := by decide

/-- Primer 2: (x−2)⁵ po korakih: koeficienti 1, 5, 10, 10, 5, 1, potence −2 so 1, −2, 4, −8, 16, −32, zmnožki
−10, 40, −80, 80; rezultat x⁵ − 10x⁴ + 40x³ − 80x² + 80x − 32.
trditev: MAT-SS-4/binomski-izrek#primer2
besedilo: »Odgovor: $(x-2)^5 = x^5 - 10x^4 + 40x^3 - 80x^2 + 80x - 32$.« -/
theorem primer2 {R : Type*} [CommRing R] (x : R) :
    (x - 2) ^ 5 = x ^ 5 - 10 * x ^ 4 + 40 * x ^ 3 - 80 * x ^ 2 + 80 * x - 32 := by
  calc (x - 2) ^ 5 = (x + (-2)) ^ 5 := by rw [sub_eq_add_neg]
    _ = 1 * x ^ 5 + 5 * x ^ 4 * (-2) + 10 * x ^ 3 * (-2) ^ 2 + 10 * x ^ 2 * (-2) ^ 3 +
          5 * x * (-2) ^ 4 + 1 * (-2) ^ 5 := by ring
    _ = x ^ 5 + 5 * x ^ 4 * (-2) + 10 * x ^ 3 * 4 + 10 * x ^ 2 * (-8) + 5 * x * 16 + (-32) := by ring
    _ = x ^ 5 + (5 * (-2)) * x ^ 4 + (10 * 4) * x ^ 3 + (10 * (-8)) * x ^ 2 + (5 * 16) * x - 32 := by ring
    _ = x ^ 5 - 10 * x ^ 4 + 40 * x ^ 3 - 80 * x ^ 2 + 80 * x - 32 := by ring

/-- Primer 2: potence b = −2 in zmnožki s koeficienti.
trditev: MAT-SS-4/binomski-izrek#primer2-potence
besedilo: »Potence $b = -2$: $1$; $-2$; $4$; $-8$; $16$; $-32$ (liha potenca negativna). 3. Zmnožimo po vrsti: $5 \cdot (-2) = -10$, $10 \cdot 4 = 40$, $10 \cdot (-8) = -80$, $5 \cdot 16 = 80$.« -/
theorem primer2_potence :
    ((-2 : ℤ) ^ 0, (-2 : ℤ) ^ 1, (-2 : ℤ) ^ 2, (-2 : ℤ) ^ 3, (-2 : ℤ) ^ 4, (-2 : ℤ) ^ 5) =
      (1, -2, 4, -8, 16, -32) ∧
    (5 : ℤ) * (-2) = -10 ∧ (10 : ℤ) * 4 = 40 ∧ (10 : ℤ) * (-8) = -80 ∧ (5 : ℤ) * 16 = 80 := by norm_num

/-- Primer 2, preizkus: pri x = 1 je (−1)⁵ = −1 in 1 − 10 + 40 − 80 + 80 − 32 = −1.
trditev: MAT-SS-4/binomski-izrek#primer2-preizkus
besedilo: »Preizkus: pri $x = 1$ je leva stran $(-1)^5 = -1$, desna pa $1 - 10 + 40 - 80 + 80 - 32 = -1$.« -/
theorem primer2_preizkus : ((1 : ℤ) - 2) ^ 5 = -1 ∧ (1 : ℤ) - 10 + 40 - 80 + 80 - 32 = -1 := by norm_num

/-- Primer 3, formula in korak 1: splošni člen razvoja (x² − 2/x)⁶ je
`C(6,k)·(x²)^(6−k)·(−2/x)^k = C(6,k)·(−2)^k·x^(12−3k)` (x ≠ 0, k ≤ 6).
trditev: MAT-SS-4/binomski-izrek#primer3-splosni
besedilo: »$T_{k+1} = \binom{6}{k}(x^2)^{6-k}\left(-\frac{2}{x}\right)^k = \binom{6}{k}(-2)^k x^{12-3k}$« -/
theorem primer3_splosni (x : ℝ) (hx : x ≠ 0) (k : ℕ) (hk : k ≤ 6) :
    (Nat.choose 6 k : ℝ) * (x ^ 2) ^ (6 - k) * (-2 / x) ^ k =
      (Nat.choose 6 k : ℝ) * (-2) ^ k * x ^ ((12 : ℤ) - 3 * k) := by
  have e : ((12 : ℤ) - 3 * k) = ((2 * (6 - k) : ℕ) : ℤ) - (k : ℤ) := by omega
  rw [e, zpow_sub₀ hx, zpow_natCast, zpow_natCast, ← pow_mul, div_pow]
  ring
/-- Predpostavke trditve `primer3_splosni` se dajo izpolniti. -/
example : (1 : ℝ) ≠ 0 ∧ (4 : ℕ) ≤ 6 := by norm_num
/-- Predpostavke trditve `primer3_splosni` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) ≠ 0 ∧ (4 : ℕ) ≤ 6 := by norm_num
  primer3_splosni (hx := w.1) (hk := w.2)

/-- Primer 3, korak 1: (x²)⁶⁻ᵏ = x¹²⁻²ᵏ in 1/xᵏ = x⁻ᵏ, skupaj x¹²⁻³ᵏ (x ≠ 0, k ≤ 6).
trditev: MAT-SS-4/binomski-izrek#primer3-korak1
besedilo: »Splošni člen poenostavimo: $(x^2)^{6-k} = x^{12-2k}$ in $\frac{1}{x^k} = x^{-k}$, skupaj $x^{12-3k}$.« -/
theorem primer3_korak1 (x : ℝ) (hx : x ≠ 0) (k : ℕ) (hk : k ≤ 6) : (x ^ 2) ^ (6 - k) = x ^ ((12 : ℤ) - 2 * k) ∧
    1 / x ^ k = x ^ (-(k : ℤ)) ∧ x ^ ((12 : ℤ) - 2 * k) * x ^ (-(k : ℤ)) = x ^ ((12 : ℤ) - 3 * k) := by
  refine ⟨?_, by rw [zpow_neg, zpow_natCast, one_div], by rw [← zpow_add₀ hx]; congr 1; ring⟩
  rw [← pow_mul, ← zpow_natCast]; congr 1; omega
/-- Predpostavke trditve `primer3_korak1` se dajo izpolniti (x = 2, k = 4). -/
example := primer3_korak1 2 two_ne_zero 4 (by norm_num)

/-- Primer 3, korak 2: 12 − 3k = 0 natanko pri k = 4; (k + 1)-ti člen je res neodvisen od x samo pri k = 4.
trditev: MAT-SS-4/binomski-izrek#primer3-korak2
besedilo: »Člen brez $x$ ima eksponent $0$: $12 - 3k = 0$, torej $k = 4$.« -/
theorem primer3_korak2 (k : ℕ) (hk : k ≤ 6) : ((12 : ℤ) - 3 * k = 0 ↔ k = 4) ∧
    ((∃ c : ℝ, ∀ x : ℝ, x ≠ 0 → T (x ^ 2) (-(2 / x)) 6 (k + 1) = c) ↔ k = 4) := by
  refine ⟨by omega, fun ⟨c, h⟩ => ?_, ?_⟩
  · have h1 := (h 1 one_ne_zero).trans (h 2 two_ne_zero).symm
    interval_cases k <;> first | rfl | (exfalso; norm_num [T, Nat.choose] at h1)
  · rintro rfl
    refine ⟨240, fun x hx => ?_⟩
    norm_num [T, show Nat.choose 6 4 = 15 by decide]; field_simp; norm_num
/-- Predpostavka trditve `primer3_korak2` se da izpolniti (k = 4). -/
example := primer3_korak2 4 (by norm_num)

/-- Primer 3, korak 3: T₅ = (6 nad 4)(−2)⁴ = 15·16 = 240 pri vsakem x ≠ 0; soda potenca neničelnega števila je pozitivna.
trditev: MAT-SS-4/binomski-izrek#primer3-korak3
besedilo: »$T_5 = \binom{6}{4}(-2)^4 = 15 \cdot 16 = 240$. Predznak je pozitiven, ker je potenca soda.« -/
theorem primer3_korak3 : (∀ x : ℝ, x ≠ 0 → T (x ^ 2) (-(2 / x)) 6 5 = (Nat.choose 6 4 : ℝ) * (-2) ^ 4) ∧
    (Nat.choose 6 4 : ℤ) * (-2) ^ 4 = 15 * 16 ∧ (15 : ℤ) * 16 = 240 ∧ Even 4 ∧ 0 < (-2 : ℤ) ^ 4 := by
  refine ⟨fun x hx => ?_, by decide, by norm_num, by decide, by norm_num⟩
  norm_num [T]; field_simp; norm_num
/-- Predpostavka trditve `primer3_korak3` se da izpolniti (x = 1). -/
example := primer3_korak3.1 1 one_ne_zero

/-- Primer 3, korak 4: 12 − 3k = 3 natanko pri k = 3; četrti člen je (6 nad 3)(−2)³x³ = 20·(−8)x³ = −160x³.
trditev: MAT-SS-4/binomski-izrek#primer3-korak4
besedilo: »Za $x^3$: $12 - 3k = 3$, torej $k = 3$ in koeficient $\binom{6}{3}(-2)^3 = 20 \cdot (-8) = -160$.« -/
theorem primer3_korak4 : (∀ k : ℕ, (12 : ℤ) - 3 * k = 3 ↔ k = 3) ∧
    (Nat.choose 6 3 : ℤ) * (-2) ^ 3 = 20 * (-8) ∧ (20 : ℤ) * (-8) = -160 ∧
    ∀ x : ℝ, x ≠ 0 → T (x ^ 2) (-(2 / x)) 6 4 = -160 * x ^ 3 := by
  refine ⟨fun k => by omega, by decide, by norm_num, fun x hx => ?_⟩
  norm_num [T, show Nat.choose 6 3 = 20 by decide]; field_simp; norm_num
/-- Predpostavka trditve `primer3_korak4` se da izpolniti (x = 1). -/
example := primer3_korak4.2.2.2 1 one_ne_zero

/-- Primer 3, korak 2 in 4: eksponent 12 − 3k je 0 natanko pri k = 4 in 3 natanko pri k = 3.
trditev: MAT-SS-4/binomski-izrek#primer3-eksponent
besedilo: »Člen brez $x$ ima eksponent $0$: $12 - 3k = 0$, torej $k = 4$. 3. $T_5 = \binom{6}{4}(-2)^4 = 15 \cdot 16 = 240$. Predznak je pozitiven, ker je potenca soda. 4. Za $x^3$: $12 - 3k = 3$, torej $k = 3$« -/
theorem primer3_eksponent (k : ℕ) : ((12 : ℤ) - 3 * k = 0 ↔ k = 4) ∧ ((12 : ℤ) - 3 * k = 3 ↔ k = 3) := by
  constructor <;> constructor <;> intro h <;> omega

/-- Primer 3, korak 3 in 4: `T₅ = C(6,4)·(−2)⁴ = 15·16 = 240`, koeficient pri x³ je `C(6,3)·(−2)³ = 20·(−8) = −160`.
trditev: MAT-SS-4/binomski-izrek#primer3
besedilo: »$T_5 = \binom{6}{4}(-2)^4 = 15 \cdot 16 = 240$. Predznak je pozitiven, ker je potenca soda. 4. Za $x^3$: $12 - 3k = 3$, torej $k = 3$ in koeficient $\binom{6}{3}(-2)^3 = 20 \cdot (-8) = -160$.« -/
theorem primer3 :
    (Nat.choose 6 4 : ℤ) * (-2) ^ 4 = 15 * 16 ∧ (15 : ℤ) * 16 = 240 ∧
    (Nat.choose 6 3 : ℤ) * (-2) ^ 3 = 20 * (-8) ∧ (20 : ℤ) * (-8) = -160 := by decide

/-- Primer 3 (RAČUN): celoten razvoj
(x² − 2/x)⁶ = x¹² − 12x⁹ + 60x⁶ − 160x³ + 240 − 192/x³ + 64/x⁶ (x ≠ 0); člen brez x je 240.
trditev: MAT-SS-4/binomski-izrek#primer3-razvoj
besedilo: »Odgovor: člen brez $x$ je peti člen, $240$; koeficient pri $x^3$ je $-160$.« -/
theorem primer3_razvoj (x : ℝ) (hx : x ≠ 0) :
    (x ^ 2 - 2 / x) ^ 6 =
      x ^ 12 - 12 * x ^ 9 + 60 * x ^ 6 - 160 * x ^ 3 + 240 - 192 / x ^ 3 + 64 / x ^ 6 := by
  field_simp
  ring
/-- Predpostavka trditve `primer3_razvoj` se da izpolniti. -/
example : (1 : ℝ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `primer3_razvoj` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) ≠ 0 := one_ne_zero
  primer3_razvoj (hx := w)

/-- Primer 4, obrazec: (k + 1)-ti člen (2x − 1)⁵ je (5 nad k)(2x)⁵⁻ᵏ(−1)ᵏ, vsota šestih členov je (2x − 1)⁵.
trditev: MAT-SS-4/binomski-izrek#primer4-obrazec
besedilo: »$T_{k+1} = \binom{5}{k}(2x)^{5-k}(-1)^k$« -/
theorem primer4_obrazec {R : Type*} [CommRing R] (x : R) :
    (∀ k, T (2 * x) (-1) 5 (k + 1) = (Nat.choose 5 k : R) * (2 * x) ^ (5 - k) * (-1) ^ k) ∧
    (2 * x - 1) ^ 5 = ∑ j ∈ Icc 1 6, T (2 * x) (-1) 5 j :=
  ⟨fun k => rfl, by rw [sub_eq_add_neg, (splosni_clen _ _ 5).2]⟩

/-- Primer 4, korak 1: potenca x⁵⁻ᵏ iz (2x)⁵⁻ᵏ je x³ natanko pri k = 2; ta (tretji) člen je 10·(2x)³·(−1)² = 80x³.
trditev: MAT-SS-4/binomski-izrek#primer4-korak1
besedilo: »Potenca $x^3$ pride iz $(2x)^{3}$, zato $5 - k = 3$ in $k = 2$.« -/
theorem primer4_korak1 {R : Type*} [CommRing R] (x : R) : (∀ k : ℕ, k ≤ 5 → (5 - k = 3 ↔ k = 2)) ∧
    T (2 * x) (-1) 5 3 = 10 * (2 * x) ^ 3 * (-1) ^ 2 ∧ 10 * (2 * x) ^ 3 * (-1) ^ 2 = 80 * x ^ 3 := by
  refine ⟨fun k hk => by omega, ?_, by ring⟩
  rw [T, show Nat.choose 5 (3 - 1) = 10 by decide]; norm_num
/-- Predpostavka trditve `primer4_korak1` se da izpolniti (k = 2). -/
example := (primer4_korak1 (1 : ℤ)).1 2 (by norm_num)

/-- Primer 4: koeficient pri x³ v (2x−1)⁵: k = 2 (5 − k = 3), `C(5,2)·2³·(−1)² = 10·8·1 = 80`; (2x)³ = 8x³.
trditev: MAT-SS-4/binomski-izrek#primer4
besedilo: »$\binom{5}{2} \cdot 8 \cdot 1 = 10 \cdot 8 = 80$. Predznak je pozitiven, ker je $(-1)^2 = 1$.« -/
theorem primer4 :
    (∀ k : ℕ, 5 - k = 3 ∧ k ≤ 5 ↔ k = 2) ∧
    (Nat.choose 5 2 : ℤ) * 2 ^ 3 * (-1) ^ 2 = 10 * 8 * 1 ∧ (10 : ℤ) * 8 * 1 = 80 := by
  refine ⟨fun k => by omega, by decide, by norm_num⟩

/-- Primer 4: (2x)³ = 8x³ in celoten razvoj (2x−1)⁵ = 32x⁵ − 80x⁴ + 80x³ − 40x² + 10x − 1 (koeficient pri x³ je 80).
trditev: MAT-SS-4/binomski-izrek#primer4-razvoj
besedilo: »V koeficient gre cela potenca $(2x)^3 = 8x^3$, ne le $x^3$.« -/
theorem primer4_razvoj {R : Type*} [CommRing R] (x : R) :
    (2 * x) ^ 3 = 8 * x ^ 3 ∧
    (2 * x - 1) ^ 5 = 32 * x ^ 5 - 80 * x ^ 4 + 80 * x ^ 3 - 40 * x ^ 2 + 10 * x - 1 := by
  constructor <;> ring

/-! ## Pogoste napake -/

/-- Pogoste napake: (a+b)³ = a³ + b³ ne velja (pri a = b = 1 je 8 ≠ 2).
trditev: MAT-SS-4/binomski-izrek#potenca-se-ne-razdeli
besedilo: »Zapis $(a+b)^3 = a^3 + b^3$ je napačen« -/
theorem potenca_se_ne_razdeli : ¬ ∀ a b : ℤ, (a + b) ^ 3 = a ^ 3 + b ^ 3 := by
  intro h; have := h 1 1; norm_num at this

/-- Pogoste napake: pri (2x−1)⁵ napačni »2x³« da 10·2 = 20 namesto 80.
trditev: MAT-SS-4/binomski-izrek#napaka-2x3
besedilo: »Pri $(2x-1)^5$ nekdo vzame $(2x)^3$ kot $2x^3$ in dobi $20$ namesto $80$.« -/
theorem napaka_2x3 : (Nat.choose 5 2 : ℤ) * 2 = 20 ∧ (20 : ℤ) ≠ 80 := by decide

/-- Pogoste napake: 1, 4, 6, 4, 1 je vrstica 4 in ne vrstica 5; člen z (n nad k) je (k + 1)-ti: v primeru 3 je člen brez x
(240) peti, k pa 4.
trditev: MAT-SS-4/binomski-izrek#napacna-vrstica
besedilo: »Vrstica $1, 4, 6, 4, 1$ je vrstica $4$, ne $5$, ker štejemo od $0$. Člen z $\binom{n}{k}$ je $(k+1)$-ti: člen brez $x$ v primeru 3 je peti, čeprav je $k = 4$.« -/
theorem napacna_vrstica : (List.range 5).map (Nat.choose 4) = [1, 4, 6, 4, 1] ∧
    (List.range 6).map (Nat.choose 5) ≠ [1, 4, 6, 4, 1] ∧
    (∀ (a b : ℝ) (n k : ℕ), T a b n (k + 1) = (Nat.choose n k : ℝ) * a ^ (n - k) * b ^ k) ∧
    ∀ x : ℝ, x ≠ 0 → T (x ^ 2) (-(2 / x)) 6 (4 + 1) = 240 := by
  refine ⟨by decide, by decide, fun a b n k => rfl, fun x hx => ?_⟩
  rw [primer3_korak3.1 x hx, show Nat.choose 6 4 = 15 by decide]; norm_num
/-- Predpostavka trditve `napacna_vrstica` se da izpolniti (x = 1). -/
example := napacna_vrstica.2.2.2 1 one_ne_zero

/-- Pogoste napake in »Preveri se«: pri (x+3)⁵ je koeficient pri x³ `C(5,2)·3² = 10·9 = 90`, ne 10;
celoten razvoj (x+3)⁵ = x⁵ + 15x⁴ + 90x³ + 270x² + 405x + 243.
trditev: MAT-SS-4/binomski-izrek#koeficient-x-plus-3
besedilo: »Pri $(x+3)^5$ koeficient pri $x^3$ ni $\binom{5}{2} = 10$, ampak $10 \cdot 3^2 = 90$: zraven gre potenca drugega člena.« -/
theorem koeficient_x_plus_3 {R : Type*} [CommRing R] (x : R) :
    (Nat.choose 5 2 : ℤ) * 3 ^ 2 = 10 * 9 ∧ (10 : ℤ) * 9 = 90 ∧
    (x + 3) ^ 5 = x ^ 5 + 15 * x ^ 4 + 90 * x ^ 3 + 270 * x ^ 2 + 405 * x + 243 := by
  refine ⟨by decide, by norm_num, by ring⟩

/-! ## Za maturo -/

/-- Naloga 1, korak 1: (1+√2)⁴ = 1 + 4√2 + 6(√2)² + 4(√2)³ + (√2)⁴ s koeficienti vrstice 4.
trditev: MAT-SS-4/binomski-izrek#naloga1-razvoj
besedilo: »Koeficienti iz vrstice $4$ Pascalovega trikotnika so $1, 4, 6, 4, 1$, zato je $(1+\sqrt{2})^4 = 1 + 4\sqrt{2} + 6(\sqrt{2})^2 + 4(\sqrt{2})^3 + (\sqrt{2})^4$.« -/
theorem naloga1_razvoj : (List.range 5).map (Nat.choose 4) = [1, 4, 6, 4, 1] ∧
    (1 + √2) ^ 4 = 1 + 4 * √2 + 6 * √2 ^ 2 + 4 * √2 ^ 3 + √2 ^ 4 := ⟨by decide, by ring⟩

/-- Naloga 1, korak 2: (√2)² = 2, (√2)³ = 2√2, (√2)⁴ = 4, zato je razvoj 1 + 4√2 + 12 + 8√2 + 4.
trditev: MAT-SS-4/binomski-izrek#naloga1-potence
besedilo: »Potence: $(\sqrt{2})^2 = 2$, $(\sqrt{2})^3 = 2\sqrt{2}$, $(\sqrt{2})^4 = 4$, zato dobimo $1 + 4\sqrt{2} + 12 + 8\sqrt{2} + 4$.« -/
theorem naloga1_potence : √2 ^ 2 = 2 ∧ √2 ^ 3 = 2 * √2 ∧ √2 ^ 4 = 4 ∧
    (1 + √2) ^ 4 = 1 + 4 * √2 + 12 + 8 * √2 + 4 := by
  have h2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h3 : √2 ^ 3 = 2 * √2 := by rw [pow_succ, h2]
  have h4 : √2 ^ 4 = 4 := by rw [show √2 ^ 4 = (√2 ^ 2) ^ 2 by ring, h2]; norm_num
  exact ⟨h2, h3, h4, by rw [naloga1_razvoj.2, h2, h3, h4]; ring⟩

/-- Naloga 1: (1+√2)⁴ = 1 + 4√2 + 6(√2)² + 4(√2)³ + (√2)⁴ = 1 + 4√2 + 12 + 8√2 + 4 = 17 + 12√2.
trditev: MAT-SS-4/binomski-izrek#naloga1
besedilo: »Odgovor: $(1+\sqrt{2})^4 = 17 + 12\sqrt{2}$.« -/
theorem naloga1 : (1 + Real.sqrt 2) ^ 4 = 17 + 12 * Real.sqrt 2 := by
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  calc (1 + Real.sqrt 2) ^ 4
      = 1 + 4 * Real.sqrt 2 + 6 * Real.sqrt 2 ^ 2 + 4 * Real.sqrt 2 ^ 3 + Real.sqrt 2 ^ 4 := by ring
    _ = 1 + 4 * Real.sqrt 2 + 12 + 8 * Real.sqrt 2 + 4 := by
        rw [show Real.sqrt 2 ^ 3 = Real.sqrt 2 ^ 2 * Real.sqrt 2 by ring,
          show Real.sqrt 2 ^ 4 = (Real.sqrt 2 ^ 2) ^ 2 by ring, s2]; ring
    _ = 17 + 12 * Real.sqrt 2 := by ring

/-- Naloga 2 a), korak 1: splošni člen (1+2x)ⁿ je `C(n,k)·1^(n−k)·(2x)^k = C(n,k)·2^k·x^k`.
trditev: MAT-SS-4/binomski-izrek#naloga2-splosni
besedilo: »a) Splošni člen je $T_{k+1} = \binom{n}{k} \cdot 1^{n-k} \cdot (2x)^k = \binom{n}{k} 2^k x^k$.« -/
theorem naloga2_splosni {R : Type*} [CommRing R] (x : R) (n k : ℕ) :
    (Nat.choose n k : R) * 1 ^ (n - k) * (2 * x) ^ k = (Nat.choose n k : R) * 2 ^ k * x ^ k := by ring

/-- Koeficient polinoma (1 + 2x)ⁿ pri xᵏ je (n nad k)·2ᵏ.
pomozno -/
theorem koef_1_2x (n k : ℕ) : ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ n).coeff k = Nat.choose n k * 2 ^ k := by
  have h : (1 + 2 * Polynomial.X : Polynomial ℤ) ^ n = ((1 + Polynomial.X) ^ n).comp (Polynomial.C 2 * Polynomial.X) := by
    simp
  rw [h, Polynomial.comp_C_mul_X_coeff, Polynomial.coeff_one_add_X_pow]

/-- Naloga 2 a), korak 2 in 3 (RAČUN `resi`): 4·n(n−1)/2 = 112 ⇔ n(n−1) = 56 ⇔ n² − n − 56 = 0
⇔ (n−8)(n+7) = 0 ⇔ n = −7 ali n = 8 (realna rešitev).
trditev: MAT-SS-4/binomski-izrek#naloga2-enacba
besedilo: »a) Iz $4 \cdot \frac{n(n-1)}{2} = 112$ dobimo $n(n-1) = 56$ oziroma $n^2 - n - 56 = 0$, torej $(n-8)(n+7) = 0$. 3. a) Rešitev $n = -7$ ni naravno število, zato je $n = 8$.« -/
theorem naloga2_enacba (n : ℝ) : 4 * n * (n - 1) / 2 = 112 ↔ n = -7 ∨ n = 8 := by
  calc 4 * n * (n - 1) / 2 = 112 ↔ n * (n - 1) = 56 := by
        constructor <;> intro h
        · linear_combination h / 2
        · linear_combination 2 * h
    _ ↔ n ^ 2 - n - 56 = 0 := by constructor <;> intro h <;> linear_combination h
    _ ↔ (n - 8) * (n + 7) = 0 := by constructor <;> intro h <;> linear_combination h
    _ ↔ n = 8 ∨ n = -7 := by rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
    _ ↔ n = -7 ∨ n = 8 := or_comm

/-- Naloga 2 a), korak 2: 4·n(n − 1)/2 = 112 ⇔ n(n − 1) = 56 ⇔ n² − n − 56 = 0 ⇔ (n − 8)(n + 7) = 0.
trditev: MAT-SS-4/binomski-izrek#naloga2-a-korak2
besedilo: »a) Iz $4 \cdot \frac{n(n-1)}{2} = 112$ dobimo $n(n-1) = 56$ oziroma $n^2 - n - 56 = 0$, torej $(n-8)(n+7) = 0$.« -/
theorem naloga2_a_korak2 (n : ℝ) : (4 * (n * (n - 1) / 2) = 112 ↔ n * (n - 1) = 56) ∧
    (n * (n - 1) = 56 ↔ n ^ 2 - n - 56 = 0) ∧ (n ^ 2 - n - 56 = 0 ↔ (n - 8) * (n + 7) = 0) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Naloga 2 a), korak 3: med naravnimi števili je koeficient `C(n,2)·2² = 112` natanko pri n = 8.
trditev: MAT-SS-4/binomski-izrek#naloga2-a
besedilo: »a) Rešitev $n = -7$ ni naravno število, zato je $n = 8$.« -/
theorem naloga2_a (n : ℕ) : Nat.choose n 2 * 2 ^ 2 = 112 ↔ n = 8 := by
  constructor
  · intro h
    have hn : n < 10 := by
      by_contra h'
      have h1 := Nat.choose_le_choose 2 (not_lt.mp h')
      have h2 : Nat.choose 10 2 = 45 := by decide
      omega
    interval_cases n <;> first | rfl | (revert h; decide)
  · rintro rfl; decide

/-- Naloga 2 b): razvoj (1+2x)⁸ ima 9 členov, srednji je peti (k = 4):
`T₅ = C(8,4)·(2x)⁴ = 70·16x⁴ = 1120x⁴`.
trditev: MAT-SS-4/binomski-izrek#naloga2-b
besedilo: »b) Razvoj ima $n + 1 = 9$ členov; srednji je peti člen, torej $k = 4$. 5. b) $T_5 = \binom{8}{4}(2x)^4 = 70 \cdot 16x^4 = 1120x^4$« -/
theorem naloga2_b {R : Type*} [CommRing R] (x : R) :
    8 + 1 = 9 ∧ (Nat.choose 8 4 : R) * 1 ^ 4 * (2 * x) ^ 4 = 70 * (16 * x ^ 4) ∧
    (70 : R) * (16 * x ^ 4) = 1120 * x ^ 4 := by
  refine ⟨rfl, ?_, by ring⟩
  rw [show Nat.choose 8 4 = 70 by decide]; push_cast; ring

/-- Naloga 2 c): vsota koeficientov je (1 + 2·1)⁸ = 3⁸ = 6561, tj. `Σ C(8,k)·2^k = 6561`.
trditev: MAT-SS-4/binomski-izrek#naloga2-c
besedilo: »c) Vsoto koeficientov dobimo, če vstavimo $x = 1$: $(1 + 2 \cdot 1)^8 = 3^8 = 6561$.« -/
theorem naloga2_c : ((1 : ℤ) + 2 * 1) ^ 8 = 3 ^ 8 ∧ (3 : ℤ) ^ 8 = 6561 ∧
    ∑ k ∈ range 9, (Nat.choose 8 k : ℤ) * 2 ^ k = 6561 := by
  refine ⟨by norm_num, by norm_num, by decide⟩

/-- Naloga 2 b), korak 4: razvoj (1 + 2x)⁸ ima 8 + 1 = 9 členov (x⁰, …, x⁸); srednji je peti (pred njim 4 členi, za njim 4),
torej člen s k = 4.
trditev: MAT-SS-4/binomski-izrek#naloga2-b-srednji
besedilo: »b) Razvoj ima $n + 1 = 9$ členov; srednji je peti člen, torej $k = 4$.« -/
theorem naloga2_b_srednji : ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ 8).support = range 9 ∧ #(range 9) = 8 + 1 ∧ 8 + 1 = 9 ∧
    #{k ∈ range 9 | k < 4} = #{k ∈ range 9 | 4 < k} ∧ (4 + 1 = 5) := by
  refine ⟨?_, by decide, rfl, by decide, rfl⟩
  ext k
  rw [Polynomial.mem_support_iff, koef_1_2x, mem_range]
  constructor
  · intro h
    by_contra hc
    exact h (by rw [Nat.choose_eq_zero_of_lt (by omega)]; simp)
  · intro h
    have := Nat.choose_pos (show k ≤ 8 by omega)
    positivity

/-- Naloga 2, odgovor: a) koeficient (1 + 2x)ⁿ pri x² je 112 natanko pri n = 8; b) razvoj (1 + 2x)⁸ ima 9 členov, srednji
(pri x⁴) je 1120x⁴; c) vsota vseh koeficientov je 6561.
trditev: MAT-SS-4/binomski-izrek#naloga2-odgovor
besedilo: »Odgovor: a) $n = 8$, b) razvoj ima $9$ členov, srednji člen je $1120x^4$, c) vsota koeficientov je $6561$.« -/
theorem naloga2_odgovor : (∀ n, ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ n).coeff 2 = 112 ↔ n = 8) ∧
    #((1 + 2 * Polynomial.X : Polynomial ℤ) ^ 8).support = 9 ∧
    ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ 8).coeff 4 = 1120 ∧
    ∑ k ∈ ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ 8).support, ((1 + 2 * Polynomial.X : Polynomial ℤ) ^ 8).coeff k = 6561 := by
  refine ⟨fun n => ?_, by rw [naloga2_b_srednji.1]; decide, by rw [koef_1_2x]; decide, ?_⟩
  · rw [koef_1_2x, ← naloga2_a]; norm_cast
  · rw [naloga2_b_srednji.1, sum_congr rfl fun k _ => koef_1_2x 8 k]; decide

/-- Naloga 2 (RAČUN): `8!/(2!·6!)·2² = 112`, `8!/(4!·4!)·2⁴ = 1120`.
trditev: MAT-SS-4/binomski-izrek#naloga2-racun
besedilo: »b) $T_5 = \binom{8}{4}(2x)^4 = 70 \cdot 16x^4 = 1120x^4$.« -/
theorem naloga2_racun : Nat.factorial 8 / (Nat.factorial 2 * Nat.factorial 6) * 2 ^ 2 = 112 ∧
    Nat.factorial 8 / (Nat.factorial 4 * Nat.factorial 4) * 2 ^ 4 = 1120 := by decide

/-- Ustno vprašanje 3: pri a = b = 1 binomski izrek da `C(n,0) + … + C(n,n) = (1+1)ⁿ = 2ⁿ`.
trditev: MAT-SS-4/binomski-izrek#ustno3
besedilo: »Če v binomski izrek vstavimo $a = b = 1$, dobimo $\binom{n}{0} + \binom{n}{1} + \dots + \binom{n}{n} = (1+1)^n = 2^n$.« -/
theorem ustno3 (n : ℕ) : ∑ k ∈ range (n + 1), (Nat.choose n k : ℤ) = (1 + 1) ^ n ∧ ((1 : ℤ) + 1) ^ n = 2 ^ n := by
  refine ⟨?_, by norm_num⟩
  rw [binomski_izrek]; simp

/-! ## Drugače: iz vsakdanjega življenja -/

/-- Vlaki: 2⁵ = 32 = 1 + 5 + 10 + 10 + 5 + 1, natanko 2 ekspresna vlaka: `C(5,2) = 10`.
trditev: MAT-SS-4/binomski-izrek#vlaki
besedilo: »Vseh kombinacij je $2^5 = 32$, kar je vsota vrstice $5$: $1 + 5 + 10 + 10 + 5 + 1$. Natanko $2$ ekspresna vlaka izbereš na $\binom{5}{2} = 10$ načinov.« -/
theorem vlaki : (2 : ℕ) ^ 5 = 32 ∧ 1 + 5 + 10 + 10 + 5 + 1 = 32 ∧ Nat.choose 5 2 = 10 := by decide

/-- 11² = 121, 11³ = 1331, 11⁴ = 14641 = (10+1)⁴ = 1·10⁴ + 4·10³ + 6·10² + 4·10 + 1; pri 11⁵ je
1·10⁵ + 5·10⁴ + 10·10³ + 10·10² + 5·10 + 1 = 161051.
trditev: MAT-SS-4/binomski-izrek#enajst
besedilo: »$11^2 = 121$, $11^3 = 1331$ in $11^4 = 14641$. To so vrstice Pascalovega trikotnika, ker je $11 = 10 + 1$ in je $(10+1)^4 = 1 \cdot 10^4 + 4 \cdot 10^3 + 6 \cdot 10^2 + 4 \cdot 10 + 1$. Pri $11^5$ se zatakne, ker je v vrstici $5$ dvomestno število $10$ in se njegova enica prenese na sosednje mesto.« -/
theorem enajst :
    (11 : ℕ) ^ 2 = 121 ∧ (11 : ℕ) ^ 3 = 1331 ∧ (11 : ℕ) ^ 4 = 14641 ∧
    (10 + 1 : ℕ) ^ 4 = 1 * 10 ^ 4 + 4 * 10 ^ 3 + 6 * 10 ^ 2 + 4 * 10 + 1 ∧
    (11 : ℕ) ^ 5 = 1 * 10 ^ 5 + 5 * 10 ^ 4 + 10 * 10 ^ 3 + 10 * 10 ^ 2 + 5 * 10 + 1 ∧
    (11 : ℕ) ^ 5 = 161051 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 1: do C (2 vzhodno, 2 severno) vodi `C(4,2) = 6` najkrajših poti.
trditev: MAT-SS-4/binomski-izrek#kviz1
besedilo: »Pot do $C$ ima $4$ korake, od tega $2$ severna: $\binom{4}{2} = 6$.« -/
theorem kviz1 : #((range 4).powersetCard 2) = 6 := by rw [card_powersetCard, card_range]; rfl

/-- Preveri se 2: splošni člen (x + 1/x²)⁹ je `C(9,k)·x^(9−k)·(1/x²)^k = C(9,k)·x^(9−3k)`; eksponent 0 da
k = 3 in člen `C(9,3) = 9!/(3!·6!) = 84`.
trditev: MAT-SS-4/binomski-izrek#kviz2
besedilo: »Najprej splošni člen, nato skupni eksponent $x$, iz pogoja »eksponent $0$« dobiš $k$ in šele na koncu število $\binom{9}{3} = 84$.« -/
theorem kviz2 (x : ℝ) (hx : x ≠ 0) (k : ℕ) (hk : k ≤ 9) :
    (Nat.choose 9 k : ℝ) * x ^ (9 - k) * (1 / x ^ 2) ^ k = (Nat.choose 9 k : ℝ) * x ^ ((9 : ℤ) - 3 * k) ∧
    ((9 : ℤ) - 3 * k = 0 ↔ k = 3) ∧ Nat.choose 9 3 = 84 ∧
    Nat.factorial 9 / (Nat.factorial 3 * Nat.factorial 6) = 84 := by
  refine ⟨?_, by omega, by decide, by decide⟩
  have e : ((9 : ℤ) - 3 * k) = ((9 - k : ℕ) : ℤ) - ((2 * k : ℕ) : ℤ) := by omega
  rw [e, zpow_sub₀ hx, zpow_natCast, zpow_natCast, div_pow, one_pow, ← pow_mul]
  ring
/-- Predpostavke trditve `kviz2` se dajo izpolniti. -/
example : (1 : ℝ) ≠ 0 ∧ (3 : ℕ) ≤ 9 := by norm_num
/-- Predpostavke trditve `kviz2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) ≠ 0 ∧ (3 : ℕ) ≤ 9 := by norm_num
  kviz2 (hx := w.1) (hk := w.2)

/-- Preveri se 3: (a−b)⁶ = a⁶ − 6a⁵b + 15a⁴b² − 20a³b³ + 15a²b⁴ − 6ab⁵ + b⁶ (predznaki se izmenjujejo).
trditev: MAT-SS-4/binomski-izrek#kviz3
besedilo: »$(a-b)^6 = a^6 - 6a^5b + 15a^4b^2 - 20a^3b^3 + 15a^2b^4 - 6ab^5 + b^6$: predznaki se izmenjujejo.« -/
theorem kviz3 {R : Type*} [CommRing R] (a b : R) :
    (a - b) ^ 6 = a ^ 6 - 6 * a ^ 5 * b + 15 * a ^ 4 * b ^ 2 - 20 * a ^ 3 * b ^ 3 + 15 * a ^ 2 * b ^ 4 -
      6 * a * b ^ 5 + b ^ 6 := by ring

/-- Preveri se 3: zadnji člen (−b)⁶ = b⁶ ostane enak; v (a − b)⁶ = Σ C(6,k)a⁶⁻ᵏ(−b)ᵏ so členi z liho potenco b nasprotni istoležnim
členom v (a + b)⁶, členi s sodo potenco pa enaki.
trditev: MAT-SS-4/binomski-izrek#kviz3-zadnji
besedilo: »Zadnji člen je $(-b)^6 = b^6$, torej ostane enak. Predznak spremenijo členi z liho potenco $b$.« -/
theorem kviz3_zadnji {R : Type*} [CommRing R] (a b : R) : (-b) ^ 6 = b ^ 6 ∧
    (a - b) ^ 6 = ∑ k ∈ range (6 + 1), (Nat.choose 6 k : R) * a ^ (6 - k) * (-b) ^ k ∧
    (a + b) ^ 6 = ∑ k ∈ range (6 + 1), (Nat.choose 6 k : R) * a ^ (6 - k) * b ^ k ∧
    (∀ k, Odd k → (Nat.choose 6 k : R) * a ^ (6 - k) * (-b) ^ k = -((Nat.choose 6 k : R) * a ^ (6 - k) * b ^ k)) ∧
    ∀ k, Even k → (Nat.choose 6 k : R) * a ^ (6 - k) * (-b) ^ k = (Nat.choose 6 k : R) * a ^ (6 - k) * b ^ k :=
  ⟨by ring, by rw [sub_eq_add_neg, binomski_izrek], binomski_izrek a b 6, fun k hk => by rw [hk.neg_pow]; ring,
    fun k hk => by rw [hk.neg_pow]⟩
/-- Predpostavke trditve `kviz3_zadnji` se dajo izpolniti (k = 1 in k = 2). -/
example := And.intro ((kviz3_zadnji (1 : ℤ) 2).2.2.2.1 1 (by decide)) ((kviz3_zadnji (1 : ℤ) 2).2.2.2.2 2 (by decide))

/-- Preveri se 3, prvi napačni odgovor: pri sodi potenci je (−b)ᵏ = bᵏ, zato so členi z b⁰, b², b⁴, b⁶ v (a−b)⁶ enaki kot v (a+b)⁶.
trditev: MAT-SS-4/binomski-izrek#kviz3-sodi
besedilo: »Pri sodi potenci minus izgine, $(-b)^2 = b^2$, zato členi z $b^0$, $b^2$, $b^4$, $b^6$ ostanejo enaki.« -/
theorem kviz3_sodi {R : Type*} [CommRing R] (a b : R) : (∀ k, Even k → (-b) ^ k = b ^ k) ∧ (-b) ^ 2 = b ^ 2 ∧
    ∀ k ∈ ({0, 2, 4, 6} : Finset ℕ),
      (Nat.choose 6 k : R) * a ^ (6 - k) * (-b) ^ k = (Nat.choose 6 k : R) * a ^ (6 - k) * b ^ k := by
  refine ⟨fun k hk => hk.neg_pow b, by ring, fun k hk => (kviz3_zadnji a b).2.2.2.2 k ?_⟩
  revert k; decide
example := And.intro ((kviz3_sodi (1 : ℤ) 2).1 2 (by decide)) ((kviz3_sodi (1 : ℤ) 2).2.2 4 (by decide))

/-- Koeficient polinoma (x + 3)⁵ pri x³ je 90.
pomozno -/
theorem koef_x_3 : ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 3 = 90 := by
  rw [show (3 : Polynomial ℤ) = Polynomial.C 3 from rfl, Polynomial.coeff_X_add_C_pow]; decide

/-- Preveri se 4: 10 = (5 nad 2) ni koeficient pri x³; ta vsebuje še faktor 3² = 9 in je 90.
trditev: MAT-SS-4/binomski-izrek#kviz4-10
besedilo: »To je samo $\binom{5}{2}$. Koeficient vsebuje še $3^2 = 9$.« -/
theorem kviz4_10 : Nat.choose 5 2 = 10 ∧ 3 ^ 2 = 9 ∧
    ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 3 = Nat.choose 5 2 * 3 ^ 2 ∧
    ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 3 ≠ 10 := by
  rw [koef_x_3]; decide

/-- Preveri se 4: 270 = (5 nad 3)·3³ dobimo pri k = 3; to je koeficient pri x², pri x³ pa je potenca drugega člena 5 − 3 = 2.
trditev: MAT-SS-4/binomski-izrek#kviz4-270
besedilo: »Vzel si $k = 3$. Pri $x^3$ je potenca drugega člena $5 - 3 = 2$.« -/
theorem kviz4_270 : Nat.choose 5 3 * 3 ^ 3 = 270 ∧ ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 2 = 270 ∧ 5 - 3 = 2 ∧
    ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 3 = Nat.choose 5 3 * 3 ^ 2 ∧
    ((Polynomial.X + 3 : Polynomial ℤ) ^ 5).coeff 3 ≠ 270 := by
  refine ⟨by decide, ?_, rfl, by rw [koef_x_3]; decide, by rw [koef_x_3]; decide⟩
  rw [show (3 : Polynomial ℤ) = Polynomial.C 3 from rfl, Polynomial.coeff_X_add_C_pow]; decide

/-- Preveri se 4: koeficient pri x³ v (x+3)⁵: 5 − k = 3 da k = 2, `C(5,2)·3² = 90`; napačni odgovori:
10 = C(5,2), 30 = C(5,2)·3, 270 = C(5,3)·3³.
trditev: MAT-SS-4/binomski-izrek#kviz4
besedilo: »$x^3$ pomeni $5 - k = 3$, torej $k = 2$: $\binom{5}{2} \cdot 3^2 = 10 \cdot 9 = 90$.« -/
theorem kviz4 : (Nat.choose 5 2 : ℤ) * 3 ^ 2 = 90 ∧ (Nat.choose 5 2 : ℤ) * 3 = 30 ∧
    (Nat.choose 5 3 : ℤ) * 3 ^ 3 = 270 := by decide

/-- Preveri se 5: splošni člen (2x − 1/x)⁶ je `C(6,k)·(2x)^(6−k)·(−1/x)^k = C(6,k)·2^(6−k)·(−1)^k·x^(6−2k)`;
6 − 2k = 0 da k = 3, člen `20·8·(−1) = −160`.
trditev: MAT-SS-4/binomski-izrek#kviz5
besedilo: »Splošni člen $\binom{6}{k}2^{6-k}(-1)^k x^{6-2k}$; $6 - 2k = 0$ da $k = 3$, člen pa je $20 \cdot 8 \cdot (-1) = -160$.« -/
theorem kviz5 (x : ℝ) (hx : x ≠ 0) (k : ℕ) (hk : k ≤ 6) :
    (Nat.choose 6 k : ℝ) * (2 * x) ^ (6 - k) * (-1 / x) ^ k =
      (Nat.choose 6 k : ℝ) * 2 ^ (6 - k) * (-1) ^ k * x ^ ((6 : ℤ) - 2 * k) ∧
    ((6 : ℤ) - 2 * k = 0 ↔ k = 3) ∧
    (Nat.choose 6 3 : ℤ) * 2 ^ 3 * (-1) ^ 3 = 20 * 8 * (-1) ∧ (20 : ℤ) * 8 * (-1) = -160 := by
  refine ⟨?_, by omega, by decide, by norm_num⟩
  have e : ((6 : ℤ) - 2 * k) = ((6 - k : ℕ) : ℤ) - (k : ℤ) := by omega
  rw [e, zpow_sub₀ hx, zpow_natCast, zpow_natCast, div_pow, mul_pow]
  ring
/-- Predpostavke trditve `kviz5` se dajo izpolniti. -/
example : (1 : ℝ) ≠ 0 ∧ (3 : ℕ) ≤ 6 := by norm_num
/-- Predpostavke trditve `kviz5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) ≠ 0 ∧ (3 : ℕ) ≤ 6 := by norm_num
  kviz5 (hx := w.1) (hk := w.2)

/-- Preveri se 5: celoten razvoj (2x − 1/x)⁶ = 64x⁶ − 192x⁴ + 240x² − 160 + 60/x² − 12/x⁴ + 1/x⁶ (x ≠ 0).
pomozno – celotnega razvoja razlaga kviza ne zapiše (le splošni člen in člen brez x) -/
theorem kviz5_razvoj (x : ℝ) (hx : x ≠ 0) :
    (2 * x - 1 / x) ^ 6 = 64 * x ^ 6 - 192 * x ^ 4 + 240 * x ^ 2 - 160 + 60 / x ^ 2 - 12 / x ^ 4 + 1 / x ^ 6 := by
  field_simp
  ring
/-- Predpostavka trditve `kviz5_razvoj` se da izpolniti. -/
example : (1 : ℝ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `kviz5_razvoj` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) ≠ 0 := one_ne_zero
  kviz5_razvoj (hx := w)

/-- RAČUN: `10·2³·(−1)² = 80`, `10·3² = 90`, `20·2³·(−1)³ = −160`, `6·5/2 = 15`.
trditev: MAT-SS-4/binomski-izrek#racun
besedilo: »$\binom{5}{2} \cdot 8 \cdot 1 = 10 \cdot 8 = 80$« -/
theorem racun : (10 : ℤ) * 2 ^ 3 * (-1) ^ 2 = 80 ∧ (10 : ℤ) * 3 ^ 2 = 90 ∧
    (20 : ℤ) * 2 ^ 3 * (-1) ^ 3 = -160 ∧ (6 : ℚ) * 5 / 2 = 15 := by norm_num

/-- Člen brez x v razvoju (2x − 1/x)⁶ je četrti (k = 3) in enak −160 za vsak x ≠ 0.
pomozno -/
theorem brez_x (x : ℝ) (hx : x ≠ 0) : T (2 * x) (-(1 / x)) 6 4 = -160 := by
  norm_num [T, show Nat.choose 6 3 = 20 by decide]; field_simp; norm_num

/-- Preveri se 5: 160 ni prav, ker je pri k = 3 potenca (−1)³ = −1; člen je negativen, −160.
trditev: MAT-SS-4/binomski-izrek#kviz5-160
besedilo: »Pri $k = 3$ je $(-1)^3 = -1$, zato je člen negativen.« -/
theorem kviz5_160 : (-1 : ℤ) ^ 3 = -1 ∧ ∀ x : ℝ, x ≠ 0 → T (2 * x) (-(1 / x)) 6 (3 + 1) = -160 ∧
    T (2 * x) (-(1 / x)) 6 (3 + 1) < 0 ∧ T (2 * x) (-(1 / x)) 6 (3 + 1) ≠ 160 :=
  ⟨by norm_num, fun x hx => by rw [brez_x x hx]; norm_num⟩
/-- Predpostavka trditve `kviz5_160` se da izpolniti (x = 1). -/
example := kviz5_160.2 1 one_ne_zero

/-- Preveri se 5: 20 = (6 nad 3) je brez faktorja 2³ = 8 in predznaka (−1)³; pravi člen je 20·8·(−1).
trditev: MAT-SS-4/binomski-izrek#kviz5-20
besedilo: »Pozabil si potenco $2^3 = 8$ in predznak: potenciraš cel člen $2x$.« -/
theorem kviz5_20 : Nat.choose 6 3 = 20 ∧ 2 ^ 3 = 8 ∧ ∀ x : ℝ, x ≠ 0 →
    T (2 * x) (-(1 / x)) 6 (3 + 1) = 20 * 2 ^ 3 * (-1) ^ 3 ∧ T (2 * x) (-(1 / x)) 6 (3 + 1) ≠ 20 :=
  ⟨by decide, by norm_num, fun x hx => by rw [brez_x x hx]; norm_num⟩
/-- Predpostavka trditve `kviz5_20` se da izpolniti (x = 1). -/
example := kviz5_20.2.2 1 one_ne_zero

/-- Preveri se 5: −20 = 20·(−1) je brez faktorja 8 iz (2x)³ = 8x³; pravi člen je −160.
trditev: MAT-SS-4/binomski-izrek#kviz5-minus20
besedilo: »Pozabil si, da $2$ iz $2x$ potenciraš: $(2x)^3 = 8x^3$.« -/
theorem kviz5_minus20 : (20 : ℤ) * (-1) ^ 3 = -20 ∧ (∀ x : ℝ, (2 * x) ^ 3 = 8 * x ^ 3) ∧ ∀ x : ℝ, x ≠ 0 →
    T (2 * x) (-(1 / x)) 6 (3 + 1) = 8 * (-20) ∧ T (2 * x) (-(1 / x)) 6 (3 + 1) ≠ -20 :=
  ⟨by norm_num, fun x => by ring, fun x hx => by rw [brez_x x hx]; norm_num⟩
/-- Predpostavka trditve `kviz5_minus20` se da izpolniti (x = 1). -/
example := kviz5_minus20.2.2 1 one_ne_zero

end Evklid.Lekcije.MAT_SS_4.BinomskiIzrek
