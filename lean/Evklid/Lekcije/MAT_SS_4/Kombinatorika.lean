/-
vir: content/lessons/MAT-SS-4/kombinatorika.md
sha256: 3c629415605054dd0511e92a85e89b0cc889486b54c558d33e88efa8d498cf5a
Model: variacija k-tega razreda iz n elementov je injektivna funkcija Fin k ↪ Fin n (mesto ↦ izbrani element), s ponavljanjem
poljubna funkcija Fin k → Fin n, kombinacija je podmnožica s k elementi, permutacija bijekcija. Beseda z n črkami je funkcija
Fin n → Fin r (mesto ↦ vrsta črke), vrsta i nastopi kᵢ-krat (`besede k`). Izbor, ki mu določimo še vrstni red, je par
(podmnožica, njena oštevilčitev) (`Razporedi`). V nalogi 2 so dijaki 0–13, dekleta 0–5; v primeru 3 so kraji 0–9, obalni 0–5.
Ulomki iz obrazcev so v ℚ ali v ℕ; kjer je deljenje v ℕ, se izide.
Ni v Leanu: kombinatorično drevo (risba v besedilu), simulacija »Permutacije, variacije in kombinacije«, zgodbi o
fotografiji in nahrbtniku ter o navigaciji (dokazana so njuna števila), primerjava s številom prebivalcev Slovenije in »dovolj za
vsa večja letališča na svetu« (podatka), izbira formule glede na tri vprašanja (postopek), ustni vprašanji 2 in 3 kot besedilo (dokazane so formule),
ponujeni odgovori kviza in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.Kombinatorika

open Finset

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: 10 krajev ima 10! = 3 628 800 vrstnih redov, več kot tri milijone; po en vrstni red na
dan je to skoraj 10 000 let (med 9900 in 10 000 let po 365 dni).
trditev: MAT-SS-4/kombinatorika#deset-krajev
besedilo: »Več kot tri milijone – precej več, kot ima Slovenija prebivalcev. Če bi vsak dan preizkusil drug vrstni red, bi potreboval skoraj $10\,000$ let.« -/
theorem deset_krajev : Nat.factorial 10 = 3628800 ∧ 3000000 < Nat.factorial 10 ∧
    9900 * 365 < Nat.factorial 10 ∧ Nat.factorial 10 < 10000 * 365 := by decide

/-! ## Razlaga 1: osnovni izrek -/

/-- Razlaga 1 (osnovni izrek kombinatorike, pravilo produkta): pri izbiri v dveh korakih z m in n možnostmi
je izbir m·n.
trditev: MAT-SS-4/kombinatorika#osnovni-izrek
besedilo: »To je **osnovni izrek kombinatorike** (pravilo produkta): če izbiro opraviš v več zaporednih korakih in ima prvi korak $m$ možnosti, drugi pa $n$ možnosti, je vseh izbir $m \cdot n$.« -/
theorem osnovni_izrek {α β : Type*} (A : Finset α) (B : Finset β) : #(A ×ˢ B) = #A * #B := card_product A B

/-- Razlaga 1: Ljubljana–Maribor 3 prevozi, Maribor–Gradec 2 prevoza: 3·2 = 6 poti.
trditev: MAT-SS-4/kombinatorika#drevo-poti
besedilo: »Na koncu drevesa je $3 \cdot 2 = 6$ listov, vsak list je ena celotna pot.« -/
theorem drevo_poti : #((range 3) ×ˢ (range 2)) = 6 := by decide

/-! ## Razlaga 2: permutacije -/

/-- Razlaga 2: permutacij n različnih elementov je n! (`P_n = n!`).
trditev: MAT-SS-4/kombinatorika#permutacije
besedilo: »Vsaki razvrstitvi vseh $n$ različnih elementov v vrsto rečemo **permutacija**. Njihovo število je produkt vseh naravnih števil od $n$ navzdol, imenujemo ga **$n$ fakulteta** in pišemo $n!$« -/
theorem permutacije (n : ℕ) : Fintype.card (Equiv.Perm (Fin n)) = Nat.factorial n := by
  rw [Fintype.card_perm, Fintype.card_fin]

/-- Razlaga 2: `n! = n·(n−1)···2·1` (produkt števil od 1 do n).
trditev: MAT-SS-4/kombinatorika#fakulteta-produkt
besedilo: »$$P_n = n! = n \cdot (n-1) \cdots 2 \cdot 1$$« -/
theorem fakulteta_produkt (n : ℕ) : Nat.factorial n = ∏ i ∈ range n, (i + 1) := by
  rw [← Finset.prod_range_add_one_eq_factorial]

/-- Razlaga 2: dogovor 0! = 1.
trditev: MAT-SS-4/kombinatorika#nic-fakulteta
besedilo: »Dogovorimo se še, da je $0! = 1$ (nič elementov razvrstiš na en sam način: v prazno vrsto).« -/
theorem nic_fakulteta : Nat.factorial 0 = 1 := Nat.factorial_zero

/-- Vsi elementi, vrstni red pomemben, brez ponavljanja: razvrstitev n mest v n elementov, pri katerih se noben element ne
ponovi in so uporabljeni vsi, je n!.
trditev: MAT-SS-4/kombinatorika#vsi-elementi
besedilo: »vsi elementi, vrstni red pomemben, brez ponavljanja: $P_n = n!$« -/
theorem vsi_elementi (n : ℕ) : #{f : Fin n → Fin n | Function.Injective f ∧ Function.Surjective f} = Nat.factorial n := by
  rw [← permutacije n, ← card_univ]
  symm
  refine card_bij (fun e _ => ⇑e) (fun e _ => ?_) (fun e _ g _ h => Equiv.coe_fn_injective h) fun f hf => ?_
  · exact mem_filter.2 ⟨mem_univ _, e.injective, e.surjective⟩
  · exact ⟨Equiv.ofBijective f (mem_filter.1 hf).2, mem_univ _, rfl⟩

/-- Primer 1, obrazec: permutacij n elementov je n!.
trditev: MAT-SS-4/kombinatorika#obrazec-permutacije
besedilo: »$P_n = n!$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem obrazec_permutacije (n : ℕ) : Fintype.card (Fin n ≃ Fin n) = Nat.factorial n := permutacije n

/-- Povzetek: Pₙ = n! za vsak n; pri n = 0 je ena sama razvrstitev (prazna vrsta), zato 0! = 1.
trditev: MAT-SS-4/kombinatorika#povzetek-permutacije
besedilo: »$$P_n = n!, \quad 0! = 1$$« -/
theorem povzetek_permutacije : (∀ n, Fintype.card (Equiv.Perm (Fin n)) = Nat.factorial n) ∧
    Fintype.card (Equiv.Perm (Fin 0)) = 1 ∧ Nat.factorial 0 = 1 := ⟨permutacije, by rw [permutacije]; rfl, rfl⟩

/-- Ponovitev: seznam n različnih elementov ima n! razvrstitev (izpisanih kot seznami), 0! = 1.
trditev: MAT-SS-4/kombinatorika#ponovitev-permutacije
besedilo: »$P_n = n!$, $0! = 1$« -/
theorem ponovitev_permutacije : (∀ n, (List.range n).permutations.length = Nat.factorial n) ∧
    (∀ n, (List.range n).permutations.Nodup) ∧ Nat.factorial 0 = 1 :=
  ⟨fun n => by rw [List.length_permutations, List.length_range], fun _ => List.nodup_permutations _ List.nodup_range, rfl⟩

/-- Razlaga 2, tabela: Bled (0), Bohinj (1), Kr. Gora (2) razvrstimo na 3·2·1 = 6 načinov; vseh šest vrstic
tabele so različne razvrstitve.
trditev: MAT-SS-4/kombinatorika#tabela-treh
besedilo: »$3 \cdot 2 \cdot 1 = 6$« -/
theorem tabela_treh :
    ([0, 1, 2].permutations').length = 6 ∧ 3 * 2 * 1 = 6 ∧
    [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]].Nodup ∧
    ∀ r ∈ [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]], r ∈ [0, 1, 2].permutations' := by
  decide

/-- Razlaga 2, »Premisli«: s Piranom je vrstnih redov 4! = 24 = 6·4.
trditev: MAT-SS-4/kombinatorika#piran
besedilo: »$4! = 24$, štirikrat več kot prej. Piran lahko vstaviš na začetek, na konec ali v eno od dveh vmesnih mest vsakega od $6$ starih vrstnih redov: $6 \cdot 4 = 24$.« -/
theorem piran : Nat.factorial 4 = 24 ∧ (24 : ℕ) = 6 * 4 := by decide

