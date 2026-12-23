/-
vir: content/lessons/UNI-ULFMF-LOGIKA/predikatni-racun.md
sha256: dd628a978aa8fe07e2b70aa900be8faee1b8e2837b9815eaaa072785f53b1957
Model: predikat na domeni D je `P : D → Prop`, struktura je tip D s pomenom predikatov; A ∼ B je `↔` za poljubno strukturo,
⊨ je `→` za poljubno strukturo. Zakoni so dokazani za vsak tip D (tudi prazen), zato veljajo za vse strukture iz lekcije.
Domena {1, 2, 3, 4} ali {1, 2, 3, 4, 6, 12} je `Finset ℕ`. Lekcija šteje ℕ od 1, Lean od 0: kjer je to pomembno, je
dodan pogoj 1 ≤ n; zaporedje je funkcija ℕ → ℝ (trditve o negaciji so oblike in ne zavisijo od začetnega indeksa).
Ni v Leanu: opis predikata, proste in vezane spremenljivke (poimenovanje), splošna veljavnost kot pojem (izreki so njeni
primeri), prevodi stavkov v slovenščino, »kdo izbira«, navodila (vrstni red, domene), SQL in dokazovalni pomočniki
(dokazana je le uporabljena enakovrednost), vprašanja nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_LOGIKA.PredikatniRacun

variable {D E : Type*} (P Q : D → Prop) (A : Set D)

/-! ## Predikat in kvantifikatorja -/

/-- Razlaga 1: »x je sodo« je pri 4 resnična, pri 7 neresnična.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#predikat
besedilo: »Pri $x = 4$ dobimo resnično izjavo, pri $x = 7$ neresnično. Takemu izrazu rečemo **predikat** ali **izjavna forma** in ga pišemo $P(x)$. Predikat ima lahko več spremenljivk, npr. $V(x, y)$: »$x < y$«.« -/
theorem predikat : Even 4 ∧ ¬ Even 7 := by decide

/-- Razlaga 2: na končni domeni (seznam elementov l) je ∀ dolga konjunkcija, ∃ dolga disjunkcija.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#koncna-domena
besedilo: »Na končni domeni sta kvantifikatorja le dolga veznika. Vzemimo $D = \{1, 2, 3\}$, $P(x)$: »$x$ je sodo«, $Q(x)$: »$x < 4$«:« -/
theorem koncna_domena (l : List D) :
    ((∀ x ∈ l, P x) ↔ l.foldr (fun x B => P x ∧ B) True) ∧ ((∃ x ∈ l, P x) ↔ l.foldr (fun x B => P x ∨ B) False) := by
  constructor <;> induction l with
  | nil => simp
  | cons a l ih => simp [← ih]

example := (koncna_domena (fun x : ℕ => x < 4) [1, 2, 3]).1.mpr (by simp)

/-- Razlaga 2: D = {1, 2, 3}, P(x) »x je sodo«, Q(x) »x < 4«.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#tabela-1-2-3
besedilo: »$\forall x\, P(x) \sim P(1) \wedge P(2) \wedge P(3)$ je $0$, ker ima stolpec vsaj eno ničlo. $\exists x\, P(x) \sim P(1) \vee P(2) \vee P(3)$ je $1$, ker ima stolpec vsaj eno enico. Za $Q$ sta resnični obe izjavi.« -/
theorem tabela_1_2_3 (P : ℕ → Prop) :
    ((∀ x ∈ ({1, 2, 3} : Finset ℕ), P x) ↔ P 1 ∧ P 2 ∧ P 3) ∧ ((∃ x ∈ ({1, 2, 3} : Finset ℕ), P x) ↔ P 1 ∨ P 2 ∨ P 3) ∧
    ¬ (∀ x ∈ ({1, 2, 3} : Finset ℕ), Even x) ∧ (∃ x ∈ ({1, 2, 3} : Finset ℕ), Even x) ∧
    (∀ x ∈ ({1, 2, 3} : Finset ℕ), x < 4) ∧ ∃ x ∈ ({1, 2, 3} : Finset ℕ), x < 4 := by
  refine ⟨by simp, by simp, by decide, by decide, by decide, by decide⟩

example := (tabela_1_2_3 (fun x => x < 4)).2.2.2.2.1 1 (by simp)

