/-
vir: content/lessons/KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi.md
sha256: a24624fee94261d139fecbb40ce371943f2511e7425e8547c1cdfff3b230ad93
Model: formula snovi je preslikava elementov v število atomov; množine (mol), mase (g), molske mase (g/mol, vrednosti iz lekcije),
koncentracije (mol/L) in hitrosti so realna števila, enote so izpuščene. Kinetični zakon je privzet v obliki iz lekcije: hitrost je
konstanta krat produkt koncentracij delcev v najpočasnejšem koraku (`hitrost`); kateri delci so to, pove mehanizem. Stereocenter je
razporeditev štirih skupin na mesta tetraedra 0–3; zasuki so sode permutacije mest, `zrcalna` slika zamenja dve mesti. Prioriteta CIP je
seznam vrstnih števil (vezani atom, nato atomi, vezani nanj), primerjan po abecednem pravilu. Mesta so oštevilčena tako, da je razporeditev,
v kateri prioriteta pada po vrsti 0, 1, 2, 3, oblika R; `oznaka` je 1 za R, −1 za S in 0, če sta dve skupini enaki. Napad od zadaj pri SN2
(`sn2`) postavi novo skupino na mesto stare in razporeditev prezrcali. Zasuk zmesi je vsota prispevkov: delež krat α₀ za (S) in delež krat
−α₀ za (R). `Zao d x a`: a je x, zaokrožen na d decimalk.
Ni v Leanu: da reakcije potečejo po teh mehanizmih, polarnost vezi, nukleofili in elektrofili, stabilnost karbokationov (vrstni red
terciarni > sekundarni > primarni je podatek; dokazano je le štetje alkilnih skupin), Zajcevo pravilo, vpliv temperature, baze in ovir na
izbiro mehanizma, anti lega pri E2 in adiciji broma, optična aktivnost kot merjena lastnost, tekoči kristali, analogija z baterijo, risbe,
simulacija, besedila nalog, vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.OrganskaKemijaReakcijskiMehanizmi

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | C | H | Br | Cl

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Buten oziroma 2-metilpropen C₄H₈. -/
def C4H8 : Snov | .C => 4 | .H => 8 | _ => 0
/-- Bromobutan oziroma 2-bromo-2-metilpropan C₄H₉Br. -/
def C4H9Br : Snov | .C => 4 | .H => 9 | .Br => 1 | _ => 0
/-- Vodikov bromid HBr. -/
def HBr : Snov | .H => 1 | .Br => 1 | _ => 0
/-- Vodikov klorid HCl. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- 1,2-dikloroetan C₂H₄Cl₂. -/
def C2H4Cl2 : Snov | .C => 2 | .H => 4 | .Cl => 2 | _ => 0
/-- Vinilklorid C₂H₃Cl. -/
def C2H3Cl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0

/-- `a` je vrednost `x`, zaokrožena na `d` decimalk. -/
def Zao (d : ℕ) (x a : ℝ) : Prop := |x - a| ≤ 1 / 2 / 10 ^ d

/-- Hitrost: konstanta krat produkt koncentracij delcev v najpočasnejšem koraku. -/
def hitrost (k : ℝ) (delci : List ℝ) : ℝ := k * delci.prod

/-- Ohranitev atomov (C, H, Br) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_adicija (a b c : ℝ) :
    Ohranitev [(a, C4H8), (b, HBr)] [(c, C4H9Br)] ↔ 4 * a = 4 * c ∧ 8 * a + b = 9 * c ∧ b = c := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hBr := h .Br
    simp [molAtomov, C4H8, HBr, C4H9Br] at hC hH hBr
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C4H8, HBr, C4H9Br] <;> linarith

/-- Zrcalna slika tetraedričnega središča: zamenjani sta dve skupini. -/
def zrcalna {α : Type} (f : Fin 4 → α) : Fin 4 → α := f ∘ Equiv.swap 0 1

/-- Razporeditvi štirih skupin okoli ogljika sta isti molekuli, če se prekrijeta z zasukom (sodo permutacijo mest). -/
def Prekrivni {α : Type} (f g : Fin 4 → α) : Prop := ∃ s : Equiv.Perm (Fin 4), Equiv.Perm.sign s = 1 ∧ g = f ∘ s

/-- Središče je kiralno, če se s svojo zrcalno sliko ne prekriva. -/
def Kiralen {α : Type} (f : Fin 4 → α) : Prop := ¬ Prekrivni f (zrcalna f)

/-- Središče je kiralno natanko tedaj, ko so vse štiri skupine različne.
pomozno -/
theorem kiralen_iff {α : Type} (f : Fin 4 → α) : Kiralen f ↔ Function.Injective f := by
  constructor
  · intro h i j hij
    by_contra hne
    apply h
    refine ⟨Equiv.swap i j * Equiv.swap 0 1, ?_, ?_⟩
    · rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hne, Equiv.Perm.sign_swap (by decide)]; rfl
    · funext k
      have q : ∀ m, f (Equiv.swap i j m) = f m := by
        intro m
        rcases eq_or_ne m i with rfl | hi
        · rw [Equiv.swap_apply_left, hij]
        · rcases eq_or_ne m j with rfl | hj
          · rw [Equiv.swap_apply_right, hij]
          · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
      simp [zrcalna, q]
  · rintro hf ⟨s, hs, e⟩
    have k : Equiv.swap (0 : Fin 4) 1 = s := by
      ext m
      exact congrArg _ (hf (congrFun e m))
    rw [← k, Equiv.Perm.sign_swap (by decide)] at hs
    exact absurd hs (by decide)

/-- Skupine ob dvojni vezi: ((a, b), (c, d)), a in c sta na isti strani, b in d na drugi. -/
abbrev Dvojna (α : Type) := (α × α) × (α × α)

/-- Ista molekula po obratu cele ravninske molekule: brez obrata, zrcaljenje strani, zamenjava koncev, oboje. -/
def Ista {α : Type} (x y : Dvojna α) : Prop :=
  y = x ∨ y = ((x.1.2, x.1.1), (x.2.2, x.2.1)) ∨ y = (x.2, x.1) ∨ y = ((x.2.2, x.2.1), (x.1.2, x.1.1))

