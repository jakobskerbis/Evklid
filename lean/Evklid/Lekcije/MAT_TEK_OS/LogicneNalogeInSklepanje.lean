/-
vir: content/lessons/MAT-TEK-OS/logicne-naloge-in-sklepanje.md
sha256: fbbd3910652d69bdfdd0d3c269e4f827bab28e5d387ca809cafd37bc6e4e614d
Model: prebivalec otoka je `Bool` (`true` vitez, `false` oproda); da oseba v izreče izjavo p, pomeni `Rece v p`: v je vitez
natanko tedaj, ko je p resnična. Mreža »kdo ima kaj« je bijekcija med osebami in predmeti (vsak ima natanko enega, vsak
predmet natanko enega lastnika); sorodstvo, skupna pot in starost so poljubne relacije, v katerih nihče ni v relaciji sam s
sabo. Pri vazi in torti je krivec eden od otrok, izjave so predikati o krivcu, štejejo se resnične oziroma lažne.
Ni v Leanu: zgodbe, simulacija, risba drevesa in mreže, nasveti (»podčrtaj«, »začni z najmočnejšo izjavo«, »poišči par
nasprotnih izjav«, »preveri vse izjave«), kdaj se tabela splača, »Zapri okno!« ni izjava in glavno mesto (jezik in dejstva);
korak 2 Primera 2 je sam namig (2); vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.LogicneNalogeInSklepanje

open Finset

/-- Oseba v (vitez = true, oproda = false) izreče izjavo p: vitez govori resnico, oproda laže. -/
abbrev Rece (v : Bool) (p : Prop) : Prop := v = true ↔ p

/-- Osebe iz Primera 2. -/
inductive Oseba | ana | bor | cene deriving DecidableEq

instance : Fintype Oseba := ⟨{.ana, .bor, .cene}, fun x => by cases x <;> decide⟩

/-- Živali iz Primera 2. -/
inductive Zival | pes | macka | papiga deriving DecidableEq

instance : Fintype Zival := ⟨{.pes, .macka, .papiga}, fun x => by cases x <;> decide⟩

/-- Rešitev Primera 2 kot bijekcija: Ana psa, Bor papigo, Cene mačko. -/
def resitev : Oseba ≃ Zival where
  toFun | .ana => .pes | .bor => .papiga | .cene => .macka
  invFun | .pes => .ana | .papiga => .bor | .macka => .cene
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

/-- Otroci iz Primera 3. -/
inductive Otrok | jan | kaja | luka | nina deriving DecidableEq

instance : Fintype Otrok := ⟨{.jan, .kaja, .luka, .nina}, fun x => by cases x <;> decide⟩

/-- Primer 3: ali je izjava otroka o resnična, če je vazo razbil k. -/
def izjava (k : Otrok) : Otrok → Bool
  | .jan => k = .kaja
  | .kaja => k = .nina
  | .luka => k ≠ .luka
  | .nina => ¬ (k = .nina)

/-- Primer 3: otroci, ki govorijo resnico, če je krivec k. -/
def resnicne (k : Otrok) : Finset Otrok := univ.filter fun o => izjava k o = true

/-- Bratje iz zadnjega vprašanja. -/
inductive Brat | jure | miha | tine deriving DecidableEq

instance : Fintype Brat := ⟨{.jure, .miha, .tine}, fun x => by cases x <;> decide⟩

/-- Zadnje vprašanje: ali je izjava brata resnična, če je torto pojedel k. -/
def izjavaBrata (k : Brat) : Brat → Bool
  | .jure => k ≠ .jure
  | .miha => k = .jure
  | .tine => k = .miha

/-- Zadnje vprašanje: bratje, ki lažejo, če je torto pojedel k. -/
def lazejo (k : Brat) : Finset Brat := univ.filter fun b => izjavaBrata k b = false

/-- Število vitezov med tremi osebami. -/
def vitezov (A B C : Bool) : ℕ := A.toNat + B.toNat + C.toNat

/-! ## Razlaga -/

/-- Razlaga 1: 7 ni sodo.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#sedem-ni-sodo
besedilo: »»$7$ je sodo število« je lažna izjava.« -/
theorem sedem_ni_sodo : ¬ Even 7 := by decide

/-- Razlaga 2 (tabela): zanikanje »oba oprodi«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#zanikanje-oba
besedilo: »| Oba sva oprodi. | Vsaj eden od naju je vitez. |« -/
theorem zanikanje_oba : ∀ A B : Bool, ¬ (A = false ∧ B = false) ↔ A = true ∨ B = true := by decide

/-- Razlaga 2 (tabela): zanikanje »vsi so prišli«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#zanikanje-vsi
besedilo: »| Vsi so prišli. | Vsaj eden ni prišel. |« -/
theorem zanikanje_vsi {α : Type*} (prisel : α → Prop) : (¬ ∀ x, prisel x) ↔ ∃ x, ¬ prisel x := not_forall

