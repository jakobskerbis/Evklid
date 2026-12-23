/-
Obrazci generatorjev KEM iz novih oblik nalog (server/practice/generators/oblike-kem-*.js, polje `formula`): molekule v
urejeni enačbi, redoks reakcije in preneseni elektroni, ioni v kristalu, stalno masno razmerje, pH, delci v atomu, peptidi,
polisaharidi, deleži in energija.

Kako brati izreke: spremenljivke z imeni snovi (SO2, Cu2_ion …) so števila delcev ali množine, ki se porabijo ali
nastanejo. Predpostavke so ohranitev atomov, naboja in mase ter definicije količin (c = n/V, w, φ = delež, ρ = m/V,
E₁ = E/m, pH = −log₁₀[H₃O⁺]); obrazec iz njih sledi. Kjer je treba še kaj (oktet, popolna nevtralizacija, nevtralni pH 7,
ves O₂ iz peroksida), piše to pri izreku. Količine so realna števila brez enot.
Ni v Leanu: da reakcija res poteče in da so izdelki pravi; `skupina = N(zunanjih e⁻)` (velja le za 1. in 2. skupino) in
`perioda = število lupin` ostaneta nedokazana.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.KemDruge

/-! ## Molekule v urejeni enačbi (števila delcev) -/

/-- Oksidacija žveplovega dioksida: 2 SO₂ + O₂ → 2 SO₃. Ohranitev: S, O.
obrazec: »N(\mathrm{SO_{2}}) = 2 \cdot N(\mathrm{O_{2}})«
obrazec: »N(\mathrm{SO_{3}}) = 2 \cdot N(\mathrm{O_{2}})« -/
theorem molekule_SO3 (SO2 O2 SO3 : ℝ) (h : SO2 = SO3 ∧ 2 * SO2 + 2 * O2 = 3 * SO3) :
    SO2 = 2 * O2 ∧ SO3 = 2 * O2 := by
  constructor <;> linarith [h.1, h.2]

example := molekule_SO3 2 1 2 (by norm_num)

/-- Gorenje metana: CH₄ + 2 O₂ → CO₂ + 2 H₂O. Ohranitev: C, H, O.
obrazec: »N(\mathrm{CO_{2}}) = \dfrac{1}{2} \cdot N(\mathrm{O_{2}})«
obrazec: »N(\mathrm{CH_{4}}) = \dfrac{1}{2} \cdot N(\mathrm{O_{2}})«
obrazec: »N(\mathrm{O_{2}}) = 2 \cdot N(\mathrm{CH_{4}})« -/
theorem molekule_metan (CH4 O2 CO2 H2O : ℝ) (h : CH4 = CO2 ∧ 4 * CH4 = 2 * H2O ∧ 2 * O2 = 2 * CO2 + H2O) :
    CO2 = 1 / 2 * O2 ∧ CH4 = 1 / 2 * O2 ∧ O2 = 2 * CH4 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith [h.1, h.2.1, h.2.2]

example := molekule_metan 1 2 1 2 (by norm_num)

/-- Gorenje vodika: 2 H₂ + O₂ → 2 H₂O. Ohranitev: H, O.
obrazec: »N(\mathrm{H_{2}}) = 2 \cdot N(\mathrm{O_{2}})«
obrazec: »N(\mathrm{O_{2}}) = \dfrac{1}{2} \cdot N(\mathrm{H_{2}})« -/
theorem molekule_voda (H2 O2 H2O : ℝ) (h : 2 * H2 = 2 * H2O ∧ 2 * O2 = H2O) :
    H2 = 2 * O2 ∧ O2 = 1 / 2 * H2 := by
  constructor <;> linarith [h.1, h.2]

example := molekule_voda 2 1 2 (by norm_num)

/-- Vodik in klor: H₂ + Cl₂ → 2 HCl. Ohranitev: H, Cl.
obrazec: »N(\mathrm{HCl}) = 2 \cdot N(\mathrm{H_{2}})« -/
theorem molekule_HCl (H2 Cl2 HCl : ℝ) (h : 2 * H2 = HCl ∧ 2 * Cl2 = HCl) : HCl = 2 * H2 := by
  linarith [h.1, h.2]

example := molekule_HCl 1 1 2 (by norm_num)

/-- Oksidacija amonijaka: 4 NH₃ + 5 O₂ → 4 NO + 6 H₂O. Ohranitev: N, H, O.
obrazec: »N(\mathrm{H_{2}O}) = \dfrac{6}{4} \cdot N(\mathrm{NH_{3}})«
obrazec: »N(\mathrm{O_{2}}) = \dfrac{5}{4} \cdot N(\mathrm{NH_{3}})«
obrazec: »N(\mathrm{NO}) = \dfrac{4}{5} \cdot N(\mathrm{O_{2}})« -/
theorem molekule_NO (NH3 O2 NO H2O : ℝ) (h : NH3 = NO ∧ 3 * NH3 = 2 * H2O ∧ 2 * O2 = NO + H2O) :
    H2O = 6 / 4 * NH3 ∧ O2 = 5 / 4 * NH3 ∧ NO = 4 / 5 * O2 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith [h.1, h.2.1, h.2.2]

example := molekule_NO 4 5 4 6 (by norm_num)

/-- Gorenje etanola: C₂H₅OH + 3 O₂ → 2 CO₂ + 3 H₂O. Ohranitev: C, H, O.
obrazec: »N(\mathrm{O_{2}}) = 3 \cdot N(\mathrm{C_{2}H_{5}OH})« -/
theorem molekule_etanol (C2H5OH O2 CO2 H2O : ℝ)
    (h : 2 * C2H5OH = CO2 ∧ 6 * C2H5OH = 2 * H2O ∧ C2H5OH + 2 * O2 = 2 * CO2 + H2O) : O2 = 3 * C2H5OH := by
  linarith [h.1, h.2.1, h.2.2]

example := molekule_etanol 1 3 2 3 (by norm_num)

/-- Dušik in kisik: N₂ + 2 O₂ → 2 NO₂. Ohranitev: N, O.
obrazec: »N(\mathrm{NO_{2}}) = 2 \cdot N(\mathrm{N_{2}})«
obrazec: »N(\mathrm{N_{2}}) = \dfrac{1}{2} \cdot N(\mathrm{O_{2}})« -/
theorem molekule_NO2 (N2 O2 NO2 : ℝ) (h : 2 * N2 = NO2 ∧ 2 * O2 = 2 * NO2) :
    NO2 = 2 * N2 ∧ N2 = 1 / 2 * O2 := by
  constructor <;> linarith [h.1, h.2]

example := molekule_NO2 1 2 2 (by norm_num)

