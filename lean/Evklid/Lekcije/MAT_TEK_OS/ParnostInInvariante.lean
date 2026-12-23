/-
vir: content/lessons/MAT-TEK-OS/parnost-in-invariante.md
sha256: 03fcc4a4f9f2f55244c70ed092f0341af1bb8cee7565f11e3830323d6538c8d8
Model: postopek je relacija koraka, »dosegljivo« je `Relation.ReflTransGen` (poljubno mnogo korakov). Števila na tabli so
multimnožica naravnih števil. Polje je par (vrstica, stolpec) od 0 naprej, barva je (vrstica + stolpec) mod 2,
0 = temno (kot (0, 0) je temen). Domina je par sosednjih polj; pokritje množice polj B je končna množica paroma tujih
domin z unijo B; pokritje s ploščicami 1 × 4 (`Pokrije4`) je enako, ploščica so štiri zaporedna polja v vrstici ali
stolpcu. Kovanci so Fin 7 → Bool (true = grb navzgor).
Ni v Leanu: zgodbe in risba šahovnice; simulacija »Barvanje šahovnice in domine«; navodila in recept za naloge;
vprašanja in ponujeni odgovori kviza; tabela simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.ParnostInInvariante

open Relation

/-! ## Invarianta -/

/-- Invarianta: če ima cilj drugo vrednost kot začetek, ni dosegljiv.
trditev: MAT-TEK-OS/parnost-in-invariante#invarianta
besedilo: »Če ima začetek eno vrednost invariante, cilj pa drugo, cilja ne dosežeš nikoli. Vsak korak namreč ohrani vrednost začetka.« -/
theorem invarianta {S V : Type} (korak : S → S → Prop) (I : S → V) (hI : ∀ s t, korak s t → I s = I t) (s t : S) :
    (ReflTransGen korak s t → I t = I s) ∧ (I s ≠ I t → ¬ ReflTransGen korak s t) := by
  have key : ReflTransGen korak s t → I t = I s := by
    intro h
    induction h with
    | refl => rfl
    | tail _ h ih => rw [← hI _ _ h, ih]
  exact ⟨key, fun hne h => hne (key h).symm⟩

example := invarianta (fun a b : ℤ => b = a + 2) (fun a => a % 2) (fun s t h => by omega) 7 0

/-- Korak na tabli: a in b zamenjamo z a + b.
pomozno -/
def KorakVsota (M N : Multiset ℕ) : Prop := ∃ a b s, M = a ::ₘ b ::ₘ s ∧ N = (a + b) ::ₘ s

/-- Korak na tabli: a ≥ b zamenjamo z razliko a − b.
pomozno -/
def KorakRazlika (M N : Multiset ℕ) : Prop := ∃ a b s, b ≤ a ∧ M = a ::ₘ b ::ₘ s ∧ N = (a - b) ::ₘ s

/-- Tabla 1, 2, 3, 4: vsota se pri koraku ohrani; eno samo število n lahko ostane natanko tedaj, ko je n = 10.
trditev: MAT-TEK-OS/parnost-in-invariante#tabla-vsota
besedilo: »Vsota vseh števil na tabli se pri tem ne spremeni, saj $a$ in $b$ zamenjaš z $a + b$. Zato je na koncu na tabli število $1 + 2 + 3 + 4 = 10$, ne glede na vrstni red.« -/
theorem tabla_vsota : (∀ M N, KorakVsota M N → M.sum = N.sum) ∧ 1 + 2 + 3 + 4 = 10 ∧
    ∀ n : ℕ, ReflTransGen KorakVsota {1, 2, 3, 4} {n} ↔ n = 10 := by
  have key : ∀ M N, KorakVsota M N → M.sum = N.sum := by
    rintro M N ⟨a, b, s, rfl, rfl⟩
    simp [add_assoc]
  refine ⟨key, by norm_num, fun n => ⟨fun h => ?_, ?_⟩⟩
  · have := (invarianta KorakVsota Multiset.sum key _ _).1 h
    simpa using this
  · rintro rfl
    exact .head ⟨1, 2, {3, 4}, rfl, rfl⟩ (.head ⟨3, 3, {4}, rfl, rfl⟩ (.single ⟨6, 4, 0, rfl, rfl⟩))

example := tabla_vsota.1 {1, 2} {3} ⟨1, 2, 0, rfl, rfl⟩

/-! ## Parnost -/

/-- Parnost: število je sodo, če je deljivo z 2, liho, če ni.
trditev: MAT-TEK-OS/parnost-in-invariante#parnost
besedilo: »Število je **sodo**, če je deljivo z $2$, in **liho**, če ni.« -/
theorem parnost (n : ℤ) : (Even n ↔ 2 ∣ n) ∧ (Odd n ↔ ¬ 2 ∣ n) := by
  rw [← Int.not_even_iff_odd, even_iff_two_dvd]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- Tabela, vrstica »sodo«: sodo + sodo = sodo, sodo + liho = liho.
trditev: MAT-TEK-OS/parnost-in-invariante#tabela-sodo
besedilo: »| **sodo** | sodo | liho |« -/
theorem tabela_sodo : (∀ a b : ℤ, Even a ∧ Even b → Even (a + b)) ∧ ∀ a b : ℤ, Even a ∧ Odd b → Odd (a + b) :=
  ⟨fun _ _ h => h.1.add h.2, fun _ _ h => h.1.add_odd h.2⟩

example := tabela_sodo.1 2 4 (by decide)

example := tabela_sodo.2 2 3 (by decide)

/-- Tabela, vrstica »liho«: liho + sodo = liho, liho + liho = sodo.
trditev: MAT-TEK-OS/parnost-in-invariante#tabela-liho
besedilo: »| **liho** | liho | sodo |« -/
theorem tabela_liho : (∀ a b : ℤ, Odd a ∧ Even b → Odd (a + b)) ∧ ∀ a b : ℤ, Odd a ∧ Odd b → Even (a + b) :=
  ⟨fun _ _ h => h.1.add_even h.2, fun _ _ h => h.1.add_odd h.2⟩

example := tabela_liho.1 3 4 (by decide)

example := tabela_liho.2 3 5 (by decide)

/-- Vsota seznama celih števil je liha natanko tedaj, ko je lihih sumandov liho mnogo.
trditev: MAT-TEK-OS/parnost-in-invariante#vsota-liha
besedilo: »vsota je liha natanko takrat, ko ima **liho število lihih sumandov**. Sodi sumandi na parnost ne vplivajo.« -/
theorem vsota_liha (l : List ℤ) : (Odd l.sum ↔ Odd (l.countP fun a => decide (Odd a))) ∧
    ∀ a b : ℤ, Even a → (Odd (a + b) ↔ Odd b) := by
  refine ⟨?_, fun a b ha => by rw [Int.odd_add]; simp [ha, ← Int.not_even_iff_odd]⟩
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.sum_cons, List.countP_cons]
    by_cases ha : Odd a
    · simp only [ha, decide_true, ite_true]
      rw [Int.odd_add, Nat.odd_add, ← Int.not_odd_iff_even, ih]
      simp [ha, ← Nat.not_odd_iff_even]
    · simp only [ha, decide_false]
      rw [Int.odd_add, ← Int.not_odd_iff_even, ih]
      simp [ha]

example := (vsota_liha [13, 25]).2 2 3 (by decide)

