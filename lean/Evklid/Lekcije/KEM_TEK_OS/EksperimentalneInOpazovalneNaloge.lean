/-
vir: content/lessons/KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge.md
sha256: 6bd76d73fab89596226084fda9d87ac5193714490b658281a2b6b446bda1afa9
Model: izid poskusa z beloma praškoma je preslikava snovi v odziv iz tabele lekcije; sklepanje je iskanje vseh razporeditev štirih
snovi na štiri oznake, ki se ujemajo z opažanji. Formula snovi je preslikava elementov v število atomov, `Urejena` pomeni enako
atomov vsakega elementa na obeh straneh, `Ohranitev` isto za porabljene in nastale množine (mol). Molski masi
M(CO₂) = 44,01 g/mol in M(NaHCO₃) = 84,01 g/mol sta podatka lekcije. Izguba mase čaše je masa ogljikovega dioksida (predpostavka lekcije).
Za zaokrožene vmesne rezultate so dokazane meje na zapisana mesta.
Ni v Leanu: kaj je opažanje in kaj sklep, odzivi snovi in dokazne reakcije (izkustvo), varnostni znaki in pravila, zgodba o zlatu,
analogija z bankovcem, raztapljanje CO₂ v kisu, da reakcije potečejo.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.EksperimentalneInOpazovalneNaloge

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Na | S | Cl | Ca | Fe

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

/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Kalcijev hidroksid Ca(OH)₂. -/
def CaOH2 : Snov | .Ca => 1 | .O => 2 | .H => 2 | _ => 0
/-- Kalcijev karbonat CaCO₃. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Železo Fe. -/
def Fe : Snov | .Fe => 1 | _ => 0
/-- Klorovodikova kislina HCl. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Železov(II) klorid FeCl₂. -/
def FeCl2 : Snov | .Fe => 1 | .Cl => 2 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Soda bikarbona NaHCO₃. -/
def NaHCO3 : Snov | .Na => 1 | .H => 1 | .C => 1 | .O => 3 | _ => 0
/-- Etanojska kislina CH₃COOH. -/
def CH3COOH : Snov | .C => 2 | .H => 4 | .O => 2 | _ => 0
/-- Natrijev etanoat CH₃COONa. -/
def CH3COONa : Snov | .C => 2 | .H => 3 | .O => 2 | .Na => 1 | _ => 0
/-- Žveplov dioksid SO₂. -/
def SO2 : Snov | .S => 1 | .O => 2 | _ => 0

/-- Ohranitev atomov (Na, C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_soda (a b c d f : ℝ) :
    Ohranitev [(a, NaHCO3), (b, CH3COOH)] [(c, CH3COONa), (d, H2O), (f, CO2)] ↔ a = c ∧ a + 2 * b = 2 * c + f ∧ a + 4 * b = 3 * c + 2 * d ∧ 3 * a + 2 * b = 2 * c + d + 2 * f := by
  constructor
  · intro h
    have hNa := h .Na
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, NaHCO3, CH3COOH, CH3COONa, H2O, CO2] at hNa hC hH hO
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, NaHCO3, CH3COOH, CH3COONa, H2O, CO2] <;> linarith

/-- Štirje beli praški. -/
inductive Prah
  | soda | sol | sladkor | skrob
deriving DecidableEq

/-- Odziv praška: ali se raztopi v vodi, ali s kisom šumi, ali z jodovico pomodri. -/
def odziv : Prah → Bool × Bool × Bool
  | .soda => (true, true, false)
  | .sol => (true, false, false)
  | .sladkor => (true, false, false)
  | .skrob => (false, false, true)

/-- Iz tabele sledi: A je soda, B škrob, C in D pa sta sol in sladkor v neznanem vrstnem redu (odziva sta enaka).
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#prasek
besedilo: »Mehurčke s kisom da le soda bikarbona, zato je A soda. Modro-črna barva z jodovico je znak škroba, torej je B škrob. C in D se v treh poskusih obnašata enako, zato potrebuješ četrti poskus.« -/
theorem prasek (A B C D : Prah) (razlicni : [A, B, C, D].Nodup) :
    (odziv A = (true, true, false) ∧ odziv B = (false, false, true) ∧ odziv C = (true, false, false) ∧
      odziv D = (true, false, false) ↔
      A = .soda ∧ B = .skrob ∧ (C = .sol ∧ D = .sladkor ∨ C = .sladkor ∧ D = .sol)) ∧ odziv .sol = odziv .sladkor := by
  refine ⟨?_, rfl⟩
  cases A <;> cases B <;> cases C <;> cases D <;> simp_all [odziv]

example := prasek .soda .skrob .sol .sladkor (by decide)

