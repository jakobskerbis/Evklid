/-
vir: content/lessons/KEM-SS-3/halogenoalkani-in-alkoholi.md
sha256: 9eab4ee3f688b6d86e08ab0d51cb9cb73e26d356d3cb8fa41ff201c3693a3ed0
Model: delec je preslikava elementov v število atomov skupaj z nabojem `q` (`R` alkilna skupina, `X` halogen); enačba je urejena, če ohranja atome in naboj. Molske mase so iz zaokroženih
relativnih atomskih mas (H 1, C 12, O 16, Cl 35,5, Br 80, F 19), s katerimi dobimo natanko molske mase lekcije. Množinska razmerja so razmerja koeficientov urejene enačbe; pri gorenju
etanola je dokazano, da so (do skupnega faktorja) edina možna. Mase v g, množine v mol, prostornine v L, enote so izpuščene. Vrelišča in energije vezi so podatki lekcije; za
reaktivnost je predpostavka, da z energijo vezi strogo pada. Ogljik ima štiri vezi.
Ni v Leanu: da reakcije potečejo in pri katerih pogojih (substitucija ali eliminacija, temperatura), medmolekulske sile, topnost in barve, razlaga vrelišč, strupenost, poimenovanje,
oksidacijski produkti, vrenje kot biološki proces, vesoljski in vsakdanji podatki, risbe, simulacija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.HalogenoalkaniInAlkoholi

/-- Elementi in naboj q. -/
inductive El | H | C | O | N | Cl | Br | F | K | R | X | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Delec := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Metan. -/
def CH4 : Delec | .C => 1 | .H => 4 | _ => 0
/-- Klorometan. -/
def CH3Cl : Delec | .C => 1 | .H => 3 | .Cl => 1 | _ => 0
/-- Metanol. -/
def CH3OH : Delec | .C => 1 | .H => 4 | .O => 1 | _ => 0
/-- Etanol C₂H₅OH. -/
def EtOH : Delec | .C => 2 | .H => 6 | .O => 1 | _ => 0
/-- Kloroetan. -/
def EtCl : Delec | .C => 2 | .H => 5 | .Cl => 1 | _ => 0
/-- Bromoetan. -/
def EtBr : Delec | .C => 2 | .H => 5 | .Br => 1 | _ => 0
/-- Hidroksidni ion. -/
def OHm : Delec | .O => 1 | .H => 1 | .q => -1 | _ => 0
/-- Bromidni ion. -/
def Brm : Delec | .Br => 1 | .q => -1 | _ => 0
/-- Kloridni ion. -/
def Clm : Delec | .Cl => 1 | .q => -1 | _ => 0
/-- 2-bromopropan C₃H₇Br. -/
def PrBr : Delec | .C => 3 | .H => 7 | .Br => 1 | _ => 0
/-- Propan-2-ol C₃H₇OH. -/
def PrOH : Delec | .C => 3 | .H => 8 | .O => 1 | _ => 0
/-- Propen. -/
def Propen : Delec | .C => 3 | .H => 6 | _ => 0
/-- Kalijev hidroksid. -/
def KOH : Delec | .K => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalijev bromid. -/
def KBr : Delec | .K => 1 | .Br => 1 | _ => 0
/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Amoniak. -/
def NH3 : Delec | .N => 1 | .H => 3 | _ => 0
/-- Etanamin. -/
def EtNH2 : Delec | .C => 2 | .H => 7 | .N => 1 | _ => 0
/-- Propanamin. -/
def PrNH2 : Delec | .C => 3 | .H => 9 | .N => 1 | _ => 0
/-- Vodikov bromid. -/
def HBr : Delec | .H => 1 | .Br => 1 | _ => 0
/-- Amonijev bromid. -/
def NH4Br : Delec | .N => 1 | .H => 4 | .Br => 1 | _ => 0
/-- Dietil eter (C₂H₅)₂O. -/
def Eter : Delec | .C => 4 | .H => 10 | .O => 1 | _ => 0
/-- Butan-1-ol C₄H₉OH. -/
def BuOH : Delec | .C => 4 | .H => 10 | .O => 1 | _ => 0
/-- Glukoza. -/
def Glukoza : Delec | .C => 6 | .H => 12 | .O => 6 | _ => 0
/-- Ogljikov dioksid. -/
def CO2 : Delec | .C => 1 | .O => 2 | _ => 0
/-- Ogljikov oksid. -/
def CO : Delec | .C => 1 | .O => 1 | _ => 0
/-- Vodik. -/
def H2 : Delec | .H => 2 | _ => 0
/-- Kisik. -/
def O2 : Delec | .O => 2 | _ => 0
/-- Halogenoalkan R–X. -/
def RX : Delec | .R => 1 | .X => 1 | _ => 0
/-- Alkohol R–OH. -/
def ROH : Delec | .R => 1 | .O => 1 | .H => 1 | _ => 0
/-- Halogenidni ion. -/
def Xm : Delec | .X => 1 | .q => -1 | _ => 0
/-- Freon CCl₂F₂. -/
def Freon : Delec | .C => 1 | .Cl => 2 | .F => 2 | _ => 0