/-- Razlaga 2 (tabela): zanikanje »vsaj eden je lagal«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#zanikanje-vsaj-eden
besedilo: »| Vsaj eden je lagal. | Nihče ni lagal. |« -/
theorem zanikanje_vsaj_eden {α : Type*} (lagal : α → Prop) : (¬ ∃ x, lagal x) ↔ ∀ x, ¬ lagal x := not_exists

/-- Razlaga 2 (tabela): zanikanje »natanko eden je kriv«: krivih je 0 ali več kot eden.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#zanikanje-natanko-eden
besedilo: »| Natanko eden je kriv. | Krivih je $0$ ali več kot eden. |« -/
theorem zanikanje_natanko_eden {α : Type*} [Fintype α] (kriv : α → Prop) [DecidablePred kriv] :
    (¬ ∃! x, kriv x) ↔ #(univ.filter kriv) = 0 ∨ 1 < #(univ.filter kriv) := by
  have h : (∃! x, kriv x) ↔ #(univ.filter kriv) = 1 := by
    rw [card_eq_one]
    constructor
    · rintro ⟨x, hx, hu⟩
      exact ⟨x, by ext y; simp only [mem_filter, Finset.mem_univ, true_and, mem_singleton]
                   exact ⟨hu y, fun e => e ▸ hx⟩⟩
    · rintro ⟨x, hx⟩
      have hm (y : α) : kriv y ↔ y = x := by
        have := Finset.ext_iff.mp hx y
        simpa using this
      exact ⟨x, (hm x).mpr rfl, fun y hy => (hm y).mp hy⟩
  rw [h]; omega

/-- Razlaga 2: »oba viteza« ni zanikanje »oba oprodi«: pri enem vitezu in enem oprodi nista resnični ne ena ne druga.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#ni-oba-viteza
besedilo: »Zanikanje izjave »Oba sva oprodi« **ni** »Oba sva viteza«. Med njima je še možnost, da je en vitez in en oproda.« -/
theorem ni_oba_viteza : (¬ ∀ A B : Bool, ¬ (A = false ∧ B = false) ↔ (A = true ∧ B = true)) ∧
    ∀ A B : Bool, A ≠ B ↔ ¬ (A = false ∧ B = false) ∧ ¬ (A = true ∧ B = true) := by decide

/-- Razlaga 3: vitezova izjava je resnična, oprodova lažna.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kljucno-pravilo
besedilo: »Ključno pravilo: če je govorec vitez, je njegova izjava resnična; če je oproda, je njegova izjava lažna.« -/
theorem kljucno_pravilo (v : Bool) (p : Prop) : Rece v p ↔ (v = true → p) ∧ (v = false → ¬ p) := by
  cases v <;> simp [Rece]

example := (kljucno_pravilo true (Even 8)).mp (by decide)

/-- Razlaga 3 (premisli): izjave »Jaz sem oproda« ne more izreči ne vitez ne oproda.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#jaz-sem-oproda
besedilo: »Ne more. Vitez bi s tem lagal, česar vitez ne počne. Oproda bi s tem povedal resnico. Kdor to reče, ni z otoka.« -/
theorem jaz_sem_oproda : ∀ v : Bool, ¬ Rece v (v = false) := by decide

/-- Razlaga 3: »Jaz sem vitez« lahko reče vsak.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#jaz-sem-vitez
besedilo: »Obratno pa izjavo »Jaz sem vitez« lahko reče vsak: vitez po resnici, oproda z lažjo.« -/
theorem jaz_sem_vitez : ∀ v : Bool, Rece v (v = true) := by decide

/-- Razlaga 4 (predpostavi in preveri): če iz »je vitez« sledi protislovje (neka izjava in njeno zanikanje), je oproda.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#protislovje
besedilo: »Če prideš do **protislovja** (nečesa, kar je hkrati res in ni res), je bila predpostavka napačna, torej je ta oseba oproda.« -/
theorem protislovje (v : Bool) (q : Prop) (h : v = true → q ∧ ¬ q) : v = false := by
  cases v
  · rfl
  · exact absurd (h rfl).1 (h rfl).2

example := protislovje false (1 = 1) (by simp)

/-- Razlaga 5: za dve osebi so štiri možnosti.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#stiri-moznosti
besedilo: »Vsaka oseba je vitez (V) ali oproda (O). Za dve osebi so možnosti štiri: VV, VO, OV, OO.« -/
theorem stiri_moznosti : (∀ v : Bool, v = true ∨ v = false) ∧
    (univ : Finset (Bool × Bool)) = {(true, true), (true, false), (false, true), (false, false)} ∧
    Fintype.card (Bool × Bool) = 4 := by decide

/-- Tabela, vrstica VV: izjava ni resnična, vitez bi lagal.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#vrstica-vv
besedilo: »| V | V | ne | ✗ (vitez bi lagal) |« -/
theorem vrstica_VV : ¬ (true = false ∧ true = false) ∧ ¬ Rece true (true = false ∧ true = false) := by decide

