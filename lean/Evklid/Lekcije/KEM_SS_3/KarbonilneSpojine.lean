/-
vir: content/lessons/KEM-SS-3/karbonilne-spojine.md
sha256: b9dfed1b14a486dbd162315859fd5068bb3892e4b8a17a1d196aad95bd12f198
Model: delec ali skupina je preslikava elementov v število atomov (z nabojem `q`; R in R1 sta ostanka verige, Nu poljuben nukleofil, [O] atom kisika iz oksidanta); enačba je urejena, če
ohranja atome in naboj, pogoji nad njo niso del modela. Nasičena alkilna skupina s k ogljiki je CₖH₂ₖ₊₁. Mase so v g, množine v mol, molske mase (podatki lekcije) v g/mol; enote so izpuščene.
Ni v Leanu: da reakcije potečejo, preskusa (barve, oborina, ogledalo), vrelišča, medmolekulske sile, topnost, polarnost in reaktivnost, definicije aldehida in ketona, poimenovanje,
sklepanje o epruveti (primer 3, razen formule Y), oblika molekul, na kateri atom se skupina veže in preureditev enola (dokazano je
le, da enačba ohranja atome), risbe, prispodoba, simulacija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.KarbonilneSpojine

/-- Kemijski elementi lekcije (R, R1: ostanka verige) in naboj `q`. -/
inductive El | H | C | O | N | R | Ca | R1 | Na | S | Nu | Cu | q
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

/-- CH3CH2CHO -/
def CH3CH2CHO : Snov | .C => 3 | .H => 6 | .O => 1 | _ => 0

/-- C3H6O -/
def C3H6O : Snov | .C => 3 | .H => 6 | .O => 1 | _ => 0

/-- CH3COCH3 -/
def CH3COCH3 : Snov | .C => 3 | .H => 6 | .O => 1 | _ => 0

/-- CHO -/
def CHO : Snov | .C => 1 | .H => 1 | .O => 1 | _ => 0

/-- CO -/
def CO : Snov | .C => 1 | .O => 1 | _ => 0

/-- HCCH -/
def HCCH : Snov | .H => 2 | .C => 2 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- CH3CHO -/
def CH3CHO : Snov | .C => 2 | .H => 4 | .O => 1 | _ => 0

/-- (RCOO)2Ca -/
def x_RCOO_2Ca : Snov | .R => 2 | .C => 2 | .O => 4 | .Ca => 1 | _ => 0

/-- R2CO -/
def R2CO : Snov | .R => 2 | .C => 1 | .O => 1 | _ => 0

/-- CaCO3 -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0

/-- (CH3COO)2Ca -/
def x_CH3COO_2Ca : Snov | .C => 4 | .H => 6 | .O => 4 | .Ca => 1 | _ => 0

/-- RCHO -/
def RCHO : Snov | .R => 1 | .C => 1 | .H => 1 | .O => 1 | _ => 0

/-- H2 -/
def H2 : Snov | .H => 2 | _ => 0

/-- RCH2OH -/
def RCH2OH : Snov | .R => 1 | .C => 1 | .H => 3 | .O => 1 | _ => 0

/-- RCOR' -/
def RCOR1 : Snov | .R => 1 | .C => 1 | .O => 1 | .R1 => 1 | _ => 0

/-- RCH(OH)R' -/
def RCH_OH_R1 : Snov | .R => 1 | .C => 1 | .H => 2 | .O => 1 | .R1 => 1 | _ => 0

/-- CH3CH(OH)CH3 -/
def CH3CH_OH_CH3 : Snov | .C => 3 | .H => 8 | .O => 1 | _ => 0

/-- HCN -/
def HCN : Snov | .H => 1 | .C => 1 | .N => 1 | _ => 0

/-- RCH(OH)CN -/
def RCH_OH_CN : Snov | .R => 1 | .C => 2 | .H => 2 | .O => 1 | .N => 1 | _ => 0

/-- NaHSO3 -/
def NaHSO3 : Snov | .Na => 1 | .H => 1 | .S => 1 | .O => 3 | _ => 0

/-- RCH(OH)SO3Na -/
def RCH_OH_SO3Na : Snov | .R => 1 | .C => 1 | .H => 2 | .O => 4 | .S => 1 | .Na => 1 | _ => 0

