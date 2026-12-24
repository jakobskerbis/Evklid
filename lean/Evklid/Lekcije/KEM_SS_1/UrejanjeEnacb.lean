/-
vir: content/lessons/KEM-SS-1/urejanje-enacb.md
sha256: e1dac6bb144658a3109a67b7ada9f0adda28be587ddf7c56c14101793b02fde1
Model: formula snovi je preslikava elementov v število atomov v enem delcu; indeks je njena vrednost, koeficient pa naravno število
pred formulo. `atomi s e` prešteje atome elementa `e` na eni strani enačbe, `Urejena L D` pomeni, da je za vsak element levo in desno
enako atomov. »Najmanjši koeficienti«: vsaka rešitev v naravnih številih je večkratnik navedene. Množine so realna števila v mol, mase
v g; edina kemijska predpostavka je ohranitev atomov. Molski masi Al (27) in O₂ (32) sta podatka naloge.
Ni v Leanu: katera snov pri reakciji res nastane, znaki reakcij, razvrščanje v vrste reakcij, formule elementov (H₂, P₄, S₈ …),
vrstni red urejanja kot nasvet, zgodba o orkestru, slike delcev (dokazano je le štetje iz opisa), fizikalne spremembe.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_1.UrejanjeEnacb

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Na | Mg | Al | S | Cl | Ca | Fe | Cu | Zn | Ag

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

/-- H₂ -/
def H2 : Snov | .H => 2 | _ => 0
/-- O₂ -/
def O2 : Snov | .O => 2 | _ => 0
/-- H₂O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- H₂O₂ -/
def H2O2 : Snov | .H => 2 | .O => 2 | _ => 0
/-- Mg -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- MgO -/
def MgO : Snov | .Mg => 1 | .O => 1 | _ => 0
/-- MgO₂ -/
def MgO2 : Snov | .Mg => 1 | .O => 2 | _ => 0
/-- Ca -/
def Ca : Snov | .Ca => 1 | _ => 0
/-- Skupina OH -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Ca(OH)₂: indeks 2 pomnoži vse v oklepaju. -/
def CaOH2 : Snov := fun e => Ca e + 2 * OH e
/-- Na -/
def Na : Snov | .Na => 1 | _ => 0
/-- Posamičen atom Cl -/
def Cl : Snov | .Cl => 1 | _ => 0
/-- Cl₂ -/
def Cl2 : Snov | .Cl => 2 | _ => 0
/-- NaCl -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- S -/
def S : Snov | .S => 1 | _ => 0
/-- SO₂ -/
def SO2 : Snov | .S => 1 | .O => 2 | _ => 0
/-- Zn -/
def Zn : Snov | .Zn => 1 | _ => 0
/-- ZnO -/
def ZnO : Snov | .Zn => 1 | .O => 1 | _ => 0
/-- NaN₃ -/
def NaN3 : Snov | .Na => 1 | .N => 3 | _ => 0
/-- N₂ -/
def N2 : Snov | .N => 2 | _ => 0
/-- Fe -/
def Fe : Snov | .Fe => 1 | _ => 0
/-- Cu -/
def Cu : Snov | .Cu => 1 | _ => 0
/-- CuSO₄ -/
def CuSO4 : Snov | .Cu => 1 | .S => 1 | .O => 4 | _ => 0
/-- FeSO₄ -/
def FeSO4 : Snov | .Fe => 1 | .S => 1 | .O => 4 | _ => 0
/-- AgNO₃ -/
def AgNO3 : Snov | .Ag => 1 | .N => 1 | .O => 3 | _ => 0
/-- AgCl -/
def AgCl : Snov | .Ag => 1 | .Cl => 1 | _ => 0
/-- NaNO₃ -/
def NaNO3 : Snov | .Na => 1 | .N => 1 | .O => 3 | _ => 0
/-- CaCO₃ -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- CaO -/
def CaO : Snov | .Ca => 1 | .O => 1 | _ => 0
/-- CO₂ -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- C₃H₈ -/
def C3H8 : Snov | .C => 3 | .H => 8 | _ => 0
/-- Al -/
def Al : Snov | .Al => 1 | _ => 0
/-- Al₂O₃ -/
def Al2O3 : Snov | .Al => 2 | .O => 3 | _ => 0
/-- Fe₂O₃ -/
def Fe2O3 : Snov | .Fe => 2 | .O => 3 | _ => 0
/-- C₂H₆ -/
def C2H6 : Snov | .C => 2 | .H => 6 | _ => 0
/-- CH₄ -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0
/-- C₄H₁₀ -/
def C4H10 : Snov | .C => 4 | .H => 10 | _ => 0
/-- C₂H₅OH (etanol): 2 C, 6 H, 1 O. -/
def C2H5OH : Snov | .C => 2 | .H => 6 | .O => 1 | _ => 0

/-- Ohranitev atomov (Al, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_aluminij (a b c : ℝ) :
    Ohranitev [(a, Al), (b, O2)] [(c, Al2O3)] ↔ a = 2 * c ∧ 2 * b = 3 * c := by
  constructor
  · intro h
    have hAl := h .Al
    have hO := h .O
    simp [molAtomov, Al, O2, Al2O3] at hAl hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, Al, O2, Al2O3] <;> linarith

/-! ## Razlaga -/

/-- Dve molekuli H₂ in ena O₂: 4 atomi H in 2 atoma O, desno v dveh molekulah vode prav tako; enačba je urejena.
trditev: KEM-SS-1/urejanje-enacb#delcni-prikaz
besedilo: »Preštej atome: levo $4$ atomi H in $2$ atoma O, desno prav tako. Iz istih atomov sta nastali dve novi molekuli. To zapiše enačba $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$.« -/
theorem delcni_prikaz : atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2), (1, O2)] .O = 2 ∧ atomi [(2, H2O)] .H = 4 ∧
    atomi [(2, H2O)] .O = 2 ∧ Urejena [(2, H2), (1, O2)] [(2, H2O)] := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro e; cases e <;> rfl

/-- Mg + O₂ → MgO ni urejena: kisika je levo 2, desno 1; z MgO₂ bi se atomi ujemali.
trditev: KEM-SS-1/urejanje-enacb#mamljiva-bliznjica
besedilo: »Levo sta $2$ atoma kisika, desno $1$. Najhitrejši »popravek« se ponuja sam: desno napišeš $\mathrm{MgO_2}$ in atomi se ujemajo.« -/
theorem mamljiva_bliznjica : atomi [(1, Mg), (1, O2)] .O = 2 ∧ atomi [(1, MgO)] .O = 1 ∧
    ¬ Urejena [(1, Mg), (1, O2)] [(1, MgO)] ∧ Urejena [(1, Mg), (1, O2)] [(1, MgO2)] := by
  refine ⟨rfl, rfl, fun h => absurd (h .O) (by decide), ?_⟩
  intro e; cases e <;> rfl

