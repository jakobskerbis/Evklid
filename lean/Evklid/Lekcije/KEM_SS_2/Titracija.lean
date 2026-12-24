/-
vir: content/lessons/KEM-SS-2/titracija.md
sha256: b2d6f1ef28e6f1d803e745942adc701298205141bb79b5c9156d2ffc32137802
Model: prostornine so v L (v preglednici titracije v mL, množine v mmol, zato je mmol/mL = mol/L), množine v mol, mase v g; enote so izpuščene. V točki ekvivalence je
množina protonov, ki jih kislina odda, enaka množini OH⁻ baze: `p · n_k = r · n_b` (p protonov na molekulo kisline, r skupin OH na enoto baze). Močna kislina in baza
sta popolnoma disociirani, OH⁻ in H₃O⁺ se porabita 1 : 1, prostornini se seštejeta, Kw = 10⁻¹⁴. Za ocetno kislino in acetat veljajo Kₐ = 1,8·10⁻⁵ (iz prejšnje lekcije), pufrski izraz
`h · a = Kₐ · ha` ter približek šibke baze oziroma kisline [OH⁻]² = K_b · c (v točki ekvivalence c = 0,05 mol/L); za amonijak K_b = 1,8·10⁻⁵. Zaokrožene vrednosti so
dokazane z mejo pol enote zadnjega mesta, »približno 75-krat več« z mejo ±1. Enačbe reakcij: ohranitev atomov in naboja.
Ni v Leanu: pribor in postopek, barve in območja preskoka indikatorjev (podatki), da reakcije potečejo, potek krivulje med izračunanimi točkami, začetni in končni pH skoka pri
ocetni kislini (»okoli 7 do 10,4«), zakaj konjugirana baza odvzame protone, vsebina zdravil, mleka in vina, analogija z orkestrom, risbe in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.Titracija

/-- pH = −log₁₀[H₃O⁺]. -/
noncomputable def pH (h : ℝ) : ℝ := -Real.logb 10 h

/-- pOH = −log₁₀[OH⁻]. -/
noncomputable def pOH (oh : ℝ) : ℝ := -Real.logb 10 oh

/-- pomozno -/
theorem pOH_pH (x : ℝ) : pOH x = pH x := rfl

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

/-- Ionski produkt vode pri 25 °C. -/
noncomputable def Kw : ℝ := (10 : ℝ) ^ (-14 : ℤ)

/-- pomozno -/
theorem Kw_poz : 0 < Kw := zpow_pos (by norm_num) _

/-- pomozno -/
theorem oh_poz {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : 0 < oh := by
  have : 0 < h * oh := hK ▸ Kw_poz
  exact (pos_iff_pos_of_mul_pos this).1 hh

/-- pomozno -/
theorem vsota14 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : pH h + pOH oh = 14 := by
  rw [pOH_pH, ← pH_mul hh (oh_poz hh hK), hK, Kw, pH_pot]; norm_num

/-- pomozno -/
theorem kislo {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) :
    (pH h < 7 ↔ oh < h) ∧ (pH h = 7 ↔ h = oh) ∧ (7 < pH h ↔ h < oh) := by
  have ho := oh_poz hh hK
  have s := vsota14 hh hK
  rw [pOH_pH] at s
  refine ⟨?_, ?_, ?_⟩
  · rw [← pH_lt hh ho]; constructor <;> intro k <;> linarith
  · rw [← pH_inj hh ho]; constructor <;> intro k <;> linarith
  · rw [← pH_lt ho hh]; constructor <;> intro k <;> linarith

/-- pomozno -/
theorem pH_koren {x : ℝ} (hx : 0 < x) : pH (√x) = pH x / 2 := by
  have h := pH_mul (Real.sqrt_pos.2 hx) (Real.sqrt_pos.2 hx)
  rw [Real.mul_self_sqrt hx.le] at h; linarith

/-- pomozno -/
theorem pH01 : pH 0.1 = 1 := by
  rw [show (0.1 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pH_pot]; norm_num

/-- pH (−log₁₀) števila 1.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem kOc_m : |pH (1.8) - (-0.2555)| < 0.0005 := by
  have h1 := pH_sp (1.8) 47 (-12) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 98 (-25) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 1.8/10^5 iz mantise.
pomozno -/
theorem kOc : |pH (1.8 / 10 ^ 5) - 4.7445| < 0.0005 := by
  have h := abs_lt.1 kOc_m
  have e := pH_pot 5
  rw [show ((10 : ℝ) ^ (5 : ℤ)) = 10 ^ 5 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 3 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l3 : |pH (3) - (-0.477)| < 0.001 := by
  have h1 := pH_sp (3) 44 (-21) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (3) 21 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 2 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l2 : |pH (2) - (-0.301)| < 0.001 := by
  have h1 := pH_sp (2) 53 (-16) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (2) 10 (-3) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 1.0/30 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t10 : |pH (1.0/30) - 1.48| < 0.005 := by
  have h1 := pH_sp (1.0/30) 21 (31) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.0/30) 23 (34) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.1/39 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t19 : |pH (0.1/39) - 2.59| < 0.005 := by
  have h1 := pH_sp (0.1/39) 17 (44) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.1/39) 27 (70) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.01/39.9 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t199 : |pH (0.01/39.9) - 3.60| < 0.005 := by
  have h1 := pH_sp (0.01/39.9) 5 (18) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.01/39.9) 43 (155) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.01/40.1 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t201 : |pH (0.01/40.1) - 3.60| < 0.005 := by
  have h1 := pH_sp (0.01/40.1) 5 (18) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.01/40.1) 43 (155) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.1/41 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t21 : |pH (0.1/41) - 2.61| < 0.005 := by
  have h1 := pH_sp (0.1/41) 18 (47) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.1/41) 31 (81) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 1.0/50 na zapisani mesti (iz celih potenc).
pomozno -/
theorem t30 : |pH (1.0/50) - 1.70| < 0.005 := by
  have h1 := pH_sp (1.0/50) 23 (39) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.0/50) 10 (17) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 2.5/9 na zapisani mesti (iz celih potenc).
pomozno -/
theorem hid : |pH (2.5/9) - 0.556| < 0.002 := by
  have h1 := pH_sp (2.5/9) 9 (5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (2.5/9) 52 (29) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-! ## Enačbe reakcij -/

/-- Elementi in naboj q. -/
inductive El | H | C | O | Na | S | Cl | Ca | q

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Delec := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Oksonijev ion. -/
def H3O : Delec | .H => 3 | .O => 1 | .q => 1 | _ => 0
/-- Hidroksidni ion. -/
def OH : Delec | .H => 1 | .O => 1 | .q => -1 | _ => 0
/-- Ocetna kislina. -/
def HAc : Delec | .C => 2 | .H => 4 | .O => 2 | _ => 0
/-- Acetatni ion. -/
def Ac : Delec | .C => 2 | .H => 3 | .O => 2 | .q => -1 | _ => 0
/-- Vodikov klorid. -/
def HCl : Delec | .H => 1 | .Cl => 1 | _ => 0
/-- Natrijev hidroksid. -/
def NaOH : Delec | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Natrijev klorid. -/
def NaCl : Delec | .Na => 1 | .Cl => 1 | _ => 0
/-- Žveplova kislina. -/
def H2SO4 : Delec | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Natrijev sulfat. -/
def Na2SO4 : Delec | .Na => 2 | .S => 1 | .O => 4 | _ => 0
/-- Kalcijev hidroksid. -/
def CaOH2 : Delec | .Ca => 1 | .O => 2 | .H => 2 | _ => 0
/-- Kalcijev klorid. -/
def CaCl2 : Delec | .Ca => 1 | .Cl => 2 | _ => 0

/-- Nevtralizacija.
trditev: KEM-SS-2/titracija#nevtralizacija
besedilo: »$$\mathrm{H_3O^+} + \mathrm{OH^-} \rightarrow 2\,\mathrm{H_2O}$$« -/
theorem nevtralizacija : Urejena [(1, H3O), (1, OH)] [(2, H2O)] := by intro e; cases e <;> rfl

/-- Hidroksidni ion reagira s celimi molekulami ocetne kisline.
trditev: KEM-SS-2/titracija#ocetna-oh
besedilo: »$\mathrm{CH_3COOH} + \mathrm{OH^-} \rightarrow \mathrm{CH_3COO^-} + \mathrm{H_2O}$« -/
theorem ocetna_oh : Urejena [(1, HAc), (1, OH)] [(1, Ac), (1, H2O)] := by intro e; cases e <;> rfl

/-- pomozno -/
theorem min_hcl (a b c d : ℤ) : Urejena [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)] ↔ b = a ∧ c = a ∧ d = a := by
  constructor
  · intro h
    have h1 := h .Na; have h2 := h .Cl; have h3 := h .O
    simp [skupaj, HCl, NaOH, NaCl, H2O] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, HCl, NaOH, NaCl, H2O] <;> ring