/-- Razlaga 2 (premisli): ∃ x, x² = 2 je na ℚ neresnična, na ℝ resnična s pričo √2.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#koren-dva
besedilo: »Na $\mathbb{Q}$ je neresnična, ker $\sqrt2$ ni racionalno število. Na $\mathbb{R}$ je resnična, priča je $x = \sqrt 2$. Ista formula ima pri različnih domenah različno resničnost.« -/
theorem koren_dva : (¬ ∃ x : ℚ, x ^ 2 = 2) ∧ Irrational √2 ∧ (√2 : ℝ) ^ 2 = 2 ∧ ∃ x : ℝ, x ^ 2 = 2 := by
  have h2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, irrational_sqrt_two, h2, √2, h2⟩
  rintro ⟨x, hx⟩
  have hx' : ((x : ℝ)) ^ 2 = 2 := by exact_mod_cast hx
  have h3 : √2 = |(x : ℝ)| := by rw [← hx', Real.sqrt_sq_eq_abs]
  exact irrational_sqrt_two ⟨|x|, by rw [h3]; push_cast; rfl⟩

/-- Razlaga 3: ime vezane spremenljivke lahko zamenjamo.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#vezana
besedilo: »njeno ime lahko zamenjamo ($\exists z\,(x < z)$ pomeni isto). Spremenljivka $x$ je **prosta**. Formula s prosto spremenljivko je še vedno predikat; izjava postane šele, ko vežemo vse spremenljivke.« -/
theorem vezana (x : ℝ) : (∃ y, x < y) ↔ ∃ z, x < z := Iff.rfl

/-! ## Omejeni kvantifikatorji in negacija -/

/-- Razlaga 4: ∀ x ∈ A pomeni ∀ x (x ∈ A ⇒ P(x)).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#omejeni-vsak
besedilo: »$$\forall x \in A\colon P(x) \ \sim\ \forall x\,\big(x \in A \Rightarrow P(x)\big)$$« -/
theorem omejeni_vsak : (∀ x ∈ A, P x) ↔ ∀ x, (x ∈ A → P x) := Iff.rfl

example := (omejeni_vsak (fun x : ℕ => 0 ≤ x) {1}).mp (fun _ _ => Nat.zero_le _) 1 rfl

/-- Razlaga 4: ∃ x ∈ A pomeni ∃ x (x ∈ A ∧ P(x)).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#omejeni-obstaja
besedilo: »$$\exists x \in A\colon P(x) \ \sim\ \exists x\,\big(x \in A \wedge P(x)\big)$$« -/
theorem omejeni_obstaja : (∃ x ∈ A, P x) ↔ ∃ x, (x ∈ A ∧ P x) := Iff.rfl

/-- Razlaga 4: zapis stavka z implikacijo; stavek je tudi resničen.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#prastevila-liha
besedilo: »Stavek »vsa praštevila, večja od $2$, so liha« je torej $\forall x\,\big((x \text{ praštevilo} \wedge x > 2) \Rightarrow x \text{ liho}\big)$.« -/
theorem prastevila_liha : ((∀ x ∈ {x : ℕ | x.Prime ∧ x > 2}, Odd x) ↔ ∀ x : ℕ, ((x.Prime ∧ x > 2) → Odd x)) ∧
    ∀ x : ℕ, ((x.Prime ∧ x > 2) → Odd x) :=
  ⟨Iff.rfl, fun _ h => h.1.odd_of_ne_two (by omega)⟩

example := prastevila_liha.2 3 ⟨by norm_num, by norm_num⟩

/-- Razlaga 5: pravili za negacijo.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#negacija
besedilo: »$$\neg\, \forall x\, P(x) \ \sim\ \exists x\, \neg P(x) \qquad \neg\, \exists x\, P(x) \ \sim\ \forall x\, \neg P(x)$$« -/
theorem negacija : (¬ (∀ x, P x) ↔ ∃ x, ¬ P x) ∧ (¬ (∃ x, P x) ↔ ∀ x, ¬ P x) := ⟨not_forall, not_exists⟩

/-- Razlaga 5: pri negaciji se domena ne spremeni.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#negacija-omejeni
besedilo: »$$\neg\, \big(\forall x \in A\colon P(x)\big) \ \sim\ \exists x \in A\colon \neg P(x)$$« -/
theorem negacija_omejeni : ¬ (∀ x ∈ A, P x) ↔ ∃ x ∈ A, ¬ P x := by simp

/-- Razlaga 5: ¬(p ⇒ q) ∼ p ∧ ¬q, zato ¬∀x (P ⇒ Q) ∼ ∃x (P ∧ ¬Q).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#negacija-implikacije
besedilo: »Iz $\neg(p \Rightarrow q) \sim p \wedge \neg q$ sledi $\neg\, \forall x\,(P(x) \Rightarrow Q(x)) \sim \exists x\,(P(x) \wedge \neg Q(x))$.« -/
theorem negacija_implikacije (p q : Prop) : (¬ (p → q) ↔ p ∧ ¬ q) ∧ (¬ (∀ x, (P x → Q x)) ↔ ∃ x, (P x ∧ ¬ Q x)) := by
  constructor <;> simp

example := (negacija_implikacije (fun x : ℕ => 0 ≤ x) (fun x => x = 0) True False).2.mpr ⟨1, by simp⟩

/-- Razlaga 6: negacija gre mimo obeh kvantifikatorjev.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#vec-kvantifikatorjev
besedilo: »$$\neg\, \forall x\, \exists y\, P(x, y) \ \sim\ \exists x\, \neg\, \exists y\, P(x, y) \ \sim\ \exists x\, \forall y\, \neg P(x, y)$$« -/
theorem vec_kvantifikatorjev (P : D → E → Prop) :
    (¬ (∀ x, ∃ y, P x y) ↔ ∃ x, ¬ ∃ y, P x y) ∧ ((∃ x, ¬ ∃ y, P x y) ↔ ∃ x, ∀ y, ¬ P x y) := by
  constructor <;> simp

/-- Razlaga 6: zamenjava dveh enakih kvantifikatorjev.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#enaka-kvantifikatorja
besedilo: »Dva enaka kvantifikatorja pa smemo zamenjati: $\forall x\, \forall y \sim \forall y\, \forall x$ in $\exists x\, \exists y \sim \exists y\, \exists x$.« -/
theorem enaka_kvantifikatorja (P : D → E → Prop) :
    ((∀ x, ∀ y, P x y) ↔ ∀ y, ∀ x, P x y) ∧ ((∃ x, ∃ y, P x y) ↔ ∃ y, ∃ x, P x y) := ⟨forall_comm, exists_comm⟩

/-- Razlaga 6 (premisli): na ℕ je ∀x∃y y > x resnična (y = x + 1), ∃y∀x y > x neresnična (pri x = y bi bilo y > y).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#vrstni-red
besedilo: »Prva je resnična: za vsak $x$ vzamemo $y = x + 1$; $y$ je smel biti odvisen od $x$. Druga je neresnična: trdi, da obstaja eno samo naravno število, večje od vseh, tudi od samega sebe ($x = y$ da $y > y$).« -/
theorem vrstni_red : (∀ x : ℕ, x + 1 > x) ∧ (∀ x : ℕ, ∃ y : ℕ, y > x) ∧ (¬ ∃ y : ℕ, ∀ x : ℕ, y > x) ∧
    ∀ y : ℕ, ¬ y > y :=
  ⟨fun x => by omega, fun x => ⟨x + 1, by omega⟩, fun ⟨y, h⟩ => absurd (h y) (by omega), fun y => by omega⟩

/-! ## Primer 1 -/

/-- Primer 1 a): protiprimer x = 4.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-1-a
besedilo: »1. a) Pri $x = 4$ je $4^2 = 16 > 10$. Našli smo protiprimer, zato je izjava neresnična.« -/
theorem primer1_a : (4 : ℕ) ∈ ({1, 2, 3, 4} : Finset ℕ) ∧ 4 ^ 2 = 16 ∧ 16 > 10 ∧
    ¬ ∀ x ∈ ({1, 2, 3, 4} : Finset ℕ), x ^ 2 ≤ 10 := by decide

/-- Primer 1 b): priča x = 2 (računano v ℤ).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-1-b
besedilo: »2. b) Pri $x = 2$ je $2^2 - 5 \cdot 2 + 6 = 0$. Ena priča zadošča, izjava je resnična.« -/
theorem primer1_b : (2 : ℤ) ^ 2 - 5 * 2 + 6 = 0 ∧ ∃ x ∈ ({1, 2, 3, 4} : Finset ℤ), x ^ 2 - 5 * x + 6 = 0 := by decide

/-- Primer 1 c): y = 5 − x, pari (1,4), (2,3), (3,2), (4,1).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-1-c
besedilo: »3. c) Za vsak $x$ poiščemo $y = 5 - x$: pari $(1, 4)$, $(2, 3)$, $(3, 2)$, $(4, 1)$. Vsi $y$ so v $D$, zato je izjava resnična.« -/
theorem primer1_c : ({1, 2, 3, 4} : Finset ℕ).image (fun x => (x, 5 - x)) = {(1, 4), (2, 3), (3, 2), (4, 1)} ∧
    (∀ x ∈ ({1, 2, 3, 4} : Finset ℕ), 5 - x ∈ ({1, 2, 3, 4} : Finset ℕ) ∧ x + (5 - x) = 5) ∧
    ∀ x ∈ ({1, 2, 3, 4} : Finset ℕ), ∃ y ∈ ({1, 2, 3, 4} : Finset ℕ), x + y = 5 := by decide

example := primer1_c.2.2 1 (by decide)

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-1
besedilo: »4. Odgovor: a) neresnična, b) resnična, c) resnična.« -/
theorem primer1 : (¬ ∀ x ∈ ({1, 2, 3, 4} : Finset ℤ), x ^ 2 ≤ 10) ∧
    (∃ x ∈ ({1, 2, 3, 4} : Finset ℤ), x ^ 2 - 5 * x + 6 = 0) ∧
    ∀ x ∈ ({1, 2, 3, 4} : Finset ℤ), ∃ y ∈ ({1, 2, 3, 4} : Finset ℤ), x + y = 5 := by decide

example := primer1.2.2 1 (by decide)

/-! ## Primer 2 -/

/-- Primer 2, korak 2 (O(s, i): študent s je opravil izpit i).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-2-korak-2
besedilo: »2. Negacija gre mimo $\forall s$, ki postane $\exists s$: $\exists s \in S\ \neg\, \exists i \in I\colon O(s, i)$.« -/
theorem primer2_korak2 (S : Set D) (I : Set E) (O : D → E → Prop) :
    ¬ (∀ s ∈ S, ∃ i ∈ I, O s i) ↔ ∃ s ∈ S, ¬ ∃ i ∈ I, O s i := by simp

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-2-korak-3
besedilo: »3. Gre še mimo $\exists i$, ki postane $\forall i$: $\exists s \in S\ \forall i \in I\colon \neg O(s, i)$.« -/
theorem primer2_korak3 (S : Set D) (I : Set E) (O : D → E → Prop) :
    ¬ (∀ s ∈ S, ∃ i ∈ I, O s i) ↔ ∃ s ∈ S, ∀ i ∈ I, ¬ O s i := by simp

