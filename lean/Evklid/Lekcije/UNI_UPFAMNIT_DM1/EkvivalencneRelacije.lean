/-
vir: content/lessons/UNI-UPFAMNIT-DM1/ekvivalencne-relacije.md
sha256: 51acce1c2ee9bc7ff0455d179e3f79d3b83a4cf6d482b6efc2c5b0cc95b0d68e
Model: relacija na A je R : α → α → Prop, razred [a] je množica {x | R x a}, faktorska množica je množica razredov, razbitje je
družina podmnožic (`Razb`). Ekvivalence na {1, …, n} so ekvivalence na `Fin n` (element i lekcije je i − 1); štejemo jih prek
kanoničnih predstavnikov (`kan_bijekcija`: vsaka ekvivalenca je jedro natanko ene preslikave na najmanjše predstavnike).
Ulomki Primera 3 so pari celih števil z neničelnim drugim členom; bolnik je predstavljen s svojo skupino (AB0 × Rh).
Ni v Leanu: da rekurzija B_{n+1} = Σ C(n, k) B_k šteje razbitja za poljuben n (dokazano je ujemanje s številom ekvivalenc za n ≤ 5; citat
Naloge 1, korak 2, zato zajema le simetrijo binomskih koeficientov in B₀ = 1), graf relacije in
matrika, program union–find, uporabe v stroki, vprašanja in navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_DM1.EkvivalencneRelacije

/-- Refleksivna relacija. -/
def Ref {α : Type*} (R : α → α → Prop) : Prop := ∀ a, R a a
/-- Simetrična relacija. -/
def Sim {α : Type*} (R : α → α → Prop) : Prop := ∀ a b, R a b → R b a
/-- Antisimetrična relacija. -/
def Anti {α : Type*} (R : α → α → Prop) : Prop := ∀ a b, R a b ∧ R b a → a = b
/-- Tranzitivna relacija. -/
def Tra {α : Type*} (R : α → α → Prop) : Prop := ∀ a b c, R a b ∧ R b c → R a c
/-- Ekvivalenčna relacija. -/
def Ekv {α : Type*} (R : α → α → Prop) : Prop := Ref R ∧ Sim R ∧ Tra R
/-- Delna urejenost. -/
def Del {α : Type*} (R : α → α → Prop) : Prop := Ref R ∧ Anti R ∧ Tra R
/-- Linearna urejenost: delna urejenost, pri kateri sta poljubna elementa primerljiva. -/
def Lin {α : Type*} (R : α → α → Prop) : Prop := Del R ∧ ∀ a b, R a b ∨ R b a
/-- Razred [a] = {x; x ∼ a}. -/
def razred {α : Type*} (R : α → α → Prop) (a : α) : Set α := {x | R x a}
/-- Faktorska množica A/∼: množica vseh razredov. -/
def faktorska {α : Type*} (R : α → α → Prop) : Set (Set α) := Set.range (razred R)
/-- Razbitje: kosi so neprazni, različni kosi so disjunktni, unija je vse. -/
def Razb {α : Type*} (F : Set (Set α)) : Prop :=
  (∀ R ∈ F, R.Nonempty) ∧ (∀ R ∈ F, ∀ S ∈ F, R ≠ S → Disjoint R S) ∧ ⋃₀ F = Set.univ
/-- Relacija »v istem kosu«. -/
def vKosu {α : Type*} (F : Set (Set α)) (x y : α) : Prop := ∃ R ∈ F, x ∈ R ∧ y ∈ R
/-- Relacija na končni množici A ⊆ ℕ, dana s seznamom parov S. -/
def rel (A : Finset ℕ) (S : Finset (ℕ × ℕ)) (a b : A) : Prop := ((a : ℕ), (b : ℕ)) ∈ S

instance (A : Finset ℕ) (S : Finset (ℕ × ℕ)) : DecidableRel (rel A S) :=
  fun a b => inferInstanceAs (Decidable (((a : ℕ), (b : ℕ)) ∈ S))
instance {α : Type*} [Fintype α] (R : α → α → Prop) [DecidableRel R] : Decidable (Ref R) :=
  inferInstanceAs (Decidable (∀ a, R a a))
instance {α : Type*} [Fintype α] (R : α → α → Prop) [DecidableRel R] : Decidable (Sim R) :=
  inferInstanceAs (Decidable (∀ a b, R a b → R b a))
instance {α : Type*} [Fintype α] [DecidableEq α] (R : α → α → Prop) [DecidableRel R] : Decidable (Anti R) :=
  inferInstanceAs (Decidable (∀ a b, R a b ∧ R b a → a = b))
instance {α : Type*} [Fintype α] (R : α → α → Prop) [DecidableRel R] : Decidable (Tra R) :=
  inferInstanceAs (Decidable (∀ a b c, R a b ∧ R b c → R a c))
instance {α : Type*} [Fintype α] (R : α → α → Prop) [DecidableRel R] : Decidable (Ekv R) :=
  inferInstanceAs (Decidable (Ref R ∧ Sim R ∧ Tra R))
instance {α : Type*} [Fintype α] [DecidableEq α] (R : α → α → Prop) [DecidableRel R] : Decidable (Del R) :=
  inferInstanceAs (Decidable (Ref R ∧ Anti R ∧ Tra R))
instance {α : Type*} [Fintype α] [DecidableEq α] (R : α → α → Prop) [DecidableRel R] : Decidable (Lin R) :=
  inferInstanceAs (Decidable (Del R ∧ ∀ a b, R a b ∨ R b a))

variable {α β γ : Type*} {R : α → α → Prop}

/-- Jedro preslikave (relacija »ista slika«) je ekvivalenca.
pomozno -/
theorem ekv_jedro (f : α → β) : Ekv fun a b => f a = f b :=
  ⟨fun _ => rfl, fun _ _ h => h.symm, fun _ _ _ h => h.1.trans h.2⟩

/-- a ∼ b natanko tedaj, ko [a] = [b].
pomozno -/
theorem razred_enak (h : Ekv R) (a b : α) : R a b ↔ razred R a = razred R b := by
  constructor
  · intro hab
    ext x
    exact ⟨fun hx => h.2.2 _ _ _ ⟨hx, hab⟩, fun hx => h.2.2 _ _ _ ⟨hx, h.2.1 _ _ hab⟩⟩
  · intro hab
    have h1 : a ∈ razred R a := h.1 a
    rw [hab] at h1; exact h1

/-- Razreda sta enaka ali disjunktna.
pomozno -/
theorem enaka_ali_disjunktna (h : Ekv R) (a b : α) :
    razred R a = razred R b ∨ Disjoint (razred R a) (razred R b) := by
  by_cases hab : Disjoint (razred R a) (razred R b)
  · exact Or.inr hab
  · obtain ⟨c, hca, hcb⟩ := Set.not_disjoint_iff.mp hab
    exact Or.inl ((razred_enak h a b).mp (h.2.2 _ _ _ ⟨h.2.1 _ _ hca, hcb⟩))

/-- Faktorska množica je razbitje.
pomozno -/
theorem faktorska_razb (h : Ekv R) : Razb (faktorska R) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩; exact ⟨a, h.1 a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact (enaka_ali_disjunktna h a b).resolve_left hab
  · exact Set.eq_univ_of_forall fun a => ⟨razred R a, ⟨a, rfl⟩, h.1 a⟩

