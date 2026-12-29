/-
vir: content/lessons/MAT-SS-1/mnozice.md
sha256: 0948cc23d9f8f6db3aa701c886165d11162d6f66b3b2f33c10ed2d1ea977da33
Ni v Leanu: opredelitev množice kot »skupka natančno določenih objektov« in opombe o zapisu (⊂ v učbenikih, Aᶜ, Ā,
A′; dogovor o zapisu); primerjava množic z logiko »veznik da izjavo, operacija množico« (opis); Vennov diagram,
risba štirih območij, risba za Nalogo 2 b) in »pri treh krogih nastane osem območij« (risbe; dokazano je, da
štiri območja razdelijo 𝒰: `stiri_obmocja`, in elementi vseh območij Naloge 2 b)); simulacija (dokazano je štetje
10 + 6 − 3 = 13 za 𝒰 = {1, …, 20}); spletni filtri in galerija (vsakdanji zgledi; dokazano je, da presek ni večji od
nobene od množic); zapisa {2} ∈ A in 2 ⊆ A iz Pogostih napak (v Leanu se zaradi tipov sploh ne dasta zapisati);
anketa Primera 3 kot statistični podatek (dokazano je, da iz danih moči za vsake tri končne množice sledi 36 in
20, in da take množice obstajajo); zapis {1, 2, 3, 4, 5} kot zgled naštevanja (vrstica zase; enakost z zapisom z
lastnostjo je dokazana); točkovanje.
Model: naravna števila so v lekciji od 1 naprej, v Leanu ℕ vsebuje 0, zato je pogoj x ≥ 1 zapisan posebej.
Podatki besedilnih nalog so predikati nad poljubnimi končnimi množicami (`Anketa`, `Razred28`, `Razred30`, `Galerija`).
Splošna pravila s komplementom so dokazana v `Set α`, kjer je 𝒰 ves tip α (Aᶜ = 𝒰 ∖ A); konkretni zgledi so
končne množice (`Finset ℕ`) s komplementom 𝒰 ∖ A. Moč |A| je `Finset.card`; odštevanje v ℕ je pri formulah moči
varno, ker je |A ∩ B| ≤ |A| + |B|.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.Mnozice

/-! ## Razlaga 1–3: množica, moč, podmnožica -/

/-- Zakaj se tega učimo: Ana ima 4 aplikacije, Bojan 3; vsota 4 + 3 = 7 šteje vreme in igro dvakrat, različnih je
7 − 2 = 5.
trditev: MAT-SS-1/mnozice#uvod-pet
besedilo: »Ne $4 + 3 = 7$, ampak $5$, saj vreme in igro prešteješ le enkrat.« -/
theorem uvod_pet :
    let Ana : Finset String := {"glasba", "vreme", "zemljevid", "igra"}
    let Bojan : Finset String := {"vreme", "igra", "slovar"}
    Ana.card + Bojan.card = 4 + 3 ∧ 4 + 3 = 7 ∧ (Ana ∪ Bojan).card = 5 ∧ (Ana ∪ Bojan).card ≠ 7 ∧
      Ana ∩ Bojan = {"vreme", "igra"} ∧ (Ana ∪ Bojan).card = 7 - (Ana ∩ Bojan).card := by decide

/-- Razlaga 1: vrstni red in ponavljanje elementov ne štejeta: {1, 2, 3} = {3, 2, 1} = {1, 1, 2, 3}.
trditev: MAT-SS-1/mnozice#vrstni-red
besedilo: »Vrstni red in ponavljanje elementov ne štejeta: $\{1, 2, 3\} = \{3, 2, 1\} = \{1, 1, 2, 3\}$.« -/
theorem vrstni_red : ({1, 2, 3} : Finset ℕ) = {3, 2, 1} ∧ ({3, 2, 1} : Finset ℕ) = {1, 1, 2, 3} := by decide

/-- Razlaga 1: zapis z naštevanjem in z lastnostjo opisujeta isto množico:
{x | x je naravno število in x < 6} = {1, 2, 3, 4, 5}.
trditev: MAT-SS-1/mnozice#zapis-z-lastnostjo
besedilo: »Oba zapisa opisujeta isto množico.« -/
theorem zapis_z_lastnostjo : {x : ℕ | 1 ≤ x ∧ x < 6} = ({1, 2, 3, 4, 5} : Set ℕ) := by
  ext x; simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]; omega

/-- Razlaga 1: lastnost »naravno število (od 1 naprej), manjše od 6« določa natanko elemente 1, 2, 3, 4, 5.
trditev: MAT-SS-1/mnozice#lastnost-clani
besedilo: »z lastnostjo: $A = \{x \mid x \text{ je naravno število in } x < 6\}$« -/
theorem lastnost_clani (x : ℕ) :
    (x ∈ {x : ℕ | 1 ≤ x ∧ x < 6} ↔ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5) ∧
    {x : ℕ | 1 ≤ x ∧ x < 6}.ncard = 5 := by
  refine ⟨by simp only [Set.mem_ofPred_eq]; omega, ?_⟩
  rw [zapis_z_lastnostjo, show ({1, 2, 3, 4, 5} : Set ℕ) = (({1, 2, 3, 4, 5} : Finset ℕ) : Set ℕ) by simp,
    Set.ncard_coe_finset]; rfl

/-- Razlaga 2: |{a, b, c}| = 3 (za različne a, b, c) in |∅| = 0.
trditev: MAT-SS-1/mnozice#moc
besedilo: »$|\{a, b, c\}| = 3$ in $|\emptyset| = 0$« -/
theorem moc {α : Type*} [DecidableEq α] (a b c : α) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ({a, b, c} : Finset α).card = 3 ∧ (∅ : Finset α).card = 0 := by
  refine ⟨?_, Finset.card_empty⟩
  rw [Finset.card_insert_of_notMem (by simp [hab, hac]), Finset.card_pair hbc]

/-- Predpostavke `moc` se dajo izpolniti (a, b, c = 1, 2, 3). -/
example := moc (α := ℕ) 1 2 3 (by decide) (by decide) (by decide)

/-- Razlaga 2: množica vseh sodih števil je neskončna.
trditev: MAT-SS-1/mnozice#soda-neskoncna
besedilo: »sicer je *neskončna* (na primer množica vseh sodih števil)« -/
theorem soda_neskoncna : {n : ℕ | Even n}.Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => 2 * n) (fun a b h => by simpa using h)
    (fun n => even_two_mul n)

/-- Razlaga 3 in Ustno vprašanje 1: A = B natanko tedaj, ko A ⊆ B in B ⊆ A; prava podmnožica A ⊂ B pomeni
A ⊆ B in A ≠ B.
trditev: MAT-SS-1/mnozice#enakost-podmnozica
besedilo: »Če velja $A \subseteq B$ in $A \neq B$, je $A$ prava podmnožica množice $B$. Množici $A$ in $B$ sta enaki natanko tedaj, ko velja $A \subseteq B$ in $B \subseteq A$« -/
theorem enakost_podmnozica {α : Type*} (A B : Set α) :
    (A = B ↔ A ⊆ B ∧ B ⊆ A) ∧ (A ⊂ B ↔ A ⊆ B ∧ A ≠ B) :=
  ⟨Set.Subset.antisymm_iff, ssubset_iff_subset_ne⟩

/-- Razlaga 3: množici sta enaki natanko tedaj, ko imata iste elemente, to je natanko tedaj, ko velja A ⊆ B in B ⊆ A.
trditev: MAT-SS-1/mnozice#enakost-elementi
besedilo: »Dve množici sta enaki, če imata iste elemente: $A = B$ natanko tedaj, ko velja $A \subseteq B$ in $B \subseteq A$.« -/
theorem enakost_elementi {α : Type*} (A B : Set α) :
    (A = B ↔ ∀ x, x ∈ A ↔ x ∈ B) ∧ (A = B ↔ A ⊆ B ∧ B ⊆ A) := ⟨Set.ext_iff, Set.Subset.antisymm_iff⟩

/-- Razlaga 3, premisli in Ustno vprašanje 1: A ⊆ A in ∅ ⊆ A (implikacija x ∈ ∅ ⇒ x ∈ A ima nepravilno
predpostavko).
trditev: MAT-SS-1/mnozice#podmnozica-sebe-prazna
besedilo: »Vsaka množica je podmnožica same sebe ($A \subseteq A$), prazna množica pa je podmnožica vsake množice ($\emptyset \subseteq A$).« -/
theorem podmnozica_sebe_prazna {α : Type*} (A : Set α) : A ⊆ A ∧ ∅ ⊆ A :=
  ⟨subset_rfl, fun _ hx => absurd hx (Set.notMem_empty _)⟩

/-- Razlaga 3, premisli: x ∈ ∅ je za vsak x nepravilna, zato je implikacija x ∈ ∅ ⇒ x ∈ A pravilna za vsak x; noben
element prazne množice ne leži zunaj A.
izpolnljivo: ročno – predpostavka x ∈ ∅ je po trditvi sami vedno nepravilna; implikacija je tu izjava, katere vrednost je P
trditev: MAT-SS-1/mnozice#prazna-implikacija
besedilo: »Predpostavka $x \in \emptyset$ je za vsak $x$ nepravilna, implikacija z nepravilno predpostavko pa je pravilna. Noben element prazne množice torej ne leži zunaj $A$.« -/
theorem prazna_implikacija {α : Type*} (A : Set α) :
    (∀ x, x ∈ (∅ : Set α) ↔ False) ∧ (∀ x, (x ∈ (∅ : Set α) → x ∈ A) ↔ True) ∧
    ¬ ∃ x, x ∈ (∅ : Set α) ∧ x ∉ A := by simp

/-- Razlaga 3 in Pogoste napake 1: 2 ∈ {1, 2, 3} in {2} ⊆ {1, 2, 3}.
trditev: MAT-SS-1/mnozice#element-podmnozica
besedilo: »Zato je $2 \in \{1, 2, 3\}$, toda $\{2\} \subseteq \{1, 2, 3\}$.« -/
theorem element_podmnozica : 2 ∈ ({1, 2, 3} : Finset ℕ) ∧ ({2} : Finset ℕ) ⊆ {1, 2, 3} := by decide

/-- Razlaga 3: 𝒫({a, b}) = {∅, {a}, {b}, {a, b}} (tu a = 1, b = 2) in ima 2² = 4 elemente.
pomozno – izrek preveri le {1, 2}; lekcija pravilo zapiše splošno za {a, b} in nima konkretne množice z dvema elementoma, ki bi jo lahko citirali -/
theorem potencna_ab : ({1, 2} : Finset ℕ).powerset = {∅, {1}, {2}, {1, 2}} ∧
    ({1, 2} : Finset ℕ).powerset.card = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 := by decide

/-- Razlaga 3: podmnožice množice {a, b} (a ≠ b) so ∅, {a}, {b} in {a, b}; podmnožic je 2² = 4.
trditev: MAT-SS-1/mnozice#potencna-ab-splosno
besedilo: »Množica $\{a, b\}$ ima podmnožice $\emptyset$, $\{a\}$, $\{b\}$ in $\{a, b\}$, zato je $\mathcal{P}(\{a, b\}) = \{\emptyset, \{a\}, \{b\}, \{a, b\}\}$.« -/
theorem potencna_ab_splosno {α : Type*} [DecidableEq α] (a b : α) (h : a ≠ b) :
    ({a, b} : Finset α).powerset = {∅, {a}, {b}, {a, b}} ∧ ({a, b} : Finset α).powerset.card = 4 := by
  refine ⟨?_, by rw [Finset.card_powerset, Finset.card_pair h]; rfl⟩
  ext S
  simp only [Finset.mem_powerset, Finset.mem_insert, Finset.mem_singleton]
  grind
/-- Predpostavka trditve `potencna_ab_splosno` se da izpolniti (a = 1, b = 2). -/
example := potencna_ab_splosno (α := ℕ) 1 2 (by decide)

/-- Razlaga 3 in Povzetek (višja raven): množica z n elementi ima natanko 2ⁿ podmnožic.
trditev: MAT-SS-1/mnozice#stevilo-podmnozic
besedilo: »Množica z $n$ elementi ima natanko $2^n$ podmnožic« -/
theorem stevilo_podmnozic {α : Type*} (A : Finset α) : A.powerset.card = 2 ^ A.card := Finset.card_powerset A

/-! ## Razlaga 5–7: operacije in pravila -/

