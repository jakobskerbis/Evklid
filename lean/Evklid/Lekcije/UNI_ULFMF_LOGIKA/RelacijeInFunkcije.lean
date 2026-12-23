/-
vir: content/lessons/UNI-ULFMF-LOGIKA/relacije-in-funkcije.md
sha256: 16a724d5ac55bc36bdc601a220efb1c8eeb0666269721d5e4b91ddd661932505
Model: relacija na A je `R : α → α → Prop` (podmnožica A × A); lastnosti `Ref`, `Sim`, `Anti`, `Tra`, `Ekv`, `Del`, `Lin` so
definirane natanko kot v lekciji, razred je `razred R a = {x | R x a}`, faktorska množica je množica vseh razredov. Končne
relacije na {1, 2, 3} so dane s seznamom parov (`rel A S`). Funkcija A → B je Leanova funkcija (povezava z relacijo z
natanko eno sliko je izrek `funkcija`); funkcije med končnima množicama so `Fin m → Fin n`, preštete so dejanske funkcije.
Ekvivalence na 3-elementni množici so preštete prek najmanjših predstavnikov razredov (`kan_bijekcija`).
Ni v Leanu: puščični diagrami in tabele kot slike (dokazan je njihov pomen), »rojen v istem mesecu« in druge zgodbe (dokazano
je splošno: relacija »ista slika« je ekvivalenca), šifriranje, topološko urejanje, kopičenje imen (domena, kodomena).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_LOGIKA.RelacijeInFunkcije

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

/-! ## Lastnosti relacij -/

/-- Razlaga 1: relacija < na {1, 2, 3} kot množica parov.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#manjse
besedilo: »na $A = \{1, 2, 3\}$ je relacija »$<$« množica $\{(1, 2), (1, 3), (2, 3)\}$.« -/
theorem manjse : (({1, 2, 3} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ)).filter (fun p => p.1 < p.2) =
    {(1, 2), (1, 3), (2, 3)} := by decide

/-- Refleksivnost: zanka na vsaki točki (vsi pari (a, a) so v relaciji).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#refleksivna
besedilo: »| refleksivna | $\forall a:\ a \,R\, a$ | zanka na *vsaki* točki |« -/
theorem refleksivna : (Ref R ↔ ∀ a, R a a) ∧ (Ref R ↔ Set.diagonal α ⊆ {p | R p.1 p.2}) := by
  refine ⟨Iff.rfl, fun h => ?_, fun h a => h (show (a, a) ∈ Set.diagonal α from rfl)⟩
  rintro ⟨a, b⟩ hab
  obtain rfl : a = b := hab
  exact h a

/-- Simetričnost: vsaka puščica ima nasprotno (obrat vsakega para je v relaciji).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#simetricna
besedilo: »| simetrična | $a \,R\, b \Rightarrow b \,R\, a$ | vsaka puščica ima nasprotno |« -/
theorem simetricna : (Sim R ↔ ∀ a b, (R a b → R b a)) ∧ (Sim R ↔ {p : α × α | R p.1 p.2} ⊆ {p | R p.2 p.1}) :=
  ⟨Iff.rfl, fun h p hp => h p.1 p.2 hp, fun h a b hab => h (show (a, b) ∈ {p : α × α | R p.1 p.2} from hab)⟩

example := (simetricna (R := fun a b : ℕ => a = b)).1.mpr fun _ _ h => h.symm

/-- Antisimetričnost: med različnima točkama nikoli obe smeri.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#antisimetricna
besedilo: »| antisimetrična | $a \,R\, b \wedge b \,R\, a \Rightarrow a = b$ | med različnima točkama nikoli obe smeri |« -/
theorem antisimetricna : (Anti R ↔ ∀ a b, (R a b ∧ R b a → a = b)) ∧ (Anti R ↔ ∀ a b, ¬ (a ≠ b ∧ R a b ∧ R b a)) :=
  ⟨Iff.rfl, fun h a b ⟨hne, hab⟩ => hne (h a b hab), fun h a b hab => by_contra fun hne => h a b ⟨hne, hab⟩⟩

example := (antisimetricna (R := fun a b : ℕ => a ≤ b)).1.mpr fun _ _ h => le_antisymm h.1 h.2

/-- Tranzitivnost: vsaka pot dveh puščic ima bližnjico (R ∘ R ⊆ R).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#tranzitivna
besedilo: »| tranzitivna | $a \,R\, b \wedge b \,R\, c \Rightarrow a \,R\, c$ | vsaka pot dveh puščic ima bližnjico |« -/
theorem tranzitivna : (Tra R ↔ ∀ a b c, (R a b ∧ R b c → R a c)) ∧ (Tra R ↔ Relation.Comp R R ≤ R) :=
  ⟨Iff.rfl, fun h a c ⟨b, hab⟩ => h a b c hab, fun h a b c hab => h a c ⟨b, hab⟩⟩

example := (tranzitivna (R := fun a b : ℕ => a ≤ b)).1.mpr fun _ _ _ h => h.1.trans h.2

/-- Razlaga 2: tranzitivnost za a, b, a.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#veriga-nazaj
besedilo: »Pri tranzitivnosti niso nujno različni: iz $a \,R\, b$ in $b \,R\, a$ sledi $a \,R\, a$.« -/
theorem veriga_nazaj (h : Tra R) (a b : α) (hab : R a b) (hba : R b a) : R a a := h a b a ⟨hab, hba⟩

example := veriga_nazaj (R := fun a b : ℕ => a ≤ b) (fun _ _ _ h => h.1.trans h.2) 1 1 le_rfl le_rfl

/-! ## Ekvivalenca in razredi -/

/-- Razlaga 3: ekvivalence »ista slika pri f« (npr. mesec rojstva), isti ostanek pri deljenju s 3, enakost.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#ekvivalenca-primeri
besedilo: »Primeri: »rojen v istem mesecu«, »ima isti ostanek pri deljenju s $3$«, enakost $=$.« -/
theorem ekvivalenca_primeri (f : α → β) : Ekv (fun a b => f a = f b) ∧ Ekv (fun x y : ℤ => x % 3 = y % 3) ∧
    Ekv (fun a b : α => a = b) := ⟨ekv_jedro f, ekv_jedro (· % 3), ekv_jedro id⟩

/-- Razlaga 3: razredi [a] = {x; x ∼ a} ekvivalence so razbitje; faktorska množica je množica razredov.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#razredi
besedilo: »Razredi so neprazni, se ne prekrivajo in skupaj pokrijejo $A$. Taki razdelitvi množice na kose rečemo **razbitje** ali **particija**. **Faktorska množica** $A/{\sim}$ je množica vseh razredov.« -/
theorem razredi (h : Ekv R) : (∀ S ∈ faktorska R, S.Nonempty) ∧
    (∀ S ∈ faktorska R, ∀ T ∈ faktorska R, S ≠ T → Disjoint S T) ∧ ⋃₀ faktorska R = Set.univ ∧
    faktorska R = {S | ∃ a, S = {x | R x a}} := by
  refine ⟨(faktorska_razb h).1, (faktorska_razb h).2.1, (faktorska_razb h).2.2, ?_⟩
  ext S
  exact ⟨fun ⟨a, ha⟩ => ⟨a, ha.symm⟩, fun ⟨a, ha⟩ => ⟨a, ha.symm⟩⟩

example := razredi (ekv_jedro (id : ℕ → ℕ))

/-- Razlaga 3 (premisli): skupen element c da a ∼ b in [a] = [b].
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#prekrivanje
besedilo: »Iz $c \sim a$ in $c \sim b$ po simetriji dobimo $a \sim c$ in $c \sim b$, po tranzitivnosti $a \sim b$. Potem je vsak element, ki je v relaciji z $a$, v relaciji tudi z $b$ in obratno, torej $[a] = [b]$. Razreda sta enaka ali disjunktna.« -/
theorem prekrivanje (h : Ekv R) (a b c : α) (hca : R c a) (hcb : R c b) : R a c ∧ R a b ∧ razred R a = razred R b ∧
    ∀ x y, (razred R x = razred R y ∨ Disjoint (razred R x) (razred R y)) := by
  have hac := h.2.1 _ _ hca
  have hab := h.2.2 _ _ _ ⟨hac, hcb⟩
  exact ⟨hac, hab, (razred_enak h a b).mp hab, enaka_ali_disjunktna h⟩

example := prekrivanje (ekv_jedro (id : ℕ → ℕ)) 1 1 1 rfl rfl

/-! ## Urejenost -/

/-- Delitelji števila 12. -/
abbrev D12 : Finset ℕ := {1, 2, 3, 4, 6, 12}

