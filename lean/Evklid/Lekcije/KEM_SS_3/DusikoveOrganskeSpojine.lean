/-
vir: content/lessons/KEM-SS-3/dusikove-organske-spojine.md
sha256: 428ce43c8e461145b468c8572c41992d8a9685f2538fc0082692d2838e861b62
Model: delec je preslikava elementov v število atomov skupaj z nabojem `q` (`R` je ostanek molekule), enačba je urejena, če ohranja atome in naboj. Amin je opisan s tem, koliko od treh vezi
dušika vodi k ogljiku in koliko k vodiku (skupaj tri). Naboj oblike glicina je vsota nabojev skupin. Titracija: amin z enim neveznim parom sprejme en proton, zato n(HCl) = n(amin). Mase v g
(pri sečnini v kg), množine v mol, prostornine v L; enote so izpuščene. Zaokrožene vrednosti (0,00998; 0,4665; 49,3; 0,01996; 0,187), so dokazane z mejo pol enote zadnjega
mesta. pH v preglednici so podatki lekcije.
Ni v Leanu: zakaj je kaj bazično (nevezni par, vpliv skupin C=O in obroča), merjeni pH, vonj, agregatno stanje glicina, prevladujoče oblike pri danem pH (izkustvo), poimenovanje, razgradnja v
tleh, vsakdanji primeri, risbe, simulacije in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.DusikoveOrganskeSpojine

/-- Elementi in naboj q. -/
inductive El | H | C | N | O | Cl | R | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Delec := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Hidroksidni ion. -/
def OH : Delec | .H => 1 | .O => 1 | .q => -1 | _ => 0
/-- Ion H⁺. -/
def H : Delec | .H => 1 | .q => 1 | _ => 0
/-- Metanamin. -/
def MeNH2 : Delec | .C => 1 | .H => 5 | .N => 1 | _ => 0
/-- Metilamonijev ion. -/
def MeNH3 : Delec | .C => 1 | .H => 6 | .N => 1 | .q => 1 | _ => 0
/-- Vodikov klorid. -/
def HCl : Delec | .H => 1 | .Cl => 1 | _ => 0
/-- Kloridni ion. -/
def Clm : Delec | .Cl => 1 | .q => -1 | _ => 0
/-- Amin R–NH₂ (R je ostanek). -/
def RNH2 : Delec | .R => 1 | .N => 1 | .H => 2 | _ => 0
/-- Ion R–NH₃⁺. -/
def RNH3 : Delec | .R => 1 | .N => 1 | .H => 3 | .q => 1 | _ => 0
/-- Kislina R–COOH. -/
def RCOOH : Delec | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0
/-- Ion R–COO⁻. -/
def RCOO : Delec | .R => 1 | .C => 1 | .O => 2 | .q => -1 | _ => 0
/-- Skupina –NH₂. -/
def sNH2 : Delec | .N => 1 | .H => 2 | _ => 0
/-- Skupina –NH₃⁺. -/
def sNH3 : Delec | .N => 1 | .H => 3 | .q => 1 | _ => 0
/-- Skupina –CH₂–. -/
def sCH2 : Delec | .C => 1 | .H => 2 | _ => 0
/-- Skupina –COOH. -/
def sCOOH : Delec | .C => 1 | .O => 2 | .H => 1 | _ => 0
/-- Skupina –COO⁻. -/
def sCOO : Delec | .C => 1 | .O => 2 | .q => -1 | _ => 0
/-- Glicin H₂N–CH₂–COOH. -/
def Gli : Delec := fun e => sNH2 e + sCH2 e + sCOOH e
/-- Dipolarni ion H₃N⁺–CH₂–COO⁻. -/
def GliD : Delec := fun e => sNH3 e + sCH2 e + sCOO e
/-- Kation H₃N⁺–CH₂–COOH. -/
def GliK : Delec := fun e => sNH3 e + sCH2 e + sCOOH e
/-- Anion H₂N–CH₂–COO⁻. -/
def GliA : Delec := fun e => sNH2 e + sCH2 e + sCOO e
/-- Trimetilamin (CH₃)₃N. -/
def TMA : Delec | .C => 3 | .H => 9 | .N => 1 | _ => 0
/-- Ion (CH₃)₃NH⁺. -/
def TMAH : Delec | .C => 3 | .H => 10 | .N => 1 | .q => 1 | _ => 0
/-- Sečnina (NH₂)₂CO. -/
def Secnina : Delec | .N => 2 | .H => 4 | .C => 1 | .O => 1 | _ => 0
/-- Amoniak. -/
def NH3 : Delec | .N => 1 | .H => 3 | _ => 0
/-- Ogljikov dioksid. -/
def CO2 : Delec | .C => 1 | .O => 2 | _ => 0

