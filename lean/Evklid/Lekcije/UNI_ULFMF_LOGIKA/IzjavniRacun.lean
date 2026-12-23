/-
vir: content/lessons/UNI-ULFMF-LOGIKA/izjavni-racun.md
sha256: 708b2558a0a6fa1d73abceedea1fb087998aeb2633078972230bf02172d16657
Model: izjavna formula je člen tipa `Fml V` (spremenljivke iz V, konstanti 1 in 0, vezniki ¬, ∧, ∨, ⇒, ⇔), določilo je
preslikava `v : V → Bool` (1 = `true`, 0 = `false`), `val v A` je vrednost formule. `Ekv A B` je A ∼ B, `Tavt A` tavtologija,
`Posl Γ B` je Γ ⊨ B. Enakovrednosti in pravila so dokazani za poljubne formule p, q, r (ne le za spremenljivke);
»ni enakovredno« in »ni pravilen sklep« za spremenljivke P, Q, R, S s konkretnim določilom.
Polnost naborov: za vsako funkcijo {0,1}ⁿ → {0,1} z n ≥ 1 (formula brez konstant potrebuje vsaj eno spremenljivko).
Ni v Leanu: zgodbe o lakmusu, grafitu in cestah kot besedilo (dokazana je njihova oblika); vprašanja in ukazi niso izjave,
vzročna povezava, dogovor o prednosti veznikov (zapis), branje »zadosten/potreben pogoj« (poimenovanje); induktivna definicija
formul (je definicija `Fml`); glave tabel; KNO in polnost {¬, ∧} in {↑} (dokazani sta le enakovrednosti); NP-polnost problema SAT;
električna vezja, programi, iskalniki in medicinski testi; navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_LOGIKA.IzjavniRacun

/-- Izjavne formule s spremenljivkami iz V. -/
inductive Fml (V : Type*) where
  | var : V → Fml V
  | res : Fml V
  | ner : Fml V
  | neg : Fml V → Fml V
  | kon : Fml V → Fml V → Fml V
  | dis : Fml V → Fml V → Fml V
  | imp : Fml V → Fml V → Fml V
  | ekv : Fml V → Fml V → Fml V

open Fml

local prefix:75 "¬ₗ" => Fml.neg
local infixr:70 " ∧ₗ " => Fml.kon
local infixr:65 " ∨ₗ " => Fml.dis
local infixr:60 " ⇒ₗ " => Fml.imp
local infix:55 " ⇔ₗ " => Fml.ekv

/-- Vrednost formule pri določilu v. -/
@[grind] def val {V : Type*} (v : V → Bool) : Fml V → Bool
  | .var x => v x
  | .res => true
  | .ner => false
  | .neg A => !val v A
  | .kon A B => val v A && val v B
  | .dis A B => val v A || val v B
  | .imp A B => !val v A || val v B
  | .ekv A B => val v A == val v B

/-- A ∼ B: enaka vrednost pri vseh določilih. -/
@[grind] def Ekv {V : Type*} (A B : Fml V) : Prop := ∀ v, val v A = val v B
/-- Tavtologija: resnična pri vseh določilih. -/
@[grind] def Tavt {V : Type*} (A : Fml V) : Prop := ∀ v, val v A = true
/-- Protislovje: neresnična pri vseh določilih. -/
@[grind] def Prot {V : Type*} (A : Fml V) : Prop := ∀ v, val v A = false
/-- Pravilen sklep Γ ⊨ B: B je resničen pri vsakem določilu, pri katerem so resnične vse predpostavke. -/
@[grind] def Posl {V : Type*} (Γ : List (Fml V)) (B : Fml V) : Prop :=
  ∀ v, (∀ A ∈ Γ, val v A = true) → val v B = true
/-- Konjunkcija predpostavk A₁ ∧ … ∧ Aₙ. -/
def konj {V : Type*} : List (Fml V) → Fml V
  | [] => .res
  | A :: L => .kon A (konj L)

/-- Spremenljivke za protiprimere. -/
abbrev P : Fml (Fin 4) := .var 0
/-- Druga spremenljivka. -/
abbrev Q : Fml (Fin 4) := .var 1
/-- Tretja spremenljivka. -/
abbrev R : Fml (Fin 4) := .var 2
/-- Četrta spremenljivka. -/
abbrev S : Fml (Fin 4) := .var 3

