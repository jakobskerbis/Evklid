/-
vir: content/lessons/UNI-ULFMF-LOGIKA/mnozice-in-operacije.md
sha256: 24be76f716949590ed81cc03160ae3fa890c474a936d0bd58cd2181d06c77948
Model: splošni zakoni so za množice `Set α` poljubnega tipa α (tip α je univerzalna množica U), moči in konkretni primeri za končne
množice `Finset`; {a, b, c} je tip `Crka` s tremi različnimi elementi, {x, y, z} prav tako. U = {1, …, 60} je `Finset.Icc 1 60`.
Kuratowskijev par in Russellov paradoks sta v teoriji množic Mathliba (`ZFSet`). ℕ v lekciji se začne z 1.
V zgledu {1} ∈ {1, 2} so možni elementi števila ali množice števil (`ℕ ⊕ Set ℕ`): število 1 in množica {1} sta različna objekta.
Ni v Leanu: ravnina ℝ × ℝ = ℝ² (oznaka); opis množice kot zbirke, risbe (Vennov diagram), opis postopkov (naštevanje, tabela), poizvedbe SQL in statistični
modeli kot zgodbe (dokazana so števila), vprašanja nalog in kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_LOGIKA.MnoziceInOperacije

/-- Trije različni elementi a, b, c. -/
inductive Crka | a | b | c deriving DecidableEq
/-- Trije različni elementi x, y, z. -/
inductive Xyz | x | y | z deriving DecidableEq

variable {α β : Type*} (A B C X Y : Set α)

/-! ## Razlaga -/

/-- Razlaga 1: vrstni red in ponavljanje v naštevanju nista pomembna.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#nastevanje
besedilo: »Vrstni red in ponavljanje nista pomembna: $\{1, 2, 3\} = \{3, 1, 2, 2\}$.« -/
theorem nastevanje : ({1, 2, 3} : Set ℕ) = {3, 1, 2, 2} := by
  ext x; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto

/-- Razlaga 2: podmnožica.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#podmnozica
besedilo: »$$A \subseteq B \iff \forall x\,(x \in A \Rightarrow x \in B)$$« -/
theorem podmnozica : A ⊆ B ↔ ∀ x, (x ∈ A → x ∈ B) := Iff.rfl

example := (podmnozica ({1} : Set ℕ) {1, 2}).mp (by simp) 1 rfl

/-- Razlaga 2 (premisli): {1} ni element množice {1, 2} (tu množice z elementoma števili 1 in 2), je pa njena podmnožica.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#element-ali-podmnozica
besedilo: »Prvo ne velja, drugo velja. Elementa množice $\{1, 2\}$ sta števili $1$ in $2$; množica $\{1\}$ ni med njima. Je pa vsak element množice $\{1\}$ (torej število $1$) tudi v $\{1, 2\}$, zato je $\{1\}$ podmnožica.« -/
theorem element_ali_podmnozica : (Sum.inr {1} : ℕ ⊕ Set ℕ) ∉ ({.inl 1, .inl 2} : Set (ℕ ⊕ Set ℕ)) ∧
    ({1} : Set ℕ) ⊆ {1, 2} ∧ ({.inl 1} : Set (ℕ ⊕ Set ℕ)) ⊆ {.inl 1, .inl 2} := by
  simp

/-- Razlaga 2: {2, 6} ⊆ {1, 2, 3, 6}, A ⊆ A, ∅ ⊆ A.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#podmnozica-primeri
besedilo: »Primer: $\{2, 6\} \subseteq \{1, 2, 3, 6\}$. Vsaka množica je podmnožica same sebe, $A \subseteq A$. Prazna množica je podmnožica vsake množice« -/
theorem podmnozica_primeri : ({2, 6} : Finset ℕ) ⊆ {1, 2, 3, 6} ∧ A ⊆ A ∧ ∅ ⊆ A :=
  ⟨by decide, subset_rfl, Set.empty_subset A⟩

/-- Razlaga 2: enakost množic.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#enaki
besedilo: »Dve množici sta **enaki**, če imata iste elemente. To pomeni $A \subseteq B$ in $B \subseteq A$. Tako enakost množic tudi dokazujemo: v dveh smereh.« -/
theorem enaki : (A = B ↔ ∀ x, (x ∈ A ↔ x ∈ B)) ∧ (A = B ↔ A ⊆ B ∧ B ⊆ A) := ⟨Set.ext_iff, Set.Subset.antisymm_iff⟩

/-- Razlaga 3: disjunktni množici nimata skupnega elementa.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#disjunktni
besedilo: »Množicama z $A \cap B = \emptyset$ rečemo **disjunktni**.« -/
theorem disjunktni : (Disjoint A B ↔ A ∩ B = ∅) ∧ (A ∩ B = ∅ ↔ ¬ ∃ x, x ∈ A ∧ x ∈ B) := by
  refine ⟨Set.disjoint_iff_inter_eq_empty, ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]; simp

/-- Razlaga 3: De Morganova zakona in distributivnosti za množice.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#zakoni
besedilo: »De Morganova zakona se prevedeta v $(A \cup B)^c = A^c \cap B^c$ in $(A \cap B)^c = A^c \cup B^c$. Veljata tudi distributivnosti $A \cap (B \cup C) = (A \cap B) \cup (A \cap C)$ in $A \cup (B \cap C) = (A \cup B) \cap (A \cup C)$.« -/
theorem zakoni : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ ∧ (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ ∧ A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) ∧
    A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C) :=
  ⟨Set.compl_union A B, Set.compl_inter A B, Set.inter_union_distrib_left A B C, Set.union_inter_distrib_left A B C⟩

/-- Razlaga 4: potenčna množica množice {1, 2}.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#potencna-1-2
besedilo: »$$\mathcal{P}(A) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$$« -/
theorem potencna_1_2 : ({1, 2} : Finset ℕ).powerset = {∅, {1}, {2}, {1, 2}} := by decide

/-- Razlaga 4: |P(A)| = 2ⁿ; naborov n odločitev z dvema možnostma je 2ⁿ.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#moc-potencne
besedilo: »$n$ elementov pomeni $n$ neodvisnih odločitev z dvema možnostma, torej $|\mathcal{P}(A)| = 2^n$, če je $|A| = n$.« -/
theorem moc_potencne (A : Finset α) : A.powerset.card = 2 ^ A.card ∧ ∀ n, Fintype.card (Fin n → Bool) = 2 ^ n :=
  ⟨Finset.card_powerset A, fun n => by simp⟩

/-- Razlaga 4 (premisli): P(∅) = {∅} ima 1 = 2⁰ element; {∅} ni prazna.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#potencna-prazne
besedilo: »En element: $\mathcal{P}(\emptyset) = \{\emptyset\}$. Prazna množica ima natanko eno podmnožico, samo sebe. To se ujema s formulo $2^0 = 1$. Množica $\{\emptyset\}$ ni prazna, ker ima en element.« -/
theorem potencna_prazne : (∅ : Finset α).powerset = {∅} ∧ (∅ : Finset α).powerset.card = 1 ∧ 2 ^ 0 = 1 ∧
    ({∅} : Finset (Finset α)) ≠ ∅ ∧ ({∅} : Finset (Finset α)).card = 1 := by simp

