/-
vir: content/lessons/KEM-SS-3/mehanizmi-organskih-reakcij.md
sha256: 0a9167fd3ef094a3f3f0cca3b4fdd0629ee336e63a54e1f949b5ce80a4c3a1cc
Model: delec je preslikava elementov v število atomov z nabojem `q`; enačba je urejena, če ohranja atome in naboj. Valenčni elektroni delca so vsota valenčnih elektronov atomov (C 4, H 1, Cl 7)
brez naboja. Delež produkta je njegova hitrost nastajanja, deljena z vsoto hitrosti; hitrost je sorazmerna s številom enakih vodikov N in z reaktivnostjo r enega vodika. Enote so izpuščene.
Znak ≈ in zaokroženi zapisi pomenita odstopanje, manjše od polovice zadnjega zapisanega mesta; »okoli 97 %« pomeni odstopanje, manjše od ene odstotne točke (račun da 96,5 %).
Ni v Leanu: mehanizmi, prekinitve vezi, obstojnost delcev, razvrstitev na elektrofile, nukleofile in radikale, izmerjene reaktivnosti in deleži, energije vezi in selektivnost, vloge v shemi
(sheme namenoma niso urejene enačbe), risbe, zgodbe, simulacija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.MehanizmiOrganskihReakcij

/-- Kemijski elementi lekcije in naboj `q`. -/
inductive El | H | C | O | N | Cl | Br | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Cl^- -/
def Clm : Snov | .Cl => 1 | .q => -1 | _ => 0

/-- Cl -/
def sCl : Snov | .Cl => 1 | _ => 0

/-- (CH3)3CBr -/
def x_CH3_3CBr : Snov | .C => 4 | .H => 9 | .Br => 1 | _ => 0

/-- (CH3)3C^+ -/
def x_CH3_3Cp : Snov | .C => 4 | .H => 9 | .q => 1 | _ => 0

/-- Br^- -/
def Brm : Snov | .Br => 1 | .q => -1 | _ => 0

/-- HCCH -/
def HCCH : Snov | .H => 2 | .C => 2 | _ => 0

/-- HCC^- -/
def HCCm : Snov | .H => 1 | .C => 2 | .q => -1 | _ => 0

/-- H^+ -/
def sHp : Snov | .H => 1 | .q => 1 | _ => 0

/-- CH3^+ -/
def CH3p : Snov | .C => 1 | .H => 3 | .q => 1 | _ => 0

/-- CH3 -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0

/-- CH3^- -/
def CH3m : Snov | .C => 1 | .H => 3 | .q => -1 | _ => 0

/-- CH2 -/
def CH2 : Snov | .C => 1 | .H => 2 | _ => 0

/-- CH3CHBrCH3 -/
def CH3CHBrCH3 : Snov | .C => 3 | .H => 7 | .Br => 1 | _ => 0

/-- OH^- -/
def OHm : Snov | .O => 1 | .H => 1 | .q => -1 | _ => 0

/-- CH3CH(OH)CH3 -/
def CH3CH_OH_CH3 : Snov | .C => 3 | .H => 8 | .O => 1 | _ => 0

/-- CH -/
def CH : Snov | .C => 1 | .H => 1 | _ => 0

/-- (CH3)3CH -/
def x_CH3_3CH : Snov | .C => 4 | .H => 10 | _ => 0

/-- C6H6 -/
def C6H6 : Snov | .C => 6 | .H => 6 | _ => 0

/-- Br2 -/
def Br2 : Snov | .Br => 2 | _ => 0

/-- C6H5Br -/
def C6H5Br : Snov | .C => 6 | .H => 5 | .Br => 1 | _ => 0

/-- HBr -/
def HBr : Snov | .H => 1 | .Br => 1 | _ => 0

/-- C6H5NO2 -/
def C6H5NO2 : Snov | .C => 6 | .H => 5 | .N => 1 | .O => 2 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- NO2 -/
def NO2 : Snov | .N => 1 | .O => 2 | _ => 0

/-- NO2^+ -/
def NO2p : Snov | .N => 1 | .O => 2 | .q => 1 | _ => 0

/-- CH3CH2CH2CH3 -/
def CH3CH2CH2CH3 : Snov | .C => 4 | .H => 10 | _ => 0

/-- Valenčni elektroni delca iz C, H in Cl. -/
def valencni (f : Snov) : ℤ := 4 * f .C + f .H + 7 * f .Cl - f .q

