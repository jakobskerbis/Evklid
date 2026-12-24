/-
vir: content/lessons/KEM-SS-4/organska-kemija.md
sha256: b1d07e7b459d99cb4dbc4c188f553a3e0d4001aedf651f34be55c47ee410f549
Model: množine so realna števila v mol, mase v g (kg s faktorjem 1000), prostornine v L, cene v €; enote so izpuščene. Formula snovi je preslikava elementov v
število atomov, molska masa je vsota zaokroženih atomskih mas lekcije (H 1, C 12, O 16). `Urejena` pomeni enako atomov vsakega elementa na obeh straneh,
`Ohranitev` isto za množine v mol (predpostavka je zakon o ohranitvi atomov pri popolni reakciji). Število vodikov v ogljikovodiku brez obročev sledi iz štirih
vezi ogljika: n atomov C povezuje n − 1 vezi C–C z redi `redi`, vsaka porabi red vezi na obeh koncih. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: vrelišča, oktanska števila in vonji (podatki), vodikove vezi in primerjava vrelišč, vrste reakcij in pogoji zanje, funkcionalne skupine in poimenovanje,
število izomerov C₄H₁₀, da je tekoča snov s formulo C₂H₆O etanol (izkustvo), ravnotežje pri estrenju, zgodba o dvojčkih, simulacija.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section
namespace Evklid.Lekcije.KEM_SS_4.OrganskaKemija

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (M p.2 : ℝ)).sum

/-- Delec CH3: C:1,H:3. -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0
/-- Delec CH2: C:1,H:2. -/
def CH2 : Snov | .C => 1 | .H => 2 | _ => 0
/-- Delec OH: O:1,H:1. -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Delec O1: O:1. -/
def O1 : Snov | .O => 1 | _ => 0
/-- Delec C2H6O: C:2,H:6,O:1. -/
def C2H6O : Snov | .C => 2 | .H => 6 | .O => 1
/-- Delec CH4: C:1,H:4. -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0
/-- Delec C3H8: C:3,H:8. -/
def C3H8 : Snov | .C => 3 | .H => 8 | _ => 0
/-- Delec C4H10: C:4,H:10. -/
def C4H10 : Snov | .C => 4 | .H => 10 | _ => 0
/-- Delec C8H18: C:8,H:18. -/
def C8H18 : Snov | .C => 8 | .H => 18 | _ => 0
/-- Delec O2: O:2. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Delec CO2: C:1,O:2. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec CH2O: C:1,H:2,O:1. -/
def CH2O : Snov | .C => 1 | .H => 2 | .O => 1
/-- Delec C2H4O2: C:2,H:4,O:2. -/
def C2H4O2 : Snov | .C => 2 | .H => 4 | .O => 2
/-- Delec C4H8O2: C:4,H:8,O:2. -/
def C4H8O2 : Snov | .C => 4 | .H => 8 | .O => 2
/-- Delec C3H6: C:3,H:6. -/
def C3H6 : Snov | .C => 3 | .H => 6 | _ => 0

/-- Alkan z `n` atomi ogljika. -/
def alkan (n : ℕ) : Snov | .C => n | .H => 2 * n + 2 | .O => 0

/-- Število vodikov v ogljikovodiku brez obročev: `n` ogljikov s štirimi vezmi, vezi C–C imajo rede `redi`. -/
def vodikov (n : ℕ) (redi : List ℕ) : ℤ := 4 * n - 2 * (redi.sum : ℕ)

