/-
vir: content/lessons/KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine.md
sha256: 91c238b83061ff06da4fd8adc9aaf26469def843b5b3382e884f05b422d4a437
Model: delec je preslikava elementov v število atomov; enačba je urejena, če ohranja atome. Relativne atomske mase so iz lekcije (C 12, H 1, O 16); za N je vzeta običajna 14, s katero se
molski masi glicina (75) in alanina (89) ujemata s podatkoma lekcije. Mase so v g, množine v mol, molske mase v g/mol, energije v kJ; enote so izpuščene. Znak ≈ in zapisana decimalna
mesta pomenijo odstopanje, manjše od polovice zadnjega mesta. Obroč in vezi (α, β) niso modelirani.
Ni v Leanu: zgradba obročev in formul (Fischer, Haworth), vrste vezi, topnost, prebava, preskusi (Fehling, jodovica, biuret), denaturacija in ravni zgradbe beljakovin, tališča maščob,
izmerjene energijske vrednosti, imena, risbe, simulacija, prispodobe in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.OgljikoviHidratiLipidiBeljakovine

/-- Kemijski elementi lekcije (R, R1: ostanka verige) in naboj `q`. -/
inductive El | H | C | O | N | R | R1 | q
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

/-- CHO(CHOH)4CH2OH -/
def CHO_CHOH_4CH2OH : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0

/-- C6H12O6 -/
def C6H12O6 : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0

/-- CH2OHCO(CHOH)3CH2OH -/
def CH2OHCO_CHOH_3CH2OH : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0

/-- C12H22O11 -/
def C12H22O11 : Snov | .C => 12 | .H => 22 | .O => 11 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- C6H10O5 -/
def C6H10O5 : Snov | .C => 6 | .H => 10 | .O => 5 | _ => 0

/-- C3H5(OH)3 -/
def C3H5_OH_3 : Snov | .C => 3 | .H => 8 | .O => 3 | _ => 0

/-- C17H35COOH -/
def C17H35COOH : Snov | .C => 18 | .H => 36 | .O => 2 | _ => 0

/-- (C17H35COO)3C3H5 -/
def x_C17H35COO_3C3H5 : Snov | .C => 57 | .H => 110 | .O => 6 | _ => 0

/-- COOH -/
def COOH : Snov | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- NH2 -/
def NH2 : Snov | .N => 1 | .H => 2 | _ => 0

/-- CONH -/
def CONH : Snov | .C => 1 | .O => 1 | .N => 1 | .H => 1 | _ => 0

/-- CHO -/
def CHO : Snov | .C => 1 | .H => 1 | .O => 1 | _ => 0

/-- CHOH -/
def CHOH : Snov | .C => 1 | .H => 2 | .O => 1 | _ => 0

/-- CH2OH -/
def CH2OH : Snov | .C => 1 | .H => 3 | .O => 1 | _ => 0

/-- C57H110O6 -/
def C57H110O6 : Snov | .C => 57 | .H => 110 | .O => 6 | _ => 0

/-- C2H5NO2 -/
def C2H5NO2 : Snov | .C => 2 | .H => 5 | .N => 1 | .O => 2 | _ => 0

/-- C3H7NO2 -/
def C3H7NO2 : Snov | .C => 3 | .H => 7 | .N => 1 | .O => 2 | _ => 0

/-- C5H10N2O3 -/
def C5H10N2O3 : Snov | .C => 5 | .H => 10 | .N => 2 | .O => 3 | _ => 0

/-- C4H8N2O3 -/
def C4H8N2O3 : Snov | .C => 4 | .H => 8 | .N => 2 | .O => 3 | _ => 0

/-- ROH -/
def ROH : Snov | .R => 1 | .O => 1 | .H => 1 | _ => 0

/-- R'OH -/
def R1OH : Snov | .R1 => 1 | .O => 1 | .H => 1 | _ => 0

/-- ROR' -/
def ROR1 : Snov | .R => 1 | .O => 1 | .R1 => 1 | _ => 0