/-- Relativne atomske mase iz lekcije. -/
def Ar : El → ℚ | .H => 1 | .C => 12 | .O => 16 | .Cl => 35.5 | .Br => 80 | .F => 19 | _ => 0

/-- Molska masa (g/mol). -/
def M (f : Delec) : ℚ := Ar .H * f .H + Ar .C * f .C + Ar .O * f .O + Ar .Cl * f .Cl + Ar .Br * f .Br + Ar .F * f .F


/-- Izračun molske mase.
pomozno -/
theorem mase : M CH4 = 16 ∧ M CH3Cl = 50.5 ∧ M CH3OH = 32 ∧ M EtOH = 46 ∧ M EtCl = 64.5 ∧ M PrBr = 123 ∧ M PrOH = 60 ∧ M O2 = 32 ∧ M Glukoza = 180 ∧ M Freon = 121 := by
  norm_num [M, Ar, CH4, CH3Cl, CH3OH, EtOH, EtCl, PrBr, PrOH, O2, Glukoza, Freon]

/-! ## Razlaga -/

/-- Klorometan ima za več kot polovico večjo molsko maso kot metanol (50,5 proti 32).
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#uganka-masa
besedilo: »Klorometan ima za več kot polovico večjo molsko maso kot metanol« -/
theorem uganka_masa : M CH3OH + M CH3OH / 2 < M CH3Cl := by rw [mase.2.1, mase.2.2.1]; norm_num

/-- Molska masa metana.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#masa-metan
besedilo: »| metan | $\mathrm{CH_4}$ | $16$« -/
theorem masa_metan : M CH4 = 16 := mase.1

/-- Molska masa klorometana.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#masa-klorometan
besedilo: »| klorometan | $\mathrm{CH_3Cl}$ | $50{,}5$« -/
theorem masa_klorometan : M CH3Cl = 50.5 := mase.2.1

/-- Molska masa metanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#masa-metanol
besedilo: »| metanol | $\mathrm{CH_3OH}$ | $32$« -/
theorem masa_metanol : M CH3OH = 32 := mase.2.2.1

/-- Alkohol z n ogljiki: v alkanu CₙH₂ₙ₊₂ en H nadomesti OH; vodikov je 2n + 1 v alkilu in eden v OH.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#alkohol-formula
besedilo: »Splošna formula je $\mathrm{C}_n\mathrm{H}_{2n+1}\mathrm{OH}$.« -/
theorem alkohol_formula (n h alkil : ℕ) (ha : h = 2 * n + 2) (e : alkil + 1 = h) : alkil = 2 * n + 1 := by omega

example := alkohol_formula 2 6 5 rfl rfl

/-- Molski masi etanola in kloroetana.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#etanol-kloroetan
besedilo: »Etanol ima $M = 46\,\mathrm{g/mol}$, kloroetan $M = 64{,}5\,\mathrm{g/mol}$« -/
theorem etanol_kloroetan : M EtOH = 46 ∧ M EtCl = 64.5 := ⟨mase.2.2.2.1, mase.2.2.2.2.1⟩

/-- Bromoetan in OH⁻ dasta etanol.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#substitucija
besedilo: »$$\mathrm{CH_3CH_2Br + OH^- \rightarrow CH_3CH_2OH + Br^-}$$« -/
theorem substitucija : Urejena [(1, EtBr), (1, OHm)] [(1, EtOH), (1, Brm)] := by intro e; cases e <;> rfl

/-- 2-bromopropan in KOH dasta propen.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#eliminacija
besedilo: »$$\mathrm{CH_3CHBrCH_3 + KOH \rightarrow CH_2{=}CHCH_3 + KBr + H_2O}$$« -/
theorem eliminacija : Urejena [(1, PrBr), (1, KOH)] [(1, Propen), (1, KBr), (1, H2O)] := by intro e; cases e <;> rfl

/-- Bromoetan in amoniak dasta etanamin.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#amin
besedilo: »$$\mathrm{C_2H_5Br + NH_3 \rightarrow C_2H_5NH_2 + HBr}$$« -/
theorem amin : Urejena [(1, EtBr), (1, NH3)] [(1, EtNH2), (1, HBr)] := by intro e; cases e <;> rfl

