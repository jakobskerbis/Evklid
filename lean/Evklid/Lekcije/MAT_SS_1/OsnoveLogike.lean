/-
vir: content/lessons/MAT-SS-1/osnove-logike.md
sha256: cf48b21ee75c5b29a50068827564d8a607962f9175410ac932f2d08af0cde042
Ni v Leanu: opredelitev izjave in primeri »Opeka je iz žgane gline«, »Prinesi meter!«, »Je malta že suha?«,
»Vsak trikotnik ima štiri kote« (razvrščanje povedi v jeziku, ne matematična trditev; dokazano je le, da ima vsaka
izjava natanko eno vrednost: `izjava_p_ali_n`); zgledi iz vsakdanjega jezika (ometavanje, rezalnik, betoniranje,
trajekt: besedilo c) Naloge 2 je prevod v besede, dokazana je enakovrednost ¬(A ⇒ B) ≡ A ∧ ¬B, na kateri temelji);
dogovor o vrstnem redu operacij (zapis; Leanova prednost ¬, ∧, ∨, →, ↔ je enaka, zato je Naloga 1 zapisana
brez oklepajev, `ne_a_ali_b_ni_ne_ali` pa pokaže, da (¬A) ∨ B in ¬(A ∨ B) nista enakovredni); poimenovanji
»obrat« in »kontrapozicija« ter zapis pravila s simboli v Primeru 3, korak 1 (definicija in prevod iz besed); risba
vezij s stikali in simulacija; točkovanje.
Model: vrednosti P in N so zapisane kot `true` in `false` (Bool); vrstice tabel so v vrstnem redu lekcije PP, PN, NP, NN.
Pravila veznikov so dokazana za izjave (Prop) in tabele za vrednosti (Bool, z `decide`). Izjava, sestavljena iz n izjav, je
funkcija F : (Fin n → Prop) → Prop; `enakovredni_vrstice` in `tabela_odloci` povežeta »za vse izjave« in »v vseh vrsticah«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.OsnoveLogike

/-- Vrstice tabele za dve izjavi v vrstnem redu lekcije: PP, PN, NP, NN. -/
def vrstice2 : List (Bool × Bool) := [(true, true), (true, false), (false, true), (false, false)]

/-! ## Razlaga -/

/-- Razlaga 1: »2 + 3 = 6« je nepravilna izjava.
trditev: MAT-SS-1/osnove-logike#dva-plus-tri
besedilo: »»$2 + 3 = 6$« je nepravilna izjava.« -/
theorem dva_plus_tri : (2 : ℕ) + 3 ≠ 6 := by decide

/-- Razlaga 1: izjava je pravilna ali nepravilna, nikoli oboje hkrati.
trditev: MAT-SS-1/osnove-logike#izjava
besedilo: »Izjava je poved, za katero lahko rečemo, da je **pravilna** (P) ali **nepravilna** (N), nikoli oboje hkrati.« -/
theorem izjava_p_ali_n (A : Prop) : (A ∨ ¬A) ∧ ¬(A ∧ ¬A) :=
  ⟨Classical.em A, fun h => h.2 h.1⟩

/-- Razlaga 2: negacija ima vedno nasprotno vrednost kot A (¬P = N, ¬N = P).
trditev: MAT-SS-1/osnove-logike#negacija
besedilo: »Negacija ima vedno nasprotno vrednost kot $A$.« -/
theorem negacija_nasprotna (a : Bool) : (!a) ≠ a ∧ ((!a) = true ↔ a = false) := by
  cases a <;> decide

/-- Razlaga 2 in Pogoste napake 1: »ni res, da vsi …« pomeni »vsaj en … ni«.
trditev: MAT-SS-1/osnove-logike#negacija-vsi
besedilo: »Da izjava »Vsi vijaki so pocinkani« ne drži, zadošča en sam nepocinkan vijak. Njena negacija je zato »Vsaj en vijak ni pocinkan«.« -/
theorem negacija_vsi {α : Type*} (P : α → Prop) : (¬ ∀ x, P x) ↔ ∃ x, ¬ P x := not_forall

/-- Pogoste napake 1 in Pazi na: negacija »vsi so« ni »noben ni«. Protiprimer: dva vijaka, pocinkan je le prvi
(`true`); »vsi so pocinkani« ne drži, »noben ni pocinkan« pa tudi ne.
pomozno – izrek dokaže le, da »noben ni« ni negacija »vsi so« (protiprimer); stavek trdi še »je vsaj en ni« (negacija_vsi) -/
theorem negacija_vsi_ni_noben :
    (¬ ∀ x : Bool, x = true) ∧ ¬ (∀ x : Bool, ¬ x = true) := by decide

/-- Razlaga 2, Preveri: negacija izjave »deska je krajša od 2 m« je »deska je dolga 2 m ali več«.
trditev: MAT-SS-1/osnove-logike#negacija-deska
besedilo: »(»Deska ni krajša od $2\,\text{m}$«, torej je dolga $2\,\text{m}$ ali več.)« -/
theorem negacija_deska (d : ℝ) : ¬ (d < 2) ↔ 2 ≤ d := not_lt

/-- Razlaga 3: konjunkcija je pravilna le, kadar sta pravilni obe izjavi (brez enega pogoja ni pravilna).
trditev: MAT-SS-1/osnove-logike#konjunkcija
besedilo: »Je pravilna le, kadar sta pravilni **obe** izjavi.« -/
theorem konjunkcija (A B : Prop) : (¬A → ¬(A ∧ B)) ∧ (¬B → ¬(A ∧ B)) ∧ (A → B → A ∧ B) :=
  ⟨fun h hab => h hab.1, fun h hab => h hab.2, fun a b => ⟨a, b⟩⟩
/-- Predpostavke trditve `konjunkcija` se dajo izpolniti (A = B = True). -/
example := (konjunkcija True True).2.2 trivial trivial

/-- Razlaga 4 in Pogoste napake 2: disjunkcija je pravilna, kadar je pravilna vsaj ena izjava, tudi obe
(vključni »ali«); nepravilna je samo, ko sta obe nepravilni.
trditev: MAT-SS-1/osnove-logike#disjunkcija
besedilo: »Je pravilna, kadar je pravilna **vsaj ena** izjava, tudi kadar sta pravilni obe (vključni »ali«).« -/
theorem disjunkcija (A B : Prop) : (A → A ∨ B) ∧ (B → A ∨ B) ∧ (A → B → A ∨ B) ∧ (¬(A ∨ B) ↔ ¬A ∧ ¬B) :=
  ⟨Or.inl, Or.inr, fun a _ => Or.inl a, not_or⟩
/-- Predpostavke trditve `disjunkcija` se dajo izpolniti (A = B = True). -/
example := (disjunkcija True True).2.2.1 trivial trivial

/-- Razlaga 4: pravilnostna tabela konjunkcije in disjunkcije (stolpca P, N, N, N in P, P, P, N).
trditev: MAT-SS-1/osnove-logike#tabela-in-ali
besedilo: »| P | P | P | P | | P | N | N | P | | N | P | N | P | | N | N | N | N |« -/
theorem tabela_in_ali :
    vrstice2.map (fun p => (decide (p.1 = true ∧ p.2 = true), decide (p.1 = true ∨ p.2 = true))) =
      [(true, true), (false, true), (false, true), (false, false)] := by decide

/-- Razlaga 4, Preveri: A = P, B = N ⇒ A ∨ B je pravilna.
trditev: MAT-SS-1/osnove-logike#preveri-ali
besedilo: »(Pravilna, ker je pravilna vsaj ena.)« -/
theorem preveri_ali (A B : Prop) (hA : A) (_hB : ¬B) : A ∨ B := Or.inl hA