/-- Razlaga 5 in Povzetek: unija, presek, razlika in komplement (v 𝒰) so zgrajeni iz »ali«, »in«, »ne«.
trditev: MAT-SS-1/mnozice#operacije
besedilo: »**Unija** $A \cup B$: $x \in A \vee x \in B$ (v $A$ ali v $B$, lahko v obeh). - **Presek** $A \cap B$: $x \in A \wedge x \in B$ (v $A$ in hkrati v $B$). - **Razlika** $A \setminus B$: $x \in A \wedge x \notin B$ (v $A$, ne pa v $B$). - **Komplement** $A^c$: $x \in \mathcal{U} \wedge x \notin A$ (iz $\mathcal{U}$, niso v $A$).« -/
theorem operacije {α : Type*} (U A B : Set α) (x : α) :
    (x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B) ∧ (x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ (x ∈ A \ B ↔ x ∈ A ∧ x ∉ B) ∧
    (x ∈ U \ A ↔ x ∈ U ∧ x ∉ A) :=
  ⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl⟩

/-- Zakaj se tega učimo in Razlaga 5: Ana {glasba, vreme, zemljevid, igra}, Bojan {vreme, igra, slovar}.
Presek je {vreme, igra}, unija ima 5 elementov (ne 4 + 3 = 7), Ana brez Bojana je {glasba, zemljevid}.
trditev: MAT-SS-1/mnozice#ana-bojan
besedilo: »Pri Ani in Bojanu je presek $\{\text{vreme}, \text{igra}\}$, unija ima $5$ elementov, razlika »Ana brez Bojana« pa je $\{\text{glasba}, \text{zemljevid}\}$.« -/
theorem ana_bojan :
    let Ana : Finset String := {"glasba", "vreme", "zemljevid", "igra"}
    let Bojan : Finset String := {"vreme", "igra", "slovar"}
    Ana ∩ Bojan = {"vreme", "igra"} ∧ (Ana ∪ Bojan).card = 5 ∧ 4 + 3 ≠ 5 ∧
      Ana \ Bojan = {"glasba", "zemljevid"} := by decide

/-- Razlaga 5 in Povzetek: disjunktni množici sta tisti z A ∩ B = ∅.
trditev: MAT-SS-1/mnozice#disjunktni
besedilo: »Če je $A \cap B = \emptyset$, sta množici **disjunktni** (tuji): nimata skupnih elementov.« -/
theorem disjunktni {α : Type*} (A B : Set α) : Disjoint A B ↔ A ∩ B = ∅ := Set.disjoint_iff_inter_eq_empty

/-- Razlaga 6 in Povzetek: unija in presek sta zamenljiva.
trditev: MAT-SS-1/mnozice#zamenljivost
besedilo: »Unija in presek sta zamenljiva: $A \cup B = B \cup A$ in $A \cap B = B \cap A$.« -/
theorem zamenljivost {α : Type*} (A B : Set α) : A ∪ B = B ∪ A ∧ A ∩ B = B ∩ A :=
  ⟨Set.union_comm A B, Set.inter_comm A B⟩

/-- Razlaga 6, Povzetek in Pogoste napake 3: razlika ni zamenljiva; A = {1, 2, 3}, B = {3, 4}:
A ∖ B = {1, 2}, B ∖ A = {4}.
trditev: MAT-SS-1/mnozice#razlika-ni-zamenljiva
besedilo: »za $A = \{1, 2, 3\}$ in $B = \{3, 4\}$ je $A \setminus B = \{1, 2\}$, $B \setminus A = \{4\}$« -/
theorem razlika_ni_zamenljiva : ({1, 2, 3} : Finset ℕ) \ {3, 4} = {1, 2} ∧ ({3, 4} : Finset ℕ) \ {1, 2, 3} = {4} ∧
    ({1, 2, 3} : Finset ℕ) \ {3, 4} ≠ ({3, 4} : Finset ℕ) \ {1, 2, 3} := by decide

/-- Razlaga 6 in Preveri se 1: A ∖ B = A ∩ Bᶜ.
trditev: MAT-SS-1/mnozice#razlika-komplement
besedilo: »Razliko lahko zapišemo s komplementom: $A \setminus B = A \cap B^c$.« -/
theorem razlika_komplement {α : Type*} (A B : Set α) : A \ B = A ∩ Bᶜ := Set.sdiff_eq A B

/-- Razlaga 6: (Aᶜ)ᶜ = A.
trditev: MAT-SS-1/mnozice#komplement-komplementa
besedilo: »Komplement komplementa je prvotna množica: $(A^c)^c = A$.« -/
theorem komplement_komplementa {α : Type*} (A : Set α) : Aᶜᶜ = A := compl_compl A

/-- Razlaga 6 in Naloga 3 a): distributivnost preseka in unije.
trditev: MAT-SS-1/mnozice#distributivnost
besedilo: »Distributivnost: $A \cap (B \cup C) = (A \cap B) \cup (A \cap C)$ in $A \cup (B \cap C) = (A \cup B) \cap (A \cup C)$.« -/
theorem distributivnost {α : Type*} (A B C : Set α) :
    A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) ∧ A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C) :=
  ⟨Set.inter_union_distrib_left A B C, Set.union_inter_distrib_left A B C⟩

