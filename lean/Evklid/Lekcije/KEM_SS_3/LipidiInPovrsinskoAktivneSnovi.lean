/-
vir: content/lessons/KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi.md
sha256: d79fb5d0ea08b6db68e60f883fefaec174d5d1222b65798b12918380f302cb2a
Model: delec je preslikava elementov v število atomov (z nabojem `q`; R je ostanek verige); enačba je urejena, če ohranja atome in naboj; pike pri radikalih (nesparjeni elektroni) niso
štete. Steroidni skelet so štirje obroči kot množice oštevilčenih ogljikov (običajno steroidno številčenje 1–17). Dvojna vez v verigi pomeni dva vodika manj. Mase so v g, množine v mol,
prostornine v L, molske mase (podatki lekcije) v g/mol; enote so izpuščene. Znak ≈ in zaokroženi zapisi pomenita odstopanje, manjše od polovice zadnjega zapisanega mesta.
Ni v Leanu: da reakcije potečejo, topnost, umiljivost posameznih lipidov, tališča, micele in površinska napetost, žarkost in njena hitrost, vitamini, pH, biorazgradljivost, trda voda pri
detergentih, laboratorijski postopek, risbe, zgodbe, simulacija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.LipidiInPovrsinskoAktivneSnovi

/-- Kemijski elementi lekcije (R, R1: ostanka verige) in naboj `q`. -/
inductive El | H | C | O | R | Ca | Na | q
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

/-- C17H31COOH -/
def C17H31COOH : Snov | .C => 18 | .H => 32 | .O => 2 | _ => 0

/-- C17H35COOH -/
def C17H35COOH : Snov | .C => 18 | .H => 36 | .O => 2 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- C17H29COOH -/
def C17H29COOH : Snov | .C => 18 | .H => 30 | .O => 2 | _ => 0

/-- R -/
def sR : Snov | .R => 1 | _ => 0

/-- O2 -/
def O2 : Snov | .O => 2 | _ => 0

/-- ROO -/
def ROO : Snov | .R => 1 | .O => 2 | _ => 0

/-- RH -/
def RH : Snov | .R => 1 | .H => 1 | _ => 0

/-- ROOH -/
def ROOH : Snov | .R => 1 | .O => 2 | .H => 1 | _ => 0

/-- C17H35COO^- -/
def C17H35COOm : Snov | .C => 18 | .H => 35 | .O => 2 | .q => -1 | _ => 0

/-- H^+ -/
def sHp : Snov | .H => 1 | .q => 1 | _ => 0

/-- Ca^2+ -/
def Ca_2p : Snov | .Ca => 1 | .q => 2 | _ => 0

/-- (C17H35COO)2Ca -/
def x_C17H35COO_2Ca : Snov | .C => 36 | .H => 70 | .O => 4 | .Ca => 1 | _ => 0

/-- RCOO^- -/
def RCOOm : Snov | .R => 1 | .C => 1 | .O => 2 | .q => -1 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- RCOOH -/
def RCOOH : Snov | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- OH^- -/
def OHm : Snov | .O => 1 | .H => 1 | .q => -1 | _ => 0

/-- (C17H35COO)3C3H5 -/
def x_C17H35COO_3C3H5 : Snov | .C => 57 | .H => 110 | .O => 6 | _ => 0

/-- NaOH -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0

/-- C3H5(OH)3 -/
def C3H5_OH_3 : Snov | .C => 3 | .H => 8 | .O => 3 | _ => 0

/-- C17H35COONa -/
def C17H35COONa : Snov | .C => 18 | .H => 35 | .O => 2 | .Na => 1 | _ => 0

/-- OC16H33 -/
def OC16H33 : Snov | .O => 1 | .C => 16 | .H => 33 | _ => 0

/-- C13H27COOH -/
def C13H27COOH : Snov | .C => 14 | .H => 28 | .O => 2 | _ => 0

/-- C16H33OH -/
def C16H33OH : Snov | .C => 16 | .H => 34 | .O => 1 | _ => 0

/-- C13H27CO -/
def C13H27CO : Snov | .C => 14 | .H => 27 | .O => 1 | _ => 0

/-- CH3 -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0

