/-
vir: content/lessons/MAT-SS-1/kartezicni-produkt-in-potencna-mnozica.md
sha256: da75b9b46b95b81aea416a244fb7ad9b8c4bba7286c202c1182874afab1cdc60
Ni v Leanu: zgodovina (Descartes) in zgledi z vozovnico in zemljevidom kot besedilo (števni del zemljevida je
dokazan: 4 · 3 = 12 in 6 · 5 = 30 kvadratov); vse risbe grafov in simulacija (dokazane so množice točk, ki jih
risbe kažejo, in to, da je graf intervalov pravokotnik ter da so točke končnega produkta posamezne točke);
razvrščanje korakov v zadnjem vprašanju Preveri se (postopek; dokazani so števci 1 + 3 + 3 + 1 = 8 po velikosti);
točkovanje.
Model: trditve »1 ni element 𝒫(A)«, »5 ∉ 𝒫(B)«, »({0}, 2) ∉ A × 𝒫(B)« in 𝒫({1, 2}) ≠ {1, 2, {1, 2}} so zapisane v tipu
`Objekt` (število ali množica števil; število ni množica), 𝒫(A) je tam `potencna A`; pari z zamenjanima črko in številom
so v skupnem tipu `String ⊕ ℕ`; m(A) iz kataloga je `Set.ncard`; v Nalogi 3 d) so dodani elementi naravna števila (S : Finset ℕ), lekcija dopušča poljubne;
kraji, prevozi in stolpci so nizi (String); »ploščina« je Lebesgueova mera `volume` v ℝ × ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.KartezicniProduktInPotencnaMnozica

open MeasureTheory

/-! ## Razlaga 1–3: urejeni par in kartezični produkt -/

/-- Objekt je število ali množica števil (levo število, desno množica); tako lahko povemo, da število ni element 𝒫(A). -/
abbrev Objekt := ℕ ⊕ Finset ℕ

/-- Število kot objekt. -/
abbrev st (n : ℕ) : Objekt := Sum.inl n

/-- Množica števil kot objekt. -/
abbrev mn (X : Finset ℕ) : Objekt := Sum.inr X

/-- Potenčna množica 𝒫(A) kot množica objektov: njeni elementi so množice X ⊆ A. -/
def potencna (A : Finset ℕ) : Finset Objekt := A.powerset.image Sum.inr

/-- Razlaga 1: kot množici sta vozovnici Ljubljana–Koper in Koper–Ljubljana enaki, kot urejena para pa različni.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#vozovnica
besedilo: »Če bi jo zapisali kot množico $\{\text{Ljubljana}, \text{Koper}\}$, bi bila enaka množici $\{\text{Koper}, \text{Ljubljana}\}$, saj pri množici vrstni red ne šteje.« -/
theorem vozovnica : ({"Ljubljana", "Koper"} : Finset String) = {"Koper", "Ljubljana"} ∧
    ("Ljubljana", "Koper") ≠ ("Koper", "Ljubljana") := by decide

/-- Razlaga 1, Povzetek in Ustno vprašanje 1: (a, b) = (c, d) ⇔ a = c ∧ b = d.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#par-enakost
besedilo: »$$(a, b) = (c, d) \iff a = c \wedge b = d$$« -/
theorem par_enakost {α β : Type*} (a c : α) (b d : β) : (a, b) = (c, d) ↔ a = c ∧ b = d :=
  ⟨fun h => Prod.mk.inj h, fun ⟨h1, h2⟩ => h1 ▸ h2 ▸ rfl⟩

/-- Razlaga 1 in Povzetek: pri a ≠ b je (a, b) ≠ (b, a).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#par-vrstni-red
besedilo: »Pri $a \neq b$ je $(a, b) \neq (b, a)$.« -/
theorem par_vrstni_red {α : Type*} (a b : α) (h : a ≠ b) : (a, b) ≠ (b, a) := fun e => h (Prod.mk.inj e).1

/-- Predpostavke `par_vrstni_red` se dajo izpolniti (a = 2, b = 5). -/
example := par_vrstni_red (α := ℕ) 2 5 (by decide)

/-- Ponovitev: urejena para sta enaka natanko pri ujemanju obeh komponent, različna pa, če se razlikujeta vsaj v eni.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ponovitev-par
besedilo: »$(a, b) = (c, d) \iff a = c \wedge b = d$ (na pamet)« -/
theorem ponovitev_par {α β : Type*} (a c : α) (b d : β) :
    ((a, b) = (c, d) ↔ a = c ∧ b = d) ∧ ((a, b) ≠ (c, d) ↔ a ≠ c ∨ b ≠ d) := by
  rw [ne_eq, par_enakost]; exact ⟨Iff.rfl, not_and_or⟩

/-- Razlaga 1: (2, 5) ≠ (5, 2), čeprav {2, 5} = {5, 2}; par (3, 3) obstaja, množica {3, 3} pa je {3}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#par-proti-mnozici
besedilo: »Na primer $(2, 5) \neq (5, 2)$, čeprav je $\{2, 5\} = \{5, 2\}$. Komponenti sta lahko tudi enaki: par $(3, 3)$ ima smisel, množica $\{3, 3\}$ pa je le $\{3\}$.« -/
theorem par_proti_mnozici : ((2 : ℕ), (5 : ℕ)) ≠ (5, 2) ∧ ({2, 5} : Finset ℕ) = {5, 2} ∧
    ({3, 3} : Finset ℕ) = {3} ∧ ((3 : ℕ), (3 : ℕ)).1 = ((3 : ℕ), (3 : ℕ)).2 := by decide

/-- Razlaga 2 in Povzetek: (a, b) ∈ A × B ⇔ a ∈ A ∧ b ∈ B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#produkt-clan
besedilo: »$$A \times B = \{(a, b) \mid a \in A \wedge b \in B\}$$« -/
theorem produkt_clan {α β : Type*} (A : Set α) (B : Set β) (a : α) (b : β) :
    (a, b) ∈ A ×ˢ B ↔ a ∈ A ∧ b ∈ B := Set.mem_prod

/-- Razlaga 2: A × B so vsi pari s prvo komponento iz A in drugo iz B; kvadrati zemljevida so pari (stolpec, vrstica) iz
S × V, na primer (c, 2).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#produkt-opis
besedilo: »Vsak kvadrat je urejeni par (stolpec, vrstica), na primer $(c, 2)$. Množica vseh kvadratov je kartezični produkt $S \times V$. V splošnem je **kartezični produkt** množic $A$ in $B$ množica vseh urejenih parov, ki imajo prvo komponento iz $A$ in drugo iz $B$« -/
theorem produkt_opis {α β : Type*} (A : Set α) (B : Set β) :
    A ×ˢ B = {p : α × β | p.1 ∈ A ∧ p.2 ∈ B} ∧
    ("c", 2) ∈ ({"a", "b", "c", "d"} : Finset String) ×ˢ ({1, 2, 3} : Finset ℕ) ∧
    ∀ p : String × ℕ, p ∈ ({"a", "b", "c", "d"} : Finset String) ×ˢ ({1, 2, 3} : Finset ℕ) ↔
      (p.1 = "a" ∨ p.1 = "b" ∨ p.1 = "c" ∨ p.1 = "d") ∧ (p.2 = 1 ∨ p.2 = 2 ∨ p.2 = 3) :=
  ⟨rfl, by decide, fun p => by simp [Finset.mem_product]⟩

/-- Ponovitev: elementi A × B so natanko pari (a, b), ki jih dobimo iz vseh a ∈ A in b ∈ B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ponovitev-produkt
besedilo: »$A \times B = \{(a, b) \mid a \in A \wedge b \in B\}$ (na pamet)« -/
theorem ponovitev_produkt {α β : Type*} (A : Set α) (B : Set β) :
    A ×ˢ B = {p | ∃ a b, (a ∈ A ∧ b ∈ B) ∧ p = (a, b)} := by
  ext ⟨x, y⟩; simp only [Set.mem_prod, Set.mem_ofPred_eq, Prod.mk.injEq]
  exact ⟨fun h => ⟨x, y, h, rfl, rfl⟩, by rintro ⟨a, b, h, rfl, rfl⟩; exact h⟩

/-- Ustno vprašanje 1: kaj je A × B, kdaj sta para enaka in koliko elementov ima produkt končnih množic (za vsak a ∈ A po
|B| parov).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ustno1
besedilo: »Kartezični produkt $A \times B$ je množica vseh urejenih parov $(a, b)$, pri katerih je $a \in A$ in $b \in B$. Urejena para sta enaka le, če se ujemata v obeh komponentah, zato je vrstni red komponent pomemben. Za končni množici velja $|A \times B| = |A| \cdot |B|$, ker vsak element iz $A$ tvori par z vsakim elementom iz $B$.« -/
theorem ustno1 {α β : Type*} (A : Finset α) (B : Finset β) :
    (∀ a b, (a, b) ∈ A ×ˢ B ↔ a ∈ A ∧ b ∈ B) ∧ (∀ (a c : α) (b d : β), (a, b) = (c, d) ↔ a = c ∧ b = d) ∧
    (A ×ˢ B).card = A.card * B.card ∧ (A ×ˢ B).card = ∑ _a ∈ A, B.card :=
  ⟨fun _ _ => Finset.mem_product, par_enakost, Finset.card_product A B, by
    rw [Finset.card_product, Finset.sum_const, smul_eq_mul]⟩

/-- Razlaga 2: {1, 2} × {x, y, z} = {(1, x), (1, y), (1, z), (2, x), (2, y), (2, z)}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#produkt-12-xyz
besedilo: »Za $A = \{1, 2\}$ in $B = \{x, y, z\}$ je $A \times B = \{(1, x), (1, y), (1, z), (2, x), (2, y), (2, z)\}$.« -/
theorem produkt_12_xyz : ({1, 2} : Finset ℕ) ×ˢ ({"x", "y", "z"} : Finset String) =
    {(1, "x"), (1, "y"), (1, "z"), (2, "x"), (2, "y"), (2, "z")} := by decide

/-- Razlaga 2–4: zemljevid S = {a, b, c, d}, V = {1, 2, 3}: kvadrat (c, 2) je v S × V, kvadratov je 4 · 3 = 12.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#zemljevid
besedilo: »Zemljevid s štirimi stolpci in tremi vrsticami ima $4 \cdot 3 = 12$ kvadratov.« -/
theorem zemljevid : ("c", 2) ∈ ({"a", "b", "c", "d"} : Finset String) ×ˢ ({1, 2, 3} : Finset ℕ) ∧
    (({"a", "b", "c", "d"} : Finset String) ×ˢ ({1, 2, 3} : Finset ℕ)).card = 4 * 3 ∧ 4 * 3 = 12 := by decide

/-- Razlaga 3, premisli in Ustno vprašanje 2: A × B = B × A natanko tedaj, ko je A = B ali je vsaj ena od množic
prazna.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#produkt-zamenljiv-iff
besedilo: »Produkta $A \times B$ in $B \times A$ sta enaka le, če je $A = B$ ali če je vsaj ena od množic prazna.« -/
theorem produkt_zamenljiv_iff {α : Type*} (A B : Set α) : A ×ˢ B = B ×ˢ A ↔ A = B ∨ A = ∅ ∨ B = ∅ := by
  rw [Set.prod_eq_prod_iff]
  constructor
  · rintro (⟨h, -⟩ | ⟨h1, -⟩)
    · exact Or.inl h
    · exact Or.inr h1
  · rintro (h | h | h)
    · exact Or.inl ⟨h, h.symm⟩
    · exact Or.inr ⟨Or.inl h, Or.inr h⟩
    · exact Or.inr ⟨Or.inr h, Or.inl h⟩

