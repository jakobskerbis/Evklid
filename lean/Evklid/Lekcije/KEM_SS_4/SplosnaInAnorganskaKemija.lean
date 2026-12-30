/-
vir: content/lessons/KEM-SS-4/splosna-in-anorganska-kemija.md
sha256: 7bdce9998f2605e057030c8fc9fd0d32a8c48914fe02bb40e631d771b247258b
Model: množine so realna števila v mol, mase v g (kg in mg s faktorjem 1000), koncentracije v mol/L, prostornine v L; enote so izpuščene. pH je −log₁₀
koncentracije oksonijevih ionov; raztopina je kisla, če je pH < 7, in bazična, če je pH > 7. Formula delca je preslikava, ki vsakemu elementu priredi število
atomov, `q` pa naboj; `Urejena` pomeni enako atomov vsakega elementa in enak naboj na obeh straneh, `Ohranitev` isto za množine v mol (predpostavka je zakon o
ohranitvi atomov in naboja). Oksidacijska števila sledijo iz pravila »vsota v nevtralni molekuli je 0« in O −2; oksidacija je naraščanje, redukcija padanje
oksidacijskega števila. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: vrste vezi in lastnosti snovi, Brønstedova definicija, ravnotežje in Le Chatelierovo načelo (kapniki, gazirana voda, vodni kamen), izmerjeni pH-ji
dežja, vode in morja (podatki), Avogadrova konstanta, rjavenje, risba pH-premice, simulacija, zgodbe, pravila poimenovanja oksidanta in reducenta.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section
namespace Evklid.Lekcije.KEM_SS_4.SplosnaInAnorganskaKemija

/-- Elementi lekcije in naboj `q`. -/
inductive El
  | H | C | N | O | S | Ca | q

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

/-- Delec CO2: C:1,O:2. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec HCO3: H:1,C:1,O:3,q:-1. -/
def HCO3 : Snov | .H => 1 | .C => 1 | .O => 3 | .q => -1 | _ => 0
/-- Delec H3O: H:3,O:1,q:1. -/
def H3O : Snov | .H => 3 | .O => 1 | .q => 1 | _ => 0
/-- Delec CaCO3: Ca:1,C:1,O:3. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Delec Ca2: Ca:1,q:2. -/
def Ca2 : Snov | .Ca => 1 | .q => 2 | _ => 0
/-- Delec S1: S:1. -/
def S1 : Snov | .S => 1 | _ => 0
/-- Delec O2: O:2. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Delec SO2: S:1,O:2. -/
def SO2 : Snov | .S => 1 | .O => 2 | _ => 0
/-- Delec SO3: S:1,O:3. -/
def SO3 : Snov | .S => 1 | .O => 3 | _ => 0
/-- Delec N2: N:2. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Delec NO: N:1,O:1. -/
def NO : Snov | .N => 1 | .O => 1 | _ => 0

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

/-- Ohranitev atomov (S, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_so2 (a b c : ℝ) :
    Ohranitev [(a, S1), (b, O2)] [(c, SO2)] ↔ c = a ∧ b = a := by
  constructor
  · intro h
    have hS := h .S
    have hO := h .O
    simp [molAtomov, S1, O2, SO2] at hS hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, S1, O2, SO2] <;> linarith

/-- Ohranitev atomov (Ca, C, H, O, q) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_marmor (a b c d f : ℝ) :
    Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)] ↔ b = 2 * a ∧ c = a ∧ d = a ∧ f = 3 * a := by
  constructor
  · intro h
    have hCa := h .Ca
    have hC := h .C
    have hH := h .H
    have hO := h .O
    have hq := h .q
    simp [molAtomov, CaCO3, H3O, Ca2, CO2, H2O] at hCa hC hH hO hq
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, CaCO3, H3O, Ca2, CO2, H2O] <;> linarith

/-- pH = −log₁₀[H₃O⁺]. -/
noncomputable def pH (h : ℝ) : ℝ := -Real.logb 10 h

/-- pomozno -/
theorem pH_pot (n : ℤ) : pH ((10 : ℝ) ^ n) = -n := by
  unfold pH
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pomozno -/
theorem pH_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pH h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pH
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pH_iffz {h : ℝ} (hh : 0 < h) (n : ℤ) : pH h = n ↔ h = (10 : ℝ) ^ (-n) := by
  rw [pH_iff hh, ← Real.rpow_intCast]; push_cast; rfl