/-- Zrcalna slika tetraedričnega središča: zamenjani sta dve skupini. -/
def zrcalna {α : Type} (f : Fin 4 → α) : Fin 4 → α := f ∘ Equiv.swap 0 1

/-- Razporeditvi štirih skupin okoli ogljika sta isti molekuli, če se prekrijeta z zasukom (sodo permutacijo mest). -/
def Prekrivni {α : Type} (f g : Fin 4 → α) : Prop := ∃ s : Equiv.Perm (Fin 4), Equiv.Perm.sign s = 1 ∧ g = f ∘ s

/-- Središče je kiralno, če se s svojo zrcalno sliko ne prekriva. -/
def Kiralen {α : Type} (f : Fin 4 → α) : Prop := ¬ Prekrivni f (zrcalna f)

/-- Središče je kiralno natanko tedaj, ko so vse štiri skupine različne.
pomozno -/
theorem kiralen_iff {α : Type} (f : Fin 4 → α) : Kiralen f ↔ Function.Injective f := by
  constructor
  · intro h i j hij
    by_contra hne
    apply h
    refine ⟨Equiv.swap i j * Equiv.swap 0 1, ?_, ?_⟩
    · rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hne, Equiv.Perm.sign_swap (by decide)]; rfl
    · funext k
      have q : ∀ m, f (Equiv.swap i j m) = f m := by
        intro m
        rcases eq_or_ne m i with rfl | hi
        · rw [Equiv.swap_apply_left, hij]
        · rcases eq_or_ne m j with rfl | hj
          · rw [Equiv.swap_apply_right, hij]
          · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
      simp [zrcalna, q]
  · rintro hf ⟨s, hs, e⟩
    have k : Equiv.swap (0 : Fin 4) 1 = s := by
      ext m
      exact congrArg _ (hf (congrFun e m))
    rw [← k, Equiv.Perm.sign_swap (by decide)] at hs
    exact absurd hs (by decide)

/-- Dušik v aminu: tri vezi, c k ogljiku in h k vodiku. -/
def Amin (c h : ℕ) : Prop := c + h = 3 ∧ 1 ≤ c

/-! ## Razlaga -/

/-- Vezi N s skupinami: etanamin 1 C in 2 H, N-metilmetanamin 2 C in 1 H, trimetilamin 3 C; vsak amin ima 1, 2 ali 3 vezi z ogljikom.
trditev: KEM-SS-3/dusikove-organske-spojine#vrste-aminov
besedilo: »Primarni, sekundarni in terciarni amin: dušik je vezan na $1$, $2$ ali $3$ ogljike (ne kot pri alkoholih).« -/
theorem vrste_aminov (c h : ℕ) (a : Amin c h) : (c = 1 ∧ h = 2) ∨ (c = 2 ∧ h = 1) ∨ (c = 3 ∧ h = 0) := by
  unfold Amin at a; omega

example := vrste_aminov 1 2 ⟨rfl, le_refl 1⟩

/-- Metanamin z vodo.
trditev: KEM-SS-3/dusikove-organske-spojine#metanamin-voda
besedilo: »$$\mathrm{CH_3NH_2 + H_2O \rightleftharpoons CH_3NH_3^+ + OH^-}$$« -/
theorem metanamin_voda : Urejena [(1, MeNH2), (1, H2O)] [(1, MeNH3), (1, OH)] := by intro e; cases e <;> rfl

/-- Metanamin s HCl da sol iz ionov CH₃NH₃⁺ in Cl⁻.
trditev: KEM-SS-3/dusikove-organske-spojine#metanamin-hcl
besedilo: »$$\mathrm{CH_3NH_2 + HCl \rightarrow CH_3NH_3^+Cl^-}$$« -/
theorem metanamin_hcl : Urejena [(1, MeNH2), (1, HCl)] [(1, MeNH3), (1, Clm)] := by intro e; cases e <;> rfl

/-- Skupine na drugem ogljiku alanina oziroma glicina. -/
inductive Sk | H | CH3 | NH2 | COOH
  deriving DecidableEq