/-- a − b in a + b se razlikujeta za 2b, zato sta iste parnosti.
trditev: MAT-TEK-OS/parnost-in-invariante#razlika
besedilo: »Enako velja za razliko, ker se $a - b$ in $a + b$ razlikujeta za $2b$, ki je sodo.« -/
theorem razlika (a b : ℤ) : (a + b) - (a - b) = 2 * b ∧ Even (2 * b) ∧ (Odd (a - b) ↔ Odd (a + b)) := by
  refine ⟨by ring, even_two_mul b, ?_⟩
  rw [Int.odd_sub, Int.odd_add]

/-- Premisli: pet lihih sumandov, vsota 175.
trditev: MAT-TEK-OS/parnost-in-invariante#pet-lihih
besedilo: »Liha. Vsi sumandi so lihi in teh je $5$, kar je liho število. Za kontrolo: vsota je $175$.« -/
theorem pet_lihih : [13, 25, 37, 41, 59].countP (fun a => decide (Odd a)) = 5 ∧ [13, 25, 37, 41, 59].length = 5 ∧ Odd 5 ∧
    13 + 25 + 37 + 41 + 59 = 175 ∧ Odd 175 := by decide

/-- Količina, ki se vsakič spremeni za sodo število, ohranja parnost.
trditev: MAT-TEK-OS/parnost-in-invariante#soda-sprememba
besedilo: »Če se količina pri vsakem koraku spremeni za sodo število, se njena parnost ohrani.« -/
theorem soda_sprememba (g : ℕ → ℤ) (h : ∀ n, Even (g (n + 1) - g n)) (n : ℕ) : Even (g n) ↔ Even (g 0) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← ih]; exact Int.even_sub.1 (h n)

example := soda_sprememba (fun n => 7 - 2 * n) (fun n => ⟨-1, by push_cast; ring⟩) 3

/-! ## Barvanje polj in domine -/

/-- Sosednji polji (skupna stranica). -/
@[expose] def Sosed (p q : ℕ × ℕ) : Prop :=
  (p.1 = q.1 ∧ (p.2 + 1 = q.2 ∨ q.2 + 1 = p.2)) ∨ (p.2 = q.2 ∧ (p.1 + 1 = q.1 ∨ q.1 + 1 = p.1))

instance (p q : ℕ × ℕ) : Decidable (Sosed p q) := by unfold Sosed; infer_instance

/-- Barva polja: 0 = temno, 1 = belo. -/
def barva (p : ℕ × ℕ) : ℕ := (p.1 + p.2) % 2

/-- Tabla m × n. -/
def tabla (m n : ℕ) : Finset (ℕ × ℕ) := Finset.range m ×ˢ Finset.range n