/-- pomozno -/
theorem pH_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH (a * b) = pH a + pH b := by
  unfold pH; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pH_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH (a / b) = pH a - pH b := by
  unfold pH; rw [Real.logb_div ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pH_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH a < pH b ↔ b < a := by
  unfold pH; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pH_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH a = pH b ↔ a = b := by
  constructor
  · intro h
    rcases lt_trichotomy a b with k | k | k
    · have := (pH_lt hb ha).2 k; linarith
    · exact k
    · have := (pH_lt ha hb).2 k; linarith
  · rintro rfl; rfl

/-- Spodnja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pH_sp (c : ℝ) (q : ℕ) (a : ℤ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (10 : ℝ) ^ (-a)) : (a : ℝ) / q < pH c := by
  have k := (pH_lt (zpow_pos (by norm_num) _) (pow_pos hc q)).2 h
  rw [pH_pot] at k
  have e : pH (c ^ q) = q * pH c := by unfold pH; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pH_zg (c : ℝ) (q : ℕ) (b : ℤ) (hc : 0 < c) (hq : 0 < q) (h : (10 : ℝ) ^ (-b) < c ^ q) : pH c < (b : ℝ) / q := by
  have k := (pH_lt (pow_pos hc q) (zpow_pos (by norm_num) _)).2 h
  rw [pH_pot] at k
  have e : pH (c ^ q) = q * pH c := by unfold pH; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Meji za potenco z racionalnim eksponentom.
pomozno -/
theorem pot_meje (l u : ℝ) (q : ℕ) (p : ℤ) (hu : 0 < u) (hq : 0 < q) (h1 : l ^ q < (10 : ℝ) ^ p) (h2 : (10 : ℝ) ^ p < u ^ q) :
    l < (10 : ℝ) ^ ((p : ℝ) / q) ∧ (10 : ℝ) ^ ((p : ℝ) / q) < u := by
  have e : ((10 : ℝ) ^ ((p : ℝ) / q)) ^ q = (10 : ℝ) ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), div_mul_cancel₀ _ (by exact_mod_cast hq.ne'), Real.rpow_intCast]
  have hp : (0 : ℝ) < (10 : ℝ) ^ ((p : ℝ) / q) := Real.rpow_pos_of_pos (by norm_num) _
  exact ⟨lt_of_pow_lt_pow_left₀ q hp.le (by rw [e]; exact h1), lt_of_pow_lt_pow_left₀ q hu.le (by rw [e]; exact h2)⟩

/-- pomozno -/
theorem c_iz_pH {h : ℝ} (hh : 0 < h) (x : ℝ) (hx : pH h = x) : h = (10 : ℝ) ^ (-x) := (pH_iff hh x).1 hx

/-- Razmerje koncentracij je 10 na razliko pH.
pomozno -/
theorem razmerje {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : a / b = (10 : ℝ) ^ (pH b - pH a) := by
  conv_lhs => rw [c_iz_pH ha _ rfl, c_iz_pH hb _ rfl]
  rw [← Real.rpow_sub (by norm_num)]; congr 1; ring

/-- pH (−log₁₀) števila 2.5 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l25_m : |pH (2.5) - (-0.3980)| < 0.003 := by
  have h1 := pH_sp (2.5) 5 (-2) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (2.5) 43 (-17) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 2.5/10^6 iz mantise.
pomozno -/
theorem l25 : |pH (2.5 / 10 ^ 6) - 5.602| < 0.003 := by
  have h := abs_lt.1 l25_m
  have e := pH_pot 6
  rw [show ((10 : ℝ) ^ (6 : ℤ)) = 10 ^ 6 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- Meji za 10 na 16/10.
pomozno -/
theorem p16 : 39.5 < (10 : ℝ) ^ ((16 : ℝ) / 10) ∧ (10 : ℝ) ^ ((16 : ℝ) / 10) < 40.5 := by
  have h := pot_meje (39.5) (40.5) 10 (16) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na -46/10.
pomozno -/
theorem p46m : 0.0000245 < (10 : ℝ) ^ ((-46 : ℝ) / 10) ∧ (10 : ℝ) ^ ((-46 : ℝ) / 10) < 0.0000255 := by
  have h := pot_meje (0.0000245) (0.0000255) 10 (-46) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na 46/10.
pomozno -/
theorem p46 : 39750 < (10 : ℝ) ^ ((46 : ℝ) / 10) ∧ (10 : ℝ) ^ ((46 : ℝ) / 10) < 39850 := by
  have h := pot_meje (39750) (39850) 10 (46) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- pomozno -/
theorem pol {h : ℝ} (hh : 0 < h) (n : ℤ) (hp : pH h = n) : h = (10 : ℝ) ^ (-n) := (pH_iffz hh n).1 hp

/-- pomozno -/
theorem poz (n : ℤ) : (0 : ℝ) < (10 : ℝ) ^ n := zpow_pos (by norm_num) n

/-! ## Razlaga -/

/-- Deževnica s pH 5,6 ima več oksonijevih ionov kot voda s pH 7,5.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#dez-in-voda
besedilo: »deževnica ima pH okoli $5{,}6$, voda iz pipe okoli $7{,}5$. Voda, ki pade z neba, je torej bolj kisla od vode, ki je pretekla skozi kamnine.« -/
theorem dez_in_voda (d v : ℝ) (hd : 0 < d) (hv : 0 < v) (h1 : pH d = 5.6) (h2 : pH v = 7.5) : pH d < pH v ∧ v < d := by
  have h : pH d < pH v := by rw [h1, h2]; norm_num
  exact ⟨h, (pH_lt hd hv).1 h⟩

example := dez_in_voda ((10 : ℝ) ^ (-5.6 : ℝ)) ((10 : ℝ) ^ (-7.5 : ℝ)) (by positivity) (by positivity)
  ((pH_iff (by positivity) _).2 rfl) ((pH_iff (by positivity) _).2 rfl)

/-- Množina iz mase: `m = n · M` natanko tedaj, ko je `n = m / M`.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#mnozina
besedilo: »$$n = \frac{m}{M}$$« -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

example := mnozina 2 88 44 (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#co2-v-vodi
besedilo: »$$\mathrm{CO_2 + 2\,H_2O \rightleftharpoons HCO_3^- + H_3O^+}$$« -/
theorem co2_v_vodi : Urejena [(1, CO2), (2, H2O)] [(1, HCO3), (1, H3O)] := by
  intro e; cases e <;> rfl

/-- pH kot negativni desetiški logaritem in obrat.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#ph-definicija
besedilo: »$$\mathrm{pH} = -\log c(\mathrm{H_3O^+})$$« -/
theorem ph_definicija (h : ℝ) (hh : 0 < h) : pH h = -Real.logb 10 h ∧ ∀ x : ℝ, pH h = x ↔ h = (10 : ℝ) ^ (-x) :=
  ⟨rfl, pH_iff hh⟩

example := (ph_definicija 1 (by norm_num)).2 0

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#enota-ph
besedilo: »Lestvica je logaritemska. Ko se pH zniža za $1$, je oksonijevih ionov **desetkrat** več.« -/
theorem enota_ph (h h' : ℝ) (hh : 0 < h) (hh' : 0 < h') : pH h' = pH h - 1 ↔ h' = 10 * h := by
  have e : pH (10 * h) = pH h - 1 := by
    rw [pH_mul (by norm_num) hh]
    have := pH_pot 1
    norm_num at this
    rw [this]; ring
  rw [← e, pH_inj hh' (by positivity)]

example := enota_ph 1 10 (by norm_num) (by norm_num)

/-- Kisli dež (pH 4,0) proti čistemu (pH 5,6).
trditev: KEM-SS-4/splosna-in-anorganska-kemija#stirideset
besedilo: »Okoli $40$-krat: razlika je $1{,}6$ enote pH, zato je razmerje $10^{1{,}6} \approx 40$. Odgovor $1{,}4$ dobiš, če pH-ja deliš, kot da bi bila lestvica linearna.« -/
theorem stirideset (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 4.0) (h2 : pH b = 5.6) :
    pH b - pH a = 1.6 ∧ a / b = (10 : ℝ) ^ (1.6 : ℝ) ∧ |(10 : ℝ) ^ (1.6 : ℝ) - 40| ≤ 0.5 ∧ pH b / pH a = 1.4 := by
  have h3 : pH b - pH a = 1.6 := by rw [h1, h2]; norm_num
  have p := p16
  rw [show (16 : ℝ) / 10 = 1.6 by norm_num] at p
  refine ⟨h3, by rw [razmerje ha hb, h3], ?_, by rw [h1, h2]; norm_num⟩
  rw [abs_le]; constructor <;> linarith [p.1, p.2]

example := stirideset ((10 : ℝ) ^ (-4.0 : ℝ)) ((10 : ℝ) ^ (-5.6 : ℝ)) (by positivity) (by positivity)
  ((pH_iff (by positivity) _).2 rfl) ((pH_iff (by positivity) _).2 rfl)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#raztapljanje-apnenca
besedilo: »$$\mathrm{CaCO_3(s) + CO_2 + H_2O \rightleftharpoons Ca^{2+} + 2\,HCO_3^-}$$« -/
theorem raztapljanje_apnenca : Urejena [(1, CaCO3), (1, CO2), (1, H2O)] [(1, Ca2), (2, HCO3)] := by
  intro e; cases e <;> rfl

/-- Masa enega mola CO₂ iz relativnih atomskih mas C 12 in O 16.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#mol-co2
besedilo: »$1\,\mathrm{mol}$ $\mathrm{CO_2}$ ima $44\,\mathrm{g}$« -/
theorem mol_co2 (n m : ℝ) (hn : n = 1) (hm : m = n * ((CO2 .C : ℝ) * 12 + (CO2 .O : ℝ) * 16)) : m = 44 := by
  subst hn; rw [hm]; simp [CO2]; norm_num

example := mol_co2 1 44 rfl (by simp [CO2]; norm_num)

/-! ## Primer 1 -/

/-- Koncentracija c = a · 10⁻ⁿ ima pH = −log c = n − log a.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#p1-obrazec
besedilo: »$\mathrm{pH} = -\log c(\mathrm{H_3O^+})$« -/
theorem p1_obrazec (a : ℝ) (n : ℤ) (ha : 0 < a) :
    pH (a * (10 : ℝ) ^ (-n)) = -Real.logb 10 (a * (10 : ℝ) ^ (-n)) ∧ pH (a * (10 : ℝ) ^ (-n)) = n - Real.logb 10 a := by
  refine ⟨rfl, ?_⟩
  rw [pH_mul ha (poz _), pH_pot]
  unfold pH; push_cast; ring

example := p1_obrazec 2.5 6 (by norm_num)

/-- pomozno -/
theorem zapis25 : (2.5 * (10 : ℝ) ^ (-6 : ℤ)) = 2.5 / 10 ^ 6 := by norm_num

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p1-logaritem
besedilo: »V logaritem vstavimo samo število brez enote: $\log(2{,}5 \cdot 10^{-6}) \approx -5{,}60$.« -/
theorem p1_logaritem : |Real.logb 10 (2.5 * (10 : ℝ) ^ (-6 : ℤ)) - (-5.60)| ≤ 0.005 := by
  have h := abs_lt.1 l25
  unfold pH at h
  rw [zapis25, abs_le]; constructor <;> linarith [h.1, h.2]

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p1-ph
besedilo: »Pred logaritmom je minus, zato $\mathrm{pH} \approx 5{,}60$.« -/
theorem p1_ph (h : ℝ) (hh : h = 2.5 * (10 : ℝ) ^ (-6 : ℤ)) : pH h = -Real.logb 10 h ∧ |pH h - 5.60| ≤ 0.005 := by
  have k := abs_lt.1 l25
  refine ⟨rfl, ?_⟩
  rw [hh, zapis25, abs_le]; constructor <;> linarith [k.1, k.2]

example := p1_ph (2.5 * (10 : ℝ) ^ (-6 : ℤ)) rfl

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p1-med-5-in-7
besedilo: »Vrednost je pod $7$, a nad $5$« -/
theorem p1_med (h : ℝ) (hh : h = 2.5 * (10 : ℝ) ^ (-6 : ℤ)) : pH h < 7 ∧ 5 < pH h := by
  have k := abs_le.1 (p1_ph h hh).2
  constructor <;> linarith [k.1, k.2]

example := p1_med (2.5 * (10 : ℝ) ^ (-6 : ℤ)) rfl

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p1-odgovor
besedilo: »pH deževnice je $5{,}6$. Dež je rahlo kisel« -/
theorem p1_odgovor (h : ℝ) (hh : h = 2.5 * (10 : ℝ) ^ (-6 : ℤ)) : |pH h - 5.6| ≤ 0.05 ∧ pH h < 7 := by
  have k := abs_le.1 (p1_ph h hh).2
  exact ⟨by rw [abs_le]; constructor <;> linarith [k.1, k.2], (p1_med h hh).1⟩

example := p1_odgovor (2.5 * (10 : ℝ) ^ (-6 : ℤ)) rfl

/-! ## Primer 2 -/

/-- Obrazci: `n(SO₂) = n(S)` sledi iz ohranitve atomov.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-obrazec
besedilo: »$m(\mathrm{S}) = w \cdot m(\text{premog})$, $n = \dfrac{m}{M}$, $n(\mathrm{SO_2}) = n(\mathrm{S})$, $m = n \cdot M$« -/
theorem p2_obrazec (w mp mS nS b nSO2 MS MSO2 mSO2 : ℝ) (hw : w = mS / mp) (hp : 0 < mp) (hMS : 0 < MS) (hM : 0 < MSO2)
    (h1 : mS = nS * MS) (h2 : nSO2 = mSO2 / MSO2) (h : Ohranitev [(nS, S1), (b, O2)] [(nSO2, SO2)]) :
    mS = w * mp ∧ nS = mS / MS ∧ nSO2 = nS ∧ mSO2 = nSO2 * MSO2 :=
  ⟨by rw [hw]; field_simp, (mnozina _ _ _ hMS).1 h1, ((oh_so2 _ _ _).1 h).1, (mnozina _ _ _ hM).2 h2⟩

example := p2_obrazec 0.5 64 32 1 1 1 32 64 64 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((oh_so2 _ _ _).2 (by norm_num))

/-- 2,0 % žvepla v toni premoga.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-zveplo
besedilo: »Masa žvepla: $0{,}020 \cdot 1000\,\mathrm{kg} = 20\,\mathrm{kg} = 20\,000\,\mathrm{g}$.« -/
theorem p2_zveplo (mS : ℝ) (h : mS / 1000 = 0.020) : mS = 0.020 * 1000 ∧ mS = 20 ∧ mS * 1000 = 20000 := by racun

example := p2_zveplo 20 (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-mnozina
besedilo: »Množina žvepla: $n(\mathrm{S}) = \dfrac{20\,000\,\mathrm{g}}{32{,}1\,\mathrm{g/mol}} \approx 623\,\mathrm{mol}$.« -/
theorem p2_mnozina (n : ℝ) (h : 20000 = n * 32.1) : n = 20000 / 32.1 ∧ |n - 623| ≤ 0.5 := by racun

example := p2_mnozina (20000 / 32.1) (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-razmerje
besedilo: »Po enačbi iz enega mola $\mathrm{S}$ nastane en mol $\mathrm{SO_2}$, zato $n(\mathrm{SO_2}) \approx 623\,\mathrm{mol}$.« -/
theorem p2_razmerje (a b c : ℝ) (h : Ohranitev [(a, S1), (b, O2)] [(c, SO2)]) (hm : 20000 = a * 32.1) :
    c = 1 * a ∧ |c - 623| ≤ 0.5 := by
  obtain ⟨h1, h2⟩ := (oh_so2 a b c).1 h
  racun

example := p2_razmerje (20000 / 32.1) (20000 / 32.1) (20000 / 32.1) ((oh_so2 _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-masa
besedilo: »Masa: $m(\mathrm{SO_2}) = 623\,\mathrm{mol} \cdot 64{,}1\,\mathrm{g/mol} \approx 39\,900\,\mathrm{g}$.« -/
theorem p2_masa (a b c : ℝ) (h : Ohranitev [(a, S1), (b, O2)] [(c, SO2)]) (hm : 20000 = a * 32.1) :
    |623 * 64.1 - (39900 : ℝ)| ≤ 50 ∧ |c * 64.1 - 39900| ≤ 50 := by
  obtain ⟨h1, h2⟩ := (oh_so2 a b c).1 h
  racun

example := p2_masa (20000 / 32.1) (20000 / 32.1) (20000 / 32.1) ((oh_so2 _ _ _).2 (by norm_num)) (by norm_num)

/-- Približno 40 kg, dvakrat (1,997-krat) več od 20 kg žvepla; dva atoma kisika 32, atom žvepla 32,1.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#p2-odgovor
besedilo: »nastane približno $40\,\mathrm{kg}$ $\mathrm{SO_2}$, dvakrat več od mase žvepla, ker dva atoma kisika ($2 \cdot 16\,\mathrm{g/mol}$) tehtata skoraj toliko kot en atom žvepla.« -/
theorem p2_odgovor (a b c : ℝ) (h : Ohranitev [(a, S1), (b, O2)] [(c, SO2)]) (hm : 20000 = a * 32.1) :
    |c * 64.1 / 1000 - 40| ≤ 0.5 ∧ |c * 64.1 / 20000 - 2| ≤ 0.005 ∧ SO2 .O = 2 ∧ (2 * 16 : ℝ) < 32.1 ∧ |2 * 16 - (32.1 : ℝ)| ≤ 0.1 := by
  obtain ⟨h1, h2⟩ := (oh_so2 a b c).1 h
  refine ⟨?_, ?_, rfl, ?_, ?_⟩ <;> racun

example := p2_odgovor (20000 / 32.1) (20000 / 32.1) (20000 / 32.1) ((oh_so2 _ _ _).2 (by norm_num)) (by norm_num)

/-! ## Primer 3 -/

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#marmor-enacba
besedilo: »$\mathrm{CaCO_3 + 2\,H_3O^+} \rightarrow \mathrm{Ca^{2+} + CO_2 + 3\,H_2O}$« -/
theorem marmor_enacba : Urejena [(1, CaCO3), (2, H3O)] [(1, Ca2), (1, CO2), (3, H2O)] := by
  intro e; cases e <;> rfl

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-obrazec
besedilo: »$c(\mathrm{H_3O^+}) = 10^{-\mathrm{pH}}$, $n = c \cdot V$, $n(\mathrm{CaCO_3}) = \dfrac{1}{2}\,n(\mathrm{H_3O^+})$, $m = n \cdot M$« -/
theorem p3_obrazec (h V x n c d f m M : ℝ) (hh : 0 < h) (hp : pH h = x) (hV : 0 < V) (hn : h = n / V) (hM : 0 < M)
    (ho : Ohranitev [(c, CaCO3), (n, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) (hm : c = m / M) :
    h = (10 : ℝ) ^ (-x) ∧ n = h * V ∧ c = 1 / 2 * n ∧ m = c * M := by
  have k := (oh_marmor _ _ _ _ _).1 ho
  exact ⟨c_iz_pH hh x hp, by rw [hn]; field_simp, by linarith [k.1], (mnozina _ _ _ hM).2 hm⟩

example := p3_obrazec 1 2 0 2 1 1 3 100 100 (by norm_num) (by simp [pH]) (by norm_num) (by norm_num) (by norm_num)
  ((oh_marmor _ _ _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-koncentracija
besedilo: »Iz pH nazaj v koncentracijo: $c(\mathrm{H_3O^+}) = 10^{-4{,}0} = 1{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem p3_koncentracija (h : ℝ) (hh : 0 < h) (hp : pH h = 4.0) : h = (10 : ℝ) ^ (-4.0 : ℝ) ∧ h = 1.0 * (10 : ℝ) ^ (-4 : ℤ) := by
  refine ⟨c_iz_pH hh _ hp, ?_⟩
  rw [pol hh 4 (by rw [hp]; norm_num)]; norm_num

/-- pomozno -/
theorem ph4 : pH ((10 : ℝ) ^ (-4 : ℤ)) = 4.0 := by rw [pH_pot]; norm_num

example := p3_koncentracija ((10 : ℝ) ^ (-4 : ℤ)) (poz _) ph4

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-mnozina
besedilo: »Množina ionov v dežju: $n(\mathrm{H_3O^+}) = 1{,}0 \cdot 10^{-4}\,\mathrm{mol/L} \cdot 2{,}0\,\mathrm{L} = 2{,}0 \cdot 10^{-4}\,\mathrm{mol}$.« -/
theorem p3_mnozina (h n : ℝ) (hh : 0 < h) (hp : pH h = 4.0) (hn : h = n / 2.0) :
    n = 1.0 * (10 : ℝ) ^ (-4 : ℤ) * 2.0 ∧ n = 2.0 * (10 : ℝ) ^ (-4 : ℤ) := by
  have k := (p3_koncentracija h hh hp).2
  norm_num at k hn ⊢
  linarith

example := p3_mnozina ((10 : ℝ) ^ (-4 : ℤ)) (2 * (10 : ℝ) ^ (-4 : ℤ)) (poz _) ph4 (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-karbonat
besedilo: »En $\mathrm{CaCO_3}$ porabi dva $\mathrm{H_3O^+}$, zato je karbonata pol manj: $n(\mathrm{CaCO_3}) = 1{,}0 \cdot 10^{-4}\,\mathrm{mol}$.« -/
theorem p3_karbonat (a b c d f : ℝ) (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)])
    (hb : b = 2.0 * (10 : ℝ) ^ (-4 : ℤ)) : b = 2 * a ∧ a = b / 2 ∧ a = 1.0 * (10 : ℝ) ^ (-4 : ℤ) := by
  have k := ((oh_marmor _ _ _ _ _).1 ho).1
  norm_num at hb ⊢
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := p3_karbonat (1 / 10000) (2 / 10000) (1 / 10000) (1 / 10000) (3 / 10000) ((oh_marmor _ _ _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-masa
besedilo: »Masa: $m = 1{,}0 \cdot 10^{-4}\,\mathrm{mol} \cdot 100{,}1\,\mathrm{g/mol} \approx 0{,}010\,\mathrm{g}$.« -/
theorem p3_masa (n m : ℝ) (hn : n = 1.0 * (10 : ℝ) ^ (-4 : ℤ)) (hm : m = n * 100.1) :
    m = 1.0 * (10 : ℝ) ^ (-4 : ℤ) * 100.1 ∧ |m - 0.010| ≤ 0.0005 := by
  refine ⟨by rw [hm, hn], ?_⟩
  norm_num at hn
  subst hm hn; racun

example := p3_masa (1.0 * (10 : ℝ) ^ (-4 : ℤ)) _ rfl rfl

/-- Dva litra dežja s pH 4,0 raztopita približno 10 mg marmorja.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#p3-odgovor
besedilo: »raztopi se približno $10\,\mathrm{mg}$ marmorja« -/
theorem p3_odgovor (h a b c d f : ℝ) (hh : 0 < h) (hp : pH h = 4.0) (hn : h = b / 2.0)
    (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) : |a * 100.1 * 1000 - 10| ≤ 0.5 := by
  have k := (p3_karbonat a b c d f ho (p3_mnozina h b hh hp hn).2).2.2
  norm_num at k
  subst k; racun

example := p3_odgovor ((10 : ℝ) ^ (-4 : ℤ)) (1 / 10000) (2 / 10000) (1 / 10000) (1 / 10000) (3 / 10000) (poz _) ph4 (by norm_num)
  ((oh_marmor _ _ _ _ _).2 (by norm_num))

/-! ## Primer 4 -/

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#so3-enacba
besedilo: »$\mathrm{2\,SO_2 + O_2 \rightarrow 2\,SO_3}$« -/
theorem so3_enacba : Urejena [(2, SO2), (1, O2)] [(2, SO3)] := by intro e; cases e <;> rfl

/-- Vsota oksidacijskih števil v molekuli SO₂ je 0.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#zveplo-so2
besedilo: »V $\mathrm{SO_2}$: dva kisika prispevata $-4$, zato ima žveplo $+4$.« -/
theorem zveplo_so2 (x : ℤ) : SO2 .O * (-2) = -4 ∧ (SO2 .S * x + SO2 .O * (-2) = 0 ↔ x = 4) := by
  refine ⟨rfl, ?_⟩
  simp only [SO2]; omega

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#zveplo-so3
besedilo: »V $\mathrm{SO_3}$: trije kisiki prispevajo $-6$, zato ima žveplo $+6$.« -/
theorem zveplo_so3 (x : ℤ) : SO3 .O * (-2) = -6 ∧ (SO3 .S * x + SO3 .O * (-2) = 0 ↔ x = 6) := by
  refine ⟨rfl, ?_⟩
  simp only [SO3]; omega

/-- Element se oksidira, če njegovo oksidacijsko število naraste. -/
def SeOksidira (pred po : ℤ) : Prop := pred < po

/-- Element se reducira, če njegovo oksidacijsko število pade. -/
def SeReducira (pred po : ℤ) : Prop := po < pred

/-- Žveplo iz SO₂ v SO₃, kisik iz O₂ (`y`, pogoj 2y = 0) v −2; oddanih in sprejetih elektronov je enako (4).
trditev: KEM-SS-4/splosna-in-anorganska-kemija#oksidant-reducent
besedilo: »Žveplo gre iz $+4$ v $+6$, oksidira se, zato je $\mathrm{SO_2}$ **reducent**. Kisik gre iz $0$ v $-2$, reducira se« -/
theorem oksidant_reducent (x x' y : ℤ) (h1 : SO2 .S * x + SO2 .O * (-2) = 0) (h2 : SO3 .S * x' + SO3 .O * (-2) = 0) (h3 : O2 .O * y = 0) :
    x = 4 ∧ x' = 6 ∧ SeOksidira x x' ∧ y = 0 ∧ SeReducira y (-2) ∧ 2 * (x' - x) = 2 * (y - (-2)) := by
  have a := (zveplo_so2 x).2.1 h1
  have b := (zveplo_so3 x').2.1 h2
  have c : y = 0 := by simp only [O2] at h3; omega
  subst a b c
  refine ⟨rfl, rfl, ?_, rfl, ?_, by norm_num⟩ <;> norm_num [SeOksidira, SeReducira]

example := oksidant_reducent 4 6 0 rfl rfl rfl

/-! ## Pogoste napake in povzetek -/

/-- Razmerje koncentracij je 10 na razliko pH; količnik pH-jev da drugo število (pH 4 in pH 5: 10 proti 5/4).
trditev: KEM-SS-4/splosna-in-anorganska-kemija#lestvica-ni-linearna
besedilo: »Vsaka enota pH pomeni desetkratno razliko v $c(\mathrm{H_3O^+})$. Razmerje izračunaj kot $10^{\Delta \mathrm{pH}}$, ne kot količnik pH-jev.« -/
theorem lestvica_ni_linearna (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (pH b - pH a = 1 → a / b = 10) ∧ a / b = (10 : ℝ) ^ (pH b - pH a) ∧ (pH a = 4 → pH b = 5 → a / b ≠ pH b / pH a) := by
  have k := razmerje ha hb
  refine ⟨fun h => by rw [k, h]; norm_num, k, fun h1 h2 => ?_⟩
  rw [k, h1, h2]; norm_num

example := (lestvica_ni_linearna 1 1 (by norm_num) (by norm_num)).2.1

/-- Iz 20 kg žvepla nastane skoraj 40 kg SO₂, ne 20 kg. Obliki `M / m` in `m · M` dasta množino le v izjemnih primerih `m = M` in `M = 1`.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#koeficienti-niso-mase
besedilo: »Iz $\mathrm{S + O_2 \rightarrow SO_2}$ ne sledi, da iz $20\,\mathrm{kg}$ žvepla nastane $20\,\mathrm{kg}$ $\mathrm{SO_2}$. Koeficienti veljajo za mole: maso vedno najprej pretvori z $n = \dfrac{m}{M}$. Pazi tudi na obliko: $n = \dfrac{M}{m}$ ali $n = m \cdot M$ sta napačni.« -/
theorem koeficienti_niso_mase (a b c m M : ℝ) (h : Ohranitev [(a, S1), (b, O2)] [(c, SO2)]) (hS : 20000 = a * 32.1)
    (hm : 0 < m) (hM : 0 < M) : c = a ∧ c * 64.1 ≠ 20000 ∧ 39900 < c * 64.1 ∧ (M / m = m / M ↔ m = M) ∧ (m * M = m / M ↔ M = 1) := by
  obtain ⟨h1, h2⟩ := (oh_so2 a b c).1 h
  have h3 : 39900 < c * 64.1 := by linarith
  refine ⟨h1, (lt_trans (by norm_num) h3).ne', h3, ?_, ?_⟩
  · rw [div_eq_div_iff hm.ne' hM.ne']
    constructor
    · intro k; nlinarith
    · rintro rfl; rfl
  · rw [eq_div_iff hM.ne']
    constructor
    · intro k
      have k2 : m * (M * M - 1) = 0 := by linarith
      rcases mul_eq_zero.1 k2 with k3 | k3
      · linarith
      · nlinarith
    · rintro rfl; ring

example := koeficienti_niso_mase (20000 / 32.1) (20000 / 32.1) (20000 / 32.1) 20 32 ((oh_so2 _ _ _).2 (by norm_num)) (by norm_num)
  (by norm_num) (by norm_num)

/-- Množina iz mase; pri S + O₂ → SO₂ in pri marmorju s kislino so razmerja množin koeficienti (1 : 1 : 1 in 1 : 2 : 1 : 1 : 3).
trditev: KEM-SS-4/splosna-in-anorganska-kemija#povzetek-mnozina
besedilo: »Reakcije štejejo delce: $n = \dfrac{m}{M}$, koeficienti dajo razmerje množin.« -/
theorem povzetek_mnozina (n m M : ℝ) (hM : 0 < M) : (m = n * M ↔ n = m / M) ∧
    (∀ a b c, Ohranitev [(a, S1), (b, O2)] [(c, SO2)] ↔ c = a ∧ b = a) ∧
    ∀ a b c d f, Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)] ↔ b = 2 * a ∧ c = a ∧ d = a ∧ f = 3 * a :=
  ⟨mnozina n m M hM, oh_so2, oh_marmor⟩

example := (povzetek_mnozina 1 2 2 (by norm_num)).2.1 1 1 1

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#povzetek-ph
besedilo: »$\mathrm{pH} = -\log c(\mathrm{H_3O^+})$; ena enota pH je desetkratna razlika.« -/
theorem povzetek_ph (h h' : ℝ) (hh : 0 < h) (hh' : 0 < h') : pH h = -Real.logb 10 h ∧ (pH h' = pH h - 1 ↔ h' = 10 * h) :=
  ⟨rfl, enota_ph h h' hh hh'⟩

example := povzetek_ph 1 10 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Vrstni red po koncentraciji oksonijevih ionov; kisla je raztopina s c > 10⁻⁷, bazična s c < 10⁻⁷.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz1
besedilo: »Kisli dež ($4{,}2$) je najbolj kisel, deževnica ($5{,}6$) je rahlo kisla, morska voda ($8{,}1$) je rahlo bazična.« -/
theorem kviz1 (k d m : ℝ) (hk : 0 < k) (hd : 0 < d) (hm : 0 < m) (h1 : pH k = 4.2) (h2 : pH d = 5.6) (h3 : pH m = 8.1) :
    d < k ∧ m < d ∧ (10 : ℝ) ^ (-7 : ℤ) < d ∧ m < (10 : ℝ) ^ (-7 : ℤ) := by
  refine ⟨(pH_lt hk hd).1 ?_, (pH_lt hd hm).1 ?_, (pH_lt hd (poz _)).1 ?_, (pH_lt (poz _) hm).1 ?_⟩ <;>
    simp only [h1, h2, h3, pH_pot] <;> norm_num

example := kviz1 ((10 : ℝ) ^ (-4.2 : ℝ)) ((10 : ℝ) ^ (-5.6 : ℝ)) ((10 : ℝ) ^ (-8.1 : ℝ)) (by positivity) (by positivity) (by positivity)
  ((pH_iff (by positivity) _).2 rfl) ((pH_iff (by positivity) _).2 rfl) ((pH_iff (by positivity) _).2 rfl)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz2-kolicnik
besedilo: »To je količnik $6 : 5$. pH je logaritem, zato razlika ene enote pomeni faktor $10$.« -/
theorem kviz2_kolicnik (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 5) (h2 : pH b = 6) :
    pH b / pH a = 1.2 ∧ a / b = 10 ∧ a / b ≠ pH b / pH a := by
  have k := (lestvica_ni_linearna a b ha hb).1 (by rw [h1, h2]; norm_num)
  refine ⟨by rw [h1, h2]; norm_num, k, ?_⟩
  rw [k, h1, h2]; norm_num

/-- pomozno -/
theorem ph5 : pH ((10 : ℝ) ^ (-5 : ℤ)) = 5 := by rw [pH_pot]; norm_num

/-- pomozno -/
theorem ph6 : pH ((10 : ℝ) ^ (-6 : ℤ)) = 6 := by rw [pH_pot]; norm_num

example := kviz2_kolicnik _ _ (poz _) (poz _) ph5 ph6

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz2-sto
besedilo: »Faktor $100$ ustreza razliki dveh enot pH, tu pa se je pH spremenil le za eno.« -/
theorem kviz2_sto (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 5) (h2 : pH b = 6) :
    (∀ x y : ℝ, 0 < x → 0 < y → pH y - pH x = 2 → x / y = 100) ∧ pH b - pH a = 1 ∧ a / b ≠ 100 := by
  refine ⟨fun x y hx hy h => ?_, by rw [h1, h2]; norm_num, ?_⟩
  · rw [razmerje hx hy, h]; norm_num
  · rw [(kviz2_kolicnik a b ha hb h1 h2).2.1]; norm_num

example := (kviz2_sto _ _ (poz _) (poz _) ph5 ph6).1 100 1 (by norm_num) (by norm_num)
  (by rw [show (100 : ℝ) = 10 ^ (2 : ℤ) by norm_num, show (1 : ℝ) = 10 ^ (0 : ℤ) by norm_num, pH_pot, pH_pot]; norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz2
besedilo: »$\dfrac{10^{-5}}{10^{-6}} = 10$: ena enota pH je desetkratna razlika v koncentraciji.« -/
theorem kviz2 (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 5) (h2 : pH b = 6) :
    a = (10 : ℝ) ^ (-5 : ℤ) ∧ b = (10 : ℝ) ^ (-6 : ℤ) ∧ (10 : ℝ) ^ (-5 : ℤ) / (10 : ℝ) ^ (-6 : ℤ) = 10 :=
  ⟨pol ha 5 (by rw [h1]; norm_num), pol hb 6 (by rw [h2]; norm_num), by norm_num⟩

example := kviz2 _ _ (poz _) (poz _) ph5 ph6

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz4-deljenje
besedilo: »To je $\dfrac{n}{M}$. Maso dobiš z množenjem: $m = n \cdot M$.« -/
theorem kviz4_deljenje (m : ℝ) (h : 0.25 = m / 100.1) : |0.25 / 100.1 - (0.0025 : ℝ)| ≤ 0.00005 ∧ m = 0.25 * 100.1 ∧ m ≠ 0.25 / 100.1 := by
  have := (mnozina 0.25 m 100.1 (by norm_num)).2 h
  subst this; norm_num [abs_le]

example := kviz4_deljenje (0.25 * 100.1) (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz4-obrnjeno
besedilo: »To je $\dfrac{M}{n}$, obrnjeno deljenje. Iz $n = \dfrac{m}{M}$ sledi $m = n \cdot M$.« -/
theorem kviz4_obrnjeno (n m M : ℝ) (hM : 0 < M) : (n = m / M → m = n * M) ∧ |100.1 / 0.25 - (400 : ℝ)| ≤ 0.5 ∧ (100.1 : ℝ) / 0.25 ≠ 0.25 * 100.1 :=
  ⟨(mnozina n m M hM).2, by racun, by norm_num⟩

example := (kviz4_obrnjeno 1 2 2 (by norm_num)).1 (by norm_num)

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz4
besedilo: »$m = n \cdot M = 0{,}25\,\mathrm{mol} \cdot 100{,}1\,\mathrm{g/mol} \approx 25\,\mathrm{g}$.« -/
theorem kviz4 (m : ℝ) (h : 0.25 = m / 100.1) : m = 0.25 * 100.1 ∧ |m - 25| ≤ 0.5 := by
  have := (mnozina 0.25 m 100.1 (by norm_num)).2 h
  subst this; racun

example := kviz4 (0.25 * 100.1) (by norm_num)

/-- V NO je vsota oksidacijskih števil 0; v N₂ in O₂ sta števili 0.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz5
besedilo: »V $\mathrm{NO}$ ima kisik $-2$, zato dušik $+2$. Dušik se oksidira, kisik se reducira« -/
theorem kviz5 (x : ℤ) : Urejena [(1, N2), (1, O2)] [(2, NO)] ∧ (NO .N * x + NO .O * (-2) = 0 ↔ x = 2) ∧ SeOksidira 0 2 ∧ SeReducira 0 (-2) := by
  refine ⟨by intro e; cases e <;> rfl, ?_, by norm_num [SeOksidira], by norm_num [SeReducira]⟩
  simp only [NO]; omega

/-- pomozno -/
theorem c46 {h : ℝ} (hh : 0 < h) (hp : pH h = 4.6) : h = (10 : ℝ) ^ (-4.6 : ℝ) ∧ |h - 0.000025| ≤ 0.0000005 := by
  have k := c_iz_pH hh _ hp
  refine ⟨k, ?_⟩
  have p := p46m
  rw [show (-46 : ℝ) / 10 = -4.6 by norm_num, ← k] at p
  rw [abs_le]; constructor <;> linarith [p.1, p.2]

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz6-ph
besedilo: »To je pH. Koncentracija je $10^{-\mathrm{pH}}$.« -/
theorem kviz6_ph (h : ℝ) (hh : 0 < h) (hp : pH h = 4.6) : h = (10 : ℝ) ^ (-pH h) ∧ h ≠ 4.6 := by
  refine ⟨c_iz_pH hh _ rfl, fun k => ?_⟩
  have := abs_le.1 (c46 hh hp).2
  linarith [this.2]

/-- pomozno -/
theorem ph46 : pH ((10 : ℝ) ^ (-4.6 : ℝ)) = 4.6 := (pH_iff (by positivity) _).2 rfl

example := kviz6_ph _ (by positivity) ph46

/-- Brez minusa v eksponentu dobiš 3,98 · 10⁴.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz6-minus
besedilo: »Pozabil si na minus v eksponentu: $c(\mathrm{H_3O^+}) = 10^{-4{,}6}$.« -/
theorem kviz6_minus (h : ℝ) (hh : 0 < h) (hp : pH h = 4.6) :
    |(10 : ℝ) ^ (4.6 : ℝ) - 3.98 * 10 ^ 4| ≤ 0.005 * 10 ^ 4 ∧ h = (10 : ℝ) ^ (-4.6 : ℝ) ∧ h ≠ (10 : ℝ) ^ (4.6 : ℝ) := by
  have p := p46
  rw [show (46 : ℝ) / 10 = 4.6 by norm_num] at p
  have k := c46 hh hp
  have k2 := abs_le.1 k.2
  refine ⟨?_, k.1, fun hx => ?_⟩
  · rw [abs_le]; constructor <;> linarith [p.1, p.2]
  · rw [← hx] at p; linarith [p.1, k2.2]

example := kviz6_minus _ (by positivity) ph46

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz6
besedilo: »$c(\mathrm{H_3O^+}) = 10^{-\mathrm{pH}} = 10^{-4{,}6}\,\mathrm{mol/L} \approx 2{,}5 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem kviz6 (h : ℝ) (hh : 0 < h) (hp : pH h = 4.6) :
    h = (10 : ℝ) ^ (-pH h) ∧ h = (10 : ℝ) ^ (-4.6 : ℝ) ∧ |h - 2.5 * (10 : ℝ) ^ (-5 : ℤ)| ≤ 0.05 * (10 : ℝ) ^ (-5 : ℤ) := by
  have k := c46 hh hp
  refine ⟨c_iz_pH hh _ rfl, k.1, ?_⟩
  have k2 := abs_le.1 k.2
  rw [show (10 : ℝ) ^ (-5 : ℤ) = 1 / 100000 by norm_num, abs_le]
  constructor <;> linarith [k2.1, k2.2]

example := kviz6 _ (by positivity) ph46

/-- pomozno -/
theorem dez3 {h a b c d f : ℝ} (hh : 0 < h) (hp : pH h = 3.0) (hn : h = b / 1.0)
    (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) : h = 1 / 1000 ∧ b = 1 / 1000 ∧ a = 1 / 2000 := by
  have k := ((oh_marmor _ _ _ _ _).1 ho).1
  have k2 := pol hh 3 (by rw [hp]; norm_num)
  norm_num at k2 hn
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Brez razmerja 1 : 2 dobiš približno 100 mg namesto 50 mg.
trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz7-razmerje
besedilo: »Pozabil si na razmerje: en mol $\mathrm{CaCO_3}$ porabi dva mola $\mathrm{H_3O^+}$.« -/
theorem kviz7_razmerje (h a b c d f : ℝ) (hh : 0 < h) (hp : pH h = 3.0) (hn : h = b / 1.0)
    (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) :
    b = 2 * a ∧ |b * 100.1 * 1000 - 100| ≤ 0.5 ∧ |a * 100.1 * 1000 - 50| ≤ 0.5 := by
  obtain ⟨-, k2, k3⟩ := dez3 hh hp hn ho
  subst k2 k3; racun

/-- pomozno -/
theorem ph3 : pH ((10 : ℝ) ^ (-3 : ℤ)) = 3.0 := by rw [pH_pot]; norm_num

example := kviz7_razmerje _ (1 / 2000) (1 / 1000) (1 / 2000) (1 / 2000) (3 / 2000) (poz _) ph3 (by norm_num)
  ((oh_marmor _ _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz7-grami
besedilo: »To je masa v gramih. Pretvori jo v miligrame.« -/
theorem kviz7_grami (h a b c d f : ℝ) (hh : 0 < h) (hp : pH h = 3.0) (hn : h = b / 1.0)
    (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) : |a * 100.1 - 0.05| ≤ 0.005 ∧ (0.05 : ℝ) * 1000 = 50 := by
  obtain ⟨-, k2, k3⟩ := dez3 hh hp hn ho
  subst k3; racun

example := kviz7_grami _ (1 / 2000) (1 / 1000) (1 / 2000) (1 / 2000) (3 / 2000) (poz _) ph3 (by norm_num)
  ((oh_marmor _ _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/splosna-in-anorganska-kemija#kviz7
besedilo: »$n(\mathrm{H_3O^+}) = 10^{-3}\,\mathrm{mol/L} \cdot 1{,}0\,\mathrm{L} = 1{,}0 \cdot 10^{-3}\,\mathrm{mol}$, $n(\mathrm{CaCO_3}) = 5{,}0 \cdot 10^{-4}\,\mathrm{mol}$, $m = 5{,}0 \cdot 10^{-4} \cdot 100{,}1\,\mathrm{g} \approx 0{,}050\,\mathrm{g} = 50\,\mathrm{mg}$.« -/
theorem kviz7 (h a b c d f : ℝ) (hh : 0 < h) (hp : pH h = 3.0) (hn : h = b / 1.0)
    (ho : Ohranitev [(a, CaCO3), (b, H3O)] [(c, Ca2), (d, CO2), (f, H2O)]) :
    h = (10 : ℝ) ^ (-3 : ℤ) ∧ b = (10 : ℝ) ^ (-3 : ℤ) * 1.0 ∧ b = 1.0 * (10 : ℝ) ^ (-3 : ℤ) ∧ a = 5.0 * (10 : ℝ) ^ (-4 : ℤ) ∧
      |a * 100.1 - 0.050| ≤ 0.0005 ∧ (0.050 : ℝ) * 1000 = 50 := by
  obtain ⟨k1, k2, k3⟩ := dez3 hh hp hn ho
  subst k1 k2 k3
  norm_num [abs_le]

example := kviz7 _ (1 / 2000) (1 / 1000) (1 / 2000) (1 / 2000) (3 / 2000) (poz _) ph3 (by norm_num)
  ((oh_marmor _ _ _ _ _).2 (by norm_num))

end Evklid.Lekcije.KEM_SS_4.SplosnaInAnorganskaKemija