/-- pomozno -/
theorem min_h2so4 (a b c d : ℤ) : Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] ↔ b = 2 * a ∧ c = a ∧ d = 2 * a := by
  constructor
  · intro h
    have h1 := h .Na; have h2 := h .S; have h3 := h .O
    simp [skupaj, H2SO4, NaOH, Na2SO4, H2O] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, H2SO4, NaOH, Na2SO4, H2O] <;> ring

/-- pomozno -/
theorem min_caoh2 (a b c d : ℤ) : Urejena [(a, CaOH2), (b, HCl)] [(c, CaCl2), (d, H2O)] ↔ b = 2 * a ∧ c = a ∧ d = 2 * a := by
  constructor
  · intro h
    have h1 := h .Ca; have h2 := h .Cl; have h3 := h .O
    simp [skupaj, CaOH2, HCl, CaCl2, H2O] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, CaOH2, HCl, CaCl2, H2O] <;> ring

/-! ## Razlaga -/

/-- Razlika pH 2,87 − 1,00 pomeni približno 75-krat več oksonijevih ionov.
trditev: KEM-SS-2/titracija#uganka
besedilo: »pH-meter pokaže $1{,}00$ pri prvi in $2{,}87$ pri drugi, torej je v klorovodikovi kislini oksonijevih ionov približno $75$-krat več.« -/
theorem uganka (h1 h2 : ℝ) (p1 : 0 < h1) (p2 : 0 < h2) (e1 : pH h1 = 1.00) (e2 : pH h2 = 2.87) : |h1 / h2 - 75| < 1 := by
  have m := pot_meje 74 75 100 187 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : pH (h1 / h2) = -1.87 := by rw [pH_div p1 p2, e1, e2]; norm_num
  rw [pH_iff (by positivity), neg_neg] at e
  rw [show (((187 : ℤ) : ℝ) / ((100 : ℕ) : ℝ)) = 1.87 by norm_num, ← e] at m
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := uganka ((10 : ℝ) ^ (-1.00 : ℝ)) ((10 : ℝ) ^ (-2.87 : ℝ)) (by positivity) (by positivity) ((pH_iff (by positivity) _).2 rfl) ((pH_iff (by positivity) _).2 rfl)

/-- Pri isti množini enoprotonske kisline (močne ali šibke) je poraba 20 mL.
trditev: KEM-SS-2/titracija#obe-20
besedilo: »Pri obeh porabi natanko $20\,\mathrm{mL}$. Baza ne šteje samo oksonijevih ionov, ki so v raztopini v tem trenutku, ampak vse protone, ki jih kislina sploh lahko odda.« -/
theorem obe_20 (nk nb Vb : ℝ) (hk : nk = 0.1 * 0.020) (hb : nb = 0.1 * Vb) (e : 1 * nk = 1 * nb) : 1000 * Vb = 20 := by
  rw [hk, hb] at e; norm_num at e; linarith

example := obe_20 0.002 0.002 0.020 (by norm_num) (by norm_num) rfl

/-- 20 mL kisline 0,1 mol/L vsebuje 2 mmol H₃O⁺, vsak mL baze odnese 0,1 mmol.
trditev: KEM-SS-2/titracija#mmol
besedilo: »V $20\,\mathrm{mL}$ klorovodikove kisline s koncentracijo $0{,}1\,\mathrm{mol/L}$ sta $2\,\mathrm{mmol}$ oksonijevih ionov. Vsak mililiter baze odnese $0{,}1\,\mathrm{mmol}$.« -/
theorem mmol (c : ℝ) (hc : c = 0.1) : c * 20 = 2 ∧ ∀ v : ℝ, c * (v + 1) - c * v = 0.1 := by
  subst hc; exact ⟨by norm_num, fun v => by ring⟩

example := mmol 0.1 rfl

/-- Pred točko ekvivalence: v mL baze pusti 2 − 0,1 v mmol H₃O⁺ v 20 + v mL. -/
noncomputable def kislina (v : ℝ) : ℝ := (0.1 * 20 - 0.1 * v) / (20 + v)

/-- Po točki ekvivalence: presežek OH⁻ je 0,1 v − 2 mmol v 20 + v mL. -/
noncomputable def presezek (v : ℝ) : ℝ := (0.1 * v - 0.1 * 20) / (20 + v)

/-- Vrstica 0 mL.
trditev: KEM-SS-2/titracija#vrstica-0
besedilo: »| $0$ | $2{,}0$ | $0$ | $1{,}00$ |« -/
theorem vrstica_0 : (0.1 * 20 - 0.1 * 0 : ℝ) = 2.0 ∧ pH (kislina 0) = 1.00 := by
  refine ⟨by norm_num, ?_⟩
  rw [kislina, show ((0.1 * 20 - 0.1 * 0) / (20 + 0) : ℝ) = 0.1 by norm_num, pH01]; norm_num

/-- Vrstica 10 mL.
trditev: KEM-SS-2/titracija#vrstica-10
besedilo: »| $10$ | $1{,}0$ | $0$ | $1{,}48$ |« -/
theorem vrstica_10 : (0.1 * 20 - 0.1 * 10 : ℝ) = 1.0 ∧ |pH (kislina 10) - 1.48| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  rw [kislina, show ((0.1 * 20 - 0.1 * 10) / (20 + 10) : ℝ) = 1.0 / 30 by norm_num]; exact t10

/-- Vrstica 19 mL.
trditev: KEM-SS-2/titracija#vrstica-19
besedilo: »| $19$ | $0{,}10$ | $0$ | $2{,}59$ |« -/
theorem vrstica_19 : (0.1 * 20 - 0.1 * 19 : ℝ) = 0.10 ∧ |pH (kislina 19) - 2.59| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  rw [kislina, show ((0.1 * 20 - 0.1 * 19) / (20 + 19) : ℝ) = 0.1 / 39 by norm_num]; exact t19

/-- Vrstica 19,9 mL.
trditev: KEM-SS-2/titracija#vrstica-199
besedilo: »| $19{,}9$ | $0{,}01$ | $0$ | $3{,}60$ |« -/
theorem vrstica_199 : (0.1 * 20 - 0.1 * 19.9 : ℝ) = 0.01 ∧ |pH (kislina 19.9) - 3.60| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  rw [kislina, show ((0.1 * 20 - 0.1 * 19.9) / (20 + 19.9) : ℝ) = 0.01 / 39.9 by norm_num]; exact t199

/-- Vrstica 20 mL: ne kisline ne presežka baze, zato h = oh in pH 7.
trditev: KEM-SS-2/titracija#vrstica-20
besedilo: »| $20$ | $0$ | $0$ | $7{,}00$ |« -/
theorem vrstica_20 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (e : h - oh = kislina 20) : (0.1 * 20 - 0.1 * 20 : ℝ) = 0 ∧ pH h = 7.00 := by
  refine ⟨by norm_num, ?_⟩
  have : h = oh := by rw [kislina] at e; norm_num at e; linarith
  rw [(kislo hh hK).2.1.2 this]; norm_num

example := vrstica_20 (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) (by norm_num) (by norm_num [Kw]) (by norm_num [kislina])

