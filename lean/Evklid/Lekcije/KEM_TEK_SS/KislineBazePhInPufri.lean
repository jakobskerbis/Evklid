/-
vir: content/lessons/KEM-TEK-SS/kisline-baze-ph-in-pufri.md
sha256: 71081e1f9f9592f032dff232c96cd6c07b4b99bd590c0ccb4f1efbcec0433d3f
Model: koncentracije (mol/L), množine (mol; pri titraciji mmol in mL) in mase (g) so realna števila, enote so izpuščene; pH = −log₁₀[H₃O⁺], pOH = −log₁₀[OH⁻],
pKₐ = −log₁₀Kₐ. Predpostavke: kislina se ohrani (`a + ha = c`), na vsak H₃O⁺ nastane en A⁻ (`h = a`, ioni iz vode so zanemarjeni); močna kislina: `ha = 0` (`Mocna`), šibka:
Kₐ = h·a/ha (`Sibka`); Kw = 10⁻¹⁴ (25 °C). V pufru sta množini A⁻ in HA dani, prostornina je skupna (`Pufer`). Dodani H₃O⁺ v celoti pretvori A⁻ v HA, dodani OH⁻ pa HA v A⁻
(1 : 1). V točki ekvivalence je [OH⁻] = √(K_b·c) pri izračunu pH; da je pH nad 7, sledi brez te
formule iz ohranitve naboja in snovi. Zaokrožene vrednosti (tudi pri »=«) so dokazane z mejo pol enote zadnjega mesta. pH ocetne kisline 2,87 in 3,37 je iz
približka √(Kₐ·c); natančna rešitev iste enačbe da 2,875 in 3,381, kar je dokazano posebej (odmik pod 0,01 oziroma 0,015).
Ni v Leanu: katere kisline so močne, da reakcije potečejo, vrednosti konstant in meritve pH (podatki), meja 5 % in območje pKₐ ± 1 kot dogovora, potek krivulje med
izračunanimi točkami in za točko ekvivalence, indikatorji, »približno 7,00« za čisto vodo, kri, akvarij in senzorji, zakaj HCl ob primesi spremeni pH bolj (opis), risbe, simulacija, vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.KislineBazePhInPufri

open Real (logb)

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
theorem log_pH (x : ℝ) : logb 10 x = -pH x := by unfold pH; ring

