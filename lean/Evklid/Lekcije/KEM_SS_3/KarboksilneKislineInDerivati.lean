/-
vir: content/lessons/KEM-SS-3/karboksilne-kisline-in-derivati.md
sha256: 39e2a2689fe14cfc7a8ac0dd00d092fe98b80a205125ca9195a2ddecd04c9987
Model: delec je preslikava elementov v število atomov (z nabojem `q`; R in R1 sta ostanka verige); enačba je urejena, če ohranja atome vsakega elementa in naboj, puščica ⇌ ali → in
pogoji nad njo niso del modela. Relativne atomske mase so iz lekcije (C 12,01, H 1,008, O 16,00). Mase so v g, množine v mol, molske mase v g/mol, cene v €; enote so izpuščene.
Znak ≈ in zaokroženi zapisi pomenita odstopanje, manjše od polovice zadnjega zapisanega mesta; verižni računi vzamejo vmesne vrednosti, kot jih zapiše lekcija. Oksidacijsko število
ogljika je vsota redov vezi do bolj elektronegativnih sosedov (O, N, Cl), zmanjšana za vezi do H.
Ni v Leanu: da reakcije potečejo in kako hitro, ravnotežje in njegov premik, poskus z izotopom ¹⁸O, vrelišča, vonj, topnost, vodikove vezi, bazičnost amida, vrstni red reaktivnosti,
poimenovanje, risbe, zgodba, simulacija in vprašanja. Pri amoniaku (vrstica 236) lekcija računa z zaokroženo množino 0,200 mol; brez vmesnega zaokroževanja je izid 3,40 g.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.KarboksilneKislineInDerivati

