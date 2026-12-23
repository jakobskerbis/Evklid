/-
vir: content/lessons/UNI-ULFMF-DISKRETNA1/grafi.md
sha256: 5ce7ebfbe026da22431cffba1739e7c39eacc6362ceb99c9b3095b07275091b3
Model: graf je `SimpleGraph V` na končni množici vozlišč; Eulerjev sprehod je `Walk.IsEulerian`, Hamiltonov cikel
`Walk.IsHamiltonianCycle` (graf z vsaj 3 vozlišči), χ je `chromaticNumber`, Δ je `maxDegree`. Konkretni grafi so podani s seznamom
povezav (`gr`): tloris A, B, C, D, E = 0, …, 4; Z₁, …, Z₇ = 0, …, 6; L₁, L₂, L₃ = 0, 1, 2 in O₁, …, O₄ = 3, …, 6. Hodnik, cev in
povezava so isto; dolžina obhoda je število prevoženih povezav.
Ni v Leanu: Diracov izrek, Orejev in Brooksov izrek, izrek o štirih barvah in zahtevnost (O(m), NP-polnost), število izomerov
heksana, opis požrešnega postopka z najmanjšo barvo (dokazana je njegova posledica χ ≤ Δ + 1), konstrukcija
z dodanim vozliščem x (Eulerjev sprehod je dokazan neposredno), zgled »hiška« in drugi zgledi Eulerjevih sprehodov brez podanega
seznama povezav, verige propana, butana in izobutana, listi zvezde K₁,ₙ₋₁, da je pri Hamiltonovem K_{p,q} nujno p = q
(dokazan je primer p < q), časovna zahtevnost, risbe, zgodbe, uporaba v stroki,
vprašanja in navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.Grafi

open SimpleGraph Finset

set_option linter.unusedSectionVars false

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- Graf na vozliščih 0, …, n − 1 s podanim seznamom povezav. -/
@[expose] def gr (n : ℕ) (l : List (Fin n × Fin n)) : SimpleGraph (Fin n) where
  Adj a b := a ≠ b ∧ ((a, b) ∈ l ∨ (b, a) ∈ l)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance (n : ℕ) (l : List (Fin n × Fin n)) : DecidableRel (gr n l).Adj :=
  fun a b => inferInstanceAs (Decidable (a ≠ b ∧ ((a, b) ∈ l ∨ (b, a) ∈ l)))

/-- Tloris: AB, AC, BC, BD, CD, CE, DE. -/
abbrev T : SimpleGraph (Fin 5) := gr 5 [(0, 1), (0, 2), (1, 2), (1, 3), (2, 3), (2, 4), (3, 4)]

/-! ## Graf in stopnja -/

/-- Razlaga 1: povezava je par različnih vozlišč, stopnja je število povezav s krajiščem v, Δ je največja stopnja.
trditev: UNI-ULFMF-DISKRETNA1/grafi#graf
besedilo: »**Definicija.** (Enostavni) **graf** $G = (V, E)$ je končna neprazna množica **vozlišč** $V$ in množica **povezav** $E$, kjer je vsaka povezava neurejen par $\{u, v\}$ dveh različnih vozlišč. Pišemo $uv$; $u$ in $v$ sta **sosednji**. **Stopnja** $\deg(v)$ je število povezav, ki imajo krajišče v $v$. Največjo stopnjo v grafu označimo z $\Delta$.« -/
theorem graf : (∀ e ∈ G.edgeSet, ∃ u v, u ≠ v ∧ e = s(u, v) ∧ G.Adj u v) ∧
    (∀ v, G.degree v = (G.edgeFinset.filter (v ∈ ·)).card) ∧
    (∀ v, G.degree v ≤ G.maxDegree) ∧ (Nonempty V → ∃ v, G.degree v = G.maxDegree) := by
  refine ⟨fun e he => ?_, fun v => ?_, G.degree_le_maxDegree, fun _ => ?_⟩
  · induction e with | h u v => exact ⟨u, v, G.ne_of_adj he, rfl, he⟩
  · rw [← G.card_incidenceFinset_eq_degree, G.incidenceFinset_eq_filter]
  · obtain ⟨v, hv⟩ := G.exists_maximal_degree_vertex
    exact ⟨v, hv.symm⟩

example := (graf T).1 s(0, 1) (by decide)

/-- Razlaga 1: število povezav Kₙ, cikel (vsako vozlišče je povezano z naslednjim po krogu), poln dvodelni graf.
trditev: UNI-ULFMF-DISKRETNA1/grafi#posebni-grafi
besedilo: »Pogosti so **poln graf** $K_n$ ($n$ vozlišč, vsako z vsakim, $\binom{n}{2}$ povezav), **cikel** $C_n$ ($n \ge 3$ vozlišč v krogu) in **poln dvodelni graf** $K_{p,q}$ (vsako od $p$ vozlišč na eni strani je povezano z vsakim od $q$ vozlišč na drugi).« -/
theorem posebni_grafi (n p q : ℕ) : (⊤ : SimpleGraph (Fin n)).edgeFinset.card = n.choose 2 ∧
    (∀ u v : Fin n, (⊤ : SimpleGraph (Fin n)).Adj u v ↔ u ≠ v) ∧
    (3 ≤ n → ∀ u v : Fin n, (cycleGraph n).Adj u v ↔ (u - v).val = 1 ∨ (v - u).val = 1) ∧
    (∀ (a : Fin p) (b : Fin q), (completeBipartiteGraph (Fin p) (Fin q)).Adj (.inl a) (.inr b)) ∧
    (∀ a b : Fin p, ¬ (completeBipartiteGraph (Fin p) (Fin q)).Adj (.inl a) (.inl b)) ∧
    ∀ a b : Fin q, ¬ (completeBipartiteGraph (Fin p) (Fin q)).Adj (.inr a) (.inr b) := by
  refine ⟨by simpa using card_edgeFinset_top_eq_card_choose_two (V := Fin n), fun u v => Iff.rfl,
    fun _ u v => cycleGraph_adj', ?_, ?_, ?_⟩ <;> simp

example := (posebni_grafi 3 1 1).2.2.1 (le_refl 3)

/-- Lema o rokovanju.
trditev: UNI-ULFMF-DISKRETNA1/grafi#rokovanje
besedilo: »$$\sum_{v \in V} \deg(v) = 2m.$$« -/
theorem rokovanje : ∑ v, G.degree v = 2 * G.edgeFinset.card := G.sum_degrees_eq_twice_card_edges

/-- Posledica leme o rokovanju.
trditev: UNI-ULFMF-DISKRETNA1/grafi#lihih-sodo
besedilo: »Posledica: število vozlišč lihe stopnje je vedno sodo, saj je vsota stopenj soda.« -/
theorem lihih_sodo : Even (univ.filter fun v => Odd (G.degree v)).card ∧ Even (∑ v, G.degree v) :=
  ⟨G.even_card_odd_degree_vertices, by rw [rokovanje]; exact even_two_mul _⟩