/-- Delež produkta 1, ko nastajata produkta s številoma vodikov N₁, N₂ in reaktivnostma r₁, r₂. -/
noncomputable def delez (N1 r1 N2 r2 : ℝ) : ℝ := N1 * r1 / (N1 * r1 + N2 * r2)

/-! ## Razlaga -/

/-- Ion Cl⁻ ima osem valenčnih elektronov, atom Cl sedem.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#klor-elektroni
besedilo: »klor je v njej anion $\mathrm{Cl^-}$ z osmimi valenčnimi elektroni. Radikal $\mathrm{Cl\cdot}$ jih ima sedem« -/
theorem klor_elektroni : valencni Clm = 8 ∧ valencni sCl = 7 := by decide

/-- Iz 2-bromo-2-metilpropana nastaneta karbokation in Br⁻.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#karbokation
besedilo: »**karbokation**, na primer $\mathrm{(CH_3)_3C^+}$ iz 2-bromo-2-metilpropana« -/
theorem karbokation : Urejena [(1, x_CH3_3CBr)] [(1, x_CH3_3Cp), (1, Brm)] := by
  (intro e; cases e <;> rfl)

/-- Iz etina brez H⁺ nastane karboanion.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#karboanion
besedilo: »**karboanion**, na primer $\mathrm{HC{\equiv}C^-}$ iz etina« -/
theorem karboanion : Urejena [(1, HCCH)] [(1, HCCm), (1, sHp)] := by
  (intro e; cases e <;> rfl)

/-- CH₃⁺ ima 6, CH₃· 7 in CH₃⁻ 8 valenčnih elektronov, vsi so okoli ogljika.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#ogljik-elektroni
besedilo: »Ogljik ima okoli sebe v karbokationu le šest elektronov, v radikalu sedem, v karboanionu osem« -/
theorem ogljik_elektroni : valencni CH3p = 6 ∧ valencni CH3 = 7 ∧ valencni CH3m = 8 := by decide

/-- Propan ima dva CH₃ s po tremi in en CH₂ z dvema vodikoma; pri enaki reaktivnosti je razmerje 6 : 2 oziroma 75 % : 25 %.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#propan-stetje
besedilo: »Po samem štetju bi bilo 1-kloropropana in 2-kloropropana $6 : 2$, torej $75\,\%$ proti $25\,\%$« -/
theorem propan_stetje : CH3 .H + CH3 .H = 6 ∧ CH2 .H = 2 ∧ ∀ r : ℝ, r ≠ 0 → delez 6 r 2 r = 75 / 100 ∧ delez 2 r 6 r = 25 / 100 := by
  refine ⟨rfl, rfl, fun r hr => ?_⟩
  unfold delez
  constructor <;> (field_simp; norm_num)

example := propan_stetje.2.2 1 one_ne_zero

/-- Delež na en vodik in razmerje reaktivnosti; z 55,9 % je razmerje 3,8.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#na-en-vodik
besedilo: »Na en sekundarni vodik pride $55 : 2 = 27{,}5$ odstotne točke, na en primarni $45 : 6 = 7{,}5$. Sekundarni vodik se torej zamenja približno $3{,}7$-krat hitreje (z natančnejšim deležem $55{,}9\,\%$ pride $3{,}8$)« -/
theorem na_en_vodik :
    (55 / 2 : ℝ) = 27.5 ∧ (45 / 6 : ℝ) = 7.5 ∧ |(27.5 / 7.5 : ℝ) - 3.7| < 0.05 ∧ |(55.9 / 2) / ((100 - 55.9) / 6 : ℝ) - 3.8| < 0.05 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Če je hitrost nastajanja k·N·r (k ≠ 0), je delež produkta N₁r₁/(N₁r₁ + N₂r₂); enako za drugi produkt, deleža pa se seštejeta v 1.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#delez-formula
besedilo: »$$x_i = \frac{N_i \cdot r_i}{N_1 r_1 + N_2 r_2}$$« -/
theorem delez_formula (k N1 r1 N2 r2 : ℝ) (hk : k ≠ 0) (h : N1 * r1 + N2 * r2 ≠ 0) :
    k * N1 * r1 / (k * N1 * r1 + k * N2 * r2) = N1 * r1 / (N1 * r1 + N2 * r2) ∧ k * N2 * r2 / (k * N1 * r1 + k * N2 * r2) = N2 * r2 / (N1 * r1 + N2 * r2) ∧
    N1 * r1 / (N1 * r1 + N2 * r2) + N2 * r2 / (N1 * r1 + N2 * r2) = 1 := by
  have e : k * N1 * r1 + k * N2 * r2 = k * (N1 * r1 + N2 * r2) := by ring
  refine ⟨by rw [e, mul_assoc, mul_div_mul_left _ _ hk], by rw [e, mul_assoc, mul_div_mul_left _ _ hk], by rw [← add_div, div_self h]⟩

