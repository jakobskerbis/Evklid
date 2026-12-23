/-
vir: content/lessons/KEM-SS-2/alkalijske-kovine-in-halogeni.md
sha256: a3267fe6b01f1a8f182d88d9c2d30bdee43690cb170a2973f19ee68ee727faaf
Model: delec je preslikava elementov v število atomov skupaj z nabojem `q`; enačba je urejena, če ohranja atome vsakega elementa in
skupni naboj. Halogen X je kateri koli od F, Cl, Br, I, alkalijska kovina M katera koli od Li, Na, K. Pravilo izpodrivanja iz lekcije
(»dodani halogen višje v skupini«) je relacija `izpodrine`. Množine so v mol, mase v g, prostornine v L, molske mase v g/mol;
pOH = −log₁₀[OH⁻], pH = 14 − pOH pri 25 °C; NaOH in KOH dasta po en ion OH⁻. Približki (≈) so
dokazani z mejo pol enote zadnjega zapisanega mesta; tališča in gostote so podatki lekcije, plavanje sledi iz Arhimedovega zakona.
Ni v Leanu: reaktivnost in njeni vzroki, barve, stanja snovi, jakost kislin, da reakcije potečejo, nahajališča, zgodovina, uporaba,
elektronska zgradba atomov, analogija z vrvjo, poskusi in simulaciji.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.AlkalijskeKovineInHalogeni

/-- Elementi in naboj `q`. -/
inductive El | H | Li | Na | K | O | F | Cl | Br | I | q
  deriving DecidableEq

