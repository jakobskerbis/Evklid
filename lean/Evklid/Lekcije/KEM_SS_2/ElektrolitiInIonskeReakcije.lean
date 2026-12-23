/-
vir: content/lessons/KEM-SS-2/elektroliti-in-ionske-reakcije.md
sha256: bfc3fcd001b34afc09ba15036d2879466745cc8fad72892b27a6cf787c9de4ed
Model: delec je preslikava elementov v število atomov skupaj z nabojem `q`; enačba je urejena, če ohranja atome vsakega elementa in
skupni naboj; oznake stanj (aq), (s), (g) so izpuščene. Pravila topnosti iz lekcije so tabela `topnost` (kation, anion). Množine so
v mol, prostornine v L, koncentracije v mol/L, mase v g, konstante brez enote; pOH = −log₁₀[OH⁻], pH = 14 − pOH pri 25 °C. Za raztopino
šibke baze vzamemo približek lekcije [OH⁻]² = K_b · c. Zaokrožene vrednosti (≈; 0,396; 0,00600; 2,59; 1,43;
5,6·10⁻¹⁰; 7,5·10⁻⁶; 8,9; 2,1·10⁻⁴; 2,2·10⁻⁸), so dokazane z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: katera snov prevaja tok in kako močan je elektrolit, da reakcije in oborine res nastanejo, pravila topnosti in konstante
(podatki), protoliza ionov soli in lakmus (izkustvo), imena kislin in soli, slike čaš (dokazano je le štetje iz opisa).
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.ElektrolitiInIonskeReakcije

/-- Elementi in naboj `q`. -/
inductive El | H | C | N | O | Na | S | Cl | Ca | Fe | Ag | Ba | q

