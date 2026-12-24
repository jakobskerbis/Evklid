/-
vir: content/lessons/KEM-SS-2/ph.md
sha256: 3fe09f90245b884022e340dedf1ecf0129b81e971099dd1e19008acef54be9dd
Model: koncentracije so realna števila v mol/L, prostornine v L (pri redčenju v poljubni skupni enoti), mase v g; enote so izpuščene. pH in pOH sta −log₁₀
koncentracije. Predpostavki lekcije: ionski produkt `h · oh = Kw = 10⁻¹⁴` (25 °C) in popolna disociacija močnih kislin in baz (iz vsake formulske enote nastane
z ionov, zato je koncentracija ionov z · c; ioni iz vode so zanemarjeni, kar pri c ≥ 10⁻⁶ mol/L spremeni [H₃O⁺] za manj kot 1 %, `ioni_vode`). Raztopina je kisla, če je [H₃O⁺] > [OH⁻], nevtralna, če sta enaki, bazična, če je [OH⁻] večja. Pri redčenju se ohrani
množina h · V. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta (|pH − 2,30| < 0,005), »približno 0,02« z mejo 0,005.
Ni v Leanu: da so kisline močne ali šibke in da žveplova kislina popolnoma odda le prvi proton (izkustvo), ionski produkt vode in njegova odvisnost od temperature
(merjen podatek), podatki o želodcu, Veneri in Enkeladu, pravilo o številu decimalk pri zaokroževanju (dogovor), risbe, simulacija, potek krivulje redčenja pri zelo majhnih
koncentracijah razen izračunane točke 10⁻⁸ mol/L.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.Ph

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

/-! ## Izračunane vrednosti -/

/-- pH (−log₁₀) števila 0.0020 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0020 : |pH (0.0020) - 2.70| < 0.005 := by
  have h1 := pH_sp (0.0020) 23 (62) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0020) 10 (27) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.0050 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0050 : |pH (0.0050) - 2.30| < 0.005 := by
  have h1 := pH_sp (0.0050) 10 (23) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0050) 23 (53) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.030 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l030 : |pH (0.030) - 1.52| < 0.005 := by
  have h1 := pH_sp (0.030) 23 (35) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.030) 21 (32) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.0030 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0030 : |pH (0.0030) - 2.52| < 0.005 := by
  have h1 := pH_sp (0.0030) 23 (58) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0030) 21 (53) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 2 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l2 : |pH (2) - (-0.30)| < 0.005 := by
  have h1 := pH_sp (2) 23 (-7) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (2) 10 (-3) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 3 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l3 : |pH (3) - (-0.48)| < 0.005 := by
  have h1 := pH_sp (3) 23 (-11) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (3) 21 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 33 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l33 : |pH (33) - (-1.52)| < 0.005 := by
  have h1 := pH_sp (33) 21 (-32) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (33) 29 (-44) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.0040 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0040 : |pH (0.0040) - 2.40| < 0.005 := by
  have h1 := pH_sp (0.0040) 43 (103) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0040) 5 (12) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.0080 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0080 : |pH (0.0080) - 2.10| < 0.005 := by
  have h1 := pH_sp (0.0080) 21 (44) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0080) 10 (21) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.0033 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l0033 : |pH (0.0033) - 2.48| < 0.005 := by
  have h1 := pH_sp (0.0033) 21 (52) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.0033) 29 (72) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.05 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l05 : |pH (0.05) - 1.30| < 0.005 := by
  have h1 := pH_sp (0.05) 10 (13) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.05) 23 (30) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 0.095 na zapisani mesti (iz celih potenc).
pomozno -/
theorem l095 : |pH (0.095) - 1.02| < 0.005 := by
  have h1 := pH_sp (0.095) 45 (46) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (0.095) 40 (41) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pH (−log₁₀) števila 1.055 na zapisani mesti (iz celih potenc).