/-- Predpostavke `preveri_ali` se dajo izpolniti (A = True, B = False). -/
example := preveri_ali True False trivial id

/-- Razlaga 5: obljubo »če A (suho), potem B (betoniramo)« prelomimo natanko takrat, ko je suho in ne betoniramo; če A ne
drži, obljuba ni prelomljena za nobeno izjavo C na mestu posledice.
trditev: MAT-SS-1/osnove-logike#obljuba
besedilo: »Obljubo prelomiš le, če je jutri suho in ne betonirate. Če dežuje, je ne moreš prelomiti, karkoli naredite.« -/
theorem obljuba (A B : Prop) : (¬(A → B) ↔ A ∧ ¬B) ∧ (¬A → ∀ C : Prop, ¬(A ∧ ¬C)) :=
  ⟨not_imp, fun h _ hc => h hc.1⟩
/-- Predpostavka trditve `obljuba` se da izpolniti (dežuje, ne betoniramo). -/
example := (obljuba False False).2 id False

/-- Razlaga 5: implikacija A ⇒ B je nepravilna samo, kadar je A pravilna in B nepravilna.
trditev: MAT-SS-1/osnove-logike#implikacija-nepravilna
besedilo: »Implikacija $A \Rightarrow B$ je nepravilna samo, kadar je $A$ pravilna in $B$ nepravilna.« -/
theorem implikacija_nepravilna (A B : Prop) : ¬(A → B) ↔ A ∧ ¬B := not_imp

/-- Razlaga 5, Primer 1 (korak 3) in Pogoste napake 3: implikacija z nepravilno predpostavko je vedno pravilna,
implikacija s pravilno posledico tudi.
trditev: MAT-SS-1/osnove-logike#implikacija-pravilna
besedilo: »Implikacija z nepravilno predpostavko je pravilna.« -/
theorem implikacija_pravilna (A B : Prop) : (¬A → (A → B)) ∧ (B → (A → B)) :=
  ⟨fun h a => absurd a h, fun b _ => b⟩
/-- Predpostavke trditve `implikacija_pravilna` se dajo izpolniti (A = B = True). -/
example := (implikacija_pravilna True True).2 trivial trivial

/-- Razlaga 6: ekvivalenca je pravilna, kadar imata A in B enako vrednost (obe P ali obe N).
trditev: MAT-SS-1/osnove-logike#ekvivalenca
besedilo: »Je pravilna, kadar imata $A$ in $B$ **enako** vrednost (obe P ali obe N).« -/
theorem ekvivalenca (A B : Prop) : (A ↔ B) ↔ (A ∧ B) ∨ (¬A ∧ ¬B) := by
  by_cases hA : A <;> by_cases hB : B <;> simp [hA, hB]

/-- Razlaga 6: ekvivalenca za vrednosti: A ⇔ B je P natanko tedaj, ko je a = b.
trditev: MAT-SS-1/osnove-logike#ekvivalenca-vrednost
besedilo: »$A \Leftrightarrow B$ je P, ko imata enako vrednost« -/
theorem ekvivalenca_bool (a b : Bool) : (a = true ↔ b = true) ↔ a = b := by
  cases a <;> cases b <;> decide

/-- Razlaga 6: pravilnostna tabela implikacije in ekvivalence (stolpca P, N, P, P in P, N, N, P).
trditev: MAT-SS-1/osnove-logike#tabela-imp-ekv
besedilo: »| P | P | P | P | | P | N | N | N | | N | P | P | N | | N | N | P | P |« -/
theorem tabela_imp_ekv :
    vrstice2.map (fun p => (decide (p.1 = true → p.2 = true), decide (p.1 = true ↔ p.2 = true))) =
      [(true, true), (false, false), (true, false), (true, true)] := by decide

/-- Razlaga, Povzetek: celotna tabela za dve izjavi, vrstice ¬A, A ∧ B, A ∨ B, A ⇒ B, A ⇔ B po stolpcih
PP, PN, NP, NN.
trditev: MAT-SS-1/osnove-logike#tabela-povzetek
besedilo: »| $\neg A$ | N | N | P | P | | $A \wedge B$ | P | N | N | N | | $A \vee B$ | P | P | P | N | | $A \Rightarrow B$ | P | N | P | P | | $A \Leftrightarrow B$ | P | N | N | P |« -/
theorem tabela_povzetek :
    vrstice2.map (fun p => decide (¬ p.1 = true)) = [false, false, true, true] ∧
    vrstice2.map (fun p => decide (p.1 = true ∧ p.2 = true)) = [true, false, false, false] ∧
    vrstice2.map (fun p => decide (p.1 = true ∨ p.2 = true)) = [true, true, true, false] ∧
    vrstice2.map (fun p => decide (p.1 = true → p.2 = true)) = [true, false, true, true] ∧
    vrstice2.map (fun p => decide (p.1 = true ↔ p.2 = true)) = [true, false, false, true] := by decide

/-- Zakaj se tega učimo in premisli po Razlagi 6: škatla krši pravilo »kopalnica ⇒ nedrseče« natanko pri
kopalnici (k = P) z gladkimi ploščicami (n = N). Škatla 1 (vidiš k = P) in 4 (vidiš n = N) lahko kršita pravilo
(obstaja skrita stran s kršitvijo), škatli 2 (k = N) in 3 (n = P) ne morata, ne glede na skrito stran.
trditev: MAT-SS-1/osnove-logike#uganka-skatle
besedilo: »Obrneš škatli 1 (»kopalnica«) in 4 (»gladke«). Pravilo krši le kopalniška škatla z gladkimi ploščicami ($A$ = P, $B$ = N). Le pri teh dveh škatlah je to mogoče. Škatla 2 ima $A$ = N, škatla 3 pa $B$ = P: tam je implikacija pravilna ne glede na drugo stran.« -/
theorem uganka_skatle :
    (∃ n : Bool, ¬((true = true) → n = true)) ∧
    (∀ n : Bool, ((false = true) → n = true)) ∧
    (∀ k : Bool, (k = true → (true = true))) ∧
    (∃ k : Bool, ¬(k = true → (false = true))) := by decide
/-- Predpostavka trditve `uganka_skatle` se da izpolniti (škatla 3, kopalnica). -/
example := uganka_skatle.2.2.1 true rfl

/-- Razlaga 7: število vrstic tabele za n izjav je 2ⁿ (vse možne izbire vrednosti P/N za n izjav).
trditev: MAT-SS-1/osnove-logike#stevilo-vrstic
besedilo: »Pravilnostna tabela za $n$ izjav ima $2^n$ vrstic« -/
theorem stevilo_vrstic (n : ℕ) : Fintype.card (Fin n → Bool) = 2 ^ n := by simp

/-- Razlaga 7: dve izjavi 2 · 2 = 4 vrstice, tri izjave 2³ = 8 vrstic.
trditev: MAT-SS-1/osnove-logike#vrstice-2-3
besedilo: »Pri dveh izjavah je možnosti $2 \cdot 2 = 4$, pri treh pa $2^3 = 8$.« -/
theorem vrstice_2_3 : Fintype.card (Fin 2 → Bool) = 2 * 2 ∧ 2 * 2 = 4 ∧ Fintype.card (Fin 3 → Bool) = 2 ^ 3 ∧
    (2 : ℕ) ^ 3 = 8 := by simp

/-- Razlaga 7, Preveri: tabela izjave (A ∨ B) ∧ ¬C ima tri izjave, torej 8 vrstic.
trditev: MAT-SS-1/osnove-logike#preveri-vrstice
besedilo: »(Tri izjave, torej 8.)« -/
theorem preveri_vrstice : Fintype.card (Bool × Bool × Bool) = 8 := by decide

