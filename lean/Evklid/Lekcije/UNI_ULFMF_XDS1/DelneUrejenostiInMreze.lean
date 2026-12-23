/-
vir: content/lessons/UNI-ULFMF-XDS1/delne-urejenosti-in-mreze.md
sha256: d11e81cde9fa75979f38130f4ff6a8651d26b329b7f6c746e712035d211eea33
Model: delno urejena množica je `PartialOrder P`, mreža `Lattice P` (∨ je `⊔`, ∧ je `⊓`), 0 in 1 sta `⊥` in `⊤`,
pokritje je `⋖`, supremum in infimum množice sta `IsLUB` in `IsGLB`. Za konkretne relacije (deljivost na podmnožici ℕ,
mreža petih elementov 0, a, b, c, 1 kot 0, 1, 2, 3, 4) sta supremum in infimum para `sup2` in `inf2`. v je `Nat.lcm`, D je
`Nat.gcd`, D_n je `Nat.divisors n`. Operacije A, …, G so 0, …, 6 z relacijo `pred` (najmanjša tranzitivna relacija z
danimi zahtevami); vrstni red na enem stroju je permutacija, ki pove mesto vsake operacije. Enote (h) so izpuščene.
Urnik priredi operaciji termin dolžine 1 h; neomejeno strojev pomeni, da jih je v istem terminu lahko poljubno mnogo.
Množica ℕ ∪ {m} z neprimerljivim m je disjunktna vsota `ℕ ⊕ Unit`.
Ni v Leanu: risbe Hassejevih diagramov (dokazani so seznami pokritij), splošni Dilworthov izrek (dokazan je primer 2),
splošni Stoneov izrek o predstavitvi (dokazan je primer D₃₀), Birkhoffov izrek o podmrežah, izjavni račun kot Boolova
algebra, zgodba, zgodovina, naloge brez trditve, tabela oznak, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_XDS1.DelneUrejenostiInMreze

/-- `u` je supremum para `a`, `b` glede na relacijo `r`. -/
@[expose] def sup2 {α : Type*} (r : α → α → Prop) (a b u : α) : Prop := r a u ∧ r b u ∧ ∀ v, r a v → r b v → r u v

/-- `l` je infimum para `a`, `b` glede na relacijo `r`. -/
@[expose] def inf2 {α : Type*} (r : α → α → Prop) (a b l : α) : Prop := r l a ∧ r l b ∧ ∀ v, r v a → r v b → r v l

/-- Urejenost števil je linearna.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#stevila
besedilo: »Na številih je $\le$ refleksivna, antisimetrična in tranzitivna, in vsaki dve števili sta primerljivi.« -/
theorem stevila : (∀ a : ℝ, a ≤ a) ∧ (∀ a b : ℝ, a ≤ b ∧ b ≤ a → a = b) ∧ (∀ a b c : ℝ, a ≤ b ∧ b ≤ c → a ≤ c) ∧
    ∀ a b : ℝ, a ≤ b ∨ b ≤ a :=
  ⟨le_refl, fun _ _ h => le_antisymm h.1 h.2, fun _ _ _ h => h.1.trans h.2, le_total⟩

example := stevila.2.1 0 0 ⟨le_rfl, le_rfl⟩