/-- Razlaga 5: urejeni par in množica dveh elementov.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#urejeni-par
besedilo: »Pri njem je vrstni red pomemben: $(1, 2) \neq (2, 1)$, čeprav je $\{1, 2\} = \{2, 1\}$. **Kartezični produkt** množic $A$ in $B$ je množica vseh urejenih parov s prvo komponento iz $A$ in drugo iz $B$:« -/
theorem urejeni_par : ((1, 2) : ℕ × ℕ) ≠ (2, 1) ∧ ({1, 2} : Finset ℕ) = {2, 1} := by decide

/-- Razlaga 5: kartezični produkt.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#produkt
besedilo: »$$A \times B = \{(a, b) ;\ a \in A,\ b \in B\}$$« -/
theorem produkt (B : Set β) : A ×ˢ B = {p | ∃ a ∈ A, ∃ b ∈ B, p = (a, b)} := by
  ext ⟨x, y⟩; simp

/-- Razlaga 5: moč kartezičnega produkta.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#moc-produkta
besedilo: »Zato je $|A \times B| = |A| \cdot |B|$.« -/
theorem moc_produkta (A : Finset α) (B : Finset β) : (A ×ˢ B).card = A.card * B.card := Finset.card_product A B

/-! ## Primer 1 -/

/-- Delitelji števila 12. -/
abbrev A12 : Finset ℕ := Nat.divisors 12
/-- Delitelji števila 18. -/
abbrev B18 : Finset ℕ := Nat.divisors 18

