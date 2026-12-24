/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/kisline-in-baze.md
sha256: a310ee1596c689fba4cfa71560888b79bd603ffca94d030bab38b2ddaaf57d41
Model: koncentracije so realna števila v mol/L, množine v mol, prostornine v L; enote so izpuščene. `pX x = −log₁₀ x` je pH, pOH ali pK (glede na to, katero količino vstavimo).
Predpostavke lekcije (naravni zakoni in podatki): ionski produkt vode `[H₃O⁺][OH⁻] = Kw` (pri 25 °C 1,0·10⁻¹⁴), popolna disociacija močnih kislin in baz (ioni iz vode zanemarjeni),
izraza za Kₐ in K_b (zakon o vplivu koncentracij), popolna reakcija dodane močne baze s kislino pufra, elektronevtralnost. `Sibka K c x`: šibka kislina (ali baza) z začetno
koncentracijo c, od katere je protoliziranih x mol/L (`K = x·x/(c − x)`, avtoprotoliza vode zanemarjena). Izidi so izpeljani iz teh predpostavk. »≈« je dokazan z mejo pol enote
zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih je dokazan enako kot »≈«. Kjer lekcija računa z že zaokroženo vrednostjo, je dokazan račun s to vrednostjo, pri pH še z nezaokroženo.
Pri pufrih velja Henderson-Hasselbalchova enačba za ravnotežni koncentraciji natančno; da ju smemo nadomestiti z vnesenima, je predpostavka računa (v nalogah: h ustreza izrazu za Kₐ z vnesenima množinama).
Enačbe reakcij: ohranjeni so atomi vsakega elementa in naboj.
Ni v Leanu: Brønsted-Lowryjeva definicija in katere kisline so močne (izkustvo), vrednosti Kₐ, K_b in Kw ter njihova odvisnost od temperature (nevtralni pH 6,8 pri 37 °C), velikost napake
zaradi nadomestitve ravnotežnih koncentracij z vnesenima, dvig pH šibke kisline za približno 0,5 pri desetkratnem redčenju, limita α → Kₐ/(Kₐ + 10⁻⁷) pri c → 0 z upoštevano avtoprotolizo vode
(dokazana je limita 1 brez nje), aktivnosti, izbira indikatorja, zveza kapacitete z ioni vode (zanemarjeni), lestvica pH znanih snovi, uporaba v stroki razen izračunov, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.KislineInBaze

open Filter Topology Set

/-- −log₁₀ X: to je pH (X = [H₃O⁺]), pOH (X = [OH⁻]) ali pK (X = K). -/
noncomputable def pX (x : ℝ) : ℝ := -Real.logb 10 x

