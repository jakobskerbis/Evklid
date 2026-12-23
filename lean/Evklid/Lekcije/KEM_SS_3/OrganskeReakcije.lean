/-
vir: content/lessons/KEM-SS-3/organske-reakcije.md
sha256: d84ab9337b22b5b54be5837e478afb2b2d3751c22d84f05fd936e0e91e3f8f43
Model: delec je preslikava elementov v število atomov (R in R1 sta ostanka verige); enačba je urejena, če ohranja atome vsakega elementa; pogoji nad puščico niso del modela.
Mase so v g, množine v mol, molske mase (podatki lekcije) v g/mol; enote so izpuščene. Znak ≈ in zaokroženi zapisi pomenita odstopanje, manjše od polovice zadnjega zapisanega mesta;
verižni računi vzamejo vmesne vrednosti, kot jih zapiše lekcija, kjer je zapisano pa tudi nezaokrožene. Atomska ekonomičnost je masa želenega produkta, deljena z maso vseh reaktantov.
Ni v Leanu: da reakcije potečejo, pri katerih pogojih in s katerim mehanizmom, razvrstitev po dvojnih vezeh (zgradba molekul), Markovnikovo pravilo, imena, zgodba, simulacija,
analogija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.OrganskeReakcije

/-- Kemijski elementi lekcije (R, R1: ostanka verige) in naboj `q`. -/
inductive El | H | C | O | Cl | Br | Na | K | R | R1 | q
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

/-- CH2CH2 -/
def CH2CH2 : Snov | .C => 2 | .H => 4 | _ => 0

/-- Cl2 -/
def Cl2 : Snov | .Cl => 2 | _ => 0

/-- CH2ClCH2Cl -/
def CH2ClCH2Cl : Snov | .C => 2 | .H => 4 | .Cl => 2 | _ => 0

/-- CH2CHCl -/
def CH2CHCl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0

/-- HCl -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0

/-- C2H5Br -/
def C2H5Br : Snov | .C => 2 | .H => 5 | .Br => 1 | _ => 0

/-- NaOH -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0

/-- C2H5OH -/
def C2H5OH : Snov | .C => 2 | .H => 6 | .O => 1 | _ => 0

/-- NaBr -/
def NaBr : Snov | .Na => 1 | .Br => 1 | _ => 0

/-- KOH -/
def KOH : Snov | .K => 1 | .O => 1 | .H => 1 | _ => 0

/-- KBr -/
def KBr : Snov | .K => 1 | .Br => 1 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- CH3CHBrCH3 -/
def CH3CHBrCH3 : Snov | .C => 3 | .H => 7 | .Br => 1 | _ => 0

/-- CH2CHCH3 -/
def CH2CHCH3 : Snov | .C => 3 | .H => 6 | _ => 0

/-- HBr -/
def HBr : Snov | .H => 1 | .Br => 1 | _ => 0

/-- CH3CH(OH)CH3 -/
def CH3CH_OH_CH3 : Snov | .C => 3 | .H => 8 | .O => 1 | _ => 0

/-- CH4 -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0

/-- CH3Cl -/
def CH3Cl : Snov | .C => 1 | .H => 3 | .Cl => 1 | _ => 0

/-- CH3CHCH2 -/
def CH3CHCH2 : Snov | .C => 3 | .H => 6 | _ => 0

/-- H2 -/
def H2 : Snov | .H => 2 | _ => 0

/-- CH3CH2CH3 -/
def CH3CH2CH3 : Snov | .C => 3 | .H => 8 | _ => 0

/-- RCOOH -/
def RCOOH : Snov | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- R'OH -/
def R1OH : Snov | .R1 => 1 | .O => 1 | .H => 1 | _ => 0

/-- RCOOR' -/
def RCOOR1 : Snov | .R => 1 | .C => 1 | .O => 2 | .R1 => 1 | _ => 0

/-- O2 -/
def O2 : Snov | .O => 2 | _ => 0

/-! ## Razlaga -/

/-- Adicija klora na eten.
trditev: KEM-SS-3/organske-reakcije#klor-na-eten
besedilo: »$$\mathrm{CH_2{=}CH_2 + Cl_2 \to CH_2Cl{-}CH_2Cl}$$« -/
theorem klor_na_eten : Urejena [(1, CH2CH2), (1, Cl2)] [(1, CH2ClCH2Cl)] := by
  (intro e; cases e <;> rfl)