/-- Primer 1: presek, unija, razlika.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-definicije
besedilo: »$x \in A \cap B \iff x \in A \wedge x \in B$, $\quad x \in A \cup B \iff x \in A \vee x \in B$, $\quad x \in A \setminus B \iff x \in A \wedge x \notin B$« -/
theorem primer1_definicije (x : α) :
    (x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ (x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B) ∧ (x ∈ A \ B ↔ x ∈ A ∧ x ∉ B) :=
  ⟨Iff.rfl, Iff.rfl, Iff.rfl⟩

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-presek
besedilo: »1. Presek: elementi, ki so na obeh seznamih: $A \cap B = \{1, 2, 3, 6\}$. To so skupni delitelji.« -/
theorem primer1_presek : A12 ∩ B18 = {1, 2, 3, 6} := by decide

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-razlika-ab
besedilo: »2. Razlika $A \setminus B$: iz $A$ odstranimo elemente preseka: $A \setminus B = \{4, 12\}$.« -/
theorem primer1_razlika_ab : A12 \ (A12 ∩ B18) = A12 \ B18 ∧ A12 \ B18 = {4, 12} := by decide

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-razlika-ba
besedilo: »3. Razlika $B \setminus A$: iz $B$ odstranimo elemente preseka: $B \setminus A = \{9, 18\}$.« -/
theorem primer1_razlika_ba : B18 \ (A12 ∩ B18) = B18 \ A12 ∧ B18 \ A12 = {9, 18} := by decide

/-- Primer 1, korak 4.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-unija
besedilo: »4. Unija: vse, kar je vsaj v eni množici, vsak element zapišemo enkrat: $A \cup B = \{1, 2, 3, 4, 6, 9, 12, 18\}$.« -/
theorem primer1_unija : A12 ∪ B18 = {1, 2, 3, 4, 6, 9, 12, 18} := by decide

/-- Primer 1, korak 5.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1-kontrola
besedilo: »zato $|A \cup B| = 6 + 6 - 4 = 8$. Ujema se.« -/
theorem primer1_kontrola : A12.card = 6 ∧ B18.card = 6 ∧ (A12 ∩ B18).card = 4 ∧
    (A12 ∪ B18).card = 6 + 6 - 4 ∧ (A12 ∪ B18).card = 8 := by decide

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-1
besedilo: »6. Odgovor: $A \cap B = \{1, 2, 3, 6\}$, $A \cup B = \{1, 2, 3, 4, 6, 9, 12, 18\}$, $A \setminus B = \{4, 12\}$, $B \setminus A = \{9, 18\}$.« -/
theorem primer1 : A12 = {1, 2, 3, 4, 6, 12} ∧ B18 = {1, 2, 3, 6, 9, 18} ∧ A12 ∩ B18 = {1, 2, 3, 6} ∧
    A12 ∪ B18 = {1, 2, 3, 4, 6, 9, 12, 18} ∧ A12 \ B18 = {4, 12} ∧ B18 \ A12 = {9, 18} := by decide

/-! ## Primer 2 -/

/-- Množica {a, b, c}. -/
abbrev Abc : Finset Crka := {.a, .b, .c}

/-- Primer 2, pravilo.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2-pravilo
besedilo: »$|\mathcal{P}(A)| = 2^{|A|}$« -/
theorem primer2_pravilo (A : Finset α) : A.powerset.card = 2 ^ A.card := Finset.card_powerset A

/-- Primer 2, korak 1.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2-korak-1
besedilo: »1. Pričakujemo $2^3 = 8$ podmnožic, ker se za vsakega od treh elementov odločimo, ali ga vzamemo.« -/
theorem primer2_korak1 : Abc.card = 3 ∧ Abc.powerset.card = 2 ^ 3 ∧ 2 ^ 3 = 8 := by decide

/-- Primer 2, korak 2: podmnožice po velikosti.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2-korak-2
besedilo: »Velikost $0$: $\emptyset$. Velikost $1$: $\{a\}, \{b\}, \{c\}$. Velikost $2$: $\{a, b\}, \{a, c\}, \{b, c\}$. Velikost $3$: $\{a, b, c\}$.« -/
theorem primer2_korak2 : Abc.powersetCard 0 = {∅} ∧ Abc.powersetCard 1 = {{.a}, {.b}, {.c}} ∧
    Abc.powersetCard 2 = {{.a, .b}, {.a, .c}, {.b, .c}} ∧ Abc.powersetCard 3 = {{.a, .b, .c}} := by decide

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2-korak-3
besedilo: »3. Skupaj $1 + 3 + 3 + 1 = 8$, kar se ujema s korakom 1.« -/
theorem primer2_korak3 : (Abc.powersetCard 0).card = 1 ∧ (Abc.powersetCard 1).card = 3 ∧ (Abc.powersetCard 2).card = 3 ∧
    (Abc.powersetCard 3).card = 1 ∧ 1 + 3 + 3 + 1 = 8 ∧ Abc.powerset.card = 8 := by decide

/-- Primer 2, korak 4.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2-korak-4
besedilo: »4. Podmnožice z $a$: odločitev za $a$ je že sprejeta, ostaneta dve prosti odločitvi (za $b$ in $c$), torej $2^2 = 4$. Res: $\{a\}, \{a, b\}, \{a, c\}, \{a, b, c\}$.« -/
theorem primer2_korak4 : Abc.powerset.filter (.a ∈ ·) = {{.a}, {.a, .b}, {.a, .c}, {.a, .b, .c}} ∧
    (Abc.powerset.filter (.a ∈ ·)).card = 2 ^ 2 ∧ 2 ^ 2 = 4 := by decide

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-2
besedilo: »5. Odgovor: $\mathcal{P}(A) = \{\emptyset, \{a\}, \{b\}, \{c\}, \{a, b\}, \{a, c\}, \{b, c\}, \{a, b, c\}\}$; element $a$ vsebujejo $4$ podmnožice, polovica vseh.« -/
theorem primer2 : Abc.powerset = {∅, {.a}, {.b}, {.c}, {.a, .b}, {.a, .c}, {.b, .c}, {.a, .b, .c}} ∧
    (Abc.powerset.filter (.a ∈ ·)).card = 4 ∧ 2 * (Abc.powerset.filter (.a ∈ ·)).card = Abc.powerset.card := by decide

/-! ## Primer 3 -/

/-- Primer 3, pravili.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3-pravilo
besedilo: »$X = Y \iff \forall x\,(x \in X \Leftrightarrow x \in Y)$; De Morgan: $\neg(p \vee q) \sim \neg p \wedge \neg q$« -/
theorem primer3_pravilo (p q : Prop) : (X = Y ↔ ∀ x, (x ∈ X ↔ x ∈ Y)) ∧ (¬ (p ∨ q) ↔ ¬ p ∧ ¬ q) :=
  ⟨Set.ext_iff, not_or⟩

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3-korak-2
besedilo: »2. Po definiciji razlike in unije: $x \in A \setminus (B \cup C) \iff x \in A \wedge \neg(x \in B \vee x \in C)$.« -/
theorem primer3_korak2 (x : α) : x ∈ A \ (B ∪ C) ↔ x ∈ A ∧ ¬ (x ∈ B ∨ x ∈ C) := Iff.rfl

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3-korak-3
besedilo: »3. De Morganov zakon za izjave da: $\iff x \in A \wedge x \notin B \wedge x \notin C$.« -/
theorem primer3_korak3 (x : α) : x ∈ A ∧ ¬ (x ∈ B ∨ x ∈ C) ↔ x ∈ A ∧ x ∉ B ∧ x ∉ C := by rw [not_or]

/-- Primer 3, korak 4.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3-korak-4
besedilo: »4. Ker je $p \sim p \wedge p$, lahko $x \in A$ zapišemo dvakrat in pregrupiramo: $\iff (x \in A \wedge x \notin B) \wedge (x \in A \wedge x \notin C)$.« -/
theorem primer3_korak4 (p : Prop) (x : α) : (p ↔ p ∧ p) ∧
    (x ∈ A ∧ x ∉ B ∧ x ∉ C ↔ (x ∈ A ∧ x ∉ B) ∧ (x ∈ A ∧ x ∉ C)) := by constructor <;> tauto

/-- Primer 3, korak 5.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3-korak-5
besedilo: »5. To je po definiciji razlike in preseka $x \in (A \setminus B) \cap (A \setminus C)$.« -/
theorem primer3_korak5 (x : α) : (x ∈ A ∧ x ∉ B) ∧ (x ∈ A ∧ x ∉ C) ↔ x ∈ (A \ B) ∩ (A \ C) := Iff.rfl

/-- Primer 3: A \ (B ∪ C) = (A \ B) ∩ (A \ C).
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-3
besedilo: »6. Odgovor: za vsak $x$ sta pripadnosti enakovredni, zato sta množici enaki. Zakon je De Morganov zakon, prenesen v množice.« -/
theorem primer3 : (∀ x, (x ∈ A \ (B ∪ C) ↔ x ∈ (A \ B) ∩ (A \ C))) ∧ A \ (B ∪ C) = (A \ B) ∩ (A \ C) := by
  have h : ∀ x, (x ∈ A \ (B ∪ C) ↔ x ∈ (A \ B) ∩ (A \ C)) := fun x => by
    rw [primer3_korak2, primer3_korak3, (primer3_korak4 A B C True x).2, primer3_korak5]
  exact ⟨h, Set.ext h⟩

/-! ## Primer 4 in pogoste napake -/

/-- Primer 4, pravili.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-4-pravilo
besedilo: »$|A \times B| = |A| \cdot |B|$, $\quad |\mathcal{P}(M)| = 2^{|M|}$« -/
theorem primer4_pravilo (A : Finset α) (B : Finset β) (M : Finset α) :
    (A ×ˢ B).card = A.card * B.card ∧ M.powerset.card = 2 ^ M.card := ⟨Finset.card_product A B, Finset.card_powerset M⟩

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-4-produkt
besedilo: »$A \times B = \{(0, x), (0, y), (0, z), (1, x), (1, y), (1, z)\}$.« -/
theorem primer4_produkt : ({0, 1} : Finset ℕ) ×ˢ ({.x, .y, .z} : Finset Xyz) =
    {(0, .x), (0, .y), (0, .z), (1, .x), (1, .y), (1, .z)} := by decide

/-- Primer 4, odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#primer-4
besedilo: »$|A \times B| = 2 \cdot 3 = 6$, zato je $|\mathcal{P}(A \times B)| = 2^6 = 64$.« -/
theorem primer4 : (({0, 1} : Finset ℕ) ×ˢ ({.x, .y, .z} : Finset Xyz)).card = 2 * 3 ∧ 2 * 3 = 6 ∧
    (({0, 1} : Finset ℕ) ×ˢ ({.x, .y, .z} : Finset Xyz)).powerset.card = 2 ^ 6 ∧ 2 ^ 6 = 64 := by
  rw [Finset.card_powerset]; decide

/-- Pogoste napake: 2ⁿ, ne 2n; pri n = 3 je 8, ne 6.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#napaka-potencna
besedilo: »Popravek: $|\mathcal{P}(A)| = 2^n$; pri $n = 3$ je to $8$, ne $6$.« -/
theorem napaka_potencna (A : Finset α) : A.powerset.card = 2 ^ A.card ∧ 2 ^ 3 = 8 ∧ 2 * 3 = 6 ∧ 8 ≠ 6 :=
  ⟨Finset.card_powerset A, by norm_num⟩

/-- Kdaj je A × B = B × A.
pomozno -/
theorem produkt_enak : A ×ˢ B = B ×ˢ A ↔ A = B ∨ A = ∅ ∨ B = ∅ := by
  constructor
  · intro h
    by_cases hA : A = ∅
    · exact Or.inr (Or.inl hA)
    by_cases hB : B = ∅
    · exact Or.inr (Or.inr hB)
    obtain ⟨a, ha⟩ := Set.nonempty_iff_ne_empty.mpr hA
    obtain ⟨b, hb⟩ := Set.nonempty_iff_ne_empty.mpr hB
    refine Or.inl (Set.Subset.antisymm (fun x hx => ?_) fun x hx => ?_)
    · have h1 : (x, b) ∈ A ×ˢ B := ⟨hx, hb⟩
      rw [h] at h1; exact h1.1
    · have h1 : (a, x) ∈ A ×ˢ B := ⟨ha, hx⟩
      rw [h] at h1; exact h1.2
  · rintro (rfl | rfl | rfl) <;> simp

/-- Pogoste napake: moči produktov sta enaki; produkta sta enaka natanko tedaj, ko je A = B ali je ena prazna.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#napaka-produkt
besedilo: »enako je le število elementov, $|A| \cdot |B|$; množici sta različni, razen če je $A = B$ ali je ena prazna.« -/
theorem napaka_produkt (S T : Finset α) : (S ×ˢ T).card = S.card * T.card ∧ (T ×ˢ S).card = S.card * T.card ∧
    (A ×ˢ B = B ×ˢ A ↔ A = B ∨ A = ∅ ∨ B = ∅) :=
  ⟨Finset.card_product S T, by rw [Finset.card_product, mul_comm], produkt_enak A B⟩

/-- Pogoste napake: moč unije; |A| + |B| je prav natanko pri disjunktnih množicah.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#napaka-unija
besedilo: »Popravek: $|A \cup B| = |A| + |B| - |A \cap B|$.« -/
theorem napaka_unija [DecidableEq α] (A B : Finset α) : (A ∪ B).card = A.card + B.card - (A ∩ B).card ∧
    ((A ∪ B).card = A.card + B.card ↔ Disjoint A B) := ⟨Finset.card_union A B, Finset.card_union_eq_card_add_card⟩

/-! ## Povzetek in Za izpit -/

/-- Povzetek: podmnožica in enakost.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#povzetek-enakost
besedilo: »$A \subseteq B$: vsak element $A$ je v $B$. $A = B \iff A \subseteq B \wedge B \subseteq A$.« -/
theorem povzetek_enakost : (A ⊆ B ↔ ¬ ∃ x ∈ A, x ∉ B) ∧ (A = B ↔ A ⊆ B ∧ B ⊆ A) :=
  ⟨by simp [Set.subset_def], Set.Subset.antisymm_iff⟩

/-- Povzetek: prazna množica.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#povzetek-prazna
besedilo: »$\emptyset \subseteq A$ za vsako $A$; $\emptyset \neq \{\emptyset\}$.« -/
theorem povzetek_prazna : ∅ ⊆ A ∧ (∅ : Set (Set α)) ≠ {∅} := ⟨Set.empty_subset A, (Set.singleton_ne_empty _).symm⟩

/-- Povzetek: potenčna množica.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#povzetek-potencna
besedilo: »Potenčna množica $\mathcal{P}(A)$ = množica vseh podmnožic; $|\mathcal{P}(A)| = 2^{|A|}$.« -/
theorem povzetek_potencna (A : Finset α) : (∀ X, (X ∈ A.powerset ↔ X ⊆ A)) ∧ A.powerset.card = 2 ^ A.card :=
  ⟨fun _ => Finset.mem_powerset, Finset.card_powerset A⟩

/-- Povzetek: urejeni par in kartezični produkt.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#povzetek-par
besedilo: »Urejeni par: $(a, b) \neq (b, a)$ za $a \neq b$. $A \times B = \{(a, b) ;\ a \in A,\ b \in B\}$, $|A \times B| = |A| \cdot |B|$.« -/
theorem povzetek_par (a b : α) (h : a ≠ b) (S : Finset α) (T : Finset β) : (a, b) ≠ (b, a) ∧
    (∀ p : α × β, (p ∈ S ×ˢ T ↔ p.1 ∈ S ∧ p.2 ∈ T)) ∧ (S ×ˢ T).card = S.card * T.card :=
  ⟨fun e => h (Prod.mk.inj e).1, fun _ => Finset.mem_product, Finset.card_product S T⟩

example := povzetek_par (1 : ℕ) 2 (by norm_num) ({1} : Finset ℕ) ({3} : Finset ℕ)

/-- Povzetek: dokaz enakosti.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#povzetek-dokaz
besedilo: »Enakost množic dokažemo za poljuben element: $x \in X \Leftrightarrow x \in Y$.« -/
theorem povzetek_dokaz : X = Y ↔ ∀ x, (x ∈ X ↔ x ∈ Y) := Set.ext_iff

/-- Za izpit: |P(A)| = 2ⁿ za |A| = n.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#izpit-potencna
besedilo: »dokaz, da je $|\mathcal{P}(A)| = 2^n$ za $|A| = n$ (z odločitvami ali z indukcijo);« -/
theorem izpit_potencna (n : ℕ) (A : Finset α) (h : A.card = n) : A.powerset.card = 2 ^ n := by
  rw [Finset.card_powerset, h]

example := izpit_potencna 2 ({1, 2} : Finset ℕ) (by decide)

/-- Za izpit: {1} × {2} ≠ {2} × {1}, moč je produkt moči.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#izpit-produkt
besedilo: »$|A \times B| = |A| \cdot |B|$ in zakaj v splošnem $A \times B \neq B \times A$;« -/
theorem izpit_produkt (A : Finset α) (B : Finset β) : (A ×ˢ B).card = A.card * B.card ∧
    ({1} : Finset ℕ) ×ˢ ({2} : Finset ℕ) ≠ ({2} : Finset ℕ) ×ˢ ({1} : Finset ℕ) := ⟨Finset.card_product A B, by decide⟩

/-- Za izpit: v |A| + |B| je presek štet dvakrat.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#izpit-unija
besedilo: »formulo $|A \cup B| = |A| + |B| - |A \cap B|$ in zakaj presek odštejemo.« -/
theorem izpit_unija [DecidableEq α] (A B : Finset α) : (A ∪ B).card = A.card + B.card - (A ∩ B).card ∧
    A.card + B.card = (A ∪ B).card + (A ∩ B).card :=
  ⟨Finset.card_union A B, (Finset.card_union_add_card_inter A B).symm⟩

/-! ## Naloga 1 -/

/-- U = {1, 2, …, 60}. -/
abbrev U : Finset ℕ := Finset.Icc 1 60
/-- Števila iz U, deljiva s 4. -/
abbrev A4 : Finset ℕ := U.filter (4 ∣ ·)
/-- Števila iz U, deljiva s 6. -/
abbrev B6 : Finset ℕ := U.filter (6 ∣ ·)
/-- Števila iz U, deljiva z 10. -/
abbrev C10 : Finset ℕ := U.filter (10 ∣ ·)

set_option maxRecDepth 8000

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-1
besedilo: »1. Moči: $|A| = \frac{60}{4} = 15$, $|B| = \frac{60}{6} = 10$, $|C| = \frac{60}{10} = 6$.« -/
theorem naloga1_korak1 : (A4.card = 60 / 4 ∧ 60 / 4 = 15) ∧ (B6.card = 60 / 6 ∧ 60 / 6 = 10) ∧
    (C10.card = 60 / 10 ∧ 60 / 10 = 6) := by decide

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-2
besedilo: »2. (a) Število je deljivo s $4$ in s $6$ natanko tedaj, ko je deljivo z njunim najmanjšim skupnim večkratnikom $12$: $A \cap B = \{12, 24, 36, 48, 60\}$, $|A \cap B| = 5$.« -/
theorem naloga1_korak2 : (∀ n : ℕ, (4 ∣ n ∧ 6 ∣ n ↔ 12 ∣ n)) ∧ Nat.lcm 4 6 = 12 ∧ A4 ∩ B6 = {12, 24, 36, 48, 60} ∧
    (A4 ∩ B6).card = 5 := ⟨fun n => by omega, by decide, by decide, by decide⟩

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-3
besedilo: »3. $|A \cup B| = |A| + |B| - |A \cap B| = 15 + 10 - 5 = 20$.« -/
theorem naloga1_korak3 : (A4 ∪ B6).card = A4.card + B6.card - (A4 ∩ B6).card ∧
    A4.card + B6.card - (A4 ∩ B6).card = 15 + 10 - 5 ∧ 15 + 10 - 5 = 20 := by decide

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-4
besedilo: »4. (b) Elementi $C$ so $10, 20, 30, 40, 50, 60$. V $A \cup B$ so tisti, ki so deljivi s $4$ ali s $6$: $(A \cup B) \cap C = \{20, 30, 40, 60\}$.« -/
theorem naloga1_korak4 : C10 = {10, 20, 30, 40, 50, 60} ∧ (A4 ∪ B6) ∩ C10 = {20, 30, 40, 60} := by decide

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-5
besedilo: »5. Iz $A \cup B$ odstranimo te štiri elemente: $|(A \cup B) \setminus C| = 20 - 4 = 16$.« -/
theorem naloga1_korak5 : ((A4 ∪ B6) \ C10).card = 20 - 4 ∧ 20 - 4 = 16 := by decide

/-- Naloga 1, korak 6.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-6
besedilo: »6. (c) Formulo za unijo uporabimo za množici $A \cup B$ in $C$: $|A \cup B \cup C| = |A \cup B| + |C| - |(A \cup B) \cap C| = 20 + 6 - 4 = 22$.« -/
theorem naloga1_korak6 : (A4 ∪ B6 ∪ C10).card = (A4 ∪ B6).card + C10.card - ((A4 ∪ B6) ∩ C10).card ∧
    (A4 ∪ B6).card + C10.card - ((A4 ∪ B6) ∩ C10).card = 20 + 6 - 4 ∧ 20 + 6 - 4 = 22 := by decide

/-- Naloga 1, korak 7 (komplement glede na U).
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-7
besedilo: »7. Po De Morganu je $A^c \cap B^c \cap C^c = (A \cup B \cup C)^c$, zato je iskanih števil $60 - 22 = 38$.« -/
theorem naloga1_korak7 : (U \ A4) ∩ (U \ B6) ∩ (U \ C10) = U \ (A4 ∪ B6 ∪ C10) ∧
    (U \ (A4 ∪ B6 ∪ C10)).card = 60 - 22 ∧ 60 - 22 = 38 := by decide

/-- Naloga 1, korak 8.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-8
besedilo: »8. (d) $|\mathcal{P}(A \cap B)| = 2^5 = 32$. Pri podmnožicah s številom $60$ je ena odločitev že sprejeta, ostanejo štiri: $2^4 = 16$.« -/
theorem naloga1_korak8 : (A4 ∩ B6).powerset.card = 2 ^ 5 ∧ 2 ^ 5 = 32 ∧
    ((A4 ∩ B6).powerset.filter (60 ∈ ·)).card = 2 ^ 4 ∧ 2 ^ 4 = 16 := by
  rw [naloga1_korak2.2.2.1]; decide

/-- Naloga 1, korak 9.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1-korak-9
besedilo: »9. $|A \setminus B| = 15 - 5 = 10$ in $|B \setminus A| = 10 - 5 = 5$, zato je $|(A \setminus B) \times (B \setminus A)| = 10 \cdot 5 = 50$.« -/
theorem naloga1_korak9 : (A4 \ B6).card = 15 - 5 ∧ 15 - 5 = 10 ∧ (B6 \ A4).card = 10 - 5 ∧ 10 - 5 = 5 ∧
    ((A4 \ B6) ×ˢ (B6 \ A4)).card = 10 * 5 ∧ 10 * 5 = 50 := by
  rw [Finset.card_product]; decide

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-1
besedilo: »10. Odgovor: $A \cap B = \{12, 24, 36, 48, 60\}$, $|A \cup B| = 20$; $|(A \cup B) \setminus C| = 16$; v nobeni množici ni $38$ števil; $|\mathcal{P}(A \cap B)| = 32$, število $60$ vsebuje $16$ podmnožic, kartezični produkt ima $50$ parov.« -/
theorem naloga1 : A4 ∩ B6 = {12, 24, 36, 48, 60} ∧ (A4 ∪ B6).card = 20 ∧ ((A4 ∪ B6) \ C10).card = 16 ∧
    (U \ (A4 ∪ B6 ∪ C10)).card = 38 ∧ (A4 ∩ B6).powerset.card = 32 ∧
    ((A4 ∩ B6).powerset.filter (60 ∈ ·)).card = 16 ∧ ((A4 \ B6) ×ˢ (B6 \ A4)).card = 50 :=
  ⟨naloga1_korak2.2.2.1, by decide, by decide, by decide, naloga1_korak8.1, naloga1_korak8.2.2.1, naloga1_korak9.2.2.2.2.1⟩

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1: enakovrednost pripadnosti za poljubno množico X.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2-korak-1
besedilo: »pokažemo $X \in \mathcal{P}(A \cap B) \iff X \in \mathcal{P}(A) \cap \mathcal{P}(B)$.« -/
theorem naloga2_korak1 : X ∈ 𝒫 (A ∩ B) ↔ X ∈ 𝒫 A ∩ 𝒫 B := Set.subset_inter_iff

/-- Naloga 2, korak 2.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2-korak-2
besedilo: »2. Po definiciji potenčne množice in podmnožice: $X \in \mathcal{P}(A \cap B) \iff X \subseteq A \cap B \iff \forall x\,(x \in X \Rightarrow (x \in A \wedge x \in B))$.« -/
theorem naloga2_korak2 : (X ∈ 𝒫 (A ∩ B) ↔ X ⊆ A ∩ B) ∧ (X ⊆ A ∩ B ↔ ∀ x, (x ∈ X → (x ∈ A ∧ x ∈ B))) :=
  ⟨Iff.rfl, by rw [Set.subset_def]; rfl⟩

example := (naloga2_korak2 ({1} : Set ℕ) {1} {1}).2.mp (by simp) 1 rfl

/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2-korak-3
besedilo: »3. Ker je $p \Rightarrow (q \wedge r) \sim (p \Rightarrow q) \wedge (p \Rightarrow r)$, je to enakovredno $\forall x\,(x \in X \Rightarrow x \in A) \wedge \forall x\,(x \in X \Rightarrow x \in B)$.« -/
theorem naloga2_korak3 (p q r : Prop) : ((p → (q ∧ r)) ↔ (p → q) ∧ (p → r)) ∧
    ((∀ x, (x ∈ X → (x ∈ A ∧ x ∈ B))) ↔ (∀ x, (x ∈ X → x ∈ A)) ∧ ∀ x, (x ∈ X → x ∈ B)) :=
  ⟨imp_and, by simp only [imp_and, forall_and]⟩

example := (naloga2_korak3 ({1} : Set ℕ) {1, 2} {1} True True True).2.mpr ⟨by simp, by simp⟩

/-- Naloga 2 (a): P(A ∩ B) = P(A) ∩ P(B).
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2-a
besedilo: »4. To pomeni $X \subseteq A \wedge X \subseteq B$, torej $X \in \mathcal{P}(A) \wedge X \in \mathcal{P}(B)$, kar je $X \in \mathcal{P}(A) \cap \mathcal{P}(B)$. Enakost je dokazana.« -/
theorem naloga2_a : (X ⊆ A ∩ B ↔ X ⊆ A ∧ X ⊆ B) ∧ (X ⊆ A ∧ X ⊆ B ↔ X ∈ 𝒫 A ∩ 𝒫 B) ∧ 𝒫 (A ∩ B) = 𝒫 A ∩ 𝒫 B :=
  ⟨Set.subset_inter_iff, Iff.rfl, Set.powerset_inter A B⟩

/-- Naloga 2 (b): protiprimer A = {1}, B = {2}.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2-b
besedilo: »5. (b) Enakost v splošnem ne velja. Protiprimer: $A = \{1\}$, $B = \{2\}$. Tedaj je $\mathcal{P}(A) \cup \mathcal{P}(B) = \{\emptyset, \{1\}, \{2\}\}$, $\mathcal{P}(A \cup B) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$. Množica $\{1, 2\}$ je podmnožica unije, ni pa podmnožica ne $A$ ne $B$.« -/
theorem naloga2_b : ({1} : Finset ℕ).powerset ∪ ({2} : Finset ℕ).powerset = {∅, {1}, {2}} ∧
    (({1} ∪ {2} : Finset ℕ)).powerset = {∅, {1}, {2}, {1, 2}} ∧
    ({1, 2} : Finset ℕ) ⊆ {1} ∪ {2} ∧ ¬ ({1, 2} : Finset ℕ) ⊆ {1} ∧ ¬ ({1, 2} : Finset ℕ) ⊆ {2} ∧
    ({1} : Finset ℕ).powerset ∪ ({2} : Finset ℕ).powerset ≠ (({1} ∪ {2} : Finset ℕ)).powerset := by decide

/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-2
besedilo: »7. Odgovor: $\mathcal{P}(A \cap B) = \mathcal{P}(A) \cap \mathcal{P}(B)$ velja vedno; za unijo velja le $\mathcal{P}(A) \cup \mathcal{P}(B) \subseteq \mathcal{P}(A \cup B)$, enakost pa ne, na primer pri $A = \{1\}$, $B = \{2\}$ ($3$ elementi proti $4$).« -/
theorem naloga2 : 𝒫 (A ∩ B) = 𝒫 A ∩ 𝒫 B ∧ 𝒫 A ∪ 𝒫 B ⊆ 𝒫 (A ∪ B) ∧
    (({1} : Finset ℕ).powerset ∪ ({2} : Finset ℕ).powerset).card = 3 ∧ (({1} ∪ {2} : Finset ℕ)).powerset.card = 4 := by
  refine ⟨Set.powerset_inter A B, ?_, by decide, by decide⟩
  rintro X (h | h)
  · exact h.trans Set.subset_union_left
  · exact h.trans Set.subset_union_right

/-! ## Naloga 3 -/

/-- Naloga 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-1
besedilo: »1. Definicija: $A \times B = \{(a, b) ;\ a \in A,\ b \in B\}$, torej $(a, b) \in A \times B \iff a \in A \wedge b \in B$. Za urejena para velja $(a, b) = (c, d) \iff a = c \wedge b = d$.« -/
theorem naloga3_korak1 (B : Set β) (a c : α) (b d : β) : ((a, b) ∈ A ×ˢ B ↔ a ∈ A ∧ b ∈ B) ∧
    ((a, b) = (c, d) ↔ a = c ∧ b = d) := ⟨Iff.rfl, Prod.mk_inj⟩

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-2
besedilo: »2. (a) Vzamemo poljuben par $(x, y)$. Po definiciji: $(x, y) \in A \times (B \cup C) \iff x \in A \wedge (y \in B \vee y \in C)$.« -/
theorem naloga3_korak2 (B C : Set β) (x : α) (y : β) : (x, y) ∈ A ×ˢ (B ∪ C) ↔ x ∈ A ∧ (y ∈ B ∨ y ∈ C) := Iff.rfl

/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-3
besedilo: »3. Distributivnost $p \wedge (q \vee r) \sim (p \wedge q) \vee (p \wedge r)$ da: $\iff (x \in A \wedge y \in B) \vee (x \in A \wedge y \in C)$.« -/
theorem naloga3_korak3 (B C : Set β) (x : α) (y : β) (p q r : Prop) : (p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r)) ∧
    (x ∈ A ∧ (y ∈ B ∨ y ∈ C) ↔ (x ∈ A ∧ y ∈ B) ∨ (x ∈ A ∧ y ∈ C)) := ⟨and_or_left, and_or_left⟩