/-- Razlaga 7: ¬A ∨ B pomeni (¬A) ∨ B, ne ¬(A ∨ B); izjavi nista enakovredni (vrstica A = N, B = P).
trditev: MAT-SS-1/osnove-logike#ne-a-ali-b
besedilo: »Tako $\neg A \vee B$ pomeni $(\neg A) \vee B$, ne $\neg(A \vee B)$.« -/
theorem ne_a_ali_b_ni_ne_ali : (¬False ∨ True) ∧ ¬¬(False ∨ True) := by simp

/-- Razlaga 8 in Ustno vprašanje 2: A ∨ ¬A je tavtologija (pravilna pri vsaki vrednosti A).
trditev: MAT-SS-1/osnove-logike#tavtologija
besedilo: »**Tavtologija** je pravilna v vseh vrsticah, npr. $A \vee \neg A$.« -/
theorem tavtologija_em (A : Prop) : A ∨ ¬A := Classical.em A

/-- Razlaga 8 in Ustno vprašanje 2: A ∧ ¬A je protislovje (nepravilna pri vsaki vrednosti A).
trditev: MAT-SS-1/osnove-logike#protislovje
besedilo: »**Protislovje** je nepravilno v vseh vrsticah, npr. $A \wedge \neg A$.« -/
theorem protislovje (A : Prop) : ¬(A ∧ ¬A) := fun h => h.2 h.1

/-- Razlaga 8: v tabeli ima A ∨ ¬A same P, A ∧ ¬A pa same N.
trditev: MAT-SS-1/osnove-logike#tavtologija-tabela
besedilo: »Sestavljena izjava, ki je pravilna v **vseh** vrsticah tabele, je **tavtologija**. Primer je $A \vee \neg A$: »Deska je ravna ali ni ravna.« Izjava, ki je nepravilna v vseh vrsticah, je **protislovje**, na primer $A \wedge \neg A$.« -/
theorem tavtologija_tabela : [true, false].map (fun a => decide (a = true ∨ ¬ a = true)) = [true, true] ∧
    [true, false].map (fun a => decide (a = true ∧ ¬ a = true)) = [false, false] := by decide

/-- Razlaga 9: izjavi F in G, sestavljeni iz n izjav, sta enakovredni (enaki za vse izjave A₁, …, Aₙ) natanko tedaj, ko imata
enako vrednost v vsaki vrstici tabele (pri vsaki izbiri vrednosti P/N).
trditev: MAT-SS-1/osnove-logike#enakovredni-vrstice
besedilo: »Izjavi sta **enakovredni**, če imata v vsaki vrstici tabele enako vrednost.« -/
theorem enakovredni_vrstice (n : ℕ) (F G : (Fin n → Prop) → Prop) :
    (∀ A, F A ↔ G A) ↔ ∀ v : Fin n → Bool, (F (fun i => v i = true) ↔ G (fun i => v i = true)) := by
  classical
  refine ⟨fun h v => h _, fun h A => ?_⟩
  have e : (fun i => decide (A i) = true) = A := by funext i; simp
  have := h (fun j => decide (A j))
  rwa [e] at this

/-- Ponovitev, Postopek 4: tabela izjave F iz n izjav ima same P natanko tedaj, ko je F tavtologija, same N natanko tedaj, ko
je F protislovje; stolpca F in G sta enaka natanko tedaj, ko sta izjavi enakovredni.
trditev: MAT-SS-1/osnove-logike#tabela-odloci
besedilo: »Vse P: tavtologija; vse N: protislovje; enaka stolpca: enakovredni izjavi.« -/
theorem tabela_odloci (n : ℕ) (F G : (Fin n → Prop) → Prop) :
    ((∀ v : Fin n → Bool, F (fun i => v i = true)) ↔ ∀ A, F A) ∧
    ((∀ v : Fin n → Bool, ¬ F (fun i => v i = true)) ↔ ∀ A, ¬ F A) ∧
    ((∀ v : Fin n → Bool, (F (fun i => v i = true) ↔ G (fun i => v i = true))) ↔ ∀ A, F A ↔ G A) := by
  have a := enakovredni_vrstice n F (fun _ => True)
  have b := enakovredni_vrstice n F (fun _ => False)
  simp only [iff_true] at a; simp only [iff_false] at b
  exact ⟨a.symm, b.symm, (enakovredni_vrstice n F G).symm⟩

/-- Razlaga 9, Povzetek in Bolj natančno: A ⇒ B ≡ ¬A ∨ B.
trditev: MAT-SS-1/osnove-logike#imp-ali
besedilo: »$$A \Rightarrow B \;\equiv\; \neg A \vee B$$« -/
theorem imp_ali (A B : Prop) : (A → B) ↔ (¬A ∨ B) := imp_iff_not_or
/-- Predpostavke trditve `imp_ali` se dajo izpolniti (A = B = True). -/
example := (imp_ali True True).2 (Or.inr trivial) trivial

/-- Razlaga 9, Povzetek, Ustno vprašanje 3 in Preveri se 4: A ⇒ B ≡ ¬B ⇒ ¬A (kontrapozicija).
trditev: MAT-SS-1/osnove-logike#kontrapozicija
besedilo: »$$A \Rightarrow B \;\equiv\; \neg B \Rightarrow \neg A$$« -/
theorem kontrapozicija (A B : Prop) : (A → B) ↔ (¬B → ¬A) := not_imp_not.symm
/-- Predpostavke trditve `kontrapozicija` se dajo izpolniti (A = B = True). -/
example := (kontrapozicija True True).2 (fun h => absurd trivial h) trivial

/-- Razlaga 9: stolpci A ⇒ B, ¬B ⇒ ¬A in ¬A ∨ B se ujemajo v vseh vrsticah.
trditev: MAT-SS-1/osnove-logike#kontrapozicija-tabela
besedilo: »**Enakovredni izjavi** ($\equiv$) imata v vseh vrsticah enako vrednost: $$(A \Rightarrow B) \equiv (\neg B \Rightarrow \neg A) \equiv (\neg A \vee B)$$« -/
theorem kontrapozicija_tabela :
    vrstice2.map (fun p => decide (¬ p.2 = true → ¬ p.1 = true)) = [true, false, true, true] ∧
    vrstice2.map (fun p => decide (¬ p.1 = true ∨ p.2 = true)) = [true, false, true, true] := by decide

/-- Razlaga 9, premisli, Povzetek, Pogoste napake 4, Ustno vprašanje 3 in Preveri se 4: obrat B ⇒ A ni enakovreden A ⇒ B;
odloči vrstica A = N, B = P (A ⇒ B je P, B ⇒ A je N).
izpolnljivo: ročno – False → True je vrednost implikacije v vrstici A = N, B = P, ne predpostavka izreka
trditev: MAT-SS-1/osnove-logike#obrat
besedilo: »Ni enakovreden. V vrstici $A$ = N, $B$ = P je $A \Rightarrow B$ pravilna, $B \Rightarrow A$ pa nepravilna (predpostavka $B$ je pravilna, posledica $A$ ne).« -/
theorem obrat_ni_enakovreden : ((False → True) ∧ ¬(True → False)) ∧
    ¬ (∀ A B : Prop, (A → B) ↔ (B → A)) := by
  refine ⟨⟨fun h => h.elim, fun h => h trivial⟩, fun h => ?_⟩
  exact (h False True).mp (fun h => h.elim) trivial