/-- Temna polja množice B. -/
def temna (B : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := B.filter fun p => barva p = 0

/-- Bela polja množice B. -/
def bela (B : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := B.filter fun p => barva p = 1

/-- Množica domin D (parov sosednjih polj) pokrije B: domine so paroma tuje, unija je B. -/
@[expose] def Pokrije (D : Finset ((ℕ × ℕ) × (ℕ × ℕ))) (B : Finset (ℕ × ℕ)) : Prop :=
  (∀ d ∈ D, Sosed d.1 d.2) ∧
  (∀ d ∈ D, ∀ e ∈ D, d ≠ e → Disjoint ({d.1, d.2} : Finset (ℕ × ℕ)) {e.1, e.2}) ∧
  D.biUnion (fun d => {d.1, d.2}) = B

instance (D : Finset ((ℕ × ℕ) × (ℕ × ℕ))) (B : Finset (ℕ × ℕ)) : Decidable (Pokrije D B) := by
  unfold Pokrije; infer_instance

/-- Sosednji polji sta različnih barv.
trditev: MAT-TEK-OS/parnost-in-invariante#sosednji
besedilo: »sosednji polji imata vedno različni barvi.« -/
theorem sosednji (p q : ℕ × ℕ) (h : Sosed p q) : barva p ≠ barva q ∧ (barva p = 0 ∨ barva p = 1) := by
  simp only [Sosed, barva] at *
  omega

example := sosednji (0, 0) (0, 1) (by decide)

/-- k domin pokrije k temnih in k belih polj; pokrita množica ima zato enako temnih in belih polj.
trditev: MAT-TEK-OS/parnost-in-invariante#domine
besedilo: »Če položimo $k$ domin, pokrijejo $k$ temnih in $k$ belih polj. Za pokritje mora biti temnih in belih polj enako.« -/
theorem domine (D : Finset ((ℕ × ℕ) × (ℕ × ℕ))) (B : Finset (ℕ × ℕ)) (h : Pokrije D B) :
    (temna B).card = D.card ∧ (bela B).card = D.card := by
  obtain ⟨h1, h2, rfl⟩ := h
  have key (c : ℕ) (hc : c = 0 ∨ c = 1) :
      ((D.biUnion fun d => ({d.1, d.2} : Finset (ℕ × ℕ))).filter fun p => barva p = c).card = D.card := by
    rw [Finset.filter_biUnion, Finset.card_biUnion]
    · rw [Finset.card_eq_sum_ones]
      refine Finset.sum_congr rfl fun d hd => ?_
      have hs := sosednji _ _ (h1 d hd)
      have hs' : barva d.2 = 0 ∨ barva d.2 = 1 := by simp only [barva]; omega
      rw [Finset.card_eq_one]
      by_cases hd1 : barva d.1 = c
      · refine ⟨d.1, ?_⟩
        rw [Finset.filter_insert, ite_eq_left hd1, Finset.filter_singleton, ite_eq_right (by omega)]
        rfl
      · refine ⟨d.2, ?_⟩
        rw [Finset.filter_insert, ite_eq_right hd1, Finset.filter_singleton, ite_eq_left (by omega)]
    · intro d hd e he hde
      exact Finset.disjoint_filter_filter (h2 d hd e he hde)
  exact ⟨key 0 (Or.inl rfl), key 1 (Or.inr rfl)⟩

example := domine {((0, 0), (0, 1))} {(0, 0), (0, 1)} (by decide)

/-- Uvod: okrnjena šahovnica ima 62 polj, 31 domin pokrije 62 polj.
trditev: MAT-TEK-OS/parnost-in-invariante#dvainsestdeset
besedilo: »Ostane $64 - 2 = 62$ polj, domine pa pokrijejo $31 \cdot 2 = 62$ polj.« -/
theorem dvainsestdeset : (tabla 8 8).card = 64 ∧ (tabla 8 8 \ {(0, 0), (7, 7)}).card = 62 ∧ 64 - 2 = 62 ∧
    31 * 2 = 62 := by decide +kernel

/-- Šahovnica brez nasprotnih kotov: 30 temnih in 32 belih polj, pokritja z dominami ni.
trditev: MAT-TEK-OS/parnost-in-invariante#okrnjena
besedilo: »Nasprotna kota šahovnice sta iste barve, oba temna. Po izrezu ostane $32 - 2 = 30$ temnih in $32$ belih polj. $31$ domin bi pokrilo $31$ temnih polj, a teh je le $30$. Pokritje ni mogoče, in to je dokaz.« -/
theorem okrnjena : barva (0, 0) = 0 ∧ barva (7, 7) = 0 ∧ (temna (tabla 8 8)).card = 32 ∧ 32 - 2 = 30 ∧
    (temna (tabla 8 8 \ {(0, 0), (7, 7)})).card = 30 ∧ (bela (tabla 8 8 \ {(0, 0), (7, 7)})).card = 32 ∧
    ¬ ∃ D, Pokrije D (tabla 8 8 \ {(0, 0), (7, 7)}) := by
  have h1 : (temna (tabla 8 8 \ {(0, 0), (7, 7)})).card = 30 := by decide +kernel
  have h2 : (bela (tabla 8 8 \ {(0, 0), (7, 7)})).card = 32 := by decide +kernel
  refine ⟨by decide, by decide, by decide +kernel, by norm_num, h1, h2, ?_⟩
  rintro ⟨D, hD⟩
  have := domine D _ hD
  omega

/-- Pokritje šahovnice brez kotov iste vrstice: 3 domine v prvi vrstici, po 4 v ostalih sedmih.
pomozno -/
def pokritje31 : Finset ((ℕ × ℕ) × (ℕ × ℕ)) :=
  ((Finset.range 3).image fun c => ((0, 2 * c + 1), (0, 2 * c + 2))) ∪
    ((Finset.range 7 ×ˢ Finset.range 4).image fun r => ((r.1 + 1, 2 * r.2), (r.1 + 1, 2 * r.2 + 1)))

/-- Premisli: kota v isti vrstici sta različnih barv, ostane 31 + 31 polj, pokritje z 31 dominami obstaja.
trditev: MAT-TEK-OS/parnost-in-invariante#ista-vrstica
besedilo: »Kota v isti vrstici sta različnih barv, ker sta $7$ korakov narazen, zato ostane $31$ temnih in $31$ belih polj. Barvanje ne prepove ničesar. Pokritje tu obstaja: preostalih $6$ polj spodnje vrstice pokrijejo $3$ vodoravne domine, vsako od ostalih $7$ vrstic pa $4$ domine. Skupaj $3 + 7 \cdot 4 = 31$ domin.« -/
theorem ista_vrstica : barva (0, 0) ≠ barva (0, 7) ∧ (temna (tabla 8 8 \ {(0, 0), (0, 7)})).card = 31 ∧
    (bela (tabla 8 8 \ {(0, 0), (0, 7)})).card = 31 ∧ Pokrije pokritje31 (tabla 8 8 \ {(0, 0), (0, 7)}) ∧
    pokritje31.card = 31 ∧ 3 + 7 * 4 = 31 := by
  refine ⟨by decide, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by norm_num⟩

/-- Skakačeva poteza na mreži celih števil.
pomozno -/
def Skok (p q : ℤ × ℤ) : Prop := (|q.1 - p.1| = 1 ∧ |q.2 - p.2| = 2) ∨ (|q.1 - p.1| = 2 ∧ |q.2 - p.2| = 1)

/-- Skakač po n potezah: vrednost barve se spremeni za n (mod 2).
pomozno -/
theorem skok_barva (w : ℕ → ℤ × ℤ) (h : ∀ n, Skok (w n) (w (n + 1))) (n : ℕ) :
    ((w n).1 + (w n).2) % 2 = ((w 0).1 + (w 0).2 + n) % 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have := h n
    simp only [Skok, abs_eq (show (0 : ℤ) ≤ 1 by norm_num), abs_eq (show (0 : ℤ) ≤ 2 by norm_num)] at this
    push_cast
    omega

/-- Skakač: po lihem številu potez je na drugi barvi, po sodem na isti.
trditev: MAT-TEK-OS/parnost-in-invariante#skakac
besedilo: »Tudi skakač vsako potezo zamenja barvo polja. Po lihem številu potez je na drugi barvi kot na začetku, po sodem na isti.« -/
theorem skakac (w : ℕ → ℤ × ℤ) (h : ∀ n, Skok (w n) (w (n + 1))) (n : ℕ) :
    ((w (n + 1)).1 + (w (n + 1)).2) % 2 ≠ ((w n).1 + (w n).2) % 2 ∧
    (((w n).1 + (w n).2) % 2 = ((w 0).1 + (w 0).2) % 2 ↔ n % 2 = 0) := by
  have h1 := skok_barva w h n
  have h2 := skok_barva w h (n + 1)
  push_cast at h2
  omega

example := skakac (fun n => (n, 2 * n)) (fun n => Or.inl (by push_cast; constructor <;> ring_nf <;> norm_num)) 7

/-! ## Primer 1 -/

/-- Število grbov navzgor. -/
def grbi (c : Fin 7 → Bool) : ℕ := (Finset.univ.filter fun i => c i = true).card

/-- Obrnemo kovanca i in j.
pomozno -/
def obrni (c : Fin 7 → Bool) (i j : Fin 7) : Fin 7 → Bool := fun k => if k = i ∨ k = j then !c k else c k

/-- Korak: obrnemo natanko dva (različna) kovanca.
pomozno -/
def KorakKovanca (c d : Fin 7 → Bool) : Prop := ∃ i j, i ≠ j ∧ d = obrni c i j

/-- Pri koraku se število grbov spremeni za −2 (dva grba), 0 (grb in cifra) ali +2 (dve cifri).
pomozno -/
theorem sprememba (c : Fin 7 → Bool) (i j : Fin 7) (hij : i ≠ j) :
    (grbi (obrni c i j) : ℤ) = grbi c + (if c i then -1 else 1) + (if c j then -1 else 1) := by
  have h (d : Fin 7 → Bool) : (grbi d : ℤ) = ∑ k, if d k then 1 else 0 := by
    simp [grbi]
  have h2 : ∑ k, ((if obrni c i j k then (1 : ℤ) else 0) - (if c k then 1 else 0)) =
      ∑ k, ((if k = i then (if c i then (-1 : ℤ) else 1) else 0) + (if k = j then (if c j then -1 else 1) else 0)) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    unfold obrni
    by_cases h1 : k = i
    · subst h1; cases c k <;> simp [hij]
    · by_cases h2 : k = j
      · subst h2; cases c k <;> simp [h1]
      · simp [h1, h2]
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq', ← h, ← h] at h2
  simp only [Finset.mem_univ, ite_true] at h2
  linarith

/-- Primer 1, korak 2: sprememba je soda, parnost števila grbov je invarianta.
trditev: MAT-TEK-OS/parnost-in-invariante#p1-invarianta
besedilo: »Sprememba je vedno soda, zato se parnost števila $g$ ne spremeni: to je invarianta.« -/
theorem p1_invarianta (c d : Fin 7 → Bool) (h : KorakKovanca c d) :
    Even ((grbi d : ℤ) - grbi c) ∧ grbi c % 2 = grbi d % 2 := by
  obtain ⟨i, j, hij, rfl⟩ := h
  have := sprememba c i j hij
  rw [Int.even_iff]
  split_ifs at this <;> omega

example := p1_invarianta (fun _ => true) (obrni (fun _ => true) 0 1) ⟨0, 1, by decide, rfl⟩

/-- Primer 1, korak 3: začetek in cilj.
trditev: MAT-TEK-OS/parnost-in-invariante#p1-zacetek
besedilo: »Na začetku je $g = 7$, kar je liho. Cilj je $g = 0$, kar je sodo.« -/
theorem p1_zacetek : grbi (fun _ => true) = 7 ∧ Odd 7 ∧ grbi (fun _ => false) = 0 ∧ Even 0 := by decide

/-- Primer 1, odgovor: stanje »vsi s cifro navzgor« ni dosegljivo.
trditev: MAT-TEK-OS/parnost-in-invariante#p1-odgovor
besedilo: »Odgovor: ne, tega ne moreš doseči, ne glede na to, kako obračaš.« -/
theorem p1_odgovor : ¬ ReflTransGen KorakKovanca (fun _ => true) (fun _ => false) :=
  (invarianta KorakKovanca (fun c => grbi c % 2) (fun s t h => (p1_invarianta s t h).2) _ _).2 (by decide)

/-! ## Primer 2 -/

/-- Parnost vsote se pri koraku z razliko ohrani; vsota se zmanjša za 2b.
pomozno -/
theorem razlika_parnost (M N : Multiset ℕ) (h : KorakRazlika M N) : (∃ b, M.sum = N.sum + 2 * b) ∧ M.sum % 2 = N.sum % 2 := by
  obtain ⟨a, b, s, hab, rfl, rfl⟩ := h
  simp only [Multiset.sum_cons]
  exact ⟨⟨b, by omega⟩, by omega⟩

/-- Zadnje število ima parnost začetne vsote.
pomozno -/
theorem zadnje (M : Multiset ℕ) (n : ℕ) (h : ReflTransGen KorakRazlika M {n}) : n % 2 = M.sum % 2 := by
  have := (invarianta KorakRazlika (fun M => M.sum % 2) (fun s t h => (razlika_parnost s t h).2) M {n}).1 h
  simpa using this

/-- Primer 2, okvir.
trditev: MAT-TEK-OS/parnost-in-invariante#p2-okvir
besedilo: »Opazuj parnost vsote vseh števil na tabli; $a + b$ in $a - b$ sta iste parnosti.« -/
theorem p2_okvir (a b : ℤ) : Even (a + b) ↔ Even (a - b) := by rw [Int.even_add, Int.even_sub]

/-- Primer 2, korak 1: vsota ni invarianta (3, 1 → 2).
trditev: MAT-TEK-OS/parnost-in-invariante#p2-ni-invarianta
besedilo: »Vsota se pri koraku spremeni: namesto $a + b$ je na tabli $a - b$. Vsota torej ni invarianta.« -/
theorem p2_ni_invarianta : ∃ M N, KorakRazlika M N ∧ M.sum ≠ N.sum :=
  ⟨{3, 1}, {2}, ⟨3, 1, 0, by norm_num, rfl, rfl⟩, by decide⟩

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/parnost-in-invariante#p2-parnost
besedilo: »Razlika med $a + b$ in $a - b$ je $2b$, kar je sodo. Vsota se zmanjša za sodo število, zato se njena **parnost** ohrani.« -/
theorem p2_parnost : (∀ a b : ℤ, (a + b) - (a - b) = 2 * b) ∧
    ∀ M N, KorakRazlika M N → (∃ b, M.sum = N.sum + 2 * b) ∧ M.sum % 2 = N.sum % 2 :=
  ⟨fun a b => by ring, razlika_parnost⟩

example := p2_parnost.2 {3, 1} {2} ⟨3, 1, 0, by norm_num, rfl, rfl⟩

/-- Primer 2, korak 3.
trditev: MAT-TEK-OS/parnost-in-invariante#p2-vsota
besedilo: »Začetna vsota: $1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 + 10 = 55$, kar je liho.« -/
theorem p2_vsota : 1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 + 10 = 55 ∧ Odd 55 := by decide

/-- Primer 2, odgovor: zadnje število je liho, torej ni 0.
trditev: MAT-TEK-OS/parnost-in-invariante#p2-odgovor
besedilo: »Odgovor: ne, zadnje število je vedno liho, torej ni nikoli $0$.« -/
theorem p2_odgovor (n : ℕ) (h : ReflTransGen KorakRazlika {1, 2, 3, 4, 5, 6, 7, 8, 9, 10} {n}) : Odd n ∧ n ≠ 0 := by
  have := zadnje _ n h
  rw [show ({1, 2, 3, 4, 5, 6, 7, 8, 9, 10} : Multiset ℕ).sum % 2 = 1 by decide] at this
  exact ⟨Nat.odd_iff.2 this, by omega⟩

/-- Primer izpolnljivosti: razlike 10−9, 8−7, 6−5, 4−3, 2−1 dajo pet enic, nato 0, 0 in na koncu 1.
pomozno -/
theorem p2_odgovor_izpolnljivo : Odd 1 ∧ 1 ≠ 0 := p2_odgovor 1 (by
  have k (a b : ℕ) (s : Multiset ℕ) (h : b ≤ a) : KorakRazlika (a ::ₘ b ::ₘ s) ((a - b) ::ₘ s) := ⟨a, b, s, h, rfl, rfl⟩
  have e0 : ({1, 2, 3, 4, 5, 6, 7, 8, 9, 10} : Multiset ℕ) = 10 ::ₘ 9 ::ₘ {1, 2, 3, 4, 5, 6, 7, 8} := by decide
  have e1 : ((10 - 9) ::ₘ {1, 2, 3, 4, 5, 6, 7, 8} : Multiset ℕ) = 8 ::ₘ 7 ::ₘ {1, 1, 2, 3, 4, 5, 6} := by decide
  have e2 : ((8 - 7) ::ₘ {1, 1, 2, 3, 4, 5, 6} : Multiset ℕ) = 6 ::ₘ 5 ::ₘ {1, 1, 1, 2, 3, 4} := by decide
  have e3 : ((6 - 5) ::ₘ {1, 1, 1, 2, 3, 4} : Multiset ℕ) = 4 ::ₘ 3 ::ₘ {1, 1, 1, 1, 2} := by decide
  have e4 : ((4 - 3) ::ₘ {1, 1, 1, 1, 2} : Multiset ℕ) = 2 ::ₘ 1 ::ₘ {1, 1, 1, 1} := by decide
  have e5 : ((2 - 1) ::ₘ {1, 1, 1, 1} : Multiset ℕ) = 1 ::ₘ 1 ::ₘ {1, 1, 1} := by decide
  have e6 : ((1 - 1) ::ₘ {1, 1, 1} : Multiset ℕ) = 1 ::ₘ 1 ::ₘ {1, 0} := by decide
  have e7 : ((1 - 1) ::ₘ {1, 0} : Multiset ℕ) = 1 ::ₘ 0 ::ₘ {0} := by decide
  have e8 : ((1 - 0) ::ₘ {0} : Multiset ℕ) = 1 ::ₘ 0 ::ₘ 0 := by decide
  rw [e0]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e1]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e2]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e3]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e4]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e5]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e6]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e7]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [e8]
  exact .single (k _ _ _ (by norm_num)))