/-- Četrti poskus loči zadnji dve (podatek: raztopina soli prevaja tok, raztopina sladkorja ne): C prevaja natanko tedaj, ko je
C sol in D sladkor.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#prevodnost
besedilo: »Raztopina soli prevaja električni tok, raztopina sladkorja ne. Če žarnica v krogu z raztopino C zasveti, je C sol, D pa sladkor.« -/
theorem prevodnost (prevaja : Prah → Bool) (h1 : prevaja .sol = true) (h2 : prevaja .sladkor = false) (C D : Prah)
    (hC : C ∈ [Prah.sol, Prah.sladkor]) (hD : D ∈ [Prah.sol, Prah.sladkor]) (hr : C ≠ D) :
    prevaja C = true ↔ C = .sol ∧ D = .sladkor := by
  cases C <;> cases D <;> simp_all

example := prevodnost (prevaja := fun p => p == Prah.sol) (h1 := rfl) (h2 := rfl) (C := Prah.sol) (D := Prah.sladkor)
  (hC := by decide) (hD := by decide) (hr := by decide)

/-- Enačba dokaza ogljikovega dioksida z apnico je urejena.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#apnica
besedilo: »$$\mathrm{CO_2 + Ca(OH)_2 \rightarrow CaCO_3 + H_2O}$$« -/
theorem apnica : Urejena [(1, CO2), (1, CaOH2)] [(1, CaCO3), (1, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, CO2), (b, CaOH2)] [(c, CaCO3), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 1 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hCa := h .Ca
    have hH := h .H
    have hO := h .O
    simp [atomi, CO2, CaOH2, CaCO3, H2O] at hC hCa hH hO
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, CO2, CaOH2, CaCO3, H2O] <;> ring

/-- Primer 2: enačba železa s klorovodikovo kislino je urejena; na obeh straneh so en Fe, dva H in dva Cl.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer2-enacba
besedilo: »Enačba: $\mathrm{Fe + 2\,HCl \rightarrow FeCl_2 + H_2}$. Na obeh straneh sta en Fe, dva H in dva Cl.« -/
theorem primer2_enacba : Urejena [(1, Fe), (2, HCl)] [(1, FeCl2), (1, H2)] ∧
    atomi [(1, Fe), (2, HCl)] .Fe = 1 ∧ atomi [(1, Fe), (2, HCl)] .H = 2 ∧ atomi [(1, Fe), (2, HCl)] .Cl = 2 ∧
    atomi [(1, FeCl2), (1, H2)] .Fe = 1 ∧ atomi [(1, FeCl2), (1, H2)] .H = 2 ∧ atomi [(1, FeCl2), (1, H2)] .Cl = 2 :=
  ⟨by intro e; cases e <;> rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Primer 3, obrazci: iz izgube mase `Δm = n(CO₂) M(CO₂)` in enakih množin sledita masa sode in njen delež.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-obrazci
