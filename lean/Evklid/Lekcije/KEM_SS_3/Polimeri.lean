/-
vir: content/lessons/KEM-SS-3/polimeri.md
sha256: 656ef378367e8498a336cfcd636fe7cc5123ce9dacac4744257491fcaa512a23
Model: delec je preslikava elementov v število atomov (z nabojem); ponavljajoča se enota je prav tako taka preslikava, veriga iz n enot je n-kratnik enote (konca zanemarjena), pri verigah
s koncema H in OH sta konca prišteta. Enačba je urejena, če ohranja atome. Relativne atomske mase so iz lekcije (H 1, C 12, O 16, Cl 35,5, N 14). Mase so v g, množine v mol, molske mase
v g/mol; enote so izpuščene. Znak ≈ in zapisana decimalna mesta pomenijo odstopanje, manjše od polovice zadnjega mesta. Ogljik ima štiri vezi; vezi so preštete po strukturni formuli.
Ni v Leanu: da polimerizacije potečejo in kako (katalizator, iniciator, radikali), lastnosti in uporaba polimerov, vulkanizacija, obstojnost in hidroliza, termoplasti in duroplasti,
štetje amidnih vezi (2n − 1 med 2n monomeri), imena, porazdelitev dolžin verig, razgradnja v naravi, risbe, simulacija, analogija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.Polimeri

/-- Kemijski elementi lekcije in naboj `q`. -/
inductive El | H | C | O | N | Cl | F | q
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

/-- CH2 -/
def CH2 : Snov | .C => 1 | .H => 2 | _ => 0

/-- CH -/
def CH : Snov | .C => 1 | .H => 1 | _ => 0

/-- CH2CH2 -/
def CH2CH2 : Snov | .C => 2 | .H => 4 | _ => 0

/-- C2H4 -/
def C2H4 : Snov | .C => 2 | .H => 4 | _ => 0

/-- C2H3 -/
def C2H3 : Snov | .C => 2 | .H => 3 | _ => 0

/-- Cl -/
def sCl : Snov | .Cl => 1 | _ => 0

/-- C2H3Cl -/
def C2H3Cl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0

/-- CH3 -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0

/-- C3H6 -/
def C3H6 : Snov | .C => 3 | .H => 6 | _ => 0

/-- C6H5 -/
def C6H5 : Snov | .C => 6 | .H => 5 | _ => 0

/-- C8H8 -/
def C8H8 : Snov | .C => 8 | .H => 8 | _ => 0

/-- CF2CF2 -/
def CF2CF2 : Snov | .C => 2 | .F => 4 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- F -/
def sF : Snov | .F => 1 | _ => 0

/-- H2N(CH2)6NH2 -/
def H2N_CH2_6NH2 : Snov | .H => 16 | .N => 2 | .C => 6 | _ => 0

/-- HOOC(CH2)4COOH -/
def HOOC_CH2_4COOH : Snov | .H => 10 | .O => 4 | .C => 6 | _ => 0

/-- NH(CH2)6NHCO(CH2)4CO -/
def NH_CH2_6NHCO_CH2_4CO : Snov | .N => 2 | .H => 22 | .C => 12 | .O => 2 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- HOCH2CH2OH -/
def HOCH2CH2OH : Snov | .H => 6 | .O => 2 | .C => 2 | _ => 0

/-- OCH2CH2 -/
def OCH2CH2 : Snov | .O => 1 | .C => 2 | .H => 4 | _ => 0

/-- HOCH2CH2OCH2CH2OH -/
def HOCH2CH2OCH2CH2OH : Snov | .H => 10 | .O => 3 | .C => 4 | _ => 0

/-- C2H4O -/
def C2H4O : Snov | .C => 2 | .H => 4 | .O => 1 | _ => 0

/-- C10H8O4 -/
def C10H8O4 : Snov | .C => 10 | .H => 8 | .O => 4 | _ => 0

/-- C2H6O2 -/
def C2H6O2 : Snov | .C => 2 | .H => 6 | .O => 2 | _ => 0

/-- C8H6O4 -/
def C8H6O4 : Snov | .C => 8 | .H => 6 | .O => 4 | _ => 0

/-- CH2CHCl -/
def CH2CHCl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0

/-- NH(CH2)6NH -/
def NH_CH2_6NH : Snov | .N => 2 | .H => 14 | .C => 6 | _ => 0

/-- CO(CH2)4CO -/
def CO_CH2_4CO : Snov | .C => 6 | .O => 2 | .H => 8 | _ => 0

/-- CH2C(CH3)CHCH2 -/
def CH2C_CH3_CHCH2 : Snov | .C => 5 | .H => 8 | _ => 0

/-- C5H8 -/
def C5H8 : Snov | .C => 5 | .H => 8 | _ => 0

/-- C4H5 -/
def C4H5 : Snov | .C => 4 | .H => 5 | _ => 0

/-- C2F4 -/
def C2F4 : Snov | .C => 2 | .F => 4 | _ => 0

/-- Relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ | .H => 1 | .C => 12 | .O => 16 | .N => 14 | .Cl => 35.5 | _ => 0

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := Ar .H * f .H + Ar .C * f .C + Ar .O * f .O + Ar .N * f .N + Ar .Cl * f .Cl

/-- Veriga iz n ponavljajočih se enot E s koncema K. -/
def veriga (n : ℤ) (E K : Snov) : Snov := fun e => n * E e + K e

/-- Brez koncev. -/
def brez : Snov := fun _ => 0

/-- Ponavljajoča se enota –CH₂–CHX– iz delov CH₂, CH in skupine X. -/
def enota (X : Snov) : Snov := fun e => CH2 e + (CH e + X e)