/-! ## Razlaga 3: variacije -/

/-- Razlaga 3: variacij k-tega razreda iz n elementov (injektivnih izborov) je
`V_n^k = n(n−1)···(n−k+1) = n!/(n−k)!` (k ≤ n).
trditev: MAT-SS-4/kombinatorika#variacije
besedilo: »$$V_n^k = n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$$« -/
theorem variacije (n k : ℕ) (hk : k ≤ n) :
    Fintype.card (Fin k ↪ Fin n) = ∏ i ∈ range k, (n - i) ∧
    Fintype.card (Fin k ↪ Fin n) = Nat.factorial n / Nat.factorial (n - k) := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
  exact ⟨Nat.descFactorial_eq_prod_range n k, Nat.descFactorial_eq_div hk⟩
/-- Predpostavka trditve `variacije` se da izpolniti. -/
example : (3 : ℕ) ≤ 7 := by norm_num
/-- Predpostavke trditve `variacije` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (3 : ℕ) ≤ 7 := by norm_num
  variacije (hk := w)
/-- Predpostavka trditve `tabela_treh` se da izpolniti (prva vrstica tabele). -/
example := tabela_treh.2.2.2 [0, 1, 2] (by decide)

/-- Primer 2, obrazec: variacij k-tega razreda iz n elementov (k ≤ n) je n!/(n − k)!.
trditev: MAT-SS-4/kombinatorika#obrazec-variacije
besedilo: »$V_n^k = \frac{n!}{(n-k)!}$« -/
theorem obrazec_variacije (n k : ℕ) (hk : k ≤ n) :
    (Fintype.card (Fin k ↪ Fin n) : ℚ) = Nat.factorial n / Nat.factorial (n - k) := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin, eq_div_iff (by positivity), mul_comm]
  exact_mod_cast Nat.factorial_mul_descFactorial hk
/-- Predpostavka trditve `obrazec_variacije` se da izpolniti (n = 9, k = 3). -/
example := obrazec_variacije 9 3 (by norm_num)

/-- Razlaga 3: 7 krajev, 3 dnevi: 7·6·5 = 210 načrtov.
trditev: MAT-SS-4/kombinatorika#sedem-tri
besedilo: »skupaj $7 \cdot 6 \cdot 5 = 210$ načrtov.« -/
theorem sedem_tri : Nat.descFactorial 7 3 = 7 * 6 * 5 ∧ 7 * 6 * 5 = 210 := by decide

/-- Razlaga 3: variacij s ponavljanjem je `⁽ᵖ⁾V_n^k = n^k`.
trditev: MAT-SS-4/kombinatorika#variacije-s-ponavljanjem
besedilo: »$$^{(p)}V_n^k = n^k$$« -/
theorem variacije_s_ponavljanjem (n k : ℕ) : Fintype.card (Fin k → Fin n) = n ^ k := by simp

/-! ## Razlaga 4: kombinacije -/

/-- Razlaga 4: kombinacij k-tega razreda iz n elementov (k-elementnih podmnožic) je `C(n,k)`, in
`C(n,k) = n!/(k!·(n−k)!)` za k ≤ n.
trditev: MAT-SS-4/kombinatorika#kombinacije
besedilo: »Število kombinacij je **binomski simbol** (binomski koeficient) $\binom{n}{k}$ (beri »$n$ nad $k$«): $$C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$$« -/
theorem kombinacije (n k : ℕ) (hk : k ≤ n) :
    #((range n).powersetCard k) = Nat.choose n k ∧
    Nat.choose n k = Nat.factorial n / (Nat.factorial k * Nat.factorial (n - k)) := by
  rw [card_powersetCard, card_range]
  exact ⟨rfl, Nat.choose_eq_factorial_div_factorial hk⟩
/-- Predpostavka trditve `kombinacije` se da izpolniti. -/
example : (3 : ℕ) ≤ 7 := by norm_num
/-- Predpostavke trditve `kombinacije` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (3 : ℕ) ≤ 7 := by norm_num
  kombinacije (hk := w)

/-- Povzetek: kombinacij k-tega razreda iz n elementov (k ≤ n) je binomski simbol n!/(k!·(n − k)!) (ulomek je natančen).
trditev: MAT-SS-4/kombinatorika#obrazec-kombinacije
besedilo: »$C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$« -/
theorem obrazec_kombinacije (n k : ℕ) (hk : k ≤ n) : #((range n).powersetCard k) = Nat.choose n k ∧
    (Nat.choose n k : ℚ) = Nat.factorial n / (Nat.factorial k * Nat.factorial (n - k)) :=
  ⟨by rw [card_powersetCard, card_range], Nat.cast_choose ℚ hk⟩
/-- Predpostavka trditve `obrazec_kombinacije` se da izpolniti (n = 7, k = 3). -/
example := obrazec_kombinacije 7 3 (by norm_num)

/-- Povzetek: variacij brez ponavljanja je n!/(n − k)! (k ≤ n), s ponavljanjem pa nᵏ.
trditev: MAT-SS-4/kombinatorika#ponovitev-variacije
besedilo: »$V_n^k = \frac{n!}{(n-k)!}$, s ponavljanjem $n^k$« -/
theorem ponovitev_variacije (n k : ℕ) (hk : k ≤ n) :
    (Fintype.card (Fin k ↪ Fin n) : ℚ) = Nat.factorial n / Nat.factorial (n - k) ∧
    Fintype.card (Fin k → Fin n) = n ^ k := ⟨obrazec_variacije n k hk, variacije_s_ponavljanjem n k⟩
/-- Predpostavka trditve `ponovitev_variacije` se da izpolniti (n = 7, k = 3). -/
example := ponovitev_variacije 7 3 (by norm_num)

