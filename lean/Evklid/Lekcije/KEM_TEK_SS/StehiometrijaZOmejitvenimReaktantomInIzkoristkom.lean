/-
vir: content/lessons/KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom.md
sha256: db2c519126001d34ad94155101d26038ebc63bf204f375e0d3ee970224f8c0a5
Model: formula snovi je preslikava elementov v število atomov. Množine so realna števila v mol, mase v g, molske mase v g/mol (vrednosti
iz lekcije); enote so izpuščene, izkoristek in čistost sta deleža ali odstotki, kot piše v vrstici. Predpostavki nalog sta `Ohranitev`
(porabljene in nastale množine vsebujejo enako atomov vsakega elementa; razmerje koeficientov iz nje sledi) in `DoKonca` (porabi se največ
toliko, kolikor je na voljo, in reakcija se ustavi, ko enega reaktanta zmanjka). `Zao d x a` pove, da je a vrednost x, zaokrožena na d
decimalk (|x − a| ≤ pol enote zadnjega mesta): zaokrožene vrednosti (»≈«) so dokazane kot `Zao`, natančne pa kot enakost.
Ni v Leanu: da reakcije potečejo, da smukec ne reagira in da CO₂ uide (izkustvo, v nalogah predpostavke), vzroki za izgube in za izkoristek
nad 100 %, simulacija, risbe stolpcev, zgodbe, vrstni red korakov reševanja kot navodilo, besedila nalog in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.StehiometrijaZOmejitvenimReaktantomInIzkoristkom

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Mg | Cl | Ca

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

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O, .Mg, .Cl, .Ca]

/-- Skupna masa danih množin snovi pri atomskih masah `A`. -/
def masa (A : El → ℝ) (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (vsi.map fun e => A e * (p.2 e : ℝ)).sum).sum

/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amonijak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Magnezij Mg. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Magnezijev hidroksid Mg(OH)₂. -/
def MgOH2 : Snov | .Mg => 1 | .O => 2 | .H => 2 | _ => 0
/-- Magnezijev karbonat MgCO₃. -/
def MgCO3 : Snov | .Mg => 1 | .C => 1 | .O => 3 | _ => 0
/-- Vodikov klorid HCl. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Magnezijev klorid MgCl₂. -/
def MgCl2 : Snov | .Mg => 1 | .Cl => 2 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Eten C₂H₄. -/
def C2H4 : Snov | .C => 2 | .H => 4 | _ => 0
/-- Kloroetan C₂H₅Cl. -/
def C2H5Cl : Snov | .C => 2 | .H => 5 | .Cl => 1 | _ => 0
/-- Kalcijev karbid CaC₂. -/
def CaC2 : Snov | .Ca => 1 | .C => 2 | _ => 0
/-- Etin C₂H₂. -/
def C2H2 : Snov | .C => 2 | .H => 2 | _ => 0
/-- Kalcijev hidroksid Ca(OH)₂. -/
def CaOH2 : Snov | .Ca => 1 | .O => 2 | .H => 2 | _ => 0

/-- `a` je vrednost `x`, zaokrožena na `d` decimalk. -/
def Zao (d : ℕ) (x a : ℝ) : Prop := |x - a| ≤ 1 / 2 / 10 ^ d

/-- Reakcija poteče do konca: porabljeni množini `x`, `y` ne presegata zalog, eden od reaktantov se porabi v celoti. -/
def DoKonca (nA nB x y : ℝ) : Prop := x ≤ nA ∧ y ≤ nB ∧ (x = nA ∨ y = nB)

/-- Izkoristek v odstotkih. -/
noncomputable def izkoristek (mdej mteor : ℝ) : ℝ := mdej / mteor * 100