/-- Pomožno: sklenjen sprehod dolžine vsaj 3, ki razen začetka ne ponovi vozlišč, je cikel.
pomozno -/
theorem cikel_iff {V : Type*} {G : SimpleGraph V} (v : V) (c : G.Walk v v) :
    c.IsCycle ↔ 3 ≤ c.length ∧ c.support.tail.Nodup := by
  refine ⟨fun h => ⟨h.three_le_length, h.support_nodup⟩, fun ⟨h, hn⟩ => ?_⟩
  cases c with
  | nil => simp at h
  | cons e p =>
    have hp : p.IsPath := p.isPath_def.2 (by simpa using hn)
    refine (Walk.cons_isCycle_iff p e).2 ⟨hp, fun he => ?_⟩
    cases p with
    | nil => simp at h
    | cons e' q =>
      obtain ⟨hq, hw⟩ := (Walk.cons_isPath_iff e' q).1 hp
      rw [Walk.edges_cons, List.mem_cons] at he
      rcases he with he | he
      · have hx := (Sym2.eq_iff.1 he).resolve_left fun x => e.ne x.1
        obtain ⟨rfl, -⟩ := hx
        have := Walk.length_eq_zero_iff.2 (Walk.isPath_iff_nil.1 hq)
        simp [this] at h
      · exact hw (q.snd_mem_support_of_mem_edges he)

/-- Razlaga 2: pot ne ponovi vozlišč, cikel je natanko sklenjen sprehod dolžine vsaj 3, ki razen začetka ne
ponovi vozlišč; povezanost pomeni pot
med poljubnima vozliščema.
trditev: UNI-ULFMF-DISKRETNA1/grafi#poti
besedilo: »**2. Sprehodi, poti, cikli.** **Sprehod** je zaporedje vozlišč $v_0, v_1, \ldots, v_k$, kjer je vsak zaporedni par povezan. Je **sklenjen**, če je $v_k = v_0$. **Pot** je sprehod brez ponovljenih vozlišč, **cikel** pa sklenjen sprehod dolžine vsaj $3$, ki razen $v_0 = v_k$ nima ponovljenih vozlišč. Graf je **povezan**, če med poljubnima vozliščema obstaja pot.« -/
theorem poti [Nonempty V] : (∀ (u v : V) (p : G.Walk u v), p.IsPath ↔ p.support.Nodup) ∧
    (∀ (u v : V) (p : G.Walk u v), List.IsChain G.Adj p.support) ∧
    (∀ (v : V) (c : G.Walk v v), c.IsCycle ↔ 3 ≤ c.length ∧ c.support.tail.Nodup) ∧
    (G.Connected ↔ ∀ u v, ∃ p : G.Walk u v, p.IsPath) := by
  refine ⟨fun u v p => p.isPath_def, fun u v p => p.isChain_adj_support, cikel_iff, ?_⟩
  refine ⟨fun h u v => (h u v).exists_isPath, fun h => ⟨fun u v => ?_⟩⟩
  obtain ⟨p, _⟩ := h u v
  exact ⟨p⟩

/-- Cikel C₃, za zglede. -/
abbrev C3 : SimpleGraph (Fin 3) := gr 3 [(0, 1), (1, 2), (2, 0)]

/-- Obhod 0, 1, 2, 0 v C₃. -/
abbrev c3w : C3.Walk 0 0 := .cons (by decide : C3.Adj 0 1) (.cons (by decide : C3.Adj 1 2) (.cons (by decide : C3.Adj 2 0) .nil))

/-- Ta obhod je cikel.
pomozno -/
theorem c3w_cikel : c3w.IsCycle := (Walk.cons_isCycle_iff _ _).mpr ⟨(Walk.isPath_def _).mpr (by decide), by decide⟩

example := ((poti C3).2.2.1 0 c3w).1 c3w_cikel

/-- Tloris: stopnje, vsota in število povezav.
trditev: UNI-ULFMF-DISKRETNA1/grafi#tloris-stopnje
besedilo: »Stopnje so $\deg(A) = 2$, $\deg(B) = 3$, $\deg(C) = 4$, $\deg(D) = 3$, $\deg(E) = 2$; vsota je $14$, povezav je $7$.« -/
theorem tloris_stopnje : T.degree 0 = 2 ∧ T.degree 1 = 3 ∧ T.degree 2 = 4 ∧ T.degree 3 = 3 ∧ T.degree 4 = 2 ∧
    ∑ v, T.degree v = 14 ∧ T.edgeFinset.card = 7 := by decide +kernel

/-! ## Eulerjev izrek -/

/-- Stopnja je število povezav pri v: če so vse pri v že na sledi p, je enaka številu nastopov.
pomozno -/
theorem stopnja_sled {u v : V} (p : G.Walk u v) (hp : p.IsTrail) (x : V) :
    ((hp.edgesFinset).filter (x ∈ ·)).card = p.edges.countP (x ∈ ·) := by
  rw [← Multiset.coe_countP, Multiset.countP_eq_card_filter]
  simp [Finset.card_def]

/-- Dokaz (a): sled od v do u ≠ v porabi pri u liho mnogo povezav, zato se pri sodi stopnji da nadaljevati.
trditev: UNI-ULFMF-DISKRETNA1/grafi#zadostnost-korak
besedilo: »Ko pridemo v vozlišče $u \ne v$, smo pri njem porabili liho mnogo povezav, stopnja pa je soda, zato lahko nadaljujemo.« -/
theorem zadostnost_korak {v u : V} (p : G.Walk v u) (hp : p.IsTrail) (huv : u ≠ v) :
    Odd (p.edges.countP (u ∈ ·)) ∧ (Even (G.degree u) → ∃ w, G.Adj u w ∧ s(u, w) ∉ p.edges) := by
  have h1 : ¬ Even (p.edges.countP (u ∈ ·)) := fun h =>
    ((hp.even_countP_edges_iff u).mp h huv.symm).2 rfl
  refine ⟨Nat.not_even_iff_odd.mp h1, fun hd => ?_⟩
  by_contra hc
  push Not at hc
  apply h1
  rw [← stopnja_sled G p hp]
  convert hd using 1
  rw [← G.card_incidenceFinset_eq_degree, G.incidenceFinset_eq_filter]
  congr 1
  ext e
  simp only [mem_filter, mem_edgeFinset]
  constructor
  · exact fun h => ⟨p.edges_subset_edgeSet h.1, h.2⟩
  · rintro ⟨h, hu⟩
    refine ⟨?_, hu⟩
    obtain ⟨w, rfl⟩ := Sym2.mem_iff_exists.mp hu
    exact hc w h

example := (zadostnost_korak C3 (.cons (by decide : C3.Adj 0 1) .nil) ⟨by decide⟩ (by decide)).2 (by decide)

/-- V končnem grafu s sodimi stopnjami gre skozi krajišče povezave neprazna sklenjena sled.
pomozno -/
theorem sklenjena_sled (hd : ∀ v, Even (G.degree v)) {x y : V} (h : G.Adj x y) :
    ∃ c : G.Walk x x, c.IsTrail ∧ 0 < c.length := by
  have key : ∀ k : ℕ, (∃ c : G.Walk x x, c.IsTrail ∧ 0 < c.length) ∨
      ∃ v, v ≠ x ∧ ∃ p : G.Walk x v, p.IsTrail ∧ k < p.length := by
    intro k
    induction k with
    | zero => exact .inr ⟨y, h.ne', .cons h .nil, by simp, by simp⟩
    | succ k ih =>
      obtain hc | ⟨v, hv, p, hp, hk⟩ := ih
      · exact .inl hc
      obtain ⟨w, hw, he⟩ := (zadostnost_korak G p hp hv).2 (hd v)
      by_cases hx : w = x
      · subst hx
        exact .inl ⟨p.concat hw, hp.concat hw he, by simp⟩
      · exact .inr ⟨w, hx, p.concat hw, hp.concat hw he, by simp; omega⟩
  obtain hc | ⟨v, _, p, hp, hk⟩ := key G.edgeFinset.card
  · exact hc
  · exact absurd hp.length_le_card_edgeFinset (not_le.mpr hk)

/-- Če odstranimo povezave sledi, se stopnja zmanjša za število njenih povezav pri x.
pomozno -/
theorem stopnja_brez {u v : V} (p : G.Walk u v) (hp : p.IsTrail) (x : V) :
    (G.deleteEdges (hp.edgesFinset : Set (Sym2 V))).degree x + p.edges.countP (x ∈ ·) = G.degree x := by
  rw [← stopnja_sled G p hp, ← card_incidenceFinset_eq_degree, ← card_incidenceFinset_eq_degree,
    incidenceFinset_eq_filter, incidenceFinset_eq_filter, ← card_union_of_disjoint]
  · congr 1
    ext e
    simp only [mem_union, mem_filter, mem_edgeFinset, edgeSet_deleteEdges, Set.mem_sdiff, mem_coe]
    constructor
    · rintro (h | h)
      · exact ⟨h.1.1, h.2⟩
      · exact ⟨p.edges_subset_edgeSet h.1, h.2⟩
    · intro h
      by_cases he : e ∈ hp.edgesFinset
      · exact .inr ⟨he, h.2⟩
      · exact .inl ⟨⟨h.1, he⟩, h.2⟩
  · rw [Finset.disjoint_left]
    intro e h1 h2
    simp only [mem_filter, mem_edgeFinset, edgeSet_deleteEdges, Set.mem_sdiff, mem_coe] at h1 h2
    exact h1.1.2 h2.1

/-- Zadostnost za obhod in sprehod hkrati: povezan graf, v katerem so sode natanko tiste stopnje, ki jih zahteva sprehod
od u do v, ima Eulerjev sprehod od u do v.
pomozno -/
theorem euler_zadostnost (hG : G.Connected) (u v : V) (hd : ∀ w, Even (G.degree w) ↔ (u ≠ v → w ≠ u ∧ w ≠ v)) :
    ∃ p : G.Walk u v, p.IsEulerian := by
  have key : ∀ k : ℕ, (∃ p : G.Walk u v, p.IsEulerian) ∨ ∃ p : G.Walk u v, p.IsTrail ∧ k ≤ p.length := by
    intro k
    induction k with
    | zero =>
      obtain ⟨p, hp⟩ := (hG u v).exists_isPath
      exact .inr ⟨p, hp.isTrail, by simp⟩
    | succ k ih =>
      obtain hc | ⟨p, hp, hk⟩ := ih
      · exact .inl hc
      by_cases hall : ∀ e, e ∈ G.edgeSet → e ∈ p.edges
      · exact .inl ⟨p, hp.isEulerian_of_forall_mem hall⟩
      push Not at hall
      obtain ⟨e, he, hep⟩ := hall
      obtain ⟨x, y, hxy, hx, hxp⟩ : ∃ x y, G.Adj x y ∧ x ∈ p.support ∧ s(x, y) ∉ p.edges := by
        induction e with | h a b =>
        by_cases ha : a ∈ p.support
        · exact ⟨a, b, he, ha, hep⟩
        · obtain ⟨q⟩ := hG u a
          obtain ⟨d, _, h1, h2⟩ := q.exists_boundary_dart {z | z ∈ p.support} p.start_mem_support ha
          exact ⟨d.fst, d.snd, d.adj, h1, fun h => h2 (p.snd_mem_support_of_mem_edges h)⟩
      have hH : ∀ w, Even ((G.deleteEdges (hp.edgesFinset : Set (Sym2 V))).degree w) := by
        intro w
        have h1 := stopnja_brez G p hp w
        have h2 : Even (G.degree w) ↔ Even (p.edges.countP (w ∈ ·)) := (hd w).trans (hp.even_countP_edges_iff w).symm
        rw [← h1, Nat.even_add] at h2
        tauto
      have hxyH : (G.deleteEdges (hp.edgesFinset : Set (Sym2 V))).Adj x y := by
        rw [deleteEdges_adj]
        exact ⟨hxy, hxp⟩
      obtain ⟨c, hc, hc0⟩ := sklenjena_sled _ hH hxyH
      have hle : G.deleteEdges (hp.edgesFinset : Set (Sym2 V)) ≤ G := deleteEdges_le _
      have hce : ∀ e ∈ c.edges, e ∉ p.edges := by
        intro e he h
        have h1 := c.edges_subset_edgeSet he
        rw [edgeSet_deleteEdges] at h1
        exact h1.2 h
      refine .inr ⟨(p.takeUntil x hx).append ((c.mapLe hle).append (p.dropUntil x hx)), ?_, ?_⟩
      · have h0 : (p.takeUntil x hx).edges ++ (p.dropUntil x hx).edges = p.edges := by
          rw [← Walk.edges_append, Walk.take_spec]
        have hn := hp.edges_nodup
        rw [Walk.isTrail_def, Walk.edges_append, Walk.edges_append, Walk.edges_mapLe_eq_edges]
        have hperm : ((p.takeUntil x hx).edges ++ (c.edges ++ (p.dropUntil x hx).edges)).Perm (c.edges ++ p.edges) := by
          rw [← h0, ← List.append_assoc, ← List.append_assoc]
          exact List.perm_append_comm.append_right _
        rw [hperm.nodup_iff, List.nodup_append']
        exact ⟨hc.edges_nodup, hn, fun e h1 h2 => hce e h1 h2⟩
      · have h0 := congrArg Walk.length (p.take_spec hx)
        rw [Walk.length_append] at h0
        simp only [Walk.length_append, Walk.length_map, Walk.mapLe]
        omega
  obtain hc | ⟨p, hp, hk⟩ := key (G.edgeFinset.card + 1)
  · exact hc
  · exact absurd hp.length_le_card_edgeFinset (by omega)

/-- Eulerjev izrek (a): obhod (iz poljubnega začetka) obstaja natanko tedaj, ko so vse stopnje sode.
trditev: UNI-ULFMF-DISKRETNA1/grafi#euler-a
besedilo: »(a) $G$ ima Eulerjev obhod natanko tedaj, ko so vse stopnje sode;« -/
theorem euler_a (hG : G.Connected) : ((∃ v, ∃ p : G.Walk v v, p.IsEulerian) ↔ ∀ v, Even (G.degree v)) ∧
    ((∀ v, Even (G.degree v)) → ∀ v, ∃ p : G.Walk v v, p.IsEulerian) := by
  have h : (∀ v, Even (G.degree v)) → ∀ v, ∃ p : G.Walk v v, p.IsEulerian := fun hd v =>
    euler_zadostnost G hG v v fun w => by simp [hd w]
  refine ⟨⟨fun ⟨v, p, hp⟩ w => hp.even_degree_iff.mpr fun h => absurd rfl h, fun hd => ?_⟩, h⟩
  obtain ⟨v⟩ := hG.nonempty
  exact ⟨v, h hd v⟩

/-- C₃ je povezan.
pomozno -/
theorem c3_pov : C3.Connected := by
  rw [connected_iff_exists_forall_reachable]
  refine ⟨0, fun w => ?_⟩
  fin_cases w
  · exact .rfl
  · exact Adj.reachable (by decide)
  · exact Adj.reachable (by decide)

example := (euler_a C3 c3_pov).2 (by decide)

/-- Eulerjev izrek (b): nesklenjen Eulerjev sprehod od u do v obstaja natanko tedaj, ko sta lihi natanko stopnji u in v.
trditev: UNI-ULFMF-DISKRETNA1/grafi#euler-b
besedilo: »(b) $G$ ima Eulerjev sprehod, ki ni sklenjen, natanko tedaj, ko ima natanko dve vozlišči lihe stopnje; sprehod se začne v enem in konča v drugem.« -/
theorem euler_b (hG : G.Connected) : ((∃ u v, u ≠ v ∧ ∃ p : G.Walk u v, p.IsEulerian) ↔
      (univ.filter fun v => Odd (G.degree v)).card = 2) ∧
    ∀ u v, u ≠ v → ((∃ p : G.Walk u v, p.IsEulerian) ↔ (univ.filter fun v => Odd (G.degree v)) = {u, v}) := by
  have h : ∀ u v, u ≠ v →
      ((∃ p : G.Walk u v, p.IsEulerian) ↔ (univ.filter fun v => Odd (G.degree v)) = {u, v}) := by
    intro u v huv
    constructor
    · rintro ⟨p, hp⟩
      ext w
      have := hp.even_degree_iff (w := w)
      simp only [mem_filter, Finset.mem_univ, true_and, mem_insert, mem_singleton, ← Nat.not_even_iff_odd, this]
      tauto
    · intro hS
      refine euler_zadostnost G hG u v fun w => ?_
      have : w ∈ (univ.filter fun v => Odd (G.degree v)) ↔ w ∈ ({u, v} : Finset V) := by rw [hS]
      simp only [mem_filter, Finset.mem_univ, true_and, mem_insert, mem_singleton, ← Nat.not_even_iff_odd] at this
      tauto
  refine ⟨⟨fun ⟨u, v, huv, hp⟩ => ?_, fun hc => ?_⟩, h⟩
  · rw [(h u v huv).mp hp, card_pair huv]
  · obtain ⟨u, v, huv, hS⟩ := card_eq_two.mp hc
    exact ⟨u, v, huv, (h u v huv).mpr hS⟩

example := (euler_b C3 c3_pov).2 0 1 (by decide)

/-- Vprašanje »premisli«: tloris nima obhoda, ima pa sprehod od B do D; natanko eno liho vozlišče je nemogoče.
trditev: UNI-ULFMF-DISKRETNA1/grafi#tloris-odgovor
besedilo: »Obhoda ni, ker imata $B$ in $D$ liho stopnjo $3$. Obstaja pa Eulerjev sprehod od $B$ do $D$. Natanko eno liho vozlišče je nemogoče: po lemi o rokovanju je lihih vozlišč vedno sodo mnogo.« -/
theorem tloris_odgovor : (¬ ∃ v, ∃ p : T.Walk v v, p.IsEulerian) ∧ T.degree 1 = 3 ∧ T.degree 3 = 3 ∧
    (∃ p : T.Walk 1 3, p.IsEulerian) ∧ (univ.filter fun v => Odd (G.degree v)).card ≠ 1 := by
  refine ⟨fun ⟨v, p, hp⟩ => ?_, by decide, by decide, ?_, fun h => ?_⟩
  · exact absurd (hp.even_degree_iff (w := 1) |>.mpr fun h => absurd rfl h) (by decide)
  · exact ⟨.cons (by decide : T.Adj 1 0) (.cons (by decide : T.Adj 0 2) (.cons (by decide : T.Adj 2 1)
      (.cons (by decide : T.Adj 1 3) (.cons (by decide : T.Adj 3 2) (.cons (by decide : T.Adj 2 4)
        (.cons (by decide : T.Adj 4 3) .nil)))))), by unfold Walk.IsEulerian; decide +kernel⟩
  · have := (lihih_sodo G).1
    rw [h] at this
    exact absurd this (by decide)

/-! ## Hamiltonovi grafi -/

/-- Tloris je Hamiltonov.
trditev: UNI-ULFMF-DISKRETNA1/grafi#tloris-hamilton
besedilo: »Tloris je Hamiltonov: $A, B, D, E, C, A$.« -/
theorem tloris_hamilton : ∃ p : T.Walk 0 0, p.support = [0, 1, 3, 4, 2, 0] ∧ p.IsHamiltonianCycle := by
  refine ⟨.cons (by decide : T.Adj 0 1) (.cons (by decide : T.Adj 1 3) (.cons (by decide : T.Adj 3 4)
      (.cons (by decide : T.Adj 4 2) (.cons (by decide : T.Adj 2 0) .nil)))), rfl, ?_⟩
  rw [Walk.isHamiltonianCycle_iff_isCycle_and_length_eq]
  exact ⟨(Walk.cons_isCycle_iff _ _).mpr ⟨(Walk.isPath_def _).mpr (by decide), by decide⟩, by decide⟩

/-- Hamiltonov cikel kot periodično zaporedje vozlišč.
pomozno -/
theorem krozno (hH : G.IsHamiltonian) (hn : 3 ≤ Fintype.card V) :
    ∃ g : ℕ → V, (∀ i, G.Adj (g i) (g (i + 1))) ∧ ∀ i j, g i = g j ↔ i % Fintype.card V = j % Fintype.card V := by
  obtain ⟨f⟩ := (isHamiltonian_iff_cycleGraph_isContained hn).mp hH
  have : NeZero (Fintype.card V) := ⟨by omega⟩
  refine ⟨fun i => f (Fin.ofNat _ i), fun i => f.toHom.map_adj ?_, fun i j => ?_⟩
  · rw [cycleGraph_adj']
    right
    have h1 := Nat.div_add_mod i (Fintype.card V)
    have : Fin.ofNat (Fintype.card V) (i + 1) = Fin.ofNat _ i + Fin.ofNat _ 1 := by
      ext; simp [Fin.val_add, Nat.add_mod]
    rw [this, add_sub_cancel_left]
    simp [Fin.ofNat, Nat.mod_eq_of_lt (show 1 < Fintype.card V by omega)]
  · change f.toHom _ = f.toHom _ ↔ _
    rw [f.injective.eq_iff, Fin.ext_iff]
    simp [Fin.ofNat]

/-- Nujni pogoj: po odstranitvi neprazne množice S ima preostanek največ |S| komponent.
trditev: UNI-ULFMF-DISKRETNA1/grafi#hamilton-nujni
besedilo: »**Izrek (nujni pogoj).** Če je $G$ Hamiltonov in iz njega odstranimo $k \ge 1$ vozlišč, ima preostanek največ $k$ komponent.« -/
theorem hamilton_nujni (hH : G.IsHamiltonian) (hn : 3 ≤ Fintype.card V) (S : Finset V) (hS : 1 ≤ S.card) :
    Nat.card (G.induce {v | v ∉ S}).ConnectedComponent ≤ S.card := by
  classical
  obtain ⟨g, hadj, hinj⟩ := krozno G hH hn
  set n := Fintype.card V with hnn
  have hsur : ∀ v, ∃ i, i < n ∧ g i = v := by
    have hb : Function.Bijective fun i : Fin n => g i := by
      rw [Fintype.bijective_iff_injective_and_card]
      refine ⟨fun i j h => Fin.ext ?_, by simp [hnn]⟩
      have := (hinj i j).mp h
      rwa [Nat.mod_eq_of_lt i.2, Nat.mod_eq_of_lt j.2] at this
    intro v
    obtain ⟨i, hi⟩ := hb.2 v
    exact ⟨i, i.2, hi⟩
  obtain ⟨s0, hs0⟩ := card_pos.mp hS
  choose idx hidx hg using hsur
  -- predhodnik vozlišča na ciklu
  have hpred : ∀ a, g (idx (g (a + 1)) + (n - 1)) = g a := by
    intro a
    have h1 := (hinj _ _).mp (hg (g (a + 1)))
    rw [hinj]
    have h2 : (idx (g (a + 1)) + (n - 1) + 1) % n = (a + 1) % n := by
      rw [show idx (g (a + 1)) + (n - 1) + 1 = idx (g (a + 1)) + n by omega, Nat.add_mod_right, h1]
    exact Nat.ModEq.add_right_cancel' 1 h2
  let W : Set V := {v | v ∉ S}
  let φ : S → Option (G.induce W).ConnectedComponent := fun s =>
    if h : g (idx s + (n - 1)) ∈ W then some ((G.induce W).connectedComponentMk ⟨_, h⟩) else none
  have hφ : ∀ c : (G.induce W).ConnectedComponent, ∃ s, φ s = some c := by
    intro c
    induction c using ConnectedComponent.ind with | h v =>
    obtain ⟨v, hv⟩ := v
    have hex : ∃ t, g (idx v + t) ∈ S := by
      refine ⟨idx s0 + (n - 1) * idx v + 0, ?_⟩
      have : g (idx v + (idx s0 + (n - 1) * idx v + 0)) = g (idx s0) := by
        rw [hinj]
        have : idx v + (idx s0 + (n - 1) * idx v + 0) = idx s0 + n * idx v := by
          obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
          rw [hm, Nat.add_sub_cancel]; ring
        rw [this, Nat.add_mul_mod_self_left]
      rw [this, hg]; exact hs0
    have hreach : ∀ t, (∀ j ≤ t, g (idx v + j) ∉ S) → ∃ h : g (idx v + t) ∈ W,
        (G.induce W).connectedComponentMk ⟨_, h⟩ = (G.induce W).connectedComponentMk ⟨v, hv⟩ := by
      intro t
      induction t with
      | zero => intro _; exact ⟨by rw [add_zero, hg]; exact hv, by congr 2; rw [add_zero, hg]⟩
      | succ t ih =>
        intro h
        obtain ⟨h1, h2⟩ := ih fun j hj => h j (by omega)
        refine ⟨h _ le_rfl, h2 ▸ (ConnectedComponent.connectedComponentMk_eq_of_adj ?_).symm⟩
        exact hadj (idx v + t)
    have hf := Nat.find_spec hex
    have hpos : Nat.find hex ≠ 0 := by
      intro h0
      rw [h0, add_zero, hg] at hf
      exact hv hf
    obtain ⟨t, ht⟩ := Nat.exists_eq_succ_of_ne_zero hpos
    obtain ⟨h1, h2⟩ := hreach t fun j hj => Nat.find_min hex (by omega)
    rw [ht] at hf
    refine ⟨⟨_, hf⟩, ?_⟩
    have h3 := hpred (idx v + t)
    have h4 : g (idx (g (idx v + t.succ)) + (n - 1)) ∈ W := by
      change g (idx (g (idx v + t + 1)) + (n - 1)) ∈ W
      rw [h3]; exact h1
    simp only [φ]
    rw [dite_eq_left h4, ← h2]
    congr 3
  choose ψ hψ using hφ
  have hi : Function.Injective ψ := fun a b h => by
    have := hψ a
    rw [h, hψ b] at this
    exact (Option.some.inj this).symm
  simpa using Nat.card_le_card_of_injective ψ hi

/-- C₃ je Hamiltonov.
pomozno -/
theorem c3_ham : C3.IsHamiltonian :=
  fun _ => ⟨0, c3w, Walk.isHamiltonianCycle_iff_isCycle_and_length_eq.mpr ⟨c3w_cikel, by decide⟩⟩

example := hamilton_nujni C3 c3_ham (by decide) {0} (by decide)

/-- Posledica: v Hamiltonovem grafu množica S z neodvisnim komplementom ni manjša od komplementa.
pomozno -/
theorem neodvisna (hH : G.IsHamiltonian) (hn : 3 ≤ Fintype.card V) (S : Finset V) (hS : 1 ≤ S.card)
    (hind : ∀ a ∉ S, ∀ b ∉ S, ¬ G.Adj a b) : Sᶜ.card ≤ S.card := by
  refine le_trans ?_ (hamilton_nujni G hH hn S hS)
  have hbot : G.induce {v | v ∉ S} = ⊥ := by
    ext a b
    simp only [comap_adj, bot_adj, iff_false]
    exact hind a a.2 b b.2
  have hi : Function.Injective (G.induce {v | v ∉ S}).connectedComponentMk := by
    intro a b h
    have h1 := ConnectedComponent.exact h
    rw [hbot] at h1
    exact reachable_bot.mp h1
  have := Nat.card_le_card_of_injective _ hi
  refine le_trans (le_of_eq ?_) this
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  congr 1
  ext; simp

/-- Posledica: K_{p,q} s p < q (in p ≥ 1) ni Hamiltonov.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kpq
besedilo: »Posledica: $K_{p,q}$ s $p < q$ ni Hamiltonov.« -/
theorem kpq (p q : ℕ) (hp : 1 ≤ p) (hpq : p < q) (h3 : 3 ≤ p + q) :
    ¬ (completeBipartiteGraph (Fin p) (Fin q)).IsHamiltonian := by
  classical
  intro hH
  have h := neodvisna _ hH (by simpa using h3) (univ.map ⟨Sum.inl, Sum.inl_injective⟩) (by simpa using hp) (by
    rintro (a | a) ha (b | b) hb <;> simp_all)
  rw [card_compl] at h
  simp at h
  omega

example := kpq 1 2 le_rfl (by norm_num) le_rfl

/-! ## Drevesa -/

/-- Izrek o drevesih, (i) ⇔ (ii).
trditev: UNI-ULFMF-DISKRETNA1/grafi#drevo-ii
besedilo: »(ii) med poljubnima vozliščema obstaja natanko ena pot;« -/
theorem drevo_ii [Nonempty V] : G.IsTree ↔ ∀ u v, ∃! p : G.Walk u v, p.IsPath := by
  rw [isTree_iff_existsUnique_path]
  exact ⟨fun h => h.2, fun h => ⟨inferInstance, h⟩⟩

example := drevo_ii C3

/-- Izrek o drevesih, (i) ⇔ (iii).
trditev: UNI-ULFMF-DISKRETNA1/grafi#drevo-iii
besedilo: »(iii) $G$ je povezan in ima $n - 1$ povezav;« -/
theorem drevo_iii [Nonempty V] : G.IsTree ↔ G.Connected ∧ G.edgeFinset.card = Fintype.card V - 1 := by
  rw [isTree_iff_connected_and_card, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, ← edgeFinset_card]
  have : 0 < Fintype.card V := Fintype.card_pos
  exact and_congr_right fun _ => by omega

example := drevo_iii C3

/-- Izrek o drevesih, (i) ⇔ (iv).
trditev: UNI-ULFMF-DISKRETNA1/grafi#drevo-iv
besedilo: »(iv) $G$ nima ciklov in ima $n - 1$ povezav.« -/
theorem drevo_iv [Nonempty V] : G.IsTree ↔ G.IsAcyclic ∧ G.edgeFinset.card = Fintype.card V - 1 := by
  rw [isTree_iff_isAcyclic_and_ncard_edgeSet_add_one_eq_card, Nat.card_eq_fintype_card, ← coe_edgeFinset,
    Set.ncard_coe_finset]
  have : 0 < Fintype.card V := Fintype.card_pos
  exact and_congr_right fun _ => by omega

example := drevo_iv C3

/-- Lema o listih.
trditev: UNI-ULFMF-DISKRETNA1/grafi#lista
besedilo: »**Lema.** Vsako drevo z $n \ge 2$ vozlišči ima vsaj dva lista.« -/
theorem lista (hG : G.IsTree) (hn : 2 ≤ Fintype.card V) : ∃ u v, u ≠ v ∧ G.degree u = 1 ∧ G.degree v = 1 := by
  have : Nontrivial V := Fintype.one_lt_card_iff_nontrivial.mp hn
  obtain ⟨u, v, h, h1, h2⟩ := hG.exists_ne_and_degree_eq_one
  exact ⟨u, v, h, by convert h1, by convert h2⟩

/-- Povezava na dveh vozliščih je drevo (zgled).
pomozno -/
theorem k2 : (gr 2 [(0, 1)]).IsTree := by
  rw [drevo_iii]
  refine ⟨?_, by decide⟩
  rw [connected_iff_exists_forall_reachable]
  refine ⟨0, fun w => ?_⟩
  fin_cases w
  · exact .rfl
  · exact Adj.reachable (by decide)

example := lista _ k2 (by decide)

/-- Dokaz leme: v drevesu brez cikla sosed začetka najdaljše poti ne more biti nov, zato ima krajišče stopnjo 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#lista-dokaz
besedilo: »ker je drevo povezano in ima vsaj eno povezavo, je $k \ge 1$. Če bi imel $v_0$ še soseda $w \ne v_1$, bi bil $w$ bodisi zunaj $P$ (in bi bila pot $w v_0 \ldots v_k$ daljša) bodisi na $P$ (in bi nastal cikel). Oboje je nemogoče, zato je $\deg(v_0) = 1$; enako za $v_k$.« -/
theorem lista_dokaz (hG : G.IsTree) (hn : 2 ≤ Fintype.card V) {u v : V} (p : G.Walk u v) (hp : p.IsPath)
    (hmax : ∀ (a b : V) (q : G.Walk a b), q.IsPath → q.length ≤ p.length) :
    1 ≤ p.length ∧ G.degree u = 1 ∧ G.degree v = 1 := by
  have : Nontrivial V := Fintype.one_lt_card_iff_nontrivial.mp hn
  have h1 : 1 ≤ p.length := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne V
    obtain ⟨q, hq⟩ := (hG.connected a b).exists_isPath
    refine le_trans ?_ (hmax a b q hq)
    by_contra h
    have h0 : q.length = 0 := by omega
    exact hab (Walk.eq_of_length_eq_zero h0)
  have hk : ∀ {u v : V} (p : G.Walk u v), p.IsPath → 1 ≤ p.length →
      (∀ (a b : V) (q : G.Walk a b), q.IsPath → q.length ≤ p.length) → G.degree u = 1 := by
    intro u v p hp h1 hmax
    rw [degree_eq_one_iff_existsUnique_adj]
    have hnil : ¬ p.Nil := by rw [← Walk.length_eq_zero_iff]; omega
    refine ⟨p.snd, p.adj_snd hnil, fun w hw => ?_⟩
    by_cases hwp : w ∈ p.support
    · exact hG.isAcyclic.eq_snd_of_adj_start hp hw hwp
    · have := hmax w v (.cons hw.symm p) (hp.cons hwp)
      simp at this
  exact ⟨h1, hk p hp h1 hmax, hk p.reverse hp.reverse (by simpa using h1) (by simpa using hmax)⟩

/-- Dokaz o n − 1 povezavah: odstranitev lista ohrani drevo z n − 1 vozlišči in n − 2 povezavami.
trditev: UNI-ULFMF-DISKRETNA1/grafi#drevo-indukcija
besedilo: »Pri $n \ge 2$ odstranimo list in njegovo povezavo; ostane povezan graf brez ciklov, torej drevo z $n - 1$ vozlišči, ki ima po indukciji $n - 2$ povezav. Prvotno drevo jih ima $n - 1$.« -/
theorem drevo_indukcija (hG : G.IsTree) (hn : 2 ≤ Fintype.card V) (v : V) (hv : G.degree v = 1) :
    (G.induce ({v}ᶜ : Set V)).IsTree ∧ Nat.card ({v}ᶜ : Set V) = Fintype.card V - 1 ∧
    (G.induce ({v}ᶜ : Set V)).edgeSet.ncard = Fintype.card V - 2 ∧ G.edgeFinset.card = Fintype.card V - 1 := by
  have h1 : (G.induce ({v}ᶜ : Set V)).IsTree :=
    ⟨hG.connected.induce_compl_singleton_of_degree_eq_one hv, hG.isAcyclic.induce _⟩
  have h2 : Nat.card ({v}ᶜ : Set V) = Fintype.card V - 1 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_compl_set]; simp
  refine ⟨h1, h2, ?_, ?_⟩
  · have := h1.ncard_edgeSet_add_one
    omega
  · have := hG.connected.nonempty
    exact ((drevo_iii G).mp hG).2

example := drevo_indukcija _ k2 (by decide) 0 (by decide)
example := lista_dokaz _ k2 (by decide) (.cons (by decide : (gr 2 [(0, 1)]).Adj 0 1) .nil) (by simp)
  fun _ _ q hq => Nat.le_of_lt_succ (by simpa using hq.length_lt)

/-! ## Barvanje -/

/-- Definicija barvanja in kromatičnega števila.
trditev: UNI-ULFMF-DISKRETNA1/grafi#barvanje
besedilo: »**Definicija.** **Barvanje** grafa s $k$ barvami je preslikava $c\colon V \to \{1, \ldots, k\}$, pri kateri za vsako povezavo $uv$ velja $c(u) \ne c(v)$. **Kromatično število** $\chi(G)$ je najmanjši tak $k$.« -/
theorem barvanje (k : ℕ) : (G.Colorable k ↔ ∃ c : V → Fin k, ∀ u v, G.Adj u v → c u ≠ c v) ∧
    ∃ m : ℕ, G.chromaticNumber = m ∧ G.Colorable m ∧ ∀ k, G.Colorable k → m ≤ k := by
  refine ⟨⟨fun ⟨c⟩ => ⟨c, fun _ _ h => c.valid h⟩, fun ⟨c, h⟩ => ⟨Coloring.mk c fun {u v} h' => h u v h'⟩⟩, ?_⟩
  have hc := G.colorable_of_fintype
  refine ⟨G.chromaticNumber.toNat, (ENat.natCast_toNat (chromaticNumber_ne_top_iff_exists.mpr ⟨_, hc⟩)).symm,
    colorable_chromaticNumber hc, fun k hk => ENat.toNat_le_of_le_natCast hk.chromaticNumber_le⟩

example := (barvanje C3 3).1.mpr ⟨id, by decide⟩

/-- Hitre vrednosti χ in dvodelnost.
trditev: UNI-ULFMF-DISKRETNA1/grafi#hitre-vrednosti
besedilo: »Hitre vrednosti: $\chi(K_n) = n$; $\chi(C_n) = 2$ pri sodem $n$ in $3$ pri lihem $n$. Graf je **dvodelen**, če ima $\chi(G) \le 2$.« -/
theorem hitre_vrednosti (n : ℕ) : (⊤ : SimpleGraph (Fin n)).chromaticNumber = n ∧
    (3 ≤ n → Even n → (cycleGraph n).chromaticNumber = 2) ∧ (3 ≤ n → Odd n → (cycleGraph n).chromaticNumber = 3) ∧
    (G.IsBipartite ↔ G.chromaticNumber ≤ 2) :=
  ⟨by simp, fun _ => chromaticNumber_cycleGraph_of_even n (by omega), fun _ => chromaticNumber_cycleGraph_of_odd n (by omega),
    chromaticNumber_le_two_iff_isBipartite.symm⟩

example := (hitre_vrednosti C3 4).2.1 (by norm_num) (by decide)
example := (hitre_vrednosti C3 5).2.2.1 (by norm_num) (by decide)

/-- Pot, ki vsebuje povezavo med svojima krajiščema, je ta povezava.
pomozno -/
theorem pot_ena {G : SimpleGraph V} {u v : V} (p : G.Walk u v) (hp : p.IsPath) (h : s(u, v) ∈ p.edges) : p.length = 1 := by
  cases p with
  | nil => simp at h
  | @cons _ x _ hx q =>
    rw [Walk.cons_isPath_iff] at hp
    rw [Walk.edges_cons, List.mem_cons] at h
    rcases h with h | h
    · have : v = x := by
        rcases Sym2.eq_iff.mp h with ⟨_, h⟩ | ⟨h, h'⟩
        · exact h
        · exact absurd h hx.ne
      subst this
      rw [Walk.length_cons, Walk.length_eq_zero_iff.mpr (Walk.isPath_iff_nil.mp hp.1)]
    · exact absurd (q.fst_mem_support_of_mem_edges h) hp.2

/-- Brez lihih ciklov ima vsak sprehod enako parnost kot pot, ki jo dobimo z izpuščanjem.
pomozno -/
theorem parnost {G : SimpleGraph V} (hc : ∀ (v : V) (c : G.Walk v v), c.IsCycle → Even c.length) {u v : V} (p : G.Walk u v) :
    Even p.length ↔ Even p.bypass.length := by
  induction p with
  | nil => simp [Walk.bypass]
  | @cons u w v h q ih =>
    simp only [Walk.bypass]
    split_ifs with hs
    · have h0 := congrArg Walk.length (q.bypass.take_spec hs)
      rw [Walk.length_append] at h0
      have hpt : (q.bypass.takeUntil u hs).IsPath := q.bypass_isPath.takeUntil hs
      have h1 : Odd (q.bypass.takeUntil u hs).length := by
        by_cases he : s(u, w) ∈ (q.bypass.takeUntil u hs).edges
        · rw [pot_ena _ hpt (by rwa [Sym2.eq_swap])]; exact odd_one
        · have := hc u (.cons h (q.bypass.takeUntil u hs)) ((Walk.cons_isCycle_iff _ _).mpr ⟨hpt, he⟩)
          rw [Walk.length_cons, Nat.even_add_one, Nat.not_even_iff_odd] at this
          exact this
      rw [Walk.length_cons, Nat.even_add_one, ih, ← h0, Nat.even_add, ← Nat.not_even_iff_odd] at *
      tauto
    · rw [Walk.length_cons, Walk.length_cons, Nat.even_add_one, Nat.even_add_one, ih]

/-- Izrek: graf je dvodelen natanko tedaj, ko nima cikla lihe dolžine.
trditev: UNI-ULFMF-DISKRETNA1/grafi#dvodelen
besedilo: »**Izrek.** Graf je dvodelen natanko tedaj, ko nima cikla lihe dolžine.« -/
theorem dvodelen : G.IsBipartite ↔ ¬ ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ Odd c.length := by
  rw [isBipartite_iff_forall_walk_even_length]
  constructor
  · rintro h ⟨v, c, _, ho⟩
    exact Nat.not_even_iff_odd.mpr ho (h v c)
  · intro h v p
    have hc : ∀ (v : V) (c : G.Walk v v), c.IsCycle → Even c.length := fun v c hc => by
      by_contra ho
      exact h ⟨v, c, hc, Nat.not_even_iff_odd.mp ho⟩
    have h1 := Walk.length_eq_zero_iff.mpr (Walk.isPath_iff_nil.mp p.bypass_isPath)
    rw [parnost hc p, h1]
    simp

/-- Dvodelen graf nima lihih ciklov, ker se barvi vzdolž cikla izmenjujeta.
trditev: UNI-ULFMF-DISKRETNA1/grafi#dvodelen-smer
besedilo: »Smer »dvodelen ⇒ brez lihih ciklov« je kratka: barvi se vzdolž cikla izmenjujeta, zato se po lihem številu korakov ne moreta ujeti z začetno.« -/
theorem dvodelen_smer (c : G.Coloring Bool) {u v : V} (p : G.Walk u v) :
    (Even p.length ↔ c u = c v) ∧ (u = v → Even p.length) := by
  have h : Even p.length ↔ c u = c v := by
    induction p with
    | nil => simp
    | @cons a b d h q ih =>
      have := c.valid h
      rw [Walk.length_cons, Nat.even_add_one, ih]
      revert this
      cases c a <;> cases c b <;> cases c d <;> simp
  exact ⟨h, fun e => h.mpr (by rw [e])⟩

example := (dvodelen_smer (gr 2 [(0, 1)]) (Coloring.mk (fun v => v = 0) (by decide)) (.nil : (gr 2 [(0, 1)]).Walk 0 0)).2 rfl

/-- Požrešno barvanje: χ(G) ≤ Δ + 1; vozlišča barvamo po vrsti, prosta barva vedno obstaja.
trditev: UNI-ULFMF-DISKRETNA1/grafi#pozresno
besedilo: »**Izrek (požrešno barvanje).** Za vsak graf velja $\chi(G) \le \Delta + 1$.« -/
theorem pozresno : G.chromaticNumber ≤ G.maxDegree + 1 := by
  have key : ∀ S : Finset V, ∃ c : V → Fin (G.maxDegree + 1), ∀ u ∈ S, ∀ v ∈ S, G.Adj u v → c u ≠ c v := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨fun _ => 0, by simp⟩
    | insert a S ha ih =>
      obtain ⟨c, hc⟩ := ih
      obtain ⟨b, hb⟩ : ∃ b, b ∉ (G.neighborFinset a).image c := by
        by_contra h
        push Not at h
        have h1 : (G.neighborFinset a).image c = univ := by ext; simp [h]
        have h2 := card_image_le (s := G.neighborFinset a) (f := c)
        rw [h1, card_univ, Fintype.card_fin, card_neighborFinset_eq_degree] at h2
        have := G.degree_le_maxDegree a
        omega
      have hb' : ∀ w, G.Adj a w → c w ≠ b := fun w hw h =>
        hb (mem_image.mpr ⟨w, (mem_neighborFinset _ _ _).mpr hw, h⟩)
      refine ⟨Function.update c a b, fun u hu v hv huv => ?_⟩
      by_cases h1 : u = a <;> by_cases h2 : v = a
      · subst h1; subst h2; exact absurd huv (G.irrefl)
      · subst h1; simpa [Function.update_of_ne h2] using (hb' v huv).symm
      · subst h2; simpa [Function.update_of_ne h1] using hb' u huv.symm
      · rw [Function.update_of_ne h1, Function.update_of_ne h2]
        exact hc u ((mem_insert.mp hu).resolve_left h1) v ((mem_insert.mp hv).resolve_left h2) huv
  obtain ⟨c, hc⟩ := key univ
  exact_mod_cast (show G.Colorable (G.maxDegree + 1) from
    ⟨Coloring.mk c fun {u v} h => hc u (Finset.mem_univ _) v (Finset.mem_univ _) h⟩).chromaticNumber_le

/-- Spodnja meja s klikom Kᵣ in z lihim ciklom.
trditev: UNI-ULFMF-DISKRETNA1/grafi#spodnja-meja
besedilo: »Spodnjo mejo da podgraf, ki zahteva veliko barv: $K_r$ zahteva $r$ barv, lih cikel $3$.« -/
theorem spodnja_meja : (∀ (r : ℕ) (S : Finset V), G.IsClique S → S.card = r → (r : ℕ∞) ≤ G.chromaticNumber) ∧
    ∀ (v : V) (c : G.Walk v v), Odd c.length → 3 ≤ G.chromaticNumber :=
  ⟨fun _ _ h hr => hr ▸ h.card_le_chromaticNumber, fun _ c h => c.three_le_chromaticNumber_of_odd_loop h⟩

example := (spodnja_meja C3).1 1 {0} (by simp) (by decide)
example := (spodnja_meja C3).2 0
  (.cons (by decide : C3.Adj 0 1) (.cons (by decide : C3.Adj 1 2) (.cons (by decide : C3.Adj 2 0) .nil))) (by decide)

/-- »Premisli«: trikotnik in Δ = 5 dasta 3 ≤ χ ≤ 6.
trditev: UNI-ULFMF-DISKRETNA1/grafi#trikotnik-delta
besedilo: »Velja $3 \le \chi(G) \le 6$. Trikotnik zahteva $3$ barve, požrešno barvanje ne potrebuje več kot $\Delta + 1 = 6$.« -/
theorem trikotnik_delta (S : Finset V) (hS : G.IsClique S) (h3 : S.card = 3) (hD : G.maxDegree = 5) :
    3 ≤ G.chromaticNumber ∧ G.chromaticNumber ≤ 6 := by
  refine ⟨by exact_mod_cast (spodnja_meja G).1 3 S hS h3, ?_⟩
  have := pozresno G
  rw [hD] at this
  exact this.trans (by norm_num)

example := trikotnik_delta (⊤ : SimpleGraph (Fin 6)) {0, 1, 2} (by simp) (by decide) (by decide)

/-! ## Primer 1 -/

/-- Formula: lema o rokovanju.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-1-formula
besedilo: »lema o rokovanju: $\sum_{v} \deg(v) = 2m$« -/
theorem primer1_formula : ∑ v, G.degree v = 2 * G.edgeFinset.card := rokovanje G

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-1-vsota
besedilo: »Vsota stopenj: $4 + 3 + 3 + 2 + 2 + 1 + 1 = 16$.« -/
theorem primer1_vsota : 4 + 3 + 3 + 2 + 2 + 1 + 1 = 16 := by norm_num

/-- Primer 1, korak 2: graf na 7 vozliščih s temi stopnjami ima 8 povezav.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-1-m
besedilo: »Iz leme sledi $m = 16 : 2 = 8$.« -/
theorem primer1_m (H : SimpleGraph (Fin 7)) [DecidableRel H.Adj] (h : ∀ i, H.degree i = ![4, 3, 3, 2, 2, 1, 1] i) :
    H.edgeFinset.card = 16 / 2 ∧ 16 / 2 = 8 := by
  have h1 := rokovanje H
  simp only [h] at h1
  rw [show ∑ i, ![4, 3, 3, 2, 2, 1, 1] i = 16 by decide] at h1
  exact ⟨by omega, by norm_num⟩

example := primer1_m (gr 7 [(0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 5), (2, 6), (3, 4)]) (by decide +kernel)

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-1-b
besedilo: »(b) Vsota stopenj bi bila $5 \cdot 3 = 15$, kar je liho, lema pa zahteva sodo vsoto.« -/
theorem primer1_b : 5 * 3 = 15 ∧ Odd 15 ∧ Even (∑ v, G.degree v) ∧
    ∀ (H : SimpleGraph (Fin 5)) [DecidableRel H.Adj], ¬ ∀ i, H.degree i = 3 := by
  refine ⟨by norm_num, by decide, (lihih_sodo G).2, fun H _ h => ?_⟩
  have h1 := rokovanje H
  simp [h] at h1
  omega

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-1
besedilo: »Odgovor: interakcij je $8$ (od največ $\binom{7}{2} = 21$ možnih); pri (b) takega grafa ni.« -/
theorem primer1 (H : SimpleGraph (Fin 7)) [DecidableRel H.Adj] (h : ∀ i, H.degree i = ![4, 3, 3, 2, 2, 1, 1] i) :
    H.edgeFinset.card = 8 ∧ H.edgeFinset.card ≤ Nat.choose 7 2 ∧ Nat.choose 7 2 = 21 ∧
    ∀ (H : SimpleGraph (Fin 5)) [DecidableRel H.Adj], ¬ ∀ i, H.degree i = 3 := by
  have h1 := (primer1_m H h).1
  exact ⟨h1, by rw [h1]; decide, by decide, (primer1_b (⊥ : SimpleGraph (Fin 1))).2.2.2⟩

example := primer1 (gr 7 [(0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 5), (2, 6), (3, 4)]) (by decide +kernel)

/-! ## Primer 2 -/

/-- Eulerjev izrek v obliki iz primera 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-2-formula
besedilo: »Euler: obhod $\iff$ vse stopnje sode; sprehod od $u$ do $w$ $\iff$ liha sta le $u$ in $w$« -/
theorem primer2_formula (hG : G.Connected) : ((∃ v, ∃ p : G.Walk v v, p.IsEulerian) ↔ ∀ v, Even (G.degree v)) ∧
    ∀ u w, u ≠ w → ((∃ p : G.Walk u w, p.IsEulerian) ↔ ∀ v, Odd (G.degree v) ↔ v = u ∨ v = w) := by
  refine ⟨(euler_a G hG).1, fun u w h => ((euler_b G hG).2 u w h).trans ?_⟩
  simp [Finset.ext_iff]

example := (primer2_formula C3 c3_pov).2 0 1 (by decide)

/-- Primer 2, korak 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-2-a
besedilo: »Lihi sta $B$ in $D$, zato Eulerjevega obhoda ni (a).« -/
theorem primer2_a : (∀ v, Odd (T.degree v) ↔ v = 1 ∨ v = 3) ∧ ¬ ∃ v, ∃ p : T.Walk v v, p.IsEulerian :=
  ⟨by decide +kernel, (tloris_odgovor C3).1⟩

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-2-sprehod
besedilo: »Obstaja pa Eulerjev sprehod od $B$ do $D$, npr. $B, A, C, B, D, C, E, D$, ki porabi vseh $7$ hodnikov.« -/
theorem primer2_sprehod : ∃ p : T.Walk 1 3, p.support = [1, 0, 2, 1, 3, 2, 4, 3] ∧ p.IsEulerian ∧ p.length = 7 :=
  ⟨.cons (by decide : T.Adj 1 0) (.cons (by decide : T.Adj 0 2) (.cons (by decide : T.Adj 2 1)
      (.cons (by decide : T.Adj 1 3) (.cons (by decide : T.Adj 3 2) (.cons (by decide : T.Adj 2 4)
        (.cons (by decide : T.Adj 4 3) .nil)))))), rfl, by unfold Walk.IsEulerian; decide +kernel, rfl⟩

/-- Primer 2, korak 4: obhod A, B, D, B, C, D, E, C, A prevozi vsak hodnik, BD dvakrat, druge enkrat.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-2-obhod
besedilo: »Z dvojnim $BD$ so stopnje $2, 4, 4, 4, 2$, vse sode, in graf je povezan, zato obhod obstaja: $A, B, D, B, C, D, E, C, A$.« -/
theorem primer2_obhod : ∃ p : T.Walk 0 0, p.support = [0, 1, 3, 1, 2, 3, 4, 2, 0] ∧
    (∀ e ∈ T.edgeFinset, p.edges.count e = if e = s(1, 3) then 2 else 1) ∧
    (∀ v, T.degree v + (if v = 1 ∨ v = 3 then 1 else 0) = ![2, 4, 4, 4, 2] v) ∧ ∀ v, Even (![2, 4, 4, 4, 2] v) :=
  ⟨.cons (by decide : T.Adj 0 1) (.cons (by decide : T.Adj 1 3) (.cons (by decide : T.Adj 3 1)
      (.cons (by decide : T.Adj 1 2) (.cons (by decide : T.Adj 2 3) (.cons (by decide : T.Adj 3 4)
        (.cons (by decide : T.Adj 4 2) (.cons (by decide : T.Adj 2 0) .nil))))))), rfl, by decide +kernel,
    by decide +kernel, by decide +kernel⟩

/-- Primer 2, odgovor: vsak sklenjen sprehod, ki prevozi vse hodnike, ima dolžino vsaj 8, in 8 se doseže.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-2
besedilo: »Odgovor: (a) ne; (b) robot prevozi najmanj $7 + 1 = 8$ hodnikov, npr. po zgornjem obhodu.« -/
theorem primer2 : (¬ ∃ v, ∃ p : T.Walk v v, p.IsEulerian) ∧ 7 + 1 = 8 ∧
    (∀ (v : Fin 5) (p : T.Walk v v), (∀ e ∈ T.edgeSet, e ∈ p.edges) → 8 ≤ p.length) ∧
    ∃ p : T.Walk 0 0, (∀ e ∈ T.edgeSet, e ∈ p.edges) ∧ p.length = 8 := by
  refine ⟨primer2_a.2, by norm_num, fun v p h => ?_, ?_⟩
  · have hsub : T.edgeFinset ⊆ p.edges.toFinset := fun e he => List.mem_toFinset.mpr (h e (mem_edgeFinset.mp he))
    have h7 : T.edgeFinset.card = 7 := tloris_stopnje.2.2.2.2.2.2
    have h1 := card_le_card hsub
    have h2 := p.edges.toFinset_card_le
    rw [Walk.length_edges] at h2
    by_contra hlt
    have hn : p.edges.Nodup := Multiset.toFinset_card_eq_card_iff_nodup.mp (show p.edges.toFinset.card = p.edges.length by rw [Walk.length_edges]; omega)
    exact primer2_a.2 ⟨v, p, Walk.IsTrail.isEulerian_of_forall_mem ⟨hn⟩ h⟩
  · obtain ⟨p, hs, hc, _⟩ := primer2_obhod
    refine ⟨p, fun e he => ?_, ?_⟩
    · have := hc e (mem_edgeFinset.mpr he)
      rw [← List.count_pos_iff, this]
      split_ifs <;> norm_num
    · have := p.length_support
      rw [hs] at this
      simpa using this.symm

example := primer2.2.2.1 0 (.cons (by decide : T.Adj 0 1) (.cons (by decide : T.Adj 1 3) (.cons (by decide : T.Adj 3 1)
  (.cons (by decide : T.Adj 1 2) (.cons (by decide : T.Adj 2 3) (.cons (by decide : T.Adj 3 4)
    (.cons (by decide : T.Adj 4 2) (.cons (by decide : T.Adj 2 0) .nil)))))))) (by simp only [← mem_edgeFinset]; decide +kernel)

/-! ## Primer 3 -/

/-- Dvanajst parov: cikel Z₁…Z₅, Z₆ z vsakim od njih, Z₇Z₆ in Z₇Z₃. -/
abbrev Z : SimpleGraph (Fin 7) := gr 7
  [(0, 1), (1, 2), (2, 3), (3, 4), (4, 0), (5, 0), (5, 1), (5, 2), (5, 3), (5, 4), (6, 5), (6, 2)]

/-- Skupni sosed vseh vozlišč iz S zahteva svojo barvo: χ(H) + 1 ≤ χ(G); χ(C₅) = 3.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-formula
besedilo: »$\chi(C_5) = 3$; vozlišče, sosednje vsem vozliščem podgrafa $H$, zahteva barvo več: $\chi \ge \chi(H) + 1$« -/
theorem primer3_formula (S : Set V) (v : V) (hv : ∀ w ∈ S, G.Adj v w) : (cycleGraph 5).chromaticNumber = 3 ∧
    (G.induce S).chromaticNumber + 1 ≤ G.chromaticNumber := by
  refine ⟨chromaticNumber_cycleGraph_of_odd 5 (by norm_num) (by decide), ?_⟩
  obtain ⟨m, hm, ⟨c⟩, _⟩ := (barvanje G 0).2
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by have := (c v).2; omega⟩
  let d : (G.induce S).Coloring {i : Fin (k + 1) // i ≠ c v} :=
    Coloring.mk (fun w => ⟨c w, (c.valid (hv w w.2)).symm⟩) fun {a b} h he => c.valid h (congrArg Subtype.val he)
  have hd := d.colorable
  rw [Fintype.card_subtype_compl, Fintype.card_fin, Fintype.card_unique, Nat.add_sub_cancel] at hd
  rw [hm]
  push_cast
  gcongr
  exact hd.chromaticNumber_le

example := primer3_formula Z {0} 1 (by simp only [Set.mem_singleton_iff, forall_eq]; decide)

/-- Cikel Z₁…Z₅ je lih sprehod v Z med vozlišči 0, …, 4.
pomozno -/
theorem z_cikel : 3 ≤ (Z.induce {v | v.val < 5}).chromaticNumber := by
  have a : ∀ i j : Fin 7, ∀ (hi : i.val < 5) (hj : j.val < 5), Z.Adj i j →
      (Z.induce {v | v.val < 5}).Adj ⟨i, hi⟩ ⟨j, hj⟩ := fun _ _ _ _ h => h
  exact Walk.three_le_chromaticNumber_of_odd_loop
    (.cons (a 0 1 (by decide) (by decide) (by decide)) (.cons (a 1 2 (by decide) (by decide) (by decide))
      (.cons (a 2 3 (by decide) (by decide) (by decide)) (.cons (a 3 4 (by decide) (by decide) (by decide))
        (.cons (a 4 0 (by decide) (by decide) (by decide)) .nil))))) ⟨2, rfl⟩

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-cikel
besedilo: »*Spodnja meja.* $Z_1, \ldots, Z_5$ tvorijo cikel dolžine $5$, ki je lih, zato zahteva vsaj $3$ barve.« -/
theorem primer3_cikel : Z.Adj 0 1 ∧ Z.Adj 1 2 ∧ Z.Adj 2 3 ∧ Z.Adj 3 4 ∧ Z.Adj 4 0 ∧ Odd 5 ∧
    3 ≤ (Z.induce {v | v.val < 5}).chromaticNumber :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, z_cikel⟩

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-spodnja
besedilo: »$Z_6$ je sosed vseh petih vozlišč cikla, zato ne sme imeti nobene od njihovih barv. Potrebna je četrta: $\chi(G) \ge 4$.« -/
theorem primer3_spodnja : (∀ w : Fin 7, w.val < 5 → Z.Adj 5 w) ∧ 4 ≤ Z.chromaticNumber := by
  have h : ∀ w : Fin 7, w.val < 5 → Z.Adj 5 w := by decide
  refine ⟨h, le_trans ?_ (primer3_formula Z {v | v.val < 5} 5 h).2⟩
  calc (4 : ℕ∞) = 3 + 1 := by norm_num
    _ ≤ _ := by gcongr; exact z_cikel

example := primer3_spodnja.1 0 (by decide)

/-- Primer 3, korak 3: graf nima K₄, cikel C₅ nima trikotnika, Z₇ ima dva soseda.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-brez-k4
besedilo: »Pozor: graf nima $K_4$. Cikel $C_5$ nima trikotnika, $Z_7$ pa ima le dva soseda, zato iskanje $K_4$ meje $4$ ne bi pokazalo.« -/
theorem primer3_brez_k4 : Z.CliqueFree 4 ∧ (Z.induce {v | v.val < 5}).CliqueFree 3 ∧ Z.degree 6 = 2 := by
  refine ⟨by unfold CliqueFree; decide +kernel, ?_, by decide⟩
  intro S hS
  rw [is3Clique_iff] at hS
  obtain ⟨a, b, c, h1, h2, h3, _⟩ := hS
  have key : ∀ a b c : Fin 7, a.val < 5 → b.val < 5 → c.val < 5 → Z.Adj a b → Z.Adj a c → Z.Adj b c → False := by
    decide +kernel
  exact key a b c a.2 b.2 c.2 h1 h2 h3

/-- Primer 3, korak 4: barvanje s 4 barvami.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-barvanje
besedilo: »*Zgornja meja.* Barvanje: $Z_1 \mapsto 1$, $Z_2 \mapsto 2$, $Z_3 \mapsto 1$, $Z_4 \mapsto 2$, $Z_5 \mapsto 3$, $Z_6 \mapsto 4$. $Z_7$ ima soseda z barvama $4$ ($Z_6$) in $1$ ($Z_3$), zato dobi barvo $2$.« -/
theorem primer3_barvanje : (∀ u v, Z.Adj u v → ![1, 2, 1, 2, 3, 4, 2] u ≠ ![1, 2, 1, 2, 3, 4, 2] v) ∧
    (∀ v, Z.Adj 6 v ↔ v = 5 ∨ v = 2) ∧ Z.chromaticNumber ≤ 4 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  exact Colorable.chromaticNumber_le (n := 4) ⟨Coloring.mk (![0, 1, 0, 1, 2, 3, 1] : Fin 7 → Fin 4) (by decide +kernel)⟩

example := primer3_barvanje.1 0 1 (by decide)

/-- Primer 3, korak 5: pari barv na vseh 12 povezavah.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3-preizkus
besedilo: »Preverimo vseh $12$ povezav: na ciklu so pari barv $(1,2)$, $(2,1)$, $(1,2)$, $(2,3)$, $(3,1)$, $Z_6$ ima barvo $4$, ki je drugje ni, $Z_7Z_3$ je $(2,1)$. Barvanje je pravilno.« -/
theorem primer3_preizkus : Z.edgeFinset.card = 12 ∧
    [(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)].map (fun e : Fin 7 × Fin 7 =>
      (![1, 2, 1, 2, 3, 4, 2] e.1, ![1, 2, 1, 2, 3, 4, 2] e.2)) = [(1, 2), (2, 1), (1, 2), (2, 3), (3, 1)] ∧
    (∀ v, ![1, 2, 1, 2, 3, 4, 2] v = 4 ↔ v = (5 : Fin 7)) ∧
    (![1, 2, 1, 2, 3, 4, 2] (6 : Fin 7), ![1, 2, 1, 2, 3, 4, 2] (2 : Fin 7)) = (2, 1) ∧
    ∀ u v, Z.Adj u v → ![1, 2, 1, 2, 3, 4, 2] u ≠ ![1, 2, 1, 2, 3, 4, 2] v := by decide +kernel

example := primer3_preizkus.2.2.2.2 0 1 (by decide)

/-- Primer 3, odgovor: χ = 4 in razredi {Z₁, Z₃}, {Z₂, Z₄, Z₇}, {Z₅}, {Z₆}.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-3
besedilo: »Odgovor: $\chi(G) = 4$; potrebni so natanko $4$ termini, npr. $\{Z_1, Z_3\}$, $\{Z_2, Z_4, Z_7\}$, $\{Z_5\}$, $\{Z_6\}$.« -/
theorem primer3 : Z.chromaticNumber = 4 ∧
    ∀ S ∈ ([{0, 2}, {1, 3, 6}, {4}, {5}] : List (Finset (Fin 7))), ∀ u ∈ S, ∀ v ∈ S, ¬ Z.Adj u v :=
  ⟨le_antisymm primer3_barvanje.2.2 primer3_spodnja.2, by decide +kernel⟩

example := primer3.2 {0, 2} (by simp) 0 (by decide) 2 (by decide)

/-! ## Primer 4 -/

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-4-vozlisca
besedilo: »Vozlišč je $n = 6 + 14 = 20$.« -/
theorem primer4_vozlisca (hdeg : ∀ v, G.degree v = 4 ∨ G.degree v = 1) (h4 : (univ.filter (G.degree · = 4)).card = 6)
    (h1 : (univ.filter (G.degree · = 1)).card = 14) : Fintype.card V = 6 + 14 ∧ 6 + 14 = 20 := by
  refine ⟨?_, by norm_num⟩
  rw [← h4, ← h1, ← card_union_of_disjoint (disjoint_filter.mpr fun v _ h => by omega), ← card_univ]
  congr 1
  ext v
  simpa using hdeg v

/-- Ogljiki 0, …, 5 v verigi, vodiki 6, …, 19: n-heksan. -/
abbrev heksan : SimpleGraph (Fin 20) := gr 20 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (0, 6), (0, 7), (0, 8), (1, 9), (1, 10),
  (2, 11), (2, 12), (3, 13), (3, 14), (4, 15), (4, 16), (5, 17), (5, 18), (5, 19)]

/-- Stopnje v n-heksanu.
pomozno -/
theorem heksan_st : (∀ v, heksan.degree v = 4 ∨ heksan.degree v = 1) ∧ (univ.filter (heksan.degree · = 4)).card = 6 ∧
    (univ.filter (heksan.degree · = 1)).card = 14 := by decide +kernel

example := primer4_vozlisca heksan heksan_st.1 heksan_st.2.1 heksan_st.2.2

/-- Primer 4, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-4-povezave
besedilo: »Vsota stopenj: $6 \cdot 4 + 14 \cdot 1 = 38$, zato $m = 19$.« -/
theorem primer4_povezave (hdeg : ∀ v, G.degree v = 4 ∨ G.degree v = 1) (h4 : (univ.filter (G.degree · = 4)).card = 6)
    (h1 : (univ.filter (G.degree · = 1)).card = 14) :
    ∑ v, G.degree v = 6 * 4 + 14 * 1 ∧ 6 * 4 + 14 * 1 = 38 ∧ G.edgeFinset.card = 19 := by
  have h : ∑ v, G.degree v = 6 * 4 + 14 * 1 := by
    rw [← h4, ← h1, card_filter, card_filter, sum_mul, sum_mul, ← sum_add_distrib]
    refine sum_congr rfl fun v _ => ?_
    rcases hdeg v with h | h <;> simp [h]
  refine ⟨h, by norm_num, ?_⟩
  have := rokovanje G
  omega

example := primer4_povezave heksan heksan_st.1 heksan_st.2.1 heksan_st.2.2

/-- Primer 4, sklep.
trditev: UNI-ULFMF-DISKRETNA1/grafi#primer-4
besedilo: »$m = 19 = n - 1$ in graf je povezan, zato je po izreku o drevesih drevo (karakterizacija (iii)).« -/
theorem primer4 (hG : G.Connected) (hdeg : ∀ v, G.degree v = 4 ∨ G.degree v = 1)
    (h4 : (univ.filter (G.degree · = 4)).card = 6) (h1 : (univ.filter (G.degree · = 1)).card = 14) :
    G.edgeFinset.card = 19 ∧ 19 = Fintype.card V - 1 ∧ G.IsTree := by
  have a := (primer4_povezave G hdeg h4 h1).2.2
  have b := (primer4_vozlisca G hdeg h4 h1).1
  have := hG.nonempty
  exact ⟨a, by omega, (drevo_iii G).mpr ⟨hG, by omega⟩⟩

/-- n-heksan je povezan: vsako vozlišče razen 0 ima soseda z manjšo številko.
pomozno -/
theorem heksan_pov : heksan.Connected := by
  rw [connected_iff_exists_forall_reachable]
  have h : ∀ w : Fin 20, w ≠ 0 → ∃ u < w, heksan.Adj u w := by decide +kernel
  refine ⟨0, fun w => ?_⟩
  induction w using WellFoundedLT.induction with | ind w ih =>
  by_cases h0 : w = 0
  · rw [h0]
  · obtain ⟨u, hu, ha⟩ := h w h0
    exact (ih u hu).trans ha.reachable

example := primer4 heksan heksan_pov heksan_st.1 heksan_st.2.1 heksan_st.2.2

/-! ## Pogoste napake in povzetek -/

/-- Tloris je Hamiltonov, a ne Eulerjev; Cₙ je oboje.
trditev: UNI-ULFMF-DISKRETNA1/grafi#napaka-euler-hamilton
besedilo: »Tloris iz primera 2 je Hamiltonov, a ne Eulerjev; $C_n$ je oboje.« -/
theorem napaka_euler_hamilton (n : ℕ) : T.IsHamiltonian ∧ (¬ ∃ v, ∃ p : T.Walk v v, p.IsEulerian) ∧
    (cycleGraph (n + 3)).IsHamiltonian ∧ ∃ v, ∃ p : (cycleGraph (n + 3)).Walk v v, p.IsEulerian := by
  refine ⟨?_, primer2_a.2, isHamiltonian_cycleGraph (by omega), ?_⟩
  · obtain ⟨p, _, hp⟩ := tloris_hamilton
    exact fun _ => ⟨0, p, hp⟩
  · exact (euler_a _ connected_cycleGraph_add_one).1.mpr fun v => by rw [cycleGraph_degree_three_le]; exact even_two

/-- Brez K₄ tri barve ne zadoščajo nujno.
trditev: UNI-ULFMF-DISKRETNA1/grafi#napaka-k4
besedilo: »**»Brez $K_4$ so dovolj $3$ barve.«** Primer 3 kaže, da ne. Poln podgraf da le spodnjo mejo; višjo spodnjo mejo lahko povzroči tudi lih cikel z vozliščem, ki je sosed vseh.« -/
theorem napaka_k4 : Z.CliqueFree 4 ∧ ¬ Z.Colorable 3 ∧
    ∀ (r : ℕ) (S : Finset V), G.IsClique S → S.card = r → (r : ℕ∞) ≤ G.chromaticNumber := by
  refine ⟨primer3_brez_k4.1, fun h => ?_, (spodnja_meja G).1⟩
  have h1 := primer3_spodnja.2.trans h.chromaticNumber_le
  exact absurd h1 (by decide)

example := (napaka_k4 C3).2.2 1 {0} (by simp) (by decide)

/-- Barvanje s 4 barvami da χ ≤ 4, enakost pa zahteva še, da 3 barve ne zadoščajo.
trditev: UNI-ULFMF-DISKRETNA1/grafi#napaka-meja
besedilo: »**Zgornja meja brez spodnje.** Kdor najde barvanje s $4$ barvami, je dokazal le $\chi \le 4$. Za enakost moraš utemeljiti še, zakaj $3$ barve ne zadoščajo.« -/
theorem napaka_meja : (G.Colorable 4 → G.chromaticNumber ≤ 4) ∧
    (G.chromaticNumber = 4 ↔ G.Colorable 4 ∧ ¬ G.Colorable 3) := by
  have h4 : G.chromaticNumber ≤ 4 ↔ G.Colorable 4 := chromaticNumber_le_iff_colorable (n := 4)
  have h3 : G.chromaticNumber ≤ 3 ↔ G.Colorable 3 := chromaticNumber_le_iff_colorable (n := 3)
  refine ⟨h4.mpr, ?_⟩
  obtain ⟨m, hm, _⟩ := (barvanje G 0).2
  rw [← h4, ← h3, hm]
  norm_cast
  omega

example := (napaka_meja Z).1 (chromaticNumber_le_iff_colorable.mp primer3_barvanje.2.2)

/-- Drevo ima n − 1 povezav, vsaka dodatna povezava ustvari cikel.
trditev: UNI-ULFMF-DISKRETNA1/grafi#napaka-drevo
besedilo: »Drevo ima vedno $n - 1$ povezav; vsaka dodatna povezava ustvari cikel.« -/
theorem napaka_drevo (hG : G.IsTree) : G.edgeFinset.card = Fintype.card V - 1 ∧
    ∀ u v, u ≠ v → ¬ G.Adj u v → ¬ (G ⊔ edge u v).IsAcyclic := by
  have := hG.connected.nonempty
  refine ⟨((drevo_iii G).mp hG).2, fun u v h1 h2 h => ?_⟩
  rcases (isAcyclic_sup_fromEdgeSet_iff.mp h).2 (hG.connected u v) with h3 | h3
  · exact h1 h3
  · exact h2 h3

example := (napaka_drevo (gr 3 [(0, 1), (1, 2)]) ((drevo_iii _).mpr ⟨by
  rw [connected_iff_exists_forall_reachable]
  refine ⟨1, fun w => ?_⟩
  fin_cases w
  · exact Adj.reachable (by decide)
  · exact .rfl
  · exact Adj.reachable (by decide), by decide⟩)).2 0 2 (by decide) (by decide)

/-- Povzetek 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#povzetek-graf
besedilo: »Graf $G = (V, E)$: vozlišča in povezave; $\sum \deg(v) = 2m$, lihih vozlišč je sodo mnogo.« -/
theorem povzetek_graf : ∑ v, G.degree v = 2 * G.edgeFinset.card ∧ Even (univ.filter fun v => Odd (G.degree v)).card :=
  ⟨rokovanje G, (lihih_sodo G).1⟩

/-- Povzetek 3: Euler.
trditev: UNI-ULFMF-DISKRETNA1/grafi#povzetek-euler
besedilo: »Euler: povezan graf ima obhod natanko tedaj, ko so vse stopnje sode; sprehod (nesklenjen) natanko tedaj, ko sta lihi natanko dve.« -/
theorem povzetek_euler (hG : G.Connected) : ((∃ v, ∃ p : G.Walk v v, p.IsEulerian) ↔ ∀ v, Even (G.degree v)) ∧
    ((∃ u v, u ≠ v ∧ ∃ p : G.Walk u v, p.IsEulerian) ↔ (univ.filter fun v => Odd (G.degree v)).card = 2) :=
  ⟨(euler_a G hG).1, (euler_b G hG).1⟩

example := povzetek_euler C3 c3_pov

/-- Povzetek 4: nujni pogoj za Hamiltonov graf.
trditev: UNI-ULFMF-DISKRETNA1/grafi#povzetek-hamilton
besedilo: »»odstranimo $k$ vozlišč → največ $k$ komponent« je nujen.« -/
theorem povzetek_hamilton (hH : G.IsHamiltonian) (hn : 3 ≤ Fintype.card V) (S : Finset V) (hS : 1 ≤ S.card) :
    Nat.card (G.induce {v | v ∉ S}).ConnectedComponent ≤ S.card := hamilton_nujni G hH hn S hS

example := povzetek_hamilton C3 c3_ham (by decide) {0} (by decide)

/-- Povzetek 5: drevo.
trditev: UNI-ULFMF-DISKRETNA1/grafi#povzetek-drevo
besedilo: »Drevo: povezan brez ciklov, $n - 1$ povezav, natanko ena pot med vozliščema, vsaj dva lista.« -/
theorem povzetek_drevo (hG : G.IsTree) : G.Connected ∧ G.IsAcyclic ∧ G.edgeFinset.card = Fintype.card V - 1 ∧
    (∀ u v, ∃! p : G.Walk u v, p.IsPath) ∧
    (2 ≤ Fintype.card V → ∃ u v, u ≠ v ∧ G.degree u = 1 ∧ G.degree v = 1) := by
  have := hG.connected.nonempty
  exact ⟨hG.connected, hG.isAcyclic, ((drevo_iii G).mp hG).2, (drevo_ii G).mp hG, lista G hG⟩

example := (povzetek_drevo _ k2).2.2.2.2 (by decide)

/-- Povzetek 6: barvanje.
trditev: UNI-ULFMF-DISKRETNA1/grafi#povzetek-barvanje
besedilo: »$\chi(G) \le \Delta + 1$; dvodelen natanko tedaj, ko ni lihih ciklov;« -/
theorem povzetek_barvanje : G.chromaticNumber ≤ G.maxDegree + 1 ∧
    (G.IsBipartite ↔ ¬ ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ Odd c.length) := ⟨pozresno G, dvodelen G⟩

/-! ## Naloga 1 -/

/-- K₃,₄: laboratoriji 0, 1, 2, oddelki 3, 4, 5, 6. -/
abbrev K : SimpleGraph (Fin 7) := gr 7
  [(0, 3), (0, 4), (0, 5), (0, 6), (1, 3), (1, 4), (1, 5), (1, 6), (2, 3), (2, 4), (2, 5), (2, 6)]

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-a
besedilo: »Graf je $K_{3,4}$: $3 \cdot 4 = 12$ cevi. Stopnja vsakega laboratorija je $4$, vsakega oddelka $3$ (vsota $12 + 12 = 24 = 2 \cdot 12$).« -/
theorem naloga1_a : (∀ i j : Fin 7, K.Adj i j ↔ (i.val < 3 ↔ ¬ j.val < 3)) ∧ 3 * 4 = 12 ∧ K.edgeFinset.card = 12 ∧
    (∀ v : Fin 7, K.degree v = if v.val < 3 then 4 else 3) ∧ ∑ v, K.degree v = 12 + 12 ∧ 12 + 12 = 24 ∧ 24 = 2 * 12 := by
  decide +kernel

/-- Naloga 1, korak 2: cikla ni, Hamiltonova pot obstaja.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-b
besedilo: »(b) Cikel v dvodelnem grafu izmenjuje strani, zato bi potreboval enako vozlišč na obeh straneh; $3 \ne 4$, zato Hamiltonovega cikla ni. Hamiltonova pot obstaja: $O_1, L_1, O_2, L_2, O_3, L_3, O_4$.« -/
theorem naloga1_b : 3 ≠ 4 ∧ ¬ K.IsHamiltonian ∧
    ∃ p : K.Walk 3 6, p.support = [3, 0, 4, 1, 5, 2, 6] ∧ p.IsHamiltonian := by
  refine ⟨by norm_num, fun h => ?_, ?_⟩
  · have := neodvisna K h (by decide) {0, 1, 2} (by decide) (by decide +kernel)
    exact absurd this (by decide)
  · exact ⟨.cons (by decide : K.Adj 3 0) (.cons (by decide : K.Adj 0 4) (.cons (by decide : K.Adj 4 1)
      (.cons (by decide : K.Adj 1 5) (.cons (by decide : K.Adj 5 2) (.cons (by decide : K.Adj 2 6) .nil))))), rfl,
      by unfold Walk.IsHamiltonian; decide +kernel⟩

/-- Naloga 1, korak 3: Eulerjevega obhoda in sprehoda ni.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-lihi
besedilo: »(c) Lihe stopnje imajo vsi štirje oddelki, zato Eulerjevega obhoda (niti sprehoda) ni.« -/
theorem naloga1_lihi : (∀ v : Fin 7, Odd (K.degree v) ↔ 3 ≤ v.val) ∧ ¬ ∃ u v, ∃ p : K.Walk u v, p.IsEulerian := by
  refine ⟨by decide +kernel, fun ⟨u, v, p, hp⟩ => ?_⟩
  have := hp.card_filter_odd_degree rfl
  revert this
  decide +kernel

/-- Parnost nastopov vozlišča x v sklenjenem sprehodu.
pomozno -/
theorem nastopi {G : SimpleGraph V} {u v : V} (p : G.Walk u v) (x : V) :
    Even (p.edges.countP (x ∈ ·)) ↔ (u ≠ v → x ≠ u ∧ x ≠ v) := by
  induction p with
  | nil => simp
  | cons huv p ih => grind [Walk.edges_cons, SimpleGraph.irrefl]

/-- Vsaka cev ima natanko eno krajišče med oddelki.
pomozno -/
theorem en_oddelek (l : List (Sym2 (Fin 7))) (h : ∀ e ∈ l, e ∈ K.edgeSet) :
    l.countP (3 ∈ ·) + l.countP (4 ∈ ·) + l.countP (5 ∈ ·) + l.countP (6 ∈ ·) = l.length := by
  have hk : ∀ e ∈ K.edgeFinset, (if (3 : Fin 7) ∈ e then 1 else 0) + (if (4 : Fin 7) ∈ e then 1 else 0) +
      (if (5 : Fin 7) ∈ e then 1 else 0) + (if (6 : Fin 7) ∈ e then 1 else 0) = 1 := by decide +kernel
  induction l with
  | nil => rfl
  | cons e l ih =>
    have h1 := ih fun e he => h e (List.mem_cons_of_mem _ he)
    have h2 := hk e (mem_edgeFinset.mpr (h e List.mem_cons_self))
    simp only [List.countP_cons, List.length_cons, decide_eq_true_eq]
    omega

/-- Vsak sklenjen sprehod po vseh ceveh ima vsaj 16 odsekov.
pomozno -/
theorem vsaj16 (v : Fin 7) (p : K.Walk v v) (h : ∀ e ∈ K.edgeSet, e ∈ p.edges) : 16 ≤ p.length := by
  have hx : ∀ x : Fin 7, 3 ≤ x.val → 4 ≤ p.edges.countP (x ∈ ·) := by
    intro x hx
    have he : Even (p.edges.countP (x ∈ ·)) := (nastopi p x).mpr fun h => absurd rfl h
    have h3 : 3 ≤ p.edges.countP (x ∈ ·) := by
      have hsub : K.incidenceFinset x ⊆ (p.edges.filter (x ∈ ·)).toFinset := by
        intro e he
        rw [incidenceFinset_eq_filter, mem_filter, mem_edgeFinset] at he
        simp [h e he.1, he.2]
      have h1 := (card_le_card hsub).trans (List.toFinset_card_le _)
      rw [card_incidenceFinset_eq_degree, ← List.countP_eq_length_filter] at h1
      have h2 : ∀ x : Fin 7, 3 ≤ x.val → K.degree x = 3 := by decide +kernel
      rwa [h2 x hx] at h1
    obtain ⟨k, hk⟩ := he
    omega
  have := en_oddelek p.edges fun e he => p.edges_subset_edgeSet he
  rw [Walk.length_edges] at this
  have h3 := hx 3 (by decide)
  have h4 := hx 4 (by decide)
  have h5 := hx 5 (by decide)
  have h6 := hx 6 (by decide)
  omega

/-- Obhod dolžine 16 po vseh ceveh. -/
abbrev kw : K.Walk 0 0 := .cons (by decide : K.Adj 0 3) (.cons (by decide : K.Adj 3 1) (.cons (by decide : K.Adj 1 4) (.cons (by decide : K.Adj 4 0)
    (.cons (by decide : K.Adj 0 4) (.cons (by decide : K.Adj 4 2) (.cons (by decide : K.Adj 2 3) (.cons (by decide : K.Adj 3 0)
    (.cons (by decide : K.Adj 0 5) (.cons (by decide : K.Adj 5 1) (.cons (by decide : K.Adj 1 6) (.cons (by decide : K.Adj 6 0)
    (.cons (by decide : K.Adj 0 6) (.cons (by decide : K.Adj 6 2) (.cons (by decide : K.Adj 2 5) (.cons (by decide : K.Adj 5 0)
      .nil)))))))))))))))

/-- Naloga 1, korak 5: obhod s 16 odseki, ki ponovi O₁L₁, L₁O₂, O₃L₁, L₁O₄.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-c
besedilo: »Po ponovitvi so stopnje oddelkov $4$, laboratorija $L_1$ pa $4 + 4 = 8$; vse sode, graf povezan, obhod obstaja. Skupaj $12 + 4 = 16$ odsekov.« -/
theorem naloga1_c : (∀ v : Fin 7, K.degree v + (if v = 0 then 4 else if 3 ≤ v.val then 1 else 0) = ![8, 4, 4, 4, 4, 4, 4] v) ∧
    4 + 4 = 8 ∧ (∀ v, Even (![8, 4, 4, 4, 4, 4, 4] v)) ∧ 12 + 4 = 16 ∧
    ∃ p : K.Walk 0 0, p.length = 16 ∧ ∀ e ∈ K.edgeFinset, p.edges.count e = if (0 : Fin 7) ∈ e then 2 else 1 := by
  refine ⟨by decide +kernel, by norm_num, by decide, by norm_num, ?_⟩
  exact ⟨kw, rfl, by decide +kernel⟩

example := naloga1_c.2.2.1 0

example := naloga1_c.2.2.2.2

/-- Naloga 1, korak 4: manj kot 4 ponovitve ne zadoščajo.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-ponovitve
besedilo: »$4$ ponovitve. Manj ne gre, ker vsak od štirih lihih oddelkov potrebuje vsaj eno ponovljeno cev, vsaka ponovljena cev pa ima le eno krajišče med oddelki.« -/
theorem naloga1_ponovitve : (∀ (v : Fin 7) (p : K.Walk v v), (∀ e ∈ K.edgeSet, e ∈ p.edges) → 12 + 4 ≤ p.length) ∧
    ∀ e ∈ K.edgeFinset, (univ.filter fun v : Fin 7 => 3 ≤ v.val ∧ v ∈ e).card = 1 := ⟨vsaj16, by decide +kernel⟩

example := naloga1_ponovitve.1 0 kw (by simp only [← mem_edgeFinset]; decide +kernel)

/-- K₃,₄ z novima cevema O₁O₂ in O₃O₄. -/
abbrev K' : SimpleGraph (Fin 7) := gr 7
  [(0, 3), (0, 4), (0, 5), (0, 6), (1, 3), (1, 4), (1, 5), (1, 6), (2, 3), (2, 4), (2, 5), (2, 6), (3, 4), (5, 6)]

/-- K' je povezan.
pomozno -/
theorem k'_pov : K'.Connected := by
  rw [connected_iff_exists_forall_reachable]
  have h : ∀ w : Fin 7, w ≠ 0 → w.val < 3 → K'.Adj 3 w := by decide +kernel
  have h' : ∀ w : Fin 7, 3 ≤ w.val → K'.Adj 0 w := by decide +kernel
  refine ⟨0, fun w => ?_⟩
  by_cases h0 : w = 0
  · rw [h0]
  by_cases h3 : w.val < 3
  · exact (h' 3 (by decide)).reachable.trans (h w h0 h3).reachable
  · exact (h' w (by omega)).reachable

/-- Naloga 1, korak 6: nove cevi med oddelki (graf N) morajo vsakemu oddelku dodati liho število; to zahteva vsaj 2 cevi.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-d
besedilo: »(d) Vsaka nova cev med oddelkoma popravi dva liha oddelka, zato sta potrebni vsaj $2$, npr. $O_1O_2$ in $O_3O_4$. Potem so vse stopnje $4$ in obhod dolžine $14$ obstaja.« -/
theorem naloga1_d : (∀ N : SimpleGraph (Fin 4), ∀ [DecidableRel N.Adj], (∀ i, Even (3 + N.degree i)) → 2 ≤ N.edgeFinset.card) ∧
    (∀ v, K'.degree v = 4) ∧ K'.edgeFinset.card = 14 ∧ ∃ v, ∃ p : K'.Walk v v, p.IsEulerian ∧ p.length = 14 := by
  have h4 : ∀ v, K'.degree v = 4 := by decide +kernel
  have h14 : K'.edgeFinset.card = 14 := by decide +kernel
  refine ⟨fun N _ h => ?_, h4, h14, ?_⟩
  · have h1 : ∀ i, 1 ≤ N.degree i := fun i => by
      obtain ⟨k, hk⟩ := h i
      omega
    have h2 := rokovanje N
    have h3 : ∑ _i : Fin 4, 1 ≤ ∑ i, N.degree i := sum_le_sum fun i _ => h1 i
    simp at h3
    omega
  · obtain ⟨p, hp⟩ := (euler_a K' k'_pov).2 (fun v => by rw [h4]; decide) 0
    refine ⟨0, p, hp, ?_⟩
    rw [hp.length_eq_ncard_edgeSet, ← coe_edgeFinset, Set.ncard_coe_finset, h14]

example := naloga1_d.1 (gr 4 [(0, 1), (2, 3)]) (by decide)

/-- Naloga 1, korak 7: trikotnik O₁, O₂, L₁ in barvanje s tremi barvami.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1-hi
besedilo: »Nova cev ustvari trikotnik $O_1, O_2, L_1$, ki je lih cikel, zato $\chi \ge 3$. Barvanje: laboratoriji $1$, $O_1, O_3 \mapsto 2$, $O_2, O_4 \mapsto 3$ je pravilno.« -/
theorem naloga1_hi : K'.Adj 3 4 ∧ K'.Adj 4 0 ∧ K'.Adj 0 3 ∧ 3 ≤ K'.chromaticNumber ∧
    ∀ u v, K'.Adj u v → ![1, 1, 1, 2, 3, 2, 3] u ≠ ![1, 1, 1, 2, 3, 2, 3] v :=
  ⟨by decide, by decide, by decide, Walk.three_le_chromaticNumber_of_odd_loop (.cons (by decide : K'.Adj 3 4)
    (.cons (by decide : K'.Adj 4 0) (.cons (by decide : K'.Adj 0 3) .nil))) (by decide), by decide +kernel⟩

example := naloga1_hi.2.2.2.2 3 4 (by decide)

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-1
besedilo: »Odgovor: (a) $12$ cevi, stopnji $4$ in $3$; (b) cikla ni, pot obstaja; (c) najmanj $16$ odsekov; (d) $2$ novi cevi, nato $\chi = 3$ (prej $2$).« -/
theorem naloga1 : (K.edgeFinset.card = 12 ∧ ∀ v : Fin 7, K.degree v = if v.val < 3 then 4 else 3) ∧
    (¬ K.IsHamiltonian ∧ ∃ p : K.Walk 3 6, p.IsHamiltonian) ∧
    ((∀ (v : Fin 7) (p : K.Walk v v), (∀ e ∈ K.edgeSet, e ∈ p.edges) → 16 ≤ p.length) ∧
      ∃ p : K.Walk 0 0, (∀ e ∈ K.edgeSet, e ∈ p.edges) ∧ p.length = 16) ∧
    (∀ N : SimpleGraph (Fin 4), ∀ [DecidableRel N.Adj], (∀ i, Even (3 + N.degree i)) → 2 ≤ N.edgeFinset.card) ∧
    K'.chromaticNumber = 3 ∧ K.chromaticNumber = 2 := by
  refine ⟨⟨naloga1_a.2.2.1, naloga1_a.2.2.2.1⟩, ⟨naloga1_b.2.1, ?_⟩, ⟨vsaj16, ?_⟩, naloga1_d.1, ?_, ?_⟩
  · obtain ⟨p, _, hp⟩ := naloga1_b.2.2
    exact ⟨p, hp⟩
  · obtain ⟨p, hl, hc⟩ := naloga1_c.2.2.2.2
    refine ⟨p, fun e he => ?_, hl⟩
    rw [← List.count_pos_iff, hc e (mem_edgeFinset.mpr he)]
    split_ifs <;> norm_num
  · refine le_antisymm ?_ naloga1_hi.2.2.2.1
    exact Colorable.chromaticNumber_le (n := 3) ⟨Coloring.mk (![0, 0, 0, 1, 2, 1, 2] : Fin 7 → Fin 3) (by decide +kernel)⟩
  · refine le_antisymm ?_ (two_le_chromaticNumber_of_adj (by decide : K.Adj 0 3))
    exact Colorable.chromaticNumber_le (n := 2) ⟨Coloring.mk (![0, 0, 0, 1, 1, 1, 1] : Fin 7 → Fin 2) (by decide +kernel)⟩

example := naloga1.2.2.1.1 0 kw (by simp only [← mem_edgeFinset]; decide +kernel)

/-! ## Naloga 2 in 3 -/

/-- Naloga 2, izrek.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-2-izrek
besedilo: »Izrek: povezan graf z vsaj eno povezavo ima Eulerjev obhod natanko tedaj, ko so vse stopnje sode.« -/
theorem naloga2_izrek (hG : G.Connected) : (∃ v, ∃ p : G.Walk v v, p.IsEulerian) ↔ ∀ v, Even (G.degree v) := (euler_a G hG).1

example := naloga2_izrek C3 c3_pov

/-- Naloga 2: natanko dve lihi vozlišči u, w zadoščata za Eulerjev sprehod od w do u po vseh povezavah.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-2
besedilo: »ostane Eulerjev sprehod iz $w$ do $u$ po vseh povezavah prvotnega grafa.« -/
theorem naloga2 (hG : G.Connected) (u w : V) (huw : u ≠ w) (h : (univ.filter fun v => Odd (G.degree v)) = {u, w}) :
    ∃ p : G.Walk w u, p.IsEulerian := ((euler_b G hG).2 w u huw.symm).mpr (h.trans (pair_comm u w))

example := naloga2 _ k2.connected 0 1 (by decide) (by decide)

/-- Drevo iz naloge 3: 2 vozlišči stopnje 4, 3 stopnje 3, 1 stopnje 2, ostali listi. -/
structure Podatki : Prop where
  /-- je drevo -/
  drevo : G.IsTree
  /-- možne stopnje -/
  st : ∀ v, G.degree v = 4 ∨ G.degree v = 3 ∨ G.degree v = 2 ∨ G.degree v = 1
  /-- dve vozlišči stopnje 4 -/
  s4 : (univ.filter (G.degree · = 4)).card = 2
  /-- tri vozlišča stopnje 3 -/
  s3 : (univ.filter (G.degree · = 3)).card = 3
  /-- eno vozlišče stopnje 2 -/
  s2 : (univ.filter (G.degree · = 2)).card = 1

/-- Število listov. -/
abbrev listi : ℕ := (univ.filter (G.degree · = 1)).card

/-- Zgled drevesa iz naloge 3. -/
abbrev D3 : SimpleGraph (Fin 15) := gr 15 [(0, 1), (0, 2), (0, 3), (0, 4), (1, 5), (1, 6), (1, 7), (2, 8), (2, 9), (3, 10), (3, 11),
  (4, 12), (4, 13), (5, 14)]

/-- D3 izpolni strukturo `Podatki`.
pomozno -/
theorem d3 : Podatki D3 := by
  refine ⟨(drevo_iii _).mpr ⟨?_, by decide +kernel⟩, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩
  rw [connected_iff_exists_forall_reachable]
  have h : ∀ w : Fin 15, w ≠ 0 → ∃ u < w, D3.Adj u w := by decide +kernel
  refine ⟨0, fun w => ?_⟩
  induction w using WellFoundedLT.induction with | ind w ih =>
  by_cases h0 : w = 0
  · rw [h0]
  · obtain ⟨u, hu, ha⟩ := h w h0
    exact (ih u hu).trans ha.reachable

/-- Naloga 3, korak 1 in 2: dva lista, odstranitev lista.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3-lista
besedilo: »Lista: krajišči najdaljše poti ne moreta imeti drugega soseda (daljša pot ali cikel), zato imata stopnjo $1$.« -/
theorem naloga3_lista (hG : G.IsTree) (hn : 2 ≤ Fintype.card V) {u v : V} (p : G.Walk u v) (hp : p.IsPath)
    (hmax : ∀ (a b : V) (q : G.Walk a b), q.IsPath → q.length ≤ p.length) : u ≠ v ∧ G.degree u = 1 ∧ G.degree v = 1 := by
  have h := lista_dokaz G hG hn p hp hmax
  refine ⟨fun e => ?_, h.2⟩
  subst e
  rw [Walk.length_eq_zero_iff.mpr (Walk.isPath_iff_nil.mp hp)] at h
  omega

example := naloga3_lista _ k2 (by decide) (.cons (by decide : (gr 2 [(0, 1)]).Adj 0 1) .nil) (by simp)
  fun _ _ q hq => Nat.le_of_lt_succ (by simpa using hq.length_lt)

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3-povezave
besedilo: »odstranitev lista ohrani drevo z $n - 1$ vozlišči in odstrani eno povezavo.« -/
theorem naloga3_povezave (hG : G.IsTree) (hn : 2 ≤ Fintype.card V) (v : V) (hv : G.degree v = 1) :
    (G.induce ({v}ᶜ : Set V)).IsTree ∧ Nat.card ({v}ᶜ : Set V) = Fintype.card V - 1 ∧
    (G.induce ({v}ᶜ : Set V)).edgeSet.ncard + 1 = G.edgeFinset.card := by
  have h := drevo_indukcija G hG hn v hv
  exact ⟨h.1, h.2.1, by omega⟩

example := naloga3_povezave _ k2 (by decide) 0 (by decide)

/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3-n
besedilo: »Naj bo $L$ število listov. Vozlišč je $n = 6 + L$, povezav $n - 1 = 5 + L$.« -/
theorem naloga3_n (h : Podatki G) : Fintype.card V = 6 + listi G ∧ G.edgeFinset.card = 5 + listi G := by
  have := h.drevo.connected.nonempty
  have hn : Fintype.card V = 6 + listi G := by
    have : ∀ v, (1 : ℕ) = (if G.degree v = 4 then 1 else 0) + (if G.degree v = 3 then 1 else 0) +
        (if G.degree v = 2 then 1 else 0) + (if G.degree v = 1 then 1 else 0) := fun v => by
      rcases h.st v with h | h | h | h <;> simp [h]
    rw [← card_univ, card_eq_sum_ones, sum_congr rfl fun v _ => this v, sum_add_distrib, sum_add_distrib, sum_add_distrib,
      ← card_filter, ← card_filter, ← card_filter, ← card_filter, h.s4, h.s3, h.s2]
  exact ⟨hn, by rw [((drevo_iii G).mp h.drevo).2, hn]; omega⟩

example := naloga3_n D3 d3

/-- Naloga 3, korak 4.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3-vsota
besedilo: »Vsota stopenj: $2 \cdot 4 + 3 \cdot 3 + 1 \cdot 2 + L = 19 + L$.« -/
theorem naloga3_vsota (h : Podatki G) : ∑ v, G.degree v = 2 * 4 + 3 * 3 + 1 * 2 + listi G ∧
    2 * 4 + 3 * 3 + 1 * 2 + listi G = 19 + listi G := by
  refine ⟨?_, by ring⟩
  have : ∀ v, G.degree v = (if G.degree v = 4 then 1 else 0) * 4 + (if G.degree v = 3 then 1 else 0) * 3 +
      (if G.degree v = 2 then 1 else 0) * 2 + (if G.degree v = 1 then 1 else 0) := fun v => by
    rcases h.st v with h | h | h | h <;> simp [h]
  rw [sum_congr rfl fun v _ => this v, sum_add_distrib, sum_add_distrib, sum_add_distrib, ← sum_mul, ← sum_mul, ← sum_mul,
    ← card_filter, ← card_filter, ← card_filter, ← card_filter, h.s4, h.s3, h.s2]

example := naloga3_vsota D3 d3

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3-l
besedilo: »Lema o rokovanju: $19 + L = 2(5 + L)$, torej $L = 9$.« -/
theorem naloga3_l (h : Podatki G) : 19 + listi G = 2 * (5 + listi G) ∧ ∀ L : ℕ, (19 + L = 2 * (5 + L) ↔ L = 9) := by
  refine ⟨?_, fun L => by omega⟩
  have h1 := naloga3_vsota G h
  have h2 := rokovanje G
  rw [(naloga3_n G h).2] at h2
  omega

example := naloga3_l D3 d3

/-- Naloga 3, odgovor.
trditev: UNI-ULFMF-DISKRETNA1/grafi#naloga-3
besedilo: »Odgovor: drevo ima $9$ listov in $15$ vozlišč.« -/
theorem naloga3 (h : Podatki G) : listi G = 9 ∧ Fintype.card V = 15 := by
  have h1 := ((naloga3_l G h).2 _).mp (naloga3_l G h).1
  exact ⟨h1, by rw [(naloga3_n G h).1, h1]⟩

example := naloga3 D3 d3

/-! ## Korak za korakom in Bolj natančno -/

/-- Pot a–b–c–d. -/
abbrev P4 : SimpleGraph (Fin 4) := gr 4 [(0, 1), (1, 2), (2, 3)]

/-- Najmanjša barva od 1 naprej, ki je noben sosed še nima. -/
@[expose] def prosta (l : List (Fin 4 × ℕ)) (v : Fin 4) : ℕ :=
  ((List.range' 1 5).find? fun b => l.all fun q => ¬ (P4.Adj v q.1 ∧ q.2 = b)).getD 0

/-- Požrešno barvanje poti v danem vrstnem redu. -/
@[expose] def pozresnoV (r : List (Fin 4)) : List (Fin 4 × ℕ) := r.foldl (fun l v => l ++ [(v, prosta l v)]) []

/-- Pot na štirih vozliščih ima χ = 2.
trditev: UNI-ULFMF-DISKRETNA1/grafi#pot-hi
besedilo: »Pot $a - b - c - d$ ima $\chi = 2$.« -/
theorem pot_hi : P4.chromaticNumber = 2 := by
  refine le_antisymm ?_ (two_le_chromaticNumber_of_adj (by decide : P4.Adj 0 1))
  exact Colorable.chromaticNumber_le (n := 2) ⟨Coloring.mk (![0, 1, 0, 1] : Fin 4 → Fin 2) (by decide +kernel)⟩

/-- Vrstni red a, b, c, d.
trditev: UNI-ULFMF-DISKRETNA1/grafi#red-abcd
besedilo: »Vrstni red $a, b, c, d$: $a \mapsto 1$, $b \mapsto 2$, $c \mapsto 1$, $d \mapsto 2$. Dve barvi.« -/
theorem red_abcd : pozresnoV [0, 1, 2, 3] = [(0, 1), (1, 2), (2, 1), (3, 2)] := by decide +kernel

/-- Vrstni red a, d, b, c.
trditev: UNI-ULFMF-DISKRETNA1/grafi#red-adbc
besedilo: »Vrstni red $a, d, b, c$: $a \mapsto 1$; $d$ nima pobarvanih sosedov, $d \mapsto 1$; $b$ ima soseda $a$ ($1$), $b \mapsto 2$; $c$ ima soseda $b$ ($2$) in $d$ ($1$), $c \mapsto 3$. Tri barve.« -/
theorem red_adbc : pozresnoV [0, 3, 1, 2] = [(0, 1), (3, 1), (1, 2), (2, 3)] := by decide +kernel

/-- Obe števili barv sta največ Δ + 1 = 3.
trditev: UNI-ULFMF-DISKRETNA1/grafi#red-meja
besedilo: »Obe vrednosti sta $\le \Delta + 1 = 3$, kot pravi izrek, a požrešno barvanje ne da nujno $\chi$.« -/
theorem red_meja : P4.maxDegree + 1 = 3 ∧ 2 ≤ P4.maxDegree + 1 ∧ 3 ≤ P4.maxDegree + 1 ∧ P4.chromaticNumber ≠ 3 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  rw [pot_hi]; decide

/-- Gradnja obhoda: A, B, C, E, D, B, D, C, A prevozi vse hodnike, BD dvakrat.
trditev: UNI-ULFMF-DISKRETNA1/grafi#gradnja-obhod
besedilo: »Vrinemo ga v $W$ na mestu $B$: $A, B, C, E, D, B, D, C, A$. Vseh $8$ povezav, obhod je končan.« -/
theorem gradnja_obhod : ∃ p : T.Walk 0 0, p.support = [0, 1, 2, 4, 3, 1, 3, 2, 0] ∧ p.length = 8 ∧
    ∀ e ∈ T.edgeFinset, p.edges.count e = if e = s(1, 3) then 2 else 1 :=
  ⟨.cons (by decide : T.Adj 0 1) (.cons (by decide : T.Adj 1 2) (.cons (by decide : T.Adj 2 4)
      (.cons (by decide : T.Adj 4 3) (.cons (by decide : T.Adj 3 1) (.cons (by decide : T.Adj 1 3)
        (.cons (by decide : T.Adj 3 2) (.cons (by decide : T.Adj 2 0) .nil))))))), rfl, rfl, by decide +kernel⟩

/-- Izrek o drevesih: vpeto drevo ima n − 1 povezav; gozd s c komponentami ima n − c povezav.
trditev: UNI-ULFMF-DISKRETNA1/grafi#drevesa-skica
besedilo: »povezan graf ima vpeto drevo z $n - 1$ povezavami, ki je zato kar $G$. (iv)⇒(i): graf brez ciklov s $c$ komponentami ima $n - c$ povezav, torej $c = 1$.« -/
theorem drevesa_skica [Nonempty V] : (G.Connected → ∃ F ≤ G, F.IsTree ∧ F.edgeSet.ncard + 1 = Fintype.card V ∧
      (G.edgeSet.ncard + 1 = Fintype.card V → F = G)) ∧
    (G.IsAcyclic → G.edgeSet.ncard + Nat.card G.ConnectedComponent = Fintype.card V ∧
      (G.edgeSet.ncard + 1 = Fintype.card V → Nat.card G.ConnectedComponent = 1)) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · obtain ⟨F, hF, hT⟩ := h.exists_isTree_le
    have h1 := hT.ncard_edgeSet_add_one
    rw [Nat.card_eq_fintype_card] at h1
    refine ⟨F, hF, hT, h1, fun h2 => edgeSet_injective ?_⟩
    exact Set.eq_of_subset_of_ncard_le (edgeSet_mono hF) (by omega) (Set.toFinite _)
  · have h1 := h.ncard_edgeSet_add_card_connectedComponent
    rw [Nat.card_eq_fintype_card (α := V)] at h1
    exact ⟨h1, fun h2 => by omega⟩

example := (drevesa_skica _).1 k2.connected
example := (drevesa_skica _).2 k2.isAcyclic

/-! ## Preveri se -/

/-- Kviz 2: 3-regularen graf z 12 povezavami ima 8 vozlišč.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-regularen
besedilo: »$3n = 2 \cdot 12 = 24$, torej $n = 8$« -/
theorem kviz_regularen (h3 : ∀ v, G.degree v = 3) (hm : G.edgeFinset.card = 12) :
    3 * Fintype.card V = 2 * 12 ∧ 2 * 12 = 24 ∧ Fintype.card V = 8 := by
  have h := rokovanje G
  simp only [h3, sum_const, card_univ, smul_eq_mul, hm] at h
  omega

/-- Kocka Q₃. -/
abbrev kocka : SimpleGraph (Fin 8) := gr 8
  [(0, 1), (1, 2), (2, 3), (3, 0), (4, 5), (5, 6), (6, 7), (7, 4), (0, 4), (1, 5), (2, 6), (3, 7)]

example := kviz_regularen kocka (by decide +kernel) (by decide +kernel)

/-- Kviz 3: skupni sosed vozlišč lihega cikla potrebuje četrto barvo; v primeru 3 je χ = 4.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-kolo
besedilo: »Vozlišče, sosednje vsem vozliščem lihega cikla, potrebuje četrto barvo; primer 3 kaže, da je $\chi = 4$.« -/
theorem kviz_kolo (S : Set V) (v x : V) (hv : ∀ w ∈ S, G.Adj v w) (hx : x ∈ S) (c : (G.induce S).Walk ⟨x, hx⟩ ⟨x, hx⟩)
    (hc : Odd c.length) : 4 ≤ G.chromaticNumber ∧ Z.chromaticNumber = 4 := by
  refine ⟨le_trans ?_ (primer3_formula G S v hv).2, primer3.1⟩
  calc (4 : ℕ∞) = 3 + 1 := by norm_num
    _ ≤ _ := by gcongr; exact c.three_le_chromaticNumber_of_odd_loop hc

example := kviz_kolo Z {v | v.val < 5} 5 0 (by simp only [Set.mem_ofPred_eq]; decide) (by simp)
  (.cons (show (Z.induce {v | v.val < 5}).Adj ⟨0, by simp⟩ ⟨1, by simp⟩ from by simp only [comap_adj]; decide)
  (.cons (show (Z.induce {v | v.val < 5}).Adj ⟨1, by simp⟩ ⟨2, by simp⟩ from by simp only [comap_adj]; decide)
  (.cons (show (Z.induce {v | v.val < 5}).Adj ⟨2, by simp⟩ ⟨3, by simp⟩ from by simp only [comap_adj]; decide)
  (.cons (show (Z.induce {v | v.val < 5}).Adj ⟨3, by simp⟩ ⟨4, by simp⟩ from by simp only [comap_adj]; decide)
  (.cons (show (Z.induce {v | v.val < 5}).Adj ⟨4, by simp⟩ ⟨0, by simp⟩ from by simp only [comap_adj]; decide) .nil))))) (by simp; decide)

/-- Kviz 3: C₅ in sodi cikli.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-c5
besedilo: »$C_5$ je lih cikel in zahteva $3$ barve; le sodi cikli zadoščajo z dvema.« -/
theorem kviz_c5 (n : ℕ) (hn : 2 ≤ n) (he : Even n) : Odd 5 ∧ (cycleGraph 5).chromaticNumber = 3 ∧
    (cycleGraph n).chromaticNumber = 2 :=
  ⟨by decide, chromaticNumber_cycleGraph_of_odd 5 (by norm_num) (by decide), chromaticNumber_cycleGraph_of_even n hn he⟩

example := kviz_c5 4 (by norm_num) (by decide)

/-- Kviz 3: Kᵣ da χ ≥ r, obrat ne velja (Z ima χ ≥ 4 brez K₄).
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-obrat
besedilo: »$K_r$ v grafu da spodnjo mejo $\chi \ge r$, obrat pa ne velja. Cikel potrebuje $3$ barve, skupni sosed četrto.« -/
theorem kviz_obrat : (∀ (r : ℕ) (S : Finset V), G.IsClique S → S.card = r → (r : ℕ∞) ≤ G.chromaticNumber) ∧
    (4 ≤ Z.chromaticNumber ∧ Z.CliqueFree 4) ∧ (cycleGraph 5).chromaticNumber = 3 :=
  ⟨(spodnja_meja G).1, ⟨primer3_spodnja.2, primer3_brez_k4.1⟩, chromaticNumber_cycleGraph_of_odd 5 (by norm_num) (by decide)⟩

example := (kviz_obrat C3).1 1 {0} (by simp) (by decide)

/-- Kviz 4: C₅ ima Eulerjev obhod, K₄ nima niti Eulerjevega sprehoda.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-c5-k4
besedilo: »V $C_5$ so vse stopnje $2$, zato je Eulerjev; $K_4$ ima štiri liha vozlišča, sprehod dovoli največ dve.« -/
theorem kviz_c5_k4 : (∀ v, (cycleGraph 5).degree v = 2) ∧ (∃ v, ∃ p : (cycleGraph 5).Walk v v, p.IsEulerian) ∧
    (univ.filter fun v => Odd ((⊤ : SimpleGraph (Fin 4)).degree v)).card = 4 ∧
    (¬ ∃ u v, ∃ p : (⊤ : SimpleGraph (Fin 4)).Walk u v, p.IsEulerian) ∧
    ∀ (u v : V) (p : G.Walk u v), p.IsEulerian → (univ.filter fun v => Odd (G.degree v)).card ≤ 2 := by
  have h4 : (univ.filter fun v => Odd ((⊤ : SimpleGraph (Fin 4)).degree v)).card = 4 := by simp; decide
  refine ⟨fun v => cycleGraph_degree_three_le, (napaka_euler_hamilton 2).2.2.2, h4, fun ⟨u, v, p, hp⟩ => ?_, fun u v p hp => ?_⟩
  · have := hp.card_filter_odd_degree rfl
    omega
  · have := hp.card_filter_odd_degree rfl
    omega

example := (kviz_c5_k4 T).2.2.2.2 1 3 _ primer2_sprehod.choose_spec.2.1

/-- Kviz 5: trije termini zadoščajo in so potrebni.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-termini
besedilo: »$\chi(C_5) = 3$: lih cikel ni dvodelen, barvanje $1, 2, 1, 2, 3$ pa pokaže, da tri zadoščajo.« -/
theorem kviz_termini : (cycleGraph 5).chromaticNumber = 3 ∧ ¬ (cycleGraph 5).IsBipartite ∧
    ∀ u v : Fin 5, (cycleGraph 5).Adj u v → ![1, 2, 1, 2, 3] u ≠ ![1, 2, 1, 2, 3] v := by
  have h : (cycleGraph 5).chromaticNumber = 3 := chromaticNumber_cycleGraph_of_odd 5 (by norm_num) (by decide)
  refine ⟨h, fun hb => ?_, by decide +kernel⟩
  have := chromaticNumber_le_two_iff_isBipartite.mpr hb
  rw [h] at this
  exact absurd this (by decide)

example := kviz_termini.2.2 0 1 (by simp [cycleGraph_adj'])

/-- Kviz 5: v C₅ nobeno vozlišče ni sosed vseh ostalih; tri barve zadoščajo.
trditev: UNI-ULFMF-DISKRETNA1/grafi#kviz-pet
besedilo: »Graf nima vozlišča, ki bi bilo sosed vseh ostalih; tri barve zadoščajo, npr. $1, 2, 1, 2, 3$.« -/
theorem kviz_pet : (cycleGraph 5).Colorable 3 ∧ ∀ v : Fin 5, ∃ u, u ≠ v ∧ ¬ (cycleGraph 5).Adj u v :=
  ⟨chromaticNumber_le_iff_colorable.mp kviz_termini.1.le, by decide +kernel⟩

end Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.Grafi