/-- Razlaga 4: ≤ na ℝ je linearna, ⊆ na P(A) delna urejenost; »deli« na deliteljih 12 je delna, ni pa linearna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#urejenost
besedilo: »Primera: $\le$ na $\mathbb{R}$ in $\subseteq$ na $\mathcal{P}(A)$. Če sta poleg tega poljubna dva elementa **primerljiva** ($a \preceq b$ ali $b \preceq a$), je urejenost **linearna**. Relacija $\le$ na $\mathbb{R}$ je linearna. Relacija »deli« na $\{1, 2, 3, 4, 6, 12\}$ je delna, ni pa linearna: $4 \nmid 6$ in $6 \nmid 4$.« -/
theorem urejenost : Del (fun a b : ℝ => a ≤ b) ∧ Del (fun S T : Set α => S ⊆ T) ∧ Lin (fun a b : ℝ => a ≤ b) ∧
    Del (fun a b : D12 => (a : ℕ) ∣ b) ∧ ¬ Lin (fun a b : D12 => (a : ℕ) ∣ b) ∧ ¬ 4 ∣ 6 ∧ ¬ 6 ∣ 4 := by
  have h : Del (fun a b : ℝ => a ≤ b) := ⟨le_refl, fun _ _ h => le_antisymm h.1 h.2, fun _ _ _ h => h.1.trans h.2⟩
  exact ⟨h, ⟨fun _ => subset_rfl, fun _ _ h => h.1.antisymm h.2, fun _ _ _ h => h.1.trans h.2⟩, ⟨h, le_total⟩,
    by decide, by decide, by decide, by decide⟩

/-! ## Funkcije -/

/-- Razlaga 5: relacija G, pri kateri ima vsak a natanko en b, je graf natanko ene funkcije f.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#funkcija
besedilo: »pri kateri ima vsak $a \in A$ *natanko en* $b \in B$ s $(a, b) \in f$. Ta $b$ označimo s $f(a)$.« -/
theorem funkcija (G : α → β → Prop) : (∀ a, ∃! b, G a b) ↔ ∃! f : α → β, ∀ a b, (G a b ↔ f a = b) := by
  constructor
  · intro h
    choose f hf using h
    refine ⟨f, fun a b => ⟨fun hab => ((hf a).2 b hab).symm, fun hab => hab ▸ (hf a).1⟩, ?_⟩
    intro g hg
    funext a
    exact (hg a (f a)).mp (hf a).1
  · rintro ⟨f, hf, -⟩ a
    exact ⟨f a, (hf a _).mpr rfl, fun b hb => ((hf a b).mp hb).symm⟩

/-- Razlaga 5: injektivnost; v vsako točko pride največ ena puščica.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#injektivna
besedilo: »**injektivna**, če različna elementa dobita različni sliki: $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$. V vsako točko $B$ pride *največ ena* puščica.« -/
theorem injektivna (f : α → β) : (Function.Injective f ↔ ∀ a₁ a₂, (f a₁ = f a₂ → a₁ = a₂)) ∧
    (Function.Injective f ↔ ∀ b, {a | f a = b}.Subsingleton) := by
  refine ⟨⟨fun h _ _ e => h e, fun h _ _ e => h _ _ e⟩, fun h b x hx y hy => h (hx.trans hy.symm), fun h x y e => ?_⟩
  exact h (f y) e rfl

example := (injektivna (fun n : ℕ => n + 1)).1.mpr fun _ _ h => Nat.succ_injective h

/-- Razlaga 5: surjektivnost; f(A) = B; v vsako točko pride vsaj ena puščica.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#surjektivna
besedilo: »**surjektivna**, če je vsak element kodomene slika česa: $\forall b \in B\ \exists a \in A:\ f(a) = b$, torej $f(A) = B$. V vsako točko $B$ pride *vsaj ena* puščica.« -/
theorem surjektivna (f : α → β) : (Function.Surjective f ↔ ∀ b, ∃ a, f a = b) ∧
    (Function.Surjective f ↔ Set.range f = Set.univ) ∧ (Function.Surjective f ↔ ∀ b, {a | f a = b}.Nonempty) :=
  ⟨Iff.rfl, Set.range_eq_univ.symm, Iff.rfl⟩

/-- Razlaga 5: bijektivnost; v vsako točko pride natanko ena puščica; bijekcija ima inverz.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#bijektivna
besedilo: »**bijektivna**, če je oboje. V vsako točko $B$ pride *natanko ena* puščica. Bijekcija ima **inverz** $f^{-1}: B \to A$.« -/
theorem bijektivna (f : α → β) : (Function.Bijective f ↔ Function.Injective f ∧ Function.Surjective f) ∧
    (Function.Bijective f ↔ ∀ b, ∃! a, f a = b) ∧
    (Function.Bijective f ↔ ∃ g : β → α, (∀ a, g (f a) = a) ∧ ∀ b, f (g b) = b) :=
  ⟨Iff.rfl, Function.bijective_iff_existsUnique f, Function.bijective_iff_has_inverse⟩

/-- Razlaga 5 (premisli): x² je bijekcija [0, ∞) → [0, ∞), kot ℝ → ℝ pa ni ne surjektivna ne injektivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kvadrat
besedilo: »Da: $f: [0, \infty) \to [0, \infty)$. Kodomena brez negativnih števil popravi surjektivnost, domena brez negativnih števil pa injektivnost (prej je bilo $f(-2) = f(2)$)« -/
theorem kvadrat : Set.BijOn (fun x : ℝ => x ^ 2) (Set.Ici 0) (Set.Ici 0) ∧ (-2 : ℝ) ^ 2 = 2 ^ 2 ∧
    ¬ Function.Injective (fun x : ℝ => x ^ 2) ∧ ¬ Function.Surjective (fun x : ℝ => x ^ 2) := by
  refine ⟨⟨fun x _ => sq_nonneg x, ?_, ?_⟩, by norm_num, fun h => ?_, fun h => ?_⟩
  · intro x hx y hy hxy
    exact (sq_eq_sq₀ hx hy).mp hxy
  · intro y hy
    exact ⟨√y, Real.sqrt_nonneg y, Real.sq_sqrt hy⟩
  · have h1 := @h (-2) 2 (by norm_num)
    norm_num at h1
  · obtain ⟨x, hx⟩ := h (-1)
    have h1 : x ^ 2 = -1 := hx
    nlinarith [sq_nonneg x]

/-! ## Primer 1 -/

/-- Relacija iz Primera 1. -/
abbrev R1 : Finset (ℕ × ℕ) := {(1, 1), (2, 2), (3, 3), (1, 2), (2, 1)}

/-- Primer 1: definicija ekvivalence in razreda; a je v svojem razredu.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-1-pravilo
besedilo: »Ekvivalenca: refleksivna, simetrična, tranzitivna; $[a] = \{x \in A ;\ x \,R\, a\}$« -/
theorem primer1_pravilo : (Ekv R ↔ Ref R ∧ Sim R ∧ Tra R) ∧ (∀ a, razred R a = {x | R x a}) ∧ (Ref R ↔ ∀ a, a ∈ razred R a) :=
  ⟨Iff.rfl, fun _ => rfl, Iff.rfl⟩

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-1-refleksivnost
besedilo: »1. Refleksivnost: $(1, 1)$, $(2, 2)$, $(3, 3)$ so v $R$, torej ima vsak element zanko.« -/
theorem primer1_refleksivnost : ((1, 1) ∈ R1 ∧ (2, 2) ∈ R1 ∧ (3, 3) ∈ R1) ∧ Ref (rel {1, 2, 3} R1) := by decide

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-1-simetricnost
besedilo: »2. Simetričnost: edini par različnih elementov je $(1, 2)$, njegov obrat $(2, 1)$ je tudi v $R$.« -/
theorem primer1_simetricnost : R1.filter (fun p => p.1 ≠ p.2) = {(1, 2), (2, 1)} ∧ Sim (rel {1, 2, 3} R1) := by decide

/-- Primer 1, korak 4: razredi [a] = {x ∈ A; x R a}.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-1-razredi
besedilo: »4. Razredi: $[1] = \{1, 2\} = [2]$ in $[3] = \{3\}$. Skupaj pokrijeta $A$ in se ne prekrivata.« -/
theorem primer1_razredi : ({1, 2, 3} : Finset ℕ).filter (fun x => (x, 1) ∈ R1) = {1, 2} ∧
    ({1, 2, 3} : Finset ℕ).filter (fun x => (x, 2) ∈ R1) = {1, 2} ∧
    ({1, 2, 3} : Finset ℕ).filter (fun x => (x, 3) ∈ R1) = {3} ∧
    ({1, 2} ∪ {3} : Finset ℕ) = {1, 2, 3} ∧ Disjoint ({1, 2} : Finset ℕ) {3} := by decide

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-1
besedilo: »5. Odgovor: $R$ je ekvivalenčna relacija; $A/R = \{\{1, 2\}, \{3\}\}$.« -/
theorem primer1 : Ekv (rel {1, 2, 3} R1) ∧
    ({1, 2, 3} : Finset ℕ).image (fun a => ({1, 2, 3} : Finset ℕ).filter fun x => (x, a) ∈ R1) = {{1, 2}, {3}} := by decide

/-! ## Primer 2 -/

