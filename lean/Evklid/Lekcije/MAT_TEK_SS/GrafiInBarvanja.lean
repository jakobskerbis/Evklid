/-
vir: content/lessons/MAT-TEK-SS/grafi-in-barvanja.md
sha256: 82d613a0802d3e9bc407890c9663e4806e881b00560d6d2b38531772ccae2b43
Model: graf je `SimpleGraph` (brez zank in dvojnih povezav), d(v) je `G.degree v`, m je `#G.edgeFinset`, K_n je `⊤` na Fin n.
Barvanje povezav K_n z dvema barvama je graf G na Fin n: povezave G so polne, povezave komplementa Gᶜ črtkane. `Ram n s t` pomeni,
da vsako tako barvanje K_n vsebuje poln K_s ali črtkan K_t; Ramseyjevo število je `R s t` = najmanjši tak n. Barvanje s tremi
barvami je simetrična funkcija c : Fin n → Fin n → Fin 3. Grafi iz nalog so podani s seznamom ali pravilom povezav.
Ni v Leanu: zgodbe, simulacija, risbe kot slike; strategija za tekmovanje in nasveti; meji 43 in 46 za R(5, 5) (znana le iz
literature, dokaz z obsežnim računanjem); vprašanje »Zakaj je R(3, 3) = 6 in ne 5« (dokazan je odgovor); vrstice razdelka o
simbolih (oznake).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.GrafiInBarvanja

open Finset

/-- Graf na n točkah s povezavami, ki jih našteje r (v eni ali drugi smeri, brez zank). -/
def graf {n : ℕ} (r : Fin n → Fin n → Bool) : SimpleGraph (Fin n) := .fromRel fun x y => r x y = true

instance {n : ℕ} (r : Fin n → Fin n → Bool) : DecidableRel (graf r).Adj :=
  fun x y => inferInstanceAs (Decidable (x ≠ y ∧ (r x y = true ∨ r y x = true)))

/-! ## Graf, stopnja, lema o rokovanju -/

/-- Uvod, šest pik: parov je 15, toliko je povezav polnega grafa K₆.
trditev: MAT-TEK-SS/grafi-in-barvanja#petnajst-parov
besedilo: »Parov je $15$.«
besedilo-kratko: število parov je v kratki povedi -/
theorem petnajst_parov : #(univ.filter fun p : Fin 6 × Fin 6 => p.1 < p.2) = 15 := by decide

/-- Polni graf K_n ima m = (n nad 2) = n(n − 1)/2 povezav.
trditev: MAT-TEK-SS/grafi-in-barvanja#polni-graf
besedilo: »$$m = \binom{n}{2} = \frac{n(n - 1)}{2}$$« -/
theorem polni_graf (n : ℕ) :
    #(⊤ : SimpleGraph (Fin n)).edgeFinset = n.choose 2 ∧ (n.choose 2 : ℚ) = n * (n - 1) / 2 :=
  ⟨by rw [SimpleGraph.card_edgeFinset_top_eq_card_choose_two, Fintype.card_fin], Nat.cast_choose_two ℚ n⟩

/-- Hitro preverjanje: K₆ ima 6 · 5/2 = 15 povezav.
trditev: MAT-TEK-SS/grafi-in-barvanja#k6-povezave
besedilo: »koliko povezav ima $K_6$ iz poskusa? Odgovor: $\frac{6 \cdot 5}{2} = 15$.« -/
theorem k6_povezave : #(⊤ : SimpleGraph (Fin 6)).edgeFinset = 6 * 5 / 2 ∧ 6 * 5 / 2 = 15 :=
  ⟨(polni_graf 6).1, by norm_num⟩

/-- V K_n ima vsaka točka stopnjo n − 1; v K₆ je to 5.
trditev: MAT-TEK-SS/grafi-in-barvanja#stopnja-v-polnem
besedilo: »V $K_n$ ima vsaka točka stopnjo $n - 1$, ker je povezana z vsemi drugimi.« -/
theorem stopnja_v_polnem :
    (∀ (n : ℕ) (v : Fin n), (⊤ : SimpleGraph (Fin n)).degree v = n - 1) ∧
      ∀ v : Fin 6, (⊤ : SimpleGraph (Fin 6)).degree v = 5 := by
  have h : ∀ (n : ℕ) (v : Fin n), (⊤ : SimpleGraph (Fin n)).degree v = n - 1 := fun n v => by simp
  exact ⟨h, fun v => h 6 v⟩