/-- C8H17 -/
def C8H17 : Snov | .C => 8 | .H => 17 | _ => 0

/-- Obroč A steroidnega skeleta. -/
def obrocA : Finset ℕ := {1, 2, 3, 4, 5, 10}
/-- Obroč B steroidnega skeleta. -/
def obrocB : Finset ℕ := {5, 6, 7, 8, 9, 10}
/-- Obroč C steroidnega skeleta. -/
def obrocC : Finset ℕ := {8, 9, 11, 12, 13, 14}
/-- Obroč D steroidnega skeleta. -/
def obrocD : Finset ℕ := {13, 14, 15, 16, 17}

/-! ## Razlaga -/

/-- Trije obroči s po šestimi in eden s petimi ogljiki, sosednja si delita po dva: skupaj 17 ogljikov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#skelet
besedilo: »treh šestčlenskih (A, B, C) in petčlenskega (D). Sosednja obroča si delita dva ogljika, zato ima skelet $17$ ogljikov« -/
theorem skelet : obrocA.card = 6 ∧ obrocB.card = 6 ∧ obrocC.card = 6 ∧ obrocD.card = 5 ∧ (obrocA ∩ obrocB).card = 2 ∧ (obrocB ∩ obrocC).card = 2 ∧ (obrocC ∩ obrocD).card = 2 ∧
    (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 17 := by decide

/-- 37 kJ/g je več kot dvakrat 17 kJ/g (vrednost za sladkor je iz lekcije o ogljikovih hidratih).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#energija
besedilo: »**4. Maščobe v prehrani.** Gram maščobe da $37\,\mathrm{kJ}$, več kot dvakrat toliko kot gram sladkorja.« -/
theorem energija :
    (2 * 17 : ℝ) < 37 := by
  norm_num [abs_lt]

/-- Glede na nasičeno kislino C₁₇H₃₅COOH imata po dva vodika manj na vsako dvojno vez: dve oziroma tri.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#esencialni
besedilo: »linolno $\mathrm{C_{17}H_{31}COOH}$ z dvema dvojnima vezema in α-linolensko $\mathrm{C_{17}H_{29}COOH}$ s tremi« -/
theorem esencialni : (∀ e, C17H31COOH e = C17H35COOH e - 2 * (2 * sH e)) ∧ ∀ e, C17H29COOH e = C17H35COOH e - 3 * (2 * sH e) := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Radikal veže kisik (ohranitev atomov).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#radikal-kisik
besedilo: »$$\mathrm{R\cdot + O_2 \rightarrow ROO\cdot}$$« -/
theorem radikal_kisik : Urejena [(1, sR), (1, O2)] [(1, ROO)] := by
  (intro e; cases e <;> rfl)

/-- Peroksilni radikal odtrga vodik (ohranitev atomov).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#radikal-veriga
besedilo: »$$\mathrm{ROO\cdot + RH \rightarrow ROOH + R\cdot}$$« -/
theorem radikal_veriga : Urejena [(1, ROO), (1, RH)] [(1, ROOH), (1, sR)] := by
  (intro e; cases e <;> rfl)

/-- Anion mila in H⁺ dasta stearinsko kislino.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kis
besedilo: »Ioni $\mathrm{H^+}$ iz kisa se vežejo na glave $\mathrm{{-}COO^-}$ in nastane stearinska kislina« -/
theorem kis : Urejena [(1, C17H35COOm), (1, sHp)] [(1, C17H35COOH)] := by
  (intro e; cases e <;> rfl)

/-- Obarjanje kalcijevega mila; koeficienti so najmanjši.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kalcijeva-oborina
besedilo: »$$\begin{aligned} &\mathrm{Ca^{2+} + 2\,C_{17}H_{35}COO^-} \\ &\rightarrow \mathrm{(C_{17}H_{35}COO)_2Ca} \end{aligned}$$« -/
theorem kalcijeva_oborina : Urejena [(1, Ca_2p), (2, C17H35COOm)] [(1, x_C17H35COO_2Ca)] ∧
    ∀ a b c : ℤ, Urejena [(a, Ca_2p), (b, C17H35COOm)] [(c, x_C17H35COO_2Ca)] ↔ ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hCa := h .Ca
    have hq := h .q
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [skupaj, Ca_2p, C17H35COOm, x_C17H35COO_2Ca] at hCa hq hC hH hO
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Ca_2p, C17H35COOm, x_C17H35COO_2Ca] <;> ring