/-- Sinteza amonijaka: N₂ + 3 H₂ → 2 NH₃. Ohranitev: N, H.
obrazec: »N(\mathrm{NH_{3}}) = \dfrac{2}{3} \cdot N(\mathrm{H_{2}})« -/
theorem molekule_NH3 (N2 H2 NH3 : ℝ) (h : 2 * N2 = NH3 ∧ 2 * H2 = 3 * NH3) : NH3 = 2 / 3 * H2 := by
  linarith [h.1, h.2]

example := molekule_NH3 1 3 2 (by norm_num)

/-! ## Redoks reakcije (množine) -/

/-- Aluminij izpodrine baker: 2 Al + 3 Cu²⁺ → 2 Al³⁺ + 3 Cu. Ohranitev: Al, Cu, naboj.
obrazec: »n(\mathrm{Al}) = \dfrac{2}{3} \cdot n(\mathrm{Cu^{2+}})« -/
theorem redoks_Al_Cu (Al Cu_ion Al_ion Cu : ℝ) (h : Al = Al_ion ∧ Cu_ion = Cu ∧ 2 * Cu_ion = 3 * Al_ion) :
    Al = 2 / 3 * Cu_ion := by
  linarith [h.1, h.2.1, h.2.2]

example := redoks_Al_Cu 2 3 2 3 (by norm_num)

/-- Aluminij v kislini: 2 Al + 6 H⁺ → 2 Al³⁺ + 3 H₂. Ohranitev: Al, H, naboj.
obrazec: »n(\mathrm{Al}) = \dfrac{2}{6} \cdot n(\mathrm{H^{+}})«
obrazec: »n(\mathrm{H^{+}}) = \dfrac{6}{2} \cdot n(\mathrm{Al})« -/
theorem redoks_Al_H (Al H_ion Al_ion H2 : ℝ) (h : Al = Al_ion ∧ H_ion = 2 * H2 ∧ H_ion = 3 * Al_ion) :
    Al = 2 / 6 * H_ion ∧ H_ion = 6 / 2 * Al := by
  constructor <;> linarith [h.1, h.2.1, h.2.2]

example := redoks_Al_H 2 6 2 3 (by norm_num)

/-- Magnezij v kislini: Mg + 2 H⁺ → Mg²⁺ + H₂. Ohranitev: Mg, H, naboj.
obrazec: »n(\mathrm{Mg}) = \dfrac{1}{2} \cdot n(\mathrm{H^{+}})«
obrazec: »n(\mathrm{H^{+}}) = 2 \cdot n(\mathrm{Mg})« -/
theorem redoks_Mg_H (Mg H_ion Mg_ion H2 : ℝ) (h : Mg = Mg_ion ∧ H_ion = 2 * H2 ∧ H_ion = 2 * Mg_ion) :
    Mg = 1 / 2 * H_ion ∧ H_ion = 2 * Mg := by
  constructor <;> linarith [h.1, h.2.1, h.2.2]

example := redoks_Mg_H 1 2 1 1 (by norm_num)

/-- Gorenje magnezija: 2 Mg + O₂ → 2 MgO. Ohranitev: Mg, O.
obrazec: »n(\mathrm{Mg}) = 2 \cdot n(\mathrm{O_2})«
obrazec: »n(\mathrm{O_2}) = \dfrac{1}{2} \cdot n(\mathrm{Mg})« -/
theorem redoks_Mg_O2 (Mg O2 MgO : ℝ) (h : Mg = MgO ∧ 2 * O2 = MgO) : Mg = 2 * O2 ∧ O2 = 1 / 2 * Mg := by
  constructor <;> linarith [h.1, h.2]

example := redoks_Mg_O2 2 1 2 (by norm_num)

/-- Natrij in klor: 2 Na + Cl₂ → 2 NaCl. Ohranitev: Na, Cl.
obrazec: »n(\mathrm{Na}) = 2 \cdot n(\mathrm{Cl_2})«
obrazec: »n(\mathrm{Cl_2}) = \dfrac{1}{2} \cdot n(\mathrm{Na})« -/
theorem redoks_Na_Cl2 (Na Cl2 NaCl : ℝ) (h : Na = NaCl ∧ 2 * Cl2 = NaCl) : Na = 2 * Cl2 ∧ Cl2 = 1 / 2 * Na := by
  constructor <;> linarith [h.1, h.2]

example := redoks_Na_Cl2 2 1 2 (by norm_num)

/-- Brom izpodrine jod: Br₂ + 2 I⁻ → 2 Br⁻ + I₂. Ohranitev: Br, I, naboj.
obrazec: »n(\mathrm{Br_2}) = \dfrac{1}{2} \cdot n(\mathrm{I^{-}})«
obrazec: »n(\mathrm{I^{-}}) = 2 \cdot n(\mathrm{Br_2})« -/
theorem redoks_Br2_I (Br2 I_ion Br_ion I2 : ℝ) (h : 2 * Br2 = Br_ion ∧ I_ion = 2 * I2 ∧ -I_ion = -Br_ion) :
    Br2 = 1 / 2 * I_ion ∧ I_ion = 2 * Br2 := by
  constructor <;> linarith [h.1, h.2.1, h.2.2]

example := redoks_Br2_I 1 2 2 1 (by norm_num)

/-- Klor izpodrine jod: Cl₂ + 2 I⁻ → 2 Cl⁻ + I₂. Ohranitev: Cl, I, naboj.
obrazec: »n(\mathrm{Cl_2}) = \dfrac{1}{2} \cdot n(\mathrm{I^{-}})« -/
theorem redoks_Cl2_I (Cl2 I_ion Cl_ion I2 : ℝ) (h : 2 * Cl2 = Cl_ion ∧ I_ion = 2 * I2 ∧ -I_ion = -Cl_ion) :
    Cl2 = 1 / 2 * I_ion := by
  linarith [h.1, h.2.1, h.2.2]

example := redoks_Cl2_I 1 2 2 1 (by norm_num)

/-- Baker izpodrine srebro: Cu + 2 Ag⁺ → Cu²⁺ + 2 Ag. Ohranitev: Cu, Ag, naboj.
obrazec: »n(\mathrm{Cu}) = \dfrac{1}{2} \cdot n(\mathrm{Ag^{+}})« -/
theorem redoks_Cu_Ag (Cu Ag_ion Cu_ion Ag : ℝ) (h : Cu = Cu_ion ∧ Ag_ion = Ag ∧ Ag_ion = 2 * Cu_ion) :
    Cu = 1 / 2 * Ag_ion := by
  linarith [h.1, h.2.1, h.2.2]

example := redoks_Cu_Ag 1 2 1 2 (by norm_num)