/-! ## Primer 3 -/

/-- Primer 3, uporabljeni pravili.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3-pravilo
besedilo: »$\neg\, \forall x\, \forall y\, A \sim \exists x\, \exists y\, \neg A$, $\quad \neg(p \Rightarrow q) \sim p \wedge \neg q$« -/
theorem primer3_pravilo (R : D → E → Prop) (p q : Prop) :
    (¬ (∀ x, ∀ y, R x y) ↔ ∃ x, ∃ y, ¬ R x y) ∧ (¬ (p → q) ↔ p ∧ ¬ q) := by constructor <;> simp

example := (primer3_pravilo (fun x y : ℕ => x < y) True False).2.mpr ⟨trivial, id⟩

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3-korak-1
besedilo: »1. Oba $\forall$ postaneta $\exists$: $\exists x\, \exists y\colon \neg(x < y \Rightarrow f(x) < f(y))$.« -/
theorem primer3_korak1 (f : ℝ → ℝ) :
    ¬ (∀ x, ∀ y, (x < y → f x < f y)) ↔ ∃ x, ∃ y, ¬ (x < y → f x < f y) := by simp only [not_forall]

example := (primer3_korak1 (fun x => -x)).mpr ⟨0, 1, by norm_num⟩

/-- Primer 3, korak 2: ¬(f(x) < f(y)) ∼ f(x) ≥ f(y).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3-korak-2
besedilo: »2. Negacija implikacije: $\exists x\, \exists y\colon (x < y \wedge f(x) \geq f(y))$. Negacija neenakosti $f(x) < f(y)$ je $f(x) \geq f(y)$, ne $f(x) > f(y)$.« -/
theorem primer3_korak2 (f : ℝ → ℝ) :
    ((∃ x, ∃ y, ¬ (x < y → f x < f y)) ↔ ∃ x, ∃ y, (x < y ∧ f x ≥ f y)) ∧ ∀ x y, (¬ f x < f y ↔ f x ≥ f y) := by
  constructor <;> simp

example := (primer3_korak2 (fun x => -x)).1.mpr ⟨0, 1, by norm_num⟩

/-- Primer 3, korak 3: x = −1, y = 0 ustreza.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3-korak-3
besedilo: »3. Za $f(x) = x^2$ iščemo $x < y$ z $f(x) \geq f(y)$. Vzamemo $x = -1$, $y = 0$.« -/
theorem primer3_korak3 : (-1 : ℝ) < 0 ∧ (-1 : ℝ) ^ 2 ≥ 0 ^ 2 := by norm_num

/-- Primer 3, korak 4.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3-korak-4
besedilo: »4. Preverimo: $-1 < 0$ in $f(-1) = 1 \geq 0 = f(0)$.« -/
theorem primer3_korak4 : (-1 : ℝ) < 0 ∧ (-1 : ℝ) ^ 2 = 1 ∧ (1 : ℝ) ≥ 0 ∧ (0 : ℝ) = 0 ^ 2 := by norm_num

/-- Primer 3: f ni strogo naraščajoča natanko tedaj, ko obstajata x < y z f(x) ≥ f(y); za x² je priča (−1, 0).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-3
besedilo: »5. Odgovor: $f$ ni strogo naraščajoča, če obstajata $x < y$ z $f(x) \geq f(y)$; za $x^2$ je priča par $x = -1$, $y = 0$.« -/
theorem primer3 (f : ℝ → ℝ) : (¬ StrictMono f ↔ ∃ x y, x < y ∧ f x ≥ f y) ∧
    ((-1 : ℝ) < 0 ∧ (-1 : ℝ) ^ 2 ≥ 0 ^ 2) ∧ ¬ StrictMono (fun x : ℝ => x ^ 2) := by
  refine ⟨by simp [StrictMono], by norm_num, fun h => ?_⟩
  have h1 := h (show (-1 : ℝ) < 0 by norm_num)
  norm_num at h1

/-! ## Primer 4 -/

/-- Primer 4: negacija predikata.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-4-pravilo
besedilo: »na koncu zanikaj predikat: $\neg(n \leq M) \sim n > M$« -/
theorem primer4_pravilo (n : ℕ) (M : ℝ) : ¬ ((n : ℝ) ≤ M) ↔ (n : ℝ) > M := not_le

/-- Primer 4 (ℕ od 1): negacija omejenosti, za M = 1000,5 ustreza 1001, v splošnem max(1, ⌊M⌋ + 1); ℕ ni navzgor omejena.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#primer-4
besedilo: »Negacija: $\forall M \in \mathbb{R}\ \exists n \in \mathbb{N}\colon n > M$. Ta je resnična: za $M = 1000{,}5$ vzamemo $n = 1001$, v splošnem neko naravno število, večje od $M$ (npr. $n = \max(1, \lfloor M \rfloor + 1)$). Množica $\mathbb{N}$ torej ni navzgor omejena.« -/
theorem primer4 :
    (¬ (∃ M : ℝ, ∀ n : ℕ, 1 ≤ n → (n : ℝ) ≤ M) ↔ ∀ M : ℝ, ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > M) ∧
    ((1001 : ℕ) : ℝ) > 1000.5 ∧ (∀ M : ℝ, 1 ≤ max 1 (⌊M⌋ + 1) ∧ ((max 1 (⌊M⌋ + 1) : ℤ) : ℝ) > M) ∧
    ¬ ∃ M : ℝ, ∀ n : ℕ, 1 ≤ n → (n : ℝ) ≤ M := by
  refine ⟨by simp, by norm_num, fun M => ⟨le_max_left _ _, ?_⟩, ?_⟩
  · have h1 : M < ⌊M⌋ + 1 := Int.lt_floor_add_one M
    have h2 : ((⌊M⌋ + 1 : ℤ) : ℝ) ≤ ((max 1 (⌊M⌋ + 1) : ℤ) : ℝ) := by exact_mod_cast le_max_right _ _
    push_cast at h2 ⊢
    linarith
  · rintro ⟨M, h⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have h1 := h (n + 1) (by omega)
    push_cast at h1
    linarith

example := primer4.1.mp primer4.2.2.2

/-! ## Pogoste napake -/

/-- Pogoste napake: negacija od »vsi« je »ne vsi«.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#napaka-vsi
besedilo: »Pravilno: $\neg\, \forall x\, P(x) \sim \exists x\, \neg P(x)$.« -/
theorem napaka_vsi : ¬ (∀ x, P x) ↔ ∃ x, ¬ P x := not_forall

/-- Pogoste napake: negacija od ∀x ∈ ℝ: x² ≥ 0 je ∃x ∈ ℝ: x² < 0.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#napaka-domena
besedilo: »Pravilno: $\exists x \in \mathbb{R}\colon x^2 < 0$.« -/
theorem napaka_domena : ¬ (∀ x : ℝ, x ^ 2 ≥ 0) ↔ ∃ x : ℝ, x ^ 2 < 0 := by simp only [not_forall, not_le, ge_iff_le]