/-- Izomera Z in E obstajata kot različni spojini: z zamenjavo skupin na enem ogljiku nastane druga molekula. -/
def CisTrans {α : Type} (a b c d : α) : Prop := ¬ Ista ((a, b), (c, d)) ((a, b), (d, c))

/-- Izomera obstajata natanko tedaj, ko vsak ogljik dvojne vezi nosi dve različni skupini.
pomozno -/
theorem cisTrans_iff {α : Type} (a b c d : α) : CisTrans a b c d ↔ a ≠ b ∧ c ≠ d := by
  unfold CisTrans Ista
  simp only [Prod.mk.injEq]
  constructor
  · intro h
    refine ⟨fun e => h ?_, fun e => h ?_⟩
    · subst e; right; left; simp
    · subst e; left; simp
  · rintro ⟨h1, h2⟩ (⟨-, h, -⟩ | ⟨⟨h, -⟩, -⟩ | ⟨⟨h3, h4⟩, h5, h6⟩ | ⟨⟨h3, h4⟩, h5, h6⟩)
    · exact h2 h.symm
    · exact h1 h
    · exact h1 (h3.trans h6)
    · exact h1 (h3.trans h5)


/-- Število izomerov ob dvojni vezi s substituenti a, b na enem in c, d na drugem ogljiku: 2 (Z in E) ali 1, po `cisTrans_iff`. -/
def stIzomerov {α : Type} [DecidableEq α] (a b c d : α) : ℕ := if a ≠ b ∧ c ≠ d then 2 else 1

/-- Vrstna števila vezanega atoma in atomov, vezanih nanj, določajo prioriteto. -/
abbrev Skupina := List ℕ

/-- Brom. -/
def Br : Skupina := [35]
/-- Skupina OH. -/
def OH : Skupina := [8, 1]
/-- Heksil: prvi ogljik ima vezan še en C in dva H. -/
def Heksil : Skupina := [6, 6, 1, 1]
/-- Metil: ogljik ima vezane tri H. -/
def Metil : Skupina := [6, 1, 1, 1]
/-- Vodik. -/
def Vodik : Skupina := [1]
/-- Metoksi OCH₃. -/
def OMe : Skupina := [8, 6]
/-- Ciano CN (trojna vez šteje trikrat). -/
def CN : Skupina := [6, 7, 7, 7]

/-- Primerjava prioritet: 1, če je prva skupina pred drugo, −1, če je za njo, 0, če sta enaki. -/
def prim (a b : Skupina) : ℤ := if b < a then 1 else if a < b then -1 else 0

/-- Oznaka razporeditve: 1 je R, −1 je S. -/
def oznaka (f : Fin 4 → Skupina) : ℤ :=
  prim (f 0) (f 1) * prim (f 0) (f 2) * prim (f 0) (f 3) * prim (f 1) (f 2) * prim (f 1) (f 3) * prim (f 2) (f 3)

/-- Substitucija z ohranitvijo: nova skupina sede na mesto stare. -/
def ohranitev (stara nova : Skupina) (f : Fin 4 → Skupina) : Fin 4 → Skupina := fun i => if f i = stara then nova else f i

/-- SN2: napad od zadaj, razporeditev se prezrcali. -/
def sn2 (stara nova : Skupina) (f : Fin 4 → Skupina) : Fin 4 → Skupina := zrcalna (ohranitev stara nova f)

/-- 2-bromooktan: skupine okoli stereocentra v razporeditvi s permutacijo mest. -/
def bromooktan (s : Equiv.Perm (Fin 4)) : Fin 4 → Skupina := ![Br, Heksil, Metil, Vodik] ∘ s

/-- Zrcaljenje zamenja oznako.
pomozno -/
theorem oznaka_zrcalna (f : Fin 4 → Skupina) : oznaka (zrcalna f) = -oznaka f := by
  have a : ∀ x y, prim x y = -prim y x := by
    intro x y
    unfold prim
    rcases lt_trichotomy x y with h | h | h
    · simp [h, h.le, not_lt.2 h.le]
    · simp [h]
    · simp [h, not_lt.2 h.le]
  have e : zrcalna f 0 = f 1 ∧ zrcalna f 1 = f 0 ∧ zrcalna f 2 = f 2 ∧ zrcalna f 3 = f 3 := ⟨rfl, rfl, rfl, rfl⟩
  unfold oznaka
  rw [e.1, e.2.1, e.2.2.1, e.2.2.2, a (f 1) (f 0)]
  ring

/-- Zamenjava broma z OH ne spremeni vrstnega reda prioritet, zato je oznaka pri isti geometriji ista; vsaka razporeditev je R ali S.
pomozno -/
theorem oznaka_ohranitev : ∀ s : Equiv.Perm (Fin 4), oznaka (ohranitev Br OH (bromooktan s)) = oznaka (bromooktan s) ∧
    (oznaka (bromooktan s) = 1 ∨ oznaka (bromooktan s) = -1) := by decide

/-- Pri SN2 iz 2-bromooktana nastane alkohol z nasprotno oznako.
pomozno -/
theorem obrat (s : Equiv.Perm (Fin 4)) : oznaka (sn2 Br OH (bromooktan s)) = -oznaka (bromooktan s) := by
  rw [sn2, oznaka_zrcalna, (oznaka_ohranitev s).1]

/-! ## Razlaga -/

/-- Eliminacija: C₄H₉Br razpade na C₄H₈ in HBr.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#eliminacija
besedilo: »To je **eliminacija**: iz molekule odstopi HBr.« -/
theorem eliminacija : Urejena [(1, C4H9Br)] [(1, C4H8), (1, HBr)] ∧ ∀ e, C4H9Br e = C4H8 e + HBr e := by
  constructor <;> intro e <;> cases e <;> rfl