example := delez_formula 1 6 1 2 3.8 one_ne_zero (by norm_num)

/-- Z r = 82 da obrazec 96,5 %, to je okoli 97 % (odstopanje pod eno odstotno točko).
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#brom-propan
besedilo: »propan z bromom da okoli $97\,\%$ 2-bromopropana« -/
theorem brom_propan :
    |(2 * 82 / (6 * 1 + 2 * 82) * 100 : ℝ) - 97| < 1 := by
  norm_num [abs_lt]

/-! ## Rešeni primeri -/

/-- OH⁻ zamenja brom v 2-bromopropanu.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#p2-substitucija
besedilo: »$\mathrm{OH^-}$ zamenja brom« -/
theorem p2_substitucija : Urejena [(1, CH3CHBrCH3), (1, OHm)] [(1, CH3CH_OH_CH3), (1, Brm)] := by
  (intro e; cases e <;> rfl)

/-- Isti obrazec za terciarni in primarni vodik, za vsak skupni faktor hitrosti k ≠ 0.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#p3-formula
besedilo: »$x_\mathrm{t} = \dfrac{N_\mathrm{t} \cdot r_\mathrm{t}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{t} r_\mathrm{t}}$« -/
theorem p3_formula (k Np rp Nt rt : ℝ) (hk : k ≠ 0) : (k * (Nt * rt)) / (k * (Np * rp) + k * (Nt * rt)) = Nt * rt / (Np * rp + Nt * rt) := by
  rw [← mul_add, mul_div_mul_left _ _ hk]

example := p3_formula 1 9 1 1 5 one_ne_zero

/-- 2-metilpropan (CH₃)₃CH: trije CH₃ dajo devet primarnih vodikov, srednji CH enega.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#p3-vodiki
besedilo: »Preštej vodike: trije $\mathrm{CH_3}$ imajo $N_\mathrm{p} = 9$ primarnih vodikov (produkt 1-kloro-2-metilpropan), srednji ogljik $N_\mathrm{t} = 1$ terciarni vodik (produkt 2-kloro-2-metilpropan).« -/
theorem p3_vodiki : 3 * CH3 .H = 9 ∧ CH .H = 1 ∧ x_CH3_3CH .H = 3 * CH3 .H + CH .H := by decide

/-- Uteženi števili in njuna vsota.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#p3-utezi
besedilo: »Utežena števila: $9 \cdot 1 = 9$ in $1 \cdot 5 = 5$, skupaj $9 + 5 = 14$.« -/
theorem p3_utezi :
    (9 * 1 : ℝ) = 9 ∧ (1 * 5 : ℝ) = 5 ∧ (9 + 5 : ℝ) = 14 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Delež terciarnega produkta 5/14 in delež po štetju 1/10.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#p3-delez
besedilo: »$x_\mathrm{t} = 5 : 14 \approx 0{,}357$, torej $35{,}7\,\%$; ostalih $64{,}3\,\%$ je 1-kloro-2-metilpropan. Po samem štetju bi bil delež le $1 : 10$, torej $10\,\%$.« -/
theorem p3_delez :
    delez 1 5 9 1 = 5 / 14 ∧ |(5 / 14 : ℝ) - 0.357| < 0.0005 ∧ |(5 / 14 * 100 : ℝ) - 35.7| < 0.05 ∧ |delez 9 1 1 5 * 100 - 64.3| < 0.05 ∧ delez 1 1 9 1 = 1 / 10 ∧ (1 / 10 : ℝ) = 10 / 100 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, delez]

/-! ## Pogoste napake in slika -/

/-- Atom Cl: naboj 0 in sedem valenčnih elektronov; ion Cl⁻: naboj −1 in osem.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#napaka-klor
besedilo: »Radikal je nevtralen in ima sedem valenčnih elektronov, ion osem in naboj $-1$« -/
theorem napaka_klor : sCl .q = 0 ∧ valencni sCl = 7 ∧ Clm .q = -1 ∧ valencni Clm = 8 := by decide

/-- Substitucija broma na benzenu.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#napaka-benzen
besedilo: »nastaneta bromobenzen in $\mathrm{HBr}$« -/
theorem napaka_benzen : Urejena [(1, C6H6), (1, Br2)] [(1, C6H5Br), (1, HBr)] := by
  (intro e; cases e <;> rfl)