/-- Konjunkcija številskih enakosti in neenakosti: linearna aritmetika iz predpostavk. -/
local macro "racun" : tactic => `(tactic| (
  repeat' apply And.intro
  all_goals first
    | linarith
    | (norm_num; done)
    | (intro hx; linarith)
    | (norm_num at *; linarith)
    | (rw [abs_le]; constructor <;> linarith)
    | (rw [abs_le]; constructor <;> norm_num at * <;> linarith)))

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_ester (a b c d : ℝ) :
    Ohranitev [(a, C2H4O2), (b, C2H6O)] [(c, C4H8O2), (d, H2O)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, C2H4O2, C2H6O, C4H8O2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C2H4O2, C2H6O, C4H8O2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_oktan (a b c d : ℝ) :
    Ohranitev [(a, C8H18), (b, O2)] [(c, CO2), (d, H2O)] ↔ c = 8 * a ∧ d = 9 * a ∧ 2 * b = 25 * a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, C8H18, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C8H18, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_propan (a b c d : ℝ) :
    Ohranitev [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)] ↔ c = 3 * a ∧ d = 4 * a ∧ b = 5 * a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, C3H8, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C3H8, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_metan (a b c d : ℝ) :
    Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)] ↔ c = a ∧ d = 2 * a ∧ b = 2 * a := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, CH4, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, CH4, O2, CO2, H2O] <;> linarith

/-- pomozno -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

/-! ## Razlaga -/

/-- Etanol CH₃–CH₂–OH in dimetil eter CH₃–O–CH₃ imata iste atome in isto molsko maso.
trditev: KEM-SS-4/organska-kemija#ista-formula
besedilo: »obe snovi imata formulo $\mathrm{C_2H_6O}$. Enaki atomi, enako število, enaka molska masa« -/
theorem ista_formula : CH3 + CH2 + OH = C2H6O ∧ CH3 + O1 + CH3 = C2H6O ∧ M (CH3 + CH2 + OH) = M (CH3 + O1 + CH3) := by
  refine ⟨?_, ?_, rfl⟩ <;> funext e <;> cases e <;> rfl

/-- Splošne formule ogljikovodikov brez obročev; več kot 2n + 2 vodikov ni mogoče (alkani so nasičeni).
trditev: KEM-SS-4/organska-kemija#splosne-formule
besedilo: »Če so med ogljiki le enojne vezi, so **alkani** ($\mathrm{C_nH_{2n+2}}$), **nasičeni**, ker ne morejo sprejeti več vodika. Z eno dvojno vezjo so **alkeni** ($\mathrm{C_nH_{2n}}$), s trojno **alkini** ($\mathrm{C_nH_{2n-2}}$). Ti dve skupini sta **nenasičeni**. Formule veljajo za molekule brez obročev.« -/
theorem splosne_formule :
    (∀ m, vodikov (m + 1) (List.replicate m 1) = 2 * (m + 1 : ℕ) + 2) ∧
    (∀ m redi, redi.length = m → (∀ r ∈ redi, 1 ≤ r) → vodikov (m + 1) redi ≤ 2 * (m + 1 : ℕ) + 2) ∧
    (∀ m redi, redi.Perm (2 :: List.replicate m 1) → vodikov (m + 2) redi = 2 * (m + 2 : ℕ)) ∧
    ∀ m redi, redi.Perm (3 :: List.replicate m 1) → vodikov (m + 2) redi = 2 * (m + 2 : ℕ) - 2 := by
  refine ⟨fun m => ?_, fun m redi h1 h2 => ?_, fun m redi h => ?_, fun m redi h => ?_⟩
  · simp [vodikov]; ring
  · have := List.length_le_sum_of_one_le redi h2
    unfold vodikov; omega
  · unfold vodikov; rw [h.sum_eq]; simp; ring
  · unfold vodikov; rw [h.sum_eq]; simp; ring

example := splosne_formule.2.1 1 [2] rfl (by simp)

example := splosne_formule.2.2.1 1 [1, 2] (List.Perm.swap _ _ _)

example := splosne_formule.2.2.2 1 [1, 3] (List.Perm.swap _ _ _)

/-- trditev: KEM-SS-4/organska-kemija#homologna-vrsta
besedilo: »vsak naslednji člen ima eno skupino $\mathrm{CH_2}$ več« -/
theorem homologna_vrsta (n : ℕ) : alkan (n + 1) = alkan n + CH2 := by
  funext e; cases e <;> simp [alkan, CH2]; ring

/-- trditev: KEM-SS-4/organska-kemija#alkan-metan
besedilo: »metan | $\mathrm{CH_4}$« -/
theorem alkan_metan : alkan 1 = CH4 := by funext e; cases e <;> rfl

/-- trditev: KEM-SS-4/organska-kemija#alkan-propan
besedilo: »propan | $\mathrm{C_3H_8}$« -/
theorem alkan_propan : alkan 3 = C3H8 := by funext e; cases e <;> rfl

/-- trditev: KEM-SS-4/organska-kemija#alkan-butan
besedilo: »butan | $\mathrm{C_4H_{10}}$« -/
theorem alkan_butan : alkan 4 = C4H10 := by funext e; cases e <;> rfl

/-- trditev: KEM-SS-4/organska-kemija#alkan-oktan
besedilo: »oktan | $\mathrm{C_8H_{18}}$« -/
theorem alkan_oktan : alkan 8 = C8H18 := by funext e; cases e <;> rfl

/-- Molski masi iz formul; vrelišči −42 °C in 78 °C sta podatka lekcije.
trditev: KEM-SS-4/organska-kemija#propan-in-etanol
besedilo: »Propan ($M = 44\,\mathrm{g/mol}$) je skoraj enako težak kot etanol ($46\,\mathrm{g/mol}$), pa vre $120$ stopinj nižje« -/
theorem propan_in_etanol (vp ve : ℤ) (h1 : vp = -42) (h2 : ve = 78) : M C3H8 = 44 ∧ M C2H6O = 46 ∧ vp = ve - 120 := by
  subst h1 h2; exact ⟨rfl, rfl, by norm_num⟩

example := propan_in_etanol (-42) 78 rfl rfl

/-! ## Primer 1 -/

/-- trditev: KEM-SS-4/organska-kemija#p1-obrazec
besedilo: »Alkan: $\mathrm{C_nH_{2n+2}}$; $n = \dfrac{m}{M}$« -/
theorem p1_obrazec (k : ℕ) (n m : ℝ) (h : m = n * (M (alkan k) : ℝ)) (hk : 0 < k) :
    alkan k .C = k ∧ alkan k .H = 2 * k + 2 ∧ M (alkan k) = 14 * k + 2 ∧ n = m / (M (alkan k) : ℝ) := by
  have hM : M (alkan k) = 14 * k + 2 := by simp [M, vsi, Ar, alkan]; ring
  exact ⟨rfl, rfl, hM, (mnozina _ _ _ (by rw [hM]; positivity)).1 h⟩

example := p1_obrazec 4 5 (5 * (M (alkan 4) : ℝ)) rfl (by norm_num)

/-- trditev: KEM-SS-4/organska-kemija#p1-formula
besedilo: »S $4$ ogljiki: $2 \cdot 4 + 2 = 10$ vodikov, formula je $\mathrm{C_4H_{10}}$.« -/
theorem p1_formula : 2 * 4 + 2 = alkan 4 .H ∧ alkan 4 .H = 10 ∧ alkan 4 = C4H10 := ⟨rfl, rfl, alkan_butan⟩

/-- trditev: KEM-SS-4/organska-kemija#p1-molska
besedilo: »Molska masa: $M = 4 \cdot 12 + 10 \cdot 1 = 58\,\mathrm{g/mol}$.« -/
theorem p1_molska : M (alkan 4) = 4 * 12 + 10 * 1 ∧ M (alkan 4) = 58 := ⟨rfl, rfl⟩

/-- pomozno -/
theorem mbutan : (M (alkan 4) : ℝ) = 58 := by exact_mod_cast p1_molska.2

/-- trditev: KEM-SS-4/organska-kemija#p1-mnozina
besedilo: »Množina: $n = \dfrac{290\,\mathrm{g}}{58\,\mathrm{g/mol}} = 5{,}0\,\mathrm{mol}$.« -/
theorem p1_mnozina (n : ℝ) (h : 290 = n * (M (alkan 4) : ℝ)) : n = 290 / 58 ∧ n = 5.0 := by
  rw [mbutan] at h; racun

example := p1_mnozina 5 (by rw [mbutan]; norm_num)

/-- Cena enega mola: 2,90 € za 5,0 mol.
trditev: KEM-SS-4/organska-kemija#p1-odgovor
besedilo: »Odgovor: butan je $\mathrm{C_4H_{10}}$; v kartuši je $5{,}0\,\mathrm{mol}$ butana, en mol butana te torej stane $0{,}58\,€$.« -/
theorem p1_odgovor (n c : ℝ) (h : 290 = n * (M (alkan 4) : ℝ)) (hc : n * c = 2.90) : alkan 4 = C4H10 ∧ n = 5.0 ∧ c = 0.58 := by
  have k := (p1_mnozina n h).2
  refine ⟨alkan_butan, k, ?_⟩
  rw [k] at hc; linarith

example := p1_odgovor 5 0.58 (by rw [mbutan]; norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Pri popolnem gorenju da vsak ogljik goriva eno molekulo CO₂ (za vsako gorivo `f`).
pomozno -/
theorem gorenje (f : Snov) (a b c d : ℝ) (h : Ohranitev [(a, f), (b, O2)] [(c, CO2), (d, H2O)]) : c = (f .C : ℝ) * a := by
  have hC := h .C
  simp [molAtomov, O2, CO2, H2O] at hC
  linarith

/-- trditev: KEM-SS-4/organska-kemija#p2-obrazec
besedilo: »$\mathrm{2\,C_8H_{18} + 25\,O_2 \rightarrow 16\,CO_2 + 18\,H_2O}$, torej $n(\mathrm{CO_2}) = 8 \cdot n(\mathrm{C_8H_{18}})$« -/
theorem p2_obrazec : Urejena [(2, C8H18), (25, O2)] [(16, CO2), (18, H2O)] ∧
    ∀ a b c d : ℝ, Ohranitev [(a, C8H18), (b, O2)] [(c, CO2), (d, H2O)] → c = 8 * a :=
  ⟨by intro e; cases e <;> rfl, fun a b c d h => ((oh_oktan a b c d).1 h).1⟩

example := p2_obrazec.2 2 25 16 18 ((oh_oktan _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/organska-kemija#p2-masa-oktana
besedilo: »Masa oktana: $m = \rho \cdot V = 0{,}70\,\mathrm{kg/L} \cdot 40\,\mathrm{L} = 28\,\mathrm{kg} = 28\,000\,\mathrm{g}$.« -/
theorem p2_masa_oktana (m : ℝ) (h : 0.70 = m / 40) : m = 0.70 * 40 ∧ m = 28 ∧ m * 1000 = 28000 := by racun

example := p2_masa_oktana 28 (by norm_num)

/-- trditev: KEM-SS-4/organska-kemija#p2-mnozina-oktana
besedilo: »Množina oktana: $n = \dfrac{28\,000\,\mathrm{g}}{114\,\mathrm{g/mol}} \approx 245{,}6\,\mathrm{mol}$.« -/
theorem p2_mnozina_oktana (n : ℝ) (h : 28000 = n * (M C8H18 : ℝ)) : n = 28000 / 114 ∧ |n - 245.6| ≤ 0.05 := by
  rw [show (M C8H18 : ℝ) = 114 by exact_mod_cast (rfl : M C8H18 = 114)] at h
  racun

/-- pomozno -/
theorem moktan : (M C8H18 : ℝ) = 114 := by exact_mod_cast (rfl : M C8H18 = 114)

/-- pomozno -/
theorem mco2 : (M CO2 : ℝ) = 44 := by exact_mod_cast (rfl : M CO2 = 44)

example := p2_mnozina_oktana (28000 / 114) (by rw [moktan]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#p2-mnozina-co2
besedilo: »Vsak oktan ima $8$ ogljikov, vsak postane ena molekula $\mathrm{CO_2}$: $n(\mathrm{CO_2}) = 8 \cdot 245{,}6 \approx 1965\,\mathrm{mol}$.« -/
theorem p2_mnozina_co2 (a b c d : ℝ) (h : Ohranitev [(a, C8H18), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 28000 = a * (M C8H18 : ℝ)) :
    C8H18 .C = 8 ∧ c = 8 * a ∧ |8 * 245.6 - (1965 : ℝ)| ≤ 0.5 ∧ |c - 1965| ≤ 0.5 := by
  obtain ⟨h1, h2, h3⟩ := (oh_oktan a b c d).1 h
  rw [moktan] at hm
  refine ⟨rfl, h1, ?_, ?_⟩ <;> racun

example := p2_mnozina_co2 (28000 / 114) (12.5 * (28000 / 114)) (8 * (28000 / 114)) (9 * (28000 / 114))
  ((oh_oktan _ _ _ _).2 (by norm_num)) (by rw [moktan]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#p2-masa-co2
besedilo: »Masa: $m(\mathrm{CO_2}) = 1965\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 86\,460\,\mathrm{g} \approx 86{,}5\,\mathrm{kg}$.« -/
theorem p2_masa_co2 (a b c d : ℝ) (h : Ohranitev [(a, C8H18), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 28000 = a * (M C8H18 : ℝ)) :
    (1965 * (M CO2 : ℝ)) = 86460 ∧ |86460 / 1000 - (86.5 : ℝ)| ≤ 0.05 ∧ |c * (M CO2 : ℝ) / 1000 - 86.5| ≤ 0.05 := by
  obtain ⟨h1, h2, h3⟩ := (oh_oktan a b c d).1 h
  rw [moktan] at hm; rw [mco2]
  refine ⟨?_, ?_, ?_⟩ <;> racun

example := p2_masa_co2 (28000 / 114) (12.5 * (28000 / 114)) (8 * (28000 / 114)) (9 * (28000 / 114))
  ((oh_oktan _ _ _ _).2 (by norm_num)) (by rw [moktan]; norm_num)

/-- Okoli 86 kg, več kot 3-kratna masa bencina (28 kg); 40 L po 1,50 € je 60 €, na evro 1,44 kg.
trditev: KEM-SS-4/organska-kemija#p2-odgovor
besedilo: »nastane okoli $86\,\mathrm{kg}$ $\mathrm{CO_2}$, več kot trikrat več od mase bencina, ker se vsak ogljik veže z dvema kisikoma iz zraka. Za $60\,€$ goriva je to skoraj $1{,}5\,\mathrm{kg}$ $\mathrm{CO_2}$ na evro.« -/
theorem p2_odgovor (a b c d : ℝ) (h : Ohranitev [(a, C8H18), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 28000 = a * (M C8H18 : ℝ)) :
    |c * (M CO2 : ℝ) / 1000 - 86| ≤ 0.5 ∧ 3 * 28 < c * (M CO2 : ℝ) / 1000 ∧ CO2 .C = 1 ∧ CO2 .O = 2 ∧ (40 * 1.50 : ℝ) = 60 ∧
      1.4 < c * (M CO2 : ℝ) / 1000 / 60 ∧ c * (M CO2 : ℝ) / 1000 / 60 < 1.5 := by
  obtain ⟨h1, h2, h3⟩ := (oh_oktan a b c d).1 h
  rw [moktan] at hm; rw [mco2]
  refine ⟨?_, ?_, rfl, rfl, ?_, ?_, ?_⟩ <;> racun

example := p2_odgovor (28000 / 114) (12.5 * (28000 / 114)) (8 * (28000 / 114)) (9 * (28000 / 114))
  ((oh_oktan _ _ _ _).2 (by norm_num)) (by rw [moktan]; norm_num)

/-! ## Primer 3 -/

/-- V 100 g snovi je masa elementa v g enaka odstotku; razmerje množin se pri deljenju z najmanjšo ne spremeni.
trditev: KEM-SS-4/organska-kemija#p3-postopek
besedilo: »V $100\,\mathrm{g}$ snovi: $n = \dfrac{m}{M}$ za vsak element, nato razmerje deliš z najmanjšo množino.« -/
theorem p3_postopek (w m Mr n : ℝ) (hM : 0 < Mr) (hw : w / 100 = m / 100) (hm : m = n * Mr) :
    m = w ∧ n = m / Mr ∧ ∀ x y z : ℝ, y ≠ 0 → z ≠ 0 → (x / z) / (y / z) = x / y :=
  ⟨by linarith, (mnozina _ _ _ hM).1 hm, fun x y z hy hz => by field_simp⟩

example := (p3_postopek 52.2 52.2 12 4.35 (by norm_num) (by norm_num) (by norm_num)).2.2 4.35 13 2.175 (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/organska-kemija#p3-mnozine
besedilo: »Vzamemo $100\,\mathrm{g}$, da so odstotki kar grami: $n(\mathrm{C}) = \dfrac{52{,}2}{12} = 4{,}35\,\mathrm{mol}$, $n(\mathrm{H}) = \dfrac{13{,}0}{1} = 13{,}0\,\mathrm{mol}$, $n(\mathrm{O}) = \dfrac{34{,}8}{16} = 2{,}175\,\mathrm{mol}$.« -/
theorem p3_mnozine (nC nH nO : ℝ) (h1 : 52.2 = nC * 12) (h2 : 13.0 = nH * 1) (h3 : 34.8 = nO * 16) :
    nC = 52.2 / 12 ∧ nC = 4.35 ∧ nH = 13.0 / 1 ∧ nH = 13.0 ∧ nO = 34.8 / 16 ∧ nO = 2.175 := by racun

example := p3_mnozine 4.35 13 2.175 (by norm_num) (by norm_num) (by norm_num)

/-- Najmanjša množina je 2,175; razmerje 2 : 6 : 1 (vodik zaokrožen s 5,98) nima skupnega delitelja.
trditev: KEM-SS-4/organska-kemija#p3-empiricna
besedilo: »Delimo z najmanjšo, $2{,}175$: $\mathrm{C}$: $2{,}00$, $\mathrm{H}$: $5{,}98 \approx 6$, $\mathrm{O}$: $1$. Empirična formula je $\mathrm{C_2H_6O}$.« -/
theorem p3_empiricna (nC nH nO : ℝ) (h1 : 52.2 = nC * 12) (h2 : 13.0 = nH * 1) (h3 : 34.8 = nO * 16) :
    nO = 2.175 ∧ nO < nC ∧ nO < nH ∧ nC / nO = 2.00 ∧ |nH / nO - 5.98| ≤ 0.005 ∧ |nH / nO - 6| ≤ 0.05 ∧ nO / nO = 1 ∧
      C2H6O .C = 2 ∧ C2H6O .H = 6 ∧ C2H6O .O = 1 ∧ Nat.gcd (Nat.gcd 2 6) 1 = 1 := by
  obtain rfl : nC = 4.35 := by linarith
  obtain rfl : nH = 13 := by linarith
  obtain rfl : nO = 2.175 := by linarith
  refine ⟨rfl, ?_, ?_, ?_, ?_, ?_, ?_, rfl, rfl, rfl, rfl⟩ <;> norm_num [abs_le]

example := p3_empiricna 4.35 13 2.175 (by norm_num) (by norm_num) (by norm_num)

/-- Edina formula CₐHᵦO꜀ z molsko maso 46 in izmerjenimi masnimi deleži je C₂H₆O.
trditev: KEM-SS-4/organska-kemija#p3-molekulska
besedilo: »Njena molska masa: $2 \cdot 12 + 6 \cdot 1 + 16 = 46\,\mathrm{g/mol}$, kar je enako izmerjeni, zato je molekulska formula $\mathrm{C_2H_6O}$.« -/
theorem p3_molekulska : 2 * 12 + 6 * 1 + 16 = 46 ∧ M C2H6O = 46 ∧
    ∀ a b c : ℕ, (12 * a + b + 16 * c = 46 ∧ |12 * (a : ℝ) / 46 - 0.522| ≤ 0.0005 ∧ |(b : ℝ) / 46 - 0.130| ≤ 0.0005 ∧
      |16 * (c : ℝ) / 46 - 0.348| ≤ 0.0005) ↔ a = 2 ∧ b = 6 ∧ c = 1 := by
  refine ⟨rfl, rfl, fun a b c => ⟨?_, ?_⟩⟩
  · rintro ⟨h, h1, h2, h3⟩
    have ha : a ≤ 3 := by omega
    have hc : c ≤ 2 := by omega
    rw [abs_le] at h1 h3
    have a2 : a = 2 := by
      interval_cases a <;> first | rfl | (exfalso; norm_num at h1)
    have c1 : c = 1 := by
      interval_cases c <;> first | rfl | (exfalso; norm_num at h3)
    omega
  · rintro ⟨rfl, rfl, rfl⟩; norm_num [abs_le]

/-! ## Primer 4 -/

/-- trditev: KEM-SS-4/organska-kemija#p4-enacba
besedilo: »$\mathrm{CH_3COOH + CH_3CH_2OH} \rightleftharpoons \mathrm{CH_3COOCH_2CH_3 + H_2O}$, $n(\text{ester}) = n(\text{kislina})$, $m = n \cdot M$« -/
theorem p4_enacba (a b c d m Me : ℝ) (hM : 0 < Me) (hn : c = m / Me) (h : Ohranitev [(a, C2H4O2), (b, C2H6O)] [(c, C4H8O2), (d, H2O)]) :
    Urejena [(1, C2H4O2), (1, C2H6O)] [(1, C4H8O2), (1, H2O)] ∧ c = a ∧ m = c * Me :=
  ⟨by intro e; cases e <;> rfl, ((oh_ester a b c d).1 h).2.1, (mnozina _ _ _ hM).2 hn⟩

example := p4_enacba 1 1 1 1 88 88 (by norm_num) (by norm_num) ((oh_ester _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/organska-kemija#p4-kislina
besedilo: »$n(\mathrm{CH_3COOH}) = \dfrac{6{,}0\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0{,}10\,\mathrm{mol}$.« -/
theorem p4_kislina (n : ℝ) (h : 6.0 = n * (M C2H4O2 : ℝ)) : M C2H4O2 = 60 ∧ n = 6.0 / 60 ∧ n = 0.10 := by
  rw [show (M C2H4O2 : ℝ) = 60 by exact_mod_cast (rfl : M C2H4O2 = 60)] at h
  refine ⟨rfl, ?_, ?_⟩ <;> racun

/-- pomozno -/
theorem mkisl : (M C2H4O2 : ℝ) = 60 := by exact_mod_cast (rfl : M C2H4O2 = 60)

example := p4_kislina 0.10 (by rw [mkisl]; norm_num)

/-- Porabljena kislina `a` ne preseže zaloge, zato je estra največ 0,10 mol.
trditev: KEM-SS-4/organska-kemija#p4-najvec
besedilo: »Razmerje v enačbi je $1 : 1$, zato največ $0{,}10\,\mathrm{mol}$ estra.« -/
theorem p4_najvec (zaloga : ℝ) (hz : zaloga = 0.10) :
    IsGreatest {c : ℝ | ∃ a b d, a ≤ zaloga ∧ Ohranitev [(a, C2H4O2), (b, C2H6O)] [(c, C4H8O2), (d, H2O)]} 0.10 := by
  subst hz
  refine ⟨⟨0.10, 0.10, 0.10, le_rfl, (oh_ester _ _ _ _).2 (by norm_num)⟩, ?_⟩
  rintro c ⟨a, b, d, ha, h⟩
  have := ((oh_ester a b c d).1 h).2.1
  linarith

example := p4_najvec 0.10 rfl

/-- trditev: KEM-SS-4/organska-kemija#p4-masa
besedilo: »$M = 4 \cdot 12 + 8 \cdot 1 + 2 \cdot 16 = 88\,\mathrm{g/mol}$, $m = 0{,}10\,\mathrm{mol} \cdot 88\,\mathrm{g/mol} = 8{,}8\,\mathrm{g}$« -/
theorem p4_masa (m : ℝ) (h : 0.10 = m / (M C4H8O2 : ℝ)) :
    M C4H8O2 = 4 * 12 + 8 * 1 + 2 * 16 ∧ M C4H8O2 = 88 ∧ m = 0.10 * 88 ∧ m = 8.8 := by
  rw [show (M C4H8O2 : ℝ) = 88 by exact_mod_cast (rfl : M C4H8O2 = 88)] at h
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> linarith

example := p4_masa 8.8 (by rw [show (M C4H8O2 : ℝ) = 88 by exact_mod_cast (rfl : M C4H8O2 = 88)]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- trditev: KEM-SS-4/organska-kemija#koeficient-pri-gorenju
besedilo: »Iz enega mola oktana ne nastane en mol $\mathrm{CO_2}$, ampak osem. Število molov $\mathrm{CO_2}$ je število ogljikov krat množina goriva.« -/
theorem koeficient_pri_gorenju :
    (∀ b c d : ℝ, Ohranitev [(1, C8H18), (b, O2)] [(c, CO2), (d, H2O)] → c = 8 ∧ c ≠ 1) ∧
    ∀ (f : Snov) (a b c d : ℝ), Ohranitev [(a, f), (b, O2)] [(c, CO2), (d, H2O)] → c = (f .C : ℝ) * a := by
  refine ⟨fun b c d h => ?_, gorenje⟩
  have := ((oh_oktan 1 b c d).1 h).1
  constructor
  · linarith
  · intro k; linarith

example := koeficient_pri_gorenju.1 12.5 8 9 ((oh_oktan _ _ _ _).2 (by norm_num))

example := koeficient_pri_gorenju.2 CH4 1 2 1 2 ((oh_metan _ _ _ _).2 (by norm_num))

/-- Ogljikovodiki brez obročev: same enojne vezi 2n + 2, ena dvojna 2n, ena trojna 2n − 2 vodikov.
trditev: KEM-SS-4/organska-kemija#povzetek-formule
besedilo: »Alkani $\mathrm{C_nH_{2n+2}}$ (nasičeni), alkeni $\mathrm{C_nH_{2n}}$, alkini $\mathrm{C_nH_{2n-2}}$ (nenasičeni); formule veljajo za molekule brez obročev.« -/
theorem povzetek_formule (n : ℕ) :
    vodikov (n + 1) (List.replicate n 1) = 2 * (n + 1 : ℕ) + 2 ∧ vodikov (n + 2) (2 :: List.replicate n 1) = 2 * (n + 2 : ℕ) ∧
      vodikov (n + 2) (3 :: List.replicate n 1) = 2 * (n + 2 : ℕ) - 2 ∧
      vodikov (n + 2) (3 :: List.replicate n 1) < vodikov (n + 2) (2 :: List.replicate n 1) ∧
      vodikov (n + 2) (2 :: List.replicate n 1) < vodikov (n + 2) (List.replicate (n + 1) 1) := by
  have a := splosne_formule.1 n
  have b := splosne_formule.2.2.1 n _ (List.Perm.refl _)
  have c := splosne_formule.2.2.2 n _ (List.Perm.refl _)
  have d := splosne_formule.1 (n + 1)
  refine ⟨a, b, c, by rw [b, c]; omega, ?_⟩
  rw [b, d]; push_cast; omega

/-- trditev: KEM-SS-4/organska-kemija#povzetek-gorenje
besedilo: »pri gorenju $n(\mathrm{CO_2})$ = število C krat $n(\text{gorivo})$.« -/
theorem povzetek_gorenje (f : Snov) (a b c d : ℝ) (h : Ohranitev [(a, f), (b, O2)] [(c, CO2), (d, H2O)]) : c = (f .C : ℝ) * a :=
  gorenje f a b c d h

example := povzetek_gorenje CH4 1 2 1 2 ((oh_metan _ _ _ _).2 (by norm_num))

/-! ## Korak za korakom -/

/-- trditev: KEM-SS-4/organska-kemija#kis-mnozine
besedilo: »Pretvori v mole: $\dfrac{40{,}0}{12} \approx 3{,}33$, $\dfrac{6{,}7}{1} = 6{,}7$, $\dfrac{53{,}3}{16} \approx 3{,}33$.« -/
theorem kis_mnozine (nC nH nO : ℝ) (h1 : 40.0 = nC * 12) (h2 : 6.7 = nH * 1) (h3 : 53.3 = nO * 16) :
    nC = 40.0 / 12 ∧ |nC - 3.33| ≤ 0.005 ∧ nH = 6.7 / 1 ∧ nH = 6.7 ∧ nO = 53.3 / 16 ∧ |nO - 3.33| ≤ 0.005 := by racun

example := kis_mnozine (40 / 12) 6.7 (53.3 / 16) (by norm_num) (by norm_num) (by norm_num)

/-- Količniki z 3,33: 1 : 2,0 : 1.
trditev: KEM-SS-4/organska-kemija#kis-empiricna
besedilo: »Deli z najmanjšo ($3{,}33$): $1 : 2{,}0 : 1$. Empirična formula je $\mathrm{CH_2O}$ z $M = 30\,\mathrm{g/mol}$.« -/
theorem kis_empiricna (nC nH nO : ℝ) (h1 : 40.0 = nC * 12) (h2 : 6.7 = nH * 1) (h3 : 53.3 = nO * 16) :
    |nC / 3.33 - 1| ≤ 0.005 ∧ |nH / 3.33 - 2.0| ≤ 0.05 ∧ |nO / 3.33 - 1| ≤ 0.005 ∧
      CH2O .C = 1 ∧ CH2O .H = 2 ∧ CH2O .O = 1 ∧ M CH2O = 30 := by
  obtain rfl : nC = 40 / 12 := by linarith
  obtain rfl : nH = 6.7 := by linarith
  obtain rfl : nO = 53.3 / 16 := by linarith
  refine ⟨?_, ?_, ?_, rfl, rfl, rfl, rfl⟩ <;> norm_num [abs_le]

example := kis_empiricna (40 / 12) 6.7 (53.3 / 16) (by norm_num) (by norm_num) (by norm_num)

/-- Večkratnik empirične formule z molsko maso 60 je dvojni.
trditev: KEM-SS-4/organska-kemija#kis-molekulska
besedilo: »Primerjaj z molsko maso: $\dfrac{60}{30} = 2$, zato vse indekse pomnoži z $2$: $\mathrm{C_2H_4O_2}$.« -/
theorem kis_molekulska (k : ℕ) : 60 / 30 = 2 ∧ (M (k • CH2O) = 60 ↔ k = 2) ∧ 2 • CH2O = C2H4O2 := by
  refine ⟨rfl, ?_, by funext e; cases e <;> rfl⟩
  have : M (k • CH2O) = 30 * k := by simp [M, vsi, Ar, CH2O]; ring
  rw [this]; omega

/-! ## Preveri se -/

/-- trditev: KEM-SS-4/organska-kemija#kviz4-tri
besedilo: »Iz ene molekule propana nastanejo tri molekule $\mathrm{CO_2}$, ne ena. Upoštevaj koeficient.« -/
theorem kviz4_tri : Urejena [(1, C3H8), (5, O2)] [(3, CO2), (4, H2O)] ∧ C3H8 .C = 3 * CO2 .C ∧
    ∀ b c d : ℝ, Ohranitev [(1, C3H8), (b, O2)] [(c, CO2), (d, H2O)] → c = 3 ∧ c ≠ 1 := by
  refine ⟨by intro e; cases e <;> rfl, rfl, fun b c d h => ?_⟩
  have := ((oh_propan 1 b c d).1 h).1
  constructor
  · linarith
  · intro k; linarith

example := kviz4_tri.2.2 5 3 4 ((oh_propan _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/organska-kemija#kviz4-en-mol
besedilo: »To velja za en mol propana. Tu ga je $2{,}0\,\mathrm{mol}$, zato pomnoži še z $2$.« -/
theorem kviz4_en_mol (a b c d : ℝ) (h : Ohranitev [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)]) :
    (a = 1 → c = 3.0) ∧ (a = 2.0 → c = 2 * 3.0 ∧ c ≠ 3.0) := by
  have := ((oh_propan a b c d).1 h).1
  refine ⟨fun k => by linarith, fun k => ⟨by linarith, fun k2 => ?_⟩⟩
  norm_num at k k2; linarith

example := kviz4_en_mol 1 5 3 4 ((oh_propan _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/organska-kemija#kviz4-kisik
besedilo: »To je množina porabljenega kisika ($5 \cdot 2{,}0$), ne nastalega $\mathrm{CO_2}$.« -/
theorem kviz4_kisik (b c d : ℝ) (h : Ohranitev [(2, C3H8), (b, O2)] [(c, CO2), (d, H2O)]) : b = 5 * 2.0 ∧ b = 10 ∧ c ≠ 10 := by
  obtain ⟨h1, h2, h3⟩ := (oh_propan 2 b c d).1 h
  racun

example := kviz4_kisik 10 6 8 ((oh_propan _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/organska-kemija#kviz4
besedilo: »$n(\mathrm{CO_2}) = 3 \cdot n(\mathrm{C_3H_8}) = 3 \cdot 2{,}0\,\mathrm{mol} = 6{,}0\,\mathrm{mol}$.« -/
theorem kviz4 (a b c d : ℝ) (h : Ohranitev [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)]) (ha : a = 2.0) :
    c = 3 * a ∧ c = 3 * 2.0 ∧ c = 6.0 := by
  have h1 := ((oh_propan a b c d).1 h).1
  subst ha; racun

example := kviz4 2 10 6 8 ((oh_propan _ _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz5-obrnjeno
besedilo: »To je $\dfrac{M}{m}$, obrnjeno deljenje. Pravilno je $n = \dfrac{m}{M}$.« -/
theorem kviz5_obrnjeno (n m Mr : ℝ) (hM : 0 < Mr) (h : m = n * Mr) : n = m / Mr ∧ (60 : ℝ) / 30 = 2.0 ∧ (60 : ℝ) / 30 ≠ 30 / 60 :=
  ⟨(mnozina _ _ _ hM).1 h, by norm_num, by norm_num⟩

example := kviz5_obrnjeno 0.5 30 60 (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz5-mnozenje
besedilo: »To je $m \cdot M$. Masa se z molsko maso deli, ne množi.« -/
theorem kviz5_mnozenje (n : ℝ) (h : 30 = n * (M C2H4O2 : ℝ)) : (30 : ℝ) * 60 = 1800 ∧ n = 30 / 60 ∧ n ≠ 30 * 60 := by
  rw [mkisl] at h
  refine ⟨by norm_num, by linarith, fun k => ?_⟩
  linarith

example := kviz5_mnozenje 0.5 (by rw [mkisl]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz5
besedilo: »$n = \dfrac{m}{M} = \dfrac{30\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0{,}50\,\mathrm{mol}$; cena ne vpliva na račun.« -/
theorem kviz5 (n : ℝ) (h : 30 = n * (M C2H4O2 : ℝ)) : n = 30 / 60 ∧ n = 0.50 := by
  rw [mkisl] at h; racun

example := kviz5 0.5 (by rw [mkisl]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz6-empiricna
besedilo: »To velja za empirično formulo $\mathrm{CH_2}$. Molekulsko dobiš, ko z $M$ izračunaš, kolikokrat je empirična enota v molekuli.« -/
theorem kviz6_empiricna (k : ℕ) : CH2 .C = 1 ∧ M (k • CH2) = 14 * k ∧ (M (k • CH2) = 42 ↔ k = 3) := by
  have : M (k • CH2) = 14 * k := by simp [M, vsi, Ar, CH2]; ring
  exact ⟨rfl, this, by rw [this]; omega⟩

/-- trditev: KEM-SS-4/organska-kemija#kviz6-delez
besedilo: »Masni delež si delil z $12$ in dobil le razmerje množin v $100\,\mathrm{g}$, ne število atomov v molekuli.« -/
theorem kviz6_delez : |85.7 / 12 - (7 : ℝ)| ≤ 0.5 ∧ |85.7 / 12 / 14.3 - (1 / 2 : ℝ)| ≤ 0.005 ∧ C3H6 .C = 3 := by
  refine ⟨by racun, by racun, rfl⟩

/-- Edini ogljikovodik CₐHᵦ z molsko maso 42 in izmerjenim deležem ogljika je C₃H₆.
trditev: KEM-SS-4/organska-kemija#kviz6
besedilo: »V $100\,\mathrm{g}$: $n(\mathrm{C}) = \dfrac{85{,}7}{12} \approx 7{,}14\,\mathrm{mol}$, $n(\mathrm{H}) = 14{,}3\,\mathrm{mol}$; razmerje $1 : 2$, empirična formula $\mathrm{CH_2}$ ($14\,\mathrm{g/mol}$). $\dfrac{42}{14} = 3$, molekula je $\mathrm{C_3H_6}$.« -/
theorem kviz6 (nC nH : ℝ) (h1 : 85.7 = nC * 12) (h2 : 14.3 = nH * 1) :
    nC = 85.7 / 12 ∧ |nC - 7.14| ≤ 0.005 ∧ nH = 14.3 ∧ |nH / nC - 2| ≤ 0.005 ∧ M CH2 = 14 ∧ 42 / 14 = 3 ∧ 3 • CH2 = C3H6 ∧
      ∀ a b : ℕ, (12 * a + b = 42 ∧ |12 * (a : ℝ) / 42 - 0.857| ≤ 0.0005) ↔ a = 3 ∧ b = 6 := by
  obtain rfl : nC = 85.7 / 12 := by linarith
  obtain rfl : nH = 14.3 := by linarith
  refine ⟨rfl, by racun, rfl, by racun, rfl, rfl, by funext e; cases e <;> rfl, fun a b => ⟨?_, ?_⟩⟩
  · rintro ⟨h, h3⟩
    have ha : a ≤ 3 := by omega
    rw [abs_le] at h3
    have a3 : a = 3 := by
      interval_cases a <;> first | rfl | (exfalso; norm_num at h3)
    omega
  · rintro ⟨rfl, rfl⟩; norm_num [abs_le]

example := kviz6 (85.7 / 12) 14.3 (by norm_num) (by norm_num)

/-- pomozno -/
theorem mmetan : (M CH4 : ℝ) = 16 := by exact_mod_cast (rfl : M CH4 = 16)

/-- Brez koeficienta 2 dobiš 11,2 L.
trditev: KEM-SS-4/organska-kemija#kviz7-koeficient
besedilo: »Pozabil si na koeficient $2$: en mol metana porabi dva mola kisika.« -/
theorem kviz7_koeficient (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 8.0 = a * (M CH4 : ℝ)) :
    b = 2 * a ∧ a * 22.4 = 11.2 ∧ b * 22.4 ≠ 11.2 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  rw [mmetan] at hm
  obtain rfl : a = 0.5 := by linarith
  subst h3; norm_num

example := kviz7_koeficient 0.5 1 0.5 1 ((oh_metan _ _ _ _).2 (by norm_num)) (by rw [mmetan]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz7-moli
besedilo: »To je množina kisika v molih. Pomnoži jo z molsko prostornino.« -/
theorem kviz7_moli (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 8.0 = a * (M CH4 : ℝ)) :
    b = 1 ∧ b * 22.4 = 22.4 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  rw [mmetan] at hm
  constructor <;> linarith

example := kviz7_moli 0.5 1 0.5 1 ((oh_metan _ _ _ _).2 (by norm_num)) (by rw [mmetan]; norm_num)

/-- trditev: KEM-SS-4/organska-kemija#kviz7
besedilo: »$n(\mathrm{CH_4}) = 0{,}50\,\mathrm{mol}$, $n(\mathrm{O_2}) = 1{,}0\,\mathrm{mol}$, $V = 1{,}0\,\mathrm{mol} \cdot 22{,}4\,\mathrm{L/mol} = 22{,}4\,\mathrm{L}$.« -/
theorem kviz7 (a b c d V : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 8.0 = a * (M CH4 : ℝ))
    (hV : V / b = 22.4) : a = 0.50 ∧ b = 1.0 ∧ V = 1.0 * 22.4 ∧ V = 22.4 := by
  have k := (kviz7_moli a b c d h hm).1
  rw [mmetan] at hm
  subst k; racun

example := kviz7 0.5 1 0.5 1 22.4 ((oh_metan _ _ _ _).2 (by norm_num)) (by rw [mmetan]; norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_4.OrganskaKemija