/-- Tabela, vrstica VO: izjava ni resnična, vitez bi lagal.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#vrstica-vo
besedilo: »| V | O | ne | ✗ (vitez bi lagal) |« -/
theorem vrstica_VO : ¬ (true = false ∧ false = false) ∧ ¬ Rece true (true = false ∧ false = false) := by decide

/-- Tabela, vrstica OV: izjava ni resnična, oproda laže, skladno.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#vrstica-ov
besedilo: »| O | V | ne | ✓ (oproda laže) |« -/
theorem vrstica_OV : ¬ (false = false ∧ true = false) ∧ Rece false (false = false ∧ true = false) := by decide

/-- Tabela, vrstica OO: izjava je resnična, oproda bi govoril resnico.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#vrstica-oo
besedilo: »| O | O | da | ✗ (oproda bi govoril resnico) |« -/
theorem vrstica_OO : (false = false ∧ false = false) ∧ ¬ Rece false (false = false ∧ false = false) := by decide

/-- Razlaga 5: skladna je natanko ena vrstica.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#ostane-ena-vrstica
besedilo: »Ostane ena vrstica: A je oproda, B je vitez.« -/
theorem ostane_ena_vrstica :
    ((univ : Finset (Bool × Bool)).filter fun x => Rece x.1 (x.1 = false ∧ x.2 = false)) = {(false, true)} := by decide

/-- Razlaga 5 (premisli): vsaka nova oseba podvoji število vrstic; za n oseb jih je 2^n, za 3 osebe 8, za 4 osebe 16.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#stevilo-vrstic
besedilo: »Vsaka nova oseba vsako vrstico razcepi na dve (V ali O), zato se število vrstic podvoji: $3$ osebe dajo $8$ vrstic, $4$ osebe $16$.« -/
theorem stevilo_vrstic : (∀ n : ℕ, Fintype.card (Fin (n + 1) → Bool) = 2 * Fintype.card (Fin n → Bool)) ∧
    Fintype.card (Fin 3 → Bool) = 8 ∧ Fintype.card (Fin 4 → Bool) = 16 := by
  refine ⟨fun n => ?_, by simp, by simp⟩
  simp [pow_succ, mul_comm]

/-- Razlaga 6 (mreža): ✓ v polju (o, p) da ✗ drugod v vrstici in stolpcu; če v vrstici ali stolpcu ostane eno samo polje
brez ✗, je tam ✓.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#mreza
besedilo: »Ko v polje vpišeš ✓, v isti vrstici in istem stolpcu povsod vpiši ✗, ker ima vsak natanko en predmet in vsak predmet natanko enega lastnika. Če v vrstici ali stolpcu ostane eno samo prazno polje, vanj sodi ✓.« -/
theorem mreza {O P : Type*} (f : O ≃ P) (o : O) (p : P) :
    (f o = p → (∀ q, q ≠ p → f o ≠ q) ∧ ∀ u, u ≠ o → f u ≠ p) ∧
      ((∀ q, q ≠ p → f o ≠ q) → f o = p) ∧ ((∀ u, u ≠ o → f u ≠ p) → f o = p) := by
  refine ⟨?_, fun h => ?_, fun h => ?_⟩
  · rintro rfl; exact ⟨fun q hq e => hq e.symm, fun u hu e => hu (f.injective e)⟩
  · by_contra hc; exact h _ hc rfl
  · by_contra hc
    refine h (f.symm p) (fun e => hc ?_) (f.apply_symm_apply p)
    rw [← e, f.apply_symm_apply]

example := (mreza resitev .ana .pes).1 rfl

/-- Razlaga 6 (skriti podatek): nihče ne hodi sam s sabo, zato Cene, ki hodi z lastnikom psa, nima psa.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#skriti-podatek
besedilo: »»Cene in lastnik psa hodita skupaj v šolo« pove, da Cene nima psa, saj ne hodi sam s sabo.« -/
theorem skriti_podatek (f : Oseba ≃ Zival) (hodita : Oseba → Oseba → Prop) (hs : ∀ o, ¬ hodita o o)
    (h : hodita .cene (f.symm .pes)) : f .cene ≠ .pes := by
  intro e; rw [← e, f.symm_apply_apply] at h; exact hs _ h

example := skriti_podatek resitev (· ≠ ·) (by simp) (by decide)

/-! ## Primer 1 -/

/-- Primer 1, korak 1: A je vitez vodi v protislovje.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-1-ni-vitez
besedilo: »Predpostavimo, da je A vitez. Potem je izjava resnična, torej je tudi A oproda. To je protislovje, zato A ni vitez.« -/
theorem primer1_ni_vitez (A B : Bool) (h : Rece A (A = false ∧ B = false)) : (A = true → A = false) ∧ A ≠ true := by
  revert A B; decide

example := primer1_ni_vitez false true (by decide)