/-- Dva od osmih vodikov propana sta sekundarna: četrtina.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#slika-cetrtina
besedilo: »Po štetju bi bil 2-halogenopropan le četrtina produkta« -/
theorem slika_cetrtina :
    delez 2 1 6 1 = 1 / 4 := by
  norm_num [abs_lt, delez]

/-! ## Preveri se -/

/-- Benzen ima šest vodikov, nitrobenzen pet; skupina NO₂ zamenja en H.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-vodiki-nitro
besedilo: »Pri adiciji bi produkt obdržal vseh šest vodikov. Tu jih ima pet: $\mathrm{NO_2}$ je zamenjal $\mathrm{H}$.« -/
theorem kviz_vodiki_nitro : C6H6 .H = 6 ∧ C6H5NO2 .H = 5 ∧ ∀ e, C6H5NO2 e = C6H6 e - sH e + NO2 e := by
  refine ⟨rfl, rfl, by intro e; cases e <;> rfl⟩

/-- Benzen in NO₂⁺ dasta nitrobenzen in H⁺.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-nitriranje
besedilo: »Obroč napade elektrofil $\mathrm{NO_2^+}$, odide $\mathrm{H^+}$, obroč ostane: $S_E$.« -/
theorem kviz_nitriranje : Urejena [(1, C6H6), (1, NO2p)] [(1, C6H5NO2), (1, sHp)] := by
  (intro e; cases e <;> rfl)

/-- Po štetju 4 : 10 je delež 40 %, z reaktivnostjo 3,8 pa večji.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-40
besedilo: »To je le statistično razmerje $4 : 10$. Sekundarni vodik se zamenja $3{,}8$-krat hitreje.« -/
theorem kviz_40 :
    delez 4 1 6 1 * 100 = 40 ∧ delez 4 1 6 1 < delez 4 3.8 6 1 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, delez]

/-- Delež 1-klorobutana je 28 %.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-28
besedilo: »To je delež 1-klorobutana, ne 2-klorobutana.« -/
theorem kviz_28 :
    |delez 6 1 4 3.8 * 100 - 28| < 0.5 := by
  norm_num [abs_lt, delez]

/-- Z dvema sekundarnima vodikoma (kot pri propanu) dobiš 56 %; butan jih ima v dveh skupinah CH₂ štiri.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-56
besedilo: »Štel si le dva sekundarna vodika kot pri propanu. Butan ima dva ogljika $\mathrm{CH_2}$, torej štiri sekundarne vodike.« -/
theorem kviz_56 : |delez 2 3.8 6 1 * 100 - 56| < 0.5 ∧ 2 * CH2 .H = 4 ∧ CH3CH2CH2CH3 .H = 2 * CH3 .H + 2 * CH2 .H := by
  refine ⟨by norm_num [delez, abs_lt], rfl, rfl⟩

/-- Delež 2-klorobutana.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-butan
besedilo: »$N_\mathrm{p} = 6$, $N_\mathrm{s} = 4$: $x_\mathrm{s} = \dfrac{4 \cdot 3{,}8}{6 + 4 \cdot 3{,}8} = \dfrac{15{,}2}{21{,}2} \approx 0{,}717$, torej približno $72\,\%$.« -/
theorem kviz_butan :
    delez 4 3.8 6 1 = 4 * 3.8 / (6 + 4 * 3.8) ∧ (4 * 3.8 / (6 + 4 * 3.8) : ℝ) = 15.2 / 21.2 ∧ |(15.2 / 21.2 : ℝ) - 0.717| < 0.0005 ∧ |(15.2 / 21.2 * 100 : ℝ) - 72| < 0.5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt, delez]

/-- Propan ima dva sekundarna in šest primarnih vodikov; po štetju je delež 1-bromopropana tri četrtine.
trditev: KEM-SS-3/mehanizmi-organskih-reakcij#kviz-propan-vodiki
besedilo: »Ima dva sekundarna in šest primarnih. Po štetju bi prevladal 1-bromopropan.« -/
theorem kviz_propan_vodiki : CH2 .H = 2 ∧ 2 * CH3 .H = 6 ∧ delez 6 1 2 1 = 3 / 4 := by
  refine ⟨rfl, rfl, by norm_num [delez]⟩

end Evklid.Lekcije.KEM_SS_3.MehanizmiOrganskihReakcij