/-! ## Primer 3 -/

/-- Primer 3, korak 1: tabla 5 × 5 ima 13 temnih in 12 belih polj.
trditev: MAT-TEK-OS/parnost-in-invariante#p3-barve
besedilo: »V vsaki vrstici se barve izmenjujejo, zato je temnih polj $3 + 2 + 3 + 2 + 3 = 13$ in belih $25 - 13 = 12$.« -/
theorem p3_barve : (List.range 5).map (fun r => ((temna (tabla 5 5)).filter fun p => p.1 = r).card) = [3, 2, 3, 2, 3] ∧
    3 + 2 + 3 + 2 + 3 = 13 ∧ (temna (tabla 5 5)).card = 13 ∧ (tabla 5 5).card = 25 ∧ 25 - 13 = 12 ∧
    (bela (tabla 5 5)).card = 12 := by decide +kernel

/-- Hrošči s temnih polj skočijo na bela; dva pristaneta na istem polju, neko polje ostane prazno.
trditev: MAT-TEK-OS/parnost-in-invariante#p3-odgovor
besedilo: »Odgovor: ne, po skoku je vsaj eno polje prazno in na vsaj enem sta vsaj dva hrošča.« -/
theorem p3_odgovor (f : ℕ × ℕ → ℕ × ℕ) (hf : ∀ p ∈ tabla 5 5, f p ∈ tabla 5 5 ∧ Sosed p (f p)) :
    (∃ q ∈ tabla 5 5, ∀ p ∈ tabla 5 5, f p ≠ q) ∧
    ∃ p ∈ tabla 5 5, ∃ q ∈ tabla 5 5, p ≠ q ∧ f p = f q := by
  have hm : ∀ p ∈ temna (tabla 5 5), f p ∈ bela (tabla 5 5) := by
    intro p hp
    obtain ⟨hp1, hp2⟩ := Finset.mem_filter.1 hp
    obtain ⟨h1, h2⟩ := hf p hp1
    refine Finset.mem_filter.2 ⟨h1, ?_⟩
    have := (sosednji _ _ h2).1
    simp only [barva] at *
    omega
  obtain ⟨p, hp, q, hq, hpq, h⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (by rw [p3_barve.2.2.1, p3_barve.2.2.2.2.2]; norm_num) hm
  have hp' := (Finset.mem_filter.1 hp).1
  have hq' := (Finset.mem_filter.1 hq).1
  refine ⟨?_, p, hp', q, hq', hpq, h⟩
  by_contra hc
  push Not at hc
  exact hpq (Finset.inj_on_of_surj_on_of_card_le (fun a _ => f a) (fun a ha => (hf a ha).1)
    (fun b hb => (hc b hb).imp fun a ha => ⟨ha.1, ha.2⟩) le_rfl hp' hq' h)