/-- RCOOH -/
def RCOOH : Snov | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- RCOOR' -/
def RCOOR1 : Snov | .R => 1 | .C => 1 | .O => 2 | .R1 => 1 | _ => 0

/-- R'NH2 -/
def R1NH2 : Snov | .R1 => 1 | .N => 1 | .H => 2 | _ => 0

/-- RCONHR' -/
def RCONHR1 : Snov | .R => 1 | .C => 1 | .O => 1 | .N => 1 | .H => 1 | .R1 => 1 | _ => 0

/-- Relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ | .H => 1 | .C => 12 | .O => 16 | .N => 14 | _ => 0

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := Ar .H * f .H + Ar .C * f .C + Ar .O * f .O + Ar .N * f .N

/-! ## Razlaga -/

/-- Glukoza CHO–(CHOH)₄–CH₂OH in fruktoza CH₂OH–CO–(CHOH)₃–CH₂OH imata obe sestavo C₆H₁₂O₆.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#glukoza-fruktoza
besedilo: »**Fruktoza** (sadni sladkor) ima isto formulo« -/
theorem glukoza_fruktoza : (∀ e, CHO_CHOH_4CH2OH e = C6H12O6 e) ∧ ∀ e, CH2OHCO_CHOH_3CH2OH e = C6H12O6 e := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Molska masa saharoze iz dveh monosaharidov brez vode in iz formule C₁₂H₂₂O₁₁.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#saharoza-masa
besedilo: »$342\,\mathrm{g/mol}$. Seštej obe molekuli in odštej vodo, ki se odcepi: $180 + 180 - 18 = 342$.« -/
theorem saharoza_masa : Urejena [(2, C6H12O6)] [(1, C12H22O11), (1, H2O)] ∧ M C6H12O6 = 180 ∧ M H2O = 18 ∧ (180 + 180 - 18 : ℝ) = 342 ∧ M C12H22O11 = 342 := by
  refine ⟨by intro e; cases e <;> rfl, ?_⟩
  norm_num [M, Ar, C6H12O6, H2O, C12H22O11]

/-- Iz n glukoz nastane ravna veriga (n enot C₆H₁₀O₅ s koncema H in OH) in n − 1 molekul vode; pri n = 5 štiri.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#voda-pet-glukoz
besedilo: »Štiri, ena za vsako vez.« -/
theorem voda_pet_glukoz : (∀ n : ℤ, Urejena [(n, C6H12O6)] [(1, fun e => n * C6H10O5 e + H2O e), (n - 1, H2O)]) ∧ (5 - 1 : ℤ) = 4 := by
  refine ⟨fun n e => ?_, by norm_num⟩
  cases e <;> simp [skupaj, C6H12O6, C6H10O5, H2O] <;> ring