/-- Adicija HBr na C₄H₈ in eliminacija HBr iz C₄H₉Br sta ista urejena enačba v obratnih smereh.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#obratni
besedilo: »eliminacija in adicija sta si obratni.« -/
theorem obratni : Urejena [(1, C4H8), (1, HBr)] [(1, C4H9Br)] ∧ Urejena [(1, C4H9Br)] [(1, C4H8), (1, HBr)] := by
  constructor <;> intro e <;> cases e <;> rfl

/-- Ogljika dvojne vezi nosita h₁, h₂ vodikov in a₁, a₂ alkilnih skupin (skupaj po dve). Če se H⁺ veže na prvega, ima pozitivni drugi ogljik
a₂ + 1 alkilnih skupin (tudi prvi ogljik je zdaj alkil). Vezava na ogljik z več vodiki da torej karbokation z več alkilnimi skupinami.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#markovnikov
besedilo: »Pozitivni naboj ostane na tistem ogljiku dvojne vezi, na katerega se $\mathrm{H^+}$ *ni* vezal. Zato se $\mathrm{H^+}$ veže na tisti ogljik dvojne vezi, ki že ima več vodikov (**Markovnikovo pravilo**)« -/
theorem markovnikov (h₁ h₂ a₁ a₂ : ℕ) (e₁ : h₁ + a₁ = 2) (e₂ : h₂ + a₂ = 2) : h₂ < h₁ ↔ a₁ + 1 < a₂ + 1 := by omega

example := markovnikov 2 0 0 2 rfl rfl

/-- Hitrost v preglednici: SN2 in E2 sta sorazmerni obema koncentracijama, SN1 le koncentraciji RX.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#tabela-hitrost
besedilo: »| hitrost | $k \cdot [\mathrm{RX}] \cdot [\mathrm{Nu}]$ | $k \cdot [\mathrm{RX}]$ | $k \cdot [\mathrm{RX}] \cdot [\mathrm{B}]$ |« -/
theorem tabela_hitrost (k rx nu b : ℝ) : hitrost k [rx, nu] = k * rx * nu ∧ hitrost k [rx] = k * rx ∧ hitrost k [rx, b] = k * rx * b := by
  simp [hitrost, mul_assoc]