/-- Bolj natančno: A ⇔ B ≡ (A ⇒ B) ∧ (B ⇒ A); ekvivalenca je implikacija v obe smeri.
trditev: MAT-SS-1/osnove-logike#ekv-obe-smeri
besedilo: »$A \Leftrightarrow B \equiv (A \Rightarrow B) \wedge (B \Rightarrow A)$. Ekvivalenca je torej implikacija v obe smeri.« -/
theorem ekv_obe_smeri (A B : Prop) : (A ↔ B) ↔ ((A → B) ∧ (B → A)) := iff_iff_implies_and_implies
/-- Predpostavke trditve `ekv_obe_smeri` se dajo izpolniti (A = B = True). -/
example := ((ekv_obe_smeri True True).1 Iff.rfl).1 trivial

/-- Bolj natančno: posredni dokaz: če iz »B ne drži« sledi »A ne drži«, je dokazan izrek »če A, potem B«.
trditev: MAT-SS-1/osnove-logike#posredni-dokaz
besedilo: »Izrek »če $A$, potem $B$« lahko dokažemo tudi tako, da pokažemo: če $B$ ne drži, ne drži niti $A$.« -/
theorem posredni_dokaz (A B : Prop) (h : ¬B → ¬A) : A → B := fun a => by_contra fun b => h b a
/-- Predpostavke trditve `posredni_dokaz` se dajo izpolniti (A: 12 je deljivo s 4, B: 12 je sodo). -/
example := posredni_dokaz (4 ∣ 12) (2 ∣ 12) (fun h => absurd (by decide) h) (by decide)

/-- Bolj natančno: izjavna forma x + 2 = 5 je pri x = 3 pravilna, pri x = 4 nepravilna.
trditev: MAT-SS-1/osnove-logike#izjavna-forma
besedilo: »pri $x = 3$ je pravilna, pri $x = 4$ nepravilna« -/
theorem izjavna_forma : ((3 : ℝ) + 2 = 5) ∧ ¬((4 : ℝ) + 2 = 5) := by norm_num

/-- Povzetek, Pogoste napake 5 in Primer 4: De Morganovi pravili.
trditev: MAT-SS-1/osnove-logike#de-morgan
besedilo: »$\neg(A \wedge B) \equiv \neg A \vee \neg B$, $\neg(A \vee B) \equiv \neg A \wedge \neg B$« -/
theorem de_morgan (A B : Prop) : (¬(A ∧ B) ↔ ¬A ∨ ¬B) ∧ (¬(A ∨ B) ↔ ¬A ∧ ¬B) :=
  ⟨not_and_or, not_or⟩

/-! ## Rešeni primeri -/

/-- Povzetek, vrstica A ⇒ B: v stolpcih PP, PN, NP, NN so vrednosti P, N, P, P.
trditev: MAT-SS-1/osnove-logike#povzetek-implikacija
besedilo: »| $A \Rightarrow B$ | P | N | P | P |« -/
theorem povzetek_implikacija :
    vrstice2.map (fun p => decide (p.1 = true → p.2 = true)) = [true, false, true, true] := by decide

/-- Povzetek, vrstica A ⇔ B: v stolpcih PP, PN, NP, NN so vrednosti P, N, N, P.
trditev: MAT-SS-1/osnove-logike#povzetek-ekvivalenca
besedilo: »| $A \Leftrightarrow B$ | P | N | N | P |« -/
theorem povzetek_ekvivalenca :
    vrstice2.map (fun p => decide (p.1 = true ↔ p.2 = true)) = [true, false, false, true] := by decide

/-- Povzetek: med štirimi vrsticami tabele je A ⇒ B nepravilna le v vrstici A = P, B = N.
trditev: MAT-SS-1/osnove-logike#povzetek-edina-vrstica
besedilo: »$A \Rightarrow B$ je N le, ko je $A$ = P in $B$ = N.« -/
theorem povzetek_edina_vrstica :
    vrstice2.filter (fun p => !decide (p.1 = true → p.2 = true)) = [(true, false)] := by decide

/-- Povzetek: vse tri izjave A ⇒ B, ¬B ⇒ ¬A in ¬A ∨ B so enakovredne za poljubni izjavi A in B.
trditev: MAT-SS-1/osnove-logike#povzetek-enakovredne
besedilo: »$$(A \Rightarrow B) \equiv (\neg B \Rightarrow \neg A) \equiv (\neg A \vee B)$$« -/
theorem povzetek_enakovredne : ∀ A B : Prop, ((A → B) ↔ (¬B → ¬A)) ∧ ((¬B → ¬A) ↔ (¬A ∨ B)) :=
  fun A B => ⟨kontrapozicija A B, (kontrapozicija A B).symm.trans (imp_ali A B)⟩
/-- Predpostavke trditve `povzetek_enakovredne` se dajo izpolniti (A = B = False). -/
example := (povzetek_enakovredne False False).2.2 (Or.inl id) id

/-- Povzetek: obrat ni enakovreden: obstaja vrstica tabele, v kateri imata A ⇒ B in B ⇒ A različni vrednosti.
trditev: MAT-SS-1/osnove-logike#povzetek-obrat
besedilo: »Obrat $B \Rightarrow A$ pa **ni** enakovreden $A \Rightarrow B$.« -/
theorem povzetek_obrat : ∃ a b : Bool, decide (a = true → b = true) ≠ decide (b = true → a = true) := by decide

/-- Povzetek, prvo De Morganovo pravilo: negacija konjunkcije je disjunkcija negacij, za poljubni izjavi.
trditev: MAT-SS-1/osnove-logike#povzetek-de-morgan1
besedilo: »$$\neg(A \wedge B) \equiv \neg A \vee \neg B$$« -/
theorem povzetek_de_morgan1 (A B : Prop) : ¬(A ∧ B) ↔ ¬A ∨ ¬B := not_and_or

/-- Povzetek, drugo De Morganovo pravilo: negacija disjunkcije je konjunkcija negacij, za poljubni izjavi.
trditev: MAT-SS-1/osnove-logike#povzetek-de-morgan2
besedilo: »$$\neg(A \vee B) \equiv \neg A \wedge \neg B$$« -/
theorem povzetek_de_morgan2 (A B : Prop) : ¬(A ∨ B) ↔ ¬A ∧ ¬B := not_or

/-- Ponovitev: za vsaki vrednosti a, b je A ⇒ B nepravilna natanko pri a = P, b = N.
trditev: MAT-SS-1/osnove-logike#ponovitev-implikacija
besedilo: »$A \Rightarrow B$ je N le pri $A$ = P, $B$ = N (na pamet)« -/
theorem ponovitev_implikacija :
    ∀ a b : Bool, decide (a = true → b = true) = false ↔ a = true ∧ b = false := by decide

/-- Ponovitev: pri vsaki izbiri vrednosti a, b imajo A ⇒ B, ¬B ⇒ ¬A in ¬A ∨ B enako vrednost.
trditev: MAT-SS-1/osnove-logike#ponovitev-enakovredne
besedilo: »$A \Rightarrow B \equiv \neg B \Rightarrow \neg A \equiv \neg A \vee B$ (na pamet)« -/
theorem ponovitev_enakovredne : ∀ a b : Bool,
    decide (a = true → b = true) = decide (¬ b = true → ¬ a = true) ∧
    decide (¬ b = true → ¬ a = true) = decide (¬ a = true ∨ b = true) := by decide

/-- Pazi na: obrat se od implikacije razlikuje v vrsticah PN in NP, kontrapozicija pa v nobeni.
trditev: MAT-SS-1/osnove-logike#ponovitev-obrat
besedilo: »Obrat $B \Rightarrow A$ ni enakovreden $A \Rightarrow B$; enakovredna je le kontrapozicija.« -/
theorem ponovitev_obrat :
    vrstice2.filter (fun p => decide (p.1 = true → p.2 = true) != decide (p.2 = true → p.1 = true)) =
      [(true, false), (false, true)] ∧
    vrstice2.filter (fun p => decide (p.1 = true → p.2 = true) != decide (¬ p.2 = true → ¬ p.1 = true)) = [] := by
  decide