example := p3_odgovor (fun p => if p.2 = 0 then (p.1, 1) else (p.1, p.2 - 1)) (by decide +kernel)

/-- Primer 3, okvir: skok na sosednje polje zamenja barvo.
trditev: MAT-TEK-OS/parnost-in-invariante#p3-okvir
besedilo: »Šahovsko barvanje: skok na sosednje polje vedno zamenja barvo.« -/
theorem p3_okvir (p q : ℕ × ℕ) (h : Sosed p q) : barva q = 1 - barva p := by
  simp only [Sosed, barva] at *
  omega

example := p3_okvir (0, 0) (1, 0) (by decide)

/-! ## Primer 4 -/

/-- Primer 4, korak 1: tabla 7 × 7 ima 25 temnih in 24 belih polj.
trditev: MAT-TEK-OS/parnost-in-invariante#p4-barve
besedilo: »Izmenjujejo se vrstice s $4$ in s $3$ temnimi polji, zato je temnih $4 + 3 + 4 + 3 + 4 + 3 + 4 = 25$ in belih $49 - 25 = 24$.« -/
theorem p4_barve :
    (List.range 7).map (fun r => ((temna (tabla 7 7)).filter fun p => p.1 = r).card) = [4, 3, 4, 3, 4, 3, 4] ∧
    4 + 3 + 4 + 3 + 4 + 3 + 4 = 25 ∧ (temna (tabla 7 7)).card = 25 ∧ (tabla 7 7).card = 49 ∧ 49 - 25 = 24 ∧
    (bela (tabla 7 7)).card = 24 := by decide +kernel

/-- Primer 4, korak 2.
trditev: MAT-TEK-OS/parnost-in-invariante#p4-polje
besedilo: »Polje ob kotu je sosednje kotu, torej belo.« -/
theorem p4_polje : Sosed (0, 0) (0, 1) ∧ barva (0, 0) = 0 ∧ barva (0, 1) = 1 := by decide

/-- Primer 4, odgovor.
trditev: MAT-TEK-OS/parnost-in-invariante#p4-odgovor
besedilo: »Ostane $25$ temnih in $24 - 1 = 23$ belih polj, skupaj $48$. Za $48$ polj bi potrebovali $24$ domin, ki bi pokrile $24$ temnih in $24$ belih polj. Belih je le $23$, zato pokritje ni mogoče.« -/
theorem p4_odgovor : (temna (tabla 7 7 \ {(0, 1)})).card = 25 ∧ 24 - 1 = 23 ∧ (bela (tabla 7 7 \ {(0, 1)})).card = 23 ∧
    (tabla 7 7 \ {(0, 1)}).card = 48 ∧ 48 = 2 * 24 ∧ ¬ ∃ D, Pokrije D (tabla 7 7 \ {(0, 1)}) := by
  have h1 : (temna (tabla 7 7 \ {(0, 1)})).card = 25 := by decide +kernel
  have h2 : (bela (tabla 7 7 \ {(0, 1)})).card = 23 := by decide +kernel
  refine ⟨h1, by norm_num, h2, by decide +kernel, by norm_num, ?_⟩
  rintro ⟨D, hD⟩
  have := domine D _ hD
  omega

/-! ## Pogoste napake -/

/-- Napačna parnost vsote: 3 + 5 = 8 je sodo; odloča število lihih sumandov.
trditev: MAT-TEK-OS/parnost-in-invariante#napacna-parnost
besedilo: »Npr. $3 + 5 = 8$, kar je sodo. Popravek: štej lihe sumande. Če jih je liho mnogo, je vsota liha, sicer soda.« -/
theorem napacna_parnost : 3 + 5 = 8 ∧ Even 8 ∧
    ∀ l : List ℤ, (Odd l.sum ↔ Odd (l.countP fun a => decide (Odd a))) ∧
      (Even l.sum ↔ ¬ Odd (l.countP fun a => decide (Odd a))) := by
  refine ⟨by norm_num, by decide, fun l => ⟨(vsota_liha l).1, ?_⟩⟩
  rw [← (vsota_liha l).1, Int.not_odd_iff_even]

/-- Lihi rob 2k + 1 (pri k = 2 in k = 3 sta to tabli 5 × 5 in 7 × 7): vsi štirje koti so iste barve, polj te barve je za eno
več.
trditev: MAT-TEK-OS/parnost-in-invariante#lihi-rob
besedilo: »kotna polja so iste barve in te barve je za eno polje več.« -/
theorem lihi_rob (k : ℕ) : barva (0, 0) = 0 ∧ barva (0, 2 * k) = 0 ∧ barva (2 * k, 0) = 0 ∧
    barva (2 * k, 2 * k) = 0 ∧
    (temna (tabla (2 * k + 1) (2 * k + 1))).card = (bela (tabla (2 * k + 1) (2 * k + 1))).card + 1 := by
  refine ⟨rfl, by simp [barva], by simp [barva], by simp only [barva]; omega, ?_⟩
  have h1 : ∑ i ∈ Finset.range (2 * k + 1), (-1 : ℤ) ^ i = 1 := by
    rw [neg_one_geom_sum, ite_eq_right (by simp)]
  have h2 : ∑ p ∈ tabla (2 * k + 1) (2 * k + 1), (-1 : ℤ) ^ (p.1 + p.2) = 1 := by
    simp only [tabla, Finset.sum_product, pow_add, ← Finset.mul_sum, h1, mul_one]
  have h3 : ∀ B : Finset (ℕ × ℕ), ∑ p ∈ B, (-1 : ℤ) ^ (p.1 + p.2) = (temna B).card - (bela B).card := by
    intro B
    rw [temna, bela, Finset.card_filter, Finset.card_filter]
    push_cast
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun p _ => ?_
    rcases Nat.even_or_odd (p.1 + p.2) with h | h
    · simp [barva, h.neg_one_pow, Nat.even_iff.1 h]
    · simp [barva, h.neg_one_pow, Nat.odd_iff.1 h]
  have := h3 (tabla (2 * k + 1) (2 * k + 1))
  omega

/-! ## Povzetek -/

/-- Povzetek: invarianta in nedosegljiv cilj.
trditev: MAT-TEK-OS/parnost-in-invariante#povzetek-invarianta
besedilo: »Če se invarianta na začetku in na cilju razlikuje, cilj ni dosegljiv.« -/
theorem povzetek_invarianta {S V : Type} (korak : S → S → Prop) (I : S → V) (hI : ∀ s t, korak s t → I s = I t)
    (s t : S) (h : I s ≠ I t) : ¬ ReflTransGen korak s t := (invarianta korak I hI s t).2 h