/-- Pogoste napake: pravilna negacija je ∃x (P ∧ ¬Q); ∃x (P ⇒ ¬Q) ni enakovredna (npr. P povsod neresničen na ℕ).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#napaka-implikacija
besedilo: »Napačno: $\neg\, \forall x\,(P \Rightarrow Q) \sim \exists x\,(P \Rightarrow \neg Q)$. Implikacija je neresnična le pri $P = 1$, $Q = 0$. Pravilno: $\exists x\,(P(x) \wedge \neg Q(x))$.« -/
theorem napaka_implikacija : (¬ (∀ x, (P x → Q x)) ↔ ∃ x, (P x ∧ ¬ Q x)) ∧
    ¬ ∀ P Q : ℕ → Prop, (¬ (∀ x, (P x → Q x)) ↔ ∃ x, (P x → ¬ Q x)) := by
  refine ⟨by simp, fun h => ?_⟩
  exact (h (fun _ => False) (fun _ => False)).mpr ⟨0, False.elim⟩ fun _ => id

example := (napaka_implikacija (fun x : ℕ => 0 ≤ x) (fun x => x = 0)).1.mpr ⟨1, by simp⟩

/-- Pogoste napake: ∃x (praštevilo ⇒ sodo) velja že pri x = 4 in bi veljalo, tudi če sodih praštevil ne bi bilo (S brez praštevil in z 4 zunaj praštevil); pravilno je ∃x (praštevilo ∧ sodo).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#napaka-obstaja
besedilo: »To je resnično že pri $x = 4$, ker je premisa neresnična; veljalo bi tudi, če sodega praštevila sploh ne bi bilo. Pravilno: $\exists x\,(x \text{ praštevilo} \wedge x \text{ sodo})$.« -/
theorem napaka_obstaja : ¬ Nat.Prime 4 ∧ (Nat.Prime 4 → Even 4) ∧
    (∀ S : ℕ → Prop, (¬ ∃ x : ℕ, x.Prime ∧ S x) → ∃ x : ℕ, (x.Prime → S x)) ∧ ∃ x : ℕ, x.Prime ∧ Even x :=
  ⟨by norm_num, fun _ => by decide, fun _ _ => ⟨4, fun h => absurd h (by norm_num)⟩, 2, by norm_num, by decide⟩

example := napaka_obstaja.2.2.1 (fun _ => False) (by simp)

/-! ## Povzetek in Za izpit -/

/-- Povzetek: omejena kvantifikatorja.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#povzetek-omejeni
besedilo: »$\forall x \in A\colon P(x) \sim \forall x\,(x \in A \Rightarrow P(x))$; $\exists x \in A\colon P(x) \sim \exists x\,(x \in A \wedge P(x))$.« -/
theorem povzetek_omejeni : ((∀ x ∈ A, P x) ↔ ∀ x, (x ∈ A → P x)) ∧ ((∃ x ∈ A, P x) ↔ ∃ x, (x ∈ A ∧ P x)) :=
  ⟨Iff.rfl, Iff.rfl⟩

example := (povzetek_omejeni (fun x : ℕ => 0 ≤ x) {1}).1.mp (fun _ _ => Nat.zero_le _) 1 rfl

