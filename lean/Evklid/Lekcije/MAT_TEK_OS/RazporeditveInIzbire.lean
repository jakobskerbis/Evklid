/-
vir: content/lessons/MAT-TEK-OS/razporeditve-in-izbire.md
sha256: 56e3709d5305d9ed9a758361295c6cebb5ea31dd82f60d33370911c2b4e52de6
Model: razvrstitev n elementov v vrsto je permutacija `Equiv.Perm (Fin n)`; razpored na k mest je injektivna preslikava
mest v kandidate `Fin k ↪ Fin n` (nihče ni na dveh mestih); izbira k elementov brez vrstnega reda je podmnožica s k elementi
(`powersetCard k univ`); urejen razpored e določa izbiro `univ.map e` (množica izbranih); ritmi, kode in melodije s
ponavljanjem so funkcije. V žiriji so učitelji osebe 5, 6, 7, 8 izmed oseb 0, …, 8 (učiteljice 0, …, 4).
Ni v Leanu: zgodbe, simulacija, besedilne skice mest; nasveti (»vprašaj se«, »zapiši nasprotno trditev«, »kadar je v
vprašanju vsaj en, je pogosto lažje prešteti nasprotno«); »fakulteta hitro raste« (dokazane so vrednosti); prvi kviz
(prepoznavanje, ali je vrstni red pomemben); analogija s fotografijami kot opis (dokazano je razmerje števil 6 : 1).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.RazporeditveInIzbire

open Finset
open scoped Nat

/-- Izbire k elementov izmed n brez vrstnega reda. -/
def izbire (n k : ℕ) : Finset (Finset (Fin n)) := powersetCard k univ

/-! ## Splošna pravila -/

/-- Pomožno: izbir je n nad k.
pomozno -/
theorem st_izbir (n k : ℕ) : #(izbire n k) = n.choose k := by
  simp [izbire, card_powersetCard]

/-- Pomožno: razporedov na k mest je n · (n − 1) ⋯ (n − k + 1) (padajoča fakulteta).
pomozno -/
theorem st_razporedov (n k : ℕ) : Fintype.card (Fin k ↪ Fin n) = n.descFactorial k := by
  simp [Fintype.card_embedding_eq]

/-- Pomožno: permutacij n elementov je n!.
pomozno -/
theorem st_permutacij (n : ℕ) : Fintype.card (Equiv.Perm (Fin n)) = n ! := by
  simp [Fintype.card_perm]

/-- Pomožno: vsaka množica k izbranih se med urejenimi razporedi na k mest pojavi natanko k!-krat.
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

/-- Pomožno: izbire so natanko množice izbranih v razporedih na k mest.
pomozno -/
theorem slike_so_izbire (n k : ℕ) :
    (univ.image fun e : Fin k ↪ Fin n => (univ.map e : Finset (Fin n))) = izbire n k := by
  ext s
  simp only [mem_image, Finset.mem_univ, true_and, izbire, mem_powersetCard, subset_univ]
  constructor
  · rintro ⟨e, rfl⟩; simp
  · intro hs
    have h := vrstni_redi s hs
    obtain ⟨e, he⟩ := card_pos.mp (h ▸ Nat.factorial_pos k)
    exact ⟨e, (mem_filter.mp he).2⟩

/-- Pomožno: razvrstitev n + 1 elementov, pri katerih stoji element 0 na izbranem mestu p, je n!.
pomozno -/
theorem dolocen_na_mestu (n : ℕ) (p : Fin (n + 1)) :
    #(univ.filter fun σ : Equiv.Perm (Fin (n + 1)) => σ 0 = p) = n ! := by
  have h : #(univ.filter fun σ : Equiv.Perm (Fin (n + 1)) => σ 0 = p) =
      #(({p} : Finset (Fin (n + 1))) ×ˢ (univ : Finset (Equiv.Perm (Fin n)))) := by
    refine card_equiv Equiv.Perm.decomposeFin fun σ => ?_
    obtain ⟨⟨q, e⟩, rfl⟩ := Equiv.Perm.decomposeFin.symm.surjective σ
    simp [eq_comm]
  rw [h, card_product, card_singleton, one_mul, card_univ, st_permutacij]

/-- Pomožno: dopolnilo: možnosti z lastnostjo p je toliko kot vseh minus tistih brez lastnosti p.
pomozno -/
theorem dopolnilo_pomozno {α : Type*} (s : Finset α) (p : α → Prop) [DecidablePred p] :
    #(s.filter p) = #s - #(s.filter fun x => ¬ p x) := by
  have := card_filter_add_card_filter_not (s := s) p
  omega

/-! ## Uvod in razlaga -/

/-- Uvod: stiskov rok med 5 člani in izbir 2 pesmi od 5 je obakrat 10.
trditev: MAT-TEK-OS/razporeditve-in-izbire#uvod-deset
besedilo: »Situaciji sta videti različni, a v obeh je odgovor $10$. V obeh namreč iz petih stvari izbereš dve« -/
theorem uvod_deset : #(izbire 5 2) = 10 := by decide

/-- Razlaga: tri pesmi na treh mestih: 3 · 2 · 1 = 6 seznamov ABC, ACB, BAC, BCA, CAB, CBA (A = 0, B = 1, C = 2).
trditev: MAT-TEK-OS/razporeditve-in-izbire#tri-pesmi
besedilo: »Po pravilu produkta je seznamov $3 \cdot 2 \cdot 1 = 6$: ABC, ACB, BAC, BCA, CAB, CBA.« -/
theorem tri_pesmi : Fintype.card (Equiv.Perm (Fin 3)) = 3 * 2 * 1 ∧ 3 * 2 * 1 = 6 ∧
    (univ.image fun σ : Equiv.Perm (Fin 3) => (σ 0, σ 1, σ 2)) =
      {(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)} := by
  refine ⟨by rw [st_permutacij]; rfl, rfl, by decide⟩

/-- Razlaga: pri n elementih je permutacij n · (n − 1) ⋯ 2 · 1 = n!; tabela 3! = 6, 4! = 24, 5! = 120, 6! = 720.
trditev: MAT-TEK-OS/razporeditve-in-izbire#permutacije
besedilo: »Pri $n$ elementih je permutacij $n \cdot (n - 1) \cdots 2 \cdot 1$. Ta zmnožek krajše zapišemo $n!$« -/
theorem permutacije (n : ℕ) : Fintype.card (Equiv.Perm (Fin n)) = ∏ i ∈ range n, (n - i) ∧
    ∏ i ∈ range n, (n - i) = n ! ∧ 3 ! = 6 ∧ 4 ! = 24 ∧ 5 ! = 120 ∧ 6 ! = 720 := by
  have h : ∏ i ∈ range n, (n - i) = n ! := by
    rw [← Nat.descFactorial_eq_prod_range, Nat.descFactorial_self]
  exact ⟨by rw [st_permutacij, h], h, rfl, rfl, rfl, rfl⟩