/-- Pogoste napake 4: iz A ⇒ B v splošnem ne sledi B ⇒ A, obrat ni enakovreden; kontrapozicija je enakovredna vedno.
trditev: MAT-SS-1/osnove-logike#napaka-obrat
besedilo: »Iz »če $A$, potem $B$« ne sledi »če $B$, potem $A$«. Enakovredna je le kontrapozicija $\neg B \Rightarrow \neg A$.« -/
theorem napaka_obrat : ¬(∀ A B : Prop, (A → B) → (B → A)) ∧ ¬(∀ A B : Prop, (A → B) ↔ (B → A)) ∧
    ∀ a b : Bool, decide (a = true → b = true) = decide (¬ b = true → ¬ a = true) :=
  ⟨fun h => h False True (fun x => x.elim) trivial, obrat_ni_enakovreden.2, by decide⟩

/-- Pogoste napake 5: ¬(A ∧ B) ni enakovredna ¬A ∧ ¬B (vsaj za kak par izjav), je pa vedno enakovredna ¬A ∨ ¬B.
trditev: MAT-SS-1/osnove-logike#napaka-negacija
besedilo: »$\neg(A \wedge B)$ ni $\neg A \wedge \neg B$. Pri negaciji se »in« zamenja z »ali«: $\neg(A \wedge B) \equiv \neg A \vee \neg B$.« -/
theorem napaka_negacija : ¬(∀ A B : Prop, ¬(A ∧ B) ↔ ¬A ∧ ¬B) ∧ ∀ A B : Prop, ¬(A ∧ B) ↔ ¬A ∨ ¬B :=
  ⟨fun h => ((h True False).1 (fun x => x.2)).1 trivial, fun _ _ => not_and_or⟩

/-- Primer 1: A = P, B = N ⇒ A ∧ B je N, A ∨ B je P, ¬A ⇒ B je P, A ⇔ B je N.
trditev: MAT-SS-1/osnove-logike#primer1
besedilo: »Odgovor: $A \wedge B$ in $A \Leftrightarrow B$ sta nepravilni, $A \vee B$ in $\neg A \Rightarrow B$ sta pravilni.« -/
theorem primer1 (A B : Prop) (hA : A) (hB : ¬B) :
    ¬(A ∧ B) ∧ (A ∨ B) ∧ (¬A → B) ∧ ¬(A ↔ B) :=
  ⟨fun h => hB h.2, Or.inl hA, fun h => absurd hA h, fun h => hB (h.mp hA)⟩

/-- Predpostavke `primer1` se dajo izpolniti (A = True, B = False). -/
example := primer1 True False trivial id

/-- Primer 1, korak 3: ker je A pravilna, je ¬A nepravilna; implikacija s predpostavko ¬A je zato pravilna za vsako
posledico Y, torej tudi za B.
trditev: MAT-SS-1/osnove-logike#primer1-korak3
besedilo: »$\neg A$ je N, ker je $A$ pravilna. Implikacija z nepravilno predpostavko je vedno pravilna, zato je $\neg A \Rightarrow B$ **P**.« -/
theorem primer1_korak3 (A B : Prop) (hA : A) :
    ¬¬A ∧ (∀ Y : Prop, (¬A → Y) ↔ True) ∧ ((¬A → B) ↔ True) :=
  have h : ∀ Y : Prop, (¬A → Y) ↔ True := fun _ => iff_true_intro fun n => absurd hA n
  ⟨fun n => n hA, h, h B⟩
/-- Predpostavka trditve `primer1_korak3` se da izpolniti (A = True, B = False). -/
example := primer1_korak3 True False trivial

/-- Primer 1, korak 4: ekvivalenca je pravilna natanko pri enakih vrednostih; A = P in B = N sta različni, zato je N.
trditev: MAT-SS-1/osnove-logike#primer1-korak4
besedilo: »$A \Leftrightarrow B$: vrednosti sta različni, zato je ekvivalenca **N**.« -/
theorem primer1_korak4 (A B : Prop) (hA : A) (hB : ¬B) :
    (∀ a b : Bool, (a = true ↔ b = true) ↔ a = b) ∧ ¬(A ↔ B) := ⟨ekvivalenca_bool, fun h => hB (h.1 hA)⟩
/-- Predpostavke trditve `primer1_korak4` se dajo izpolniti (A = True, B = False). -/
example := primer1_korak4 True False trivial id

/-- Primer 2, formula: tabela za dve izjavi ima 2² = 4 vrstice; X ⇒ Y je N natanko pri X = P, Y = N.
trditev: MAT-SS-1/osnove-logike#primer2-formula
besedilo: »Tabela ima $2^2 = 4$ vrstice. $X \Rightarrow Y$ je N le pri $X$ = P, $Y$ = N.« -/
theorem primer2_formula : vrstice2.length = 2 ^ 2 ∧ Fintype.card (Bool × Bool) = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 ∧
    ∀ x y : Bool, decide (x = true → y = true) = false ↔ x = true ∧ y = false := by decide

/-- Primer 2: (A ∧ B) ⇒ A je tavtologija.
trditev: MAT-SS-1/osnove-logike#primer2
besedilo: »zadnji stolpec ima same P, zato je $(A \wedge B) \Rightarrow A$ tavtologija.« -/
theorem primer2 (A B : Prop) : (A ∧ B) → A := fun h => h.1
/-- Predpostavke trditve `primer2` se dajo izpolniti (A = B = True). -/
example := primer2 True True ⟨trivial, trivial⟩

/-- Primer 2, korak 2: stolpec A ∧ B je P, N, N, N, stolpec (A ∧ B) ⇒ A pa P, P, P, P.
trditev: MAT-SS-1/osnove-logike#primer2-tabela
besedilo: »| P | P | P | | P | N | P | | N | P | P | | N | N | P |« -/
theorem primer2_tabela :
    vrstice2.map (fun p => decide (p.1 = true ∧ p.2 = true)) = [true, false, false, false] ∧
    vrstice2.map (fun p => decide ((p.1 = true ∧ p.2 = true) → p.1 = true)) = [true, true, true, true] := by
  decide

/-- Primer 2, korak 3: A ∧ B je pravilna le v prvi vrstici (PP), tam je pravilna tudi A; v ostalih treh je A ∧ B nepravilna,
implikacija pa pravilna.
trditev: MAT-SS-1/osnove-logike#primer2-korak3
besedilo: »Predpostavka $A \wedge B$ je pravilna le v prvi vrstici, tam pa je pravilna tudi posledica $A$. V ostalih vrsticah je predpostavka N, zato je implikacija P.« -/
theorem primer2_korak3 :
    vrstice2.filter (fun p => decide (p.1 = true ∧ p.2 = true)) = [(true, true)] ∧ (true, true).1 = true ∧
    vrstice2.tail.map (fun p => decide (p.1 = true ∧ p.2 = true)) = [false, false, false] ∧
    vrstice2.tail.map (fun p => decide ((p.1 = true ∧ p.2 = true) → p.1 = true)) = [true, true, true] := by decide

/-- Primer 3, formula: X ⇒ Y in ¬Y ⇒ ¬X imata vedno enako vrednost, X ⇒ Y in Y ⇒ X pa ne vedno.
trditev: MAT-SS-1/osnove-logike#primer3-formula
besedilo: »$X \Rightarrow Y \;\equiv\; \neg Y \Rightarrow \neg X$ (kontrapozicija). Obrat $Y \Rightarrow X$ v splošnem ni enakovreden.« -/
theorem primer3_formula :
    (∀ x y : Bool, decide (x = true → y = true) = decide (¬ y = true → ¬ x = true)) ∧
    ¬(∀ x y : Bool, decide (x = true → y = true) = decide (y = true → x = true)) := by decide