/-- Primer 2: pravili za funkcije ℤ → ℤ.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2-pravilo
besedilo: »Injektivna: $f(x_1) = f(x_2) \Rightarrow x_1 = x_2$; surjektivna: $\forall y \in \mathbb{Z}\ \exists x \in \mathbb{Z}:\ f(x) = y$« -/
theorem primer2_pravilo (f : ℤ → ℤ) : (Function.Injective f ↔ ∀ x₁ x₂, (f x₁ = f x₂ → x₁ = x₂)) ∧
    (Function.Surjective f ↔ ∀ y, ∃ x, f x = y) := ⟨(injektivna f).1, Iff.rfl⟩

example := (primer2_pravilo (fun x => x)).1.mpr fun _ _ h => h

/-- Primer 2, korak 1 in 2 (računa z enakovrednostjo): 2x₁ + 1 = 2x₂ + 1 natanko pri x₁ = x₂.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2-korak-1
besedilo: »1. Injektivnost: naj bo $f(x_1) = f(x_2)$, torej $2x_1 + 1 = 2x_2 + 1$.« -/
theorem primer2_korak1 (x₁ x₂ : ℤ) : (fun x : ℤ => 2 * x + 1) x₁ = (fun x : ℤ => 2 * x + 1) x₂ ↔
    2 * x₁ + 1 = 2 * x₂ + 1 := Iff.rfl

/-- Primer 2, korak 2: f je injektivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2-korak-2
besedilo: »2. Odštejemo $1$ in delimo z $2$: $x_1 = x_2$. Pogoj velja za vse $x_1, x_2$, zato je $f$ injektivna.« -/
theorem primer2_korak2 : (∀ x₁ x₂ : ℤ, (2 * x₁ + 1 = 2 * x₂ + 1 ↔ x₁ = x₂)) ∧
    Function.Injective (fun x : ℤ => 2 * x + 1) := by
  have h : ∀ x₁ x₂ : ℤ, (2 * x₁ + 1 = 2 * x₂ + 1 ↔ x₁ = x₂) := fun x₁ x₂ => by omega
  exact ⟨h, fun x₁ x₂ e => (h x₁ x₂).mp e⟩

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2-korak-3
besedilo: »3. Surjektivnost: za dani $y$ rešimo $2x + 1 = y$ in dobimo $x = \dfrac{y - 1}{2}$.« -/
theorem primer2_korak3 (x y : ℝ) : 2 * x + 1 = y ↔ x = (y - 1) / 2 := by
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 4: rešitev v ℤ obstaja natanko pri lihem y; za y = 0 bi bil x = −1/2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2-korak-4
besedilo: »4. To je celo število le pri lihem $y$. Za $y = 0$ bi bil $x = -\dfrac{1}{2} \notin \mathbb{Z}$, zato $0$ ni slika nobenega celega števila.« -/
theorem primer2_korak4 : (∀ y : ℤ, ((∃ x : ℤ, 2 * x + 1 = y) ↔ Odd y)) ∧ (∀ x : ℚ, (2 * x + 1 = 0 ↔ x = -1 / 2)) ∧
    (¬ ∃ k : ℤ, (k : ℚ) = -1 / 2) ∧ ¬ ∃ x : ℤ, 2 * x + 1 = 0 := by
  refine ⟨fun y => ⟨fun ⟨x, h⟩ => ⟨x, h.symm⟩, fun ⟨x, h⟩ => ⟨x, h.symm⟩⟩, fun x => ?_, ?_, fun ⟨x, h⟩ => by omega⟩
  · constructor <;> intro h <;> linarith
  · rintro ⟨k, hk⟩
    have h1 : (2 * k : ℚ) = -1 := by rw [hk]; norm_num
    have h2 : 2 * k = -1 := by exact_mod_cast h1
    omega

/-- Primer 2, odgovor: zaloga vrednosti so liha števila; kot ℝ → ℝ je f bijekcija.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-2
besedilo: »5. Odgovor: $f$ je injektivna, ni pa surjektivna; njena zaloga vrednosti so liha cela števila. Kot $f: \mathbb{R} \to \mathbb{R}$ bi bila ista formula bijekcija.« -/
theorem primer2 : Function.Injective (fun x : ℤ => 2 * x + 1) ∧ ¬ Function.Surjective (fun x : ℤ => 2 * x + 1) ∧
    Set.range (fun x : ℤ => 2 * x + 1) = {y | Odd y} ∧ Function.Bijective (fun x : ℝ => 2 * x + 1) := by
  refine ⟨primer2_korak2.2, fun h => primer2_korak4.2.2.2 (h 0), Set.ext fun y => primer2_korak4.1 y, ?_, fun y => ?_⟩
  · intro x y h
    have h1 : 2 * x + 1 = 2 * y + 1 := h
    linarith
  · exact ⟨(y - 1) / 2, (primer2_korak3 _ _).mpr rfl⟩

/-! ## Primer 3 -/

/-- x ∼ y ⟺ 3 ∣ x − y. -/
def m3 (x y : ℤ) : Prop := 3 ∣ x - y

/-- Primer 3: deljivost s 3 in zapis x = 3q + r, r ∈ {0, 1, 2} (enoličen).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-pravilo
besedilo: »$3 \mid m \iff \exists k \in \mathbb{Z}:\ m = 3k$; vsak $x \in \mathbb{Z}$ zapišemo kot $x = 3q + r$, $r \in \{0, 1, 2\}$« -/
theorem primer3_pravilo : (∀ m : ℤ, (3 ∣ m ↔ ∃ k : ℤ, m = 3 * k)) ∧
    ∀ x : ℤ, ∃! p : ℤ × ℤ, x = 3 * p.1 + p.2 ∧ p.2 ∈ ({0, 1, 2} : Set ℤ) := by
  refine ⟨fun m => Iff.rfl, fun x => ⟨(x / 3, x % 3), ⟨by dsimp only; omega, ?_⟩, ?_⟩⟩
  · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
  · rintro ⟨q, r⟩ ⟨h1, h2⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h1 h2
    refine Prod.ext ?_ ?_ <;> dsimp only <;> omega

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-refleksivnost
besedilo: »1. Refleksivnost: $x - x = 0 = 3 \cdot 0$, torej $x \sim x$.« -/
theorem primer3_refleksivnost (x : ℤ) : x - x = 0 ∧ (0 : ℤ) = 3 * 0 ∧ m3 x x := ⟨sub_self x, by norm_num, ⟨0, by ring⟩⟩

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-simetricnost
besedilo: »2. Simetričnost: iz $x - y = 3k$ sledi $y - x = 3 \cdot (-k)$, torej $y \sim x$.« -/
theorem primer3_simetricnost (x y k : ℤ) (h : x - y = 3 * k) : y - x = 3 * (-k) ∧ m3 y x :=
  ⟨by linarith, -k, by linarith⟩

example := primer3_simetricnost 5 2 1 (by norm_num)

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-tranzitivnost
besedilo: »3. Tranzitivnost: iz $x - y = 3k$ in $y - z = 3l$ s seštevanjem dobimo $x - z = 3(k + l)$, torej $x \sim z$.« -/
theorem primer3_tranzitivnost (x y z k l : ℤ) (h : x - y = 3 * k) (h' : y - z = 3 * l) :
    x - z = 3 * (k + l) ∧ m3 x z := ⟨by linarith, k + l, by linarith⟩

example := primer3_tranzitivnost 8 5 2 1 1 (by norm_num) (by norm_num)

/-- m3 je ekvivalenca.
pomozno -/
theorem m3_ekv : Ekv m3 := ⟨fun x => (primer3_refleksivnost x).2.2, fun x y ⟨k, h⟩ => (primer3_simetricnost x y k h).2,
  fun x y z ⟨⟨k, h⟩, l, h'⟩ => (primer3_tranzitivnost x y z k l h h').2⟩

/-- Razred v m3 je množica števil z istim ostankom.
pomozno -/
theorem m3_razred (x : ℤ) : razred m3 x = {y | y % 3 = x % 3} := by
  ext y; simp only [razred, m3, Set.mem_ofPred_eq]; omega

/-- Primer 3, korak 4: x ∼ y natanko pri istem ostanku; razredi so trije.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-razredi
besedilo: »4. Razredi: $x \sim y$ natanko tedaj, ko imata $x$ in $y$ isti ostanek $r$. Razredi so trije: $[0] = \{\dots, -3, 0, 3, \dots\}$, $[1] = \{\dots, -2, 1, 4, \dots\}$, $[2] = \{\dots, -1, 2, 5, \dots\}$.« -/
theorem primer3_razredi : (∀ x y : ℤ, (m3 x y ↔ x % 3 = y % 3)) ∧ faktorska m3 = {razred m3 0, razred m3 1, razred m3 2} ∧
    (faktorska m3).ncard = 3 ∧ {-3, 0, 3} ⊆ razred m3 0 ∧ {-2, 1, 4} ⊆ razred m3 1 ∧ {-1, 2, 5} ⊆ razred m3 2 := by
  have h2 : faktorska m3 = {razred m3 0, razred m3 1, razred m3 2} := by
    ext S
    simp only [faktorska, Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff, m3_razred]
    constructor
    · rintro ⟨x, rfl⟩
      have h : x % 3 = 0 ∨ x % 3 = 1 ∨ x % 3 = 2 := by omega
      rcases h with h | h | h <;> simp [h]
    · rintro (rfl | rfl | rfl)
      exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
  have hne : ∀ x y : ℤ, x % 3 ≠ y % 3 → razred m3 x ≠ razred m3 y := fun x y h e => by
    have h1 := (razred_enak m3_ekv x y).mpr e
    simp only [m3] at h1; omega
  refine ⟨fun x y => by simp only [m3]; omega, h2, ?_, ?_, ?_, ?_⟩
  · rw [h2, Set.ncard_insert_of_notMem, Set.ncard_pair (hne 1 2 (by decide))]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
    exact ⟨hne 0 1 (by decide), hne 0 2 (by decide)⟩
  all_goals
    rw [m3_razred]; intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl <;> decide

