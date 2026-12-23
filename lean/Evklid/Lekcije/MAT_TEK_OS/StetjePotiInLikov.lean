/-
vir: content/lessons/MAT-TEK-OS/stetje-poti-in-likov.md
sha256: 125ac1c6973cb2546b7b0aba8a6e1e1a1d9ec1cce101c4ebf4663ee8a9761739
Model: najkrajša pot z m koraki desno in n koraki gor je beseda (seznam) iz črk D in G z m črkami D in n črkami G (med
vsemi sprehodi po mreži v štirih smereh so to natanko najkrajši, `najkrajsa_pot`); pot gre
skozi točko (a, b), če ima kakšen začetek poti a črk D in b črk G. `mimo Z m n` so poti do vozlišča (m, n), ki se izognejo
zaprtim vozliščem iz Z. Pravokotnik v mreži a × b je izbira dveh navpičnih črt l < r izmed 0, …, a in dveh vodoravnih s < t
izmed 0, …, b. Pahljača: p različnih premic x = kᵢ·y skozi vrh (0, 0) in q različnih vzporednic y = cⱼ (cⱼ ≠ 0); trikotnik
so tri premice, ki se paroma sekajo v treh različnih točkah.
Ni v Leanu: zgodbe (bolnišnica, robot, vratarji), risbi (številke v vozliščih so dokazane), simulacija, nasveti (»poišči, kaj
lik natanko določa«); vprašanje kviza o Luki (odgovori so dokazani). Pri pahljači so premice, na sliki pa daljice; da vse
vzporednice sekajo vse črte skozi vrh znotraj rute, je podatek naloge.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.StetjePotiInLikov

open Finset

/-! ## Poti kot besede -/

/-- Korak desno. -/
abbrev D : Bool := false

/-- Korak gor. -/
abbrev G : Bool := true

/-- Vse besede dolžine l iz črk D in G. -/
def besede : ℕ → Finset (List Bool)
  | 0 => {[]}
  | l + 1 => (besede l).image (· ++ [D]) ∪ (besede l).image (· ++ [G])

/-- `besede l` so natanko besede dolžine l.
pomozno -/
theorem mem_besede (l : ℕ) (w : List Bool) : w ∈ besede l ↔ w.length = l := by
  induction l generalizing w with
  | zero => simp [besede]
  | succ l ih =>
    simp only [besede, mem_union, mem_image, ih]
    constructor
    · rintro (⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩) <;> simp [hu]
    · intro h
      rcases List.eq_nil_or_concat w with rfl | ⟨u, d, rfl⟩
      · simp at h
      · simp only [List.concat_eq_append, List.length_append, List.length_singleton, Nat.add_right_cancel_iff] at h ⊢
        cases d
        · exact Or.inl ⟨u, h, rfl⟩
        · exact Or.inr ⟨u, h, rfl⟩

/-- Najkrajše poti z m koraki desno in n koraki gor. -/
def poti (m n : ℕ) : Finset (List Bool) :=
  (besede (m + n)).filter fun w => w.count D = m ∧ w.count G = n

/-- Črk D in G je skupaj toliko, kolikor je beseda dolga.
pomozno -/
theorem dolzina_besede (w : List Bool) : w.count D + w.count G = w.length := List.count_false_add_count_true w

/-- Poti so natanko besede z m črkami D in n črkami G.
pomozno -/
theorem mem_poti (m n : ℕ) (w : List Bool) : w ∈ poti m n ↔ w.count D = m ∧ w.count G = n := by
  have := dolzina_besede w
  simp only [poti, mem_filter, mem_besede]
  constructor
  · exact fun h => h.2
  · intro h; exact ⟨by rw [← this, h.1, h.2], h⟩

/-- Korak kot premik po mreži: D = (1, 0), G = (0, 1).
pomozno -/
def premik (b : Bool) : ℤ × ℤ := if b then (0, 1) else (1, 0)

/-- Sprehod po mreži je zaporedje korakov v katero koli od štirih smeri. Od (0, 0) do (m, n) ima vsaj m + n korakov; ima jih
natanko m + n (je najkrajši) natanko tedaj, ko ga opiše beseda iz m črk D in n črk G, in ta beseda je ena sama.
pomozno -/
theorem najkrajsa_pot (m n : ℕ) (w : List (ℤ × ℤ)) (hw : ∀ s ∈ w, s = (1, 0) ∨ s = (-1, 0) ∨ s = (0, 1) ∨ s = (0, -1))
    (hs : w.sum = ((m : ℤ), (n : ℤ))) :
    m + n ≤ w.length ∧ (w.length = m + n ↔ ∃! u, u ∈ poti m n ∧ u.map premik = w) := by
  have key : ∀ w : List (ℤ × ℤ), (∀ s ∈ w, s = (1, 0) ∨ s = (-1, 0) ∨ s = (0, 1) ∨ s = (0, -1)) →
      w.sum.1 + w.sum.2 ≤ w.length ∧ (w.sum.1 + w.sum.2 = w.length → ∃ u : List Bool, u.map premik = w) := by
    intro w
    induction w with
    | nil => intro _; exact ⟨by simp, fun _ => ⟨[], rfl⟩⟩
    | cons s w ih =>
      intro h
      obtain ⟨i1, i2⟩ := ih fun x hx => h x (List.mem_cons_of_mem _ hx)
      simp only [List.sum_cons, Prod.fst_add, Prod.snd_add, List.length_cons]
      push_cast
      rcases h s List.mem_cons_self with rfl | rfl | rfl | rfl
      · refine ⟨by dsimp only; omega, fun e => ?_⟩
        obtain ⟨u, rfl⟩ := i2 (by dsimp only at e; omega)
        exact ⟨D :: u, by simp [premik]⟩
      · exact ⟨by dsimp only; omega, fun e => by dsimp only at e; omega⟩
      · refine ⟨by dsimp only; omega, fun e => ?_⟩
        obtain ⟨u, rfl⟩ := i2 (by dsimp only at e; omega)
        exact ⟨G :: u, by simp [premik]⟩
      · exact ⟨by dsimp only; omega, fun e => by dsimp only at e; omega⟩
  have vs : ∀ u : List Bool, (u.map premik).sum = ((u.count D : ℤ), (u.count G : ℤ)) := by
    intro u
    induction u with
    | nil => simp; rfl
    | cons b u ih => cases b <;> simp [ih, premik, add_comm]
  have inj : Function.Injective premik := by intro a b; cases a <;> cases b <;> simp [premik]
  obtain ⟨k1, k2⟩ := key w hw
  rw [hs] at k1 k2
  dsimp only at k1 k2
  refine ⟨by omega, fun h => ?_, ?_⟩
  · obtain ⟨u, hu⟩ := k2 (by omega)
    have e := vs u
    rw [hu, hs, Prod.mk.injEq] at e
    exact ⟨u, ⟨(mem_poti m n u).2 ⟨by omega, by omega⟩, hu⟩, fun v hv => List.map_injective_iff.2 inj (hv.2.trans hu.symm)⟩
  · rintro ⟨u, ⟨hu, rfl⟩, _⟩
    have := dolzina_besede u
    rw [mem_poti] at hu
    rw [List.length_map]; omega

example := najkrajsa_pot 2 1 [(1, 0), (0, 1), (1, 0)] (by simp) (by simp)

/-- Poti do (m, n), ki ne gredo skozi nobeno vozlišče iz Z. -/
def mimo (Z : Finset (ℕ × ℕ)) (m n : ℕ) : Finset (List Bool) :=
  (poti m n).filter fun w => ∀ u ∈ w.inits, (u.count D, u.count G) ∉ Z

/-- Poti do (m, n), ki gredo skozi vozlišče (a, b). -/
def skozi (a b m n : ℕ) : Finset (List Bool) :=
  (poti m n).filter fun w => ∃ u ∈ w.inits, u.count D = a ∧ u.count G = b

/-- Pomožno: opis poti mimo zaprtih vozlišč.
pomozno -/
theorem mem_mimo (Z : Finset (ℕ × ℕ)) (m n : ℕ) (w : List Bool) : w ∈ mimo Z m n ↔
    (w.count D = m ∧ w.count G = n) ∧ ∀ u, u <+: w → (u.count D, u.count G) ∉ Z := by
  simp [mimo, mem_poti]