/-- Anion maščobne kisline sprejme proton iz vode.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#hidroliza-aniona
besedilo: »$$\mathrm{RCOO^- + H_2O \rightleftharpoons RCOOH + OH^-}$$« -/
theorem hidroliza_aniona : Urejena [(1, RCOOm), (1, H2O)] [(1, RCOOH), (1, OHm)] := by
  (intro e; cases e <;> rfl)

/-! ## Rešeni primeri -/

/-- Umiljenje tristearina.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-enacba
besedilo: »$$\begin{aligned} &\mathrm{(C_{17}H_{35}COO)_3C_3H_5 + 3\,NaOH} \\ &\rightarrow \mathrm{C_3H_5(OH)_3 + 3\,C_{17}H_{35}COONa} \end{aligned}$$« -/
theorem p1_enacba : Urejena [(1, x_C17H35COO_3C3H5), (3, NaOH)] [(1, C3H5_OH_3), (3, C17H35COONa)] := by
  (intro e; cases e <;> rfl)

/-- Ohranitev atomov pri umiljenju da n_NaOH = n_S = 3 n_M; množina je m/M.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-formula
besedilo: »$n = \dfrac{m}{M}$, $n_\mathrm{NaOH} = n_\mathrm{S} = 3\,n_\mathrm{M}$« -/
theorem p1_formula (nM nN nG nS m Mm : ℝ) (hM : Mm ≠ 0) (hm : m = nM * Mm) (o : Ohranitev [(nM, x_C17H35COO_3C3H5), (nN, NaOH)] [(nG, C3H5_OH_3), (nS, C17H35COONa)]) :
    nM = m / Mm ∧ nN = nS ∧ nS = 3 * nM := by
  have h1 := o .C
  have h2 := o .H
  have h3 := o .Na
  simp [mol, x_C17H35COO_3C3H5, NaOH, C3H5_OH_3, C17H35COONa] at h1 h2 h3
  exact ⟨by rw [hm]; field_simp, by linarith, by linarith⟩

example := p1_formula 1 3 1 3 1 1 one_ne_zero (by norm_num) (by intro e; cases e <;> norm_num [mol, x_C17H35COO_3C3H5, NaOH, C3H5_OH_3, C17H35COONa])

/-- Množina tristearina.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-mnozina
besedilo: »$$n_\mathrm{M} = \frac{10{,}0}{891{,}5} \approx 0{,}01122$$« -/
theorem p1_mnozina (n : ℝ) (h1 : n * 891.5 = 10.0) :
    n = 10.0 / 891.5 ∧ |n - 0.01122| < 0.000005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (100/10)/(8915/10) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p1_mnozina (10.0/891.5) (by norm_num [abs_lt])

/-- Množina NaOH je trikratnik množine maščobe.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-naoh
besedilo: »Ker je $3 \cdot 0{,}01122 = 0{,}03366$, je $n_\mathrm{NaOH} = 0{,}03366\,\mathrm{mol}$« -/
theorem p1_naoh :
    (3 * 0.01122 : ℝ) = 0.03366 := by
  norm_num [abs_lt]

/-- Masa NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-masa-naoh
besedilo: »Masa: $0{,}03366 \cdot 40{,}0 \approx 1{,}346$, torej $m_\mathrm{NaOH} \approx 1{,}346\,\mathrm{g}$.« -/
theorem p1_masa_naoh :
    |(0.03366 * 40.0 : ℝ) - 1.346| < 0.0005 := by
  norm_num [abs_lt]

/-- Masa natrijevega stearata.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-milo
besedilo: »Ker je $0{,}03366 \cdot 306{,}5 \approx 10{,}3$, je $m_\mathrm{S} \approx 10{,}3\,\mathrm{g}$« -/
theorem p1_milo :
    |(0.03366 * 306.5 : ℝ) - 10.3| < 0.05 := by
  norm_num [abs_lt]