/-- Alanin ima na drugem ogljiku štiri različne skupine in je kiralen, glicin (dva H) ni.
trditev: KEM-SS-3/dusikove-organske-spojine#kiralnost
besedilo: »Alanin, $\mathrm{CH_3{-}CH(NH_2){-}COOH}$, ima na drugem ogljiku štiri različne skupine, zato je kiralen. Glicin ni, ker sta na tem ogljiku dva vodika« -/
theorem kiralnost : Kiralen ![Sk.CH3, Sk.H, Sk.NH2, Sk.COOH] ∧ ¬ Kiralen ![Sk.H, Sk.H, Sk.NH2, Sk.COOH] := by
  constructor <;> rw [kiralen_iff] <;> decide

/-- Preureditev glicina v dipolarni ion: COOH izgubi H⁺, NH₂ ga sprejme; atomi se ohranijo, skupni naboj ostane 0 (+1 na NH₃⁺ in −1 na COO⁻).
trditev: KEM-SS-3/dusikove-organske-spojine#dipolarni-ion
besedilo: »$$\mathrm{H_2N{-}CH_2{-}COOH \rightarrow H_3N^+{-}CH_2{-}COO^-}$$« -/
theorem dipolarni_ion : Urejena [(1, Gli)] [(1, GliD)] ∧ (∀ e, sNH3 e = sNH2 e + H e) ∧ (∀ e, sCOOH e = sCOO e + H e) ∧
    sNH3 .q = 1 ∧ sCOO .q = -1 ∧ GliD .q = 0 := by
  refine ⟨?_, ?_, ?_, rfl, rfl, rfl⟩ <;> (intro e; cases e <;> rfl)

/-! ## Primera 1 in 2 -/

/-- Število vezi z ogljikom določa število vodikov na dušiku: 1, 2, 3 ogljiki pustijo 2, 1, 0 vodikov.
trditev: KEM-SS-3/dusikove-organske-spojine#p1-pravilo
besedilo: »Vrsto amina določa število ogljikovih atomov, vezanih neposredno na dušik: $1$ primarni, $2$ sekundarni, $3$ terciarni.« -/
theorem p1_pravilo (c h : ℕ) (a : Amin c h) : (c = 1 ↔ h = 2) ∧ (c = 2 ↔ h = 1) ∧ (c = 3 ↔ h = 0) := by unfold Amin at a; omega

example := p1_pravilo 3 0 ⟨rfl, by norm_num⟩

/-- (CH₃)₃N: tri vezi z ogljikom, vodika na dušiku ni; formula C₃H₉N.
trditev: KEM-SS-3/dusikove-organske-spojine#p1-terciarni
besedilo: »$\mathrm{(CH_3)_3N}$: na N so tri metilne skupine, torej trije ogljiki. Terciarni amin.« -/
theorem p1_terciarni (h : ℕ) : (Amin 3 h ↔ h = 0) ∧ TMA .C = 3 * 1 ∧ TMA .H = 3 * 3 := ⟨by unfold Amin; omega, rfl, rfl⟩

/-- (CH₃)₂NH: dva ogljika pustita en vodik.
trditev: KEM-SS-3/dusikove-organske-spojine#p1-sekundarni
besedilo: »$\mathrm{(CH_3)_2NH}$: na N sta dve metilni skupini in en vodik. Sekundarni amin.« -/
theorem p1_sekundarni (h : ℕ) : Amin 2 h ↔ h = 1 := by unfold Amin; omega

/-- CH₃CH₂NH₂: dva vodika na dušiku pomenita eno vez z ogljikom.
trditev: KEM-SS-3/dusikove-organske-spojine#p1-primarni
besedilo: »$\mathrm{CH_3CH_2NH_2}$: na N je samo en ogljik, drugi ogljik etilne skupine se dušika ne dotika. Primarni amin.« -/
theorem p1_primarni (c : ℕ) : Amin c 2 ↔ c = 1 := by unfold Amin; omega