/-- Razlaga 3, premisli: A × B = B × A natanko pri A = B ali ko je vsaj ena množica prazna (tedaj sta oba produkta ∅); natanko v
vseh drugih primerih obstajata a ∈ A in b ∈ B, za katera par (a, b) ni v B × A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#zamenljiv-razlaga
besedilo: »Če je $A = B$ (tedaj zamenjava ničesar ne spremeni) ali če je vsaj ena od množic prazna (tedaj sta oba produkta $\emptyset$). V vseh drugih primerih obstajata $a \in A$ in $b \in B$, pri katerih par $(a, b)$ ni v $B \times A$.« -/
theorem zamenljiv_razlaga {α : Type*} (A B : Set α) :
    (A ×ˢ B = B ×ˢ A ↔ A = B ∨ A = ∅ ∨ B = ∅) ∧ (A ×ˢ (∅ : Set α) = ∅ ∧ (∅ : Set α) ×ˢ A = ∅) ∧
    ((∃ a ∈ A, ∃ b ∈ B, (a, b) ∉ B ×ˢ A) ↔ A ≠ B ∧ A.Nonempty ∧ B.Nonempty) := by
  refine ⟨produkt_zamenljiv_iff A B, ⟨Set.prod_empty, Set.empty_prod⟩, ?_, ?_⟩
  · rintro ⟨a, ha, b, hb, h⟩
    exact ⟨fun e => h ⟨e ▸ ha, e ▸ hb⟩, ⟨a, ha⟩, ⟨b, hb⟩⟩
  · rintro ⟨hne, ⟨a, ha⟩, ⟨b, hb⟩⟩
    by_contra h
    push Not at h
    exact hne (Set.Subset.antisymm (fun x hx => (h x hx b hb).1) (fun y hy => (h a ha y hy).2))

/-- Razlaga 3: v S × V je par (c, 2), v V × S pa (2, c), ki je drugačen, zato S × V ≠ V × S; črke in števila so tu elementi
skupnega tipa (levo črka, desno število).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ni-zamenljiv
besedilo: »V $S \times V$ je par $(c, 2)$, v $V \times S$ pa par $(2, c)$, ki je drugačen. Kartezični produkt v splošnem **ni zamenljiv**: $A \times B \neq B \times A$.« -/
theorem ni_zamenljiv :
    let S : Finset (String ⊕ ℕ) := {.inl "a", .inl "b", .inl "c", .inl "d"}
    let V : Finset (String ⊕ ℕ) := {.inr 1, .inr 2, .inr 3}
    (.inl "c", .inr 2) ∈ S ×ˢ V ∧ (.inr 2, .inl "c") ∈ V ×ˢ S ∧
    ((.inl "c", .inr 2) : (String ⊕ ℕ) × (String ⊕ ℕ)) ≠ (.inr 2, .inl "c") ∧ (.inl "c", .inr 2) ∉ V ×ˢ S ∧
    S ×ˢ V ≠ V ×ˢ S := by decide

/-- Povzetek: enakost A × B = B × A ne velja za vse množice.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#povzetek-ni-zamenljiv
besedilo: »V splošnem $A \times B \neq B \times A$.« -/
theorem povzetek_ni_zamenljiv : ¬ ∀ A B : Finset ℕ, A ×ˢ B = B ×ˢ A :=
  fun h => absurd (h {1} {2}) (by decide)

/-- Pazi na: (a, b) = (b, a) le pri a = b, zato obstajata množici z A × B ≠ B × A (npr. {a} in {b} za a ≠ b).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#pazi-vrstni-red
besedilo: »Vrstni red v paru je pomemben: v splošnem $A \times B \ne B \times A$.« -/
theorem pazi_vrstni_red : (∀ a b : ℕ, (a, b) ≠ (b, a) ↔ a ≠ b) ∧
    ∀ a b : ℕ, ({a} : Set ℕ) ×ˢ ({b} : Set ℕ) ≠ ({b} : Set ℕ) ×ˢ ({a} : Set ℕ) ↔ a ≠ b := by
  refine ⟨fun a b => ?_, fun a b => ?_⟩
  · rw [ne_eq, par_enakost, and_iff_left_of_imp Eq.symm]
  · rw [ne_eq, produkt_zamenljiv_iff]; simp

/-- Pogoste napake 1: (vlak, Bled) ni v K × V, pravilno je (Bled, vlak); A × B ≠ B × A natanko tedaj, ko A ≠ B in nobena od
množic ni prazna.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#napaka-vrstni-red
besedilo: »Par pa ni množica: prva komponenta mora biti iz prve množice. Pravilno: $(\text{Bled}, \text{vlak})$. Iz istega razloga je $A \times B \neq B \times A$, kadar $A \neq B$ in nobena ni prazna.« -/
theorem napaka_vrstni_red {α : Type*} (A B : Set α) :
    (let K : Finset String := {"Piran", "Bled", "Ptuj"}
     let V : Finset String := {"vlak", "avtobus"}
     "vlak" ∉ K ∧ ("vlak", "Bled") ∉ K ×ˢ V ∧ ("Bled", "vlak") ∈ K ×ˢ V) ∧
    (A ×ˢ B ≠ B ×ˢ A ↔ A ≠ B ∧ A.Nonempty ∧ B.Nonempty) := by
  refine ⟨by decide, ?_⟩
  rw [ne_eq, produkt_zamenljiv_iff, not_or, not_or, Set.nonempty_iff_ne_empty, Set.nonempty_iff_ne_empty]

/-- Razlaga 3 in Ustno vprašanje 2: A = {1}, B = {2}: A × B = {(1, 2)}, B × A = {(2, 1)}, produkta sta različna.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ustno2
besedilo: »Za $A = \{1\}$ in $B = \{2\}$ je $A \times B = \{(1, 2)\}$ in $B \times A = \{(2, 1)\}$.« -/
theorem ustno2 : ({1} : Finset ℕ) ×ˢ ({2} : Finset ℕ) = {(1, 2)} ∧ ({2} : Finset ℕ) ×ˢ ({1} : Finset ℕ) = {(2, 1)} ∧
    ({1} : Finset ℕ) ×ˢ ({2} : Finset ℕ) ≠ ({2} : Finset ℕ) ×ˢ ({1} : Finset ℕ) := by decide

/-- Primer 2, Ustno vprašanje 2: graf B × A je zrcalna slika A × B čez y = x ((x, y) ∈ A × B ⇔ (y, x) ∈ B × A).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#zrcaljenje
besedilo: »Graf produkta $B \times A$ je zrcalna slika grafa $A \times B$ čez premico $y = x$.« -/
theorem zrcaljenje {α : Type*} (A B : Set α) (x y : α) : (x, y) ∈ A ×ˢ B ↔ (y, x) ∈ B ×ˢ A := by
  simp only [Set.mem_prod]; exact and_comm

/-! ## Razlaga 4: moč produkta -/

/-- Razlaga 4, Povzetek in Ustno vprašanje 1: |A × B| = |A| · |B|.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#moc-produkta
besedilo: »$$|A \times B| = |A| \cdot |B|$$« -/
theorem moc_produkta {α β : Type*} (A : Finset α) (B : Finset β) : (A ×ˢ B).card = A.card * B.card :=
  Finset.card_product A B

/-- Povzetek: zapis kataloga m(A × B) = m(A) · m(B) za končni množici (m je moč množice, tu `Set.ncard`);
tudi A × B je končna.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#moc-katalog
besedilo: »$m(A \times B) = m(A) \cdot m(B)$« -/
theorem moc_katalog {α β : Type*} (A : Set α) (B : Set β) (hA : A.Finite) (hB : B.Finite) :
    (A ×ˢ B).Finite ∧ (A ×ˢ B).ncard = A.ncard * B.ncard := ⟨hA.prod hB, Set.ncard_prod⟩

/-- Predpostavki `moc_katalog` se dasta izpolniti. -/
example := moc_katalog ({1, 2} : Set ℕ) ({1, 2, 3} : Set ℕ) (Set.toFinite _) (Set.toFinite _)

/-- Ponovitev: število polj tabele z |A| vrsticami in |B| stolpci (in obratno) je |A| · |B|.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ponovitev-moc
besedilo: »$|A \times B| = |A| \cdot |B|$ (na pamet)« -/
theorem ponovitev_moc {α β : Type*} (A : Finset α) (B : Finset β) :
    (A ×ˢ B).card = A.card * B.card ∧ (B ×ˢ A).card = A.card * B.card :=
  ⟨Finset.card_product A B, by rw [Finset.card_product, mul_comm]⟩

/-- Pazi na: pri močeh 3 in 2 je parov 3 · 2 = 6 in ne 3 + 2 = 5.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#pazi-moc
besedilo: »Moči se zmnožijo, ne seštejejo: $3 \cdot 2 = 6$ parov.« -/
theorem pazi_moc {α β : Type*} (A : Finset α) (B : Finset β) (hA : A.card = 3) (hB : B.card = 2) :
    (A ×ˢ B).card = 3 * 2 ∧ 3 * 2 = 6 ∧ (A ×ˢ B).card ≠ A.card + B.card := by
  rw [Finset.card_product, hA, hB]; decide
/-- Predpostavki trditve `pazi_moc` se dasta izpolniti. -/
example := pazi_moc ({1, 2, 3} : Finset ℕ) ({4, 5} : Finset ℕ) (by decide) (by decide)

/-- Razlaga 4: pri |A| = 2, |B| = 3 je polj 2 · 3 = 6.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#moc-2-3
besedilo: »Pri $|A| = 2$ in $|B| = 3$ je polj $2 \cdot 3 = 6$.« -/
theorem moc_2_3 {α β : Type*} (A : Finset α) (B : Finset β) (hA : A.card = 2) (hB : B.card = 3) :
    (A ×ˢ B).card = 2 * 3 ∧ 2 * 3 = 6 := by rw [Finset.card_product, hA, hB]; simp

/-- Predpostavke `moc_2_3` se dajo izpolniti. -/
example := moc_2_3 ({1, 2} : Finset ℕ) ({1, 2, 3} : Finset ℕ) (by decide) (by decide)

/-- Razlaga 4, premisli: A × ∅ = ∅; pri |A| = 5 je 5 · 0 = 0.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#produkt-prazna
besedilo: »Nič: $A \times \emptyset = \emptyset$.« -/
theorem produkt_prazna {α β : Type*} (A : Finset α) (hA : A.card = 5) :
    A ×ˢ (∅ : Finset β) = ∅ ∧ (A ×ˢ (∅ : Finset β)).card = A.card * 0 ∧ A.card * 0 = 5 * 0 ∧ 5 * 0 = 0 := by
  rw [hA]; simp

/-- Predpostavke `produkt_prazna` se dajo izpolniti. -/
example := produkt_prazna (β := ℕ) (Finset.range 5) (by simp)

