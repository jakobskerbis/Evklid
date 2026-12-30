/-
vir: content/lessons/KEM-SS-4/anorganske-snovi-v-industriji-in-okolju.md
sha256: deb477b2ec59f840c7e95543c76f5446550505cd2c04d336aa94c8671fcded0b
Model: množine so realna števila v mol, mase v g (kg in t s faktorjema 1000 in 10⁶), prostornine v L ali mL, molske mase v g/mol iz lekcije; enote so izpuščene.
Formula delca je preslikava, ki vsakemu elementu priredi število atomov, `q` pa naboj; `Urejena` pomeni enako atomov vsakega elementa in enak naboj na obeh straneh,
`Ohranitev` isto za množine v mol (predpostavka je zakon o ohranitvi atomov pri popolni pretvorbi). Prostornine plinov sledijo iz splošne plinske enačbe pri enakih p in T.
Oksidacijsko število klora sledi iz pravila »vsota je naboj delca« s H, Na, K +1 in O −2 (`OksCl f x`). Zaokrožene vrednosti (v lekciji z znakom »≈«) so
dokazane z mejo pol enote zadnjega mesta; kjer lekcija računa z zaokroženim vmesnim izidom (17,11, 8,555, 18,01 mol), je dokazan tak račun.
Ni v Leanu: kateri produkti nastanejo na elektrodah, moč kislin, pogoji, temperature in katalizatorji postopkov, Le Chatelierovo načelo in vpliv temperature, deleži
energije in izpustov (podatki), higroskopnost, evtrofikacija, lastnosti stekla, silicija, cementa in nanodelcev, poimenovanje, diagram poti dušika, zgodbe; napačni 2. korak
v vprašanju o aluminiju (n(Al) = n(Al₂O₃)) je ovržen z rešitvijo.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section
namespace Evklid.Lekcije.KEM_SS_4.AnorganskeSnoviVIndustrijiInOkolju

/-- Elementi lekcije in naboj `q`. -/
inductive El
  | H | C | N | O | Na | Al | P | S | Cl | K | Ca | Cu | q

