/-
vir: content/lessons/UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire.md
sha256: 81eac2a5ce2cbb60c3ba3fdc8c0cae7d432210e4af2c250fc3b226d008fa5af7
Model: množica teorije ZFC je Mathlibov tip `ZFSet`; S(n) = n ∪ {n}, von Neumannovo število n je `vN n`, ω je množica vseh `vN n`,
|A| je `ZFSet.card`. Peanova aritmetika je na tipu `ℕ`, ki je z `vN` bijektiven z ω (0 ↔ ∅, naslednik ↔ S); prva štiri števila so
običajne številke. Vozovnice so dvoelementne podmnožice množice postaj; graf je `SimpleGraph V` (V poljuben), gozd je graf brez
ciklov, podan z množico povezav. Izbirna funkcija družine F v `ZFSet` je množica parov (A, y), ki vsakemu A ∈ F priredi natanko en
y ∈ A; ista trditev je dokazana tudi za poljubno indeksirano družino množic v tipih. Delna
preslikava je množica parov. »Končna izbira« je dokazana z indukcijo po številu množic.
Ni v Leanu: trditve o dokazljivosti (enakovrednost AC, Zornove leme in Zermelovega izreka v ZF, neodvisnost hipoteze kontinuuma,
kaj se izgubi brez aksioma neskončnosti, modeli ZF brez baze), ker je aksiom izbire del Leana; dokazano je, da Zornova lema da
izbirno funkcijo po postopku iz lekcije. Enakovrednost indukcije, krepke indukcije in dobre urejenosti ω (vsaka od teh
trditev je dokazana posebej). Zgodbe, analogije, uporaba v stroki, navodila in vprašanja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_DM1.AksiomiZfcInAksiomIzbire

universe u

/-! ## Von Neumannova števila -/

/-- Naslednik S(n) = n ∪ {n}. -/
@[expose] def S (n : ZFSet.{u}) : ZFSet.{u} := n ∪ {n}
/-- Von Neumannovo število n. -/
@[expose] def vN : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => S (vN n)
/-- Množica naravnih števil ω. -/
@[expose] noncomputable def ω : ZFSet.{u} := ZFSet.range vN
/-- Množica je induktivna: vsebuje 0 in z vsakim n tudi S(n). -/
@[expose] def Ind (A : ZFSet.{u}) : Prop := ∅ ∈ A ∧ ∀ n ∈ A, S n ∈ A

/-- Elementi naslednika.
pomozno -/
theorem mem_S (x n : ZFSet.{u}) : x ∈ S n ↔ x ∈ n ∨ x = n := by simp [S]
/-- Elementi ω.
pomozno -/
theorem mem_om (x : ZFSet.{u}) : x ∈ ω ↔ ∃ n : ℕ, vN n = x := by simp [ω]

/-- Razlaga 1: vsako število je množica vseh prejšnjih.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#vsi-prejsnji
besedilo: »Vsako število je množica vseh prejšnjih:« -/
theorem vsi_prejsnji (n : ℕ) (x : ZFSet.{u}) : x ∈ vN n ↔ ∃ m < n, x = vN m := by
  induction n with
  | zero => simp [vN]
  | succ n ih =>
    rw [vN, mem_S, ih]
    constructor
    · rintro (⟨m, h, rfl⟩ | rfl)
      · exact ⟨m, by omega, rfl⟩
      · exact ⟨n, by omega, rfl⟩
    · rintro ⟨m, h, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
      · exact .inl ⟨m, h, rfl⟩
      · exact .inr rfl

/-- Nobena množica ni svoj element.
pomozno -/
theorem ni_v_sebi (x : ZFSet.{u}) : x ∉ x := ZFSet.mem_irrefl x

/-- Urejenost je pripadnost.
pomozno -/
theorem vN_lt (m n : ℕ) : (vN m : ZFSet.{u}) ∈ vN n ↔ m < n := by
  constructor
  · intro h
    by_contra hc
    rcases Nat.lt_or_eq_of_le (not_lt.mp hc) with h1 | rfl
    · exact ZFSet.mem_asymm h ((vsi_prejsnji m _).mpr ⟨n, h1, rfl⟩)
    · exact ni_v_sebi _ h
  · exact fun h => (vsi_prejsnji n _).mpr ⟨m, h, rfl⟩
/-- Različna števila so različne množice.
pomozno -/
theorem vN_inj : Function.Injective (vN.{u}) := by
  intro m n h
  rcases Nat.lt_trichotomy m n with h1 | h1 | h1
  · have := (vN_lt.{u} m n).mpr h1; rw [h] at this; exact absurd this (ni_v_sebi _)
  · exact h1
  · have := (vN_lt.{u} n m).mpr h1; rw [h] at this; exact absurd this (ni_v_sebi _)
/-- Moč naslednika in števila.
pomozno -/
theorem vN_card (n : ℕ) : (vN n : ZFSet.{u}).card = n := by
  induction n with
  | zero => simp [vN]
  | succ n ih =>
    have : S (vN n : ZFSet.{u}) = insert (vN n) (vN n) := by ext x; rw [mem_S, ZFSet.mem_insert_iff, or_comm]
    rw [vN, this, ZFSet.card_insert (ni_v_sebi _), ih]; simp

/-- Razlaga 1: naslednik, število elementov in urejenost.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naslednik
besedilo: »Korak navzgor je **naslednik** $S(n) = n \cup \{n\}$. Število $n$ ima natanko $n$ elementov, urejenost $m < n$ pa je kar $m \in n$.« -/
theorem naslednik (m n : ℕ) : (vN (n + 1) : ZFSet.{u}) = vN n ∪ {vN n} ∧ (vN n : ZFSet.{u}).card = n ∧
    (m < n ↔ (vN m : ZFSet.{u}) ∈ vN n) := ⟨rfl, vN_card n, (vN_lt m n).symm⟩

/-! ## Aksiomi -/

/-- Ekstenzionalnost.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#ekstenzionalnost
besedilo: »množici sta enaki, če imata iste elemente« -/
theorem ekstenzionalnost (A B : ZFSet.{u}) : A = B ↔ ∀ x, x ∈ A ↔ x ∈ B := ZFSet.ext_iff

/-- Prazna množica.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#prazna
besedilo: »| prazna množica | obstaja $\emptyset$ |« -/
theorem prazna : ∃ E : ZFSet.{u}, ∀ x, x ∉ E := ⟨∅, ZFSet.notMem_empty⟩

/-- Par.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#par
besedilo: »| par | iz $a, b$ dobimo $\{a, b\}$ |« -/
theorem par (a b : ZFSet.{u}) : ∃ P : ZFSet.{u}, ∀ x, x ∈ P ↔ x = a ∨ x = b := ⟨{a, b}, fun _ => ZFSet.mem_pair⟩

/-- Unija.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#unija
besedilo: »| unija | iz družine množic dobimo njeno unijo |« -/
theorem unija (F : ZFSet.{u}) : ∃ U : ZFSet.{u}, ∀ x, x ∈ U ↔ ∃ A ∈ F, x ∈ A := ⟨ZFSet.sUnion F, fun _ => ZFSet.mem_sUnion⟩

/-- Potenčna množica.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#potencna
besedilo: »| potenčna množica | obstaja $\mathcal{P}(A)$ |« -/
theorem potencna (A : ZFSet.{u}) : ∃ P : ZFSet.{u}, ∀ B, B ∈ P ↔ B ⊆ A := ⟨ZFSet.powerset A, fun _ => ZFSet.mem_powerset⟩

/-- Separacija.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#separacija
besedilo: »| separacija (shema) | $\{x \in A : \varphi(x)\}$ je množica |« -/
theorem separacija (A : ZFSet.{u}) (φ : ZFSet.{u} → Prop) : ∃ B : ZFSet.{u}, ∀ x, x ∈ B ↔ x ∈ A ∧ φ x :=
  ⟨ZFSet.sep φ A, fun _ => ZFSet.mem_sep⟩