/-- HBr in NH₃ dasta NH₄Br.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#amonijev-bromid
besedilo: »Nastali HBr s presežkom amoniaka da amonijev bromid, $\mathrm{NH_4Br}$.« -/
theorem amonijev_bromid : Urejena [(1, HBr), (1, NH3)] [(1, NH4Br)] := by intro e; cases e <;> rfl

/-- Energije vezi C–F, C–Cl, C–Br, C–I (kJ/mol). -/
def E : Fin 4 → ℕ := ![485, 327, 285, 213]

/-- Če reaktivnost z energijo vezi strogo pada, velja vrstni red C–I > C–Br > C–Cl > C–F.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#reaktivnost
besedilo: »Reaktivnost zato pada v vrsti **C–I > C–Br > C–Cl > C–F**. Vez C–F je sicer najbolj polarna, a tako močna, da fluoroalkani skoraj ne reagirajo. Zato so freoni in teflon tako obstojni.« -/
theorem reaktivnost (r : ℕ → ℝ) (hr : StrictAnti r) : r (E 2) < r (E 3) ∧ r (E 1) < r (E 2) ∧ r (E 0) < r (E 1) :=
  ⟨hr (by decide), hr (by decide), hr (by decide)⟩

example := reaktivnost (fun n => -(n : ℝ)) (fun a b h => by have : (a : ℝ) < b := by exact_mod_cast h
                                                            simp only; linarith)

/-- V terciarnem alkoholu ima ogljik s tremi vezmi C in vezjo O nič vodikov.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#terciarni
besedilo: »V terciarnem alkoholu je ta ogljik vezan na tri atome C in na skupino OH, vodika nima« -/
theorem terciarni (c h : ℕ) (e : c + 1 + h = 4) (hc : c = 3) : h = 0 := by omega

example := terciarni 3 0 rfl rfl

/-- Etanol in HBr dasta bromoetan.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#nazaj
besedilo: »$$\mathrm{C_2H_5OH + HBr \rightarrow C_2H_5Br + H_2O}$$« -/
theorem nazaj : Urejena [(1, EtOH), (1, HBr)] [(1, EtBr), (1, H2O)] := by intro e; cases e <;> rfl

/-- Dve molekuli etanola dasta eter in vodo.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#eter
besedilo: »$$\mathrm{2\,C_2H_5OH \rightarrow (C_2H_5)_2O + H_2O}$$« -/
theorem eter : Urejena [(2, EtOH)] [(1, Eter), (1, H2O)] := by intro e; cases e <;> rfl

/-- Dietil eter in butan-1-ol imata isto formulo C₄H₁₀O.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#eter-izomer
besedilo: »njegov funkcionalni izomer butan-1-ol ($\mathrm{C_4H_{10}O}$« -/
theorem eter_izomer : (∀ e, Eter e = BuOH e) ∧ Eter .C = 4 ∧ Eter .H = 10 ∧ Eter .O = 1 := ⟨by intro e; cases e <;> rfl, rfl, rfl, rfl⟩

/-- Glukoza razpade na etanol in CO₂.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#vrenje
besedilo: »$$\mathrm{C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2}$$« -/
theorem vrenje : Urejena [(1, Glukoza)] [(2, EtOH), (2, CO2)] := by intro e; cases e <;> rfl

/-- Sinteza metanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#metanol-sinteza
besedilo: »$\mathrm{CO + 2\,H_2 \rightarrow CH_3OH}$« -/
theorem metanol_sinteza : Urejena [(1, CO), (2, H2)] [(1, CH3OH)] := by intro e; cases e <;> rfl

/-! ## Primera 1 in 2 -/

/-- Substitucija v splošnem.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p1-formula
besedilo: »$\mathrm{R{-}X + OH^- \rightarrow R{-}OH + X^-}$« -/
theorem p1_formula : Urejena [(1, RX), (1, OHm)] [(1, ROH), (1, Xm)] := by intro e; cases e <;> rfl

/-- Klorometan in OH⁻ dasta metanol.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p1-enacba
besedilo: »$\mathrm{CH_3Cl + OH^- \rightarrow CH_3OH + Cl^-}$.« -/
theorem p1_enacba : Urejena [(1, CH3Cl), (1, OHm)] [(1, CH3OH), (1, Clm)] := by intro e; cases e <;> rfl

/-- Gorenje etanola: koeficienti 1, 3, 2, 3 so do skupnega faktorja edini.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-enacba
besedilo: »$\mathrm{C_2H_5OH + 3\,O_2 \rightarrow 2\,CO_2 + 3\,H_2O}$« -/
theorem p2_enacba : Urejena [(1, EtOH), (3, O2)] [(2, CO2), (3, H2O)] ∧
    ∀ a b c d : ℤ, Urejena [(a, EtOH), (b, O2)] [(c, CO2), (d, H2O)] ↔ b = 3 * a ∧ c = 2 * a ∧ d = 3 * a := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .C; have h2 := h .H; have h3 := h .O
    simp [skupaj, EtOH, O2, CO2, H2O] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, EtOH, O2, CO2, H2O] <;> ring