/-- Razlaga 5 (premisli), Razlaga 6, Povzetek in Ustno vprašanje 3: De Morganovi pravili.
trditev: MAT-SS-1/mnozice#de-morgan
besedilo: »De Morganovi pravili: $(A \cup B)^c = A^c \cap B^c$ in $(A \cap B)^c = A^c \cup B^c$.« -/
theorem de_morgan {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ ∧ (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ :=
  ⟨Set.compl_union A B, Set.compl_inter A B⟩

/-- Razlaga 5, premisli: (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ: element ni v obeh hkrati natanko tedaj, ko ni v A ali ni v B.
trditev: MAT-SS-1/mnozice#komplement-preseka
besedilo: »$(A \cap B)^c = A^c \cup B^c$. Element ni v obeh hkrati natanko tedaj, ko manjka vsaj v eni.« -/
theorem komplement_preseka {α : Type*} (A B : Set α) :
    (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ ∧ ∀ x, ¬(x ∈ A ∧ x ∈ B) ↔ x ∉ A ∨ x ∉ B := ⟨Set.compl_inter A B, fun _ => not_and_or⟩

/-- Razlaga 6: De Morganovi pravili s komplementom v dani univerzalni množici 𝒰 (Xᶜ = 𝒰 ∖ X).
trditev: MAT-SS-1/mnozice#de-morgan-u
besedilo: »Komplement unije je presek komplementov, komplement preseka pa unija komplementov.« -/
theorem de_morgan_u {α : Type*} [DecidableEq α] (U A B : Finset α) :
    U \ (A ∪ B) = (U \ A) ∩ (U \ B) ∧ U \ (A ∩ B) = (U \ A) ∪ (U \ B) := by
  constructor <;> ext x <;> simp only [Finset.mem_sdiff, Finset.mem_union, Finset.mem_inter] <;> tauto

/-- Drugače: Na sliki: štiri območja A ∖ B, A ∩ B, B ∖ A in (A ∪ B)ᶜ: vsak element leži v natanko enem.
trditev: MAT-SS-1/mnozice#stiri-obmocja
besedilo: »Dva kroga, ki se delno prekrivata, razdelita pravokotnik na štiri območja: le v $A$, v obeh, le v $B$ in v nobeni od njiju.« -/
theorem stiri_obmocja {α : Type*} (A B : Set α) (x : α) :
    (x ∈ A \ B ∨ x ∈ A ∩ B ∨ x ∈ B \ A ∨ x ∈ (A ∪ B)ᶜ) ∧
    (x ∈ A \ B → x ∉ A ∩ B ∧ x ∉ B \ A ∧ x ∉ (A ∪ B)ᶜ) ∧
    (x ∈ A ∩ B → x ∉ B \ A ∧ x ∉ (A ∪ B)ᶜ) ∧ (x ∈ B \ A → x ∉ (A ∪ B)ᶜ) := by
  simp only [Set.mem_sdiff, Set.mem_inter_iff, Set.mem_compl_iff, Set.mem_union]; tauto
/-- Predpostavka trditve `stiri_obmocja` se da izpolniti (A = {1, 2}, B = {2, 3}, x = 1). -/
example := (stiri_obmocja ({1, 2} : Set ℕ) {2, 3} 1).2.1 (by simp)

/-- Drugače: Na sliki: unija je sestavljena iz treh območij, komplement Aᶜ pa iz območja »samo B« in območja zunaj obeh
krogov; razlika je A brez preseka.
trditev: MAT-SS-1/mnozice#slika-obmocja
besedilo: »Unija pobarva oba kroga v celoti, to so tri območja. Presek pobarva samo lečo. Razlika $A \setminus B$ pobarva levi krog brez leče. Komplement $A^c$ pobarva vse, kar je zunaj levega kroga: desni krog brez leče in zunanje območje.« -/
theorem slika_obmocja {α : Type*} (A B : Set α) :
    A ∪ B = (A \ B) ∪ (A ∩ B) ∪ (B \ A) ∧ A \ B = A \ (A ∩ B) ∧ Aᶜ = (B \ A) ∪ (A ∪ B)ᶜ := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;>
    simp only [Set.mem_union, Set.mem_sdiff, Set.mem_inter_iff, Set.mem_compl_iff] <;> tauto

/-- Drugače: Na sliki: A ⊆ B pomeni, da je krog A cel v krogu B (A ∖ B = ∅); disjunktni množici se ne
prekrivata (A ∩ B = ∅).
trditev: MAT-SS-1/mnozice#podmnozica-razlika
besedilo: »Če je $A \subseteq B$, leži krog $A$ cel znotraj kroga $B$.« -/
theorem podmnozica_razlika {α : Type*} (A B : Set α) : A ⊆ B ↔ A \ B = ∅ := Set.sdiff_eq_empty.symm

/-- Drugače: Iz vsakdanjega življenja: presek ni nikoli večji od nobene od množic.
trditev: MAT-SS-1/mnozice#presek-manjsi
besedilo: »Nov filter, dodan z »in«, števila zadetkov nikoli ne poveča: presek je del vsake od množic, iz katerih nastane.« -/
theorem presek_manjsi {α : Type*} [DecidableEq α] (A B : Finset α) :
    (A ∩ B).card ≤ A.card ∧ (A ∩ B).card ≤ B.card :=
  ⟨Finset.card_le_card Finset.inter_subset_left, Finset.card_le_card Finset.inter_subset_right⟩

/-- Razlaga 7, Povzetek in Ustno vprašanje 2: |A ∪ B| = |A| + |B| − |A ∩ B|; disjunktni množici: |A ∪ B| =
|A| + |B|.
trditev: MAT-SS-1/mnozice#moc-unije
besedilo: »Za končni množici velja $|A \cup B| = |A| + |B| - |A \cap B|$. Elemente preseka vsota $|A| + |B|$ prešteje dvakrat, zato jih enkrat odštejemo. Če sta množici disjunktni, je $A \cap B = \emptyset$, zato je $|A \cup B| = |A| + |B|$.« -/
theorem moc_unije {α : Type*} [DecidableEq α] (A B : Finset α) :
    (A ∪ B).card = A.card + B.card - (A ∩ B).card ∧
    (Disjoint A B → (A ∪ B).card = A.card + B.card) :=
  ⟨Finset.card_union A B, Finset.card_union_of_disjoint⟩
/-- Predpostavka trditve `moc_unije` se da izpolniti (A = {1, 2}, B = {3, 4, 5}). -/
example := (moc_unije ({1, 2} : Finset ℕ) {3, 4, 5}).2 (by decide)

/-- Razlaga 7: |A ∪ B| = |A| + |B| − |A ∩ B| za poljubni končni množici (v celih številih, brez krnjenja odštevanja).
trditev: MAT-SS-1/mnozice#moc-unije-cela
besedilo: »$$|A \cup B| = |A| + |B| - |A \cap B|.$$« -/
theorem moc_unije_cela {α : Type*} [DecidableEq α] (A B : Finset α) :
    ((A ∪ B).card : ℤ) = A.card + B.card - (A ∩ B).card := by
  have := Finset.card_union_add_card_inter A B; omega

/-- Razlaga 7: v vsoti |A| + |B| je presek štet dvakrat, v uniji enkrat (po območjih »samo A«, »samo B«, presek); pri
disjunktnih množicah je |A ∩ B| = 0 in |A ∪ B| = |A| + |B|.
trditev: MAT-SS-1/mnozice#presek-dvakrat
besedilo: »Elemente preseka bi pri vsoti $|A| + |B|$ prešteli dvakrat, zato jih enkrat odštejemo. Če sta množici disjunktni, je $|A \cap B| = 0$ in se moči kar seštejeta.« -/
theorem presek_dvakrat {α : Type*} [DecidableEq α] (A B : Finset α) :
    A.card + B.card = (A \ B).card + (B \ A).card + 2 * (A ∩ B).card ∧
    (A ∪ B).card = (A \ B).card + (B \ A).card + (A ∩ B).card ∧
    (A ∩ B = ∅ → (A ∩ B).card = 0 ∧ (A ∪ B).card = A.card + B.card) := by
  have h1 := Finset.card_sdiff_add_card_inter A B
  have h2 := Finset.card_sdiff_add_card_inter B A
  have h3 := Finset.card_union_add_card_inter A B
  rw [Finset.inter_comm B A] at h2
  refine ⟨by omega, by omega, fun h => ?_⟩
  rw [h, Finset.card_empty] at h3
  exact ⟨by rw [h, Finset.card_empty], by omega⟩
/-- Predpostavka trditve `presek_dvakrat` se da izpolniti (A = {1, 2}, B = {3, 4, 5}). -/
example := (presek_dvakrat ({1, 2} : Finset ℕ) {3, 4, 5}).2.2 (by decide)

/-- Povzetek: formula za moč unije za končni množici A in B (moč kot `Set.ncard`).
trditev: MAT-SS-1/mnozice#povzetek-moc-unije
besedilo: »$$|A \cup B| = |A| + |B| - |A \cap B|$$« -/
theorem povzetek_moc_unije {α : Type*} (A B : Set α) (hA : A.Finite) (hB : B.Finite) :
    ((A ∪ B).ncard : ℤ) = A.ncard + B.ncard - (A ∩ B).ncard := by
  have := Set.ncard_union_add_ncard_inter A B hA hB; omega
/-- Predpostavki trditve `povzetek_moc_unije` se dasta izpolniti (A = {1, 2}, B = {2, 3}). -/
example := povzetek_moc_unije ({1, 2} : Set ℕ) {2, 3} (Set.toFinite _) (Set.toFinite _)

/-- Ponovitev: iz formule |A ∪ B| = |A| + |B| − |A ∩ B| lahko izrazimo tudi moč preseka; odštevanje je vedno izvedljivo.
trditev: MAT-SS-1/mnozice#ponovitev-moc-unije
besedilo: »$|A \cup B| = |A| + |B| - |A \cap B|$ (na pamet)« -/
theorem ponovitev_moc_unije {α : Type*} [DecidableEq α] (A B : Finset α) :
    (A ∪ B).card = A.card + B.card - (A ∩ B).card ∧ (A ∩ B).card ≤ A.card + B.card ∧
    (A ∩ B).card = A.card + B.card - (A ∪ B).card := by
  have := Finset.card_union_add_card_inter A B; omega

/-- Pazi na: |A ∪ B| je enako |A| + |B| samo pri disjunktnih množicah, sicer je treba presek odšteti.
trditev: MAT-SS-1/mnozice#pazi-presek
besedilo: »Presek ne štej dvakrat: $|A \cup B|$ ni $|A| + |B|$, presek odštej.« -/
theorem pazi_presek {α : Type*} [DecidableEq α] (A B : Finset α) :
    ((A ∪ B).card = A.card + B.card ↔ A ∩ B = ∅) ∧ (A ∪ B).card = A.card + B.card - (A ∩ B).card := by
  rw [← Finset.card_eq_zero]
  have := Finset.card_union_add_card_inter A B; omega

/-- Ustno vprašanje 2: {1, 2} in {3, 4, 5} sta disjunktni, unija ima 2 + 3 = 5 elementov.
trditev: MAT-SS-1/mnozice#ustno2
besedilo: »Primer sta množici $\{1, 2\}$ in $\{3, 4, 5\}$, ki nimata skupnih elementov, zato ima njuna unija $2 + 3 = 5$ elementov.« -/
theorem ustno2 : Disjoint ({1, 2} : Finset ℕ) {3, 4, 5} ∧ (({1, 2} : Finset ℕ) ∪ {3, 4, 5}).card = 2 + 3 ∧
    2 + 3 = 5 := by decide

/-- Povzetek: množici nimata skupnega elementa natanko tedaj, ko je A ∩ B = ∅.
trditev: MAT-SS-1/mnozice#povzetek-disjunktni
besedilo: »Množici sta **disjunktni**, če je $A \cap B = \emptyset$.« -/
theorem povzetek_disjunktni {α : Type*} (A B : Set α) : (¬ ∃ x, x ∈ A ∧ x ∈ B) ↔ A ∩ B = ∅ := by
  simp [Set.eq_empty_iff_forall_notMem]

/-- Povzetek (višja raven), prvo De Morganovo pravilo za poljubni množici.
trditev: MAT-SS-1/mnozice#povzetek-de-morgan1
besedilo: »$$(A \cup B)^c = A^c \cap B^c$$« -/
theorem povzetek_de_morgan1 {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := Set.compl_union A B

/-- Povzetek (višja raven), drugo De Morganovo pravilo za poljubni množici.
trditev: MAT-SS-1/mnozice#povzetek-de-morgan2
besedilo: »$$(A \cap B)^c = A^c \cup B^c$$« -/
theorem povzetek_de_morgan2 {α : Type*} (A B : Set α) : (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ := Set.compl_inter A B

/-- Ponovitev (višja raven): obe De Morganovi pravili za komplement v poljubni univerzalni množici 𝒰 (Xᶜ = 𝒰 ∖ X).
trditev: MAT-SS-1/mnozice#ponovitev-de-morgan
besedilo: »višja raven: $(A \cup B)^c = A^c \cap B^c$ in $(A \cap B)^c = A^c \cup B^c$ (na pamet)« -/
theorem ponovitev_de_morgan {α : Type*} (U A B : Set α) :
    U \ (A ∪ B) = (U \ A) ∩ (U \ B) ∧ U \ (A ∩ B) = (U \ A) ∪ (U \ B) := by
  constructor <;> ext x <;> simp only [Set.mem_sdiff, Set.mem_union, Set.mem_inter_iff] <;> tauto

/-- Ustno vprašanje 3, utemeljitev: x ∈ (A ∪ B)ᶜ natanko tedaj, ko ni v A in ni v B, torej x ∈ Aᶜ in x ∈ Bᶜ oziroma
x ∈ Aᶜ ∩ Bᶜ; ker velja za vsak x, sta množici enaki.
trditev: MAT-SS-1/mnozice#ustno3-utemeljitev
besedilo: »Element $x$ je v $(A \cup B)^c$ natanko tedaj, ko ni v $A$ in hkrati ni v $B$. To pomeni, da je $x \in A^c$ in $x \in B^c$, torej $x \in A^c \cap B^c$. Ker to velja za vsak element univerzalne množice, sta množici $(A \cup B)^c$ in $A^c \cap B^c$ enaki.« -/
theorem ustno3_utemeljitev {α : Type*} (A B : Set α) :
    (∀ x, (x ∈ (A ∪ B)ᶜ ↔ ¬ x ∈ A ∧ ¬ x ∈ B) ∧ (¬ x ∈ A ∧ ¬ x ∈ B ↔ x ∈ Aᶜ ∧ x ∈ Bᶜ) ∧
      (x ∈ Aᶜ ∧ x ∈ Bᶜ ↔ x ∈ Aᶜ ∩ Bᶜ)) ∧ (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  have h : ∀ x, (x ∈ (A ∪ B)ᶜ ↔ ¬ x ∈ A ∧ ¬ x ∈ B) := fun x => by
    rw [Set.mem_compl_iff, Set.mem_union, not_or]
  exact ⟨fun x => ⟨h x, Iff.rfl, Iff.rfl⟩, Set.ext h⟩

/-- Razlaga 7 in Primer 3: moč unije treh končnih množic (vključitve in izključitve).
trditev: MAT-SS-1/mnozice#moc-unije3
besedilo: »$|K \cup V \cup G| = |K| + |V| + |G| - |K \cap V| - |K \cap G| - |V \cap G| + |K \cap V \cap G|$« -/
theorem moc_unije3 {α : Type*} [DecidableEq α] (A B C : Finset α) :
    ((A ∪ B ∪ C).card : ℤ) = A.card + B.card + C.card - (A ∩ B).card - (A ∩ C).card - (B ∩ C).card +
      (A ∩ B ∩ C).card := by
  have h1 := Finset.card_union_add_card_inter (A ∪ B) C
  have h2 := Finset.card_union_add_card_inter A B
  have h3 := Finset.card_union_add_card_inter (A ∩ C) (B ∩ C)
  have e1 : (A ∪ B) ∩ C = (A ∩ C) ∪ (B ∩ C) := Finset.union_inter_distrib_right A B C
  have e2 : (A ∩ C) ∩ (B ∩ C) = A ∩ B ∩ C := by
    ext x; simp only [Finset.mem_inter]; tauto
  rw [e1] at h1; rw [e2] at h3
  omega

/-- Razlaga 7 (simulacija): 𝒰 = {1, …, 20}, A soda, B deljiva s 3: |A ∪ B| = 10 + 6 − 3 = 13.
trditev: MAT-SS-1/mnozice#simulacija
besedilo: »Nato preveri štetje: $|A \cup B| = 10 + 6 - 3 = 13$.« -/
theorem simulacija :
    let U := Finset.Icc 1 20
    let A := U.filter (fun n => 2 ∣ n)
    let B := U.filter (fun n => 3 ∣ n)
    A.card = 10 ∧ B.card = 6 ∧ (A ∩ B).card = 3 ∧ (A ∪ B).card = 10 + 6 - 3 ∧ 10 + 6 - 3 = 13 := by decide

/-! ## Rešeni primeri -/

/-- Primer 1, formula za preverjanje: za množici A = {1, …, 6}, B = {2, 4, 6, 8, 10} in splošno za vsaki končni množici.
trditev: MAT-SS-1/mnozice#primer1-preverjanje
besedilo: »preverjanje: $|A \cup B| = |A| + |B| - |A \cap B|$« -/
theorem primer1_preverjanje :
    (∀ A B : Finset ℕ, ((A ∪ B).card : ℤ) = A.card + B.card - (A ∩ B).card) ∧
    (({1, 2, 3, 4, 5, 6} : Finset ℕ) ∪ {2, 4, 6, 8, 10}).card = ({1, 2, 3, 4, 5, 6} : Finset ℕ).card +
      ({2, 4, 6, 8, 10} : Finset ℕ).card - (({1, 2, 3, 4, 5, 6} : Finset ℕ) ∩ {2, 4, 6, 8, 10}).card :=
  ⟨moc_unije_cela, by decide⟩

/-- Primer 1, korak 1: x je v A ali v B natanko tedaj, ko je x ∈ {1, 2, 3, 4, 5, 6, 8, 10}; v uniji je vsak element enkrat
(8 elementov).
trditev: MAT-SS-1/mnozice#primer1-unija
besedilo: »Unija: zberemo vse elemente iz obeh množic, vsakega le enkrat: $A \cup B = \{1, 2, 3, 4, 5, 6, 8, 10\}$.« -/
theorem primer1_unija : ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∪ {2, 4, 6, 8, 10} = {1, 2, 3, 4, 5, 6, 8, 10} ∧
    (∀ x : ℕ, x ∈ ({1, 2, 3, 4, 5, 6, 8, 10} : Finset ℕ) ↔
      x ∈ ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∨ x ∈ ({2, 4, 6, 8, 10} : Finset ℕ)) ∧
    ({1, 2, 3, 4, 5, 6, 8, 10} : Finset ℕ).card = 8 := by
  have h : ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∪ {2, 4, 6, 8, 10} = {1, 2, 3, 4, 5, 6, 8, 10} := by decide
  exact ⟨h, fun x => by rw [← h, Finset.mem_union], by decide⟩

/-- Primer 1, korak 2: v obeh množicah so natanko 2, 4 in 6.
trditev: MAT-SS-1/mnozice#primer1-presek
besedilo: »Presek: poiščemo elemente, ki jih najdemo v obeh množicah. To so $2$, $4$ in $6$, torej $A \cap B = \{2, 4, 6\}$.« -/
theorem primer1_presek : ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∩ {2, 4, 6, 8, 10} = {2, 4, 6} ∧
    ∀ x : ℕ, x ∈ ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∧ x ∈ ({2, 4, 6, 8, 10} : Finset ℕ) ↔ x = 2 ∨ x = 4 ∨ x = 6 := by
  have h : ({1, 2, 3, 4, 5, 6} : Finset ℕ) ∩ {2, 4, 6, 8, 10} = {2, 4, 6} := by decide
  exact ⟨h, fun x => by rw [← Finset.mem_inter, h]; simp⟩

/-- Primer 1, korak 3: iz A odstranimo skupne elemente 2, 4, 6 in ostane A ∖ B = {1, 3, 5}.
trditev: MAT-SS-1/mnozice#primer1-razlika-ab
besedilo: »Razlika $A \setminus B$: iz $A$ odstranimo elemente, ki so tudi v $B$ (to so $2$, $4$, $6$). Ostane $A \setminus B = \{1, 3, 5\}$.« -/
theorem primer1_razlika_ab : ({1, 2, 3, 4, 5, 6} : Finset ℕ) \ {2, 4, 6} = {1, 3, 5} ∧
    ({1, 2, 3, 4, 5, 6} : Finset ℕ) \ {2, 4, 6, 8, 10} = {1, 3, 5} ∧
    ({1, 2, 3, 4, 5, 6} : Finset ℕ).filter (fun x => x ∈ ({2, 4, 6, 8, 10} : Finset ℕ)) = {2, 4, 6} := by decide

/-- Primer 1, korak 4: iz B odstranimo 2, 4, 6 in ostane B ∖ A = {8, 10}.
trditev: MAT-SS-1/mnozice#primer1-razlika-ba
besedilo: »Razlika $B \setminus A$: iz $B$ odstranimo $2$, $4$, $6$. Ostane $B \setminus A = \{8, 10\}$.« -/
theorem primer1_razlika_ba : ({2, 4, 6, 8, 10} : Finset ℕ) \ {2, 4, 6} = {8, 10} ∧
    ({2, 4, 6, 8, 10} : Finset ℕ) \ {1, 2, 3, 4, 5, 6} = {8, 10} := by decide

/-- Primer 1, korak 5: moči so 6, 5 in 3, zato je |A ∪ B| = 6 + 5 − 3 = 8, kar je tudi število naštetih elementov unije.
trditev: MAT-SS-1/mnozice#primer1-moc
besedilo: »Preverimo s formulo za moč unije: $|A| = 6$, $|B| = 5$, $|A \cap B| = 3$, zato je $|A \cup B| = 6 + 5 - 3 = 8$. V uniji smo res našteli $8$ elementov.« -/
theorem primer1_moc :
    let A : Finset ℕ := {1, 2, 3, 4, 5, 6}
    let B : Finset ℕ := {2, 4, 6, 8, 10}
    A.card = 6 ∧ B.card = 5 ∧ (A ∩ B).card = 3 ∧ (A ∪ B).card = 6 + 5 - 3 ∧ 6 + 5 - 3 = 8 ∧
    ({1, 2, 3, 4, 5, 6, 8, 10} : Finset ℕ).card = 8 := by decide

/-- Primer 1, odgovor: vse štiri množice po definiciji operacij (»ali«, »in«, »in ne«) za naravna števila x.
trditev: MAT-SS-1/mnozice#primer1-odgovor
besedilo: »Odgovor: $A \cup B = \{1, 2, 3, 4, 5, 6, 8, 10\}$, $A \cap B = \{2, 4, 6\}$, $A \setminus B = \{1, 3, 5\}$, $B \setminus A = \{8, 10\}$.« -/
theorem primer1_odgovor :
    let A : Set ℕ := {1, 2, 3, 4, 5, 6}
    let B : Set ℕ := {2, 4, 6, 8, 10}
    A ∪ B = {1, 2, 3, 4, 5, 6, 8, 10} ∧ A ∩ B = {2, 4, 6} ∧ A \ B = {1, 3, 5} ∧ B \ A = {8, 10} := by
  intro A B
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext x <;>
    simp only [A, B, Set.mem_union, Set.mem_inter_iff, Set.mem_sdiff, Set.mem_insert_iff, Set.mem_singleton_iff] <;> omega

/-- Primer 1: A = {1, …, 6}, B = {2, 4, 6, 8, 10}: unija, presek, obe razliki in preizkus 6 + 5 − 3 = 8.
trditev: MAT-SS-1/mnozice#primer1
besedilo: »Preverimo s formulo za moč unije: $|A| = 6$, $|B| = 5$, $|A \cap B| = 3$, zato je $|A \cup B| = 6 + 5 - 3 = 8$. V uniji smo res našteli $8$ elementov. 6. Odgovor: $A \cup B = \{1, 2, 3, 4, 5, 6, 8, 10\}$, $A \cap B = \{2, 4, 6\}$, $A \setminus B = \{1, 3, 5\}$, $B \setminus A = \{8, 10\}$.« -/
theorem primer1 :
    let A : Finset ℕ := {1, 2, 3, 4, 5, 6}
    let B : Finset ℕ := {2, 4, 6, 8, 10}
    A ∪ B = {1, 2, 3, 4, 5, 6, 8, 10} ∧ A ∩ B = {2, 4, 6} ∧ A \ B = {1, 3, 5} ∧ B \ A = {8, 10} ∧
    A.card = 6 ∧ B.card = 5 ∧ (A ∩ B).card = 3 ∧ (A ∪ B).card = 6 + 5 - 3 ∧ 6 + 5 - 3 = 8 := by decide

/-- Primer 2, formula: komplement množice X v 𝒰 so natanko elementi iz 𝒰, ki niso v X.
trditev: MAT-SS-1/mnozice#komplement-formula
besedilo: »Komplement: $X^c = \{x \in \mathcal{U} \mid x \notin X\}$.« -/
theorem komplement_formula {α : Type*} [DecidableEq α] (U X : Finset α) :
    U \ X = U.filter (fun x => x ∉ X) ∧ ∀ x, x ∈ U \ X ↔ x ∈ U ∧ x ∉ X :=
  ⟨(Finset.filter_notMem_eq_sdiff).symm, fun _ => Finset.mem_sdiff⟩

/-- Primer 2, korak 1: soda števila in večkratniki števila 3 med 1, …, 12.
trditev: MAT-SS-1/mnozice#primer2-nastejemo
besedilo: »Množici naštejemo: $A = \{2, 4, 6, 8, 10, 12\}$ in $B = \{3, 6, 9, 12\}$.« -/
theorem primer2_nastejemo : (Finset.Icc 1 12).filter (fun n => Even n) = {2, 4, 6, 8, 10, 12} ∧
    (Finset.Icc 1 12).filter (fun n => 3 ∣ n) = {3, 6, 9, 12} := by decide

/-- Primer 2, korak 2: presek je {6, 12}; število je deljivo z 2 in s 3 natanko tedaj, ko je deljivo s 6.
trditev: MAT-SS-1/mnozice#primer2-presek
besedilo: »Presek: v obeh sta $6$ in $12$, torej $A \cap B = \{6, 12\}$. To so števila, ki so deljiva z $2$ in s $3$, torej s $6$.« -/
theorem primer2_presek : ({2, 4, 6, 8, 10, 12} : Finset ℕ) ∩ {3, 6, 9, 12} = {6, 12} ∧
    (∀ n : ℕ, 2 ∣ n ∧ 3 ∣ n ↔ 6 ∣ n) ∧ (Finset.Icc 1 12).filter (fun n => 6 ∣ n) = {6, 12} :=
  ⟨by decide, fun n => by omega, by decide⟩

/-- Primer 2, korak 3: unija ima 8 elementov; 6 in 12 sta v obeh množicah, a v uniji le enkrat.
trditev: MAT-SS-1/mnozice#primer2-unija
besedilo: »Unija: $A \cup B = \{2, 3, 4, 6, 8, 9, 10, 12\}$. Števili $6$ in $12$ zapišemo le enkrat.« -/
theorem primer2_unija :
    (Finset.Icc 1 12).filter (fun n => 2 ∣ n ∨ 3 ∣ n) = {2, 3, 4, 6, 8, 9, 10, 12} ∧
    ({2, 4, 6, 8, 10, 12} : Finset ℕ) ∪ {3, 6, 9, 12} = {2, 3, 4, 6, 8, 9, 10, 12} ∧
    ({2, 3, 4, 6, 8, 9, 10, 12} : Finset ℕ).card = 8 := by decide

/-- Primer 2, korak 4: iz 𝒰 izločimo elemente unije, ostanejo 1, 5, 7, 11 (števila, ki niso deljiva ne z 2 ne s 3).
trditev: MAT-SS-1/mnozice#primer2-komplement-unije
besedilo: »Komplement unije: iz $\mathcal{U}$ izločimo vse elemente unije, ostanejo $(A \cup B)^c = \{1, 5, 7, 11\}$.« -/
theorem primer2_komplement_unije :
    Finset.Icc 1 12 \ {2, 3, 4, 6, 8, 9, 10, 12} = {1, 5, 7, 11} ∧
    (Finset.Icc 1 12).filter (fun n => ¬(2 ∣ n ∨ 3 ∣ n)) = {1, 5, 7, 11} := by decide

/-- Primer 2, korak 5: komplementa Aᶜ in Bᶜ v 𝒰 ter njun presek {1, 5, 7, 11}.
trditev: MAT-SS-1/mnozice#primer2-komplementa
besedilo: »Komplementa posebej: $A^c = \{1, 3, 5, 7, 9, 11\}$ in $B^c = \{1, 2, 4, 5, 7, 8, 10, 11\}$. V obeh sta $1$, $5$, $7$ in $11$, torej $A^c \cap B^c = \{1, 5, 7, 11\}$.« -/
theorem primer2_komplementa :
    Finset.Icc 1 12 \ {2, 4, 6, 8, 10, 12} = {1, 3, 5, 7, 9, 11} ∧
    Finset.Icc 1 12 \ {3, 6, 9, 12} = {1, 2, 4, 5, 7, 8, 10, 11} ∧
    ({1, 3, 5, 7, 9, 11} : Finset ℕ) ∩ {1, 2, 4, 5, 7, 8, 10, 11} = {1, 5, 7, 11} := by decide

/-- Primer 2, korak 7: |A| = 6, |B| = 4, |A ∩ B| = 2, zato |A ∪ B| = 6 + 4 − 2 = 8 in |(A ∪ B)ᶜ| = 12 − 8 = 4.
trditev: MAT-SS-1/mnozice#primer2-stetje
besedilo: »Preverimo še s štetjem: $|A \cup B| = 6 + 4 - 2 = 8$, zato je $|(A \cup B)^c| = 12 - 8 = 4$. Res imamo štiri elemente.« -/
theorem primer2_stetje :
    let U := Finset.Icc 1 12
    let A := U.filter (fun n => 2 ∣ n)
    let B := U.filter (fun n => 3 ∣ n)
    U.card = 12 ∧ A.card = 6 ∧ B.card = 4 ∧ (A ∩ B).card = 2 ∧ (A ∪ B).card = 6 + 4 - 2 ∧ 6 + 4 - 2 = 8 ∧
    (U \ (A ∪ B)).card = 12 - 8 ∧ 12 - 8 = 4 := by decide

/-- Primer 2: 𝒰 = {1, …, 12}, A soda, B večkratniki 3; koraki 1–7 in (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ = {1, 5, 7, 11}.
trditev: MAT-SS-1/mnozice#primer2
besedilo: »Odgovor: $A \cap B = \{6, 12\}$, $A \cup B = \{2, 3, 4, 6, 8, 9, 10, 12\}$ in $(A \cup B)^c = A^c \cap B^c = \{1, 5, 7, 11\}$.« -/
theorem primer2 :
    let U := Finset.Icc 1 12
    let A := U.filter (fun n => 2 ∣ n)
    let B := U.filter (fun n => 3 ∣ n)
    A = {2, 4, 6, 8, 10, 12} ∧ B = {3, 6, 9, 12} ∧ A ∩ B = {6, 12} ∧ A ∩ B = U.filter (fun n => 6 ∣ n) ∧
    A ∪ B = {2, 3, 4, 6, 8, 9, 10, 12} ∧ U \ (A ∪ B) = {1, 5, 7, 11} ∧
    U \ A = {1, 3, 5, 7, 9, 11} ∧ U \ B = {1, 2, 4, 5, 7, 8, 10, 11} ∧ (U \ A) ∩ (U \ B) = {1, 5, 7, 11} ∧
    (A ∪ B).card = 6 + 4 - 2 ∧ 6 + 4 - 2 = 8 ∧ (U \ (A ∪ B)).card = 12 - 8 ∧ 12 - 8 = 4 := by decide

/-- Podatki ankete v Primeru 3 za končne množice K (klepet), V (videi), G (glasba). -/
def Anketa {α : Type*} [DecidableEq α] (K V G : Finset α) : Prop :=
  K.card = 22 ∧ V.card = 18 ∧ G.card = 15 ∧ (K ∩ V).card = 9 ∧ (K ∩ G).card = 7 ∧ (V ∩ G).card = 6 ∧
    (K ∩ V ∩ G).card = 3

/-- Zgled treh množic s podatki ankete: območja 3 (vse tri), 6, 4, 3 (natanko dve), 9, 6, 5 (natanko ena) na številih 0–35.
pomozno – konkretne množice za preizkus, da se podatki dajo izpolniti -/
theorem anketa_obstaja : Anketa (Finset.range 13 ∪ Finset.Ico 16 25)
    (Finset.range 9 ∪ Finset.Ico 13 16 ∪ Finset.Ico 25 31) (Finset.range 3 ∪ Finset.Ico 9 16 ∪ Finset.Ico 31 36) := by
  unfold Anketa; decide

/-- Primer 3: za vsake tri končne množice K, V, G z danimi močmi je |K ∪ V ∪ G| = 36, natanko eno vrsto
(območja samo K, samo V, samo G) pa uporablja 9 + 6 + 5 = 20 dijakov.
trditev: MAT-SS-1/mnozice#primer3
besedilo: »$9 + 6 + 5 = 20$. Sodelovalo je $36$ dijakov, natanko eno vrsto aplikacij jih uporablja $20$.« -/
theorem primer3 {α : Type*} [DecidableEq α] (K V G : Finset α) (hK : K.card = 22) (hV : V.card = 18)
    (hG : G.card = 15) (hKV : (K ∩ V).card = 9) (hKG : (K ∩ G).card = 7) (hVG : (V ∩ G).card = 6)
    (hKVG : (K ∩ V ∩ G).card = 3) :
    (K ∪ V ∪ G).card = 36 ∧ (K \ (V ∪ G)).card = 9 ∧ (V \ (K ∪ G)).card = 6 ∧ (G \ (K ∪ V)).card = 5 ∧
    (K \ (V ∪ G)).card + (V \ (K ∪ G)).card + (G \ (K ∪ V)).card = 20 := by
  -- samo X: |X ∖ (Y ∪ Z)| + |X ∩ Y| + |X ∩ Z| = |X| + |X ∩ Y ∩ Z|
  have samo : ∀ X Y Z : Finset α, (X \ (Y ∪ Z)).card + (X ∩ Y).card + (X ∩ Z).card =
      X.card + (X ∩ Y ∩ Z).card := by
    intro X Y Z
    have a := Finset.card_sdiff_add_card_inter X (Y ∪ Z)
    have b := Finset.card_union_add_card_inter (X ∩ Y) (X ∩ Z)
    have e1 : X ∩ (Y ∪ Z) = (X ∩ Y) ∪ (X ∩ Z) := Finset.inter_union_distrib_left X Y Z
    have e2 : (X ∩ Y) ∩ (X ∩ Z) = X ∩ Y ∩ Z := by ext x; simp only [Finset.mem_inter]; tauto
    rw [e1] at a; rw [e2] at b; omega
  have u := moc_unije3 K V G
  have sK := samo K V G
  have sV := samo V K G
  have sG := samo G K V
  rw [Finset.inter_comm V K] at sV
  rw [Finset.inter_comm G K, Finset.inter_comm G V] at sG
  have e : K ∩ G ∩ V = K ∩ V ∩ G := by ext x; simp only [Finset.mem_inter]; tauto
  rw [e] at sG
  refine ⟨by omega, by omega, by omega, by omega, by omega⟩

/-- Predpostavke `primer3` se dajo izpolniti: območja 3 (vse tri), 6, 4, 3 (natanko dve), 9, 6, 5 (natanko ena)
na številih 0–35. -/
example := primer3 (Finset.range 13 ∪ Finset.Ico 16 25) (Finset.range 9 ∪ Finset.Ico 13 16 ∪ Finset.Ico 25 31)
  (Finset.range 3 ∪ Finset.Ico 9 16 ∪ Finset.Ico 31 36) (by decide) (by decide) (by decide) (by decide) (by decide)
  (by decide) (by decide)

/-- Primer 3, korak 2: iz podatkov ankete sledi število dijakov z natanko dvema vrstama: |(K ∩ V) ∖ G| = 9 − 3 = 6,
|(K ∩ G) ∖ V| = 7 − 3 = 4, |(V ∩ G) ∖ K| = 6 − 3 = 3.
trditev: MAT-SS-1/mnozice#primer3-dve
besedilo: »Natanko dve vrsti: klepet in videe brez glasbe $9 - 3 = 6$, klepet in glasbo brez videov $7 - 3 = 4$, videe in glasbo brez klepeta $6 - 3 = 3$.« -/
theorem primer3_dve {α : Type*} [DecidableEq α] (K V G : Finset α) (h : Anketa K V G) :
    (((K ∩ V) \ G).card = 9 - 3 ∧ 9 - 3 = 6) ∧ (((K ∩ G) \ V).card = 7 - 3 ∧ 7 - 3 = 4) ∧
    (((V ∩ G) \ K).card = 6 - 3 ∧ 6 - 3 = 3) := by
  obtain ⟨-, -, -, h1, h2, h3, h4⟩ := h
  have a := Finset.card_sdiff_add_card_inter (K ∩ V) G
  have b := Finset.card_sdiff_add_card_inter (K ∩ G) V
  have c := Finset.card_sdiff_add_card_inter (V ∩ G) K
  have e1 : K ∩ G ∩ V = K ∩ V ∩ G := by ext x; simp only [Finset.mem_inter]; tauto
  have e2 : V ∩ G ∩ K = K ∩ V ∩ G := by ext x; simp only [Finset.mem_inter]; tauto
  rw [e1] at b; rw [e2] at c
  omega
/-- Predpostavka trditve `primer3_dve` se da izpolniti. -/
example := primer3_dve _ _ _ anketa_obstaja

/-- Primer 3, korak 3: od moči kroga odštejemo območja z natanko dvema in s tremi vrstami; ostane natanko ena vrsta:
samo klepet 9, samo videi 6, samo glasba 5.
trditev: MAT-SS-1/mnozice#primer3-ena
besedilo: »Natanko ena vrsta: od vseh v krogu odštejemo že vpisana območja z dvema ali tremi vrstami. Samo klepet $22 - (6 + 4 + 3) = 22 - 13 = 9$, samo videi $18 - (6 + 3 + 3) = 18 - 12 = 6$, samo glasba $15 - (4 + 3 + 3) = 15 - 10 = 5$.« -/
theorem primer3_ena {α : Type*} [DecidableEq α] (K V G : Finset α) (h : Anketa K V G) :
    ((K \ (V ∪ G)).card = K.card - (((K ∩ V) \ G).card + ((K ∩ G) \ V).card + (K ∩ V ∩ G).card) ∧
      (K \ (V ∪ G)).card = 22 - (6 + 4 + 3) ∧ 22 - (6 + 4 + 3) = 22 - 13 ∧ 22 - 13 = 9) ∧
    ((V \ (K ∪ G)).card = V.card - (((K ∩ V) \ G).card + ((V ∩ G) \ K).card + (K ∩ V ∩ G).card) ∧
      (V \ (K ∪ G)).card = 18 - (6 + 3 + 3) ∧ 18 - (6 + 3 + 3) = 18 - 12 ∧ 18 - 12 = 6) ∧
    ((G \ (K ∪ V)).card = G.card - (((K ∩ G) \ V).card + ((V ∩ G) \ K).card + (K ∩ V ∩ G).card) ∧
      (G \ (K ∪ V)).card = 15 - (4 + 3 + 3) ∧ 15 - (4 + 3 + 3) = 15 - 10 ∧ 15 - 10 = 5) := by
  have d := primer3_dve K V G h
  obtain ⟨hK, hV, hG, h1, h2, h3, h4⟩ := h
  have p := primer3 K V G hK hV hG h1 h2 h3 h4
  omega
/-- Predpostavka trditve `primer3_ena` se da izpolniti. -/
example := primer3_ena _ _ _ anketa_obstaja

/-- Primer 3, korak 4: vsi sodelujoči so vsota sedmih območij: samo ena vrsta 9 + 6 + 5, natanko dve 6 + 4 + 3, vse tri 3.
trditev: MAT-SS-1/mnozice#primer3-skupaj
besedilo: »Skupaj: $9 + 6 + 5 + 6 + 4 + 3 + 3 = 36$ dijakov.« -/
theorem primer3_skupaj {α : Type*} [DecidableEq α] (K V G : Finset α) (h : Anketa K V G) :
    (K ∪ V ∪ G).card = (K \ (V ∪ G)).card + (V \ (K ∪ G)).card + (G \ (K ∪ V)).card + ((K ∩ V) \ G).card +
      ((K ∩ G) \ V).card + ((V ∩ G) \ K).card + (K ∩ V ∩ G).card ∧
    (K ∪ V ∪ G).card = 9 + 6 + 5 + 6 + 4 + 3 + 3 ∧ 9 + 6 + 5 + 6 + 4 + 3 + 3 = 36 := by
  have d := primer3_dve K V G h
  obtain ⟨hK, hV, hG, h1, h2, h3, h4⟩ := h
  have p := primer3 K V G hK hV hG h1 h2 h3 h4
  omega
/-- Predpostavka trditve `primer3_skupaj` se da izpolniti. -/
example := primer3_skupaj _ _ _ anketa_obstaja

/-- Primer 3, korak 5: preizkus s formulo za moč unije treh množic.
trditev: MAT-SS-1/mnozice#primer3-preizkus
besedilo: »Preverimo s formulo: $22 + 18 + 15 - 9 - 7 - 6 + 3 = 55 - 22 + 3 = 36$.« -/
theorem primer3_preizkus {α : Type*} [DecidableEq α] (K V G : Finset α) (h : Anketa K V G) :
    ((K ∪ V ∪ G).card : ℤ) = 22 + 18 + 15 - 9 - 7 - 6 + 3 ∧ (22 : ℤ) + 18 + 15 - 9 - 7 - 6 + 3 = 55 - 22 + 3 ∧
    (55 : ℤ) - 22 + 3 = 36 := by
  obtain ⟨hK, hV, hG, h1, h2, h3, h4⟩ := h
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [moc_unije3, hK, hV, hG, h1, h2, h3, h4]; norm_num
/-- Predpostavka trditve `primer3_preizkus` se da izpolniti. -/
example := primer3_preizkus _ _ _ anketa_obstaja

/-- Primer 3, koraki 2–5 in premisli: 9 − 3 = 6, 7 − 3 = 4, 6 − 3 = 3; 22 − (6 + 4 + 3) = 22 − 13 = 9,
18 − (6 + 3 + 3) = 18 − 12 = 6, 15 − (4 + 3 + 3) = 15 − 10 = 5; vsota 36; formula 55 − 22 + 3 = 36; 9 + 6 + 5 = 20.
trditev: MAT-SS-1/mnozice#primer3-racun
besedilo: »Natanko dve vrsti: klepet in videe brez glasbe $9 - 3 = 6$, klepet in glasbo brez videov $7 - 3 = 4$, videe in glasbo brez klepeta $6 - 3 = 3$. 3. Natanko ena vrsta: od vseh v krogu odštejemo že vpisana območja z dvema ali tremi vrstami. Samo klepet $22 - (6 + 4 + 3) = 22 - 13 = 9$, samo videi $18 - (6 + 3 + 3) = 18 - 12 = 6$, samo glasba $15 - (4 + 3 + 3) = 15 - 10 = 5$. 4. Skupaj: $9 + 6 + 5 + 6 + 4 + 3 + 3 = 36$ dijakov. 5. Preverimo s formulo: $22 + 18 + 15 - 9 - 7 - 6 + 3 = 55 - 22 + 3 = 36$.« -/
theorem primer3_racun :
    9 - 3 = 6 ∧ 7 - 3 = 4 ∧ 6 - 3 = 3 ∧
    (22 - (6 + 4 + 3) = 22 - 13 ∧ 22 - 13 = 9) ∧ (18 - (6 + 3 + 3) = 18 - 12 ∧ 18 - 12 = 6) ∧
    (15 - (4 + 3 + 3) = 15 - 10 ∧ 15 - 10 = 5) ∧ 9 + 6 + 5 + 6 + 4 + 3 + 3 = 36 ∧
    ((22 : ℤ) + 18 + 15 - 9 - 7 - 6 + 3 = 55 - 22 + 3 ∧ (55 : ℤ) - 22 + 3 = 36) ∧ 9 + 6 + 5 = 20 := by decide

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 2 je element množice {1, 2, 3}, {2} pa njena podmnožica; splošno je {a} ⊆ A natanko tedaj, ko a ∈ A.
trditev: MAT-SS-1/mnozice#napaka-znaka
besedilo: »Pravilno: za $A = \{1, 2, 3\}$ zapišemo $2 \in A$ in $\{2\} \subseteq A$.« -/
theorem napaka_znaka : 2 ∈ ({1, 2, 3} : Finset ℕ) ∧ ({2} : Finset ℕ) ⊆ {1, 2, 3} ∧
    ∀ (a : ℕ) (A : Finset ℕ), {a} ⊆ A ↔ a ∈ A := ⟨by decide, by decide, fun _ _ => Finset.singleton_subset_iff⟩

/-- Pogoste napake 2: |A| = 20, |B| = 15, |A ∩ B| = 6 ⇒ |A ∪ B| = 29, ne 35.
trditev: MAT-SS-1/mnozice#napaka-dvojno
besedilo: »Pri $|A| = 20$, $|B| = 15$ in $|A \cap B| = 6$ je v uniji $29$ elementov, ne $35$.« -/
theorem napaka_dvojno {α : Type*} [DecidableEq α] (A B : Finset α) (hA : A.card = 20) (hB : B.card = 15)
    (hAB : (A ∩ B).card = 6) : (A ∪ B).card = 29 ∧ (A ∪ B).card ≠ 35 := by
  have := Finset.card_union_add_card_inter A B; omega

/-- Predpostavke `napaka_dvojno` se dajo izpolniti (A = {0, …, 19}, B = {14, …, 28}). -/
example := napaka_dvojno (Finset.range 20) (Finset.Ico 14 29) (by decide) (by decide) (by decide)

/-- Pogoste napake 4: komplement je odvisen od 𝒰: za A = {2, 4} je v {1, 2, 3, 4} komplement {1, 3}, v {1, …, 6}
pa {1, 3, 5, 6}.
trditev: MAT-SS-1/mnozice#komplement-odvisen
besedilo: »Za $A = \{2, 4\}$ je v $\mathcal{U} = \{1, 2, 3, 4\}$ komplement $\{1, 3\}$, v $\mathcal{U} = \{1, \dots, 6\}$ pa $\{1, 3, 5, 6\}$.« -/
theorem komplement_odvisen : ({1, 2, 3, 4} : Finset ℕ) \ {2, 4} = {1, 3} ∧
    Finset.Icc 1 6 \ {2, 4} = {1, 3, 5, 6} := by decide

/-- Pogoste napake 5: ∅ ≠ {0}, |∅| = 0, |{0}| = 1, |{∅}| = 1.
trditev: MAT-SS-1/mnozice#prazna-ni-nic
besedilo: »Pravilno: $|\emptyset| = 0$, $|\{0\}| = 1$ in tudi $|\{\emptyset\}| = 1$.« -/
theorem prazna_ni_nic : (∅ : Finset ℕ) ≠ {0} ∧ (∅ : Finset ℕ).card = 0 ∧ ({0} : Finset ℕ).card = 1 ∧
    ({∅} : Finset (Finset ℕ)).card = 1 := by decide

/-! ## Za maturo -/

/-- Podatki Naloge 1: razred 𝒰 z 28 dijaki, A košarka (17), B odbojka (12), 4 dijaki brez obeh športov. -/
def Razred28 {α : Type*} [DecidableEq α] (U A B : Finset α) : Prop :=
  A ⊆ U ∧ B ⊆ U ∧ U.card = 28 ∧ A.card = 17 ∧ B.card = 12 ∧ (U \ (A ∪ B)).card = 4

/-- Zgled razreda s temi podatki (𝒰 = {0, …, 27}, A = {0, …, 16}, B = {12, …, 23}).
pomozno – konkretne množice za preizkus, da se podatki dajo izpolniti -/
theorem razred28_obstaja : Razred28 (Finset.range 28) (Finset.range 17) (Finset.Ico 12 24) := by
  unfold Razred28; decide

/-- Naloga 1, korak 1: vsaj en šport trenirajo vsi razen 4 dijakov: |A ∪ B| = 28 − 4 = 24.
trditev: MAT-SS-1/mnozice#naloga1-unija
besedilo: »Vsaj en šport trenira $|A \cup B| = 28 - 4 = 24$ dijakov.« -/
theorem naloga1_unija {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred28 U A B) :
    (A ∪ B).card = U.card - (U \ (A ∪ B)).card ∧ (A ∪ B).card = 28 - 4 ∧ 28 - 4 = 24 := by
  obtain ⟨hA, hB, h1, -, -, h4⟩ := h
  have := Finset.card_sdiff_add_card_eq_card (Finset.union_subset hA hB)
  omega
/-- Predpostavka trditve `naloga1_unija` se da izpolniti. -/
example := naloga1_unija _ _ _ razred28_obstaja

/-- Naloga 1, korak 2: iz formule za moč unije sledi |A ∩ B| = |A| + |B| − |A ∪ B|, s podatki 17 + 12 − 24 = 5.
trditev: MAT-SS-1/mnozice#naloga1-presek
besedilo: »Iz $|A \cup B| = |A| + |B| - |A \cap B|$ sledi $|A \cap B| = |A| + |B| - |A \cup B| = 17 + 12 - 24 = 5$.« -/
theorem naloga1_presek {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred28 U A B) :
    (∀ X Y : Finset α, (X ∪ Y).card = X.card + Y.card - (X ∩ Y).card ∧
      (X ∩ Y).card = X.card + Y.card - (X ∪ Y).card) ∧
    (A ∩ B).card = 17 + 12 - 24 ∧ 17 + 12 - 24 = 5 := by
  have u := naloga1_unija U A B h
  obtain ⟨-, -, -, h2, h3, -⟩ := h
  have g : ∀ X Y : Finset α, (X ∪ Y).card = X.card + Y.card - (X ∩ Y).card ∧
      (X ∩ Y).card = X.card + Y.card - (X ∪ Y).card := fun X Y =>
    ⟨(ponovitev_moc_unije X Y).1, (ponovitev_moc_unije X Y).2.2⟩
  have := (g A B).2
  exact ⟨g, by omega, rfl⟩
/-- Predpostavka trditve `naloga1_presek` se da izpolniti. -/
example := naloga1_presek _ _ _ razred28_obstaja

/-- Naloga 1, korak 3: samo košarko trenira |A ∖ B| = |A| − |A ∩ B| = 17 − 5 = 12 dijakov.
trditev: MAT-SS-1/mnozice#naloga1-razlika
besedilo: »Samo košarko trenira $|A \setminus B| = |A| - |A \cap B| = 17 - 5 = 12$ dijakov.« -/
theorem naloga1_razlika {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred28 U A B) :
    (A \ B).card = A.card - (A ∩ B).card ∧ (A \ B).card = 17 - 5 ∧ 17 - 5 = 12 := by
  have p := naloga1_presek U A B h
  obtain ⟨-, -, -, h2, -, -⟩ := h
  have := Finset.card_sdiff_add_card_inter A B
  omega
/-- Predpostavka trditve `naloga1_razlika` se da izpolniti. -/
example := naloga1_razlika _ _ _ razred28_obstaja

/-- Naloga 1: 28 dijakov, 17 košarka, 12 odbojka, 4 nobenega ⇒ |A ∪ B| = 28 − 4 = 24, |A ∩ B| = 17 + 12 − 24 = 5,
samo košarka |A ∖ B| = 17 − 5 = 12.
trditev: MAT-SS-1/mnozice#naloga1
besedilo: »Odgovor: oba športa trenira $5$ dijakov, samo košarko pa $12$ dijakov.« -/
theorem naloga1 {α : Type*} [DecidableEq α] (U A B : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hU : U.card = 28)
    (hAc : A.card = 17) (hBc : B.card = 12) (h0 : (U \ (A ∪ B)).card = 4) :
    (A ∪ B).card = 28 - 4 ∧ 28 - 4 = 24 ∧ (A ∩ B).card = 17 + 12 - 24 ∧ 17 + 12 - 24 = 5 ∧
    (A \ B).card = 17 - 5 ∧ 17 - 5 = 12 := by
  have h1 := Finset.card_sdiff_add_card_eq_card (Finset.union_subset hA hB)
  have h2 := Finset.card_union_add_card_inter A B
  have h3 := Finset.card_sdiff_add_card_inter A B
  omega

/-- Predpostavke `naloga1` se dajo izpolniti (𝒰 = {0, …, 27}, A = {0, …, 16}, B = {12, …, 23}). -/
example := naloga1 (Finset.range 28) (Finset.range 17) (Finset.Ico 12 24) (by decide) (by decide) (by decide)
  (by decide) (by decide) (by decide)

/-- Naloga 2 a): praštevila med 1, …, 15 so natanko 2, 3, 5, 7, 11, 13; 1 ni praštevilo.
trditev: MAT-SS-1/mnozice#naloga2-prastevila
besedilo: »a) Praštevila do $15$ so $A = \{2, 3, 5, 7, 11, 13\}$. Število $1$ ni praštevilo.« -/
theorem naloga2_prastevila :
    (Finset.Icc 1 15).filter Nat.Prime = {2, 3, 5, 7, 11, 13} ∧ ¬ Nat.Prime 1 := by decide

/-- Naloga 2 a): liha števila med 1, …, 15.
trditev: MAT-SS-1/mnozice#naloga2-liha
besedilo: »a) Liha števila do $15$ so $B = \{1, 3, 5, 7, 9, 11, 13, 15\}$.« -/
theorem naloga2_liha :
    (Finset.Icc 1 15).filter (fun n => Odd n) = {1, 3, 5, 7, 9, 11, 13, 15} := by decide

/-- Naloga 2 b): elementi v štirih območjih diagrama: presek, samo A, samo B, zunaj obeh krogov.
trditev: MAT-SS-1/mnozice#naloga2-diagram
besedilo: »b) Diagram: v preseku obeh krogov so $3, 5, 7, 11, 13$; samo v krogu $A$ je $2$; samo v krogu $B$ so $1, 9, 15$; v pravokotniku zunaj obeh krogov so $4, 6, 8, 10, 12, 14$.« -/
theorem naloga2_diagram :
    (Finset.Icc 1 15).filter (fun n => Nat.Prime n ∧ Odd n) = {3, 5, 7, 11, 13} ∧
    (Finset.Icc 1 15).filter (fun n => Nat.Prime n ∧ ¬ Odd n) = {2} ∧
    (Finset.Icc 1 15).filter (fun n => ¬ Nat.Prime n ∧ Odd n) = {1, 9, 15} ∧
    (Finset.Icc 1 15).filter (fun n => ¬ Nat.Prime n ∧ ¬ Odd n) = {4, 6, 8, 10, 12, 14} := by decide

/-- Naloga 2 c): presek množic A in B ter razlika B ∖ A.
trditev: MAT-SS-1/mnozice#naloga2-presek-razlika
besedilo: »c) $A \cap B = \{3, 5, 7, 11, 13\}$ in $B \setminus A = \{1, 9, 15\}$.« -/
theorem naloga2_presek_razlika :
    ({2, 3, 5, 7, 11, 13} : Finset ℕ) ∩ {1, 3, 5, 7, 9, 11, 13, 15} = {3, 5, 7, 11, 13} ∧
    ({1, 3, 5, 7, 9, 11, 13, 15} : Finset ℕ) \ {2, 3, 5, 7, 11, 13} = {1, 9, 15} := by decide