pomozno -/
theorem n1055 : |pH (1.055) - (-0.02)| < 0.005 := by
  have h1 := pH_sp (1.055) 40 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.055) 44 (-1) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l1055 : |pH (1.055 / 10 ^ 7) - 6.98| < 0.005 := by
  have h := abs_lt.1 n1055
  have e := pH_pot 7
  rw [show ((10 : ℝ) ^ (7 : ℤ)) = 10 ^ 7 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pH (−log₁₀) števila 1.045 na zapisani mesti (iz celih potenc).
pomozno -/
theorem n1045 : |pH (1.045) - (-0.02)| < 0.005 := by
  have h1 := pH_sp (1.045) 40 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (1.045) 53 (-1) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l1045 : |pH (1.045 / 10 ^ 7) - 6.98| < 0.005 := by
  have h := abs_lt.1 n1045
  have e := pH_pot 7
  rw [show ((10 : ℝ) ^ (7 : ℤ)) = 10 ^ 7 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- Meji za 10 na -27/10.
pomozno -/
theorem p270 : 0.00195 < (10 : ℝ) ^ ((-27 : ℝ) / 10) ∧ (10 : ℝ) ^ ((-27 : ℝ) / 10) < 0.00205 := by
  have h := pot_meje (0.00195) (0.00205) 10 (-27) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na -117/10.
pomozno -/
theorem p1170 : 1.95/10^12 < (10 : ℝ) ^ ((-117 : ℝ) / 10) ∧ (10 : ℝ) ^ ((-117 : ℝ) / 10) < 2.05/10^12 := by
  have h := pot_meje (1.95/10^12) (2.05/10^12) 10 (-117) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na 27/10.
pomozno -/
theorem p270p : 500.5 < (10 : ℝ) ^ ((27 : ℝ) / 10) ∧ (10 : ℝ) ^ ((27 : ℝ) / 10) < 501.5 := by
  have h := pot_meje (500.5) (501.5) 10 (27) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- Meji za 10 na -7/2.
pomozno -/
theorem p35 : 0.0003 < (10 : ℝ) ^ ((-7 : ℝ) / 2) ∧ (10 : ℝ) ^ ((-7 : ℝ) / 2) < 0.00033 := by
  have h := pot_meje (0.0003) (0.00033) 2 (-7) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

/-- pomozno -/
theorem pH01 : pH 0.1 = 1 := by
  rw [show (0.1 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pH_pot]; norm_num

/-- pomozno -/
theorem pH001 : pH 0.01 = 2 := by
  rw [show (0.01 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, pH_pot]; norm_num

/-- pomozno -/
theorem pH0001 : pH 0.001 = 3 := by
  rw [show (0.001 : ℝ) = 10 ^ (-3 : ℤ) by norm_num, pH_pot]; norm_num

/-! ## Razlaga -/

/-- Z ioni iz vode (elektronevtralnost `h = c + oh`) je [H₃O⁺] pri c ≥ 10⁻⁶ mol/L večja od c za manj kot 1 %.
pomozno -/
theorem ioni_vode (c h oh : ℝ) (hc : 1 / 10 ^ 6 ≤ c) (hh : 0 < h) (hK : h * oh = Kw) (e : h = c + oh) : c < h ∧ h < 1.01 * c := by
  have ho := oh_poz hh hK
  have k : h * oh = 1 / 10 ^ 14 := by rw [hK, Kw]; norm_num
  refine ⟨by linarith, ?_⟩
  by_contra q
  have a : 1 / 10 ^ 8 ≤ oh := by linarith
  have b : 1 / 10 ^ 6 < h := by linarith
  have := mul_le_mul b.le a (by positivity) hh.le
  nlinarith

/-- Iz n molov kisline v prostornini V nastane n molov H₃O⁺ (iz vsake molekule eden): [H₃O⁺] = c; ioni iz vode to vrednost pri
c ≥ 10⁻⁶ mol/L povečajo za manj kot 1 %.
trditev: KEM-SS-2/ph#mocna-kislina
besedilo: »Iz vsake molekule $\mathrm{HCl}$ nastane en oksonijev ion. Zato pri enoprotonski močni kislini velja $[\mathrm{H_3O^+}] = c(\text{kisline})$, če raztopina ni tako razredčena, da bi šteli tudi ioni iz vode.« -/
theorem mocna_kislina (n nH V c h : ℝ) (hn : nH = 1 * n) (hc : c = n / V) (hh : h = nH / V) :
    h = c ∧ ∀ h' oh : ℝ, 1 / 10 ^ 6 ≤ c → 0 < h' → h' * oh = Kw → h' = c + oh → c < h' ∧ h' < 1.01 * c :=
  ⟨by rw [hh, hn, hc, one_mul], fun h' oh k k1 k2 k3 => ioni_vode c h' oh k k1 k2 k3⟩

example := mocna_kislina 1 1 2 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- [H₃O⁺] v raztopini močne enoprotonske kisline s c = 0,01.
trditev: KEM-SS-2/ph#preizkus-hno3
besedilo: »*Odgovor: $0{,}01\,\text{mol/L} = 10^{-2}\,\text{mol/L}$.« -/
theorem preizkus_hno3 (c h : ℝ) (hc : c = 0.01) (hh : h = 1 * c) : h = 0.01 ∧ h = (10 : ℝ) ^ (-2 : ℤ) := by
  subst hc; subst hh; norm_num

example := preizkus_hno3 0.01 0.01 rfl (by norm_num)

/-- Desetiški logaritem: log 10ˣ = x; logaritem y je eksponent, s katerim 10 da y.
trditev: KEM-SS-2/ph#logaritem
besedilo: »Zato uporabimo **desetiški logaritem**: $\log 10^{x} = x$. Logaritem pove, na katero potenco moraš dvigniti $10$, da dobiš dano število« -/
theorem logaritem : (∀ x : ℝ, Real.logb 10 ((10 : ℝ) ^ x) = x) ∧ ∀ y : ℝ, 0 < y → ∀ x : ℝ, Real.logb 10 y = x ↔ (10 : ℝ) ^ x = y :=
  ⟨fun x => Real.logb_rpow (by norm_num) (by norm_num), fun _ hy _ => Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hy⟩

example := logaritem.2 100 (by norm_num)

/-- 0,0020 leži med 0,001 in 0,01, zato je log med −3 in −2.
trditev: KEM-SS-2/ph#log-0020
besedilo: »$0{,}0020$ leži med $0{,}001$ in $0{,}01$, zato je njegov logaritem med $-3$ in $-2$.« -/
theorem log_0020 : (0.001 : ℝ) < 0.0020 ∧ (0.0020 : ℝ) < 0.01 ∧ -3 < Real.logb 10 0.0020 ∧ Real.logb 10 0.0020 < -2 := by
  have h := abs_lt.1 l0020
  unfold pH at h
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> linarith [h.1, h.2]

/-- pH = −log[H₃O⁺] pomeni [H₃O⁺] = 10^(−pH).
trditev: KEM-SS-2/ph#definicija
besedilo: »$$\mathrm{pH} = -\log\,[\mathrm{H_3O^+}]$$« -/
theorem definicija (h : ℝ) (hh : 0 < h) : pH h = -Real.logb 10 h ∧ ∀ x : ℝ, pH h = x ↔ h = (10 : ℝ) ^ (-x) :=
  ⟨rfl, pH_iff hh⟩

example := definicija 0.01 (by norm_num)

/-- Za koncentracije pod 1 mol/L je −log pozitiven; −log 10⁻³ = 3.
trditev: KEM-SS-2/ph#minus
besedilo: »Minus je tam zato, da so vrednosti pozitivne: $-\log 10^{-3} = -(-3) = 3$.« -/
theorem minus : (∀ h : ℝ, 0 < h → h < 1 → 0 < pH h) ∧ -Real.logb 10 ((10 : ℝ) ^ (-3 : ℤ)) = -(-3) ∧ (-(-3) : ℝ) = 3 := by
  refine ⟨fun h h0 h1 => ?_, ?_, by norm_num⟩
  · unfold pH; linarith [Real.logb_neg (b := 10) (by norm_num) h0 h1]
  · have := pH_pot (-3); unfold pH at this; rw [this]; norm_num

example := minus.1 0.5 (by norm_num) (by norm_num)

/-- [H₃O⁺] = 10⁻⁵ da pH 5.
trditev: KEM-SS-2/ph#preizkus-ph5
besedilo: »$[\mathrm{H_3O^+}] = 10^{-5}\,\text{mol/L}$. Koliko je pH? *Odgovor: $5$.« -/
theorem preizkus_ph5 (h : ℝ) (hh : h = (10 : ℝ) ^ (-5 : ℤ)) : pH h = 5 := by
  rw [hh, pH_pot]; norm_num

example := preizkus_ph5 _ rfl

/-- Vrstica preglednice: pH 1 natanko pri 0,1 mol/L.
trditev: KEM-SS-2/ph#lestvica-1
besedilo: »| $1$ | $10^{-1} = 0{,}1$« -/
theorem lestvica_1 (h : ℝ) (hh : 0 < h) : (pH h = 1 ↔ h = (10 : ℝ) ^ (-1 : ℤ)) ∧ (10 : ℝ) ^ (-1 : ℤ) = 0.1 :=
  ⟨by exact_mod_cast pH_iffz hh 1, by norm_num⟩

example := lestvica_1 1 (by norm_num)

/-- pH 2 natanko pri 0,01 mol/L, raztopina je kisla.
trditev: KEM-SS-2/ph#lestvica-2
besedilo: »| $2$ | $10^{-2} = 0{,}01$ | kisla |« -/
theorem lestvica_2 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) :
    (pH h = 2 ↔ h = (10 : ℝ) ^ (-2 : ℤ)) ∧ (10 : ℝ) ^ (-2 : ℤ) = 0.01 ∧ (pH h = 2 → oh < h) :=
  ⟨by exact_mod_cast pH_iffz hh 2, by norm_num, fun k => (kislo hh hK).1.1 (by rw [k]; norm_num)⟩

example := (lestvica_2 0.01 (10 ^ (-12 : ℤ)) (by norm_num) (by norm_num [Kw])).2.2 pH001

/-- pH 4 natanko pri 0,0001 mol/L, raztopina je kisla.
trditev: KEM-SS-2/ph#lestvica-4
besedilo: »| $4$ | $10^{-4} = 0{,}0001$ | kisla |« -/
theorem lestvica_4 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) :
    (pH h = 4 ↔ h = (10 : ℝ) ^ (-4 : ℤ)) ∧ (10 : ℝ) ^ (-4 : ℤ) = 0.0001 ∧ (pH h = 4 → oh < h) :=
  ⟨by exact_mod_cast pH_iffz hh 4, by norm_num, fun k => (kislo hh hK).1.1 (by rw [k]; norm_num)⟩

example := (lestvica_4 (10 ^ (-4 : ℤ)) (10 ^ (-10 : ℤ)) (by norm_num) (by norm_num [Kw])).2.2 (by rw [pH_pot]; norm_num)

/-- pH 7 je natanko 10⁻⁷ in nevtralno.
trditev: KEM-SS-2/ph#lestvica-7
besedilo: »| $7$ | $10^{-7}$ | nevtralna |« -/
theorem lestvica_7 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : (pH h = 7 ↔ h = (10 : ℝ) ^ (-7 : ℤ)) ∧ (pH h = 7 → h = oh) :=
  ⟨by exact_mod_cast pH_iffz hh 7, (kislo hh hK).2.1.1⟩

example := (lestvica_7 (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) (by norm_num) (by norm_num [Kw])).2 (by rw [pH_pot]; norm_num)

/-- pH 12 je natanko 10⁻¹² in bazično.
trditev: KEM-SS-2/ph#lestvica-12
besedilo: »| $12$ | $10^{-12}$ | bazična |« -/
theorem lestvica_12 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : (pH h = 12 ↔ h = (10 : ℝ) ^ (-12 : ℤ)) ∧ (pH h = 12 → h < oh) :=
  ⟨by exact_mod_cast pH_iffz hh 12, fun k => (kislo hh hK).2.2.1 (by rw [k]; norm_num)⟩

example := (lestvica_12 (10 ^ (-12 : ℤ)) (10 ^ (-2 : ℤ)) (by norm_num) (by norm_num [Kw])).2 (by rw [pH_pot]; norm_num)

/-- pomozno -/
theorem korak {h h' : ℝ} (hh : 0 < h) (hh' : 0 < h') (d : ℤ) (k : pH h' = pH h + d) : h = h' * (10 : ℝ) ^ d := by
  rw [← pH_inj hh (by positivity), pH_mul hh' (by positivity), pH_pot]; linarith

/-- Kislo, nevtralno, bazično glede na 7; pH + 1 pomeni desetkrat manj H₃O⁺; od pH 2 do pH 4 stokrat manj in 1 L je treba razredčiti do 100 L (dodati 99 L).
trditev: KEM-SS-2/ph#faktor-deset
besedilo: »Pri $\mathrm{pH} < 7$ je raztopina kisla, pri $\mathrm{pH} = 7$ nevtralna, pri $\mathrm{pH} > 7$ bazična (vse pri $25\,^\circ\mathrm{C}$). Ko se pH poveča za $1$, je oksonijevih ionov **desetkrat manj**. Od pH $2$ do pH $4$ se koncentracija zmanjša $10 \cdot 10 = 100$-krat. Prav zato mora astronavtka iz uganke $1\,\text{L}$ razredčiti do $100\,\text{L}$, torej dodati $99\,\text{L}$ vode.« -/
theorem faktor_deset : (∀ h oh : ℝ, 0 < h → h * oh = Kw → (pH h < 7 ↔ oh < h) ∧ (pH h = 7 ↔ h = oh) ∧ (7 < pH h ↔ h < oh)) ∧
    (∀ h h' : ℝ, 0 < h → 0 < h' → pH h' = pH h + 1 → h' = h / 10) ∧
    (∀ h h' V : ℝ, 0 < h → 0 < h' → pH h = 2 → pH h' = 4 → h * 1 = h' * V → h = 10 * 10 * h' ∧ V = 100 ∧ V - 1 = 99) := by
  refine ⟨fun h oh hh hK => kislo hh hK, fun h h' hh hh' k => ?_, fun h h' V hh hh' k k' hV => ?_⟩
  · have := korak hh hh' 1 (by rw [k]; norm_num)
    rw [this]; norm_num
  · have := korak hh hh' 2 (by rw [k, k']; norm_num)
    norm_num at this
    have hV' : V = 100 := by
      apply mul_left_cancel₀ hh'.ne'; linarith
    exact ⟨by linarith, hV', by rw [hV']; norm_num⟩

example := faktor_deset.2.2 0.01 (10 ^ (-4 : ℤ)) 100 (by norm_num) (by norm_num) pH001 (by rw [pH_pot]; norm_num) (by norm_num)

/-- pH 3 → 4: koncentracija pade na desetino; pri pH 3,3 je že približno polovica: 5·10⁻⁴.
trditev: KEM-SS-2/ph#simulacija-33
besedilo: »pri pH $3$ je $10^{-3}\,\text{mol/L}$, pri pH $4$ pa $10^{-4}\,\text{mol/L}$. Eksponent se zmanjša natanko za ena, koncentracija pade na desetino. Napovej še za pH $3{,}3$, slabo tretjino poti do pH $4$: je koncentracija padla za tretjino? Ne: padla je že na polovico, na približno $5 \cdot 10^{-4}\,\text{mol/L}$.« -/
theorem simulacija_33 : pH ((10 : ℝ) ^ (-3 : ℤ)) = 3 ∧ pH ((10 : ℝ) ^ (-4 : ℤ)) = 4 ∧ (10 : ℝ) ^ (-4 : ℤ) = (10 : ℝ) ^ (-3 : ℤ) / 10 ∧
    ∀ h : ℝ, 0 < h → pH h = 3.3 → |h - 5 * (10 : ℝ) ^ (-4 : ℤ)| < 0.5 * (10 : ℝ) ^ (-4 : ℤ) := by
  refine ⟨by rw [pH_pot]; norm_num, by rw [pH_pot]; norm_num, by norm_num, fun h hh k => ?_⟩
  rw [pH_iff hh] at k
  have m := pot_meje 0.0005 0.00051 10 (-33) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : (((-33 : ℤ) : ℝ) / ((10 : ℕ) : ℝ)) = -3.3 := by norm_num
  rw [e, ← k] at m
  rw [abs_lt]; constructor <;> norm_num <;> linarith [m.1, m.2]

example := simulacija_33.2.2.2 ((10 : ℝ) ^ (-3.3 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Razredčenje z 1 L na 2 L: koncentracija se razpolovi, pH ≈ 2,30 (med 2 in 3); za eno enoto pH je potrebno desetkratno redčenje.
trditev: KEM-SS-2/ph#razpolovitev
besedilo: »Med $2$ in $3$. Koncentracija se le razpolovi: $[\mathrm{H_3O^+}] = 0{,}0050\,\text{mol/L}$, $\mathrm{pH} = -\log 0{,}0050 \approx 2{,}30$. Za en cel korak pH bi morala raztopino razredčiti desetkrat.« -/
theorem razpolovitev (h h' V : ℝ) (hh : 0 < h) (hp : pH h = 2) (hr : h * 1 = h' * 2) :
    h' = h / 2 ∧ h' = 0.0050 ∧ |pH h' - 2.30| < 0.005 ∧ 2 < pH h' ∧ pH h' < 3 ∧ (0 < V → pH (h * 1 / V) = pH h + 1 → V = 10) := by
  have e : h = 0.01 := by rw [← pH001] at hp; exact (pH_inj hh (by norm_num)).1 hp
  have e' : h' = 0.0050 := by rw [e] at hr; norm_num at hr ⊢; linarith
  have m := l0050
  have m' := abs_lt.1 m
  refine ⟨by linarith, e', by rw [e']; exact m, by rw [e']; linarith [m'.1], by rw [e']; linarith [m'.2], fun hV k => ?_⟩
  have q := korak (h' := h * 1 / V) hh (by positivity) 1 (by rw [k]; norm_num)
  field_simp at q
  norm_num at q; linarith

example := (razpolovitev 0.01 0.005 10 (by norm_num) pH001 (by norm_num)).2.2.2.2.2 (by norm_num)
  (by rw [pH001, show ((0.01 : ℝ) * 1 / 10) = 0.001 by norm_num, pH0001]; norm_num)

/-- Ionski produkt: koncentraciji sta obratno sorazmerni; pri množenju potenc se eksponenti seštejejo; eksponenta sta −pH in −pOH.
trditev: KEM-SS-2/ph#ionski-produkt
besedilo: »Če je enega iona več, je drugega ustrezno manj. Po vzoru pH definiramo **pOH** $= -\log[\mathrm{OH^-}]$. Pri množenju potenc se eksponenti seštejejo, na primer $10^{-3} \cdot 10^{-11} = 10^{-14}$. Eksponenta sta ravno $-\mathrm{pH}$ in $-\mathrm{pOH}$« -/
theorem ionski_produkt : (∀ h oh h' oh' : ℝ, 0 < h → h * oh = Kw → h' * oh' = Kw → h < h' → oh' < oh) ∧
    (10 : ℝ) ^ (-3 : ℤ) * (10 : ℝ) ^ (-11 : ℤ) = (10 : ℝ) ^ (-14 : ℤ) ∧ (∀ m n : ℤ, (10 : ℝ) ^ m * (10 : ℝ) ^ n = (10 : ℝ) ^ (m + n)) ∧
    ∀ h oh : ℝ, 0 < h → 0 < oh → h = (10 : ℝ) ^ (-pH h) ∧ oh = (10 : ℝ) ^ (-pOH oh) := by
  refine ⟨fun h oh h' oh' hh hK hK' k => ?_, by norm_num, fun m n => (zpow_add₀ (by norm_num) m n).symm,
    fun h oh hh ho => ⟨(pH_iff hh _).1 rfl, (pH_iff ho _).1 rfl⟩⟩
  have ho := oh_poz hh hK
  have ho' := oh_poz (hh.trans k) hK'
  by_contra hc
  have : h * oh < h' * oh' := mul_lt_mul k (not_lt.1 hc) ho (hh.trans k).le
  linarith

example := ionski_produkt.1 (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw]) (by norm_num [Kw]) (by norm_num)

/-- Iz ionskega produkta sledi pH + pOH = 14.
trditev: KEM-SS-2/ph#vsota-14
besedilo: »$$\mathrm{pH} + \mathrm{pOH} = 14$$« -/
theorem vsota_14 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : pH h + pOH oh = 14 := vsota14 hh hK

example := vsota_14 (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Pri pH 3 je [H₃O⁺] = 10⁻³ in [OH⁻] = 10⁻¹¹.
trditev: KEM-SS-2/ph#slika-ph3
besedilo: »Pri pH $3$ je $[\mathrm{H_3O^+}] = 10^{-3}\,\text{mol/L}$ in $[\mathrm{OH^-}] = 10^{-11}\,\text{mol/L}$, eksponenta se seštejeta v $-14$.« -/
theorem slika_ph3 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hp : pH h = 3) :
    h = (10 : ℝ) ^ (-3 : ℤ) ∧ oh = (10 : ℝ) ^ (-11 : ℤ) ∧ (-3 : ℤ) + -11 = -14 := by
  have e : h = (10 : ℝ) ^ (-3 : ℤ) := (pH_iffz hh 3).1 (by exact_mod_cast hp)
  refine ⟨e, ?_, by norm_num⟩
  rw [e, Kw] at hK
  apply mul_left_cancel₀ (zpow_ne_zero (-3) (by norm_num : (10 : ℝ) ≠ 0))
  rw [hK]; norm_num

example := slika_ph3 (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw]) (by rw [pH_pot]; norm_num)

/-- pOH 3 → pH = 14 − 3 = 11, raztopina je bazična.
trditev: KEM-SS-2/ph#preizkus-poh3
besedilo: »raztopina ima pOH $3$. Koliko je pH? *Odgovor: $14 - 3 = 11$, raztopina je bazična.« -/
theorem preizkus_poh3 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hp : pOH oh = 3) : pH h = 14 - 3 ∧ (14 - 3 : ℝ) = 11 ∧ h < oh := by
  have s := vsota14 hh hK
  exact ⟨by linarith, by norm_num, (kislo hh hK).2.2.1 (by linarith)⟩

