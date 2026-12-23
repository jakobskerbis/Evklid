/-
vir: content/lessons/UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela.md
sha256: 6abdd8406a79a8ea4dff7422c13dbbf5d3f8e310099bbc3af77c022c37e13ded
Model: zapis vremena je funkcija dni v simbole (`Fin n → Fin 3`); razporeditev predmetov v predale je preslikava f, vsebina
predala y pa {x | f x = y}; mreža postaj je `SimpleGraph` (zveza povezuje dve različni postaji, med dvema je največ ena);
tabela postaja × količina je relacija R; oznaka postaje je beseda petih znakov iz 25 črk (`Sum.inl`) in 10 števk (`Sum.inr`).
Oznaka brez ponovitev je beseda s petimi različnimi znaki (`razlicni`); preštete so dejanske oznake, ne le možnosti po korakih.
Ni v Leanu: zgodba in poročilo o iskanju vzorca, da »načelo ne pove, kateri predal« (nematematično), Petersenov graf kot
zgled (dokazano je le število zvez), izčrpno besedilo definicij in nasveti za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_DM2.OsnovnaKombinatoricnaNacela

open Finset

/-- Predal y pri razporeditvi f. -/
def predal {α β : Type*} [Fintype α] [DecidableEq β] (f : α → β) (y : β) : Finset α := univ.filter fun x => f x = y

/-- Znaki: 25 črk in 10 števk. -/
abbrev Znak := Fin 25 ⊕ Fin 10

/-- Črke. -/
def crke : Finset Znak := univ.map Function.Embedding.inl

/-- Števke. -/
def stevke : Finset Znak := univ.map Function.Embedding.inr

/-- Oznake tipa A: 2 črki, nato 3 števke. -/
def tipA : Finset (Fin 5 → Znak) := Fintype.piFinset ![crke, crke, stevke, stevke, stevke]

/-- Oznake tipa B: 3 črke, nato 2 števki. -/
def tipB : Finset (Fin 5 → Znak) := Fintype.piFinset ![crke, crke, crke, stevke, stevke]