/-- Pogoste napake 2: moči se množijo, ne seštevajo: 3 kraji, 2 prevoza dajo 6 izbir, ne 5.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#napaka-sestevanje
besedilo: »Pri $3$ krajih in $2$ prevozih je izbir $6$, ne $5$.« -/
theorem napaka_sestevanje : 3 * 2 = 6 ∧ 3 + 2 ≠ 6 := by decide

/-! ## Razlaga 5: graf -/

/-- Razlaga 5 in Preveri se 1: graf {1, 2, 3} × {1, 2} je šest točk; (2, 3) ne sodi zraven, (1, 1), (3, 2),
(2, 1) pa.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#graf-123-12
besedilo: »Za $A = \{1, 2, 3\}$ in $B = \{1, 2\}$ dobimo $3 \cdot 2 = 6$ točk v dveh vrstah« -/
theorem graf_123_12 : ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) =
      {(1, 1), (2, 1), (3, 1), (1, 2), (2, 2), (3, 2)} ∧
    (2, 3) ∉ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) ∧
    (1, 1) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) ∧ (3, 2) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) ∧
    (2, 1) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) ∧ (2, 3) ∈ ({1, 2} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ) := by
  decide

/-- Razlaga 5: točk grafa ℕ × ℕ z obema koordinatama vsaj 1 je neskončno mnogo.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#nn-neskoncno
besedilo: »Graf $\mathbb{N} \times \mathbb{N}$ so vsa taka presečišča z obema koordinatama vsaj $1$; teh je neskončno mnogo.« -/
theorem nn_neskoncno : {p : ℕ × ℕ | 1 ≤ p.1 ∧ 1 ≤ p.2}.Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => (n + 1, 1))
    (fun a b h => by simpa using h) (fun n => by simp)

/-- Razlaga 5 in Povzetek: [1, 3] × [0, 2] so točke z 1 ≤ x ≤ 3 in 0 ≤ y ≤ 2 (pravokotnik z robom).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#pravokotnik
besedilo: »Produkt $[1, 3] \times [0, 2]$ so vse točke $(x, y)$ z $1 \le x \le 3$ in $0 \le y \le 2$« -/
theorem pravokotnik (x y : ℝ) : (x, y) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (0 : ℝ) 2 ↔ (1 ≤ x ∧ x ≤ 3) ∧ (0 ≤ y ∧ y ≤ 2) :=
  Iff.rfl

/-- Razlaga 5: {1, 2, 3} × [0, 2] so tri navpične daljice pri x = 1, 2, 3.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#tri-daljice
besedilo: »$\{1, 2, 3\} \times [0, 2]$ so tri navpične daljice, pri $x = 1$, $x = 2$ in $x = 3$, vsaka od $y = 0$ do $y = 2$.« -/
theorem tri_daljice : ({1, 2, 3} : Set ℝ) ×ˢ Set.Icc (0 : ℝ) 2 =
    ({1} ×ˢ Set.Icc 0 2) ∪ ({2} ×ˢ Set.Icc 0 2) ∪ ({3} ×ˢ Set.Icc 0 2) := by
  ext ⟨x, y⟩; simp only [Set.mem_prod, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_union]; tauto

/-- Pogoste napake 4: končni množici ne dasta pravokotnika: (3/2, 1) leži v [1, 3] × [1, 2], ne pa na grafu
{1, 2, 3} × {1, 2}.
pomozno – izrek pokaže le eno točko (3/2, 1) pravokotnika, ki ni na grafu; lekcija trdi splošno za končni množici -/
theorem tocke_ne_lik : ((3 / 2 : ℝ), (1 : ℝ)) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (1 : ℝ) 2 ∧
    ((3 / 2 : ℝ), (1 : ℝ)) ∉ ({1, 2, 3} : Set ℝ) ×ˢ ({1, 2} : Set ℝ) := by
  constructor
  · simp only [Set.mem_prod, Set.mem_Icc]; norm_num
  · simp only [Set.mem_prod, Set.mem_insert_iff, Set.mem_singleton_iff]; norm_num

/-! ## Razlaga 6–7: potenčna množica -/

/-- Razlaga 6: izlet {Piran, Bled}: načrti so ∅, {Piran}, {Bled}, oba.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#nacrti-dva
besedilo: »Možni načrti so: nobenega kraja, samo Piran, samo Bled, oba.« -/
theorem nacrti_dva : ({"Piran", "Bled"} : Finset String).powerset =
    {∅, {"Piran"}, {"Bled"}, {"Piran", "Bled"}} := by decide

/-- Razlaga 6, Povzetek in Preveri se 3: 𝒫({1, 2}) = {∅, {1}, {2}, {1, 2}}; {1} ∈ 𝒫({1, 2}).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#potencna-12
besedilo: »Za $A = \{1, 2\}$ je $\mathcal{P}(A) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$. Elementi potenčne množice so **množice**. Zato je $\{1\} \in \mathcal{P}(A)$« -/
theorem potencna_12 : ({1, 2} : Finset ℕ).powerset = {∅, {1}, {2}, {1, 2}} ∧
    ({1} : Finset ℕ) ∈ ({1, 2} : Finset ℕ).powerset := by decide

/-- Razlaga 6: 𝒫(A) je množica natanko tistih X, ki so podmnožice A (tudi ∅ in A sama).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#potencna-opis
besedilo: »$$\mathcal{P}(A) = \{X \mid X \subseteq A\}$$« -/
theorem potencna_opis {α : Type*} (A : Set α) :
    𝒫 A = {X | X ⊆ A} ∧ (∀ X, X ∈ 𝒫 A ↔ ∀ x, x ∈ X → x ∈ A) ∧ ∅ ∈ 𝒫 A ∧ A ∈ 𝒫 A :=
  ⟨rfl, fun _ => Iff.rfl, Set.empty_subset A, Set.Subset.refl A⟩

/-- Predpostavka v `potencna_opis` se da izpolniti (A = {1, 2}, X = {1}, x = 1). -/
example := ((potencna_opis ({1, 2} : Set ℕ)).2.1 {1}).1 (by simp) 1 rfl

/-- Pogoste napake 3: elementi 𝒫({1, 2}) so množice ∅, {1}, {2}, {1, 2}; {1} je element, število 1 ni; {1, 2, {1, 2}} ni
𝒫({1, 2}), v njem manjka tudi ∅, ki je podmnožica vsake množice.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#napaka-stevila
besedilo: »Zapis $\mathcal{P}(\{1, 2\}) = \{1, 2, \{1, 2\}\}$ je napačen. Elementi $\mathcal{P}(A)$ so podmnožice: $\{1\}$ in $\{2\}$, ne $1$ in $2$. Pogosto manjka še $\emptyset$, ki je podmnožica vsake množice.« -/
theorem napaka_stevila : potencna {1, 2} ≠ {st 1, st 2, mn {1, 2}} ∧
    potencna {1, 2} = {mn ∅, mn {1}, mn {2}, mn {1, 2}} ∧
    (mn {1} ∈ potencna {1, 2} ∧ mn {2} ∈ potencna {1, 2}) ∧ (st 1 ∉ potencna {1, 2} ∧ st 2 ∉ potencna {1, 2}) ∧
    mn ∅ ∉ ({st 1, st 2, mn {1, 2}} : Finset Objekt) ∧ ∀ A : Finset ℕ, mn ∅ ∈ potencna A :=
  ⟨by decide, by decide, by decide, by decide, by decide, fun A => by simp [potencna]⟩

/-- Razlaga 6: X ∈ 𝒫(A) ⇔ X ⊆ A; ∅ in A sta vedno v 𝒫(A).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#potencna-clan
besedilo: »$\mathcal{P}(A)$: vse podmnožice $A$, tudi $\emptyset$ in $A$« -/
theorem potencna_clan {α : Type*} (A X : Finset α) :
    (X ∈ A.powerset ↔ X ⊆ A) ∧ ∅ ∈ A.powerset ∧ A ∈ A.powerset :=
  ⟨Finset.mem_powerset, Finset.empty_mem_powerset A, Finset.mem_powerset_self A⟩

/-- Razlaga 7, Povzetek in Ustno vprašanje 3: |A| = n ⇒ |𝒫(A)| = 2ⁿ; pri |A| = 2 je 2² = 4.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#moc-potencne
besedilo: »$$|\mathcal{P}(A)| = 2^n, \text{ če je } |A| = n$$« -/
theorem moc_potencne {α : Type*} (A : Finset α) (n : ℕ) (h : A.card = n) : A.powerset.card = 2 ^ n := by
  rw [Finset.card_powerset, h]

/-- Predpostavke `moc_potencne` se dajo izpolniti. -/
example := moc_potencne ({1, 2} : Finset ℕ) 2 (by decide)

/-- Razlaga 7: množica {1, 2} ima 2² = 4 podmnožice, toliko kot seznam ∅, {1}, {2}, {1, 2}; tudi tabela za n izjav ima 2ⁿ
vrstic (izbir vrednosti P/N).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#moc-potencne-12
besedilo: »Pri $A = \{1, 2\}$ je to $2^2 = 4$, kar se ujema s seznamom zgoraj. Isti razlog si srečal pri pravilnostni tabeli: $n$ izjav da $2^n$ vrstic.« -/
theorem moc_potencne_12 : ({1, 2} : Finset ℕ).powerset.card = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 ∧
    ({∅, {1}, {2}, {1, 2}} : Finset (Finset ℕ)).card = 4 ∧ ∀ n : ℕ, Fintype.card (Fin n → Bool) = 2 ^ n :=
  ⟨by decide, by decide, by decide, fun n => by simp⟩

/-- Povzetek (višja raven): končna množica A z n elementi ima 2ⁿ podmnožic (moč kot `Set.ncard`).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#povzetek-moc-potencne
besedilo: »(višja raven) Če ima $A$ $n$ elementov, je $|\mathcal{P}(A)| = 2^n$.« -/
theorem povzetek_moc_potencne {α : Type*} (A : Set α) (n : ℕ) (hA : A.Finite) (h : A.ncard = n) :
    (𝒫 A).ncard = 2 ^ n := by rw [Set.ncard_powerset A hA, h]
/-- Predpostavki trditve `povzetek_moc_potencne` se dasta izpolniti (A = {1, 2}). -/
example := povzetek_moc_potencne ({1, 2} : Set ℕ) 2 (Set.toFinite _) (Set.ncard_pair (by decide))

/-- Ponovitev (višja raven): |A| = n ima za posledico |𝒫(A)| = 2ⁿ; velja tudi obratno.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ponovitev-moc-potencne
besedilo: »Višja raven: $|A| = n \Rightarrow |\mathcal{P}(A)| = 2^n$ (na pamet)« -/
theorem ponovitev_moc_potencne {α : Type*} (A : Finset α) (n : ℕ) : A.card = n ↔ A.powerset.card = 2 ^ n := by
  rw [Finset.card_powerset]; exact (Nat.pow_right_injective le_rfl).eq_iff.symm