/-- Primer 3, korak 5.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3-ostanka
besedilo: »5. Ostanka: $14 = 3 \cdot 4 + 2$ in $-7 = 3 \cdot (-3) + 2$. Obe imata ostanek $2$. Kontrola: $14 - (-7) = 21 = 3 \cdot 7$.« -/
theorem primer3_ostanka : (14 : ℤ) = 3 * 4 + 2 ∧ (-7 : ℤ) = 3 * (-3) + 2 ∧ (14 : ℤ) % 3 = 2 ∧ (-7 : ℤ) % 3 = 2 ∧
    (14 : ℤ) - (-7) = 21 ∧ (21 : ℤ) = 3 * 7 := by decide

/-- Primer 3, odgovor.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-3
besedilo: »6. Odgovor: $\sim$ je ekvivalenca s tremi razredi $[0]$, $[1]$, $[2]$; $14$ in $-7$ sta oba v razredu $[2]$.« -/
theorem primer3 : Ekv m3 ∧ faktorska m3 = {razred m3 0, razred m3 1, razred m3 2} ∧ (faktorska m3).ncard = 3 ∧
    14 ∈ razred m3 2 ∧ -7 ∈ razred m3 2 := by
  refine ⟨m3_ekv, primer3_razredi.2.1, primer3_razredi.2.2.1, ?_, ?_⟩ <;> rw [m3_razred] <;> decide

/-! ## Primer 4 -/

/-- Primer 4: vseh funkcij je 2³ = 8.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-4-vse
besedilo: »1. Vse funkcije: vsak od treh elementov $A$ izbere eno od dveh slik, zato jih je $2^3 = 8$.« -/
theorem primer4_vse : Fintype.card (Fin 3 → Fin 2) = 2 ^ 3 ∧ 2 ^ 3 = 8 := by simp

/-- Primer 4: injektivnih ni; vsaka funkcija dva različna elementa slika v isto.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-4-injektivne
besedilo: »2. Injektivnih ni: trije elementi gredo v dva, zato dva dobita isto sliko.« -/
theorem primer4_injektivne (f : Fin 3 → Fin 2) : ¬ Function.Injective f ∧ ∃ x y, x ≠ y ∧ f x = f y := by
  revert f; decide

/-- Primer 4: nesurjektivni sta 2 (konstantni), surjektivnih je 8 − 2 = 6.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#primer-4
besedilo: »Nesurjektivni sta le konstantni funkciji (vse v $a$ ali vse v $b$), torej $2$. Surjektivnih je $8 - 2 = 6$.« -/
theorem primer4 : (∀ f : Fin 3 → Fin 2, (¬ Function.Surjective f ↔ (∀ x, f x = 0) ∨ ∀ x, f x = 1)) ∧
    (Finset.univ.filter fun f : Fin 3 → Fin 2 => ¬ Function.Surjective f).card = 2 ∧
    (Finset.univ.filter fun f : Fin 3 → Fin 2 => Function.Surjective f).card = 8 - 2 ∧ 8 - 2 = 6 := by decide

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: enakost je simetrična in antisimetrična, {(1,2), (2,1), (2,3)} na {1, 2, 3} ni ne eno ne drugo.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#napaka-antisimetricna
besedilo: »enakost $=$ je simetrična in antisimetrična hkrati, relacija $\{(1, 2), (2, 1), (2, 3)\}$ pa ni ne eno ne drugo.« -/
theorem napaka_antisimetricna : Sim (fun a b : α => a = b) ∧ Anti (fun a b : α => a = b) ∧
    ¬ Sim (rel {1, 2, 3} {(1, 2), (2, 1), (2, 3)}) ∧ ¬ Anti (rel {1, 2, 3} {(1, 2), (2, 1), (2, 3)}) :=
  ⟨fun _ _ h => h.symm, fun _ _ h => h.1, by decide, by decide⟩

/-- Pogoste napake: {(1, 2), (2, 1)} na {1, 2} ni tranzitivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#napaka-tranzitivnost
besedilo: »iz $1 \,R\, 2$ in $2 \,R\, 1$ sledi zahteva $1 \,R\, 1$, ki je ni. Popravek: preveri vse verige, tudi tiste, ki se vrnejo.« -/
theorem napaka_tranzitivnost : (1, 1) ∉ ({(1, 2), (2, 1)} : Finset (ℕ × ℕ)) ∧ ¬ Tra (rel {1, 2} {(1, 2), (2, 1)}) := by
  decide

/-- Pogoste napake: enaka originala imata pri vsaki funkciji enaki sliki; injektivnost je obrat ali njegova kontrapozicija.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#napaka-injektivnost
besedilo: »to velja za *vsako* funkcijo. Popravek: dokazujemo obrat, $f(x_1) = f(x_2) \Rightarrow x_1 = x_2$, ali obrat po kontrapoziciji, $x_1 \neq x_2 \Rightarrow f(x_1) \neq f(x_2)$.« -/
theorem napaka_injektivnost (f : α → β) : (∀ x₁ x₂, (x₁ = x₂ → f x₁ = f x₂)) ∧
    (Function.Injective f ↔ ∀ x₁ x₂, (f x₁ = f x₂ → x₁ = x₂)) ∧
    (Function.Injective f ↔ ∀ x₁ x₂, (x₁ ≠ x₂ → f x₁ ≠ f x₂)) :=
  ⟨fun _ _ h => congrArg f h, ⟨fun h _ _ e => h e, fun h _ _ e => h _ _ e⟩,
    ⟨fun h _ _ hne e => hne (h e), fun h x y e => by_contra fun hne => h x y hne e⟩⟩

example := (napaka_injektivnost (fun n : ℕ => n + 1)).2.1.mpr fun _ _ h => Nat.succ_injective h

/-- Pogoste napake: x² kot ℝ → [0, ∞) je surjektivna, kot ℝ → ℝ ne.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#napaka-surjektivnost
besedilo: »kot $\mathbb{R} \to [0, \infty)$ je surjektivna. Popravek: vedno preveri, ali je vsak element *dane* kodomene zadet.« -/
theorem napaka_surjektivnost : Set.SurjOn (fun x : ℝ => x ^ 2) Set.univ (Set.Ici 0) ∧
    Set.MapsTo (fun x : ℝ => x ^ 2) Set.univ (Set.Ici 0) ∧ ¬ Function.Surjective (fun x : ℝ => x ^ 2) :=
  ⟨fun y hy => ⟨√y, trivial, Real.sq_sqrt hy⟩, fun x _ => sq_nonneg x, kvadrat.2.2.2⟩

/-- Povzetek: razredi ekvivalence.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#povzetek-ekvivalenca
besedilo: »Razredi $[a] = \{x ;\ x \sim a\}$ so enaki ali disjunktni in tvorijo razbitje $A$; $A/{\sim}$ je množica razredov.« -/
theorem povzetek_ekvivalenca (h : Ekv R) :
    (∀ a b, (razred R a = razred R b ∨ Disjoint (razred R a) (razred R b))) ∧ Razb (faktorska R) :=
  ⟨enaka_ali_disjunktna h, faktorska_razb h⟩

example := povzetek_ekvivalenca (ekv_jedro (id : ℕ → ℕ))

/-- Povzetek: ≤ na ℝ je linearna, »deli« na {1, 2, 3, 4, 6, 12} in ⊆ na P(ℕ) nista ({1} in {2} nista primerljivi).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#povzetek-urejenost
besedilo: »linearna, če sta vsaka dva elementa primerljiva ($\le$ je linearna, »deli« in $\subseteq$ nista).« -/
theorem povzetek_urejenost : (Lin R ↔ Del R ∧ ∀ a b, (R a b ∨ R b a)) ∧ Lin (fun a b : ℝ => a ≤ b) ∧
    ¬ Lin (fun a b : D12 => (a : ℕ) ∣ b) ∧ ¬ Lin (fun S T : Set ℕ => S ⊆ T) := by
  refine ⟨Iff.rfl, (urejenost (α := ℕ)).2.2.1, by decide, fun h => ?_⟩
  have h1 := h.2 {1} {2}
  simp at h1