/-- Naloga 3 (a): A × (B ∪ C) = (A × B) ∪ (A × C).
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-a
besedilo: »4. To je $(x, y) \in A \times B \vee (x, y) \in A \times C$, torej $(x, y) \in (A \times B) \cup (A \times C)$. Enakost je dokazana.« -/
theorem naloga3_a (B C : Set β) : A ×ˢ (B ∪ C) = (A ×ˢ B) ∪ (A ×ˢ C) := Set.prod_union

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-5
besedilo: »5. (b) Če je $A = B$, sta produkta očitno enaka. Če je $A = \emptyset$ ali $B = \emptyset$, ni nobenega para in sta oba produkta prazna, torej enaka.« -/
theorem naloga3_korak5 (h : A = B ∨ A = ∅ ∨ B = ∅) : A ×ˢ B = B ×ˢ A := (produkt_enak A B).mpr h

example := naloga3_korak5 (∅ : Set ℕ) {1} (Or.inr (Or.inl rfl))

/-- Naloga 3, korak 6.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-6
besedilo: »6. Naj bosta $A$ in $B$ neprazni in $A \times B = B \times A$. Izberemo neki $b \in B$. Za poljuben $a \in A$ je $(a, b) \in A \times B = B \times A$, zato je $a \in B$. Torej $A \subseteq B$.« -/
theorem naloga3_korak6 (b : α) (hb : b ∈ B) (h : A ×ˢ B = B ×ˢ A) : A ⊆ B := fun a ha => by
  have h1 : (a, b) ∈ A ×ˢ B := ⟨ha, hb⟩
  rw [h] at h1; exact h1.1

