/-
vir: content/lessons/UNI-ULFMF-DISKRETNA1/kombinatorika.md
sha256: 946fe5e69b2da7058e8f2053afd530aab07f81069a5ac2af41570281235189ef
Model: melodija, ritem, koda ali geslo je funkcija iz mest v možnosti (`Fin k → Fin n`); urejen izbor brez ponavljanja je
injektivna preslikava `Fin k ↪ Fin n`; razvrstitev je permutacija `Equiv.Perm (Fin n)`; akord ali drug neurejen izbor je
podmnožica (`izbire n k`); ritem z udarci in premori je podmnožica dob z udarcem. Toni so 0, …, 6 (C = 0, G = 4), črke
A, C, G, T so 0, 1, 2, 3. Razlike moči množic so zapisane v celih številih, da odštevanje ni odrezano.
Ni v Leanu: zgodba o Mozartovi igri (trajanje, starost vesolja), risbe in Pascalov trikotnik kot slika, analogije in nasveti
(»preberi«, »vprašaj se«), Golayeva koda (dokazano je le število vzorcev napak), besedilni dokazi binomskega izreka
(dokazane so njihove trditve); pri treh množicah je formula v lekciji razdeljena na dve vrstici in je citirana skupaj.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.Kombinatorika

open Finset
open scoped Nat

/-- Neurejeni izbori k elementov izmed n. -/
def izbire (n k : ℕ) : Finset (Finset (Fin n)) := powersetCard k univ

/-- Zaporedja dolžine k iz n znakov, v katerih ni nobenega znaka iz S. -/
def brez {k n : ℕ} (S : Finset (Fin n)) : Finset (Fin k → Fin n) := Fintype.piFinset fun _ => Sᶜ

/-- Števila od 1 do 2520, deljiva z d. -/
def deljiva (d : ℕ) : Finset ℕ := (Ioc 0 2520).filter (d ∣ ·)

/-- Pomožno: izbir je n nad k.
pomozno -/
theorem st_izbir (n k : ℕ) : #(izbire n k) = n.choose k := by
  simp [izbire, card_powersetCard]