/-- Primer 3, koraki 2–4: pravilo A ⇒ ¬B in sodelavčev obrat ¬B ⇒ A se razlikujeta v vrstici A = N, B = N
(pravilo P, obrat N), zato nista enakovredni.
izpolnljivo: ročno – False → ¬False je vrednost pravila v vrstici A = N, B = N, ne predpostavka izreka
trditev: MAT-SS-1/osnove-logike#primer3-razlika
besedilo: »Pravilo $A \Rightarrow \neg B$ ima predpostavko N, zato je pravilno. 4. Sodelavčeva poved $\neg B \Rightarrow A$ ima predpostavko P in posledico N, zato je nepravilna. Povedi torej nista enakovredni.« -/
theorem primer3_razlika : (False → ¬False) ∧ ¬(¬False → False) :=
  ⟨fun h => h.elim, fun h => h id⟩

/-- Primer 3, korak 3: če je A nepravilna (toplo je), je pravilo A ⇒ ¬B pravilno.
trditev: MAT-SS-1/osnove-logike#primer3-korak3
besedilo: »Pravilo $A \Rightarrow \neg B$ ima predpostavko N, zato je pravilno.« -/
theorem primer3_korak3 (A B : Prop) (hA : ¬A) : (A → ¬B) ↔ True := iff_true_intro fun a => absurd a hA
/-- Predpostavka trditve `primer3_korak3` se da izpolniti (A = B = False). -/
example := primer3_korak3 False False id

/-- Primer 3, korak 4: pri nepravilnih A in B je sodelavčeva poved ¬B ⇒ A nepravilna, pravilo pa pravilno, zato povedi
nista enakovredni.
trditev: MAT-SS-1/osnove-logike#primer3-korak4
besedilo: »Sodelavčeva poved $\neg B \Rightarrow A$ ima predpostavko P in posledico N, zato je nepravilna. Povedi torej nista enakovredni.« -/
theorem primer3_korak4 (A B : Prop) (hA : ¬A) (hB : ¬B) : ¬(¬B → A) ∧ ¬((A → ¬B) ↔ (¬B → A)) :=
  ⟨fun h => hA (h hB), fun h => hA (h.1 (fun _ => hB) hB)⟩
/-- Predpostavke trditve `primer3_korak4` se dajo izpolniti (A = B = False). -/
example := primer3_korak4 False False id id

/-- Primer 3, korak 5: pravilu A ⇒ ¬B je enakovredna kontrapozicija ¬¬B ⇒ ¬A, torej B ⇒ ¬A.
trditev: MAT-SS-1/osnove-logike#primer3-kontrapozicija
besedilo: »Enakovredna je kontrapozicija: $\neg(\neg B) \Rightarrow \neg A$, torej $B \Rightarrow \neg A$.« -/
theorem primer3_kontrapozicija (A B : Prop) : ((A → ¬B) ↔ (¬¬B → ¬A)) ∧ ((¬¬B → ¬A) ↔ (B → ¬A)) :=
  ⟨kontrapozicija A (¬B), by simp only [not_not]⟩
/-- Predpostavke trditve `primer3_kontrapozicija` se dajo izpolniti (A = False, B = True). -/
example := (primer3_kontrapozicija False True).2.1 (fun _ => id) trivial

/-- Primer 3, odgovor: pri temperaturi T je pravilo »če je T < 5, ne betoniramo« enakovredno povedi »če betoniramo, T ni pod 5«.
trditev: MAT-SS-1/osnove-logike#primer3-odgovor
besedilo: »Pravilu je enakovredna poved »Če betoniramo, zunaj ni pod $5\,^\circ\text{C}$.«« -/
theorem primer3_odgovor (T : ℝ) (betoniramo : Prop) :
    (T < 5 → ¬betoniramo) ↔ (betoniramo → ¬ T < 5) := ⟨fun h b t => h t b, fun h t b => h b t⟩
/-- Predpostavke trditve `primer3_odgovor` se dajo izpolniti (T = 20, betoniramo). -/
example := (primer3_odgovor 20 True).1 (fun h => absurd h (by norm_num)) trivial

/-- Primer 4, formula: za izjavi F in G, sestavljeni iz A in B, je enakovrednost za vse A in B isto kot ujemanje v štirih
vrsticah PP, PN, NP, NN; vrstic je 2² = 4.
trditev: MAT-SS-1/osnove-logike#primer4-formula
besedilo: »Izjavi sta enakovredni, če se njuna stolpca ujemata v vseh $2^2 = 4$ vrsticah.« -/
theorem primer4_formula (F G : Prop → Prop → Prop) :
    ((∀ A B, F A B ↔ G A B) ↔ (F True True ↔ G True True) ∧ (F True False ↔ G True False) ∧
      (F False True ↔ G False True) ∧ (F False False ↔ G False False)) ∧
    vrstice2.length = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 := by
  refine ⟨⟨fun h => ⟨h _ _, h _ _, h _ _, h _ _⟩, ?_⟩, rfl, rfl⟩
  rintro ⟨h1, h2, h3, h4⟩ A B
  rcases Classical.propComplete A with rfl | rfl <;> rcases Classical.propComplete B with rfl | rfl <;> assumption

/-- Primer 4 in premisli: ¬(A ∧ B) ima po vrsticah PP, PN, NP, NN vrednosti N, P, P, P, enako ¬A ∨ ¬B.
trditev: MAT-SS-1/osnove-logike#primer4
besedilo: »Stolpec je N, P, P, P, enak kot pri $\neg(A \wedge B)$. Izjavi sta enakovredni.« -/
theorem primer4_tabela :
    vrstice2.map (fun p => decide (¬(p.1 = true ∧ p.2 = true))) = [false, true, true, true] ∧
    vrstice2.map (fun p => decide (¬ p.1 = true ∨ ¬ p.2 = true)) = [false, true, true, true] := by decide

/-! ## Za maturo -/

/-- Naloga 1: A = N, B = P, C = N. Zapis brez oklepajev se bere (¬A ∧ B) ⇒ (C ∨ ¬B) (Lean ima enak vrstni red):
predpostavka je P, posledica N, zato je izjava N.
trditev: MAT-SS-1/osnove-logike#naloga1
besedilo: »Odgovor: izjava $\neg A \wedge B \Rightarrow C \vee \neg B$ je nepravilna (N).« -/
theorem naloga1 (A B C : Prop) (hA : ¬A) (hB : B) (hC : ¬C) :
    (¬A ∧ B) ∧ ¬(C ∨ ¬B) ∧ ¬(¬A ∧ B → C ∨ ¬B) := by
  have h1 : ¬A ∧ B := ⟨hA, hB⟩
  have h2 : ¬(C ∨ ¬B) := by rintro (h | h); exacts [hC h, h hB]
  exact ⟨h1, h2, fun h => h2 (h h1)⟩

/-- Predpostavke `naloga1` se dajo izpolniti (A = C = False, B = True). -/
example := naloga1 False True False id trivial id