/-- Glicerol in tri molekule stearinske kisline dasta tristearin in tri molekule vode.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#triglicerid-voda
besedilo: »Tri, ena za vsako estrsko vez.« -/
theorem triglicerid_voda : Urejena [(1, C3H5_OH_3), (3, C17H35COOH)] [(1, x_C17H35COO_3C3H5), (3, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Skupini COOH in NH₂ dasta CO–NH in vodo.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#peptidna-voda
besedilo: »Skupina $\mathrm{{-}COOH}$ ene aminokisline reagira s skupino $\mathrm{{-}NH_2}$ naslednje« -/
theorem peptidna_voda : Urejena [(1, COOH), (1, NH2)] [(1, CONH), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- 37 kJ/g je več kot dvakrat 17 kJ/g.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#dvakrat-energija
besedilo: »Drugič: gram maščobe da več kot dvakrat toliko energije kot gram sladkorja.« -/
theorem dvakrat_energija :
    (2 * 17 : ℝ) < 37 := by
  norm_num [abs_lt]

/-- V glukozi je kisikov toliko kot ogljikov, v skupinah CHO, CHOH in CH₂OH po eden na ogljik.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#glukoza-kisik
besedilo: »Glukoza ima na vsakem ogljiku že po en kisik« -/
theorem glukoza_kisik : C6H12O6 .O = C6H12O6 .C ∧ ∀ f ∈ [CHO, CHOH, CH2OH], f .C = 1 ∧ f .O = 1 := by
  refine ⟨rfl, ?_⟩
  simp [CHO, CHOH, CH2OH]

example := glukoza_kisik.2 CHO (by simp)

/-! ## Rešeni primeri -/

/-- Masni delež kisika v poljubni množini n ≠ 0 spojine z x = f(O) atomi O v molekuli.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-formula
besedilo: »$w(\mathrm{O}) = \dfrac{x \cdot A_\mathrm{r}(\mathrm{O})}{M_\mathrm{r}}$, kjer je $x$ število atomov kisika v molekuli.« -/
theorem p1_formula (n : ℝ) (f : Snov) (hn : n ≠ 0) : (n * (f .O * Ar .O)) / (n * M f) = f .O * Ar .O / M f :=
  mul_div_mul_left _ _ hn

example := p1_formula 1 C6H12O6 one_ne_zero

/-- Relativna molekulska masa glukoze.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-glukoza
besedilo: »Relativna molekulska masa glukoze: $6 \cdot 12 + 12 \cdot 1 + 6 \cdot 16 = 180$.« -/
theorem p1_glukoza :
    M C6H12O6 = 6 * 12 + 12 * 1 + 6 * 16 ∧ (6 * 12 + 12 * 1 + 6 * 16 : ℝ) = 180 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C6H12O6]

/-- Masni delež kisika v glukozi.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-delez-glukoza
besedilo: »Masni delež kisika v glukozi: $\dfrac{6 \cdot 16}{180} \approx 0{,}533$, torej $53{,}3\,\%$.« -/
theorem p1_delez_glukoza :
    6 * Ar .O / M C6H12O6 = 6 * 16 / 180 ∧ |(6 * 16 / 180 : ℝ) - 0.533| < 0.0005 ∧ |(6 * 16 / 180 * 100 : ℝ) - 53.3| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C6H12O6]

/-- Relativna molekulska masa tristearina.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-tristearin
besedilo: »Relativna molekulska masa tristearina: $57 \cdot 12 + 110 \cdot 1 + 6 \cdot 16 = 890$.« -/
theorem p1_tristearin :
    M C57H110O6 = 57 * 12 + 110 * 1 + 6 * 16 ∧ (57 * 12 + 110 * 1 + 6 * 16 : ℝ) = 890 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C57H110O6]

/-- Masni delež kisika v tristearinu.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-delez-tristearin
besedilo: »Masni delež kisika v tristearinu: $\dfrac{6 \cdot 16}{890} \approx 0{,}108$, torej $10{,}8\,\%$« -/
theorem p1_delez_tristearin :
    6 * Ar .O / M C57H110O6 = 6 * 16 / 890 ∧ |(6 * 16 / 890 : ℝ) - 0.108| < 0.0005 ∧ |(6 * 16 / 890 * 100 : ℝ) - 10.8| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C57H110O6]

/-- Deleža kisika v odstotkih.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p1-odgovor
besedilo: »glukoza ima $53{,}3\,\%$ kisika, tristearin le $10{,}8\,\%$« -/
theorem p1_odgovor :
    |6 * Ar .O / M C6H12O6 * 100 - 53.3| < 0.05 ∧ |6 * Ar .O / M C57H110O6 * 100 - 10.8| < 0.05 ∧ 6 * Ar .O / M C57H110O6 < 6 * Ar .O / M C6H12O6 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C6H12O6, C57H110O6]