/-- Molska masa verige brez koncev je n-kratnik molske mase enote.
pomozno -/
theorem m_veriga (n : ℤ) (E : Snov) : M (veriga n E brez) = n * M E := by
  simp only [M, veriga, brez]; push_cast; ring

/-! ## Razlaga -/

/-- n molekul etena in veriga iz n enot CH₂–CH₂ imata iste atome (za vsak n).
trditev: KEM-SS-3/polimeri#polieten
besedilo: »$$n\,\mathrm{CH_2{=}CH_2} \rightarrow \mathrm{{-}[CH_2{-}CH_2]_n{-}}$$« -/
theorem polieten (n : ℤ) : Urejena [(n, CH2CH2)] [(1, veriga n (fun e => CH2 e + CH2 e) brez)] := by
  intro e; cases e <;> simp [skupaj, veriga, brez, CH2CH2, CH2]

/-- Enota C₂H₄ ima molsko maso 28 in iste atome kot eten.
trditev: KEM-SS-3/polimeri#etenska-enota
besedilo: »zato ima ponavljajoča se enota isto sestavo $\mathrm{C_2H_4}$ kot eten in molsko maso $M_\mathrm{e} = 28\,\mathrm{g/mol}$« -/
theorem etenska_enota :
    (∀ e, C2H4 e = CH2CH2 e) ∧ M C2H4 = 28 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C2H4, CH2CH2]

/-- Stopnja polimerizacije je razmerje molskih mas verige in enote, ker je masa verige n-kratnik mase enote.
trditev: KEM-SS-3/polimeri#stopnja
besedilo: »$$n = \frac{M_\mathrm{p}}{M_\mathrm{e}}$$« -/
theorem stopnja (n : ℤ) (E : Snov) (Mp : ℝ) (hE : M E ≠ 0) (h : Mp = M (veriga n E brez)) : (n : ℝ) = Mp / M E := by
  rw [h, m_veriga, eq_div_iff hE]

example := stopnja 1 C2H4 28 (by norm_num [M, Ar, C2H4]) (by rw [m_veriga]; norm_num [M, Ar, C2H4])

/-- Veriga z molsko maso 280 000 iz enot C₂H₄ ima 10 000 enot.
trditev: KEM-SS-3/polimeri#polieten-n
besedilo: »$$n = \frac{280\,000}{28} = 10\,000$$« -/
theorem polieten_n (n : ℝ) (h1 : n * M C2H4 = 280000) :
    n = 280000 / 28 ∧ n = 10000 := by
  try norm_num [abs_lt, M, Ar, C2H4] at h1
  have k1 : n = 280000/28 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C2H4]

example := polieten_n (280000/28) (by norm_num [abs_lt, M, Ar, C2H4])

/-- Iz n molekul CH₂=CHX nastane veriga z n enotami –CH₂–CHX– za vsako skupino X.
trditev: KEM-SS-3/polimeri#posplositev
besedilo: »iz $\mathrm{CH_2{=}CHX}$ nastane $\mathrm{{-}[CH_2{-}CHX]_n{-}}$« -/
theorem posplositev (n : ℤ) (X mono : Snov) (h : ∀ e, mono e = C2H3 e + X e) :
    Urejena [(n, mono)] [(1, veriga n (enota X) brez)] := by
  intro e; have := h e; cases e <;> simp_all [skupaj, veriga, brez, enota, C2H3, CH2, CH] <;> left <;> ring

example := posplositev 1 sCl C2H3Cl (by intro e; cases e <;> rfl)

/-- Skupina X = CH₃ da enoto s formulo propena C₃H₆.
trditev: KEM-SS-3/polimeri#propen
besedilo: »propen ($\mathrm{X} = \mathrm{CH_3}$)« -/
theorem propen : ∀ e, enota CH3 e = C3H6 e := by intro e; cases e <;> rfl

/-- Skupina X = Cl da enoto s formulo kloroetena C₂H₃Cl.
trditev: KEM-SS-3/polimeri#kloroeten
besedilo: »kloroeten ($\mathrm{X} = \mathrm{Cl}$)« -/
theorem kloroeten : ∀ e, enota sCl e = C2H3Cl e := by intro e; cases e <;> rfl

/-- Skupina X = C₆H₅ da enoto s formulo feniletena C₈H₈.
trditev: KEM-SS-3/polimeri#fenileten
besedilo: »fenileten ($\mathrm{X} = \mathrm{C_6H_5}$)« -/
theorem fenileten : ∀ e, enota C6H5 e = C8H8 e := by intro e; cases e <;> rfl

/-- Če je veriga edini produkt, ohranitev atomov pove, da je masa polimera enaka masi monomerov (100 %).
trditev: KEM-SS-3/polimeri#ekonomicnost
besedilo: »stranskega produkta ni, atomska ekonomičnost je $100\,\%$ (vsi atomi monomerov končajo v polimeru)« -/
theorem ekonomicnost (n : ℤ) (mono P : Snov) (hn : (n : ℝ) * M mono ≠ 0) (h : Urejena [(n, mono)] [(1, P)]) : M P / (n * M mono) = 1 := by
  have hh := h .H; have hc := h .C; have ho := h .O; have hN := h .N; have hl := h .Cl
  simp only [skupaj, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, one_mul] at hh hc ho hN hl
  rw [div_eq_one_iff_eq hn]
  simp only [M, ← hh, ← hc, ← ho, ← hN, ← hl]; push_cast; ring

example := ekonomicnost 1 C3H6 C3H6 (by norm_num [M, Ar, C3H6]) (by intro e; rfl)