/-- Primer 1, korak 2: A je oproda, izjava lažna.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-1-oproda
besedilo: »A je torej oproda in njegova izjava je lažna.« -/
theorem primer1_oproda (A B : Bool) (h : Rece A (A = false ∧ B = false)) :
    A = false ∧ ¬ (A = false ∧ B = false) := by
  revert A B; decide

example := primer1_oproda false true (by decide)

/-- Primer 1, korak 3: iz zanikanja in tega, da A ni vitez, sledi, da je vitez B.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-1-b
besedilo: »Zanikanje izjave »Oba sva oprodi« je »Vsaj eden od naju je vitez«. Ker A ni vitez, je vitez B.« -/
theorem primer1_B : (∀ A B : Bool, ¬ (A = false ∧ B = false) ↔ A = true ∨ B = true) ∧
    ∀ A B : Bool, A = true ∨ B = true → A ≠ true → B = true := by decide

example := primer1_B.2 false true (by decide) (by decide)

/-- Primer 1, odgovor: edina rešitev.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-1-odgovor
besedilo: »Odgovor: A je oproda, B je vitez.« -/
theorem primer1_odgovor : ∀ A B : Bool, Rece A (A = false ∧ B = false) ↔ A = false ∧ B = true := by decide

/-! ## Primer 2 -/

/-- Primer 2, korak 1: lastnik mačke je Anin bratranec, nihče ni svoj bratranec.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-ana-macka
besedilo: »Iz (1): Ana ni svoj bratranec, zato nima mačke.« -/
theorem primer2_ana_macka (f : Oseba ≃ Zival) (bratranec : Oseba → Oseba → Prop) (hb : ∀ o, ¬ bratranec o o)
    (h1 : bratranec (f.symm .macka) .ana) : f .ana ≠ .macka := by
  intro e; rw [← e, f.symm_apply_apply] at h1; exact hb _ h1

example := primer2_ana_macka resitev (· ≠ ·) (by simp) (by decide)

/-- Primer 2, korak 3: Cene hodi v šolo z lastnikom psa.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-cene-pes
besedilo: »Iz (3): Cene ne hodi sam s sabo, zato nima psa.« -/
theorem primer2_cene_pes (f : Oseba ≃ Zival) (hodita : Oseba → Oseba → Prop) (hs : ∀ o, ¬ hodita o o)
    (h3 : hodita .cene (f.symm .pes)) : f .cene ≠ .pes := skriti_podatek f hodita hs h3

example := primer2_cene_pes resitev (· ≠ ·) (by simp) (by decide)

/-- Primer 2, korak 4: Bor in Cene nimata psa, zato ga ima Ana (in nima papige).
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-ana-pes
besedilo: »V stolpcu »pes« je ostalo le eno prazno polje, zato ima psa Ana. Ana–pes: ✓, Ana–papiga: ✗.« -/
theorem primer2_ana_pes (f : Oseba ≃ Zival) (h2 : f .bor ≠ .pes) (h3 : f .cene ≠ .pes) :
    f .ana = .pes ∧ f .ana ≠ .papiga := by
  have h : f .ana = .pes := (mreza f .ana .pes).2.2 fun u hu => by cases u <;> simp_all
  exact ⟨h, by rw [h]; decide⟩

example := primer2_ana_pes resitev (by decide) (by decide)

/-- Primer 2, korak 5: lastnik papige je starejši od Ceneta, zato Cene nima papige; psa ima Ana, zato ima Cene mačko.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-cene-macka
besedilo: »Iz (4): Cene ni starejši od samega sebe, zato nima papige. Cene–papiga: ✗, torej Cene–mačka: ✓.« -/
theorem primer2_cene_macka (f : Oseba ≃ Zival) (starejsi : Oseba → Oseba → Prop) (hs : ∀ o, ¬ starejsi o o)
    (h4 : starejsi (f.symm .papiga) .cene) (ha : f .ana = .pes) : f .cene ≠ .papiga ∧ f .cene = .macka := by
  have h : f .cene ≠ .papiga := by
    intro e; rw [← e, f.symm_apply_apply] at h4; exact hs _ h4
  have h' : f .cene ≠ .pes := (((mreza f .ana .pes).1 ha).2 .cene (by decide))
  refine ⟨h, ?_⟩
  cases e : f .cene <;> simp_all

example := primer2_cene_macka resitev (· ≠ ·) (by simp) (by decide) rfl

/-- Primer 2, korak 6: Boru ostane papiga; razporeditev izpolni vse štiri namige (z relacijami, ki namige dopuščajo).
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-bor-papiga
besedilo: »Boru ostane papiga. Noben namig ni kršen.« -/
theorem primer2_bor_papiga : (∀ f : Oseba ≃ Zival, f .ana = .pes → f .cene = .macka → f .bor = .papiga) ∧
    resitev .bor = .papiga ∧ resitev.symm .macka ≠ .ana ∧ resitev .bor ≠ .pes ∧ resitev.symm .pes ≠ .cene ∧
    resitev.symm .papiga ≠ .cene := by
  refine ⟨fun f ha hc => ?_, by decide, by decide, by decide, by decide, by decide⟩
  exact (mreza f .bor .papiga).2.2 fun u hu => by cases u <;> simp_all