/-- Drug indeks je druga formula: MgO₂ ni nobeno število enot MgO, H₂O₂ ne nobeno število molekul H₂O.
trditev: KEM-SS-1/urejanje-enacb#indeks
besedilo: »Ko ga spremeniš, zapišeš drugo snov, ne iste snovi v večji količini. Enako bi iz vode $\mathrm{H_2O}$ naredil vodikov peroksid $\mathrm{H_2O_2}$.« -/
theorem indeks : MgO2 ≠ MgO ∧ H2O2 ≠ H2O ∧ (∀ k : ℕ, ∃ e, atomi [(1, MgO2)] e ≠ atomi [(k, MgO)] e) ∧
    ∀ k : ℕ, ∃ e, atomi [(1, H2O2)] e ≠ atomi [(k, H2O)] e := by
  refine ⟨fun h => absurd (congrFun h .O) (by decide), fun h => absurd (congrFun h .O) (by decide), fun k => ?_, fun k => ?_⟩
  · by_contra h
    push Not at h
    have h1 := h .Mg
    have h2 := h .O
    simp [atomi, MgO, MgO2] at h1 h2
    omega
  · by_contra h
    push Not at h
    have h1 := h .H
    have h2 := h .O
    simp [atomi, H2O, H2O2] at h1 h2
    omega

/-- Koeficient pomnoži vse atome: 2 MgO ima 2 Mg in 2 O; 3 Ca(OH)₂ ima 3 Ca, 3 · 2 = 6 O in 6 H.
trditev: KEM-SS-1/urejanje-enacb#koeficient
besedilo: »Koeficient pomnoži vse atome v formuli: $2\,\mathrm{MgO}$ pomeni $2$ atoma $\mathrm{Mg}$ in $2$ atoma $\mathrm{O}$. Indeks za oklepajem pomnoži vse v oklepaju. Zato ima $3\,\mathrm{Ca(OH)_2}$ $3$ atome $\mathrm{Ca}$, $3 \cdot 2 = 6$ atomov $\mathrm{O}$ in $6$ atomov $\mathrm{H}$.« -/
theorem koeficient : (∀ (k : ℕ) (X : Snov) e, atomi [(k, X)] e = k * X e) ∧ atomi [(2, MgO)] .Mg = 2 ∧
    atomi [(2, MgO)] .O = 2 ∧ (∀ e, CaOH2 e = Ca e + 2 * OH e) ∧ atomi [(3, CaOH2)] .Ca = 3 ∧ atomi [(3, CaOH2)] .O = 3 * 2 ∧
    3 * 2 = 6 ∧ atomi [(3, CaOH2)] .H = 6 := by
  refine ⟨fun k X e => by simp [atomi], rfl, rfl, fun _ => rfl, rfl, rfl, rfl, rfl⟩

/-- Preglednica bliska, začetek: Mg 1 : 1, O 2 : 1.
trditev: KEM-SS-1/urejanje-enacb#blisk-nic
besedilo: »| nič, $\mathrm{Mg + O_2 \rightarrow MgO}$ | $1 : 1$ | $2 : 1$ |« -/
theorem blisk_nic : atomi [(1, Mg), (1, O2)] .Mg = 1 ∧ atomi [(1, MgO)] .Mg = 1 ∧ atomi [(1, Mg), (1, O2)] .O = 2 ∧
    atomi [(1, MgO)] .O = 1 := ⟨rfl, rfl, rfl, rfl⟩

/-- Preglednica bliska, desno 2 MgO: Mg 1 : 2, O 2 : 2.
trditev: KEM-SS-1/urejanje-enacb#blisk-desno
besedilo: »| desno $2\,\mathrm{MgO}$ | $1 : 2$ | $2 : 2$ |« -/
theorem blisk_desno : atomi [(1, Mg), (1, O2)] .Mg = 1 ∧ atomi [(2, MgO)] .Mg = 2 ∧ atomi [(1, Mg), (1, O2)] .O = 2 ∧
    atomi [(2, MgO)] .O = 2 := ⟨rfl, rfl, rfl, rfl⟩

/-- Preglednica bliska, levo 2 Mg: Mg 2 : 2, O 2 : 2.
trditev: KEM-SS-1/urejanje-enacb#blisk-levo
besedilo: »| levo $2\,\mathrm{Mg}$ | $2 : 2$ | $2 : 2$ |« -/
theorem blisk_levo : atomi [(2, Mg), (1, O2)] .Mg = 2 ∧ atomi [(2, MgO)] .Mg = 2 ∧ atomi [(2, Mg), (1, O2)] .O = 2 ∧
    atomi [(2, MgO)] .O = 2 := ⟨rfl, rfl, rfl, rfl⟩

