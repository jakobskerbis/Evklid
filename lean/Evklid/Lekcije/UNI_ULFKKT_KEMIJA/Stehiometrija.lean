/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/stehiometrija.md
sha256: f602670bf2ee257a1f9da4f672d0d4f16c95060da0af3121e1b41e58746e6366
Model: množine so v mol, mase v g, molske mase v g/mol, prostornine plina v m³ (naloga: L), tlak v Pa, temperatura v K; `R` = 8,314 in `NA` = 6,022 140 76·10²³ iz lekcije.
Snov je preslikava elementov v število atomov, molska masa `M` je vsota zapisanih relativnih atomskih mas (`Ar`); kjer lekcija računa z zaokroženo molsko maso
(npr. 18,02 za vodo), je ta vstavljena kot podatek. Reakcija je izražena z ohranitvijo atomov (`Ohranitev`: porabljene množine levo, nastale desno); razmerja množin so iz nje izpeljana.
Pri splošnih izrekih velja model reakcijskega obsega n_i = n_{i,0} + ν_iξ. Izvedljiv obseg (`Izvedljiv`) je nenegativen in ne porabi več, kot je na voljo; »največ« je dokazano kot največji element
množice izvedljivih obsegov oziroma mas. »≈« in zaokrožen »=« sta dokazana z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: definicija mola in prehod N = nN_A kot vrstica; zvezi za pline in raztopine (drugi lekciji); vzroki manjšega izkoristka; poskusne napake in značilna mesta;
da snovi res reagirajo; imena izomerov; pravila SI, uporaba v analitiki, besedila nalog, risba, simboli.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Stehiometrija

/-! ## Snovi in zakoni -/

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Na | Al | Fe

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O, .Na, .Al, .Fe]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1.008
  | .C => 12.01
  | .N => 14.01
  | .O => 16.00
  | .Na => 22.99
  | .Al => 26.98
  | .Fe => 55.85

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0
/-- Enota CH₂O. -/
def CH2O : Snov | .C => 1 | .H => 2 | .O => 1 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Ogljikov dioksid. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Voda. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Železov(III) oksid. -/
def Fe2O3 : Snov | .Fe => 2 | .O => 3 | _ => 0
/-- Aluminijev oksid. -/
def Al2O3 : Snov | .Al => 2 | .O => 3 | _ => 0
/-- Aluminij (atomi). -/
def aluminij : Snov | .Al => 1 | _ => 0
/-- Železo (atomi). -/
def zelezo : Snov | .Fe => 1 | _ => 0
/-- Propan C₃H₈. -/
def propan : Snov | .C => 3 | .H => 8 | _ => 0
/-- Spojina C₃H₆O₂. -/
def C3H6O2 : Snov | .C => 3 | .H => 6 | .O => 2 | _ => 0
/-- Natrijev azid. -/
def NaN3 : Snov | .Na => 1 | .N => 3 | _ => 0
/-- Natrij (atomi). -/
def natrij : Snov | .Na => 1 | _ => 0
/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amonijev nitrat NH₄NO₃. -/
def NH4NO3 : Snov | .N => 2 | .H => 4 | .O => 3 | _ => 0
/-- Atomi ogljika. -/
def atC : Snov | .C => 1 | _ => 0
/-- Atomi vodika. -/
def atH : Snov | .H => 1 | _ => 0
/-- Atomi kisika. -/
def atO : Snov | .O => 1 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglukoza : M glukoza = 180.156 := by norm_num [M, vsi, Ar, glukoza]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44.01 := by norm_num [M, vsi, Ar, CO2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mpropan : M propan = 44.094 := by norm_num [M, vsi, Ar, propan]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC3H6O2 : M C3H6O2 = 74.078 := by norm_num [M, vsi, Ar, C3H6O2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mFe2O3 : M Fe2O3 = 159.7 := by norm_num [M, vsi, Ar, Fe2O3]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mAl2O3 : M Al2O3 = 101.96 := by norm_num [M, vsi, Ar, Al2O3]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem maluminij : M aluminij = 26.98 := by norm_num [M, vsi, Ar, aluminij]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mzelezo : M zelezo = 55.85 := by norm_num [M, vsi, Ar, zelezo]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaN3 : M NaN3 = 65.02 := by norm_num [M, vsi, Ar, NaN3]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNH4NO3 : M NH4NO3 = 80.052 := by norm_num [M, vsi, Ar, NH4NO3]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH2O : M CH2O = 30.026 := by norm_num [M, vsi, Ar, CH2O]

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_glukoza (a b c d : ℝ) :
    Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)] ↔ c = 6 * a ∧ d = 6 * a ∧ b = 6 * a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, glukoza, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, glukoza, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (Fe, O, Al) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_termit (a b c d : ℝ) :
    Ohranitev [(a, Fe2O3), (b, aluminij)] [(c, Al2O3), (d, zelezo)] ↔ d = 2 * a ∧ c = a ∧ b = 2 * a := by
  constructor
  · intro h
    have hFe := h .Fe
    have hO := h .O
    have hAl := h .Al
    simp [molAtomov, Fe2O3, aluminij, Al2O3, zelezo] at hFe hO hAl
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, Fe2O3, aluminij, Al2O3, zelezo] <;> linarith

/-- Ohranitev atomov (H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_voda (a b c : ℝ) :
    Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ a = 2 * b ∧ c = 2 * b := by
  constructor
  · intro h
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2, O2, H2O] at hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, H2, O2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_propan (a b c d : ℝ) :
    Ohranitev [(a, propan), (b, O2)] [(c, CO2), (d, H2O)] ↔ c = 3 * a ∧ d = 4 * a ∧ b = 5 * a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, propan, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, propan, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (Na, N) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_azid (a b c : ℝ) :
    Ohranitev [(a, NaN3)] [(b, natrij), (c, N2)] ↔ b = a ∧ 2 * c = 3 * a := by
  constructor
  · intro h
    have hNa := h .Na
    have hN := h .N
    simp [molAtomov, NaN3, natrij, N2] at hNa hN
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, NaN3, natrij, N2] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem o_sezig (x y u z a b : ℝ) :
    Ohranitev [(x, atC), (y, atH), (u, atO), (z, O2)] [(a, CO2), (b, H2O)] ↔ x = a ∧ y = 2 * b ∧ u + 2 * z = 2 * a + b := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, atC, atH, atO, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, atC, atH, atO, O2, CO2, H2O] <;> linarith

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- Avogadrova konstanta. -/
noncomputable def NA : ℝ := 6.02214076 * 10 ^ 23
/-- Izkoristek v odstotkih. -/
noncomputable def izk (dejanska teoreticna : ℝ) : ℝ := dejanska / teoreticna * 100
/-- Obseg ξ je izvedljiv za reaktanta z množinama nA, nB in koeficientoma a, b: ni negativen in nobenega reaktanta ne porabi več, kot ga je. -/
def Izvedljiv (nA a nB b ξ : ℝ) : Prop := 0 ≤ ξ ∧ 0 ≤ nA - a * ξ ∧ 0 ≤ nB - b * ξ

/-- pomozno -/
theorem obseg2 {nA a nB b : ℝ} (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ nA) (_hB : 0 ≤ nB) (h : nA / a ≤ nB / b) :
    IsGreatest {ξ | Izvedljiv nA a nB b ξ} (nA / a) ∧ nA - a * (nA / a) = 0 := by
  have e : a * (nA / a) = nA := by field_simp
  have e2 : b * (nB / b) = nB := by field_simp
  have := mul_le_mul_of_nonneg_left h hb.le
  refine ⟨⟨⟨by positivity, by linarith, by linarith⟩, ?_⟩, by linarith⟩
  rintro ξ ⟨-, h1, -⟩
  rw [le_div_iff₀ ha]; linarith

/-! ## Razlaga 1 do 5 -/

/-- Uvod: 2 g vodika porabita okoli 15,9 g kisika (ne 1 g); molekula kisika je 15,9-krat težja od molekule vodika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#uvod
besedilo: »Pravilno pa je okoli $15{,}9\,\mathrm{g}$, ker je molekula kisika skoraj $16$-krat težja od molekule vodika« -/
theorem uvod (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 2) :
    |b * M O2 - 15.9| ≤ 0.05 ∧ |M O2 / M H2 - 16| ≤ 0.5 := by
  have e := (o_voda a b c).1 h
  have h1 : M H2 = 2.016 := by norm_num [M, vsi, Ar, H2]
  have h2 : M O2 = 32 := by norm_num [M, vsi, Ar, O2]
  rw [h1] at hm
  have : b = 1 / 2.016 := by rw [eq_div_iff (by norm_num)]; linarith [e.1]
  rw [this, h1, h2]; norm_num [abs_le]
example := uvod (2 / 2.016) (1 / 2.016) (2 / 2.016) ((o_voda _ _ _).2 (by norm_num)) (by norm_num [M, vsi, Ar, H2])

/-- Razlaga 2, molska masa vode kot vsota atomskih mas (18,016, zaokroženo 18,02).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#molska-masa-vode
besedilo: »$M(\mathrm{H_2O}) = 2 \cdot 1{,}008 + 16{,}00 \approx 18{,}02\,\mathrm{g/mol}$« -/
theorem molska_masa_vode : M H2O = 2 * 1.008 + 16.00 ∧ |M H2O - 18.02| ≤ 0.005 := by norm_num [M, vsi, Ar, H2O, abs_le]

/-- Razlaga 2: vzorec iz N enakih delcev z maso m₀; masa vzorca je Nm₀, molska masa (masa enega mola) N_A·m₀, množina n = N/N_A.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#mnozina-iz-mase
besedilo: »$$n = \frac{m}{M}.$$« -/
theorem mnozina_iz_mase (N m₀ n m Mm : ℝ) (hm₀ : 0 < m₀) (hn : n = N / NA) (hm : m = N * m₀) (hM : Mm = NA * m₀) : n = m / Mm := by
  have : NA ≠ 0 := by norm_num [NA]
  rw [hn, hm, hM]; field_simp
example := mnozina_iz_mase 1 1 (1 / NA) (1 * 1) (NA * 1) one_pos rfl rfl rfl