example := primer2_bor_papiga.1 resitev rfl rfl

/-- Primer 2, odgovor: iz štirih namigov sledi natanko ena razporeditev.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-2-odgovor
besedilo: »Odgovor: Ana ima psa, Bor papigo, Cene mačko.« -/
theorem primer2_odgovor (f : Oseba ≃ Zival) (bratranec hodita starejsi : Oseba → Oseba → Prop)
    (hb : ∀ o, ¬ bratranec o o) (hh : ∀ o, ¬ hodita o o) (hs : ∀ o, ¬ starejsi o o)
    (h1 : bratranec (f.symm .macka) .ana) (h2 : f .bor ≠ .pes) (h3 : hodita .cene (f.symm .pes))
    (h4 : starejsi (f.symm .papiga) .cene) :
    f .ana ≠ .macka ∧ f .ana = .pes ∧ f .bor = .papiga ∧ f .cene = .macka := by
  have ha := (primer2_ana_pes f h2 (primer2_cene_pes f hodita hh h3)).1
  have hc := (primer2_cene_macka f starejsi hs h4 ha).2
  exact ⟨primer2_ana_macka f bratranec hb h1, ha, primer2_bor_papiga.1 f ha hc, hc⟩

/- Priča z leti: Ana 11, Bor 12, Cene 10. -/
example := primer2_odgovor resitev (· ≠ ·) (· ≠ ·)
  (fun x y => (match y with | .ana => 11 | .bor => 12 | .cene => 10 : ℕ) < match x with | .ana => 11 | .bor => 12 | .cene => 10)
  (by simp) (by simp) (by simp) (by decide) (by decide) (by decide) (by decide)

/-! ## Primer 3 -/

/-- Primer 3, korak 1: med Kajino in Ninino izjavo je vedno resnična natanko ena.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-par
besedilo: »Če je Kajina izjava resnična, je Ninina lažna; če je Kajina lažna, je Ninina resnična. Med njima je torej vedno **natanko ena** resnična izjava.« -/
theorem primer3_par : ∀ k, (izjava k .kaja = true → izjava k .nina = false) ∧
    (izjava k .kaja = false → izjava k .nina = true) ∧
    #((resnicne k).filter fun o => o = .kaja ∨ o = .nina) = 1 := by decide

example := (primer3_par Otrok.luka).2.1 (by decide)

/-- Primer 3, korak 2: če je resnična natanko ena izjava, je Kajina ali Ninina, Janova in Lukova pa sta lažni.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-lazni
besedilo: »Resnična je le ena izjava, in ta je pri Kaji ali Nini. Zato sta Janova in Lukova izjava lažni.« -/
theorem primer3_lazni : ∀ k, #(resnicne k) = 1 → (resnicne k ⊆ {.kaja, .nina}) ∧
    izjava k .jan = false ∧ izjava k .luka = false := by decide

example := primer3_lazni Otrok.luka (by decide)

/-- Primer 3, korak 3: lažna Lukova izjava pomeni, da je krivec Luka.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-luka
besedilo: »Lukova izjava »Jaz je nisem razbil« je lažna, torej je vazo razbil Luka.« -/
theorem primer3_luka : ∀ k, izjava k .luka = false → k = .luka := by decide

example := primer3_luka Otrok.luka (by decide)

/-- Primer 3, korak 4: preizkus za krivca Luko.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-preveri
besedilo: »Preverimo: Jan (»Kaja«) laže, Kaja (»Nina«) laže, Luka laže, Nina (»Kaja laže«) govori resnico. Resnična je natanko ena izjava.« -/
theorem primer3_preveri : izjava .luka .jan = false ∧ izjava .luka .kaja = false ∧ izjava .luka .luka = false ∧
    izjava .luka .nina = true ∧ #(resnicne .luka) = 1 := by decide

/-- Primer 3, tabela: krivec Jan.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-vrstica-jan
besedilo: »| Jan | Luka, Nina | $2$ | ✗ |« -/
theorem primer3_vrstica_jan : resnicne .jan = {.luka, .nina} ∧ #(resnicne .jan) = 2 ∧ 2 ≠ 1 := by decide

/-- Primer 3, tabela: krivka Kaja.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-vrstica-kaja
besedilo: »| Kaja | Jan, Luka, Nina | $3$ | ✗ |« -/
theorem primer3_vrstica_kaja : resnicne .kaja = {.jan, .luka, .nina} ∧ #(resnicne .kaja) = 3 ∧ 3 ≠ 1 := by decide

/-- Primer 3, tabela: krivec Luka.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-vrstica-luka
besedilo: »| Luka | Nina | $1$ | ✓ |« -/
theorem primer3_vrstica_luka : resnicne .luka = {.nina} ∧ #(resnicne .luka) = 1 := by decide