/-! ## Elektroni v polreakciji (e je množina prenesenih elektronov) -/

/-- Redukcija broma: Br₂ + 2 e⁻ → 2 Br⁻. Ohranitev: Br, naboj.
obrazec: »n(e^-) = 2 \cdot n(\mathrm{Br_2})« -/
theorem polreakcija_Br2 (Br2 e Br_ion : ℝ) (h : 2 * Br2 = Br_ion ∧ -e = -Br_ion) : e = 2 * Br2 := by
  linarith [h.1, h.2]

example := polreakcija_Br2 1 2 2 (by norm_num)

/-- Redukcija klora: Cl₂ + 2 e⁻ → 2 Cl⁻. Ohranitev: Cl, naboj.
obrazec: »n(e^-) = 2 \cdot n(\mathrm{Cl_2})« -/
theorem polreakcija_Cl2 (Cl2 e Cl_ion : ℝ) (h : 2 * Cl2 = Cl_ion ∧ -e = -Cl_ion) : e = 2 * Cl2 := by
  linarith [h.1, h.2]

example := polreakcija_Cl2 1 2 2 (by norm_num)

/-- Redukcija bakrovih ionov: Cu²⁺ + 2 e⁻ → Cu. Ohranitev: Cu, naboj.
obrazec: »n(e^-) = \dfrac{6}{3} \cdot n(\mathrm{Cu^{2+}})« -/
theorem polreakcija_Cu2 (Cu_ion e Cu : ℝ) (h : Cu_ion = Cu ∧ 2 * Cu_ion - e = 0) : e = 6 / 3 * Cu_ion := by
  linarith [h.1, h.2]

example := polreakcija_Cu2 1 2 1 (by norm_num)

/-- Oksidacija jodidnih ionov: 2 I⁻ → I₂ + 2 e⁻. Ohranitev: I, naboj.
obrazec: »n(e^-) = \dfrac{2}{2} \cdot n(\mathrm{I^{-}})« -/
theorem polreakcija_I (I_ion I2 e : ℝ) (h : I_ion = 2 * I2 ∧ -I_ion = -e) : e = 2 / 2 * I_ion := by
  linarith [h.1, h.2]

example := polreakcija_I 2 1 2 (by norm_num)

/-- Oksidacija bromidnih ionov: 2 Br⁻ → Br₂ + 2 e⁻. Ohranitev: Br, naboj.
obrazec: »n(e^-) = \dfrac{2}{2} \cdot n(\mathrm{Br^{-}})« -/
theorem polreakcija_Br (Br_ion Br2 e : ℝ) (h : Br_ion = 2 * Br2 ∧ -Br_ion = -e) : e = 2 / 2 * Br_ion := by
  linarith [h.1, h.2]

example := polreakcija_Br 2 1 2 (by norm_num)

/-- Oksidacija magnezija: Mg → Mg²⁺ + 2 e⁻. Ohranitev: Mg, naboj.
obrazec: »n(e^-) = 2 \cdot n(\mathrm{Mg})« -/
theorem polreakcija_Mg (Mg Mg_ion e : ℝ) (h : Mg = Mg_ion ∧ 0 = 2 * Mg_ion - e) : e = 2 * Mg := by
  linarith [h.1, h.2]

example := polreakcija_Mg 1 1 2 (by norm_num)

/-- Oksidacija natrija: Na → Na⁺ + e⁻. Ohranitev: Na, naboj.
obrazec: »n(e^-) = \dfrac{2}{2} \cdot n(\mathrm{Na})« -/
theorem polreakcija_Na (Na Na_ion e : ℝ) (h : Na = Na_ion ∧ 0 = Na_ion - e) : e = 2 / 2 * Na := by
  linarith [h.1, h.2]

example := polreakcija_Na 1 1 1 (by norm_num)

/-- Oksidacija bakra: Cu → Cu²⁺ + 2 e⁻. Ohranitev: Cu, naboj.
obrazec: »n(e^-) = 2 \cdot n(\mathrm{Cu})« -/
theorem polreakcija_Cu (Cu Cu_ion e : ℝ) (h : Cu = Cu_ion ∧ 0 = 2 * Cu_ion - e) : e = 2 * Cu := by
  linarith [h.1, h.2]

example := polreakcija_Cu 1 1 2 (by norm_num)

/-- Oksidacija aluminija: Al → Al³⁺ + 3 e⁻. Ohranitev: Al, naboj.
obrazec: »n(e^-) = \dfrac{6}{2} \cdot n(\mathrm{Al})« -/
theorem polreakcija_Al (Al Al_ion e : ℝ) (h : Al = Al_ion ∧ 0 = 3 * Al_ion - e) : e = 6 / 2 * Al := by
  linarith [h.1, h.2]

example := polreakcija_Al 1 1 3 (by norm_num)

/-- Oksidacija cinka: Zn → Zn²⁺ + 2 e⁻. Ohranitev: Zn, naboj.
obrazec: »n(e^-) = 2 \cdot n(\mathrm{Zn})« -/
theorem polreakcija_Zn (Zn Zn_ion e : ℝ) (h : Zn = Zn_ion ∧ 0 = 2 * Zn_ion - e) : e = 2 * Zn := by
  linarith [h.1, h.2]

example := polreakcija_Zn 1 1 2 (by norm_num)

/-- Redukcija železovih(III) ionov: Fe³⁺ + e⁻ → Fe²⁺. Ohranitev: Fe, naboj.
obrazec: »n(e^-) = \dfrac{2}{2} \cdot n(\mathrm{Fe^{3+}})« -/
theorem polreakcija_Fe3 (Fe3 e Fe2 : ℝ) (h : Fe3 = Fe2 ∧ 3 * Fe3 - e = 2 * Fe2) : e = 2 / 2 * Fe3 := by
  linarith [h.1, h.2]

example := polreakcija_Fe3 1 1 1 (by norm_num)

/-- CuO + H₂ → Cu + H₂O: vsak atom H odda en elektron (z 0 na +1), sprejme jih baker (z +2 na 0). Ohranitev Cu, O, H;
e je množina elektronov, ki jih odda vodik (po en na atom H).
obrazec: »n(e^-) = 2 \cdot n(\mathrm{CuO})« -/
theorem redukcija_CuO (CuO H2 Cu H2O e : ℝ) (h : CuO = Cu ∧ CuO = H2O ∧ 2 * H2 = 2 * H2O) (he : e = 2 * H2) :
    e = 2 * CuO := by
  linarith [h.1, h.2.1, h.2.2]

example := redukcija_CuO 1 1 1 1 2 (by norm_num) (by norm_num)