/-- Povzetek: binomski simbol je število variacij, deljeno s k!.
trditev: MAT-SS-4/kombinatorika#kombinacije-iz-variacij
besedilo: »$$\binom{n}{k} = \frac{V_n^k}{k!}$$« -/
theorem kombinacije_iz_variacij (n k : ℕ) :
    (#((range n).powersetCard k) : ℚ) = Fintype.card (Fin k ↪ Fin n) / Nat.factorial k := by
  rw [card_powersetCard, card_range, Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin,
    eq_div_iff (by positivity), mul_comm]
  exact_mod_cast (Nat.descFactorial_eq_factorial_mul_choose n k).symm

/-- Pazi na: 0! = 1. Ulomek n!/k! brez (n − k)! v imenovalcu da n nad k samo pri n − k ≤ 1, pravi obrazec je
n!/(k!·(n − k)!).
trditev: MAT-SS-4/kombinatorika#pozabljen-faktor
besedilo: »$0! = 1$; v $\binom{n}{k}$ ne pozabi $(n-k)!$ v imenovalcu.« -/
theorem pozabljen_faktor : Nat.factorial 0 = 1 ∧ ∀ n k, k ≤ n →
    (Nat.choose n k : ℚ) = Nat.factorial n / (Nat.factorial k * Nat.factorial (n - k)) ∧
    ((Nat.choose n k : ℚ) = Nat.factorial n / Nat.factorial k ↔ n - k ≤ 1) := by
  refine ⟨rfl, fun n k hk => ⟨Nat.cast_choose ℚ hk, ?_⟩⟩
  have c : 0 < Nat.choose n k := Nat.choose_pos hk
  rw [eq_div_iff (by positivity), ← Nat.factorial_eq_one, ← Nat.choose_mul_factorial_mul_factorial hk]
  constructor
  · intro h
    have h' : Nat.choose n k * Nat.factorial k * 1 = Nat.choose n k * Nat.factorial k * Nat.factorial (n - k) := by
      rw [mul_one]; exact_mod_cast h
    exact (Nat.eq_of_mul_eq_mul_left (Nat.mul_pos c (Nat.factorial_pos k)) h').symm
  · intro h; rw [h, mul_one]; push_cast; ring
/-- Predpostavka trditve `pozabljen_faktor` se da izpolniti (n = 7, k = 3). -/
example := pozabljen_faktor.2 7 3 (by norm_num)

/-- Ustno vprašanje 1: urejenih izborov brez ponavljanja je V = n(n − 1)···(n − k + 1) = n!/(n − k)!; obstajajo le pri k ≤ n.
S ponavljanjem jih je nᵏ.
trditev: MAT-SS-4/kombinatorika#ustno-variacije
besedilo: »Če se elementi ne smejo ponavljati (takrat je $k \le n$), je variacij $V_n^k = n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$. Če se elementi smejo ponavljati, je pri vsakem od $k$ izborov na voljo vseh $n$ elementov, zato je variacij $n^k$.« -/
theorem ustno_variacije (n k : ℕ) : ((∃ f : Fin k → Fin n, Function.Injective f) ↔ k ≤ n) ∧
    (k ≤ n → #{f : Fin k → Fin n | Function.Injective f} = ∏ i ∈ range k, (n - i) ∧
      ((∏ i ∈ range k, (n - i) : ℕ) : ℚ) = Nat.factorial n / Nat.factorial (n - k)) ∧
    Fintype.card (Fin k → Fin n) = n ^ k := by
  have e : #{f : Fin k → Fin n | Function.Injective f} = Fintype.card (Fin k ↪ Fin n) := by
    rw [← card_univ]; symm
    refine card_bij (fun e _ => ⇑e) (fun e _ => ?_) (fun e _ g _ h => DFunLike.coe_injective h) fun f hf => ?_
    · exact mem_filter.2 ⟨mem_univ _, e.injective⟩
    · exact ⟨⟨f, (mem_filter.1 hf).2⟩, mem_univ _, rfl⟩
  refine ⟨⟨fun ⟨f, hf⟩ => by simpa using Fintype.card_le_of_injective f hf, fun h =>
    ⟨Fin.castLE h, Fin.castLE_injective h⟩⟩, fun h => ?_, variacije_s_ponavljanjem n k⟩
  have v := (variacije n k h).1
  exact ⟨e.trans v, v ▸ obrazec_variacije n k h⟩
/-- Predpostavka trditve `ustno_variacije` se da izpolniti (n = 7, k = 3). -/
example := (ustno_variacije 7 3).2.1 (by norm_num)

/-- Izbor iz družine S, ki mu določimo še vrstni red: podmnožica s ∈ S in razporeditev njenih elementov na k mest. -/
abbrev Razporedi (S : Finset (Finset ℕ)) (k : ℕ) : Type := Σ s : S, (Fin k ≃ (s : Finset ℕ))

/-- Vsak izbor k elementov razvrstimo na k! načinov, zato je razporejenih izborov k!-krat toliko kot izborov.
pomozno -/
theorem razporedi (S : Finset (Finset ℕ)) (k : ℕ) (h : ∀ s ∈ S, #s = k) :
    (∀ s : S, Fintype.card (Fin k ≃ (s : Finset ℕ)) = Nat.factorial k) ∧
    Fintype.card (Razporedi S k) = Nat.factorial k * #S := by
  have e : ∀ s : S, Fintype.card (Fin k ≃ (s : Finset ℕ)) = Nat.factorial k := fun s => by
    rw [Fintype.card_equiv (Fintype.equivOfCardEq (by simp [h s s.2])), Fintype.card_fin]
  refine ⟨e, ?_⟩
  rw [Fintype.card_sigma, sum_congr rfl fun s _ => e s]
  simp [mul_comm]

/-- Analogija: vsak nahrbtnik s k stvarmi (izbor k izmed n) razvrstimo na fotografijo na k! načinov, zato je fotografij
k!-krat toliko: Vₙᵏ = k!·(n nad k).
trditev: MAT-SS-4/kombinatorika#nahrbtnik
besedilo: »Vsak nahrbtnik s $k$ stvarmi lahko »fotografiraš« na $k!$ načinov. Zato je fotografij $k!$-krat več kot nahrbtnikov: $V_n^k = k! \cdot \binom{n}{k}$.« -/
theorem nahrbtnik (n k : ℕ) :
    (∀ s : (range n).powersetCard k, Fintype.card (Fin k ≃ (s : Finset ℕ)) = Nat.factorial k) ∧
    Fintype.card (Razporedi ((range n).powersetCard k) k) = Nat.factorial k * #((range n).powersetCard k) ∧
    Fintype.card (Fin k ↪ Fin n) = Nat.factorial k * Nat.choose n k := by
  have h := razporedi ((range n).powersetCard k) k fun s hs => (mem_powersetCard.1 hs).2
  exact ⟨h.1, h.2, by rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin,
    Nat.descFactorial_eq_factorial_mul_choose]⟩

/-- Razlaga 4, Povzetek, Ustno vprašanje 2, analogija: `V_n^k = k!·C(n,k)`, torej `C(n,k) = V_n^k / k!`.
trditev: MAT-SS-4/kombinatorika#variacije-kombinacije
besedilo: »Velja torej $V_n^k = k! \cdot C_n^k$. Od tod sledi $C_n^k = \frac{V_n^k}{k!}« -/
theorem variacije_kombinacije (n k : ℕ) :
    Nat.descFactorial n k = Nat.factorial k * Nat.choose n k ∧
    Nat.choose n k = Nat.descFactorial n k / Nat.factorial k := by
  refine ⟨Nat.descFactorial_eq_factorial_mul_choose n k, ?_⟩
  rw [Nat.descFactorial_eq_factorial_mul_choose, Nat.mul_div_cancel_left _ (Nat.factorial_pos k)]

/-- Razlaga 4: vsak izbor treh krajev nastopi 3! = 6-krat, izborov je 210/6 = 35 = `C(7,3)`.
trditev: MAT-SS-4/kombinatorika#sedem-tri-kombinacije
besedilo: »Tako vsak izbor treh krajev med $210$ variacijami nastopi $3! = 6$-krat. Izborov je torej $\frac{210}{6} = 35$.« -/
theorem sedem_tri_kombinacije : Nat.factorial 3 = 6 ∧ 210 / 6 = 35 ∧ Nat.choose 7 3 = 35 := by decide

/-- Razlaga 4, »Premisli« in Povzetek: `C(n,k) = C(n,n−k)` (k ≤ n); posebej `C(7,3) = C(7,4) = 35`.
trditev: MAT-SS-4/kombinatorika#simetrija
besedilo: »$$\binom{n}{k} = \binom{n}{n-k}$$« -/
theorem simetrija (n k : ℕ) (hk : k ≤ n) : Nat.choose n k = Nat.choose n (n - k) :=
  (Nat.choose_symm hk).symm
/-- Predpostavka trditve `simetrija` se da izpolniti. -/
example : (3 : ℕ) ≤ 7 := by norm_num
/-- Predpostavke trditve `simetrija` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (3 : ℕ) ≤ 7 := by norm_num
  simetrija (hk := w)

/-- Razlaga 4, »Premisli«: `C(7,3) = C(7,4) = 35`.
trditev: MAT-SS-4/kombinatorika#sedem-tri-stiri
besedilo: »Enaka sta, oba sta $35$.« -/
theorem sedem_tri_stiri : Nat.choose 7 3 = Nat.choose 7 4 ∧ Nat.choose 7 4 = 35 := by decide

/-- Razlaga 5 (simulacija): pri n = 5, k = 3 je variacij 60, kombinacij 10, razmerje 3! = 6.
trditev: MAT-SS-4/kombinatorika#simulacija
besedilo: »Opazi, da število pade s $60$ na $10$, natanko za faktor $3! = 6$.« -/
theorem simulacija : Nat.descFactorial 5 3 = 60 ∧ Nat.choose 5 3 = 10 ∧ 60 = Nat.factorial 3 * 10 := by decide

/-! ## Razlaga 6: pravilo vsote -/

/-- Razlaga 6 (pravilo vsote): za primera, ki se ne prekrivata, je možnosti m + n.
trditev: MAT-SS-4/kombinatorika#pravilo-vsote
besedilo: »To je **pravilo vsote**: če se možnosti razdelijo na primere, ki se ne prekrivajo (noben izid ni v dveh primerih hkrati), in ima prvi primer $m$ možnosti, drugi pa $n$, je vseh možnosti $m + n$.« -/
theorem pravilo_vsote {α : Type*} [DecidableEq α] (A B : Finset α) (h : Disjoint A B) :
    #(A ∪ B) = #A + #B := card_union_of_disjoint h
/-- Predpostavka trditve `pravilo_vsote` se da izpolniti. -/
example : Disjoint (range 4) ((range 7) \ (range 4)) := disjoint_sdiff
/-- Predpostavke trditve `pravilo_vsote` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Disjoint (range 4) ((range 7) \ (range 4)) := disjoint_sdiff
  pravilo_vsote (h := w)

/-- Razlaga 6: gore (4) ali morje (3): 4 + 3 = 7 izletov, ne 4·3.
trditev: MAT-SS-4/kombinatorika#izleti
besedilo: »Izletov je $4 + 3 = 7$, ne $4 \cdot 3$.« -/
theorem izleti : #(range 4 ∪ ((range 7) \ (range 4))) = 4 + 3 ∧ 4 + 3 = 7 ∧ 4 * 3 ≠ 7 := by decide

/-- Razlaga 6: gesel iz 2 ali 3 črk (26 črk, s ponavljanjem) je 26² + 26³ = 676 + 17 576 = 18 252.
trditev: MAT-SS-4/kombinatorika#gesla
besedilo: »Pravili se pogosto združita: gesel iz $2$ ali $3$ črk (izmed $26$, s ponavljanjem) je $26^2 + 26^3 = 676 + 17\,576 = 18\,252$.« -/
theorem gesla : Fintype.card ((Fin 2 → Fin 26) ⊕ (Fin 3 → Fin 26)) = 26 ^ 2 + 26 ^ 3 ∧
    26 ^ 2 + 26 ^ 3 = 676 + 17576 ∧ 676 + 17576 = 18252 := by
  refine ⟨by simp, by norm_num, by norm_num⟩

/-! ## Razlaga 7: permutacije s ponavljanjem -/

/-- Razlaga 7: besed iz črk ANA je 3!/2! = 3 (besede dolžine 3 z dvema A in enim N: ANA, AAN, NAA).
trditev: MAT-SS-4/kombinatorika#ana
besedilo: »Besed je $\frac{3!}{2!} = 3$: ANA, AAN, NAA.« -/
theorem ana : #(univ.filter (fun f : Fin 3 → Fin 2 => #(univ.filter (fun i => f i = 0)) = 2)) = 3 ∧
    Nat.factorial 3 / Nat.factorial 2 = 3 := by decide

/-- Razlaga 7: `P_n^{k₁,…,k_r}·k₁!···k_r! = n!` (multinomski koeficient, k₁ + … + k_r = n).
trditev: MAT-SS-4/kombinatorika#permutacije-s-ponavljanjem
besedilo: »$$P_n^{k_1, k_2, \ldots, k_r} = \frac{n!}{k_1!\,k_2! \cdots k_r!}$$« -/
theorem permutacije_s_ponavljanjem {ι : Type*} (s : Finset ι) (k : ι → ℕ) :
    (∏ i ∈ s, Nat.factorial (k i)) * Nat.multinomial s k = Nat.factorial (∑ i ∈ s, k i) :=
  Nat.multinomial_spec s k

/-! ## Rešeni primeri -/

/-- Besede z n črkami, v katerih vrsta i nastopi natanko kᵢ-krat. -/
def besede {r : ℕ} (n : ℕ) (k : Fin r → ℕ) : Finset (Fin n → Fin r) := {f | ∀ i, #{a | f a = i} = k i}

/-- Različnih razvrstitev n elementov (k₁ enakih prve vrste, …, k_r enakih zadnje) je toliko, da pomnožene s k₁!···k_r! dajo
n!. Vsako besedo namreč dobimo iz natanko k₁!···k_r! razvrstitev različnih elementov.
pomozno -/
theorem besede_krat {r n : ℕ} (k : Fin r → ℕ) (h : ∑ i, k i = n) :
    #(besede n k) * ∏ i, Nat.factorial (k i) = Nat.factorial n := by
  obtain ⟨e⟩ : Nonempty (Fin n ≃ Σ i, Fin (k i)) := ⟨Fintype.equivOfCardEq (by simp [h])⟩
  have c : ∀ (f : Fin n → Fin r) (i : Fin r), Fintype.card {a // f a = i} = #{a | f a = i} :=
    fun f i => Fintype.card_subtype _
  have h0 : ∀ i, #{a | (e a).1 = i} = k i := fun i => by
    rw [← c, Fintype.card_congr ((e.subtypeEquiv fun a => Iff.rfl).trans (Equiv.sigmaSubtype i)), Fintype.card_fin]
  generalize hf : (fun a => (e a).1) = f₀ at h0
  have h0 : ∀ i, #{a | f₀ a = i} = k i := by subst hf; exact h0
  have st : #{g : Equiv.Perm (Fin n) | f₀ ∘ g = f₀} = ∏ i, Nat.factorial (k i) := by
    rw [← Fintype.card_subtype, DomMulAct.stabilizer_card]
    exact prod_congr rfl fun i _ => by rw [c, h0]
  rw [← permutacije n, ← card_univ, card_eq_sum_card_fiberwise (f := fun g : Equiv.Perm (Fin n) => f₀ ∘ g) (t := besede n k),
    sum_const_nat (m := ∏ i, Nat.factorial (k i))]
  · intro f hm
    have hm' : ∀ i, #{a | f a = i} = k i := (mem_filter.1 hm).2
    let g₀ : Equiv.Perm (Fin n) := Equiv.ofFiberEquiv (f := f) (g := f₀) fun i =>
      Fintype.equivOfCardEq (by rw [c, c, h0, hm'])
    have hg : f₀ ∘ g₀ = f := funext fun a => Equiv.ofFiberEquiv_map _ a
    rw [← st]
    refine card_bij (fun g _ => g * g₀⁻¹) (fun g hg' => ?_) (fun a _ b _ hab => mul_right_cancel hab) fun g hg' => ?_
    · have hh : f₀ ∘ g = f := (mem_filter.1 hg').2
      refine mem_filter.2 ⟨mem_univ _, funext fun a => ?_⟩
      have := congrFun (hh.trans hg.symm) (g₀⁻¹ a)
      simpa using this
    · have hh : f₀ ∘ g = f₀ := (mem_filter.1 hg').2
      refine ⟨g * g₀, mem_filter.2 ⟨mem_univ _, ?_⟩, by simp⟩
      rw [← hg]; exact funext fun a => congrFun hh (g₀ a)
  · intro g _
    refine mem_filter.2 ⟨mem_univ _, fun i => ?_⟩
    rw [← h0 i, ← c, ← c]
    exact Fintype.card_congr (g.subtypeEquiv fun a => Iff.rfl)

/-- Permutacije s ponavljanjem: če je k₁ + k₂ + … + k_r = n, je različnih razvrstitev n!/(k₁!·k₂!···k_r!).
trditev: MAT-SS-4/kombinatorika#obrazec-ponavljanje
besedilo: »$P_n^{k_1, k_2, \ldots, k_r} = \frac{n!}{k_1!\,k_2! \cdots k_r!}$« -/
theorem obrazec_ponavljanje {r n : ℕ} (k : Fin r → ℕ) (h : ∑ i, k i = n) :
    #(besede n k) = Nat.factorial n / ∏ i, Nat.factorial (k i) := by
  rw [← besede_krat k h, Nat.mul_div_cancel _ (prod_pos fun i _ => Nat.factorial_pos _)]
/-- Predpostavka trditve `obrazec_ponavljanje` se da izpolniti (ANA: k = (2, 1), n = 3). -/
example := obrazec_ponavljanje (n := 3) (![2, 1]) (by decide)

/-- Povzetek, permutacije s ponavljanjem: število razvrstitev je natanko ulomek n!/(k₁!···k_r!), deljenje se vedno izide.
trditev: MAT-SS-4/kombinatorika#povzetek-ponavljanje
besedilo: »$P_n^{k_1, \ldots, k_r} = \frac{n!}{k_1! \cdots k_r!}$« -/
theorem povzetek_ponavljanje {r n : ℕ} (k : Fin r → ℕ) (h : ∑ i, k i = n) :
    (#(besede n k) : ℚ) = Nat.factorial n / ∏ i, (Nat.factorial (k i) : ℚ) ∧ ∏ i, Nat.factorial (k i) ∣ Nat.factorial n := by
  have b := besede_krat k h
  refine ⟨?_, ⟨_, (mul_comm _ _).trans b |>.symm⟩⟩
  rw [eq_div_iff (prod_ne_zero_iff.2 fun i _ => by positivity)]
  exact_mod_cast b
/-- Predpostavka trditve `povzetek_ponavljanje` se da izpolniti (MAMA: k = (2, 2), n = 4). -/
example := povzetek_ponavljanje (n := 4) (![2, 2]) (by decide)

/-- Primer 1: `P_5 = 5·4·3·2·1 = 120`.
trditev: MAT-SS-4/kombinatorika#primer1
besedilo: »$P_5 = 5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$« -/
theorem primer1 : Fintype.card (Equiv.Perm (Fin 5)) = 5 * 4 * 3 * 2 * 1 ∧ 5 * 4 * 3 * 2 * 1 = 120 := by
  rw [permutacije]; decide

/-- Primer 2: `V_9^3 = 9·8·7 = 504`.
trditev: MAT-SS-4/kombinatorika#primer2
besedilo: »$V_9^3 = 9 \cdot 8 \cdot 7 = 504$« -/
theorem primer2 : Fintype.card (Fin 3 ↪ Fin 9) = 9 * 8 * 7 ∧ 9 * 8 * 7 = 504 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]; decide

/-- Primer 3: izbori petih krajev (0–9), med katerimi so natanko trije obalni (0–5), torej dva gorska (6–9). -/
def izbori : Finset (Finset ℕ) := ((range 10).powersetCard 5).filter fun s => #(s.filter (· < 6)) = 3

/-- V družini `izbori` ima vsaka množica pet elementov.
pomozno -/
theorem izbori_pet : ∀ s ∈ izbori, #s = 5 := fun _ hs => (mem_powersetCard.1 (mem_filter.1 hs).1).2

/-- Primer 3, obrazec: izborov 3 od 6 obalnih in 2 od 4 gorskih krajev je (6 nad 3)·(4 nad 2); z vrstnim redom petih krajev
jih je še P₅ = 5!-krat toliko.
trditev: MAT-SS-4/kombinatorika#primer3-obrazec
besedilo: »$\binom{6}{3} \cdot \binom{4}{2}$, nato pomnožimo s $P_5 = 5!$« -/
theorem primer3_obrazec : #izbori = Nat.choose 6 3 * Nat.choose 4 2 ∧ Fintype.card (Equiv.Perm (Fin 5)) = Nat.factorial 5 ∧
    Fintype.card (Razporedi izbori 5) = Nat.choose 6 3 * Nat.choose 4 2 * Nat.factorial 5 := by
  have h : #izbori = Nat.choose 6 3 * Nat.choose 4 2 := by decide +kernel
  exact ⟨h, permutacije 5, by rw [(razporedi _ _ izbori_pet).2, h, mul_comm]⟩

/-- Primer 3, korak 1: obalnih izborov je (6 nad 3) = 6·5·4/(3·2·1) = 20.
trditev: MAT-SS-4/kombinatorika#primer3-obalni
besedilo: »Obalne kraje izbiramo brez vrstnega reda: $\binom{6}{3} = \frac{6 \cdot 5 \cdot 4}{3 \cdot 2 \cdot 1} = 20$.« -/
theorem primer3_obalni : #((range 6).powersetCard 3) = Nat.choose 6 3 ∧ (Nat.choose 6 3 : ℚ) = 6 * 5 * 4 / (3 * 2 * 1) ∧
    (6 * 5 * 4 / (3 * 2 * 1) : ℚ) = 20 :=
  ⟨by rw [card_powersetCard, card_range], by rw [show Nat.choose 6 3 = 20 by decide]; norm_num, by norm_num⟩

/-- Primer 3, korak 2: gorskih izborov je (4 nad 2) = 4·3/(2·1) = 6.
trditev: MAT-SS-4/kombinatorika#primer3-gorski
besedilo: »Gorske prav tako: $\binom{4}{2} = \frac{4 \cdot 3}{2 \cdot 1} = 6$.« -/
theorem primer3_gorski : #((range 4).powersetCard 2) = Nat.choose 4 2 ∧ (Nat.choose 4 2 : ℚ) = 4 * 3 / (2 * 1) ∧
    (4 * 3 / (2 * 1) : ℚ) = 6 :=
  ⟨by rw [card_powersetCard, card_range], by rw [show Nat.choose 4 2 = 6 by decide]; norm_num, by norm_num⟩

/-- Primer 3, korak 4: vsak izbor petih krajev razvrstimo na 5! = 120 načinov.
trditev: MAT-SS-4/kombinatorika#primer3-razvrstitve
besedilo: »Vsakih pet izbranih krajev lahko razvrstimo na $5! = 120$ načinov.« -/
theorem primer3_razvrstitve : (∀ s : izbori, Fintype.card (Fin 5 ≃ (s : Finset ℕ)) = Nat.factorial 5) ∧
    Nat.factorial 5 = 120 := ⟨(razporedi _ _ izbori_pet).1, by decide⟩

/-- Primer 3, korak 5: 120 izborov in 120 vrstnih redov da 120·120 = 14 400 potovanj (parov izbor, vrstni red).
trditev: MAT-SS-4/kombinatorika#primer3-potovanja
besedilo: »Spet dva zaporedna koraka: $120 \cdot 120 = 14\,400$ potovanj.« -/
theorem primer3_potovanja : #izbori = 120 ∧ Fintype.card (Razporedi izbori 5) = 120 * 120 ∧ 120 * 120 = 14400 := by
  rw [primer3_obrazec.1, primer3_obrazec.2.2]; decide

/-- Primer 3: `C(6,3) = 6·5·4/(3·2·1) = 20`, `C(4,2) = 4·3/(2·1) = 6`, 20·6 = 120 izborov, 5! = 120,
120·120 = 14 400 potovanj.
trditev: MAT-SS-4/kombinatorika#primer3
besedilo: »Odgovor: (a) $120$ izborov krajev, (b) $14\,400$ različnih potovanj.« -/
theorem primer3 :
    Nat.choose 6 3 = 6 * 5 * 4 / (3 * 2 * 1) ∧ 6 * 5 * 4 / (3 * 2 * 1) = 20 ∧
    Nat.choose 4 2 = 4 * 3 / (2 * 1) ∧ 4 * 3 / (2 * 1) = 6 ∧
    #(((range 6).powersetCard 3) ×ˢ ((range 4).powersetCard 2)) = 20 * 6 ∧ 20 * 6 = 120 ∧
    Nat.factorial 5 = 120 ∧ 120 * 120 = 14400 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, by decide, by decide, by decide⟩
  rw [card_product, card_powersetCard, card_powersetCard, card_range, card_range]; decide

/-- Primer 3 (RAČUN): `6!/(3!)²·4!/(2!)² = 120`.
trditev: MAT-SS-4/kombinatorika#primer3-racun
besedilo: »zato po osnovnem izreku množimo: $20 \cdot 6 = 120$ izborov.« -/
theorem primer3_racun :
    (Nat.factorial 6 : ℚ) / Nat.factorial 3 ^ 2 * Nat.factorial 4 / Nat.factorial 2 ^ 2 = 120 := by
  simp [Nat.factorial]; norm_num

/-- Pogoste napake: v Primeru 3 je 20 + 6 = 26 napačno, pravilno je 20·6 = 120.
trditev: MAT-SS-4/kombinatorika#napaka-sestevanje
besedilo: »V Primeru 3 bi kdo zapisal $20 + 6 = 26$.« -/
theorem napaka_sestevanje : 20 + 6 = 26 ∧ 20 + 6 ≠ 20 * 6 := by decide

/-- Primer 4, obrazec: linij med n mesti (povezava za vsak par različnih mest) je (n nad 2) = n(n − 1)/2.
trditev: MAT-SS-4/kombinatorika#primer4-pari
besedilo: »Število linij je število parov mest: $\binom{n}{2} = \frac{n(n-1)}{2}$« -/
theorem primer4_pari (n : ℕ) : #(⊤ : SimpleGraph (Fin n)).edgeFinset = Nat.choose n 2 ∧
    (Nat.choose n 2 : ℚ) = n * (n - 1) / 2 :=
  ⟨by rw [SimpleGraph.card_edgeFinset_top_eq_card_choose_two, Fintype.card_fin], Nat.cast_choose_two ℚ n⟩

/-- Primer 4, korak 2: enačba n(n − 1)/2 = 45 je enakovredna n(n − 1) = 90.
trditev: MAT-SS-4/kombinatorika#primer4-mnozimo
besedilo: »Zapišemo enačbo $\frac{n(n-1)}{2} = 45$ in jo pomnožimo z $2$: $n(n-1) = 90$.« -/
theorem primer4_mnozimo (n : ℝ) : n * (n - 1) / 2 = 45 ↔ n * (n - 1) = 90 := by constructor <;> intro h <;> linarith

/-- Primer 4 (RAČUN `resi`): n(n−1)/2 = 45 ⇔ n(n−1) = 90 ⇔ n² − n − 90 = 0 ⇔ n = −9 ali n = 10.
trditev: MAT-SS-4/kombinatorika#primer4-enacba
besedilo: »$n = 10$, ker je $10 \cdot 9 = 90$. Preizkus: $\binom{10}{2} = \frac{10 \cdot 9}{2} = 45$. Kvadratna enačba $n^2 - n - 90 = 0$ ima še rešitev $n = -9$, ki ni smiselna.« -/
theorem primer4_enacba (n : ℝ) : n * (n - 1) / 2 = 45 ↔ n = -9 ∨ n = 10 := by
  calc n * (n - 1) / 2 = 45 ↔ n * (n - 1) = 90 := by
        constructor <;> intro h
        · linear_combination 2 * h
        · linear_combination h / 2
    _ ↔ n ^ 2 - n - 90 = 0 := by constructor <;> intro h <;> linear_combination h
    _ ↔ (n - 10) * (n + 9) = 0 := by constructor <;> intro h <;> linear_combination h
    _ ↔ n = 10 ∨ n = -9 := by rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
    _ ↔ n = -9 ∨ n = 10 := or_comm

/-- Primer 4: med naravnimi števili je linij `C(n,2) = 45` natanko pri n = 10; preizkus 10·9/2 = 45.
trditev: MAT-SS-4/kombinatorika#primer4
besedilo: »$n = 10$, ker je $10 \cdot 9 = 90$. Preizkus: $\binom{10}{2} = \frac{10 \cdot 9}{2} = 45$. Kvadratna enačba $n^2 - n - 90 = 0$ ima še rešitev $n = -9$, ki ni smiselna.« -/
theorem primer4 (n : ℕ) : Nat.choose n 2 = 45 ↔ n = 10 := by
  constructor
  · intro h
    have hn : n < 11 := by
      by_contra h'
      have h1 := Nat.choose_le_choose 2 (not_lt.mp h')
      have h2 : Nat.choose 11 2 = 55 := by decide
      omega
    interval_cases n <;> first | rfl | (revert h; decide)
  · rintro rfl; decide

/-- Primer 4, preizkus: 10·9 = 90 in `C(10,2) = 10·9/2 = 45`.
trditev: MAT-SS-4/kombinatorika#primer4-preizkus
besedilo: »$n = 10$, ker je $10 \cdot 9 = 90$. Preizkus: $\binom{10}{2} = \frac{10 \cdot 9}{2} = 45$.« -/
theorem primer4_preizkus : 10 * 9 = 90 ∧ Nat.choose 10 2 = 10 * 9 / 2 ∧ 10 * 9 / 2 = 45 := by decide

/-- Primer 5, korak 2: osem različnih črk razvrstimo na 8! = 40 320 načinov.
trditev: MAT-SS-4/kombinatorika#primer5-razlicne
besedilo: »Če bi bile vse črke različne, bi bilo $8! = 40\,320$ razvrstitev.« -/
theorem primer5_razlicne : Fintype.card (Equiv.Perm (Fin 8)) = Nat.factorial 8 ∧ Nat.factorial 8 = 40320 :=
  ⟨permutacije 8, by decide⟩

/-- Primer 5, korak 3: v besedi POPOTNIK (P = 0, O = 1, T, N, I, K = 2, …, 5) da natanko 2!·2! = 4 razvrstitev mest isto
besedo; štiri črke, ki nastopijo enkrat, prispevajo faktor 1! = 1.
trditev: MAT-SS-4/kombinatorika#primer5-zamenjave
besedilo: »Zamenjava obeh P ali obeh O ne da nove besede, zato delimo z $2! \cdot 2! = 4$ (črka, ki nastopi enkrat, da $1! = 1$).« -/
theorem primer5_zamenjave :
    Fintype.card {g : Equiv.Perm (Fin 8) // (![0, 1, 0, 1, 2, 3, 4, 5] : Fin 8 → Fin 6) ∘ g = ![0, 1, 0, 1, 2, 3, 4, 5]} =
      Nat.factorial 2 * Nat.factorial 2 * (Nat.factorial 1 * Nat.factorial 1 * Nat.factorial 1 * Nat.factorial 1) ∧
    Nat.factorial 2 * Nat.factorial 2 = 4 ∧ Nat.factorial 1 = 1 := by
  refine ⟨?_, by decide, by decide⟩
  rw [DomMulAct.stabilizer_card]; decide

/-- Primer 5: različnih besed iz črk besede POPOTNIK je 10 080 (preštete besede z dvema P, dvema O in po enim T, N, I, K).
trditev: MAT-SS-4/kombinatorika#primer5-odgovor
besedilo: »Odgovor: sestaviš lahko $10\,080$ različnih besed.« -/
theorem primer5_odgovor : #(besede 8 ![2, 2, 1, 1, 1, 1]) = 10080 := by
  rw [obrazec_ponavljanje _ (by decide)]; decide

/-- Primer 5: 8! = 40 320, 2!·2! = 4, 8!/(2!·2!) = 40 320/4 = 10 080; to je multinomski koeficient za
črke P, O (po 2-krat) in T, N, I, K (po enkrat).
trditev: MAT-SS-4/kombinatorika#primer5
besedilo: »$\frac{8!}{2! \cdot 2!} = \frac{40\,320}{4} = 10\,080$« -/
theorem primer5 :
    Nat.factorial 8 = 40320 ∧ Nat.factorial 2 * Nat.factorial 2 = 4 ∧
    Nat.factorial 8 / (Nat.factorial 2 * Nat.factorial 2) = 40320 / 4 ∧ 40320 / 4 = 10080 ∧
    Nat.multinomial univ ![2, 2, 1, 1, 1, 1] = 10080 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide +kernel⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: ključavnica s 4 kolesci ima 10⁴ = 10 000 kod (števke se ponavljajo).
trditev: MAT-SS-4/kombinatorika#kljucavnica
besedilo: »Ključavnica na kovčku s štirimi kolesci ima $10^4$ kod, ker se števke smejo ponoviti ($0007$ je dovoljena koda).« -/
theorem kljucavnica : Fintype.card (Fin 4 → Fin 10) = 10 ^ 4 ∧ (10 : ℕ) ^ 4 = 10000 := by
  refine ⟨by simp, by norm_num⟩

/-- Pogoste napake: `C(5,5) = 5!/(5!·0!) = 1`.
trditev: MAT-SS-4/kombinatorika#pet-nad-pet
besedilo: »Potem bi bil $\binom{5}{5} = \frac{5!}{5! \cdot 0!}$ deljenje z nič. Velja $0! = 1$, zato je $\binom{5}{5} = 1$: vseh pet izbereš na en sam način.« -/
theorem pet_nad_pet : Nat.choose 5 5 = Nat.factorial 5 / (Nat.factorial 5 * Nat.factorial 0) ∧
    Nat.choose 5 5 = 1 := by decide

/-- Pogoste napake: 7!/3! = 840 ≠ `C(7,3)`; pravilno 7!/(3!·4!) = 35.
trditev: MAT-SS-4/kombinatorika#pozabljen-imenovalec
besedilo: »$\binom{7}{3} \ne \frac{7!}{3!} = 840$. Pravilno: $\frac{7!}{3! \cdot 4!} = 35$.« -/
theorem pozabljen_imenovalec : Nat.factorial 7 / Nat.factorial 3 = 840 ∧ Nat.choose 7 3 ≠ 840 ∧
    Nat.factorial 7 / (Nat.factorial 3 * Nat.factorial 4) = 35 := by decide

/-! ## Za maturo -/

/-- Naloga 1: 5·5·4·3 = 300 štirimestnih števil s števkami 0–5 brez ponavljanja; preverjeno s štetjem vseh
štirimestnih števil (1000–9999), ki imajo različne števke, vse največ 5.
trditev: MAT-SS-4/kombinatorika#naloga1
besedilo: »Po osnovnem izreku kombinatorike možnosti zmnožimo: $5 \cdot 5 \cdot 4 \cdot 3 = 300$. 4. Odgovor: zapišemo lahko $300$ štirimestnih števil.« -/
theorem naloga1 : 5 * 5 * 4 * 3 = 300 ∧
    #((Icc 1000 9999).filter (fun n => (Nat.digits 10 n).Nodup ∧ ∀ d ∈ Nat.digits 10 n, d ≤ 5)) = 300 := by
  refine ⟨by norm_num, by decide +kernel⟩

/-- Naloga 1, korak 3: štirimestnih zapisov s števkami 0–5 brez ponavljanja in brez 0 na prvem mestu je 5·5·4·3 = 300.
trditev: MAT-SS-4/kombinatorika#naloga1-produkt
besedilo: »Po osnovnem izreku kombinatorike možnosti zmnožimo: $5 \cdot 5 \cdot 4 \cdot 3 = 300$.« -/
theorem naloga1_produkt : #{f : Fin 4 → Fin 6 | f 0 ≠ 0 ∧ Function.Injective f} = 5 * 5 * 4 * 3 ∧ 5 * 5 * 4 * 3 = 300 := by
  refine ⟨by decide +kernel, by norm_num⟩

/-- Naloga 2 a): `C(14,3) = 14·13·12/(3·2·1) = 364`.
trditev: MAT-SS-4/kombinatorika#naloga2-a
besedilo: »$\binom{14}{3} = \frac{14 \cdot 13 \cdot 12}{3 \cdot 2 \cdot 1} = 364$« -/
theorem naloga2_a : #((range 14).powersetCard 3) = Nat.choose 14 3 ∧
    Nat.choose 14 3 = 14 * 13 * 12 / (3 * 2 * 1) ∧ 14 * 13 * 12 / (3 * 2 * 1) = 364 := by
  refine ⟨by rw [card_powersetCard, card_range], by decide, by decide⟩

/-- Naloga 2 b): natanko dve dekleti: `C(6,2)·8 = 15·8 = 120`; preverjeno s štetjem tričlanskih podmnožic
14 dijakov (dekleta 0–5), ki imajo z dekleti presek moči 2.
trditev: MAT-SS-4/kombinatorika#naloga2-b
besedilo: »b) Dve dekleti izmed $6$ izberemo na $\binom{6}{2} = 15$ načinov, enega fanta izmed $8$ na $8$ načinov. Po osnovnem izreku je delegacij $15 \cdot 8 = 120$.« -/
theorem naloga2_b : Nat.choose 6 2 * 8 = 15 * 8 ∧ 15 * 8 = 120 ∧
    #(((range 14).powersetCard 3).filter (fun s => #(s ∩ range 6) = 2)) = 120 := by
  refine ⟨by decide, by decide, by decide +kernel⟩

/-- Naloga 2 c): `C(8,3) = 8·7·6/(3·2·1) = 56`, 364 − 56 = 308; preizkus 6·C(8,2) + 120 + C(6,3) =
6·28 + 120 + 20 = 308; preverjeno s štetjem podmnožic z vsaj enim dekletom.
trditev: MAT-SS-4/kombinatorika#naloga2-c
besedilo: »c) Delegacij brez deklet (samo fantje) je $\binom{8}{3} = \frac{8 \cdot 7 \cdot 6}{3 \cdot 2 \cdot 1} = 56$, zato je delegacij z vsaj enim dekletom $364 - 56 = 308$. 4. c) Preizkus s pravilom vsote (natanko $1$, $2$ ali $3$ dekleta): $6 \cdot \binom{8}{2} + 120 + \binom{6}{3} = 6 \cdot 28 + 120 + 20 = 308$.« -/
theorem naloga2_c :
    Nat.choose 8 3 = 8 * 7 * 6 / (3 * 2 * 1) ∧ 8 * 7 * 6 / (3 * 2 * 1) = 56 ∧ 364 - 56 = 308 ∧
    6 * Nat.choose 8 2 + 120 + Nat.choose 6 3 = 6 * 28 + 120 + 20 ∧ 6 * 28 + 120 + 20 = 308 ∧
    #(((range 14).powersetCard 3).filter (fun s => (s ∩ range 6).Nonempty)) = 308 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide +kernel⟩

/-- Naloga 2 c), korak 3: delegacij brez deklet je (8 nad 3) = 8·7·6/(3·2·1) = 56, z vsaj enim dekletom 364 − 56 = 308.
trditev: MAT-SS-4/kombinatorika#naloga2-c-brez-deklet
besedilo: »c) Delegacij brez deklet (samo fantje) je $\binom{8}{3} = \frac{8 \cdot 7 \cdot 6}{3 \cdot 2 \cdot 1} = 56$, zato je delegacij z vsaj enim dekletom $364 - 56 = 308$.« -/
theorem naloga2_c_brez_deklet : #(((range 14).powersetCard 3).filter fun s => s ∩ range 6 = ∅) = Nat.choose 8 3 ∧
    (Nat.choose 8 3 : ℚ) = 8 * 7 * 6 / (3 * 2 * 1) ∧ (8 * 7 * 6 / (3 * 2 * 1) : ℚ) = 56 ∧
    #(((range 14).powersetCard 3).filter fun s => (s ∩ range 6).Nonempty) = 364 - 56 ∧ 364 - 56 = 308 :=
  ⟨by decide +kernel, by rw [show Nat.choose 8 3 = 56 by decide]; norm_num, by norm_num, naloga2_c.2.2.2.2.2, by norm_num⟩

/-- Naloga 2 c), preizkus: z natanko 1, 2 in 3 dekleti je 6·(8 nad 2), 120 in (6 nad 3) delegacij, skupaj
6·28 + 120 + 20 = 308.
trditev: MAT-SS-4/kombinatorika#naloga2-c-preizkus
besedilo: »c) Preizkus s pravilom vsote (natanko $1$, $2$ ali $3$ dekleta): $6 \cdot \binom{8}{2} + 120 + \binom{6}{3} = 6 \cdot 28 + 120 + 20 = 308$.« -/
theorem naloga2_c_preizkus : #(((range 14).powersetCard 3).filter fun s => #(s ∩ range 6) = 1) = 6 * Nat.choose 8 2 ∧
    #(((range 14).powersetCard 3).filter fun s => #(s ∩ range 6) = 2) = 120 ∧
    #(((range 14).powersetCard 3).filter fun s => #(s ∩ range 6) = 3) = Nat.choose 6 3 ∧
    6 * Nat.choose 8 2 + 120 + Nat.choose 6 3 = 6 * 28 + 120 + 20 ∧ 6 * 28 + 120 + 20 = 308 :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide, by norm_num⟩

/-- Naloga 2 d): trojic (predsednik, namestnik, blagajnik) iz treh različnih dijakov, v katerih je predsednik eno od 6 deklet,
je 6·(13·12) = 936.
trditev: MAT-SS-4/kombinatorika#naloga2-d-trojice
besedilo: »Predsednika izberemo izmed $6$ deklet na $6$ načinov.« -/
theorem naloga2_d_trojice : #{x : Fin 14 | x < 6} = 6 ∧
    #{x : Fin 14 × Fin 14 × Fin 14 | x.1 < 6 ∧ x.2.1 ≠ x.1 ∧ x.2.2 ≠ x.1 ∧ x.2.2 ≠ x.2.1} = 936 :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- Naloga 2 d): `6·V_13^2 = 6·(13·12) = 6·156 = 936`.