/-- Vrstica 20,1 mL.
trditev: KEM-SS-2/titracija#vrstica-201
besedilo: »| $20{,}1$ | $0$ | $0{,}01$ | $10{,}40$ |« -/
theorem vrstica_201 (h : ℝ) (hh : 0 < h) (hK : h * presezek 20.1 = Kw) : (0.1 * 20.1 - 0.1 * 20 : ℝ) = 0.01 ∧ |pH h - 10.40| < 0.005 := by
  have s := vsota14 hh hK
  rw [presezek, show ((0.1 * 20.1 - 0.1 * 20) / (20 + 20.1) : ℝ) = 0.01 / 40.1 by norm_num, pOH_pH] at s
  have m := abs_lt.1 t201
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := vrstica_201 (Kw / presezek 20.1) (div_pos Kw_poz (by norm_num [presezek])) (div_mul_cancel₀ _ (by norm_num [presezek]))

/-- Vrstica 21 mL.
trditev: KEM-SS-2/titracija#vrstica-21
besedilo: »| $21$ | $0$ | $0{,}10$ | $11{,}39$ |« -/
theorem vrstica_21 (h : ℝ) (hh : 0 < h) (hK : h * presezek 21 = Kw) : (0.1 * 21 - 0.1 * 20 : ℝ) = 0.10 ∧ |pH h - 11.39| < 0.005 := by
  have s := vsota14 hh hK
  rw [presezek, show ((0.1 * 21 - 0.1 * 20) / (20 + 21) : ℝ) = 0.1 / 41 by norm_num, pOH_pH] at s
  have m := abs_lt.1 t21
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := vrstica_21 (Kw / presezek 21) (div_pos Kw_poz (by norm_num [presezek])) (div_mul_cancel₀ _ (by norm_num [presezek]))

/-- Vrstica 30 mL.
trditev: KEM-SS-2/titracija#vrstica-30
besedilo: »| $30$ | $0$ | $1{,}0$ | $12{,}30$ |« -/
theorem vrstica_30 (h : ℝ) (hh : 0 < h) (hK : h * presezek 30 = Kw) : (0.1 * 30 - 0.1 * 20 : ℝ) = 1.0 ∧ |pH h - 12.30| < 0.005 := by
  have s := vsota14 hh hK
  rw [presezek, show ((0.1 * 30 - 0.1 * 20) / (20 + 30) : ℝ) = 1.0 / 50 by norm_num, pOH_pH] at s
  have m := abs_lt.1 t30
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := vrstica_30 (Kw / presezek 30) (div_pos Kw_poz (by norm_num [presezek])) (div_mul_cancel₀ _ (by norm_num [presezek]))

/-- Prvih 19 mL dvigne pH za ≈ 1,6; od 19,9 do 20,1 mL pa za skoraj 7 (med 6,7 in 7).
trditev: KEM-SS-2/titracija#skok
besedilo: »Prvih $19\,\mathrm{mL}$ dvigne pH le za $1{,}6$ enote. Nato med $19{,}9$ in $20{,}1\,\mathrm{mL}$, to so le štiri kapljice, pH poskoči za skoraj $7$ enot« -/
theorem skok (h : ℝ) (hh : 0 < h) (hK : h * presezek 20.1 = Kw) :
    |(pH (kislina 19) - pH (kislina 0)) - 1.6| < 0.05 ∧ 6.7 < pH h - pH (kislina 19.9) ∧ pH h - pH (kislina 19.9) < 7 := by
  have a := abs_lt.1 vrstica_19.2
  have b := vrstica_0.2
  have c := abs_lt.1 (vrstica_201 h hh hK).2
  have d := abs_lt.1 vrstica_199.2
  refine ⟨by rw [b, abs_lt]; constructor <;> linarith [a.1, a.2], by linarith [c.1, d.2], by linarith [c.2, d.1]⟩

example := skok (Kw / presezek 20.1) (div_pos Kw_poz (by norm_num [presezek])) (div_mul_cancel₀ _ (by norm_num [presezek]))

/-- pomozno -/
theorem pufer_ph {K h a ha : ℝ} (hh : 0 < h) (hK : 0 < K) (hha : 0 < ha) (e : h * a = K * ha) : 0 < a ∧ pH h = pH K + pH (ha / a) := by
  have p : 0 < h * a := by rw [e]; positivity
  have a0 := (pos_iff_pos_of_mul_pos p).1 hh
  refine ⟨a0, ?_⟩
  rw [← pH_mul hK (by positivity)]
  congr 1; field_simp; linarith