/-- Povzetek: negacija kvantifikatorjev, omejenih kvantifikatorjev (ista domena) in implikacije.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#povzetek-negacija
besedilo: »Negacija: $\neg\, \forall x\, P \sim \exists x\, \neg P$, $\neg\, \exists x\, P \sim \forall x\, \neg P$; domena se ne spremeni; $\neg\, \forall x\,(P \Rightarrow Q) \sim \exists x\,(P \wedge \neg Q)$.« -/
theorem povzetek_negacija : (¬ (∀ x, P x) ↔ ∃ x, ¬ P x) ∧ (¬ (∃ x, P x) ↔ ∀ x, ¬ P x) ∧
    (¬ (∀ x ∈ A, P x) ↔ ∃ x ∈ A, ¬ P x) ∧ (¬ (∃ x ∈ A, P x) ↔ ∀ x ∈ A, ¬ P x) ∧
    (¬ (∀ x, (P x → Q x)) ↔ ∃ x, (P x ∧ ¬ Q x)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp

example := (povzetek_negacija (fun x : ℕ => 0 ≤ x) (fun x => x = 0) {1}).2.2.2.2.mpr ⟨1, by simp⟩

/-- Za izpit: pri A = ∅ je ∀ resnična in ∃ neresnična.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#izpit-prazna
besedilo: »in kaj velja pri $A = \emptyset$;« -/
theorem izpit_prazna : (∀ x ∈ (∅ : Set D), P x) ∧ ¬ ∃ x ∈ (∅ : Set D), P x := by simp

example := (izpit_prazna (fun x : ℕ => x < 4)).1

/-- Za izpit: pravili za negacijo; na končni domeni {a, b, c} sta to De Morganova zakona.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#izpit-negacija
besedilo: »pravili za negacijo, $\neg\, \forall x\, P \sim \exists x\, \neg P$ in $\neg\, \exists x\, P \sim \forall x\, \neg P$, z utemeljitvijo na končni domeni (De Morgan)« -/
theorem izpit_negacija (a b c : D) : (¬ (∀ x, P x) ↔ ∃ x, ¬ P x) ∧ (¬ (∃ x, P x) ↔ ∀ x, ¬ P x) ∧
    (¬ (P a ∧ P b ∧ P c) ↔ ¬ P a ∨ ¬ P b ∨ ¬ P c) ∧ (¬ (P a ∨ P b ∨ P c) ↔ ¬ P a ∧ ¬ P b ∧ ¬ P c) := by
  refine ⟨not_forall, not_exists, by tauto, by tauto⟩

/-- Za izpit: ∃y∀x P ⊨ ∀x∃y P, obrat ne (y > x na ℕ).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#izpit-vrstni-red
besedilo: »$\exists y\, \forall x\, P \models \forall x\, \exists y\, P$, obrat ne velja (protiprimer $y > x$ na $\mathbb{N}$);« -/
theorem izpit_vrstni_red (P : D → E → Prop) : ((∃ y, ∀ x, P x y) → ∀ x, ∃ y, P x y) ∧
    ¬ ((∀ x : ℕ, ∃ y : ℕ, y > x) → ∃ y : ℕ, ∀ x : ℕ, y > x) :=
  ⟨fun ⟨b, h⟩ a => ⟨b, h a⟩, fun h => vrstni_red.2.2.1 (h vrstni_red.2.1)⟩

example := (izpit_vrstni_red (fun x y : ℕ => y ≤ x)).1 ⟨0, fun _ => Nat.zero_le _⟩

/-! ## Naloga 1 -/

/-- Enakomerna zveznost iz lekcije. -/
def EnZvezna (f : ℝ → ℝ) : Prop := ∀ ε > 0, ∃ δ > 0, ∀ x, ∀ y, (|x - y| < δ → |f x - f y| < ε)

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-1
besedilo: »1. Kvantifikatorje obrnemo v istem vrstnem redu, domeni $\varepsilon > 0$ in $\delta > 0$ ostaneta: $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon \neg(\dots)$.« -/
theorem naloga1_korak1 (f : ℝ → ℝ) :
    ¬ EnZvezna f ↔ ∃ ε > 0, ∀ δ > 0, ∃ x, ∃ y, ¬ (|x - y| < δ → |f x - f y| < ε) := by
  simp only [EnZvezna, not_forall, not_exists, not_and, exists_prop]

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-2
besedilo: »2. Zanikamo implikacijo, $\neg(p \Rightarrow q) \sim p \wedge \neg q$: $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon \big(|x - y| < \delta \wedge |f(x) - f(y)| \geq \varepsilon\big)$.« -/
theorem naloga1_korak2 (f : ℝ → ℝ) :
    ¬ EnZvezna f ↔ ∃ ε > 0, ∀ δ > 0, ∃ x, ∃ y, (|x - y| < δ ∧ |f x - f y| ≥ ε) := by
  simp only [naloga1_korak1, Classical.not_imp, not_lt, ge_iff_le]

/-- Naloga 1, koraka 4 in 5: x = 1/δ, y = 1/δ + δ/2.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-5
besedilo: »5. Prvi pogoj: $|x - y| = \frac{\delta}{2} < \delta$.« -/
theorem naloga1_korak5 (δ : ℝ) (hδ : δ > 0) : |1 / δ - (1 / δ + δ / 2)| = δ / 2 ∧ δ / 2 < δ := by
  refine ⟨?_, by linarith⟩
  rw [show 1 / δ - (1 / δ + δ / 2) = -(δ / 2) by ring, abs_neg, abs_of_pos (by linarith)]

example := naloga1_korak5 0.1 (by norm_num)

/-- Naloga 1, korak 6 (x = 1/δ, y = 1/δ + δ/2).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-6
besedilo: »6. Drugi pogoj: $|f(x) - f(y)| = y^2 - x^2 = (y - x)(y + x) = \frac{\delta}{2}\left(\frac{2}{\delta} + \frac{\delta}{2}\right) = 1 + \frac{\delta^2}{4} \geq 1 = \varepsilon$.« -/
theorem naloga1_korak6 (δ x y : ℝ) (hδ : δ > 0) (hx : x = 1 / δ) (hy : y = 1 / δ + δ / 2) :
    |x ^ 2 - y ^ 2| = y ^ 2 - x ^ 2 ∧ y ^ 2 - x ^ 2 = (y - x) * (y + x) ∧
    (y - x) * (y + x) = δ / 2 * (2 / δ + δ / 2) ∧ δ / 2 * (2 / δ + δ / 2) = 1 + δ ^ 2 / 4 ∧ 1 + δ ^ 2 / 4 ≥ 1 := by
  have h3 : (y - x) * (y + x) = δ / 2 * (2 / δ + δ / 2) := by rw [hx, hy]; ring
  have h4 : δ / 2 * (2 / δ + δ / 2) = 1 + δ ^ 2 / 4 := by field_simp; ring
  have h5 : 1 + δ ^ 2 / 4 ≥ 1 := by nlinarith [sq_nonneg δ]
  have h2 : y ^ 2 - x ^ 2 = (y - x) * (y + x) := by ring
  refine ⟨?_, h2, h3, h4, h5⟩
  rw [abs_sub_comm, abs_of_nonneg (by linarith)]

example := naloga1_korak6 0.1 _ _ (by norm_num) rfl rfl

/-- Naloga 1, korak 7 (c).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-7
besedilo: »7. Številke pri $\delta = 0{,}1$: $x = 10$, $y = 10{,}05$, $|x - y| = 0{,}05 < 0{,}1$ in $y^2 - x^2 = 101{,}0025 - 100 = 1{,}0025 \geq 1$.« -/
theorem naloga1_korak7 : (1 : ℝ) / 0.1 = 10 ∧ (1 : ℝ) / 0.1 + 0.1 / 2 = 10.05 ∧ |(10 : ℝ) - 10.05| = 0.05 ∧
    (0.05 : ℝ) < 0.1 ∧ (10.05 : ℝ) ^ 2 - 10 ^ 2 = 101.0025 - 100 ∧ (101.0025 : ℝ) - 100 = 1.0025 ∧ (1.0025 : ℝ) ≥ 1 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [abs_of_neg (by norm_num)]; norm_num

/-- Naloga 1, korak 4: za vsak δ > 0 izbrana x = 1/δ in y = 1/δ + δ/2 ustrezata pri ε = 1.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1-korak-4
besedilo: »4. Izberemo $\varepsilon = 1$. Za dani $\delta > 0$ vzamemo $x = \frac{1}{\delta}$ in $y = \frac{1}{\delta} + \frac{\delta}{2}$.« -/
theorem naloga1_korak4 (δ : ℝ) (hδ : δ > 0) :
    |1 / δ - (1 / δ + δ / 2)| < δ ∧ |(1 / δ) ^ 2 - (1 / δ + δ / 2) ^ 2| ≥ 1 := by
  have h5 := naloga1_korak5 δ hδ
  have h6 := naloga1_korak6 δ _ _ hδ rfl rfl
  refine ⟨by rw [h5.1]; exact h5.2, ?_⟩
  rw [h6.1, h6.2.1, h6.2.2.1, h6.2.2.2.1]
  exact h6.2.2.2.2

example := naloga1_korak4 0.1 (by norm_num)

/-- Naloga 1, odgovor: negacija in priče ε = 1, x = 1/δ, y = 1/δ + δ/2; x² ni enakomerno zvezna.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-1
besedilo: »8. Odgovor: negacija je $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon (|x - y| < \delta \wedge |f(x) - f(y)| \geq \varepsilon)$. Resnična je z $\varepsilon = 1$, $x = \frac{1}{\delta}$, $y = \frac{1}{\delta} + \frac{\delta}{2}$, zato $x^2$ ni enakomerno zvezna na $\mathbb{R}$.« -/
theorem naloga1 (f : ℝ → ℝ) :
    (¬ EnZvezna f ↔ ∃ ε > 0, ∀ δ > 0, ∃ x, ∃ y, (|x - y| < δ ∧ |f x - f y| ≥ ε)) ∧
    (∀ δ : ℝ, δ > 0 → |1 / δ - (1 / δ + δ / 2)| < δ ∧ |(1 / δ) ^ 2 - (1 / δ + δ / 2) ^ 2| ≥ 1) ∧
    ¬ EnZvezna (fun x => x ^ 2) := by
  have h : ∀ δ : ℝ, δ > 0 → |1 / δ - (1 / δ + δ / 2)| < δ ∧ |(1 / δ) ^ 2 - (1 / δ + δ / 2) ^ 2| ≥ 1 :=
    naloga1_korak4
  exact ⟨naloga1_korak2 f, h, (naloga1_korak2 _).mpr ⟨1, one_pos, fun δ hδ => ⟨_, _, h δ hδ⟩⟩⟩

example := (naloga1 (fun x => x)).2.1 0.1 (by norm_num)

/-! ## Naloga 2 -/

/-- Domena D = {1, 2, 3, 4, 6, 12}. -/
abbrev D12 : Finset ℕ := {1, 2, 3, 4, 6, 12}

/-- Naloga 2 a).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-2-a
besedilo: »1. a) Resnična. Priča je $x = 1$, ki deli vsako število iz $D$. Tu mora en sam $x$ ustrezati vsem $y$.« -/
theorem naloga2_a : (1 ∈ D12 ∧ ∀ y ∈ D12, 1 ∣ y) ∧ ∃ x ∈ D12, ∀ y ∈ D12, x ∣ y := by decide

example := naloga2_a.1.2 6 (by decide)

/-- Naloga 2 b): negacija, priča (4, 6), ustrezata tudi (2, 3) in (3, 4).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-2-b
besedilo: »2. b) Neresnična. Negacija: $\exists x\, \exists y\colon (x \nmid y \wedge y \nmid x)$; disjunkcija je po De Morganu postala konjunkcija. Priča: $x = 4$, $y = 6$, ker $4 \nmid 6$ in $6 \nmid 4$ (ustrezata tudi para $2, 3$ in $3, 4$).« -/
theorem naloga2_b : (¬ (∀ x ∈ D12, ∀ y ∈ D12, (x ∣ y ∨ y ∣ x)) ↔ ∃ x ∈ D12, ∃ y ∈ D12, (¬ x ∣ y ∧ ¬ y ∣ x)) ∧
    (¬ 4 ∣ 6 ∧ ¬ 6 ∣ 4) ∧ (¬ 2 ∣ 3 ∧ ¬ 3 ∣ 2) ∧ (¬ 3 ∣ 4 ∧ ¬ 4 ∣ 3) ∧ ¬ ∀ x ∈ D12, ∀ y ∈ D12, (x ∣ y ∨ y ∣ x) := by decide