/-- Ustno vprašanje 3: podmnožice A z n elementi ustrezajo natanko izbiram »vzamem / ne vzamem« za vsak element (bijekcija);
izbir je 2 · 2 ⋯ 2 = 2ⁿ, med podmnožicami sta ∅ in A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#ustno3
besedilo: »Množica z $n$ elementi ima $2^n$ podmnožic, torej je $|\mathcal{P}(A)| = 2^n$. Ko sestavljamo podmnožico, se za vsak element posebej odločimo, ali ga vzamemo ali ne. To je $n$ zaporednih odločitev z dvema možnostma, zato je vseh izbir $2 \cdot 2 \cdots 2 = 2^n$. Med njimi sta tudi prazna množica, ko ne vzamemo nobenega elementa, in cela množica, ko vzamemo vse.« -/
theorem ustno3 {α : Type*} [DecidableEq α] (A : Finset α) :
    A.powerset.card = 2 ^ A.card ∧
    Set.BijOn (fun X (a : A) => decide (a.1 ∈ X)) (A.powerset : Set (Finset α)) (Set.univ : Set (A → Bool)) ∧
    Fintype.card (A → Bool) = ∏ _a ∈ A, 2 ∧ ∏ _a ∈ A, 2 = 2 ^ A.card ∧ ∅ ∈ A.powerset ∧ A ∈ A.powerset := by
  refine ⟨Finset.card_powerset A, ⟨fun _ _ => trivial, ?_, ?_⟩, by simp, by simp, by simp, by simp⟩
  · intro X hX Y hY h
    have hX := Finset.mem_powerset.1 (Finset.mem_coe.1 hX)
    have hY := Finset.mem_powerset.1 (Finset.mem_coe.1 hY)
    ext x
    by_cases hx : x ∈ A
    · simpa using congrFun h ⟨x, hx⟩
    · exact ⟨fun k => absurd (hX k) hx, fun k => absurd (hY k) hx⟩
  · intro f _
    refine ⟨A.filter (fun a => ∃ h : a ∈ A, f ⟨a, h⟩ = true),
      Finset.mem_coe.2 (Finset.mem_powerset.2 (Finset.filter_subset _ _)), ?_⟩
    funext a; simp

/-- Pogoste napake 5 in Kot zgodba: z dodanim elementom se število podmnožic podvoji (ne poveča za 2).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#podvojitev
besedilo: »Ko množici dodaš en element, se število podmnožic ne poveča za $2$, ampak **podvoji**« -/
theorem podvojitev {α : Type*} [DecidableEq α] (A : Finset α) (a : α) (ha : a ∉ A) :
    (insert a A).powerset.card = 2 * A.powerset.card := by
  rw [Finset.card_powerset, Finset.card_powerset, Finset.card_insert_of_notMem ha, pow_succ, mul_comm]

/-- Predpostavke `podvojitev` se dajo izpolniti. -/
example := podvojitev ({1, 2} : Finset ℕ) 3 (by decide)

/-- Pogoste napake 5: 2n ni 2ⁿ (npr. n = 3: 6 ≠ 8).
pomozno – lekcija napako 2n namesto 2ⁿ le imenuje, primera n = 3 (6 ≠ 8) ne navede -/
theorem dva_n_ni_pot : 2 * 3 ≠ 2 ^ 3 := by decide

/-! ## Rešeni primeri -/

/-- Primer 1, formula: K × V so natanko pari (k, v) s k ∈ K in v ∈ V, njihovo število je |K| · |V|.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer1-formula
besedilo: »$K \times V = \{(k, v) \mid k \in K \wedge v \in V\}$ in $|K \times V| = |K| \cdot |V|$« -/
theorem primer1_formula {α β : Type*} (K : Finset α) (V : Finset β) :
    (K ×ˢ V : Set (α × β)) = {p | ∃ k v, (k ∈ K ∧ v ∈ V) ∧ p = (k, v)} ∧ (K ×ˢ V).card = K.card * V.card :=
  ⟨ponovitev_produkt (K : Set α) (V : Set β), Finset.card_product K V⟩

/-- Primer 1, korak 1: vsak od treh krajev z vsakim od dveh prevozov, kraj je prvi.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer1-pari
besedilo: »Vsak kraj združimo z vsakim prevozom, kraj je prvi: $(\text{Piran}, \text{vlak})$, $(\text{Piran}, \text{avtobus})$, $(\text{Bled}, \text{vlak})$, $(\text{Bled}, \text{avtobus})$, $(\text{Ptuj}, \text{vlak})$, $(\text{Ptuj}, \text{avtobus})$.« -/
theorem primer1_pari : ({"Piran", "Bled", "Ptuj"} : Finset String) ×ˢ ({"vlak", "avtobus"} : Finset String) =
    {("Piran", "vlak"), ("Piran", "avtobus"), ("Bled", "vlak"), ("Bled", "avtobus"), ("Ptuj", "vlak"),
      ("Ptuj", "avtobus")} := by decide

/-- Primer 1, korak 2: |K| = 3, |V| = 2, naštetih parov je 3 · 2 = 6.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer1-moc
besedilo: »Preštejemo in preverimo s formulo: $|K \times V| = 3 \cdot 2 = 6$.« -/
theorem primer1_moc :
    let K : Finset String := {"Piran", "Bled", "Ptuj"}
    let V : Finset String := {"vlak", "avtobus"}
    K.card = 3 ∧ V.card = 2 ∧ (K ×ˢ V).card = 3 * 2 ∧ 3 * 2 = 6 := by decide

/-- Primer 1, korak 3: prva komponenta para (vlak, Bled) je iz V in ni iz K, zato par ni v K × V, je pa v V × K.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer1-obrnjen-par
besedilo: »Par $(\text{vlak}, \text{Bled})$ ima prvo komponento iz $V$, ne iz $K$, zato ni v $K \times V$ (je v $V \times K$).« -/
theorem primer1_obrnjen_par :
    let K : Finset String := {"Piran", "Bled", "Ptuj"}
    let V : Finset String := {"vlak", "avtobus"}
    "vlak" ∈ V ∧ "vlak" ∉ K ∧ ("vlak", "Bled") ∉ K ×ˢ V ∧ ("vlak", "Bled") ∈ V ×ˢ K := by decide

/-- Primer 1 in Pogoste napake 1: K = {Piran, Bled, Ptuj}, V = {vlak, avtobus}: šest parov, 3 · 2 = 6;
(vlak, Bled) ni v K × V (je v V × K), pravilno je (Bled, vlak).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer1
besedilo: »Odgovor: možnih izbir je $6$; par $(\text{vlak}, \text{Bled})$ ni element $K \times V$, pravilen zapis te izbire je $(\text{Bled}, \text{vlak})$.« -/
theorem primer1 :
    let K : Finset String := {"Piran", "Bled", "Ptuj"}
    let V : Finset String := {"vlak", "avtobus"}
    K ×ˢ V = {("Piran", "vlak"), ("Piran", "avtobus"), ("Bled", "vlak"), ("Bled", "avtobus"),
      ("Ptuj", "vlak"), ("Ptuj", "avtobus")} ∧
    (K ×ˢ V).card = 3 * 2 ∧ 3 * 2 = 6 ∧ ("vlak", "Bled") ∉ K ×ˢ V ∧ ("vlak", "Bled") ∈ V ×ˢ K ∧
    ("Bled", "vlak") ∈ K ×ˢ V := by decide

/-- Primer 2, formula: točka (x, y) je na grafu A × B natanko tedaj, ko x ∈ A in y ∈ B; za A = {1, 2, 3}, B = {0, 2} to
pomeni x ∈ {1, 2, 3} in y ∈ {0, 2}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer2-formula
besedilo: »$(x, y) \in A \times B \iff x \in A \wedge y \in B$« -/
theorem primer2_formula (x y : ℕ) : (∀ A B : Finset ℕ, (x, y) ∈ A ×ˢ B ↔ x ∈ A ∧ y ∈ B) ∧
    ((x, y) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({0, 2} : Finset ℕ) ↔ (x = 1 ∨ x = 2 ∨ x = 3) ∧ (y = 0 ∨ y = 2)) :=
  ⟨fun _ _ => Finset.mem_product, by simp [Finset.mem_product]⟩

/-- Primer 2, korak 1: šest točk grafa A × B; vse prve koordinate so v A = {1, 2, 3}, druge v B = {0, 2}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer2-ab
besedilo: »$A \times B = \{(1, 0), (2, 0), (3, 0), (1, 2), (2, 2), (3, 2)\}$: prva koordinata iz $A$, druga iz $B$.« -/
theorem primer2_ab : ({1, 2, 3} : Finset ℕ) ×ˢ ({0, 2} : Finset ℕ) =
      {(1, 0), (2, 0), (3, 0), (1, 2), (2, 2), (3, 2)} ∧
    (({1, 2, 3} : Finset ℕ) ×ˢ ({0, 2} : Finset ℕ)).image Prod.fst = {1, 2, 3} ∧
    (({1, 2, 3} : Finset ℕ) ×ˢ ({0, 2} : Finset ℕ)).image Prod.snd = {0, 2} := by decide

/-- Primer 2, korak 2: šest točk grafa B × A; prve koordinate so zdaj v B = {0, 2}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer2-ba
besedilo: »$B \times A = \{(0, 1), (0, 2), (0, 3), (2, 1), (2, 2), (2, 3)\}$: zdaj je prva iz $B$.« -/
theorem primer2_ba : ({0, 2} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ) =
      {(0, 1), (0, 2), (0, 3), (2, 1), (2, 2), (2, 3)} ∧
    (({0, 2} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ)).image Prod.fst = {0, 2} := by decide

/-- Primer 2, korak 4: zamenjava koordinat (zrcaljenje čez y = x) preslika A × B v B × A; skupna točka ima obe koordinati v
A ∩ B = {2}, zato je to le (2, 2).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer2-skupna
besedilo: »Grafa sta zrcalna glede na premico $y = x$, ker zamenjava komponent zamenja koordinati. Skupna točka mora imeti obe koordinati hkrati v $A$ in v $B$; tak element je le $2$, zato je skupna samo točka $(2, 2)$.« -/
theorem primer2_skupna (x y : ℕ) :
    (∀ A B : Set ℕ, Prod.swap '' (A ×ˢ B) = B ×ˢ A) ∧ ({1, 2, 3} : Finset ℕ) ∩ {0, 2} = {2} ∧
    ((x, y) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({0, 2} : Finset ℕ) ∧ (x, y) ∈ ({0, 2} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ) ↔
      (x, y) = (2, 2)) := by
  refine ⟨fun A B => Set.image_swap_prod A B, by decide, ?_⟩
  simp only [Finset.mem_product, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]; omega

/-- Primer 2: A = {1, 2, 3}, B = {0, 2}: A × B, B × A, skupna je le (2, 2), zato A × B ≠ B × A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer2
besedilo: »Odgovor: grafa sta različna, zato $A \times B \neq B \times A$; skupna točka je samo $(2, 2)$.« -/
theorem primer2 :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {0, 2}
    A ×ˢ B = {(1, 0), (2, 0), (3, 0), (1, 2), (2, 2), (3, 2)} ∧
    B ×ˢ A = {(0, 1), (0, 2), (0, 3), (2, 1), (2, 2), (2, 3)} ∧ A ∩ B = {2} ∧
    (A ×ˢ B) ∩ (B ×ˢ A) = {(2, 2)} ∧ A ×ˢ B ≠ B ×ˢ A := by decide