/-- Protonacija amino skupine in deprotonacija karboksilne skupine.
trditev: KEM-SS-3/dusikove-organske-spojine#p2-formula
besedilo: »Amino skupina sprejme proton: $\mathrm{-NH_2 + H^+ \rightarrow -NH_3^+}$. Karboksilna skupina ga odda: $\mathrm{-COOH + OH^- \rightarrow -COO^- + H_2O}$.« -/
theorem p2_formula : Urejena [(1, RNH2), (1, H)] [(1, RNH3)] ∧ Urejena [(1, RCOOH), (1, OH)] [(1, RCOO), (1, H2O)] := ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Dipolarni ion s protonom da kation (naboj +1).
trditev: KEM-SS-3/dusikove-organske-spojine#p2-kation
besedilo: »Skupina $\mathrm{-COO^-}$ sprejme proton nazaj: $\mathrm{H_3N^+{-}CH_2{-}COOH}$, kation.« -/
theorem p2_kation : Urejena [(1, GliD), (1, H)] [(1, GliK)] ∧ GliK .q = 1 := ⟨by intro e; cases e <;> rfl, rfl⟩

/-- Dipolarni ion z OH⁻ da anion (naboj −1) in vodo.
trditev: KEM-SS-3/dusikove-organske-spojine#p2-anion
besedilo: »ion $\mathrm{OH^-}$ odvzame proton skupini $\mathrm{-NH_3^+}$: $\mathrm{H_2N{-}CH_2{-}COO^-}$, anion.« -/
theorem p2_anion : Urejena [(1, GliD), (1, OH)] [(1, GliA), (1, H2O)] ∧ GliA .q = -1 := ⟨by intro e; cases e <;> rfl, rfl⟩

/-- Naboji treh oblik: +1, 0, −1; glicin reagira s H⁺ in z OH⁻.
trditev: KEM-SS-3/dusikove-organske-spojine#p2-odgovor
besedilo: »v kislem je glicin kation, v vodi dipolarni ion, v bazičnem anion. Ker reagira s kislinami in z bazami, je amfoteren.« -/
theorem p2_odgovor : GliK .q = 1 ∧ GliD .q = 0 ∧ GliA .q = -1 ∧ Urejena [(1, Gli), (1, H)] [(1, GliK)] ∧ Urejena [(1, Gli), (1, OH)] [(1, GliA), (1, H2O)] :=
  ⟨rfl, rfl, rfl, by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-! ## Primera 3 in 4 -/

/-- Enačba nevtralizacije ter n = m/M in V = n/c iz definicij M = m/n in c = n/V.
trditev: KEM-SS-3/dusikove-organske-spojine#p3-formula
besedilo: »$\mathrm{(CH_3)_3N + HCl \rightarrow (CH_3)_3NH^+Cl^-}$; $n = \dfrac{m}{M}$; $V(\mathrm{HCl}) = \dfrac{n(\mathrm{HCl})}{c(\mathrm{HCl})}$« -/
theorem p3_formula (n m M V c : ℝ) (hn : n ≠ 0) (hm : m ≠ 0) (hV : V ≠ 0) (hM : M = m / n) (hc : c = n / V) :
    Urejena [(1, TMA), (1, HCl)] [(1, TMAH), (1, Clm)] ∧ n = m / M ∧ V = n / c :=
  ⟨by intro e; cases e <;> rfl, by rw [hM]; field_simp, by rw [hc]; field_simp⟩

example := p3_formula 1 1 1 1 1 one_ne_zero one_ne_zero one_ne_zero (by norm_num) (by norm_num)

/-- Množina amina ≈ 0,00998 mol.
trditev: KEM-SS-3/dusikove-organske-spojine#p3-n
besedilo: »Množina amina: $n = \dfrac{0{,}59\,\mathrm{g}}{59{,}11\,\mathrm{g/mol}} \approx 0{,}00998\,\mathrm{mol}$.« -/
theorem p3_n (n : ℝ) (h : n * 59.11 = 0.59) : n = 0.59 / 59.11 ∧ |n - 0.00998| < 0.000005 := by
  have k : n = 0.59 / 59.11 := by rw [eq_div_iff (by norm_num)]; exact h
  exact ⟨k, by rw [k, abs_lt]; norm_num⟩

example := p3_n (0.59 / 59.11) (by norm_num)