example := povzetek_invarianta (fun a b : ℤ => b = a + 2) (fun a => a % 2) (fun s t h => by omega) 7 0 (by norm_num)

/-- Povzetek: parnost vsote in razlike.
trditev: MAT-TEK-OS/parnost-in-invariante#povzetek-parnost
besedilo: »Parnost: vsota je liha natanko takrat, ko ima liho število lihih sumandov. $a + b$ in $a - b$ sta iste parnosti.« -/
theorem povzetek_parnost : (∀ l : List ℤ, Odd l.sum ↔ Odd (l.countP fun a => decide (Odd a))) ∧
    ∀ a b : ℤ, Even (a + b) ↔ Even (a - b) := ⟨fun l => (vsota_liha l).1, p2_okvir⟩

/-- Povzetek: domina pokrije eno temno in eno belo polje.
trditev: MAT-TEK-OS/parnost-in-invariante#povzetek-domina
besedilo: »Šahovsko barvanje: domina pokrije eno temno in eno belo polje; skok na sosednje polje zamenja barvo.« -/
theorem povzetek_domina (p q : ℕ × ℕ) (h : Sosed p q) :
    ((barva p = 0 ∧ barva q = 1) ∨ (barva p = 1 ∧ barva q = 0)) ∧ barva q ≠ barva p := by
  simp only [Sosed, barva] at *
  omega

example := povzetek_domina (0, 0) (1, 0) (by decide)

/-- Povzetek: šahovnica brez nasprotnih kotov.
trditev: MAT-TEK-OS/parnost-in-invariante#povzetek-sahovnica
besedilo: »Šahovnica $8 \times 8$ brez nasprotnih kotov: $30$ temnih in $32$ belih polj, zato je ne pokrijemo z dominami.« -/
theorem povzetek_sahovnica : (temna (tabla 8 8 \ {(0, 0), (7, 7)})).card = 30 ∧
    (bela (tabla 8 8 \ {(0, 0), (7, 7)})).card = 32 ∧ ¬ ∃ D, Pokrije D (tabla 8 8 \ {(0, 0), (7, 7)}) :=
  ⟨okrnjena.2.2.2.2.1, okrnjena.2.2.2.2.2.1, okrnjena.2.2.2.2.2.2⟩

/-! ## Drugače -/

/-- Luč: po n pritiskih je ugasnjena luč (false) prižgana natanko tedaj, ko je n liho; po 17 pritiskih je prižgana.
trditev: MAT-TEK-OS/parnost-in-invariante#luc
besedilo: »Ker je $17$ liho, je luč prižgana. Pomembna je le parnost števila pritiskov.« -/
theorem luc : Odd 17 ∧ not^[17] false = true ∧ ∀ n : ℕ, not^[n] false = true ↔ Odd n := by
  refine ⟨by decide, by decide, fun n => ?_⟩
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', Nat.odd_add_one, ← ih]
    simp

/-- Kovanci, povzetek recepta.
trditev: MAT-TEK-OS/parnost-in-invariante#recept-kovanci
besedilo: »Pri kovancih iz primera 1: korak spremeni $g$ za $-2$, $0$ ali $+2$; začetek $g = 7$ (liho), cilj $g = 0$ (sodo); vrednosti se razlikujeta → ne gre.« -/
theorem recept_kovanci : (∀ c d, KorakKovanca c d → (grbi d : ℤ) - grbi c = -2 ∨ (grbi d : ℤ) - grbi c = 0 ∨
      (grbi d : ℤ) - grbi c = 2) ∧ grbi (fun _ => true) = 7 ∧ grbi (fun _ => false) = 0 ∧ 7 % 2 ≠ 0 % 2 ∧
    ¬ ReflTransGen KorakKovanca (fun _ => true) (fun _ => false) := by
  refine ⟨?_, by decide, by decide, by norm_num, p1_odgovor⟩
  rintro c d ⟨i, j, hij, rfl⟩
  have := sprememba c i j hij
  split_ifs at this <;> omega

example := recept_kovanci.1 (fun _ => true) (obrni (fun _ => true) 0 1) ⟨0, 1, by decide, rfl⟩

/-- Bolj natančno: ploščica 1 × 4 (vodoravna ali navpična) pokrije dve temni in dve beli polji.
trditev: MAT-TEK-OS/parnost-in-invariante#ploscica-sah
besedilo: »Šahovsko barvanje tu ne pomaga, ker ploščica pokrije dve temni in dve beli polji.« -/
theorem ploscica_sah (r s : ℕ) :
    ((List.range 4).map fun i => barva (r, s + i)).count 0 = 2 ∧ ((List.range 4).map fun i => barva (r, s + i)).count 1 = 2 ∧
    ((List.range 4).map fun i => barva (r + i, s)).count 0 = 2 ∧
    ((List.range 4).map fun i => barva (r + i, s)).count 1 = 2 := by
  have h : ∀ i, barva (r + i, s) = barva (r, s + i) := fun i => by simp only [barva]; congr 1; ring
  simp only [h]
  have h0 : barva (r, s + 1) = 1 - barva (r, s) ∧ barva (r, s + 2) = barva (r, s) ∧ barva (r, s + 3) = 1 - barva (r, s) ∧
      (barva (r, s) = 0 ∨ barva (r, s) = 1) := by simp only [barva]; omega
  obtain ⟨h1, h2, h3, h4⟩ := h0
  simp only [show List.range 4 = [0, 1, 2, 3] from rfl, List.map_cons, List.map_nil, h1, h2, h3, add_zero]
  rcases h4 with h4 | h4 <;> rw [h4] <;> decide

/-- Ploščica 1 × 4 z začetkom v polju (r, s): vodoravna (štiri polja v vrstici) ali navpična (štiri polja v stolpcu). -/
def ploscica4 (vodoravna : Bool) (r s : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range 4).image fun i => if vodoravna then (r, s + i) else (r + i, s)

/-- Množica T ploščic 1 × 4 pokrije B: ploščice so paroma tuje, unija je B. -/
def Pokrije4 (T : Finset (Finset (ℕ × ℕ))) (B : Finset (ℕ × ℕ)) : Prop :=
  (∀ t ∈ T, ∃ v r s, t = ploscica4 v r s) ∧ (∀ t ∈ T, ∀ u ∈ T, t ≠ u → Disjoint t u) ∧ T.biUnion id = B

/-- Ploščica 1 × 4 pokrije natanko eno polje vsake od štirih diagonalnih barv.
pomozno -/
theorem ploscica4_barva (v : Bool) (r s c : ℕ) (hc : c < 4) :
    ((ploscica4 v r s).filter fun p => (p.1 + p.2) % 4 = c).card = 1 := by
  rw [Finset.card_eq_one]
  refine ⟨if v then (r, s + (c + 4 - (r + s) % 4) % 4) else (r + (c + 4 - (r + s) % 4) % 4, s), ?_⟩
  ext ⟨x, y⟩
  cases v <;> simp only [ploscica4, Finset.mem_filter, Finset.mem_image, Finset.mem_range, Finset.mem_singleton,
    Prod.mk.injEq, Bool.false_eq_true, ite_true, ite_false]
  · constructor
    · rintro ⟨⟨i, hi, h1, h2⟩, h⟩
      omega
    · rintro ⟨h1, h2⟩
      exact ⟨⟨_, Nat.mod_lt _ (by norm_num), h1.symm, h2.symm⟩, by omega⟩
  · constructor
    · rintro ⟨⟨i, hi, h1, h2⟩, h⟩
      omega
    · rintro ⟨h1, h2⟩
      exact ⟨⟨_, Nat.mod_lt _ (by norm_num), h1.symm, h2.symm⟩, by omega⟩