/-- Zamenjava vseh štirih H s F v etenu da CF₂=CF₂.
trditev: KEM-SS-3/polimeri#teflon
besedilo: »Če v etenu vse štiri vodike zamenja fluor, dobimo tetrafluoroeten $\mathrm{CF_2{=}CF_2}$« -/
theorem teflon : ∀ e, CF2CF2 e = C2H4 e - 4 * sH e + 4 * sF e := by intro e; cases e <;> rfl

/-- Ogljiki izoprena in enote poliizoprena: (število H, redi vezi do sosednjih C); vsota je povsod 4.
trditev: KEM-SS-3/polimeri#kavcuk-vezi
besedilo: »Vsak ogljik ima še vedno štiri vezi« -/
theorem kavcuk_vezi : (∀ p ∈ ([(2, [2]), (0, [2, 1, 1]), (1, [1, 2]), (2, [2]), (3, [1])] : List (ℕ × List ℕ)), p.1 + p.2.sum = 4) ∧
    ∀ p ∈ ([(2, [1, 1]), (0, [1, 1, 2]), (1, [2, 1]), (2, [1, 1]), (3, [1])] : List (ℕ × List ℕ)), p.1 + p.2.sum = 4 := by decide

example := kavcuk_vezi.1 (2, [2]) (by decide)

example := kavcuk_vezi.2 (2, [1, 1]) (by decide)

/-- Diamin in kislina imata vsak po šest atomov C.
trditev: KEM-SS-3/polimeri#najlon-sest
besedilo: »iz heksan-1,6-diamina $\mathrm{H_2N{-}(CH_2)_6{-}NH_2}$ in heksandiojske kisline $\mathrm{HOOC{-}(CH_2)_4{-}COOH}$. Ker ima vsak od njiju šest atomov ogljika, se imenuje najlon 6,6« -/
theorem najlon_sest : H2N_CH2_6NH2 .C = 6 ∧ HOOC_CH2_4COOH .C = 6 := ⟨rfl, rfl⟩

/-- Najlon: iz n molekul diamina in n molekul kisline nastane veriga H–[enota]ₙ–OH in 2n − 1 molekul vode, toliko kot je amidnih vezi med 2n monomeri.
trditev: KEM-SS-3/polimeri#polikondenzacija
besedilo: »ob vsaki novi vezi se odcepi majhna molekula, največkrat voda« -/
theorem polikondenzacija (n : ℤ) : Urejena [(n, H2N_CH2_6NH2), (n, HOOC_CH2_4COOH)] [(1, veriga n NH_CH2_6NHCO_CH2_4CO H2O), (2 * n - 1, H2O)] := by
  intro e; cases e <;> simp [skupaj, veriga, H2N_CH2_6NH2, HOOC_CH2_4COOH, NH_CH2_6NHCO_CH2_4CO, H2O] <;> ring

/-- Iz n molekul etan-1,2-diola nastane H–[OCH₂CH₂]ₙ–OH in n − 1 molekul vode; dve molekuli dasta dimer in eno vodo.
trditev: KEM-SS-3/polimeri#peg
besedilo: »Formalno nastane s polikondenzacijo etan-1,2-diola: skupini $\mathrm{{-}OH}$ dveh molekul dasta etrsko vez in vodo« -/
theorem peg : (∀ n : ℤ, Urejena [(n, HOCH2CH2OH)] [(1, veriga n OCH2CH2 H2O), (n - 1, H2O)]) ∧ Urejena [(2, HOCH2CH2OH)] [(1, HOCH2CH2OCH2CH2OH), (1, H2O)] := by
  refine ⟨fun n e => ?_, by intro e; cases e <;> rfl⟩
  cases e <;> simp [skupaj, veriga, HOCH2CH2OH, OCH2CH2, H2O] <;> ring

/-- Iz oksirana C₂H₄O nastane ista veriga brez odcepljene vode.
trditev: KEM-SS-3/polimeri#oksiran
besedilo: »V industriji ga izdelujejo iz oksirana (etilen oksida), kjer voda ne nastane« -/
theorem oksiran (n : ℤ) : Urejena [(n, C2H4O)] [(1, veriga n OCH2CH2 brez)] := by
  intro e; cases e <;> simp [skupaj, veriga, brez, C2H4O, OCH2CH2]

/-- Pri PE, PP in PVC je enota enaka monomeru, pri najlonu in PET sta diol/diamin in kislina skupaj za dve molekuli vode večja od enote.
trditev: KEM-SS-3/polimeri#tabela-enota
besedilo: »| enota in monomer | ista formula | enota je manjša za vodo |« -/
theorem tabela_enota : ∀ e, enota sH e = C2H4 e ∧ enota CH3 e = C3H6 e ∧ enota sCl e = C2H3Cl e ∧
    NH_CH2_6NHCO_CH2_4CO e = H2N_CH2_6NH2 e + HOOC_CH2_4COOH e - 2 * H2O e ∧ C10H8O4 e = C2H6O2 e + C8H6O4 e - 2 * H2O e := by
  intro e; cases e <;> decide

/-! ## Rešeni primeri -/

/-- Pri adicijski polimerizaciji (enota ima iste atome kot monomer) je n razmerje molskih mas verige in monomera.
trditev: KEM-SS-3/polimeri#p1-formula
besedilo: »$n = \dfrac{M_\mathrm{p}}{M_\mathrm{e}}$, pri adicijski polimerizaciji je $M_\mathrm{e}$ enaka molski masi monomera.« -/
theorem p1_formula (n : ℤ) (E mono : Snov) (Mp : ℝ) (hE : M mono ≠ 0) (e : E = mono) (h : Mp = M (veriga n E brez)) : (n : ℝ) = Mp / M E ∧ M E = M mono := by
  subst e; exact ⟨by rw [h, m_veriga, eq_div_iff hE], rfl⟩