trditev: MAT-SS-4/kombinatorika#naloga2-d
besedilo: »namestnika in blagajnika izmed preostalih $13$ dijakov izberemo na $V_{13}^2 = 13 \cdot 12 = 156$ načinov. Po osnovnem izreku je načinov $6 \cdot 156 = 936$.« -/
theorem naloga2_d : Fintype.card (Fin 2 ↪ Fin 13) = 13 * 12 ∧ 13 * 12 = 156 ∧ 6 * 156 = 936 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]; decide

/-- Naloga 2 (RAČUN): `14!/(3!·11!) = 364`, `6!/(2!·4!)·8 = 120`, `8!/(3!·5!) = 56`, `6·13·12 = 936`.
trditev: MAT-SS-4/kombinatorika#naloga2-racun
besedilo: »Odgovor: a) $364$ delegacij, b) $120$ delegacij, c) $308$ delegacij, d) $936$ načinov.« -/
theorem naloga2_racun :
    Nat.factorial 14 / (Nat.factorial 3 * Nat.factorial 11) = 364 ∧
    Nat.factorial 6 / (Nat.factorial 2 * Nat.factorial 4) * 8 = 120 ∧
    Nat.factorial 8 / (Nat.factorial 3 * Nat.factorial 5) = 56 ∧ 6 * 13 * 12 = 936 := by decide