/-- Pri pokritju s ploščicami 1 × 4 je polj vsake barve toliko, kot je ploščic.
pomozno -/
theorem pokrije4_barve (T : Finset (Finset (ℕ × ℕ))) (B : Finset (ℕ × ℕ)) (h : Pokrije4 T B) (c : ℕ) (hc : c < 4) :
    (B.filter fun p => (p.1 + p.2) % 4 = c).card = T.card := by
  obtain ⟨h1, h2, rfl⟩ := h
  rw [Finset.filter_biUnion, Finset.card_biUnion, Finset.card_eq_sum_ones]
  · refine Finset.sum_congr rfl fun t ht => ?_
    obtain ⟨v, r, s, rfl⟩ := h1 t ht
    exact ploscica4_barva v r s c hc
  · intro t ht u hu htu
    exact Finset.disjoint_filter_filter (h2 t ht u hu htu)

/-- Bolj natančno: pri štirih diagonalnih barvah (r + s) mod 4 pokrije ploščica 1 × 4 po eno polje vsake barve, na tabli
10 × 10 pa je polj barv 0, 1, 2, 3 po vrsti 25, 26, 25, 24. Zato pokritja table 10 × 10 s ploščicami 1 × 4 ni.
trditev: MAT-TEK-OS/parnost-in-invariante#stiri-barve
besedilo: »Pomaga pa barvanje s štirimi barvami po diagonalah (barva polja je ostanek vsote $r + s$ pri deljenju s $4$, kjer sta $r$ in $s$ številki vrstice in stolpca). Vsaka ploščica pokrije po eno polje vsake barve, polj posameznih barv na tabli pa ni enako.« -/
theorem stiri_barve : (∀ r s : ℕ, ∀ c : Fin 4, ∃! i : Fin 4, (r + (s + (i : ℕ))) % 4 = c) ∧
    (∀ r s : ℕ, ∀ c : Fin 4, ∃! i : Fin 4, (r + (i : ℕ) + s) % 4 = c) ∧
    (List.range 4).map (fun c => ((tabla 10 10).filter fun p => (p.1 + p.2) % 4 = c).card) = [25, 26, 25, 24] ∧
    ¬ ∃ T, Pokrije4 T (tabla 10 10) := by
  have key : ∀ r s : ℕ, ∀ c : Fin 4, ∃! i : Fin 4, (r + (s + (i : ℕ))) % 4 = c := by
    intro r s c
    refine ⟨⟨(c + 4 - (r + s) % 4) % 4, Nat.mod_lt _ (by norm_num)⟩, ?_, ?_⟩
    · have := c.2
      dsimp only
      omega
    · intro i hi
      have := c.2
      have := i.2
      apply Fin.ext
      dsimp only at *
      omega
  refine ⟨key, fun r s c => ?_, by decide +kernel, ?_⟩
  · have := key r s c
    simpa only [add_assoc, add_comm s] using this
  · rintro ⟨T, hT⟩
    have h0 := pokrije4_barve T _ hT 0 (by norm_num)
    have h1 := pokrije4_barve T _ hT 1 (by norm_num)
    rw [show ((tabla 10 10).filter fun p => (p.1 + p.2) % 4 = 0).card = 25 by decide +kernel] at h0
    rw [show ((tabla 10 10).filter fun p => (p.1 + p.2) % 4 = 1).card = 26 by decide +kernel] at h1
    omega

/-- Monovarianta: če se celoštevilska količina pri vsakem koraku samo zmanjša in ni nikoli pod mejo m (oziroma se samo poveča in
ni nikoli nad m), se postopek ustavi: neskončnega zaporedja korakov ni.
trditev: MAT-TEK-OS/parnost-in-invariante#monovarianta
besedilo: »količina, ki se pri vsakem koraku samo poveča (ali samo zmanjša). Če ima samo cele vrednosti in ne more čez neko mejo (npr. pada, a nikoli ni negativna), se postopek nekoč ustavi.« -/
theorem monovarianta {S : Type} (korak : S → S → Prop) (I : S → ℤ) (m : ℤ)
    (h : ((∀ s t, korak s t → I t < I s) ∧ ∀ s, m ≤ I s) ∨ ((∀ s t, korak s t → I s < I t) ∧ ∀ s, I s ≤ m)) :
    ¬ ∃ w : ℕ → S, ∀ n, korak (w n) (w (n + 1)) := by
  rintro ⟨w, hw⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have key : ∀ n : ℕ, I (w n) + n ≤ I (w 0) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => have := h1 _ _ (hw n); push_cast; omega
    have a := key (I (w 0) - m + 1).toNat
    have b := h2 (w (I (w 0) - m + 1).toNat)
    have c := h2 (w 0)
    omega
  · have key : ∀ n : ℕ, I (w 0) + n ≤ I (w n) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => have := h1 _ _ (hw n); push_cast; omega
    have a := key (m - I (w 0) + 1).toNat
    have b := h2 (w (m - I (w 0) + 1).toNat)
    have c := h2 (w 0)
    omega

example := monovarianta (fun a b : ℕ => b < a) (fun a => (a : ℤ)) 0
  (Or.inl ⟨fun s t h => by exact_mod_cast h, fun s => by positivity⟩)

/-! ## Preveri se -/

/-- Kviz 1: invarianta ostane enaka; različni vrednosti pomenita nedosegljiv cilj.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-invarianta
besedilo: »Invarianta ostane enaka pri vsakem koraku. Če je na začetku drugačna kot na cilju, cilja ne dosežemo.« -/
theorem kviz_invarianta {S V : Type} (korak : S → S → Prop) (I : S → V) (hI : ∀ s t, korak s t → I s = I t)
    (s t : S) (h : I s ≠ I t) : ¬ ReflTransGen korak s t := (invarianta korak I hI s t).2 h

example := kviz_invarianta (fun a b : ℤ => b = a + 2) (fun a => a % 2) (fun s t h => by omega) 7 0 (by norm_num)

/-- Kviz 2: dva liha dasta sodo, pet lihih pa liho.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-dva-sumanda
besedilo: »Pravilo »liho $+$ liho $=$ sodo« velja za dva sumanda. Štej: lihih sumandov je $5$, kar je liho.« -/
theorem kviz_dva_sumanda : (∀ a b : ℤ, Odd a ∧ Odd b → Even (a + b)) ∧ Odd 5 ∧
    ∀ a b c d e : ℤ, (Odd a ∧ Odd b ∧ Odd c ∧ Odd d ∧ Odd e) → Odd (a + b + c + d + e) := by
  refine ⟨fun a b h => h.1.add_odd h.2, by decide, ?_⟩
  simp only [Int.odd_iff]
  intro a b c d e h
  omega

example := kviz_dva_sumanda.1 3 5 (by decide)

example := kviz_dva_sumanda.2.2 13 25 37 41 59 (by decide)

/-- Kviz 2: vsota petih lihih števil je liha.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-pet-lihih
besedilo: »Vsota je liha natanko takrat, ko ima liho število lihih sumandov. Pet je liho število.« -/
theorem kviz_pet_lihih : (∀ l : List ℤ, Odd l.sum ↔ Odd (l.countP fun a => decide (Odd a))) ∧ Odd 5 :=
  ⟨fun l => (vsota_liha l).1, by decide⟩