/-- Alkalijska kovina M (Na, K) in halogen X₂ (F₂, Cl₂, Br₂, I₂): 2 M + X₂ → 2 MX. Ohranitev: M, X (števila delcev).
obrazec: »N(\mathrm{Br_2}) = \dfrac{N(\mathrm{Na})}{2}«
obrazec: »N(\mathrm{I_2}) = \dfrac{N(\mathrm{K})}{2}«
obrazec: »N(\mathrm{Br_2}) = \dfrac{N(\mathrm{K})}{2}«
obrazec: »N(\mathrm{F_2}) = \dfrac{N(\mathrm{Na})}{2}«
obrazec: »N(\mathrm{F_2}) = \dfrac{N(\mathrm{K})}{2}«
obrazec: »N(\mathrm{Cl_2}) = \dfrac{N(\mathrm{Na})}{2}« -/
theorem halogen_in_alkalijska_kovina (M X2 MX : ℝ) (h : M = MX ∧ 2 * X2 = MX) : X2 = M / 2 := by
  linarith [h.1, h.2]

example := halogen_in_alkalijska_kovina 2 1 2 (by norm_num)

/-- Zemeljskoalkalijska kovina M (Mg, Ca) in halogen X₂ (F₂, I₂): M + X₂ → MX₂. Ohranitev: M, X (števila delcev).
obrazec: »N(\mathrm{I_2}) = \dfrac{2 \cdot N(\mathrm{Mg})}{2}«
obrazec: »N(\mathrm{F_2}) = \dfrac{2 \cdot N(\mathrm{Mg})}{2}«
obrazec: »N(\mathrm{F_2}) = \dfrac{2 \cdot N(\mathrm{Ca})}{2}«
obrazec: »N(\mathrm{I_2}) = \dfrac{2 \cdot N(\mathrm{Ca})}{2}« -/
theorem halogen_in_zemeljskoalkalijska_kovina (M X2 MX2 : ℝ) (h : M = MX2 ∧ 2 * X2 = 2 * MX2) :
    X2 = 2 * M / 2 := by
  linarith [h.1, h.2]

example := halogen_in_zemeljskoalkalijska_kovina 1 1 1 (by norm_num)

/-- 2 MnO₄⁻ + 5 C₂O₄²⁻ + 16 H⁺ → 2 Mn²⁺ + 10 CO₂ + 8 H₂O. Ohranitev: Mn, O, C, H, naboj.
obrazec: »n_2 = \dfrac{5}{2} \cdot n_1«
obrazec: »n_1 = \dfrac{2}{5} \cdot n_2« -/
theorem titracija_permanganat_oksalat (n₁ n₂ H Mn CO2 H2O : ℝ)
    (h : n₁ = Mn ∧ 4 * n₁ + 4 * n₂ = 2 * CO2 + H2O ∧ 2 * n₂ = CO2 ∧ H = 2 * H2O ∧ -n₁ - 2 * n₂ + H = 2 * Mn) :
    n₂ = 5 / 2 * n₁ ∧ n₁ = 2 / 5 * n₂ := by
  constructor <;> linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := titracija_permanganat_oksalat 2 5 16 2 10 8 (by norm_num)

/-- 2 MnO₄⁻ + 5 H₂O₂ + 6 H⁺ → 2 Mn²⁺ + 5 O₂ + 8 H₂O. Ohranitev: Mn, O, H, naboj. Ta sama razmerja ne določi (peroksid
lahko tudi razpade), zato je predpostavka še: ves O₂ nastane iz peroksida, ena molekula iz vsake (O gre z −1 na 0).
obrazec: »n_2 = \dfrac{5}{2} \cdot n_1«
obrazec: »n_1 = \dfrac{2}{5} \cdot n_2« -/
theorem titracija_permanganat_peroksid (n₁ n₂ H Mn O2 H2O : ℝ)
    (h : n₁ = Mn ∧ 4 * n₁ + 2 * n₂ = 2 * O2 + H2O ∧ 2 * n₂ + H = 2 * H2O ∧ -n₁ + H = 2 * Mn) (hO : O2 = n₂) :
    n₂ = 5 / 2 * n₁ ∧ n₁ = 2 / 5 * n₂ := by
  constructor <;> linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]

example := titracija_permanganat_peroksid 2 5 6 2 5 8 (by norm_num) (by norm_num)

/-- Cr₂O₇²⁻ + 6 Fe²⁺ + 14 H⁺ → 2 Cr³⁺ + 6 Fe³⁺ + 7 H₂O. Ohranitev: Cr, O, Fe, H, naboj.
obrazec: »n_2 = 6 \cdot n_1«
obrazec: »n_1 = \dfrac{1}{6} \cdot n_2« -/
theorem titracija_dikromat_zelezo (n₁ n₂ H Cr Fe3 H2O : ℝ)
    (h : 2 * n₁ = Cr ∧ 7 * n₁ = H2O ∧ n₂ = Fe3 ∧ H = 2 * H2O ∧ -2 * n₁ + 2 * n₂ + H = 3 * Cr + 3 * Fe3) :
    n₂ = 6 * n₁ ∧ n₁ = 1 / 6 * n₂ := by
  constructor <;> linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := titracija_dikromat_zelezo 1 6 14 2 6 7 (by norm_num)

/-- MnO₄⁻ + 5 Fe²⁺ + 8 H⁺ → Mn²⁺ + 5 Fe³⁺ + 4 H₂O. Ohranitev: Mn, O, Fe, H, naboj.
obrazec: »n_2 = 5 \cdot n_1«
obrazec: »n_1 = \dfrac{1}{5} \cdot n_2« -/
theorem titracija_permanganat_zelezo (n₁ n₂ H Mn Fe3 H2O : ℝ)
    (h : n₁ = Mn ∧ 4 * n₁ = H2O ∧ n₂ = Fe3 ∧ H = 2 * H2O ∧ -n₁ + 2 * n₂ + H = 2 * Mn + 3 * Fe3) :
    n₂ = 5 * n₁ ∧ n₁ = 1 / 5 * n₂ := by
  constructor <;> linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := titracija_permanganat_zelezo 1 5 8 1 5 4 (by norm_num)

/-- c₁ = n₁/V₁.
obrazec: »n_1 = c_1 \cdot V_1«
obrazec: »V_1 = \dfrac{n_1}{c_1}« -/
theorem titracija_c1V1 (c₁ n₁ V₁ : ℝ) (hc₁ : 0 < c₁) (hV₁ : 0 < V₁) (h : c₁ = n₁ / V₁) :
    n₁ = c₁ * V₁ ∧ V₁ = n₁ / c₁ := by
  have h' : n₁ = c₁ * V₁ := by rw [h]; field_simp
  exact ⟨h', by rw [h']; field_simp⟩