/-- Naloga 2 c).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-2-c
besedilo: »3. c) Resnična. Za vsak $x$ vzamemo $y = \frac{12}{x}$: pari $(1, 12)$, $(2, 6)$, $(3, 4)$, $(4, 3)$, $(6, 2)$, $(12, 1)$. Vsak $y$ je v $D$« -/
theorem naloga2_c : D12.image (fun x => (x, 12 / x)) = {(1, 12), (2, 6), (3, 4), (4, 3), (6, 2), (12, 1)} ∧
    (∀ x ∈ D12, 12 / x ∈ D12 ∧ x * (12 / x) = 12) ∧ ∀ x ∈ D12, ∃ y ∈ D12, x * y = 12 := by decide

example := naloga2_c.2.2 6 (by decide)

/-- Naloga 2 d): negacija, priča x = 12.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-2-d
besedilo: »4. d) Neresnična. Negacija: $\exists x\, \forall y\colon (y = x \vee x \nmid y)$. Priča je $x = 12$: edini večkratnik števila $12$ v $D$ je $12$ sam, zato za vsak $y \in D$ velja $y = 12$ ali $12 \nmid y$.« -/
theorem naloga2_d : (¬ (∀ x ∈ D12, ∃ y ∈ D12, (y ≠ x ∧ x ∣ y)) ↔ ∃ x ∈ D12, ∀ y ∈ D12, (y = x ∨ ¬ x ∣ y)) ∧
    D12.filter (12 ∣ ·) = {12} ∧ (∀ y ∈ D12, (y = 12 ∨ ¬ 12 ∣ y)) ∧
    ¬ ∀ x ∈ D12, ∃ y ∈ D12, (y ≠ x ∧ x ∣ y) := by decide

example := naloga2_d.2.2.1 6 (by decide)

/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-2
besedilo: »5. Odgovor: a) resnična, b) neresnična (protiprimer $4$ in $6$), c) resnična, d) neresnična (protiprimer $x = 12$).« -/
theorem naloga2 : (∃ x ∈ D12, ∀ y ∈ D12, x ∣ y) ∧
    (¬ (∀ x ∈ D12, ∀ y ∈ D12, (x ∣ y ∨ y ∣ x)) ∧ ¬ 4 ∣ 6 ∧ ¬ 6 ∣ 4) ∧ (∀ x ∈ D12, ∃ y ∈ D12, x * y = 12) ∧
    ¬ (∀ x ∈ D12, ∃ y ∈ D12, (y ≠ x ∧ x ∣ y)) ∧ ¬ ∃ y ∈ D12, (y ≠ 12 ∧ 12 ∣ y) := by decide

example := naloga2.2.2.1 6 (by decide)

/-! ## Naloga 3 -/

/-- Naloga 3 (a): priča b za ∃y∀x je priča za vsak a.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-3-a
besedilo: »Ker je bila struktura poljubna, velja $\exists y\, \forall x\, P \models \forall x\, \exists y\, P$.« -/
theorem naloga3_a (P : D → E → Prop) (h : ∃ y, ∀ x, P x y) : ∀ x, ∃ y, P x y := (izpit_vrstni_red P).1 h

example := naloga3_a (fun x y : ℕ => y ≤ x) ⟨0, fun _ => Nat.zero_le _⟩

/-- Naloga 3 (b): na ℕ je ∀x∃y y > x resnična (y = x + 1), ∃y∀x y > x neresnična.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-3-b
besedilo: »3. (b) Ne velja. Struktura: domena $\mathbb{N}$, $P(x, y)$: »$y > x$«. Izjava $\forall x\, \exists y\colon y > x$ je resnična ($y = x + 1$). Izjava $\exists y\, \forall x\colon y > x$ je neresnična, ker bi pri $x = y$ veljalo $y > y$.« -/
theorem naloga3_b : (∀ x : ℕ, x + 1 > x) ∧ (∀ x : ℕ, ∃ y : ℕ, y > x) ∧ (¬ ∃ y : ℕ, ∀ x : ℕ, y > x) ∧
    ∀ y : ℕ, ¬ y > y := vrstni_red

/-- Naloga 3 (c), smer, ki drži.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-3-c-smer
besedilo: »Smer $\forall x\, P \vee \forall x\, Q \models \forall x\,(P \vee Q)$ drži: če $P$ velja za vse $x$ (ali $Q$ za vse $x$), velja za vsak $x$ tudi $P(x) \vee Q(x)$.« -/
theorem naloga3_c_smer (h : (∀ x, P x) ∨ ∀ x, Q x) : ∀ x, (P x ∨ Q x) :=
  fun x => h.elim (fun h => Or.inl (h x)) (fun h => Or.inr (h x))

example := naloga3_c_smer (fun x : ℕ => 0 ≤ x) (fun x => x = 0) (Or.inl fun _ => Nat.zero_le _)

/-- Naloga 3 (c), protiprimer: P(x) »x je sod«, Q(x) »x je lih« na ℕ.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-3-c-protiprimer
besedilo: »Leva stran je resnična, ker je vsako naravno število sodo ali liho. Desna je neresnična: ni vsako število sodo (protiprimer $1$) in ni vsako liho (protiprimer $2$).« -/
theorem naloga3_c_protiprimer : (∀ x : ℕ, (Even x ∨ Odd x)) ∧ ¬ Even 1 ∧ ¬ Odd 2 ∧
    ¬ ((∀ x : ℕ, Even x) ∨ ∀ x : ℕ, Odd x) :=
  ⟨Nat.even_or_odd, by decide, by decide, fun h => h.elim (fun h => absurd (h 1) (by decide)) fun h => absurd (h 2) (by decide)⟩

/-- Naloga 3, odgovor: (a) velja, (b) in (c) ne, z ∧ enakovrednost velja.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#naloga-3
besedilo: »6. Odgovor: (a) velja, (b) ne velja (protiprimer $y > x$ na $\mathbb{N}$), (c) ne velja, drži le posledica z desne na levo. Z $\wedge$ namesto $\vee$ bi enakovrednost v (c) veljala.« -/
theorem naloga3 (R : D → E → Prop) : ((∃ y, ∀ x, R x y) → ∀ x, ∃ y, R x y) ∧
    ¬ ((∀ x : ℕ, ∃ y : ℕ, y > x) → ∃ y : ℕ, ∀ x : ℕ, y > x) ∧
    (((∀ x, P x) ∨ ∀ x, Q x) → ∀ x, (P x ∨ Q x)) ∧
    ¬ ((∀ x : ℕ, (Even x ∨ Odd x)) → ((∀ x : ℕ, Even x) ∨ ∀ x : ℕ, Odd x)) ∧
    ((∀ x, (P x ∧ Q x)) ↔ (∀ x, P x) ∧ ∀ x, Q x) :=
  ⟨(izpit_vrstni_red R).1, (izpit_vrstni_red R).2, naloga3_c_smer P Q,
    fun h => naloga3_c_protiprimer.2.2.2 (h naloga3_c_protiprimer.1), forall_and⟩

example := (naloga3 (fun x : ℕ => 0 ≤ x) (fun x => x = 0) (fun x y : ℕ => y ≤ x)).1 ⟨0, fun _ => Nat.zero_le _⟩

/-! ## Uporaba v stroki in recept -/