/-- Kemijski elementi lekcije (R, R1: ostanka verige) in naboj `q`. -/
inductive El | H | C | O | N | Na | S | Cl | Br | K | R | R1 | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Množina (mol) atomov elementa v danih množinah snovi. -/
noncomputable def mol (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa in naboj. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, mol L e = mol D e

/-- CH3COOH -/
def CH3COOH : Snov | .C => 2 | .H => 4 | .O => 2 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- CH3COO^- -/
def CH3COOm : Snov | .C => 2 | .H => 3 | .O => 2 | .q => -1 | _ => 0

/-- H3O^+ -/
def H3Op : Snov | .H => 3 | .O => 1 | .q => 1 | _ => 0

/-- NaOH -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0

/-- CH3COONa -/
def CH3COONa : Snov | .C => 2 | .H => 3 | .O => 2 | .Na => 1 | _ => 0

/-- C2H5OH -/
def C2H5OH : Snov | .C => 2 | .H => 6 | .O => 1 | _ => 0

/-- CH3COOC2H5 -/
def CH3COOC2H5 : Snov | .C => 4 | .H => 8 | .O => 2 | _ => 0

/-- OH -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- CH3COONH4 -/
def CH3COONH4 : Snov | .C => 2 | .H => 7 | .O => 2 | .N => 1 | _ => 0

/-- CH3CONH2 -/
def CH3CONH2 : Snov | .C => 2 | .H => 5 | .O => 1 | .N => 1 | _ => 0

/-- NH3 -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0

/-- SOCl2 -/
def SOCl2 : Snov | .S => 1 | .O => 1 | .Cl => 2 | _ => 0

/-- CH3COCl -/
def CH3COCl : Snov | .C => 2 | .H => 3 | .O => 1 | .Cl => 1 | _ => 0

/-- SO2 -/
def SO2 : Snov | .S => 1 | .O => 2 | _ => 0

/-- HCl -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0

/-- NH4Cl -/
def NH4Cl : Snov | .N => 1 | .H => 4 | .Cl => 1 | _ => 0

/-- (CH3CO)2O -/
def x_CH3CO_2O : Snov | .C => 4 | .H => 6 | .O => 3 | _ => 0

/-- NaCl -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0

/-- CH3CH2Br -/
def CH3CH2Br : Snov | .C => 2 | .H => 5 | .Br => 1 | _ => 0

/-- KCN -/
def KCN : Snov | .K => 1 | .C => 1 | .N => 1 | _ => 0

/-- CH3CH2CN -/
def CH3CH2CN : Snov | .C => 3 | .H => 5 | .N => 1 | _ => 0

/-- CH3CH2NH2 -/
def CH3CH2NH2 : Snov | .C => 2 | .H => 7 | .N => 1 | _ => 0

/-- NH4Br -/
def NH4Br : Snov | .N => 1 | .H => 4 | .Br => 1 | _ => 0

/-- KBr -/
def KBr : Snov | .K => 1 | .Br => 1 | _ => 0

/-- CH3CN -/
def CH3CN : Snov | .C => 2 | .H => 3 | .N => 1 | _ => 0

/-- H^+ -/
def sHp : Snov | .H => 1 | .q => 1 | _ => 0

/-- NH4^+ -/
def NH4p : Snov | .N => 1 | .H => 4 | .q => 1 | _ => 0

/-- RCOOH -/
def RCOOH : Snov | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- R'OH -/
def R1OH : Snov | .R1 => 1 | .O => 1 | .H => 1 | _ => 0

/-- RCOOR' -/
def RCOOR1 : Snov | .R => 1 | .C => 1 | .O => 2 | .R1 => 1 | _ => 0

/-- CH3CH2COOH -/
def CH3CH2COOH : Snov | .C => 3 | .H => 6 | .O => 2 | _ => 0

/-- CH3OH -/
def CH3OH : Snov | .C => 1 | .H => 4 | .O => 1 | _ => 0

/-- CH3CH2COOCH3 -/
def CH3CH2COOCH3 : Snov | .C => 4 | .H => 8 | .O => 2 | _ => 0

/-- C4H8O2 -/
def C4H8O2 : Snov | .C => 4 | .H => 8 | .O => 2 | _ => 0

/-- C3H7COOH -/
def C3H7COOH : Snov | .C => 4 | .H => 8 | .O => 2 | _ => 0

/-- C3H7COOC2H5 -/
def C3H7COOC2H5 : Snov | .C => 6 | .H => 12 | .O => 2 | _ => 0

/-- RCOONa -/
def RCOONa : Snov | .R => 1 | .C => 1 | .O => 2 | .Na => 1 | _ => 0

/-- RCONH2 -/
def RCONH2 : Snov | .R => 1 | .C => 1 | .O => 1 | .N => 1 | .H => 2 | _ => 0

/-- RCN -/
def RCN : Snov | .R => 1 | .C => 1 | .N => 1 | _ => 0

/-- RBr -/
def RBr : Snov | .R => 1 | .Br => 1 | _ => 0

/-- CH3CH2COOC2H5 -/
def CH3CH2COOC2H5 : Snov | .C => 5 | .H => 10 | .O => 2 | _ => 0

/-- C5H10O2 -/
def C5H10O2 : Snov | .C => 5 | .H => 10 | .O => 2 | _ => 0

/-- Relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ | .H => 1.008 | .C => 12.01 | .O => 16.00 | _ => 0

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := Ar .H * f .H + Ar .C * f .C + Ar .O * f .O

/-- Prispevek soseda k oksidacijskemu številu ogljika na eno vez. -/
def prispevek : El → ℤ | .O => 1 | .N => 1 | .Cl => 1 | .H => -1 | _ => 0

/-- Oksidacijsko število ogljika iz seznama (red vezi, sosed). -/
def oksStevilo (s : List (ℤ × El)) : ℤ := (s.map fun p => p.1 * prispevek p.2).sum

/-! ## Razlaga -/

/-- Ionizacija etanojske kisline ohranja atome in naboj.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#ionizacija
besedilo: »$$\mathrm{CH_3COOH + H_2O \rightleftharpoons CH_3COO^- + H_3O^+}$$« -/
theorem ionizacija : Urejena [(1, CH3COOH), (1, H2O)] [(1, CH3COOm), (1, H3Op)] := by
  (intro e; cases e <;> rfl)

/-- Nevtralizacija etanojske kisline z NaOH.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#nevtralizacija
besedilo: »$$\mathrm{CH_3COOH + NaOH \to CH_3COONa + H_2O}$$« -/
theorem nevtralizacija : Urejena [(1, CH3COOH), (1, NaOH)] [(1, CH3COONa), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Esterifikacija etanojske kisline z etanolom.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#esterifikacija
besedilo: »$$\mathrm{CH_3COOH + C_2H_5OH \rightleftharpoons CH_3COOC_2H_5 + H_2O}$$« -/
theorem esterifikacija : Urejena [(1, CH3COOH), (1, C2H5OH)] [(1, CH3COOC2H5), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Kislina brez OH in alkohol brez H dasta skupaj ester; OH in H pa vodo. Od kod je OH v vodi, bilanca atomov ne določi; to pokaže poskus z ¹⁸O.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#voda-iz-atomov
besedilo: »Kislina izgubi celo skupino $\mathrm{{-}OH}$, alkohol pa le vodikov atom« -/
theorem voda_iz_atomov : (∀ e, CH3COOC2H5 e = (CH3COOH e - OH e) + (C2H5OH e - sH e)) ∧ ∀ e, H2O e = OH e + sH e := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Hidroliza estra z NaOH.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#umiljenje
besedilo: »$$\mathrm{CH_3COOC_2H_5 + NaOH \to CH_3COONa + C_2H_5OH}$$« -/
theorem umiljenje : Urejena [(1, CH3COOC2H5), (1, NaOH)] [(1, CH3COONa), (1, C2H5OH)] := by
  (intro e; cases e <;> rfl)

/-- Segrevanje amonijevega etanoata.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#amid-iz-soli
besedilo: »$$\mathrm{CH_3COONH_4 \to CH_3CONH_2 + H_2O}$$« -/
theorem amid_iz_soli : Urejena [(1, CH3COONH4)] [(1, CH3CONH2), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Hidroliza etanamida z NaOH.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#amid-naoh
besedilo: »$\mathrm{CH_3CONH_2 + NaOH \to CH_3COONa + NH_3}$« -/
theorem amid_naoh : Urejena [(1, CH3CONH2), (1, NaOH)] [(1, CH3COONa), (1, NH3)] := by
  (intro e; cases e <;> rfl)

/-- Nastanek etanoil klorida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#klorid-nastanek
besedilo: »$$\begin{aligned} &\mathrm{CH_3COOH + SOCl_2} \\ &\rightarrow \mathrm{CH_3COCl + SO_2 + HCl} \end{aligned}$$« -/
theorem klorid_nastanek : Urejena [(1, CH3COOH), (1, SOCl2)] [(1, CH3COCl), (1, SO2), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Etanoil klorid z vodo da etanojsko kislino in HCl (urejenost enačbe).
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#klorid-voda
besedilo: »z vodo burno da kislino in $\mathrm{HCl}$« -/
theorem klorid_voda : Urejena [(1, CH3COCl), (1, H2O)] [(1, CH3COOH), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Etanoil klorid z etanolom.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#klorid-alkohol
besedilo: »$$\begin{aligned} &\mathrm{CH_3COCl + C_2H_5OH} \\ &\rightarrow \mathrm{CH_3COOC_2H_5 + HCl} \end{aligned}$$« -/
theorem klorid_alkohol : Urejena [(1, CH3COCl), (1, C2H5OH)] [(1, CH3COOC2H5), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Etanoil klorid z amoniakom; vsaka celoštevilska rešitev je večkratnik zapisane, zato gre druga molekula amoniaka za HCl.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#klorid-amoniak
besedilo: »$$\begin{aligned} &\mathrm{CH_3COCl + 2\,NH_3} \\ &\rightarrow \mathrm{CH_3CONH_2 + NH_4Cl} \end{aligned}$$« -/
theorem klorid_amoniak : Urejena [(1, CH3COCl), (2, NH3)] [(1, CH3CONH2), (1, NH4Cl)] ∧
    ∀ a b c d : ℤ, Urejena [(a, CH3COCl), (b, NH3)] [(c, CH3CONH2), (d, NH4Cl)] ↔ ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    have hCl := h .Cl
    have hN := h .N
    simp [skupaj, CH3COCl, NH3, CH3CONH2, NH4Cl] at hC hH hO hCl hN
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, CH3COCl, NH3, CH3CONH2, NH4Cl] <;> ring

/-- Druga molekula amoniaka in HCl dasta amonijev klorid; vsota s prvo stopnjo je celotna enačba.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#amoniak-veze-hcl
besedilo: »Druga molekula amoniaka veže nastali $\mathrm{HCl}$« -/
theorem amoniak_veze_hcl : Urejena [(1, CH3COCl), (1, NH3)] [(1, CH3CONH2), (1, HCl)] ∧
    Urejena [(1, NH3), (1, HCl)] [(1, NH4Cl)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Dve molekuli etanojske kisline brez ene vode imata sestavo anhidrida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#anhidrid
besedilo: »dve molekuli kisline, ki sta izgubili eno molekulo vode« -/
theorem anhidrid : Urejena [(2, CH3COOH)] [(1, x_CH3CO_2O), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Priprava etanojskega anhidrida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#anhidrid-priprava
besedilo: »$$\begin{aligned} &\mathrm{CH_3COCl + CH_3COONa} \\ &\rightarrow \mathrm{(CH_3CO)_2O + NaCl} \end{aligned}$$« -/
theorem anhidrid_priprava : Urejena [(1, CH3COCl), (1, CH3COONa)] [(1, x_CH3CO_2O), (1, NaCl)] := by
  (intro e; cases e <;> rfl)

/-- Ogljik v R–C≡N (trojna vez z N) in v R–COOH (dvojna vez z O, enojna z O) ima oksidacijsko število +3.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#nitril-oks
besedilo: »ker ima ogljik enako oksidacijsko število ($+3$) kot v skupini $\mathrm{{-}COOH}$« -/
theorem nitril_oks : oksStevilo [(1, .C), (3, .N)] = 3 ∧ oksStevilo [(1, .C), (2, .O), (1, .O)] = 3 := by decide

/-- Nitril iz halogenoalkana in kalijevega cianida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#nitril-kcn
besedilo: »$$\begin{aligned} &\mathrm{CH_3CH_2Br + KCN} \\ &\rightarrow \mathrm{CH_3CH_2CN + KBr} \end{aligned}$$« -/
theorem nitril_kcn : Urejena [(1, CH3CH2Br), (1, KCN)] [(1, CH3CH2CN), (1, KBr)] := by
  (intro e; cases e <;> rfl)

/-- Bromoetan ima dva ogljika, propannitril tri; razlika je ogljik cianida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#nitril-veriga
besedilo: »Iz bromoetana z dvema ogljikoma je torej nastal nitril s tremi.« -/
theorem nitril_veriga : CH3CH2Br .C = 2 ∧ CH3CH2CN .C = 3 ∧ CH3CH2CN .C = CH3CH2Br .C + KCN .C := by decide

/-- Kislinska hidroliza etannitrila.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#nitril-hidroliza
besedilo: »$$\begin{aligned} &\mathrm{CH_3CN + 2\,H_2O + H^+} \\ &\rightarrow \mathrm{CH_3COOH + NH_4^+} \end{aligned}$$« -/
theorem nitril_hidroliza : Urejena [(1, CH3CN), (2, H2O), (1, sHp)] [(1, CH3COOH), (1, NH4p)] := by
  (intro e; cases e <;> rfl)

/-! ## Rešeni primeri -/

/-- Esterifikacija za poljubna ostanka R in R1.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-splosno
besedilo: »$\mathrm{R{-}COOH + R'{-}OH \rightleftharpoons R{-}COO{-}R' + H_2O}$« -/
theorem p1_splosno : Urejena [(1, RCOOH), (1, R1OH)] [(1, RCOOR1), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Propanojska kislina in metanol dasta vodo in ester CH₃CH₂COOCH₃.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-ester
besedilo: »ester je $\mathrm{CH_3CH_2COOCH_3}$« -/
theorem p1_ester : Urejena [(1, CH3CH2COOH), (1, CH3OH)] [(1, CH3CH2COOCH3), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Ester ima štiri C, osem H in dva O.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-atomi
besedilo: »Preštejemo atome: $\mathrm{C_4H_8O_2}$.« -/
theorem p1_atomi : (∀ e, CH3CH2COOCH3 e = C4H8O2 e) ∧ CH3CH2COOCH3 .C = 4 ∧ CH3CH2COOCH3 .H = 8 ∧ CH3CH2COOCH3 .O = 2 :=
  ⟨by intro e; cases e <;> rfl, rfl, rfl, rfl⟩

/-- Molska masa C₄H₈O₂ iz relativnih atomskih mas.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-masa
besedilo: »$M = 4 \cdot 12{,}01 + 8 \cdot 1{,}008 + 2 \cdot 16{,}00 \approx 88{,}10\,\mathrm{g/mol}$.« -/
theorem p1_masa :
    M C4H8O2 = 4 * 12.01 + 8 * 1.008 + 2 * 16.00 ∧ |M C4H8O2 - 88.10| < 0.005 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C4H8O2]

/-- Ohranitev mase: M estra = M kisline + M alkohola − M vode (velja za vsako urejeno esterifikacijo), z zaokroženimi podatki 88,10.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-preverba
besedilo: »Preverba z ohranitvijo mase: $74{,}08 + 32{,}04 - 18{,}02 = 88{,}10$, se ujema.« -/
theorem p1_preverba : M CH3CH2COOCH3 = M CH3CH2COOH + M CH3OH - M H2O ∧ |M CH3CH2COOH - 74.08| < 0.005 ∧ |M CH3OH - 32.04| < 0.005 ∧ |M H2O - 18.02| < 0.005 ∧
    (74.08 + 32.04 - 18.02 : ℝ) = 88.10 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [M, Ar, abs_lt, CH3CH2COOCH3, CH3CH2COOH, CH3OH, H2O]

/-- Molska masa metil propanoata.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p1-odgovor
besedilo: »Odgovor: nastane metil propanoat $\mathrm{CH_3CH_2COOCH_3}$ z molsko maso $88{,}10\,\mathrm{g/mol}$.« -/
theorem p1_odgovor :
    |M CH3CH2COOCH3 - 88.10| < 0.005 := by
  norm_num [abs_lt, M, Ar, CH3CH2COOCH3]

/-- Iz m₀ = n·M, ene molekule estra na molekulo kisline in definicije izkoristka η = m/m_teor.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-formula
besedilo: »$n = \dfrac{m}{M}$, $\quad m_{\mathrm{teor}} = n \cdot M$, $\quad m = \eta \cdot m_{\mathrm{teor}}$« -/
theorem p2_formula (n m0 Mk Me mt m η : ℝ) (hM : Mk ≠ 0) (hn : m0 = n * Mk) (ht : mt / Me = n) (hMe : Me ≠ 0) (hmt : mt ≠ 0) (hη : η = m / mt) : n = m0 / Mk ∧ mt = n * Me ∧ m = η * mt := by
  refine ⟨by rw [hn]; field_simp, by rw [← ht]; field_simp, by rw [hη]; field_simp⟩

example := p2_formula 1 2 2 3 3 1 (1/3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množina 17,6 g butanojske kisline.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-mnozina
besedilo: »Množina kisline: $n = \dfrac{17{,}6\,\mathrm{g}}{88{,}10\,\mathrm{g/mol}} \approx 0{,}200\,\mathrm{mol}$.« -/
theorem p2_mnozina (n : ℝ) (h1 : n * 88.10 = 17.6) :
    n = 17.6 / 88.10 ∧ |n - 0.200| < 0.0005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (176/10)/(8810/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_mnozina (17.6/88.10) (by norm_num [abs_lt])

/-- Ohranitev atomov pri esterifikaciji butanojske kisline z etanolom: vse množine so enake.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-ena-na-ena
besedilo: »Ena molekula kisline da eno molekulo estra« -/
theorem p2_ena_na_ena (a b c d : ℝ) : Ohranitev [(a, C3H7COOH), (b, C2H5OH)] [(c, C3H7COOC2H5), (d, H2O)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [mol, C3H7COOH, C2H5OH, C3H7COOC2H5, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1, h2⟩ e
    cases e <;> simp [mol, C3H7COOH, C2H5OH, C3H7COOC2H5, H2O] <;> linarith

/-- Teoretična masa: zapisani zmnožek in zmnožek z nezaokroženo množino sta oba 23,2.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-teor
besedilo: »Teoretična masa: $m_{\mathrm{teor}} = 0{,}200 \cdot 116{,}16 \approx 23{,}2\,\mathrm{g}$.« -/
theorem p2_teor (n : ℝ) (h1 : n * 88.10 = 17.6) :
    |(0.200 * 116.16 : ℝ) - 23.2| < 0.05 ∧ |n * 116.16 - 23.2| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (176/10)/(8810/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_teor (17.6/88.10) (by norm_num [abs_lt])

/-- Dobljena masa pri izkoristku 0,70.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-dobljeno
besedilo: »$m = 0{,}70 \cdot 23{,}2 \approx 16{,}2\,\mathrm{g}$« -/
theorem p2_dobljeno (n : ℝ) (h1 : n * 88.10 = 17.6) :
    |(0.70 * 23.2 : ℝ) - 16.2| < 0.05 ∧ |0.70 * (n * 116.16) - 16.2| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (176/10)/(8810/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_dobljeno (17.6/88.10) (by norm_num [abs_lt])

/-- Masa etil butanoata iz podatkov naloge.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p2-odgovor
besedilo: »Odgovor: laboratorij dobi približno $16{,}2\,\mathrm{g}$ etil butanoata.« -/
theorem p2_odgovor (n m : ℝ) (h1 : n * 88.10 = 17.6) (h2 : m = 0.70 * (n * 116.16)) :
    |m - 16.2| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (176/10)/(8810/100) := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : m = (70/100) * (((176/10)/(8810/100)) * (11616/100)) := by linarith
  subst k2
  norm_num [abs_lt]

example := p2_odgovor (17.6/88.10) (0.70 * ((17.6/88.10) * 116.16)) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Obrnjeni zvezi: pri n_e = η·n_k je n_k = n_e/η, masa pa n_k·M_k.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-formula
besedilo: »$n_{\mathrm{k}} = \dfrac{n_{\mathrm{e}}}{\eta}$, $\quad m_{\mathrm{k}} = n_{\mathrm{k}} \cdot M_{\mathrm{k}}$« -/
theorem p3_formula (ne nk η mk Mk : ℝ) (hη : η ≠ 0) (hM : Mk ≠ 0) : (nk = ne / η ↔ ne = η * nk) ∧ (mk = nk * Mk ↔ nk = mk / Mk) := by
  constructor
  · rw [eq_div_iff hη, mul_comm, eq_comm]
  · rw [eq_div_iff hM, eq_comm]

example := p3_formula 1 1 1 1 1 one_ne_zero one_ne_zero

/-- Množina 1000 g etil etanoata.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-ester
besedilo: »Množina estra, ki ga hočemo: $n_{\mathrm{e}} = \dfrac{1000\,\mathrm{g}}{88{,}10\,\mathrm{g/mol}} \approx 11{,}35\,\mathrm{mol}$.« -/
theorem p3_ester (n : ℝ) (h1 : n * 88.10 = 1000) :
    n = 1000 / 88.10 ∧ |n - 11.35| < 0.005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 1000/(8810/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_ester (1000/88.10) (by norm_num [abs_lt])

/-- Kisline je treba več: iz 11,35 = 0,65·n sledi n = 17,46.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-kislina
besedilo: »Le $65\,\%$ kisline postane ester, zato je kisline treba *več*, delimo z izkoristkom: $n_{\mathrm{k}} = \dfrac{11{,}35}{0{,}65} \approx 17{,}46\,\mathrm{mol}$.« -/
theorem p3_kislina (n : ℝ) (h1 : 0.65 * n = 11.35) :
    n = 11.35 / 0.65 ∧ |n - 17.46| < 0.005 ∧ 11.35 < n := by
  try norm_num [abs_lt] at h1
  have k1 : n = (1135/100)/(65/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_kislina (11.35/0.65) (by norm_num [abs_lt])

/-- Masa kisline in zaokrožitev na 1,05 kg.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-masa
besedilo: »Masa kisline: $m_{\mathrm{k}} = 17{,}46 \cdot 60{,}05 \approx 1048\,\mathrm{g}$, kar je približno $1{,}05\,\mathrm{kg}$.« -/
theorem p3_masa :
    |(17.46 * 60.05 : ℝ) - 1048| < 0.5 ∧ |(17.46 * 60.05 / 1000 : ℝ) - 1.05| < 0.005 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Cena kisline.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-cena
besedilo: »Cena: $1{,}05 \cdot 4{,}80 = 5{,}04$ €.« -/
theorem p3_cena :
    (1.05 * 4.80 : ℝ) = 5.04 := by
  norm_num [abs_lt]

/-- Masa v kilogramih iz podatkov naloge brez vmesnega zaokroževanja in cena zaokrožene mase.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p3-odgovor
besedilo: »Odgovor: kupiti mora približno $1{,}05\,\mathrm{kg}$ ledocetne kisline, ki stane $5{,}04$ €.« -/
theorem p3_odgovor (n k : ℝ) (h1 : n * 88.10 = 1000) (h2 : 0.65 * k = n) :
    |k * 60.05 / 1000 - 1.05| < 0.005 ∧ (1.05 * 4.80 : ℝ) = 5.04 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 1000/(8810/100) := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : k = (1000/(8810/100))/(65/100) := by linarith
  subst k2
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_odgovor (1000/88.10) ((1000/88.10)/0.65) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Enačba je urejena s koeficienti 1; ohranitev atomov da enake množine vseh snovi.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p4-enacba
besedilo: »$\mathrm{CH_3CONH_2 + NaOH \to CH_3COONa + NH_3}$« -/
theorem p4_enacba (a b c d : ℝ) : Ohranitev [(a, CH3CONH2), (b, NaOH)] [(c, CH3COONa), (d, NH3)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    have hN := h .N
    have hNa := h .Na
    simp [mol, CH3CONH2, NaOH, CH3COONa, NH3] at hC hH hO hN hNa
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1, h2⟩ e
    cases e <;> simp [mol, CH3CONH2, NaOH, CH3COONa, NH3] <;> linarith

/-- Množina 11,8 g etanamida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p4-mnozina
besedilo: »Množina amida: $n = \dfrac{11{,}8\,\mathrm{g}}{59{,}07\,\mathrm{g/mol}} \approx 0{,}200\,\mathrm{mol}$.« -/
theorem p4_mnozina (n : ℝ) (h1 : n * 59.07 = 11.8) :
    n = 11.8 / 59.07 ∧ |n - 0.200| < 0.0005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (118/10)/(5907/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p4_mnozina (11.8/59.07) (by norm_num [abs_lt])

/-- Vsak amid ima en N, zato ohranitev dušika da množino amoniaka enako množini amida.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p4-amoniak
besedilo: »Iz enačbe: ena molekula amida da eno molekulo amoniaka, zato $n(\mathrm{NH_3}) = 0{,}200\,\mathrm{mol}$.« -/
theorem p4_amoniak (n b c d : ℝ) (hn : n = 0.200) (h : Ohranitev [(n, CH3CONH2), (b, NaOH)] [(c, CH3COONa), (d, NH3)]) : d = 0.200 := by
  have := h .N
  simp [mol, CH3CONH2, NaOH, CH3COONa, NH3] at this
  linarith

example := p4_amoniak 0.200 0.200 0.200 0.200 rfl (by intro e; cases e <;> norm_num [mol, CH3CONH2, NaOH, CH3COONa, NH3])

/-- Masa amoniaka iz zaokrožene množine 0,200 mol.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#p4-masa
besedilo: »$m = 0{,}200\,\mathrm{mol} \cdot 17{,}03\,\mathrm{g/mol} \approx 3{,}41\,\mathrm{g}$« -/
theorem p4_masa :
    |(0.200 * 17.03 : ℝ) - 3.41| < 0.005 := by
  norm_num [abs_lt]

/-! ## Pogoste napake in povzetek -/

/-- Pri izkoristku med 0 in 1 da množenje premalo, deljenje pa več kot n; pravo množino da deljenje.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#napaka-izkoristek
besedilo: »Pri obratnem vprašanju (koliko reaktanta kupiti) nekateri množino *pomnožijo* z izkoristkom in dobijo premalo. Ker se ne pretvori vse, mora biti reaktanta več: deli z $\eta$« -/
theorem napaka_izkoristek (n η : ℝ) (hn : 0 < n) (h0 : 0 < η) (h1 : η < 1) : n * η < n ∧ n < n / η ∧ η * (n / η) = n := by
  refine ⟨by nlinarith, by rw [lt_div_iff₀ h0]; nlinarith, by field_simp⟩

example := napaka_izkoristek 1 (1/2) (by norm_num) (by norm_num) (by norm_num)

/-- Splošna esterifikacija.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#povzetek-ester
besedilo: »$\mathrm{R{-}COOH + R'{-}OH \rightleftharpoons R{-}COO{-}R' + H_2O}$« -/
theorem povzetek_ester : Urejena [(1, RCOOH), (1, R1OH)] [(1, RCOOR1), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Hidroliza estra z NaOH za poljubna ostanka.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#povzetek-hidroliza
besedilo: »z $\mathrm{NaOH}$ poteče do konca (umiljenje): sol + alkohol« -/
theorem povzetek_hidroliza : Urejena [(1, RCOOR1), (1, NaOH)] [(1, RCOONa), (1, R1OH)] := by
  (intro e; cases e <;> rfl)

/-- Hidroliza amida z NaOH za poljuben ostanek.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#povzetek-amid
besedilo: »hidroliza z $\mathrm{NaOH}$ da sol in amoniak« -/
theorem povzetek_amid : Urejena [(1, RCONH2), (1, NaOH)] [(1, RCOONa), (1, NH3)] := by
  (intro e; cases e <;> rfl)

/-- Definicija η = m/m_teor je pri m_teor ≠ 0 enakovredna m = η·m_teor.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#povzetek-izkoristek
besedilo: »upoštevaj izkoristek: $m = \eta \cdot m_{\mathrm{teor}}$« -/
theorem povzetek_izkoristek (m mt η : ℝ) (h : mt ≠ 0) : η = m / mt ↔ m = η * mt := by rw [eq_div_iff h, eq_comm]

example := povzetek_izkoristek 1 1 1 one_ne_zero

/-- Nitril iz amida (odcep vode), iz halogenoalkana in KCN ter hidroliza v kislino, za poljuben ostanek.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#povzetek-nitril
besedilo: »Nitril $\mathrm{R{-}C{\equiv}N}$ (iz amida ali iz halogenoalkana in $\mathrm{KCN}$) se hidrolizira v kislino« -/
theorem povzetek_nitril : Urejena [(1, RCONH2)] [(1, RCN), (1, H2O)] ∧
    Urejena [(1, RBr), (1, KCN)] [(1, RCN), (1, KBr)] ∧
    Urejena [(1, RCN), (2, H2O), (1, sHp)] [(1, RCOOH), (1, NH4p)] := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-! ## Korak za korakom s številkami -/

/-- Enačba je urejena s koeficienti 1; ohranitev atomov da razmerje kislina : ester = 1 : 1.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#korak-razmerje
besedilo: »Zapiši enačbo in razmerje: $\mathrm{CH_3COOH + C_2H_5OH \rightleftharpoons CH_3COOC_2H_5 + H_2O}$, kislina : ester $= 1 : 1$.« -/
theorem korak_razmerje (a b c d : ℝ) : Ohranitev [(a, CH3COOH), (b, C2H5OH)] [(c, CH3COOC2H5), (d, H2O)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [mol, CH3COOH, C2H5OH, CH3COOC2H5, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1, h2⟩ e
    cases e <;> simp [mol, CH3COOH, C2H5OH, CH3COOC2H5, H2O] <;> linarith

/-- Množina 30 g etanojske kisline.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#korak-mnozina
besedilo: »Množina kisline: $n = \dfrac{30\,\mathrm{g}}{60{,}05\,\mathrm{g/mol}} \approx 0{,}500\,\mathrm{mol}$.« -/
theorem korak_mnozina (n : ℝ) (h1 : n * 60.05 = 30) :
    n = 30 / 60.05 ∧ |n - 0.500| < 0.0005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 30/(6005/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := korak_mnozina (30/60.05) (by norm_num [abs_lt])

/-- Teoretična masa estra.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#korak-teor
besedilo: »Teoretična masa estra: $m_{\mathrm{teor}} = 0{,}500 \cdot 88{,}10 = 44{,}05\,\mathrm{g}$.« -/
theorem korak_teor :
    (0.500 * 88.10 : ℝ) = 44.05 := by
  norm_num [abs_lt]

/-- Dobljena masa pri izkoristku 0,60, tudi brez vmesnega zaokroževanja 26,4.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#korak-dobljeno
besedilo: »Upoštevaj izkoristek: $m = 0{,}60 \cdot 44{,}05 = 26{,}43\,\mathrm{g}$, torej približno $26{,}4\,\mathrm{g}$.« -/
theorem korak_dobljeno (n : ℝ) (h1 : n * 60.05 = 30) :
    (0.60 * 44.05 : ℝ) = 26.43 ∧ |(26.43 : ℝ) - 26.4| < 0.05 ∧ |0.60 * (n * 88.10) - 26.4| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 30/(6005/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := korak_dobljeno (30/60.05) (by norm_num [abs_lt])

/-- Pri η < 1 in pozitivni teoretični masi je dobljena masa manjša.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#korak-smiselnost
besedilo: »Preveri smiselnost: dobljena masa je manjša od teoretične, ker je $\eta < 1$.« -/
theorem korak_smiselnost (η mt : ℝ) (hm : 0 < mt) (h : η < 1) : η * mt < mt := by nlinarith

example := korak_smiselnost 0.6 44.05 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Vsota mas kisline in alkohola brez odštete vode ni prava molska masa.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-120
besedilo: »To je vsota mas kisline in alkohola. Pozabil si, da se pri esterifikaciji odcepi molekula vode.« -/
theorem kviz_120 :
    (74.08 + 46.07 : ℝ) = 120.15 ∧ (120.15 : ℝ) - 18.02 = 102.13 ∧ (120.15 : ℝ) ≠ 102.13 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- 88,10 je masa C₄H₈O₂ (etil etanoat); etil propanoat ima 2 + 3 = 5 atomov C.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-stirje-c
besedilo: »To je molska masa estra s štirimi atomi C, na primer etil etanoata. Etil propanoat ima $2 + 3 = 5$ atomov C.« -/
theorem kviz_stirje_c : (∀ e, CH3COOC2H5 e = C4H8O2 e) ∧ |M C4H8O2 - 88.10| < 0.005 ∧ CH3CH2COOC2H5 .C = 2 + 3 ∧ (2 + 3 : ℤ) = 5 := by
  refine ⟨by intro e; cases e <;> rfl, by norm_num [M, Ar, abs_lt, C4H8O2], rfl, by norm_num⟩

/-- Molska masa etil propanoata z odštevanjem vode in iz formule C₅H₁₀O₂.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-etil-propanoat
besedilo: »$M = 74{,}08 + 46{,}07 - 18{,}02 = 102{,}13\,\mathrm{g/mol}$ (formula $\mathrm{C_5H_{10}O_2}$).« -/
theorem kviz_etil_propanoat : (74.08 + 46.07 - 18.02 : ℝ) = 102.13 ∧ (∀ e, CH3CH2COOC2H5 e = C5H10O2 e) ∧ M C5H10O2 = 102.13 := by
  refine ⟨by norm_num, by intro e; cases e <;> rfl, by norm_num [M, Ar, C5H10O2]⟩

/-- Razmerje mase estra in mase kisline je 0,88, ne 0,60.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-88
besedilo: »To je $\dfrac{5{,}3}{6{,}0}$: primerjal si maso estra z maso kisline« -/
theorem kviz_88 :
    |(5.3 / 6.0 : ℝ) - 0.88| < 0.005 ∧ (5.3 / 6.0 : ℝ) ≠ 0.60 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Obrnjeni ulomek je 1,66; ker dobljena masa ne preseže teoretične, je izkoristek največ 1.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-166
besedilo: »Deljenje je obrnjeno. Izkoristek ne more biti večji od $100\,\%$: dobljeno maso deliš s teoretično.« -/
theorem kviz_166 : |(8.81 / 5.3 : ℝ) - 1.66| < 0.005 ∧ ∀ m mt : ℝ, 0 < mt → m ≤ mt → m / mt ≤ 1 := by
  refine ⟨by norm_num [abs_lt], fun m mt h h' => by rwa [div_le_one h]⟩

example := kviz_166.2 1 2 (by norm_num) (by norm_num)

/-- Izkoristek iz mase kisline in dobljene mase estra; tudi brez vmesnega zaokroževanja 0,60.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-izkoristek
besedilo: »$n = \dfrac{6{,}0}{60{,}05} \approx 0{,}100\,\mathrm{mol}$, $m_{\mathrm{teor}} = 0{,}100 \cdot 88{,}10 = 8{,}81\,\mathrm{g}$, $\eta = \dfrac{5{,}3}{8{,}81} \approx 0{,}60$, torej $60\,\%$.« -/
theorem kviz_izkoristek (n : ℝ) (h1 : n * 60.05 = 6.0) :
    |n - 0.100| < 0.0005 ∧ (0.100 * 88.10 : ℝ) = 8.81 ∧ |(5.3 / 8.81 : ℝ) - 0.60| < 0.005 ∧ |5.3 / (n * 88.10) - 0.60| < 0.005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (60/10)/(6005/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_izkoristek (6.0/60.05) (by norm_num [abs_lt])

/-- Teoretična masa 3,70 g; pomnožena z 0,80 da 2,96 g.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-teor
besedilo: »To je teoretična masa pri $100\,\%$ izkoristku. Pomnoži jo še z $0{,}80$.« -/
theorem kviz_teor :
    |(0.0500 * 74.08 : ℝ) - 3.70| < 0.005 ∧ (0.80 * 3.70 : ℝ) = 2.96 ∧ (3.70 : ℝ) ≠ 2.96 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Teoretična masa, deljena z izkoristkom, da 4,63 g, več od teoretične mase.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-deljeno
besedilo: »Teoretično maso si delil z izkoristkom. Dejanska masa je manjša od teoretične, zato množiš z $0{,}80$.« -/
theorem kviz_deljeno :
    (0.0500 * 74.08 / 0.80 : ℝ) = 4.63 ∧ (2.96 : ℝ) < 0.0500 * 74.08 ∧ (0.0500 * 74.08 : ℝ) < 4.63 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masa metil etanoata pri izkoristku 0,80; tudi brez vmesnega zaokroževanja 2,96.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-metil
besedilo: »$n = \dfrac{3{,}0}{60{,}05}\,\mathrm{mol} \approx 0{,}0500\,\mathrm{mol}$, $m_\mathrm{teor} = 0{,}0500 \cdot 74{,}08\,\mathrm{g} \approx 3{,}70\,\mathrm{g}$, $m = 0{,}80 \cdot 3{,}70\,\mathrm{g} = 2{,}96\,\mathrm{g}$.« -/
theorem kviz_metil (n : ℝ) (h1 : n * 60.05 = 3.0) :
    |n - 0.0500| < 0.00005 ∧ |(0.0500 * 74.08 : ℝ) - 3.70| < 0.005 ∧ (0.80 * 3.70 : ℝ) = 2.96 ∧ |0.80 * (n * 74.08) - 2.96| < 0.005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (30/10)/(6005/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_metil (3.0/60.05) (by norm_num [abs_lt])

/-- 0,1 L je 100 mL.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-litri
besedilo: »To je prostornina v litrih. Pretvori jo v mililitre.« -/
theorem kviz_litri :
    (0.1 * 1000 : ℝ) = 100 := by
  norm_num [abs_lt]

/-- Prostornina raztopine NaOH: množina kisline je enaka množini baze c·V.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-nevtralizacija
besedilo: »$n = \dfrac{0{,}60\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0{,}010\,\mathrm{mol}$, razmerje $1 : 1$, $V = \dfrac{0{,}010\,\mathrm{mol}}{0{,}10\,\mathrm{mol/L}} = 0{,}10\,\mathrm{L} = 100\,\mathrm{mL}$.« -/
theorem kviz_nevtralizacija (n V : ℝ) (h1 : n * 60 = 0.60) (h2 : 0.10 * V = n) :
    n = 0.010 ∧ V = 0.010 / 0.10 ∧ V = 0.10 ∧ V * 1000 = 100 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (60/100)/60 := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : V = ((60/100)/60)/(10/100) := by linarith
  subst k2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_nevtralizacija (0.60/60) ((0.60/60)/0.10) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Celotna enačba in vezava HCl na amoniak.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-klorid-amid
besedilo: »Druga molekula amoniaka veže nastali $\mathrm{HCl}$ v $\mathrm{NH_4Cl}$« -/
theorem kviz_klorid_amid : Urejena [(1, CH3COCl), (2, NH3)] [(1, CH3CONH2), (1, NH4Cl)] ∧
    Urejena [(1, NH3), (1, HCl)] [(1, NH4Cl)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Pri kloridu in etanolu nastane ob estru HCl.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-klorid-ester
besedilo: »Klorid z alkoholom da ester in $\mathrm{HCl}$, ne vode« -/
theorem kviz_klorid_ester : Urejena [(1, CH3COCl), (1, C2H5OH)] [(1, CH3COOC2H5), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Etanojska kislina ima dva ogljika, propanojska tri.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-dva-c
besedilo: »etanojska kislina z dvema ogljikoma. Propanojska kislina jih ima tri« -/
theorem kviz_dva_c : CH3COOH .C = 2 ∧ CH3CH2COOH .C = 3 := by decide

/-- Bromoetan z amoniakom da etanamin, ki ima dva ogljika kot bromoetan; prava pot čez propannitril (KCN, nato hidroliza) da propanojsko kislino.
trditev: KEM-SS-3/karboksilne-kisline-in-derivati#kviz-kcn
besedilo: »Amoniak z bromoetanom da amin, ne amida. Veriga ostane dvoogljična.« -/
theorem kviz_kcn : Urejena [(1, CH3CH2Br), (2, NH3)] [(1, CH3CH2NH2), (1, NH4Br)] ∧ CH3CH2NH2 .C = 2 ∧ CH3CH2Br .C = 2 ∧
    Urejena [(1, CH3CH2Br), (1, KCN)] [(1, CH3CH2CN), (1, KBr)] ∧
    Urejena [(1, CH3CH2CN), (2, H2O), (1, sHp)] [(1, CH3CH2COOH), (1, NH4p)] := by
  refine ⟨?_, rfl, rfl, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

end Evklid.Lekcije.KEM_SS_3.KarboksilneKislineInDerivati