/-- Primer 3, tabela: krivka Nina.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-vrstica-nina
besedilo: »| Nina | Kaja, Luka | $2$ | ✗ |« -/
theorem primer3_vrstica_nina : resnicne .nina = {.kaja, .luka} ∧ #(resnicne .nina) = 2 ∧ 2 ≠ 1 := by decide

/-- Primer 3, odgovor: natanko ena resnična izjava je natanko pri krivcu Luki.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-3-odgovor
besedilo: »Odgovor: vazo je razbil Luka.« -/
theorem primer3_odgovor : ∀ k, #(resnicne k) = 1 ↔ k = .luka := by decide

/-! ## Primer 4 -/

/-- Primer 4, korak 1: C reče »B in jaz sva iste vrste«; v obeh primerih je B vitez.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-4-b
besedilo: »Izjava C: če je C vitez, sta B in C iste vrste, torej je B vitez. Če je C oproda, je izjava lažna, torej sta B in C različna, in spet je B vitez. V obeh primerih je **B vitez**.« -/
theorem primer4_B : ∀ B C : Bool, Rece C (B = C) → (C = true → B = C ∧ B = true) ∧
    (C = false → B ≠ C ∧ B = true) ∧ B = true := by decide

example := primer4_B true true (by decide)

/-- Primer 4, korak 2: vitez B reče »A je oproda«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-4-a
besedilo: »B govori resnico, zato je **A oproda**.« -/
theorem primer4_A : ∀ A B : Bool, B = true → Rece B (A = false) → A = false := by decide

example := primer4_A false true (by decide) (by decide)

/-- Primer 4, korak 3: oproda A reče »med nami je natanko en vitez«, zato število vitezov ni 1.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-4-stevilo
besedilo: »A laže, torej število vitezov **ni** $1$.« -/
theorem primer4_stevilo : ∀ A B C : Bool, A = false → Rece A (vitezov A B C = 1) → vitezov A B C ≠ 1 := by decide

example := primer4_stevilo false true true (by decide) (by decide)

/-- Primer 4, rešitev: vse tri izjave so skladne natanko pri A oproda, B in C viteza; pri C oproda bi bil vitez en sam.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#primer-4-resitev
besedilo: »B je že gotovo vitez. Če bi bil C oproda, bi bil vitez natanko eden in A bi govoril resnico, kar ni mogoče. Torej je C vitez. Odgovor: A je oproda, B in C sta viteza. Preverba: viteza sta $2$, zato A res laže; B pove resnico o A; C pove resnico, ker sta B in C oba viteza.« -/
theorem primer4_resitev : (∀ A B C : Bool, (Rece A (vitezov A B C = 1) ∧ Rece B (A = false) ∧ Rece C (B = C)) ↔
      A = false ∧ B = true ∧ C = true) ∧ vitezov false true false = 1 ∧ vitezov false true true = 2 ∧
    ¬ Rece false (vitezov false true false = 1) := by decide

/-! ## Pogoste napake -/

/-- Pogoste napake 1: zanikanje dopušča enega viteza in enega oprodo; splošno zanikanje »vsi«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#napaka-zanikanje
besedilo: »Napačno, ker je zanikanje »vsaj eden je vitez«, kar dopušča tudi enega viteza in enega oprodo. Popravek: zanikanje »vsi so …« je »vsaj eden ni …«.« -/
theorem napaka_zanikanje : (∀ A B : Bool, ¬ (A = false ∧ B = false) ↔ A = true ∨ B = true) ∧
    (true = true ∨ false = true) ∧ ∀ (α : Type) (p : α → Prop), (¬ ∀ x, p x) ↔ ∃ x, ¬ p x :=
  ⟨by decide, by decide, fun _ _ => not_forall⟩

/-- Pogoste napake 2: »Jaz sem vitez« lahko reče tudi oproda.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#napaka-jaz-sem-vitez
besedilo: »To izjavo lahko reče tudi oproda, saj laže.« -/
theorem napaka_jaz_sem_vitez : Rece false (false = true) ∧ ¬ (false = true) := by decide

/-- Pogoste napake 4: če laže natanko eden, vsi drugi govorijo resnico; pri »vsaj eden« jih lahko laže več.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#natanko-in-vsaj
besedilo: »»Natanko eden laže« pomeni, da vsi drugi govorijo resnico; »vsaj eden« dovoli več lažnivcev.« -/
theorem natanko_in_vsaj : (∀ (α : Type) (laze : α → Prop), (∃! x, laze x) ↔ ∃ x, laze x ∧ ∀ y, y ≠ x → ¬ laze y) ∧
    ∃ laze : Fin 3 → Bool, (∃ x, laze x = true) ∧ #(univ.filter fun x => laze x = true) = 2 := by
  refine ⟨fun α laze => ?_, ![true, true, false], by decide, by decide⟩
  constructor
  · rintro ⟨x, hx, hu⟩; exact ⟨x, hx, fun y hy h => hy (hu y h)⟩
  · rintro ⟨x, hx, hu⟩; exact ⟨x, hx, fun y hy => by_contra fun h => hu y h hy⟩