/-- Temno kotno polje brez obeh sosed ne more biti pokrito.
pomozno -/
theorem osamljen_kot (B : Finset (ℕ × ℕ)) (h : (0, 0) ∈ B) (h1 : (0, 1) ∉ B) (h2 : (1, 0) ∉ B) :
    ¬ ∃ D, Pokrije D B := by
  rintro ⟨D, hs, _, rfl⟩
  obtain ⟨d, hd, hd0⟩ := Finset.mem_biUnion.1 h
  have ha : d.1 ∉ ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by
    intro hc
    have hm : d.1 ∈ D.biUnion fun d => ({d.1, d.2} : Finset (ℕ × ℕ)) := Finset.mem_biUnion.2 ⟨d, hd, by simp⟩
    rcases Finset.mem_insert.1 hc with e | e
    · exact h1 (e ▸ hm)
    · exact h2 (Finset.mem_singleton.1 e ▸ hm)
  have hb : d.2 ∉ ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by
    intro hc
    have hm : d.2 ∈ D.biUnion fun d => ({d.1, d.2} : Finset (ℕ × ℕ)) := Finset.mem_biUnion.2 ⟨d, hd, by simp⟩
    rcases Finset.mem_insert.1 hc with e | e
    · exact h1 (e ▸ hm)
    · exact h2 (Finset.mem_singleton.1 e ▸ hm)
  have hsd := hs d hd
  obtain ⟨⟨a, b⟩, ⟨c, e⟩⟩ := d
  simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq, not_or, not_and, Sosed] at *
  omega

/-- Kviz 3: na tabli 8 × 9 lahko 10 polj izrežemo tako, da ostane 31 temnih in 31 belih polj, pokritja pa ni; kotno polje brez
obeh sosed ne more biti pokrito pri nobeni množici polj. Enako na šahovnici 8 × 8 s štirimi izrezanimi polji (30 in 30).
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-le-pogoj
besedilo: »Enako število polj obeh barv je le pogoj. Polja so lahko razporejena tako, da domin vseeno ne položiš, npr. če sta izrezani obe polji ob kotnem polju, kotno polje pa ostane: nima več soseda.« -/
theorem kviz_le_pogoj :
    (∃ B ⊆ tabla 8 9, (tabla 8 9 \ B).card = 10 ∧ (temna B).card = 31 ∧ (bela B).card = 31 ∧
      ((0, 0) ∈ B ∧ (0, 1) ∉ B ∧ (1, 0) ∉ B) ∧ ¬ ∃ D, Pokrije D B) ∧
    (∀ B : Finset (ℕ × ℕ), (0, 0) ∈ B ∧ (0, 1) ∉ B ∧ (1, 0) ∉ B → ¬ ∃ D, Pokrije D B) ∧
    ∃ B ⊆ tabla 8 8, (tabla 8 8 \ B).card = 4 ∧ (temna B).card = 30 ∧ (bela B).card = 30 ∧ ¬ ∃ D, Pokrije D B := by
  refine ⟨⟨tabla 8 9 \ {(0, 1), (1, 0), (7, 0), (7, 2), (7, 4), (7, 1), (7, 3), (7, 5), (7, 7), (6, 0)},
    Finset.sdiff_subset, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    osamljen_kot _ (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩,
    fun B h => osamljen_kot B h.1 h.2.1 h.2.2,
    ⟨tabla 8 8 \ {(0, 1), (1, 0), (7, 7), (7, 5)}, Finset.sdiff_subset, by decide +kernel, by decide +kernel,
    by decide +kernel, osamljen_kot _ (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩⟩

example := kviz_le_pogoj.2.1 {(0, 0), (0, 3)} (by decide)

/-- Kviz 4: skakač s temnega polja je po 7 potezah na belem.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-skakac
besedilo: »Skakač pri vsaki potezi zamenja barvo. Po $7$ (lihem številu) potezah je na drugi barvi kot na začetku, torej na belem polju.« -/
theorem kviz_skakac (w : ℕ → ℤ × ℤ) (h : ∀ n, Skok (w n) (w (n + 1))) (h0 : ((w 0).1 + (w 0).2) % 2 = 0) :
    (∀ n, ((w (n + 1)).1 + (w (n + 1)).2) % 2 ≠ ((w n).1 + (w n).2) % 2) ∧ ((w 7).1 + (w 7).2) % 2 = 1 := by
  refine ⟨fun n => (skakac w h n).1, ?_⟩
  have := skok_barva w h 7
  push_cast at this
  omega

example := kviz_skakac (fun n => (n, 2 * n)) (fun n => Or.inl (by push_cast; constructor <;> ring_nf <;> norm_num))
  (by norm_num)

/-- Kviz 5: vsota se pri koraku zmanjša za 2b; začetna vsota 21 je liha.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-zmanjsa
besedilo: »Pri koraku se vsota zmanjša za sodo število $2b$, zato se parnost ohrani. Začetna vsota $21$ je liha.« -/
theorem kviz_zmanjsa : (∀ M N, KorakRazlika M N → (∃ b, M.sum = N.sum + 2 * b) ∧ M.sum % 2 = N.sum % 2) ∧ Odd 21 :=
  ⟨razlika_parnost, by decide⟩

example := kviz_zmanjsa.1 {3, 1} {2} ⟨3, 1, 0, by norm_num, rfl, rfl⟩

/-- Kviz 5: zadnje število je liho.
trditev: MAT-TEK-OS/parnost-in-invariante#kviz-liho
besedilo: »Vsota $1 + 2 + 3 + 4 + 5 + 6 = 21$ je liha. Ker sta $a + b$ in $a - b$ iste parnosti, se parnost vsote ohrani, zato je zadnje število liho.« -/
theorem kviz_liho : 1 + 2 + 3 + 4 + 5 + 6 = 21 ∧ Odd 21 ∧ (∀ a b : ℤ, Even (a + b) ↔ Even (a - b)) ∧
    ∀ n : ℕ, ReflTransGen KorakRazlika {1, 2, 3, 4, 5, 6} {n} → Odd n := by
  refine ⟨by norm_num, by decide, p2_okvir, fun n h => ?_⟩
  have := zadnje _ n h
  rw [show ({1, 2, 3, 4, 5, 6} : Multiset ℕ).sum % 2 = 1 by decide] at this
  exact Nat.odd_iff.2 this

example := kviz_liho.2.2.2 1 (by
  have k (a b : ℕ) (s : Multiset ℕ) (h : b ≤ a) : KorakRazlika (a ::ₘ b ::ₘ s) ((a - b) ::ₘ s) := ⟨a, b, s, h, rfl, rfl⟩
  rw [show ({1, 2, 3, 4, 5, 6} : Multiset ℕ) = 6 ::ₘ 5 ::ₘ {1, 2, 3, 4} by decide]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [show ((6 - 5) ::ₘ {1, 2, 3, 4} : Multiset ℕ) = 4 ::ₘ 3 ::ₘ {1, 1, 2} by decide]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [show ((4 - 3) ::ₘ {1, 1, 2} : Multiset ℕ) = 2 ::ₘ 1 ::ₘ {1, 1} by decide]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [show ((2 - 1) ::ₘ {1, 1} : Multiset ℕ) = 1 ::ₘ 1 ::ₘ {1} by decide]
  refine .head (k _ _ _ (by norm_num)) ?_
  rw [show ((1 - 1) ::ₘ {1} : Multiset ℕ) = 1 ::ₘ 0 ::ₘ 0 by decide]
  exact .single (k _ _ _ (by norm_num)))

end Evklid.Lekcije.MAT_TEK_OS.ParnostInInvariante