example := titracija_c1V1 2 6 3 (by norm_num) (by norm_num) (by norm_num)

/-! ## Ioni v kristalu in raztopini -/

/-- Kristal je nevtralen: K kationov z nabojem +1 (Li⁺, Na⁺, K⁺) in A anionov z nabojem −2 (O²⁻, S²⁻).
obrazec: »N(\mathrm{S^{2-}}) = \dfrac{1}{2} \cdot N(\mathrm{Na^{+}})«
obrazec: »N(\mathrm{K^{+}}) = 2 \cdot N(\mathrm{O^{2-}})«
obrazec: »N(\mathrm{Li^{+}}) = 2 \cdot N(\mathrm{S^{2-}})«
obrazec: »N(\mathrm{Na^{+}}) = 2 \cdot N(\mathrm{S^{2-}})«
obrazec: »N(\mathrm{S^{2-}}) = \dfrac{1}{2} \cdot N(\mathrm{Li^{+}})«
obrazec: »N(\mathrm{O^{2-}}) = \dfrac{1}{2} \cdot N(\mathrm{Li^{+}})«
obrazec: »N(\mathrm{Li^{+}}) = 2 \cdot N(\mathrm{O^{2-}})« -/
theorem ioni_ena_proti_dva (K A : ℝ) (h : 1 * K + -2 * A = 0) : A = 1 / 2 * K ∧ K = 2 * A := by
  constructor <;> linarith

example := ioni_ena_proti_dva 4 2 (by norm_num)

/-- Kristal je nevtralen: K kationov z nabojem +2 (Mg²⁺, Ca²⁺) in A anionov z nabojem −1 (F⁻, Cl⁻).
obrazec: »N(\mathrm{Cl^{-}}) = 2 \cdot N(\mathrm{Ca^{2+}})«
obrazec: »N(\mathrm{Ca^{2+}}) = \dfrac{1}{2} \cdot N(\mathrm{F^{-}})«
obrazec: »N(\mathrm{Mg^{2+}}) = \dfrac{1}{2} \cdot N(\mathrm{Cl^{-}})«
obrazec: »N(\mathrm{F^{-}}) = 2 \cdot N(\mathrm{Ca^{2+}})«
obrazec: »N(\mathrm{F^{-}}) = 2 \cdot N(\mathrm{Mg^{2+}})« -/
theorem ioni_dva_proti_ena (K A : ℝ) (h : 2 * K + -1 * A = 0) : A = 2 * K ∧ K = 1 / 2 * A := by
  constructor <;> linarith

example := ioni_dva_proti_ena 2 4 (by norm_num)

/-- Kristal AlF₃ je nevtralen: naboja ionov sta +3 in −1.
obrazec: »N(\mathrm{F^{-}}) = 3 \cdot N(\mathrm{Al^{3+}})« -/
theorem ioni_aluminijev_fluorid (Al F : ℝ) (h : 3 * Al + -1 * F = 0) : F = 3 * Al := by
  linarith

example := ioni_aluminijev_fluorid 2 6 (by norm_num)

/-- Formulska enota je nevtralna (vsota nabojev njenih ionov je 0): npr. EF₂, X₂O₃, MO, R₂O (enako kloridi, sulfidi); naboj kovine q sledi.
obrazec: »q + 2 \cdot (-1) = 0«
obrazec: »2 \cdot q + 3 \cdot (-2) = 0«
obrazec: »q + (-2) = 0«
obrazec: »2 \cdot q + (-2) = 0« -/
theorem naboj_kovine_v_spojini (q₁ q₂ q₃ q₄ : ℝ) (h₁ : ([q₁, -1, -1] : List ℝ).sum = 0)
    (h₂ : ([q₂, q₂, -2, -2, -2] : List ℝ).sum = 0) (h₃ : ([q₃, -2] : List ℝ).sum = 0)
    (h₄ : ([q₄, q₄, -2] : List ℝ).sum = 0) :
    (q₁ + 2 * -1 = 0 ∧ q₁ = 2) ∧ (2 * q₂ + 3 * -2 = 0 ∧ q₂ = 3) ∧ (q₃ + -2 = 0 ∧ q₃ = 2) ∧ (2 * q₄ + -2 = 0 ∧
    q₄ = 1) := by
  simp only [List.sum_cons, List.sum_nil] at h₁ h₂ h₃ h₄
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

example := naboj_kovine_v_spojini 2 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- N formulskih enot, v vsaki k kationov, vsak je oddal q elektronov (Na₂O: k = 2, q = 1; CaS: 1, 2; NaF: 1, 1).
obrazec: »N(e^-) = N(\text{enote}) \cdot 2 \cdot 1«
obrazec: »N(e^-) = N(\text{enote}) \cdot 1 \cdot 2«
obrazec: »N(e^-) = N(\text{enote}) \cdot 1 \cdot 1« -/
theorem elektroni_v_enotah (N k q : ℕ) : Fintype.card (Fin N × Fin k × Fin q) = N * k * q := by
  simp [mul_assoc]

/-- Popoln razpad: MOH → M⁺ + OH⁻ (Li, Na, K) in M(OH)₂ → M²⁺ + 2 OH⁻ (Mg, Ca, Ba). Ohranitev: M in naboj.
obrazec: »N(\mathrm{OH^-}) = 1 \cdot N(\text{enote})«
obrazec: »N(\mathrm{OH^-}) = 2 \cdot N(\text{enote})« -/
theorem hidroksid_razpade (MOH M₁ OH₁ MOH2 M₂ OH₂ : ℝ) (h₁ : MOH = M₁ ∧ 1 * M₁ - OH₁ = 0)
    (h₂ : MOH2 = M₂ ∧ 2 * M₂ - OH₂ = 0) : OH₁ = 1 * MOH ∧ OH₂ = 2 * MOH2 := by
  constructor <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2]

example := hidroksid_razpade 3 3 3 2 2 4 (by norm_num) (by norm_num)

/-- Popolna nevtralizacija: vsi ioni H⁺ in OH⁻ se porabijo za vodo, H⁺ + OH⁻ → H₂O. Ohranitev: H, O.
obrazec: »N(\mathrm{H^+}) = N(\mathrm{OH^-})« -/
theorem popolna_nevtralizacija (H OH H2O : ℝ) (h : H + OH = 2 * H2O ∧ OH = H2O) : H = OH := by
  linarith [h.1, h.2]

example := popolna_nevtralizacija 2 2 2 (by norm_num)

/-! ## Stalno masno razmerje -/