/-- Naloga 2 c): unija, njen komplement v 𝒰 = {1, …, 15} in preizkus moči 6 + 8 − 5 = 9, 15 − 9 = 6.
trditev: MAT-SS-1/mnozice#naloga2-komplement
besedilo: »c) $A \cup B = \{1, 2, 3, 5, 7, 9, 11, 13, 15\}$, zato je $(A \cup B)^c = \{4, 6, 8, 10, 12, 14\}$. Preizkus: $|A \cup B| = 6 + 8 - 5 = 9$ in $15 - 9 = 6$.« -/
theorem naloga2_komplement :
    let U := Finset.Icc 1 15
    let A : Finset ℕ := {2, 3, 5, 7, 11, 13}
    let B : Finset ℕ := {1, 3, 5, 7, 9, 11, 13, 15}
    A ∪ B = {1, 2, 3, 5, 7, 9, 11, 13, 15} ∧ U \ (A ∪ B) = {4, 6, 8, 10, 12, 14} ∧
    A.card = 6 ∧ B.card = 8 ∧ (A ∩ B).card = 5 ∧ (A ∪ B).card = 6 + 8 - 5 ∧ 6 + 8 - 5 = 9 ∧
    (U \ (A ∪ B)).card = 15 - 9 ∧ 15 - 9 = 6 := by decide