/-- Zamenjava.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#zamenjava
besedilo: »| zamenjava (shema) | slika množice s predpisom je množica |« -/
theorem zamenjava (A : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : ∃ B : ZFSet.{u}, ∀ y, y ∈ B ↔ ∃ x ∈ A, f x = y :=
  ⟨ZFSet.range fun x : A => f x, fun y => by simp [ZFSet.mem_range]⟩

/-- Neskončnost.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#neskoncnost
besedilo: »| neskončnost | obstaja množica, ki vsebuje $\emptyset$ in z vsakim $x$ tudi $S(x)$ |« -/
theorem neskoncnost : ∃ A : ZFSet.{u}, ∅ ∈ A ∧ ∀ x ∈ A, S x ∈ A :=
  ⟨ω, (mem_om _).mpr ⟨0, rfl⟩, fun _ hx => by
    obtain ⟨n, rfl⟩ := (mem_om _).mp hx
    exact (mem_om _).mpr ⟨n + 1, rfl⟩⟩

example := neskoncnost.choose_spec.2 _ neskoncnost.choose_spec.1

/-- {∅} ni prazna.
pomozno -/
theorem ena_ne : ({∅} : ZFSet.{u}) ≠ ∅ := fun h => by
  have h1 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  rw [h] at h1
  exact ZFSet.notMem_empty _ h1

/-- Regularnost.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#regularnost
besedilo: »| regularnost | vsaka neprazna $A$ ima $x \in A$ z $x \cap A = \emptyset$ |« -/
theorem regularnost (A : ZFSet.{u}) (hA : A ≠ ∅) : ∃ x ∈ A, x ∩ A = ∅ := by
  obtain ⟨x, hx, h⟩ := ZFSet.regularity A hA
  refine ⟨x, hx, ?_⟩
  rw [← h]; ext; simp [and_comm]

example := regularnost {∅} ena_ne

/-- Pomožno: aksiom izbire za indeksirano družino množic v tipu.
pomozno -/
theorem izbira_tip {J α : Type*} (A : J → Set α) (h : ∀ i, (A i).Nonempty) : ∃ f : J → α, ∀ i, f i ∈ A i :=
  ⟨fun i => (h i).some, fun i => (h i).some_mem⟩

example := izbira_tip (fun n : ℕ => {n}) fun n => Set.singleton_nonempty n

/-- Pomožno: aksiom izbire za množico nepraznih množic v ZFSet; f je množica parov (A, y) in funkcija na F.
pomozno -/
theorem izbira_zf (F : ZFSet.{u}) (h0 : ∅ ∉ F) : ∃ f : ZFSet.{u}, (∀ p ∈ f, ∃ A ∈ F, ∃ y ∈ A, p = ZFSet.pair A y) ∧
    ∀ A ∈ F, ∃ y ∈ A, ∀ z, ZFSet.pair A z ∈ f ↔ z = y := by
  classical
  have hn : ∀ A ∈ F, ∃ y, y ∈ A := fun A hA => by
    by_contra hc
    push Not at hc
    exact h0 ((ZFSet.eq_empty A).2 hc ▸ hA)
  let g : ZFSet.{u} → ZFSet.{u} := fun A => if h : ∃ y, y ∈ A then h.choose else ∅
  have hg : ∀ A ∈ F, g A ∈ A := fun A hA => by simp only [g, hn A hA, ↓reduceDIte]; exact (hn A hA).choose_spec
  refine ⟨ZFSet.sep (fun p => ∃ A, p = ZFSet.pair A (g A)) (ZFSet.prod F (ZFSet.sUnion F)), fun p hp => ?_,
    fun A hA => ⟨g A, hg A hA, fun z => ⟨fun hz => ?_, ?_⟩⟩⟩
  · obtain ⟨hp, A, rfl⟩ := ZFSet.mem_sep.1 hp
    have hA := (ZFSet.pair_mem_prod.1 hp).1
    exact ⟨A, hA, g A, hg A hA, rfl⟩
  · obtain ⟨B, hB⟩ := (ZFSet.mem_sep.1 hz).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective hB
    rfl
  · rintro rfl
    exact ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2 ⟨hA, ZFSet.mem_sUnion.2 ⟨A, hA, hg A hA⟩⟩, A, rfl⟩

example := izbira_zf {{∅}} (by simpa using fun h => ena_ne h.symm)

/-- Aksiom izbire: za množico množic v ZFSet in za indeksirano družino.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#izbira
besedilo: »| izbira (AC) | vsaka družina nepraznih množic ima izbirno funkcijo (iz vsake izbere en element) |« -/
theorem izbira : (∀ F : ZFSet.{u}, ∅ ∉ F → ∃ f : ZFSet.{u}, (∀ p ∈ f, ∃ A ∈ F, ∃ y ∈ A, p = ZFSet.pair A y) ∧
      ∀ A ∈ F, ∃ y ∈ A, ∀ z, ZFSet.pair A z ∈ f ↔ z = y) ∧
    ∀ (J α : Type u) (A : J → Set α), (∀ i, (A i).Nonempty) → ∃ f : J → α, ∀ i, f i ∈ A i :=
  ⟨izbira_zf, fun _ _ => izbira_tip⟩

example := izbira.2 ℕ ℕ (fun n => {n}) fun n => Set.singleton_nonempty n

/-- Russellov paradoks: množica vseh množic ne obstaja; R iz nje bi bil v sebi natanko tedaj, ko ni.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#russell
besedilo: »Zato »množica vseh množic« $V$ ne obstaja: iz nje bi separacija dala $R = \{x \in V : x \notin x\}$, za katero bi veljalo $R \in R$ natanko tedaj, ko $R \notin R$ (Russellov paradoks).« -/
theorem russell : (¬ ∃ V : ZFSet.{u}, ∀ x, x ∈ V) ∧
    ∀ V R : ZFSet.{u}, (∀ x, x ∈ R ↔ x ∈ V ∧ x ∉ x) → (R ∈ V → (R ∈ R ↔ R ∉ R)) ∧ R ∉ V := by
  have h : ∀ V R : ZFSet.{u}, (∀ x, x ∈ R ↔ x ∈ V ∧ x ∉ x) → (R ∈ V → (R ∈ R ↔ R ∉ R)) ∧ R ∉ V := fun V R hR => by
    have := hR R
    tauto
  exact ⟨fun ⟨V, hV⟩ => (h V (ZFSet.sep (fun x => x ∉ x) V) fun _ => ZFSet.mem_sep).2 (hV _), h⟩

example := russell.2 (vN 0) (vN 0) (by simp [vN])

/-! ## ω in Peanovi aksiomi -/

/-- ω je induktivna in v vsaki induktivni množici.
pomozno -/
theorem om_naj : Ind (ω.{u}) ∧ ∀ A : ZFSet.{u}, Ind A → ω ⊆ A := by
  refine ⟨⟨(mem_om _).mpr ⟨0, rfl⟩, fun n hn => ?_⟩, fun A hA x hx => ?_⟩
  · obtain ⟨m, rfl⟩ := (mem_om _).mp hn
    exact (mem_om _).mpr ⟨m + 1, rfl⟩
  · obtain ⟨m, rfl⟩ := (mem_om _).mp hx
    induction m with
    | zero => exact hA.1
    | succ m ih => exact hA.2 _ (ih ((mem_om _).mpr ⟨m, rfl⟩))

/-- Razlaga 3: ω je presek vseh induktivnih podmnožic induktivne množice I in najmanjša induktivna množica.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#omega
besedilo: »**induktivna**, če vsebuje $0$ in z vsakim $n$ tudi $S(n)$. Aksiom neskončnosti pove, da kakšna induktivna množica obstaja. Presek vseh njenih induktivnih podmnožic je najmanjša induktivna množica, označimo jo z $\omega$. To je množica naravnih števil« -/
theorem omega (I : ZFSet.{u}) (hI : Ind I) : Ind ω ∧ (∀ A : ZFSet.{u}, Ind A → ω ⊆ A) ∧
    ∀ x : ZFSet.{u}, x ∈ ω ↔ ∀ A ⊆ I, Ind A → x ∈ A :=
  ⟨om_naj.1, om_naj.2, fun _ => ⟨fun hx A _ hA => om_naj.2 A hA hx, fun h => h ω (om_naj.2 I hI) om_naj.1⟩⟩

example := omega ω om_naj.1

/-- Peano 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-1
besedilo: »$0$ je naravno število.« -/
theorem peano_1 : (∅ : ZFSet.{u}) ∈ ω := om_naj.1.1

/-- Peano 2.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-2
besedilo: »Vsako naravno število $n$ ima naslednika $S(n)$.« -/
theorem peano_2 : ∀ n ∈ ω.{u}, S n ∈ ω := om_naj.1.2

example := peano_2 _ peano_1

/-- Peano 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-3
besedilo: »$0$ ni naslednik nobenega števila.« -/
theorem peano_3 (n : ZFSet.{u}) : S n ≠ ∅ := fun h => ZFSet.notMem_empty n (h ▸ (mem_S n n).mpr (.inr rfl))

/-- Peano 4 (velja celo za vse množice).
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-4
besedilo: »Iz $S(m) = S(n)$ sledi $m = n$.« -/
theorem peano_4 (m n : ZFSet.{u}) (h : S m = S n) : m = n := by
  have h1 : m ∈ S n := h ▸ (mem_S m m).mpr (.inr rfl)
  have h2 : n ∈ S m := h ▸ (mem_S n n).mpr (.inr rfl)
  rcases (mem_S _ _).mp h1 with h1 | h1
  · rcases (mem_S _ _).mp h2 with h2 | h2
    · exact absurd h2 (ZFSet.mem_asymm h1)
    · exact h2.symm
  · exact h1

example := peano_4 (vN 0) (vN 0) rfl

/-- Peano 5: indukcija.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-5
besedilo: »**Indukcija:** če množica $A \subseteq \omega$ vsebuje $0$ in z vsakim $n$ tudi $S(n)$, je $A = \omega$.« -/
theorem peano_5 (A : ZFSet.{u}) (hA : A ⊆ ω) (h0 : ∅ ∈ A) (hS : ∀ n ∈ A, S n ∈ A) : A = ω :=
  ZFSet.ext fun _ => ⟨fun h => hA h, fun h => om_naj.2 A ⟨h0, hS⟩ h⟩

example := peano_5 ω (fun _ h => h) peano_1 peano_2

/-- V ω veljajo vsi; `vN` je bijekcija ℕ → ω, seštevanje in množenje sta edini preslikavi z rekurzivnima praviloma.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#peano-rekurzija
besedilo: »V $\omega$ veljajo vse. Peti je skoraj zastonj: $A$ je induktivna, $\omega$ pa najmanjša induktivna, zato $\omega \subseteq A$. Seštevanje in množenje definiramo **rekurzivno**: $a + 0 = a$, $a + S(b) = S(a + b)$ ter $a \cdot 0 = 0$, $a \cdot S(b) = a \cdot b + a$.« -/
theorem peano_rekurzija : (∀ A : ZFSet.{u}, A ⊆ ω → Ind A → A = ω) ∧ Set.BijOn (vN.{u}) Set.univ {x | x ∈ ω} ∧
    (∀ f : ℕ → ℕ → ℕ, ((∀ a, f a 0 = a) ∧ ∀ a b, f a (b + 1) = f a b + 1) ↔ f = fun a b => a + b) ∧
    ∀ f : ℕ → ℕ → ℕ, ((∀ a, f a 0 = 0) ∧ ∀ a b, f a (b + 1) = f a b + a) ↔ f = fun a b => a * b := by
  refine ⟨fun A h hA => peano_5 A h hA.1 hA.2, ⟨fun n _ => (mem_om _).mpr ⟨n, rfl⟩, vN_inj.injOn, fun x hx => ?_⟩, fun f => ?_,
    fun f => ?_⟩
  · obtain ⟨n, h⟩ := (mem_om x).mp hx
    exact ⟨n, trivial, h⟩
  · refine ⟨fun h => ?_, fun h => by subst h; exact ⟨fun _ => rfl, fun _ _ => rfl⟩⟩
    funext a b
    induction b with
    | zero => exact h.1 a
    | succ b ih => rw [h.2, ih]; rfl
  · refine ⟨fun h => ?_, fun h => by subst h; exact ⟨fun _ => rfl, fun _ _ => rfl⟩⟩
    funext a b
    induction b with
    | zero => exact h.1 a
    | succ b ih => rw [h.2, ih]; rfl

example := peano_rekurzija.1 ω (fun _ h => h) om_naj.1

/-- Matematična indukcija.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#indukcija
besedilo: »Če pade prva (**baza**, $P(0)$) in vsaka podrta podre naslednjo (**korak**, $P(n) \Rightarrow P(n+1)$), padejo vse.« -/
theorem indukcija (P : ℕ → Prop) (baza : P 0) (korak : ∀ n, P n → P (n + 1)) : ∀ n, P n := fun n => Nat.rec baza korak n

example := indukcija (fun _ => 0 = 0) rfl fun _ h => h

/-- Krepka indukcija in dobra urejenost.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#razlicice
besedilo: »**krepka indukcija** (pri koraku smeš uporabiti vse $P(0), \ldots, P(n)$) in **dobra urejenost** $\omega$ (vsaka neprazna podmnožica ima najmanjši element).« -/
theorem razlicice (P : ℕ → Prop) : (P 0 → (∀ n, (∀ k ≤ n, P k) → P (n + 1)) → ∀ n, P n) ∧
    ∀ A : Set ℕ, A.Nonempty → ∃ m ∈ A, ∀ a ∈ A, m ≤ a := by
  refine ⟨fun h0 h n => ?_, fun A hA => ⟨sInf A, Nat.sInf_mem hA, fun a ha => Nat.sInf_le ha⟩⟩
  induction n using Nat.strong_induction_on with | ind n ih =>
  rcases n with _ | n
  · exact h0
  · exact h n fun k hk => ih k (by omega)

example := (razlicice fun _ => 0 = 0).1 rfl fun _ _ => rfl

/-- Končna izbira z indukcijo po številu množic.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#koncna-izbira
besedilo: »Če znamo izbrati iz $n$ množic, dodamo še eno izbiro in jo s parom in unijo pridružimo funkciji.« -/
theorem koncna_izbira {α : Type*} (n : ℕ) (A : Fin n → Set α) (h : ∀ i, (A i).Nonempty) : ∃ f : Fin n → α, ∀ i, f i ∈ A i := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨f, hf⟩ := ih (fun i => A i.succ) fun i => h i.succ
    obtain ⟨x, hx⟩ := h 0
    exact ⟨Fin.cons x f, fun i => Fin.cases hx hf i⟩

example := koncna_izbira 1 (fun _ => ({0} : Set ℕ)) fun _ => ⟨0, rfl⟩

/-! ## Zornova lema -/

/-- Pojmi: veriga, zgornja meja, maksimalni element; maksimalnih je lahko več (dvoelementna množica neprimerljivih).
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#pojmi
besedilo: »**Veriga** je navpična pot, v kateri sta vsaka dva elementa primerljiva (eden leži pod drugim). **Zgornja meja** verige je element iz $P$, ki je nad vsemi njenimi členi. **Maksimalni element** je točka, nad katero ni ničesar; lahko jih je več, kot vrhov v gorovju.« -/
theorem pojmi {P : Type*} [PartialOrder P] (C : Set P) (m : P) : (IsChain (· ≤ ·) C ↔ ∀ x ∈ C, ∀ y ∈ C, x ≤ y ∨ y ≤ x) ∧
    (m ∈ upperBounds C ↔ ∀ x ∈ C, x ≤ m) ∧ (IsMax m ↔ ¬ ∃ y, m < y) ∧
    ∃ S : Set (Set (Fin 2)), ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ (¬ ∃ y ∈ S, a < y) ∧ ¬ ∃ y ∈ S, b < y := by
  refine ⟨⟨fun h x hx y hy => h.total hx hy, fun h x hx y hy _ => h x hx y hy⟩, Iff.rfl, ?_, ?_⟩
  · rw [← not_isMax_iff, not_not]
  · refine ⟨{{0}, {1}}, {0}, by simp, {1}, by simp, by simp, ?_, ?_⟩
    · rintro ⟨y, hy | hy, h⟩
      · rw [hy] at h; exact lt_irrefl _ h
      · rw [hy] at h; exact absurd (h.1 rfl) (by simp)
    · rintro ⟨y, hy | hy, h⟩
      · rw [hy] at h; exact absurd (h.1 rfl) (by simp)
      · rw [hy] at h; exact lt_irrefl _ h

example := (pojmi ({0} : Set ℕ) 0).2.1.mpr (by simp)

/-- Zornova lema.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#zorn
besedilo: »**Zornova lema.** Če je $(P, \leq)$ neprazna in ima v njej vsaka veriga zgornjo mejo v $P$, ima $P$ maksimalni element.« -/
theorem zorn {P : Type*} [PartialOrder P] [Nonempty P] (h : ∀ C : Set P, IsChain (· ≤ ·) C → ∃ m, ∀ x ∈ C, x ≤ m) :
    ∃ m : P, ¬ ∃ y, m < y := by
  obtain ⟨m, hm⟩ := zorn_le fun C hC => h C hC
  exact ⟨m, fun ⟨y, hy⟩ => hy.not_ge (hm hy.le)⟩

example := zorn (P := Unit) fun _ _ => ⟨(), fun _ _ => le_rfl⟩

/-- ω je veriga brez zgornje meje in nima maksimalnega elementa.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#omega-veriga
besedilo: »Veriga $\omega$ sama (vsa števila so primerljiva) nima zgornje meje v $\omega$: nad vsakim $n$ je še $n + 1$.« -/
theorem omega_veriga : IsChain (· ≤ ·) (Set.univ : Set ℕ) ∧ (¬ ∃ m : ℕ, ∀ n, n ≤ m) ∧ (∀ n : ℕ, n < n + 1) ∧
    ¬ ∃ m : ℕ, ¬ ∃ y, m < y :=
  ⟨fun x _ y _ _ => le_total x y, fun ⟨m, h⟩ => absurd (h (m + 1)) (by omega), Nat.lt_succ_self, fun ⟨m, h⟩ => h ⟨m + 1, by omega⟩⟩

example := omega_veriga.1

/-! ## Primer 1 -/

/-- Primer 1, formula.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1-formula
besedilo: »$S(n) = n \cup \{n\}$« -/
theorem primer1_formula (n : ZFSet.{u}) : S n = n ∪ {n} := rfl

/-- Primer 1, korak 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1-ena
besedilo: »$1 = S(0) = \emptyset \cup \{\emptyset\} = \{\emptyset\}$, ker je unija s prazno množico ne spremeni.« -/
theorem primer1_ena : (vN 1 : ZFSet.{u}) = S (vN 0) ∧ S (vN 0) = (∅ ∪ {∅} : ZFSet.{u}) ∧ (∅ ∪ {∅} : ZFSet.{u}) = {∅} :=
  ⟨rfl, rfl, by ext; simp⟩

/-- Primer 1, korak 2.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1-dva
besedilo: »$2 = S(1) = \{\emptyset\} \cup \{\{\emptyset\}\} = \{\emptyset, \{\emptyset\}\}$.« -/
theorem primer1_dva : (vN 2 : ZFSet.{u}) = S (vN 1) ∧ S (vN 1) = ({∅} ∪ {{∅}} : ZFSet.{u}) ∧
    ({∅} ∪ {{∅}} : ZFSet.{u}) = {∅, {∅}} := by
  refine ⟨rfl, ?_, by ext; simp⟩
  have h : (vN 1 : ZFSet.{u}) = {∅} := by rw [primer1_ena.1, primer1_ena.2.1, primer1_ena.2.2]
  rw [h]; rfl

/-- Primer 1, korak 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1-tri
besedilo: »$3 = S(2) = \{\emptyset, \{\emptyset\}, \{\emptyset, \{\emptyset\}\}\}$, torej $3 = \{0, 1, 2\}$.« -/
theorem primer1_tri : (vN 3 : ZFSet.{u}) = S (vN 2) ∧ S (vN 2) = ({∅, {∅}, {∅, {∅}}} : ZFSet.{u}) ∧
    (vN 3 : ZFSet.{u}) = {vN 0, vN 1, vN 2} := by
  have h2 : (vN 2 : ZFSet.{u}) = {∅, {∅}} := by rw [primer1_dva.1, primer1_dva.2.1, primer1_dva.2.2]
  refine ⟨rfl, ?_, ?_⟩
  · ext x
    rw [mem_S, h2]; simp [or_assoc]
  · ext x
    change x ∈ S (S (S ∅)) ↔ _
    rw [mem_S, mem_S, mem_S]; simp [vN, or_assoc]

/-- Primer 1, korak 4.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1-stiri
besedilo: »$4 = 3 \cup \{3\} = \{0, 1, 2, 3\}$, ker naslednik doda prav prejšnje število.« -/
theorem primer1_stiri : (vN 4 : ZFSet.{u}) = vN 3 ∪ {vN 3} ∧ (vN 4 : ZFSet.{u}) = {vN 0, vN 1, vN 2, vN 3} := by
  refine ⟨rfl, ?_⟩
  ext x
  change x ∈ S (vN 3) ↔ _
  rw [mem_S, primer1_tri.2.2]
  simp [or_assoc]

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-1
besedilo: »Odgovor: $4$ ima $4$ elemente, tako kot ima vsako von Neumannovo število $n$ natanko $n$ elementov.« -/
theorem primer1 : (vN 4 : ZFSet.{u}).card = 4 ∧ ∀ n : ℕ, (vN n : ZFSet.{u}).card = n := ⟨by simpa using vN_card.{u} 4, vN_card⟩

/-! ## Primer 2 -/

/-- Vozovnice: neurejeni pari različnih postaj 0, …, n − 1. -/
@[expose] def V (n : ℕ) : ℕ := (Finset.powersetCard 2 (Finset.range n)).card

/-- Nove vozovnice so natanko tiste, ki vsebujejo postajo n; teh je n.
pomozno -/
theorem nove (n : ℕ) : ((Finset.powersetCard 2 (Finset.range (n + 1))).filter (n ∈ ·)).card = n ∧ V (n + 1) = V n + n := by
  have h : V (n + 1) = V n + n := by
    simp only [V, Finset.card_powersetCard, Finset.card_range, Nat.choose_succ_succ' n 1, Nat.choose_one_right, one_add_one_eq_two]
    omega
  refine ⟨?_, h⟩
  have h1 : (Finset.powersetCard 2 (Finset.range (n + 1))).filter (n ∉ ·) = Finset.powersetCard 2 (Finset.range n) := by
    ext T
    simp only [Finset.mem_filter, Finset.mem_powersetCard]
    constructor
    · rintro ⟨⟨hT, hc⟩, hn⟩
      refine ⟨fun x hx => ?_, hc⟩
      have h1 := Finset.mem_range.mp (hT hx)
      have h2 : x ≠ n := fun h => hn (h ▸ hx)
      exact Finset.mem_range.mpr (by omega)
    · rintro ⟨hT, hc⟩
      exact ⟨⟨fun x hx => Finset.mem_range.mpr (by have := Finset.mem_range.mp (hT hx); omega), hc⟩,
        fun hn => absurd (Finset.mem_range.mp (hT hn)) (lt_irrefl _)⟩
  have h2 := Finset.card_filter_add_card_filter_not (s := Finset.powersetCard 2 (Finset.range (n + 1))) (n ∈ ·)
  rw [h1] at h2
  unfold V at h
  omega

/-- Formula za število vozovnic, dokazana z indukcijo.
pomozno -/
theorem voz (n : ℕ) : (V n : ℚ) = n * (n - 1) / 2 := by
  induction n with
  | zero => simp [V]
  | succ n ih => rw [(nove n).2]; push_cast; rw [ih]; ring

/-- Primer 2, formula in korak.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-formula
besedilo: »$V(n) = \dfrac{n(n-1)}{2}$; korak: $V(n+1) = V(n) + n$« -/
theorem primer2_formula (n : ℕ) : (V n : ℚ) = n * (n - 1) / 2 ∧ V (n + 1) = V n + n := ⟨voz n, (nove n).2⟩

/-- Primer 2, korak 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-baza
besedilo: »Baza $n = 1$: ena postaja nima para, vozovnic je $0$, formula da $\dfrac{1 \cdot 0}{2} = 0$.« -/
theorem primer2_baza : V 1 = 0 ∧ 1 * 0 / 2 = 0 := by decide

/-- Primer 2, korak 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-nove
besedilo: »Dodamo postajo $n + 1$ na konec proge. Nove so le vozovnice od nje do vsake od $n$ starih postaj, torej $n$ novih.« -/
theorem primer2_nove (n : ℕ) : ((Finset.powersetCard 2 (Finset.range (n + 1))).filter (n ∈ ·)).card = n := (nove n).1

/-- Primer 2, korak 4.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-korak
besedilo: »$V(n+1) = \dfrac{n(n-1)}{2} + n = \dfrac{n(n-1) + 2n}{2} = \dfrac{(n+1)n}{2}$, kar je formula za $n + 1$.« -/
theorem primer2_korak (n : ℕ) (h : (V n : ℚ) = n * (n - 1) / 2) : (V (n + 1) : ℚ) = n * (n - 1) / 2 + n ∧
    (n * (n - 1) / 2 + n : ℚ) = (n * (n - 1) + 2 * n) / 2 ∧ ((n * (n - 1) + 2 * n) / 2 : ℚ) = (n + 1) * n / 2 ∧
    ((n + 1) * n / 2 : ℚ) = ((n + 1 : ℕ) : ℚ) * ((n + 1 : ℕ) - 1) / 2 :=
  ⟨by rw [(nove n).2]; push_cast; rw [h], by ring, by ring, by push_cast; ring⟩

example := primer2_korak 1 (voz 1)

/-- Primer 2, korak 5.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-sklep
besedilo: »Po principu indukcije formula velja za vsak $n \geq 1$.« -/
theorem primer2_sklep : ∀ n : ℕ, 1 ≤ n → (V n : ℚ) = n * (n - 1) / 2 := fun n _ => voz n

example := primer2_sklep 1 le_rfl

/-- Primer 2, korak 6.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2-osem
besedilo: »Za $n = 8$: $\dfrac{8 \cdot 7}{2} = 28$.« -/
theorem primer2_osem : 8 * 7 / 2 = 28 ∧ V 8 = 8 * 7 / 2 := by decide +kernel

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-2
besedilo: »Odgovor: na progi z $8$ postajami je $28$ različnih vozovnic.« -/
theorem primer2 : V 8 = 28 := by decide +kernel

/-! ## Primer 3 -/

/-- Množica P gozdov v G. -/
@[expose] def gozdovi {W : Type*} (G : SimpleGraph W) : Set (SimpleGraph W) := {F | F ≤ G ∧ F.IsAcyclic}

/-- Primer 3, korak 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3-p
besedilo: »$P$ ni prazna, ker je $\emptyset \in P$.« -/
theorem primer3_p {W : Type*} (G : SimpleGraph W) : (⊥ : SimpleGraph W) ∈ gozdovi G ∧ (gozdovi G).Nonempty :=
  ⟨⟨bot_le, SimpleGraph.isAcyclic_bot⟩, ⊥, bot_le, SimpleGraph.isAcyclic_bot⟩

/-- Primer 3, korak 2: unija verige vsebuje vse člene.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3-unija
besedilo: »Vzemi verigo $\mathcal{C} \subseteq P$ in njeno unijo $U = \bigcup \mathcal{C}$. Unija je naravni kandidat, ker vsebuje vse člene.« -/
theorem primer3_unija {W : Type*} (C : Set (SimpleGraph W)) : (∀ F ∈ C, F ≤ sSup C) ∧
    ∀ a b, (sSup C).Adj a b ↔ ∃ F ∈ C, F.Adj a b := ⟨fun _ h => le_sSup h, fun _ _ => by simp⟩

example := (primer3_unija {(⊥ : SimpleGraph ℕ)}).1 ⊥ rfl

/-- Primer 3, korak 3: unija verige gozdov je gozd.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3-brez-kroga
besedilo: »$U$ nima kroga: krog ima končno mnogo cest, vsaka leži v nekem členu verige, členi so primerljivi, zato vse ležijo v največjem od njih. Ta pa je brez krogov. Torej je $U \in P$ zgornja meja.« -/
theorem primer3_brez_kroga {W : Type*} (G : SimpleGraph W) (C : Set (SimpleGraph W)) (hP : C ⊆ gozdovi G) (hC : IsChain (· ≤ ·) C) :
    sSup C ∈ gozdovi G ∧ ∀ F ∈ C, F ≤ sSup C :=
  ⟨⟨sSup_le fun _ h => (hP h).1, SimpleGraph.isAcyclic_sSup_of_isAcyclic_directedOn C (fun _ h => (hP h).2) hC.directedOn⟩,
    fun _ h => le_sSup h⟩

example := (primer3_brez_kroga (⊥ : SimpleGraph ℕ) {⊥} (Set.singleton_subset_iff.mpr (primer3_p _).1) (by simp)).2 ⊥ rfl

/-- Primer 3, korak 4: Zornova lema da maksimalni gozd.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3-maksimalni
besedilo: »Po Zornovi lemi obstaja maksimalni gozd $T$.« -/
theorem primer3_maksimalni {W : Type*} (G : SimpleGraph W) : ∃ T, Maximal (· ∈ gozdovi G) T :=
  zorn_le₀ (gozdovi G) fun C hP hC => ⟨sSup C, (primer3_brez_kroga G C hP hC).1, fun _ h => le_sSup h⟩

/-- Pomožno: na poti v G od a do b, ki ju T ne poveže, je cesta med različnima komponentama T.
pomozno -/
theorem cesta {W : Type*} (G T : SimpleGraph W) (hG : G.Connected) (a b : W) (h : ¬ T.Reachable a b) :
    ∃ c d, G.Adj c d ∧ ¬ T.Reachable c d := by
  by_contra hc
  push Not at hc
  obtain ⟨p⟩ := hG a b
  refine h ?_
  induction p with
  | nil => exact .refl _
  | cons e p ih => exact (hc _ _ e).trans (ih fun k => h ((hc _ _ e).trans k))

example := cesta (⊤ : SimpleGraph (Fin 2)) ⊥ SimpleGraph.connected_top 0 1 (by simp)

/-- Primer 3, korak 5: na poti od a do b je cesta med različnima komponentama; cesta med ločenima komponentama gozda ne naredi kroga, zato maksimalni gozd poveže vse.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3-protislovje
besedilo: »Recimo, da $T$ ne poveže krajev $a$ in $b$. Na poti od $a$ do $b$ v $G$ je cesta $e$, ki povezuje dve različni komponenti $T$ (dela omrežja, ki ju ceste iz $T$ med sabo ne povežejo). Ker $e$ združi dve ločeni komponenti, gozd $T \cup \{e\}$ ostane brez kroga in je večji od $T$, kar je protislovje.« -/
theorem primer3_protislovje {W : Type*} (G : SimpleGraph W) (hG : G.Connected) (T : SimpleGraph W) (hT : Maximal (· ∈ gozdovi G) T) :
    (∀ a b, ¬ T.Reachable a b → ∃ c d, G.Adj c d ∧ ¬ T.Reachable c d) ∧
    (∀ a b, G.Adj a b → ¬ T.Reachable a b → T ⊔ SimpleGraph.edge a b ∈ gozdovi G ∧ T < T ⊔ SimpleGraph.edge a b) ∧
    ∀ a b, T.Reachable a b := by
  refine ⟨cesta G T hG, fun a b hab h => ⟨⟨sup_le hT.prop.1 ?_, hT.prop.2.sup_edge_of_not_reachable h⟩, ?_⟩, fun a b => ?_⟩
  · intro x y hxy
    rw [SimpleGraph.edge_adj] at hxy
    rcases hxy.1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hab
    · exact hab.symm
  · refine lt_of_le_of_ne le_sup_left fun he => h (SimpleGraph.Adj.reachable ?_)
    rw [he]
    exact .inr (by rw [SimpleGraph.edge_adj]; exact ⟨.inl ⟨rfl, rfl⟩, hab.ne⟩)
  · have := G.reachable_eq_of_maximal_isAcyclic T hT
    rw [this]
    exact hG a b

example := primer3_protislovje (⊥ : SimpleGraph Unit) (hG := ⟨fun _ _ => .rfl⟩) (T := ⊥) (hT := ⟨(primer3_p _).1, fun _ h _ => h.1⟩)

/-- Primer 3, odgovor: vsak povezan graf (tudi neskončen) ima vpeto drevo.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-3
besedilo: »maksimalni gozd $T$ poveže vse kraje in nima krogov, torej je vpeto drevo.« -/
theorem primer3 {W : Type*} (G : SimpleGraph W) (hG : G.Connected) : ∃ T ≤ G, T.IsAcyclic ∧ (∀ a b, T.Reachable a b) ∧ T.IsTree := by
  obtain ⟨T, hT⟩ := primer3_maksimalni G
  have h := (primer3_protislovje G hG T hT).2.2
  have := hG.nonempty
  exact ⟨T, hT.prop.1, hT.prop.2, h, ⟨⟨h⟩, hT.prop.2⟩⟩

example := primer3 (⊥ : SimpleGraph Unit) ⟨fun _ _ => .rfl⟩

/-! ## Primer 4 -/

/-- Primer 4, pravilo.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-4-pravilo
besedilo: »$a + S(b) = S(a + b)$« -/
theorem primer4_pravilo (a b : ℕ) : a + Nat.succ b = Nat.succ (a + b) := rfl

/-- Primer 4, korak 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-4-prvi
besedilo: »Drugi sumand zapišemo kot naslednika: $2 + 2 = 2 + S(1) = S(2 + 1)$.« -/
theorem primer4_prvi : 2 + 2 = 2 + Nat.succ 1 ∧ 2 + Nat.succ 1 = Nat.succ (2 + 1) := ⟨rfl, rfl⟩

/-- Primer 4, korak 2.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-4-drugi
besedilo: »Enako za $1$: $2 + 1 = 2 + S(0) = S(2 + 0)$.« -/
theorem primer4_drugi : 2 + 1 = 2 + Nat.succ 0 ∧ 2 + Nat.succ 0 = Nat.succ (2 + 0) := ⟨rfl, rfl⟩

/-- Primer 4, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#primer-4
besedilo: »$2 + 0 = 2$, torej $2 + 1 = S(2) = 3$ in $2 + 2 = S(3) = 4$.« -/
theorem primer4 : 2 + 0 = 2 ∧ 2 + 1 = Nat.succ 2 ∧ Nat.succ 2 = 3 ∧ 2 + 2 = Nat.succ 3 ∧ Nat.succ 3 = 4 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ## Pogoste napake -/

/-- Prvih n in zadnjih n od n + 1 avtobusov se prekriva natanko za n ≥ 2, pri n = 1 torej ne.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#napaka-avtobusi
besedilo: »Pri $n = 1$ se skupini z enim avtobusom ne prekrivata« -/
theorem napaka_avtobusi : (∀ n : ℕ, (Finset.range n ∩ Finset.Ico 1 (n + 1)).Nonempty ↔ 2 ≤ n) ∧
    Finset.range 1 ∩ Finset.Ico 1 (1 + 1) = ∅ := by
  refine ⟨fun n => ⟨fun ⟨x, hx⟩ => ?_, fun h => ⟨1, ?_⟩⟩, by decide⟩
  · simp at hx; omega
  · simp; omega

/-- Korak brez baze: za P(n): n = n + 1 korak velja, trditev pa za noben n.
izpolnljivo: ročno – predpostavka n = n + 1 je namenoma neizpolnljiva, ravno to je napaka brez baze.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#napaka-baza
besedilo: »Korak $P(n) \Rightarrow P(n+1)$ brez $P(0)$ ne dokaže ničesar: »$n = n + 1$« bi iz sebe izpeljal $n + 1 = n + 2$.« -/
theorem napaka_baza : (∀ n : ℕ, n = n + 1 → n + 1 = n + 2) ∧ ∀ n : ℕ, n ≠ n + 1 := ⟨fun n h => by omega, fun n => by omega⟩

/-- Končna izbira.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#napaka-izbira
besedilo: »Za končno mnogo nepraznih množic izbirna funkcija obstaja« -/
theorem napaka_izbira {α : Type*} (n : ℕ) (A : Fin n → Set α) (h : ∀ i, (A i).Nonempty) :
    ∃ f : Fin n → α, ∀ i, f i ∈ A i := koncna_izbira n A h

example := napaka_izbira 1 (fun _ => ({0} : Set ℕ)) fun _ => ⟨0, rfl⟩

/-- Največji element je edini maksimalni; več maksimalnih pomeni, da največjega ni.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#napaka-najvecji
besedilo: »V Hassejevem diagramu je lahko več vrhov. Največji obstaja le, če je maksimalni en sam in so vsi pod njim.« -/
theorem napaka_najvecji {P : Type*} [PartialOrder P] : (∀ g : P, (∀ x, x ≤ g) → ∀ m, IsMax m ↔ m = g) ∧
    ((∃ a b : P, a ≠ b ∧ IsMax a ∧ IsMax b) → ¬ ∃ g : P, ∀ x, x ≤ g) := by
  have h : ∀ g : P, (∀ x, x ≤ g) → ∀ m, IsMax m ↔ m = g := fun g hg m =>
    ⟨fun hm => le_antisymm (hg m) (hm (hg m)), fun hm _ _ => hm ▸ hg _⟩
  refine ⟨h, fun ⟨a, b, hab, ha, hb⟩ ⟨g, hg⟩ => hab ?_⟩
  rw [(h g hg a).mp ha, (h g hg b).mp hb]

example := (napaka_najvecji (P := Unit)).1 () fun _ => le_rfl

/-- Zgornja meja mora biti v P: odsek {0, 1, 2, …} ima v ℕ ∪ {∞} mejo, v ℕ pa ne.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#napaka-meja
besedilo: »Pri Zornu ni dovolj, da ima veriga mejo »nekje«; ležati mora v $P$.« -/
theorem napaka_meja : (∃ m : ℕ∞, ∀ n : ℕ, (n : ℕ∞) ≤ m) ∧ (¬ ∃ m : ℕ, ∀ n : ℕ, n ≤ m) ∧ ¬ ∃ m : ℕ, IsMax m :=
  ⟨⟨⊤, fun _ => le_top⟩, omega_veriga.2.1, fun ⟨m, h⟩ => absurd (h (Nat.le_succ m)) (by omega)⟩

/-! ## Povzetek -/

/-- Povzetek 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#povzetek-stevila
besedilo: »Von Neumannova števila: $0 = \emptyset$, $S(n) = n \cup \{n\}$; število $n$ je množica $\{0, \ldots, n-1\}$.« -/
theorem povzetek_stevila (n : ℕ) : (vN 0 : ZFSet.{u}) = ∅ ∧ (vN (n + 1) : ZFSet.{u}) = vN n ∪ {vN n} ∧
    ∀ x : ZFSet.{u}, x ∈ vN n ↔ ∃ m < n, x = vN m := ⟨rfl, rfl, vsi_prejsnji n⟩

/-- Povzetek 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#povzetek-omega
besedilo: »$\omega$ je najmanjša induktivna množica; v njej veljajo Peanovi aksiomi, indukcija sledi iz minimalnosti.« -/
theorem povzetek_omega : Ind (ω.{u}) ∧ (∀ A : ZFSet.{u}, Ind A → ω ⊆ A) ∧ (∀ n : ZFSet.{u}, S n ≠ ∅) ∧
    (∀ m n : ZFSet.{u}, S m = S n → m = n) ∧ ∀ A : ZFSet.{u}, A ⊆ ω → Ind A → A = ω :=
  ⟨om_naj.1, om_naj.2, peano_3, peano_4, peano_rekurzija.1⟩

example := povzetek_omega.2.1 ω om_naj.1

/-- Povzetek 5: izbirna funkcija.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#povzetek-izbira
besedilo: »vsaka družina nepraznih množic ima izbirno funkcijo.« -/
theorem povzetek_izbira : (∀ F : ZFSet.{u}, ∅ ∉ F → ∃ f : ZFSet.{u}, (∀ p ∈ f, ∃ A ∈ F, ∃ y ∈ A, p = ZFSet.pair A y) ∧
      ∀ A ∈ F, ∃ y ∈ A, ∀ z, ZFSet.pair A z ∈ f ↔ z = y) ∧
    ∀ (J α : Type u) (A : J → Set α), (∀ i, (A i).Nonempty) → ∃ f : J → α, ∀ i, f i ∈ A i := izbira

example := povzetek_izbira.2 ℕ ℕ (fun n => {n}) fun n => Set.singleton_nonempty n

/-- Povzetek 6: Zornova lema.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#povzetek-zorn
besedilo: »neprazna delno urejena množica, v kateri ima vsaka veriga zgornjo mejo v $P$, ima maksimalni element.« -/
theorem povzetek_zorn {P : Type*} [PartialOrder P] [Nonempty P]
    (h : ∀ C : Set P, IsChain (· ≤ ·) C → ∃ m, ∀ x ∈ C, x ≤ m) : ∃ m : P, IsMax m := zorn_le fun C hC => h C hC

example := povzetek_zorn (P := Unit) fun _ _ => ⟨(), fun _ _ => le_rfl⟩

/-! ## Naloga 1 -/

/-- Naloga 1, korak 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-mnozenje
besedilo: »(a) Množenje razvijemo do baze: $2 \cdot 3 = 2 \cdot 2 + 2$, $2 \cdot 2 = 2 \cdot 1 + 2$, $2 \cdot 1 = 2 \cdot 0 + 2 = 0 + 2$.« -/
theorem naloga1_mnozenje : 2 * 3 = 2 * 2 + 2 ∧ 2 * 2 = 2 * 1 + 2 ∧ 2 * 1 = 2 * 0 + 2 ∧ 2 * 0 + 2 = 0 + 2 := ⟨rfl, rfl, rfl, rfl⟩

/-- Naloga 1, korak 2.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-dvakrat-ena
besedilo: »$0 + 2 = S(0 + 1) = S(S(0 + 0)) = S(S(0)) = 2$, torej $2 \cdot 1 = 2$.« -/
theorem naloga1_dvakrat_ena : 0 + 2 = Nat.succ (0 + 1) ∧ Nat.succ (0 + 1) = Nat.succ (Nat.succ (0 + 0)) ∧
    Nat.succ (Nat.succ (0 + 0)) = Nat.succ (Nat.succ 0) ∧ Nat.succ (Nat.succ 0) = 2 ∧ 2 * 1 = 2 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Naloga 1, korak 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-dvakrat-dva
besedilo: »$2 \cdot 2 = 2 + 2 = S(2 + 1) = S(S(2 + 0)) = S(S(2)) = 4$.« -/
theorem naloga1_dvakrat_dva : 2 * 2 = 2 + 2 ∧ 2 + 2 = Nat.succ (2 + 1) ∧ Nat.succ (2 + 1) = Nat.succ (Nat.succ (2 + 0)) ∧
    Nat.succ (Nat.succ (2 + 0)) = Nat.succ (Nat.succ 2) ∧ Nat.succ (Nat.succ 2) = 4 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Naloga 1, korak 4.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-dvakrat-tri
besedilo: »$2 \cdot 3 = 4 + 2 = S(4 + 1) = S(S(4 + 0)) = S(S(4)) = 6$.« -/
theorem naloga1_dvakrat_tri : 2 * 3 = 4 + 2 ∧ 4 + 2 = Nat.succ (4 + 1) ∧ Nat.succ (4 + 1) = Nat.succ (Nat.succ (4 + 0)) ∧
    Nat.succ (Nat.succ (4 + 0)) = Nat.succ (Nat.succ 4) ∧ Nat.succ (Nat.succ 4) = 6 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Naloga 1, korak 5: baza, korak in sklep.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-nic
besedilo: »(b) Trditev $0 + a = a$ dokažemo z indukcijo po $a$. Baza: $0 + 0 = 0$ po pravilu $a + 0 = a$. Korak: če je $0 + a = a$, je $0 + S(a) = S(0 + a) = S(a)$.« -/
theorem naloga1_nic : 0 + 0 = 0 ∧ (∀ a : ℕ, 0 + a = a → 0 + Nat.succ a = Nat.succ (0 + a) ∧ Nat.succ (0 + a) = Nat.succ a) ∧
    ∀ a : ℕ, 0 + a = a := by
  have h : ∀ a : ℕ, 0 + a = a → 0 + Nat.succ a = Nat.succ (0 + a) ∧ Nat.succ (0 + a) = Nat.succ a :=
    fun a ih => ⟨rfl, congrArg Nat.succ ih⟩
  exact ⟨rfl, h, fun a => Nat.rec rfl (fun a ih => (h a ih).1.trans (h a ih).2) a⟩

example := naloga1_nic.2.1 0 rfl

/-- Naloga 1, korak 6.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-baza
besedilo: »Trditev $S(a) + b = S(a + b)$ dokažemo pri poljubnem, a izbranem $a$ z indukcijo po $b$. Baza: $S(a) + 0 = S(a) = S(a + 0)$.« -/
theorem naloga1_baza (a : ℕ) : Nat.succ a + 0 = Nat.succ a ∧ Nat.succ a = Nat.succ (a + 0) := ⟨rfl, rfl⟩

/-- Naloga 1, korak 7.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-korak
besedilo: »Korak: če je $S(a) + b = S(a + b)$, je $S(a) + S(b) = S(S(a) + b) = S(S(a + b)) = S(a + S(b))$. Prvi in zadnji enačaj sta definicija seštevanja, srednji je indukcijska predpostavka.« -/
theorem naloga1_korak (a b : ℕ) (h : Nat.succ a + b = Nat.succ (a + b)) : Nat.succ a + Nat.succ b = Nat.succ (Nat.succ a + b) ∧
    Nat.succ (Nat.succ a + b) = Nat.succ (Nat.succ (a + b)) ∧ Nat.succ (Nat.succ (a + b)) = Nat.succ (a + Nat.succ b) :=
  ⟨rfl, congrArg Nat.succ h, rfl⟩

example := naloga1_korak 0 0 rfl

/-- S(a) + b = S(a + b), po točkah 6 in 7.
pomozno -/
theorem levi (a b : ℕ) : Nat.succ a + b = Nat.succ (a + b) := by
  induction b with
  | zero => rfl
  | succ b ih => exact (naloga1_korak a b ih).1.trans ((naloga1_korak a b ih).2.1.trans (naloga1_korak a b ih).2.2)

/-- Naloga 1, korak 8.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-c-baza
besedilo: »(c) Pri izbranem $a$ naredimo indukcijo po $b$. Baza: $a + 0 = a = 0 + a$ po točki 5.« -/
theorem naloga1_c_baza (a : ℕ) : a + 0 = a ∧ a = 0 + a := ⟨rfl, (naloga1_nic.2.2 a).symm⟩

/-- Naloga 1, korak 9.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1-c-korak
besedilo: »Korak: če je $a + b = b + a$, je $a + S(b) = S(a + b) = S(b + a) = S(b) + a$; zadnji enačaj je točka 7 z zamenjanima vlogama črk.« -/
theorem naloga1_c_korak (a b : ℕ) (h : a + b = b + a) : a + Nat.succ b = Nat.succ (a + b) ∧
    Nat.succ (a + b) = Nat.succ (b + a) ∧ Nat.succ (b + a) = Nat.succ b + a := ⟨rfl, congrArg Nat.succ h, (levi b a).symm⟩

example := naloga1_c_korak 0 0 rfl

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-1
besedilo: »Odgovor: $2 \cdot 3 = 6$; po principu indukcije veljata obe pomožni trditvi in iz njiju $a + b = b + a$ za vse $a, b \in \omega$.« -/
theorem naloga1 : 2 * 3 = 6 ∧ (∀ a : ℕ, 0 + a = a) ∧ (∀ a b : ℕ, Nat.succ a + b = Nat.succ (a + b)) ∧ ∀ a b : ℕ, a + b = b + a := by
  refine ⟨rfl, naloga1_nic.2.2, levi, fun a b => ?_⟩
  induction b with
  | zero => exact (naloga1_c_baza a).2
  | succ b ih => exact (naloga1_c_korak a b ih).1.trans ((naloga1_c_korak a b ih).2.1.trans (naloga1_c_korak a b ih).2.2)

/-! ## Naloga 2 -/

section primerljivost

variable {α β : Type*}

/-- Delna injektivna preslikava A → B kot množica parov. -/
structure DI (f : Set (α × β)) : Prop where
  /-- f je preslikava -/
  pre : ∀ x y y', (x, y) ∈ f → (x, y') ∈ f → y = y'
  /-- f je injektivna -/
  inj : ∀ x x' y, (x, y) ∈ f → (x', y) ∈ f → x = x'