example := preizkus_poh3 (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) (by norm_num) (by norm_num [Kw]) (by rw [pOH_pH, pH_pot]; norm_num)

/-- Močna baza z z hidroksidnimi skupinami: [OH⁻] = z · c, torej c oziroma 2c, in pH = 14 − pOH.
trditev: KEM-SS-2/ph#mocne-baze
besedilo: »Zato je $[\mathrm{OH^-}] = c(\text{baze})$. Barijev hidroksid $\mathrm{Ba(OH)_2}$ in kalcijev hidroksid $\mathrm{Ca(OH)_2}$ imata dve hidroksidni skupini, zato dasta dvakrat več ionov: $[\mathrm{OH^-}] = 2 \cdot c$. Pri bazi gre račun v dveh korakih: najprej pOH, nato $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem mocne_baze (n nOH V c h oh : ℝ) (z : ℕ) (hn : nOH = z * n) (hc : c = n / V) (ho : oh = nOH / V) (hh : 0 < h) (hK : h * oh = Kw) :
    (z = 1 → oh = c) ∧ (z = 2 → oh = 2 * c) ∧ pH h = 14 - pOH oh := by
  have e : oh = z * c := by rw [ho, hn, hc, mul_div_assoc]
  refine ⟨fun k => by rw [e, k]; norm_num, fun k => by rw [e, k]; norm_num, by linarith [vsota14 hh hK]⟩

example := (mocne_baze (1 / 200) (1 / 100) 1 (1 / 200) (10 ^ (-12 : ℤ)) (1 / 100) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Kw])).2.1 rfl

/-- KOH s c = 10⁻²: pOH = 2, pH = 12.
trditev: KEM-SS-2/ph#preizkus-koh
besedilo: »$c = 10^{-2}\,\text{mol/L}$? *Odgovor: $\mathrm{pOH} = 2$, $\mathrm{pH} = 12$.« -/
theorem preizkus_koh (h oh c : ℝ) (hc : c = (10 : ℝ) ^ (-2 : ℤ)) (ho : oh = 1 * c) (hh : 0 < h) (hK : h * oh = Kw) : pOH oh = 2 ∧ pH h = 12 := by
  have p : pOH oh = 2 := by rw [ho, hc, one_mul, pOH_pH, pH_pot]; norm_num
  exact ⟨p, by linarith [vsota14 hh hK]⟩

example := preizkus_koh (10 ^ (-12 : ℤ)) (10 ^ (-2 : ℤ)) _ rfl (by norm_num) (by norm_num) (by norm_num [Kw])

/-- pomozno -/
theorem obrat270 {h : ℝ} (hh : 0 < h) (hp : pH h = 2.70) : |h - 0.0020| < 0.00005 := by
  have m := p270
  rw [pH_iff hh] at hp
  have e : ((-27 : ℝ) / 10) = -2.70 := by norm_num
  rw [e, ← hp] at m
  rw [abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

/-- c = 0,0020: pH ≈ 2,70, med 2 in 3; obratni račun [H₃O⁺] = 10^(−pH) da za pH 2,70 približno 0,0020.
trditev: KEM-SS-2/ph#koncentracija-0020
besedilo: »Pri $c = 0{,}0020\,\text{mol/L}$ uporabiš kalkulator: $\mathrm{pH} = -\log 0{,}0020 \approx 2{,}70$. Ocena za kontrolo: $0{,}0020$ leži med $10^{-3}$ in $10^{-2}$, zato mora biti pH med $2$ in $3$. Pot nazaj je **obratni račun**: $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}\,\text{mol/L}$. Za pH $2{,}70$ vtipkaš $10^{-2{,}70}$ in dobiš približno $0{,}0020\,\text{mol/L}$.« -/
theorem koncentracija_0020 : |-Real.logb 10 0.0020 - 2.70| < 0.005 ∧ (10 : ℝ) ^ (-3 : ℤ) < 0.0020 ∧ (0.0020 : ℝ) < (10 : ℝ) ^ (-2 : ℤ) ∧
    2 < pH 0.0020 ∧ pH 0.0020 < 3 ∧ (∀ h : ℝ, 0 < h → h = (10 : ℝ) ^ (-pH h)) ∧ |(10 : ℝ) ^ (-2.70 : ℝ) - 0.0020| < 0.00005 := by
  have m := l0020
  have m' := abs_lt.1 m
  refine ⟨m, by norm_num, by norm_num, by linarith [m'.1], by linarith [m'.2], fun h hh => (pH_iff hh _).1 rfl, ?_⟩
  exact obrat270 (by positivity) ((pH_iff (by positivity) _).2 rfl)

example := koncentracija_0020.2.2.2.2.2.1 1 (by norm_num)

/-- Točki na krivulji pH = −log c: 0,01 → 2,00 in desetkrat več → 1,00.
trditev: KEM-SS-2/ph#krivulja
besedilo: »Označeni sta raztopina iz uganke ($c = 0{,}01\,\text{mol/L}$, pH $2{,}00$) in desetkrat bolj koncentrirana s pH $1{,}00$.« -/
theorem krivulja : pH 0.01 = 2.00 ∧ (10 * 0.01 : ℝ) = 0.1 ∧ pH (10 * 0.01) = 1.00 := by
  refine ⟨by rw [pH001]; norm_num, by norm_num, ?_⟩
  rw [show (10 * 0.01 : ℝ) = 0.1 by norm_num, pH01]; norm_num

/-- Razpolovitev koncentracije pH vedno dvigne za log 2 ≈ 0,30.
trditev: KEM-SS-2/ph#razpolovitev-splosno
besedilo: »koncentracijo razpolovi na $0{,}005\,\text{mol/L}$: pH zraste z $2{,}00$ na $2{,}30$. Nato pojdi na $0{,}1\,\text{mol/L}$ in jo razpolovi na $0{,}05\,\text{mol/L}$: pH zraste z $1{,}00$ na $1{,}30$. Razpolovitev pomeni deljenje z $2$, logaritem pa deljenje spremeni v odštevanje: $-\log\frac{c}{2} = -\log c + \log 2$. Zato razpolovitev pH vedno dvigne za enakih $\log 2 \approx 0{,}30$.« -/
theorem razpolovitev_splosno : pH 0.01 = 2 ∧ (0.01 / 2 : ℝ) = 0.005 ∧ |pH 0.005 - 2.30| < 0.005 ∧ pH 0.1 = 1 ∧ (0.1 / 2 : ℝ) = 0.05 ∧
    |pH 0.05 - 1.30| < 0.005 ∧ (∀ c : ℝ, 0 < c → -Real.logb 10 (c / 2) = -Real.logb 10 c + Real.logb 10 2) ∧ |Real.logb 10 2 - 0.30| < 0.005 := by
  have m := abs_lt.1 l2
  unfold pH at m
  refine ⟨pH001, by norm_num, ?_, pH01, by norm_num, l05, fun c hc => ?_, ?_⟩
  · have := l0050
    rwa [show (0.0050 : ℝ) = 0.005 by norm_num] at this
  · rw [Real.logb_div hc.ne' (by norm_num)]; ring
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := razpolovitev_splosno.2.2.2.2.2.2.1 1 (by norm_num)

/-- Enako zmanjšanje za 0,005 dvigne pH pri 0,01 za ≈ 0,30, pri 0,1 za ≈ 0,02.
trditev: KEM-SS-2/ph#enak-odvzem
besedilo: »zmanjšanje za $0{,}005\,\text{mol/L}$ pri $0{,}01\,\text{mol/L}$ dvigne pH za $0{,}30$, pri $0{,}1\,\text{mol/L}$ pa le za približno $0{,}02$.« -/
theorem enak_odvzem : |pH (0.01 - 0.005) - pH 0.01 - 0.30| < 0.005 ∧ |pH (0.1 - 0.005) - pH 0.1 - 0.02| < 0.005 := by
  rw [show (0.01 - 0.005 : ℝ) = 0.0050 by norm_num, show (0.1 - 0.005 : ℝ) = 0.095 by norm_num, pH001, pH01]
  have a := abs_lt.1 l0050
  have b := abs_lt.1 l095
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]