/-- Masi NaOH in mila neposredno iz podatkov naloge.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-odgovor
besedilo: »potrebujemo vsaj $1{,}35\,\mathrm{g}$ $\mathrm{NaOH}$ (pri vaji ga vzamemo v prebitku), nastane največ $10{,}3\,\mathrm{g}$ mila« -/
theorem p1_odgovor (n : ℝ) (h1 : n * 891.5 = 10.0) :
    |3 * n * 40.0 - 1.35| < 0.005 ∧ |3 * n * 306.5 - 10.3| < 0.05 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (100/10)/(8915/10) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p1_odgovor (10.0/891.5) (by norm_num [abs_lt])

/-- Vsoti mas pred reakcijo in po njej se ujemata na desetinko grama (razlika 0,02 je zaokroževanje).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p1-ohranitev
besedilo: »$10{,}0 + 1{,}35 \approx 10{,}3 + 1{,}03$« -/
theorem p1_ohranitev :
    |(10.0 + 1.35 : ℝ) - (10.3 + 1.03)| < 0.05 := by
  norm_num [abs_lt]

/-- Obarjanje kalcijevega mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-enacba
besedilo: »$$\begin{aligned} &\mathrm{Ca^{2+} + 2\,C_{17}H_{35}COO^-} \\ &\rightarrow \mathrm{(C_{17}H_{35}COO)_2Ca} \end{aligned}$$« -/
theorem p2_enacba : Urejena [(1, Ca_2p), (2, C17H35COOm)] [(1, x_C17H35COO_2Ca)] := by
  (intro e; cases e <;> rfl)

/-- Iz c = n/V sledi n = c·V, ohranitev atomov pa da dvakrat toliko anionov mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-formula
besedilo: »$n_\mathrm{Ca} = c_\mathrm{Ca} \cdot V$, $n_\mathrm{S} = 2\,n_\mathrm{Ca}$« -/
theorem p2_formula (nCa nS d c V : ℝ) (hV : V ≠ 0) (hc : c = nCa / V) (o : Ohranitev [(nCa, Ca_2p), (nS, C17H35COOm)] [(d, x_C17H35COO_2Ca)]) : nCa = c * V ∧ nS = 2 * nCa := by
  have h1 := o .Ca
  have h2 := o .O
  simp [mol, Ca_2p, C17H35COOm, x_C17H35COO_2Ca] at h1 h2
  exact ⟨by rw [hc]; field_simp, by linarith⟩

example := p2_formula 1 2 1 1 1 one_ne_zero (by norm_num) (by intro e; cases e <;> norm_num [mol, Ca_2p, C17H35COOm, x_C17H35COO_2Ca])

/-- Množina ionov Ca²⁺ (2,5 mmol/L = 0,0025 mol/L).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-kalcij
besedilo: »Ioni kalcija: $0{,}0025 \cdot 12 = 0{,}030$, torej $n_\mathrm{Ca} = 0{,}030\,\mathrm{mol}$.« -/
theorem p2_kalcij :
    (2.5 / 1000 : ℝ) = 0.0025 ∧ (0.0025 * 12 : ℝ) = 0.030 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Oborina iz enega Ca²⁺ in k anionov je nevtralna natanko pri k = 2, zato gre za 0,030 mol kalcija 0,060 mol anionov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-stearat
besedilo: »En ion $\mathrm{Ca^{2+}}$ veže dva aniona mila, da je oborina nevtralna: $2 \cdot 0{,}030 = 0{,}060$, torej $n_\mathrm{S} = 0{,}060\,\mathrm{mol}$.« -/
theorem p2_stearat : (∀ k : ℤ, Ca_2p .q + k * C17H35COOm .q = 0 ↔ k = 2) ∧ (2 * 0.030 : ℝ) = 0.060 := by
  refine ⟨fun k => ?_, by norm_num⟩
  simp only [Ca_2p, C17H35COOm]; omega

/-- Masa mila v oborini.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-masa
besedilo: »Masa mila v oborini: $0{,}060 \cdot 306{,}5 \approx 18{,}4$, torej $m_\mathrm{S} \approx 18{,}4\,\mathrm{g}$.« -/
theorem p2_masa :
    |(0.060 * 306.5 : ℝ) - 18.4| < 0.05 := by
  norm_num [abs_lt]

