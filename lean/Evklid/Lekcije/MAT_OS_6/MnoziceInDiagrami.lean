/-
vir: content/lessons/MAT-OS-6/mnozice-in-diagrami.md
sha256: cf680b04c46a54d7e3150ceaaec08e0099718a747f79220cff33e7c4f199838f
Model: množici A in B sta končni množici (`Finset α`) predmetov iz pravokotnika α (vsi predmeti, o katerih govorimo;
`Fintype α`, kadar štejemo tudi zunaj krogov); samo A je `A \ B`, samo B `B \ A`, zunaj obeh krogov `(A ∪ B)ᶜ`, število
elementov je moč množice `#A`. Carrollov diagram za lastnosti p in q je razvrstitev po paru odgovorov (da/ne, da/ne) v
`Bool × Bool`. Kraji so elementi naštetih tipov; besedilne naloge veljajo za poljubni množici z danimi močmi.
Ni v Leanu: zgodbe in risanje (pravokotnik, krogi, barve), simulacija kot program (dokazan je njen presek in unija med
števili od 1 do 20), analogija s svetilkama in razvrščanje na ekskurziji (isto kot presek in unija), opis oznak in
spominska pomoč za znaka ∩ in ∪, nasveti; kraji ob morju z železnico (zemljepisni podatki); vprašanja in ponujeni
odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.MnoziceInDiagrami

open Finset

/-- Kraji iz razlage in Primera 2. -/
inductive Kraj | Piran | Koper | Bled | Postojna | Ptuj | Celje | Kranj deriving DecidableEq

instance : Fintype Kraj :=
  ⟨{.Piran, .Koper, .Bled, .Postojna, .Ptuj, .Celje, .Kranj}, fun x => by cases x <;> decide⟩

/-- Kraji iz Primera 1. -/
inductive Vas | Lipa | Breg | Vrh | Log | Gaj deriving DecidableEq

instance : Fintype Vas := ⟨{.Lipa, .Breg, .Vrh, .Log, .Gaj}, fun x => by cases x <;> decide⟩

/-- Primer 1: ali ima kraj grad. -/
def grad : Vas → Bool
  | .Lipa | .Breg | .Gaj => true
  | .Vrh | .Log => false

/-- Primer 1: ali ima kraj kopališče. -/
def kopalisce : Vas → Bool
  | .Lipa | .Vrh | .Gaj => true
  | .Breg | .Log => false

/-- Primer 1: polje Carrollovega diagrama z odgovoroma g (grad) in k (kopališče). -/
def polje (g k : Bool) : Finset Vas := univ.filter fun v => grad v = g ∧ kopalisce v = k

/-- Primer 2: kraji, ki jih je obiskala Ana. -/
def ana : Finset Kraj := {.Piran, .Koper, .Bled, .Postojna}

/-- Primer 2: kraji, ki jih je obiskal Bor. -/
def bor : Finset Kraj := {.Bled, .Postojna, .Ptuj}

/-- Štiri področja Euler-Vennovega diagrama: presek, samo A, samo B, zunaj obeh krogov. -/
def podrocje {α : Type*} (A B : Set α) : Fin 4 → Set α := ![A ∩ B, A \ B, B \ A, (A ∪ B)ᶜ]

/-- Pomožno: štetje po področjih za dve množici.
pomozno -/
theorem stetje {α : Type*} [DecidableEq α] (A B : Finset α) :
    #(A ∪ B) + #(A ∩ B) = #A + #B ∧ #(A \ B) + #(A ∩ B) = #A ∧ #(B \ A) + #(A ∩ B) = #B := by
  refine ⟨card_union_add_card_inter A B, card_sdiff_add_card_inter A B, ?_⟩
  rw [inter_comm A B]; exact card_sdiff_add_card_inter B A

/-- Pomožno: število elementov v uniji in zunaj nje da vse.
pomozno -/
theorem stetje_zunaj {α : Type*} [DecidableEq α] [Fintype α] (A B : Finset α) :
    #(A ∪ B) + #(A ∪ B)ᶜ = Fintype.card α := card_add_card_compl _

/-! ## Zakaj se tega učimo -/