/-- Delec (molekula, formulska enota ali ion): število atomov vsakega elementa in naboj `q`. -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa (oziroma skupni naboj pri `q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak skupni naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Delec H2: H:2. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec O2: O:2. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Delec OH: O:1,H:1,q:-1. -/
def OH : Snov | .O => 1 | .H => 1 | .q => -1 | _ => 0
/-- Delec H3O: H:3,O:1,q:1. -/
def H3O : Snov | .H => 3 | .O => 1 | .q => 1 | _ => 0
/-- Delec Li2O: Li:2,O:1. -/
def Li2O : Snov | .Li => 2 | .O => 1 | _ => 0
/-- Delec Na2O: Na:2,O:1. -/
def Na2O : Snov | .Na => 2 | .O => 1 | _ => 0

/-- En atom elementa `x`. -/
def atom (x : El) : Snov := fun e => if e = x then 1 else 0
/-- Dvoatomna molekula X₂. -/
def dvo (x : El) : Snov := fun e => 2 * atom x e
/-- Halogenidni ion X⁻. -/
def ion (x : El) : Snov := fun e => atom x e - atom .q e
/-- Spojina iz enega atoma `x` in enega atoma `y` (NaCl, KBr, HF …). -/
def sp (x y : El) : Snov := fun e => atom x e + atom y e
/-- Hidroksid MOH. -/
def hidroksid (x : El) : Snov := fun e => atom x e + atom .O e + atom .H e

/-! ## Razlaga -/

/-- Tališče v °C za Li, Na, K, Fe, Cu. -/
noncomputable def talisce : Fin 5 → ℝ := ![180.5, 97.8, 63.5, 1538, 1085]
/-- Gostota v g/cm³ za Li, Na, K, Fe, Cu. -/
noncomputable def gostota : Fin 5 → ℝ := ![0.53, 0.97, 0.86, 7.87, 8.96]

/-- Natrij in kalij (1, 2) imata tališče pod 100 °C, železo in baker (3, 4) nad 1000 °C.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#talisci
besedilo: »Natrij in kalij se stalita že pod $100\,^\circ\mathrm{C}$« -/
theorem talisci : talisce 1 < 100 ∧ talisce 2 < 100 ∧ 1000 < talisce 3 ∧ 1000 < talisce 4 := by
  norm_num [talisce]

/-- Telo z gostoto `ρ` in prostornino `V` plava v vodi (gostota 1,00), ko je masa izpodrinjene vode enaka masi telesa pri
potopljenem delu `x` (Arhimedov zakon); `x < V` natanko pri `ρ < 1,00`. Li, Na in K to izpolnijo.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#plavanje
besedilo: »Litij, natrij in kalij imajo gostoto manjšo od vode ($1{,}00\,\mathrm{g/cm^3}$), zato plavajo na njej.« -/
theorem plavanje (ρ V x : ℝ) (hV : 0 < V) (h : 1.00 * x = ρ * V) :
    (x < V ↔ ρ < 1.00) ∧ gostota 0 < 1.00 ∧ gostota 1 < 1.00 ∧ gostota 2 < 1.00 := by
  refine ⟨?_, by norm_num [gostota], by norm_num [gostota], by norm_num [gostota]⟩
  have hx : x = ρ * V := by linarith
  rw [hx, mul_lt_iff_lt_one_left hV]; norm_num

example := plavanje 0.97 1 0.97 (by norm_num) (by norm_num)

/-- Natrij in voda: 2 Na + 2 H₂O → 2 NaOH + H₂; vsaka rešitev v celih številih je večkratnik (koeficienti so najmanjši).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#natrij-voda
besedilo: »$$\mathrm{2\,Na + 2\,H_2O \rightarrow 2\,NaOH + H_2}$$« -/
theorem natrij_voda : Urejena [(2, atom .Na), (2, H2O)] [(2, hidroksid .Na), (1, H2)] ∧
    ∀ a b c d : ℤ, Urejena [(a, atom .Na), (b, H2O)] [(c, hidroksid .Na), (d, H2)] ↔ a = 2 * d ∧ b = 2 * d ∧ c = 2 * d := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Na
    have h2 := h .H
    have h3 := h .O
    simp [skupaj, atom, H2O, hidroksid, H2] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, atom, H2O, hidroksid, H2]
    ring

/-- Litij in kisik: 4 Li + O₂ → 2 Li₂O je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#litij-kisik
besedilo: »$$\mathrm{4\,Li + O_2 \rightarrow 2\,Li_2O}$$« -/
theorem litij_kisik : Urejena [(4, atom .Li), (1, O2)] [(2, Li2O)] := by
  intro e; cases e <;> rfl

/-- Vrelišča F₂, Cl₂, Br₂, I₂ v °C. -/
def vrelisce : Fin 4 → ℤ := ![-188, -34, 59, 184]

/-- Vrelišča iz preglednice po skupini navzdol strogo naraščajo.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#vrelisca
besedilo: »in vrelišče raste:« -/
theorem vrelisca : StrictMono vrelisce := by
  rw [Fin.strictMono_iff_lt_succ]; decide

/-- Natrij in klor: 2 Na + Cl₂ → 2 NaCl je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#natrij-klor
besedilo: »$$\mathrm{2\,Na + Cl_2 \rightarrow 2\,NaCl}$$« -/
theorem natrij_klor : Urejena [(2, atom .Na), (1, dvo .Cl)] [(2, sp .Na .Cl)] := by
  intro e; cases e <;> rfl

/-- Halogeni po skupini od zgoraj navzdol. -/
inductive Halogen | F | Cl | Br | I
  deriving DecidableEq

/-- Mesto v skupini (0 je na vrhu). -/
def mesto : Halogen → ℕ | .F => 0 | .Cl => 1 | .Br => 2 | .I => 3

/-- Simbol halogena kot element. -/
def el : Halogen → El | .F => .F | .Cl => .Cl | .Br => .Br | .I => .I

/-- Pravilo: halogen `x` izpodrine halogen `y` iz soli, kadar je v skupini višje. -/
def izpodrine (x y : Halogen) : Prop := mesto x < mesto y

instance (x y : Halogen) : Decidable (izpodrine x y) := inferInstanceAs (Decidable (_ < _))

/-- Preglednica, klor: po pravilu izpodrine brom in jod.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#tabela-klor
besedilo: »| $\mathrm{Cl_2}$ | – | nastane $\mathrm{Br_2}$ | nastane $\mathrm{I_2}$ |« -/
theorem tabela_klor : izpodrine .Cl .Br ∧ izpodrine .Cl .I ∧ ¬ izpodrine .Cl .Cl := by decide

/-- Preglednica, brom: ne izpodrine klora, izpodrine jod.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#tabela-brom
besedilo: »| $\mathrm{Br_2}$ | ni reakcije | – | nastane $\mathrm{I_2}$ |« -/
theorem tabela_brom : ¬ izpodrine .Br .Cl ∧ izpodrine .Br .I ∧ ¬ izpodrine .Br .Br := by decide

/-- Preglednica, jod: ne izpodrine ne klora ne broma.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#tabela-jod
besedilo: »| $\mathrm{I_2}$ | ni reakcije | ni reakcije | – |« -/
theorem tabela_jod : ¬ izpodrine .I .Cl ∧ ¬ izpodrine .I .Br ∧ ¬ izpodrine .I .I := by decide

/-- Klor in kalijev bromid: enačba je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#klor-bromid
besedilo: »$$\mathrm{Cl_2 + 2\,KBr \rightarrow 2\,KCl + Br_2}$$« -/
theorem klor_bromid : Urejena [(1, dvo .Cl), (2, sp .K .Br)] [(2, sp .K .Cl), (1, dvo .Br)] := by
  intro e; cases e <;> rfl

/-- Ionska oblika: Cl₂ + 2 Br⁻ → 2 Cl⁻ + Br₂; atomi in naboj (−2) se ujemajo, s koeficienti 1 pa ne.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#klor-bromid-ionsko
besedilo: »$$\mathrm{Cl_2 + 2\,Br^- \rightarrow 2\,Cl^- + Br_2}$$« -/
theorem klor_bromid_ionsko : Urejena [(1, dvo .Cl), (2, ion .Br)] [(2, ion .Cl), (1, dvo .Br)] ∧
    ¬ Urejena [(1, dvo .Cl), (1, ion .Br)] [(1, ion .Cl), (1, dvo .Br)] := by
  refine ⟨by intro e; cases e <;> rfl, fun h => absurd (h .Cl) (by decide)⟩

/-- H₂ + X₂ → 2 HX je urejena za vsak halogen X.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#vodikov-halogenid
besedilo: »$$\mathrm{H_2 + X_2 \rightarrow 2\,HX}$$« -/
theorem vodikov_halogenid (x : Halogen) : Urejena [(1, H2), (1, dvo (el x))] [(2, sp .H (el x))] := by
  intro e; cases x <;> cases e <;> rfl

/-- Vodik s klorom: H₂ + Cl₂ → 2 HCl je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#vodik-klor
besedilo: »$\mathrm{H_2 + Cl_2 \rightarrow 2\,HCl}$« -/
theorem vodik_klor : Urejena [(1, H2), (1, dvo .Cl)] [(2, sp .H .Cl)] := vodikov_halogenid .Cl

/-- HCl in voda: HCl + H₂O → H₃O⁺ + Cl⁻ je urejena (atomi in naboj).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#klorovodik-voda
besedilo: »$$\mathrm{HCl + H_2O \rightarrow H_3O^+ + Cl^-}$$« -/
theorem klorovodik_voda : Urejena [(1, sp .H .Cl), (1, H2O)] [(1, H3O), (1, ion .Cl)] := by
  intro e; cases e <;> rfl

/-- HF in voda: HF + H₂O ⇌ H₃O⁺ + F⁻ je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#fluorovodik-voda
besedilo: »$$\mathrm{HF + H_2O \rightleftharpoons H_3O^+ + F^-}$$« -/
theorem fluorovodik_voda : Urejena [(1, sp .H .F), (1, H2O)] [(1, H3O), (1, ion .F)] := by
  intro e; cases e <;> rfl

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: Cl₂ + 2 KI → 2 KCl + I₂ je urejena in klor je po pravilu nad jodom.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer1-enacba
besedilo: »Enačba: $\mathrm{Cl_2 + 2\,KI \rightarrow 2\,KCl + I_2}$« -/
theorem primer1_enacba : izpodrine .Cl .I ∧ Urejena [(1, dvo .Cl), (2, sp .K .I)] [(2, sp .K .Cl), (1, dvo .I)] := by
  refine ⟨by decide, ?_⟩
  intro e; cases e <;> rfl

/-- Primer 1, odgovor: po pravilu klor izpodrine jod (epruveta A), brom pa klora ne (epruveta B).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer1-odgovor
besedilo: »reakcija poteče le v epruveti A« -/
theorem primer1_odgovor : izpodrine .Cl .I ∧ ¬ izpodrine .Br .Cl := by decide

/-- pOH. -/
noncomputable def pOH (oh : ℝ) : ℝ := -Real.logb 10 oh
/-- pH pri 25 °C. -/
noncomputable def pH (oh : ℝ) : ℝ := 14 - pOH oh

/-- Logaritem cele potence števila 10.
pomozno -/
theorem logb_pot (n : ℤ) : Real.logb 10 ((10 : ℝ) ^ n) = n := by
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pOH cele potence.
pomozno -/
theorem pOH_pot (n : ℤ) : pOH ((10 : ℝ) ^ n) = -n := by rw [pOH, logb_pot]

/-- Primer 2, obrazec: iz `m`, `M`, `V` je pH = 14 + log₁₀(m / (M V)); enačba 2 Na + 2 H₂O → 2 NaOH + H₂ je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-obrazec
besedilo: »$\mathrm{2\,Na + 2\,H_2O \rightarrow 2\,NaOH + H_2}$; $n = \dfrac{m}{M}$, $c = \dfrac{n}{V}$, $\mathrm{pOH} = -\log[\mathrm{OH^-}]$, $\mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem primer2_obrazec (n m M c V p ph : ℝ) (hn : n = m / M) (hc : c = n / V) (hp : p = -Real.logb 10 c) (h : ph = 14 - p) :
    Urejena [(2, atom .Na), (2, H2O)] [(2, hidroksid .Na), (1, H2)] ∧ ph = 14 + Real.logb 10 (m / (M * V)) := by
  refine ⟨natrij_voda.1, ?_⟩
  rw [h, hp, hc, hn, div_div]; ring

example := primer2_obrazec 1 23 23 1 1 (-Real.logb 10 1) (14 - -Real.logb 10 1) (by norm_num) (by norm_num) rfl rfl

/-- Primer 2, korak 1: 0,23 g natrija je 0,01 mol.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-mnozina
besedilo: »Množina natrija: $n = \dfrac{0{,}23\,\text{g}}{23\,\text{g/mol}} = 0{,}01\,\text{mol}$.« -/
theorem primer2_mnozina (n : ℝ) (h : n * 23 = 0.23) : n = 0.23 / 23 ∧ n = 0.01 := by constructor <;> linarith

example := primer2_mnozina 0.01 (by norm_num)

/-- Primer 2, korak 2: iz ohranitve atomov je enot NaOH toliko kot atomov Na (`k` ponovitev), torej 0,01 mol iz 0,01 mol.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-razmerje
besedilo: »Iz enačbe: iz vsakega atoma Na nastane ena enota $\mathrm{NaOH}$, torej $0{,}01\,\text{mol}$ $\mathrm{NaOH}$.« -/
theorem primer2_razmerje (a b c d : ℤ) (nNa nNaOH ξ : ℝ) (h : Urejena [(a, atom .Na), (b, H2O)] [(c, hidroksid .Na), (d, H2)])
    (h1 : nNa = a * ξ) (h2 : nNaOH = c * ξ) (h3 : nNa = 0.01) : c = a ∧ nNaOH = 0.01 := by
  obtain ⟨ha, -, hc⟩ := (natrij_voda.2 a b c d).1 h
  have : c = a := by omega
  exact ⟨this, by rw [h2, this, ← h1, h3]⟩

example := primer2_razmerje 2 2 2 1 0.01 0.01 0.005 natrij_voda.1 (by norm_num) (by norm_num) rfl

/-- Primer 2, korak 3: 0,01 mol v 100 mL = 0,1 L je 0,1 mol/L.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-koncentracija
besedilo: »$\mathrm{NaOH}$ je močna baza: $[\mathrm{OH^-}] = \dfrac{0{,}01\,\text{mol}}{0{,}1\,\text{L}} = 0{,}1\,\text{mol/L}$.« -/
theorem primer2_koncentracija (c : ℝ) (h : c * (100 / 1000) = 0.01) : c = 0.01 / 0.1 ∧ c = 0.1 := by
  constructor <;> linarith

example := primer2_koncentracija 0.1 (by norm_num)

/-- Primer 2, korak 4: pOH = −log 0,1 = 1 in pH = 14 − 1 = 13.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-ph
besedilo: »$\mathrm{pOH} = -\log 0{,}1 = 1$, nato $\mathrm{pH} = 14 - 1 = 13$.« -/
theorem primer2_ph : pOH 0.1 = 1 ∧ pH 0.1 = 14 - 1 ∧ (14 - 1 : ℝ) = 13 := by
  have h : pOH 0.1 = 1 := by
    rw [show (0.1 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pOH_pot]; norm_num
  exact ⟨h, by rw [pH, h], by norm_num⟩

/-- Primer 2, odgovor: 0,23 g natrija v 0,1 L vode da pH 13, kar je nad 7 (bazično).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer2-odgovor
besedilo: »raztopina ima pH $13$« -/
theorem primer2_odgovor (n oh : ℝ) (h : n * 23 = 0.23) (ho : oh * (100 / 1000) = n) : pH oh = 13 ∧ 7 < pH oh := by
  have h1 : oh = 0.1 := by linarith
  have h2 : pH oh = 13 := by rw [h1, primer2_ph.2.1, primer2_ph.2.2]
  exact ⟨h2, by rw [h2]; norm_num⟩

example := primer2_odgovor 0.01 0.1 (by norm_num) (by norm_num)

/-- Primer 3, obrazec: enačba je urejena; iz `n = m / M` sledi `m = n M`.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer3-obrazec
besedilo: »$\mathrm{Cl_2 + 2\,KI \rightarrow 2\,KCl + I_2}$; $n = \dfrac{m}{M}$, nato $m = n \cdot M$« -/
theorem primer3_obrazec (n m M : ℝ) (hM : 0 < M) :
    Urejena [(1, dvo .Cl), (2, sp .K .I)] [(2, sp .K .Cl), (1, dvo .I)] ∧ (n = m / M ↔ m = n * M) := by
  refine ⟨primer1_enacba.2, ?_⟩
  rw [eq_div_iff hM.ne', eq_comm]

example := primer3_obrazec 2 332 166 (by norm_num)

/-- Primer 3, korak 1: 0,130/166 je približno 7,831·10⁻⁴.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer3-mnozina
besedilo: »Množina jodida: $n = \dfrac{0{,}130\,\text{g}}{166\,\text{g/mol}} \approx 7{,}831 \cdot 10^{-4}\,\text{mol}$.« -/
theorem primer3_mnozina (n : ℝ) (h : n * 166 = 130 / 1000) :
    n = 0.130 / 166 ∧ |n - 7.831 * 10 ^ (-4 : ℤ)| ≤ 0.0005 * 10 ^ (-4 : ℤ) := by
  have h1 : n = 0.130 / 166 := by rw [eq_div_iff (by norm_num), h]; norm_num
  refine ⟨h1, ?_⟩
  rw [h1, abs_le]; constructor <;> norm_num

example := primer3_mnozina (0.130 / 166) (by norm_num)

/-- Primer 3, korak 2: molekula I₂ ima dva atoma joda, zato iz `n` mol KI nastane `n/2` mol I₂, približno 3,916·10⁻⁴.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer3-jod
besedilo: »Iz dveh enot KI nastane ena molekula $\mathrm{I_2}$, ker ima molekula dva atoma joda: $n(\mathrm{I_2}) \approx 3{,}916 \cdot 10^{-4}\,\text{mol}$.« -/
theorem primer3_jod (n k : ℝ) (h : n * 166 = 130 / 1000) (hI : n * (sp .K .I .I : ℝ) = k * (dvo .I .I : ℝ)) :
    dvo .I .I = 2 ∧ n = 2 * k ∧ |k - 3.916 * 10 ^ (-4 : ℤ)| ≤ 0.0005 * 10 ^ (-4 : ℤ) := by
  have e1 : sp .K .I .I = 1 := rfl
  have e2 : dvo .I .I = 2 := rfl
  rw [e1, e2] at hI
  push_cast at hI
  have h2 : n = 2 * k := by linarith
  refine ⟨rfl, h2, ?_⟩
  have h3 : k = 0.130 / 332 := by rw [eq_div_iff (by norm_num)]; rw [h2] at h; norm_num at h ⊢; linarith
  rw [h3, abs_le]; constructor <;> norm_num

example := primer3_jod (0.130 / 166) (0.130 / 332) (by norm_num)
  (by rw [show sp .K .I .I = 1 from rfl, show dvo .I .I = 2 from rfl]; norm_num)

/-- Primer 3, korak 3: masa joda je približno 0,0994 g (tudi brez vmesnega zaokroževanja).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer3-masa
besedilo: »Masa joda: $m = 3{,}916 \cdot 10^{-4} \cdot 253{,}8 \approx 0{,}0994\,\text{g}$.« -/
theorem primer3_masa : |(3.916 * 10 ^ (-4 : ℤ) * 253.8 : ℝ) - 0.0994| ≤ 0.00005 ∧
    |(0.130 / 166 / 2 * 253.8 : ℝ) - 0.0994| ≤ 0.00005 := by
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 3, odgovor: 130 mg KI da približno 99 mg I₂; masa joda v KI (0,130 g · 126,9/166) je ista masa.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer3-odgovor
besedilo: »nastane približno $99\,\text{mg}$ joda. Toliko joda je bilo v tableti kot jodid« -/
theorem primer3_odgovor : |(1000 * (0.130 / 166 / 2 * 253.8) : ℝ) - 99| ≤ 0.5 ∧
    (0.130 / 166 / 2 * 253.8 : ℝ) = 0.130 * ((253.8 / 2) / 166) := by
  refine ⟨?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

/-- Primer 4, obrazec: enačba je urejena, `m = n M`.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer4-obrazec
besedilo: »$\mathrm{2\,Na + Cl_2 \rightarrow 2\,NaCl}$; $n = \dfrac{m}{M}$, $m = n \cdot M$« -/
theorem primer4_obrazec (n m M : ℝ) (hM : 0 < M) (h : n = m / M) :
    Urejena [(2, atom .Na), (1, dvo .Cl)] [(2, sp .Na .Cl)] ∧ m = n * M := by
  refine ⟨natrij_klor, by rw [h]; field_simp⟩

example := primer4_obrazec 2 116.88 58.44 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: 9/58,44 je približno 0,154.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer4-mnozina
besedilo: »$n = \dfrac{9\,\text{g}}{58{,}44\,\text{g/mol}} \approx 0{,}154\,\text{mol}$ $\mathrm{NaCl}$.« -/
theorem primer4_mnozina (n : ℝ) (h : n * 58.44 = 9) : n = 9 / 58.44 ∧ |n - 0.154| ≤ 0.0005 := by
  have h1 : n = 9 / 58.44 := by rw [eq_div_iff (by norm_num), h]
  refine ⟨h1, ?_⟩
  rw [h1, abs_le]; constructor <;> norm_num

example := primer4_mnozina (9 / 58.44) (by norm_num)

/-- Primer 4, korak 2: v vsaki urejeni enačbi `a Na + b Cl₂ → c NaCl` je `a = c`; pri obsegu reakcije `ξ` je zato
natrija prav toliko kot soli (0,154 mol).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer4-razmerje
besedilo: »Po enačbi iz $2$ mol Na nastaneta $2$ mol NaCl, torej je natrija prav toliko, $0{,}154\,\text{mol}$.« -/
theorem primer4_razmerje (a b c : ℤ) (nNa nNaCl ξ : ℝ) (h : Urejena [(a, atom .Na), (b, dvo .Cl)] [(c, sp .Na .Cl)])
    (h1 : nNa = a * ξ) (h2 : nNaCl = c * ξ) (h3 : |nNaCl - 0.154| ≤ 0.0005) :
    a = c ∧ Urejena [(2, atom .Na), (1, dvo .Cl)] [(2, sp .Na .Cl)] ∧ nNa = nNaCl ∧ |nNa - 0.154| ≤ 0.0005 := by
  have := h .Na
  simp [skupaj, atom, dvo, sp] at this
  have k : nNa = nNaCl := by rw [h1, h2, this]
  exact ⟨this, natrij_klor, k, by rw [k]; exact h3⟩

example := primer4_razmerje 2 1 2 0.154 0.154 0.077 natrij_klor (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: masa natrija je približno 3,54 g (tudi z nezaokroženo množino).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#primer4-masa
besedilo: »$m = 0{,}154\,\text{mol} \cdot 22{,}99\,\text{g/mol} \approx 3{,}54\,\text{g}$.« -/
theorem primer4_masa : |(0.154 * 22.99 : ℝ) - 3.54| ≤ 0.005 ∧ |(9 / 58.44 * 22.99 : ℝ) - 3.54| ≤ 0.005 := by
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

/-! ## Pogoste napake in povzetek -/

/-- Jod po pravilu iz bromida ne izpodrine broma; izpodrivanje je mogoče natanko, kadar je dodani halogen višje.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#napaka-vsak-halogen
besedilo: »Izpodrivanje poteče le, če je dodani halogen višje v skupini. Jod iz kalijevega bromida ne izpodrine ničesar.« -/
theorem napaka_vsak_halogen : ¬ izpodrine .I .Br ∧ (∀ x y, izpodrine x y ↔ mesto x < mesto y) ∧ ∀ y, ¬ izpodrine .I y :=
  ⟨by decide, fun _ _ => Iff.rfl, fun y => by cases y <;> decide⟩

/-- Cl₂ + KBr → KCl + Br₂ ni urejena; Cl₂ da dva atoma, zato sta potrebni dve enoti KBr; s koeficientoma 2 je urejena.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#napaka-pozabljen-koeficient
besedilo: »Zapis $\mathrm{Cl_2 + KBr \rightarrow KCl + Br_2}$ ni urejen: molekula $\mathrm{Cl_2}$ ima dva atoma in potrebuje dva bromidna iona. Prav je $\mathrm{Cl_2 + 2\,KBr \rightarrow 2\,KCl + Br_2}$.« -/
theorem napaka_pozabljen_koeficient : ¬ Urejena [(1, dvo .Cl), (1, sp .K .Br)] [(1, sp .K .Cl), (1, dvo .Br)] ∧
    dvo .Cl .Cl = 2 ∧ Urejena [(1, dvo .Cl), (2, sp .K .Br)] [(2, sp .K .Cl), (1, dvo .Br)] :=
  ⟨fun h => absurd (h .Cl) (by decide), rfl, klor_bromid⟩

/-- Alkalijska kovina M in voda: 2 M + 2 H₂O → 2 MOH + H₂ je urejena za Li, Na in K.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#povzetek-voda
besedilo: »$\mathrm{2\,M + 2\,H_2O \rightarrow 2\,MOH + H_2}$« -/
theorem povzetek_voda (x : El) (hx : x ∈ [El.Li, .Na, .K]) :
    Urejena [(2, atom x), (2, H2O)] [(2, hidroksid x), (1, H2)] := by
  intro e
  cases x <;> simp at hx <;> cases e <;> rfl

example := povzetek_voda El.K (by simp)

/-- Splošno izpodrivanje: X₂ + 2 KY → 2 KX + Y₂ je urejena za vsaka halogena, npr. Cl₂ + 2 KBr → 2 KCl + Br₂; klor je nad bromom.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#povzetek-izpodrivanje
besedilo: »$\mathrm{Cl_2 + 2\,KBr \rightarrow 2\,KCl + Br_2}$« -/
theorem povzetek_izpodrivanje : (∀ x y : Halogen, Urejena [(1, dvo (el x)), (2, sp .K (el y))] [(2, sp .K (el x)), (1, dvo (el y))]) ∧
    izpodrine .Cl .Br := by
  refine ⟨fun x y e => ?_, by decide⟩
  cases x <;> cases y <;> cases e <;> rfl

/-! ## Preveri se -/

/-- pOH = 2 pri [OH⁻] = 0,01, pH je 14 − 2 = 12.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-kalij-poh
besedilo: »$2$ je vrednost pOH, ne pH; pH je $14 - 2 = 12$.« -/
theorem kviz_kalij_poh : pOH 0.01 = 2 ∧ pH 0.01 = 14 - 2 ∧ (14 - 2 : ℝ) = 12 := by
  have h : pOH 0.01 = 2 := by
    rw [show (0.01 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, pOH_pot]; norm_num
  exact ⟨h, by rw [pH, h], by norm_num⟩

/-- Z dvema OH⁻ na atom bi bilo [OH⁻] = 0,02 in pH približno 12,3; iz enega atoma K nastane en KOH.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-kalij-dva
besedilo: »Tako dobiš, če vzameš dva iona $\mathrm{OH^-}$ na atom kalija. Iz enega atoma K nastane en $\mathrm{KOH}$.« -/
theorem kviz_kalij_dva : |pH (2 * 0.01) - 12.3| ≤ 0.05 ∧
    ∀ a b c d : ℤ, Urejena [(a, atom .K), (b, H2O)] [(c, hidroksid .K), (d, H2)] → c = a := by
  constructor
  · have h1 : Real.logb 10 (2 * 0.01) = Real.logb 10 2 - 2 := by
      rw [show (2 * 0.01 : ℝ) = 2 * 10 ^ (-2 : ℤ) by norm_num, Real.logb_mul (by norm_num) (by positivity), logb_pot]
      push_cast; ring
    have l1 := (Real.logb_lt_logb_iff (by norm_num : (1 : ℝ) < 10) (by positivity) (by positivity)).2
      (show (10 : ℝ) ^ (3 : ℤ) < 2 ^ 10 by norm_num)
    have l2 := (Real.logb_lt_logb_iff (by norm_num : (1 : ℝ) < 10) (by positivity) (by positivity)).2
      (show (2 : ℝ) ^ 13 < 10 ^ (4 : ℤ) by norm_num)
    rw [logb_pot, Real.logb_pow] at l1 l2
    push_cast at l1 l2
    rw [pH, pOH, h1, abs_le]; constructor <;> linarith
  · intro a b c d h
    have := h .K
    simp [skupaj, atom, H2O, hidroksid, H2] at this
    exact this.symm

example := kviz_kalij_dva.2 2 2 2 1 (povzetek_voda El.K (by simp))

/-- 0,39 g kalija v 1,0 L vode: 0,01 mol, [OH⁻] = 0,01 mol/L, pOH 2, pH 12.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-kalij
besedilo: »$n = 0{,}01\,\text{mol}$ K, nastane $0{,}01\,\text{mol}$ KOH, $[\mathrm{OH^-}] = 0{,}01\,\text{mol/L}$, $\mathrm{pOH} = 2$, $\mathrm{pH} = 12$.« -/
theorem kviz_kalij (n nOH oh : ℝ) (h : n * 39 = 0.39) (h1 : nOH = n) (h2 : oh * 1.0 = nOH) :
    n = 0.01 ∧ nOH = 0.01 ∧ oh = 0.01 ∧ pOH oh = 2 ∧ pH oh = 12 := by
  have a : n = 0.01 := by linarith
  have b : oh = 0.01 := by linarith
  refine ⟨a, h1.trans a, b, by rw [b, kviz_kalij_poh.1], by rw [b, kviz_kalij_poh.2.1, kviz_kalij_poh.2.2]⟩

example := kviz_kalij 0.01 0.01 0.01 (by norm_num) rfl (by norm_num)

/-- Br₂ + 2 NaI → 2 NaBr + I₂: na obeh straneh dva atoma broma, dva joda, dva natrija.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-brom-enacba
besedilo: »Enačba je pravilna in urejena: dva atoma broma, dva atoma joda, dva natrija.« -/
theorem kviz_brom_enacba : let L := [((1 : ℤ), dvo .Br), (2, sp .Na .I)]; let D := [((2 : ℤ), sp .Na .Br), (1, dvo .I)]
    Urejena L D ∧ (skupaj L .Br = 2 ∧ skupaj L .I = 2 ∧ skupaj L .Na = 2) ∧ skupaj D .Br = 2 ∧ skupaj D .I = 2 ∧
      skupaj D .Na = 2 := by
  refine ⟨?_, ⟨rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
  intro e; cases e <;> rfl

/-- 0,448 L dobimo brez razmerja 2 : 1; iz 2 mol natrija nastane 1 mol vodika.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-vodik-razmerje
besedilo: »Pozabil si na razmerje koeficientov: iz $2\,\text{mol}$ natrija nastane le $1\,\text{mol}$ vodika.« -/
theorem kviz_vodik_razmerje : (0.46 / 23 * 22.4 : ℝ) = 0.448 ∧
    ∀ a b c d : ℤ, Urejena [(a, atom .Na), (b, H2O)] [(c, hidroksid .Na), (d, H2)] → a = 2 * d :=
  ⟨by norm_num, fun a b c d h => ((natrij_voda.2 a b c d).1 h).1⟩

example := kviz_vodik_razmerje.2 2 2 2 1 natrij_voda.1

/-- 0,02 je množina natrija v molih (0,46 g), prostornina vodika pa 0,224 L.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-vodik-mnozina
besedilo: »To je množina natrija v molih. Prek razmerja koeficientov izračunaj množino vodika in nato prostornino.« -/
theorem kviz_vodik_mnozina (n : ℝ) (h : n * 23 = 0.46) : n = 0.02 ∧ n / 2 * 22.4 ≠ 0.02 := by
  have : n = 0.02 := by linarith
  subst this; norm_num

example := kviz_vodik_mnozina 0.02 (by norm_num)

/-- 0,46 g Na je 0,020 mol, vodika je polovica, 0,010 mol, torej 0,224 L.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-vodik
besedilo: »$n(\mathrm{Na}) = \dfrac{0{,}46\,\text{g}}{23\,\text{g/mol}} = 0{,}020\,\text{mol}$, $n(\mathrm{H_2}) = \dfrac{0{,}020}{2}\,\text{mol} = 0{,}010\,\text{mol}$, $V = 0{,}010\,\text{mol} \cdot 22{,}4\,\text{L/mol} = 0{,}224\,\text{L}$.« -/
theorem kviz_vodik (n k V : ℝ) (h : n * 23 = 0.46) (hk : n = 2 * k) (hV : k = V / 22.4) :
    n = 0.46 / 23 ∧ n = 0.020 ∧ k = 0.020 / 2 ∧ k = 0.010 ∧ V = 0.010 * 22.4 ∧ V = 0.224 := by
  have a : n = 0.020 := by linarith
  have b : k = 0.010 := by linarith
  have c : V = 0.224 := by rw [b] at hV; norm_num at hV ⊢; linarith
  subst a; subst b; subst c; norm_num

example := kviz_vodik 0.02 0.01 0.224 (by norm_num) (by norm_num) (by norm_num)

/-- Delež klora 35,5/58,5 je na desetinko 60,7 %; natrij je lažji (23 < 35,5).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-delez-klora
besedilo: »To je masni delež klora. Natrij je lažji del soli.« -/
theorem kviz_delez_klora : |(100 * (35.5 / (23 + 35.5)) : ℝ) - 60.7| ≤ 0.05 ∧ (23 : ℝ) < 35.5 := by
  refine ⟨?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

/-- 23/35,5 je na desetinko 64,8 %; deliti je treba z maso cele spojine.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-delez-napacen
besedilo: »Maso natrija si delil z maso klora. Deliti moraš z molsko maso cele spojine.« -/
theorem kviz_delez_napacen : |(100 * (23 / 35.5) : ℝ) - 64.8| ≤ 0.05 ∧ (23 / 35.5 : ℝ) ≠ 23 / (23 + 35.5) := by
  refine ⟨?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

/-- Molska masa NaCl 58,5; delež natrija 23/58,5 je na tri decimalke 0,393 oziroma 39,3 %.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-delez
besedilo: »$M(\mathrm{NaCl}) = 23 + 35{,}5 = 58{,}5\,\text{g/mol}$, $w(\mathrm{Na}) = \dfrac{23}{58{,}5} \approx 0{,}393 = 39{,}3\,\%$.« -/
theorem kviz_delez (M w : ℝ) (hM : M = 23 + 35.5) (hw : w = 23 / M) :
    M = 58.5 ∧ w = 23 / 58.5 ∧ |w - 0.393| ≤ 0.0005 ∧ |100 * w - 39.3| ≤ 0.05 := by
  have h1 : M = 58.5 := by rw [hM]; norm_num
  have h2 : w = 23 / 58.5 := by rw [hw, h1]
  refine ⟨h1, h2, ?_, ?_⟩ <;> rw [h2, abs_le] <;> constructor <;> norm_num

example := kviz_delez 58.5 (23 / 58.5) (by norm_num) rfl

/-- Natrij se tali pri 97,8 °C, železo pri 1538 °C: nižje.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-talisce
besedilo: »se tali že pri $97{,}8\,^\circ\mathrm{C}$, železo pa pri $1538\,^\circ\mathrm{C}$.« -/
theorem kviz_talisce : talisce 1 = 97.8 ∧ talisce 3 = 1538 ∧ talisce 1 < talisce 3 := by norm_num [talisce]

/-- Na (0,97) je redkejši od vode in plava, Cu (8,96) je gostejši in potone (potopljeni del bi moral biti večji od telesa).
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-gostota
besedilo: »Gostota natrija je $0{,}97\,\mathrm{g/cm^3}$, manjša od gostote vode, zato plava. Baker z gostoto $8{,}96\,\mathrm{g/cm^3}$ potone.« -/
theorem kviz_gostota (V x y : ℝ) (hV : 0 < V) (hx : 1.00 * x = gostota 1 * V) (hy : 1.00 * y = gostota 4 * V) :
    gostota 1 = 0.97 ∧ gostota 4 = 8.96 ∧ x < V ∧ V < y := by
  have h1 : gostota 1 = 0.97 := rfl
  have h2 : gostota 4 = 8.96 := rfl
  rw [h1] at hx; rw [h2] at hy
  exact ⟨h1, h2, by linarith, by linarith⟩

example := kviz_gostota 1 0.97 8.96 (by norm_num) (by rw [show gostota 1 = 0.97 from rfl]; norm_num)
  (by rw [show gostota 4 = 8.96 from rfl]; norm_num)

/-- H₂ + Cl₂ → HCl ni urejena: levo sta po 2 atoma H in Cl; z 2 HCl je.
trditev: KEM-SS-2/alkalijske-kovine-in-halogeni#kviz-hcl
besedilo: »Enačba ni urejena: na levi sta po dva atoma H in Cl. Prav je $\mathrm{H_2 + Cl_2 \rightarrow 2\,HCl}$.« -/
theorem kviz_hcl : ¬ Urejena [(1, H2), (1, dvo .Cl)] [(1, sp .H .Cl)] ∧ skupaj [(1, H2), (1, dvo .Cl)] .H = 2 ∧
    skupaj [(1, H2), (1, dvo .Cl)] .Cl = 2 ∧ Urejena [(1, H2), (1, dvo .Cl)] [(2, sp .H .Cl)] :=
  ⟨fun h => absurd (h .H) (by decide), rfl, rfl, vodik_klor⟩

end Evklid.Lekcije.KEM_SS_2.AlkalijskeKovineInHalogeni