/-- Razlaga 3: n > 0 molov spojine f ima maso n·M(f), atomi elementa X v njej pa maso n·N(X)·A_r(X); razmerje ni odvisno od n.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#masni-delez
besedilo: »$$w(\mathrm{X}) = \frac{N(\mathrm{X})\,A_\mathrm{r}(\mathrm{X})}{M_\mathrm{r}(\text{spojine})},$$« -/
theorem masni_delez (f : Snov) (X : El) (n : ℝ) (hn : 0 < n) :
    n * f X * Ar X / (n * M f) = f X * Ar X / M f := by rw [mul_assoc, mul_div_mul_left _ _ hn.ne']
example := masni_delez H2O El.H 1 one_pos

/-- Razlaga 3: razmerje mas je enako za vsaki količini vzorca; masni delež vodika v vodi.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#delez-vodika
besedilo: »razmerje mas je neodvisno od količine vzorca. V vodi je $w(\mathrm{H}) = 2{,}016/18{,}02 \approx 0{,}112$« -/
theorem delez_vodika : (∀ (f : Snov) (X : El) (n n' : ℝ), 0 < n → 0 < n' → n * f X * Ar X / (n * M f) = n' * f X * Ar X / (n' * M f)) ∧
    H2O .H * Ar .H = 2.016 ∧ |H2O .H * Ar .H / M H2O - 0.112| ≤ 0.0005 ∧ |(2.016 / 18.02 : ℝ) - 0.112| ≤ 0.0005 := by
  refine ⟨fun f X n n' h h' => by rw [masni_delez f X n h, masni_delez f X n' h'], ?_, ?_, by norm_num [abs_le]⟩ <;>
    norm_num [M, vsi, Ar, H2O, abs_le]
example := delez_vodika.1 H2O El.H 1 2 one_pos two_pos

/-- Razlaga 4: iz ohranitve atomov C, H, O pri sežigu a > 0 mol glukoze: množini CO₂ in glukoze sta v razmerju 6 : 1, masi pa ne (okoli 1,47 : 1).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#razmerje-mnozin
besedilo: »sledi $n(\mathrm{CO_2}) : n(\mathrm{C_6H_{12}O_6}) = 6 : 1$, masi pa sta v povsem drugem razmerju« -/
theorem razmerje_mnozin (a b c d : ℝ) (ha : 0 < a) (h : Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)]) :
    c / a = 6 / 1 ∧ |c * M CO2 / (a * M glukoza) - 1.47| ≤ 0.005 := by
  obtain ⟨e, -, -⟩ := (o_glukoza a b c d).1 h
  have : c * M CO2 / (a * M glukoza) = 6 * M CO2 / M glukoza := by
    rw [e, show 6 * a * M CO2 = a * (6 * M CO2) by ring, mul_div_mul_left _ _ ha.ne']
  rw [this, mCO2, mglukoza, e]
  exact ⟨by field_simp, by norm_num [abs_le]⟩
example := razmerje_mnozin 1 6 6 6 one_pos ((o_glukoza _ _ _ _).2 (by norm_num))

/-- Razlaga 4: reaktant A (stehiometrično število −νA) in produkt B (νB) pri istem obsegu ξ; zreagirana množina A je nA0 − nA, nastala množina B je nB − nB0.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#razmerje-koeficientov
besedilo: »$$\frac{n(\mathrm{A})}{\nu_\mathrm{A}} = \frac{n(\mathrm{B})}{\nu_\mathrm{B}},$$« -/
theorem razmerje_koeficientov (nA0 nB0 nA nB νA νB ξ : ℝ) (hA : 0 < νA) (hB : 0 < νB) (a : nA = nA0 + (-νA) * ξ) (b : nB = nB0 + νB * ξ) :
    (nA0 - nA) / νA = (nB - nB0) / νB := by
  rw [a, b, div_eq_div_iff hA.ne' hB.ne']; ring
example := razmerje_koeficientov 1 0 0 2 1 2 1 one_pos two_pos (by norm_num) (by norm_num)

/-- Razlaga 4, reakcijski obseg: za poljubno mnogo snovi z ν_i ≠ 0 so vsi količniki Δn_i/ν_i enaki ξ; za reaktant (ν_i < 0) je to −Δn_i/|ν_i|.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#reakcijski-obseg
besedilo: »$n_i = n_{i,0} + \nu_i\,\xi$, kjer je $\xi$ **reakcijski obseg** (enota mol), enak za vse snovi. Od tod $\Delta n_i/\nu_i = \xi$ za vsak $i$, kar je zgornja zveza (za reaktant je $-\Delta n_i$ zreagirana množina, $|\nu_i|$ pa njegov koeficient)« -/
theorem reakcijski_obseg {ι : Type} (n n0 ν : ι → ℝ) (ξ : ℝ) (h : ∀ i, n i = n0 i + ν i * ξ) :
    (∀ i, ν i ≠ 0 → (n i - n0 i) / ν i = ξ) ∧ (∀ i, ν i < 0 → -(n i - n0 i) / |ν i| = ξ) := by
  have a : ∀ i, ν i ≠ 0 → (n i - n0 i) / ν i = ξ := fun i hi => by rw [h i]; field_simp; ring
  exact ⟨a, fun i hi => by rw [abs_of_neg hi, neg_div_neg_eq]; exact a i hi.ne⟩
example := (reakcijski_obseg (![0, 2]) (![1, 0]) (![-1, 2]) 1 (by intro i; fin_cases i <;> norm_num)).2 0 (by norm_num)

/-- Premisli: 10 g vodika in 10 g kisika; ves kisik porabi 0,625 mol (1,26 g) vodika, ostane 8,74 g vodika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#enaki-masi
besedilo: »$n(\mathrm{H_2}) = 10/2{,}016 = 4{,}96\,\mathrm{mol}$, $n(\mathrm{O_2}) = 10/32{,}00 = 0{,}3125\,\mathrm{mol}$. Za $0{,}3125\,\mathrm{mol}$ kisika je potrebnih le $0{,}625\,\mathrm{mol}$ vodika ($1{,}26\,\mathrm{g}$), zato ostane okoli $8{,}74\,\mathrm{g}$ vodika.« -/
theorem enaki_masi (a c : ℝ) (h : Ohranitev [(a, H2), (10 / 32.00, O2)] [(c, H2O)]) :
    |(10 / 2.016 : ℝ) - 4.96| ≤ 0.005 ∧ (10 / 32.00 : ℝ) = 0.3125 ∧ a = 0.625 ∧ |a * 2.016 - 1.26| ≤ 0.005 ∧ |10 - a * 2.016 - 8.74| ≤ 0.005 := by
  have e : a = 0.625 := by rw [((o_voda _ _ _).1 h).1]; norm_num
  rw [e]; norm_num [abs_le]
example := enaki_masi 0.625 0.625 ((o_voda _ _ _).2 (by norm_num))

/-! ## Razlaga 6 do 8 -/

/-- Razlaga 6, dokaz: za reaktant z ν < 0 je množina n₀ − |ν|ξ nenegativna natanko pri ξ ≤ n₀/|ν|.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#najvecji-obseg-pogoj
besedilo: »za reaktant je $\nu_i < 0$, zato $n_i = n_{i,0} - |\nu_i|\,\xi \ge 0$ velja le pri $\xi \le n_{i,0}/|\nu_i|$« -/
theorem najvecji_obseg_pogoj (n0 ν ξ : ℝ) (h : ν < 0) : n0 + ν * ξ = n0 - |ν| * ξ ∧ (0 ≤ n0 - |ν| * ξ ↔ ξ ≤ n0 / |ν|) := by
  have hp : 0 < |ν| := abs_pos.2 h.ne
  refine ⟨by rw [abs_of_neg h]; ring, ?_⟩
  rw [le_div_iff₀ hp]; constructor <;> intro h <;> linarith
example := najvecji_obseg_pogoj 1 (-2) 0 (by norm_num)

/-- pomozno -/
theorem obseg_min {ι : Type} (s : Finset ι) (hs : s.Nonempty) (n0 ν : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ n0 i) (hν : ∀ i ∈ s, ν i < 0) :
    IsGreatest {ξ | 0 ≤ ξ ∧ ∀ i ∈ s, 0 ≤ n0 i + ν i * ξ} (s.inf' hs fun i => n0 i / |ν i|) := by
  constructor
  · refine ⟨(Finset.le_inf'_iff hs _).2 fun i hi => div_nonneg (h0 i hi) (abs_nonneg _), fun i hi => ?_⟩
    obtain ⟨a, b⟩ := najvecji_obseg_pogoj (n0 i) (ν i) (s.inf' hs fun i => n0 i / |ν i|) (hν i hi)
    rw [a, b]; exact Finset.inf'_le _ hi
  · rintro ξ ⟨-, h⟩
    refine (Finset.le_inf'_iff hs _).2 fun i hi => ?_
    obtain ⟨a, b⟩ := najvecji_obseg_pogoj (n0 i) (ν i) ξ (hν i hi)
    rw [← b, ← a]; exact h i hi

/-- Razlaga 6: za končno množico reaktantov s je minimum količnikov n_{i,0}/|ν_i| največji obseg, pri katerem so vse množine nenegativne.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#najvecji-obseg
besedilo: »$$\xi_\text{max} = \min_{i\ \text{reaktanti}} \frac{n_{i,0}}{|\nu_i|},$$« -/
theorem najvecji_obseg {ι : Type} (s : Finset ι) (hs : s.Nonempty) (n0 ν : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ n0 i) (hν : ∀ i ∈ s, ν i < 0) :
    IsGreatest {ξ | 0 ≤ ξ ∧ ∀ i ∈ s, 0 ≤ n0 i + ν i * ξ} (s.inf' hs fun i => n0 i / |ν i|) := obseg_min s hs n0 ν h0 hν
example := najvecji_obseg {0, 1} (by simp) (![1, 2] : Fin 2 → ℝ) (![-1, -1]) (by intro i _; fin_cases i <;> norm_num) (by intro i _; fin_cases i <;> norm_num)

/-- Razlaga 6: reaktant k, pri katerem je dosežen minimum, se pri največjem obsegu porabi do konca (noben drug se ne porabi prej: pri manjšem obsegu so vse množine
reaktantov s pozitivno začetno množino še pozitivne); največja množina produkta P (začetna 0) je ν_P·ξ_max.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#porabi-prvi
besedilo: »reaktant, pri katerem je dosežen minimum, pa se porabi prvi. Teoretična množina produkta P je $\nu_\mathrm{P}\,\xi_\text{max}$.« -/
theorem porabi_prvi {ι : Type} (s : Finset ι) (n0 ν : ι → ℝ) (hν : ∀ i ∈ s, ν i < 0) (h0 : ∀ i ∈ s, 0 ≤ n0 i)
    (k : ι) (hk : k ∈ s) (hmin : ∀ i ∈ s, n0 k / |ν k| ≤ n0 i / |ν i|) (νP : ℝ) (hP : 0 < νP) :
    n0 k + ν k * (n0 k / |ν k|) = 0 ∧ (∀ ξ < n0 k / |ν k|, ∀ i ∈ s, 0 < n0 i + ν i * ξ) ∧
    IsGreatest {n | ∃ ξ, 0 ≤ ξ ∧ (∀ i ∈ s, 0 ≤ n0 i + ν i * ξ) ∧ n = νP * ξ} (νP * (n0 k / |ν k|)) := by
  have hp : ∀ i ∈ s, 0 < |ν i| := fun i hi => abs_pos.2 (hν i hi).ne
  refine ⟨?_, fun ξ hξ i hi => ?_, ⟨_, div_nonneg (h0 k hk) (abs_nonneg _), fun i hi => ?_, rfl⟩, ?_⟩
  · rw [(najvecji_obseg_pogoj _ _ _ (hν k hk)).1]; have := (hp k hk).ne'; field_simp; ring
  · have := (lt_div_iff₀ (hp i hi)).1 (hξ.trans_le (hmin i hi))
    rw [(najvecji_obseg_pogoj _ _ _ (hν i hi)).1]; linarith
  · obtain ⟨a, b⟩ := najvecji_obseg_pogoj (n0 i) (ν i) (n0 k / |ν k|) (hν i hi)
    rw [a, b]; exact hmin i hi
  · rintro n ⟨ξ, -, h, rfl⟩
    obtain ⟨a, b⟩ := najvecji_obseg_pogoj (n0 k) (ν k) ξ (hν k hk)
    have := h k hk
    rw [a, b] at this
    exact mul_le_mul_of_nonneg_left this hP.le
example := porabi_prvi {0, 1} (![1, 2] : Fin 2 → ℝ) (![-1, -1]) (by intro i _; fin_cases i <;> norm_num) (by intro i _; fin_cases i <;> norm_num)
  0 (by simp) (by intro i _; fin_cases i <;> norm_num) 1 one_pos

/-- pomozno -/
theorem stopnje (n t η ν : ℕ → ℝ) (h0 : t 0 = n 0) (hn : ∀ k, n (k + 1) = η k * (ν k * n k)) (ht : ∀ k, t (k + 1) = ν k * t k) (s : ℕ) :
    n s = (∏ k ∈ Finset.range s, η k) * (∏ k ∈ Finset.range s, ν k) * n 0 ∧ t s = (∏ k ∈ Finset.range s, ν k) * n 0 := by
  induction s with
  | zero => simp [h0]
  | succ s ih => rw [hn, ht, ih.1, ih.2, Finset.prod_range_succ, Finset.prod_range_succ]; constructor <;> ring

/-- Razlaga 7: n k je množina po k stopnjah z izkoristki η, t k teoretična množina; števci stopenj tečejo od 0. Skupni izkoristek je produkt; za tri stopnje po 0,8 je 0,512.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#vec-stopenj
besedilo: »tri stopnje po $80\,\%$ dajo skupaj le $0{,}8^3 \approx 51\,\%$. *Dokaz* (za izkoristke, izražene z množinami, in stopnje, kjer je produkt prejšnje stopnje omejujoči reaktant naslednje): stopnja $k$ da $n_k = \eta_k \cdot \nu_k n_{k-1}$, kjer je $\nu_k$ stehiometrično razmerje te stopnje. Po $s$ stopnjah je $n_s = (\eta_1\eta_2\cdots\eta_s)(\nu_1\cdots\nu_s)\,n_0$, teoretično pa $(\nu_1\cdots\nu_s)\,n_0$; njuno razmerje je $\eta_1\eta_2\cdots\eta_s$« -/
theorem vec_stopenj (n t η ν : ℕ → ℝ) (h0 : t 0 = n 0) (hp : 0 < n 0) (hν : ∀ k, 0 < ν k)
    (hn : ∀ k, n (k + 1) = η k * (ν k * n k)) (ht : ∀ k, t (k + 1) = ν k * t k) (s : ℕ) :
    n s = (∏ k ∈ Finset.range s, η k) * (∏ k ∈ Finset.range s, ν k) * n 0 ∧ t s = (∏ k ∈ Finset.range s, ν k) * n 0 ∧
    n s / t s = ∏ k ∈ Finset.range s, η k ∧ ((∀ k, η k = 0.8) → n 3 / t 3 = 0.8 ^ 3) ∧ |(0.8 : ℝ) ^ 3 - 0.51| ≤ 0.005 := by
  have q : ∀ s, n s / t s = ∏ k ∈ Finset.range s, η k := fun s => by
    obtain ⟨a, b⟩ := stopnje n t η ν h0 hn ht s
    have : 0 < ∏ k ∈ Finset.range s, ν k := Finset.prod_pos fun k _ => hν k
    rw [a, b]; field_simp
  obtain ⟨a, b⟩ := stopnje n t η ν h0 hn ht s
  exact ⟨a, b, q s, fun h => by rw [q 3]; simp [h], by norm_num [abs_le]⟩
example := (vec_stopenj (fun k => 0.8 ^ k) (fun _ => 1) (fun _ => 0.8) (fun _ => 1) (by norm_num) (by norm_num) (fun _ => one_pos)
  (fun k => by ring) (fun _ => by norm_num) 2).2.2.2.1 (fun _ => rfl)

/-- Premisli: dejanska masa produkta ν_P·ξ·M_P pri izvedljivem obsegu ξ ne presega teoretične (pri največjem obsegu X > 0), zato je izkoristek največ 100 %.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#najvec-sto
besedilo: »Več produkta, kot ga dopušča omejujoči reaktant, ne more nastati, zato izkoristek nad $100\,\%$ pomeni napako.« -/
theorem najvec_sto (nA a nB b X ξ νP MP : ℝ) (hX : IsGreatest {ξ | Izvedljiv nA a nB b ξ} X) (h0 : 0 < X) (hP : 0 < νP) (hM : 0 < MP)
    (h : Izvedljiv nA a nB b ξ) : νP * ξ * MP ≤ νP * X * MP ∧ izk (νP * ξ * MP) (νP * X * MP) ≤ 100 := by
  have h1 : ξ ≤ X := hX.2 h
  have h2 : νP * ξ * MP ≤ νP * X * MP := by gcongr
  refine ⟨h2, ?_⟩
  have : νP * ξ * MP / (νP * X * MP) ≤ 1 := (div_le_one (by positivity)).2 h2
  unfold izk; linarith
example := najvec_sto 1 1 1 1 (1 / 1) 0 1 1 ((obseg2 one_pos one_pos one_pos.le one_pos.le le_rfl).1) (by norm_num) one_pos one_pos (by norm_num [Izvedljiv])

/-- pomozno -/
theorem M_vsota (f : Snov) : M f = 1.008 * f .H + 12.01 * f .C + 14.01 * f .N + 16 * f .O + 22.99 * f .Na + 26.98 * f .Al + 55.85 * f .Fe := by
  norm_num [M, vsi, Ar]; ring

/-- Razlaga 8, 4. korak: molekula f je k-kratnik empirične formule g (z vsaj enim atomom, M(g) > 0); k je količnik molskih mas. Za glukozo in CH₂O je k = 6.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#kratnik
besedilo: »molekulsko formulo dobiš iz molske mase: $k = M(\text{spojine})/M(\text{empirične formule})$.« -/
theorem kratnik (f g : Snov) (k : ℕ) (h : ∀ e, f e = k * g e) (hg : 0 < M g) : (k : ℝ) = M f / M g ∧ M glukoza / M CH2O = 6 := by
  refine ⟨?_, by rw [mglukoza, mCH2O]; norm_num⟩
  rw [eq_div_iff hg.ne', M_vsota f, M_vsota g]; simp only [h]; push_cast; ring
example := kratnik glukoza CH2O 6 (by intro e; cases e <;> rfl) (by rw [mCH2O]; norm_num)

/-- Razlaga 8: iz plinske enačbe pV = nRT in n = m/M (m, M, p, V > 0).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#gostota-pare
besedilo: »za molekulsko potrebujemo še neodvisno izmerjeno molsko maso, npr. iz gostote pare ($M = mRT/(pV)$« -/
theorem gostota_pare (p V T m Mm : ℝ) (hp : 0 < p) (hV : 0 < V) (hM : 0 < Mm) (h : p * V = m / Mm * R * T) : Mm = m * R * T / (p * V) := by
  rw [eq_div_iff (by positivity), h]; field_simp
example := gostota_pare R 1 1 1 1 (by norm_num [R]) one_pos one_pos (by ring)

/-! ## Primer 1 -/

/-- Primer 1, obrazci: množina iz mase, razmerje iz ohranitve atomov, masa produkta c·M(CO₂).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p1-obrazci
besedilo: »$n = \dfrac{m}{M}$, $\quad n(\mathrm{CO_2}) = 6\,n(\mathrm{C_6H_{12}O_6})$, $\quad m = n\,M$« -/
theorem p1_obrazci (a b c d m : ℝ) (h : Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M glukoza = m) :
    a = m / M glukoza ∧ c = 6 * a ∧ c * M CO2 = 6 * (m / M glukoza) * M CO2 := by
  have e := ((o_glukoza a b c d).1 h).1
  have q : a = m / M glukoza := by rw [eq_div_iff (by rw [mglukoza]; norm_num)]; exact hm
  exact ⟨q, e, by rw [e, ← q]⟩
example := p1_obrazci 1 6 6 6 _ ((o_glukoza _ _ _ _).2 (by norm_num)) rfl

/-- Primer 1, 1. korak: molski masi kot vsoti (glukoza natančno 180,156).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p1-molski-masi
besedilo: »Molski masi: $M(\mathrm{C_6H_{12}O_6}) = 6 \cdot 12{,}01 + 12 \cdot 1{,}008 + 6 \cdot 16{,}00 \approx 180{,}16\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 12{,}01 + 2 \cdot 16{,}00 = 44{,}01\,\mathrm{g/mol}$.« -/
theorem p1_molski_masi : M glukoza = 6 * 12.01 + 12 * 1.008 + 6 * 16.00 ∧ |M glukoza - 180.16| ≤ 0.005 ∧ M CO2 = 12.01 + 2 * 16.00 ∧ M CO2 = 44.01 := by
  rw [mglukoza, mCO2]; norm_num [abs_le]
/-- Primer 1, 2. korak: množina 45,0 g glukoze (z natančno in z zaokroženo molsko maso).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p1-mnozina
besedilo: »Množina glukoze (enačba povezuje množine, ne mase): $n = 45{,}0\,\mathrm{g} / 180{,}16\,\mathrm{g/mol} = 0{,}2498\,\mathrm{mol}$.« -/
theorem p1_mnozina (a : ℝ) (hm : a * M glukoza = 45.0) : |a - 0.2498| ≤ 0.00005 ∧ |(45.0 / 180.16 : ℝ) - 0.2498| ≤ 0.00005 := by
  have : a = 45 / 180.156 := by rw [mglukoza] at hm; rw [eq_div_iff (by norm_num)]; linarith
  rw [this]; norm_num [abs_le]
example := p1_mnozina (45 / 180.156) (by rw [mglukoza]; norm_num)
/-- Primer 1, 3. korak: množina CO₂ iz ohranitve atomov.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p1-razmerje
besedilo: »Iz enačbe (koeficient $6$ pri $\mathrm{CO_2}$ proti $1$ pri glukozi): $n(\mathrm{CO_2}) = 6 \cdot 0{,}2498\,\mathrm{mol} = 1{,}499\,\mathrm{mol}$.« -/
theorem p1_razmerje (a b c d : ℝ) (h : Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M glukoza = 45.0) :
    c = 6 * a ∧ |c - 1.499| ≤ 0.0005 ∧ |6 * 0.2498 - (1.499 : ℝ)| ≤ 0.0005 := by
  have e := ((o_glukoza a b c d).1 h).1
  have q := abs_le.1 (p1_mnozina a hm).1
  exact ⟨e, by rw [e, abs_le]; constructor <;> linarith, by norm_num [abs_le]⟩
example := p1_razmerje (45 / 180.156) (6 * (45 / 180.156)) (6 * (45 / 180.156)) (6 * (45 / 180.156)) ((o_glukoza _ _ _ _).2 (by norm_num)) (by rw [mglukoza]; norm_num)
/-- Primer 1, 4. korak: masa nastalega CO₂; je večja od mase glukoze.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p1-masa
besedilo: »Masa: $m(\mathrm{CO_2}) = 1{,}499\,\mathrm{mol} \cdot 44{,}01\,\mathrm{g/mol} \approx 66{,}0\,\mathrm{g}$.« -/
theorem p1_masa (a b c d : ℝ) (h : Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M glukoza = 45.0) :
    |c * M CO2 - 66.0| ≤ 0.05 ∧ |1.499 * 44.01 - (66.0 : ℝ)| ≤ 0.05 ∧ a * M glukoza < c * M CO2 := by
  have e := ((o_glukoza a b c d).1 h).1
  have : a = 45 / 180.156 := by rw [mglukoza] at hm; rw [eq_div_iff (by norm_num)]; linarith
  rw [hm, e, this, mCO2]; norm_num [abs_le]
example := p1_masa (45 / 180.156) (6 * (45 / 180.156)) (6 * (45 / 180.156)) (6 * (45 / 180.156)) ((o_glukoza _ _ _ _).2 (by norm_num)) (by rw [mglukoza]; norm_num)

/-! ## Primer 2 -/

/-- Množina aluminija v 20,0 g. -/
noncomputable def nAl : ℝ := 20.0 / M aluminij
/-- Množina železovega(III) oksida v 50,0 g. -/
noncomputable def nOx : ℝ := 50.0 / M Fe2O3
/-- Mase železa, ki lahko nastanejo iz največ nO mol Fe₂O₃ in največ nA mol Al ob ohranitvi atomov. -/
def MaseFe (nO nA : ℝ) : Set ℝ := {m | ∃ a b c d, 0 ≤ a ∧ a ≤ nO ∧ b ≤ nA ∧ Ohranitev [(a, Fe2O3), (b, aluminij)] [(c, Al2O3), (d, zelezo)] ∧ m = d * M zelezo}
/-- pomozno -/
theorem najvec_fe {nO nA : ℝ} (h0 : 0 ≤ nO) (h : 2 * nO ≤ nA) : IsGreatest (MaseFe nO nA) (2 * nO * M zelezo) := by
  constructor
  · exact ⟨nO, 2 * nO, nO, 2 * nO, h0, le_rfl, h, (o_termit _ _ _ _).2 ⟨rfl, rfl, rfl⟩, rfl⟩
  · rintro m ⟨a, b, c, d, -, h1, -, h2, rfl⟩
    rw [((o_termit _ _ _ _).1 h2).1, mzelezo]; linarith

/-- Primer 2: za reaktanta A, B s koeficientoma a, b > 0 in pozitivnima množinama se pri največjem obsegu A porabi do konca natanko tedaj, ko ima najmanjše razmerje n/ν.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-pravilo
besedilo: »Omejujoči reaktant ima najmanjše razmerje $n/\nu$« -/
theorem p2_pravilo (nA a nB b X : ℝ) (ha : 0 < a) (hb : 0 < b) (hA : 0 < nA) (hB : 0 < nB) (hX : IsGreatest {ξ | Izvedljiv nA a nB b ξ} X) :
    nA - a * X = 0 ↔ nA / a ≤ nB / b := by
  constructor
  · intro h
    have h3 := hX.1.2.2
    have : X = nA / a := by rw [eq_div_iff ha.ne']; linarith
    rw [← this, le_div_iff₀ hb]; linarith
  · intro h
    obtain ⟨g, e⟩ := obseg2 ha hb hA.le hB.le h
    rw [hX.unique g]; exact e
example := p2_pravilo 1 1 1 1 (1 / 1) one_pos one_pos one_pos one_pos (obseg2 one_pos one_pos one_pos.le one_pos.le le_rfl).1

/-- Primer 2, 1. korak: množini iz mas in molskih mas.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-mnozini
besedilo: »$n(\mathrm{Al}) = 20{,}0 / 26{,}98 = 0{,}7413\,\mathrm{mol}$, $n(\mathrm{Fe_2O_3}) = 50{,}0 / 159{,}70 = 0{,}3131\,\mathrm{mol}$.« -/
theorem p2_mnozini : nAl = 20.0 / 26.98 ∧ |nAl - 0.7413| ≤ 0.00005 ∧ nOx = 50.0 / 159.70 ∧ |nOx - 0.3131| ≤ 0.00005 := by
  unfold nAl nOx; rw [maluminij, mFe2O3]; norm_num [abs_le]
/-- Primer 2, 2. korak: razmerji n/ν; največji izvedljivi obseg je n(Fe₂O₃)/1 in pri njem se Fe₂O₃ porabi; aluminija je več, kot ga potrebuje.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-omejujoci
besedilo: »za $\mathrm{Al}$ $0{,}7413/2 = 0{,}3706\,\mathrm{mol}$, za $\mathrm{Fe_2O_3}$ $0{,}3131/1 = 0{,}3131\,\mathrm{mol}$. Manjše je pri $\mathrm{Fe_2O_3}$, zato je **železov(III) oksid omejujoči reaktant**. (Preizkus: za $0{,}3131\,\mathrm{mol}$ $\mathrm{Fe_2O_3}$ potrebujemo $0{,}6262\,\mathrm{mol}$ Al, imamo ga $0{,}7413\,\mathrm{mol}$.)« -/
theorem p2_omejujoci : |nAl / 2 - 0.3706| ≤ 0.00005 ∧ |nOx / 1 - 0.3131| ≤ 0.00005 ∧ nOx / 1 < nAl / 2 ∧
    IsGreatest {ξ | Izvedljiv nOx 1 nAl 2 ξ} (nOx / 1) ∧ nOx - 1 * (nOx / 1) = 0 ∧ |2 * nOx - 0.6262| ≤ 0.00005 ∧ 2 * nOx < nAl := by
  have h : nOx / 1 < nAl / 2 := by unfold nAl nOx; rw [maluminij, mFe2O3]; norm_num
  have hO : 0 ≤ nOx := by unfold nOx; rw [mFe2O3]; norm_num
  have hA : 0 ≤ nAl := by unfold nAl; rw [maluminij]; norm_num
  obtain ⟨g, e⟩ := obseg2 one_pos two_pos hO hA h.le
  refine ⟨?_, ?_, h, g, e, ?_, by linarith⟩ <;> simp only [nAl, nOx, maluminij, mFe2O3] <;> norm_num [abs_le]
/-- Primer 2, 3. korak: največja masa železa, ki jo dopušča ohranitev atomov.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-teoreticna
besedilo: »$n(\mathrm{Fe}) = 2 \cdot 0{,}3131 = 0{,}6262\,\mathrm{mol}$, $m(\mathrm{Fe}) = 0{,}6262 \cdot 55{,}85 \approx 34{,}97\,\mathrm{g}$.« -/
theorem p2_teoreticna : |2 * nOx - 0.6262| ≤ 0.00005 ∧ IsGreatest (MaseFe nOx nAl) (2 * nOx * M zelezo) ∧ |2 * nOx * M zelezo - 34.97| ≤ 0.005 := by
  refine ⟨p2_omejujoci.2.2.2.2.2.1, najvec_fe ?_ p2_omejujoci.2.2.2.2.2.2.le, ?_⟩ <;> unfold nOx <;> rw [mFe2O3]
  · norm_num
  · rw [mzelezo]; norm_num [abs_le]
/-- Primer 2, 4. korak: izkoristek glede na največjo možno maso.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-izkoristek
besedilo: »Izkoristek: $\eta = 30{,}5 / 34{,}97 \cdot 100\,\% \approx 87{,}2\,\%$.« -/
theorem p2_izkoristek : |izk 30.5 (2 * nOx * M zelezo) - 87.2| ≤ 0.05 ∧ |izk 30.5 34.97 - 87.2| ≤ 0.05 := by
  unfold izk nOx; rw [mFe2O3, mzelezo]; norm_num [abs_le]
/-- Primer 2, 5. korak: preostanek aluminija, ko se porabi ves Fe₂O₃.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p2-presezek
besedilo: »porabi se $0{,}6262\,\mathrm{mol}$ Al, ostane $0{,}7413 - 0{,}6262 = 0{,}1151\,\mathrm{mol}$, kar je $0{,}1151 \cdot 26{,}98 \approx 3{,}11\,\mathrm{g}$ aluminija.« -/
theorem p2_presezek (b c d : ℝ) (h : Ohranitev [(nOx, Fe2O3), (b, aluminij)] [(c, Al2O3), (d, zelezo)]) :
    |b - 0.6262| ≤ 0.00005 ∧ |nAl - b - 0.1151| ≤ 0.00005 ∧ |(nAl - b) * M aluminij - 3.11| ≤ 0.005 ∧ |(0.1151 * 26.98 : ℝ) - 3.11| ≤ 0.005 := by
  rw [((o_termit _ _ _ _).1 h).2.2]; unfold nAl nOx; rw [maluminij, mFe2O3]; norm_num [abs_le]
example := p2_presezek (2 * nOx) nOx (2 * nOx) ((o_termit _ _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-! ## Primera 3 in 4 -/

/-- Sežigna analiza vzorca, ki vsebuje x mol C, y mol H, u mol O: z mol O₂ iz zraka, nastane 0,3565 g CO₂ (M 44,01) in 0,1460 g H₂O (M 18,02), masa vzorca 0,2000 g. -/
def Analiza (x y u z : ℝ) : Prop :=
  Ohranitev [(x, atC), (y, atH), (u, atO), (z, O2)] [(0.3565 / 44.01, CO2), (0.1460 / 18.02, H2O)] ∧ x * 12.01 + y * 1.008 + u * 16.00 = 0.2000
/-- pomozno -/
theorem analiza_e {x y u z : ℝ} (h : Analiza x y u z) :
    x = 0.3565 / 44.01 ∧ y = 2 * (0.1460 / 18.02) ∧ u = (0.2 - 0.3565 / 44.01 * 12.01 - 2 * (0.1460 / 18.02) * 1.008) / 16 := by
  obtain ⟨a, b, -⟩ := (o_sezig _ _ _ _ _ _).1 h.1
  refine ⟨a, b, ?_⟩
  have := h.2
  rw [a, b] at this
  rw [eq_div_iff (by norm_num)]; linarith
/-- pomozno -/
theorem analiza_prica : Analiza (0.3565 / 44.01) (2 * (0.1460 / 18.02)) ((0.2 - 0.3565 / 44.01 * 12.01 - 2 * (0.1460 / 18.02) * 1.008) / 16)
    ((2 * (0.3565 / 44.01) + 0.1460 / 18.02 - (0.2 - 0.3565 / 44.01 * 12.01 - 2 * (0.1460 / 18.02) * 1.008) / 16) / 2) :=
  ⟨(o_sezig _ _ _ _ _ _).2 ⟨rfl, rfl, by ring⟩, by norm_num⟩

/-- Primer 3, obrazci: množini C in H iz ohranitve atomov pri sežigu, masa kisika kot razlika, molska masa iz plinske enačbe.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-obrazci
besedilo: »$n(\mathrm{C}) = n(\mathrm{CO_2})$, $\quad n(\mathrm{H}) = 2\,n(\mathrm{H_2O})$, $\quad m(\mathrm{O}) = m(\text{vzorca}) - m(\mathrm{C}) - m(\mathrm{H})$, $\quad M = \dfrac{mRT}{pV}$« -/
theorem p3_obrazci (x y u z a b mv : ℝ) (h : Ohranitev [(x, atC), (y, atH), (u, atO), (z, O2)] [(a, CO2), (b, H2O)])
    (hm : x * M atC + y * M atH + u * M atO = mv) :
    x = a ∧ y = 2 * b ∧ u * M atO = mv - x * M atC - y * M atH ∧
    ∀ p V T m Mm : ℝ, 0 < p → 0 < V → 0 < Mm → p * V = m / Mm * R * T → Mm = m * R * T / (p * V) := by
  obtain ⟨e1, e2, -⟩ := (o_sezig _ _ _ _ _ _).1 h
  exact ⟨e1, e2, by linarith, gostota_pare⟩
example := (p3_obrazci 1 2 0 1.5 1 1 _ ((o_sezig _ _ _ _ _ _).2 (by norm_num)) rfl).2.2.2 R 1 1 1 1 (by norm_num [R]) one_pos one_pos (by ring)

/-- Primer 3, 1. korak: ogljik.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-ogljik
besedilo: »$n(\mathrm{C}) = 0{,}3565 / 44{,}01 = 0{,}008\,100\,\mathrm{mol}$, $m(\mathrm{C}) = 0{,}008\,100 \cdot 12{,}01 = 0{,}097\,29\,\mathrm{g}$.« -/
theorem p3_ogljik (x y u z : ℝ) (h : Analiza x y u z) : x = 0.3565 / 44.01 ∧ |x - 0.008100| ≤ 0.0000005 ∧ |x * 12.01 - 0.09729| ≤ 0.000005 := by
  rw [(analiza_e h).1]; norm_num [abs_le]
example := p3_ogljik _ _ _ _ analiza_prica
/-- Primer 3, 2. korak: vodik.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-vodik
besedilo: »$n(\mathrm{H}) = 2 \cdot 0{,}1460 / 18{,}02 = 0{,}016\,20\,\mathrm{mol}$, $m(\mathrm{H}) = 0{,}016\,20 \cdot 1{,}008 = 0{,}016\,33\,\mathrm{g}$.« -/
theorem p3_vodik (x y u z : ℝ) (h : Analiza x y u z) : y = 2 * 0.1460 / 18.02 ∧ |y - 0.01620| ≤ 0.000005 ∧ |y * 1.008 - 0.01633| ≤ 0.000005 := by
  rw [(analiza_e h).2.1]; norm_num [abs_le]
example := p3_vodik _ _ _ _ analiza_prica
/-- Primer 3, 3. korak: kisik kot razlika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-kisik
besedilo: »$m(\mathrm{O}) = 0{,}2000 - 0{,}097\,29 - 0{,}016\,33 = 0{,}086\,38\,\mathrm{g}$, $n(\mathrm{O}) = 0{,}086\,38/16{,}00 = 0{,}005\,399\,\mathrm{mol}$.« -/
theorem p3_kisik (x y u z : ℝ) (h : Analiza x y u z) : u * 16.00 = 0.2000 - x * 12.01 - y * 1.008 ∧ |u * 16.00 - 0.08638| ≤ 0.000005 ∧
    |u - 0.005399| ≤ 0.0000005 ∧ (0.2000 - 0.09729 - 0.01633 : ℝ) = 0.08638 := by
  refine ⟨by linarith [h.2], ?_⟩
  rw [(analiza_e h).2.2]; norm_num [abs_le]
example := p3_kisik _ _ _ _ analiza_prica
/-- Primer 3, 4. korak: najmanjša je množina kisika; razmerji x/u, y/u na tri decimalke; dvakratnik razmerja 1,5 : 3 : 1 je 3 : 6 : 2, kar je sestava C₃H₆O₂ brez skupnega delitelja.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-razmerje
besedilo: »Delimo z najmanjšo množino ($0{,}005\,399$): $\mathrm{C} : \mathrm{H} : \mathrm{O} = 1{,}500 : 3{,}001 : 1{,}000$. Razmerje $1{,}5$ ni zaokrožitvena napaka, zato vse pomnožimo z $2$: $3 : 6 : 2$. Empirična formula je $\mathrm{C_3H_6O_2}$.« -/
theorem p3_razmerje (x y u z : ℝ) (h : Analiza x y u z) : u < x ∧ u < y ∧ |x / u - 1.500| ≤ 0.0005 ∧ |y / u - 3.001| ≤ 0.0005 ∧ u / u = 1.000 ∧
    (2 * 1.5 : ℝ) = C3H6O2 .C ∧ (2 * 3 : ℝ) = C3H6O2 .H ∧ (2 * 1 : ℝ) = C3H6O2 .O ∧ Nat.gcd (Nat.gcd 3 6) 2 = 1 := by
  obtain ⟨e1, e2, e3⟩ := analiza_e h
  rw [e1, e2, e3]; norm_num [abs_le, C3H6O2]
example := p3_razmerje _ _ _ _ analiza_prica
/-- Primer 3, 5. korak: molska masa pare (g/mol) iz plinske enačbe: 0,250 g, 373,15 K, 101,3 kPa, 103,4 mL.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-molska-masa
besedilo: »$M = \dfrac{0{,}250\,\mathrm{g} \cdot 8{,}314\,\mathrm{J/(mol\,K)} \cdot 373{,}15\,\mathrm{K}}{101{,}3 \cdot 10^3\,\mathrm{Pa} \cdot 1{,}034 \cdot 10^{-4}\,\mathrm{m^3}} \approx 74{,}0\,\mathrm{g/mol}$.« -/
theorem p3_molska_masa (Mm : ℝ) (hM : 0 < Mm) (h : 101.3 * 10 ^ 3 * (1.034 * 10 ^ (-4 : ℤ)) = 0.250 / Mm * R * 373.15) :
    Mm = 0.250 * 8.314 * 373.15 / (101.3 * 10 ^ 3 * (1.034 * 10 ^ (-4 : ℤ))) ∧ |Mm - 74.0| ≤ 0.05 := by
  have := gostota_pare _ _ _ _ Mm (by norm_num) (by norm_num) hM h
  exact ⟨this, by rw [this]; norm_num [R, abs_le]⟩
example := p3_molska_masa (0.250 * 8.314 * 373.15 / (101.3 * 10 ^ 3 * (1.034 * 10 ^ (-4 : ℤ)))) (by norm_num) (by norm_num [R])
/-- Primer 3, 6. korak: molska masa empirične formule (natančno 74,078) in količnik k; k = 1 je edino naravno število, pri katerem je k·M(C₃H₆O₂) do 1 g/mol enako izmerjenim 74,0 g/mol.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p3-kratnik
besedilo: »$M(\mathrm{C_3H_6O_2}) = 3 \cdot 12{,}01 + 6 \cdot 1{,}008 + 2 \cdot 16{,}00 \approx 74{,}08\,\mathrm{g/mol}$, $k = 74{,}0/74{,}08 \approx 1$.« -/
theorem p3_kratnik : M C3H6O2 = 3 * 12.01 + 6 * 1.008 + 2 * 16.00 ∧ |M C3H6O2 - 74.08| ≤ 0.005 ∧ |74.0 / M C3H6O2 - 1| ≤ 0.005 ∧
    ∀ k : ℕ, |k * M C3H6O2 - 74.0| ≤ 1 ↔ k = 1 := by
  rw [mC3H6O2]
  refine ⟨by norm_num, by norm_num [abs_le], by norm_num [abs_le], fun k => ⟨fun h => ?_, fun h => by rw [h]; norm_num [abs_le]⟩⟩
  obtain ⟨a, b⟩ := abs_le.1 h
  have h1 : (0 : ℝ) < k := by by_contra hc; push Not at hc; linarith
  have h2 : (k : ℝ) < 2 := by by_contra hc; push Not at hc; linarith
  have h1' : 0 < k := by exact_mod_cast h1
  have h2' : k < 2 := by exact_mod_cast h2
  omega

/-- Primer 4, obrazci: množina iz mase, razmerje iz ohranitve atomov, masa CO₂.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p4-obrazci
besedilo: »$n = \dfrac{m}{M}$, $\quad n(\mathrm{CO_2}) = 3\,n(\mathrm{C_3H_8})$, $\quad m = n\,M$« -/
theorem p4_obrazci (a b c d m : ℝ) (h : Ohranitev [(a, propan), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M propan = m) :
    a = m / M propan ∧ c = 3 * a ∧ c * M CO2 = 3 * (m / M propan) * M CO2 := by
  have e := ((o_propan a b c d).1 h).1
  have q : a = m / M propan := by rw [eq_div_iff (by rw [mpropan]; norm_num)]; exact hm
  exact ⟨q, e, by rw [e, ← q]⟩
example := p4_obrazci 1 5 3 4 _ ((o_propan _ _ _ _).2 (by norm_num)) rfl
/-- Primer 4, 1. korak: molska masa propana (natančno 44,094).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p4-molska-masa
besedilo: »Molska masa (vsota atomskih mas po formuli): $M(\mathrm{C_3H_8}) = 3 \cdot 12{,}01 + 8 \cdot 1{,}008 \approx 44{,}09\,\mathrm{g/mol}$.« -/
theorem p4_molska_masa : M propan = 3 * 12.01 + 8 * 1.008 ∧ |M propan - 44.09| ≤ 0.005 := by rw [mpropan]; norm_num [abs_le]
/-- Primer 4, 2. korak: z zaokroženo molsko maso 44,09 g/mol (z 44,094 je zadnje mesto 4,989).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p4-mnozina
besedilo: »$n = 220\,\mathrm{g} / 44{,}09\,\mathrm{g/mol} \approx 4{,}990\,\mathrm{mol}$.« -/
theorem p4_mnozina : |(220 / 44.09 : ℝ) - 4.990| ≤ 0.0005 ∧ |220 / M propan - 4.989| ≤ 0.0005 := by rw [mpropan]; norm_num [abs_le]
/-- Primer 4, 3. korak: množina CO₂ iz 220 g propana.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p4-razmerje
besedilo: »$n(\mathrm{CO_2}) = 3 \cdot 4{,}990\,\mathrm{mol} = 14{,}97\,\mathrm{mol}$.« -/
theorem p4_razmerje (a b c d : ℝ) (h : Ohranitev [(a, propan), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M propan = 220) :
    c = 3 * a ∧ (3 * 4.990 : ℝ) = 14.97 ∧ |c - 14.97| ≤ 0.005 := by
  obtain ⟨e1, e2, -⟩ := p4_obrazci a b c d _ h hm
  refine ⟨e2, by norm_num, ?_⟩
  rw [e2, e1, mpropan]; norm_num [abs_le]
example := p4_razmerje (220 / M propan) (5 * (220 / M propan)) (3 * (220 / M propan)) (4 * (220 / M propan)) ((o_propan _ _ _ _).2 ⟨rfl, rfl, rfl⟩)
  (by rw [mpropan]; norm_num)
/-- Primer 4, odgovor: masa CO₂ in razmerje z maso propana.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#p4-masa
besedilo: »$m(\mathrm{CO_2}) = 14{,}97\,\mathrm{mol} \cdot 44{,}01\,\mathrm{g/mol} \approx 659\,\mathrm{g}$, trikrat več od $220\,\mathrm{g}$ propana.« -/
theorem p4_masa (a b c d : ℝ) (h : Ohranitev [(a, propan), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M propan = 220) :
    |c * M CO2 - 659| ≤ 0.5 ∧ |(14.97 * 44.01 : ℝ) - 659| ≤ 0.5 ∧ |c * M CO2 / 220 - 3| ≤ 0.05 := by
  rw [(p4_obrazci a b c d _ h hm).2.2, mpropan, mCO2]; norm_num [abs_le]
example := p4_masa (220 / M propan) (5 * (220 / M propan)) (3 * (220 / M propan)) (4 * (220 / M propan)) ((o_propan _ _ _ _).2 ⟨rfl, rfl, rfl⟩)
  (by rw [mpropan]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: a mol H₂ in b mol O₂ reagira pri a = 2b; masa vodika na 32,00 g kisika je 4,03 g, 2 g vodika z 1 g kisika pa ne reagirata brez ostanka.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#napaka-razmerje-mas
besedilo: »Iz $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ ne sledi, da $2\,\mathrm{g}$ vodika reagira z $1\,\mathrm{g}$ kisika; pravilno je $4{,}03\,\mathrm{g}$ $\mathrm{H_2}$ na $32{,}00\,\mathrm{g}$ $\mathrm{O_2}$.« -/
theorem napaka_razmerje_mas (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) :
    ¬(a * 2.016 = 2 ∧ b * 32.00 = 1) ∧ (b * 32.00 = 32.00 → |a * 2.016 - 4.03| ≤ 0.005) := by
  have e := ((o_voda _ _ _).1 h).1
  refine ⟨fun ⟨h1, h2⟩ => by linarith, fun h1 => ?_⟩
  rw [show a = 2 by linarith]; norm_num [abs_le]
example := (napaka_razmerje_mas 2 1 2 ((o_voda _ _ _).2 (by norm_num))).2 (by norm_num)
/-- Pogoste napake: aluminija je manj po masi, pri največjem obsegu pa ga ostane več kot 0.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#napaka-manjsa-masa
besedilo: »V Primeru 2 je aluminija manj po masi ($20\,\mathrm{g}$ proti $50\,\mathrm{g}$), pa je kljub temu v presežku. Primerjaj $n/\nu$.« -/
theorem napaka_manjsa_masa : nAl * M aluminij = 20 ∧ nOx * M Fe2O3 = 50 ∧ nAl * M aluminij < nOx * M Fe2O3 ∧
    IsGreatest {ξ | Izvedljiv nOx 1 nAl 2 ξ} (nOx / 1) ∧ 0 < nAl - 2 * (nOx / 1) := by
  have a : nAl * M aluminij = 20 := by unfold nAl; rw [maluminij]; norm_num
  have b : nOx * M Fe2O3 = 50 := by unfold nOx; rw [mFe2O3]; norm_num
  exact ⟨a, b, by rw [a, b]; norm_num, p2_omejujoci.2.2.2.1, by linarith [p2_omejujoci.2.2.2.2.2.2]⟩
/-- Pogoste napake: množina atomov kisika v 1 mol O₂.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#napaka-atomi
besedilo: »**Atomi in molekule.** $1\,\mathrm{mol}$ $\mathrm{O_2}$ vsebuje $2\,\mathrm{mol}$ atomov kisika« -/
theorem napaka_atomi : molAtomov [(1, O2)] .O = 2 := by simp [molAtomov, O2]
/-- Pogoste napake: enake množine produktov (a mol CO₂, b mol H₂O, 2a + b > 0) dopuščajo vzorec brez kisika in vzorec s kisikom (obakrat z O₂ iz zraka), zato ga produkti ne določajo;
ko poznamo maso vzorca mv, je množina kisika ena sama.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#napaka-kisik
besedilo: »**Kisik pri sežigni analizi.** Kisika iz mase $\mathrm{CO_2}$ in $\mathrm{H_2O}$ ne moremo izračunati, ker je del kisika prišel iz zraka; dobimo ga kot razliko do mase vzorca.« -/
theorem napaka_kisik (a b : ℝ) (h : 0 < 2 * a + b) :
    (∃ z z' u', 0 < z ∧ 0 < u' ∧ 0 < z' ∧ Ohranitev [(a, atC), (2 * b, atH), (0, atO), (z, O2)] [(a, CO2), (b, H2O)] ∧
      Ohranitev [(a, atC), (2 * b, atH), (u', atO), (z', O2)] [(a, CO2), (b, H2O)]) ∧
    ∀ x y u z mv, Ohranitev [(x, atC), (y, atH), (u, atO), (z, O2)] [(a, CO2), (b, H2O)] → x * 12.01 + y * 1.008 + u * 16 = mv →
      u = (mv - a * 12.01 - 2 * b * 1.008) / 16 := by
  refine ⟨⟨(2 * a + b) / 2, (2 * a + b) / 4, (2 * a + b) / 2, by linarith, by linarith, by linarith, (o_sezig _ _ _ _ _ _).2 ⟨rfl, rfl, by ring⟩,
    (o_sezig _ _ _ _ _ _).2 ⟨rfl, rfl, by ring⟩⟩, fun x y u z mv h1 h2 => ?_⟩
  obtain ⟨e1, e2, -⟩ := (o_sezig _ _ _ _ _ _).1 h1
  rw [e1, e2] at h2
  rw [eq_div_iff (by norm_num)]; linarith
example := (napaka_kisik 1 1 (by norm_num)).2 1 2 1 1 (1 * 12.01 + 2 * 1.008 + 1 * 16) ((o_sezig _ _ _ _ _ _).2 (by norm_num)) rfl

/-- Povzetek (in zveza za izpit): vzorec iz N enakih delcev z maso m₀, masa mola N_A·m₀. N_A je zaokrožena na zapisana mesta.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#povzetek-mnozina
besedilo: »n = m/M = N/N_\mathrm{A}« -/
theorem povzetek_mnozina (N m₀ m Mm : ℝ) (hm₀ : 0 < m₀) (hm : m = N * m₀) (hM : Mm = NA * m₀) :
    m / Mm = N / NA ∧ |NA - 6.022 * 10 ^ 23| ≤ 0.0005 * 10 ^ 23 := by
  exact ⟨(mnozina_iz_mase N m₀ _ m Mm hm₀ rfl hm hM).symm, by norm_num [NA, abs_le]⟩
example := povzetek_mnozina 1 1 (1 * 1) (NA * 1) one_pos rfl rfl
/-- Povzetek: za vsaki dve snovi A, B iste reakcije (predznačeni koeficienti ν ≠ 0, spremembi množin Δn) sta količnika enaka.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#povzetek-koeficienti
besedilo: »Koeficienti urejene enačbe so razmerja množin: $n(\mathrm{A})/\nu_\mathrm{A} = n(\mathrm{B})/\nu_\mathrm{B}$.« -/
theorem povzetek_koeficienti {ι : Type} (n n0 ν : ι → ℝ) (ξ : ℝ) (h : ∀ i, n i = n0 i + ν i * ξ) (A B : ι) (hA : ν A ≠ 0) (hB : ν B ≠ 0) :
    (n A - n0 A) / ν A = (n B - n0 B) / ν B := by
  rw [(reakcijski_obseg n n0 ν ξ h).1 A hA, (reakcijski_obseg n n0 ν ξ h).1 B hB]
example := povzetek_koeficienti (![0, 2]) (![1, 0]) (![-1, 2]) 1 (by intro i; fin_cases i <;> norm_num) 0 1 (by norm_num) (by norm_num)
/-- Povzetek: dve zaporedni stopnji (v množinah, v odstotkih): izkoristek druge stopnje se računa iz množine po prvi. Skupni izkoristek je produkt.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#povzetek-izkoristek
besedilo: »pri več stopnjah se izkoristki množijo« -/
theorem povzetek_izkoristek (n0 n1 n2 ν1 ν2 : ℝ) (h0 : 0 < n0) (h1 : 0 < ν1) (h2 : 0 < ν2) (hn : 0 < n1) :
    izk n2 (ν2 * (ν1 * n0)) / 100 = izk n1 (ν1 * n0) / 100 * (izk n2 (ν2 * n1) / 100) := by
  unfold izk; field_simp
example := povzetek_izkoristek 1 1 1 1 1 one_pos one_pos one_pos one_pos
/-- Povzetek: glukoza je 6-kratnik CH₂O, ki nima skupnega delitelja koeficientov; k je količnik molskih mas za vsako molekulo f = k·g.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#povzetek-molekulska
besedilo: »**molekulska** je njen $k$-kratnik, $k = M/M_\text{emp}$« -/
theorem povzetek_molekulska (f g : Snov) (k : ℕ) (h : ∀ e, f e = k * g e) (hg : 0 < M g) :
    (k : ℝ) = M f / M g ∧ (∀ e, glukoza e = 6 * CH2O e) ∧ Nat.gcd (Nat.gcd (CH2O .C) (CH2O .H)) (CH2O .O) = 1 :=
  ⟨(kratnik f g k h hg).1, by intro e; cases e <;> rfl, by decide⟩
example := povzetek_molekulska glukoza CH2O 6 (by intro e; cases e <;> rfl) (by rw [mCH2O]; norm_num)
/-- Za izpit: iz n_i = n_{i,0} + ν_iξ z ξ ≠ 0 sledi, da je razmerje sprememb množin enako razmerju koeficientov (ν_j ≠ 0).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#izpit-obseg
besedilo: »$n_i = n_{i,0} + \nu_i\xi$ in iz nje izpeljavo, da so koeficienti razmerja množin;« -/
theorem izpit_obseg {ι : Type} (n n0 ν : ι → ℝ) (ξ : ℝ) (hξ : ξ ≠ 0) (h : ∀ i, n i = n0 i + ν i * ξ) (i j : ι) (_hj : ν j ≠ 0) :
    (n i - n0 i) / (n j - n0 j) = ν i / ν j := by
  rw [h i, h j, add_sub_cancel_left, add_sub_cancel_left, mul_div_mul_right _ _ hξ]
example := izpit_obseg (![0, 2]) (![1, 0]) (![-1, 2]) 1 one_ne_zero (by intro i; fin_cases i <;> norm_num) 0 1 (by norm_num)

/-! ## Naloga 1 -/

/-- Množina salicilne kisline: 5,00 g, M = 138,12. -/
noncomputable def nSal : ℝ := 5.00 / 138.12
/-- Množina acetanhidrida: 7,00 mL z gostoto 1,08 g/mL, M = 102,09. -/
noncomputable def nAnh : ℝ := 7.00 * 1.08 / 102.09
/-- Teoretična masa acetilsalicilne kisline (M = 180,16) pri obsegu nSal. -/
noncomputable def mTeor : ℝ := 1 * (nSal / 1) * 180.16
/-- Naloga 1, 1. korak: množini.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-mnozini
besedilo: »$n(\text{salicilne}) = 5{,}00/138{,}12\,\mathrm{mol} = 0{,}036\,20\,\mathrm{mol}$; acetanhidrid ima maso $7{,}00\,\mathrm{mL} \cdot 1{,}08\,\mathrm{g/mL} = 7{,}56\,\mathrm{g}$, torej $n = 7{,}56/102{,}09\,\mathrm{mol} = 0{,}074\,05\,\mathrm{mol}$.« -/
theorem n1_mnozini : |nSal - 0.03620| ≤ 0.000005 ∧ (7.00 * 1.08 : ℝ) = 7.56 ∧ nAnh = 7.56 / 102.09 ∧ |nAnh - 0.07405| ≤ 0.000005 := by
  norm_num [nSal, nAnh, abs_le]
/-- Naloga 1, 2. korak: koeficienta 1; največji obseg je množina salicilne kisline, ki se pri njem porabi.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-omejujoci
besedilo: »Oba koeficienta sta $1$, zato je $n/\nu$ manjši pri salicilni kislini: ta je **omejujoči reaktant**, $\xi_\text{max} = 0{,}036\,20\,\mathrm{mol}$.« -/
theorem n1_omejujoci : nSal / 1 < nAnh / 1 ∧ IsGreatest {ξ | Izvedljiv nSal 1 nAnh 1 ξ} (nSal / 1) ∧ nSal - 1 * (nSal / 1) = 0 ∧ |nSal / 1 - 0.03620| ≤ 0.000005 := by
  have h : nSal / 1 < nAnh / 1 := by norm_num [nSal, nAnh]
  have := obseg2 one_pos one_pos (by norm_num [nSal] : 0 ≤ nSal) (by norm_num [nAnh] : 0 ≤ nAnh) h.le
  exact ⟨h, this.1, this.2, by norm_num [nSal, abs_le]⟩
/-- Naloga 1, 3. korak: presežek acetanhidrida pri največjem obsegu.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-presezek
besedilo: »Presežek: $0{,}074\,05 - 0{,}036\,20 = 0{,}037\,85\,\mathrm{mol}$ acetanhidrida, kar je $0{,}037\,85 \cdot 102{,}09\,\mathrm{g} \approx 3{,}86\,\mathrm{g}$.« -/
theorem n1_presezek : |nAnh - 1 * (nSal / 1) - 0.03785| ≤ 0.000005 ∧ |(nAnh - 1 * (nSal / 1)) * 102.09 - 3.86| ≤ 0.005 ∧
    (0.07405 - 0.03620 : ℝ) = 0.03785 := by norm_num [nSal, nAnh, abs_le]
/-- Naloga 1, 4. korak: teoretična masa.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-teoreticna
besedilo: »Teoretična masa: $m_\text{teor} = 0{,}036\,20 \cdot 180{,}16\,\mathrm{g} = 6{,}522\,\mathrm{g}$.« -/
theorem n1_teoreticna : |mTeor - 6.522| ≤ 0.0005 ∧ |(0.03620 * 180.16 : ℝ) - 6.522| ≤ 0.0005 := by norm_num [mTeor, nSal, abs_le]
/-- Naloga 1, 5. korak: v 5,20 g surovega produkta je 95,0 % čistega.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-izkoristek
besedilo: »$5{,}20 \cdot 0{,}950\,\mathrm{g} = 4{,}94\,\mathrm{g}$; $\eta = 4{,}94/6{,}522 \cdot 100\,\% \approx 75{,}7\,\%$.« -/
theorem n1_izkoristek : (5.20 * 0.950 : ℝ) = 4.94 ∧ |izk (5.20 * 0.950) mTeor - 75.7| ≤ 0.05 ∧ |izk 4.94 6.522 - 75.7| ≤ 0.05 := by
  norm_num [izk, mTeor, nSal, abs_le]
/-- Naloga 1, 6. korak: n mol salicilne kisline da pri izkoristku 0,7574 natanko 100 g produkta, če je n = (100/180,16)/0,7574 (razmerje koeficientov 1 : 1); izkoristek iz 5. koraka je 0,7574 do 0,0001 natančno.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n1-potrebna-masa
besedilo: »Za $100\,\mathrm{g}$ produkta potrebujemo teoretično $100/180{,}16\,\mathrm{mol} = 0{,}5551\,\mathrm{mol}$; pri izkoristku $\eta = 0{,}7574$ moramo vzeti $0{,}5551/0{,}7574\,\mathrm{mol} = 0{,}7329\,\mathrm{mol}$ salicilne kisline, kar je $0{,}7329 \cdot 138{,}12\,\mathrm{g} \approx 101\,\mathrm{g}$.« -/
theorem n1_potrebna_masa (n : ℝ) (h : n * 0.7574 * 180.16 = 100) : |(100 / 180.16 : ℝ) - 0.5551| ≤ 0.00005 ∧ n = 100 / 180.16 / 0.7574 ∧
    |n - 0.7329| ≤ 0.00005 ∧ |n * 138.12 - 101| ≤ 0.5 ∧ |izk (5.20 * 0.950) mTeor / 100 - 0.7574| ≤ 0.0001 := by
  have e : n = 100 / 180.16 / 0.7574 := by rw [div_div, eq_div_iff (by norm_num)]; linarith
  refine ⟨by norm_num [abs_le], e, ?_, ?_, by norm_num [izk, mTeor, nSal, abs_le]⟩ <;> rw [e] <;> norm_num [abs_le]
example := n1_potrebna_masa (100 / 180.16 / 0.7574) (by norm_num)

/-! ## Naloga 2 -/

/-- pomozno -/
theorem masa_nic {ι : Type} (s : Finset ι) (f : ι → Snov) (ν : ι → ℝ) (h : ∀ e, ∑ i ∈ s, ν i * f i e = 0) : ∑ i ∈ s, ν i * M (f i) = 0 := by
  have : ∀ i, ν i * M (f i) = 1.008 * (ν i * f i .H) + 12.01 * (ν i * f i .C) + 14.01 * (ν i * f i .N) + 16 * (ν i * f i .O) +
      22.99 * (ν i * f i .Na) + 26.98 * (ν i * f i .Al) + 55.85 * (ν i * f i .Fe) := fun i => by rw [M_vsota]; ring
  simp only [this, Finset.sum_add_distrib, ← Finset.mul_sum, h]; norm_num
/-- pomozno -/
theorem urejena_prica (e : El) : ∑ i ∈ (Finset.univ : Finset (Fin 3)), (![-2, -1, 2] : Fin 3 → ℝ) i * ((![H2, O2, H2O] : Fin 3 → Snov) i e : ℝ) = 0 := by
  cases e <;> norm_num [Fin.sum_univ_three, H2, O2, H2O]

/-- Naloga 2, 2. korak: masa sistema pri obsegu ξ za poljubno mnogo snovi z molskimi masami Mm.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n2-masa
besedilo: »Masa sistema: $m = \sum_i n_i M_i = \sum_i n_{i,0}M_i + \xi\sum_i \nu_i M_i$.« -/
theorem n2_masa {ι : Type} (s : Finset ι) (n n0 ν Mm : ι → ℝ) (ξ : ℝ) (h : ∀ i, n i = n0 i + ν i * ξ) :
    ∑ i ∈ s, n i * Mm i = ∑ i ∈ s, n0 i * Mm i + ξ * ∑ i ∈ s, ν i * Mm i := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by rw [h i]; ring
example := n2_masa (Finset.univ) (![0, 2]) (![1, 0]) (![-1, 2]) (![1, 1]) 1 (by intro i; fin_cases i <;> norm_num)
/-- Naloga 2, 3. korak: urejena enačba (predznačena vsota atomov vsakega elementa je 0) da Σν_iM_i = 0, zato je masa pri vsakem ξ enaka začetni.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n2-ohranitev-mase
besedilo: »Urejena enačba ima na obeh straneh enako število atomov vsakega elementa; ker je $M_i$ vsota molskih mas atomov, je $\sum_i \nu_i M_i = 0$. Torej $m = \sum_i n_{i,0}M_i$ za vsak $\xi$: masa se ohranja.« -/
theorem n2_ohranitev_mase {ι : Type} (s : Finset ι) (f : ι → Snov) (ν n0 : ι → ℝ) (h : ∀ e, ∑ i ∈ s, ν i * f i e = 0) :
    ∑ i ∈ s, ν i * M (f i) = 0 ∧ ∀ ξ : ℝ, ∑ i ∈ s, (n0 i + ν i * ξ) * M (f i) = ∑ i ∈ s, n0 i * M (f i) := by
  have e := masa_nic s f ν h
  exact ⟨e, fun ξ => by rw [n2_masa s (fun i => n0 i + ν i * ξ) n0 ν (fun i => M (f i)) ξ fun _ => rfl, e]; ring⟩
example := n2_ohranitev_mase (Finset.univ) (![H2, O2, H2O]) (![-2, -1, 2]) (![1, 1, 0]) urejena_prica
/-- Naloga 2, 4. korak: pogoji n_i ≥ 0 vseh reaktantov skupaj dajo minimum količnikov; pri njem je množina reaktanta k z minimumom 0, drugih nenegativna.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n2-omejujoci
besedilo: »Za reaktant je $\nu_i < 0$ in pogoj $n_i \ge 0$ da $\xi \le n_{i,0}/|\nu_i|$. Vsi pogoji hkrati dajo $\xi_\text{max} = \min_i n_{i,0}/|\nu_i|$; pri tem $\xi$ je množina reaktanta, kjer je dosežen minimum, enaka $0$, drugih pa še nenegativna.« -/
theorem n2_omejujoci {ι : Type} (s : Finset ι) (hs : s.Nonempty) (n0 ν : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ n0 i) (hν : ∀ i ∈ s, ν i < 0) :
    (∀ ξ, ∀ i ∈ s, 0 ≤ n0 i + ν i * ξ ↔ ξ ≤ n0 i / |ν i|) ∧
    IsGreatest {ξ | 0 ≤ ξ ∧ ∀ i ∈ s, 0 ≤ n0 i + ν i * ξ} (s.inf' hs fun i => n0 i / |ν i|) ∧
    (∃ k ∈ s, n0 k + ν k * (s.inf' hs fun i => n0 i / |ν i|) = 0) ∧ ∀ i ∈ s, 0 ≤ n0 i + ν i * (s.inf' hs fun i => n0 i / |ν i|) := by
  have g := obseg_min s hs n0 ν h0 hν
  refine ⟨fun ξ i hi => ?_, g, ?_, g.1.2⟩
  · obtain ⟨a, b⟩ := najvecji_obseg_pogoj (n0 i) (ν i) ξ (hν i hi)
    rw [a]; exact b
  · obtain ⟨k, hk, e⟩ := Finset.exists_mem_eq_inf' hs fun i => n0 i / |ν i|
    refine ⟨k, hk, ?_⟩
    have : |ν k| ≠ 0 := (abs_pos.2 (hν k hk).ne).ne'
    rw [e, (najvecji_obseg_pogoj _ _ _ (hν k hk)).1]; field_simp; ring
example := (n2_omejujoci {0, 1} (by simp) (![1, 2] : Fin 2 → ℝ) (![-1, -1]) (by intro i _; fin_cases i <;> norm_num) (by intro i _; fin_cases i <;> norm_num)).1 0 0 (by simp)
/-- Naloga 2, 5. korak: 1,0 mol H₂ (koeficient 2) in 0,60 mol O₂ (koeficient 1): kisika je manj, porabi pa se vodik, ostane 0,10 mol kisika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n2-protiprimer
besedilo: »Pri $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ z $1{,}0\,\mathrm{mol}$ $\mathrm{H_2}$ in $0{,}60\,\mathrm{mol}$ $\mathrm{O_2}$ je kisika manj, a $n/|\nu|$ je za vodik $0{,}50\,\mathrm{mol}$, za kisik $0{,}60\,\mathrm{mol}$: omejujoči je vodik, ostane $0{,}10\,\mathrm{mol}$ kisika.« -/
theorem n2_protiprimer : (0.60 : ℝ) < 1.0 ∧ (1.0 / 2 : ℝ) = 0.50 ∧ (0.60 / 1 : ℝ) = 0.60 ∧ IsGreatest {ξ | Izvedljiv 1.0 2 0.60 1 ξ} 0.50 ∧
    (1.0 - 2 * 0.50 : ℝ) = 0 ∧ (0.60 - 1 * 0.50 : ℝ) = 0.10 := by
  have := (obseg2 (nA := 1.0) (a := 2) (nB := 0.60) (b := 1) two_pos one_pos (by norm_num) (by norm_num) (by norm_num)).1
  rw [show (1.0 / 2 : ℝ) = 0.50 by norm_num] at this
  exact ⟨by norm_num, by norm_num, by norm_num, this, by norm_num, by norm_num⟩
/-- Naloga 2, odgovor: ohranitev mase iz urejene enačbe; pri pozitivnih množinah dveh reaktantov se A porabi natanko pri najmanjšem razmerju n/ν, najmanjša množina ali masa pa tega ne zagotavlja (vodik in kisik: manj mol ima kisik; v Primeru 2 ima manjšo maso aluminij).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#n2-odgovor
besedilo: »masa se ohranja, ker je $\sum_i \nu_i M_i = 0$; omejujoči reaktant je določen z najmanjšim $n_{i,0}/|\nu_i|$, ne z najmanjšo množino ali maso.« -/
theorem n2_odgovor {ι : Type} (s : Finset ι) (f : ι → Snov) (ν n0 : ι → ℝ) (h : ∀ e, ∑ i ∈ s, ν i * f i e = 0) :
    (∑ i ∈ s, ν i * M (f i) = 0 ∧ ∀ ξ : ℝ, ∑ i ∈ s, (n0 i + ν i * ξ) * M (f i) = ∑ i ∈ s, n0 i * M (f i)) ∧
    (∀ nA a nB b X : ℝ, 0 < a → 0 < b → 0 < nA → 0 < nB → IsGreatest {ξ | Izvedljiv nA a nB b ξ} X → (nA - a * X = 0 ↔ nA / a ≤ nB / b)) ∧
    (∃ nA a nB b X : ℝ, 0 < a ∧ 0 < b ∧ 0 < nB ∧ nB < nA ∧ IsGreatest {ξ | Izvedljiv nA a nB b ξ} X ∧ nA - a * X = 0 ∧ 0 < nB - b * X) ∧
    (nAl * M aluminij < nOx * M Fe2O3 ∧ 0 < nAl - 2 * (nOx / 1)) :=
  ⟨n2_ohranitev_mase s f ν n0 h, p2_pravilo,
    ⟨1.0, 2, 0.60, 1, 0.50, two_pos, one_pos, by norm_num, by norm_num, n2_protiprimer.2.2.2.1, by norm_num, by norm_num⟩,
    napaka_manjsa_masa.2.2.1, napaka_manjsa_masa.2.2.2.2⟩
example := (n2_odgovor (Finset.univ) (![H2, O2, H2O]) (![-2, -1, 2]) (![1, 1, 0]) urejena_prica).2.1 1 1 1 1 (1 / 1) one_pos one_pos one_pos one_pos
  ((obseg2 one_pos one_pos one_pos.le one_pos.le le_rfl).1)

/-! ## Drugače -/

/-- Na sliki: kolo potrebuje 1 okvir in 2 obroča; iz 10 okvirjev in 14 obročev jih je največ 7, ostanejo 3 okvirji.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#kolesa
besedilo: »vsako kolo potrebuje $1$ okvir in $2$ obroča. Iz $10$ okvirjev in $14$ obročev sestaviš le $7$ koles (obroči so omejujoči, razmerje $14/2 = 7 < 10/1$), $3$ okvirji ostanejo« -/
theorem kolesa : IsGreatest {k : ℕ | 1 * k ≤ 10 ∧ 2 * k ≤ 14} 7 ∧ (14 / 2 : ℝ) = 7 ∧ (7 : ℝ) < 10 / 1 ∧ 10 - 1 * 7 = 3 ∧ 14 - 2 * 7 = 0 := by
  refine ⟨⟨by simp, fun k hk => ?_⟩, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have := hk.2; omega
/-- V stroki: deset stopenj z izkoristkom 0,9 (n k množina po k stopnjah, t k teoretična).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#deset-stopenj
besedilo: »Če ima vsaka izkoristek $90\,\%$, je skupni izkoristek $0{,}9^{10} \approx 35\,\%$« -/
theorem deset_stopenj (n t ν : ℕ → ℝ) (h0 : t 0 = n 0) (hp : 0 < n 0) (hν : ∀ k, 0 < ν k)
    (hn : ∀ k, n (k + 1) = 0.9 * (ν k * n k)) (ht : ∀ k, t (k + 1) = ν k * t k) : n 10 / t 10 = 0.9 ^ 10 ∧ |n 10 / t 10 - 0.35| ≤ 0.005 := by
  have := (vec_stopenj n t (fun _ => 0.9) ν h0 hp hν hn ht 10).2.2.1
  rw [this]; simp only [Finset.prod_const, Finset.card_range]; norm_num [abs_le]
example := deset_stopenj (fun k => 0.9 ^ k) (fun _ => 1) (fun _ => 1) (by norm_num) (by norm_num) (fun _ => one_pos) (fun k => by ring) (fun _ => by norm_num)
/-- V stroki: dušik iz 65,0 g natrijevega azida, prostornina (m³ → L) pri 298,15 K in 100 kPa.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#zracna-blazina
besedilo: »Iz $65{,}0\,\mathrm{g}$ $\mathrm{NaN_3}$ ($M = 65{,}02\,\mathrm{g/mol}$, torej $1{,}000\,\mathrm{mol}$) nastane $1{,}500\,\mathrm{mol}$ dušika, pri $25\,^\circ\mathrm{C}$ in $100\,\mathrm{kPa}$ okoli $37{,}2\,\mathrm{L}$« -/
theorem zracna_blazina (a b c V : ℝ) (h : Ohranitev [(a, NaN3)] [(b, natrij), (c, N2)]) (hm : a * M NaN3 = 65.0) (hV : 100000 * V = c * R * 298.15) :
    M NaN3 = 65.02 ∧ |a - 1.000| ≤ 0.0005 ∧ |c - 1.500| ≤ 0.0005 ∧ |V * 1000 - 37.2| ≤ 0.05 := by
  have e := ((o_azid _ _ _).1 h).2
  have e1 : a = 65 / 65.02 := by rw [mNaN3] at hm; rw [eq_div_iff (by norm_num)]; linarith
  have e2 : c = 3 / 2 * (65 / 65.02) := by rw [← e1]; linarith
  have e3 : V = c * R * 298.15 / 100000 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [e3, e2, e1, mNaN3]; norm_num [R, abs_le]
example := zracna_blazina (65 / 65.02) (65 / 65.02) (3 / 2 * (65 / 65.02)) (3 / 2 * (65 / 65.02) * R * 298.15 / 100000)
  ((o_azid _ _ _).2 ⟨rfl, by ring⟩) (by rw [mNaN3]; norm_num) (by ring)
/-- V stroki: pri popolni oksidaciji a > 0 mol glukoze; na mol 6 mol O₂ in 6 mol CO₂, respiracijski kvocient 1.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#respiracijski-kvocient
besedilo: »se za vsak mol porabi $6\,\mathrm{mol}$ $\mathrm{O_2}$ in nastane $6\,\mathrm{mol}$ $\mathrm{CO_2}$. Razmerje $n(\mathrm{CO_2})/n(\mathrm{O_2})$, **respiracijski kvocient**, je za ogljikove hidrate $1$« -/
theorem respiracijski_kvocient (a b c d : ℝ) (ha : 0 < a) (h : Ohranitev [(a, glukoza), (b, O2)] [(c, CO2), (d, H2O)]) :
    b / a = 6 ∧ c / a = 6 ∧ c / b = 1 := by
  obtain ⟨e1, -, e2⟩ := (o_glukoza a b c d).1 h
  rw [e1, e2]; refine ⟨?_, ?_, ?_⟩ <;> field_simp
example := respiracijski_kvocient 1 6 6 6 one_pos ((o_glukoza _ _ _ _).2 (by norm_num))
/-- V stroki: masni delež dušika v NH₄NO₃ in masa gnojila (kg), v kateri je 120 kg dušika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#gnojilo
besedilo: »**Agronomija.** Za $120\,\mathrm{kg}$ dušika na hektar je pri masnem deležu dušika v $\mathrm{NH_4NO_3}$ $2 \cdot 14{,}01 / 80{,}05 \approx 0{,}35$ treba posuti približno $343\,\mathrm{kg}$ gnojila.« -/
theorem gnojilo (m : ℝ) (h : m * (NH4NO3 .N * Ar .N / M NH4NO3) = 120) :
    |NH4NO3 .N * Ar .N / M NH4NO3 - 0.35| ≤ 0.005 ∧ |(2 * 14.01 / 80.05 : ℝ) - 0.35| ≤ 0.005 ∧ |m - 343| ≤ 0.5 := by
  have e : NH4NO3 .N * Ar .N / M NH4NO3 = 2 * 14.01 / 80.052 := by rw [mNH4NO3]; norm_num [NH4NO3, Ar]
  have e2 : m = 120 / (2 * 14.01 / 80.052) := by rw [e] at h; rw [eq_div_iff (by norm_num)]; exact h
  rw [e, e2]; norm_num [abs_le]
example := gnojilo (120 / (NH4NO3 .N * Ar .N / M NH4NO3)) (by
  have : NH4NO3 .N * Ar .N / M NH4NO3 ≠ 0 := by rw [mNH4NO3]; norm_num [NH4NO3, Ar]
  exact div_mul_cancel₀ _ this)

/-- Množina vodika v 3,00 g. -/
noncomputable def nH : ℝ := 3.00 / 2.016
/-- Množina kisika v 16,0 g. -/
noncomputable def nO : ℝ := 16.0 / 32.00
/-- S številkami 1: množini.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#s1-mnozini
besedilo: »**Množini:** $n(\mathrm{H_2}) = 3{,}00/2{,}016 = 1{,}488\,\mathrm{mol}$, $n(\mathrm{O_2}) = 16{,}0/32{,}00 = 0{,}500\,\mathrm{mol}$.« -/
theorem s1_mnozini : |nH - 1.488| ≤ 0.0005 ∧ nO = 0.500 := by norm_num [nH, nO, abs_le]
/-- S številkami 2: razmerji n/ν; največji izvedljivi obseg določa kisik, ki se pri njem porabi.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#s2-omejujoci
besedilo: »**Razmerji $n/\nu$:** vodik $1{,}488/2 = 0{,}744$, kisik $0{,}500/1 = 0{,}500$. Manjše je pri kisiku, zato je **kisik omejujoči**.« -/
theorem s2_omejujoci : |nH / 2 - 0.744| ≤ 0.0005 ∧ nO / 1 = 0.500 ∧ nO / 1 < nH / 2 ∧ IsGreatest {ξ | Izvedljiv nO 1 nH 2 ξ} (nO / 1) ∧ nO - 1 * (nO / 1) = 0 := by
  have := obseg2 one_pos two_pos (by norm_num [nO] : 0 ≤ nO) (by norm_num [nH] : 0 ≤ nH) (by norm_num [nO, nH] : nO / 1 ≤ nH / 2)
  exact ⟨by norm_num [nH, abs_le], by norm_num [nO], by norm_num [nO, nH], this.1, this.2⟩
/-- S številkami 3: največja množina vode ob ohranitvi atomov, če je na voljo 3,00 g vodika in 16,0 g kisika; masa z M = 18,02.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#s3-produkt
besedilo: »**Produkt:** $n(\mathrm{H_2O}) = 2 \cdot 0{,}500 = 1{,}000\,\mathrm{mol}$, $m(\mathrm{H_2O}) \approx 18{,}02\,\mathrm{g}$.« -/
theorem s3_produkt : IsGreatest {c | ∃ a b, a ≤ nH ∧ b ≤ nO ∧ Ohranitev [(a, H2), (b, O2)] [(c, H2O)]} (2 * nO) ∧ 2 * nO = 1.000 ∧ 2 * nO * 18.02 = 18.02 := by
  refine ⟨⟨⟨2 * nO, nO, by norm_num [nO, nH], le_rfl, (o_voda _ _ _).2 ⟨rfl, rfl⟩⟩, ?_⟩, by norm_num [nO], by norm_num [nO]⟩
  rintro c ⟨a, b, -, h1, h2⟩
  rw [((o_voda _ _ _).1 h2).2]; linarith
/-- S številkami 4: ostanek vodika, ko se porabi ves kisik.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#s4-presezek
besedilo: »**Presežek:** porabi se $2 \cdot 0{,}500 = 1{,}000\,\mathrm{mol}$ $\mathrm{H_2}$, ostane $0{,}488\,\mathrm{mol}$, kar je $0{,}488 \cdot 2{,}016 \approx 0{,}98\,\mathrm{g}$.« -/
theorem s4_presezek (a c : ℝ) (h : Ohranitev [(a, H2), (nO, O2)] [(c, H2O)]) :
    a = 2 * 0.500 ∧ a = 1.000 ∧ |nH - a - 0.488| ≤ 0.0005 ∧ |(nH - a) * 2.016 - 0.98| ≤ 0.005 := by
  rw [((o_voda _ _ _).1 h).1]; norm_num [nO, nH, abs_le]
example := s4_presezek (2 * nO) (2 * nO) ((o_voda _ _ _).2 ⟨rfl, rfl⟩)
/-- S številkami 5: masa pred reakcijo in po njej (voda 18,02 g in ostanek vodika 0,98 g, na 0,1 g).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#s5-ohranitev
besedilo: »pred reakcijo $3{,}00 + 16{,}0 = 19{,}0\,\mathrm{g}$, po reakciji $18{,}02 + 0{,}98 = 19{,}0\,\mathrm{g}$.« -/
theorem s5_ohranitev : (3.00 + 16.0 : ℝ) = 19.0 ∧ (18.02 + 0.98 : ℝ) = 19.0 ∧ |2 * nO * 18.02 + (nH - 2 * nO) * 2.016 - 19.0| ≤ 0.05 := by
  norm_num [nO, nH, abs_le]

/-- Bolj natančno: pri obsegu ξ in največjem obsegu X > 0 je izkoristek ξ/X, izražen z maso (M_P > 0) ali z množino produkta; v Primeru 2 je največji obseg 0,3131 mol.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#obseg-izkoristek
besedilo: »izkoristek preprosto $\eta = \xi_\text{dejanski}/\xi_\text{max}$, neodvisno od tega, ali ga merimo z maso ali množino produkta. V Primeru 2 je $\xi_\text{max} = 0{,}3131\,\mathrm{mol}$« -/
theorem obseg_izkoristek (ξ X νP MP : ℝ) (hX : 0 < X) (hP : 0 < νP) (hM : 0 < MP) :
    νP * ξ * MP / (νP * X * MP) = ξ / X ∧ νP * ξ / (νP * X) = ξ / X ∧ IsGreatest {ξ | Izvedljiv nOx 1 nAl 2 ξ} (nOx / 1) ∧ |nOx / 1 - 0.3131| ≤ 0.00005 :=
  ⟨by field_simp, by field_simp, p2_omejujoci.2.2.2.1, p2_omejujoci.2.1⟩
example := obseg_izkoristek 1 2 1 1 two_pos one_pos one_pos
/-- Bolj natančno: atomska ekonomičnost aluminotermije; preostali del mase reaktantov je natanko masa Al₂O₃ (okoli 0,48).
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#atomska-ekonomicnost
besedilo: »Za aluminotermijo z železom kot želenim produktom je $\mathrm{AE} = 2 \cdot 55{,}85/(159{,}70 + 2 \cdot 26{,}98) \approx 0{,}52$; skoraj polovica mase konča v $\mathrm{Al_2O_3}$.« -/
theorem atomska_ekonomicnost : 2 * M zelezo / (M Fe2O3 + 2 * M aluminij) = 2 * 55.85 / (159.70 + 2 * 26.98) ∧
    |2 * M zelezo / (M Fe2O3 + 2 * M aluminij) - 0.52| ≤ 0.005 ∧ M Fe2O3 + 2 * M aluminij = M Al2O3 + 2 * M zelezo ∧
    |M Al2O3 / (M Fe2O3 + 2 * M aluminij) - 0.48| ≤ 0.005 := by
  rw [mzelezo, mFe2O3, maluminij, mAl2O3]; norm_num [abs_le]

/-! ## Preveri se -/

/-- Preveri se 1, napaka: obratni količnik M/m je obratna vrednost množine, ne množina.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k1-obratno
besedilo: »Delil si obratno, $M/m = 40{,}0/4{,}0$« -/
theorem k1_obratno : (40.0 / 4.0 : ℝ) = 10 ∧ (40.0 / 4.0 : ℝ) = (4.0 / 40.0)⁻¹ ∧ (40.0 / 4.0 : ℝ) ≠ 4.0 / 40.0 := by norm_num
/-- Preveri se 1: množina 4,0 g NaOH in napačni poti.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k1-izid
besedilo: »$n = m/M = 4{,}0\,\mathrm{g} / 40{,}0\,\mathrm{g/mol} = 0{,}10\,\mathrm{mol}$. $10$ dobiš, če deliš obratno, $160$ pa, če množiš.« -/
theorem k1_izid (n : ℝ) (h : n * 40.0 = 4.0) : n = 4.0 / 40.0 ∧ n = 0.10 ∧ (40.0 / 4.0 : ℝ) = 10 ∧ (4.0 * 40.0 : ℝ) = 160 ∧ n ≠ 10 ∧ n ≠ 160 := by
  have : n = 0.10 := by linarith
  rw [this]; norm_num
example := k1_izid 0.1 (by norm_num)
/-- Preveri se 2, napaka: 4 mol H₂ in 3 mol O₂ ni stehiometrična zmes; 3 mol kisika bi porabili 6 mol vodika.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k2-stehiometricna
besedilo: »Stehiometrično razmerje je $2 : 1$, tu pa $4 : 3$. Za $3\,\mathrm{mol}$ kisika bi potrebovali $6\,\mathrm{mol}$ vodika.« -/
theorem k2_stehiometricna (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) : (b ≠ 0 → a / b = 2 / 1) ∧ (b = 3 → a = 6) ∧ (4 / 3 : ℝ) ≠ 2 / 1 := by
  have e := ((o_voda _ _ _).1 h).1
  exact ⟨fun hb => by rw [e]; field_simp, fun hb => by rw [e, hb]; norm_num, by norm_num⟩
example := (k2_stehiometricna 6 3 6 ((o_voda _ _ _).2 (by norm_num))).2.1 rfl
/-- Preveri se 2: omejujoči je vodik (največji obseg 2 ga porabi), 4 mol H₂ porabijo 2 mol O₂, ostane 1 mol.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k2-izid
besedilo: »Razmerji $n/\nu$: vodik $4/2 = 2$, kisik $3/1 = 3$. Manjše je pri vodiku. Za $4\,\mathrm{mol}$ $\mathrm{H_2}$ potrebujemo le $2\,\mathrm{mol}$ $\mathrm{O_2}$, zato $1\,\mathrm{mol}$ kisika ostane.« -/
theorem k2_izid : (4 / 2 : ℝ) = 2 ∧ (3 / 1 : ℝ) = 3 ∧ IsGreatest {ξ | Izvedljiv 4 2 3 1 ξ} (4 / 2) ∧ (4 - 2 * (4 / 2) : ℝ) = 0 ∧ (3 - 1 * (4 / 2) : ℝ) = 1 ∧
    ∀ b c : ℝ, Ohranitev [(4, H2), (b, O2)] [(c, H2O)] → b = 2 :=
  ⟨by norm_num, by norm_num, (obseg2 two_pos one_pos (by norm_num) (by norm_num) (by norm_num)).1, by norm_num, by norm_num,
    fun b c h => by linarith [((o_voda _ _ _).1 h).1]⟩
example := k2_izid.2.2.2.2.2 2 4 ((o_voda _ _ _).2 (by norm_num))
/-- Preveri se 3, napaka: zamenjana števec in imenovalec.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k3-zamenjana
besedilo: »Zamenjal si števec in imenovalec. Izkoristek nad $100\,\%$ bi pomenil več produkta, kot ga sploh lahko nastane.« -/
theorem k3_zamenjana : izk 50.0 40.0 = 125 ∧ 100 < izk 50.0 40.0 ∧ ∀ d t : ℝ, 0 < t → (100 < izk d t ↔ t < d) := by
  refine ⟨by norm_num [izk], by norm_num [izk], fun d t ht => ?_⟩
  unfold izk
  rw [show d / t * 100 = 100 * d / t by ring, lt_div_iff₀ ht]
  constructor <;> intro h <;> linarith
example := k3_zamenjana.2.2 2 1 one_pos
/-- Preveri se 3, napaka: 20 % je delež izgub in skupaj z izkoristkom da 100 %.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k3-izgube
besedilo: »To je delež izgub ($10{,}0\,\mathrm{g}$ od $50{,}0\,\mathrm{g}$), ne izkoristek.« -/
theorem k3_izgube : izk (50.0 - 40.0) 50.0 = 20 ∧ (50.0 - 40.0 : ℝ) = 10.0 ∧ izk 40.0 50.0 + izk (50.0 - 40.0) 50.0 = 100 ∧ izk 40.0 50.0 ≠ 20 := by norm_num [izk]
/-- Preveri se 3: izkoristek in napačni vrednosti.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k3-izid
besedilo: »$\eta = 40{,}0/50{,}0 \cdot 100\,\% = 80\,\%$. $125\,\%$ dobiš, če zamenjaš števec in imenovalec, $20\,\%$ pa je delež izgub.« -/
theorem k3_izid : izk 40.0 50.0 = 80 ∧ izk 50.0 40.0 = 125 ∧ izk (50.0 - 40.0) 50.0 = 20 := by norm_num [izk]
/-- Preveri se 4, napaka: z 2,016 namesto 1,008 je razmerje H : C okoli 1 : 1.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k4-molekula
besedilo: »Za vodik si vzel molsko maso molekule $\mathrm{H_2}$ ($2{,}016$) in dobil $7{,}14\,\mathrm{mol}$, razmerje pa $1 : 1$. Štejemo atome v spojini, zato $1{,}008$.« -/
theorem k4_molekula : |(14.4 / 2.016 : ℝ) - 7.14| ≤ 0.005 ∧ |(14.4 / 2.016) / (85.6 / 12.01) - (1 : ℝ)| ≤ 0.005 ∧ (14.4 / 1.008 : ℝ) = 2 * (14.4 / 2.016) := by
  norm_num [abs_le]
/-- Preveri se 4, napaka: masni delež vodika v CH₃ je okoli 20 %, ne 14,4 %.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k4-ch3
besedilo: »$\mathrm{CH_3}$ bi imel masni delež vodika okoli $20\,\%$ ($3{,}024/15{,}03$), ta spojina pa ima le $14{,}4\,\%$.« -/
theorem k4_ch3 : (3 * Ar .H : ℝ) = 3.024 ∧ |3 * Ar .H / (Ar .C + 3 * Ar .H) - 0.20| ≤ 0.005 ∧ |(3.024 / 15.03 : ℝ) - 0.20| ≤ 0.005 ∧
    0.144 < 3 * Ar .H / (Ar .C + 3 * Ar .H) := by norm_num [Ar, abs_le]
/-- Preveri se 4: množini v 100 g spojine in razmerje.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k4-izid
besedilo: »Na $100\,\mathrm{g}$: $n(\mathrm{C}) = 85{,}6/12{,}01 = 7{,}13\,\mathrm{mol}$, $n(\mathrm{H}) = 14{,}4/1{,}008 = 14{,}3\,\mathrm{mol}$. Razmerje $\mathrm{H}:\mathrm{C} = 2{,}00$, torej $\mathrm{CH_2}$« -/
theorem k4_izid : |(85.6 / 12.01 : ℝ) - 7.13| ≤ 0.005 ∧ |(14.4 / 1.008 : ℝ) - 14.3| ≤ 0.05 ∧ |(14.4 / 1.008) / (85.6 / 12.01) - (2.00 : ℝ)| ≤ 0.005 ∧
    ∀ k : ℕ, |(14.4 / 1.008) / (85.6 / 12.01) - (k : ℝ)| ≤ 0.1 ↔ k = 2 := by
  refine ⟨by norm_num [abs_le], by norm_num [abs_le], by norm_num [abs_le], fun k => ⟨fun h => ?_, fun h => by rw [h]; norm_num [abs_le]⟩⟩
  obtain ⟨a, b⟩ := abs_le.1 h
  norm_num at a b
  have h1 : (1 : ℝ) < k := by linarith
  have h2 : (k : ℝ) < 3 := by linarith
  have h1' : 1 < k := by exact_mod_cast h1
  have h2' : k < 3 := by exact_mod_cast h2
  omega
/-- Preveri se 5: s 40,0 g aluminija ostane omejujoči Fe₂O₃, največja masa železa je ista kot z 20,0 g in enaka 34,97 g.
trditev: UNI-ULFKKT-KEMIJA/stehiometrija#k5-izid
besedilo: »Za $\mathrm{Fe_2O_3}$ je $n/\nu = 0{,}3131\,\mathrm{mol}$, za $40{,}0\,\mathrm{g}$ Al pa $0{,}7413\,\mathrm{mol}$. Omejujoči ostane $\mathrm{Fe_2O_3}$, zato teoretično še vedno nastane $34{,}97\,\mathrm{g}$ železa.« -/
theorem k5_izid : |nOx / 1 - 0.3131| ≤ 0.00005 ∧ |40.0 / M aluminij / 2 - 0.7413| ≤ 0.00005 ∧ nOx / 1 < 40.0 / M aluminij / 2 ∧
    IsGreatest (MaseFe nOx (40.0 / M aluminij)) (2 * nOx * M zelezo) ∧ IsGreatest (MaseFe nOx nAl) (2 * nOx * M zelezo) ∧ |2 * nOx * M zelezo - 34.97| ≤ 0.005 := by
  have h : nOx / 1 < 40.0 / M aluminij / 2 := by unfold nOx; rw [maluminij, mFe2O3]; norm_num
  refine ⟨p2_omejujoci.2.1, by rw [maluminij]; norm_num [abs_le], h, najvec_fe ?_ (by linarith), p2_teoreticna.2.1, p2_teoreticna.2.2⟩
  unfold nOx; rw [mFe2O3]; norm_num

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Stehiometrija