/-- Množina iz mase in trikratna množina kisika (ohranitev C, H, O).
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-mnozine
besedilo: »$n = \dfrac{m}{M}$, $n(\mathrm{O_2}) = 3 \cdot n(\mathrm{C_2H_5OH})$« -/
theorem p2_mnozine (n m Mm nO nC nH : ℝ) (hn : n ≠ 0) (hm : m ≠ 0) (hM : Mm = m / n) (c : 2 * n = nC) (h : 6 * n = 2 * nH) (o : n + 2 * nO = 2 * nC + nH) :
    n = m / Mm ∧ nO = 3 * n := ⟨by rw [hM]; field_simp, by linarith⟩

example := p2_mnozine 1 46 46 3 2 3 one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Štetje atomov: 2 CO₂, 3 H₂O, 7 atomov O na desni, 6 iz 3 O₂.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-stetje
besedilo: »Uredimo enačbo. Dva atoma C dasta $2\,\mathrm{CO_2}$, šest atomov H da $3\,\mathrm{H_2O}$. Na desni je $2 \cdot 2 + 3 = 7$ atomov O. En atom O prinese etanol, ostalih $6$ prinesejo $3$ molekule $\mathrm{O_2}$.« -/
theorem p2_stetje : (∀ c : ℤ, 2 = c * CO2 .C ↔ c = 2) ∧ (∀ d : ℤ, 6 = d * H2O .H ↔ d = 3) ∧ 2 * 2 + 3 = 7 ∧ skupaj [(2, CO2), (3, H2O)] .O = 7 ∧ EtOH .O = 1 ∧ 7 - 1 = 6 ∧
    ∀ b : ℤ, b * O2 .O = 6 ↔ b = 3 := by
  refine ⟨fun c => ?_, fun d => ?_, rfl, rfl, rfl, rfl, fun b => ?_⟩ <;> simp only [CO2, H2O, O2] <;> omega

/-- 92 kg = 92 000 g.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-grami
besedilo: »$92\,\mathrm{kg} = 92\,000\,\mathrm{g}$.« -/
theorem p2_grami (kg g : ℝ) (h : kg = 1000 * g) : 92 * kg = 92000 * g := by rw [h]; ring

example := p2_grami 1000 1 (by norm_num)

/-- 2000 mol etanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-n
besedilo: »$n(\mathrm{C_2H_5OH}) = \dfrac{92\,000\,\mathrm{g}}{46\,\mathrm{g/mol}} = 2000\,\mathrm{mol}$.« -/
theorem p2_n (n : ℚ) (h : n * M EtOH = 92000) : n = 92000 / 46 ∧ (92000 / 46 : ℚ) = 2000 := by
  rw [mase.2.2.2.1] at h
  exact ⟨by rw [eq_div_iff (by norm_num)]; exact h, by norm_num⟩

example := p2_n 2000 (by rw [mase.2.2.2.1]; norm_num)

/-- 6000 mol kisika.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-kisik
besedilo: »Po enačbi na vsak mol etanola porabimo $3$ mol kisika: $n(\mathrm{O_2}) = 3 \cdot 2000\,\mathrm{mol} = 6000\,\mathrm{mol}$.« -/
theorem p2_kisik (nO n : ℚ) (hn : n = 2000) (h : 1 * nO = 3 * n) : nO = 3 * 2000 ∧ (3 * 2000 : ℚ) = 6000 := ⟨by rw [← hn]; linarith, by norm_num⟩

example := p2_kisik 6000 2000 rfl (by norm_num)

/-- 192 kg kisika.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-masa
besedilo: »$m(\mathrm{O_2}) = 6000\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} = 192\,000\,\mathrm{g} = 192\,\mathrm{kg}$.« -/
theorem p2_masa (m : ℚ) (h : m = 6000 * M O2) : m = 6000 * 32 ∧ (6000 * 32 : ℚ) = 192000 ∧ m / 1000 = 192 := by
  rw [mase.2.2.2.2.2.2.2.1] at h
  exact ⟨h, by norm_num, by rw [h]; norm_num⟩

example := p2_masa 192000 (by rw [mase.2.2.2.2.2.2.2.1]; norm_num)

/-- Od mase etanola do mase kisika (v g): 192 kg, več kot dvakrat toliko.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p2-odgovor
besedilo: »za $92\,\mathrm{kg}$ etanola raketa porabi $192\,\mathrm{kg}$ kisika, več kot dvakrat toliko kot goriva« -/
theorem p2_odgovor (n m : ℚ) (h : n * M EtOH = 92 * 1000) (e : m = 3 * n * M O2) : m / 1000 = 192 ∧ 2 * 92 < m / 1000 := by
  rw [mase.2.2.2.1] at h
  rw [mase.2.2.2.2.2.2.2.1] at e
  have k : n = 2000 := by linarith
  rw [e, k]; norm_num