/-- Kosa s skupnim elementom sta enaka.
pomozno -/
theorem isti_kos {F : Set (Set α)} (hF : Razb F) {R S : Set α} (hR : R ∈ F) (hS : S ∈ F) {x : α} (hx : x ∈ R)
    (hx' : x ∈ S) : R = S := by
  by_contra hne
  exact Set.disjoint_left.mp (hF.2.1 R hR S hS hne) hx hx'

/-- Relacija »v istem kosu« je ekvivalenca.
pomozno -/
theorem vKosu_ekv {F : Set (Set α)} (hF : Razb F) : Ekv (vKosu F) := by
  refine ⟨fun a => ?_, fun a b ⟨R, hR, ha, hb⟩ => ⟨R, hR, hb, ha⟩, ?_⟩
  · have ha : a ∈ ⋃₀ F := by rw [hF.2.2]; exact Set.mem_univ a
    obtain ⟨R, hR, ha⟩ := ha
    exact ⟨R, hR, ha, ha⟩
  · rintro a b c ⟨⟨R, hR, ha, hb⟩, S, hS, hb', hc⟩
    obtain rfl := isti_kos hF hR hS hb hb'
    exact ⟨R, hR, ha, hc⟩

/-- Razred elementa a je kos, ki vsebuje a.
pomozno -/
theorem razred_je_kos {F : Set (Set α)} (hF : Razb F) {R : Set α} (hR : R ∈ F) {a : α} (ha : a ∈ R) :
    razred (vKosu F) a = R := by
  ext x
  constructor
  · rintro ⟨S, hS, hx, ha'⟩
    rw [isti_kos hF hR hS ha ha']; exact hx
  · intro hx; exact ⟨R, hR, hx, ha⟩

/-- Razredi relacije »v istem kosu« so ravno kosi.
pomozno -/
theorem faktorska_vKosu {F : Set (Set α)} (hF : Razb F) : faktorska (vKosu F) = F := by
  ext S
  constructor
  · rintro ⟨a, rfl⟩
    have ha : a ∈ ⋃₀ F := by rw [hF.2.2]; exact Set.mem_univ a
    obtain ⟨R, hR, ha⟩ := ha
    rw [razred_je_kos hF hR ha]; exact hR
  · intro hS
    obtain ⟨a, ha⟩ := hF.1 S hS
    exact ⟨a, razred_je_kos hF hS ha⟩

/-- Relacija »v istem razredu« je prvotna ekvivalenca.
pomozno -/
theorem vKosu_faktorska (h : Ekv R) : vKosu (faktorska R) = R := by
  ext a b
  constructor
  · rintro ⟨_, ⟨c, rfl⟩, ha, hb⟩
    exact h.2.2 _ _ _ ⟨ha, h.2.1 _ _ hb⟩
  · intro hab; exact ⟨razred R b, ⟨b, rfl⟩, hab, h.1 b⟩

/-- Kanonični predstavniki: f(i) je najmanjši element razreda, zato f(i) ≤ i in f(f(i)) = f(i). -/
abbrev Kan (n : ℕ) : Type := {f : Fin n → Fin n // ∀ i, f i ≤ i ∧ f (f i) = f i}

/-- Vsaka ekvivalenca na {1, …, n} je jedro natanko ene preslikave na najmanjše predstavnike.
pomozno -/
theorem kan_bijekcija (n : ℕ) :
    Function.Bijective fun f : Kan n => (⟨fun a b => f.1 a = f.1 b, ekv_jedro f.1⟩ : {R : Fin n → Fin n → Prop // Ekv R}) := by
  constructor
  · intro f g h
    have h1 : ∀ a b, f.1 a = f.1 b ↔ g.1 a = g.1 b := fun a b => by
      have := congrFun (congrFun (congrArg Subtype.val h) a) b
      exact iff_of_eq this
    apply Subtype.ext
    funext i
    apply le_antisymm
    · have h2 := (h1 (g.1 i) i).mpr (g.2 i).2
      rw [← h2]; exact (f.2 _).1
    · have h2 := (h1 (f.1 i) i).mp (f.2 i).2
      rw [← h2]; exact (g.2 _).1
  · rintro ⟨R, h⟩
    have hne : ∀ i, (razred R i).Nonempty := fun i => ⟨i, h.1 i⟩
    let f : Fin n → Fin n := fun i => wellFounded_lt.min (razred R i) (hne i)
    have hf : ∀ i, R (f i) i := fun i => wellFounded_lt.min_mem (razred R i) (hne i)
    have hle : ∀ i j, R j i → f i ≤ j := fun i j hj => not_lt.mp (wellFounded_lt.not_lt_min (razred R i) hj)
    have hker : ∀ a b, f a = f b ↔ R a b := by
      intro a b
      constructor
      · intro hab
        have h1 := hf a
        rw [hab] at h1
        exact h.2.2 _ _ _ ⟨h.2.1 _ _ h1, hf b⟩
      · intro hab
        exact le_antisymm (hle a _ (h.2.2 _ _ _ ⟨hf b, h.2.1 _ _ hab⟩)) (hle b _ (h.2.2 _ _ _ ⟨hf a, hab⟩))
    refine ⟨⟨f, fun i => ⟨hle i i (h.1 i), (hker _ _).mpr (hf i)⟩⟩, ?_⟩
    apply Subtype.ext
    funext a b
    exact propext (hker a b)

/-- Kanonična projekcija π(a) = [a]. -/
def proj (R : α → α → Prop) (a : α) : faktorska R := ⟨razred R a, Set.mem_range_self a⟩

/-! ## Razlaga -/

/-- Razlaga: relacija je hkrati ekvivalenca in delna urejenost natanko tedaj, ko je enakost.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#ekvivalenca-in-urejenost
besedilo: »Edina relacija, ki je hkrati ekvivalenca in delna urejenost, je enakost: simetričnost in antisimetričnost skupaj dopuščata $a \sim b$ le za $a = b$.« -/
theorem ekvivalenca_in_urejenost (R : α → α → Prop) : Ekv R ∧ Del R ↔ ∀ a b, R a b ↔ a = b := by
  constructor
  · rintro ⟨h, hd⟩ a b
    exact ⟨fun hab => hd.2.1 a b ⟨hab, h.2.1 a b hab⟩, fun e => e ▸ h.1 a⟩
  · intro h
    obtain rfl : R = Eq := by ext a b; exact h a b
    exact ⟨⟨fun _ => rfl, fun _ _ h => h.symm, fun _ _ _ h => h.1.trans h.2⟩, fun _ => rfl, fun _ _ h => h.1,
      fun _ _ _ h => h.1.trans h.2⟩

/-- Razlaga: x ∈ [a] natanko tedaj, ko x ∼ a; faktorska množica so vsi razredi; π(a) = [a] je surjektivna.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#razred
besedilo: »**Ekvivalenčni razred** elementa $a$ je $[a] = \{x \in A ;\ x \sim a\}$. Element $a$ je **predstavnik** razreda. Množica vseh razredov je **faktorska množica** $A/{\sim}$. Preslikava $\pi \colon A \to A/{\sim}$, $\pi(a) = [a]$, je **kanonična projekcija**; je surjektivna.« -/
theorem razred_def (R : α → α → Prop) : (∀ a x, x ∈ razred R a ↔ R x a) ∧ faktorska R = {S | ∃ a, S = razred R a} ∧
    (∀ a, (proj R a : Set α) = razred R a) ∧ Function.Surjective (proj R) :=
  ⟨fun _ _ => Iff.rfl, by ext S; exact ⟨fun ⟨a, h⟩ => ⟨a, h.symm⟩, fun ⟨a, h⟩ => ⟨a, h.symm⟩⟩,
    fun _ => rfl, fun ⟨_, a, h⟩ => ⟨a, Subtype.ext h⟩⟩

/-- Izrek 1, točka 1.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-1-neprazen
besedilo: »1. $a \in [a]$, zato noben razred ni prazen;« -/
theorem izrek1_neprazen (h : Ekv R) (a : α) : a ∈ razred R a ∧ (razred R a).Nonempty := ⟨h.1 a, a, h.1 a⟩

example := izrek1_neprazen (ekv_jedro (id : ℕ → ℕ)) 1

/-- Izrek 1, točka 2.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-1-enaka
besedilo: »2. $a \sim b \iff [a] = [b]$;« -/
theorem izrek1_enaka (h : Ekv R) (a b : α) : R a b ↔ razred R a = razred R b := razred_enak h a b

example := izrek1_enaka (ekv_jedro (id : ℕ → ℕ)) 1 2

/-- Izrek 1, točka 3.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-1-disjunktna
besedilo: »3. razreda $[a]$ in $[b]$ sta enaka ali disjunktna.« -/
theorem izrek1_disjunktna (h : Ekv R) (a b : α) : razred R a = razred R b ∨ Disjoint (razred R a) (razred R b) :=
  enaka_ali_disjunktna h a b

example := izrek1_disjunktna (ekv_jedro (id : ℕ → ℕ)) 1 2

/-- Izrek 1, dokaz točke 3: skupni element c da a ∼ b in [a] = [b].
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-1-dokaz
besedilo: »(3) Če obstaja $c \in [a] \cap [b]$, je $c \sim a$ in $c \sim b$. Po simetričnosti in tranzitivnosti $a \sim b$, po (2) pa $[a] = [b]$.« -/
theorem izrek1_dokaz (h : Ekv R) (a b c : α) (hc : c ∈ razred R a ∩ razred R b) :
    (R c a ∧ R c b) ∧ R a b ∧ razred R a = razred R b := by
  have hab := h.2.2 a c b ⟨h.2.1 _ _ hc.1, hc.2⟩
  exact ⟨⟨hc.1, hc.2⟩, hab, (razred_enak h a b).mp hab⟩

example := izrek1_dokaz (ekv_jedro (id : ℕ → ℕ)) 1 1 1 ⟨rfl, rfl⟩

/-- Razlaga (premisli): za a < b sta množici {x; x ≤ a} in {x; x ≤ b} različni, a se prekrivata.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#premisli-le
besedilo: »Pri $\le$ je »razred« $\{x ;\ x \le a\}$, in za $a < b$ sta ta »razreda« različna, a se prekrivata. Brez simetričnosti razredi niso disjunktni.« -/
theorem premisli_le (a b : ℝ) (h : a < b) : razred (· ≤ ·) a = {x | x ≤ a} ∧
    razred (· ≤ ·) a ≠ razred (· ≤ ·) b ∧ ¬ Disjoint (razred (· ≤ ·) a) (razred (· ≤ ·) b) := by
  refine ⟨rfl, fun e => ?_, Set.not_disjoint_iff.mpr ⟨a, le_refl a, h.le⟩⟩
  have h1 : b ∈ razred (· ≤ ·) b := le_refl b
  rw [← e] at h1
  exact absurd h1 (not_le.mpr h)

example := premisli_le 1 2 (by norm_num)

/-- Razlaga: kosi {1, 2, 3}, {4}, {5, 6} so neprazni, paroma disjunktni, unija je {1, …, 6}.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#razbitje-primer
besedilo: »Primer za $A = \{1, \dots, 6\}$ in razbitje $\{\{1, 2, 3\}, \{4\}, \{5, 6\}\}$:« -/
theorem razbitje_primer : (∀ S ∈ ({{1, 2, 3}, {4}, {5, 6}} : Finset (Finset ℕ)), S.Nonempty) ∧
    (∀ S ∈ ({{1, 2, 3}, {4}, {5, 6}} : Finset (Finset ℕ)), ∀ T ∈ ({{1, 2, 3}, {4}, {5, 6}} : Finset (Finset ℕ)),
      S ≠ T → Disjoint S T) ∧ ({{1, 2, 3}, {4}, {5, 6}} : Finset (Finset ℕ)).biUnion id = Finset.Icc 1 6 := by
  decide +kernel

example := razbitje_primer.2.1 {4} (by decide) {5, 6} (by decide) (by decide)

/-- Prireditvi iz Izreka 2 kot par inverznih preslikav. -/
def prireditev (α : Type*) : {R : α → α → Prop // Ekv R} ≃ {F : Set (Set α) // Razb F} where
  toFun R := ⟨faktorska R.1, faktorska_razb R.2⟩
  invFun F := ⟨vKosu F.1, vKosu_ekv F.2⟩
  left_inv R := Subtype.ext (vKosu_faktorska R.2)
  right_inv F := Subtype.ext (faktorska_vKosu F.2)

/-- Izrek 2: faktorska množica je razbitje, »v istem kosu« je ekvivalenca z razredi kosi, prireditvi sta inverzni in dasta bijekcijo.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-2
besedilo: »Za vsako ekvivalenco $\sim$ na $A$ je $A/{\sim}$ razbitje $A$. Obratno: za vsako razbitje $\mathcal R$ je relacija $a \sim_{\mathcal R} b \iff$ »$a$ in $b$ ležita v istem kosu« ekvivalenca, in njeni razredi so ravno kosi $\mathcal R$. Prireditvi sta druga drugi inverzni, zato je med ekvivalencami na $A$ in razbitji $A$ bijekcija.« -/
theorem izrek2 : (∀ R : {R : α → α → Prop // Ekv R}, Razb (faktorska R.1) ∧ vKosu (faktorska R.1) = R.1) ∧
    (∀ F : {F : Set (Set α) // Razb F}, Ekv (vKosu F.1) ∧ faktorska (vKosu F.1) = F.1) ∧
    Function.Bijective fun R : {R : α → α → Prop // Ekv R} =>
      (⟨faktorska R.1, faktorska_razb R.2⟩ : {F : Set (Set α) // Razb F}) :=
  ⟨fun R => ⟨faktorska_razb R.2, vKosu_faktorska R.2⟩, fun F => ⟨vKosu_ekv F.2, faktorska_vKosu F.2⟩,
    (prireditev α).bijective⟩

example := (izrek2 (α := ℕ)).1 ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Izrek 2, dokaz: vsak element je v natanko enem kosu, »v istem kosu« je ekvivalenca, razred [a] je kos z a, relacija »v istem razredu« je ∼.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-2-dokaz
besedilo: »Za drugi del: vsak $a$ leži v natanko enem kosu, zato je $\sim_{\mathcal R}$ refleksivna; simetričnost je očitna; če sta $a, b$ v kosu $R$ in $b, c$ v kosu $R'$, je $b \in R \cap R'$, torej $R = R'$ in $a, c$ sta v istem kosu. Razred $[a]$ je ravno kos, ki vsebuje $a$. Če začnemo z ekvivalenco, naredimo razbitje in iz njega relacijo, dobimo »ležita v istem razredu«, kar je po Izreku 1 ravno $a \sim b$.« -/
theorem izrek2_dokaz (F : Set (Set α)) (hF : Razb F) (h : Ekv R) : (∀ a, ∃! S, S ∈ F ∧ a ∈ S) ∧ Ekv (vKosu F) ∧
    (∀ S ∈ F, ∀ a ∈ S, razred (vKosu F) a = S) ∧ ∀ a b, vKosu (faktorska R) a b ↔ R a b := by
  refine ⟨fun a => ?_, vKosu_ekv hF, fun S hS a ha => razred_je_kos hF hS ha, fun a b => by rw [vKosu_faktorska h]⟩
  have ha : a ∈ ⋃₀ F := by rw [hF.2.2]; exact Set.mem_univ a
  obtain ⟨S, hS, ha⟩ := ha
  exact ⟨S, ⟨hS, ha⟩, fun T hT => isti_kos hF hT.1 hS hT.2 ha⟩

example := izrek2_dokaz _ (faktorska_razb (ekv_jedro (id : ℕ → ℕ))) (ekv_jedro (id : ℕ → ℕ))

/-- Relacija {(1, 1)} na {1, 2}. -/
abbrev R11 : ({1, 2} : Finset ℕ) → ({1, 2} : Finset ℕ) → Prop := rel {1, 2} {(1, 1)}

/-- Razlaga: protiprimer; element 2 ni v relaciji z ničemer.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#protiprimer
besedilo: »Na $A = \{1, 2\}$ je $R = \{(1, 1)\}$ simetrična in tranzitivna, a ni refleksivna, ker $(2, 2) \notin R$. Element $2$ ni v relaciji z ničemer in bi ostal brez razreda.« -/
theorem protiprimer : Sim R11 ∧ Tra R11 ∧ ¬ Ref R11 ∧ ((2, 2) ∉ ({(1, 1)} : Finset (ℕ × ℕ))) ∧
    ∀ x : ({1, 2} : Finset ℕ), ¬ R11 x ⟨2, by decide⟩ ∧ ¬ R11 ⟨2, by decide⟩ x := by decide

/-- Razlaga: jedro je ekvivalenca; vsaka ekvivalenca je jedro preslikave a ↦ [a].
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#jedro
besedilo: »Jedro je vedno ekvivalenca, ker je enakost v $B$ ekvivalenca. Velja tudi obratno: vsaka ekvivalenca je jedro kanonične projekcije $\pi$, saj $\pi(a) = \pi(b) \iff [a] = [b] \iff a \sim b$.« -/
theorem jedro (f : α → β) (S : {R : α → α → Prop // Ekv R}) : Ekv (fun a b => f a = f b) ∧
    ∀ a b, (razred S.1 a = razred S.1 b ↔ S.1 a b) := ⟨ekv_jedro f, fun a b => (razred_enak S.2 a b).symm⟩

example := jedro (id : ℕ → ℕ) ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Razred jedra je določen s sliko.
pomozno -/
theorem jedro_razred (f : α → β) (a b : α) :
    razred (fun a b => f a = f b) a = razred (fun a b => f a = f b) b ↔ f a = f b := (razred_enak (ekv_jedro f) a b).symm

/-- Izrek 3: obstaja natanko ena preslikava g: A/∼_f → f(A) z g([a]) = f(a), in ta je bijekcija.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-3
besedilo: »Za $f \colon A \to B$ je $\bar f \colon A/{\sim_f} \to f(A)$, $\bar f([a]) = f(a)$, dobro definirana bijekcija.« -/
theorem izrek3 (f : α → β) : ∃ g : faktorska (fun a b => f a = f b) → Set.range f,
    (∀ a, (g (proj _ a) : β) = f a) ∧ Function.Bijective g ∧
    ∀ g' : faktorska (fun a b => f a = f b) → Set.range f, (∀ a, (g' (proj _ a) : β) = f a) ↔ g' = g := by
  have hs : Function.Surjective (proj fun a b => f a = f b) := (razred_def _).2.2.2
  have hg : ∀ a, f (hs (proj _ a)).choose = f a := fun a =>
    (jedro_razred f _ _).mp (congrArg Subtype.val (hs (proj _ a)).choose_spec)
  refine ⟨fun S => ⟨f (hs S).choose, Set.mem_range_self _⟩, hg, ⟨fun S T e => ?_, ?_⟩,
    fun g' => ⟨fun h => ?_, fun h a => by rw [h]; exact hg a⟩⟩
  · rw [← (hs S).choose_spec, ← (hs T).choose_spec]
    exact Subtype.ext ((jedro_razred f _ _).mpr (congrArg Subtype.val e))
  · rintro ⟨_, a, rfl⟩
    exact ⟨proj _ a, Subtype.ext (hg a)⟩
  · funext S
    obtain ⟨a, rfl⟩ := hs S
    exact Subtype.ext ((h a).trans (hg a).symm)

/-- Izrek 3, dokaz: [a] = [b] natanko tedaj, ko f(a) = f(b); vsak element f(A) je slika.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#izrek-3-dokaz
besedilo: »Dobro definirana: če $[a] = [a']$, je $f(a) = f(a')$. Injektivna: $\bar f([a]) = \bar f([b])$ pomeni $f(a) = f(b)$, torej $[a] = [b]$. Surjektivna na $f(A)$ po definiciji.« -/
theorem izrek3_dokaz (f : α → β) : (∀ a b, razred (fun a b => f a = f b) a = razred (fun a b => f a = f b) b ↔ f a = f b) ∧
    ∀ y : Set.range f, ∃ a, f a = y := ⟨jedro_razred f, fun y => y.2⟩

/-- Razlaga: seštevanje razredov po modulu n je neodvisno od predstavnikov; predpis [x]₆ ↦ [x]₄ pa ne (0 in 6).
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#dobra-definiranost
besedilo: »Seštevanje v $\mathbb Z_n$, $[x] + [y] = [x + y]$, je dobro definirano: iz $n \mid x - x'$ in $n \mid y - y'$ sledi $n \mid (x + y) - (x' + y')$. Predpis $[x]_6 \mapsto [x]_4$ iz $\mathbb Z_6$ v $\mathbb Z_4$ pa ni: $[0]_6 = [6]_6$, a $[0]_4 \neq [6]_4 = [2]_4$.« -/
theorem dobra_definiranost (n x x' y y' : ℤ) (hx : n ∣ x - x') (hy : n ∣ y - y') : n ∣ (x + y) - (x' + y') ∧
    ((0 : ZMod 6) = 6 ∧ (0 : ZMod 4) ≠ 6 ∧ (6 : ZMod 4) = 2) := by
  refine ⟨?_, by decide⟩
  have h := dvd_add hx hy
  rwa [show x + y - (x' + y') = x - x' + (y - y') by ring]

example := dobra_definiranost 6 0 6 1 7 (by norm_num) (by norm_num)

/-- [x]_m ↦ [x]_k je dobro definiran natanko tedaj, ko k ∣ m.
pomozno -/
theorem predpis (m k : ℤ) : (∀ x x' : ℤ, m ∣ x - x' → k ∣ x - x') ↔ k ∣ m :=
  ⟨fun h => by simpa using h m 0 (by simp), fun h _ _ hx => h.trans hx⟩

/-- Razlaga (premisli): predpis [x]_m ↦ [x]_k je dobro definiran natanko tedaj, ko k ∣ m; za 6 in 3 velja, za 6 in 4 ne.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#modul-tri
besedilo: »Je. Če $6 \mid x - x'$, potem tudi $3 \mid x - x'$, ker $3 \mid 6$. Pri $4$ to ne velja, ker $4 \nmid 6$. Splošno je $[x]_m \mapsto [x]_k$ dobro definiran natanko tedaj, ko $k \mid m$.« -/
theorem modul_tri : (∀ x x' : ℤ, 6 ∣ x - x' → 3 ∣ x - x') ∧ (¬ ∀ x x' : ℤ, 6 ∣ x - x' → 4 ∣ x - x') ∧ (3 : ℤ) ∣ 6 ∧
    ¬ (4 : ℤ) ∣ 6 ∧ ∀ m k : ℤ, (∀ x x' : ℤ, m ∣ x - x' → k ∣ x - x') ↔ k ∣ m :=
  ⟨(predpis 6 3).mpr (by norm_num), fun h => absurd ((predpis 6 4).mp h) (by norm_num), by norm_num, by norm_num, predpis⟩

example := modul_tri.1 6 0 (by norm_num)

/-! ## Primer 1 -/

/-- d(x): število pozitivnih deliteljev. -/
abbrev d (x : ℕ) : ℕ := x.divisors.card
/-- Razredi na {1, …, 12} z d(x) = k. -/
abbrev skupina (k : ℕ) : Finset ℕ := (Finset.Icc 1 12).filter fun x => d x = k

/-- Primer 1, korak 1.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-1-jedro
besedilo: »1. Relacija je jedro preslikave $d \colon A \to \mathbb N$, zato je ekvivalenca; lastnosti ni treba preverjati posebej.« -/
theorem primer1_jedro : Ekv fun x y : Finset.Icc 1 12 => d x = d y := ekv_jedro fun x : Finset.Icc 1 12 => d x

/-- Primer 1, korak 2.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-1-vrednosti
besedilo: »2. Vrednosti: $d(1) = 1$; praštevila $2, 3, 5, 7, 11$ imajo $d = 2$; $d(4) = d(9) = 3$; $d(6) = d(8) = d(10) = 4$; $d(12) = 6$.« -/
theorem primer1_vrednosti : d 1 = 1 ∧ [2, 3, 5, 7, 11].map d = [2, 2, 2, 2, 2] ∧ [4, 9].map d = [3, 3] ∧
    [6, 8, 10].map d = [4, 4, 4] ∧ d 12 = 6 := by decide +kernel

/-- Primer 1, korak 3: množica razredov je natanko teh pet.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-1-razredi
besedilo: »3. Razredi so množice z isto vrednostjo $d$: $\{1\}$, $\{2, 3, 5, 7, 11\}$, $\{4, 9\}$, $\{6, 8, 10\}$, $\{12\}$.« -/
theorem primer1_razredi : (Finset.Icc 1 12).image (fun a => (Finset.Icc 1 12).filter fun x => d x = d a) =
    ({{1}, {2, 3, 5, 7, 11}, {4, 9}, {6, 8, 10}, {12}} : Finset (Finset ℕ)) := by decide +kernel

/-- Primer 1, korak 4.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-1-kontrola
besedilo: »4. Kontrola razbitja: $1 + 5 + 2 + 3 + 1 = 12$ elementov, vsak natanko enkrat.« -/
theorem primer1_kontrola : [1, 2, 3, 4, 6].map (fun k => (skupina k).card) = [1, 5, 2, 3, 1] ∧ 1 + 5 + 2 + 3 + 1 = 12 ∧
    (Finset.Icc 1 12).card = 12 ∧ ∀ x ∈ Finset.Icc 1 12, (({1, 2, 3, 4, 6} : Finset ℕ).filter fun k => x ∈ skupina k).card = 1 := by
  decide +kernel

example := primer1_kontrola.2.2.2 5 (by decide)

/-- Primer 1, odgovor: število razredov je število različnih vrednosti d, to je 5.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-1
besedilo: »5. Odgovor: $A/{\sim}$ ima $5$ razredov, po Izreku 3 toliko, kolikor je različnih vrednosti $d$ na $A$.« -/
theorem primer1 : ((Finset.Icc 1 12).image fun a => (Finset.Icc 1 12).filter fun x => d x = d a).card = 5 ∧
    ((Finset.Icc 1 12).image d).card = 5 := by decide +kernel

/-! ## Primer 2 -/

/-- Krvna skupina: ima antigen A, B, D. -/
abbrev Skup : Type := Bool × Bool × Bool
/-- Darovanje: vsak antigen darovalca ima tudi prejemnik. -/
abbrev daruje (x y : Skup) : Prop := (x.1 = true → y.1 = true) ∧ (x.2.1 = true → y.2.1 = true) ∧ (x.2.2 = true → y.2.2 = true)

/-- Primer 2, korak 1.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-jedro
besedilo: »1. $\approx$ je jedro preslikave »bolnik $\mapsto$ krvna skupina«, zato je ekvivalenca.« -/
theorem primer2_jedro (skupina : α → Skup) : Ekv fun x y => skupina x = skupina y := ekv_jedro skupina

/-- Primer 2, korak 2: skupin je 8, razredov največ 8; če katere skupine med bolniki ni, jih je manj kot 8.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-osem
besedilo: »2. Skupin je $4 \cdot 2 = 8$, zato ima $\approx$ največ $8$ razredov (manj, če kakšne skupine med bolniki ni).« -/
theorem primer2_osem (skupina : α → Skup) : Fintype.card (Bool × Bool) = 4 ∧ Fintype.card Skup = 4 * 2 ∧ 4 * 2 = 8 ∧
    (faktorska fun x y => skupina x = skupina y).ncard ≤ 8 ∧
    (¬ Function.Surjective skupina → (faktorska fun x y => skupina x = skupina y).ncard < 8) := by
  obtain ⟨g, -, hg, -⟩ := izrek3 skupina
  have h8 : (Set.univ : Set Skup).ncard = 8 := by rw [Set.ncard_univ, Nat.card_eq_fintype_card]; decide
  refine ⟨by decide, by decide, by norm_num, ?_, fun h => ?_⟩ <;>
    rw [← Nat.card_coe_set_eq, Nat.card_congr (Equiv.ofBijective g hg), Nat.card_coe_set_eq, ← h8]
  · exact Set.ncard_le_ncard (Set.subset_univ _) Set.finite_univ
  · exact Set.ncard_lt_ncard (Set.ssubset_univ_iff.mpr fun e => h (Set.range_eq_univ.mp e)) Set.finite_univ

example := (primer2_osem fun _ : ℕ => (true, true, true)).2.2.2.2 fun h => by
  obtain ⟨_, h1⟩ := h (false, false, false)
  simp at h1

/-- Primer 2, korak 3.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-predurejenost
besedilo: »3. $\to$ je refleksivna ($S \subseteq S$) in tranzitivna (vsebovanost je tranzitivna).« -/
theorem primer2_predurejenost : Ref daruje ∧ Tra daruje := by decide +kernel

/-- Primer 2, korak 4.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-ni-simetricna
besedilo: »4. Ni simetrična: darovalec $0$ Rh$-$ nima antigenov, zato lahko daruje bolniku $\mathrm A$ Rh$+$, obratno pa ne.« -/
theorem primer2_ni_simetricna : daruje (false, false, false) (true, false, true) ∧
    ¬ daruje (true, false, true) (false, false, false) := by decide

/-- Primer 2, korak 5: različna bolnika z isto skupino ovržeta antisimetričnost.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-ni-antisimetricna
besedilo: »5. Tudi antisimetrična ni: dva *različna* bolnika z isto skupino sta drug z drugim v relaciji v obe smeri.« -/
theorem primer2_ni_antisimetricna (skupina : α → Skup) (x y : α) (hne : x ≠ y) (h : skupina x = skupina y) :
    (daruje (skupina x) (skupina y) ∧ daruje (skupina y) (skupina x)) ∧ ¬ Anti fun a b => daruje (skupina a) (skupina b) := by
  have h1 := primer2_predurejenost.1 (skupina y)
  have h2 : daruje (skupina x) (skupina y) ∧ daruje (skupina y) (skupina x) := by rw [h]; exact ⟨h1, h1⟩
  exact ⟨h2, fun ha => hne (ha x y h2)⟩

example := primer2_ni_antisimetricna (fun _ : ℕ => (true, true, true)) 1 2 (by norm_num) rfl

/-- Primer 2, korak 6: obojestransko darovanje pomeni isto skupino; na 8 skupinah je darovanje delna urejenost.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2-povezava
besedilo: »6. Povezava: $x \to y$ in $y \to x$ hkrati velja natanko tedaj, ko $x \approx y$. Ko bolnike »združimo« po $\approx$, postane $\to$ na $8$ skupinah prava delna urejenost, vsebovanost množic antigenov.« -/
theorem primer2_povezava (skupina : α → Skup) : (∀ x y, (daruje (skupina x) (skupina y) ∧ daruje (skupina y) (skupina x) ↔
    skupina x = skupina y)) ∧ Del daruje := by
  have h : ∀ s t : Skup, daruje s t ∧ daruje t s ↔ s = t := by decide +kernel
  exact ⟨fun x y => h _ _, by decide +kernel⟩

/-- Na faktorski množici A/≈ obstaja relacija L z L([x], [y]) ⟺ x → y, in ta je delna urejenost.
pomozno -/
theorem faktorska_urejenost (skupina : α → Skup) :
    ∃ L : faktorska (fun x y => skupina x = skupina y) → faktorska (fun x y => skupina x = skupina y) → Prop,
      (∀ x y, L (proj _ x) (proj _ y) ↔ daruje (skupina x) (skupina y)) ∧ Del L := by
  obtain ⟨g, hg, hb, -⟩ := izrek3 skupina
  have hd := (primer2_povezava skupina).2
  refine ⟨fun S T => daruje (g S) (g T), fun x y => by dsimp only; rw [hg, hg], fun _ => hd.1 _, fun S T h => ?_, fun _ _ _ h => hd.2.2 _ _ _ h⟩
  exact hb.1 (Subtype.ext (hd.2.1 _ _ h))

/-- Primer 2, odgovor: → je na bolnikih predurejenost; na faktorski množici določa relacijo L([x], [y]) ⟺ x → y, ki je delna urejenost.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-2
besedilo: »7. Odgovor: $\approx$ je ekvivalenca z največ $8$ razredi; $\to$ je predurejenost, ki na faktorski množici postane delna urejenost.« -/
theorem primer2 (skupina : α → Skup) : Ekv (fun x y => skupina x = skupina y) ∧
    (faktorska fun x y => skupina x = skupina y).ncard ≤ 8 ∧ Ref (fun x y => daruje (skupina x) (skupina y)) ∧
    Tra (fun x y => daruje (skupina x) (skupina y)) ∧ Del daruje ∧
    ∃ L : faktorska (fun x y => skupina x = skupina y) → faktorska (fun x y => skupina x = skupina y) → Prop,
      (∀ x y, L (proj _ x) (proj _ y) ↔ daruje (skupina x) (skupina y)) ∧ Del L :=
  ⟨ekv_jedro skupina, (primer2_osem skupina).2.2.2.1, fun _ => primer2_predurejenost.1 _,
    fun _ _ _ h => primer2_predurejenost.2 _ _ _ h, (primer2_povezava skupina).2,
    faktorska_urejenost skupina⟩

/-! ## Primer 3 -/

/-- Pari (a, b) z b ≠ 0. -/
abbrev Par : Type := {q : ℤ × ℤ // q.2 ≠ 0}
/-- (a, b) ∼ (c, d) ⟺ ad = bc. -/
def ul (p q : Par) : Prop := p.1.1 * q.1.2 = p.1.2 * q.1.1
/-- Vsota (ad + bc, bd). -/
def vsota (p q : Par) : Par := ⟨(p.1.1 * q.1.2 + p.1.2 * q.1.1, p.1.2 * q.1.2), mul_ne_zero p.2 q.2⟩

/-- Relacija na ulomkih je ekvivalenca.
pomozno -/
theorem ul_ekv : Ekv ul := by
  refine ⟨fun p => mul_comm _ _, fun p q h => ?_, fun p q r h => ?_⟩
  · unfold ul at *; linarith
  · obtain ⟨h1, h2⟩ := h
    unfold ul at *
    refine mul_left_cancel₀ q.2 ?_
    linear_combination r.1.2 * h1 + p.1.2 * h2
/-- Vsota je neodvisna od predstavnikov.
pomozno -/
theorem vsota_dobra (p p' q q' : Par) (hp : ul p p') (hq : ul q q') : ul (vsota p q) (vsota p' q') := by
  unfold ul at *
  dsimp only [vsota]
  linear_combination q.1.2 * q'.1.2 * hp + p.1.2 * p'.1.2 * hq

/-- Primer 3, korak 1.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-refleksivnost
besedilo: »1. Refleksivnost: $ab = ba$. Simetričnost: iz $ad = bc$ sledi $cb = da$.« -/
theorem primer3_refleksivnost (a b c d : ℤ) : a * b = b * a ∧ (a * d = b * c ↔ c * b = d * a) :=
  ⟨mul_comm _ _, by constructor <;> intro h <;> linarith⟩

/-- Primer 3, korak 2.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-tranzitivnost
besedilo: »2. Tranzitivnost: naj bo $ad = bc$ in $cf = de$. Prvo enačbo pomnožimo s $f$, drugo z $b$: $adf = bcf = bde$. Torej $d(af - be) = 0$.« -/
theorem primer3_tranzitivnost (a b c d e f : ℤ) (h1 : a * d = b * c) (h2 : c * f = d * e) :
    a * d * f = b * c * f ∧ b * c * f = b * d * e ∧ d * (a * f - b * e) = 0 :=
  ⟨by rw [h1], by linear_combination b * h2, by linear_combination f * h1 + b * h2⟩

example := primer3_tranzitivnost 1 2 2 4 3 6 (by norm_num) (by norm_num)

/-- Primer 3, korak 3.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-krajsanje
besedilo: »3. Ker je $d \neq 0$ in $\mathbb Z$ nima deliteljev niča, je $af = be$, torej $(a, b) \sim (e, f)$. Tu potrebujemo, da imenovalci niso nič.« -/
theorem primer3_krajsanje (a b d e f : ℤ) (hd : d ≠ 0) (h : d * (a * f - b * e) = 0) : a * f = b * e :=
  sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hd)

example := primer3_krajsanje 1 2 4 3 6 (by norm_num) (by norm_num)

/-- Primer 3, korak 4: razred para (1, 2) so natanko pari (k, 2k), k ≠ 0.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-razred
besedilo: »4. Razred: $(x, y) \sim (1, 2) \iff 2x = y$, torej $[(1, 2)] = \{(k, 2k) ;\ k \in \mathbb Z \setminus \{0\}\}$: vsi zapisi ulomka $\frac{1}{2}$.« -/
theorem primer3_razred : (∀ q : Par, ul q ⟨(1, 2), by norm_num⟩ ↔ 2 * q.1.1 = q.1.2) ∧
    Subtype.val '' razred ul ⟨(1, 2), by norm_num⟩ = {q : ℤ × ℤ | ∃ k : ℤ, k ≠ 0 ∧ q = (k, 2 * k)} := by
  have h : ∀ q : Par, ul q ⟨(1, 2), by norm_num⟩ ↔ 2 * q.1.1 = q.1.2 := fun q => by
    unfold ul; dsimp only; constructor <;> intro h <;> linarith
  refine ⟨h, ?_⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨q, hq, e⟩
    have h1 := (h q).mp hq
    have h2 := q.2
    rw [e] at h1 h2
    dsimp only at h1 h2
    exact ⟨x, by rintro rfl; omega, by rw [h1]⟩
  · rintro ⟨k, hk, e⟩
    have h2 : 2 * k ≠ 0 := by omega
    exact ⟨⟨(k, 2 * k), h2⟩, (h _).mpr rfl, e.symm⟩

/-- Primer 3, korak 5.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-dobra
besedilo: »5. Dobra definiranost: ker je $b \neq 0$ in $d \neq 0$, je $bd \neq 0$, zato par $(ad + bc, bd)$ leži v $A$.« -/
theorem primer3_dobra (b d : ℤ) : b ≠ 0 ∧ d ≠ 0 ↔ b * d ≠ 0 := mul_ne_zero_iff.symm

/-- Primer 3, korak 6.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3-primerjava
besedilo: »6. Levo: $ab'd^2 + bb'cd$. Desno: $a'bd^2 + bb'cd$. Ker je $ab' = a'b$, sta enaka. Spremembo predstavnika drugega argumenta obravnavamo simetrično.« -/
theorem primer3_primerjava (a b a' b' c d : ℤ) (h : a * b' = a' * b) : (a * d + b * c) * (b' * d) = a * b' * d ^ 2 + b * b' * c * d ∧
    (a' * d + b' * c) * (b * d) = a' * b * d ^ 2 + b * b' * c * d ∧ (a * d + b * c) * (b' * d) = (a' * d + b' * c) * (b * d) :=
  ⟨by ring, by ring, by linear_combination d ^ 2 * h⟩

example := primer3_primerjava 1 2 2 4 3 5 (by norm_num)

/-- Primer 3, odgovor: ekvivalenca; dva para sta v istem razredu natanko tedaj, ko predstavljata isto racionalno število a/b; razred (1, 2); vsota je neodvisna od predstavnikov.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-3
besedilo: »7. Odgovor: $\sim$ je ekvivalenca, razredi so racionalna števila, $[(1, 2)]$ so vsi pari $(k, 2k)$, seštevanje je dobro definirano. Tako $\mathbb Q$ zgradimo iz $\mathbb Z$.« -/
theorem primer3 : Ekv ul ∧ (∀ p q : Par, razred ul p = razred ul q ↔ (p.1.1 / p.1.2 : ℚ) = q.1.1 / q.1.2) ∧
    (∀ q : Par, q ∈ razred ul ⟨(1, 2), by norm_num⟩ ↔ ∃ k : ℤ, q.1 = (k, 2 * k)) ∧
    ∀ p p' q q' : Par, ul p p' ∧ ul q q' → razred ul (vsota p q) = razred ul (vsota p' q') := by
  refine ⟨ul_ekv, fun p q => ?_, fun q => ?_, fun p p' q q' h => (razred_enak ul_ekv _ _).mp (vsota_dobra _ _ _ _ h.1 h.2)⟩
  · have h1 : (p.1.2 : ℚ) ≠ 0 := by exact_mod_cast p.2
    have h2 : (q.1.2 : ℚ) ≠ 0 := by exact_mod_cast q.2
    rw [← razred_enak ul_ekv, div_eq_div_iff h1 h2, mul_comm (q.1.1 : ℚ)]
    unfold ul
    exact_mod_cast Iff.rfl
  · refine (primer3_razred.1 q).trans ⟨fun h => ⟨q.1.1, Prod.ext rfl h.symm⟩, fun ⟨k, h⟩ => by rw [h]⟩

example := primer3.2.2.2 ⟨(1, 2), by norm_num⟩ ⟨(2, 4), by norm_num⟩ ⟨(1, 3), by norm_num⟩ ⟨(1, 3), by norm_num⟩
  ⟨by unfold ul; norm_num, by unfold ul; norm_num⟩

/-! ## Primer 4 in Naloga 1: štetje ekvivalenc -/

/-- Število ekvivalenc na n elementih z dodatnim pogojem, prešteto s kanoničnimi predstavniki.
pomozno -/
theorem stej (n : ℕ) (P : (Fin n → Fin n → Prop) → Prop) (Q : Kan n → Prop) [DecidablePred Q]
    (h : ∀ f : Kan n, P (fun a b => f.1 a = f.1 b) ↔ Q f) :
    {R : {R : Fin n → Fin n → Prop // Ekv R} | P R.1}.ncard = (Finset.univ.filter Q).card := by
  have e : {R : {R : Fin n → Fin n → Prop // Ekv R} | P R.1} =
      (fun f : Kan n => (⟨fun a b => f.1 a = f.1 b, ekv_jedro f.1⟩ : {R : Fin n → Fin n → Prop // Ekv R})) ''
        (Finset.univ.filter Q : Finset (Kan n)) := by
    ext R
    constructor
    · intro hR
      obtain ⟨f, rfl⟩ := (kan_bijekcija n).2 R
      exact ⟨f, by simpa using (h f).mp hR, rfl⟩
    · rintro ⟨f, hf, rfl⟩
      exact (h f).mpr (by simpa using hf)
  rw [e, Set.ncard_image_of_injective _ (kan_bijekcija n).1, Set.ncard_coe_finset]

/-- Število razredov jedra je število različnih vrednosti.
pomozno -/
theorem st_razredov {n : ℕ} (f : Fin n → Fin n) :
    (faktorska fun a b => f a = f b).ncard = (Finset.univ.image f).card := by
  obtain ⟨g, -, hg, -⟩ := izrek3 f
  rw [← Nat.card_coe_set_eq, Nat.card_congr (Equiv.ofBijective g hg), Nat.card_coe_set_eq, ← Set.ncard_coe_finset]
  simp

/-- Število ekvivalenc na n elementih, ki imajo k razredov.
pomozno -/
theorem st_z_razredi (n k : ℕ) : {R : {R : Fin n → Fin n → Prop // Ekv R} | (faktorska R.1).ncard = k}.ncard =
    (Finset.univ.filter fun f : Kan n => (Finset.univ.image f.1).card = k).card :=
  stej n (fun R => (faktorska R).ncard = k) _ fun f => by rw [st_razredov]

/-- Število vseh ekvivalenc na n elementih.
pomozno -/
theorem st_vseh (n : ℕ) : Nat.card {R : Fin n → Fin n → Prop // Ekv R} = Fintype.card (Kan n) := by
  rw [← Nat.card_congr (Equiv.ofBijective _ (kan_bijekcija n)), Nat.card_eq_fintype_card]

/-- Vrednosti B₀ do B₅.
pomozno -/
theorem bell : Fintype.card (Kan 0) = 1 ∧ Fintype.card (Kan 1) = 1 ∧ Fintype.card (Kan 2) = 2 ∧ Fintype.card (Kan 3) = 5 ∧
    Fintype.card (Kan 4) = 15 ∧ Fintype.card (Kan 5) = 52 := by decide +kernel

/-- Primer 4, korak 1: ekvivalenc je toliko kot razbitij.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-4-izrek
besedilo: »1. Po Izreku 2 štejemo razbitja.« -/
theorem primer4_izrek : Nat.card {R : Fin 4 → Fin 4 → Prop // Ekv R} = Nat.card {F : Set (Set (Fin 4)) // Razb F} :=
  Nat.card_congr (prireditev (Fin 4))

/-- Primer 4, korak 2.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-4-en-kos
besedilo: »2. En kos: $1$ razbitje. Štirje kosi (vsak element sam): $1$.« -/
theorem primer4_en_kos : {R : {R : Fin 4 → Fin 4 → Prop // Ekv R} | (faktorska R.1).ncard = 1}.ncard = 1 ∧
    {R : {R : Fin 4 → Fin 4 → Prop // Ekv R} | (faktorska R.1).ncard = 4}.ncard = 1 := by
  rw [st_z_razredi, st_z_razredi]; decide +kernel

/-- Primer 4, korak 3.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-4-trije-kosi
besedilo: »3. Trije kosi: en par in dva samca; par izberemo na $\binom{4}{2} = 6$ načinov.« -/
theorem primer4_trije_kosi : {R : {R : Fin 4 → Fin 4 → Prop // Ekv R} | (faktorska R.1).ncard = 3}.ncard = Nat.choose 4 2 ∧
    Nat.choose 4 2 = 6 := by
  rw [st_z_razredi]; decide +kernel

/-- Primer 4, korak 4: dva kosa imata 4 + 3 ekvivalence; kosov s 3 elementi je 4, neurejenih delitev 2 + 2 pa 3 (kos z elementom 1).
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-4-dva-kosa
besedilo: »4. Dva kosa: tip $3 + 1$ ($4$ načini) ali tip $2 + 2$ ($3$ načini).« -/
theorem primer4_dva_kosa : {R : {R : Fin 4 → Fin 4 → Prop // Ekv R} | (faktorska R.1).ncard = 2}.ncard = 4 + 3 ∧
    ((Finset.Icc 1 4).powerset.filter fun S => S.card = 3).card = 4 ∧
    ((Finset.Icc 1 4).powerset.filter fun S => S.card = 2 ∧ 1 ∈ S).card = 3 := by
  rw [st_z_razredi]; decide +kernel

/-- Primer 4: na 4 elementih je 15 ekvivalenc.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#primer-4
besedilo: »Dva kosa: $4 + 3 = 7$. Skupaj $1 + 7 + 6 + 1 = 15$. To je Bellovo število $B_4 = 15$.« -/
theorem primer4 : 4 + 3 = 7 ∧ 1 + 7 + 6 + 1 = 15 ∧ Nat.card {R : Fin 4 → Fin 4 → Prop // Ekv R} = 15 ∧
    Nat.card {F : Set (Set (Fin 4)) // Razb F} = 15 := by
  have h : Nat.card {R : Fin 4 → Fin 4 → Prop // Ekv R} = 15 := by rw [st_vseh]; exact bell.2.2.2.2.1
  exact ⟨by norm_num, by norm_num, h, primer4_izrek ▸ h⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: refleksivnost ne sledi iz simetričnosti in tranzitivnosti.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#napaka-refleksivnost
besedilo: »Protiprimer: $\{(1, 1)\}$ na $\{1, 2\}$.« -/
theorem napaka_refleksivnost : Sim R11 ∧ Tra R11 ∧ ¬ Ref R11 := by decide

/-- Pogoste napake: ne obstaja funkcija g: ℤ₆ → ℤ₄ z g([x]) = [x].
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#napaka-predpis
besedilo: »Predpis $[x]_6 \mapsto [x]_4$ je videti nedolžen, a ni funkcija.« -/
theorem napaka_predpis : ¬ ∃ g : ZMod 6 → ZMod 4, ∀ x : ℤ, g x = x := by
  rintro ⟨g, hg⟩
  have h0 := hg 0
  have h6 := hg 6
  have e : ((6 : ℤ) : ZMod 6) = ((0 : ℤ) : ZMod 6) := by decide
  rw [e, h0] at h6
  exact absurd h6 (by decide)

/-- Presek družine ekvivalenc je ekvivalenca.
pomozno -/
theorem presek_ekv (F : Set (α → α → Prop)) (hF : ∀ S ∈ F, Ekv S) : Ekv fun a b => ∀ S ∈ F, S a b :=
  ⟨fun a S hS => (hF S hS).1 a, fun a b h S hS => (hF S hS).2.1 a b (h S hS),
    fun a b c h S hS => (hF S hS).2.2 a b c ⟨h.1 S hS, h.2 S hS⟩⟩

/-- {1, 2} | {3} -/
abbrev E1 : ({1, 2, 3} : Finset ℕ) → ({1, 2, 3} : Finset ℕ) → Prop := rel {1, 2, 3} {(1, 1), (2, 2), (3, 3), (1, 2), (2, 1)}
/-- {1} | {2, 3} -/
abbrev E2 : ({1, 2, 3} : Finset ℕ) → ({1, 2, 3} : Finset ℕ) → Prop := rel {1, 2, 3} {(1, 1), (2, 2), (3, 3), (2, 3), (3, 2)}
/-- Unija obeh. -/
abbrev E12 : ({1, 2, 3} : Finset ℕ) → ({1, 2, 3} : Finset ℕ) → Prop :=
  rel {1, 2, 3} ({(1, 1), (2, 2), (3, 3), (1, 2), (2, 1)} ∪ {(1, 1), (2, 2), (3, 3), (2, 3), (3, 2)})

/-- Pogoste napake: presek dveh ekvivalenc je ekvivalenca; unija ekvivalenc {1, 2} | {3} in {1} | {2, 3} ni tranzitivna.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#napaka-unija
besedilo: »Presek ekvivalenc je ekvivalenca, unija pa v splošnem ni tranzitivna: na $\{1, 2, 3\}$ sta $\{1, 2\} \mid \{3\}$ in $\{1\} \mid \{2, 3\}$ ekvivalenci, v uniji sta $1 \sim 2$ in $2 \sim 3$, a $1 \not\sim 3$.« -/
theorem napaka_unija (S T : {R : α → α → Prop // Ekv R}) : Ekv (fun a b => S.1 a b ∧ T.1 a b) ∧ Ekv E1 ∧ Ekv E2 ∧
    (∀ a b, E12 a b ↔ E1 a b ∨ E2 a b) ∧ ¬ Tra E12 ∧ E12 ⟨1, by decide⟩ ⟨2, by decide⟩ ∧ E12 ⟨2, by decide⟩ ⟨3, by decide⟩ ∧
    ¬ E12 ⟨1, by decide⟩ ⟨3, by decide⟩ := by
  refine ⟨⟨fun a => ⟨S.2.1 a, T.2.1 a⟩, fun a b h => ⟨S.2.2.1 a b h.1, T.2.2.1 a b h.2⟩,
    fun a b c h => ⟨S.2.2.2 a b c ⟨h.1.1, h.2.1⟩, T.2.2.2 a b c ⟨h.1.2, h.2.2⟩⟩⟩, ?_⟩
  decide +kernel

example := napaka_unija ⟨_, ekv_jedro (id : ℕ → ℕ)⟩ ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Pogoste napake: enakost je simetrična in antisimetrična; darovanje med bolniki (z dvema različnima bolnikoma iste skupine ter skupinama 0− in A+) ni nobeno.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#napaka-antisimetricna
besedilo: »Enakost je oboje, predurejenost iz Primera 2 ni nobeno.« -/
theorem napaka_antisimetricna : (Sim (Eq : α → α → Prop) ∧ Anti (Eq : α → α → Prop)) ∧
    ¬ Sim (fun x y : Fin 2 × Skup => daruje x.2 y.2) ∧ ¬ Anti (fun x y : Fin 2 × Skup => daruje x.2 y.2) := by
  refine ⟨⟨fun _ _ h => h.symm, fun _ _ h => h.1⟩, fun h => ?_, fun h => ?_⟩
  · exact primer2_ni_simetricna.2 (h (0, false, false, false) (0, true, false, true) primer2_ni_simetricna.1)
  · have := h (0, false, false, false) (1, false, false, false) (by decide)
    exact absurd this (by decide)

/-! ## Povzetek -/

/-- Povzetek: lastnosti razredov.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#povzetek-razredi
besedilo: »razredi so neprazni, enaki ali disjunktni; $a \sim b \iff [a] = [b]$.« -/
theorem povzetek_razredi (S : {R : α → α → Prop // Ekv R}) : (∀ a, (razred S.1 a).Nonempty) ∧
    (∀ a b, razred S.1 a = razred S.1 b ∨ Disjoint (razred S.1 a) (razred S.1 b)) ∧
    ∀ a b, (S.1 a b ↔ razred S.1 a = razred S.1 b) :=
  ⟨fun a => ⟨a, S.2.1 a⟩, enaka_ali_disjunktna S.2, razred_enak S.2⟩

example := povzetek_razredi ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Povzetek: projekcija je surjekcija na množico razredov.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#povzetek-projekcija
besedilo: »Faktorska množica $A/{\sim}$ je množica razredov; $\pi(a) = [a]$ je surjekcija.« -/
theorem povzetek_projekcija (R : α → α → Prop) : faktorska R = {S | ∃ a, S = razred R a} ∧
    (∀ a, (proj R a : Set α) = razred R a) ∧ Function.Surjective (proj R) := (razred_def R).2

/-- Povzetek: bijekcija ekvivalence – razbitja.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#povzetek-razbitja
besedilo: »Ekvivalence na $A$ so v bijekciji z razbitji $A$.« -/
theorem povzetek_razbitja : ∃ g : {R : α → α → Prop // Ekv R} → {F : Set (Set α) // Razb F}, Function.Bijective g ∧
    ∀ R, (g R).1 = faktorska R.1 := ⟨prireditev α, (prireditev α).bijective, fun _ => rfl⟩

/-- Povzetek: jedro in bijekcija A/∼_f → f(A).
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#povzetek-jedro
besedilo: »Jedro preslikave $f(a) = f(b)$ je ekvivalenca; $A/{\sim_f}$ je v bijekciji z $f(A)$.« -/
theorem povzetek_jedro (f : α → β) : Ekv (fun a b => f a = f b) ∧
    ∃ g : faktorska (fun a b => f a = f b) → Set.range f, Function.Bijective g := by
  obtain ⟨g, -, hg, -⟩ := izrek3 f
  exact ⟨ekv_jedro f, g, hg⟩

/-- Povzetek: število ekvivalenc na 0, 1, …, 5 elementih je 1, 1, 2, 5, 15, 52.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#povzetek-bell
besedilo: »je Bellovo število: $1, 1, 2, 5, 15, 52,« -/
theorem povzetek_bell : [0, 1, 2, 3, 4, 5].map (fun n => Nat.card {R : Fin n → Fin n → Prop // Ekv R}) =
    [1, 1, 2, 5, 15, 52] := by
  simp only [List.map_cons, List.map_nil, st_vseh, bell]

/-! ## Naloga 1 -/

/-- Bellova števila po rekurziji iz naloge: B₀ = 1, B_{n+1} = Σ C(n, k) B_k. -/
def B : ℕ → ℕ
  | 0 => 1
  | n + 1 => ∑ k : Fin (n + 1), Nat.choose n k * B k

/-- Naloga 1, korak 2: C(n, n − k) = C(n, k) (j = n − k); poleg tega zaporedje `B`, dano z rekurzijo, za n ≤ 5 šteje ekvivalence na n elementih.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-izbire
besedilo: »2. Ker je $\binom{n}{j} = \binom{n}{k}$« -/
theorem naloga1_izbire : (∀ n k : ℕ, k ≤ n → Nat.choose n (n - k) = Nat.choose n k) ∧ B 0 = 1 ∧
    (∀ n, B (n + 1) = ∑ k ∈ Finset.range (n + 1), Nat.choose n k * B k) ∧
    ∀ n ∈ Finset.range 6, Nat.card {R : Fin n → Fin n → Prop // Ekv R} = B n := by
  refine ⟨fun n k h => Nat.choose_symm h, by rw [B], fun n => by rw [B, Finset.sum_range], fun n hn => ?_⟩
  have hB : B 0 = 1 ∧ B 1 = 1 ∧ B 2 = 2 ∧ B 3 = 5 ∧ B 4 = 15 ∧ B 5 = 52 := by decide +kernel
  have hn := Finset.mem_range.mp hn
  rw [st_vseh]
  interval_cases n <;> simp only [bell, hB]

example := naloga1_izbire.1 5 2 (by norm_num)

/-- Naloga 1, korak 2: na prazni množici je natanko ena ekvivalenca in natanko eno (prazno) razbitje.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-prazno
besedilo: »z $B_0 = 1$ (prazno razbitje).« -/
theorem naloga1_prazno : B 0 = 1 ∧ Nat.card {R : Fin 0 → Fin 0 → Prop // Ekv R} = 1 ∧
    Nat.card {F : Set (Set (Fin 0)) // Razb F} = 1 ∧ Razb (∅ : Set (Set (Fin 0))) := by
  have h : Nat.card {R : Fin 0 → Fin 0 → Prop // Ekv R} = 1 := by
    rw [naloga1_izbire.2.2.2 0 (by simp), naloga1_izbire.2.1]
  exact ⟨naloga1_izbire.2.1, h, by rw [← Nat.card_congr (prireditev (Fin 0)), h], by simp, by simp,
    Set.eq_univ_of_forall fun a => a.elim0⟩

/-- Naloga 1, korak 3: vrednosti po rekurziji.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-vrednosti
besedilo: »3. Iz $B_0 = 1$: $B_1 = 1$, $B_2 = 1 + 1 = 2$, $B_3 = 1 + 2 \cdot 1 + 2 = 5$, $B_4 = 1 + 3 + 3 \cdot 2 + 5 = 15$.« -/
theorem naloga1_vrednosti : B 1 = 1 ∧ B 2 = 1 + 1 ∧ 1 + 1 = 2 ∧ B 3 = 1 + 2 * 1 + 2 ∧ 1 + 2 * 1 + 2 = 5 ∧
    B 4 = 1 + 3 + 3 * 2 + 5 ∧ 1 + 3 + 3 * 2 + 5 = 15 := by decide +kernel

/-- Naloga 1, korak 4.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-pet
besedilo: »4. $B_5 = 1 \cdot 1 + 4 \cdot 1 + 6 \cdot 2 + 4 \cdot 5 + 1 \cdot 15 = 52$. Na $A$ je $52$ ekvivalenc.« -/
theorem naloga1_pet : B 5 = 1 * 1 + 4 * 1 + 6 * 2 + 4 * 5 + 1 * 15 ∧ 1 * 1 + 4 * 1 + 6 * 2 + 4 * 5 + 1 * 15 = 52 ∧
    Nat.card {R : Fin 5 → Fin 5 → Prop // Ekv R} = 52 := by
  refine ⟨by decide +kernel, by norm_num, ?_⟩
  rw [st_vseh]; exact bell.2.2.2.2.2

/-- Naloga 1, korak 5: ekvivalenc z natanko 2 razredoma je 2⁴ − 1 = 15.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-dva
besedilo: »Možnosti: $2^4 - 1 = 15$.« -/
theorem naloga1_dva : {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | (faktorska R.1).ncard = 2}.ncard = 2 ^ 4 - 1 ∧
    2 ^ 4 - 1 = 15 ∧ ((Finset.Icc 2 5).powerset.erase (Finset.Icc 2 5)).card = 15 := by
  rw [st_z_razredi]; decide +kernel

/-- Zlepi elementa 1 in 2 množice {1, …, 5} (tu 0 in 1): 1, 2 ↦ {1, 2}, ostali na svoje mesto. -/
abbrev zlepi : Fin 5 → Fin 4 := ![0, 0, 1, 2, 3]

/-- Povlek ekvivalence je ekvivalenca.
pomozno -/
theorem povlek {S : β → β → Prop} (h : Ekv S) (f : α → β) : Ekv fun a b => S (f a) (f b) :=
  ⟨fun _ => h.1 _, fun _ _ => h.2.1 _ _, fun _ _ _ => h.2.2 _ _ _⟩

/-- Zlepljena elementa sta v povleku vsake ekvivalence v relaciji.
pomozno -/
theorem povlek01 {S : Fin 4 → Fin 4 → Prop} (h : Ekv S) : S (zlepi 0) (zlepi 1) := h.1 _

/-- Razbitju 4-elementne množice priredimo ekvivalenco »zlepljeni sliki sta v istem kosu«; to je bijekcija na ekvivalence z 1 ∼ 2.
pomozno -/
theorem zlepi_bijekcija : Function.Bijective fun F : {F : Set (Set (Fin 4)) // Razb F} =>
      (⟨⟨fun a b => vKosu F.1 (zlepi a) (zlepi b), povlek (vKosu_ekv F.2) zlepi⟩, povlek01 (vKosu_ekv F.2)⟩ :
        {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} // R.1 0 1}) := by
  have hs : ∀ a, zlepi (Fin.succ a) = a := by decide
  refine ⟨fun F G h => ?_, fun ⟨⟨R, hR⟩, h01⟩ => ?_⟩
  · refine (prireditev (Fin 4)).symm.injective (Subtype.ext (funext₂ fun a b => ?_))
    have := congrFun₂ (congrArg (fun R => R.1.1) h) a.succ b.succ
    simp only [hs] at this
    exact this
  · have hz : ∀ a, R (zlepi a).succ a := by
      intro a
      fin_cases a
      · exact hR.2.1 _ _ h01
      all_goals exact hR.1 _
    have hQ : Ekv fun a b : Fin 4 => R a.succ b.succ :=
      ⟨fun _ => hR.1 _, fun _ _ => hR.2.1 _ _, fun _ _ _ => hR.2.2 _ _ _⟩
    refine ⟨⟨faktorska _, faktorska_razb hQ⟩, Subtype.ext (Subtype.ext (funext₂ fun a b => ?_))⟩
    dsimp only
    rw [vKosu_faktorska hQ]
    exact propext ⟨fun h => hR.2.2 _ _ _ ⟨hR.2.1 _ _ (hz a), hR.2.2 _ _ _ ⟨h, hz b⟩⟩,
      fun h => hR.2.2 _ _ _ ⟨hz a, hR.2.2 _ _ _ ⟨h, hR.2.1 _ _ (hz b)⟩⟩⟩

/-- Naloga 1, korak 6: `zlepi` zlepi natanko 1 in 2; ekvivalence z 1 ∼ 2 so v bijekciji z razbitji 4-elementne množice, obojih je 15.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1-zlepi
besedilo: »6. (c) Če sta $1$ in $2$ v istem razredu, ju lahko »zlepimo« v en element. Ekvivalence take vrste so v bijekciji z razbitji $4$-elementne množice $\{\{1, 2\}, 3, 4, 5\}$: $B_4 = 15$.« -/
theorem naloga1_zlepi : {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | R.1 0 1}.ncard = 15 ∧
    Nat.card {R : Fin 4 → Fin 4 → Prop // Ekv R} = 15 ∧ Nat.card {F : Set (Set (Fin 4)) // Razb F} = 15 ∧
    (∀ a b, zlepi a = zlepi b ↔ a = b ∨ (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0)) ∧
    Function.Bijective fun F : {F : Set (Set (Fin 4)) // Razb F} =>
      (⟨⟨fun a b => vKosu F.1 (zlepi a) (zlepi b), povlek (vKosu_ekv F.2) zlepi⟩, povlek01 (vKosu_ekv F.2)⟩ :
        {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} // R.1 0 1}) := by
  refine ⟨?_, primer4.2.2.1, by rw [← Nat.card_congr (prireditev (Fin 4)), primer4.2.2.1], by decide, zlepi_bijekcija⟩
  rw [stej 5 (fun R => R 0 1) (fun f => f.1 0 = f.1 1) fun f => Iff.rfl]; decide +kernel

/-- Ekvivalenc z 1 ≁ 2 je 37.
pomozno -/
theorem locena : {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | ¬ R.1 0 1}.ncard = 37 := by
  have : Finite {R : Fin 5 → Fin 5 → Prop // Ekv R} := Finite.of_equiv _ (Equiv.ofBijective _ (kan_bijekcija 5))
  have h := Set.ncard_add_ncard_compl {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | R.1 0 1}
  rw [naloga1_zlepi.1, naloga1_pet.2.2] at h
  have h1 : {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | R.1 0 1}ᶜ.ncard = 37 := by omega
  exact h1

/-- Naloga 1, odgovor (in korak 7: 52 − 15 = 37).
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-1
besedilo: »8. Odgovor: (a) $52$; (b) $15$; (c) $15$ z $1 \sim 2$ in $37$ z $1 \not\sim 2$.« -/
theorem naloga1 : Nat.card {R : Fin 5 → Fin 5 → Prop // Ekv R} = 52 ∧
    {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | (faktorska R.1).ncard = 2}.ncard = 15 ∧
    {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | R.1 0 1}.ncard = 15 ∧
    {R : {R : Fin 5 → Fin 5 → Prop // Ekv R} | ¬ R.1 0 1}.ncard = 37 ∧ 52 - 15 = 37 :=
  ⟨naloga1_pet.2.2, naloga1_dva.1, naloga1_zlepi.1, locena, by norm_num⟩

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1: prireditvi sta druga drugi inverzni.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-izrek
besedilo: »1. Izrek: preslikava $\sim\ \mapsto A/{\sim}$ je bijekcija iz množice ekvivalenc na $A$ v množico razbitij $A$; inverz priredi razbitju $\mathcal R$ relacijo »v istem kosu«.« -/
theorem naloga2_izrek : ∃ e : {R : α → α → Prop // Ekv R} ≃ {F : Set (Set α) // Razb F},
    (∀ R, (e R).1 = faktorska R.1) ∧ ∀ F, (e.symm F).1 = vKosu F.1 := ⟨prireditev α, fun _ => rfl, fun _ => rfl⟩

/-- Naloga 2, korak 2.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-razbitje
besedilo: »2. $A/{\sim}$ je razbitje: razredi so neprazni ($a \in [a]$), pokrijejo $A$ in so po Izreku 1 enaki ali disjunktni.« -/
theorem naloga2_razbitje (S : {R : α → α → Prop // Ekv R}) : Razb (faktorska S.1) ∧ (∀ a, a ∈ razred S.1 a) ∧
    ⋃₀ faktorska S.1 = Set.univ := ⟨faktorska_razb S.2, S.2.1, (faktorska_razb S.2).2.2⟩

example := naloga2_razbitje ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Naloga 2, korak 3: tudi kosa s skupnim elementom sovpadata.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-ekvivalenca
besedilo: »3. Za razbitje $\mathcal R$ je $\sim_{\mathcal R}$ ekvivalenca: refleksivna, ker vsak element leži v nekem kosu; simetrična po definiciji; tranzitivna, ker kosa, ki imata skupen element, sovpadata.« -/
theorem naloga2_ekvivalenca (F : {F : Set (Set α) // Razb F}) : Ref (vKosu F.1) ∧ Sim (vKosu F.1) ∧ Tra (vKosu F.1) ∧
    ∀ S T : F.1, (S.1 ∩ T.1).Nonempty → S = T :=
  ⟨(vKosu_ekv F.2).1, (vKosu_ekv F.2).2.1, (vKosu_ekv F.2).2.2, fun S T ⟨_, h⟩ =>
    Subtype.ext (isti_kos F.2 S.2 T.2 h.1 h.2)⟩

example := (naloga2_ekvivalenca ⟨_, faktorska_razb (ekv_jedro (id : ℕ → ℕ))⟩).2.2.2 ⟨_, 1, rfl⟩ ⟨_, 1, rfl⟩ ⟨1, rfl, rfl⟩

/-- Naloga 2, korak 4.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-kosi
besedilo: »4. Razredi $\sim_{\mathcal R}$ so kosi: razred $[a]$ je ravno kos, ki vsebuje $a$. Torej $A/{\sim_{\mathcal R}} = \mathcal R$.« -/
theorem naloga2_kosi (F : {F : Set (Set α) // Razb F}) : (∀ S : F.1, ∀ a : S.1, razred (vKosu F.1) a.1 = S.1) ∧
    faktorska (vKosu F.1) = F.1 := ⟨fun S a => razred_je_kos F.2 S.2 a.2, faktorska_vKosu F.2⟩

example := naloga2_kosi ⟨_, faktorska_razb (ekv_jedro (id : ℕ → ℕ))⟩

/-- Naloga 2, korak 5.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-obratno
besedilo: »5. Obratno: relacija »v istem razredu $\sim$« je po Izreku 1, točka (2), enaka $\sim$.« -/
theorem naloga2_obratno (S : {R : α → α → Prop // Ekv R}) : vKosu (faktorska S.1) = S.1 := vKosu_faktorska S.2

example := naloga2_obratno ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Naloga 2, korak 6.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#naloga-2-kompozitum
besedilo: »6. Kompozitum v obeh vrstnih redih je identiteta, zato sta prireditvi bijekciji in druga drugi inverzni.« -/
theorem naloga2_kompozitum : (∀ S : {R : α → α → Prop // Ekv R}, vKosu (faktorska S.1) = S.1) ∧
    (∀ F : {F : Set (Set α) // Razb F}, faktorska (vKosu F.1) = F.1) ∧ Function.Bijective (prireditev α) ∧
    Function.Bijective (prireditev α).symm :=
  ⟨fun S => vKosu_faktorska S.2, fun F => faktorska_vKosu F.2, (prireditev α).bijective, (prireditev α).symm.bijective⟩

example := (naloga2_kompozitum (α := ℕ)).1 ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-! ## Drugače -/

/-- Najmanjša ekvivalenca, ki vsebuje R: presek vseh takih. -/
def ovojnica (R : α → α → Prop) (a b : α) : Prop := ∀ S : {S : α → α → Prop // Ekv S}, (∀ x y, R x y → S.1 x y) → S.1 a b

/-- Ovojnica je ekvivalenca, vsebuje R in je najmanjša.
pomozno -/
theorem ovojnica_naj (R : α → α → Prop) : Ekv (ovojnica R) ∧ (∀ x y, R x y → ovojnica R x y) :=
  ⟨⟨fun a S _ => S.2.1 a, fun a b h S hS => S.2.2.1 a b (h S hS), fun a b c h S hS => S.2.2.2 a b c ⟨h.1 S hS, h.2 S hS⟩⟩,
    fun x y h _ hS => hS x y h⟩

/-- Bolj natančno: presek družine je ekvivalenca, zato obstaja najmanjša ekvivalenca, ki vsebuje R; a in b sta v njej natanko tedaj, ko ju povezuje (lahko prazno) zaporedje korakov iz R ali R⁻¹.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#ovojnica
besedilo: »Presek poljubne družine ekvivalenc na $A$ je ekvivalenca. Zato za vsako relacijo $R \subseteq A \times A$ obstaja najmanjša ekvivalenca, ki jo vsebuje: presek vseh ekvivalenc, ki vsebujejo $R$. Konstruktivno: vzamemo $R$, dodamo diagonalo in obrnjene pare, nato tranzitivno ovojnico. Velja $a \sim b$ natanko tedaj, ko $a = b$ ali obstaja zaporedje $a = x_0, x_1, \dots, x_k = b$, v katerem je vsak sosednji par v $R$ ali v $R^{-1}$.« -/
theorem ovojnica_opis (R : α → α → Prop) :
    (∀ F : Set {S : α → α → Prop // Ekv S}, Ekv fun a b => ∀ S ∈ F, S.1 a b) ∧ Ekv (ovojnica R) ∧
    (∀ x y, R x y → ovojnica R x y) ∧
    ∀ a b, (ovojnica R a b ↔ Relation.ReflTransGen (fun x y => R x y ∨ R y x) a b) := by
  refine ⟨fun F => ⟨fun a S _ => S.2.1 a, fun a b h S hS => S.2.2.1 a b (h S hS),
    fun a b c h S hS => S.2.2.2 a b c ⟨h.1 S hS, h.2 S hS⟩⟩, (ovojnica_naj R).1, (ovojnica_naj R).2, fun a b => ⟨fun h => ?_, fun h => ?_⟩⟩
  · refine h ⟨Relation.ReflTransGen fun x y => R x y ∨ R y x, fun _ => .refl, fun a b h => ?_, fun _ _ _ h => h.1.trans h.2⟩
      fun x y h => .single (Or.inl h)
    induction h with
    | refl => exact .refl
    | tail _ hs ih => exact .head hs.symm ih
  · induction h with
    | refl => exact (ovojnica_naj R).1.1 a
    | tail _ hs ih =>
      refine (ovojnica_naj R).1.2.2 _ _ _ ⟨ih, ?_⟩
      exact hs.elim ((ovojnica_naj R).2 _ _) fun h => (ovojnica_naj R).1.2.1 _ _ ((ovojnica_naj R).2 _ _ h)

example := (ovojnica_opis (fun a b : ℕ => b = a + 1)).2.2.1 1 2 rfl

/-- Bolj natančno: presek je infimum, ovojnica unije supremum; enakost je najmanjša, A × A največja ekvivalenca.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#mreza
besedilo: »Največja spodnja meja (infimum) dveh ekvivalenc je njun presek, najmanjša zgornja meja (supremum) pa ekvivalenčna ovojnica unije, ne unija sama. Najmanjši element je enakost (vsak element sam v razredu), največji je $A \times A$ (en sam razred).« -/
theorem mreza (S T U : {R : α → α → Prop // Ekv R}) :
    (Ekv (fun a b => S.1 a b ∧ T.1 a b) ∧ (U.1 ≤ (fun a b => S.1 a b ∧ T.1 a b) ↔ U.1 ≤ S.1 ∧ U.1 ≤ T.1)) ∧
    (Ekv (ovojnica fun a b => S.1 a b ∨ T.1 a b) ∧
      (ovojnica (fun a b => S.1 a b ∨ T.1 a b) ≤ U.1 ↔ S.1 ≤ U.1 ∧ T.1 ≤ U.1)) ∧
    (Ekv (Eq : α → α → Prop) ∧ Eq ≤ U.1) ∧ Ekv (fun _ _ : α => True) ∧ U.1 ≤ fun _ _ => True := by
  have ho := ovojnica_naj fun a b => S.1 a b ∨ T.1 a b
  refine ⟨⟨⟨fun a => ⟨S.2.1 a, T.2.1 a⟩, fun a b h => ⟨S.2.2.1 a b h.1, T.2.2.1 a b h.2⟩,
    fun a b c h => ⟨S.2.2.2 a b c ⟨h.1.1, h.2.1⟩, T.2.2.2 a b c ⟨h.1.2, h.2.2⟩⟩⟩,
    ⟨fun h => ⟨fun a b hu => (h a b hu).1, fun a b hu => (h a b hu).2⟩, fun h a b hu => ⟨h.1 a b hu, h.2 a b hu⟩⟩⟩,
    ⟨ho.1, ⟨fun h => ⟨fun a b hs => h a b (ho.2 a b (Or.inl hs)), fun a b ht => h a b (ho.2 a b (Or.inr ht))⟩,
      fun h a b hu => hu U fun x y hxy => hxy.elim (h.1 x y) (h.2 x y)⟩⟩,
    ⟨ekv_jedro id, fun a b h => h ▸ U.2.1 a⟩, ⟨fun _ => trivial, fun _ _ _ => trivial, fun _ _ _ _ => trivial⟩,
    fun _ _ _ => trivial⟩

example := mreza ⟨_, ekv_jedro (id : ℕ → ℕ)⟩ ⟨_, ekv_jedro (id : ℕ → ℕ)⟩ ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-! ## Preveri se -/

/-- Kviz: noben razred ni prazen.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-prazen
besedilo: »Vsak element je v relaciji s sabo (refleksivnost), zato $a \in [a]$ in noben razred ni prazen.« -/
theorem kviz_prazen (S : {R : α → α → Prop // Ekv R}) : (∀ a, S.1 a a ∧ a ∈ razred S.1 a) ∧ ∅ ∉ faktorska S.1 :=
  ⟨fun a => ⟨S.2.1 a, S.2.1 a⟩, fun ⟨a, h⟩ => by have h1 : a ∈ razred S.1 a := S.2.1 a; rw [h] at h1; exact h1⟩

example := kviz_prazen ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Kviz: unija ekvivalenc.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-unija
besedilo: »Unija je refleksivna in simetrična, tranzitivnost pa se lahko izgubi.« -/
theorem kviz_unija (S T : {R : α → α → Prop // Ekv R}) : Ref (fun a b => S.1 a b ∨ T.1 a b) ∧
    Sim (fun a b => S.1 a b ∨ T.1 a b) ∧ (Ekv E1 ∧ Ekv E2 ∧ ¬ Tra fun a b => E1 a b ∨ E2 a b) :=
  ⟨fun a => Or.inl (S.2.1 a), fun a b h => h.imp (S.2.2.1 a b) (T.2.2.1 a b), by decide +kernel⟩

example := kviz_unija ⟨_, ekv_jedro (id : ℕ → ℕ)⟩ ⟨_, ekv_jedro (id : ℕ → ℕ)⟩

/-- Kviz: skupen element da a ∼ b in [a] = [b].
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-izrek-1
besedilo: »To je Izrek 1: skupen element bi po simetričnosti in tranzitivnosti dal $a \sim b$ in s tem $[a] = [b]$.« -/
theorem kviz_izrek1 (S : {R : α → α → Prop // Ekv R}) (a b : α) (h : (razred S.1 a ∩ razred S.1 b).Nonempty) :
    S.1 a b ∧ razred S.1 a = razred S.1 b := by
  obtain ⟨c, hc⟩ := h
  exact (izrek1_dokaz S.2 a b c hc).2

example := kviz_izrek1 ⟨_, ekv_jedro (id : ℕ → ℕ)⟩ 1 1 ⟨1, rfl, rfl⟩

/-- Kviz: 8 je število podmnožic množice {1, 2, 3}, ekvivalenc je toliko kot razbitij.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-podmnozice
besedilo: »To je število podmnožic. Ekvivalence ustrezajo razbitjem, ne podmnožicam.« -/
theorem kviz_podmnozice : (Finset.Icc 1 3).powerset.card = 8 ∧
    Nat.card {R : Fin 3 → Fin 3 → Prop // Ekv R} = Nat.card {F : Set (Set (Fin 3)) // Razb F} :=
  ⟨by decide, Nat.card_congr (prireditev (Fin 3))⟩

/-- Kviz: 6 = 3! je število permutacij.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-permutacije
besedilo: »To je število permutacij $3!$« -/
theorem kviz_permutacije : Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ Nat.factorial 3 = 6 := by decide

/-- Kviz: na {1, 2, 3} je 5 ekvivalenc.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-bell
besedilo: »Bellovo število $B_3 = 5$.« -/
theorem kviz_bell : Nat.card {R : Fin 3 → Fin 3 → Prop // Ekv R} = 5 ∧ B 3 = 5 :=
  ⟨by rw [st_vseh]; exact bell.2.2.2.1, by decide +kernel⟩

/-- Kviz: 4 ∣ x − y je ekvivalenca in jedro projekcije ℤ → ℤ₄, ta je surjektivna.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-z4
besedilo: »$\mathbb Z_4 = \mathbb Z/{\sim}$ za $x \sim y \iff 4 \mid x - y$, torej je faktorska množica.« -/
theorem kviz_z4 : Ekv (fun x y : ℤ => 4 ∣ x - y) ∧ (∀ x y : ℤ, ((x : ZMod 4) = y ↔ 4 ∣ x - y)) ∧
    Function.Surjective fun x : ℤ => (x : ZMod 4) := by
  have h : ∀ x y : ℤ, ((x : ZMod 4) = y ↔ 4 ∣ x - y) := fun x y => by
    rw [← sub_eq_zero, ← Int.cast_sub]; exact ZMod.intCast_zmod_eq_zero_iff_dvd _ 4
  refine ⟨?_, h, ZMod.intCast_surjective⟩
  have e : (fun x y : ℤ => 4 ∣ x - y) = fun x y : ℤ => (x : ZMod 4) = y := by ext x y; exact (h x y).symm
  rw [e]; exact ekv_jedro _

/-- Kviz: 4 ∤ 6, funkcije z g([x]₆) = [x]₄ ni.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-predstavnik
besedilo: »Dobra definiranost pomeni neodvisnost od predstavnika. Ker $4 \nmid 6$, predpis ni funkcija.« -/
theorem kviz_predstavnik : ¬ (4 : ℤ) ∣ 6 ∧ ¬ ∃ g : ZMod 6 → ZMod 4, ∀ x : ℤ, g x = x := ⟨by norm_num, napaka_predpis⟩

/-- Kviz: ≤ na ℝ ni simetrična.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-manjsi
besedilo: »$\le$ ni simetrična: $1 \le 2$, a $2 \not\le 1$.« -/
theorem kviz_manjsi : (1 : ℝ) ≤ 2 ∧ ¬ (2 : ℝ) ≤ 1 ∧ ¬ Sim (fun a b : ℝ => a ≤ b) :=
  ⟨by norm_num, by norm_num, fun h => absurd (h 1 2 (by norm_num)) (by norm_num)⟩

/-- Kviz: ⊆ na podmnožicah neprazne množice ni simetrična.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-vsebovanost
besedilo: »$\subseteq$ ni simetrična, zato ni ekvivalenca.« -/
theorem kviz_vsebovanost [Nonempty α] : ¬ Sim (fun a b : Set α => a ⊆ b) ∧ ¬ Ekv (fun a b : Set α => a ⊆ b) := by
  have h : ¬ Sim (fun a b : Set α => a ⊆ b) := fun h =>
    Set.univ_nonempty.ne_empty (Set.subset_empty_iff.mp (h ∅ (Set.univ : Set α) (Set.empty_subset _)))
  exact ⟨h, fun he => h he.2.1⟩

example := kviz_vsebovanost (α := ℕ)

/-- Kviz: enakost je refleksivna, simetrična, antisimetrična in tranzitivna.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-enakost
besedilo: »Enakost ima vse štiri lastnosti, zato taka relacija obstaja.« -/
theorem kviz_enakost : Ref (Eq : α → α → Prop) ∧ Sim (Eq : α → α → Prop) ∧ Anti (Eq : α → α → Prop) ∧
    Tra (Eq : α → α → Prop) := ⟨fun _ => rfl, fun _ _ h => h.symm, fun _ _ h => h.1, fun _ _ _ h => h.1.trans h.2⟩

/-- Kviz: simetrična in antisimetrična relacija je del enakosti, refleksivna vsebuje enakost.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-obe
besedilo: »Simetričnost in antisimetričnost skupaj dovolita $a \sim b$ le za $a = b$, refleksivnost pa zahteva vse pare $(a, a)$.« -/
theorem kviz_obe (R : α → α → Prop) : (Sim R ∧ Anti R → ∀ a b, R a b → a = b) ∧ (Ref R ↔ ∀ a b, a = b → R a b) :=
  ⟨fun h a b hab => h.2 a b ⟨hab, h.1 a b hab⟩, ⟨fun h a _ e => e ▸ h a, fun h a => h a a rfl⟩⟩

example := (kviz_obe (Eq : ℕ → ℕ → Prop)).1 ⟨fun _ _ h => h.symm, fun _ _ h => h.1⟩

/-- Kviz: relacija »ista učinkovina« je ekvivalenca, razred zdravila so vsa zdravila z isto učinkovino.
trditev: UNI-UPFAMNIT-DM1/ekvivalencne-relacije#kviz-ucinkovina
besedilo: »Relacija je jedro preslikave v učinkovino, razredi so skupine zamenljivih zdravil.« -/
theorem kviz_ucinkovina (u : α → β) : Ekv (fun x y => u x = u y) ∧ ∀ z, razred (fun x y => u x = u y) z = {x | u x = u z} :=
  ⟨ekv_jedro u, fun _ => rfl⟩

end Evklid.Lekcije.UNI_UPFAMNIT_DM1.EkvivalencneRelacije