/-- Naloga 2, korak 2: prazna preslikava je v P.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-prazna
besedilo: »$P$ ni prazna: prazna preslikava $\emptyset$ (z $D_\emptyset = \emptyset$) je injektivna, torej $\emptyset \in P$.« -/
theorem naloga2_prazna : DI (∅ : Set (α × β)) := ⟨fun _ _ _ h => absurd h (Set.notMem_empty _), fun _ _ _ h => absurd h (Set.notMem_empty _)⟩

/-- Para iz unije verige ležita v istem členu.
pomozno -/
theorem isti_clen {γ : Type*} (C : Set (Set γ)) (hC : IsChain (· ⊆ ·) C) (p q : γ) (hp : p ∈ ⋃₀ C) (hq : q ∈ ⋃₀ C) :
    ∃ f ∈ C, p ∈ f ∧ q ∈ f := by
  obtain ⟨f, hf, hp⟩ := hp
  obtain ⟨g, hg, hq⟩ := hq
  rcases hC.total hf hg with h | h
  · exact ⟨g, hg, h hp, hq⟩
  · exact ⟨f, hf, hp, h hq⟩

/-- Naloga 2, korak 3: unija verige je preslikava.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-unija
besedilo: »Naj bo $\mathcal{C} \subseteq P$ veriga in $U = \bigcup \mathcal{C}$. Pokažimo, da je $U$ preslikava: če sta $(x, y), (x, y') \in U$, ležita para v členih $f, g \in \mathcal{C}$. Ker sta primerljiva, sta oba para v večjem od njiju, ta pa je preslikava, zato $y = y'$.« -/
theorem naloga2_unija (C : Set (Set (α × β))) (hP : ∀ f ∈ C, DI f) (hC : IsChain (· ⊆ ·) C) (x : α) (y y' : β)
    (h : (x, y) ∈ ⋃₀ C) (h' : (x, y') ∈ ⋃₀ C) : y = y' := by
  obtain ⟨f, hf, h1, h2⟩ := isti_clen C hC _ _ h h'
  exact (hP f hf).pre x y y' h1 h2

/-- Enočlena preslikava.
pomozno -/
theorem di_ena (a : α) (b : β) : DI ({(a, b)} : Set (α × β)) :=
  ⟨fun x y y' h h' => by simp at h h'; rw [h.2, h'.2], fun x x' y h h' => by simp at h h'; rw [h.1, h'.1]⟩