/-- Orodje: razstavi seznam predpostavk in primere vrednosti. -/
macro "pokazi" : tactic =>
  `(tactic| first | (intro v h; simp only [List.forall_mem_cons, val] at h ⊢; grind) | grind)

variable {V : Type*} (p q r s k n b A B X Y : Fml V) (v : V → Bool)

/-! ## Izjave in vezniki -/

/-- Razlaga 1: 7 je praštevilo.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#sedem
besedilo: »»$7$ je praštevilo.« je resnična izjava.« -/
theorem sedem : Nat.Prime 7 := by norm_num

/-- Razlaga 1: 2 + 2 ≠ 5.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#dva-in-dva
besedilo: »»$2 + 2 = 5$.« je neresnična izjava.« -/
theorem dva_in_dva : ¬ (2 + 2 = 5) := by norm_num

/-- Razlaga 1: resničnost x > 3 je odvisna od x: pri 5 velja, pri 2 ne.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#izjavna-forma
besedilo: »»$x > 3$« ni izjava, dokler $x$ ni določen; to je **izjavna forma** (predikat), ki jo obravnava predikatni račun.« -/
theorem izjavna_forma : (5 : ℝ) > 3 ∧ ¬ (2 : ℝ) > 3 := by norm_num

/-- Razlaga 2, negacija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#negacija
besedilo: »**negacija** $\neg p$ (»ne $p$«): resnična, ko je $p$ neresnična,« -/
theorem negacija : val v (¬ₗp) = true ↔ val v p = false := by pokazi

/-- Razlaga 2, konjunkcija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#konjunkcija
besedilo: »**konjunkcija** $p \wedge q$ (»$p$ in $q$«): resnična, ko sta resnični obe,« -/
theorem konjunkcija : val v (p ∧ₗ q) = true ↔ val v p = true ∧ val v q = true := by pokazi

/-- Razlaga 2, disjunkcija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#disjunkcija
besedilo: »**disjunkcija** $p \vee q$ (»$p$ ali $q$«): resnična, ko je resnična vsaj ena (**vključujoči** ali),« -/
theorem disjunkcija : val v (p ∨ₗ q) = true ↔ val v p = true ∨ val v q = true := by pokazi

/-- Razlaga 2: p ⇒ q je neresnična natanko pri p = 1, q = 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#implikacija
besedilo: »**implikacija** $p \Rightarrow q$ (»če $p$, potem $q$«): neresnična le, ko je $p$ resnična in $q$ neresnična« -/
theorem implikacija : val v (p ⇒ₗ q) = false ↔ val v p = true ∧ val v q = false := by pokazi

/-- Razlaga 2: p ⇔ q je resnična natanko pri enakih vrednostih.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#ekvivalenca
besedilo: »**ekvivalenca** $p \Leftrightarrow q$ (»$p$ natanko tedaj, ko $q$«): resnična, ko imata $p$ in $q$ enako vrednost« -/
theorem ekvivalenca : val v (p ⇔ₗ q) = true ↔ val v p = val v q := by pokazi

/-- O implikaciji: neresnična natanko pri p = 1, q = 0; iz ¬p sledi p ⇒ q; 2 + 2 = 5 je neresnično, zato je »0 ⇒ q« resnična.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#obljuba
besedilo: »Prelomljena je le, ko $p$ velja, $q$ pa ne. Če $p$ ne velja, obljube ni mogoče prelomiti, zato je implikacija resnična (»Če je $2 + 2 = 5$, sem papež« je resnična izjava)« -/
theorem obljuba : (val v (p ⇒ₗ q) = false ↔ val v p = true ∧ val v q = false) ∧ Posl [¬ₗp] (p ⇒ₗ q) ∧
    decide (2 + 2 = 5) = false ∧ Tavt (.ner ⇒ₗ q) := by
  refine ⟨by pokazi, ?_, by decide, ?_⟩ <;> pokazi

/-- Obrat ni enakovreden implikaciji (P = 0, Q = 1).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#obrat
besedilo: »**obrat** $q \Rightarrow p$ (ni enakovreden $p \Rightarrow q$),« -/
theorem obrat : ¬ Ekv (Q ⇒ₗ P) (P ⇒ₗ Q) := fun h => absurd (h ![false, true, false, false]) (by decide)

/-- Kontrapozicija je enakovredna implikaciji.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kontrapozicija
besedilo: »**kontrapozicija** $\neg q \Rightarrow \neg p$ (je enakovredna $p \Rightarrow q$).« -/
theorem kontrapozicija : Ekv (¬ₗq ⇒ₗ ¬ₗp) (p ⇒ₗ q) := by pokazi

/-! ## Tabele, tavtologije, enakovrednosti -/

/-- Določil n spremenljivk je 2ⁿ.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#stevilo-dolocil
besedilo: »Formula z $n$ spremenljivkami ima $2^n$ možnih **določil** (naborov vrednosti spremenljivk), zato ima njena resničnostna tabela $2^n$ vrstic.« -/
theorem stevilo_dolocil (n : ℕ) : Fintype.card (Fin n → Bool) = 2 ^ n := by simp

/-- p ∨ ¬p je tavtologija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#tavtologija
besedilo: »**Tavtologija** je formula, ki je resnična pri vseh določilih, na primer $p \vee \neg p$ (zakon izključene tretje možnosti).« -/
theorem tavtologija : Tavt (p ∨ₗ ¬ₗp) := by pokazi

/-- p ∧ ¬p je protislovje.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#protislovje
besedilo: »**Protislovje** je formula, ki je neresnična pri vseh določilih, na primer $p \wedge \neg p$.« -/
theorem protislovje : Prot (p ∧ₗ ¬ₗp) := by pokazi

/-- A ∼ B natanko tedaj, ko je A ⇔ B tavtologija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#enakovredni
besedilo: »Formuli $A$ in $B$ sta **enakovredni**, $A \sim B$ (pišemo tudi $A \equiv B$), če imata pri vseh določilih enako vrednost, torej če je $A \Leftrightarrow B$ tavtologija.« -/
theorem enakovredni : Ekv A B ↔ Tavt (A ⇔ₗ B) := by simp [Ekv, Tavt, val]

/-- Dvojna negacija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#dvojna-negacija
besedilo: »| dvojna negacija | $\neg\neg p \sim p$ |« -/
theorem dvojna_negacija : Ekv (¬ₗ¬ₗp) p := by pokazi

/-- De Morganova zakona.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#de-morgan
besedilo: »| De Morganova zakona | $\neg(p \wedge q) \sim \neg p \vee \neg q$, $\neg(p \vee q) \sim \neg p \wedge \neg q$ |« -/
theorem de_morgan : Ekv (¬ₗ(p ∧ₗ q)) (¬ₗp ∨ₗ ¬ₗq) ∧ Ekv (¬ₗ(p ∨ₗ q)) (¬ₗp ∧ₗ ¬ₗq) := by constructor <;> pokazi

/-- Distributivnosti.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#distributivnost
besedilo: »| distributivnost | $p \wedge (q \vee r) \sim (p \wedge q) \vee (p \wedge r)$, $p \vee (q \wedge r) \sim (p \vee q) \wedge (p \vee r)$ |« -/
theorem distributivnost : Ekv (p ∧ₗ (q ∨ₗ r)) ((p ∧ₗ q) ∨ₗ (p ∧ₗ r)) ∧ Ekv (p ∨ₗ (q ∧ₗ r)) ((p ∨ₗ q) ∧ₗ (p ∨ₗ r)) := by
  constructor <;> pokazi

/-- p ⇒ q ∼ ¬p ∨ q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#implikacija-disjunkcija
besedilo: »| implikacija z disjunkcijo | $p \Rightarrow q \sim \neg p \vee q$ |« -/
theorem implikacija_disjunkcija : Ekv (p ⇒ₗ q) (¬ₗp ∨ₗ q) := by pokazi

/-- ¬(p ⇒ q) ∼ p ∧ ¬q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#negacija-implikacije
besedilo: »| negacija implikacije | $\neg(p \Rightarrow q) \sim p \wedge \neg q$ |« -/
theorem negacija_implikacije : Ekv (¬ₗ(p ⇒ₗ q)) (p ∧ₗ ¬ₗq) := by pokazi

/-- p ⇒ q ∼ ¬q ⇒ ¬p.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kontrapozicija-tabela
besedilo: »| kontrapozicija | $p \Rightarrow q \sim \neg q \Rightarrow \neg p$ |« -/
theorem kontrapozicija_tabela : Ekv (p ⇒ₗ q) (¬ₗq ⇒ₗ ¬ₗp) := by pokazi

/-- p ⇔ q ∼ (p ⇒ q) ∧ (q ⇒ p).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#ekvivalenca-kot-implikaciji
besedilo: »| ekvivalenca | $p \Leftrightarrow q \sim (p \Rightarrow q) \wedge (q \Rightarrow p)$ |« -/
theorem ekvivalenca_kot_implikaciji : Ekv (p ⇔ₗ q) ((p ⇒ₗ q) ∧ₗ (q ⇒ₗ p)) := by
  intro v; simp only [val]; cases val v p <;> cases val v q <;> rfl

/-- Absorpciji.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#absorpcija
besedilo: »| absorpcija | $p \wedge (p \vee q) \sim p$, $p \vee (p \wedge q) \sim p$ |« -/
theorem absorpcija : Ekv (p ∧ₗ (p ∨ₗ q)) p ∧ Ekv (p ∨ₗ (p ∧ₗ q)) p := by constructor <;> pokazi

/-- Komutativnost in asociativnost.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#komutativnost-asociativnost
besedilo: »Konjunkcija in disjunkcija sta tudi komutativni in asociativni.« -/
theorem komutativnost_asociativnost : Ekv (p ∧ₗ q) (q ∧ₗ p) ∧ Ekv (p ∨ₗ q) (q ∨ₗ p) ∧
    Ekv ((p ∧ₗ q) ∧ₗ r) (p ∧ₗ (q ∧ₗ r)) ∧ Ekv ((p ∨ₗ q) ∨ₗ r) (p ∨ₗ (q ∨ₗ r)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> pokazi

/-! ## Sklepanje -/

/-- Vrednost konjunkcije predpostavk.
pomozno -/
theorem val_konj (Γ : List (Fml V)) : val v (konj Γ) = true ↔ ∀ A ∈ Γ, val v A = true := by
  induction Γ with
  | nil => simp [konj, val]
  | cons A L ih => simp [konj, val, ih]

/-- Dokaz izreka: implikacija je neresnična natanko tedaj, ko so vse predpostavke resnične in zaključek neresničen.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#dokaz-izreka
besedilo: »Implikacija je pri določilu $v$ neresnična natanko tedaj, ko je $v(A_1 \wedge \dots \wedge A_n) = 1$ in $v(B) = 0$, torej natanko tedaj, ko so vse predpostavke resnične in zaključek neresničen.« -/
theorem dokaz_izreka (Γ : List (Fml V)) :
    (val v (konj Γ ⇒ₗ B) = false ↔ val v (konj Γ) = true ∧ val v B = false) ∧
      (val v (konj Γ ⇒ₗ B) = false ↔ (∀ A ∈ Γ, val v A = true) ∧ val v B = false) := by
  rw [← val_konj]; grind

example := (dokaz_izreka Q (fun _ => true) [P ⇒ₗ Q, P]).2.mpr

/-- Trditev: Γ ⊨ B natanko tedaj, ko je (A₁ ∧ … ∧ Aₙ) ⇒ B tavtologija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#izrek
besedilo: »$A_1, \dots, A_n \models B$ natanko tedaj, ko je $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ tavtologija.« -/
theorem izrek (Γ : List (Fml V)) : Posl Γ B ↔ Tavt (konj Γ ⇒ₗ B) := by
  constructor
  · intro h v
    have h1 := h v
    rw [← val_konj] at h1
    simp only [val]
    grind
  · intro h v h1
    have h2 := h v
    rw [← val_konj] at h1
    simp only [val] at h2
    grind

/-- Razlaga 5: sklep je pravilen natanko tedaj, ko je ta formula tavtologija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#pravilen-sklep
besedilo: »$$(A_1 \wedge A_2 \wedge \dots \wedge A_n) \Rightarrow B$$« -/
theorem pravilen_sklep (Γ : List (Fml V)) : Posl Γ B ↔ Tavt (konj Γ ⇒ₗ B) := izrek B Γ

/-- Modus ponens.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#modus-ponens
besedilo: »| modus ponens | $p \Rightarrow q$, $p$ | $q$ |« -/
theorem modus_ponens : Posl [p ⇒ₗ q, p] q := by pokazi

/-- Modus tollens.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#modus-tollens
besedilo: »| modus tollens | $p \Rightarrow q$, $\neg q$ | $\neg p$ |« -/
theorem modus_tollens : Posl [p ⇒ₗ q, ¬ₗq] (¬ₗp) := by pokazi

/-- Hipotetični silogizem.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#hipoteticni-silogizem
besedilo: »| hipotetični silogizem | $p \Rightarrow q$, $q \Rightarrow r$ | $p \Rightarrow r$ |« -/
theorem hipoteticni_silogizem : Posl [p ⇒ₗ q, q ⇒ₗ r] (p ⇒ₗ r) := by pokazi

/-- Disjunktivni silogizem.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#disjunktivni-silogizem
besedilo: »| disjunktivni silogizem | $p \vee q$, $\neg p$ | $q$ |« -/
theorem disjunktivni_silogizem : Posl [p ∨ₗ q, ¬ₗp] q := by pokazi

/-- Poenostavitev.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#poenostavitev
besedilo: »| poenostavitev | $p \wedge q$ | $p$ |« -/
theorem poenostavitev : Posl [p ∧ₗ q] p := by pokazi

/-- Združitev.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#zdruzitev
besedilo: »| združitev | $p$, $q$ | $p \wedge q$ |« -/
theorem zdruzitev : Posl [p, q] (p ∧ₗ q) := by pokazi

/-- Napačen sklep: P ⇒ Q, Q ⊭ P.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#zatrjevanje-posledice
besedilo: »**zatrjevanje posledice**: iz $p \Rightarrow q$ in $q$ sklepamo $p$,« -/
theorem zatrjevanje_posledice : ¬ Posl [P ⇒ₗ Q, Q] P :=
  fun h => absurd (h ![false, true, false, false] (by decide)) (by decide)

/-- Napačen sklep: P ⇒ Q, ¬P ⊭ ¬Q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#zanikanje-predpostavke
besedilo: »**zanikanje predpostavke**: iz $p \Rightarrow q$ in $\neg p$ sklepamo $\neg q$« -/
theorem zanikanje_predpostavke : ¬ Posl [P ⇒ₗ Q, ¬ₗP] (¬ₗQ) :=
  fun h => absurd (h ![false, true, false, false] (by decide)) (by decide)

/-- Določilo p = 0, q = 1: predpostavki sta resnični, zaključek pa ne (pri obeh napačnih sklepih).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#protiprimer
besedilo: »Pri obeh je protiprimer določilo $p = 0$, $q = 1$: predpostavki sta resnični, zaključek pa ne.« -/
theorem protiprimer (r₀ s₀ : Bool) :
    (val ![false, true, r₀, s₀] (P ⇒ₗ Q) = true ∧ val ![false, true, r₀, s₀] Q = true ∧
      val ![false, true, r₀, s₀] P = false) ∧
    (val ![false, true, r₀, s₀] (P ⇒ₗ Q) = true ∧ val ![false, true, r₀, s₀] (¬ₗP) = true ∧
      val ![false, true, r₀, s₀] (¬ₗQ) = false) := by
  revert r₀ s₀; decide

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-1-vrstice
besedilo: »Spremenljivki sta dve, zato ima tabela $2^2 = 4$ vrstice.« -/
theorem primer1_vrstice : Fintype.card (Fin 2 → Bool) = 2 ^ 2 ∧ 2 ^ 2 = 4 := by simp

/-- Primer 1: p ⇒ q ∼ ¬p ∨ q in ¬(p ⇒ q) ∼ p ∧ ¬q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-1
besedilo: »4. Odgovor: $p \Rightarrow q \sim \neg p \vee q$. Implikacijo lahko vedno nadomestimo z disjunkcijo; od tod sledi tudi $\neg(p \Rightarrow q) \sim p \wedge \neg q$ (po De Morganu).« -/
theorem primer1 : Ekv (p ⇒ₗ q) (¬ₗp ∨ₗ q) ∧ Ekv (¬ₗ(p ⇒ₗ q)) (p ∧ₗ ¬ₗq) := by constructor <;> pokazi

/-- Formula iz Primera 2: ((p ⇒ q) ∧ (q ⇒ r)) ⇒ (p ⇒ r). -/
@[grind] def F2 : Fml V := ((p ⇒ₗ q) ∧ₗ (q ⇒ₗ r)) ⇒ₗ (p ⇒ₗ r)

/-- X ⇒ Y je neresnična le pri X = 1, Y = 0; formula A je tavtologija natanko tedaj, ko določila z vrednostjo 0 ni.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-pravilo
besedilo: »Implikacija $X \Rightarrow Y$ je neresnična le pri $X = 1$, $Y = 0$. Formula je tavtologija, če določila z $F = 0$ ni.« -/
theorem primer2_pravilo : (val v (X ⇒ₗ Y) = false ↔ val v X = true ∧ val v Y = false) ∧
    (Tavt A ↔ ¬ ∃ w, val w A = false) := by
  refine ⟨by pokazi, ?_⟩
  simp [Tavt]

/-- Primer 2, korak 1: F = 0 natanko tedaj, ko je predpostavka 1 in posledica 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-korak-1
besedilo: »1. Predpostavimo, da je $F = 0$ pri nekem določilu. Tedaj je predpostavka $(p \Rightarrow q) \wedge (q \Rightarrow r) = 1$ in posledica $p \Rightarrow r = 0$.« -/
theorem primer2_korak1 : val v (F2 p q r) = false ↔
    val v ((p ⇒ₗ q) ∧ₗ (q ⇒ₗ r)) = true ∧ val v (p ⇒ₗ r) = false := by pokazi

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-korak-2
besedilo: »2. Iz $p \Rightarrow r = 0$ sledi $p = 1$ in $r = 0$.« -/
theorem primer2_korak2 : val v (p ⇒ₗ r) = false ↔ val v p = true ∧ val v r = false := by pokazi

/-- Primer 2, korak 3: iz predpostavke in p = 1 sledi p ⇒ q = 1 in q = 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-korak-3
besedilo: »3. Iz predpostavke sledi $p \Rightarrow q = 1$. Ker je $p = 1$, mora biti $q = 1$.« -/
theorem primer2_korak3 : Posl [(p ⇒ₗ q) ∧ₗ (q ⇒ₗ r)] (p ⇒ₗ q) ∧ Posl [(p ⇒ₗ q) ∧ₗ (q ⇒ₗ r), p] q := by
  constructor <;> pokazi

/-- Primer 2, korak 4: iz predpostavke in q = 1 sledi q ⇒ r = 1 in r = 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-korak-4
besedilo: »4. Iz predpostavke sledi tudi $q \Rightarrow r = 1$. Ker je $q = 1$, mora biti $r = 1$.« -/
theorem primer2_korak4 : Posl [(p ⇒ₗ q) ∧ₗ (q ⇒ₗ r)] (q ⇒ₗ r) ∧ Posl [(p ⇒ₗ q) ∧ₗ (q ⇒ₗ r), q] r := by
  constructor <;> pokazi

/-- Primer 2, korak 5.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2-korak-5
besedilo: »Določila z $F = 0$ torej ni.« -/
theorem primer2_korak5 : ¬ ∃ v : V → Bool, val v (F2 p q r) = false := by pokazi

/-- Primer 2: F je tavtologija in hipotetični silogizem je pravilen sklep.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-2
besedilo: »6. Odgovor: formula je tavtologija. Zato je hipotetični silogizem ($p \Rightarrow q$, $q \Rightarrow r \models p \Rightarrow r$) pravilen sklep.« -/
theorem primer2 : Tavt (F2 p q r) ∧ Posl [p ⇒ₗ q, q ⇒ₗ r] (p ⇒ₗ r) := by constructor <;> pokazi

/-- Primer 3: uporabljena pravila.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3-pravila
besedilo: »Modus tollens: $p \Rightarrow q, \neg q \models \neg p$. Modus ponens: $p \Rightarrow q, p \models q$. Disjunktivni silogizem: $p \vee q, \neg q \models p$.« -/
theorem primer3_pravila : Posl [p ⇒ₗ q, ¬ₗq] (¬ₗp) ∧ Posl [p ⇒ₗ q, p] q ∧ Posl [p ∨ₗ q, ¬ₗq] p := by
  refine ⟨?_, ?_, ?_⟩ <;> pokazi

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3-korak-1
besedilo: »1. Iz $k \Rightarrow r$ in $\neg r$ po modus tollens sledi $\neg k$: raztopina ni kisla.« -/
theorem primer3_korak1 : Posl [k ⇒ₗ r, ¬ₗr] (¬ₗk) := by pokazi

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3-korak-2
besedilo: »2. Iz $\neg k \Rightarrow (n \vee b)$ in $\neg k$ po modus ponens sledi $n \vee b$: raztopina je nevtralna ali bazična.« -/
theorem primer3_korak2 : Posl [¬ₗk ⇒ₗ (n ∨ₗ b), ¬ₗk] (n ∨ₗ b) := by pokazi

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3-korak-3
besedilo: »3. Iz $n \vee b$ in $\neg b$ po disjunktivnem silogizmu sledi $n$.« -/
theorem primer3_korak3 : Posl [n ∨ₗ b, ¬ₗb] n := by pokazi

/-- Primer 3, korak 4: iz ¬b in n = 0 sledi n ∨ b = 0; da velja še ¬k ⇒ (n ∨ b), je k = 1; s k ⇒ r je r = 1; z ¬r določila ni.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3-korak-4
besedilo: »4. Preizkus z iskanjem protiprimera: naj bodo vse predpostavke resnične in $n = 0$. Iz $\neg b$ je $b = 0$, zato $n \vee b = 0$. Da bo $\neg k \Rightarrow (n \vee b)$ resnična, mora biti $\neg k = 0$, torej $k = 1$. Tedaj iz $k \Rightarrow r$ sledi $r = 1$, kar nasprotuje $\neg r$. Protiprimera ni.« -/
theorem primer3_korak4 : Posl [¬ₗb, ¬ₗn] (¬ₗ(n ∨ₗ b)) ∧ Posl [¬ₗb, ¬ₗn, ¬ₗk ⇒ₗ (n ∨ₗ b)] k ∧
    Posl [¬ₗb, ¬ₗn, ¬ₗk ⇒ₗ (n ∨ₗ b), k ⇒ₗ r] r ∧
    ¬ ∃ v : V → Bool, val v (k ⇒ₗ r) = true ∧ val v (¬ₗr) = true ∧ val v (¬ₗk ⇒ₗ (n ∨ₗ b)) = true ∧
      val v (¬ₗb) = true ∧ val v n = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> pokazi

/-- Primer 3: k ⇒ r, ¬r, ¬k ⇒ (n ∨ b), ¬b ⊨ n.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#primer-3
besedilo: »5. Odgovor: sklep je pravilen; raztopina je nevtralna (seveda le, če so vse štiri predpostavke resnične).« -/
theorem primer3 : Posl [k ⇒ₗ r, ¬ₗr, ¬ₗk ⇒ₗ (n ∨ₗ b), ¬ₗb] n := by pokazi

/-! ## Pogoste napake -/

/-- ¬(p ⇒ q) ni enakovredna ne ¬p ⇒ ¬q ne p ⇒ ¬q, ampak p ∧ ¬q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#napaka-negacija
besedilo: »$\neg(p \Rightarrow q)$ ni $\neg p \Rightarrow \neg q$ in ni $p \Rightarrow \neg q$, ampak $p \wedge \neg q$.« -/
theorem napaka_negacija : ¬ Ekv (¬ₗ(P ⇒ₗ Q)) (¬ₗP ⇒ₗ ¬ₗQ) ∧ ¬ Ekv (¬ₗ(P ⇒ₗ Q)) (P ⇒ₗ ¬ₗQ) ∧
    Ekv (¬ₗ(p ⇒ₗ q)) (p ∧ₗ ¬ₗq) :=
  ⟨fun h => absurd (h ![true, true, false, false]) (by decide),
    fun h => absurd (h ![false, true, false, false]) (by decide), by pokazi⟩

/-- p, q ⊨ p ∨ q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#vkljucujoci-ali
besedilo: »V logiki je $p \vee q$ resnična tudi, ko sta resnični obe.« -/
theorem vkljucujoci_ali : Posl [p, q] (p ∨ₗ q) := by pokazi

/-- Pri p = 0 je p ⇒ q resnična.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#napaka-predpostavka
besedilo: »Pri $p = 0$ je $p \Rightarrow q$ vedno resnična.« -/
theorem napaka_predpostavka : Posl [¬ₗp] (p ⇒ₗ q) := by pokazi

/-- Določil treh spremenljivk je 8, ne 6.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#napaka-tabela
besedilo: »Pri treh spremenljivkah je vrstic $8$, ne $6$.« -/
theorem napaka_tabela : Fintype.card (Fin 3 → Bool) = 8 ∧ Fintype.card (Fin 3 → Bool) ≠ 6 := by simp

/-! ## Povzetek in Za izpit -/

/-- Vrednost je natanko ena od 1 in 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#resnicna-ali-neresnicna
besedilo: »Izjava je resnična ($1$) ali neresnična ($0$). Vezniki: $\neg$, $\wedge$, $\vee$, $\Rightarrow$, $\Leftrightarrow$.« -/
theorem resnicna_ali_neresnicna : (val v A = true ∨ val v A = false) ∧ ¬ (val v A = true ∧ val v A = false) := by
  cases val v A <;> simp

/-- Povzetek: implikacija, enakovredni obliki, obrat ni enakovreden.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#povzetek-implikacija
besedilo: »$p \Rightarrow q$ je neresnična le pri $p = 1$, $q = 0$; $p \Rightarrow q \sim \neg p \vee q \sim \neg q \Rightarrow \neg p$; obrat ni enakovreden.« -/
theorem povzetek_implikacija : (val v (p ⇒ₗ q) = false ↔ val v p = true ∧ val v q = false) ∧
    Ekv (p ⇒ₗ q) (¬ₗp ∨ₗ q) ∧ Ekv (¬ₗp ∨ₗ q) (¬ₗq ⇒ₗ ¬ₗp) ∧ ¬ Ekv (Q ⇒ₗ P) (P ⇒ₗ Q) :=
  ⟨by pokazi, by pokazi, by pokazi, obrat⟩

/-- Povzetek: enakovrednost.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#povzetek-tavtologija
besedilo: »$A \sim B$, če je $A \Leftrightarrow B$ tavtologija.« -/
theorem povzetek_tavtologija : Tavt (A ⇔ₗ B) ↔ Ekv A B := (enakovredni A B).symm

/-- Povzetek: pravilen sklep; modus ponens, modus tollens in silogizma so pravilni, napačna sklepa ne.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#povzetek-sklep
besedilo: »Sklep $A_1, \dots, A_n \models B$ je pravilen, če je $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ tavtologija. Pravilna: modus ponens, modus tollens, silogizma. Napačna: zatrjevanje posledice, zanikanje predpostavke.« -/
theorem povzetek_sklep (Γ : List (Fml V)) : (Posl Γ B ↔ Tavt (konj Γ ⇒ₗ B)) ∧
    Posl [p ⇒ₗ q, p] q ∧ Posl [p ⇒ₗ q, ¬ₗq] (¬ₗp) ∧ Posl [p ⇒ₗ q, q ⇒ₗ r] (p ⇒ₗ r) ∧ Posl [p ∨ₗ q, ¬ₗp] q ∧
    ¬ Posl [P ⇒ₗ Q, Q] P ∧ ¬ Posl [P ⇒ₗ Q, ¬ₗP] (¬ₗQ) :=
  ⟨izrek B Γ, modus_ponens p q, modus_tollens p q, hipoteticni_silogizem p q r, disjunktivni_silogizem p q,
    zatrjevanje_posledice, zanikanje_predpostavke⟩

/-- Za izpit: isti izrek.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#izpit-sklep
besedilo: »je sklep pravilen natanko tedaj, ko je $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ tavtologija« -/
theorem izpit_sklep (Γ : List (Fml V)) : Posl Γ B ↔ Tavt (konj Γ ⇒ₗ B) := izrek B Γ

/-- Za izpit: p = 0, q = 1 ovrže oba napačna sklepa.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#izpit-napacna-sklepa
besedilo: »oba napačna sklepa s protiprimerom $p = 0$, $q = 1$;« -/
theorem izpit_napacna_sklepa :
    (val ![false, true, false, false] (P ⇒ₗ Q) = true ∧ val ![false, true, false, false] Q = true ∧
      val ![false, true, false, false] P = false) ∧
    (val ![false, true, false, false] (¬ₗP) = true ∧ val ![false, true, false, false] (¬ₗQ) = false) := by decide

/-! ## Naloga 1 -/

/-- L = p ⇒ (q ∨ r). -/
@[grind] def L1 : Fml V := p ⇒ₗ (q ∨ₗ r)
/-- D = ¬q ⇒ (r ∧ ¬p). -/
@[grind] def D1 : Fml V := ¬ₗq ⇒ₗ (r ∧ₗ ¬ₗp)
/-- F = L ⇔ D. -/
@[grind] def F1 : Fml V := L1 p q r ⇔ₗ D1 p q r

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-vrstice
besedilo: »Spremenljivke so tri, zato ima tabela $2^3 = 8$ vrstic. Označimo $L = p \Rightarrow (q \vee r)$ in $D = \neg q \Rightarrow (r \wedge \neg p)$.« -/
theorem naloga1_vrstice : Fintype.card (Fin 3 → Bool) = 2 ^ 3 ∧ 2 ^ 3 = 8 := by simp

/-- Naloga 1, korak 3: F je neresnična natanko pri (1,0,1) in (0,0,0), resnična v šestih vrsticah; ni tavtologija, ni protislovje, je izpolnljiva.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-tabela
besedilo: »$F$ je neresnična v dveh vrsticah ($1, 0, 1$ in $0, 0, 0$), zato ni tavtologija. Resnična je v šestih vrsticah, zato ni protislovje in je izpolnljiva.« -/
theorem naloga1_tabela :
    (∀ v : Fin 3 → Bool, val v (F1 (.var 0) (.var 1) (.var 2)) = false ↔
      v = ![true, false, true] ∨ v = ![false, false, false]) ∧
    (Finset.univ.filter fun v : Fin 3 → Bool => val v (F1 (.var 0) (.var 1) (.var 2)) = true).card = 6 ∧
    ¬ Tavt (F1 (.var 0) (.var 1) (.var 2) : Fml (Fin 3)) ∧ ¬ Prot (F1 (.var 0) (.var 1) (.var 2) : Fml (Fin 3)) ∧
    ∃ v : Fin 3 → Bool, val v (F1 (.var 0) (.var 1) (.var 2)) = true := by
  refine ⟨by decide, by decide, fun h => absurd (h ![true, false, true]) (by decide),
    fun h => absurd (h ![true, true, true]) (by decide), ![true, true, true], by decide⟩

/-- Naloga 1, korak 4: DNO formule ¬F.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-dno
besedilo: »Njena disjunktivna normalna oblika je $\neg F \sim (p \wedge \neg q \wedge r) \vee (\neg p \wedge \neg q \wedge \neg r)$.« -/
theorem naloga1_dno : Ekv (¬ₗF1 p q r) ((p ∧ₗ ¬ₗq ∧ₗ r) ∨ₗ (¬ₗp ∧ₗ ¬ₗq ∧ₗ ¬ₗr)) := by
  intro v; simp only [F1, L1, D1, val]; cases val v p <;> cases val v q <;> cases val v r <;> rfl

/-- Naloga 1, korak 5: ¬F ∼ ¬q ∧ ((p ∧ r) ∨ (¬p ∧ ¬r)) ∼ ¬q ∧ (p ⇔ r); oklepaj je resničen natanko pri enakih vrednostih p in r.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-korak-5
besedilo: »5. Po distributivnosti izpostavimo $\neg q$: $\neg F \sim \neg q \wedge \big((p \wedge r) \vee (\neg p \wedge \neg r)\big)$. Oklepaj je resničen natanko tedaj, ko imata $p$ in $r$ enako vrednost, torej $\neg F \sim \neg q \wedge (p \Leftrightarrow r)$.« -/
theorem naloga1_korak5 : Ekv (¬ₗF1 p q r) (¬ₗq ∧ₗ ((p ∧ₗ r) ∨ₗ (¬ₗp ∧ₗ ¬ₗr))) ∧
    (val v ((p ∧ₗ r) ∨ₗ (¬ₗp ∧ₗ ¬ₗr)) = true ↔ val v p = val v r) ∧ Ekv (¬ₗF1 p q r) (¬ₗq ∧ₗ (p ⇔ₗ r)) := by
  refine ⟨fun v => ?_, ?_, fun v => ?_⟩ <;> simp only [F1, L1, D1, val] <;> cases val v p <;> cases val v q <;>
    cases val v r <;> decide

/-- Naloga 1, korak 6: F ∼ q ∨ ¬(p ⇔ r).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-korak-6
besedilo: »6. Negiramo po De Morganu in upoštevamo dvojno negacijo: $F \sim q \vee \neg(p \Leftrightarrow r)$.« -/
theorem naloga1_korak6 : Ekv (F1 p q r) (q ∨ₗ ¬ₗ(p ⇔ₗ r)) := by
  intro v; simp only [F1, L1, D1, val]; cases val v p <;> cases val v q <;> cases val v r <;> rfl

/-- Naloga 1, korak 7: q ∨ ¬(p ⇔ r) je neresnična natanko pri q = 0 in p = r, to je pri (1,0,1) in (0,0,0).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1-korak-7
besedilo: »7. Preizkus: $q \vee \neg(p \Leftrightarrow r)$ je neresnična natanko pri $q = 0$ in $p = r$, to sta vrstici $1, 0, 1$ in $0, 0, 0$. Ujema se s tabelo.« -/
theorem naloga1_korak7 :
    (val v (q ∨ₗ ¬ₗ(p ⇔ₗ r)) = false ↔ val v q = false ∧ val v p = val v r) ∧
    ∀ w : Fin 3 → Bool, val w (.var 1 ∨ₗ ¬ₗ(.var 0 ⇔ₗ .var 2)) = false ↔
      w = ![true, false, true] ∨ w = ![false, false, false] := by
  refine ⟨?_, by decide⟩
  simp only [val]; cases val v p <;> cases val v q <;> cases val v r <;> decide

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-1
besedilo: »8. Odgovor: $F$ ni tavtologija in ni protislovje, je pa izpolnljiva; $\neg F \sim (p \wedge \neg q \wedge r) \vee (\neg p \wedge \neg q \wedge \neg r)$ in $F \sim q \vee \neg(p \Leftrightarrow r)$.« -/
theorem naloga1 : ¬ Tavt (F1 P Q R) ∧ ¬ Prot (F1 P Q R) ∧ (∃ v, val v (F1 P Q R) = true) ∧
    Ekv (¬ₗF1 p q r) ((p ∧ₗ ¬ₗq ∧ₗ r) ∨ₗ (¬ₗp ∧ₗ ¬ₗq ∧ₗ ¬ₗr)) ∧ Ekv (F1 p q r) (q ∨ₗ ¬ₗ(p ⇔ₗ r)) :=
  ⟨fun h => absurd (h ![true, false, true, true]) (by decide), fun h => absurd (h ![true, true, true, true]) (by decide),
    ⟨![true, true, true, true], by decide⟩, naloga1_dno p q r, naloga1_korak6 p q r⟩

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-korak-1
besedilo: »zaključek $p \Rightarrow r$ pa neresničen. Tedaj je $p = 1$ in $r = 0$.« -/
theorem naloga2_korak1 : val v (p ⇒ₗ r) = false ↔ val v p = true ∧ val v r = false := by pokazi

/-- Naloga 2, korak 2: iz ¬s sledi s = 0, z q ⇒ s še q = 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-korak-2
besedilo: »2. Iz $\neg s = 1$ sledi $s = 0$. Ker je $q \Rightarrow s = 1$ in $s = 0$, mora biti $q = 0$ (modus tollens).« -/
theorem naloga2_korak2 : (val v (¬ₗs) = true ↔ val v s = false) ∧ Posl [¬ₗs, q ⇒ₗ s] (¬ₗq) := by
  constructor <;> pokazi

/-- Naloga 2, korak 3: iz q = 0, r = 0, p = 1 sledi q ∨ r = 0 in p ⇒ (q ∨ r) = 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-korak-3
besedilo: »3. Zdaj je $q \vee r = 0$ in $p = 1$, zato je $p \Rightarrow (q \vee r) = 0$.« -/
theorem naloga2_korak3 : Posl [¬ₗq, ¬ₗr, p] (¬ₗ(q ∨ₗ r)) ∧ Posl [¬ₗq, ¬ₗr, p] (¬ₗ(p ⇒ₗ (q ∨ₗ r))) := by
  constructor <;> pokazi

/-- Naloga 2 (a): sklep je pravilen.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-a
besedilo: »4. Protiprimera ni, sklep $p \Rightarrow (q \vee r),\ q \Rightarrow s,\ \neg s \models p \Rightarrow r$ je pravilen.« -/
theorem naloga2_a : Posl [p ⇒ₗ (q ∨ₗ r), q ⇒ₗ s, ¬ₗs] (p ⇒ₗ r) := by pokazi

/-- Naloga 2, korak 5: r ⇒ p je 0 natanko pri r = 1, p = 0; ¬s in q ⇒ s zahtevata s = 0 in q = 0.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-korak-5
besedilo: »zaključek $r \Rightarrow p$ je neresničen le pri $r = 1$ in $p = 0$. Kot v koraku 2 predpostavki $\neg s$ in $q \Rightarrow s$ zahtevata $s = 0$ in $q = 0$.« -/
theorem naloga2_korak5 : (val v (r ⇒ₗ p) = false ↔ val v r = true ∧ val v p = false) ∧
    (val v (¬ₗs) = true ∧ val v (q ⇒ₗ s) = true ↔ val v s = false ∧ val v q = false) := by
  constructor <;> pokazi

/-- Naloga 2, korak 6: pri p = 0, q = 0, r = 1, s = 0 so predpostavke resnične, zaključek r ⇒ p pa ne.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-korak-6
besedilo: »6. Preverimo predpostavke pri določilu $p = 0$, $q = 0$, $r = 1$, $s = 0$: $p \Rightarrow (q \vee r) = 1$, ker je $p = 0$; $q \Rightarrow s = 1$, ker je $q = 0$; $\neg s = 1$. Vse so resnične, zaključek pa ne.« -/
theorem naloga2_korak6 :
    val ![false, false, true, false] (P ⇒ₗ (Q ∨ₗ R)) = true ∧ val ![false, false, true, false] (Q ⇒ₗ S) = true ∧
    val ![false, false, true, false] (¬ₗS) = true ∧ val ![false, false, true, false] (R ⇒ₗ P) = false := by decide

/-- Naloga 2, korak 7: protiprimer za sklep (b) je natanko eden.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2-edini
besedilo: »zato je to edini protiprimer.« -/
theorem naloga2_edini (v : Fin 4 → Bool) :
    (val v (P ⇒ₗ (Q ∨ₗ R)) = true ∧ val v (Q ⇒ₗ S) = true ∧ val v (¬ₗS) = true ∧ val v (R ⇒ₗ P) = false) ↔
      v = ![false, false, true, false] := by
  revert v; decide

/-- Naloga 2, odgovor: (a) je pravilen, (b) ni, protiprimer je en sam; obrat ni enakovreden implikaciji.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-2
besedilo: »8. Odgovor: sklep (a) je pravilen, sklep (b) ni; edini protiprimer je $p = 0$, $q = 0$, $r = 1$, $s = 0$. Sklep (b) je obrat sklepa (a), obrat pa ni enakovreden izvirni implikaciji.« -/
theorem naloga2 : Posl [P ⇒ₗ (Q ∨ₗ R), Q ⇒ₗ S, ¬ₗS] (P ⇒ₗ R) ∧ ¬ Posl [P ⇒ₗ (Q ∨ₗ R), Q ⇒ₗ S, ¬ₗS] (R ⇒ₗ P) ∧
    (∀ v : Fin 4 → Bool, (val v (P ⇒ₗ (Q ∨ₗ R)) = true ∧ val v (Q ⇒ₗ S) = true ∧ val v (¬ₗS) = true ∧
      val v (R ⇒ₗ P) = false) ↔ v = ![false, false, true, false]) ∧ ¬ Ekv (R ⇒ₗ P) (P ⇒ₗ R) :=
  ⟨naloga2_a P Q R S, fun h => absurd (h ![false, false, true, false] (by decide)) (by decide), naloga2_edini,
    fun h => absurd (h ![false, false, true, false]) (by decide)⟩

/-! ## Polni nabori -/

/-- Formula samo iz spremenljivk in veznikov ¬, ∧, ∨. -/
def SamoNKD : Fml V → Prop
  | .var _ => True
  | .neg A => SamoNKD A
  | .kon A B => SamoNKD A ∧ SamoNKD B
  | .dis A B => SamoNKD A ∧ SamoNKD B
  | _ => False
/-- Formula samo iz spremenljivk in veznikov ¬, ⇒. -/
def SamoNI : Fml V → Prop
  | .var _ => True
  | .neg A => SamoNI A
  | .imp A B => SamoNI A ∧ SamoNI B
  | _ => False
/-- Formula samo iz spremenljivk in veznikov ∧, ∨. -/
def SamoKD : Fml V → Prop
  | .var _ => True
  | .kon A B => SamoKD A ∧ SamoKD B
  | .dis A B => SamoKD A ∧ SamoKD B
  | _ => False

/-- Literal: spremenljivka ali njena negacija. -/
def JeLiteral : Fml V → Prop
  | .var _ => True
  | .neg (.var _) => True
  | _ => False
/-- Konjunkcija literalov. -/
def JeKonjLit : Fml V → Prop
  | .kon A B => JeKonjLit A ∧ JeKonjLit B
  | A => JeLiteral A
/-- Disjunktivna normalna oblika: disjunkcija konjunkcij literalov. -/
def JeDNO : Fml V → Prop
  | .dis A B => JeDNO A ∧ JeDNO B
  | A => JeKonjLit A

/-- Literal, ki je pri določilu w resničen: spremenljivka z vrednostjo 1 ali negacija spremenljivke z vrednostjo 0. -/
def literal {n : ℕ} (w : Fin (n + 1) → Bool) (i : Fin (n + 1)) : Fml (Fin (n + 1)) :=
  if w i then .var i else ¬ₗ(.var i)
/-- Konjunkcija za vrstico w: spremenljivke z vrednostjo 1 in negacije spremenljivk z vrednostjo 0. -/
def vrstica {n : ℕ} (w : Fin (n + 1) → Bool) : Fml (Fin (n + 1)) :=
  (List.finRange n).foldr (fun i A => literal w i.succ ∧ₗ A) (literal w 0)
/-- Disjunktivna normalna oblika funkcije f: disjunkcija vrstic z vrednostjo 1 (na koncu protislovje p ∧ ¬p). -/
noncomputable def dno {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) : Fml (Fin (n + 1)) :=
  (Finset.univ.filter fun w => f w = true).toList.foldr (fun w A => vrstica w ∨ₗ A) (.var 0 ∧ₗ ¬ₗ(.var 0))

/-- Vrednost konjunkcije vrstice.
pomozno -/
theorem val_vrstica {n : ℕ} (w u : Fin (n + 1) → Bool) : val u (vrstica w) = true ↔ u = w := by
  have h0 : ∀ i, val u (literal w i) = true ↔ u i = w i := fun i => by
    cases hw : w i <;> simp [literal, val, hw]
  have h : ∀ l : List (Fin n), val u (l.foldr (fun i A => literal w i.succ ∧ₗ A) (literal w 0)) = true ↔
      u 0 = w 0 ∧ ∀ i ∈ l, u i.succ = w i.succ := by
    intro l
    induction l with
    | nil => simp [h0]
    | cons a l ih =>
      simp only [List.foldr_cons, val, Bool.and_eq_true, ih, h0, List.forall_mem_cons]
      tauto
  rw [vrstica, h, funext_iff, Fin.forall_fin_succ]
  simp

/-- DNO ima predpisano tabelo.
pomozno -/
theorem val_dno {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) (u : Fin (n + 1) → Bool) : val u (dno f) = f u := by
  have h : ∀ l : List (Fin (n + 1) → Bool), val u (l.foldr (fun w A => vrstica w ∨ₗ A)
      (.var 0 ∧ₗ ¬ₗ(.var 0))) = true ↔ u ∈ l := by
    intro l
    induction l with
    | nil => simp [val]
    | cons a l ih => simp only [List.foldr_cons, val, Bool.or_eq_true, ih, val_vrstica, List.mem_cons]
  rw [Bool.eq_iff_iff, dno, h]
  simp

/-- Konjunkcija vrstice je konjunkcija literalov.
pomozno -/
theorem vrstica_konj {n : ℕ} (w : Fin (n + 1) → Bool) : JeKonjLit (vrstica w) := by
  have h0 : ∀ i, JeKonjLit (literal w i) := fun i => by
    cases hw : w i <;> simp [literal, hw, JeKonjLit, JeLiteral]
  rw [vrstica]
  generalize List.finRange n = l
  induction l with
  | nil => exact h0 0
  | cons a l ih => exact ⟨h0 _, ih⟩

/-- Konjunkcija literalov je (enočlena) disjunktivna normalna oblika.
pomozno -/
theorem konj_dno : ∀ A : Fml V, JeKonjLit A → JeDNO A
  | .kon _ _, h => h
  | .var _, h => h
  | .neg _, h => h
  | .dis _ _, h => absurd h (by simp [JeKonjLit, JeLiteral])
  | .imp _ _, h => h
  | .ekv _ _, h => h

/-- `dno f` je res disjunkcija konjunkcij literalov.
pomozno -/
theorem dno_oblika {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) : JeDNO (dno f) := by
  rw [dno]
  generalize (Finset.univ.filter fun w => f w = true).toList = l
  induction l with
  | nil => simp [JeDNO, JeKonjLit, JeLiteral]
  | cons a l ih => exact ⟨konj_dno _ (vrstica_konj a), ih⟩

/-- Literal vsebuje le ¬, ∧, ∨.
pomozno -/
theorem samo_literal : ∀ A : Fml V, JeLiteral A → SamoNKD A
  | .var _, _ => trivial
  | .neg (.var _), _ => trivial
/-- Konjunkcija literalov vsebuje le ¬, ∧, ∨.
pomozno -/
theorem samo_konj : ∀ A : Fml V, JeKonjLit A → SamoNKD A
  | .kon A B, h => ⟨samo_konj A h.1, samo_konj B h.2⟩
  | .var _, _ => trivial
  | .neg A, h => samo_literal (.neg A) h
/-- DNO vsebuje le ¬, ∧, ∨.
pomozno -/
theorem samo_dno : ∀ A : Fml V, JeDNO A → SamoNKD A
  | .dis A B, h => ⟨samo_dno A h.1, samo_dno B h.2⟩
  | .var _, _ => trivial
  | .neg A, h => samo_literal (.neg A) h
  | .kon A B, h => samo_konj (.kon A B) h

/-- DNO vsebuje le ¬, ∧, ∨.
pomozno -/
theorem dno_samo {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) : SamoNKD (dno f) := samo_dno _ (dno_oblika f)

/-- Prevod v veznika ¬ in ⇒: p ∨ q ↦ ¬p ⇒ q, p ∧ q ↦ ¬(p ⇒ ¬q). -/
def prevod : Fml V → Fml V
  | .neg A => ¬ₗ(prevod A)
  | .kon A B => ¬ₗ(prevod A ⇒ₗ ¬ₗ(prevod B))
  | .dis A B => ¬ₗ(prevod A) ⇒ₗ prevod B
  | A => A

/-- Prevod ohrani vrednost in pusti le ¬ in ⇒.
pomozno -/
theorem prevod_pravilen : ∀ A : Fml V, SamoNKD A → Ekv A (prevod A) ∧ SamoNI (prevod A)
  | .var _, _ => ⟨fun _ => rfl, trivial⟩
  | .neg A, h => by
    have hA := prevod_pravilen A h
    exact ⟨fun v => by simp [val, prevod, hA.1 v], hA.2⟩
  | .kon A B, h => by
    have hA := prevod_pravilen A h.1
    have hB := prevod_pravilen B h.2
    exact ⟨fun v => by simp [val, prevod, hA.1 v, hB.1 v], hA.2, hB.2⟩
  | .dis A B, h => by
    have hA := prevod_pravilen A h.1
    have hB := prevod_pravilen B h.2
    exact ⟨fun v => by simp [val, prevod, hA.1 v, hB.1 v], hA.2, hB.2⟩

/-- Vsaka funkcija {0,1}ⁿ → {0,1} (n ≥ 1) je tabela neke formule.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#polna-dno
besedilo: »Vsaka resničnostna tabela (vsaka funkcija $\{0, 1\}^n \to \{0, 1\}$) pripada neki formuli.« -/
theorem polna_dno {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) : ∃ A : Fml (Fin (n + 1)), ∀ v, val v A = f v :=
  ⟨dno f, val_dno f⟩

/-- Za izpit: vsako tabelo (n ≥ 1) da formula, ki ima le veznike ¬, ∧, ∨.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#izpit-dno
besedilo: »zakaj je nabor $\{\neg, \wedge, \vee\}$ poln.« -/
theorem izpit_dno {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) :
    ∃ A : Fml (Fin (n + 1)), JeDNO A ∧ SamoNKD A ∧ ∀ v, val v A = f v := ⟨dno f, dno_oblika f, dno_samo f, val_dno f⟩

/-- Naloga 3, korak 2: DNO (disjunkcija konjunkcij vrstic z vrednostjo 1) ima dano tabelo in le veznike ¬, ∧, ∨.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-2
besedilo: »Nabor $\{\neg, \wedge, \vee\}$ je poln: vsako tabelo zapišemo z disjunktivno normalno obliko.« -/
theorem naloga3_korak2 {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) :
    JeDNO (dno f) ∧ SamoNKD (dno f) ∧ ∀ v, val v (dno f) = f v := ⟨dno_oblika f, dno_samo f, val_dno f⟩

/-- Naloga 3, korak 3: p ⇒ q ∼ ¬p ∨ q, zato p ∨ q ∼ ¬p ⇒ q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-3
besedilo: »3. Disjunkcija: iz $p \Rightarrow q \sim \neg p \vee q$ dobimo, če $p$ zamenjamo z $\neg p$, enakovrednost $p \vee q \sim \neg p \Rightarrow q$.« -/
theorem naloga3_korak3 : Ekv (p ⇒ₗ q) (¬ₗp ∨ₗ q) ∧ Ekv (p ∨ₗ q) (¬ₗp ⇒ₗ q) := by constructor <;> pokazi

/-- Naloga 3, korak 4: p ∧ q ∼ ¬(p ⇒ ¬q).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-4
besedilo: »4. Konjunkcija: iz $\neg(p \Rightarrow q) \sim p \wedge \neg q$ dobimo, če $q$ zamenjamo z $\neg q$, enakovrednost $p \wedge q \sim \neg(p \Rightarrow \neg q)$.« -/
theorem naloga3_korak4 : Ekv (¬ₗ(p ⇒ₗ q)) (p ∧ₗ ¬ₗq) ∧ Ekv (p ∧ₗ q) (¬ₗ(p ⇒ₗ ¬ₗq)) := by constructor <;> pokazi

/-- Naloga 3 (a): vsako tabelo (n ≥ 1) da formula, ki ima le veznika ¬ in ⇒.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-5
besedilo: »Nabor $\{\neg, \Rightarrow\}$ je poln.« -/
theorem naloga3_korak5 {n : ℕ} (f : (Fin (n + 1) → Bool) → Bool) :
    ∃ A : Fml (Fin (n + 1)), SamoNI A ∧ ∀ v, val v A = f v := by
  have h := prevod_pravilen (dno f) (dno_samo f)
  exact ⟨prevod (dno f), h.2, fun v => by rw [← h.1 v, val_dno]⟩

/-- Naloga 3, korak 6: formula iz ∧ in ∨ je pri samih enicah resnična (indukcija po zgradbi).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-6
besedilo: »vsaka formula, sestavljena le iz spremenljivk z veznikoma $\wedge$ in $\vee$ (brez konstant), je resnična pri določilu, pri katerem imajo vse spremenljivke vrednost $1$.« -/
theorem naloga3_korak6 : ∀ A : Fml V, SamoKD A → val (fun _ => true) A = true
  | .var _, _ => rfl
  | .kon A B, h => by simp [val, naloga3_korak6 A h.1, naloga3_korak6 B h.2]
  | .dis A B, h => by simp [val, naloga3_korak6 A h.1]

example := naloga3_korak6 (P ∧ₗ Q) ⟨trivial, trivial⟩

/-- Naloga 3, korak 7: ¬p je pri p = 1 neresnična in ni enakovredna nobeni formuli iz ∧ in ∨.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3-korak-7
besedilo: »7. Formula $\neg p$ je pri $p = 1$ neresnična, zato ni enakovredna nobeni formuli z veznikoma $\wedge$ in $\vee$.« -/
theorem naloga3_korak7 (x : V) : val (fun _ => true) (¬ₗ(.var x) : Fml V) = false ∧
    ¬ ∃ A : Fml V, SamoKD A ∧ Ekv (¬ₗ(.var x)) A := by
  refine ⟨rfl, ?_⟩
  rintro ⟨A, hA, h⟩
  have h1 := h (fun _ => true)
  rw [naloga3_korak6 A hA] at h1
  exact absurd h1 (by simp [val])

/-- Naloga 3, odgovor: {¬, ⇒} je poln, {∧, ∨} ne izrazi negacije.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#naloga-3
besedilo: »8. Odgovor: nabor $\{\neg, \Rightarrow\}$ je poln, ker z njim izrazimo $p \vee q \sim \neg p \Rightarrow q$ in $p \wedge q \sim \neg(p \Rightarrow \neg q)$; nabor $\{\wedge, \vee\}$ ni poln, ker z njim ne moremo izraziti negacije.« -/
theorem naloga3 {n : ℕ} (x : V) : (∀ f : (Fin (n + 1) → Bool) → Bool,
      ∃ A : Fml (Fin (n + 1)), SamoNI A ∧ ∀ v, val v A = f v) ∧
    Ekv (p ∨ₗ q) (¬ₗp ⇒ₗ q) ∧ Ekv (p ∧ₗ q) (¬ₗ(p ⇒ₗ ¬ₗq)) ∧ ¬ ∃ A : Fml V, SamoKD A ∧ Ekv (¬ₗ(.var x)) A :=
  ⟨naloga3_korak5, by pokazi, by pokazi, (naloga3_korak7 x).2⟩

/-! ## Drugače -/

/-- Vennov diagram: množica stanj, kjer velja p ⇒ q, je komplement razlike P \ Q; to so vsa stanja natanko tedaj, ko je P ⊆ Q.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#venn
besedilo: »$p \Rightarrow q$ je vse razen dela $P$, ki je zunaj $Q$. Implikacija je resnična v vseh stanjih natanko tedaj, ko krog $P$ v celoti leži v krogu $Q$.« -/
theorem venn {W : Type*} (P Q : Set W) : {x | x ∈ P → x ∈ Q} = (P \ Q)ᶜ ∧ ((P \ Q)ᶜ = Set.univ ↔ P ⊆ Q) := by
  refine ⟨?_, ?_⟩
  · ext x; simp
  · rw [Set.compl_univ_iff, Set.sdiff_eq_empty]

/-- Iz vstop ⇒ očala in vstop sledi očala (potreben pogoj), iz očala pa vstop ne sledi (ni zadosten).
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#ocala
besedilo: »»Vstop je dovoljen le z zaščitnimi očali« pomeni: vstop $\Rightarrow$ očala. Očala so potreben, ne zadosten pogoj; z očali še nimaš nujno dovoljenja za vstop.« -/
theorem ocala : Posl [P ⇒ₗ Q, P] Q ∧ ¬ Posl [P ⇒ₗ Q, Q] P := ⟨modus_ponens P Q, zatrjevanje_posledice⟩

/-- Kontrapozicija je enakovredna, obrat ne.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#sesalci
besedilo: »Kontrapozicija »brez dlake $\Rightarrow$ ni sesalec« je enako resnična; obrat »dlaka $\Rightarrow$ sesalec« pa ni nujno.« -/
theorem sesalci : Ekv (¬ₗQ ⇒ₗ ¬ₗP) (P ⇒ₗ Q) ∧ ¬ Ekv (Q ⇒ₗ P) (P ⇒ₗ Q) := ⟨kontrapozicija P Q, obrat⟩

/-- Korak za korakom, 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#korak-1
besedilo: »1. **Število vrstic:** tri spremenljivke, $2^3 = 8$ vrstic.« -/
theorem korak1 : Fintype.card (Fin 3 → Bool) = 2 ^ 3 ∧ 2 ^ 3 = 8 := by simp

/-- Korak za korakom, 5: distributivnost.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#korak-5
besedilo: »peti in zadnji stolpec se ujemata v vseh osmih vrsticah, zato zakon velja.« -/
theorem korak5 : Ekv (p ∧ₗ (q ∨ₗ r)) ((p ∧ₗ q) ∨ₗ (p ∧ₗ r)) := by pokazi

/-- Korak za korakom, 6: tri resnične vrstice, p = 1 in vsaj ena od q, r resnična.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#korak-6
besedilo: »obe strani sta resnični v natanko treh vrsticah: $p = 1$ in vsaj ena od $q$, $r$ resnična.« -/
theorem korak6 : (Finset.univ.filter fun v : Fin 3 → Bool => val v (.var 0 ∧ₗ (.var 1 ∨ₗ .var 2)) = true).card = 3 ∧
    (Finset.univ.filter fun v : Fin 3 → Bool => val v ((.var 0 ∧ₗ .var 1) ∨ₗ (.var 0 ∧ₗ .var 2)) = true).card = 3 ∧
    ∀ v : Fin 3 → Bool, val v (.var 0 ∧ₗ (.var 1 ∨ₗ .var 2)) = true ↔ v 0 = true ∧ (v 1 = true ∨ v 2 = true) := by
  decide

/-- Semantika: vrednosti veznikov kot števili 0 in 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#semantika
besedilo: »$v(\neg A) = 1 - v(A)$, $v(A \wedge B) = \min(v(A), v(B))$, $v(A \vee B) = \max(v(A), v(B))$, $v(A \Rightarrow B) = \max(1 - v(A), v(B))$ in $v(A \Leftrightarrow B) = 1$ natanko tedaj, ko je $v(A) = v(B)$« -/
theorem semantika : (val v (¬ₗA)).toNat = 1 - (val v A).toNat ∧
    (val v (A ∧ₗ B)).toNat = min (val v A).toNat (val v B).toNat ∧
    (val v (A ∨ₗ B)).toNat = max (val v A).toNat (val v B).toNat ∧
    (val v (A ⇒ₗ B)).toNat = max (1 - (val v A).toNat) (val v B).toNat ∧
    ((val v (A ⇔ₗ B)).toNat = 1 ↔ (val v A).toNat = (val v B).toNat) := by
  simp only [val]; cases val v A <;> cases val v B <;> decide

/-- Shefferjev veznik p ↑ q ∼ ¬(p ∧ q) izrazi ¬ in ∧.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#sheffer
besedilo: »$\neg p \sim p \uparrow p$ in $p \wedge q \sim (p \uparrow q) \uparrow (p \uparrow q)$« -/
theorem sheffer : Ekv (¬ₗp) (¬ₗ(p ∧ₗ p)) ∧ Ekv (p ∧ₗ q) (¬ₗ(¬ₗ(p ∧ₗ q) ∧ₗ ¬ₗ(p ∧ₗ q))) := by constructor <;> pokazi

/-- Dokaz s protislovjem: ((p ∧ ¬q) ⇒ (r ∧ ¬r)) ⇒ (p ⇒ q) je tavtologija.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#protislovje-dokaz
besedilo: »temelji na tavtologiji $\big((p \wedge \neg q) \Rightarrow (r \wedge \neg r)\big) \Rightarrow (p \Rightarrow q)$.« -/
theorem protislovje_dokaz : Tavt (((p ∧ₗ ¬ₗq) ⇒ₗ (r ∧ₗ ¬ₗr)) ⇒ₗ (p ⇒ₗ q)) := by pokazi

/-- Število vrstic: 2ⁿ, pri n = 50 več kot 10¹⁵.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#zahtevnost
besedilo: »a ta ima $2^n$ vrstic. Pri $n = 50$ je to več kot $10^{15}$ vrstic.« -/
theorem zahtevnost : (∀ n : ℕ, Fintype.card (Fin n → Bool) = 2 ^ n) ∧ 10 ^ 15 < 2 ^ 50 := by
  refine ⟨fun n => by simp, by norm_num⟩

/-! ## Preveri se -/

/-- Kviz 1.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-1-ni-tavtologija
besedilo: »Pri $p = 1$, $q = 0$ je neresnična; $p \Rightarrow q$ ni tavtologija.« -/
theorem kviz1_ni_tavtologija : val ![true, false, false, false] (P ⇒ₗ Q) = false ∧ ¬ Tavt (P ⇒ₗ Q) :=
  ⟨by decide, fun h => absurd (h ![true, false, false, false]) (by decide)⟩

/-- Kviz 1, razlaga.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-1
besedilo: »Implikacija je kot obljuba: prelomljena je le, ko predpostavka velja, posledica pa ne. Pri $p = 0$ je implikacija resnična ne glede na $q$.« -/
theorem kviz1 : (val v (p ⇒ₗ q) = false ↔ val v p = true ∧ val v q = false) ∧ Posl [¬ₗp] (p ⇒ₗ q) := by
  constructor <;> pokazi

/-- Kviz 2: ¬k ⇒ ¬t ∼ k ∨ ¬t; pri k = t = 1 je resnična.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-2-napacna
besedilo: »To je $\neg k \Rightarrow \neg t \sim k \vee \neg t$, kar je resnično tudi pri kisli in topli raztopini.« -/
theorem kviz2_napacna : Ekv (¬ₗp ⇒ₗ ¬ₗq) (p ∨ₗ ¬ₗq) ∧ Posl [p, q] (¬ₗp ⇒ₗ ¬ₗq) := by constructor <;> pokazi

/-- Kviz 2: De Morgan; ¬p ∧ ¬q je močnejša in izključuje p = 1, q = 0, ki ga ¬(p ∧ q) dopušča.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-2
besedilo: »Po De Morganu je $\neg(p \wedge q) \sim \neg p \vee \neg q$. Izjava »ni kisla in ni topla« je močnejša: izključuje tudi primer, ko je raztopina kisla, a hladna.« -/
theorem kviz2 : Ekv (¬ₗ(p ∧ₗ q)) (¬ₗp ∨ₗ ¬ₗq) ∧ Posl [¬ₗp ∧ₗ ¬ₗq] (¬ₗ(p ∧ₗ q)) ∧
    val ![true, false, false, false] (¬ₗ(P ∧ₗ Q)) = true ∧ val ![true, false, false, false] (¬ₗP ∧ₗ ¬ₗQ) = false :=
  ⟨by pokazi, by pokazi, by decide, by decide⟩

/-- Kviz 3.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-3
besedilo: »Vsaka spremenljivka ima dve vrednosti, zato je določil $2^4 = 16$.« -/
theorem kviz3 : Fintype.card Bool = 2 ∧ Fintype.card (Fin 4 → Bool) = 2 ^ 4 ∧ 2 ^ 4 = 16 := by simp

/-- Kviz 4: pri p = 0, q = 1 je (p ⇒ q) ⇒ (q ⇒ p) neresnična.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-4-obrat
besedilo: »Implikacija in njen obrat nista enakovredna: pri $p = 0$, $q = 1$ je formula neresnična.« -/
theorem kviz4_obrat : ¬ Ekv (P ⇒ₗ Q) (Q ⇒ₗ P) ∧
    val ![false, true, false, false] ((P ⇒ₗ Q) ⇒ₗ (Q ⇒ₗ P)) = false :=
  ⟨fun h => absurd (h ![false, true, false, false]) (by decide), by decide⟩

/-- Kviz 4.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-4-disjunkcija
besedilo: »Pri $p = 0$, $q = 1$ je disjunkcija resnična, $p$ pa ne.« -/
theorem kviz4_disjunkcija : val ![false, true, false, false] (P ∨ₗ Q) = true ∧
    val ![false, true, false, false] P = false := by decide

/-- Kviz 4: (p ∧ (p ⇒ q)) ⇒ q je tavtologija, prvi dve formuli sta pri p = 0, q = 1 neresnični, p ∧ ¬p je protislovje.
trditev: UNI-ULFMF-LOGIKA/izjavni-racun#kviz-4
besedilo: »To je modus ponens: če sta $p$ in $p \Rightarrow q$ resnični, mora biti resnična $q$. Prvi dve formuli sta neresnični pri $p = 0$, $q = 1$, zadnja je protislovje.« -/
theorem kviz4 : Posl [p, p ⇒ₗ q] q ∧ Tavt ((p ∧ₗ (p ⇒ₗ q)) ⇒ₗ q) ∧
    val ![false, true, false, false] ((P ⇒ₗ Q) ⇒ₗ (Q ⇒ₗ P)) = false ∧
    val ![false, true, false, false] ((P ∨ₗ Q) ⇒ₗ P) = false ∧ Prot (p ∧ₗ ¬ₗp) :=
  ⟨by pokazi, by pokazi, by decide, by decide, by pokazi⟩

end Evklid.Lekcije.UNI_ULFMF_LOGIKA.IzjavniRacun