example := p1_formula 1 C3H6 C3H6 42 (by norm_num [M, Ar, C3H6]) rfl (by rw [m_veriga]; norm_num [M, Ar, C3H6])

/-- Molska masa propena.
trditev: KEM-SS-3/polimeri#p1-propen
besedilo: »Molska masa propena: $3 \cdot 12 + 6 \cdot 1 = 42$, torej $M_\mathrm{e} = 42\,\mathrm{g/mol}$« -/
theorem p1_propen :
    M C3H6 = 3 * 12 + 6 * 1 ∧ (3 * 12 + 6 * 1 : ℝ) = 42 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C3H6]

/-- Stopnja polimerizacije polipropena.
trditev: KEM-SS-3/polimeri#p1-n
besedilo: »$n = \dfrac{126\,000}{42} = 3000$.« -/
theorem p1_n (n : ℝ) (h1 : n * M C3H6 = 126000) :
    n = 126000 / 42 ∧ n = 3000 := by
  try norm_num [abs_lt, M, Ar, C3H6] at h1
  have k1 : n = 126000/42 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C3H6]

example := p1_n (126000/42) (by norm_num [abs_lt, M, Ar, C3H6])

/-- Veriga z molsko maso 126 000 iz celega števila n molekul propena: natanko n = 3000.
trditev: KEM-SS-3/polimeri#p1-odgovor
besedilo: »Odgovor: veriga je nastala iz $3000$ molekul propena.« -/
theorem p1_odgovor (n : ℤ) : M (veriga n C3H6 brez) = 126000 ↔ n = 3000 := by
  have hM : M C3H6 = 42 := by norm_num [M, Ar, C3H6]
  rw [m_veriga, hM]
  constructor
  · intro h; have : (n : ℝ) = 3000 := by linarith
    exact_mod_cast this
  · rintro rfl; norm_num

/-- Masa verige je n-kratnik mase enote.
trditev: KEM-SS-3/polimeri#p2-formula
besedilo: »$M_\mathrm{p} = n \cdot M_\mathrm{e}$« -/
theorem p2_formula (n : ℤ) (E : Snov) : M (veriga n E brez) = n * M E := m_veriga n E

/-- Masni delež klora v verigi z enim Cl na enoto je Ar(Cl)/M(enote), neodvisno od n.
trditev: KEM-SS-3/polimeri#p2-delez
besedilo: »$w(\mathrm{Cl}) = \dfrac{A_\mathrm{r}(\mathrm{Cl})}{M_\mathrm{r}}$ (en atom klora na enoto)« -/
theorem p2_delez (n : ℤ) (E : Snov) (hn : n ≠ 0) (h1 : E .Cl = 1) : (Ar .Cl * veriga n E brez .Cl) / M (veriga n E brez) = Ar .Cl / M E := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [m_veriga]; simp only [veriga, brez, h1]; push_cast
  rw [show Ar .Cl * ((n : ℝ) * 1 + 0) = n * Ar .Cl by ring, mul_div_mul_left _ _ hn']

example := p2_delez 1500 C2H3Cl (by decide) rfl

/-- Enota PVC ima iste atome kot kloroeten in molsko maso 62,5.
trditev: KEM-SS-3/polimeri#p2-enota
besedilo: »Ponavljajoča se enota $\mathrm{{-}CH_2{-}CHCl{-}}$ ima isto sestavo kot kloroeten: $2 \cdot 12 + 3 \cdot 1 + 35{,}5 = 62{,}5$, torej $M_\mathrm{e} = 62{,}5\,\mathrm{g/mol}$.« -/
theorem p2_enota :
    (∀ e, CH2CHCl e = C2H3Cl e) ∧ M CH2CHCl = 2 * 12 + 3 * 1 + 35.5 ∧ (2 * 12 + 3 * 1 + 35.5 : ℝ) = 62.5 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, CH2CHCl, C2H3Cl]

/-- Veriga iz 1500 enot PVC.
trditev: KEM-SS-3/polimeri#p2-masa
besedilo: »Molska masa verige: $1500 \cdot 62{,}5 = 93\,750$, torej $M_\mathrm{p} = 93\,750\,\mathrm{g/mol}$« -/
theorem p2_masa : M (veriga 1500 C2H3Cl brez) = 1500 * 62.5 ∧ (1500 * 62.5 : ℝ) = 93750 := by
  rw [m_veriga]; norm_num [M, Ar, C2H3Cl]

/-- Delež klora v enoti in v verigi iz 1500 enot je 0,568.
trditev: KEM-SS-3/polimeri#p2-klor
besedilo: »Masni delež klora je v vsaki enoti enak kot v celi verigi: $\dfrac{35{,}5}{62{,}5} = 0{,}568$, torej $56{,}8\,\%$.« -/
theorem p2_klor :
    Ar .Cl / M C2H3Cl = 35.5 / 62.5 ∧ (35.5 / 62.5 : ℝ) = 0.568 ∧ (0.568 : ℝ) = 56.8 / 100 ∧ (1500 * Ar .Cl) / (1500 * M C2H3Cl) = 0.568 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C2H3Cl]

/-- Molska masa verige PVC in delež klora, večji od polovice.
trditev: KEM-SS-3/polimeri#p2-odgovor
besedilo: »Odgovor: veriga ima molsko maso $93\,750\,\mathrm{g/mol}$; več kot polovica mase PVC je klor ($56{,}8\,\%$).« -/
theorem p2_odgovor : M (veriga 1500 C2H3Cl brez) = 93750 ∧ Ar .Cl / M C2H3Cl = 0.568 ∧ (1 : ℝ) / 2 < 0.568 := by
  rw [m_veriga]; norm_num [M, Ar, C2H3Cl]