example := p2_odgovor 2000 192000 (by rw [mase.2.2.2.1]; norm_num) (by rw [mase.2.2.2.2.2.2.2.1]; norm_num)

/-! ## Primer 3 -/

/-- 2-bromopropan in OH⁻ dasta propan-2-ol.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p3-enacba
besedilo: »$\mathrm{CH_3CHBrCH_3 + OH^- \rightarrow CH_3CH(OH)CH_3 + Br^-}$« -/
theorem p3_enacba : Urejena [(1, PrBr), (1, OHm)] [(1, PrOH), (1, Brm)] := by intro e; cases e <;> rfl

/-- n = m/M in m = n M sta isti zvezi.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p3-formula
besedilo: »$n = \dfrac{m}{M}$, $m = n \cdot M$« -/
theorem p3_formula (n m Mm : ℝ) (hM : Mm ≠ 0) : n = m / Mm ↔ m = n * Mm := by rw [eq_div_iff hM, eq_comm]

example := p3_formula 1 1 1 one_ne_zero

/-- V vsaki urejeni enačbi je alkohola toliko kot bromoalkana.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p3-razmerje
besedilo: »Po enačbi iz $1$ mol bromoalkana nastane $1$ mol alkohola, zato velja $n(\mathrm{C_3H_7OH}) = n(\mathrm{C_3H_7Br})$.« -/
theorem p3_razmerje (a b c d : ℤ) (h : Urejena [(a, PrBr), (b, OHm)] [(c, PrOH), (d, Brm)]) : c = a := by
  have h1 := h .C
  simp [skupaj, PrBr, OHm, PrOH, Brm] at h1
  omega

example := p3_razmerje 1 1 1 1 p3_enacba

/-- 0,2 mol bromoalkana.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p3-n
besedilo: »$n(\mathrm{C_3H_7Br}) = \dfrac{24{,}6\,\mathrm{g}}{123\,\mathrm{g/mol}} = 0{,}2\,\mathrm{mol}$.« -/
theorem p3_n (n : ℚ) (h : n * M PrBr = 24.6) : n = 24.6 / 123 ∧ (24.6 / 123 : ℚ) = 0.2 := by
  rw [mase.2.2.2.2.2.1] at h
  exact ⟨by rw [eq_div_iff (by norm_num)]; exact h, by norm_num⟩

example := p3_n 0.2 (by rw [mase.2.2.2.2.2.1]; norm_num)

/-- 12 g alkohola; pri isti množini je razlika mas razlika Br (80) in OH (17).
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#p3-resitev
besedilo: »$m = 0{,}2\,\mathrm{mol} \cdot 60\,\mathrm{g/mol} = 12\,\mathrm{g}$. Število molov ostane enako, a težki atom broma (približno $80\,\mathrm{g/mol}$) zamenja lahka skupina OH ($17\,\mathrm{g/mol}$).« -/
theorem p3_resitev (n m : ℚ) (h : n * M PrBr = 24.6) (e : m = n * M PrOH) :
    m = 0.2 * 60 ∧ (0.2 * 60 : ℚ) = 12 ∧ Ar .Br = 80 ∧ Ar .O + Ar .H = 17 ∧ M PrBr - Ar .Br = M PrOH - (Ar .O + Ar .H) := by
  have k := p3_n n h
  rw [mase.2.2.2.2.2.2.1] at e
  refine ⟨by rw [e, k.1, k.2], by norm_num, rfl, by norm_num [Ar], ?_⟩
  rw [mase.2.2.2.2.2.1, mase.2.2.2.2.2.2.1]; norm_num [Ar]

example := p3_resitev 0.2 12 (by rw [mase.2.2.2.2.2.1]; norm_num) (by rw [mase.2.2.2.2.2.2.1]; norm_num)

/-! ## Pogoste napake -/

/-- Težji klorometan vre nižje: pravilo »težja vre višje« v splošnem ne velja.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#napaka-masa
besedilo: »Metanol ($32\,\mathrm{g/mol}$) vre pri $65\,^\circ\mathrm{C}$, klorometan ($50{,}5\,\mathrm{g/mol}$) pri $-24\,^\circ\mathrm{C}$« -/
theorem napaka_masa : M CH3OH = 32 ∧ M CH3Cl = 50.5 ∧ M CH3OH < M CH3Cl ∧ (-24 : ℤ) < 65 :=
  ⟨mase.2.2.1, mase.2.1, by rw [mase.2.1, mase.2.2.1]; norm_num, by norm_num⟩