example := naloga3_korak6 ({1} : Set ℕ) {1} 1 rfl rfl

/-- Naloga 3, korak 7.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3-korak-7
besedilo: »7. Enako z izbranim $a \in A$ za poljuben $b \in B$ dobimo $b \in A$, torej $B \subseteq A$. Sledi $A = B$.« -/
theorem naloga3_korak7 (a b : α) (ha : a ∈ A) (hb : b ∈ B) (h : A ×ˢ B = B ×ˢ A) : B ⊆ A ∧ A = B :=
  ⟨naloga3_korak6 B A a ha h.symm, Set.Subset.antisymm (naloga3_korak6 A B b hb h) (naloga3_korak6 B A a ha h.symm)⟩

example := naloga3_korak7 ({1} : Set ℕ) {1} 1 1 rfl rfl rfl

/-- Naloga 3 (b), odgovor.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#naloga-3
besedilo: »8. Odgovor: $A \times B = B \times A$ velja natanko tedaj, ko je $A = B$ ali je vsaj ena od množic prazna.« -/
theorem naloga3 : A ×ˢ B = B ×ˢ A ↔ A = B ∨ (A = ∅ ∨ B = ∅) := produkt_enak A B

/-! ## Drugače -/

/-- Mreža: 2 · 3 = 6 točk, v vsakem stolpcu 3.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#mreza
besedilo: »Pri $|A| = 2$ in $|B| = 3$ dobiš $2$ stolpca po $3$ točke, torej $6$ točk.« -/
theorem mreza (A : Finset α) (B : Finset β) (hA : A.card = 2) (hB : B.card = 3) :
    (A ×ˢ B).card = 6 ∧ ∀ a : α, (({a} : Finset α) ×ˢ B).card = 3 := by simp [hA, hB]