/-- Dokaz konjunkcije številskih enakosti, neenakosti in zaokrožitev. -/
local macro "racun" : tactic => `(tactic| (
  repeat' apply And.intro
  all_goals first
    | (norm_num [Zao, izkoristek, abs_le]; done)
    | (simp only [Zao, abs_le]; constructor <;> norm_num <;> linarith)
    | (norm_num <;> linarith)
    | linarith))

/-- Ohranitev atomov (H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_voda (a b c : ℝ) :
    Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ 2 * a = 2 * c ∧ 2 * b = c := by
  constructor
  · intro h
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2, O2, H2O] at hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, H2, O2, H2O] <;> linarith

/-- Ohranitev atomov (N, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_amonijak (a b c : ℝ) :
    Ohranitev [(a, N2), (b, H2)] [(c, NH3)] ↔ 2 * a = c ∧ 2 * b = 3 * c := by
  constructor
  · intro h
    have hN := h .N
    have hH := h .H
    simp [molAtomov, N2, H2, NH3] at hN hH
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, N2, H2, NH3] <;> linarith

/-- Ohranitev atomov (Mg, O, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_mg (a b c d : ℝ) :
    Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)] ↔ a = c ∧ b = 2 * c ∧ 2 * b = 2 * c + 2 * d := by
  constructor
  · intro h
    have hMg := h .Mg
    have hO := h .O
    have hH := h .H
    simp [molAtomov, Mg, H2O, MgOH2, H2] at hMg hO hH
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, Mg, H2O, MgOH2, H2] <;> linarith

/-- Ohranitev atomov (C, Cl, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_eten (a b c : ℝ) :
    Ohranitev [(a, C2H4), (b, HCl)] [(c, C2H5Cl)] ↔ 2 * a = 2 * c ∧ b = c ∧ 4 * a + b = 5 * c := by
  constructor
  · intro h
    have hC := h .C
    have hCl := h .Cl
    have hH := h .H
    simp [molAtomov, C2H4, HCl, C2H5Cl] at hC hCl hH
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C2H4, HCl, C2H5Cl] <;> linarith

/-- Ohranitev atomov (Ca, C, O, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_karbid (a b c d : ℝ) :
    Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)] ↔ a = d ∧ 2 * a = 2 * c ∧ b = 2 * d ∧ 2 * b = 2 * c + 2 * d := by
  constructor
  · intro h
    have hCa := h .Ca
    have hC := h .C
    have hO := h .O
    have hH := h .H
    simp [molAtomov, CaC2, H2O, C2H2, CaOH2] at hCa hC hO hH
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, CaC2, H2O, C2H2, CaOH2] <;> linarith

/-- Ohranitev atomov (Mg, Cl, H, C, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_karbonat (a b c d e : ℝ) :
    Ohranitev [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)] ↔ a = c ∧ b = 2 * c ∧ b = 2 * d ∧ a = e ∧ 3 * a = d + 2 * e := by
  constructor
  · intro h
    have hMg := h .Mg
    have hCl := h .Cl
    have hH := h .H
    have hC := h .C
    have hO := h .O
    simp [molAtomov, MgCO3, HCl, MgCl2, H2O, CO2] at hMg hCl hH hC hO
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4, h5⟩ e
    cases e <;> simp [molAtomov, MgCO3, HCl, MgCl2, H2O, CO2] <;> linarith

/-! ## Uvod in razlaga -/

/-- Reakcija magnezijevega karbonata s kislino: koeficienti 1, 2, 1, 1, 1 so najmanjši.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enacba-karbonat
besedilo: »$$\mathrm{MgCO_3} + 2\,\mathrm{HCl} \rightarrow \mathrm{MgCl_2} + \mathrm{H_2O} + \mathrm{CO_2}$$« -/
theorem enacba_karbonat : Urejena [(1, MgCO3), (2, HCl)] [(1, MgCl2), (1, H2O), (1, CO2)] ∧
    ∀ a b c d e : ℕ, Urejena [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k ∧ e = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e => ⟨fun h => ?_, ?_⟩⟩
  · have hMg := h .Mg
    have hCl := h .Cl
    have hH := h .H
    have hC := h .C
    have hO := h .O
    simp [atomi, MgCO3, HCl, MgCl2, H2O, CO2] at hMg hCl hH hC hO
    exact ⟨e / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, MgCO3, HCl, MgCl2, H2O, CO2] <;> ring

/-- Štafete: največje število k s 4k ≤ 18 in k ≤ 6 je 4; ostaneta 2 tekača in 2 palici.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#stafete
besedilo: »Tekačev je trikrat več kot palic, a zmanjka prav njih: sestavi le 4 štafete. Ostaneta 2 tekača in 2 palici.« -/
theorem stafete : 18 = 3 * 6 ∧ IsGreatest {k : ℕ | 4 * k ≤ 18 ∧ k ≤ 6} 4 ∧ 18 - 4 * 4 = 2 ∧ 6 - 4 = 2 := by
  refine ⟨rfl, ⟨by simp, fun k hk => ?_⟩, rfl, rfl⟩
  have := hk.1
  omega

/-- Zaloga zadošča za 18 : 4 = 4,5 oziroma 6 : 1 = 6 štafet.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#zadosca
besedilo: »| zadošča za štafet | $4{,}5$ | 6 |« -/
theorem zadosca : (18 / 4 : ℝ) = 4.5 ∧ (6 / 1 : ℝ) = 6 := by racun

/-- Sinteza amonijaka: koeficienti 1, 3, 2 so najmanjši.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enacba-amonijak
besedilo: »$$\mathrm{N_2} + 3\,\mathrm{H_2} \rightarrow 2\,\mathrm{NH_3}$$« -/
theorem enacba_amonijak : Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧
    ∀ a b c : ℕ, Urejena [(a, N2), (b, H2)] [(c, NH3)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 3 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hN := h .N
    have hH := h .H
    simp [atomi, N2, H2, NH3] at hN hH
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, N2, H2, NH3] <;> ring

/-- Obseg reakcije: če se porabita množini `a ξ` in `b ξ`, je ξ manjši od količnikov n/ν, in obratno.
pomozno -/
theorem obseg (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) :
    DoKonca nA nB (a * ξ) (b * ξ) ↔ ξ = min (nA / a) (nB / b) := by
  have e1 : a * ξ ≤ nA ↔ ξ ≤ nA / a := by rw [le_div_iff₀ ha, mul_comm]
  have e2 : b * ξ ≤ nB ↔ ξ ≤ nB / b := by rw [le_div_iff₀ hb, mul_comm]
  have e3 : a * ξ = nA ↔ ξ = nA / a := by rw [eq_div_iff ha.ne', mul_comm]
  have e4 : b * ξ = nB ↔ ξ = nB / b := by rw [eq_div_iff hb.ne', mul_comm]
  unfold DoKonca
  rw [e1, e2, e3, e4]
  constructor
  · rintro ⟨h1, h2, h | h⟩
    · rw [min_eq_left (h ▸ h2)]; exact h
    · rw [min_eq_right (h ▸ h1)]; exact h
  · rintro rfl
    exact ⟨min_le_left _ _, min_le_right _ _, min_choice _ _⟩

/-- Reaktant z manjšim količnikom n/ν se porabi v celoti, drugi deloma ostane.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#omejitveni
besedilo: »Nižji stolpec pripada **omejitvenemu reaktantu**: porabi se prvi in ustavi reakcijo. Drugi reaktant je **v prebitku**.« -/
theorem omejitveni (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca nA nB (a * ξ) (b * ξ)) (hq : nA / a < nB / b) :
    a * ξ = nA ∧ b * ξ < nB := by
  have e := (obseg a b nA nB ξ ha hb).1 h
  rw [min_eq_left hq.le] at e
  subst e
  refine ⟨by field_simp, ?_⟩
  have := mul_lt_mul_of_pos_left hq hb
  rwa [show b * (nB / b) = nB by field_simp] at this

example := omejitveni 1 2 1 4 1 (by norm_num) (by norm_num) ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num)) (by norm_num)

/-- Iz 0,30 mol N₂ in 0,60 mol H₂: spremembe −0,20, −0,60, +0,40.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#sprememba
besedilo: »| sprememba | $-0{,}20$ | $-0{,}60$ | $+0{,}40$ |« -/
theorem sprememba (a b c : ℝ) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (hk : DoKonca 0.30 0.60 a b) :
    -a = -0.20 ∧ -b = -0.60 ∧ c = 0.40 := by
  obtain ⟨h1, h2⟩ := (oh_amonijak a b c).1 h
  obtain ⟨h3, h4, h5 | h5⟩ := hk <;> norm_num at * <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Izpolnljivost: 0,2, 0,6 in 0,4 mol.
pomozno -/
theorem nh3_ok : Ohranitev [(0.20, N2), (0.60, H2)] [(0.40, NH3)] ∧ DoKonca 0.30 0.60 0.20 0.60 :=
  ⟨(oh_amonijak _ _ _).2 (by norm_num), by norm_num [DoKonca]⟩

example := sprememba 0.20 0.60 0.40 nh3_ok.1 nh3_ok.2

/-- Na koncu ostane 0,10 mol N₂, nič H₂, nastane 0,40 mol NH₃.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#konec
besedilo: »| konec | $0{,}10$ | $0$ | $0{,}40$ |« -/
theorem konec (a b c : ℝ) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (hk : DoKonca 0.30 0.60 a b) :
    0.30 - a = 0.10 ∧ 0.60 - b = 0 ∧ 0 + c = 0.40 := by
  obtain ⟨h1, h2, h3⟩ := sprememba a b c h hk
  norm_num at *
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := konec 0.20 0.60 0.40 nh3_ok.1 nh3_ok.2

/-- Spremembe množin so vedno v razmerju 1 : 3 : 2.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#razmerje-sprememb
besedilo: »Vse spremembe so v razmerju koeficientov $1 : 3 : 2$.« -/
theorem razmerje_sprememb (a b c : ℝ) : Ohranitev [(a, N2), (b, H2)] [(c, NH3)] ↔ ∃ k, a = 1 * k ∧ b = 3 * k ∧ c = 2 * k := by
  rw [oh_amonijak]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨a, by ring, by linarith, by linarith⟩
  · rintro ⟨k, rfl, rfl, rfl⟩; constructor <;> ring

/-- Po 2 mol H₂ in O₂: količnika 1 in 2, porabita se 2 mol vodika in 1 mol kisika, 1 mol kisika ostane; pri enakih množinah se
v splošnem porabita oba natanko tedaj, ko sta koeficienta enaka.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enaki-mnozini
besedilo: »Ne. Količnika sta $\frac{2}{2} = 1$ za vodik in $\frac{2}{1} = 2$ za kisik. Omejitveni je vodik: $2\,\mathrm{mol}$ vodika porabita le $1\,\mathrm{mol}$ kisika, $1\,\mathrm{mol}$ kisika ostane. Enake množine pomenijo »brez prebitka« samo, kadar sta enaka tudi koeficienta.« -/
theorem enaki_mnozini : ((2 / 2 : ℝ) = 1 ∧ (2 / 1 : ℝ) = 2) ∧
    (∀ a b c : ℝ, Ohranitev [(a, H2), (b, O2)] [(c, H2O)] → DoKonca 2 2 a b → a = 2 ∧ b = 1 ∧ 2 - b = 1) ∧
    ∀ a b n ξ : ℝ, 0 < a → 0 < b → 0 < n → DoKonca n n (a * ξ) (b * ξ) → ((a * ξ = n ∧ b * ξ = n) ↔ a = b) := by
  refine ⟨by norm_num, fun a b c h hk => ?_, fun a b n ξ ha hb hn hk => ⟨?_, ?_⟩⟩
  · obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
    obtain ⟨h3, h4, h5 | h5⟩ := hk <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩
    have hx : ξ ≠ 0 := by rintro rfl; rw [mul_zero] at h1; exact hn.ne h1
    exact mul_right_cancel₀ hx (h1.trans h2.symm)
  · rintro rfl
    obtain ⟨-, -, h | h⟩ := hk <;> exact ⟨h, h⟩

example := enaki_mnozini.2.1 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [DoKonca])
example := enaki_mnozini.2.2 1 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [DoKonca])

/-- Množina iz mase: m = n · M natanko tedaj, ko je n = m / M.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#mnozina
besedilo: »$$n = \frac{m}{M}$$« -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

example := mnozina 2 4 2 (by norm_num)

/-- Večja masa ne pomeni večje množine: m₁ > m₂ in hkrati n₁ < n₂ je mogoče.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#past-mas
besedilo: »reaktant z večjo maso nima nujno več delcev.« -/
theorem past_mas : ∃ m₁ M₁ m₂ M₂ : ℝ, 0 < M₁ ∧ 0 < M₂ ∧ m₂ < m₁ ∧ m₁ / M₁ < m₂ / M₂ :=
  ⟨16, 32, 4, 2, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Izkoristek: iz njega dobimo dejansko maso; ker dejanska masa ne presega teoretične, je največ 100 %.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#izkoristek
besedilo: »$$\eta = \frac{m_\mathrm{dej}}{m_\mathrm{teor}} \cdot 100\,\%$$« -/
theorem izkoristek_masa (md mt : ℝ) (ht : 0 < mt) :
    izkoristek md mt = md / mt * 100 ∧ md = izkoristek md mt / 100 * mt ∧ (izkoristek md mt ≤ 100 ↔ md ≤ mt) := by
  have h : izkoristek md mt = md / mt * 100 := rfl
  refine ⟨h, by rw [h]; field_simp, ?_⟩
  rw [h, ← div_le_one ht]
  constructor <;> intro h <;> linarith

example := izkoristek_masa 1 2 (by norm_num)

/-- Izkoristek iz množin je enak kot iz mas; izkoristka zaporednih stopenj se zmnožita, 80 % in 90 % dasta 72 %.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#dve-stopnji
besedilo: »Enako razmerje velja za množine. Če snov nastaja v dveh zaporednih stopnjah, se izkoristka zmnožita: pri $80\,\%$ in $90\,\%$ je skupni izkoristek $0{,}80 \cdot 0{,}90 = 0{,}72$, torej $72\,\%$.« -/
theorem dve_stopnji : (∀ nd nt M : ℝ, 0 < M → izkoristek (nd * M) (nt * M) = izkoristek nd nt) ∧
    (∀ n₀ n₁ n₂ η₁ η₂ : ℝ, 0 < n₀ → 0 < n₁ → n₁ / n₀ = η₁ → n₂ / n₁ = η₂ → n₂ / n₀ = η₁ * η₂) ∧
    (0.80 * 0.90 : ℝ) = 0.72 ∧ (0.72 : ℝ) * 100 = 72 := by
  refine ⟨fun nd nt M hM => ?_, ?_, by norm_num, by norm_num⟩
  · rw [izkoristek, izkoristek, mul_div_mul_right _ _ hM.ne']
  · rintro n₀ n₁ n₂ _ _ h0 h1 rfl rfl
    field_simp

example := dve_stopnji.1 1 2 3 (by norm_num)
example := dve_stopnji.2.1 1 0.8 0.72 0.8 0.9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Čistost je delež med 0 in 1, če je snov del vzorca.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#cistost
besedilo: »$$w = \frac{m_\mathrm{snovi}}{m_\mathrm{vzorca}}$$« -/
theorem cistost (w ms mv : ℝ) (hv : 0 < mv) (h0 : 0 ≤ ms) (h1 : ms ≤ mv) (hw : w = ms / mv) : 0 ≤ w ∧ w ≤ 1 ∧ ms = w * mv := by
  subst hw
  exact ⟨by positivity, (div_le_one hv).2 h1, by field_simp⟩

example := cistost 0.5 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Iz vzorca proti čisti snovi množimo z w; pri w < 1 je čiste snovi manj.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#mnozi-z-w
besedilo: »iz vzorca proti čisti snovi **množiš** z $w$ (čiste snovi je manj kot vzorca);« -/
theorem mnozi_z_w (w ms mv : ℝ) (hv : 0 < mv) (hw : w = ms / mv) : ms = mv * w ∧ (w < 1 → ms < mv) := by
  subst hw
  exact ⟨by field_simp, (div_lt_one hv).1⟩

example := mnozi_z_w 0.5 1 2 (by norm_num) (by norm_num)
example := (mnozi_z_w 0.5 1 2 (by norm_num) (by norm_num)).2 (by norm_num)

/-- Od čiste snovi proti vzorcu delimo z w; pri 0 < w < 1 je vzorca več.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#deli-z-w
besedilo: »od potrebne čiste snovi proti vzorcu **deliš** z $w$ (vzorca rabiš več).« -/
theorem deli_z_w (w ms mv : ℝ) (hs : 0 < ms) (hv : 0 < mv) (hw : w = ms / mv) : mv = ms / w ∧ (w < 1 → ms < mv) := by
  subst hw
  exact ⟨by field_simp, (div_lt_one hv).1⟩

example := deli_z_w 0.5 1 2 (by norm_num) (by norm_num) (by norm_num)
example := (deli_z_w 0.5 1 2 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Od dejanske mase nazaj k teoretični delimo z η; pri η < 1 je to več.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#deli-z-eta
besedilo: »ko iz želene dejanske mase računaš nazaj k reaktantom, deliš z $\eta$, ker moraš zaradi izgub vzeti več.« -/
theorem deli_z_eta (η md mt : ℝ) (hd : 0 < md) (ht : 0 < mt) (h : η = md / mt) : mt = md / η ∧ (η < 1 → md < mt) :=
  deli_z_w η md mt hd ht h

example := deli_z_eta 0.5 1 2 (by norm_num) (by norm_num) (by norm_num)
example := (deli_z_eta 0.5 1 2 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Ohranitev mase sledi iz ohranitve atomov, pri katerihkoli atomskih masah `A`; ostanek `O` je na obeh straneh isti.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#ohranitev-mase
besedilo: »skupna masa pred reakcijo je enaka skupni masi po njej.« -/
theorem ohranitev_mase (A : El → ℝ) (L D O : List (ℝ × Snov)) (h : Ohranitev L D) : masa A (L ++ O) = masa A (D ++ O) := by
  have k : ∀ s : List (ℝ × Snov), masa A s = (vsi.map fun e => A e * molAtomov s e).sum := by
    intro s
    induction s with
    | nil => simp [masa, molAtomov, vsi]
    | cons p s ih =>
      have h1 : masa A (p :: s) = p.1 * (vsi.map fun e => A e * (p.2 e : ℝ)).sum + masa A s := by simp [masa]
      have h2 : ∀ e, molAtomov (p :: s) e = p.1 * (p.2 e : ℝ) + molAtomov s e := by
        intro e; simp [molAtomov]
      rw [h1, ih]
      simp only [h2, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      ring
  have h1 : masa A L = masa A D := by
    rw [k, k]; exact congrArg _ (List.map_congr_left fun e _ => by rw [h e])
  have : ∀ s : List (ℝ × Snov), masa A (s ++ O) = masa A s + masa A O := fun s => by simp [masa]
  rw [this, this, h1]

example := ohranitev_mase (fun _ => 1) [(2, H2), (1, O2)] [(2, H2O)] [(3, O2)] ((oh_voda _ _ _).2 (by norm_num))

/-! ## Primer 1 -/

/-- Magnezij in voda: koeficienti 1, 2, 1, 1 so najmanjši.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enacba-mg
besedilo: »$\mathrm{Mg} + 2\,\mathrm{H_2O} \rightarrow \mathrm{Mg(OH)_2} + \mathrm{H_2}$« -/
theorem enacba_mg : Urejena [(1, Mg), (2, H2O)] [(1, MgOH2), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hMg := h .Mg
    have hO := h .O
    have hH := h .H
    simp [atomi, Mg, H2O, MgOH2, H2] at hMg hO hH
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Mg, H2O, MgOH2, H2] <;> ring

/-- Obrazec primera: iz mas dobimo množini, manjši količnik n/ν določi reaktant, ki se porabi.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#obrazec1
besedilo: »$n = \dfrac{m}{M}$, nato primerjaj količnika $\dfrac{n}{\nu}$« -/
theorem obrazec1 (a b mA mB MA MB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca (mA / MA) (mB / MB) (a * ξ) (b * ξ)) :
    (mA / MA / a < mB / MB / b → a * ξ = mA / MA) ∧ (mB / MB / b < mA / MA / a → b * ξ = mB / MB) := by
  have e := (obseg a b _ _ ξ ha hb).1 h
  constructor <;> intro hq
  · rw [min_eq_left hq.le] at e; rw [e]; field_simp
  · rw [min_eq_right hq.le] at e; rw [e]; field_simp

example := (obrazec1 1 2 1 4 1 1 1 (by norm_num) (by norm_num)
  ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num))).1 (by norm_num)
example := (obrazec1 1 2 4 2 1 1 1 (by norm_num) (by norm_num)
  ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num))).2 (by norm_num)

/-- Korak 1: 2,43 g magnezija je 0,1000 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-magnezij
besedilo: »Množina magnezija: $\dfrac{2{,}43}{24{,}31} \approx 0{,}1000$, torej $n(\mathrm{Mg}) \approx 0{,}1000\,\mathrm{mol}$.« -/
theorem p1_magnezij (n : ℝ) (h : 2.43 = n * 24.31) : n = 2.43 / 24.31 ∧ Zao 4 n 0.1000 := by
  have := (mnozina n 2.43 24.31 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p1_magnezij (2.43 / 24.31) (by norm_num)

/-- Korak 2: 3,00 g vode je 0,1665 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-voda
besedilo: »Množina vode: $\dfrac{3{,}00}{18{,}02} \approx 0{,}1665$, torej $n(\mathrm{H_2O}) \approx 0{,}1665\,\mathrm{mol}$.« -/
theorem p1_voda (n : ℝ) (h : 3.00 = n * 18.02) : n = 3.00 / 18.02 ∧ Zao 4 n 0.1665 := by
  have := (mnozina n 3.00 18.02 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p1_voda (3.00 / 18.02) (by norm_num)

/-- Množine v reakciji 2,43 g magnezija in 3,00 g vode.
pomozno -/
theorem p1 (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)])
    (hk : DoKonca (2.43 / 24.31) (3.00 / 18.02) a b) : a = 3.00 / 18.02 / 2 ∧ b = 3.00 / 18.02 ∧ d = 3.00 / 18.02 / 2 := by
  obtain ⟨h1, h2, h3⟩ := (oh_mg a b c d).1 h
  obtain ⟨h4, h5, h6 | h6⟩ := hk <;> norm_num at * <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Izpolnljivost podatkov.
pomozno -/
theorem p1_ok : Ohranitev [(3.00 / 18.02 / 2, Mg), (3.00 / 18.02, H2O)] [(3.00 / 18.02 / 2, MgOH2), (3.00 / 18.02 / 2, H2)] ∧
    DoKonca (2.43 / 24.31) (3.00 / 18.02) (3.00 / 18.02 / 2) (3.00 / 18.02) :=
  ⟨(oh_mg _ _ _ _).2 (by norm_num), by norm_num [DoKonca]⟩

/-- Korak 3: količnika 0,1000 in 0,0832, voda se porabi v celoti, čeprav je njena masa večja.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-omejitveni
besedilo: »Količnika: pri magneziju $0{,}1000\,\mathrm{mol}$ (koeficient 1), pri vodi polovica množine, $0{,}0832\,\mathrm{mol}$ (koeficient 2). Manjši je pri vodi, zato je **voda omejitveni reaktant**, čeprav ima večjo maso.« -/
theorem p1_omejitveni (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)])
    (hk : DoKonca (2.43 / 24.31) (3.00 / 18.02) a b) :
    Zao 4 (2.43 / 24.31 / 1) 0.1000 ∧ Zao 4 (3.00 / 18.02 / 2) 0.0832 ∧ (3.00 / 18.02 / 2 : ℝ) < 2.43 / 24.31 / 1 ∧
      b = 3.00 / 18.02 ∧ a < 2.43 / 24.31 ∧ (2.43 : ℝ) < 3.00 := by
  obtain ⟨rfl, rfl, -⟩ := p1 a b c d h hk
  racun

example := p1_omejitveni _ _ _ _ p1_ok.1 p1_ok.2

/-- Korak 4: vodika nastane pol toliko molov, kot zreagira vode, 0,0832 mol oziroma 0,168 g.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-vodik
besedilo: »Vodika nastane pol toliko molov, kot zreagira vode: $n(\mathrm{H_2}) \approx 0{,}0832\,\mathrm{mol}$. Masa: $0{,}0832 \cdot 2{,}016 \approx 0{,}168$, torej $0{,}168\,\mathrm{g}$.« -/
theorem p1_vodik (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)])
    (hk : DoKonca (2.43 / 24.31) (3.00 / 18.02) a b) :
    d = b / 2 ∧ Zao 4 d 0.0832 ∧ Zao 3 (0.0832 * 2.016) 0.168 ∧ Zao 3 (d * 2.016) 0.168 := by
  obtain ⟨-, rfl, rfl⟩ := p1 a b c d h hk
  racun

example := p1_vodik _ _ _ _ p1_ok.1 p1_ok.2

/-- Korak 5: zreagira 0,0832 mol oziroma 2,02 g magnezija, ostane 0,41 g.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-ostanek
besedilo: »Zreagira $0{,}0832\,\mathrm{mol}$ magnezija, to je $0{,}0832 \cdot 24{,}31 \approx 2{,}02$ grama. Ostane $2{,}43 - 2{,}02 = 0{,}41$ grama magnezija.« -/
theorem p1_ostanek (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)])
    (hk : DoKonca (2.43 / 24.31) (3.00 / 18.02) a b) :
    Zao 4 a 0.0832 ∧ Zao 2 (0.0832 * 24.31) 2.02 ∧ (2.43 - 2.02 : ℝ) = 0.41 ∧ Zao 2 (2.43 - a * 24.31) 0.41 := by
  obtain ⟨rfl, -, -⟩ := p1 a b c d h hk
  racun

example := p1_ostanek _ _ _ _ p1_ok.1 p1_ok.2

/-- Odgovor: voda se porabi; 0,168 g vodika, 0,41 g magnezija ostane.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p1-odgovor
besedilo: »Odgovor: omejitveni reaktant je voda; nastane $0{,}168\,\mathrm{g}$ vodika, ostane $0{,}41\,\mathrm{g}$ magnezija.« -/
theorem p1_odgovor (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, H2O)] [(c, MgOH2), (d, H2)])
    (hk : DoKonca (2.43 / 24.31) (3.00 / 18.02) a b) :
    b * 18.02 = 3.00 ∧ Zao 3 (d * 2.016) 0.168 ∧ Zao 2 (2.43 - a * 24.31) 0.41 := by
  obtain ⟨rfl, rfl, rfl⟩ := p1 a b c d h hk
  racun

example := p1_odgovor _ _ _ _ p1_ok.1 p1_ok.2

/-! ## Primer 2 -/

/-- Adicija HCl na eten: vsi koeficienti so 1.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enacba-eten
besedilo: »$\mathrm{C_2H_4} + \mathrm{HCl} \rightarrow \mathrm{C_2H_5Cl}$« -/
theorem enacba_eten : Urejena [(1, C2H4), (1, HCl)] [(1, C2H5Cl)] ∧
    ∀ a b c : ℕ, Urejena [(a, C2H4), (b, HCl)] [(c, C2H5Cl)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 1 * k ∧ c = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hCl := h .Cl
    have hH := h .H
    simp [atomi, C2H4, HCl, C2H5Cl] at hC hCl hH
    exact ⟨c / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C2H4, HCl, C2H5Cl] <;> ring

/-- Obrazec primera: teoretična masa je množina omejitvenega reaktanta A, preračunana s koeficientoma in molsko maso produkta.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#obrazec2
besedilo: »$\eta = \dfrac{m_\mathrm{dej}}{m_\mathrm{teor}} \cdot 100\,\%$, kjer $m_\mathrm{teor}$ izračunaš iz omejitvenega reaktanta« -/
theorem obrazec2 (a b p nA nB ξ M md : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca nA nB (a * ξ) (b * ξ)) (hq : nA / a < nB / b) :
    izkoristek md (p * ξ * M) = md / (p * (nA / a) * M) * 100 := by
  have e := (obseg a b nA nB ξ ha hb).1 h
  rw [min_eq_left hq.le] at e
  rw [izkoristek, e]

example := obrazec2 1 2 1 1 4 1 1 1 (by norm_num) (by norm_num) ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num))
  (by norm_num)

/-- Korak 1: 14,0 g etena je 0,4991 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p2-eten
besedilo: »$\dfrac{14{,}0}{28{,}05} \approx 0{,}4991$, torej $n(\mathrm{C_2H_4}) \approx 0{,}4991\,\mathrm{mol}$.« -/
theorem p2_eten (n : ℝ) (h : 14.0 = n * 28.05) : n = 14.0 / 28.05 ∧ Zao 4 n 0.4991 := by
  have := (mnozina n 14.0 28.05 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p2_eten (14.0 / 28.05) (by norm_num)

/-- Korak 2: 20,0 g HCl je 0,5485 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p2-hcl
besedilo: »$\dfrac{20{,}0}{36{,}46} \approx 0{,}5485$, torej $n(\mathrm{HCl}) \approx 0{,}5485\,\mathrm{mol}$.« -/
theorem p2_hcl (n : ℝ) (h : 20.0 = n * 36.46) : n = 20.0 / 36.46 ∧ Zao 4 n 0.5485 := by
  have := (mnozina n 20.0 36.46 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p2_hcl (20.0 / 36.46) (by norm_num)

/-- Množine v reakciji 14,0 g etena in 20,0 g HCl.
pomozno -/
theorem p2 (a b c : ℝ) (h : Ohranitev [(a, C2H4), (b, HCl)] [(c, C2H5Cl)]) (hk : DoKonca (14.0 / 28.05) (20.0 / 36.46) a b) :
    a = 14.0 / 28.05 ∧ b = 14.0 / 28.05 ∧ c = 14.0 / 28.05 := by
  obtain ⟨h1, h2, h3⟩ := (oh_eten a b c).1 h
  obtain ⟨h4, h5, h6 | h6⟩ := hk <;> norm_num at * <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Izpolnljivost podatkov.
pomozno -/
theorem p2_ok : Ohranitev [(14.0 / 28.05, C2H4), (14.0 / 28.05, HCl)] [(14.0 / 28.05, C2H5Cl)] ∧
    DoKonca (14.0 / 28.05) (20.0 / 36.46) (14.0 / 28.05) (14.0 / 28.05) :=
  ⟨(oh_eten _ _ _).2 (by norm_num), by norm_num [DoKonca]⟩

/-- Korak 3: etena je manj, porabi se v celoti, HCl ostane.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p2-omejitveni
besedilo: »Vsi koeficienti so 1, zato primerjamo kar množini. Etena je manj: **eten je omejitveni reaktant**.« -/
theorem p2_omejitveni (a b c : ℝ) (h : Ohranitev [(a, C2H4), (b, HCl)] [(c, C2H5Cl)])
    (hk : DoKonca (14.0 / 28.05) (20.0 / 36.46) a b) :
    (a = b ∧ a = c) ∧ (14.0 / 28.05 : ℝ) < 20.0 / 36.46 ∧ a = 14.0 / 28.05 ∧ b < 20.0 / 36.46 := by
  obtain ⟨rfl, rfl, rfl⟩ := p2 a b c h hk
  racun

example := p2_omejitveni _ _ _ p2_ok.1 p2_ok.2

/-- Korak 4: teoretična masa kloroetana je 32,20 g.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p2-teoreticna
besedilo: »Teoretično nastane $0{,}4991\,\mathrm{mol}$ kloroetana: $0{,}4991 \cdot 64{,}51 \approx 32{,}20$, torej $m_\mathrm{teor} \approx 32{,}20\,\mathrm{g}$.« -/
theorem p2_teoreticna (a b c : ℝ) (h : Ohranitev [(a, C2H4), (b, HCl)] [(c, C2H5Cl)])
    (hk : DoKonca (14.0 / 28.05) (20.0 / 36.46) a b) : Zao 4 c 0.4991 ∧ Zao 2 (0.4991 * 64.51) 32.20 ∧ Zao 2 (c * 64.51) 32.20 := by
  obtain ⟨-, -, rfl⟩ := p2 a b c h hk
  racun

example := p2_teoreticna _ _ _ p2_ok.1 p2_ok.2

/-- Korak 5: izkoristek je 80,1 %, z zaokroženo in z nezaokroženo teoretično maso.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p2-izkoristek
besedilo: »Izkoristek: $\dfrac{25{,}8}{32{,}20} \cdot 100 \approx 80{,}1$, torej $\eta \approx 80{,}1\,\%$.« -/
theorem p2_izkoristek (a b c : ℝ) (h : Ohranitev [(a, C2H4), (b, HCl)] [(c, C2H5Cl)])
    (hk : DoKonca (14.0 / 28.05) (20.0 / 36.46) a b) :
    Zao 1 (25.8 / 32.20 * 100) 80.1 ∧ Zao 1 (izkoristek 25.8 (c * 64.51)) 80.1 := by
  obtain ⟨-, -, rfl⟩ := p2 a b c h hk
  racun

example := p2_izkoristek _ _ _ p2_ok.1 p2_ok.2

/-! ## Primer 3 -/

/-- Karbid in voda: koeficienti 1, 2, 1, 1 so najmanjši.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#enacba-karbid
besedilo: »$\mathrm{CaC_2} + 2\,\mathrm{H_2O} \rightarrow \mathrm{C_2H_2} + \mathrm{Ca(OH)_2}$« -/
theorem enacba_karbid : Urejena [(1, CaC2), (2, H2O)] [(1, C2H2), (1, CaOH2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hCa := h .Ca
    have hC := h .C
    have hO := h .O
    have hH := h .H
    simp [atomi, CaC2, H2O, C2H2, CaOH2] at hCa hC hO hH
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, CaC2, H2O, C2H2, CaOH2] <;> ring

/-- Obrazec primera: iz dejanske množine produkta (razmerje 1 : 1) je potrebna množina reaktanta n/η, masa vzorca pa čista masa,
deljena z w.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#obrazec3
besedilo: »$n = \dfrac{m}{M}$; nazaj k reaktantu deliš z $\eta$, od čiste snovi k vzorcu deliš z $w$« -/
theorem obrazec3 (n m M η nR w ms mv : ℝ) (hM : 0 < M) (hη : 0 < η) (hw : 0 < w) (h1 : m = n * M) (h2 : n = η * nR)
    (h3 : ms = w * mv) : n = m / M ∧ nR = n / η ∧ mv = ms / w := by
  refine ⟨(mnozina n m M hM).1 h1, ?_, ?_⟩
  · rw [h2]; field_simp
  · rw [h3]; field_simp

example := obrazec3 1 2 2 0.5 2 0.5 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 1: 13,0 g etina je 0,4992 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p3-etin
besedilo: »Želena množina etina: $\dfrac{13{,}0}{26{,}04} \approx 0{,}4992$, torej $0{,}4992\,\mathrm{mol}$.« -/
theorem p3_etin (n : ℝ) (h : 13.0 = n * 26.04) : n = 13.0 / 26.04 ∧ Zao 4 n 0.4992 := by
  have := (mnozina n 13.0 26.04 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p3_etin (13.0 / 26.04) (by norm_num)

/-- Potrebna množina karbida iz želene mase etina pri izkoristku 0,950.
pomozno -/
theorem p3 (a b c d : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) (hc : 13.0 / 26.04 = 0.950 * c) :
    a = c ∧ a = 13.0 / 26.04 / 0.950 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_karbid a b c d).1 h
  norm_num at *
  constructor <;> linarith

/-- Izpolnljivost podatkov.
pomozno -/
theorem p3_ok : Ohranitev [(13.0 / 26.04 / 0.950, CaC2), (2 * (13.0 / 26.04 / 0.950), H2O)]
    [(13.0 / 26.04 / 0.950, C2H2), (13.0 / 26.04 / 0.950, CaOH2)] := (oh_karbid _ _ _ _).2 (by norm_num)

/-- Korak 2: teoretično mora nastati več etina; karbida je enako kot teoretičnega etina, 0,5255 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p3-karbid
besedilo: »Zaradi izgub mora teoretično nastati več. Ker je razmerje karbid : etin enako $1 : 1$, potrebujemo $\dfrac{0{,}4992}{0{,}950} \approx 0{,}5255$ mola $\mathrm{CaC_2}$.« -/
theorem p3_karbid (a b c d : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) (hc : 13.0 / 26.04 = 0.950 * c) :
    13.0 / 26.04 < c ∧ a = c ∧ Zao 4 (0.4992 / 0.950) 0.5255 ∧ Zao 4 a 0.5255 := by
  obtain ⟨h1, h2⟩ := p3 a b c d h hc
  rw [← h1, h2]
  racun

example := p3_karbid _ _ _ _ p3_ok (by norm_num)

/-- Korak 3: čistega karbida je 33,68 g (iz zaokrožene množine); nezaokrožena vrednost 33,685 se od nje razlikuje za manj kot 0,006.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p3-cisti
besedilo: »Masa čistega karbida: $0{,}5255 \cdot 64{,}10 \approx 33{,}68$, torej $33{,}68\,\mathrm{g}$.« -/
theorem p3_cisti (a b c d : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) (hc : 13.0 / 26.04 = 0.950 * c) :
    Zao 2 (0.5255 * 64.10) 33.68 ∧ |a * 64.10 - 33.68| < 0.006 := by
  rw [(p3 a b c d h hc).2]
  exact ⟨by racun, by norm_num [abs_lt]⟩

example := p3_cisti _ _ _ _ p3_ok (by norm_num)

/-- Korak 4: vzorca je več, 42,1 g; iz zaokrožene mase 33,68 je to natanko 42,1.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p3-vzorec
besedilo: »Čisti karbid je le del vzorca, zato vzorca potrebujemo več: $\dfrac{33{,}68}{0{,}800} = 42{,}1$, torej $m_\mathrm{vzorca} = 42{,}1\,\mathrm{g}$.« -/
theorem p3_vzorec (a b c d mv : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) (hc : 13.0 / 26.04 = 0.950 * c)
    (hv : a * 64.10 = 0.800 * mv) : (33.68 / 0.800 : ℝ) = 42.1 ∧ Zao 1 mv 42.1 ∧ a * 64.10 < mv := by
  have e : mv = 13.0 / 26.04 / 0.950 * 64.10 / 0.800 := by
    rw [(p3 a b c d h hc).2] at hv
    rw [eq_div_iff (by norm_num), hv]; ring
  rw [(p3 a b c d h hc).2, e]
  racun

example := p3_vzorec _ _ _ _ (13.0 / 26.04 / 0.950 * 64.10 / 0.800) p3_ok (by norm_num) (by norm_num)

/-- Odgovor: 42,1 g vzorca, več od mase čistega karbida.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p3-odgovor
besedilo: »Odgovor: jamar potrebuje $42{,}1\,\mathrm{g}$ tehničnega karbida. Preverba smisla: rezultat je večji od mase čistega karbida, kot mora biti.« -/
theorem p3_odgovor (a b c d mv : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) (hc : 13.0 / 26.04 = 0.950 * c)
    (hv : a * 64.10 = 0.800 * mv) : Zao 1 mv 42.1 ∧ a * 64.10 < mv := (p3_vzorec a b c d mv h hc hv).2

example := p3_odgovor _ _ _ _ (13.0 / 26.04 / 0.950 * 64.10 / 0.800) p3_ok (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Masni delež čiste snovi v vzorcu z enako veljavnima oblikama.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#obrazec4
besedilo: »$w = \dfrac{m_\mathrm{snovi}}{m_\mathrm{vzorca}}$« -/
theorem obrazec4 (w ms mv : ℝ) (hv : 0 < mv) : w = ms / mv ↔ ms = w * mv := by rw [eq_div_iff hv.ne', eq_comm]

example := obrazec4 0.5 1 2 (by norm_num)

/-- Korak 1: največ 0,05930 mol karbonata bi potrebovalo dvakrat toliko (0,1186 mol) HCl, na voljo je 0,1646 mol; pri vsaki
množini karbonata, ki ne presega čistega vzorca, se porabi karbonat, kislina ostane.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p4-prebitek
besedilo: »Je kislina res v prebitku? Tudi če bi bil vzorec čist, bi bilo karbonata $\dfrac{5{,}00}{84{,}32} \approx 0{,}05930$ mola in bi potreboval dvakrat toliko, $0{,}1186\,\mathrm{mol}$ $\mathrm{HCl}$. Na voljo je $\dfrac{6{,}0}{36{,}46} \approx 0{,}1646$ mola. Kislina je v prebitku, omejitveni je karbonat.« -/
theorem p4_prebitek : Zao 5 (5.00 / 84.32) 0.05930 ∧ Zao 4 (2 * (5.00 / 84.32)) 0.1186 ∧ (2 * 0.05930 : ℝ) = 0.1186 ∧
    Zao 4 (6.0 / 36.46) 0.1646 ∧ (2 * (5.00 / 84.32) : ℝ) < 6.0 / 36.46 ∧
    ∀ n a b c d e : ℝ, n ≤ 5.00 / 84.32 → Ohranitev [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)] →
      DoKonca n (6.0 / 36.46) a b → a = n ∧ b = 2 * a ∧ b < 6.0 / 36.46 := by
  refine ⟨by racun, by racun, by racun, by racun, by racun, fun n a b c d e hn h hk => ?_⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := (oh_karbonat a b c d e).1 h
  obtain ⟨h6, h7, h8 | h8⟩ := hk <;> norm_num at * <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

example := p4_prebitek.2.2.2.2.2 0.05 0.05 0.1 0.05 0.05 0.05 (by norm_num) ((oh_karbonat _ _ _ _ _).2 (by norm_num))
  (by norm_num [DoKonca])

/-- Korak 2: 2,30 g CO₂ je 0,05226 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p4-co2
besedilo: »Zmanjšanje mase je ušli $\mathrm{CO_2}$: $\dfrac{2{,}30}{44{,}01} \approx 0{,}05226$, torej $n(\mathrm{CO_2}) \approx 0{,}05226\,\mathrm{mol}$.« -/
theorem p4_co2 (n : ℝ) (h : 2.30 = n * 44.01) : n = 2.30 / 44.01 ∧ Zao 5 n 0.05226 := by
  have := (mnozina n 2.30 44.01 (by norm_num)).1 h
  exact ⟨this, by rw [this]; racun⟩

example := p4_co2 (2.30 / 44.01) (by norm_num)

/-- Korak 3: karbonata je zreagiralo toliko, kot je nastalo CO₂.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p4-razmerje
besedilo: »Razmerje $\mathrm{MgCO_3} : \mathrm{CO_2} = 1 : 1$, zato je zreagiralo $0{,}05226\,\mathrm{mol}$ karbonata.« -/
theorem p4_razmerje (a b c d e : ℝ) (h : Ohranitev [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)])
    (he : 2.30 = e * 44.01) : a = e ∧ Zao 5 a 0.05226 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := (oh_karbonat a b c d e).1 h
  exact ⟨h4, h4 ▸ (p4_co2 e he).2⟩

/-- Izpolnljivost podatkov.
pomozno -/
theorem p4_ok : Ohranitev [(2.30 / 44.01, MgCO3), (2 * (2.30 / 44.01), HCl)]
    [(2.30 / 44.01, MgCl2), (2.30 / 44.01, H2O), (2.30 / 44.01, CO2)] := (oh_karbonat _ _ _ _ _).2 (by norm_num)

example := p4_razmerje _ _ _ _ _ p4_ok (by norm_num)

/-- Masa karbonata je 4,407 g, čistost 0,881 oziroma 88,1 %; ostanek vzorca je malo manj kot osmina.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#p4-cistost
besedilo: »$m(\mathrm{MgCO_3}) = 0{,}05226 \cdot 84{,}32 \approx 4{,}407$, torej $4{,}407\,\mathrm{g}$. Čistost: $\dfrac{4{,}407}{5{,}00} \approx 0{,}881$, torej $w \approx 88{,}1\,\%$. Luka je imel prav: skoraj osmina vreče je smukec.« -/
theorem p4_cistost (a b c d e : ℝ) (h : Ohranitev [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)])
    (he : 2.30 = e * 44.01) :
    Zao 3 (0.05226 * 84.32) 4.407 ∧ Zao 3 (a * 84.32) 4.407 ∧ Zao 3 (4.407 / 5.00) 0.881 ∧ Zao 3 (a * 84.32 / 5.00) 0.881 ∧
      Zao 1 (a * 84.32 / 5.00 * 100) 88.1 ∧ 1 - a * 84.32 / 5.00 < 1 / 8 ∧ 0.94 * (1 / 8) < 1 - a * 84.32 / 5.00 := by
  rw [(p4_razmerje a b c d e h he).1, (p4_co2 e he).1]
  racun

example := p4_cistost _ _ _ _ _ p4_ok (by norm_num)

/-! ## Pogoste napake -/

/-- Kdor vzame reaktant v prebitku (B), dobi preveliko teoretično maso in premajhen izkoristek.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#napacni-reaktant
besedilo: »Kdor računa iz reaktanta v prebitku, dobi preveliko teoretično maso in premajhen izkoristek.« -/
theorem napacni_reaktant (a b p nA nB M md : ℝ) (ha : 0 < a) (hp : 0 < p) (hM : 0 < M) (hA : 0 < nA) (hd : 0 < md)
    (hq : nA / a < nB / b) : p * (nA / a) * M < p * (nB / b) * M ∧
      izkoristek md (p * (nB / b) * M) < izkoristek md (p * (nA / a) * M) := by
  have h : p * (nA / a) * M < p * (nB / b) * M := mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hq hp) hM
  refine ⟨h, ?_⟩
  unfold izkoristek
  exact mul_lt_mul_of_pos_right (div_lt_div_of_pos_left hd (by positivity) h) (by norm_num)

example := napacni_reaktant 1 1 1 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napačno množenje: 33,68 · 0,800 ≈ 26,9, kar je manj od potrebnih 33,68 g čistega karbida; prav je z deljenjem, ki da več
(splošno za delež med 0 in 1).
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#napacna-smer
besedilo: »**Čistost ali izkoristek v napačni smeri.** Pri obratni nalogi dijak zmnoži: $33{,}68 \cdot 0{,}800 \approx 26{,}9$ grama karbida. To je manj od čistega karbida, ki ga potrebujemo, kar ne more biti. Pravilno: k vzorcu in k reaktantom računaš z deljenjem, ker potrebuješ več.« -/
theorem napacna_smer : Zao 1 (33.68 * 0.800) 26.9 ∧ (33.68 * 0.800 : ℝ) < 33.68 ∧
    ∀ m w : ℝ, 0 < m → 0 < w → w < 1 → m * w < m ∧ m < m / w := by
  refine ⟨by racun, by racun, fun m w hm hw h1 => ⟨by nlinarith, ?_⟩⟩
  rw [lt_div_iff₀ hw]; nlinarith

example := napacna_smer.2.2 1 0.5 (by norm_num) (by norm_num) (by norm_num)

/-- Iz 5,00 g čistega karbonata bi pričakovali 2,61 g CO₂; pri deležu w < 1 ga nastane manj.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#necisti-vzorec
besedilo: »**Nečisti vzorec kot čist.** Kdor vseh $5{,}00\,\mathrm{g}$ magnezije šteje za $\mathrm{MgCO_3}$, pričakuje $2{,}61\,\mathrm{g}$ $\mathrm{CO_2}$ in se čudi, da ga je manj. Pravilno: v reakcijo gre samo $w \cdot m_\mathrm{vzorca}$.« -/
theorem necisti_vzorec (w a b c d e : ℝ) (hw : w < 1) (h : Ohranitev [(a, MgCO3), (b, HCl)] [(c, MgCl2), (d, H2O), (e, CO2)])
    (ha : a * 84.32 = w * 5.00) : Zao 2 (5.00 / 84.32 * 44.01) 2.61 ∧ e * 44.01 = w * 5.00 / 84.32 * 44.01 ∧
      e * 44.01 < 5.00 / 84.32 * 44.01 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := (oh_karbonat a b c d e).1 h
  have e1 : e = w * 5.00 / 84.32 := by rw [← h4, eq_div_iff (by norm_num), ha]
  refine ⟨by racun, by rw [e1], ?_⟩
  rw [e1]; norm_num; linarith

example := necisti_vzorec 0.8432 0.05 0.1 0.05 0.05 0.05 (by norm_num) ((oh_karbonat _ _ _ _ _).2 (by norm_num)) (by norm_num)

/-! ## Povzetek in druge razlage -/

/-- Reaktant z manjšim količnikom se porabi v celoti in določa množino produkta `p ξ`.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#povzetek-omejitveni
besedilo: »Omejitveni reaktant ima najmanjši količnik $\frac{n}{\nu}$; porabi se v celoti in določa, koliko produkta nastane.« -/
theorem povzetek_omejitveni (a b p nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca nA nB (a * ξ) (b * ξ))
    (hq : nA / a ≤ nB / b) : a * ξ = nA ∧ p * ξ = p * (nA / a) := by
  have e := (obseg a b nA nB ξ ha hb).1 h
  rw [min_eq_left hq] at e
  subst e
  exact ⟨by field_simp, rfl⟩

example := povzetek_omejitveni 1 2 3 1 4 1 (by norm_num) (by norm_num)
  ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num)) (by norm_num)

/-- Teoretična masa iz omejitvenega reaktanta A in izkoristek; izkoristka zaporednih stopenj (kot deleža) se zmnožita.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#povzetek-izkoristek
besedilo: »Teoretična masa produkta sledi iz omejitvenega reaktanta; izkoristek $\eta = \frac{m_\mathrm{dej}}{m_\mathrm{teor}} \cdot 100\,\%$. Izkoristki zaporednih stopenj se zmnožijo.« -/
theorem povzetek_izkoristek (a b p nA nB ξ M md : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca nA nB (a * ξ) (b * ξ))
    (hq : nA / a < nB / b) : p * ξ * M = p * (nA / a) * M ∧ izkoristek md (p * ξ * M) = md / (p * (nA / a) * M) * 100 ∧
      ∀ n₀ n₁ n₂ : ℝ, 0 < n₀ → 0 < n₁ → n₂ / n₀ = (n₁ / n₀) * (n₂ / n₁) :=
  ⟨by rw [(povzetek_omejitveni a b p nA nB ξ ha hb h hq.le).2], obrazec2 a b p nA nB ξ M md ha hb h hq,
    fun n₀ n₁ n₂ h0 h1 => dve_stopnji.2.1 n₀ n₁ n₂ _ _ h0 h1 rfl rfl⟩

example := (povzetek_izkoristek 1 2 1 1 4 1 1 1 (by norm_num) (by norm_num)
  ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num)) (by norm_num)).2.2 1 0.8 0.72 (by norm_num) (by norm_num)

/-- Čisti del vzorca: iz w = m_snovi/m_vzorca je v reakciji w · m_vzorca, ostanek (1 − w) · m_vzorca ne reagira.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#povzetek-cistost
besedilo: »Čistost $w = \frac{m_\mathrm{snovi}}{m_\mathrm{vzorca}}$; v reakcijo gre samo čisti del.« -/
theorem povzetek_cistost (w ms mv : ℝ) (hv : 0 < mv) (hw : w = ms / mv) : ms = w * mv ∧ mv - ms = (1 - w) * mv := by
  have := (obrazec4 w ms mv hv).1 hw
  exact ⟨this, by rw [this]; ring⟩

example := povzetek_cistost 0.5 1 2 (by norm_num) (by norm_num)

/-- Od vzorca k produktu (razmerje mas `k` iz enačbe) množimo z w in η, nazaj z njima delimo.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#povzetek-smer
besedilo: »Od vzorca k produktu množiš z $w$ in $\eta$; v obratni smeri deliš z njima.« -/
theorem povzetek_smer (w η k mv ms mt md : ℝ) (hw : 0 < w) (hη : 0 < η) (hk : 0 < k) (h1 : w = ms / mv) (h2 : mt = k * ms)
    (h3 : η = md / mt) (hv : 0 < mv) (ht : 0 < mt) : md = mv * w * k * η ∧ mv = md / η / k / w := by
  have e1 := (obrazec4 w ms mv hv).1 h1
  have e2 := (obrazec4 η md mt ht).1 h3
  have e : md = mv * w * k * η := by rw [e2, h2, e1]; ring
  exact ⟨e, by rw [e]; field_simp⟩

example := povzetek_smer 0.5 0.5 1 4 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Kolesa: iz 50 platišč in 30 okvirjev jih je največ 25, platišča zmanjkajo, 5 okvirjev ostane.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#kolesa
besedilo: »V skladišču je 50 platišč in 30 okvirjev. Platišča zadoščajo za 25 koles, okvirji za 30. Platišča so omejitvena, 5 okvirjev ostane.« -/
theorem kolesa : 50 / 2 = 25 ∧ 30 / 1 = 30 ∧ IsGreatest {k : ℕ | 2 * k ≤ 50 ∧ 1 * k ≤ 30} 25 ∧ 50 - 2 * 25 = 0 ∧ 30 - 25 = 5 := by
  refine ⟨rfl, rfl, ⟨by simp, fun k hk => ?_⟩, rfl, rfl⟩
  have := hk.1
  omega

/-- 25 koles brez dveh je 23, izkoristek 92 %.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#kolesa-izkoristek
besedilo: »**Izkoristek.** Pri kontroli dve kolesi ne prestaneta preizkusa. Namesto 25 jih prodajo 23, izkoristek je $\frac{23}{25} = 92\,\%$.« -/
theorem kolesa_izkoristek : 25 - 2 = 23 ∧ izkoristek 23 25 = 92 := by racun

/-- 50 od 60 platišč je približno 83 %; s 60 bi napovedali 30 koles namesto 25.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#kolesa-cistost
besedilo: »**Čistost.** Zaboj z napisom »60 platišč« vsebuje le 50 platišč, ostalo so zračnice. »Čistost« zaboja je $\frac{50}{60}$, približno $83\,\%$. Kdor bi računal s 60 platišči, bi napovedal preveč koles.« -/
theorem kolesa_cistost : 60 - 10 = 50 ∧ Zao 0 (50 / 60 * 100) 83 ∧ 50 / 2 < 60 / 2 := by racun

/-- Palačinke: jajc je za 1,5 recepta, moke in mleka za 4; spečemo 15 palačink, moka in mleko ostaneta.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#palacinke
besedilo: »Moke in mleka je za štiri recepte, jajc le za poldrugega. Jajca so omejitvena: spečeš 15 palačink, moka in mleko ostaneta.« -/
theorem palacinke : (1000 / 250 : ℝ) = 4 ∧ (2 / 0.5 : ℝ) = 4 ∧ (3 / 2 : ℝ) = 1.5 ∧
    ∀ r : ℝ, IsGreatest {r : ℝ | 2 * r ≤ 3 ∧ 250 * r ≤ 1000 ∧ 0.5 * r ≤ 2} r →
      2 * r = 3 ∧ 10 * r = 15 ∧ 0 < 1000 - 250 * r ∧ 0 < 2 - 0.5 * r := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun r hr => ?_⟩
  have h1 := hr.1.1
  have h2 := hr.2 (show (1.5 : ℝ) ∈ _ by norm_num)
  norm_num at *
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := palacinke.2.2.2 1.5 ⟨by norm_num, fun r hr => by have := hr.1; norm_num; linarith⟩

/-- 14 od 15 palačink je približno 93 %.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#palacinke-izkoristek
besedilo: »Prva palačinka se skoraj vedno prime ponve. Od 15 jih na krožnik pride 14, izkoristek je $\frac{14}{15}$, približno $93\,\%$.« -/
theorem palacinke_izkoristek : 15 - 1 = 14 ∧ Zao 0 (izkoristek 14 15) 93 := by racun

/-- Napitek s polovico soka: za 1 L soka potrebujemo 2 L napitka.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#napitek
besedilo: »Če potrebuješ liter pravega soka, kupiš dva litra napitka. Tudi tu od čiste snovi k »vzorcu« deliš z deležem.« -/
theorem napitek (v : ℝ) : 1 / v = 1 / 2 ↔ v = 1 / (1 / 2) ∧ v = 2 := by
  constructor
  · intro h
    have : v = 2 := by simpa using h
    exact ⟨by rw [this]; norm_num, this⟩
  · rintro ⟨-, rfl⟩; rfl

/-! ## Preveri se -/

/-- Če je B v količniku večji, je po reakciji nekaj B ostalo.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-prebitek
besedilo: »Ta trditev drži: reaktant v prebitku se ne porabi do konca.« -/
theorem preveri_prebitek (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : DoKonca nA nB (a * ξ) (b * ξ)) (hq : nA / a < nB / b) :
    0 < nB - b * ξ := sub_pos.2 (omejitveni a b nA nB ξ ha hb h hq).2

example := preveri_prebitek 1 2 1 4 1 (by norm_num) (by norm_num) ((obseg _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num))
  (by norm_num)

/-- Količnika 0,30 (H₂) in 0,50 (O₂) pomenita 0,60 mol H₂ in 0,50 mol O₂: nastane 0,60 mol vode; po podvojitvi vodika 1,00 mol.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-podvojitev
besedilo: »Pred podvojitvijo je omejitveni vodik: nastane $2 \cdot 0{,}30 = 0{,}60\,\mathrm{mol}$ vode. Po njej je nižji količnik pri kisiku, $0{,}50$, zato nastane $2 \cdot 0{,}50 = 1{,}00\,\mathrm{mol}$ vode.« -/
theorem preveri_podvojitev (nH nO : ℝ) (h1 : nH / 2 = 0.30) (h2 : nO / 1 = 0.50) :
    (∀ a b c : ℝ, Ohranitev [(a, H2), (b, O2)] [(c, H2O)] → DoKonca nH nO a b → a = nH ∧ c = 2 * 0.30 ∧ c = 0.60) ∧
      ∀ a b c : ℝ, Ohranitev [(a, H2), (b, O2)] [(c, H2O)] → DoKonca (2 * nH) nO a b → b = nO ∧ c = 2 * 0.50 ∧ c = 1.00 := by
  have e1 : nH = 0.60 := by linarith
  have e2 : nO = 0.50 := by linarith
  subst e1 e2
  constructor <;> intro a b c h hk <;> obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h <;>
    obtain ⟨h3, h4, h5 | h5⟩ := hk <;> norm_num at * <;> (repeat' apply And.intro) <;> linarith

example := (preveri_podvojitev 0.60 0.50 (by norm_num) (by norm_num)).1 0.60 0.30 0.60 ((oh_voda _ _ _).2 (by norm_num))
  (by norm_num [DoKonca])
example := (preveri_podvojitev 0.60 0.50 (by norm_num) (by norm_num)).2 1 0.50 1 ((oh_voda _ _ _).2 (by norm_num))
  (by norm_num [DoKonca])

/-- Po podvojitvi je količnik vodika 0,60 > 0,50 in kisika zmanjka.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-kolicnik
besedilo: »Po podvojitvi je količnik vodika $0{,}60$, kar je več kot $0{,}50$ pri kisiku. Vodik ni več omejitveni, zdaj zmanjka kisika.« -/
theorem preveri_kolicnik (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hk : DoKonca (2 * 0.60) 0.50 a b) :
    (2 * 0.60 / 2 : ℝ) = 0.60 ∧ (0.50 : ℝ) < 0.60 ∧ a < 2 * 0.60 ∧ b = 0.50 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  obtain ⟨h3, h4, h5 | h5⟩ := hk <;> norm_num at * <;> constructor <;> linarith

example := preveri_kolicnik 1 0.50 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [DoKonca])

/-- Razmerje karbid : etin je 1 : 1, zato je za 0,50 mol etina potrebnega 0,50 mol karbida.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-karbid
besedilo: »Razmerje karbid : etin je $1 : 1$. Koeficient 2 pri vodi na to ne vpliva.« -/
theorem preveri_karbid (a b c d : ℝ) (h : Ohranitev [(a, CaC2), (b, H2O)] [(c, C2H2), (d, CaOH2)]) :
    a = c ∧ b = 2 * a ∧ (c = 0.50 → a = 0.50) := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_karbid a b c d).1 h
  exact ⟨by linarith, by linarith, fun hc => by linarith⟩

example := (preveri_karbid 0.50 1 0.50 0.50 ((oh_karbid _ _ _ _).2 (by norm_num))).2.2 rfl

/-- Napačni korak 3 da 25,6 g vzorca, manj od 32,05 g čistega karbida v njem.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-nemogoce
besedilo: »Vzorca bi bilo manj kot čistega karbida v njem, kar je nemogoče.« -/
theorem preveri_nemogoce : (0.50 * 64.10 : ℝ) = 32.05 ∧ Zao 1 (32.05 * 0.80) 25.6 ∧ (32.05 * 0.80 : ℝ) < 32.05 := by racun

/-- Pravilni korak 3: vzorec s čistostjo 0,80 in 32,05 g karbida ima maso 40,1 g.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-vzorec
besedilo: »Od čiste snovi k vzorcu deliš s čistostjo: $\frac{32{,}05}{0{,}80} \approx 40{,}1\,\mathrm{g}$.« -/
theorem preveri_vzorec (mv : ℝ) (h : 0.80 = 32.05 / mv) : mv = 32.05 / 0.80 ∧ Zao 1 mv 40.1 := by
  have h0 : mv ≠ 0 := by rintro rfl; norm_num at h
  have e : mv = 32.05 / 0.80 := by rw [h]; field_simp
  exact ⟨e, by rw [e]; racun⟩

example := preveri_vzorec (32.05 / 0.80) (by norm_num)

/-- Iz vodika v prebitku bi dobili izkoristek 45,3 %; količnika sta 0,500 in 0,992.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-iz-vodika
besedilo: »Teoretično maso si izračunal iz vodika, ki je v prebitku. Količnik kisika ($0{,}500$) je manjši od vodikovega ($0{,}992$).« -/
theorem preveri_iz_vodika : Zao 1 (izkoristek 16.2 (4.00 / 2.016 * 18.02)) 45.3 ∧ (16.0 / 32.00 / 1 : ℝ) = 0.500 ∧
    Zao 3 (4.00 / 2.016 / 2) 0.992 ∧ (0.500 : ℝ) < 0.992 := by racun

/-- Deljenje s skupno maso reaktantov 20,0 g da 81 %; del vodika ostane, zato vode nastane manj kot 20,0 g.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-skupna-masa
besedilo: »Dejansko maso si delil s skupno maso reaktantov ($20{,}0\,\mathrm{g}$). Vsa ta masa ne more postati voda, ker del vodika ostane v prebitku.« -/
theorem preveri_skupna_masa (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hk : DoKonca (4.00 / 2.016) (16.0 / 32.00) a b) :
    (4.00 + 16.0 : ℝ) = 20.0 ∧ izkoristek 16.2 20.0 = 81 ∧ a < 4.00 / 2.016 ∧ c * 18.02 < 20.0 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  obtain ⟨h3, h4, h5 | h5⟩ := hk <;> norm_num [izkoristek] at * <;> constructor <;> linarith

example := preveri_skupna_masa 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [DoKonca])

/-- 0,500 mol O₂ da 1,000 mol vode, 18,02 g; izkoristek 89,9 %.
trditev: KEM-TEK-SS/stehiometrija-z-omejitvenim-reaktantom-in-izkoristkom#preveri-izkoristek
besedilo: »Kisik je omejitveni: $0{,}500\,\mathrm{mol}$ $\mathrm{O_2}$ da $1{,}000\,\mathrm{mol}$ vode, to je $18{,}02\,\mathrm{g}$. Izkoristek: $\frac{16{,}2}{18{,}02} \cdot 100\,\% \approx 89{,}9\,\%$.« -/
theorem preveri_izkoristek (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hk : DoKonca (4.00 / 2.016) (16.0 / 32.00) a b) :
    b = 0.500 ∧ b = 16.0 / 32.00 ∧ c = 1.000 ∧ c * 18.02 = 18.02 ∧ Zao 1 (izkoristek 16.2 (c * 18.02)) 89.9 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  have e : c = 1 := by obtain ⟨h3, h4, h5 | h5⟩ := hk <;> norm_num at * <;> linarith
  subst e
  norm_num at h2
  refine ⟨?_, ?_, ?_, ?_, by racun⟩ <;> norm_num <;> linarith

example := preveri_izkoristek 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [DoKonca])

end Evklid.Lekcije.KEM_TEK_SS.StehiometrijaZOmejitvenimReaktantomInIzkoristkom