/-- En proton na molekulo amina: razmerje a : b v vsaki urejeni enačbi je 1 : 1, zato je n(HCl) ≈ 0,00998 mol.
trditev: KEM-SS-3/dusikove-organske-spojine#p3-razmerje
besedilo: »Razmerje je $1 : 1$: $n(\mathrm{HCl}) \approx 0{,}00998\,\mathrm{mol}$.« -/
theorem p3_razmerje : (∀ a b c d : ℤ, Urejena [(a, TMA), (b, HCl)] [(c, TMAH), (d, Clm)] → b = a) ∧
    ∀ nHCl n : ℝ, n * 59.11 = 0.59 → 1 * nHCl = 1 * n → |nHCl - 0.00998| < 0.000005 := by
  refine ⟨fun a b c d h => ?_, fun nHCl n h e => ?_⟩
  · have h1 := h .N; have h2 := h .Cl; have h3 := h .q
    simp [skupaj, TMA, HCl, TMAH, Clm] at h1 h2 h3
    omega
  · rw [one_mul, one_mul] at e; rw [e]; exact (p3_n n h).2

example := p3_razmerje.2 (0.59 / 59.11) (0.59 / 59.11) (by norm_num) rfl

/-- Prostornina kisline.
trditev: KEM-SS-3/dusikove-organske-spojine#p3-v
besedilo: »$V(\mathrm{HCl}) = \dfrac{0{,}00998\,\mathrm{mol}}{0{,}100\,\mathrm{mol/L}} = 0{,}0998\,\mathrm{L}$.« -/
theorem p3_v (V : ℝ) (h : 0.100 * V = 0.00998) : V = 0.00998 / 0.100 ∧ V = 0.0998 := by constructor <;> norm_num at h ⊢ <;> linarith

example := p3_v 0.0998 (by norm_num)

/-- Brez vmesnega zaokroževanja: ≈ 99,8 mL, okoli 100 mL.
trditev: KEM-SS-3/dusikove-organske-spojine#p3-odgovor
besedilo: »porabimo približno $99{,}8\,\mathrm{mL}$, torej okoli $100\,\mathrm{mL}$ kisline« -/
theorem p3_odgovor (V n : ℝ) (h : n * 59.11 = 0.59) (e : 0.100 * V = n) : |1000 * V - 99.8| < 0.05 ∧ |1000 * V - 100| < 0.5 := by
  have k := (p3_n n h).1
  have v : V = 10 * (0.59 / 59.11) := by norm_num at e k ⊢; linarith
  rw [v]; constructor <;> rw [abs_lt] <;> norm_num

example := p3_odgovor (10 * (0.59 / 59.11)) (0.59 / 59.11) (by norm_num) (by norm_num)

/-- Delež dušika: v n molih sečnine je 2n molov N (formula ima dva N); masa sečnine je m(N)/w.
trditev: KEM-SS-3/dusikove-organske-spojine#p4-formula
besedilo: »$w(\mathrm{N}) = \dfrac{2 \cdot M(\mathrm{N})}{M(\text{sečnina})}$, nato $m(\text{sečnina}) = \dfrac{m(\mathrm{N})}{w(\mathrm{N})}$« -/
theorem p4_formula (n MN Ms mN ms w : ℝ) (hn : n ≠ 0) (hN : MN ≠ 0) (hs : Ms ≠ 0) (h1 : mN = (n * Secnina .N) * MN) (h2 : ms = n * Ms) (hw : w = mN / ms) :
    w = 2 * MN / Ms ∧ ms = mN / w := by
  have q : ((Secnina .N : ℤ) : ℝ) = 2 := by norm_num [Secnina]
  have a : w = 2 * MN / Ms := by rw [hw, h1, h2, q]; field_simp
  refine ⟨a, ?_⟩
  rw [a, h1, h2, q]; field_simp

example := p4_formula 1 1 1 2 1 2 one_ne_zero one_ne_zero one_ne_zero (by norm_num [Secnina]) (by norm_num) (by norm_num)

/-- Dva dušika.
trditev: KEM-SS-3/dusikove-organske-spojine#p4-dva
besedilo: »V molekuli sečnine sta dva dušika: $2 \cdot 14{,}01 = 28{,}02$.« -/
theorem p4_dva : Secnina .N = 2 ∧ (2 * 14.01 : ℝ) = 28.02 := ⟨rfl, by norm_num⟩