example := mreza ({1, 2} : Finset ℕ) ({1, 2, 3} : Finset ℕ) (by decide) (by decide)

/-- Uporaba: 12 000 strank, 7400 avtomobilskih, 5100 stanovanjskih, 2300 obeh: vsaj eno 10 200, nobenega 1800.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#zavarovalnica
besedilo: »Vsaj eno zavarovanje ima $7400 + 5100 - 2300 = 10\,200$ strank, nobenega pa $12\,000 - 10\,200 = 1800$.« -/
theorem zavarovalnica [DecidableEq α] (U A B : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hU : U.card = 12000)
    (ha : A.card = 7400) (hb : B.card = 5100) (hab : (A ∩ B).card = 2300) :
    (A ∪ B).card = 7400 + 5100 - 2300 ∧ 7400 + 5100 - 2300 = 10200 ∧ (U \ (A ∪ B)).card = 12000 - 10200 ∧
      12000 - 10200 = 1800 := by
  have h1 : (A ∪ B).card = 10200 := by rw [Finset.card_union, ha, hb, hab]
  have h2 := Finset.card_sdiff_of_subset (Finset.union_subset hA hB)
  rw [h1, hU] at h2
  exact ⟨h1, by norm_num, h2, by norm_num⟩

example := zavarovalnica (Finset.range 12000) (Finset.Ico 0 7400) (Finset.Ico 5100 10200)
  (fun x hx => by simp only [Finset.mem_Ico, Finset.mem_range] at *; omega)
  (fun x hx => by simp only [Finset.mem_Ico, Finset.mem_range] at *; omega)
  (by simp) (by simp) (by simp) (by rw [Finset.Ico_inter_Ico]; simp)