/-- Naloga 2 d): praštevilo 2 je sodo, zato je v A in ni v B; A ni podmnožica B.
trditev: MAT-SS-1/mnozice#naloga2-ni-podmnozica
besedilo: »d) Ne velja: $2 \in A$, a $2 \notin B$, ker je $2$ sodo število.« -/
theorem naloga2_ni_podmnozica :
    let A := (Finset.Icc 1 15).filter Nat.Prime
    let B := (Finset.Icc 1 15).filter (fun n => Odd n)
    Even 2 ∧ 2 ∈ A ∧ 2 ∉ B ∧ ¬ A ⊆ B := by decide

/-- Naloga 2: 𝒰 = {1, …, 15}, A praštevila, B liha števila; a) naštevanje, b) območja diagrama, c) presek,
razlika, komplement unije s preizkusom 6 + 8 − 5 = 9, 15 − 9 = 6, d) A ⊄ B (2 ∈ A, 2 ∉ B).
trditev: MAT-SS-1/mnozice#naloga2
besedilo: »Odgovor: $A = \{2, 3, 5, 7, 11, 13\}$, $B = \{1, 3, 5, 7, 9, 11, 13, 15\}$, $A \cap B = \{3, 5, 7, 11, 13\}$, $B \setminus A = \{1, 9, 15\}$, $(A \cup B)^c = \{4, 6, 8, 10, 12, 14\}$; $A$ ni podmnožica množice $B$.« -/
theorem naloga2 :
    let U := Finset.Icc 1 15
    let A := U.filter Nat.Prime
    let B := U.filter (fun n => n % 2 = 1)
    A = {2, 3, 5, 7, 11, 13} ∧ ¬ Nat.Prime 1 ∧ B = {1, 3, 5, 7, 9, 11, 13, 15} ∧
    A \ B = {2} ∧ U \ (A ∪ B) = {4, 6, 8, 10, 12, 14} ∧
    A ∩ B = {3, 5, 7, 11, 13} ∧ B \ A = {1, 9, 15} ∧ A ∪ B = {1, 2, 3, 5, 7, 9, 11, 13, 15} ∧
    (A ∪ B).card = 6 + 8 - 5 ∧ 6 + 8 - 5 = 9 ∧ (U \ (A ∪ B)).card = 15 - 9 ∧ 15 - 9 = 6 ∧
    2 ∈ A ∧ 2 ∉ B ∧ ¬ A ⊆ B := by decide