/-- H2NR -/
def H2NR : Snov | .H => 2 | .N => 1 | .R => 1 | _ => 0

/-- CNR -/
def CNR : Snov | .C => 1 | .N => 1 | .R => 1 | _ => 0

/-- CH3CH2CH2CHO -/
def CH3CH2CH2CHO : Snov | .C => 4 | .H => 8 | .O => 1 | _ => 0

/-- C4H10 -/
def C4H10 : Snov | .C => 4 | .H => 10 | _ => 0

/-- CH3CH2COCH2CH3 -/
def CH3CH2COCH2CH3 : Snov | .C => 5 | .H => 10 | .O => 1 | _ => 0

/-- CH3CH2OH -/
def CH3CH2OH : Snov | .C => 2 | .H => 6 | .O => 1 | _ => 0

/-- O -/
def sO : Snov | .O => 1 | _ => 0

/-- C2H5OH -/
def C2H5OH : Snov | .C => 2 | .H => 6 | .O => 1 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- CH3COCH2CH3 -/
def CH3COCH2CH3 : Snov | .C => 4 | .H => 8 | .O => 1 | _ => 0

/-- C4H8O -/
def C4H8O : Snov | .C => 4 | .H => 8 | .O => 1 | _ => 0

/-- C4H10O -/
def C4H10O : Snov | .C => 4 | .H => 10 | .O => 1 | _ => 0

/-- HNu -/
def HNu : Snov | .H => 1 | .Nu => 1 | _ => 0

/-- C(OH)Nu -/
def C_OH_Nu : Snov | .C => 1 | .O => 1 | .H => 1 | .Nu => 1 | _ => 0

/-- C4H7NO -/
def C4H7NO : Snov | .C => 4 | .H => 7 | .N => 1 | .O => 1 | _ => 0

/-- N2H4 -/
def N2H4 : Snov | .N => 2 | .H => 4 | _ => 0

/-- C3H10N2O -/
def C3H10N2O : Snov | .C => 3 | .H => 10 | .N => 2 | .O => 1 | _ => 0

/-- C3H8N2 -/
def C3H8N2 : Snov | .C => 3 | .H => 8 | .N => 2 | _ => 0

/-- (CH3)2C(OH)CN -/
def x_CH3_2C_OH_CN : Snov | .C => 4 | .H => 7 | .O => 1 | .N => 1 | _ => 0

/-- (CH3)2CNNH2 -/
def x_CH3_2CNNH2 : Snov | .C => 3 | .H => 8 | .N => 2 | _ => 0

/-- Cu^2+ -/
def Cu_2p : Snov | .Cu => 1 | .q => 2 | _ => 0

/-- OH^- -/
def OHm : Snov | .O => 1 | .H => 1 | .q => -1 | _ => 0

/-- RCOO^- -/
def RCOOm : Snov | .R => 1 | .C => 1 | .O => 2 | .q => -1 | _ => 0

/-- Cu2O -/
def Cu2O : Snov | .Cu => 2 | .O => 1 | _ => 0

/-- CH3OH -/
def CH3OH : Snov | .C => 1 | .H => 4 | .O => 1 | _ => 0

/-- HCHO -/
def HCHO : Snov | .H => 2 | .C => 1 | .O => 1 | _ => 0

/-- CH3CCCH3 -/
def CH3CCCH3 : Snov | .C => 4 | .H => 6 | _ => 0

/-- CH3CHCH2 -/
def CH3CHCH2 : Snov | .C => 3 | .H => 6 | _ => 0

/-- CH3CCH -/
def CH3CCH : Snov | .C => 3 | .H => 4 | _ => 0

/-- H2NNH2 -/
def H2NNH2 : Snov | .H => 4 | .N => 2 | _ => 0

/-- CH3CH(OH)NHNH2 -/
def CH3CH_OH_NHNH2 : Snov | .C => 2 | .H => 8 | .O => 1 | .N => 2 | _ => 0

/-- CH3CHNNH2 -/
def CH3CHNNH2 : Snov | .C => 2 | .H => 6 | .N => 2 | _ => 0

/-- Nasičena alkilna skupina s k ogljiki. -/
def alkil (k : ℤ) : Snov | .C => k | .H => 2 * k + 1 | _ => 0