/-- Pomožno: zaporedij brez znakov iz S je (n - #S)^k; pripadnost pomeni, da se znaki iz S ne pojavijo.
pomozno -/
theorem st_brez {k n : ℕ} (S : Finset (Fin n)) : #(brez (k := k) S) = (n - #S) ^ k ∧
    ∀ f : Fin k → Fin n, f ∈ brez S ↔ ∀ i, f i ∉ S := by
  constructor
  · simp [brez, card_compl]
  · intro f; simp [brez]

/-- Pomožno: vsaka množica k izbranih nastane iz natanko k! urejenih izborov.
pomozno -/
theorem vrstni_redi {n k : ℕ} (s : Finset (Fin n)) (hs : #s = k) :
    #(univ.filter fun e : Fin k ↪ Fin n => univ.map e = s) = k ! := by
  have h : (univ.filter fun e : Fin k ↪ Fin n => univ.map e = s) =
      univ.image (fun σ : Fin k ≃ s => σ.toEmbedding.trans (Function.Embedding.subtype _)) := by
    ext e
    simp only [mem_filter, Finset.mem_univ, true_and, mem_image]
    constructor
    · intro he
      have hm : ∀ x, e x ∈ s := fun x => he ▸ mem_map_of_mem e (Finset.mem_univ x)
      refine ⟨Equiv.ofBijective (fun x => ⟨e x, hm x⟩) ⟨fun x y hxy => ?_, fun y => ?_⟩, ?_⟩
      · exact e.injective (congrArg Subtype.val hxy)
      · obtain ⟨y, hy⟩ := y
        rw [← he, mem_map] at hy
        obtain ⟨x, -, hx⟩ := hy
        exact ⟨x, Subtype.ext hx⟩
      · ext x; rfl
    · rintro ⟨σ, rfl⟩
      ext y
      simp only [mem_map, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨x, rfl⟩; exact (σ x).2
      · intro hy; exact ⟨σ.symm ⟨y, hy⟩, by simp⟩
  rw [h, card_image_of_injective]
  · rw [card_univ, Fintype.card_equiv (Fintype.equivOfCardEq (by simp [hs])), Fintype.card_fin]
  · intro σ τ hst
    ext x
    exact congrArg Fin.val (DFunLike.congr_fun hst x)

/-- Pomožno: vključitve in izključitve za dve množici v celih številih.
pomozno -/
theorem unija2 {α : Type*} [DecidableEq α] (A B : Finset α) :
    (#(A ∪ B) : ℤ) = #A + #B - #(A ∩ B) := by
  have := card_union_add_card_inter A B
  omega

/-- Pomožno: vključitve in izključitve za tri množice v celih številih.
pomozno -/
theorem unija3 {α : Type*} [DecidableEq α] (A B C : Finset α) :
    (#(A ∪ B ∪ C) : ℤ) = #A + #B + #C - #(A ∩ B) - #(A ∩ C) - #(B ∩ C) + #(A ∩ B ∩ C) := by
  have h1 := unija2 (A ∪ B) C
  have h2 := unija2 A B
  have h3 := unija2 (A ∩ C) (B ∩ C)
  have e1 : (A ∪ B) ∩ C = (A ∩ C) ∪ (B ∩ C) := by ext x; simp only [mem_union, mem_inter]; tauto
  have e2 : (A ∩ C) ∩ (B ∩ C) = A ∩ B ∩ C := by ext x; simp only [mem_inter]; tauto
  rw [e1] at h1
  rw [e2] at h3
  omega

/-- Pomožno: podmnožic sode moči je toliko kot lihe, po 2^(n-1).
pomozno -/
theorem sode_lihe (n : ℕ) (hn : 1 ≤ n) :
    #(univ.filter fun s : Finset (Fin n) => Even #s) = 2 ^ (n - 1) ∧
    #(univ.filter fun s : Finset (Fin n) => ¬ Even #s) = 2 ^ (n - 1) := by
  have hne : (univ : Finset (Fin n)).Nonempty := ⟨⟨0, hn⟩, Finset.mem_univ _⟩
  have h0 := Finset.sum_powerset_neg_one_pow_card_of_nonempty hne
  rw [powerset_univ, ← Finset.sum_filter_add_sum_filter_not univ (fun s : Finset (Fin n) => Even #s)] at h0
  have h1 : ∑ s ∈ univ.filter (fun s : Finset (Fin n) => Even #s), (-1 : ℤ) ^ #s =
      #(univ.filter fun s : Finset (Fin n) => Even #s) := by
    rw [Finset.sum_congr rfl fun s hs => (mem_filter.mp hs).2.neg_one_pow]; simp
  have h2 : ∑ s ∈ univ.filter (fun s : Finset (Fin n) => ¬ Even #s), (-1 : ℤ) ^ #s =
      -#(univ.filter fun s : Finset (Fin n) => ¬ Even #s) := by
    rw [Finset.sum_congr rfl fun s hs => (Nat.not_even_iff_odd.mp (mem_filter.mp hs).2).neg_one_pow]; simp
  rw [h1, h2] at h0
  have h3 := Finset.card_filter_add_card_filter_not (s := (univ : Finset (Finset (Fin n)))) (fun s => Even #s)
  rw [card_univ, Fintype.card_finset, Fintype.card_fin] at h3
  have h4 : 2 ^ n = 2 * 2 ^ (n - 1) := by rw [← pow_succ']; congr 1; omega
  omega

/-- Pomožno: zaporedja, v katerih se pojavijo vsi znaki: vsota po množicah manjkajočih znakov.
pomozno -/
theorem st_vsi_znaki (k n : ℕ) : (#(univ.filter fun f : Fin k → Fin n => ∀ a, ∃ i, f i = a) : ℤ) =
    ∑ t ∈ (univ : Finset (Fin n)).powerset, (-1 : ℤ) ^ #t * ((n - #t) ^ k : ℕ) := by
  have h := Finset.inclusion_exclusion_card_inf_compl (univ : Finset (Fin n))
    (fun a => (brez {a} : Finset (Fin k → Fin n)))
  have e : ((univ : Finset (Fin n)).inf fun a => (brez {a} : Finset (Fin k → Fin n))ᶜ) =
      univ.filter fun f : Fin k → Fin n => ∀ a, ∃ i, f i = a := by
    ext f; simp [Finset.mem_inf, (st_brez _).2]
  rw [e] at h
  rw [h]
  refine Finset.sum_congr rfl fun t _ => ?_
  have e2 : (t.inf fun a => (brez {a} : Finset (Fin k → Fin n))) = brez t := by
    ext f
    simp only [Finset.mem_inf, (st_brez _).2, mem_singleton]
    exact ⟨fun h i hi => h _ hi i rfl, fun h a ha i hi => h i (hi ▸ ha)⟩
  rw [e2, (st_brez t).1]

/-- Pomožno: kod dolžine 6 iz štirih črk, v katerih je A natanko na mestih iz s, je 3^(6 - #s).
pomozno -/
theorem st_mesta (s : Finset (Fin 6)) :
    #(univ.filter fun f : Fin 6 → Fin 4 => (univ.filter fun i => f i = 0) = s) = 3 ^ (6 - #s) := by
  have e : (univ.filter fun f : Fin 6 → Fin 4 => (univ.filter fun i => f i = 0) = s) =
      Fintype.piFinset fun i => if i ∈ s then {0} else {0}ᶜ := by
    ext f
    simp only [mem_filter, Finset.mem_univ, true_and, Fintype.mem_piFinset, Finset.ext_iff]
    refine forall_congr' fun i => ?_
    by_cases hi : i ∈ s <;> simp [hi]
  rw [e, Fintype.card_piFinset]
  have e2 : ∀ i, #(if i ∈ s then ({0} : Finset (Fin 4)) else {0}ᶜ) = if i ∈ s then 1 else 3 := by
    intro i; split_ifs <;> rfl
  simp_rw [e2]
  rw [Finset.prod_ite, prod_const_one, one_mul, prod_const, filter_not, filter_mem_eq_inter, univ_inter,
    card_sdiff_of_subset (subset_univ s), card_univ, Fintype.card_fin]

/-! ## Uvod in razlaga -/

/-- Uvod: 16 taktov po 11 različic je 176 napisanih taktov.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#napisanih-taktov
besedilo: »Skupaj je napisanih le $16 \cdot 11 = 176$ taktov.« -/
theorem napisanih_taktov : Fintype.card (Fin 16 × Fin 11) = 16 * 11 ∧ 16 * 11 = 176 := by simp

/-- Razlaga 1: ritem in zvok: 3 · 4 = 12 kombinacij.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#drevo-izbir
besedilo: »Listov je $3 \cdot 4 = 12$.« -/
theorem drevo_izbir : Fintype.card (Fin 3 × Fin 4) = 3 * 4 ∧ 3 * 4 = 12 := by simp

/-- Razlaga 1: pravilo produkta: pri vsakem od m izidov prve izbire je n izidov druge (množica T a sme biti odvisna od a,
njena moč ne). Valčkov je 11^16.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#pravilo-produkta
besedilo: »če ima prva izbira $m$ možnosti in druga, *ne glede na prvo*, $n$ možnosti, je vseh izidov $m \cdot n$. To je **pravilo produkta**. Pri valčku z igro s kockami je $16$ zaporednih izbir po $11$ možnosti, torej $11^{16}$ izidov.« -/
theorem pravilo_produkta : (∀ {α β : Type} [DecidableEq α] [DecidableEq β] (S : Finset α) (T : α → Finset β) (m n : ℕ),
      #S = m → (∀ a ∈ S, #(T a) = n) → #(S.sigma T) = m * n) ∧
    Fintype.card (Fin 16 → Fin 11) = 11 ^ 16 := by
  refine ⟨fun S T m n hS hT => ?_, by simp⟩
  rw [card_sigma, Finset.sum_congr rfl hT, sum_const, hS, smul_eq_mul]
example := pravilo_produkta.1 (range 3) (fun a => Ico a (a + 4)) 3 4 (by simp) (by simp)

/-- Razlaga 2: vrstnih redov petih skladb je 120; permutacij n predmetov je n! = n(n-1)⋯1, 0! = 1.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#permutacije
besedilo: »Vrstnih redov je $5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$. Razvrstitev vseh $n$ različnih predmetov je **permutacija**, njihovo število je $n! = n(n-1)\cdots 1$, z dogovorom $0! = 1$.« -/
theorem permutacije : Fintype.card (Equiv.Perm (Fin 5)) = 5 * 4 * 3 * 2 * 1 ∧ 5 * 4 * 3 * 2 * 1 = 120 ∧
    (∀ n : ℕ, Fintype.card (Equiv.Perm (Fin n)) = n ! ∧ n ! = ∏ i ∈ range n, (n - i)) ∧ 0 ! = 1 := by
  refine ⟨by rw [Fintype.card_perm, Fintype.card_fin]; rfl, rfl, fun n => ⟨by rw [Fintype.card_perm, Fintype.card_fin], ?_⟩, rfl⟩
  rw [← Nat.descFactorial_eq_prod_range, Nat.descFactorial_self]

/-- Razlaga 2: urejenih izborov brez ponavljanja je n(n-1)⋯(n-k+1) = n!/(n-k)!, s ponavljanjem n^k.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#variacije
besedilo: »Če zapolnimo le prvih $k$ mest izmed $n$ predmetov, se produkt ustavi po $k$ faktorjih: $n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$. Temu rečemo **variacija** (urejen izbor brez ponavljanja). Kadar se predmeti lahko ponavljajo, ima vsako mesto vseh $n$ možnosti in je izidov $n^k$.« -/
theorem variacije (n k : ℕ) (hk : k ≤ n) : Fintype.card (Fin k ↪ Fin n) = ∏ i ∈ range k, (n - i) ∧
    ((∏ i ∈ range k, (n - i) : ℕ) : ℚ) = (n ! : ℚ) / ((n - k)! : ℚ) ∧ Fintype.card (Fin k → Fin n) = n ^ k := by
  refine ⟨by simp [Fintype.card_embedding_eq, Nat.descFactorial_eq_prod_range], ?_, by simp⟩
  rw [← Nat.descFactorial_eq_prod_range, eq_div_iff (by positivity)]
  exact_mod_cast (by rw [mul_comm]; exact Nat.factorial_mul_descFactorial hk)
example := variacije 7 5 (by norm_num)

/-- Razlaga 3: urejenih trojic iz 7 tonov je 210, vsak akord nastane iz 3! = 6 trojic, akordov je 210/6 = 35.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#akordi
besedilo: »bi bilo urejenih trojic $7 \cdot 6 \cdot 5 = 210$. Akord C–E–G pa zveni enako kot G–C–E. Razvrsti vseh $210$ trojic v vrstice tako, da so v isti vrstici trojice z istimi toni: vsaka vrstica ima $3! = 6$ trojic. Vrstic je $\frac{210}{6} = 35$.« -/
theorem akordi : Fintype.card (Fin 3 ↪ Fin 7) = 7 * 6 * 5 ∧ 7 * 6 * 5 = 210 ∧
    (∀ s ∈ izbire 7 3, #(univ.filter fun e : Fin 3 ↪ Fin 7 => univ.map e = s) = 3 !) ∧ 3 ! = 6 ∧
    #(izbire 7 3) = 210 / 6 ∧ 210 / 6 = 35 := by
  refine ⟨by rw [Fintype.card_embedding_eq]; rfl, rfl, fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, rfl, ?_, rfl⟩
  rw [st_izbir]; rfl
example := akordi.2.2.1 {0, 2, 4} (by decide)

/-- Razlaga 3: neurejenih izborov k predmetov izmed n je n!/(k!(n-k)!).
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#binomski-koeficient
besedilo: »Neurejen izbor $k$ predmetov izmed $n$ je **kombinacija**, njihovo število je **binomski koeficient** $$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}.$$« -/
theorem binomski_koeficient (n k : ℕ) (hk : k ≤ n) : #(izbire n k) = n.choose k ∧
    (n.choose k : ℚ) = (n ! : ℚ) / ((k ! : ℚ) * ((n - k)! : ℚ)) := ⟨st_izbir n k, Nat.cast_choose ℚ hk⟩
example := binomski_koeficient 7 3 (by norm_num)

/-- Razlaga 3: ista formula kot samostojna enačba.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#binomski-koeficient-formula
besedilo: »$$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}.$$« -/
theorem binomski_koeficient_formula (n k : ℕ) (hk : k ≤ n) :
    (n.choose k : ℚ) = (n ! : ℚ) / ((k ! : ℚ) * ((n - k)! : ℚ)) := Nat.cast_choose ℚ hk
example := binomski_koeficient_formula 7 3 (by norm_num)

/-- Razlaga 3 (premisli): štirizvokov je toliko kot trizvokov, 35; komplement je bijekcija med izbori k in n - k.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#simetrija
besedilo: »Enako, $35$. Izbrati $4$ tone, ki zazvenijo, je isto kot izbrati $3$ tone, ki ostanejo tiho: $\binom{7}{4} = \binom{7}{3}$. Splošno $\binom{n}{k} = \binom{n}{n-k}$.« -/
theorem simetrija : #(izbire 7 4) = 35 ∧ #(izbire 7 3) = 35 ∧ Nat.choose 7 4 = Nat.choose 7 3 ∧
    (izbire 7 4).image (fun s => sᶜ) = izbire 7 3 ∧ ∀ n k : ℕ, k ≤ n → n.choose k = n.choose (n - k) := by
  refine ⟨by decide, by decide, by decide, ?_, fun n k hk => (Nat.choose_symm hk).symm⟩
  decide +kernel
example := simetrija.2.2.2.2 7 4 (by norm_num)

/-- Razlaga 4: Pascalova enakost.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#pascal
besedilo: »$$\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}.$$« -/
theorem pascal (n k : ℕ) (hn : 1 ≤ n) (hk : 1 ≤ k) : n.choose k = (n - 1).choose (k - 1) + (n - 1).choose k := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hk
  exact Nat.choose_succ_succ n k
example := pascal 4 2 (by norm_num) (by norm_num)

/-- Razlaga 4: vsota vrstice je 2^n, ker je ritmov na n dobah 2^n.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#vsota-vrstice
besedilo: »Vsota vrstice je $2^n$, saj je vseh ritmov na $n$ dobah $2^n$.« -/
theorem vsota_vrstice (n : ℕ) : ∑ k ∈ range (n + 1), n.choose k = 2 ^ n ∧ Fintype.card (Finset (Fin n)) = 2 ^ n ∧
    Fintype.card (Fin n → Bool) = 2 ^ n := ⟨Nat.sum_range_choose n, by simp, by simp⟩

/-- Razlaga 4: binomski izrek.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#binomski-izrek
besedilo: »$$(a + b)^n = \sum_{k=0}^{n} \binom{n}{k} a^k b^{n-k}.$$« -/
theorem binomski_izrek (a b : ℝ) (n : ℕ) :
    (a + b) ^ n = ∑ k ∈ range (n + 1), (n.choose k : ℝ) * a ^ k * b ^ (n - k) := by
  rw [add_pow]; exact Finset.sum_congr rfl fun k _ => by ring

/-- Razlaga 4 (premisli): izmenična vsota osme vrstice je 0; ritmov s sodo in liho udarci je po 128.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#izmenicna-vsota
besedilo: »$0$. Vzemi $a = -1$, $b = 1$: vsota je $(-1 + 1)^8 = 0^8 = 0$. Ritmov s sodim številom udarcev je torej toliko kot ritmov z lihim, po $128$.« -/
theorem izmenicna_vsota : ∑ k ∈ range 9, ((8 : ℕ).choose k : ℤ) * (-1) ^ k * 1 ^ (8 - k) = (-1 + 1) ^ 8 ∧
    (-1 + 1 : ℤ) ^ 8 = 0 ^ 8 ∧ (0 : ℤ) ^ 8 = 0 ∧
    #(univ.filter fun s : Finset (Fin 8) => Even #s) = 128 ∧ #(univ.filter fun s : Finset (Fin 8) => ¬ Even #s) = 128 :=
  ⟨by decide, by norm_num, by norm_num, (sode_lihe 8 (by norm_num)).1, (sode_lihe 8 (by norm_num)).2⟩

/-- Razlaga 5: 18 pianistov, 12 kitaristov, 5 v preseku: vsaj eno glasbilo igra 25 učencev.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#glasbena-sola
besedilo: »$18 + 12 - 5 = 25$ učencev igra vsaj eno glasbilo.« -/
theorem glasbena_sola {α : Type*} [DecidableEq α] (P K : Finset α) (hP : #P = 18) (hK : #K = 12) (h : #(P ∩ K) = 5) :
    #(P ∪ K) = 18 + 12 - 5 ∧ 18 + 12 - 5 = 25 := by
  have := unija2 P K
  omega
example := glasbena_sola (range 18) (Ico 13 25) (by decide) (by decide) (by decide)

/-- Razlaga 5: vključitve in izključitve za dve množici.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#dve-mnozici
besedilo: »$$|A \cup B| = |A| + |B| - |A \cap B|.$$« -/
theorem dve_mnozici {α : Type*} [DecidableEq α] (A B : Finset α) : (#(A ∪ B) : ℤ) = #A + #B - #(A ∩ B) := unija2 A B

/-- Razlaga 5: vključitve in izključitve za tri množice.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#tri-mnozice
besedilo: »$$|A \cup B \cup C| = |A| + |B| + |C|$$ $$\qquad - |A \cap B| - |A \cap C| - |B \cap C| + |A \cap B \cap C|.$$« -/
theorem tri_mnozice {α : Type*} [DecidableEq α] (A B C : Finset α) :
    (#(A ∪ B ∪ C) : ℤ) = #A + #B + #C - #(A ∩ B) - #(A ∩ C) - #(B ∩ C) + #(A ∩ B ∩ C) := unija3 A B C

/-! ## Rešeni primeri -/

/-- Primer 1, formula: melodij s ponavljanjem je n^k, brez ponavljanja n!/(n-k)! = n(n-1)⋯(n-k+1).
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer1-formula
besedilo: »(a) $n^k$, $\quad$ (b) $\dfrac{n!}{(n-k)!} = n(n-1)\cdots(n-k+1)$« -/
theorem primer1_formula (n k : ℕ) (hk : k ≤ n) : Fintype.card (Fin k → Fin n) = n ^ k ∧
    (Fintype.card (Fin k ↪ Fin n) : ℚ) = (n ! : ℚ) / ((n - k)! : ℚ) ∧
    (n ! : ℚ) / ((n - k)! : ℚ) = ((∏ i ∈ range k, (n - i) : ℕ) : ℚ) := by
  obtain ⟨h1, h2, h3⟩ := variacije n k hk
  exact ⟨h3, by rw [h1, h2], h2.symm⟩
example := primer1_formula 7 5 (by norm_num)

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer1-ponavljanje
besedilo: »(a) Vsako od $5$ mest ima $7$ možnosti: $7^5 = 16807$.« -/
theorem primer1_ponavljanje : Fintype.card (Fin 5 → Fin 7) = 7 ^ 5 ∧ 7 ^ 5 = 16807 := by simp

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer1-brez
besedilo: »(b) Vsako naslednje mesto ima eno možnost manj: $7 \cdot 6 \cdot 5 \cdot 4 \cdot 3 = 2520$.« -/
theorem primer1_brez : Fintype.card (Fin 5 ↪ Fin 7) = 7 * 6 * 5 * 4 * 3 ∧ 7 * 6 * 5 * 4 * 3 = 2520 :=
  ⟨by rw [Fintype.card_embedding_eq]; rfl, rfl⟩

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer1-odgovor
besedilo: »Odgovor: s ponavljanjem je $16\,807$ melodij, brez ponavljanja $2520$.« -/
theorem primer1_odgovor : Fintype.card (Fin 5 → Fin 7) = 16807 ∧ Fintype.card (Fin 5 ↪ Fin 7) = 2520 :=
  ⟨by simp, by rw [Fintype.card_embedding_eq]; rfl⟩

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer2-sopran
besedilo: »Sopranistki: $\binom{8}{2} = \frac{8 \cdot 7}{2} = 28$.« -/
theorem primer2_sopran : #(izbire 8 2) = Nat.choose 8 2 ∧ Nat.choose 8 2 = 8 * 7 / 2 ∧ 8 * 7 / 2 = 28 :=
  ⟨st_izbir 8 2, rfl, rfl⟩

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer2-alt
besedilo: »Altistki: $\binom{6}{2} = \frac{6 \cdot 5}{2} = 15$.« -/
theorem primer2_alt : #(izbire 6 2) = Nat.choose 6 2 ∧ Nat.choose 6 2 = 6 * 5 / 2 ∧ 6 * 5 / 2 = 15 :=
  ⟨st_izbir 6 2, rfl, rfl⟩

/-- Primer 2, korak 4.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer2-produkt
besedilo: »Izbiri sta neodvisni, zato množimo: $28 \cdot 15 = 420$.« -/
theorem primer2_produkt : #(izbire 8 2 ×ˢ izbire 6 2) = 28 * 15 ∧ 28 * 15 = 420 := by
  rw [card_product, st_izbir, st_izbir]; exact ⟨rfl, rfl⟩

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer2-odgovor
besedilo: »kvartet lahko sestavimo na $420$ načinov.« -/
theorem primer2_odgovor : #(izbire 8 2 ×ˢ izbire 6 2) = 420 := by
  rw [card_product, st_izbir, st_izbir]; rfl

/-- Primer 3, formula: elementov, ki niso ne v A ne v B, je N - |A| - |B| + |A ∩ B|.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-formula
besedilo: »$|\overline{A} \cap \overline{B}| = N - |A| - |B| + |A \cap B|$« -/
theorem primer3_formula {α : Type*} [Fintype α] [DecidableEq α] (A B : Finset α) :
    (#(Aᶜ ∩ Bᶜ) : ℤ) = Fintype.card α - #A - #B + #(A ∩ B) := by
  have h := unija2 A B
  have h2 := card_add_card_compl (A ∪ B)
  rw [compl_union] at h2
  omega

/-- Primer 3, korak 1: dobre melodije (s C in z G) so natanko presek komplementov; teh je N - |A ∪ B|.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-komplement
besedilo: »Dobre melodije niso ne v $A$ ne v $B$, torej ležijo v $\overline{A} \cap \overline{B}$ (črta označuje komplement). Teh je $N - |A \cup B|$« -/
theorem primer3_komplement :
    (univ.filter fun f : Fin 5 → Fin 7 => (∃ i, f i = 0) ∧ ∃ i, f i = 4) = (brez {0})ᶜ ∩ (brez {4})ᶜ ∧
    (#((brez {0} : Finset (Fin 5 → Fin 7))ᶜ ∩ (brez {4})ᶜ) : ℤ) =
      Fintype.card (Fin 5 → Fin 7) - #(brez {0} ∪ brez {4} : Finset (Fin 5 → Fin 7)) := by
  constructor
  · ext f; simp [(st_brez _).2]
  · have h2 := card_add_card_compl (brez {0} ∪ brez {4} : Finset (Fin 5 → Fin 7))
    rw [compl_union] at h2
    omega

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-vse
besedilo: »Vseh melodij: $N = 7^5 = 16807$.« -/
theorem primer3_vse : Fintype.card (Fin 5 → Fin 7) = 7 ^ 5 ∧ 7 ^ 5 = 16807 := by simp

/-- Primer 3, korak 3: melodij brez C (in enako brez G) je 6^5.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-brez-enega
besedilo: »Brez C je na voljo $6$ tonov: $|A| = 6^5 = 7776$; enako $|B| = 7776$.« -/
theorem primer3_brez_enega : #(brez {0} : Finset (Fin 5 → Fin 7)) = 6 ^ 5 ∧ 6 ^ 5 = 7776 ∧
    #(brez {4} : Finset (Fin 5 → Fin 7)) = 7776 :=
  ⟨(st_brez _).1, rfl, (st_brez _).1⟩

/-- Primer 3, korak 4: melodij brez C in brez G je 5^5.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-brez-obeh
besedilo: »Brez C in brez G ostane $5$ tonov: $|A \cap B| = 5^5 = 3125$.« -/
theorem primer3_brez_obeh : #(brez {0} ∩ brez {4} : Finset (Fin 5 → Fin 7)) = 5 ^ 5 ∧ 5 ^ 5 = 3125 := by
  have h : (brez {0} ∩ brez {4} : Finset (Fin 5 → Fin 7)) = brez {0, 4} := by
    ext f; simp [(st_brez _).2, forall_and]
  rw [h, (st_brez _).1]
  exact ⟨rfl, rfl⟩

/-- Primer 3, korak 5: dobrih melodij je 4380.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-dobre
besedilo: »Dobre: $16807 - 7776 - 7776 + 3125 = 4380$.« -/
theorem primer3_dobre : #(univ.filter fun f : Fin 5 → Fin 7 => (∃ i, f i = 0) ∧ ∃ i, f i = 4) =
    16807 - 7776 - 7776 + 3125 ∧ 16807 - 7776 - 7776 + 3125 = 4380 := by
  have h := primer3_formula (brez {0} : Finset (Fin 5 → Fin 7)) (brez {4})
  rw [primer3_komplement.1]
  rw [primer3_brez_enega.1, primer3_brez_enega.2.2, primer3_brez_obeh.1, primer3_vse.1] at h
  omega

/-- Primer 3, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer3-odgovor
besedilo: »Odgovor: C in G vsebuje $4380$ melodij.« -/
theorem primer3_odgovor : #(univ.filter fun f : Fin 5 → Fin 7 => (∃ i, f i = 0) ∧ ∃ i, f i = 4) = 4380 :=
  primer3_dobre.1.trans primer3_dobre.2

/-- Primer 4: ritmov z udarcem na prvi osminki in natanko 3 udarci je 21, brez pogoja 56.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#primer4
besedilo: »$\binom{7}{2} = \frac{7 \cdot 6}{2} = 21$. Brez pogoja bi jih bilo $\binom{8}{3} = 56$.« -/
theorem primer4 : #((izbire 8 3).filter fun s => 0 ∈ s) = Nat.choose 7 2 ∧ Nat.choose 7 2 = 7 * 6 / 2 ∧
    7 * 6 / 2 = 21 ∧ #(izbire 8 3) = Nat.choose 8 3 ∧ Nat.choose 8 3 = 56 := by
  refine ⟨?_, rfl, rfl, st_izbir 8 3, rfl⟩
  decide +kernel

/-! ## Pogoste napake in povzetek -/

/-- Napaka: 210 urejenih trojic šteje vsak akord 3! = 6-krat.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#napaka-akord
besedilo: »Kdor za trizvoke iz $7$ tonov računa $7 \cdot 6 \cdot 5 = 210$, šteje vsak akord $3! = 6$-krat.« -/
theorem napaka_akord : Fintype.card (Fin 3 ↪ Fin 7) = 7 * 6 * 5 ∧ 7 * 6 * 5 = 210 ∧ 3 ! = 6 ∧
    ∀ s : Finset (Fin 7), #s = 3 → #(univ.filter fun e : Fin 3 ↪ Fin 7 => univ.map e = s) = 6 :=
  ⟨akordi.1, rfl, rfl, fun s hs => vrstni_redi s hs⟩
example := napaka_akord.2.2.2 {0, 2, 4} (by decide)

/-- Napaka: vsota 30 je preveč, ker šteje skupne dvakrat (dejansko jih je 25).
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#napaka-presek
besedilo: »$18 + 12 = 30$ glasbenikov je preveč, ker so tisti, ki igrajo oboje, šteti dvakrat.« -/
theorem napaka_presek {α : Type*} [DecidableEq α] (P K : Finset α) (hP : #P = 18) (hK : #K = 12) (h : #(P ∩ K) = 5) :
    18 + 12 = 30 ∧ #(P ∪ K) < 30 ∧ 30 = #(P \ K) + #(K \ P) + 2 * #(P ∩ K) := by
  have h1 := unija2 P K
  have h2 := card_sdiff_add_card_inter P K
  have h3 := card_sdiff_add_card_inter K P
  rw [inter_comm] at h3
  omega
example := napaka_presek (range 18) (Ico 13 25) (by decide) (by decide) (by decide)

/-- Povzetek: pravilo produkta za neodvisni izbiri.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#povzetek-produkt
besedilo: »Pravilo produkta: zaporedne neodvisne izbire z $m$ in $n$ možnostmi dajo $m \cdot n$ izidov.« -/
theorem povzetek_produkt {α β : Type*} (S : Finset α) (T : Finset β) (m n : ℕ) (hS : #S = m) (hT : #T = n) :
    #(S ×ˢ T) = m * n := by rw [card_product, hS, hT]
example := povzetek_produkt (range 3) (range 4) 3 4 (by simp) (by simp)

/-- Povzetek: permutacije in urejeni izbori.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#povzetek-urejeni
besedilo: »Permutacije $n$ predmetov: $n!$. Urejeni izbori $k$ izmed $n$ brez ponavljanja: $\frac{n!}{(n-k)!}$; s ponavljanjem: $n^k$.« -/
theorem povzetek_urejeni (n k : ℕ) (hk : k ≤ n) : Fintype.card (Equiv.Perm (Fin n)) = n ! ∧
    (Fintype.card (Fin k ↪ Fin n) : ℚ) = (n ! : ℚ) / ((n - k)! : ℚ) ∧ Fintype.card (Fin k → Fin n) = n ^ k :=
  ⟨by rw [Fintype.card_perm, Fintype.card_fin], (primer1_formula n k hk).2.1, by simp⟩
example := povzetek_urejeni 7 5 (by norm_num)

/-- Povzetek: kombinacije in simetrija.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#povzetek-kombinacije
besedilo: »Kombinacije (vrstni red ne šteje): $\binom{n}{k} = \frac{n!}{k!(n-k)!}$; velja $\binom{n}{k} = \binom{n}{n-k}$.« -/
theorem povzetek_kombinacije (n k : ℕ) (hk : k ≤ n) : #(izbire n k) = n.choose k ∧
    (n.choose k : ℚ) = (n ! : ℚ) / ((k ! : ℚ) * ((n - k)! : ℚ)) ∧ n.choose k = n.choose (n - k) :=
  ⟨st_izbir n k, Nat.cast_choose ℚ hk, (Nat.choose_symm hk).symm⟩
example := povzetek_kombinacije 7 3 (by norm_num)

/-- Povzetek: Pascalova enakost, vsota vrstice in binomski izrek.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#povzetek-pascal
besedilo: »Pascalov trikotnik: $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$, vsota vrstice je $2^n$; binomski izrek $(a+b)^n = \sum \binom{n}{k} a^k b^{n-k}$.« -/
theorem povzetek_pascal : (∀ n k : ℕ, 1 ≤ n → 1 ≤ k → n.choose k = (n - 1).choose (k - 1) + (n - 1).choose k) ∧
    (∀ n : ℕ, ∑ k ∈ range (n + 1), n.choose k = 2 ^ n) ∧
    ∀ (a b : ℝ) (n : ℕ), (a + b) ^ n = ∑ k ∈ range (n + 1), (n.choose k : ℝ) * a ^ k * b ^ (n - k) :=
  ⟨pascal, Nat.sum_range_choose, binomski_izrek⟩
example := povzetek_pascal.1 4 2 (by norm_num) (by norm_num)

/-- Povzetek: vključitve in izključitve za dve in tri množice.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#povzetek-unija
besedilo: »Vključitve in izključitve: $|A \cup B| = |A| + |B| - |A \cap B|$; pri treh množicah še $+|A \cap B \cap C|$.« -/
theorem povzetek_unija {α : Type*} [DecidableEq α] (A B C : Finset α) : (#(A ∪ B) : ℤ) = #A + #B - #(A ∩ B) ∧
    (#(A ∪ B ∪ C) : ℤ) = #A + #B + #C - #(A ∩ B) - #(A ∩ C) - #(B ∩ C) + #(A ∩ B ∩ C) := ⟨unija2 A B, unija3 A B C⟩

/-- Za izpit: formule in izpeljava: vsak neurejen izbor nastane iz k! urejenih, zato delimo s k!.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#izpit-formule
besedilo: »definicije permutacije, variacije in kombinacije ter formule $n!$, $\frac{n!}{(n-k)!}$, $n^k$ in $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$ z izpeljavo (deljenje s $k!$);« -/
theorem izpit_formule (n k : ℕ) (hk : k ≤ n) : Fintype.card (Equiv.Perm (Fin n)) = n ! ∧
    (Fintype.card (Fin k ↪ Fin n) : ℚ) = (n ! : ℚ) / ((n - k)! : ℚ) ∧ Fintype.card (Fin k → Fin n) = n ^ k ∧
    (∀ s ∈ izbire n k, #(univ.filter fun e : Fin k ↪ Fin n => univ.map e = s) = k !) ∧
    #(izbire n k) = n.choose k ∧ (n.choose k : ℚ) = (n ! : ℚ) / ((k ! : ℚ) * ((n - k)! : ℚ)) :=
  ⟨(povzetek_urejeni n k hk).1, (povzetek_urejeni n k hk).2.1, by simp,
    fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, st_izbir n k, Nat.cast_choose ℚ hk⟩
example := izpit_formule 7 3 (by norm_num)

/-- Za izpit: simetrija in Pascalova enakost.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#izpit-simetrija
besedilo: »simetrijo $\binom{n}{k} = \binom{n}{n-k}$ in Pascalovo enakost $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$« -/
theorem izpit_simetrija (n k : ℕ) (h1 : 1 ≤ k) (hk : k ≤ n) : n.choose k = n.choose (n - k) ∧
    n.choose k = (n - 1).choose (k - 1) + (n - 1).choose k :=
  ⟨(Nat.choose_symm hk).symm, pascal n k (h1.trans hk) h1⟩
example := izpit_simetrija 7 3 (by norm_num) (by norm_num)

/-- Za izpit: vsota vrstice je 2^n, izmenična vsota je 0 za n ≥ 1.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#izpit-posledici
besedilo: »posledici $\sum_k \binom{n}{k} = 2^n$ in $\sum_k (-1)^k \binom{n}{k} = 0$ za $n \ge 1$;« -/
theorem izpit_posledici (n : ℕ) : ∑ k ∈ range (n + 1), n.choose k = 2 ^ n ∧
    (1 ≤ n → ∑ k ∈ range (n + 1), (-1 : ℤ) ^ k * (n.choose k : ℤ) = 0) := by
  refine ⟨Nat.sum_range_choose n, fun hn => ?_⟩
  rw [Int.alternating_sum_range_choose, ite_eq_right (by omega)]
example := (izpit_posledici 8).2 (by norm_num)

/-! ## Naloga 1 -/

/-- Naloga 1, korak 1: kode z vsemi štirimi črkami so komplement unije množic kod, v katerih manjka i-ta črka.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-komplement
besedilo: »Naj bo $A_i$ množica kod, v katerih manjka $i$-ta črka, $i = 1, \ldots, 4$. Iščemo $N - |A_1 \cup A_2 \cup A_3 \cup A_4|$« -/
theorem naloga1_komplement : (∀ (i : Fin 4) (f : Fin 6 → Fin 4), f ∈ brez {i} ↔ ∀ j, f j ≠ i) ∧
    (#(univ.filter fun f : Fin 6 → Fin 4 => ∀ a, ∃ i, f i = a) : ℤ) =
      Fintype.card (Fin 6 → Fin 4) - #(univ.biUnion fun i : Fin 4 => (brez {i} : Finset (Fin 6 → Fin 4))) := by
  refine ⟨fun i f => by simp [(st_brez _).2], ?_⟩
  have h : (univ.filter fun f : Fin 6 → Fin 4 => ∀ a, ∃ i, f i = a) =
      (univ.biUnion fun i : Fin 4 => (brez {i} : Finset (Fin 6 → Fin 4)))ᶜ := by
    ext f; simp [(st_brez _).2]
  have h2 := card_add_card_compl (univ.biUnion fun i : Fin 4 => (brez {i} : Finset (Fin 6 → Fin 4)))
  rw [h]
  omega

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-vse
besedilo: »Vseh kod: $N = 4^6 = 4096$.« -/
theorem naloga1_vse : Fintype.card (Fin 6 → Fin 4) = 4 ^ 6 ∧ 4 ^ 6 = 4096 := by simp

/-- Naloga 1, korak 3: kod brez j izbranih črk je (4 - j)^6, izbir je 4 nad j; štirje členi.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-cleni
besedilo: »Če manjka $j$ izbranih črk, je kod $(4 - j)^6$, izbir manjkajočih črk pa $\binom{4}{j}$. Členi: $\binom{4}{1} \cdot 3^6 = 4 \cdot 729 = 2916$, $\binom{4}{2} \cdot 2^6 = 6 \cdot 64 = 384$, $\binom{4}{3} \cdot 1^6 = 4$, $\binom{4}{4} \cdot 0^6 = 0$.« -/
theorem naloga1_cleni : (∀ j, ∀ S ∈ izbire 4 j, #(brez S : Finset (Fin 6 → Fin 4)) = (4 - j) ^ 6) ∧
    (∀ j, #(izbire 4 j) = Nat.choose 4 j) ∧
    (Nat.choose 4 1 * 3 ^ 6 = 4 * 729 ∧ 4 * 729 = 2916) ∧ (Nat.choose 4 2 * 2 ^ 6 = 6 * 64 ∧ 6 * 64 = 384) ∧
    Nat.choose 4 3 * 1 ^ 6 = 4 ∧ Nat.choose 4 4 * 0 ^ 6 = 0 := by
  refine ⟨fun j S hS => ?_, fun j => st_izbir 4 j, by decide, by decide, by decide, by decide⟩
  rw [(st_brez S).1, (mem_powersetCard.mp hS).2]
example := naloga1_cleni.1 2 {0, 1} (by decide)

/-- Naloga 1, korak 4: kod z vsemi štirimi črkami je 1560.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-a
besedilo: »Kod z vsemi štirimi črkami: $4096 - 2916 + 384 - 4 = 1560$.« -/
theorem naloga1_a : #(univ.filter fun f : Fin 6 → Fin 4 => ∀ a, ∃ i, f i = a) = 4096 - 2916 + 384 - 4 ∧
    4096 - 2916 + 384 - 4 = 1560 := by
  refine ⟨?_, rfl⟩
  have h := st_vsi_znaki 6 4
  rw [show ∑ t ∈ (univ : Finset (Fin 4)).powerset, (-1 : ℤ) ^ #t * ((4 - #t) ^ 6 : ℕ) = 1560 by decide +kernel] at h
  exact_mod_cast h

/-- Naloga 1, korak 5: parov mest je 15, sosednjih 5, nesosednjih 10.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-mesta
besedilo: »(b) Najprej izberemo mesti za A. Vseh parov mest je $\binom{6}{2} = 15$, sosednjih parov je $5$, torej nesosednjih $15 - 5 = 10$.« -/
theorem naloga1_mesta : #(izbire 6 2) = Nat.choose 6 2 ∧ Nat.choose 6 2 = 15 ∧
    #((izbire 6 2).filter fun s => ∃ i ∈ s, ∃ j ∈ s, j.val = i.val + 1) = 5 ∧
    #((izbire 6 2).filter fun s => ¬ ∃ i ∈ s, ∃ j ∈ s, j.val = i.val + 1) = 15 - 5 ∧ 15 - 5 = 10 :=
  ⟨st_izbir 6 2, rfl, by decide +kernel, by decide +kernel, rfl⟩

/-- Naloga 1, korak 6: na 4 mestih iz črk C, G, T je 81 možnosti; kod z natanko dvema nesosednjima A je 810.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-b
besedilo: »Na preostalih $4$ mestih je katerakoli od črk C, G, T: $3^4 = 81$. Po pravilu produkta: $10 \cdot 81 = 810$.« -/
theorem naloga1_b : Fintype.card (Fin 4 → Fin 3) = 3 ^ 4 ∧ 3 ^ 4 = 81 ∧ 10 * 81 = 810 ∧
    #(univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 0) = 2 ∧
      ∀ i j : Fin 6, f i = 0 → f j = 0 → j.val ≠ i.val + 1) = 10 * 81 := by
  refine ⟨by simp, rfl, rfl, ?_⟩
  have m := naloga1_mesta.2.2.2.1
  rw [Finset.card_eq_sum_card_fiberwise (f := fun f : Fin 6 → Fin 4 => univ.filter fun i => f i = 0)
    (t := (izbire 6 2).filter fun s => ¬ ∃ i ∈ s, ∃ j ∈ s, j.val = i.val + 1)]
  · rw [Finset.sum_congr rfl (g := fun _ => 81), sum_const, m, smul_eq_mul]
    intro s hs
    obtain ⟨h1, h2⟩ := mem_filter.mp hs
    have h3 := (mem_powersetCard.mp h1).2
    have h4 := st_mesta s
    rw [h3] at h4
    rw [show (81 : ℕ) = 3 ^ (6 - 2) from rfl, ← h4]
    refine congrArg Finset.card ?_
    ext f
    simp only [mem_filter, Finset.mem_univ, true_and, and_iff_right_iff_imp]
    rintro rfl
    exact ⟨h3, fun i j hi hj hij => h2 ⟨i, by simpa using hi, j, by simpa using hj, hij⟩⟩
  · intro f hf
    simp only [coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hf ⊢
    refine ⟨mem_powersetCard.mpr ⟨subset_univ _, hf.1⟩, ?_⟩
    rintro ⟨i, hi, j, hj, hij⟩
    exact hf.2 i j (by simpa using hi) (by simpa using hj) hij

/-- Naloga 1, korak 7: mest za A je 15; na 4 mestih so C, G in T vsaka vsaj enkrat na 36 načinov.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-c-ostala
besedilo: »(c) Mesti za A izberemo na $\binom{6}{2} = 15$ načinov. Na preostalih $4$ mestih morajo biti C, G in T vsaka vsaj enkrat. Vključitve in izključitve za tri množice: $3^4 - 3 \cdot 2^4 + 3 \cdot 1^4 = 81 - 48 + 3 = 36$.« -/
theorem naloga1_c_ostala : #(izbire 6 2) = Nat.choose 6 2 ∧ Nat.choose 6 2 = 15 ∧
    #(univ.filter fun f : Fin 4 → Fin 3 => ∀ a, ∃ i, f i = a) = 3 ^ 4 - 3 * 2 ^ 4 + 3 * 1 ^ 4 ∧
    3 ^ 4 - 3 * 2 ^ 4 + 3 * 1 ^ 4 = 81 - 48 + 3 ∧ 81 - 48 + 3 = 36 :=
  ⟨st_izbir 6 2, rfl, by decide +kernel, rfl, rfl⟩

/-- Naloga 1, korak 8: kod z vsemi štirimi črkami in natanko dvema A je 540.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-c
besedilo: »Skupaj: $15 \cdot 36 = 540$.« -/
theorem naloga1_c : #(univ.filter fun f : Fin 6 → Fin 4 => (∀ a, ∃ i, f i = a) ∧ #(univ.filter fun i => f i = 0) = 2) =
    15 * 36 ∧ 15 * 36 = 540 := by
  refine ⟨?_, rfl⟩
  decide +kernel

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga1-odgovor
besedilo: »Odgovor: (a) $1560$ kod, (b) $810$ kod, (c) $540$ kod.« -/
theorem naloga1_odgovor : #(univ.filter fun f : Fin 6 → Fin 4 => ∀ a, ∃ i, f i = a) = 1560 ∧
    #(univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 0) = 2 ∧
      ∀ i j : Fin 6, f i = 0 → f j = 0 → j.val ≠ i.val + 1) = 810 ∧
    #(univ.filter fun f : Fin 6 → Fin 4 => (∀ a, ∃ i, f i = a) ∧ #(univ.filter fun i => f i = 0) = 2) = 540 :=
  ⟨naloga1_a.1, naloga1_b.2.2.2, naloga1_c.1⟩

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1: Pascalova enakost.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-pascal
besedilo: »Pascalova enakost: za cela $n \ge 1$ in $1 \le k \le n - 1$ velja $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$.« -/
theorem naloga2_pascal (n k : ℕ) (hn : 1 ≤ n) (h1 : 1 ≤ k) (_hk : k ≤ n - 1) :
    n.choose k = (n - 1).choose (k - 1) + (n - 1).choose k := pascal n k hn h1
example := naloga2_pascal 4 2 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 2: k-elementnih podmnožic {1, …, n} z elementom n je C(n − 1, k − 1), brez njega C(n − 1, k); skupini sta ločeni in dasta vse.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-kombinatoricni
besedilo: »leva stran šteje $k$-elementne podmnožice množice $\{1, \ldots, n\}$. Tistih, ki vsebujejo element $n$, je $\binom{n-1}{k-1}$ (preostalih $k - 1$ elementov izberemo izmed $n - 1$); tistih, ki ga ne vsebujejo, je $\binom{n-1}{k}$. Skupini sta ločeni in skupaj dasta vse, zato seštejemo.« -/
theorem naloga2_kombinatoricni (n k : ℕ) (hn : 1 ≤ n) (hk : 1 ≤ k) : #(powersetCard k (Icc 1 n)) = n.choose k ∧
    #((powersetCard k (Icc 1 n)).filter fun s => n ∈ s) = (n - 1).choose (k - 1) ∧
    #((powersetCard k (Icc 1 n)).filter fun s => n ∉ s) = (n - 1).choose k ∧
    Disjoint ((powersetCard k (Icc 1 n)).filter fun s => n ∈ s) ((powersetCard k (Icc 1 n)).filter fun s => n ∉ s) ∧
    #(powersetCard k (Icc 1 n)) = #((powersetCard k (Icc 1 n)).filter fun s => n ∈ s) +
      #((powersetCard k (Icc 1 n)).filter fun s => n ∉ s) := by
  have h1 : #(powersetCard k (Icc 1 n)) = n.choose k := by simp
  have h2 : #((powersetCard k (Icc 1 n)).filter fun s => n ∉ s) = (n - 1).choose k := by
    have e : (powersetCard k (Icc 1 n)).filter (fun s => n ∉ s) = powersetCard k ((Icc 1 n).erase n) := by
      ext s; simp only [mem_filter, mem_powersetCard, subset_erase]; tauto
    rw [e, card_powersetCard, card_erase_of_mem (mem_Icc.mpr ⟨hn, le_refl n⟩), Nat.card_Icc, Nat.add_sub_cancel]
  have h3 := card_filter_add_card_filter_not (s := powersetCard k (Icc 1 n)) fun s => n ∈ s
  have h4 := pascal n k hn hk
  exact ⟨h1, by omega, h2, disjoint_filter_filter_not _ _ _, h3.symm⟩
example := naloga2_kombinatoricni 5 2 (by norm_num) (by norm_num)

/-- Naloga 2, korak 3: računski dokaz s fakultetami.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-racunski
besedilo: »Računski dokaz: $\frac{(n-1)!}{(k-1)!\,(n-k)!} + \frac{(n-1)!}{k!\,(n-k-1)!} = \frac{(n-1)!\,\big(k + (n - k)\big)}{k!\,(n-k)!} = \frac{n!}{k!\,(n-k)!}$.« -/
theorem naloga2_racunski (n k : ℕ) (h1 : 1 ≤ k) (hk : k ≤ n - 1) :
    ((n - 1)! : ℚ) / ((k - 1)! * (n - k)!) + ((n - 1)! : ℚ) / (k ! * (n - k - 1)!) =
      ((n - 1)! : ℚ) * (k + (n - k)) / (k ! * (n - k)!) ∧
    ((n - 1)! : ℚ) * (k + (n - k)) / (k ! * (n - k)!) = (n ! : ℚ) / (k ! * (n - k)!) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h1
  obtain ⟨m, rfl⟩ : ∃ m, n = (j + 1) + (m + 1) := ⟨n - j - 2, by omega⟩
  have e1 : j + 1 + (m + 1) - (j + 1) = m + 1 := by omega
  have e2 : j + 1 + (m + 1) - 1 = j + m + 1 := by omega
  have e3 : j + 1 + (m + 1) = (j + m + 1) + 1 := by omega
  rw [e1, e2, Nat.add_sub_cancel, Nat.add_sub_cancel]
  constructor
  · rw [Nat.factorial_succ j, Nat.factorial_succ m]
    push_cast
    field_simp
    ring
  · rw [e3, Nat.factorial_succ (j + m + 1)]
    push_cast
    ring
example := naloga2_racunski 4 2 (by norm_num) (by norm_num)

/-- Naloga 2, korak 4: binomski izrek.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-binomski
besedilo: »Binomski izrek: za poljubni števili $a$, $b$ in celo $n \ge 0$ velja $(a + b)^n = \sum_{k=0}^{n} \binom{n}{k} a^k b^{n-k}$.« -/
theorem naloga2_binomski (a b : ℝ) (n : ℕ) :
    (a + b) ^ n = ∑ k ∈ range (n + 1), (n.choose k : ℝ) * a ^ k * b ^ (n - k) := binomski_izrek a b n

/-- Naloga 2, korak 6: vsota binomskih koeficientov in število podmnožic.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-podmnozice
besedilo: »Število podmnožic: pri $a = b = 1$ je $\sum_{k=0}^{n} \binom{n}{k} = 2^n$. Ker je $\binom{n}{k}$ število podmnožic moči $k$, ima množica z $n$ elementi $2^n$ podmnožic.« -/
theorem naloga2_podmnozice (n : ℕ) : ∑ k ∈ range (n + 1), n.choose k = 2 ^ n ∧
    (∀ k, #(univ.filter fun s : Finset (Fin n) => #s = k) = n.choose k) ∧ Fintype.card (Finset (Fin n)) = 2 ^ n := by
  refine ⟨Nat.sum_range_choose n, fun k => ?_, by simp⟩
  rw [← st_izbir n k]; congr 1; ext s; simp [izbire, mem_powersetCard]

/-- Naloga 2, korak 7: izmenična vsota je 0 za n ≥ 1, zato sta vsoti pri sodih in lihih k enaki.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-izmenicna
besedilo: »Sode in lihe: pri $a = -1$, $b = 1$ je $\sum_{k=0}^{n} (-1)^k \binom{n}{k} = 0^n = 0$ za $n \ge 1$. Vsota koeficientov pri sodih $k$ je zato enaka vsoti pri lihih $k$.« -/
theorem naloga2_izmenicna (n : ℕ) (hn : 1 ≤ n) :
    ∑ k ∈ range (n + 1), (-1 : ℤ) ^ k * (n.choose k : ℤ) = 0 ^ n ∧ (0 : ℤ) ^ n = 0 ∧
    ∑ k ∈ (range (n + 1)).filter Even, (n.choose k : ℤ) = ∑ k ∈ (range (n + 1)).filter (¬ Even ·), (n.choose k : ℤ) := by
  have h0 : (0 : ℤ) ^ n = 0 := zero_pow (by omega)
  have h := (izpit_posledici n).2 hn
  refine ⟨by rw [h0, h], h0, ?_⟩
  rw [← Finset.sum_filter_add_sum_filter_not _ Even] at h
  have h1 : ∑ k ∈ (range (n + 1)).filter Even, (-1 : ℤ) ^ k * (n.choose k : ℤ) =
      ∑ k ∈ (range (n + 1)).filter Even, (n.choose k : ℤ) :=
    Finset.sum_congr rfl fun k hk => by rw [(mem_filter.mp hk).2.neg_one_pow, one_mul]
  have h2 : ∑ k ∈ (range (n + 1)).filter (¬ Even ·), (-1 : ℤ) ^ k * (n.choose k : ℤ) =
      -∑ k ∈ (range (n + 1)).filter (¬ Even ·), (n.choose k : ℤ) := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun k hk => by
      rw [(Nat.not_even_iff_odd.mp (mem_filter.mp hk).2).neg_one_pow, neg_one_mul]
  rw [h1, h2] at h
  linarith
example := naloga2_izmenicna 8 (by norm_num)

/-- Naloga 2, korak 8: podmnožic sode in lihe moči je po 2^(n-1); pri n = 0 je ena sama podmnožica, sode moči.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga2-sklep
besedilo: »Sklep: za $n \ge 1$ je podmnožic sode moči toliko kot podmnožic lihe moči, po $2^{n-1}$. Za $n = 0$ trditev ne velja: prazna množica ima eno samo podmnožico, ta je sode moči.« -/
theorem naloga2_sklep : (∀ n : ℕ, 1 ≤ n → #(univ.filter fun s : Finset (Fin n) => Even #s) = 2 ^ (n - 1) ∧
      #(univ.filter fun s : Finset (Fin n) => ¬ Even #s) = 2 ^ (n - 1)) ∧
    Fintype.card (Finset (Fin 0)) = 1 ∧ (∀ s : Finset (Fin 0), s = ∅ ∧ Even #s) ∧
    #(univ.filter fun s : Finset (Fin 0) => Even #s) ≠ #(univ.filter fun s : Finset (Fin 0) => ¬ Even #s) :=
  ⟨sode_lihe, by decide, by decide, by decide⟩
example := naloga2_sklep.1 8 (by norm_num)

/-! ## Naloga 3 -/

/-- Naloga 3, korak 1: k-ti člen razvoja je število krat x^k, zato je člen z x^5 tisti pri k = 5.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-clen
besedilo: »(a) Po binomskem izreku z $a = 2x$, $b = -3$, $n = 8$ je člen z $x^5$ enak $\binom{8}{5} (2x)^5 (-3)^3$.« -/
theorem naloga3_clen (x : ℝ) : (2 * x - 3) ^ 8 = ∑ k ∈ range 9, (Nat.choose 8 k : ℝ) * (2 * x) ^ k * (-3) ^ (8 - k) ∧
    (∀ k : ℕ, (Nat.choose 8 k : ℝ) * (2 * x) ^ k * (-3) ^ (8 - k) = (Nat.choose 8 k * 2 ^ k * (-3) ^ (8 - k)) * x ^ k) ∧
    (Nat.choose 8 5 : ℝ) * (2 * x) ^ 5 * (-3) ^ (8 - 5) = (Nat.choose 8 5 : ℝ) * (2 * x) ^ 5 * (-3) ^ 3 := by
  refine ⟨?_, fun k => by rw [mul_pow]; ring, rfl⟩
  rw [sub_eq_add_neg, binomski_izrek]

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-faktorji
besedilo: »$\binom{8}{5} = \binom{8}{3} = \frac{8 \cdot 7 \cdot 6}{6} = 56$, $2^5 = 32$, $(-3)^3 = -27$.« -/
theorem naloga3_faktorji : Nat.choose 8 5 = Nat.choose 8 3 ∧ Nat.choose 8 3 = 8 * 7 * 6 / 6 ∧ 8 * 7 * 6 / 6 = 56 ∧
    2 ^ 5 = 32 ∧ (-3 : ℤ) ^ 3 = -27 := by decide

open Polynomial in
/-- Naloga 3, korak 3: koeficient polinoma (2X - 3)^8 pri X^5.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-koeficient
besedilo: »Koeficient: $56 \cdot 32 \cdot (-27) = -48384$.« -/
theorem naloga3_koeficient : (((2 * X - 3 : ℤ[X])) ^ 8).coeff 5 = 56 * 32 * (-27) ∧ (56 * 32 * (-27) : ℤ) = -48384 := by
  refine ⟨?_, by norm_num⟩
  have h : ((2 * X - 3 : ℤ[X])) ^ 8 = C 256 * X ^ 8 + C (-3072) * X ^ 7 + C 16128 * X ^ 6 + C (-48384) * X ^ 5 +
      C 90720 * X ^ 4 + C (-108864) * X ^ 3 + C 81648 * X ^ 2 + C (-34992) * X ^ 1 + C 6561 * X ^ 0 := by
    simp only [map_neg, map_ofNat]
    ring
  rw [h]
  simp only [coeff_add, coeff_C_mul_X_pow]
  norm_num

/-- Naloga 3, korak 4: deljivost z dvema številoma je deljivost z najmanjšim skupnim večkratnikom.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-veckratniki
besedilo: »Število je v preseku natanko takrat, ko je deljivo z najmanjšim skupnim večkratnikom: $v(4, 6) = 12$, $v(4, 10) = 20$, $v(6, 10) = 30$, $v(4, 6, 10) = 60$.« -/
theorem naloga3_veckratniki : (Nat.lcm 4 6 = 12 ∧ Nat.lcm 4 10 = 20 ∧ Nat.lcm 6 10 = 30 ∧ Nat.lcm (Nat.lcm 4 6) 10 = 60) ∧
    deljiva 4 ∩ deljiva 6 = deljiva 12 ∧ deljiva 4 ∩ deljiva 10 = deljiva 20 ∧ deljiva 6 ∩ deljiva 10 = deljiva 30 ∧
    deljiva 4 ∩ deljiva 6 ∩ deljiva 10 = deljiva 60 := by
  refine ⟨by decide, ?_, ?_, ?_, ?_⟩ <;>
  · ext x; simp only [deljiva, mem_inter, mem_filter, mem_Ioc]; omega

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-moci
besedilo: »Vsa ta števila delijo $2520$, zato: $|A| = \frac{2520}{4} = 630$, $|B| = \frac{2520}{6} = 420$, $|C| = \frac{2520}{10} = 252$.« -/
theorem naloga3_moci : (4 ∣ 2520 ∧ 6 ∣ 2520 ∧ 10 ∣ 2520) ∧ (#(deljiva 4) = 2520 / 4 ∧ 2520 / 4 = 630) ∧
    (#(deljiva 6) = 2520 / 6 ∧ 2520 / 6 = 420) ∧ (#(deljiva 10) = 2520 / 10 ∧ 2520 / 10 = 252) :=
  ⟨by decide, ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩, ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩,
    ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩⟩

/-- Naloga 3, korak 6.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-preseki
besedilo: »Preseki: $|A \cap B| = \frac{2520}{12} = 210$, $|A \cap C| = \frac{2520}{20} = 126$, $|B \cap C| = \frac{2520}{30} = 84$, $|A \cap B \cap C| = \frac{2520}{60} = 42$.« -/
theorem naloga3_preseki : (#(deljiva 4 ∩ deljiva 6) = 2520 / 12 ∧ 2520 / 12 = 210) ∧
    (#(deljiva 4 ∩ deljiva 10) = 2520 / 20 ∧ 2520 / 20 = 126) ∧ (#(deljiva 6 ∩ deljiva 10) = 2520 / 30 ∧ 2520 / 30 = 84) ∧
    (#(deljiva 4 ∩ deljiva 6 ∩ deljiva 10) = 2520 / 60 ∧ 2520 / 60 = 42) := by
  obtain ⟨-, h1, h2, h3, h4⟩ := naloga3_veckratniki
  rw [h4, h1, h2, h3]
  exact ⟨⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩, ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩,
    ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩, ⟨Nat.Ioc_filter_dvd_card_eq_div _ _, rfl⟩⟩

/-- Naloga 3, korak 7.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-unija
besedilo: »Unija: $630 + 420 + 252 - 210 - 126 - 84 + 42 = 924$.« -/
theorem naloga3_unija : #(deljiva 4 ∪ deljiva 6 ∪ deljiva 10) = 630 + 420 + 252 - 210 - 126 - 84 + 42 ∧
    630 + 420 + 252 - 210 - 126 - 84 + 42 = 924 := by
  have h := unija3 (deljiva 4) (deljiva 6) (deljiva 10)
  obtain ⟨-, ⟨a, a'⟩, ⟨b, b'⟩, ⟨c, c'⟩⟩ := naloga3_moci
  obtain ⟨⟨d, d'⟩, ⟨e, e'⟩, ⟨f, f'⟩, ⟨g, g'⟩⟩ := naloga3_preseki
  omega

/-- Naloga 3, korak 8: števil, ki niso deljiva z nobenim, je 1596.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-komplement
besedilo: »Komplement: $2520 - 924 = 1596$.« -/
theorem naloga3_komplement : #((Ioc 0 2520).filter fun x => ¬ 4 ∣ x ∧ ¬ 6 ∣ x ∧ ¬ 10 ∣ x) = 2520 - 924 ∧
    2520 - 924 = 1596 := by
  refine ⟨?_, rfl⟩
  have e : (Ioc 0 2520).filter (fun x => ¬ 4 ∣ x ∧ ¬ 6 ∣ x ∧ ¬ 10 ∣ x) =
      Ioc 0 2520 \ (deljiva 4 ∪ deljiva 6 ∪ deljiva 10) := by
    ext x; simp only [deljiva, mem_sdiff, mem_union, mem_filter]; tauto
  have s : deljiva 4 ∪ deljiva 6 ∪ deljiva 10 ⊆ Ioc 0 2520 := by
    intro x; simp only [deljiva, mem_union, mem_filter]
    rintro ((h | h) | h) <;> exact h.1
  rw [e, card_sdiff_of_subset s, naloga3_unija.1, Nat.card_Ioc]

open Polynomial in
/-- Naloga 3, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#naloga3-odgovor
besedilo: »Odgovor: (a) koeficient je $-48\,384$; (b) z nobenim od števil $4$, $6$, $10$ ni deljivih $1596$ števil.« -/
theorem naloga3_odgovor : (((2 * X - 3 : ℤ[X])) ^ 8).coeff 5 = -48384 ∧
    #((Ioc 0 2520).filter fun x => ¬ 4 ∣ x ∧ ¬ 6 ∣ x ∧ ¬ 10 ∣ x) = 1596 :=
  ⟨naloga3_koeficient.1.trans naloga3_koeficient.2, naloga3_komplement.1⟩

/-! ## Drugače -/

/-- Uporaba: gesel iz 8 znakov nad 62 znaki je 62^8 ≈ 2,2 · 10^14 (na dve veljavni mesti).
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#gesla
besedilo: »Geslo iz $8$ znakov nad abecedo z $62$ znaki (velike in male črke, števke) je urejen izbor s ponavljanjem: $62^8 \approx 2{,}2 \cdot 10^{14}$ možnosti.« -/
theorem gesla : Fintype.card (Fin 8 → Fin 62) = 62 ^ 8 ∧ |(62 : ℝ) ^ 8 - 2.2 * 10 ^ 14| < 0.05 * 10 ^ 14 := by
  refine ⟨by simp, ?_⟩
  rw [abs_lt]; norm_num

/-- Uporaba: vzorcev s tremi napakami v 23 bitih je 1771.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#vzorci-treh-napak
besedilo: »v bloku s $23$ biti je $\binom{23}{3} = 1771$ vzorcev s tremi napakami.« -/
theorem vzorci_treh_napak : #(izbire 23 3) = Nat.choose 23 3 ∧ Nat.choose 23 3 = 1771 := ⟨st_izbir 23 3, by decide +kernel⟩

/-- Uporaba: vzorcev z največ tremi napakami v 23 bitih je 1 + 23 + 253 + 1771 = 2048 = 2^11.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#vzorci-najvec-treh
besedilo: »Vzorcev z največ tremi napakami je $1 + 23 + 253 + 1771 = 2048 = 2^{11}$« -/
theorem vzorci_najvec_treh : #(univ.filter fun s : Finset (Fin 23) => #s ≤ 3) = 1 + 23 + 253 + 1771 ∧
    1 + 23 + 253 + 1771 = 2048 ∧ 2048 = 2 ^ 11 := by
  refine ⟨?_, rfl, rfl⟩
  have h : (univ.filter fun s : Finset (Fin 23) => #s ≤ 3) = (range 4).biUnion fun j => izbire 23 j := by
    ext s; simp [izbire, mem_powersetCard]; omega
  rw [h, card_biUnion]
  · simp_rw [st_izbir]; decide +kernel
  · intro i _ j _ hij
    rw [Function.onFun, disjoint_left]
    intro s hi hj
    exact hij ((mem_powersetCard.mp hi).2.symm.trans (mem_powersetCard.mp hj).2)

/-- Bolj natančno: vključitve in izključitve za n množic; `inf'` je presek množic z indeksi iz neprazne množice I.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#n-mnozic
besedilo: »$$\Big|\bigcup_{i=1}^n A_i\Big| = \sum_{\emptyset \ne I \subseteq \{1,\ldots,n\}} (-1)^{|I|+1} \Big|\bigcap_{i \in I} A_i\Big|.$$« -/
theorem n_mnozic {α : Type*} [DecidableEq α] (n : ℕ) (A : Fin n → Finset α) :
    (#(univ.biUnion A) : ℤ) = ∑ I : (univ : Finset (Fin n)).powerset.filter (·.Nonempty),
      (-1) ^ (#I.1 + 1) * (#(I.1.inf' (mem_filter.1 I.2).2 A) : ℤ) :=
  Finset.inclusion_exclusion_card_biUnion univ A

/-- Bolj natančno: element, ki leži v natanko m množicah, je v natanko (m nad j) presekih velikosti j.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#prispevek
besedilo: »element, ki leži v natanko $m \ge 1$ množicah, se na desni pojavi v $\binom{m}{j}$ presekih velikosti $j$.« -/
theorem prispevek {α : Type*} [DecidableEq α] (n m j : ℕ) (A : Fin n → Finset α) (x : α)
    (hm : #(univ.filter fun i => x ∈ A i) = m) :
    #((izbire n j).filter fun I => ∀ i ∈ I, x ∈ A i) = m.choose j := by
  rw [← hm, ← card_powersetCard]
  congr 1
  ext I
  simp only [izbire, mem_filter, mem_powersetCard, true_and, subset_iff, Finset.mem_univ]
  tauto
example := prispevek 3 2 1 (fun i => range (i.val + 1)) 1 (by decide)

/-- Bolj natančno: vsota prispevkov je 1 za m ≥ 1.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#vsota-prispevkov
besedilo: »$$\sum_{j=1}^{m} (-1)^{j+1}\binom{m}{j} = 1 - (1 - 1)^m = 1,$$« -/
theorem vsota_prispevkov (m : ℕ) (hm : 1 ≤ m) :
    ∑ j ∈ Icc 1 m, (-1 : ℤ) ^ (j + 1) * (m.choose j : ℤ) = 1 - (1 - 1) ^ m ∧ (1 - (1 - 1) ^ m : ℤ) = 1 := by
  have h0 : (1 - (1 - 1) ^ m : ℤ) = 1 := by rw [sub_self, zero_pow (by omega), sub_zero]
  refine ⟨?_, h0⟩
  have h := (izpit_posledici m).2 hm
  rw [Finset.sum_range_succ'] at h
  have e : ∑ j ∈ Icc 1 m, (-1 : ℤ) ^ (j + 1) * (m.choose j : ℤ) =
      ∑ k ∈ range m, (-1 : ℤ) ^ (k + 1 + 1) * (m.choose (k + 1) : ℤ) := by
    rw [Finset.range_eq_Ico, Finset.sum_Ico_add' (fun j => (-1 : ℤ) ^ (j + 1) * (m.choose j : ℤ)) 0 m 1]
    rfl
  rw [e, h0]
  simp only [pow_succ (-1 : ℤ) (_ + 1), mul_neg, mul_one, neg_mul, Finset.sum_neg_distrib]
  simp only [pow_zero, Nat.choose_zero_right, Nat.cast_one, mul_one] at h
  linarith
example := vsota_prispevkov 3 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: urejenih izborov treh strun je 120.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz1-urejeni
besedilo: »Pri vrstnem redu bi šteli $6 \cdot 5 \cdot 4 = 120$« -/
theorem kviz1_urejeni : Fintype.card (Fin 3 ↪ Fin 6) = 6 * 5 * 4 ∧ 6 * 5 * 4 = 120 :=
  ⟨by rw [Fintype.card_embedding_eq]; rfl, rfl⟩

/-- Kviz 1: izborov s ponavljanjem je 216.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz1-ponavljanje
besedilo: »To bi bilo $6^3 = 216$; ista struna se v naboru ne more pojaviti dvakrat.« -/
theorem kviz1_ponavljanje : Fintype.card (Fin 3 → Fin 6) = 6 ^ 3 ∧ 6 ^ 3 = 216 ∧
    ∀ e : Fin 3 ↪ Fin 6, ∀ i j, i ≠ j → e i ≠ e j := ⟨by simp, rfl, fun e _ _ h => e.injective.ne h⟩
example := kviz1_ponavljanje.2.2 (Fin.castLEEmb (by norm_num)) 0 1 (by decide)

/-- Kviz 1: neurejenih izborov treh strun je 20.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz1-odgovor
besedilo: »$\binom{6}{3} = 20$ šteje neurejene izbore treh različnih strun.« -/
theorem kviz1_odgovor : Nat.choose 6 3 = 20 ∧ #(izbire 6 3) = 20 := ⟨rfl, st_izbir 6 3⟩

/-- Kviz 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz2-primerjava
besedilo: »$2^7 = 128$ je večje od $5! = 120$, čeprav le malo« -/
theorem kviz2_primerjava : 2 ^ 7 = 128 ∧ 5 ! = 120 ∧ 5 ! < 2 ^ 7 := by decide

/-- Kviz 2.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz2-binomski
besedilo: »$\binom{10}{5} = 252$.« -/
theorem kviz2_binomski : Nat.choose 10 5 = 252 := by decide

/-- Kviz 2, odgovor (tudi urejenost).
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz2-odgovor
besedilo: »$5! = 120$, $2^7 = 128$, $\binom{10}{5} = 252$.« -/
theorem kviz2_odgovor : 5 ! = 120 ∧ 2 ^ 7 = 128 ∧ Nat.choose 10 5 = 252 ∧ 5 ! < 2 ^ 7 ∧ 2 ^ 7 < Nat.choose 10 5 := by decide

/-- Kviz 3: 9 zvenečih tonov izmed 12 pomeni 3 tihe.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz3
besedilo: »$\binom{12}{9} = \binom{12}{3} = 220$, ker izbrati $9$ zvenečih tonov pomeni izbrati $3$ tihe.« -/
theorem kviz3 : Nat.choose 12 9 = Nat.choose 12 3 ∧ Nat.choose 12 3 = 220 ∧
    ∀ s : Finset (Fin 12), #s = 9 ↔ #sᶜ = 3 := by
  refine ⟨by decide +kernel, by decide +kernel, fun s => ?_⟩
  have h1 := card_add_card_compl s
  rw [Fintype.card_fin] at h1
  omega

/-- Kviz 4: vrstnih redov 6 skladb, v katerih sta skladbi 0 in 1 sosednji, je 240.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz4
besedilo: »Suita je en blok: $5! = 120$ razporedov blokov, krat $2$ vrstna reda znotraj suite, skupaj $240$.« -/
theorem kviz4 : 5 ! = 120 ∧ 120 * 2 = 240 ∧ #(univ.filter fun σ : Equiv.Perm (Fin 6) =>
    (σ 0).val + 1 = (σ 1).val ∨ (σ 1).val + 1 = (σ 0).val) = 240 := by
  refine ⟨rfl, rfl, ?_⟩
  decide +kernel

/-- Kviz 5: vsota 37 šteje presek dvakrat, zato je preostanek 3 napačen.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz5-napaka
besedilo: »Tako dobiš, če od $40$ odšteješ $22 + 15 = 37$: tistih $9$, ki počnejo oboje, si štel dvakrat.« -/
theorem kviz5_napaka {α : Type*} [DecidableEq α] (A B : Finset α) (hA : #A = 22) (hB : #B = 15) (h : #(A ∩ B) = 9) :
    22 + 15 = 37 ∧ 40 - 37 = 3 ∧ 37 = #(A \ B) + #(B \ A) + 2 * #(A ∩ B) := by
  have h2 := card_sdiff_add_card_inter A B
  have h3 := card_sdiff_add_card_inter B A
  rw [inter_comm] at h3
  omega
example := kviz5_napaka (range 22) (Ico 13 28) (by decide) (by decide) (by decide)

/-- Kviz 5: poje ali igra 28 članov, ničesar ne počne 12.
trditev: UNI-ULFMF-DISKRETNA1/kombinatorika#kviz5-odgovor
besedilo: »$|A \cup B| = 22 + 15 - 9 = 28$, torej ne počne ničesar $40 - 28 = 12$ članov.« -/
theorem kviz5_odgovor {α : Type*} [Fintype α] [DecidableEq α] (A B : Finset α) (hN : Fintype.card α = 40)
    (hA : #A = 22) (hB : #B = 15) (h : #(A ∩ B) = 9) :
    #(A ∪ B) = 22 + 15 - 9 ∧ 22 + 15 - 9 = 28 ∧ #(A ∪ B)ᶜ = 40 - 28 ∧ 40 - 28 = 12 := by
  have h1 := unija2 A B
  have h2 := card_add_card_compl (A ∪ B)
  omega
example := kviz5_odgovor (α := Fin 40) (univ.filter (·.val < 22)) (univ.filter fun i => 13 ≤ i.val ∧ i.val < 28)
  (by simp) (by decide) (by decide) (by decide)

end Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.Kombinatorika