/-- Masa ogljikovih hidratov: energija je masa krat 17 kJ/g.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p2-ogljikovi-hidrati
besedilo: »Iz ogljikovih hidratov: $m_\mathrm{OH} = \dfrac{12\,000\,\mathrm{kJ}}{17\,\mathrm{kJ/g}} \approx 705{,}9\,\mathrm{g}$. Delimo, ker $e$ pove, koliko energije da en gram.« -/
theorem p2_ogljikovi_hidrati (m : ℝ) (h1 : m * 17 = 12000) :
    m = 12000 / 17 ∧ |m - 705.9| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : m = 12000/17 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_ogljikovi_hidrati (12000/17) (by norm_num [abs_lt])

/-- Masa maščob: energija je masa krat 37 kJ/g.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p2-mascobe
besedilo: »Iz maščob: $m_\mathrm{M} = \dfrac{12\,000\,\mathrm{kJ}}{37\,\mathrm{kJ/g}} \approx 324{,}3\,\mathrm{g}$.« -/
theorem p2_mascobe (m : ℝ) (h1 : m * 37 = 12000) :
    m = 12000 / 37 ∧ |m - 324.3| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : m = 12000/37 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p2_mascobe (12000/37) (by norm_num [abs_lt])

/-- Razlika zaokroženih mas, enako zaokrožena je tudi natančna razlika.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p2-razlika
besedilo: »Razlika: $705{,}9\,\mathrm{g} - 324{,}3\,\mathrm{g} = 381{,}6\,\mathrm{g}$.« -/
theorem p2_razlika :
    (705.9 - 324.3 : ℝ) = 381.6 ∧ |(12000 / 17 - 12000 / 37 : ℝ) - 381.6| < 0.05 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Masi in razlika na cel gram; razlika je manjša od 382 g.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p2-odgovor
besedilo: »z ogljikovimi hidrati bi potreboval okoli $706\,\mathrm{g}$ hrane na dan, z maščobami okoli $324\,\mathrm{g}$; razlika je skoraj $382\,\mathrm{g}$ na dan.« -/
theorem p2_odgovor :
    |(12000 / 17 : ℝ) - 706| < 0.5 ∧ |(12000 / 37 : ℝ) - 324| < 0.5 ∧ |(12000 / 17 - 12000 / 37 : ℝ) - 382| < 0.5 ∧ (12000 / 17 - 12000 / 37 : ℝ) < 382 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Dipeptid ima atome obeh aminokislin brez ene vode, zato velja isto za molske mase (za poljubni A in B).
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-formula
besedilo: »$M(\text{dipeptid}) = M(\mathrm{Gly}) + M(\mathrm{Ala}) - M(\mathrm{H_2O})$« -/
theorem p3_formula (A B D : Snov) (h : ∀ e, D e + H2O e = A e + B e) : M D = M A + M B - M H2O := by
  have q : ∀ e, (D e : ℝ) = A e + B e - H2O e := fun e => by have := h e; rw [eq_sub_iff_add_eq]; exact_mod_cast this
  simp only [M, q]; ring

example := p3_formula C2H5NO2 C3H7NO2 C5H10N2O3 (by intro e; cases e <;> rfl)

/-- Pri hidrolizi se množina porabljene vode n_v ujema z množino dipeptida n (ohranitev kisika in dušika), masa vode je n·M(H₂O).
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-formula-mnozina
besedilo: »$n = \dfrac{m_\mathrm{d}}{M(\text{dipeptid})}$, $m(\mathrm{H_2O}) = n \cdot M(\mathrm{H_2O})$« -/
theorem p3_formula_mnozina (n nv a b md mv Md : ℝ) (hM : Md ≠ 0) (hd : md = n * Md) (hv : mv / M H2O = nv)
    (o : Ohranitev [(n, C5H10N2O3), (nv, H2O)] [(a, C2H5NO2), (b, C3H7NO2)]) : n = md / Md ∧ mv = n * M H2O := by
  have h1 := o .N
  have h2 := o .O
  simp [mol, C5H10N2O3, H2O, C2H5NO2, C3H7NO2] at h1 h2
  have hn : nv = n := by linarith
  have hw : M H2O ≠ 0 := by norm_num [M, Ar, H2O]
  exact ⟨by rw [hd]; field_simp, by rw [← hn, ← hv]; field_simp⟩