/-- Ogljik z OH in tremi vezmi C nima vodika, z dvema ima enega.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#napaka-terciarni
besedilo: »Ogljik s skupino OH v terciarnem alkoholu nima vodika« -/
theorem napaka_terciarni (c h : ℕ) (e : c + 1 + h = 4) : (c = 3 ↔ h = 0) ∧ (c = 2 ↔ h = 1) := by omega

example := napaka_terciarni 2 1 rfl

/-- Razlika vrelišč: 65 − (−24) = 89.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#razlika-vrelisc
besedilo: »vrelišče metanola za $89\,^\circ\mathrm{C}$ višje od vrelišča klorometana.« -/
theorem razlika_vrelisc : (65 : ℤ) - (-24) = 89 := by norm_num

/-! ## Preveri se -/

/-- Z razmerjem 1 : 1 dobiš 16 g; po enačbi je kisika trikrat več.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k3-ena-ena
besedilo: »Tako dobiš, če vzameš razmerje $1 : 1$. Po urejeni enačbi na mol etanola porabimo $3$ mol $\mathrm{O_2}$.« -/
theorem k3_ena_ena : (23 / M EtOH * M O2 = 16) ∧ ∀ a b c d : ℤ, Urejena [(a, EtOH), (b, O2)] [(c, CO2), (d, H2O)] → b = 3 * a := by
  refine ⟨by rw [mase.2.2.2.1, mase.2.2.2.2.2.2.2.1]; norm_num, fun a b c d h => ((p2_enacba.2 a b c d).1 h).1⟩

example := k3_ena_ena.2 1 3 2 3 p2_enacba.1

/-- Z maso atoma O dobiš 24 g; molekula O₂ ima M = 32.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k3-atom
besedilo: »Uporabil si molsko maso atoma O ($16\,\mathrm{g/mol}$). Kisik je molekula $\mathrm{O_2}$ z $M = 32\,\mathrm{g/mol}$.« -/
theorem k3_atom : Ar .O = 16 ∧ M O2 = 32 ∧ 3 * (23 / M EtOH) * Ar .O = 24 := by
  refine ⟨rfl, mase.2.2.2.2.2.2.2.1, ?_⟩
  rw [mase.2.2.2.1]; norm_num [Ar]

/-- 48 g kisika.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k3-razlaga
besedilo: »$n(\mathrm{C_2H_5OH}) = 0{,}5\,\mathrm{mol}$, $n(\mathrm{O_2}) = 1{,}5\,\mathrm{mol}$, $m(\mathrm{O_2}) = 1{,}5\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} = 48\,\mathrm{g}$.« -/
theorem k3_razlaga (n nO m : ℚ) (h : n * M EtOH = 23) (e : 1 * nO = 3 * n) (hm : m = nO * M O2) : n = 0.5 ∧ nO = 1.5 ∧ m = 1.5 * 32 ∧ (1.5 * 32 : ℚ) = 48 := by
  rw [mase.2.2.2.1] at h
  rw [mase.2.2.2.2.2.2.2.1] at hm
  have a : n = 0.5 := by norm_num; linarith
  have b : nO = 1.5 := by rw [a] at e; norm_num at e ⊢; linarith
  exact ⟨a, b, by rw [hm, b], by norm_num⟩

example := k3_razlaga 0.5 1.5 48 (by rw [mase.2.2.2.1]; norm_num) (by norm_num) (by rw [mase.2.2.2.2.2.2.2.1]; norm_num)

/-- Trije ogljiki in OH zasedejo vse štiri vezi.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k4-razlaga
besedilo: »Ogljik s skupino OH je vezan na tri atome C in nima vodika, ki bi se ob oksidaciji odcepil.« -/
theorem k4_razlaga (h : ℕ) : 3 + 1 + h = 4 ↔ h = 0 := by omega

/-- M(CCl₂F₂) = 121.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k5-freon
besedilo: »$\mathrm{CCl_2F_2}$ ima $M = 121\,\mathrm{g/mol}$« -/
theorem k5_freon : M Freon = 121 := mase.2.2.2.2.2.2.2.2.2

/-- Masa se ohranja za vse snovi skupaj, ne za en reaktant in en produkt.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k6-masa
besedilo: »Masa se ohranja za vse snovi skupaj, ne za en reaktant in en produkt. Računaj prek množine.« -/
theorem k6_masa (n : ℚ) (h : n * M CH3Cl = 10.1) : n * M CH3Cl + n * (Ar .O + Ar .H) = n * M CH3OH + n * Ar .Cl ∧ n * M CH3OH ≠ 10.1 := by
  rw [mase.2.1] at h ⊢; rw [mase.2.2.1]
  have k : n = 0.2 := by norm_num at h ⊢; linarith
  rw [k]; norm_num [Ar]

