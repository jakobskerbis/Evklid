/-
vir: content/lessons/MAT-TEK-OS/prestevanje-moznosti.md
sha256: f820584c31577cad31aeb8d6a7d685eddfc1d54bea968af70d1a1dac3a2e8025
Model: možnosti so elementi končnih množic; »in nato« je množica parov (izbira v drugem koraku sme biti odvisna od prve,
`Finset.sigma`), »ali« je unija ločenih množic oziroma vsota tipov `⊕`; list drevesa je pot od korena, to je par izbir.
Barvanje ograje z deskami 0, …, m je funkcija `Fin (m+1) → Fin k` z različnima sosedoma. Trikotnik s celimi stranicami je
urejena trojica a ≤ b ≤ c z a + b > c; da je to pogoj za obstoj trikotnika, je dokazano s točkami v ravnini. Enote (€, dm)
so izpuščene.
Ni v Leanu: zgodbe in navodila za poskus (kocke Lego, simulacija, risanje drevesa); vprašanje »Kje se zmoti?« (napaka je
dokazana pri odgovoru); nasveti (»začni pri največjem«, »vprašaj se«, ključni besedi »in nato«, »ali«).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.PrestevanjeMoznosti

open Finset

/-! ## Pravilo produkta -/

/-- Razlaga, pravilo produkta: če ima prvi korak a možnosti in drugi korak pri vsaki izbiri iz prvega b možnosti (ki so
lahko odvisne od prve izbire), je vseh parov a · b.
trditev: MAT-TEK-OS/prestevanje-moznosti#pravilo-produkta
besedilo: »Če ima prvi korak $a$ možnosti in ima drugi korak *pri vsaki* izbiri iz prvega $b$ možnosti, je vseh izidov $a \cdot b$.« -/
theorem pravilo_produkta {α : Type*} {β : α → Type*} (s : Finset α) (t : ∀ x, Finset (β x)) (a b : ℕ)
    (hs : #s = a) (ht : ∀ x ∈ s, #(t x) = b) : #(s.sigma t) = a * b := by
  rw [card_sigma, sum_const_nat ht, hs]

example := pravilo_produkta (univ : Finset (Fin 3)) (fun _ => (univ : Finset (Fin 2))) 3 2 rfl (fun _ _ => rfl)

/-- Razlaga: pri več korakih z m₀, m₁, … možnostmi je vseh izidov produkt m₀ · m₁ ⋯.
trditev: MAT-TEK-OS/prestevanje-moznosti#vec-korakov
besedilo: »Pri več korakih množimo naprej.« -/
theorem vec_korakov {k : ℕ} (m : Fin k → ℕ) : Fintype.card (∀ i, Fin (m i)) = ∏ i, m i := by
  simp

/-- Razlaga, tabela: stolpcev iz a spodnjih in b zgornjih kock je a · b; vrstice tabele 1·2 = 2, 2·2 = 4, 3·2 = 6, 3·3 = 9.
trditev: MAT-TEK-OS/prestevanje-moznosti#tabela-stolpcev
besedilo: »Zato se število stolpcev vsakič izide kot zmnožek obeh števil.« -/
theorem tabela_stolpcev : (∀ a b : ℕ, Fintype.card (Fin a × Fin b) = a * b) ∧
    Fintype.card (Fin 1 × Fin 2) = 2 ∧ Fintype.card (Fin 2 × Fin 2) = 4 ∧ Fintype.card (Fin 3 × Fin 2) = 6 ∧
    Fintype.card (Fin 3 × Fin 3) = 9 := by
  simp

/-- Razlaga, drevo možnosti: 3 veje, vsaka z 2 vejama, dajo 3 · 2 = 6 listov.
trditev: MAT-TEK-OS/prestevanje-moznosti#drevo
besedilo: »Na desni dobiš $3 \cdot 2 = 6$ končnih točk.« -/
theorem drevo : Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 := by simp

/-- Razlaga (premisli): 6 stolpcev s po 4 strehami da 3 · 2 · 4 = 24 stolpcev.
trditev: MAT-TEK-OS/prestevanje-moznosti#strehe
besedilo: »$24$. Vsak od $6$ dosedanjih stolpcev dobi $4$ različne strehe: $3 \cdot 2 \cdot 4 = 24$.« -/
theorem strehe : Fintype.card (Fin 3 × Fin 2) = 6 ∧ Fintype.card ((Fin 3 × Fin 2) × Fin 4) = 3 * 2 * 4 ∧
    3 * 2 * 4 = 24 := by simp

/-! ## Pravilo vsote -/

/-- Razlaga, pravilo vsote: če se skupine paroma ne prekrivajo, je število vseh možnosti vsota števil po skupinah.
trditev: MAT-TEK-OS/prestevanje-moznosti#pravilo-vsote
besedilo: »Če se možnosti razdelijo v skupine, ki se ne prekrivajo, število vseh možnosti dobiš tako, da sešteješ skupine.« -/
theorem pravilo_vsote {ι α : Type*} [DecidableEq α] (I : Finset ι) (s : ι → Finset α)
    (h : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → Disjoint (s i) (s j)) : #(I.biUnion s) = ∑ i ∈ I, #(s i) :=
  card_biUnion h

example := pravilo_vsote (univ : Finset (Fin 3)) (fun i => ({i} : Finset (Fin 3)))
  (fun i _ j _ hij => by simpa using hij)

/-- Razlaga: zgornji del je ena od 2 kock ali ena od 3 streh, skupaj 2 + 3 = 5 možnosti.
trditev: MAT-TEK-OS/prestevanje-moznosti#kocka-ali-streha
besedilo: »Za zgornji del imaš $2 + 3 = 5$ možnosti.« -/
theorem kocka_ali_streha : Fintype.card (Fin 2 ⊕ Fin 3) = 2 + 3 ∧ 2 + 3 = 5 := by simp

/-- Razlaga (premisli): 2 · 3 je število parov (kocka, streha), stolpcev s 3 spodnjimi kockami in zgornjo kocko ali streho
pa je 3 · 5 = 15 (in ne 3 · 2 · 3 = 18).
trditev: MAT-TEK-OS/prestevanje-moznosti#petnajst-stolpcev
besedilo: »Produkt $2 \cdot 3$ bi štel pare (kocka, streha), takih stolpcev pa ni. S tremi spodnjimi kockami je vseh stolpcev $3 \cdot 5 = 15$.« -/
theorem petnajst_stolpcev : Fintype.card (Fin 2 × Fin 3) = 2 * 3 ∧
    Fintype.card (Fin 3 × (Fin 2 ⊕ Fin 3)) = 3 * 5 ∧ 3 * 5 = 15 ∧ 3 * 2 * 3 = 18 ∧ 15 ≠ 18 := by simp

/-! ## Sistematično naštevanje: plačilo 10 € -/

/-- Načini plačila 10 €: (p, d, e) = število bankovcev po 5 €, kovancev po 2 € in kovancev po 1 €. -/
def placila : Finset (ℕ × ℕ × ℕ) :=
  (range 3 ×ˢ range 6 ×ˢ range 11).filter fun t => 5 * t.1 + 2 * t.2.1 + t.2.2 = 10

/-- V `placila` so natanko vse trojice naravnih števil s 5p + 2d + e = 10.
pomozno -/
theorem mem_placila (p d e : ℕ) : (p, d, e) ∈ placila ↔ 5 * p + 2 * d + e = 10 := by
  simp only [placila, mem_filter, mem_product, mem_range]
  omega

/-- Razlaga: dva bankovca po 5 €: 1 način.
trditev: MAT-TEK-OS/prestevanje-moznosti#dva-bankovca
besedilo: »dva bankovca po $5$ €: ostane $0$ €, $1$ način;« -/
theorem dva_bankovca : 10 - 2 * 5 = 0 ∧ placila.filter (fun t => t.1 = 2) = {(2, 0, 0)} := by decide

/-- Razlaga: en bankovec: ostane 5 €, kovancev po 2 € je 0, 1 ali 2: 3 načini.
trditev: MAT-TEK-OS/prestevanje-moznosti#en-bankovec
besedilo: »en bankovec: ostane $5$ €, kovancev po $2$ € je $0$, $1$ ali $2$, ostalo dopolnijo kovanci po $1$ €: $3$ načini;« -/
theorem en_bankovec : 10 - 5 = 5 ∧
    placila.filter (fun t => t.1 = 1) = {(1, 0, 5), (1, 1, 3), (1, 2, 1)} ∧
    #(placila.filter (fun t => t.1 = 1)) = 3 := by decide

/-- Razlaga: brez bankovca: kovancev po 2 € je od 0 do 5: 6 načinov.
trditev: MAT-TEK-OS/prestevanje-moznosti#brez-bankovca
besedilo: »brez bankovca: kovancev po $2$ € je od $0$ do $5$: $6$ načinov.« -/
theorem brez_bankovca :
    placila.filter (fun t => t.1 = 0) = {(0, 0, 10), (0, 1, 8), (0, 2, 6), (0, 3, 4), (0, 4, 2), (0, 5, 0)} ∧
    #(placila.filter (fun t => t.1 = 0)) = 6 := by decide

/-- Razlaga: vseh načinov je 1 + 3 + 6 = 10; skupine po številu bankovcev se ne prekrivajo in skupaj dajo vse načine.
trditev: MAT-TEK-OS/prestevanje-moznosti#deset-nacinov
besedilo: »Skupaj je $1 + 3 + 6 = 10$ načinov. Ker so skupine ločene po številu bankovcev, smo uporabili pravilo vsote.« -/
theorem deset_nacinov : (∀ p d e : ℕ, (p, d, e) ∈ placila ↔ 5 * p + 2 * d + e = 10) ∧
    #placila = #(placila.filter (fun t => t.1 = 2)) + #(placila.filter (fun t => t.1 = 1)) +
      #(placila.filter (fun t => t.1 = 0)) ∧
    #(placila.filter (fun t => t.1 = 2)) = 1 ∧ #(placila.filter (fun t => t.1 = 1)) = 3 ∧
    #(placila.filter (fun t => t.1 = 0)) = 6 ∧ 1 + 3 + 6 = 10 ∧ #placila = 10 :=
  ⟨mem_placila, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-! ## Primer 1: stoli -/

/-- Primer 1 (formula): trije koraki z a, b, c možnostmi dajo a · b · c izidov.
trditev: MAT-TEK-OS/prestevanje-moznosti#produkt-treh
besedilo: »Pravilo produkta: $a \cdot b \cdot c$« -/
theorem produkt_treh (a b c : ℕ) : Fintype.card (Fin a × Fin b × Fin c) = a * b * c := by
  simp [mul_assoc]

/-- Primer 1: 4 vrste lesa in 3 laki dajo 12 kombinacij.
trditev: MAT-TEK-OS/prestevanje-moznosti#les-in-lak
besedilo: »Za vsak les so $3$ laki, torej $4 \cdot 3 = 12$ kombinacij lesa in laka.« -/
theorem les_in_lak : Fintype.card (Fin 4 × Fin 3) = 4 * 3 ∧ 4 * 3 = 12 := by simp

/-- Primer 1: vsaka od 12 kombinacij dobi 2 naslona, skupaj 24.
trditev: MAT-TEK-OS/prestevanje-moznosti#nasloni
besedilo: »Vsaka od teh dobi še $2$ naslona: $12 \cdot 2 = 24$.« -/
theorem nasloni : Fintype.card ((Fin 4 × Fin 3) × Fin 2) = 12 * 2 ∧ 12 * 2 = 24 := by simp

/-- Primer 1, odgovor: stolov (les, lak, naslon) je 24.
trditev: MAT-TEK-OS/prestevanje-moznosti#stoli
besedilo: »Odgovor: mizar lahko izdela $24$ različnih stolov.« -/
theorem stoli : Fintype.card (Fin 4 × Fin 3 × Fin 2) = 24 := by simp

/-! ## Barvanje ograje -/

/-- Barvanja ograje z m + 1 deskami v k barvah, sosednji deski različni. -/
def barvanja (k m : ℕ) : Finset (Fin (m + 1) → Fin k) :=
  univ.filter fun f => ∀ i : Fin m, f i.castSucc ≠ f i.succ

/-- Pomožno: dodana deska ima k − 1 možnosti, zato se število barvanj pomnoži s k − 1.
pomozno -/
theorem barvanja_korak (k m : ℕ) : #(barvanja k (m + 1)) = #(barvanja k m) * (k - 1) := by
  have h : #((barvanja k m).sigma fun f => (univ.filter fun c : Fin k => c ≠ f 0)) = #(barvanja k m) * (k - 1) := by
    refine pravilo_produkta _ _ _ _ rfl fun f _ => ?_
    rw [filter_ne', card_erase_of_mem (Finset.mem_univ _), card_univ, Fintype.card_fin]
  rw [← h]
  refine card_bij' (fun g _ => ⟨Fin.tail g, g 0⟩) (fun p _ => Fin.cons p.2 p.1) ?_ ?_ ?_ ?_
  · intro g hg
    simp only [barvanja, mem_filter, Finset.mem_univ, true_and, mem_sigma] at hg ⊢
    refine ⟨fun i => ?_, ?_⟩
    · have := hg i.succ
      rwa [Fin.castSucc_succ] at this
    · have := hg 0
      simpa [Fin.tail] using this
  · rintro ⟨f, c⟩ hp
    simp only [barvanja, mem_filter, Finset.mem_univ, true_and, mem_sigma] at hp ⊢
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa using hp.2
    · rw [Fin.castSucc_succ, Fin.cons_succ, Fin.cons_succ]
      exact hp.1 j
  · intro g _
    exact Fin.cons_self_tail g
  · rintro ⟨f, c⟩ _
    simp

/-- Pomožno: barvanj m + 1 desk s k barvami je k · (k − 1)^m.
pomozno -/
theorem stevilo_barvanj (k m : ℕ) : #(barvanja k m) = k * (k - 1) ^ m := by
  induction m with
  | zero => simp [barvanja]
  | succ m ih => rw [barvanja_korak, ih, pow_succ, mul_assoc]

/-- Primer 2 (formula): tri deske, 4 barve: 4 · 3 · 3.
trditev: MAT-TEK-OS/prestevanje-moznosti#ograja-formula
besedilo: »Pravilo produkta, barvamo od leve proti desni: $4 \cdot 3 \cdot 3$« -/
theorem ograja_formula : #(barvanja 4 2) = 4 * 3 * 3 := by simp [stevilo_barvanj]

/-- Primer 2: prva deska 4 možnosti, druga pri vsaki prvi 3, tretja pri vsaki drugi 3; 4 · 3 · 3 = 36.
trditev: MAT-TEK-OS/prestevanje-moznosti#ograja-36
besedilo: »Vsaka veja drevesa se na vsakem koraku razcepi enako, zato smemo množiti: $4 \cdot 3 \cdot 3 = 36$.« -/
theorem ograja_36 : (∀ x : Fin 4, #(univ.filter fun c : Fin 4 => c ≠ x) = 3) ∧ #(barvanja 4 2) = 4 * 3 * 3 ∧
    4 * 3 * 3 = 36 := ⟨by decide, ograja_formula, rfl⟩

/-- Primer 2, odgovor (neposredno prešteto na vseh 64 barvanjih).
trditev: MAT-TEK-OS/prestevanje-moznosti#ograja-odgovor
besedilo: »Odgovor: ograjo lahko pobarvaš na $36$ načinov.« -/
theorem ograja_odgovor : #(univ.filter fun f : Fin 3 → Fin 4 => f 0 ≠ f 1 ∧ f 1 ≠ f 2) = 36 := by decide

/-! ## Primer 3: trikotni okvirji -/

/-- Primer 3 (formula): za pozitivne a ≤ b ≤ c trikotnik s stranicami a, b, c obstaja natanko tedaj, ko je a + b > c.
Trikotnik ima oglišči (0, 0) in (c, 0) ter tretje oglišče (x, y) z y > 0, oddaljeno b od prvega in a od drugega.
trditev: MAT-TEK-OS/prestevanje-moznosti#trikotniska-neenakost
besedilo: »Uredi stranice $a \le b \le c$. Trikotnik obstaja, če je $a + b > c$.« -/
theorem trikotniska_neenakost (a b c : ℝ) (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c) :
    (∃ x y : ℝ, 0 < y ∧ √((x - 0) ^ 2 + (y - 0) ^ 2) = b ∧ √((x - c) ^ 2 + (y - 0) ^ 2) = a) ↔ a + b > c := by
  have hb : 0 < b := by linarith
  have hc : 0 < c := by linarith
  constructor
  · rintro ⟨x, y, hy, h1, h2⟩
    rw [Real.sqrt_eq_iff_eq_sq (by positivity) hb.le] at h1
    rw [Real.sqrt_eq_iff_eq_sq (by positivity) ha.le] at h2
    have hy2 : 0 < y ^ 2 := by positivity
    have e1 : x < b := by
      by_contra h; have h := not_lt.mp h; nlinarith
    have e2 : c - x < a := by
      by_contra h; have h := not_lt.mp h; nlinarith
    linarith
  · intro h
    set x := (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) with hx
    have hxc : 2 * c * x = b ^ 2 + c ^ 2 - a ^ 2 := by rw [hx]; field_simp
    have h1 : 0 < x := by
      rw [hx]; apply div_pos _ (by positivity); nlinarith
    have h2 : x < b := by
      rw [hx, div_lt_iff₀ (by positivity)]; nlinarith
    have hpos : 0 < b ^ 2 - x ^ 2 := by nlinarith
    refine ⟨x, √(b ^ 2 - x ^ 2), Real.sqrt_pos.mpr hpos, ?_, ?_⟩
    · rw [Real.sqrt_eq_iff_eq_sq (by positivity) hb.le, sub_zero, sub_zero, Real.sq_sqrt hpos.le]; ring
    · rw [Real.sqrt_eq_iff_eq_sq (by positivity) ha.le, sub_zero, Real.sq_sqrt hpos.le]; nlinarith

example := trikotniska_neenakost 3 5 7 (by norm_num) (by norm_num) (by norm_num)

/-- Trikotnik s celimi stranicami, zapisanimi po velikosti, in obsegom o. -/
def Trikotnik (o a b c : ℕ) : Prop := a ≤ b ∧ b ≤ c ∧ a + b + c = o ∧ a + b > c

/-- Primer 3, korak 1 in Povzetek: vsako izbiro treh stranic (brez vrstnega reda, multimnožica) zapišemo z urejenimi
stranicami a ≤ b ≤ c na natanko en način.
trditev: MAT-TEK-OS/prestevanje-moznosti#urejen-zapis
besedilo: »Ker vrstni red ni pomemben, vsak trikotnik zapišemo le enkrat, z urejenimi stranicami $a \le b \le c$.« -/
theorem urejen_zapis (m : Multiset ℕ) (h : m.card = 3) :
    ∃! t : ℕ × ℕ × ℕ, t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧ ({t.1, t.2.1, t.2.2} : Multiset ℕ) = m := by
  have key : ∀ a b c : ℕ, a ≤ b → b ≤ c → ({a, b, c} : Multiset ℕ) = m → m.sort (· ≤ ·) = [a, b, c] := by
    intro a b c hab hbc hm
    have : ({a, b, c} : Multiset ℕ) = (([a, b, c] : List ℕ) : Multiset ℕ) := rfl
    rw [← hm, this, Multiset.coe_sort]
    apply List.mergeSort_of_pairwise
    simp; omega
  obtain ⟨a, b, c, hl⟩ := List.length_eq_three.mp ((Multiset.length_sort (· ≤ ·) (s := m)).trans h)
  have hs := Multiset.pairwise_sort m (· ≤ ·)
  have he := Multiset.sort_eq m (· ≤ ·)
  rw [hl] at hs he
  simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false] at hs
  refine ⟨(a, b, c), ⟨hs.1 b (Or.inl rfl), hs.2.1 c rfl, he⟩, ?_⟩
  rintro ⟨x, y, z⟩ ⟨h1, h2, h3⟩
  have := key x y z h1 h2 h3
  rw [hl] at this
  simpa [eq_comm] using this

example := urejen_zapis {5, 3, 7} rfl

/-- Primer 3, korak 2: iz a + b = 15 − c in a + b > c sledi 15 − c > c, torej c ≤ 7; iz 3c ≥ 15 sledi c ≥ 5.
trditev: MAT-TEK-OS/prestevanje-moznosti#meje-za-c
besedilo: »Meje za $c$: ker je $a + b = 15 - c$, iz $a + b > c$ sledi $15 - c > c$, torej $c \le 7$. Ker je $c$ največja, je vsota $15$ kvečjemu $3c$: $3c \ge 15$ in $c \ge 5$.« -/
theorem meje_za_c (a b c : ℕ) (h : Trikotnik 15 a b c) :
    a + b = 15 - c ∧ 15 - c > c ∧ c ≤ 7 ∧ 3 * c ≥ 15 ∧ c ≥ 5 := by
  unfold Trikotnik at h; omega

example := meje_za_c 3 5 7 (by unfold Trikotnik; omega)

/-- Primer 3, korak 3: pri c = 5 je a + b = 10, b ≤ 5 in edini trikotnik (5, 5, 5).
trditev: MAT-TEK-OS/prestevanje-moznosti#c-je-5
besedilo: »$c = 5$: $a + b = 10$ in $b \le 5$, samo $(5, 5, 5)$. To je $1$ trikotnik.« -/
theorem c_je_5 (a b : ℕ) : (Trikotnik 15 a b 5 ↔ a ≤ b ∧ a + b = 10 ∧ b ≤ 5) ∧
    (Trikotnik 15 a b 5 ↔ (a, b) ∈ ({(5, 5)} : Finset (ℕ × ℕ))) ∧ #({(5, 5)} : Finset (ℕ × ℕ)) = 1 := by
  unfold Trikotnik
  simp only [mem_singleton, Prod.mk.injEq]
  exact ⟨by omega, by omega, rfl⟩

/-- Primer 3, korak 4: pri c = 6 je a + b = 9, b ≤ 6; trikotnika (4, 5, 6) in (3, 6, 6).
trditev: MAT-TEK-OS/prestevanje-moznosti#c-je-6
besedilo: »$c = 6$: $a + b = 9$ in $b \le 6$: $(4, 5, 6)$ in $(3, 6, 6)$. To sta $2$ trikotnika.« -/
theorem c_je_6 (a b : ℕ) : (Trikotnik 15 a b 6 ↔ a ≤ b ∧ a + b = 9 ∧ b ≤ 6) ∧
    (Trikotnik 15 a b 6 ↔ (a, b) ∈ ({(4, 5), (3, 6)} : Finset (ℕ × ℕ))) ∧
    #({(4, 5), (3, 6)} : Finset (ℕ × ℕ)) = 2 := by
  unfold Trikotnik
  simp only [mem_insert, mem_singleton, Prod.mk.injEq]
  exact ⟨by omega, by omega, rfl⟩

/-- Primer 3, korak 5: pri c = 7 je a + b = 8, b ≤ 7; trikotniki (4, 4, 7), (3, 5, 7), (2, 6, 7), (1, 7, 7).
trditev: MAT-TEK-OS/prestevanje-moznosti#c-je-7
besedilo: »$c = 7$: $a + b = 8$ in $b \le 7$: $(4, 4, 7)$, $(3, 5, 7)$, $(2, 6, 7)$, $(1, 7, 7)$. To so $4$ trikotniki.« -/
theorem c_je_7 (a b : ℕ) : (Trikotnik 15 a b 7 ↔ a ≤ b ∧ a + b = 8 ∧ b ≤ 7) ∧
    (Trikotnik 15 a b 7 ↔ (a, b) ∈ ({(4, 4), (3, 5), (2, 6), (1, 7)} : Finset (ℕ × ℕ))) ∧
    #({(4, 4), (3, 5), (2, 6), (1, 7)} : Finset (ℕ × ℕ)) = 4 := by
  unfold Trikotnik
  simp only [mem_insert, mem_singleton, Prod.mk.injEq]
  exact ⟨by omega, by omega, rfl⟩

/-- Vseh sedem trikotnikov z obsegom 15. -/
def okvirji : Finset (ℕ × ℕ × ℕ) :=
  {(5, 5, 5), (4, 5, 6), (3, 6, 6), (4, 4, 7), (3, 5, 7), (2, 6, 7), (1, 7, 7)}

/-- V `okvirji` so natanko vsi trikotniki z obsegom 15.
pomozno -/
theorem mem_okvirji (a b c : ℕ) : (a, b, c) ∈ okvirji ↔ Trikotnik 15 a b c := by
  unfold okvirji Trikotnik
  simp only [mem_insert, mem_singleton, Prod.mk.injEq]
  omega

/-- Primer 3, korak 6: skupine po največji stranici imajo 1, 2 in 4 trikotnike, skupaj 1 + 2 + 4 = 7.
trditev: MAT-TEK-OS/prestevanje-moznosti#skupine-okvirjev
besedilo: »Skupine so ločene po največji stranici, zato seštejemo: $1 + 2 + 4 = 7$.« -/
theorem skupine_okvirjev : #okvirji = #(okvirji.filter (fun t => t.2.2 = 5)) +
      #(okvirji.filter (fun t => t.2.2 = 6)) + #(okvirji.filter (fun t => t.2.2 = 7)) ∧
    #(okvirji.filter (fun t => t.2.2 = 5)) = 1 ∧ #(okvirji.filter (fun t => t.2.2 = 6)) = 2 ∧
    #(okvirji.filter (fun t => t.2.2 = 7)) = 4 ∧ 1 + 2 + 4 = 7 := by decide

/-- Primer 3, odgovor: različnih okvirjev je 7.
trditev: MAT-TEK-OS/prestevanje-moznosti#sedem-okvirjev
besedilo: »Odgovor: narediš lahko $7$ različnih okvirjev.« -/
theorem sedem_okvirjev : (∀ a b c : ℕ, (a, b, c) ∈ okvirji ↔ Trikotnik 15 a b c) ∧ #okvirji = 7 :=
  ⟨mem_okvirji, rfl⟩

/-! ## Primer 4: koda za garažo -/

/-- Števke kode: 1, …, 6. -/
def stevke : Finset ℕ := Icc 1 6

/-- Trimestne kode s sodo zadnjo števko. -/
def kode3 : Finset (ℕ × ℕ × ℕ) := stevke ×ˢ stevke ×ˢ stevke.filter Even

/-- Štirimestne kode s sodo zadnjo števko. -/
def kode4 : Finset (ℕ × ℕ × ℕ × ℕ) := stevke ×ˢ stevke ×ˢ stevke ×ˢ stevke.filter Even

/-- Primer 4: trimestnih kod je 6 · 6 · 3 = 108 (zadnja števka je 2, 4 ali 6).
trditev: MAT-TEK-OS/prestevanje-moznosti#trimestne-kode
besedilo: »Trimestne: prvi dve števki imata po $6$ možnosti, zadnja $3$, torej $6 \cdot 6 \cdot 3 = 108$.« -/
theorem trimestne_kode : #stevke = 6 ∧ stevke.filter Even = {2, 4, 6} ∧ #kode3 = 6 * 6 * 3 ∧ 6 * 6 * 3 = 108 := by
  have h : #(stevke.filter Even) = 3 := by decide
  have h' : #stevke = 6 := by decide
  refine ⟨h', by decide, ?_, rfl⟩
  rw [kode3, card_product, card_product, h, h']

/-- Primer 4 (premisli): štirimestnih kod je 6 · 6 · 6 · 3 = 648, vseh (trimestnih ali štirimestnih) 108 + 648 = 756.
trditev: MAT-TEK-OS/prestevanje-moznosti#vse-kode
besedilo: »Štirimestnih je $6 \cdot 6 \cdot 6 \cdot 3 = 648$. Vseh kod je $108 + 648 = 756$.« -/
theorem vse_kode : #kode4 = 6 * 6 * 6 * 3 ∧ 6 * 6 * 6 * 3 = 648 ∧ #(kode3.disjSum kode4) = 108 + 648 ∧
    108 + 648 = 756 := by
  have h : #(stevke.filter Even) = 3 := by decide
  have h' : #stevke = 6 := by decide
  have h4 : #kode4 = 6 * 6 * 6 * 3 := by rw [kode4, card_product, card_product, card_product, h, h']
  refine ⟨h4, rfl, ?_, rfl⟩
  rw [card_disjSum, h4, trimestne_kode.2.2.1]

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 4 + 3 + 2 = 9 je število sestavin, stolov (les, lak, naslon) je 24.
trditev: MAT-TEK-OS/prestevanje-moznosti#napaka-sestevanje
besedilo: »Tako šteješ posamezne sestavine, ne stolov. Vsak les gre z vsakim lakom, zato se možnosti množijo: $24$.« -/
theorem napaka_sestevanje : Fintype.card (Fin 4 ⊕ Fin 3 ⊕ Fin 2) = 9 ∧ Fintype.card (Fin 4 × Fin 3 × Fin 2) = 24 := by
  simp

/-- Pogoste napake 2: 2 · 3 = 6 šteje pare; kosov (kocka ali streha) je 2 + 3 = 5.
trditev: MAT-TEK-OS/prestevanje-moznosti#napaka-mnozenje
besedilo: »nekateri računajo $2 \cdot 3 = 6$. Produkt šteje pare, a para tu ni, ker postaviš le en kos.« -/
theorem napaka_mnozenje : 2 * 3 = 6 ∧ Fintype.card (Fin 2 × Fin 3) = 2 * 3 ∧ Fintype.card (Fin 2 ⊕ Fin 3) = 5 := by
  simp

/-- Pogoste napake 3: 4 · 3 · 2 = 24 šteje barvanja s tremi paroma različnimi barvami, 4 · 4 · 4 vsa barvanja brez omejitve;
pravilno je 36.
trditev: MAT-TEK-OS/prestevanje-moznosti#napaka-omejitev
besedilo: »nekateri računajo $4 \cdot 3 \cdot 2 = 24$, kot da morajo biti vse tri različne. Drugi pa omejitev pozabijo in dobijo $4 \cdot 4 \cdot 4$.« -/
theorem napaka_omejitev :
    #(univ.filter fun f : Fin 3 → Fin 4 => f 0 ≠ f 1 ∧ f 1 ≠ f 2 ∧ f 0 ≠ f 2) = 4 * 3 * 2 ∧ 4 * 3 * 2 = 24 ∧
    #(univ : Finset (Fin 3 → Fin 4)) = 4 * 4 * 4 ∧ #(barvanja 4 2) = 36 := by
  refine ⟨by decide, rfl, by simp, by simp [stevilo_barvanj]⟩

/-- Pogoste napake 4: (3, 5, 7) in (5, 3, 7) sta različni trojici istega trikotnika; pogoju a ≤ b ≤ c ustreza le prva.
trditev: MAT-TEK-OS/prestevanje-moznosti#napaka-neurejeno
besedilo: »$(3, 5, 7)$ in $(5, 3, 7)$ šteje dvakrat« -/
theorem napaka_neurejeno : ((3, 5, 7) : ℕ × ℕ × ℕ) ≠ (5, 3, 7) ∧ ({3, 5, 7} : Multiset ℕ) = {5, 3, 7} ∧
    Trikotnik 15 3 5 7 ∧ ¬ Trikotnik 15 5 3 7 := by
  refine ⟨by decide, by decide, ?_, ?_⟩ <;> unfold Trikotnik <;> omega

/-- Pogoste napake 5: (1, 3, 5) ima obseg 9, a 1 + 3 < 5, zato ni trikotnik.
trditev: MAT-TEK-OS/prestevanje-moznosti#napaka-pozabljen-pogoj
besedilo: »Trojica $(1, 3, 5)$ ima obseg $9$, a ni trikotnik, ker je $1 + 3 < 5$.« -/
theorem napaka_pozabljen_pogoj : 1 + 3 + 5 = 9 ∧ 1 + 3 < 5 ∧ ¬ Trikotnik 9 1 3 5 := by
  unfold Trikotnik; omega

/-- Povzetek: z ureditvijo a ≤ b ≤ c se nobena izbira treh števil ne izpusti (obstoj) in nobena ne šteje dvakrat (enoličnost).
trditev: MAT-TEK-OS/prestevanje-moznosti#nic-izpusceno
besedilo: »uredi elemente (npr. $a \le b \le c$), začni pri največjem in pojdi po vrsti; tako ne izpustiš ničesar in ničesar ne šteješ dvakrat.« -/
theorem nic_izpusceno (m : Multiset ℕ) (h : m.card = 3) :
    (∃ a b c, a ≤ b ∧ b ≤ c ∧ ({a, b, c} : Multiset ℕ) = m) ∧
    ∀ a b c a' b' c' : ℕ, a ≤ b → b ≤ c → a' ≤ b' → b' ≤ c' → ({a, b, c} : Multiset ℕ) = m →
      ({a', b', c'} : Multiset ℕ) = m → (a, b, c) = (a', b', c') := by
  obtain ⟨⟨a, b, c⟩, h1, h2⟩ := urejen_zapis m h
  exact ⟨⟨a, b, c, h1⟩, fun x y z x' y' z' p q p' q' r r' =>
    (h2 (x, y, z) ⟨p, q, r⟩).trans (h2 (x', y', z') ⟨p', q', r'⟩).symm⟩

example := (nic_izpusceno {5, 3, 7} rfl).2 3 5 7 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by decide) (by decide)

/-! ## Drugače: štiri deske, tri barve -/

/-- Drugače, korak 2: dveh desk s 3 barvami je 3 · 2 = 6: RM, RZ, MR, MZ, ZR, ZM (R = 0, M = 1, Z = 2).
trditev: MAT-TEK-OS/prestevanje-moznosti#dve-deski
besedilo: »Začetkov je $3 \cdot 2 = 6$: RM, RZ, MR, MZ, ZR, ZM.« -/
theorem dve_deski : #(barvanja 3 1) = 3 * 2 ∧ 3 * 2 = 6 ∧
    barvanja 3 1 = {![0, 1], ![0, 2], ![1, 0], ![1, 2], ![2, 0], ![2, 1]} := by decide

/-- Drugače, korak 3: tretja deska, 6 · 2 = 12.
trditev: MAT-TEK-OS/prestevanje-moznosti#tretja-deska
besedilo: »Tretja deska: vsak od $6$ začetkov se nadaljuje na $2$ načina, torej $6 \cdot 2 = 12$.« -/
theorem tretja_deska : #(barvanja 3 1) = 6 ∧ #(barvanja 3 2) = #(barvanja 3 1) * 2 ∧ 6 * 2 = 12 ∧ #(barvanja 3 2) = 12 := by
  simp [stevilo_barvanj]

/-- Drugače, korak 4: četrta deska, 12 · 2 = 24.
trditev: MAT-TEK-OS/prestevanje-moznosti#cetrta-deska
besedilo: »Četrta deska: spet $2$ možnosti, $12 \cdot 2 = 24$.« -/
theorem cetrta_deska : #(barvanja 3 3) = #(barvanja 3 2) * 2 ∧ 12 * 2 = 24 ∧ #(barvanja 3 3) = 24 := by
  simp [stevilo_barvanj]

/-- Drugače: z vsako novo desko se število barvanj podvoji; pri n deskah (n ≥ 1) jih je 3 · 2^(n − 1).
trditev: MAT-TEK-OS/prestevanje-moznosti#n-desk
besedilo: »Vsakič, ko dodamo desko, se število podvoji. Zato je pri $n$ deskah barvanj $3 \cdot 2 \cdot 2 \cdots 2$, z $n - 1$ dvojkami.« -/
theorem n_desk (m : ℕ) : #(barvanja 3 (m + 1)) = 2 * #(barvanja 3 m) ∧ #(barvanja 3 m) = 3 * 2 ^ (m + 1 - 1) := by
  simp [stevilo_barvanj, pow_succ]; ring

/-! ## Drugače: kot zgodba -/

/-- Zgodba: 3 stene in 2 strehi dajo 3 · 2 = 6 hišic.
trditev: MAT-TEK-OS/prestevanje-moznosti#hisice
besedilo: »Vsaka stena ima svojo pot do vsake strehe, zato je hišic $3 \cdot 2 = 6$.« -/
theorem hisice : Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 := drevo

/-- Zgodba: streh je 2 + 3 = 5, hišic 3 · 5 = 15.
trditev: MAT-TEK-OS/prestevanje-moznosti#hisice-slama
besedilo: »Za vsako steno ima torej $2 + 3 = 5$ streh, vseh hišic pa je $3 \cdot 5 = 15$.« -/
theorem hisice_slama : Fintype.card (Fin 2 ⊕ Fin 3) = 2 + 3 ∧ 2 + 3 = 5 ∧
    Fintype.card (Fin 3 × (Fin 2 ⊕ Fin 3)) = 3 * 5 ∧ 3 * 5 = 15 := by simp

/-! ## Preveri se -/

/-- Kviz 1: 2 okvirja s po 3 stekli: 2 · 3 = 6 listov.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-okvir
besedilo: »Prva raven so okvirji ($2$), druga stekla ($3$ pri vsakem okvirju). Drevo ima $2 \cdot 3 = 6$ listov.« -/
theorem kviz_okvir : Fintype.card (Fin 2 × Fin 3) = 2 * 3 ∧ 2 * 3 = 6 := by simp

/-- Kviz 2: 9 + 9 + 9 + 9 = 36; dodana števka pomnoži število kod z 9.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-koda-vsota
besedilo: »To je $9 + 9 + 9 + 9$. Števke se ne seštevajo: vsaka nova števka pomnoži število kod z $9$.« -/
theorem kviz_koda_vsota : 9 + 9 + 9 + 9 = 36 ∧
    ∀ n : ℕ, Fintype.card (Fin (n + 1) → Fin 9) = Fintype.card (Fin n → Fin 9) * 9 := by
  simp [pow_succ]

/-- Kviz 2: trimestnih kod je 9 · 9 · 9 = 729, štirimestnih še 9-krat toliko.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-koda-3
besedilo: »To je $9 \cdot 9 \cdot 9 = 729$, kar velja za trimestne kode. Štirimestna doda še en faktor $9$.« -/
theorem kviz_koda_3 : 9 * 9 * 9 = 729 ∧ Fintype.card (Fin 3 → Fin 9) = 729 ∧
    Fintype.card (Fin 4 → Fin 9) = 729 * 9 := by simp

/-- Kviz 2: kod s petimi števkami je 9⁵ = 59 049, pri štirih so štirje faktorji 9.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-koda-5
besedilo: »Pri štirih so štirje faktorji $9$.« -/
theorem kviz_koda_5 : Fintype.card (Fin 5 → Fin 9) = 9 ^ 5 ∧ 9 ^ 5 = 59049 ∧
    Fintype.card (Fin 4 → Fin 9) = 9 * 9 * 9 * 9 := by simp

/-- Kviz 2: štirimestnih kod je 9 · 9 · 9 · 9 = 6561, kar se pri zaokroževanju na petstotice zaokroži na 6500.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-koda-4
besedilo: »$9 \cdot 9 \cdot 9 \cdot 9 = 6561$, kar je približno $6500$.« -/
theorem kviz_koda_4 : Fintype.card (Fin 4 → Fin 9) = 9 * 9 * 9 * 9 ∧ 9 * 9 * 9 * 9 = 6561 ∧
    |(6561 : ℤ) - 6500| < 250 := by
  refine ⟨by simp, rfl, by norm_num⟩

/-- Kviz 3: tretja deska ima 3 možnosti, ena od njih je barva prve (če je druga drugačna od prve).
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-tretja-deska
besedilo: »Tretja deska *sme* dobiti barvo prve, ni pa nujno. Ima $3$ možnosti, ena od njih je barva prve.« -/
theorem kviz_tretja_deska : ∀ x y : Fin 4, x ≠ y →
    #(univ.filter fun c : Fin 4 => c ≠ y) = 3 ∧ x ∈ (univ.filter fun c : Fin 4 => c ≠ y) := by decide

example := kviz_tretja_deska 0 1 (by decide)

/-- Kviz 3: če bi morale biti vse tri deske različne, bi imela tretja 2 možnosti.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-faktor-2
besedilo: »Faktor $2$ bi veljal, če bi morale biti vse tri deske različne.« -/
theorem kviz_faktor_2 : ∀ x y : Fin 4, x ≠ y → #(univ.filter fun c : Fin 4 => c ≠ y ∧ c ≠ x) = 2 := by decide

example := kviz_faktor_2 0 1 (by decide)

/-- Kviz 4: 5 vrst lesa z x laki da 30 omar natanko tedaj, ko je x = 6.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-omare
besedilo: »Po pravilu produkta je $5 \cdot x = 30$, torej $x = 6$ barv laka.« -/
theorem kviz_omare (x : ℕ) : (Fintype.card (Fin 5 × Fin x) = 30 ↔ 5 * x = 30) ∧ (5 * x = 30 ↔ x = 6) := by
  refine ⟨by simp, by omega⟩

/-- Kviz 5: vseh urejenih pozitivnih trojic z vsoto 9 je 7 (z neveljavnimi, npr. (1, 3, 5), kjer je 1 + 3 < 5).
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-sedem
besedilo: »Upošteval si tudi trojice, kot je $(1, 3, 5)$, kjer je $1 + 3 < 5$. Taka trojica ni trikotnik.« -/
theorem kviz_sedem : 1 + 3 < 5 ∧ ¬ Trikotnik 9 1 3 5 ∧ (∀ a b c : ℕ,
    (1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ a + b + c = 9) ↔ (a, b, c) ∈
      ({(1, 1, 7), (1, 2, 6), (1, 3, 5), (1, 4, 4), (2, 2, 5), (2, 3, 4), (3, 3, 3)} : Finset (ℕ × ℕ × ℕ))) ∧
    #({(1, 1, 7), (1, 2, 6), (1, 3, 5), (1, 4, 4), (2, 2, 5), (2, 3, 4), (3, 3, 3)} : Finset (ℕ × ℕ × ℕ)) = 7 := by
  refine ⟨by omega, napaka_pozabljen_pogoj.2.2, fun a b c => ?_, by decide⟩
  simp only [mem_insert, mem_singleton, Prod.mk.injEq]
  omega

/-- Urejene trojice celih stranic trikotnika z obsegom 9 (vrstni red šteje). -/
def urejene9 : Finset (ℕ × ℕ × ℕ) := (range 10 ×ˢ range 10 ×ˢ range 10).filter fun t => t.1 + t.2.1 + t.2.2 = 9 ∧
  t.1 + t.2.1 > t.2.2 ∧ t.1 + t.2.2 > t.2.1 ∧ t.2.1 + t.2.2 > t.1

/-- Kviz 5: urejenih trojic stranic (vrstni red šteje) z obsegom 9 je 10; (2, 3, 4) in (3, 2, 4) sta med njimi, a imata iste
stranice.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-deset
besedilo: »Tako dobiš, če $(2, 3, 4)$, $(3, 2, 4)$ in podobne šteješ posebej. Vrstni red stranic tu ni pomemben.« -/
theorem kviz_deset : (∀ a b c : ℕ, (a, b, c) ∈ urejene9 ↔ a + b + c = 9 ∧ a + b > c ∧ a + c > b ∧ b + c > a) ∧
    #urejene9 = 10 ∧ (2, 3, 4) ∈ urejene9 ∧ (3, 2, 4) ∈ urejene9 ∧ ({2, 3, 4} : Multiset ℕ) = {3, 2, 4} := by
  refine ⟨fun a b c => ?_, by decide +kernel, by decide +kernel, by decide +kernel, by decide⟩
  simp only [urejene9, mem_filter, mem_product, mem_range]
  omega

/-- Kviz 5: trikotniki z obsegom 9 so natanko (3, 3, 3), (2, 3, 4) in (1, 4, 4), torej 3.
trditev: MAT-TEK-OS/prestevanje-moznosti#kviz-trije
besedilo: »Z urejenimi stranicami $a \le b \le c$ in pogojem $a + b > c$ dobiš $(3, 3, 3)$, $(2, 3, 4)$ in $(1, 4, 4)$.« -/
theorem kviz_trije : (∀ a b c : ℕ, Trikotnik 9 a b c ↔
      (a, b, c) ∈ ({(3, 3, 3), (2, 3, 4), (1, 4, 4)} : Finset (ℕ × ℕ × ℕ))) ∧
    #({(3, 3, 3), (2, 3, 4), (1, 4, 4)} : Finset (ℕ × ℕ × ℕ)) = 3 := by
  refine ⟨fun a b c => ?_, rfl⟩
  unfold Trikotnik
  simp only [mem_insert, mem_singleton, Prod.mk.injEq]
  omega

end Evklid.Lekcije.MAT_TEK_OS.PrestevanjeMoznosti