/-- Primer 2, korak 4 in Naloga 2 c): skupne točke A × B in B × A so (A ∩ B) × (B ∩ A).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#skupne-tocke
besedilo: »Točka $(x, y)$ leži na obeh grafih, ko je $x \in A \cap B$ in $y \in B \cap A$.« -/
theorem skupne_tocke {α : Type*} (A B : Set α) : (A ×ˢ B) ∩ (B ×ˢ A) = (A ∩ B) ×ˢ (B ∩ A) := Set.prod_inter_prod

/-- Primer 3, formula: (x, y) ∈ [2, 5] × [1, 3] ⇔ 2 ≤ x ≤ 5 in 1 ≤ y ≤ 3; ploščina pravokotnika [a, b] × [c, d] je širina krat
višina (b − a)(d − c).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-formula
besedilo: »$(x, y) \in [2, 5] \times [1, 3] \iff 2 \le x \le 5 \wedge 1 \le y \le 3$; ploščina pravokotnika je širina krat višina« -/
theorem primer3_formula (a b c d : ℝ) (hab : a ≤ b) :
    (∀ x y : ℝ, (x, y) ∈ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 ↔ (2 ≤ x ∧ x ≤ 5) ∧ (1 ≤ y ∧ y ≤ 3)) ∧
    volume (Set.Icc a b ×ˢ Set.Icc c d) = ENNReal.ofReal ((b - a) * (d - c)) := by
  refine ⟨fun _ _ => Iff.rfl, ?_⟩
  rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
    ← ENNReal.ofReal_mul (sub_nonneg.2 hab)]
/-- Predpostavka trditve `primer3_formula` se da izpolniti (rezervat [2, 5] × [1, 3]). -/
example := primer3_formula 2 5 1 3 (by norm_num)

/-- Primer 3, korak 2: 2 ≤ 4 ≤ 5 in 1 ≤ 2 ≤ 3, zato je koča K(4, 2) v rezervatu R = [2, 5] × [1, 3].
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-koca
besedilo: »Koča: $2 \le 4 \le 5$ in $1 \le 2 \le 3$; obe neenakosti držita, zato $K \in R$.« -/
theorem primer3_koca : ((2 : ℝ) ≤ 4 ∧ (4 : ℝ) ≤ 5) ∧ ((1 : ℝ) ≤ 2 ∧ (2 : ℝ) ≤ 3) ∧
    ((4 : ℝ), (2 : ℝ)) ∈ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 :=
  ⟨by norm_num, by norm_num, ⟨⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩⟩

/-- Primer 3, korak 3: za izvir I(2, 4) prva neenakost drži, druga ne (4 > 3), zato I ∉ R; splošno zadošča ena koordinata
zunaj.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-izvir
besedilo: »Izvir: $2 \le 2 \le 5$ drži, a $4 > 3$, zato $I \notin R$. Ena koordinata zunaj je dovolj.« -/
theorem primer3_izvir : ((2 : ℝ) ≤ 2 ∧ (2 : ℝ) ≤ 5) ∧ (4 : ℝ) > 3 ∧
    ((2 : ℝ), (4 : ℝ)) ∉ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 ∧
    ∀ x y : ℝ, x ∉ Set.Icc (2 : ℝ) 5 ∨ y ∉ Set.Icc (1 : ℝ) 3 ↔ (x, y) ∉ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 :=
  ⟨by norm_num, by norm_num, fun h => absurd h.2.2 (by norm_num), fun _ _ => not_and_or.symm⟩

/-- Primer 3: R = [2, 5] × [1, 3]; K(4, 2) ∈ R, I(2, 4) ∉ R.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-tocke
besedilo: »koča je v rezervatu, izvir ne« -/
theorem primer3_tocke : ((4 : ℝ), (2 : ℝ)) ∈ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 ∧
    ((2 : ℝ), (4 : ℝ)) ∉ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 := by
  simp only [Set.mem_prod, Set.mem_Icc]; norm_num

/-- Primer 3, korak 4: ploščina R je (5 − 2) · (3 − 1) = 3 · 2 = 6 (km²).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-ploscina
besedilo: »zato je ploščina $3 \cdot 2 = 6\,\text{km}^2$« -/
theorem primer3_ploscina : volume (Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3) = ENNReal.ofReal 6 := by
  calc volume (Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3)
      = ENNReal.ofReal (5 - 2) * ENNReal.ofReal (3 - 1) := by
        rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc]
    _ = ENNReal.ofReal (3 * 2) := by rw [← ENNReal.ofReal_mul (by norm_num)]; norm_num
    _ = ENNReal.ofReal 6 := by norm_num

/-- Primer 3, korak 5: [1, 3] × [2, 5] ima enako ploščino 6, a je drug rezervat (K(4, 2) leži v R, ne pa v njem).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer3-drug
besedilo: »Ima enako ploščino, a je drug rezervat« -/
theorem primer3_drug : volume (Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (2 : ℝ) 5) = ENNReal.ofReal 6 ∧
    Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (2 : ℝ) 5 ≠ Set.Icc (2 : ℝ) 5 ×ˢ Set.Icc (1 : ℝ) 3 := by
  constructor
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
      ← ENNReal.ofReal_mul (by norm_num)]; norm_num
  · intro h
    have : ((4 : ℝ), (2 : ℝ)) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (2 : ℝ) 5 := h ▸ primer3_tocke.1
    simp only [Set.mem_prod, Set.mem_Icc] at this; norm_num at this

/-- Primer 4, formula: X je element 𝒫(A) natanko tedaj, ko X ⊆ A; vse podmnožice dobimo po velikosti 0, 1, 2, 3.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer4-formula
besedilo: »$\mathcal{P}(A) = \{X \mid X \subseteq A\}$; naštevaj po velikosti podmnožic« -/
theorem primer4_formula : (∀ A X : Finset String, X ∈ A.powerset ↔ X ⊆ A) ∧
    let A : Finset String := {"Piran", "Bled", "Ptuj"}
    A.powerset = A.powersetCard 0 ∪ A.powersetCard 1 ∪ A.powersetCard 2 ∪ A.powersetCard 3 :=
  ⟨fun _ _ => Finset.mem_powerset, by decide⟩

/-- Primer 4, preizkus (višja raven): |A| = 3, zato je načrtov 2³ = 8.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer4-preizkus
besedilo: »(višja raven) Preizkus: $2^3 = 8$.« -/
theorem primer4_preizkus : ({"Piran", "Bled", "Ptuj"} : Finset String).card = 3 ∧
    ({"Piran", "Bled", "Ptuj"} : Finset String).powerset.card = 2 ^ 3 ∧ (2 : ℕ) ^ 3 = 8 := by decide

/-- Primer 4 in premisli: 𝒫({Piran, Bled, Ptuj}) ima 1 + 3 + 3 + 1 = 8 elementov (po velikosti 0, 1, 2, 3), 2³ = 8.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#primer4
besedilo: »Skupaj $1 + 3 + 3 + 1 = 8$ načrtov.« -/
theorem primer4 :
    let A : Finset String := {"Piran", "Bled", "Ptuj"}
    A.powerset = {∅, {"Piran"}, {"Bled"}, {"Ptuj"}, {"Piran", "Bled"}, {"Piran", "Ptuj"}, {"Bled", "Ptuj"},
      {"Piran", "Bled", "Ptuj"}} ∧
    (A.powersetCard 0).card = 1 ∧ (A.powersetCard 1).card = 3 ∧ (A.powersetCard 2).card = 3 ∧
    (A.powersetCard 3).card = 1 ∧ 1 + 3 + 3 + 1 = 8 ∧ A.powerset.card = 2 ^ 3 ∧ (2 : ℕ) ^ 3 = 8 := by decide

/-! ## Za maturo -/

/-- Naloga 1, korak 1: vsak element iz A = {−1, 0, 2} z vsakim iz B = {1, 3}, prva komponenta iz A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga1-pari
besedilo: »Vsak element iz $A$ združimo z vsakim elementom iz $B$, prva komponenta je iz $A$: $A \times B = \{(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)\}$.« -/
theorem naloga1_pari : ({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ) =
      {(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)} ∧
    (({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ)).image Prod.fst = {-1, 0, 2} := by decide

/-- Naloga 1, preizkus: |A| = 3, |B| = 2, zato 3 · 2 = 6 parov.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga1-preizkus
besedilo: »Preizkus: $|A \times B| = 3 \cdot 2 = 6$ parov.« -/
theorem naloga1_preizkus : ({-1, 0, 2} : Finset ℤ).card = 3 ∧ ({1, 3} : Finset ℤ).card = 2 ∧
    (({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ)).card = 3 * 2 ∧ 3 * 2 = 6 := by decide

/-- Naloga 1, korak 3: šest točk leži v dveh vrstah po tri: pri y = 1 in pri y = 3.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga1-vrsti
besedilo: »Graf je šest točk v dveh vrstah, pri $y = 1$ in pri $y = 3$:« -/
theorem naloga1_vrsti :
    let G := ({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ)
    G.card = 6 ∧ G.image Prod.snd = {1, 3} ∧ G.filter (fun p => p.2 = 1) = {(-1, 1), (0, 1), (2, 1)} ∧
    G.filter (fun p => p.2 = 3) = {(-1, 3), (0, 3), (2, 3)} := by decide

/-- Naloga 1, odgovor: točke (x, y) grafa so natanko tiste z x ∈ {−1, 0, 2} in y ∈ {1, 3}, to je šest naštetih točk; v
realni ravnini jih je natanko šest (graf ni lik ali daljica).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga1-odgovor
besedilo: »Odgovor: $A \times B = \{(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)\}$; graf je šest posameznih točk.« -/
theorem naloga1_odgovor (x y : ℝ) :
    ((x, y) ∈ ({-1, 0, 2} : Set ℝ) ×ˢ ({1, 3} : Set ℝ) ↔ (x, y) = (-1, 1) ∨ (x, y) = (-1, 3) ∨ (x, y) = (0, 1) ∨
      (x, y) = (0, 3) ∨ (x, y) = (2, 1) ∨ (x, y) = (2, 3)) ∧
    (({-1, 0, 2} : Set ℝ) ×ˢ ({1, 3} : Set ℝ)).ncard = 6 := by
  constructor
  · simp only [Set.mem_prod, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]; tauto
  · rw [(moc_katalog _ _ (Set.toFinite _) (Set.toFinite _)).2, Set.ncard_pair (by norm_num),
      Set.ncard_insert_of_notMem (by norm_num), Set.ncard_pair (by norm_num)]

/-- Naloga 1: A = {−1, 0, 2}, B = {1, 3}: šest parov, 3 · 2 = 6.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga1
besedilo: »$A \times B = \{(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)\}$. 2. Preizkus: $|A \times B| = 3 \cdot 2 = 6$ parov.« -/
theorem naloga1 : ({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ) =
      {(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)} ∧
    (({-1, 0, 2} : Finset ℤ) ×ˢ ({1, 3} : Finset ℤ)).card = 3 * 2 ∧ 3 * 2 = 6 := by decide

/-- Naloga 2 a): 0 ∈ [−1, 2] in 2 ∈ [1, 3], zato T(0, 2) ∈ A × B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-t
besedilo: »a) Za $T(0, 2)$ velja $0 \in [-1, 2]$ in $2 \in [1, 3]$, zato $T \in A \times B$.« -/
theorem naloga2_t : (0 : ℝ) ∈ Set.Icc (-1 : ℝ) 2 ∧ (2 : ℝ) ∈ Set.Icc (1 : ℝ) 3 ∧
    ((0 : ℝ), (2 : ℝ)) ∈ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 := by
  simp only [Set.mem_prod, Set.mem_Icc]; norm_num

/-- Naloga 2 a): 2 ∈ [−1, 2], a 0 ∉ [1, 3], zato L(2, 0) ∉ A × B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-l
besedilo: »a) Za $L(2, 0)$ velja $2 \in [-1, 2]$, toda $0 \notin [1, 3]$, zato $L \notin A \times B$.« -/
theorem naloga2_l : (2 : ℝ) ∈ Set.Icc (-1 : ℝ) 2 ∧ (0 : ℝ) ∉ Set.Icc (1 : ℝ) 3 ∧
    ((2 : ℝ), (0 : ℝ)) ∉ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 := by
  simp only [Set.mem_prod, Set.mem_Icc]; norm_num

/-- Naloga 2 b): grafa A × B in B × A sta pravokotnika z robom, podana z neenačbami.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-grafa
besedilo: »$A \times B$ je pravokotnik z $-1 \le x \le 2$ in $1 \le y \le 3$, $B \times A$ pa pravokotnik z $1 \le x \le 3$ in $-1 \le y \le 2$. Oba vključujeta rob« -/
theorem naloga2_grafa (x y : ℝ) :
    ((x, y) ∈ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ↔ (-1 ≤ x ∧ x ≤ 2) ∧ (1 ≤ y ∧ y ≤ 3)) ∧
    ((x, y) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 ↔ (1 ≤ x ∧ x ≤ 3) ∧ (-1 ≤ y ∧ y ≤ 2)) ∧
    IsClosed (Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3) ∧ IsClosed (Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2) :=
  ⟨Iff.rfl, Iff.rfl, isClosed_Icc.prod isClosed_Icc, isClosed_Icc.prod isClosed_Icc⟩