/-- Naloga 2 a), razlaga tabele: 2² = 4 vrstice; stolpec A ⇒ B je P, N, P, P, zato je ¬(A ⇒ B) pravilna le v vrstici PN;
stolpec ¬B je N, P, N, P, zato je tudi A ∧ ¬B pravilna le v vrstici PN.
trditev: MAT-SS-1/osnove-logike#naloga2a-razlaga
besedilo: »Tabela ima $2^2 = 4$ vrstice. Implikacija $A \Rightarrow B$ je nepravilna le v vrstici $A$ = P, $B$ = N (po vrsticah P, N, P, P), zato je $\neg(A \Rightarrow B)$ pravilna le v tej vrstici. Negacija $\neg B$ je po vrsticah N, P, N, P, zato je $A \wedge \neg B$ pravilna le pri $A$ = P, $B$ = N« -/
theorem naloga2a_razlaga : vrstice2.length = 2 ^ 2 ∧ (2 : ℕ) ^ 2 = 4 ∧
    vrstice2.map (fun p => decide (p.1 = true → p.2 = true)) = [true, false, true, true] ∧
    vrstice2.filter (fun p => !decide (p.1 = true → p.2 = true)) = [(true, false)] ∧
    vrstice2.filter (fun p => decide (¬(p.1 = true → p.2 = true))) = [(true, false)] ∧
    vrstice2.map (fun p => decide (¬ p.2 = true)) = [false, true, false, true] ∧
    vrstice2.filter (fun p => decide (p.1 = true ∧ ¬ p.2 = true)) = [(true, false)] := by decide

/-- Naloga 2 a): stolpca ¬(A ⇒ B) in A ∧ ¬B sta po vrsticah PP, PN, NP, NN oba N, P, N, N.
trditev: MAT-SS-1/osnove-logike#naloga2a
besedilo: »| PP | N | N | | PN | P | P | | NP | N | N | | NN | N | N |« -/
theorem naloga2a :
    vrstice2.map (fun p => decide (¬(p.1 = true → p.2 = true))) = [false, true, false, false] ∧
    vrstice2.map (fun p => decide (p.1 = true ∧ ¬ p.2 = true)) = [false, true, false, false] := by decide

/-- Naloga 2 b) in c): ¬(A ⇒ B) ≡ A ∧ ¬B (negacija »če veter, trajekt ostane« je »veter in trajekt ne ostane«).
trditev: MAT-SS-1/osnove-logike#naloga2b
besedilo: »zato sta izjavi enakovredni: $\neg(A \Rightarrow B) \equiv A \wedge \neg B$.« -/
theorem naloga2b (A B : Prop) : ¬(A → B) ↔ A ∧ ¬B := not_imp

/-- Naloga 2 d): (A ⇒ B) ∨ (B ⇒ A) je tavtologija.
trditev: MAT-SS-1/osnove-logike#naloga2d
besedilo: »izjava $(A \Rightarrow B) \vee (B \Rightarrow A)$ je tavtologija.« -/
theorem naloga2d (A B : Prop) : (A → B) ∨ (B → A) := by
  by_cases hB : B
  · exact Or.inl (fun _ => hB)
  · exact Or.inr (fun h => absurd h hB)
/-- Predpostavke trditve `naloga2d` se dajo izpolniti (A = B = True). -/
example := (naloga2d True True).elim (fun h => h trivial) (fun h => h trivial)

/-- Naloga 2 d), utemeljitev: v vsaki vrstici je pravilna vsaj ena implikacija, stolpec disjunkcije je P, P, P, P; A ⇒ B je
nepravilna le v vrstici PN, tam pa je B ⇒ A pravilna.
trditev: MAT-SS-1/osnove-logike#naloga2d-razlaga
besedilo: »V vsaki vrstici je pravilna vsaj ena od obeh implikacij, zato je disjunkcija $(A \Rightarrow B) \vee (B \Rightarrow A)$ v vseh štirih vrsticah pravilna (P, P, P, P) in je tavtologija. Razlog: $A \Rightarrow B$ je nepravilna le pri $A$ = P in $B$ = N, takrat pa je $B \Rightarrow A$ pravilna.« -/
theorem naloga2d_razlaga :
    (∀ a b : Bool, decide (a = true → b = true) = true ∨ decide (b = true → a = true) = true) ∧
    vrstice2.map (fun p => decide ((p.1 = true → p.2 = true) ∨ (p.2 = true → p.1 = true))) =
      [true, true, true, true] ∧
    vrstice2.filter (fun p => !decide (p.1 = true → p.2 = true)) = [(true, false)] ∧
    decide (false = true → true = true) = true := by decide

/-- Ustno vprašanje 1: tabela za n izjav ima 2ⁿ vrstic; z novo izjavo se število vrstic podvoji, ker vsako vrstico za n + 1
izjav na natanko en način dobimo iz vrednosti nove izjave (P ali N) in vrstice za n izjav.
trditev: MAT-SS-1/osnove-logike#ustno1
besedilo: »Pravilnostna tabela sestavljene izjave z $n$ enostavnimi izjavami ima $2^n$ vrstic. Vsaka enostavna izjava je lahko pravilna ali nepravilna, torej ima dve možni vrednosti. Vsaka nova izjava število vrstic podvoji, saj vsako dosedanjo kombinacijo vzamemo enkrat z vrednostjo P in enkrat z vrednostjo N.« -/
theorem ustno1 (n : ℕ) : Fintype.card (Fin n → Bool) = 2 ^ n ∧ Fintype.card Bool = 2 ∧
    Fintype.card (Fin (n + 1) → Bool) = 2 * Fintype.card (Fin n → Bool) ∧
    ∀ v : Fin (n + 1) → Bool, ∃! p : Bool × (Fin n → Bool), (Fin.cons p.1 p.2 : Fin (n + 1) → Bool) = v := by
  refine ⟨by simp, rfl, by simp [pow_succ, mul_comm], fun v => ⟨(v 0, Fin.tail v), by simp, ?_⟩⟩
  rintro ⟨b, w⟩ rfl; simp

/-- Ustno vprašanje 3: implikacija in kontrapozicija se ujemata pri vseh vrednostih, obe sta nepravilni le pri A = P, B = N;
pri A = N, B = P je implikacija pravilna, obrat pa nepravilen.
trditev: MAT-SS-1/osnove-logike#ustno3
besedilo: »Kontrapozicija je implikaciji enakovredna, saj sta obe nepravilni le pri $A$ = P in $B$ = N. Obrat ni enakovreden, ker je pri $A$ = N in $B$ = P implikacija $A \Rightarrow B$ pravilna, obrat $B \Rightarrow A$ pa nepravilen.« -/
theorem ustno3 :
    (∀ a b : Bool, decide (a = true → b = true) = decide (¬ b = true → ¬ a = true)) ∧
    vrstice2.filter (fun p => !decide (p.1 = true → p.2 = true)) = [(true, false)] ∧
    vrstice2.filter (fun p => !decide (¬ p.2 = true → ¬ p.1 = true)) = [(true, false)] ∧
    decide (false = true → true = true) = true ∧ decide (true = true → false = true) = false := by decide

/-- Naloga 2 d): stolpca A ⇒ B (P, N, P, P) in B ⇒ A (P, P, N, P); disjunkcija je P, P, P, P.
trditev: MAT-SS-1/osnove-logike#naloga2d-tabela
besedilo: »| P | P | P | P | | P | N | N | P | | N | P | P | N | | N | N | P | P |« -/
theorem naloga2d_tabela :
    vrstice2.map (fun p => decide (p.2 = true → p.1 = true)) = [true, true, false, true] ∧
    vrstice2.map (fun p => decide ((p.1 = true → p.2 = true) ∨ (p.2 = true → p.1 = true))) =
      [true, true, true, true] := by decide

/-! ## Preveri se -/

/-- Preveri se 1: napačni odgovori ne držijo: implikacija z nepravilno A je pravilna (N ⇒ N), pravilna je tudi
pri A = N, B = P, kjer A in B nimata enake vrednosti in nista obe pravilni.
izpolnljivo: ročno – False → False in False → True sta vrednosti implikacije pri nepravilni predpostavki, ne predpostavki izreka
trditev: MAT-SS-1/osnove-logike#kviz1-napacni
besedilo: »Z nepravilno predpostavko implikacije ne moreš prelomiti, zato je takrat pravilna.« -/
theorem kviz1_napacni : (False → False) ∧ (False → True) := ⟨id, fun _ => trivial⟩