besedilo: »$n(\mathrm{CO_2}) = \dfrac{\Delta m}{M(\mathrm{CO_2})}$, $m(\mathrm{NaHCO_3}) = n(\mathrm{NaHCO_3}) \cdot M(\mathrm{NaHCO_3})$, $w = \dfrac{m(\mathrm{NaHCO_3})}{m(\mathrm{prašek})}$« -/
theorem primer3_obrazci (n dm MC MN ms mp w : ℝ) (hC : 0 < MC) (hp : 0 < mp) (h1 : dm = n * MC) (h2 : ms / MN = n)
    (hN : 0 < MN) (h3 : ms = w * mp) : n = dm / MC ∧ ms = n * MN ∧ w = ms / mp ∧ w = dm / MC * MN / mp := by
  have a1 : n = dm / MC := by rw [eq_div_iff hC.ne', h1]
  have a2 : ms = n * MN := by rw [← h2]; field_simp
  have a3 : w = ms / mp := by rw [eq_div_iff hp.ne', h3]
  exact ⟨a1, a2, a3, by rw [a3, a2, a1]⟩

example := primer3_obrazci 0.05 2.2 44 84 4.2 5 0.84 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Primer 3, korak 1: enačba sode bikarbone s kisom je urejena.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-enacba
besedilo: »Enačba: $\mathrm{NaHCO_3 + CH_3COOH \rightarrow CH_3COONa + H_2O + CO_2}$« -/
theorem primer3_enacba : Urejena [(1, NaHCO3), (1, CH3COOH)] [(1, CH3COONa), (1, H2O), (1, CO2)] := by
  intro e; cases e <;> rfl

/-- Primer 3, korak 2: skupna masa se ohrani, zato je izguba mase odprte čaše (`pred` - `po`) masa ušlega plina.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-izguba
besedilo: »Izguba mase je torej masa ogljikovega dioksida.« -/
theorem primer3_izguba (pred po plin : ℝ) (h : pred = po + plin) : pred - po = plin := by linarith

example := primer3_izguba 152 150.9 1.1 (by norm_num)

/-- Primer 3, korak 3: 2,20 g CO₂ je (zaokroženo) 0,0500 mol.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-co2
besedilo: »$n(\mathrm{CO_2}) = \dfrac{2{,}20\,\mathrm{g}}{44{,}01\,\mathrm{g/mol}} \approx 0{,}0500\,\mathrm{mol}$« -/
theorem primer3_co2 (f : ℝ) (h : f * 44.01 = 2.20) : f = 2.20 / 44.01 ∧ |f - 0.0500| < 0.00005 := by
  have h1 : f = 2.20 / 44.01 := by rw [eq_div_iff (by norm_num), h]
  exact ⟨h1, by rw [h1, abs_lt]; constructor <;> norm_num⟩

example := primer3_co2 (2.20 / 44.01) (by norm_num)

/-- Primer 3, korak 4: iz ohranitve atomov (Na in C) je množina sode enaka množini CO₂, torej (zaokroženo) 0,0500 mol.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-razmerje
besedilo: »Razmerje koeficientov je $1 : 1$, zato je $n(\mathrm{NaHCO_3}) = 0{,}0500\,\mathrm{mol}$.« -/
theorem primer3_razmerje (a b c d f : ℝ) (h : Ohranitev [(a, NaHCO3), (b, CH3COOH)] [(c, CH3COONa), (d, H2O), (f, CO2)])
    (hf : f * 44.01 = 2.20) : a = f ∧ |a - 0.0500| < 0.00005 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d f).1 h
  have h5 : a = f := by linarith
  exact ⟨h5, by rw [h5]; exact (primer3_co2 f hf).2⟩

example := primer3_razmerje (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01)
  ((oh_soda _ _ _ _ _).2 (by norm_num)) (by norm_num)

/-- Primer 3, korak 5: masa sode je (zaokroženo) 4,20 g, iz zaokrožene in iz natančne množine.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-soda
besedilo: »$m(\mathrm{NaHCO_3}) = 0{,}0500\,\mathrm{mol} \cdot 84{,}01\,\mathrm{g/mol} \approx 4{,}20\,\mathrm{g}$« -/
theorem primer3_soda (a b c d f : ℝ) (h : Ohranitev [(a, NaHCO3), (b, CH3COOH)] [(c, CH3COONa), (d, H2O), (f, CO2)])
    (hf : f * 44.01 = 2.20) : |0.0500 * 84.01 - (4.20 : ℝ)| < 0.005 ∧ |a * 84.01 - 4.20| < 0.005 := by
  rw [(primer3_razmerje a b c d f h hf).1, (primer3_co2 f hf).1]
  constructor <;> (rw [abs_lt]; constructor <;> norm_num)

example := primer3_soda (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01) (2.20 / 44.01)
  ((oh_soda _ _ _ _ _).2 (by norm_num)) (by norm_num)

/-- Primer 3, odgovor: 84,0 % sode, 16,0 % primesi; zanje plačaš 0,16 · 1,20 € = 0,192 €, zaokroženo 19 centov.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#primer3-odgovor
besedilo: »$w = \dfrac{4{,}20\,\mathrm{g}}{5{,}00\,\mathrm{g}} = 0{,}840$, torej $84{,}0\,\%$ sode. Primesi je $16{,}0\,\%$, zanje plačaš $0{,}16 \cdot 1{,}20\,\mathrm{€} \approx 0{,}19\,\mathrm{€}$, torej $19$ centov.« -/
theorem primer3_odgovor : (4.20 / 5.00 : ℝ) = 0.840 ∧ (0.840 : ℝ) = 84.0 / 100 ∧ (1 - 0.840 : ℝ) = 16.0 / 100 ∧
    |0.16 * 1.20 - (0.19 : ℝ)| < 0.005 ∧ |0.16 * 1.20 * 100 - (19 : ℝ)| < 0.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num)

/-- Povzetek: izguba mase odprte posode je masa ušlega plina; v zaprti posodi (plin ostane) je masa ves čas enaka.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#povzetek-izguba
besedilo: »Izguba mase odprte posode je masa plina, ki je ušel.« -/
theorem povzetek_izguba (pred ostanek plin : ℝ) (h : pred = ostanek + plin) :
    pred - ostanek = plin ∧ (plin = 0 → pred = ostanek) := by
  refine ⟨by linarith, fun h0 => by linarith⟩