/-- Naloga 3 b): (Aᶜ ∪ B)ᶜ = (Aᶜ)ᶜ ∩ Bᶜ = A ∩ Bᶜ = A ∖ B.
trditev: MAT-SS-1/mnozice#naloga3b-pravilo
besedilo: »Po De Morganovem pravilu je $(A^c \cup B)^c = (A^c)^c \cap B^c$. Ker je $(A^c)^c = A$, dobimo $A \cap B^c = A \setminus B$.« -/
theorem naloga3b_pravilo {α : Type*} (A B : Set α) : (Aᶜ ∪ B)ᶜ = A \ B := by
  calc (Aᶜ ∪ B)ᶜ = Aᶜᶜ ∩ Bᶜ := Set.compl_union _ _
    _ = A ∩ Bᶜ := by rw [compl_compl]
    _ = A \ B := (Set.sdiff_eq A B).symm

/-- Naloga 3 a): delitelji števila 12, soda števila in števila, manjša od 6, v 𝒰 = {1, …, 12}.
trditev: MAT-SS-1/mnozice#naloga3a-nastejemo
besedilo: »a) Naštejemo: $A = \{1, 2, 3, 4, 6, 12\}$, $B = \{2, 4, 6, 8, 10, 12\}$, $C = \{1, 2, 3, 4, 5\}$.« -/
theorem naloga3a_nastejemo :
    (Finset.Icc 1 12).filter (fun n => n ∣ 12) = {1, 2, 3, 4, 6, 12} ∧
    (Finset.Icc 1 12).filter (fun n => Even n) = {2, 4, 6, 8, 10, 12} ∧
    (Finset.Icc 1 12).filter (fun n => n < 6) = {1, 2, 3, 4, 5} := by decide

/-- Naloga 3 a): najprej unija B ∪ C, nato presek z A.
trditev: MAT-SS-1/mnozice#naloga3a-leva
besedilo: »a) $B \cup C = \{1, 2, 3, 4, 5, 6, 8, 10, 12\}$, zato je $A \cap (B \cup C) = \{1, 2, 3, 4, 6, 12\}$.« -/
theorem naloga3a_leva :
    ({2, 4, 6, 8, 10, 12} : Finset ℕ) ∪ {1, 2, 3, 4, 5} = {1, 2, 3, 4, 5, 6, 8, 10, 12} ∧
    ({1, 2, 3, 4, 6, 12} : Finset ℕ) ∩ ({2, 4, 6, 8, 10, 12} ∪ {1, 2, 3, 4, 5}) = {1, 2, 3, 4, 6, 12} := by decide