/-- pomozno -/
theorem pX_pot (n : ℤ) : pX ((10 : ℝ) ^ n) = -n := by
  unfold pX
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pomozno -/
theorem pX_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pX h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pX
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pX_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a * b) = pX a + pX b := by
  unfold pX; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a / b) = pX a - pX b := by
  unfold pX; rw [Real.logb_div ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a < pX b ↔ b < a := by
  unfold pX; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pX_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a = pX b ↔ a = b := by
  refine ⟨fun h => le_antisymm (not_lt.1 fun k => ?_) (not_lt.1 fun k => ?_), fun h => by rw [h]⟩
  · exact (h ▸ (pX_lt ha hb).2 k).false
  · exact (h ▸ (pX_lt hb ha).2 k).false

/-- Spodnja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pX_sp (c : ℝ) (q : ℕ) (a : ℤ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (10 : ℝ) ^ (-a)) : (a : ℝ) / q < pX c := by
  have k := (pX_lt (zpow_pos (by norm_num) _) (pow_pos hc q)).2 h
  rw [pX_pot] at k
  have e : pX (c ^ q) = q * pX c := by unfold pX; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pX_zg (c : ℝ) (q : ℕ) (b : ℤ) (hc : 0 < c) (hq : 0 < q) (h : (10 : ℝ) ^ (-b) < c ^ q) : pX c < (b : ℝ) / q := by
  have k := (pX_lt (pow_pos hc q) (zpow_pos (by norm_num) _)).2 h
  rw [pX_pot] at k
  have e : pX (c ^ q) = q * pX c := by unfold pX; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- pomozno -/
theorem pX_man (m : ℝ) (k : ℕ) (hm : 0 < m) : pX (m / 10 ^ k) = pX m + k := by
  rw [pX_div hm (by positivity), ← zpow_natCast, pX_pot]; push_cast; ring

/-- Ionski produkt vode pri 25 °C (merjen podatek lekcije). -/
noncomputable def Kw : ℝ := 1.0e-14

/-- pomozno -/
theorem Kw_poz : 0 < Kw := by unfold Kw; norm_num

/-- pomozno -/
theorem pKw : pX Kw = 14 := by
  rw [Kw, show (1.0e-14 : ℝ) = 10 ^ (-14 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem oh_poz {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : 0 < oh :=
  (pos_iff_pos_of_mul_pos (hK ▸ Kw_poz : 0 < h * oh)).1 hh

/-- pomozno -/
theorem vsota14 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : pX h + pX oh = 14 := by
  rw [← pX_mul hh (oh_poz hh hK), hK, pKw]

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- pomozno -/
theorem pX001 : pX 0.010 = 2 := by rw [show (0.010 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem pX01 : pX 0.10 = 1 := by rw [show (0.10 : ℝ) = 10 ^ (-1 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem pX0001 : pX 0.0010 = 3 := by rw [show (0.0010 : ℝ) = 10 ^ (-3 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem pX7 : pX 1.0e-7 = 7 := by rw [show (1.0e-7 : ℝ) = 10 ^ (-7 : ℤ) by norm_num, pX_pot]; norm_num

/-- −log₁₀(0.020) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l020 : |pX (0.020) - (1.70)| < 0.005 := by
  have h1 := pX_sp (2) 23 (-7) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (2) 10 (-3) (by norm_num) (by norm_num) (by norm_num)
  rw [show (0.020 : ℝ) = 2 / 10 ^ 2 by norm_num, pX_man _ 2 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.8e-5) na zapisani mesti (iz celih potenc).
pomozno -/
theorem lKa : |pX (1.8e-5) - (4.745)| < 0.0005 := by
  have h1 := pX_sp (1.8) 47 (-12) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.8) 51 (-13) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.8e-5 : ℝ) = 1.8 / 10 ^ 5 by norm_num, pX_man _ 5 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.8e-5) na zapisani mesti (iz celih potenc).
pomozno -/
theorem lKa2 : |pX (1.8e-5) - (4.74)| < 0.005 := by
  have h1 := pX_sp (1.8) 19 (-5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.8) 98 (-25) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.8e-5 : ℝ) = 1.8 / 10 ^ 5 by norm_num, pX_man _ 5 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.34e-3) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l134 : |pX (1.34e-3) - (2.87)| < 0.005 := by
  have h1 := pX_sp (1.34) 15 (-2) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.34) 8 (-1) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.34e-3 : ℝ) = 1.34 / 10 ^ 3 by norm_num, pX_man _ 3 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(0.080/0.100) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l08 : |pX (0.080/0.100) - (0.097)| < 0.0005 := by
  have h1 := pX_sp (0.080/0.100) 31 (3) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (0.080/0.100) 72 (7) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(20) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l20 : |pX (20) - (-1.30)| < 0.005 := by
  have h1 := pX_sp (20) 23 (-30) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (20) 10 (-13) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(25) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l25 : |pX (25) - (-1.40)| < 0.005 := by
  have h1 := pX_sp (25) 5 (-7) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (25) 43 (-60) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.00/1.50) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l15 : |pX (1.00/1.50) - (0.176)| < 0.0005 := by
  have h1 := pX_sp (1.00/1.50) 74 (13) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.00/1.50) 17 (3) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(5.3e-6) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l53 : |pX (5.3e-6) - (5.28)| < 0.005 := by
  have h1 := pX_sp (5.3) 40 (-29) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (5.3) 18 (-13) (by norm_num) (by norm_num) (by norm_num)
  rw [show (5.3e-6 : ℝ) = 5.3 / 10 ^ 6 by norm_num, pX_man _ 6 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(9.49e-4) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l949 : |pX (9.49e-4) - (3.02)| < 0.005 := by
  have h1 := pX_sp (9.49) 44 (-43) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (9.49) 40 (-39) (by norm_num) (by norm_num) (by norm_num)
  rw [show (9.49e-4 : ℝ) = 9.49 / 10 ^ 4 by norm_num, pX_man _ 4 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-! ## Reakcije: ohranitev atomov in naboja -/

/-- Elementi lekcije, ostanek kisline A in naboj q. -/
inductive El | H | O | C | Cl | Ba | Ca | A | q
  deriving DecidableEq

/-- Delec (molekula, ion, formulska enota): seznam atomov s številom, naboj pa kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa oziroma skupni naboj (`q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Voda. -/
def H2O : Delec := [(.H, 2), (.O, 1)]
/-- Oksonijev ion. -/
def H3O : Delec := [(.H, 3), (.O, 1), (.q, 1)]
/-- Hidroksidni ion. -/
def OH : Delec := [(.H, 1), (.O, 1), (.q, -1)]
/-- Ocetna kislina CH₃COOH. -/
def HAc : Delec := [(.C, 2), (.H, 4), (.O, 2)]
/-- Acetatni ion CH₃COO⁻. -/
def Ac : Delec := [(.C, 2), (.H, 3), (.O, 2), (.q, -1)]
/-- Hidroksid kovine M(OH)₂. -/
def MOH2 (m : El) : Delec := [(m, 1), (.O, 2), (.H, 2)]
/-- Ion M²⁺. -/
def M2 (m : El) : Delec := [(m, 1), (.q, 2)]

/-- Število ionov OH⁻ iz ene formulske enote barijevega oziroma kalcijevega hidroksida je z ohranitvijo atomov in naboja natančno določeno: 2.
pomozno -/
theorem z_dva (z : ℤ) : (Urejena [(1, MOH2 .Ba)] [(1, M2 .Ba), (z, OH)] ↔ z = 2) ∧ (Urejena [(1, MOH2 .Ca)] [(1, M2 .Ca), (z, OH)] ↔ z = 2) := by
  constructor <;> constructor
  · intro h; have := h .H; simp [skupaj, MOH2, M2, OH] at this; omega
  · rintro rfl e; cases e <;> rfl
  · intro h; have := h .H; simp [skupaj, MOH2, M2, OH] at this; omega
  · rintro rfl e; cases e <;> rfl

/-! ## Voda in pH -/

/-- Iz `[H₃O⁺][OH⁻] = Kw` pri poljubni temperaturi (poljuben Kw) sledi pKw = pH + pOH; pri 25 °C je pKw = 14.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#vsota-ph-poh
besedilo: »Enačbo za $K_w$ logaritmiramo in pomnožimo z $-1$, pa dobimo $\mathrm{p}K_w = \mathrm{pH} + \mathrm{pOH}$; pri $25\,^\circ\mathrm{C}$ je $\mathrm{p}K_w = 14{,}00$« -/
theorem vsota_ph_poh (h oh K : ℝ) (hh : 0 < h) (ho : 0 < oh) (hK : K = h * oh) : pX K = pX h + pX oh ∧ pX Kw = 14 :=
  ⟨by rw [hK, pX_mul hh ho], pKw⟩

example := vsota_ph_poh 2 3 6 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem nevtralna_pom {h oh K : ℝ} (hh : 0 < h) (ho : 0 < oh) (hK : h * oh = K) : (h = oh ↔ pX h = 1 / 2 * pX K) ∧ (oh < h ↔ pX h < 1 / 2 * pX K) ∧
    (h < oh ↔ 1 / 2 * pX K < pX h) := by
  have e : pX K = pX h + pX oh := by rw [← hK, pX_mul hh ho]
  refine ⟨?_, ?_, ?_⟩
  · rw [← pX_inj hh ho, e]; constructor <;> intro k <;> linarith
  · rw [← pX_lt hh ho, e]; constructor <;> intro k <;> linarith
  · rw [← pX_lt ho hh, e]; constructor <;> intro k <;> linarith

/-- Nevtralna raztopina ima pH = ½ pKw (poljuben Kw). Pri 25 °C: nevtralna natanko pri pH 7, kisla (več H₃O⁺ kot OH⁻) natanko pri pH < 7, bazična natanko pri pH > 7.
Razlika ene enote pH je natanko desetkratno razmerje [H₃O⁺].
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#nevtralna
besedilo: »Raztopina je **nevtralna**, če je $[\mathrm{H_3O^+}] = [\mathrm{OH^-}]$; tedaj je $\mathrm{pH} = \tfrac12\mathrm{p}K_w$. Pri $25\,^\circ\mathrm{C}$ je torej nevtralna pri $\mathrm{pH} = 7$, kisla pri $\mathrm{pH} < 7$ in bazična pri $\mathrm{pH} > 7$. Ker je lestvica logaritemska, pomeni razlika ene enote pH desetkratno razliko v koncentraciji $\mathrm{H_3O^+}$.« -/
theorem nevtralna (h oh h' : ℝ) (hh : 0 < h) (ho : 0 < oh) (hh' : 0 < h') : (h = oh ↔ pX h = 1 / 2 * pX (h * oh)) ∧
    (h * oh = Kw → (h = oh ↔ pX h = 7) ∧ (oh < h ↔ pX h < 7) ∧ (h < oh ↔ 7 < pX h)) ∧ (pX h' = pX h + 1 ↔ h = 10 * h') := by
  refine ⟨(nevtralna_pom hh ho rfl).1, fun k => ?_, ?_⟩
  · have := nevtralna_pom hh ho k
    rw [pKw, show (1 / 2 * 14 : ℝ) = 7 by norm_num] at this
    exact this
  · have e : pX (10 * h') = pX h' - 1 := by
      rw [pX_mul (by norm_num) hh', show (10 : ℝ) = 10 ^ (1 : ℤ) by norm_num, pX_pot]; push_cast; ring
    rw [← pX_inj hh (by positivity), e]; constructor <;> intro k <;> linarith

example := (nevtralna 1.0e-7 1.0e-7 1.0e-8 (by norm_num) (by norm_num) (by norm_num)).2.1 (by unfold Kw; norm_num)

/-- Zveze povzetka pri 25 °C.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#povzetek-ph
besedilo: »$\mathrm{pH} + \mathrm{pOH} = 14$ (pri $25\,^\circ\mathrm{C}$« -/
theorem povzetek_ph (h oh : ℝ) (hh : 0 < h) (hK : h * oh = Kw) : pX h + pX oh = 14 := vsota14 hh hK

example := povzetek_ph 1.0e-7 1.0e-7 (by norm_num) (by unfold Kw; norm_num)

/-- Izpeljava pH + pOH = pKw za poljuben Kw in pogoj nevtralnosti: enaki koncentraciji natanko tedaj, ko sta pH in pOH enaka, oba ½ pKw.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#znam-kw
besedilo: »izpeljavo $\mathrm{pH} + \mathrm{pOH} = \mathrm{p}K_w$ in pogoja za nevtralnost $[\mathrm{H_3O^+}] = [\mathrm{OH^-}]$« -/
theorem znam_kw (h oh K : ℝ) (hh : 0 < h) (ho : 0 < oh) (hK : h * oh = K) :
    pX h + pX oh = pX K ∧ (h = oh ↔ pX h = pX oh) ∧ (h = oh ↔ pX h = 1 / 2 * pX K) :=
  ⟨by rw [← hK, pX_mul hh ho], (pX_inj hh ho).symm, (nevtralna_pom hh ho hK).1⟩

example := znam_kw 2 3 6 (by norm_num) (by norm_num) (by norm_num)

/-! ## Močne kisline in baze -/

/-- V prostornini V raztopimo n mol močne kisline (vsaka molekula da en H₃O⁺) oziroma n' mol močne baze (vsaka formulska enota da z ionov OH⁻): koncentraciji ionov sta c in z·c.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#mocna
besedilo: »$$[\mathrm{H_3O^+}] = c_{\text{kisline}}, \qquad [\mathrm{OH^-}] = z \cdot c_{\text{baze}},$$« -/
theorem mocna (n n' z V h oh c c' : ℝ) (hc : c = n / V) (hc' : c' = n' / V) (hh : h = 1 * n / V) (ho : oh = z * n' / V) : h = c ∧ oh = z * c' := by
  subst hc hc' hh ho
  exact ⟨by ring, by ring⟩

example := mocna 1 1 2 2 (1 / 2) 1 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Iz ohranitve atomov in naboja pri razpadu Ba(OH)₂ sledi z = 2.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#z-ba
besedilo: »kjer je $z$ število ionov $\mathrm{OH^-}$ na formulsko enoto (za $\mathrm{Ba(OH)_2}$ je $z = 2$).« -/
theorem z_ba (z : ℤ) : Urejena [(1, MOH2 .Ba)] [(1, M2 .Ba), (z, OH)] ↔ z = 2 := (z_dva z).1

/-- Močna kislina in močna baza v povzetku (iz množin snovi in prostornine).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#povzetek-mocne
besedilo: »Močna kislina: $[\mathrm{H_3O^+}] = c$; močna baza: $[\mathrm{OH^-}] = zc$.« -/
theorem povzetek_mocne (n z V h oh c : ℝ) (hc : c = n / V) (hh : h = 1 * n / V) (ho : oh = z * n / V) : h = c ∧ oh = z * c :=
  mocna n n z V h oh c c hc hc hh ho

example := povzetek_mocne 1 2 2 (1 / 2) 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Obrazca primera: pH močne kisline iz njene koncentracije; pH močne baze čez pOH (25 °C).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#obrazca-mocnih
besedilo: »Močna kislina: $[\mathrm{H_3O^+}] = c$, $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$. Močna baza: $[\mathrm{OH^-}] = z\,c$, $\mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem obrazca_mocnih (n z V c h oh h' : ℝ) (hV : 0 < V) (hn : 0 < n) (hz : 0 < z) (hc : c = n / V) (hh : h = 1 * n / V) (ho : oh = z * n / V)
    (hK : h' * oh = Kw) : h = c ∧ pX h = pX c ∧ oh = z * c ∧ pX h' = 14 - pX oh := by
  have m := mocna n n z V h oh c c hc hc hh ho
  have p : 0 < oh := by rw [ho]; positivity
  have p' : 0 < h' := oh_poz p (by rw [mul_comm]; exact hK)
  exact ⟨m.1, by rw [m.1], m.2, by linarith [vsota14 p' hK]⟩

example := obrazca_mocnih 1 2 2 (1 / 2) (1 / 2) 1 1.0e-14 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- HCl s c = n/V = 0,020: vsaka molekula odda proton, zato je [H₃O⁺] = 0,020.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p1-hcl
besedilo: »$\mathrm{HCl}$ je popolnoma protolizirana: $[\mathrm{H_3O^+}] = 0{,}020\,\mathrm{mol/L}$.« -/
theorem p1_hcl (n V h : ℝ) (hc : n / V = 0.020) (hh : h = 1 * n / V) : h = 0.020 := by rw [hh, one_mul, hc]

example := p1_hcl 0.04 2 0.02 (by norm_num) (by norm_num)

/-- pH klorovodikove kisline s koncentracijo 0,020 mol/L.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p1-ph
besedilo: »$\mathrm{pH} = -\log 0{,}020 \approx 1{,}70$.« -/
theorem p1_ph (n V h : ℝ) (hc : n / V = 0.020) (hh : h = 1 * n / V) : |pX h - 1.70| < 0.005 := by
  rw [p1_hcl n V h hc hh]; exact l020

example := p1_ph 0.04 2 0.02 (by norm_num) (by norm_num)

/-- Razpad Ba(OH)₂ je urejen; iz 0,0050 mol/L nastane 0,010 mol/L OH⁻.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p1-baoh2
besedilo: »$\mathrm{Ba(OH)_2 \to Ba^{2+} + 2\,OH^-}$, zato $[\mathrm{OH^-}] = 2 \cdot 0{,}0050\,\mathrm{mol/L} = 0{,}010\,\mathrm{mol/L}$.« -/
theorem p1_baoh2 (n V oh : ℝ) (hc : n / V = 0.0050) (ho : oh = 2 * n / V) :
    Urejena [(1, MOH2 .Ba)] [(1, M2 .Ba), (2, OH)] ∧ oh = 2 * 0.0050 ∧ oh = 0.010 := by
  have e : oh = 2 * 0.0050 := by rw [ho, mul_div_assoc, hc]
  exact ⟨(z_dva 2).1.2 rfl, e, by rw [e]; norm_num⟩

example := p1_baoh2 0.01 2 0.01 (by norm_num) (by norm_num)

/-- pOH = 2 in pH = 12 raztopine Ba(OH)₂ iz podatkov naloge (25 °C).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p1-ph-baze
besedilo: »$\mathrm{pOH} = -\log 0{,}010 = 2{,}00$, $\mathrm{pH} = 14{,}00 - 2{,}00 = 12{,}00$.« -/
theorem p1_ph_baze (n V h oh : ℝ) (hc : n / V = 0.0050) (ho : oh = 2 * n / V) (hK : h * oh = Kw) : pX oh = 2 ∧ pX h = 14 - 2 ∧ pX h = 12 := by
  have e := (p1_baoh2 n V oh hc ho).2.2
  have p : 0 < oh := by rw [e]; norm_num
  have v := vsota14 (oh_poz p (by rw [mul_comm]; exact hK)) hK
  rw [e, pX001] at v
  exact ⟨by rw [e, pX001], by linarith, by linarith⟩

example := p1_ph_baze 0.01 2 1.0e-12 0.01 (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-! ## Šibke kisline -/

/-- Raztopina šibke kisline z začetno koncentracijo c in konstanto K, v kateri je protoliziranih x mol/L: [H₃O⁺] = [A⁻] = x, [HA] = c − x. -/
def Sibka (K c x : ℝ) : Prop := 0 < x ∧ x < c ∧ K = x * x / (c - x)

/-- pomozno -/
theorem Sibka.enacba {K c x : ℝ} (s : Sibka K c x) : 0 < c ∧ 0 < K ∧ x * x = K * (c - x) := by
  obtain ⟨h1, h2, h3⟩ := s
  have p : 0 < c - x := by linarith
  exact ⟨by linarith, by rw [h3]; positivity, by rw [h3]; field_simp⟩

/-- Pozitivni koren kvadratne enačbe je natanko koncentracija H₃O⁺.
pomozno -/
theorem sibka_iff {K c x : ℝ} (hK : 0 < K) (hc : 0 < c) : Sibka K c x ↔ x = (-K + √(K ^ 2 + 4 * K * c)) / 2 := by
  constructor
  · intro s
    have e := s.enacba.2.2
    have h : √(K ^ 2 + 4 * K * c) = 2 * x + K := by
      rw [show K ^ 2 + 4 * K * c = (2 * x + K) ^ 2 by linear_combination (-4) * e]
      exact Real.sqrt_sq (by linarith [s.1])
    rw [h]; ring
  · intro h
    have kc : 0 < K * c := mul_pos hK hc
    have q := Real.sq_sqrt (show (0 : ℝ) ≤ K ^ 2 + 4 * K * c by positivity)
    have g : K < √(K ^ 2 + 4 * K * c) := Real.lt_sqrt_of_sq_lt (by linarith)
    have hx : √(K ^ 2 + 4 * K * c) = 2 * x + K := by rw [h]; ring
    rw [hx] at q g
    have x0 : 0 < x := by linarith
    have e : x * x = K * (c - x) := by linear_combination q / 4
    have p : 0 < c - x := (pos_iff_pos_of_mul_pos (e ▸ mul_pos x0 x0 : 0 < K * (c - x))).1 hK
    exact ⟨x0, by linarith, by rw [eq_div_iff p.ne', e]⟩

/-- pomozno -/
theorem obstaja {K c : ℝ} (hK : 0 < K) (hc : 0 < c) : Sibka K c ((-K + √(K ^ 2 + 4 * K * c)) / 2) := (sibka_iff hK hc).2 rfl

/-- Napaka približka √(K c): prevelik je za manj kot delež x/c.
pomozno -/
theorem priblizek {K c x : ℝ} (s : Sibka K c x) : x < √(K * c) ∧ (1 - x / c) * √(K * c) < x := by
  obtain ⟨hc, hK, e⟩ := s.enacba
  have x0 := s.1
  have kc : 0 < K * c := mul_pos hK hc
  have d0 : 0 < x / c := div_pos x0 hc
  have d1 : x / c < 1 := (div_lt_one hc).2 s.2.1
  have e2 : x ^ 2 = K * c * (1 - x / c) := by field_simp; linear_combination e
  have q := Real.sq_sqrt kc.le
  constructor
  · exact Real.lt_sqrt_of_sq_lt (by rw [e2]; nlinarith)
  · refine lt_of_pow_lt_pow_left₀ 2 x0.le ?_
    rw [mul_pow, q, e2]
    have : 0 < K * c * ((1 - x / c) * (x / c)) := mul_pos kc (mul_pos (by linarith) d0)
    nlinarith

/-- pomozno -/
theorem polovica {K c : ℝ} (hK : 0 < K) (hc : 0 < c) : pX (√(K * c)) = 1 / 2 * (pX K + pX c) := by
  have h : pX (√(K * c) * √(K * c)) = pX K + pX c := by rw [Real.mul_self_sqrt (by positivity), pX_mul hK hc]
  rw [pX_mul (by positivity) (by positivity)] at h; linarith

/-- Ko protolizira x mol/L kisline (ohranitev A: [HA] + [A⁻] = c, nastali H₃O⁺ in A⁻ sta enaka), iz izraza za Kₐ dobimo Kₐ = x²/(c − x).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#ka-tabela
besedilo: »$$K_a = \frac{x^2}{c - x}.$$« -/
theorem ka_tabela (K c x h a ha : ℝ) (e1 : ha + a = c) (e2 : h = a) (e3 : h = x) (hK : K = h * a / ha) : ha = c - x ∧ K = x ^ 2 / (c - x) := by
  have : ha = c - x := by linarith
  exact ⟨this, by rw [hK, this, ← e2, e3, sq]⟩

example := ka_tabela (1 / 2) 3 1 1 1 2 (by norm_num) rfl rfl (by norm_num)

/-- Pri isti začetni koncentraciji šibkejša kislina (manj H₃O⁺) pomeni natanko manjši Kₐ in natanko večji pKₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#sibkejsa
besedilo: »Manjši $K_a$ (večji $\mathrm{p}K_a$) pomeni šibkejšo kislino« -/
theorem sibkejsa (K K' c x x' : ℝ) (s : Sibka K c x) (s' : Sibka K' c x') : (K < K' ↔ pX K' < pX K) ∧ (K < K' ↔ x < x') := by
  obtain ⟨hc, hK, e⟩ := s.enacba
  obtain ⟨-, hK', e'⟩ := s'.enacba
  have k (K K' x x' : ℝ) (hK' : 0 < K') (x0 : 0 < x) (x0' : 0 < x') (l : x < c) (e : x * x = K * (c - x)) (e' : x' * x' = K' * (c - x')) (h : K ≤ K') : x ≤ x' := by
    by_contra q
    have q := not_le.1 q
    have a : x' * x' < x * x := by nlinarith
    have b : K * (c - x) ≤ K' * (c - x) := mul_le_mul_of_nonneg_right h (by linarith)
    nlinarith
  refine ⟨(pX_lt hK' hK).symm, fun h => ?_, fun h => ?_⟩
  · refine lt_of_le_of_ne (k K K' x x' hK' s.1 s'.1 s.2.1 e e' h.le) fun q => ?_
    subst q
    have := mul_lt_mul_of_pos_right h (show 0 < c - x by linarith [s.2.1])
    linarith
  · by_contra q
    linarith [k K' K x' x hK s'.1 s.1 s'.2.1 e' e (not_lt.1 q)]

example := sibkejsa (1 / 2) 1 3 1 ((-1 + √(1 ^ 2 + 4 * 1 * 3)) / 2) ⟨by norm_num, by norm_num, by norm_num⟩ (obstaja (by norm_num) (by norm_num))

/-- Natančna vsebina približka: x²/c je manjši od Kₐ natanko za faktor 1 − x/c, x je med (1 − x/c)·√(Kₐc) in √(Kₐc) (pri x ≪ c sta meji skoraj enaki), za vrednost
√(Kₐc) pa velja pH = ½(pKₐ − log c).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#izpeljava-priblizka
besedilo: »pri $x \ll c$ je $c - x \approx c$, zato $K_a \approx x^2/c$ in $x = \sqrt{K_a c}$. Enačbo logaritmiramo, pomnožimo z $-1$ in upoštevamo $\mathrm{p}K_a = -\log K_a$, pa dobimo $\mathrm{pH} = \tfrac12(\mathrm{p}K_a - \log c)$« -/
theorem izpeljava_priblizka (K c x : ℝ) (s : Sibka K c x) : x ^ 2 / c = K * (1 - x / c) ∧ x < √(K * c) ∧ (1 - x / c) * √(K * c) < x ∧
    pX (√(K * c)) = 1 / 2 * (pX K - Real.logb 10 c) := by
  obtain ⟨hc, hK, e⟩ := s.enacba
  refine ⟨by field_simp; linear_combination e, (priblizek s).1, (priblizek s).2, ?_⟩
  rw [polovica hK hc]; unfold pX; ring

example := izpeljava_priblizka (1 / 2) 3 1 ⟨by norm_num, by norm_num, by norm_num⟩

/-- Enačba Kₐ = x²/(c − x) z 0 < x < c ima natanko eno rešitev: pozitivni koren kvadratne enačbe; drugi koren je negativen.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kvadratna
besedilo: »rešimo kvadratno enačbo $x^2 + K_a x - K_a c = 0$ in vzamemo pozitivni koren« -/
theorem kvadratna (K c : ℝ) (hK : 0 < K) (hc : 0 < c) (x : ℝ) : (Sibka K c x ↔ 0 < x ∧ x ^ 2 + K * x - K * c = 0) ∧
    (Sibka K c x ↔ x = (-K + √(K ^ 2 + 4 * K * c)) / 2) ∧ (-K - √(K ^ 2 + 4 * K * c)) / 2 < 0 := by
  refine ⟨⟨fun s => ⟨s.1, by linear_combination s.enacba.2.2⟩, fun ⟨x0, e⟩ => ?_⟩, sibka_iff hK hc, by linarith [Real.sqrt_nonneg (K ^ 2 + 4 * K * c)]⟩
  have e' : x * x = K * (c - x) := by linear_combination e
  have p : 0 < c - x := (pos_iff_pos_of_mul_pos (e' ▸ mul_pos x0 x0 : 0 < K * (c - x))).1 hK
  exact ⟨x0, by linarith, by rw [eq_div_iff p.ne', e']⟩

example := kvadratna (1 / 2) 3 (by norm_num) (by norm_num) 1

/-- Stopnja protolize kot funkcija konstante in začetne koncentracije. -/
noncomputable def alfa (K c : ℝ) : ℝ := (-K + √(K ^ 2 + 4 * K * c)) / (2 * c)

/-- pomozno -/
theorem alfa_iff {K c α : ℝ} (hK : 0 < K) (hc : 0 < c) : Sibka K c (α * c) ↔ α = alfa K c := by
  rw [sibka_iff hK hc, alfa, ← div_div, eq_div_iff hc.ne']

/-- Z x = αc dobimo Ostwaldov razredčitveni zakon; √(Kₐ/c) je prevelik za manj kot faktor 1 − α, zato je pri α ≪ 1 α ≈ √(Kₐ/c).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#ostwald
besedilo: »$$K_a = \frac{\alpha^2 c}{1 - \alpha}, \qquad \text{pri } \alpha \ll 1: \ \alpha \approx \sqrt{K_a/c}.$$« -/
theorem ostwald (K c α : ℝ) (s : Sibka K c (α * c)) : K = α ^ 2 * c / (1 - α) ∧ α < √(K / c) ∧ (1 - α) * √(K / c) < α := by
  obtain ⟨hc, hK, e⟩ := s.enacba
  have a0 : 0 < α := (pos_iff_pos_of_mul_pos s.1).2 hc
  have a1 : α < 1 := by nlinarith [s.2.1]
  have p : 0 < 1 - α := by linarith
  have k := priblizek s
  have r : √(K * c) = √(K / c) * c := by
    rw [show K * c = K / c * c ^ 2 by field_simp, Real.sqrt_mul (by positivity), Real.sqrt_sq hc.le]
  rw [r, mul_div_cancel_right₀ _ hc.ne', ← mul_assoc] at k
  refine ⟨?_, lt_of_mul_lt_mul_right k.1 hc.le, lt_of_mul_lt_mul_right k.2 hc.le⟩
  rw [eq_div_iff p.ne']
  exact mul_right_cancel₀ hc.ne' (by linear_combination (-1) * e)

example := ostwald (1 / 2) 3 (1 / 3) ⟨by norm_num, by norm_num, by norm_num⟩

/-- Šibka baza: enak račun da [OH⁻] ≈ √(K_b c) (z mejama približka), pH pa dobimo iz pOH (25 °C).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#sibka-baza
besedilo: »analogno $[\mathrm{OH^-}] \approx \sqrt{K_b c}$. Iz $\mathrm{pOH}$ izračunamo $\mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem sibka_baza (K c oh h : ℝ) (s : Sibka K c oh) (hw : h * oh = Kw) : oh < √(K * c) ∧ (1 - oh / c) * √(K * c) < oh ∧ pX h = 14 - pX oh := by
  have p := oh_poz s.1 (by rw [mul_comm]; exact hw)
  exact ⟨(priblizek s).1, (priblizek s).2, by linarith [vsota14 p hw]⟩

example := sibka_baza (1 / 2) 3 1 1.0e-14 ⟨by norm_num, by norm_num, by norm_num⟩ (by unfold Kw; norm_num)

/-- Konjugirana baza sprejme proton vode: ohranjeni so atomi in naboj.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#konjugirana-reakcija
besedilo: »konjugirana baza reagira z vodo, $\mathrm{A^- + H_2O \rightleftharpoons HA + OH^-}$« -/
theorem konjugirana_reakcija : Urejena [(1, [(.A, 1), (.q, -1)]), (1, H2O)] [(1, [(.H, 1), (.A, 1)]), (1, OH)] := by intro e; cases e <;> rfl

/-- pomozno -/
theorem par {Ka Kb h oh a ha : ℝ} (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) : Ka * Kb = h * oh := by
  rw [e1, e2]; field_simp

/-- Zmnožek izrazov za konstanti konjugiranega para.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kakb-dokaz
besedilo: »$$K_aK_b = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]} \cdot \frac{[\mathrm{HA}][\mathrm{OH^-}]}{[\mathrm{A^-}]} = [\mathrm{H_3O^+}][\mathrm{OH^-}] = K_w.$$« -/
theorem kakb_dokaz (Ka Kb h oh a ha : ℝ) (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) (hw : h * oh = Kw) :
    Ka * Kb = h * a / ha * (ha * oh / a) ∧ h * a / ha * (ha * oh / a) = h * oh ∧ Ka * Kb = Kw :=
  ⟨by rw [e1, e2], by field_simp, by rw [par ha0 hha e1 e2, hw]⟩

example := kakb_dokaz 1 1.0e-14 1 1.0e-14 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- Produkt konstant konjugiranega para je Kw, vsota pK je 14 (25 °C).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kakb
besedilo: »$$K_a \cdot K_b = K_w, \qquad \mathrm{p}K_a + \mathrm{p}K_b = 14{,}00 \ (25\,^\circ\mathrm{C}).$$« -/
theorem kakb (Ka Kb h oh a ha : ℝ) (hh : 0 < h) (ha0 : 0 < a) (hha : 0 < ha) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) (hw : h * oh = Kw) :
    Ka * Kb = Kw ∧ pX Ka + pX Kb = 14 := by
  have p := oh_poz hh hw
  have e := par ha0.ne' hha.ne' e1 e2
  refine ⟨by rw [e, hw], ?_⟩
  rw [← pX_mul (by rw [e1]; positivity) (by rw [e2]; positivity), e, hw, pKw]

example := kakb 1 1.0e-14 1 1.0e-14 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- Dokaz zveze za konjugirani par pri poljubni temperaturi (poljuben Kw).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#znam-kakb
besedilo: »dokaz $K_aK_b = K_w$ za konjugirani par;« -/
theorem znam_kakb (Ka Kb h oh a ha K : ℝ) (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) (hw : h * oh = K) : Ka * Kb = K := by
  rw [par ha0 hha e1 e2, hw]

example := znam_kakb 1 6 1 6 1 1 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek šibke kisline in baze: izraz za Kₐ, približek √(Kₐc) z mejo napake, enako za bazo in produkt konstant para.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#povzetek-sibka
besedilo: »Šibka kislina: $K_a = x^2/(c - x)$, pri $x \ll c$ je $[\mathrm{H_3O^+}] \approx \sqrt{K_a c}$; šibka baza analogno s $K_b$; $K_aK_b = K_w$.« -/
theorem povzetek_sibka (K c x : ℝ) (s : Sibka K c x) : K = x ^ 2 / (c - x) ∧ (1 - x / c) * √(K * c) < x ∧ x < √(K * c) ∧
    ∀ Kb h oh a ha : ℝ, a ≠ 0 → ha ≠ 0 → K = h * a / ha → Kb = ha * oh / a → h * oh = Kw → K * Kb = Kw :=
  ⟨by rw [sq]; exact s.2.2, (priblizek s).2, (priblizek s).1, fun _ _ _ _ _ h1 h2 h3 h4 h5 => by rw [par h1 h2 h3 h4, h5]⟩

example := (povzetek_sibka (1 / 2) 3 1 ⟨by norm_num, by norm_num, by norm_num⟩).2.2.2 2.0e-14 1 1.0e-14 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-! ## Ocetna kislina 0,10 mol/L -/

/-- Meji za koren.
pomozno -/
theorem k18 : 1.341e-3 < √(1.8e-5 * 0.10) ∧ √(1.8e-5 * 0.10) < 1.342e-3 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k72 : 2.6833e-3 < √(1.8e-5 ^ 2 + 4 * 1.8e-5 * 0.10) ∧ √(1.8e-5 ^ 2 + 4 * 1.8e-5 * 0.10) < 2.6834e-3 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ocetna {x : ℝ} (s : Sibka 1.8e-5 0.10 x) : 1.33265e-3 < x ∧ x < 1.3327e-3 := by
  have e := (sibka_iff (by norm_num) (by norm_num)).1 s
  have k := k72
  constructor <;> rw [e] <;> linarith [k.1, k.2]

/-- −log₁₀(1.33265e-3) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l1332 : |pX (1.33265e-3) - (2.88)| < 0.005 := by
  have h1 := pX_sp (1.33265) 8 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.33265) 17 (-2) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.33265e-3 : ℝ) = 1.33265 / 10 ^ 3 by norm_num, pX_man _ 3 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.3327e-3) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l1333 : |pX (1.3327e-3) - (2.88)| < 0.005 := by
  have h1 := pX_sp (1.3327) 8 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.3327) 17 (-2) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.3327e-3 : ℝ) = 1.3327 / 10 ^ 3 by norm_num, pX_man _ 3 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem ocetna_ph {x : ℝ} (s : Sibka 1.8e-5 0.10 x) : |pX x - 2.88| < 0.005 := by
  have o := ocetna s
  have h1 := (pX_lt s.1 (by norm_num)).2 o.1
  have h2 := (pX_lt (by norm_num) s.1).2 o.2
  have k1 := abs_lt.1 l1332
  have k2 := abs_lt.1 l1333
  rw [abs_lt]; constructor <;> linarith [k1.1, k1.2, k2.1, k2.2]

/-- Protoliza ocetne kisline je urejena; ohranitev acetata in enakost nastalih ionov data ravnotežne koncentracije.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p2-ravnotezje
besedilo: »Ravnotežje: $\mathrm{CH_3COOH + H_2O \rightleftharpoons H_3O^+ + CH_3COO^-}$; $[\mathrm{H_3O^+}] = [\mathrm{CH_3COO^-}] = x$, $[\mathrm{CH_3COOH}] = 0{,}10 - x$.« -/
theorem p2_ravnotezje (h a ha x : ℝ) (e1 : ha + a = 0.10) (e2 : h = a) (e3 : h = x) :
    Urejena [(1, HAc), (1, H2O)] [(1, H3O), (1, Ac)] ∧ h = x ∧ a = x ∧ ha = 0.10 - x :=
  ⟨by intro e; cases e <;> rfl, e3, by linarith, by linarith⟩

example := p2_ravnotezje 0.01 0.01 0.09 0.01 (by norm_num) rfl rfl

/-- Približek √(Kₐ c) za ocetno kislino; res je le malo večji od prave ravnotežne vrednosti x.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p2-priblizek
besedilo: »Približek: $x \approx \sqrt{1{,}8 \cdot 10^{-5} \cdot 0{,}10} = \sqrt{1{,}8 \cdot 10^{-6}} \approx 1{,}34 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem p2_priblizek (x : ℝ) (s : Sibka 1.8e-5 0.10 x) : √(1.8e-5 * 0.10) = √(1.8e-6) ∧ |√(1.8e-5 * 0.10) - 1.34e-3| < 0.005e-3 ∧
    x < √(1.8e-5 * 0.10) ∧ √(1.8e-5 * 0.10) < 1.01 * x := by
  have k := k18
  have o := ocetna s
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], (priblizek s).1, by linarith [k.2, o.1]⟩

example := p2_priblizek _ (obstaja (by norm_num) (by norm_num))

/-- pomozno -/
theorem del10 (x : ℝ) : x / 0.10 = x * 10 ∧ x / 0.0500 = x * 20 ∧ x / 0.050 = x * 20 := by refine ⟨?_, ?_, ?_⟩ <;> norm_num [div_eq_mul_inv]

/-- Stopnja protolize iz približka in iz prave vrednosti x je na dve mesti 1,3 %, to je pod 5 %.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p2-alfa
besedilo: »Preverimo približek: $\alpha = \dfrac{1{,}34 \cdot 10^{-3}}{0{,}10} \approx 0{,}013 = 1{,}3\,\% < 5\,\%$, približek je upravičen.« -/
theorem p2_alfa (x : ℝ) (s : Sibka 1.8e-5 0.10 x) : |(1.34e-3 / 0.10 : ℝ) - 0.013| < 0.0005 ∧ |x / 0.10 - 0.013| < 0.0005 ∧
    (1.34e-3 / 0.10 : ℝ) < 0.05 ∧ x / 0.10 < 0.05 := by
  have o := ocetna s
  rw [(del10 x).1]
  refine ⟨by norm_num [abs_lt], ?_, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [o.1, o.2]
  · linarith [o.2]

example := p2_alfa _ (obstaja (by norm_num) (by norm_num))

/-- pH iz približka je 2,87; natančna rešitev kvadratne enačbe je x ≈ 1,33·10⁻³ s pH ≈ 2,88.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p2-ph
besedilo: »$\mathrm{pH} = -\log(1{,}34 \cdot 10^{-3}) \approx 2{,}87$. (Natančna rešitev kvadratne enačbe da $x \approx 1{,}33 \cdot 10^{-3}\,\mathrm{mol/L}$ in $\mathrm{pH} \approx 2{,}88$.)« -/
theorem p2_ph (x : ℝ) (s : Sibka 1.8e-5 0.10 x) : |pX 1.34e-3 - 2.87| < 0.005 ∧ |x - 1.33e-3| < 0.005e-3 ∧ |pX x - 2.88| < 0.005 := by
  have o := ocetna s
  exact ⟨l134, by rw [abs_lt]; constructor <;> linarith [o.1, o.2], ocetna_ph s⟩

example := p2_ph _ (obstaja (by norm_num) (by norm_num))

/-- Močna kislina z isto koncentracijo 0,10 mol/L ima pH natanko 1.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p2-hcl
besedilo: »Primerjava: enako koncentrirana $\mathrm{HCl}$ bi imela $\mathrm{pH} = 1{,}00$.« -/
theorem p2_hcl (n V h : ℝ) (hc : n / V = 0.10) (hh : h = 1 * n / V) : pX h = 1 := by rw [hh, one_mul, hc, pX01]

example := p2_hcl 0.2 2 0.1 (by norm_num) (by norm_num)

/-- Račun kot pri močni kislini da −log 0,10 = 1, v resnici je [H₃O⁺] manj kot 2 % od c in pH ≈ 2,88.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#napaka-sibka
besedilo: »Študent za $0{,}10\,\mathrm{mol/L}$ ocetno kislino zapiše $\mathrm{pH} = 1$. Ocetna kislina je le delno protolizirana, zato je treba uporabiti $K_a$« -/
theorem napaka_sibka (x : ℝ) (s : Sibka 1.8e-5 0.10 x) : pX 0.10 = 1 ∧ x < 0.02 * 0.10 ∧ |pX x - 2.88| < 0.005 ∧ pX x ≠ 1 := by
  have p := ocetna_ph s
  have o := ocetna s
  refine ⟨pX01, by linarith [o.2], p, fun h => ?_⟩
  rw [h] at p; norm_num at p

example := napaka_sibka _ (obstaja (by norm_num) (by norm_num))

/-- Delež protoliziranih molekul ocetne kisline v raztopini 0,10 mol/L v odstotkih.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-ocetna
besedilo: »v $0{,}10\,\mathrm{mol/L}$ raztopini je protoliziranih le okoli $1{,}3\,\%$« -/
theorem kviz_ocetna (x : ℝ) (s : Sibka 1.8e-5 0.10 x) : |x / 0.10 * 100 - 1.3| < 0.05 := by
  have o := ocetna s
  rw [(del10 x).1, abs_lt]; constructor <;> linarith [o.1, o.2]

example := kviz_ocetna _ (obstaja (by norm_num) (by norm_num))

/-! ## Pufri -/

/-- pomozno -/
theorem hh_enacba {K a ha : ℝ} (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) : pX K + Real.logb 10 (a / ha) = pX (K * ha / a) := by
  rw [pX_div (mul_pos hK h2) h1, pX_mul hK h2, Real.logb_div h1.ne' h2.ne']; unfold pX; ring

/-- Henderson-Hasselbalchova enačba je enakovredna izrazu za Kₐ.
pomozno -/
theorem hh_iff {K h a ha : ℝ} (hK : 0 < K) (hh : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) : K = h * a / ha ↔ pX h = pX K + Real.logb 10 (a / ha) := by
  rw [hh_enacba hK h1 h2, pX_inj hh (by positivity), eq_div_iff h2.ne', eq_div_iff h1.ne', eq_comm]

/-- pomozno -/
theorem hh_ {K h a ha : ℝ} (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : 0 < h ∧ pX h = pX K + Real.logb 10 (a / ha) := by
  have hh : 0 < h := by
    have : 0 < h * a := by rw [show h * a = K * ha by rw [e]; field_simp]; positivity
    exact (pos_iff_pos_of_mul_pos this).2 h1
  exact ⟨hh, (hh_iff hK hh h1 h2).1 e⟩

/-- Henderson-Hasselbalchova enačba iz izraza za Kₐ; v skupni prostornini V je razmerje koncentracij enako razmerju množin.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#hh
besedilo: »$$\mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \mathrm{p}K_a + \log\frac{n(\mathrm{A^-})}{n(\mathrm{HA})}.$$« -/
theorem hh (K h nA nHA V : ℝ) (hK : 0 < K) (h1 : 0 < nA) (h2 : 0 < nHA) (hV : 0 < V) (e : K = h * (nA / V) / (nHA / V)) :
    pX h = pX K + Real.logb 10 ((nA / V) / (nHA / V)) ∧ pX h = pX K + Real.logb 10 (nA / nHA) := by
  have r : (nA / V) / (nHA / V) = nA / nHA := by field_simp
  have := (hh_ hK (div_pos h1 hV) (div_pos h2 hV) e).2
  exact ⟨this, by rw [← r]; exact this⟩

example := hh 2 1 4 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prvi korak izpeljave: iz izraza za Kₐ izrazimo [H₃O⁺], negativni logaritem tega je pKₐ + log([A⁻]/[HA]).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#hh-izpeljava
besedilo: »iz $K_a$ izrazimo $[\mathrm{H_3O^+}] = K_a[\mathrm{HA}]/[\mathrm{A^-}]$, logaritmiramo in pomnožimo z $-1$« -/
theorem hh_izpeljava (K h a ha : ℝ) (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) : (K = h * a / ha ↔ h = K * ha / a) ∧
    pX (K * ha / a) = pX K + Real.logb 10 (a / ha) :=
  ⟨by rw [eq_div_iff h2.ne', eq_div_iff h1.ne', eq_comm], (hh_enacba hK h1 h2).symm⟩

example := hh_izpeljava 2 1 4 2 (by norm_num) (by norm_num) (by norm_num)

/-- Enakovrednost logaritemske in nelogaritemske oblike.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#hh-obliki
besedilo: »$\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$, enakovredno $\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \dfrac{K_a}{[\mathrm{H_3O^+}]}$« -/
theorem hh_obliki (K h nA nHA : ℝ) (hK : 0 < K) (hh : 0 < h) (h1 : 0 < nA) (h2 : 0 < nHA) :
    pX h = pX K + Real.logb 10 (nA / nHA) ↔ nA / nHA = K / h := by
  rw [← hh_iff hK hh h1 h2, div_eq_div_iff h2.ne' hh.ne', eq_div_iff h2.ne']
  constructor <;> intro k <;> linarith

example := hh_obliki 2 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Celotna izpeljava: iz Kₐ najprej [H₃O⁺], nato pH.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#hh-natancno
besedilo: »Iz $K_a = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$« -/
theorem hh_natancno (K h a ha : ℝ) (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : h = K * (ha / a) ∧ pX h = pX K + Real.logb 10 (a / ha) :=
  ⟨by rw [e]; field_simp, (hh_ hK h1 h2 e).2⟩

example := hh_natancno 2 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pH je večji od pKₐ natanko tedaj, ko je v pufru več baze kot kisline.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#napaka-smer
besedilo: »Če je baze več, je $\mathrm{pH} > \mathrm{p}K_a$« -/
theorem napaka_smer (K h a ha : ℝ) (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : ha < a ↔ pX K < pX h := by
  have p := hh_ hK h1 h2 e
  rw [pX_lt hK p.1, e, lt_div_iff₀ h2]
  exact (mul_lt_mul_iff_right₀ p.1).symm

example := napaka_smer 2 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ko je množina baze enaka množini kisline (polovična nevtralizacija), je pH = pKₐ; velja tudi obratno.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#polovicna
besedilo: »Pri polovični nevtralizaciji je $\mathrm{pH} = \mathrm{p}K_a$« -/
theorem polovicna (K h a ha : ℝ) (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : a = ha ↔ pX h = pX K := by
  have p := hh_ hK h1 h2 e
  rw [pX_inj p.1 hK, e, eq_div_iff h2.ne', mul_right_inj' p.1.ne', eq_comm]

example := polovicna 2 2 3 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje oblik iz pH in pKₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#razmerje-oblik
besedilo: »$[\mathrm{A^-}]/[\mathrm{HA}] = 10^{\mathrm{pH} - \mathrm{p}K_a}$« -/
theorem razmerje_oblik (K h a ha : ℝ) (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : a / ha = (10 : ℝ) ^ (pX h - pX K) := by
  rw [(hh_ hK h1 h2 e).2, add_sub_cancel_left, Real.rpow_logb (by norm_num) (by norm_num) (by positivity)]

example := razmerje_oblik 2 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje 1: log 1 = 0, zato pH = pKₐ = 4,74.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-pufer
besedilo: »Razmerje je $1$, $\log 1 = 0$, zato je $\mathrm{pH} = \mathrm{p}K_a = 4{,}74$.« -/
theorem kviz_pufer (K h n : ℝ) (hK : 0 < K) (hp : pX K = 4.74) (hn : 0 < n) (e : K = h * n / n) : n / n = 1 ∧ Real.logb 10 1 = 0 ∧ pX h = pX K ∧ pX h = 4.74 := by
  have p := (polovicna K h n n hK hn hn e).1 rfl
  exact ⟨div_self hn.ne', Real.logb_one, p, by rw [p, hp]⟩

example := kviz_pufer ((10 : ℝ) ^ (-4.74 : ℝ)) ((10 : ℝ) ^ (-4.74 : ℝ)) 1 (by positivity) ((pX_iff (by positivity) _).2 rfl) (by norm_num) (by ring)

/-- pKₐ ocetne kisline: 4,74 na dve in 4,745 na tri decimalke.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-pka
besedilo: »$\mathrm{p}K_a = -\log(1{,}8 \cdot 10^{-5}) \approx 4{,}74$; v vmesnih računih obdržimo še eno decimalko, $4{,}745$.« -/
theorem p3_pka : |pX 1.8e-5 - 4.74| < 0.005 ∧ |pX 1.8e-5 - 4.745| < 0.0005 := by
  exact ⟨lKa2, lKa⟩

/-- pomozno -/
theorem logb_pX (x y : ℝ) : Real.logb 10 (x / y) = -pX (x / y) := (neg_neg _).symm

/-- pomozno -/
theorem pufer1 {h : ℝ} (e : 1.8e-5 = h * 0.080 / 0.100) : 0 < h ∧ 4.647 < pX h ∧ pX h < 4.649 := by
  have p := hh_ (by norm_num) (by norm_num) (by norm_num) e
  have k := abs_lt.1 lKa
  have l := abs_lt.1 l08
  rw [logb_pX] at p
  exact ⟨p.1, by linarith [k.1, k.2, l.1, l.2, p.2], by linarith [k.1, k.2, l.1, l.2, p.2]⟩

/-- pH pufra z 0,080 mol acetata in 0,100 mol kisline: pKₐ ≈ 4,745, log 0,8 ≈ −0,097, pH ≈ 4,65, torej pod pKₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-pufer
besedilo: »Pufer: $\mathrm{pH} = 4{,}745 + \log\dfrac{0{,}080}{0{,}100} = 4{,}745 - 0{,}097 \approx 4{,}65$ (baze je manj kot kisline, zato je pH pod $\mathrm{p}K_a$).« -/
theorem p3_pufer (h : ℝ) (e : 1.8e-5 = h * 0.080 / 0.100) : pX h = pX 1.8e-5 + Real.logb 10 (0.080 / 0.100) ∧ |Real.logb 10 (0.080 / 0.100) - (-0.097)| < 0.0005 ∧
    |pX h - 4.65| < 0.005 ∧ pX h < pX 1.8e-5 := by
  have p := pufer1 e
  have k := abs_lt.1 lKa
  have l := abs_lt.1 l08
  refine ⟨(hh_ (by norm_num) (by norm_num) (by norm_num) e).2, ?_, ?_, by linarith [p.2.2, k.1]⟩
  · rw [logb_pX, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [abs_lt]; constructor <;> linarith [p.2.1, p.2.2]

example := p3_pufer 2.25e-5 (by norm_num)

/-- Dodana baza s kislino reagira popolnoma: x mol OH⁻ porabi x mol CH₃COOH in da x mol CH₃COO⁻ (enačba je urejena, acetat se ohrani).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-reakcija
besedilo: »$\mathrm{NaOH}$ zreagira s kislino: $\mathrm{CH_3COOH + OH^- \to CH_3COO^- + H_2O}$. Nove množine: $n(\mathrm{CH_3COOH}) = 0{,}100 - 0{,}010 = 0{,}090\,\mathrm{mol}$, $n(\mathrm{CH_3COO^-}) = 0{,}080 + 0{,}010 = 0{,}090\,\mathrm{mol}$.« -/
theorem p3_reakcija (x nHA nA : ℝ) (hx : x = 0.010) (e1 : nHA = 0.100 - x) (e2 : nHA + nA = 0.100 + 0.080) :
    Urejena [(1, HAc), (1, OH)] [(1, Ac), (1, H2O)] ∧ nHA = 0.100 - 0.010 ∧ nHA = 0.090 ∧ nA = 0.080 + 0.010 ∧ nA = 0.090 := by
  subst hx
  refine ⟨by intro e; cases e <;> rfl, e1, ?_, ?_, ?_⟩ <;> linarith

example := p3_reakcija 0.010 0.090 0.090 rfl (by norm_num) (by norm_num)

/-- Po dodatku baze sta množini enaki, zato je pH = pKₐ ≈ 4,74, sprememba glede na prvotni pufer je ≈ +0,10.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-po-dodatku
besedilo: »$\mathrm{pH} = 4{,}74 + \log\dfrac{0{,}090}{0{,}090} = 4{,}74$. Sprememba je le okoli $+0{,}10$.« -/
theorem p3_po_dodatku (h h' : ℝ) (e : 1.8e-5 = h * 0.080 / 0.100) (e' : 1.8e-5 = h' * 0.090 / 0.090) :
    pX h' = pX 1.8e-5 + Real.logb 10 (0.090 / 0.090) ∧ |pX h' - 4.74| < 0.005 ∧ |pX h' - pX h - 0.10| < 0.005 := by
  have p := pufer1 e
  have q := hh_ (by norm_num) (by norm_num) (by norm_num) e'
  have k := abs_lt.1 lKa
  have k2 := abs_lt.1 lKa2
  have z : Real.logb 10 (0.090 / 0.090) = 0 := by norm_num
  have q2 := q.2
  rw [z] at q2
  refine ⟨q.2, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, k2.1, k2.2, p.2.1, p.2.2]

example := p3_po_dodatku 2.25e-5 1.8e-5 (by norm_num) (by norm_num)

/-- 0,010 mol NaOH v 1,00 L čiste vode (25 °C): pOH = 2, pH = 12, od 7 je to +5.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-voda
besedilo: »V čisti vodi: $[\mathrm{OH^-}] = 0{,}010\,\mathrm{mol/L}$, $\mathrm{pOH} = 2{,}00$, $\mathrm{pH} = 12{,}00$. Sprememba od $7{,}00$ je $+5{,}00$.« -/
theorem p3_voda (h oh h0 : ℝ) (ho : oh = 0.010 / 1.00) (hw : h * oh = Kw) (hh0 : 0 < h0) (hn : h0 * h0 = Kw) :
    oh = 0.010 ∧ pX oh = 2 ∧ pX h = 12 ∧ pX h0 = 7 ∧ pX h - pX h0 = 5 := by
  have e : oh = 0.010 := by rw [ho]; norm_num
  have p : 0 < h := oh_poz (h := oh) (by rw [e]; norm_num) (by rw [mul_comm]; exact hw)
  have v := vsota14 p hw
  have v0 := vsota14 hh0 hn
  rw [e, pX001] at v
  refine ⟨e, by rw [e, pX001], ?_, ?_, ?_⟩ <;> linarith

example := p3_voda 1.0e-12 0.010 1.0e-7 (by norm_num) (by unfold Kw; norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- pomozno -/
theorem ph5 {h : ℝ} (hh : 0 < h) : pX h = 5 ↔ h = 1.0e-5 := by
  rw [← pX_inj hh (by norm_num), show (1.0e-5 : ℝ) = 10 ^ (-5 : ℤ) by norm_num, pX_pot]; norm_num

/-- pH = 5 pomeni [H₃O⁺] = 1,0·10⁻⁵ in razmerje baze proti kislini natanko 1,8.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-obratno
besedilo: »pri $\mathrm{pH} = 5{,}00$ je $[\mathrm{H_3O^+}] = 1{,}0 \cdot 10^{-5}\,\mathrm{mol/L}$, zato mora biti razmerje $\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \dfrac{K_a}{[\mathrm{H_3O^+}]} = \dfrac{1{,}8 \cdot 10^{-5}}{1{,}0 \cdot 10^{-5}} = 1{,}8$« -/
theorem p3_obratno (h a ha : ℝ) (hh : 0 < h) (hp : pX h = 5) (h1 : 0 < a) (h2 : 0 < ha) (e : 1.8e-5 = h * a / ha) :
    h = 1.0e-5 ∧ a / ha = 1.8e-5 / h ∧ (1.8e-5 / 1.0e-5 : ℝ) = 1.8 ∧ a / ha = 1.8 := by
  have q := (ph5 hh).1 hp
  have r : a / ha = 1.8e-5 / h := by rw [e]; field_simp
  exact ⟨q, r, by norm_num, by rw [r, q]; norm_num⟩

example := p3_obratno 1.0e-5 1.8 1 (by norm_num) ((ph5 (by norm_num)).2 rfl) (by norm_num) (by norm_num) (by norm_num)

/-- Enačba za dodano množino y ima (za y < 0,100) natanko eno rešitev, ≈ 0,036.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-enacba
besedilo: »velja $\dfrac{0{,}080 + y}{0{,}100 - y} = 1{,}8$, torej $0{,}080 + y = 0{,}180 - 1{,}8\,y$ in $2{,}8\,y = 0{,}100$, $y \approx 0{,}036\,\mathrm{mol}$« -/
theorem p3_enacba (y : ℝ) (hy : y < 0.100) : ((0.080 + y) / (0.100 - y) = 1.8 ↔ 0.080 + y = 0.180 - 1.8 * y) ∧
    (0.080 + y = 0.180 - 1.8 * y ↔ 2.8 * y = 0.100) ∧ (2.8 * y = 0.100 → |y - 0.036| < 0.0005) := by
  refine ⟨?_, ?_, fun h => ?_⟩
  · rw [div_eq_iff (by linarith)]; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor <;> linarith

example := (p3_enacba (1 / 28) (by norm_num)).2.2 (by norm_num)

/-- Odgovor: pufer ≈ 4,65, po dodatku ≈ 4,74, voda s 7 na 12; največja množina dodane baze, pri kateri pH pufra ne preseže 5, je ≈ 0,036 mol
(za vsako množino 0 ≤ y < 0,100: pH ≤ 5 natanko tedaj, ko je y največ 0,1/2,8).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p3-odgovor
besedilo: »Odgovor: pufer ima pH približno $4{,}65$, po dodatku $\mathrm{NaOH}$ pa $4{,}74$; v čisti vodi bi enak dodatek dvignil pH s $7{,}00$ na $12{,}00$. Pod mejo $\mathrm{pH} = 5{,}00$ ostane pufer, dokler dodamo največ okoli $0{,}036\,\mathrm{mol}$ $\mathrm{NaOH}$.« -/
theorem p3_odgovor (h h' hv h0 : ℝ) (e : 1.8e-5 = h * 0.080 / 0.100) (e' : 1.8e-5 = h' * (0.080 + 0.010) / (0.100 - 0.010)) (hw : hv * 0.010 = Kw)
    (hh0 : 0 < h0) (hn : h0 * h0 = Kw) : |pX h - 4.65| < 0.005 ∧ |pX h' - 4.74| < 0.005 ∧ pX h0 = 7 ∧ pX hv = 12 ∧
    IsGreatest {y : ℝ | 0 ≤ y ∧ y < 0.100 ∧ ∀ g : ℝ, 1.8e-5 = g * (0.080 + y) / (0.100 - y) → pX g ≤ 5} (0.1 / 2.8) ∧ |(0.1 / 2.8 : ℝ) - 0.036| < 0.0005 := by
  have v := p3_voda hv 0.010 h0 (by norm_num) hw hh0 hn
  have k (y : ℝ) (y0 : 0 ≤ y) (y1 : y < 0.100) (g : ℝ) (hg : 1.8e-5 = g * (0.080 + y) / (0.100 - y)) : pX g ≤ 5 ↔ y ≤ 0.1 / 2.8 := by
    have a1 : 0 < 0.080 + y := by linarith
    have a2 : 0 < 0.100 - y := by linarith
    have q := (hh_ (by norm_num) a1 a2 hg).1
    have p5 : pX 1.0e-5 = 5 := (ph5 (by norm_num)).2 rfl
    rw [← p5, ← not_lt, pX_lt (by norm_num) q, not_lt]
    rw [eq_div_iff a2.ne'] at hg
    constructor <;> intro t
    · have := mul_le_mul_of_nonneg_right t a1.le
      norm_num at this hg ⊢; linarith
    · by_contra c
      have := mul_lt_mul_of_pos_right (not_le.1 c) a1
      norm_num at this hg t; linarith
  refine ⟨(p3_pufer h e).2.2.1, ?_, v.2.2.2.1, v.2.2.1, ⟨⟨by norm_num, by norm_num, fun g hg => (k _ (by norm_num) (by norm_num) g hg).2 le_rfl⟩, ?_⟩, by norm_num [abs_lt]⟩
  · exact (p3_po_dodatku h h' e (by norm_num at e' ⊢; linarith)).2.1
  · rintro y ⟨y0, y1, hy⟩
    have a1 : 0 < 0.080 + y := by linarith
    have hg : (1.8e-5 : ℝ) = 1.8e-5 * (0.100 - y) / (0.080 + y) * (0.080 + y) / (0.100 - y) := by
      have a2 : (0.100 : ℝ) - y ≠ 0 := by linarith
      field_simp
    exact (k y y0 y1 _ hg).1 (hy _ hg)

example := p3_odgovor 2.25e-5 1.8e-5 1.0e-12 1.0e-7 (by norm_num) (by norm_num) (by unfold Kw; norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- Enačba pufra H₂CO₃/HCO₃⁻ iz izraza za Kₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p4-enacba
besedilo: »$\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{[\mathrm{HCO_3^-}]}{[\mathrm{H_2CO_3}]}$« -/
theorem p4_enacba (K h b k : ℝ) (hK : 0 < K) (h1 : 0 < b) (h2 : 0 < k) (e : K = h * b / k) : pX h = pX K + Real.logb 10 (b / k) := (hh_ hK h1 h2 e).2

example := p4_enacba 2 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ob morju: razmerje 20 : 1 in pKₐ = 6,1 data pH ≈ 7,40, to je sredina območja od 7,35 do 7,45.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p4-morje
besedilo: »Ob morju: $\mathrm{pH} = 6{,}1 + \log 20 = 6{,}1 + 1{,}30 = 7{,}40$, kar je sredina normalnega območja.« -/
theorem p4_morje (K h b k : ℝ) (hK : 0 < K) (hp : pX K = 6.1) (h1 : 0 < b) (h2 : 0 < k) (r : b / k = 20) (e : K = h * b / k) :
    pX h = 6.1 + Real.logb 10 20 ∧ |Real.logb 10 20 - 1.30| < 0.005 ∧ |pX h - 7.40| < 0.005 ∧ ((7.35 + 7.45) / 2 : ℝ) = 7.40 := by
  have p := (hh_ hK h1 h2 e).2
  rw [hp, r] at p
  have l := abs_lt.1 l20
  have q : Real.logb 10 20 = -pX 20 := (neg_neg _).symm
  refine ⟨p, ?_, ?_, by norm_num⟩
  · rw [q, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [p, q, abs_lt]; constructor <;> linarith [l.1, l.2]

example := p4_morje ((10 : ℝ) ^ (-6.1 : ℝ)) ((10 : ℝ) ^ (-6.1 : ℝ) / 20) 20 1 (by positivity) ((pX_iff (by positivity) _).2 rfl) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-- Ko kislina pade na 80 %, baza pa ostane enaka, razmerje zraste z 20 na 25.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p4-razmerje
besedilo: »Na višini ostane števec enak, imenovalec pa se zmanjša, zato razmerje zraste: $\dfrac{20}{0{,}80} = 25$.« -/
theorem p4_razmerje (b k : ℝ) (h2 : 0 < k) (r : b / k = 20) : b / (0.80 * k) = 20 / 0.80 ∧ (20 / 0.80 : ℝ) = 25 ∧ b / k < b / (0.80 * k) := by
  have e : b / (0.80 * k) = 20 / 0.80 := by rw [← r]; field_simp
  exact ⟨e, by norm_num, by rw [e, r]; norm_num⟩

example := p4_razmerje 20 1 (by norm_num) (by norm_num)

/-- pH na višini: razmerje 25 da ≈ 7,50, to je nad 7,45.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#p4-visina
besedilo: »$\mathrm{pH} = 6{,}1 + \log 25 \approx 6{,}1 + 1{,}40 = 7{,}50$, kar je nad zgornjo mejo $7{,}45$« -/
theorem p4_visina (K h b k : ℝ) (hK : 0 < K) (hp : pX K = 6.1) (h1 : 0 < b) (h2 : 0 < k) (r : b / k = 20) (e : K = h * b / (0.80 * k)) :
    pX h = 6.1 + Real.logb 10 25 ∧ |Real.logb 10 25 - 1.40| < 0.005 ∧ |pX h - 7.50| < 0.005 ∧ 7.45 < pX h := by
  have p := (hh_ hK h1 (by positivity) e).2
  rw [hp, (p4_razmerje b k h2 r).1, (p4_razmerje b k h2 r).2.1] at p
  have l := abs_lt.1 l25
  have q : Real.logb 10 25 = -pX 25 := (neg_neg _).symm
  refine ⟨p, ?_, ?_, ?_⟩
  · rw [q, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [p, q, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [p, q]; linarith [l.1, l.2]

example := p4_visina ((10 : ℝ) ^ (-6.1 : ℝ)) ((10 : ℝ) ^ (-6.1 : ℝ) / 25) 20 1 (by positivity) ((pX_iff (by positivity) _).2 rfl) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-- Analizator: 0,0307 · 40 = 1,228 ≈ 1,2; razmerje 24 proti 1,2 je 20 (z nezaokroženo vrednostjo 19,5, na celo število 20), pri razmerju 20 je pH ≈ 7,40.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#analizator
besedilo: »Pri $p(\mathrm{CO_2}) = 40\,\mathrm{mmHg}$ je to okoli $1{,}2\,\mathrm{mmol/L}$; s $[\mathrm{HCO_3^-}] = 24\,\mathrm{mmol/L}$ je razmerje $20 : 1$ in $\mathrm{pH} = 6{,}1 + \log 20 \approx 7{,}40$« -/
theorem analizator (K h k : ℝ) (hK : 0 < K) (hp : pX K = 6.1) (h2 : 0 < k) (e : K = h * (20 * k) / k) : |(0.0307 * 40 : ℝ) - 1.2| < 0.05 ∧ (24 / 1.2 : ℝ) = 20 ∧
    |(24 / (0.0307 * 40) : ℝ) - 20| < 0.5 ∧ pX h = 6.1 + Real.logb 10 20 ∧ |pX h - 7.40| < 0.005 := by
  have m := p4_morje K h (20 * k) k hK hp (by positivity) h2 (by field_simp) e
  exact ⟨by norm_num [abs_lt], by norm_num, by norm_num [abs_lt], m.1, m.2.2.1⟩

example := analizator ((10 : ℝ) ^ (-6.1 : ℝ)) ((10 : ℝ) ^ (-6.1 : ℝ) / 20) 1 (by positivity) ((pX_iff (by positivity) _).2 rfl) (by norm_num) (by ring)

/-! ## Pogoste napake pri bazah -/

/-- Tako Ba(OH)₂ kot Ca(OH)₂ da na formulsko enoto natanko dva OH⁻, zato je [OH⁻] = 2c.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#napaka-faktor
besedilo: »Za $\mathrm{Ba(OH)_2}$ in $\mathrm{Ca(OH)_2}$ je $[\mathrm{OH^-}] = 2c$« -/
theorem napaka_faktor (z : ℤ) (n V c oh : ℝ) (hc : c = n / V) (ho : oh = z * n / V)
    (hz : Urejena [(1, MOH2 .Ba)] [(1, M2 .Ba), (z, OH)] ∨ Urejena [(1, MOH2 .Ca)] [(1, M2 .Ca), (z, OH)]) : oh = 2 * c := by
  have : z = 2 := hz.elim (z_dva z).1.1 (z_dva z).2.1
  subst this; rw [ho, hc]; push_cast; ring

example := napaka_faktor 2 1 2 (1 / 2) 1 (by norm_num) (by norm_num) (Or.inr ((z_dva 2).2.2 rfl))

/-- Močna enobazna baza s [OH⁻] = c: pH = 14 − pOH; −log c je pOH in bi bil enak pH samo pri c = 10⁻⁷.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#napaka-ph-baze
besedilo: »**pH baze kar iz $-\log c$.** Pri bazi dobimo najprej $\mathrm{pOH}$, nato $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem napaka_ph_baze (c h oh : ℝ) (hc : 0 < c) (ho : oh = c) (hw : h * oh = Kw) : pX oh = pX c ∧ pX h = 14 - pX oh ∧ (pX h = pX c ↔ c = 1.0e-7) := by
  subst ho
  have p : 0 < h := oh_poz hc (by rw [mul_comm]; exact hw)
  have v := vsota14 p hw
  refine ⟨rfl, by linarith, ?_⟩
  rw [← pX_inj hc (by norm_num), pX7]; constructor <;> intro k <;> linarith

example := napaka_ph_baze 0.01 1.0e-12 0.01 (by norm_num) rfl (by unfold Kw; norm_num)

/-! ## Titracija 25,0 mL ocetne kisline 0,100 mol/L z NaOH 0,100 mol/L -/

/-- Množina kisline, ki ostane po dodatku v litrov baze (pred ekvivalenčno točko). -/
noncomputable def ostane (v : ℝ) : ℝ := 0.0250 * 0.100 - v * 0.100
/-- Množina acetata, ki nastane po dodatku v litrov baze. -/
noncomputable def nastane (v : ℝ) : ℝ := v * 0.100

/-- Začetna množina kisline (v = 0).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-zacetek
besedilo: »Začetna množina kisline: $n(\mathrm{CH_3COOH}) = 0{,}0250\,\mathrm{L} \cdot 0{,}100\,\mathrm{mol/L} = 2{,}50 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem n1_zacetek : ostane 0 = 0.0250 * 0.100 ∧ ostane 0 = 2.50e-3 := by norm_num [ostane]

/-- Po 10,0 mL baze: množini in pH pufra.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-deset
besedilo: »Po $10{,}0\,\mathrm{mL}$: dodali smo $1{,}00 \cdot 10^{-3}\,\mathrm{mol}$ $\mathrm{OH^-}$, ki popolnoma zreagira s kislino. Ostane $n(\mathrm{HA}) = 1{,}50 \cdot 10^{-3}\,\mathrm{mol}$, nastane $n(\mathrm{A^-}) = 1{,}00 \cdot 10^{-3}\,\mathrm{mol}$: to je pufer, zato $\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{1{,}00}{1{,}50} = 4{,}745 - 0{,}176 \approx 4{,}57$.« -/
theorem n1_deset (h : ℝ) (e : 1.8e-5 = h * nastane 0.0100 / ostane 0.0100) : nastane 0.0100 = 1.00e-3 ∧ ostane 0.0100 = 1.50e-3 ∧
    pX h = pX 1.8e-5 + Real.logb 10 (1.00 / 1.50) ∧ |Real.logb 10 (1.00 / 1.50) - (-0.176)| < 0.0005 ∧ |pX h - 4.57| < 0.005 := by
  have a : nastane 0.0100 = 1.00e-3 := by norm_num [nastane]
  have b : ostane 0.0100 = 1.50e-3 := by norm_num [ostane]
  rw [a, b] at e
  have p := (hh_ (by norm_num) (by norm_num) (by norm_num) e).2
  rw [show (1.00e-3 / 1.50e-3 : ℝ) = 1.00 / 1.50 by norm_num] at p
  have k := abs_lt.1 lKa
  have l := abs_lt.1 l15
  refine ⟨a, b, p, ?_, ?_⟩
  · rw [logb_pX, abs_lt]; constructor <;> linarith [l.1, l.2]
  · rw [p, logb_pX, abs_lt]; constructor <;> linarith [l.1, l.2, k.1, k.2]

example := n1_deset 2.7e-5 (by norm_num [ostane, nastane])

/-- Po 12,5 mL baze sta množini enaki, pH = pKₐ ≈ 4,74.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-polovica
besedilo: »Po $12{,}5\,\mathrm{mL}$ je nevtralizirana polovica kisline, $n(\mathrm{HA}) = n(\mathrm{A^-}) = 1{,}25 \cdot 10^{-3}\,\mathrm{mol}$, zato $\mathrm{pH} = \mathrm{p}K_a = 4{,}74$.« -/
theorem n1_polovica (h : ℝ) (e : 1.8e-5 = h * nastane 0.0125 / ostane 0.0125) : ostane 0.0125 = 1 / 2 * ostane 0 ∧ ostane 0.0125 = nastane 0.0125 ∧
    nastane 0.0125 = 1.25e-3 ∧ pX h = pX 1.8e-5 ∧ |pX h - 4.74| < 0.005 := by
  have a : nastane 0.0125 = 1.25e-3 := by norm_num [nastane]
  have b : ostane 0.0125 = 1.25e-3 := by norm_num [ostane]
  rw [a, b] at e
  have p := (polovicna _ h _ _ (by norm_num) (by norm_num) (by norm_num) e).1 rfl
  exact ⟨by norm_num [ostane], by rw [a, b], a, p, by rw [p]; exact p3_pka.1⟩

example := n1_polovica 1.8e-5 (by norm_num [ostane, nastane])

/-- V ekvivalenčni točki (25,0 mL baze) kisline ni več, ves acetat je v skupno 50,0 mL.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-ekvivalencna
besedilo: »Po $25{,}0\,\mathrm{mL}$ smo v ekvivalenčni točki: vsa kislina je pretvorjena v $\mathrm{A^-}$, $n(\mathrm{A^-}) = 2{,}50 \cdot 10^{-3}\,\mathrm{mol}$ v $50{,}0\,\mathrm{mL}$, torej $c(\mathrm{A^-}) = 0{,}0500\,\mathrm{mol/L}$.« -/
theorem n1_ekvivalencna : ostane 0.0250 = 0 ∧ nastane 0.0250 = 2.50e-3 ∧ (0.0250 + 0.0250 : ℝ) = 0.0500 ∧ nastane 0.0250 / (0.0250 + 0.0250) = 0.0500 := by
  norm_num [ostane, nastane]

/-- K_b acetata iz zveze KₐK_b = Kw.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-kb
besedilo: »Acetat je šibka baza: $K_b = \dfrac{K_w}{K_a} = \dfrac{1{,}0 \cdot 10^{-14}}{1{,}8 \cdot 10^{-5}} \approx 5{,}6 \cdot 10^{-10}$.« -/
theorem n1_kb (Kb : ℝ) (e : 1.8e-5 * Kb = Kw) : Kb = 1.0e-14 / 1.8e-5 ∧ |Kb - 5.6e-10| < 0.05e-10 := by
  have : Kb = 1.0e-14 / 1.8e-5 := by rw [eq_div_iff (by norm_num), mul_comm]; exact e
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩

example := n1_kb (1.0e-14 / 1.8e-5) (by unfold Kw; norm_num)

/-- Meji za koren.
pomozno -/
theorem k28 : 5.29e-6 < √(5.6e-10 * 0.0500) ∧ √(5.6e-10 * 0.0500) < 5.30e-6 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Približek za [OH⁻] acetata: ≈ 5,3·10⁻⁶, to je ≈ 0,01 % od c in več kot petdesetkrat več od 10⁻⁷.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-oh
besedilo: »$[\mathrm{OH^-}] \approx \sqrt{K_b c} = \sqrt{5{,}6 \cdot 10^{-10} \cdot 0{,}0500} = \sqrt{2{,}8 \cdot 10^{-11}} \approx 5{,}3 \cdot 10^{-6}\,\mathrm{mol/L}$; to je le $0{,}01\,\%$ od $c$ in mnogo več od $10^{-7}$, zato približek velja.« -/
theorem n1_oh : √(5.6e-10 * 0.0500) = √(2.8e-11) ∧ |√(5.6e-10 * 0.0500) - 5.3e-6| < 0.05e-6 ∧ |√(5.6e-10 * 0.0500) / 0.0500 * 100 - 0.01| < 0.005 ∧
    50 * 1.0e-7 < √(5.6e-10 * 0.0500) := by
  have k := k28
  rw [(del10 _).2.1]
  refine ⟨by norm_num, ?_, ?_, by linarith [k.1]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

/-- pOH ≈ 5,28 in pH ≈ 8,72 v ekvivalenčni točki.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n1-ph
besedilo: »$\mathrm{pOH} = -\log(5{,}3 \cdot 10^{-6}) \approx 5{,}28$ in $\mathrm{pH} = 14{,}00 - 5{,}28 = 8{,}72$.« -/
theorem n1_ph (h : ℝ) (hw : h * 5.3e-6 = Kw) : |pX 5.3e-6 - 5.28| < 0.005 ∧ (14.00 - 5.28 : ℝ) = 8.72 ∧ |pX h - 8.72| < 0.005 := by
  have p : 0 < h := oh_poz (h := 5.3e-6) (by norm_num) (by rw [mul_comm]; exact hw)
  have v := vsota14 p hw
  have l := abs_lt.1 l53
  exact ⟨l53, by norm_num, by rw [abs_lt]; constructor <;> linarith [l.1, l.2]⟩

example := n1_ph (1.0e-14 / 5.3e-6) (by unfold Kw; norm_num)

/-! ## Stopnja protolize in redčenje -/

/-- Iz αc protolizirane kisline sledijo ravnotežne koncentracije in izraz za Kₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-koncentracije
besedilo: »Ravnotežne koncentracije: $[\mathrm{H_3O^+}] = [\mathrm{A^-}] = \alpha c$, $[\mathrm{HA}] = (1 - \alpha)c$, zato $K_a = \dfrac{\alpha^2 c}{1 - \alpha}$.« -/
theorem n2_koncentracije (K c α h a ha : ℝ) (hc : 0 < c) (hα : α < 1) (e1 : ha + a = c) (e2 : h = a) (e3 : a = α * c) (hK : K = h * a / ha) :
    h = α * c ∧ ha = (1 - α) * c ∧ K = α ^ 2 * c / (1 - α) := by
  have b : ha = (1 - α) * c := by linarith
  have p : (1 - α) ≠ 0 := by linarith
  exact ⟨by rw [e2, e3], b, by rw [hK, e2, e3, b]; field_simp⟩

example := n2_koncentracije (1 / 2) 3 (1 / 3) 1 1 2 (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num)

/-- pomozno -/
theorem sibka_alfa {K c α : ℝ} (hc : 0 < c) : Sibka K c (α * c) ↔ 0 < α ∧ α < 1 ∧ K = α ^ 2 * c / (1 - α) := by
  unfold Sibka
  constructor
  · rintro ⟨h1, h2, h3⟩
    have a1 : α < 1 := by nlinarith
    have p : 1 - α ≠ 0 := by linarith
    exact ⟨(pos_iff_pos_of_mul_pos h1).2 hc, a1, by rw [h3, show c - α * c = (1 - α) * c by ring]; field_simp⟩
  · rintro ⟨h1, h2, h3⟩
    have p : 1 - α ≠ 0 := by linarith
    exact ⟨by positivity, by nlinarith, by rw [h3, show c - α * c = (1 - α) * c by ring]; field_simp⟩

/-- Pogoj 0 < α < 1 in izraz za Kₐ sta enakovredna kvadratni enačbi s pozitivnim α; edina rešitev je zapisani koren.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-koren
besedilo: »Preuredimo v kvadratno enačbo $c\alpha^2 + K_a\alpha - K_a = 0$. Ker mora biti $0 < \alpha < 1$, vzamemo pozitivni koren: $\alpha = \dfrac{-K_a + \sqrt{K_a^2 + 4K_ac}}{2c}$.« -/
theorem n2_koren (K c α : ℝ) (hK : 0 < K) (hc : 0 < c) : (0 < α ∧ α < 1 ∧ K = α ^ 2 * c / (1 - α) ↔ 0 < α ∧ c * α ^ 2 + K * α - K = 0) ∧
    (0 < α ∧ α < 1 ∧ K = α ^ 2 * c / (1 - α) ↔ α = (-K + √(K ^ 2 + 4 * K * c)) / (2 * c)) := by
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨h1, ?_⟩, fun ⟨h1, h2⟩ => ?_⟩, by rw [← sibka_alfa hc, alfa_iff hK hc, alfa]⟩
  · rw [eq_div_iff (by linarith)] at h3; linarith
  · have a1 : α < 1 := by
      by_contra q
      have : 0 < c * α ^ 2 := by positivity
      nlinarith [not_lt.1 q]
    exact ⟨h1, a1, by rw [eq_div_iff (by linarith)]; linarith⟩

example := n2_koren (1 / 2) 3 (1 / 3) (by norm_num) (by norm_num)

/-- Odvod f(α) = α²/(1 − α) na (0, 1), njegova pozitivnost, naraščanje in obrnljivost (vsako pozitivno vrednost zavzame natanko enkrat).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-monotonost
besedilo: »$f(\alpha) = \dfrac{\alpha^2}{1 - \alpha} = \dfrac{K_a}{c}$. Odvod $f'(\alpha) = \dfrac{\alpha(2 - \alpha)}{(1 - \alpha)^2}$ je na $(0, 1)$ pozitiven, zato je $f$ naraščajoča in obrnljiva« -/
theorem n2_monotonost : (∀ K c α : ℝ, 0 < c → α < 1 → K = α ^ 2 * c / (1 - α) → α ^ 2 / (1 - α) = K / c) ∧
    (∀ α ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun t : ℝ => t ^ 2 / (1 - t)) (α * (2 - α) / (1 - α) ^ 2) α ∧ 0 < α * (2 - α) / (1 - α) ^ 2) ∧
    StrictMonoOn (fun t : ℝ => t ^ 2 / (1 - t)) (Ioo 0 1) ∧ BijOn (fun t : ℝ => t ^ 2 / (1 - t)) (Ioo 0 1) (Ioi 0) := by
  have m : StrictMonoOn (fun t : ℝ => t ^ 2 / (1 - t)) (Ioo 0 1) := by
    rintro a ⟨a0, a1⟩ b ⟨b0, b1⟩ ab
    show a ^ 2 / (1 - a) < b ^ 2 / (1 - b)
    exact div_lt_div₀ (by nlinarith) (by linarith) (by positivity) (by linarith)
  refine ⟨fun K c α hc hα e => ?_, ?_, m, ?_, m.injOn, ?_⟩
  · have p : 1 - α ≠ 0 := by linarith
    rw [e]; field_simp
  · rintro α ⟨a0, a1⟩
    have p : 1 - α ≠ 0 := by linarith
    refine ⟨?_, div_pos (mul_pos a0 (by linarith)) (by positivity)⟩
    have h1 : HasDerivAt (fun t : ℝ => t ^ 2) (2 * α) α := by simpa using hasDerivAt_pow 2 α
    have h2 : HasDerivAt (fun t : ℝ => 1 - t) (-1) α := by simpa using (hasDerivAt_id' α).const_sub 1
    refine (h1.div h2 p).congr_deriv ?_
    congr 1; ring
  · rintro a ⟨a0, a1⟩
    exact div_pos (by positivity) (by linarith)
  · intro y hy
    have s := (sibka_alfa (one_pos)).1 ((alfa_iff hy one_pos).2 rfl)
    exact ⟨alfa y 1, ⟨s.1, s.2.1⟩, by show _ / _ = y; rw [← mul_one (alfa y 1 ^ 2)]; exact s.2.2.symm⟩

example := n2_monotonost.1 (1 / 2) 3 (1 / 3) (by norm_num) (by norm_num) (by norm_num)
example := n2_monotonost.2.1 (1 / 2) ⟨by norm_num, by norm_num⟩

/-- pomozno -/
theorem alfa_eq {K c : ℝ} (hK : 0 < K) (hc : 0 < c) : alfa K c = 2 * K / (K + √(K ^ 2 + 4 * K * c)) := by
  have q := Real.mul_self_sqrt (show (0 : ℝ) ≤ K ^ 2 + 4 * K * c by positivity)
  have p : 0 < K + √(K ^ 2 + 4 * K * c) := by positivity
  rw [alfa, div_eq_div_iff (by positivity) p.ne']
  linear_combination q

/-- pomozno -/
theorem alfa_pada {K c c' : ℝ} (hK : 0 < K) (hc' : 0 < c') (h : c' < c) : alfa K c < alfa K c' := by
  rw [alfa_eq hK (hc'.trans h), alfa_eq hK hc']
  refine div_lt_div_of_pos_left (by positivity) (by positivity) ?_
  have : √(K ^ 2 + 4 * K * c') < √(K ^ 2 + 4 * K * c) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
  linarith

/-- Manjša koncentracija da večji Kₐ/c in večjo stopnjo protolize; ta je natanko tista vrednost α iz (0, 1), pri kateri je f(α) = Kₐ/c.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-redcenje
besedilo: »Ko $c$ pada, $K_a/c$ raste, zato raste tudi $\alpha = f^{-1}(K_a/c)$: z redčenjem stopnja protolize narašča.« -/
theorem n2_redcenje (K c c' : ℝ) (hK : 0 < K) (hc' : 0 < c') (h : c' < c) : K / c < K / c' ∧ alfa K c < alfa K c' ∧
    ∀ α : ℝ, 0 < α → α < 1 → (α ^ 2 / (1 - α) = K / c ↔ α = alfa K c) := by
  have hc := hc'.trans h
  refine ⟨div_lt_div_of_pos_left hK hc' h, alfa_pada hK hc' h, fun α a0 a1 => ?_⟩
  rw [← alfa_iff hK hc, sibka_alfa hc, div_eq_div_iff (by linarith) hc.ne', eq_div_iff (show 1 - α ≠ 0 by linarith)]
  exact ⟨fun e => ⟨a0, a1, e.symm⟩, fun e => e.2.2.symm⟩

example := (n2_redcenje 1 2 1 (by norm_num) (by norm_num) (by norm_num)).2.2 (1 / 2) (by norm_num) (by norm_num)

/-- Bilanca naboja [H₃O⁺] = [A⁻] + [OH⁻] z [A⁻] > 0 da [H₃O⁺] > [OH⁻] in zato pri 25 °C pH < 7, ne glede na redčenje.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-bilanca
besedilo: »**bilanca naboja** $[\mathrm{H_3O^+}] = [\mathrm{A^-}] + [\mathrm{OH^-}]$ da $[\mathrm{H_3O^+}] > [\mathrm{OH^-}]$, ker je $[\mathrm{A^-}] > 0$, torej $\mathrm{pH} < 7$« -/
theorem n2_bilanca (h a oh : ℝ) (hh : 0 < h) (ha : 0 < a) (e : h = a + oh) (hw : h * oh = Kw) : oh < h ∧ pX h < 7 := by
  have k : oh < h := by linarith
  exact ⟨k, ((nevtralna h oh 1 hh (oh_poz hh hw) one_pos).2.1 hw).2.1.1 k⟩

example := n2_bilanca 2.0e-7 1.5e-7 0.5e-7 (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- pomozno -/
theorem bilanca_meje {h a c oh : ℝ} (hh : 0 < h) (ha : 0 < a) (hac : a ≤ c) (e : h = a + oh) (hw : h * oh = Kw) : 1.0e-7 < h ∧ h < 1.0e-7 + c := by
  have k := oh_poz hh hw
  have w : h * oh = 1.0e-7 * 1.0e-7 := by rw [hw, Kw]; norm_num
  have b : 1.0e-7 < h := by
    by_contra q
    have q := not_lt.1 q
    have : h * oh < 1.0e-7 * 1.0e-7 := by nlinarith
    linarith
  have o : oh < 1.0e-7 := by
    by_contra q
    have q := not_lt.1 q
    have := mul_le_mul_of_nonneg_left q hh.le
    linarith
  exact ⟨b, by linarith⟩

/-- Odgovor: α z redčenjem narašča in gre proti 1. Za vsako družino raztopin kisline, ki ustreza bilanci naboja in ionskemu produktu vode, gre pH pri c → 0 proti 7, a je vedno manjši od 7.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#n2-odgovor
besedilo: »Odgovor: $\alpha = \dfrac{-K_a + \sqrt{K_a^2 + 4K_ac}}{2c}$ narašča z redčenjem in gre proti $1$; pH raztopine kisline se ob redčenju le približuje $7$, a ga ne preseže.« -/
theorem n2_odgovor (K : ℝ) (hK : 0 < K) (h a : ℝ → ℝ) (hh : ∀ c > 0, 0 < h c) (ha : ∀ c > 0, 0 < a c ∧ a c ≤ c) (e : ∀ c > 0, h c = a c + Kw / h c) :
    (∀ c > 0, ∀ α : ℝ, 0 < α ∧ α < 1 ∧ K = α ^ 2 * c / (1 - α) ↔ α = (-K + √(K ^ 2 + 4 * K * c)) / (2 * c)) ∧
    (∀ c c' : ℝ, 0 < c' → c' < c → alfa K c < alfa K c') ∧ Tendsto (alfa K) (𝓝[>] 0) (𝓝 1) ∧
    (∀ c > 0, pX (h c) < 7) ∧ Tendsto (fun c => pX (h c)) (𝓝[>] 0) (𝓝 7) := by
  have b (c : ℝ) (hc : 0 < c) := bilanca_meje (hh c hc) (ha c hc).1 (ha c hc).2 (e c hc) (mul_div_cancel₀ Kw (hh c hc).ne')
  refine ⟨fun c hc α => (n2_koren K c α hK hc).2, fun c c' => alfa_pada hK, ?_, fun c hc => ?_, ?_⟩
  · have t : Tendsto (fun c : ℝ => 2 * K / (K + √(K ^ 2 + 4 * K * c))) (𝓝 0) (𝓝 (2 * K / (K + √(K ^ 2 + 4 * K * 0)))) := by
      refine ContinuousAt.tendsto (ContinuousAt.div (by fun_prop) (by fun_prop) (by positivity))
    rw [mul_zero, add_zero, Real.sqrt_sq hK.le, show 2 * K / (K + K) = 1 by field_simp; norm_num] at t
    refine (t.mono_left nhdsWithin_le_nhds).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with c hc using (alfa_eq hK hc).symm
  · exact (n2_bilanca _ _ _ (hh c hc) (ha c hc).1 (e c hc) (mul_div_cancel₀ Kw (hh c hc).ne')).2
  · have t : Tendsto h (𝓝[>] 0) (𝓝 1.0e-7) := by
      have g : Tendsto (fun c : ℝ => 1.0e-7 + c) (𝓝[>] 0) (𝓝 (1.0e-7 + 0)) := (Continuous.tendsto (by fun_prop) 0).mono_left nhdsWithin_le_nhds
      rw [add_zero] at g
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds g ?_ ?_ <;> filter_upwards [self_mem_nhdsWithin] with c hc
      · exact (b c hc).1.le
      · exact (b c hc).2.le
    have p : ContinuousAt pX 1.0e-7 := ((Real.continuousAt_log (by norm_num)).div_const _).neg
    have := p.tendsto.comp t
    rwa [pX7] at this

/-- Bilanca naboja z [A⁻] = c kot kvadratna enačba.
pomozno -/
theorem hcl_iff {h c : ℝ} : 0 < h ∧ h = c + Kw / h ↔ h = (c + √(c ^ 2 + 4 * Kw)) / 2 := by
  have w := Kw_poz
  have q := Real.sq_sqrt (show (0 : ℝ) ≤ c ^ 2 + 4 * Kw by positivity)
  constructor
  · rintro ⟨hh, e⟩
    have e2 : h * h = c * h + Kw := by
      have := congrArg (· * h) e
      simp only [add_mul, div_mul_cancel₀ _ hh.ne'] at this; exact this
    have s : √(c ^ 2 + 4 * Kw) = 2 * h - c := by
      rw [show c ^ 2 + 4 * Kw = (2 * h - c) ^ 2 by linear_combination (-4) * e2]
      refine Real.sqrt_sq ?_
      have : 0 < Kw / h := by positivity
      linarith
    rw [s]; ring
  · intro e
    have g : |c| < √(c ^ 2 + 4 * Kw) := Real.lt_sqrt_of_sq_lt (by rw [sq_abs]; linarith)
    have hh : 0 < h := by rw [e]; linarith [neg_abs_le c]
    refine ⟨hh, ?_⟩
    have s : √(c ^ 2 + 4 * Kw) = 2 * h - c := by rw [e]; ring
    rw [s] at q
    field_simp
    linear_combination q / 4

example := n2_odgovor 1 one_pos (fun c => (c + √(c ^ 2 + 4 * Kw)) / 2) id (fun _ _ => (hcl_iff.2 rfl).1) (fun _ hc => ⟨hc, le_rfl⟩) (fun _ _ => (hcl_iff.2 rfl).2)

/-! ## Amoniak 0,050 mol/L -/

/-- Meji za koren.
pomozno -/
theorem k90 : 9.486e-4 < √(1.8e-5 * 0.050) ∧ √(1.8e-5 * 0.050) < 9.488e-4 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Izraz za K_b iz ohranitve dušika ([NH₃] + [NH₄⁺] = 0,050) in enakosti nastalih ionov.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#amoniak-konstanta
besedilo: »**Konstanta:** $K_b = \dfrac{x^2}{0{,}050 - x}$.« -/
theorem amoniak_konstanta (Kb nh3 nh4 oh x : ℝ) (e1 : nh3 + nh4 = 0.050) (e2 : nh4 = oh) (e3 : oh = x) (hK : Kb = nh4 * oh / nh3) :
    nh3 = 0.050 - x ∧ Kb = x ^ 2 / (0.050 - x) := by
  have : nh3 = 0.050 - x := by linarith
  exact ⟨this, by rw [hK, this, e2, e3, sq]⟩

example := amoniak_konstanta 0.0025 0.040 0.010 0.010 0.010 (by norm_num) rfl rfl (by norm_num)

/-- Približek √(K_b c) za amoniak; prava vrednost je manjša, a za manj kot 2 %.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#amoniak-priblizek
besedilo: »**Približek:** $x \approx \sqrt{1{,}8 \cdot 10^{-5} \cdot 0{,}050} = \sqrt{9{,}0 \cdot 10^{-7}} \approx 9{,}49 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem amoniak_priblizek (x : ℝ) (s : Sibka 1.8e-5 0.050 x) : √(1.8e-5 * 0.050) = √(9.0e-7) ∧ |√(1.8e-5 * 0.050) - 9.49e-4| < 0.005e-4 ∧
    x < √(1.8e-5 * 0.050) ∧ 0.98 * √(1.8e-5 * 0.050) < x := by
  have k := k90
  have p := priblizek s
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], p.1, lt_of_le_of_lt ?_ p.2⟩
  refine mul_le_mul_of_nonneg_right ?_ (Real.sqrt_nonneg _)
  rw [(del10 x).2.2]; linarith [p.1, k.2]

example := amoniak_priblizek _ (obstaja (by norm_num) (by norm_num))

/-- Delež ≈ 1,9 % je pod 5 % (tudi za pravo vrednost x).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#amoniak-preverimo
besedilo: »**Preverimo:** $\dfrac{9{,}49 \cdot 10^{-4}}{0{,}050} \approx 1{,}9\,\% < 5\,\%$, približek drži.« -/
theorem amoniak_preverimo (x : ℝ) (s : Sibka 1.8e-5 0.050 x) : |(9.49e-4 / 0.050 * 100 : ℝ) - 1.9| < 0.05 ∧ (9.49e-4 / 0.050 * 100 : ℝ) < 5 ∧ x / 0.050 * 100 < 5 := by
  have k := k90
  have p := priblizek s
  exact ⟨by norm_num [abs_lt], by norm_num, by rw [(del10 x).2.2]; linarith [k.2, p.1]⟩

example := amoniak_preverimo _ (obstaja (by norm_num) (by norm_num))

/-- pH raztopine amoniaka (25 °C) iz pOH ≈ 3,02.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#amoniak-ph
besedilo: »**pH:** $14{,}00 - 3{,}02 = 10{,}98$.« -/
theorem amoniak_ph (h : ℝ) (hw : h * 9.49e-4 = Kw) : |pX 9.49e-4 - 3.02| < 0.005 ∧ (14.00 - 3.02 : ℝ) = 10.98 ∧ |pX h - 10.98| < 0.005 := by
  have p : 0 < h := oh_poz (h := 9.49e-4) (by norm_num) (by rw [mul_comm]; exact hw)
  have v := vsota14 p hw
  have l := abs_lt.1 l949
  exact ⟨l949, by norm_num, by rw [abs_lt]; constructor <;> linarith [l.1, l.2]⟩

example := amoniak_ph (1.0e-14 / 9.49e-4) (by unfold Kw; norm_num)

/-- Konjugirana kislina amoniaka: Kₐ in pKₐ iz KₐK_b = Kw.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#amoniak-konjugirana
besedilo: »konjugirana kislina $\mathrm{NH_4^+}$ ima $K_a = K_w/K_b = 1{,}0 \cdot 10^{-14}/1{,}8 \cdot 10^{-5} \approx 5{,}6 \cdot 10^{-10}$, $\mathrm{p}K_a \approx 9{,}26$« -/
theorem amoniak_konjugirana (K : ℝ) (e : K * 1.8e-5 = Kw) : K = 1.0e-14 / 1.8e-5 ∧ |K - 5.6e-10| < 0.05e-10 ∧ |pX K - 9.26| < 0.005 := by
  have k : K = 1.0e-14 / 1.8e-5 := (eq_div_iff (by norm_num)).2 e
  have p : 0 < K := by rw [k]; norm_num
  have l := abs_lt.1 lKa2
  have v : pX K + pX 1.8e-5 = 14 := vsota14 p e
  exact ⟨k, by rw [k]; norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [l.1, l.2]⟩

example := amoniak_konjugirana (1.0e-14 / 1.8e-5) (by unfold Kw; norm_num)

/-! ## Bolj natančno -/

/-- Sistem (Kₐ, Kw, masna bilanca, bilanca naboja) se z izločitvijo [HA], [A⁻] in [OH⁻] prevede natanko na kubično enačbo za h = [H₃O⁺]; vsaka pozitivna rešitev kubične enačbe
da rešitev sistema.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kubicna
besedilo: »Raztopina šibke kisline je natančno opisana s sistemom: ravnotežji $K_a$ in $K_w$, masna bilanca $c = [\mathrm{HA}] + [\mathrm{A^-}]$ in bilanca naboja $[\mathrm{H_3O^+}] = [\mathrm{A^-}] + [\mathrm{OH^-}]$. Izločanje neznank vodi v kubično enačbo za $[\mathrm{H_3O^+}]$« -/
theorem kubicna (K W c h : ℝ) (hK : 0 < K) (hh : 0 < h) :
    (∃ ha a oh : ℝ, h * a = K * ha ∧ h * oh = W ∧ c = ha + a ∧ h = a + oh) ↔ h ^ 3 + K * h ^ 2 - (K * c + W) * h - K * W = 0 := by
  constructor
  · rintro ⟨ha, a, oh, e1, e2, e3, e4⟩
    subst e3 e2
    linear_combination (h ^ 2 + K * h) * e4 + h * e1
  · intro e
    have p : 0 < K + h := by positivity
    refine ⟨c * h / (K + h), c * K / (K + h), W / h, by field_simp, by field_simp, by field_simp; ring, ?_⟩
    field_simp
    linear_combination e

example := (kubicna 1 (27 / 20) (3 / 2) (3 / 2) (by norm_num) (by norm_num)).1 ⟨9 / 10, 6 / 10, 9 / 10, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- pomozno -/
theorem hcl8 {h : ℝ} (hh : 0 < h) (e : h = 1.0e-8 + Kw / h) : 1.0512e-7 < h ∧ h < 1.0513e-7 := by
  have r := hcl_iff.1 ⟨hh, e⟩
  have k : 2.0024e-7 < √(1.0e-8 ^ 2 + 4 * Kw) ∧ √(1.0e-8 ^ 2 + 4 * Kw) < 2.0026e-7 := by
    unfold Kw; exact kor (by norm_num) (by norm_num) (by norm_num)
  constructor <;> rw [r] <;> linarith [k.1, k.2]

/-- HCl s c = 10⁻⁸: −log c = 8 bi pomenilo bazično raztopino, bilanca naboja pa da kvadratno enačbo in [H₃O⁺] > [OH⁻], torej pH < 7.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#razredcena
besedilo: »Za $\mathrm{HCl}$ s $c = 1{,}0 \cdot 10^{-8}\,\mathrm{mol/L}$ bi naivni račun dal $\mathrm{pH} = 8$, kar je nesmisel (kislina ne more dati bazične raztopine). Bilanca naboja $[\mathrm{H_3O^+}] = c + [\mathrm{OH^-}] = c + K_w/[\mathrm{H_3O^+}]$ da kvadratno enačbo« -/
theorem razredcena (h oh : ℝ) (hh : 0 < h) (hw : h * oh = Kw) (e : h = 1.0e-8 + oh) : pX 1.0e-8 = 8 ∧ h = 1.0e-8 + Kw / h ∧ h ^ 2 - 1.0e-8 * h - Kw = 0 ∧ oh < h ∧ pX h < 7 := by
  have k : oh = Kw / h := by rw [eq_div_iff hh.ne', mul_comm]; exact hw
  have b := n2_bilanca h 1.0e-8 oh hh (by norm_num) e hw
  refine ⟨?_, by rw [← k]; exact e, by rw [← hw]; linear_combination h * e, b⟩
  rw [show (1.0e-8 : ℝ) = 10 ^ (-8 : ℤ) by norm_num, pX_pot]; norm_num

example := razredcena ((1.0e-8 + √(1.0e-8 ^ 2 + 4 * Kw)) / 2) (Kw / ((1.0e-8 + √(1.0e-8 ^ 2 + 4 * Kw)) / 2)) ((hcl_iff.2 rfl).1) (mul_div_cancel₀ _ (hcl_iff.2 rfl).1.ne') ((hcl_iff.2 rfl).2)

/-- −log₁₀(1.0512e-7) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l1051 : |pX (1.0512e-7) - (6.98)| < 0.005 := by
  have h1 := pX_sp (1.0512) 40 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.0512) 47 (-1) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.0512e-7 : ℝ) = 1.0512 / 10 ^ 7 by norm_num, pX_man _ 7 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(1.0513e-7) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l1052 : |pX (1.0513e-7) - (6.98)| < 0.005 := by
  have h1 := pX_sp (1.0513) 40 (-1) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (1.0513) 47 (-1) (by norm_num) (by norm_num) (by norm_num)
  rw [show (1.0513e-7 : ℝ) = 1.0513 / 10 ^ 7 by norm_num, pX_man _ 7 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- Edina pozitivna rešitev bilance naboja (za vsak c) in njena vrednost pri c = 10⁻⁸ mol/L.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#razredcena-resitev
besedilo: »$$[\mathrm{H_3O^+}] = \frac{c + \sqrt{c^2 + 4K_w}}{2} \approx 1{,}05 \cdot 10^{-7}\,\mathrm{mol/L}, \qquad \mathrm{pH} \approx 6{,}98.$$« -/
theorem razredcena_resitev : (∀ c h : ℝ, 0 < h ∧ h = c + Kw / h ↔ h = (c + √(c ^ 2 + 4 * Kw)) / 2) ∧
    ∀ h : ℝ, 0 < h → h = 1.0e-8 + Kw / h → |h - 1.05e-7| < 0.005e-7 ∧ |pX h - 6.98| < 0.005 := by
  refine ⟨fun c h => hcl_iff, fun h hh e => ?_⟩
  have o := hcl8 hh e
  have h1 := (pX_lt hh (by norm_num)).2 o.1
  have h2 := (pX_lt (by norm_num) hh).2 o.2
  have k1 := abs_lt.1 l1051
  have k2 := abs_lt.1 l1052
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [k1.1, k1.2, k2.1, k2.2, o.1, o.2]

example := razredcena_resitev.2 _ ((hcl_iff.2 rfl).1) ((hcl_iff.2 rfl).2)

/-- Koncentracija baze A⁻ v pufru s skupno koncentracijo C pri danem pH = p (toliko močne baze moramo dodati kislini, če ione vode zanemarimo). -/
noncomputable def baza (K C p : ℝ) : ℝ := C * K / (K + (10 : ℝ) ^ (-p))

/-- Kapaciteta pufra kot funkcija h = [H₃O⁺]. -/
noncomputable def beta (K C h : ℝ) : ℝ := Real.log 10 * C * (K * h / (K + h) ^ 2)

/-- pomozno -/
theorem beta_max {K C h : ℝ} (hK : 0 < K) (hC : 0 < C) (hh : 0 < h) : beta K C h ≤ beta K C K ∧ (beta K C h = beta K C K ↔ h = K) := by
  have l : 0 < Real.log 10 * C := mul_pos (Real.log_pos (by norm_num)) hC
  have d : K * K / (K + K) ^ 2 - K * h / (K + h) ^ 2 = (K - h) ^ 2 / (4 * (K + h) ^ 2) := by field_simp; ring
  have n : 0 ≤ (K - h) ^ 2 / (4 * (K + h) ^ 2) := by positivity
  unfold beta
  refine ⟨mul_le_mul_of_nonneg_left (by linarith) l.le, ?_⟩
  rw [mul_right_inj' l.ne']
  constructor
  · intro e
    have z : (K - h) ^ 2 / (4 * (K + h) ^ 2) = 0 := by linarith
    linarith [(pow_eq_zero_iff two_ne_zero).1 ((div_eq_zero_iff.1 z).resolve_right (by positivity))]
  · rintro rfl; rfl

/-- Spodnja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Meji za ln 10.
pomozno -/
theorem ln10 : 2.3025 < Real.log (10) ∧ Real.log (10) < 2.3035 := by
  have h1 := ln_sp (10) 119 274 (by norm_num) (by rw [show 274 = 2 * 137 from rfl, pow_mul]; norm_num)
  have h2 := ln_zg (10) 33 76 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Pri pH = p je [A⁻] rešitev izraza za Kₐ z [HA] + [A⁻] = C; njen odvod po pH je ln 10 · C·Kₐh/(Kₐ + h)² z ln 10 ≈ 2,303, ta pa je največji natanko pri h = Kₐ, torej pri pH = pKₐ.
Ione H₃O⁺ in OH⁻ v bilanci naboja zanemarimo (od tod »≈«).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kapaciteta
besedilo: »Za pufer s skupno koncentracijo $C = [\mathrm{HA}] + [\mathrm{A^-}]$ je $\beta \approx 2{,}303\,C\frac{K_a[\mathrm{H_3O^+}]}{(K_a + [\mathrm{H_3O^+}])^2}$, kar ima maksimum pri $[\mathrm{H_3O^+}] = K_a$, torej pri $\mathrm{pH} = \mathrm{p}K_a$« -/
theorem kapaciteta (K C : ℝ) (hK : 0 < K) (hC : 0 < C) (p : ℝ) : (∀ a ha : ℝ, 0 < ha → ha + a = C → K = (10 : ℝ) ^ (-p) * a / ha → a = baza K C p) ∧
    HasDerivAt (baza K C) (beta K C ((10 : ℝ) ^ (-p))) p ∧ |Real.log 10 - 2.303| < 0.0005 ∧
    (∀ h > 0, beta K C h ≤ beta K C K ∧ (beta K C h = beta K C K ↔ h = K)) ∧ ((10 : ℝ) ^ (-p) = K ↔ p = pX K) := by
  have t : (0 : ℝ) < 10 ^ (-p) := by positivity
  refine ⟨fun a ha h1 h2 h3 => ?_, ?_, ?_, fun h hh => beta_max hK hC hh, ?_⟩
  · rw [eq_div_iff h1.ne'] at h3
    rw [baza, eq_div_iff (by positivity), ← h2]; linear_combination (-1) * h3
  · have d : HasDerivAt (fun p : ℝ => (10 : ℝ) ^ (-p)) (Real.log 10 * (-1) * (10 : ℝ) ^ (-p)) p := (hasDerivAt_neg p).const_rpow (by norm_num)
    have d2 := (hasDerivAt_const p (C * K)).div (d.const_add K) (by positivity)
    refine d2.congr_deriv ?_
    unfold beta; field_simp; ring
  · have := ln10; rw [abs_lt]; constructor <;> linarith [this.1, this.2]
  · rw [eq_comm, ← pX_iff hK, eq_comm]

example := (kapaciteta 1 1 one_pos one_pos 0).1 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek pufra: enačba iz izraza za Kₐ in največja kapaciteta (pri dani skupni koncentraciji C) pri pH = pKₐ.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#povzetek-pufer
besedilo: »Pufer: šibka kislina in njena konjugirana baza; $\mathrm{pH} = \mathrm{p}K_a + \log(n(\mathrm{A^-})/n(\mathrm{HA}))$; najboljši pri $\mathrm{pH} \approx \mathrm{p}K_a$.« -/
theorem povzetek_pufer (K h nA nHA C : ℝ) (hK : 0 < K) (h1 : 0 < nA) (h2 : 0 < nHA) (hC : 0 < C) (e : K = h * nA / nHA) :
    pX h = pX K + Real.logb 10 (nA / nHA) ∧ beta K C h ≤ beta K C K ∧ (beta K C h = beta K C K ↔ pX h = pX K) := by
  have p := hh_ hK h1 h2 e
  exact ⟨p.2, (beta_max hK hC p.1).1, by rw [pX_inj p.1 hK]; exact (beta_max hK hC p.1).2⟩

example := povzetek_pufer 2 1 4 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Enačba iz izraza za Kₐ in razlog za najučinkovitejši pufer: odvod dodane baze po pH je pri pH = p pri vsakem p kvečjemu tolikšen kot pri pH = pKₐ, enak le tam.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#znam-pufer
besedilo: »zakaj je pufer najučinkovitejši pri $\mathrm{pH} = \mathrm{p}K_a$« -/
theorem znam_pufer (K C p : ℝ) (hK : 0 < K) (hC : 0 < C) : deriv (baza K C) p ≤ deriv (baza K C) (pX K) ∧ (deriv (baza K C) p = deriv (baza K C) (pX K) ↔ p = pX K) := by
  have k (p : ℝ) := kapaciteta K C hK hC p
  rw [(k p).2.1.deriv, (k (pX K)).2.1.deriv, (k (pX K)).2.2.2.2.2 rfl, ← (k p).2.2.2.2]
  exact beta_max hK hC (by positivity)

example := znam_pufer 1 1 0 one_pos one_pos

/-! ## Preveri se -/

/-- 0,0010 = 10⁻³ (in ne 10⁻¹), zato je pH 3 in ne 1.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-nicle
besedilo: »Ničel nisi prav preštel: $0{,}0010 = 10^{-3}$, ne $10^{-1}$.« -/
theorem kviz_nicle : (0.0010 : ℝ) = 10 ^ (-3 : ℤ) ∧ (0.0010 : ℝ) ≠ 10 ^ (-1 : ℤ) ∧ pX 0.0010 = 3 ∧ pX (10 ^ (-1 : ℤ)) = 1 :=
  ⟨by norm_num, by norm_num, pX0001, by rw [pX_pot]; norm_num⟩

/-- HNO₃ s c = 0,0010 ima pH 3; enako koncentrirana močna baza ima pH 11 (25 °C).
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-hno3
besedilo: »$\mathrm{HNO_3}$ je močna kislina: $[\mathrm{H_3O^+}] = 1{,}0 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} = 3{,}0$. Vrednost $11{,}0$ bi bil pH enako koncentrirane močne baze.« -/
theorem kviz_hno3 (n V h oh h' : ℝ) (hc : n / V = 0.0010) (hh : h = 1 * n / V) (ho : oh = 1 * n / V) (hw : h' * oh = Kw) : h = 1.0e-3 ∧ pX h = 3 ∧ pX h' = 11 := by
  rw [one_mul, hc] at hh ho
  subst hh ho
  have v := vsota14 (oh_poz (h := 0.0010) (by norm_num) (by rw [mul_comm]; exact hw)) hw
  rw [pX0001] at v
  exact ⟨by norm_num, pX0001, by linarith⟩

example := kviz_hno3 0.001 1 0.001 0.001 1.0e-11 (by norm_num) (by norm_num) (by norm_num) (by unfold Kw; norm_num)

/-- pomozno -/
theorem ph4 {h oh : ℝ} (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) : h = 1.0e-4 ∧ pX oh = 10 ∧ oh = 1.0e-10 := by
  have v := vsota14 hh hw
  have o := oh_poz hh hw
  have a : pX (1.0e-4) = 4 := by rw [show (1.0e-4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pX_pot]; norm_num
  have b : pX (1.0e-10) = 10 := by rw [show (1.0e-10 : ℝ) = 10 ^ (-10 : ℤ) by norm_num, pX_pot]; norm_num
  exact ⟨(pX_inj hh (by norm_num)).1 (by rw [hp, a]), by linarith, (pX_inj o (by norm_num)).1 (by rw [b]; linarith)⟩

/-- [OH⁻] = 10⁻ᵖᴼᴴ (splošno); pri pH = 4 je to 10⁻¹⁰, ne 4·10⁻¹⁰.
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-predfaktor
besedilo: »pOH je le eksponent: $[\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$, brez faktorja $4$« -/
theorem kviz_predfaktor (h oh : ℝ) (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) : oh = (10 : ℝ) ^ (-pX oh) ∧ oh = 1.0e-10 ∧ oh ≠ 4.0e-10 := by
  have k := (ph4 hh hp hw).2.2
  exact ⟨(pX_iff (oh_poz hh hw) _).1 rfl, k, by rw [k]; norm_num⟩

example := kviz_predfaktor 1.0e-4 1.0e-10 (by norm_num) (by rw [show (1.0e-4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pX_pot]; norm_num) (by unfold Kw; norm_num)

/-- Pri pH 4 (25 °C) je pOH 10 in [OH⁻] = 10⁻¹⁰; 1,0·10⁻⁴ je [H₃O⁺].
trditev: UNI-ULFKKT-KEMIJA/kisline-in-baze#kviz-poh
besedilo: »$\mathrm{pOH} = 14{,}0 - 4{,}0 = 10{,}0$, zato $[\mathrm{OH^-}] = 10^{-10}\,\mathrm{mol/L}$. $1{,}0 \cdot 10^{-4}\,\mathrm{mol/L}$ je koncentracija $\mathrm{H_3O^+}$.« -/
theorem kviz_poh (h oh : ℝ) (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) : pX oh = 14 - 4 ∧ pX oh = 10 ∧ oh = 10 ^ (-10 : ℤ) ∧ h = 1.0e-4 := by
  have k := ph4 hh hp hw
  exact ⟨by rw [k.2.1]; norm_num, k.2.1, by rw [k.2.2]; norm_num, k.1⟩

example := kviz_poh 1.0e-4 1.0e-10 (by norm_num) (by rw [show (1.0e-4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pX_pot]; norm_num) (by unfold Kw; norm_num)

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.KislineInBaze