/-- Uporaba: podmnožic množice 6 izidov je 64, podmnožic 10 spremenljivk 1024, tudi prazna in cela.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#dogodki
besedilo: »zato ima met kocke $2^6 = 64$ dogodkov. Statistik, ki izbira med $10$ napovednimi spremenljivkami, ima $2^{10} = 1024$ možnih modelov, tudi model brez spremenljivk ($\emptyset$) in model z vsemi.« -/
theorem dogodki : (Finset.univ : Finset (Fin 6)).powerset.card = 2 ^ 6 ∧ 2 ^ 6 = 64 ∧
    (Finset.univ : Finset (Fin 10)).powerset.card = 2 ^ 10 ∧ 2 ^ 10 = 1024 ∧
    ∅ ∈ (Finset.univ : Finset (Fin 10)).powerset ∧ Finset.univ ∈ (Finset.univ : Finset (Fin 10)).powerset := by
  simp

/-- Uporaba: 36 izidov, (2, 5) ≠ (5, 2); 2000 · 500 = 1 000 000 parov vrstic.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kocki
besedilo: »met dveh kock ima $6 \cdot 6 = 36$ izidov in izid $(2, 5)$ ni isti kot $(5, 2)$. V zbirki je to `CROSS JOIN`: tabeli z $2000$ in $500$ vrsticami dasta $2000 \cdot 500 = 1\,000\,000$ vrstic.« -/
theorem kocki : (Finset.Icc 1 6 ×ˢ Finset.Icc 1 6).card = 6 * 6 ∧ 6 * 6 = 36 ∧ ((2, 5) : ℕ × ℕ) ≠ (5, 2) ∧
    (Finset.range 2000 ×ˢ Finset.range 500).card = 2000 * 500 ∧ 2000 * 500 = 1000000 := by
  simp [Finset.card_product]

/-- Dokaz z indukcijo: osnova; podmnožice A ∪ {a} so podmnožice A in te z dodanim a, obeh vrst je 2ⁿ, disjunktni sta, skupaj 2ⁿ⁺¹.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#indukcija
besedilo: »Za $n = 0$ je $\mathcal{P}(\emptyset) = \{\emptyset\}$, torej $1 = 2^0$ element. Naj trditev velja za množice z $n$ elementi in naj bo $A' = A \cup \{a\}$, $a \notin A$. Vsaka podmnožica $A'$ je bodisi podmnožica $A$ bodisi podmnožica $A$ z dodanim $a$. Obeh vrst je $2^n$ in se ne prekrivata, zato je podmnožic $A'$ skupaj $2 \cdot 2^n = 2^{n+1}$.« -/
theorem indukcija [DecidableEq α] (A : Finset α) (a : α) (ha : a ∉ A) (n : ℕ) (hn : A.powerset.card = 2 ^ n) :
    (∅ : Finset α).powerset = {∅} ∧ 1 = 2 ^ 0 ∧
    (insert a A).powerset = A.powerset ∪ A.powerset.image (insert a) ∧
    Disjoint A.powerset (A.powerset.image (insert a)) ∧ (A.powerset.image (insert a)).card = 2 ^ n ∧
    (insert a A).powerset.card = 2 * 2 ^ n ∧ 2 * 2 ^ n = 2 ^ (n + 1) := by
  have hd : Disjoint A.powerset (A.powerset.image (insert a)) := by
    rw [Finset.disjoint_left]
    intro X hX hX'
    obtain ⟨Y, -, rfl⟩ := Finset.mem_image.mp hX'
    exact ha (Finset.mem_powerset.mp hX (Finset.mem_insert_self a Y))
  have hc : (A.powerset.image (insert a)).card = 2 ^ n := by
    rw [Finset.card_image_of_injOn, hn]
    intro X hX Y hY h
    have h1 : a ∉ X := fun h => ha (Finset.mem_powerset.mp hX h)
    have h2 : a ∉ Y := fun h => ha (Finset.mem_powerset.mp hY h)
    have h3 := congrArg (·.erase a) h
    simpa [Finset.erase_insert h1, Finset.erase_insert h2] using h3
  refine ⟨Finset.powerset_empty, by norm_num, Finset.powerset_insert A a, hd, hc, ?_, by ring⟩
  rw [Finset.powerset_insert, Finset.card_union_of_disjoint hd, hc, hn]; ring