/-- Naloga 3 a): preseka A ∩ B, A ∩ C in njuna unija; enakost z levo stranjo velja za vse množice (distributivnost).
trditev: MAT-SS-1/mnozice#naloga3a-desna
besedilo: »a) $A \cap B = \{2, 4, 6, 12\}$ in $A \cap C = \{1, 2, 3, 4\}$, zato je $(A \cap B) \cup (A \cap C) = \{1, 2, 3, 4, 6, 12\}$. Množici sta enaki, kot zahteva distributivnost preseka glede na unijo.« -/
theorem naloga3a_desna :
    let A : Finset ℕ := {1, 2, 3, 4, 6, 12}
    let B : Finset ℕ := {2, 4, 6, 8, 10, 12}
    let C : Finset ℕ := {1, 2, 3, 4, 5}
    A ∩ B = {2, 4, 6, 12} ∧ A ∩ C = {1, 2, 3, 4} ∧ (A ∩ B) ∪ (A ∩ C) = {1, 2, 3, 4, 6, 12} ∧
    A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) ∧ ∀ X Y Z : Finset ℕ, X ∩ (Y ∪ Z) = (X ∩ Y) ∪ (X ∩ Z) :=
  ⟨by decide, by decide, by decide, by decide, Finset.inter_union_distrib_left⟩

/-- Naloga 3 b): iz A odstranimo soda števila; ostaneta liha delitelja 1 in 3.
trditev: MAT-SS-1/mnozice#naloga3b-razlika
besedilo: »b) Iz $A$ odstranimo soda števila in ostane $A \setminus B = \{1, 3\}$.« -/
theorem naloga3b_razlika :
    ({1, 2, 3, 4, 6, 12} : Finset ℕ).filter (fun n => ¬ Even n) = {1, 3} ∧
    ({1, 2, 3, 4, 6, 12} : Finset ℕ) \ {2, 4, 6, 8, 10, 12} = {1, 3} := by decide

/-- Naloga 3 c): množica A ima 6 elementov in natanko 2⁶ = 64 podmnožic.
trditev: MAT-SS-1/mnozice#naloga3c-podmnozice
besedilo: »c) Ker je $|A| = 6$, ima $A$ natanko $2^6 = 64$ podmnožic.« -/
theorem naloga3c_podmnozice : ({1, 2, 3, 4, 6, 12} : Finset ℕ).card = 6 ∧
    ({1, 2, 3, 4, 6, 12} : Finset ℕ).powerset.card = 2 ^ 6 ∧ (2 : ℕ) ^ 6 = 64 := by
  rw [stevilo_podmnozic]; decide

/-- Naloga 3 d): moči množic in presekov.
trditev: MAT-SS-1/mnozice#naloga3d-moci
besedilo: »d) Moči: $|A| = 6$, $|B| = 6$, $|C| = 5$, $|A \cap B| = 4$, $|A \cap C| = 4$, $B \cap C = \{2, 4\}$, torej $|B \cap C| = 2$, in $A \cap B \cap C = \{2, 4\}$, torej $|A \cap B \cap C| = 2$.« -/
theorem naloga3d_moci :
    let A : Finset ℕ := {1, 2, 3, 4, 6, 12}
    let B : Finset ℕ := {2, 4, 6, 8, 10, 12}
    let C : Finset ℕ := {1, 2, 3, 4, 5}
    A.card = 6 ∧ B.card = 6 ∧ C.card = 5 ∧ (A ∩ B).card = 4 ∧ (A ∩ C).card = 4 ∧ B ∩ C = {2, 4} ∧
    (B ∩ C).card = 2 ∧ A ∩ B ∩ C = {2, 4} ∧ (A ∩ B ∩ C).card = 2 := by decide

/-- Naloga 3 d): moč unije treh množic po formuli je 9; zunaj unije so le 7, 9 in 11, zato 12 − 3 = 9.
trditev: MAT-SS-1/mnozice#naloga3d-unija
besedilo: »d) $|A \cup B \cup C| = 6 + 6 + 5 - 4 - 4 - 2 + 2 = 9$. Preizkus: zunaj unije so le števila $7$, $9$ in $11$, in res je $12 - 3 = 9$.« -/
theorem naloga3d_unija :
    let A : Finset ℕ := {1, 2, 3, 4, 6, 12}
    let B : Finset ℕ := {2, 4, 6, 8, 10, 12}
    let C : Finset ℕ := {1, 2, 3, 4, 5}
    (A ∪ B ∪ C).card = A.card + B.card + C.card - (A ∩ B).card - (A ∩ C).card - (B ∩ C).card + (A ∩ B ∩ C).card ∧
    (A ∪ B ∪ C).card = 6 + 6 + 5 - 4 - 4 - 2 + 2 ∧ 6 + 6 + 5 - 4 - 4 - 2 + 2 = 9 ∧
    Finset.Icc 1 12 \ (A ∪ B ∪ C) = {7, 9, 11} ∧ (A ∪ B ∪ C).card = 12 - 3 ∧ 12 - 3 = 9 := by decide

/-- Naloga 3: 𝒰 = {1, …, 12}, A delitelji 12, B soda, C < 6; a) A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) =
{1, 2, 3, 4, 6, 12}; b) 𝒰 ∖ ((𝒰 ∖ A) ∪ B) = A ∖ B = {1, 3}; c) 2⁶ = 64 podmnožic, 2⁵ = 32 z elementom 12;
d) moči in |A ∪ B ∪ C| = 6 + 6 + 5 − 4 − 4 − 2 + 2 = 9, zunaj so 7, 9, 11, 12 − 3 = 9.
trditev: MAT-SS-1/mnozice#naloga3
besedilo: »Odgovor: $A \cap (B \cup C) = (A \cap B) \cup (A \cap C) = \{1, 2, 3, 4, 6, 12\}$ (distributivnost); $(A^c \cup B)^c = A \setminus B = \{1, 3\}$; $A$ ima $64$ podmnožic, $32$ izmed njih vsebuje število $12$; $|A \cup B \cup C| = 9$.« -/
theorem naloga3 :
    let U := Finset.Icc 1 12
    let A := U.filter (fun n => n ∣ 12)
    let B := U.filter (fun n => 2 ∣ n)
    let C := U.filter (fun n => n < 6)
    A = {1, 2, 3, 4, 6, 12} ∧ B = {2, 4, 6, 8, 10, 12} ∧ C = {1, 2, 3, 4, 5} ∧
    B ∪ C = {1, 2, 3, 4, 5, 6, 8, 10, 12} ∧ A ∩ (B ∪ C) = {1, 2, 3, 4, 6, 12} ∧
    A ∩ B = {2, 4, 6, 12} ∧ A ∩ C = {1, 2, 3, 4} ∧ (A ∩ B) ∪ (A ∩ C) = {1, 2, 3, 4, 6, 12} ∧
    U \ ((U \ A) ∪ B) = A \ B ∧ A \ B = {1, 3} ∧
    A.card = 6 ∧ A.powerset.card = 2 ^ 6 ∧ (2 : ℕ) ^ 6 = 64 ∧
    (A.powerset.filter (fun S => 12 ∈ S)).card = ({1, 2, 3, 4, 6} : Finset ℕ).powerset.card ∧
    ({1, 2, 3, 4, 6} : Finset ℕ).powerset.card = 2 ^ 5 ∧ (2 : ℕ) ^ 5 = 32 ∧
    B.card = 6 ∧ C.card = 5 ∧ (A ∩ B).card = 4 ∧ (A ∩ C).card = 4 ∧ B ∩ C = {2, 4} ∧ (B ∩ C).card = 2 ∧
    A ∩ B ∩ C = {2, 4} ∧ (A ∩ B ∩ C).card = 2 ∧
    (A ∪ B ∪ C).card = 6 + 6 + 5 - 4 - 4 - 2 + 2 ∧ 6 + 6 + 5 - 4 - 4 - 2 + 2 = 9 ∧
    U \ (A ∪ B ∪ C) = {7, 9, 11} ∧ 12 - 3 = 9 := by decide

/-- Naloga 3 c): podmnožice, ki vsebujejo 12, dobimo tako, da podmnožici {1, 2, 3, 4, 6} dodamo 12 (ta prireditev
je bijektivna).
trditev: MAT-SS-1/mnozice#naloga3c-bijekcija
besedilo: »Vsako podmnožico, ki vsebuje $12$, dobimo tako, da eni od podmnožic množice $\{1, 2, 3, 4, 6\}$ dodamo število $12$.« -/
theorem naloga3c_bijekcija :
    (({1, 2, 3, 4, 6, 12} : Finset ℕ).powerset.filter (fun S => 12 ∈ S)) =
      ({1, 2, 3, 4, 6} : Finset ℕ).powerset.image (insert 12) ∧
    Set.InjOn (insert 12) (({1, 2, 3, 4, 6} : Finset ℕ).powerset : Set (Finset ℕ)) := by
  refine ⟨by decide, ?_⟩
  intro S hS T hT h
  simp only [Finset.coe_powerset, Set.mem_preimage, Set.mem_powerset_iff, Finset.coe_subset] at hS hT
  have h12S : (12 : ℕ) ∉ S := fun h => by simpa using hS h
  have h12T : (12 : ℕ) ∉ T := fun h => by simpa using hT h
  rw [← Finset.erase_insert h12S, ← Finset.erase_insert h12T]; exact congrArg (·.erase 12) h

/-! ## Preveri se -/

/-- Preveri se 1: množica elementov, ki so v A in niso v B, je razlika A ∖ B = A ∩ Bᶜ.
trditev: MAT-SS-1/mnozice#kviz1-razlika
besedilo: »Osenčeni so elementi, ki so v $A$, niso pa v $B$. To je razlika $A \setminus B = A \cap B^c$.« -/
theorem kviz1_razlika {α : Type*} (A B : Set α) : {x | x ∈ A ∧ x ∉ B} = A \ B ∧ A \ B = A ∩ Bᶜ :=
  ⟨rfl, Set.sdiff_eq A B⟩

/-- Podatki vprašanja 2: razred 𝒰 s 30 dijaki, A s kolesom (25), B s smučmi (20). -/
def Razred30 {α : Type*} [DecidableEq α] (U A B : Finset α) : Prop :=
  A ⊆ U ∧ B ⊆ U ∧ U.card = 30 ∧ A.card = 25 ∧ B.card = 20

/-- Zgled razreda s temi podatki (𝒰 = {0, …, 29}, A = {0, …, 24}, B = {10, …, 29}).
pomozno – konkretne množice za preizkus, da se podatki dajo izpolniti -/
theorem razred30_obstaja : Razred30 (Finset.range 30) (Finset.range 25) (Finset.Ico 10 30) := by
  unfold Razred30; decide

/-- Preveri se 2: 30 dijakov, 25 s kolesom, 20 s smučmi ⇒ oboje ima najmanj 25 + 20 − 30 = 15.
trditev: MAT-SS-1/mnozice#kviz2
besedilo: »V uniji je največ $30$ dijakov, zato je $|A \cap B| = |A| + |B| - |A \cup B| \ge 25 + 20 - 30 = 15$.« -/
theorem kviz2 {α : Type*} [DecidableEq α] (U A B : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hU : U.card = 30)
    (hAc : A.card = 25) (hBc : B.card = 20) : 25 + 20 - 30 ≤ (A ∩ B).card ∧ 25 + 20 - 30 = 15 := by
  have h1 := Finset.card_le_card (Finset.union_subset hA hB)
  have h2 := Finset.card_union_add_card_inter A B
  omega

/-- Preveri se 2: najmanj 15 se res doseže (𝒰 = {0, …, 29}, A = {0, …, 24}, B = {10, …, 29}); to je tudi primer
za predpostavke `kviz2`. -/
example := kviz2 (Finset.range 30) (Finset.range 25) (Finset.Ico 10 30) (by decide) (by decide) (by decide)
  (by decide) (by decide)
example : (Finset.range 25 ∩ Finset.Ico 10 30).card = 15 := by decide

/-- Preveri se 2, napačna pot 0: disjunktni podmnožici razreda imata skupaj največ |𝒰| elementov; ker je 25 + 20 = 45 > 30,
se množici prekrivata.
trditev: MAT-SS-1/mnozice#kviz2-disjunktni
besedilo: »Množici bi bili lahko disjunktni le, če bi bilo $25 + 20$ največ $30$. Ker je $45 > 30$, se morata prekrivati.« -/
theorem kviz2_disjunktni {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred30 U A B) :
    (∀ X Y : Finset α, X ⊆ U → Y ⊆ U → Disjoint X Y → X.card + Y.card ≤ U.card) ∧ 25 + 20 = 45 ∧ 45 > 30 ∧ (A ∩ B).Nonempty := by
  obtain ⟨hA, hB, h1, h2, h3⟩ := h
  have d : ∀ X Y : Finset α, X ⊆ U → Y ⊆ U → Disjoint X Y → X.card + Y.card ≤ U.card := fun X Y hX hY d => by
    rw [← Finset.card_union_of_disjoint d]; exact Finset.card_le_card (Finset.union_subset hX hY)
  refine ⟨d, rfl, by norm_num, ?_⟩
  rw [Finset.nonempty_iff_ne_empty]
  intro e
  have := d A B hA hB (Finset.disjoint_iff_inter_eq_empty.2 e)
  omega
/-- Predpostavke trditve `kviz2_disjunktni` se dajo izpolniti (podatki razreda; disjunktni množici {0} in {1}). -/
example := (kviz2_disjunktni _ _ _ razred30_obstaja).1 {0} {1} (by decide) (by decide) (by decide)