/-- Naloga 2 a), d): A = [−1, 2], B = [1, 3]; T(0, 2) ∈ A × B, L(2, 0) ∉ A × B, L ∈ B × A, zato A × B ≠ B × A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-ad
besedilo: »ker je $(2, 0) \in B \times A$ in $(2, 0) \notin A \times B$, je $A \times B \neq B \times A$« -/
theorem naloga2_ad :
    ((0 : ℝ), (2 : ℝ)) ∈ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ∧
    ((2 : ℝ), (0 : ℝ)) ∉ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ∧
    ((2 : ℝ), (0 : ℝ)) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 ∧
    Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ≠ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 := by
  have hL : ((2 : ℝ), (0 : ℝ)) ∉ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 := by
    simp only [Set.mem_prod, Set.mem_Icc]; norm_num
  have hL' : ((2 : ℝ), (0 : ℝ)) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 := by
    simp only [Set.mem_prod, Set.mem_Icc]; norm_num
  refine ⟨by simp only [Set.mem_prod, Set.mem_Icc]; norm_num, hL, hL', fun h => hL (h ▸ hL')⟩

/-- Naloga 2 c): A ∩ B = [1, 2], presek grafov je [1, 2] × [1, 2], ploščina (2 − 1) · (2 − 1) = 1 · 1 = 1.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-c
besedilo: »presek grafov je $[1, 2] \times [1, 2]$ s ploščino $1$« -/
theorem naloga2_c :
    Set.Icc (-1 : ℝ) 2 ∩ Set.Icc 1 3 = Set.Icc 1 2 ∧
    (Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3) ∩ (Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2) =
      Set.Icc (1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 2 ∧
    volume (Set.Icc (1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 2) = ENNReal.ofReal ((2 - 1) * (2 - 1)) ∧
    ((2 : ℝ) - 1) * (2 - 1) = 1 * 1 ∧ (1 : ℝ) * 1 = 1 := by
  have h1 : Set.Icc (-1 : ℝ) 2 ∩ Set.Icc 1 3 = Set.Icc 1 2 := by
    rw [Set.Icc_inter_Icc]; norm_num
  have h2 : Set.Icc (1 : ℝ) 3 ∩ Set.Icc (-1) 2 = Set.Icc 1 2 := by
    rw [Set.Icc_inter_Icc]; norm_num
  refine ⟨h1, by rw [Set.prod_inter_prod, h1, h2], ?_, by norm_num, by norm_num⟩
  rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, ← ENNReal.ofReal_mul (by norm_num)]

/-- Naloga 2 c): presek [1, 2] × [1, 2] je kvadrat s stranico 2 − 1 = 1 in ploščino 1 · 1 = 1.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-kvadrat
besedilo: »c) To je kvadrat s stranico $2 - 1 = 1$, njegova ploščina je $1 \cdot 1 = 1$ kvadratna enota.« -/
theorem naloga2_kvadrat : (2 : ℝ) - 1 = 1 ∧ volume (Set.Icc (1 : ℝ) 2) = ENNReal.ofReal 1 ∧
    volume (Set.Icc (1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 2) = ENNReal.ofReal (1 * 1) ∧ (1 : ℝ) * 1 = 1 := by
  refine ⟨by norm_num, by rw [Real.volume_Icc]; norm_num, ?_, by norm_num⟩
  rw [(primer3_formula 1 2 1 2 (by norm_num)).2]; norm_num

/-- Naloga 2 d): L(2, 0) je v B × A (2 ∈ B, 0 ∈ A), v A × B pa ne, zato imata množici različne elemente.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga2-razlicni
besedilo: »d) Točka $L(2, 0)$ leži na grafu $B \times A$, ker je $2 \in B$ in $0 \in A$, po a) pa ne leži na grafu $A \times B$. Množici imata torej različne elemente.« -/
theorem naloga2_razlicni : (2 : ℝ) ∈ Set.Icc (1 : ℝ) 3 ∧ (0 : ℝ) ∈ Set.Icc (-1 : ℝ) 2 ∧
    ((2 : ℝ), (0 : ℝ)) ∈ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 ∧
    ((2 : ℝ), (0 : ℝ)) ∉ Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ∧
    Set.Icc (-1 : ℝ) 2 ×ˢ Set.Icc (1 : ℝ) 3 ≠ Set.Icc (1 : ℝ) 3 ×ˢ Set.Icc (-1 : ℝ) 2 :=
  ⟨naloga2_ad.2.2.1.1, naloga2_ad.2.2.1.2, naloga2_ad.2.2.1, naloga2_ad.2.1, naloga2_ad.2.2.2⟩

/-- Naloga 3 a): podmnožice B = {0, 5} po velikosti: z 0 elementi ∅, z enim {0} in {5}, z dvema {0, 5}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3a
besedilo: »a) Podmnožice naštejemo po velikosti: $\emptyset$; $\{0\}$, $\{5\}$; $\{0, 5\}$. Torej je $\mathcal{P}(B) = \{\emptyset, \{0\}, \{5\}, \{0, 5\}\}$.« -/
theorem naloga3a :
    let B : Finset ℕ := {0, 5}
    B.powersetCard 0 = {∅} ∧ B.powersetCard 1 = {{0}, {5}} ∧ B.powersetCard 2 = {{0, 5}} ∧
    B.powerset = {∅, {0}, {5}, {0, 5}} := by decide

/-- Naloga 3 b): |A| = 3, zato |𝒫(A)| = 2³ = 8.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3b-potencna
besedilo: »b) Ker je $|A| = 3$, je $|\mathcal{P}(A)| = 2^3 = 8$.« -/
theorem naloga3b_potencna : ({1, 2, 3} : Finset ℕ).card = 3 ∧ ({1, 2, 3} : Finset ℕ).powerset.card = 2 ^ 3 ∧
    (2 : ℕ) ^ 3 = 8 := by decide

/-- Naloga 3 b): |𝒫(B)| = 4, zato |A × 𝒫(B)| = |A| · |𝒫(B)| = 3 · 4 = 12.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3b-produkt
besedilo: »b) Ker je $|\mathcal{P}(B)| = 4$, je $|A \times \mathcal{P}(B)| = |A| \cdot |\mathcal{P}(B)| = 3 \cdot 4 = 12$.« -/
theorem naloga3b_produkt :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {0, 5}
    B.powerset.card = 4 ∧ (A ×ˢ B.powerset).card = A.card * B.powerset.card ∧ A.card * B.powerset.card = 3 * 4 ∧
    3 * 4 = 12 := by decide

/-- Naloga 3 c): {5} ⊆ B, zato je {5} element 𝒫(B).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3c-prva
besedilo: »c) $\{5\} \subseteq B$, zato je $\{5\} \in \mathcal{P}(B)$: izjava je pravilna.« -/
theorem naloga3c_prva : ({5} : Finset ℕ) ⊆ {0, 5} ∧ mn {5} ∈ potencna {0, 5} := by decide

/-- Naloga 3 c): število 5 je element B, ni pa element 𝒫(B), ker so vsi elementi 𝒫(B) množice X ⊆ B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3c-druga
besedilo: »c) Elementi $\mathcal{P}(B)$ so podmnožice množice $B$. Število $5$ je element množice $B$, ni pa njena podmnožica, zato je izjava $5 \in \mathcal{P}(B)$ nepravilna.« -/
theorem naloga3c_druga : 5 ∈ ({0, 5} : Finset ℕ) ∧ st 5 ∉ potencna {0, 5} ∧
    ∀ z : Objekt, z ∈ potencna {0, 5} ↔ ∃ X : Finset ℕ, X ⊆ {0, 5} ∧ z = mn X :=
  ⟨by decide, by decide, fun z => by simp only [potencna, Finset.mem_image, Finset.mem_powerset, eq_comm]⟩

/-- Naloga 3 c): prva komponenta para ({0}, 2) ni iz A, zato par ni v A × 𝒫(B); (2, {0}) pa je.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3c-tretja
besedilo: »c) Prva komponenta para v $A \times \mathcal{P}(B)$ mora biti iz $A$, a $\{0\} \notin A$. Izjava je nepravilna; pravilno bi bilo $(2, \{0\}) \in A \times \mathcal{P}(B)$.« -/
theorem naloga3c_tretja :
    let A : Finset Objekt := {st 1, st 2, st 3}
    mn {0} ∉ A ∧ (mn {0}, st 2) ∉ A ×ˢ potencna {0, 5} ∧ (st 2, mn {0}) ∈ A ×ˢ potencna {0, 5} := by decide

/-- Naloga 3 a), b), c): B = {0, 5}: 𝒫(B) = {∅, {0}, {5}, {0, 5}}; |𝒫(A)| = 2³ = 8, |A × 𝒫(B)| = 3 · 4 = 12;
{5} ⊆ B, zato {5} ∈ 𝒫(B); 5 je element B; (2, {0}) ∈ A × 𝒫(B).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3-abc
besedilo: »$\mathcal{P}(B) = \{\emptyset, \{0\}, \{5\}, \{0, 5\}\}$; $|\mathcal{P}(A)| = 8$, $|A \times \mathcal{P}(B)| = 12$« -/
theorem naloga3_abc :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {0, 5}
    B.powerset = {∅, {0}, {5}, {0, 5}} ∧ A.powerset.card = 2 ^ 3 ∧ (2 : ℕ) ^ 3 = 8 ∧ B.powerset.card = 4 ∧
    (A ×ˢ B.powerset).card = 3 * 4 ∧ 3 * 4 = 12 ∧ ({5} : Finset ℕ) ⊆ B ∧ ({5} : Finset ℕ) ∈ B.powerset ∧
    5 ∈ B ∧ (2, ({0} : Finset ℕ)) ∈ A ×ˢ B.powerset := by decide