/-- Delec (molekula, formulska enota ali ion): število atomov vsakega elementa in naboj `q`. -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa (oziroma skupni naboj pri `q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak skupni naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Delec Ag1: Ag:1,q:1. -/
def Ag1 : Snov | .Ag => 1 | .q => 1 | _ => 0
/-- Delec Cl1: Cl:1,q:-1. -/
def Cl1 : Snov | .Cl => 1 | .q => -1 | _ => 0
/-- Delec AgCl: Ag:1,Cl:1. -/
def AgCl : Snov | .Ag => 1 | .Cl => 1 | _ => 0
/-- Delec NO3: N:1,O:3,q:-1. -/
def NO3 : Snov | .N => 1 | .O => 3 | .q => -1 | _ => 0
/-- Delec Na1: Na:1,q:1. -/
def Na1 : Snov | .Na => 1 | .q => 1 | _ => 0
/-- Delec AgNO3: Ag:1,N:1,O:3. -/
def AgNO3 : Snov | .Ag => 1 | .N => 1 | .O => 3 | _ => 0
/-- Delec NaCl: Na:1,Cl:1. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Delec NaNO3: Na:1,N:1,O:3. -/
def NaNO3 : Snov | .Na => 1 | .N => 1 | .O => 3 | _ => 0
/-- Delec CO3: C:1,O:3,q:-2. -/
def CO3 : Snov | .C => 1 | .O => 3 | .q => -2 | _ => 0
/-- Delec H3O: H:3,O:1,q:1. -/
def H3O : Snov | .H => 3 | .O => 1 | .q => 1 | _ => 0
/-- Delec CO2: C:1,O:2. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec OH: O:1,H:1,q:-1. -/
def OH : Snov | .O => 1 | .H => 1 | .q => -1 | _ => 0
/-- Delec NH4: N:1,H:4,q:1. -/
def NH4 : Snov | .N => 1 | .H => 4 | .q => 1 | _ => 0
/-- Delec NH3: N:1,H:3. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Delec Ac: C:2,H:3,O:2,q:-1. -/
def Ac : Snov | .C => 2 | .H => 3 | .O => 2 | .q => -1 | _ => 0
/-- Delec HAc: C:2,H:4,O:2. -/
def HAc : Snov | .C => 2 | .H => 4 | .O => 2 | _ => 0
/-- Delec HCO3: H:1,C:1,O:3,q:-1. -/
def HCO3 : Snov | .H => 1 | .C => 1 | .O => 3 | .q => -1 | _ => 0
/-- Delec H2CO3: H:2,C:1,O:3. -/
def H2CO3 : Snov | .H => 2 | .C => 1 | .O => 3 | _ => 0
/-- Delec Ba2: Ba:1,q:2. -/
def Ba2 : Snov | .Ba => 1 | .q => 2 | _ => 0
/-- Delec SO4: S:1,O:4,q:-2. -/
def SO4 : Snov | .S => 1 | .O => 4 | .q => -2 | _ => 0
/-- Delec BaSO4: Ba:1,S:1,O:4. -/
def BaSO4 : Snov | .Ba => 1 | .S => 1 | .O => 4 | _ => 0
/-- Delec BaCl2: Ba:1,Cl:2. -/
def BaCl2 : Snov | .Ba => 1 | .Cl => 2 | _ => 0
/-- Delec Na2SO4: Na:2,S:1,O:4. -/
def Na2SO4 : Snov | .Na => 2 | .S => 1 | .O => 4 | _ => 0
/-- Delec Fe2: Fe:1,q:2. -/
def Fe2 : Snov | .Fe => 1 | .q => 2 | _ => 0
/-- Delec S2: S:1,q:-2. -/
def S2 : Snov | .S => 1 | .q => -2 | _ => 0
/-- Delec FeS: Fe:1,S:1. -/
def FeS : Snov | .Fe => 1 | .S => 1 | _ => 0
/-- Delec CaCO3: Ca:1,C:1,O:3. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Delec HCl: H:1,Cl:1. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Delec CaCl2: Ca:1,Cl:2. -/
def CaCl2 : Snov | .Ca => 1 | .Cl => 2 | _ => 0
/-- Delec Ca2: Ca:1,q:2. -/
def Ca2 : Snov | .Ca => 1 | .q => 2 | _ => 0
/-- Delec H1: H:1,q:1. -/
def H1 : Snov | .H => 1 | .q => 1 | _ => 0
/-- Delec H2SO4: H:2,S:1,O:4. -/
def H2SO4 : Snov | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Delec HSO4: H:1,S:1,O:4,q:-1. -/
def HSO4 : Snov | .H => 1 | .S => 1 | .O => 4 | .q => -1 | _ => 0
/-- Delec NH4NO3: N:2,H:4,O:3. -/
def NH4NO3 : Snov | .N => 2 | .H => 4 | .O => 3 | _ => 0

/-! ## Razlaga -/

/-- Molekulska enačba AgNO₃ + NaCl → AgCl + NaNO₃ (leva stran je v prejšnji vrstici lekcije) je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#molekulska-enacba
besedilo: »$$\mathrm{\rightarrow AgCl(s) + NaNO_3(aq)}$$« -/
theorem molekulska_enacba : Urejena [(1, AgNO3), (1, NaCl)] [(1, AgCl), (1, NaNO3)] := by
  intro e; cases e <;> rfl

/-- Ionska enačba Ag⁺ + NO₃⁻ + Na⁺ + Cl⁻ → AgCl + Na⁺ + NO₃⁻: atomi in naboj (0) se ujemajo.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#ionska-enacba
besedilo: »$$\mathrm{\rightarrow AgCl(s) + Na^+(aq) + NO_3^-(aq)}$$« -/
theorem ionska_enacba : Urejena [(1, Ag1), (1, NO3), (1, Na1), (1, Cl1)] [(1, AgCl), (1, Na1), (1, NO3)] := by
  intro e; cases e <;> rfl

/-- Izpust iste skupine ionov `O` na obeh straneh ne spremeni urejenosti; tako ostane Ag⁺ + Cl⁻ → AgCl.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#iona-opazovalca
besedilo: »Ko ju izpustimo, ostane **skrajšana ionska enačba**:« -/
theorem iona_opazovalca : (∀ L D O : List (ℤ × Snov), Urejena (O ++ L) (O ++ D) ↔ Urejena L D) ∧
    Urejena ([(1, Na1), (1, NO3)] ++ [(1, Ag1), (1, Cl1)]) ([(1, Na1), (1, NO3)] ++ [(1, AgCl)]) ∧
    Urejena [(1, Ag1), (1, Cl1)] [(1, AgCl)] := by
  have h : ∀ L D O : List (ℤ × Snov), Urejena (O ++ L) (O ++ D) ↔ Urejena L D := fun L D O => by
    simp [Urejena, skupaj]
  have k : Urejena [(1, Ag1), (1, Cl1)] [(1, AgCl)] := by intro e; cases e <;> rfl
  exact ⟨h, (h _ _ _).2 k, k⟩

/-- Skrajšana ionska enačba za srebrov klorid je urejena, naboj je na obeh straneh 0.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#skrajsana-enacba
besedilo: »$$\mathrm{Ag^+(aq) + Cl^-(aq) \rightarrow AgCl(s)}$$« -/
theorem skrajsana_enacba : Urejena [(1, Ag1), (1, Cl1)] [(1, AgCl)] := by
  intro e; cases e <;> rfl

/-- Oborina: Ag⁺ + Cl⁻ → AgCl; koeficienta sta v vsaki urejeni enačbi enaka.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#razlog-oborina
besedilo: »$\mathrm{Ag^+ + Cl^- \rightarrow AgCl(s)}$« -/
theorem razlog_oborina (a b c : ℤ) : Urejena [(a, Ag1), (b, Cl1)] [(c, AgCl)] ↔ a = c ∧ b = c := by
  constructor
  · intro h
    have h1 := h .Ag
    have h2 := h .Cl
    simp [skupaj, Ag1, Cl1, AgCl] at h1 h2
    exact ⟨h1, h2⟩
  · rintro ⟨rfl, rfl⟩ e; cases e <;> simp [skupaj, Ag1, Cl1, AgCl]

/-- Plin: CO₃²⁻ + 2 H₃O⁺ → CO₂ + 3 H₂O; naboj −2 + 2 = 0.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#razlog-plin
besedilo: »$\mathrm{CO_3^{2-} + 2\,H_3O^+}$ $\mathrm{\rightarrow CO_2(g) + 3\,H_2O}$« -/
theorem razlog_plin : Urejena [(1, CO3), (2, H3O)] [(1, CO2), (3, H2O)] := by
  intro e; cases e <;> rfl

/-- Voda: H₃O⁺ + OH⁻ → 2 H₂O.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#razlog-voda
besedilo: »$\mathrm{H_3O^+ + OH^- \rightarrow 2\,H_2O}$« -/
theorem razlog_voda : Urejena [(1, H3O), (1, OH)] [(2, H2O)] := by
  intro e; cases e <;> rfl

/-- Kationi iz pravil topnosti. -/
inductive Kation | Na | K | NH4 | Ag | Pb | Ba | Ca | Fe
/-- Anioni iz pravil topnosti. -/
inductive Anion | NO3 | Ac | Cl | Br | I | SO4 | CO3 | PO4 | S | OH
/-- Topnost soli ali hidroksida. -/
inductive Topnost | topna | slabo | netopna
  deriving DecidableEq

/-- Pravila topnosti iz lekcije. -/
def topnost : Kation → Anion → Topnost
  | .Na, _ | .K, _ | .NH4, _ => .topna
  | _, .NO3 | _, .Ac => .topna
  | .Ag, .Cl | .Ag, .Br | .Ag, .I | .Pb, .Cl | .Pb, .Br | .Pb, .I => .netopna
  | _, .Cl | _, .Br | _, .I => .topna
  | .Ba, .SO4 | .Pb, .SO4 => .netopna
  | .Ca, .SO4 => .slabo
  | _, .SO4 => .topna
  | .Ba, .OH => .topna
  | .Ca, .OH => .slabo
  | _, _ => .netopna

/-- Pri mešanju NaCl in KNO₃ so po pravilih vse štiri možne kombinacije ionov topne, oborine ni.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#brez-oborine
besedilo: »na primer pri mešanju raztopin $\mathrm{NaCl}$ in $\mathrm{KNO_3}$« -/
theorem brez_oborine : topnost .Na .Cl = .topna ∧ topnost .K .NO3 = .topna ∧ topnost .Na .NO3 = .topna ∧
    topnost .K .Cl = .topna := by decide

/-- K₂SO₄ in NaNO₃: novi kombinaciji KNO₃ in Na₂SO₄ sta topni; vsi nitrati in vse soli natrija so topni.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kalijev-sulfat
besedilo: »Novi kombinaciji sta $\mathrm{KNO_3}$ in $\mathrm{Na_2SO_4}$, obe topni (nitrati in soli natrija so vedno topni).« -/
theorem kalijev_sulfat : topnost .K .NO3 = .topna ∧ topnost .Na .SO4 = .topna ∧ (∀ k, topnost k .NO3 = .topna) ∧
    ∀ a, topnost .Na a = .topna := by
  refine ⟨rfl, rfl, fun k => by cases k <;> rfl, fun a => by cases a <;> rfl⟩

/-- H₂SO₄ odda en proton (nastane HSO₄⁻ z nabojem −1), odda oba (nastane SO₄²⁻ z nabojem −2).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#hidrogensulfat
besedilo: »$\mathrm{H_2SO_4}$ odda en proton in nastane **hidrogensulfatni ion** $\mathrm{HSO_4^-}$, odda oba in nastane sulfatni ion $\mathrm{SO_4^{2-}}$.« -/
theorem hidrogensulfat : Urejena [(1, H2SO4)] [(1, HSO4), (1, H1)] ∧ Urejena [(1, H2SO4)] [(1, SO4), (2, H1)] ∧
    HSO4 .q = -1 ∧ SO4 .q = -2 := by
  refine ⟨?_, ?_, rfl, rfl⟩ <;> intro e <;> cases e <;> rfl

/-- Amonijev ion in voda: NH₄⁺ + H₂O ⇌ NH₃ + H₃O⁺ je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#amonijev-ion
besedilo: »$$\mathrm{NH_4^+ + H_2O \rightleftharpoons NH_3 + H_3O^+}$$« -/
theorem amonijev_ion : Urejena [(1, NH4), (1, H2O)] [(1, NH3), (1, H3O)] := by
  intro e; cases e <;> rfl

/-- Acetatni ion in voda: CH₃COO⁻ + H₂O ⇌ CH₃COOH + OH⁻ (leva stran je v prejšnji vrstici lekcije) je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#acetatni-ion
besedilo: »$$\mathrm{\rightleftharpoons CH_3COOH + OH^-}$$« -/
theorem acetatni_ion : Urejena [(1, Ac), (1, H2O)] [(1, HAc), (1, OH)] := by
  intro e; cases e <;> rfl

/-- pOH. -/
noncomputable def pOH (oh : ℝ) : ℝ := -Real.logb 10 oh
/-- pH pri 25 °C. -/
noncomputable def pH (oh : ℝ) : ℝ := 14 - pOH oh
/-- Ionski produkt vode pri 25 °C. -/
noncomputable def Kw : ℝ := 1.0 * 10 ^ (-14 : ℤ)

/-- Meji za pOH iz celih potenc.
pomozno -/
theorem pOH_meji (x : ℝ) (q r : ℕ) (a b : ℤ) (hx : 0 < x) (hq : 0 < q) (hr : 0 < r) (h1 : x ^ q < (10 : ℝ) ^ (-a))
    (h2 : (10 : ℝ) ^ (-b) < x ^ r) : (a : ℝ) / q < pOH x ∧ pOH x < (b : ℝ) / r := by
  have l : ∀ n : ℤ, Real.logb 10 ((10 : ℝ) ^ n) = n := fun n => by
    rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]
  have k1 := (Real.logb_lt_logb_iff (by norm_num : (1 : ℝ) < 10) (pow_pos hx q) (zpow_pos (by norm_num) _)).2 h1
  have k2 := (Real.logb_lt_logb_iff (by norm_num : (1 : ℝ) < 10) (zpow_pos (by norm_num) _) (pow_pos hx r)).2 h2
  rw [l, Real.logb_pow] at k1 k2
  push_cast at k1 k2
  unfold pOH
  rw [div_lt_iff₀ (by exact_mod_cast hq), lt_div_iff₀ (by exact_mod_cast hr)]
  constructor <;> linarith

/-- Pri `[H₃O⁺][OH⁻] = K_w` je [OH⁻] > [H₃O⁺] natanko tedaj, ko je pH nad 7; enačba CO₃²⁻ + H₂O → HCO₃⁻ + OH⁻ je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#soda-bazicna
besedilo: »Od vode ostane ion $\mathrm{OH^-}$, zato je $[\mathrm{OH^-}] > [\mathrm{H_3O^+}]$ in pH nad $7$.« -/
theorem soda_bazicna (h oh : ℝ) (ho : 0 < oh) (hK : h * oh = Kw) :
    (h < oh ↔ 7 < pH oh) ∧ Urejena [(1, CO3), (1, H2O)] [(1, HCO3), (1, OH)] := by
  refine ⟨?_, by intro e; cases e <;> rfl⟩
  have h7 : Real.logb 10 ((10 : ℝ) ^ (-7 : ℤ)) = -7 := by
    rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne']; norm_num
  have h1 : 7 < pH oh ↔ (10 : ℝ) ^ (-7 : ℤ) < oh := by
    rw [← Real.logb_lt_logb_iff (by norm_num : (1 : ℝ) < 10) (zpow_pos (by norm_num) _) ho, h7]
    unfold pH pOH; constructor <;> intro h <;> linarith
  have h2 : (10 : ℝ) ^ (-7 : ℤ) * (10 : ℝ) ^ (-7 : ℤ) = h * oh := by rw [hK, Kw]; norm_num
  have h3 : (0 : ℝ) < (10 : ℝ) ^ (-7 : ℤ) := by positivity
  rw [h1]
  constructor
  · intro k; by_contra c
    nlinarith [not_lt.1 c]
  · intro k; by_contra c
    nlinarith [not_lt.1 c]

example := soda_bazicna (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) (by positivity) (by norm_num [Kw])

/-- Karbonatni ion in voda: CO₃²⁻ + H₂O ⇌ HCO₃⁻ + OH⁻ je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#karbonatni-ion
besedilo: »$$\mathrm{CO_3^{2-} + H_2O \rightleftharpoons HCO_3^- + OH^-}$$« -/
theorem karbonatni_ion : Urejena [(1, CO3), (1, H2O)] [(1, HCO3), (1, OH)] := by
  intro e; cases e <;> rfl

/-- HCO₃⁻ kot kislina: urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#hidrogenkarbonat-kislina
besedilo: »$$\mathrm{HCO_3^- + H_2O \rightleftharpoons CO_3^{2-} + H_3O^+}$$« -/
theorem hidrogenkarbonat_kislina : Urejena [(1, HCO3), (1, H2O)] [(1, CO3), (1, H3O)] := by
  intro e; cases e <;> rfl

/-- HCO₃⁻ kot baza: urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#hidrogenkarbonat-baza
besedilo: »$$\mathrm{HCO_3^- + H_2O \rightleftharpoons H_2CO_3 + OH^-}$$« -/
theorem hidrogenkarbonat_baza : Urejena [(1, HCO3), (1, H2O)] [(1, H2CO3), (1, OH)] := by
  intro e; cases e <;> rfl

/-- Razpad ogljikove kisline: urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#ogljikova-kislina
besedilo: »$\mathrm{H_2CO_3 \rightarrow CO_2 + H_2O}$« -/
theorem ogljikova_kislina : Urejena [(1, H2CO3)] [(1, CO2), (1, H2O)] := by
  intro e; cases e <;> rfl

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: BaSO₄ je po pravilih netopen, NaCl topen.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer1-topnost
besedilo: »Nove kombinacije: $\mathrm{BaSO_4}$ je po pravilih topnosti netopen, $\mathrm{NaCl}$ topen.« -/
theorem primer1_topnost : topnost .Ba .SO4 = .netopna ∧ topnost .Na .Cl = .topna := by decide

/-- Primer 1, korak 3: molekulska enačba BaCl₂ + Na₂SO₄ → BaSO₄ + 2 NaCl je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer1-molekulska
besedilo: »$$\mathrm{\rightarrow BaSO_4(s) + 2\,NaCl(aq)}$$« -/
theorem primer1_molekulska : Urejena [(1, BaCl2), (1, Na2SO4)] [(1, BaSO4), (2, NaCl)] := by
  intro e; cases e <;> rfl

/-- Primer 1, korak 4: ionska enačba Ba²⁺ + 2 Cl⁻ + 2 Na⁺ + SO₄²⁻ → BaSO₄ + 2 Na⁺ + 2 Cl⁻ je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer1-ionska
besedilo: »$$\mathrm{{}+ 2\,Na^+(aq) + 2\,Cl^-(aq)}$$« -/
theorem primer1_ionska : Urejena [(1, Ba2), (2, Cl1), (2, Na1), (1, SO4)] [(1, BaSO4), (2, Na1), (2, Cl1)] := by
  intro e; cases e <;> rfl

/-- Primer 1, korak 6: brez opazovalcev Na⁺ in Cl⁻ ostane urejena enačba Ba²⁺ + SO₄²⁻ → BaSO₄.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer1-skrajsana
besedilo: »$$\mathrm{Ba^{2+}(aq) + SO_4^{2-}(aq)}$$« -/
theorem primer1_skrajsana : Urejena [(1, Ba2), (1, SO4)] [(1, BaSO4)] ∧
    Urejena ([(2, Na1), (2, Cl1)] ++ [(1, Ba2), (1, SO4)]) ([(2, Na1), (2, Cl1)] ++ [(1, BaSO4)]) := by
  have k : Urejena [(1, Ba2), (1, SO4)] [(1, BaSO4)] := by intro e; cases e <;> rfl
  exact ⟨k, (iona_opazovalca.1 _ _ _).2 k⟩

/-- Primer 2, obrazec: iz `c = n / V` je `n = c V`, iz `n = m / M` je `m = n M`; pri razmerju 1 : 1 nastane `min` obeh množin.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-obrazec
besedilo: »$n = c \cdot V$; omejitveni reaktant; $m = n \cdot M$« -/
theorem primer2_obrazec (c n V m n' M a b : ℝ) (hV : 0 < V) (hM : 0 < M) (hc : c = n / V) (hn : n' = m / M) :
    n = c * V ∧ m = n' * M ∧ IsGreatest {ξ : ℝ | ξ ≤ a ∧ ξ ≤ b} (min a b) := by
  refine ⟨by rw [hc]; field_simp, by rw [hn]; field_simp, ⟨min_le_left _ _, min_le_right _ _⟩, fun ξ hξ => le_min hξ.1 hξ.2⟩

example := primer2_obrazec 0.2 0.005 0.025 0.4 0.005 80 0.005 0.0045 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: Fe²⁺ + S²⁻ → FeS; v urejeni enačbi sta koeficienta ionov enaka (1 : 1).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-enacba
besedilo: »Skrajšana ionska enačba: $\mathrm{Fe^{2+} + S^{2-} \rightarrow FeS}$. Ioni reagirajo v razmerju $1 : 1$.« -/
theorem primer2_enacba : Urejena [(1, Fe2), (1, S2)] [(1, FeS)] ∧ ∀ a b c, Urejena [(a, Fe2), (b, S2)] [(c, FeS)] → a = b := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c h => ?_⟩
  have h1 := h .Fe
  have h2 := h .S
  simp [skupaj, Fe2, S2, FeS] at h1 h2
  omega

example := primer2_enacba.2 2 2 2 (by intro e; cases e <;> rfl)

/-- Mililiter v litrih. -/
noncomputable def mL : ℝ := 1 / 1000

/-- Primer 2, korak 2: 25,0 mL z 0,200 mol/L vsebuje 0,200 · 0,0250 mol ionov železa.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-zelezo-nastavek
besedilo: »$$n(\mathrm{Fe^{2+}}) = 0{,}200 \cdot 0{,}0250$$« -/
theorem primer2_zelezo_nastavek (n : ℝ) (h : 0.200 = n / (25.0 * mL)) : n = 0.200 * 0.0250 := by
  norm_num [mL] at h ⊢; linarith

example := primer2_zelezo_nastavek 0.005 (by norm_num [mL])

/-- Primer 2, korak 2: to je 0,00500 mol.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-zelezo
besedilo: »$$n(\mathrm{Fe^{2+}}) = 0{,}00500\,\mathrm{mol}$$« -/
theorem primer2_zelezo (n : ℝ) (h : 0.200 = n / (25.0 * mL)) : n = 0.00500 := by
  rw [primer2_zelezo_nastavek n h]; norm_num

example := primer2_zelezo 0.005 (by norm_num [mL])

/-- Primer 2, korak 3: 30,0 mL z 0,150 mol/L vsebuje 0,150 · 0,0300 mol sulfidnih ionov.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-sulfid-nastavek
besedilo: »$$n(\mathrm{S^{2-}}) = 0{,}150 \cdot 0{,}0300$$« -/
theorem primer2_sulfid_nastavek (n : ℝ) (h : 0.150 = n / (30.0 * mL)) : n = 0.150 * 0.0300 := by
  norm_num [mL] at h ⊢; linarith

example := primer2_sulfid_nastavek 0.0045 (by norm_num [mL])

/-- Primer 2, korak 3: to je 0,00450 mol.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-sulfid
besedilo: »$$n(\mathrm{S^{2-}}) = 0{,}00450\,\mathrm{mol}$$« -/
theorem primer2_sulfid (n : ℝ) (h : 0.150 = n / (30.0 * mL)) : n = 0.00450 := by
  rw [primer2_sulfid_nastavek n h]; norm_num

example := primer2_sulfid 0.0045 (by norm_num [mL])

/-- Obseg reakcije 1 : 1 z 0,00500 mol in 0,00450 mol.
pomozno -/
theorem obseg2 (ξ : ℝ) : IsGreatest {ξ : ℝ | ξ ≤ 0.00500 ∧ ξ ≤ 0.00450} ξ ↔ ξ = 0.00450 := by
  have h : IsGreatest {ξ : ℝ | ξ ≤ 0.00500 ∧ ξ ≤ 0.00450} 0.00450 := ⟨by norm_num, fun x hx => hx.2⟩
  exact ⟨fun k => k.unique h, fun k => k ▸ h⟩

/-- Primer 2, korak 4: sulfidnih ionov je manj, porabijo se vsi, nastane 0,00450 mol FeS.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-omejitveni
besedilo: »Sulfidnih ionov je manj, zato so omejitveni reaktant: nastane $0{,}00450\,\mathrm{mol}$ $\mathrm{FeS}$.« -/
theorem primer2_omejitveni (ξ : ℝ) (h : IsGreatest {ξ : ℝ | ξ ≤ 0.00500 ∧ ξ ≤ 0.00450} ξ) :
    (0.00450 : ℝ) < 0.00500 ∧ ξ = 0.00450 ∧ 0.00450 - ξ = 0 := by
  obtain rfl := (obseg2 ξ).1 h
  norm_num

example := primer2_omejitveni 0.00450 ((obseg2 _).2 rfl)

/-- Primer 2, korak 5: masa oborine je na tri decimalke 0,396 g.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-masa
besedilo: »$$m = 0{,}00450 \cdot 87{,}91 \approx 0{,}396\,\mathrm{g}$$« -/
theorem primer2_masa (m : ℝ) (h : 0.00450 = m / 87.91) : m = 0.00450 * 87.91 ∧ |m - 0.396| ≤ 0.0005 := by
  have : m = 0.00450 * 87.91 := by rw [h]; field_simp
  refine ⟨this, ?_⟩
  rw [this, abs_le]; constructor <;> norm_num

example := primer2_masa (0.00450 * 87.91) (by norm_num)

/-- Primer 2, odgovor: 0,396 g (na tri decimalke), 0,00500 - 0,00450 = 0,00050 mol Fe²⁺ ostane.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer2-odgovor
besedilo: »nastane $0{,}396\,\mathrm{g}$ oborine $\mathrm{FeS}$; $0{,}00050\,\mathrm{mol}$ ionov $\mathrm{Fe^{2+}}$ ostane v raztopini.« -/
theorem primer2_odgovor (ξ : ℝ) (h : IsGreatest {ξ : ℝ | ξ ≤ 0.00500 ∧ ξ ≤ 0.00450} ξ) :
    |ξ * 87.91 - 0.396| ≤ 0.0005 ∧ 0.00500 - ξ = 0.00050 := by
  obtain rfl := (obseg2 ξ).1 h
  refine ⟨?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num

example := primer2_odgovor 0.00450 ((obseg2 _).2 rfl)

/-- Primer 3, obrazec: masa topljenca v litru, `γ = m / V`, je `c · M`.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-obrazec
besedilo: »$n = \dfrac{m}{M}$, $c = \dfrac{n}{V}$, $\gamma = c \cdot M$« -/
theorem primer3_obrazec (n m M c V γ : ℝ) (hM : 0 < M) (hn : n = m / M) (hc : c = n / V) (hγ : γ = m / V) :
    γ = c * M ∧ m = n * M := by
  constructor
  · rw [hγ, hc, hn]; field_simp
  · rw [hn]; field_simp

example := primer3_obrazec 2 20 10 1 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: Ag⁺ + Cl⁻ → AgCl je urejena; ko se oborijo vsi ioni srebra, jih je toliko kot enot AgCl.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-enacba
besedilo: »Enačba: $\mathrm{Ag^+ + Cl^- \rightarrow AgCl}$. Kloridnih ionov je v prebitku, zato se oborijo vsi ioni srebra; $n(\mathrm{Ag^+}) = n(\mathrm{AgCl})$.« -/
theorem primer3_enacba (a b c : ℤ) (h : Urejena [(a, Ag1), (b, Cl1)] [(c, AgCl)]) :
    Urejena [(1, Ag1), (1, Cl1)] [(1, AgCl)] ∧ a = c := ⟨skrajsana_enacba, ((razlog_oborina a b c).1 h).1⟩

example := primer3_enacba 3 3 3 ((razlog_oborina _ _ _).2 ⟨rfl, rfl⟩)

/-- Primer 3, korak 2: 0,860 g AgCl ima množino 0,860/143,32.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-mnozina-nastavek
besedilo: »$$n(\mathrm{AgCl}) = \frac{0{,}860}{143{,}32}$$« -/
theorem primer3_mnozina_nastavek (n : ℝ) : n * 143.32 = 0.860 ↔ n = 0.860 / 143.32 := by rw [eq_div_iff (by norm_num)]

/-- Primer 3, korak 2: na pet decimalk 0,00600 mol.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-mnozina
besedilo: »$$n(\mathrm{AgCl}) \approx 0{,}00600\,\mathrm{mol}$$« -/
theorem primer3_mnozina (n : ℝ) (h : n * 143.32 = 0.860) : |n - 0.00600| ≤ 0.000005 := by
  rw [(primer3_mnozina_nastavek n).1 h, abs_le]; constructor <;> norm_num

example := primer3_mnozina (0.860 / 143.32) (by norm_num)

/-- Primer 3, korak 3: v 250 mL = 0,250 L z množino 0,00600 mol je koncentracija 0,00600/0,250.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-koncentracija-nastavek
besedilo: »$$c(\mathrm{Ag^+}) = \frac{0{,}00600}{0{,}250}$$« -/
theorem primer3_koncentracija_nastavek (c : ℝ) : c * (250 * mL) = 0.00600 ↔ c = 0.00600 / 0.250 := by
  rw [eq_div_iff (by norm_num), show 250 * mL = 0.250 by norm_num [mL]]

/-- Primer 3, korak 3: koncentracija je 0,0240 (z nezaokroženo množino na štiri decimalke enako).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-koncentracija
besedilo: »$$c(\mathrm{Ag^+}) = 0{,}0240\,\mathrm{mol/L}$$« -/
theorem primer3_koncentracija : (0.00600 / 0.250 : ℝ) = 0.0240 ∧ |(0.860 / 143.32 / 0.250 : ℝ) - 0.0240| ≤ 0.00005 := by
  refine ⟨by norm_num, ?_⟩
  rw [abs_le]; constructor <;> norm_num

/-- Primer 3, korak 4: množina 0,0240 mol srebra v litru ima maso 0,0240 · 107,87 (in ne · 143,32).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-gama-nastavek
besedilo: »$$\gamma(\mathrm{Ag}) = 0{,}0240 \cdot 107{,}87$$« -/
theorem primer3_gama_nastavek (γ : ℝ) (h : 0.0240 = γ / 107.87) : γ = 0.0240 * 107.87 ∧ γ ≠ 0.0240 * 143.32 := by
  have : γ = 0.0240 * 107.87 := by rw [h]; field_simp
  exact ⟨this, by rw [this]; norm_num⟩

example := primer3_gama_nastavek (0.0240 * 107.87) (by norm_num)

/-- Primer 3, korak 4: na dve decimalki 2,59 g/L.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-gama
besedilo: »$$\gamma(\mathrm{Ag}) \approx 2{,}59\,\mathrm{g/L}$$« -/
theorem primer3_gama (γ : ℝ) (h : 0.0240 = γ / 107.87) : |γ - 2.59| ≤ 0.005 := by
  rw [(primer3_gama_nastavek γ h).1, abs_le]; constructor <;> norm_num

example := primer3_gama (0.0240 * 107.87) (by norm_num)

/-- Primer 3, odgovor: iz 0,860 g AgCl in 250 mL brez vmesnega zaokroževanja dobimo 0,0240 mol/L in 2,59 g/L na zapisana mesta.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer3-odgovor
besedilo: »Odgovor: $c(\mathrm{Ag^+}) = 0{,}0240\,\mathrm{mol/L}$; v litru raztopine je $2{,}59\,\mathrm{g}$ srebra.« -/
theorem primer3_odgovor (n c γ : ℝ) (hn : n * 143.32 = 0.860) (hc : c * (250 * mL) = n) (hγ : γ = c * 107.87) :
    |c - 0.0240| ≤ 0.00005 ∧ |γ - 2.59| ≤ 0.005 := by
  have h1 := (primer3_mnozina_nastavek n).1 hn
  have h2 : c = 0.860 / 143.32 / 0.250 := by
    rw [← h1, eq_div_iff (by norm_num), ← hc]; norm_num [mL]
  rw [hγ, h2]
  refine ⟨primer3_koncentracija.2, ?_⟩
  rw [abs_le]; constructor <;> norm_num

example := primer3_odgovor (0.860 / 143.32) (0.860 / 143.32 / 0.250) (0.860 / 143.32 / 0.250 * 107.87) (by norm_num)
  (by norm_num [mL]) rfl

/-- Primer 4, korak 1: disociacija NH₄NO₃ je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#primer4-disociacija
besedilo: »$$\mathrm{NH_4NO_3 \rightarrow NH_4^+ + NO_3^-}$$« -/
theorem primer4_disociacija : Urejena [(1, NH4NO3)] [(1, NH4), (1, NO3)] := by
  intro e; cases e <;> rfl

/-! ## Pogoste napake in povzetek -/

/-- CaCl₂ da dva iona Cl⁻, zato iz ene enote nastaneta dve enoti AgCl.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#napaka-indeks
besedilo: »$\mathrm{CaCl_2}$ da dva iona $\mathrm{Cl^-}$, zato iz $1\,\mathrm{mol}$ $\mathrm{CaCl_2}$ nastaneta $2\,\mathrm{mol}$ $\mathrm{AgCl}$« -/
theorem napaka_indeks (k : ℤ) : Urejena [(1, CaCl2)] [(1, Ca2), (2, Cl1)] ∧
    (Urejena [(1, CaCl2), (2, Ag1)] [(1, Ca2), (k, AgCl)] ↔ k = 2) := by
  refine ⟨by intro e; cases e <;> rfl, ?_, ?_⟩
  · intro h
    have := h .Cl
    simp [skupaj, CaCl2, Ag1, Ca2, AgCl] at this
    omega
  · rintro rfl e; cases e <;> rfl

/-- Povzetek pravil: soli Na⁺, K⁺, NH₄⁺ in nitrati topni; AgCl, BaSO₄ ne; karbonati, sulfidi in hidroksidi drugih kationov ne
(izjemi: Ba(OH)₂ je topen, Ca(OH)₂ slabo topen).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#povzetek-topnost
besedilo: »**Pravila topnosti**: soli $\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{NH_4^+}$ in nitrati so topni; $\mathrm{AgCl}$, $\mathrm{BaSO_4}$, večina karbonatov, sulfidov in hidroksidov ni.« -/
theorem povzetek_topnost : (∀ a, topnost .Na a = .topna ∧ topnost .K a = .topna ∧ topnost .NH4 a = .topna) ∧
    (∀ k, topnost k .NO3 = .topna) ∧ topnost .Ag .Cl = .netopna ∧ topnost .Ba .SO4 = .netopna ∧
    ∀ k ∈ [Kation.Ag, .Pb, .Ca, .Fe], topnost k .CO3 = .netopna ∧ topnost k .S = .netopna ∧
      topnost k .OH = match k with | .Ca => .slabo | _ => .netopna := by
  refine ⟨fun a => by cases a <;> exact ⟨rfl, rfl, rfl⟩, fun k => by cases k <;> rfl, rfl, rfl, fun k hk => ?_⟩
  cases k <;> simp at hk <;> exact ⟨rfl, rfl, rfl⟩

example := povzetek_topnost.2.2.2.2 Kation.Fe (by simp)

/-- Masa oborine AB iz `c₁ V₁` ionov A in `c₂ V₂` ionov B (razmerje 1 : 1): `min(c₁ V₁, c₂ V₂) · M`.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#povzetek-masa
besedilo: »Masa oborine: $n = c \cdot V$, razmerje iz enačbe, omejitveni reaktant, $m = n \cdot M$.« -/
theorem povzetek_masa (c₁ V₁ c₂ V₂ n₁ n₂ ξ m M : ℝ) (h1 : 0 < V₁) (h2 : 0 < V₂) (hM : 0 < M) (hc₁ : c₁ = n₁ / V₁)
    (hc₂ : c₂ = n₂ / V₂) (hξ : IsGreatest {ξ : ℝ | ξ ≤ n₁ ∧ ξ ≤ n₂} ξ) (hm : ξ = m / M) :
    n₁ = c₁ * V₁ ∧ n₂ = c₂ * V₂ ∧ m = min (c₁ * V₁) (c₂ * V₂) * M := by
  have a : n₁ = c₁ * V₁ := by rw [hc₁]; field_simp
  have b : n₂ = c₂ * V₂ := by rw [hc₂]; field_simp
  have k : IsGreatest {ξ : ℝ | ξ ≤ n₁ ∧ ξ ≤ n₂} (min n₁ n₂) := ⟨⟨min_le_left _ _, min_le_right _ _⟩, fun x hx => le_min hx.1 hx.2⟩
  refine ⟨a, b, ?_⟩
  rw [← a, ← b, ← hξ.unique k, hm]; field_simp

example := povzetek_masa 1 1 2 1 1 2 1 5 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ⟨by norm_num, fun x hx => hx.1⟩ (by norm_num)

/-! ## Bolj natančno -/

/-- Iz `K_a = [H₃O⁺][A⁻]/[HA]`, `K_b = [HA][OH⁻]/[A⁻]` in `K_w = [H₃O⁺][OH⁻]` sledi `K_a K_b = K_w`.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#konstanti
besedilo: »$$K_\mathrm{a} \cdot K_\mathrm{b} = K_\mathrm{w}$$« -/
theorem konstanti (h oh a ha Ka Kb Kv : ℝ) (h1 : 0 < a) (h2 : 0 < ha) (hKa : Ka = h * a / ha) (hKb : Kb = ha * oh / a)
    (hKw : Kv = h * oh) : Ka * Kb = Kv := by
  rw [hKa, hKb, hKw]; field_simp

example := konstanti 2 3 1 1 2 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Acetatni ion: K_b = 5,6·10⁻¹⁰, [OH⁻] = √(K_b c) = 7,5·10⁻⁶ in pH 8,87, okoli 8,9 (brez vmesnega zaokroževanja).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#acetat-ph
besedilo: »$K_\mathrm{w} = 1{,}0 \cdot 10^{-14}$ je ionski produkt vode. Ocetna kislina ima $K_\mathrm{a} = 1{,}8 \cdot 10^{-5}$, zato ima acetatni ion $K_\mathrm{b} \approx 5{,}6 \cdot 10^{-10}$. Za raztopino $\mathrm{CH_3COONa}$ s koncentracijo $0{,}10\,\mathrm{mol/L}$ dobimo kot pri šibki bazi $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c} \approx 7{,}5 \cdot 10^{-6}\,\mathrm{mol/L}$ in pH okoli $8{,}9$.« -/
theorem acetat_ph (Kb oh : ℝ) (hK : 1.8 * 10 ^ (-5 : ℤ) * Kb = Kw) (ho : 0 < oh) (h : oh * oh = Kb * 0.10) :
    |Kb - 5.6 * 10 ^ (-10 : ℤ)| ≤ 0.05 * 10 ^ (-10 : ℤ) ∧ oh = √(Kb * 0.10) ∧
      |oh - 7.5 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) ∧ |pH oh - 8.87| ≤ 0.005 ∧ |pH oh - 8.9| ≤ 0.05 := by
  have hKb : Kb = 1 / 1800000000 := by norm_num [Kw] at hK ⊢; linarith
  subst hKb
  have h2 : oh ^ 2 = 1 / 18000000000 := by rw [sq, h]; norm_num
  suffices k : oh = √(1 / 1800000000 * 0.10) ∧ |oh - 7.5 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) ∧ |pH oh - 8.87| ≤ 0.005 by
    refine ⟨by rw [abs_le]; constructor <;> norm_num, k.1, k.2.1, k.2.2, ?_⟩
    have m := abs_le.1 k.2.2
    rw [abs_le]; constructor <;> linarith [m.1, m.2]
  refine ⟨?_, ?_, ?_⟩
  · rw [← h, Real.sqrt_mul_self ho.le]
  · rw [abs_le]; constructor
    · have : 7.45 * 10 ^ (-6 : ℤ) < oh := lt_of_pow_lt_pow_left₀ 2 ho.le (by rw [h2]; norm_num)
      norm_num at this ⊢; linarith
    · have : oh < 7.55 * 10 ^ (-6 : ℤ) := lt_of_pow_lt_pow_left₀ 2 (by positivity) (by rw [h2]; norm_num)
      norm_num at this ⊢; linarith
  · obtain ⟨a, b⟩ := pOH_meji oh 8 30 41 154 ho (by norm_num) (by norm_num)
      (by rw [show oh ^ 8 = (oh ^ 2) ^ 4 by ring, h2]; norm_num) (by rw [show oh ^ 30 = (oh ^ 2) ^ 15 by ring, h2]; norm_num)
    push_cast at a b
    unfold pH
    rw [abs_le]; constructor <;> norm_num at a b ⊢ <;> linarith

example := acetat_ph (1 / 1800000000) (√(1 / 18000000000)) (by norm_num [Kw]) (Real.sqrt_pos.2 (by norm_num))
  (by rw [Real.mul_self_sqrt (by norm_num)]; norm_num)

/-- Karbonatni ion: K_b = 2,1·10⁻⁴ (večja od acetatne 5,6·10⁻¹⁰), pH približno 11,7 (na desetinko).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#karbonat-ph
besedilo: »Hidrogenkarbonatni ion ima kot kislina $K_\mathrm{a} = 4{,}7 \cdot 10^{-11}$, zato je karbonatni ion precej močnejša baza: $K_\mathrm{b} \approx 2{,}1 \cdot 10^{-4}$. Raztopina $\mathrm{Na_2CO_3}$ s koncentracijo $0{,}10\,\mathrm{mol/L}$ ima pH okoli $11{,}7$.« -/
theorem karbonat_ph (Kb KbAc oh : ℝ) (hK : 4.7 * 10 ^ (-11 : ℤ) * Kb = Kw) (hA : 1.8 * 10 ^ (-5 : ℤ) * KbAc = Kw) (ho : 0 < oh)
    (h : oh * oh = Kb * 0.10) :
    KbAc < Kb ∧ |Kb - 2.1 * 10 ^ (-4 : ℤ)| ≤ 0.05 * 10 ^ (-4 : ℤ) ∧ |pH oh - 11.7| ≤ 0.05 := by
  have hKb : Kb = 1 / 4700 := by norm_num [Kw] at hK ⊢; linarith
  have hKa : KbAc = 1 / 1800000000 := by norm_num [Kw] at hA ⊢; linarith
  subst hKb; subst hKa
  have h2 : oh ^ 2 = 1 / 47000 := by rw [sq, h]; norm_num
  refine ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num, ?_⟩
  obtain ⟨a, b⟩ := pOH_meji oh 4 20 9 47 ho (by norm_num) (by norm_num)
    (by rw [show oh ^ 4 = (oh ^ 2) ^ 2 by ring, h2]; norm_num) (by rw [show oh ^ 20 = (oh ^ 2) ^ 10 by ring, h2]; norm_num)
  push_cast at a b
  unfold pH
  rw [abs_le]; constructor <;> norm_num at a b ⊢ <;> linarith

example := karbonat_ph (1 / 4700) (1 / 1800000000) (√(1 / 47000)) (by norm_num [Kw]) (by norm_num [Kw])
  (Real.sqrt_pos.2 (by norm_num)) (by rw [Real.mul_self_sqrt (by norm_num)]; norm_num)

/-- HCO₃⁻ kot baza: K_b = K_w/(4,5·10⁻⁷) = 2,2·10⁻⁸ (na zapisani mesti), več od K_a = 4,7·10⁻¹¹.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#hidrogenkarbonat-konstanti
besedilo: »Kot baza ima $\mathrm{HCO_3^-}$ konstanto $K_\mathrm{b} = K_\mathrm{w} / K_\mathrm{a}(\mathrm{H_2CO_3})$, kjer je $K_\mathrm{a}(\mathrm{H_2CO_3}) = 4{,}5 \cdot 10^{-7}$, torej $K_\mathrm{b} \approx 2{,}2 \cdot 10^{-8}$. To je več od njegove $K_\mathrm{a} = 4{,}7 \cdot 10^{-11}$, zato prevlada sprejemanje protona.« -/
theorem hidrogenkarbonat_konstanti (Kb : ℝ) (hK : 4.5 * 10 ^ (-7 : ℤ) * Kb = Kw) :
    Kb = Kw / (4.5 * 10 ^ (-7 : ℤ)) ∧ |Kb - 2.2 * 10 ^ (-8 : ℤ)| ≤ 0.05 * 10 ^ (-8 : ℤ) ∧ 4.7 * 10 ^ (-11 : ℤ) < Kb := by
  have h1 : Kb = Kw / (4.5 * 10 ^ (-7 : ℤ)) := by rw [eq_div_iff (by positivity), ← hK, mul_comm]
  refine ⟨h1, ?_, by rw [h1]; norm_num [Kw]⟩
  rw [h1, abs_le]; constructor <;> norm_num [Kw]

example := hidrogenkarbonat_konstanti (1 / 45000000) (by norm_num [Kw])

/-! ## Preveri se -/

/-- Pozabljen indeks: 0,00500 mol · 143,32 je na tri decimalke 0,717, polovica pravega; CaCl₂ da dva iona Cl⁻.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-cacl2-indeks
besedilo: »Spregledal si indeks: vsaka formulska enota $\mathrm{CaCl_2}$ da dva iona $\mathrm{Cl^-}$.« -/
theorem kviz_cacl2_indeks : |(0.250 * (20.0 * mL) * 143.32 : ℝ) - 0.717| ≤ 0.0005 ∧
    Urejena [(1, CaCl2)] [(1, Ca2), (2, Cl1)] := by
  refine ⟨?_, (napaka_indeks 2).1⟩
  rw [abs_le]; constructor <;> norm_num [mL]

/-- 0,555 g je masa 0,00500 mol CaCl₂ (M = 40,08 + 2 · 35,45 = 110,98) in ne masa AgCl.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-cacl2-masa
besedilo: »To je masa $\mathrm{CaCl_2}$ v raztopini, ne masa oborine $\mathrm{AgCl}$.« -/
theorem kviz_cacl2_masa : (40.08 + 2 * 35.45 : ℝ) = 110.98 ∧ |(0.250 * (20.0 * mL) * 110.98 : ℝ) - 0.555| ≤ 0.0005 ∧
    0.250 * (20.0 * mL) * 110.98 ≠ 2 * (0.250 * (20.0 * mL)) * 143.32 := by
  refine ⟨by norm_num, ?_, by norm_num [mL]⟩
  rw [abs_le]; constructor <;> norm_num [mL]

/-- 0,00500 mol CaCl₂ da 0,0100 mol Cl⁻ in toliko AgCl, na dve decimalki 1,43 g.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-cacl2
besedilo: »$n(\mathrm{CaCl_2}) = 0{,}250 \cdot 0{,}0200 = 0{,}00500\,\mathrm{mol}$, $n(\mathrm{Cl^-}) = 0{,}0100\,\mathrm{mol} = n(\mathrm{AgCl})$, $m = 0{,}0100 \cdot 143{,}32 \approx 1{,}43\,\mathrm{g}$.« -/
theorem kviz_cacl2 (n nCl m : ℝ) (h : 0.250 = n / (20.0 * mL)) (hCl : nCl = 2 * n) (hm : nCl = m / 143.32) :
    n = 0.250 * 0.0200 ∧ n = 0.00500 ∧ nCl = 0.0100 ∧ m = 0.0100 * 143.32 ∧ |m - 1.43| ≤ 0.005 := by
  have h1 : n = 0.00500 := by norm_num [mL] at h ⊢; linarith
  subst h1
  have h2 : m = 0.0100 * 143.32 := by
    have : m = nCl * 143.32 := by rw [hm]; field_simp
    rw [this, hCl]; norm_num
  refine ⟨by norm_num, rfl, by rw [hCl]; norm_num, h2, ?_⟩
  rw [h2, abs_le]; constructor <;> norm_num

example := kviz_cacl2 0.005 0.01 1.4332 (by norm_num [mL]) (by norm_num) (by norm_num)

/-- Marmor, 1. korak: CaCO₃ + 2 HCl → CaCl₂ + CO₂ + H₂O; na obeh straneh en Ca, en C, trije O, dva H in dva Cl.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-marmor-molekulska
besedilo: »Molekulska enačba je pravilna in urejena: na obeh straneh je en Ca, en C, trije O, dva H in dva Cl.« -/
theorem kviz_marmor_molekulska : let L := [((1 : ℤ), CaCO3), (2, HCl)]; let D := [((1 : ℤ), CaCl2), (1, CO2), (1, H2O)]
    Urejena L D ∧ (skupaj L .Ca = 1 ∧ skupaj L .C = 1 ∧ skupaj L .O = 3 ∧ skupaj L .H = 2 ∧ skupaj L .Cl = 2) ∧
      skupaj D .Ca = 1 ∧ skupaj D .C = 1 ∧ skupaj D .O = 3 ∧ skupaj D .H = 2 ∧ skupaj D .Cl = 2 := by
  refine ⟨?_, ⟨rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl⟩
  intro e; cases e <;> rfl

/-- Zapis z ioni Ca²⁺ + CO₃²⁻ + 2 H₃O⁺ + 2 Cl⁻ → Ca²⁺ + 2 Cl⁻ + CO₂ + 3 H₂O je urejen, čeprav je CaCO₃ po pravilih netopen.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-marmor-ioni
besedilo: »Marmor je trdna, netopna snov. Če ga zapišeš kot ione, je enačba napačna, čeprav je urejena.« -/
theorem kviz_marmor_ioni : topnost .Ca .CO3 = .netopna ∧
    Urejena [(1, Ca2), (1, CO3), (2, H3O), (2, Cl1)] [(1, Ca2), (2, Cl1), (1, CO2), (3, H2O)] := by
  refine ⟨rfl, ?_⟩
  intro e; cases e <;> rfl

/-- Pravilna enačba CaCO₃ + 2 H₃O⁺ → Ca²⁺ + CO₂ + 3 H₂O je urejena; CaCO₃ je po pravilih netopen.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-marmor
besedilo: »$\mathrm{CaCO_3}$ je netopen in ostane v ionski enačbi kot $\mathrm{CaCO_3(s)}$. Pravilno: $\mathrm{CaCO_3(s) + 2\,H_3O^+}$ $\mathrm{\rightarrow Ca^{2+} + CO_2 + 3\,H_2O}$.« -/
theorem kviz_marmor : topnost .Ca .CO3 = .netopna ∧ Urejena [(1, CaCO3), (2, H3O)] [(1, Ca2), (1, CO2), (3, H2O)] := by
  refine ⟨rfl, ?_⟩
  intro e; cases e <;> rfl

/-- HNO₂: iz +1 (H), x (N) in 2 · (−2) (O) z vsoto 0 sledi x = +3; nitritni ion NO₂⁻ da isto.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-dusik
besedilo: »Dušik ima v $\mathrm{HNO_2}$ oksidacijsko število $+3$« -/
theorem kviz_dusik (x : ℤ) : (1 + x + 2 * (-2) = 0 ↔ x = 3) ∧ (x + 2 * (-2) = -1 ↔ x = 3) := by omega

/-- H₂SO₃: 2 · (+1) + x + 3 · (−2) = 0 natanko pri x = +4.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-zveplo-stiri
besedilo: »Žveplo ima v $\mathrm{H_2SO_3}$ oksidacijsko število $+4$« -/
theorem kviz_zveplo_stiri (x : ℤ) : 2 * 1 + x + 3 * (-2) = 0 ↔ x = 4 := by omega

/-- H₂SO₄: žveplo ima +6; po oddaji enega protona ostane HSO₄⁻ z nabojem −1; v CuSO₄·5H₂O je pet molekul vode (10 H, 5 O v vodi).
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-zveplo-sest
besedilo: »V $\mathrm{H_2SO_4}$ ima žveplo $+6$, zato žveplova(VI) kislina. Ko odda en proton, nastane hidrogensulfatni ion $\mathrm{HSO_4^-}$« -/
theorem kviz_zveplo_sest (x : ℤ) : (2 * 1 + x + 4 * (-2) = 0 ↔ x = 6) ∧ Urejena [(1, H2SO4)] [(1, HSO4), (1, H1)] :=
  ⟨by omega, hidrogensulfat.1⟩

/-- Tri enote AgNO₃ in pet enot NaCl: po obarjanju ni nobenega iona Ag⁺, ostaneta dva iona Cl⁻.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-prebitek
besedilo: »V raztopini ni nobenega iona $\mathrm{Ag^+}$, ostala pa sta dva iona $\mathrm{Cl^-}$. V prebitku so bili kloridni ioni.« -/
theorem kviz_prebitek (k : ℕ) (hk : IsGreatest {k : ℕ | k ≤ 3 ∧ k ≤ 5} k) : 3 - k = 0 ∧ 5 - k = 2 := by
  have h : IsGreatest {k : ℕ | k ≤ 3 ∧ k ≤ 5} 3 := ⟨by simp, fun x hx => hx.1⟩
  obtain rfl := hk.unique h
  exact ⟨rfl, rfl⟩

example := kviz_prebitek 3 ⟨by simp, fun x hx => hx.1⟩

/-- NaNO₃ je po pravilih topen.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-opazovalca
besedilo: »$\mathrm{NaNO_3}$ je topen.« -/
theorem kviz_opazovalca : topnost .Na .NO3 = .topna := rfl

/-- V oborini so trije Ag⁺ in trije Cl⁻, v raztopini ostanejo 2 Cl⁻, 5 Na⁺ in 3 NO₃⁻; naboj raztopine je 0, enačba je urejena.
trditev: KEM-SS-2/elektroliti-in-ionske-reakcije#kviz-oborina
besedilo: »Trije ioni $\mathrm{Ag^+}$ so se s tremi ioni $\mathrm{Cl^-}$ zložili v oborino $\mathrm{AgCl(s)}$ na dnu. V raztopini sta ostala dva iona $\mathrm{Cl^-}$ (prebitek), pet ionov $\mathrm{Na^+}$ in trije ioni $\mathrm{NO_3^-}$ pa so ioni opazovalci, ki jih v skrajšani ionski enačbi ne pišemo.« -/
theorem kviz_oborina (k : ℕ) (hk : IsGreatest {k : ℕ | k ≤ 3 ∧ k ≤ 5} k) : k = 3 ∧ 5 - k = 2 ∧
    skupaj [(2, Cl1), (5, Na1), (3, NO3)] .q = 0 ∧
    Urejena [(3, AgNO3), (5, NaCl)] [(3, AgCl), (2, Cl1), (5, Na1), (3, NO3)] := by
  have h : IsGreatest {k : ℕ | k ≤ 3 ∧ k ≤ 5} 3 := ⟨by simp, fun x hx => hx.1⟩
  obtain rfl := hk.unique h
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro e; cases e <;> rfl

example := kviz_oborina 3 ⟨by simp, fun x hx => hx.1⟩

end Evklid.Lekcije.KEM_SS_2.ElektrolitiInIonskeReakcije