/-- Masa mila v oborini iz podatkov naloge.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p2-odgovor
besedilo: »z milom pri vsakem pranju $18{,}4\,\mathrm{g}$ mila konča v sivi oborini« -/
theorem p2_odgovor (nCa nS m : ℝ) (h1 : nCa = 0.0025 * 12) (h2 : nS = 2 * nCa) (h3 : m = nS * 306.5) : |m - 18.4| < 0.05 := by
  subst h1 h2 h3
  norm_num [abs_lt]

example := p2_odgovor _ _ _ rfl rfl rfl

/-- Pri n_O ≠ 0 je n_Br = k·n_O enakovredno k = n_Br/n_O.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p3-formula
besedilo: »Ena dvojna vez $\mathrm{C{=}C}$ adira eno molekulo $\mathrm{Br_2}$: $n_\mathrm{Br_2} = k \cdot n_\mathrm{O}$« -/
theorem p3_formula (k nB nO : ℝ) (h : nO ≠ 0) : nB = k * nO ↔ k = nB / nO := by rw [eq_div_iff h, eq_comm]

example := p3_formula 6 6 1 one_ne_zero

/-- Množina olja.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p3-olje
besedilo: »$$n_\mathrm{O} = \frac{5{,}00}{879{,}4} \approx 0{,}005686$$« -/
theorem p3_olje (n : ℝ) (h1 : n * 879.4 = 5.00) :
    n = 5.00 / 879.4 ∧ |n - 0.005686| < 0.0000005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (500/100)/(8794/10) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_olje (5.00/879.4) (by norm_num [abs_lt])

/-- Množina broma.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p3-brom
besedilo: »$$n_\mathrm{Br_2} = \frac{5{,}45}{159{,}8} \approx 0{,}03411$$« -/
theorem p3_brom (n : ℝ) (h1 : n * 159.8 = 5.45) :
    n = 5.45 / 159.8 ∧ |n - 0.03411| < 0.000005 := by
  try norm_num [abs_lt] at h1
  have k1 : n = (545/100)/(1598/10) := by linarith
  subst k1
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

example := p3_brom (5.45/159.8) (by norm_num [abs_lt])

/-- Razmerje množin, tudi brez vmesnega zaokroževanja 6,0.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p3-k
besedilo: »$$k = \frac{0{,}03411}{0{,}005686} \approx 6{,}0$$« -/
theorem p3_k :
    |(0.03411 / 0.005686 : ℝ) - 6.0| < 0.05 ∧ |(5.45 / 159.8 / (5.00 / 879.4) : ℝ) - 6.0| < 0.05 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Šest dvojnih vezi, enako na treh verigah, da dve na verigo; nasičena C₁₇H₃₅COOH brez 2 · 2 vodikov je C₁₇H₃₁COOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#p3-linolna
besedilo: »Šest dvojnih vezi na tri verige pomeni dve na verigo: to je linolna kislina $\mathrm{C_{17}H_{31}COOH}$« -/
theorem p3_linolna : (∀ j : ℕ, 3 * j = 6 ↔ j = 2) ∧ ∀ e, C17H31COOH e = C17H35COOH e - 2 * (2 * sH e) := by
  refine ⟨fun j => by omega, by intro e; cases e <;> rfl⟩