/-- Lema o rokovanju: vsota stopenj vseh točk je 2m.
trditev: MAT-TEK-SS/grafi-in-barvanja#rokovanje
besedilo: »$$d(v_1) + d(v_2) + \dots + d(v_n) = 2m$$« -/
theorem rokovanje {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ∑ v, G.degree v = 2 * #G.edgeFinset :=
  G.sum_degrees_eq_twice_card_edges

/-- Uvod: vsota števil povezav vseh ljudi v skupini je vedno soda.
trditev: MAT-TEK-SS/grafi-in-barvanja#vsota-soda
besedilo: »Seštej ta števila. Vsota bo soda, vedno.« -/
theorem vsota_soda {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : Even (∑ v, G.degree v) :=
  ⟨_, (rokovanje G).trans (two_mul _)⟩

/-- Razlaga (premisli): 7 · 3 = 21 je liho, zato graf s sedmimi točkami stopnje 3 ne obstaja.
trditev: MAT-TEK-SS/grafi-in-barvanja#sedem-telefonov
besedilo: »Ni mogoče. Vsota stopenj bi bila $7 \cdot 3 = 21$, kar je liho število. Lema o rokovanju pa zahteva sodo vsoto $2m$.« -/
theorem sedem_telefonov :
    7 * 3 = 21 ∧ Odd 21 ∧ ¬ ∃ (G : SimpleGraph (Fin 7)) (_ : DecidableRel G.Adj), ∀ v, G.degree v = 3 := by
  refine ⟨rfl, by decide, ?_⟩
  rintro ⟨G, _, h⟩
  have := rokovanje G
  simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at this
  omega

/-- Posledica: točk z liho stopnjo je vedno sodo mnogo.
trditev: MAT-TEK-SS/grafi-in-barvanja#lihe-stopnje
besedilo: »točk z liho stopnjo je vedno sodo mnogo.« -/
theorem lihe_stopnje {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    Even #(univ.filter fun v => Odd (G.degree v)) := G.even_card_odd_degree_vertices

/-- Hitro preverjanje: 2 + 3 + 3 + 3 + 4 = 15 je liho, zato grafa s temi stopnjami ni.
trditev: MAT-TEK-SS/grafi-in-barvanja#stopnje-15
besedilo: »ali obstaja graf s stopnjami $2, 3, 3, 3, 4$? Odgovor: ne, vsota $15$ je liha.« -/
theorem stopnje_15 : 2 + 3 + 3 + 3 + 4 = 15 ∧ Odd 15 ∧
    ¬ ∃ (G : SimpleGraph (Fin 5)) (_ : DecidableRel G.Adj), ∀ v, G.degree v = (![2, 3, 3, 3, 4] : Fin 5 → ℕ) v := by
  refine ⟨rfl, by decide, ?_⟩
  rintro ⟨G, _, h⟩
  have := rokovanje G
  simp only [h] at this
  rw [show ∑ v, (![2, 3, 3, 3, 4] : Fin 5 → ℕ) v = 15 by decide] at this
  omega

/-- Hitro preverjanje: trojk točk v K₆ je (6 nad 3) = 20.
trditev: MAT-TEK-SS/grafi-in-barvanja#dvajset-trojk
besedilo: »koliko trojk točk (možnih trikotnikov) ima $K_6$? Odgovor: $\binom{6}{3} = 20$.« -/
theorem dvajset_trojk : #(powersetCard 3 (univ : Finset (Fin 6))) = Nat.choose 6 3 ∧ Nat.choose 6 3 = 20 := by decide

/-! ## Ramseyjeva števila -/

/-- Vsako barvanje povezav K_n z dvema barvama vsebuje poln K_s ali črtkan K_t. -/
def Ram (n s t : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), (∃ S, G.IsNClique s S) ∨ ∃ S, Gᶜ.IsNClique t S

/-- Ramseyjevo število R(s, t): najmanjši n z lastnostjo `Ram n s t`. -/
noncomputable def R (s t : ℕ) : ℕ := sInf {n | Ram n s t}

/-- Pomožno: lastnost Ram velja na vsaki množici vsaj n točk poljubnega grafa.
pomozno -/
theorem ram_prenos {n s t : ℕ} (h : Ram n s t) {V : Type*} (G : SimpleGraph V) (S : Finset V) (hS : n ≤ #S) :
    (∃ T ⊆ S, G.IsNClique s T) ∨ ∃ T ⊆ S, Gᶜ.IsNClique t T := by
  classical
  obtain ⟨S', hS', hc⟩ := exists_subset_card_eq hS
  let e : Fin n ↪ V := (S'.equivFinOfCardEq hc).symm.toEmbedding.trans (Function.Embedding.subtype _)
  have he : ∀ T : Finset (Fin n), T.map e ⊆ S := by
    intro T x hx
    obtain ⟨y, -, rfl⟩ := mem_map.mp hx
    exact hS' ((S'.equivFinOfCardEq hc).symm y).2
  have hcomp : (G.comap e)ᶜ = Gᶜ.comap e := by
    ext x y
    simp [SimpleGraph.compl_adj, e.injective.eq_iff]
  rcases h (G.comap e) with ⟨T, hT⟩ | ⟨T, hT⟩
  · exact Or.inl ⟨T.map e, he T, (hT.map (f := e)).mono (SimpleGraph.map_comap_le e G)⟩
  · rw [hcomp] at hT
    exact Or.inr ⟨T.map e, he T, (hT.map (f := e)).mono (SimpleGraph.map_comap_le e Gᶜ)⟩

/-- Pomožno: z več točkami lastnost ostane.
pomozno -/
theorem ram_mono {n m s t : ℕ} (h : Ram n s t) (hnm : n ≤ m) : Ram m s t := by
  intro G
  rcases ram_prenos h G univ (by simpa using hnm) with ⟨T, -, hT⟩ | ⟨T, -, hT⟩
  · exact Or.inl ⟨T, hT⟩
  · exact Or.inr ⟨T, hT⟩

/-- Pomožno: vlogi barv lahko zamenjamo.
pomozno -/
theorem ram_simetrija {n s t : ℕ} (h : Ram n s t) : Ram n t s := by
  intro G
  have := h Gᶜ
  rw [compl_compl] at this
  exact this.symm

/-- Pomožno: rekurzivni korak: a točk za (s, t + 1) in b točk za (s + 1, t) da a + b točk za (s + 1, t + 1).
pomozno -/
theorem ram_rekurzija {a b s t : ℕ} (ha : Ram a s (t + 1)) (hb : Ram b (s + 1) t) (hab : 1 ≤ a + b) :
    Ram (a + b) (s + 1) (t + 1) := by
  intro G
  classical
  let A : Fin (a + b) := ⟨0, by omega⟩
  have hd : Gᶜ.degree A = a + b - 1 - G.degree A := by rw [SimpleGraph.degree_compl, Fintype.card_fin]
  have : a ≤ G.degree A ∨ b ≤ Gᶜ.degree A := by omega
  rcases this with h | h
  · rcases ram_prenos ha G (G.neighborFinset A) (by rwa [G.card_neighborFinset_eq_degree]) with ⟨T, hs, hT⟩ | ⟨T, -, hT⟩
    · exact Or.inl ⟨insert A T, hT.insert fun x hx => (G.mem_neighborFinset A x).mp (hs hx)⟩
    · exact Or.inr ⟨T, hT⟩
  · rcases ram_prenos hb G (Gᶜ.neighborFinset A) (by rwa [Gᶜ.card_neighborFinset_eq_degree]) with
      ⟨T, -, hT⟩ | ⟨T, hs, hT⟩
    · exact Or.inl ⟨T, hT⟩
    · exact Or.inr ⟨insert A T, hT.insert fun x hx => (Gᶜ.mem_neighborFinset A x).mp (hs hx)⟩

/-- Pomožno: ena točka je poln K₁.
pomozno -/
theorem ram_ena (t : ℕ) : Ram 1 1 t := fun _ => Or.inl ⟨{0}, by simp [SimpleGraph.isNClique_iff]⟩

/-- Pomožno: za s, t ≥ 1 je potrebnih točk vsaj ena.
pomozno -/
theorem ram_poz {n s t : ℕ} (h : Ram n (s + 1) (t + 1)) : 1 ≤ n := by
  by_contra h0
  obtain rfl : n = 0 := by omega
  rcases h ⊥ with ⟨S, hS⟩ | ⟨S, hS⟩ <;>
  · have := hS.card_eq
    rw [S.eq_empty_of_isEmpty] at this
    simp at this

/-- Pomožno: Ramseyjevo število obstaja za vse s, t ≥ 1.
pomozno -/
theorem ram_obstaja (s t : ℕ) : ∃ n, Ram n (s + 1) (t + 1) := by
  induction s generalizing t with
  | zero => exact ⟨1, ram_ena _⟩
  | succ s ihs =>
    induction t with
    | zero => exact ⟨1, ram_simetrija (ram_ena _)⟩
    | succ t iht =>
      obtain ⟨a, ha⟩ := ihs (t + 1)
      obtain ⟨b, hb⟩ := iht
      exact ⟨a + b, ram_rekurzija ha hb (by have := ram_poz ha; omega)⟩

/-- Pomožno: R(s, t) je najmanjši n z lastnostjo Ram.
pomozno -/
theorem r_najmanjsi {s t : ℕ} (hs : 1 ≤ s) (ht : 1 ≤ t) : IsLeast {n | Ram n s t} (R s t) := by
  obtain ⟨s, rfl⟩ : ∃ s', s = s' + 1 := ⟨s - 1, by omega⟩
  obtain ⟨t, rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by omega⟩
  exact ⟨Nat.sInf_mem (ram_obstaja s t), fun _ h => Nat.sInf_le h⟩

/-- Pomožno: R(s, t) = n + 1, če n + 1 točk zadošča, n pa ne.
pomozno -/
theorem r_enako {n s t : ℕ} (h : Ram (n + 1) s t) (h' : ¬ Ram n s t) : R s t = n + 1 := by
  refine le_antisymm (Nat.sInf_le h) ?_
  by_contra hlt
  have hR : R s t = sInf {n | Ram n s t} := rfl
  exact h' (ram_mono (Nat.sInf_mem (s := {n | Ram n s t}) ⟨_, h⟩ : Ram (R s t) s t) (by omega))

/-- Pomožno: simetrija R(s, t) = R(t, s).
pomozno -/
theorem r_simetrija (s t : ℕ) : R s t = R t s := by
  rw [R, R]; congr 1; ext n; exact ⟨ram_simetrija, ram_simetrija⟩

/-- Pomožno: R(2, t) = t za t ≥ 1.
pomozno -/
theorem r_2 {t : ℕ} (ht : 1 ≤ t) : R 2 t = t := by
  obtain ⟨t, rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by omega⟩
  refine r_enako (fun G => ?_) fun h => ?_
  · by_cases h : ∃ x y, G.Adj x y
    · obtain ⟨x, y, hxy⟩ := h
      exact Or.inl ⟨{x, y}, by
        rw [SimpleGraph.isNClique_iff, SimpleGraph.isClique_iff]
        refine ⟨?_, card_pair hxy.ne⟩
        intro u hu v hv huv
        simp only [coe_insert, coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hu hv
        rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
        · exact absurd rfl huv
        · exact hxy
        · exact hxy.symm
        · exact absurd rfl huv⟩
    · push Not at h
      refine Or.inr ⟨univ, ?_⟩
      rw [SimpleGraph.isNClique_iff, SimpleGraph.isClique_iff]
      exact ⟨fun x _ y _ hxy => (SimpleGraph.compl_adj G x y).mpr ⟨hxy, h x y⟩, by simp⟩
  · rcases h ⊥ with ⟨S, hS⟩ | ⟨S, hS⟩
    · obtain ⟨x, hx, y, hy, hxy⟩ := one_lt_card.mp (by rw [hS.card_eq]; norm_num : 1 < #S)
      exact (hS.isClique hx hy hxy : (⊥ : SimpleGraph (Fin t)).Adj x y).elim
    · have := card_le_univ S
      rw [hS.card_eq, Fintype.card_fin] at this
      omega

/-- Petkotnik: točke A, B, C, D, E so 0, …, 4; stranice (sosednji točki v krogu) so polne, diagonale črtkane. -/
abbrev petkotnik : SimpleGraph (Fin 5) := graf fun x y => y = x + 1

/-- Pomožno: petkotnik nima ne polnega ne črtkanega trikotnika.
pomozno -/
theorem petkotnik_brez : (¬ ∃ S, petkotnik.IsNClique 3 S) ∧ ¬ ∃ S, petkotnikᶜ.IsNClique 3 S :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- Pomožno: pet točk ne zadošča.
pomozno -/
theorem ne_ram_5 : ¬ Ram 5 3 3 := fun h => (h petkotnik).elim petkotnik_brez.1 petkotnik_brez.2

/-- Pomožno: šest točk zadošča (3 + 3 iz R(2, 3) = R(3, 2) = 3).
pomozno -/
theorem ram_6 : Ram 6 3 3 := by
  have h : Ram 3 2 3 := by
    have := (r_najmanjsi (s := 2) (t := 3) (by norm_num) (by norm_num)).1
    rwa [r_2 (by norm_num)] at this
  exact ram_rekurzija h (ram_simetrija h) (by norm_num)

/-- Pomožno: R(3, 3) = 6.
pomozno -/
theorem r_33 : R 3 3 = 6 := r_enako ram_6 ne_ram_5

/-- Razlaga 5: pri vsakem barvanju povezav K₆ z dvema barvama obstaja enobarvni trikotnik.
trditev: MAT-TEK-SS/grafi-in-barvanja#sest-zadosca
besedilo: »Trditev: pri vsakem barvanju povezav grafa $K_6$ z dvema barvama obstaja enobarvni trikotnik.« -/
theorem sest_zadosca (G : SimpleGraph (Fin 6)) : (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S := ram_6 G

/-- Razlaga 5: iz vsake točke A v K₆ gre 5 povezav, vsaj ⌈5/2⌉ = 3 so iste barve.
trditev: MAT-TEK-SS/grafi-in-barvanja#tri-iste-barve
besedilo: »Iz nje gre pet povezav, barvi sta dve. Po Dirichletovem načelu so vsaj $\left\lceil \frac{5}{2} \right\rceil = 3$ povezave iste barve.« -/
theorem tri_iste_barve : ⌈(5 : ℚ) / 2⌉₊ = 3 ∧
    ∀ (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] (A : Fin 6),
      G.degree A + Gᶜ.degree A = 5 ∧ (3 ≤ G.degree A ∨ 3 ≤ Gᶜ.degree A) := by
  refine ⟨by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num, fun G _ A => ?_⟩
  have h := G.degree_compl A
  have h' := G.degree_lt_card_verts A
  rw [Fintype.card_fin] at h h'
  omega

/-- Razlaga 5: B, C, D so polno povezani z A; če je katera od BC, CD, BD polna, je z A poln trikotnik, sicer je BCD črtkan.
trditev: MAT-TEK-SS/grafi-in-barvanja#sosedi-a
besedilo: »Če je katera polna, na primer $BC$, je trikotnik $ABC$ poln. Če ni polna nobena, so vse tri črtkane in trikotnik $BCD$ je črtkan. Tretje možnosti ni.« -/
theorem sosedi_a {V : Type*} [DecidableEq V] (G : SimpleGraph V) {A B C D : V} (hB : G.Adj A B) (hC : G.Adj A C)
    (hD : G.Adj A D) (hBC : B ≠ C) (hCD : C ≠ D) (hBD : B ≠ D) :
    (G.Adj B C → G.IsNClique 3 {A, B, C}) ∧ (G.Adj C D → G.IsNClique 3 {A, C, D}) ∧ (G.Adj B D → G.IsNClique 3 {A, B, D}) ∧
      (¬ G.Adj B C → ¬ G.Adj C D → ¬ G.Adj B D → Gᶜ.IsNClique 3 {B, C, D}) := by
  simp only [SimpleGraph.is3Clique_triple_iff, SimpleGraph.compl_adj]
  tauto

example := And.intro
  ((sosedi_a (⊤ : SimpleGraph (Fin 4)) (A := 0) (B := 1) (C := 2) (D := 3) (by simp) (by simp) (by simp) (by decide)
    (by decide) (by decide)).1 (by simp))
  ((sosedi_a (graf fun x _ : Fin 4 => x = 0) (A := 0) (B := 1) (C := 2) (D := 3) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)).2.2.2 (by decide) (by decide) (by decide))

/-- Razlaga 6: v petkotniku ima vsaka trojica točk vsaj eno stranico in vsaj eno diagonalo; 6 je najmanjše število točk.
trditev: MAT-TEK-SS/grafi-in-barvanja#pet-ne-zadosca
besedilo: »Vsake tri točke petkotnika imajo med sabo vsaj eno stranico (polno) in vsaj eno diagonalo (črtkano). Zato je $6$ najmanjše število točk s to lastnostjo.« -/
theorem pet_ne_zadosca :
    (∀ x y z : Fin 5, x ≠ y → y ≠ z → x ≠ z →
      (petkotnik.Adj x y ∨ petkotnik.Adj y z ∨ petkotnik.Adj x z) ∧
        (petkotnikᶜ.Adj x y ∨ petkotnikᶜ.Adj y z ∨ petkotnikᶜ.Adj x z)) ∧ IsLeast {n | Ram n 3 3} 6 := by
  have h1 : ∀ x y z : Fin 5, x ≠ y → y ≠ z → x ≠ z → petkotnik.Adj x y ∨ petkotnik.Adj y z ∨ petkotnik.Adj x z := by
    decide +kernel
  have h2 : ∀ x y z : Fin 5, x ≠ y → y ≠ z → x ≠ z → petkotnikᶜ.Adj x y ∨ petkotnikᶜ.Adj y z ∨ petkotnikᶜ.Adj x z := by
    decide +kernel
  exact ⟨fun x y z a b c => ⟨h1 x y z a b c, h2 x y z a b c⟩, r_33 ▸ r_najmanjsi (by norm_num) (by norm_num)⟩

example := pet_ne_zadosca.1 0 1 2 (by decide) (by decide) (by decide)

/-- Ramseyjevo število: za s, t ≥ 1 je R(s, t) najmanjši n, pri katerem vsako barvanje K_n vsebuje poln K_s ali črtkan K_t;
R(3, 3) = 6.
trditev: MAT-TEK-SS/grafi-in-barvanja#ramseyjevo-stevilo
besedilo: »**Ramseyjevo število** $R(s, t)$ je najmanjši $n$, pri katerem vsako barvanje povezav $K_n$ z dvema barvama vsebuje poln $K_s$ ali črtkan $K_t$. Trikotnik je $K_3$, zato koraka 5 in 6 skupaj povesta $R(3, 3) = 6$.« -/
theorem ramseyjevo_stevilo {s t : ℕ} (hs : 1 ≤ s) (ht : 1 ≤ t) :
    IsLeast {n | ∀ G : SimpleGraph (Fin n), (∃ S, G.IsNClique s S) ∨ ∃ S, Gᶜ.IsNClique t S} (R s t) ∧ R 3 3 = 6 :=
  ⟨r_najmanjsi hs ht, r_33⟩

example := ramseyjevo_stevilo (s := 3) (t := 3) (by norm_num) (by norm_num)

/-- Razlaga (premisli): iz točke K₅ gredo 4 povezave, zagotovljeni sta samo ⌈4/2⌉ = 2 enaki (v petkotniku natanko 2 in 2);
pri petih točkah trditev res ne velja.
trditev: MAT-TEK-SS/grafi-in-barvanja#k5-dirichlet
besedilo: »Iz točke $A$ gredo le štiri povezave, Dirichlet zagotovi samo $\left\lceil \frac{4}{2} \right\rceil = 2$ enaki.« -/
theorem k5_dirichlet : ⌈(4 : ℚ) / 2⌉₊ = 2 ∧
    (∀ (G : SimpleGraph (Fin 5)) [DecidableRel G.Adj] (A : Fin 5),
      G.degree A + Gᶜ.degree A = 4 ∧ (2 ≤ G.degree A ∨ 2 ≤ Gᶜ.degree A)) ∧
      (∀ A, petkotnik.degree A = 2 ∧ petkotnikᶜ.degree A = 2) ∧ ¬ Ram 5 3 3 := by
  refine ⟨by norm_num, fun G _ A => ?_, by decide +kernel, ne_ram_5⟩
  have h := G.degree_compl A
  have h' := G.degree_lt_card_verts A
  rw [Fintype.card_fin] at h h'
  omega

/-! ## Primer 1: ure -/

/-- Primer 1, obrazec: lema o rokovanju.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-1-obrazec
besedilo: »Lema o rokovanju: $d(v_1) + \dots + d(v_n) = 2m$« -/
theorem primer_1_obrazec {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * #G.edgeFinset := G.sum_degrees_eq_twice_card_edges

/-- Primer 1, korak 2: 9 · 3 = 27 je liho in ni oblike 2m, zato graf z devetimi točkami stopnje 3 ne obstaja.
trditev: MAT-TEK-SS/grafi-in-barvanja#devet-ur
besedilo: »Pri devetih urah je vsota stopenj $9 \cdot 3 = 27$. To je liho število, zato ne more biti enako $2m$.« -/
theorem devet_ur : 9 * 3 = 27 ∧ Odd 27 ∧ (∀ m, 27 ≠ 2 * m) ∧
    ¬ ∃ (G : SimpleGraph (Fin 9)) (_ : DecidableRel G.Adj), ∀ v, G.degree v = 3 := by
  refine ⟨rfl, by decide, fun m => by omega, ?_⟩
  rintro ⟨G, _, h⟩
  have := rokovanje G
  simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at this
  omega

/-- Deset ur v krogu: vsaka je povezana s sosedama in z nasprotno (pet mest naprej). -/
abbrev ure : SimpleGraph (Fin 10) := graf fun x y => y = x + 1 || y = x + 5

/-- Primer 1, korak 3: pri desetih točkah stopnje 3 je vsota 30 in povezav 30/2 = 15.
trditev: MAT-TEK-SS/grafi-in-barvanja#deset-ur
besedilo: »Pri desetih urah je vsota $10 \cdot 3 = 30$, torej bi bilo povezav $m = \frac{30}{2} = 15$.« -/
theorem deset_ur (G : SimpleGraph (Fin 10)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3) :
    ∑ v, G.degree v = 10 * 3 ∧ 10 * 3 = 30 ∧ #G.edgeFinset = 30 / 2 ∧ 30 / 2 = 15 := by
  have h1 := rokovanje G
  have h2 : ∑ v, G.degree v = 10 * 3 := by simp [h]
  exact ⟨h2, rfl, by omega, rfl⟩

example := deset_ur ure (by decide +kernel)

/-- Primer 1, korak 4: v krogu desetih ur s povezavami do sosed in nasprotne ure ima vsaka tri povezave.
trditev: MAT-TEK-SS/grafi-in-barvanja#krog-ur
besedilo: »Vsako povežemo z obema sosedama in z uro, ki je pet mest naprej (nasprotna ura). Vsaka ima tri povezave.« -/
theorem krog_ur : (∀ x y, ure.Adj x y ↔ y = x + 1 ∨ y = x - 1 ∨ y = x + 5) ∧ ∀ v, ure.degree v = 3 :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- Primer 1, odgovor: pri devetih urah ni mogoče, pri desetih je, s 15 povezavami.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-1-odgovor
besedilo: »Odgovor: pri devetih urah to ni mogoče, pri desetih je mogoče s $15$ povezavami.« -/
theorem primer_1_odgovor :
    (¬ ∃ (G : SimpleGraph (Fin 9)) (_ : DecidableRel G.Adj), ∀ v, G.degree v = 3) ∧
      ∃ (G : SimpleGraph (Fin 10)) (_ : DecidableRel G.Adj), (∀ v, G.degree v = 3) ∧ #G.edgeFinset = 15 :=
  ⟨devet_ur.2.2.2, ure, inferInstance, krog_ur.2, (deset_ur ure krog_ur.2).2.2.1⟩

/-! ## Primer 2: usmerjevalniki -/

/-- Zgled omrežja z 12 usmerjevalniki in 20 kabli: krog, nasprotni pari in še povezavi 0–2 in 4–7. -/
abbrev omrezje : SimpleGraph (Fin 12) :=
  graf fun x y => y = x + 1 || y = x + 6 || (x == 0 && y == 2) || (x == 4 && y == 7)

/-- Primer 2, obrazec: pri 12 točkah s stopnjami 3 ali 4, od katerih jih ima x stopnjo 4, jih ima 12 − x stopnjo 3 in vsota
stopenj 4x + 3(12 − x) je 2m.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-obrazec
besedilo: »$d(v_1) + \dots + d(v_n) = 2m$, kjer ima $x$ točk stopnjo $4$, ostalih $12 - x$ pa stopnjo $3$« -/
theorem primer_2_obrazec (G : SimpleGraph (Fin 12)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3 ∨ G.degree v = 4)
    (x : ℕ) (hx : #(univ.filter fun v => G.degree v = 4) = x) :
    ∑ v, G.degree v = 2 * #G.edgeFinset ∧ #(univ.filter fun v => G.degree v = 3) = 12 - x ∧
      4 * x + 3 * (12 - x) = 2 * #G.edgeFinset ∧ x ≤ 12 := by
  have h0 := rokovanje G
  have h1 : (univ.filter fun v => ¬ G.degree v = 4) = univ.filter fun v => G.degree v = 3 :=
    filter_congr fun v _ => by have := h v; omega
  have h2 := card_filter_add_card_filter_not (s := (univ : Finset (Fin 12))) fun v => G.degree v = 4
  rw [h1, hx, card_univ, Fintype.card_fin] at h2
  have h3 := sum_filter_add_sum_filter_not (univ : Finset (Fin 12)) (fun v => G.degree v = 4) fun v => G.degree v
  rw [h1, sum_congr rfl (g := fun _ => 4) fun v hv => (mem_filter.mp hv).2,
    sum_congr rfl (g := fun _ => 3) fun v hv => (mem_filter.mp hv).2, sum_const, sum_const, hx, h0] at h3
  simp only [smul_eq_mul] at h3
  refine ⟨h0, ?_, ?_, ?_⟩ <;> omega

example := primer_2_obrazec omrezje (by decide +kernel) 4 (by decide +kernel)

/-- Primer 2, korak 1: pri m = 20 je vsota stopenj 2m = 2 · 20 = 40.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-vsota
besedilo: »Vsota stopenj je $2m = 2 \cdot 20 = 40$.« -/
theorem primer_2_vsota (G : SimpleGraph (Fin 12)) [DecidableRel G.Adj] :
    #G.edgeFinset = 20 ↔ ∑ v, G.degree v = 2 * 20 ∧ 2 * 20 = 40 := by
  have := rokovanje G; omega

/-- Primer 2, korak 2: iz m = 20 dobimo enačbo 4x + 3(12 − x) = 40.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-enacba
besedilo: »Isto vsoto zapišemo po skupinah točk, dobimo enačbo $4x + 3(12 - x) = 40$.« -/
theorem primer_2_enacba (G : SimpleGraph (Fin 12)) [DecidableRel G.Adj] (hm : #G.edgeFinset = 20)
    (h : ∀ v, G.degree v = 3 ∨ G.degree v = 4) :
    4 * (#(univ.filter fun v => G.degree v = 4) : ℤ) + 3 * (12 - #(univ.filter fun v => G.degree v = 4)) = 40 := by
  obtain ⟨-, -, h1, h2⟩ := primer_2_obrazec G h _ rfl
  omega

/-- Pomožno: zgled omrežja ima 20 povezav.
pomozno -/
theorem omrezje_povezave : #omrezje.edgeFinset = 20 := by
  have h := rokovanje omrezje
  rw [show ∑ v, omrezje.degree v = 40 by decide +kernel] at h
  omega

example := primer_2_enacba omrezje omrezje_povezave (by decide +kernel)

/-- Primer 2, korak 3: 4x + 3(12 − x) = 40 je x + 36 = 40, torej x = 4.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-resitev
besedilo: »Enačbo poenostavimo v $x + 36 = 40$, zato $x = 4$.« -/
theorem primer_2_resitev (x : ℝ) : (4 * x + 3 * (12 - x) = 40 ↔ x + 36 = 40) ∧ (x + 36 = 40 ↔ x = 4) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 2, preizkus: 4 · 4 + 8 · 3 = 40 = 2 · 20.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-preizkus
besedilo: »Preizkus: $4 \cdot 4 + 8 \cdot 3 = 40$, kar je res $2 \cdot 20$.« -/
theorem primer_2_preizkus : 4 * 4 + 8 * 3 = 40 ∧ 40 = 2 * 20 := by decide

/-- Primer 2, odgovor: v vsakem takem omrežju imajo 4 usmerjevalniki štiri povezave, 8 pa tri (in tako omrežje obstaja).
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-2-odgovor
besedilo: »Odgovor: štirje usmerjevalniki imajo štiri povezave, osem jih ima tri.« -/
theorem primer_2_odgovor (G : SimpleGraph (Fin 12)) [DecidableRel G.Adj] (hm : #G.edgeFinset = 20)
    (h : ∀ v, G.degree v = 3 ∨ G.degree v = 4) :
    #(univ.filter fun v => G.degree v = 4) = 4 ∧ #(univ.filter fun v => G.degree v = 3) = 8 := by
  obtain ⟨-, h1, h2, h3⟩ := primer_2_obrazec G h _ rfl
  omega

example := primer_2_odgovor omrezje omrezje_povezave (by decide +kernel)

/-! ## Primer 3: tri barve -/

/-- Vsako barvanje povezav K_n s tremi barvami ima enobarvni trikotnik. -/
def TriBarve (n : ℕ) : Prop :=
  ∀ c : Fin n → Fin n → Fin 3, (∀ x y, c x y = c y x) →
    ∃ x y z, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ c x y = c y z ∧ c y z = c x z

/-- Primer 3, obrazec: med N predmeti v k > 0 predalih je v nekem vsaj ⌈N/k⌉ predmetov; R(3, 3) = 6.
trditev: MAT-TEK-SS/grafi-in-barvanja#dirichlet
besedilo: »Dirichletovo načelo: med $N$ predmeti v $k$ predalih je v nekem predalu vsaj $\left\lceil \frac{N}{k} \right\rceil$ predmetov; poleg tega $R(3, 3) = 6$« -/
theorem dirichlet {N k : ℕ} (hk : 0 < k) (f : Fin N → Fin k) :
    (∃ y, ⌈(N : ℚ) / k⌉₊ ≤ #(univ.filter fun i => f i = y)) ∧ R 3 3 = 6 := by
  refine ⟨?_, r_33⟩
  have hk' : (k : ℚ) ≠ 0 := by positivity
  obtain ⟨y, -, hy⟩ := exists_le_card_fiber_of_nsmul_le_card_of_maps_to (s := (univ : Finset (Fin N)))
    (t := (univ : Finset (Fin k))) (f := f) (b := (N : ℚ) / k) (fun _ _ => Finset.mem_univ _) ⟨⟨0, hk⟩, Finset.mem_univ _⟩
    (by simp; field_simp; rfl)
  exact ⟨y, Nat.ceil_le.mpr hy⟩

example := dirichlet (N := 5) (k := 2) (by norm_num) (fun i => ⟨i.val % 2, Nat.mod_lt _ (by norm_num)⟩)

/-- Primer 3, korak 2: iz telefona A v K₁₇ gre 16 povezav treh barv, vsaj ⌈16/3⌉ = 6 je iste barve.
trditev: MAT-TEK-SS/grafi-in-barvanja#sest-iste-barve
besedilo: »Iz njega gre $16$ povezav, barve so tri. Po Dirichletu je vsaj $\left\lceil \frac{16}{3} \right\rceil = 6$ povezav iste barve« -/
theorem sest_iste_barve : ⌈(16 : ℚ) / 3⌉₊ = 6 ∧ ∀ (c : Fin 17 → Fin 17 → Fin 3) (A : Fin 17),
    #(univ.erase A) = 16 ∧ ∃ k, 6 ≤ #((univ.erase A).filter fun x => c A x = k) := by
  refine ⟨by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num, fun c A => ?_⟩
  have h16 : #(univ.erase A) = 16 := by simp
  obtain ⟨k, -, hk⟩ := exists_lt_card_fiber_of_mul_lt_card_of_maps_to (s := univ.erase A) (t := (univ : Finset (Fin 3)))
    (f := fun x => c A x) (n := 5) (fun _ _ => Finset.mem_univ _) (by rw [h16]; simp)
  exact ⟨h16, k, hk⟩

/-- Primer 3, korak 3: če sta B_i in B_j z A povezana z barvo k in med seboj tudi, je A B_i B_j enobarvni trikotnik.
trditev: MAT-TEK-SS/grafi-in-barvanja#wifi-trikotnik
besedilo: »Če sta katera dva izmed $B_1, \dots, B_6$ povezana prek Wi-Fi, recimo $B_i$ in $B_j$, je $A B_i B_j$ trikotnik Wi-Fi in smo končali.« -/
theorem wifi_trikotnik {V : Type*} (c : V → V → Fin 3) (k : Fin 3) (A B B' : V) (h1 : c A B = k) (h2 : c A B' = k)
    (h3 : c B B' = k) : c A B = c B B' ∧ c B B' = c A B' := ⟨h1.trans h3.symm, h3.trans h2.symm⟩

example := wifi_trikotnik (fun _ _ : Fin 3 => 0) 0 0 1 2 rfl rfl rfl

/-- Pomožno: šest točk brez barve k med sabo ima enobarvni trikotnik (ostaneta dve barvi).
pomozno -/
theorem brez_barve {V : Type*} (c : V → V → Fin 3) (hc : ∀ x y, c x y = c y x) (k : Fin 3) (S : Finset V) (hS : 6 ≤ #S)
    (h : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → c x y ≠ k) :
    ∃ x y z, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ c x y = c y z ∧ c y z = c x z := by
  classical
  let G : SimpleGraph V := SimpleGraph.fromRel fun x y => c x y = k + 1
  have hG : ∀ x y, G.Adj x y ↔ x ≠ y ∧ c x y = k + 1 := by
    intro x y
    simp only [G, SimpleGraph.fromRel_adj, hc y x, or_self]
  have key : ∀ k a b : Fin 3, a ≠ k → a ≠ k + 1 → b ≠ k → b ≠ k + 1 → a = b := by decide
  rcases ram_prenos ram_6 G S hS with ⟨T, hT, h3⟩ | ⟨T, hT, h3⟩
  · obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := SimpleGraph.is3Clique_iff.mp h3
    rw [hG] at hxy hxz hyz
    exact ⟨x, y, z, hxy.1, hyz.1, hxz.1, hxy.2.trans hyz.2.symm, hyz.2.trans hxz.2.symm⟩
  · obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := SimpleGraph.is3Clique_iff.mp h3
    rw [SimpleGraph.compl_adj, hG] at hxy hxz hyz
    have hx : x ∈ S := hT (by simp)
    have hy : y ∈ S := hT (by simp)
    have hz : z ∈ S := hT (by simp)
    have h1 := h x hx y hy hxy.1
    have h2 := h y hy z hz hyz.1
    have h4 := h x hx z hz hxz.1
    exact ⟨x, y, z, hxy.1, hyz.1, hxz.1, key k _ _ h1 (fun e => hxy.2 ⟨hxy.1, e⟩) h2 (fun e => hyz.2 ⟨hyz.1, e⟩),
      key k _ _ h2 (fun e => hyz.2 ⟨hyz.1, e⟩) h4 (fun e => hxz.2 ⟨hxz.1, e⟩)⟩

/-- Pomožno: 17 točk pri treh barvah zadošča.
pomozno -/
theorem tri_barve_17 : TriBarve 17 := by
  intro c hc
  obtain ⟨-, k, hk⟩ := sest_iste_barve.2 c 0
  by_cases h : ∃ x ∈ (univ.erase (0 : Fin 17)).filter (fun x => c 0 x = k),
      ∃ y ∈ (univ.erase (0 : Fin 17)).filter (fun x => c 0 x = k), x ≠ y ∧ c x y = k
  · obtain ⟨x, hx, y, hy, hxy, h⟩ := h
    simp only [mem_filter, mem_erase, Finset.mem_univ, and_true] at hx hy
    exact ⟨0, x, y, hx.1.symm, hxy, hy.1.symm, wifi_trikotnik c k 0 x y hx.2 hy.2 h⟩
  · push Not at h
    exact brez_barve c hc k _ hk h

/-- Primer 3, konec: če med šestimi telefoni B₁, …, B₆ ni povezave Wi-Fi (barva k), je med njimi enobarvni trikotnik; zato med
17 telefoni pri treh načinih vedno obstajajo trije, ki med seboj komunicirajo na isti način.
trditev: MAT-TEK-SS/grafi-in-barvanja#primer-3-odgovor
besedilo: »To je $K_6$, pobarvan z dvema barvama, in ker je $R(3, 3) = 6$, ima enobarvni trikotnik (Bluetooth ali NFC). V vsakem primeru obstajajo trije telefoni, ki med seboj komunicirajo na isti način.« -/
theorem primer_3_odgovor :
    R 3 3 = 6 ∧ (∀ (c : Fin 6 → Fin 6 → Fin 3) (k : Fin 3), (∀ x y, c x y = c y x) → (∀ x y, x ≠ y → c x y ≠ k) →
      ∃ x y z, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ c x y = c y z ∧ c y z = c x z) ∧ TriBarve 17 :=
  ⟨r_33, fun c k hc h => brez_barve c hc k univ (by simp) fun x _ y _ => h x y, tri_barve_17⟩

example := primer_3_odgovor.2.1 (fun _ _ => 1) 0 (fun _ _ => rfl) (fun _ _ _ => by decide)

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: vsota stopenj 40 je dvakratno število povezav, m = 40/2 = 20.
trditev: MAT-TEK-SS/grafi-in-barvanja#napaka-dvojno-stetje
besedilo: »je vsak kabel štel dvakrat, enkrat pri vsakem krajišču. Pravilno je $m = \frac{40}{2} = 20$.« -/
theorem napaka_dvojno_stetje {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    (∑ v, G.degree v = 40 ↔ #G.edgeFinset = 40 / 2) ∧ 40 / 2 = 20 := by
  have := rokovanje G; omega

/-- Pogoste napake: natanko ena točka z liho stopnjo ni nikoli mogoča; takih točk je sodo mnogo.
trditev: MAT-TEK-SS/grafi-in-barvanja#napaka-ena-liha
besedilo: »Lema o rokovanju zahteva sodo število takih točk.« -/
theorem napaka_ena_liha {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    Even #(univ.filter fun v => Odd (G.degree v)) ∧ #(univ.filter fun v => Odd (G.degree v)) ≠ 1 := by
  have h := lihe_stopnje G
  exact ⟨h, fun h1 => by rw [h1] at h; exact absurd h (by decide)⟩

/-- Pogoste napake: med petimi povezavami dveh barv so vsaj ⌈5/2⌉ = 3 iste barve (ne le dve). Trije sosedi B, C, D točke A po
isti barvi že dajo enobarvni trikotnik med A, B, C, D; dva soseda ne zadoščata: v petkotniku z zvezdo ima točka dve polni
povezavi, enobarvnega trikotnika pa ni.
trditev: MAT-TEK-SS/grafi-in-barvanja#napaka-sibek-dirichlet
besedilo: »Pravilno je vsaj $\left\lceil \frac{5}{2} \right\rceil = 3$, in prav tretji sosed omogoči trikotnik.« -/
theorem napaka_sibek_dirichlet {V : Type*} [DecidableEq V] (G : SimpleGraph V) {A B C D : V} (h1 : B ≠ C) (h2 : C ≠ D)
    (h3 : B ≠ D) (hB : G.Adj A B) (hC : G.Adj A C) (hD : G.Adj A D) :
    ⌈(5 : ℚ) / 2⌉₊ = 3 ∧ (∀ f : Fin 5 → Fin 2, ∃ y, 3 ≤ #(univ.filter fun i => f i = y)) ∧
      (G.IsNClique 3 {A, B, C} ∨ G.IsNClique 3 {A, C, D} ∨ G.IsNClique 3 {A, B, D} ∨ Gᶜ.IsNClique 3 {B, C, D}) ∧
      ∃ (H : SimpleGraph (Fin 5)) (P Q R : Fin 5), Q ≠ R ∧ H.Adj P Q ∧ H.Adj P R ∧
        ¬ ((∃ S, H.IsNClique 3 S) ∨ ∃ S, Hᶜ.IsNClique 3 S) := by
  refine ⟨tri_iste_barve.1, fun f => ?_, ?_, petkotnik, 0, 1, 4, by decide, by decide, by decide, not_or.mpr petkotnik_brez⟩
  · obtain ⟨y, hy⟩ := (dirichlet (by norm_num) f).1
    exact ⟨y, by rw [← tri_iste_barve.1]; exact_mod_cast hy⟩
  · have := sosedi_a G hB hC hD h1 h2 h3
    tauto

example := napaka_sibek_dirichlet (graf fun x _ : Fin 4 => x = 0) (A := 0) (B := 1) (C := 2) (D := 3) (by decide) (by decide)
  (by decide) (by decide) (by decide) (by decide)

/-- Pogoste napake: pri nekaj barvanjih K₅ enobarvni trikotnik obstaja (vse polno), pri petkotniku z zvezdo pa ne.
trditev: MAT-TEK-SS/grafi-in-barvanja#napaka-poskusi
besedilo: »Nekaj barvanj $K_5$ z enobarvnim trikotnikom še ne dokaže, da ga ima vsako.« -/
theorem napaka_poskusi : (∃ (G : SimpleGraph (Fin 5)) (S : _), G.IsNClique 3 S) ∧
    ¬ ∀ G : SimpleGraph (Fin 5), (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S :=
  ⟨⟨⊤, {0, 1, 2}, by simp [SimpleGraph.is3Clique_triple_iff]⟩, ne_ram_5⟩

/-- Pogoste napake: R(3, 3) = 6 zagotavlja trikotnik ene ali druge barve; če so vse povezave črtkane (G brez povezav),
polnega trikotnika ni.
trditev: MAT-TEK-SS/grafi-in-barvanja#napaka-barva
besedilo: »$R(3, 3) = 6$ zagotavlja trikotnik ene *ali* druge barve. Da je poln, ni zagotovljeno: če so vse povezave črtkane, polnega trikotnika ni.« -/
theorem napaka_barva : R 3 3 = 6 ∧ (∀ G : SimpleGraph (Fin 6), (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S) ∧
    ¬ ∃ S, (⊥ : SimpleGraph (Fin 6)).IsNClique 3 S := by
  refine ⟨r_33, ram_6, fun ⟨S, hS⟩ => ?_⟩
  obtain ⟨x, y, z, h, -⟩ := SimpleGraph.is3Clique_iff.mp hS
  exact h

/-- Povzetek: K_n ima (n nad 2) povezav.
trditev: MAT-TEK-SS/grafi-in-barvanja#povzetek-polni
besedilo: »Polni graf $K_n$ ima $\binom{n}{2}$ povezav.« -/
theorem povzetek_polni {V : Type*} [Fintype V] [DecidableEq V] :
    #(⊤ : SimpleGraph V).edgeFinset = (Fintype.card V).choose 2 := SimpleGraph.card_edgeFinset_top_eq_card_choose_two

/-- Povzetek: vsota stopenj je 2m, točk z liho stopnjo je sodo mnogo.
trditev: MAT-TEK-SS/grafi-in-barvanja#povzetek-rokovanje
besedilo: »Lema o rokovanju: vsota vseh stopenj je $2m$. Zato je točk z liho stopnjo sodo mnogo.« -/
theorem povzetek_rokovanje {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * #G.edgeFinset ∧ Even #(univ.filter fun v => Odd (G.degree v)) := ⟨rokovanje G, lihe_stopnje G⟩

/-- Povzetek: vsako barvanje K₆ ima enobarvni trikotnik, petkotnik s polnimi stranicami in črtkanimi diagonalami ga nima.
trditev: MAT-TEK-SS/grafi-in-barvanja#povzetek-r33
besedilo: »$R(3, 3) = 6$: vsako barvanje povezav $K_6$ z dvema barvama ima enobarvni trikotnik. Pri $K_5$ ga petkotnik s polnimi stranicami in črtkanimi diagonalami nima.« -/
theorem povzetek_r33 : R 3 3 = 6 ∧ (∀ G : SimpleGraph (Fin 6), (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S) ∧
    (¬ ∃ S, petkotnik.IsNClique 3 S) ∧ ¬ ∃ S, petkotnikᶜ.IsNClique 3 S := ⟨r_33, ram_6, petkotnik_brez⟩

/-- Povzetek: tri barve na 17 točkah: iz vsake točke gre šest povezav iste barve, enobarvni trikotnik vedno obstaja.
trditev: MAT-TEK-SS/grafi-in-barvanja#povzetek-tri-barve
besedilo: »Tri barve na $17$ točkah: Dirichlet da šest sosedov iste barve, med njimi uporabimo $R(3, 3) = 6$.« -/
theorem povzetek_tri_barve :
    (∀ (c : Fin 17 → Fin 17 → Fin 3) (A : Fin 17), ∃ k, 6 ≤ #((univ.erase A).filter fun x => c A x = k)) ∧ R 3 3 = 6 ∧
      TriBarve 17 := ⟨fun c A => (sest_iste_barve.2 c A).2, r_33, tri_barve_17⟩

/-! ## Na sliki in bolj natančno -/

/-- Na sliki: tri polne povezave iz A do B, C, D: kakor koli pobarvamo BC, CD, BD, dobimo enobarvni trikotnik; R(3, 3) = 6.
trditev: MAT-TEK-SS/grafi-in-barvanja#na-sliki
besedilo: »Ves dokaz $R(3, 3) = 6$ na eni sliki:« -/
theorem na_sliki : R 3 3 = 6 ∧ ∀ (G : SimpleGraph (Fin 6)) (A B C D : Fin 6), G.Adj A B → G.Adj A C → G.Adj A D → B ≠ C →
    C ≠ D → B ≠ D →
      G.IsNClique 3 {A, B, C} ∨ G.IsNClique 3 {A, C, D} ∨ G.IsNClique 3 {A, B, D} ∨ Gᶜ.IsNClique 3 {B, C, D} := by
  refine ⟨r_33, fun G A B C D hB hC hD h1 h2 h3 => ?_⟩
  have := sosedi_a G hB hC hD h1 h2 h3
  tauto

example := na_sliki.2 (⊤ : SimpleGraph (Fin 6)) 0 1 2 3 (by simp) (by simp) (by simp) (by decide) (by decide) (by decide)

/-- Na sliki: polna siva črta (npr. BC) zapre poln trikotnik z A.
trditev: MAT-TEK-SS/grafi-in-barvanja#siva-polna
besedilo: »Če katerokoli pobarvaš polno, se zapre poln trikotnik z $A$.« -/
theorem siva_polna {V : Type*} [DecidableEq V] (G : SimpleGraph V) (A X Y : V) (hX : G.Adj A X) (hY : G.Adj A Y)
    (h : G.Adj X Y) : G.IsNClique 3 {A, X, Y} := SimpleGraph.is3Clique_triple_iff.mpr ⟨hX, hY, h⟩

example := siva_polna (⊤ : SimpleGraph (Fin 3)) 0 1 2 (by simp) (by simp) (by simp)

/-- Na sliki: če so BC, CD, BD črtkane, je trikotnik BCD črtkan.
trditev: MAT-TEK-SS/grafi-in-barvanja#sive-crtkane
besedilo: »Če vse tri pobarvaš črtkano, je trikotnik $BCD$ črtkan.« -/
theorem sive_crtkane {V : Type*} [DecidableEq V] (G : SimpleGraph V) (B C D : V) (h1 : Gᶜ.Adj B C) (h2 : Gᶜ.Adj C D)
    (h3 : Gᶜ.Adj B D) : Gᶜ.IsNClique 3 {B, C, D} := SimpleGraph.is3Clique_triple_iff.mpr ⟨h1, h3, h2⟩

example := sive_crtkane (⊥ : SimpleGraph (Fin 3)) 0 1 2 (by simp) (by simp) (by simp)

/-- Pomožno: rekurzivna ocena R(s, t) ≤ R(s − 1, t) + R(s, t − 1) za s, t ≥ 2.
pomozno -/
theorem r_rekurzija {s t : ℕ} (hs : 2 ≤ s) (ht : 2 ≤ t) : R s t ≤ R (s - 1) t + R s (t - 1) := by
  obtain ⟨s, rfl⟩ : ∃ s', s = s' + 2 := ⟨s - 2, by omega⟩
  obtain ⟨t, rfl⟩ : ∃ t', t = t' + 2 := ⟨t - 2, by omega⟩
  change R (s + 2) (t + 2) ≤ R (s + 1) (t + 2) + R (s + 2) (t + 1)
  have h1 : Ram (R (s + 1) (t + 2)) (s + 1) (t + 2) := (r_najmanjsi (by omega) (by omega)).1
  have h2 : Ram (R (s + 2) (t + 1)) (s + 2) (t + 1) := (r_najmanjsi (by omega) (by omega)).1
  exact Nat.sInf_le (ram_rekurzija h1 h2 (by have := ram_poz h1; omega))

/-- Pomožno: R(1, t) = 1 za t ≥ 1.
pomozno -/
theorem r_1 {t : ℕ} (ht : 1 ≤ t) : R 1 t = 1 := by
  obtain ⟨t, rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by omega⟩
  exact r_enako (n := 0) (ram_ena _) fun h => absurd (ram_poz (s := 0) h) (by norm_num)

/-- Splošna ocena: R(1, t) = 1 in R(2, t) = t (t ≥ 1) ter rekurzivna ocena (s, t ≥ 2).
trditev: MAT-TEK-SS/grafi-in-barvanja#r-2-t
besedilo: »Za Ramseyjeva števila velja $R(1, t) = 1$, $R(2, t) = t$ in za $s, t \ge 2$ rekurzivna ocena« -/
theorem r_2_t : (∀ t, 1 ≤ t → R 1 t = 1) ∧ (∀ t, 1 ≤ t → R 2 t = t) ∧
    ∀ s t, 2 ≤ s → 2 ≤ t → R s t ≤ R (s - 1) t + R s (t - 1) :=
  ⟨fun _ h => r_1 h, fun _ h => r_2 h, fun _ _ h h' => r_rekurzija h h'⟩

example := And.intro (r_2_t.1 3 (by norm_num)) (And.intro (r_2_t.2.1 3 (by norm_num)) (r_2_t.2.2 3 3 (by norm_num) (by norm_num)))

/-- Rekurzivna ocena za s, t ≥ 2.
trditev: MAT-TEK-SS/grafi-in-barvanja#rekurzivna-ocena
besedilo: »$$R(s, t) \le R(s - 1, t) + R(s, t - 1)$$« -/
theorem rekurzivna_ocena {s t : ℕ} (hs : 2 ≤ s) (ht : 2 ≤ t) : R s t ≤ R (s - 1) t + R s (t - 1) := r_rekurzija hs ht

example := rekurzivna_ocena (s := 3) (t := 4) (by norm_num) (by norm_num)

/-- Dokaz ocene: v K_N, N = R(s − 1, t) + R(s, t − 1), ima točka A N − 1 povezav, zato vsaj R(s − 1, t) polnih ali vsaj
R(s, t − 1) črtkanih.
trditev: MAT-TEK-SS/grafi-in-barvanja#dokaz-ocene
besedilo: »Točka $A$ ima v njem $R(s - 1, t) + R(s, t - 1) - 1$ povezav, zato po Dirichletu vsaj $R(s - 1, t)$ polnih ali vsaj $R(s, t - 1)$ črtkanih.« -/
theorem dokaz_ocene (s t : ℕ) (G : SimpleGraph (Fin (R (s - 1) t + R s (t - 1)))) [DecidableRel G.Adj]
    (A : Fin (R (s - 1) t + R s (t - 1))) :
    G.degree A + Gᶜ.degree A = R (s - 1) t + R s (t - 1) - 1 ∧
      (R (s - 1) t ≤ G.degree A ∨ R s (t - 1) ≤ Gᶜ.degree A) := by
  have h := G.degree_compl A
  have h' := G.degree_lt_card_verts A
  rw [Fintype.card_fin] at h h'
  omega

/-- Graf na 8 točkah: krog in nasprotni pari; nima trikotnika in nima štirih paroma nepovezanih točk. -/
abbrev osmerec : SimpleGraph (Fin 8) := graf fun x y => y = x + 1 || y = x + 4

/-- Pomožno: R(3, 4) = 9.
pomozno -/
theorem r_34 : R 3 4 = 9 := by
  have h4 : Ram 4 2 4 := by
    have := (r_najmanjsi (s := 2) (t := 4) (by norm_num) (by norm_num)).1
    rwa [r_2 (by norm_num)] at this
  refine r_enako (n := 8) (fun G => ?_) fun h => ?_
  · classical
    by_contra hG
    have key : ∀ v, G.degree v = 3 := by
      intro v
      have hd := G.degree_compl v
      have hl := G.degree_lt_card_verts v
      rw [Fintype.card_fin] at hd hl
      have h1 : ¬ 4 ≤ G.degree v := by
        intro h
        rcases ram_prenos h4 G (G.neighborFinset v) (by rwa [G.card_neighborFinset_eq_degree]) with ⟨T, hs, hT⟩ | ⟨T, -, hT⟩
        · exact hG (Or.inl ⟨insert v T, hT.insert fun x hx => (G.mem_neighborFinset v x).mp (hs hx)⟩)
        · exact hG (Or.inr ⟨T, hT⟩)
      have h2 : ¬ 6 ≤ Gᶜ.degree v := by
        intro h
        rcases ram_prenos ram_6 G (Gᶜ.neighborFinset v) (by rwa [Gᶜ.card_neighborFinset_eq_degree]) with
          ⟨T, -, hT⟩ | ⟨T, hs, hT⟩
        · exact hG (Or.inl ⟨T, hT⟩)
        · exact hG (Or.inr ⟨insert v T, hT.insert fun x hx => (Gᶜ.mem_neighborFinset v x).mp (hs hx)⟩)
      omega
    exact devet_ur.2.2.2 ⟨G, inferInstance, key⟩
  · rcases h osmerec with h | h
    · exact absurd h (by decide +kernel)
    · exact absurd h (by decide +kernel)

/-- Kvadratni ostanki po modulu 17. -/
def kvadratni (d : Fin 17) : Bool := d ∈ ([1, 2, 4, 8, 9, 13, 15, 16] : List (Fin 17))

/-- Paleyjev graf na 17 točkah: točki sta povezani, kadar je razlika kvadratni ostanek po modulu 17. -/
abbrev paley : SimpleGraph (Fin 17) := graf fun x y => kvadratni (y - x)

/-- Pomožno: poln K₄ da štiri paroma povezane točke.
pomozno -/
theorem stiri_tocke {V : Type*} {G : SimpleGraph V} {S : Finset V} (h : G.IsNClique 4 S) :
    ∃ a b c d, G.Adj a b ∧ G.Adj a c ∧ G.Adj b c ∧ G.Adj a d ∧ G.Adj b d ∧ G.Adj c d := by
  classical
  obtain ⟨d, T, hd, rfl, hT⟩ := card_eq_succ.mp h.card_eq
  have h3 : G.IsNClique 3 T := ⟨h.isClique.subset (by simp), hT⟩
  obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ := SimpleGraph.is3Clique_iff.mp h3
  have hx : ∀ x ∈ ({a, b, c} : Finset V), G.Adj x d := fun x hx =>
    h.isClique (by simp only [coe_insert, Set.mem_insert_iff]; right; simpa using hx) (by simp)
      (by rintro rfl; exact hd hx)
  exact ⟨a, b, c, d, hab, hac, hbc, hx a (by simp), hx b (by simp), hx c (by simp)⟩

/-- Pomožno: Paleyjev graf nima ne polnega ne črtkanega K₄.
pomozno -/
theorem paley_brez :
    (∀ a b, paley.Adj a b → ∀ c, paley.Adj a c → paley.Adj b c → ∀ d, paley.Adj a d → paley.Adj b d → ¬ paley.Adj c d) ∧
      ∀ a b, paleyᶜ.Adj a b → ∀ c, paleyᶜ.Adj a c → paleyᶜ.Adj b c → ∀ d, paleyᶜ.Adj a d → paleyᶜ.Adj b d →
        ¬ paleyᶜ.Adj c d :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- Pomožno: R(4, 4) = 18.
pomozno -/
theorem r_44 : R 4 4 = 18 := by
  have h : Ram 9 3 4 := r_34 ▸ (r_najmanjsi (s := 3) (t := 4) (by norm_num) (by norm_num)).1
  refine r_enako (n := 17) (ram_rekurzija (a := 9) (b := 9) h (ram_simetrija h) (by norm_num)) fun h17 => ?_
  rcases h17 paley with ⟨S, hS⟩ | ⟨S, hS⟩
  · obtain ⟨a, b, c, d, h1, h2, h3, h4, h5, h6⟩ := stiri_tocke hS
    exact paley_brez.1 a b h1 c h2 h3 d h4 h5 h6
  · obtain ⟨a, b, c, d, h1, h2, h3, h4, h5, h6⟩ := stiri_tocke hS
    exact paley_brez.2 a b h1 c h2 h3 d h4 h5 h6

/-- Ocena da R(3, 4) ≤ R(2, 4) + R(3, 3) = 4 + 6 = 10, prava vrednost je 9; R(4, 4) = 18 (spodnjo mejo da Paleyjev graf na 17
točkah).
trditev: MAT-TEK-SS/grafi-in-barvanja#r-3-4
besedilo: »Ocena da $R(3, 4) \le 4 + 6 = 10$; prava vrednost je $9$. Znano je še $R(4, 4) = 18$« -/
theorem r_3_4 : R 3 4 ≤ R 2 4 + R 3 3 ∧ R 2 4 = 4 ∧ R 3 3 = 6 ∧ 4 + 6 = 10 ∧ R 3 4 = 9 ∧ R 4 4 = 18 :=
  ⟨r_rekurzija (by norm_num) (by norm_num), r_2 (by norm_num), r_33, rfl, r_34, r_44⟩

/-- Barvanje K₁₆ s tremi barvami: barvo določa razred vrednosti x XOR y (kubični razredi obsega s 16 elementi). -/
def barvanje16 (x y : Fin 16) : Fin 3 := [0, 0, 1, 1, 2, 2, 2, 1, 0, 2, 0, 1, 0, 1, 2, 0].getD (x.val ^^^ y.val) 0

/-- Pomožno: barvanje K₁₆ je simetrično in nima enobarvnega trikotnika.
pomozno -/
theorem barvanje16_brez : (∀ x y, barvanje16 x y = barvanje16 y x) ∧
    ∀ x y z, x ≠ y → y ≠ z → x ≠ z → ¬ (barvanje16 x y = barvanje16 y z ∧ barvanje16 y z = barvanje16 x z) :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- Tri barve: 17 točk zadošča, obstaja barvanje K₁₆ brez enobarvnega trikotnika, zato je 17 najmanjše možno število.
trditev: MAT-TEK-SS/grafi-in-barvanja#tri-barve-najmanj
besedilo: »Obstaja barvanje $K_{16}$ s tremi barvami brez enobarvnega trikotnika, zato je $17$ najmanjše možno število.« -/
theorem tri_barve_najmanj : ¬ TriBarve 16 ∧ IsLeast {n | TriBarve n} 17 := by
  have key : ∀ n ≤ 16, ¬ TriBarve n := by
    intro n hn h
    obtain ⟨x, y, z, h1, h2, h3, h4⟩ := h (fun x y => barvanje16 (Fin.castLE hn x) (Fin.castLE hn y))
      fun x y => barvanje16_brez.1 _ _
    have hi := Fin.castLE_injective hn
    exact barvanje16_brez.2 _ _ _ (hi.ne h1) (hi.ne h2) (hi.ne h3) h4
  exact ⟨key 16 le_rfl, tri_barve_17, fun n hn => by by_contra h; exact key n (by omega) hn⟩

/-- Dvobarvni koti: trojice (v, x, y), pri katerih je v–x polna in v–y črtkana povezava. -/
def koti (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] : Finset (Fin 6 × Fin 6 × Fin 6) :=
  univ.filter fun p => G.Adj p.1 p.2.1 ∧ Gᶜ.Adj p.1 p.2.2

/-- Trikotniki (trojke točk), ki niso enobarvni. -/
def neenobarvni (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] : Finset (Finset (Fin 6)) :=
  (powersetCard 3 univ).filter fun S => ¬ (G.IsNClique 3 S ∨ Gᶜ.IsNClique 3 S)

/-- Pomožno: vsak neenobarvni trikotnik ima vsaj dva dvobarvna kota.
pomozno -/
theorem dva_kota (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] {S : Finset (Fin 6)} (hS : S ∈ neenobarvni G) :
    2 ≤ #((koti G).filter fun p => {p.1, p.2.1, p.2.2} = S) := by
  obtain ⟨h3, hm⟩ := mem_filter.mp hS
  obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ := card_eq_three.mp (mem_powersetCard.mp h3).2
  have two : ∀ v x y v' x' y' : Fin 6, v ≠ v' → G.Adj v x → Gᶜ.Adj v y → G.Adj v' x' → Gᶜ.Adj v' y' →
      ({v, x, y} : Finset (Fin 6)) = {a, b, c} → ({v', x', y'} : Finset (Fin 6)) = {a, b, c} →
      2 ≤ #((koti G).filter fun p => {p.1, p.2.1, p.2.2} = ({a, b, c} : Finset (Fin 6))) := by
    intro v x y v' x' y' hv h1 h2 h1' h2' e e'
    rw [← card_pair (a := (v, x, y)) (b := (v', x', y')) (by simp [hv])]
    refine card_le_card fun p hp => ?_
    rcases (by simpa using hp : p = (v, x, y) ∨ p = (v', x', y')) with rfl | rfl
    · exact mem_filter.mpr ⟨mem_filter.mpr ⟨Finset.mem_univ _, h1, h2⟩, e⟩
    · exact mem_filter.mpr ⟨mem_filter.mpr ⟨Finset.mem_univ _, h1', h2'⟩, e'⟩
  have cc : ∀ {x y}, x ≠ y → ¬ G.Adj x y → Gᶜ.Adj x y := fun h h' => (G.compl_adj _ _).mpr ⟨h, h'⟩
  have bac : ({b, a, c} : Finset (Fin 6)) = {a, b, c} := insert_comm b a {c}
  have acb : ({a, c, b} : Finset (Fin 6)) = {a, b, c} := by rw [pair_comm c b]
  have bca : ({b, c, a} : Finset (Fin 6)) = {a, b, c} := by rw [pair_comm c a, bac]
  have cab : ({c, a, b} : Finset (Fin 6)) = {a, b, c} := by rw [insert_comm c a, acb]
  have cba : ({c, b, a} : Finset (Fin 6)) = {a, b, c} := by rw [insert_comm c b, bca]
  simp only [SimpleGraph.is3Clique_triple_iff, not_or] at hm
  by_cases h1 : G.Adj a b <;> by_cases h2 : G.Adj a c <;> by_cases h3 : G.Adj b c
  · exact absurd ⟨h1, h2, h3⟩ hm.1
  · exact two b a c c a b hbc h1.symm (cc hbc h3) h2.symm (cc hbc.symm fun h => h3 h.symm) bac cab
  · exact two a b c c b a hac h1 (cc hac h2) h3.symm (cc hac.symm fun h => h2 h.symm) rfl cba
  · exact two a b c b a c hab h1 (cc hac h2) h1.symm (cc hbc h3) rfl bac
  · exact two a c b b c a hab h2 (cc hab h1) h3 (cc hab.symm fun h => h1 h.symm) acb bca
  · exact two a c b c a b hac h2 (cc hab h1) h2.symm (cc hbc.symm fun h => h3 h.symm) acb cab
  · exact two b c a c b a hbc h3 (cc hab.symm fun h => h1 h.symm) h3.symm (cc hac.symm fun h => h2 h.symm) bca cba
  · exact absurd ⟨cc hab h1, cc hac h2, cc hbc h3⟩ hm.2

/-- Pomožno: vsaka točka je vrh natanko r(5 − r) dvobarvnih kotov, kjer je r njena stopnja (število polnih povezav).
pomozno -/
theorem koti_v (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] (v : Fin 6) :
    Gᶜ.degree v = 5 - G.degree v ∧ #((koti G).filter fun p => p.1 = v) = G.degree v * (5 - G.degree v) := by
  have hd : Gᶜ.degree v = 5 - G.degree v := by
    have := G.degree_compl v
    rwa [Fintype.card_fin] at this
  have h : (koti G).filter (fun p => p.1 = v) = ({v} : Finset (Fin 6)) ×ˢ (G.neighborFinset v ×ˢ Gᶜ.neighborFinset v) := by
    ext ⟨a, x, y⟩
    simp only [koti, mem_filter, Finset.mem_univ, true_and, mem_product, mem_singleton, SimpleGraph.mem_neighborFinset]
    constructor
    · rintro ⟨h, rfl⟩; exact ⟨rfl, h⟩
    · rintro ⟨rfl, h⟩; exact ⟨h, rfl⟩
  exact ⟨hd, by rw [h, card_product, card_product, card_singleton, one_mul, G.card_neighborFinset_eq_degree,
    Gᶜ.card_neighborFinset_eq_degree, hd]⟩

/-- Pomožno: neenobarvni trikotnik ima natanko dva dvobarvna kota.
pomozno -/
theorem dva_natanko (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] {S : Finset (Fin 6)} (hS : S ∈ neenobarvni G) :
    #((koti G).filter fun p => {p.1, p.2.1, p.2.2} = S) = 2 := by
  refine le_antisymm ?_ (dva_kota G hS)
  obtain ⟨h3, hm⟩ := mem_filter.mp hS
  obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ := card_eq_three.mp (mem_powersetCard.mp h3).2
  have hsub : ((koti G).filter fun p => {p.1, p.2.1, p.2.2} = ({a, b, c} : Finset (Fin 6))) ⊆
      ({(a, b, c), (a, c, b), (b, a, c), (b, c, a), (c, a, b), (c, b, a)} : Finset (Fin 6 × Fin 6 × Fin 6)).filter
        fun p => G.Adj p.1 p.2.1 ∧ ¬ G.Adj p.1 p.2.2 := by
    rintro ⟨x, y, z⟩ hp
    obtain ⟨hp, e⟩ := mem_filter.mp hp
    obtain ⟨-, h1, h2⟩ := mem_filter.mp hp
    dsimp only at h1 h2 e
    rw [SimpleGraph.compl_adj] at h2
    have hxy := h1.ne
    have hyz : y ≠ z := by rintro rfl; exact h2.2 h1
    have hx : x ∈ ({a, b, c} : Finset (Fin 6)) := by rw [← e]; simp
    have hy : y ∈ ({a, b, c} : Finset (Fin 6)) := by rw [← e]; simp
    have hz : z ∈ ({a, b, c} : Finset (Fin 6)) := by rw [← e]; simp
    simp only [mem_insert, mem_singleton] at hx hy hz
    refine mem_filter.mpr ⟨?_, h1, h2.2⟩
    have := h2.1
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> rcases hz with rfl | rfl | rfl <;> simp_all
  refine (card_le_card hsub).trans ?_
  by_cases h1 : G.Adj a b <;> by_cases h2 : G.Adj a c <;> by_cases h3 : G.Adj b c <;>
    simp [filter_insert, filter_singleton, h1, h2, h3, G.adj_comm b a, G.adj_comm c a, G.adj_comm c b, card_le_two]

/-- V K₆ sta vedno vsaj dva enobarvna trikotnika: točka z r polnimi in 5 − r črtkanimi povezavami ima natanko r(5 − r) ≤ 6
dvobarvnih kotov, skupaj jih je največ 36; vsak neenobarvni trikotnik ima natanko dva taka kota, zato je neenobarvnih največ
36/2 = 18, enobarvnih pa vsaj 20 − 18 = 2.
trditev: MAT-TEK-SS/grafi-in-barvanja#vsaj-dva
besedilo: »Točka z $r$ polnimi in $5 - r$ črtkanimi povezavami ima $r(5 - r) \le 6$ takih parov, vseh skupaj je največ $6 \cdot 6 = 36$. Trikotnik, ki ni enobarven, ima natanko dva dvobarvna kota, zato je takih trikotnikov največ $\frac{36}{2} = 18$. Enobarvnih je vsaj $20 - 18 = 2$.« -/
theorem vsaj_dva (G : SimpleGraph (Fin 6)) [DecidableRel G.Adj] :
    (∀ v, Gᶜ.degree v = 5 - G.degree v ∧ #((koti G).filter fun p => p.1 = v) = G.degree v * (5 - G.degree v) ∧
        G.degree v * (5 - G.degree v) ≤ 6) ∧ #(koti G) ≤ 6 * 6 ∧ 6 * 6 = 36 ∧
      (∀ S ∈ neenobarvni G, #((koti G).filter fun p => {p.1, p.2.1, p.2.2} = S) = 2) ∧
      #(neenobarvni G) ≤ 36 / 2 ∧ 36 / 2 = 18 ∧ 20 - 18 = 2 ∧
      2 ≤ #((powersetCard 3 univ).filter fun S => G.IsNClique 3 S ∨ Gᶜ.IsNClique 3 S) := by
  have h1 : ∀ v, G.degree v * (5 - G.degree v) ≤ 6 := by
    intro v
    have hl := G.degree_lt_card_verts v
    rw [Fintype.card_fin] at hl
    generalize G.degree v = r at hl
    interval_cases r <;> norm_num
  have h2 : #(koti G) ≤ 6 * 6 := by
    rw [card_eq_sum_card_fiberwise (f := fun p => p.1) (t := univ) fun _ _ => Finset.mem_coe.mpr (Finset.mem_univ _)]
    calc ∑ v, #((koti G).filter fun p => p.1 = v) ≤ ∑ _v : Fin 6, 6 :=
          sum_le_sum fun v _ => by rw [(koti_v G v).2]; exact h1 v
      _ = 6 * 6 := by simp
  have h3 : #(neenobarvni G) * 2 ≤ #(koti G) := by
    calc #(neenobarvni G) * 2 = ∑ _S ∈ neenobarvni G, 2 := by simp
      _ ≤ ∑ S ∈ neenobarvni G, #((koti G).filter fun p => {p.1, p.2.1, p.2.2} = S) := sum_le_sum fun S hS => dva_kota G hS
      _ = #((koti G).filter fun p => ({p.1, p.2.1, p.2.2} : Finset (Fin 6)) ∈ neenobarvni G) :=
          sum_card_fiberwise_eq_card_filter _ _ _
      _ ≤ #(koti G) := card_filter_le _ _
  have h4 := card_filter_add_card_filter_not (s := powersetCard 3 (univ : Finset (Fin 6)))
    fun S => G.IsNClique 3 S ∨ Gᶜ.IsNClique 3 S
  rw [dvajset_trojk.1, dvajset_trojk.2] at h4
  have h5 : #(neenobarvni G) ≤ 18 := by omega
  refine ⟨fun v => ⟨(koti_v G v).1, (koti_v G v).2, h1 v⟩, h2, rfl, fun S hS => dva_natanko G hS, h5, rfl, rfl, ?_⟩
  rw [neenobarvni] at h5
  omega

example := (vsaj_dva (graf fun x y : Fin 6 => x = 0 && y = 1)).2.2.2.1 {0, 1, 2} (by decide +kernel)

/-! ## Preveri se -/

/-- Omrežje petih naprav z risbe: A, …, E so 0, …, 4; povezave AB, AC, BC, BD, CD, CE, DE. -/
abbrev naprave : SimpleGraph (Fin 5) :=
  graf fun x y => (x, y) ∈ ([(0, 1), (0, 2), (1, 2), (1, 3), (2, 3), (2, 4), (3, 4)] : List (Fin 5 × Fin 5))

/-- Preveri se: stopnje so 2, 3, 4, 3, 2 z vsoto 14 = 2 · 7; liho stopnjo imata natanko B in D.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-stopnje
besedilo: »Stopnje so $2$, $3$, $4$, $3$, $2$ za $A$, $B$, $C$, $D$, $E$. Vsota $14$ je $2 \cdot 7$, liho stopnjo imata dve točki, kot zahteva lema o rokovanju.« -/
theorem kviz_stopnje :
    (naprave.degree 0 = 2 ∧ naprave.degree 1 = 3 ∧ naprave.degree 2 = 4 ∧ naprave.degree 3 = 3 ∧ naprave.degree 4 = 2) ∧
      ∑ v, naprave.degree v = 14 ∧ 14 = 2 * 7 ∧ #naprave.edgeFinset = 7 ∧
      (univ.filter fun v => Odd (naprave.degree v)) = {1, 3} ∧ #(univ.filter fun v => Odd (naprave.degree v)) = 2 := by
  have h14 : ∑ v, naprave.degree v = 14 := by decide +kernel
  have h := rokovanje naprave
  exact ⟨by decide +kernel, h14, rfl, by omega, by decide +kernel, by decide +kernel⟩

/-- Preveri se: omrežje z 250 napravami ima povprečno stopnjo 4,8 natanko tedaj, ko ima 250 · 4,8/2 = 600 povezav.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-povprecje
besedilo: »$m = \frac{250 \cdot 4{,}8}{2} = 600$.« -/
theorem kviz_povprecje (G : SimpleGraph (Fin 250)) [DecidableRel G.Adj] :
    ((((∑ v, G.degree v : ℕ) : ℚ) / 250 = 4.8) ↔ (#G.edgeFinset : ℚ) = 250 * 4.8 / 2) ∧ (250 * 4.8 / 2 : ℚ) = 600 := by
  rw [rokovanje G]
  push_cast
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se (napačen odgovor): 31125 je število vseh parov 250 naprav, torej povezav polnega grafa.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-vsi-pari
besedilo: »To je število vseh parov naprav, kot da bi bila povezana vsaka z vsako.« -/
theorem kviz_vsi_pari : #(⊤ : SimpleGraph (Fin 250)).edgeFinset = 31125 := by
  rw [(polni_graf 250).1, Nat.choose_two_right]

/-- Preveri se: pri sedmih točkah enobarvni trikotnik vedno obstaja.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-k7
besedilo: »Pri sedmih točkah enobarvni trikotnik vedno obstaja, saj $K_7$ vsebuje $K_6$.« -/
theorem kviz_k7 (G : SimpleGraph (Fin 7)) : (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S := ram_mono ram_6 (by norm_num) G

/-- Preveri se: petkotnik z zvezdo je barvanje K₅ brez enobarvnega trikotnika.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-petkotnik
besedilo: »eno konkretno barvanje $K_5$ brez enobarvnega trikotnika. Petkotnik z zvezdo je tak.« -/
theorem kviz_petkotnik : ¬ ((∃ S, petkotnik.IsNClique 3 S) ∨ ∃ S, petkotnikᶜ.IsNClique 3 S) := not_or.mpr petkotnik_brez

/-- Omrežje 15 naprav, v katerem je vsaka povezana s po tremi na vsaki strani kroga. -/
abbrev petnajst : SimpleGraph (Fin 15) := graf fun x y => y = x + 1 || y = x + 2 || y = x + 3

/-- Preveri se (napačen odgovor 3): vsako povezavo štejeta obe krajišči: 15d = 2 · 45.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-15d
besedilo: »Delil si $45$ s $15$ in pozabil, da vsako povezavo štejeta obe krajišči: $15d = 2 \cdot 45$.« -/
theorem kviz_15d (G : SimpleGraph (Fin 15)) [DecidableRel G.Adj] (d : ℕ) (h : ∀ v, G.degree v = d) :
    45 / 15 = 3 ∧ (#G.edgeFinset = 45 ↔ 15 * d = 2 * 45) := by
  have := rokovanje G
  simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at this
  omega

example := kviz_15d petnajst 6 (by decide +kernel)

/-- Preveri se: 15 naprav z enako stopnjo d in 45 povezavami: 15d = 2 · 45 = 90, d = 6.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-sest
besedilo: »Po lemi o rokovanju je $15 \cdot d = 2 \cdot 45 = 90$, zato $d = 6$.« -/
theorem kviz_sest (G : SimpleGraph (Fin 15)) [DecidableRel G.Adj] (d : ℕ) (h : ∀ v, G.degree v = d)
    (hm : #G.edgeFinset = 45) : 15 * d = 2 * 45 ∧ 2 * 45 = 90 ∧ d = 6 := by
  have := (kviz_15d G d h).2.mp hm
  omega

example := kviz_sest petnajst 6 (by decide +kernel) ((kviz_15d petnajst 6 (by decide +kernel)).2.mpr rfl)

/-- Preveri se: za štiri točke je R(4, 4) = 18, šest dijakov ne zadošča.
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-r44
besedilo: »Za štiri točke potrebuješ veliko več: $R(4, 4) = 18$, šest dijakov ne zadošča.« -/
theorem kviz_r44 : R 4 4 = 18 ∧ ¬ Ram 6 4 4 := by
  refine ⟨r_44, fun h => ?_⟩
  have : R 4 4 ≤ 6 := Nat.sInf_le h
  rw [r_44] at this
  omega

/-- Preveri se: med šestimi dijaki obstajajo trije, ki so že vsi bili v isti ekipi, ali trije, ki niso bili še nikoli; barva
ni določena (če nihče ni bil z nikomer, prvih treh ni; če so bili vsi, drugih treh ni).
trditev: MAT-TEK-SS/grafi-in-barvanja#kviz-dijaki
besedilo: »Ker je $R(3, 3) = 6$, obstaja enobarvni trikotnik, ne vemo pa, katere barve.« -/
theorem kviz_dijaki : R 3 3 = 6 ∧ (∀ G : SimpleGraph (Fin 6), (∃ S, G.IsNClique 3 S) ∨ ∃ S, Gᶜ.IsNClique 3 S) ∧
    (¬ ∃ S, (⊥ : SimpleGraph (Fin 6)).IsNClique 3 S) ∧ ¬ ∃ S, (⊤ : SimpleGraph (Fin 6))ᶜ.IsNClique 3 S := by
  refine ⟨r_33, ram_6, napaka_barva.2.2, ?_⟩
  rw [compl_top]
  exact napaka_barva.2.2

end Evklid.Lekcije.MAT_TEK_SS.GrafiInBarvanja