/-- w ≈ 0,4665, manj kot polovica.
trditev: KEM-SS-3/dusikove-organske-spojine#p4-delez
besedilo: »$w(\mathrm{N}) = \dfrac{28{,}02}{60{,}06} \approx 0{,}4665$, torej skoraj polovica mase je dušik.« -/
theorem p4_delez : |(28.02 / 60.06 : ℝ) - 0.4665| < 0.00005 ∧ (28.02 / 60.06 : ℝ) < 1 / 2 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- Masa sečnine ≈ 49,3 kg (≈ 49 kg), tudi z nezaokroženim deležem.
trditev: KEM-SS-3/dusikove-organske-spojine#p4-resitev
besedilo: »$m(\text{sečnina}) \approx 49{,}3\,\mathrm{kg}$. Potrebuje približno $49\,\mathrm{kg}$ sečnine na hektar« -/
theorem p4_resitev : |(23 / 0.4665 : ℝ) - 49.3| < 0.05 ∧ |(23 / (2 * 14.01 / 60.06) : ℝ) - 49.3| < 0.05 ∧ |(23 / 0.4665 : ℝ) - 49| < 0.5 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-! ## Pogoste napake in povzetek -/

/-- Propan-2-amin: na dušiku sta dva vodika, torej en ogljik.
trditev: KEM-SS-3/dusikove-organske-spojine#napaka-vrsta
besedilo: »Pri aminih štejemo ogljike na dušiku: tu je en sam, zato je primarni.« -/
theorem napaka_vrsta (c : ℕ) (a : Amin c 2) : c = 1 := (p1_primarni c).1 a

example := napaka_vrsta 1 ⟨rfl, le_refl 1⟩

/-- CH₃NH₃⁺ je amin s sprejetim protonom (naboj +1), ni amin.
trditev: KEM-SS-3/dusikove-organske-spojine#napaka-ion
besedilo: »$\mathrm{CH_3NH_3^+}$ ni amin, ampak ion, ki nastane, ko amin sprejme proton« -/
theorem napaka_ion : Urejena [(1, MeNH2), (1, H)] [(1, MeNH3)] ∧ MeNH3 .q = 1 ∧ MeNH2 .q = 0 := ⟨by intro e; cases e <;> rfl, rfl, rfl⟩

/-- Amin z vodo in s kislino v splošnem zapisu.
trditev: KEM-SS-3/dusikove-organske-spojine#povzetek-baze
besedilo: »$\mathrm{RNH_2 + H_2O \rightleftharpoons RNH_3^+ + OH^-}$; s kislino dajo sol $\mathrm{RNH_3^+Cl^-}$.« -/
theorem povzetek_baze : Urejena [(1, RNH2), (1, H2O)] [(1, RNH3), (1, OH)] ∧ Urejena [(1, RNH2), (1, HCl)] [(1, RNH3), (1, Clm)] := ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Vrstni red pH iz preglednice pri enaki koncentraciji: metanamin (predstavnik alkilnih aminov) 11,8, amoniak 11,1, anilin 8,8, etanamid 7.
trditev: KEM-SS-3/dusikove-organske-spojine#povzetek-bazicnost
besedilo: »alkilni amini > amoniak > anilin > amid (skoraj nevtralen).« -/
theorem povzetek_bazicnost : (![11.8, 11.1, 8.8, 7] : Fin 4 → ℚ) 1 < ![11.8, 11.1, 8.8, 7] 0 ∧ (![11.8, 11.1, 8.8, 7] : Fin 4 → ℚ) 2 < ![11.8, 11.1, 8.8, 7] 1 ∧
    (![11.8, 11.1, 8.8, 7] : Fin 4 → ℚ) 3 < ![11.8, 11.1, 8.8, 7] 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Matrix.cons_val_one, Matrix.cons_val_zero]

/-! ## Preveri se -/

/-- 0,62/0,200 = 3,1 je masa, deljena s koncentracijo, in ne prava prostornina.
trditev: KEM-SS-3/dusikove-organske-spojine#k2-masa
besedilo: »Tu je masa v gramih deljena s koncentracijo, kot da bi bila množina. Najprej izračunaj $n = \dfrac{m}{M}$.« -/
theorem k2_masa (n V : ℝ) (h : n * 31.06 = 0.62) (e : 0.200 * V = n) : (0.62 / 0.200 : ℝ) = 3.1 ∧ n = 0.62 / 31.06 ∧ V ≠ 3.1 := by
  refine ⟨by norm_num, by rw [eq_div_iff (by norm_num)]; exact h, fun k => ?_⟩
  rw [k] at e; norm_num at e h; linarith

example := k2_masa (0.62 / 31.06) (5 * (0.62 / 31.06)) (by norm_num) (by norm_num)