/-! ## Rešeni primeri -/

/-- Formula primera 1: pri močni enoprotonski kislini je pH = −log c.
trditev: KEM-SS-2/ph#p1-formula
besedilo: »$[\mathrm{H_3O^+}] = c(\mathrm{HCl})$, $\quad \mathrm{pH} = -\log[\mathrm{H_3O^+}]$« -/
theorem p1_formula (n nH V c h : ℝ) (hn : nH = 1 * n) (hc : c = n / V) (hh : h = nH / V) : h = c ∧ pH h = -Real.logb 10 c := by
  have := (mocna_kislina n nH V c h hn hc hh).1
  exact ⟨this, by rw [this]; rfl⟩

example := p1_formula 1 1 2 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Popolna oddaja protona: [H₃O⁺] = 0,030.
trditev: KEM-SS-2/ph#p1-korak1
besedilo: »$\mathrm{HCl}$ odda proton popolnoma, zato je $[\mathrm{H_3O^+}] = 0{,}030\,\text{mol/L}$.« -/
theorem p1_korak1 (n nH V h : ℝ) (hn : nH = 1 * n) (hc : n / V = 0.030) (hh : h = nH / V) : h = 0.030 := by
  rw [hh, hn, one_mul, hc]

example := p1_korak1 0.030 0.030 1 0.030 (by norm_num) (by norm_num) (by norm_num)

/-- Ocena: 0,030 je med 10⁻² in 10⁻¹, zato je pH med 1 in 2.
trditev: KEM-SS-2/ph#p1-ocena
besedilo: »$0{,}030$ leži med $10^{-2}$ in $10^{-1}$, zato bo pH med $1$ in $2$.« -/
theorem p1_ocena : (10 : ℝ) ^ (-2 : ℤ) < 0.030 ∧ (0.030 : ℝ) < (10 : ℝ) ^ (-1 : ℤ) ∧ 1 < pH 0.030 ∧ pH 0.030 < 2 := by
  have m := abs_lt.1 l030
  exact ⟨by norm_num, by norm_num, by linarith [m.1], by linarith [m.2]⟩

/-- −log 0,030 ≈ 1,52.
trditev: KEM-SS-2/ph#p1-ph
besedilo: »$\mathrm{pH} = -\log 0{,}030 \approx 1{,}52$.« -/
theorem p1_ph (h : ℝ) (hh : h = 0.030) : pH h = -Real.logb 10 0.030 ∧ |pH h - 1.52| < 0.005 := by subst hh; exact ⟨rfl, l030⟩

example := p1_ph 0.030 rfl

/-- pH 1,52 je v območju od 1,5 do 3,5; H₃O⁺ je skoraj 100-krat (več kot 90-krat) več kot pri pH 3,5.
trditev: KEM-SS-2/ph#p1-odgovor
besedilo: »vzorec ima pH $1{,}52$, kar je še v običajnem območju želodčnega soka. Do zgornje meje $3{,}5$ sta skoraj dve enoti pH; ker vsaka enota pomeni faktor $10$, ima vzorec skoraj $100$-krat več oksonijevih ionov kot sok s pH $3{,}5$.« -/
theorem p1_odgovor : |pH 0.030 - 1.52| < 0.005 ∧ 1.5 < pH 0.030 ∧ pH 0.030 < 3.5 ∧ |(3.5 - pH 0.030) - 2| < 0.03 ∧ 3.5 - pH 0.030 < 2 ∧
    (∀ h : ℝ, 0 < h → pH h = 3.5 → 90 * h < 0.030 ∧ 0.030 < 100 * h) := by
  have hz := pH_sp 0.030 50 76 (by norm_num) (by norm_num) (by norm_num)
  have m := abs_lt.1 l030
  norm_num at hz
  refine ⟨l030, by linarith [m.1], by linarith [m.2], ?_, by linarith [m.1], fun h hh k => ?_⟩
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · have e : pH 0.030 = pH h - (3.5 - pH 0.030) := by rw [k]; ring
    have q := p35
    rw [pH_iff hh] at k
    rw [show ((-7 : ℝ) / 2) = -3.5 by norm_num, ← k] at q
    norm_num at q ⊢
    constructor <;> linarith [q.1, q.2]