/-- Iz 1,2-dikloroetana nastaneta kloroeten in HCl.
trditev: KEM-SS-3/organske-reakcije#odcep-hcl
besedilo: »$$\mathrm{CH_2Cl{-}CH_2Cl \to CH_2{=}CHCl + HCl}$$« -/
theorem odcep_hcl : Urejena [(1, CH2ClCH2Cl)] [(1, CH2CHCl), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Substitucija broma s skupino OH.
trditev: KEM-SS-3/organske-reakcije#bromoetan-naoh
besedilo: »$$\mathrm{C_2H_5Br + NaOH \to C_2H_5OH + NaBr}$$« -/
theorem bromoetan_naoh : Urejena [(1, C2H5Br), (1, NaOH)] [(1, C2H5OH), (1, NaBr)] := by
  (intro e; cases e <;> rfl)

/-- Atomska ekonomičnost je delež mase reaktantov v produktu; z molskimi masami je ulomek enak za vsako množino n ≠ 0.
trditev: KEM-SS-3/organske-reakcije#ekonomicnost
besedilo: »$$E_{\mathrm{at}} = \frac{m_{\mathrm{p}}}{m_{\mathrm{r}}}$$« -/
theorem ekonomicnost (n Mp Mr : ℝ) (hn : n ≠ 0) : (n * Mp) / (n * Mr) = Mp / Mr := mul_div_mul_left _ _ hn

example := ekonomicnost 1 1 1 one_ne_zero

/-- Drugi korak poti do vinila.
trditev: KEM-SS-3/organske-reakcije#vinil-delez
besedilo: »$E_{\mathrm{at}} = \dfrac{62{,}49}{98{,}95} \approx 0{,}632$, torej $63\,\%$« -/
theorem vinil_delez :
    |(62.49 / 98.95 : ℝ) - 0.632| < 0.0005 ∧ |(62.49 / 98.95 * 100 : ℝ) - 63| < 0.5 ∧ (98.95 - 62.49 : ℝ) = 36.46 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Eliminacija HBr iz bromoetana s KOH.
trditev: KEM-SS-3/organske-reakcije#kloroetan-koh
besedilo: »$$\mathrm{C_2H_5Br + KOH \to CH_2{=}CH_2 + KBr + H_2O}$$« -/
theorem kloroetan_koh : Urejena [(1, C2H5Br), (1, KOH)] [(1, CH2CH2), (1, KBr), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Iz 2-bromopropana se odcepi HBr in nastane propen.
trditev: KEM-SS-3/organske-reakcije#bromopropan
besedilo: »odcepi se $\mathrm{HBr}$ (brom s srednjega ogljika, vodik s sosednjega) in nastane propen $\mathrm{CH_2{=}CHCH_3}$« -/
theorem bromopropan : Urejena [(1, CH3CHBrCH3)] [(1, CH2CHCH3), (1, HBr)] := by
  (intro e; cases e <;> rfl)

/-- Z NaOH nastane propan-2-ol.
trditev: KEM-SS-3/organske-reakcije#bromopropan-naoh
besedilo: »Z vodno raztopino $\mathrm{NaOH}$ bi namesto tega nastal propan-2-ol« -/
theorem bromopropan_naoh : Urejena [(1, CH3CHBrCH3), (1, NaOH)] [(1, CH3CH_OH_CH3), (1, NaBr)] := by
  (intro e; cases e <;> rfl)

/-! ## Rešeni primeri -/

/-- Metan in klor: dve molekuli dasta dve.
trditev: KEM-SS-3/organske-reakcije#p1-a
besedilo: »Dve molekuli dasta dve, klor zamenja vodik« -/
theorem p1_a : Urejena [(1, CH4), (1, Cl2)] [(1, CH3Cl), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Propen in vodik: dve molekuli dasta eno.
trditev: KEM-SS-3/organske-reakcije#p1-b
besedilo: »Dve molekuli dasta eno« -/
theorem p1_b : Urejena [(1, CH3CHCH2), (1, H2)] [(1, CH3CH2CH3)] := by
  (intro e; cases e <;> rfl)

/-- Propan-2-ol: iz ene molekule nastaneta propen in voda.
trditev: KEM-SS-3/organske-reakcije#p1-c
besedilo: »Iz ene molekule propan-2-ola nastaneta dve, odcepi se voda« -/
theorem p1_c : Urejena [(1, CH3CH_OH_CH3)] [(1, CH3CHCH2), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Enačba drugega koraka.
trditev: KEM-SS-3/organske-reakcije#p2-enacba
besedilo: »$\mathrm{CH_2Cl{-}CH_2Cl \to CH_2{=}CHCl + HCl}$« -/
theorem p2_enacba : Urejena [(1, CH2ClCH2Cl)] [(1, CH2CHCl), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Množina 180 g kloroetena.
trditev: KEM-SS-3/organske-reakcije#p2-mnozina
besedilo: »Množina kloroetena: $n = \dfrac{180\,\mathrm{g}}{62{,}49\,\mathrm{g/mol}} \approx 2{,}880\,\mathrm{mol}$.« -/
theorem p2_mnozina (n : ℝ) (h1 : n * 62.49 = 180) :
    n = 180 / 62.49 ∧ |n - 2.880| < 0.0005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 180/(6249/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_mnozina (180/62.49) (by norm_num [abs_lt])

/-- Ohranitev atomov: množini dikloroetana in HCl sta enaki množini kloroetena.
trditev: KEM-SS-3/organske-reakcije#p2-razmerje
besedilo: »Enačba ima vse koeficiente $1$, zato je množina dikloroetana in $\mathrm{HCl}$ prav tako $2{,}880\,\mathrm{mol}$.« -/
theorem p2_razmerje (a b c : ℝ) : Ohranitev [(a, CH2ClCH2Cl)] [(b, CH2CHCl), (c, HCl)] ↔ a = b ∧ c = b := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hCl := h .Cl
    simp [mol, CH2ClCH2Cl, CH2CHCl, HCl] at hC hH hCl
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1⟩ e
    cases e <;> simp [mol, CH2ClCH2Cl, CH2CHCl, HCl] <;> linarith

/-- Masa dikloroetana, tudi z nezaokroženo množino.
trditev: KEM-SS-3/organske-reakcije#p2-dikloroetan
besedilo: »Masa dikloroetana: $m = 2{,}880 \cdot 98{,}95 \approx 285{,}0\,\mathrm{g}$.« -/
theorem p2_dikloroetan (n : ℝ) (h1 : n * 62.49 = 180) :
    |(2.880 * 98.95 : ℝ) - 285.0| < 0.05 ∧ |n * 98.95 - 285.0| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 180/(6249/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_dikloroetan (180/62.49) (by norm_num [abs_lt])

/-- Masa vodikovega klorida, tudi z nezaokroženo množino.
trditev: KEM-SS-3/organske-reakcije#p2-hcl
besedilo: »Masa vodikovega klorida: $m = 2{,}880 \cdot 36{,}46 \approx 105{,}0\,\mathrm{g}$.« -/
theorem p2_hcl (n : ℝ) (h1 : n * 62.49 = 180) :
    |(2.880 * 36.46 : ℝ) - 105.0| < 0.05 ∧ |n * 36.46 - 105.0| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 180/(6249/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_hcl (180/62.49) (by norm_num [abs_lt])

/-- Razlika mas je masa kloroetena; enako velja za molske mase, zato za vsako množino.
trditev: KEM-SS-3/organske-reakcije#p2-preverba
besedilo: »Preverba z ohranitvijo mase: $285{,}0 - 105{,}0 = 180{,}0$, se ujema.« -/
theorem p2_preverba :
    (285.0 - 105.0 : ℝ) = 180.0 ∧ (98.95 - 36.46 : ℝ) = 62.49 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Odgovor na cel gram.
trditev: KEM-SS-3/organske-reakcije#p2-odgovor
besedilo: »Odgovor: tovarna razgradi $285\,\mathrm{g}$ 1,2-dikloroetana, pri tem nastane $105\,\mathrm{g}$ $\mathrm{HCl}$.« -/
theorem p2_odgovor (n : ℝ) (h1 : n * 62.49 = 180) :
    |n * 98.95 - 285| < 0.5 ∧ |n * 36.46 - 105| < 0.5 := by
  try norm_num [abs_lt] at h1
  have k1 : n = 180/(6249/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_odgovor (180/62.49) (by norm_num [abs_lt])

/-- Masa iz množine in atomska ekonomičnost: pri m = n·M se množina krajša.
trditev: KEM-SS-3/organske-reakcije#p3-formula
besedilo: »$m = n \cdot M$, $\quad E_{\mathrm{at}} = \dfrac{m_{\mathrm{p}}}{m_{\mathrm{r}}}$« -/
theorem p3_formula (n m Mp Mr mp mr : ℝ) (hn : n ≠ 0) (hp : mp / Mp = n) (hr : mr / Mr = n) (hMp : Mp ≠ 0) (hMr : Mr ≠ 0) (hm : m / Mp = n) : m = n * Mp ∧ mp / mr = Mp / Mr := by
  have a : mp = n * Mp := by rw [← hp]; field_simp
  have b : mr = n * Mr := by rw [← hr]; field_simp
  exact ⟨by rw [← hm]; field_simp, by rw [a, b, mul_div_mul_left _ _ hn]⟩

example := p3_formula 1 1 1 1 1 1 one_ne_zero (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num)

/-- Pri adiciji klora na eten so vse množine enake.
trditev: KEM-SS-3/organske-reakcije#p3-razmerje
besedilo: »Prvi korak je adicija $1 : 1$, zato potrebujemo $2{,}880\,\mathrm{mol}$ etena in $2{,}880\,\mathrm{mol}$ klora.« -/
theorem p3_razmerje (a b c : ℝ) : Ohranitev [(a, CH2CH2), (b, Cl2)] [(c, CH2ClCH2Cl)] ↔ a = c ∧ b = c := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hCl := h .Cl
    simp [mol, CH2CH2, Cl2, CH2ClCH2Cl] at hC hH hCl
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1⟩ e
    cases e <;> simp [mol, CH2CH2, Cl2, CH2ClCH2Cl] <;> linarith

/-- Masa etena.
trditev: KEM-SS-3/organske-reakcije#p3-eten
besedilo: »Masa etena: $m = 2{,}880 \cdot 28{,}05 \approx 80{,}8\,\mathrm{g}$.« -/
theorem p3_eten :
    |(2.880 * 28.05 : ℝ) - 80.8| < 0.05 := by
  norm_num [abs_lt]

/-- Masa klora.
trditev: KEM-SS-3/organske-reakcije#p3-klor
besedilo: »Masa klora: $m = 2{,}880 \cdot 70{,}90 \approx 204{,}2\,\mathrm{g}$.« -/
theorem p3_klor :
    |(2.880 * 70.90 : ℝ) - 204.2| < 0.05 := by
  norm_num [abs_lt]

/-- Skupna masa reaktantov je enaka masi dikloroetana, ker je vsota molskih mas enaka.
trditev: KEM-SS-3/organske-reakcije#p3-skupaj
besedilo: »Skupna masa reaktantov: $m_{\mathrm{r}} = 80{,}8 + 204{,}2 = 285{,}0\,\mathrm{g}$; enako kot masa dikloroetana, ker adicija nič ne izgubi.« -/
theorem p3_skupaj :
    (80.8 + 204.2 : ℝ) = 285.0 ∧ (28.05 + 70.90 : ℝ) = 98.95 ∧ |(2.880 * 98.95 : ℝ) - 285.0| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Atomska ekonomičnost cele poti.
trditev: KEM-SS-3/organske-reakcije#p3-ekonomicnost
besedilo: »Atomska ekonomičnost: $E_{\mathrm{at}} = \dfrac{180}{285{,}0} \approx 0{,}632$, torej $63{,}2\,\%$.« -/
theorem p3_ekonomicnost :
    |(180 / 285.0 : ℝ) - 0.632| < 0.0005 ∧ |(180 / 285.0 * 100 : ℝ) - 63.2| < 0.05 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masi etena in klora ter delež v plošči iz podatkov naloge (n je množina kloroetena v 180 g plošče).
trditev: KEM-SS-3/organske-reakcije#p3-odgovor
besedilo: »potrebujemo $80{,}8\,\mathrm{g}$ etena in $204{,}2\,\mathrm{g}$ klora; v plošči konča $63\,\%$ mase reaktantov« -/
theorem p3_odgovor (n me mk : ℝ) (hn : n * 62.49 = 180) (he : me = n * 28.05) (hk : mk = n * 70.90) :
    |me - 80.8| < 0.05 ∧ |mk - 204.2| < 0.05 ∧ |180 / (me + mk) * 100 - 63| < 0.5 := by
  have k : n = 180 / 62.49 := by rw [eq_div_iff (by norm_num)]; exact hn
  subst he hk k
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_odgovor (180 / 62.49) _ _ (by norm_num) rfl rfl

/-- Enačba je urejena; ohranitev atomov da enake množine etanola, etena in vode.
trditev: KEM-SS-3/organske-reakcije#p4-enacba
besedilo: »$\mathrm{C_2H_5OH \to CH_2{=}CH_2 + H_2O}$« -/
theorem p4_enacba (a b c : ℝ) : Ohranitev [(a, C2H5OH)] [(b, CH2CH2), (c, H2O)] ↔ b = a ∧ c = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [mol, C2H5OH, CH2CH2, H2O] at hC hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1⟩ e
    cases e <;> simp [mol, C2H5OH, CH2CH2, H2O] <;> linarith

/-- Množina 23,0 g etanola.
trditev: KEM-SS-3/organske-reakcije#p4-mnozina
besedilo: »Množina etanola: $n = \dfrac{23{,}0\,\mathrm{g}}{46{,}07\,\mathrm{g/mol}} \approx 0{,}499\,\mathrm{mol}$.« -/
theorem p4_mnozina (n : ℝ) (h1 : n * 46.07 = 23.0) :
    n = 23.0 / 46.07 ∧ |n - 0.499| < 0.0005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (230/10)/(4607/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p4_mnozina (23.0/46.07) (by norm_num [abs_lt])

/-- Masa etena; ostanek 9,0 g je voda (ohranitev mase).
trditev: KEM-SS-3/organske-reakcije#p4-masa
besedilo: »$m = 0{,}499\,\mathrm{mol} \cdot 28{,}05\,\mathrm{g/mol} \approx 14{,}0\,\mathrm{g}$. Ostalih $9{,}0\,\mathrm{g}$ je voda, ki se odcepi.« -/
theorem p4_masa (n : ℝ) (h1 : n * 46.07 = 23.0) :
    |(0.499 * 28.05 : ℝ) - 14.0| < 0.05 ∧ |n * 28.05 - 14.0| < 0.05 ∧ (23.0 - 14.0 : ℝ) = 9.0 ∧ |n * (46.07 - 28.05) - 9.0| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (230/10)/(4607/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := p4_masa (23.0/46.07) (by norm_num [abs_lt])

/-! ## Pogoste napake in povzetek -/

/-- Adicija klora na eten in substitucija v metanu imata obe dva reaktanta, produktov pa ena oziroma dva.
trditev: KEM-SS-3/organske-reakcije#napaka-stetje
besedilo: »tudi substitucija ima dva reaktanta« -/
theorem napaka_stetje : (Urejena [(1, CH2CH2), (1, Cl2)] [(1, CH2ClCH2Cl)] ∧ Urejena [(1, CH4), (1, Cl2)] [(1, CH3Cl), (1, HCl)]) := by
  constructor <;> (intro e; cases e <;> rfl)

/-- m_p/m_r je 1, če je produkt en sam (masa se ohrani), in manj kot 1, če nastane še stranski produkt z maso s > 0.
trditev: KEM-SS-3/organske-reakcije#povzetek-ekonomicnost
besedilo: »Atomska ekonomičnost $E_{\mathrm{at}} = \dfrac{m_{\mathrm{p}}}{m_{\mathrm{r}}}$: pri adiciji $100\,\%$, pri eliminaciji in substituciji manj.« -/
theorem povzetek_ekonomicnost : (∀ mp mr : ℝ, 0 < mr → mp = mr → mp / mr = 1) ∧ ∀ mp s mr : ℝ, 0 < mr → 0 < s → mp + s = mr → mp / mr < 1 := by
  refine ⟨fun mp mr h e => by rw [e, div_self h.ne'], fun mp s mr h hs e => by rw [div_lt_one h]; linarith⟩

example := povzetek_ekonomicnost.1 1 1 one_pos rfl

example := povzetek_ekonomicnost.2 1 1 2 two_pos one_pos (by norm_num)

/-- Oba koraka poti do kloroetena.
trditev: KEM-SS-3/organske-reakcije#pot-pvc
besedilo: »Pot do PVC: eten + $\mathrm{Cl_2}$ (adicija) → 1,2-dikloroetan → kloroeten + $\mathrm{HCl}$ (eliminacija).« -/
theorem pot_pvc : Urejena [(1, CH2CH2), (1, Cl2)] [(1, CH2ClCH2Cl)] ∧
    Urejena [(1, CH2ClCH2Cl)] [(1, CH2CHCl), (1, HCl)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-! ## Bolj natančno -/

/-- Pri esterifikaciji s poljubnima ostankoma nastane voda.
trditev: KEM-SS-3/organske-reakcije#kondenzacija
besedilo: »Ker se pri tem odcepi voda« -/
theorem kondenzacija : Urejena [(1, RCOOH), (1, R1OH)] [(1, RCOOR1), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Enačba je urejena in vsaka celoštevilska rešitev je večkratnik zapisanih koeficientov.
trditev: KEM-SS-3/organske-reakcije#oksikloriranje
besedilo: »$$\mathrm{2\,CH_2{=}CH_2 + 4\,HCl + O_2 \to 2\,CH_2Cl{-}CH_2Cl + 2\,H_2O}$$« -/
theorem oksikloriranje : Urejena [(2, CH2CH2), (4, HCl), (1, O2)] [(2, CH2ClCH2Cl), (2, H2O)] ∧
    ∀ a b c d e' : ℤ, Urejena [(a, CH2CH2), (b, HCl), (c, O2)] [(d, CH2ClCH2Cl), (e', H2O)] ↔ ∃ k : ℤ, a = 2 * k ∧ b = 4 * k ∧ c = 1 * k ∧ d = 2 * k ∧ e' = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e' => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hCl := h .Cl
    have hO := h .O
    simp [skupaj, CH2CH2, HCl, O2, CH2ClCH2Cl, H2O] at hC hH hCl hO
    exact ⟨c, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, CH2CH2, HCl, O2, CH2ClCH2Cl, H2O] <;> ring

/-! ## Preveri se -/

/-- Odcep HCl iz 1,2-dikloroetana.
trditev: KEM-SS-3/organske-reakcije#kviz-dikloroetan
besedilo: »Iz ene molekule se s sosednjih ogljikov odcepi $\mathrm{HCl}$« -/
theorem kviz_dikloroetan : Urejena [(1, CH2ClCH2Cl)] [(1, CH2CHCl), (1, HCl)] := by
  (intro e; cases e <;> rfl)

/-- Atomske ekonomičnosti: adicija 1, dehidracija 0,609, substitucija 0,309.
trditev: KEM-SS-3/organske-reakcije#kviz-vrstni-red
besedilo: »A (adicija) ima $100\,\%$. C: $\dfrac{28{,}05}{46{,}07} \approx 0{,}609$, torej $61\,\%$. B: $\dfrac{46{,}07}{108{,}96 + 40{,}00} \approx 0{,}309$, torej $31\,\%$, ker večina mase odide v $\mathrm{NaBr}$.« -/
theorem kviz_vrstni_red :
    (46.07 / (28.05 + 18.02) : ℝ) = 1 ∧ |(28.05 / 46.07 : ℝ) - 0.609| < 0.0005 ∧ |(28.05 / 46.07 * 100 : ℝ) - 61| < 0.5 ∧ |(46.07 / (108.96 + 40.00) : ℝ) - 0.309| < 0.0005 ∧ |(46.07 / (108.96 + 40.00) * 100 : ℝ) - 31| < 0.5 ∧ (46.07 / (108.96 + 40.00) : ℝ) < 28.05 / 46.07 ∧ (28.05 / 46.07 : ℝ) < 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Bromoetan s KOH da eten.
trditev: KEM-SS-3/organske-reakcije#kviz-koh
besedilo: »$\mathrm{C_2H_5Br + KOH \to CH_2{=}CH_2 + KBr + H_2O}$: v etanolu in ob segrevanju prevlada eliminacija $\mathrm{HBr}$.« -/
theorem kviz_koh : Urejena [(1, C2H5Br), (1, KOH)] [(1, CH2CH2), (1, KBr), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Z enim atomom broma (79,90 g/mol) dobiš 16 g, polovico prave mase.
trditev: KEM-SS-3/organske-reakcije#kviz-en-atom
besedilo: »Računal si z enim atomom broma ($79{,}90\,\mathrm{g/mol}$). Na dvojno vez se veže cela molekula $\mathrm{Br_2}$, po en atom na vsak ogljik.« -/
theorem kviz_en_atom (n : ℝ) (h1 : n * 28.05 = 5.6) :
    |n * 79.90 - 16| < 0.5 ∧ (2 * 79.90 : ℝ) = 159.80 ∧ n * 79.90 ≠ n * 159.80 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (56/10)/(2805/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_en_atom (5.6/28.05) (by norm_num [abs_lt])

/-- Z dvema molekulama broma dobiš 64 g, dvakrat preveč.
trditev: KEM-SS-3/organske-reakcije#kviz-dve-molekuli
besedilo: »Vzel si dve molekuli $\mathrm{Br_2}$, eno za vsak ogljik« -/
theorem kviz_dve_molekuli (n : ℝ) (h1 : n * 28.05 = 5.6) :
    |n * (2 * 159.80) - 64| < 0.5 ∧ n * (2 * 159.80) ≠ n * 159.80 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (56/10)/(2805/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_dve_molekuli (5.6/28.05) (by norm_num [abs_lt])

/-- Enaki množini broma in etena imata različni masi; molekula broma je več kot petkrat težja.
trditev: KEM-SS-3/organske-reakcije#kviz-mase
besedilo: »Ujemata se množini, ne masi. Molekula broma je veliko težja od molekule etena.« -/
theorem kviz_mase (n : ℝ) (h1 : n * 28.05 = 5.6) :
    n * 159.80 ≠ 5.6 ∧ (5 * 28.05 : ℝ) < 159.80 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (56/10)/(2805/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_mase (5.6/28.05) (by norm_num [abs_lt])

/-- Masa broma, ki se adira na 5,6 g etena.
trditev: KEM-SS-3/organske-reakcije#kviz-brom
besedilo: »$n = \dfrac{5{,}6}{28{,}05} \approx 0{,}200\,\mathrm{mol}$; razmerje $1 : 1$; $m = 0{,}200 \cdot 159{,}80 \approx 32\,\mathrm{g}$.« -/
theorem kviz_brom (n : ℝ) (h1 : n * 28.05 = 5.6) :
    |n - 0.200| < 0.0005 ∧ |(0.200 * 159.80 : ℝ) - 32| < 0.5 ∧ |n * 159.80 - 32| < 0.5 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (56/10)/(2805/100) := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_brom (5.6/28.05) (by norm_num [abs_lt])

/-- Delež mase, ki odide v HCl, je 42 %.
trditev: KEM-SS-3/organske-reakcije#kviz-42
besedilo: »To je delež mase, ki odide v $\mathrm{HCl}$, torej odpadek, ne produkt.« -/
theorem kviz_42 :
    |((16.04 + 70.90 - 50.48) / (16.04 + 70.90) * 100 : ℝ) - 42| < 0.5 ∧ (16.04 + 70.90 - 50.48 : ℝ) = 36.46 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Atomska ekonomičnost kloriranja metana; kadar nastane še stranski produkt (masa s > 0), je vedno manjša od 1.
trditev: KEM-SS-3/organske-reakcije#kviz-klorometan
besedilo: »$E_{\mathrm{at}} = \dfrac{50{,}48}{16{,}04 + 70{,}90} \approx 0{,}581$, torej $58\,\%$. Pri substituciji del mase vedno odide v stranski produkt.« -/
theorem kviz_klorometan :
    |(50.48 / (16.04 + 70.90) : ℝ) - 0.581| < 0.0005 ∧ |(50.48 / (16.04 + 70.90) * 100 : ℝ) - 58| < 0.5 ∧ (50.48 / (16.04 + 70.90) : ℝ) < 1 ∧
      ∀ mp s mr : ℝ, 0 < mr → 0 < s → mp + s = mr → mp / mr < 1 := by
  refine ⟨?_, ?_, ?_, fun mp s mr hr hs h => by rw [div_lt_one hr]; linarith⟩ <;> norm_num [abs_lt]

example := kviz_klorometan.2.2.2 50.48 36.46 86.94 (by norm_num) (by norm_num) (by norm_num)

/-- Obrnjeni ulomek da 230 %, več od 100 %; ker je masa produkta s stranskim vred enaka masi reaktantov, je prava vrednost največ 1.
trditev: KEM-SS-3/organske-reakcije#kviz-230
besedilo: »Ulomek si obrnil. Atomska ekonomičnost je masa želenega produkta deljena z maso reaktantov in ne more preseči $100\,\%$.« -/
theorem kviz_230 :
    |(64.51 / 28.05 * 100 : ℝ) - 230| < 0.5 ∧ (1 : ℝ) < 64.51 / 28.05 ∧
      ∀ mp s mr : ℝ, 0 < mr → 0 ≤ s → mp + s = mr → mp / mr ≤ 1 := by
  refine ⟨?_, ?_, fun mp s mr hr hs h => by rw [div_le_one hr]; linarith⟩ <;> norm_num [abs_lt]

example := kviz_230.2.2 28.05 36.46 64.51 (by norm_num) (by norm_num) (by norm_num)

/-- Delež stranskega produkta je 56,5 %.
trditev: KEM-SS-3/organske-reakcije#kviz-565
besedilo: »To je delež mase, ki odide v stranski produkt $\mathrm{HCl}$.« -/
theorem kviz_565 :
    |((64.51 - 28.05) / 64.51 * 100 : ℝ) - 56.5| < 0.05 ∧ (64.51 - 28.05 : ℝ) = 36.46 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Atomska ekonomičnost eliminacije HCl iz kloroetana; več kot polovica mase je HCl.
trditev: KEM-SS-3/organske-reakcije#kviz-eten
besedilo: »$E_{\mathrm{at}} = \dfrac{28{,}05}{64{,}51} \approx 0{,}435$, torej $43{,}5\,\%$. Več kot polovica mase odide v $\mathrm{HCl}$.« -/
theorem kviz_eten :
    |(28.05 / 64.51 : ℝ) - 0.435| < 0.0005 ∧ |(28.05 / 64.51 * 100 : ℝ) - 43.5| < 0.05 ∧ (1 : ℝ) / 2 < (64.51 - 28.05) / 64.51 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Produkt je težji od etena za maso dveh atomov broma na molekulo (187,86 ≈ 28,05 + 159,80).
trditev: KEM-SS-3/organske-reakcije#kviz-masa-etena
besedilo: »Masa produkta ni enaka masi etena: vsaka molekula etena veže še dva atoma broma.« -/
theorem kviz_masa_etena :
    (5.61 / 28.05 * 187.86 : ℝ) ≠ 5.61 ∧ |(187.86 : ℝ) - (28.05 + 2 * 79.90)| < 0.02 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Množina je 0,2 mol; pomnožena z molsko maso da 37,6 g.
trditev: KEM-SS-3/organske-reakcije#kviz-moli
besedilo: »To je množina v molih. Pomnoži jo z molsko maso produkta.« -/
theorem kviz_moli :
    (5.61 / 28.05 : ℝ) = 0.2 ∧ |(0.2 * 187.86 : ℝ) - 37.6| < 0.05 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masa 1,2-dibromoetana iz 5,61 g etena.
trditev: KEM-SS-3/organske-reakcije#kviz-dibromoetan
besedilo: »$n = \dfrac{5{,}61}{28{,}05}\,\mathrm{mol} = 0{,}200\,\mathrm{mol}$, razmerje $1 : 1$, $m = 0{,}200 \cdot 187{,}86\,\mathrm{g} \approx 37{,}6\,\mathrm{g}$.« -/
theorem kviz_dibromoetan (n : ℝ) (h1 : n * 28.05 = 5.61) :
    n = 0.200 ∧ |n * 187.86 - 37.6| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (561/100)/(2805/100) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_dibromoetan (5.61/28.05) (by norm_num [abs_lt])

end Evklid.Lekcije.KEM_SS_3.OrganskeReakcije