/-! ## Drugače: iz vsakdanjega življenja -/

/-- Navigacija: 15! = 1 307 674 368 000 ≈ 1,3·10¹², več kot bilijon.
trditev: MAT-SS-4/kombinatorika#petnajst
besedilo: »Za $15$ postaj bi jih bilo več kot bilijon ($15! \approx 1{,}3 \cdot 10^{12}$).« -/
theorem petnajst : Nat.factorial 15 = 1307674368000 ∧ 10 ^ 12 < Nat.factorial 15 ∧
    1250000000000 ≤ Nat.factorial 15 ∧ Nat.factorial 15 < 1350000000000 := by decide

/-- Letališke oznake: tričrkovnih oznak iz 26 črk, ki se smejo ponavljati, je 26³ = 17 576.
trditev: MAT-SS-4/kombinatorika#letalisca
besedilo: »Črke se smejo ponavljati in vrstni red je pomemben, zato je oznak lahko $26^3 = 17\,576$« -/
theorem letalisca : Fintype.card (Fin 3 → Fin 26) = 26 ^ 3 ∧ 26 ^ 3 = 17576 := ⟨variacije_s_ponavljanjem 26 3, by norm_num⟩

/-- Rim: izborov 3 od 7 znamenitosti je (7 nad 3) = 35; izborov z razporedom na jutro, popoldne in večer je 210.
trditev: MAT-SS-4/kombinatorika#rim
besedilo: »katere $3$ od $7$ znamenitosti v Rimu boste obiskali v enem dnevu, imate $\binom{7}{3} = 35$ možnosti. Ko pa izbor razporedite na jutro, popoldne in večer, jih je $210$.« -/
theorem rim : #((range 7).powersetCard 3) = Nat.choose 7 3 ∧ Nat.choose 7 3 = 35 ∧
    Fintype.card (Razporedi ((range 7).powersetCard 3) 3) = 210 := by
  refine ⟨by rw [card_powersetCard, card_range], by decide, ?_⟩
  rw [(nahrbtnik 7 3).2.1, card_powersetCard, card_range]; decide