example := k6_masa 0.2 (by rw [mase.2.1]; norm_num)

/-- 0,2 mol je množina, masa je n M.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k6-mnozina
besedilo: »To je množina v molih. Pomnoži jo z molsko maso metanola.« -/
theorem k6_mnozina (n : ℚ) (h : n * M CH3Cl = 10.1) : n = 0.2 ∧ n * M CH3OH = 6.4 := by
  rw [mase.2.1] at h; rw [mase.2.2.1]
  have k : n = 0.2 := by norm_num at h ⊢; linarith
  rw [k]; norm_num

example := k6_mnozina 0.2 (by rw [mase.2.1]; norm_num)

/-- 6,4 g metanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k6-razlaga
besedilo: »$n = \dfrac{10{,}1\,\mathrm{g}}{50{,}5\,\mathrm{g/mol}} = 0{,}200\,\mathrm{mol}$, razmerje $1 : 1$, $m(\mathrm{CH_3OH}) = 0{,}200\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} = 6{,}4\,\mathrm{g}$.« -/
theorem k6_razlaga (n nM m : ℚ) (h : n * M CH3Cl = 10.1) (e : 1 * nM = 1 * n) (hm : m = nM * M CH3OH) :
    n = 10.1 / 50.5 ∧ (10.1 / 50.5 : ℚ) = 0.200 ∧ m = 0.200 * 32 ∧ (0.200 * 32 : ℚ) = 6.4 := by
  have k := (k6_mnozina n h).1
  rw [mase.2.2.1] at hm
  refine ⟨by rw [k]; norm_num, by norm_num, ?_, by norm_num⟩
  rw [hm, show nM = n by linarith, k]; norm_num

example := k6_razlaga 0.2 0.2 6.4 (by rw [mase.2.1]; norm_num) rfl (by rw [mase.2.2.1]; norm_num)

/-- Brez koeficienta 2 dobiš 2,24 L.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k7-brez
besedilo: »Pozabil si na koeficient $2$: iz ene molekule etanola nastaneta dve molekuli $\mathrm{CO_2}$.« -/
theorem k7_brez : (4.6 / M EtOH * 22.4 = 2.24) ∧ ∀ a b c d : ℤ, Urejena [(a, EtOH), (b, O2)] [(c, CO2), (d, H2O)] → c = 2 * a := by
  refine ⟨by rw [mase.2.2.2.1]; norm_num, fun a b c d h => ((p2_enacba.2 a b c d).1 h).2.1⟩

example := k7_brez.2 1 3 2 3 p2_enacba.1

/-- S koeficientom 3 dobiš 6,72 L.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k7-tri
besedilo: »Uporabil si koeficient kisika ($3$). Za $\mathrm{CO_2}$ je razmerje $1 : 2$.« -/
theorem k7_tri : 3 * (4.6 / M EtOH) * 22.4 = 6.72 ∧ ∀ a b c d : ℤ, Urejena [(a, EtOH), (b, O2)] [(c, CO2), (d, H2O)] → c = 2 * a :=
  ⟨by rw [mase.2.2.2.1]; norm_num, k7_brez.2⟩

example := k7_tri.2 1 3 2 3 p2_enacba.1

/-- 4,48 L CO₂.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k7-razlaga
besedilo: »$n(\mathrm{C_2H_5OH}) = 0{,}100\,\mathrm{mol}$, $n(\mathrm{CO_2}) = 0{,}200\,\mathrm{mol}$, $V = 0{,}200\,\mathrm{mol} \cdot 22{,}4\,\mathrm{L/mol} = 4{,}48\,\mathrm{L}$.« -/
theorem k7_razlaga (n nC V : ℚ) (h : n * M EtOH = 4.6) (e : 1 * nC = 2 * n) (hV : V = nC * 22.4) : n = 0.100 ∧ nC = 0.200 ∧ V = 0.200 * 22.4 ∧ (0.200 * 22.4 : ℚ) = 4.48 := by
  rw [mase.2.2.2.1] at h
  have a : n = 0.100 := by norm_num at h ⊢; linarith
  have b : nC = 0.200 := by rw [a] at e; norm_num at e ⊢; linarith
  exact ⟨a, b, by rw [hV, b], by norm_num⟩

example := k7_razlaga 0.1 0.2 4.48 (by rw [mase.2.2.2.1]; norm_num) (by norm_num) (by norm_num)