example := p3_formula_mnozina 1 1 1 1 146 18 146 (by norm_num) (by norm_num) (by norm_num [M, Ar, H2O]) (by intro e; cases e <;> norm_num [mol, C5H10N2O3, H2O, C2H5NO2, C3H7NO2])

/-- Molska masa dipeptida iz glicina in alanina.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-masa-dipeptida
besedilo: »Ob nastanku peptidne vezi se odcepi ena voda, zato: $M(\text{dipeptid}) = 75 + 89 - 18 = 146\,\mathrm{g/mol}$.« -/
theorem p3_masa_dipeptida :
    M C2H5NO2 = 75 ∧ M C3H7NO2 = 89 ∧ (75 + 89 - 18 : ℝ) = 146 ∧ M C5H10N2O3 = 146 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C2H5NO2, C3H7NO2, C5H10N2O3]

/-- Množina 2,92 g dipeptida.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-mnozina
besedilo: »Množina dipeptida: $n = \dfrac{2{,}92\,\mathrm{g}}{146\,\mathrm{g/mol}} = 0{,}0200\,\mathrm{mol}$.« -/
theorem p3_mnozina (n : ℝ) (h1 : n * M C5H10N2O3 = 2.92) :
    n = 2.92 / 146 ∧ n = 0.0200 := by
  try norm_num [abs_lt, M, Ar, C5H10N2O3] at h1
  have k1 : n = (292/100)/146 := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C5H10N2O3]

example := p3_mnozina (2.92/146) (by norm_num [abs_lt, M, Ar, C5H10N2O3])