/-- Naloga 3 d) in RACUN »resi: 2^n = 128«: 2ⁿ = 128 ⇔ n = 7.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#resi-128
besedilo: »velja $2^n = 128 = 2^7$, zato je $n = 7$« -/
theorem resi_128 (n : ℕ) : 2 ^ n = 128 ↔ n = 7 := by
  constructor
  · intro h; exact Nat.pow_right_injective le_rfl (by simpa using h)
  · rintro rfl; norm_num

/-- Naloga 3 d): podmnožice množice S, ki ne vsebujejo a ∈ S, so natanko podmnožice S ∖ {a}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#brez-elementa
besedilo: »Podmnožice nove množice, ki ne vsebujejo števila $1$, so natanko podmnožice množice preostalih $6$ elementov.« -/
theorem brez_elementa {α : Type*} [DecidableEq α] (S : Finset α) (a : α) :
    S.powerset.filter (fun X => a ∉ X) = (S.erase a).powerset := by
  ext X; simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_erase]

/-- Naloga 3 d): če množici A = {1, 2, 3} dodamo elemente in ima nova množica S 128 podmnožic, ima S 7 elementov,
dodali smo 7 − 3 = 4 elemente, števila 1 pa ne vsebuje 2⁶ = 64 podmnožic.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#naloga3-d
besedilo: »dodali smo $4$ elemente, $64$ podmnožic ne vsebuje števila $1$« -/
theorem naloga3_d (S : Finset ℕ) (hA : ({1, 2, 3} : Finset ℕ) ⊆ S) (h : S.powerset.card = 128) :
    S.card = 7 ∧ (S \ {1, 2, 3}).card = 7 - 3 ∧ 7 - 3 = 4 ∧
    (S.powerset.filter (fun X => 1 ∉ X)).card = 2 ^ 6 ∧ (2 : ℕ) ^ 6 = 64 := by
  rw [Finset.card_powerset] at h
  have h7 : S.card = 7 := (resi_128 _).mp h
  have h1 : (1 : ℕ) ∈ S := hA (by decide)
  refine ⟨h7, ?_, rfl, ?_, by norm_num⟩
  · rw [Finset.card_sdiff_of_subset hA, h7]; rfl
  · rw [brez_elementa, Finset.card_powerset, Finset.card_erase_of_mem h1, h7]

/-- Predpostavke `naloga3_d` se dajo izpolniti (S = {1, …, 7}). -/
example := naloga3_d (Finset.Icc 1 7) (by decide) (by rw [Finset.card_powerset]; simp)

/-! ## Drugače -/

/-- Kot zgodba: 6 stolpcev a–f in 5 vrstic: 6 · 5 = 30 kvadratov; (d, 4) je kvadrat. Tri znamenitosti dajo 8
načrtov, z muzejem 16 (ne 8 + 1).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kot-zgodba
besedilo: »Ana ugotovi, da načrtov ni $8 + 1$, ampak $16$« -/
theorem kot_zgodba :
    (({"a", "b", "c", "d", "e", "f"} : Finset String) ×ˢ Finset.Icc 1 5).card = 6 * 5 ∧ 6 * 5 = 30 ∧
    ("d", 4) ∈ ({"a", "b", "c", "d", "e", "f"} : Finset String) ×ˢ Finset.Icc 1 5 ∧
    ({"grad", "jama", "slap"} : Finset String).powerset.card = 8 ∧
    ({"muzej", "grad", "jama", "slap"} : Finset String).powerset.card = 16 ∧ 8 + 1 ≠ 16 := by decide

/-- Kot zgodba: 6 stolpcev (a–f) po 5 kvadratov (vrstice 1–5) je 6 · 5 = 30 kvadratov, to je moč produkta.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#zgodba-kvadrati
besedilo: »$6$ stolpcev, v vsakem $5$ kvadratov, torej $6 \cdot 5 = 30$. To je moč kartezičnega produkta množice stolpcev in množice vrstic.« -/
theorem zgodba_kvadrati :
    let S : Finset String := {"a", "b", "c", "d", "e", "f"}
    let V : Finset ℕ := Finset.Icc 1 5
    S.card = 6 ∧ V.card = 5 ∧ (S ×ˢ V).card = S.card * V.card ∧ (S ×ˢ V).card = 6 * 5 ∧ 6 * 5 = 30 := by decide

/-- Kot zgodba: »4« ni med stolpci, zato par (4, d) ni kvadrat zemljevida, par (d, 4) pa je (črke in števila so elementi
skupnega tipa).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#zgodba-obrnjen-par
besedilo: »Brat Jan ga išče v $(4, d)$ in ga seveda ne najde, ker na zemljevidu stolpca »4« sploh ni.« -/
theorem zgodba_obrnjen_par :
    let S : Finset (String ⊕ ℕ) := {.inl "a", .inl "b", .inl "c", .inl "d", .inl "e", .inl "f"}
    let V : Finset (String ⊕ ℕ) := {.inr 1, .inr 2, .inr 3, .inr 4, .inr 5}
    .inr 4 ∉ S ∧ (.inr 4, .inl "d") ∉ S ×ˢ V ∧ (.inl "d", .inr 4) ∈ S ×ˢ V := by decide

/-- Korak za korakom: A = {1, 2, 3}, B = {4, 5}: tabela parov, 3 · 2 = 6, |B × A| = 6, (1, 4) ∉ B × A,
𝒫(B) in 𝒫(A) po velikosti (1 + 3 + 3 + 1 = 8), 2² = 4, 2³ = 8.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-za-korakom
besedilo: »2. **Moč.** Tri vrstice po dve polji: $|A \times B| = 3 \cdot 2 = 6$. 3. **Obratni produkt.** $B \times A$ ima tudi $6$ elementov, a $(1, 4) \notin B \times A$, ker $1 \notin B$. 4. **Potenčna množica od $B$.** Po velikosti: $\emptyset$; $\{4\}$, $\{5\}$; $\{4, 5\}$. Torej $\mathcal{P}(B) = \{\emptyset, \{4\}, \{5\}, \{4, 5\}\}$. 5. **Potenčna množica od $A$.** $\emptyset$; $\{1\}$, $\{2\}$, $\{3\}$; $\{1, 2\}$, $\{1, 3\}$, $\{2, 3\}$; $\{1, 2, 3\}$, skupaj $1 + 3 + 3 + 1 = 8$. 6. (višja raven) **Preizkus z močjo.** $|\mathcal{P}(B)| = 2^2 = 4$ in $|\mathcal{P}(A)| = 2^3 = 8$.« -/
theorem korak_za_korakom :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {4, 5}
    A ×ˢ B = {(1, 4), (1, 5), (2, 4), (2, 5), (3, 4), (3, 5)} ∧ (A ×ˢ B).card = 3 * 2 ∧ 3 * 2 = 6 ∧
    (B ×ˢ A).card = 6 ∧ (1, 4) ∉ B ×ˢ A ∧
    B.powerset = {∅, {4}, {5}, {4, 5}} ∧
    A.powerset = {∅, {1}, {2}, {3}, {1, 2}, {1, 3}, {2, 3}, {1, 2, 3}} ∧ 1 + 3 + 3 + 1 = 8 ∧
    B.powerset.card = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 ∧ A.powerset.card = 2 ^ 3 ∧ (2 : ℕ) ^ 3 = 8 := by decide

/-! ## Preveri se -/

/-- Korak za korakom 2: tabela ima 3 vrstice po 2 polji, zato |A × B| = 3 · 2 = 6.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-moc
besedilo: »**Moč.** Tri vrstice po dve polji: $|A \times B| = 3 \cdot 2 = 6$.« -/
theorem korak_moc :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {4, 5}
    (A ×ˢ B).filter (fun p => p.1 = 1) = {(1, 4), (1, 5)} ∧ (A ×ˢ B).filter (fun p => p.1 = 2) = {(2, 4), (2, 5)} ∧
    (A ×ˢ B).filter (fun p => p.1 = 3) = {(3, 4), (3, 5)} ∧ (A ×ˢ B).card = 3 * 2 ∧ 3 * 2 = 6 := by decide

/-- Korak za korakom 3: tudi B × A ima 6 elementov, (1, 4) pa ni med njimi, ker 1 ∉ B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-obratni
besedilo: »**Obratni produkt.** $B \times A$ ima tudi $6$ elementov, a $(1, 4) \notin B \times A$, ker $1 \notin B$.« -/
theorem korak_obratni :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {4, 5}
    (B ×ˢ A).card = 6 ∧ 1 ∉ B ∧ (1, 4) ∉ B ×ˢ A := by decide

/-- Korak za korakom 4: podmnožice B = {4, 5} po velikosti 0, 1, 2.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-potencna-b
besedilo: »**Potenčna množica od $B$.** Po velikosti: $\emptyset$; $\{4\}$, $\{5\}$; $\{4, 5\}$. Torej $\mathcal{P}(B) = \{\emptyset, \{4\}, \{5\}, \{4, 5\}\}$.« -/
theorem korak_potencna_b :
    let B : Finset ℕ := {4, 5}
    B.powersetCard 0 = {∅} ∧ B.powersetCard 1 = {{4}, {5}} ∧ B.powersetCard 2 = {{4, 5}} ∧
    B.powerset = {∅, {4}, {5}, {4, 5}} := by decide

/-- Korak za korakom 5: podmnožice A = {1, 2, 3} po velikosti 0, 1, 2, 3; skupaj 1 + 3 + 3 + 1 = 8.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-potencna-a
besedilo: »**Potenčna množica od $A$.** $\emptyset$; $\{1\}$, $\{2\}$, $\{3\}$; $\{1, 2\}$, $\{1, 3\}$, $\{2, 3\}$; $\{1, 2, 3\}$, skupaj $1 + 3 + 3 + 1 = 8$.« -/
theorem korak_potencna_a :
    let A : Finset ℕ := {1, 2, 3}
    A.powersetCard 0 = {∅} ∧ A.powersetCard 1 = {{1}, {2}, {3}} ∧ A.powersetCard 2 = {{1, 2}, {1, 3}, {2, 3}} ∧
    A.powersetCard 3 = {{1, 2, 3}} ∧ A.powerset.card = 1 + 3 + 3 + 1 ∧ 1 + 3 + 3 + 1 = 8 := by decide

/-- Korak za korakom 6 (višja raven): |B| = 2 in |A| = 3, zato 2² = 4 in 2³ = 8 podmnožic.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#korak-preizkus
besedilo: »(višja raven) **Preizkus z močjo.** $|\mathcal{P}(B)| = 2^2 = 4$ in $|\mathcal{P}(A)| = 2^3 = 8$.« -/
theorem korak_preizkus :
    let A : Finset ℕ := {1, 2, 3}
    let B : Finset ℕ := {4, 5}
    B.powerset.card = 2 ^ B.card ∧ B.card = 2 ∧ 2 ^ 2 = 4 ∧ A.powerset.card = 2 ^ A.card ∧ A.card = 3 ∧ 2 ^ 3 = 8 := by
  decide