/-- Preveri se 2, napačna pot 20: oboje ima največ 20 dijakov, 20 pa natanko tedaj, ko ima vsak s smučmi tudi kolo;
tak razred obstaja, zato je 20 res največ.
trditev: MAT-SS-1/mnozice#kviz2-najvec
besedilo: »To je največ, kolikor jih lahko ima oboje: tedaj ima vsak s smučmi tudi kolo.« -/
theorem kviz2_najvec {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred30 U A B) :
    (A ∩ B).card ≤ 20 ∧ ((A ∩ B).card = 20 ↔ B ⊆ A) ∧
    ∃ V C D : Finset ℕ, Razred30 V C D ∧ (C ∩ D).card = 20 := by
  obtain ⟨-, -, -, -, h3⟩ := h
  have l := Finset.card_le_card (Finset.inter_subset_right : A ∩ B ⊆ B)
  refine ⟨h3 ▸ l, ⟨fun e => ?_, fun s => by rw [Finset.inter_eq_right.2 s, h3]⟩,
    Finset.range 30, Finset.range 25, Finset.range 20, by unfold Razred30; decide⟩
  exact Finset.inter_eq_right.1 (Finset.eq_of_subset_of_card_le Finset.inter_subset_right (by omega))
/-- Predpostavka trditve `kviz2_najvec` se da izpolniti. -/
example := kviz2_najvec _ _ _ razred30_obstaja

/-- Preveri se 2, napačna pot 45: |A| + |B| = 45 šteje presek dvakrat; v razredu je le 30 dijakov, zato presek ni 45.
trditev: MAT-SS-1/mnozice#kviz2-vsota
besedilo: »To je $|A| + |B|$, ki presek šteje dvakrat. V razredu sploh ni $45$ dijakov.« -/
theorem kviz2_vsota {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Razred30 U A B) :
    A.card + B.card = 45 ∧ A.card + B.card = (A \ B).card + (B \ A).card + 2 * (A ∩ B).card ∧ U.card < 45 ∧
    (A ∩ B).card ≠ 45 := by
  have m := (kviz2_najvec U A B h).1
  obtain ⟨-, -, h1, h2, h3⟩ := h
  exact ⟨by omega, (presek_dvakrat A B).1, by omega, by omega⟩
/-- Predpostavka trditve `kviz2_vsota` se da izpolniti. -/
example := kviz2_vsota _ _ _ razred30_obstaja

/-- Preveri se 3: element preseka prispeva k vsoti |A| + |B| dva, vsak drug element unije ena; ko presek enkrat odštejemo,
je vsak element unije štet enkrat.
trditev: MAT-SS-1/mnozice#kviz3-dvakrat
besedilo: »Vsak element preseka je v $A$ in v $B$, zato ga vsota $|A| + |B|$ prešteje dvakrat. Enkrat ga odštejemo.« -/
theorem kviz3_dvakrat {α : Type*} [DecidableEq α] (A B : Finset α) :
    A.card + B.card = ∑ x ∈ A ∪ B, (if x ∈ A ∩ B then 2 else 1) ∧
    A.card + B.card - (A ∩ B).card = (A ∪ B).card := by
  have p := presek_dvakrat A B
  refine ⟨?_, by omega⟩
  have e : ∀ x ∈ A ∪ B, (if x ∈ A ∩ B then 2 else 1) = 1 + (if x ∈ A ∩ B then 1 else 0) := by
    intro x _; split_ifs <;> rfl
  rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_const, ← Finset.sum_filter, Finset.sum_const,
    Finset.filter_mem_eq_inter, Finset.inter_eq_right.2 (Finset.inter_subset_union : A ∩ B ⊆ A ∪ B)]
  simp only [smul_eq_mul, mul_one]; omega

/-- Preveri se 4: A = {1, 2, 3}; A ∪ B = {1, …, 5} in A ∩ B = {3} velja natanko za B = {3, 4, 5}.
trditev: MAT-SS-1/mnozice#kviz4
besedilo: »$B$ mora vsebovati $4$ in $5$ (zaradi unije) in $3$ (zaradi preseka), ne sme pa vsebovati $1$ in $2$. Torej $B = \{3, 4, 5\}$.« -/
theorem kviz4 (B : Finset ℕ) : (({1, 2, 3} : Finset ℕ) ∪ B = {1, 2, 3, 4, 5} ∧ ({1, 2, 3} : Finset ℕ) ∩ B = {3}) ↔
    B = {3, 4, 5} := by
  constructor
  · rintro ⟨hu, hi⟩
    ext x
    have h1 := Finset.ext_iff.mp hu x
    have h2 := Finset.ext_iff.mp hi x
    simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton] at h1 h2 ⊢
    by_cases hx : x ∈ B <;> simp [hx] at h1 h2 ⊢ <;> omega
  · rintro rfl; decide

/-- Preveri se 4, napačna pot {4, 5}: unija je prava, presek pa prazen in ne {3}.
trditev: MAT-SS-1/mnozice#kviz4-pot-45
besedilo: »Potem bi bil presek $A \cap B = \emptyset$. Število $3$ mora biti tudi v $B$.« -/
theorem kviz4_pot_45 : ({1, 2, 3} : Finset ℕ) ∪ {4, 5} = {1, 2, 3, 4, 5} ∧ ({1, 2, 3} : Finset ℕ) ∩ {4, 5} = ∅ ∧
    ({1, 2, 3} : Finset ℕ) ∩ {4, 5} ≠ {3} ∧ ∀ B : Finset ℕ, {1, 2, 3} ∩ B = {3} → 3 ∈ B := by
  refine ⟨by decide, by decide, by decide, fun B h => ?_⟩
  have : (3 : ℕ) ∈ ({1, 2, 3} : Finset ℕ) ∩ B := by rw [h]; simp
  exact (Finset.mem_inter.1 this).2
/-- Predpostavka trditve `kviz4_pot_45` se da izpolniti (B = {3, 4, 5}). -/
example := kviz4_pot_45.2.2.2 {3, 4, 5} (by decide)

/-- Preveri se 4, napačna pot {1, 2, 3, 4, 5}: unija je prava, presek pa cela množica A = {1, 2, 3} in ne {3}.
trditev: MAT-SS-1/mnozice#kviz4-pot-vse
besedilo: »Unija bi bila prava, presek pa bi bil cela množica $A = \{1, 2, 3\}$.« -/
theorem kviz4_pot_vse : ({1, 2, 3} : Finset ℕ) ∪ {1, 2, 3, 4, 5} = {1, 2, 3, 4, 5} ∧
    ({1, 2, 3} : Finset ℕ) ∩ {1, 2, 3, 4, 5} = {1, 2, 3} ∧ ({1, 2, 3} : Finset ℕ) ≠ {3} := by decide

/-- Preveri se 4, napačna pot {3}: presek je pravi, unija pa le {1, 2, 3}.
trditev: MAT-SS-1/mnozice#kviz4-pot-3
besedilo: »Presek bi bil pravi, unija pa le $\{1, 2, 3\}$, brez $4$ in $5$.« -/
theorem kviz4_pot_3 : ({1, 2, 3} : Finset ℕ) ∩ {3} = {3} ∧ ({1, 2, 3} : Finset ℕ) ∪ {3} = {1, 2, 3} ∧
    4 ∉ ({1, 2, 3} : Finset ℕ) ∪ {3} ∧ 5 ∉ ({1, 2, 3} : Finset ℕ) ∪ {3} := by decide

/-- Podatki vprašanja 5: galerija 𝒰 s 120 fotografijami, A priljubljene (45), B z lokacijo (30), oboje 12. -/
def Galerija {α : Type*} [DecidableEq α] (U A B : Finset α) : Prop :=
  A ⊆ U ∧ B ⊆ U ∧ U.card = 120 ∧ A.card = 45 ∧ B.card = 30 ∧ (A ∩ B).card = 12

/-- Zgled galerije s temi podatki (𝒰 = {0, …, 119}, A = {0, …, 44}, B = {33, …, 62}).
pomozno – konkretne množice za preizkus, da se podatki dajo izpolniti -/
theorem galerija_obstaja : Galerija (Finset.range 120) (Finset.range 45) (Finset.Ico 33 63) := by
  unfold Galerija; decide

/-- Preveri se 5: 120 fotografij, 45 priljubljenih, 30 z lokacijo, 12 oboje ⇒ unija 45 + 30 − 12 = 63, brez obeh
oznak 120 − 63 = 57.
trditev: MAT-SS-1/mnozice#kviz5
besedilo: »Unija: $45 + 30 - 12 = 63$. Komplement v $\mathcal{U}$ s $120$ fotografijami: $120 - 63 = 57$.« -/
theorem kviz5 {α : Type*} [DecidableEq α] (U A B : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hU : U.card = 120)
    (hAc : A.card = 45) (hBc : B.card = 30) (hAB : (A ∩ B).card = 12) :
    (A ∪ B).card = 45 + 30 - 12 ∧ 45 + 30 - 12 = 63 ∧ (U \ (A ∪ B)).card = 120 - 63 ∧ 120 - 63 = 57 := by
  have h1 := Finset.card_sdiff_add_card_eq_card (Finset.union_subset hA hB)
  have h2 := Finset.card_union_add_card_inter A B
  omega

/-- Predpostavke `kviz5` se dajo izpolniti (𝒰 = {0, …, 119}, A = {0, …, 44}, B = {33, …, 62}). -/
example := kviz5 (Finset.range 120) (Finset.range 45) (Finset.Ico 33 63) (by decide) (by decide) (by decide)
  (by decide) (by decide) (by decide)

/-- Preveri se 5, napačna pot 45: 120 − 45 − 30 = 45 je za 12 premalo, ker so fotografije z obema oznakama odštete dvakrat;
brez oznak jih je 57.
trditev: MAT-SS-1/mnozice#kviz5-dvakrat
besedilo: »Izračunal si $120 - 45 - 30$ in fotografije z obema oznakama odštel dvakrat.« -/
theorem kviz5_dvakrat {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Galerija U A B) :
    U.card - A.card - B.card = 120 - 45 - 30 ∧ 120 - 45 - 30 = 45 ∧
    (U \ (A ∪ B)).card = (U.card - A.card - B.card) + (A ∩ B).card ∧ (U \ (A ∪ B)).card ≠ 45 := by
  obtain ⟨hA, hB, h1, h2, h3, h4⟩ := h
  have p := kviz5 U A B hA hB h1 h2 h3 h4
  omega
/-- Predpostavka trditve `kviz5_dvakrat` se da izpolniti. -/
example := kviz5_dvakrat _ _ _ galerija_obstaja

/-- Preveri se 5, napačna pot 63: 63 fotografij ima vsaj eno oznako (unija); iskani komplement jih ima 57.
trditev: MAT-SS-1/mnozice#kviz5-unija
besedilo: »To je število fotografij z vsaj eno oznako, torej unija. Vprašanje sprašuje po njenem komplementu.« -/
theorem kviz5_unija {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Galerija U A B) :
    (A ∪ B).card = 63 ∧ (U \ (A ∪ B)).card = U.card - 63 ∧ (U \ (A ∪ B)).card ≠ 63 := by
  obtain ⟨hA, hB, h1, h2, h3, h4⟩ := h
  have p := kviz5 U A B hA hB h1 h2 h3 h4
  omega
/-- Predpostavka trditve `kviz5_unija` se da izpolniti. -/
example := kviz5_unija _ _ _ galerija_obstaja

/-- Preveri se 5, napačna pot 75: 75 fotografij ni priljubljenih, med njimi jih ima 18 lokacijo (30 − 12), zato 75 ni
odgovor.
trditev: MAT-SS-1/mnozice#kviz5-nepriljubljene
besedilo: »To so fotografije, ki niso priljubljene. Med njimi jih ima nekaj lokacijo.« -/
theorem kviz5_nepriljubljene {α : Type*} [DecidableEq α] (U A B : Finset α) (h : Galerija U A B) :
    (U \ A).card = 75 ∧ B \ A ⊆ U \ A ∧ (B \ A).card = 18 ∧ (U \ (A ∪ B)).card ≠ 75 := by
  obtain ⟨hA, hB, h1, h2, h3, h4⟩ := h
  have p := kviz5 U A B hA hB h1 h2 h3 h4
  have a := Finset.card_sdiff_add_card_eq_card hA
  have b := Finset.card_sdiff_add_card_inter B A
  rw [Finset.inter_comm] at b
  exact ⟨by omega, Finset.sdiff_subset_sdiff hB le_rfl, by omega, by omega⟩
/-- Predpostavka trditve `kviz5_nepriljubljene` se da izpolniti. -/
example := kviz5_nepriljubljene _ _ _ galerija_obstaja

/-- RACUN: vse vrstice bloka.
pomozno – računi iz bloka RACUN, ki ga učenec ne vidi -/
theorem racun : 28 - 4 = 24 ∧ 17 + 12 - 24 = 5 ∧ 17 - 5 = 12 ∧ 6 + 8 - 5 = 9 ∧ 15 - 9 = 6 ∧ 2 ^ 6 = 64 ∧
    2 ^ 5 = 32 ∧ 6 + 6 + 5 - 4 - 4 - 2 + 2 = 9 ∧ 12 - 3 = 9 ∧ 2 + 3 = 5 ∧ 25 + 20 - 30 = 15 ∧
    120 - (45 + 30 - 12) = 57 := by decide

end Evklid.Lekcije.MAT_SS_1.Mnozice