/-- Enota poliestra ima atome diola in kisline brez dveh molekul vode, zato velja isto za molske mase.
trditev: KEM-SS-3/polimeri#p3-formula
besedilo: »$M_\mathrm{e} = M(\text{diol}) + M(\text{kislina}) - 2 \cdot M_\mathrm{v}$« -/
theorem p3_formula (E D K : Snov) (h : ∀ e, E e + 2 * H2O e = D e + K e) : M E = M D + M K - 2 * M H2O := by
  have q : ∀ e, (E e : ℝ) = D e + K e - 2 * H2O e := fun e => by have := h e; rw [eq_sub_iff_add_eq]; exact_mod_cast this
  simp only [M, q]; ring

example := p3_formula C10H8O4 C2H6O2 C8H6O4 (by intro e; cases e <;> rfl)

/-- Ohranitev kisika: iz n enot, vsaka iz enega diola in ene kisline, se sprosti dvakrat toliko vode; masi sta n · M.
trditev: KEM-SS-3/polimeri#p3-mnozine
besedilo: »$n_\mathrm{e} = \dfrac{m}{M_\mathrm{e}}$, $n_\mathrm{v} = 2 \cdot n_\mathrm{e}$, $m_\mathrm{v} = n_\mathrm{v} \cdot M_\mathrm{v}$« -/
theorem p3_mnozine (n v m mv : ℝ) (hm : m = n * M C10H8O4) (hmv : mv / M H2O = v) (o : Ohranitev [(n, C2H6O2), (n, C8H6O4)] [(n, C10H8O4), (v, H2O)]) :
    n = m / M C10H8O4 ∧ v = 2 * n ∧ mv = v * M H2O := by
  have h := o .O
  norm_num [mol, C2H6O2, C8H6O4, C10H8O4, H2O] at h
  have hM : M C10H8O4 ≠ 0 := by norm_num [M, Ar, C10H8O4]
  have hw : M H2O ≠ 0 := by norm_num [M, Ar, H2O]
  exact ⟨by rw [hm]; field_simp, by linarith, by rw [← hmv]; field_simp⟩

example := p3_mnozine 1 2 192 36 (by norm_num [M, Ar, C10H8O4]) (by norm_num [M, Ar, H2O]) (by intro e; cases e <;> norm_num [mol, C2H6O2, C8H6O4, C10H8O4, H2O])

/-- Diol in kislina dasta enoto C₁₀H₈O₄ in dve molekuli vode; molska masa enote na dva načina.
trditev: KEM-SS-3/polimeri#p3-enota
besedilo: »Zato se na enoto odcepita dve molekuli vode: $M_\mathrm{e} = 62 + 166 - 2 \cdot 18 = 192\,\mathrm{g/mol}$. Za preizkus: enota $\mathrm{C_{10}H_8O_4}$ ima $10 \cdot 12 + 8 \cdot 1 + 4 \cdot 16 = 192$« -/
theorem p3_enota : Urejena [(1, C2H6O2), (1, C8H6O4)] [(1, C10H8O4), (2, H2O)] ∧ M C2H6O2 = 62 ∧ M C8H6O4 = 166 ∧ M H2O = 18 ∧ (62 + 166 - 2 * 18 : ℝ) = 192 ∧ M C10H8O4 = 10 * 12 + 8 * 1 + 4 * 16 ∧ (10 * 12 + 8 * 1 + 4 * 16 : ℝ) = 192 := by
  refine ⟨by intro e; cases e <;> rfl, ?_⟩
  norm_num [M, Ar, C2H6O2, C8H6O4, C10H8O4, H2O]

/-- Množina enot v 24 g PET.
trditev: KEM-SS-3/polimeri#p3-n
besedilo: »Množina enot v plastenki: $n_\mathrm{e} = \dfrac{24\,\mathrm{g}}{192\,\mathrm{g/mol}} = 0{,}125\,\mathrm{mol}$.« -/
theorem p3_n (n : ℝ) (h1 : n * M C10H8O4 = 24) :
    n = 24 / 192 ∧ n = 0.125 := by
  try norm_num [abs_lt, M, Ar, C10H8O4] at h1
  have k1 : n = 24/192 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C10H8O4]

example := p3_n (24/192) (by norm_num [abs_lt, M, Ar, C10H8O4])

/-- Masa odcepljene vode iz 24 g PET (dve molekuli na enoto) in napačni račun z eno vezjo na enoto.
trditev: KEM-SS-3/polimeri#p3-voda
besedilo: »$n_\mathrm{v} = 2 \cdot 0{,}125\,\mathrm{mol} = 0{,}25\,\mathrm{mol}$ in $m_\mathrm{v} = 0{,}25\,\mathrm{mol} \cdot 18\,\mathrm{g/mol} = 4{,}5\,\mathrm{g}$. Ko je nastal PET za plastenko, se je odcepilo $4{,}5\,\mathrm{g}$ vode. Če dobiš $2{,}25\,\mathrm{g}$, si pozabil, da sta v vsaki enoti dve estrski vezi.« -/
theorem p3_voda (n v m : ℝ) (h1 : n * M C10H8O4 = 24) (h2 : v = 2 * n) (h3 : m = v * M H2O) :
    v = 2 * 0.125 ∧ v = 0.25 ∧ m = 0.25 * 18 ∧ m = 4.5 ∧ n * M H2O = 2.25 ∧ n * M H2O ≠ m := by
  try norm_num [abs_lt, M, Ar, C10H8O4, H2O] at h1
  have k1 : n = 24/192 := by linarith
  subst k1
  try norm_num [abs_lt, M, Ar, C10H8O4, H2O] at h2
  have k2 : v = 2 * (24/192) := by linarith
  subst k2
  try norm_num [abs_lt, M, Ar, C10H8O4, H2O] at h3
  have k3 : m = (2 * (24/192)) * 18 := by linarith
  subst k3
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C10H8O4, H2O]