/-- Antisimetričnost delne urejenosti.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#antisimetricna
besedilo: »antisimetrična: iz $a \preceq b$ in $b \preceq a$ sledi $a = b$,« -/
theorem antisimetricna {P : Type*} [PartialOrder P] (a b : P) (h : a ≤ b) (h' : b ≤ a) : a = b := le_antisymm h h'

example := antisimetricna (0 : ℕ) 0 le_rfl le_rfl

/-- Pokritje in pot navzgor v končni delno urejeni množici.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#pokritje
besedilo: »**2. Hassejev diagram.** Element $b$ **pokrije** $a$, če je $a \prec b$ (torej $a \preceq b$, $a \ne b$) in ni $c$ z $a \prec c \prec b$. **Hassejev diagram** končne delno urejene množice nariše elemente kot točke, $b$ višje od $a$, in poveže le pare, kjer $b$ pokrije $a$. Refleksivnost in tranzitivnost nista narisani, sledita iz poti navzgor: $a \preceq b$ natanko tedaj, ko iz $a$ vodi pot navzgor do $b$.« -/
theorem pokritje {P : Type*} [PartialOrder P] [Finite P] (a b : P) :
    (a < b ↔ a ≤ b ∧ a ≠ b) ∧ (a ⋖ b ↔ a < b ∧ ¬ ∃ c, a < c ∧ c < b) ∧
    (a ≤ b ↔ Relation.ReflTransGen (· ⋖ ·) a b) := by
  classical
  have : Fintype P := Fintype.ofFinite P
  let _ : LocallyFiniteOrder P := Fintype.toLocallyFiniteOrder
  refine ⟨lt_iff_le_and_ne, ?_, le_iff_reflTransGen_covBy⟩
  simp [CovBy]

/-- Enoličnost največjega in obstoj maksimalnega elementa.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#dokaz-najvecji
besedilo: »**Dokaz.** (a) Če sta $m$ in $m'$ največja, je $m \preceq m'$ in $m' \preceq m$, po antisimetričnosti $m = m'$. (b) Vzemi poljuben $a_1$. Če ni maksimalen, obstaja $a_2 \succ a_1$, in tako naprej. Zaradi tranzitivnosti in antisimetričnosti so $a_1 \prec a_2 \prec \dots$ različni, zato se v končni množici zaporedje ustavi pri maksimalnem elementu. $\square$« -/
theorem dokaz_najvecji {P : Type*} [PartialOrder P] :
    (∀ m m' : P, (∀ x, x ≤ m) ∧ (∀ x, x ≤ m') → m ≤ m' ∧ m' ≤ m ∧ m = m') ∧
    (∀ a : P, (¬ ∃ x, a < x) ∨ ∃ x, a < x) ∧ (∀ f : ℕ → P, (∀ n, f n < f (n + 1)) → Function.Injective f) ∧
    (Finite P → (¬ ∃ f : ℕ → P, ∀ n, f n < f (n + 1)) ∧ (Nonempty P → ∃ m : P, ¬ ∃ x, m < x)) := by
  have hi : ∀ f : ℕ → P, (∀ n, f n < f (n + 1)) → Function.Injective f := fun f h => (strictMono_nat_of_lt_succ h).injective
  refine ⟨fun m m' h => ⟨h.2 m, h.1 m', le_antisymm (h.2 m) (h.1 m')⟩, fun a => (em _).symm, hi, fun hf => ⟨?_, fun hn => ?_⟩⟩
  · rintro ⟨f, h⟩; exact not_injective_infinite_finite f (hi f h)
  · obtain ⟨m, hm⟩ := (Set.toFinite (Set.univ : Set P)).exists_maximal ⟨hn.some, trivial⟩
    exact ⟨m, fun ⟨x, hx⟩ => absurd (hm.2 trivial hx.le) (not_le_of_gt hx)⟩

example := (dokaz_najvecji (P := Fin 3)).2.2.2 inferInstance

/-- Supremum in infimum pri deljivosti in vsebovanosti.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#sup-deljivost
besedilo: »Pri deljivosti je $\sup\{a, b\} = \operatorname{v}(a, b)$ (najmanjši skupni večkratnik), $\inf\{a, b\} = \operatorname{D}(a, b)$; pri $\subseteq$ sta to unija in presek.« -/
theorem sup_deljivost : (∀ a b : ℕ, sup2 (· ∣ ·) a b (Nat.lcm a b) ∧ inf2 (· ∣ ·) a b (Nat.gcd a b)) ∧
    ∀ (A : Type) (X Y : Set A), sup2 (· ⊆ ·) X Y (X ∪ Y) ∧ inf2 (· ⊆ ·) X Y (X ∩ Y) :=
  ⟨fun a b => ⟨⟨Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b, fun _ => Nat.lcm_dvd⟩,
    ⟨Nat.gcd_dvd_left a b, Nat.gcd_dvd_right a b, fun _ => Nat.dvd_gcd⟩⟩,
    fun _ _ _ => ⟨⟨Set.subset_union_left, Set.subset_union_right, fun _ => Set.union_subset⟩,
      ⟨Set.inter_subset_left, Set.inter_subset_right, fun _ => Set.subset_inter⟩⟩⟩

/-- Definicija mreže: vsak par ima supremum in infimum.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#mreza
besedilo: »**Definicija.** Delno urejena množica je **mreža**, če ima **vsak par** elementov supremum in infimum. Pišemo $a \vee b = \sup\{a, b\}$ (»spoj«) in $a \wedge b = \inf\{a, b\}$ (»stik«).« -/
theorem mreza {P : Type*} [PartialOrder P] :
    ((∀ a b : P, (∃ u, IsLUB {a, b} u) ∧ ∃ l, IsGLB {a, b} l) ↔ ∃ L : Lattice P, ∀ a b : P, L.le a b ↔ a ≤ b) ∧
    ∀ (Q : Type) [Lattice Q] (a b : Q), IsLUB {a, b} (a ⊔ b) ∧ IsGLB {a, b} (a ⊓ b) := by
  refine ⟨⟨fun H => ?_, ?_⟩, fun Q _ a b => ⟨isLUB_pair, isGLB_pair⟩⟩
  · have H1 : ∀ a b : P, ∃ u, IsLUB {a, b} u := fun a b => (H a b).1
    have H2 : ∀ a b : P, ∃ l, IsGLB {a, b} l := fun a b => (H a b).2
    choose s hs using H1
    choose i hi using H2
    exact ⟨{ (inferInstance : PartialOrder P) with
      sup := s
      inf := i
      le_sup_left := fun a b => (hs a b).1 (by simp)
      le_sup_right := fun a b => (hs a b).1 (by simp)
      sup_le := fun a b c h1 h2 => (hs a b).2 (by rintro x (rfl | rfl) <;> assumption)
      inf_le_left := fun a b => (hi a b).1 (by simp)
      inf_le_right := fun a b => (hi a b).1 (by simp)
      le_inf := fun a b c h1 h2 => (hi b c).2 (by rintro x (rfl | rfl) <;> assumption) }, fun _ _ => Iff.rfl⟩
  · rintro ⟨L, hL⟩ a b
    refine ⟨⟨L.sup a b, ?_, fun u hu => ?_⟩, L.inf a b, ?_, fun l hl => ?_⟩
    · rintro x (rfl | rfl)
      exacts [(hL _ _).1 (L.le_sup_left _ _), (hL _ _).1 (L.le_sup_right _ _)]
    · exact (hL _ _).1 (L.sup_le _ _ _ ((hL _ _).2 (hu (by simp))) ((hL _ _).2 (hu (by simp))))
    · rintro x (rfl | rfl)
      exacts [(hL _ _).1 (L.inf_le_left _ _), (hL _ _).1 (L.inf_le_right _ _)]
    · exact (hL _ _).1 (L.le_inf _ _ _ ((hL _ _).2 (hl (by simp))) ((hL _ _).2 (hl (by simp))))

/-- Zakoni mreže.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#zakoni
besedilo: »**Izrek.** V mreži za vse $a$, $b$, $c$ velja: idempotentnost $a \vee a = a$; komutativnost $a \vee b = b \vee a$; asociativnost $(a \vee b) \vee c = a \vee (b \vee c)$; **absorpcija** $a \vee (a \wedge b) = a$; in dualno za $\wedge$. Poleg tega $a \preceq b \iff a \wedge b = a \iff a \vee b = b$.« -/
theorem zakoni {P : Type*} [Lattice P] (a b c : P) : (a ⊔ a = a ∧ a ⊔ b = b ⊔ a ∧ (a ⊔ b) ⊔ c = a ⊔ (b ⊔ c) ∧ a ⊔ (a ⊓ b) = a) ∧
    (a ⊓ a = a ∧ a ⊓ b = b ⊓ a ∧ (a ⊓ b) ⊓ c = a ⊓ (b ⊓ c) ∧ a ⊓ (a ⊔ b) = a) ∧
    (a ≤ b ↔ a ⊓ b = a) ∧ (a ⊓ b = a ↔ a ⊔ b = b) :=
  ⟨⟨sup_idem a, sup_comm a b, sup_assoc a b c, sup_inf_self⟩, ⟨inf_idem a, inf_comm a b, inf_assoc a b c, inf_sup_self⟩,
    inf_eq_left.symm, inf_eq_left.trans sup_eq_right.symm⟩

/-- Dokaz absorpcije.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#absorpcija
besedilo: »**Dokaz absorpcije.** Ker je $a \wedge b \preceq a$, je $a$ zgornja meja para $\{a, a \wedge b\}$. Vsaka zgornja meja tega para je nad $a$. Zato je $a$ najmanjša zgornja meja: $a \vee (a \wedge b) = a$. $\square$« -/
theorem absorpcija {P : Type*} [Lattice P] (a b : P) : a ⊓ b ≤ a ∧ a ∈ upperBounds {a, a ⊓ b} ∧
    (∀ u ∈ upperBounds {a, a ⊓ b}, a ≤ u) ∧ IsLUB {a, a ⊓ b} a ∧ a ⊔ (a ⊓ b) = a := by
  have h1 : a ∈ upperBounds {a, a ⊓ b} := by rintro x (rfl | rfl); exacts [le_rfl, inf_le_left]
  have h2 : ∀ u ∈ upperBounds {a, a ⊓ b}, a ≤ u := fun u hu => hu (by simp)
  exact ⟨inf_le_left, h1, h2, ⟨h1, h2⟩, sup_inf_self⟩

example := (absorpcija (1 : ℕ) 2).2.2.1 1 (absorpcija 1 2).2.1

/-- Omejena distributivna mreža in komplement.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#boolova
besedilo: »Mreža je **omejena**, če ima najmanjši element $0$ in največji $1$. Je **distributivna**, če velja $a \wedge (b \vee c) = (a \wedge b) \vee (a \wedge c)$ za vse $a$, $b$, $c$. Element $a'$ je **komplement** elementa $a$, če je $a \wedge a' = 0$ in $a \vee a' = 1$.« -/
theorem boolova : (∀ (P : Type) [Lattice P] [BoundedOrder P] (a b : P), (⊥ ≤ a ∧ a ≤ ⊤) ∧
      (IsCompl a b ↔ a ⊓ b = ⊥ ∧ a ⊔ b = ⊤)) ∧
    ∀ (P : Type) [L : Lattice P], (∃ D : DistribLattice P, D.toLattice = L) ↔
      ∀ a b c : P, a ⊓ (b ⊔ c) = (a ⊓ b) ⊔ (a ⊓ c) := by
  refine ⟨fun P _ _ a b => ⟨⟨bot_le, le_top⟩, by rw [isCompl_iff, disjoint_iff, codisjoint_iff]⟩, fun P L => ⟨?_, fun h => ?_⟩⟩
  · rintro ⟨D, rfl⟩ a b c; exact inf_sup_left a b c
  · exact ⟨DistribLattice.ofInfSupLe fun a b c => (h a b c).le, rfl⟩

/-- Enoličnost komplementa v distributivni mreži.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#komplement-en
besedilo: »**Dokaz.** Naj bosta $x$ in $y$ komplementa elementa $a$. Potem $x = x \wedge 1 = x \wedge (a \vee y) = (x \wedge a) \vee (x \wedge y) = 0 \vee (x \wedge y) = x \wedge y$, torej $x \preceq y$. Simetrično $y \preceq x$, zato $x = y$. $\square$« -/
theorem komplement_en {P : Type*} [DistribLattice P] [BoundedOrder P] (a x y : P) (hx : a ⊓ x = ⊥ ∧ a ⊔ x = ⊤)
    (hy : a ⊓ y = ⊥ ∧ a ⊔ y = ⊤) : x = x ⊓ ⊤ ∧ x ⊓ ⊤ = x ⊓ (a ⊔ y) ∧ x ⊓ (a ⊔ y) = (x ⊓ a) ⊔ (x ⊓ y) ∧
    (x ⊓ a) ⊔ (x ⊓ y) = ⊥ ⊔ (x ⊓ y) ∧ ⊥ ⊔ (x ⊓ y) = x ⊓ y ∧ x ≤ y ∧ y ≤ x ∧ x = y := by
  have k : ∀ u v : P, a ⊓ u = ⊥ → a ⊔ v = ⊤ → u ≤ v := fun u v h1 h2 => by
    rw [← inf_eq_left]
    calc u ⊓ v = ⊥ ⊔ u ⊓ v := by simp
      _ = u ⊓ (a ⊔ v) := by rw [inf_sup_left, inf_comm u a, h1]
      _ = u := by rw [h2, inf_top_eq]
  have h1 := k x y hx.1 hy.2
  have h2 := k y x hy.1 hx.2
  exact ⟨by simp, by rw [hy.2], inf_sup_left _ _ _, by rw [inf_comm x a, hx.1], by simp, h1, h2, le_antisymm h1 h2⟩

example := komplement_en false true true (by decide) (by decide)

/-- Urejenost mreže 0, a, b, c, 1 (0, 1, 2, 3, 4): 0 je pod vsemi, 1 nad vsemi, a, b, c so neprimerljivi. -/
@[expose, reducible] def m3 (x y : Fin 5) : Prop := x = 0 ∨ y = 4 ∨ x = y

/-- Pomožno: 0, a, b, c, 1 je delna urejenost in mreža.
pomozno -/
theorem m3_mreza : (∀ a, m3 a a) ∧ (∀ a b, m3 a b → m3 b a → a = b) ∧ (∀ a b c, m3 a b → m3 b c → m3 a c) ∧
    ∀ a b, (∃ u, sup2 m3 a b u) ∧ ∃ l, inf2 m3 a b l := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  unfold sup2 inf2; decide +kernel

example := m3_mreza.2.1 1 1 (by decide) (by decide)

set_option synthInstance.maxSize 2000 in
set_option synthInstance.maxHeartbeats 200000 in
/-- Element a ima natanko dva komplementa; mreža ni distributivna (l = a ∧ (b ∨ c), r = (a ∧ b) ∨ (a ∧ c)).
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#dva-komplementa
besedilo: »Dva: $b$ in $c$ ($a \wedge b = 0$, $a \vee b = 1$, enako s $c$). Po izreku zato mreža ne more biti distributivna; res, $a \wedge (b \vee c) = a \wedge 1 = a$, a $(a \wedge b) \vee (a \wedge c) = 0$.« -/
theorem dva_komplementa : (∀ x : Fin 5, (inf2 m3 1 x 0 ∧ sup2 m3 1 x 4) ↔ x = 2 ∨ x = 3) ∧
    (inf2 m3 1 2 0 ∧ sup2 m3 1 2 4 ∧ inf2 m3 1 3 0 ∧ sup2 m3 1 3 4) ∧
    (sup2 m3 2 3 4 ∧ inf2 m3 1 4 1) ∧ sup2 m3 0 0 0 ∧ (1 : Fin 5) ≠ 0 ∧
    (∀ a b, (∃ u, sup2 m3 a b u) ∧ ∃ l, inf2 m3 a b l) ∧
    ¬ ∀ a b c u l p q r, sup2 m3 b c u → inf2 m3 a u l → inf2 m3 a b p → inf2 m3 a c q → sup2 m3 p q r → l = r := by
  have h : (∀ x : Fin 5, (inf2 m3 1 x 0 ∧ sup2 m3 1 x 4) ↔ x = 2 ∨ x = 3) ∧
      (inf2 m3 1 2 0 ∧ sup2 m3 1 2 4 ∧ inf2 m3 1 3 0 ∧ sup2 m3 1 3 4) ∧
      (sup2 m3 2 3 4 ∧ inf2 m3 1 4 1) ∧ sup2 m3 0 0 0 ∧ (1 : Fin 5) ≠ 0 := by unfold inf2 sup2; decide
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2, m3_mreza.2.2.2, fun k => h.2.2.2.2
    (k 1 2 3 4 1 0 0 0 h.2.2.1.1 h.2.2.1.2 h.2.1.1 h.2.1.2.2.1 h.2.2.2.1)⟩

/-- Operaciji in komplement v D₁₂.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d12-podatki
besedilo: »$a \vee b = \operatorname{v}(a, b)$, $a \wedge b = \operatorname{D}(a, b)$; komplement: $a \wedge a' = 1$ in $a \vee a' = 12$ (najmanjši element je $1$, največji $12$)« -/
theorem d12_podatki : (∀ a b : ℕ, sup2 (· ∣ ·) a b (Nat.lcm a b) ∧ inf2 (· ∣ ·) a b (Nat.gcd a b)) ∧
    (∀ a b : ℕ, (inf2 (· ∣ ·) a b 1 ↔ Nat.gcd a b = 1) ∧ (sup2 (· ∣ ·) a b 12 ↔ Nat.lcm a b = 12)) ∧
    ∀ d ∈ Nat.divisors 12, 1 ∣ d ∧ d ∣ 12 := by
  refine ⟨sup_deljivost.1, fun a b => ⟨⟨fun h => ?_, fun h => h ▸ (sup_deljivost.1 a b).2⟩,
    ⟨fun h => ?_, fun h => h ▸ (sup_deljivost.1 a b).1⟩⟩, by decide⟩
  · exact Nat.dvd_one.1 (h.2.2 _ (Nat.gcd_dvd_left a b) (Nat.gcd_dvd_right a b))
  · exact Nat.dvd_antisymm (Nat.lcm_dvd h.1 h.2.1) (h.2.2 _ (Nat.dvd_lcm_left a b) (Nat.dvd_lcm_right a b))

example := d12_podatki.2.2 4 (by decide)

/-- 4 ∨ 6 in 4 ∧ 6 v D₁₂.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d12-stiri-sest
besedilo: »$4 \vee 6 = \operatorname{v}(4, 6) = 12$; $4 \wedge 6 = \operatorname{D}(4, 6) = 2$.« -/
theorem d12_stiri_sest : sup2 (· ∣ ·) 4 6 (Nat.lcm 4 6) ∧ Nat.lcm 4 6 = 12 ∧ inf2 (· ∣ ·) 4 6 (Nat.gcd 4 6) ∧ Nat.gcd 4 6 = 2 :=
  ⟨(sup_deljivost.1 4 6).1, by decide, (sup_deljivost.1 4 6).2, by decide⟩

/-- Element 2 v D₁₂ nima komplementa.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d12-dva
besedilo: »Komplement elementa $2$ bi moral zadoščati $\operatorname{D}(2, x) = 1$ (torej $x$ lih: $1$ ali $3$) in $\operatorname{v}(2, x) = 12$. Ker sta $\operatorname{v}(2, 1) = 2$ in $\operatorname{v}(2, 3) = 6$, komplementa ni.« -/
theorem d12_dva : (Nat.divisors 12).filter (fun x => Nat.gcd 2 x = 1) = {1, 3} ∧
    (Nat.divisors 12).filter (fun x => Odd x) = {1, 3} ∧ Nat.lcm 2 1 = 2 ∧ Nat.lcm 2 3 = 6 ∧
    ¬ ∃ x ∈ Nat.divisors 12, Nat.gcd 2 x = 1 ∧ Nat.lcm 2 x = 12 := by decide

/-- Pomožno: gcd in lcm sta distributivna.
pomozno -/
theorem distributivno (a b c : ℕ) : Nat.gcd a (Nat.lcm b c) = Nat.lcm (Nat.gcd a b) (Nat.gcd a c) := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · simp
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · simp [Nat.lcm_eq_left (Nat.gcd_dvd_left a c)]
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp [Nat.lcm_eq_right (Nat.gcd_dvd_left a b)]
  have h1 := (Nat.gcd_pos_of_pos_left b ha).ne'
  have h2 := (Nat.gcd_pos_of_pos_left c ha).ne'
  refine Nat.eq_of_factorization_eq (Nat.gcd_pos_of_pos_left _ ha).ne' (Nat.lcm_ne_zero h1 h2) fun p => ?_
  rw [Nat.factorization_gcd ha.ne' (Nat.lcm_ne_zero hb.ne' hc.ne'), Nat.factorization_lcm hb.ne' hc.ne',
    Nat.factorization_lcm h1 h2, Nat.factorization_gcd ha.ne' hb.ne', Nat.factorization_gcd ha.ne' hc.ne']
  simp only [Finsupp.inf_apply, Finsupp.sup_apply]
  exact inf_sup_left _ _ _

/-- Odgovor za D₁₂.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d12-odgovor
besedilo: »Odgovor: $4 \vee 6 = 12$, $4 \wedge 6 = 2$; $D_{12}$ je (distributivna) mreža, ni pa Boolova algebra, ker element $2$ nima komplementa.« -/
theorem d12_odgovor : Nat.lcm 4 6 = 12 ∧ Nat.gcd 4 6 = 2 ∧
    (∀ a ∈ Nat.divisors 12, ∀ b ∈ Nat.divisors 12, Nat.lcm a b ∈ Nat.divisors 12 ∧ Nat.gcd a b ∈ Nat.divisors 12) ∧
    (∀ a b c : ℕ, Nat.gcd a (Nat.lcm b c) = Nat.lcm (Nat.gcd a b) (Nat.gcd a c)) ∧
    ¬ ∃ x ∈ Nat.divisors 12, Nat.gcd 2 x = 1 ∧ Nat.lcm 2 x = 12 :=
  ⟨by decide, by decide, by decide, distributivno, by decide⟩

example := d12_odgovor.2.2.1 4 (by decide) 6 (by decide)

/-- Zahteve med operacijami A–G. -/
@[expose, reducible] def zahteva (x y : Fin 7) : Prop :=
  (x, y) ∈ ([(0, 1), (0, 2), (0, 6), (1, 3), (2, 3), (3, 4), (4, 5), (2, 5), (6, 5)] : List (Fin 7 × Fin 7))

/-- Operacija x mora biti pred operacijo y (neposredno ali posredno). -/
@[expose, reducible] def pred (x y : Fin 7) : Prop :=
  (x, y) ∈ ([(0, 1), (0, 2), (0, 3), (0, 4), (0, 5), (0, 6), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5),
    (4, 5), (6, 5)] : List (Fin 7 × Fin 7))

/-- Pomožno: `pred` je najmanjša tranzitivna relacija, ki vsebuje zahteve.
pomozno -/
theorem pred_ovojnica : (∀ x y, zahteva x y → pred x y) ∧ (∀ x y z, pred x y → pred y z → pred x z) ∧
    ∀ x y, pred x y → Relation.TransGen zahteva x y := by
  have z : ∀ x y, zahteva x y → Relation.TransGen zahteva x y := fun _ _ h => .single h
  refine ⟨by decide, by decide, ?_⟩
  have h03 : Relation.TransGen zahteva 0 3 := (z 0 1 (by decide)).trans (z 1 3 (by decide))
  have h35 : Relation.TransGen zahteva 3 5 := (z 3 4 (by decide)).trans (z 4 5 (by decide))
  intro x y h
  simp only [pred, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
    ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact z _ _ (by decide)
  · exact z _ _ (by decide)
  · exact h03
  · exact h03.trans (z _ _ (by decide))
  · exact h03.trans h35
  · exact z _ _ (by decide)
  · exact z _ _ (by decide)
  · exact (z 1 3 (by decide)).trans (z _ _ (by decide))
  · exact (z 1 3 (by decide)).trans h35
  · exact z _ _ (by decide)
  · exact (z 2 3 (by decide)).trans (z _ _ (by decide))
  · exact z _ _ (by decide)
  · exact z _ _ (by decide)
  · exact h35
  · exact z _ _ (by decide)
  · exact z _ _ (by decide)

/-- Veriga: vsaka dva različna elementa sta primerljiva. -/
@[expose, reducible] def veriga (S : Finset (Fin 7)) : Prop := ∀ x ∈ S, ∀ y ∈ S, x = y ∨ pred x y ∨ pred y x

/-- Antiveriga: elementi so paroma neprimerljivi. -/
@[expose, reducible] def antiveriga (S : Finset (Fin 7)) : Prop := ∀ x ∈ S, ∀ y ∈ S, ¬ pred x y

/-- Pomožno: urnik priredi operaciji termin (po 1 h); v 5 terminih obstaja, v 4 ne.
pomozno -/
theorem najkrajsi_cas : (∃ f : Fin 7 → Fin 5, ∀ x y, pred x y → f x < f y) ∧
    ¬ ∃ f : Fin 7 → Fin 4, ∀ x y, pred x y → f x < f y := by
  refine ⟨⟨![0, 1, 1, 2, 3, 4, 1], by decide⟩, fun ⟨f, h⟩ => ?_⟩
  have a := h 0 1 (by decide)
  have b := h 1 3 (by decide)
  have c := h 3 4 (by decide)
  have d := h 4 5 (by decide)
  omega

/-- Pomožno: v vsakem urniku so v istem terminu največ 3 operacije.
pomozno -/
theorem najvec_strojev (f : Fin 7 → ℕ) (h : ∀ x y, pred x y → f x < f y) (t : ℕ) :
    (Finset.univ.filter fun x => f x = t).card ≤ 3 := by
  have k : ∀ S : Finset (Fin 7), (∀ x ∈ S, ∀ y ∈ S, ¬ pred x y) → S.card ≤ 3 := by decide +kernel
  refine k _ fun x hx y hy hp => ?_
  have := h x y hp
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx hy
  omega

example := najvec_strojev ![0, 1, 1, 2, 3, 4, 1] (by decide) 1

set_option synthInstance.maxSize 2000 in
set_option synthInstance.maxHeartbeats 200000 in
set_option maxRecDepth 20000 in
/-- Najdaljša veriga ima 5 elementov (z B ali s C); urnik v 5 terminih obstaja, v 4 ne.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#najdaljsa-veriga
besedilo: »Najdaljša veriga je A < B < D < E < F (ali z C namesto B): $5$ elementov, torej $t = 5\,\mathrm{h}$.« -/
theorem najdaljsa_veriga : (pred 0 1 ∧ pred 1 3 ∧ pred 3 4 ∧ pred 4 5) ∧ (pred 0 2 ∧ pred 2 3) ∧
    ((veriga {0, 1, 3, 4, 5} ∧ ({0, 1, 3, 4, 5} : Finset (Fin 7)).card = 5) ∧
      (veriga {0, 2, 3, 4, 5} ∧ ({0, 2, 3, 4, 5} : Finset (Fin 7)).card = 5) ∧ ∀ S, veriga S → S.card ≤ 5) ∧
    (∃ f : Fin 7 → Fin 5, ∀ x y, pred x y → f x < f y) ∧ ¬ ∃ f : Fin 7 → Fin 4, ∀ x y, pred x y → f x < f y := by
  refine ⟨by decide, by decide, ⟨by decide, by decide, by decide +kernel⟩, najkrajsi_cas⟩

example := najdaljsa_veriga.2.2.1.2.2 {0, 2, 5} (by decide)

set_option synthInstance.maxSize 2000 in
set_option synthInstance.maxHeartbeats 200000 in
set_option maxRecDepth 20000 in
/-- Največja antiveriga ima 3 elemente; vse pokrijejo tri verige.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#antiveriga-bcg
besedilo: »Antiveriga: B, C, G so paroma neprimerljivi; večje antiverige ni: vse elemente pokrijejo tri verige (A < B < D < E < F, C in G), antiveriga pa ima iz vsake verige največ en element. Torej $w = 3$ stroji hkrati.« -/
theorem antiveriga_bcg : (antiveriga {1, 2, 6} ∧ ({1, 2, 6} : Finset (Fin 7)).card = 3) ∧
    (veriga {0, 1, 3, 4, 5} ∧ veriga {2} ∧ veriga {6} ∧ ({0, 1, 3, 4, 5} ∪ {2} ∪ {6} : Finset (Fin 7)) = Finset.univ) ∧
    (∀ S T, antiveriga S ∧ veriga T → (S ∩ T).card ≤ 1) ∧ ∀ S, antiveriga S → S.card ≤ 3 := by
  refine ⟨by decide, by decide, fun S T ⟨hS, hT⟩ => ?_, by decide +kernel⟩
  refine Finset.card_le_one.2 fun x hx y hy => ?_
  rw [Finset.mem_inter] at hx hy
  rcases hT x hx.2 y hy.2 with h | h | h
  · exact h
  · exact absurd h (hS x hx.1 y hy.1)
  · exact absurd h (hS y hy.1 x hx.1)

example := antiveriga_bcg.2.2.2 {0} (by decide)

/-- Dopustni vrstni redi na enem stroju: σ x je mesto operacije x. -/
@[expose] def vrstniRedi : Finset (Equiv.Perm (Fin 7)) := Finset.univ.filter fun σ => ∀ x y, pred x y → σ x < σ y

/-- Mesto j-te od štirih operacij med A in F (mesta od 1 naprej), če je G na mestu k + 1. -/
@[expose, reducible] def mesto (k : Fin 5) (j : ℕ) : Fin 7 := if j < k then Fin.ofNat 7 (j + 1) else Fin.ofNat 7 (j + 2)

/-- Mesta operacij A, …, G: q.1 pove, ali je B pred C, q.2 + 1 je mesto operacije G. -/
@[expose, reducible] def red (q : Bool × Fin 5) : Fin 7 → Fin 7 :=
  ![0, mesto q.2 (if q.1 then 0 else 1), mesto q.2 (if q.1 then 1 else 0), mesto q.2 2, mesto q.2 3, 6, Fin.ofNat 7 (q.2 + 1)]

set_option maxRecDepth 20000 in
/-- Pomožno: dopustni vrstni redi so natanko ti.
pomozno -/
theorem redi_deset : vrstniRedi.image (fun σ : Equiv.Perm (Fin 7) => (σ : Fin 7 → Fin 7)) = Finset.univ.image red := by
  have hd : ∀ q, Function.Injective (red q) ∧ ∀ x y, pred x y → red q x < red q y := by decide +kernel
  ext f
  simp only [Finset.mem_image, vrstniRedi, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨σ, h, rfl⟩
    have c := fun x y (hxy : pred x y) => Fin.lt_def.1 (h x y hxy)
    have d : ∀ x y, x ≠ y → (σ x : ℕ) ≠ σ y := fun x y hxy e => hxy (σ.injective (Fin.ext e))
    have h01 := c 0 1 (by decide)
    have h02 := c 0 2 (by decide)
    have h06 := c 0 6 (by decide)
    have h13 := c 1 3 (by decide)
    have h23 := c 2 3 (by decide)
    have h34 := c 3 4 (by decide)
    have h45 := c 4 5 (by decide)
    have h65 := c 6 5 (by decide)
    have d12 := d 1 2 (by decide)
    have d16 := d 1 6 (by decide)
    have d26 := d 2 6 (by decide)
    have d36 := d 3 6 (by decide)
    have d46 := d 4 6 (by decide)
    have b5 := (σ 5).isLt
    have fin : ∀ (q : Bool × Fin 5) (w : Fin 7 → Fin 7), red q = w → ((σ 0 : ℕ) = w 0 ∧ (σ 1 : ℕ) = w 1 ∧ (σ 2 : ℕ) = w 2 ∧ (σ 3 : ℕ) = w 3 ∧
        (σ 4 : ℕ) = w 4 ∧ (σ 5 : ℕ) = w 5 ∧ (σ 6 : ℕ) = w 6) → ∃ q, red q = (σ : Fin 7 → Fin 7) := by
      rintro q w hw ⟨e0, e1, e2, e3, e4, e5, e6⟩
      have : (σ : Fin 7 → Fin 7) = w := by
        funext i; apply Fin.ext; fin_cases i <;> assumption
      exact ⟨q, hw.trans this.symm⟩
    have g : (σ 6 : ℕ) = 5 ∨ (σ 6 : ℕ) = 4 ∨ (σ 6 : ℕ) = 3 ∨ (σ 6 : ℕ) = 2 ∨ (σ 6 : ℕ) = 1 := by omega
    rcases g with g | g | g | g | g <;> rcases Nat.lt_or_gt_of_ne d12 with l | l
    · refine fin (true, 4) ![0, 1, 2, 3, 4, 6, 5] (by decide) ?_; simp; omega
    · refine fin (false, 4) ![0, 2, 1, 3, 4, 6, 5] (by decide) ?_; simp; omega
    · refine fin (true, 3) ![0, 1, 2, 3, 5, 6, 4] (by decide) ?_; simp; omega
    · refine fin (false, 3) ![0, 2, 1, 3, 5, 6, 4] (by decide) ?_; simp; omega
    · refine fin (true, 2) ![0, 1, 2, 4, 5, 6, 3] (by decide) ?_; simp; omega
    · refine fin (false, 2) ![0, 2, 1, 4, 5, 6, 3] (by decide) ?_; simp; omega
    · refine fin (true, 1) ![0, 1, 3, 4, 5, 6, 2] (by decide) ?_; simp; omega
    · refine fin (false, 1) ![0, 3, 1, 4, 5, 6, 2] (by decide) ?_; simp; omega
    · refine fin (true, 0) ![0, 2, 3, 4, 5, 6, 1] (by decide) ?_; simp; omega
    · refine fin (false, 0) ![0, 3, 2, 4, 5, 6, 1] (by decide) ?_; simp; omega
  · rintro ⟨q, rfl⟩
    obtain ⟨h1, h2⟩ := hd q
    exact ⟨Equiv.ofBijective (red q) (Finite.injective_iff_bijective.1 h1), h2, rfl⟩

/-- Število vrstnih redov na enem stroju: A je prvi, F zadnji, za {B, C} sta 2 možnosti, za G je 5 mest.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#vrstni-redi
besedilo: »En stroj: A je prvi, F zadnji. Med njima B, C, D, E v vrstnem redu $\{B, C\}$, D, E; to sta $2$ možnosti. G gre kamorkoli med A in F, na eno od $5$ mest v zaporedju štirih operacij: $N = 2 \cdot 5 = 10$.« -/
theorem vrstni_redi : vrstniRedi.image (fun σ : Equiv.Perm (Fin 7) => (σ : Fin 7 → Fin 7)) = Finset.univ.image red ∧
    Function.Injective red ∧ (∀ q, red q 0 = 0 ∧ red q 5 = 6 ∧ red q 1 < red q 3 ∧ red q 2 < red q 3 ∧ red q 3 < red q 4) ∧
    Fintype.card (Bool × Fin 5) = 2 * 5 ∧ 2 * 5 = 10 ∧ vrstniRedi.card = 10 := by
  have hi : Function.Injective red := by decide +kernel
  refine ⟨redi_deset, hi, by decide +kernel, by decide, by decide, ?_⟩
  rw [← Finset.card_image_of_injective vrstniRedi (f := fun σ : Equiv.Perm (Fin 7) => (σ : Fin 7 → Fin 7))
    DFunLike.coe_injective, redi_deset, Finset.card_image_of_injective _ hi]
  decide

/-- Odgovor o operacijah: najkrajši urnik ima 5 terminov, v nobenem urniku ne tečejo hkrati več kot 3 operacije.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#operacije-odgovor
besedilo: »Odgovor: $t = 5\,\mathrm{h}$, hkrati največ $3$ operacije (B, C, G), na enem stroju $10$ vrstnih redov.« -/
theorem operacije_odgovor : ((∃ S, veriga S ∧ S.card = 5) ∧ ∀ S, veriga S → S.card ≤ 5) ∧
    ((∃ f : Fin 7 → Fin 5, ∀ x y, pred x y → f x < f y) ∧ ¬ ∃ f : Fin 7 → Fin 4, ∀ x y, pred x y → f x < f y) ∧
    (antiveriga {1, 2, 6} ∧ ∀ S, antiveriga S → S.card ≤ 3) ∧
    ((∃ f : Fin 7 → ℕ, (∀ x y, pred x y → f x < f y) ∧ f 1 = f 2 ∧ f 2 = f 6) ∧
      ∀ f : Fin 7 → ℕ, (∀ x y, pred x y → f x < f y) → ∀ t, (Finset.univ.filter fun x => f x = t).card ≤ 3) ∧
    vrstniRedi.card = 10 :=
  ⟨⟨⟨_, najdaljsa_veriga.2.2.1.1⟩, najdaljsa_veriga.2.2.1.2.2⟩, najkrajsi_cas,
    ⟨antiveriga_bcg.1.1, antiveriga_bcg.2.2.2⟩, ⟨⟨![0, 1, 1, 2, 3, 4, 1], by decide⟩, najvec_strojev⟩,
    vrstni_redi.2.2.2.2.2⟩

example := operacije_odgovor.1.2 {0} (by decide)

/-- Najmanjši skupni večkratnik tujih števil.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#tuja
besedilo: »za tuji si števili je $\operatorname{v}(a, b) = ab$.« -/
theorem tuja (a b : ℕ) (h : Nat.gcd a b = 1) : Nat.lcm a b = a * b := Nat.Coprime.lcm_eq_mul h

example := tuja 2 3 (by decide)

/-- Komplement delitelja n, če n ni deljiv s kvadratom praštevila.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#komplement-d
besedilo: »($\Leftarrow$) Naj bo $n = p_1 p_2 \cdots p_k$ z različnimi praštevili in $d \mid n$. Vzemi $d' = \frac{n}{d}$. Vsako $p_i$ deli natanko eno od $d$ in $d'$, zato $\operatorname{D}(d, d') = 1$ in $\operatorname{v}(d, d') = dd' = n$.« -/
theorem komplement_d (n d : ℕ) (hn : Squarefree n) (hd : d ∣ n) :
    (∀ p, p.Prime ∧ p ∣ n → (p ∣ d ∧ ¬ p ∣ n / d) ∨ (¬ p ∣ d ∧ p ∣ n / d)) ∧ Nat.gcd d (n / d) = 1 ∧
    Nat.lcm d (n / d) = d * (n / d) ∧ d * (n / d) = n := by
  have h := Nat.mul_div_cancel' hd
  have hc : Nat.Coprime d (n / d) := by
    rw [← h] at hn; exact Nat.coprime_of_squarefree_mul hn
  refine ⟨fun p ⟨hp, hpn⟩ => ?_, hc, hc.lcm_eq_mul, h⟩
  rw [← h] at hpn
  rcases (hp.dvd_mul).1 hpn with a | a
  · exact Or.inl ⟨a, fun b => hp.one_lt.ne' (Nat.dvd_one.1 (hc ▸ Nat.dvd_gcd a b))⟩
  · exact Or.inr ⟨fun b => hp.one_lt.ne' (Nat.dvd_one.1 (hc ▸ Nat.dvd_gcd b a)), a⟩

example := komplement_d 6 2 (by decide +kernel) (by norm_num)

/-- Komplement praštevila bi moral biti n/p.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#komplement-p
besedilo: »($\Rightarrow$) Naj $p^2 \mid n$ in naj ima $p$ komplement $x$. Iz $\operatorname{D}(p, x) = 1$ sledi $p \nmid x$, zato $\operatorname{v}(p, x) = px = n$ in $x = \frac np$.« -/
theorem komplement_p (n p x : ℕ) (hp : p.Prime) (h : Nat.gcd p x = 1) (h' : Nat.lcm p x = n) :
    ¬ p ∣ x ∧ Nat.lcm p x = p * x ∧ p * x = n ∧ x = n / p := by
  have e : Nat.lcm p x = p * x := Nat.Coprime.lcm_eq_mul h
  refine ⟨(hp.coprime_iff_not_dvd).1 h, e, e.symm.trans h', ?_⟩
  rw [← h', e, Nat.mul_div_cancel_left _ hp.pos]

example := komplement_p 6 2 3 (by norm_num) (by decide) (by decide)

/-- Protislovje pri p² ∣ n.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#brez-komplementa
besedilo: »Ker $p^2 \mid n$, je $p \mid \frac np = x$, kar nasprotuje koraku 3. Torej $p$ nima komplementa.« -/
theorem brez_komplementa (n p : ℕ) (hp : p.Prime) (h : p ^ 2 ∣ n) : p ∣ n / p ∧
    ¬ ∃ x, Nat.gcd p x = 1 ∧ Nat.lcm p x = n := by
  have h1 : p ∣ n / p := by
    obtain ⟨k, rfl⟩ := h
    exact ⟨k, by rw [pow_two, mul_assoc, Nat.mul_div_cancel_left _ hp.pos]⟩
  refine ⟨h1, fun ⟨x, a, b⟩ => ?_⟩
  obtain ⟨c, -, -, d⟩ := komplement_p n p x hp a b
  exact c (d ▸ h1)

example := brez_komplementa 12 2 (by norm_num) (by norm_num)

/-- D_n je Boolova algebra natanko tedaj, ko n ni deljiv s kvadratom praštevila.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d-n
besedilo: »mreža deliteljev $D_n$ (z $\vee = \operatorname{v}$, $\wedge = \operatorname{D}$) je Boolova algebra natanko tedaj, ko $n$ ni deljiv s kvadratom nobenega praštevila« -/
theorem d_n (n : ℕ) (hn : 0 < n) : ((∀ a b c : ℕ, Nat.gcd a (Nat.lcm b c) = Nat.lcm (Nat.gcd a b) (Nat.gcd a c)) ∧
      ∀ d ∈ Nat.divisors n, ∃ x ∈ Nat.divisors n, Nat.gcd d x = 1 ∧ Nat.lcm d x = n) ↔ ∀ p : ℕ, p.Prime → ¬ p ^ 2 ∣ n := by
  constructor
  · rintro ⟨-, h⟩ p hp h2
    obtain ⟨x, -, hx⟩ := h p (Nat.mem_divisors.2 ⟨(dvd_pow_self p two_ne_zero).trans h2, hn.ne'⟩)
    exact (brez_komplementa n p hp h2).2 ⟨x, hx⟩
  · refine fun h => ⟨distributivno, fun d hd => ?_⟩
    have hs : Squarefree n := Nat.squarefree_iff_prime_squarefree.2 fun p hp h2 => h p hp (by rwa [pow_two])
    have hd := (Nat.mem_divisors.1 hd).1
    have := komplement_d n d hs hd
    exact ⟨n / d, Nat.mem_divisors.2 ⟨Nat.div_dvd_of_dvd hd, hn.ne'⟩, this.2.1, this.2.2.1.trans this.2.2.2⟩

example := d_n 30 (by norm_num)

/-- Komplementi v D₃₀.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d30
besedilo: »$D_{30} = \{1, 2, 3, 5, 6, 10, 15, 30\}$ ima $8$ elementov; komplementi so $d' = \frac{30}{d}$: $1 \leftrightarrow 30$, $2 \leftrightarrow 15$, $3 \leftrightarrow 10$, $5 \leftrightarrow 6$.« -/
theorem d30 : Nat.divisors 30 = {1, 2, 3, 5, 6, 10, 15, 30} ∧ (Nat.divisors 30).card = 8 ∧
    (∀ d ∈ Nat.divisors 30, Nat.gcd d (30 / d) = 1 ∧ Nat.lcm d (30 / d) = 30) ∧
    (30 / 1 = 30 ∧ 30 / 30 = 1) ∧ (30 / 2 = 15 ∧ 30 / 15 = 2) ∧ (30 / 3 = 10 ∧ 30 / 10 = 3) ∧ 30 / 5 = 6 ∧ 30 / 6 = 5 := by
  decide +kernel

example := d30.2.2.1 2 (by decide +kernel)

/-- Operacije v potenčni množici.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#potencna
besedilo: »$X \vee Y = X \cup Y$, $X \wedge Y = X \cap Y$, $X' = \{a, b, c\} \setminus X$« -/
theorem potencna (X Y : Finset (Fin 3)) : IsLUB {X, Y} (X ∪ Y) ∧ IsGLB {X, Y} (X ∩ Y) ∧
    X ∩ ({0, 1, 2} \ X) = ∅ ∧ X ∪ ({0, 1, 2} \ X) = {0, 1, 2} :=
  ⟨isLUB_pair, isGLB_pair, by revert X; decide, by revert X; decide⟩

/-- Spoj enojcev je najmanjša množica, ki vsebuje obe.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#spoj-enojcev
besedilo: »$\{a\} \vee \{b\} = \{a, b\}$: najmanjša množica, ki vsebuje obe.« -/
theorem spoj_enojcev {A : Type*} (a b : A) : ({a} ∪ {b} : Set A) = {a, b} ∧ IsLUB {({a} : Set A), {b}} {a, b} := by
  have h : ({a} ∪ {b} : Set A) = {a, b} := Set.singleton_union
  exact ⟨h, h ▸ isLUB_pair⟩

/-- Presek in komplement v potenčni množici (a, b, c so 0, 1, 2).
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#presek-komplement
besedilo: »$\{a, b\} \wedge \{b, c\} = \{b\}$; komplement $\{a, c\}$ je $\{b\}$, ker $\{a, c\} \cap \{b\} = \emptyset$ in $\{a, c\} \cup \{b\} = \{a, b, c\}$.« -/
theorem presek_komplement : ({0, 1} ∩ {1, 2} : Finset (Fin 3)) = {1} ∧ ({0, 1, 2} \ {0, 2} : Finset (Fin 3)) = {1} ∧
    ({0, 2} ∩ {1} : Finset (Fin 3)) = ∅ ∧ ({0, 2} ∪ {1} : Finset (Fin 3)) = {0, 1, 2} := by decide

/-- Supremum ni nujno v množici; največji element je supremum.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#supremum-zunaj
besedilo: »Supremum ni nujno v $S$: $\sup\{4, 6\} = 12$. In največji element $S$ (če obstaja) je res supremum, a supremum obstaja tudi brez njega.« -/
theorem supremum_zunaj : sup2 (· ∣ ·) 4 6 12 ∧ 12 ∉ ({4, 6} : Set ℕ) ∧
    (∀ (P : Type) [PartialOrder P] (S : Set P) (m : P), IsGreatest S m → IsLUB S m) ∧
    ∃ S : Set ℝ, (∃ u, IsLUB S u) ∧ ¬ ∃ m, IsGreatest S m := by
  refine ⟨(sup_deljivost.1 4 6).1, by simp, fun P _ S m h => h.isLUB, Set.Iio 0, ⟨0, isLUB_Iio⟩, fun ⟨m, hm⟩ => ?_⟩
  have h0 : m < 0 := hm.1
  have := hm.2 (show m / 2 < 0 by linarith)
  linarith

example := supremum_zunaj.2.2.1 ℕ {0} 0 isGreatest_singleton

/-- Povzetek mreže.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#povzetek-mreza
besedilo: »Mreža: vsak par ima $\vee$ in $\wedge$; absorpcija, $a \preceq b \iff a \wedge b = a$.« -/
theorem povzetek_mreza {P : Type*} [Lattice P] (a b : P) : IsLUB {a, b} (a ⊔ b) ∧ IsGLB {a, b} (a ⊓ b) ∧
    a ⊔ (a ⊓ b) = a ∧ a ⊓ (a ⊔ b) = a ∧ (a ≤ b ↔ a ⊓ b = a) :=
  ⟨isLUB_pair, isGLB_pair, sup_inf_self, inf_sup_self, inf_eq_left.symm⟩

/-- Množica S iz naloge. -/
@[expose, reducible] def S : Finset ℕ := {2, 3, 4, 6, 8, 12, 18, 24}

/-- Zgornje meje para v S. -/
@[expose, reducible] def zg (a b : ℕ) : Finset ℕ := S.filter fun u => a ∣ u ∧ b ∣ u

/-- Spodnje meje para v S. -/
@[expose, reducible] def sp (a b : ℕ) : Finset ℕ := S.filter fun l => l ∣ a ∧ l ∣ b

/-- u je supremum para a, b v S. -/
@[expose, reducible] def supS (a b u : ℕ) : Prop := u ∈ zg a b ∧ ∀ v ∈ zg a b, u ∣ v

/-- l je infimum para a, b v S. -/
@[expose, reducible] def infS (a b l : ℕ) : Prop := l ∈ sp a b ∧ ∀ v ∈ sp a b, v ∣ l

/-- Par 4, 6.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-4-6
besedilo: »$\{4, 6\}$: zgornji meji $12$, $24$, $\sup = 12$; spodnja meja le $2$, $\inf = 2$.« -/
theorem s_4_6 : zg 4 6 = {12, 24} ∧ supS 4 6 12 ∧ sp 4 6 = {2} ∧ infS 4 6 2 := by decide

/-- Par 8, 12.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-8-12
besedilo: »$\{8, 12\}$: zgornja meja le $24$, $\sup = 24$; spodnji meji $2$, $4$, $\inf = 4$.« -/
theorem s_8_12 : zg 8 12 = {24} ∧ supS 8 12 24 ∧ sp 8 12 = {2, 4} ∧ infS 8 12 4 := by decide

/-- Par 12, 18.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-12-18
besedilo: »$\{12, 18\}$: zgornja meja bi morala biti deljiva s $36$, v $S$ je ni; $\sup$ ne obstaja. $\inf = 6$ (spodnje meje $2$, $3$, $6$).« -/
theorem s_12_18 : Nat.lcm 12 18 = 36 ∧ (∀ u ∈ S, ¬ 36 ∣ u) ∧ zg 12 18 = ∅ ∧ (¬ ∃ u ∈ S, supS 12 18 u) ∧
    infS 12 18 6 ∧ sp 12 18 = {2, 3, 6} := by decide

example := s_12_18.2.1 2 (by decide)

/-- Par 2, 3.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-2-3
besedilo: »$\{2, 3\}$: spodnje meje ni ($1 \notin S$), $\inf$ ne obstaja; $\sup = 6$.« -/
theorem s_2_3 : sp 2 3 = ∅ ∧ 1 ∉ S ∧ (¬ ∃ l ∈ S, infS 2 3 l) ∧ supS 2 3 6 := by decide

/-- Absorpcija in zvezi z urejenostjo.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#zakoni-izpit
besedilo: »(a) absorpcijo $a \vee (a \wedge b) = a$, (b) $a \preceq b \iff a \wedge b = a$, (c) $a \preceq b \iff a \vee b = b$.« -/
theorem zakoni_izpit {P : Type*} [Lattice P] (a b : P) : a ⊔ (a ⊓ b) = a ∧ (a ≤ b ↔ a ⊓ b = a) ∧ (a ≤ b ↔ a ⊔ b = b) :=
  ⟨sup_inf_self, inf_eq_left.symm, sup_eq_right.symm⟩

/-- Dokaz (b).
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#dokaz-b
besedilo: »(b) $\Rightarrow$: pri $a \preceq b$ je $a$ spodnja meja $\{a, b\}$, vsaka spodnja meja je $\preceq a$, zato $a \wedge b = a$. $\Leftarrow$: $a = a \wedge b \preceq b$.« -/
theorem dokaz_b {P : Type*} [Lattice P] (a b : P) : (a ≤ b → a ∈ lowerBounds {a, b} ∧ (∀ l ∈ lowerBounds {a, b}, l ≤ a) ∧
      a ⊓ b = a) ∧ (a ⊓ b = a → a = a ⊓ b ∧ a ⊓ b ≤ b ∧ a ≤ b) := by
  refine ⟨fun h => ⟨?_, fun l hl => hl (by simp), inf_eq_left.2 h⟩, fun h => ⟨h.symm, inf_le_right, inf_eq_left.1 h⟩⟩
  rintro x (rfl | rfl)
  exacts [le_rfl, h]

example := (dokaz_b (1 : ℕ) 2).1 (by norm_num)

/-- Dokaz (c).
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#dokaz-c
besedilo: »(c) $\Rightarrow$: pri $a \preceq b$ je $b$ zgornja meja $\{a, b\}$, vsaka zgornja meja je $\succeq b$, zato $a \vee b = b$. $\Leftarrow$: $a \preceq a \vee b = b$.« -/
theorem dokaz_c {P : Type*} [Lattice P] (a b : P) : (a ≤ b → b ∈ upperBounds {a, b} ∧ (∀ u ∈ upperBounds {a, b}, b ≤ u) ∧
      a ⊔ b = b) ∧ (a ⊔ b = b → a ≤ a ⊔ b ∧ a ⊔ b = b ∧ a ≤ b) := by
  refine ⟨fun h => ⟨?_, fun l hl => hl (by simp), sup_eq_right.2 h⟩, fun h => ⟨le_sup_left, h, sup_eq_right.1 h⟩⟩
  rintro x (rfl | rfl)
  exacts [h, le_rfl]

example := (dokaz_c (1 : ℕ) 2).1 (by norm_num)

/-- Urejenost določata že operaciji.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#urejenost-odgovor
besedilo: »Odgovor: urejenost mreže je določena že z operacijama, $a \preceq b \iff a \wedge b = a \iff a \vee b = b$.« -/
theorem urejenost_odgovor {P : Type*} [Lattice P] (a b : P) : (a ≤ b ↔ a ⊓ b = a) ∧ (a ⊓ b = a ↔ a ⊔ b = b) :=
  ⟨inf_eq_left.symm, inf_eq_left.trans sup_eq_right.symm⟩

/-- Enoličnost komplementa (izpit).
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#komplement-izpit
besedilo: »Dokaz: za komplementa $x$, $y$ elementa $a$ je $x = x \wedge (a \vee y) = (x \wedge a) \vee (x \wedge y) = x \wedge y$, torej $x \preceq y$; simetrično $y \preceq x$, zato $x = y$.« -/
theorem komplement_izpit {P : Type*} [DistribLattice P] [BoundedOrder P] (a x y : P) (hx : a ⊓ x = ⊥ ∧ a ⊔ x = ⊤)
    (hy : a ⊓ y = ⊥ ∧ a ⊔ y = ⊤) : x = x ⊓ (a ⊔ y) ∧ x ⊓ (a ⊔ y) = (x ⊓ a) ⊔ (x ⊓ y) ∧ (x ⊓ a) ⊔ (x ⊓ y) = x ⊓ y ∧
    x ≤ y ∧ y ≤ x ∧ x = y := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := komplement_en a x y hx hy
  exact ⟨h1.trans h2, h3, h4.trans h5, h6⟩

example := komplement_izpit false true true (by decide) (by decide)

/-- D₃₀ ima 8 elementov, atomi so 2, 3, 5.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d30-atomi
besedilo: »$D_{30}$ ima $8 = 2^3$ elementov z atomi $2$, $3$, $5$.« -/
theorem d30_atomi : (Nat.divisors 30).card = 8 ∧ 8 = 2 ^ 3 ∧
    (Nat.divisors 30).filter (fun a => a ≠ 1 ∧ ∀ d ∈ Nat.divisors 30, d ∣ a → d = 1 ∨ d = a) = {2, 3, 5} := by decide +kernel

/-- Supremum 4 in 6 pri deljivosti.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#kviz-sup
besedilo: »$\sup\{4, 6\} = 12$ pri deljivosti.« -/
theorem kviz_sup : ∀ u : ℕ, sup2 (· ∣ ·) 4 6 u ↔ u = 12 := by
  have h := (sup_deljivost.1 4 6).1
  exact fun u => ⟨fun k => Nat.dvd_antisymm (k.2.2 _ h.1 h.2.1) (h.2.2 _ k.1 k.2.1), fun k => k ▸ h⟩

/-- Največja elementa sta enaka.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#kviz-najvecji
besedilo: »Iz $m \preceq m'$ in $m' \preceq m$ po antisimetričnosti sledi $m = m'$.« -/
theorem kviz_najvecji {P : Type*} [PartialOrder P] (m m' : P) (h : m ≤ m') (h' : m' ≤ m) : m = m' := le_antisymm h h'

example := kviz_najvecji (1 : ℕ) 1 le_rfl le_rfl

/-- 4 in 3 sta tuji.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#kviz-tuji
besedilo: »$4$ in $3$ sta tuji si števili, $\operatorname{D}(4, 3) = 1$ drži.« -/
theorem kviz_tuji : Nat.Coprime 4 3 ∧ Nat.gcd 4 3 = 1 := by decide

/-- Najmanjši skupni večkratnik 4 in 3.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#kviz-lcm
besedilo: »$\operatorname{v}(4, 3) = 12$ drži.« -/
theorem kviz_lcm : Nat.lcm 4 3 = 12 := by decide

/-- 1 je najmanjši element pozitivnih naravnih števil v obeh urejenostih.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#kviz-najmanjsi
besedilo: »Obe imata najmanjši element $1$ (pri $\mid$ število $1$ deli vsa števila, pri $\le$ je najmanjše število).« -/
theorem kviz_najmanjsi : (∀ n : ℕ, 1 ∣ n) ∧ ∀ n : ℕ, 0 < n → 1 ≤ n := ⟨one_dvd, fun _ h => h⟩

example := kviz_najmanjsi.2 1 one_pos

/-- Največji element je maksimalen; {2, 3, 4, 6} z deljivostjo ima maksimalna 4 in 6, največjega pa ne.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#maksimalna
besedilo: »Največji element je maksimalen; obratno ne velja. V $\{2, 3, 4, 6\}$ z deljivostjo sta $4$ in $6$ maksimalna, največjega ni.« -/
theorem maksimalna : (∀ (P : Type) [PartialOrder P] (m : P), (∀ x, x ≤ m) → ¬ ∃ x, m < x) ∧
    (∀ x ∈ ({2, 3, 4, 6} : Finset ℕ), (∀ y ∈ ({2, 3, 4, 6} : Finset ℕ), x ∣ y → y = x) ↔ x = 4 ∨ x = 6) ∧
    ¬ ∃ x ∈ ({2, 3, 4, 6} : Finset ℕ), ∀ y ∈ ({2, 3, 4, 6} : Finset ℕ), y ∣ x :=
  ⟨fun _ _ m h ⟨x, hx⟩ => absurd (h x) (not_le_of_gt hx), by decide, by decide⟩

example := maksimalna.1 (Fin 3) 2 (by decide)

/-- V končni množici je edini maksimalni element največji, v neskončni ne nujno.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#edini-maksimalni
besedilo: »Končna: da. Za vsak $x$ veriga navzgor iz $x$ konča pri maksimalnem elementu, ki je edini, zato je $x \preceq m$. Neskončna: ne nujno. Primer: $\mathbb N \cup \{m\}$, kjer je $m$ neprimerljiv z vsemi števili; $m$ je edini maksimalen, a ni nad $1$.« -/
theorem edini_maksimalni : (∀ (P : Type) [PartialOrder P] [Finite P] (m : P),
      (∀ x, (¬ ∃ y, x < y) ↔ x = m) → ∀ x, x ≤ m) ∧
    (∀ x : ℕ ⊕ Unit, (¬ ∃ y, x < y) ↔ x = Sum.inr ()) ∧
    (∀ n : ℕ, ¬ (Sum.inl n : ℕ ⊕ Unit) ≤ Sum.inr () ∧ ¬ (Sum.inr () : ℕ ⊕ Unit) ≤ Sum.inl n) := by
  refine ⟨fun P _ _ m h x => ?_, fun x => ?_, fun n => ⟨Sum.not_inl_le_inr, Sum.not_inr_le_inl⟩⟩
  · obtain ⟨y, hy, hm⟩ := (Set.toFinite (Set.univ : Set P)).exists_le_maximal (Set.mem_univ x)
    exact (h y).1 (fun ⟨z, hz⟩ => absurd (hm.2 trivial hz.le) (not_le_of_gt hz)) ▸ hy
  · rcases x with n | u
    · refine iff_of_false (fun h => h ⟨Sum.inl (n + 1), Sum.inl_lt_inl_iff.2 n.lt_succ_self⟩) (by simp)
    · refine iff_of_true ?_ rfl
      rintro ⟨n | v, h⟩
      · exact Sum.not_inr_lt_inl h
      · exact absurd (Sum.inr_lt_inr_iff.1 h) (lt_irrefl _)

example := edini_maksimalni.1 (Fin 3) 2 (by decide)

/-- Pokritja (a, b) glede na deljivost v množici T: a ∣ b, a ≠ b in vmes ni nobenega elementa T. -/
@[expose, reducible] def pokritja (T : Finset ℕ) : Finset (ℕ × ℕ) := (T ×ˢ T).filter fun p =>
  p.1 ∣ p.2 ∧ p.1 ≠ p.2 ∧ ¬ ∃ c ∈ T, p.1 ∣ c ∧ c ∣ p.2 ∧ c ≠ p.1 ∧ c ≠ p.2

/-- Pokritja v D₁₂; kvocient je povsod praštevilo.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#pokritja-d12
besedilo: »Pokritja (deljenje s praštevilom): $1$–$2$, $1$–$3$, $2$–$4$, $2$–$6$, $3$–$6$, $4$–$12$, $6$–$12$.« -/
theorem pokritja_d12 : pokritja (Nat.divisors 12) = {(1, 2), (1, 3), (2, 4), (2, 6), (3, 6), (4, 12), (6, 12)} ∧
    ∀ p ∈ pokritja (Nat.divisors 12), p.2 / p.1 = 2 ∨ p.2 / p.1 = 3 := by decide +kernel

example := pokritja_d12.2 (1, 2) (by decide +kernel)

/-- Povezava 1–4 v D₁₂ ni pokritje.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#odvec
besedilo: »povezava $1$–$4$ v $D_{12}$ je odveč, ker vodi pot $1$–$2$–$4$.« -/
theorem odvec : (1, 4) ∉ pokritja (Nat.divisors 12) ∧ (1, 2) ∈ pokritja (Nat.divisors 12) ∧
    (2, 4) ∈ pokritja (Nat.divisors 12) := by decide +kernel

/-- Pokritja v S.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#pokritja-s
besedilo: »Pokritja: $2$–$4$, $2$–$6$, $3$–$6$, $4$–$8$, $4$–$12$, $6$–$12$, $6$–$18$, $8$–$24$, $12$–$24$.« -/
theorem pokritja_s : pokritja S = {(2, 4), (2, 6), (3, 6), (4, 8), (4, 12), (6, 12), (6, 18), (8, 24), (12, 24)} := by
  decide +kernel

/-- Minimalna in maksimalna elementa S.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-minimalna
besedilo: »Minimalna: $2$ in $3$ (nič iz $S$ ju ne deli). Maksimalna: $18$ in $24$ (nista delitelja drugih elementov $S$).« -/
theorem s_minimalna : S.filter (fun a => ∀ d ∈ S, d ∣ a → d = a) = {2, 3} ∧
    S.filter (fun a => ∀ d ∈ S, a ∣ d → d = a) = {18, 24} := by decide +kernel

/-- S nima najmanjšega in ne največjega elementa.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-najmanjsi
besedilo: »Najmanjšega in največjega ni, saj sta minimalna in maksimalna po dva.« -/
theorem s_najmanjsi : (¬ ∃ a ∈ S, ∀ d ∈ S, a ∣ d) ∧ (¬ ∃ a ∈ S, ∀ d ∈ S, d ∣ a) ∧
    (S.filter fun a => ∀ d ∈ S, d ∣ a → d = a).card = 2 ∧ (S.filter fun a => ∀ d ∈ S, a ∣ d → d = a).card = 2 := by
  decide +kernel

/-- S ni mreža.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#s-ni-mreza
besedilo: »$S$ ni mreža, ker par $\{12, 18\}$ nima supremuma, par $\{2, 3\}$ pa nima infimuma.« -/
theorem s_ni_mreza : (¬ ∀ a ∈ S, ∀ b ∈ S, (∃ u ∈ S, supS a b u) ∧ ∃ l ∈ S, infS a b l) ∧
    (¬ ∃ u ∈ S, supS 12 18 u) ∧ ¬ ∃ l ∈ S, infS 2 3 l :=
  ⟨fun h => s_12_18.2.2.2.1 (h 12 (by decide) 18 (by decide)).1, s_12_18.2.2.2.1, s_2_3.2.2.1⟩

/-- Preslikava d ↦ {p : p ∣ d} je izomorfizem D₃₀ na P({2, 3, 5}); komplement se ujema.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d30-izomorfizem
besedilo: »$D_{30}$ je tak primer; z $d \mapsto \{p : p \mid d\}$ je izomorfen $\mathcal P(\{2, 3, 5\})$ (komplement delitelja ustreza komplementu množice).« -/
theorem d30_izomorfizem : (Nat.divisors 30).image (fun d => ({2, 3, 5} : Finset ℕ).filter (· ∣ d)) = ({2, 3, 5} : Finset ℕ).powerset ∧
    (∀ d ∈ Nat.divisors 30, ∀ e ∈ Nat.divisors 30,
      ((({2, 3, 5} : Finset ℕ).filter (· ∣ d) = ({2, 3, 5} : Finset ℕ).filter (· ∣ e)) ↔ d = e) ∧
      ((({2, 3, 5} : Finset ℕ).filter (· ∣ d) ⊆ ({2, 3, 5} : Finset ℕ).filter (· ∣ e)) ↔ d ∣ e)) ∧
    ∀ d ∈ Nat.divisors 30, ({2, 3, 5} : Finset ℕ).filter (· ∣ 30 / d) = {2, 3, 5} \ ({2, 3, 5} : Finset ℕ).filter (· ∣ d) := by
  decide +kernel

example := d30_izomorfizem.2.2 6 (by decide +kernel)

/-- Hassejev diagram D₃₀ ima 12 povezav; vsako pokritje doda eno praštevilo.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#d30-robovi
besedilo: »$D_{30}$ je kocka $\mathcal P(\{2, 3, 5\})$: $12$ robov (vsak element pokrijejo elementi z enim praštevilom več).« -/
theorem d30_robovi : (pokritja (Nat.divisors 30)).card = 12 ∧
    (Nat.divisors 30).image (fun d => ({2, 3, 5} : Finset ℕ).filter (· ∣ d)) = ({2, 3, 5} : Finset ℕ).powerset ∧
    ∀ d ∈ Nat.divisors 30, ∀ e ∈ Nat.divisors 30, (d, e) ∈ pokritja (Nat.divisors 30) ↔ ∃ p ∈ ({2, 3, 5} : Finset ℕ), ¬ p ∣ d ∧ e = d * p := by
  decide +kernel

example := d30_robovi.2.2 1 (by decide +kernel)

/-- Potenčna množica je Boolova algebra.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#potencna-boolova
besedilo: »$(\mathcal P(A), \cup, \cap)$ s komplementom $A \setminus X$« -/
theorem potencna_boolova {A : Type*} (X Y Z : Set A) : (IsLUB {X, Y} (X ∪ Y) ∧ IsGLB {X, Y} (X ∩ Y)) ∧
    (∅ ⊆ X ∧ X ⊆ Set.univ) ∧ X ∩ (Y ∪ Z) = (X ∩ Y) ∪ (X ∩ Z) ∧ X ∩ (Set.univ \ X) = ∅ ∧ X ∪ (Set.univ \ X) = Set.univ :=
  ⟨⟨isLUB_pair, isGLB_pair⟩, ⟨Set.empty_subset X, Set.subset_univ X⟩, Set.inter_union_distrib_left X Y Z, by simp, by simp⟩

/-- Linearna urejenost je mreža z max in min; deljivost ni linearna, a je mreža.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#linearna-mreza
besedilo: »Linearna urejenost je vedno mreža (max in min); deljivost je delna, a mreža.« -/
theorem linearna_mreza : (∀ (P : Type) [LinearOrder P] (a b : P), IsLUB {a, b} (max a b) ∧ IsGLB {a, b} (min a b)) ∧
    (¬ (2 ∣ 3) ∧ ¬ (3 ∣ 2)) ∧ ∀ a b : ℕ, sup2 (· ∣ ·) a b (Nat.lcm a b) ∧ inf2 (· ∣ ·) a b (Nat.gcd a b) :=
  ⟨fun _ _ _ _ => ⟨isLUB_pair, isGLB_pair⟩, by decide, sup_deljivost.1⟩

/-- Dilworthovo ujemanje v primeru 2: tri verige pokrijejo vse, manj verig ne zadošča zaradi antiverige.
trditev: UNI-ULFMF-XDS1/delne-urejenosti-in-mreze#dilworth-primer
besedilo: »V Primeru 2: tri verige (A–B–D–E–F, C, G) in antiveriga $\{B, C, G\}$.« -/
theorem dilworth_primer : (veriga {0, 1, 3, 4, 5} ∧ veriga {2} ∧ veriga {6} ∧
      ({0, 1, 3, 4, 5} ∪ {2} ∪ {6} : Finset (Fin 7)) = Finset.univ) ∧ antiveriga {1, 2, 6} ∧
    ∀ T U, veriga T → veriga U → T ∪ U ≠ Finset.univ := by
  refine ⟨antiveriga_bcg.2.1, antiveriga_bcg.1.1, fun T U hT hU h => ?_⟩
  have h1 := antiveriga_bcg.2.2.1 {1, 2, 6} T ⟨antiveriga_bcg.1.1, hT⟩
  have h2 := antiveriga_bcg.2.2.1 {1, 2, 6} U ⟨antiveriga_bcg.1.1, hU⟩
  have h3 := Finset.card_union_le ({1, 2, 6} ∩ T) ({1, 2, 6} ∩ U)
  rw [← Finset.inter_union_distrib_left, h, Finset.inter_univ, antiveriga_bcg.1.2] at h3
  omega

example := dilworth_primer.2.2 {0, 1, 3} {2, 5} (by decide) (by decide)

end Evklid.Lekcije.UNI_ULFMF_XDS1.DelneUrejenostiInMreze