/-- Letališke oznake: 26³ = 17 576; Rim: `C(7,3) = 35`, z razporedom 210.
trditev: MAT-SS-4/kombinatorika#letalisca-rim
besedilo: »Črke se smejo ponavljati in vrstni red je pomemben, zato je oznak lahko $26^3 = 17\,576$: dovolj za vsa večja letališča na svetu. Ko s prijatelji izbirate, katere $3$ od $7$ znamenitosti v Rimu boste obiskali v enem dnevu, imate $\binom{7}{3} = 35$ možnosti. Ko pa izbor razporedite na jutro, popoldne in večer, jih je $210$.« -/
theorem letalisca_rim : Fintype.card (Fin 3 → Fin 26) = 17576 ∧ Nat.choose 7 3 = 35 ∧
    Nat.descFactorial 7 3 = 210 := by
  refine ⟨by simp, by decide, by decide⟩

/-! ## Preveri se -/

/-- Preveri se 1: izborov 4 od 12 mest je `C(12,4) = 495`.
trditev: MAT-SS-4/kombinatorika#kviz1
besedilo: »Izbiramo $4$ od $12$ brez vrstnega reda in brez ponavljanja: to je kombinacija. Vseh izborov je $\binom{12}{4}$.« -/
theorem kviz1 : #((range 12).powersetCard 4) = Nat.choose 12 4 ∧ Nat.choose 12 4 = 495 := by
  refine ⟨by rw [card_powersetCard, card_range], by decide⟩