/-- Delec (molekula, formulska enota ali ion): število atomov vsakega elementa in naboj `q`. -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa (oziroma skupni naboj pri `q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak skupni naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Množina (mol) atomov elementa `e` (pri `q` naboja) v danih množinah delcev. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa in naboj. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Delec NaCl: Na:1,Cl:1. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec NaOH: Na:1,O:1,H:1. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Delec H2: H:2. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Delec Cl2: Cl:2. -/
def Cl2 : Snov | .Cl => 2 | _ => 0
/-- Delec HNO3: H:1,N:1,O:3. -/
def HNO3 : Snov | .H => 1 | .N => 1 | .O => 3 | _ => 0
/-- Delec Cu1: Cu:1. -/
def Cu1 : Snov | .Cu => 1 | _ => 0
/-- Delec CuNO32: Cu:1,N:2,O:6. -/
def CuNO32 : Snov | .Cu => 1 | .N => 2 | .O => 6 | _ => 0
/-- Delec NO2: N:1,O:2. -/
def NO2 : Snov | .N => 1 | .O => 2 | _ => 0
/-- Delec CO: C:1,O:1. -/
def CO : Snov | .C => 1 | .O => 1 | _ => 0
/-- Delec O2: O:2. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Delec CO2: C:1,O:2. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Delec NO: N:1,O:1. -/
def NO : Snov | .N => 1 | .O => 1 | _ => 0
/-- Delec N2: N:2. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Delec NH3: N:1,H:3. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Delec S1: S:1. -/
def S1 : Snov | .S => 1 | _ => 0
/-- Delec SO2: S:1,O:2. -/
def SO2 : Snov | .S => 1 | .O => 2 | _ => 0
/-- Delec SO3: S:1,O:3. -/
def SO3 : Snov | .S => 1 | .O => 3 | _ => 0
/-- Delec H2SO4: H:2,S:1,O:4. -/
def H2SO4 : Snov | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Delec H2S2O7: H:2,S:2,O:7. -/
def H2S2O7 : Snov | .H => 2 | .S => 2 | .O => 7 | _ => 0
/-- Delec P2O5: P:2,O:5. -/
def P2O5 : Snov | .P => 2 | .O => 5 | _ => 0
/-- Delec K2O: K:2,O:1. -/
def K2O : Snov | .K => 2 | .O => 1 | _ => 0
/-- Delec Al2O3: Al:2,O:3. -/
def Al2O3 : Snov | .Al => 2 | .O => 3 | _ => 0
/-- Delec Al1: Al:1. -/
def Al1 : Snov | .Al => 1 | _ => 0
/-- Delec ClOm: Cl:1,O:1,q:-1. -/
def ClOm : Snov | .Cl => 1 | .O => 1 | .q => -1 | _ => 0
/-- Delec Clm: Cl:1,q:-1. -/
def Clm : Snov | .Cl => 1 | .q => -1 | _ => 0
/-- Delec Hp: H:1,q:1. -/
def Hp : Snov | .H => 1 | .q => 1 | _ => 0
/-- Delec Sladkor: C:12,H:22,O:11. -/
def Sladkor : Snov | .C => 12 | .H => 22 | .O => 11 | _ => 0
/-- Delec C1: C:1. -/
def C1 : Snov | .C => 1 | _ => 0
/-- Delec CaCO3: Ca:1,C:1,O:3. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Delec CaO: Ca:1,O:1. -/
def CaO : Snov | .Ca => 1 | .O => 1 | _ => 0
/-- Delec HClO: H:1,Cl:1,O:1. -/
def HClO : Snov | .H => 1 | .Cl => 1 | .O => 1 | _ => 0
/-- Delec HClO2: H:1,Cl:1,O:2. -/
def HClO2 : Snov | .H => 1 | .Cl => 1 | .O => 2 | _ => 0
/-- Delec HClO3: H:1,Cl:1,O:3. -/
def HClO3 : Snov | .H => 1 | .Cl => 1 | .O => 3 | _ => 0
/-- Delec HClO4: H:1,Cl:1,O:4. -/
def HClO4 : Snov | .H => 1 | .Cl => 1 | .O => 4 | _ => 0
/-- Delec NaClO: Na:1,Cl:1,O:1. -/
def NaClO : Snov | .Na => 1 | .Cl => 1 | .O => 1 | _ => 0
/-- Delec NaClO2: Na:1,Cl:1,O:2. -/
def NaClO2 : Snov | .Na => 1 | .Cl => 1 | .O => 2 | _ => 0
/-- Delec KClO3: K:1,Cl:1,O:3. -/
def KClO3 : Snov | .K => 1 | .Cl => 1 | .O => 3 | _ => 0
/-- Delec KClO4: K:1,Cl:1,O:4. -/
def KClO4 : Snov | .K => 1 | .Cl => 1 | .O => 4 | _ => 0
/-- Delec NaClO3: Na:1,Cl:1,O:3. -/
def NaClO3 : Snov | .Na => 1 | .Cl => 1 | .O => 3 | _ => 0
/-- Delec NaClO4: Na:1,Cl:1,O:4. -/
def NaClO4 : Snov | .Na => 1 | .Cl => 1 | .O => 4 | _ => 0
/-- Delec KCl: K:1,Cl:1. -/
def KCl : Snov | .K => 1 | .Cl => 1 | _ => 0
/-- Delec ClO2m: Cl:1,O:2,q:-1. -/
def ClO2m : Snov | .Cl => 1 | .O => 2 | .q => -1 | _ => 0
/-- Delec ClO3m: Cl:1,O:3,q:-1. -/
def ClO3m : Snov | .Cl => 1 | .O => 3 | .q => -1 | _ => 0
/-- Delec ClO4m: Cl:1,O:4,q:-1. -/
def ClO4m : Snov | .Cl => 1 | .O => 4 | .q => -1 | _ => 0

/-- Oksokislina klora z `n` atomi kisika. -/
def oksokislina (n : ℕ) : Snov | .H => 1 | .Cl => 1 | .O => n | _ => 0

/-- Klor ima v delcu `f` oksidacijsko število `x`: vsota oksidacijskih števil (H, Na, K +1; O −2) je enaka naboju. -/
def OksCl (f : Snov) (x : ℤ) : Prop := f .H * 1 + f .Na * 1 + f .K * 1 + f .O * (-2) + f .Cl * x = f .q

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

/-- Oksidacijsko število klora v konkretnem delcu. -/
local macro "oks_klor" : tactic => `(tactic| (
  unfold OksCl
  simp only [HClO, HClO2, HClO3, HClO4, NaClO, NaClO2, KClO3, KClO4, NaClO3, NaClO4, KCl, ClOm, ClO2m,
  ClO3m, ClO4m, Clm]
  omega))

/-- Preveri število atomov vsakega elementa. -/
local macro "vsak_atom" : tactic => `(tactic| (intro e; cases e <;> rfl))

/-- Ohranitev atomov (Na, Cl, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_sol (a b c d f : ℝ) :
    Ohranitev [(a, NaCl), (b, H2O)] [(c, NaOH), (d, H2), (f, Cl2)] ↔ c = a ∧ a = 2 * f ∧ d = f ∧ b = a := by
  constructor
  · intro h
    have hNa := h .Na
    have hCl := h .Cl
    have hH := h .H
    have hO := h .O
    simp [molAtomov, NaCl, H2O, NaOH, H2, Cl2] at hNa hCl hH hO
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, NaCl, H2O, NaOH, H2, Cl2] <;> linarith

/-- Ohranitev atomov (N, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_amoniak (a b c : ℝ) :
    Ohranitev [(a, N2), (b, H2)] [(c, NH3)] ↔ c = 2 * a ∧ b = 3 * a := by
  constructor
  · intro h
    have hN := h .N
    have hH := h .H
    simp [molAtomov, N2, H2, NH3] at hN hH
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, N2, H2, NH3] <;> linarith

/-- pomozno -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

/-! ## Klorove oksokisline -/

/-- V HClOₙ je oksidacijsko število klora 2n − 1, zato raste s številom kisikov.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#vec-kisika
besedilo: »Več kisikovih atomov pomeni višje oksidacijsko število klora« -/
theorem vec_kisika : (∀ (n : ℕ) (x : ℤ), OksCl (oksokislina n) x ↔ x = 2 * n - 1) ∧
    ∀ (n n' : ℕ) (x x' : ℤ), n < n' → OksCl (oksokislina n) x → OksCl (oksokislina n') x' → x < x' := by
  have k : ∀ (n : ℕ) (x : ℤ), OksCl (oksokislina n) x ↔ x = 2 * n - 1 := by
    intro n x; unfold OksCl; simp only [oksokislina]; omega
  refine ⟨k, fun n n' x x' h h1 h2 => ?_⟩
  rw [k] at h1 h2; omega

example := vec_kisika.2 1 4 1 7 (by norm_num) ((vec_kisika.1 _ _).2 (by norm_num)) ((vec_kisika.1 _ _).2 (by norm_num))

/-- Hipoklorasta kislina in natrijev hipoklorit.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#hipoklorasta
besedilo: »$\mathrm{HClO}$ hipoklorasta | +1« -/
theorem hipoklorasta (x : ℤ) : (OksCl HClO x ↔ x = 1) ∧ (OksCl NaClO x ↔ x = 1) := by constructor <;> oks_klor

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#klorasta
besedilo: »$\mathrm{HClO_2}$ klorasta | +3« -/
theorem klorasta (x : ℤ) : (OksCl HClO2 x ↔ x = 3) ∧ (OksCl NaClO2 x ↔ x = 3) := by constructor <;> oks_klor

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#klorova
besedilo: »$\mathrm{HClO_3}$ klorova | +5« -/
theorem klorova (x : ℤ) : (OksCl HClO3 x ↔ x = 5) ∧ (OksCl KClO3 x ↔ x = 5) := by constructor <;> oks_klor

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#perklorova
besedilo: »$\mathrm{HClO_4}$ perklorova | +7« -/
theorem perklorova (x : ℤ) : (OksCl HClO4 x ↔ x = 7) ∧ (OksCl KClO4 x ↔ x = 7) := by constructor <;> oks_klor

/-! ## Enačbe reakcij -/

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#baker-dusikova
besedilo: »$\mathrm{Cu} + 4\,\mathrm{HNO_3} \to \mathrm{Cu(NO_3)_2} + 2\,\mathrm{NO_2} + 2\,\mathrm{H_2O}$« -/
theorem baker_dusikova : Urejena [(1, Cu1), (4, HNO3)] [(1, CuNO32), (2, NO2), (2, H2O)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#katalizator-co
besedilo: »$2\,\mathrm{CO} + \mathrm{O_2} \to 2\,\mathrm{CO_2}$« -/
theorem katalizator_co : Urejena [(2, CO), (1, O2)] [(2, CO2)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#katalizator-no
besedilo: »$2\,\mathrm{NO} + 2\,\mathrm{CO} \to \mathrm{N_2} + 2\,\mathrm{CO_2}$« -/
theorem katalizator_no : Urejena [(2, NO), (2, CO)] [(1, N2), (2, CO2)] := by
  intro e; cases e <;> rfl

/-- Iz 1 + 3 = 4 molekul plina nastaneta dve.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#manj-molekul
besedilo: »zmanjša število molekul plina« -/
theorem manj_molekul : Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ 2 < 1 + 3 := ⟨by vsak_atom, by norm_num⟩

/-! ## Primer 1 -/

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-obrazec
besedilo: »$2\,\mathrm{NaCl} + 2\,\mathrm{H_2O} \to 2\,\mathrm{NaOH} + \mathrm{H_2} + \mathrm{Cl_2}$; $n = \dfrac{m}{M}$, $m = n \cdot M$« -/
theorem p1_obrazec (n m M : ℝ) (hM : 0 < M) :
    Urejena [(2, NaCl), (2, H2O)] [(2, NaOH), (1, H2), (1, Cl2)] ∧ (n = m / M ↔ m = n * M) :=
  ⟨by vsak_atom, (mnozina n m M hM).symm⟩

example := p1_obrazec 1 2 2 (by norm_num)

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-sol
besedilo: »$n(\mathrm{NaCl}) = \dfrac{1000\,\mathrm{g}}{58{,}44\,\mathrm{g/mol}} \approx 17{,}11\,\mathrm{mol}$.« -/
theorem p1_sol (n : ℝ) (h : 1000 = n * 58.44) : n = 1000 / 58.44 ∧ |n - 17.11| ≤ 0.005 := by racun

example := p1_sol (1000 / 58.44) (by norm_num)

/-- Račun z zaokroženo množino 17,11 mol.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-naoh
besedilo: »Iz enačbe je $n(\mathrm{NaOH}) = n(\mathrm{NaCl}) \approx 17{,}11\,\mathrm{mol}$, zato $m(\mathrm{NaOH}) = 17{,}11 \cdot 40{,}00\,\mathrm{g} = 684{,}4\,\mathrm{g}$.« -/
theorem p1_naoh (a b c d f : ℝ) (h : Ohranitev [(a, NaCl), (b, H2O)] [(c, NaOH), (d, H2), (f, Cl2)]) (ha : a = 17.11) :
    c = a ∧ c = 17.11 ∧ c * 40.00 = 17.11 * 40.00 ∧ c * 40.00 = 684.4 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_sol a b c d f).1 h
  subst ha; racun

example := p1_naoh 17.11 17.11 17.11 8.555 8.555 ((oh_sol _ _ _ _ _).2 (by norm_num)) rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-klor
besedilo: »Klora je pol manj, ker dva klorida dasta eno molekulo $\mathrm{Cl_2}$: $n(\mathrm{Cl_2}) \approx 8{,}555\,\mathrm{mol}$.« -/
theorem p1_klor (a b c d f : ℝ) (h : Ohranitev [(a, NaCl), (b, H2O)] [(c, NaOH), (d, H2), (f, Cl2)]) (ha : a = 17.11) :
    f = a / 2 ∧ Cl2 .Cl = 2 ∧ f = 8.555 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_sol a b c d f).1 h
  exact ⟨by linarith, rfl, by linarith⟩

example := p1_klor 17.11 17.11 17.11 8.555 8.555 ((oh_sol _ _ _ _ _).2 (by norm_num)) rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-masa-klora
besedilo: »$m(\mathrm{Cl_2}) = 8{,}555 \cdot 70{,}90\,\mathrm{g} \approx 606{,}5\,\mathrm{g}$.« -/
theorem p1_masa_klora (m : ℝ) (h : 8.555 = m / 70.90) : m = 8.555 * 70.90 ∧ |m - 606.5| ≤ 0.05 := by
  have := (mnozina _ _ _ (by norm_num)).2 h
  subst this; racun

example := p1_masa_klora (8.555 * 70.90) (by norm_num)

/-- Nezaokroženo: 684,46 g in 606,61 g, na gram 684 g in 607 g.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p1-odgovor
besedilo: »nastane okoli $684\,\mathrm{g}$ natrijevega hidroksida in $607\,\mathrm{g}$ klora« -/
theorem p1_odgovor (a b c d f : ℝ) (h : Ohranitev [(a, NaCl), (b, H2O)] [(c, NaOH), (d, H2), (f, Cl2)]) (hm : 1000 = a * 58.44) :
    |c * 40.00 - 684| ≤ 0.5 ∧ |f * 70.90 - 607| ≤ 0.5 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_sol a b c d f).1 h
  racun

example := p1_odgovor (1000 / 58.44) (1000 / 58.44) (1000 / 58.44) (500 / 58.44) (500 / 58.44) ((oh_sol _ _ _ _ _).2 (by norm_num))
  (by norm_num)

/-! ## Primer 2 -/

/-- Iz splošne plinske enačbe pV = nRT pri enakih p in T.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p2-prostornine
besedilo: »Pri enakih pogojih je razmerje prostornin plinov enako razmerju množin v enačbi.« -/
theorem p2_prostornine (p R T V₁ V₂ n₁ n₂ : ℝ) (hp : 0 < p) (hR : 0 < R) (hT : 0 < T)
    (e1 : p * V₁ = n₁ * R * T) (e2 : p * V₂ = n₂ * R * T) : V₁ / V₂ = n₁ / n₂ := by
  have k1 : V₁ = n₁ * (R * T / p) := by field_simp; linarith
  have k2 : V₂ = n₂ * (R * T / p) := by field_simp; linarith
  rw [k1, k2, mul_div_mul_right _ _ (by positivity)]

example := p2_prostornine 1 1 1 3 1 3 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prostornine plinov pri enakih pogojih: V = n · Vm.
pomozno -/
theorem amoniak_v {a b c Vm VN VH VA : ℝ} (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (h1 : VN = a * Vm) (h2 : VH = b * Vm)
    (h3 : VA = c * Vm) : VH = 3 * VN ∧ VA = 2 * VN := by
  obtain ⟨k1, k2⟩ := (oh_amoniak a b c).1 h
  subst h1 h2 h3 k1 k2; constructor <;> ring

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p2-vodik
besedilo: »$V(\mathrm{H_2}) = 3 \cdot 60\,\mathrm{L} = 180\,\mathrm{L}$.« -/
theorem p2_vodik (a b c Vm VN VH VA : ℝ) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (h1 : VN = a * Vm) (h2 : VH = b * Vm)
    (h3 : VA = c * Vm) (hN : VN = 60) : VH = 3 * 60 ∧ VH = 180 := by
  have k := (amoniak_v h h1 h2 h3).1
  constructor <;> linarith

example := p2_vodik 2 6 4 30 60 180 120 ((oh_amoniak _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num) rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p2-amoniak
besedilo: »$V(\mathrm{NH_3}) = 2 \cdot 60\,\mathrm{L} = 120\,\mathrm{L}$; iz $240\,\mathrm{L}$ plinov nastane $120\,\mathrm{L}$, prostornina se razpolovi.« -/
theorem p2_amoniak (a b c Vm VN VH VA : ℝ) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (h1 : VN = a * Vm) (h2 : VH = b * Vm)
    (h3 : VA = c * Vm) (hN : VN = 60) : VA = 2 * 60 ∧ VA = 120 ∧ VN + VH = 240 ∧ VA = (VN + VH) / 2 := by
  have k := amoniak_v h h1 h2 h3
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [k.1, k.2]

example := p2_amoniak 2 6 4 30 60 180 120 ((oh_amoniak _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num) rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p2-odgovor
besedilo: »potrebujemo $180\,\mathrm{L}$ vodika, nastalo bi $120\,\mathrm{L}$ amoniaka« -/
theorem p2_odgovor (a b c Vm VN VH VA : ℝ) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)]) (h1 : VN = a * Vm) (h2 : VH = b * Vm)
    (h3 : VA = c * Vm) (hN : VN = 60) : VH = 180 ∧ VA = 120 :=
  ⟨(p2_vodik a b c Vm VN VH VA h h1 h2 h3 hN).2, (p2_amoniak a b c Vm VN VH VA h h1 h2 h3 hN).2.1⟩

example := p2_odgovor 2 6 4 30 60 180 120 ((oh_amoniak _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Primer 3 -/

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-obrazec
besedilo: »$m = \rho \cdot V$, $m(\mathrm{H_2SO_4}) = w \cdot m$, $n = \dfrac{m}{M}$« -/
theorem p3_obrazec (rho V m w mk n M : ℝ) (hV : 0 < V) (hm : 0 < m) (hM : 0 < M) (h1 : rho = m / V) (h2 : w = mk / m) (h3 : mk = n * M) :
    m = rho * V ∧ mk = w * m ∧ n = mk / M :=
  ⟨by rw [h1]; field_simp, by rw [h2]; field_simp, (mnozina _ _ _ hM).1 h3⟩

example := p3_obrazec 2 1 2 0.5 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-so2
besedilo: »$\mathrm{S} + \mathrm{O_2} \to \mathrm{SO_2}$« -/
theorem p3_so2 : Urejena [(1, S1), (1, O2)] [(1, SO2)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-so3
besedilo: »$2\,\mathrm{SO_2} + \mathrm{O_2} \rightleftharpoons 2\,\mathrm{SO_3}$« -/
theorem p3_so3 : Urejena [(2, SO2), (1, O2)] [(2, SO3)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-oleum
besedilo: »$\mathrm{SO_3} + \mathrm{H_2SO_4} \to \mathrm{H_2S_2O_7}$« -/
theorem p3_oleum : Urejena [(1, SO3), (1, H2SO4)] [(1, H2S2O7)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-redcenje
besedilo: »$\mathrm{H_2S_2O_7} + \mathrm{H_2O} \to 2\,\mathrm{H_2SO_4}$« -/
theorem p3_redcenje : Urejena [(1, H2S2O7), (1, H2O)] [(2, H2SO4)] := by
  intro e; cases e <;> rfl

/-- Pomožna ohranitev žvepla: `x` S → `y` SO₂ → `z` SO₃, ta s `k` kisline da `u` oleuma, ta pa `v` kisline.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-zveplo-kislina
besedilo: »Vsak atom S konča v eni molekuli kisline (oleum le vrne kislino, ki jo je vzel), zato je $n(\mathrm{S}) = n(\mathrm{H_2SO_4})$.« -/
theorem p3_zveplo_kislina (x o y o' z k u w v : ℝ) (h1 : Ohranitev [(x, S1), (o, O2)] [(y, SO2)])
    (h2 : Ohranitev [(y, SO2), (o', O2)] [(z, SO3)]) (h3 : Ohranitev [(z, SO3), (k, H2SO4)] [(u, H2S2O7)])
    (h4 : Ohranitev [(u, H2S2O7), (w, H2O)] [(v, H2SO4)]) : u = k ∧ v - k = x := by
  have a := h1 .S
  have b := h2 .S
  have c := h3 .S
  have c' := h3 .H
  have d := h4 .S
  simp [molAtomov, S1, O2, SO2, SO3, H2SO4, H2S2O7, H2O] at a b c c' d
  constructor <;> linarith

example := p3_zveplo_kislina 1 1 1 (1 / 2) 1 1 1 1 2 (by intro e; cases e <;> norm_num [molAtomov, S1, O2, SO2])
  (by intro e; cases e <;> norm_num [molAtomov, O2, SO2, SO3]) (by intro e; cases e <;> norm_num [molAtomov, SO3, H2SO4, H2S2O7])
  (by intro e; cases e <;> norm_num [molAtomov, H2O, H2SO4, H2S2O7])

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-masa
besedilo: »Masa raztopine: $m = 1{,}84 \cdot 1000\,\mathrm{g} = 1840\,\mathrm{g}$; čiste kisline $1840 \cdot 0{,}96\,\mathrm{g} = 1766{,}4\,\mathrm{g}$.« -/
theorem p3_masa (m mk : ℝ) (h1 : 1.84 = m / 1000) (h2 : 0.96 = mk / m) (hm : 0 < m) :
    m = 1.84 * 1000 ∧ m = 1840 ∧ mk = 1840 * 0.96 ∧ mk = 1766.4 := by
  obtain rfl : m = 1840 := by linarith
  have := (mnozina _ _ _ (by norm_num)).2 h2
  subst this; norm_num

example := p3_masa 1840 1766.4 (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-mnozina
besedilo: »$n(\mathrm{H_2SO_4}) = \dfrac{1766{,}4\,\mathrm{g}}{98{,}07\,\mathrm{g/mol}} \approx 18{,}01\,\mathrm{mol}$.« -/
theorem p3_mnozina (n : ℝ) (h : 1766.4 = n * 98.07) : n = 1766.4 / 98.07 ∧ |n - 18.01| ≤ 0.005 := by racun

example := p3_mnozina (1766.4 / 98.07) (by norm_num)

/-- Račun z zaokroženo množino 18,01 mol.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-masa-zvepla
besedilo: »$m(\mathrm{S}) = 18{,}01 \cdot 32{,}06\,\mathrm{g} \approx 577{,}4\,\mathrm{g}$.« -/
theorem p3_masa_zvepla (m : ℝ) (h : 18.01 = m / 32.06) : m = 18.01 * 32.06 ∧ |m - 577.4| ≤ 0.05 := by
  have := (mnozina _ _ _ (by norm_num)).2 h
  subst this; racun

example := p3_masa_zvepla (18.01 * 32.06) (by norm_num)

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p3-odgovor
besedilo: »za liter koncentrirane kisline potrebujemo okoli $577\,\mathrm{g}$ žvepla.« -/
theorem p3_odgovor (m mk n : ℝ) (h1 : 1.84 = m / 1000) (h2 : 0.96 = mk / m) (hm : 0 < m) (h3 : mk = n * 98.07) : |n * 32.06 - 577| ≤ 0.5 := by
  have k := (p3_masa m mk h1 h2 hm).2.2.2
  subst k; racun

example := p3_odgovor 1840 1766.4 (1766.4 / 98.07) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Masa fosforja v P₂O₅: na mol oksida sta dva mola atomov P.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p4-obrazec
besedilo: »$m(\mathrm{P_2O_5}) = w \cdot m$; $m(\mathrm{P}) = m(\mathrm{P_2O_5}) \cdot \dfrac{2 M(\mathrm{P})}{M(\mathrm{P_2O_5})}$« -/
theorem p4_obrazec (w m mO n MP MO mP : ℝ) (hm : 0 < m) (hM : 0 < MO) (h1 : w = mO / m) (h2 : mO = n * MO)
    (h3 : mP = molAtomov [(n, P2O5)] .P * MP) : mO = w * m ∧ mP = mO * (2 * MP / MO) := by
  refine ⟨by rw [h1]; field_simp, ?_⟩
  simp [molAtomov, P2O5] at h3
  rw [h3, h2]; field_simp

example := p4_obrazec 0.5 2 1 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [molAtomov, P2O5])

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p4-oksid
besedilo: »$m(\mathrm{P_2O_5}) = 0{,}20 \cdot 50\,\mathrm{g} = 10\,\mathrm{g}$« -/
theorem p4_oksid (m : ℝ) (h : 0.20 = m / 50) : m = 0.20 * 50 ∧ m = 10 := by racun

example := p4_oksid 10 (by norm_num)

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p4-delez
besedilo: »V eni formulski enoti $\mathrm{P_2O_5}$ sta dva atoma P: masni delež fosforja je $\dfrac{2 \cdot 30{,}97}{141{,}94} \approx 0{,}4364$.« -/
theorem p4_delez : P2O5 .P = 2 ∧ |2 * 30.97 / 141.94 - (0.4364 : ℝ)| ≤ 0.00005 := ⟨rfl, by racun⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#p4-fosfor
besedilo: »$m(\mathrm{P}) = 10\,\mathrm{g} \cdot 0{,}4364 \approx 4{,}36\,\mathrm{g}$. Fosforja je manj kot polovica oznake« -/
theorem p4_fosfor (mO mP : ℝ) (h1 : 0.20 = mO / 50) (h2 : mP = mO * (2 * 30.97 / 141.94)) :
    |10 * 0.4364 - (4.36 : ℝ)| ≤ 0.005 ∧ |mP - 4.36| ≤ 0.005 ∧ mP < mO / 2 := by
  obtain rfl : mO = 10 := by linarith
  subst h2; racun

example := p4_fosfor 10 (10 * (2 * 30.97 / 141.94)) (by norm_num) rfl

/-! ## Pogoste napake in povzetek -/

/-- 20 % P₂O₅ pomeni le okoli 8,7 % fosforja, 44 % od tega.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#npk-20
besedilo: »Pomeni 20 % $\mathrm{P_2O_5}$; fosforja je le okoli $44\,\%$ tega.« -/
theorem npk_20 (m mO mP : ℝ) (hm : 0 < m) (h1 : mO = 0.20 * m) (h2 : mP = mO * (2 * 30.97 / 141.94)) :
    |mP / mO - 0.44| ≤ 0.005 ∧ mP ≠ 0.20 * m := by
  have k : 0 < mO := by rw [h1]; positivity
  constructor
  · rw [h2, mul_div_cancel_left₀ _ k.ne']; racun
  · rw [h2, h1]; intro h; nlinarith

example := npk_20 50 10 (10 * (2 * 30.97 / 141.94)) (by norm_num) (by norm_num) rfl

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#povzetek-oksokisline
besedilo: »$\mathrm{HClO}$ (+1), $\mathrm{HClO_2}$ (+3), $\mathrm{HClO_3}$ (+5), $\mathrm{HClO_4}$ (+7)« -/
theorem povzetek_oksokisline (x : ℤ) :
    (OksCl HClO x ↔ x = 1) ∧ (OksCl HClO2 x ↔ x = 3) ∧ (OksCl HClO3 x ↔ x = 5) ∧ (OksCl HClO4 x ↔ x = 7) :=
  ⟨(hipoklorasta x).1, (klorasta x).1, (klorova x).1, (perklorova x).1⟩

/-! ## Preveri se -/

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz2-oksid
besedilo: »To je masa $\mathrm{K_2O}$. Oznaka podaja kalij kot oksid; del mase je kisik.« -/
theorem kviz2_oksid (mK : ℝ) (h : mK = 0.20 * 1000 * (2 * 39.10 / 94.20)) : (0.20 * 1000 : ℝ) = 200 ∧ mK < 200 := by racun

example := kviz2_oksid _ rfl

/-- Z enim atomom kalija namesto dveh dobiš 83 g.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz2-en-atom
besedilo: »Pozabil si, da sta v $\mathrm{K_2O}$ dva atoma kalija.« -/
theorem kviz2_en_atom : K2O .K = 2 ∧ |200 * (39.10 / 94.20) - (83 : ℝ)| ≤ 0.5 ∧ (200 : ℝ) * (39.10 / 94.20) ≠ 200 * (2 * 39.10 / 94.20) :=
  ⟨rfl, by racun, by norm_num⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz2
besedilo: »$m(\mathrm{K_2O}) = 0{,}20 \cdot 1000\,\mathrm{g} = 200\,\mathrm{g}$; $m(\mathrm{K}) = 200\,\mathrm{g} \cdot \dfrac{2 \cdot 39{,}10}{94{,}20} \approx 166\,\mathrm{g}$.« -/
theorem kviz2 (mO n mK : ℝ) (h1 : 0.20 = mO / 1000) (h2 : mO = n * 94.20) (h3 : mK = molAtomov [(n, K2O)] .K * 39.10) :
    mO = 0.20 * 1000 ∧ mO = 200 ∧ mK = 200 * (2 * 39.10 / 94.20) ∧ |mK - 166| ≤ 0.5 := by
  simp [molAtomov, K2O] at h3
  racun

example := kviz2 200 (200 / 94.20) (200 / 94.20 * 2 * 39.10) (by norm_num) (by norm_num) (by simp [molAtomov, K2O])

/-- Molska masa Al₂O₃ iz 26,98 in 16,00; 1 t = 1000 kg = 10⁶ g.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz3-molska
besedilo: »Molska masa in pretvorba tone v gram ($10^6\,\mathrm{g}$) sta pravilni.« -/
theorem kviz3_molska : (Al2O3 .Al : ℝ) * 26.98 + (Al2O3 .O : ℝ) * 16.00 = 101.96 ∧ (1000 * 1000 : ℝ) = 10 ^ 6 := by
  constructor
  · simp [Al2O3]; norm_num
  · norm_num

/-- Napačni račun (n(Al) = n(Al₂O₃) = 9808 mol) da 265 kg, pravi izid pa je dvakrat večji.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz3-dva-atoma
besedilo: »Iz ene formulske enote $\mathrm{Al_2O_3}$ nastaneta dva atoma Al, zato rezultat ne more biti pravilen.« -/
theorem kviz3_dva_atoma (n b c : ℝ) (hn : 1.00 * 10 ^ 6 = n * 101.96) (h : Ohranitev [(n, Al2O3)] [(b, Al1), (c, O2)]) :
    Al2O3 .Al = 2 ∧ b = 2 * n ∧ |n * 26.98 / 1000 - 265| ≤ 0.5 ∧ b * 26.98 / 1000 ≠ 265 := by
  have := h .Al
  simp [molAtomov, Al2O3, Al1, O2] at this
  norm_num at hn
  refine ⟨rfl, by linarith, by racun, fun k => ?_⟩
  linarith

example := kviz3_dva_atoma (1.00 * 10 ^ 6 / 101.96) (2 * (1.00 * 10 ^ 6 / 101.96)) (1.5 * (1.00 * 10 ^ 6 / 101.96)) (by norm_num)
  (by intro e; cases e <;> norm_num [molAtomov, Al2O3, Al1, O2])

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz3
besedilo: »V $\mathrm{Al_2O_3}$ sta dva aluminija: $n(\mathrm{Al}) = 2 \cdot 9808 = 19616\,\mathrm{mol}$ in $m(\mathrm{Al}) \approx 529\,\mathrm{kg}$.« -/
theorem kviz3 (n b c : ℝ) (hn : 1.00 * 10 ^ 6 = n * 101.96) (h : Ohranitev [(n, Al2O3)] [(b, Al1), (c, O2)]) :
    Al2O3 .Al = 2 ∧ |n - 9808| ≤ 0.5 ∧ b = 2 * n ∧ (2 * 9808 : ℝ) = 19616 ∧ |b - 19616| ≤ 0.5 ∧ |b * 26.98 / 1000 - 529| ≤ 0.5 := by
  have := h .Al
  simp [molAtomov, Al2O3, Al1, O2] at this
  norm_num at hn
  refine ⟨rfl, ?_, ?_, ?_, ?_, ?_⟩ <;> racun

example := kviz3 (1.00 * 10 ^ 6 / 101.96) (2 * (1.00 * 10 ^ 6 / 101.96)) (1.5 * (1.00 * 10 ^ 6 / 101.96)) (by norm_num)
  (by intro e; cases e <;> norm_num [molAtomov, Al2O3, Al1, O2])

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz5-klor
besedilo: »$\mathrm{ClO^-} + \mathrm{Cl^-} + 2\,\mathrm{H^+} \to \mathrm{Cl_2} + \mathrm{H_2O}$« -/
theorem kviz5_klor : Urejena [(1, ClOm), (1, Clm), (2, Hp)] [(1, Cl2), (1, H2O)] := by
  intro e; cases e <;> rfl

/-- Sladkor ima vodik in kisik v razmerju 2 : 1, kot voda; ostane 12 atomov ogljika.
trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz6-sladkor
besedilo: »sladkorju odvzame vodik in kisik v razmerju $2 : 1$, $\mathrm{C_{12}H_{22}O_{11} \to 12\,C + 11\,H_2O}$« -/
theorem kviz6_sladkor : Urejena [(1, Sladkor)] [(12, C1), (11, H2O)] ∧ Sladkor .H = 2 * Sladkor .O ∧ H2O .H = 2 * H2O .O :=
  ⟨by vsak_atom, rfl, rfl⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz8-perklorat
besedilo: »$\mathrm{NaClO_3}$ je natrijev klorat (Cl +5). Perklorat ima štiri kisikove atome: $\mathrm{NaClO_4}$.« -/
theorem kviz8_perklorat (x : ℤ) : (OksCl NaClO3 x ↔ x = 5) ∧ (OksCl NaClO4 x ↔ x = 7) ∧ NaClO4 .O = 4 ∧ NaClO3 .O ≠ 4 := by
  refine ⟨by oks_klor, by oks_klor, rfl, by decide⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz8-klorid
besedilo: »$\mathrm{KCl}$ nima kisika« -/
theorem kviz8_klorid (x : ℤ) : KCl .O = 0 ∧ KClO3 .O = 3 ∧ (OksCl KCl x ↔ x = -1) := ⟨rfl, rfl, by oks_klor⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz8
besedilo: »Z več kisika raste oksidacijsko število klora: klorid $\mathrm{Cl^-}$ (−1), hipoklorit $\mathrm{ClO^-}$ (+1), klorit $\mathrm{ClO_2^-}$ (+3), klorat $\mathrm{ClO_3^-}$ (+5), perklorat $\mathrm{ClO_4^-}$ (+7).« -/
theorem kviz8 (x : ℤ) : (OksCl Clm x ↔ x = -1) ∧ (OksCl ClOm x ↔ x = 1) ∧ (OksCl ClO2m x ↔ x = 3) ∧ (OksCl ClO3m x ↔ x = 5) ∧
    (OksCl ClO4m x ↔ x = 7) ∧ Clm .O < ClOm .O ∧ ClOm .O < ClO2m .O ∧ ClO2m .O < ClO3m .O ∧ ClO3m .O < ClO4m .O := by
  refine ⟨by oks_klor, by oks_klor, by oks_klor, by oks_klor, by oks_klor, by decide, by decide, by decide, by decide⟩

/-- trditev: KEM-SS-4/anorganske-snovi-v-industriji-in-okolju#kviz10-apnenec
besedilo: »$\mathrm{CaCO_3 \to CaO + CO_2}$« -/
theorem kviz10_apnenec : Urejena [(1, CaCO3)] [(1, CaO), (1, CO2)] := by
  intro e; cases e <;> rfl

end Evklid.Lekcije.KEM_SS_4.AnorganskeSnoviVIndustrijiInOkolju