/-- Pri 10 mL je nevtralizirana polovica (1 od 2 mmol), koncentraciji sta enaki, pH = pKₐ ≈ 4,74.
trditev: KEM-SS-2/titracija#polovica
besedilo: »Pri $10\,\mathrm{mL}$ je polovica kisline nevtralizirana, koncentraciji sta enaki in $\mathrm{pH} = \mathrm{p}K_\mathrm{a} \approx 4{,}74$ ($K_\mathrm{a} = 1{,}8 \cdot 10^{-5}\,\mathrm{mol/L}$).« -/
theorem polovica (h a ha : ℝ) (hh : 0 < h) (e1 : a = 0.1 * 10 / 30) (e2 : ha = (0.1 * 20 - 0.1 * 10) / 30) (e : h * a = 1.8 / 10 ^ 5 * ha) :
    (0.1 * 10 : ℝ) = (0.1 * 20) / 2 ∧ ha = a ∧ pH h = pH (1.8 / 10 ^ 5) ∧ |pH h - 4.74| < 0.005 := by
  have q : ha = a := by rw [e1, e2]; norm_num
  have a0 : a ≠ 0 := by rw [e1]; norm_num
  have k : h = 1.8 / 10 ^ 5 := by rw [q] at e; exact mul_right_cancel₀ a0 e
  have m := abs_lt.1 kOc
  exact ⟨by norm_num, q, by rw [k], by rw [k, abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := polovica (1.8 / 10 ^ 5) (1 / 30) (1 / 30) (by norm_num) (by norm_num) (by norm_num) rfl

/-- pomozno -/
theorem hidroliza {x : ℝ} (hx : x * x = Kw / (1.8 / 10 ^ 5) * 0.05) (h0 : 0 < x) : |pH x - 5.278| < 0.002 := by
  have e : pH x + pH x = pH (Kw / (1.8 / 10 ^ 5) * 0.05) := by rw [← pH_mul h0 h0, hx]
  rw [show Kw / (1.8 / 10 ^ 5) * 0.05 = 2.5 / 9 * (10 : ℝ) ^ (-10 : ℤ) by norm_num [Kw], pH_mul (by norm_num) (by norm_num), pH_pot] at e
  push_cast at e
  have m := abs_lt.1 hid
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

/-- pomozno -/
theorem hidroliza_zgled : ∃ x : ℝ, 0 < x ∧ x * x = Kw / (1.8 / 10 ^ 5) * 0.05 := by
  have p : 0 < Kw / (1.8 / 10 ^ 5) * 0.05 := by norm_num [Kw]
  exact ⟨_, Real.sqrt_pos.2 p, Real.mul_self_sqrt p.le⟩

/-- Acetat (0,05 mol/L v 40 mL) kot šibka baza s K_b = Kw/Kₐ da pH ≈ 8,72.
trditev: KEM-SS-2/titracija#te-ocetna
besedilo: »točka ekvivalence pa je pri pH $8{,}72$.« -/
theorem te_ocetna (h oh c : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hc : c = 0.1 * 20 / 40) (e : oh * oh = Kw / (1.8 / 10 ^ 5) * c) :
    c = 0.05 ∧ |pH h - 8.72| < 0.005 := by
  have c' : c = 0.05 := by rw [hc]; norm_num
  have m := abs_lt.1 (hidroliza (by rw [e, c']) (oh_poz hh hK))
  have s := vsota14 hh hK
  rw [pOH_pH] at s
  exact ⟨c', by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

/-- Izpolnljivost. -/
theorem te_ocetna_izpolnljivo : ∃ h : ℝ, |pH h - 8.72| < 0.005 := by
  obtain ⟨x, hx, e⟩ := hidroliza_zgled
  exact ⟨Kw / x, (te_ocetna (Kw / x) x 0.05 (div_pos Kw_poz hx) (div_mul_cancel₀ _ hx.ne') (by norm_num) e).2⟩

/-- Pri 5 mL (0,5 mmol acetata, 1,5 mmol kisline) je pH ≈ 4,27.
trditev: KEM-SS-2/titracija#pet-ml
besedilo: »na grafu je pri $5\,\mathrm{mL}$ pH že $4{,}27$. Barva bi se spreminjala postopno in prezgodaj. Območje fenolftaleina pa leži v skoku pri $20\,\mathrm{mL}$.« -/
theorem pet_ml (h : ℝ) (hh : 0 < h) (e : h * (0.1 * 5 / 25) = 1.8 / 10 ^ 5 * ((0.1 * 20 - 0.1 * 5) / 25)) : |pH h - 4.27| < 0.005 := by
  have r := (pufer_ph hh (by norm_num) (by norm_num) e).2
  rw [show ((0.1 * 20 - 0.1 * 5) / 25 / (0.1 * 5 / 25) : ℝ) = 3 by norm_num] at r
  have m := abs_lt.1 kOc
  have n := abs_lt.1 l3
  rw [r, abs_lt]; constructor <;> linarith [m.1, m.2, n.1, n.2]

example := pet_ml (5.4 / 10 ^ 5) (by norm_num) (by norm_num)

/-- Enačbi določata razmerje kisline in baze: 1 : 1 oziroma 1 : 2 (za vsako rešitev), ohranijo se atomi.
trditev: KEM-SS-2/titracija#razmerja
besedilo: »Za $\mathrm{HCl} + \mathrm{NaOH} \rightarrow \mathrm{NaCl} + \mathrm{H_2O}$ je razmerje $1 : 1$. Za $\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$ je baze dvakrat več kot kisline, ker ima žveplova kislina dva protona.« -/
theorem razmerja : Urejena [(1, HCl), (1, NaOH)] [(1, NaCl), (1, H2O)] ∧ Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧
    (∀ a b c d : ℤ, Urejena [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)] → b = a) ∧
    ∀ a b c d : ℤ, Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] → b = 2 * a :=
  ⟨(min_hcl 1 1 1 1).2 (by norm_num), (min_h2so4 1 2 1 2).2 (by norm_num), fun a b c d h => ((min_hcl a b c d).1 h).1, fun a b c d h => ((min_h2so4 a b c d).1 h).1⟩

example := razmerja.2.2.2 1 2 1 2 ((min_h2so4 1 2 1 2).2 (by norm_num))

/-- Množina iz koncentracije c = n/V.
trditev: KEM-SS-2/titracija#mnozina-baze
besedilo: »$$n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$$« -/
theorem mnozina_baze (n c V : ℝ) (hV : V ≠ 0) : c = n / V ↔ n = c * V := by rw [eq_div_iff hV, eq_comm]

example := mnozina_baze 1 1 1 one_ne_zero

/-- Koncentracija kisline iz množine in prostornine vzorca; iz titracije je c_k = r c_b V_b/(p V_k).
trditev: KEM-SS-2/titracija#koncentracija-kisline
besedilo: »$$c_\mathrm{k} = \frac{n_\mathrm{k}}{V_\mathrm{k}}$$« -/
theorem koncentracija_kisline (ck nk Vk cb Vb p r : ℝ) (hV : Vk ≠ 0) (hp : p ≠ 0) (hc : nk = ck * Vk) (e : p * nk = r * (cb * Vb)) :
    ck = nk / Vk ∧ ck = r * (cb * Vb) / (p * Vk) := by
  constructor
  · rw [hc]; field_simp
  · rw [← e, hc]; field_simp

example := koncentracija_kisline 1 1 1 1 1 1 1 one_ne_zero one_ne_zero (by norm_num) (by norm_num)

/-! ## Primera 1 in 2 -/

/-- Formule primera 1.
trditev: KEM-SS-2/titracija#p1-formula
besedilo: »$n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$; razmerje $1 : 1$ da $n_\mathrm{k} = n_\mathrm{b}$; $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$« -/
theorem p1_formula (nb cb Vb nk ck Vk : ℝ) (h1 : Vb ≠ 0) (h2 : Vk ≠ 0) (e1 : cb = nb / Vb) (e : 1 * nk = 1 * nb) (e2 : ck * Vk = nk) :
    nb = cb * Vb ∧ nk = nb ∧ ck = nk / Vk := ⟨(mnozina_baze nb cb Vb h1).1 e1, by linarith, by rw [← e2]; field_simp⟩

example := p1_formula 1 1 1 1 1 1 one_ne_zero one_ne_zero (by norm_num) rfl (by norm_num)

/-- Poraba je razlika odčitkov.
trditev: KEM-SS-2/titracija#p1-poraba
besedilo: »Poraba je razlika odčitkov: $V_\mathrm{b} = 15{,}50\,\mathrm{mL} - 0{,}50\,\mathrm{mL} = 15{,}00\,\mathrm{mL}$, to je $0{,}01500\,\mathrm{L}$.« -/
theorem p1_poraba (z k V : ℝ) (hz : z = 0.50) (hk : k = 15.50) (e : z + V = k) : V = 15.50 - 0.50 ∧ (15.50 - 0.50 : ℝ) = 15.00 ∧ V / 1000 = 0.01500 := by
  have : V = 15.50 - 0.50 := by linarith
  exact ⟨this, by norm_num, by rw [this]; norm_num⟩

example := p1_poraba 0.50 15.50 15 rfl rfl (by norm_num)

/-- Množina baze.
trditev: KEM-SS-2/titracija#p1-nb
besedilo: »Množina baze: $n_\mathrm{b} = 0{,}100\,\mathrm{mol/L} \cdot 0{,}01500\,\mathrm{L} = 0{,}00150\,\mathrm{mol}$.« -/
theorem p1_nb (n c V : ℝ) (hc : c = 0.100) (hV : V = 0.01500) (e : n = c * V) : n = 0.100 * 0.01500 ∧ (0.100 * 0.01500 : ℝ) = 0.00150 := by
  subst hc; subst hV; exact ⟨e, by norm_num⟩

example := p1_nb 0.0015 0.1 0.015 (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje 1 : 1 (iz enačbe) da enako množino kisline.
trditev: KEM-SS-2/titracija#p1-nk
besedilo: »HCl in NaOH reagirata $1 : 1$, zato je $n_\mathrm{k} = 0{,}00150\,\mathrm{mol}$.« -/
theorem p1_nk (nk nb : ℝ) (hb : nb = 0.00150) (e : 1 * nk = 1 * nb) : (∀ a b c d : ℤ, Urejena [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)] → b = a) ∧ nk = 0.00150 :=
  ⟨razmerja.2.2.1, by linarith⟩

example := p1_nk 0.0015 0.0015 (by norm_num) rfl

/-- Koncentracija kisline.
trditev: KEM-SS-2/titracija#p1-ck
besedilo: »Koncentracija: $c_\mathrm{k} = \dfrac{0{,}00150\,\mathrm{mol}}{0{,}0100\,\mathrm{L}} = 0{,}150\,\mathrm{mol/L}$.« -/
theorem p1_ck (ck : ℝ) (e : ck * 0.0100 = 0.00150) : ck = 0.00150 / 0.0100 ∧ ck = 0.150 := by
  constructor <;> norm_num at e ⊢ <;> linarith

example := p1_ck 0.15 (by norm_num)

/-- Celoten račun: 1 · c_k · 0,0100 = 1 · 0,100 · (15,50 − 0,50)/1000.
trditev: KEM-SS-2/titracija#p1-odgovor
besedilo: »koncentracija klorovodikove kisline je $0{,}150\,\mathrm{mol/L}$.« -/
theorem p1_odgovor (ck : ℝ) : 1 * (ck * 0.0100) = 1 * (0.100 * ((15.50 - 0.50) / 1000)) ↔ ck = 0.150 := by
  norm_num; constructor <;> intro h <;> linarith

/-- Žveplova kislina: enačba in n_k = n_b/2.
trditev: KEM-SS-2/titracija#p2-formula
besedilo: »$\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$, zato $n_\mathrm{k} = \dfrac{n_\mathrm{b}}{2}$ in $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$« -/
theorem p2_formula (nk nb ck Vk : ℝ) (hV : Vk ≠ 0) (e : 2 * nk = 1 * nb) (hc : ck * Vk = nk) :
    Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧ nk = nb / 2 ∧ ck = nk / Vk :=
  ⟨razmerja.2.1, by linarith, by rw [← hc]; field_simp⟩

example := p2_formula 1 2 1 1 one_ne_zero (by norm_num) (by norm_num)

/-- Množina baze.
trditev: KEM-SS-2/titracija#p2-nb
besedilo: »Množina baze: $n_\mathrm{b} = 0{,}200\,\mathrm{mol/L} \cdot 0{,}0185\,\mathrm{L} = 0{,}00370\,\mathrm{mol}$.« -/
theorem p2_nb (n c V : ℝ) (hc : c = 0.200) (hV : V = 18.5 / 1000) (e : n = c * V) : n = 0.200 * 0.0185 ∧ (0.200 * 0.0185 : ℝ) = 0.00370 := by
  subst hc; subst hV; subst e; norm_num

example := p2_nb 0.0037 0.2 0.0185 (by norm_num) (by norm_num) (by norm_num)

/-- Dva protona na molekulo: kisline je pol manj.
trditev: KEM-SS-2/titracija#p2-nk
besedilo: »Vsaka molekula $\mathrm{H_2SO_4}$ odda dva protona in porabi dva $\mathrm{OH^-}$, zato je kisline pol manj: $n_\mathrm{k} = \dfrac{0{,}00370\,\mathrm{mol}}{2} = 0{,}00185\,\mathrm{mol}$.« -/
theorem p2_nk (nk nb : ℝ) (hb : nb = 0.00370) (e : 2 * nk = 1 * nb) : nk = 0.00370 / 2 ∧ (0.00370 / 2 : ℝ) = 0.00185 := ⟨by linarith, by norm_num⟩

example := p2_nk 0.00185 0.0037 (by norm_num) (by norm_num)

/-- Koncentracija žveplove kisline.
trditev: KEM-SS-2/titracija#p2-ck
besedilo: »Koncentracija: $c_\mathrm{k} = \dfrac{0{,}00185\,\mathrm{mol}}{0{,}0250\,\mathrm{L}} = 0{,}0740\,\mathrm{mol/L}$.« -/
theorem p2_ck (ck : ℝ) (e : ck * 0.0250 = 0.00185) : ck = 0.00185 / 0.0250 ∧ ck = 0.0740 := by constructor <;> norm_num at e ⊢ <;> linarith

example := p2_ck 0.074 (by norm_num)

/-- Celoten račun: 2 c_k V_k = c_b V_b.
trditev: KEM-SS-2/titracija#p2-odgovor
besedilo: »koncentracija žveplove kisline je $0{,}0740\,\mathrm{mol/L}$.« -/
theorem p2_odgovor (ck : ℝ) : 2 * (ck * (25.0 / 1000)) = 1 * (0.200 * (18.5 / 1000)) ↔ ck = 0.0740 := by
  norm_num; constructor <;> intro h <;> linarith

/-! ## Primera 3 in 4 -/

/-- Formule primera 3: desetkratno redčenje (10 → 100 mL) in γ = m/V.
trditev: KEM-SS-2/titracija#p3-formula
besedilo: »$n_\mathrm{k} = n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$; $c_\mathrm{r} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$; $c_\mathrm{kis} = 10 \cdot c_\mathrm{r}$; $\gamma = c_\mathrm{kis} \cdot M$« -/
theorem p3_formula (nk nb cb Vb cr Vk ckis M m V : ℝ) (hV : Vk ≠ 0) (hV' : V ≠ 0) (hVb : Vb ≠ 0) (e : 1 * nk = 1 * nb) (hb : cb = nb / Vb) (hr : cr * Vk = nk)
    (hd : ckis * 10.0 = cr * 100.0) (hm : m = (ckis * V) * M) : nk = nb ∧ nb = cb * Vb ∧ cr = nk / Vk ∧ ckis = 10 * cr ∧ m / V = ckis * M := by
  refine ⟨by linarith, (mnozina_baze nb cb Vb hVb).1 hb, by rw [← hr]; field_simp, by norm_num at hd; linarith, by rw [hm]; field_simp⟩

example := p3_formula 1 1 1 1 1 1 10 1 10 1 one_ne_zero one_ne_zero one_ne_zero rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množina baze in ocetne kisline.
trditev: KEM-SS-2/titracija#p3-n
besedilo: »Množina baze: $n_\mathrm{b} = 0{,}100\,\mathrm{mol/L} \cdot 0{,}0166\,\mathrm{L} = 0{,}00166\,\mathrm{mol}$. Ocetna kislina reagira z NaOH $1 : 1$, zato je $n_\mathrm{k} = 0{,}00166\,\mathrm{mol}$.« -/
theorem p3_n (nk nb : ℝ) (hb : nb = 0.100 * (16.6 / 1000)) (e : 1 * nk = 1 * nb) : nb = 0.100 * 0.0166 ∧ (0.100 * 0.0166 : ℝ) = 0.00166 ∧ nk = 0.00166 := by
  refine ⟨by rw [hb]; norm_num, by norm_num, by rw [one_mul, one_mul] at e; rw [e, hb]; norm_num⟩

example := p3_n 0.00166 0.00166 (by norm_num) rfl

/-- Razredčena raztopina.
trditev: KEM-SS-2/titracija#p3-cr
besedilo: »Koncentracija razredčene raztopine: $c_\mathrm{r} = \dfrac{0{,}00166\,\mathrm{mol}}{0{,}0200\,\mathrm{L}} = 0{,}0830\,\mathrm{mol/L}$.« -/
theorem p3_cr (cr : ℝ) (e : cr * 0.0200 = 0.00166) : cr = 0.00166 / 0.0200 ∧ cr = 0.0830 := by constructor <;> norm_num at e ⊢ <;> linarith

example := p3_cr 0.083 (by norm_num)

/-- Redčenje z 10 na 100 mL ohrani množino: v kisu je koncentracija desetkrat večja.
trditev: KEM-SS-2/titracija#p3-ckis
besedilo: »Kis smo razredčili z $10\,\mathrm{mL}$ na $100\,\mathrm{mL}$, torej desetkrat. V kisu je koncentracija desetkrat večja: $c_\mathrm{kis} = 10 \cdot 0{,}0830\,\mathrm{mol/L} = 0{,}830\,\mathrm{mol/L}$.« -/
theorem p3_ckis (cr ckis : ℝ) (hr : cr = 0.0830) (e : ckis * 10 = cr * 100) : ckis = 10 * cr ∧ ckis = 10 * 0.0830 ∧ (10 * 0.0830 : ℝ) = 0.830 :=
  ⟨by linarith, by linarith, by norm_num⟩

example := p3_ckis 0.083 0.83 (by norm_num) (by norm_num)

/-- Masna koncentracija 49,8415 ≈ 49,8.
trditev: KEM-SS-2/titracija#p3-gama
besedilo: »Masna koncentracija: $\gamma = 0{,}830\,\mathrm{mol/L} \cdot 60{,}05\,\mathrm{g/mol} \approx 49{,}8\,\mathrm{g/L}$.« -/
theorem p3_gama (g : ℝ) (e : g = 0.830 * 60.05) : |g - 49.8| < 0.05 := by rw [e, abs_lt]; norm_num

example := p3_gama (0.830 * 60.05) rfl

/-- Od porabe do rezultata: 0,830 mol/L, ≈ 49,8 g/L, približno 5 g v 100 mL.
trditev: KEM-SS-2/titracija#p3-odgovor
besedilo: »v kisu je ocetna kislina s koncentracijo $0{,}830\,\mathrm{mol/L}$, to je $49{,}8\,\mathrm{g}$ v litru ali približno $5\,\mathrm{g}$ v $100\,\mathrm{mL}$, kot pri navadnem kisu.« -/
theorem p3_odgovor (cr ckis : ℝ) (e : 1 * (cr * 0.0200) = 1 * (0.100 * 0.0166)) (d : ckis * 10 = cr * 100) :
    ckis = 0.830 ∧ |ckis * 60.05 - 49.8| < 0.05 ∧ |ckis * 60.05 * 0.100 - 5| < 0.05 := by
  have k : ckis = 0.830 := by norm_num at e ⊢; linarith
  rw [k]; refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

example := p3_odgovor 0.083 0.83 (by norm_num) (by norm_num)

/-- Apnica: enačba in n_k = 2 n_b.
trditev: KEM-SS-2/titracija#p4-formula
besedilo: »$\mathrm{Ca(OH)_2} + 2\,\mathrm{HCl} \rightarrow \mathrm{CaCl_2} + 2\,\mathrm{H_2O}$, zato $n_\mathrm{k} = 2 \cdot n_\mathrm{b}$ in $V_\mathrm{k} = \dfrac{n_\mathrm{k}}{c_\mathrm{k}}$« -/
theorem p4_formula (nk nb ck Vk : ℝ) (hc : ck ≠ 0) (e : 1 * nk = 2 * nb) (h : ck * Vk = nk) :
    Urejena [(1, CaOH2), (2, HCl)] [(1, CaCl2), (2, H2O)] ∧ nk = 2 * nb ∧ Vk = nk / ck :=
  ⟨(min_caoh2 1 2 1 2).2 (by norm_num), by linarith, by rw [← h]; field_simp⟩

example := p4_formula 2 1 1 2 one_ne_zero (by norm_num) (by norm_num)

/-- Množina baze.
trditev: KEM-SS-2/titracija#p4-nb
besedilo: »Množina baze: $n_\mathrm{b} = 0{,}0200\,\mathrm{mol/L} \cdot 0{,}0200\,\mathrm{L} = 0{,}000400\,\mathrm{mol}$.« -/
theorem p4_nb (n c V : ℝ) (hc : c = 0.0200) (hV : V = 20.0 / 1000) (e : n = c * V) : n = 0.0200 * 0.0200 ∧ (0.0200 * 0.0200 : ℝ) = 0.000400 := by
  subst hc; subst hV; subst e; norm_num

example := p4_nb 0.0004 0.02 0.02 (by norm_num) (by norm_num) (by norm_num)

/-- Dva OH⁻ na enoto: v vsaki urejeni enačbi je HCl dvakrat več kot Ca(OH)₂.
trditev: KEM-SS-2/titracija#p4-razmerje
besedilo: »Vsaka formulska enota $\mathrm{Ca(OH)_2}$ ima dva hidroksidna iona, zato potrebuje dve molekuli HCl.« -/
theorem p4_razmerje (a b c d : ℤ) (h : Urejena [(a, CaOH2), (b, HCl)] [(c, CaCl2), (d, H2O)]) : b = 2 * a := ((min_caoh2 a b c d).1 h).1

example := p4_razmerje 1 2 1 2 ((min_caoh2 1 2 1 2).2 (by norm_num))

/-- Poraba 16,0 mL.
trditev: KEM-SS-2/titracija#p4-resitev
besedilo: »$n_\mathrm{k} = 2 \cdot 0{,}000400\,\mathrm{mol} = 0{,}000800\,\mathrm{mol}$, $V_\mathrm{k} = \dfrac{0{,}000800\,\mathrm{mol}}{0{,}0500\,\mathrm{mol/L}} = 0{,}0160\,\mathrm{L}$, torej $16{,}0\,\mathrm{mL}$.« -/
theorem p4_resitev (nk nb Vk : ℝ) (hb : nb = 0.000400) (e : 1 * nk = 2 * nb) (h : 0.0500 * Vk = nk) :
    nk = 2 * 0.000400 ∧ (2 * 0.000400 : ℝ) = 0.000800 ∧ Vk = 0.000800 / 0.0500 ∧ Vk = 0.0160 ∧ 1000 * Vk = 16.0 := by
  have k : nk = 0.0008 := by rw [hb] at e; norm_num at e ⊢; linarith
  have v : Vk = 0.016 := by rw [k] at h; norm_num at h ⊢; linarith
  refine ⟨by rw [k]; norm_num, by norm_num, by rw [v]; norm_num, by rw [v]; norm_num, by rw [v]; norm_num⟩

example := p4_resitev 0.0008 0.0004 0.016 (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pri žveplovi kislini n_k = n_b da dvakrat preveliko koncentracijo.
trditev: KEM-SS-2/titracija#napaka-razmerje
besedilo: »Pri žveplovi kislini nekdo kar izenači $n_\mathrm{k} = n_\mathrm{b}$ in dobi dvakrat preveliko koncentracijo« -/
theorem napaka_razmerje (nk nb ck Vk : ℝ) (e : 2 * nk = 1 * nb) (hc : ck = nk / Vk) : nb / Vk = 2 * ck := by
  rw [hc, show nb = 2 * nk by linarith]; ring

example := napaka_razmerje 1 2 1 1 (by norm_num) (by norm_num)

/-- Deljenje s skupno prostornino da premajhno koncentracijo.
trditev: KEM-SS-2/titracija#napaka-prostornina
besedilo: »V $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$ sodi samo prostornina vzorca.« -/
theorem napaka_prostornina (nk ck Vk Vb : ℝ) (hn : 0 < nk) (hV : 0 < Vk) (hb : 0 < Vb) (e : ck * Vk = nk) : ck = nk / Vk ∧ nk / (Vk + Vb) < ck := by
  have k : ck = nk / Vk := by rw [← e]; field_simp
  exact ⟨k, by rw [k]; exact div_lt_div_of_pos_left hn hV (by linarith)⟩

example := napaka_prostornina 1 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- Dodana voda W zmanjša začetno koncentracijo, množina in poraba pa ostaneta (začetni pH: močna enoprotonska kislina).
trditev: KEM-SS-2/titracija#napaka-voda
besedilo: »Če v erlenmajerico prilijemo vodo, se množina kisline ne spremeni, zato poraba ostane enaka. Spremeni se le začetni pH.« -/
theorem napaka_voda (c V W cb Vb c' Vb' : ℝ) (hc : 0 < c) (hV : 0 < V) (hW : 0 < W) (hcb : cb ≠ 0) (e : c * V = cb * Vb) (hr : c' * (V + W) = c * V)
    (e' : c' * (V + W) = cb * Vb') : Vb' = Vb ∧ c' < c ∧ pH c < pH c' := by
  have p : c' = c * V / (V + W) := by rw [← hr]; field_simp
  have p0 : 0 < c' := by rw [p]; positivity
  have q : c' < c := by rw [p, div_lt_iff₀ (by positivity)]; nlinarith [mul_pos hc hW]
  exact ⟨mul_left_cancel₀ hcb (by rw [← e', hr, e]), q, (pH_lt hc p0).2 q⟩

example := napaka_voda 2 1 1 1 2 1 2 two_pos one_pos one_pos one_ne_zero (by norm_num) (by norm_num) (by norm_num)

/-- Potek računa: n_b, razmerje p : r, c_k s prostornino vzorca.
trditev: KEM-SS-2/titracija#povzetek-racun
besedilo: »Računanje: $n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$, razmerje iz enačbe, $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$ s prostornino vzorca.« -/
theorem povzetek_racun (nb cb Vb nk ck Vk p r : ℝ) (hp : p ≠ 0) (h1 : Vb ≠ 0) (h2 : Vk ≠ 0) (e1 : cb = nb / Vb) (e : p * nk = r * nb) (e2 : ck * Vk = nk) :
    nb = cb * Vb ∧ nk = r * nb / p ∧ ck = nk / Vk :=
  ⟨(mnozina_baze nb cb Vb h1).1 e1, by rw [← e]; field_simp, by rw [← e2]; field_simp⟩

example := povzetek_racun 1 1 1 1 1 1 1 1 one_ne_zero one_ne_zero one_ne_zero (by norm_num) rfl (by norm_num)

/-- Poraba je določena z množino kisline (za vsako jakost in razredčenje).
trditev: KEM-SS-2/titracija#povzetek-poraba
besedilo: »Poraba je odvisna od množine kisline, ne od njene jakosti in ne od dodane vode.« -/
theorem povzetek_poraba (n cb Vb Vb' c c' V V' : ℝ) (hcb : cb ≠ 0) (h : c * V = n) (h' : c' * V' = n) (e : c * V = cb * Vb) (e' : c' * V' = cb * Vb') : Vb' = Vb :=
  mul_left_cancel₀ hcb (by rw [← e', ← e, h, h'])

example := povzetek_poraba 2 1 2 2 2 1 1 2 one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- V točki ekvivalence sta množini enaki, ker je razmerje v enačbi 1 : 1.
trditev: KEM-SS-2/titracija#k1-razlaga
besedilo: »Točka ekvivalence je določena z množinama: $n(\mathrm{NaOH}) = n(\mathrm{CH_3COOH})$, ker reagirata $1 : 1$.« -/
theorem k1_razlaga (nk nb : ℝ) (e : 1 * nk = 1 * nb) : Urejena [(1, HAc), (1, OH)] [(1, Ac), (1, H2O)] ∧ nb = nk := ⟨ocetna_oh, by linarith⟩

example := k1_razlaga 1 1 rfl

/-- NH₄⁺ (0,05 mol/L, Kₐ = Kw/K_b) da pH ≈ 5,3, nevtralna sol 7, acetat ≈ 8,7.
trditev: KEM-SS-2/titracija#k2-razlaga
besedilo: »C: ostane $\mathrm{NH_4^+}$, pH okoli $5{,}3$. A: ostane NaCl, pH $7$. B: ostane acetat, pH okoli $8{,}7$ (računano s $K_\mathrm{a}$ ocetne kisline in $K_\mathrm{b}$ amonijaka $1{,}8 \cdot 10^{-5}\,\mathrm{mol/L}$).« -/
theorem k2_razlaga (hC hA oA hB oB : ℝ) (c0 : 0 < hC) (a0 : 0 < hA) (b0 : 0 < hB) (eC : hC * hC = Kw / (1.8 / 10 ^ 5) * 0.05) (kA : hA * oA = Kw) (eA : hA = oA)
    (kB : hB * oB = Kw) (eB : oB * oB = Kw / (1.8 / 10 ^ 5) * 0.05) :
    |pH hC - 5.3| < 0.05 ∧ pH hA = 7 ∧ |pH hB - 8.7| < 0.05 ∧ pH hC < pH hA ∧ pH hA < pH hB := by
  have m := abs_lt.1 (hidroliza eC c0)
  have n := abs_lt.1 (hidroliza eB (oh_poz b0 kB))
  have s := vsota14 b0 kB
  rw [pOH_pH] at s
  have q := (kislo a0 kA).2.1.2 eA
  refine ⟨by rw [abs_lt]; constructor <;> linarith [m.1, m.2], q, by rw [abs_lt]; constructor <;> linarith [n.1, n.2], by rw [q]; linarith [m.2], by rw [q]; linarith [n.2]⟩

/-- Izpolnljivost. -/
theorem k2_razlaga_izpolnljivo : ∃ hC hB : ℝ, pH hC < 7 ∧ 7 < pH hB := by
  obtain ⟨x, hx, e⟩ := hidroliza_zgled
  have r := k2_razlaga x (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) (Kw / x) x hx (by norm_num) (div_pos Kw_poz hx) e (by norm_num [Kw]) rfl (div_mul_cancel₀ _ hx.ne') e
  exact ⟨x, Kw / x, lt_of_lt_of_eq r.2.2.2.1 r.2.1, lt_of_eq_of_lt r.2.1.symm r.2.2.2.2⟩

/-- 20 mL kisline + 50 mL vode: manjša koncentracija, ista množina.
trditev: KEM-SS-2/titracija#k3-razredcena
besedilo: »Razredčena kislina ima manjšo koncentracijo, a enako množino. Poraba je odvisna od množine.« -/
theorem k3_razredcena (n c c' cb Vb Vb' : ℝ) (hn : 0 < n) (hcb : cb ≠ 0) (h : c = n / 20) (h' : c' = n / (20 + 50)) (e : 1 * n = 1 * (cb * Vb))
    (e' : 1 * (c' * (20 + 50)) = 1 * (cb * Vb')) : c' < c ∧ c' * (20 + 50) = c * 20 ∧ Vb' = Vb := by
  have k : c' * (20 + 50) = n := by rw [h']; field_simp
  refine ⟨by rw [h, h']; exact div_lt_div_of_pos_left hn (by norm_num) (by norm_num), by rw [k, h]; field_simp, mul_left_cancel₀ hcb (by linarith)⟩

example := k3_razredcena 140 7 2 7 20 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Poraba po dodatku vode ostane ista, začetni pH zraste (začetni pH: močna enoprotonska kislina).
trditev: KEM-SS-2/titracija#k3-razlaga
besedilo: »Voda ne prinese in ne odnese kisline. Spremeni se le začetni pH« -/
theorem k3_razlaga (c c' cb Vb Vb' : ℝ) (hc : 0 < c) (hcb : cb ≠ 0) (hr : c' * (20 + 50) = c * 20) (e : c * 20 = cb * Vb) (e' : c' * (20 + 50) = cb * Vb') :
    Vb' = Vb ∧ pH c < pH c' :=
  let r := napaka_voda c 20 50 cb Vb c' Vb' hc (by norm_num) (by norm_num) hcb e hr e'
  ⟨r.1, r.2.2⟩

example := k3_razlaga 7 2 7 20 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Obrnjeni prostornini dasta 0,125 namesto 0,0800.
trditev: KEM-SS-2/titracija#k4-obrnjeni
besedilo: »Prostornini sta obrnjeni: $0{,}100 \cdot \dfrac{25{,}0}{20{,}0}$. Baze porabimo manj, kot je vzorca, zato je koncentracija kisline manjša od $0{,}100\,\mathrm{mol/L}$.« -/
theorem k4_obrnjeni (ck : ℝ) (e : ck * 25.0 = 0.100 * 20.0) : (0.100 * (25.0 / 20.0) : ℝ) = 0.125 ∧ (20.0 : ℝ) < 25.0 ∧ ck < 0.100 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  norm_num at e ⊢; linarith

example := k4_obrnjeni 0.08 (by norm_num)

/-- S skupno prostornino 45,0 mL dobiš ≈ 0,0444 namesto 0,0800.
trditev: KEM-SS-2/titracija#k4-skupna
besedilo: »Deljeno je s skupno prostornino $45{,}0\,\mathrm{mL}$. Kislina je prišla le z vzorcem s $25{,}0\,\mathrm{mL}$.« -/
theorem k4_skupna (ck : ℝ) (e : ck * 25.0 = 0.100 * 20.0) : (25.0 + 20.0 : ℝ) = 45.0 ∧ |(0.100 * 20.0 / 45.0 : ℝ) - 0.0444| < 0.00005 ∧ ck ≠ 0.100 * 20.0 / 45.0 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, fun k => by rw [k] at e; norm_num at e⟩

example := k4_skupna 0.08 (by norm_num)

/-- Pravilni račun.
trditev: KEM-SS-2/titracija#k4-razlaga
besedilo: »$n_\mathrm{b} = 0{,}100\,\mathrm{mol/L} \cdot 0{,}0200\,\mathrm{L} = 0{,}00200\,\mathrm{mol} = n_\mathrm{k}$, $c_\mathrm{k} = \dfrac{0{,}00200\,\mathrm{mol}}{0{,}0250\,\mathrm{L}} = 0{,}0800\,\mathrm{mol/L}$.« -/
theorem k4_razlaga (nk nb ck : ℝ) (hb : nb = 0.100 * 0.0200) (e : 1 * nk = 1 * nb) (hc : ck * 0.0250 = nk) :
    nb = 0.00200 ∧ nb = nk ∧ ck = 0.00200 / 0.0250 ∧ (0.00200 / 0.0250 : ℝ) = 0.0800 := by
  have b : nb = 0.00200 := by rw [hb]; norm_num
  refine ⟨b, by linarith, ?_, by norm_num⟩
  rw [eq_div_iff (by norm_num), hc]; linarith

example := k4_razlaga 0.002 0.002 0.08 (by norm_num) rfl (by norm_num)

/-- Brez razmerja dobiš 0,300, dvakrat preveč.
trditev: KEM-SS-2/titracija#k5-brez-razmerja
besedilo: »Manjka razmerje iz enačbe: $\mathrm{H_2SO_4}$ porabi dva NaOH, zato je kisline pol manj kot baze.« -/
theorem k5_brez_razmerja (nk nb ck : ℝ) (hb : nb = 0.200 * 0.0150) (e : 2 * nk = 1 * nb) (hc : ck * 0.0100 = nk) : nk = nb / 2 ∧ nb / 0.0100 = 0.300 ∧ nb / 0.0100 = 2 * ck := by
  refine ⟨by linarith, by rw [hb]; norm_num, ?_⟩
  rw [div_eq_iff (by norm_num)]; linarith

example := k5_brez_razmerja 0.0015 0.003 0.15 (by norm_num) (by norm_num) (by norm_num)

/-- Množenje z 2 namesto deljenja da 0,600, štirikrat preveč.
trditev: KEM-SS-2/titracija#k5-napacna-smer
besedilo: »Razmerje je uporabljeno v napačno smer: množino baze je treba deliti z $2$, ne množiti.« -/
theorem k5_napacna_smer (nk nb ck : ℝ) (hb : nb = 0.200 * 0.0150) (e : 2 * nk = 1 * nb) (hc : ck * 0.0100 = nk) :
    nk = nb / 2 ∧ 2 * nb / 0.0100 = 0.600 ∧ 2 * nb / 0.0100 = 4 * ck := by
  refine ⟨by linarith, by rw [hb]; norm_num, ?_⟩
  rw [div_eq_iff (by norm_num)]; linarith

example := k5_napacna_smer 0.0015 0.003 0.15 (by norm_num) (by norm_num) (by norm_num)

/-- Pravilni račun.
trditev: KEM-SS-2/titracija#k5-razlaga
besedilo: »$n_\mathrm{b} = 0{,}200\,\mathrm{mol/L} \cdot 0{,}0150\,\mathrm{L} = 0{,}00300\,\mathrm{mol}$, $n_\mathrm{k} = \dfrac{0{,}00300\,\mathrm{mol}}{2} = 0{,}00150\,\mathrm{mol}$, $c_\mathrm{k} = \dfrac{0{,}00150\,\mathrm{mol}}{0{,}0100\,\mathrm{L}} = 0{,}150\,\mathrm{mol/L}$.« -/
theorem k5_razlaga (nk nb ck : ℝ) (hb : nb = 0.200 * 0.0150) (e : 2 * nk = 1 * nb) (hc : ck * 0.0100 = nk) :
    nb = 0.00300 ∧ nk = 0.00300 / 2 ∧ (0.00300 / 2 : ℝ) = 0.00150 ∧ ck = 0.00150 / 0.0100 ∧ (0.00150 / 0.0100 : ℝ) = 0.150 := by
  have b : nb = 0.00300 := by rw [hb]; norm_num
  have k : nk = 0.0015 := by rw [b] at e; norm_num at e ⊢; linarith
  refine ⟨b, by rw [k]; norm_num, by norm_num, ?_, by norm_num⟩
  rw [eq_div_iff (by norm_num), hc, k]; norm_num

example := k5_razlaga 0.0015 0.003 0.15 (by norm_num) (by norm_num) (by norm_num)

/-- Z zamenjanima prostorninama dobiš 0,256.
trditev: KEM-SS-2/titracija#k6-zamenjani
besedilo: »Prostornini si zamenjal. Množino kisline izračunaj s porabljeno prostornino kisline, $12{,}5\,\mathrm{mL}$.« -/
theorem k6_zamenjani (c : ℝ) (e : c * 20.0 = 0.160 * 12.5) : (0.160 * 20.0 / 12.5 : ℝ) = 0.256 ∧ c ≠ 0.256 := by
  refine ⟨by norm_num, fun k => by rw [k] at e; norm_num at e⟩

example := k6_zamenjani 0.1 (by norm_num)

/-- 0,002 je množina; koncentracijo da deljenje s prostornino vzorca v L.
trditev: KEM-SS-2/titracija#k6-mnozina
besedilo: »To je množina NaOH v molih. Deli jo še s prostornino vzorca v litrih.« -/
theorem k6_mnozina (n c : ℝ) (hn : n = 0.160 * 0.0125) (e : c * (20.0 / 1000) = n) : n = 0.002 ∧ c = n / 0.0200 := by
  refine ⟨by rw [hn]; norm_num, ?_⟩
  rw [eq_div_iff (by norm_num), ← e]; norm_num

example := k6_mnozina 0.002 0.1 (by norm_num) (by norm_num)

/-- Pravilni račun.
trditev: KEM-SS-2/titracija#k6-razlaga
besedilo: »$n(\mathrm{HCl}) = 0{,}160\,\mathrm{mol/L} \cdot 0{,}0125\,\mathrm{L} = 0{,}00200\,\mathrm{mol} = n(\mathrm{NaOH})$, $c = \dfrac{0{,}00200\,\mathrm{mol}}{0{,}0200\,\mathrm{L}} = 0{,}100\,\mathrm{mol/L}$.« -/
theorem k6_razlaga (nk nb c : ℝ) (hk : nk = 0.160 * 0.0125) (e : 1 * nk = 1 * nb) (hc : c * 0.0200 = nb) :
    nk = 0.00200 ∧ nk = nb ∧ c = 0.00200 / 0.0200 ∧ (0.00200 / 0.0200 : ℝ) = 0.100 := by
  have b : nk = 0.00200 := by rw [hk]; norm_num
  refine ⟨b, by linarith, ?_, by norm_num⟩
  rw [eq_div_iff (by norm_num), hc]; linarith

example := k6_razlaga 0.002 0.002 0.1 (by norm_num) rfl (by norm_num)

/-- Za 1 mol H₂SO₄ sta potrebna 2 mol NaOH; brez tega dobiš 10,0 mL.
trditev: KEM-SS-2/titracija#k7-dva
besedilo: »Žveplova kislina odda dva protona: za en mol kisline sta potrebna dva mola NaOH.« -/
theorem k7_dva : (∀ a b c d : ℤ, Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] → b = 2 * a) ∧ (0.0500 * 0.0200 / 0.100 * 1000 : ℝ) = 10.0 :=
  ⟨razmerja.2.2.2, by norm_num⟩

example := k7_dva.1 1 2 1 2 ((min_h2so4 1 2 1 2).2 (by norm_num))

/-- Poraba 20,0 mL.
trditev: KEM-SS-2/titracija#k7-razlaga
besedilo: »$n(\mathrm{H_2SO_4}) = 0{,}0500\,\mathrm{mol/L} \cdot 0{,}0200\,\mathrm{L} = 0{,}00100\,\mathrm{mol}$, $n(\mathrm{NaOH}) = 2 \cdot 0{,}00100\,\mathrm{mol} = 0{,}00200\,\mathrm{mol}$, $V = \dfrac{0{,}00200\,\mathrm{mol}}{0{,}100\,\mathrm{mol/L}} = 0{,}0200\,\mathrm{L} = 20{,}0\,\mathrm{mL}$.« -/
theorem k7_razlaga (nk nb V : ℝ) (hk : nk = 0.0500 * 0.0200) (e : 2 * nk = 1 * nb) (hV : 0.100 * V = nb) :
    nk = 0.00100 ∧ nb = 2 * 0.00100 ∧ (2 * 0.00100 : ℝ) = 0.00200 ∧ V = 0.00200 / 0.100 ∧ (0.00200 / 0.100 : ℝ) = 0.0200 ∧ 1000 * V = 20.0 := by
  have k : nk = 0.001 := by rw [hk]; norm_num
  have b : nb = 0.002 := by rw [k] at e; norm_num at e ⊢; linarith
  have v : V = 0.02 := by rw [b] at hV; norm_num at hV ⊢; linarith
  refine ⟨by rw [k]; norm_num, by rw [b]; norm_num, by norm_num, by rw [v]; norm_num, by norm_num, by rw [v]; norm_num⟩

example := k7_razlaga 0.001 0.002 0.02 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_2.Titracija