/-- Formula CₙH₂ₙO. -/
def karb (n : ℤ) : Snov | .C => n | .H => 2 * n | .O => 1 | _ => 0

/-! ## Razlaga -/

/-- Propanal CH₃CH₂CHO in propanon CH₃COCH₃ imata obe sestavo C₃H₆O.
trditev: KEM-SS-3/karbonilne-spojine#izomera
besedilo: »Obe molekuli imata formulo $\mathrm{C_3H_6O}$. Sta **funkcionalna izomera**: imata enako formulo« -/
theorem izomera : (∀ e, CH3CH2CHO e = C3H6O e) ∧ ∀ e, CH3COCH3 e = C3H6O e := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Aldehid iz alkila s k ogljiki in skupine CHO ter keton iz dveh alkilov in skupine CO imata sestavo CₙH₂ₙO.
trditev: KEM-SS-3/karbonilne-spojine#splosna-formula
besedilo: »Splošna formula nasičenih aldehidov in ketonov brez obročev je $\mathrm{C}_n\mathrm{H}_{2n}\mathrm{O}$« -/
theorem splosna_formula : (∀ k e, alkil k e + CHO e = karb (k + 1) e) ∧ ∀ k l e, alkil k e + CO e + alkil l e = karb (k + l + 1) e := by
  refine ⟨fun k e => ?_, fun k l e => ?_⟩ <;> cases e <;> simp [alkil, karb, CHO, CO] <;> omega

/-- Oba soseda sta ogljika (k, l ≥ 1), zato ima keton vsaj tri C; propanon jih ima natanko tri.
trditev: KEM-SS-3/karbonilne-spojine#najmanjsi-keton
besedilo: »Karbonilni ogljik potrebuje dva soseda C, zato ima najmanjši keton tri atome C« -/
theorem najmanjsi_keton : (∀ k l : ℤ, 1 ≤ k → 1 ≤ l → 3 ≤ alkil k .C + CO .C + alkil l .C) ∧ CH3COCH3 .C = 3 := by
  refine ⟨fun k l hk hl => ?_, rfl⟩
  simp only [alkil, CO]; omega

example := najmanjsi_keton.1 1 1 le_rfl le_rfl

/-- Hidratacija etina v etanal.
trditev: KEM-SS-3/karbonilne-spojine#hidratacija
besedilo: »$$\mathrm{HC{\equiv}CH + H_2O \rightarrow CH_3CHO}$$« -/
theorem hidratacija : Urejena [(1, HCCH), (1, H2O)] [(1, CH3CHO)] := by
  (intro e; cases e <;> rfl)

/-- Razpad kalcijeve soli kisline v keton.
trditev: KEM-SS-3/karbonilne-spojine#kalcijeva-sol
besedilo: »$$\mathrm{(RCOO)_2Ca \rightarrow R_2CO + CaCO_3}$$« -/
theorem kalcijeva_sol : Urejena [(1, x_RCOO_2Ca)] [(1, R2CO), (1, CaCO3)] := by
  (intro e; cases e <;> rfl)

/-- Isti razpad pri R = CH₃ da propanon.
trditev: KEM-SS-3/karbonilne-spojine#kalcijev-etanoat
besedilo: »iz kalcijevega etanoata ($\mathrm{R = CH_3}$) nekoč pridobivali aceton (propanon)« -/
theorem kalcijev_etanoat : Urejena [(1, x_CH3COO_2Ca)] [(1, CH3COCH3), (1, CaCO3)] := by
  (intro e; cases e <;> rfl)