/-- 1-bromopropan in amoniak; HBr in amoniak dasta NH₄Br.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k8-razlaga
besedilo: »Substitucija: $\mathrm{C_3H_7Br + NH_3 \rightarrow C_3H_7NH_2 + HBr}$. HBr s presežkom amoniaka da $\mathrm{NH_4Br}$.« -/
theorem k8_razlaga : Urejena [(1, PrBr), (1, NH3)] [(1, PrNH2), (1, HBr)] ∧ Urejena [(1, HBr), (1, NH3)] [(1, NH4Br)] := ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Od štirih energij vezi je najmanjša pri C–I (213), največja pri C–F (485).
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k9-razlaga
besedilo: »C–I ($213\,\mathrm{kJ/mol}$) je najšibkejša, C–F ($485\,\mathrm{kJ/mol}$) najmočnejša« -/
theorem k9_razlaga : E 3 = 213 ∧ E 0 = 485 ∧ ∀ i, E 3 ≤ E i ∧ E i ≤ E 0 := by decide

/-- Dve molekuli etanola dasta eter C₂H₅–O–C₂H₅.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k10-razlaga
besedilo: »$\mathrm{2\,C_2H_5OH \rightarrow C_2H_5{-}O{-}C_2H_5 + H_2O}$.« -/
theorem k10_razlaga : Urejena [(2, EtOH)] [(1, Eter), (1, H2O)] := by intro e; cases e <;> rfl

/-- Propan-2-ol in HBr dasta 2-bromopropan.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k11-razlaga
besedilo: »$\mathrm{CH_3CH(OH)CH_3 + HBr \rightarrow CH_3CHBrCH_3 + H_2O}$.« -/
theorem k11_razlaga : Urejena [(1, PrOH), (1, HBr)] [(1, PrBr), (1, H2O)] := by intro e; cases e <;> rfl

/-- Brez koeficienta 2 dobiš 11,5 g.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k12-brez
besedilo: »Pozabil si koeficient $2$: iz ene molekule glukoze nastaneta dve molekuli etanola.« -/
theorem k12_brez : (45 / M Glukoza * M EtOH = 11.5) ∧ Urejena [(1, Glukoza)] [(2, EtOH), (2, CO2)] :=
  ⟨by rw [mase.2.2.2.1, mase.2.2.2.2.2.2.2.2.1]; norm_num, vrenje⟩

/-- 45 g je masa etanola in CO₂ skupaj (23 g + 22 g).
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k12-masa
besedilo: »Masa se ohranja za vse snovi skupaj. Del mase odide kot $\mathrm{CO_2}$.« -/
theorem k12_masa : 2 * M EtOH + 2 * M CO2 = M Glukoza ∧ 2 * (45 / M Glukoza) * M EtOH + 2 * (45 / M Glukoza) * M CO2 = 45 ∧ 0 < 2 * (45 / M Glukoza) * M CO2 := by
  have c : M CO2 = 44 := by norm_num [M, Ar, CO2]
  rw [mase.2.2.2.1, mase.2.2.2.2.2.2.2.2.1, c]; norm_num

/-- 0,5 mol je množina etanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k12-mnozina
besedilo: »To je množina etanola v molih. Pomnoži jo z molsko maso.« -/
theorem k12_mnozina : 2 * (45 / M Glukoza) = 0.5 ∧ 0.5 * M EtOH = 23 := by
  rw [mase.2.2.2.1, mase.2.2.2.2.2.2.2.2.1]; norm_num

/-- 23 g etanola.
trditev: KEM-SS-3/halogenoalkani-in-alkoholi#k12-razlaga
besedilo: »$n(\mathrm{C_6H_{12}O_6}) = \dfrac{45\,\mathrm{g}}{180\,\mathrm{g/mol}} = 0{,}250\,\mathrm{mol}$, $n(\mathrm{C_2H_5OH}) = 0{,}500\,\mathrm{mol}$, $m = 0{,}500\,\mathrm{mol} \cdot 46\,\mathrm{g/mol} = 23\,\mathrm{g}$.« -/
theorem k12_razlaga (n nE m : ℚ) (h : n * M Glukoza = 45) (e : 1 * nE = 2 * n) (hm : m = nE * M EtOH) :
    n = 45 / 180 ∧ (45 / 180 : ℚ) = 0.250 ∧ nE = 0.500 ∧ m = 0.500 * 46 ∧ (0.500 * 46 : ℚ) = 23 := by
  rw [mase.2.2.2.2.2.2.2.2.1] at h
  rw [mase.2.2.2.1] at hm
  have a : n = 45 / 180 := by rw [eq_div_iff (by norm_num)]; exact h
  have b : nE = 0.500 := by rw [a] at e; norm_num at e ⊢; linarith
  exact ⟨a, by norm_num, b, by rw [hm, b], by norm_num⟩

example := k12_razlaga 0.25 0.5 23 (by rw [mase.2.2.2.2.2.2.2.2.1]; norm_num) (by norm_num) (by rw [mase.2.2.2.1]; norm_num)

end Evklid.Lekcije.KEM_SS_3.HalogenoalkaniInAlkoholi