/-- Preveri se 1: »pravilna natanko pri enakih vrednostih« velja za ekvivalenco; implikacija je pravilna tudi pri A = N, B = P,
kjer ekvivalenca ni.
trditev: MAT-SS-1/osnove-logike#kviz1-ekvivalenca
besedilo: »To je lastnost ekvivalence $A \Leftrightarrow B$. Implikacija je pravilna tudi pri $A$ = N, $B$ = P.« -/
theorem kviz1_ekvivalenca : (∀ a b : Bool, decide (a = true ↔ b = true) = true ↔ a = b) ∧
    decide (false = true → true = true) = true ∧ decide (false = true ↔ true = true) = false := by decide

/-- Preveri se 2, napačna pot 6: vsaka izjava število vrstic podvoji, zato jih je pri treh 2³ = 8 in ne 2 · 3 = 6.
trditev: MAT-SS-1/osnove-logike#kviz2-podvoji
besedilo: »To je $2 \cdot 3$. Vsaka izjava število vrstic podvoji, zato računaš $2^3$, ne $2 \cdot 3$.« -/
theorem kviz2_podvoji :
    (∀ n : ℕ, Fintype.card (Fin (n + 1) → Bool) = 2 * Fintype.card (Fin n → Bool)) ∧
    Fintype.card (Fin 3 → Bool) = 2 ^ 3 ∧ Fintype.card (Fin 3 → Bool) ≠ 2 * 3 ∧ 2 * 3 = 6 :=
  ⟨fun n => (ustno1 n).2.2.1, by simp, by simp, rfl⟩

/-- Preveri se 2 in Ustno vprašanje 1: tabela (A ∧ B) ⇒ C ima 2³ = 8 vrstic.
trditev: MAT-SS-1/osnove-logike#kviz2
besedilo: »Tri izjave, vsaka P ali N: $2^3 = 8$ vrstic.« -/
theorem kviz2 : Fintype.card (Fin 3 → Bool) = 2 ^ 3 ∧ (2 : ℕ) ^ 3 = 8 := by simp

/-- Preveri se 3: ¬(A ∧ B) ≢ ¬A ∧ ¬B; pri A = P, B = N je prva pravilna, druga nepravilna.
trditev: MAT-SS-1/osnove-logike#kviz3
besedilo: »Negacija »razdeljena« brez menjave veznika ne da enakovredne izjave.« -/
theorem kviz3 : ¬(True ∧ False) ∧ ¬(¬True ∧ ¬False) := by simp

/-- Preveri se 4: v vrstici A = N, B = P je A ⇒ B pravilna, obrat B ⇒ A pa nepravilen.
trditev: MAT-SS-1/osnove-logike#kviz4-obrat
besedilo: »Obrat se razlikuje v vrstici $A$ = N, $B$ = P: tam je $A \Rightarrow B$ pravilna, $B \Rightarrow A$ pa ne.« -/
theorem kviz4_obrat : decide (false = true → true = true) = true ∧ decide (true = true → false = true) = false ∧
    (false, true) ∈ vrstice2.filter
      (fun p => decide (p.1 = true → p.2 = true) != decide (p.2 = true → p.1 = true)) := by decide

/-- Preveri se 4: kontrapozicija je nepravilna le v vrstici A = P, B = N, enako kot implikacija; obrat pa v vrstici A = N, B = P.
trditev: MAT-SS-1/osnove-logike#kviz4-razlaga
besedilo: »Kontrapozicija je nepravilna le pri $B$ = N in $A$ = P, tako kot implikacija. Obrat pa je nepravilen pri $A$ = N, $B$ = P.« -/
theorem kviz4_razlaga :
    vrstice2.filter (fun p => !decide (¬ p.2 = true → ¬ p.1 = true)) = [(true, false)] ∧
    vrstice2.filter (fun p => !decide (p.1 = true → p.2 = true)) = [(true, false)] ∧
    vrstice2.filter (fun p => !decide (p.2 = true → p.1 = true)) = [(false, true)] := by decide

/-- Preveri se 5: pravilo »brusiš ⇒ očala« krši le Luka (brusi, brez očal); Tine (ne brusi, očala) in Ana
(ne brusi, brez očal) ga ne kršita.
izpolnljivo: ročno – vrednosti so podatki o Tinetu, Ani in Luki; false = true pomeni »ne brusi«, ne predpostavke izreka
trditev: MAT-SS-1/osnove-logike#kviz5
besedilo: »Predpostavka je nepravilna, zato je implikacija pravilna.« -/
theorem kviz5 :
    ((false = true) → (true = true)) ∧ ((false = true) → (false = true)) ∧
    ¬((true = true) → (false = true)) := by decide

/-- Preveri se 6: izjava (A ∨ B) ⇒ C je nepravilna v 3 od 8 vrstic (pravilna v 5).
trditev: MAT-SS-1/osnove-logike#kviz6
besedilo: »Implikacija je nepravilna le, ko je predpostavka $A \vee B$ pravilna (to je v $3$ od $4$ kombinacij $A$ in $B$) in posledica $C$ nepravilna. Takih vrstic je $3 \cdot 1 = 3$, od vseh $2^3 = 8$.« -/
theorem kviz6 :
    (Finset.univ.filter (fun p : Bool × Bool × Bool => ¬((p.1 = true ∨ p.2.1 = true) → p.2.2 = true))).card = 3 ∧
    (Finset.univ.filter (fun p : Bool × Bool × Bool => ((p.1 = true ∨ p.2.1 = true) → p.2.2 = true))).card = 5 ∧
    (Finset.univ.filter (fun p : Bool × Bool => p.1 = true ∨ p.2 = true)).card = 3 ∧
    (3 : ℕ) * 1 = 3 := by decide

/-- Preveri se 6, napačna pot 4: vrstic s C = N je 4, a v tisti z A = N, B = N je izjava (A ∨ B) ⇒ C pravilna.
trditev: MAT-SS-1/osnove-logike#kviz6-vse-c
besedilo: »To so vse vrstice s $C$ = N. Pri $A$ = N in $B$ = N je predpostavka nepravilna, zato je implikacija tam pravilna.« -/
theorem kviz6_vse_c :
    (Finset.univ.filter (fun p : Bool × Bool × Bool => p.2.2 = false)).card = 4 ∧
    decide (false = true ∨ false = true) = false ∧
    decide ((false = true ∨ false = true) → false = true) = true := by decide

/-- Preveri se 6, napačna pot 5: izjava (A ∨ B) ⇒ C je pravilna v 5 vrsticah, nepravilna pa v 3.
trditev: MAT-SS-1/osnove-logike#kviz6-pravilne
besedilo: »To je število vrstic, v katerih je izjava pravilna. Vprašanje sprašuje po nepravilnih.« -/
theorem kviz6_pravilne :
    (Finset.univ.filter (fun p : Bool × Bool × Bool => decide ((p.1 = true ∨ p.2.1 = true) → p.2.2 = true) = true)).card =
      5 ∧
    (Finset.univ.filter (fun p : Bool × Bool × Bool => decide ((p.1 = true ∨ p.2.1 = true) → p.2.2 = true) = false)).card =
      3 := by decide

/-- RACUN: 2² = 4 in 2³ = 8.
pomozno – vrstica bloka RACUN, ki ni vidno besedilo -/
theorem racun : (2 : ℕ) ^ 2 = 4 ∧ (2 : ℕ) ^ 3 = 8 := by norm_num

end Evklid.Lekcije.MAT_SS_1.OsnoveLogike