/-- Adicija vodika na C=O: iz aldehida nastane RCH₂OH, iz ketona RCH(OH)R1.
trditev: KEM-SS-3/karbonilne-spojine#redukcija
besedilo: »Vodik se veže na obe strani dvojne vezi C=O in nastane alkohol: iz aldehida primarni, iz ketona sekundarni« -/
theorem redukcija : Urejena [(1, RCHO), (1, H2)] [(1, RCH2OH)] ∧
    Urejena [(1, RCOR1), (1, H2)] [(1, RCH_OH_R1)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Propanon in vodik dasta propan-2-ol.
trditev: KEM-SS-3/karbonilne-spojine#redukcija-propanona
besedilo: »Propan-2-ol. Kisik ostane na srednjem ogljiku in postane skupina –OH« -/
theorem redukcija_propanona : Urejena [(1, CH3COCH3), (1, H2)] [(1, CH3CH_OH_CH3)] := by
  (intro e; cases e <;> rfl)

/-- Adicija HCN na aldehid.
trditev: KEM-SS-3/karbonilne-spojine#hcn
besedilo: »$$\mathrm{RCHO + HCN \rightarrow RCH(OH)CN}$$« -/
theorem hcn : Urejena [(1, RCHO), (1, HCN)] [(1, RCH_OH_CN)] := by
  (intro e; cases e <;> rfl)

/-- Hidroksinitril ima en ogljik več kot aldehid (poleg ostanka R).
trditev: KEM-SS-3/karbonilne-spojine#hcn-veriga
besedilo: »Veriga se podaljša za en atom C« -/
theorem hcn_veriga : RCH_OH_CN .C = RCHO .C + 1 := by decide

/-- Aldehid in NaHSO₃ dasta adukt RCH(OH)SO₃Na.
trditev: KEM-SS-3/karbonilne-spojine#hidrogensulfit
besedilo: »Skupina $\mathrm{SO_3^-}$ se veže na ogljik, na kisik pa vodik« -/
theorem hidrogensulfit : Urejena [(1, RCHO), (1, NaHSO3)] [(1, RCH_OH_SO3Na)] := by
  (intro e; cases e <;> rfl)

/-- Adicija amina z odcepom vode (zapisane so le skupine, ki se spremenijo).
trditev: KEM-SS-3/karbonilne-spojine#imin
besedilo: »$$\mathrm{C{=}O + H_2N{-}R \rightarrow C{=}N{-}R + H_2O}$$« -/
theorem imin : Urejena [(1, CO), (1, H2NR)] [(1, CNR), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-! ## Rešeni primeri -/

/-- Spojina A ima štiri ogljike, kot butan.
trditev: KEM-SS-3/karbonilne-spojine#p1-butanal
besedilo: »A ima $4$ atome C« -/
theorem p1_butanal : CH3CH2CH2CHO .C = 4 ∧ C4H10 .C = 4 := by decide

/-- Spojina B ima pet ogljikov; ogljik s številko 3 ima v verigi petih z drugega konca spet številko 3.
trditev: KEM-SS-3/karbonilne-spojine#p1-pentanon
besedilo: »B ima $5$ atomov C, alkan je pentan. Skupina C=O je na tretjem ogljiku z obeh strani« -/
theorem p1_pentanon : CH3CH2COCH2CH3 .C = 5 ∧ (5 + 1 - 3 : ℤ) = 3 := by decide

/-- Oksidacija etanola z atomom kisika.
trditev: KEM-SS-3/karbonilne-spojine#p2-enacba
besedilo: »$\mathrm{CH_3CH_2OH + [O] \rightarrow CH_3CHO + H_2O}$« -/
theorem p2_enacba : Urejena [(1, CH3CH2OH), (1, sO)] [(1, CH3CHO), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Množina iz mase in obratno (M ≠ 0).
trditev: KEM-SS-3/karbonilne-spojine#p2-formula
besedilo: »$n = \dfrac{m}{M}$, $m = n \cdot M$« -/
theorem p2_formula (n m M : ℝ) (h : M ≠ 0) : n = m / M ↔ m = n * M := by rw [eq_div_iff h, eq_comm]

example := p2_formula 1 1 1 one_ne_zero

/-- Ohranitev atomov: množina etanala je enaka množini etanola.
trditev: KEM-SS-3/karbonilne-spojine#p2-razmerje
besedilo: »Iz enačbe: $1$ mol etanola da $1$ mol etanala, zato $n(\mathrm{CH_3CHO}) = n(\mathrm{C_2H_5OH})$« -/
theorem p2_razmerje (a b c d : ℝ) : Ohranitev [(a, C2H5OH), (b, sO)] [(c, CH3CHO), (d, H2O)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [mol, C2H5OH, sO, CH3CHO, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1, h2⟩ e
    cases e <;> simp [mol, C2H5OH, sO, CH3CHO, H2O] <;> linarith

/-- Množina 9,2 g etanola.
trditev: KEM-SS-3/karbonilne-spojine#p2-mnozina
besedilo: »$n(\mathrm{C_2H_5OH}) = \dfrac{9{,}2\,\mathrm{g}}{46\,\mathrm{g/mol}} = 0{,}2\,\mathrm{mol}$.« -/
theorem p2_mnozina (n : ℝ) (h1 : n * 46 = 9.2) :
    n = 9.2 / 46 ∧ n = 0.2 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (92/10)/46 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_mnozina (9.2/46) (by norm_num [abs_lt])

/-- Masa etanala iz množine etanola.
trditev: KEM-SS-3/karbonilne-spojine#p2-masa
besedilo: »$m(\mathrm{CH_3CHO}) = 0{,}2\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 8{,}8\,\mathrm{g}$.« -/
theorem p2_masa (n : ℝ) (h1 : n * 46 = 9.2) :
    n * 44 = 0.2 * 44 ∧ n * 44 = 8.8 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (92/10)/46 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_masa (9.2/46) (by norm_num [abs_lt])

/-- Etanol ima dva vodika več kot etanal, C in O je enako; molska masa je zato manjša (46 > 44).
trditev: KEM-SS-3/karbonilne-spojine#p2-dva-vodika
besedilo: »Masa je manjša, ker molekula pri oksidaciji izgubi dva atoma vodika.« -/
theorem p2_dva_vodika : (∀ e, CH3CH2OH e = CH3CHO e + 2 * sH e) ∧ (44 : ℝ) = 46 - 2 ∧ (44 : ℝ) < 46 := by
  refine ⟨by intro e; cases e <;> rfl, by norm_num, by norm_num⟩

/-- Masa etanala iz podatkov naloge.
trditev: KEM-SS-3/karbonilne-spojine#p2-odgovor
besedilo: »Odgovor: nastalo bi $8{,}8\,\mathrm{g}$ etanala.« -/
theorem p2_odgovor (n m : ℝ) (h1 : n * 46 = 9.2) (h2 : m = n * 44) :
    m = 8.8 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (92/10)/46 := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : m = ((92/10)/46) * 44 := by linarith
  subst k2
  norm_num [abs_lt]

example := p2_odgovor (9.2/46) ((9.2/46) * 44) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Butanon ima sestavo C₄H₈O, dva H manj kot C₄H₁₀O.
trditev: KEM-SS-3/karbonilne-spojine#p3-butanon
besedilo: »Y je butanon, $\mathrm{CH_3COCH_2CH_3}$, s formulo $\mathrm{C_4H_8O}$: pri oksidaciji odideta dva atoma H« -/
theorem p3_butanon : (∀ e, CH3COCH2CH3 e = C4H8O e) ∧ ∀ e, C4H8O e = C4H10O e - 2 * sH e := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Splošna nukleofilna adicija HNu na skupino C=O.
trditev: KEM-SS-3/karbonilne-spojine#p4-adicija
besedilo: »Nukleofilna adicija: $\mathrm{C{=}O + H{-}Nu \rightarrow C(OH){-}Nu}$« -/
theorem p4_adicija : Urejena [(1, CO), (1, HNu)] [(1, C_OH_Nu)] := by
  (intro e; cases e <;> rfl)

/-- Splošna adicija z eliminacijo.
trditev: KEM-SS-3/karbonilne-spojine#p4-eliminacija
besedilo: »$$\mathrm{C{=}O + H_2NR \rightarrow C{=}NR + H_2O}$$« -/
theorem p4_eliminacija : Urejena [(1, CO), (1, H2NR)] [(1, CNR), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Propanon in HCN dasta C₄H₇NO.
trditev: KEM-SS-3/karbonilne-spojine#p4-a
besedilo: »Atome seštejemo: propanon $\mathrm{C_3H_6O}$ in HCN dasta $\mathrm{C_4H_7NO}$« -/
theorem p4_a : Urejena [(1, C3H6O), (1, HCN)] [(1, C4H7NO)] := by
  (intro e; cases e <;> rfl)

/-- Vmesni produkt adicije in odcep vode.
trditev: KEM-SS-3/karbonilne-spojine#p4-b
besedilo: »$\mathrm{C_3H_6O}$ in $\mathrm{N_2H_4}$ dasta $\mathrm{C_3H_{10}N_2O}$, brez molekule vode ostane $\mathrm{C_3H_8N_2}$.« -/
theorem p4_b : Urejena [(1, C3H6O), (1, N2H4)] [(1, C3H10N2O)] ∧
    Urejena [(1, C3H10N2O)] [(1, C3H8N2), (1, H2O)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Strukturni formuli imata zapisani molekulski formuli; pri (b) nastane še voda.
trditev: KEM-SS-3/karbonilne-spojine#p4-odgovor
besedilo: »Odgovor: (a) $\mathrm{(CH_3)_2C(OH)CN}$, $\mathrm{C_4H_7NO}$; (b) hidrazon $\mathrm{(CH_3)_2C{=}N{-}NH_2}$, $\mathrm{C_3H_8N_2}$, in voda.« -/
theorem p4_odgovor : (∀ e, x_CH3_2C_OH_CN e = C4H7NO e) ∧ (∀ e, x_CH3_2CNNH2 e = C3H8N2 e) ∧ Urejena [(1, C3H6O), (1, N2H4)] [(1, x_CH3_2CNNH2), (1, H2O)] := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-! ## Povzetek in bolj natančno -/

/-- Aldehid s k in keton z i in j ogljiki v alkilih imata sestavo CₙH₂ₙO; pri istem skupnem številu ogljikov je formula ista.
trditev: KEM-SS-3/karbonilne-spojine#povzetek-formula
besedilo: »Nasičeni aldehidi in ketoni brez obročev imajo formulo $\mathrm{C}_n\mathrm{H}_{2n}\mathrm{O}$« -/
theorem povzetek_formula (k i j : ℤ) (h : k = i + j) : (∀ e, alkil k e + CHO e = karb (k + 1) e) ∧ ∀ e, alkil i e + CO e + alkil j e = karb (k + 1) e := by
  subst h
  refine ⟨fun e => ?_, fun e => ?_⟩ <;> cases e <;> simp [alkil, karb, CHO, CO] <;> omega

example := povzetek_formula 2 1 1 rfl

/-- Fehlingov preskus: enačba ohranja atome in naboj, vsaka celoštevilska rešitev je večkratnik zapisane.
trditev: KEM-SS-3/karbonilne-spojine#fehling
besedilo: »$$\mathrm{RCHO + 2\,Cu^{2+} + 5\,OH^- \rightarrow RCOO^- + Cu_2O + 3\,H_2O}$$« -/
theorem fehling : Urejena [(1, RCHO), (2, Cu_2p), (5, OHm)] [(1, RCOOm), (1, Cu2O), (3, H2O)] ∧
    ∀ a b c d e' f' : ℤ, Urejena [(a, RCHO), (b, Cu_2p), (c, OHm)] [(d, RCOOm), (e', Cu2O), (f', H2O)] ↔ ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 5 * k ∧ d = 1 * k ∧ e' = 1 * k ∧ f' = 3 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e' f' => ⟨fun h => ?_, ?_⟩⟩
  · have hR := h .R
    have hC := h .C
    have hH := h .H
    have hO := h .O
    have hCu := h .Cu
    have hq := h .q
    simp [skupaj, RCHO, Cu_2p, OHm, RCOOm, Cu2O, H2O] at hR hC hH hO hCu hq
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, RCHO, Cu_2p, OHm, RCOOm, Cu2O, H2O] <;> ring

/-- Ion Cu²⁺ ima naboj +2; v nevtralnem Cu₂O s kisikom −2 ima vsak od dveh bakrov x = +1.
trditev: KEM-SS-3/karbonilne-spojine#baker
besedilo: »Baker se reducira iz $+2$ na $+1$« -/
theorem baker : Cu_2p .q = 2 ∧ ∀ x : ℤ, Cu2O .Cu * x + Cu2O .O * (-2) = Cu2O .q ↔ x = 1 := by
  refine ⟨rfl, fun x => ?_⟩
  simp only [Cu2O]; omega

/-! ## Preveri se -/

/-- Propan-2-ol brez dveh H je propanon.
trditev: KEM-SS-3/karbonilne-spojine#kviz-dva-h
besedilo: »molekula pri oksidaciji izgubi dva atoma H« -/
theorem kviz_dva_h : Urejena [(1, CH3CH_OH_CH3)] [(1, CH3COCH3), (2, sH)] := by
  (intro e; cases e <;> rfl)

/-- Propanon ima dva H manj kot propan-2-ol in enako število O; molska masa je 60 − 2 = 58.
trditev: KEM-SS-3/karbonilne-spojine#kviz-ne-doda-o
besedilo: »Oksidacija tu ne doda atoma O. Iz alkohola odideta dva atoma H, zato je $M$ produkta $58\,\mathrm{g/mol}$.« -/
theorem kviz_ne_doda_o : (∀ e, CH3COCH3 e = CH3CH_OH_CH3 e - 2 * sH e) ∧ CH3COCH3 .O = CH3CH_OH_CH3 .O ∧ (60 - 2 * 1 : ℝ) = 58 := by
  refine ⟨by intro e; cases e <;> rfl, rfl, by norm_num⟩

/-- Masa propanona iz 12 g propan-2-ola.
trditev: KEM-SS-3/karbonilne-spojine#kviz-propanon
besedilo: »$n = \dfrac{12\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0{,}2\,\mathrm{mol}$, $m = 0{,}2\,\mathrm{mol} \cdot 58\,\mathrm{g/mol} = 11{,}6\,\mathrm{g}$.« -/
theorem kviz_propanon (n : ℝ) (h1 : n * 60 = 12) :
    n = 0.2 ∧ n * 58 = 0.2 * 58 ∧ n * 58 = 11.6 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 12/60 := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_propanon (12/60) (by norm_num [abs_lt])

/-- C₃H₆O je CₙH₂ₙO natanko za n = 3.
trditev: KEM-SS-3/karbonilne-spojine#kviz-formula
besedilo: »$\mathrm{C_3H_6O}$ ustreza formuli $\mathrm{C}_n\mathrm{H}_{2n}\mathrm{O}$ za $n = 3$« -/
theorem kviz_formula (n : ℤ) : (∀ e, C3H6O e = karb n e) ↔ n = 3 := by
  constructor
  · intro h; have := h .C; simp only [C3H6O, karb] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Metanol brez dveh H je metanal.
trditev: KEM-SS-3/karbonilne-spojine#kviz-metanal-h
besedilo: »sta se odcepila dva atoma vodika« -/
theorem kviz_metanal_h : Urejena [(1, CH3OH)] [(1, HCHO), (2, sH)] := by
  (intro e; cases e <;> rfl)

/-- Množina 0,25 mol, pomnožena z molsko maso metanala, da 7,5 g.
trditev: KEM-SS-3/karbonilne-spojine#kviz-moli
besedilo: »To je množina v molih. Pomnoži jo z molsko maso metanala.« -/
theorem kviz_moli :
    (8.0 / 32 : ℝ) = 0.25 ∧ (0.25 * 30 : ℝ) = 7.5 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masa metanala iz 8,0 g metanola.
trditev: KEM-SS-3/karbonilne-spojine#kviz-metanal
besedilo: »$n = \dfrac{8{,}0\,\mathrm{g}}{32\,\mathrm{g/mol}} = 0{,}25\,\mathrm{mol}$, iz enega mola metanola nastane en mol metanala: $m = 0{,}25\,\mathrm{mol} \cdot 30\,\mathrm{g/mol} = 7{,}5\,\mathrm{g}$.« -/
theorem kviz_metanal (n : ℝ) (h1 : n * 32 = 8.0) :
    n = 0.25 ∧ n * 30 = 0.25 * 30 ∧ n * 30 = 7.5 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (80/10)/32 := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_metanal (8.0/32) (by norm_num [abs_lt])

/-- Z enim molom srebra na mol etanala dobiš 5,4 g, polovico prave mase.
trditev: KEM-SS-3/karbonilne-spojine#kviz-pol-srebra
besedilo: »Pozabil si, da en mol etanala izloči dva mola srebra.« -/
theorem kviz_pol_srebra :
    |(2.2 / 44 * 107.9 : ℝ) - 5.4| < 0.05 ∧ 2 * (2.2 / 44 * 107.9 : ℝ) = 10.79 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Množina srebra je 0,1 mol; pomnožena z molsko maso da 10,79 g.
trditev: KEM-SS-3/karbonilne-spojine#kviz-srebro-moli
besedilo: »To je množina srebra v molih. Pomnoži jo z molsko maso srebra.« -/
theorem kviz_srebro_moli :
    (2 * (2.2 / 44) : ℝ) = 0.1 ∧ (0.1 * 107.9 : ℝ) = 10.79 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masa srebra: na mol etanala dva mola srebra.
trditev: KEM-SS-3/karbonilne-spojine#kviz-srebro
besedilo: »$n(\mathrm{CH_3CHO}) = \dfrac{2{,}2\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0{,}050\,\mathrm{mol}$, $n(\mathrm{Ag}) = 0{,}100\,\mathrm{mol}$, $m = 0{,}100\,\mathrm{mol} \cdot 107{,}9\,\mathrm{g/mol} = 10{,}79\,\mathrm{g}$.« -/
theorem kviz_srebro (n a : ℝ) (h1 : n * 44 = 2.2) (h2 : a = 2 * n) :
    n = 0.050 ∧ a = 0.100 ∧ a * 107.9 = 0.100 * 107.9 ∧ a * 107.9 = 10.79 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (22/10)/44 := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : a = 2 * ((22/10)/44) := by linarith
  subst k2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_srebro (2.2/44) (2 * (2.2/44)) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Iz etina nastane etanal z dvema C; keton z alkiloma s po vsaj enim C ima najmanj tri.
trditev: KEM-SS-3/karbonilne-spojine#kviz-etin
besedilo: »Iz etina nastane etanal: z dvema atomoma C keton ne more nastati.« -/
theorem kviz_etin : Urejena [(1, HCCH), (1, H2O)] [(1, CH3CHO)] ∧ ∀ k l : ℤ, 1 ≤ k → 1 ≤ l → alkil k .C + CO .C + alkil l .C ≠ 2 := by
  refine ⟨by intro e; cases e <;> rfl, fun k l hk hl => ?_⟩
  simp only [alkil, CO]; omega

example := kviz_etin.2 1 1 le_rfl le_rfl

/-- But-2-in in voda dasta butanon.
trditev: KEM-SS-3/karbonilne-spojine#kviz-butin
besedilo: »But-2-in ima štiri atome C, zato da keton butanon.« -/
theorem kviz_butin : Urejena [(1, CH3CCCH3), (1, H2O)] [(1, CH3COCH2CH3)] := by
  (intro e; cases e <;> rfl)

/-- Propen in voda dasta propan-2-ol.
trditev: KEM-SS-3/karbonilne-spojine#kviz-propen
besedilo: »z vodo da alkohol propan-2-ol« -/
theorem kviz_propen : Urejena [(1, CH3CHCH2), (1, H2O)] [(1, CH3CH_OH_CH3)] := by
  (intro e; cases e <;> rfl)

/-- Propin in voda dasta propanon.
trditev: KEM-SS-3/karbonilne-spojine#kviz-propin
besedilo: »Voda se adira na trojno vez propina, OH se veže na srednji ogljik. Nastali enol se preuredi v propanon, $\mathrm{CH_3COCH_3}$.« -/
theorem kviz_propin : Urejena [(1, CH3CCH), (1, H2O)] [(1, CH3COCH3)] := by
  (intro e; cases e <;> rfl)

/-- Adicija hidrazina na etanal, nato odcep vode.
trditev: KEM-SS-3/karbonilne-spojine#kviz-vmesni
besedilo: »To je le vmesni produkt adicije. Pri adiciji z eliminacijo se nato odcepi voda in nastane dvojna vez C=N.« -/
theorem kviz_vmesni : Urejena [(1, CH3CHO), (1, H2NNH2)] [(1, CH3CH_OH_NHNH2)] ∧
    Urejena [(1, CH3CH_OH_NHNH2)] [(1, CH3CHNNH2), (1, H2O)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Celotna adicija z eliminacijo.
trditev: KEM-SS-3/karbonilne-spojine#kviz-hidrazon
besedilo: »Adicija z eliminacijo: $\mathrm{CH_3CHO + H_2N{-}NH_2 \rightarrow CH_3CH{=}N{-}NH_2 + H_2O}$. Produkt je hidrazon.« -/
theorem kviz_hidrazon : Urejena [(1, CH3CHO), (1, H2NNH2)] [(1, CH3CHNNH2), (1, H2O)] := by
  (intro e; cases e <;> rfl)

end Evklid.Lekcije.KEM_SS_3.KarbonilneSpojine