example := indukcija ({1} : Finset ℕ) 2 (by decide) 1 (by decide)

/-- Kuratowskijeva definicija para in bistvena lastnost (v teoriji množic `ZFSet`).
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kuratowski
besedilo: »$(a, b) = \{\{a\}, \{a, b\}\}$ (Kuratowski). Iz te definicije sledi bistvena lastnost: $(a, b) = (c, d) \iff a = c \wedge b = d$.« -/
theorem kuratowski (a b c d : ZFSet) :
    (({{a}, {a, b}} : ZFSet) = {{c}, {c, d}}) ↔ a = c ∧ b = d := ZFSet.pair_inj

/-- Russellov paradoks: množice {x; x ∉ x} ni; izbor {x ∈ A; φ(x)} pa vedno obstaja.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#russell
besedilo: »Če bi obstajala $R = \{x ;\ x \notin x\}$, bi veljalo $R \in R \iff R \notin R$, kar je protislovje. Zato aksiomi teorije množic dovolijo le $\{x \in A ;\ \varphi(x)\}$: izbor elementov iz že znane množice $A$.« -/
theorem russell : (∀ R : ZFSet.{0}, ¬ (R ∈ R ↔ R ∉ R)) ∧ (¬ ∃ R : ZFSet.{0}, ∀ x, (x ∈ R ↔ x ∉ x)) ∧
    ∀ (A : ZFSet.{0}) (φ : ZFSet.{0} → Prop), ∃ S : ZFSet.{0}, ∀ x, (x ∈ S ↔ x ∈ A ∧ φ x) := by
  refine ⟨fun R => by tauto, fun ⟨R, h⟩ => ?_, fun A φ => ⟨ZFSet.sep φ A, fun x => ZFSet.mem_sep⟩⟩
  have h1 := h R
  tauto


/-! ## Preveri se -/

/-- Kviz: ∅ ⊆ A.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-prazna
besedilo: »Implikacija $x \in \emptyset \Rightarrow x \in A$ ima vedno neresnično predpostavko, zato je resnična za vsak $x$; torej $\emptyset \subseteq A$.« -/
theorem kviz_prazna : (∀ x, (x ∈ (∅ : Set α) → x ∈ A)) ∧ ∅ ⊆ A := ⟨fun _ h => absurd h (Set.notMem_empty _), Set.empty_subset A⟩

example := (kviz_prazna ({1, 2, 3} : Set ℕ)).2

/-- Kviz: množica s 4 elementi ima 16 podmnožic.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-stiri
besedilo: »$|\mathcal{P}(A)| = 2^4 = 16$: za vsakega od štirih elementov se neodvisno odločiš, ali je v podmnožici.« -/
theorem kviz_stiri (A : Finset α) (h : A.card = 4) : A.powerset.card = 2 ^ 4 ∧ 2 ^ 4 = 16 := by
  rw [Finset.card_powerset, h]; simp

example := kviz_stiri ({1, 2, 3, 4} : Finset ℕ) (by decide)

/-- Kviz: področje zunaj obeh krogov.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-zunaj
besedilo: »po De Morganu je $A^c \cap B^c = (A \cup B)^c$.« -/
theorem kviz_zunaj : Aᶜ ∩ Bᶜ = (A ∪ B)ᶜ := (Set.compl_union A B).symm

/-- Kviz: v A ali v B, ne pa v obeh.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-simetricna-razlika
besedilo: »Iz unije odstranimo lečo, kjer je $x$ v obeh. Ostaneta $A \setminus B$ in $B \setminus A$.« -/
theorem kviz_simetricna_razlika : (A ∪ B) \ (A ∩ B) = A \ B ∪ B \ A ∧
    ∀ x, (x ∈ (A ∪ B) \ (A ∩ B) ↔ (x ∈ A ∨ x ∈ B) ∧ ¬ (x ∈ A ∧ x ∈ B)) :=
  ⟨by ext x; simp only [Set.mem_sdiff, Set.mem_union, Set.mem_inter_iff]; tauto, fun _ => Iff.rfl⟩

/-- Kviz: 12 parov.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-dvanajst
besedilo: »Vsakega od $3$ elementov $A$ združimo z vsakim od $4$ elementov $B$: $3 \cdot 4 = 12$ parov.« -/
theorem kviz_dvanajst (A : Finset α) (B : Finset β) (hA : A.card = 3) (hB : B.card = 4) :
    (A ×ˢ B).card = 3 * 4 ∧ 3 * 4 = 12 := by rw [Finset.card_product, hA, hB]; simp

example := kviz_dvanajst ({1, 2, 3} : Finset ℕ) ({1, 2, 3, 4} : Finset ℕ) (by decide) (by decide)

/-- Kviz: 18 + 12 = 30 = |A ∪ B| + 5.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-vsota
besedilo: »Vsota $18 + 12 = 30$ šteje $5$ študentov, ki obiskujejo oba predmeta, dvakrat.« -/
theorem kviz_vsota [DecidableEq α] (A B : Finset α) (ha : A.card = 18) (hb : B.card = 12) (hab : (A ∩ B).card = 5) :
    18 + 12 = 30 ∧ A.card + B.card = (A ∪ B).card + 5 := by
  have h := Finset.card_union_add_card_inter A B
  omega

example := kviz_vsota (Finset.Ico 0 18) (Finset.Ico 13 25) (by simp) (by simp) (by rw [Finset.Ico_inter_Ico]; simp)

/-- Kviz: 25 vsaj en predmet, 30 − 25 = 5 nobenega.
trditev: UNI-ULFMF-LOGIKA/mnozice-in-operacije#kviz-studenti
besedilo: »$|A \cup B| = 18 + 12 - 5 = 25$, zato nobenega predmeta ne obiskuje $30 - 25 = 5$ študentov.« -/
theorem kviz_studenti [DecidableEq α] (U A B : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hU : U.card = 30)
    (ha : A.card = 18) (hb : B.card = 12) (hab : (A ∩ B).card = 5) :
    (A ∪ B).card = 18 + 12 - 5 ∧ 18 + 12 - 5 = 25 ∧ (U \ (A ∪ B)).card = 30 - 25 ∧ 30 - 25 = 5 := by
  have h1 : (A ∪ B).card = 25 := by rw [Finset.card_union, ha, hb, hab]
  have h2 := Finset.card_sdiff_of_subset (Finset.union_subset hA hB)
  rw [h1, hU] at h2
  exact ⟨h1, by norm_num, h2, by norm_num⟩

example := kviz_studenti (Finset.range 30) (Finset.Ico 0 18) (Finset.Ico 13 25)
  (fun x hx => by simp only [Finset.mem_Ico, Finset.mem_range] at *; omega)
  (fun x hx => by simp only [Finset.mem_Ico, Finset.mem_range] at *; omega)
  (by simp) (by simp) (by simp) (by rw [Finset.Ico_inter_Ico]; simp)

end Evklid.Lekcije.UNI_ULFMF_LOGIKA.MnoziceInOperacije