/-- Preveri se 2: (7 nad 3) = 35 je manj kot variacij (210), a ne manj od P₄ = 4! = 24.
trditev: MAT-SS-4/kombinatorika#kviz2-manj
besedilo: »Kombinacij je manj kot variacij, a ne manj od $P_4$: $\binom{7}{3} = 35$, $P_4 = 4! = 24$.« -/
theorem kviz2_manj : Nat.choose 7 3 < Fintype.card (Fin 3 ↪ Fin 7) ∧ ¬ Nat.choose 7 3 < Nat.factorial 4 ∧
    Nat.choose 7 3 = 35 ∧ Fintype.card (Equiv.Perm (Fin 4)) = Nat.factorial 4 ∧ Nat.factorial 4 = 24 := by
  rw [(nahrbtnik 7 3).2.2, permutacije]; decide

/-- Preveri se 2: kombinacij ni nikoli več kot variacij, ker je V = k!·C; pri n = 7, k = 3 je V = 6·(7 nad 3).
trditev: MAT-SS-4/kombinatorika#kviz2-nikoli-vec
besedilo: »Kombinacij nikoli ni več kot variacij: vsak izbor da $k!$ vrstnih redov, zato je $V_7^3 = 6 \cdot \binom{7}{3}$.« -/
theorem kviz2_nikoli_vec : (∀ n k, Nat.choose n k ≤ Fintype.card (Fin k ↪ Fin n) ∧
      Fintype.card (Fin k ↪ Fin n) = Nat.factorial k * Nat.choose n k) ∧
    Fintype.card (Fin 3 ↪ Fin 7) = 6 * Nat.choose 7 3 := by
  refine ⟨fun n k => ⟨?_, (nahrbtnik n k).2.2⟩, (nahrbtnik 7 3).2.2⟩
  rw [(nahrbtnik n k).2.2]
  exact Nat.le_mul_of_pos_left _ (Nat.factorial_pos k)