/-- Pomožno: posplošeno Dirichletovo načelo.
pomozno -/
theorem dirichlet_pomozno {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] [Nonempty β] (f : α → β) :
    ∃ y, ⌈(Fintype.card α : ℚ) / Fintype.card β⌉₊ ≤ #(predal f y) := by
  have hk : (0 : ℚ) < Fintype.card β := by exact_mod_cast Fintype.card_pos
  obtain ⟨y, hy⟩ := Fintype.exists_le_card_fiber_of_nsmul_le_card (M := ℚ) f
    (b := (Fintype.card α : ℚ) / Fintype.card β) (by rw [nsmul_eq_mul, mul_div_cancel₀ _ hk.ne'])
  exact ⟨y, Nat.ceil_le.mpr hy⟩

/-- Pomožno: če je v vsakem od k predalov največ c predmetov, je predmetov največ k · c.
pomozno -/
theorem najvec {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (f : α → β) (c : ℕ) (h : ∀ y, #(predal f y) ≤ c) :
    Fintype.card α ≤ Fintype.card β * c := by
  rw [← card_univ, Finset.card_eq_sum_card_fiberwise (f := f) (t := univ) (fun _ _ => by simp)]
  exact (Finset.sum_le_sum fun y _ => h y).trans (by simp)

/-- Pomožno: če je predmetov več kot k · c, je v nekem predalu več kot c predmetov.
pomozno -/
theorem vsaj {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (f : α → β) (c : ℕ)
    (h : Fintype.card β * c < Fintype.card α) : ∃ y, c + 1 ≤ #(predal f y) := by
  by_contra hc
  push Not at hc
  exact absurd (najvec f c fun y => Nat.lt_succ_iff.mp (hc y)) (by omega)

/-- Pomožno: dvojno preštevanje relacije.
pomozno -/
theorem dvojno {X Y : Type*} [Fintype X] [Fintype Y] (R : X → Y → Prop) [∀ x y, Decidable (R x y)] :
    ∑ x, #(univ.filter fun y => R x y) = #(univ.filter fun p : X × Y => R p.1 p.2) ∧
    #(univ.filter fun p : X × Y => R p.1 p.2) = ∑ y, #(univ.filter fun x => R x y) := by
  constructor
  · simp only [card_filter, Fintype.sum_prod_type]
  · simp only [card_filter, Fintype.sum_prod_type_right]

/-- Pomožno: vsota stopenj je dvakrat število povezav.
pomozno -/
theorem rokovanje {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * #G.edgeFinset := G.sum_degrees_eq_twice_card_edges

/-! ## Razlaga -/

/-- Dva dneva: 9 zapisov.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#dva-dneva
besedilo: »Tabela ima $3$ vrstice in $3$ stolpce, torej $3 \cdot 3 = 9$ zapisov.« -/
theorem dva_dneva : Fintype.card (Fin 3 × Fin 3) = 3 * 3 ∧ 3 * 3 = 9 := by simp

/-- Trije dnevi: 27 zapisov.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#trije-dnevi
besedilo: »Vsakega od $9$ dvodnevnih zapisov podaljšamo na $3$ načine: $9 \cdot 3 = 27$.« -/
theorem trije_dnevi : Fintype.card ((Fin 3 × Fin 3) × Fin 3) = 9 * 3 ∧ 9 * 3 = 27 := by simp

/-- Štirje dnevi in teden; vsak nov dan pomnoži število s 3.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#teden
besedilo: »Vsak nov dan pomnoži število zapisov s $3$: za $4$ dni jih je $3^4 = 81$, za $7$ dni $3^7 = 2187$. Odgovor na prvo vprašanje iz uvoda je torej $2187$.« -/
theorem teden : (∀ n, Fintype.card (Fin (n + 1) → Fin 3) = Fintype.card (Fin n → Fin 3) * 3) ∧
    Fintype.card (Fin 4 → Fin 3) = 3 ^ 4 ∧ 3 ^ 4 = 81 ∧ Fintype.card (Fin 7 → Fin 3) = 3 ^ 7 ∧ 3 ^ 7 = 2187 :=
  ⟨fun n => by simp [pow_succ], by simp, rfl, by simp, rfl⟩

/-- Načelo produkta (drugi korak ima pri vsakem izidu prvega n izidov), k korakov in zaporedja.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#nacelo-produkta
besedilo: »Če izbiro naredimo v dveh zaporednih korakih in ima prvi korak $m$ izidov, drugi pa pri *vsakem* izidu prvega $n$ izidov, je vseh izbir $m \cdot n$. V jeziku množic: $|A \times B| = |A| \cdot |B|$. Pri $k$ korakih se števila zmnožijo; za zaporedja dolžine $k$ iz $n$ simbolov dobimo $n^k$.« -/
theorem nacelo_produkta {α β : Type*} (m n : ℕ) (A : Finset α) (T : α → Finset β) (hA : #A = m) (hT : ∀ a ∈ A, #(T a) = n)
    (B : Finset β) : #(A.sigma T) = m * n ∧ #(A ×ˢ B) = #A * #B ∧
    (∀ (k : ℕ) (S : Fin k → Finset ℕ), #(Fintype.piFinset S) = ∏ i, #(S i)) ∧
    ∀ k n : ℕ, Fintype.card (Fin k → Fin n) = n ^ k := by
  refine ⟨?_, card_product A B, fun k S => Fintype.card_piFinset S, fun k n => by simp⟩
  rw [card_sigma, Finset.sum_congr rfl hT, sum_const, hA, smul_eq_mul]
example := nacelo_produkta 3 4 (range 3) (fun a => Ico a (a + 4)) (by simp) (by simp) (range 2)

/-- Načelo vsote: 4 vrste ptic ali 3 vrste metuljev; splošno za disjunktni množici.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#nacelo-vsote
besedilo: »Možnosti je $4 + 3 = 7$. Splošno: če sta množici $A$ in $B$ **disjunktni** (brez skupnega elementa), je $|A \cup B| = |A| + |B|$.« -/
theorem nacelo_vsote : (Fintype.card (Fin 4 ⊕ Fin 3) = 4 + 3 ∧ 4 + 3 = 7) ∧
    ∀ {α : Type} [DecidableEq α] (A B : Finset α), Disjoint A B → #(A ∪ B) = #A + #B :=
  ⟨by simp, fun _ _ h => card_union_of_disjoint h⟩
example := nacelo_vsote.2 (range 4) (Ico 4 7) (by decide)

/-- Dvojno preštevanje tabele postaja × količina.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#dvojno-prestevanje
besedilo: »$$\sum_{\text{postaje}} (\text{število količin postaje}) = \sum_{\text{količine}} (\text{število postaj, ki jo merijo}).$$« -/
theorem dvojno_prestevanje {P K : Type*} [Fintype P] [Fintype K] (meri : P → K → Prop) [∀ p k, Decidable (meri p k)] :
    ∑ p, #(univ.filter fun k => meri p k) = ∑ k, #(univ.filter fun p => meri p k) :=
  (dvojno meri).1.trans (dvojno meri).2

/-- Vsota stopenj šteje pare (vozlišče, povezava na njem) in je enaka 2|E|.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#vsota-stopenj
besedilo: »Vsota stopenj vseh vozlišč šteje pare (vozlišče, povezava), pri katerih se povezava dotika vozlišča. Vsaka povezava ima dve krajišči, zato je vsota stopenj enaka $2|E|$.« -/
theorem vsota_stopenj {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    (∀ v, G.degree v = #(G.edgeFinset.filter fun e => v ∈ e)) ∧ ∑ v, G.degree v = 2 * #G.edgeFinset := by
  refine ⟨fun v => ?_, rokovanje G⟩
  rw [← G.card_incidenceFinset_eq_degree, G.incidenceFinset_eq_filter]

/-- Ponovitve: 6 dni gre z največ dvema ponovitvama, v 7 dneh se nek simbol pojavi vsaj trikrat.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#ponovitve
besedilo: »Največ lahko porabiš $3 \cdot 2 = 6$ dni, sedmi dan pa mora ponoviti enega od simbolov že tretjič.« -/
theorem ponovitve : 3 * 2 = 6 ∧ (∃ f : Fin 6 → Fin 3, ∀ y, #(predal f y) ≤ 2) ∧
    (∀ n, ∀ f : Fin n → Fin 3, (∀ y, #(predal f y) ≤ 2) → n ≤ 6) ∧ ∀ f : Fin 7 → Fin 3, ∃ y, 3 ≤ #(predal f y) := by
  refine ⟨rfl, ⟨![0, 0, 1, 1, 2, 2], by decide⟩, fun n f h => ?_, fun f => vsaj f 2 (by simp)⟩
  simpa using najvec f 2 h
example := ponovitve.2.2.1 6 ![0, 0, 1, 1, 2, 2] (by decide)

/-- Premisli: v 9 dneh gre z natanko tremi ponovitvami, v 10 dneh je nek simbol vsaj štirikrat.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#deset-dni
besedilo: »$10$ dni. V $9$ dneh se lahko vsak simbol pojavi natanko trikrat ($3 \cdot 3 = 9$), deseti dan pa prinese četrto ponovitev.« -/
theorem deset_dni : 3 * 3 = 9 ∧ (∃ f : Fin 9 → Fin 3, ∀ y, #(predal f y) = 3) ∧
    ∀ f : Fin 10 → Fin 3, ∃ y, 4 ≤ #(predal f y) :=
  ⟨rfl, ⟨![0, 0, 0, 1, 1, 1, 2, 2, 2], by decide⟩, fun f => vsaj f 3 (by simp)⟩

/-- Dirichletovo načelo in posplošitev.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#dirichlet
besedilo: »Če $n$ predmetov razporedimo v $k$ predalov in je $n > k$, sta v nekem predalu vsaj dva predmeta. Splošneje: v nekem predalu je vsaj $\left\lceil \frac{n}{k} \right\rceil$ predmetov.« -/
theorem dirichlet (n k : ℕ) (hk : 0 < k) (f : Fin n → Fin k) :
    (k < n → ∃ y, 2 ≤ #(predal f y)) ∧ ∃ y, ⌈(n : ℚ) / k⌉₊ ≤ #(predal f y) := by
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  exact ⟨fun h => vsaj f 1 (by simpa using h), by simpa using dirichlet_pomozno f⟩
example := (dirichlet 7 3 (by norm_num) ![0, 0, 1, 1, 2, 2, 0]).1 (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer1-koca
besedilo: »Do koče: pot je iz zahodne *ali* vzhodne doline, skupini sta disjunktni, zato $3 + 2 = 5$ načinov.« -/
theorem primer1_koca : Fintype.card (Fin 3 ⊕ Fin 2) = 3 + 2 ∧ 3 + 2 = 5 := by simp

/-- Primer 1, korak 3.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer1-skupaj
besedilo: »Skupaj po načelu produkta: $5 \cdot 4 = 20$.« -/
theorem primer1_skupaj : Fintype.card ((Fin 3 ⊕ Fin 2) × Fin 4) = 5 * 4 ∧ 5 * 4 = 20 := by simp

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer1-odgovor
besedilo: »Odgovor: planinec ima $20$ različnih poti.« -/
theorem primer1_odgovor : Fintype.card ((Fin 3 ⊕ Fin 2) × Fin 4) = 20 := by simp

/-- Pomožno: zgornji celi del 365/4 je 92.
pomozno -/
theorem strop92 : ⌈(365 / 4 : ℚ)⌉₊ = 92 := by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num

/-- Primer 2, korak 2.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer2-strop
besedilo: »$\frac{365}{4} = 91{,}25$, zato $\left\lceil \frac{365}{4} \right\rceil = 92$.« -/
theorem primer2_strop : (365 / 4 : ℚ) = 91.25 ∧ ⌈(365 / 4 : ℚ)⌉₊ = 92 := ⟨by norm_num, strop92⟩

/-- Primer 2, korak 3.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer2-protislovje
besedilo: »če bi imela vsaka kategorija največ $91$ dni, bi bilo vseh dni največ $4 \cdot 91 = 364$, leto pa jih ima $365$.« -/
theorem primer2_protislovje : (∀ n, ∀ f : Fin n → Fin 4, (∀ y, #(predal f y) ≤ 91) → n ≤ 4 * 91) ∧ 4 * 91 = 364 ∧
    364 < 365 := ⟨fun n f h => by simpa using najvec f 91 h, rfl, by norm_num⟩
example := primer2_protislovje.1 2 ![0, 1] (by decide)

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer2-odgovor
besedilo: »vsaj ena kategorija se pojavi vsaj $92$-krat.« -/
theorem primer2_odgovor (f : Fin 365 → Fin 4) : ∃ y, 92 ≤ #(predal f y) := vsaj f 91 (by simp)

/-- Primer 3, formula.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer3-formula
besedilo: »Dvojno preštevanje parov (postaja, zveza): $\sum_v \deg v = 2|E|$« -/
theorem primer3_formula {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * #G.edgeFinset := rokovanje G

/-- Primer 3, korak 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer3-vsota
besedilo: »Vsota stopenj pri $9$ postajah: $9 \cdot 3 = 27$.« -/
theorem primer3_vsota (d : Fin 9 → ℕ) (h : ∀ v, d v = 3) : ∑ v, d v = 9 * 3 ∧ 9 * 3 = 27 := by simp [h]
example := primer3_vsota (fun _ => 3) (fun _ => rfl)

/-- Primer 3, korak 2: 3-regularnega grafa na 9 vozliščih ni; |E| bi bilo 13,5.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer3-ne-obstaja
besedilo: »Ta vsota mora biti $2|E|$, torej soda. Število $27$ je liho, zato bi bilo $|E| = 13{,}5$, kar ni mogoče.« -/
theorem primer3_ne_obstaja : Odd 27 ∧ (27 / 2 : ℚ) = 13.5 ∧ (¬ ∃ e : ℕ, (e : ℚ) = 13.5) ∧
    ∀ (G : SimpleGraph (Fin 9)) [DecidableRel G.Adj], ¬ ∀ v, G.degree v = 3 := by
  refine ⟨by decide, by norm_num, ?_, fun G _ h => ?_⟩
  · rintro ⟨e, he⟩
    have : (2 * e : ℚ) = 27 := by rw [he]; norm_num
    have : 2 * e = 27 := by exact_mod_cast this
    omega
  · have h1 := rokovanje G
    simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at h1
    omega

/-- Zgled 3-regularnega grafa na 10 vozliščih: krog z diametri. -/
abbrev krog10 : SimpleGraph (Fin 10) := SimpleGraph.fromRel fun x y => y = x + 1 ∨ y = x + 5

/-- Primer 3, korak 3: pri 10 postajah stopnje 3 je zvez 15.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer3-deset
besedilo: »Pri $10$ postajah je vsota stopenj $10 \cdot 3 = 30$, torej $|E| = \frac{30}{2} = 15$.« -/
theorem primer3_deset (G : SimpleGraph (Fin 10)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3) :
    ∑ v, G.degree v = 10 * 3 ∧ 10 * 3 = 30 ∧ #G.edgeFinset = 30 / 2 ∧ 30 / 2 = 15 := by
  have h1 := rokovanje G
  have h2 : ∑ v, G.degree v = 10 * 3 := by rw [Finset.sum_congr rfl fun v _ => h v]; simp
  rw [h2] at h1
  exact ⟨h2, rfl, by omega, rfl⟩
example := primer3_deset krog10 (by decide +kernel)

/-- Primer 3, odgovor: na 9 vozliščih takega grafa ni, na 10 obstaja in ima 15 zvez.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer3-odgovor
besedilo: »Odgovor: pri $9$ postajah takšna mreža ne obstaja; pri $10$ postajah potrebuje $15$ zvez« -/
theorem primer3_odgovor : (∀ (G : SimpleGraph (Fin 9)) [DecidableRel G.Adj], ¬ ∀ v, G.degree v = 3) ∧
    (∀ (G : SimpleGraph (Fin 10)) [DecidableRel G.Adj], (∀ v, G.degree v = 3) → #G.edgeFinset = 15) ∧
    ∀ v, krog10.degree v = 3 :=
  ⟨primer3_ne_obstaja.2.2.2, fun G _ h => (primer3_deset G h).2.2.1, by decide +kernel⟩
example := primer3_odgovor.2.1 krog10 (by decide +kernel)

/-- Primer 4, korak 1: križcev po vrsticah je 60.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer4-vrstice
besedilo: »Po vrsticah (postajah): $12 \cdot 5 = 60$ križcev.« -/
theorem primer4_vrstice {q : ℕ} (R : Fin 12 → Fin q → Prop) [∀ x y, Decidable (R x y)]
    (h : ∀ x, #(univ.filter fun y => R x y) = 5) :
    #(univ.filter fun p : Fin 12 × Fin q => R p.1 p.2) = 12 * 5 ∧ 12 * 5 = 60 := by
  rw [← (dvojno R).1]; simp [h]
example := primer4_vrstice (q := 10) (fun x y => x.val < 6 ↔ y.val < 5) (by decide)

/-- Primer 4, korak 2: križcev po stolpcih je 6q.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer4-stolpci
besedilo: »vsak od $q$ stolpcev ima $6$ križcev, skupaj $6q$.« -/
theorem primer4_stolpci {q : ℕ} (R : Fin 12 → Fin q → Prop) [∀ x y, Decidable (R x y)]
    (h : ∀ y, #(univ.filter fun x => R x y) = 6) :
    #(univ.filter fun p : Fin 12 × Fin q => R p.1 p.2) = 6 * q := by
  rw [(dvojno R).2]; simp [h, mul_comm]
example := primer4_stolpci (q := 10) (fun x y => x.val < 6 ↔ y.val < 5) (by decide)

/-- Primer 4: količin je 10.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#primer4-odgovor
besedilo: »$6q = 60$, torej $q = 10$ količin.« -/
theorem primer4_odgovor : (∀ q : ℕ, 6 * q = 60 ↔ q = 10) ∧ ∀ (q : ℕ) (R : Fin 12 → Fin q → Prop) [∀ x y, Decidable (R x y)],
    (∀ x, #(univ.filter fun y => R x y) = 5) → (∀ y, #(univ.filter fun x => R x y) = 6) → 6 * q = 60 ∧ q = 10 := by
  refine ⟨fun q => by omega, fun q R _ h1 h2 => ?_⟩
  have a := (primer4_vrstice R h1).1
  have b := primer4_stolpci R h2
  omega
example := primer4_odgovor.2 10 (fun x y => x.val < 6 ↔ y.val < 5) (by decide) (by decide)

/-! ## Pogoste napake -/

/-- Napaka: poti na vrh je (3 + 2) · 4 = 20 in ne 9.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#napaka-vsota
besedilo: »Do vrha pa vodita dva zaporedna koraka, zato se izbiri zmnožita.« -/
theorem napaka_vsota : Fintype.card ((Fin 3 ⊕ Fin 2) × Fin 4) = (3 + 2) * 4 ∧ (3 + 2) * 4 ≠ 3 + 2 + 4 := by simp

/-- Napaka: pri prekrivanju je unija manjša od vsote; vsota velja le za disjunktne množice.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#napaka-prekrivanje
besedilo: »Če je $10$ vrst ptic selivk in $8$ vrst ptic ob vodi, vseh vrst ni nujno $18$: vrsta, ki je oboje, je šteta dvakrat. Načelo vsote velja le za disjunktne množice« -/
theorem napaka_prekrivanje {α : Type*} [DecidableEq α] (S V : Finset α) (hS : #S = 10) (hV : #V = 8) :
    #(S ∪ V) + #(S ∩ V) = 18 ∧ (#(S ∪ V) = 18 ↔ Disjoint S V) := by
  have h := card_union_add_card_inter S V
  refine ⟨by omega, ?_⟩
  rw [disjoint_iff_inter_eq_empty, ← card_eq_zero]
  omega
example := napaka_prekrivanje (range 10) (Ico 5 13) (by decide) (by decide)

/-- Napaka: |E| je polovica vsote stopenj.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#napaka-polovica
besedilo: »Pravilno je $|E| = \frac{1}{2}\sum \deg v$.« -/
theorem napaka_polovica {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    (#G.edgeFinset : ℚ) = 1 / 2 * ∑ v, (G.degree v : ℚ) := by
  have h : (∑ v, (G.degree v : ℚ)) = 2 * #G.edgeFinset := by exact_mod_cast rokovanje G
  rw [h]; ring

/-- Napaka: 12 ljudi je lahko rojenih v 12 različnih mesecih, med 13 pa sta dva iz istega meseca.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#napaka-meseci
besedilo: »Ne nujno: vsak je lahko v svojem mesecu. Zagotovilo dobiš šele pri $13$ ljudeh, ko je predmetov več kot predalov.« -/
theorem napaka_meseci : (∃ f : Fin 12 → Fin 12, ∀ i j, i ≠ j → f i ≠ f j) ∧
    ∀ f : Fin 13 → Fin 12, ∃ i j, i ≠ j ∧ f i = f j :=
  ⟨⟨id, fun _ _ h => h⟩, fun f => Fintype.exists_ne_map_eq_of_card_lt f (by simp)⟩

/-- Napaka: spodnji celi del 91 je premalo, pravilen je zgornji.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#napaka-spodnji
besedilo: »nekdo zapiše $\left\lfloor \frac{365}{4} \right\rfloor = 91$. To je premalo, ker $4 \cdot 91$ še ne porabi vseh dni. Pravilno je $\left\lceil \frac{n}{k} \right\rceil$.« -/
theorem napaka_spodnji : ⌊(365 / 4 : ℚ)⌋₊ = 91 ∧ 4 * 91 < 365 ∧ ⌈(365 / 4 : ℚ)⌉₊ = 92 ∧
    ∀ (n k : ℕ), 0 < k → ∀ f : Fin n → Fin k, ∃ y, ⌈(n : ℚ) / k⌉₊ ≤ #(predal f y) :=
  ⟨by rw [Nat.floor_eq_iff (by norm_num)]; norm_num, by norm_num, strop92, fun n k hk f => (dirichlet n k hk f).2⟩
example := napaka_spodnji.2.2.2 7 3 (by norm_num) ![0, 0, 1, 1, 2, 2, 0]

/-! ## Povzetek in »Za izpit« -/

/-- Povzetek: načelo vsote.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#povzetek-vsota
besedilo: »Načelo vsote: za disjunktni $A$, $B$ velja $|A \cup B| = |A| + |B|$ (izbira »ali«).« -/
theorem povzetek_vsota {α : Type*} [DecidableEq α] (A B : Finset α) (h : Disjoint A B) : #(A ∪ B) = #A + #B :=
  card_union_of_disjoint h
example := povzetek_vsota (range 4) (Ico 4 7) (by decide)

/-- Povzetek: načelo produkta.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#povzetek-produkt
besedilo: »Načelo produkta: $|A \times B| = |A| \cdot |B|$; zaporedij dolžine $k$ iz $n$ simbolov je $n^k$ (izbira »in nato«).« -/
theorem povzetek_produkt {α β : Type*} (A : Finset α) (B : Finset β) (n k : ℕ) :
    #(A ×ˢ B) = #A * #B ∧ Fintype.card (Fin k → Fin n) = n ^ k := ⟨card_product A B, by simp⟩

/-- Povzetek: dvojno preštevanje, v grafu vsota stopenj 2|E|.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#povzetek-dvojno
besedilo: »Dvojno preštevanje: isto množico parov preštejemo na dva načina in izenačimo; v grafu $\sum_v \deg v = 2|E|$.« -/
theorem povzetek_dvojno {X Y V : Type*} [Fintype X] [Fintype Y] [Fintype V] (R : X → Y → Prop) [∀ x y, Decidable (R x y)]
    (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ x, #(univ.filter fun y => R x y) = ∑ y, #(univ.filter fun x => R x y) ∧ ∑ v, G.degree v = 2 * #G.edgeFinset :=
  ⟨dvojno_prestevanje R, rokovanje G⟩

/-- Povzetek: Dirichletovo načelo; za ponovitev je potreben in zadosten n > k.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#povzetek-dirichlet
besedilo: »Dirichletovo načelo: $n$ predmetov v $k$ predalih, neki predal ima vsaj $\left\lceil \frac{n}{k} \right\rceil$ predmetov; za ponovitev mora biti $n > k$.« -/
theorem povzetek_dirichlet (n k : ℕ) (hk : 0 < k) : (∀ f : Fin n → Fin k, ∃ y, ⌈(n : ℚ) / k⌉₊ ≤ #(predal f y)) ∧
    ((∀ f : Fin n → Fin k, ∃ i j, i ≠ j ∧ f i = f j) ↔ k < n) := by
  refine ⟨fun f => (dirichlet n k hk f).2, fun h => ?_, fun h f => Fintype.exists_ne_map_eq_of_card_lt f (by simpa)⟩
  by_contra hn
  obtain ⟨i, j, hij, he⟩ := h (Fin.castLE (not_lt.mp hn))
  exact hij (Fin.castLE_injective _ he)
example := povzetek_dirichlet 7 3 (by norm_num)

/-- Za izpit: načelo vsote.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#izpit-vsota
besedilo: »za disjunktni končni množici velja $|A \cup B| = |A| + |B|$« -/
theorem izpit_vsota {α : Type*} [DecidableEq α] (A B : Finset α) (h : Disjoint A B) : #(A ∪ B) = #A + #B :=
  card_union_of_disjoint h
example := izpit_vsota (range 4) (Ico 4 7) (by decide)

/-- Za izpit: načelo produkta s pogojem in zaporedja.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#izpit-produkt
besedilo: »načelo produkta: $|A \times B| = |A| \cdot |B|$, s pogojem, da ima drugi korak pri *vsakem* izidu prvega enako število izidov; posledico, da je zaporedij dolžine $k$ iz $n$ simbolov $n^k$;« -/
theorem izpit_produkt {α β : Type*} (A : Finset α) (B : Finset β) (T : α → Finset β) (n : ℕ)
    (hT : ∀ a ∈ A, #(T a) = n) : #(A ×ˢ B) = #A * #B ∧ #(A.sigma T) = #A * n ∧
    ∀ k n : ℕ, Fintype.card (Fin k → Fin n) = n ^ k := by
  refine ⟨card_product A B, ?_, fun k n => by simp⟩
  rw [card_sigma, Finset.sum_congr rfl hT, sum_const, smul_eq_mul]
example := izpit_produkt (range 3) (range 2) (fun a => Ico a (a + 4)) 4 (by simp)

/-- Za izpit: vsota stopenj je 2|E|, torej soda.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#izpit-stopnje
besedilo: »izpeljavo enakosti $\sum_v \deg v = 2|E|$ in sklep, da je vsota stopenj soda« -/
theorem izpit_stopnje {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∑ v, G.degree v = 2 * #G.edgeFinset ∧ Even (∑ v, G.degree v) := ⟨rokovanje G, by rw [rokovanje G]; exact even_two_mul _⟩

/-- Za izpit: pri n = k ponovitev ni zagotovljena.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#izpit-n-je-k
besedilo: »da pri $n = k$ ponovitve ne zagotovi.« -/
theorem izpit_n_je_k (k : ℕ) : ¬ ∀ f : Fin k → Fin k, ∃ i j, i ≠ j ∧ f i = f j := by
  intro h
  obtain ⟨i, j, hij, he⟩ := h id
  exact hij he

/-! ## Naloga 1 -/

/-- Pomožno: moči črk in števk.
pomozno -/
theorem st_znakov : #crke = 25 ∧ #stevke = 10 := by simp [crke, stevke]

/-- Pomožno: dve črki in tri števke so oznaka tipa A.
pomozno -/
theorem je_tipA (a b : Fin 25) (c d e : Fin 10) : ![.inl a, .inl b, .inr c, .inr d, .inr e] ∈ tipA := by
  have hc : ∀ x, Sum.inl x ∈ crke := fun x => mem_map_of_mem _ (Finset.mem_univ x)
  have hs : ∀ x, Sum.inr x ∈ stevke := fun x => mem_map_of_mem _ (Finset.mem_univ x)
  rw [tipA, Fintype.mem_piFinset]
  intro i
  match i with
  | 0 => exact hc a
  | 1 => exact hc b
  | 2 => exact hs c
  | 3 => exact hs d
  | 4 => exact hs e

/-- Zgled oznake tipa A. -/
def zgledA : Fin 5 → Znak := ![.inl 0, .inl 0, .inr 0, .inr 0, .inr 0]

/-- Pomožno: zgled je res oznaka tipa A.
pomozno -/
theorem zgledA_ok : zgledA ∈ tipA := je_tipA 0 0 0 0 0

/-- Naloga 1, korak 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-tip-a
besedilo: »Tip A po načelu produkta: $25 \cdot 25 \cdot 10 \cdot 10 \cdot 10 = 625\,000$ oznak.« -/
theorem naloga1_tip_a : #tipA = 25 * 25 * 10 * 10 * 10 ∧ 25 * 25 * 10 * 10 * 10 = 625000 := by
  simp [tipA, Fintype.card_piFinset, Fin.prod_univ_succ, st_znakov]

/-- Naloga 1, korak 2.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-tip-b
besedilo: »Tip B: $25 \cdot 25 \cdot 25 \cdot 10 \cdot 10 = 1\,562\,500$ oznak.« -/
theorem naloga1_tip_b : #tipB = 25 * 25 * 25 * 10 * 10 ∧ 25 * 25 * 25 * 10 * 10 = 1562500 := by
  simp [tipB, Fintype.card_piFinset, Fin.prod_univ_succ, st_znakov]

/-- Naloga 1, korak 3: tipa sta disjunktna zaradi tretjega znaka; vseh oznak je 2 187 500.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-vse
besedilo: »Tipa sta disjunktna, ker je tretji znak pri tipu A števka, pri tipu B pa črka. Po načelu vsote je vseh oznak $625\,000 + 1\,562\,500 = 2\,187\,500$.« -/
theorem naloga1_vse : (∀ w ∈ tipA, w 2 ∈ stevke) ∧ (∀ w ∈ tipB, w 2 ∈ crke) ∧ Disjoint tipA tipB ∧
    #(tipA ∪ tipB) = 625000 + 1562500 ∧ 625000 + 1562500 = 2187500 := by
  have hA : ∀ w ∈ tipA, w 2 ∈ stevke := fun w hw => Fintype.mem_piFinset.mp hw 2
  have hB : ∀ w ∈ tipB, w 2 ∈ crke := fun w hw => Fintype.mem_piFinset.mp hw 2
  have hd : Disjoint tipA tipB := by
    rw [disjoint_left]
    intro w h1 h2
    have a := hA w h1
    have b := hB w h2
    simp only [stevke, crke, mem_map, Finset.mem_univ, true_and] at a b
    obtain ⟨x, hx⟩ := a
    obtain ⟨y, hy⟩ := b
    exact absurd (hy.trans hx.symm) (by simp)
  refine ⟨hA, hB, hd, ?_, by norm_num⟩
  rw [card_union_of_disjoint hd, naloga1_tip_a.1, naloga1_tip_b.1]
example := naloga1_vse.1 zgledA zgledA_ok

/-- Oznaka brez ponovitev: vsi znaki so različni. -/
abbrev razlicni (w : Fin 5 → Znak) : Prop := ∀ i j, w i = w j → i = j

/-- Pomožno: oznak tipa A brez ponovitev je toliko kot injektivnih izborov 2 črk in 3 števk.
pomozno -/
theorem tipA_brez : #(tipA.filter razlicni) = Fintype.card ((Fin 2 ↪ Fin 25) × (Fin 3 ↪ Fin 10)) := by
  rw [← card_univ]
  refine Eq.symm ?_
  refine card_bij (fun p _ => ![.inl (p.1 0), .inl (p.1 1), .inr (p.2 0), .inr (p.2 1), .inr (p.2 2)]) ?_ ?_ ?_
  · rintro ⟨c, s⟩ -
    rw [mem_filter, tipA, Fintype.mem_piFinset]
    refine ⟨fun i => ?_, fun i j h => ?_⟩
    · fin_cases i <;> simp [crke, stevke]
    · fin_cases i <;> fin_cases j <;> simp_all
  · rintro ⟨c, s⟩ - ⟨c', s'⟩ - h
    have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2; have h3 := congrFun h 3; have h4 := congrFun h 4
    simp at h0 h1 h2 h3 h4
    refine Prod.ext (DFunLike.ext _ _ fun i => ?_) (DFunLike.ext _ _ fun i => ?_) <;> fin_cases i <;> assumption
  · intro w hw
    obtain ⟨hA, hi⟩ := mem_filter.1 hw
    rw [tipA, Fintype.mem_piFinset] at hA
    obtain ⟨a, -, ha⟩ := mem_map.1 (hA 0); obtain ⟨b, -, hb⟩ := mem_map.1 (hA 1)
    obtain ⟨c, -, hc⟩ := mem_map.1 (hA 2); obtain ⟨d, -, hd⟩ := mem_map.1 (hA 3); obtain ⟨f, -, hf⟩ := mem_map.1 (hA 4)
    change Sum.inl a = w 0 at ha; change Sum.inl b = w 1 at hb; change Sum.inr c = w 2 at hc
    change Sum.inr d = w 3 at hd; change Sum.inr f = w 4 at hf
    have hab : a ≠ b := fun e => absurd (hi 0 1 (by rw [← ha, ← hb, e])) (by decide)
    have hcd : c ≠ d := fun e => absurd (hi 2 3 (by rw [← hc, ← hd, e])) (by decide)
    have hcf : c ≠ f := fun e => absurd (hi 2 4 (by rw [← hc, ← hf, e])) (by decide)
    have hdf : d ≠ f := fun e => absurd (hi 3 4 (by rw [← hd, ← hf, e])) (by decide)
    refine ⟨(⟨![a, b], ?_⟩, ⟨![c, d, f], ?_⟩), mem_univ _, ?_⟩
    · intro i j h; fin_cases i <;> fin_cases j <;> simp_all
    · intro i j h; fin_cases i <;> fin_cases j <;> simp_all
    · funext i; fin_cases i <;> assumption

/-- Pomožno: oznak tipa B brez ponovitev je toliko kot injektivnih izborov 3 črk in 2 števk.
pomozno -/
theorem tipB_brez : #(tipB.filter razlicni) = Fintype.card ((Fin 3 ↪ Fin 25) × (Fin 2 ↪ Fin 10)) := by
  rw [← card_univ]
  refine Eq.symm ?_
  refine card_bij (fun p _ => ![.inl (p.1 0), .inl (p.1 1), .inl (p.1 2), .inr (p.2 0), .inr (p.2 1)]) ?_ ?_ ?_
  · rintro ⟨c, s⟩ -
    rw [mem_filter, tipB, Fintype.mem_piFinset]
    refine ⟨fun i => ?_, fun i j h => ?_⟩
    · fin_cases i <;> simp [crke, stevke]
    · fin_cases i <;> fin_cases j <;> simp_all
  · rintro ⟨c, s⟩ - ⟨c', s'⟩ - h
    have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2; have h3 := congrFun h 3; have h4 := congrFun h 4
    simp at h0 h1 h2 h3 h4
    refine Prod.ext (DFunLike.ext _ _ fun i => ?_) (DFunLike.ext _ _ fun i => ?_) <;> fin_cases i <;> assumption
  · intro w hw
    obtain ⟨hA, hi⟩ := mem_filter.1 hw
    rw [tipB, Fintype.mem_piFinset] at hA
    obtain ⟨a, -, ha⟩ := mem_map.1 (hA 0); obtain ⟨b, -, hb⟩ := mem_map.1 (hA 1)
    obtain ⟨c, -, hc⟩ := mem_map.1 (hA 2); obtain ⟨d, -, hd⟩ := mem_map.1 (hA 3); obtain ⟨f, -, hf⟩ := mem_map.1 (hA 4)
    change Sum.inl a = w 0 at ha; change Sum.inl b = w 1 at hb; change Sum.inl c = w 2 at hc
    change Sum.inr d = w 3 at hd; change Sum.inr f = w 4 at hf
    have hab : a ≠ b := fun e => absurd (hi 0 1 (by rw [← ha, ← hb, e])) (by decide)
    have hac : a ≠ c := fun e => absurd (hi 0 2 (by rw [← ha, ← hc, e])) (by decide)
    have hbc : b ≠ c := fun e => absurd (hi 1 2 (by rw [← hb, ← hc, e])) (by decide)
    have hdf : d ≠ f := fun e => absurd (hi 3 4 (by rw [← hd, ← hf, e])) (by decide)
    refine ⟨(⟨![a, b, c], ?_⟩, ⟨![d, f], ?_⟩), mem_univ _, ?_⟩
    · intro i j h; fin_cases i <;> fin_cases j <;> simp_all
    · intro i j h; fin_cases i <;> fin_cases j <;> simp_all
    · funext i; fin_cases i <;> assumption

/-- Naloga 1, korak 4: oznaka nima ponovitev natanko tedaj, ko se ne ponovita ne črka ne števka; dejanskih oznak tipa A brez ponovitev je 432 000.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-a-brez
besedilo: »Brez ponovitev se črka ne more ponoviti s števko, zato črke in števke izbiramo ločeno. Pri vsakem naslednjem znaku iste vrste je ena možnost manj, ne glede na to, kateri znaki so bili izbrani prej. Tip A: $25 \cdot 24 \cdot 10 \cdot 9 \cdot 8 = 432\,000$.« -/
theorem naloga1_a_brez : (∀ (c : Fin 2 → Fin 25) (s : Fin 3 → Fin 10),
      Function.Injective (Sum.map c s) ↔ Function.Injective c ∧ Function.Injective s) ∧
    #(tipA.filter razlicni) = 25 * 24 * 10 * 9 * 8 ∧ 25 * 24 * 10 * 9 * 8 = 432000 := by
  refine ⟨fun c s => Sum.map_injective, ?_, by norm_num⟩
  rw [tipA_brez, Fintype.card_prod, Fintype.card_embedding_eq, Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin,
    Fintype.card_fin, Fintype.card_fin]
  norm_num [Nat.descFactorial]

/-- Naloga 1, korak 5: dejanskih oznak tipa B brez ponovitev je 1 242 000.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-b-brez
besedilo: »Tip B: $25 \cdot 24 \cdot 23 \cdot 10 \cdot 9 = 1\,242\,000$.« -/
theorem naloga1_b_brez : #(tipB.filter razlicni) = 25 * 24 * 23 * 10 * 9 ∧
    25 * 24 * 23 * 10 * 9 = 1242000 := by
  refine ⟨?_, by norm_num⟩
  rw [tipB_brez, Fintype.card_prod, Fintype.card_embedding_eq, Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin,
    Fintype.card_fin, Fintype.card_fin]
  norm_num [Nat.descFactorial]

/-- Naloga 1, korak 6: med vsemi oznakami obeh tipov jih je brez ponovitev 1 674 000.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-brez
besedilo: »Skupaj brez ponovitev: $432\,000 + 1\,242\,000 = 1\,674\,000$ oznak.« -/
theorem naloga1_brez : #((tipA ∪ tipB).filter razlicni) = 432000 + 1242000 ∧ 432000 + 1242000 = 1674000 := by
  rw [filter_union, card_union_of_disjoint (disjoint_filter_filter naloga1_vse.2.2.1), naloga1_a_brez.2.1, naloga1_b_brez.1]
  norm_num

/-- Naloga 1, korak 7: prvi znak je črka, zadnji števka; predalov je 250.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-predali
besedilo: »Za del (c) so postaje predmeti, predali pa pari (prva črka, zadnja števka). Pri obeh tipih je prvi znak črka in zadnji števka, zato je predalov $25 \cdot 10 = 250$.« -/
theorem naloga1_predali : (∀ w ∈ tipA ∪ tipB, w 0 ∈ crke ∧ w 4 ∈ stevke) ∧ Fintype.card (Fin 25 × Fin 10) = 25 * 10 ∧
    25 * 10 = 250 := by
  refine ⟨fun w hw => ?_, by simp, rfl⟩
  rcases mem_union.mp hw with h | h
  · exact ⟨Fintype.mem_piFinset.mp h 0, Fintype.mem_piFinset.mp h 4⟩
  · exact ⟨Fintype.mem_piFinset.mp h 0, Fintype.mem_piFinset.mp h 4⟩
example := naloga1_predali.1 zgledA (mem_union_left _ zgledA_ok)

/-- Naloga 1, korak 8: z največ 3 postajami na predal jih je največ 750; 750 različnih oznak se res da tako razporediti.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-750
besedilo: »Če so v vsakem predalu največ $3$ postaje, je postaj največ $250 \cdot 3 = 750$. Tako razporeditev res lahko sestavimo, ker je v vsakem predalu dovolj različnih oznak, zato $750$ postaj še ne zadošča.« -/
theorem naloga1_750 : (∀ n, ∀ f : Fin n → Fin 25 × Fin 10, (∀ y, #(predal f y) ≤ 3) → n ≤ 250 * 3) ∧ 250 * 3 = 750 ∧
    ∃ w : Fin 750 → Fin 5 → Znak, Function.Injective w ∧ (∀ i, w i ∈ tipA) ∧
      ∀ (c : Fin 25) (s : Fin 10), #(univ.filter fun i => w i 0 = .inl c ∧ w i 4 = .inr s) ≤ 3 := by
  refine ⟨fun n f h => by simpa using najvec f 3 h, rfl, ?_⟩
  refine ⟨fun i => ![.inl ⟨i.val % 25, by omega⟩, .inl ⟨i.val / 250, by omega⟩, .inr 0, .inr 0,
    .inr ⟨i.val / 25 % 10, by omega⟩], fun i j h => ?_, fun i => ?_, fun c s => ?_⟩
  · have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h4 := congrFun h 4
    simp at h0 h1 h4
    ext; omega
  · exact je_tipA _ _ _ _ _
  · refine (Finset.card_le_card_of_injOn (fun i => i.val / 250) (t := range 3) (fun i _ => ?_) ?_).trans (by simp)
    · simp; omega
    · intro i hi j hj h
      simp [Fin.ext_iff] at hi hj h
      ext; omega
example := naloga1_750.1 2 (fun _ => (0, 0)) (fun _ => (card_filter_le _ _).trans (by simp))

/-- Naloga 1, korak 9: pri 751 postajah so v nekem predalu vsaj 4.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-751
besedilo: »Pri $751$ postajah so v nekem predalu vsaj $\left\lceil \frac{751}{250} \right\rceil = 4$ postaje.« -/
theorem naloga1_751 : ⌈(751 / 250 : ℚ)⌉₊ = 4 ∧ ∀ f : Fin 751 → Fin 25 × Fin 10, ∃ y, 4 ≤ #(predal f y) :=
  ⟨by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num, fun f => vsaj f 3 (by simp)⟩

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga1-odgovor
besedilo: »Odgovor: (a) $2\,187\,500$ oznak, (b) $1\,674\,000$ oznak, (c) najmanj $751$ postaj.« -/
theorem naloga1_odgovor : #(tipA ∪ tipB) = 2187500 ∧
    #((tipA ∪ tipB).filter razlicni) = 1674000 ∧
    (∀ f : Fin 751 → Fin 25 × Fin 10, ∃ y, 4 ≤ #(predal f y)) ∧
    ∃ w : Fin 750 → Fin 5 → Znak, Function.Injective w ∧ (∀ i, w i ∈ tipA) ∧
      ∀ (c : Fin 25) (s : Fin 10), #(univ.filter fun i => w i 0 = .inl c ∧ w i 4 = .inr s) ≤ 3 :=
  ⟨naloga1_vse.2.2.2.1.trans naloga1_vse.2.2.2.2, naloga1_brez.1.trans naloga1_brez.2, naloga1_751.2, naloga1_750.2.2⟩

/-! ## Naloga 2 -/

/-- Zgled mreže iz naloge 2: skupine po 4, 4, 6 in 6 postaj, v skupini vsaka z vsako. -/
abbrev mreza20 : SimpleGraph (Fin 20) :=
  SimpleGraph.fromRel fun x y => (x.val < 4 ↔ y.val < 4) ∧ (x.val < 8 ↔ y.val < 8) ∧ (x.val < 14 ↔ y.val < 14)

/-- Pomožno: zgled mreže ima stopnje 3 ali 5 in 42 zvez.
pomozno -/
theorem mreza20_ok : (∀ v, mreza20.degree v = 3 ∨ mreza20.degree v = 5) ∧ #mreza20.edgeFinset = 42 := by
  have h : ∑ v, mreza20.degree v = 84 := by decide +kernel
  exact ⟨by decide +kernel, by have := rokovanje mreza20; omega⟩

/-- Pomožno: število postaj stopnje 3 in 5 ter vsota stopenj.
pomozno -/
theorem stopnje35 {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3 ∨ G.degree v = 5) :
    #(univ.filter fun v => G.degree v = 3) + #(univ.filter fun v => G.degree v = 5) = n ∧
    ∑ v, G.degree v = 3 * #(univ.filter fun v => G.degree v = 3) + 5 * #(univ.filter fun v => G.degree v = 5) := by
  have e : (univ.filter fun v => G.degree v = 5) = univ.filter fun v => ¬ G.degree v = 3 := by
    ext v; have := h v; simp only [mem_filter, Finset.mem_univ, true_and]; omega
  constructor
  · rw [e, card_filter_add_card_filter_not]; simp
  · rw [← Finset.sum_filter_add_sum_filter_not univ (fun v => G.degree v = 3), ← e,
      Finset.sum_congr rfl fun v hv => (mem_filter.mp hv).2,
      Finset.sum_congr rfl (g := fun _ => 5) fun v hv => (mem_filter.mp hv).2]
    simp [mul_comm]

/-- Naloga 2, korak 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-vseh
besedilo: »Naj bo $a$ število postaj s $3$ zvezami in $b$ število postaj s $5$ zvezami. Velja $a + b = 20$.« -/
theorem naloga2_vseh (G : SimpleGraph (Fin 20)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3 ∨ G.degree v = 5) (a b : ℕ)
    (ha : a = #(univ.filter fun v => G.degree v = 3)) (hb : b = #(univ.filter fun v => G.degree v = 5)) : a + b = 20 := by
  rw [ha, hb]; exact (stopnje35 G h).1
example := naloga2_vseh mreza20 mreza20_ok.1 _ _ rfl rfl

/-- Naloga 2, korak 2.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-vsota
besedilo: »Dvojno preštevanje parov (postaja, zveza): vsota stopenj je $3a + 5b$, po drugi strani pa $2|E| = 2 \cdot 42 = 84$. Torej $3a + 5b = 84$.« -/
theorem naloga2_vsota (G : SimpleGraph (Fin 20)) [DecidableRel G.Adj] (h : ∀ v, G.degree v = 3 ∨ G.degree v = 5)
    (hE : #G.edgeFinset = 42) (a b : ℕ)
    (ha : a = #(univ.filter fun v => G.degree v = 3)) (hb : b = #(univ.filter fun v => G.degree v = 5)) :
    ∑ v, G.degree v = 3 * a + 5 * b ∧ 2 * #G.edgeFinset = 2 * 42 ∧ 2 * 42 = 84 ∧ 3 * a + 5 * b = 84 := by
  have h1 := (stopnje35 G h).2
  have h2 := rokovanje G
  rw [ha, hb]
  omega
example := naloga2_vsota mreza20 mreza20_ok.1 mreza20_ok.2 _ _ rfl rfl

/-- Naloga 2, korak 3.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-resitev
besedilo: »Vstavimo $a = 20 - b$: $60 + 2b = 84$, zato $b = 12$ in $a = 8$.« -/
theorem naloga2_resitev (a b : ℤ) : (a + b = 20 ∧ 3 * a + 5 * b = 84 ↔ a = 20 - b ∧ 60 + 2 * b = 84) ∧
    (a = 20 - b ∧ 60 + 2 * b = 84 ↔ b = 12 ∧ a = 8) := by omega

/-- Naloga 2, korak 4.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-preizkus
besedilo: »Preizkus: $3 \cdot 8 + 5 \cdot 12 = 84$.« -/
theorem naloga2_preizkus : 3 * 8 + 5 * 12 = 84 := by norm_num

/-- Naloga 2, korak 5: mreže z 21 postajami in stopnjami 3 ali 5 ni; vsota bi bila liha.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-b
besedilo: »Del (b): pri $21$ postajah bi bila vsota stopenj vsota $21$ lihih števil, torej liha. Vsota stopenj je vedno $2|E|$, torej soda. Taka mreža ne obstaja.« -/
theorem naloga2_b : (∀ d : Fin 21 → ℕ, (∀ v, d v = 3 ∨ d v = 5) → Odd (∑ v, d v)) ∧
    (∀ {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], Even (∑ v, G.degree v)) ∧
    ∀ (G : SimpleGraph (Fin 21)) [DecidableRel G.Adj], ¬ ∀ v, G.degree v = 3 ∨ G.degree v = 5 := by
  have h1 : ∀ d : Fin 21 → ℕ, (∀ v, d v = 3 ∨ d v = 5) → Odd (∑ v, d v) := by
    intro d hd
    rw [Finset.odd_sum_iff_odd_card_odd, filter_true_of_mem fun v _ => by rcases hd v with h | h <;> rw [h] <;> decide]
    simp; decide
  have h2 : ∀ {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], Even (∑ v, G.degree v) := fun G _ => by
    rw [rokovanje G]; exact even_two_mul _
  exact ⟨h1, h2, fun G _ h => Nat.not_even_iff_odd.mpr (h1 _ h) (h2 G)⟩
example := naloga2_b.1 (fun _ => 3) (fun _ => .inl rfl)

/-- Naloga 2, korak 6: stopnja je eno od števil 0, …, m - 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-stopnja
besedilo: »Stopnja vsake postaje je eno od števil $0, 1, \dots, m - 1$, ker je postaja povezana z največ $m - 1$ drugimi.« -/
theorem naloga2_stopnja (m : ℕ) (_hm : 2 ≤ m) (G : SimpleGraph (Fin m)) [DecidableRel G.Adj] (v : Fin m) :
    G.degree v ∈ range m ∧ G.degree v ≤ m - 1 := by
  have := G.degree_lt_card_verts v
  rw [Fintype.card_fin] at this
  exact ⟨mem_range.mpr this, by omega⟩
example := naloga2_stopnja 20 (by norm_num) mreza20 0

/-- Naloga 2, korak 7: stopnji 0 in m - 1 se ne pojavita hkrati.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-nic-in-vse
besedilo: »Stopnji $0$ in $m - 1$ se ne moreta pojaviti hkrati« -/
theorem naloga2_nic_in_vse (m : ℕ) (hm : 2 ≤ m) (G : SimpleGraph (Fin m)) [DecidableRel G.Adj] :
    ¬ ((∃ u, G.degree u = 0) ∧ ∃ v, G.degree v = m - 1) := by
  rintro ⟨⟨u, hu⟩, v, hv⟩
  have huv : v ≠ u := by rintro rfl; omega
  have h1 : G.neighborFinset v = univ.erase v := by
    refine eq_of_subset_of_card_le (fun w hw => ?_) ?_
    · rw [G.mem_neighborFinset] at hw; simp [hw.ne']
    · rw [card_erase_of_mem (Finset.mem_univ v), card_univ, Fintype.card_fin, G.card_neighborFinset_eq_degree, hv]
  have h2 : u ∈ G.neighborFinset v := by rw [h1]; simp [huv.symm]
  rw [G.mem_neighborFinset] at h2
  have h3 : v ∈ G.neighborFinset u := (G.mem_neighborFinset u v).mpr h2.symm
  rw [Finset.card_eq_zero.mp ((G.card_neighborFinset_eq_degree u).trans hu)] at h3
  exact absurd h3 (Finset.notMem_empty v)
example := naloga2_nic_in_vse 20 (by norm_num) mreza20

/-- Naloga 2, korak 8: dve postaji imata enako stopnjo; različnih vrednosti je največ m - 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-enaki
besedilo: »Med stopnjami postaj je zato največ $m - 1$ različnih vrednosti. Postaje so predmeti, vrednosti stopenj predali; ker je $m > m - 1$, imata po Dirichletovem načelu dve postaji enako stopnjo.« -/
theorem naloga2_enaki (m : ℕ) (hm : 2 ≤ m) (G : SimpleGraph (Fin m)) [DecidableRel G.Adj] :
    #(univ.image fun v => G.degree v) ≤ m - 1 ∧ m - 1 < m ∧ ∃ u v, u ≠ v ∧ G.degree u = G.degree v := by
  have h1 : #(univ.image fun v => G.degree v) ≤ m - 1 := by
    by_contra hc
    have hs : (univ.image fun v => G.degree v) ⊆ range m := by
      intro d hd
      obtain ⟨v, -, rfl⟩ := mem_image.mp hd
      exact (naloga2_stopnja m hm G v).1
    have he := eq_of_subset_of_card_le hs (by rw [card_range]; omega)
    have h0 : 0 ∈ univ.image fun v => G.degree v := by rw [he]; simp; omega
    have h2 : m - 1 ∈ univ.image fun v => G.degree v := by rw [he]; simp; omega
    obtain ⟨u, -, hu⟩ := mem_image.mp h0
    obtain ⟨v, -, hv⟩ := mem_image.mp h2
    exact naloga2_nic_in_vse m hm G ⟨⟨u, hu⟩, v, hv⟩
  refine ⟨h1, by omega, ?_⟩
  obtain ⟨u, -, v, -, huv, h⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := (univ : Finset (Fin m))) (t := univ.image fun v => G.degree v) (f := fun v => G.degree v)
    (by rw [card_univ, Fintype.card_fin]; omega) (fun v hv => mem_coe.mpr (mem_image_of_mem _ (mem_coe.mp hv)))
  exact ⟨u, v, huv, h⟩
example := naloga2_enaki 20 (by norm_num) mreza20

/-- Naloga 2, odgovor.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga2-odgovor
besedilo: »Odgovor: (a) $8$ postaj ima $3$ zveze, $12$ postaj jih ima $5$; (b) ne, ker bi bila vsota stopenj liha« -/
theorem naloga2_odgovor : (∀ (G : SimpleGraph (Fin 20)) [DecidableRel G.Adj], (∀ v, G.degree v = 3 ∨ G.degree v = 5) →
      #G.edgeFinset = 42 → #(univ.filter fun v => G.degree v = 3) = 8 ∧ #(univ.filter fun v => G.degree v = 5) = 12) ∧
    (∀ d : Fin 21 → ℕ, (∀ v, d v = 3 ∨ d v = 5) → Odd (∑ v, d v)) ∧
    ∀ (G : SimpleGraph (Fin 21)) [DecidableRel G.Adj], ¬ ∀ v, G.degree v = 3 ∨ G.degree v = 5 := by
  refine ⟨fun G _ h hE => ?_, naloga2_b.1, naloga2_b.2.2⟩
  have h1 := naloga2_vseh G h _ _ rfl rfl
  have h2 := (naloga2_vsota G h hE _ _ rfl rfl).2.2.2
  omega
example := naloga2_odgovor.1 mreza20 mreza20_ok.1 mreza20_ok.2

/-! ## Naloga 3 -/

/-- Naloga 3, korak 1: posplošeno Dirichletovo načelo.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-izrek
besedilo: »Izrek: če $n$ predmetov razporedimo v $k$ predalov ($n$ in $k$ sta naravni števili), je v nekem predalu vsaj $\left\lceil \frac{n}{k} \right\rceil$ predmetov.« -/
theorem naloga3_izrek (n k : ℕ) (hk : 0 < k) (f : Fin n → Fin k) : ∃ y, ⌈(n : ℚ) / k⌉₊ ≤ #(predal f y) :=
  (dirichlet n k hk f).2
example := naloga3_izrek 7 3 (by norm_num) ![0, 0, 1, 1, 2, 2, 0]

/-- Naloga 3, korak 3.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-strop
besedilo: »Za zgornji celi del velja $\left\lceil \frac{n}{k} \right\rceil < \frac{n}{k} + 1$, torej $\left\lceil \frac{n}{k} \right\rceil - 1 < \frac{n}{k}$.« -/
theorem naloga3_strop (n k : ℕ) : (⌈(n : ℚ) / k⌉₊ : ℚ) < n / k + 1 ∧ (⌈(n : ℚ) / k⌉₊ : ℚ) - 1 < n / k := by
  have h := Nat.ceil_lt_add_one (a := (n : ℚ) / k) (by positivity)
  exact ⟨h, by linarith⟩

/-- Naloga 3, korak 4: s takimi predali bi bilo predmetov manj kot n, zato taka razporeditev ne obstaja.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-protislovje
besedilo: »Vseh predmetov bi bilo tedaj največ $k\left(\left\lceil \frac{n}{k} \right\rceil - 1\right) < k \cdot \frac{n}{k} = n$. To je v protislovju s tem, da je predmetov $n$. Izrek je dokazan.« -/
theorem naloga3_protislovje (n k : ℕ) (hk : 0 < k) : (k : ℚ) * ((⌈(n : ℚ) / k⌉₊ : ℚ) - 1) < k * (n / k) ∧
    (k : ℚ) * (n / k) = n ∧ ∀ f : Fin n → Fin k, ¬ ∀ y, (#(predal f y) : ℚ) ≤ (⌈(n : ℚ) / k⌉₊ : ℚ) - 1 := by
  have h0 : (0 : ℚ) < k := by exact_mod_cast hk
  refine ⟨mul_lt_mul_of_pos_left (naloga3_strop n k).2 h0, mul_div_cancel₀ _ h0.ne', fun f h => ?_⟩
  obtain ⟨y, hy⟩ := naloga3_izrek n k hk f
  have h1 := h y
  have h2 : (⌈(n : ℚ) / k⌉₊ : ℚ) ≤ #(predal f y) := by exact_mod_cast hy
  linarith
example := naloga3_protislovje 7 3 (by norm_num)

/-- Pomožno: pri delitvi po vrsti dobi vsak predal ⌊n/k⌋ ali ⌈n/k⌉ predmetov.
pomozno -/
theorem delitev (n k : ℕ) (hk : 0 < k) (y : Fin k) :
    #(predal (fun i : Fin n => (⟨i % k, Nat.mod_lt _ hk⟩ : Fin k)) y) = ⌊(n : ℚ) / k⌋₊ ∨
      #(predal (fun i : Fin n => (⟨i % k, Nat.mod_lt _ hk⟩ : Fin k)) y) = ⌈(n : ℚ) / k⌉₊ := by
  have h : #(predal (fun x : Fin n => (⟨x % k, Nat.mod_lt _ hk⟩ : Fin k)) y) = n.count (· ≡ y [MOD k]) := by
    rw [predal, Nat.count_eq_card_filter_range]
    refine card_bij (fun x _ => x.1) (fun x hx => ?_) (fun _ _ _ _ e => Fin.ext e) fun m hm => ?_
    · have := congrArg Fin.val (mem_filter.1 hx).2
      exact mem_filter.2 ⟨mem_range.2 x.2, by rw [Nat.ModEq, Nat.mod_eq_of_lt y.2]; exact this⟩
    · obtain ⟨h1, h2⟩ := mem_filter.1 hm
      rw [Nat.ModEq, Nat.mod_eq_of_lt y.2] at h2
      exact ⟨⟨m, mem_range.1 h1⟩, mem_filter.2 ⟨Finset.mem_univ _, Fin.ext h2⟩, rfl⟩
  rw [h]
  rw [Nat.count_modEq_card _ hk]
  have hq : (0 : ℚ) < k := by exact_mod_cast hk
  have hn : (n : ℚ) = k * (n / k : ℕ) + (n % k : ℕ) := by exact_mod_cast (Nat.div_add_mod n k).symm
  have hm : ((n % k : ℕ) : ℚ) < k := by exact_mod_cast Nat.mod_lt n hk
  split_ifs with h1
  · right
    have h0 : (0 : ℚ) < (n % k : ℕ) := by exact_mod_cast (Nat.zero_le _).trans_lt h1
    refine ((Nat.ceil_eq_iff (Nat.succ_ne_zero _)).2 ⟨?_, ?_⟩).symm
    · rw [Nat.succ_eq_add_one, Nat.add_sub_cancel, lt_div_iff₀ hq]; linarith [mul_comm (k : ℚ) (n / k : ℕ)]
    · rw [div_le_iff₀ hq, Nat.succ_eq_add_one, Nat.cast_add, Nat.cast_one]; linarith [mul_comm (k : ℚ) (n / k : ℕ)]
  · left; rw [add_zero, Nat.floor_div_eq_div]

/-- Naloga 3, korak 5: če predmete delimo po vrsti (i-ti gre v predal i mod k), ima vsak predal ⌊n/k⌋ ali ⌈n/k⌉ predmetov, števili v dveh predalih se razlikujeta za največ 1, noben jih nima več kot ⌈n/k⌉; večjega števila zato ni mogoče zagotoviti.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-meja
besedilo: »Števili predmetov v dveh predalih se tedaj razlikujeta za največ $1$, zato ima vsak predal $\left\lfloor \frac{n}{k} \right\rfloor$ ali $\left\lceil \frac{n}{k} \right\rceil$ predmetov. Noben predal jih nima več kot $\left\lceil \frac{n}{k} \right\rceil$, torej večjega števila ne moremo zagotoviti.« -/
theorem naloga3_meja (n k : ℕ) (hk : 0 < k) : (∃ f : Fin n → Fin k, (∀ i, (f i : ℕ) = i % k) ∧
      (∀ y z, #(predal f y) ≤ #(predal f z) + 1) ∧
      (∀ y, (#(predal f y) = ⌊(n : ℚ) / k⌋₊ ∨ #(predal f y) = ⌈(n : ℚ) / k⌉₊)) ∧ ∀ y, #(predal f y) ≤ ⌈(n : ℚ) / k⌉₊) ∧
    ∀ m, ((∀ f : Fin n → Fin k, ∃ y, m ≤ #(predal f y)) ↔ m ≤ ⌈(n : ℚ) / k⌉₊) := by
  have h1 := Nat.floor_le_ceil ((n : ℚ) / k)
  have h2 := Nat.ceil_le_floor_add_one ((n : ℚ) / k)
  have h3 := delitev n k hk
  have h4 : ∀ y, #(predal (fun i : Fin n => (⟨i % k, Nat.mod_lt _ hk⟩ : Fin k)) y) ≤ ⌈(n : ℚ) / k⌉₊ := fun y => by
    rcases h3 y with h | h <;> omega
  refine ⟨⟨_, fun _ => rfl, fun y z => ?_, h3, h4⟩, fun m => ⟨fun h => ?_, fun h f => ?_⟩⟩
  · rcases h3 y with h | h <;> rcases h3 z with h' | h' <;> omega
  · obtain ⟨y, hy⟩ := h fun i => ⟨i % k, Nat.mod_lt _ hk⟩
    exact hy.trans (h4 y)
  · obtain ⟨y, hy⟩ := naloga3_izrek n k hk f
    exact ⟨y, h.trans hy⟩
example := naloga3_meja 7 3 (by norm_num)

/-- Naloga 3, korak 6: k(r - 1) predmetov lahko razdelimo natanko po r - 1.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-ne-zadosca
besedilo: »Najmanjši $n$ za $r$ predmetov v nekem predalu: pri $n = k(r - 1)$ lahko damo v vsak predal natanko $r - 1$ predmetov, zato to še ne zadošča.« -/
theorem naloga3_ne_zadosca (k r : ℕ) : ∃ f : Fin (k * (r - 1)) → Fin k, ∀ y, #(predal f y) = r - 1 := by
  refine ⟨fun i => (finProdFinEquiv.symm i).1, fun y => ?_⟩
  have e : predal (fun i : Fin (k * (r - 1)) => (finProdFinEquiv.symm i).1) y =
      univ.map ⟨fun j : Fin (r - 1) => finProdFinEquiv (y, j), fun a b h => by simpa using h⟩ := by
    ext i
    simp only [predal, mem_filter, Finset.mem_univ, true_and, mem_map]
    constructor
    · rintro rfl; exact ⟨(finProdFinEquiv.symm i).2, finProdFinEquiv.apply_symm_apply i⟩
    · rintro ⟨j, rfl⟩; exact congrArg Prod.fst (finProdFinEquiv.symm_apply_apply (y, j))
  rw [e, card_map, card_univ, Fintype.card_fin]

/-- Naloga 3, korak 7: pri n = k(r - 1) + 1 je zgornji celi del enak r in nek predal ima vsaj r predmetov.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-zadosca
besedilo: »Pri $n = k(r - 1) + 1$ je $\frac{n}{k} = r - 1 + \frac{1}{k}$, zato $\left\lceil \frac{n}{k} \right\rceil = r$ in po izreku ima neki predal vsaj $r$ predmetov.« -/
theorem naloga3_zadosca (k r n : ℕ) (hk : 0 < k) (hr : 1 ≤ r) (hn : n = k * (r - 1) + 1) :
    (n : ℚ) / k = r - 1 + 1 / k ∧ ⌈(n : ℚ) / k⌉₊ = r ∧ ∀ f : Fin n → Fin k, ∃ y, r ≤ #(predal f y) := by
  have h0 : (0 : ℚ) < k := by exact_mod_cast hk
  have h1 : (n : ℚ) / k = r - 1 + 1 / k := by
    rw [hn]; push_cast [Nat.cast_sub hr]; field_simp
  have h2 : ⌈(n : ℚ) / k⌉₊ = r := by
    rw [Nat.ceil_eq_iff (by omega), h1, Nat.cast_sub hr]
    have h3 : (1 : ℚ) / k ≤ 1 := by rw [div_le_one h0]; exact_mod_cast hk
    have h4 : (0 : ℚ) < 1 / k := by positivity
    push_cast
    constructor <;> linarith
  exact ⟨h1, h2, fun f => h2 ▸ naloga3_izrek n k hk f⟩
example := naloga3_zadosca 3 4 10 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 3, korak 8: najmanjše število predmetov je k(r - 1) + 1; za k = 3, r = 4 je 10.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#naloga3-odgovor
besedilo: »Odgovor: potrebuješ najmanj $k(r - 1) + 1$ predmetov. Za $k = 3$ simbole in $r = 4$ je to $3 \cdot 3 + 1 = 10$ dni, kot v razlagi.« -/
theorem naloga3_odgovor (k r : ℕ) (hk : 0 < k) (hr : 1 ≤ r) :
    IsLeast {n | ∀ f : Fin n → Fin k, ∃ y, r ≤ #(predal f y)} (k * (r - 1) + 1) ∧ 3 * (4 - 1) + 1 = 3 * 3 + 1 ∧
    3 * 3 + 1 = 10 := by
  refine ⟨⟨(naloga3_zadosca k r _ hk hr rfl).2.2, fun n hn => ?_⟩, rfl, rfl⟩
  by_contra hc
  have hle : n ≤ k * (r - 1) := by omega
  obtain ⟨f, hf⟩ := naloga3_ne_zadosca k r
  obtain ⟨y, hy⟩ := hn (f ∘ Fin.castLE hle)
  have h1 : #(predal (f ∘ Fin.castLE hle) y) ≤ #(predal f y) :=
    Finset.card_le_card_of_injOn (Fin.castLE hle) (fun i hi => by simpa [predal] using hi)
      (Fin.castLE_injective hle).injOn
  rw [hf y] at h1
  omega
example := naloga3_odgovor 3 4 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Gesla z 2 znakoma.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#gesla-dva
besedilo: »Dva znaka: prvi znak $10$ možnosti, drugi znak $10$ možnosti, po produktu $10 \cdot 10 = 100$.« -/
theorem gesla_dva : Fintype.card (Fin 2 → Fin 10) = 10 * 10 ∧ 10 * 10 = 100 := by simp

/-- Gesla s 3 znaki.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#gesla-trije
besedilo: »Trije znaki: $10 \cdot 10 \cdot 10 = 1000$.« -/
theorem gesla_trije : Fintype.card (Fin 3 → Fin 10) = 10 * 10 * 10 ∧ 10 * 10 * 10 = 1000 := by simp

/-- Vsa gesla.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#gesla-vsota
besedilo: »Primera združi po vsoti: $100 + 1000 = 1100$.« -/
theorem gesla_vsota : Fintype.card ((Fin 2 → Fin 10) ⊕ (Fin 3 → Fin 10)) = 100 + 1000 ∧ 100 + 1000 = 1100 := by simp

/-- 1101 postaja: dve imata enako geslo.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#gesla-dirichlet
besedilo: »Preizkus z Dirichletom: če $1101$ postaj dobi gesla, imata zagotovo dve enako geslo, ker je $1101 > 1100$.« -/
theorem gesla_dirichlet : 1101 > 1100 ∧
    ∀ g : Fin 1101 → (Fin 2 → Fin 10) ⊕ (Fin 3 → Fin 10), ∃ i j, i ≠ j ∧ g i = g j :=
  ⟨by norm_num, fun g => Fintype.exists_ne_map_eq_of_card_lt g (by simp)⟩

/-- Zgodba: tedenskih vzorcev je 2187.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#zgodba-teden
besedilo: »da jih bo $3^7 = 2187$« -/
theorem zgodba_teden : Fintype.card (Fin 7 → Fin 3) = 3 ^ 7 ∧ 3 ^ 7 = 2187 := by simp

/-- Zgodba: 4 · 90 in 4 · 91 je premalo za 365, zato ima ena vrsta vsaj 92 dni.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#zgodba-leto
besedilo: »$4 \cdot 90 = 360 < 365$, torej je vsaj ena vrsta imela več kot $90$ dni. Ker je tudi $4 \cdot 91 = 364$ premalo, je ena vrsta zagotovo imela vsaj $92$ dni.« -/
theorem zgodba_leto : 4 * 90 = 360 ∧ 360 < 365 ∧ (∀ f : Fin 365 → Fin 4, ∃ y, 90 < #(predal f y)) ∧ 4 * 91 = 364 ∧
    364 < 365 ∧ ∀ f : Fin 365 → Fin 4, ∃ y, 92 ≤ #(predal f y) :=
  ⟨rfl, by norm_num, fun f => vsaj f 90 (by simp), rfl, by norm_num, primer2_odgovor⟩

/-- Bolj natančno: oštevilčenje (i, j) ↦ (i - 1)|B| + j je bijekcija (indeksi od 1); za k množic velja produkt.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#natancno-produkt
besedilo: »**Produkt.** Preslikava $A \times B \to \{1, \dots, |A| \cdot |B|\}$, $(a_i, b_j) \mapsto (i - 1)|B| + j$, je bijekcija; od tod $|A \times B| = |A| \cdot |B|$. Za $k$ množic sledi z indukcijo po $k$.« -/
theorem natancno_produkt (a b : ℕ) : (∃ e : Fin a × Fin b ≃ Fin (a * b),
      ∀ p, (e p).val + 1 = (p.1.val + 1 - 1) * b + (p.2.val + 1)) ∧
    (∀ {α β : Type} (A : Finset α) (B : Finset β), #(A ×ˢ B) = #A * #B) ∧
    ∀ (k : ℕ) (S : Fin k → Finset ℕ), #(Fintype.piFinset S) = ∏ i, #(S i) := by
  refine ⟨⟨finProdFinEquiv, fun p => ?_⟩, fun A B => card_product A B, fun k S => Fintype.card_piFinset S⟩
  rw [finProdFinEquiv_apply_val, Nat.add_sub_cancel]
  ring

/-- Bolj natančno: načelo vsote za dve in k paroma disjunktnih množic.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#natancno-vsota
besedilo: »**Vsota.** Za disjunktni $A$, $B$ je $|A \cup B| = |A| + |B|$ neposredno iz definicije moči končne množice; za $A_1, \dots, A_k$, ki so paroma disjunktne, z indukcijo.« -/
theorem natancno_vsota {α : Type*} [DecidableEq α] : (∀ A B : Finset α, Disjoint A B → #(A ∪ B) = #A + #B) ∧
    ∀ (k : ℕ) (A : Fin k → Finset α), (∀ i j, i ≠ j → Disjoint (A i) (A j)) → #(univ.biUnion A) = ∑ i, #(A i) :=
  ⟨fun _ _ h => card_union_of_disjoint h, fun _ _ h => card_biUnion fun i _ j _ hij => h i j hij⟩
example := (natancno_vsota (α := ℕ)).2 2 ![{0}, {1}] (by decide)

/-- Bolj natančno: dvojno preštevanje relacije; parov (odbor velikosti k, predsednik iz odbora) je po prvem štetju k·C(n, k), po drugem n·C(n − 1, k − 1).
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#natancno-dvojno
besedilo: »**Dvojno preštevanje.** Za relacijo $R \subseteq X \times Y$ velja $\sum_{x \in X} |\{y : (x, y) \in R\}| = |R| = \sum_{y \in Y} |\{x : (x, y) \in R\}|$. Primer identitete: izbira $k$-članskega odbora s predsednikom iz $n$ ljudi da $k\binom{n}{k} = n\binom{n-1}{k-1}$ (najprej odbor, nato predsednik, ali najprej predsednik, nato ostali člani).« -/
theorem natancno_dvojno {X Y : Type*} [Fintype X] [Fintype Y] (R : X → Y → Prop) [∀ x y, Decidable (R x y)] :
    (∑ x, #(univ.filter fun y => R x y) = #(univ.filter fun p : X × Y => R p.1 p.2) ∧
      #(univ.filter fun p : X × Y => R p.1 p.2) = ∑ y, #(univ.filter fun x => R x y)) ∧
    ∀ n k : ℕ, 1 ≤ n → 1 ≤ k → #((powersetCard k (univ : Finset (Fin n))).sigma fun S => S) = k * n.choose k ∧
      #((powersetCard k (univ : Finset (Fin n))).sigma fun S => S) = n * (n - 1).choose (k - 1) ∧
      k * n.choose k = n * (n - 1).choose (k - 1) := by
  refine ⟨dvojno R, fun n k hn hk => ?_⟩
  have h : #((powersetCard k (univ : Finset (Fin n))).sigma fun S => S) = k * n.choose k := by
    rw [card_sigma, sum_congr rfl fun S hS => (mem_powersetCard.1 hS).2]; simp [mul_comm]
  suffices e : k * n.choose k = n * (n - 1).choose (k - 1) from ⟨h, h.trans e, e⟩
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [Nat.add_sub_cancel, Nat.add_sub_cancel, mul_comm]
  exact (Nat.add_one_mul_choose_eq n k).symm
example := (natancno_dvojno fun x y : Fin 2 => x = y).2 5 2 (by norm_num) (by norm_num)

/-- Bolj natančno: Dirichletovo načelo za preslikavo končnih množic.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#natancno-dirichlet
besedilo: »**Dirichlet.** Če je $f\colon N \to K$ preslikava končnih množic in $|N| > |K|$, $f$ ni injektivna. Posplošitev: obstaja $y \in K$ z $|f^{-1}(y)| \ge \left\lceil \frac{|N|}{|K|} \right\rceil$, sicer bi bilo $|N| = \sum_y |f^{-1}(y)| < |N|$.« -/
theorem natancno_dirichlet {N K : Type*} [Fintype N] [Fintype K] [DecidableEq K] (f : N → K) :
    (Fintype.card K < Fintype.card N → ¬ Function.Injective f) ∧
    (Nonempty K → ∃ y, ⌈(Fintype.card N : ℚ) / Fintype.card K⌉₊ ≤ #(predal f y)) ∧
    Fintype.card N = ∑ y, #(predal f y) := by
  refine ⟨fun h hi => absurd (Fintype.card_le_of_injective f hi) (by omega), fun _ => dirichlet_pomozno f, ?_⟩
  rw [← card_univ, Finset.card_eq_sum_card_fiberwise (f := f) (t := univ) (fun _ _ => by simp)]
  rfl
example := (natancno_dirichlet fun i : Fin 3 => decide (i.val = 0)).1 (by decide)
example := (natancno_dirichlet fun i : Fin 3 => decide (i.val = 0)).2.1 ⟨true⟩

/-! ## Preveri se -/

/-- Kviz 1: zapisi za dva dneva so SS, SD, DS, DD (S = 0, D = 1).
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#kviz1
besedilo: »Po načelu produkta je zapisov $2 \cdot 2 = 4$, kar je natanko ta seznam.« -/
theorem kviz1 : Fintype.card (Fin 2 × Fin 2) = 2 * 2 ∧ 2 * 2 = 4 ∧
    (univ : Finset (Fin 2 × Fin 2)) = {(0, 0), (0, 1), (1, 0), (1, 1)} := by decide

/-- Kviz 2: 3^30 ≈ 2,06 · 10^14.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#kviz2
besedilo: »$3^{30} \approx 2{,}06 \cdot 10^{14}$: vsak od $30$ dni pomnoži število možnosti s $3$.« -/
theorem kviz2 : Fintype.card (Fin 30 → Fin 3) = 3 ^ 30 ∧ |(3 : ℝ) ^ 30 - 2.06 * 10 ^ 14| < 0.005 * 10 ^ 14 ∧
    ∀ n, Fintype.card (Fin (n + 1) → Fin 3) = Fintype.card (Fin n → Fin 3) * 3 := by
  refine ⟨by simp, ?_, teden.1⟩
  rw [abs_lt]; norm_num

/-- Kviz 3: med 50 000 drevesi z največ 40 000 listi imata dve enako število listov.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#kviz3
besedilo: »Drevesa so predmeti, možna števila listov predali. Ker je $50\,000 > 40\,001$, Dirichletovo načelo zagotovi predal z vsaj dvema drevesoma.« -/
theorem kviz3 : 50000 > 40001 ∧ Fintype.card (Fin 40001) = 40001 ∧
    ∀ f : Fin 50000 → ℕ, (∀ i, f i ≤ 40000) → ∃ i j, i ≠ j ∧ f i = f j := by
  refine ⟨by norm_num, Fintype.card_fin _, fun f h => ?_⟩
  obtain ⟨i, -, j, -, hij, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to (s := (univ : Finset (Fin 50000)))
    (t := range 40001) (f := f) (by rw [card_univ, Fintype.card_fin, card_range]; norm_num)
    (fun i _ => mem_coe.mpr (mem_range.mpr (Nat.lt_succ_iff.mpr (h i))))
  exact ⟨i, j, hij, he⟩
example := kviz3.2.2 (fun _ => 0) (fun _ => Nat.zero_le _)

/-- Kviz 4: osem ljudi še ne zagotovi trojice, devet jo.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#kviz4
besedilo: »Z $8$ ljudmi lahko vsak letni čas dobi po dva; deveti ustvari trojico. Res: $\left\lceil \frac{9}{4} \right\rceil = 3$.« -/
theorem kviz4 : (∃ f : Fin 8 → Fin 4, ∀ y, #(predal f y) = 2) ∧ (∀ f : Fin 9 → Fin 4, ∃ y, 3 ≤ #(predal f y)) ∧
    ⌈(9 / 4 : ℚ)⌉₊ = 3 :=
  ⟨⟨![0, 0, 1, 1, 2, 2, 3, 3], by decide⟩, fun f => vsaj f 2 (by simp),
    by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num⟩

/-- Kviz 5: 5-regularnega grafa na 7 vozliščih ni.
trditev: UNI-UPFAMNIT-DM2/osnovna-kombinatoricna-nacela#kviz5
besedilo: »Vsota stopenj je $7 \cdot 5 = 35$ in je liha, vsota stopenj pa je vedno $2|E|$, torej soda. Takega grafa ni.« -/
theorem kviz5 : 7 * 5 = 35 ∧ Odd 35 ∧
    (∀ {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], ∑ v, G.degree v = 2 * #G.edgeFinset) ∧
    ∀ (G : SimpleGraph (Fin 7)) [DecidableRel G.Adj], ¬ ∀ v, G.degree v = 5 := by
  refine ⟨rfl, by decide, fun G _ => rokovanje G, fun G _ h => ?_⟩
  have h1 := rokovanje G
  simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at h1
  omega

end Evklid.Lekcije.UNI_UPFAMNIT_DM2.OsnovnaKombinatoricnaNacela