/-- Spojina ima na n atomov prvega elementa stalno število atomov kisika oziroma žvepla: CaO, CO₂, H₂O (na n molekul 2n
atomov H), CuO, MgO, FeS. Mase atomov so zaokrožene: H 1, C 12, O 16, Mg 24, S 32, Ca 40, Fe 56, Cu 64 (enota u). Levo
je m₂ (kisik oziroma žveplo), v oklepaju desno m₁ (prvi element).
obrazec: »m_2 = \dfrac{2}{5} \cdot m_1«
obrazec: »m_2' = \dfrac{2}{5} \cdot m_1«
obrazec: »m_2 = \dfrac{8}{3} \cdot m_1«
obrazec: »m_2' = \dfrac{8}{3} \cdot m_1«
obrazec: »m_2 = 8 \cdot m_1«
obrazec: »m_2' = 8 \cdot m_1«
obrazec: »m_2 = \dfrac{1}{4} \cdot m_1«
obrazec: »m_2 = \dfrac{2}{3} \cdot m_1«
obrazec: »m_2' = \dfrac{2}{3} \cdot m_1«
obrazec: »m_2 = \dfrac{4}{7} \cdot m_1«
obrazec: »m_2' = \dfrac{4}{7} \cdot m_1«
pogoj: »zaokrožene mase atomov (natančna razmerja se malo razlikujejo)« -/
theorem masno_razmerje (n : ℝ) :
    n * 16 = 2 / 5 * (n * 40) ∧ 2 * n * 16 = 8 / 3 * (n * 12) ∧ n * 16 = 8 * (2 * n * 1) ∧
    n * 16 = 1 / 4 * (n * 64) ∧ n * 16 = 2 / 3 * (n * 24) ∧ n * 32 = 4 / 7 * (n * 56) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Isti reakciji z različnima obsegoma x in x': obe masi sta sorazmerni z obsegom (faktorja k₁, k₂ sta produkta