example := naloga2_unija {({(0, 1)} : Set (ℕ × ℕ))} (by rintro f rfl; exact di_ena 0 1) (by simp) 0 1 1 (by simp) (by simp)

/-- Naloga 2, korak 4: unija je v P in je zgornja meja.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-injektivna
besedilo: »$U$ je injektivna z enakim sklepom: para $(x, y), (x', y) \in U$ ležita v istem členu verige, ki je injektiven, zato $x = x'$. Torej je $U \in P$ in je zgornja meja verige $\mathcal{C}$.« -/
theorem naloga2_injektivna (C : Set (Set (α × β))) (hP : ∀ f ∈ C, DI f) (hC : IsChain (· ⊆ ·) C) :
    DI (⋃₀ C) ∧ ∀ f ∈ C, f ⊆ ⋃₀ C := by
  refine ⟨⟨fun x y y' => naloga2_unija C hP hC x y y', fun x x' y h h' => ?_⟩, fun f hf => Set.subset_sUnion_of_mem hf⟩
  obtain ⟨f, hf, h1, h2⟩ := isti_clen C hC _ _ h h'
  exact (hP f hf).inj x x' y h1 h2

example := naloga2_injektivna {({(0, 1)} : Set (ℕ × ℕ))} (by rintro f rfl; exact di_ena 0 1) (by simp)

/-- Naloga 2, korak 5.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-maksimalni
besedilo: »Predpostavki Zornove leme sta izpolnjeni, zato ima $P$ maksimalni element $f$ z definicijskim območjem $D_f$ in zalogo vrednosti $Z_f = f(D_f)$.« -/
theorem naloga2_maksimalni : ∃ f : Set (α × β), Maximal DI f :=
  zorn_subset {f | DI f} fun C hP hC => ⟨⋃₀ C, (naloga2_injektivna C (fun _ h => hP h) hC).1,
    (naloga2_injektivna C (fun _ h => hP h) hC).2⟩

/-- Naloga 2, korak 6: f ∪ {(a, b)} je večja delna injekcija; maksimalna zato izčrpa A ali B.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-razsiritev
besedilo: »Recimo, da je $D_f \neq A$ in $Z_f \neq B$. Izberemo $a \in A \setminus D_f$ in $b \in B \setminus Z_f$ (ena sama izbira, zanjo AC ni potreben). Tedaj je $f \cup \{(a, b)\}$ injektivna preslikava, ki je strogo večja od $f$. To je v protislovju z maksimalnostjo.« -/
theorem naloga2_razsiritev (f : Set (α × β)) (hf : DI f) (a : α) (b : β) (ha : ∀ y, (a, y) ∉ f) (hb : ∀ x, (x, b) ∉ f) :
    DI (f ∪ {(a, b)}) ∧ f ⊂ f ∪ {(a, b)} ∧ ¬ Maximal DI f := by
  have h1 : DI (f ∪ {(a, b)}) := by
    refine ⟨fun x y y' h h' => ?_, fun x x' y h h' => ?_⟩ <;> simp only [Set.union_singleton, Set.mem_insert_iff, Prod.mk.injEq] at h h'
    · rcases h with ⟨rfl, rfl⟩ | h <;> rcases h' with ⟨h1, rfl⟩ | h'
      · rfl
      · exact absurd h' (ha _)
      · exact absurd (h1 ▸ h) (ha _)
      · exact hf.pre x y y' h h'
    · rcases h with ⟨rfl, rfl⟩ | h <;> rcases h' with ⟨rfl, h1⟩ | h'
      · rfl
      · exact absurd h' (hb _)
      · exact absurd (h1 ▸ h) (hb _)
      · exact hf.inj x x' y h h'
  have h2 : f ⊂ f ∪ {(a, b)} := ⟨Set.subset_union_left, fun h => ha b (h (.inr rfl))⟩
  exact ⟨h1, h2, fun hm => h2.2 (hm.le_of_ge h1 h2.1)⟩

example := naloga2_razsiritev {((0 : ℕ), (1 : ℕ))} (di_ena 0 1) 5 6 (by simp) (by simp)

/-- Naloga 2, korak 7: maksimalna f da injekcijo A → B ali B → A.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2-sklep
besedilo: »Torej je $D_f = A$ ali $Z_f = B$. V prvem primeru je $f\colon A \to B$ injektivna. V drugem je $f\colon D_f \to B$ bijekcija, zato je $f^{-1}\colon B \to D_f \subseteq A$ injektivna preslikava $B \to A$.« -/
theorem naloga2_sklep (f : Set (α × β)) (hf : Maximal DI f) : ((∀ a, ∃ b, (a, b) ∈ f) ∨ ∀ b, ∃ a, (a, b) ∈ f) ∧
    ((∀ a, ∃ b, (a, b) ∈ f) → ∃ g : α → β, Function.Injective g ∧ ∀ a, (a, g a) ∈ f) ∧
    ((∀ b, ∃ a, (a, b) ∈ f) → ∃ g : β → α, Function.Injective g ∧ ∀ b, (g b, b) ∈ f) := by
  refine ⟨?_, fun h => ?_, fun h => ?_⟩
  · by_contra hc
    push Not at hc
    obtain ⟨⟨a, ha⟩, b, hb⟩ := hc
    exact (naloga2_razsiritev f hf.prop a b ha hb).2.2 hf
  · choose g hg using h
    exact ⟨g, fun x y hxy => hf.prop.inj x y (g x) (hg x) (hxy ▸ hg y), hg⟩
  · choose g hg using h
    exact ⟨g, fun x y hxy => hf.prop.pre (g x) x y (hg x) (hxy ▸ hg y), hg⟩

example := naloga2_sklep _ (naloga2_maksimalni (α := ℕ) (β := ℕ)).choose_spec

/-- Naloga 2, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-2
besedilo: »vedno obstaja injekcija $A \to B$ ali injekcija $B \to A$.« -/
theorem naloga2 : (∃ g : α → β, Function.Injective g) ∨ ∃ g : β → α, Function.Injective g := by
  obtain ⟨f, hf⟩ := naloga2_maksimalni (α := α) (β := β)
  obtain ⟨h, h1, h2⟩ := naloga2_sklep f hf
  rcases h with h | h
  · obtain ⟨g, hg, _⟩ := h1 h; exact .inl ⟨g, hg⟩
  · obtain ⟨g, hg, _⟩ := h2 h; exact .inr ⟨g, hg⟩

end primerljivost

/-! ## Naloga 3 -/

/-- Naloga 3, aksiom.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-aksiom
besedilo: »Aksiom regularnosti: vsaka neprazna množica $A$ ima element $x \in A$, za katerega je $x \cap A = \emptyset$.« -/
theorem naloga3_aksiom (A : ZFSet.{u}) (hA : A ≠ ∅) : ∃ x ∈ A, x ∩ A = ∅ := regularnost A hA

example := naloga3_aksiom {∅} ena_ne

/-- Naloga 3 (a), iz regularnosti za A = {x}.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-a
besedilo: »(a) Recimo, da je $x \in x$. Po aksiomu para obstaja $A = \{x\}$. Njen edini element je $x$, zanj pa je $x \in x \cap A$, torej $x \cap A \neq \emptyset$. To nasprotuje regularnosti, zato $x \notin x$.« -/
theorem naloga3_a (x : ZFSet.{u}) : (∀ y, y ∈ ({x} : ZFSet.{u}) ↔ y = x) ∧ (x ∈ x ↔ x ∈ x ∩ {x}) ∧ x ∉ x := by
  have h : x ∈ x ↔ x ∈ x ∩ {x} := by rw [ZFSet.mem_inter, ZFSet.mem_singleton]; simp
  refine ⟨fun _ => ZFSet.mem_singleton, h, fun hx => ?_⟩
  have h0 : ({x} : ZFSet.{u}) ≠ ∅ := fun h0 => by
    have h1 : x ∈ ({x} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [h0] at h1
    exact ZFSet.notMem_empty _ h1
  obtain ⟨y, hy, he⟩ := naloga3_aksiom {x} h0
  rw [ZFSet.mem_singleton.mp hy] at he
  exact ZFSet.notMem_empty x (he ▸ h.mp hx)

/-- Naloga 3 (b), iz regularnosti za A = {x, y}: oba preseka z A bi bila neprazna.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-b
besedilo: »(b) Recimo, da je $x \in y$ in $y \in x$. Vzemimo $A = \{x, y\}$. Tedaj je $y \in x \cap A$ in $x \in y \cap A$, zato noben element $A$ nima praznega preseka z $A$. Protislovje.« -/
theorem naloga3_b (x y : ZFSet.{u}) : ((y ∈ x → y ∈ x ∩ {x, y}) ∧ (x ∈ y → x ∈ y ∩ {x, y})) ∧
    (∃ z ∈ ({x, y} : ZFSet.{u}), z ∩ {x, y} = ∅) ∧ ¬ (x ∈ y ∧ y ∈ x) := by
  refine ⟨⟨fun h => ZFSet.mem_inter.2 ⟨h, by simp⟩, fun h => ZFSet.mem_inter.2 ⟨h, by simp⟩⟩,
    naloga3_aksiom {x, y} fun h0 => ZFSet.notMem_empty x (h0 ▸ ZFSet.mem_pair.mpr (.inl rfl)), ?_⟩
  rintro ⟨h1, h2⟩
  have hx : x ∈ ({x, y} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inl rfl)
  have hy : y ∈ ({x, y} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inr rfl)
  obtain ⟨z, hz, he⟩ := naloga3_aksiom {x, y} fun h0 => ZFSet.notMem_empty x (h0 ▸ hx)
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ZFSet.notMem_empty y (he ▸ ZFSet.mem_inter.mpr ⟨h2, hy⟩)
  · exact ZFSet.notMem_empty x (he ▸ ZFSet.mem_inter.mpr ⟨h1, hx⟩)

example := (naloga3_b {∅} (∅ : ZFSet.{u})).1.1 (by simp)

/-- Naloga 3 (c).
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-c
besedilo: »(c) Po definiciji je $n \in n \cup \{n\} = S(n)$. Če bi bilo $S(n) = n$, bi veljalo $n \in n$, kar nasprotuje točki (a).« -/
theorem naloga3_c (n : ZFSet.{u}) : n ∈ S n ∧ S n ≠ n := by
  have h : n ∈ S n := (mem_S n n).mpr (.inr rfl)
  exact ⟨h, fun he => (naloga3_a n).2.2 (by rw [he] at h; exact h)⟩

/-- Naloga 3 (d), z regularnostjo.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-d-regularnost
besedilo: »(d) Z regularnostjo: če bi množica vseh množic $V$ obstajala, bi bila tudi sama množica, torej $V \in V$, kar nasprotuje točki (a).« -/
theorem naloga3_d_regularnost : ¬ ∃ V : ZFSet.{u}, ∀ x, x ∈ V := fun ⟨V, h⟩ => (naloga3_a V).2.2 (h V)

/-- Naloga 3 (d), s separacijo (brez regularnosti).
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3-d-separacija
besedilo: »S separacijo: iz $V$ bi dobili množico $R = \{x \in V : x \notin x\}$. Ker je $R \in V$, velja $R \in R$ natanko tedaj, ko $R \notin R$. To je protislovje (Russellov paradoks), zato $V$ ne obstaja.« -/
theorem naloga3_d_separacija : (∀ V R : ZFSet.{u}, (∀ x, x ∈ R ↔ x ∈ V ∧ x ∉ x) → (R ∈ V → (R ∈ R ↔ R ∉ R)) ∧ R ∉ V) ∧
    ¬ ∃ V : ZFSet.{u}, ∀ x, x ∈ V := ⟨russell.2, russell.1⟩

example := naloga3_d_separacija.1 (vN 0) (vN 0) (by simp [vN])

/-- Naloga 3, sklep.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#naloga-3
besedilo: »nobena množica ni element same sebe in naslednik je vedno nova množica.« -/
theorem naloga3 (n : ZFSet.{u}) : n ∉ n ∧ ∀ m : ℕ, ∀ k ≤ m, (vN (m + 1) : ZFSet.{u}) ≠ vN k :=
  ⟨(naloga3_a n).2.2, fun m k hk h => by have := vN_inj h; omega⟩

example := (naloga3 (∅ : ZFSet.{0})).2 0 0 le_rfl

/-! ## Bolj natančno -/

/-- Indukcija v ω iz preseka.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#indukcija-omega
besedilo: »**Indukcija v $\omega$.** Naj bo $A \subseteq \omega$ induktivna. Ker je $\omega$ presek vseh induktivnih podmnožic izbrane induktivne množice $I$ in je $A \subseteq I$ ena izmed njih, je $\omega \subseteq A$, torej $A = \omega$.« -/
theorem indukcija_omega (I A : ZFSet.{u}) (hI : Ind I) (hA : A ⊆ ω) (hA' : Ind A) : A ⊆ I ∧ ω ⊆ A ∧ A = ω :=
  ⟨fun _ h => om_naj.2 I hI (hA h), om_naj.2 A hA', peano_5 A hA hA'.1 hA'.2⟩

example := indukcija_omega ω ω om_naj.1 (fun _ h => h) om_naj.1

section zornAC

variable {J α : Type*} (A : J → Set α)

/-- Delna izbirna funkcija družine A kot množica parov. -/
structure DIz (f : Set (J × α)) : Prop where
  /-- f je preslikava -/
  pre : ∀ i x x', (i, x) ∈ f → (i, x') ∈ f → x = x'
  /-- f(i) ∈ A_i -/
  izb : ∀ i x, (i, x) ∈ f → x ∈ A i

/-- Zorn ⇒ AC: prazna je v P, unija verige je v P, maksimalna je definirana povsod in da izbirno funkcijo.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#zorn-ac
besedilo: »Naj bo $\{A_i\}_{i \in J}$ družina nepraznih množic. $P$ naj bodo delne izbirne funkcije $f$ (definirane na delu $J$, $f(i) \in A_i$), urejene z razširitvijo ($f \subseteq g$). $\emptyset \in P$; unija verige je spet delna izbirna funkcija, zato zgornja meja. Maksimalna $f$ je definirana na vsem $J$: sicer bi pri manjkajočem $i$ dodali kak $a \in A_i$ in $f$ razširili.« -/
theorem zorn_ac (hA : ∀ i, (A i).Nonempty) : DIz A ∅ ∧
    (∀ C : Set (Set (J × α)), (∀ f ∈ C, DIz A f) → IsChain (· ⊆ ·) C → DIz A (⋃₀ C) ∧ ∀ f ∈ C, f ⊆ ⋃₀ C) ∧
    (∀ f, Maximal (DIz A) f → ∀ i, ∃ x, (i, x) ∈ f) ∧ ∃ g : J → α, ∀ i, g i ∈ A i := by
  have h1 : DIz A ∅ := ⟨fun _ _ _ h => absurd h (Set.notMem_empty _), fun _ _ h => absurd h (Set.notMem_empty _)⟩
  have h2 : ∀ C : Set (Set (J × α)), (∀ f ∈ C, DIz A f) → IsChain (· ⊆ ·) C → DIz A (⋃₀ C) ∧ ∀ f ∈ C, f ⊆ ⋃₀ C := by
    intro C hP hC
    refine ⟨⟨fun i x x' h h' => ?_, fun i x ⟨f, hf, h⟩ => (hP f hf).izb i x h⟩, fun f hf => Set.subset_sUnion_of_mem hf⟩
    obtain ⟨f, hf, h3, h4⟩ := isti_clen C hC _ _ h h'
    exact (hP f hf).pre i x x' h3 h4
  have h3 : ∀ f, Maximal (DIz A) f → ∀ i, ∃ x, (i, x) ∈ f := by
    intro f hf i
    by_contra hc
    push Not at hc
    obtain ⟨a, ha⟩ := hA i
    have h4 : DIz A (insert (i, a) f) := by
      refine ⟨fun j x x' h h' => ?_, fun j x h => ?_⟩ <;> simp only [Set.mem_insert_iff, Prod.mk.injEq] at *
      · rcases h with ⟨rfl, rfl⟩ | h <;> rcases h' with ⟨h5, rfl⟩ | h'
        · rfl
        · exact absurd h' (hc _)
        · exact absurd (h5 ▸ h) (hc _)
        · exact hf.prop.pre j x x' h h'
      · rcases h with ⟨rfl, rfl⟩ | h
        · exact ha
        · exact hf.prop.izb j x h
    exact hc a (hf.le_of_ge h4 (Set.subset_insert _ _) (Set.mem_insert _ _))
  refine ⟨h1, h2, h3, ?_⟩
  obtain ⟨f, hf⟩ := zorn_subset {f | DIz A f} fun C hP hC => ⟨⋃₀ C, (h2 C (fun _ h => hP h) hC).1, (h2 C (fun _ h => hP h) hC).2⟩
  choose g hg using h3 f hf
  exact ⟨g, fun i => hf.prop.izb i _ (hg i)⟩

example := zorn_ac (fun n : ℕ => {n}) fun n => Set.singleton_nonempty n

end zornAC

/-! ## Preveri se -/

/-- Kviz 1: potenčna množica.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-potencna
besedilo: »Potenčna množica $\mathcal{P}(A)$ obstaja prav po tem aksiomu ZFC.« -/
theorem kviz_potencna (A : ZFSet.{u}) : ∃ P : ZFSet.{u}, ∀ B, B ∈ P ↔ B ⊆ A := potencna A

/-- Kviz 2: število elementov 3.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-tri
besedilo: »To je število elementov množice $3 = \{0, 1, 2\}$, ne njene potenčne množice.« -/
theorem kviz_tri : (vN 3 : ZFSet.{u}).card = 3 ∧ (vN 3 : ZFSet.{u}) = {vN 0, vN 1, vN 2} ∧
    (ZFSet.powerset (vN 3 : ZFSet.{u})).card ≠ 3 := by
  have h : (vN 3 : ZFSet.{u}).card = 3 := by simpa using vN_card.{u} 3
  refine ⟨h, primer1_tri.2.2, ?_⟩
  rw [ZFSet.card_powerset, vN_card]
  have : (2 : Cardinal.{u}) ^ ((3 : ℕ) : Cardinal.{u}) = ((8 : ℕ) : Cardinal.{u}) := by rw [Cardinal.power_natCast]; norm_num
  rw [this]
  exact_mod_cast (by norm_num : (8 : ℕ) ≠ 3)

/-- Kviz 2: S(3) in potenčna množica.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-stiri
besedilo: »To je $S(3) = \{0, 1, 2, 3\}$; naslednik doda en element, potenčna množica pa vzame vse podmnožice.« -/
theorem kviz_stiri : S (vN 3 : ZFSet.{u}) = {vN 0, vN 1, vN 2, vN 3} ∧ (S (vN 3 : ZFSet.{u})).card = (vN 3 : ZFSet.{u}).card + 1 ∧
    ∀ B : ZFSet.{u}, B ∈ ZFSet.powerset (vN 3) ↔ B ⊆ vN 3 := by
  refine ⟨primer1_stiri.2, ?_, fun _ => ZFSet.mem_powerset⟩
  have h := vN_card.{u} 4
  rw [vN] at h
  rw [h, vN_card]; norm_num

/-- Kviz 2: 2ⁿ podmnožic, ne 2n.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-sest
besedilo: »To je $2 \cdot 3$. Število podmnožic $n$-elementne množice je $2^n$, ne $2n$.« -/
theorem kviz_sest (n : ℕ) : 6 = 2 * 3 ∧ (ZFSet.powerset (vN n : ZFSet.{u})).card = 2 ^ n ∧ 2 ^ 3 ≠ 2 * 3 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [ZFSet.card_powerset, vN_card]; simp

/-- Kviz 2, odgovor.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-osem
besedilo: »$3 = \{0, 1, 2\}$ ima $3$ elemente, zato ima $2^3 = 8$ podmnožic.« -/
theorem kviz_osem : (vN 3 : ZFSet.{u}) = {vN 0, vN 1, vN 2} ∧ (vN 3 : ZFSet.{u}).card = 3 ∧ 2 ^ 3 = 8 ∧
    (ZFSet.powerset (vN 3 : ZFSet.{u})).card = 8 := by
  refine ⟨primer1_tri.2.2, kviz_tri.1, by norm_num, ?_⟩
  rw [ZFSet.card_powerset, vN_card, Cardinal.power_natCast]; norm_num

/-- Kviz 4: indukcija se sme začeti pri 1.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-baza
besedilo: »Baza $n = 1$ je čisto dovoljena; začetek indukcije izberemo sami.« -/
theorem kviz_baza (P : ℕ → Prop) (h1 : P 1) (h : ∀ n, 1 ≤ n → P n → P (n + 1)) : ∀ n, 1 ≤ n → P n :=
  fun n hn => Nat.le_induction h1 h n hn

example := kviz_baza (fun n => 1 ≤ n) le_rfl (fun _ _ h => by omega) 2 (by norm_num)

/-- Kviz 4, odgovor: pri prehodu z 1 na 2 skupini nimata skupnega člana.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-avtobusi
besedilo: »Pri prehodu z $1$ na $2$ sta skupini »prvi« in »zadnji« avtobus brez skupnega člana« -/
theorem kviz_avtobusi : Finset.range 1 = {0} ∧ Finset.Ico 1 2 = {1} ∧ Disjoint (Finset.range 1) (Finset.Ico 1 2) := by decide

/-- Kviz 5: izbor hotelov v 12 krajih.
trditev: UNI-UPFAMNIT-DM1/aksiomi-zfc-in-aksiom-izbire#kviz-hoteli
besedilo: »iz $12$ nepraznih množic izberemo po en element« -/
theorem kviz_hoteli {α : Type*} (A : Fin 12 → Set α) (h : ∀ i, (A i).Nonempty) : ∃ f : Fin 12 → α, ∀ i, f i ∈ A i :=
  koncna_izbira 12 A h

example := kviz_hoteli (fun _ => ({0} : Set ℕ)) fun _ => ⟨0, rfl⟩

end Evklid.Lekcije.UNI_UPFAMNIT_DM1.AksiomiZfcInAksiomIzbire