/-- Pravilo vozlišč (splošno, z zaprtimi vozlišči Z): v odprto vozlišče pridemo z zadnjim korakom z leve ali od spodaj,
skupini se ne prekrivata, zato je število vsota levega in spodnjega; v zaprto vozlišče ne vodi nobena pot.
pomozno -/
theorem pravilo_vozlisc (Z : Finset (ℕ × ℕ)) (m n : ℕ) :
    ((m + 1, n + 1) ∉ Z → #(mimo Z (m + 1) (n + 1)) = #(mimo Z m (n + 1)) + #(mimo Z (m + 1) n)) ∧
    ((m, n) ∈ Z → #(mimo Z m n) = 0) := by
  constructor
  · intro hZ
    have h : mimo Z (m + 1) (n + 1) = (mimo Z m (n + 1)).image (· ++ [D]) ∪ (mimo Z (m + 1) n).image (· ++ [G]) := by
      ext w
      simp only [mem_union, mem_image, mem_mimo]
      rcases List.eq_nil_or_concat w with rfl | ⟨u, d, rfl⟩
      · simp
      · simp only [List.concat_eq_append, List.prefix_concat_iff]
        cases d
        · constructor
          · rintro ⟨h1, h2⟩
            refine Or.inl ⟨u, ⟨by simpa using h1, fun v hv => h2 v (Or.inr hv)⟩, rfl⟩
          · rintro (⟨v, ⟨h1, h2⟩, h3⟩ | ⟨v, _, h3⟩)
            · obtain rfl := (List.append_left_injective [D]) h3
              refine ⟨by simpa using h1, ?_⟩
              rintro x (rfl | hx)
              · simpa [h1.1, h1.2] using hZ
              · exact h2 x hx
            · have := congrArg List.getLast? h3; simp at this
        · constructor
          · rintro ⟨h1, h2⟩
            refine Or.inr ⟨u, ⟨by simpa using h1, fun v hv => h2 v (Or.inr hv)⟩, rfl⟩
          · rintro (⟨v, _, h3⟩ | ⟨v, ⟨h1, h2⟩, h3⟩)
            · have := congrArg List.getLast? h3; simp at this
            · obtain rfl := (List.append_left_injective [G]) h3
              refine ⟨by simpa using h1, ?_⟩
              rintro x (rfl | hx)
              · simpa [h1.1, h1.2] using hZ
              · exact h2 x hx
    rw [h, card_union_of_disjoint, card_image_of_injective _ (List.append_left_injective [D]),
      card_image_of_injective _ (List.append_left_injective [G])]
    rw [disjoint_left]
    intro w h1 h2
    obtain ⟨u, -, rfl⟩ := mem_image.mp h1
    obtain ⟨v, -, h3⟩ := mem_image.mp h2
    have := congrArg List.getLast? h3
    simp at this
  · intro hZ
    rw [card_eq_zero, eq_empty_iff_forall_notMem]
    intro w hw
    rw [mem_mimo] at hw
    have := hw.2 w List.prefix_rfl
    rw [hw.1.1, hw.1.2] at this
    exact this hZ

/-- Pomožno: brez zaprtih vozlišč so to vse poti.
pomozno -/
theorem mimo_nic (m n : ℕ) : mimo ∅ m n = poti m n := by
  ext w; simp [mem_mimo, mem_poti]

/-- Pomožno: število najkrajših poti je (m + n) nad n.
pomozno -/
theorem st_poti (m n : ℕ) : #(poti m n) = (m + n).choose n := by
  induction m generalizing n with
  | zero =>
    have : poti 0 n = {List.replicate n G} := by
      ext w
      rw [mem_poti, mem_singleton, List.eq_replicate_iff]
      have h := dolzina_besede w
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨by omega, fun b hb => ?_⟩
        cases b
        · exact absurd (List.count_pos_iff.mpr hb) (by change ¬ 0 < w.count D; omega)
        · rfl
      · rintro ⟨h1, h2⟩
        have : w.count D = 0 := List.count_eq_zero.mpr fun h => by simpa using h2 _ h
        exact ⟨this, by omega⟩
    simp [this]
  | succ m ihm =>
    induction n with
    | zero =>
      have : poti (m + 1) 0 = {List.replicate (m + 1) D} := by
        ext w
        rw [mem_poti, mem_singleton, List.eq_replicate_iff]
        have h := dolzina_besede w
        constructor
        · rintro ⟨h1, h2⟩
          refine ⟨by omega, fun b hb => ?_⟩
          cases b
          · rfl
          · exact absurd (List.count_pos_iff.mpr hb) (by change ¬ 0 < w.count G; omega)
        · rintro ⟨h1, h2⟩
          have : w.count G = 0 := List.count_eq_zero.mpr fun h => by simpa using h2 _ h
          exact ⟨by omega, this⟩
      simp [this]
    | succ n ihn =>
      have h := (pravilo_vozlisc ∅ m n).1 (by simp)
      rw [mimo_nic, mimo_nic, mimo_nic, ihm, ihn] at h
      rw [h, show m + 1 + (n + 1) = (m + n + 1) + 1 by ring, Nat.choose_succ_succ,
        show m + (n + 1) = m + n + 1 by ring, show m + 1 + n = m + n + 1 by ring, add_comm]

/-- Pomožno (splošno): poti skozi (a, b) do (a + m, b + n) je (poti do točke) · (poti od točke).
pomozno -/
theorem st_skozi (a b m n : ℕ) : #(skozi a b (a + m) (b + n)) = #(poti a b) * #(poti m n) := by
  have h : skozi a b (a + m) (b + n) = (poti a b ×ˢ poti m n).image fun p => p.1 ++ p.2 := by
    ext w
    simp only [skozi, mem_filter, mem_poti, mem_image, mem_product, Prod.exists, List.mem_inits]
    constructor
    · rintro ⟨⟨h1, h2⟩, u, ⟨v, rfl⟩, h3, h4⟩
      simp only [List.count_append] at h1 h2
      exact ⟨u, v, ⟨⟨h3, h4⟩, by omega, by omega⟩, rfl⟩
    · rintro ⟨u, v, ⟨⟨h1, h2⟩, h3, h4⟩, rfl⟩
      exact ⟨by simp only [List.count_append]; omega, u, List.prefix_append u v, h1, h2⟩
  rw [h, card_image_of_injOn, card_product]
  rintro ⟨u, v⟩ h1 ⟨u', v'⟩ h2 h3
  simp only [coe_product, Set.mem_prod, mem_coe, mem_poti] at h1 h2
  have e := dolzina_besede u
  have e' := dolzina_besede u'
  obtain ⟨rfl, rfl⟩ := List.append_inj (show u ++ v = u' ++ v' from h3) (by omega)
  rfl

/-- Pomožno: poti mimo (a, b) je toliko kot vseh minus tistih skozi (a, b).
pomozno -/
theorem st_mimo (a b m n : ℕ) : #(mimo {(a, b)} m n) = #(poti m n) - #(skozi a b m n) := by
  have h := card_filter_add_card_filter_not (s := poti m n) (fun w => ∃ u ∈ w.inits, u.count D = a ∧ u.count G = b)
  have e : mimo {(a, b)} m n = (poti m n).filter fun w => ¬ ∃ u ∈ w.inits, u.count D = a ∧ u.count G = b := by
    ext w; simp [mimo]
  rw [e, skozi]; omega

/-! ## Razlaga -/

/-- Razlaga 2: vsaka pot s 4 D in 3 G ima 7 črk (npr. DDGDGGD) in vsaka taka beseda je ena pot.
trditev: MAT-TEK-OS/stetje-poti-in-likov#pot-kot-beseda
besedilo: »Vsaka najkrajša pot je potem beseda iz $7$ črk: $4$ črke D in $3$ črke G, na primer DDGDGGD. Velja tudi obratno: vsaka taka beseda opiše natanko eno pot.« -/
theorem pot_kot_beseda : (∀ w, w ∈ poti 4 3 ↔ w.length = 7 ∧ w.count D = 4 ∧ w.count G = 3) ∧
    [D, D, G, D, G, G, D] ∈ poti 4 3 := by
  refine ⟨fun w => ?_, by rw [mem_poti]; decide⟩
  have := dolzina_besede w
  rw [mem_poti]; omega

/-- Razlaga 2: 7 nad 3 = (7 · 6 · 5)/(3 · 2 · 1) = 35 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#sedem-nad-tri
besedilo: »$$\binom{7}{3} = \frac{7 \cdot 6 \cdot 5}{3 \cdot 2 \cdot 1} = 35$$« -/
theorem sedem_nad_tri : #(poti 4 3) = Nat.choose 7 3 ∧ Nat.choose 7 3 = 7 * 6 * 5 / (3 * 2 * 1) ∧
    7 * 6 * 5 / (3 * 2 * 1) = 35 := ⟨st_poti 4 3, rfl, rfl⟩

/-- Razlaga 2: z m koraki desno in n koraki gor je (m + n) nad n poti, enako (m + n) nad m.
trditev: MAT-TEK-OS/stetje-poti-in-likov#splosna-formula
besedilo: »Splošno: če gremo $m$ korakov desno in $n$ korakov gor, je najkrajših poti $\binom{m+n}{n}$. Enako dobimo z $\binom{m+n}{m}$« -/
theorem splosna_formula (m n : ℕ) : #(poti m n) = (m + n).choose n ∧ (m + n).choose n = (m + n).choose m :=
  ⟨st_poti m n, (Nat.choose_symm_add).symm⟩

/-- Razlaga 2 (premisli): v mreži 2 × 2 je 6 poti, naštetih; 2 · 2 = 4 bi dve izpustilo.
trditev: MAT-TEK-OS/stetje-poti-in-likov#dva-krat-dva
besedilo: »$\binom{4}{2} = 6$: DDGG, DGDG, DGGD, GDDG, GDGD, GGDD. Množenje $2 \cdot 2 = 4$ bi dve poti izpustilo.« -/
theorem dva_krat_dva : Nat.choose 4 2 = 6 ∧ #(poti 2 2) = 6 ∧
    poti 2 2 = {[D, D, G, G], [D, G, D, G], [D, G, G, D], [G, D, D, G], [G, D, G, D], [G, G, D, D]} ∧
    2 * 2 = 4 ∧ 6 - 4 = 2 := by decide +kernel

/-- Razlaga 3: število v vozlišču je vsota števila levo in števila spodaj.
trditev: MAT-TEK-OS/stetje-poti-in-likov#vsota-v-vozliscu
besedilo: »Ti dve skupini poti se ne prekrivata, zato po pravilu vsote seštejemo število levo in število spodaj.« -/
theorem vsota_v_vozliscu (m n : ℕ) : #(poti (m + 1) (n + 1)) = #(poti m (n + 1)) + #(poti (m + 1) n) := by
  have h := (pravilo_vozlisc ∅ m n).1 (by simp)
  rwa [mimo_nic, mimo_nic, mimo_nic] at h

/-- Razlaga 3: na spodnjem in levem robu je povsod 1.
trditev: MAT-TEK-OS/stetje-poti-in-likov#rob
besedilo: »Na spodnjem in levem robu je povsod $1$, saj tja vodi ena sama ravna pot.« -/
theorem rob (k : ℕ) : #(poti k 0) = 1 ∧ #(poti 0 k) = 1 := by simp [st_poti]

/-- Rob z zaprtimi vozlišči: 1, dokler ne pridemo do zaprtega, od tam naprej 0.
pomozno -/
theorem rob_zaprto (Z : Finset (ℕ × ℕ)) (k : ℕ) :
    #(mimo Z k 0) = (if ∀ i ≤ k, (i, 0) ∉ Z then 1 else 0) ∧
    #(mimo Z 0 k) = (if ∀ i ≤ k, (0, i) ∉ Z then 1 else 0) := by
  have h1 : poti k 0 = {List.replicate k D} := by
    ext w; rw [mem_poti, mem_singleton, List.eq_replicate_iff]
    have := dolzina_besede w
    constructor
    · rintro ⟨a, b⟩
      exact ⟨by omega, fun x hx => by cases x <;> simp_all [List.count_eq_zero]⟩
    · rintro ⟨a, b⟩
      have : w = List.replicate k D := List.eq_replicate_iff.2 ⟨a, b⟩
      subst this; simp [List.count_replicate]
  have h2 : poti 0 k = {List.replicate k G} := by
    ext w; rw [mem_poti, mem_singleton, List.eq_replicate_iff]
    have := dolzina_besede w
    constructor
    · rintro ⟨a, b⟩
      exact ⟨by omega, fun x hx => by cases x <;> simp_all [List.count_eq_zero]⟩
    · rintro ⟨a, b⟩
      have : w = List.replicate k G := List.eq_replicate_iff.2 ⟨a, b⟩
      subst this; simp [List.count_replicate]
  have pre : ∀ (x : Bool) (P : List Bool → Prop), (∀ u ∈ (List.replicate k x).inits, P u) ↔ ∀ i ≤ k, P (List.replicate i x) := by
    intro x P
    simp only [List.mem_inits]
    constructor
    · intro h i hi
      exact h _ ⟨List.replicate (k - i) x, by rw [List.replicate_append_replicate]; congr 1; omega⟩
    · rintro h u ⟨t, ht⟩
      have hl := congrArg List.length ht
      simp only [List.length_append, List.length_replicate] at hl
      have : u = List.replicate u.length x := List.eq_replicate_iff.2 ⟨rfl, fun b hb =>
        List.eq_of_mem_replicate (ht ▸ List.mem_append_left t hb)⟩
      rw [this]; exact h _ (by omega)
  constructor
  · have e := pre D fun u => (u.count D, u.count G) ∉ Z
    simp only [List.count_replicate] at e
    rw [mimo, h1, filter_singleton]
    by_cases c : ∀ i ≤ k, (i, 0) ∉ Z
    · rw [ite_eq_left (e.2 (by simpa using c)), ite_eq_left c, card_singleton]
    · rw [ite_eq_right (fun hc => c (by simpa using e.1 hc)), ite_eq_right c, card_empty]
  · have e := pre G fun u => (u.count D, u.count G) ∉ Z
    simp only [List.count_replicate] at e
    rw [mimo, h2, filter_singleton]
    by_cases c : ∀ i ≤ k, (0, i) ∉ Z
    · rw [ite_eq_left (e.2 (by simpa using c)), ite_eq_left c, card_singleton]
    · rw [ite_eq_right (fun hc => c (by simpa using e.1 hc)), ite_eq_right c, card_empty]

example := (rob_zaprto {(2, 0)} 3).1

/-- Razlaga 3: zaprto vozlišče dobi 0, v odprtih seštevamo naprej.
trditev: MAT-TEK-OS/stetje-poti-in-likov#zaprto-vozlisce
besedilo: »Če je kakšno vozlišče zaprto, vanj vpišemo $0$ in seštevamo naprej.« -/
theorem zaprto_vozlisce (Z : Finset (ℕ × ℕ)) (m n : ℕ) : ((m, n) ∈ Z → #(mimo Z m n) = 0) ∧
    ((m + 1, n + 1) ∉ Z → #(mimo Z (m + 1) (n + 1)) = #(mimo Z m (n + 1)) + #(mimo Z (m + 1) n)) :=
  ⟨(pravilo_vozlisc Z m n).2, (pravilo_vozlisc Z m n).1⟩

example := (zaprto_vozlisce {(2, 1)} 2 1).1 (by decide)
example := (zaprto_vozlisce {(2, 1)} 2 1).2 (by decide)

/-! ## Pravokotniki -/

/-- Pari črt x < y izmed črt 0, …, n − 1. -/
def pari (n : ℕ) : Finset (ℕ × ℕ) := (range n ×ˢ range n).filter fun p => p.1 < p.2

/-- Pomožno: parov črt je n nad 2.
pomozno -/
theorem st_parov (n : ℕ) : #(pari n) = n.choose 2 := by
  have h : #(pari n) = #((range n).sigma fun j => range j) := by
    refine card_bij' (fun p _ => ⟨p.2, p.1⟩) (fun s _ => (s.2, s.1)) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [pari, mem_filter, mem_product, mem_range, mem_sigma] at hp ⊢; omega
    · intro s hs
      simp only [pari, mem_filter, mem_product, mem_range, mem_sigma] at hs ⊢; omega
    · intro p _; rfl
    · intro s _; rfl
  rw [h, card_sigma]
  simp only [card_range]
  rw [sum_range_id, Nat.choose_two_right]

/-- Pravokotniki v mreži z a stolpci in b vrsticami: (par navpičnih črt, par vodoravnih črt). -/
def pravokotniki (a b : ℕ) : Finset ((ℕ × ℕ) × (ℕ × ℕ)) := pari (a + 1) ×ˢ pari (b + 1)

/-- Celice pravokotnika. -/
def celice (p : (ℕ × ℕ) × (ℕ × ℕ)) : Finset (ℕ × ℕ) := Ico p.1.1 p.1.2 ×ˢ Ico p.2.1 p.2.2

/-- Pomožno: pravokotnikov je (a + 1 nad 2) · (b + 1 nad 2).
pomozno -/
theorem st_pravokotnikov (a b : ℕ) : #(pravokotniki a b) = (a + 1).choose 2 * (b + 1).choose 2 := by
  rw [pravokotniki, card_product, st_parov, st_parov]

/-- Razlaga 5: različni izbiri črt dasta različna pravokotnika (različni množici celic), pravokotnikov je zato toliko, kolikor
je izbir: (a + 1 nad 2) · (b + 1 nad 2).
trditev: MAT-TEK-OS/stetje-poti-in-likov#crte-dolocajo
besedilo: »Velja tudi obratno: vsaka izbira dveh navpičnih in dveh vodoravnih črt da natanko en pravokotnik.« -/
theorem crte_dolocajo (a b : ℕ) : Set.InjOn celice (pravokotniki a b) ∧
    #((pravokotniki a b).image celice) = (a + 1).choose 2 * (b + 1).choose 2 := by
  have h : Set.InjOn celice (pravokotniki a b) := by
    rintro ⟨⟨l, r⟩, s, t⟩ h1 ⟨⟨l', r'⟩, s', t'⟩ h2 h3
    simp only [pravokotniki, pari, coe_product, Set.mem_prod, mem_coe, mem_filter] at h1 h2
    have key : ∀ x y, (l ≤ x ∧ x < r) ∧ (s ≤ y ∧ y < t) ↔ (l' ≤ x ∧ x < r') ∧ (s' ≤ y ∧ y < t') := by
      intro x y
      simpa [celice] using Finset.ext_iff.mp h3 (x, y)
    have k1 := (key l s).mp (by omega)
    have k2 := (key (r - 1) (t - 1)).mp (by omega)
    have k3 := (key l' s').mpr (by omega)
    have k4 := (key (r' - 1) (t' - 1)).mpr (by omega)
    simp only [Prod.mk.injEq]; omega
  exact ⟨h, by rw [card_image_of_injOn h, st_pravokotnikov]⟩

/-- Primer 1 (formula): N = (a + 1 nad 2) · (b + 1 nad 2).
trditev: MAT-TEK-OS/stetje-poti-in-likov#pravokotniki-formula
besedilo: »$N = \binom{a+1}{2} \cdot \binom{b+1}{2}$« -/
theorem pravokotniki_formula (a b : ℕ) : #(pravokotniki a b) = (a + 1).choose 2 * (b + 1).choose 2 :=
  st_pravokotnikov a b

/-- Primer 1, korak 1: 4 navpične in 3 vodoravne črte.
trditev: MAT-TEK-OS/stetje-poti-in-likov#omot-crte
besedilo: »Navpičnih črt (robov in zarez) je $3 + 1 = 4$, vodoravnih $2 + 1 = 3$.« -/
theorem omot_crte : #(range (3 + 1)) = 4 ∧ 3 + 1 = 4 ∧ #(range (2 + 1)) = 3 ∧ 2 + 1 = 3 := by decide

/-- Primer 1, korak 2: 4 nad 2 = 6.
trditev: MAT-TEK-OS/stetje-poti-in-likov#omot-navpicni
besedilo: »Dve navpični črti izberemo na $\binom{4}{2} = 6$ načinov.« -/
theorem omot_navpicni : #(pari 4) = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 := by decide

/-- Primer 1, korak 3: 3 nad 2 = 3.
trditev: MAT-TEK-OS/stetje-poti-in-likov#omot-vodoravni
besedilo: »Dve vodoravni črti izberemo na $\binom{3}{2} = 3$ načine.« -/
theorem omot_vodoravni : #(pari 3) = Nat.choose 3 2 ∧ Nat.choose 3 2 = 3 := by decide

/-- Primer 1, korak 4: N = 6 · 3 = 18.
trditev: MAT-TEK-OS/stetje-poti-in-likov#omot-18
besedilo: »Izbiri sta neodvisni, zato $N = 6 \cdot 3 = 18$.« -/
theorem omot_18 : #(pravokotniki 3 2) = #(pari 4) * #(pari 3) ∧ #(pravokotniki 3 2) = 6 * 3 ∧ 6 * 3 = 18 :=
  ⟨card_product _ _, st_pravokotnikov 3 2, rfl⟩

/-- Število pravokotnikov s širino s in višino v v mreži a × b. -/
def velikost (a b s v : ℕ) : ℕ :=
  #((pravokotniki a b).filter fun p => p.1.2 = p.1.1 + s ∧ p.2.2 = p.2.1 + v)

/-- Primer 1, korak 5: po velikostih 1×1: 6, 2×1: 4, 3×1: 2, 1×2: 3, 2×2: 2, cel omot 3×2: 1; skupaj 18.
trditev: MAT-TEK-OS/stetje-poti-in-likov#omot-po-velikostih
besedilo: »kosov z $1$ celico je $6$, vodoravnih z $2$ celicama $4$, s $3$ celicami $2$, navpičnih z $2$ celicama $3$, kvadratov $2 \times 2$ sta $2$, cel omot je $1$. Skupaj $6 + 4 + 2 + 3 + 2 + 1 = 18$.« -/
theorem omot_po_velikostih : velikost 3 2 1 1 = 6 ∧ velikost 3 2 2 1 = 4 ∧ velikost 3 2 3 1 = 2 ∧
    velikost 3 2 1 2 = 3 ∧ velikost 3 2 2 2 = 2 ∧ velikost 3 2 3 2 = 1 ∧ 6 + 4 + 2 + 3 + 2 + 1 = 18 ∧
    #(pravokotniki 3 2) = 18 := by decide +kernel

/-! ## Primer 2: moker hodnik -/

/-- Primer 2 (formula): poti mimo X = vse poti − (do X) · (od X); X je a desno in b gor, od X do B je še c desno in d gor.
trditev: MAT-TEK-OS/stetje-poti-in-likov#mimo-formula
besedilo: »$N = \binom{m+n}{n} - N_{A \to X} \cdot N_{X \to B}$« -/
theorem mimo_formula (a b c d : ℕ) : #(mimo {(a, b)} (a + c) (b + d)) =
    ((a + c) + (b + d)).choose (b + d) - #(poti a b) * #(poti c d) := by
  rw [st_mimo, st_poti, st_skozi]

/-- Primer 2, korak 1: vseh poti je 7 nad 3 = 35.
trditev: MAT-TEK-OS/stetje-poti-in-likov#vse-poti-35
besedilo: »Vseh najkrajših poti je $\binom{7}{3} = 35$.« -/
theorem vse_poti_35 : #(poti 4 3) = Nat.choose 7 3 ∧ Nat.choose 7 3 = 35 := ⟨st_poti 4 3, rfl⟩

/-- Primer 2, korak 2: do X vodijo 3 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#do-x
besedilo: »Od A do X gremo $2$ desno in $1$ gor: $\binom{3}{1} = 3$ poti.« -/
theorem do_x : #(poti 2 1) = Nat.choose 3 1 ∧ Nat.choose 3 1 = 3 := ⟨st_poti 2 1, rfl⟩

/-- Primer 2, korak 3: od X do B vodi 6 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#od-x
besedilo: »Od X do B ostaneta $2$ koraka desno in $2$ gor: $\binom{4}{2} = 6$ poti.« -/
theorem od_x : 4 - 2 = 2 ∧ 3 - 1 = 2 ∧ #(poti 2 2) = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 := ⟨rfl, rfl, st_poti 2 2, rfl⟩

/-- Primer 2, korak 4: skozi X vodi 3 · 6 = 18 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#skozi-x
besedilo: »Vsak začetek se ujame z vsakim nadaljevanjem, zato skozi X vodi $3 \cdot 6 = 18$ poti (produkt, ne vsota).« -/
theorem skozi_x : #(skozi 2 1 4 3) = #(poti 2 1) * #(poti 2 2) ∧ #(poti 2 1) * #(poti 2 2) = 3 * 6 ∧ 3 * 6 = 18 :=
  ⟨st_skozi 2 1 2 2, by rw [st_poti, st_poti]; rfl, rfl⟩

/-- Primer 2, korak 5: mimo X vodi 35 − 18 = 17 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#mimo-x
besedilo: »Mimo X: $35 - 18 = 17$ poti.« -/
theorem mimo_x : #(mimo {(2, 1)} 4 3) = 35 - 18 ∧ 35 - 18 = 17 :=
  ⟨by rw [st_mimo, st_poti, skozi_x.1, skozi_x.2.1]; rfl, rfl⟩

/-- Primer 2, korak 6: števila v vozliščih (vrstice od spodaj) 1, 1, 1, 1, 1; 1, 2, 0, 1, 2; 1, 3, 3, 4, 6; 1, 4, 7, 11, 17.
trditev: MAT-TEK-OS/stetje-poti-in-likov#vozlisca-zaprta
besedilo: »Preizkus s števili v vozliščih, kjer X dobi $0$:« -/
theorem vozlisca_zaprta : (List.range 4).map (fun n => (List.range 5).map fun m => #(mimo {(2, 1)} m n)) =
    [[1, 1, 1, 1, 1], [1, 2, 0, 1, 2], [1, 3, 3, 4, 6], [1, 4, 7, 11, 17]] := by decide +kernel

/-- Primer 2, odgovor (neposredno prešteto med vsemi potmi).
trditev: MAT-TEK-OS/stetje-poti-in-likov#primer-2
besedilo: »Odgovor: robotu ostane $17$ najkrajših poti.« -/
theorem primer2 : #(mimo {(2, 1)} 4 3) = 17 := by decide +kernel

/-! ## Primer 3: pahljača -/

/-- Točka (x, y) leži na črti pahljače: `inl i` je premica x = kᵢ·y skozi vrh (0, 0), `inr j` vzporednica y = cⱼ. -/
def NaCrti {p q : ℕ} (k : Fin p → ℝ) (c : Fin q → ℝ) : Fin p ⊕ Fin q → ℝ × ℝ → Prop
  | .inl i, P => P.1 = k i * P.2
  | .inr j, P => P.2 = c j

/-- Množica treh črt da trikotnik: črte se paroma sekajo v treh različnih točkah. -/
def Trikotnik {p q : ℕ} (k : Fin p → ℝ) (c : Fin q → ℝ) (s : Finset (Fin p ⊕ Fin q)) : Prop :=
  ∃ u v w, u ≠ v ∧ v ≠ w ∧ u ≠ w ∧ s = {u, v, w} ∧ ∃ A B C : ℝ × ℝ, A ≠ B ∧ B ≠ C ∧ A ≠ C ∧
    (NaCrti k c u A ∧ NaCrti k c v A) ∧ (NaCrti k c v B ∧ NaCrti k c w B) ∧ (NaCrti k c u C ∧ NaCrti k c w C)

/-- Pomožno: dve različni črti skozi vrh se sekata le v vrhu.
pomozno -/
theorem skozi_vrh {x y k k' : ℝ} (hk : k ≠ k') (h1 : x = k * y) (h2 : x = k' * y) : x = 0 ∧ y = 0 := by
  have : (k - k') * y = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · exact absurd (sub_eq_zero.mp h) hk
  · exact ⟨by rw [h1, h, mul_zero], h⟩

/-- Primer 3, korak 3 in Razlaga 6: tri črte dajo trikotnik natanko tedaj, ko sta dve skozi vrh in ena vzporednica.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kdaj-trikotnik
besedilo: »Trikotnik zato da le izbira dveh črt skozi vrh in ene vzporednice, in vsaka taka izbira da natanko enega.« -/
theorem kdaj_trikotnik {p q : ℕ} (k : Fin p → ℝ) (c : Fin q → ℝ) (hk : Function.Injective k)
    (hc : Function.Injective c) (h0 : ∀ j, c j ≠ 0) (s : Finset (Fin p ⊕ Fin q)) :
    Trikotnik k c s ↔ ∃ i i' j, i ≠ i' ∧ s = {.inl i, .inl i', .inr j} := by
  constructor
  · rintro ⟨u, v, w, huv, hvw, huw, rfl, A, B, C, hAB, hBC, hAC, ⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩
    rcases u with u | u <;> rcases v with v | v <;> rcases w with w | w <;> simp only [NaCrti] at a1 a2 b1 b2 c1 c2
    · have hA := skozi_vrh (fun e => huv (by rw [hk e])) a1 a2
      have hB := skozi_vrh (fun e => hvw (by rw [hk e])) b1 b2
      exact absurd (Prod.ext (hA.1.trans hB.1.symm) (hA.2.trans hB.2.symm)) hAB
    · exact ⟨u, v, w, fun e => huv (by rw [e]), rfl⟩
    · refine ⟨u, w, v, fun e => huw (by rw [e]), ?_⟩
      ext x; simp only [mem_insert, mem_singleton]; tauto
    · exact absurd (hc (b1.symm.trans b2)) (fun e => hvw (by rw [e]))
    · refine ⟨v, w, u, fun e => hvw (by rw [e]), ?_⟩
      ext x; simp only [mem_insert, mem_singleton]; tauto
    · exact absurd (hc (c1.symm.trans c2)) (fun e => huw (by rw [e]))
    · exact absurd (hc (a1.symm.trans a2)) (fun e => huv (by rw [e]))
    · exact absurd (hc (a1.symm.trans a2)) (fun e => huv (by rw [e]))
  · rintro ⟨i, i', j, hij, rfl⟩
    refine ⟨.inl i, .inl i', .inr j, by simpa using hij, by simp, by simp, rfl, (0, 0), (k i' * c j, c j),
      (k i * c j, c j), ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro e; exact h0 j (congrArg Prod.snd e).symm
    · intro e; exact hij (hk (mul_right_cancel₀ (h0 j) (congrArg Prod.fst e))).symm
    · intro e; exact h0 j (congrArg Prod.snd e).symm
    · simp [NaCrti]
    · simp [NaCrti]
    · simp [NaCrti]

example := (kdaj_trikotnik (p := 2) (q := 2) (fun i => (i : ℝ)) (fun j => (j : ℝ) + 1)
  (fun i j h => Fin.ext (by simpa using h)) (fun i j h => Fin.ext (by simpa using h)) (fun j => by positivity)
  {.inl 0, .inl 1, .inr 0}).2 ⟨0, 1, 0, by decide, rfl⟩

/-- Pomožno: množic {dve črti skozi vrh, ena vzporednica} je (p nad 2) · q.
pomozno -/
theorem st_trikotnikov {p q : ℕ} (k : Fin p → ℝ) (c : Fin q → ℝ) (hk : Function.Injective k)
    (hc : Function.Injective c) (h0 : ∀ j, c j ≠ 0) : {s | Trikotnik k c s}.ncard = p.choose 2 * q := by
  classical
  have h : {s | Trikotnik k c s} = (((powersetCard 2 (univ : Finset (Fin p))) ×ˢ (univ : Finset (Fin q))).image
      fun t => t.1.disjSum {t.2} : Finset (Finset (Fin p ⊕ Fin q))) := by
    ext s
    simp only [Set.mem_ofPred_eq, kdaj_trikotnik k c hk hc h0, coe_image, Set.mem_image, mem_coe, mem_product,
      mem_powersetCard, subset_univ, true_and, Finset.mem_univ, and_true, Prod.exists]
    constructor
    · rintro ⟨i, i', j, hij, rfl⟩
      refine ⟨{i, i'}, j, card_pair hij, ?_⟩
      ext x; rcases x with x | x <;> simp
    · rintro ⟨t, j, ht, rfl⟩
      obtain ⟨i, i', hij, rfl⟩ := card_eq_two.mp ht
      refine ⟨i, i', j, hij, ?_⟩
      ext x; rcases x with x | x <;> simp
  rw [h, Set.ncard_coe_finset, card_image_of_injective, card_product, card_powersetCard, card_univ, card_univ,
    Fintype.card_fin, Fintype.card_fin]
  rintro ⟨t, j⟩ ⟨t', j'⟩ e
  have e1 := congrArg toLeft e
  have e2 := congrArg toRight e
  simp only [toLeft_disjSum, toRight_disjSum, singleton_inj] at e1 e2
  rw [e1, e2]

/-- Primer 3 (formula): trikotnikov je T = (p nad 2) · q.
trditev: MAT-TEK-OS/stetje-poti-in-likov#pahljaca-formula
besedilo: »$T = \binom{p}{2} \cdot q$, kjer je $p$ število črt skozi vrh in $q$ število vzporednih črt« -/
theorem pahljaca_formula {p q : ℕ} (k : Fin p → ℝ) (c : Fin q → ℝ) (hk : Function.Injective k)
    (hc : Function.Injective c) (h0 : ∀ j, c j ≠ 0) : {s | Trikotnik k c s}.ncard = p.choose 2 * q :=
  st_trikotnikov k c hk hc h0

example := pahljaca_formula (p := 5) (q := 3) (fun i => (i : ℝ)) (fun j => (j : ℝ) + 1)
  (fun i j h => Fin.ext (by simpa using h)) (fun i j h => Fin.ext (by simpa using h)) (fun j => by positivity)

/-- Primer 3, korak 1: 3 notranje daljice in 2 stranici dajo p = 5 črt skozi vrh.
trditev: MAT-TEK-OS/stetje-poti-in-likov#ruta-p
besedilo: »Črte skozi vrh so $3$ notranje daljice in obe stranici rute ob vrhu: $p = 3 + 2 = 5$.« -/
theorem ruta_p : Fintype.card (Fin 3 ⊕ Fin 2) = 3 + 2 ∧ 3 + 2 = 5 := by simp

/-- Primer 3, korak 2: 2 narisani vzporednici in najdaljša stranica dajo q = 3.
trditev: MAT-TEK-OS/stetje-poti-in-likov#ruta-q
besedilo: »Vzporedne črte so $2$ narisani in najdaljša stranica: $q = 2 + 1 = 3$.« -/
theorem ruta_q : Fintype.card (Fin 2 ⊕ Fin 1) = 2 + 1 ∧ 2 + 1 = 3 := by simp

/-- Primer 3, korak 4: 5 nad 2 = 10 parov črt skozi vrh.
trditev: MAT-TEK-OS/stetje-poti-in-likov#ruta-pari
besedilo: »Par črt skozi vrh izberemo na $\binom{5}{2} = 10$ načinov.« -/
theorem ruta_pari : #(powersetCard 2 (univ : Finset (Fin 5))) = Nat.choose 5 2 ∧ Nat.choose 5 2 = 10 := by decide

/-- Primer 3, korak 5: 10 parov · 3 vzporednice = 30.
trditev: MAT-TEK-OS/stetje-poti-in-likov#ruta-30
besedilo: »Vsak par se ujame z vsako od treh vzporednic: $T = 10 \cdot 3 = 30$.« -/
theorem ruta_30 : #((powersetCard 2 (univ : Finset (Fin 5))) ×ˢ (univ : Finset (Fin 3))) = 10 * 3 ∧ 10 * 3 = 30 := by
  decide

/-- Primer 3, odgovor: 5 črt skozi vrh in 3 vzporednice dajo natanko 30 trikotnikov.
trditev: MAT-TEK-OS/stetje-poti-in-likov#ruta-odgovor
besedilo: »Odgovor: na ruti je $30$ trikotnikov.« -/
theorem ruta_odgovor (k : Fin 5 → ℝ) (c : Fin 3 → ℝ) (hk : Function.Injective k)
    (hc : Function.Injective c) (h0 : ∀ j, c j ≠ 0) : {s | Trikotnik k c s}.ncard = 30 :=
  st_trikotnikov k c hk hc h0

example := ruta_odgovor (fun i => (i : ℝ)) (fun j => (j : ℝ) + 1)
  (fun i j h => Fin.ext (by simpa using h)) (fun i j h => Fin.ext (by simpa using h)) (fun j => by positivity)

/-! ## Primer 4: obvezen postanek -/

/-- Primer 4 (formula): poti skozi L = (A → L) · (L → B).
trditev: MAT-TEK-OS/stetje-poti-in-likov#skozi-formula
besedilo: »$N = N_{A \to L} \cdot N_{L \to B}$« -/
theorem skozi_formula (a b c d : ℕ) : #(skozi a b (a + c) (b + d)) = #(poti a b) * #(poti c d) := st_skozi a b c d

/-- Primer 4, korak 2: od A do L vodijo 3 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#do-l
besedilo: »Od A do L: $2$ desno in $1$ gor, torej $\binom{3}{1} = 3$ poti.« -/
theorem do_l : #(poti 2 1) = Nat.choose 3 1 ∧ Nat.choose 3 1 = 3 := do_x

/-- Primer 4 (premisli): od L do B (3 desno, 2 gor) 10 poti, skozi L 3 · 10 = 30, vseh brez postanka 8 nad 3 = 56.
trditev: MAT-TEK-OS/stetje-poti-in-likov#skozi-l
besedilo: »Od L do B: $\binom{5}{2} = 10$ poti. Skozi L: $3 \cdot 10 = 30$ poti. Za primerjavo: brez postanka bi jih bilo $\binom{8}{3} = 56$.« -/
theorem skozi_l : #(poti 3 2) = Nat.choose 5 2 ∧ Nat.choose 5 2 = 10 ∧ #(skozi 2 1 5 3) = 3 * 10 ∧ 3 * 10 = 30 ∧
    #(poti 5 3) = Nat.choose 8 3 ∧ Nat.choose 8 3 = 56 :=
  ⟨st_poti 3 2, rfl, by rw [st_skozi 2 1 3 2, st_poti, st_poti]; rfl, rfl, st_poti 5 3, rfl⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 4 · 3 = 12 (ali 4 + 3 = 7) ni število poti; teh je 7 nad 3 = 35.
trditev: MAT-TEK-OS/stetje-poti-in-likov#napaka-koraki
besedilo: »Pot je beseda iz $7$ črk; izberemo mesta za G: $\binom{7}{3} = 35$.« -/
theorem napaka_koraki : 4 * 3 = 12 ∧ 4 + 3 = 7 ∧ #(poti 4 3) = Nat.choose 7 3 ∧ Nat.choose 7 3 = 35 ∧
    (∀ w ∈ poti 4 3, w.length = 7) ∧ #(poti 4 3) ≠ 12 ∧ #(poti 4 3) ≠ 7 := by
  refine ⟨rfl, rfl, st_poti 4 3, rfl, fun w hw => ((pot_kot_beseda.1 w).mp hw).1, ?_, ?_⟩ <;> rw [st_poti] <;> decide

example := napaka_koraki.2.2.2.2.1 [D, D, G, D, G, G, D] pot_kot_beseda.2

/-- Pogoste napake 2: v mreži 3 × 3 je 9 najmanjših, 14 kvadratov in 6 · 6 = 36 vseh pravokotnikov.
trditev: MAT-TEK-OS/stetje-poti-in-likov#napaka-najmanjsi
besedilo: »Tudi $14$ ni prav: to so le kvadrati. Šteti je treba izbire črt: $\binom{4}{2} \cdot \binom{4}{2} = 36$.« -/
theorem napaka_najmanjsi : velikost 3 3 1 1 = 9 ∧
    #((pravokotniki 3 3).filter fun p => p.1.2 - p.1.1 = p.2.2 - p.2.1) = 14 ∧
    #(pravokotniki 3 3) = Nat.choose 4 2 * Nat.choose 4 2 ∧ Nat.choose 4 2 * Nat.choose 4 2 = 36 :=
  ⟨by decide +kernel, by decide +kernel, st_pravokotnikov 3 3, rfl⟩

/-- Pogoste napake 3: (3 nad 2) · (2 nad 2) = 3 izbira celice; črt je v vsaki smeri za ena več kot celic (4 in 3), pravilno 18.
trditev: MAT-TEK-OS/stetje-poti-in-likov#napaka-celice
besedilo: »Kdor pri omotu $2 \times 3$ računa $\binom{3}{2} \cdot \binom{2}{2} = 3$, je izbiral stolpce in vrstice celic. Stranice ležijo na črtah, teh je v vsaki smeri za ena več kot celic.« -/
theorem napaka_celice : Nat.choose 3 2 * Nat.choose 2 2 = 3 ∧ (∀ a : ℕ, #(range (a + 1)) = #(range a) + 1) ∧
    #(pravokotniki 3 2) = 18 := ⟨rfl, fun a => by simp, st_pravokotnikov 3 2⟩

/-- Pogoste napake 4: poti skozi X ni 3 + 6 = 9, ampak 3 · 6 = 18.
trditev: MAT-TEK-OS/stetje-poti-in-likov#napaka-vsota
besedilo: »Poti skozi X niso $3 + 6 = 9$, ampak $3 \cdot 6 = 18$. Vsakega od $3$ začetkov lahko nadaljuješ na vsakega od $6$ načinov.« -/
theorem napaka_vsota : 3 + 6 = 9 ∧ 3 * 6 = 18 ∧ #(poti 2 1) = 3 ∧ #(poti 2 2) = 6 ∧ #(skozi 2 1 4 3) = 18 :=
  ⟨rfl, rfl, st_poti 2 1, st_poti 2 2, by rw [skozi_x.1, skozi_x.2.1]⟩

/-- Pogoste napake 5: brez robov dobimo (3 nad 2) · 2 = 6 namesto (5 nad 2) · 3 = 30.
trditev: MAT-TEK-OS/stetje-poti-in-likov#napaka-robovi
besedilo: »Kdor jih izpusti, v Primeru 3 dobi $\binom{3}{2} \cdot 2 = 6$ namesto $30$.« -/
theorem napaka_robovi : Nat.choose 3 2 * 2 = 6 ∧ Nat.choose 5 2 * 3 = 30 ∧ 6 ≠ 30 := by decide

/-! ## Povzetek -/

/-- Povzetek: poti je (m + n) nad n; m · n ni pravilno (npr. m = 4, n = 3).
trditev: MAT-TEK-OS/stetje-poti-in-likov#povzetek-poti
besedilo: »Poti je $\binom{m+n}{n}$, ne $m \cdot n$.« -/
theorem povzetek_poti : (∀ m n : ℕ, #(poti m n) = (m + n).choose n) ∧ #(poti 4 3) ≠ 4 * 3 :=
  ⟨st_poti, by rw [st_poti]; decide⟩

/-- Povzetek: poti skozi X = (do X) · (od X); mimo X = vse minus te.
trditev: MAT-TEK-OS/stetje-poti-in-likov#povzetek-x
besedilo: »Poti skozi točko X: (poti do X) $\cdot$ (poti od X). Poti mimo X: vse poti minus te.« -/
theorem povzetek_x (a b c d : ℕ) : #(skozi a b (a + c) (b + d)) = #(poti a b) * #(poti c d) ∧
    #(mimo {(a, b)} (a + c) (b + d)) = #(poti (a + c) (b + d)) - #(skozi a b (a + c) (b + d)) :=
  ⟨st_skozi a b c d, st_mimo a b _ _⟩

/-- Povzetek: pravokotnikov v mreži z a stolpci in b vrsticami.
trditev: MAT-TEK-OS/stetje-poti-in-likov#povzetek-pravokotniki
besedilo: »določata dve navpični in dve vodoravni črti: $\binom{a+1}{2} \cdot \binom{b+1}{2}$ pravokotnikov.« -/
theorem povzetek_pravokotniki (a b : ℕ) :
    #((pravokotniki a b).image celice) = (a + 1).choose 2 * (b + 1).choose 2 := (crte_dolocajo a b).2

/-- Zgodba: zadnji vratar ima 35, ko je vse odprto, in 17, ko je X zaprt; števila vseh vozlišč po vrsticah od spodaj.
trditev: MAT-TEK-OS/stetje-poti-in-likov#vratarji
besedilo: »Vratar pred otroškim oddelkom na koncu prebere svoj listek: $35$, ko je vse odprto, in $17$, ko je križišče X zaprto.« -/
theorem vratarji : (List.range 4).map (fun n => (List.range 5).map fun m => #(poti m n)) =
      [[1, 1, 1, 1, 1], [1, 2, 3, 4, 5], [1, 3, 6, 10, 15], [1, 4, 10, 20, 35]] ∧
    #(poti 4 3) = 35 ∧ #(mimo {(2, 1)} 4 3) = 17 := ⟨by decide +kernel, st_poti 4 3, primer2⟩

/-! ## Drugače: korak za korakom -/

/-- Drugače 1: 5 nad 2 = (5 · 4)/(2 · 1) = 10.
trditev: MAT-TEK-OS/stetje-poti-in-likov#pet-nad-dve
besedilo: »Formula: $\binom{5}{2} = \dfrac{5 \cdot 4}{2 \cdot 1} = 10$.« -/
theorem pet_nad_dve : #(poti 3 2) = Nat.choose 5 2 ∧ Nat.choose 5 2 = 5 * 4 / (2 * 1) ∧ 5 * 4 / (2 * 1) = 10 :=
  ⟨st_poti 3 2, rfl, rfl⟩

/-- Drugače 2: vseh 10 besed s 3 D in 2 G.
trditev: MAT-TEK-OS/stetje-poti-in-likov#deset-besed
besedilo: »DDDGG, DDGDG, DDGGD, DGDDG, DGDGD, DGGDD, GDDDG, GDDGD, GDGDD, GGDDD. To je $10$ besed.« -/
theorem deset_besed : poti 3 2 = {[D, D, D, G, G], [D, D, G, D, G], [D, D, G, G, D], [D, G, D, D, G], [D, G, D, G, D],
      [D, G, G, D, D], [G, D, D, D, G], [G, D, D, G, D], [G, D, G, D, D], [G, G, D, D, D]} ∧ #(poti 3 2) = 10 := by
  decide +kernel

/-- Drugače 3: spodnja vrstica vozlišč.
trditev: MAT-TEK-OS/stetje-poti-in-likov#spodnja-vrstica
besedilo: »spodnja vrstica: $1, 1, 1, 1$;« -/
theorem spodnja_vrstica : (List.range 4).map (fun m => #(poti m 0)) = [1, 1, 1, 1] := by decide +kernel

/-- Drugače 3: srednja vrstica; 3 = 2 + 1.
trditev: MAT-TEK-OS/stetje-poti-in-likov#srednja-vrstica
besedilo: »srednja: $1, 2, 3, 4$ (na primer $3 = 2 + 1$: levo je $2$, spodaj $1$);« -/
theorem srednja_vrstica : (List.range 4).map (fun m => #(poti m 1)) = [1, 2, 3, 4] ∧ 3 = 2 + 1 ∧
    #(poti 2 1) = #(poti 1 1) + #(poti 2 0) ∧ #(poti 1 1) = 2 ∧ #(poti 2 0) = 1 := by decide +kernel

/-- Drugače 3: zgornja vrstica; 10 = 6 + 4.
trditev: MAT-TEK-OS/stetje-poti-in-likov#zgornja-vrstica
besedilo: »zgornja: $1, 3, 6, 10$ (na primer $10 = 6 + 4$).« -/
theorem zgornja_vrstica : (List.range 4).map (fun m => #(poti m 2)) = [1, 3, 6, 10] ∧ 10 = 6 + 4 ∧
    #(poti 3 2) = #(poti 2 2) + #(poti 3 1) := by decide +kernel

/-- Drugače (trak iz 3 kvadratkov): 4 navpične in 2 vodoravni črti dajo (4 nad 2) · (2 nad 2) = 6 · 1 = 6.
trditev: MAT-TEK-OS/stetje-poti-in-likov#trak
besedilo: »Navpičnih črt je $4$, vodoravnih $2$: $\binom{4}{2} \cdot \binom{2}{2} = 6 \cdot 1 = 6$.« -/
theorem trak : #(range (3 + 1)) = 4 ∧ #(range (1 + 1)) = 2 ∧
    #(pravokotniki 3 1) = Nat.choose 4 2 * Nat.choose 2 2 ∧ Nat.choose 4 2 * Nat.choose 2 2 = 6 * 1 ∧ 6 * 1 = 6 := by
  decide +kernel

/-- Drugače (trak): pravokotniki [1], [2], [3], [1–2], [2–3], [1–3] kot množice celic (celica 1 je stolpec 0).
trditev: MAT-TEK-OS/stetje-poti-in-likov#trak-nastet
besedilo: »Naštejemo: [1], [2], [3], [1–2], [2–3], [1–3]. To je $6$ pravokotnikov.« -/
theorem trak_nastet : ((pravokotniki 3 1).image celice).image (fun s => s.image Prod.fst) =
    {{0}, {1}, {2}, {0, 1}, {1, 2}, {0, 1, 2}} ∧ #((pravokotniki 3 1).image celice) = 6 := by decide +kernel

/-! ## Preveri se -/

/-- Kviz 1: 8 nad 5 = 8 nad 3 = 56 (splošno (m + n) nad m = (m + n) nad n).
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-simetrija
besedilo: »Izbrati $5$ mest za D je isto kot izbrati $3$ mesta za G, zato $\binom{8}{5} = \binom{8}{3} = 56$.« -/
theorem kviz_simetrija : Nat.choose 8 5 = Nat.choose 8 3 ∧ Nat.choose 8 3 = 56 ∧
    ∀ m n : ℕ, (m + n).choose m = (m + n).choose n := ⟨rfl, rfl, fun _ _ => Nat.choose_symm_add⟩

/-- Kviz 1: 5 · 3 = 15 ni število poti; teh je 8 nad 3 = 56.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-izstopa
besedilo: »Izstopa $5 \cdot 3 = 15$: števili korakov nista števili možnosti. Pravilno je $\binom{8}{3} = 56$.« -/
theorem kviz_izstopa : 5 * 3 = 15 ∧ #(poti 5 3) = Nat.choose 8 3 ∧ Nat.choose 8 3 = 56 ∧ 15 ≠ 56 :=
  ⟨rfl, st_poti 5 3, rfl, by decide⟩

/-- Kviz 2: 14 = 9 + 4 + 1 so kvadrati v mreži 3 × 3.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-kvadrati
besedilo: »To so vsi kvadrati ($9 + 4 + 1$).« -/
theorem kviz_kvadrati : velikost 3 3 1 1 = 9 ∧ velikost 3 3 2 2 = 4 ∧ velikost 3 3 3 3 = 1 ∧ 9 + 4 + 1 = 14 ∧
    #((pravokotniki 3 3).filter fun p => p.1.2 - p.1.1 = p.2.2 - p.2.1) = 14 := by decide +kernel

/-- Kviz 2: (4 nad 2) · (4 nad 2) = 6 · 6 = 36.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-pravokotniki
besedilo: »Navpičnih črt je $4$, vodoravnih tudi $4$: $\binom{4}{2} \cdot \binom{4}{2} = 6 \cdot 6 = 36$.« -/
theorem kviz_pravokotniki : #(range (3 + 1)) = 4 ∧ #(pravokotniki 3 3) = Nat.choose 4 2 * Nat.choose 4 2 ∧
    Nat.choose 4 2 * Nat.choose 4 2 = 6 * 6 ∧ 6 * 6 = 36 := ⟨rfl, st_pravokotnikov 3 3, rfl, rfl⟩

/-- Kviz 3: vsaka pot do vozlišča (neprazna) ima natanko en zadnji korak, desno ali gor.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-zadnji-korak
besedilo: »Pravilo vsote: vsaka pot do vozlišča ima natanko en zadnji korak, desno ali gor.« -/
theorem kviz_zadnji_korak (w : List Bool) (hw : w ≠ []) : ∃! d, (d = D ∨ d = G) ∧ ∃ u, w = u ++ [d] := by
  refine ⟨w.getLast hw, ⟨by cases w.getLast hw <;> simp, w.dropLast, (List.dropLast_append_getLast hw).symm⟩, ?_⟩
  rintro d ⟨-, u, rfl⟩
  simp

example := kviz_zadnji_korak [D, G] (by simp)

/-- Kviz 4, korak (1): 7 nad 3 = 35 je število vseh poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-luka-1
besedilo: »$\binom{7}{3} = 35$ je pravilno število vseh poti.« -/
theorem kviz_luka_1 : Nat.choose 7 3 = 35 ∧ #(poti 4 3) = 35 := ⟨rfl, st_poti 4 3⟩

/-- Kviz 4, korak (2): do X 3 poti, od X 6.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-luka-2
besedilo: »Do X: $2$ desno, $1$ gor, $\binom{3}{1} = 3$. Od X: $2$ desno, $2$ gor, $\binom{4}{2} = 6$.« -/
theorem kviz_luka_2 : #(poti 2 1) = Nat.choose 3 1 ∧ Nat.choose 3 1 = 3 ∧ #(poti 2 2) = Nat.choose 4 2 ∧
    Nat.choose 4 2 = 6 := ⟨st_poti 2 1, rfl, st_poti 2 2, rfl⟩

/-- Kviz 4: skozi X 3 · 6 = 18, mimo X 35 − 18 = 17.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-luka-3
besedilo: »Vsak začetek se ujame z vsakim nadaljevanjem: $3 \cdot 6 = 18$, zato mimo X vodi $35 - 18 = 17$ poti.« -/
theorem kviz_luka_3 : #(skozi 2 1 4 3) = 3 * 6 ∧ 3 * 6 = 18 ∧ #(mimo {(2, 1)} 4 3) = 35 - 18 ∧ 35 - 18 = 17 :=
  ⟨by rw [skozi_x.1, skozi_x.2.1], rfl, mimo_x⟩

/-- Kviz 5: 3 + 3 = 6 je dolžina vsake poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-dolzina
besedilo: »$3 + 3 = 6$ je dolžina poti (število korakov), ne število poti.« -/
theorem kviz_dolzina : 3 + 3 = 6 ∧ (∀ w ∈ poti 3 3, w.length = 6) ∧ #(poti 3 3) ≠ 6 := by
  refine ⟨rfl, fun w hw => ?_, by rw [st_poti]; decide⟩
  have := dolzina_besede w
  rw [mem_poti] at hw; omega

example := kviz_dolzina.2.1 [D, D, D, G, G, G] (by rw [mem_poti]; decide)

/-- Kviz 5: 2⁶ = 64 je število vseh besed dolžine 6, tudi npr. DDDDDG s petimi D.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-64
besedilo: »$2^6$ šteje vsa zaporedja šestih korakov, tudi tista s $5$ koraki proti vzhodu. Najkrajša pot ima natanko $3$ in $3$.« -/
theorem kviz_64 : #(besede 6) = 2 ^ 6 ∧ 2 ^ 6 = 64 ∧ [D, D, D, D, D, G] ∈ besede 6 ∧ [D, D, D, D, D, G] ∉ poti 3 3 ∧
    ∀ w, w ∈ poti 3 3 ↔ w.count D = 3 ∧ w.count G = 3 :=
  ⟨by decide +kernel, rfl, by rw [mem_besede]; rfl, by rw [mem_poti]; decide, fun w => mem_poti 3 3 w⟩

/-- Kviz 5: 6 nad 3 = 20 poti.
trditev: MAT-TEK-OS/stetje-poti-in-likov#kviz-20
besedilo: »Izmed $6$ korakov izberemo $3$ za sever: $\binom{6}{3} = 20$.« -/
theorem kviz_20 : #(poti 3 3) = Nat.choose 6 3 ∧ Nat.choose 6 3 = 20 := ⟨st_poti 3 3, rfl⟩

end Evklid.Lekcije.MAT_TEK_OS.StetjePotiInLikov