/-- Preveri se 1: točka (1, 1) je na grafu, ker je 1 v A in v B.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz1-11
besedilo: »Ta točka sodi zraven: $1 \in A$ in $1 \in B$.« -/
theorem kviz1_11 : 1 ∈ ({1, 2, 3} : Finset ℕ) ∧ 1 ∈ ({1, 2} : Finset ℕ) ∧
    (1, 1) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) := by decide

/-- Preveri se 1: točka (3, 2) je na grafu; 3 je v A, ni pa v obeh množicah.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz1-32
besedilo: »Ta sodi zraven: $3 \in A$, $2 \in B$. Morda si pomislil, da $3$ »ni v obeh«, a prva komponenta mora biti le v $A$.« -/
theorem kviz1_32 : 3 ∈ ({1, 2, 3} : Finset ℕ) ∧ 2 ∈ ({1, 2} : Finset ℕ) ∧ 3 ∉ ({1, 2} : Finset ℕ) ∧
    (3, 2) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) := by decide

/-- Preveri se 1: točka (2, 1) je na grafu.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz1-21
besedilo: »Ta sodi zraven: $2 \in A$ in $1 \in B$.« -/
theorem kviz1_21 : 2 ∈ ({1, 2, 3} : Finset ℕ) ∧ 1 ∈ ({1, 2} : Finset ℕ) ∧
    (2, 1) ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) := by decide

/-- Preveri se 1: druga koordinata točke (2, 3) ni iz B, zato točke ni v A × B, je pa v B × A.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz1-23
besedilo: »Druga koordinata mora biti iz $B = \{1, 2\}$, točka $(2, 3)$ pa ima drugo koordinato $3 \notin B$. Par $(2, 3)$ bi bil v $B \times A$, ne v $A \times B$.« -/
theorem kviz1_23 : (∀ p ∈ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ), p.2 ∈ ({1, 2} : Finset ℕ)) ∧
    3 ∉ ({1, 2} : Finset ℕ) ∧ (2, 3) ∉ ({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2} : Finset ℕ) ∧
    (2, 3) ∈ ({1, 2} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ) := by decide

/-- Predpostavka v trditvi `kviz1_23` se da izpolniti (točka (3, 2)). -/
example := kviz1_23.1 (3, 2) (by decide)

/-- Preveri se 2: z enim novim elementom v A se |A × B| poveča za |B|; pri |A| = 5, |B| = 4: 6 · 4 − 5 · 4 = 4.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz2
besedilo: »razlika je $4$, po en nov par za vsak element iz $B$.« -/
theorem kviz2 {α β : Type*} [DecidableEq α] (A : Finset α) (B : Finset β) (a : α) (ha : a ∉ A) :
    ((insert a A) ×ˢ B).card = (A ×ˢ B).card + B.card := by
  rw [Finset.card_product, Finset.card_product, Finset.card_insert_of_notMem ha]; ring

/-- Predpostavke `kviz2` se dajo izpolniti; številke kviza: 5 · 4 = 20, 6 · 4 = 24, 6 · 4 − 5 · 4 = 4. -/
example := kviz2 (Finset.range 5) (Finset.range 4) 5 (by decide)
example : 5 * 4 = 20 ∧ 6 * 4 = 24 ∧ 6 * 4 - 5 * 4 = 4 := by decide

/-- Preveri se 2, napačna pot 1: novi pari so natanko (a, b) za vseh |B| = 4 elementov b, zato se produkt poveča za 4, ne
za 1.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz2-novi-pari
besedilo: »Tako bi bilo, če bi se moči seštevale. Nov element tvori par z vsakim od $4$ elementov množice $B$.« -/
theorem kviz2_novi_pari {α β : Type*} [DecidableEq α] [DecidableEq β] (A : Finset α) (B : Finset β) (a : α)
    (ha : a ∉ A) (hB : B.card = 4) :
    (insert a A ×ˢ B) \ (A ×ˢ B) = {a} ×ˢ B ∧ ((insert a A ×ˢ B) \ (A ×ˢ B)).card = 4 ∧
    (insert a A).card + B.card = (A.card + B.card) + 1 := by
  have e : (insert a A ×ˢ B) \ (A ×ˢ B) = {a} ×ˢ B := by
    ext ⟨x, y⟩
    simp only [Finset.mem_sdiff, Finset.mem_product, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨⟨h | h, hy⟩, hn⟩
      · exact ⟨h, hy⟩
      · exact absurd ⟨h, hy⟩ hn
    · rintro ⟨rfl, hy⟩; exact ⟨⟨Or.inl rfl, hy⟩, fun h => ha h.1⟩
  refine ⟨e, by rw [e, Finset.card_product, Finset.card_singleton, hB], ?_⟩
  rw [Finset.card_insert_of_notMem ha]; ring
/-- Predpostavki trditve `kviz2_novi_pari` se dasta izpolniti (|A| = 5, |B| = 4). -/
example := kviz2_novi_pari (Finset.range 5) (Finset.range 4) 5 (by decide) (by decide)

/-- Preveri se 2, napačna pot 24: 6 · 4 = 24 je nova moč produkta, povečanje pa je 24 − 20 = 4.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz2-nova-moc
besedilo: »To je nova moč $6 \cdot 4$, vprašanje pa sprašuje, za koliko se je povečala.« -/
theorem kviz2_nova_moc {α β : Type*} [DecidableEq α] (A : Finset α) (B : Finset β) (a : α) (ha : a ∉ A)
    (hA : A.card = 5) (hB : B.card = 4) :
    (insert a A ×ˢ B).card = 6 * 4 ∧ 6 * 4 = 24 ∧ (insert a A ×ˢ B).card - (A ×ˢ B).card = 4 ∧ 4 ≠ 24 := by
  rw [Finset.card_product, Finset.card_product, Finset.card_insert_of_notMem ha, hA, hB]; decide
/-- Predpostavke trditve `kviz2_nova_moc` se dajo izpolniti (|A| = 5, |B| = 4). -/
example := kviz2_nova_moc (Finset.range 5) (Finset.range 4) 5 (by decide) (by decide) (by decide)

/-- Preveri se 3: Nikin 4. korak: pravilno je 𝒫({a, b}) = {∅, {a}, {b}, {a, b}}.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz3
besedilo: »Pravilno je $\mathcal{P}(\{a, b\}) = \{\emptyset, \{a\}, \{b\}, \{a, b\}\}$.« -/
theorem kviz3 : ({"a", "b"} : Finset String).powerset = {∅, {"a"}, {"b"}, {"a", "b"}} := by decide

/-- Preveri se 3: Nikin zapis {a, b, {a, b}} (tu a = 1, b = 2) ni 𝒫({a, b}): manjka ∅, namesto množic {a}, {b} sta v njem
elementa a, b.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz3-nika
besedilo: »V 4. koraku je Nika izpustila $\emptyset$ in namesto množic $\{a\}$, $\{b\}$ zapisala elementa $a$, $b$.« -/
theorem kviz3_nika : ({st 1, st 2, mn {1, 2}} : Finset Objekt) ≠ potencna {1, 2} ∧
    potencna {1, 2} \ {st 1, st 2, mn {1, 2}} = {mn ∅, mn {1}, mn {2}} ∧
    ({st 1, st 2, mn {1, 2}} : Finset Objekt) \ potencna {1, 2} = {st 1, st 2} := by decide

/-- Preveri se 4: |A × B| = 42 in |A| = 6 ⇒ |B| = 42 : 6 = 7.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz4
besedilo: »$6 \cdot |B| = 42$, zato $|B| = 42 : 6 = 7$.« -/
theorem kviz4 {α β : Type*} (A : Finset α) (B : Finset β) (h : (A ×ˢ B).card = 42) (hA : A.card = 6) :
    B.card = 42 / 6 ∧ 42 / 6 = 7 := by
  rw [Finset.card_product, hA] at h; omega

/-- Predpostavke `kviz4` se dajo izpolniti (A = {0, …, 5}, B = {0, …, 6}). -/
example := kviz4 (Finset.range 6) (Finset.range 7) (by decide) (by decide)

/-- Preveri se 4, napačna pot 36: 42 − 6 = 36 ne ustreza, ker je |A| · |B| = 42 (6 · 36 ≠ 42).
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz4-odstevanje
besedilo: »Odštel si $42 - 6$, kot da bi se moči seštevale. Velja $|A| \cdot |B| = 42$.« -/
theorem kviz4_odstevanje {α β : Type*} (A : Finset α) (B : Finset β) (h : (A ×ˢ B).card = 42) (hA : A.card = 6) :
    42 - 6 = 36 ∧ A.card * B.card = 42 ∧ B.card ≠ 36 := by
  rw [Finset.card_product] at h
  exact ⟨rfl, h, fun e => by rw [hA, e] at h; omega⟩
/-- Predpostavki trditve `kviz4_odstevanje` se dasta izpolniti. -/
example := kviz4_odstevanje (Finset.range 6) (Finset.range 7) (by decide) (by decide)

/-- Preveri se 4, napačna pot 252: 42 · 6 = 252 ne ustreza enačbi 6 · |B| = 42; deljenje da |B| = 42 : 6.
trditev: MAT-SS-1/kartezicni-produkt-in-potencna-mnozica#kviz4-mnozenje
besedilo: »Pomnožil si $42 \cdot 6$. Iz $6 \cdot |B| = 42$ moraš deliti.« -/
theorem kviz4_mnozenje {α β : Type*} (A : Finset α) (B : Finset β) (h : (A ×ˢ B).card = 42) (hA : A.card = 6) :
    42 * 6 = 252 ∧ 6 * B.card = 42 ∧ B.card = 42 / 6 ∧ B.card ≠ 252 := by
  rw [Finset.card_product, hA] at h; omega
/-- Predpostavki trditve `kviz4_mnozenje` se dasta izpolniti. -/
example := kviz4_mnozenje (Finset.range 6) (Finset.range 7) (by decide) (by decide)

/-- Preveri se 5: 𝒫({p, q, r}) po velikosti: 1 + 3 + 3 + 1 = 8 podmnožic.
pomozno – razlaga kviza 5 pove le, zakaj naštevamo po velikosti, števila 8 podmnožic ne -/
theorem kviz5 :
    let A : Finset String := {"p", "q", "r"}
    (A.powersetCard 0).card = 1 ∧ (A.powersetCard 1).card = 3 ∧ (A.powersetCard 2).card = 3 ∧
    (A.powersetCard 3).card = 1 ∧ 1 + 3 + 3 + 1 = 8 ∧ A.powerset.card = 8 := by decide

/-- RACUN: vse vrstice »vrednost« (resi je `resi_128`).
pomozno – zbirka vrednosti iz skritega bloka RACUN -/
theorem racun : 3 * 2 = 6 ∧ 4 * 3 = 12 ∧ 2 ^ 2 = 4 ∧ 2 ^ 3 = 8 ∧ 1 + 3 + 3 + 1 = 8 ∧ (5 - 2) * (3 - 1) = 6 ∧
    6 * 5 = 30 ∧ 6 * 4 - 5 * 4 = 4 ∧ 42 / 6 = 7 ∧ 5 * 0 = 0 ∧ (2 - 1) * (2 - 1) = 1 ∧ 3 * 4 = 12 ∧
    7 - 3 = 4 ∧ 2 ^ 6 = 64 := by decide

end Evklid.Lekcije.MAT_SS_1.KartezicniProduktInPotencnaMnozica