/-- En amin sprejme natanko en H⁺; z dvema bi dobili dvojno porabo (≈ 200 mL).
trditev: KEM-SS-3/dusikove-organske-spojine#k2-dva
besedilo: »Amin ima en nevezni par in sprejme en $\mathrm{H^+}$.« -/
theorem k2_dva (p : ℤ) : Urejena [(1, RNH2), (p, H)] [(1, RNH3)] ↔ p = 1 := by
  constructor
  · intro h
    have := h .q
    simp [skupaj, RNH2, H, RNH3] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Z razmerjem 2 : 1 bi dobili polovico (≈ 50 mL).
trditev: KEM-SS-3/dusikove-organske-spojine#k2-pol
besedilo: »To bi veljalo, če bi en $\mathrm{HCl}$ nevtraliziral dve molekuli amina. Razmerje je $1 : 1$.« -/
theorem k2_pol (n V V' : ℝ) (h : n * 31.06 = 0.62) (e : 0.200 * V = n) (e' : 2 * (0.200 * V') = n) : |1000 * V' - 50| < 0.5 ∧ V' = V / 2 := by
  have k : n = 0.62 / 31.06 := by rw [eq_div_iff (by norm_num)]; exact h
  have v : V' = 5 / 2 * (0.62 / 31.06) := by norm_num at e' k ⊢; linarith
  refine ⟨by rw [v, abs_lt]; norm_num, by norm_num at e e' ⊢; linarith⟩

example := k2_pol (0.62 / 31.06) (5 * (0.62 / 31.06)) (5 / 2 * (0.62 / 31.06)) (by norm_num) (by norm_num) (by norm_num)

/-- n ≈ 0,01996 mol, V ≈ 0,0998 L ≈ 100 mL.
trditev: KEM-SS-3/dusikove-organske-spojine#k2-razlaga
besedilo: »$n = \dfrac{0{,}62\,\mathrm{g}}{31{,}06\,\mathrm{g/mol}} \approx 0{,}01996\,\mathrm{mol}$, nato $V = \dfrac{0{,}01996\,\mathrm{mol}}{0{,}200\,\mathrm{mol/L}} = 0{,}0998\,\mathrm{L}$, torej približno $100\,\mathrm{mL}$.« -/
theorem k2_razlaga (n V : ℝ) (h : n * 31.06 = 0.62) (e : 0.200 * V = n) :
    |n - 0.01996| < 0.000005 ∧ (0.01996 / 0.200 : ℝ) = 0.0998 ∧ |V - 0.0998| < 0.00005 ∧ |1000 * V - 100| < 0.5 := by
  have k : n = 0.62 / 31.06 := by rw [eq_div_iff (by norm_num)]; exact h
  have v : V = 5 * (0.62 / 31.06) := by norm_num at e k ⊢; linarith
  refine ⟨by rw [k, abs_lt]; norm_num, by norm_num, by rw [v, abs_lt]; norm_num, by rw [v, abs_lt]; norm_num⟩

example := k2_razlaga (0.62 / 31.06) (5 * (0.62 / 31.06)) (by norm_num) (by norm_num)

/-- Propan-2-amin: ogljik in dva vodika na dušiku.
trditev: KEM-SS-3/dusikove-organske-spojine#k3-razlaga
besedilo: »Propan-2-amin je primarni amin: dušik je vezan na en ogljik in dva vodika.« -/
theorem k3_razlaga (c h : ℕ) (a : Amin c h) : c = 1 ↔ h = 2 := (p1_pravilo c h a).1

example := k3_razlaga 1 2 ⟨rfl, le_refl 1⟩

/-- Hidroliza sečnine.
trditev: KEM-SS-3/dusikove-organske-spojine#k5-secnina
besedilo: »$\mathrm{(NH_2)_2CO + H_2O \rightarrow 2\,NH_3 + CO_2}$.« -/
theorem k5_secnina : Urejena [(1, Secnina), (1, H2O)] [(2, NH3), (1, CO2)] := by intro e; cases e <;> rfl

/-- Molska masa z A_r iz naloge (C 12, H 1, N 14, O 16). -/
def M (f : Delec) : ℤ := 12 * f .C + 1 * f .H + 14 * f .N + 16 * f .O

/-- 14,0 je A_r dušika, delež je 14/75.
trditev: KEM-SS-3/dusikove-organske-spojine#k6-ar
besedilo: »To je relativna atomska masa dušika. Deliti jo moraš z molsko maso glicina.« -/
theorem k6_ar : M Gli = 75 ∧ (14 : ℚ) / M Gli * 100 ≠ 14.0 := by
  have k : M Gli = 75 := rfl
  refine ⟨k, ?_⟩
  rw [k]; norm_num

/-- Z enim kisikom bi dobili 14/59 ≈ 23,7 %; glicin C₂H₅NO₂ ima dva.
trditev: KEM-SS-3/dusikove-organske-spojine#k6-kisik
besedilo: »V glicinu sta dva atoma kisika, ne en. Preštej vse atome: $\mathrm{C_2H_5NO_2}$.« -/
theorem k6_kisik : Gli .O = 2 ∧ Gli .C = 2 ∧ Gli .H = 5 ∧ Gli .N = 1 ∧ M Gli - 16 = 59 ∧ |(14 / 59 * 100 : ℚ) - 23.7| < 0.05 :=
  ⟨rfl, rfl, rfl, rfl, rfl, by rw [abs_lt]; norm_num⟩

/-- M = 75 g/mol, w(N) ≈ 0,187 = 18,7 %.
trditev: KEM-SS-3/dusikove-organske-spojine#k6-razlaga
besedilo: »$\mathrm{C_2H_5NO_2}$: $M = 2 \cdot 12 + 5 \cdot 1 + 14 + 2 \cdot 16 = 75\,\mathrm{g/mol}$, $w(\mathrm{N}) = \dfrac{14}{75} \approx 0{,}187 = 18{,}7\,\%$.« -/
theorem k6_razlaga : M Gli = 2 * 12 + 5 * 1 + 14 + 2 * 16 ∧ (2 * 12 + 5 * 1 + 14 + 2 * 16 : ℤ) = 75 ∧ |(14 / 75 : ℚ) - 0.187| < 0.0005 ∧ (0.187 * 100 : ℚ) = 18.7 :=
  ⟨rfl, rfl, by rw [abs_lt]; norm_num, by norm_num⟩

/-- S prostornino v mL dobiš 450, tisočkrat preveč.
trditev: KEM-SS-3/dusikove-organske-spojine#k7-ml
besedilo: »Prostornino moraš pretvoriti v litre: $50\,\mathrm{mL} = 0{,}050\,\mathrm{L}$.« -/
theorem k7_ml : (0.20 * 50 * 45 : ℝ) = 450 ∧ (50 / 1000 : ℝ) = 0.050 ∧ (0.20 * 50 * 45 : ℝ) = 1000 * (0.20 * 0.050 * 45) := by norm_num

/-- 0,01 je množina; masa je n · M.
trditev: KEM-SS-3/dusikove-organske-spojine#k7-mnozina
besedilo: »To je množina v molih. Pomnoži jo še z molsko maso amina.« -/
theorem k7_mnozina (n m : ℝ) (h : n = 0.20 * 0.050) (e : m = n * 45) : n = 0.01 ∧ m ≠ n := by
  have k : n = 0.01 := by rw [h]; norm_num
  exact ⟨k, by rw [e, k]; norm_num⟩

example := k7_mnozina 0.01 0.45 (by norm_num) (by norm_num)

/-- 0,45 g etanamina.
trditev: KEM-SS-3/dusikove-organske-spojine#k7-razlaga
besedilo: »$n(\mathrm{HCl}) = 0{,}20\,\mathrm{mol/L} \cdot 0{,}050\,\mathrm{L} = 0{,}010\,\mathrm{mol} = n(\text{amin})$, $m = 0{,}010\,\mathrm{mol} \cdot 45\,\mathrm{g/mol} = 0{,}45\,\mathrm{g}$.« -/
theorem k7_razlaga (nk na m : ℝ) (h : nk = 0.20 * 0.050) (e : 1 * nk = 1 * na) (hm : m = na * 45) : nk = 0.010 ∧ nk = na ∧ m = 0.010 * 45 ∧ (0.010 * 45 : ℝ) = 0.45 := by
  have k : nk = 0.010 := by rw [h]; norm_num
  have q : nk = na := by linarith
  exact ⟨k, q, by rw [hm, ← q, k], by norm_num⟩

example := k7_razlaga 0.01 0.01 0.45 (by norm_num) rfl (by norm_num)

end Evklid.Lekcije.KEM_SS_3.DusikoveOrganskeSpojine
