/-
vir: content/lessons/KEM-SS-2/sibke-kisline-in-baze.md
sha256: b496dc0dd8f2dd00b3bb9cd1dcf6b1319071bd116e298674b4ea5742843da27b
Model: koncentracije (mol/L) in množine (mol) so realna števila, enote so izpuščene; pH = −log₁₀[H₃O⁺], pKₐ = −log₁₀Kₐ. Predpostavke: zakon o ravnotežju
`h · a = Kₐ · ha`, iz vsake molekule HA nastaneta po en H₃O⁺ in A⁻ (`a = h`), snov se ohrani (`ha = c − h`), ioni iz vode so zanemarjeni. Poenostavljeni račun lekcije
vzame `ha = c`; posebej je dokazano, da se pri deležu pod 5 % od natančnega razlikuje za manj kot 3 %. Dodana močna kislina v celoti pretvori acetat v ocetno kislino. »≈«
(1,32·10⁻³; 0,0987; 2,52; 1,16·10⁻⁵; 4,93; 3,16·10⁻⁵; 2,22; 4,2·10⁻⁴; 3,37; 1,34·10⁻³; 2,87; 4,44) so dokazani z mejo pol enote zadnjega mesta.
Enačbe reakcij: ohranitev atomov in naboja, `A` je ostanek kisline.
Ni v Leanu: meritvi pH in vrednosti konstant (merjeni podatki), odvisnost konstante od temperature, da reakcije potečejo in kaj je v raztopini na ravni delcev,
meja 5 % kot dogovor, kapaciteta pufra kot pojem, pufri v krvi, HCl/NaCl ni pufer (izkustvo), analogija z blažilnikom, simulacija, slike in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.SibkeKislineInBaze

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
theorem pH01 : pH 0.10 = 1 := by
  rw [show (0.10 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pH_pot]; norm_num

/-- pomozno -/
theorem pH001 : pH 0.010 = 2 := by
  rw [show (0.010 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, pH_pot]; norm_num

/-! ## Izračunane vrednosti -/

/-- pH (−log₁₀) števila 6.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem kHF_m : |pH (6.8) - (-0.8300)| < 0.005 := by
  have h1 := pH_sp (6.8) 6 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (6.8) 23 (-19) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 6.8/10^4 iz mantise.
pomozno -/
theorem kHF : |pH (6.8 / 10 ^ 4) - 3.17| < 0.005 := by
  have h := abs_lt.1 kHF_m
  have e := pH_pot 4
  rw [show ((10 : ℝ) ^ (4 : ℤ)) = 10 ^ 4 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 1.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem kMr_m : |pH (1.8) - (-0.2600)| < 0.005 := by
  have h1 := pH_sp (1.8) 19 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 98 (-25) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 1.8/10^4 iz mantise.
pomozno -/
theorem kMr : |pH (1.8 / 10 ^ 4) - 3.74| < 0.005 := by
  have h := abs_lt.1 kMr_m
  have e := pH_pot 4
  rw [show ((10 : ℝ) ^ (4 : ℤ)) = 10 ^ 4 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 1.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem kOc_m : |pH (1.8) - (-0.2600)| < 0.005 := by
  have h1 := pH_sp (1.8) 19 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 98 (-25) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 1.8/10^5 iz mantise.
pomozno -/
theorem kOc : |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 := by
  have h := abs_lt.1 kOc_m
  have e := pH_pot 5
  rw [show ((10 : ℝ) ^ (5 : ℤ)) = 10 ^ 5 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 4.3 na zapisani mesti (iz celih potenc).
pomozno -/
theorem kOg_m : |pH (4.3) - (-0.6300)| < 0.005 := by
  have h1 := pH_sp (4.3) 41 (-26) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (4.3) 8 (-5) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 4.3/10^7 iz mantise.
pomozno -/
theorem kOg : |pH (4.3 / 10 ^ 7) - 6.37| < 0.005 := by
  have h := abs_lt.1 kOg_m
  have e := pH_pot 7
  rw [show ((10 : ℝ) ^ (7 : ℤ)) = 10 ^ 7 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 3.0 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0030_m : |pH (3.0) - (-0.4800)| < 0.005 := by
  have h1 := pH_sp (3.0) 23 (-11) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (3.0) 21 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 3.0/10^3 iz mantise.
pomozno -/
theorem l0030 : |pH (3.0 / 10 ^ 3) - 2.52| < 0.005 := by
  have h := abs_lt.1 l0030_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 0.50 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l050 : |pH (0.50) - 0.30| < 0.005 := by
  have h1 := pH_sp (0.50) 10 (3) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.50) 23 (7) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.20 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l020 : |pH (0.20) - 0.70| < 0.005 := by
  have h1 := pH_sp (0.20) 23 (16) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.20) 10 (7) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 1.8/10^5*(0.11/0.17) na zapisani mesti (iz celih potenc).
pomozno -/
theorem lpo : |pH (1.8/10^5*(0.11/0.17)) - 4.93| < 0.005 := by
  have h1 := pH_sp (1.8/10^5*(0.11/0.17)) 14 (69) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8/10^5*(0.11/0.17)) 46 (227) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 1.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l18e6a_m : |pH (1.8) - (-0.2550)| < 0.004 := by
  have h1 := pH_sp (1.8) 31 (-8) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 51 (-13) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 1.8/10^6 iz mantise.
pomozno -/
theorem l18e6a : |pH (1.8 / 10 ^ 6) - 5.745| < 0.004 := by
  have h := abs_lt.1 l18e6a_m
  have e := pH_pot 6
  rw [show ((10 : ℝ) ^ (6 : ℤ)) = 10 ^ 6 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem l18e6 : |pH (1.8 / 10 ^ 5 * 0.10) - 5.745| < 0.004 := by
  rw [show (1.8 / 10 ^ 5 * 0.10 : ℝ) = 1.8 / 10 ^ 6 by norm_num]; exact l18e6a

/-- pH (−log₁₀) števila 1.8 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l18e7_m : |pH (1.8) - (-0.2550)| < 0.004 := by
  have h1 := pH_sp (1.8) 31 (-8) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 51 (-13) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 1.8/10^7 iz mantise.
pomozno -/
theorem l18e7 : |pH (1.8 / 10 ^ 7) - 6.745| < 0.004 := by
  have h := abs_lt.1 l18e7_m
  have e := pH_pot 7
  rw [show ((10 : ℝ) ^ (7 : ℤ)) = 10 ^ 7 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 3.6 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l36e5_m : |pH (3.6) - (-0.5600)| < 0.005 := by
  have h1 := pH_sp (3.6) 16 (-9) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (3.6) 9 (-5) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 3.6/10^5 iz mantise.
pomozno -/
theorem l36e5 : |pH (3.6 / 10 ^ 5) - 4.44| < 0.005 := by
  have h := abs_lt.1 l36e5_m
  have e := pH_pot 5
  rw [show ((10 : ℝ) ^ (5 : ℤ)) = 10 ^ 5 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 6.0 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l6e3_m : |pH (6.0) - (-0.7800)| < 0.005 := by
  have h1 := pH_sp (6.0) 23 (-18) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (6.0) 9 (-7) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH števila 6.0/10^3 iz mantise.
pomozno -/
theorem l6e3 : |pH (6.0 / 10 ^ 3) - 2.22| < 0.005 := by
  have h := abs_lt.1 l6e3_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 1.8/10^5*(0.10/0.20) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l09 : |pH (1.8/10^5*(0.10/0.20)) - 5.05| < 0.005 := by
  have h1 := pH_sp (1.8/10^5*(0.10/0.20)) 22 (111) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8/10^5*(0.10/0.20)) 19 (96) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- Meji za 10 na -72/25.
pomozno -/
theorem p288 : 1.315/10^3 < (10 : ℝ) ^ ((-72 : ℝ) / 25) ∧ (10 : ℝ) ^ ((-72 : ℝ) / 25) < 1.32/10^3 := by
  have h := pot_meje (1.315/10^3) (1.32/10^3) 25 (-72) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na -9/2.
pomozno -/
theorem p450 : 3.16/10^5 < (10 : ℝ) ^ ((-9 : ℝ) / 2) ∧ (10 : ℝ) ^ ((-9 : ℝ) / 2) < 3.165/10^5 := by
  have h := pot_meje (3.16/10^5) (3.165/10^5) 2 (-9) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- pomozno -/
theorem h288 {h : ℝ} (hh : 0 < h) (hp : pH h = 2.88) : 1.315 / 10 ^ 3 < h ∧ h < 1.32 / 10 ^ 3 := by
  have m := p288
  rw [pH_iff hh] at hp
  rwa [show ((-72 : ℝ) / 25) = -2.88 by norm_num, ← hp] at m

/-- pomozno -/
theorem h450 {h : ℝ} (hh : 0 < h) (hp : pH h = 4.50) : 3.16 / 10 ^ 5 < h ∧ h < 3.165 / 10 ^ 5 := by
  have m := p450
  rw [pH_iff hh] at hp
  rwa [show ((-9 : ℝ) / 2) = -4.50 by norm_num, ← hp] at m

/-! ## Ravnotežje šibke kisline -/

/-- pomozno -/
theorem delez {K c h : ℝ} (hK : 0 < K) (hh : 0 < h) (e : h * h = K * (c - h)) : 0 < c ∧ h < c ∧ h / c = K / (K + h) := by
  have k : 0 < c - h := by
    have : 0 < K * (c - h) := e ▸ mul_pos hh hh
    exact (pos_iff_pos_of_mul_pos this).1 hK
  have hc : 0 < c := by linarith
  refine ⟨hc, by linarith, ?_⟩
  rw [div_eq_div_iff hc.ne' (by positivity)]; linarith

/-- Pri isti kislini večja koncentracija da več H₃O⁺, a manjši delež.
pomozno -/
theorem redcenje {K c c' h h' : ℝ} (hK : 0 < K) (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K * (c' - h')) (hc : c' < c) :
    h' < h ∧ h / c < h' / c' := by
  have k : h' < h := by
    by_contra q
    have q := not_lt.1 q
    have a : h * h ≤ h' * h' := mul_self_le_mul_self hh.le q
    have b : K * (c - h) ≤ K * (c' - h') := by linarith
    have := le_of_mul_le_mul_left b hK
    linarith
  refine ⟨k, ?_⟩
  rw [(delez hK hh e).2.2, (delez hK hh' e').2.2]
  exact div_lt_div_of_pos_left hK (by linarith) (by linarith)

/-- Pri isti koncentraciji večja konstanta da več H₃O⁺.
pomozno -/
theorem mocnejsa {K K' c h h' : ℝ} (hK : 0 < K) (hKK : K < K') (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K' * (c - h')) :
    h < h' ∧ h / c < h' / c ∧ pH h' < pH h := by
  have d' := delez (hK.trans hKK) hh' e'
  have k : h < h' := by
    by_contra q
    have q := not_lt.1 q
    have a : h' * h' ≤ h * h := mul_self_le_mul_self hh'.le q
    have b : K * (c - h) ≤ K * (c - h') := mul_le_mul_of_nonneg_left (by linarith) hK.le
    have b' : K * (c - h') < K' * (c - h') := mul_lt_mul_of_pos_right hKK (by linarith [d'.2.1])
    linarith
  exact ⟨k, div_lt_div_of_pos_right k d'.1, (pH_lt hh' hh).2 k⟩

/-- Pri deležu pod 5 % je koren √(K c) prevelik za manj kot 3 %.
pomozno -/
theorem priblizek {K c h : ℝ} (hK : 0 < K) (hh : 0 < h) (e : h * h = K * (c - h)) (hd : h / c < 0.05) : 0.97 * √(K * c) < h ∧ h < √(K * c) := by
  have d := delez hK hh e
  have hd' : h < 0.05 * c := (div_lt_iff₀ d.1).1 hd
  have p : 0 < K * c := mul_pos hK d.1
  have s := Real.mul_self_sqrt p.le
  have s0 := Real.sqrt_pos.2 p
  have kh : 0 < K * h := mul_pos hK hh
  have kk : K * h < K * (0.05 * c) := mul_lt_mul_of_pos_left hd' hK
  constructor
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self hh.le q
    nlinarith
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self s0.le q
    nlinarith

/-- pomozno -/
theorem zgled_ravnotezja : (1 : ℝ) * 1 = (1 / 2) * (3 - 1) ∧ (2 : ℝ) * 2 = 1 / 2 * (10 - 2) ∧ (1 : ℝ) * 1 = 1 / 20 * (21 - 1) := by norm_num

/-! ## Enačbe reakcij -/

/-- Elementi, ostanek kisline A in naboj q. -/
inductive El | H | C | O | N | A | q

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
/-- Kislina HA. -/
def HA : Delec | .H => 1 | .A => 1 | _ => 0
/-- Konjugirana baza A⁻. -/
def Am : Delec | .A => 1 | .q => -1 | _ => 0
/-- Ocetna kislina CH₃COOH. -/
def HAc : Delec | .C => 2 | .H => 4 | .O => 2 | _ => 0
/-- Acetatni ion CH₃COO⁻. -/
def Ac : Delec | .C => 2 | .H => 3 | .O => 2 | .q => -1 | _ => 0
/-- Amonijak. -/
def NH3 : Delec | .N => 1 | .H => 3 | _ => 0
/-- Amonijev ion. -/
def NH4 : Delec | .N => 1 | .H => 4 | .q => 1 | _ => 0

/-- Kislina odda proton vodi: ohranjeni so atomi in naboj.
trditev: KEM-SS-2/sibke-kisline-in-baze#reakcija-ha
besedilo: »$$\mathrm{HA} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{A^-}$$« -/
theorem reakcija_ha : Urejena [(1, HA), (1, H2O)] [(1, H3O), (1, Am)] := by intro e; cases e <;> rfl

/-- Amonijak sprejme proton od vode.
trditev: KEM-SS-2/sibke-kisline-in-baze#reakcija-nh3
besedilo: »$$\mathrm{NH_3} + \mathrm{H_2O} \rightleftharpoons \mathrm{NH_4^+} + \mathrm{OH^-}$$« -/
theorem reakcija_nh3 : Urejena [(1, NH3), (1, H2O)] [(1, NH4), (1, OH)] := by intro e; cases e <;> rfl

/-- Acetat prestreže H₃O⁺.
trditev: KEM-SS-2/sibke-kisline-in-baze#pufer-kislina
besedilo: »$\mathrm{CH_3COO^-} + \mathrm{H_3O^+} \to \mathrm{CH_3COOH} + \mathrm{H_2O}$;« -/
theorem pufer_kislina : Urejena [(1, Ac), (1, H3O)] [(1, HAc), (1, H2O)] := by intro e; cases e <;> rfl

/-- Ocetna kislina prestreže OH⁻.
trditev: KEM-SS-2/sibke-kisline-in-baze#pufer-baza
besedilo: »$\mathrm{CH_3COOH} + \mathrm{OH^-} \to \mathrm{CH_3COO^-} + \mathrm{H_2O}$.« -/
theorem pufer_baza : Urejena [(1, HAc), (1, OH)] [(1, Ac), (1, H2O)] := by intro e; cases e <;> rfl

/-- Ravnotežna enačba šibke kisline v povzetku.
trditev: KEM-SS-2/sibke-kisline-in-baze#povzetek-enacba
besedilo: »v vodi se vzpostavi ravnotežje $\mathrm{HA} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{A^-}$.« -/
theorem povzetek_enacba : Urejena [(1, HA), (1, H2O)] [(1, H3O), (1, Am)] ∧ Urejena [(1, H3O), (1, Am)] [(1, HA), (1, H2O)] :=
  ⟨reakcija_ha, fun e => (reakcija_ha e).symm⟩

/-! ## Razlaga -/

/-- pH 2,88: [H₃O⁺] ≈ 1,3·10⁻³, to je ≈ 1,3 % od 0,10, torej kakih trinajst molekul od tisoč.
trditev: KEM-SS-2/sibke-kisline-in-baze#uganka
besedilo: »$[\mathrm{H_3O^+}] = 10^{-2{,}88} \approx 1{,}3 \cdot 10^{-3}\,\mathrm{mol/L}$. To je le približno $1{,}3\,\%$ od $0{,}10\,\mathrm{mol/L}$. Od tisoč molekul jih torej le kakih trinajst odda proton« -/
theorem uganka (h : ℝ) (hh : 0 < h) (hp : pH h = 2.88) :
    h = (10 : ℝ) ^ (-2.88 : ℝ) ∧ |h - 1.3 / 10 ^ 3| < 0.05 / 10 ^ 3 ∧ |h / 0.10 * 100 - 1.3| < 0.05 ∧ |h / 0.10 * 1000 - 13| < 0.5 := by
  have m := h288 hh hp
  refine ⟨(pH_iff hh _).1 hp, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := uganka ((10 : ℝ) ^ (-2.88 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Vsaka molekula HCl odda proton: [H₃O⁺] = c.
trditev: KEM-SS-2/sibke-kisline-in-baze#mocna
besedilo: »Pri klorovodikovi kislini velja, kar poznaš iz lekcije o pH: $[\mathrm{H_3O^+}] = c$. Proton odda vsaka molekula« -/
theorem mocna (n nH V c h : ℝ) (hn : nH = 1 * n) (hc : c = n / V) (hh : h = nH / V) : h = c := by rw [hh, hn, hc, one_mul]

example := mocna 1 1 2 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Vrstica preglednice: [H₃O⁺] pri c = 0,10 za močno (h = c, pH 1,00) in šibko kislino (pH 2,88).
trditev: KEM-SS-2/sibke-kisline-in-baze#tabela-h
besedilo: »| $[\mathrm{H_3O^+}]$ pri $c = 0{,}10\,\mathrm{mol/L}$ | $0{,}10\,\mathrm{mol/L}$ | $1{,}3 \cdot 10^{-3}\,\mathrm{mol/L}$ |« -/
theorem tabela_h (c h1 h2 : ℝ) (hc : c = 0.10) (e1 : h1 = 1 * c) (hh : 0 < h2) (hp : pH h2 = 2.88) : h1 = 0.10 ∧ |h2 - 1.3 / 10 ^ 3| < 0.05 / 10 ^ 3 :=
  ⟨by rw [e1, hc, one_mul], (uganka h2 hh hp).2.1⟩

example := tabela_h 0.10 0.10 ((10 : ℝ) ^ (-2.88 : ℝ)) rfl (by norm_num) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Izraz za Kₐ je ista trditev kot ravnotežni pogoj; iz njega se izrazi tudi vsaka koncentracija.
trditev: KEM-SS-2/sibke-kisline-in-baze#konstanta
besedilo: »$$K_\mathrm{a} = \frac{[\mathrm{H_3O^+}] \cdot [\mathrm{A^-}]}{[\mathrm{HA}]}$$« -/
theorem konstanta (K h a ha : ℝ) (hha : ha ≠ 0) (hK : K ≠ 0) : (K = h * a / ha ↔ h * a = K * ha) ∧ (h * a = K * ha ↔ ha = h * a / K) := by
  constructor
  · rw [eq_div_iff hha, eq_comm]
  · rw [eq_div_iff hK, eq_comm, mul_comm K]

example := konstanta 1 1 1 1 one_ne_zero one_ne_zero

/-- pKₐ = −log Kₐ: manjši pKₐ je večja Kₐ; ta pri isti koncentraciji pomeni večji delež oddanih protonov.
trditev: KEM-SS-2/sibke-kisline-in-baze#pka
besedilo: »$\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$, tako kot pH. Pri $\mathrm{p}K_\mathrm{a}$ velja obratno: manjši $\mathrm{p}K_\mathrm{a}$ pomeni močnejšo kislino.« -/
theorem pka (K K' : ℝ) (hK : 0 < K) (hK' : 0 < K') : (pH K' < pH K ↔ K < K') ∧
    (pH K' < pH K → ∀ c h h' : ℝ, 0 < h → 0 < h' → h * h = K * (c - h) → h' * h' = K' * (c - h') → h < h' ∧ h / c < h' / c) :=
  ⟨pH_lt hK' hK, fun k _ _ _ hh hh' e e' => let r := mocnejsa hK ((pH_lt hK' hK).1 k) hh hh' e e'; ⟨r.1, r.2.1⟩⟩

example := (pka (1 / 6) (4 / 5) (by norm_num) (by norm_num)).2 ((pH_lt (by norm_num) (by norm_num)).2 (by norm_num)) 7 1 2 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- pKₐ fluorovodikove kisline.
trditev: KEM-SS-2/sibke-kisline-in-baze#tabela-hf
besedilo: »| fluorovodikova, $\mathrm{HF}$ | $6{,}8 \cdot 10^{-4}$ | $3{,}17$ |« -/
theorem tabela_hf : |pH (6.8 / 10 ^ 4) - 3.17| < 0.005 := kHF

/-- pKₐ mravljinčne kisline.
trditev: KEM-SS-2/sibke-kisline-in-baze#tabela-mravljincna
besedilo: »| mravljinčna, $\mathrm{HCOOH}$ | $1{,}8 \cdot 10^{-4}$ | $3{,}74$ |« -/
theorem tabela_mravljincna : |pH (1.8 / 10 ^ 4) - 3.74| < 0.005 := kMr

/-- pKₐ ocetne kisline.
trditev: KEM-SS-2/sibke-kisline-in-baze#tabela-ocetna
besedilo: »| ocetna, $\mathrm{CH_3COOH}$ | $1{,}8 \cdot 10^{-5}$ | $4{,}74$ |« -/
theorem tabela_ocetna : |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 := kOc

/-- pKₐ ogljikove kisline.
trditev: KEM-SS-2/sibke-kisline-in-baze#tabela-ogljikova
besedilo: »| ogljikova, $\mathrm{H_2CO_3}$ | $4{,}3 \cdot 10^{-7}$ | $6{,}37$ |« -/
theorem tabela_ogljikova : |pH (4.3 / 10 ^ 7) - 6.37| < 0.005 := kOg

/-- Pri redčenju delež naraste; pri 0,0010 mol/L je okoli 12,5 %; [H₃O⁺] se vseeno zmanjša in pH naraste.
trditev: KEM-SS-2/sibke-kisline-in-baze#redcenje-delez
besedilo: »Pri $0{,}0010\,\mathrm{mol/L}$ odda proton že okoli $12{,}5\,\%$ molekul. Koncentracija $\mathrm{H_3O^+}$ se vseeno zmanjša, zato pH naraste.« -/
theorem redcenje_delez : (∀ h : ℝ, 0 < h → h * h = 1.8 / 10 ^ 5 * (0.0010 - h) → |h / 0.0010 * 100 - 12.5| < 0.1) ∧
    ∀ K c c' h h' : ℝ, 0 < K → 0 < h → 0 < h' → h * h = K * (c - h) → h' * h' = K * (c' - h') → c' < c → h / c < h' / c' ∧ h' < h ∧ pH h < pH h' := by
  constructor
  · intro h hh e
    have a : 1.24 / 10 ^ 4 < h := by norm_num at e ⊢; nlinarith
    have b : h < 1.26 / 10 ^ 4 := by norm_num at e ⊢; nlinarith
    rw [abs_lt]; constructor <;> norm_num at a b ⊢ <;> linarith
  · intro K c c' h h' hK hh hh' e e' hc
    have r := redcenje hK hh hh' e e' hc
    exact ⟨r.2, r.1, (pH_lt hh hh').2 r.1⟩

example := redcenje_delez.2 (1 / 2) 10 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren_iff {K c h : ℝ} (hK : 0 < K) (hc : 0 < c) (hh : 0 < h) : K = h ^ 2 / c ↔ h = √(K * c) := by
  rw [eq_div_iff hc.ne', eq_comm, eq_comm (a := h), Real.sqrt_eq_iff_mul_self_eq (mul_pos hK hc).le hh.le, sq]
  exact eq_comm

/-- Iz `n` molekul (mol), ki oddajo proton, nastane v prostornini `V` po en ion H₃O⁺ in en A⁻ na molekulo; to in [HA] = c dajo Kₐ = [H₃O⁺]²/c.
trditev: KEM-SS-2/sibke-kisline-in-baze#priblizek-izraz
besedilo: »Vsaka molekula, ki odda proton, da en ion $\mathrm{H_3O^+}$ in en ion $\mathrm{A^-}$, zato je $[\mathrm{A^-}] = [\mathrm{H_3O^+}]$. Ker jih odda le majhen delež, je $[\mathrm{HA}] \approx c$. V izraz za $K_\mathrm{a}$ vstavimo in dobimo $K_\mathrm{a} \approx [\mathrm{H_3O^+}]^2 / c$, torej:« -/
theorem priblizek_izraz (K c h a ha n V : ℝ) (hc : c ≠ 0) (e : h * a = K * ha) (eh : h = 1 * n / V) (en : a = 1 * n / V) (eha : ha = c) :
    a = h ∧ K = h ^ 2 / c := by
  obtain rfl : a = h := en.trans eh.symm
  subst eha
  exact ⟨rfl, by rw [eq_div_iff hc, ← e, sq]⟩

example := priblizek_izraz 1 1 1 1 1 1 1 one_ne_zero rfl (by norm_num) (by norm_num) rfl

/-- Iz Kₐ = [H₃O⁺]²/c sledi koren (in obratno).
trditev: KEM-SS-2/sibke-kisline-in-baze#koren
besedilo: »$$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$$« -/
theorem koren (K c h : ℝ) (hK : 0 < K) (hc : 0 < c) (hh : 0 < h) : K = h ^ 2 / c ↔ h = √(K * c) := koren_iff hK hc hh

example := koren 1 1 1 one_pos one_pos one_pos

/-- Pri deležu pod 5 % se koren od natančne rešitve razlikuje za manj kot 3 %.
trditev: KEM-SS-2/sibke-kisline-in-baze#dober-priblizek
besedilo: »Približek je dober, dokler odda proton manj kot okoli $5\,\%$ molekul.« -/
theorem dober_priblizek (K c h : ℝ) (hK : 0 < K) (hh : 0 < h) (e : h * h = K * (c - h)) (hd : h / c < 0.05) : 0.97 * √(K * c) < h ∧ h < √(K * c) :=
  priblizek hK hh e hd

example := dober_priblizek (1 / 20) 21 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem amonijak {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (ho : oh = √(1.8 / 10 ^ 5 * 0.10)) :
    |pOH oh - 2.87| < 0.005 ∧ |pH h - 11.13| < 0.005 ∧ 1.335 / 10 ^ 3 < oh ∧ oh < 1.345 / 10 ^ 3 := by
  have s := vsota14 hh hK
  have p : pOH oh = pH (1.8 / 10 ^ 5 * 0.10) / 2 := by rw [pOH_pH, ho, pH_koren (by norm_num)]
  have m := abs_lt.1 l18e6
  refine ⟨by rw [p, abs_lt]; constructor <;> linarith [m.1, m.2], by rw [abs_lt]; constructor <;> linarith [m.1, m.2], ?_, ?_⟩
  · rw [ho]; exact Real.lt_sqrt_of_sq_lt (by norm_num)
  · rw [ho]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)

/-- pomozno -/
theorem amonijak_zgled : ∃ h : ℝ, 0 < h ∧ h * √(1.8 / 10 ^ 5 * 0.10) = Kw := by
  have : 0 < √(1.8 / 10 ^ 5 * 0.10 : ℝ) := Real.sqrt_pos.2 (by norm_num)
  exact ⟨Kw / √(1.8 / 10 ^ 5 * 0.10), div_pos Kw_poz this, by field_simp⟩

/-- Šibka baza po isti poti: [OH⁻] = √(K_b c), pH = 14 − pOH; amonijak 0,10 ima pH ≈ 11,1, močna baza 13.
trditev: KEM-SS-2/sibke-kisline-in-baze#sibka-baza
besedilo: »Po isti poti dobimo $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c}$, nato pOH in $\mathrm{pH} = 14 - \mathrm{pOH}$. Čistilo za okna z $0{,}10\,\mathrm{mol/L}$ amonijaka ima zato pH okoli $11{,}1$, ne $13$ kot raztopina močne baze z enako koncentracijo.« -/
theorem sibka_baza (Kb c h oh : ℝ) (hKb : 0 < Kb) (hc : 0 < c) (hh : 0 < h) (hK : h * oh = Kw) (e : oh * oh = Kb * c) :
    oh = √(Kb * c) ∧ pH h = 14 - pOH oh ∧ (Kb = 1.8 / 10 ^ 5 → c = 0.10 → |pH h - 11.1| < 0.05) ∧ (c = 0.10 → 14 - pOH c = 13) := by
  have ho := oh_poz hh hK
  have r := (koren_iff hKb hc ho).1 (by rw [eq_div_iff hc.ne', ← e, sq])
  refine ⟨r, by linarith [vsota14 hh hK], fun k k' => ?_, fun k => ?_⟩
  · have m := abs_lt.1 (amonijak hh hK (by rw [r, k, k'])).2.1
    rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [k, pOH_pH, pH01]; norm_num

/-- Izpolnljivost pri amonijaku 0,10 mol/L. -/
theorem sibka_baza_izpolnljivo : ∃ h : ℝ, |pH h - 11.1| < 0.05 := by
  obtain ⟨h, hh, k⟩ := amonijak_zgled
  exact ⟨h, (sibka_baza (1.8 / 10 ^ 5) 0.10 h (√(1.8 / 10 ^ 5 * 0.10)) (by norm_num) (by norm_num) hh k (Real.mul_self_sqrt (by norm_num))).2.2.1 rfl rfl⟩

/-- Voda (h = oh) ima pH 7; 0,010 mol HCl v 1,0 L da pH 2.
trditev: KEM-SS-2/sibke-kisline-in-baze#voda-hcl
besedilo: »V $1{,}0\,\mathrm{L}$ čiste vode dodamo $0{,}010\,\mathrm{mol}$ $\mathrm{HCl}$: pH pade s $7$ na $2$.« -/
theorem voda_hcl (h oh h' : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (e : h = oh) (e' : h' = 0.010 / 1.0) : pH h = 7 ∧ pH h' = 2 := by
  refine ⟨(kislo hh hK).2.1.2 e, ?_⟩
  rw [e', show (0.010 / 1.0 : ℝ) = 0.010 by norm_num, pH001]

example := voda_hcl (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) 0.01 (by norm_num) (by norm_num [Kw]) rfl (by norm_num)

/-- pomozno -/
theorem pufer {K h a ha : ℝ} (hh : 0 < h) (hK : 0 < K) (hha : 0 < ha) (e : h * a = K * ha) : 0 < a ∧ h = K * (ha / a) := by
  have p : 0 < h * a := by rw [e]; positivity
  have ha' := (pos_iff_pos_of_mul_pos p).1 hh
  exact ⟨ha', by field_simp; linarith⟩

/-- Izraz za Kₐ, rešen na [H₃O⁺].
trditev: KEM-SS-2/sibke-kisline-in-baze#pufer-izraz
besedilo: »$$[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \frac{[\mathrm{HA}]}{[\mathrm{A^-}]}$$« -/
theorem pufer_izraz (K h a ha : ℝ) (ha0 : a ≠ 0) (hha : ha ≠ 0) : h = K * (ha / a) ↔ K = h * a / ha := by
  constructor <;> intro k <;> rw [k] <;> field_simp

example := pufer_izraz 1 1 1 1 one_ne_zero one_ne_zero

/-- Pri enakem razmerju je pH enak ne glede na količini; pri enakih koncentracijah je [H₃O⁺] = Kₐ in pH = pKₐ (acetatni pufer ≈ 4,7).
trditev: KEM-SS-2/sibke-kisline-in-baze#pufer-razmerje
besedilo: »pH je torej odvisen od **razmerja** med kislino in bazo, ne od njune količine. Če sta koncentraciji enaki, je $[\mathrm{H_3O^+}] = K_\mathrm{a}$ in $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. Acetatni pufer zato najbolje deluje okoli pH $4{,}7$« -/
theorem pufer_razmerje : (∀ K h h' a ha a' ha' : ℝ, 0 < K → 0 < h → 0 < h' → 0 < ha → 0 < ha' → h * a = K * ha → h' * a' = K * ha' →
      ha / a = ha' / a' → pH h = pH h') ∧
    (∀ K h x : ℝ, x ≠ 0 → h * x = K * x → h = K ∧ pH h = pH K) ∧ |pH (1.8 / 10 ^ 5) - 4.7| < 0.05 := by
  refine ⟨fun K h h' a ha a' ha' hK hh hh' h1 h2 e e' r => ?_, fun K h x hx e => ?_, ?_⟩
  · rw [(pufer hh hK h1 e).2, (pufer hh' hK h2 e').2, r]
  · have := mul_right_cancel₀ hx e
    exact ⟨this, by rw [this]⟩
  · have m := abs_lt.1 kOc
    rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := pufer_razmerje.1 1 1 1 1 1 2 2 one_pos one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razredčenje z enako prostornino: koncentraciji se razpolovita, razmerje ostane; za isto spremembo razmerja je potrebna le polovica dodane kisline.
trditev: KEM-SS-2/sibke-kisline-in-baze#pufer-redcenje
besedilo: »Obe koncentraciji se razpolovita, njuno razmerje $\dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$ pa ostane enako. Razredčen pufer pa prenese manj dodane kisline ali baze, ker ima manj delcev, ki jo prestrežejo.« -/
theorem pufer_redcenje (nha na V : ℝ) (hV : V ≠ 0) : nha / (2 * V) = nha / V / 2 ∧ na / (2 * V) = na / V / 2 ∧ (nha / (2 * V)) / (na / (2 * V)) = (nha / V) / (na / V) ∧
    ∀ x : ℝ, 0 < nha → 0 < na → 0 < x → x < na / 2 → (nha + x) / (na - x) < (nha / 2 + x) / (na / 2 - x) := by
  refine ⟨by field_simp, by field_simp, by field_simp, fun x h1 h2 hx hx' => ?_⟩
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith [mul_pos h1 hx, mul_pos h2 hx]

example := (pufer_redcenje 1 1 1 one_ne_zero).2.2.2 (1 / 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Uporabljeni formuli: obratni račun in konstanta iz ravnotežja.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-formula
besedilo: »$[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$, $K_\mathrm{a} = \dfrac{[\mathrm{H_3O^+}] \cdot [\mathrm{A^-}]}{[\mathrm{HA}]}$« -/
theorem p1_formula (K h a ha : ℝ) (hh : 0 < h) (hha : ha ≠ 0) (e : h * a = K * ha) : h = (10 : ℝ) ^ (-pH h) ∧ K = h * a / ha :=
  ⟨(pH_iff hh _).1 rfl, by rw [e]; field_simp⟩

example := p1_formula 1 1 1 1 one_pos one_ne_zero rfl

/-- [H₃O⁺] iz pH 2,88, na tri veljavne števke.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-h
besedilo: »Iz pH: $[\mathrm{H_3O^+}] = 10^{-2{,}88} \approx 1{,}32 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem p1_h (h : ℝ) (hh : 0 < h) (hp : pH h = 2.88) : h = (10 : ℝ) ^ (-2.88 : ℝ) ∧ |h - 1.32 / 10 ^ 3| < 0.005 / 10 ^ 3 := by
  have m := h288 hh hp
  refine ⟨(pH_iff hh _).1 hp, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := p1_h ((10 : ℝ) ^ (-2.88 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Toliko acetatnih ionov kot oksonijevih.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-a
besedilo: »Vsaka molekula, ki odda proton, da tudi en acetatni ion, zato $[\mathrm{A^-}] \approx 1{,}32 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem p1_a (n V h a : ℝ) (hh : h = (1 * n) / V) (ha : a = (1 * n) / V) (e : h = 1.32 / 10 ^ 3) : a = 1.32 / 10 ^ 3 := by rw [ha, ← hh, e]

example := p1_a (1.32 / 10 ^ 3) 1 (1.32 / 10 ^ 3) (1.32 / 10 ^ 3) (by norm_num) (by norm_num) rfl

/-- Cele molekule: 0,10 − 0,00132 ≈ 0,0987.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-ha
besedilo: »Cele molekule: $[\mathrm{HA}] = 0{,}10 - 0{,}00132 \approx 0{,}0987\,\mathrm{mol/L}$, ker od začetnih molekul odštejemo tiste, ki so oddale proton.« -/
theorem p1_ha (c h ha : ℝ) (hc : c = 0.10) (hh : h = 0.00132) (e : ha + h = c) : ha = 0.10 - 0.00132 ∧ |ha - 0.0987| < 0.00005 := by
  have : ha = 0.10 - 0.00132 := by linarith
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩

example := p1_ha 0.10 0.00132 0.09868 rfl rfl (by norm_num)

/-- Kₐ ≈ 1,77·10⁻⁵.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-ka
besedilo: »$K_\mathrm{a} = \dfrac{(1{,}32 \cdot 10^{-3})^2}{0{,}0987} \approx 1{,}77 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem p1_ka (K h a ha : ℝ) (e : h * a = K * ha) (hh : h = 1.32 / 10 ^ 3) (ha' : a = h) (hha : ha = 0.0987) :
    K = (1.32 / 10 ^ 3) ^ 2 / 0.0987 ∧ |K - 1.77 / 10 ^ 5| < 0.005 / 10 ^ 5 := by
  have : K = (1.32 / 10 ^ 3) ^ 2 / 0.0987 := by
    rw [eq_div_iff (by norm_num), ← hha, ← e, ha', hh]; ring
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩

example := p1_ka ((1.32 / 10 ^ 3) ^ 2 / 0.0987) (1.32 / 10 ^ 3) _ 0.0987 (by norm_num) rfl rfl rfl

/-- Tudi brez vmesnega zaokroževanja je Kₐ ≈ 1,8·10⁻⁵.
trditev: KEM-SS-2/sibke-kisline-in-baze#p1-odgovor
besedilo: »konstanta kislosti je približno $1{,}8 \cdot 10^{-5}\,\mathrm{mol/L}$, kar se ujema z vrednostjo v tabeli.« -/
theorem p1_odgovor (K h : ℝ) (hh : 0 < h) (hp : pH h = 2.88) (e : h * h = K * (0.10 - h)) : |K - 1.8 / 10 ^ 5| < 0.05 / 10 ^ 5 := by
  have m := h288 hh hp
  norm_num at m
  have d : 0 < 0.10 - h := by norm_num; linarith [m.2]
  have k : K = h * h / (0.10 - h) := by rw [e]; field_simp
  have a1 : 1.75 / 10 ^ 5 < h * h / (0.10 - h) := by rw [lt_div_iff₀ d]; norm_num at m ⊢; nlinarith [m.1, m.2]
  have a2 : h * h / (0.10 - h) < 1.85 / 10 ^ 5 := by rw [div_lt_iff₀ d]; norm_num at m ⊢; nlinarith [m.1, m.2]
  rw [k, abs_lt]
  constructor <;> linarith

/-- Izpolnljivost: h = 10^(−2,88) in ustrezna konstanta. -/
theorem p1_odgovor_izpolnljivo : ∃ K : ℝ, |K - 1.8 / 10 ^ 5| < 0.05 / 10 ^ 5 := by
  have hh : (0 : ℝ) < (10 : ℝ) ^ (-2.88 : ℝ) := by positivity
  have hp := (pH_iff hh 2.88).2 rfl
  have m := h288 hh hp
  have d : (0.10 : ℝ) - (10 : ℝ) ^ (-2.88 : ℝ) ≠ 0 := by have := m.2; norm_num at this ⊢; intro q; linarith
  exact ⟨_, p1_odgovor ((10 : ℝ) ^ (-2.88 : ℝ) * (10 : ℝ) ^ (-2.88 : ℝ) / (0.10 - (10 : ℝ) ^ (-2.88 : ℝ))) _ hh hp (by rw [div_mul_cancel₀ _ d])⟩

/-! ## Primer 2 -/

/-- Približek [HA] = c: koren in pH.
trditev: KEM-SS-2/sibke-kisline-in-baze#p2-formula
besedilo: »$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$, $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$« -/
theorem p2_formula (K c h : ℝ) (hK : 0 < K) (hc : 0 < c) (hh : 0 < h) (e : h * h = K * c) : h = √(K * c) ∧ pH h = -Real.logb 10 h :=
  ⟨(koren_iff hK hc hh).1 (by rw [eq_div_iff hc.ne', ← e, sq]), rfl⟩

example := p2_formula 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- √(1,8·10⁻⁵ · 0,50) = 3,0·10⁻³ natančno.
trditev: KEM-SS-2/sibke-kisline-in-baze#p2-h
besedilo: »$[\mathrm{H_3O^+}] \approx \sqrt{1{,}8 \cdot 10^{-5} \cdot 0{,}50} = 3{,}0 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem p2_h : √(1.8 / 10 ^ 5 * 0.50 : ℝ) = 3.0 / 10 ^ 3 := by
  rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num

/-- Preverjanje približka: 0,6 % < 5 %; koren je od natančne rešitve večji za manj kot 3 %.
trditev: KEM-SS-2/sibke-kisline-in-baze#p2-delez
besedilo: »Preverimo približek: $\dfrac{0{,}0030}{0{,}50} = 0{,}006$, to je $0{,}6\,\%$, kar je manj od $5\,\%$. Približek $[\mathrm{HA}] \approx c$ je dober.« -/
theorem p2_delez (h : ℝ) (hh : 0 < h) (e : h * h = 1.8 / 10 ^ 5 * (0.50 - h)) :
    (0.0030 / 0.50 : ℝ) = 0.006 ∧ (0.006 * 100 : ℝ) = 0.6 ∧ (0.6 : ℝ) < 5 ∧ h / 0.50 < 0.05 ∧ 0.97 * √(1.8 / 10 ^ 5 * 0.50) < h ∧ h < √(1.8 / 10 ^ 5 * 0.50) := by
  have d : h / 0.50 < 0.05 := by
    rw [div_lt_iff₀ (by norm_num)]; norm_num at e ⊢; nlinarith
  have r := priblizek (by norm_num) hh e d
  exact ⟨by norm_num, by norm_num, by norm_num, d, r.1, r.2⟩

/-- pomozno -/
theorem resitev (K c : ℝ) (hK : 0 < K) (hc : 0 < c) : ∃ h : ℝ, 0 < h ∧ h * h = K * (c - h) := by
  have p : 0 < K * K + 4 * K * c := by positivity
  have s := Real.mul_self_sqrt p.le
  have g : K < √(K * K + 4 * K * c) := by
    apply Real.lt_sqrt_of_sq_lt; nlinarith [mul_pos hK hc]
  exact ⟨(√(K * K + 4 * K * c) - K) / 2, by linarith, by nlinarith⟩

/-- Izpolnljivost: ravnotežna enačba ima pozitivno rešitev. -/
theorem p2_delez_izpolnljivo : ∃ h : ℝ, h / 0.50 < 0.05 := by
  obtain ⟨h, hh, e⟩ := resitev (1.8 / 10 ^ 5) 0.50 (by norm_num) (by norm_num)
  exact ⟨h, (p2_delez h hh e).2.2.2.1⟩

/-- pH = −log(3,0·10⁻³) ≈ 2,52.
trditev: KEM-SS-2/sibke-kisline-in-baze#p2-ph
besedilo: »$\mathrm{pH} = -\log(3{,}0 \cdot 10^{-3}) \approx 2{,}52$.« -/
theorem p2_ph : |-Real.logb 10 (3.0 / 10 ^ 3) - 2.52| < 0.005 := l0030

/-- pH 2,52; močna kislina enake koncentracije bi imela pH ≈ 0,30.
trditev: KEM-SS-2/sibke-kisline-in-baze#p2-odgovor
besedilo: »pH raztopine je $2{,}52$. Kot močna kislina bi imela pH $0{,}30$.« -/
theorem p2_odgovor : |pH (√(1.8 / 10 ^ 5 * 0.50)) - 2.52| < 0.005 ∧ |pH 0.50 - 0.30| < 0.005 := ⟨by rw [p2_h]; exact l0030, l050⟩

/-! ## Primer 3 -/

/-- Pufer: koncentraciji sta n/V; x molov dodane kisline pretvori x molov A⁻ v HA.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-formula
besedilo: »$[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$; dodani $\mathrm{H_3O^+}$ pretvori $\mathrm{A^-}$ v $\mathrm{HA}$.« -/
theorem p3_formula (K h nha na x V : ℝ) (hK : 0 < K) (hh : 0 < h) (hV : 0 < V) (hx : 0 ≤ x) (hha : 0 < nha) (e : h * ((na - x) / V) = K * ((nha + x) / V)) :
    0 < na - x ∧ h = K * (((nha + x) / V) / ((na - x) / V)) ∧ h = K * ((nha + x) / (na - x)) := by
  have r := pufer hh hK (by positivity) e
  have p : 0 < na - x := (div_pos_iff_of_pos_right hV).1 r.1
  exact ⟨p, r.2, by rw [r.2]; field_simp⟩

example := p3_formula 1 2 1 2 1 1 one_pos two_pos one_pos zero_le_one one_pos (by norm_num)

/-- Pred dodatkom: 1,8·10⁻⁵ · 0,10/0,18 = 1,0·10⁻⁵ in pH = 5,00, oboje natančno.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-pred
besedilo: »Pred dodatkom: $[\mathrm{H_3O^+}] = 1{,}8 \cdot 10^{-5} \cdot \dfrac{0{,}10}{0{,}18} = 1{,}0 \cdot 10^{-5}\,\mathrm{mol/L}$, torej $\mathrm{pH} = 5{,}00$.« -/
theorem p3_pred (h : ℝ) (e : h * 0.18 = 1.8 / 10 ^ 5 * 0.10) : h = 1.8 / 10 ^ 5 * (0.10 / 0.18) ∧ h = 1.0 / 10 ^ 5 ∧ pH h = 5.00 := by
  have k : h = 1.0 / 10 ^ 5 := by norm_num at e ⊢; linarith
  refine ⟨by rw [k]; norm_num, k, ?_⟩
  rw [k, show (1.0 / 10 ^ 5 : ℝ) = 10 ^ (-5 : ℤ) by norm_num, pH_pot]; norm_num

example := p3_pred (1 / 10 ^ 5) (by norm_num)

/-- Dodatek 0,010 mol kisline: acetata 0,17, ocetne kisline 0,11.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-dodatek
besedilo: »Dodana kislina reagira z acetatom: $n(\mathrm{A^-}) = 0{,}18 - 0{,}010 = 0{,}17\,\mathrm{mol}$ in $n(\mathrm{HA}) = 0{,}10 + 0{,}010 = 0{,}11\,\mathrm{mol}$.« -/
theorem p3_dodatek (a a' ha ha' : ℝ) (h1 : a = 0.18) (h2 : ha = 0.10) (e : a' + 0.010 = a) (s : a' + ha' = a + ha) :
    a' = 0.18 - 0.010 ∧ (0.18 - 0.010 : ℝ) = 0.17 ∧ ha' = 0.10 + 0.010 ∧ (0.10 + 0.010 : ℝ) = 0.11 := by
  refine ⟨by linarith, by norm_num, by linarith, by norm_num⟩

example := p3_dodatek 0.18 0.17 0.10 0.11 rfl rfl (by norm_num) (by norm_num)

/-- Po dodatku: ≈ 1,16·10⁻⁵, pH ≈ 4,93.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-po
besedilo: »Po dodatku: $[\mathrm{H_3O^+}] = 1{,}8 \cdot 10^{-5} \cdot \dfrac{0{,}11}{0{,}17} \approx 1{,}16 \cdot 10^{-5}\,\mathrm{mol/L}$, torej $\mathrm{pH} \approx 4{,}93$.« -/
theorem p3_po (h : ℝ) (e : h * 0.17 = 1.8 / 10 ^ 5 * 0.11) : h = 1.8 / 10 ^ 5 * (0.11 / 0.17) ∧ |h - 1.16 / 10 ^ 5| < 0.005 / 10 ^ 5 ∧ |pH h - 4.93| < 0.005 := by
  have k : h = 1.8 / 10 ^ 5 * (0.11 / 0.17) := by
    rw [← mul_div_assoc, eq_div_iff (by norm_num)]; exact e
  exact ⟨k, by rw [k, abs_lt]; norm_num, by rw [k]; exact lpo⟩

example := p3_po (1.8 / 10 ^ 5 * (0.11 / 0.17)) (by norm_num)

/-- V 1,0 L vode ostane vseh 0,010 mol H₃O⁺: pH 2,00.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-voda
besedilo: »$[\mathrm{H_3O^+}] = 0{,}010\,\mathrm{mol/L}$, $\mathrm{pH} = 2{,}00$.« -/
theorem p3_voda (h : ℝ) (e : h = 0.010 / 1.0) : h = 0.010 ∧ pH h = 2.00 := by
  have k : h = 0.010 := by rw [e]; norm_num
  exact ⟨k, by rw [k, pH001]; norm_num⟩

example := p3_voda 0.010 (by norm_num)

/-- Kopel: s 5,00 na ≈ 4,93; voda: s 7 na 2.
trditev: KEM-SS-2/sibke-kisline-in-baze#p3-odgovor
besedilo: »pH kopeli je $5{,}00$ in se po dodatku zniža le na $4{,}93$. V vodi bi isti dodatek pH znižal s $7$ na $2$.« -/
theorem p3_odgovor (h h' v oh v' : ℝ) (e : h * 0.18 = 1.8 / 10 ^ 5 * 0.10) (e' : h' * (0.18 - 0.010) = 1.8 / 10 ^ 5 * (0.10 + 0.010))
    (hv : 0 < v) (hK : v * oh = Kw) (hn : v = oh) (ev : v' = 0.010 / 1.0) : pH h = 5.00 ∧ |pH h' - 4.93| < 0.005 ∧ pH v = 7 ∧ pH v' = 2 :=
  ⟨(p3_pred h e).2.2, (p3_po h' (by norm_num at e' ⊢; linarith)).2.2, (voda_hcl v oh v' hv hK hn ev).1, (voda_hcl v oh v' hv hK hn ev).2⟩

example := p3_odgovor (1 / 10 ^ 5) (1.8 / 10 ^ 5 * (0.11 / 0.17)) (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Kw]) rfl
  (by norm_num)

/-! ## Primer 4 -/

/-- Razmerje baze in kisline iz ravnotežja.
trditev: KEM-SS-2/sibke-kisline-in-baze#p4-formula
besedilo: »$\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \dfrac{K_\mathrm{a}}{[\mathrm{H_3O^+}]}$« -/
theorem p4_formula (K h a ha : ℝ) (hh : h ≠ 0) (hha : ha ≠ 0) : a / ha = K / h ↔ h * a = K * ha := by
  rw [div_eq_div_iff hha hh, mul_comm a]

example := p4_formula 1 1 1 1 one_ne_zero one_ne_zero

/-- [H₃O⁺] iz pH 4,50, na tri veljavne števke.
trditev: KEM-SS-2/sibke-kisline-in-baze#p4-h
besedilo: »$[\mathrm{H_3O^+}] = 10^{-4{,}50} \approx 3{,}16 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem p4_h (h : ℝ) (hh : 0 < h) (hp : pH h = 4.50) : h = (10 : ℝ) ^ (-4.50 : ℝ) ∧ |h - 3.16 / 10 ^ 5| < 0.005 / 10 ^ 5 := by
  have m := h450 hh hp
  refine ⟨(pH_iff hh _).1 hp, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := p4_h ((10 : ℝ) ^ (-4.50 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Razmerje ≈ 0,57 in acetat 0,057; acetata je manj kot kisline natanko tedaj, ko je pH pod pKₐ.
trditev: KEM-SS-2/sibke-kisline-in-baze#p4-resitev
besedilo: »$\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \dfrac{1{,}8 \cdot 10^{-5}}{3{,}16 \cdot 10^{-5}} \approx 0{,}57$, zato $[\mathrm{A^-}] = 0{,}57 \cdot 0{,}10\,\mathrm{mol/L} = 0{,}057\,\mathrm{mol/L}$. Acetata je manj kot kisline, ker je želeni pH nižji od $\mathrm{p}K_\mathrm{a} = 4{,}74$.« -/
theorem p4_resitev : |(1.8 / 10 ^ 5) / (3.16 / 10 ^ 5) - (0.57 : ℝ)| < 0.005 ∧ (0.57 * 0.10 : ℝ) = 0.057 ∧ |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 ∧ 4.50 < pH (1.8 / 10 ^ 5) ∧
    ∀ K h a ha : ℝ, 0 < K → 0 < h → 0 < ha → h * a = K * ha → (a < ha ↔ pH h < pH K) := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, kOc, by linarith [(abs_lt.1 kOc).1], fun K h a ha hK hh hha e => ?_⟩
  rw [pH_lt hh hK]
  constructor <;> intro k
  · by_contra q
    have : h * a < K * ha := mul_lt_mul' (not_lt.1 q) k (pufer hh hK hha e).1.le hK
    linarith
  · by_contra q
    have : K * ha < h * a := mul_lt_mul k (not_lt.1 q) hha hh.le
    linarith

example := p4_resitev.2.2.2.2 1 2 1 2 one_pos two_pos two_pos (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Račun kot za močno kislino da pH 1,00, s Kₐ pa ≈ 2,9.
trditev: KEM-SS-2/sibke-kisline-in-baze#napaka-mocna
besedilo: »Učenec za kis z $0{,}10\,\mathrm{mol/L}$ zapiše $[\mathrm{H_3O^+}] = c$ in dobi pH $1{,}00$. To velja le, če odda proton vsaka molekula. Pri šibki kislini uporabi $K_\mathrm{a}$: pH je okoli $2{,}9$« -/
theorem napaka_mocna : pH 0.10 = 1.00 ∧ |pH (√(1.8 / 10 ^ 5 * 0.10)) - 2.9| < 0.05 := by
  have m := abs_lt.1 l18e6
  refine ⟨by rw [pH01]; norm_num, ?_⟩
  rw [pH_koren (by norm_num), abs_lt]; constructor <;> linarith [m.1, m.2]

/-- V izrazu je kvadrat, zato je [H₃O⁺] koren; K·c je (pri K·c < 1) manjši in ni rešitev.
trditev: KEM-SS-2/sibke-kisline-in-baze#napaka-koren
besedilo: »Na levi je kvadrat, zato moraš koreniti.« -/
theorem napaka_koren (K c h : ℝ) (hK : 0 < K) (hc : 0 < c) (hh : 0 < h) (h1 : K * c < 1) (e : K = h ^ 2 / c) : h = √(K * c) ∧ K * c < h := by
  have r := (koren_iff hK hc hh).1 e
  refine ⟨r, ?_⟩
  rw [r]
  apply Real.lt_sqrt_of_sq_lt
  have := mul_pos hK hc
  nlinarith

example := napaka_koren (1 / 4) 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Konstanta iz ravnotežja; večja Kₐ ⇔ manjši pKₐ, pri isti koncentraciji večji delež.
trditev: KEM-SS-2/sibke-kisline-in-baze#povzetek-ka
besedilo: »$K_\mathrm{a} = \dfrac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$; večja $K_\mathrm{a}$ (manjši $\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$) pomeni močnejšo kislino« -/
theorem povzetek_ka (K K' c h h' : ℝ) (hK : 0 < K) (hK' : 0 < K') (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K' * (c - h')) :
    K = h * h / (c - h) ∧ (K < K' ↔ pH K' < pH K) ∧ (K < K' → h / c < h' / c) := by
  have d := delez hK hh e
  have p : c - h ≠ 0 := by have := d.2.1; intro q; linarith
  exact ⟨by rw [e]; field_simp, (pH_lt hK' hK).symm, fun k => (mocnejsa hK k hh hh' e e').2.1⟩

example := (povzetek_ka (1 / 6) (4 / 5) 7 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Koren velja (z napako pod 3 %), če je delež pod 5 %; račun je isti za kislino (h, Kₐ) in bazo ([OH⁻], K_b).
trditev: KEM-SS-2/sibke-kisline-in-baze#povzetek-koren
besedilo: »pH šibke kisline: $[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$, če odda proton manj kot okoli $5\,\%$ molekul. Za šibko bazo enako s $K_\mathrm{b}$ in $[\mathrm{OH^-}]$.« -/
theorem povzetek_koren (Ka Kb c h oh : ℝ) (hK : 0 < Ka) (hK' : 0 < Kb) (hh : 0 < h) (ho : 0 < oh) (e : h * h = Ka * (c - h)) (e' : oh * oh = Kb * (c - oh))
    (d : h / c < 0.05) (d' : oh / c < 0.05) : (0.97 * √(Ka * c) < h ∧ h < √(Ka * c)) ∧ 0.97 * √(Kb * c) < oh ∧ oh < √(Kb * c) :=
  ⟨priblizek hK hh e d, priblizek hK' ho e' d'⟩

example := povzetek_koren (1 / 20) (1 / 20) 21 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ob razredčenju delež naraste, [H₃O⁺] se zmanjša, pH naraste.
trditev: KEM-SS-2/sibke-kisline-in-baze#povzetek-redcenje
besedilo: »Ob razredčenju delež molekul, ki oddajo proton, naraste, $[\mathrm{H_3O^+}]$ pa se vseeno zmanjša, zato pH naraste.« -/
theorem povzetek_redcenje (K c c' h h' : ℝ) (hK : 0 < K) (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K * (c' - h')) (hc : c' < c) :
    h / c < h' / c' ∧ h' < h ∧ pH h < pH h' := redcenje_delez.2 K c c' h h' hK hh hh' e e' hc

example := povzetek_redcenje (1 / 2) 10 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pufer: izraz, enaki koncentraciji, razredčenje ne spremeni razmerja.
trditev: KEM-SS-2/sibke-kisline-in-baze#povzetek-pufer
besedilo: »pH pufra: $[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$; pri enakih koncentracijah je $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. Razredčenje pH skoraj ne spremeni.« -/
theorem povzetek_pufer (K h a ha : ℝ) (hK : 0 < K) (hh : 0 < h) (hha : 0 < ha) (e : h * a = K * ha) :
    h = K * (ha / a) ∧ (ha = a → pH h = pH K) ∧ ∀ k : ℝ, 0 < k → pH (K * ((ha / k) / (a / k))) = pH h := by
  have r := pufer hh hK hha e
  refine ⟨r.2, fun q => ?_, fun k hk => ?_⟩
  · rw [r.2, q, div_self r.1.ne', mul_one]
  · rw [div_div_div_cancel_right₀ hk.ne', ← r.2]

example := (povzetek_pufer 1 1 1 1 one_pos one_pos one_pos rfl).2.1 rfl

/-- S pufrom se pH premakne s 5,00 na ≈ 4,93.
trditev: KEM-SS-2/sibke-kisline-in-baze#blazilnik
besedilo: »pH se premakne s $5{,}00$ na $4{,}93$.« -/
theorem blazilnik (h h' : ℝ) (e : h * 0.18 = 1.8 / 10 ^ 5 * 0.10) (e' : h' * 0.17 = 1.8 / 10 ^ 5 * 0.11) : pH h = 5.00 ∧ |pH h' - 4.93| < 0.005 :=
  ⟨(p3_pred h e).2.2, (p3_po h' e').2.2⟩

example := blazilnik (1 / 10 ^ 5) (1.8 / 10 ^ 5 * (0.11 / 0.17)) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Pri enaki koncentraciji manjša Kₐ: manj H₃O⁺, višji pH.
trditev: KEM-SS-2/sibke-kisline-in-baze#k1-manjsa
besedilo: »Manjša $K_\mathrm{a}$ pomeni šibkejšo kislino, manj $\mathrm{H_3O^+}$ in višji pH.« -/
theorem k1_manjsa (K K' c h h' : ℝ) (hK : 0 < K) (hKK : K < K') (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K' * (c - h')) :
    h < h' ∧ h / c < h' / c ∧ pH h' < pH h := mocnejsa hK hKK hh hh' e e'

example := k1_manjsa (1 / 6) (4 / 5) 7 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri isti koncentraciji različni konstanti dasta različen pH.
trditev: KEM-SS-2/sibke-kisline-in-baze#k1-enaka
besedilo: »Pri šibkih kislinah pH ni določen le s koncentracijo, ampak tudi s $K_\mathrm{a}$.« -/
theorem k1_enaka (K K' c h h' : ℝ) (hK : 0 < K) (hK' : 0 < K') (hn : K ≠ K') (hh : 0 < h) (hh' : 0 < h') (e : h * h = K * (c - h)) (e' : h' * h' = K' * (c - h')) :
    pH h ≠ pH h' := by
  rcases lt_or_gt_of_ne hn with k | k
  · exact (mocnejsa hK k hh hh' e e').2.2.ne'
  · exact (mocnejsa hK' k hh' hh e' e).2.2.ne

example := k1_enaka (1 / 6) (4 / 5) 7 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- HF (6,8·10⁻⁴) in ocetna kislina (1,8·10⁻⁵) enake koncentracije.
trditev: KEM-SS-2/sibke-kisline-in-baze#k1-razlaga
besedilo: »$\mathrm{HF}$ ima večjo $K_\mathrm{a}$, zato odda proton večji delež molekul, $[\mathrm{H_3O^+}]$ je večja in pH nižji.« -/
theorem k1_razlaga (c h h' : ℝ) (hh : 0 < h) (hh' : 0 < h') (e : h * h = 1.8 / 10 ^ 5 * (c - h)) (e' : h' * h' = 6.8 / 10 ^ 4 * (c - h')) :
    (1.8 / 10 ^ 5 : ℝ) < 6.8 / 10 ^ 4 ∧ h / c < h' / c ∧ h < h' ∧ pH h' < pH h := by
  have k : (1.8 / 10 ^ 5 : ℝ) < 6.8 / 10 ^ 4 := by norm_num
  have r := mocnejsa (by norm_num) k hh hh' e e'
  exact ⟨k, r.2.1, r.1, r.2.2⟩

/-- Izpolnljivost pri c = 0,10. -/
theorem k1_razlaga_izpolnljivo : ∃ h h' : ℝ, pH h' < pH h := by
  obtain ⟨h, hh, e⟩ := resitev (1.8 / 10 ^ 5) 0.10 (by norm_num) (by norm_num)
  obtain ⟨h', hh', e'⟩ := resitev (6.8 / 10 ^ 4) 0.10 (by norm_num) (by norm_num)
  exact ⟨h, h', (k1_razlaga 0.10 h h' hh hh' e e').2.2.2⟩

/-- Večja Kₐ da manjši pKₐ, kot več H₃O⁺ da manjši pH.
trditev: KEM-SS-2/sibke-kisline-in-baze#k2-pka
besedilo: »$\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$: večja $K_\mathrm{a}$ da manjši $\mathrm{p}K_\mathrm{a}$, tako kot več $\mathrm{H_3O^+}$ da manjši pH.« -/
theorem k2_pka (K K' : ℝ) (hK : 0 < K) (k : K < K') : pH K = -Real.logb 10 K ∧ pH K' < pH K := ⟨rfl, (pH_lt (hK.trans k) hK).2 k⟩

example := k2_pka 1 2 one_pos one_lt_two

/-- pomozno -/
theorem mravlj : √(1.8 / 10 ^ 4 * 0.20 : ℝ) = 6.0 / 10 ^ 3 := by
  rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num

/-- 0,70 je pH močne kisline, ne mravljinčne.
trditev: KEM-SS-2/sibke-kisline-in-baze#k3-mocna
besedilo: »To je pH močne kisline, $-\log 0{,}20$. Mravljinčna kislina je šibka, odda proton le majhen delež molekul.« -/
theorem k3_mocna : |-Real.logb 10 0.20 - 0.70| < 0.005 ∧ pH 0.20 ≠ pH (√(1.8 / 10 ^ 4 * 0.20)) := by
  refine ⟨l020, ?_⟩
  rw [mravlj]; intro k
  have a := abs_lt.1 l020
  have b := abs_lt.1 l6e3
  linarith [a.2, b.1]

/-- 4,44 dobiš brez korena.
trditev: KEM-SS-2/sibke-kisline-in-baze#k3-koren
besedilo: »Tako dobiš, če pozabiš koreniti: $-\log(1{,}8 \cdot 10^{-4} \cdot 0{,}20)$.« -/
theorem k3_koren : |-Real.logb 10 (1.8 / 10 ^ 4 * 0.20) - 4.44| < 0.005 ∧ pH (1.8 / 10 ^ 4 * 0.20) ≠ pH (√(1.8 / 10 ^ 4 * 0.20)) := by
  have e : (1.8 / 10 ^ 4 * 0.20 : ℝ) = 3.6 / 10 ^ 5 := by norm_num
  rw [mravlj, e]
  refine ⟨l36e5, fun k => ?_⟩
  have a := abs_lt.1 l36e5
  have b := abs_lt.1 l6e3
  linarith [a.1, b.2]

/-- 3,74 je pKₐ; pH je odvisen še od koncentracije.
trditev: KEM-SS-2/sibke-kisline-in-baze#k3-pka
besedilo: »To je $\mathrm{p}K_\mathrm{a}$, ne pH. pH je odvisen tudi od koncentracije.« -/
theorem k3_pka : |pH (1.8 / 10 ^ 4) - 3.74| < 0.005 ∧ ∀ K c c' : ℝ, 0 < K → 0 < c' → c' < c → pH (√(K * c)) < pH (√(K * c')) := by
  refine ⟨kMr, fun K c c' hK hc k => ?_⟩
  have p : 0 < K * c' := by positivity
  have q : K * c' < K * c := mul_lt_mul_of_pos_left k hK
  exact (pH_lt (Real.sqrt_pos.2 (p.trans q)) (Real.sqrt_pos.2 p)).2 (Real.sqrt_lt_sqrt p.le q)

example := k3_pka.2 1 2 1 one_pos one_pos one_lt_two

/-- Koren je natančno 6,0·10⁻³, pH ≈ 2,22.
trditev: KEM-SS-2/sibke-kisline-in-baze#k3-razlaga
besedilo: »$[\mathrm{H_3O^+}] \approx \sqrt{1{,}8 \cdot 10^{-4} \cdot 0{,}20} = 6{,}0 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} = -\log(6{,}0 \cdot 10^{-3}) \approx 2{,}22$.« -/
theorem k3_razlaga : √(1.8 / 10 ^ 4 * 0.20 : ℝ) = 6.0 / 10 ^ 3 ∧ |-Real.logb 10 (6.0 / 10 ^ 3) - 2.22| < 0.005 := ⟨mravlj, l6e3⟩

/-- Pravilno: koren √(1,8·10⁻⁷) ≈ 4,2·10⁻⁴, pH ≈ 3,37 (Anin račun 6,74 je brez korena).
trditev: KEM-SS-2/sibke-kisline-in-baze#k4-razlaga
besedilo: »Iz $K_\mathrm{a} \approx [\mathrm{H_3O^+}]^2/c$ sledi $[\mathrm{H_3O^+}] \approx \sqrt{1{,}8 \cdot 10^{-7}} \approx 4{,}2 \cdot 10^{-4}\,\mathrm{mol/L}$ in $\mathrm{pH} \approx 3{,}37$.« -/
theorem k4_razlaga (h : ℝ) (hh : 0 < h) (e : 1.8 / 10 ^ 5 = h ^ 2 / 0.010) :
    h = √(1.8 / 10 ^ 7) ∧ |h - 4.2 / 10 ^ 4| < 0.05 / 10 ^ 4 ∧ |pH h - 3.37| < 0.005 ∧ |pH (1.8 / 10 ^ 7) - 6.74| < 0.01 := by
  have r := (koren_iff (by norm_num) (by norm_num) hh).1 e
  rw [show (1.8 / 10 ^ 5 * 0.010 : ℝ) = 1.8 / 10 ^ 7 by norm_num] at r
  have m := abs_lt.1 l18e7
  have a : 4.15 / 10 ^ 4 < h := by rw [r]; exact Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : h < 4.25 / 10 ^ 4 := by rw [r]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨r, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num at a b ⊢ <;> linarith
  · rw [r, pH_koren (by norm_num), abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := k4_razlaga (√(1.8 / 10 ^ 7)) (Real.sqrt_pos.2 (by norm_num)) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- 2,87 je pOH amonijaka, pH = 14 − pOH je drugačen.
trditev: KEM-SS-2/sibke-kisline-in-baze#k6-poh
besedilo: »To je pOH. pH je $14 - \mathrm{pOH}$.« -/
theorem k6_poh (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (ho : oh = √(1.8 / 10 ^ 5 * 0.10)) : |pOH oh - 2.87| < 0.005 ∧ pH h = 14 - pOH oh ∧ pH h ≠ pOH oh := by
  have r := amonijak hh hK ho
  have a := abs_lt.1 r.1
  have b := abs_lt.1 r.2.1
  exact ⟨r.1, by linarith [vsota14 hh hK], fun k => by linarith [a.2, b.1]⟩

/-- Izpolnljivost: raztopina s tako koncentracijo OH⁻ obstaja. -/
theorem k6_poh_izpolnljivo : ∃ h oh : ℝ, |pOH oh - 2.87| < 0.005 ∧ pH h ≠ pOH oh := by
  obtain ⟨h, hh, k⟩ := amonijak_zgled
  have r := k6_poh h _ hh k rfl
  exact ⟨h, _, r.1, r.2.2⟩

/-- 13,00 bi dala močna baza; [OH⁻] amonijaka ni 0,10, ampak koren.
trditev: KEM-SS-2/sibke-kisline-in-baze#k6-mocna
besedilo: »Amonijak je šibka baza: $[\mathrm{OH^-}]$ ni enaka koncentraciji baze, ampak $\sqrt{K_\mathrm{b} \cdot c}$.« -/
theorem k6_mocna (oh : ℝ) (ho : 0 < oh) (e : oh * oh = 1.8 / 10 ^ 5 * 0.10) : 14 - pOH 0.10 = 13.00 ∧ oh ≠ 0.10 ∧ oh = √(1.8 / 10 ^ 5 * 0.10) := by
  refine ⟨by rw [pOH_pH, pH01]; norm_num, fun k => by rw [k] at e; norm_num at e, ?_⟩
  exact (koren_iff (by norm_num) (by norm_num) ho).1 (by rw [eq_div_iff (by norm_num), ← e, sq])

example := k6_mocna (√(1.8 / 10 ^ 5 * 0.10)) (Real.sqrt_pos.2 (by norm_num)) (Real.mul_self_sqrt (by norm_num))

/-- Amonijak 0,10: [OH⁻] ≈ 1,34·10⁻³, pOH ≈ 2,87, pH ≈ 11,13.
trditev: KEM-SS-2/sibke-kisline-in-baze#k6-razlaga
besedilo: »$[\mathrm{OH^-}] \approx \sqrt{1{,}8 \cdot 10^{-5} \cdot 0{,}10} \approx 1{,}34 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 2{,}87$, $\mathrm{pH} = 14 - 2{,}87 \approx 11{,}13$.« -/
theorem k6_razlaga (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (ho : oh = √(1.8 / 10 ^ 5 * 0.10)) :
    |oh - 1.34 / 10 ^ 3| < 0.005 / 10 ^ 3 ∧ |pOH oh - 2.87| < 0.005 ∧ pH h = 14 - pOH oh ∧ (14 - 2.87 : ℝ) = 11.13 ∧ |pH h - 11.13| < 0.005 := by
  have r := amonijak hh hK ho
  refine ⟨?_, r.1, by linarith [vsota14 hh hK], by norm_num, r.2.1⟩
  have a := r.2.2
  rw [abs_lt]; constructor <;> norm_num at a ⊢ <;> linarith [a.1, a.2]

/-- Izpolnljivost: raztopina s tako koncentracijo OH⁻ obstaja. -/
theorem k6_razlaga_izpolnljivo : ∃ h : ℝ, |pH h - 11.13| < 0.005 := by
  obtain ⟨h, hh, k⟩ := amonijak_zgled
  exact ⟨h, (k6_razlaga h _ hh k rfl).2.2.2.2⟩

/-- pomozno -/
theorem pufer44 {h : ℝ} (e : h * 0.10 = 1.8 / 10 ^ 5 * 0.20) : h = 3.6 / 10 ^ 5 := by norm_num at e ⊢; linarith

/-- Z obrnjenim razmerjem dobiš ≈ 5,05; pravi izraz ima kislino v števcu.
trditev: KEM-SS-2/sibke-kisline-in-baze#k7-obrnjeno
besedilo: »Razmerje si obrnil: $[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$, kislina je v števcu.« -/
theorem k7_obrnjeno (h : ℝ) (e : h * 0.10 = 1.8 / 10 ^ 5 * 0.20) :
    |pH (1.8 / 10 ^ 5 * (0.10 / 0.20)) - 5.05| < 0.005 ∧ h = 1.8 / 10 ^ 5 * (0.20 / 0.10) ∧ pH h ≠ pH (1.8 / 10 ^ 5 * (0.10 / 0.20)) := by
  have k := pufer44 e
  have a := abs_lt.1 l09
  have b := abs_lt.1 l36e5
  refine ⟨l09, by rw [k]; norm_num, fun q => ?_⟩
  rw [k] at q; linarith [a.1, b.2]

example := k7_obrnjeno (3.6 / 10 ^ 5) (by norm_num)

/-- 4,74 je pKₐ; tak pH ima pufer natanko pri enakih koncentracijah.
trditev: KEM-SS-2/sibke-kisline-in-baze#k7-pka
besedilo: »To je $\mathrm{p}K_\mathrm{a}$. Enak pH bi imel pufer le pri enakih koncentracijah kisline in baze.« -/
theorem k7_pka : |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 ∧ ∀ K h a ha : ℝ, 0 < K → 0 < h → 0 < ha → h * a = K * ha → (pH h = pH K ↔ ha = a) := by
  refine ⟨kOc, fun K h a ha hK hh hha e => ?_⟩
  rw [pH_inj hh hK]
  constructor <;> intro k
  · rw [k] at e; exact (mul_left_cancel₀ hK.ne' e).symm
  · rw [← k] at e; exact mul_right_cancel₀ hha.ne' e

example := k7_pka.2 1 1 1 1 one_pos one_pos one_pos rfl

/-- 3,6·10⁻⁵ (natančno), pH ≈ 4,44, pod pKₐ.
trditev: KEM-SS-2/sibke-kisline-in-baze#k7-razlaga
besedilo: »$[\mathrm{H_3O^+}] = 1{,}8 \cdot 10^{-5} \cdot \dfrac{0{,}20}{0{,}10} = 3{,}6 \cdot 10^{-5}\,\mathrm{mol/L}$, $\mathrm{pH} = -\log(3{,}6 \cdot 10^{-5}) \approx 4{,}44$. Kisline je več, zato je pH pod $\mathrm{p}K_\mathrm{a}$.« -/
theorem k7_razlaga (h : ℝ) (e : h * 0.10 = 1.8 / 10 ^ 5 * 0.20) :
    h = 1.8 / 10 ^ 5 * (0.20 / 0.10) ∧ h = 3.6 / 10 ^ 5 ∧ |-Real.logb 10 (3.6 / 10 ^ 5) - 4.44| < 0.005 ∧ (0.10 : ℝ) < 0.20 ∧ pH h < pH (1.8 / 10 ^ 5) := by
  have k := pufer44 e
  refine ⟨by rw [k]; norm_num, k, l36e5, by norm_num, ?_⟩
  rw [k]; exact (pH_lt (by norm_num) (by norm_num)).2 (by norm_num)

example := k7_razlaga (3.6 / 10 ^ 5) (by norm_num)

/-- Več H₃O⁺ (6 ionov proti 1 v isti prostornini) pomeni nižji pH.
trditev: KEM-SS-2/sibke-kisline-in-baze#k8-ph
besedilo: »Ker je v Y več ionov $\mathrm{H_3O^+}$, ima Y nižji pH.« -/
theorem k8_ph (V : ℝ) (hV : 0 < V) : pH (6 / V) < pH (1 / V) := (pH_lt (by positivity) (by positivity)).2 (div_lt_div_of_pos_right (by norm_num) hV)

example := k8_ph 1 one_pos

end Evklid.Lekcije.KEM_SS_2.SibkeKislineInBaze