/-- Blisk: koeficienti 2, 1, 2; vsaka druga celoštevilska rešitev je njihov večkratnik.
trditev: KEM-SS-1/urejanje-enacb#blisk-urejena
besedilo: »Urejena enačba je $\mathrm{2\,Mg + O_2 \rightarrow 2\,MgO}$.« -/
theorem blisk_urejena : Urejena [(2, Mg), (1, O2)] [(2, MgO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Mg), (b, O2)] [(c, MgO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hMg := h .Mg
    have hO := h .O
    simp [atomi, Mg, O2, MgO] at hMg hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Mg, O2, MgO] <;> ring

/-- Koeficient `k` pred O₂ spremeni samo število atomov kisika.
trditev: KEM-SS-1/urejanje-enacb#samostojni-element
besedilo: »koeficient pred njim ne spremeni nobenega drugega elementa.« -/
theorem samostojni_element (k k' : ℕ) (s : List (ℕ × Snov)) (e : El) (he : e ≠ .O) :
    atomi ((k, O2) :: s) e = atomi ((k', O2) :: s) e := by
  cases e <;> first | exact absurd rfl he | simp [atomi, O2]

example := samostojni_element 1 3 [(4, Fe)] El.Fe (fun h => by cases h)

/-- Pri H₂ + O₂ → H₂O koeficient 2 pred vodo uredi kisik (2 = 2), pokvari pa vodik (2 in 4).
trditev: KEM-SS-1/urejanje-enacb#simulacija
besedilo: »kisik uredi, vodik pa pokvari« -/
theorem simulacija : atomi [(1, H2), (1, O2)] .O = atomi [(2, H2O)] .O ∧ atomi [(1, H2), (1, O2)] .H = atomi [(1, H2O)] .H ∧
    atomi [(1, H2), (1, O2)] .H ≠ atomi [(2, H2O)] .H := ⟨rfl, rfl, by decide⟩

/-- Natrij in klor kot molekula Cl₂: koeficienti 2, 1, 2.
trditev: KEM-SS-1/urejanje-enacb#natrij-klor
besedilo: »natrij reagira s klorom po enačbi $\mathrm{2\,Na + Cl_2 \rightarrow 2\,NaCl}$« -/
theorem natrij_klor : Urejena [(2, Na), (1, Cl2)] [(2, NaCl)] ∧
    ∀ a b c : ℕ, Urejena [(a, Na), (b, Cl2)] [(c, NaCl)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hNa := h .Na
    have hCl := h .Cl
    simp [atomi, Na, Cl2, NaCl] at hNa hCl
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Na, Cl2, NaCl] <;> ring

/-- S + O₂ → SO₂ je urejena.
trditev: KEM-SS-1/urejanje-enacb#zveplo
besedilo: »$\mathrm{S + O_2 \rightarrow SO_2}$« -/
theorem zveplo : Urejena [(1, S), (1, O2)] [(1, SO2)] := by
  intro e; cases e <;> rfl

/-- Spajanje: 2 Zn + O₂ → 2 ZnO je urejena z najmanjšimi koeficienti.
trditev: KEM-SS-1/urejanje-enacb#spajanje
besedilo: »$\mathrm{2\,Zn + O_2 \rightarrow 2\,ZnO}$« -/
theorem spajanje : Urejena [(2, Zn), (1, O2)] [(2, ZnO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Zn), (b, O2)] [(c, ZnO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hZn := h .Zn
    have hO := h .O
    simp [atomi, Zn, O2, ZnO] at hZn hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Zn, O2, ZnO] <;> ring

/-- Razpad: 2 NaN₃ → 2 Na + 3 N₂ je urejena z najmanjšimi koeficienti.
trditev: KEM-SS-1/urejanje-enacb#razpad
besedilo: »$\mathrm{2\,NaN_3 \rightarrow 2\,Na + 3\,N_2}$« -/
theorem razpad : Urejena [(2, NaN3)] [(2, Na), (3, N2)] ∧
    ∀ a b c : ℕ, Urejena [(a, NaN3)] [(b, Na), (c, N2)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 2 * k ∧ c = 3 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hNa := h .Na
    have hN := h .N
    simp [atomi, NaN3, Na, N2] at hNa hN
    exact ⟨c / 3, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, NaN3, Na, N2] <;> ring

/-- Izpodrivanje: Fe + CuSO₄ → FeSO₄ + Cu je urejena.
trditev: KEM-SS-1/urejanje-enacb#izpodrivanje
besedilo: »$\mathrm{Fe + CuSO_4 \rightarrow FeSO_4 + Cu}$« -/
theorem izpodrivanje : Urejena [(1, Fe), (1, CuSO4)] [(1, FeSO4), (1, Cu)] := by
  intro e; cases e <;> rfl

/-- Dvojna zamenjava: AgNO₃ + NaCl → AgCl + NaNO₃ je urejena.
trditev: KEM-SS-1/urejanje-enacb#dvojna-zamenjava
besedilo: »$\mathrm{AgNO_3 + NaCl \rightarrow AgCl + NaNO_3}$« -/
theorem dvojna_zamenjava : Urejena [(1, AgNO3), (1, NaCl)] [(1, AgCl), (1, NaNO3)] := by
  intro e; cases e <;> rfl

/-- Apnenec: levo 1 Ca, 1 C, 3 O; desno 1 Ca, 1 C in 1 + 2 = 3 O. Urejena je s samimi koeficienti 1.
trditev: KEM-SS-1/urejanje-enacb#apnenec
besedilo: »Urejena je že: levo $1\,\mathrm{Ca}$, $1\,\mathrm{C}$, $3\,\mathrm{O}$; desno $1\,\mathrm{Ca}$, $1\,\mathrm{C}$ in $1 + 2 = 3$ atomi $\mathrm{O}$. Vsi koeficienti so $1$.« -/
theorem apnenec : Urejena [(1, CaCO3)] [(1, CaO), (1, CO2)] ∧ CaCO3 .Ca = 1 ∧ CaCO3 .C = 1 ∧ CaCO3 .O = 3 ∧
    atomi [(1, CaO), (1, CO2)] .Ca = 1 ∧ atomi [(1, CaO), (1, CO2)] .C = 1 ∧ atomi [(1, CaO), (1, CO2)] .O = 1 + 2 ∧
    1 + 2 = 3 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  intro e; cases e <;> rfl

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: levo 2 H in 2 O, desno 2 H in 1 O; kisika je desno manj.
trditev: KEM-SS-1/urejanje-enacb#primer1-stetje
besedilo: »Preštejemo: levo $2\,\mathrm{H}$ in $2\,\mathrm{O}$, desno $2\,\mathrm{H}$ in $1\,\mathrm{O}$. Kisika je desno premalo.« -/
theorem primer1_stetje : atomi [(1, H2), (1, O2)] .H = 2 ∧ atomi [(1, H2), (1, O2)] .O = 2 ∧ atomi [(1, H2O)] .H = 2 ∧
    atomi [(1, H2O)] .O = 1 ∧ atomi [(1, H2O)] .O < atomi [(1, H2), (1, O2)] .O := ⟨rfl, rfl, rfl, rfl, by decide⟩

/-- Primer 1, korak 2: 2 H₂O ima 4 H in 2 O.
trditev: KEM-SS-1/urejanje-enacb#primer1-voda
besedilo: »Pred vodo napišemo $2$, ker indeksa ne smemo spremeniti. Desno je zdaj $4\,\mathrm{H}$ in $2\,\mathrm{O}$.« -/
theorem primer1_voda : atomi [(2, H2O)] .H = 4 ∧ atomi [(2, H2O)] .O = 2 := ⟨rfl, rfl⟩

/-- Primer 1, korak 3: levo je bilo premalo vodika (2 < 4), 2 H₂ da 2 · 2 = 4 atome.
trditev: KEM-SS-1/urejanje-enacb#primer1-vodik
besedilo: »Vodika je zdaj levo premalo, zato pred $\mathrm{H_2}$ napišemo $2$: levo so $2 \cdot 2 = 4$ atomi $\mathrm{H}$.« -/
theorem primer1_vodik : atomi [(1, H2), (1, O2)] .H < atomi [(2, H2O)] .H ∧ atomi [(2, H2), (1, O2)] .H = 2 * 2 ∧
    2 * 2 = 4 := ⟨by decide, rfl, rfl⟩

/-- Primer 1, korak 4: na obeh straneh 4 H in 2 O.
trditev: KEM-SS-1/urejanje-enacb#primer1-preizkus
besedilo: »Preverimo: levo $4\,\mathrm{H}$ in $2\,\mathrm{O}$, desno $4\,\mathrm{H}$ in $2\,\mathrm{O}$.« -/
theorem primer1_preizkus : atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2), (1, O2)] .O = 2 ∧ atomi [(2, H2O)] .H = 4 ∧
    atomi [(2, H2O)] .O = 2 := ⟨rfl, rfl, rfl, rfl⟩

/-- Primer 1, odgovor: koeficienti 2, 1, 2 so najmanjši.
trditev: KEM-SS-1/urejanje-enacb#primer1-odgovor
besedilo: »Urejena enačba je $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$« -/
theorem primer1_odgovor : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧
    ∀ a b c : ℕ, Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    simp [atomi, H2, O2, H2O] at hH hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2, O2, H2O] <;> ring

/-- Primer 2, korak 1: 3 C levo zahtevajo koeficient 3 pred CO₂.
trditev: KEM-SS-1/urejanje-enacb#primer2-ogljik
besedilo: »Ogljik: levo $3\,\mathrm{C}$, zato desno $3\,\mathrm{CO_2}$.« -/
theorem primer2_ogljik (b c d : ℕ) : atomi [(1, C3H8), (b, O2)] .C = 3 ∧
    (atomi [(1, C3H8), (b, O2)] .C = atomi [(c, CO2), (d, H2O)] .C ↔ c = 3) := by
  simp [atomi, C3H8, O2, CO2, H2O]; omega

/-- Primer 2, korak 2: 8 H levo zahteva koeficient 4 pred vodo, 4 · 2 = 8.
trditev: KEM-SS-1/urejanje-enacb#primer2-vodik
besedilo: »Vodik: levo $8\,\mathrm{H}$, zato desno $4\,\mathrm{H_2O}$, saj je $4 \cdot 2 = 8$.« -/
theorem primer2_vodik (b c d : ℕ) : atomi [(1, C3H8), (b, O2)] .H = 8 ∧
    (atomi [(1, C3H8), (b, O2)] .H = atomi [(c, CO2), (d, H2O)] .H ↔ d = 4) ∧ 4 * 2 = 8 := by
  simp [atomi, C3H8, O2, CO2, H2O]; omega

/-- Primer 2, korak 3: desno je 3 · 2 + 4 = 10 atomov O, zato 10 : 2 = 5 molekul O₂.
trditev: KEM-SS-1/urejanje-enacb#primer2-kisik
besedilo: »Kisik desno: $3 \cdot 2 + 4 = 10$ atomov. Ena molekula $\mathrm{O_2}$ ima $2$ atoma, zato potrebujemo $10 : 2 = 5$ molekul.« -/
theorem primer2_kisik (b : ℕ) : atomi [(3, CO2), (4, H2O)] .O = 3 * 2 + 4 ∧ 3 * 2 + 4 = 10 ∧ O2 .O = 2 ∧ 10 / 2 = 5 ∧
    (atomi [(1, C3H8), (b, O2)] .O = atomi [(3, CO2), (4, H2O)] .O ↔ b = 5) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  simp [atomi, C3H8, O2, CO2, H2O]; omega

/-- Primer 2, korak 4: na obeh straneh 3 C, 8 H in 10 O.
trditev: KEM-SS-1/urejanje-enacb#primer2-preizkus
besedilo: »Preverimo: levo $3\,\mathrm{C}$, $8\,\mathrm{H}$, $10\,\mathrm{O}$; desno $3\,\mathrm{C}$, $8\,\mathrm{H}$, $10\,\mathrm{O}$.« -/
theorem primer2_preizkus : (atomi [(1, C3H8), (5, O2)] .C = 3 ∧ atomi [(1, C3H8), (5, O2)] .H = 8 ∧
    atomi [(1, C3H8), (5, O2)] .O = 10) ∧ atomi [(3, CO2), (4, H2O)] .C = 3 ∧ atomi [(3, CO2), (4, H2O)] .H = 8 ∧
    atomi [(3, CO2), (4, H2O)] .O = 10 := ⟨⟨rfl, rfl, rfl⟩, rfl, rfl, rfl⟩

/-- Primer 2, odgovor: koeficienti 1, 5, 3, 4 so najmanjši.
trditev: KEM-SS-1/urejanje-enacb#primer2-odgovor
besedilo: »Urejena enačba je $\mathrm{C_3H_8 + 5\,O_2 \rightarrow 3\,CO_2 + 4\,H_2O}$« -/
theorem primer2_odgovor : Urejena [(1, C3H8), (5, O2)] [(3, CO2), (4, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 5 * k ∧ c = 3 * k ∧ d = 4 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C3H8, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 4, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C3H8, O2, CO2, H2O] <;> ring

/-- Primer 3, obrazec: razmerje množin je razmerje koeficientov (oboje iz obsega reakcije `ξ`: `n = ν ξ`).
trditev: KEM-SS-1/urejanje-enacb#primer3-obrazec
besedilo: »$\dfrac{n(\mathrm{O_2})}{n(\mathrm{Al})} = \dfrac{\nu(\mathrm{O_2})}{\nu(\mathrm{Al})}$« -/
theorem primer3_obrazec (nA nB νA νB ξ : ℝ) (hξ : ξ ≠ 0) (hA : nA = νA * ξ) (hB : nB = νB * ξ) :
    nB / nA = νB / νA := by rw [hA, hB, mul_div_mul_right _ _ hξ]

example := primer3_obrazec 0.2 0.15 4 3 0.05 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: kisik levo 2, desno 3; najmanjši skupni večkratnik je 6 = 3 · 2 = 2 · 3.
trditev: KEM-SS-1/urejanje-enacb#primer3-kisik
besedilo: »Kisik: levo $2$, desno $3$ atomi. Najmanjši skupni večkratnik je $6$, zato napišemo $3\,\mathrm{O_2}$ in $2\,\mathrm{Al_2O_3}$, saj je $3 \cdot 2 = 6$ in $2 \cdot 3 = 6$.« -/
theorem primer3_kisik : O2 .O = 2 ∧ Al2O3 .O = 3 ∧ Nat.lcm 2 3 = 6 ∧ atomi [(3, O2)] .O = 3 * 2 ∧ 3 * 2 = 6 ∧
    atomi [(2, Al2O3)] .O = 2 * 3 ∧ 2 * 3 = 6 := ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Aluminij in kisik: koeficienti 4, 3, 2 so najmanjši.
pomozno -/
theorem aluminij_min : Urejena [(4, Al), (3, O2)] [(2, Al2O3)] ∧
    ∀ a b c : ℕ, Urejena [(a, Al), (b, O2)] [(c, Al2O3)] ↔
      ∃ k : ℕ, a = 4 * k ∧ b = 3 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hAl := h .Al
    have hO := h .O
    simp [atomi, Al, O2, Al2O3] at hAl hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Al, O2, Al2O3] <;> ring

/-- Primer 3, korak 2: 2 Al₂O₃ ima 2 · 2 = 4 atome Al, zato 4 Al; enačba 4 Al + 3 O₂ → 2 Al₂O₃ je urejena.
trditev: KEM-SS-1/urejanje-enacb#primer3-aluminij
besedilo: »Desno so zdaj $2 \cdot 2 = 4$ atomi $\mathrm{Al}$, zato levo $4\,\mathrm{Al}$: $\mathrm{4\,Al + 3\,O_2 \rightarrow 2\,Al_2O_3}$.« -/
theorem primer3_aluminij (a : ℕ) : atomi [(2, Al2O3)] .Al = 2 * 2 ∧ 2 * 2 = 4 ∧
    (atomi [(a, Al), (3, O2)] .Al = atomi [(2, Al2O3)] .Al ↔ a = 4) ∧ Urejena [(4, Al), (3, O2)] [(2, Al2O3)] :=
  ⟨rfl, rfl, by simp [atomi, Al, O2, Al2O3], aluminij_min.1⟩

/-- Primer 3, korak 3: 5,4 g aluminija je 0,2 mol.
trditev: KEM-SS-1/urejanje-enacb#primer3-mnozina
besedilo: »Množina aluminija: $n(\mathrm{Al}) = \dfrac{5{,}4\,\mathrm{g}}{27\,\mathrm{g/mol}} = 0{,}2\,\mathrm{mol}$.« -/
theorem primer3_mnozina (n : ℝ) (h : n * 27 = 5.4) : n = 5.4 / 27 ∧ n = 0.2 := by constructor <;> linarith

example := primer3_mnozina 0.2 (by norm_num)

/-- Primer 3: iz ohranitve atomov se porabi 0,15 mol oziroma 4,8 g kisika; nastane 0,1 mol Al₂O₃ (M = 2 · 27 + 3 · 16 = 102), 10,2 g,
kar je 5,4 g + 4,8 g.
trditev: KEM-SS-1/urejanje-enacb#primer3-kisik-masa
besedilo: »$n(\mathrm{O_2}) = 0{,}2\,\mathrm{mol} \cdot \dfrac{3}{4} = 0{,}15\,\mathrm{mol}$, $m(\mathrm{O_2}) = 0{,}15\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} = 4{,}8\,\mathrm{g}$. Blisk porabi $4{,}8\,\mathrm{g}$ kisika. Preverba z ohranitvijo mase: nastane $0{,}1\,\mathrm{mol}$ $\mathrm{Al_2O_3}$ ($M = 102\,\mathrm{g/mol}$), to je $10{,}2\,\mathrm{g}$, kar je ravno $5{,}4\,\mathrm{g} + 4{,}8\,\mathrm{g}$.« -/
theorem primer3_kisik_masa (a b c : ℝ) (h : Ohranitev [(a, Al), (b, O2)] [(c, Al2O3)]) (hm : a * 27 = 5.4) :
    b = 0.2 * (3 / 4) ∧ b = 0.15 ∧ b * 32 = 0.15 * 32 ∧ b * 32 = 4.8 ∧ c = 0.1 ∧ (2 * 27 + 3 * 16 : ℝ) = 102 ∧
      c * 102 = 10.2 ∧ (5.4 + 4.8 : ℝ) = 10.2 := by
  obtain ⟨h1, h2⟩ := (oh_aluminij a b c).1 h
  refine ⟨?_, ?_, ?_, ?_, ?_, by norm_num, ?_, by norm_num⟩ <;> linarith

example := primer3_kisik_masa 0.2 0.15 0.1 ((oh_aluminij _ _ _).2 (by norm_num)) (by norm_num)

/-! ## Pogoste napake -/

/-- 2 H₂O ima 4 H in 2 O (ne 2 H in 1 O), H₂O pa en sam atom O.
trditev: KEM-SS-1/urejanje-enacb#napaka-koeficient
besedilo: »**Koeficient ali indeks velja le za del formule.** »$2\,\mathrm{H_2O}$ ima $2\,\mathrm{H}$ in $1\,\mathrm{O}$« ali »v $\mathrm{H_2O}$ sta $2$ atoma kisika, ker je tam dvojka«. Koeficient pomnoži vso formulo ($4\,\mathrm{H}$ in $2\,\mathrm{O}$), indeks pa velja samo za atom ali oklepaj tik pred njim.« -/
theorem napaka_koeficient : atomi [(2, H2O)] .H = 4 ∧ atomi [(2, H2O)] .O = 2 ∧ H2O .O = 1 ∧ H2O .H = 2 ∧
    ∀ (k : ℕ) e, atomi [(k, H2O)] e = k * H2O e := ⟨rfl, rfl, rfl, rfl, fun k e => by simp [atomi]⟩

/-- S 3/2 O₂ je število atomov pravo, pomnoženo z 2 da 4, 3, 2; 4 H₂ + 2 O₂ → 4 H₂O je urejena, deljena z 2 da 2, 1, 2.
trditev: KEM-SS-1/urejanje-enacb#napaka-ulomki
besedilo: »**Ulomki in neskrajšani koeficienti.** $\mathrm{2\,Al + \tfrac{3}{2}\,O_2 \rightarrow Al_2O_3}$ ima pravo število atomov, a pol molekule ne obstaja: pomnoži z $2$. Enačbo $\mathrm{4\,H_2 + 2\,O_2 \rightarrow 4\,H_2O}$ pa deli z $2$.« -/
theorem napaka_ulomki : Ohranitev [(2, Al), (3 / 2, O2)] [(1, Al2O3)] ∧ (¬ ∃ k : ℤ, (k : ℝ) = 3 / 2) ∧
    (2 * (3 / 2) : ℝ) = 3 ∧ Urejena [(2 * 2, Al), (3, O2)] [(2 * 1, Al2O3)] ∧ Urejena [(4, H2), (2, O2)] [(4, H2O)] ∧
    Urejena [(4 / 2, H2), (2 / 2, O2)] [(4 / 2, H2O)] := by
  refine ⟨(oh_aluminij _ _ _).2 (by norm_num), ?_, by norm_num, ?_, ?_, ?_⟩
  · rintro ⟨k, hk⟩
    have : (2 * k : ℝ) = 3 := by linarith
    have : 2 * k = 3 := by exact_mod_cast this
    omega
  all_goals intro e; cases e <;> rfl

/-- Povzetek: koeficient pomnoži vse atome v formuli.
trditev: KEM-SS-1/urejanje-enacb#povzetek-koeficient
besedilo: »Koeficient pomnoži vse atome v formuli.« -/
theorem povzetek_koeficient (k : ℕ) (X : Snov) : ∀ e, atomi [(k, X)] e = k * X e := koeficient.1 k X

/-- Povzetek: enačbi za vodik in propan sta urejeni.
trditev: KEM-SS-1/urejanje-enacb#povzetek-primera
besedilo: »Primera: $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$, $\mathrm{C_3H_8 + 5\,O_2 \rightarrow 3\,CO_2 + 4\,H_2O}$.« -/
theorem povzetek_primera : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧ Urejena [(1, C3H8), (5, O2)] [(3, CO2), (4, H2O)] :=
  ⟨primer1_odgovor.1, primer2_odgovor.1⟩

/-! ## Drugače -/

/-- Rja, začetek: Fe 1 : 2, O 2 : 3.
trditev: KEM-SS-1/urejanje-enacb#rja-zacetek
besedilo: »| začetek | $\mathrm{Fe + O_2 \rightarrow Fe_2O_3}$ | $1 : 2$ | $2 : 3$ |« -/
theorem rja_zacetek : atomi [(1, Fe), (1, O2)] .Fe = 1 ∧ atomi [(1, Fe2O3)] .Fe = 2 ∧ atomi [(1, Fe), (1, O2)] .O = 2 ∧
    atomi [(1, Fe2O3)] .O = 3 := ⟨rfl, rfl, rfl, rfl⟩

/-- Rja, kisik: Fe 1 : 4, O 6 : 6.
trditev: KEM-SS-1/urejanje-enacb#rja-kisik
besedilo: »| kisik | $\mathrm{Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$ | $1 : 4$ | $6 : 6$ |« -/
theorem rja_kisik : atomi [(1, Fe), (3, O2)] .Fe = 1 ∧ atomi [(2, Fe2O3)] .Fe = 4 ∧ atomi [(1, Fe), (3, O2)] .O = 6 ∧
    atomi [(2, Fe2O3)] .O = 6 := ⟨rfl, rfl, rfl, rfl⟩

/-- Rja, železo: Fe 4 : 4, O 6 : 6.
trditev: KEM-SS-1/urejanje-enacb#rja-zelezo
besedilo: »| železo | $\mathrm{4\,Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$ | $4 : 4$ | $6 : 6$ |« -/
theorem rja_zelezo : atomi [(4, Fe), (3, O2)] .Fe = 4 ∧ atomi [(2, Fe2O3)] .Fe = 4 ∧ atomi [(4, Fe), (3, O2)] .O = 6 ∧
    atomi [(2, Fe2O3)] .O = 6 := ⟨rfl, rfl, rfl, rfl⟩

/-- Najmanjši skupni večkratnik 2 in 3 je 6: levo 3 O₂, desno 2 Fe₂O₃.
trditev: KEM-SS-1/urejanje-enacb#rja-veckratnik
besedilo: »Kisik ima levo $2$ in desno $3$ atome. Najmanjši skupni večkratnik je $6$. Levo ga dobimo s $3\,\mathrm{O_2}$ ($3 \cdot 2 = 6$), desno z $2\,\mathrm{Fe_2O_3}$ ($2 \cdot 3 = 6$).« -/
theorem rja_veckratnik (b c : ℕ) : O2 .O = 2 ∧ Fe2O3 .O = 3 ∧ Nat.lcm 2 3 = 6 ∧ (atomi [(b, O2)] .O = 6 ↔ b = 3) ∧
    3 * 2 = 6 ∧ (atomi [(c, Fe2O3)] .O = 6 ↔ c = 2) ∧ 2 * 3 = 6 := by
  refine ⟨rfl, rfl, rfl, ?_, rfl, ?_, rfl⟩ <;> simp [atomi, O2, Fe2O3] <;> omega

/-- 2 Fe₂O₃ ima 2 · 2 = 4 atome železa, zato je koeficient pred Fe enak 4.
trditev: KEM-SS-1/urejanje-enacb#rja-stiri
besedilo: »Pri tem desno nastanejo $2 \cdot 2 = 4$ atomi železa, zato pred $\mathrm{Fe}$ napišemo $4$.« -/
theorem rja_stiri (a : ℕ) : atomi [(2, Fe2O3)] .Fe = 2 * 2 ∧ 2 * 2 = 4 ∧
    (atomi [(a, Fe), (3, O2)] .Fe = atomi [(2, Fe2O3)] .Fe ↔ a = 4) := ⟨rfl, rfl, by simp [atomi, Fe, O2, Fe2O3]⟩

/-- Rezultat: 4 Fe + 3 O₂ → 2 Fe₂O₃ z najmanjšimi koeficienti.
trditev: KEM-SS-1/urejanje-enacb#rja-rezultat
besedilo: »Rezultat: $\mathrm{4\,Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$« -/
theorem rja_rezultat : Urejena [(4, Fe), (3, O2)] [(2, Fe2O3)] ∧
    ∀ a b c : ℕ, Urejena [(a, Fe), (b, O2)] [(c, Fe2O3)] ↔
      ∃ k : ℕ, a = 4 * k ∧ b = 3 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hFe := h .Fe
    have hO := h .O
    simp [atomi, Fe, O2, Fe2O3] at hFe hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Fe, O2, Fe2O3] <;> ring

/-! ## Preveri se -/

/-- Etan: koeficienti 2, 7, 4, 6 so najmanjši.
trditev: KEM-SS-1/urejanje-enacb#kviz-etan
besedilo: »Rezultat je $\mathrm{2\,C_2H_6 + 7\,O_2 \rightarrow 4\,CO_2 + 6\,H_2O}$.« -/
theorem kviz_etan : Urejena [(2, C2H6), (7, O2)] [(4, CO2), (6, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C2H6), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 7 * k ∧ c = 4 * k ∧ d = 6 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C2H6, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 6, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C2H6, O2, CO2, H2O] <;> ring

/-- H₂ + O₂ → H₂O₂ je urejena po atomih, a H₂O₂ ni H₂O.
trditev: KEM-SS-1/urejanje-enacb#kviz-peroksid
besedilo: »Atomi se res ujemajo, a zapis zdaj opisuje drugo snov, ne tiste, ki nastane.« -/
theorem kviz_peroksid : Urejena [(1, H2), (1, O2)] [(1, H2O2)] ∧ H2O2 ≠ H2O := by
  refine ⟨?_, indeks.2.1⟩
  intro e; cases e <;> rfl

/-- V H₂O₂ sta 2 atoma O, levo v O₂ prav tako.
trditev: KEM-SS-1/urejanje-enacb#kviz-peroksid-kisik
besedilo: »Preštej: desno sta $2$ atoma $\mathrm{O}$, levo tudi. Napaka ni v številu atomov, ampak v snovi.« -/
theorem kviz_peroksid_kisik : atomi [(1, H2O2)] .O = 2 ∧ atomi [(1, H2), (1, O2)] .O = 2 ∧ H2O2 ≠ H2O := ⟨rfl, rfl, indeks.2.1⟩

/-- Za vodo je pravilna enačba 2 H₂ + O₂ → 2 H₂O (samo z enakima H₂ in O₂ enačbe za vodo ni mogoče urediti).
trditev: KEM-SS-1/urejanje-enacb#kviz-pok
besedilo: »Indeks je del formule. Pri »poku« nastane voda, zato je pravilno $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$.« -/
theorem kviz_pok : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧ ∀ c, ¬ Urejena [(1, H2), (1, O2)] [(c, H2O)] := by
  refine ⟨primer1_odgovor.1, fun c h => ?_⟩
  have h1 := h .H
  have h2 := h .O
  simp [atomi, H2, O2, H2O] at h1 h2
  omega

/-- Metan z eno molekulo O₂: levo 2 atoma O, desno po ureditvi vodika (2 H₂O) 4.
trditev: KEM-SS-1/urejanje-enacb#kviz-metan-ena
besedilo: »Z eno molekulo $\mathrm{O_2}$ sta levo le $2$ atoma kisika, desno pa so po urejanju vodika $4$.« -/
theorem kviz_metan_ena : atomi [(1, CH4), (1, O2)] .O = 2 ∧ atomi [(1, CO2), (2, H2O)] .O = 4 ∧
    atomi [(1, CH4)] .H = atomi [(1, CO2), (2, H2O)] .H := ⟨rfl, rfl, rfl⟩

/-- 4 je število atomov kisika na desni; molekul O₂ je polovica, 2.
trditev: KEM-SS-1/urejanje-enacb#kviz-metan-stiri
besedilo: »$4$ je število atomov kisika na desni. Ena molekula $\mathrm{O_2}$ ima dva atoma, zato je molekul pol manj.« -/
theorem kviz_metan_stiri (b : ℕ) : atomi [(1, CO2), (2, H2O)] .O = 4 ∧ O2 .O = 2 ∧
    (atomi [(1, CH4), (b, O2)] .O = atomi [(1, CO2), (2, H2O)] .O ↔ b = 4 / 2) := by
  refine ⟨rfl, rfl, ?_⟩
  simp [atomi, CH4, O2, CO2, H2O]; omega

/-- Z eno samo H₂O so desno 3 atomi O (3 : 2 = 3/2), vodik pa ni urejen; uredi ga 2 H₂O. 3/2 ni celo število.
trditev: KEM-SS-1/urejanje-enacb#kviz-metan-ulomek
besedilo: »Tako dobiš, če vode ne urediš in šteješ desno le $3$ atome kisika. Najprej uredi vodik ($2\,\mathrm{H_2O}$), koeficienti pa morajo biti cela števila.« -/
theorem kviz_metan_ulomek (d : ℕ) : atomi [(1, CO2), (1, H2O)] .O = 3 ∧ (3 / 2 : ℚ) * O2 .O = 3 ∧
    (atomi [(1, CH4)] .H = atomi [(1, CO2), (d, H2O)] .H ↔ d = 2) ∧ ¬ 2 ∣ 3 := by
  refine ⟨rfl, by norm_num [O2], ?_, by decide⟩
  simp [atomi, CH4, CO2, H2O]; omega

/-- Metan: 1, 2, 1, 2 so najmanjši koeficienti.
pomozno -/
theorem metan_min : Urejena [(1, CH4), (2, O2)] [(1, CO2), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, CH4, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, CH4, O2, CO2, H2O] <;> ring

/-- Metan: desno 2 + 2 = 4 atomi O, torej 4 : 2 = 2 molekuli O₂; enačba je urejena.
trditev: KEM-SS-1/urejanje-enacb#kviz-metan
besedilo: »$\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$: desno so $2 + 2 = 4$ atomi kisika, to sta $4 : 2 = 2$ molekuli $\mathrm{O_2}$.« -/
theorem kviz_metan : Urejena [(1, CH4), (2, O2)] [(1, CO2), (2, H2O)] ∧ atomi [(1, CO2), (2, H2O)] .O = 2 + 2 ∧ 2 + 2 = 4 ∧
    4 / 2 = 2 := ⟨metan_min.1, rfl, rfl, rfl⟩

/-- Butan: 13 je število molekul O₂, atomov je 13 · 2 = 26.
trditev: KEM-SS-1/urejanje-enacb#kviz-butan-molekule
besedilo: »$13$ je število molekul $\mathrm{O_2}$ na levi, ne število atomov. Vsaka molekula ima $2$ atoma.« -/
theorem kviz_butan_molekule : O2 .O = 2 ∧ atomi [(2, C4H10), (13, O2)] .O = 13 * 2 ∧ atomi [(2, C4H10), (13, O2)] .O ≠ 13 :=
  ⟨rfl, rfl, by decide⟩

/-- 18 dobiš z 8 + 10; v 8 CO₂ je 16 atomov O (po 2 na molekulo).
trditev: KEM-SS-1/urejanje-enacb#kviz-butan-dioksid
besedilo: »V $8\,\mathrm{CO_2}$ si štel le $8$ atomov kisika, a vsaka molekula $\mathrm{CO_2}$ ima $2$ atoma $\mathrm{O}$.« -/
theorem kviz_butan_dioksid : 8 + 10 = 18 ∧ CO2 .O = 2 ∧ atomi [(8, CO2)] .O = 16 ∧ atomi [(8, CO2)] .O ≠ 8 :=
  ⟨rfl, rfl, rfl, by decide⟩

/-- 36 dobiš, če ima voda 2 atoma O (8 · 2 + 10 · 2); v resnici ima enega, indeks 2 je pri vodiku.
trditev: KEM-SS-1/urejanje-enacb#kviz-butan-voda
besedilo: »Indeks $2$ v $\mathrm{H_2O}$ velja samo za vodik. V vsaki molekuli vode je en atom kisika.« -/
theorem kviz_butan_voda : 8 * 2 + 10 * 2 = 36 ∧ H2O .H = 2 ∧ H2O .O = 1 := ⟨rfl, rfl, rfl⟩

/-- Butan: desno 8 · 2 + 10 = 26, levo 13 · 2 = 26 atomov O; enačba je urejena (in koeficienti so najmanjši).
pomozno -/
theorem butan_min : Urejena [(2, C4H10), (13, O2)] [(8, CO2), (10, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 13 * k ∧ c = 8 * k ∧ d = 10 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C4H10, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 10, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C4H10, O2, CO2, H2O] <;> ring

/-- Butan: na obeh straneh je 26 atomov kisika in enačba je urejena.
trditev: KEM-SS-1/urejanje-enacb#kviz-butan
besedilo: »Desno: $8 \cdot 2 + 10 = 26$ atomov kisika. Levo: $13 \cdot 2 = 26$. Enačba je urejena.« -/
theorem kviz_butan : atomi [(8, CO2), (10, H2O)] .O = 8 * 2 + 10 ∧ 8 * 2 + 10 = 26 ∧ atomi [(2, C4H10), (13, O2)] .O = 13 * 2 ∧
    13 * 2 = 26 ∧ Urejena [(2, C4H10), (13, O2)] [(8, CO2), (10, H2O)] := ⟨rfl, rfl, rfl, rfl, butan_min.1⟩

/-- Izid 4,5 je vsota 2 + 3/2 + 1; pomnožena z 2 da 9.
trditev: KEM-SS-1/urejanje-enacb#kviz-rja-ulomek
besedilo: »Koeficienti morajo biti cela števila. Enačbo z $\tfrac32\,\mathrm{O_2}$ pomnoži z $2$.« -/
theorem kviz_rja_ulomek : (2 + 3 / 2 + 1 : ℚ) = 4.5 ∧ (2 * (2 + 3 / 2 + 1) : ℚ) = 9 ∧
    Urejena [(2 * 2, Fe), (3, O2)] [(2 * 1, Fe2O3)] ∧ (2 * (3 / 2) : ℚ) = 3 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  intro e; cases e <;> rfl

/-- S samimi koeficienti 1 (vsota 3) enačba ni urejena: kisika je levo 2, desno 3; v urejeni so vsi koeficienti večji od 1.
trditev: KEM-SS-1/urejanje-enacb#kviz-rja-enice
besedilo: »Enačba ni urejena: kisik je levo v parih, desno po trije atomi. Koeficienti so večji od $1$.« -/
theorem kviz_rja_enice : ¬ Urejena [(1, Fe), (1, O2)] [(1, Fe2O3)] ∧ O2 .O = 2 ∧ Fe2O3 .O = 3 ∧
    ∀ a b c : ℕ, 0 < c → Urejena [(a, Fe), (b, O2)] [(c, Fe2O3)] → 1 < a ∧ 1 < b ∧ 1 < c := by
  refine ⟨fun h => absurd (h .O) (by decide), rfl, rfl, fun a b c hc h => ?_⟩
  obtain ⟨k, rfl, rfl, rfl⟩ := (rja_rezultat.2 a b c).1 h
  omega

example := kviz_rja_enice.2.2.2 4 3 2 (by decide) rja_rezultat.1

/-- Rja: levo in desno 4 Fe in 6 O; vsota koeficientov je 4 + 3 + 2 = 9.
trditev: KEM-SS-1/urejanje-enacb#kviz-rja
besedilo: »$\mathrm{4\,Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$: levo $4$ atomi Fe in $6$ atomov O, desno prav tako. Vsota $4 + 3 + 2 = 9$.« -/
theorem kviz_rja : Urejena [(4, Fe), (3, O2)] [(2, Fe2O3)] ∧ atomi [(4, Fe), (3, O2)] .Fe = 4 ∧
    atomi [(4, Fe), (3, O2)] .O = 6 ∧ atomi [(2, Fe2O3)] .Fe = 4 ∧ atomi [(2, Fe2O3)] .O = 6 ∧ 4 + 3 + 2 = 9 :=
  ⟨rja_rezultat.1, rfl, rfl, rfl, rfl, rfl⟩

/-- Etanol: 3,5 je 7/2; desno je 7 atomov O, eden je v etanolu, iz O₂ jih pride 6.
trditev: KEM-SS-1/urejanje-enacb#kviz-etanol-pozabljen
besedilo: »Pozabil si na kisik v etanolu. Desno je $7$ atomov kisika, en je že v etanolu, zato iz $\mathrm{O_2}$ pride le $6$.« -/
theorem kviz_etanol_pozabljen : (7 / 2 : ℚ) = 3.5 ∧ atomi [(2, CO2), (3, H2O)] .O = 7 ∧ C2H5OH .O = 1 ∧ 7 - 1 = 6 ∧
    atomi [(3, O2)] .O = 6 := ⟨by norm_num, rfl, rfl, rfl, rfl⟩

/-- Etanol: 1, 3, 2, 3 so najmanjši koeficienti.
pomozno -/
theorem etanol_min : Urejena [(1, C2H5OH), (3, O2)] [(2, CO2), (3, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C2H5OH), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 3 * k ∧ c = 2 * k ∧ d = 3 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C2H5OH, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 3, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C2H5OH, O2, CO2, H2O] <;> ring

/-- Etanol: desno 2 · 2 + 3 = 7, levo 1 + 3 · 2 = 7 atomov O; enačba je urejena.
trditev: KEM-SS-1/urejanje-enacb#kviz-etanol
besedilo: »$\mathrm{C_2H_5OH + 3\,O_2 \rightarrow 2\,CO_2 + 3\,H_2O}$: desno $2 \cdot 2 + 3 = 7$ atomov kisika, levo $1 + 3 \cdot 2 = 7$.« -/
theorem kviz_etanol : Urejena [(1, C2H5OH), (3, O2)] [(2, CO2), (3, H2O)] ∧ atomi [(2, CO2), (3, H2O)] .O = 2 * 2 + 3 ∧
    2 * 2 + 3 = 7 ∧ atomi [(1, C2H5OH), (3, O2)] .O = 1 + 3 * 2 ∧ 1 + 3 * 2 = 7 := ⟨etanol_min.1, rfl, rfl, rfl, rfl⟩

/-- Posoda s 4 H₂ in 3 O₂: po `k` ponovitvah enačbe (2 H₂ + O₂ na ponovitev) sta mogoči največ 2.
pomozno -/
theorem posoda : IsGreatest {k : ℕ | 2 * k ≤ 4 ∧ 1 * k ≤ 3} 2 := ⟨by simp, fun k hk => by have := hk.1; omega⟩

/-- 4 molekule H₂ porabijo 2 molekuli O₂; od treh ostane ena.
trditev: KEM-SS-1/urejanje-enacb#kviz-posoda-ostanek
besedilo: »Štiri molekule vodika porabijo le dve molekuli kisika. Tretja molekula $\mathrm{O_2}$ ostane, atomi ne izginejo.« -/
theorem kviz_posoda_ostanek (b c : ℕ) (h : Urejena [(4, H2), (b, O2)] [(c, H2O)]) : b = 2 ∧ 3 - b = 1 := by
  have h1 := h .H
  have h2 := h .O
  simp [atomi, H2, O2, H2O] at h1 h2
  omega

example := kviz_posoda_ostanek 2 4 (by intro e; cases e <;> rfl)

/-- Za 6 molekul vode je treba 12 atomov H, v 4 molekulah H₂ jih je 8.
trditev: KEM-SS-1/urejanje-enacb#kviz-posoda-vodik
besedilo: »Za $6$ molekul vode bi potreboval $12$ atomov vodika, na sliki jih je le $8$.« -/
theorem kviz_posoda_vodik : atomi [(6, H2O)] .H = 12 ∧ atomi [(4, H2)] .H = 8 := ⟨rfl, rfl⟩

/-- 3 molekule O₂ zadoščajo za 6 molekul vode, vodika pa zmanjka: pri največjem številu ponovitev ga ostane 0.
trditev: KEM-SS-1/urejanje-enacb#kviz-posoda-kisik
besedilo: »Kisika je dovolj: tri molekule $\mathrm{O_2}$ bi zadoščale za šest molekul vode. Porabi se ves vodik.« -/
theorem kviz_posoda_kisik (k : ℕ) (hk : IsGreatest {k : ℕ | 2 * k ≤ 4 ∧ 1 * k ≤ 3} k) :
    atomi [(3, O2)] .O = atomi [(6, H2O)] .O ∧ 4 - 2 * k = 0 := by
  obtain rfl := hk.unique posoda
  exact ⟨rfl, rfl⟩

example := kviz_posoda_kisik 2 posoda

/-- Po reakciji: 4 H₂O in 1 O₂; pred njo in po njej 8 atomov H in 6 atomov O.
trditev: KEM-SS-1/urejanje-enacb#kviz-posoda
besedilo: »Na sliki so $4$ molekule $\mathrm{H_2}$ in $3$ molekule $\mathrm{O_2}$. Po enačbi $4$ molekule $\mathrm{H_2}$ porabijo $2$ molekuli $\mathrm{O_2}$ in dajo $4$ molekule $\mathrm{H_2O}$. Ostane $1$ molekula $\mathrm{O_2}$. Preizkus: pred reakcijo $8$ atomov H in $6$ atomov O, po njej $8$ atomov H in $4 + 2 = 6$ atomov O.« -/
theorem kviz_posoda (k : ℕ) (hk : IsGreatest {k : ℕ | 2 * k ≤ 4 ∧ 1 * k ≤ 3} k) :
    2 * k = 4 ∧ 1 * k = 2 ∧ 4 - 2 * k = 0 ∧ 3 - 1 * k = 1 ∧ atomi [(4, H2), (3, O2)] .H = 8 ∧ atomi [(4, H2), (3, O2)] .O = 6 ∧
      atomi [(4, H2O), (1, O2)] .H = 8 ∧ atomi [(4, H2O), (1, O2)] .O = 4 + 2 ∧ 4 + 2 = 6 := by
  obtain rfl := hk.unique posoda
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

example := kviz_posoda 2 posoda

end Evklid.Lekcije.KEM_SS_1.UrejanjeEnacb