/-- Povzetek: injektivna, surjektivna, bijektivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#povzetek-injektivna
besedilo: »Injektivna: $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$. Surjektivna: $f(A) = B$. Bijektivna: oboje, ima inverz.« -/
theorem povzetek_injektivna (f : α → β) : (Function.Injective f ↔ ∀ a₁ a₂, (f a₁ = f a₂ → a₁ = a₂)) ∧
    (Function.Surjective f ↔ Set.range f = Set.univ) ∧
    (Function.Bijective f ↔ Function.Injective f ∧ Function.Surjective f) ∧
    (Function.Bijective f ↔ ∃ g : β → α, (∀ a, g (f a) = a) ∧ ∀ b, f (g b) = b) :=
  ⟨(injektivna f).1, (surjektivna f).2.1, Iff.rfl, Function.bijective_iff_has_inverse⟩

example := (povzetek_injektivna (fun n : ℕ => n + 1)).1.mpr fun _ _ h => Nat.succ_injective h

/-! ## Naloga 1 -/

/-- x ∼ y ⟺ 5 ∣ x² − y². -/
def k5 (x y : ℤ) : Prop := 5 ∣ x ^ 2 - y ^ 2

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-refleksivnost
besedilo: »1. Refleksivnost: $x^2 - x^2 = 0 = 5 \cdot 0$, torej $x \sim x$.« -/
theorem naloga1_refleksivnost (x : ℤ) : x ^ 2 - x ^ 2 = 0 ∧ (0 : ℤ) = 5 * 0 ∧ k5 x x :=
  ⟨sub_self _, by norm_num, ⟨0, by ring⟩⟩

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-simetricnost
besedilo: »2. Simetričnost: iz $x^2 - y^2 = 5k$ sledi $y^2 - x^2 = 5 \cdot (-k)$, torej $y \sim x$.« -/
theorem naloga1_simetricnost (x y k : ℤ) (h : x ^ 2 - y ^ 2 = 5 * k) : y ^ 2 - x ^ 2 = 5 * (-k) ∧ k5 y x :=
  ⟨by linarith, -k, by linarith⟩

example := naloga1_simetricnost 3 2 1 (by norm_num)

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-tranzitivnost
besedilo: »3. Tranzitivnost: iz $x^2 - y^2 = 5k$ in $y^2 - z^2 = 5l$ s seštevanjem dobimo $x^2 - z^2 = 5(k + l)$, torej $x \sim z$.« -/
theorem naloga1_tranzitivnost (x y z k l : ℤ) (h : x ^ 2 - y ^ 2 = 5 * k) (h' : y ^ 2 - z ^ 2 = 5 * l) :
    x ^ 2 - z ^ 2 = 5 * (k + l) ∧ k5 x z := ⟨by linarith, k + l, by linarith⟩

example := naloga1_tranzitivnost 3 2 2 1 0 (by norm_num) (by norm_num)

/-- k5 je ekvivalenca.
pomozno -/
theorem k5_ekv : Ekv k5 := ⟨fun x => (naloga1_refleksivnost x).2.2, fun x y ⟨k, h⟩ => (naloga1_simetricnost x y k h).2,
  fun x y z ⟨⟨k, h⟩, l, h'⟩ => (naloga1_tranzitivnost x y z k l h h').2⟩

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-korak-4
besedilo: »Potem je $x^2 = 5(5q^2 + 2qr) + r^2$, zato ima $x^2$ pri deljenju s $5$ isti ostanek kot $r^2$.« -/
theorem naloga1_korak4 (x q r : ℤ) (h : x = 5 * q + r) :
    x ^ 2 = 5 * (5 * q ^ 2 + 2 * q * r) + r ^ 2 ∧ x ^ 2 % 5 = r ^ 2 % 5 := by
  have h1 : x ^ 2 = 5 * (5 * q ^ 2 + 2 * q * r) + r ^ 2 := by rw [h]; ring
  exact ⟨h1, by rw [h1]; omega⟩

example := naloga1_korak4 13 2 3 (by norm_num)

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-korak-5
besedilo: »5. Ostanki kvadratov: $0^2 = 0$, $1^2 = 1$, $2^2 = 4$, $3^2 = 9 = 5 + 4$, $4^2 = 16 = 15 + 1$. Za $r = 0, 1, 2, 3, 4$ so ostanki $0, 1, 4, 4, 1$.« -/
theorem naloga1_korak5 : 0 ^ 2 = 0 ∧ 1 ^ 2 = 1 ∧ 2 ^ 2 = 4 ∧ 3 ^ 2 = 9 ∧ 9 = 5 + 4 ∧ 4 ^ 2 = 16 ∧ 16 = 15 + 1 ∧
    [0, 1, 2, 3, 4].map (fun r => r ^ 2 % 5) = [0, 1, 4, 4, 1] := by decide

/-- Ostanek x² pri deljenju s 5 glede na ostanek x.
pomozno -/
theorem kvadrat5 (x : ℤ) : (x % 5 = 0 ∧ x ^ 2 % 5 = 0) ∨ (x % 5 = 1 ∧ x ^ 2 % 5 = 1) ∨ (x % 5 = 2 ∧ x ^ 2 % 5 = 4) ∨
    (x % 5 = 3 ∧ x ^ 2 % 5 = 4) ∨ (x % 5 = 4 ∧ x ^ 2 % 5 = 1) := by
  have h := (naloga1_korak4 x (x / 5) (x % 5) (by omega)).2
  have h1 : x % 5 = 0 ∨ x % 5 = 1 ∨ x % 5 = 2 ∨ x % 5 = 3 ∨ x % 5 = 4 := by omega
  rcases h1 with h1 | h1 | h1 | h1 | h1 <;> rw [h1] at h <;> simp [h1, h]

/-- x ∼ y natanko pri istem ostanku kvadratov.
pomozno -/
theorem k5_ostanek (x y : ℤ) : k5 x y ↔ x ^ 2 % 5 = y ^ 2 % 5 := by simp only [k5]; omega

/-- Razredi k5.
pomozno -/
theorem k5_razredi : razred k5 0 = {x | x % 5 = 0} ∧ razred k5 1 = {x | x % 5 = 1 ∨ x % 5 = 4} ∧
    razred k5 2 = {x | x % 5 = 2 ∨ x % 5 = 3} := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;> simp only [razred, Set.mem_ofPred_eq, k5_ostanek] <;>
    rcases kvadrat5 x with h | h | h | h | h <;> simp [h.1, h.2]