/-- Sorazmernost: če koncentracijo enega od delcev v najpočasnejšem koraku pomnožimo s c, se s c pomnoži hitrost.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#sorazmernost
besedilo: »Hitrost reakcije je sorazmerna koncentracijam delcev, ki sodelujejo v najpočasnejšem koraku; sorazmernostni faktor $k$ je konstanta hitrosti« -/
theorem sorazmernost (k c x : ℝ) (l l' : List ℝ) : hitrost k (l ++ (c * x) :: l') = c * hitrost k (l ++ x :: l') := by
  simp only [hitrost, List.prod_append, List.prod_cons]; ring

/-- SN2: oba delca sta v edinem koraku; podvojitev katerekoli koncentracije podvoji hitrost.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#v2
besedilo: »$$v_2 = k_2 \cdot [\mathrm{RBr}] \cdot [\mathrm{OH^-}]$$« -/
theorem v2 (k₂ RBr OHm : ℝ) : hitrost k₂ [RBr, OHm] = k₂ * RBr * OHm ∧ hitrost k₂ [2 * RBr, OHm] = 2 * hitrost k₂ [RBr, OHm] ∧
    hitrost k₂ [RBr, 2 * OHm] = 2 * hitrost k₂ [RBr, OHm] := by
  simp only [hitrost, List.prod_cons, List.prod_nil]; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Če delca `d` med delci počasnega koraka ni, sprememba njegove koncentracije (na poljubno vrednost x) ne spremeni hitrosti.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#brez-nukleofila
besedilo: »V počasnem koraku nukleofila ni, zato njegova koncentracija na hitrost ne vpliva« -/
theorem brez_nukleofila {δ : Type} [DecidableEq δ] (k : ℝ) (c : δ → ℝ) (korak : List δ) (d : δ) (x : ℝ) (h : d ∉ korak) :
    hitrost k (korak.map (Function.update c d x)) = hitrost k (korak.map c) := by
  have e : korak.map (Function.update c d x) = korak.map c :=
    List.map_congr_left fun a ha => Function.update_of_ne (by rintro rfl; exact h ha) _ _
  rw [e]

example := brez_nukleofila 2 (![0.1, 0.1]) [0] 1 0.3 (by decide)

/-- SN1: hitrost je sorazmerna koncentraciji RBr.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#v1
besedilo: »$$v_1 = k_1 \cdot [\mathrm{RBr}]$$« -/
theorem v1 (k₁ RBr : ℝ) : hitrost k₁ [RBr] = k₁ * RBr ∧ hitrost k₁ [2 * RBr] = 2 * hitrost k₁ [RBr] := by
  simp only [hitrost, List.prod_cons, List.prod_nil]; constructor <;> ring

/-- Razporeditev s štirimi različnimi skupinami se s svojo zrcalno sliko ne prekrije z nobenim zasukom, in samo taka.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#stereocenter
besedilo: »Ogljik s štirimi različnimi substituenti je **stereocenter**. Molekula s takim centrom je **kiralna**: obstaja kot dve zrcalni sliki, ki se ne prekrijeta« -/
theorem stereocenter {α : Type} (f : Fin 4 → α) : (Function.Injective f ↔ ¬ Prekrivni f (zrcalna f)) ∧ zrcalna (zrcalna f) = f := by
  refine ⟨(kiralen_iff f).symm, ?_⟩
  funext k; simp [zrcalna]

/-- Vrstna števila: Br 35, O 8, C 6, H 1; prioriteta skupin z različnim vezanim atomom sledi temu vrstnemu redu.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#cip
besedilo: »substituentom daš prioritete po vrstnem številu vezanega atoma ($\mathrm{Br} > \mathrm{O} > \mathrm{C} > \mathrm{H}$)« -/
theorem cip : (35 > 8 ∧ 8 > 6 ∧ 6 > 1) ∧ (∀ a b : ℕ, ∀ s t : List ℕ, b < a → prim (a :: s) (b :: t) = 1) := by
  refine ⟨by decide, fun a b s t h => ?_⟩
  have : b :: t < a :: s := List.cons_lt_cons_iff.2 (Or.inl h)
  simp [prim, this]

example := cip.2 35 8 [] [1] (by norm_num)

/-- Zmes deleža x enega enantiomera (zasuk a) in 1 − x drugega (zasuk −a) ne suče natanko pri razmerju 1 : 1.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#racemna
besedilo: »Enantiomera zasučeta ravnino polarizirane svetlobe za enak kot v nasprotni smeri. Zmes $1 : 1$ (**racemna zmes**) je optično neaktivna.« -/
theorem racemna (x a : ℝ) (ha : a ≠ 0) : x * a + (1 - x) * (-a) = 0 ↔ x = 1 / 2 := by
  constructor
  · intro h
    have : a * (2 * x - 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h ha
    · linarith
  · rintro rfl; ring

example := racemna (1 / 2) 1 (by norm_num)

/-- Napad z dveh strani da zrcalni razporeditvi (različni, če so skupine različne); pri enaki verjetnosti je zmes 1 : 1 in ne suče.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#racemizacija
besedilo: »nukleofil ga napade z obeh strani enako verjetno. Nastane racemna zmes.« -/
theorem racemizacija {α : Type} (f : Fin 4 → α) (hf : Function.Injective f) (x y a : ℝ) (h1 : x = y) (h2 : x + y = 1) :
    ¬ Prekrivni f (zrcalna f) ∧ x = 1 / 2 ∧ y = 1 / 2 ∧ x * a + y * (-a) = 0 :=
  ⟨(kiralen_iff f).2 hf, by linarith, by linarith, by rw [h1]; ring⟩

example := racemizacija (id : Fin 4 → Fin 4) Function.injective_id (1 / 2) (1 / 2) 1 rfl (by norm_num)

/-- Različni razporeditvi (Z in E) obstajata natanko tedaj, ko sta na vsakem ogljiku dvojne vezi dva različna substituenta.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#ez
besedilo: »Če ima vsak ogljik dvojne vezi dva različna substituenta, obstajata izomera **Z** (prioritetni skupini na isti strani) in **E** (na nasprotnih straneh)« -/
theorem ez {α : Type} (a b c d : α) : ¬ Ista ((a, b), (c, d)) ((a, b), (d, c)) ↔ a ≠ b ∧ c ≠ d := cisTrans_iff a b c d

/-- Enantiomera v razmerju 1 : 1: zasuka se izničita.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#zasuka
besedilo: »nastaneta oba enantiomera v razmerju približno $1 : 1$; njuna zasuka se izničita.« -/
theorem zasuka (xS xR a : ℝ) (h : xS = xR) : xS * a + xR * (-a) = 0 := by rw [h]; ring

example := zasuka 0.5 0.5 1 rfl

/-! ## Primer 1 -/

/-- Iz m = n · M je n = m/M; razmerje C₄H₈ : HBr : C₄H₉Br je po ohranitvi atomov 1 : 1 : 1.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p1-obrazec
besedilo: »$n = \dfrac{m}{M}$; razmerje $1 : 1$« -/
theorem p1_obrazec (n m M : ℝ) (hM : 0 < M) (a b c : ℝ) (h : m = n * M) (ho : Ohranitev [(a, C4H8), (b, HBr)] [(c, C4H9Br)]) :
    n = m / M ∧ a = b ∧ a = c := by
  obtain ⟨h1, h2, h3⟩ := (oh_adicija a b c).1 ho
  exact ⟨by rw [h]; field_simp, by linarith, by linarith⟩

example := p1_obrazec 1 2 2 (by norm_num) 1 1 1 (by norm_num) ((oh_adicija _ _ _).2 (by norm_num))

/-- 2-metilpropen: ogljika dvojne vezi imata 2 vodika oziroma 2 metila; vezava H⁺ na CH₂ da pozitivni ogljik s tremi alkili (terciarni),
vezava na drugega pa z enim (primarni).
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p1-karbokation
besedilo: »Dvojna vez je med $\mathrm{CH_2}$ in ogljikom z dvema metiloma. $\mathrm{H^+}$ se veže na $\mathrm{CH_2}$, ker tako nastane terciarni karbokation $(\mathrm{CH_3})_3\mathrm{C^+}$.« -/
theorem p1_karbokation (h₁ h₂ a₁ a₂ : ℕ) (e₁ : h₁ + a₁ = 2) (e₂ : h₂ + a₂ = 2) (h1 : h₁ = 2) (h2 : a₂ = 2) :
    a₂ + 1 = 3 ∧ a₁ + 1 = 1 ∧ h₂ < h₁ := by omega

example := p1_karbokation 2 0 0 2 rfl rfl rfl rfl

/-- 5,611 g alkena je natanko 0,1000 mol; produkta je enako.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p1-mnozina
besedilo: »$n = \dfrac{5{,}611\,\mathrm{g}}{56{,}11\,\mathrm{g/mol}} = 0{,}1000\,\mathrm{mol}$; adicija je $1 : 1$, zato je toliko tudi produkta.« -/
theorem p1_mnozina (a b c : ℝ) (h : 5.611 = a * 56.11) (ho : Ohranitev [(a, C4H8), (b, HBr)] [(c, C4H9Br)]) :
    a = 5.611 / 56.11 ∧ a = 0.1000 ∧ c = a := by
  obtain ⟨h1, h2, h3⟩ := (oh_adicija a b c).1 ho
  norm_num at *
  refine ⟨?_, ?_⟩ <;> linarith

example := p1_mnozina 0.1 0.1 0.1 (by norm_num) ((oh_adicija _ _ _).2 (by norm_num))

/-- Masa produkta: 13,702 g, zaokroženo 13,70 g.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p1-masa
besedilo: »$m = 0{,}1000\,\mathrm{mol} \cdot 137{,}02\,\mathrm{g/mol} \approx 13{,}70\,\mathrm{g}$.« -/
theorem p1_masa (a b c : ℝ) (h : 5.611 = a * 56.11) (ho : Ohranitev [(a, C4H8), (b, HBr)] [(c, C4H9Br)]) :
    c * 137.02 = 0.1000 * 137.02 ∧ c * 137.02 = 13.702 ∧ Zao 2 (c * 137.02) 13.70 := by
  obtain ⟨-, h2, h3⟩ := p1_mnozina a b c h ho
  rw [h3, h2]
  refine ⟨rfl, by norm_num, ?_⟩
  rw [Zao, abs_le]; norm_num

example := p1_masa 0.1 0.1 0.1 (by norm_num) ((oh_adicija _ _ _).2 (by norm_num))

/-- Odgovor: masa produkta je 13,70 g.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p1-odgovor
besedilo: »Odgovor: nastane $13{,}70\,\mathrm{g}$ 2-bromo-2-metilpropana.« -/
theorem p1_odgovor (a b c : ℝ) (h : 5.611 = a * 56.11) (ho : Ohranitev [(a, C4H8), (b, HBr)] [(c, C4H9Br)]) : Zao 2 (c * 137.02) 13.70 :=
  (p1_masa a b c h ho).2.2

example := p1_odgovor 0.1 0.1 0.1 (by norm_num) ((oh_adicija _ _ _).2 (by norm_num))

/-! ## Primer 2 -/

/-- Iz ene meritve hitrosti in koncentracij dobimo konstanti obeh zakonov.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-obrazec
besedilo: »$v_2 = k_2 \cdot [\mathrm{RBr}] \cdot [\mathrm{OH^-}]$ in $v_1 = k_1 \cdot [\mathrm{RBr}]$« -/
theorem p2_obrazec (v k₁ k₂ r n : ℝ) (hr : 0 < r) (hn : 0 < n) : (v = hitrost k₂ [r, n] ↔ k₂ = v / (r * n)) ∧
    (v = hitrost k₁ [r] ↔ k₁ = v / r) ∧ hitrost k₂ [r, n] = k₂ * r * n ∧ hitrost k₁ [r] = k₁ * r := by
  simp only [hitrost, List.prod_cons, List.prod_nil, mul_one]
  refine ⟨?_, ?_, by ring, trivial⟩
  · rw [eq_div_iff (by positivity), eq_comm]
  · rw [eq_div_iff hr.ne', eq_comm]

example := p2_obrazec 1 1 1 1 1 (by norm_num) (by norm_num)

/-- Konstanta SN2 iz začetne meritve je 2,0 · 10⁻³.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-k2
besedilo: »$\mathrm{S_N2}$: $k_2 = \dfrac{2{,}0 \cdot 10^{-5}}{0{,}10 \cdot 0{,}10} = 2{,}0 \cdot 10^{-3}\,\mathrm{L/(mol\,s)}$.« -/
theorem p2_k2 (k₂ : ℝ) : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₂ [0.10, 0.10] ↔
    k₂ = 2.0 * 10 ^ (-5 : ℤ) / (0.10 * 0.10) ∧ k₂ = 2.0 * 10 ^ (-3 : ℤ) := by
  rw [(p2_obrazec _ 0 k₂ 0.10 0.10 (by norm_num) (by norm_num)).1]
  have : (2.0 * 10 ^ (-5 : ℤ) / (0.10 * 0.10) : ℝ) = 2.0 * 10 ^ (-3 : ℤ) := by norm_num
  rw [this]; simp

/-- SN2: nova hitrost 3,0 · 10⁻⁵ je večja od začetne; faktor ½ · 3 = 1,5.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-v2
besedilo: »$v_2 = 2{,}0 \cdot 10^{-3} \cdot 0{,}050 \cdot 0{,}30 = 3{,}0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$; hitrost naraste, ker trikratni $\mathrm{OH^-}$ preglasi polovični RBr.« -/
theorem p2_v2 (k₂ : ℝ) (h : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₂ [0.10, 0.10]) :
    hitrost k₂ [0.050, 0.30] = 2.0 * 10 ^ (-3 : ℤ) * 0.050 * 0.30 ∧ hitrost k₂ [0.050, 0.30] = 3.0 * 10 ^ (-5 : ℤ) ∧
      (2.0 * 10 ^ (-5 : ℤ) : ℝ) < hitrost k₂ [0.050, 0.30] ∧ (0.30 : ℝ) = 3 * 0.10 ∧ (0.050 : ℝ) = 1 / 2 * 0.10 ∧ 1 < (1 / 2 * 3 : ℝ) := by
  rw [((p2_k2 k₂).1 h).2]
  norm_num [hitrost]

example := p2_v2 (2.0 * 10 ^ (-3 : ℤ)) (by norm_num [hitrost])

/-- Konstanta SN1 iz začetne meritve je 2,0 · 10⁻⁴.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-k1
besedilo: »$\mathrm{S_N1}$: $k_1 = \dfrac{2{,}0 \cdot 10^{-5}}{0{,}10} = 2{,}0 \cdot 10^{-4}\,\mathrm{s^{-1}}$.« -/
theorem p2_k1 (k₁ : ℝ) : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₁ [0.10] ↔ k₁ = 2.0 * 10 ^ (-5 : ℤ) / 0.10 ∧ k₁ = 2.0 * 10 ^ (-4 : ℤ) := by
  rw [(p2_obrazec _ k₁ 0 0.10 1 (by norm_num) (by norm_num)).2.1]
  have : (2.0 * 10 ^ (-5 : ℤ) / 0.10 : ℝ) = 2.0 * 10 ^ (-4 : ℤ) := by norm_num
  rw [this]; simp

/-- SN1: nova hitrost 1,0 · 10⁻⁵, polovica začetne; v izrazu koncentracije OH⁻ ni.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-v1
besedilo: »$v_1 = 2{,}0 \cdot 10^{-4} \cdot 0{,}050 = 1{,}0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$; $\mathrm{OH^-}$ ni v počasnem koraku.« -/
theorem p2_v1 (k₁ : ℝ) (h : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₁ [0.10]) :
    hitrost k₁ [0.050] = 2.0 * 10 ^ (-4 : ℤ) * 0.050 ∧ hitrost k₁ [0.050] = 1.0 * 10 ^ (-5 : ℤ) := by
  rw [((p2_k1 k₁).1 h).2]
  norm_num [hitrost]

example := p2_v1 (2.0 * 10 ^ (-4 : ℤ)) (by norm_num [hitrost])

/-- Odgovor: napovedi mehanizmov sta različni, zato ju meritev loči.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p2-odgovor
besedilo: »Odgovor: po $\mathrm{S_N2}$ $3{,}0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$, po $\mathrm{S_N1}$ $1{,}0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$. Meritev tako loči mehanizma.« -/
theorem p2_odgovor (k₁ k₂ : ℝ) (h2 : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₂ [0.10, 0.10]) (h1 : 2.0 * 10 ^ (-5 : ℤ) = hitrost k₁ [0.10]) :
    hitrost k₂ [0.050, 0.30] = 3.0 * 10 ^ (-5 : ℤ) ∧ hitrost k₁ [0.050] = 1.0 * 10 ^ (-5 : ℤ) ∧
      hitrost k₂ [0.050, 0.30] ≠ hitrost k₁ [0.050] := by
  have a := (p2_v2 k₂ h2).2.1
  have b := (p2_v1 k₁ h1).2
  refine ⟨a, b, ?_⟩
  rw [a, b]; norm_num

example := p2_odgovor (2.0 * 10 ^ (-4 : ℤ)) (2.0 * 10 ^ (-3 : ℤ)) (by norm_num [hitrost]) (by norm_num [hitrost])

/-! ## Primer 3 -/

/-- Zmes deležev x_S (zasuk α₀) in x_R (zasuk −α₀) z vsoto 1: razmerje p = α/α₀ je presežek in določa deleža.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-obrazec
besedilo: »$p = \dfrac{\alpha}{\alpha_0}$; $x_S = \dfrac{1 + p}{2}$; $x_R = \dfrac{1 - p}{2}$« -/
theorem p3_obrazec (xS xR α α₀ : ℝ) (h0 : α₀ ≠ 0) (h1 : xS + xR = 1) (h : α = xS * α₀ + xR * (-α₀)) :
    α / α₀ = xS - xR ∧ xS = (1 + α / α₀) / 2 ∧ xR = (1 - α / α₀) / 2 := by
  have e : α / α₀ = xS - xR := by rw [h]; field_simp; ring
  exact ⟨e, by rw [e]; linarith, by rw [e]; linarith⟩

example := p3_obrazec 0.9 0.1 7.92 9.90 (by norm_num) (by norm_num) (by norm_num)

/-- Vrstni red skupin v bromidu in alkoholu po pravilu CIP; OH je kot Br pred vsemi drugimi.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-prioritete
besedilo: »Prioritete v bromidu: $\mathrm{Br} > \mathrm{C_6H_{13}} > \mathrm{CH_3} > \mathrm{H}$; v alkoholu $\mathrm{OH} > \mathrm{C_6H_{13}} > \mathrm{CH_3} > \mathrm{H}$. Heksil je pred metilom, ker ima njegov prvi ogljik vezan še en C, metilni pa le H. OH zasede isto mesto v vrstnem redu kot Br.« -/
theorem p3_prioritete : (Heksil < Br ∧ Metil < Heksil ∧ Vodik < Metil) ∧ (Heksil < OH ∧ Metil < Heksil ∧ Vodik < Metil) ∧
    ∀ x ∈ [Heksil, Metil, Vodik], prim Br x = 1 ∧ prim OH x = 1 := by decide

example := p3_prioritete.2.2 Metil (by decide)

/-- Iz vsake razporeditve (R)-2-bromooktana nastane po SN2 (S)-oktan-2-ol, z ohranitvijo pa bi nastal (R), kot je trdil Tilen.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-obrat
besedilo: »$\mathrm{S_N2}$ obrne geometrijo; ker je vrstni red enak, se R spremeni v S. Tilen se je motil.« -/
theorem p3_obrat (s : Equiv.Perm (Fin 4)) (h : oznaka (bromooktan s) = 1) :
    oznaka (sn2 Br OH (bromooktan s)) = -1 ∧ oznaka (ohranitev Br OH (bromooktan s)) = 1 := by
  rw [obrat, (oznaka_ohranitev s).1, h]; exact ⟨rfl, rfl⟩

example := p3_obrat 1 (by decide)

/-- Zasuk je manjši od zasuka čistega (S) in v isti smeri; racemni del (enaka deleža) ne prispeva, p = 7,92/9,90 = 0,80.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-presezek
besedilo: »Racemni del ne suče, zato je zasuk sorazmeren presežku (S) nad (R): $p = \dfrac{7{,}92}{9{,}90} = 0{,}80$.« -/
theorem p3_presezek (xS xR : ℝ) (h1 : xS + xR = 1) (h : 7.92 = xS * 9.90 + xR * (-9.90)) :
    (∀ r : ℝ, r * 9.90 + r * (-9.90) = 0) ∧ xS - xR = 7.92 / 9.90 ∧ (7.92 / 9.90 : ℝ) = 0.80 ∧ (0 : ℝ) < 7.92 ∧ (7.92 : ℝ) < 9.90 := by
  refine ⟨fun r => by ring, ?_, by norm_num, by norm_num, by norm_num⟩
  exact ((p3_obrazec xS xR 7.92 9.90 (by norm_num) h1 h).1).symm

example := p3_presezek 0.9 0.1 (by norm_num) (by norm_num)

/-- Sistem ima natanko eno rešitev.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-sistem
besedilo: »Iz $x_S - x_R = p$ in $x_S + x_R = 1$« -/
theorem p3_sistem (xS xR p : ℝ) : (xS - xR = p ∧ xS + xR = 1) ↔ xS = (1 + p) / 2 ∧ xR = (1 - p) / 2 := by
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Deleža sta 0,90 (S) in 0,10 (R), to je 90 % in 10 %.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#p3-deleza
besedilo: »$x_S = \dfrac{1 + 0{,}80}{2} = 0{,}90$ in $x_R = \dfrac{1 - 0{,}80}{2} = 0{,}10$: produkt vsebuje $90\,\%$ (S) in $10\,\%$ (R) oktan-2-ola.« -/
theorem p3_deleza (xS xR : ℝ) (h1 : xS + xR = 1) (h : 7.92 = xS * 9.90 + xR * (-9.90)) :
    xS = (1 + 0.80) / 2 ∧ xS = 0.90 ∧ xR = (1 - 0.80) / 2 ∧ xR = 0.10 ∧ xS * 100 = 90 ∧ xR * 100 = 10 := by
  norm_num at *
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := p3_deleza 0.9 0.1 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Če so skupine po zamenjavi različne, produkt napada od zadaj ni isti kot produkt, v katerem bi nova skupina sedla na mesto stare.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#napaka-mesto
besedilo: »Pri $\mathrm{S_N2}$ nukleofil pride z nasprotne strani in geometrija se obrne.« -/
theorem napaka_mesto (stara nova : Skupina) (f : Fin 4 → Skupina) (h : Function.Injective (ohranitev stara nova f)) :
    ¬ Prekrivni (ohranitev stara nova f) (sn2 stara nova f) := (kiralen_iff _).2 h

example := napaka_mesto Br OH (bromooktan 1) (by decide)

/-- Pri isti geometrijski inverziji je oznaka odvisna od prioritet: Br → OH pri 2-bromooktanu črko zamenja, Br → CN ob skupini OCH₃ (nova
skupina pade s prvega na drugo mesto) pa jo ohrani.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#napaka-crka
besedilo: »Črka je odvisna od prioritet, ne od geometrije same. Če nova skupina ne zasede istega mesta v vrstnem redu kot stara, črka lahko ostane.« -/
theorem napaka_crka : (oznaka (bromooktan 1) = 1 ∧ oznaka (sn2 Br OH (bromooktan 1)) = -1) ∧
    (OMe < Br ∧ CN < OMe ∧ Metil < CN) ∧ oznaka (![Br, OMe, Metil, Vodik]) = 1 ∧ oznaka (sn2 Br CN (![Br, OMe, Metil, Vodik])) = 1 := by decide

/-- Vezava H⁺ na ogljik z več vodiki pomeni, da pozitivni ogljik (na katerega pride Br) nosi več alkilnih skupin.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#napaka-markovnikov
besedilo: »$\mathrm{H^+}$ gre na ogljik z več H, ker tako nastane stabilnejši karbokation; Br pride na bolj substituirani ogljik.« -/
theorem napaka_markovnikov (h₁ h₂ a₁ a₂ : ℕ) (e₁ : h₁ + a₁ = 2) (e₂ : h₂ + a₂ = 2) (h : h₂ < h₁) : a₁ + 1 < a₂ + 1 ∧ a₁ < a₂ := by omega

example := napaka_markovnikov 2 0 0 2 rfl rfl (by norm_num)

/-- Delca 0 (RX) in 1 (nukleofil) s koncentracijama c: večja koncentracija nukleofila x hitrosti SN1 (počasni korak samo RX) ne spremeni,
hitrost SN2 (oba delca) pa poveča.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#napaka-nukleofil
besedilo: »nukleofil ni v počasnem koraku, zato $v_1$ od njega ni odvisna.« -/
theorem napaka_nukleofil (k x : ℝ) (c : Fin 2 → ℝ) (hk : 0 < k) (hr : 0 < c 0) (hx : c 1 < x) :
    hitrost k ([0].map (Function.update c 1 x)) = hitrost k ([0].map c) ∧
      hitrost k ([0, 1].map c) < hitrost k ([0, 1].map (Function.update c 1 x)) := by
  refine ⟨brez_nukleofila k c [0] 1 x (by decide), ?_⟩
  simp [hitrost]
  gcongr

example := napaka_nukleofil 1 2 (fun _ => 1) (by norm_num) (by norm_num) (by norm_num)

/-- But-2-en (na obeh ogljikih H in CH₃) ima izomera E in Z; ogljik s tremi enakimi skupinami ni stereocenter.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#napaka-izomeri
besedilo: »But-2-en ima izomera E in Z. 2-bromo-2-metilpropan pa nima stereocentra (tri enake metilne skupine), zato tu ni enantiomerov.« -/
theorem napaka_izomeri : CisTrans Vodik Metil Vodik Metil ∧ ¬ Kiralen (![Br, Metil, Metil, Metil]) := by
  rw [cisTrans_iff, kiralen_iff]; decide

/-- Hitrost SN2 z deležema obeh delcev.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#povzetek-sn2
besedilo: »$v = k[\mathrm{RX}][\mathrm{Nu}]$« -/
theorem povzetek_sn2 (k rx nu a b : ℝ) : hitrost k [rx, nu] = k * rx * nu ∧ hitrost k [a * rx, b * nu] = a * b * hitrost k [rx, nu] := by
  simp only [hitrost, List.prod_cons, List.prod_nil]; constructor <;> ring

/-- Hitrost SN1 je premo sorazmerna z [RX].
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#povzetek-sn1
besedilo: »$v = k[\mathrm{RX}]$« -/
theorem povzetek_sn1 (k rx a : ℝ) : hitrost k [rx] = k * rx ∧ hitrost k [a * rx] = a * hitrost k [rx] := by
  simp only [hitrost, List.prod_cons, List.prod_nil]; constructor <;> ring

/-- Kiralna razporeditev ima štiri različne skupine; če sta dve enaki, se z zrcalno sliko prekrije.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#povzetek-stereocenter
besedilo: »Stereocenter ima štiri različne substituente« -/
theorem povzetek_stereocenter {α : Type} (f : Fin 4 → α) : (Kiralen f → ∀ i j, i ≠ j → f i ≠ f j) ∧
    ((∃ i j, i ≠ j ∧ f i = f j) → Prekrivni f (zrcalna f)) := by
  refine ⟨fun h i j hij e => hij ((kiralen_iff f).1 h e), fun ⟨i, j, hij, e⟩ => ?_⟩
  by_contra h
  exact hij ((kiralen_iff f).1 h e)

example := (povzetek_stereocenter (id : Fin 4 → Fin 4)).1 ((kiralen_iff _).2 Function.injective_id) 0 1 (by decide)
example := (povzetek_stereocenter (fun _ : Fin 4 => 0)).2 ⟨0, 1, by decide, rfl⟩

/-- Vinilklorid: iz 1,2-dikloroetana odstopi HCl.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#vinilklorid
besedilo: »vinilklorid za izolacijo iz PVC dobijo z eliminacijo $\mathrm{HCl}$ iz 1,2-dikloroetana.« -/
theorem vinilklorid : Urejena [(1, C2H4Cl2)] [(1, C2H3Cl), (1, HCl)] := by intro e; cases e <;> rfl

/-! ## Preveri se -/

/-- SN1: samo RX; SN2: oba delca, hitrost je zato odvisna tudi od nukleofila.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-hitrost
besedilo: »To velja za $\mathrm{S_N1}$. Pri $\mathrm{S_N2}$ sta v edinem koraku oba delca, zato $v = k[\mathrm{RX}][\mathrm{Nu}]$.« -/
theorem k_hitrost (k rx nu : ℝ) (hk : 0 < k) (hr : 0 < rx) (hn : 0 < nu) : hitrost k [rx] = k * rx ∧ hitrost k [rx, nu] = k * rx * nu ∧
    hitrost k [rx, 2 * nu] ≠ hitrost k [rx, nu] := by
  simp only [hitrost, List.prod_cons, List.prod_nil, mul_one]
  refine ⟨trivial, by ring, ?_⟩
  have : 0 < k * (rx * nu) := by positivity
  intro h
  linarith

example := k_hitrost 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Legi dvojne vezi sta le 2, ker ima but-2-en izomera E in Z, je alkenov več.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-dva
besedilo: »Pozabil si, da ima but-2-en izomera E in Z.« -/
theorem k_dva : CisTrans Vodik Metil Vodik Metil ∧ 1 + 1 = 2 ∧ stIzomerov Vodik Metil Vodik Metil = 2 := by
  refine ⟨by rw [cisTrans_iff]; decide, rfl, rfl⟩

/-- Etil: ogljik ima vezan en C in dva H. -/
def Etil : Skupina := [6, 6, 1, 1]

/-- H odide z ogljika 1 (but-1-en: na prvem ogljiku dva H, zato ena oblika) ali 3 (but-2-en: H in CH₃ na obeh, dve obliki); skupaj 1 + 2 = 3.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-alkeni
besedilo: »H lahko odide z ogljika 1 (but-1-en) ali z ogljika 3 (but-2-en). But-2-en ima na vsakem ogljiku dvojne vezi H in $\mathrm{CH_3}$, zato obstaja kot E in Z. Skupaj $3$ alkeni.« -/
theorem k_alkeni : ¬ CisTrans Vodik Vodik Vodik Etil ∧ CisTrans Vodik Metil Vodik Metil ∧
    stIzomerov Vodik Vodik Vodik Etil + stIzomerov Vodik Metil Vodik Metil = 3 := by
  refine ⟨by rw [cisTrans_iff]; decide, by rw [cisTrans_iff]; decide, rfl⟩

/-- Trije enaki metili: razporeditev se prekrije z zrcalno sliko, produkt je en sam in nekiralen.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-nekiralna
besedilo: »Ogljik z bromom nosi tri enake metilne skupine, zato ni stereocenter. Nastane ena sama, nekiralna spojina.« -/
theorem k_nekiralna : ¬ Function.Injective (![Br, Metil, Metil, Metil]) ∧ ¬ Kiralen (![Br, Metil, Metil, Metil]) ∧
    Prekrivni (![Br, Metil, Metil, Metil]) (zrcalna (![Br, Metil, Metil, Metil])) := by
  have h : ¬ Function.Injective (![Br, Metil, Metil, Metil]) := by decide
  have k : ¬ Kiralen (![Br, Metil, Metil, Metil]) := by rw [kiralen_iff]; exact h
  exact ⟨h, k, not_not.1 k⟩

/-- (R)-bromid da (S)-alkohol, ker je OH (kot Br) pred vsemi drugimi skupinami.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-r-bromid
besedilo: »$\mathrm{S_N2}$ obrne geometrijo; iz (R)-bromida dobi (S)-alkohol, ker OH zasede isto mesto prioritete kot Br.« -/
theorem k_r_bromid (s : Equiv.Perm (Fin 4)) (h : oznaka (bromooktan s) = 1) : oznaka (sn2 Br OH (bromooktan s)) = -1 ∧
    ∀ x ∈ [Heksil, Metil, Vodik], prim Br x = 1 ∧ prim OH x = 1 := ⟨(p3_obrat s h).1, p3_prioritete.2.2⟩

example := k_r_bromid 1 (by decide)
example := (k_r_bromid 1 (by decide)).2 Metil (by decide)

/-- (S)-bromid da (R)-alkohol.
trditev: KEM-TEK-SS/organska-kemija-reakcijski-mehanizmi#k-s-bromid
besedilo: »iz (S)-bromida nastane (R)-alkohol.« -/
theorem k_s_bromid (s : Equiv.Perm (Fin 4)) (h : oznaka (bromooktan s) = -1) : oznaka (sn2 Br OH (bromooktan s)) = 1 := by
  rw [obrat, h]; rfl

example := k_s_bromid (Equiv.swap 0 1) (by decide)

end Evklid.Lekcije.KEM_TEK_SS.OrganskaKemijaReakcijskiMehanizmi