/-- Razlaga (premisli): pri vsakem od 6 mest za novo pesem se preostalih 5 razporedi na 120 načinov: 6 · 120 = 720.
trditev: MAT-TEK-OS/razporeditve-in-izbire#nova-pesem
besedilo: »Nova pesem lahko stoji na katerem koli od $6$ mest, preostalih pet pa se razporedi na $120$ načinov: $6 \cdot 120 = 720$.« -/
theorem nova_pesem : (∀ p : Fin 6, #(univ.filter fun σ : Equiv.Perm (Fin 6) => σ 0 = p) = 120) ∧
    Fintype.card (Equiv.Perm (Fin 6)) = 6 * 120 ∧ 6 * 120 = 720 :=
  ⟨fun p => dolocen_na_mestu 5 p, by rw [st_permutacij]; rfl, rfl⟩

/-- Razlaga: razvrstitev 8 pevcev na 3 mesta je 8 · 7 · 6 = 336.
trditev: MAT-TEK-OS/razporeditve-in-izbire#stopnicke
besedilo: »Razvrstitev za stopničke je $8 \cdot 7 \cdot 6 = 336$. Množimo le toliko faktorjev, kolikor je mest.« -/
theorem stopnicke : Fintype.card (Fin 3 ↪ Fin 8) = 8 * 7 * 6 ∧ 8 * 7 * 6 = 336 ∧
    ∀ n k : ℕ, Fintype.card (Fin k ↪ Fin n) = ∏ i ∈ range k, (n - i) :=
  ⟨by rw [st_razporedov]; rfl, rfl, fun n k => by rw [st_razporedov, Nat.descFactorial_eq_prod_range]⟩

/-- Razlaga: urejenih parov izmed 4 pesmi je 4 · 3 = 12.
trditev: MAT-TEK-OS/razporeditve-in-izbire#urejeni-pari
besedilo: »Najprej preštej urejene pare: $4 \cdot 3 = 12$.« -/
theorem urejeni_pari : Fintype.card (Fin 2 ↪ Fin 4) = 4 * 3 ∧ 4 * 3 = 12 :=
  ⟨by rw [st_razporedov]; rfl, rfl⟩

/-- Razlaga in tabela: vsak od parov {A,B}, {A,C}, {A,D}, {B,C}, {B,D}, {C,D} ima dva vrstna reda; izbir je 12 : 2 = 6.
trditev: MAT-TEK-OS/razporeditve-in-izbire#pari-brez-reda
besedilo: »Vsak par se pojavi v dveh vrstnih redih. Izbir brez vrstnega reda je zato $12 : 2 = 6$.« -/
theorem pari_brez_reda : izbire 4 2 = {{0, 1}, {0, 2}, {0, 3}, {1, 2}, {1, 3}, {2, 3}} ∧
    (∀ s ∈ izbire 4 2, #(univ.filter fun e : Fin 2 ↪ Fin 4 => univ.map e = s) = 2) ∧ 12 / 2 = 6 ∧
    #(izbire 4 2) = 6 :=
  ⟨by decide, fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, rfl, by decide⟩

example := pari_brez_reda.2.1 {0, 1} (by decide)

/-- Razlaga: urejenih trojic od osmih je 336 = 8 · 7 · 6, vsaka skupina da 6 vrstnih redov, skupin je 336 : 6 = 56.
trditev: MAT-TEK-OS/razporeditve-in-izbire#trojice-od-osmih
besedilo: »Pri treh pesmih od osmih je urejenih trojic $336$, enako kot razvrstitev na stopničkah ($8 \cdot 7 \cdot 6$). Skupin brez vrstnega reda je $336 : 6 = 56$.« -/
theorem trojice_od_osmih : Fintype.card (Fin 3 ↪ Fin 8) = 336 ∧ 8 * 7 * 6 = 336 ∧ #(izbire 8 3) = 336 / 6 ∧
    336 / 6 = 56 :=
  ⟨by rw [st_razporedov]; rfl, rfl, by rw [st_izbir]; rfl, rfl⟩

/-- Razlaga, formula za kombinacije: število izbir k od n je n · (n − 1) ⋯ (n − k + 1) / k!; v števcu je k faktorjev, prav
tako v k! = 1 · 2 ⋯ k. Deljenje se izide.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kombinacije-formula
besedilo: »$$\binom{n}{k} = \frac{n \cdot (n - 1) \cdots (n - k + 1)}{k!}$$« -/
theorem kombinacije_formula (n k : ℕ) : #(izbire n k) = n.choose k ∧
    n.choose k = (∏ i ∈ range k, (n - i)) / k ! ∧ k ! ∣ ∏ i ∈ range k, (n - i) ∧ k ! = ∏ i ∈ range k, (i + 1) := by
  rw [← Nat.descFactorial_eq_prod_range]
  exact ⟨st_izbir n k, Nat.choose_eq_descFactorial_div_factorial n k, Nat.factorial_dvd_descFactorial n k,
    (prod_range_add_one_eq_factorial k).symm⟩

/-- Razlaga (premisli): ista trojica se med urejenimi pojavi 3! = 3 · 2 · 1 = 6-krat; A, B, C kot ABC, ACB, BAC, BCA, CAB, CBA.
trditev: MAT-TEK-OS/razporeditve-in-izbire#sestkrat
besedilo: »Ker se ista trojica v seznamu urejenih trojic pojavi $3! = 3 \cdot 2 \cdot 1 = 6$-krat, ne trikrat. Na primer A, B, C kot ABC, ACB, BAC, BCA, CAB, CBA.« -/
theorem sestkrat : (∀ s ∈ izbire 8 3, #(univ.filter fun e : Fin 3 ↪ Fin 8 => univ.map e = s) = 3 !) ∧
    3 ! = 3 * 2 * 1 ∧ 3 * 2 * 1 = 6 ∧
    (univ.image fun σ : Equiv.Perm (Fin 3) => (σ 0, σ 1, σ 2)) =
      {(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)} :=
  ⟨fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, rfl, rfl, by decide⟩

example := sestkrat.1 {0, 1, 2} (by decide +kernel)

/-- Razlaga (simulacija n = 4, k = 2): 12 urejenih parov, 6 izbir; AB in BA dasta isto izbiro.
trditev: MAT-TEK-OS/razporeditve-in-izbire#ploscice
besedilo: »kako se $12$ ploščic zmanjša na $6$: pari AB in BA se zlijejo v enega.« -/
theorem ploscice : Fintype.card (Fin 2 ↪ Fin 4) = 12 ∧
    #(univ.image fun e : Fin 2 ↪ Fin 4 => (univ.map e : Finset (Fin 4))) = 6 ∧
    ({0, 1} : Finset (Fin 4)) = {1, 0} :=
  ⟨by rw [st_razporedov]; rfl, by rw [slike_so_izbire]; decide, by decide⟩

/-- Razlaga: ritmov s 4 udarci (boben = false, činela = true) je 16, brez činele 1, z vsaj eno činelo 16 − 1 = 15.
trditev: MAT-TEK-OS/razporeditve-in-izbire#cinela
besedilo: »Ritmov z vsaj eno činelo je $16 - 1 = 15$.« -/
theorem cinela : Fintype.card (Fin 4 → Bool) = 16 ∧ #(univ.filter fun f : Fin 4 → Bool => ∀ i, f i = false) = 1 ∧
    #(univ.filter fun f : Fin 4 → Bool => ∃ i, f i = true) = 16 - 1 ∧ 16 - 1 = 15 := by decide

/-! ## Primer 1: fotografija -/

/-- Primer 1 (formula): 4! = 4 · 3 · 2 · 1.
trditev: MAT-TEK-OS/razporeditve-in-izbire#preostali-formula
besedilo: »Permutacije preostalih: $4! = 4 \cdot 3 \cdot 2 \cdot 1$« -/
theorem preostali_formula : Fintype.card (Equiv.Perm (Fin 4)) = 4 ! ∧ 4 ! = 4 * 3 * 2 * 1 := ⟨st_permutacij 4, rfl⟩

/-- Primer 1: ostali štirje na štiri mesta: 4 · 3 · 2 · 1 = 24.
trditev: MAT-TEK-OS/razporeditve-in-izbire#ostali-stirje
besedilo: »To je permutacija štirih: $4 \cdot 3 \cdot 2 \cdot 1 = 24$.« -/
theorem ostali_stirje : Fintype.card (Equiv.Perm (Fin 4)) = 4 * 3 * 2 * 1 ∧ 4 * 3 * 2 * 1 = 24 :=
  ⟨by rw [st_permutacij]; rfl, rfl⟩

/-- Primer 1, odgovor: razvrstitev 5 glasbenikov, pri katerih je pevka (0) na sredini (mesto 2 od 0, …, 4), je 24.
trditev: MAT-TEK-OS/razporeditve-in-izbire#pevka
besedilo: »Odgovor: glasbeniki se lahko postavijo na $24$ načinov.« -/
theorem pevka : #(univ.filter fun σ : Equiv.Perm (Fin 5) => σ 0 = 2) = 24 := dolocen_na_mestu 4 2

/-! ## Primer 2: pesmi za prireditev -/

/-- Primer 2 (formula): 7 nad 3 = (7 · 6 · 5)/(3 · 2 · 1).
trditev: MAT-TEK-OS/razporeditve-in-izbire#sedem-nad-tri
besedilo: »$\binom{7}{3} = \dfrac{7 \cdot 6 \cdot 5}{3 \cdot 2 \cdot 1}$« -/
theorem sedem_nad_tri : Nat.choose 7 3 = 7 * 6 * 5 / (3 * 2 * 1) ∧ 3 * 2 * 1 ∣ 7 * 6 * 5 := by decide

/-- Primer 2, korak 1: urejenih trojic je 7 · 6 · 5 = 210.
trditev: MAT-TEK-OS/razporeditve-in-izbire#urejene-trojice
besedilo: »Urejene trojice: $7 \cdot 6 \cdot 5 = 210$.« -/
theorem urejene_trojice : Fintype.card (Fin 3 ↪ Fin 7) = 7 * 6 * 5 ∧ 7 * 6 * 5 = 210 :=
  ⟨by rw [st_razporedov]; rfl, rfl⟩

/-- Primer 2, korak 2: vsaka skupina se pojavi 3 · 2 · 1 = 6-krat.
trditev: MAT-TEK-OS/razporeditve-in-izbire#skupina-sestkrat
besedilo: »Vsaka skupina treh pesmi se med urejenimi trojicami pojavi $3 \cdot 2 \cdot 1 = 6$-krat.« -/
theorem skupina_sestkrat : (∀ s ∈ izbire 7 3,
    #(univ.filter fun e : Fin 3 ↪ Fin 7 => univ.map e = s) = 3 * 2 * 1) ∧ 3 * 2 * 1 = 6 :=
  ⟨fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, rfl⟩

example := skupina_sestkrat.1 {0, 1, 2} (by decide +kernel)

/-- Primer 2, korak 3: skupin je 210 : 6 = 35.
trditev: MAT-TEK-OS/razporeditve-in-izbire#skupin-35
besedilo: »Skupin je zato $210 : 6 = 35$.« -/
theorem skupin_35 : #(izbire 7 3) = 210 / 6 ∧ 210 / 6 = 35 := ⟨by rw [st_izbir]; rfl, rfl⟩

/-- Primer 2, odgovor.
trditev: MAT-TEK-OS/razporeditve-in-izbire#primer-2
besedilo: »Odgovor: izbir brez vrstnega reda je $35$, z vrstnim redom pa $210$.« -/
theorem primer2 : #(izbire 7 3) = 35 ∧ Fintype.card (Fin 3 ↪ Fin 7) = 210 :=
  ⟨by rw [st_izbir]; rfl, by rw [st_razporedov]; rfl⟩

/-! ## Primer 3: žirija -/

/-- Učitelji so osebe 5, 6, 7, 8 (učiteljice 0, …, 4). -/
def ucitelji : Finset (Fin 9) := {5, 6, 7, 8}

/-- Primer 3 (formula): žirij z vsaj enim učiteljem je 9 nad 3 minus 5 nad 3.
trditev: MAT-TEK-OS/razporeditve-in-izbire#zirija-formula
besedilo: »Dopolnilo: vse žirije $-$ žirije brez učitelja $= \binom{9}{3} - \binom{5}{3}$« -/
theorem zirija_formula : #((izbire 9 3).filter fun z => ∃ x ∈ z, x ∈ ucitelji) =
      #(izbire 9 3) - #((izbire 9 3).filter fun z => ¬ ∃ x ∈ z, x ∈ ucitelji) ∧
    #(izbire 9 3) = Nat.choose 9 3 ∧
    #((izbire 9 3).filter fun z => ¬ ∃ x ∈ z, x ∈ ucitelji) = Nat.choose 5 3 :=
  ⟨dopolnilo_pomozno _ _, st_izbir 9 3, by decide +kernel⟩

/-- Primer 3, korak 2: vseh žirij je (9 · 8 · 7)/(3 · 2 · 1) = 84.
trditev: MAT-TEK-OS/razporeditve-in-izbire#vse-zirije
besedilo: »Vseh žirij iz $9$ ljudi je $\dfrac{9 \cdot 8 \cdot 7}{3 \cdot 2 \cdot 1} = 84$.« -/
theorem vse_zirije : #(izbire 9 3) = 9 * 8 * 7 / (3 * 2 * 1) ∧ 9 * 8 * 7 / (3 * 2 * 1) = 84 :=
  ⟨by rw [st_izbir]; rfl, rfl⟩

/-- Primer 3, korak 3: nasprotje od »vsaj en učitelj« je »same učiteljice«; takih žirij je (5 · 4 · 3)/(3 · 2 · 1) = 10.
trditev: MAT-TEK-OS/razporeditve-in-izbire#same-uciteljice
besedilo: »Nasprotje od »vsaj en učitelj« je »same učiteljice«: $\dfrac{5 \cdot 4 \cdot 3}{3 \cdot 2 \cdot 1} = 10$.« -/
theorem same_uciteljice : (∀ z : Finset (Fin 9), (¬ ∃ x ∈ z, x ∈ ucitelji) ↔ ∀ x ∈ z, x ∉ ucitelji) ∧
    #((izbire 9 3).filter fun z => ∀ x ∈ z, x ∉ ucitelji) = 5 * 4 * 3 / (3 * 2 * 1) ∧
    5 * 4 * 3 / (3 * 2 * 1) = 10 :=
  ⟨fun z => by simp, by decide +kernel, rfl⟩

example := (same_uciteljice.1 {0}).mp (by decide) 0 (by decide)

/-- Primer 3, korak 4: 84 − 10 = 74.
trditev: MAT-TEK-OS/razporeditve-in-izbire#odstejemo
besedilo: »Odštejemo: $84 - 10 = 74$.« -/
theorem odstejemo : #((izbire 9 3).filter fun z => ∃ x ∈ z, x ∈ ucitelji) = 84 - 10 ∧ 84 - 10 = 74 := by
  refine ⟨?_, rfl⟩
  rw [zirija_formula.1, zirija_formula.2.1, zirija_formula.2.2]; rfl

/-- Primer 3, odgovor (neposredno prešteto).
trditev: MAT-TEK-OS/razporeditve-in-izbire#zirij-74
besedilo: »Odgovor: različnih žirij je $74$.« -/
theorem zirij_74 : #((izbire 9 3).filter fun z => ∃ x ∈ z, x ∈ ucitelji) = 74 := by decide +kernel

/-! ## Primer 4: melodija -/

/-- Primer 4: vseh melodij je 7 · 7 · 7 · 7 = 2401.
trditev: MAT-TEK-OS/razporeditve-in-izbire#vse-melodije
besedilo: »Vse melodije: vsak od $4$ tonov ima $7$ možnosti, torej $7 \cdot 7 \cdot 7 \cdot 7 = 2401$.« -/
theorem vse_melodije : Fintype.card (Fin 4 → Fin 7) = 7 * 7 * 7 * 7 ∧ 7 * 7 * 7 * 7 = 2401 := by simp

/-- Primer 4 (premisli): melodij s samimi različnimi toni je 7 · 6 · 5 · 4 = 840, s ponovljenim tonom 2401 − 840 = 1561.
trditev: MAT-TEK-OS/razporeditve-in-izbire#ponovljen-ton
besedilo: »Različni toni: $7 \cdot 6 \cdot 5 \cdot 4 = 840$. Melodij s ponovljenim tonom je $2401 - 840 = 1561$.« -/
theorem ponovljen_ton : #(univ.filter fun f : Fin 4 → Fin 7 => ∀ i j, i ≠ j → f i ≠ f j) = 7 * 6 * 5 * 4 ∧
    7 * 6 * 5 * 4 = 840 ∧ #(univ.filter fun f : Fin 4 → Fin 7 => ∃ i j, i ≠ j ∧ f i = f j) = 2401 - 840 ∧
    2401 - 840 = 1561 := by
  have h1 : #(univ.filter fun f : Fin 4 → Fin 7 => ∀ i j, i ≠ j → f i ≠ f j) = 840 := by
    have e : (univ.filter fun f : Fin 4 → Fin 7 => ∀ i j, i ≠ j → f i ≠ f j) =
        univ.map ⟨fun e : Fin 4 ↪ Fin 7 => (e : Fin 4 → Fin 7), DFunLike.coe_injective⟩ := by
      ext f
      simp only [mem_filter, Finset.mem_univ, true_and, mem_map, Function.Embedding.coeFn_mk]
      constructor
      · intro h; exact ⟨⟨f, fun i j hij => by_contra fun hne => h i j hne hij⟩, rfl⟩
      · rintro ⟨e, rfl⟩ i j hij he; exact hij (e.injective he)
    rw [e, card_map, card_univ, st_razporedov]; rfl
  refine ⟨by rw [h1], rfl, ?_, rfl⟩
  have h2 : (univ.filter fun f : Fin 4 → Fin 7 => ¬ ∃ i j, i ≠ j ∧ f i = f j) =
      univ.filter fun f : Fin 4 → Fin 7 => ∀ i j, i ≠ j → f i ≠ f j := by ext f; simp
  rw [dopolnilo_pomozno, card_univ, h2, h1, vse_melodije.1]

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 9 · 8 · 7 = 504 šteje vsako žirijo šestkrat.
trditev: MAT-TEK-OS/razporeditve-in-izbire#napaka-vrstni-red
besedilo: »Pri žiriji treh enakopravnih članov nekateri računajo $9 \cdot 8 \cdot 7 = 504$. Tako vsako žirijo šteješ šestkrat.« -/
theorem napaka_vrstni_red : 9 * 8 * 7 = 504 ∧ Fintype.card (Fin 3 ↪ Fin 9) = 504 ∧
    ∀ s ∈ izbire 9 3, #(univ.filter fun e : Fin 3 ↪ Fin 9 => univ.map e = s) = 6 :=
  ⟨rfl, by rw [st_razporedov]; rfl, fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2⟩

example := napaka_vrstni_red.2.2 {0, 1, 2} (by decide +kernel)

/-- Pogoste napake 2: 336 : 3 = 112 je napačno; trojica ima 3 · 2 · 1 = 6 vrstnih redov, pravilno je 56.
trditev: MAT-TEK-OS/razporeditve-in-izbire#napaka-deljenje
besedilo: »Pri treh pesmih od osmih nekdo računa $336 : 3 = 112$. Toda ista trojica ima $3 \cdot 2 \cdot 1 = 6$ vrstnih redov, ne $3$. Pravilno je $56$.« -/
theorem napaka_deljenje : 336 / 3 = 112 ∧ 3 * 2 * 1 = 6 ∧
    (∀ s ∈ izbire 8 3, #(univ.filter fun e : Fin 3 ↪ Fin 8 => univ.map e = s) = 6) ∧ #(izbire 8 3) = 56 ∧ 112 ≠ 56 :=
  ⟨rfl, rfl, fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, by rw [st_izbir]; rfl, by decide⟩

example := napaka_deljenje.2.2.1 {0, 1, 2} (by decide +kernel)

/-- Pari (izbrani učitelj, poljubna dva od ostalih osmih). -/
def zacetni : Finset (Fin 9 × Finset (Fin 9)) :=
  (ucitelji ×ˢ izbire 9 2).filter fun p => p.1 ∉ p.2

/-- Pogoste napake 3: 4 · 28 = 112 parov (učitelj, poljubna dva od ostalih); žirija z enim, dvema oziroma tremi učitelji je
šteta enkrat, dvakrat oziroma trikrat (tolikokrat, kolikor ima učiteljev).
trditev: MAT-TEK-OS/razporeditve-in-izbire#napaka-najprej-enega
besedilo: »nekdo izbere učitelja ($4$ načini) in nato poljubna dva od ostalih osmih ($28$ načinov), torej $4 \cdot 28 = 112$. Žirijo z dvema učiteljema tako šteje dvakrat, ker je vsak od njiju lahko »prvi«, žirijo s tremi učitelji pa trikrat.« -/
theorem napaka_najprej_enega : #ucitelji = 4 ∧ #(izbire 8 2) = 28 ∧ 4 * 28 = 112 ∧ #zacetni = 4 * 28 ∧
    ∀ z ∈ izbire 9 3, #(zacetni.filter fun p => insert p.1 p.2 = z) = #(z ∩ ucitelji) :=
  ⟨by decide, by decide +kernel, rfl, by decide +kernel, by decide +kernel⟩

example := napaka_najprej_enega.2.2.2.2 {0, 5, 6} (by decide +kernel)

/-- Pogoste napake 4: nasprotje od »vsaj en učitelj« je »nobenega učitelja«; »natanko en učitelj« (40 žirij) ni nasprotje,
saj taka žirija učitelja ima.
trditev: MAT-TEK-OS/razporeditve-in-izbire#napacno-dopolnilo
besedilo: »Nasprotje od »vsaj en učitelj« ni »natanko en učitelj«, ampak »nobenega učitelja«.« -/
theorem napacno_dopolnilo : (∀ z : Finset (Fin 9), ¬ (1 ≤ #(z ∩ ucitelji)) ↔ #(z ∩ ucitelji) = 0) ∧
    (∀ z : Finset (Fin 9), #(z ∩ ucitelji) = 1 → 1 ≤ #(z ∩ ucitelji)) ∧
    #((izbire 9 3).filter fun z => #(z ∩ ucitelji) = 1) = 40 :=
  ⟨fun z => by omega, fun z h => by omega, by decide +kernel⟩

example := napacno_dopolnilo.2.1 {0, 1, 5} (by decide)

/-- Pogoste napake 5: 5! ni vsota 15, ampak zmnožek 120.
trditev: MAT-TEK-OS/razporeditve-in-izbire#napaka-fakulteta
besedilo: »$5!$ ni $5 + 4 + 3 + 2 + 1 = 15$, ampak $5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$.« -/
theorem napaka_fakulteta : 5 + 4 + 3 + 2 + 1 = 15 ∧ 5 ! ≠ 15 ∧ 5 ! = 5 * 4 * 3 * 2 * 1 ∧ 5 * 4 * 3 * 2 * 1 = 120 := by
  decide

/-! ## Povzetek -/

/-- Povzetek: n različnih elementov razporedimo na n! = n · (n − 1) ⋯ 1 načinov.
trditev: MAT-TEK-OS/razporeditve-in-izbire#povzetek-permutacije
besedilo: »$n$ različnih elementov razporedimo v vrsto na $n! = n \cdot (n - 1) \cdots 1$ načinov.« -/
theorem povzetek_permutacije {α : Type*} [Fintype α] [DecidableEq α] :
    Fintype.card (α ≃ Fin (Fintype.card α)) = (Fintype.card α)! ∧
    ∀ n : ℕ, n ! = ∏ i ∈ range n, (n - i) :=
  ⟨Fintype.card_equiv (Fintype.equivFin α), fun n => (permutacije n).2.1.symm⟩

/-- Povzetek: razporedov na k mest od n kandidatov je n · (n − 1) ⋯ (n − k + 1), produkt s k faktorji.
trditev: MAT-TEK-OS/razporeditve-in-izbire#povzetek-razporedi
besedilo: »od $n$ kandidatov: $n \cdot (n - 1) \cdots (n - k + 1)$, toliko faktorjev, kolikor je mest.« -/
theorem povzetek_razporedi (n k : ℕ) : Fintype.card (Fin k ↪ Fin n) = ∏ i ∈ range k, (n - i) ∧ #(range k) = k :=
  ⟨stopnicke.2.2 n k, card_range k⟩

/-- Povzetek: vsaka skupina k izbranih ima k! vrstnih redov, zato je urejenih razporedov k!-krat toliko kot skupin in
n nad k = n(n − 1)⋯(n − k + 1)/k!.
trditev: MAT-TEK-OS/razporeditve-in-izbire#povzetek-kombinacije
besedilo: »urejene izbire delimo s $k!$, ker ima vsaka skupina $k!$ vrstnih redov: $\binom{n}{k} = \dfrac{n(n-1)\cdots(n-k+1)}{k!}$.« -/
theorem povzetek_kombinacije (n k : ℕ) :
    (∀ s ∈ izbire n k, #(univ.filter fun e : Fin k ↪ Fin n => univ.map e = s) = k !) ∧
    #(izbire n k) = Fintype.card (Fin k ↪ Fin n) / k ! ∧
    n.choose k = (∏ i ∈ range k, (n - i)) / k ! := by
  refine ⟨fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, ?_, (kombinacije_formula n k).2.1⟩
  rw [st_izbir, st_razporedov, Nat.choose_eq_descFactorial_div_factorial]

example := (povzetek_kombinacije 4 2).1 {0, 1} (by decide)

/-- Povzetek, dopolnilo: možnosti z »vsaj enim« je toliko kot vseh minus tistih brez; enako za »ne vsi«.
trditev: MAT-TEK-OS/razporeditve-in-izbire#dopolnilo
besedilo: »pri »vsaj en« ali »ne vsi« preštej vse in odštej nasprotne primere.« -/
theorem dopolnilo {α β : Type*} (s : Finset α) (T : Finset β) (r : α → β → Prop) [∀ x y, Decidable (r x y)] :
    #(s.filter fun x => ∃ y ∈ T, r x y) = #s - #(s.filter fun x => ∀ y ∈ T, ¬ r x y) ∧
    #(s.filter fun x => ¬ ∀ y ∈ T, r x y) = #s - #(s.filter fun x => ∀ y ∈ T, r x y) := by
  constructor
  · rw [dopolnilo_pomozno]; simp
  · rw [dopolnilo_pomozno]; simp

example := dopolnilo (univ : Finset (Fin 3)) (univ : Finset (Fin 3)) (fun x y => x = y)

/-- Točke (i, i²) na paraboli: nobene tri niso na isti premici.
pomozno -/
theorem parabola (n : ℕ) (i j k : Fin n) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    ¬ Collinear ℝ {(!₂[(i : ℝ), (i : ℝ) ^ 2] : EuclideanSpace ℝ (Fin 2)), !₂[(j : ℝ), (j : ℝ) ^ 2], !₂[(k : ℝ), (k : ℝ) ^ 2]} := by
  intro h
  rw [collinear_iff_of_mem (p₀ := !₂[(i : ℝ), (i : ℝ) ^ 2]) (by simp)] at h
  obtain ⟨v, hv⟩ := h
  obtain ⟨r, hr⟩ := hv !₂[(j : ℝ), (j : ℝ) ^ 2] (by simp)
  obtain ⟨s, hs⟩ := hv !₂[(k : ℝ), (k : ℝ) ^ 2] (by simp)
  have r0 := congrArg (fun v => v 0) hr
  have r1 := congrArg (fun v => v 1) hr
  have s0 := congrArg (fun v => v 0) hs
  have s1 := congrArg (fun v => v 1) hs
  simp at r0 r1 s0 s1
  have e : ((j : ℝ) - i) * ((k : ℝ) - i) * ((k : ℝ) - j) = 0 := by
    have a1 : (j : ℝ) - i = r * v 0 := by linarith
    have a2 : (j : ℝ) ^ 2 - i ^ 2 = r * v 1 := by linarith
    have a3 : (k : ℝ) - i = s * v 0 := by linarith
    have a4 : (k : ℝ) ^ 2 - i ^ 2 = s * v 1 := by linarith
    have : ((j : ℝ) - i) * ((k : ℝ) ^ 2 - i ^ 2) = ((k : ℝ) - i) * ((j : ℝ) ^ 2 - i ^ 2) := by
      rw [a1, a2, a3, a4]; ring
    linear_combination this
  have inj : ∀ a b : Fin n, a ≠ b → ((a : ℕ) : ℝ) - (b : ℕ) ≠ 0 := fun a b hab hc =>
    hab (Fin.ext (by exact_mod_cast sub_eq_zero.1 hc))
  exact mul_ne_zero (mul_ne_zero (inj _ _ hij.symm) (inj _ _ hik.symm)) (inj _ _ hjk.symm) e

/-- Povzetek: neurejenih parov (stiski rok, tekme vsak z vsakim) med n osebami je n nad 2; premic skozi po dve od n
različnih točk ravnine, od katerih nobene tri niso na isti premici, je prav tako n nad 2.
trditev: MAT-TEK-OS/razporeditve-in-izbire#stiski-tekme-premice
besedilo: »Stiski rok med $n$ ljudmi, tekme »vsak z vsakim«, premice skozi $n$ točk (nobene tri na isti premici): vse so $\binom{n}{2}$.« -/
theorem stiski_tekme_premice (n : ℕ) (P : Fin n → EuclideanSpace ℝ (Fin 2)) (hP : Function.Injective P)
    (h : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → ¬ Collinear ℝ {P i, P j, P k}) :
    #(izbire n 2) = n.choose 2 ∧
    {L | ∃ i j, P i ≠ P j ∧ L = affineSpan ℝ {P i, P j}}.ncard = n.choose 2 := by
  classical
  refine ⟨st_izbir n 2, ?_⟩
  have hinj : Set.InjOn (fun s : Finset (Fin n) => affineSpan ℝ (P '' s)) (izbire n 2 : Set (Finset (Fin n))) := by
    intro s hs t ht hst
    have hs2 := (mem_powersetCard.mp (mem_coe.mp hs)).2
    have ht2 := (mem_powersetCard.mp (mem_coe.mp ht)).2
    refine (eq_of_subset_of_card_le (fun k hk => ?_) (by rw [hs2, ht2])).symm
    by_contra hks
    obtain ⟨i, j, hij, rfl⟩ := card_eq_two.mp hs2
    simp only [mem_insert, mem_singleton, not_or] at hks
    refine h k i j hks.1 hks.2 hij (collinear_insert_of_mem_affineSpan_pair ?_)
    have hk' : P k ∈ affineSpan ℝ (P '' t) := subset_affineSpan ℝ _ (Set.mem_image_of_mem P (mem_coe.mpr hk))
    have hst' : affineSpan ℝ (P '' (({i, j} : Finset (Fin n)) : Set (Fin n))) = affineSpan ℝ (P '' t) := hst
    rw [← hst'] at hk'
    simpa [Set.image_insert_eq] using hk'
  have hset : {L | ∃ i j, P i ≠ P j ∧ L = affineSpan ℝ {P i, P j}} =
      ((izbire n 2).image (fun s : Finset (Fin n) => affineSpan ℝ (P '' s)) : Set (AffineSubspace ℝ _)) := by
    ext L
    simp only [Set.mem_ofPred_eq, coe_image, Set.mem_image, mem_coe]
    constructor
    · rintro ⟨i, j, hij, rfl⟩
      refine ⟨{i, j}, mem_powersetCard.mpr ⟨subset_univ _, card_pair fun e => hij (e ▸ rfl)⟩, ?_⟩
      simp [Set.image_insert_eq]
    · rintro ⟨s, hs, rfl⟩
      obtain ⟨i, j, hij, rfl⟩ := card_eq_two.mp (mem_powersetCard.mp hs).2
      exact ⟨i, j, fun e => hij (hP e), by simp [Set.image_insert_eq]⟩
  rw [hset, Set.ncard_coe_finset, card_image_of_injOn hinj, st_izbir]

example := stiski_tekme_premice 5 (fun i => !₂[(i : ℝ), (i : ℝ) ^ 2])
  (fun i j hij => Fin.ext (by simpa using congrArg (fun v => v 0) hij)) (parabola 5)

/-! ## Drugače -/

/-- Analogija: skupina treh ljudi da 3! = 6 fotografij na stopničkah, zato je selfijev šestkrat manj kot takih fotografij.
trditev: MAT-TEK-OS/razporeditve-in-izbire#selfie
besedilo: »lahko »razstaviš« na $3! = 6$ fotografij na stopničkah. Zato je selfijev šestkrat manj kot fotografij na stopničkah.« -/
theorem selfie (n : ℕ) : (∀ s ∈ izbire n 3, #(univ.filter fun e : Fin 3 ↪ Fin n => univ.map e = s) = 3 !) ∧
    3 ! = 6 ∧ Fintype.card (Fin 3 ↪ Fin n) = 6 * #(izbire n 3) := by
  refine ⟨fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, rfl, ?_⟩
  rw [st_izbir, st_razporedov, Nat.descFactorial_eq_factorial_mul_choose]; rfl

example := (selfie 3).1 {0, 1, 2} (by decide)

/-- Vsakdanje življenje: 3 dodatki izmed 8: (8 · 7 · 6)/(3 · 2 · 1) = 56 pic.
trditev: MAT-TEK-OS/razporeditve-in-izbire#pica
besedilo: »Pic je $\dfrac{8 \cdot 7 \cdot 6}{3 \cdot 2 \cdot 1} = 56$.« -/
theorem pica : #(izbire 8 3) = 8 * 7 * 6 / (3 * 2 * 1) ∧ 8 * 7 * 6 / (3 * 2 * 1) = 56 := ⟨by rw [st_izbir]; rfl, rfl⟩

/-- Vsakdanje življenje: v ligi s 6 ekipami je (6 · 5)/2 = 15 tekem.
trditev: MAT-TEK-OS/razporeditve-in-izbire#liga
besedilo: »Tekem je $\dfrac{6 \cdot 5}{2} = 15$, ker je tekma A proti B ista kot B proti A.« -/
theorem liga : #(izbire 6 2) = 6 * 5 / 2 ∧ 6 * 5 / 2 = 15 ∧ ∀ a b : Fin 6, ({a, b} : Finset (Fin 6)) = {b, a} :=
  ⟨by rw [st_izbir]; rfl, rfl, fun a b => pair_comm a b⟩

/-- Vsakdanje življenje: razporedov 5 dni med 6 učencev, vsak dan drug, je 6 · 5 · 4 · 3 · 2 = 720.
trditev: MAT-TEK-OS/razporeditve-in-izbire#tabla
besedilo: »Dnevi so različni, zato je vrstni red pomemben: $6 \cdot 5 \cdot 4 \cdot 3 \cdot 2 = 720$ razporedov.« -/
theorem tabla : Fintype.card (Fin 5 ↪ Fin 6) = 6 * 5 * 4 * 3 * 2 ∧ 6 * 5 * 4 * 3 * 2 = 720 :=
  ⟨by rw [st_razporedov]; rfl, rfl⟩

/-- Vsakdanje življenje: PIN-kod je 10 000, brez ničle 9 · 9 · 9 · 9 = 6561, z vsaj eno ničlo 10 000 − 6561 = 3439.
trditev: MAT-TEK-OS/razporeditve-in-izbire#geslo
besedilo: »štirimestna PIN-koda z vsaj eno ničlo: vseh kod je $10\,000$, kod brez ničle $9 \cdot 9 \cdot 9 \cdot 9 = 6561$, kod z ničlo pa $10\,000 - 6561 = 3439$.« -/
theorem geslo : Fintype.card (Fin 4 → Fin 10) = 10000 ∧
    #(univ.filter fun f : Fin 4 → Fin 10 => ∀ i, f i ≠ 0) = 9 * 9 * 9 * 9 ∧ 9 * 9 * 9 * 9 = 6561 ∧
    #(univ.filter fun f : Fin 4 → Fin 10 => ∃ i, f i = 0) = 10000 - 6561 ∧ 10000 - 6561 = 3439 := by
  have h1 : #(univ.filter fun f : Fin 4 → Fin 10 => ∀ i, f i ≠ 0) = 6561 := by
    have : (univ.filter fun f : Fin 4 → Fin 10 => ∀ i, f i ≠ 0) =
        Fintype.piFinset fun _ => (univ.erase 0 : Finset (Fin 10)) := by
      ext f; simp
    rw [this, Fintype.card_piFinset]; simp
  refine ⟨by simp, by rw [h1], rfl, ?_, rfl⟩
  have h2 : (univ.filter fun f : Fin 4 → Fin 10 => ¬ ∃ i, f i = 0) =
      univ.filter fun f : Fin 4 → Fin 10 => ∀ i, f i ≠ 0 := by ext f; simp
  have h3 : Fintype.card (Fin 4 → Fin 10) = 10000 := by simp
  rw [dopolnilo_pomozno, card_univ, h2, h1, h3]

/-! ## Preveri se -/

/-- Kviz 2: vrstnih redov 4 pesmi je 4! = 24 (ne 4).
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-a
besedilo: »$A = 4! = 24$, ni $4$.« -/
theorem kviz_a : Fintype.card (Equiv.Perm (Fin 4)) = 4 ! ∧ 4 ! = 24 ∧ 24 ≠ 4 := ⟨st_permutacij 4, rfl, by decide⟩

/-- Kviz 2: trimestnih kod iz treh števk je 3 · 3 · 3 = 27 > 24.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-c
besedilo: »Pri $C$ ima vsako od treh mest po $3$ možnosti: $3 \cdot 3 \cdot 3 = 27$, kar je več kot $24$.« -/
theorem kviz_c : Fintype.card (Fin 3 → Fin 3) = 3 * 3 * 3 ∧ 3 * 3 * 3 = 27 ∧ 27 > 24 := by simp

/-- Kviz 2: B = 15, A = 24, C = 27, torej B < A < C.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-razvrsti
besedilo: »$B = \dfrac{6 \cdot 5}{2} = 15$, $A = 4 \cdot 3 \cdot 2 \cdot 1 = 24$, $C = 3 \cdot 3 \cdot 3 = 27$.« -/
theorem kviz_razvrsti : #(izbire 6 2) = 6 * 5 / 2 ∧ 6 * 5 / 2 = 15 ∧
    Fintype.card (Equiv.Perm (Fin 4)) = 4 * 3 * 2 * 1 ∧ 4 * 3 * 2 * 1 = 24 ∧
    Fintype.card (Fin 3 → Fin 3) = 3 * 3 * 3 ∧ 3 * 3 * 3 = 27 ∧ 15 < 24 ∧ 24 < 27 :=
  ⟨liga.1, rfl, by rw [st_permutacij]; rfl, rfl, kviz_c.1, rfl, by decide, by decide⟩

/-- Kviz 3: 6! = 6 · 5! = 6 · 120 = 720 (splošno (n + 1)! = (n + 1) · n!).
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-sesta-pesem
besedilo: »$6! = 6 \cdot 5! = 6 \cdot 120 = 720$.« -/
theorem kviz_sesta_pesem : Fintype.card (Equiv.Perm (Fin 6)) = 6 * Fintype.card (Equiv.Perm (Fin 5)) ∧
    6 ! = 6 * 5 ! ∧ 6 * 5 ! = 6 * 120 ∧ 6 * 120 = 720 ∧ ∀ n : ℕ, (n + 1)! = (n + 1) * n ! :=
  ⟨by rw [st_permutacij, st_permutacij]; rfl, rfl, rfl, rfl, Nat.factorial_succ⟩

/-- Kviz 4: 8 · 8 parov vsebuje 8 parov človeka s samim seboj in vsakega od 28 parov dvakrat.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-osem-krat-osem
besedilo: »$8 \cdot 8$ šteje tudi stisk s samim seboj in vsak par dvakrat.« -/
theorem kviz_osem_krat_osem : Fintype.card (Fin 8 × Fin 8) = 8 * 8 ∧
    #(univ.filter fun p : Fin 8 × Fin 8 => p.1 = p.2) = 8 ∧
    (∀ s ∈ izbire 8 2, #(univ.filter fun p : Fin 8 × Fin 8 => ({p.1, p.2} : Finset (Fin 8)) = s) = 2) ∧
    8 * 8 = 8 + 2 * #(izbire 8 2) :=
  ⟨by simp, by decide +kernel, by decide +kernel, by decide +kernel⟩

example := kviz_osem_krat_osem.2.2.1 {0, 1} (by decide +kernel)

/-- Kviz 4: 8 · 7 urejenih parov šteje vsak stisk dvakrat.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-osem-krat-sedem
besedilo: »$8 \cdot 7$ šteje vsak stisk dvakrat: Ana–Bor in Bor–Ana sta isti stisk. Deli z $2$.« -/
theorem kviz_osem_krat_sedem : Fintype.card (Fin 2 ↪ Fin 8) = 8 * 7 ∧
    (∀ s ∈ izbire 8 2, #(univ.filter fun e : Fin 2 ↪ Fin 8 => univ.map e = s) = 2) ∧ #(izbire 8 2) = 8 * 7 / 2 :=
  ⟨by rw [st_razporedov]; rfl, fun s hs => vrstni_redi s (mem_powersetCard.mp hs).2, by rw [st_izbir]; rfl⟩

example := kviz_osem_krat_sedem.2.1 {0, 1} (by decide +kernel)

/-- Kviz 4: stiskov je (8 · 7)/2 = 28.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-stiski
besedilo: »To je izbira $2$ od $8$ brez vrstnega reda: $\dfrac{8 \cdot 7}{2} = 28$.« -/
theorem kviz_stiski : #(izbire 8 2) = 8 * 7 / 2 ∧ 8 * 7 / 2 = 28 := ⟨kviz_osem_krat_sedem.2.2, rfl⟩

/-- Število udarcev bobna (B = true) v ritmu s 5 udarci. -/
def bobni (f : Fin 5 → Bool) : ℕ := #(univ.filter fun i => f i = true)

/-- Kviz 5: 31 dobimo, če odštejemo le ritem brez B; ritmov z natanko enim B je 5.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-31
besedilo: »Odštel si samo ritem brez B. Pozabil si odšteti še $5$ ritmov z natanko enim B.« -/
theorem kviz_31 : #(univ.filter fun f => bobni f ≠ 0) = 31 ∧ #(univ.filter fun f => bobni f = 1) = 5 := by
  decide +kernel

/-- Kviz 5: ritmov z natanko dvema B je 10.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-10
besedilo: »To so ritmi z *natanko* dvema B. »Vsaj dva« vključuje tudi tri, štiri in pet.« -/
theorem kviz_10 : #(univ.filter fun f => bobni f = 2) = 10 ∧
    ∀ f, 2 ≤ bobni f ↔ bobni f = 2 ∨ bobni f = 3 ∨ bobni f = 4 ∨ bobni f = 5 := by decide +kernel

/-- Kviz 5: vseh ritmov je 2⁵ = 32, brez B 1, z enim B 5; z vsaj dvema 32 − 1 − 5 = 26.
trditev: MAT-TEK-OS/razporeditve-in-izbire#kviz-26
besedilo: »Vseh ritmov je $2^5 = 32$. Brez B je $1$, z enim B $5$. Ostane $32 - 1 - 5 = 26$.« -/
theorem kviz_26 : Fintype.card (Fin 5 → Bool) = 2 ^ 5 ∧ 2 ^ 5 = 32 ∧ #(univ.filter fun f => bobni f = 0) = 1 ∧
    #(univ.filter fun f => bobni f = 1) = 5 ∧ #(univ.filter fun f => 2 ≤ bobni f) = 32 - 1 - 5 ∧ 32 - 1 - 5 = 26 := by
  decide +kernel

end Evklid.Lekcije.MAT_TEK_OS.RazporeditveInIzbire