/-- Naloga 1, korak 6: trije razredi po ostankih 0; 1 ali 4; 2 ali 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-razredi
besedilo: »6. Velja $x \sim y$ natanko tedaj, ko imata $x^2$ in $y^2$ isti ostanek. Razredi so zato trije: $[0]$ so števila z ostankom $0$, $[1]$ števila z ostankom $1$ ali $4$, $[2]$ števila z ostankom $2$ ali $3$.« -/
theorem naloga1_razredi : (∀ x y : ℤ, (k5 x y ↔ x ^ 2 % 5 = y ^ 2 % 5)) ∧
    faktorska k5 = {razred k5 0, razred k5 1, razred k5 2} ∧ (faktorska k5).ncard = 3 ∧
    razred k5 0 = {x | x % 5 = 0} ∧ razred k5 1 = {x | x % 5 = 1 ∨ x % 5 = 4} ∧
    razred k5 2 = {x | x % 5 = 2 ∨ x % 5 = 3} := by
  have h2 : faktorska k5 = {razred k5 0, razred k5 1, razred k5 2} := by
    ext S
    simp only [faktorska, Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨x, rfl⟩
      simp only [← razred_enak k5_ekv, k5_ostanek]
      rcases kvadrat5 x with h | h | h | h | h <;> simp [h.2]
    · rintro (rfl | rfl | rfl)
      exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
  refine ⟨k5_ostanek, h2, ?_, k5_razredi⟩
  have hne : ∀ x y : ℤ, ¬ k5 x y → razred k5 x ≠ razred k5 y := fun x y h e => h ((razred_enak k5_ekv x y).mpr e)
  rw [h2, Set.ncard_insert_of_notMem, Set.ncard_pair (hne 1 2 (by rw [k5_ostanek]; decide))]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
  exact ⟨hne 0 1 (by rw [k5_ostanek]; decide), hne 0 2 (by rw [k5_ostanek]; decide)⟩

/-- Naloga 1, korak 7.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-korak-7
besedilo: »7. Preverimo: $13 = 5 \cdot 2 + 3$ in $-8 = 5 \cdot (-2) + 2$. Ostanka $3$ in $2$ sta v istem razredu. Kontrola: $13^2 - (-8)^2 = 169 - 64 = 105 = 5 \cdot 21$.« -/
theorem naloga1_korak7 : (13 : ℤ) = 5 * 2 + 3 ∧ (-8 : ℤ) = 5 * (-2) + 2 ∧ (3 : ℤ) ∈ razred k5 2 ∧ (2 : ℤ) ∈ razred k5 2 ∧
    (13 : ℤ) ^ 2 - (-8) ^ 2 = 169 - 64 ∧ (169 : ℤ) - 64 = 105 ∧ (105 : ℤ) = 5 * 21 := by
  rw [k5_razredi.2.2]; decide

/-- Relacija »isti ostanek pri deljenju s 5«. -/
def o5 (x y : ℤ) : Prop := x % 5 = y % 5

/-- Naloga 1, korak 8: 2 ∼ 3 brez istega ostanka; »isti ostanek« ima 5 razredov, ∼ pa 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1-korak-8
besedilo: »8. Relaciji nista isti: $2 \sim 3$, ker je $2^2 - 3^2 = -5$, a $2$ in $3$ nimata istega ostanka. Relacija »isti ostanek« ima $5$ razredov, $\sim$ pa $3$.« -/
theorem naloga1_korak8 : k5 2 3 ∧ (2 : ℤ) ^ 2 - 3 ^ 2 = -5 ∧ ¬ o5 2 3 ∧ k5 ≠ o5 ∧ (faktorska o5).ncard = 5 ∧
    (faktorska k5).ncard = 3 := by
  have h1 : k5 2 3 := ⟨-1, by norm_num⟩
  have h2 : ¬ o5 2 3 := by unfold o5; decide
  refine ⟨h1, by norm_num, h2, fun h => h2 (h ▸ h1), ?_, naloga1_razredi.2.2.1⟩
  have h3 : Ekv o5 := ekv_jedro (· % 5)
  have h4 : faktorska o5 = (fun r : ℤ => razred o5 r) '' ↑(Finset.Icc (0 : ℤ) 4) := by
    ext S
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨x % 5, by simp only [Finset.coe_Icc, Set.mem_Icc]; omega, ?_⟩
      exact (razred_enak h3 _ _).mp (by simp only [o5]; omega)
    · rintro ⟨r, -, rfl⟩; exact ⟨r, rfl⟩
  rw [h4, Set.InjOn.ncard_image, Set.ncard_coe_finset]
  · decide
  · intro x hx y hy hxy
    have h5 := (razred_enak h3 x y).mpr hxy
    simp only [Finset.coe_Icc, Set.mem_Icc] at hx hy
    simp only [o5] at h5
    omega

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-1
besedilo: »9. Odgovor: $\sim$ je ekvivalenca s tremi razredi $[0]$, $[1]$, $[2]$; $13$ in $-8$ sta oba v $[2]$; relacija ni ista kot »isti ostanek pri deljenju s $5$«.« -/
theorem naloga1 : Ekv k5 ∧ faktorska k5 = {razred k5 0, razred k5 1, razred k5 2} ∧ (faktorska k5).ncard = 3 ∧
    13 ∈ razred k5 2 ∧ -8 ∈ razred k5 2 ∧ k5 ≠ o5 := by
  refine ⟨k5_ekv, naloga1_razredi.2.1, naloga1_razredi.2.2.1, ?_, ?_, naloga1_korak8.2.2.2.1⟩ <;>
    rw [k5_razredi.2.2] <;> decide

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-1
besedilo: »1. Vseh funkcij $A \to B$: vsak od štirih elementov izbere eno od treh slik, zato jih je $3^4 = 81$.« -/
theorem naloga2_korak1 : Fintype.card (Fin 4 → Fin 3) = 3 ^ 4 ∧ 3 ^ 4 = 81 := by simp

/-- Naloga 2, korak 2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-2
besedilo: »2. Injektivnih $A \to B$ ni: štirje elementi gredo v tri, zato dva dobita isto sliko.« -/
theorem naloga2_korak2 (f : Fin 4 → Fin 3) : ¬ Function.Injective f ∧ ∃ x y, x ≠ y ∧ f x = f y := by
  have h : ∃ x y, x ≠ y ∧ f x = f y := Fintype.exists_ne_map_eq_of_card_lt f (by simp)
  exact ⟨fun hi => let ⟨_, _, hne, he⟩ := h; hne (hi he), h⟩

/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-3
besedilo: »Funkcij, ki zgrešijo izbrani element, je $2^4 = 16$, izbrani element pa je lahko vsak od treh.« -/
theorem naloga2_korak3 : (∀ b : Fin 3, (Finset.univ.filter fun f : Fin 4 → Fin 3 => ∀ x, f x ≠ b).card = 2 ^ 4) ∧
    2 ^ 4 = 16 ∧ Fintype.card (Fin 3) = 3 := by decide +kernel

/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-4
besedilo: »4. Funkcije, ki zgrešijo dva elementa, so konstantne in smo jih odšteli dvakrat. Take so $3$, zato jih enkrat prištejemo nazaj.« -/
theorem naloga2_korak4 : (∀ f : Fin 4 → Fin 3, ((∃ b c, b ≠ c ∧ ∀ x, f x ≠ b ∧ f x ≠ c) ↔ ∃ c, ∀ x, f x = c)) ∧
    (Finset.univ.filter fun f : Fin 4 → Fin 3 => ∃ c, ∀ x, f x = c).card = 3 := by decide +kernel

/-- Naloga 2, korak 5.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-5
besedilo: »5. Surjektivnih je $81 - 3 \cdot 16 + 3 = 36$.« -/
theorem naloga2_korak5 : (Finset.univ.filter fun f : Fin 4 → Fin 3 => Function.Surjective f).card = 81 - 3 * 16 + 3 ∧
    81 - 3 * 16 + 3 = 36 := by decide +kernel

/-- Naloga 2, korak 6.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-6
besedilo: »6. Vseh funkcij $B \to A$ je $4^3 = 64$.« -/
theorem naloga2_korak6 : Fintype.card (Fin 3 → Fin 4) = 4 ^ 3 ∧ 4 ^ 3 = 64 := by simp

/-- Naloga 2, korak 7.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-7
besedilo: »7. Injektivne $B \to A$: $a$ ima $4$ možne slike, $b$ še $3$, $c$ še $2$, torej $4 \cdot 3 \cdot 2 = 24$.« -/
theorem naloga2_korak7 : (Finset.univ.filter fun f : Fin 3 → Fin 4 => Function.Injective f).card = 4 * 3 * 2 ∧
    4 * 3 * 2 = 24 := by decide +kernel

/-- Naloga 2, korak 8.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2-korak-8
besedilo: »8. Surjektivnih $B \to A$ ni: trije elementi imajo največ tri različne slike, $A$ pa ima štiri elemente.« -/
theorem naloga2_korak8 (f : Fin 3 → Fin 4) : ¬ Function.Surjective f ∧ (Finset.univ.image f).card ≤ 3 := by
  refine ⟨fun h => ?_, Finset.card_image_le.trans (by simp)⟩
  have h1 := Fintype.card_le_of_surjective f h
  simp at h1

/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-2
besedilo: »9. Odgovor: $A \to B$: $81$ vseh, $0$ injektivnih, $36$ surjektivnih. $B \to A$: $64$ vseh, $24$ injektivnih, $0$ surjektivnih.« -/
theorem naloga2 : Fintype.card (Fin 4 → Fin 3) = 81 ∧
    (Finset.univ.filter fun f : Fin 4 → Fin 3 => Function.Injective f).card = 0 ∧
    (Finset.univ.filter fun f : Fin 4 → Fin 3 => Function.Surjective f).card = 36 ∧
    Fintype.card (Fin 3 → Fin 4) = 64 ∧ (Finset.univ.filter fun f : Fin 3 → Fin 4 => Function.Injective f).card = 24 ∧
    (Finset.univ.filter fun f : Fin 3 → Fin 4 => Function.Surjective f).card = 0 := by decide +kernel

/-! ## Naloga 3 -/

/-- Naloga 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-injektivna
besedilo: »1. Funkcija $f: A \to B$ je injektivna, če za vse $a_1, a_2 \in A$ velja $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$.« -/
theorem naloga3_injektivna (f : α → β) : Function.Injective f ↔ ∀ a₁ a₂, (f a₁ = f a₂ → a₁ = a₂) := (injektivna f).1

example := (naloga3_injektivna (fun n : ℕ => n + 1)).mpr fun _ _ h => Nat.succ_injective h

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-surjektivna
besedilo: »2. Funkcija $f: A \to B$ je surjektivna, če velja $\forall b \in B\ \exists a \in A:\ f(a) = b$, torej $f(A) = B$.« -/
theorem naloga3_surjektivna (f : α → β) : (Function.Surjective f ↔ ∀ b, ∃ a, f a = b) ∧
    (Function.Surjective f ↔ Set.range f = Set.univ) := ⟨Iff.rfl, (surjektivna f).2.1⟩

/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-korak-3
besedilo: »3. Dokaz: naj bo $g \circ f$ injektiven in $f(a_1) = f(a_2)$. Na obeh straneh uporabimo $g$: $g(f(a_1)) = g(f(a_2))$.« -/
theorem naloga3_korak3 (f : α → β) (g : β → γ) (a₁ a₂ : α) (h : f a₁ = f a₂) : g (f a₁) = g (f a₂) := congrArg g h

example := naloga3_korak3 (fun n : ℕ => n) (fun n : ℕ => n) 1 1 rfl

/-- Naloga 3, korak 4: iz injektivnosti g ∘ f sledi injektivnost f.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-korak-4
besedilo: »4. To pomeni $(g \circ f)(a_1) = (g \circ f)(a_2)$. Ker je $g \circ f$ injektiven, sledi $a_1 = a_2$. Torej je $f$ injektivna.« -/
theorem naloga3_korak4 (f : α → β) (g : β → γ) (h : Function.Injective (g ∘ f)) : Function.Injective f :=
  fun a₁ a₂ e => h (show (g ∘ f) a₁ = (g ∘ f) a₂ from naloga3_korak3 f g a₁ a₂ e)

example := naloga3_korak4 (fun n : ℕ => n) (fun n : ℕ => n) fun _ _ h => h

/-- Naloga 3, korak 5: A = C enoelementni, B dvoelementna, f(1) = a, g konstantna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-korak-5
besedilo: »5. Funkcija $g$ ni nujno injektivna. Protiprimer: $A = \{1\}$, $B = \{a, b\}$, $C = \{1\}$, $f(1) = a$, $g(a) = g(b) = 1$.« -/
theorem naloga3_korak5 : ∃ (f : Fin 1 → Fin 2) (g : Fin 2 → Fin 1), f 0 = 0 ∧ g 0 = 0 ∧ g 1 = 0 ∧
    Function.Injective (g ∘ f) ∧ ¬ Function.Injective g := ⟨fun _ => 0, fun _ => 0, by decide⟩

/-- Naloga 3, korak 6.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3-korak-6
besedilo: »6. Kompozitum $g \circ f: \{1\} \to \{1\}$ je identiteta, torej injektiven. Funkcija $g$ pa ni injektivna, ker je $g(a) = g(b)$ in $a \neq b$.« -/
theorem naloga3_korak6 (f : Fin 1 → Fin 2) (g : Fin 2 → Fin 1) : g ∘ f = id ∧ Function.Injective (g ∘ f) ∧
    g 0 = g 1 ∧ (0 : Fin 2) ≠ 1 ∧ ¬ Function.Injective g := by
  have h : g 0 = g 1 := Subsingleton.elim _ _
  exact ⟨funext fun _ => Subsingleton.elim _ _, Function.injective_of_subsingleton _, h, by decide,
    fun hi => absurd (hi h) (by decide)⟩

/-- Naloga 3, sklep: g mora biti injektivna le na f(A).
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#naloga-3
besedilo: »7. Sklep: iz injektivnosti $g \circ f$ sledi injektivnost $f$, ne pa $g$. Funkcija $g$ mora biti injektivna le na zalogi vrednosti $f(A)$« -/
theorem naloga3 (f : α → β) (g : β → γ) (h : Function.Injective (g ∘ f)) :
    Function.Injective f ∧ Set.InjOn g (Set.range f) := by
  refine ⟨naloga3_korak4 f g h, ?_⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ e
  exact congrArg f (h e)

example := naloga3 (fun n : ℕ => n) (fun n : ℕ => n) fun _ _ h => h

/-! ## Drugače -/

/-- Uporaba: (a, b) ∼ (c, d) ⟺ ad = bc je na parih z b ≠ 0 ekvivalenca, ki pove, da sta ulomka enaka; 1/2 = 3/6.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#ulomki
besedilo: »Racionalna števila so razredi parov celih števil $(a, b)$, $b \neq 0$, pri $(a, b) \sim (c, d) \iff ad = bc$, zato sta $\frac{1}{2}$ in $\frac{3}{6}$ isto število.« -/
theorem ulomki : Ekv (fun p q : ℤ × {b : ℤ // b ≠ 0} => p.1 * q.2 = p.2 * q.1) ∧
    (∀ p q : ℤ × {b : ℤ // b ≠ 0}, (p.1 * q.2 = p.2 * q.1 ↔ (p.1 : ℚ) / (p.2 : ℤ) = (q.1 : ℚ) / (q.2 : ℤ))) ∧
    (1 : ℤ) * 6 = 2 * 3 ∧ (1 : ℚ) / 2 = 3 / 6 := by
  have h : ∀ p q : ℤ × {b : ℤ // b ≠ 0},
      (p.1 * q.2 = p.2 * q.1 ↔ (p.1 : ℚ) / (p.2 : ℤ) = (q.1 : ℚ) / (q.2 : ℤ)) := by
    rintro ⟨a, b, hb⟩ ⟨c, d, hd⟩
    have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
    have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
    rw [div_eq_div_iff hb' hd']
    constructor
    · intro e
      have e' : a * d = b * c := e
      have e2 : (a : ℚ) * d = b * c := by exact_mod_cast e'
      rw [e2]; ring
    · intro e
      have e2 : a * d = c * b := by exact_mod_cast e
      exact e2.trans (mul_comm c b)
  refine ⟨?_, h, by norm_num, by norm_num⟩
  have h2 := ekv_jedro fun p : ℤ × {b : ℤ // b ≠ 0} => (p.1 : ℚ) / (p.2 : ℤ)
  exact ⟨fun p => (h _ _).mpr (h2.1 p), fun p q e => (h _ _).mpr (h2.2.1 p q ((h _ _).mp e)),
    fun p q r e => (h _ _).mpr (h2.2.2 p q r ⟨(h _ _).mp e.1, (h _ _).mp e.2⟩)⟩

example := ulomki.2.1 (1, ⟨2, by norm_num⟩) (3, ⟨6, by norm_num⟩)

/-- Uporaba: rešljivost sistema za vsak b je surjektivnost, enoličnost (največ ena rešitev za vsak b) injektivnost preslikave x ↦ Ax.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#linearni-sistem
besedilo: »sistem $A\vec{x} = \vec{b}$ rešljiv za vsak $\vec{b}$ natanko tedaj, ko je preslikava $\vec{x} \mapsto A\vec{x}$ surjektivna. Rešitev je enolična natanko tedaj, ko je preslikava injektivna.« -/
theorem linearni_sistem {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    ((∀ b, ∃ x, A.mulVec x = b) ↔ Function.Surjective A.mulVec) ∧
    ((∀ b, {x | A.mulVec x = b}.Subsingleton) ↔ Function.Injective A.mulVec) := ⟨Iff.rfl, (injektivna _).2.symm⟩

/-- Ekvivalence na α in razbitja α so v bijekciji (razredi, »v istem kosu«). -/
def prireditev (α : Type*) : {R : α → α → Prop // Ekv R} ≃ {F : Set (Set α) // Razb F} where
  toFun R := ⟨faktorska R.1, faktorska_razb R.2⟩
  invFun F := ⟨vKosu F.1, vKosu_ekv F.2⟩
  left_inv R := Subtype.ext (vKosu_faktorska R.2)
  right_inv F := Subtype.ext (faktorska_vKosu F.2)

/-- Bolj natančno: razbitje da ekvivalenco »v istem kosu«, njeni razredi so kosi; ekvivalenc je toliko kot razbitij, na 3-elementni množici 5.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#razbitje-in-ekvivalenca
besedilo: »Obratno: če je $\{A_i\}$ razbitje $A$, je $x \sim y \iff \exists i:\ x, y \in A_i$ ekvivalenca, katere razredi so ravno $A_i$. Na množici s $3$ elementi je zato ekvivalenc toliko kot razbitij, to je $5$.« -/
theorem razbitje_in_ekvivalenca (F : Set (Set α)) (hF : Razb F) : Ekv (vKosu F) ∧ faktorska (vKosu F) = F ∧
    Nat.card {R : Fin 3 → Fin 3 → Prop // Ekv R} = Nat.card {F : Set (Set (Fin 3)) // Razb F} ∧
    Nat.card {F : Set (Set (Fin 3)) // Razb F} = 5 := by
  refine ⟨vKosu_ekv hF, faktorska_vKosu hF, Nat.card_congr (prireditev (Fin 3)), ?_⟩
  rw [← Nat.card_congr (prireditev (Fin 3)), ← Nat.card_congr (Equiv.ofBijective _ (kan_bijekcija 3)), Nat.card_eq_fintype_card]
  decide +kernel

example := razbitje_in_ekvivalenca (faktorska fun a b : ℕ => a = b) (faktorska_razb (ekv_jedro id))

/-- Bolj natančno: inverz obstaja natanko pri bijektivni funkciji; g ∘ f = id da injektivnost, f ∘ g = id surjektivnost.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#inverz
besedilo: »**Inverz in bijektivnost.** Funkcija $f: A \to B$ ima inverz $g: B \to A$ z $g \circ f = \mathrm{id}_A$ in $f \circ g = \mathrm{id}_B$ natanko tedaj, ko je bijektivna. Iz $g \circ f = \mathrm{id}_A$ sledi injektivnost: $f(a_1) = f(a_2) \Rightarrow a_1 = g(f(a_1)) = g(f(a_2)) = a_2$. Iz $f \circ g = \mathrm{id}_B$ sledi surjektivnost: $b = f(g(b))$.« -/
theorem inverz (f : α → β) : ((∃ g : β → α, g ∘ f = id ∧ f ∘ g = id) ↔ Function.Bijective f) ∧
    ∀ g : β → α, ((g ∘ f = id → Function.Injective f) ∧ (f ∘ g = id → Function.Surjective f)) := by
  have h : ∀ g : β → α, ((g ∘ f = id → Function.Injective f) ∧ (f ∘ g = id → Function.Surjective f)) := by
    refine fun g => ⟨fun h a₁ a₂ e => ?_, fun h b => ⟨g b, congrFun h b⟩⟩
    calc a₁ = g (f a₁) := (congrFun h a₁).symm
      _ = g (f a₂) := by rw [e]
      _ = a₂ := congrFun h a₂
  refine ⟨⟨fun ⟨g, h1, h2⟩ => ⟨(h g).1 h1, (h g).2 h2⟩, fun hf => ?_⟩, h⟩
  obtain ⟨g, h1, h2⟩ := Function.bijective_iff_has_inverse.mp hf
  exact ⟨g, funext h1, funext h2⟩

example := ((inverz (id : ℕ → ℕ)).2 id).1 rfl

/-- Bolj natančno: kompozitum.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kompozitum
besedilo: »Kompozitum injektivnih funkcij je injektiven, kompozitum surjektivnih je surjektiven. Če je $g \circ f$ injektiven, je $f$ injektivna; če je $g \circ f$ surjektiven, je $g$ surjektivna.« -/
theorem kompozitum (f : α → β) (g : β → γ) :
    (Function.Injective g ∧ Function.Injective f → Function.Injective (g ∘ f)) ∧
    (Function.Surjective g ∧ Function.Surjective f → Function.Surjective (g ∘ f)) ∧
    (Function.Injective (g ∘ f) → Function.Injective f) ∧ (Function.Surjective (g ∘ f) → Function.Surjective g) :=
  ⟨fun h => h.1.comp h.2, fun h => h.1.comp h.2, naloga3_korak4 f g, fun h => h.of_comp⟩

example := (kompozitum (id : ℕ → ℕ) (id : ℕ → ℕ)).1 ⟨fun _ _ h => h, fun _ _ h => h⟩

/-- Bolj natančno: relacij je 2^(n²) (podmnožice A × A), pri n = 3 je 512; funkcij |B|^|A|; bijekcij med 3-elementnima 6.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#stetje
besedilo: »Relacij na $n$-elementni množici je $2^{n^2}$, ker je to število podmnožic $A \times A$; pri $n = 3$ jih je $2^9 = 512$. Funkcij $A \to B$ je $|B|^{|A|}$. Bijekcij med dvema $3$-elementnima množicama je $3 \cdot 2 \cdot 1 = 6$.« -/
theorem stetje [DecidableEq α] [Fintype α] [Fintype β] : (Finset.univ : Finset (α × α)).powerset.card = 2 ^ (Fintype.card α) ^ 2 ∧
    (Finset.univ : Finset (Fin 3 × Fin 3)).powerset.card = 2 ^ 9 ∧ 2 ^ 9 = 512 ∧
    Fintype.card (α → β) = Fintype.card β ^ Fintype.card α ∧
    (Finset.univ.filter fun f : Fin 3 → Fin 3 => Function.Bijective f).card = 3 * 2 * 1 ∧ 3 * 2 * 1 = 6 := by
  refine ⟨?_, by simp, by norm_num, Fintype.card_fun, by decide +kernel, by norm_num⟩
  rw [Finset.card_powerset, Finset.card_univ, Fintype.card_prod, sq]

/-! ## Preveri se -/

/-- Kviz: {(1,1), (1,2), (2,1)} na {1, 2, 3} je simetrična, ni refleksivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-relacija
besedilo: »Obrat vsakega para je v $R$, zato je simetrična. Ni pa refleksivna, ker manjkata $(2, 2)$ in $(3, 3)$.« -/
theorem kviz_relacija : Sim (rel {1, 2, 3} {(1, 1), (1, 2), (2, 1)}) ∧ ¬ Ref (rel {1, 2, 3} {(1, 1), (1, 2), (2, 1)}) ∧
    (2, 2) ∉ ({(1, 1), (1, 2), (2, 1)} : Finset (ℕ × ℕ)) ∧ (3, 3) ∉ ({(1, 1), (1, 2), (2, 1)} : Finset (ℕ × ℕ)) := by decide

/-- Kviz: ista relacija ni tranzitivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-tranzitivna
besedilo: »Veriga $2 \,R\, 1 \,R\, 2$ zahteva $(2, 2) \in R$, kar ne drži. Tranzitivnost velja tudi za verige, ki se vrnejo.« -/
theorem kviz_tranzitivna : (2, 2) ∉ ({(1, 1), (1, 2), (2, 1)} : Finset (ℕ × ℕ)) ∧
    ¬ Tra (rel {1, 2, 3} {(1, 1), (1, 2), (2, 1)}) := by decide

/-- Kviz: injektivnost in kontrapozicija.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-injektivnost
besedilo: »Injektivnost: enaki sliki pomenita enaka originala; enakovredno $x_1 \neq x_2 \Rightarrow f(x_1) \neq f(x_2)$.« -/
theorem kviz_injektivnost (f : α → β) : (Function.Injective f ↔ ∀ x₁ x₂, (f x₁ = f x₂ → x₁ = x₂)) ∧
    (Function.Injective f ↔ ∀ x₁ x₂, (x₁ ≠ x₂ → f x₁ ≠ f x₂)) := (napaka_injektivnost f).2

example := (kviz_injektivnost (fun n : ℕ => n + 1)).1.mpr fun _ _ h => Nat.succ_injective h

/-- Kviz: x² na ℝ.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-kvadrat
besedilo: »Ni injektivna, ker $f(-1) = f(1)$, in ni surjektivna, ker $-1$ ni slika.« -/
theorem kviz_kvadrat : (-1 : ℝ) ^ 2 = 1 ^ 2 ∧ ¬ Function.Injective (fun x : ℝ => x ^ 2) ∧ (¬ ∃ x : ℝ, x ^ 2 = -1) ∧
    ¬ Function.Surjective (fun x : ℝ => x ^ 2) :=
  ⟨by norm_num, kvadrat.2.2.1, fun ⟨x, h⟩ => by nlinarith [sq_nonneg x], kvadrat.2.2.2⟩

/-- Kviz: 2x na ℤ.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-dvakrat
besedilo: »Je injektivna, a liha števila niso slika: $2x = 1$ nima celoštevilske rešitve.« -/
theorem kviz_dvakrat : Function.Injective (fun x : ℤ => 2 * x) ∧ (∀ y : ℤ, Odd y → ¬ ∃ x : ℤ, 2 * x = y) ∧
    ¬ ∃ x : ℤ, 2 * x = 1 := by
  refine ⟨fun x y h => ?_, fun y ⟨k, hk⟩ ⟨x, hx⟩ => by omega, fun ⟨x, hx⟩ => by omega⟩
  have h1 : 2 * x = 2 * y := h
  omega

example := kviz_dvakrat.2.1 3 (by decide)

/-- Kviz: 3x − 5 = y natanko pri x = (y + 5)/3, zato je f bijektivna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-linearna
besedilo: »Enačba $3x - 5 = y$ ima za vsak $y \in \mathbb{R}$ natanko eno rešitev $x = \dfrac{y + 5}{3}$, zato je $f$ injektivna in surjektivna.« -/
theorem kviz_linearna : (∀ x y : ℝ, (3 * x - 5 = y ↔ x = (y + 5) / 3)) ∧ Function.Injective (fun x : ℝ => 3 * x - 5) ∧
    Function.Surjective (fun x : ℝ => 3 * x - 5) := by
  have h : ∀ x y : ℝ, (3 * x - 5 = y ↔ x = (y + 5) / 3) := fun x y => by constructor <;> intro h <;> linarith
  exact ⟨h, fun x y e => ((h x _).mp e).trans ((h y _).mp rfl).symm, fun y => ⟨(y + 5) / 3, (h _ _).mpr rfl⟩⟩

/-- Kviz: »deli« na ℕ in na {1, 2, 3, 4, 6, 12} je delna urejenost, ki ni linearna.
trditev: UNI-ULFMF-LOGIKA/relacije-in-funkcije#kviz-deli
besedilo: »Relacija je refleksivna ($a \mid a$), antisimetrična (iz $a \mid b$ in $b \mid a$ pri naravnih številih sledi $a = b$) in tranzitivna, ni pa linearna, ker $4 \nmid 6$ in $6 \nmid 4$.« -/
theorem kviz_deli : Del (fun a b : ℕ => a ∣ b) ∧ Del (fun a b : D12 => (a : ℕ) ∣ b) ∧
    ¬ Lin (fun a b : D12 => (a : ℕ) ∣ b) ∧ ¬ 4 ∣ 6 ∧ ¬ 6 ∣ 4 :=
  ⟨⟨fun a => dvd_refl a, fun _ _ h => Nat.dvd_antisymm h.1 h.2, fun _ _ _ h => h.1.trans h.2⟩, by decide, by decide,
    by decide, by decide⟩

end Evklid.Lekcije.UNI_ULFMF_LOGIKA.RelacijeInFunkcije