/-- Preveri se 2: `P_4 = 24 < C(7,3) = 35 < V_7^3 = 210 < 7³ = 343`, in `V_7^3 = 6·C(7,3)`.
trditev: MAT-SS-4/kombinatorika#kviz2
besedilo: »$P_4 = 24$, $\binom{7}{3} = 35$, $V_7^3 = 210$, $7^3 = 343$.« -/
theorem kviz2 :
    Nat.factorial 4 = 24 ∧ Nat.choose 7 3 = 35 ∧ Nat.descFactorial 7 3 = 210 ∧ 7 ^ 3 = 343 ∧
    Nat.factorial 4 < Nat.choose 7 3 ∧ Nat.choose 7 3 < Nat.descFactorial 7 3 ∧
    Nat.descFactorial 7 3 < 7 ^ 3 ∧ Nat.descFactorial 7 3 = 6 * Nat.choose 7 3 := by decide

/-- Preveri se 3: 6! = 720, 7! = 7·6! = 5040, torej sedemkrat več.
trditev: MAT-SS-4/kombinatorika#kviz3
besedilo: »$6! = 720$, $7! = 7 \cdot 6! = 5040$.« -/
theorem kviz3 : Nat.factorial 6 = 720 ∧ Nat.factorial 7 = 7 * Nat.factorial 6 ∧ Nat.factorial 7 = 5040 := by
  decide

/-- Preveri se 4: 10⁴ = 10 000 kod; napačni odgovori 10·9·8·7 = 5040, C(10,4) = 210, 4·10 = 40.
trditev: MAT-SS-4/kombinatorika#kviz4
besedilo: »Vsako kolesce ima $10$ možnosti, vrstni red je pomemben in ponavljanje je dovoljeno: $10^4 = 10\,000$ kod.« -/
theorem kviz4 : Fintype.card (Fin 4 → Fin 10) = 10000 ∧ 10 * 9 * 8 * 7 = 5040 ∧ Nat.choose 10 4 = 210 ∧
    4 * 10 = 40 := by
  refine ⟨by simp, by decide, by decide, by decide⟩

/-- Preveri se 5: `V_10^3 = 10·9·8 = 720`; napačni odgovori C(10,3) = 120, 10³ = 1000, 10·3 = 30.
trditev: MAT-SS-4/kombinatorika#kviz5
besedilo: »Izbiramo $3$ od $10$, vrstni red je pomemben, brez ponavljanja: $V_{10}^3 = 10 \cdot 9 \cdot 8 = 720$.« -/
theorem kviz5 : Fintype.card (Fin 3 ↪ Fin 10) = 10 * 9 * 8 ∧ 10 * 9 * 8 = 720 ∧ Nat.choose 10 3 = 120 ∧
    10 ^ 3 = 1000 ∧ 10 * 3 = 30 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]; decide

/-- Preveri se 6: besed iz črk MAMA je 4!/(2!·2!) = 24/4 = 6 (besede dolžine 4 z dvema M in dvema A);
napačna sta 4! = 24 in 4!/2! = 12.
trditev: MAT-SS-4/kombinatorika#kviz6
besedilo: »Permutacije s ponavljanjem: $\frac{4!}{2! \cdot 2!} = \frac{24}{4} = 6$ (AAMM, AMAM, AMMA, MAAM, MAMA, MMAA).« -/
theorem kviz6 : #(univ.filter (fun f : Fin 4 → Fin 2 => #(univ.filter (fun i => f i = 0)) = 2)) = 6 ∧
    Nat.factorial 4 / (Nat.factorial 2 * Nat.factorial 2) = 24 / 4 ∧ 24 / 4 = 6 ∧
    Nat.factorial 4 = 24 ∧ Nat.factorial 4 / Nat.factorial 2 = 12 := by decide

/-- Preveri se 7: sladoled (5) ali torta (3): 5 + 3 = 8 možnosti (napačno 5·3 = 15).
trditev: MAT-SS-4/kombinatorika#kviz7
besedilo: »Pravilo vsote: primera se ne prekrivata, zato možnosti seštejemo: $5 + 3 = 8$.« -/
theorem kviz7 : #(range 5 ∪ ((range 8) \ (range 5))) = 5 + 3 ∧ 5 + 3 = 8 ∧ 5 * 3 = 15 := by decide

end Evklid.Lekcije.MAT_SS_4.Kombinatorika