/-- Uvod: izletnikov v Piranu je 12, v jami 9, skupaj različnih 16: vsota 12 + 9 = 21 ni število izletnikov.
trditev: MAT-OS-6/mnozice-in-diagrami#uvod-vsota
besedilo: »Kako je to mogoče? Saj je $12 + 9 = 21$, ne $16$!« -/
theorem uvod_vsota {α : Type*} [DecidableEq α] (P J : Finset α) (hP : #P = 12) (hJ : #J = 9) (hU : #(P ∪ J) = 16) :
    #P + #J = 12 + 9 ∧ 12 + 9 = 21 ∧ #P + #J ≠ #(P ∪ J) := by omega

example := uvod_vsota (range 12) (Ico 7 16) (by decide) (by decide) (by decide)

/-- Uvod: vsota šteje izletnike iz preseka dvakrat (enkrat pri Piranu, enkrat pri jami); takih je 21 − 16 = 5.
trditev: MAT-OS-6/mnozice-in-diagrami#uvod-presek
besedilo: »Nekateri izletniki so bili **na obeh** krajih, zato jih je vodnik štel dvakrat: enkrat pri Piranu in enkrat pri jami. Takih je $21 - 16 = 5$.« -/
theorem uvod_presek {α : Type*} [DecidableEq α] (P J : Finset α) (hP : #P = 12) (hJ : #J = 9) (hU : #(P ∪ J) = 16) :
    #P + #J = #(P \ J) + #(J \ P) + 2 * #(P ∩ J) ∧ #(P ∩ J) = 21 - 16 ∧ 21 - 16 = 5 := by
  have := stetje P J
  omega

example := uvod_presek (range 12) (Ico 7 16) (by decide) (by decide) (by decide)

/-! ## Razlaga -/

/-- Razlaga: dva kroga razdelita pravokotnik na štiri področja, vsak predmet je v natanko enem.
trditev: MAT-OS-6/mnozice-in-diagrami#natanko-enkrat
besedilo: »Vsak element napišeš **natanko enkrat**, v tisto področje, kamor sodi.« -/
theorem natanko_enkrat {α : Type*} (A B : Set α) (x : α) : ∃! i, x ∈ podrocje A B i := by
  by_cases hA : x ∈ A <;> by_cases hB : x ∈ B
  · exact ⟨0, by simp [podrocje, hA, hB], fun i hi => by fin_cases i <;> simp_all [podrocje]⟩
  · exact ⟨1, by simp [podrocje, hA, hB], fun i hi => by fin_cases i <;> simp_all [podrocje]⟩
  · exact ⟨2, by simp [podrocje, hA, hB], fun i hi => by fin_cases i <;> simp_all [podrocje]⟩
  · exact ⟨3, by simp [podrocje, hA, hB], fun i hi => by fin_cases i <;> simp_all [podrocje]⟩

/-- Razlaga: kraj, ki sta ga obiskala oba, je v prekrivanju in ne v delih »samo A«, »samo B« ali zunaj.
trditev: MAT-OS-6/mnozice-in-diagrami#oba-v-prekrivanje
besedilo: »Kraj, ki sta ga obiskala oba, gre v prekrivanje, ne v vsak krog posebej.« -/
theorem oba_v_prekrivanje {α : Type*} (A B : Set α) (x : α) (hA : x ∈ A) (hB : x ∈ B) :
    x ∈ A ∩ B ∧ x ∉ A \ B ∧ x ∉ B \ A ∧ x ∉ (A ∪ B)ᶜ := by
  simp [hA, hB]

example := oba_v_prekrivanje {n : ℕ | n < 5} {n : ℕ | 2 < n} 3 (by simp) (by simp)

/-- Razlaga (premisli): Ana je bila v Kopru, Bor ne; Bor je bil v Kranju, Ana ne; v Celju ni bil nihče.
trditev: MAT-OS-6/mnozice-in-diagrami#tri-podrocja
besedilo: »Koper v levi del (samo $A$), Kranj v desni del (samo $B$), Celje pa v pravokotnik zunaj obeh krogov.« -/
theorem tri_podrocja (A B : Finset Kraj) (h1 : .Koper ∈ A ∧ .Koper ∉ B) (h2 : .Kranj ∈ B ∧ .Kranj ∉ A)
    (h3 : .Celje ∉ A ∧ .Celje ∉ B) : .Koper ∈ A \ B ∧ .Kranj ∈ B \ A ∧ .Celje ∈ (A ∪ B)ᶜ := by
  simp [h1, h2, h3]

example := tri_podrocja {.Koper} {.Kranj} (by decide) (by decide) (by decide)

/-- Razlaga: presek so elementi v A in v B, unija elementi v A ali v B (ali v obeh), presek je del unije.
trditev: MAT-OS-6/mnozice-in-diagrami#presek-in-unija
besedilo: »V njem so elementi, ki so v $A$ **in** v $B$ hkrati. Ves prostor, ki ga pokrivata kroga skupaj, je **unija**. V njej so elementi, ki so v $A$ **ali** v $B$ (ali v obeh). Presek je vedno del unije.« -/
theorem presek_in_unija {α : Type*} (A B : Set α) :
    (∀ x, x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ (∀ x, x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B) ∧ A ∩ B ⊆ A ∪ B :=
  ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ h => Or.inl h.1⟩

/-- Razlaga (Carrollov diagram): vsak kraj pade v natanko eno polje (p: ob morju, q: ima železnico); polje da-da je
presek, prva vrstica (q) in prvi stolpec (p) skupaj sta unija.
trditev: MAT-OS-6/mnozice-in-diagrami#carroll
besedilo: »Vsak kraj pade v **natanko eno** polje, ker na obe vprašanji odgovoriš z da ali ne. Polje levo zgoraj je presek lastnosti »ob morju« in »ima železnico«. Prva vrstica in prvi stolpec skupaj sta njuna unija.« -/
theorem carroll {α : Type*} (p q : α → Prop) :
    (∀ x, ∃! o : Bool × Bool, (q x ↔ o.1 = true) ∧ (p x ↔ o.2 = true)) ∧
      {x | q x ∧ p x} = {x | p x} ∩ {x | q x} ∧
      ({x | q x ∧ p x} ∪ {x | q x ∧ ¬ p x}) ∪ ({x | q x ∧ p x} ∪ {x | ¬ q x ∧ p x}) = {x | p x} ∪ {x | q x} := by
  classical
  refine ⟨fun x => ⟨(decide (q x), decide (p x)), by simp, ?_⟩, ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨h1, h2⟩
    ext <;> simp_all
  · ext x; simp [and_comm]
  · ext x; simp only [Set.mem_union, Set.mem_ofPred_eq]; tauto

/-- Razlaga (premisli): odgovora na dve vprašanji sestavita 4 kombinacije da-da, da-ne, ne-da, ne-ne; področja
Vennovega diagrama so iste 4 skupine.
trditev: MAT-OS-6/mnozice-in-diagrami#stiri-kombinacije
besedilo: »Ker so pri dveh lastnostih možne $4$ kombinacije odgovorov: da-da, da-ne, ne-da in ne-ne. Oba diagrama prikažeta iste $4$ skupine« -/
theorem stiri_kombinacije : Fintype.card (Bool × Bool) = 4 ∧
    (univ : Finset (Bool × Bool)) = {(true, true), (true, false), (false, true), (false, false)} ∧
    ∀ (α : Type) (A B : Set α), podrocje A B 0 = {x | x ∈ A ∧ x ∈ B} ∧ podrocje A B 1 = {x | x ∈ A ∧ x ∉ B} ∧
      podrocje A B 2 = {x | x ∉ A ∧ x ∈ B} ∧ podrocje A B 3 = {x | x ∉ A ∧ x ∉ B} := by
  refine ⟨by decide, by decide, fun α A B => ⟨rfl, rfl, ?_, ?_⟩⟩ <;> ext x <;> simp [podrocje, and_comm]

/-- Razlaga (simulacija, števila od 1 do 20): soda in hkrati deljiva s 3 so natanko 6, 12, 18.
trditev: MAT-OS-6/mnozice-in-diagrami#soda-in-deljiva-s-tri
besedilo: »v njem so samo $6$, $12$ in $18$, ker so ta števila hkrati soda in deljiva s $3$.« -/
theorem soda_in_deljiva_s_tri :
    ((Icc 1 20).filter fun n => 2 ∣ n) ∩ ((Icc 1 20).filter fun n => 3 ∣ n) = {6, 12, 18} ∧
    ((Icc 1 20).filter fun n => 2 ∣ n) ∪ ((Icc 1 20).filter fun n => 3 ∣ n) =
      {2, 3, 4, 6, 8, 9, 10, 12, 14, 15, 16, 18, 20} := by decide +kernel

/-- Razlaga (zapis): množica {Piran, Koper, Bled} ima natanko te tri elemente.
trditev: MAT-OS-6/mnozice-in-diagrami#zapis-mnozice
besedilo: »množico zapišemo z zavitimi oklepaji: $A = \{\text{Piran}, \text{Koper}, \text{Bled}\}$;« -/
theorem zapis_mnozice : (∀ x, x ∈ ({.Piran, .Koper, .Bled} : Finset Kraj) ↔ x = .Piran ∨ x = .Koper ∨ x = .Bled) ∧
    #({.Piran, .Koper, .Bled} : Finset Kraj) = 3 := by decide

/-- Razlaga (zapis): Bled je element množice A, Kranj ni.
trditev: MAT-OS-6/mnozice-in-diagrami#je-element
besedilo: »$\text{Bled} \in A$ beremo »Bled je element množice $A$«, $\text{Kranj} \notin A$ pa »Kranj ni element množice $A$«;« -/
theorem je_element : .Bled ∈ ({.Piran, .Koper, .Bled} : Finset Kraj) ∧
    .Kranj ∉ ({.Piran, .Koper, .Bled} : Finset Kraj) := by decide

/-! ## Rešeni primeri -/

/-- Primer 1 (pravilo): odgovora na vprašanji o gradu in kopališču določita natanko eno polje.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-pravilo
besedilo: »Za vsak kraj odgovori na dve vprašanji: ima grad? ima kopališče? Odgovora določita natanko eno polje.« -/
theorem primer1_pravilo (v : Vas) : ∃! o : Bool × Bool, v ∈ polje o.1 o.2 := by
  refine ⟨(grad v, kopalisce v), by simp [polje], ?_⟩
  rintro ⟨a, b⟩ h
  simp only [polje, mem_filter, Finset.mem_univ, true_and] at h
  ext <;> simp [h]

/-- Primer 1, korak 1.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-oboje
besedilo: »Lipa in Gaj imata oboje, zato gresta v polje »grad in kopališče«.« -/
theorem primer1_oboje : .Lipa ∈ polje true true ∧ .Gaj ∈ polje true true := by decide

/-- Primer 1, korak 2.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-breg
besedilo: »Breg ima le grad: polje »grad, brez kopališča«.« -/
theorem primer1_breg : .Breg ∈ polje true false := by decide

/-- Primer 1, korak 3.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-vrh
besedilo: »Vrh ima le kopališče: polje »brez gradu, s kopališčem«.« -/
theorem primer1_vrh : .Vrh ∈ polje false true := by decide

/-- Primer 1, korak 4.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-log
besedilo: »Log nima ničesar, zato gre v polje »brez gradu, brez kopališča«. Tudi ta kraj sodi v diagram.« -/
theorem primer1_log : .Log ∈ polje false false := by decide

/-- Primer 1, prva vrstica tabele.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-vrstica-grad
besedilo: »| **ima grad** | Lipa, Gaj | Breg |« -/
theorem primer1_vrstica_grad : polje true true = {.Lipa, .Gaj} ∧ polje true false = {.Breg} := by decide

/-- Primer 1, druga vrstica tabele.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-vrstica-brez
besedilo: »| **nima gradu** | Vrh | Log |« -/
theorem primer1_vrstica_brez : polje false true = {.Vrh} ∧ polje false false = {.Log} := by decide

/-- Primer 1, odgovor: vsako polje ima vsaj en kraj, »grad in kopališče« dva, vsa druga manj.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-1-odgovor
besedilo: »Odgovor: v vsakem polju je vsaj en kraj, največ krajev (dva) je v polju »grad in kopališče«.« -/
theorem primer1_odgovor : (∀ g k, 1 ≤ #(polje g k)) ∧ #(polje true true) = 2 ∧
    ∀ g k, (g, k) ≠ (true, true) → #(polje g k) < 2 := by decide

example := primer1_odgovor.2.2 true false (by decide)

/-- Primer 2 (pravilo) za poljubni končni množici A in B.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-pravilo
besedilo: »Presek: elementi, ki so v $A$ in v $B$. Unija: elementi, ki so v $A$ ali v $B$, vsak napisan enkrat.« -/
theorem primer2_pravilo {α : Type*} [DecidableEq α] (A B : Finset α) :
    (∀ x, x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ (∀ x, x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B) ∧ (A ∪ B).val.Nodup :=
  ⟨fun _ => mem_inter, fun _ => mem_union, (A ∪ B).nodup⟩

/-- Primer 2, korak 1: presek.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-presek
besedilo: »Poiščemo skupne kraje, ker gredo v prekrivanje krogov: $A \cap B = \{\text{Bled}, \text{Postojna}\}$.« -/
theorem primer2_presek : ana ∩ bor = {.Bled, .Postojna} := by decide

/-- Primer 2, korak 2.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-samo
besedilo: »Samo v $A$ sta Piran in Koper, samo v $B$ je Ptuj.« -/
theorem primer2_samo : ana \ bor = {.Piran, .Koper} ∧ bor \ ana = {.Ptuj} := by decide

/-- Primer 2, korak 3: unija je sestavljena iz treh področij.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-unija
besedilo: »Uniji pripadajo vsa tri področja, vsak kraj enkrat: $A \cup B = \{\text{Piran}, \text{Koper}, \text{Bled}, \text{Postojna}, \text{Ptuj}\}$.« -/
theorem primer2_unija : ana ∪ bor = (ana \ bor) ∪ (ana ∩ bor) ∪ (bor \ ana) ∧
    ana ∪ bor = {.Piran, .Koper, .Bled, .Postojna, .Ptuj} := by decide

/-- Primer 2, korak 4: 2 + 2 + 1 = 5 po področjih.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-stevilo
besedilo: »Preštejemo: $2 + 2 + 1 = 5$.« -/
theorem primer2_stevilo : #(ana \ bor) = 2 ∧ #(ana ∩ bor) = 2 ∧ #(bor \ ana) = 1 ∧
    #(ana ∪ bor) = 2 + 2 + 1 ∧ 2 + 2 + 1 = 5 := by decide

/-- Primer 2, odgovor.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-2-odgovor
besedilo: »Odgovor: skupaj sta obiskala $5$ različnih krajev, Bled in Postojno sta videla oba.« -/
theorem primer2_odgovor : #(ana ∪ bor) = 5 ∧ ∀ x, (x ∈ ana ∧ x ∈ bor) ↔ x = .Bled ∨ x = .Postojna := by decide

/-- Primer 3 (pravilo): polji v vrstici V dasta V, polji v stolpcu M dasta M, vsa štiri polja dajo vse.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-pravilo
besedilo: »Polja v eni vrstici dajo skupaj vrstico, polja v enem stolpcu dajo skupaj stolpec, vsa štiri polja dajo vse.« -/
theorem primer3_pravilo {α : Type*} [DecidableEq α] [Fintype α] (V M : Finset α) :
    #(V ∩ M) + #(V ∩ Mᶜ) = #V ∧ #(Vᶜ ∩ M) + #(Vᶜ ∩ Mᶜ) = #Vᶜ ∧
      #(V ∩ M) + #(Vᶜ ∩ M) = #M ∧ #(V ∩ Mᶜ) + #(Vᶜ ∩ Mᶜ) = #Mᶜ ∧
      #(V ∩ M) + #(V ∩ Mᶜ) + #(Vᶜ ∩ M) + #(Vᶜ ∩ Mᶜ) = Fintype.card α := by
  have h (S T : Finset α) : #(S ∩ T) + #(S ∩ Tᶜ) = #S := by
    rw [← sdiff_eq_inter_compl, add_comm]; exact card_sdiff_add_card_inter S T
  have h1 := h V M
  have h2 := h Vᶜ M
  have h3 := h M V
  have h4 := h Mᶜ V
  have h5 := card_add_card_compl V
  rw [inter_comm M V, inter_comm M Vᶜ] at h3
  rw [inter_comm Mᶜ V, inter_comm Mᶜ Vᶜ] at h4
  omega

/-- Primer 3, korak 1 (V: z vlakom, M: na morje).
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-vlak-gore
besedilo: »Z vlakom v gore: vrstica »vlak« ima $22$, od tega $14$ na morje, torej $22 - 14 = 8$.« -/
theorem primer3_vlak_gore {α : Type*} [DecidableEq α] [Fintype α] (V M : Finset α) (hV : #V = 22)
    (hVM : #(V ∩ M) = 14) : #(V ∩ Mᶜ) = 22 - 14 ∧ 22 - 14 = 8 := by
  have := primer3_pravilo V M
  omega

example := primer3_vlak_gore (α := Fin 40) (univ.filter (·.val < 22)) (univ.filter fun x => 8 ≤ x.val ∧ x.val < 33)
  (by decide +kernel) (by decide +kernel)

/-- Primer 3, korak 2.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-avtobus-morje
besedilo: »Z avtobusom na morje: stolpec »morje« ima $25$, od tega $14$ z vlakom, torej $25 - 14 = 11$.« -/
theorem primer3_avtobus_morje {α : Type*} [DecidableEq α] [Fintype α] (V M : Finset α) (hM : #M = 25)
    (hVM : #(V ∩ M) = 14) : #(Vᶜ ∩ M) = 25 - 14 ∧ 25 - 14 = 11 := by
  have := primer3_pravilo V M
  omega

example := primer3_avtobus_morje (α := Fin 40) (univ.filter (·.val < 22))
  (univ.filter fun x => 8 ≤ x.val ∧ x.val < 33) (by decide +kernel) (by decide +kernel)

/-- Primer 3, korak 3.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-avtobus-gore
besedilo: »Z avtobusom v gore: od vseh odštejemo vrstico »vlak« in polje iz koraka 2, $40 - 22 - 11 = 7$.« -/
theorem primer3_avtobus_gore {α : Type*} [DecidableEq α] [Fintype α] (V M : Finset α) (hU : Fintype.card α = 40)
    (hV : #V = 22) (h2 : #(Vᶜ ∩ M) = 11) :
    #(Vᶜ ∩ Mᶜ) = Fintype.card α - #V - #(Vᶜ ∩ M) ∧ #(Vᶜ ∩ Mᶜ) = 40 - 22 - 11 ∧ 40 - 22 - 11 = 7 := by
  have := primer3_pravilo V M
  omega

example := primer3_avtobus_gore (α := Fin 40) (univ.filter (·.val < 22))
  (univ.filter fun x => 8 ≤ x.val ∧ x.val < 33) (by simp) (by decide +kernel) (by decide +kernel)

/-- Primer 3, korak 4: vsa polja dajo 40.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-preizkus
besedilo: »Preizkus: $14 + 8 + 11 + 7 = 40$.« -/
theorem primer3_preizkus : 14 + 8 + 11 + 7 = 40 ∧ 14 + 8 = 22 ∧ 14 + 11 = 25 := by decide

/-- Primer 3, odgovor: podatki določajo vsa štiri polja (in obratno).
trditev: MAT-OS-6/mnozice-in-diagrami#primer-3-odgovor
besedilo: »Odgovor: z vlakom na morje $14$, z vlakom v gore $8$, z avtobusom na morje $11$ in z avtobusom v gore $7$ potnikov.« -/
theorem primer3_odgovor {α : Type*} [DecidableEq α] [Fintype α] (V M : Finset α) :
    (Fintype.card α = 40 ∧ #V = 22 ∧ #M = 25 ∧ #(V ∩ M) = 14) ↔
      (#(V ∩ M) = 14 ∧ #(V ∩ Mᶜ) = 8 ∧ #(Vᶜ ∩ M) = 11 ∧ #(Vᶜ ∩ Mᶜ) = 7) := by
  have := primer3_pravilo V M
  omega

/-- Primer 4 (pravilo): unija po področjih, zunaj krogov so vsi brez unije.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-4-pravilo
besedilo: »Število v uniji = samo letalo + oboje + samo ladja. Zunaj krogov = vsi − unija.« -/
theorem primer4_pravilo {α : Type*} [DecidableEq α] [Fintype α] (A B : Finset α) :
    #(A ∪ B) = #(A \ B) + #(A ∩ B) + #(B \ A) ∧ #(A ∪ B)ᶜ = Fintype.card α - #(A ∪ B) := by
  have := stetje A B
  have := stetje_zunaj A B
  omega

/-- Primer 4, korak 2 (A: letalo, B: ladja).
trditev: MAT-OS-6/mnozice-in-diagrami#primer-4-samo
besedilo: »Samo letalo: $18 - 7 = 11$. Samo ladja: $12 - 7 = 5$.« -/
theorem primer4_samo {α : Type*} [DecidableEq α] (A B : Finset α) (hA : #A = 18) (hB : #B = 12)
    (hAB : #(A ∩ B) = 7) : #(A \ B) = 18 - 7 ∧ 18 - 7 = 11 ∧ #(B \ A) = 12 - 7 ∧ 12 - 7 = 5 := by
  have := stetje A B
  omega

example := primer4_samo (range 18) (Ico 11 23) (by decide) (by decide) (by decide)

/-- Primer 4, rešitev: v uniji 23, zunaj krogov 7.
trditev: MAT-OS-6/mnozice-in-diagrami#primer-4-resitev
besedilo: »V uniji je $11 + 7 + 5 = 23$ učencev, zunaj krogov pa $30 - 23 = 7$ učencev.« -/
theorem primer4_resitev {α : Type*} [DecidableEq α] [Fintype α] (A B : Finset α) (hU : Fintype.card α = 30)
    (hA : #A = 18) (hB : #B = 12) (hAB : #(A ∩ B) = 7) :
    #(A ∪ B) = 11 + 7 + 5 ∧ 11 + 7 + 5 = 23 ∧ #(A ∪ B)ᶜ = 30 - 23 ∧ 30 - 23 = 7 := by
  have := stetje A B
  have := stetje_zunaj A B
  omega

example := primer4_resitev (α := Fin 30) (univ.filter (·.val < 18)) (univ.filter fun x => 11 ≤ x.val ∧ x.val < 23)
  (by simp) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: vsota moči šteje presek dvakrat; unija je vsota področij ali vsota moči brez preseka.
trditev: MAT-OS-6/mnozice-in-diagrami#dvojno-stetje
besedilo: »Tako izletnike iz preseka štejemo dvakrat. Pravilno: vsak element je v diagramu le enkrat. Seštej področja ali od vsote odštej presek: $12 + 9 - 5 = 16$.« -/
theorem dvojno_stetje {α : Type*} [DecidableEq α] (A B : Finset α) :
    #A + #B = #(A \ B) + #(B \ A) + 2 * #(A ∩ B) ∧ #(A ∪ B) = #(A \ B) + #(A ∩ B) + #(B \ A) ∧
      #(A ∪ B) = #A + #B - #(A ∩ B) ∧ 12 + 9 - 5 = 16 := by
  have := stetje A B
  omega

/-- Pogoste napake 2: v preseku so natanko elementi, ki so v obeh množicah; zato nima nikoli več elementov kot unija, enako jih ima natanko tedaj, ko je A = B,
sicer manj.
trditev: MAT-OS-6/mnozice-in-diagrami#presek-manjsi
besedilo: »Presek pa zahteva oboje hkrati, zato so v njem samo kraji, ki sta jih obiskali obe družini.« -/
theorem presek_manjsi {α : Type*} [DecidableEq α] (A B : Finset α) :
    (∀ x, x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ #(A ∩ B) ≤ #(A ∪ B) ∧ (#(A ∩ B) = #(A ∪ B) ↔ A = B) ∧
      (A ≠ B → #(A ∩ B) < #(A ∪ B)) := by
  refine ⟨fun x => Finset.mem_inter, ?_⟩
  have h1 : A ∩ B ⊆ A ∪ B := inter_subset_left.trans subset_union_left
  have h2 : #(A ∩ B) = #(A ∪ B) ↔ A = B := by
    refine ⟨fun h => ?_, fun h => by rw [h, inter_self, union_self]⟩
    have he := eq_of_subset_of_card_le h1 h.ge
    ext x
    have := Finset.ext_iff.mp he x
    simp only [mem_inter, mem_union] at this
    tauto
  exact ⟨card_le_card h1, h2, fun h => lt_of_le_of_ne (card_le_card h1) fun he => h (h2.mp he)⟩

example := (presek_manjsi ana bor).2.2.2 (by decide)

/-- Pogoste napake 3: elementi »v nobenem« so natanko področje zunaj krogov, ki je del pravokotnika.
trditev: MAT-OS-6/mnozice-in-diagrami#nobenega
besedilo: »Pri nalogah »koliko nobenega« je ravno to področje odgovor.« -/
theorem nobenega {α : Type*} [DecidableEq α] [Fintype α] (A B : Finset α) :
    (univ.filter fun x => x ∉ A ∧ x ∉ B) = (A ∪ B)ᶜ := by
  ext x; simp

/-- Pogoste napake 4: skupni element je v preseku in v nobenem drugem področju.
trditev: MAT-OS-6/mnozice-in-diagrami#skupni-element
besedilo: »Element, ki je v obeh množicah, sodi v presek, in to le enkrat.« -/
theorem skupni_element {α : Type*} (A B : Set α) (x : α) (hA : x ∈ A) (hB : x ∈ B) :
    x ∈ podrocje A B 0 ∧ ∀ i, x ∈ podrocje A B i → i = 0 := by
  refine ⟨⟨hA, hB⟩, fun i hi => (natanko_enkrat A B x).unique hi ⟨hA, hB⟩⟩

example := skupni_element {n : ℕ | n < 5} {n : ℕ | 2 < n} 3 (by simp) (by simp)

/-! ## Povzetek -/

/-- Povzetek: prekrivanje je presek, kroga skupaj unija, zunaj krogov so elementi brez obeh lastnosti.
trditev: MAT-OS-6/mnozice-in-diagrami#povzetek-venn
besedilo: »Prekrivanje je presek, oba kroga skupaj sta unija, zunaj krogov so elementi brez obeh lastnosti.« -/
theorem povzetek_venn {α : Type*} (A B : Set α) : podrocje A B 0 = A ∩ B ∧
    podrocje A B 0 ∪ podrocje A B 1 ∪ podrocje A B 2 = A ∪ B ∧ ∀ x, x ∈ podrocje A B 3 ↔ x ∉ A ∧ x ∉ B := by
  refine ⟨rfl, ?_, fun x => by simp [podrocje]⟩
  ext x
  simp only [podrocje, Matrix.cons_val, Set.mem_union, Set.mem_inter_iff, Set.mem_sdiff]
  tauto

/-- Povzetek: vsak element unije štejemo enkrat; presek se šteje enkrat, ne dvakrat.
trditev: MAT-OS-6/mnozice-in-diagrami#povzetek-stetje
besedilo: »Vsak element vpišeš enkrat. Pri štetju unije preseka ne šteješ dvakrat.« -/
theorem povzetek_stetje {α : Type*} [DecidableEq α] (A B : Finset α) :
    #(A ∪ B) = #(A \ B) + #(A ∩ B) + #(B \ A) ∧ #(A ∪ B) + #(A ∩ B) = #A + #B := by
  have := stetje A B
  omega

/-! ## Preveri se -/

/-- Kviz 1: kraj je v preseku natanko takrat, ko je ob morju in ima grad.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-presek
besedilo: »Presek so elementi, ki so v $A$ in v $B$ hkrati: kraj mora biti ob morju in imeti grad.« -/
theorem kviz_presek {α : Type*} (obMorju grad : α → Prop) (x : α) :
    x ∈ {y | obMorju y} ∩ {y | grad y} ↔ obMorju x ∧ grad x := Iff.rfl

/-- Kviz 2: presek je del vsake od množic, zato nima več elementov kot katera od njiju.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-del-obeh
besedilo: »Presek je del vsake od obeh množic, zato ne more imeti več elementov kot $B$.« -/
theorem kviz_del_obeh {α : Type*} [DecidableEq α] (A B : Finset α) :
    A ∩ B ⊆ A ∧ A ∩ B ⊆ B ∧ #(A ∩ B) ≤ #B :=
  ⟨inter_subset_left, inter_subset_right, card_le_card inter_subset_right⟩

/-- Kviz 2: unija vsebuje vse Anine kraje in še Kranj, zato ima več elementov kot A.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-unija-vecja
besedilo: »Unija vsebuje vse elemente iz $A$ in še Kranj, zato ima več elementov kot $A$.« -/
theorem kviz_unija_vecja :
    ({.Piran, .Koper, .Bled, .Ptuj, .Celje} ∪ {.Bled, .Ptuj, .Kranj} : Finset Kraj) =
      insert .Kranj {.Piran, .Koper, .Bled, .Ptuj, .Celje} ∧
    #({.Piran, .Koper, .Bled, .Ptuj, .Celje} : Finset Kraj) <
      #({.Piran, .Koper, .Bled, .Ptuj, .Celje} ∪ {.Bled, .Ptuj, .Kranj} : Finset Kraj) := by decide

/-- Kviz 2: števila elementov 2, 3, 5, 6; za poljubni končni množici A in B poljubnega tipa presek nima več
elementov kot A ali B, unija jih nima manj.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-vrstni-red
besedilo: »Presek ima $2$ elementa, $B$ jih ima $3$, $A$ jih ima $5$, unija pa $6$. Presek ne more imeti več elementov kot $A$ ali $B$, unija pa ne manj.« -/
theorem kviz_vrstni_red {α : Type*} [DecidableEq α] (A B : Finset α) :
    #({.Piran, .Koper, .Bled, .Ptuj, .Celje} ∩ {.Bled, .Ptuj, .Kranj} : Finset Kraj) = 2 ∧
    #({.Bled, .Ptuj, .Kranj} : Finset Kraj) = 3 ∧ #({.Piran, .Koper, .Bled, .Ptuj, .Celje} : Finset Kraj) = 5 ∧
    #({.Piran, .Koper, .Bled, .Ptuj, .Celje} ∪ {.Bled, .Ptuj, .Kranj} : Finset Kraj) = 6 ∧
    #(A ∩ B) ≤ #A ∧ #(A ∩ B) ≤ #B ∧ #A ≤ #(A ∪ B) ∧ #B ≤ #(A ∪ B) :=
  ⟨by decide, by decide, by decide, by decide, card_le_card inter_subset_left,
    card_le_card inter_subset_right, card_le_card subset_union_left, card_le_card subset_union_right⟩

example := kviz_vrstni_red ana bor

/-- Kviz 3: če je kraj k v A in ga Bor še ni obiskal, se po obisku preseli v presek (en element več), unija ostane.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-koper
besedilo: »Koper je zdaj v $A$ in v $B$, zato se preseli v presek. Unija ostane enaka, ker je Koper v njej že bil.« -/
theorem kviz_koper {α : Type*} [DecidableEq α] (A B : Finset α) (k : α) (hA : k ∈ A) (hB : k ∉ B) :
    k ∉ A ∩ B ∧ k ∈ A ∩ insert k B ∧ #(A ∩ insert k B) = #(A ∩ B) + 1 ∧ k ∈ A ∪ B ∧ A ∪ insert k B = A ∪ B := by
  have h : A ∩ insert k B = insert k (A ∩ B) := by rw [inter_insert_of_mem hA]
  refine ⟨by simp [hB], by simp [hA], ?_, by simp [hA], ?_⟩
  · rw [h, card_insert_of_notMem (by simp [hB])]
  · rw [union_insert, insert_eq_of_mem (by simp [hA])]

example := kviz_koper ana bor Kraj.Koper (by decide) (by decide)

/-- Kviz 4: 13 + 10 = 23 šteje presek dvakrat in je večja od 20.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-izlet-vsota
besedilo: »To je $13 + 10$. Ta vsota šteje otroke iz preseka dvakrat in je večja od vseh otrok.« -/
theorem kviz_izlet_vsota {α : Type*} [DecidableEq α] [Fintype α] (P H : Finset α) (hU : Fintype.card α = 20)
    (hP : #P = 13) (hH : #H = 10) :
    #P + #H = 13 + 10 ∧ #P + #H = #(P \ H) + #(H \ P) + 2 * #(P ∩ H) ∧ Fintype.card α < #P + #H := by
  have := stetje P H
  omega

example := kviz_izlet_vsota (α := Fin 20) (univ.filter (·.val < 13)) (univ.filter (10 ≤ ·.val)) (by simp)
  (by decide +kernel) (by decide +kernel)

/-- Kviz 4: 20 − 13 = 7 otrok ni plavalo, vsi ti so šli samo na pohod.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-izlet-niso-plavali
besedilo: »To je $20 - 13$: otroci, ki niso plavali. Ti so šli samo na pohod.« -/
theorem kviz_izlet_niso_plavali {α : Type*} [DecidableEq α] [Fintype α] (P H : Finset α)
    (hU : Fintype.card α = 20) (hP : #P = 13) (hvsi : P ∪ H = univ) : #Pᶜ = 20 - 13 ∧ Pᶜ = H \ P := by
  refine ⟨by rw [card_compl, hU, hP], ?_⟩
  ext x
  have := Finset.ext_iff.mp hvsi x
  simp only [mem_union, Finset.mem_univ, iff_true] at this
  simp only [mem_compl, mem_sdiff]
  tauto

example := kviz_izlet_niso_plavali (α := Fin 20) (univ.filter (·.val < 13)) (univ.filter (10 ≤ ·.val)) (by simp)
  (by decide +kernel) (by decide +kernel)

/-- Kviz 4: v preseku so 3 otroci.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-izlet
besedilo: »$13 + 10 = 23$, kar je $3$ več od $20$. Te $3$ otroke je vsota štela dvakrat, ker so v preseku.« -/
theorem kviz_izlet {α : Type*} [DecidableEq α] [Fintype α] (P H : Finset α) (hU : Fintype.card α = 20)
    (hP : #P = 13) (hH : #H = 10) (hvsi : P ∪ H = univ) :
    13 + 10 = 23 ∧ 23 = 20 + 3 ∧ #(P ∩ H) = 3 ∧ #P + #H = #(P \ H) + #(H \ P) + 2 * #(P ∩ H) := by
  have := stetje P H
  have h : #(P ∪ H) = 20 := by rw [hvsi, card_univ, hU]
  omega

example := kviz_izlet (α := Fin 20) (univ.filter (·.val < 13)) (univ.filter (10 ≤ ·.val)) (by simp)
  (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Kviz 5: 26 je število v uniji (morje ali gore).
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-razred-unija
besedilo: »To je število v uniji, torej tistih, ki so bili vsaj nekje.« -/
theorem kviz_razred_unija {α : Type*} [DecidableEq α] [Fintype α] (M G : Finset α) (hM : #M = 20) (hG : #G = 15)
    (hMG : #(M ∩ G) = 9) : #(univ.filter fun x => x ∈ M ∨ x ∈ G) = 26 ∧ #(M ∪ G) = 26 := by
  have := stetje M G
  have h : (univ.filter fun x => x ∈ M ∨ x ∈ G) = M ∪ G := by ext; simp
  rw [h]; omega

example := kviz_razred_unija (α := Fin 32) (univ.filter (·.val < 20)) (univ.filter fun x => 11 ≤ x.val ∧ x.val < 26)
  (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Kviz 5: 20 + 15 = 35 je več od 32, a 9 učencev je šteto dvakrat; vsi niso bili nekje.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-razred-napaka
besedilo: »Pri $20 + 15 = 35$ se zdi, da so bili vsi nekje, a $9$ učencev je vsota štela dvakrat.« -/
theorem kviz_razred_napaka {α : Type*} [DecidableEq α] [Fintype α] (M G : Finset α) (hU : Fintype.card α = 32)
    (hM : #M = 20) (hG : #G = 15) (hMG : #(M ∩ G) = 9) : 20 + 15 = 35 ∧ 32 ≤ 35 ∧
      #M + #G = #(M \ G) + #(G \ M) + 2 * 9 ∧ #(M ∪ G) < Fintype.card α := by
  have := stetje M G
  omega

example := kviz_razred_napaka (α := Fin 32) (univ.filter (·.val < 20)) (univ.filter fun x => 11 ≤ x.val ∧ x.val < 26)
  (by simp) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Kviz 5: v uniji 26, zunaj krogov 6.
trditev: MAT-OS-6/mnozice-in-diagrami#kviz-razred
besedilo: »V uniji je $20 + 15 - 9 = 26$ učencev, zunaj krogov pa $32 - 26 = 6$.« -/
theorem kviz_razred {α : Type*} [DecidableEq α] [Fintype α] (M G : Finset α) (hU : Fintype.card α = 32)
    (hM : #M = 20) (hG : #G = 15) (hMG : #(M ∩ G) = 9) :
    #(M ∪ G) = 20 + 15 - 9 ∧ 20 + 15 - 9 = 26 ∧ #(M ∪ G)ᶜ = 32 - 26 ∧ 32 - 26 = 6 := by
  have := stetje M G
  have := stetje_zunaj M G
  omega

example := kviz_razred (α := Fin 32) (univ.filter (·.val < 20)) (univ.filter fun x => 11 ≤ x.val ∧ x.val < 26)
  (by simp) (by decide +kernel) (by decide +kernel) (by decide +kernel)

end Evklid.Lekcije.MAT_OS_6.MnoziceInDiagrami