/-- Meji za koren.
pomozno -/
theorem koren_m {l u x : ℝ} (hl : 0 ≤ l) (hu : 0 < u) (h1 : l ^ 2 < x) (h2 : x < u ^ 2) : l < √x ∧ √x < u :=
  ⟨(Real.lt_sqrt hl).2 h1, (Real.sqrt_lt' hu).2 h2⟩

/-- pomozno -/
theorem pH_med {x l u t d : ℝ} (hl : 0 < l) (h1 : l < x) (h2 : x < u) (hL : |pH l - t| < d) (hU : |pH u - t| < d) : |pH x - t| < d := by
  have a := (pH_lt (hl.trans h1) hl).2 h1
  have b := (pH_lt (hl.trans (h1.trans h2)) (hl.trans h1)).2 h2
  rw [abs_lt] at *; constructor <;> linarith [hL.1, hL.2, hU.1, hU.2]

/-! ## Model kisline v vodi -/

/-- Močna kislina: h = [H₃O⁺], nedisociirane ni. -/
def Mocna (c h : ℝ) : Prop := ∃ a ha : ℝ, h = a ∧ a + ha = c ∧ ha = 0

/-- Šibka kislina s konstanto K v ravnotežju. -/
def Sibka (K c h : ℝ) : Prop := ∃ a ha : ℝ, 0 < h ∧ 0 < ha ∧ h = a ∧ a + ha = c ∧ K = h * a / ha

/-- pomozno -/
theorem mocna_iff {c h : ℝ} : Mocna c h ↔ h = c := by
  constructor
  · rintro ⟨a, ha, h1, h2, h3⟩; linarith
  · rintro rfl; exact ⟨h, 0, rfl, by ring, rfl⟩

/-- pomozno -/
theorem sibka_iff {K c h : ℝ} : Sibka K c h ↔ 0 < h ∧ h < c ∧ K = h ^ 2 / (c - h) := by
  constructor
  · rintro ⟨a, ha, h1, h2, h3, h4, h5⟩
    have e : ha = c - h := by linarith
    subst h3; subst e
    exact ⟨h1, by linarith, by rw [h5]; ring⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h, c - h, h1, by linarith, rfl, by ring, by rw [h3]; ring⟩

/-- pomozno -/
theorem sibka_mul {K c h : ℝ} (s : Sibka K c h) : 0 < h ∧ h < c ∧ 0 < K ∧ h * h = K * (c - h) := by
  obtain ⟨h1, h2, h3⟩ := sibka_iff.1 s
  have p : 0 < c - h := by linarith
  refine ⟨h1, h2, by rw [h3]; positivity, ?_⟩
  rw [h3, div_mul_cancel₀ _ p.ne']; ring

/-- pomozno -/
theorem sibka_obstaja {K c : ℝ} (hK : 0 < K) (hc : 0 < c) : Sibka K c ((-K + √(K ^ 2 + 4 * (K * c))) / 2) := by
  have p : 0 < K * c := mul_pos hK hc
  have s := Real.sq_sqrt (show 0 ≤ K ^ 2 + 4 * (K * c) by positivity)
  obtain ⟨r1, r2⟩ := koren_m (l := K) (u := K + 2 * c) (x := K ^ 2 + 4 * (K * c)) hK.le (by linarith) (by linarith) (by nlinarith [mul_pos hc hc])
  generalize √(K ^ 2 + 4 * (K * c)) = r at *
  refine sibka_iff.2 ⟨by linarith, by linarith, ?_⟩
  rw [eq_div_iff (by linarith)]; nlinarith

/-- Meji za [H₃O⁺] iz ravnotežne enačbe.
pomozno -/
theorem sibka_m {K c h l u : ℝ} (s : Sibka K c h) (hu : 0 < u) (h1 : l * l < K * (c - l)) (h2 : K * (c - u) < u * u) : l < h ∧ h < u := by
  obtain ⟨a, b, k, e⟩ := sibka_mul s
  constructor
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self a.le q
    have := mul_le_mul_of_nonneg_left (show c - l ≤ c - h by linarith) k.le
    linarith
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self hu.le q
    have := mul_le_mul_of_nonneg_left (show c - h ≤ c - u by linarith) k.le
    linarith

/-- pomozno -/
theorem ocetna_m {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : 1.33 / 10 ^ 3 < x ∧ x < 1.335 / 10 ^ 3 :=
  sibka_m s (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ocetna_m' {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.010 x) : 4.15 / 10 ^ 4 < x ∧ x < 4.16 / 10 ^ 4 :=
  sibka_m s (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem hf_m {x : ℝ} (s : Sibka (6.8 / 10 ^ 4) 0.10 x) : 7.9 / 10 ^ 3 < x ∧ x < 7.92 / 10 ^ 3 :=
  sibka_m s (by norm_num) (by norm_num) (by norm_num)

/-! ## Izračunani logaritmi -/

/-- pomozno -/
theorem kOc_m : |pH (1.8) - (-0.2552)| < 0.001 := by
  have h1 := pH_sp (1.8) 43 (-11) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.8) 51 (-13) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem kOc : |pH (1.8 / 10 ^ 5) - 4.7448| < 0.001 := by
  have h := abs_lt.1 kOc_m
  have e := pH_pot 5
  rw [show ((10 : ℝ) ^ (5 : ℤ)) = 10 ^ 5 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lo1_m : |pH (1.33) - (-0.13)| < 0.0099 := by
  have h1 := pH_sp (1.33) 8 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.33) 33 (-4) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lo1 : |pH (1.33 / 10 ^ 3) - 2.87| < 0.0099 := by
  have h := abs_lt.1 lo1_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lo2_m : |pH (1.335) - (-0.13)| < 0.0099 := by
  have h1 := pH_sp (1.335) 15 (-2) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.335) 8 (-1) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lo2 : |pH (1.335 / 10 ^ 3) - 2.87| < 0.0099 := by
  have h := abs_lt.1 lo2_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lo3_m : |pH (4.15) - (-0.63)| < 0.015 := by
  have h1 := pH_sp (4.15) 8 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (4.15) 13 (-8) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lo3 : |pH (4.15 / 10 ^ 4) - 3.37| < 0.015 := by
  have h := abs_lt.1 lo3_m
  have e := pH_pot 4
  rw [show ((10 : ℝ) ^ (4 : ℤ)) = 10 ^ 4 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lo4_m : |pH (4.16) - (-0.63)| < 0.015 := by
  have h1 := pH_sp (4.16) 8 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (4.16) 13 (-8) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lo4 : |pH (4.16 / 10 ^ 4) - 3.37| < 0.015 := by
  have h := abs_lt.1 lo4_m
  have e := pH_pot 4
  rw [show ((10 : ℝ) ^ (4 : ℤ)) = 10 ^ 4 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lhf_m : |pH (6.8) - (-0.8325)| < 0.001 := by
  have h1 := pH_sp (6.8) 6 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (6.8) 95 (-79) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lhf : |pH (6.8 / 10 ^ 4) - 3.1675| < 0.001 := by
  have h := abs_lt.1 lhf_m
  have e := pH_pot 4
  rw [show ((10 : ℝ) ^ (4 : ℤ)) = 10 ^ 4 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lh1_m : |pH (7.9) - (-0.9)| < 0.005 := by
  have h1 := pH_sp (7.9) 10 (-9) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (7.9) 29 (-26) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lh1 : |pH (7.9 / 10 ^ 3) - 2.10| < 0.005 := by
  have h := abs_lt.1 lh1_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem lh2_m : |pH (7.92) - (-0.9)| < 0.005 := by
  have h1 := pH_sp (7.92) 10 (-9) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (7.92) 29 (-26) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem lh2 : |pH (7.92 / 10 ^ 3) - 2.10| < 0.005 := by
  have h := abs_lt.1 lh2_m
  have e := pH_pot 3
  rw [show ((10 : ℝ) ^ (3 : ℤ)) = 10 ^ 3 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem l316 : |pH (3.16) - (-0.5)| < 0.005 := by
  have h1 := pH_sp (3.16) 2 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (3.16) 101 (-50) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l911 : |pH (0.09/0.11) - (0.0871)| < 0.002 := by
  have h1 := pH_sp (0.09/0.11) 23 (2) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.09/0.11) 34 (3) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l2 : |pH (1.00/0.50) - (-0.30103)| < 0.001 := by
  have h1 := pH_sp (1.00/0.50) 53 (-16) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.00/0.50) 103 (-31) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l15 : |pH (0.90/0.60) - (-0.1761)| < 0.001 := by
  have h1 := pH_sp (0.90/0.60) 17 (-3) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.90/0.60) 57 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l15a : |pH (1.5) - (-0.1761)| < 0.001 := by
  have h1 := pH_sp (1.5) 17 (-3) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.5) 57 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l0575 : |pH (0.0730/0.127) - (0.2405)| < 0.002 := by
  have h1 := pH_sp (0.0730/0.127) 25 (6) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0730/0.127) 29 (7) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l53_m : |pH (5.6) - (-0.7482)| < 0.001 := by
  have h1 := pH_sp (5.6) 139 (-104) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (5.6) 91 (-68) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l53 : |pH (5.6 / 10 ^ 10) - 9.2518| < 0.001 := by
  have h := abs_lt.1 l53_m
  have e := pH_pot 10
  rw [show ((10 : ℝ) ^ (10 : ℤ)) = 10 ^ 10 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem l005 : |pH (0.0500) - (1.301)| < 0.001 := by
  have h1 := pH_sp (0.0500) 103 (134) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0500) 53 (69) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l002 : |pH (0.020) - (1.699)| < 0.001 := by
  have h1 := pH_sp (0.020) 53 (90) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.020) 103 (175) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l0375 : |pH (0.0375) - (1.426)| < 0.001 := by
  have h1 := pH_sp (0.0375) 47 (67) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0375) 61 (87) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem pH01 : pH 0.10 = 1 := by
  rw [show (0.10 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pH_pot]; norm_num

/-- pomozno -/
theorem pH001 : pH 0.010 = 2 := by
  rw [show (0.010 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, pH_pot]; norm_num

/-- pomozno -/
theorem prib1 : |pH (√(1.8 / 10 ^ 5 * 0.10)) - 2.87| < 0.005 := by
  have k := abs_lt.1 kOc
  rw [pH_koren (by norm_num), pH_mul (by norm_num) (by norm_num), pH01, abs_lt]; constructor <;> linarith [k.1, k.2]

/-- pomozno -/
theorem prib2 : |pH (√(1.8 / 10 ^ 5 * 0.010)) - 3.37| < 0.005 := by
  have k := abs_lt.1 kOc
  rw [pH_koren (by norm_num), pH_mul (by norm_num) (by norm_num), pH001, abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Pri deležu pod 5 % je √(K c) prevelik za manj kot 3 %.
pomozno -/
theorem priblizek_p {K c h : ℝ} (s : Sibka K c h) (hd : h / c < 0.05) : 0.97 * √(K * c) < h ∧ h < √(K * c) := by
  obtain ⟨hh, hc', hK, e⟩ := sibka_mul s
  have hc : 0 < c := hh.trans hc'
  have hd' : h < 0.05 * c := (div_lt_iff₀ hc).1 hd
  have p : 0 < K * c := mul_pos hK hc
  have r := Real.mul_self_sqrt p.le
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
theorem alfa1 {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : |x / 0.10 - 0.013| < 0.0005 := by
  have m := ocetna_m s
  norm_num at m ⊢
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

/-- pomozno -/
theorem alfa2 {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.010 x) : |x / 0.010 - 0.042| < 0.0005 := by
  have m := ocetna_m' s
  norm_num at m ⊢
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

/-- pomozno -/
theorem s1 : Sibka (1.8 / 10 ^ 5) 0.10 ((-(1.8 / 10 ^ 5) + √((1.8 / 10 ^ 5) ^ 2 + 4 * ((1.8 / 10 ^ 5) * 0.10))) / 2) := sibka_obstaja (by norm_num) (by norm_num)
/-- pomozno -/
theorem s2 : Sibka (1.8 / 10 ^ 5) 0.010 ((-(1.8 / 10 ^ 5) + √((1.8 / 10 ^ 5) ^ 2 + 4 * ((1.8 / 10 ^ 5) * 0.010))) / 2) := sibka_obstaja (by norm_num) (by norm_num)
/-- pomozno -/
theorem s3 : Sibka (6.8 / 10 ^ 4) 0.10 ((-(6.8 / 10 ^ 4) + √((6.8 / 10 ^ 4) ^ 2 + 4 * ((6.8 / 10 ^ 4) * 0.10))) / 2) := sibka_obstaja (by norm_num) (by norm_num)

/-! ## Razlaga 1 in 2: močna in šibka kislina -/

/-- Močna kislina 0,10 mol/L.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#hcl
besedilo: »Za HCl s koncentracijo $0{,}10\,\mathrm{mol/L}$ je $\mathrm{pH} = 1{,}00$« -/
theorem hcl {h : ℝ} (m : Mocna 0.10 h) : h = 0.10 ∧ pH h = 1 := by
  rw [mocna_iff] at m; subst m; exact ⟨rfl, pH01⟩

example := hcl (mocna_iff.2 rfl)

/-- Tabela začetek, sprememba, ravnotežje: iz ohranitve in Kₐ = h·a/ha sledi K = x²/(c − x), in obratno (za 0 < x < c).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#tabela
besedilo: »Na začetku je kisline $c$, ionov nič. Disociira $x$ kisline, nastane $x$ ionov $\mathrm{H_3O^+}$ in $x$ ionov $\mathrm{A^-}$. V ravnotežju velja $K_\mathrm{a} = \dfrac{x^2}{c - x}$« -/
theorem tabela {K c x : ℝ} : Sibka K c x ↔ 0 < x ∧ x < c ∧ K = x ^ 2 / (c - x) := sibka_iff

/-- Če je disociiranih manj kot 5 %, se √(K·c) od [H₃O⁺] razlikuje za manj kot 3 % (približek je malo prevelik).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#priblizek
besedilo: »$$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$$« -/
theorem priblizek {K c x : ℝ} (s : Sibka K c x) (hd : x / c < 0.05) : 0.97 * √(K * c) < x ∧ x < √(K * c) := priblizek_p s hd

example := priblizek s1 (by have := abs_lt.1 (alfa1 s1); linarith [this.2])

/-- pomozno -/
theorem pkOc : |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 := by
  have k := pH_zg 1.8 98 (-25) (by norm_num) (by norm_num) (by norm_num)
  have l := abs_lt.1 kOc
  have e := pH_pot 5
  rw [show ((10 : ℝ) ^ (5 : ℤ)) = 10 ^ 5 by norm_num] at e
  have d : pH (1.8 / 10 ^ 5) = pH 1.8 - pH (10 ^ 5) := pH_div (by norm_num) (by norm_num)
  rw [abs_lt]; constructor
  · linarith [l.1]
  · rw [d, e]; norm_num at k ⊢; linarith

/-- Ocetna kislina 0,10 mol/L: pKₐ ≈ 4,74; po približku pH ≈ 2,87; natančna rešitev x ravnotežne enačbe se od 1,3·10⁻³ razlikuje za manj kot 0,05·10⁻³, njen pH od 2,87 za manj kot
0,01, delež je 1,3 % (α = x/c).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#ocetna
besedilo: »Za ocetno kislino ($K_\mathrm{a} = 1{,}8 \cdot 10^{-5}$, $\mathrm{p}K_\mathrm{a} = 4{,}74$) s koncentracijo $0{,}10\,\mathrm{mol/L}$ je $[\mathrm{H_3O^+}] \approx 1{,}3 \cdot 10^{-3}\,\mathrm{mol/L}$ in $\mathrm{pH} \approx 2{,}87$. Disociiranih je le $1{,}3\,\%$ molekul. Temu deležu rečemo **stopnja disociacije** $\alpha = \dfrac{x}{c}$.« -/
theorem ocetna {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : |pH (1.8 / 10 ^ 5) - 4.74| < 0.005 ∧ |√(1.8 / 10 ^ 5 * 0.10) - 1.3 / 10 ^ 3| < 0.05 / 10 ^ 3 ∧
    |pH (√(1.8 / 10 ^ 5 * 0.10)) - 2.87| < 0.005 ∧ |x - 1.3 / 10 ^ 3| < 0.05 / 10 ^ 3 ∧ |pH x - 2.87| < 0.01 ∧ |x / 0.10 - 0.013| < 0.0005 := by
  have k := abs_lt.1 kOc
  have m := ocetna_m s
  have r := koren_m (l := 1.34 / 10 ^ 3) (u := 1.35 / 10 ^ 3) (x := 1.8 / 10 ^ 5 * 0.10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨pkOc, ?_, prib1, ?_, ?_, alfa1 s⟩
  · rw [abs_lt]; constructor <;> linarith [r.1, r.2]
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · exact (pH_med (by norm_num) m.1 m.2 lo1 lo2).trans (by norm_num)

example := ocetna s1

/-- Vrstica preglednice pri 0,10 mol/L.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#tab-koncentracija
besedilo: »| $[\mathrm{H_3O^+}]$ pri $0{,}10\,\mathrm{mol/L}$ | $0{,}10\,\mathrm{mol/L}$ | $1{,}3 \cdot 10^{-3}\,\mathrm{mol/L}$ |« -/
theorem tab_koncentracija {h x : ℝ} (m : Mocna 0.10 h) (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : h = 0.10 ∧ |x - 1.3 / 10 ^ 3| < 0.05 / 10 ^ 3 :=
  ⟨mocna_iff.1 m, (ocetna s).2.2.2.1⟩

example := tab_koncentracija (mocna_iff.2 rfl) s1

/-- Vrstica preglednice: pH pri 0,10 mol/L (ocetna kislina po približku).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#tab-ph-01
besedilo: »| pH pri $0{,}10\,\mathrm{mol/L}$ | $1{,}00$ | $2{,}87$ |« -/
theorem tab_ph_01 {h : ℝ} (m : Mocna 0.10 h) : pH h = 1 ∧ |pH (√(1.8 / 10 ^ 5 * 0.10)) - 2.87| < 0.005 := ⟨(hcl m).2, prib1⟩

example := tab_ph_01 (mocna_iff.2 rfl)

/-- Vrstica preglednice: pH pri 0,010 mol/L (ocetna kislina po približku; natančna rešitev se razlikuje za manj kot 0,015).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#tab-ph-001
besedilo: »| pH pri $0{,}010\,\mathrm{mol/L}$ | $2{,}00$ | $3{,}37$ |« -/
theorem tab_ph_001 {h x : ℝ} (m : Mocna 0.010 h) (s : Sibka (1.8 / 10 ^ 5) 0.010 x) : pH h = 2 ∧ |pH (√(1.8 / 10 ^ 5 * 0.010)) - 3.37| < 0.005 ∧ |pH x - 3.37| < 0.015 := by
  have k := ocetna_m' s
  rw [mocna_iff] at m; subst m
  exact ⟨pH001, prib2, pH_med (by norm_num) k.1 k.2 lo3 lo4⟩

example := tab_ph_001 (mocna_iff.2 rfl) s2

/-- Pri desetkrat manjši koncentraciji.
pomozno -/
theorem redcenje_p {K c h h' : ℝ} (s : Sibka K c h) (s' : Sibka K (c / 10) h') : h / 10 < h' ∧ h' < h ∧ h / c < h' / (c / 10) := by
  obtain ⟨a, b, k, e⟩ := sibka_mul s
  obtain ⟨a', b', -, e'⟩ := sibka_mul s'
  have hc : 0 < c := a.trans b
  have q1 : h / 10 < h' := by
    by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self a'.le q
    have := mul_le_mul_of_nonneg_left (show c / 10 - h / 10 ≤ c / 10 - h' by linarith) k.le
    have : 0 < h * h := mul_pos a a
    nlinarith
  refine ⟨q1, ?_, ?_⟩
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self a.le q
    have := mul_lt_mul_of_pos_left (show c / 10 - h' < c - h by linarith) k
    linarith
  · rw [div_lt_div_iff₀ hc (by positivity)]; nlinarith

/-- Splošno za vsako šibko kislino: √(K·c/10) je √10-krat manjši (√10 ≈ 3,16), pH približka zraste za natanko 1/2 (log 3,16 ≈ 0,50); natančno: [H₃O⁺] se manj kot desetkrat zmanjša in
stopnja disociacije zraste, pri ocetni kislini z 1,3 % na 4,2 %.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#redcenje
besedilo: »Če je $c$ 10-krat manjša, je $[\mathrm{H_3O^+}]$ manjša le $\sqrt{10} \approx 3{,}16$-krat, pH pa zraste za $\log 3{,}16 \approx 0{,}50$. Ravnotežje se ob redčenju premakne v desno: disociira večji delež molekul ($\alpha$ zraste z $1{,}3\,\%$ na $4{,}2\,\%$) in delno nadomesti izgubljene ione.« -/
theorem redcenje {K c h h' x x' : ℝ} (s : Sibka K c h) (s' : Sibka K (c / 10) h') (o : Sibka (1.8 / 10 ^ 5) 0.10 x) (o' : Sibka (1.8 / 10 ^ 5) 0.010 x') :
    √(K * (c / 10)) = √(K * c) / √10 ∧ |√10 - 3.16| < 0.005 ∧ pH (√(K * (c / 10))) = pH (√(K * c)) + 1 / 2 ∧ |logb 10 3.16 - 0.50| < 0.005 ∧
    h / 10 < h' ∧ h' < h ∧ h / c < h' / (c / 10) ∧ |x / 0.10 - 0.013| < 0.0005 ∧ |x' / 0.010 - 0.042| < 0.0005 := by
  obtain ⟨a, b, k, -⟩ := sibka_mul s
  have hc : 0 < c := a.trans b
  have p : 0 < K * c := mul_pos k hc
  have r := koren_m (l := 3.16) (u := 3.163) (x := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have l := abs_lt.1 l316
  have w := redcenje_p s s'
  have t : pH 10 = -1 := by have := pH_pot 1; norm_num at this; exact this
  refine ⟨?_, ?_, ?_, ?_, w.1, w.2.1, w.2.2, alfa1 o, alfa2 o'⟩
  · rw [← Real.sqrt_div p.le]; congr 1; ring
  · rw [abs_lt]; constructor <;> linarith [r.1, r.2]
  · rw [pH_koren (by positivity), pH_koren p, show K * (c / 10) = K * c / 10 by ring, pH_div p (by norm_num), t]; ring
  · rw [log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := redcenje s1 (by rw [show ((0.10 : ℝ) / 10) = 0.010 by norm_num]; exact s2) s1 s2

/-! ## Razlaga 3: konjugirani pari -/

/-- pomozno -/
theorem konjugirani_p {h a ha oh Ka Kb K : ℝ} (hh : 0 < h) (ha0 : 0 < a) (hha : 0 < ha) (eA : Ka = h * a / ha) (eB : Kb = ha * oh / a) (eW : K = h * oh) : Ka * Kb = K := by
  rw [eA, eB, eW]; field_simp

/-- Kₐ = [H₃O⁺][A⁻]/[HA] in K_b = [HA][OH⁻]/[A⁻] (A⁻ kot baza) dasta produkt [H₃O⁺][OH⁻].
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#konjugirani
besedilo: »$$K_\mathrm{a} \cdot K_\mathrm{b} = K_\mathrm{w}$$« -/
theorem konjugirani {h a ha oh Ka Kb K : ℝ} (hh : 0 < h) (ha0 : 0 < a) (hha : 0 < ha) (eA : Ka = h * a / ha) (eB : Kb = ha * oh / a) (eW : K = h * oh) : Ka * Kb = K :=
  konjugirani_p hh ha0 hha eA eB eW

example := konjugirani (h := 2) (a := 3) (ha := 5) (oh := 7) (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl

/-- pH + pOH = 14 pri 25 °C in K_b acetata.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#ph-poh
besedilo: »Z oznako $\mathrm{pOH} = -\log [\mathrm{OH^-}]$ iz tega sledi $\mathrm{pH} + \mathrm{pOH} = 14{,}00$. Acetatni ion je torej šibka baza s $K_\mathrm{b} = \dfrac{1{,}0 \cdot 10^{-14}}{1{,}8 \cdot 10^{-5}} \approx 5{,}6 \cdot 10^{-10}$« -/
theorem ph_poh {h oh Kb : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (hb : 1.8 / 10 ^ 5 * Kb = Kw) : pH h + pOH oh = 14 ∧ Kb = (1.0 / 10 ^ 14) / (1.8 / 10 ^ 5) ∧
    |Kb - 5.6 / 10 ^ 10| < 0.05 / 10 ^ 10 := by
  have e : Kb = (1.0 / 10 ^ 14) / (1.8 / 10 ^ 5) := by rw [eq_div_iff (by norm_num), mul_comm, hb, Kw]; norm_num
  exact ⟨vsota14 hh hK, e, by rw [e, abs_lt]; constructor <;> norm_num⟩

example := ph_poh (h := 1) (oh := Kw) (Kb := Kw / (1.8 / 10 ^ 5)) one_pos (one_mul _) (by field_simp)

/-! ## Razlaga 4: pufer -/

/-- Pufer: množini A⁻ (`a`) in HA (`b`) v prostornini V, pKₐ = pK, ravnotežna [H₃O⁺] = h. -/
def Pufer (pK V a b h : ℝ) : Prop := 0 < h ∧ 0 < V ∧ 0 < a ∧ 0 < b ∧ pK = pH (h * (a / V) / (b / V))

/-- pomozno -/
theorem hh_p {pK V a b h : ℝ} (p : Pufer pK V a b h) : pH h = pK + logb 10 (a / b) := by
  obtain ⟨h1, h2, h3, h4, e⟩ := p
  rw [e, show h * (a / V) / (b / V) = h * (a / b) by field_simp, pH_mul h1 (by positivity), log_pH]; ring

/-- pomozno -/
theorem pufer_obstaja (pK V a b : ℝ) (hV : 0 < V) (ha : 0 < a) (hb : 0 < b) : Pufer pK V a b ((10 : ℝ) ^ (-(pK + logb 10 (a / b)))) := by
  have p : (0 : ℝ) < (10 : ℝ) ^ (-(pK + logb 10 (a / b))) := Real.rpow_pos_of_pos (by norm_num) _
  refine ⟨p, hV, ha, hb, ?_⟩
  have e := (pH_iff p (pK + logb 10 (a / b))).2 rfl
  rw [show ∀ h : ℝ, h * (a / V) / (b / V) = h * (a / b) by intro h; field_simp, pH_mul p (by positivity), e, log_pH]; ring

/-- Dodana močna kislina (n molov H₃O⁺): vsak ion pretvori en A⁻ v HA, skupna množina se ohrani. -/
def PoKislini (n a b a' b' : ℝ) : Prop := b' = b + n ∧ a' + b' = a + b
/-- Dodana močna baza (n molov OH⁻): vsak ion pretvori eno HA v A⁻, skupna množina se ohrani. -/
def PoBazi (n a b a' b' : ℝ) : Prop := a' = a + n ∧ a' + b' = a + b

/-- pomozno -/
theorem poKislini_iff {n a b a' b' : ℝ} : PoKislini n a b a' b' ↔ a' = a - n ∧ b' = b + n := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨h2, by linarith⟩
/-- pomozno -/
theorem poBazi_iff {n a b a' b' : ℝ} : PoBazi n a b a' b' ↔ a' = a + n ∧ b' = b - n := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩

/-- 0,010 mol HCl v 1,0 L vode: pH 2,00; v pufru z 0,10 mol obeh ostane 0,11 mol kisline in 0,09 mol acetata.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#pufer-voda
besedilo: »Reakcija poteče do konca, HCl je omejitveni reaktant. Ostane $0{,}11\,\mathrm{mol}$ kisline in $0{,}09\,\mathrm{mol}$ acetata.« -/
theorem pufer_voda {a' b' : ℝ} (p : PoKislini 0.010 0.10 0.10 a' b') : b' = 0.11 ∧ a' = 0.09 ∧ pH (0.010 / 1.0) = 2 := by
  obtain ⟨h1, h2⟩ := poKislini_iff.1 p
  refine ⟨by rw [h2]; norm_num, by rw [h1]; norm_num, ?_⟩
  rw [show (0.010 / 1.0 : ℝ) = 0.010 by norm_num, pH001]

example := pufer_voda (poKislini_iff.2 ⟨rfl, rfl⟩)

/-- Henderson-Hasselbalchova enačba iz izraza za Kₐ (množini v skupni prostornini).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#henderson
besedilo: »$$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$$« -/
theorem henderson {pK V a b h : ℝ} (p : Pufer pK V a b h) : pH h = pK + logb 10 (a / b) := hh_p p

example := henderson (pufer_obstaja 4.74 1 0.10 0.10 (by norm_num) (by norm_num) (by norm_num))

/-- Namesto množin smemo koncentracije; pred dodatkom 4,74, po dodatku 4,65; sprememba 0,09, v vodi (s 7 na 2) 5 enot.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#pufer-hcl
besedilo: »Ker sta obe snovi v isti prostornini, lahko namesto množin vstaviš koncentracije. Za naš pufer: pred dodatkom je $\mathrm{pH} = 4{,}74$, po dodatku pa $\mathrm{pH} = 4{,}74 + \log \frac{0{,}09}{0{,}11} \approx 4{,}65$. Sprememba je $0{,}09$ namesto $5$ enot.« -/
theorem pufer_hcl {V a b h h1 h2 a' b' : ℝ} (p : Pufer 4.74 V a b h) (p1 : Pufer 4.74 1.0 0.10 0.10 h1) (d : PoKislini 0.010 0.10 0.10 a' b') (p2 : Pufer 4.74 1.0 a' b' h2) :
    pH h = 4.74 + logb 10 ((a / V) / (b / V)) ∧ pH h1 = 4.74 ∧ pH h2 = 4.74 + logb 10 (0.09 / 0.11) ∧ |pH h2 - 4.65| < 0.005 ∧ |pH h1 - pH h2 - 0.09| < 0.005 ∧
    7 - pH 0.010 = 5 := by
  obtain ⟨e1, e2⟩ := poKislini_iff.1 d
  have l := abs_lt.1 l911
  have q1 := hh_p p1
  have q2 := hh_p p2
  rw [div_self (by norm_num), Real.logb_one, add_zero] at q1
  rw [e1, e2, show ((0.10 : ℝ) - 0.010) / (0.10 + 0.010) = 0.09 / 0.11 by norm_num] at q2
  refine ⟨?_, q1, q2, ?_, ?_, by rw [pH001]; norm_num⟩
  · rw [hh_p p, div_div_div_cancel_right₀ p.2.1.ne']
  · rw [q2, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [q1, q2, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := pufer_hcl (pufer_obstaja 4.74 1 1 2 (by norm_num) (by norm_num) (by norm_num)) (pufer_obstaja 4.74 1.0 0.10 0.10 (by norm_num) (by norm_num) (by norm_num))
  (poKislini_iff.2 ⟨rfl, rfl⟩) (pufer_obstaja 4.74 1.0 (0.10 - 0.010) (0.10 + 0.010) (by norm_num) (by norm_num) (by norm_num))

/-- Redčenje z 1 L na 10 L: množini ostaneta, zato je pH pufra spet 4,74; pri sami šibki kislini (približek) pH zraste za 1/2.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#pufer-redcenje
besedilo: »Obe množini ostaneta enaki, razmerje $\frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$ je še vedno $1$, zato je pH spet $4{,}74$. Pri šibki kislini brez baze bi pH ob takem redčenju zrasel za $0{,}5$.« -/
theorem pufer_redcenje {n h h' K c : ℝ} (p : Pufer 4.74 1 n n h) (p' : Pufer 4.74 10 n n h') (hK : 0 < K) (hc : 0 < c) : n / n = 1 ∧ pH h = 4.74 ∧ pH h' = 4.74 ∧
    pH (√(K * (c / 10))) = pH (√(K * c)) + 0.5 := by
  have t : pH 10 = -1 := by have := pH_pot 1; norm_num at this; exact this
  have e : n / n = 1 := div_self p.2.2.1.ne'
  have q := hh_p p
  have q' := hh_p p'
  rw [e, Real.logb_one, add_zero] at q q'
  refine ⟨e, q, q', ?_⟩
  rw [pH_koren (by positivity), pH_koren (by positivity), show K * (c / 10) = K * c / 10 by ring, pH_div (by positivity) (by norm_num), t]; ring

example := pufer_redcenje (pufer_obstaja 4.74 1 1 1 (by norm_num) (by norm_num) (by norm_num)) (pufer_obstaja 4.74 10 1 1 (by norm_num) (by norm_num) (by norm_num)) one_pos one_pos

/-! ## Razlaga 5: titracija -/

/-- Začetek titracije: 0,100 mol/L (ocetna kislina po približku, 2,87 zaokroženo na 2,9).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#zacetek
besedilo: »HCl ima $\mathrm{pH} = 1{,}00$, ocetna kislina okoli $2{,}9$« -/
theorem zacetek {h : ℝ} (m : Mocna 0.10 h) : pH h = 1 ∧ |pH (√(1.8 / 10 ^ 5 * 0.10)) - 2.9| < 0.05 := by
  have k := abs_lt.1 prib1
  exact ⟨(hcl m).2, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := zacetek (mocna_iff.2 rfl)

/-- Titracija 25,0 mL kisline 0,100 mol/L z NaOH 0,100 mol/L: množini (mmol) sta enaki natanko pri 12,5 mL, tedaj je pH = pKₐ.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#polovicna
besedilo: »Pri polovični nevtralizaciji ($12{,}5\,\mathrm{mL}$) sta $n(\mathrm{A^-})$ in $n(\mathrm{HA})$ enaki, zato je $\mathrm{pH} = \mathrm{p}K_\mathrm{a} = 4{,}74$« -/
theorem polovicna {v a b V h : ℝ} (d : PoBazi (0.100 * v) 0 (0.100 * 25.0) a b) : (a = b ↔ v = 12.5) ∧ (v = 12.5 → Pufer 4.74 V a b h → pH h = 4.74) := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have q : a = b ↔ v = 12.5 := by rw [e1, e2]; constructor <;> intro k <;> linarith
  refine ⟨q, fun k p => ?_⟩
  have e := hh_p p
  rwa [q.2 k, div_self p.2.2.2.1.ne', Real.logb_one, add_zero] at e

example := (polovicna (v := 12.5) (a := 0.100 * 12.5) (b := 0.100 * 12.5) (V := 37.5) (poBazi_iff.2 (by constructor <;> norm_num))).2 rfl
  (pufer_obstaja 4.74 37.5 (0.100 * 12.5) (0.100 * 12.5) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem acetat : |√(5.6 / 10 ^ 10 * 0.0500) - 5.3 / 10 ^ 6| < 0.05 / 10 ^ 6 ∧ |pOH (√(5.6 / 10 ^ 10 * 0.0500)) - 5.28| < 0.005 := by
  have r := koren_m (l := 5.27 / 10 ^ 6) (u := 5.33 / 10 ^ 6) (x := 5.6 / 10 ^ 10 * 0.0500) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := abs_lt.1 l53
  have k' := abs_lt.1 l005
  constructor
  · rw [abs_lt]; constructor <;> linarith [r.1, r.2]
  · rw [pOH_pH, pH_koren (by norm_num), pH_mul (by norm_num) (by norm_num), abs_lt]; constructor <;> linarith [k.1, k.2, k'.1, k'.2]

/-- Točka ekvivalence: pri HCl (ostane NaCl) je zaradi električne nevtralnosti [H₃O⁺] = [OH⁻], zato pH 7. Pri ocetni kislini je acetata toliko, kolikor je bilo kisline, v dvakratni
prostornini; [OH⁻], pOH in pH iz √(K_b·c).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#ekvivalenca
besedilo: »Pri HCl ostane le NaCl, $\mathrm{pH} = 7{,}00$. Pri ocetni kislini ostane acetat s koncentracijo $0{,}0500\,\mathrm{mol/L}$ (prostornina se je podvojila). Acetat je šibka baza: $[\mathrm{OH^-}] = \sqrt{5{,}6 \cdot 10^{-10} \cdot 0{,}0500} \approx 5{,}3 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5{,}28$ in $\mathrm{pH} \approx 8{,}72$« -/
theorem ekvivalenca {h oh na cl h' v a b : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (nevtralno : h + na = oh + cl) (enako : na = cl)
    (d : PoBazi (0.100 * v) 0 (0.100 * 25.0) a b) (vsa : b = 0) (hh' : 0 < h') (hK' : h' * √(5.6 / 10 ^ 10 * 0.0500) = Kw) :
    pH h = 7 ∧ v = 25 ∧ a / (25.0 + v) = 0.0500 ∧ |√(5.6 / 10 ^ 10 * 0.0500) - 5.3 / 10 ^ 6| < 0.05 / 10 ^ 6 ∧ |pOH (√(5.6 / 10 ^ 10 * 0.0500)) - 5.28| < 0.005 ∧
    |pH h' - 8.72| < 0.005 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have ev : v = 25 := by linarith
  have k := abs_lt.1 l53
  have k' := abs_lt.1 l005
  have w := vsota14 hh' hK'
  refine ⟨(kislo hh hK).2.1.2 (by linarith), ev, by rw [e1, ev]; norm_num, acetat.1, acetat.2, ?_⟩
  rw [pOH_pH, pH_koren (by norm_num), pH_mul (by norm_num) (by norm_num)] at w
  rw [abs_lt]; constructor <;> linarith [k.1, k.2, k'.1, k'.2]

/-- pomozno -/
theorem k7 : ((10 : ℝ) ^ (-7 : ℤ)) * (10 : ℝ) ^ (-7 : ℤ) = Kw := by rw [← zpow_add₀ (by norm_num), Kw]; norm_num

example := ekvivalenca (na := 1) (cl := 1) (v := 25) (a := 2.5) (b := 0) (h' := Kw / √(5.6 / 10 ^ 10 * 0.0500)) (zpow_pos (by norm_num) (-7)) k7 rfl rfl
  (poBazi_iff.2 (by constructor <;> norm_num)) rfl (div_pos Kw_poz (Real.sqrt_pos.2 (by norm_num))) (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by norm_num)).ne')

/-! ## Primer 1: HF -/

/-- Obrazec primera: K = x²/(c − x) za x = [H₃O⁺].
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-obrazec
besedilo: »$K_\mathrm{a} = \dfrac{x^2}{c - x}$« -/
theorem p1_obrazec {K c x : ℝ} (s : Sibka K c x) : K = x ^ 2 / (c - x) := (sibka_iff.1 s).2.2

example := p1_obrazec s3

/-- Približek 8,2·10⁻³ je 8,2 % od c, več kot 5 %.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-priblizek
besedilo: »$x \approx \sqrt{6{,}8 \cdot 10^{-4} \cdot 0{,}10} \approx 8{,}2 \cdot 10^{-3}$, torej $8{,}2 \cdot 10^{-3}\,\mathrm{mol/L}$. To je $8{,}2\,\%$ od $c$, več kot $5\,\%$« -/
theorem p1_priblizek : |√(6.8 / 10 ^ 4 * 0.10) - 8.2 / 10 ^ 3| < 0.05 / 10 ^ 3 ∧ |√(6.8 / 10 ^ 4 * 0.10) / 0.10 - 0.082| < 0.0005 ∧ 0.05 < √(6.8 / 10 ^ 4 * 0.10) / 0.10 := by
  have r := koren_m (l := 8.24 / 10 ^ 3) (u := 8.249 / 10 ^ 3) (x := 6.8 / 10 ^ 4 * 0.10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt, abs_lt]
  generalize √(6.8 / 10 ^ 4 * 0.10) = y at *
  refine ⟨⟨by linarith [r.1], by linarith [r.2]⟩, ⟨?_, ?_⟩, ?_⟩ <;> norm_num at r ⊢ <;> linarith [r.1, r.2]

/-- Množenje s c − x da enakovredno kvadratno enačbo (x ≠ c).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-kvadratna
besedilo: »Enačbo pomnožimo s $c - x$ in jo uredimo v kvadratno: $x^2 + 6{,}8 \cdot 10^{-4}\,x - 6{,}8 \cdot 10^{-5} = 0$.« -/
theorem p1_kvadratna {x : ℝ} (hx : 0.10 - x ≠ 0) : 6.8 / 10 ^ 4 = x ^ 2 / (0.10 - x) ↔ x ^ 2 + 6.8 / 10 ^ 4 * x - 6.8 / 10 ^ 5 = 0 := by
  rw [eq_div_iff hx]; constructor <;> intro k <;> linarith

example := p1_kvadratna (x := 0) (by norm_num)

/-- Diskriminanta b² − 4ac za a = 1, b = 6,8·10⁻⁴, c = −6,8·10⁻⁵.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-diskriminanta
besedilo: »Diskriminanta je $D = (6{,}8 \cdot 10^{-4})^2 + 4 \cdot 6{,}8 \cdot 10^{-5} \approx 2{,}72 \cdot 10^{-4}$.« -/
theorem p1_diskriminanta : discrim (1 : ℝ) (6.8 / 10 ^ 4) (-(6.8 / 10 ^ 5)) = (6.8 / 10 ^ 4) ^ 2 + 4 * (6.8 / 10 ^ 5) ∧
    |(6.8 / 10 ^ 4 : ℝ) ^ 2 + 4 * (6.8 / 10 ^ 5) - 2.72 / 10 ^ 4| < 0.005 / 10 ^ 4 := by
  constructor
  · unfold discrim; ring
  · rw [abs_lt]; constructor <;> norm_num

/-- Edina pozitivna rešitev kvadratne enačbe; zapisana vrednost (z zaokroženo diskriminanto) je 7,9·10⁻³.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-resitev
besedilo: »$$x = \frac{-6{,}8 \cdot 10^{-4} + \sqrt{2{,}72 \cdot 10^{-4}}}{2} \approx 7{,}9 \cdot 10^{-3}$$« -/
theorem p1_resitev : (∀ x : ℝ, 0 < x → (x ^ 2 + 6.8 / 10 ^ 4 * x - 6.8 / 10 ^ 5 = 0 ↔ x = (-(6.8 / 10 ^ 4) + √((6.8 / 10 ^ 4) ^ 2 + 4 * (6.8 / 10 ^ 5))) / 2)) ∧
    |(-(6.8 / 10 ^ 4) + √(2.72 / 10 ^ 4)) / 2 - 7.9 / 10 ^ 3| < 0.05 / 10 ^ 3 := by
  constructor
  · intro x hx
    have s := Real.sq_sqrt (show (0 : ℝ) ≤ (6.8 / 10 ^ 4) ^ 2 + 4 * (6.8 / 10 ^ 5) by norm_num)
    have p := Real.sqrt_nonneg ((6.8 / 10 ^ 4 : ℝ) ^ 2 + 4 * (6.8 / 10 ^ 5))
    generalize √((6.8 / 10 ^ 4 : ℝ) ^ 2 + 4 * (6.8 / 10 ^ 5)) = r at *
    norm_num at s ⊢
    constructor
    · intro k
      have z : (2 * x + 17 / 25000 - r) * (2 * x + 17 / 25000 + r) = 0 := by linear_combination 4 * k - s
      rcases mul_eq_zero.1 z with z | z <;> linarith
    · intro k; subst k; linear_combination s / 4
  · have r := koren_m (l := 16.49 / 10 ^ 3) (u := 16.5 / 10 ^ 3) (x := 2.72 / 10 ^ 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith [r.1, r.2]

example := p1_resitev.1 1 (by norm_num)

/-- pH iz [H₃O⁺] = 7,9·10⁻³; tudi natančna rešitev ravnotežne enačbe je x ≈ 7,9·10⁻³.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-ph
besedilo: »$\mathrm{pH} = -\log (7{,}9 \cdot 10^{-3}) \approx 2{,}10$, ker je $[\mathrm{H_3O^+}] \approx 7{,}9 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem p1_ph {x : ℝ} (s : Sibka (6.8 / 10 ^ 4) 0.10 x) : |pH (7.9 / 10 ^ 3) - 2.10| < 0.005 ∧ |x - 7.9 / 10 ^ 3| < 0.05 / 10 ^ 3 := by
  have m := hf_m s
  exact ⟨lh1, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := p1_ph s3

/-- Odgovor: pH 2,10 in 1,00; razmerje [H₃O⁺] je na celo število zaokroženo 13; disociiranih je 7,9 %.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p1-odgovor
besedilo: »Odgovor: raztopina HF ima $\mathrm{pH} = 2{,}10$, HCl enake koncentracije pa $1{,}00$. Oksonijevih ionov je v HF približno 13-krat manj, disociiranih je $7{,}9\,\%$ molekul.« -/
theorem p1_odgovor {x h : ℝ} (s : Sibka (6.8 / 10 ^ 4) 0.10 x) (m : Mocna 0.10 h) : |pH x - 2.10| < 0.005 ∧ pH h = 1 ∧ |h / x - 13| < 0.5 ∧ |x / 0.10 - 0.079| < 0.0005 := by
  have k := hf_m s
  have p : 0 < x := (sibka_mul s).1
  refine ⟨pH_med (by norm_num) k.1 k.2 lh1 lh2, (hcl m).2, ?_, ?_⟩
  · rw [mocna_iff.1 m, abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k.2]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k.1]
  · norm_num at k ⊢
    rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := p1_odgovor s3 (mocna_iff.2 rfl)

/-! ## Primer 2: jedkalna kopel -/

/-- Obrazec za pufer HF/F⁻.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-obrazec
besedilo: »$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \dfrac{n(\mathrm{F^-})}{n(\mathrm{HF})}$« -/
theorem p2_obrazec {pK V nF nHF h : ℝ} (p : Pufer pK V nF nHF h) : pH h = pK + logb 10 (nF / nHF) := hh_p p

example := p2_obrazec (pufer_obstaja 3.17 1.00 1.00 0.50 (by norm_num) (by norm_num) (by norm_num))

/-- Pred dodatkom.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-prej
besedilo: »Pred dodatkom: $\mathrm{pH} = 3{,}17 + \log \frac{1{,}00}{0{,}50} \approx 3{,}47$.« -/
theorem p2_prej {h : ℝ} (p : Pufer 3.17 1.00 1.00 0.50 h) : pH h = 3.17 + logb 10 (1.00 / 0.50) ∧ |pH h - 3.47| < 0.005 := by
  have l := abs_lt.1 l2
  refine ⟨hh_p p, ?_⟩
  rw [hh_p p, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := p2_prej (pufer_obstaja 3.17 1.00 1.00 0.50 (by norm_num) (by norm_num) (by norm_num))

/-- Nove množine po reakciji F⁻ + H₃O⁺ → HF + H₂O.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-mnozine
besedilo: »Nove množine: $n(\mathrm{F^-}) = 1{,}00 - 0{,}10 = 0{,}90$ in $n(\mathrm{HF}) = 0{,}50 + 0{,}10 = 0{,}60$, obe v molih.« -/
theorem p2_mnozine {a b : ℝ} (d : PoKislini 0.10 1.00 0.50 a b) : a = 1.00 - 0.10 ∧ a = 0.90 ∧ b = 0.50 + 0.10 ∧ b = 0.60 := by
  obtain ⟨e1, e2⟩ := poKislini_iff.1 d
  exact ⟨e1, by rw [e1]; norm_num, e2, by rw [e2]; norm_num⟩

example := p2_mnozine (poKislini_iff.2 ⟨rfl, rfl⟩)

/-- pomozno -/
theorem p2_potem_p {h a b : ℝ} (d : PoKislini 0.10 1.00 0.50 a b) (p : Pufer 3.17 1.00 a b h) : pH h = 3.17 + logb 10 (0.90 / 0.60) := by
  have m := p2_mnozine d
  rw [hh_p p, m.2.1, m.2.2.2]

/-- Po dodatku 0,10 mol HCl.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-potem
besedilo: »Po dodatku: $\mathrm{pH} = 3{,}17 + \log \frac{0{,}90}{0{,}60} \approx 3{,}35$.« -/
theorem p2_potem {h a b : ℝ} (d : PoKislini 0.10 1.00 0.50 a b) (p : Pufer 3.17 1.00 a b h) : pH h = 3.17 + logb 10 (0.90 / 0.60) ∧ |pH h - 3.35| < 0.005 := by
  have l := abs_lt.1 l15
  have e := p2_potem_p d p
  refine ⟨e, ?_⟩
  rw [e, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

/-- pomozno -/
theorem p2_p : Pufer 3.17 1.00 (1.00 - 0.10) (0.50 + 0.10) ((10 : ℝ) ^ (-(3.17 + logb 10 ((1.00 - 0.10) / (0.50 + 0.10))))) := pufer_obstaja 3.17 1.00 (1.00 - 0.10) (0.50 + 0.10) (by norm_num) (by norm_num) (by norm_num)

example := p2_potem (poKislini_iff.2 ⟨rfl, rfl⟩) p2_p

/-- Ista množina HCl v 1,00 L vode.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-voda
besedilo: »V vodi ostane vsa HCl: $[\mathrm{H_3O^+}] = 0{,}10\,\mathrm{mol/L}$, $\mathrm{pH} = 1{,}00$.« -/
theorem p2_voda {h : ℝ} (m : Mocna (0.10 / 1.00) h) : h = 0.10 ∧ pH h = 1 := hcl (by rwa [show (0.10 / 1.00 : ℝ) = 0.10 by norm_num] at m)

example := p2_voda (mocna_iff.2 rfl)

/-- pomozno -/
theorem p2_razlika {h h' a b : ℝ} (p : Pufer 3.17 1.00 1.00 0.50 h) (d : PoKislini 0.10 1.00 0.50 a b) (p' : Pufer 3.17 1.00 a b h') : |pH h - pH h' - 0.12| < 0.005 := by
  have l := abs_lt.1 l2
  have l' := abs_lt.1 l15
  have q := pH_zg (3 / 4) 8 1 (by norm_num) (by norm_num) (by norm_num)
  have e : pH (3 / 4) = pH (0.90 / 0.60) - pH (1.00 / 0.50) := by rw [← pH_div (by norm_num) (by norm_num)]; norm_num
  rw [(p2_prej p).1, p2_potem_p d p', log_pH, log_pH, abs_lt]; rw [e] at q; norm_num at q l l' ⊢; constructor <;> linarith [l.1, l.2, l'.1, l'.2]

/-- Odgovor: 3,47, nato 3,35; sprememba 0,12; v vodi s 7 (enako H₃O⁺ in OH⁻) na 1.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p2-odgovor
besedilo: »Odgovor: kopel ima $\mathrm{pH} = 3{,}47$, po dodatku HCl pa $3{,}35$; pH se spremeni le za $0{,}12$. V vodi bi isti dodatek znižal pH s $7{,}00$ na $1{,}00$.« -/
theorem p2_odgovor {h h' a b w oh k : ℝ} (p : Pufer 3.17 1.00 1.00 0.50 h) (d : PoKislini 0.10 1.00 0.50 a b) (p' : Pufer 3.17 1.00 a b h') (hw : 0 < w) (hK : w * oh = Kw)
    (cista : w = oh) (m : Mocna (0.10 / 1.00) k) : |pH h - 3.47| < 0.005 ∧ |pH h' - 3.35| < 0.005 ∧ |pH h - pH h' - 0.12| < 0.005 ∧ pH w = 7 ∧ pH k = 1 := by
  exact ⟨(p2_prej p).2, (p2_potem d p').2, p2_razlika p d p', (kislo hw hK).2.1.2 cista, (p2_voda m).2⟩

example := p2_odgovor (pufer_obstaja 3.17 1.00 1.00 0.50 (by norm_num) (by norm_num) (by norm_num)) (poKislini_iff.2 ⟨rfl, rfl⟩) p2_p (zpow_pos (by norm_num) (-7)) k7 rfl (mocna_iff.2 rfl)

/-! ## Primer 3: kopel z izbranim pH -/

/-- Obrazca primera; masa iz množine.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-obrazec
besedilo: »$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$, nato $m = n \cdot M$« -/
theorem p3_obrazec {pK V a b h n m M : ℝ} (p : Pufer pK V a b h) (hn : 0 < n) (hM : M = m / n) : pH h = pK + logb 10 (a / b) ∧ m = n * M :=
  ⟨hh_p p, by rw [hM]; field_simp⟩

example := p3_obrazec (pufer_obstaja 4.74 1.00 1 1 (by norm_num) (by norm_num) (by norm_num)) (n := 2) (m := 80) (by norm_num) rfl

/-- pomozno -/
theorem p3_log_p {a b h : ℝ} (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : logb 10 (a / b) = -0.24 := by
  have q := hh_p p; linarith

/-- Iz želenega pH sledi logaritem razmerja.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-log
besedilo: »Vprašanje je obrnjeno: pH poznamo, iščemo razmerje. $\log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})} = 4{,}50 - 4{,}74 = -0{,}24$.« -/
theorem p3_log {a b h : ℝ} (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : logb 10 (a / b) = 4.50 - 4.74 ∧ (4.50 - 4.74 : ℝ) = -0.24 :=
  ⟨by rw [p3_log_p p e]; norm_num, by norm_num⟩

/-- Natančna množina NaOH: y = 0,200·r/(1 + r) za r = 10^(−0,24). -/
noncomputable def y3 : ℝ := 0.200 * (10 : ℝ) ^ (-0.24 : ℝ) / (1 + (10 : ℝ) ^ (-0.24 : ℝ))

/-- pomozno -/
theorem p3_w : Pufer 4.74 1.00 y3 (0.200 - y3) ((10 : ℝ) ^ (-(4.74 + logb 10 (y3 / (0.200 - y3))))) ∧ pH ((10 : ℝ) ^ (-(4.74 + logb 10 (y3 / (0.200 - y3))))) = 4.50 := by
  have q : (0 : ℝ) < (10 : ℝ) ^ (-0.24 : ℝ) := Real.rpow_pos_of_pos (by norm_num) _
  have e : y3 / (0.200 - y3) = (10 : ℝ) ^ (-0.24 : ℝ) ∧ 0 < y3 ∧ 0 < 0.200 - y3 := by
    unfold y3
    generalize (10 : ℝ) ^ (-0.24 : ℝ) = r at *
    have z : 0.200 - 0.200 * r / (1 + r) = 0.200 / (1 + r) := by field_simp; ring
    rw [z]
    exact ⟨by field_simp, by positivity, by positivity⟩
  have w := pufer_obstaja 4.74 1.00 y3 (0.200 - y3) (by norm_num) e.2.1 e.2.2
  refine ⟨w, ?_⟩
  rw [hh_p w, e.1, Real.logb_rpow (by norm_num) (by norm_num)]; norm_num

/-- pomozno -/
theorem p3_d : PoBazi y3 0 0.200 y3 (0.200 - y3) := poBazi_iff.2 ⟨by ring, rfl⟩

example := p3_log p3_w.1 p3_w.2

/-- pomozno -/
theorem p3_r : 0.5745 < (10 : ℝ) ^ (-0.24 : ℝ) ∧ (10 : ℝ) ^ (-0.24 : ℝ) < 0.5755 := by
  have h := pot_meje 0.5745 0.5755 25 (-6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((-6 : ℤ) : ℝ) / ((25 : ℕ) : ℝ)) = -0.24 by norm_num] at h
  exact h

/-- pomozno -/
theorem p3_razmerje_p {a b h : ℝ} (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : a / b = (10 : ℝ) ^ (-0.24 : ℝ) := by
  have q := p3_log_p p e
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (div_pos p.2.2.1 p.2.2.2.1)] at q
  exact q.symm

/-- Razmerje je 10 na −0,24, približno 0,575.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-razmerje
besedilo: »Razmerje je $10^{-0{,}24} \approx 0{,}575$.« -/
theorem p3_razmerje {a b h : ℝ} (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : a / b = (10 : ℝ) ^ (-0.24 : ℝ) ∧ |(10 : ℝ) ^ (-0.24 : ℝ) - 0.575| < 0.0005 := by
  have m := p3_r
  exact ⟨p3_razmerje_p p e, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := p3_razmerje p3_w.1 p3_w.2

/-- Delna nevtralizacija 1,00 L kisline 0,200 mol/L z y mol NaOH.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-nevtralizacija
besedilo: »Če dodamo $y$ molov NaOH, je $n(\mathrm{A^-}) = y$ in $n(\mathrm{HA}) = 0{,}200 - y$« -/
theorem p3_nevtralizacija {y a b : ℝ} (d : PoBazi y 0 (0.200 * 1.00) a b) : a = y ∧ b = 0.200 - y := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  exact ⟨by linarith, by linarith⟩

example := p3_nevtralizacija (y := 0.07) (poBazi_iff.2 ⟨rfl, rfl⟩)

/-- Prava dodana množina y ustreza razmerju y/(0,200 − y) = 10 na −0,24, zaokroženo 0,575.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-enacba
besedilo: »Velja torej $\dfrac{y}{0{,}200 - y} = 0{,}575$« -/
theorem p3_enacba {y a b h : ℝ} (d : PoBazi y 0 0.200 a b) (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : |y / (0.200 - y) - 0.575| < 0.0005 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have r := p3_razmerje_p p e
  have m := p3_r
  rw [e1, e2, zero_add] at r
  rw [r, abs_lt]; constructor <;> linarith [m.1, m.2]

example := p3_enacba p3_d p3_w.1 p3_w.2

/-- Rešitev enačbe z zaokroženim razmerjem, masa in preizkus; tudi za nezaokroženo razmerje je y na 0,0001 enak 0,0730.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#p3-resitev
besedilo: »$y = 0{,}575 \cdot (0{,}200 - y)$, torej $1{,}575\,y = 0{,}115$ in $y \approx 0{,}0730\,\mathrm{mol}$. Masa: $m = 0{,}0730 \cdot 40{,}00 = 2{,}92$, torej $2{,}92\,\mathrm{g}$ NaOH. Preizkus: $4{,}74 + \log \frac{0{,}0730}{0{,}127} \approx 4{,}50$.« -/
theorem p3_resitev {y : ℝ} (hy : 0.200 - y ≠ 0) : (y / (0.200 - y) = 0.575 ↔ y = 0.575 * (0.200 - y)) ∧ (y = 0.575 * (0.200 - y) ↔ 1.575 * y = 0.115) ∧
    (1.575 * y = 0.115 → |y - 0.0730| < 0.00005) ∧ (0.0730 * 40.00 : ℝ) = 2.92 ∧ |4.74 + logb 10 (0.0730 / 0.127) - 4.50| < 0.005 := by
  have l := abs_lt.1 l0575
  refine ⟨div_eq_iff hy, ⟨fun k => by linarith, fun k => by linarith⟩, fun k => ?_, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := (p3_resitev (y := 0.115 / 1.575) (by norm_num)).2.2.1 (by norm_num)

/-- Natančna množina NaOH (brez zaokroževanja razmerja) in masa.
pomozno -/
theorem p3_natancno {y a b h : ℝ} (d : PoBazi y 0 0.200 a b) (p : Pufer 4.74 1.00 a b h) (e : pH h = 4.50) : |y - 0.0730| < 0.0001 ∧ |y * 40.00 - 2.92| < 0.004 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have r := p3_razmerje_p p e
  have m := p3_r
  have q : 0 < 0.200 - y := by have := p.2.2.2.1; rwa [e2] at this
  rw [e1, e2, zero_add] at r
  rw [← r, lt_div_iff₀ q, div_lt_iff₀ q] at m
  rw [abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith [m.1, m.2]

/-! ## Pogoste napake in povzetek -/

/-- pH ocetne kisline 0,10 mol/L ni 1,00, ampak (na 0,01) 2,87; disociira manj kot 2 % molekul in [H₃O⁺] ≠ c.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#napaka-sibka
besedilo: »Disociira le majhen del molekul, zato potrebuješ $K_\mathrm{a}$. Ocetna kislina $0{,}10\,\mathrm{mol/L}$ nima pH $1{,}00$, ampak $2{,}87$.« -/
theorem napaka_sibka {x : ℝ} (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : x / 0.10 < 0.02 ∧ x ≠ 0.10 ∧ pH x ≠ 1 ∧ |pH x - 2.87| < 0.01 := by
  have o := ocetna s
  have k := abs_lt.1 o.2.2.2.2.1
  have a := abs_lt.1 o.2.2.2.2.2
  exact ⟨by linarith [a.2], (sibka_mul s).2.1.ne, by intro q; rw [q] at k; linarith [k.1], o.2.2.2.2.1⟩

example := napaka_sibka s1

/-- Pri HF delež presega 5 %, približek √(K c) je prevelik za več kot 4 %; [H₃O⁺] reši kvadratno enačbo.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#napaka-priblizek
besedilo: »Pri HF $0{,}10\,\mathrm{mol/L}$ to ne drži, zato rešiš kvadratno enačbo.« -/
theorem napaka_priblizek {x : ℝ} (s : Sibka (6.8 / 10 ^ 4) 0.10 x) : 0.05 < x / 0.10 ∧ 1.04 * x < √(6.8 / 10 ^ 4 * 0.10) ∧ x ^ 2 + 6.8 / 10 ^ 4 * x - 6.8 / 10 ^ 5 = 0 := by
  have k := hf_m s
  have r := koren_m (l := 8.24 / 10 ^ 3) (u := 8.249 / 10 ^ 3) (x := 6.8 / 10 ^ 4 * 0.10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e := sibka_mul s
  refine ⟨?_, by linarith [r.1, k.2], ?_⟩
  · rw [lt_div_iff₀ (by norm_num)]; linarith [k.1]
  · have := e.2.2.2; norm_num at this ⊢; linarith

example := napaka_priblizek s3

/-- pomozno -/
theorem baza_nad7 {h oh na a ha : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (nevtralno : h + na = oh + a) (snov : a + ha = na) (hha : 0 < ha) : 7 < pH h :=
  (kislo hh hK).2.2.2 (by linarith)

/-- V točki ekvivalence je Na⁺ toliko kot vse konjugirane baze (a + ha = na); ker ta veže nekaj H⁺ (ha > 0) in je raztopina nevtralna (h + na = oh + a), je pH nad 7; pri pH = pKₐ pa sta množini A⁻ in HA enaki (polovična nevtralizacija).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#napaka-ekvivalenca
besedilo: »Pri šibki kislini v točki ekvivalence ostane njena konjugirana baza, zato je pH nad 7. Pri pH = $\mathrm{p}K_\mathrm{a}$ je polovična nevtralizacija, ne točka ekvivalence.« -/
theorem napaka_ekvivalenca {h oh na ac ha pK V a b k : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (nevtralno : h + na = oh + ac) (snov : ac + ha = na) (hha : 0 < ha)
    (p : Pufer pK V a b k) : 7 < pH h ∧ (pH k = pK ↔ a = b) := by
  refine ⟨baza_nad7 hh hK nevtralno snov hha, ?_⟩
  have q := hh_p p
  have r : 0 < a / b := div_pos p.2.2.1 p.2.2.2.1
  have t : pH 1 = 0 := by have := pH_pot 0; norm_num at this; exact this
  rw [show (pH k = pK ↔ logb 10 (a / b) = 0) by rw [q]; constructor <;> intro z <;> linarith, log_pH, neg_eq_zero, ← t, pH_inj r one_pos,
    div_eq_one_iff_eq p.2.2.2.1.ne']

/-- pomozno -/
theorem ekv_zgled : ∃ h oh na a ha : ℝ, 0 < h ∧ h * oh = Kw ∧ h + na = oh + a ∧ a + ha = na ∧ 0 < ha ∧ 0 < a :=
  ⟨(10 : ℝ) ^ (-8 : ℤ), (10 : ℝ) ^ (-6 : ℤ), 1, 1 - ((10 : ℝ) ^ (-6 : ℤ) - (10 : ℝ) ^ (-8 : ℤ)), (10 : ℝ) ^ (-6 : ℤ) - (10 : ℝ) ^ (-8 : ℤ),
    by positivity, by unfold Kw; norm_num, by ring, by ring, by norm_num, by norm_num⟩

example := ekv_zgled.imp fun _ h => h.imp fun _ h => h.imp fun _ h => h.imp fun _ h => h.imp fun _ h =>
  napaka_ekvivalenca h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1 (pufer_obstaja 4.74 1 1 1 (by norm_num) (by norm_num) (by norm_num))

/-- Popolna disociacija.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#povzetek-mocna
besedilo: »Močna kislina disociira popolnoma: $[\mathrm{H_3O^+}] = c$, $\mathrm{pH} = -\log c$.« -/
theorem povzetek_mocna {c h : ℝ} (m : Mocna c h) : h = c ∧ pH h = -logb 10 c := by rw [mocna_iff] at m; subst m; exact ⟨rfl, rfl⟩

example := povzetek_mocna (c := 0.10) (mocna_iff.2 rfl)

/-- Približek pri deležu pod 5 % (odstopa za manj kot 3 %); sicer (vedno) natančna rešitev kvadratne enačbe x² + Kx − Kc = 0; pH približka ob desetkratnem redčenju zraste za 0,5.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#povzetek-sibka
besedilo: »$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$, če je disociiranih manj kot $5\,\%$, sicer kvadratna enačba. Ob 10-kratnem redčenju se pH dvigne le za $0{,}5$.« -/
theorem povzetek_sibka {K c x : ℝ} (s : Sibka K c x) : (x / c < 0.05 → 0.97 * √(K * c) < x ∧ x < √(K * c)) ∧ x ^ 2 + K * x - K * c = 0 ∧
    pH (√(K * (c / 10))) = pH (√(K * c)) + 0.5 := by
  obtain ⟨a, b, k, e⟩ := sibka_mul s
  have hc : 0 < c := a.trans b
  have p : 0 < K * c := mul_pos k hc
  have t : pH 10 = -1 := by have := pH_pot 1; norm_num at this; exact this
  refine ⟨priblizek_p s, by linear_combination e, ?_⟩
  rw [pH_koren (by positivity), pH_koren p, show K * (c / 10) = K * c / 10 by ring, pH_div p (by norm_num), t]; ring

example := (povzetek_sibka s1).1 (by have := abs_lt.1 (alfa1 s1); linarith [this.2])

/-- Zveza za konjugirani par pri 25 °C.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#povzetek-par
besedilo: »Za konjugirani par velja $K_\mathrm{a} \cdot K_\mathrm{b} = K_\mathrm{w} = 1{,}0 \cdot 10^{-14}$.« -/
theorem povzetek_par {h a ha oh Ka Kb : ℝ} (hh : 0 < h) (ha0 : 0 < a) (hha : 0 < ha) (eA : Ka = h * a / ha) (eB : Kb = ha * oh / a) (eW : h * oh = Kw) :
    Ka * Kb = Kw ∧ Kw = 1.0 / 10 ^ 14 := ⟨konjugirani_p hh ha0 hha eA eB eW.symm, by unfold Kw; norm_num⟩

example := povzetek_par (h := 1) (a := 1) (ha := 1) (oh := Kw) one_pos one_pos one_pos rfl rfl (one_mul _)

/-- Pufer in stehiometrija dodatka močne kisline ali baze (n mol).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#povzetek-pufer
besedilo: »Pufer je zmes šibke kisline in njene konjugirane baze: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$. Dodano močno kislino ali bazo najprej stehiometrično odštej oziroma prištej.« -/
theorem povzetek_pufer {pK V a b h n a1 b1 a2 b2 : ℝ} (p : Pufer pK V a b h) (d1 : PoKislini n a b a1 b1) (d2 : PoBazi n a b a2 b2) : pH h = pK + logb 10 (a / b) ∧
    (a1 = a - n ∧ b1 = b + n) ∧ (a2 = a + n ∧ b2 = b - n) := ⟨hh_p p, poKislini_iff.1 d1, poBazi_iff.1 d2⟩

example := povzetek_pufer (n := 1) (pufer_obstaja 4.74 1 2 2 (by norm_num) (by norm_num) (by norm_num)) (poKislini_iff.2 ⟨rfl, rfl⟩) (poBazi_iff.2 ⟨rfl, rfl⟩)

/-- Titracija n₀ mol šibke kisline: polovična nevtralizacija da pH = pKₐ; v točki ekvivalence (Na⁺ toliko kot vse konjugirane baze, ki veže nekaj H⁺) je pH nad 7.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#povzetek-titracija
besedilo: »Titracija šibke kisline z NaOH: pri polovični nevtralizaciji $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, v točki ekvivalence je pH nad 7 (računaš ga s $K_\mathrm{b}$ konjugirane baze).« -/
theorem povzetek_titracija {n0 pK V a b h k oh na ac ha : ℝ} (d : PoBazi (n0 / 2) 0 n0 a b) (p : Pufer pK V a b h) (hk : 0 < k) (hK : k * oh = Kw)
    (nevtralno : k + na = oh + ac) (snov : ac + ha = na) (hha : 0 < ha) :
    pH h = pK ∧ 7 < pH k := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have q := hh_p p
  have : a = b := by linarith
  rw [this, div_self p.2.2.2.1.ne', Real.logb_one, add_zero] at q
  exact ⟨q, baza_nad7 hk hK nevtralno snov hha⟩

example := ekv_zgled.imp fun _ h => h.imp fun _ h => h.imp fun _ h => h.imp fun _ h => h.imp fun _ h =>
  povzetek_titracija (n0 := 2) (poBazi_iff.2 (by constructor <;> norm_num)) (pufer_obstaja 4.74 1 1 1 (by norm_num) (by norm_num) (by norm_num)) h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1

/-! ## Drugače: na sliki -/

/-- pH pufra je odvisen le od razmerja (enako razmerje, enak pH, tudi v drugi prostornini); razmerje 0,09 : 0,11 je 0,82, od 1 se razlikuje za manj kot 0,2.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#stolpci
besedilo: »pH je odvisen le od razmerja stolpcev, $\frac{0{,}09}{0{,}11} \approx 0{,}82$, in to je še vedno blizu $1$.« -/
theorem stolpci {pK V V' a b a' b' h h' : ℝ} (p : Pufer pK V a b h) (p' : Pufer pK V' a' b' h') (e : a / b = a' / b') : pH h = pH h' ∧ |(0.09 / 0.11 : ℝ) - 0.82| < 0.005 ∧
    |(0.09 / 0.11 : ℝ) - 1| < 0.2 := by
  refine ⟨by rw [hh_p p, hh_p p', e], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

example := stolpci (pufer_obstaja 4.74 1 1 1 (by norm_num) (by norm_num) (by norm_num)) (pufer_obstaja 4.74 2 3 3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Stolpca pri prostornini v dodane baze (0 ≤ v ≤ 25 mL): na začetku ni A⁻, pri 12,5 mL sta enaka (pH = pKₐ), pri 25 mL ni več HA.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#stolpci-krivulja
besedilo: »Na začetku je samo stolpec HA, pri $12{,}5\,\mathrm{mL}$ sta stolpca enaka ($\mathrm{pH} = \mathrm{p}K_\mathrm{a}$), v točki ekvivalence ostane samo stolpec $\mathrm{A^-}$.« -/
theorem stolpci_krivulja {v a b : ℝ} (d : PoBazi (0.100 * v) 0 (0.100 * 25.0) a b) : (v = 0 → a = 0 ∧ 0 < b) ∧ (v = 12.5 → a = b ∧ ∀ pK V h, Pufer pK V a b h → pH h = pK) ∧
    (v = 25 → b = 0 ∧ 0 < a) := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  refine ⟨?_, ?_, ?_⟩ <;> rintro rfl
  · norm_num at e1 e2; exact ⟨e1, by rw [e2]; norm_num⟩
  · have q : a = b := by linarith
    refine ⟨q, fun pK V h p => ?_⟩
    rw [hh_p p, q, div_self p.2.2.2.1.ne', Real.logb_one, add_zero]
  · norm_num at e1 e2; exact ⟨e2, by rw [e1]; norm_num⟩

example := (stolpci_krivulja (v := 0) (poBazi_iff.2 ⟨rfl, rfl⟩)).1 rfl

/-! ## Preveri se -/

/-- Šibka kislina ima lahko nižji pH kot močna, če je močna bolj razredčena.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k1-koncentracija
besedilo: »Ocetna kislina $0{,}10\,\mathrm{mol/L}$ ima pH $2{,}87$, HCl $1{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$ pa pH $4{,}00$.« -/
theorem k1_koncentracija {h x : ℝ} (m : Mocna (1.0 / 10 ^ 4) h) (s : Sibka (1.8 / 10 ^ 5) 0.10 x) : |pH x - 2.87| < 0.01 ∧ pH h = 4 ∧ pH x < pH h := by
  rw [mocna_iff] at m; subst m
  have o := (ocetna s).2.2.2.2.1
  have e : pH (1.0 / 10 ^ 4) = 4 := by rw [show (1.0 / 10 ^ 4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pH_pot]; norm_num
  exact ⟨o, e, by rw [e]; linarith [(abs_lt.1 o).2]⟩

example := k1_koncentracija (mocna_iff.2 rfl) s1

/-- Pri enaki koncentraciji da večja Kₐ več H₃O⁺; manjša Kₐ pomeni večji pKₐ.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k1-mocnejsa
besedilo: »večja $K_\mathrm{a}$ pomeni več ionov v ravnotežju, torej močnejšo kislino. Šibkejša kislina ima večji $\mathrm{p}K_\mathrm{a}$.« -/
theorem k1_mocnejsa {K K' c h h' : ℝ} (s : Sibka K c h) (s' : Sibka K' c h') (e : K < K') : h < h' ∧ pH K' < pH K := by
  obtain ⟨a, b, k, q⟩ := sibka_mul s
  obtain ⟨a', b', k', q'⟩ := sibka_mul s'
  refine ⟨?_, (pH_lt k' k).2 e⟩
  by_contra z
  have z := not_lt.1 z
  have := mul_self_le_mul_self a'.le z
  have := mul_le_mul_of_nonneg_left (show c - h ≤ c - h' by linarith) k.le
  have := mul_lt_mul_of_pos_right e (show 0 < c - h' by linarith)
  linarith

example := k1_mocnejsa s1 s3 (by norm_num)

/-- trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k1-popolna
besedilo: »Močna kislina disociira popolnoma, zato je $[\mathrm{H_3O^+}] = c$.« -/
theorem k1_popolna {c h : ℝ} (m : Mocna c h) : h = c := mocna_iff.1 m

example := k1_popolna (c := 0.10) (mocna_iff.2 rfl)

/-- Pri redčenju z 0,10 na 0,010 mol/L delež zraste z 1,3 % na 4,2 %.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k1-delez
besedilo: »Delež disociiranih molekul $\alpha$ pa raste: pri ocetni kislini z $1{,}3\,\%$ ($0{,}10\,\mathrm{mol/L}$) na $4{,}2\,\%$ ($0{,}010\,\mathrm{mol/L}$).« -/
theorem k1_delez {x x' : ℝ} (o : Sibka (1.8 / 10 ^ 5) 0.10 x) (o' : Sibka (1.8 / 10 ^ 5) 0.010 x') : x / 0.10 < x' / 0.010 ∧ |x / 0.10 - 0.013| < 0.0005 ∧
    |x' / 0.010 - 0.042| < 0.0005 := by
  have a := abs_lt.1 (alfa1 o)
  have b := abs_lt.1 (alfa2 o')
  exact ⟨by linarith [a.2, b.1], alfa1 o, alfa2 o'⟩

example := k1_delez s1 s2

/-- trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k2-enaki
besedilo: »pri enakih množinah kisline in baze je $\log 1 = 0$ in $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.« -/
theorem k2_enaki {pK V n h : ℝ} (p : Pufer pK V n n h) : logb 10 1 = 0 ∧ pH h = pK := by
  have q := hh_p p
  rw [div_self p.2.2.1.ne', Real.logb_one, add_zero] at q
  exact ⟨Real.logb_one, q⟩

example := k2_enaki (pufer_obstaja 4.74 1.0 0.10 0.10 (by norm_num) (by norm_num) (by norm_num))

/-- Korak (3): pH = 14 − pOH velja; z [OH⁻] = 0,020 bi dobili pOH 1,70 in pH 12,30.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k2-poh
besedilo: »Korak (3) je zapisan pravilno, $\mathrm{pH} = 14{,}00 - \mathrm{pOH}$.« -/
theorem k2_poh {h : ℝ} (hh : 0 < h) (hK : h * 0.020 = Kw) : pH h = 14.00 - pOH 0.020 ∧ |pOH 0.020 - 1.70| < 0.005 ∧ |pH h - 12.30| < 0.005 := by
  have w := vsota14 hh hK
  have l := abs_lt.1 l002
  rw [pOH_pH] at *
  refine ⟨by linarith, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [l.1, l.2]

example := k2_poh (h := Kw / 0.020) (div_pos Kw_poz (by norm_num)) (div_mul_cancel₀ _ (by norm_num))

/-- Pravilno: 0,020 mol OH⁻ pretvori kislino v acetat; pH 4,92.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k2-pravilno
besedilo: »ostane $0{,}08\,\mathrm{mol}$ kisline in $0{,}12\,\mathrm{mol}$ acetata, $\mathrm{pH} = 4{,}74 + \log \frac{0{,}12}{0{,}08} \approx 4{,}92$« -/
theorem k2_pravilno {a b h : ℝ} (d : PoBazi 0.020 0.10 0.10 a b) (p : Pufer 4.74 1.0 a b h) : b = 0.08 ∧ a = 0.12 ∧ pH h = 4.74 + logb 10 (0.12 / 0.08) ∧ |pH h - 4.92| < 0.005 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have l := abs_lt.1 l15a
  have q := hh_p p
  have ea : a = 0.12 := by rw [e1]; norm_num
  have eb : b = 0.08 := by rw [e2]; norm_num
  rw [ea, eb] at q
  refine ⟨eb, ea, q, ?_⟩
  rw [q, show (0.12 / 0.08 : ℝ) = 1.5 by norm_num, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := k2_pravilno (poBazi_iff.2 ⟨rfl, rfl⟩) (pufer_obstaja 4.74 1.0 (0.10 + 0.020) (0.10 - 0.020) (by norm_num) (by norm_num) (by norm_num))

/-- trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k3-hcl
besedilo: »pH močne kisline je $-\log c$. Pri $1{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$ je to $4{,}00$, ne $0$.« -/
theorem k3_hcl {c h : ℝ} (m : Mocna c h) : pH h = -logb 10 c ∧ -logb 10 (1.0 / 10 ^ 4) = 4 ∧ (4 : ℝ) ≠ 0 := by
  rw [mocna_iff] at m; subst m
  have e : pH (1.0 / 10 ^ 4) = 4 := by rw [show (1.0 / 10 ^ 4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pH_pot]; norm_num
  exact ⟨rfl, e, by norm_num⟩

example := k3_hcl (c := 0.10) (mocna_iff.2 rfl)

/-- pomozno -/
theorem k4_mn {a b : ℝ} (d : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) a b) : a = 1.50 ∧ b = 1.00 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  exact ⟨by rw [e1]; norm_num, by rw [e2]; norm_num⟩

/-- Obrnjeno razmerje da 4,56 namesto 4,92; pravo razmerje baze in kisline je 1,5 : 1,0.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k4-obrnjeno
besedilo: »Razmerje si obrnil. V števcu je baza: $\log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \log \frac{1{,}5}{1{,}0}$.« -/
theorem k4_obrnjeno {a b : ℝ} (d : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) a b) : logb 10 (a / b) = logb 10 (1.5 / 1.0) ∧ |4.74 + logb 10 (b / a) - 4.56| < 0.005 ∧
    4.74 + logb 10 (b / a) ≠ 4.74 + logb 10 (a / b) := by
  obtain ⟨ea, eb⟩ := k4_mn d
  have l := abs_lt.1 l15a
  have e1 : logb 10 (b / a) = pH 1.5 := by
    rw [ea, eb, show (1.00 / 1.50 : ℝ) = 1.5⁻¹ by norm_num, Real.logb_inv]; rfl
  have e2 : logb 10 (a / b) = -pH 1.5 := by rw [ea, eb, show (1.50 / 1.00 : ℝ) = 1.5 by norm_num, log_pH]
  refine ⟨by rw [ea, eb]; norm_num, ?_, ?_⟩
  · rw [e1, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [e1, e2]; intro z; linarith [l.2]

/-- pomozno -/
theorem k4_d : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) 1.50 1.00 := poBazi_iff.2 (by constructor <;> norm_num)

example := k4_obrnjeno k4_d

/-- 4,74 je pH pri 12,5 mL; pri 15,0 mL je acetata več kot kisline, zato je pH višji.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k4-polovica
besedilo: »To je pH pri polovični nevtralizaciji ($12{,}5\,\mathrm{mL}$). Pri $15{,}0\,\mathrm{mL}$ je acetata več kot kisline.« -/
theorem k4_polovica {a b a' b' V V' h h' : ℝ} (d : PoBazi (0.100 * 12.5) 0 (0.100 * 25.0) a b) (p : Pufer 4.74 V a b h) (d' : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) a' b')
    (p' : Pufer 4.74 V' a' b' h') : pH h = 4.74 ∧ b' < a' ∧ 4.74 < pH h' := by
  obtain ⟨ea, eb⟩ := k4_mn d'
  have l := abs_lt.1 l15a
  refine ⟨(polovicna d).2 rfl p, by rw [ea, eb]; norm_num, ?_⟩
  rw [hh_p p', ea, eb, show (1.50 / 1.00 : ℝ) = 1.5 by norm_num, log_pH]; linarith [l.2]

example := k4_polovica (poBazi_iff.2 (by constructor <;> norm_num)) (pufer_obstaja 4.74 37.5 1.25 1.25 (by norm_num) (by norm_num) (by norm_num)) k4_d
  (pufer_obstaja 4.74 40 1.50 1.00 (by norm_num) (by norm_num) (by norm_num))

/-- Ostane 1,00 mmol kisline in 1,50 mmol acetata; pH 4,92.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k4-resitev
besedilo: »$n(\mathrm{HA})_0 = 2{,}50\,\mathrm{mmol}$, $n(\mathrm{OH^-}) = 1{,}50\,\mathrm{mmol}$. Ostane $1{,}00\,\mathrm{mmol}$ kisline, nastane $1{,}50\,\mathrm{mmol}$ acetata. $\mathrm{pH} = 4{,}74 + \log 1{,}5 \approx 4{,}92$.« -/
theorem k4_resitev {a b V h : ℝ} (d : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) a b) (p : Pufer 4.74 V a b h) : (0.100 * 25.0 : ℝ) = 2.50 ∧ (0.100 * 15.0 : ℝ) = 1.50 ∧ b = 1.00 ∧
    a = 1.50 ∧ pH h = 4.74 + logb 10 1.5 ∧ |pH h - 4.92| < 0.005 := by
  obtain ⟨ea, eb⟩ := k4_mn d
  have l := abs_lt.1 l15a
  have q := hh_p p
  rw [ea, eb, show (1.50 / 1.00 : ℝ) = 1.5 by norm_num] at q
  refine ⟨by norm_num, by norm_num, eb, ea, q, ?_⟩
  rw [q, log_pH, abs_lt]; constructor <;> linarith [l.1, l.2]

example := k4_resitev k4_d (pufer_obstaja 4.74 40 1.50 1.00 (by norm_num) (by norm_num) (by norm_num))

/-- Če bi ves NaOH (1,50 mmol v 40 mL) ostal prost, bi dobili 12,57; pufer ima 4,92.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k4-prost
besedilo: »NaOH ni ostal prost: z ocetno kislino je zreagiral in nastal je pufer.« -/
theorem k4_prost {k a b V h : ℝ} (hk : 0 < k) (hK : k * (0.100 * 15.0 / (25.0 + 15.0)) = Kw) (d : PoBazi (0.100 * 15.0) 0 (0.100 * 25.0) a b) (p : Pufer 4.74 V a b h) :
    |pH k - 12.57| < 0.005 ∧ 0 < a ∧ 0 < b ∧ pH h ≠ pH k := by
  have w := vsota14 hk hK
  have l := abs_lt.1 l0375
  have r := abs_lt.1 (k4_resitev d p).2.2.2.2.2
  rw [pOH_pH, show (0.100 * 15.0 / (25.0 + 15.0) : ℝ) = 0.0375 by norm_num] at w
  refine ⟨by rw [abs_lt]; constructor <;> linarith [l.1, l.2], p.2.2.1, p.2.2.2.1, ?_⟩
  intro z; linarith [l.1, l.2, r.1, r.2]

example := k4_prost (k := Kw / (0.100 * 15.0 / (25.0 + 15.0))) (div_pos Kw_poz (by norm_num)) (div_mul_cancel₀ _ (by norm_num)) k4_d
  (pufer_obstaja 4.74 40 1.50 1.00 (by norm_num) (by norm_num) (by norm_num))

/-- Višji pH pomeni manj H₃O⁺, pri enaki koncentraciji pa manjšo Kₐ (šibkejšo kislino).
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k5-visji
besedilo: »Višji pH na začetku pomeni manj ionov $\mathrm{H_3O^+}$, torej šibkejšo kislino.« -/
theorem k5_visji {K K' c h h' : ℝ} (s : Sibka K c h) (s' : Sibka K' c h') (e : pH h < pH h') : h' < h ∧ K' < K := by
  have a := sibka_mul s
  have a' := sibka_mul s'
  have q := (pH_lt a.1 a'.1).1 e
  refine ⟨q, ?_⟩
  by_contra z
  rcases (not_lt.1 z).lt_or_eq with z | z
  · exact absurd (k1_mocnejsa s s' z).1 (not_lt.2 q.le)
  · subst z
    have := mul_self_lt_mul_self a'.1.le q
    have := mul_lt_mul_of_pos_left (show c - h < c - h' by linarith) a.2.2.1
    linarith [a.2.2.2, a'.2.2.2]

example := k5_visji s3 s1 (by have a := abs_lt.1 (ocetna s1).2.2.2.2.1; have b := abs_lt.1 (p1_odgovor s3 (mocna_iff.2 rfl)).1; linarith [a.1, b.2])

/-- Točka ekvivalence za kislino s pKₐ = p (celo število): c = 0,0500 mol/L, K_b = Kw/Kₐ.
pomozno -/
theorem ekv_pK {p : ℤ} {K h : ℝ} (hK : 0 < K) (e : pH K = p) (hh : 0 < h) (hw : h * √(Kw / K * 0.0500) = Kw) : pH h = 7 + p / 2 - pH 0.0500 / 2 := by
  have w := vsota14 hh hw
  have pw := Kw_poz
  have q : pH Kw = 14 := by unfold Kw; rw [pH_pot]; norm_num
  rw [pOH_pH, pH_koren (by positivity), pH_mul (by positivity) (by norm_num), pH_div pw hK, e, q] at w
  linarith

/-- pomozno -/
theorem k5_ekv {KA KB h h' : ℝ} (hA : 0 < KA) (hB : 0 < KB) (eA : pH KA = 4) (eB : pH KB = 7) (hh : 0 < h) (hw : h * √(Kw / KA * 0.0500) = Kw) (hh' : 0 < h')
    (hw' : h' * √(Kw / KB * 0.0500) = Kw) : |pH h - 8.35| < 0.005 ∧ |pH h' - 9.85| < 0.005 := by
  have l := abs_lt.1 l005
  have q := ekv_pK (p := 4) hA (by rw [eA]; norm_num) hh hw
  have q' := ekv_pK (p := 7) hB (by rw [eB]; norm_num) hh' hw'
  push_cast at q q'
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [l.1, l.2]

/-- pKₐ je 4,0 (A) in 7,0 (B): v točki ekvivalence (25 mL baze, acetatu ustrezna baza 0,0500 mol/L) je pH 8,35 oziroma 9,85, oba nad 7.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k5-ekvivalenca
besedilo: »Enaka je le prostornina NaOH v točki ekvivalence ($25\,\mathrm{mL}$). pH je nad 7 in je višji pri šibkejši kislini B ($9{,}85$ proti $8{,}35$).« -/
theorem k5_ekvivalenca {KA KB h h' v a : ℝ} (d : PoBazi (0.100 * v) 0 (0.100 * 25.0) a 0) (hA : 0 < KA) (hB : 0 < KB) (eA : pH KA = 4) (eB : pH KB = 7) (hh : 0 < h)
    (hw : h * √(Kw / KA * 0.0500) = Kw) (hh' : 0 < h') (hw' : h' * √(Kw / KB * 0.0500) = Kw) : v = 25 ∧ a / (25.0 + v) = 0.0500 ∧ 7 < pH h ∧ pH h < pH h' ∧ |pH h' - 9.85| < 0.005 ∧
    |pH h - 8.35| < 0.005 := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have r := k5_ekv hA hB eA eB hh hw hh' hw'
  have x := abs_lt.1 r.1
  have y := abs_lt.1 r.2
  have ev : v = 25 := by linarith
  exact ⟨ev, by rw [e1, ev]; norm_num, by linarith [x.1], by linarith [x.2, y.1], r.2, r.1⟩

/-- pomozno -/
theorem k5_w {K : ℝ} (hK : 0 < K) : 0 < Kw / √(Kw / K * 0.0500) ∧ Kw / √(Kw / K * 0.0500) * √(Kw / K * 0.0500) = Kw := by
  have := Kw_poz
  have p : 0 < √(Kw / K * 0.0500) := Real.sqrt_pos.2 (by positivity)
  exact ⟨div_pos Kw_poz p, div_mul_cancel₀ _ p.ne'⟩
/-- pomozno -/
theorem pA : pH ((10 : ℝ) ^ (-4 : ℤ)) = 4 := by rw [pH_pot]; norm_num
/-- pomozno -/
theorem pB : pH ((10 : ℝ) ^ (-7 : ℤ)) = 7 := by rw [pH_pot]; norm_num
/-- pomozno -/
theorem qA : (0 : ℝ) < (10 : ℝ) ^ (-4 : ℤ) := by positivity
/-- pomozno -/
theorem qB : (0 : ℝ) < (10 : ℝ) ^ (-7 : ℤ) := by positivity

example := k5_ekvivalenca (v := 25) (a := 2.5) (poBazi_iff.2 (by constructor <;> norm_num)) qA qB pA pB ((k5_w qA).1) ((k5_w qA).2) ((k5_w qB).1) ((k5_w qB).2)

/-- pKₐ iz odčitka pri polovični nevtralizaciji: za A 4,0. Začetni pH kisline 0,100 mol/L s pKₐ = 4 je po približku 2,5, torej ni pKₐ.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k5-odcitek
besedilo: »Začetni pH ni $\mathrm{p}K_\mathrm{a}$. $\mathrm{p}K_\mathrm{a}$ odčitaš pri polovični nevtralizaciji: za A je to $4{,}0$.« -/
theorem k5_odcitek {pK V a b h K : ℝ} (d : PoBazi (0.100 * 12.5) 0 (0.100 * 25.0) a b) (p : Pufer pK V a b h) (e : pH h = 4.0) (hK : 0 < K) (eK : pH K = pK) :
    pK = 4.0 ∧ pH (√(K * 0.10)) = 2.5 ∧ pH (√(K * 0.10)) ≠ pK := by
  obtain ⟨e1, e2⟩ := poBazi_iff.1 d
  have q := hh_p p
  have : a = b := by rw [e1, e2]; norm_num
  rw [this, div_self p.2.2.2.1.ne', Real.logb_one, add_zero] at q
  have r : pH (√(K * 0.10)) = 2.5 := by rw [pH_koren (by positivity), pH_mul hK (by norm_num), pH01, eK]; linarith
  exact ⟨by linarith, r, by rw [r]; intro z; linarith⟩

/-- pomozno -/
theorem k5_p : Pufer 4.0 37.5 1.25 1.25 ((10 : ℝ) ^ (-4 : ℤ)) := by
  refine ⟨qA, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [mul_div_assoc, div_self (by norm_num), mul_one, pA]; norm_num

example := k5_odcitek (poBazi_iff.2 (by constructor <;> norm_num)) k5_p (by rw [pA]; norm_num) qA (by rw [pA]; norm_num)

/-- Iz pKₐ sledita konstanti; A je močnejša; B ima višji začetni pH in višji pH v točki ekvivalence.
trditev: KEM-TEK-SS/kisline-baze-ph-in-pufri#k5-primerjava
besedilo: »Pri polovični nevtralizaciji je $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. Za B je $\mathrm{p}K_\mathrm{a} = 7{,}0$, torej $K_\mathrm{a} = 10^{-7}$; za A je $K_\mathrm{a} = 10^{-4}$. A je močnejša, B šibkejša, zato ima B višji začetni pH in višji pH v točki ekvivalence.« -/
theorem k5_primerjava {KA KB x y h h' : ℝ} (hA : 0 < KA) (hB : 0 < KB) (eA : pH KA = 4) (eB : pH KB = 7) (sA : Sibka KA 0.100 x) (sB : Sibka KB 0.100 y) (hh : 0 < h)
    (hw : h * √(Kw / KA * 0.0500) = Kw) (hh' : 0 < h') (hw' : h' * √(Kw / KB * 0.0500) = Kw) : (∀ pK V n k, Pufer pK V n n k → pH k = pK) ∧ KB = (10 : ℝ) ^ (-7 : ℤ) ∧
    KA = (10 : ℝ) ^ (-4 : ℤ) ∧ KB < KA ∧ pH x < pH y ∧ pH h < pH h' := by
  have a : KA = (10 : ℝ) ^ (-4 : ℤ) := (pH_iffz hA 4).1 (by rw [eA]; norm_num)
  have b : KB = (10 : ℝ) ^ (-7 : ℤ) := (pH_iffz hB 7).1 (by rw [eB]; norm_num)
  have l : KB < KA := by rw [a, b]; norm_num
  have r := k5_ekv hA hB eA eB hh hw hh' hw'
  refine ⟨fun pK V n k p => (k2_enaki p).2, b, a, l, (pH_lt (sibka_mul sA).1 (sibka_mul sB).1).2 (k1_mocnejsa sB sA l).1, ?_⟩
  linarith [(abs_lt.1 r.1).2, (abs_lt.1 r.2).1]

example := k5_primerjava qA qB pA pB (sibka_obstaja qA (by norm_num)) (sibka_obstaja qB (by norm_num)) ((k5_w qA).1) ((k5_w qA).2) ((k5_w qB).1) ((k5_w qB).2)

end Evklid.Lekcije.KEM_TEK_SS.KislineBazePhInPufri