/-- Štirje obroči skeleta imajo skupaj 17 različnih ogljikov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#povzetek-skelet
besedilo: »trije šestčlenski in en petčlenski obroč, $17$ ogljikov« -/
theorem povzetek_skelet : [obrocA, obrocB, obrocC, obrocD].map Finset.card = [6, 6, 6, 5] ∧ (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 17 := by decide

/-! ## Preveri se -/

/-- Alkoholni del estra ima 16 ogljikov, glicerol tri.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-alkohol
besedilo: »Del za kisikom ima $16$ ogljikov, glicerol le tri.« -/
theorem kviz_alkohol : OC16H33 .C = 16 ∧ C3H5_OH_3 .C = 3 := by decide

/-- Kislina C₁₃H₂₇COOH in alkohol C₁₆H₃₃OH dasta ester (dela C₁₃H₂₇CO in OC₁₆H₃₃) in vodo.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-ester
besedilo: »Kislinski del je $\mathrm{C_{13}H_{27}CO{-}}$, alkoholni $\mathrm{{-}O{-}C_{16}H_{33}}$« -/
theorem kviz_ester : Urejena [(1, C13H27COOH), (1, C16H33OH)] [(1, C13H27CO), (1, OC16H33), (1, H2O)] := by
  (intro e; cases e <;> rfl)

/-- Vsota oglišč vseh obročev je 23; po dva skupna ogljika na treh stičiščih štejeta dvakrat.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-23
besedilo: »Seštel si oglišča vseh obročev. Ogljike treh skupnih stranic si delita po dva obroča: $23 - 6 = 17$.« -/
theorem kviz_23 : obrocA.card + obrocB.card + obrocC.card + obrocD.card = 23 ∧ (obrocA ∩ obrocB).card + (obrocB ∩ obrocC).card + (obrocC ∩ obrocD).card = 6 ∧ 23 - 6 = 17 ∧
    (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 23 - 6 := by decide

/-- S štirimi šestčlenskimi obroči bi dobil 24; obroč D jih ima pet, sosednja obroča pa imata skupne ogljike.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-24
besedilo: »Obroč D je petčlenski, skupnih ogljikov pa ne smeš šteti dvakrat.« -/
theorem kviz_24 : 4 * 6 = 24 ∧ obrocD.card = 5 ∧ (obrocA ∩ obrocB).Nonempty ∧ (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card ≠ 24 := by decide

/-- Skelet (17), dve skupini CH₃ in stranska veriga C₈H₁₇ imajo skupaj 27 ogljikov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-27
besedilo: »Toliko ogljikov ima holesterol skupaj s skupinama $\mathrm{CH_3}$ in stransko verigo. Sam skelet jih ima $17$.« -/
theorem kviz_27 : (17 : ℤ) + 2 * CH3 .C + C8H17 .C = 27 ∧ (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 17 := by decide

/-- Vsota 23 oglišč brez šestih dvakrat štetih je 17.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-17
besedilo: »$6 + 6 + 6 + 5 = 23$ oglišč, od tega je $6$ ogljikov štetih dvakrat. Skelet ima $17$ ogljikov.« -/
theorem kviz_17 : 6 + 6 + 6 + 5 = 23 ∧ (obrocA ∩ obrocB).card + (obrocB ∩ obrocC).card + (obrocC ∩ obrocD).card = 6 ∧ (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 17 := by decide

/-- Z enim anionom na ion Ca²⁺ dobiš 7,4 g, polovico prave mase.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-74
besedilo: »Pozabil si, da en ion $\mathrm{Ca^{2+}}$ veže dva aniona mila.« -/
theorem kviz_74 :
    |(0.0030 * 8.0 * 306.5 : ℝ) - 7.4| < 0.05 ∧ 2 * (0.0030 * 8.0 * 306.5 : ℝ) = 0.048 * 306.5 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Množina mila je 0,048 mol; pomnožena z molsko maso da 14,7 g.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-moli
besedilo: »To je množina mila v molih. Pomnoži jo še z molsko maso.« -/
theorem kviz_moli :
    (2 * (0.0030 * 8.0) : ℝ) = 0.048 ∧ |(0.048 * 306.5 : ℝ) - 14.7| < 0.05 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt]

/-- Izguba mila v 8,0 L trde vode.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-stearat
besedilo: »$n_\mathrm{Ca} = 0{,}0030 \cdot 8{,}0\,\mathrm{mol} = 0{,}024\,\mathrm{mol}$, $n_\mathrm{S} = 0{,}048\,\mathrm{mol}$, $m = 0{,}048 \cdot 306{,}5\,\mathrm{g} \approx 14{,}7\,\mathrm{g}$.« -/
theorem kviz_stearat (nCa nS m : ℝ) (h1 : nCa = 0.0030 * 8.0) (h2 : nS = 2 * nCa) (h3 : m = nS * 306.5) :
    nCa = 0.024 ∧ nS = 0.048 ∧ m = 0.048 * 306.5 ∧ |m - 14.7| < 0.05 := by
  subst h1 h2 h3
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

example := kviz_stearat _ _ _ rfl rfl rfl

end Evklid.Lekcije.KEM_SS_3.LipidiInPovrsinskoAktivneSnovi