/-- Ohranitev atomov: vsaka molekula dipeptida porabi eno molekulo vode (in da po eno molekulo glicina in alanina).
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-voda
besedilo: »Hidroliza pretrga eno peptidno vez, zato se na vsako molekulo dipeptida porabi ena molekula vode: $n(\mathrm{H_2O}) = 0{,}0200\,\mathrm{mol}$.« -/
theorem p3_voda (a b c d : ℝ) : Ohranitev [(a, C5H10N2O3), (b, H2O)] [(c, C2H5NO2), (d, C3H7NO2)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hN := h .N
    have hO := h .O
    simp [mol, C5H10N2O3, H2O, C2H5NO2, C3H7NO2] at hC hH hN hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1, h2⟩ e
    cases e <;> simp [mol, C5H10N2O3, H2O, C2H5NO2, C3H7NO2] <;> linarith

/-- Mase vode, glicina in alanina ter ohranitev mase.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#p3-izid
besedilo: »$m(\mathrm{H_2O}) = 0{,}0200\,\mathrm{mol} \cdot 18\,\mathrm{g/mol} = 0{,}360\,\mathrm{g}$. Nastane $0{,}0200 \cdot 75 = 1{,}50\,\mathrm{g}$ glicina in $0{,}0200 \cdot 89 = 1{,}78\,\mathrm{g}$ alanina, skupaj $3{,}28\,\mathrm{g}$. To je ravno $2{,}92\,\mathrm{g} + 0{,}360\,\mathrm{g}$: masa se ohrani. Pri hidrolizi se porabi $0{,}360\,\mathrm{g}$ vode.« -/
theorem p3_izid (n : ℝ) (h1 : n * 146 = 2.92) :
    n * 18 = 0.360 ∧ n * 75 = 1.50 ∧ n * 89 = 1.78 ∧ (1.50 + 1.78 : ℝ) = 3.28 ∧ (3.28 : ℝ) = 2.92 + 0.360 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (292/100)/146 := by linarith
  subst k1
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_izid (2.92/146) (by norm_num [abs_lt])

/-! ## Pogoste napake -/

/-- Dva glicina brez ene vode: 132, ne 150.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#napaka-dipeptid
besedilo: »Za vsako vez odštej $18\,\mathrm{g/mol}$: dipeptid iz dveh glicinov ima $75 + 75 - 18 = 132\,\mathrm{g/mol}$, ne $150\,\mathrm{g/mol}$« -/
theorem napaka_dipeptid : Urejena [(2, C2H5NO2)] [(1, C4H8N2O3), (1, H2O)] ∧ (75 + 75 - 18 : ℝ) = 132 ∧ M C4H8N2O3 = 132 ∧ (75 + 75 : ℝ) = 150 ∧ M C4H8N2O3 ≠ 150 := by
  refine ⟨by intro e; cases e <;> rfl, ?_⟩
  norm_num [M, Ar, C4H8N2O3]

/-- Glikozidna, estrska in peptidna vez: pri vsaki nastane ena voda (R in R1 poljubna ostanka).
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#voda-pri-vezeh
besedilo: »Pri vsaki vezi med gradniki se odcepi voda« -/
theorem voda_pri_vezeh : Urejena [(1, ROH), (1, R1OH)] [(1, ROR1), (1, H2O)] ∧
    Urejena [(1, RCOOH), (1, R1OH)] [(1, RCOOR1), (1, H2O)] ∧
    Urejena [(1, RCOOH), (1, R1NH2)] [(1, RCONHR1), (1, H2O)] := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-! ## Preveri se -/

/-- Množenje s 37/17 da 1611 g, več od začetne mase; pravilna masa je manjša.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-1611
besedilo: »To dobiš, če pomnožiš z $\dfrac{37}{17}$. Maščoba ima več energije na gram, zato je potrebuješ manj, ne več.« -/
theorem kviz_1611 :
    |(740 * (37 / 17) : ℝ) - 1611| < 0.5 ∧ (740 : ℝ) < 740 * (37 / 17) ∧ (740 * 17 / 37 : ℝ) < 740 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Pri pozitivni masi m da enaka masa enako energijo natanko tedaj, ko sta energijski vrednosti enaki.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-740
besedilo: »Enaka masa bi dala enako energijo le, če bi imele vse snovi enako energijsko vrednost.« -/
theorem kviz_740 (m e f : ℝ) (hm : 0 < m) : m * e = m * f ↔ e = f := mul_right_inj' hm.ne'

example := kviz_740 740 17 37 (by norm_num)

/-- Masa maščobe z enako energijo kot 740 g ogljikovih hidratov.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-340
besedilo: »Energija: $740\,\mathrm{g} \cdot 17\,\mathrm{kJ/g} = 12\,580\,\mathrm{kJ}$. Maščobe: $\dfrac{12\,580\,\mathrm{kJ}}{37\,\mathrm{kJ/g}} = 340\,\mathrm{g}$.« -/
theorem kviz_340 (m : ℝ) (h1 : m * 37 = 740 * 17) :
    (740 * 17 : ℝ) = 12580 ∧ m = 12580 / 37 ∧ m = 340 := by
  try norm_num [abs_lt] at h1
  have k1 : m = 340 := by linarith
  subst k1
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_340 (340) (by norm_num [abs_lt])

/-- Pri nastanku dipeptida je voda med produkti, pri hidrolizi med reaktanti.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-odcepi
besedilo: »Voda se pri nastanku vezi ne veže, ampak odcepi. Veže se pri hidrolizi« -/
theorem kviz_odcepi : Urejena [(2, C2H5NO2)] [(1, C4H8N2O3), (1, H2O)] ∧ Urejena [(1, C4H8N2O3), (1, H2O)] [(2, C2H5NO2)] := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Kondenzacija dveh glicinov in molska masa dipeptida.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-gly-gly
besedilo: »Kondenzacija: $\mathrm{Gly + Gly \rightarrow Gly{-}Gly + H_2O}$, zato $M = 75 + 75 - 18 = 132\,\mathrm{g/mol}$.« -/
theorem kviz_gly_gly : Urejena [(1, C2H5NO2), (1, C2H5NO2)] [(1, C4H8N2O3), (1, H2O)] ∧ M C4H8N2O3 = 75 + 75 - 18 ∧ (75 + 75 - 18 : ℝ) = 132 := by
  refine ⟨by intro e; cases e <;> rfl, ?_⟩
  norm_num [M, Ar, C4H8N2O3]

/-- Z enim samim ogljikom v števcu dobiš 6,7 %; pravi števec je 6 · 12.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-67
besedilo: »V molekuli glukoze je $6$ atomov ogljika: v števec spada $6 \cdot 12$.« -/
theorem kviz_67 :
    |(12 / 180 * 100 : ℝ) - 6.7| < 0.05 ∧ 6 * Ar .C / M C6H12O6 = 6 * 12 / 180 ∧ (6 * 12 / 180 : ℝ) ≠ 12 / 180 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C6H12O6]