koeficienta in molske mase).
obrazec: »m_2' = \dfrac{m_2}{m_1} \cdot m_1'« -/
theorem sorazmerni_masi (x x' k₁ k₂ m₁ m₂ m₁' m₂' : ℝ) (hx : 0 < x) (hk₁ : 0 < k₁) (h₁ : m₁ = k₁ * x)
    (h₂ : m₂ = k₂ * x) (h₃ : m₁' = k₁ * x') (h₄ : m₂' = k₂ * x') : m₂' = m₂ / m₁ * m₁' := by
  subst h₁ h₂ h₃ h₄
  field_simp

example := sorazmerni_masi 1 2 36.5 56 36.5 56 73 112 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Ohranitev mase: masa produkta je vsota mas reaktantov (m = m₁ + m₂), masa ostanka in ušlega plina je razlika.
obrazec: »m_2 = m - m_1«
obrazec: »m_o = m_2 - m_2'«
obrazec: »m(\mathrm{CO_2}) = m_1 - m_2« -/
theorem ostanek_in_ohranitev_mase (m m₁ m₂ a b CO₂ d p o : ℝ) (h₁ : m = m₁ + m₂) (h₂ : a = b + CO₂)
    (h₃ : d = p + o) : m₂ = m - m₁ ∧ CO₂ = a - b ∧ o = d - p := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := ostanek_in_ohranitev_mase 84 60 24 25 14 11 49 48 1 (by norm_num) (by norm_num) (by norm_num)

/-- Kislina in baza dasta sol in vodo; masa se ohrani.
obrazec: »m_s = m_1 + m_2 - m_v« -/
theorem masa_soli (m₁ m₂ ms mv : ℝ) (h : m₁ + m₂ = ms + mv) : ms = m₁ + m₂ - mv := by
  linarith

example := masa_soli 36.5 56 74.5 18 (by norm_num)

/-- Ista kislina in ista baza, z = število ionov H⁺ na molekulo kisline: v obeh poskusih je z·c_k·V = c_b·V_b.
obrazec: »V_b' = \dfrac{V_2}{V_1} \cdot V_b« -/
theorem titracija_sorazmerje (z ck cb V₁ V₂ Vb Vb' : ℝ) (hcb : 0 < cb) (hV₁ : 0 < V₁)
    (h₁ : z * ck * V₁ = cb * Vb) (h₂ : z * ck * V₂ = cb * Vb') : Vb' = V₂ / V₁ * Vb := by
  have h : cb * (Vb' * V₁) = cb * (V₂ * Vb) := by linear_combination V₂ * h₁ - V₁ * h₂
  have h' := mul_left_cancel₀ hcb.ne' h
  field_simp
  linarith

example := titracija_sorazmerje 1 2 1 20 40 40 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nevtralna raztopina ima pri 25 °C pH 7 (pove namig naloge); sprememba je razlika končne in začetne vrednosti.
obrazec: »\Delta \mathrm{pH} = 7 - \mathrm{pH}_z«
obrazec: »\Delta \mathrm{pH} = \mathrm{pH}_z - 7«
pogoj: »nevtralna raztopina ima pH 7 (pri 25 °C)« -/
theorem pH_do_nevtralne (z₁ z₂ k d₁ d₂ : ℝ) (hk : k = 7) (h₁ : k = z₁ + d₁) (h₂ : k = z₂ - d₂) :
    d₁ = 7 - z₁ ∧ d₂ = z₂ - 7 := by
  constructor <;> linarith

example := pH_do_nevtralne 5 11 7 2 4 (by norm_num) (by norm_num) (by norm_num)

/-- pH = −log₁₀[H₃O⁺]; koncentracija oksonijevih ionov je 10ⁿ-krat manjša (a) oziroma 10ⁿ-krat večja (b).
obrazec: »\mathrm{pH}_2 = \mathrm{pH}_1 + n«
obrazec: »\mathrm{pH}_2 = \mathrm{pH}_1 - n« -/
theorem pH_desetkrat (H a b : ℝ) (n : ℕ) (hH : 0 < H) (ha : a = H / 10 ^ n) (hb : b = H * 10 ^ n) :
    -Real.logb 10 a = -Real.logb 10 H + n ∧ -Real.logb 10 b = -Real.logb 10 H - n := by
  have h : Real.logb 10 ((10 : ℝ) ^ n) = n := by
    rw [← Real.rpow_natCast, Real.logb_rpow (by norm_num) (by norm_num)]
  rw [ha, hb, Real.logb_div hH.ne' (by positivity), Real.logb_mul hH.ne' (by positivity), h]
  constructor <;> ring

example := pH_desetkrat 0.001 0.0001 0.01 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Atomi, elektroni, vezi -/

/-- Ion z Z protoni, n nevtroni in e elektroni: masno število A = Z + n, naboj q = Z − e; N je število vseh delcev (N_vseh).
obrazec: »N(e^-) = Z - q«
obrazec: »N_{\text{vseh}} = A + N(e^-)« -/
theorem delci_v_ionu (Z n e A q N : ℝ) (hA : A = Z + n) (hq : q = Z - e) (hN : N = Z + n + e) :
    e = Z - q ∧ N = A + e := by
  constructor <;> linarith

example := delci_v_ionu 19 20 18 39 1 57 (by norm_num) (by norm_num) (by norm_num)

/-- V jedru je k nevtronov več kot protonov (Z).
obrazec: »N = Z + k« -/
theorem nevtronov_vec_kot_protonov (N Z k : ℝ) (h : N - Z = k) : N = Z + k := by
  linarith

example := nevtronov_vec_kot_protonov 20 19 1 (by norm_num)

/-- Atom je nevtralen: Z − N(e⁻) = 0.
obrazec: »Z = N(e^-)« -/
theorem vrstno_stevilo_iz_elektronov (Z e : ℝ) (h : Z - e = 0) : Z = e := by
  linarith

example := vrstno_stevilo_iz_elektronov 6 6 (by norm_num)

/-- Zapis k X_i: k enot, v vsaki i atomov elementa (8 Fe₂O₃: k = 8, za kisik i = 3).
obrazec: »N = k \cdot i« -/
theorem atomi_v_zapisu (k i : ℕ) : Fintype.card (Fin k × Fin i) = k * i := by
  simp

/-- N atomov ali molekul, na vsako N₁ stvari (oddanih elektronov, veznih ali neveznih parov, valenčnih elektronov, vezi v
do vodika).
obrazec: »N(e^-) = N \cdot N(\text{zunanjih } e^-)«
obrazec: »N(\text{vezni pari}) = N \cdot N_1«
obrazec: »N(\text{nevezni pari}) = N \cdot N_1«
obrazec: »N(e^-) = N \cdot N_1(e^-)«
obrazec: »N(\mathrm{H}) = N \cdot v« -/
theorem na_vsak_atom_ali_molekulo (N N₁ : ℕ) : Fintype.card (Fin N × Fin N₁) = N * N₁ := by
  simp

/-- Vsak od N atomov z z zunanjimi elektroni jih sprejme a, da jih ima 8 (naloga pove, da jih ima potem 8).
obrazec: »N(e^-) = N \cdot (8 - N(\text{zunanjih } e^-))« -/
theorem sprejeti_elektroni (N z a : ℤ) (h : z + a = 8) : N * a = N * (8 - z) := by
  rw [← h, add_sub_cancel_left]

example := sprejeti_elektroni 29 7 1 (by norm_num)

/-- Atom z z zunanjimi elektroni dobi z vsako enojno vezjo en elektron; naloga pove, da doseže osem zunanjih elektronov.
obrazec: »v = 8 - z« -/
theorem vezi_do_okteta (z v : ℝ) (h : z + v = 8) : v = 8 - z := by
  linarith

example := vezi_do_okteta 5 3 (by norm_num)

/-! ## Molska masa in polimeri -/

/-- Molekula ima a i atomov vrste i z maso m i; mol ima N_A delcev, zato M = N_A·m(molekula) in A_r i = N_A·m i (v g/mol).
obrazec: »M = \text{vsota } (\text{število atomov} \cdot A_r)« -/
theorem molska_masa_iz_atomov {ι : Type} (s : Finset ι) (a m Ar : ι → ℝ) (N_A mm M : ℝ)
    (hm : mm = ∑ i ∈ s, a i * m i) (hM : M = N_A * mm) (hA : ∀ i, Ar i = N_A * m i) :
    M = ∑ i ∈ s, a i * Ar i := by
  rw [hM, hm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [hA]; ring

example := molska_masa_iz_atomov (Finset.range 2) (fun i => 5 + 7 * i) (fun i => 6 - 11 / 2 * i)
  (fun i => 2 * (6 - 11 / 2 * i)) 2 36 72 (by norm_num [Finset.sum_range_succ]) (by norm_num) (fun _ => rfl)

/-- AK₁ + AK₂ → dipeptid + H₂O: masa se ohrani (molske mase, M_v je masa vode).
obrazec: »M = M_{1} + M_{2} - M(\mathrm{H_2O})« -/
theorem dipeptid (M₁ M₂ M Mv : ℝ) (h : M₁ + M₂ = M + Mv) : M = M₁ + M₂ - Mv := by
  linarith

example := dipeptid 131 75 188 18 (by norm_num)

/-- AK₁ + AK₂ + AK₃ → tripeptid + 2 H₂O: ohranijo se masa (M), atomi H (v vodi 2) in atomi O (v vodi 1).
obrazec: »M = M_{1} + M_{2} + M_{3} - 2 \cdot M(\mathrm{H_2O})«
obrazec: »N(\mathrm{H}) = N_1 + N_2 + N_3 - 4«
obrazec: »N(\mathrm{O}) = N_1 + N_2 + N_3 - 2« -/
theorem tripeptid (M₁ M₂ M₃ M Mv H₁ H₂ H₃ H O₁ O₂ O₃ O : ℝ) (hM : M₁ + M₂ + M₃ = M + 2 * Mv)
    (hH : H₁ + H₂ + H₃ = H + 2 * 2) (hO : O₁ + O₂ + O₃ = O + 2 * 1) :
    M = M₁ + M₂ + M₃ - 2 * Mv ∧ H = H₁ + H₂ + H₃ - 4 ∧ O = O₁ + O₂ + O₃ - 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := tripeptid 165 117 117 363 18 11 11 11 29 2 2 2 4 (by norm_num) (by norm_num) (by norm_num)

/-- n molekul glukoze C₆H₁₂O₆ se poveže brez obročev (škrob, celuloza, tudi razvejani glikogen): prva nima vezi, vsaka
naslednja doda eno vez in odcepi eno molekulo vode, zato je vezi (in molekul vode) w z w + 1 = n. Ohranijo se C in O;
hidroliza porabi w vode.
obrazec: »N(\mathrm{H_2O}) = N(\text{enote}) - 1«
obrazec: »N(\mathrm{O}) = 6 \cdot n - (n - 1)«
obrazec: »N(\mathrm{C}) = 6 \cdot n« -/
theorem polisaharid (n w C O : ℝ) (hw : w + 1 = n) (hC : 6 * n = C) (hO : 6 * n = O + w) :
    w = n - 1 ∧ O = 6 * n - (n - 1) ∧ C = 6 * n := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := polisaharid 3 2 18 16 (by norm_num) (by norm_num) (by norm_num)

/-- Kot `polisaharid`; ohrani se masa: n·M_g = M + w·M_v.
obrazec: »M = n \cdot M_g - (n - 1) \cdot M_v«
pogoj: »molekula nima obročev iz enot« -/
theorem masa_polisaharida (n w M Mg Mv : ℝ) (hw : w + 1 = n) (hM : n * Mg = M + w * Mv) :
    M = n * Mg - (n - 1) * Mv := by
  obtain rfl : w = n - 1 := by linarith
  linarith

example := masa_polisaharida 3 2 504 180 18 (by norm_num) (by norm_num)

/-- k nerazvejanih verig, v vsaki n aminokislin in v vezi; v + 1 = n (vsaka aminokislina po prvi doda eno vez).
obrazec: »N(\text{vezi}) = k \cdot (n - 1)« -/
theorem vezi_v_verigah (k n v : ℕ) (h : v + 1 = n) : Fintype.card (Fin k × Fin v) = k * (n - 1) := by
  subst h
  simp

example := vezi_v_verigah 4 148 147 (by norm_num)

/-- Veriga iz n enot z masami m i; M₁ je njihovo povprečje.
obrazec: »M = n \cdot M_1«
obrazec: »n = \dfrac{M}{M_1}«
pogoj: »povprečna masa enote; voda na koncih verige je zanemarjena« -/
theorem masa_beljakovine (n : ℕ) (m : Fin n → ℝ) (M₁ M : ℝ) (hn : 0 < n) (hM₀ : 0 < M₁)
    (hM₁ : M₁ = (∑ i, m i) / n) (h : M = ∑ i, m i) : M = n * M₁ ∧ (n : ℝ) = M / M₁ := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have h' : M = n * M₁ := by rw [h, hM₁]; field_simp
  exact ⟨h', by rw [h']; field_simp⟩

example := masa_beljakovine 2 (fun i => 100 + 20 * (i : ℝ)) 110 220 (by norm_num) (by norm_num)
  (by norm_num [Fin.sum_univ_succ]) (by norm_num [Fin.sum_univ_succ])

/-! ## Deleži, gostota, energija -/

/-- w je masni delež beljakovin v hrani, wN masni delež dušika v beljakovinah (ves dušik je iz beljakovin).
obrazec: »m_b = w \cdot m«
obrazec: »m_b = \dfrac{m(\mathrm{N})}{w(\mathrm{N})}« -/
theorem masa_beljakovin_v_hrani (m mb mN w wN : ℝ) (hm : 0 < m) (hmb : 0 < mb) (hwN : 0 < wN)
    (h₁ : w = mb / m) (h₂ : wN = mN / mb) : mb = w * m ∧ mb = mN / wN := by
  refine ⟨by rw [h₁]; field_simp, ?_⟩
  rw [eq_div_iff hwN.ne', h₂]
  field_simp

example := masa_beljakovin_v_hrani 120 24 3.84 0.2 0.16 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- E₁ je energija na enoto mase, E₁ = E/m.
obrazec: »E = E_1 \cdot m_1«
obrazec: »E = E_1 \cdot m_b« -/
theorem energija_na_gram (E E₁ m : ℝ) (hm : 0 < m) (h : E₁ = E / m) : E = E₁ * m := by
  subst h
  field_simp

example := energija_na_gram 34 17 2 (by norm_num) (by norm_num)

/-- φ = V(plin)/V(zrak).
obrazec: »V(\mathrm{O_2}) = \varphi \cdot V«
obrazec: »V(\mathrm{N_2}) = \varphi \cdot V« -/
theorem prostorninski_delez (φ Vp V : ℝ) (hV : 0 < V) (h : φ = Vp / V) : Vp = φ * V := by
  subst h
  field_simp

example := prostorninski_delez 0.25 25 100 (by norm_num) (by norm_num)

/-- φ = V(etanol)/V(raztopina), vsaka prostornina etanola je merjena posebej, kot pove definicija prostorninskega deleža.
Prostornini etanola se seštejeta; pri redčenju z vodo se prostornina etanola ne spremeni.
obrazec: »V_e = \varphi_1 \cdot V_1 + \varphi_2 \cdot V_2«
obrazec: »\varphi_1 \cdot V_1 = \varphi_2 \cdot V_2« -/
theorem etanol_v_mesanici (φ₁ φ₂ V₁ V₂ e₁ e₂ Ve : ℝ) (hV₁ : 0 < V₁) (hV₂ : 0 < V₂) (h₁ : φ₁ = e₁ / V₁)
    (h₂ : φ₂ = e₂ / V₂) (h : Ve = e₁ + e₂) : Ve = φ₁ * V₁ + φ₂ * V₂ ∧ (e₁ = e₂ → φ₁ * V₁ = φ₂ * V₂) := by
  subst h₁ h₂ h
  refine ⟨by field_simp, fun h => ?_⟩
  rw [h]
  field_simp

example := etanol_v_mesanici 0.8 0.6 300 400 240 240 480 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- ρ = m/V.
obrazec: »V = \dfrac{m}{\rho}« -/
theorem prostornina_iz_gostote (ρ m V : ℝ) (hρ : 0 < ρ) (hV : 0 < V) (h : ρ = m / V) : V = m / ρ := by
  rw [eq_div_iff hρ.ne', h]
  field_simp

example := prostornina_iz_gostote 4.5 9 2 (by norm_num) (by norm_num) (by norm_num)

/-- m₁ je masa CO₂, ki nastane iz enote prostornine plina.
obrazec: »m(\mathrm{CO_2}) = m_1 \cdot V« -/
theorem co2_na_kubicni_meter (m₁ m V : ℝ) (hV : 0 < V) (h : m₁ = m / V) : m = m₁ * V := by
  subst h
  field_simp

example := co2_na_kubicni_meter 2 6 3 (by norm_num) (by norm_num)

/-- H = Q/m je toplota na enoto mase goriva; drugo gorivo naj da enako toploto Q.
obrazec: »Q = H_1 \cdot m_1«
obrazec: »m_2 = \dfrac{Q}{H_2}« -/
theorem enaka_toplota_goriv (Q H₁ H₂ m₁ m₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hH₂ : 0 < H₂)
    (h₁ : H₁ = Q / m₁) (h₂ : H₂ = Q / m₂) : Q = H₁ * m₁ ∧ m₂ = Q / H₂ := by
  refine ⟨by rw [h₁]; field_simp, ?_⟩
  rw [eq_div_iff hH₂.ne', h₂]
  field_simp

example := enaka_toplota_goriv 280 40 28 7 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

end Evklid.Generatorji.KemDruge