example := (natanko_in_vsaj.1 (Fin 3) (fun x => x = 0)).mp ⟨0, rfl, fun _ h => h⟩

/-! ## Povzetek -/

/-- Povzetek: zanikanji »vsi« in »vsaj eden«.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#povzetek-zanikanje
besedilo: »Zanikanje: »vsi/oba« → »vsaj eden ni«; »vsaj eden« → »nihče«.« -/
theorem povzetek_zanikanje {α : Type*} (p : α → Prop) :
    ((¬ ∀ x, p x) ↔ ∃ x, ¬ p x) ∧ ((¬ ∃ x, p x) ↔ ∀ x, ¬ p x) := ⟨not_forall, not_exists⟩

/-- Povzetek: »Jaz sem oproda« ne reče nihče, »Jaz sem vitez« lahko vsak.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#povzetek-jaz
besedilo: »Izjave »Jaz sem oproda« ne more reči nihče; »Jaz sem vitez« ne pove ničesar.« -/
theorem povzetek_jaz : (¬ ∃ v : Bool, Rece v (v = false)) ∧ ∀ v : Bool, Rece v (v = true) := by decide

/-- Povzetek: n oseb da 2 · 2 ⋯ 2 (n-krat) vrstic, 3 osebe 8.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#povzetek-tabela
besedilo: »Tabela vseh možnosti: $n$ oseb da $2 \cdot 2 \cdots 2$ ($n$-krat) vrstic; za $3$ osebe $8$.« -/
theorem povzetek_tabela : (∀ n : ℕ, Fintype.card (Fin n → Bool) = (List.replicate n 2).prod) ∧
    Fintype.card (Fin 3 → Bool) = 8 := by
  refine ⟨fun n => by simp, by simp⟩

/-- Povzetek (mreža): ✓ v polju (o, p) da ✗ drugod v vrstici in stolpcu.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#povzetek-mreza
besedilo: »Mreža »kdo ima kaj«: ✓ v polju pomeni ✗ v vrstici in stolpcu;« -/
theorem povzetek_mreza {O P : Type*} (f : O ≃ P) (o : O) (p : P) (h : f o = p) :
    (∀ q, q ≠ p → f o ≠ q) ∧ ∀ u, u ≠ o → f u ≠ p := (mreza f o p).1 h

example := povzetek_mreza resitev Oseba.ana Zival.pes rfl

/-! ## Drugače -/

/-- Na sliki: pri treh osebah je 8 listov (razporeditev V/O).
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#osem-listov
besedilo: »Pri treh osebah ima drevo $8$ listov« -/
theorem osem_listov : Fintype.card (Bool × Bool × Bool) = 8 := by decide

/-- Bolj natančno: De Morganova zakona; oproda z izjavo »A in B sta viteza« pove le, da vsaj eden ni vitez.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#de-morgan
besedilo: »Zanikanje »$p$ in $q$« je »ne $p$ ali ne $q$«; zanikanje »$p$ ali $q$« je »ne $p$ in ne $q$«. Zato oproda, ki reče »A in B sta viteza«, pove le, da vsaj eden od njiju **ni** vitez.« -/
theorem de_morgan (p q : Prop) : (¬ (p ∧ q) ↔ ¬ p ∨ ¬ q) ∧ (¬ (p ∨ q) ↔ ¬ p ∧ ¬ q) ∧
    ∀ A B : Bool, Rece false (A = true ∧ B = true) ↔ A ≠ true ∨ B ≠ true :=
  ⟨not_and_or, not_or, by decide⟩

/-- Bolj natančno: »X in jaz sva iste vrste« lahko izreče kdor koli natanko tedaj, ko je X vitez.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#iste-vrste
besedilo: »če kdo reče »X in jaz sva iste vrste«, je X gotovo vitez, ne glede na to, kdo govori.« -/
theorem iste_vrste : ∀ govorec X : Bool, Rece govorec (X = govorec) ↔ X = true := by decide

/-! ## Preveri se -/

/-- Kviz 1 (razlaga).
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-oproda
besedilo: »Oproda vedno laže, zato je vsaka njegova izjava lažna, vitez pa vedno govori resnico.« -/
theorem kviz_oproda : ∀ p : Prop, (Rece false p ↔ ¬ p) ∧ (Rece true p ↔ p) := by simp [Rece]

/-- Kviz 2 (napaka): za zanikanje »vsi so prišli« zadošča, da manjka en sam (npr. od treh učencev), ne vsi.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-manjka-en
besedilo: »Da izjava »vsi so prišli« ne velja, zadošča, da manjka en sam učenec.« -/
theorem kviz_manjka_en {α : Type*} (prisel : α → Prop) (x : α) (hx : ¬ prisel x) : ¬ ∀ y, prisel y := fun h => hx (h x)