example := (povzetek_izguba 152 152 0 (by norm_num)).2 rfl

/-- Iz sode in kisa ne more nastati žveplov dioksid: v reaktantih ni žvepla, zato je množina SO₂ v vsaki ohranitvi 0.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#brez-zvepla
besedilo: »iz sode in kisa ne more nastati žveplov dioksid.« -/
theorem brez_zvepla (a b c d f s : ℝ)
    (h : Ohranitev [(a, NaHCO3), (b, CH3COOH)] [(c, CH3COONa), (d, H2O), (f, CO2), (s, SO2)]) : s = 0 := by
  have h1 := h .S
  simp [molAtomov, NaHCO3, CH3COOH, CH3COONa, H2O, CO2, SO2] at h1
  exact h1.symm

example := brez_zvepla 1 1 1 1 1 0 (by
  intro e; cases e <;> norm_num [molAtomov, NaHCO3, CH3COOH, CH3COONa, H2O, CO2, SO2])

/-- Kviz 2: v zaprti posodi je masa ves čas ista; v odprti je izguba enaka masi ogljikovega dioksida.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#kviz2
besedilo: »V zaprti posodi bi tehtnica kazala ves čas isto maso. V odprti uide plin, zato je izguba mase enaka masi ogljikovega dioksida.« -/
theorem kviz2 (casa plin : ℝ → ℝ) (m₀ : ℝ) (h : ∀ t, casa t + plin t = m₀) (h0 : plin 0 = 0) :
    (∀ t, casa t + plin t = casa 0) ∧ ∀ t, casa 0 - casa t = plin t := by
  have h1 := h 0
  refine ⟨fun t => ?_, fun t => ?_⟩ <;> linarith [h t]

example := kviz2 (fun _ => 152) (fun _ => 0) 152 (by norm_num) rfl

/-- Kviz 4, napačni odgovor 1,10 g: to je izguba mase (CO₂), masa sode je večja.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#kviz4-izguba
besedilo: »To je masa ogljikovega dioksida, ki je ušel. Iz nje izračunaj še maso sode.« -/
theorem kviz4_izguba : (152.0 - 150.9 : ℝ) = 1.10 ∧ (1.10 : ℝ) < 1.10 / 44.01 * 84.01 := by norm_num

/-- Kviz 4, napačni odgovor 0,58 g: molski masi v obratnem razmerju.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#kviz4-obratno
besedilo: »Molski masi si uporabil v obratnem razmerju. $m = n \cdot M(\mathrm{NaHCO_3})$, kjer je $n = \dfrac{1{,}10}{44{,}01}$.« -/
theorem kviz4_obratno : |1.10 * 44.01 / 84.01 - (0.58 : ℝ)| < 0.005 ∧
    (1.10 * 44.01 / 84.01 : ℝ) ≠ 1.10 / 44.01 * 84.01 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num⟩

/-- Kviz 4: izguba 1,1 g CO₂ je (zaokroženo) 0,0250 mol, sode je enaka množina, to je 2,10 g.
trditev: KEM-TEK-OS/eksperimentalne-in-opazovalne-naloge#kviz4
besedilo: »Izguba mase je $152{,}0 - 150{,}9 = 1{,}1\,\mathrm{g}$ $\mathrm{CO_2}$, to je približno $0{,}0250\,\mathrm{mol}$. Množina sode je enaka, $0{,}0250 \cdot 84{,}01 \approx 2{,}10\,\mathrm{g}$.« -/
theorem kviz4 (a b c d f : ℝ) (h : Ohranitev [(a, NaHCO3), (b, CH3COOH)] [(c, CH3COONa), (d, H2O), (f, CO2)])
    (hf : f * 44.01 = 152.0 - 150.9) : (152.0 - 150.9 : ℝ) = 1.1 ∧ |f - 0.0250| < 0.00005 ∧ a = f ∧
      |0.0250 * 84.01 - (2.10 : ℝ)| < 0.005 ∧ |a * 84.01 - 2.10| < 0.005 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d f).1 h
  have h5 : a = f := by linarith
  have h6 : f = 1.1 / 44.01 := by rw [eq_div_iff (by norm_num), hf]; norm_num
  rw [h5, h6]
  refine ⟨by norm_num, ?_, rfl, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num)

example := kviz4 (1.1 / 44.01) (1.1 / 44.01) (1.1 / 44.01) (1.1 / 44.01) (1.1 / 44.01)
  ((oh_soda _ _ _ _ _).2 (by norm_num)) (by norm_num)

end Evklid.Lekcije.KEM_TEK_OS.EksperimentalneInOpazovalneNaloge