/-- 53,3 % je delež kisika.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-533
besedilo: »To je masni delež kisika.« -/
theorem kviz_533 :
    |6 * Ar .O / M C6H12O6 * 100 - 53.3| < 0.05 := by
  norm_num [abs_lt, M, Ar, C6H12O6]

/-- Masni delež ogljika v glukozi.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-ogljik
besedilo: »$M = 6 \cdot 12 + 12 \cdot 1 + 6 \cdot 16 = 180\,\mathrm{g/mol}$, $w(\mathrm{C}) = \dfrac{6 \cdot 12}{180} = 0{,}400 = 40{,}0\,\%$.« -/
theorem kviz_ogljik :
    M C6H12O6 = 6 * 12 + 12 * 1 + 6 * 16 ∧ M C6H12O6 = 180 ∧ 6 * Ar .C / M C6H12O6 = 6 * 12 / 180 ∧ (6 * 12 / 180 : ℝ) = 0.400 ∧ (0.400 : ℝ) = 40.0 / 100 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, C6H12O6]

/-- Zamenjani vrednosti dasta 1314 kJ namesto 954 kJ.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-1314
besedilo: »Energijski vrednosti si zamenjal: maščobe dajo $37\,\mathrm{kJ/g}$, ogljikovi hidrati $17\,\mathrm{kJ/g}$.« -/
theorem kviz_1314 :
    (12 * 17 + 30 * 37 : ℝ) = 1314 ∧ (12 * 37 + 30 * 17 : ℝ) = 954 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Energija samih maščob; z ogljikovimi hidrati skupaj 954 kJ.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-444
besedilo: »To je le energija maščob. Prištej še energijo ogljikovih hidratov.« -/
theorem kviz_444 :
    (12 * 37 : ℝ) = 444 ∧ (444 + 30 * 17 : ℝ) = 954 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Energija čokoladice.
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-cokoladica
besedilo: »Maščobe: $12\,\mathrm{g} \cdot 37\,\mathrm{kJ/g} = 444\,\mathrm{kJ}$. Ogljikovi hidrati: $30\,\mathrm{g} \cdot 17\,\mathrm{kJ/g} = 510\,\mathrm{kJ}$. Skupaj $954\,\mathrm{kJ}$.« -/
theorem kviz_cokoladica :
    (12 * 37 : ℝ) = 444 ∧ (30 * 17 : ℝ) = 510 ∧ (444 + 510 : ℝ) = 954 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Laktoza C₁₂H₂₂O₁₁ in ena voda dasta galaktozo in glukozo (obe C₆H₁₂O₆).
trditev: KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine#kviz-laktoza
besedilo: »Hidroliza pretrga to vez in porabi eno molekulo vode.« -/
theorem kviz_laktoza : Urejena [(1, C12H22O11), (1, H2O)] [(2, C6H12O6)] := by
  (intro e; cases e <;> rfl)

end Evklid.Lekcije.KEM_SS_3.OgljikoviHidratiLipidiBeljakovine