/-- Zveznost v točki (Mathlib `ContinuousAt`) je natanko ta izjava.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#zveznost
besedilo: »Zveznost v točki $a$ je $\forall \varepsilon > 0\ \exists \delta > 0\ \forall x\colon (|x - a| < \delta \Rightarrow |f(x) - f(a)| < \varepsilon)$« -/
theorem zveznost (f : ℝ → ℝ) (a : ℝ) :
    ContinuousAt f a ↔ ∀ ε > 0, ∃ δ > 0, ∀ x, (|x - a| < δ → |f x - f a| < ε) := by
  simp only [Metric.continuousAt_iff, Real.dist_eq, gt_iff_lt]

example := (zveznost (fun x => x) 0).mp continuousAt_id 1 one_pos

/-- Urejenost tabele: [2,5,5,9] ustreza, [2,7,5] ne (i = 1, j = 2, 7 > 5); negacija je ∃i∃j (i < j ∧ a[i] > a[j]).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#urejena-tabela
besedilo: »Tabela $[2, 5, 5, 9]$ ji ustreza. Za $[2, 7, 5]$ orodje za preverjanje vrne protiprimer $i = 1$, $j = 2$ (ker $7 > 5$), torej pričo za negacijo $\exists i\, \exists j\colon (0 \le i < j < n \wedge a[i] > a[j])$.« -/
theorem urejena_tabela (n : ℕ) (a : Fin n → ℤ) :
    (∀ i j : Fin 4, (i < j → ![(2 : ℤ), 5, 5, 9] i ≤ ![(2 : ℤ), 5, 5, 9] j)) ∧
    ((1 : Fin 3) < 2 ∧ ![(2 : ℤ), 7, 5] 1 = 7 ∧ ![(2 : ℤ), 7, 5] 2 = 5 ∧ (7 : ℤ) > 5) ∧
    (¬ (∀ i j, (i < j → a i ≤ a j)) ↔ ∃ i, ∃ j, (i < j ∧ a i > a j)) := by
  refine ⟨by decide, by decide, by simp⟩

example := (urejena_tabela 4 ![2, 5, 5, 9]).1 0 1 (by decide)

/-- SQL: dvojna negacija nadomesti univerzalni kvantifikator.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#sql
besedilo: »$\forall i\, O(s, i) \sim \neg\, \exists i\, \neg O(s, i)$: študenti, za katere ne obstaja izpit, ki ga niso opravili.« -/
theorem sql (O : D → E → Prop) (s : D) : (∀ i, O s i) ↔ ¬ ∃ i, ¬ O s i := by simp

/-- Recept, korak 1: negacija z obrnjenimi kvantifikatorji (predikat še z ¬).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#recept-1
besedilo: »1. Kvantifikatorje prepiši v istem vrstnem redu in vsakega obrni: $\exists \varepsilon > 0\ \forall N \in \mathbb{N}\ \exists n \geq N$.« -/
theorem recept_1 (a : ℕ → ℝ) :
    ¬ (∀ ε > 0, ∃ N, ∀ n ≥ N, |a n| < ε) ↔ ∃ ε > 0, ∀ N, ∃ n ≥ N, ¬ |a n| < ε := by
  simp only [not_forall, not_exists, exists_prop]

/-- Recept, korak 3.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#recept-3
besedilo: »3. Zanikaj predikat na koncu: $\neg(|a_n| < \varepsilon) \sim |a_n| \geq \varepsilon$.« -/
theorem recept_3 (a : ℕ → ℝ) (n : ℕ) (ε : ℝ) : ¬ (|a n| < ε) ↔ |a n| ≥ ε := not_lt

/-- Recept, korak 4: negacija konvergence proti 0.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#recept-4
besedilo: »4. Rezultat: $\exists \varepsilon > 0\ \forall N \in \mathbb{N}\ \exists n \geq N\colon |a_n| \geq \varepsilon$.« -/
theorem recept_4 (a : ℕ → ℝ) :
    ¬ (∀ ε > 0, ∃ N, ∀ n ≥ N, |a n| < ε) ↔ ∃ ε > 0, ∀ N, ∃ n ≥ N, |a n| ≥ ε := by
  simp only [recept_1, recept_3]

/-- Recept, korak 5: |(−1)ᴺ| = 1 ≥ 1/2, zato (−1)ⁿ ne konvergira proti 0.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#recept-5
besedilo: »5. Preveri s številkami. Za $a_n = (-1)^n$ vzemi $\varepsilon = \frac12$. Za vsak $N$ je $n = N$ ustrezen, ker je $|a_N| = 1 \geq \frac12$. Negacija drži, zato zaporedje ne gre proti $0$.« -/
theorem recept_5 : (∀ N : ℕ, |(-1 : ℝ) ^ N| = 1) ∧ (1 : ℝ) ≥ 1 / 2 ∧
    ¬ ∀ ε > 0, ∃ N, ∀ n ≥ N, |(-1 : ℝ) ^ n| < ε := by
  have h : ∀ N : ℕ, |(-1 : ℝ) ^ N| = 1 := fun N => by simp
  refine ⟨h, by norm_num, (recept_4 _).mpr ⟨1 / 2, by norm_num, fun N => ⟨N, le_rfl, ?_⟩⟩⟩
  rw [h]; norm_num

/-! ## Bolj natančno -/

/-- ∀ z ∧ in ∃ z ∨.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#in-ali
besedilo: »$\forall x\,(P \wedge Q) \sim \forall x\, P \wedge \forall x\, Q$ in $\exists x\,(P \vee Q) \sim \exists x\, P \vee \exists x\, Q$.« -/
theorem in_ali : ((∀ x, (P x ∧ Q x)) ↔ (∀ x, P x) ∧ ∀ x, Q x) ∧ ((∃ x, (P x ∨ Q x)) ↔ (∃ x, P x) ∨ ∃ x, Q x) :=
  ⟨forall_and, exists_or⟩

/-- ∀ z ∨: le ena smer; na ℕ protiprimer sodo/liho.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#vsak-ali
besedilo: »Velja $\forall x\, P \vee \forall x\, Q \models \forall x\,(P \vee Q)$, obrat ne: na $\mathbb{N}$ je vsako število sodo ali liho, ni pa vsako sodo in ni vsako liho.« -/
theorem vsak_ali : (((∀ x, P x) ∨ ∀ x, Q x) → ∀ x, (P x ∨ Q x)) ∧ (∀ x : ℕ, (Even x ∨ Odd x)) ∧
    (¬ ∀ x : ℕ, Even x) ∧ ¬ ∀ x : ℕ, Odd x :=
  ⟨naloga3_c_smer P Q, Nat.even_or_odd, fun h => absurd (h 1) (by decide), fun h => absurd (h 2) (by decide)⟩

example := (vsak_ali (fun x : ℕ => 0 ≤ x) (fun x => x = 0)).1 (Or.inl fun _ => Nat.zero_le _)

/-- ∃ z ∧: le ena smer; sodo in liho število obstajata, sodo in liho hkrati ne.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#obstaja-in
besedilo: »Velja $\exists x\,(P \wedge Q) \models \exists x\, P \wedge \exists x\, Q$, obrat ne (obstaja sodo in obstaja liho število, ni pa števila, ki bi bilo oboje).« -/
theorem obstaja_in : ((∃ x, (P x ∧ Q x)) → (∃ x, P x) ∧ ∃ x, Q x) ∧
    (∃ x : ℕ, Even x) ∧ (∃ x : ℕ, Odd x) ∧ ¬ ∃ x : ℕ, (Even x ∧ Odd x) :=
  ⟨fun ⟨x, h⟩ => ⟨⟨x, h.1⟩, x, h.2⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, fun ⟨_, h⟩ => Nat.not_even_iff_odd.mpr h.2 h.1⟩

example := (obstaja_in (fun x : ℕ => 0 ≤ x) (fun x => x = 0)).1 ⟨0, by simp⟩