example := p1_odgovor.2.2.2.2.2 ((10 : ℝ) ^ (-3.5 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- Formula primera 2: dva iona OH⁻ na formulsko enoto.
trditev: KEM-SS-2/ph#p2-formula
besedilo: »$[\mathrm{OH^-}] = 2 \cdot c$, $\quad \mathrm{pOH} = -\log[\mathrm{OH^-}]$, $\quad \mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem p2_formula (n nOH V c h oh : ℝ) (hn : nOH = 2 * n) (hc : c = n / V) (ho : oh = nOH / V) (hh : 0 < h) (hK : h * oh = Kw) :
    oh = 2 * c ∧ pOH oh = -Real.logb 10 oh ∧ pH h = 14 - pOH oh :=
  ⟨by rw [ho, hn, hc, mul_div_assoc], rfl, by linarith [vsota14 hh hK]⟩

example := p2_formula (1 / 200) (1 / 100) 1 (1 / 200) (10 ^ (-12 : ℤ)) (1 / 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Kw])

/-- [OH⁻] = 2 · 0,0025 = 0,0050.
trditev: KEM-SS-2/ph#p2-oh
besedilo: »$[\mathrm{OH^-}] = 2 \cdot 0{,}0025\,\text{mol/L} = 0{,}0050\,\text{mol/L}$.« -/
theorem p2_oh (c oh : ℝ) (hc : c = 0.0025) (ho : oh = 2 * c) : oh = 2 * 0.0025 ∧ (2 * 0.0025 : ℝ) = 0.0050 := by
  subst hc; exact ⟨ho, by norm_num⟩

example := p2_oh 0.0025 0.005 rfl (by norm_num)

/-- pOH ≈ 2,30, med 2 in 3.
trditev: KEM-SS-2/ph#p2-poh
besedilo: »$\mathrm{pOH} = -\log 0{,}0050 \approx 2{,}30$. Ocena: $0{,}0050$ leži med $10^{-3}$ in $10^{-2}$, zato je pOH med $2$ in $3$.« -/
theorem p2_poh : |pOH 0.0050 - 2.30| < 0.005 ∧ (10 : ℝ) ^ (-3 : ℤ) < 0.0050 ∧ (0.0050 : ℝ) < (10 : ℝ) ^ (-2 : ℤ) ∧ 2 < pOH 0.0050 ∧ pOH 0.0050 < 3 := by
  have m := abs_lt.1 l0050
  rw [pOH_pH]
  exact ⟨l0050, by norm_num, by norm_num, by linarith [m.1], by linarith [m.2]⟩

/-- pH = 14 − 2,30 = 11,70 (na dve decimalki tudi brez vmesnega zaokroževanja).
trditev: KEM-SS-2/ph#p2-ph
besedilo: »$\mathrm{pH} = 14 - 2{,}30 = 11{,}70$.« -/
theorem p2_ph (h oh c : ℝ) (hc : c = 0.0025) (ho : oh = 2 * c) (hh : 0 < h) (hK : h * oh = Kw) :
    (14 - 2.30 : ℝ) = 11.70 ∧ |pH h - 11.70| < 0.005 := by
  have s := vsota14 hh hK
  rw [ho, hc, show (2 * 0.0025 : ℝ) = 0.0050 by norm_num, pOH_pH] at s
  have m := abs_lt.1 l0050
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := p2_ph (2 * 10 ^ (-12 : ℤ)) 0.005 0.0025 rfl (by norm_num) (by norm_num) (by norm_num [Kw])

/-- Preverjanje z ionskim produktom.
trditev: KEM-SS-2/ph#p2-kontrola
besedilo: »$[\mathrm{H_3O^+}] = 10^{-11{,}70} \approx 2{,}0 \cdot 10^{-12}\,\text{mol/L}$ in $2{,}0 \cdot 10^{-12} \cdot 0{,}0050 = 1{,}0 \cdot 10^{-14}$.« -/
theorem p2_kontrola (h : ℝ) (hh : 0 < h) (hp : pH h = 11.70) : h = (10 : ℝ) ^ (-11.70 : ℝ) ∧
    |h - 2.0 * (10 : ℝ) ^ (-12 : ℤ)| < 0.05 * (10 : ℝ) ^ (-12 : ℤ) ∧
    2.0 * (10 : ℝ) ^ (-12 : ℤ) * 0.0050 = 1.0 * (10 : ℝ) ^ (-14 : ℤ) := by
  have m := p1170
  rw [pH_iff hh] at hp
  have e : ((-117 : ℝ) / 10) = -11.70 := by norm_num
  rw [e, ← hp] at m
  refine ⟨hp, ?_, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := p2_kontrola ((10 : ℝ) ^ (-11.70 : ℝ)) (by positivity) ((pH_iff (by positivity) _).2 rfl)

/-- pOH iz pH in obratni račun [OH⁻] = 10^(−pOH).
trditev: KEM-SS-2/ph#p3-formula
besedilo: »$\mathrm{pOH} = 14 - \mathrm{pH}$, $\quad [\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$« -/
theorem p3_formula (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : pOH oh = 14 - pH h ∧ oh = (10 : ℝ) ^ (-pOH oh) :=
  ⟨by linarith [vsota14 hh hK], (pH_iff (oh_poz hh hK) _).1 rfl⟩

example := p3_formula (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Iz c = n/V in M = m/n.
trditev: KEM-SS-2/ph#p3-formula2
besedilo: »$n = c \cdot V$, $\quad m = n \cdot M$« -/
theorem p3_formula2 (n c V m M : ℝ) (hV : V ≠ 0) (hn : n ≠ 0) (hc : c = n / V) (hM : M = m / n) : n = c * V ∧ m = n * M := by
  rw [hc, hM]; constructor <;> field_simp

example := p3_formula2 2 1 2 80 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pOH = 14 − 11,00 = 3,00.
trditev: KEM-SS-2/ph#p3-poh
besedilo: »$\mathrm{pOH} = 14 - 11{,}00 = 3{,}00$.« -/
theorem p3_poh (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hp : pH h = 11.00) : pOH oh = 14 - 11.00 ∧ (14 - 11.00 : ℝ) = 3.00 :=
  ⟨by rw [← hp]; linarith [vsota14 hh hK], by norm_num⟩

example := p3_poh (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) (by norm_num) (by norm_num [Kw]) (by rw [pH_pot]; norm_num)

/-- [OH⁻] = 10⁻³ in zato c(NaOH) = 10⁻³ (en ion OH⁻ na enoto).
trditev: KEM-SS-2/ph#p3-c
besedilo: »$[\mathrm{OH^-}] = 10^{-3}\,\text{mol/L}$. Ker $\mathrm{NaOH}$ popolnoma disociira, je tudi $c(\mathrm{NaOH}) = 10^{-3}\,\text{mol/L}$.« -/
theorem p3_c (oh c : ℝ) (ho : 0 < oh) (hp : pOH oh = 3) (hc : oh = 1 * c) : oh = (10 : ℝ) ^ (-3 : ℤ) ∧ c = (10 : ℝ) ^ (-3 : ℤ) := by
  have e := (pH_iffz ho 3).1 (by exact_mod_cast hp)
  exact ⟨e, by linarith⟩

example := p3_c 0.001 0.001 (by norm_num) pH0001 (by norm_num)

/-- Množina n = c · V z V v litrih.
trditev: KEM-SS-2/ph#p3-n
besedilo: »$n = 0{,}001\,\text{mol/L} \cdot 0{,}250\,\text{L} = 0{,}00025\,\text{mol}$.« -/
theorem p3_n (n c V : ℝ) (hc : c = 0.001) (hV : V = 250 / 1000) (hn : n = c * V) : n = 0.001 * 0.250 ∧ (0.001 * 0.250 : ℝ) = 0.00025 := by
  subst hc; subst hV; subst hn; norm_num

example := p3_n 0.00025 0.001 0.25 rfl (by norm_num) (by norm_num)

/-- Masa m = n · M.
trditev: KEM-SS-2/ph#p3-m
besedilo: »Masa: $m = 0{,}00025\,\text{mol} \cdot 40{,}0\,\text{g/mol} = 0{,}010\,\text{g}$.« -/
theorem p3_m (n M m : ℝ) (hn : n = 0.00025) (hM : M = 40.0) (hm : m = n * M) : m = 0.00025 * 40.0 ∧ (0.00025 * 40.0 : ℝ) = 0.010 := by
  subst hn; subst hM; exact ⟨hm, by norm_num⟩

example := p3_m 0.00025 40.0 0.01 rfl rfl (by norm_num)

/-- Od pH do mase: 0,010 g = 10 mg.
trditev: KEM-SS-2/ph#p3-odgovor
besedilo: »raztopiti morajo $0{,}010\,\text{g}$ ($10\,\text{mg}$) $\mathrm{NaOH}$. Izbrani pH $11{,}00$ leži znotraj ocene $10{,}1$ do $11{,}6$.« -/
theorem p3_odgovor (h oh c n m : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hp : pH h = 11) (hc : oh = 1 * c) (hn : n = c * 0.250) (hm : m = n * 40) :
    m = 0.010 ∧ 1000 * m = 10 ∧ (10.1 : ℝ) < pH h ∧ pH h < 11.6 := by
  have p := (p3_poh h oh hh hK (by rw [hp]; norm_num)).1
  have e := (p3_c oh c (oh_poz hh hK) (by rw [p]; norm_num) hc).2
  have hm' : m = 0.010 := by rw [hm, hn, e]; norm_num
  exact ⟨hm', by rw [hm']; norm_num, by rw [hp]; norm_num, by rw [hp]; norm_num⟩

example := p3_odgovor (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) (10 ^ (-3 : ℤ)) 0.00025 0.01 (by norm_num) (by norm_num [Kw]) (by rw [pH_pot]; norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Redčenje: množina se ohrani, zato c₁V₁ = c₂V₂ in pH = −log(c₁V₁/V₂).
trditev: KEM-SS-2/ph#p4-formula
besedilo: »$c_1 \cdot V_1 = c_2 \cdot V_2$, $\quad \mathrm{pH} = -\log c_2$« -/
theorem p4_formula (n c1 V1 c2 V2 : ℝ) (h1 : V1 ≠ 0) (h2 : V2 ≠ 0) (hc1 : c1 = n / V1) (hc2 : c2 = n / V2) :
    c1 * V1 = c2 * V2 ∧ pH c2 = -Real.logb 10 c2 := by
  refine ⟨?_, rfl⟩
  rw [hc1, hc2]; field_simp

example := p4_formula 1 1 1 (1 / 2) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- c₂ = c₁V₁/V₂; vrednost je enaka, če sta prostornini v kateri koli skupni enoti (faktor k, npr. 1/1000).
trditev: KEM-SS-2/ph#p4-c2
besedilo: »$c_2 = \dfrac{c_1 \cdot V_1}{V_2}$. Enoti mL se pokrajšata, zato pretvorba ni potrebna.« -/
theorem p4_c2 (c1 V1 c2 V2 k : ℝ) (h2 : V2 ≠ 0) (hk : k ≠ 0) (h : c1 * V1 = c2 * V2) : c2 = c1 * V1 / V2 ∧ c1 * (k * V1) / (k * V2) = c1 * V1 / V2 :=
  ⟨by rw [h]; field_simp, by field_simp⟩

example := p4_c2 1 1 (1 / 2) 2 (1 / 1000) (by norm_num) (by norm_num) (by norm_num)

/-- c₂ = 0,0030, pH ≈ 2,52; redčenje približno 33-krat, log 33 ≈ 1,52, manj kot dve enoti.
trditev: KEM-SS-2/ph#p4-resitev
besedilo: »$c_2 = \dfrac{0{,}10 \cdot 15{,}0}{500}\,\text{mol/L} = 0{,}0030\,\text{mol/L}$ in $\mathrm{pH} = -\log 0{,}0030 \approx 2{,}52$. Raztopino smo razredčili približno $33$-krat, zato je pH zrasel z $1{,}00$ na $2{,}52$: za $\log 33 \approx 1{,}52$, torej manj kot dve enoti.« -/
theorem p4_resitev (c2 : ℝ) (h : 0.10 * 15.0 = c2 * 500) : c2 = 0.10 * 15.0 / 500 ∧ c2 = 0.0030 ∧ |pH c2 - 2.52| < 0.005 ∧
    |(500 / 15.0 : ℝ) - 33| < 0.5 ∧ pH 0.10 = 1.00 ∧ |Real.logb 10 33 - 1.52| < 0.005 ∧ |(pH c2 - pH 0.10) - 1.52| < 0.005 ∧ pH c2 - pH 0.10 < 2 := by
  have e : c2 = 0.0030 := by norm_num at h ⊢; linarith
  have m := l0030
  have m' := abs_lt.1 m
  have k := abs_lt.1 l33
  have o : pH 0.10 = 1 := by rw [show (0.10 : ℝ) = 0.1 by norm_num, pH01]
  unfold pH at k
  refine ⟨by rw [e]; norm_num, e, by rw [e]; exact m, by rw [abs_lt]; norm_num, by rw [o]; norm_num, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [e, o, abs_lt]; constructor <;> linarith [m'.1, m'.2]
  · rw [e, o]; linarith [m'.2]

example := p4_resitev 0.0030 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- log 10⁻³ = −3 je negativen; pravi pH je 3.
trditev: KEM-SS-2/ph#napaka-minus
besedilo: »$\log 10^{-3} = -3$ in tam ostane, dobi negativen pH za navadno razredčeno kislino. Definicija ima minus: $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$, zato je pH $3$.« -/
theorem napaka_minus : Real.logb 10 ((10 : ℝ) ^ (-3 : ℤ)) = -3 ∧ (-3 : ℝ) < 0 ∧ pH ((10 : ℝ) ^ (-3 : ℤ)) = 3 := by
  have h := pH_pot (-3)
  norm_num at h
  have h' := h; unfold pH at h'
  norm_num
  exact ⟨by linarith, h⟩

/-- Pri bazični raztopini je −log[OH⁻] pod 7, pravi pH = 14 − pOH pa nad 7.
trditev: KEM-SS-2/ph#napaka-poh
besedilo: »Pri bazi je $-\log[\mathrm{OH^-}]$ šele pOH. Kdor se tu ustavi, za bazo dobi pH pod $7$, kar je nesmiselno. Popravek: $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem napaka_poh (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hb : h < oh) : -Real.logb 10 oh < 7 ∧ pH h = 14 - pOH oh ∧ 7 < pH h := by
  have s := vsota14 hh hK
  have k := (kislo hh hK).2.2.2 hb
  have : pOH oh < 7 := by linarith
  exact ⟨this, by linarith, k⟩

example := napaka_poh (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) (by norm_num) (by norm_num [Kw]) (by norm_num)

/-- Dve skupini OH: [OH⁻] = 2c, kar ni c.
trditev: KEM-SS-2/ph#napaka-dva-oh
besedilo: »Pri $\mathrm{Ba(OH)_2}$ ali $\mathrm{Ca(OH)_2}$ je $[\mathrm{OH^-}] = 2 \cdot c$, ne $c$.« -/
theorem napaka_dva_oh (n nOH V c oh : ℝ) (hc0 : 0 < c) (hn : nOH = 2 * n) (hc : c = n / V) (ho : oh = nOH / V) : oh = 2 * c ∧ oh ≠ c := by
  have e : oh = 2 * c := by rw [ho, hn, hc, mul_div_assoc]
  exact ⟨e, by intro k; linarith⟩

example := napaka_dva_oh 1 2 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Lestvica je logaritemska: dve enoti pomenita faktor 100, ne 2.
trditev: KEM-SS-2/ph#napaka-linearno
besedilo: »Vsaka enota pomeni faktor $10$, dve enoti faktor $100$.« -/
theorem napaka_linearno (h h' : ℝ) (hh : 0 < h) (hh' : 0 < h') : (pH h' = pH h + 1 → h = 10 * h') ∧ (pH h' = pH h + 2 → h = 100 * h') := by
  constructor <;> intro k
  · have := korak hh hh' 1 (by rw [k]; norm_num)
    rw [this]; norm_num; ring
  · have := korak hh hh' 2 (by rw [k]; norm_num)
    rw [this]; norm_num; ring

example := (napaka_linearno 0.01 0.001 (by norm_num) (by norm_num)).1 (by rw [pH001, pH0001]; norm_num)

/-- 250 namesto 0,250 L da 10 g namesto 0,010 g (tisočkrat preveč).
trditev: KEM-SS-2/ph#napaka-ml
besedilo: »Kdor v Primeru 3 vstavi $250$ namesto $0{,}250\,\text{L}$, dobi $10\,\text{g}$ namesto $0{,}010\,\text{g}$.« -/
theorem napaka_ml : (0.001 * 250 * 40 : ℝ) = 10 ∧ (0.001 * 0.250 * 40 : ℝ) = 0.010 ∧ (10 : ℝ) ≠ 0.010 := by norm_num

/-- Definiciji in obratni račun.
trditev: KEM-SS-2/ph#povzetek-1
besedilo: »$\mathrm{pH} = -\log[\mathrm{H_3O^+}]$ in $\mathrm{pOH} = -\log[\mathrm{OH^-}]$; obratno $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$.« -/
theorem povzetek_1 (h oh : ℝ) (hh : 0 < h) : pH h = -Real.logb 10 h ∧ pOH oh = -Real.logb 10 oh ∧ h = (10 : ℝ) ^ (-pH h) :=
  ⟨rfl, rfl, (pH_iff hh _).1 rfl⟩

example := povzetek_1 1 1 (by norm_num)

/-- [H₃O⁺][OH⁻] = 10⁻¹⁴ natanko tedaj, ko je pH + pOH = 14.
trditev: KEM-SS-2/ph#povzetek-2
besedilo: »Pri $25\,^\circ\mathrm{C}$: $[\mathrm{H_3O^+}] \cdot [\mathrm{OH^-}] = 10^{-14}$, torej $\mathrm{pH} + \mathrm{pOH} = 14$.« -/
theorem povzetek_2 (h oh : ℝ) (hh : 0 < h) (ho : 0 < oh) : h * oh = (10 : ℝ) ^ (-14 : ℤ) ↔ pH h + pOH oh = 14 := by
  refine ⟨fun k => vsota14 hh k, fun k => ?_⟩
  rw [← pH_inj (by positivity) (by positivity), pH_mul hh ho, pH_pot, ← pOH_pH oh, k]; norm_num

example := povzetek_2 1 1 (by norm_num) (by norm_num)

/-- Kislo, nevtralno, bazično.
trditev: KEM-SS-2/ph#povzetek-3
besedilo: »pH pod $7$ kislo, $7$ nevtralno, nad $7$ bazično.« -/
theorem povzetek_3 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : (pH h < 7 ↔ oh < h) ∧ (pH h = 7 ↔ h = oh) ∧ (7 < pH h ↔ h < oh) := kislo hh hK

example := povzetek_3 (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Koncentracija ionov močne kisline (en proton) in močne baze (z skupin OH); ioni iz vode so zanemarjeni.
trditev: KEM-SS-2/ph#povzetek-4
besedilo: »Če raztopina ni zelo razredčena, velja za močno enoprotonsko kislino: $[\mathrm{H_3O^+}] = c$, za močno bazo: $[\mathrm{OH^-}] = c$ oziroma $2c$ pri dveh skupinah $\mathrm{OH}$.« -/
theorem povzetek_4 (n V c : ℝ) (z : ℕ) (hc : c = n / V) : (1 * n) / V = c ∧ (z = 1 → (z * n) / V = c) ∧ (z = 2 → (z * n) / V = 2 * c) := by
  refine ⟨by rw [hc, one_mul], fun k => by rw [hc, k]; norm_num, fun k => by rw [hc, k, mul_div_assoc]; norm_num⟩

example := (povzetek_4 1 1 1 2 (by norm_num)).2.2 rfl

/-- Pri bazi najprej pOH = −log(z c), nato pH = 14 − pOH.
trditev: KEM-SS-2/ph#povzetek-5
besedilo: »Pri bazi najprej pOH, nato $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem povzetek_5 (h oh z c : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (ho : oh = z * c) : pH h = 14 - pOH (z * c) := by
  rw [← ho]; linarith [vsota14 hh hK]

example := povzetek_5 (10 ^ (-11 : ℤ)) (10 ^ (-3 : ℤ)) 1 (10 ^ (-3 : ℤ)) (by norm_num) (by norm_num [Kw]) (by norm_num)

/-- Ena enota pH je desetkratna razlika koncentracije.
trditev: KEM-SS-2/ph#povzetek-6
besedilo: »Ena enota pH pomeni desetkratno razliko v koncentraciji oksonijevih ionov.« -/
theorem povzetek_6 (h h' : ℝ) (hh : 0 < h) (hh' : 0 < h') : pH h' = pH h + 1 ↔ h = 10 * h' := by
  refine ⟨(napaka_linearno h h' hh hh').1, fun k => ?_⟩
  rw [k, pH_mul (by norm_num) hh', show (10 : ℝ) = 10 ^ (1 : ℤ) by norm_num, pH_pot]; norm_num

example := povzetek_6 1 1 (by norm_num) (by norm_num)

/-- Stopnica više: desetkrat manj H₃O⁺; 1 mmol/L = 0,001 mol/L (stolpci pH 1, 2, 3 so 100, 10, 1 mmol/L).
trditev: KEM-SS-2/ph#stopnice
besedilo: »Vsaka stopnica više pomeni **desetkrat manj** oksonijevih ionov. Stolpci kažejo koncentracijo v milimolih na liter ($1\,\text{mmol/L} = 0{,}001\,\text{mol/L}$):« -/
theorem stopnice : (∀ h h' : ℝ, 0 < h → 0 < h' → pH h' = pH h + 1 → h' = h / 10) ∧ pH (1 * 0.001) = 3 ∧ pH (10 * 0.001) = 2 ∧ pH (100 * 0.001) = 1 := by
  refine ⟨faktor_deset.2.1, ?_, ?_, ?_⟩
  · rw [show (1 * 0.001 : ℝ) = 0.001 by norm_num, pH0001]
  · rw [show (10 * 0.001 : ℝ) = 0.01 by norm_num, pH001]
  · rw [show (100 * 0.001 : ℝ) = 0.1 by norm_num, pH01]

example := stopnice.1 0.01 0.001 (by norm_num) (by norm_num) (by rw [pH001, pH0001]; norm_num)

/-! ## Bolj natančno -/

/-- Pravilo za logaritem produkta, uporabljeno na ionskem produktu.
trditev: KEM-SS-2/ph#natancno-1
besedilo: »**Od kod $\mathrm{pH} + \mathrm{pOH} = 14$.** Logaritmiramo ionski produkt vode in uporabimo pravilo $\log(a \cdot b) = \log a + \log b$:« -/
theorem natancno_1 : (∀ a b : ℝ, 0 < a → 0 < b → Real.logb 10 (a * b) = Real.logb 10 a + Real.logb 10 b) ∧
    ∀ h oh : ℝ, 0 < h → h * oh = Kw → pH h + pOH oh = 14 :=
  ⟨fun _ _ ha hb => Real.logb_mul ha.ne' hb.ne', fun _ _ hh hK => vsota14 hh hK⟩

example := natancno_1.2 (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Vsota logaritmov je −14.
trditev: KEM-SS-2/ph#natancno-2
besedilo: »$$\log[\mathrm{H_3O^+}] + \log[\mathrm{OH^-}] = -14$$« -/
theorem natancno_2 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : Real.logb 10 h + Real.logb 10 oh = -14 := by
  have := vsota14 hh hK; unfold pH pOH at this; linarith

example := natancno_2 (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- V čisti vodi (h = oh) je koncentracija 10⁻⁷ in pH 7.
trditev: KEM-SS-2/ph#natancno-3
besedilo: »Ko pomnožimo z $-1$, dobimo $\mathrm{pH} + \mathrm{pOH} = 14$. V čisti vodi sta koncentraciji enaki, $10^{-7}\,\text{mol/L}$, zato je pH $7$.« -/
theorem natancno_3 (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : (-1 * (Real.logb 10 h + Real.logb 10 oh) = pH h + pOH oh) ∧ pH h + pOH oh = 14 ∧
    (h = oh → h = (10 : ℝ) ^ (-7 : ℤ) ∧ oh = (10 : ℝ) ^ (-7 : ℤ) ∧ pH h = 7) := by
  refine ⟨by unfold pH pOH; ring, vsota14 hh hK, fun k => ?_⟩
  have p := (kislo hh hK).2.1.2 k
  have e := (pH_iffz hh 7).1 (by exact_mod_cast p)
  exact ⟨e, k ▸ e, p⟩

example := (natancno_3 (10 ^ (-7 : ℤ)) (10 ^ (-7 : ℤ)) (by norm_num) (by norm_num [Kw])).2.2 rfl

/-- pomozno -/
theorem razredcena {x : ℝ} (hx : 0 < x) (h : x * (x - (10 : ℝ) ^ (-8 : ℤ)) = Kw) : 1.045 / 10 ^ 7 < x ∧ x < 1.055 / 10 ^ 7 := by
  unfold Kw at h
  norm_num at h ⊢
  constructor <;> nlinarith

/-- pomozno -/
theorem razredcena_ph {x : ℝ} (hx : 0 < x) (h : x * (x - (10 : ℝ) ^ (-8 : ℤ)) = Kw) : |pH x - 6.98| < 0.005 := by
  have m := razredcena hx h
  have a := (pH_lt hx (by norm_num)).2 m.1
  have b := (pH_lt (by norm_num) hx).2 m.2
  have a' := abs_lt.1 l1045
  have b' := abs_lt.1 l1055
  rw [abs_lt]; constructor <;> linarith [a'.2, b'.1]

/-- pomozno -/
theorem razredcena_obstaja : ∃ x : ℝ, 0 < x ∧ x * (x - (10 : ℝ) ^ (-8 : ℤ)) = Kw := by
  refine ⟨((10 : ℝ) ^ (-8 : ℤ) + √((10 : ℝ) ^ (-16 : ℤ) + 4 * (10 : ℝ) ^ (-14 : ℤ))) / 2, by positivity, ?_⟩
  have s := Real.sq_sqrt (show (0 : ℝ) ≤ (10 : ℝ) ^ (-16 : ℤ) + 4 * (10 : ℝ) ^ (-14 : ℤ) by positivity)
  unfold Kw
  norm_num at s ⊢
  nlinarith

/-- HCl s c = 10⁻⁸: iz ravnotežja nabojev h = c + oh in ionskega produkta je h ≈ 1,05·10⁻⁷ in pH ≈ 6,98, ne 8.
trditev: KEM-SS-2/ph#meje-racuna
besedilo: »Raztopina $\mathrm{HCl}$ s $c = 10^{-8}\,\text{mol/L}$ nima pH $8$, ampak približno $6{,}98$: označimo $x = [\mathrm{H_3O^+}]$. Kislina prispeva $10^{-8}\,\text{mol/L}$, preostali oksonijevi ioni nastanejo iz vode, vsak skupaj z enim $\mathrm{OH^-}$. Zato je $[\mathrm{OH^-}] = x - 10^{-8}$ in iz ionskega produkta $x \cdot (x - 10^{-8}) = 10^{-14}$ dobimo $x \approx 1{,}05 \cdot 10^{-7}\,\text{mol/L}$.« -/
theorem meje_racuna : (∃ x oh : ℝ, 0 < x ∧ x * oh = Kw ∧ x = (10 : ℝ) ^ (-8 : ℤ) + oh) ∧
    ∀ x oh : ℝ, 0 < x → x * oh = Kw → x = (10 : ℝ) ^ (-8 : ℤ) + oh →
      oh = x - (10 : ℝ) ^ (-8 : ℤ) ∧ x * (x - (10 : ℝ) ^ (-8 : ℤ)) = (10 : ℝ) ^ (-14 : ℤ) ∧
      |x - 1.05 * (10 : ℝ) ^ (-7 : ℤ)| < 0.005 * (10 : ℝ) ^ (-7 : ℤ) ∧ |pH x - 6.98| < 0.005 ∧ pH x ≠ 8 := by
  constructor
  · obtain ⟨x, hx, h⟩ := razredcena_obstaja
    exact ⟨x, x - (10 : ℝ) ^ (-8 : ℤ), hx, h, by ring⟩
  · intro x oh hx hK hn
    have e : oh = x - (10 : ℝ) ^ (-8 : ℤ) := by linarith
    have q : x * (x - (10 : ℝ) ^ (-8 : ℤ)) = Kw := by rw [← e]; exact hK
    have m := razredcena hx q
    have p := razredcena_ph hx q
    have p' := abs_lt.1 p
    refine ⟨e, q, ?_, p, fun k => by rw [k] at p'; linarith [p'.2]⟩
    rw [abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

/-- Izpolnljivost: rešitev obstaja. -/
theorem meje_racuna_izpolnljivo : ∃ x : ℝ, |pH x - 6.98| < 0.005 := by
  obtain ⟨x, hx, h⟩ := razredcena_obstaja
  exact ⟨x, (meje_racuna.2 x (x - (10 : ℝ) ^ (-8 : ℤ)) hx h (by ring)).2.2.2.1⟩

/-- Tri desetkratna redčenja kisline s pH 5 dajo c = 10⁻⁸ (pH 6,98); preprost račun po šestih redčenjih pH 11.
trditev: KEM-SS-2/ph#slika-redcenje
besedilo: »Po treh redčenjih je $c = 10^{-8}\,\text{mol/L}$ in pH $6{,}98$. Preprost račun (črtkana črta) bi po šestih redčenjih dal pH $11$« -/
theorem slika_redcenje : (10 : ℝ) ^ (-5 : ℤ) / 10 ^ 3 = (10 : ℝ) ^ (-8 : ℤ) ∧
    (∀ x : ℝ, 0 < x → x * (x - (10 : ℝ) ^ (-8 : ℤ)) = Kw → |pH x - 6.98| < 0.005) ∧ pH ((10 : ℝ) ^ (-5 : ℤ) / 10 ^ 6) = 11 := by
  refine ⟨by norm_num, fun x hx h => razredcena_ph hx h, ?_⟩
  rw [show (10 : ℝ) ^ (-5 : ℤ) / 10 ^ 6 = (10 : ℝ) ^ (-11 : ℤ) by norm_num, pH_pot]; norm_num

/-- Izpolnljivost: enačba za [H₃O⁺] ima pozitivno rešitev. -/
theorem slika_redcenje_izpolnljivo : ∃ x : ℝ, |pH x - 6.98| < 0.005 := by
  obtain ⟨x, hx, h⟩ := razredcena_obstaja
  exact ⟨x, slika_redcenje.2.1 x hx h⟩

/-- Pri c = 2 je pH ≈ −0,30, torej negativen.
trditev: KEM-SS-2/ph#negativen-ph
besedilo: »pri $c = 2\,\text{mol/L}$ je $-\log 2 \approx -0{,}30$. Negativen pH ni napaka« -/
theorem negativen_ph (h : ℝ) (hh : h = 1 * 2) : |-Real.logb 10 2 - -0.30| < 0.005 ∧ pH h < 0 := by
  have m := l2
  refine ⟨m, ?_⟩
  rw [hh, one_mul]; linarith [(abs_lt.1 m).2]

example := negativen_ph 2 (by norm_num)

/-- c = 2,0·10⁻³ da pH 2,70.
trditev: KEM-SS-2/ph#zaokrozevanje
besedilo: »$c = 2{,}0 \cdot 10^{-3}\,\text{mol/L}$ (dve značilni mesti) da pH $2{,}70$ (dve decimalki).« -/
theorem zaokrozevanje : |pH (2.0 * (10 : ℝ) ^ (-3 : ℤ)) - 2.70| < 0.005 := by
  rw [show (2.0 * (10 : ℝ) ^ (-3 : ℤ)) = 0.0020 by norm_num]; exact l0020

/-! ## Preveri se -/

/-- −log[OH⁻] je pOH; pH je 14 − pOH.
trditev: KEM-SS-2/ph#k1-poh
besedilo: »To je pOH. pH dobiš šele z $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem k1_poh (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : pH h = 14 - -Real.logb 10 oh := by
  have := vsota14 hh hK; unfold pOH at this; linarith

example := k1_poh (10 ^ (-3 : ℤ)) (10 ^ (-11 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Kislina poljubne koncentracije c > 0 (ravnotežje nabojev h = c + oh) ima pH pod 7; pri 10⁻⁸ je pH ≈ 6,98.
trditev: KEM-SS-2/ph#k1-kislina
besedilo: »Kislina ne more biti bazična. Pri tako majhni koncentraciji odločajo ioni iz vode, pH je tik pod $7$.« -/
theorem k1_kislina (h oh c : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hc : 0 < c) (hn : h = c + oh) : pH h < 7 ∧ (c = (10 : ℝ) ^ (-8 : ℤ) → |pH h - 6.98| < 0.005) := by
  refine ⟨(kislo hh hK).1.2 (by linarith), fun k => razredcena_ph hh ?_⟩
  rw [← hK, ← k]; congr 1; linarith

/-- Izpolnljivost: raztopina s c = 10⁻⁸ obstaja. -/
theorem k1_kislina_izpolnljivo : ∃ h : ℝ, pH h < 7 ∧ |pH h - 6.98| < 0.005 := by
  obtain ⟨h, hh, k⟩ := razredcena_obstaja
  have q := k1_kislina h (h - (10 : ℝ) ^ (-8 : ℤ)) ((10 : ℝ) ^ (-8 : ℤ)) hh k (by positivity) (by ring)
  exact ⟨h, q.1, q.2 rfl⟩

/-- Večja koncentracija da manjši pH.
trditev: KEM-SS-2/ph#k1-razlaga
besedilo: »Zaradi minusa v $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$ večja koncentracija da manjši pH.« -/
theorem k1_razlaga (h h' : ℝ) (hh : 0 < h) (k : h < h') : pH h' < pH h := (pH_lt (hh.trans k) hh).2 k

example := k1_razlaga 1 2 (by norm_num) (by norm_num)

/-- pomozno -/
theorem ca_ph {h : ℝ} (hh : 0 < h) (hK : h * 0.0040 = Kw) : |pH h - 11.60| < 0.005 := by
  have s := vsota14 hh hK
  rw [pOH_pH] at s
  have m := abs_lt.1 l0040
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

/-- 2,40 je pOH; pravi pH ≈ 11,60 je drugačen.
trditev: KEM-SS-2/ph#k2-poh
besedilo: »To je pOH. Pri bazi še odštej: $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem k2_poh (h : ℝ) (hh : 0 < h) (hK : h * (2 * 0.0020) = Kw) : |pOH (2 * 0.0020) - 2.40| < 0.005 ∧ pH h = 14 - pOH (2 * 0.0020) ∧ pH h ≠ pOH (2 * 0.0020) := by
  have s := vsota14 hh hK
  rw [show (2 * 0.0020 : ℝ) = 0.0040 by norm_num] at *
  have m := abs_lt.1 l0040
  rw [pOH_pH] at *
  exact ⟨l0040, by linarith, fun k => by linarith [m.1, m.2]⟩

example := k2_poh (2.5 * 10 ^ (-12 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Brez drugega iona dobiš 14 + log 0,0020 ≈ 11,30 namesto ≈ 11,60.
trditev: KEM-SS-2/ph#k2-en-ion
besedilo: »Pozabil si drugi ion $\mathrm{OH^-}$: $[\mathrm{OH^-}] = 2 \cdot c$.« -/
theorem k2_en_ion (h c oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hc : c = 0.0020) (ho : oh = 2 * c) :
    oh = 2 * c ∧ |(14 - pOH c) - 11.30| < 0.005 ∧ 14 - pOH c ≠ pH h := by
  have q := abs_lt.1 (ca_ph hh (by rw [← hK, ho, hc]; norm_num))
  rw [hc, pOH_pH]
  have m := abs_lt.1 l0020
  refine ⟨by rw [ho, hc], ?_, fun k => by linarith [m.1, m.2, q.1, q.2]⟩
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := k2_en_ion (2.5 * 10 ^ (-12 : ℤ)) 0.0020 0.0040 (by norm_num) (by norm_num [Kw]) rfl (by norm_num)

/-- 2,70 je −log c brez dveh korakov.
trditev: KEM-SS-2/ph#k2-log-c
besedilo: »To je $-\log c$. Manjkata drugi ion $\mathrm{OH^-}$ in korak $14 - \mathrm{pOH}$.« -/
theorem k2_log_c (h : ℝ) (hh : 0 < h) (hK : h * 0.0040 = Kw) : |-Real.logb 10 0.0020 - 2.70| < 0.005 ∧ pH h ≠ -Real.logb 10 0.0020 ∧ pH h = 14 - pOH (2 * 0.0020) := by
  have q := abs_lt.1 (ca_ph hh hK)
  have m := abs_lt.1 l0020
  refine ⟨l0020, fun k => ?_, ?_⟩
  · unfold pH at *; linarith [m.1, m.2, q.1, q.2]
  · rw [show (2 * 0.0020 : ℝ) = 0.0040 by norm_num]; linarith [vsota14 hh hK]

example := k2_log_c (2.5 * 10 ^ (-12 : ℤ)) (by norm_num) (by norm_num [Kw])

/-- Ca(OH)₂: pOH ≈ 2,40, pH ≈ 11,60, nad 7.
trditev: KEM-SS-2/ph#k2-razlaga
besedilo: »$[\mathrm{OH^-}] = 2 \cdot 0{,}0020 = 0{,}0040\,\text{mol/L}$, $\mathrm{pOH} = -\log 0{,}0040 \approx 2{,}40$, $\mathrm{pH} = 14 - 2{,}40 = 11{,}60$. Kontrola: baza, pH nad $7$.« -/
theorem k2_razlaga (h c oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hc : c = 0.0020) (ho : oh = 2 * c) :
    oh = 2 * 0.0020 ∧ (2 * 0.0020 : ℝ) = 0.0040 ∧ |pOH oh - 2.40| < 0.005 ∧ pH h = 14 - pOH oh ∧ (14 - 2.40 : ℝ) = 11.60 ∧ |pH h - 11.60| < 0.005 ∧ 7 < pH h := by
  have e : oh = 0.0040 := by rw [ho, hc]; norm_num
  have q := ca_ph hh (by rw [← hK, e])
  refine ⟨by rw [ho, hc], by norm_num, by rw [e]; exact l0040, by linarith [vsota14 hh hK], by norm_num, q, by linarith [(abs_lt.1 q).1]⟩

example := k2_razlaga (2.5 * 10 ^ (-12 : ℤ)) 0.0020 0.0040 (by norm_num) (by norm_num [Kw]) rfl (by norm_num)

/-- Brez minusa v eksponentu dobiš približno 501.
trditev: KEM-SS-2/ph#k3-plus
besedilo: »$10^{+2{,}70} \approx 501$ namesto $10^{-2{,}70}$.« -/
theorem k3_plus : |(10 : ℝ) ^ (2.70 : ℝ) - 501| < 0.5 ∧ (10 : ℝ) ^ (2.70 : ℝ) ≠ (10 : ℝ) ^ (-2.70 : ℝ) := by
  have m := p270p
  rw [show ((27 : ℝ) / 10) = 2.70 by norm_num] at m
  have n := p270
  rw [show ((-27 : ℝ) / 10) = -2.70 by norm_num] at n
  refine ⟨by rw [abs_lt]; constructor <;> linarith [m.1, m.2], fun k => ?_⟩
  rw [k] at m; linarith [m.1, n.2]

/-- pH 2,70 → c = [H₃O⁺] ≈ 0,0020, med 10⁻³ in 10⁻².
trditev: KEM-SS-2/ph#k3-razlaga
besedilo: »Obratni račun: $[\mathrm{H_3O^+}] = 10^{-2{,}70} \approx 0{,}0020\,\text{mol/L}$. $\mathrm{HNO_3}$ je močna enoprotonska kislina, zato je $c = [\mathrm{H_3O^+}]$. Ocena: pH je med $2$ in $3$, torej je $c$ med $10^{-3}$ in $10^{-2}$.« -/
theorem k3_razlaga (h c : ℝ) (hh : 0 < h) (hp : pH h = 2.70) (hc : h = 1 * c) :
    h = (10 : ℝ) ^ (-2.70 : ℝ) ∧ |h - 0.0020| < 0.00005 ∧ c = h ∧ 2 < pH h ∧ pH h < 3 ∧ (10 : ℝ) ^ (-3 : ℤ) < c ∧ c < (10 : ℝ) ^ (-2 : ℤ) := by
  have m := obrat270 hh hp
  have m' := abs_lt.1 m
  have e : c = h := by linarith
  refine ⟨(pH_iff hh _).1 hp, m, e, by rw [hp]; norm_num, by rw [hp]; norm_num, ?_, ?_⟩ <;> rw [e] <;> norm_num at m' ⊢ <;> linarith [m'.1, m'.2]

example := k3_razlaga ((10 : ℝ) ^ (-2.70 : ℝ)) _ (by positivity) ((pH_iff (by positivity) _).2 rfl) (one_mul _).symm

/-- Pri pH 12 je 10⁻¹² koncentracija H₃O⁺, [OH⁻] = 10^(−pOH) = 0,010.
trditev: KEM-SS-2/ph#k4-h
besedilo: »$10^{-12}\,\text{mol/L}$ je $[\mathrm{H_3O^+}]$. Koncentracijo baze da $[\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$.« -/
theorem k4_h (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) (hp : pH h = 12) :
    h = (10 : ℝ) ^ (-12 : ℤ) ∧ oh = (10 : ℝ) ^ (-pOH oh) ∧ oh = 0.010 := by
  have e := (pH_iffz hh 12).1 (by exact_mod_cast hp)
  refine ⟨e, (pH_iff (oh_poz hh hK) _).1 rfl, ?_⟩
  rw [e, Kw] at hK
  apply mul_left_cancel₀ (zpow_ne_zero (-12) (by norm_num : (10 : ℝ) ≠ 0))
  rw [hK]; norm_num

example := k4_h (10 ^ (-12 : ℤ)) (10 ^ (-2 : ℤ)) (by norm_num) (by norm_num [Kw]) (by rw [pH_pot]; norm_num)

/-- Pravilno: n = 0,010 · 0,250 = 0,0025 mol, m = 0,10 g, ne 100 g.
trditev: KEM-SS-2/ph#k4-razlaga
besedilo: »Pravilno: $0{,}0025\,\text{mol} \cdot 40{,}0\,\text{g/mol} = 0{,}10\,\text{g}$.« -/
theorem k4_razlaga (n m : ℝ) (hn : n = 0.010 * (250 / 1000)) (hm : m = n * 40.0) : n = 0.0025 ∧ m = 0.0025 * 40.0 ∧ (0.0025 * 40.0 : ℝ) = 0.10 ∧ m ≠ 0.010 * 250 * 40.0 := by
  have e : n = 0.0025 := by rw [hn]; norm_num
  refine ⟨e, by rw [hm, e], by norm_num, by rw [hm, e]; norm_num⟩

example := k4_razlaga 0.0025 0.1 (by norm_num) (by norm_num)

/-- Vrstni red pH petih raztopin; Ba(OH)₂ z 2c = 0,010 ima višji pH kot NaOH z 0,0080, če pozabiš drugi ion, se zadnji dve zamenjata.
trditev: KEM-SS-2/ph#k5-vrstni-red
besedilo: »pH po vrsti: $1{,}00$; $3{,}00$; $7$; $11{,}90$; $12{,}00$. Bolj koncentrirana kislina ima nižji pH. $\mathrm{Ba(OH)_2}$ da $[\mathrm{OH^-}] = 2 \cdot 0{,}0050 = 0{,}010\,\text{mol/L}$, več kot $\mathrm{NaOH}$ z $0{,}0080\,\text{mol/L}$. Kdor pozabi drugi ion $\mathrm{OH^-}$, zadnji dve zamenja.« -/
theorem k5_vrstni_red (h4 h5 : ℝ) (p4 : 0 < h4) (p5 : 0 < h5) (k4 : h4 * 0.0080 = Kw) (k5 : h5 * (2 * 0.0050) = Kw) :
    pH 0.10 = 1.00 ∧ pH 0.0010 = 3.00 ∧ pH ((10 : ℝ) ^ (-7 : ℤ)) = 7 ∧ |pH h4 - 11.90| < 0.005 ∧ pH h5 = 12.00 ∧
    (pH 0.10 < pH 0.0010 ∧ pH 0.0010 < 7 ∧ 7 < pH h4 ∧ pH h4 < pH h5) ∧ (2 * 0.0050 : ℝ) = 0.010 ∧ (0.0080 : ℝ) < 0.010 ∧ 14 - pOH 0.0050 < 14 - pOH 0.0080 := by
  have a : pH 0.10 = 1 := by rw [show (0.10 : ℝ) = 0.1 by norm_num, pH01]
  have b : pH 0.0010 = 3 := by rw [show (0.0010 : ℝ) = 0.001 by norm_num, pH0001]
  have s4 := vsota14 p4 k4
  have s5 := vsota14 p5 k5
  rw [show (2 * 0.0050 : ℝ) = 0.01 by norm_num, pOH_pH, pH001] at s5
  rw [pOH_pH] at s4
  have m := abs_lt.1 l0080
  have m' := abs_lt.1 l0050
  refine ⟨by rw [a]; norm_num, by rw [b]; norm_num, by rw [pH_pot]; norm_num, ?_, by linarith, ⟨by rw [a, b]; norm_num, by rw [b]; norm_num, by linarith [m.2], by linarith [m.1]⟩,
    by norm_num, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [pOH_pH, pOH_pH]; linarith [m.2, m'.1]

example := k5_vrstni_red (1.25 * 10 ^ (-12 : ℤ)) (10 ^ (-12 : ℤ)) (by norm_num) (by norm_num) (by norm_num [Kw]) (by norm_num [Kw])

/-- 10⁻⁴ = 0,0001 (in ne 0,00001).
trditev: KEM-SS-2/ph#k6-prevec
besedilo: »Ena ničla preveč: $10^{-4} = 0{,}0001$.« -/
theorem k6_prevec : (10 : ℝ) ^ (-4 : ℤ) = 0.0001 ∧ (0.00001 : ℝ) = (10 : ℝ) ^ (-5 : ℤ) := by norm_num

/-- 10⁻⁴ = 0,0001 (in ne 0,001).
trditev: KEM-SS-2/ph#k6-premalo
besedilo: »Ena ničla premalo: $10^{-4} = 0{,}0001$.« -/
theorem k6_premalo : (10 : ℝ) ^ (-4 : ℤ) = 0.0001 ∧ (0.001 : ℝ) = (10 : ℝ) ^ (-3 : ℤ) := by norm_num

/-- Eksponent −4 na črtkani premici: [OH⁻] = 10⁻⁴ = c(NaOH), [H₃O⁺] = 10⁻¹⁰.
trditev: KEM-SS-2/ph#k6-razlaga
besedilo: »Pika na črtkani premici je pri eksponentu $-4$, zato je $[\mathrm{OH^-}] = 10^{-4}\,\text{mol/L}$. $\mathrm{NaOH}$ popolnoma disociira, torej je $c(\mathrm{NaOH}) = 0{,}0001\,\text{mol/L}$. Kontrola: eksponenta $-10$ in $-4$ se seštejeta v $-14$.« -/
theorem k6_razlaga (h oh c : ℝ) (ho : Real.logb 10 oh = -4) (o0 : 0 < oh) (hK : h * oh = Kw) (hc : oh = 1 * c) :
    oh = (10 : ℝ) ^ (-4 : ℤ) ∧ c = 0.0001 ∧ h = (10 : ℝ) ^ (-10 : ℤ) ∧ (-10 : ℤ) + -4 = -14 := by
  have e : oh = (10 : ℝ) ^ (-4 : ℤ) := (pH_iffz o0 4).1 (by unfold pH; rw [ho]; norm_num)
  refine ⟨e, by rw [← one_mul c, ← hc, e]; norm_num, ?_, by norm_num⟩
  rw [e, Kw] at hK
  apply mul_right_cancel₀ (zpow_ne_zero (-4) (by norm_num : (10 : ℝ) ≠ 0))
  rw [hK]; norm_num

example := k6_razlaga (10 ^ (-10 : ℤ)) (10 ^ (-4 : ℤ)) (10 ^ (-4 : ℤ)) (by have := pH_pot (-4); unfold pH at this; push_cast at this; linarith)
  (by norm_num) (by norm_num [Kw]) (by norm_num)

/-- Koncentracija pade na tretjino, pH se spremeni le za log 3 ≈ 0,48.
trditev: KEM-SS-2/ph#k7-log3
besedilo: »pH si delil s $3$. Na tretjino pade koncentracija, pH pa se spremeni le za $\log 3 \approx 0{,}48$.« -/
theorem k7_log3 (h h' V : ℝ) (hh : 0 < h) (hV : 0 < V) (hr : h * V = h' * (3 * V)) : h' = h / 3 ∧ pH h' = pH h + Real.logb 10 3 ∧ |Real.logb 10 3 - 0.48| < 0.005 := by
  have e : h' = h / 3 := by
    have : V * (h - 3 * h') = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k <;> linarith
  have m := abs_lt.1 l3
  refine ⟨e, by rw [e, pH_div hh (by norm_num)]; unfold pH; ring, ?_⟩
  unfold pH at m
  rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := k7_log3 3 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Redčenje zmanjša [H₃O⁺], zato pH zraste.
trditev: KEM-SS-2/ph#k7-smer
besedilo: »redčenje zmanjša $[\mathrm{H_3O^+}]$, zato pH zraste.« -/
theorem k7_smer (h h' V V' : ℝ) (hh : 0 < h) (hV : 0 < V) (hVV : V < V') (hr : h * V = h' * V') : h' < h ∧ pH h < pH h' := by
  have hV' := hV.trans hVV
  have e : h' = h * V / V' := by rw [hr]; field_simp
  have p : 0 < h' := by rw [e]; positivity
  have q : h' < h := by rw [e, div_lt_iff₀ hV']; exact mul_lt_mul_of_pos_left hVV hh
  exact ⟨q, (pH_lt hh p).2 q⟩

example := k7_smer 2 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 0,010/3 ≈ 0,0033, pH ≈ 2,48; za celo enoto je potrebno desetkratno redčenje.
trditev: KEM-SS-2/ph#k7-razlaga
besedilo: »$[\mathrm{H_3O^+}]$ pade z $0{,}010$ na približno $0{,}0033\,\text{mol/L}$, $\mathrm{pH} = -\log 0{,}0033 \approx 2{,}48$. Za celo enoto pH bi moral prostornino podeseteriti.« -/
theorem k7_razlaga (h h' V : ℝ) (hh : 0 < h) (hp : pH h = 2.0) (hV : 0 < V) (hr : h * V = h' * (3 * V)) :
    h = 0.010 ∧ |h' - 0.0033| < 0.00005 ∧ |-Real.logb 10 0.0033 - 2.48| < 0.005 ∧ |pH h' - 2.48| < 0.005 ∧
    ∀ k : ℝ, 0 < k → pH (h * V / (k * V)) = pH h + 1 → k = 10 := by
  have t := k7_log3 h h' V hh hV hr
  have e : h = 0.010 := by rw [show (0.010 : ℝ) = 0.01 by norm_num]; exact (pH_inj hh (by norm_num)).1 (by rw [hp, pH001]; norm_num)
  have m := abs_lt.1 l3
  have m3 := pH_zg 3 21 (-10) (by norm_num) (by norm_num) (by norm_num)
  norm_num at m3
  have mm : Real.logb 10 3 = -pH 3 := by unfold pH; ring
  refine ⟨e, by rw [t.1, e, abs_lt]; norm_num, l0033, ?_, fun k hk q => ?_⟩
  · rw [t.2.1, hp, mm, abs_lt]; constructor <;> linarith [m.1, m.2]
  · have w := korak (h' := h * V / (k * V)) hh (by positivity) 1 (by rw [q]; norm_num)
    field_simp at w
    norm_num at w; linarith

example := (k7_razlaga 0.01 (0.01 / 3) 1 (by norm_num) (by rw [pH001]; norm_num) (by norm_num) (by norm_num)).2.2.2.2 10 (by norm_num)
  (by rw [pH001, show ((0.01 : ℝ) * 1 / (10 * 1)) = 0.001 by norm_num, pH0001]; norm_num)

end Evklid.Lekcije.KEM_SS_2.Ph
