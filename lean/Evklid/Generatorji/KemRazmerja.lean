/-
Obrazci generatorjev KEM: množinska razmerja iz urejenih enačb (server/practice/generators/*.js, polje `formula`).

Kaj je dokazano: količine v izreku (H2, O2 …) so množine snovi, ki se pri reakciji porabijo ali nastanejo. Edina
kemijska predpostavka je ohranitev atomov vsakega elementa (in naboja, kjer nastopajo ioni); razmerje množin, ki ga
pokaže generator, iz nje sledi. Izrek zato preveri tudi, da so koeficienti urejene enačbe pravi: iz napačno urejene
enačbe razmerja ni mogoče dokazati. Snovi v prebitku niso štete (množina je porabljena ali nastala, ne dana na začetku).
Enak zapis v dveh generatorjih (`H_2` in `H_{2}`) je ena trditev z dvema obrazcema.
Črke R, Q, X, Y so ostanki, ki se pri reakciji ohranijo kot celota (veriga maščobne kisline, glukozni ostanek …).
Prostornine: V = n·V_m pri istem tlaku in temperaturi (Avogadrov zakon). Hitrosti: v = Δn/(V·Δt), povprečna hitrost
nastajanja ali porabe snovi (brez predznaka). Koncentracije ionov: c = n/V v isti prostornini.
Obrazec »a : b = p : q« je enakost količnikov a / b = p / q.
Ni v Leanu: da reakcija res poteče in da so izdelki pravi (to je izkustveno dejstvo).
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.KemRazmerja

/-- Gorenje vodika: 2 H₂ + O₂ → 2 H₂O. Ohranitev: H, O.
obrazec: »\dfrac{n(\mathrm{H_{2}O})}{n(\mathrm{O_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{O_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{H_{2}O})}{n(\mathrm{H_{2}})} = \dfrac{2}{2}«
obrazec: »\dfrac{n(\mathrm{H_2})}{n(\mathrm{O_2})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{H_2O})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{H_2})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{H_2O})}{n(\mathrm{O_2})} = \dfrac{2}{1}«
obrazec: »n(\mathrm{H_2O}) = \dfrac{2}{2}\, n(\mathrm{H_2})«
obrazec: »n(\mathrm{H_2}) = \dfrac{2}{2}\, n(\mathrm{H_2O})«
obrazec: »n(\mathrm{O_2}) = \dfrac{1}{2}\, n(\mathrm{H_2})«
obrazec: »n(\mathrm{H_2O}) = \dfrac{2}{1}\, n(\mathrm{O_2})« -/
theorem gorenje_vodika (H2 O2 H2O : ℝ)
    (h_O2 : 0 < O2) (h_H2 : 0 < H2) (h_H2O : 0 < H2O) (h : 2 * H2 = 2 * H2O ∧ 2 * O2 = H2O) :
    H2O / O2 = 2 / 1 ∧ H2 / O2 = 2 / 1 ∧ H2O / H2 = 2 / 2 ∧ O2 / H2O = 1 / 2 ∧ O2 / H2 = 1 / 2 ∧
    H2O = 2 / 2 * H2 ∧ H2 = 2 / 2 * H2O ∧ O2 = 1 / 2 * H2 ∧ H2O = 2 / 1 * O2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := gorenje_vodika 2 1 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje metana: CH₄ + 2 O₂ → CO₂ + 2 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 1\,n(\mathrm{CH_{4}})«
obrazec: »\dfrac{n(\mathrm{H_{2}O})}{n(\mathrm{CH_{4}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{CH_{4}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{H_{2}O})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{CH_{4}})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{CO_{2}})} = \dfrac{2}{1}«
obrazec: »n(\mathrm{H_{2}O}) = \dfrac{2}{1}\, n(\mathrm{CH_{4}})«
obrazec: »n(\mathrm{CO_{2}}) = \dfrac{1}{1}\, n(\mathrm{CH_{4}})«
obrazec: »\dfrac{n(\mathrm{CO_2})}{n(\mathrm{O_2})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{CO_2})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{CO_2})}{n(\mathrm{H_2O})} = \dfrac{1}{2}«
obrazec: »n(\mathrm{CH_4}) = \dfrac{1}{1}\, n(\mathrm{CO_2})«
obrazec: »n(\mathrm{H_2O}) = \dfrac{2}{2}\, n(\mathrm{O_2})«
obrazec: »n(\mathrm{CO_2}) = \dfrac{1}{2}\, n(\mathrm{H_2O})«
obrazec: »n(\mathrm{CO_2}) = n(\mathrm{CH_4})« -/
theorem gorenje_metana (CH4 O2 CO2 H2O : ℝ)
    (h_CH4 : 0 < CH4) (h_H2O : 0 < H2O) (h_CO2 : 0 < CO2) (h_O2 : 0 < O2)
    (h : CH4 = CO2 ∧ 4 * CH4 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 1 * CH4 ∧ H2O / CH4 = 2 / 1 ∧ O2 / CH4 = 2 / 1 ∧ CO2 / H2O = 1 / 2 ∧ CO2 / CH4 = 1 / 1 ∧
    O2 / CO2 = 2 / 1 ∧ H2O = 2 / 1 * CH4 ∧ CO2 = 1 / 1 * CH4 ∧ CO2 / O2 = 1 / 2 ∧ CH4 = 1 / 1 * CO2 ∧
    H2O = 2 / 2 * O2 ∧ CO2 = 1 / 2 * H2O ∧ CO2 = CH4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := gorenje_metana 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje propana: C₃H₈ + 5 O₂ → 3 CO₂ + 4 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 3\,n(\mathrm{C_{3}H_{8}})«
obrazec: »\dfrac{n(\mathrm{H_{2}O})}{n(\mathrm{CO_{2}})} = \dfrac{4}{3}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{H_{2}O})} = \dfrac{5}{4}«
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{O_{2}})} = \dfrac{3}{5}«
obrazec: »\dfrac{n(\mathrm{C_{3}H_{8}})}{n(\mathrm{CO_{2}})} = \dfrac{1}{3}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{C_{3}H_{8}})} = \dfrac{5}{1}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{CO_{2}})} = \dfrac{5}{3}«
obrazec: »\dfrac{n(\mathrm{C_{3}H_{8}})}{n(\mathrm{O_{2}})} = \dfrac{1}{5}«
obrazec: »n(\mathrm{H_{2}O}) = \dfrac{4}{5}\, n(\mathrm{O_{2}})«
obrazec: »\dfrac{n(\mathrm{H_2O})}{n(\mathrm{C_3H_8})} = \dfrac{4}{1}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{H_2O})} = \dfrac{5}{4}«
obrazec: »n(\mathrm{H_2O}) = \dfrac{4}{1}\, n(\mathrm{C_3H_8})«
obrazec: »n(\mathrm{O_2}) = \dfrac{5}{4}\, n(\mathrm{H_2O})«
obrazec: »n(\mathrm{CO_2}) = 3\,n(\mathrm{C_3H_8})« -/
theorem gorenje_propana (C3H8 O2 CO2 H2O : ℝ)
    (h_CO2 : 0 < CO2) (h_H2O : 0 < H2O) (h_O2 : 0 < O2) (h_C3H8 : 0 < C3H8)
    (h : 3 * C3H8 = CO2 ∧ 8 * C3H8 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 3 * C3H8 ∧ H2O / CO2 = 4 / 3 ∧ O2 / H2O = 5 / 4 ∧ CO2 / O2 = 3 / 5 ∧ C3H8 / CO2 = 1 / 3 ∧
    O2 / C3H8 = 5 / 1 ∧ O2 / CO2 = 5 / 3 ∧ C3H8 / O2 = 1 / 5 ∧ H2O = 4 / 5 * O2 ∧ H2O / C3H8 = 4 / 1 ∧
    H2O = 4 / 1 * C3H8 ∧ O2 = 5 / 4 * H2O := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := gorenje_propana 1 5 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje etana: 2 C₂H₆ + 7 O₂ → 4 CO₂ + 6 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 2\,n(\mathrm{C_{2}H_{6}})« -/
theorem gorenje_etana (C2H6 O2 CO2 H2O : ℝ)
    (h : 2 * C2H6 = CO2 ∧ 6 * C2H6 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 2 * C2H6 := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_etana 2 7 4 6 (by norm_num)

/-- Gorenje etena: C₂H₄ + 3 O₂ → 2 CO₂ + 2 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 2\,n(\mathrm{C_{2}H_{4}})« -/
theorem gorenje_etena (C2H4 O2 CO2 H2O : ℝ)
    (h : 2 * C2H4 = CO2 ∧ 4 * C2H4 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 2 * C2H4 := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_etena 1 3 2 2 (by norm_num)

/-- Gorenje propena: 2 C₃H₆ + 9 O₂ → 6 CO₂ + 6 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 3\,n(\mathrm{C_{3}H_{6}})« -/
theorem gorenje_propena (C3H6 O2 CO2 H2O : ℝ)
    (h : 3 * C3H6 = CO2 ∧ 6 * C3H6 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 3 * C3H6 := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_propena 2 9 6 6 (by norm_num)

/-- Gorenje etina: 2 C₂H₂ + 5 O₂ → 4 CO₂ + 2 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 2\,n(\mathrm{C_{2}H_{2}})« -/
theorem gorenje_etina (C2H2 O2 CO2 H2O : ℝ)
    (h : 2 * C2H2 = CO2 ∧ 2 * C2H2 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 2 * C2H2 := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_etina 2 5 4 2 (by norm_num)

/-- Gorenje benzena: 2 C₆H₆ + 15 O₂ → 12 CO₂ + 6 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 6\,n(\mathrm{C_{6}H_{6}})« -/
theorem gorenje_benzena (C6H6 O2 CO2 H2O : ℝ)
    (h : 6 * C6H6 = CO2 ∧ 6 * C6H6 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 6 * C6H6 := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_benzena 2 15 12 6 (by norm_num)

/-- Gorenje metanola: 2 CH₃OH + 3 O₂ → 2 CO₂ + 4 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 1\,n(\text{alkohol})« -/
theorem gorenje_metanola (CH3OH O2 CO2 H2O : ℝ)
    (h : CH3OH = CO2 ∧ 4 * CH3OH = 2 * H2O ∧ CH3OH + 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 1 * CH3OH := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_metanola 2 3 2 4 (by norm_num)

/-- Gorenje etanola: C₂H₅OH + 3 O₂ → 2 CO₂ + 3 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 2\,n(\text{alkohol})«
obrazec: »\dfrac{n(\mathrm{C_{2}H_{5}OH})}{n(\mathrm{H_{2}O})} = \dfrac{1}{3}«
obrazec: »\dfrac{n(\mathrm{H_{2}O})}{n(\mathrm{C_{2}H_{5}OH})} = \dfrac{3}{1}« -/
theorem gorenje_etanola (C2H5OH O2 CO2 H2O : ℝ)
    (h_H2O : 0 < H2O) (h_C2H5OH : 0 < C2H5OH)
    (h : 2 * C2H5OH = CO2 ∧ 6 * C2H5OH = 2 * H2O ∧ C2H5OH + 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 2 * C2H5OH ∧ C2H5OH / H2O = 1 / 3 ∧ H2O / C2H5OH = 3 / 1 := by
  refine ⟨?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := gorenje_etanola 1 3 2 3 (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje propanola: 2 C₃H₇OH + 9 O₂ → 6 CO₂ + 8 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 3\,n(\text{alkohol})« -/
theorem gorenje_propanola (C3H7OH O2 CO2 H2O : ℝ)
    (h : 3 * C3H7OH = CO2 ∧ 8 * C3H7OH = 2 * H2O ∧ C3H7OH + 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 3 * C3H7OH := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_propanola 2 9 6 8 (by norm_num)

/-- Gorenje butanola: C₄H₉OH + 6 O₂ → 4 CO₂ + 5 H₂O. Ohranitev: C, H, O.
obrazec: »n(\mathrm{CO_2}) = 4\,n(\text{alkohol})« -/
theorem gorenje_butanola (C4H9OH O2 CO2 H2O : ℝ)
    (h : 4 * C4H9OH = CO2 ∧ 10 * C4H9OH = 2 * H2O ∧ C4H9OH + 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 4 * C4H9OH := by
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_butanola 1 6 4 5 (by norm_num)

/-- Gorenje ogljika: C + O₂ → CO₂. Ohranitev: C, O.
obrazec: »n(\mathrm{CO_2}) = n(\mathrm{C})« -/
theorem gorenje_ogljika (C O2 CO2 : ℝ) (h : C = CO2 ∧ 2 * O2 = 2 * CO2) : CO2 = C := by
  linarith [h.1, h.2]

example := gorenje_ogljika 1 1 1 (by norm_num)

/-- Sinteza amoniaka: N₂ + 3 H₂ → 2 NH₃. Ohranitev: N, H.
obrazec: »\dfrac{n(\mathrm{N_{2}})}{n(\mathrm{NH_{3}})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{N_{2}})} = \dfrac{3}{1}«
obrazec: »\dfrac{n(\mathrm{N_{2}})}{n(\mathrm{H_{2}})} = \dfrac{1}{3}«
obrazec: »n(\mathrm{NH_{3}}) = \dfrac{2}{1}\, n(\mathrm{N_{2}})«
obrazec: »n(\mathrm{NH_{3}}) = \dfrac{2}{3}\, n(\mathrm{H_{2}})«
obrazec: »\dfrac{n(\mathrm{H_2})}{n(\mathrm{NH_3})} = \dfrac{3}{2}«
obrazec: »\dfrac{n(\mathrm{NH_3})}{n(\mathrm{H_2})} = \dfrac{2}{3}«
obrazec: »\dfrac{n(\mathrm{NH_3})}{n(\mathrm{N_2})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{N_2})}{n(\mathrm{NH_3})} = \dfrac{1}{2}«
obrazec: »n(\mathrm{H_2}) = \dfrac{3}{2}\, n(\mathrm{NH_3})«
obrazec: »n(\mathrm{NH_3}) = \dfrac{2}{3}\, n(\mathrm{H_2})«
obrazec: »n(\mathrm{NH_3}) = \dfrac{2}{1}\, n(\mathrm{N_2})«
obrazec: »n(\mathrm{N_2}) = \dfrac{1}{2}\, n(\mathrm{NH_3})«
obrazec: »n(\mathrm{NH_3}) = 2\,n(\mathrm{N_2})« -/
theorem sinteza_amoniaka (N2 H2 NH3 : ℝ)
    (h_NH3 : 0 < NH3) (h_N2 : 0 < N2) (h_H2 : 0 < H2) (h : 2 * N2 = NH3 ∧ 2 * H2 = 3 * NH3) :
    N2 / NH3 = 1 / 2 ∧ H2 / N2 = 3 / 1 ∧ N2 / H2 = 1 / 3 ∧ NH3 = 2 / 1 * N2 ∧ NH3 = 2 / 3 * H2 ∧
    H2 / NH3 = 3 / 2 ∧ NH3 / H2 = 2 / 3 ∧ NH3 / N2 = 2 / 1 ∧ H2 = 3 / 2 * NH3 ∧ N2 = 1 / 2 * NH3 ∧ NH3 = 2 * N2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := sinteza_amoniaka 1 3 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Magnezij v klorovodikovi kislini: Mg + 2 HCl → MgCl₂ + H₂. Ohranitev: Mg, H, Cl.
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{Mg})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{MgCl_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{Mg})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{MgCl_{2}})}{n(\mathrm{Mg})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{MgCl_{2}})}{n(\mathrm{HCl})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{Mg})}{n(\mathrm{HCl})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{H_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{HCl})} = \dfrac{1}{2}« -/
theorem magnezij_v_kislini (Mg HCl MgCl2 H2 : ℝ)
    (h_Mg : 0 < Mg) (h_MgCl2 : 0 < MgCl2) (h_HCl : 0 < HCl) (h_H2 : 0 < H2)
    (h : Mg = MgCl2 ∧ HCl = 2 * H2 ∧ HCl = 2 * MgCl2) :
    HCl / Mg = 2 / 1 ∧ HCl / MgCl2 = 2 / 1 ∧ H2 / Mg = 1 / 1 ∧ MgCl2 / Mg = 1 / 1 ∧ MgCl2 / HCl = 1 / 2 ∧
    Mg / HCl = 1 / 2 ∧ HCl / H2 = 2 / 1 ∧ H2 / HCl = 1 / 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := magnezij_v_kislini 1 2 1 1 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Cink v klorovodikovi kislini: Zn + 2 HCl → ZnCl₂ + H₂. Ohranitev: Zn, H, Cl.
obrazec: »n(\mathrm{Zn}) : n(\mathrm{HCl}) = 1 : 2«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{HCl})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{H_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{Zn})}{n(\mathrm{HCl})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{ZnCl_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{ZnCl_{2}})}{n(\mathrm{Zn})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{Zn})}{n(\mathrm{H_{2}})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{H_{2}})}{n(\mathrm{Zn})} = \dfrac{1}{1}«
obrazec: »n(\mathrm{ZnCl_{2}}) = \dfrac{1}{2}\, n(\mathrm{HCl})«
obrazec: »n(\mathrm{ZnCl_{2}}) = \dfrac{1}{1}\, n(\mathrm{Zn})«
obrazec: »\dfrac{n(\mathrm{HCl})}{n(\mathrm{H_2})} = \dfrac{2}{1}«
obrazec: »n(\mathrm{H_2}) = \dfrac{1}{1}\, n(\mathrm{Zn})«
obrazec: »n(\mathrm{Zn}) = \dfrac{1}{2}\, n(\mathrm{HCl})« -/
theorem cink_v_kislini (Zn HCl ZnCl2 H2 : ℝ)
    (h_HCl : 0 < HCl) (h_H2 : 0 < H2) (h_ZnCl2 : 0 < ZnCl2) (h_Zn : 0 < Zn)
    (h : Zn = ZnCl2 ∧ HCl = 2 * H2 ∧ HCl = 2 * ZnCl2) :
    Zn / HCl = 1 / 2 ∧ H2 / HCl = 1 / 2 ∧ HCl / H2 = 2 / 1 ∧ HCl / ZnCl2 = 2 / 1 ∧ ZnCl2 / Zn = 1 / 1 ∧
    Zn / H2 = 1 / 1 ∧ H2 / Zn = 1 / 1 ∧ ZnCl2 = 1 / 2 * HCl ∧ ZnCl2 = 1 / 1 * Zn ∧ H2 = 1 / 1 * Zn ∧
    Zn = 1 / 2 * HCl := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := cink_v_kislini 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Žganje apnenca: CaCO₃ → CaO + CO₂. Ohranitev: Ca, C, O.
obrazec: »\dfrac{n(\mathrm{CaCO_{3}})}{n(\mathrm{CO_{2}})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{CaCO_{3}})} = \dfrac{1}{1}«
obrazec: »\dfrac{n(\mathrm{CaO})}{n(\mathrm{CaCO_{3}})} = \dfrac{1}{1}«
obrazec: »n(\mathrm{CO_{2}}) = \dfrac{1}{1}\, n(\mathrm{CaCO_{3}})«
obrazec: »n(\mathrm{CaO}) = \dfrac{1}{1}\, n(\mathrm{CaCO_{3}})«
obrazec: »\dfrac{n(\mathrm{CaO})}{n(\mathrm{CO_2})} = \dfrac{1}{1}«
obrazec: »n(\mathrm{CO_2}) = \dfrac{1}{1}\, n(\mathrm{CaO})« -/
theorem zganje_apnenca (CaCO3 CaO CO2 : ℝ)
    (h_CO2 : 0 < CO2) (h_CaCO3 : 0 < CaCO3) (h : CaCO3 = CaO ∧ CaCO3 = CO2 ∧ 3 * CaCO3 = CaO + 2 * CO2) :
    CaCO3 / CO2 = 1 / 1 ∧ CO2 / CaCO3 = 1 / 1 ∧ CaO / CaCO3 = 1 / 1 ∧ CO2 = 1 / 1 * CaCO3 ∧ CaO = 1 / 1 * CaCO3 ∧
    CaO / CO2 = 1 / 1 ∧ CO2 = 1 / 1 * CaO := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := zganje_apnenca 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Redukcija železovega(III) oksida v plavžu: Fe₂O₃ + 3 CO → 2 Fe + 3 CO₂. Ohranitev: Fe, O, C.
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{Fe_{2}O_{3}})} = \dfrac{3}{1}«
obrazec: »\dfrac{n(\mathrm{CO})}{n(\mathrm{Fe})} = \dfrac{3}{2}«
obrazec: »\dfrac{n(\mathrm{Fe_{2}O_{3}})}{n(\mathrm{Fe})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{Fe})}{n(\mathrm{Fe_{2}O_{3}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{Fe_{2}O_{3}})}{n(\mathrm{CO})} = \dfrac{1}{3}«
obrazec: »\dfrac{n(\mathrm{CO_{2}})}{n(\mathrm{CO})} = \dfrac{3}{3}«
obrazec: »\dfrac{n(\mathrm{Fe_{2}O_{3}})}{n(\mathrm{CO_{2}})} = \dfrac{1}{3}«
obrazec: »\dfrac{n(\mathrm{CO})}{n(\mathrm{Fe_{2}O_{3}})} = \dfrac{3}{1}«
obrazec: »n(\mathrm{Fe}) = \dfrac{2}{1}\, n(\mathrm{Fe_{2}O_{3}})«
obrazec: »\dfrac{n(\mathrm{Fe})}{n(\mathrm{CO_2})} = \dfrac{2}{3}«
obrazec: »\dfrac{n(\mathrm{Fe_2O_3})}{n(\mathrm{CO})} = \dfrac{1}{3}«
obrazec: »\dfrac{n(\mathrm{CO_2})}{n(\mathrm{Fe})} = \dfrac{3}{2}«
obrazec: »\dfrac{n(\mathrm{Fe_2O_3})}{n(\mathrm{Fe})} = \dfrac{1}{2}«
obrazec: »n(\mathrm{CO}) = \dfrac{3}{3}\, n(\mathrm{CO_2})«
obrazec: »n(\mathrm{Fe_2O_3}) = \dfrac{1}{3}\, n(\mathrm{CO})«
obrazec: »n(\mathrm{Fe}) = \dfrac{2}{3}\, n(\mathrm{CO_2})«
obrazec: »n(\mathrm{CO_2}) = \dfrac{3}{3}\, n(\mathrm{CO})«
obrazec: »n(\mathrm{CO_2}) = \dfrac{3}{2}\, n(\mathrm{Fe})«
obrazec: »n(\mathrm{Fe}) = 2\,n(\mathrm{Fe_2O_3})« -/
theorem plavz (Fe2O3 CO Fe CO2 : ℝ)
    (h_Fe2O3 : 0 < Fe2O3) (h_Fe : 0 < Fe) (h_CO : 0 < CO) (h_CO2 : 0 < CO2)
    (h : 2 * Fe2O3 = Fe ∧ 3 * Fe2O3 + CO = 2 * CO2 ∧ CO = CO2) :
    CO2 / Fe2O3 = 3 / 1 ∧ CO / Fe = 3 / 2 ∧ Fe2O3 / Fe = 1 / 2 ∧ Fe / Fe2O3 = 2 / 1 ∧ Fe2O3 / CO = 1 / 3 ∧
    CO2 / CO = 3 / 3 ∧ Fe2O3 / CO2 = 1 / 3 ∧ CO / Fe2O3 = 3 / 1 ∧ Fe = 2 / 1 * Fe2O3 ∧ Fe / CO2 = 2 / 3 ∧
    CO2 / Fe = 3 / 2 ∧ CO = 3 / 3 * CO2 ∧ Fe2O3 = 1 / 3 * CO ∧ Fe = 2 / 3 * CO2 ∧ CO2 = 3 / 3 * CO ∧
    CO2 = 3 / 2 * Fe ∧ Fe = 2 * Fe2O3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2])

example := plavz 1 3 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje aluminija: 4 Al + 3 O₂ → 2 Al₂O₃. Ohranitev: Al, O.
obrazec: »\dfrac{n(\mathrm{Al_{2}O_{3}})}{n(\mathrm{Al})} = \dfrac{2}{4}«
obrazec: »\dfrac{n(\mathrm{Al_{2}O_{3}})}{n(\mathrm{O_{2}})} = \dfrac{2}{3}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{Al})} = \dfrac{3}{4}«
obrazec: »\dfrac{n(\mathrm{O_{2}})}{n(\mathrm{Al_{2}O_{3}})} = \dfrac{3}{2}«
obrazec: »\dfrac{n(\mathrm{Al})}{n(\mathrm{Al_{2}O_{3}})} = \dfrac{4}{2}«
obrazec: »n(\mathrm{Al_{2}O_{3}}) = \dfrac{2}{3}\, n(\mathrm{O_{2}})« -/
theorem gorenje_aluminija (Al O2 Al2O3 : ℝ)
    (h_Al : 0 < Al) (h_O2 : 0 < O2) (h_Al2O3 : 0 < Al2O3) (h : Al = 2 * Al2O3 ∧ 2 * O2 = 3 * Al2O3) :
    Al2O3 / Al = 2 / 4 ∧ Al2O3 / O2 = 2 / 3 ∧ O2 / Al = 3 / 4 ∧ O2 / Al2O3 = 3 / 2 ∧ Al / Al2O3 = 4 / 2 ∧
    Al2O3 = 2 / 3 * O2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := gorenje_aluminija 4 3 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Oksidacija bakra: 2 Cu + O₂ → 2 CuO. Ohranitev: Cu, O.
obrazec: »\dfrac{n(\mathrm{CuO})}{n(\mathrm{O_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{Cu})}{n(\mathrm{O_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{CuO})}{n(\mathrm{Cu})} = \dfrac{2}{2}« -/
theorem oksidacija_bakra (Cu O2 CuO : ℝ)
    (h_O2 : 0 < O2) (h_Cu : 0 < Cu) (h : Cu = CuO ∧ 2 * O2 = CuO) :
    CuO / O2 = 2 / 1 ∧ Cu / O2 = 2 / 1 ∧ CuO / Cu = 2 / 2 := by
  refine ⟨?_, ?_, ?_⟩
  all_goals (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := oksidacija_bakra 2 1 2 (by norm_num) (by norm_num)
  (by norm_num)

/-- Gorenje magnezija: 2 Mg + O₂ → 2 MgO. Ohranitev: Mg, O.
obrazec: »\dfrac{n(\mathrm{Mg})}{n(\mathrm{O_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{Mg})}{n(\mathrm{MgO})} = \dfrac{2}{2}«
obrazec: »\dfrac{n(\mathrm{MgO})}{n(\mathrm{Mg})} = \dfrac{2}{2}«
obrazec: »n(\mathrm{MgO}) = \dfrac{2}{1}\, n(\mathrm{O_{2}})«
obrazec: »\dfrac{n(\mathrm{MgO})}{n(\mathrm{O_2})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{MgO})} = \dfrac{1}{2}«
obrazec: »n(\mathrm{Mg}) = \dfrac{2}{2}\, n(\mathrm{MgO})«
obrazec: »n(\mathrm{MgO}) = \dfrac{2}{1}\, n(\mathrm{O_2})« -/
theorem gorenje_magnezija (Mg O2 MgO : ℝ)
    (h_O2 : 0 < O2) (h_MgO : 0 < MgO) (h_Mg : 0 < Mg) (h : Mg = MgO ∧ 2 * O2 = MgO) :
    Mg / O2 = 2 / 1 ∧ Mg / MgO = 2 / 2 ∧ MgO / Mg = 2 / 2 ∧ MgO = 2 / 1 * O2 ∧ MgO / O2 = 2 / 1 ∧
    O2 / MgO = 1 / 2 ∧ Mg = 2 / 2 * MgO := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := gorenje_magnezija 2 1 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Natrij in klor: 2 Na + Cl₂ → 2 NaCl. Ohranitev: Na, Cl.
obrazec: »n(\mathrm{NaCl}) = 2\,n(\mathrm{Cl_2})«
obrazec: »\dfrac{n(\mathrm{NaCl})}{n(\mathrm{Cl_{2}})} = \dfrac{2}{1}«
obrazec: »\dfrac{n(\mathrm{Cl_{2}})}{n(\mathrm{Na})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{Na})}{n(\mathrm{NaCl})} = \dfrac{2}{2}«
obrazec: »\dfrac{n(\mathrm{NaCl})}{n(\mathrm{Na})} = \dfrac{2}{2}«
obrazec: »n(\mathrm{NaCl}) = \dfrac{2}{2}\, n(\mathrm{Na})«
obrazec: »\dfrac{n(\mathrm{Cl_2})}{n(\mathrm{NaCl})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{Cl_2})}{n(\mathrm{Na})} = \dfrac{1}{2}«
obrazec: »n(\mathrm{Cl_2}) = \dfrac{1}{2}\, n(\mathrm{NaCl})«
obrazec: »n(\mathrm{Na}) = \dfrac{2}{2}\, n(\mathrm{NaCl})«
obrazec: »n(\mathrm{Cl_2}) = \dfrac{1}{2}\, n(\mathrm{Na})« -/
theorem natrij_in_klor (Na Cl2 NaCl : ℝ)
    (h_Cl2 : 0 < Cl2) (h_Na : 0 < Na) (h_NaCl : 0 < NaCl) (h : Na = NaCl ∧ 2 * Cl2 = NaCl) :
    NaCl = 2 * Cl2 ∧ NaCl / Cl2 = 2 / 1 ∧ Cl2 / Na = 1 / 2 ∧ Na / NaCl = 2 / 2 ∧
    NaCl / Na = 2 / 2 ∧ NaCl = 2 / 2 * Na ∧ Cl2 / NaCl = 1 / 2 ∧ Cl2 = 1 / 2 * NaCl ∧ Na = 2 / 2 * NaCl ∧
    Cl2 = 1 / 2 * Na := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := natrij_in_klor 2 1 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Kalij in klor: 2 K + Cl₂ → 2 KCl. Ohranitev: K, Cl.
obrazec: »n(\mathrm{KCl}) = 2\,n(\mathrm{Cl_2})« -/
theorem kalij_in_klor (K Cl2 KCl : ℝ)
    (h : K = KCl ∧ 2 * Cl2 = KCl) :
    KCl = 2 * Cl2 := by
  linarith [h.1, h.2]

example := kalij_in_klor 2 1 2 (by norm_num)

/-- Razpad kalijevega klorata: 2 KClO₃ → 2 KCl + 3 O₂. Ohranitev: K, O (Cl pove isto kot K).
obrazec: »\dfrac{n(\mathrm{KCl})}{n(\mathrm{KClO_{3}})} = \dfrac{2}{2}«
obrazec: »\dfrac{n(\mathrm{KClO_{3}})}{n(\mathrm{KCl})} = \dfrac{2}{2}«
obrazec: »n(\mathrm{O_{2}}) = \dfrac{3}{2}\, n(\mathrm{KClO_{3}})«
obrazec: »n(\mathrm{KCl}) = \dfrac{2}{2}\, n(\mathrm{KClO_{3}})«
obrazec: »\dfrac{n(\mathrm{KClO_3})}{n(\mathrm{O_2})} = \dfrac{2}{3}«
obrazec: »\dfrac{n(\mathrm{O_2})}{n(\mathrm{KCl})} = \dfrac{3}{2}«
obrazec: »\dfrac{n(\mathrm{KCl})}{n(\mathrm{O_2})} = \dfrac{2}{3}«
obrazec: »n(\mathrm{KCl}) = \dfrac{2}{2}\, n(\mathrm{KClO_3})«
obrazec: »n(\mathrm{O_2}) = \dfrac{3}{2}\, n(\mathrm{KCl})«
obrazec: »n(\mathrm{KCl}) = \dfrac{2}{3}\, n(\mathrm{O_2})« -/
theorem razpad_klorata (KClO3 KCl O2 : ℝ)
    (h_KClO3 : 0 < KClO3) (h_KCl : 0 < KCl) (h_O2 : 0 < O2) (h : KClO3 = KCl ∧ 3 * KClO3 = 2 * O2) :
    KCl / KClO3 = 2 / 2 ∧ KClO3 / KCl = 2 / 2 ∧ O2 = 3 / 2 * KClO3 ∧ KCl = 2 / 2 * KClO3 ∧ KClO3 / O2 = 2 / 3 ∧
    O2 / KCl = 3 / 2 ∧ KCl / O2 = 2 / 3 ∧ O2 = 3 / 2 * KCl ∧ KCl = 2 / 3 * O2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := razpad_klorata 2 2 3 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Redukcija bakrovega(II) oksida z vodikom: CuO + H₂ → Cu + H₂O. Ohranitev: Cu, O, H.
obrazec: »n(\mathrm{H_{2}O}) = \dfrac{1}{1}\, n(\mathrm{CuO})«
obrazec: »n(\mathrm{H_{2}O}) = \dfrac{1}{1}\, n(\mathrm{H_{2}})«
obrazec: »n(\mathrm{Cu}) = \dfrac{1}{1}\, n(\mathrm{H_{2}})«
obrazec: »n(\mathrm{Cu}) = \dfrac{1}{1}\, n(\mathrm{CuO})« -/
theorem redukcija_CuO (CuO H2 Cu H2O : ℝ)
    (h : CuO = Cu ∧ CuO = H2O ∧ 2 * H2 = 2 * H2O) :
    H2O = 1 / 1 * CuO ∧ H2O = 1 / 1 * H2 ∧ Cu = 1 / 1 * H2 ∧ Cu = 1 / 1 * CuO := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2]

example := redukcija_CuO 1 1 1 1 (by norm_num)

/-- Aluminij in klor: 2 Al + 3 Cl₂ → 2 AlCl₃. Ohranitev: Al, Cl.
obrazec: »n(\mathrm{AlCl_{3}}) = \dfrac{2}{3}\, n(\mathrm{Cl_{2}})«
obrazec: »n(\mathrm{AlCl_{3}}) = \dfrac{2}{2}\, n(\mathrm{Al})« -/
theorem aluminij_in_klor (Al Cl2 AlCl3 : ℝ)
    (h : Al = AlCl3 ∧ 2 * Cl2 = 3 * AlCl3) :
    AlCl3 = 2 / 3 * Cl2 ∧ AlCl3 = 2 / 2 * Al := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2]

example := aluminij_in_klor 2 3 2 (by norm_num)

/-- Aluminij in žveplo: 2 Al + 3 S → Al₂S₃. Ohranitev: Al, S.
obrazec: »n(\mathrm{Al_{2}S_{3}}) = \dfrac{1}{2}\, n(\mathrm{Al})« -/
theorem aluminij_in_zveplo (Al S Al2S3 : ℝ)
    (h : Al = 2 * Al2S3 ∧ S = 3 * Al2S3) :
    Al2S3 = 1 / 2 * Al := by
  linarith [h.1, h.2]

example := aluminij_in_zveplo 2 3 1 (by norm_num)

/-- Železo in žveplo: Fe + S → FeS. Ohranitev: Fe, S.
obrazec: »n(\mathrm{FeS}) = \dfrac{1}{1}\, n(\mathrm{Fe})«
obrazec: »n(\mathrm{FeS}) = \dfrac{1}{1}\, n(\mathrm{S})« -/
theorem zelezo_in_zveplo (Fe S FeS : ℝ)
    (h : Fe = FeS ∧ S = FeS) :
    FeS = 1 / 1 * Fe ∧ FeS = 1 / 1 * S := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2]

example := zelezo_in_zveplo 1 1 1 (by norm_num)

/-- Natrij v vodi: 2 Na + 2 H₂O → 2 NaOH + H₂. Ohranitev: Na, H, O.
obrazec: »n(\mathrm{H_2}) = \tfrac{1}{2}\,n(\mathrm{Na})«
obrazec: »n(\mathrm{NaOH}) = n(\mathrm{Na})«
obrazec: »n(\mathrm{Na}) = 2\,n(\mathrm{H_2})« -/
theorem natrij_v_vodi (Na H2O NaOH H2 : ℝ)
    (h : Na = NaOH ∧ 2 * H2O = NaOH + 2 * H2 ∧ H2O = NaOH) :
    H2 = 1 / 2 * Na ∧ NaOH = Na ∧ Na = 2 * H2 := by
  refine ⟨?_, ?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2]

example := natrij_v_vodi 2 2 2 1 (by norm_num)

/-- Kalij v vodi: 2 K + 2 H₂O → 2 KOH + H₂. Ohranitev: K, H, O.
obrazec: »n(\mathrm{H_2}) = \tfrac{1}{2}\,n(\mathrm{K})«
obrazec: »n(\mathrm{KOH}) = n(\mathrm{K})«
obrazec: »n(\mathrm{K}) = 2\,n(\mathrm{H_2})« -/
theorem kalij_v_vodi (K H2O KOH H2 : ℝ)
    (h : K = KOH ∧ 2 * H2O = KOH + 2 * H2 ∧ H2O = KOH) :
    H2 = 1 / 2 * K ∧ KOH = K ∧ K = 2 * H2 := by
  refine ⟨?_, ?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2]

example := kalij_v_vodi 2 2 2 1 (by norm_num)

/-- Litij v vodi: 2 Li + 2 H₂O → 2 LiOH + H₂. Ohranitev: Li, H, O.
obrazec: »n(\mathrm{H_2}) = \tfrac{1}{2}\,n(\mathrm{Li})«
obrazec: »n(\mathrm{LiOH}) = n(\mathrm{Li})«
obrazec: »n(\mathrm{Li}) = 2\,n(\mathrm{H_2})« -/
theorem litij_v_vodi (Li H2O LiOH H2 : ℝ)
    (h : Li = LiOH ∧ 2 * H2O = LiOH + 2 * H2 ∧ H2O = LiOH) :
    H2 = 1 / 2 * Li ∧ LiOH = Li ∧ Li = 2 * H2 := by
  refine ⟨?_, ?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2]

example := litij_v_vodi 2 2 2 1 (by norm_num)

/-- Natrijev oksid v vodi: Na₂O + H₂O → 2 NaOH. Ohranitev: Na, O, H.
obrazec: »n(\mathrm{NaOH}) = 2\,n(\mathrm{Na_2O})« -/
theorem natrijev_oksid_v_vodi (Na2O H2O NaOH : ℝ)
    (h : 2 * Na2O = NaOH ∧ Na2O + H2O = NaOH ∧ 2 * H2O = NaOH) :
    NaOH = 2 * Na2O := by
  linarith [h.1, h.2.1, h.2.2]

example := natrijev_oksid_v_vodi 1 1 2 (by norm_num)

/-- Kalijev oksid v vodi: K₂O + H₂O → 2 KOH. Ohranitev: K, O, H.
obrazec: »n(\mathrm{KOH}) = 2\,n(\mathrm{K_2O})« -/
theorem kalijev_oksid_v_vodi (K2O H2O KOH : ℝ)
    (h : 2 * K2O = KOH ∧ K2O + H2O = KOH ∧ 2 * H2O = KOH) :
    KOH = 2 * K2O := by
  linarith [h.1, h.2.1, h.2.2]

example := kalijev_oksid_v_vodi 1 1 2 (by norm_num)

/-- Litijev oksid v vodi: Li₂O + H₂O → 2 LiOH. Ohranitev: Li, O, H.
obrazec: »n(\mathrm{LiOH}) = 2\,n(\mathrm{Li_2O})« -/
theorem litijev_oksid_v_vodi (Li2O H2O LiOH : ℝ)
    (h : 2 * Li2O = LiOH ∧ Li2O + H2O = LiOH ∧ 2 * H2O = LiOH) :
    LiOH = 2 * Li2O := by
  linarith [h.1, h.2.1, h.2.2]

example := litijev_oksid_v_vodi 1 1 2 (by norm_num)

/-- Kalcijev oksid v vodi: CaO + H₂O → Ca(OH)₂. Ohranitev: Ca, O, H.
obrazec: »n(\mathrm{Ca(OH)_2}) = \,n(\mathrm{CaO})« -/
theorem gasenje_apna (CaO H2O CaOH2 : ℝ)
    (h : CaO = CaOH2 ∧ CaO + H2O = 2 * CaOH2 ∧ 2 * H2O = 2 * CaOH2) :
    CaOH2 = CaO := by
  linarith [h.1, h.2.1, h.2.2]

example := gasenje_apna 1 1 1 (by norm_num)

/-- Magnezijev oksid v vodi: MgO + H₂O → Mg(OH)₂. Ohranitev: Mg, O, H.
obrazec: »n(\mathrm{Mg(OH)_2}) = \,n(\mathrm{MgO})« -/
theorem magnezijev_oksid_v_vodi (MgO H2O MgOH2 : ℝ)
    (h : MgO = MgOH2 ∧ MgO + H2O = 2 * MgOH2 ∧ 2 * H2O = 2 * MgOH2) :
    MgOH2 = MgO := by
  linarith [h.1, h.2.1, h.2.2]

example := magnezijev_oksid_v_vodi 1 1 1 (by norm_num)

/-- Žveplov(VI) oksid v vodi: SO₃ + H₂O → H₂SO₄. Ohranitev: S, O, H.
obrazec: »n(\mathrm{H_2SO_4}) = \,n(\mathrm{SO_3})« -/
theorem zveplov_trioksid_v_vodi (SO3 H2O H2SO4 : ℝ)
    (h : SO3 = H2SO4 ∧ 3 * SO3 + H2O = 4 * H2SO4 ∧ 2 * H2O = 2 * H2SO4) :
    H2SO4 = SO3 := by
  linarith [h.1, h.2.1, h.2.2]

example := zveplov_trioksid_v_vodi 1 1 1 (by norm_num)

/-- Kloralkalna elektroliza: 2 NaCl + 2 H₂O → 2 NaOH + H₂ + Cl₂. Ohranitev: Na, Cl, H, O.
obrazec: »n(\mathrm{NaOH}) = n(\mathrm{NaCl})«
obrazec: »n(\mathrm{Cl_2}) = \dfrac{n(\mathrm{NaCl})}{2}« -/
theorem kloralkalna (NaCl H2O NaOH H2 Cl2 : ℝ)
    (h : NaCl = NaOH ∧ NaCl = 2 * Cl2 ∧ 2 * H2O = NaOH + 2 * H2 ∧ H2O = NaOH) :
    NaOH = NaCl ∧ Cl2 = NaCl / 2 := by
  constructor <;> linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := kloralkalna 2 2 2 1 1 (by norm_num)

/-- Elektroliza taline aluminijevega oksida: 2 Al₂O₃ → 4 Al + 3 O₂. Ohranitev: Al, O.
obrazec: »n(\mathrm{Al}) = 2 \cdot n(\mathrm{Al_2O_3})«
obrazec: »n(\mathrm{Al}) = 2\,n(\mathrm{Al_2O_3})« -/
theorem elektroliza_Al2O3 (Al2O3 Al O2 : ℝ)
    (h : 2 * Al2O3 = Al ∧ 3 * Al2O3 = 2 * O2) :
    Al = 2 * Al2O3 := by
  linarith [h.1, h.2]

example := elektroliza_Al2O3 2 4 3 (by norm_num)

/-- Razžveplanje dimnih plinov z apnencem: 2 CaCO₃ + 2 SO₂ + O₂ → 2 CaSO₄ + 2 CO₂. Ohranitev: Ca, C, O, S.
obrazec: »n(\mathrm{CaCO_3}) = n(\mathrm{SO_2})« -/
theorem razzveplanje (CaCO3 SO2 O2 CaSO4 CO2 : ℝ)
    (h : CaCO3 = CaSO4 ∧ CaCO3 = CO2 ∧ 3 * CaCO3 + 2 * SO2 + 2 * O2 = 4 * CaSO4 + 2 * CO2 ∧ SO2 = CaSO4) :
    CaCO3 = SO2 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := razzveplanje 2 2 1 2 2 (by norm_num)

/-- Žveplova kislina iz pirita: 4 FeS₂ + 15 O₂ + 8 H₂O → 2 Fe₂O₃ + 8 H₂SO₄. Ohranitev: Fe, S, O, H.
obrazec: »n(\mathrm{H_2SO_4}) = 2\,n(\mathrm{FeS_2})« -/
theorem pirit_v_kislino (FeS2 O2 H2O Fe2O3 H2SO4 : ℝ)
    (h : FeS2 = 2 * Fe2O3 ∧ 2 * FeS2 = H2SO4 ∧ 2 * O2 + H2O = 3 * Fe2O3 + 4 * H2SO4 ∧ 2 * H2O = 2 * H2SO4) :
    H2SO4 = 2 * FeS2 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := pirit_v_kislino 4 15 8 2 8 (by norm_num)

/-- Žveplova kislina iz žvepla (kontaktni postopek): 2 S + 3 O₂ + 2 H₂O → 2 H₂SO₄. Ohranitev: S, O, H.
obrazec: »n(\mathrm{S}) = n(\mathrm{H_2SO_4})«
obrazec: »n(\mathrm{H_2SO_4}) = n(\mathrm{S})« -/
theorem zveplo_v_kislino (S O2 H2O H2SO4 : ℝ)
    (h : S = H2SO4 ∧ 2 * O2 + H2O = 4 * H2SO4 ∧ 2 * H2O = 2 * H2SO4) :
    S = H2SO4 ∧ H2SO4 = S := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2]

example := zveplo_v_kislino 2 3 2 2 (by norm_num)

/-- Dušikova kislina iz amoniaka (Ostwaldov postopek): NH₃ + 2 O₂ → HNO₃ + H₂O. Ohranitev: N, H, O.
obrazec: »n(\mathrm{NH_3}) = n(\mathrm{HNO_3})« -/
theorem ostwald (NH3 O2 HNO3 H2O : ℝ)
    (h : NH3 = HNO3 ∧ 3 * NH3 = HNO3 + 2 * H2O ∧ 2 * O2 = 3 * HNO3 + H2O) :
    NH3 = HNO3 := by
  linarith [h.1, h.2.1, h.2.2]

example := ostwald 1 2 1 1 (by norm_num)

/-- Nevtralizacija: NaOH + HCl → NaCl + H₂O. Ohranitev: Na, O, H, Cl.
obrazec: »n(\mathrm{NaOH}) = 1\, n(\mathrm{HCl})« -/
theorem nevtralizacija_NaOH_HCl (NaOH HCl NaCl H2O : ℝ)
    (h : NaOH = NaCl ∧ NaOH = H2O ∧ NaOH + HCl = 2 * H2O ∧ HCl = NaCl) :
    NaOH = 1 * HCl := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_NaOH_HCl 1 1 1 1 (by norm_num)

/-- Nevtralizacija: KOH + HCl → KCl + H₂O. Ohranitev: K, O, H, Cl.
obrazec: »n(\mathrm{KOH}) = 1\, n(\mathrm{HCl})« -/
theorem nevtralizacija_KOH_HCl (KOH HCl KCl H2O : ℝ)
    (h : KOH = KCl ∧ KOH = H2O ∧ KOH + HCl = 2 * H2O ∧ HCl = KCl) :
    KOH = 1 * HCl := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_KOH_HCl 1 1 1 1 (by norm_num)

/-- Nevtralizacija: NaOH + HNO₃ → NaNO₃ + H₂O. Ohranitev: Na, O, H, N.
obrazec: »n(\mathrm{NaOH}) = 1\, n(\mathrm{HNO_{3}})« -/
theorem nevtralizacija_NaOH_HNO3 (NaOH HNO3 NaNO3 H2O : ℝ)
    (h : NaOH = NaNO3 ∧ NaOH + 3 * HNO3 = 3 * NaNO3 + H2O ∧ NaOH + HNO3 = 2 * H2O ∧ HNO3 = NaNO3) :
    NaOH = 1 * HNO3 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_NaOH_HNO3 1 1 1 1 (by norm_num)

/-- Nevtralizacija: KOH + HNO₃ → KNO₃ + H₂O. Ohranitev: K, O, H, N.
obrazec: »n(\mathrm{KOH}) = 1\, n(\mathrm{HNO_{3}})« -/
theorem nevtralizacija_KOH_HNO3 (KOH HNO3 KNO3 H2O : ℝ)
    (h : KOH = KNO3 ∧ KOH + 3 * HNO3 = 3 * KNO3 + H2O ∧ KOH + HNO3 = 2 * H2O ∧ HNO3 = KNO3) :
    KOH = 1 * HNO3 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_KOH_HNO3 1 1 1 1 (by norm_num)

/-- Popolna nevtralizacija: 2 NaOH + H₂SO₄ → Na₂SO₄ + 2 H₂O. Ohranitev: Na, O, H, S.
obrazec: »n(\mathrm{H_{2}SO_{4}}) : n(\mathrm{NaOH}) = 1 : 2«
obrazec: »n(\mathrm{NaOH}) : n(\mathrm{H_{2}SO_{4}}) = 2 : 1«
obrazec: »\dfrac{n(\mathrm{Na_{2}SO_{4}})}{n(\mathrm{NaOH})} = \dfrac{1}{2}«
obrazec: »\dfrac{n(\mathrm{NaOH})}{n(\mathrm{Na_{2}SO_{4}})} = \dfrac{2}{1}«
obrazec: »n(\mathrm{NaOH}) = 2 \cdot n(\mathrm{H_{2}SO_{4}})«
obrazec: »n(\mathrm{NaOH}) = 2\, n(\mathrm{H_{2}SO_{4}})« -/
theorem nevtralizacija_NaOH_H2SO4 (NaOH H2SO4 Na2SO4 H2O : ℝ)
    (h_NaOH : 0 < NaOH) (h_H2SO4 : 0 < H2SO4) (h_Na2SO4 : 0 < Na2SO4)
    (h : NaOH = 2 * Na2SO4 ∧ NaOH + 4 * H2SO4 = 4 * Na2SO4 + H2O ∧ NaOH + 2 * H2SO4 = 2 * H2O ∧ H2SO4 = Na2SO4) :
    H2SO4 / NaOH = 1 / 2 ∧ NaOH / H2SO4 = 2 / 1 ∧ Na2SO4 / NaOH = 1 / 2 ∧ NaOH / Na2SO4 = 2 / 1 ∧
    NaOH = 2 * H2SO4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2.1, h.2.2.2])

example := nevtralizacija_NaOH_H2SO4 2 1 1 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Popolna nevtralizacija: 2 KOH + H₂SO₄ → K₂SO₄ + 2 H₂O. Ohranitev: K, O, H, S.
obrazec: »n(\mathrm{KOH}) : n(\mathrm{H_{2}SO_{4}}) = 2 : 1«
obrazec: »n(\mathrm{KOH}) = 2\, n(\mathrm{H_{2}SO_{4}})« -/
theorem nevtralizacija_KOH_H2SO4 (KOH H2SO4 K2SO4 H2O : ℝ)
    (h_H2SO4 : 0 < H2SO4)
    (h : KOH = 2 * K2SO4 ∧ KOH + 4 * H2SO4 = 4 * K2SO4 + H2O ∧ KOH + 2 * H2SO4 = 2 * H2O ∧ H2SO4 = K2SO4) :
    KOH / H2SO4 = 2 / 1 ∧ KOH = 2 * H2SO4 := by
  refine ⟨?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2.1, h.2.2.2])

example := nevtralizacija_KOH_H2SO4 2 1 1 2 (by norm_num) (by norm_num)

/-- Popolna nevtralizacija: Ca(OH)₂ + 2 HCl → CaCl₂ + 2 H₂O. Ohranitev: Ca, O, H, Cl.
obrazec: »n(\mathrm{Ca(OH)_{2}}) : n(\mathrm{HCl}) = 1 : 2«
obrazec: »n(\mathrm{HCl}) = 2 \cdot n(\mathrm{Ca(OH)_{2}})« -/
theorem nevtralizacija_CaOH2_HCl (CaOH2 HCl CaCl2 H2O : ℝ)
    (h_HCl : 0 < HCl) (h : CaOH2 = CaCl2 ∧ 2 * CaOH2 = H2O ∧ 2 * CaOH2 + HCl = 2 * H2O ∧ HCl = 2 * CaCl2) :
    CaOH2 / HCl = 1 / 2 ∧ HCl = 2 * CaOH2 := by
  refine ⟨?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2.1, h.2.2.2])

example := nevtralizacija_CaOH2_HCl 1 2 1 2 (by norm_num) (by norm_num)

/-- Popolna nevtralizacija: Ba(OH)₂ + 2 HCl → BaCl₂ + 2 H₂O. Ohranitev: Ba, O, H, Cl.
obrazec: »n(\mathrm{HCl}) = 2 \cdot n(\mathrm{Ba(OH)_{2}})« -/
theorem nevtralizacija_BaOH2_HCl (BaOH2 HCl BaCl2 H2O : ℝ)
    (h : BaOH2 = BaCl2 ∧ 2 * BaOH2 = H2O ∧ 2 * BaOH2 + HCl = 2 * H2O ∧ HCl = 2 * BaCl2) :
    HCl = 2 * BaOH2 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_BaOH2_HCl 1 2 1 2 (by norm_num)

/-- Popolna nevtralizacija: Ba(OH)₂ + 2 HNO₃ → Ba(NO₃)₂ + 2 H₂O. Ohranitev: Ba, O, H, N.
obrazec: »n(\mathrm{Ba(OH)_{2}}) : n(\mathrm{HNO_{3}}) = 1 : 2« -/
theorem nevtralizacija_BaOH2_HNO3 (BaOH2 HNO3 BaNO32 H2O : ℝ)
    (h_HNO3 : 0 < HNO3)
    (h : BaOH2 = BaNO32 ∧ 2 * BaOH2 + 3 * HNO3 = 6 * BaNO32 + H2O ∧ 2 * BaOH2 + HNO3 = 2 * H2O ∧ HNO3 = 2 * BaNO32) :
    BaOH2 / HNO3 = 1 / 2 := by
  rw [div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_BaOH2_HNO3 1 2 1 2 (by norm_num) (by norm_num)

/-- Popolna nevtralizacija oksalne kisline: H₂C₂O₄ + 2 NaOH → Na₂C₂O₄ + 2 H₂O. Ohranitev: H, C, O, Na.
obrazec: »n(\mathrm{H_{2}C_{2}O_{4}}) : n(\mathrm{NaOH}) = 1 : 2«
obrazec: »n(\mathrm{NaOH}) = 2\,n(\mathrm{H_2C_2O_4})« -/
theorem nevtralizacija_oksalna (H2C2O4 NaOH Na2C2O4 H2O : ℝ)
    (h_NaOH : 0 < NaOH)
    (h : 2 * H2C2O4 + NaOH = 2 * H2O ∧ 2 * H2C2O4 = 2 * Na2C2O4 ∧ 4 * H2C2O4 + NaOH = 4 * Na2C2O4 + H2O ∧ NaOH = 2 * Na2C2O4) :
    H2C2O4 / NaOH = 1 / 2 ∧ NaOH = 2 * H2C2O4 := by
  refine ⟨?_, ?_⟩
  all_goals first
    | linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
    | (rw [div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2.1, h.2.2.1, h.2.2.2])

example := nevtralizacija_oksalna 1 2 1 2 (by norm_num) (by norm_num)

/-- Nevtralizacija karboksilne kisline (R je poljuben ostanek): RCOOH + NaOH → RCOONa + H₂O. Ohranitev: R, O, H, Na.
obrazec: »n(\mathrm{NaOH}) = n(\mathrm{RCOOH})« -/
theorem nevtralizacija_RCOOH (RCOOH NaOH milo H2O : ℝ)
    (h : RCOOH = milo ∧ 2 * RCOOH + NaOH = 2 * milo + H2O ∧ RCOOH + NaOH = 2 * H2O ∧ NaOH = milo) :
    NaOH = RCOOH := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := nevtralizacija_RCOOH 1 1 1 1 (by norm_num)

/-- Estrenje (R in Q sta ostanka kisline in alkohola): RCOOH + QOH → RCOOQ + H₂O. Ohranitev: R, O, H, Q.
obrazec: »n(\text{ester}) = n(\text{kislina})« -/
theorem estrenje (RCOOH alkohol ester H2O : ℝ)
    (h : RCOOH = ester ∧ 2 * RCOOH + alkohol = 2 * ester + H2O ∧ RCOOH + alkohol = 2 * H2O ∧ alkohol = ester) :
    ester = RCOOH := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := estrenje 1 1 1 1 (by norm_num)

/-- Alkohol in vodikov halogenid (R je alkilna skupina, X je Cl ali Br): ROH + HX → RX + H₂O. Ohranitev: R, O, H, X.
obrazec: »n(\text{produkt}) = n(\text{alkohol})« -/
theorem kloriranje_alkohola (ROH HX RX H2O : ℝ) (h : ROH = RX ∧ ROH = H2O ∧ ROH + HX = 2 * H2O ∧ HX = RX) :
    RX = ROH := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := kloriranje_alkohola 1 1 1 1 (by norm_num)

/-- Etanol in natrij: 2 C₂H₅OH + 2 Na → 2 C₂H₅ONa + H₂. Ohranitev: C, H, O, Na.
obrazec: »n(\mathrm{C_2H_5OH}) = 2\,n(\mathrm{H_2})« -/
theorem etanol_in_natrij (C2H5OH Na C2H5ONa H2 : ℝ)
    (h : 2 * C2H5OH = 2 * C2H5ONa ∧ 6 * C2H5OH = 5 * C2H5ONa + 2 * H2 ∧ C2H5OH = C2H5ONa ∧ Na = C2H5ONa) :
    C2H5OH = 2 * H2 := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := etanol_in_natrij 2 2 2 1 (by norm_num)

/-- Adicija broma: C₂H₄ + Br₂ → C₂H₄Br₂. Ohranitev: C, H, Br.
obrazec: »n(\mathrm{Br_2}) = n(\mathrm{C_{2}H_{4}})« -/
theorem bromiranje_etena (C2H4 Br2 C2H4Br2 : ℝ)
    (h : 2 * C2H4 = 2 * C2H4Br2 ∧ 4 * C2H4 = 4 * C2H4Br2 ∧ 2 * Br2 = 2 * C2H4Br2) :
    Br2 = C2H4 := by
  linarith [h.1, h.2.1, h.2.2]

example := bromiranje_etena 1 1 1 (by norm_num)

/-- Adicija broma: C₃H₆ + Br₂ → C₃H₆Br₂. Ohranitev: C, H, Br.
obrazec: »n(\mathrm{Br_2}) = n(\mathrm{C_{3}H_{6}})« -/
theorem bromiranje_propena (C3H6 Br2 C3H6Br2 : ℝ)
    (h : 3 * C3H6 = 3 * C3H6Br2 ∧ 6 * C3H6 = 6 * C3H6Br2 ∧ 2 * Br2 = 2 * C3H6Br2) :
    Br2 = C3H6 := by
  linarith [h.1, h.2.1, h.2.2]

example := bromiranje_propena 1 1 1 (by norm_num)

/-- Adicija broma: C₄H₈ + Br₂ → C₄H₈Br₂. Ohranitev: C, H, Br.
obrazec: »n(\mathrm{Br_2}) = n(\mathrm{C_{4}H_{8}})« -/
theorem bromiranje_butena (C4H8 Br2 C4H8Br2 : ℝ)
    (h : 4 * C4H8 = 4 * C4H8Br2 ∧ 8 * C4H8 = 8 * C4H8Br2 ∧ 2 * Br2 = 2 * C4H8Br2) :
    Br2 = C4H8 := by
  linarith [h.1, h.2.1, h.2.2]

example := bromiranje_butena 1 1 1 (by norm_num)

/-- Adicija broma do nasičene spojine: C₂H₂ + 2 Br₂ → C₂H₂Br₄. Ohranitev: C, Br (H pove isto kot C).
obrazec: »n(\mathrm{Br_2}) = 2\,n(\mathrm{C_{2}H_{2}})« -/
theorem bromiranje_etina (C2H2 Br2 C2H2Br4 : ℝ)
    (h : 2 * C2H2 = 2 * C2H2Br4 ∧ 2 * Br2 = 4 * C2H2Br4) :
    Br2 = 2 * C2H2 := by
  linarith [h.1, h.2]

example := bromiranje_etina 1 2 1 (by norm_num)

/-- Adicija broma do nasičene spojine: C₃H₄ + 2 Br₂ → C₃H₄Br₄. Ohranitev: C, H, Br.
obrazec: »n(\mathrm{Br_2}) = 2\,n(\mathrm{C_{3}H_{4}})« -/
theorem bromiranje_propina (C3H4 Br2 C3H4Br4 : ℝ)
    (h : 3 * C3H4 = 3 * C3H4Br4 ∧ 4 * C3H4 = 4 * C3H4Br4 ∧ 2 * Br2 = 4 * C3H4Br4) :
    Br2 = 2 * C3H4 := by
  linarith [h.1, h.2.1, h.2.2]

example := bromiranje_propina 1 2 1 (by norm_num)

/-- Adicija broma do nasičene spojine: C₄H₆ + 2 Br₂ → C₄H₆Br₄. Ohranitev: C, H, Br.
obrazec: »n(\mathrm{Br_2}) = 2\,n(\mathrm{C_{4}H_{6}})« -/
theorem bromiranje_butadiena (C4H6 Br2 C4H6Br4 : ℝ)
    (h : 4 * C4H6 = 4 * C4H6Br4 ∧ 6 * C4H6 = 6 * C4H6Br4 ∧ 2 * Br2 = 4 * C4H6Br4) :
    Br2 = 2 * C4H6 := by
  linarith [h.1, h.2.1, h.2.2]

example := bromiranje_butadiena 1 2 1 (by norm_num)

/-- Adicija vodika: C₂H₄ + H₂ → C₂H₆. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = n(\mathrm{C_{2}H_{4}})« -/
theorem hidrogeniranje_etena (C2H4 H2 C2H6 : ℝ)
    (h : 2 * C2H4 = 2 * C2H6 ∧ 4 * C2H4 + 2 * H2 = 6 * C2H6) :
    H2 = C2H4 := by
  linarith [h.1, h.2]

example := hidrogeniranje_etena 1 1 1 (by norm_num)

/-- Adicija vodika: C₃H₆ + H₂ → C₃H₈. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = n(\mathrm{C_{3}H_{6}})« -/
theorem hidrogeniranje_propena (C3H6 H2 C3H8 : ℝ)
    (h : 3 * C3H6 = 3 * C3H8 ∧ 6 * C3H6 + 2 * H2 = 8 * C3H8) :
    H2 = C3H6 := by
  linarith [h.1, h.2]

example := hidrogeniranje_propena 1 1 1 (by norm_num)

/-- Adicija vodika: C₄H₈ + H₂ → C₄H₁₀. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = n(\mathrm{C_{4}H_{8}})« -/
theorem hidrogeniranje_butena (C4H8 H2 C4H10 : ℝ)
    (h : 4 * C4H8 = 4 * C4H10 ∧ 8 * C4H8 + 2 * H2 = 10 * C4H10) :
    H2 = C4H8 := by
  linarith [h.1, h.2]

example := hidrogeniranje_butena 1 1 1 (by norm_num)

/-- Adicija vodika do alkana: C₂H₂ + 2 H₂ → C₂H₆. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = 2\,n(\mathrm{C_{2}H_{2}})« -/
theorem hidrogeniranje_etina (C2H2 H2 C2H6 : ℝ)
    (h : 2 * C2H2 = 2 * C2H6 ∧ 2 * C2H2 + 2 * H2 = 6 * C2H6) :
    H2 = 2 * C2H2 := by
  linarith [h.1, h.2]

example := hidrogeniranje_etina 1 2 1 (by norm_num)

/-- Adicija vodika do alkana: C₃H₄ + 2 H₂ → C₃H₈. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = 2\,n(\mathrm{C_{3}H_{4}})« -/
theorem hidrogeniranje_propina (C3H4 H2 C3H8 : ℝ)
    (h : 3 * C3H4 = 3 * C3H8 ∧ 4 * C3H4 + 2 * H2 = 8 * C3H8) :
    H2 = 2 * C3H4 := by
  linarith [h.1, h.2]

example := hidrogeniranje_propina 1 2 1 (by norm_num)

/-- Adicija vodika do alkana: C₄H₆ + 2 H₂ → C₄H₁₀. Ohranitev: C, H.
obrazec: »n(\mathrm{H_2}) = 2\,n(\mathrm{C_{4}H_{6}})« -/
theorem hidrogeniranje_butadiena (C4H6 H2 C4H10 : ℝ)
    (h : 4 * C4H6 = 4 * C4H10 ∧ 6 * C4H6 + 2 * H2 = 10 * C4H10) :
    H2 = 2 * C4H6 := by
  linarith [h.1, h.2]

example := hidrogeniranje_butadiena 1 2 1 (by norm_num)

/-- Tollensov preizkus v bazičnem (R je ostanek aldehida, ne H): RCHO + 2 Ag⁺ + 3 OH⁻ → RCOO⁻ + 2 Ag + 2 H₂O. Ohranitev: R, H, O, Ag, naboja.
obrazec: »n(\text{aldehid}) = \dfrac{1}{2}\,n(\mathrm{Ag})«
obrazec: »n(\mathrm{Ag}) = 2\,n(\text{aldehid})« -/
theorem tollens (aldehid Ag_ion OH_ion RCOO_ion Ag H2O : ℝ)
    (h : aldehid = RCOO_ion ∧ aldehid + OH_ion = 2 * H2O ∧ aldehid + OH_ion = 2 * RCOO_ion + H2O ∧ Ag_ion = Ag ∧ Ag_ion - OH_ion = -RCOO_ion) :
    aldehid = 1 / 2 * Ag ∧ Ag = 2 * aldehid := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := tollens 1 2 3 1 2 2 (by norm_num)

/-- Fehlingov preizkus v bazičnem (R je ostanek aldehida, ne H): RCHO + 2 Cu²⁺ + 5 OH⁻ → RCOO⁻ + Cu₂O + 3 H₂O. Ohranitev: R, H, O, Cu, naboja.
obrazec: »n(\mathrm{Cu_2O}) = n(\text{aldehid})« -/
theorem fehling (aldehid Cu_ion OH_ion RCOO_ion Cu2O H2O : ℝ)
    (h : aldehid = RCOO_ion ∧ aldehid + OH_ion = 2 * H2O ∧ aldehid + OH_ion = 2 * RCOO_ion + Cu2O + H2O ∧ Cu_ion = 2 * Cu2O ∧ 2 * Cu_ion - OH_ion = -RCOO_ion) :
    Cu2O = aldehid := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := fehling 1 2 5 1 1 3 (by norm_num)

/-- Umiljenje maščobe (R je veriga maščobne kisline): (RCOO)₃C₃H₅ + 3 NaOH → 3 RCOONa + C₃H₅(OH)₃. Ohranitev: R, C, O, H, Na.
obrazec: »n(\mathrm{NaOH}) = 3\,n(\text{maščoba})«
obrazec: »n(\text{milo}) = 3\,n(\text{maščoba})«
obrazec: »n(\text{glicerol}) = n(\text{maščoba})«
obrazec: »n(\text{maščoba}) = \dfrac{n(\mathrm{NaOH})}{3}« -/
theorem umiljenje_NaOH (mascoba NaOH milo glicerol : ℝ)
    (h : 3 * mascoba = milo ∧ 6 * mascoba = milo + 3 * glicerol ∧ 6 * mascoba + NaOH = 2 * milo + 3 * glicerol ∧ 5 * mascoba + NaOH = 8 * glicerol ∧ NaOH = milo) :
    NaOH = 3 * mascoba ∧ milo = 3 * mascoba ∧ glicerol = mascoba ∧ mascoba = NaOH / 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := umiljenje_NaOH 1 3 3 1 (by norm_num)

/-- Umiljenje maščobe (R je veriga maščobne kisline): (RCOO)₃C₃H₅ + 3 KOH → 3 RCOOK + C₃H₅(OH)₃. Ohranitev: R, C, O, H, K.
obrazec: »n(\mathrm{KOH}) = 3\,n(\text{maščoba})«
obrazec: »n(\text{maščoba}) = \dfrac{n(\mathrm{KOH})}{3}« -/
theorem umiljenje_KOH (mascoba KOH milo glicerol : ℝ)
    (h : 3 * mascoba = milo ∧ 6 * mascoba = milo + 3 * glicerol ∧ 6 * mascoba + KOH = 2 * milo + 3 * glicerol ∧ 5 * mascoba + KOH = 8 * glicerol ∧ KOH = milo) :
    KOH = 3 * mascoba ∧ mascoba = KOH / 3 := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := umiljenje_KOH 1 3 3 1 (by norm_num)

/-- Milo v trdi vodi (R je veriga maščobne kisline): 2 RCOONa + Ca²⁺ → (RCOO)₂Ca + 2 Na⁺. Ohranitev: R, O, Na, Ca, naboja.
obrazec: »n(\text{milo}) = 2\,n(\mathrm{Ca^{2+}})«
obrazec: »n(\mathrm{Ca^{2+}}) = \dfrac{n(\text{milo})}{2}« -/
theorem milo_in_kalcij (milo Ca_ion RCOO2Ca Na_ion : ℝ)
    (h : milo = 2 * RCOO2Ca ∧ 2 * milo = 4 * RCOO2Ca ∧ milo = Na_ion ∧ Ca_ion = RCOO2Ca ∧ 2 * Ca_ion = Na_ion) :
    milo = 2 * Ca_ion ∧ Ca_ion = milo / 2 := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := milo_in_kalcij 2 1 1 2 (by norm_num)

/-- Milo v trdi vodi (R je veriga maščobne kisline): 2 RCOONa + Mg²⁺ → (RCOO)₂Mg + 2 Na⁺. Ohranitev: R, O, Na, Mg, naboja.
obrazec: »n(\text{milo}) = 2\,n(\mathrm{Mg^{2+}})«
obrazec: »n(\mathrm{Mg^{2+}}) = \dfrac{n(\text{milo})}{2}« -/
theorem milo_in_magnezij (milo Mg_ion RCOO2Mg Na_ion : ℝ)
    (h : milo = 2 * RCOO2Mg ∧ 2 * milo = 4 * RCOO2Mg ∧ milo = Na_ion ∧ Mg_ion = RCOO2Mg ∧ 2 * Mg_ion = Na_ion) :
    milo = 2 * Mg_ion ∧ Mg_ion = milo / 2 := by
  refine ⟨?_, ?_⟩
  all_goals linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := milo_in_magnezij 2 1 1 2 (by norm_num)

/-- Hidroliza škroba, na eno enoto C₆H₁₀O₅: C₆H₁₀O₅ + H₂O → C₆H₁₂O₆. Ohranitev: C, H, O.
obrazec: »n(\text{glukoza}) = n(\text{enota})« -/
theorem hidroliza_skroba (enota H2O glukoza : ℝ)
    (h : 6 * enota = 6 * glukoza ∧ 10 * enota + 2 * H2O = 12 * glukoza ∧ 5 * enota + H2O = 6 * glukoza) :
    glukoza = enota := by
  linarith [h.1, h.2.1, h.2.2]

example := hidroliza_skroba 1 1 1 (by norm_num)

/-- Fotosinteza: 6 CO₂ + 6 H₂O → C₆H₁₂O₆ + 6 O₂. Ohranitev: C, O, H.
obrazec: »n(\text{glukoza}) = \dfrac{n(\mathrm{CO_2})}{6}« -/
theorem fotosinteza (CO2 H2O glukoza O2 : ℝ)
    (h : CO2 = 6 * glukoza ∧ 2 * CO2 + H2O = 6 * glukoza + 2 * O2 ∧ 2 * H2O = 12 * glukoza) :
    glukoza = CO2 / 6 := by
  linarith [h.1, h.2.1, h.2.2]

example := fotosinteza 6 6 1 6 (by norm_num)

/-- Hidroliza saharoze X–O–Y (X je glukozni, Y fruktozni ostanek): XOY + H₂O → XOH + YOH. Ohranitev: X, O, Y, H.
obrazec: »n(\text{glukoza}) = n(\text{saharoza})« -/
theorem hidroliza_saharoze (saharoza H2O glukoza fruktoza : ℝ)
    (h : saharoza = glukoza ∧ saharoza + H2O = glukoza + fruktoza ∧ saharoza = fruktoza ∧ 2 * H2O = glukoza + fruktoza) :
    glukoza = saharoza := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := hidroliza_saharoze 1 1 1 1 (by norm_num)

/-- Razpad vodikovega jodida: 2 HI → H₂ + I₂. Ohranitev: H, I.
obrazec: »\dfrac{v(\mathrm{H_{2}})}{v(\mathrm{HI})} = \dfrac{1}{2}« -/
theorem razpad_HI (HI H2 I2 v_H2 v_HI V t : ℝ)
    (h_HI : 0 < HI) (hV : 0 < V) (ht : 0 < t) (hv_H2 : v_H2 = H2 / (V * t)) (hv_HI : v_HI = HI / (V * t))
    (h : HI = 2 * H2 ∧ HI = 2 * I2) :
    v_H2 / v_HI = 1 / 2 := by
  subst hv_H2 hv_HI
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := razpad_HI 2 1 1 (1 / (2 * 5)) (2 / (2 * 5)) 2 5 (by norm_num) (by norm_num) (by norm_num) rfl rfl
  (by norm_num)

/-- Oksidacija dušikovega(II) oksida: 2 NO + O₂ → 2 NO₂. Ohranitev: N, O.
obrazec: »\dfrac{v(\mathrm{NO_{2}})}{v(\mathrm{O_{2}})} = \dfrac{2}{1}« -/
theorem oksidacija_NO (NO O2 NO2 v_NO2 v_O2 V t : ℝ)
    (h_O2 : 0 < O2) (hV : 0 < V) (ht : 0 < t) (hv_NO2 : v_NO2 = NO2 / (V * t)) (hv_O2 : v_O2 = O2 / (V * t))
    (h : NO = NO2 ∧ NO + 2 * O2 = 2 * NO2) :
    v_NO2 / v_O2 = 2 / 1 := by
  subst hv_NO2 hv_O2
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := oksidacija_NO 2 1 2 (2 / (2 * 5)) (1 / (2 * 5)) 2 5 (by norm_num) (by norm_num) (by norm_num) rfl
  rfl (by norm_num)

/-- Razpad didušikovega pentaoksida: 2 N₂O₅ → 4 NO₂ + O₂. Ohranitev: N, O.
obrazec: »\dfrac{v(\mathrm{O_{2}})}{v(\mathrm{N_{2}O_{5}})} = \dfrac{1}{2}«
obrazec: »\dfrac{v(\mathrm{NO_{2}})}{v(\mathrm{N_{2}O_{5}})} = \dfrac{4}{2}« -/
theorem razpad_N2O5 (N2O5 NO2 O2 v_O2 v_N2O5 v_NO2 V t : ℝ)
    (h_N2O5 : 0 < N2O5) (hV : 0 < V) (ht : 0 < t) (hv_O2 : v_O2 = O2 / (V * t)) (hv_N2O5 : v_N2O5 = N2O5 /
    (V * t)) (hv_NO2 : v_NO2 = NO2 / (V * t)) (h : 2 * N2O5 = NO2 ∧ 5 * N2O5 = 2 * NO2 + 2 * O2) :
    v_O2 / v_N2O5 = 1 / 2 ∧ v_NO2 / v_N2O5 = 4 / 2 := by
  subst hv_O2 hv_N2O5 hv_NO2
  refine ⟨?_, ?_⟩
  all_goals (rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]; linarith [h.1, h.2])

example := razpad_N2O5 2 4 1 (1 / (2 * 5)) (2 / (2 * 5)) (4 / (2 * 5)) 2 5 (by norm_num) (by norm_num)
  (by norm_num) rfl rfl rfl (by norm_num)

/-- Oksidacija žveplovega(IV) oksida: 2 SO₂ + O₂ → 2 SO₃. Ohranitev: S, O.
obrazec: »\dfrac{v(\mathrm{O_{2}})}{v(\mathrm{SO_{2}})} = \dfrac{1}{2}« -/
theorem oksidacija_SO2 (SO2 O2 SO3 v_O2 v_SO2 V t : ℝ)
    (h_SO2 : 0 < SO2) (hV : 0 < V) (ht : 0 < t) (hv_O2 : v_O2 = O2 / (V * t)) (hv_SO2 : v_SO2 = SO2 /
    (V * t)) (h : SO2 = SO3 ∧ 2 * SO2 + 2 * O2 = 3 * SO3) :
    v_O2 / v_SO2 = 1 / 2 := by
  subst hv_O2 hv_SO2
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := oksidacija_SO2 2 1 2 (1 / (2 * 5)) (2 / (2 * 5)) 2 5 (by norm_num) (by norm_num) (by norm_num)
  rfl rfl (by norm_num)

/-- Razpad vodikovega peroksida: 2 H₂O₂ → 2 H₂O + O₂. Ohranitev: H, O.
obrazec: »\dfrac{v(\mathrm{O_{2}})}{v(\mathrm{H_{2}O_{2}})} = \dfrac{1}{2}« -/
theorem razpad_H2O2 (H2O2 H2O O2 v_O2 v_H2O2 V t : ℝ)
    (h_H2O2 : 0 < H2O2) (hV : 0 < V) (ht : 0 < t) (hv_O2 : v_O2 = O2 / (V * t)) (hv_H2O2 : v_H2O2 = H2O2 /
    (V * t)) (h : 2 * H2O2 = 2 * H2O ∧ 2 * H2O2 = H2O + 2 * O2) :
    v_O2 / v_H2O2 = 1 / 2 := by
  subst hv_O2 hv_H2O2
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := razpad_H2O2 2 2 1 (1 / (2 * 5)) (2 / (2 * 5)) 2 5 (by norm_num) (by norm_num) (by norm_num) rfl
  rfl (by norm_num)

/-- Oksidacija amoniaka: 4 NH₃ + 5 O₂ → 4 NO + 6 H₂O. Ohranitev: N, H, O.
obrazec: »\dfrac{v(\mathrm{H_{2}O})}{v(\mathrm{NH_{3}})} = \dfrac{6}{4}« -/
theorem gorenje_amoniaka (NH3 O2 NO H2O v_H2O v_NH3 V t : ℝ)
    (h_NH3 : 0 < NH3) (hV : 0 < V) (ht : 0 < t) (hv_H2O : v_H2O = H2O / (V * t)) (hv_NH3 : v_NH3 = NH3 /
    (V * t)) (h : NH3 = NO ∧ 3 * NH3 = 2 * H2O ∧ 2 * O2 = NO + H2O) :
    v_H2O / v_NH3 = 6 / 4 := by
  subst hv_H2O hv_NH3
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2.1, h.2.2]

example := gorenje_amoniaka 4 5 4 6 (6 / (2 * 5)) (4 / (2 * 5)) 2 5 (by norm_num) (by norm_num)
  (by norm_num) rfl rfl (by norm_num)

/-- Sinteza amoniaka, hitrosti: N₂ + 3 H₂ → 2 NH₃. Ohranitev: N, H.
obrazec: »\dfrac{v(\mathrm{H_{2}})}{v(\mathrm{NH_{3}})} = \dfrac{3}{2}« -/
theorem sinteza_amoniaka_hitrosti (N2 H2 NH3 v_H2 v_NH3 V t : ℝ)
    (h_NH3 : 0 < NH3) (hV : 0 < V) (ht : 0 < t) (hv_H2 : v_H2 = H2 / (V * t)) (hv_NH3 : v_NH3 = NH3 /
    (V * t)) (h : 2 * N2 = NH3 ∧ 2 * H2 = 3 * NH3) :
    v_H2 / v_NH3 = 3 / 2 := by
  subst hv_H2 hv_NH3
  rw [div_div_div_cancel_right₀ (by positivity), div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := sinteza_amoniaka_hitrosti 1 3 2 (3 / (2 * 5)) (2 / (2 * 5)) 2 5 (by norm_num) (by norm_num)
  (by norm_num) rfl rfl (by norm_num)

/-- Sinteza amoniaka, prostornine: N₂ + 3 H₂ → 2 NH₃. Ohranitev: N, H.
obrazec: »V(\mathrm{N_{2}}) = \dfrac{1}{2} \cdot V(\mathrm{NH_{3}})«
obrazec: »V(\mathrm{H_{2}}) = \dfrac{3}{1} \cdot V(\mathrm{N_{2}})«
obrazec: »V(\mathrm{NH_{3}}) = \dfrac{2}{1} \cdot V(\mathrm{N_{2}})« -/
theorem sinteza_amoniaka_prostornine (N2 H2 NH3 V_N2 V_NH3 V_H2 Vm : ℝ)
    (hV_N2 : V_N2 = N2 * Vm) (hV_NH3 : V_NH3 = NH3 * Vm) (hV_H2 : V_H2 = H2 * Vm)
    (h : 2 * N2 = NH3 ∧ 2 * H2 = 3 * NH3) :
    V_N2 = 1 / 2 * V_NH3 ∧ V_H2 = 3 / 1 * V_N2 ∧ V_NH3 = 2 / 1 * V_N2 := by
  subst hV_N2 hV_NH3 hV_H2
  refine ⟨?_, ?_, ?_⟩
  · rw [show N2 = 1 / 2 * NH3 by linarith [h.1, h.2]]
    ring
  · rw [show H2 = 3 / 1 * N2 by linarith [h.1, h.2]]
    ring
  · rw [show NH3 = 2 / 1 * N2 by linarith [h.1, h.2]]
    ring

example := sinteza_amoniaka_prostornine 1 3 2 (1 * 22.4) (2 * 22.4) (3 * 22.4) 22.4 rfl rfl rfl
  (by norm_num)

/-- Elektroliza vode, prostornine: 2 H₂O → 2 H₂ + O₂. Ohranitev: H, O.
obrazec: »V(\mathrm{H_2}) : V(\mathrm{O_2}) = 2 : 1« -/
theorem elektroliza_vode (H2O H2 O2 V_H2 V_O2 Vm : ℝ)
    (h_O2 : 0 < O2) (hVm : 0 < Vm) (hV_H2 : V_H2 = H2 * Vm) (hV_O2 : V_O2 = O2 * Vm)
    (h : 2 * H2O = 2 * H2 ∧ H2O = 2 * O2) :
    V_H2 / V_O2 = 2 / 1 := by
  subst hV_H2 hV_O2
  rw [mul_div_mul_right _ _ hVm.ne', div_eq_div_iff (by positivity) (by norm_num)]
  linarith [h.1, h.2]

example := elektroliza_vode 2 2 1 (2 * 22.4) (1 * 22.4) 22.4 (by norm_num) (by norm_num) rfl rfl
  (by norm_num)

/-- Popolna disociacija: CaCl₂ → Ca²⁺ + 2 Cl⁻. Ohranitev: Ca, Cl, naboja.
obrazec: »c(\mathrm{Cl^{-}}) = 2 \cdot c(\mathrm{CaCl_{2}})« -/
theorem disociacija_CaCl2 (CaCl2 Ca_ion Cl_ion c_Cl_ion c_CaCl2 V : ℝ)
    (hc_Cl_ion : c_Cl_ion = Cl_ion / V) (hc_CaCl2 : c_CaCl2 = CaCl2 / V)
    (h : CaCl2 = Ca_ion ∧ 2 * CaCl2 = Cl_ion ∧ 0 = 2 * Ca_ion - Cl_ion) :
    c_Cl_ion = 2 * c_CaCl2 := by
  subst hc_Cl_ion hc_CaCl2
  rw [show Cl_ion = 2 * CaCl2 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_CaCl2 1 1 2 (2 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija: MgCl₂ → Mg²⁺ + 2 Cl⁻. Ohranitev: Mg, Cl, naboja.
obrazec: »c(\mathrm{Cl^{-}}) = 2 \cdot c(\mathrm{MgCl_{2}})« -/
theorem disociacija_MgCl2 (MgCl2 Mg_ion Cl_ion c_Cl_ion c_MgCl2 V : ℝ)
    (hc_Cl_ion : c_Cl_ion = Cl_ion / V) (hc_MgCl2 : c_MgCl2 = MgCl2 / V)
    (h : MgCl2 = Mg_ion ∧ 2 * MgCl2 = Cl_ion ∧ 0 = 2 * Mg_ion - Cl_ion) :
    c_Cl_ion = 2 * c_MgCl2 := by
  subst hc_Cl_ion hc_MgCl2
  rw [show Cl_ion = 2 * MgCl2 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_MgCl2 1 1 2 (2 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija: AlCl₃ → Al³⁺ + 3 Cl⁻. Ohranitev: Al, Cl, naboja.
obrazec: »c(\mathrm{Cl^{-}}) = 3 \cdot c(\mathrm{AlCl_{3}})« -/
theorem disociacija_AlCl3 (AlCl3 Al_ion Cl_ion c_Cl_ion c_AlCl3 V : ℝ)
    (hc_Cl_ion : c_Cl_ion = Cl_ion / V) (hc_AlCl3 : c_AlCl3 = AlCl3 / V)
    (h : AlCl3 = Al_ion ∧ 3 * AlCl3 = Cl_ion ∧ 0 = 3 * Al_ion - Cl_ion) :
    c_Cl_ion = 3 * c_AlCl3 := by
  subst hc_Cl_ion hc_AlCl3
  rw [show Cl_ion = 3 * AlCl3 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_AlCl3 1 1 3 (3 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija (PO4 je fosfatni ion kot celota): K₃PO₄ → 3 K⁺ + PO₄³⁻. Ohranitev: K, PO₄, naboja.
obrazec: »c(\mathrm{K^{+}}) = 3 \cdot c(\mathrm{K_{3}PO_{4}})« -/
theorem disociacija_K3PO4 (K3PO4 K_ion PO4 c_K_ion c_K3PO4 V : ℝ)
    (hc_K_ion : c_K_ion = K_ion / V) (hc_K3PO4 : c_K3PO4 = K3PO4 / V)
    (h : 3 * K3PO4 = K_ion ∧ K3PO4 = PO4 ∧ 0 = K_ion - 3 * PO4) :
    c_K_ion = 3 * c_K3PO4 := by
  subst hc_K_ion hc_K3PO4
  rw [show K_ion = 3 * K3PO4 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_K3PO4 1 3 1 (3 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija (NH4 je amonijev, SO4 sulfatni ion kot celota): (NH₄)₂SO₄ → 2 NH₄⁺ + SO₄²⁻. Ohranitev: NH₄, SO₄, naboja.
obrazec: »c(\mathrm{NH_{4}^{+}}) = 2 \cdot c(\mathrm{(NH_{4})_{2}SO_{4}})« -/
theorem disociacija_NH42SO4 (NH42SO4 NH4 SO4 c_NH4 c_NH42SO4 V : ℝ)
    (hc_NH4 : c_NH4 = NH4 / V) (hc_NH42SO4 : c_NH42SO4 = NH42SO4 / V)
    (h : 2 * NH42SO4 = NH4 ∧ NH42SO4 = SO4 ∧ 0 = NH4 - 2 * SO4) :
    c_NH4 = 2 * c_NH42SO4 := by
  subst hc_NH4 hc_NH42SO4
  rw [show NH4 = 2 * NH42SO4 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_NH42SO4 1 2 1 (2 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija (NO3 je nitratni ion kot celota): Ba(NO₃)₂ → Ba²⁺ + 2 NO₃⁻. Ohranitev: Ba, NO₃, naboja.
obrazec: »c(\mathrm{NO_{3}^{-}}) = 2 \cdot c(\mathrm{Ba(NO_{3})_{2}})« -/
theorem disociacija_BaNO32 (BaNO32 Ba_ion NO3 c_NO3 c_BaNO32 V : ℝ)
    (hc_NO3 : c_NO3 = NO3 / V) (hc_BaNO32 : c_BaNO32 = BaNO32 / V)
    (h : BaNO32 = Ba_ion ∧ 2 * BaNO32 = NO3 ∧ 0 = 2 * Ba_ion - NO3) :
    c_NO3 = 2 * c_BaNO32 := by
  subst hc_NO3 hc_BaNO32
  rw [show NO3 = 2 * BaNO32 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_BaNO32 1 1 2 (2 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

/-- Popolna disociacija (SO4 je sulfatni ion kot celota): Na₂SO₄ → 2 Na⁺ + SO₄²⁻. Ohranitev: Na, SO₄, naboja.
obrazec: »c(\mathrm{Na^{+}}) = 2 \cdot c(\mathrm{Na_{2}SO_{4}})« -/
theorem disociacija_Na2SO4 (Na2SO4 Na_ion SO4 c_Na_ion c_Na2SO4 V : ℝ)
    (hc_Na_ion : c_Na_ion = Na_ion / V) (hc_Na2SO4 : c_Na2SO4 = Na2SO4 / V)
    (h : 2 * Na2SO4 = Na_ion ∧ Na2SO4 = SO4 ∧ 0 = Na_ion - 2 * SO4) :
    c_Na_ion = 2 * c_Na2SO4 := by
  subst hc_Na_ion hc_Na2SO4
  rw [show Na_ion = 2 * Na2SO4 by linarith [h.1, h.2.1, h.2.2]]
  ring

example := disociacija_Na2SO4 1 2 1 (2 / 2) (1 / 2) 2 rfl rfl
  (by norm_num)

end Evklid.Generatorji.KemRazmerja