/-- ∃y∀x ⊨ ∀x∃y, obrat ne (y > x na ℕ).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#obstaja-vsak
besedilo: »$\exists y\, \forall x\, P(x, y) \models \forall x\, \exists y\, P(x, y)$, obrat ne.« -/
theorem obstaja_vsak (P : D → E → Prop) : ((∃ y, ∀ x, P x y) → ∀ x, ∃ y, P x y) ∧
    ¬ ∀ R : ℕ → ℕ → Prop, ((∀ x, ∃ y, R x y) → ∃ y, ∀ x, R x y) :=
  ⟨(izpit_vrstni_red P).1, fun h => (izpit_vrstni_red P).2 (h fun x y => y > x)⟩

example := (obstaja_vsak (fun x y : ℕ => y ≤ x)).1 ⟨0, fun _ => Nat.zero_le _⟩

/-- Če x ne nastopa v B: ∀x (A(x) ⇒ B) ∼ (∃x A(x)) ⇒ B.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#ni-prosta
besedilo: »Če $x$ ni prosta v $B$: $\forall x\,(A \Rightarrow B) \sim \exists x\, A \Rightarrow B$.« -/
theorem ni_prosta (B : Prop) : (∀ x, (P x → B)) ↔ ((∃ x, P x) → B) := by simp

example := (ni_prosta (fun x : ℕ => x < 0) False).mp (fun _ h => absurd h (Nat.not_lt_zero _))

/-- Enolični obstoj in njegova negacija.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#enolicni-obstoj
besedilo: »**Enolični obstoj.** $\exists! x\, P(x)$ (»obstaja natanko en«) je okrajšava za $\exists x\,\big(P(x) \wedge \forall y\,(P(y) \Rightarrow y = x)\big)$. Njena negacija: $\forall x\,\big(\neg P(x) \vee \exists y\,(P(y) \wedge y \neq x)\big)$« -/
theorem enolicni_obstoj : ((∃! x, P x) ↔ ∃ x, (P x ∧ ∀ y, (P y → y = x))) ∧
    (¬ (∃! x, P x) ↔ ∀ x, (¬ P x ∨ ∃ y, (P y ∧ y ≠ x))) := by
  refine ⟨Iff.rfl, ?_⟩
  simp only [ExistsUnique, not_exists, not_and_or, not_forall, exists_prop, ne_eq]

example := (enolicni_obstoj (fun x : ℕ => x = 0)).1.mpr ⟨0, rfl, fun _ h => h⟩

/-- Prazna domena: ∀ resnična, ∃ neresnična.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#prazna-domena
besedilo: »Če je $A = \emptyset$, je $\forall x \in A\colon P(x)$ vedno resnična (implikacija z neresnično premiso), $\exists x \in A\colon P(x)$ pa vedno neresnična.« -/
theorem prazna_domena : (∀ x ∈ (∅ : Set D), P x) ∧ ¬ ∃ x ∈ (∅ : Set D), P x := by simp

example := (prazna_domena (fun x : ℕ => x < 4)).1

/-! ## Preveri se -/

/-- Kviz: ¬(x² > 0) ∼ x² ≤ 0, ne x² < 0 (pri x = 0 je x² = 0).
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-negacija-kvadrata
besedilo: »Negacija od $x^2 > 0$ je $x^2 \leq 0$; enakost ne sme izpasti.« -/
theorem kviz_negacija_kvadrata : (∀ x : ℝ, (¬ x ^ 2 > 0 ↔ x ^ 2 ≤ 0)) ∧ ¬ (0 : ℝ) ^ 2 > 0 ∧ ¬ (0 : ℝ) ^ 2 < 0 := by
  refine ⟨fun x => not_lt, by norm_num, by norm_num⟩

/-- Kviz: negacija od ∀x ∈ ℝ: x² > 0 je resnična s pričo x = 0.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-negacija
besedilo: »$\neg\, \forall x\, P \sim \exists x\, \neg P$ in $\neg(x^2 > 0) \sim x^2 \leq 0$. Negacija je resnična, priča je $x = 0$.« -/
theorem kviz_negacija : (¬ (∀ x, P x) ↔ ∃ x, ¬ P x) ∧ (∀ x : ℝ, (¬ x ^ 2 > 0 ↔ x ^ 2 ≤ 0)) ∧ (0 : ℝ) ^ 2 ≤ 0 ∧
    ∃ x : ℝ, x ^ 2 ≤ 0 := ⟨not_forall, fun _ => not_lt, by norm_num, 0, by norm_num⟩

/-- Kviz: ∀x∀y y > x na ℕ ovrže x = 2, y = 1.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-dva-vsak
besedilo: »Protiprimer: $x = 2$, $y = 1$. Pri dveh $\forall$ mora predikat veljati za vsak par.« -/
theorem kviz_dva_vsak : ¬ (1 > 2) ∧ ¬ ∀ x y : ℕ, y > x := ⟨by decide, fun h => absurd (h 2 1) (by decide)⟩

/-- Kviz: ∀x∃y y > x na ℕ.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-vsak-obstaja
besedilo: »Za vsak $x$ vzamemo $y = x + 1$. Tu je $y$ smel biti odvisen od $x$, ker $\exists y$ stoji za $\forall x$.« -/
theorem kviz_vsak_obstaja : (∀ x : ℕ, x + 1 > x) ∧ ∀ x : ℕ, ∃ y : ℕ, y > x := ⟨vrstni_red.1, vrstni_red.2.1⟩

/-- Kviz: negacija implikacije.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-implikacija
besedilo: »Velja $\neg(p \Rightarrow q) \sim p \wedge \neg q$.« -/
theorem kviz_implikacija (p q : Prop) : ¬ (p → q) ↔ p ∧ ¬ q := by simp

example := (kviz_implikacija True False).mpr ⟨trivial, id⟩

/-- Kviz: negacija stavka o izpitu.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-svincnik
besedilo: »$\neg\, \forall x\,(I \Rightarrow S) \sim \exists x\, \neg(I \Rightarrow S) \sim \exists x\,(I(x) \wedge \neg S(x))$« -/
theorem kviz_svincnik (I S : D → Prop) : (¬ (∀ x, (I x → S x)) ↔ ∃ x, ¬ (I x → S x)) ∧
    ((∃ x, ¬ (I x → S x)) ↔ ∃ x, (I x ∧ ¬ S x)) := by constructor <;> simp

example := (kviz_svincnik (fun x : ℕ => 0 ≤ x) (fun x => x = 0)).2.mpr ⟨1, by simp⟩

/-- Kviz: zaporedje ni omejeno natanko tedaj, ko za vsak M > 0 obstaja člen z |aₙ| > M.
trditev: UNI-ULFMF-LOGIKA/predikatni-racun#kviz-omejeno
besedilo: »Vsak kvantifikator se obrne, domene ostanejo, $\neg(|a_n| \leq M) \sim |a_n| > M$: za vsako mejo $M$ najdemo člen, ki jo preseže.« -/
theorem kviz_omejeno (a : ℕ → ℝ) : (∀ n M, (¬ |a n| ≤ M ↔ |a n| > M)) ∧
    (¬ (∃ M > 0, ∀ n, |a n| ≤ M) ↔ ∀ M > 0, ∃ n, |a n| > M) := by
  refine ⟨fun _ _ => not_le, ?_⟩
  simp only [not_exists, not_and, not_forall, not_le, gt_iff_lt]

example := (kviz_omejeno (fun n => n)).2.mpr (fun M _ => (exists_nat_gt M).imp fun _ h => lt_of_lt_of_le h (le_abs_self _)) 

end Evklid.Lekcije.UNI_ULFMF_LOGIKA.PredikatniRacun