example := p3_voda (24/192) (2 * (24/192)) ((2 * (24/192)) * 18) (by norm_num [abs_lt, M, Ar, C10H8O4, H2O]) (by norm_num [abs_lt, M, Ar, C10H8O4, H2O]) (by norm_num [abs_lt, M, Ar, C10H8O4, H2O])

/-! ## Pogoste napake in povzetek -/

/-- Ogljik v –[CH₂=CH₂]ₙ– bi imel dva H, dvojno vez in vez do sosednje enote: 5 namesto 4; z enojno vezjo jih ima 4.
trditev: KEM-SS-3/polimeri#napaka-dvojna
besedilo: »Zapis $\mathrm{{-}[CH_2{=}CH_2]_n{-}}$ je napačen: ogljik bi imel pet vezi« -/
theorem napaka_dvojna (h s : ℕ) (hh : h = 2) (hs : s = 1) : h + 2 + s = 5 ∧ h + 2 + s ≠ 4 ∧ h + 1 + s = 4 := by subst hh hs; decide

example := napaka_dvojna 2 1 rfl rfl

/-- Iz n mol propena s skupno maso 84 kg nastanejo verige iz k enot (n/k mol) s skupno maso 84 kg.
trditev: KEM-SS-3/polimeri#napaka-voda
besedilo: »Iz $84\,\mathrm{kg}$ propena dobiš $84\,\mathrm{kg}$ polipropena« -/
theorem napaka_voda (k : ℤ) (n : ℝ) (hk : k ≠ 0) (h : n * M C3H6 = 84000) : n / k * M (veriga k C3H6 brez) = 84000 := by
  have : (k : ℝ) ≠ 0 := by exact_mod_cast hk
  rw [m_veriga, ← h]; field_simp

example := napaka_voda 1000 2000 (by decide) (by norm_num [M, Ar, C3H6])

/-- Enota najlona 6,6 ima 226 g/mol, vsota monomerov 262 g/mol.
trditev: KEM-SS-3/polimeri#napaka-najlon
besedilo: »Pri najlonu deliš z maso enote $226\,\mathrm{g/mol}$ ($116 + 146 - 2 \cdot 18$), ne z $262\,\mathrm{g/mol}$, ker v verigi ni odcepljene vode« -/
theorem napaka_najlon :
    M NH_CH2_6NHCO_CH2_4CO = 226 ∧ M H2N_CH2_6NH2 = 116 ∧ M HOOC_CH2_4COOH = 146 ∧ (116 + 146 - 2 * 18 : ℝ) = 226 ∧ (116 + 146 : ℝ) = 262 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, NH_CH2_6NHCO_CH2_4CO, H2N_CH2_6NH2, HOOC_CH2_4COOH]

/-- Zveza velja v obe smeri: n = Mp/Me natanko tedaj, ko je Mp = n · Me.
trditev: KEM-SS-3/polimeri#povzetek-n
besedilo: »Stopnja polimerizacije $n = \dfrac{M_\mathrm{p}}{M_\mathrm{e}}$.« -/
theorem povzetek_n (n Mp Me : ℝ) (h : Me ≠ 0) : n = Mp / Me ↔ Mp = n * Me := by rw [eq_div_iff h, eq_comm]

example := povzetek_n 1 1 1 one_ne_zero

/-- Vsota delov –CH₂–CHX– je za vsako skupino X ista kot v monomeru CH₂=CHX.
trditev: KEM-SS-3/polimeri#povzetek-adicija
besedilo: »Adicijska polimerizacija: monomer z dvojno vezjo $\mathrm{C{=}C}$ ($\mathrm{CH_2{=}CHX}$), dvojna vez se odpre, stranskega produkta ni; enota ima formulo monomera« -/
theorem povzetek_adicija (X : Snov) : ∀ e, enota X e = C2H3 e + X e := by intro e; cases e <;> simp [enota, CH2, CH, C2H3] <;> ring

/-- Enota je lažja od vsote monomerov natanko za maso v odcepljenih molekul vode, če se je kakšna odcepila.
trditev: KEM-SS-3/polimeri#povzetek-lazja
besedilo: »Pri polikondenzaciji je enota lažja od vsote monomerov za odcepljeno vodo.« -/
theorem povzetek_lazja (E D K : Snov) (v : ℤ) (hv : 0 < v) (h : ∀ e, E e + v * H2O e = D e + K e) : M D + M K - M E = v * M H2O ∧ M E < M D + M K := by
  have q : ∀ e, (E e : ℝ) = D e + K e - v * H2O e := fun e => by have := h e; rw [eq_sub_iff_add_eq]; exact_mod_cast this
  have hM : M H2O = 18 := by norm_num [M, Ar, H2O]
  have a : M D + M K - M E = v * M H2O := by simp only [M, q]; ring
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  exact ⟨a, by rw [hM] at a; linarith⟩

example := povzetek_lazja C10H8O4 C2H6O2 C8H6O4 2 (by decide) (by intro e; cases e <;> rfl)

/-! ## Bolj natančno -/