example := kviz_manjka_en (fun n : Fin 3 => n ≠ 0) 0 (by simp)

/-- Kviz 2 (napaka): »vsaj eden je prišel« je lahko resnična hkrati z »vsi so prišli«; v vsaki neprazni skupini iz »vsi so prišli«
celo sledi.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-ni-nasprotje
besedilo: »To ni nasprotje: ta izjava je lahko resnična hkrati z izjavo »vsi so prišli«.« -/
theorem kviz_ni_nasprotje : (∃ prisel : Fin 3 → Prop, (∃ x, prisel x) ∧ ∀ x, prisel x) ∧
    ∀ (α : Type) [Nonempty α] (prisel : α → Prop), (∀ x, prisel x) → ∃ x, prisel x :=
  ⟨⟨fun x => x = x, ⟨0, rfl⟩, fun _ => rfl⟩, fun _ ⟨x⟩ _ h => ⟨x, h x⟩⟩

example := kviz_ni_nasprotje.2 (Fin 3) (fun x => x = x) fun _ => rfl

/-- Kviz 2 (razlaga): »vsi so prišli« je lažna natanko takrat, ko vsaj eden manjka.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-vsi
besedilo: »Izjava »vsi so prišli« je lažna natanko takrat, ko vsaj eden manjka.« -/
theorem kviz_vsi {α : Type*} (prisel : α → Prop) : (¬ ∀ x, prisel x) ↔ ∃ x, ¬ prisel x := not_forall

/-- Kviz 3 (razlaga): izjavo »Jaz sem vitez« lahko izreče vsakdo, zato ne izključi nobene od obeh možnosti.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-jaz-sem-vitez
besedilo: »Vitez to reče po resnici, oproda z lažjo. Izjavo lahko izreče vsakdo, zato ne izključi nobene možnosti.« -/
theorem kviz_jaz_sem_vitez : ((univ : Finset Bool).filter fun v => Rece v (v = true)) = univ ∧ (true = true) ∧
    ¬ (false = true) := by decide

/-- Kviz 4 (napaka): če je A vitez, je B oproda, zato ne moreta biti oba viteza.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-oba-viteza
besedilo: »Če bi bil A vitez, bi bil B res oproda, ne vitez.« -/
theorem kviz_oba_viteza : ∀ A B : Bool, Rece A (B = false) → A = true → B = false ∧ B ≠ true := by decide

example := kviz_oba_viteza true false (by decide) (by decide)

/-- Kviz 4 (napaka): A oproda, B vitez: B bi moral govoriti resnico, da sta iste vrste, a sta različna.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-obratno
besedilo: »Potem bi B govoril resnico, torej bi bila iste vrste. A sta različna: protislovje.« -/
theorem kviz_obratno : ∀ A B : Bool, A = false → B = true → ¬ Rece B (A = B) := by decide

example := kviz_obratno false true (by decide) (by decide)

/-- Kviz 4 (razlaga): edina skladna možnost je A vitez, B oproda.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-a-b
besedilo: »Če je A vitez, je B oproda in B laže, ko pravi, da sta iste vrste. Vse se ujema. Če je A oproda, je B vitez, a potem bi bila iste vrste, kar ni res.« -/
theorem kviz_A_B : (∀ A B : Bool, (Rece A (B = false) ∧ Rece B (A = B)) ↔ A = true ∧ B = false) ∧
    (∀ B : Bool, Rece false (B = false) → B = true) ∧ ¬ Rece true (false = true) := by decide

example := kviz_A_B.2.1 true (by decide)

/-- Kviz 5 (napaka): če je bil Jure, lažeta Jure in Tine.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-jure
besedilo: »Potem bi lagala Jure in Tine, torej dva, ne natanko eden.« -/
theorem kviz_jure : lazejo .jure = {.jure, .tine} ∧ #(lazejo .jure) = 2 := by decide

/-- Kviz 5 (napaka): če je bil Tine, lažeta Miha in Tine.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-tine
besedilo: »Potem bi lagala Miha in Tine.« -/
theorem kviz_tine : lazejo .tine = {.miha, .tine} := by decide

/-- Kviz 5 (razlaga): natanko eden laže natanko tedaj, ko je krivec Miha; pri drugih dveh lažeta dva.
trditev: MAT-TEK-OS/logicne-naloge-in-sklepanje#kviz-miha
besedilo: »Če je bil Miha: Jure pove resnico, Miha laže, Tine pove resnico. Laže natanko eden. Pri drugih dveh krivcih bi lagala dva.« -/
theorem kviz_miha : lazejo .miha = {.miha} ∧ (∀ k, #(lazejo k) = 1 ↔ k = .miha) ∧ #(lazejo .jure) = 2 ∧
    #(lazejo .tine) = 2 := by decide

end Evklid.Lekcije.MAT_TEK_OS.LogicneNalogeInSklepanje