/-- Atomska ekonomičnost: masa n enot deljena z maso vseh monomerov; n se krajša.
trditev: KEM-SS-3/polimeri#e-at
besedilo: »$$E_\mathrm{at} = \frac{M_\mathrm{e}}{M(\text{diol}) + M(\text{kislina})}$$« -/
theorem e_at (n Me Md Mk : ℝ) (hn : n ≠ 0) : (n * Me) / (n * Md + n * Mk) = Me / (Md + Mk) := by rw [← mul_add, mul_div_mul_left _ _ hn]

example := e_at 1 192 62 166 one_ne_zero

/-- Atomska ekonomičnost pri PET.
trditev: KEM-SS-3/polimeri#e-at-pet
besedilo: »$$E_\mathrm{at} = \frac{192}{62 + 166} \approx 0{,}842$$« -/
theorem e_at_pet :
    M C10H8O4 / (M C2H6O2 + M C8H6O4) = 192 / (62 + 166) ∧ |(192 / (62 + 166) : ℝ) - 0.842| < 0.0005 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C10H8O4, C2H6O2, C8H6O4]

/-- 84,2 %; preostanek je natanko masa dveh molekul vode.
trditev: KEM-SS-3/polimeri#e-at-voda
besedilo: »Torej $84{,}2\,\%$; ostalo je voda.« -/
theorem e_at_voda :
    |(192 / (62 + 166) * 100 : ℝ) - 84.2| < 0.05 ∧ 1 - M C10H8O4 / (M C2H6O2 + M C8H6O4) = 2 * M H2O / (M C2H6O2 + M C8H6O4) := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C10H8O4, C2H6O2, C8H6O4, H2O]

/-! ## Preveri se -/

/-- Enota PVC (62,5) je težja od enote polipropena (42); Cl 35,5, CH₃ 15.
trditev: KEM-SS-3/polimeri#kviz-pvc
besedilo: »PVC ima namesto vodika atom klora ($35{,}5$), polipropen skupino $\mathrm{CH_3}$ ($15$). Enota PVC ($62{,}5\,\mathrm{g/mol}$) je težja od enote polipropena ($42\,\mathrm{g/mol}$).« -/
theorem kviz_pvc :
    Ar .Cl = 35.5 ∧ M CH3 = 15 ∧ M C2H3Cl = 62.5 ∧ M C3H6 = 42 ∧ M C3H6 < M C2H3Cl := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, CH3, C2H3Cl, C3H6]

/-- Enota najlona 6,6 vsebuje ostanka obeh monomerov: skupaj 226 g/mol.
trditev: KEM-SS-3/polimeri#kviz-najlon-enota
besedilo: »a enota najlona še vedno vsebuje oba velika monomera ($226\,\mathrm{g/mol}$« -/
theorem kviz_najlon_enota : (∀ e, NH_CH2_6NHCO_CH2_4CO e = NH_CH2_6NH e + CO_CH2_4CO e) ∧ M NH_CH2_6NHCO_CH2_4CO = 226 := by
  refine ⟨by intro e; cases e <;> rfl, ?_⟩
  norm_num [M, Ar, NH_CH2_6NHCO_CH2_4CO]

/-- Enote po naraščajoči molski masi.
trditev: KEM-SS-3/polimeri#kviz-enote
besedilo: »Enote: polieten $28$, polipropen $42$, PVC $62{,}5$, najlon 6,6 $226\,\mathrm{g/mol}$.« -/
theorem kviz_enote :
    M C2H4 = 28 ∧ M C3H6 = 42 ∧ M C2H3Cl = 62.5 ∧ M NH_CH2_6NHCO_CH2_4CO = 226 ∧ (28 : ℝ) < 42 ∧ (42 : ℝ) < 62.5 ∧ (62.5 : ℝ) < 226 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C2H4, C3H6, C2H3Cl, NH_CH2_6NHCO_CH2_4CO]

/-- Napačno deljenje z 262 da približno 86, ne 100.
trditev: KEM-SS-3/polimeri#kviz-86
besedilo: »Deliš z $262\,\mathrm{g/mol}$ in pozabiš na odcepljeno vodo. Enota ima $226\,\mathrm{g/mol}$.« -/
theorem kviz_86 :
    M H2N_CH2_6NH2 + M HOOC_CH2_4COOH = 262 ∧ |(22600 / 262 : ℝ) - 86| < 0.5 ∧ (22600 / 262 : ℝ) ≠ 100 ∧ M NH_CH2_6NHCO_CH2_4CO = 226 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, H2N_CH2_6NH2, HOOC_CH2_4COOH, NH_CH2_6NHCO_CH2_4CO]

/-- Napačno deljenje le z maso diamina da približno 195, ne 100.
trditev: KEM-SS-3/polimeri#kviz-195
besedilo: »Deliš le z maso diamina. V enoti sta oba monomera.« -/
theorem kviz_195 :
    |22600 / M H2N_CH2_6NH2 - 195| < 0.5 ∧ 22600 / M H2N_CH2_6NH2 ≠ 100 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, H2N_CH2_6NH2]

/-- Stopnja polimerizacije najlona 6,6 iz ohranitve mase pri odcepu dveh molekul vode.
trditev: KEM-SS-3/polimeri#kviz-najlon
besedilo: »$M_\mathrm{e} = 116 + 146 - 36 = 226\,\mathrm{g/mol}$ in $n = \dfrac{22\,600}{226} = 100$.« -/
theorem kviz_najlon (E n : ℝ) (h1 : E + 2 * 18 = 116 + 146) (h2 : n * E = 22600) :
    E = 116 + 146 - 36 ∧ E = 226 ∧ n = 22600 / 226 ∧ n = 100 := by
  try norm_num [abs_lt] at h1
  have k1 : E = 226 := by linarith
  subst k1
  try norm_num [abs_lt] at h2
  have k2 : n = 22600/226 := by linarith
  subst k2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_najlon (226) (22600/226) (by norm_num [abs_lt]) (by norm_num [abs_lt])

/-- Napačno odšteta voda: od vsakih 42 g ostane 24 g, iz 84 kg le 48 kg namesto 84 kg.
trditev: KEM-SS-3/polimeri#kviz-48
besedilo: »Odšteješ vodo za vsako molekulo propena, kot pri polikondenzaciji. Pri adiciji stranskega produkta ni.« -/
theorem kviz_48 :
    M C3H6 - M H2O = 24 ∧ 84 * (M C3H6 - M H2O) / M C3H6 = 48 ∧ (48 : ℝ) ≠ 84 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C3H6, H2O]

/-- Množina propena v 84 000 g.
trditev: KEM-SS-3/polimeri#kviz-moli
besedilo: »To je množina propena v molih ($\frac{84\,000\,\mathrm{g}}{42\,\mathrm{g/mol}} = 2000\,\mathrm{mol}$), ne masa.« -/
theorem kviz_moli (n : ℝ) (h1 : n * M C3H6 = 84000) :
    n = 84000 / 42 ∧ n = 2000 := by
  try norm_num [abs_lt, M, Ar, C3H6] at h1
  have k1 : n = 84000/42 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C3H6]

example := kviz_moli (84000/42) (by norm_num [abs_lt, M, Ar, C3H6])

/-- Obrnjeni ulomek da 0,00033 namesto 3000.
trditev: KEM-SS-3/polimeri#kviz-obrnjen
besedilo: »Ulomek si obrnil: $n = \dfrac{M_\mathrm{p}}{M_\mathrm{m}}$.« -/
theorem kviz_obrnjen :
    |M C8H8 / 312000 - 0.00033| < 0.000005 ∧ M C8H8 / 312000 ≠ 3000 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C8H8]

/-- Stopnja polimerizacije polistirena.
trditev: KEM-SS-3/polimeri#kviz-stiren
besedilo: »$n = \dfrac{312\,000\,\mathrm{g/mol}}{104\,\mathrm{g/mol}} = 3000$« -/
theorem kviz_stiren (n : ℝ) (h1 : n * M C8H8 = 312000) :
    n = 312000 / 104 ∧ n = 3000 := by
  try norm_num [abs_lt, M, Ar, C8H8] at h1
  have k1 : n = 312000/104 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C8H8]

example := kviz_stiren (312000/104) (by norm_num [abs_lt, M, Ar, C8H8])

/-- Delež vodika v C₂H₄ je 14,3 %.
trditev: KEM-SS-3/polimeri#kviz-vodik
besedilo: »To je masni delež vodika.« -/
theorem kviz_vodik :
    |4 * Ar .H / M C2H4 * 100 - 14.3| < 0.05 := by
  norm_num [abs_lt, M, Ar, C2H4]

/-- V verigi (CH₂CH₂)ₙ je H dvakrat toliko kot C, zato (za n ≠ 0) števili nista enaki.
trditev: KEM-SS-3/polimeri#kviz-dva-h
besedilo: »Atomov C in H ni enako: na vsak ogljik prideta dva vodika« -/
theorem kviz_dva_h (n : ℤ) (hn : n ≠ 0) : veriga n C2H4 brez .H = 2 * veriga n C2H4 brez .C ∧ veriga n C2H4 brez .H ≠ veriga n C2H4 brez .C := by
  simp only [veriga, brez, C2H4]; omega

example := kviz_dva_h 1 one_ne_zero

/-- Delež ogljika v verigi je za vsak n ≠ 0 enak 24/28 ≈ 0,857.
trditev: KEM-SS-3/polimeri#kviz-ogljik
besedilo: »Delež ni odvisen od $n$, zato računaš z eno enoto $\mathrm{C_2H_4}$: $w(\mathrm{C}) = \dfrac{2 \cdot 12}{28} \approx 0{,}857 = 85{,}7\,\%$.« -/
theorem kviz_ogljik (n : ℤ) (hn : n ≠ 0) : Ar .C * veriga n C2H4 brez .C / M (veriga n C2H4 brez) = 2 * 12 / 28 ∧ |(2 * 12 / 28 : ℝ) - 0.857| < 0.0005 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  have hM : M C2H4 = 28 := by norm_num [M, Ar, C2H4]
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [m_veriga, hM]; simp only [veriga, brez, C2H4, Ar]; push_cast; field_simp; norm_num

example := kviz_ogljik 1 one_ne_zero

/-- Izopren in enota kavčuka imata iste atome: štiri C v verigi in skupino CH₃.
trditev: KEM-SS-3/polimeri#kviz-izopren
besedilo: »Štirje ogljiki verige in skupina $\mathrm{CH_3}$ ostanejo« -/
theorem kviz_izopren : (∀ e, CH2C_CH3_CHCH2 e = C5H8 e) ∧ ∀ e, C5H8 e = C4H5 e + CH3 e := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Teflonska enota CF₂–CF₂ ima iste atome kot monomer C₂F₄.
trditev: KEM-SS-3/polimeri#kviz-teflon
besedilo: »Teflon $\mathrm{{-}[CF_2{-}CF_2]_n{-}}$ nastane z adicijsko polimerizacijo tetrafluoroetena« -/
theorem kviz_teflon : Urejena [(1, C2F4)] [(1, CF2CF2)] := by
  (intro e; cases e <;> rfl)

end Evklid.Lekcije.KEM_SS_3.Polimeri
