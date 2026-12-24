/-
vir: content/lessons/UNI-ULFE-OE1/kapacitivnost.md
sha256: e2a185447a34b268514330a16805527a92cf8a4c008d3bba9481b96eb63def39
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (µF, pF, mm, kV, MV/m, mC, mJ so faktorji potenc 10).
Kondenzator `Kond A ε a b Q D E U C` ima radialno (ali ravno) simetrijo: predpostavke so Gaussov zakon D(r)·A(r) = Q s ploščino A(r)
Gaussove ploskve (`valj l r` = 2πrl, `krogla r` = 4πr², pri ploščah stalna S), snovni zakon E = D/ε in U = ∫E dr od a do b;
C = Q/U. Vrednosti pri r = a in r = b so polja tik ob vodniku. Osamljena krogla `Osamljena` ima U = lim ∫E dr za b → ∞. Zaporedna
in vzporedna vezava (`Zap`, `Vzp`) sta enačbi Q = CU za vsak kondenzator z istim nabojem oziroma isto napetostjo; povezava nabitih
kondenzatorjev (`Povezava`) je ohranitev naboja otoka. Energija kondenzatorja je delo pri polnjenju ∫ q/C dq. ε₀ = 8,854·10⁻¹²
(`eps0`); polmer Zemlje 6,37·10⁶ m (podatka v lekciji ni). »≈« in »=« pri zaokroženih vrednostih je dokazan z mejo pol enote
zadnjega zapisanega mesta za natančno vrednost količine (ne za račun z zaokroženimi vmesnimi rezultati).
Ni v Leanu: zakoni sami (izkustvo) in izpeljava simetrije polja (radialnost, zanemarjeni robovi); Gaussov zakon za poljubno ploskev;
robna pogoja za D in E na meji snovi (zveznost D in enak E sta v predpostavkah); definicije enot; delne razelektritve in prebojne trdnosti;
kam gre izgubljena energija (toplota, sevanje); plitvost optimuma (±30 %); obrazec za dvovodni vod; ocena, koliko je 10 pF kabla; nelinearni dielektriki;
uvodna zgodba, besedila nalog (podatki so v predpostavkah izrekov), risbe, uporaba v stroki, seznam »Za izpit« kot navodilo.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.defProp false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false

namespace Evklid.Lekcije.UNI_ULFE_OE1.Kapacitivnost

open Real Filter Topology
/-- Influenčna konstanta, vrednost iz lekcije. -/
noncomputable def eps0 : ℝ := 8.854e-12
/-- Plašč Gaussovega valja s polmerom r in dolžino l. -/
noncomputable def valj (l r : ℝ) : ℝ := 2 * π * r * l
/-- Površina Gaussove krogle s polmerom r. -/
noncomputable def krogla (r : ℝ) : ℝ := 4 * π * r ^ 2
/-- Simetričen kondenzator med r = a in r = b z dielektričnostjo ε. -/
structure Kond (A : ℝ → ℝ) (ε a b Q : ℝ) (D E : ℝ → ℝ) (U C : ℝ) : Prop where
  gauss : ∀ r ∈ Set.Icc a b, D r * A r = Q
  snov : ∀ r ∈ Set.Icc a b, E r = D r / ε
  napetost : U = ∫ r in a..b, E r
  kapac : C = Q / U
/-- Osamljena krogla s polmerom a: druga elektroda je v neskončnosti. -/
structure Osamljena (ε a Q : ℝ) (D E : ℝ → ℝ) (U C : ℝ) : Prop where
  gauss : ∀ r, a ≤ r → D r * krogla r = Q
  snov : ∀ r, a ≤ r → E r = D r / ε
  napetost : Tendsto (fun b => ∫ r in a..b, E r) atTop (𝓝 U)
  kapac : C = Q / U
/-- Zaporedna vezava: isti naboj Q, napetosti se seštejeta. -/
structure Zap (C₁ C₂ Q U₁ U₂ U C : ℝ) : Prop where
  prvi : Q = C₁ * U₁
  drugi : Q = C₂ * U₂
  vsota : U = U₁ + U₂
  skupaj : Q = C * U
/-- Vzporedna vezava: ista napetost U, naboja se seštejeta. -/
structure Vzp (C₁ C₂ U Q₁ Q₂ Q C : ℝ) : Prop where
  prvi : Q₁ = C₁ * U
  drugi : Q₂ = C₂ * U
  vsota : Q = Q₁ + Q₂
  skupaj : Q = C * U
/-- Povezava nabitih kondenzatorjev z nabojema Q₁, Q₂ na ploščah istega otoka: naboj otoka se ohrani, napetost je potem skupna. -/
def Povezava (C₁ C₂ Q₁ Q₂ U : ℝ) : Prop := Q₁ + Q₂ = C₁ * U + C₂ * U
/-- Energija kondenzatorja: delo pri polnjenju do naboja Q. -/
noncomputable def energija (Q C : ℝ) : ℝ := ∫ q in (0 : ℝ)..Q, q / C
/-- Energija polja: integral gostote ½εE² po lupinah s ploščino A(r). -/
noncomputable def energijaPolja (A : ℝ → ℝ) (ε a b : ℝ) (E : ℝ → ℝ) : ℝ := ∫ r in a..b, 1 / 2 * ε * E r ^ 2 * A r

/-! ## Pomožno -/
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem med_del {p d c e : ℝ} (hd : 0 < d) (h1 : (c - e) * d < p) (h2 : p < (c + e) * d) : |p / d - c| < e :=
  med ((lt_div_iff₀ hd).2 h1) ((div_lt_iff₀ hd).2 h2)
/-- pomozno -/
theorem pim : 3.1415 < π ∧ π < 3.1416 := ⟨by have := pi_gt_d6; linarith, by have := pi_lt_d6; linarith⟩
/-- pomozno -/
theorem ln2 : 0.693147 < log 2 ∧ log 2 < 0.693148 := ⟨by have := log_two_gt_d9; linarith, by have := log_two_lt_d9; linarith⟩
/-- pomozno -/
theorem ln3 : 1.098612 < log 3 ∧ log 3 < 1.098613 := ⟨by have := log_three_gt_d9; linarith, by have := log_three_lt_d9; linarith⟩
/-- pomozno -/
theorem ln4 : log 4 = 2 * log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
/-- pomozno -/
theorem ln8 : log 8 = 3 * log 2 := by rw [show (8 : ℝ) = 2 ^ 3 by norm_num, log_pow]; norm_num
/-- pomozno -/
theorem ln83 : log (8 / 3) = 3 * log 2 - log 3 := by rw [log_div (by norm_num) (by norm_num), ln8]
/-- pomozno -/
theorem zmnozek {x y a b c d : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (h1 : a < x) (h2 : x < b) (h3 : c < y) (h4 : y < d) :
    a * c < x * y ∧ x * y < b * d := ⟨mul_lt_mul'' h1 h3 ha hc, mul_lt_mul'' h2 h4 (ha.trans h1.le) (hc.trans h3.le)⟩
/-- pomozno -/
theorem e0p : 0 < eps0 := by unfold eps0; norm_num

section splosno
variable {A D E : ℝ → ℝ} {ε a b Q U C : ℝ}
/-- pomozno -/
theorem kond_DE (h : Kond A ε a b Q D E U C) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) {r : ℝ} (hr : r ∈ Set.Icc a b) : D r = Q / A r ∧ E r = Q / A r / ε := by
  have e : D r = Q / A r := by rw [eq_div_iff (hA r hr)]; exact h.gauss r hr
  exact ⟨e, by rw [h.snov r hr, e]⟩
/-- pomozno -/
theorem kond_U (h : Kond A ε a b Q D E U C) (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) : U = Q * ∫ r in a..b, 1 / (ε * A r) := by
  rw [h.napetost, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun r hr => ?_
  rw [Set.uIcc_of_le hab] at hr
  simp only [(kond_DE h hA hr).2]
  rw [div_div, mul_one_div, mul_comm (A r)]
/-- pomozno -/
theorem kond_je (ε Q : ℝ) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) : Kond A ε a b Q (fun r => Q / A r) (fun r => Q / A r / ε) (∫ r in a..b, Q / A r / ε) (Q / ∫ r in a..b, Q / A r / ε) :=
  ⟨fun r hr => div_mul_cancel₀ _ (hA r hr), fun _ _ => rfl, rfl, rfl⟩
end splosno
/-- pomozno -/
theorem en (Q C : ℝ) : energija Q C = Q ^ 2 / (2 * C) := by
  unfold energija; rw [intervalIntegral.integral_div, integral_id, div_div]; ring
/-- pomozno -/
theorem en_CU {C : ℝ} (hC : C ≠ 0) (U : ℝ) : energija (C * U) C = 1 / 2 * C * U ^ 2 := by rw [en]; field_simp
/-- pomozno -/
theorem lnp {a b : ℝ} (ha : 0 < a) (hab : a < b) : 0 < log (b / a) := log_pos ((one_lt_div ha).2 hab)
/-- pomozno -/
theorem valj_ne {l a b : ℝ} (ha : 0 < a) (hl : 0 < l) : ∀ r ∈ Set.Icc a b, valj l r ≠ 0 := fun r hr => by
  have := ha.trans_le hr.1; have := pi_pos; unfold valj; positivity
/-- pomozno -/
theorem krogla_ne {a b : ℝ} (ha : 0 < a) : ∀ r ∈ Set.Icc a b, krogla r ≠ 0 := fun r hr => by
  have := ha.trans_le hr.1; have := pi_pos; unfold krogla; positivity
/-- Koaksialni kondenzator: polje, napetost, naboj in kapacitivnost.
pomozno -/
theorem koaks {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, D r = Q / (2 * π * r * l) ∧ E r = Q / (2 * π * ε * l * r)) ∧ U = Q / (2 * π * ε * l) * log (b / a) ∧
      Q = 2 * π * ε * l / log (b / a) * U ∧ (Q ≠ 0 → C = 2 * π * ε * l / log (b / a)) := by
  have hp := pi_pos; have hL := lnp ha hab
  have e : ∀ r ∈ Set.Icc a b, D r = Q / (2 * π * r * l) ∧ E r = Q / (2 * π * ε * l * r) := fun r hr => by
    have k := kond_DE h (valj_ne ha hl) hr
    refine ⟨k.1, ?_⟩
    rw [k.2, valj, div_div]; congr 1; ring
  have u : U = Q / (2 * π * ε * l) * log (b / a) := by
    rw [h.napetost, ← integral_one_div_of_pos ha (ha.trans hab), ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun r hr => ?_
    rw [Set.uIcc_of_le hab.le] at hr
    simp only [(e r hr).2]
    rw [div_mul_div_comm, mul_one]
  refine ⟨e, u, by rw [u]; field_simp, fun hQ => ?_⟩
  rw [h.kapac, u]; field_simp
/-- Naboj koaksialnega kondenzatorja tudi pri dolžini 0.
pomozno -/
theorem koaks_Q {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 ≤ l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) : Q = 2 * π * ε * l / log (b / a) * U := by
  rcases hl.eq_or_lt with rfl | hl
  · have := h.gauss a ⟨le_rfl, hab.le⟩
    simp only [valj, mul_zero] at this
    rw [← this]; simp
  · exact (koaks hε hl ha hab h).2.2.1
/-- Koaksialni kondenzator pri napetosti U obstaja (za vsako dolžino).
pomozno -/
theorem koaks_je {ε l a b U : ℝ} (hε : 0 < ε) (ha : 0 < a) (hab : a < b) (hU : U ≠ 0) :
    Kond (valj l) ε a b (2 * π * ε * l / log (b / a) * U) (fun r => ε * (U / log (b / a) * (1 / r))) (fun r => U / log (b / a) * (1 / r)) U
      (2 * π * ε * l / log (b / a)) := by
  have hL := lnp ha hab
  refine ⟨fun r hr => ?_, fun r _ => by field_simp, ?_, by field_simp⟩
  · have := ha.trans_le hr.1; unfold valj; field_simp
  · rw [intervalIntegral.integral_const_mul, integral_one_div_of_pos ha (ha.trans hab)]; field_simp
/-- pomozno -/
theorem int_kv {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) (c : ℝ) : ∫ r in a..b, c / r ^ 2 = c * (1 / a - 1 / b) := by
  have hr : ∀ r ∈ Set.uIcc a b, r ≠ 0 := fun r hr => by rw [Set.uIcc_of_le hab] at hr; exact (ha.trans_le hr.1).ne'
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun r => -(c * r⁻¹)) (f' := fun r => c / r ^ 2)
    (fun r h => (((hasDerivAt_inv (hr r h)).const_mul c).neg.congr_deriv (by ring)))
    (ContinuousOn.intervalIntegrable (fun r h => (continuousAt_const.div (continuousAt_id.pow 2) (pow_ne_zero 2 (hr r h))).continuousWithinAt))]
  ring
/-- Krogelni kondenzator.
pomozno -/
theorem krogelni {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (ha : 0 < a) (hab : a < b) (h : Kond krogla ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, E r = Q / (4 * π * ε * r ^ 2)) ∧ U = Q / (4 * π * ε) * (1 / a - 1 / b) ∧ (Q ≠ 0 → C = 4 * π * ε * a * b / (b - a)) := by
  have hp := pi_pos; have hb := ha.trans hab; have hs : 0 < b - a := sub_pos.2 hab
  have e : ∀ r ∈ Set.Icc a b, E r = Q / (4 * π * ε * r ^ 2) := fun r hr => by
    rw [(kond_DE h (krogla_ne ha) hr).2, krogla, div_div]; congr 1; ring
  have u : U = Q / (4 * π * ε) * (1 / a - 1 / b) := by
    rw [h.napetost, ← int_kv ha hab.le]
    refine intervalIntegral.integral_congr fun r hr => ?_
    rw [Set.uIcc_of_le hab.le] at hr
    simp only [e r hr]; rw [div_div]
  refine ⟨e, u, fun hQ => ?_⟩
  rw [h.kapac, u, show 1 / a - 1 / b = (b - a) / (a * b) by field_simp]; field_simp
/-- Ploščati kondenzator s ploščino S in razmikom d.
pomozno -/
theorem plosca {ε S d Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (h : Kond (fun _ => S) ε 0 d Q D E U C) :
    (∀ x ∈ Set.Icc 0 d, D x = Q / S ∧ E x = Q / (ε * S) ∧ E x = U / d) ∧ U = Q * d / (ε * S) ∧ (Q ≠ 0 → C = ε * S / d) := by
  have u : U = Q * d / (ε * S) := by
    rw [kond_U h hd.le fun _ _ => hS.ne', intervalIntegral.integral_const]; simp only [smul_eq_mul, sub_zero]; ring
  refine ⟨fun x hx => ?_, u, fun hQ => ?_⟩
  · have k := kond_DE h (fun _ _ => hS.ne') hx
    have e : E x = Q / (ε * S) := by rw [k.2, div_div, mul_comm S]
    exact ⟨k.1, e, by rw [e, u]; field_simp⟩
  · rw [h.kapac, u]; field_simp
/-- pomozno -/
theorem plosca_je {ε S d : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) {U : ℝ} (hU : U ≠ 0) :
    Kond (fun _ => S) ε 0 d (ε * S / d * U) (fun _ => ε * (U / d)) (fun _ => U / d) U (ε * S / d) := by
  refine ⟨fun r _ => by field_simp, fun r _ => by field_simp, ?_, by field_simp⟩
  rw [intervalIntegral.integral_const]; simp only [smul_eq_mul, sub_zero]; field_simp
/-- pomozno -/
theorem zap {C₁ C₂ Q U₁ U₂ U C : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (hU : U ≠ 0) (h : Zap C₁ C₂ Q U₁ U₂ U C) :
    1 / C = 1 / C₁ + 1 / C₂ ∧ C = C₁ * C₂ / (C₁ + C₂) ∧ U₁ = U * (C₂ / (C₁ + C₂)) ∧ U₂ = U * (C₁ / (C₁ + C₂)) ∧ Q = C * U := by
  obtain ⟨a, b, c, d⟩ := h
  have e1 : U₁ = U * (C₂ / (C₁ + C₂)) := by field_simp; rw [c]; linarith
  have e2 : U₂ = U * (C₁ / (C₁ + C₂)) := by field_simp; rw [c]; linarith
  have e : C = C₁ * C₂ / (C₁ + C₂) := mul_right_cancel₀ hU (by rw [← d, a, e1]; ring)
  exact ⟨by rw [e]; field_simp; ring, e, e1, e2, d⟩
/-- pomozno -/
theorem zap_je {C₁ C₂ : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (U : ℝ) : Zap C₁ C₂ (C₁ * C₂ / (C₁ + C₂) * U) (U * (C₂ / (C₁ + C₂))) (U * (C₁ / (C₁ + C₂))) U (C₁ * C₂ / (C₁ + C₂)) :=
  ⟨by ring, by ring, by field_simp; ring, rfl⟩
/-- pomozno -/
theorem vzp {C₁ C₂ Q₁ Q₂ U Q C : ℝ} (hU : U ≠ 0) (h : Vzp C₁ C₂ U Q₁ Q₂ Q C) : C = C₁ + C₂ :=
  mul_right_cancel₀ hU (by rw [← h.skupaj, h.vsota, h.prvi, h.drugi]; ring)
/-- pomozno -/
theorem vzp_je (C₁ C₂ U : ℝ) : Vzp C₁ C₂ U (C₁ * U) (C₂ * U) (C₁ * U + C₂ * U) (C₁ + C₂) := ⟨rfl, rfl, rfl, by ring⟩
/-- pomozno -/
theorem povezi {C₁ C₂ Q₁ Q₂ U : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) : Povezava C₁ C₂ Q₁ Q₂ U ↔ U = (Q₁ + Q₂) / (C₁ + C₂) := by
  rw [Povezava, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith

/-! ## Kapacitivnost in recept -/
/-- Kondenzator dane oblike in snovi (ploščina A Gaussovih ploskev zvezna in pozitivna) ima natanko eno število C, ki je Q/U pri vsakem naboju Q ≠ 0.
trditev: UNI-ULFE-OE1/kapacitivnost#definicija
besedilo: »$$C = \frac{Q}{U}.$$« -/
theorem definicija {A : ℝ → ℝ} {ε a b : ℝ} (hε : 0 < ε) (hab : a < b) (hA : ∀ r ∈ Set.Icc a b, 0 < A r) (hc : ContinuousOn A (Set.Icc a b)) :
    ∃ C : ℝ, 0 < C ∧ (∀ Q D E U C', Q ≠ 0 → Kond A ε a b Q D E U C' → U ≠ 0 ∧ C = Q / U) ∧
      ∀ K : ℝ, (∀ Q D E U C', Q ≠ 0 → Kond A ε a b Q D E U C' → K = Q / U) → K = C := by
  have hA' : ∀ r ∈ Set.Icc a b, A r ≠ 0 := fun r hr => (hA r hr).ne'
  have hJ : 0 < ∫ r in a..b, 1 / (ε * A r) := by
    refine intervalIntegral.intervalIntegral_pos_of_pos_on (ContinuousOn.intervalIntegrable ?_) (fun r hr => ?_) hab
    · rw [Set.uIcc_of_le hab.le]
      exact continuousOn_const.div (continuousOn_const.mul hc) fun r hr => mul_ne_zero hε.ne' (hA' r hr)
    · have := hA r ⟨hr.1.le, hr.2.le⟩; positivity
  have key : ∀ Q D E U C', Q ≠ 0 → Kond A ε a b Q D E U C' → U ≠ 0 ∧ 1 / (∫ r in a..b, 1 / (ε * A r)) = Q / U := fun Q D E U C' hQ h => by
    rw [kond_U h hab.le hA']; exact ⟨mul_ne_zero hQ hJ.ne', by field_simp⟩
  refine ⟨_, one_div_pos.2 hJ, key, fun K hK => ?_⟩
  rw [hK 1 _ _ _ _ one_ne_zero (kond_je ε 1 hA'), (key 1 _ _ _ _ one_ne_zero (kond_je ε 1 hA')).2]
example := definicija (A := fun r => r) (ε := 1) (a := 1) (b := 2) one_pos (by norm_num) (fun r hr => one_pos.trans_le hr.1) continuousOn_id
/-- Naboj Q′ namesto Q: polje in napetost se spremenita v istem razmerju Q′/Q, C ostane.
trditev: UNI-ULFE-OE1/kapacitivnost#sorazmernost
besedilo: »V linearnem dielektriku sta polje in napetost sorazmerna z nabojem, zato je $C$ odvisna le od oblike, lege in snovi, ne od $Q$ ali $U$.« -/
theorem sorazmernost {A : ℝ → ℝ} {ε a b Q Q' U U' C C' : ℝ} {D D' E E' : ℝ → ℝ} (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) (hQ : Q ≠ 0) (hQ' : Q' ≠ 0)
    (h : Kond A ε a b Q D E U C) (h' : Kond A ε a b Q' D' E' U' C') :
    (∀ r ∈ Set.Icc a b, E' r = Q' / Q * E r) ∧ U' = Q' / Q * U ∧ C' = C := by
  have u : U' = Q' / Q * U := by rw [kond_U h hab hA, kond_U h' hab hA]; field_simp
  refine ⟨fun r hr => by rw [(kond_DE h hA hr).2, (kond_DE h' hA hr).2]; field_simp, u, ?_⟩
  rw [h.kapac, h'.kapac, u]
  conv_lhs => rw [show Q' = Q' / Q * Q by field_simp]
  rw [show Q' / Q * Q / Q = Q' / Q by field_simp, mul_div_mul_left _ _ (div_ne_zero hQ' hQ)]
example := sorazmernost (A := fun _ => 2) (Q := 3) (Q' := 5) zero_le_one (fun _ _ => two_ne_zero) (by norm_num) (by norm_num)
  (kond_je (a := 0) (b := 1) 4 3 fun _ _ => two_ne_zero) (kond_je 4 5 fun _ _ => two_ne_zero)
/-- Korak 3: če ima polje potencial φ (E = −dφ/dr), je integral polja od a do b razlika potencialov prevodnikov.
trditev: UNI-ULFE-OE1/kapacitivnost#napetost
besedilo: »Napetost: $U = \int_a^b E\,\mathrm{d}r$ od enega prevodnika do drugega.« -/
theorem napetost {φ E : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hφ : ∀ r ∈ Set.Icc a b, HasDerivAt φ (-E r) r) (hE : ContinuousOn E (Set.Icc a b)) : φ a - φ b = ∫ r in a..b, E r := by
  rw [← Set.uIcc_of_le hab] at hφ hE
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt hφ hE.neg.intervalIntegrable
  rw [intervalIntegral.integral_neg] at this; linarith
example := napetost (φ := fun r => -r) (E := fun _ => 1) zero_le_one (fun r _ => hasDerivAt_neg r) continuousOn_const
/-- Korak 4: naboj se pokrajša, C je izražena samo z obliko A in snovjo ε.
trditev: UNI-ULFE-OE1/kapacitivnost#pokrajsa-q
besedilo: »$C = Q/U$; $Q$ se mora pokrajšati.« -/
theorem pokrajsa {A : ℝ → ℝ} {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) (hQ : Q ≠ 0)
    (h : Kond A ε a b Q D E U C) : C = Q / U ∧ C = 1 / ∫ r in a..b, 1 / (ε * A r) := by
  refine ⟨h.kapac, ?_⟩
  rw [h.kapac, kond_U h hab hA]
  conv_lhs => rw [← mul_one Q]
  rw [mul_one, show Q / (Q * ∫ r in a..b, 1 / (ε * A r)) = Q * 1 / (Q * ∫ r in a..b, 1 / (ε * A r)) by rw [mul_one], mul_div_mul_left _ _ hQ]
example := pokrajsa (A := fun _ => 2) (Q := 3) zero_le_one (fun _ _ => two_ne_zero) (by norm_num) (kond_je (a := 0) (b := 1) 4 3 fun _ _ => two_ne_zero)
/-- pomozno -/
theorem pl1 : Kond (fun _ => (2 : ℝ)) 3 0 4 (3 * 2 / 4 * 5) (fun _ => 3 * (5 / 4)) (fun _ => 5 / 4) 5 (3 * 2 / 4) :=
  plosca_je (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Preizkus recepta: ploščati kondenzator.
trditev: UNI-ULFE-OE1/kapacitivnost#ploscati
besedilo: »za ploščati kondenzator dobiš $D = Q/S$, $U = Qd/(\varepsilon S)$ in $C = \varepsilon S/d$« -/
theorem ploscati {ε S d Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hQ : Q ≠ 0) (h : Kond (fun _ => S) ε 0 d Q D E U C) :
    (∀ x ∈ Set.Icc 0 d, D x = Q / S) ∧ U = Q * d / (ε * S) ∧ C = ε * S / d :=
  have k := plosca hε hS hd h
  ⟨fun x hx => (k.1 x hx).1, k.2.1, k.2.2 hQ⟩
example := ploscati (by norm_num) (by norm_num) (by norm_num) (by norm_num) pl1

/-! ## Koaksialni in krogelni kondenzator -/
/-- pomozno -/
theorem kx1 : Kond (valj 3) 2 1 2 (2 * π * 2 * 3 / log (2 / 1) * 5) (fun r => 2 * (5 / log (2 / 1) * (1 / r))) (fun r => 5 / log (2 / 1) * (1 / r)) 5
    (2 * π * 2 * 3 / log (2 / 1)) := koaks_je two_pos one_pos one_lt_two (by norm_num)
/-- pomozno -/
theorem kx1Q : 2 * π * 2 * 3 / log (2 / 1) * 5 ≠ 0 := by have := lnp one_pos one_lt_two; have := pi_pos; positivity
/-- Polje koaksialnega kondenzatorja iz Gaussovega zakona.
trditev: UNI-ULFE-OE1/kapacitivnost#koaksialno-polje
besedilo: »$$E = \frac{Q}{2\pi\varepsilon l r}, \qquad a < r < b.$$« -/
theorem koaks_polje {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) :
    ∀ r, a < r → r < b → E r = Q / (2 * π * ε * l * r) := fun r h1 h2 => ((koaks hε hl ha hab h).1 r ⟨h1.le, h2.le⟩).2
example := koaks_polje two_pos (by norm_num) one_pos one_lt_two kx1 1.5 (by norm_num) (by norm_num)
/-- Izpeljava napetosti.
trditev: UNI-ULFE-OE1/kapacitivnost#koaksialna-napetost
besedilo: »$U = \int_a^b \frac{Q}{2\pi\varepsilon l r}\,\mathrm{d}r = \frac{Q}{2\pi\varepsilon l}\ln\frac{b}{a}$« -/
theorem koaks_napetost {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) :
    U = ∫ r in a..b, Q / (2 * π * ε * l * r) ∧ ∫ r in a..b, Q / (2 * π * ε * l * r) = Q / (2 * π * ε * l) * log (b / a) := by
  have k := koaks hε hl ha hab h
  have e : U = ∫ r in a..b, Q / (2 * π * ε * l * r) := by
    rw [h.napetost]
    refine intervalIntegral.integral_congr fun r hr => ?_
    rw [Set.uIcc_of_le hab.le] at hr; exact (k.1 r hr).2
  exact ⟨e, by rw [← e, k.2.1]⟩
example := koaks_napetost two_pos (by norm_num) one_pos one_lt_two kx1
/-- Kapacitivnost koaksialnega kondenzatorja.
trditev: UNI-ULFE-OE1/kapacitivnost#koaksialna-kapacitivnost
besedilo: »$$C = \frac{2\pi\varepsilon l}{\ln(b/a)}.$$« -/
theorem koaks_C {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond (valj l) ε a b Q D E U C) :
    C = 2 * π * ε * l / log (b / a) := (koaks hε hl ha hab h).2.2.2 hQ
example := koaks_C two_pos (by norm_num) one_pos one_lt_two kx1Q kx1
/-- pomozno -/
theorem koaks_max {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, E r = E a * (a / r)) ∧ E a = U / (a * log (b / a)) := by
  have k := koaks hε hl ha hab h; have := pi_pos; have hL := lnp ha hab
  refine ⟨fun r hr => ?_, ?_⟩
  · have := ha.trans_le hr.1
    rw [(k.1 r hr).2, (k.1 a ⟨le_rfl, hab.le⟩).2]; field_simp
  · rw [(k.1 a ⟨le_rfl, hab.le⟩).2, k.2.1]; field_simp
/-- Polje ni enakomerno: pri Q > 0 je ob notranjem vodniku strogo največje, E(a) = U/(a ln(b/a)).
trditev: UNI-ULFE-OE1/kapacitivnost#najvecje-polje
besedilo: »polje ni enakomerno. Največje je ob notranjem vodniku, $E_{\max} = E(a) = \frac{U}{a\ln(b/a)}$« -/
theorem najvecje {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : 0 < Q) (h : Kond (valj l) ε a b Q D E U C) :
    (∀ r, a < r → r ≤ b → E r < E a) ∧ E a = U / (a * log (b / a)) := by
  refine ⟨fun r h1 h2 => ?_, (koaks_max hε hl ha hab h).2⟩
  have k := (koaks hε hl ha hab h).1; have := pi_pos
  rw [(k r ⟨h1.le, h2⟩).2, (k a ⟨le_rfl, hab.le⟩).2]
  exact div_lt_div_of_pos_left hQ (by positivity) (mul_lt_mul_of_pos_left h1 (by positivity))
example := najvecje two_pos (by norm_num) one_pos one_lt_two (lt_of_le_of_ne (by have := lnp one_pos one_lt_two; have := pi_pos; positivity) kx1Q.symm) kx1
/-- pomozno -/
def kr1 := kond_je (A := krogla) (a := 1) (b := 2) 3 4 (krogla_ne one_pos)
/-- Krogelni kondenzator: polje in napetost.
trditev: UNI-ULFE-OE1/kapacitivnost#krogelni-polje
besedilo: »$E = \frac{Q}{4\pi\varepsilon r^2}$ in $U = \frac{Q}{4\pi\varepsilon}\left(\frac{1}{a} - \frac{1}{b}\right)$, zato« -/
theorem krogelni_polje {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (ha : 0 < a) (hab : a < b) (h : Kond krogla ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, E r = Q / (4 * π * ε * r ^ 2)) ∧ U = Q / (4 * π * ε) * (1 / a - 1 / b) :=
  have k := krogelni hε ha hab h
  ⟨k.1, k.2.1⟩
example := krogelni_polje (by norm_num) one_pos one_lt_two kr1
/-- Kapacitivnost krogelnega kondenzatorja.
trditev: UNI-ULFE-OE1/kapacitivnost#krogelni-kapacitivnost
besedilo: »$$C = \frac{4\pi\varepsilon ab}{b - a}.$$« -/
theorem krogelni_C {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond krogla ε a b Q D E U C) :
    C = 4 * π * ε * a * b / (b - a) := (krogelni hε ha hab h).2.2 hQ
example := krogelni_C (by norm_num) one_pos one_lt_two (by norm_num) kr1
/-- pomozno -/
theorem lim_b (a : ℝ) : Tendsto (fun b : ℝ => 1 / a - 1 / b) atTop (𝓝 (1 / a)) := by
  simpa using (tendsto_const_nhds (x := 1 / a)).sub (tendsto_inv_atTop_zero (𝕜 := ℝ))
/-- Osamljena krogla.
pomozno -/
theorem osamljena {ε a Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (ha : 0 < a) (h : Osamljena ε a Q D E U C) :
    (∀ r, a ≤ r → E r = Q / (4 * π * ε * r ^ 2)) ∧ U = Q / (4 * π * ε * a) ∧ (Q ≠ 0 → C = 4 * π * ε * a) := by
  have hp := pi_pos
  have e : ∀ r, a ≤ r → E r = Q / (4 * π * ε * r ^ 2) := fun r hr => by
    have := ha.trans_le hr
    rw [h.snov r hr, ← h.gauss r hr, krogla]; field_simp
  have u : U = Q / (4 * π * ε * a) := by
    refine tendsto_nhds_unique h.napetost ?_
    have := (lim_b a).const_mul (Q / (4 * π * ε))
    rw [show Q / (4 * π * ε) * (1 / a) = Q / (4 * π * ε * a) by field_simp] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop a] with b hb
    rw [← int_kv ha hb]
    refine (intervalIntegral.integral_congr fun r hr => ?_).symm
    rw [Set.uIcc_of_le hb] at hr
    simp only [e r hr.1]; rw [div_div]
  exact ⟨e, u, fun hQ => by rw [h.kapac, u]; field_simp⟩
/-- pomozno -/
theorem osamljena_je {ε a : ℝ} (hε : 0 < ε) (ha : 0 < a) {Q : ℝ} (hQ : Q ≠ 0) : Osamljena ε a Q (fun r => Q / krogla r) (fun r => Q / krogla r / ε)
    (Q / (4 * π * ε * a)) (4 * π * ε * a) := by
  have hp := pi_pos
  refine ⟨fun r hr => div_mul_cancel₀ _ (krogla_ne ha r ⟨hr, le_rfl⟩), fun _ _ => rfl, ?_, by field_simp⟩
  have := (lim_b a).const_mul (Q / (4 * π * ε))
  rw [show Q / (4 * π * ε) * (1 / a) = Q / (4 * π * ε * a) by field_simp] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop a] with b hb
  rw [← int_kv ha hb]
  refine intervalIntegral.integral_congr fun r _ => ?_
  simp only [krogla]; rw [div_div, div_div]; congr 1; ring
/-- C krogelnega kondenzatorja ima pri b → ∞ limito 4πεa; za kroglo s polmerom Zemlje v praznem prostoru je to 0,7 mF.
trditev: UNI-ULFE-OE1/kapacitivnost#osamljena-krogla
besedilo: »Za $b \to \infty$ dobimo **osamljeno kroglo**, $C = 4\pi\varepsilon a$; Zemlja ima le okoli $0{,}7\,\mathrm{mF}$.« -/
theorem osamljena_krogla (ε a : ℝ) : Tendsto (fun b => 4 * π * ε * a * b / (b - a)) atTop (𝓝 (4 * π * ε * a)) ∧
    |4 * π * eps0 * 6.37e6 - 0.7e-3| < 0.05e-3 := by
  constructor
  · have h : Tendsto (fun b : ℝ => 4 * π * ε * a * (1 + a * (b - a)⁻¹)) atTop (𝓝 (4 * π * ε * a * (1 + a * 0))) :=
      ((((tendsto_inv_atTop_zero (𝕜 := ℝ)).comp (tendsto_atTop_add_const_right _ (-a) tendsto_id)).const_mul a).const_add 1).const_mul _
    rw [mul_zero, add_zero, mul_one] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop a] with b hb
    have : b - a ≠ 0 := (sub_pos.2 hb).ne'
    field_simp; ring
  · obtain ⟨p, q⟩ := pim
    unfold eps0; apply med <;> norm_num at p q ⊢ <;> linarith
/-- Majhen razmik d ≪ a: razmerje med C krogelnega in ploščatega kondenzatorja (S = 4πa²) je 1 + d/a in gre proti 1.
trditev: UNI-ULFE-OE1/kapacitivnost#krogelni-ploscati
besedilo: »Približno $4\pi\varepsilon a^2/d = \varepsilon S/d$« -/
theorem krogelni_ploscati {ε a : ℝ} (hε : 0 < ε) (ha : 0 < a) : (∀ d, 0 < d → 4 * π * ε * a ^ 2 / d = ε * krogla a / d ∧
    4 * π * ε * a * (a + d) / ((a + d) - a) / (4 * π * ε * a ^ 2 / d) = 1 + d / a) ∧ Tendsto (fun d => 1 + d / a) (𝓝[>] 0) (𝓝 1) := by
  have hp := pi_pos
  refine ⟨fun d hd => ⟨by unfold krogla; ring, by rw [add_sub_cancel_left]; field_simp⟩, ?_⟩
  have : Continuous fun d : ℝ => 1 + d / a := by fun_prop
  simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
example := (krogelni_ploscati (ε := 1) (a := 2) one_pos two_pos).1 0.1 (by norm_num)

/-! ## Plasti dielektrika -/
/-- Plasti ena za drugo: isti D, napetosti se seštejeta, zato zaporedna vezava.
trditev: UNI-ULFE-OE1/kapacitivnost#plasti-zaporedno
besedilo: »**plasti pravokotno na polje** (ena za drugo med elektrodama): $D$ je v obeh enak, napetosti se seštejejo, zato sta plasti **zaporedno** vezana kondenzatorja;« -/
theorem plasti_zap {A : ℝ → ℝ} {ε₁ ε₂ a c b Q U₁ U₂ C₁ C₂ C : ℝ} {D₁ D₂ E₁ E₂ : ℝ → ℝ} (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) (hac : a ≤ c) (hcb : c ≤ b)
    (h1 : Kond A ε₁ a c Q D₁ E₁ U₁ C₁) (h2 : Kond A ε₂ c b Q D₂ E₂ U₂ C₂) (hC : C = Q / (U₁ + U₂)) :
    D₁ c = D₂ c ∧ (∀ r ∈ Set.Icc a c, D₁ r = Q / A r) ∧ (∀ r ∈ Set.Icc c b, D₂ r = Q / A r) ∧ 1 / C = 1 / C₁ + 1 / C₂ := by
  have a1 := fun r (hr : r ∈ Set.Icc a c) => (kond_DE h1 (fun r hr => hA r ⟨hr.1, hr.2.trans hcb⟩) hr).1
  have a2 := fun r (hr : r ∈ Set.Icc c b) => (kond_DE h2 (fun r hr => hA r ⟨hac.trans hr.1, hr.2⟩) hr).1
  refine ⟨by rw [a1 c ⟨hac, le_rfl⟩, a2 c ⟨le_rfl, hcb⟩], a1, a2, ?_⟩
  rw [hC, h1.kapac, h2.kapac, one_div_div, one_div_div, one_div_div, add_div]
example := plasti_zap (A := fun _ => 2) (a := 0) (c := 1) (b := 3) (Q := 5) (fun _ _ => two_ne_zero) zero_le_one (by norm_num)
  (kond_je 4 5 fun _ _ => two_ne_zero) (kond_je 3 5 fun _ _ => two_ne_zero) rfl
/-- Plasti druga ob drugi med ploščama z razmikom d in napetostjo U: E je v obeh enak, naboja se seštejeta, C = C₁ + C₂.
trditev: UNI-ULFE-OE1/kapacitivnost#plasti-vzporedno
besedilo: »**plasti vzporedno s poljem** (druga ob drugi): $E$ je v obeh enak, naboji se seštejejo, zato je to **vzporedna** vezava.« -/
theorem plasti_vzp {ε₁ ε₂ S₁ S₂ d Q₁ Q₂ U C₁ C₂ C : ℝ} {D₁ D₂ E₁ E₂ : ℝ → ℝ} (e1 : 0 < ε₁) (e2 : 0 < ε₂) (s1 : 0 < S₁) (s2 : 0 < S₂) (hd : 0 < d)
    (h1 : Kond (fun _ => S₁) ε₁ 0 d Q₁ D₁ E₁ U C₁) (h2 : Kond (fun _ => S₂) ε₂ 0 d Q₂ D₂ E₂ U C₂) (hC : C = (Q₁ + Q₂) / U) :
    (∀ x ∈ Set.Icc 0 d, E₁ x = U / d ∧ E₂ x = U / d) ∧ C = C₁ + C₂ :=
  ⟨fun x hx => ⟨((plosca e1 s1 hd h1).1 x hx).2.2, ((plosca e2 s2 hd h2).1 x hx).2.2⟩, by rw [hC, h1.kapac, h2.kapac, add_div]⟩
example := plasti_vzp (S₂ := 7) (ε₂ := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) pl1
  (plosca_je (by norm_num) (by norm_num) (by norm_num) (by norm_num)) rfl
/-- Isti D v obeh snoveh (E = D/ε) da ε₁E₁ = ε₂E₂.
trditev: UNI-ULFE-OE1/kapacitivnost#enak-d
besedilo: »Pri plasteh ena za drugo je $\varepsilon_1 E_1 = \varepsilon_2 E_2$, torej« -/
theorem enak_D {ε₀ ε₁ ε₂ D E₁ E₂ : ℝ} (h0 : 0 < ε₀) (h1 : 0 < ε₁) (h2 : 0 < ε₂) (a : E₁ = D / (ε₁ * ε₀)) (b : E₂ = D / (ε₂ * ε₀)) :
    ε₁ * ε₀ * E₁ = ε₂ * ε₀ * E₂ := by rw [a, b]; field_simp
example := enak_D (ε₀ := 1) (ε₁ := 4) (ε₂ := 2) (D := 8) (E₁ := 2) (E₂ := 4) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razmerje polj je obratno razmerju dielektričnosti.
trditev: UNI-ULFE-OE1/kapacitivnost#razmerje-polj
besedilo: »$$\frac{E_1}{E_2} = \frac{\varepsilon_{r2}}{\varepsilon_{r1}}.$$« -/
theorem razmerje_polj {ε₀ ε₁ ε₂ D E₁ E₂ : ℝ} (h0 : 0 < ε₀) (h1 : 0 < ε₁) (h2 : 0 < ε₂) (hD : D ≠ 0) (a : E₁ = D / (ε₁ * ε₀)) (b : E₂ = D / (ε₂ * ε₀)) : E₂ ≠ 0 ∧ E₁ / E₂ = ε₂ / ε₁ :=
  ⟨by rw [b]; positivity, by rw [a, b]; field_simp⟩
example := razmerje_polj (ε₀ := 1) (ε₁ := 4) (ε₂ := 2) (D := 8) (E₁ := 2) (E₂ := 4) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Polje je večje natanko v snovi z manjšo dielektričnostjo (D > 0).
trditev: UNI-ULFE-OE1/kapacitivnost#vecje-polje
besedilo: »Polje je večje v snovi z manjšo dielektričnostjo.« -/
theorem vecje_polje {ε₀ ε₁ ε₂ D E₁ E₂ : ℝ} (h0 : 0 < ε₀) (h1 : 0 < ε₁) (h2 : 0 < ε₂) (hD : 0 < D) (a : E₁ = D / (ε₁ * ε₀)) (b : E₂ = D / (ε₂ * ε₀)) : E₁ > E₂ ↔ ε₁ < ε₂ := by
  rw [a, b, gt_iff_lt, div_lt_div_iff_of_pos_left hD (by positivity) (by positivity)]
  exact mul_lt_mul_iff_left₀ h0
example := vecje_polje (ε₀ := 1) (ε₁ := 4) (ε₂ := 2) (D := 8) (E₁ := 2) (E₂ := 4) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Zračni mehurček (ε_r = 1) v izolaciji z ε_r = 4 pri istem D.
trditev: UNI-ULFE-OE1/kapacitivnost#mehurcek
besedilo: »Večje, približno štirikrat: $D$ je zvezen, $\varepsilon_r$ zraka je $1$« -/
theorem mehurcek {ε₀ D Ei Ez : ℝ} (h0 : 0 < ε₀) (hD : 0 < D) (a : Ei = D / (4 * ε₀)) (b : Ez = D / (1 * ε₀)) : Ez = 4 * Ei ∧ Ez > Ei := by
  have e : Ez = 4 * Ei := by rw [a, b]; field_simp
  have : 0 < Ei := by rw [a]; positivity
  exact ⟨e, by linarith⟩
example := mehurcek (ε₀ := 1) (D := 4) (Ei := 1) (Ez := 4) one_pos (by norm_num) (by norm_num) (by norm_num)

/-! ## Vezave in energija -/
/-- Vzporedna in zaporedna vezava z dokazom.
trditev: UNI-ULFE-OE1/kapacitivnost#vezavi
besedilo: »Vzporedno $C = C_1 + C_2$, zaporedno $\frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2}$. Dokaz: vzporedna kondenzatorja imata isto napetost, naboja se seštejeta, $Q = C_1U + C_2U$; zaporedna nosita isti naboj (srednji otok je nevtralen), napetosti se seštejeta, $U = Q/C_1 + Q/C_2$« -/
theorem vezavi {C₁ C₂ Q U₁ U₂ U C V Q₁ Q₂ Q' C' : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (hU : U ≠ 0) (hV : V ≠ 0) (hv : Vzp C₁ C₂ V Q₁ Q₂ Q' C')
    (hz : Zap C₁ C₂ Q U₁ U₂ U C) : (C' = C₁ + C₂ ∧ Q' = C₁ * V + C₂ * V) ∧ (1 / C = 1 / C₁ + 1 / C₂ ∧ U = Q / C₁ + Q / C₂) := by
  refine ⟨⟨vzp hV hv, by rw [hv.vsota, hv.prvi, hv.drugi]⟩, (zap h1 h2 hU hz).1, ?_⟩
  rw [hz.vsota]; nth_rewrite 1 [hz.prvi]; rw [hz.drugi]; field_simp
example := vezavi (C₁ := 2) (C₂ := 3) (V := 5) (U := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (vzp_je 2 3 5) (zap_je (by norm_num) (by norm_num) 10)
/-- Kapacitivni delilnik.
trditev: UNI-ULFE-OE1/kapacitivnost#delilnik
besedilo: »$$U_1 = U\frac{C_2}{C_1 + C_2}.$$« -/
theorem delilnik {C₁ C₂ Q U₁ U₂ U C : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (hU : U ≠ 0) (h : Zap C₁ C₂ Q U₁ U₂ U C) : U₁ = U * (C₂ / (C₁ + C₂)) :=
  (zap h1 h2 hU h).2.2.1
example := delilnik (C₁ := 2) (C₂ := 3) (U := 10) (by norm_num) (by norm_num) (by norm_num) (zap_je (by norm_num) (by norm_num) 10)
/-- Večja napetost je na manjši kapacitivnosti.
trditev: UNI-ULFE-OE1/kapacitivnost#vecja-napetost
besedilo: »Večja napetost je na *manjši* kapacitivnosti.« -/
theorem vecja_napetost {C₁ C₂ Q U₁ U₂ U C : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (hU : 0 < U) (h : Zap C₁ C₂ Q U₁ U₂ U C) : U₁ > U₂ ↔ C₁ < C₂ := by
  have k := zap h1 h2 hU.ne' h
  rw [k.2.2.1, k.2.2.2.1, gt_iff_lt, mul_lt_mul_iff_right₀ hU, div_lt_div_iff_of_pos_right (by positivity)]
example := vecja_napetost (C₁ := 2) (C₂ := 3) (U := 10) (by norm_num) (by norm_num) (by norm_num) (zap_je (by norm_num) (by norm_num) 10)
/-- Povezava nabitih kondenzatorjev: ohrani se naboj otoka; pri nasprotni polariteti je na otoku C₁U₁ − C₂U₂.
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-nabitih
besedilo: »Pri vzporedni povezavi z enako polariteto je končna napetost $U = \frac{C_1U_1 + C_2U_2}{C_1 + C_2}$, z nasprotno polariteto pa se naboja odštejeta.« -/
theorem povezava_nabitih {C₁ C₂ : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (U₁ U₂ U : ℝ) : (Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U ↔ U = (C₁ * U₁ + C₂ * U₂) / (C₁ + C₂)) ∧
      (Povezava C₁ C₂ (C₁ * U₁) (-(C₂ * U₂)) U ↔ U = (C₁ * U₁ - C₂ * U₂) / (C₁ + C₂)) := ⟨povezi h1 h2, by rw [povezi h1 h2, sub_eq_add_neg]⟩
example := povezava_nabitih (C₁ := 2) (C₂ := 3) (by norm_num) (by norm_num) 1 2 3
/-- Preizkus: enaka kondenzatorja, drugi prazen.
trditev: UNI-ULFE-OE1/kapacitivnost#enaka-kondenzatorja
besedilo: »*Preizkus:* $C_1 = C_2$, prvi na $U_0$, drugi prazen. Končna napetost? ($U_0/2$.)« -/
theorem enaka {C U₀ U : ℝ} (hC : 0 < C) : Povezava C C (C * U₀) (C * 0) U ↔ U = U₀ / 2 := by
  rw [povezi hC hC, show (C * U₀ + C * 0) / (C + C) = U₀ / 2 by field_simp; ring]
example := enaka (C := 2) (U₀ := 3) (U := 4) two_pos
/-- Energija kondenzatorja = delo pri polnjenju do naboja Q = CU.
trditev: UNI-ULFE-OE1/kapacitivnost#energija
besedilo: »Energija kondenzatorja je $W = \frac{1}{2}CU^2 = \frac{Q^2}{2C}$.« -/
theorem energija_C {C Q U : ℝ} (hC : C ≠ 0) (hQ : Q = C * U) : energija Q C = 1 / 2 * C * U ^ 2 ∧ 1 / 2 * C * U ^ 2 = Q ^ 2 / (2 * C) := by
  have := en_CU hC U; rw [← hQ] at this; exact ⟨this, by rw [← this, en]⟩
example := energija_C (C := 2) (Q := 6) (U := 3) (by norm_num) (by norm_num)
/-- Gostota energije iz ploščatega kondenzatorja: energija na prostornino Sd je ½ED = ½εE².
trditev: UNI-ULFE-OE1/kapacitivnost#gostota-energije
besedilo: »$$w = \frac{1}{2}ED = \frac{1}{2}\varepsilon E^2.$$« -/
theorem gostota {ε S d Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hQ : Q ≠ 0) (h : Kond (fun _ => S) ε 0 d Q D E U C)
    {x : ℝ} (hx : x ∈ Set.Icc 0 d) : energija Q C / (S * d) = 1 / 2 * E x * D x ∧ 1 / 2 * E x * D x = 1 / 2 * ε * E x ^ 2 := by
  have k := plosca hε hS hd h
  rw [en, k.2.2 hQ, (k.1 x hx).1, (k.1 x hx).2.1]
  constructor <;> field_simp
example := gostota (by norm_num) (by norm_num) (by norm_num) (by norm_num) pl1 (x := 1) (by constructor <;> norm_num)
/-- Za vsako obliko A: integral gostote ½εE² po lupinah je Q²/(2C).
pomozno -/
theorem polje_en {A : ℝ → ℝ} {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) (hQ : Q ≠ 0)
    (h : Kond A ε a b Q D E U C) : energijaPolja A ε a b E = Q ^ 2 / (2 * C) := by
  have e : energijaPolja A ε a b E = 1 / 2 * Q * U := by
    rw [energijaPolja, h.napetost, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun r hr => ?_
    rw [Set.uIcc_of_le hab] at hr
    have := hA r hr
    simp only [(kond_DE h hA hr).2]; field_simp
  rw [e, h.kapac]
  rcases eq_or_ne U 0 with rfl | hU
  · simp
  · field_simp
/-- V koaksialnem kondenzatorju je w = ½εE² največja ob notranjem vodniku in pada kot 1/r²; integral po lupinah 2πrl dr da Q²/(2C).
trditev: UNI-ULFE-OE1/kapacitivnost#gostota-v-kablu
besedilo: »V koaksialnem kondenzatorju je $w$ največja ob notranjem vodniku in pada kot $1/r^2$; z integracijo po plašču valja $2\pi r l\,\mathrm{d}r$ dobimo spet $Q^2/(2C)$« -/
theorem gostota_kabel {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond (valj l) ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, 1 / 2 * ε * E r ^ 2 = 1 / 2 * ε * E a ^ 2 * a ^ 2 / r ^ 2 ∧ 1 / 2 * ε * E r ^ 2 ≤ 1 / 2 * ε * E a ^ 2) ∧
      ∫ r in a..b, 1 / 2 * ε * E r ^ 2 * (2 * π * r * l) = Q ^ 2 / (2 * C) := by
  refine ⟨fun r hr => ?_, polje_en hε hab.le (valj_ne ha hl) hQ h⟩
  have hr0 := ha.trans_le hr.1
  have e : 1 / 2 * ε * E r ^ 2 = 1 / 2 * ε * E a ^ 2 * (a / r) ^ 2 := by rw [(koaks_max hε hl ha hab h).1 r hr]; ring
  refine ⟨by rw [e]; ring, ?_⟩
  rw [e]
  exact mul_le_of_le_one_right (by positivity) (pow_le_one₀ (by positivity) ((div_le_one hr0).2 hr.1))
example := gostota_kabel two_pos (by norm_num) one_pos one_lt_two kx1Q kx1
/-- pomozno -/
theorem pol_energije {C U₀ U : ℝ} (hC : 0 < C) (h : Povezava C C (C * U₀) (C * 0) U) : U = U₀ / 2 ∧ energija (C * U₀) C = 1 / 2 * C * U₀ ^ 2 ∧
    energija (C * U) C + energija (C * U) C = 2 * (1 / 2 * C * (U₀ / 2) ^ 2) ∧ 2 * (1 / 2 * C * (U₀ / 2) ^ 2) = 1 / 4 * C * U₀ ^ 2 := by
  have k := (enaka hC).1 h
  exact ⟨k, en_CU hC.ne' _, by rw [en_CU hC.ne', k]; ring, by ring⟩
/-- pomozno -/
theorem pov1 : Povezava 2 2 (2 * 6) (2 * 0) 3 := by unfold Povezava; norm_num
/-- Energija pred povezavo in po njej: ostane polovica.
trditev: UNI-ULFE-OE1/kapacitivnost#polovica-energije
besedilo: »Pred povezavo je $W_0 = \frac{1}{2}CU_0^2$, po njej $2 \cdot \frac{1}{2}C(U_0/2)^2 = \frac{1}{4}CU_0^2$. Ostane polovica.« -/
theorem polovica_energije {C U₀ U : ℝ} (hC : 0 < C) (h : Povezava C C (C * U₀) (C * 0) U) : energija (C * U₀) C = 1 / 2 * C * U₀ ^ 2 ∧
    energija (C * U) C + energija (C * U) C = 2 * (1 / 2 * C * (U₀ / 2) ^ 2) ∧ 2 * (1 / 2 * C * (U₀ / 2) ^ 2) = 1 / 4 * C * U₀ ^ 2 ∧
      energija (C * U) C + energija (C * U) C = 1 / 2 * energija (C * U₀) C := by
  obtain ⟨-, a, b, c⟩ := pol_energije hC h
  exact ⟨a, b, c, by rw [b, a]; ring⟩
example := polovica_energije two_pos pov1

/-! ## Primer 1: kondenzatorska baterija -/
/-- C₁ = 10 µF in C₂ = 20 µF zaporedno, tej veji vzporedno C₃ = 30 µF, skupaj na 400 V. -/
structure Baterija (Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ) : Prop where
  veja : Zap 10e-6 20e-6 Q₁₂ U₁ U₂ 400 C₁₂
  skupaj : Vzp C₁₂ 30e-6 400 Q₁₂ Q₃ Q C
/-- pomozno -/
def bat_je := Baterija.mk (zap_je (C₁ := 10e-6) (C₂ := 20e-6) (by norm_num) (by norm_num) 400) (vzp_je _ 30e-6 400)
/-- pomozno -/
theorem bat {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : C₁₂ = 20e-6 / 3 ∧ C = 110e-6 / 3 ∧ U₁ = 800 / 3 ∧ U₂ = 400 / 3 ∧ Q₁₂ = 8e-3 / 3 ∧ Q₃ = 12e-3 := by
  have k := zap (by norm_num) (by norm_num) (by norm_num) h.veja
  have c : C₁₂ = 20e-6 / 3 := by rw [k.2.1]; norm_num
  refine ⟨c, by rw [vzp (by norm_num) h.skupaj, c]; norm_num, by rw [k.2.2.1]; norm_num, by rw [k.2.2.2.1]; norm_num, by rw [k.2.2.2.2, c]; norm_num, ?_⟩
  rw [h.skupaj.drugi]; norm_num
/-- Obrazci: zaporedna veja, vzporedno C₃, naboj in energija.
trditev: UNI-ULFE-OE1/kapacitivnost#obrazci-1
besedilo: »$\frac{1}{C_{12}} = \frac{1}{C_1} + \frac{1}{C_2}$, $\quad C = C_{12} + C_3$, $\quad Q = CU$, $\quad W = \frac{1}{2}CU^2$« -/
theorem obrazci_1 {C₁ C₂ C₃ Q₁₂ U₁ U₂ U C₁₂ Q₃ Q C : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (h3 : 0 < C₃) (hU : U ≠ 0) (hz : Zap C₁ C₂ Q₁₂ U₁ U₂ U C₁₂)
    (hv : Vzp C₁₂ C₃ U Q₁₂ Q₃ Q C) : 1 / C₁₂ = 1 / C₁ + 1 / C₂ ∧ C = C₁₂ + C₃ ∧ Q = C * U ∧ energija Q C = 1 / 2 * C * U ^ 2 := by
  have k := zap h1 h2 hU hz
  have c := vzp hU hv
  have : 0 < C := by rw [c, k.2.1]; positivity
  exact ⟨k.1, c, hv.skupaj, by rw [hv.skupaj, en_CU this.ne']⟩
example := obrazci_1 (C₃ := 30e-6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) bat_je.veja bat_je.skupaj
/-- Korak 1.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-1
besedilo: »Zaporedna veja: $C_{12} = \frac{10 \cdot 20}{10 + 20}\,\mu\mathrm{F} \approx 6{,}67\,\mu\mathrm{F}$.« -/
theorem baterija_1 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : C₁₂ = 10e-6 * 20e-6 / (10e-6 + 20e-6) ∧ |C₁₂ - 6.67e-6| < 0.005e-6 := by
  rw [(bat h).1]; constructor
  · norm_num
  · apply med <;> norm_num
example := baterija_1 bat_je
/-- Korak 2.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-2
besedilo: »Skupaj: $C \approx 6{,}67\,\mu\mathrm{F} + 30\,\mu\mathrm{F} \approx 36{,}7\,\mu\mathrm{F}$.« -/
theorem baterija_2 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : C = C₁₂ + 30e-6 ∧ |C - 36.7e-6| < 0.05e-6 := by
  refine ⟨vzp (by norm_num) h.skupaj, ?_⟩
  rw [(bat h).2.1]; apply med <;> norm_num
example := baterija_2 bat_je
/-- Korak 3: isti naboj na C₁ in C₂.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-3
besedilo: »Veja $C_1C_2$ ima napetost $400\,\mathrm{V}$ in naboj $Q_1 = Q_2 = C_{12}U \approx 2{,}67\,\mathrm{mC}$, ker zaporedno vezana nosita isti naboj.« -/
theorem baterija_3 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : 10e-6 * U₁ = 20e-6 * U₂ ∧ 10e-6 * U₁ = C₁₂ * 400 ∧ |10e-6 * U₁ - 2.67e-3| < 0.005e-3 := by
  refine ⟨by rw [← h.veja.prvi, ← h.veja.drugi], by rw [← h.veja.prvi, ← h.veja.skupaj], ?_⟩
  rw [(bat h).2.2.1]; apply med <;> norm_num
example := baterija_3 bat_je
/-- Korak 4.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-4
besedilo: »Delilnik: $U_1 = 400 \cdot \frac{20}{30}\,\mathrm{V} \approx 267\,\mathrm{V}$, $U_2 \approx 133\,\mathrm{V}$; večja napetost je na manjšem $C_1$.« -/
theorem baterija_4 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : U₁ = 400 * (20 / 30) ∧ |U₁ - 267| < 0.5 ∧ |U₂ - 133| < 0.5 ∧ U₂ < U₁ := by
  obtain ⟨-, -, a, b, -⟩ := bat h
  rw [a, b]; refine ⟨by norm_num, by apply med <;> norm_num, by apply med <;> norm_num, by norm_num⟩
example := baterija_4 bat_je
/-- Korak 5: C₃ je na polni napetosti 400 V.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-5
besedilo: »$Q_3 = 30\,\mu\mathrm{F} \cdot 400\,\mathrm{V} = 12\,\mathrm{mC}$.« -/
theorem baterija_5 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : Q₃ = 30e-6 * 400 ∧ Q₃ = 12e-3 := ⟨h.skupaj.drugi, (bat h).2.2.2.2.2⟩
example := baterija_5 bat_je
/-- Korak 6.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-6
besedilo: »Energija: $W = \frac{1}{2} \cdot 36{,}67 \cdot 10^{-6} \cdot 400^2\,\mathrm{J} \approx 2{,}93\,\mathrm{J}$.« -/
theorem baterija_6 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : energija Q C = 1 / 2 * C * 400 ^ 2 ∧ |C - 36.67e-6| < 0.005e-6 ∧ |energija Q C - 2.93| < 0.005 := by
  have e : energija Q C = 1 / 2 * C * 400 ^ 2 := by rw [h.skupaj.skupaj, en_CU (by rw [(bat h).2.1]; norm_num)]
  refine ⟨e, ?_, ?_⟩
  · rw [(bat h).2.1]; apply med <;> norm_num
  · rw [e, (bat h).2.1]; apply med <;> norm_num
example := baterija_6 bat_je
/-- Odgovor.
trditev: UNI-ULFE-OE1/kapacitivnost#baterija-odgovor
besedilo: »Odgovor: $C \approx 36{,}7\,\mu\mathrm{F}$; $C_1$ ima $267\,\mathrm{V}$, $C_2$ $133\,\mathrm{V}$, oba $2{,}67\,\mathrm{mC}$; $C_3$ ima $400\,\mathrm{V}$ in $12\,\mathrm{mC}$; shranjenih je $2{,}93\,\mathrm{J}$.« -/
theorem baterija_7 {Q₁₂ U₁ U₂ C₁₂ Q₃ Q C : ℝ} (h : Baterija Q₁₂ U₁ U₂ C₁₂ Q₃ Q C) : |C - 36.7e-6| < 0.05e-6 ∧ |U₁ - 267| < 0.5 ∧ |U₂ - 133| < 0.5 ∧
    (|10e-6 * U₁ - 2.67e-3| < 0.005e-3 ∧ |20e-6 * U₂ - 2.67e-3| < 0.005e-3) ∧ Q₃ = 12e-3 ∧ |energija Q C - 2.93| < 0.005 :=
  ⟨(baterija_2 h).2, (baterija_4 h).2.1, (baterija_4 h).2.2.1, ⟨(baterija_3 h).2.2, (baterija_3 h).1 ▸ (baterija_3 h).2.2⟩, (baterija_5 h).2, (baterija_6 h).2.2⟩
example := baterija_7 bat_je

/-! ## Primer 2: sonda za nivo olja -/
/-- Koaksialna sonda dolžine L: zgoraj zrak na dolžini L − h, spodaj olje (ε_r) do višine h; oba dela na isti napetosti U, C = skupni naboj/U. -/
structure Sonda (ε₀ εr a b L h Q₁ Q₂ : ℝ) (D₁ E₁ D₂ E₂ : ℝ → ℝ) (U C₁ C₂ C : ℝ) : Prop where
  zrak : Kond (valj (L - h)) ε₀ a b Q₁ D₁ E₁ U C₁
  olje : Kond (valj h) (εr * ε₀) a b Q₂ D₂ E₂ U C₂
  skupaj : C = (Q₁ + Q₂) / U
/-- pomozno -/
theorem sonda {ε₀ εr a b L h Q₁ Q₂ U C₁ C₂ C : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h0 : 0 < ε₀) (hr : 0 < εr) (ha : 0 < a) (hab : a < b) (h1 : 0 ≤ h) (h2 : h ≤ L)
    (hU : U ≠ 0) (s : Sonda ε₀ εr a b L h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C) : C = 2 * π * ε₀ / log (b / a) * ((L - h) + εr * h) := by
  rw [s.skupaj, koaks_Q h0 (sub_nonneg.2 h2) ha hab s.zrak, koaks_Q (mul_pos hr h0) h1 ha hab s.olje, div_eq_iff hU]; ring
/-- pomozno -/
def sonda_je {ε₀ εr a b U : ℝ} (L h : ℝ) (h0 : 0 < ε₀) (hr : 0 < εr) (ha : 0 < a) (hab : a < b) (hU : U ≠ 0) :=
  Sonda.mk (L := L) (h := h) (koaks_je h0 ha hab hU) (koaks_je (mul_pos hr h0) ha hab hU) rfl
/-- Kapacitivnost na meter v zraku (zračni kabel dolžine l) in celotna sonda z gladino h.
trditev: UNI-ULFE-OE1/kapacitivnost#obrazci-2
besedilo: »$C' = \frac{2\pi\varepsilon_0}{\ln(b/a)}$ (zrak); deli sonde so vzporedno: $C = C'\left[(L - h) + \varepsilon_r h\right]$« -/
theorem obrazci_2 {ε₀ εr a b L h Q₁ Q₂ U C₁ C₂ C l Q' U' C' : ℝ} {D₁ E₁ D₂ E₂ D' E' : ℝ → ℝ} (h0 : 0 < ε₀) (hr : 0 < εr) (ha : 0 < a) (hab : a < b)
    (h1 : 0 ≤ h) (h2 : h ≤ L) (hU : U ≠ 0) (s : Sonda ε₀ εr a b L h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C) (hl : 0 < l) (hQ : Q' ≠ 0) (z : Kond (valj l) ε₀ a b Q' D' E' U' C') :
    C' / l = 2 * π * ε₀ / log (b / a) ∧ C = C' / l * ((L - h) + εr * h) := by
  have e : C' / l = 2 * π * ε₀ / log (b / a) := by rw [(koaks h0 hl ha hab z).2.2.2 hQ]; field_simp
  exact ⟨e, by rw [e, sonda h0 hr ha hab h1 h2 hU s]⟩
example := obrazci_2 (by norm_num) (by norm_num) one_pos one_lt_two (by norm_num) (by norm_num) (by norm_num)
  (sonda_je (ε₀ := 1) (εr := 3) (U := 1) 2 1 (by norm_num) (by norm_num) one_pos one_lt_two (by norm_num)) one_pos one_ne_zero (kond_je 1 1 (valj_ne one_pos one_pos))
/-- Sonda iz primera: a = 5,0 mm, b = 20 mm, L = 2,0 m, ε_r = 2,2. -/
abbrev Sonda2 (h Q₁ Q₂ : ℝ) (D₁ E₁ D₂ E₂ : ℝ → ℝ) (U C₁ C₂ C : ℝ) : Prop := Sonda eps0 2.2 5.0e-3 20e-3 2.0 h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C
/-- Kapacitivnost sonde na meter v zraku. -/
noncomputable def Cm : ℝ := 2 * π * eps0 / log 4
/-- pomozno -/
theorem Cm_med : 40.128e-12 < Cm ∧ Cm < 40.131e-12 := by
  obtain ⟨p, q⟩ := pim; obtain ⟨u, v⟩ := ln2
  have hp := pi_gt_d6; have hq := pi_lt_d6
  unfold Cm eps0; rw [ln4]
  constructor
  · rw [lt_div_iff₀ (by linarith)]; norm_num at *; linarith
  · rw [div_lt_iff₀ (by linarith)]; norm_num at *; linarith
/-- pomozno -/
theorem sonda2 {h Q₁ Q₂ U C₁ C₂ C : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h1 : 0 ≤ h) (h2 : h ≤ 2) (hU : U ≠ 0) (s : Sonda2 h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C) : C = Cm * (2 + 1.2 * h) := by
  rw [sonda e0p (by norm_num) (by norm_num) (by norm_num) h1 (by linarith) hU s, Cm, show (20e-3 / 5.0e-3 : ℝ) = 4 by norm_num]; congr 1; norm_num; ring
/-- pomozno -/
def s2_je (h : ℝ) := sonda_je (ε₀ := eps0) (εr := 2.2) (a := 5.0e-3) (b := 20e-3) (U := 1) 2.0 h e0p (by norm_num) (by norm_num) (by norm_num) one_ne_zero
/-- Korak 2: 1 m sonde v zraku.
trditev: UNI-ULFE-OE1/kapacitivnost#sonda-2
besedilo: »$C' = \frac{2\pi \cdot 8{,}854 \cdot 10^{-12}}{\ln 4}\,\mathrm{F/m} \approx 40{,}1\,\mathrm{pF/m}$.« -/
theorem sonda_2 {Q U C : ℝ} {D E : ℝ → ℝ} (hQ : Q ≠ 0) (h : Kond (valj 1) eps0 5.0e-3 20e-3 Q D E U C) : C = 2 * π * 8.854e-12 / log 4 ∧ |C - 40.1e-12| < 0.05e-12 := by
  have e : C = Cm := by
    rw [(koaks e0p one_pos (by norm_num) (by norm_num) h).2.2.2 hQ, Cm, show (20e-3 / 5.0e-3 : ℝ) = 4 by norm_num, mul_one]
  obtain ⟨a, b⟩ := Cm_med
  exact ⟨by rw [e]; rfl, by rw [e]; apply med <;> norm_num at * <;> linarith⟩
example := sonda_2 one_ne_zero (kond_je eps0 1 (valj_ne (by norm_num) one_pos))
/-- Korak 3: prazna (h = 0) in polna (h = L) sonda.
trditev: UNI-ULFE-OE1/kapacitivnost#sonda-3
besedilo: »Prazna: $C_{\text{prazna}} = 40{,}13 \cdot 2{,}0\,\mathrm{pF} \approx 80{,}3\,\mathrm{pF}$; polna: $2{,}2 \cdot 80{,}26\,\mathrm{pF} \approx 177\,\mathrm{pF}$.« -/
theorem sonda_3 {Q₁ Q₂ U C₁ C₂ Cp Q₁' Q₂' U' C₁' C₂' Cq : ℝ} {D₁ E₁ D₂ E₂ D₁' E₁' D₂' E₂' : ℝ → ℝ} (hU : U ≠ 0) (hU' : U' ≠ 0)
    (p : Sonda2 0 Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ Cp) (q : Sonda2 2.0 Q₁' Q₂' D₁' E₁' D₂' E₂' U' C₁' C₂' Cq) :
    Cp = Cm * 2.0 ∧ |Cm - 40.13e-12| < 0.005e-12 ∧ |Cp - 80.3e-12| < 0.05e-12 ∧ |Cp - 80.26e-12| < 0.005e-12 ∧ Cq = 2.2 * Cp ∧ |Cq - 177e-12| < 0.5e-12 := by
  have a := sonda2 le_rfl (by norm_num) hU p
  have b := sonda2 (by norm_num) (by norm_num) hU' q
  obtain ⟨c, d⟩ := Cm_med
  norm_num at a b c d
  refine ⟨by rw [a]; norm_num, ?_, ?_, ?_, by rw [a, b]; ring, ?_⟩ <;> apply med <;> norm_num <;> linarith
example := sonda_3 one_ne_zero one_ne_zero (s2_je 0) (s2_je 2.0)
/-- Korak 4: iz izmerjene kapacitivnosti nivo.
trditev: UNI-ULFE-OE1/kapacitivnost#sonda-4
besedilo: »Iz $C_m = C'\left[L + (\varepsilon_r - 1)h\right]$ sledi $h = \frac{C_m/C' - L}{\varepsilon_r - 1}$.« -/
theorem sonda_4 {Cx C' L εr h : ℝ} (hC : C' ≠ 0) (hr : εr ≠ 1) : Cx = C' * (L + (εr - 1) * h) ↔ h = (Cx / C' - L) / (εr - 1) := by
  have := sub_ne_zero.2 hr
  rw [eq_div_iff this, eq_sub_iff_add_eq, eq_div_iff hC]; constructor <;> intro h <;> linarith
example := sonda_4 (Cx := 14) (C' := 2) (L := 1) (εr := 3) (h := 3) (by norm_num) (by norm_num)
/-- pomozno -/
theorem nivo {h Q₁ Q₂ U C₁ C₂ : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h1 : 0 ≤ h) (h2 : h ≤ 2) (hU : U ≠ 0) (s : Sonda2 h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ 150e-12) :
    h = (150e-12 / Cm - 2.0) / 1.2 ∧ |h - 1.45| < 0.005 := by
  have e := sonda2 h1 h2 hU s
  obtain ⟨a, b⟩ := Cm_med
  have hc : 0 < Cm := lt_trans (by norm_num) a
  have f : h = (150e-12 / Cm - 2.0) / 1.2 := by
    rw [show 150e-12 / Cm = 2 + 1.2 * h by rw [e, mul_div_cancel_left₀ _ hc.ne']]; norm_num
  refine ⟨f, ?_⟩
  have l : 3.7375 < 150e-12 / Cm := by rw [lt_div_iff₀ hc]; norm_num at *; linarith
  have g : 150e-12 / Cm < 3.7385 := by rw [div_lt_iff₀ hc]; norm_num at *; linarith
  rw [f]; apply med <;> norm_num at * <;> linarith
/-- pomozno -/
noncomputable def h150 : ℝ := (150e-12 / Cm - 2) / 1.2
/-- pomozno -/
theorem h150_med : 0 ≤ h150 ∧ h150 ≤ 2 ∧ (150e-12 : ℝ) = Cm * (2 + 1.2 * h150) := by
  obtain ⟨a, b⟩ := Cm_med
  have hc : 0 < Cm := lt_trans (by norm_num) a
  have l : 3.7375 < 150e-12 / Cm := by rw [lt_div_iff₀ hc]; norm_num at *; linarith
  have g : 150e-12 / Cm < 3.7385 := by rw [div_lt_iff₀ hc]; norm_num at *; linarith
  unfold h150
  refine ⟨by apply div_nonneg <;> norm_num at * <;> linarith, by rw [div_le_iff₀ (by norm_num)]; norm_num at *; linarith, by field_simp; ring⟩
/-- pomozno -/
def s150 := Sonda.mk (s2_je h150).zrak (s2_je h150).olje
  (h150_med.2.2.trans ((sonda2 h150_med.1 h150_med.2.1 one_ne_zero (s2_je h150)).symm.trans (s2_je h150).skupaj))
/-- Korak 5: nivo pri 150 pF.
trditev: UNI-ULFE-OE1/kapacitivnost#sonda-5
besedilo: »$h = \frac{150/40{,}13 - 2{,}0}{1{,}2}\,\mathrm{m} \approx 1{,}45\,\mathrm{m}$.« -/
theorem sonda_5 {h Q₁ Q₂ U C₁ C₂ : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h1 : 0 ≤ h) (h2 : h ≤ 2) (hU : U ≠ 0) (s : Sonda2 h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ 150e-12) :
    h = (150e-12 / Cm - 2.0) / 1.2 ∧ |Cm - 40.13e-12| < 0.005e-12 ∧ |h - 1.45| < 0.005 := by
  obtain ⟨a, b⟩ := Cm_med
  exact ⟨(nivo h1 h2 hU s).1, by apply med <;> norm_num at * <;> linarith, (nivo h1 h2 hU s).2⟩
example := sonda_5 h150_med.1 h150_med.2.1 one_ne_zero s150
/-- Odgovor: vrednosti in linearna odvisnost od gladine.
trditev: UNI-ULFE-OE1/kapacitivnost#sonda-odgovor
besedilo: »Odgovor: prazna sonda ima $80\,\mathrm{pF}$, polna $177\,\mathrm{pF}$; pri $150\,\mathrm{pF}$ je olje $1{,}45\,\mathrm{m}$ visoko. Odvisnost je linearna« -/
theorem sonda_6 {h Q₁ Q₂ U C₁ C₂ : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h1 : 0 ≤ h) (h2 : h ≤ 2) (hU : U ≠ 0) (s : Sonda2 h Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ 150e-12) :
    |h - 1.45| < 0.005 ∧ ∃ k n : ℝ, |n - 80e-12| < 0.5e-12 ∧ |k * 2 + n - 177e-12| < 0.5e-12 ∧
      ∀ x Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C, 0 ≤ x → x ≤ 2 → U ≠ 0 → Sonda2 x Q₁ Q₂ D₁ E₁ D₂ E₂ U C₁ C₂ C → C = k * x + n := by
  obtain ⟨a, b⟩ := Cm_med
  refine ⟨(nivo h1 h2 hU s).2, 1.2 * Cm, 2 * Cm, ?_, ?_, fun x _ _ _ _ _ _ _ _ _ _ p q r t => by rw [sonda2 p q r t]; ring⟩ <;> apply med <;>
    norm_num at * <;> linarith
example := sonda_6 h150_med.1 h150_med.2.1 one_ne_zero s150

/-! ## Primer 3: kabel z dvoplastno izolacijo -/
/-- Dvoplastni koaksialni kabel na meter dolžine (l = 1, Q je naboj na meter): isti naboj in isti D, U = U₁ + U₂. -/
structure Dvo (ε₀ ε₁ ε₂ a c b Q : ℝ) (D E₁ E₂ : ℝ → ℝ) (U₁ U₂ C₁ C₂ U C : ℝ) : Prop where
  notranja : Kond (valj 1) (ε₁ * ε₀) a c Q D E₁ U₁ C₁
  zunanja : Kond (valj 1) (ε₂ * ε₀) c b Q D E₂ U₂ C₂
  vsota : U = U₁ + U₂
  kapac : C = Q / U
/-- pomozno -/
def dvo_je {ε₀ ε₁ ε₂ a c b : ℝ} (Q : ℝ) (ha : 0 < a) (hc : 0 < c) :=
  Dvo.mk (ε₀ := ε₀) (ε₁ := ε₁) (ε₂ := ε₂) (kond_je (a := a) (b := c) (ε₁ * ε₀) Q (valj_ne ha one_pos)) (kond_je (b := b) (ε₂ * ε₀) Q (valj_ne hc one_pos)) rfl rfl
/-- pomozno -/
theorem dvo {ε₀ ε₁ ε₂ a c b Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (h0 : 0 < ε₀) (h1 : 0 < ε₁) (h2 : 0 < ε₂) (ha : 0 < a) (hac : a < c) (hcb : c < b)
    (h : Dvo ε₀ ε₁ ε₂ a c b Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (∀ r ∈ Set.Icc a c, E₁ r = Q / (2 * π * ε₀) / (ε₁ * r)) ∧ (∀ r ∈ Set.Icc c b, E₂ r = Q / (2 * π * ε₀) / (ε₂ * r)) ∧
      U = Q / (2 * π * ε₀) * (log (c / a) / ε₁ + log (b / c) / ε₂) ∧ (Q ≠ 0 → C = 2 * π * ε₀ / (log (c / a) / ε₁ + log (b / c) / ε₂)) := by
  have hc := ha.trans hac; have hp := pi_pos
  have k1 := koaks (mul_pos h1 h0) one_pos ha hac h.notranja
  have k2 := koaks (mul_pos h2 h0) one_pos hc hcb h.zunanja
  have u : U = Q / (2 * π * ε₀) * (log (c / a) / ε₁ + log (b / c) / ε₂) := by rw [h.vsota, k1.2.1, k2.2.1]; field_simp
  refine ⟨fun r hr => ?_, fun r hr => ?_, u, fun hQ => ?_⟩
  · rw [(k1.1 r hr).2, div_div]; congr 1; ring
  · rw [(k2.1 r hr).2, div_div]; congr 1; ring
  · have := lnp ha hac; have := lnp hc hcb
    rw [h.kapac, u, ← mul_div_mul_left (2 * π * ε₀) (log (c / a) / ε₁ + log (b / c) / ε₂) (c := Q / (2 * π * ε₀)) (by positivity)]
    congr 1; field_simp
/-- pomozno -/
theorem dvo_en {Q U C : ℝ} (hQ : Q ≠ 0) (hC : C = Q / U) : energija Q C = 1 / 2 * C * U ^ 2 ∧ energija Q C = 1 / 2 * Q * U := by
  rw [en, hC]
  rcases eq_or_ne U 0 with rfl | hU
  · simp
  · constructor <;> field_simp
/-- Obrazci: polje v plasti, napetost in energija na meter.
trditev: UNI-ULFE-OE1/kapacitivnost#obrazci-3
besedilo: »$E = \frac{Q'}{2\pi\varepsilon_0\varepsilon_r r}$; $\quad U = \frac{Q'}{2\pi\varepsilon_0}\left[\frac{\ln(r_1/a)}{\varepsilon_{r1}} + \frac{\ln(b/r_1)}{\varepsilon_{r2}}\right]$; $\quad W' = \frac{1}{2}C'U^2$« -/
theorem obrazci_3 {ε₀ ε₁ ε₂ a c b Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (h0 : 0 < ε₀) (h1 : 0 < ε₁) (h2 : 0 < ε₂) (ha : 0 < a) (hac : a < c) (hcb : c < b)
    (hQ : Q ≠ 0) (h : Dvo ε₀ ε₁ ε₂ a c b Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (∀ r ∈ Set.Icc a c, E₁ r = Q / (2 * π * ε₀ * ε₁ * r)) ∧ (∀ r ∈ Set.Icc c b, E₂ r = Q / (2 * π * ε₀ * ε₂ * r)) ∧
      U = Q / (2 * π * ε₀) * (log (c / a) / ε₁ + log (b / c) / ε₂) ∧ energija Q C = 1 / 2 * C * U ^ 2 := by
  have k := dvo h0 h1 h2 ha hac hcb h
  refine ⟨fun r hr => ?_, fun r hr => ?_, k.2.2.1, (dvo_en hQ h.kapac).1⟩
  · rw [k.1 r hr, div_div]; congr 1; ring
  · rw [k.2.1 r hr, div_div]; congr 1; ring
example := obrazci_3 one_pos one_pos one_pos one_pos one_lt_two (by norm_num) (by norm_num) (dvo_je (ε₀ := 1) (ε₁ := 1) (ε₂ := 1) (a := 1) (c := 2) (b := 3) 5 one_pos two_pos)
/-- Kabel iz primera: a = 1,0 mm, r₁ = 3,0 mm, b = 8,0 mm, ε_r1 = 4,0, ε_r2 = 2,5. -/
abbrev Kabel (Q : ℝ) (D E₁ E₂ : ℝ → ℝ) (U₁ U₂ C₁ C₂ U C : ℝ) : Prop := Dvo eps0 4.0 2.5 1.0e-3 3.0e-3 8.0e-3 Q D E₁ E₂ U₁ U₂ C₁ C₂ U C
/-- Pomožna količina k = Q′/(2πε₀). -/
noncomputable def kk (Q : ℝ) : ℝ := Q / (2 * π * eps0)
/-- Oglati oklepaj iz koraka 4. -/
noncomputable def okl : ℝ := log 3 / 4.0 + log (8 / 3) / 2.5
/-- pomozno -/
theorem kabel {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r = kk Q / (4.0 * r)) ∧ (∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r = kk Q / (2.5 * r)) ∧ U = kk Q * okl ∧
      (Q ≠ 0 → C = 2 * π * eps0 / okl) := by
  have k := dvo e0p (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h
  rw [show (3.0e-3 / 1.0e-3 : ℝ) = 3 by norm_num, show (8.0e-3 / 3.0e-3 : ℝ) = 8 / 3 by norm_num] at k
  exact k
/-- pomozno -/
theorem okl_med : 0.66698 < okl ∧ okl < 0.66699 := by
  obtain ⟨a, b⟩ := ln2; obtain ⟨c, d⟩ := ln3
  unfold okl; rw [ln83]; norm_num at *; constructor <;> linarith
/-- Naboj na meter pri k = 4,0·10⁴ V.
pomozno -/
theorem kk_4 : kk (2 * π * eps0 * 4.0e4) = 4.0e4 ∧ 2 * π * eps0 * 4.0e4 ≠ 0 := by
  have := e0p; have := pi_pos
  exact ⟨by unfold kk; field_simp, by positivity⟩
/-- pomozno -/
def k3 (Q : ℝ) := dvo_je (ε₀ := eps0) (ε₁ := 4.0) (ε₂ := 2.5) (a := 1.0e-3) (c := 3.0e-3) (b := 8.0e-3) Q (by norm_num) (by norm_num)
/-- pomozno -/
theorem kk_Q {Q : ℝ} (h : kk Q = 4.0e4) : Q = 2 * π * eps0 * 4.0e4 ∧ Q ≠ 0 := by
  have := e0p; have := pi_pos
  have e : Q = 2 * π * eps0 * 4.0e4 := by rw [← h, kk]; field_simp
  exact ⟨e, e ▸ kk_4.2⟩
/-- pomozno -/
theorem kk_poz {Q : ℝ} (h : 0 < Q) : 0 < kk Q := by have := e0p; have := pi_pos; unfold kk; positivity
/-- Korak 1: D = Q′/(2πr) v obeh plasteh, zvezen pri r₁; v vsaki plasti je E ∝ 1/r in največji na notranjem robu.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-1
besedilo: »$D = Q'/(2\pi r)$ je zvezen čez mejo (plasti sta pravokotni na polje, zaporedna vezava). V vsaki plasti $E$ pada kot $1/r$, zato je največji na njenem notranjem robu.« -/
theorem kabel_1 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : 0 < Q) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (∀ r ∈ Set.Icc 1.0e-3 8.0e-3, D r = Q / (2 * π * r)) ∧ ContinuousOn D (Set.Icc 1.0e-3 8.0e-3) ∧
      (∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r = E₁ 1.0e-3 * (1.0e-3 / r) ∧ E₁ r ≤ E₁ 1.0e-3) ∧
        ∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r = E₂ 3.0e-3 * (3.0e-3 / r) ∧ E₂ r ≤ E₂ 3.0e-3 := by
  have hp := pi_pos; have k := kabel h; have q := kk_poz hQ
  have d : ∀ r ∈ Set.Icc 1.0e-3 8.0e-3, D r = Q / (2 * π * r) := fun r hr => by
    rcases le_total r 3.0e-3 with t | t
    · rw [(kond_DE h.notranja (valj_ne (by norm_num) one_pos) ⟨hr.1, t⟩).1, valj, mul_one]
    · rw [(kond_DE h.zunanja (valj_ne (by norm_num) one_pos) ⟨t, hr.2⟩).1, valj, mul_one]
  have poz : ∀ {r x : ℝ}, (0 : ℝ) < x → x ≤ r → 0 < r := fun a b => a.trans_le b
  refine ⟨d, ?_, fun r hr => ?_, fun r hr => ?_⟩
  · refine ContinuousOn.congr (continuousOn_const.div (by fun_prop) fun r hr => ?_) d
    have := poz (by norm_num) hr.1; positivity
  · have hr0 := poz (by norm_num) hr.1
    have e : E₁ r = E₁ 1.0e-3 * (1.0e-3 / r) := by rw [k.1 r hr, k.1 _ ⟨le_rfl, by norm_num⟩]; field_simp
    refine ⟨e, e ▸ mul_le_of_le_one_right ?_ ((div_le_one hr0).2 hr.1)⟩
    rw [k.1 _ ⟨le_rfl, by norm_num⟩]; positivity
  · have hr0 := poz (by norm_num) hr.1
    have e : E₂ r = E₂ 3.0e-3 * (3.0e-3 / r) := by rw [k.2.1 r hr, k.2.1 _ ⟨le_rfl, by norm_num⟩]; field_simp
    refine ⟨e, e ▸ mul_le_of_le_one_right ?_ ((div_le_one hr0).2 hr.1)⟩
    rw [k.2.1 _ ⟨le_rfl, by norm_num⟩]; positivity
example := kabel_1 one_pos (k3 1)
/-- Korak 2: največji polji s k = Q′/(2πε₀).
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-2
besedilo: »Označimo $k = Q'/(2\pi\varepsilon_0)$ (enota $\mathrm{V}$). Notranja plast ima maksimum pri $r = a$: $E = k/(\varepsilon_{r1}a)$. Zunanja pri $r = r_1$: $E = k/(\varepsilon_{r2}r_1)$.« -/
theorem kabel_2 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : 0 < Q) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (IsMaxOn E₁ (Set.Icc 1.0e-3 3.0e-3) 1.0e-3 ∧ E₁ 1.0e-3 = kk Q / (4.0 * 1.0e-3)) ∧ (IsMaxOn E₂ (Set.Icc 3.0e-3 8.0e-3) 3.0e-3 ∧ E₂ 3.0e-3 = kk Q / (2.5 * 3.0e-3)) :=
  have k := kabel_1 hQ h
  ⟨⟨fun r hr => (k.2.2.1 r hr).2, (kabel h).1 _ ⟨le_rfl, by norm_num⟩⟩, ⟨fun r hr => (k.2.2.2 r hr).2, (kabel h).2.1 _ ⟨le_rfl, by norm_num⟩⟩⟩
example := kabel_2 one_pos (k3 1)
/-- Korak 3: polje je povsod dopustno natanko do k = 4,0·10⁴ V.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-3
besedilo: »Pogoj $E \le E_{\text{dop}}$ da $k \le E_{\text{dop}}\varepsilon_{r1}a = 4{,}0 \cdot 10^4\,\mathrm{V}$ (notranja) in $k \le E_{\text{dop}}\varepsilon_{r2}r_1 = 7{,}5 \cdot 10^4\,\mathrm{V}$ (zunanja). Odloča manjša vrednost: $k = 4{,}0 \cdot 10^4\,\mathrm{V}$.« -/
theorem kabel_3 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : 0 < Q) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    ((∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r ≤ 10e6) ↔ kk Q ≤ 10e6 * 4.0 * 1.0e-3) ∧ (10e6 * 4.0 * 1.0e-3 : ℝ) = 4.0e4 ∧
      ((∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r ≤ 10e6) ↔ kk Q ≤ 10e6 * 2.5 * 3.0e-3) ∧ (10e6 * 2.5 * 3.0e-3 : ℝ) = 7.5e4 ∧
        ((∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r ≤ 10e6) ∧ (∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r ≤ 10e6) ↔ kk Q ≤ 4.0e4) := by
  obtain ⟨⟨m1, e1⟩, m2, e2⟩ := kabel_2 hQ h
  have a : (∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r ≤ 10e6) ↔ kk Q ≤ 10e6 * 4.0 * 1.0e-3 := by
    rw [mul_assoc, ← div_le_iff₀ (by norm_num), ← e1]
    exact ⟨fun g => g _ ⟨le_rfl, by norm_num⟩, fun g r hr => (m1 hr).trans g⟩
  have b : (∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r ≤ 10e6) ↔ kk Q ≤ 10e6 * 2.5 * 3.0e-3 := by
    rw [mul_assoc, ← div_le_iff₀ (by norm_num), ← e2]
    exact ⟨fun g => g _ ⟨le_rfl, by norm_num⟩, fun g r hr => (m2 hr).trans g⟩
  refine ⟨a, by norm_num, b, by norm_num, ?_⟩
  rw [a, b]
  exact ⟨fun g => g.1.trans (by norm_num), fun g => ⟨g.trans (by norm_num), g.trans (by norm_num)⟩⟩
example := kabel_3 one_pos (k3 1)
/-- Korak 4.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-4
besedilo: »Oglati oklepaj: $\frac{\ln 3}{4{,}0} + \frac{\ln(8/3)}{2{,}5} \approx 0{,}2747 + 0{,}3923 = 0{,}6670$.« -/
theorem kabel_4 : |log 3 / 4.0 - 0.2747| < 0.00005 ∧ |log (8 / 3) / 2.5 - 0.3923| < 0.00005 ∧ |log 3 / 4.0 + log (8 / 3) / 2.5 - 0.6670| < 0.00005 := by
  obtain ⟨a, b⟩ := ln2; obtain ⟨c, d⟩ := ln3
  rw [ln83]
  refine ⟨?_, ?_, ?_⟩ <;> apply med <;> norm_num at * <;> linarith
/-- pomozno -/
theorem U_4 : |4.0e4 * okl - 26.7e3| < 0.05e3 ∧ |4.0e4 * okl - 26.68e3| < 0.005e3 := by
  obtain ⟨a, b⟩ := okl_med
  constructor <;> apply med <;> norm_num at * <;> linarith
/-- Korak 5: 26,7 kV je napetost pri mejnem k in največja med vsemi dopustnimi.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-5
besedilo: »$U_{\max} = 4{,}0 \cdot 10^4 \cdot 0{,}6670\,\mathrm{V} \approx 26{,}7\,\mathrm{kV}$.« -/
theorem kabel_5 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : 0 < Q) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    (kk Q = 4.0e4 → U = 4.0e4 * okl) ∧ ((∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r ≤ 10e6) ∧ (∀ r ∈ Set.Icc 3.0e-3 8.0e-3, E₂ r ≤ 10e6) ↔ U ≤ 4.0e4 * okl) ∧
      |4.0e4 * okl - 26.7e3| < 0.05e3 := by
  have ho : 0 < okl := lt_trans (by norm_num) okl_med.1
  refine ⟨fun k => by rw [(kabel h).2.2.1, k], ?_, U_4.1⟩
  rw [(kabel_3 hQ h).2.2.2.2, (kabel h).2.2.1, mul_le_mul_iff_left₀ ho]
example := (kabel_5 (Q := 2 * π * eps0 * 4.0e4) (by have := e0p; have := pi_pos; positivity) (k3 _)).1 kk_4.1
example := (kabel_5 one_pos (k3 1)).2.1
/-- pomozno -/
theorem Ck_med : |2 * π * eps0 / okl - 83.4e-12| < 0.05e-12 := by
  obtain ⟨a, b⟩ := okl_med; obtain ⟨p, q⟩ := pim
  unfold eps0; apply med_del (by linarith) <;> norm_num at * <;> linarith
/-- Korak 6.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-6
besedilo: »$C' = \frac{2\pi\varepsilon_0}{0{,}6670} \approx 83{,}4\,\mathrm{pF/m}$.« -/
theorem kabel_6 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : Q ≠ 0) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    C = 2 * π * eps0 / okl ∧ |okl - 0.6670| < 0.00005 ∧ |C - 83.4e-12| < 0.05e-12 := by
  have e := (kabel h).2.2.2 hQ
  exact ⟨e, kabel_4.2.2, e ▸ Ck_med⟩
example := kabel_6 one_ne_zero (k3 1)
/-- Korak 7: polji ob meji pri največji napetosti; skok polja v razmerju 1,6 velja pri vsakem naboju.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-7
besedilo: »Ob meji: v notranji plasti $E = \frac{4{,}0 \cdot 10^4}{4{,}0 \cdot 3{,}0 \cdot 10^{-3}}\,\mathrm{V/m} \approx 3{,}33\,\mathrm{MV/m}$, v zunanji $\frac{4{,}0 \cdot 10^4}{2{,}5 \cdot 3{,}0 \cdot 10^{-3}}\,\mathrm{V/m} \approx 5{,}33\,\mathrm{MV/m}$. Polje na meji skoči v razmerju $\varepsilon_{r1}/\varepsilon_{r2} = 1{,}6$.« -/
theorem kabel_7 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hk : kk Q = 4.0e4) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    E₁ 3.0e-3 = 4.0e4 / (4.0 * 3.0e-3) ∧ |E₁ 3.0e-3 - 3.33e6| < 0.005e6 ∧ E₂ 3.0e-3 = 4.0e4 / (2.5 * 3.0e-3) ∧ |E₂ 3.0e-3 - 5.33e6| < 0.005e6 ∧
      E₂ 3.0e-3 / E₁ 3.0e-3 = 4.0 / 2.5 ∧ (4.0 / 2.5 : ℝ) = 1.6 := by
  have a := (kabel h).1 3.0e-3 ⟨by norm_num, le_rfl⟩
  have b := (kabel h).2.1 3.0e-3 ⟨le_rfl, by norm_num⟩
  rw [hk] at a b
  refine ⟨a, ?_, b, ?_, by rw [a, b]; norm_num, by norm_num⟩
  · rw [a]; apply med <;> norm_num
  · rw [b]; apply med <;> norm_num
example := kabel_7 kk_4.1 (k3 _)
/-- pomozno -/
theorem Wk {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hk : kk Q = 4.0e4) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    energija Q C = 1 / 2 * C * U ^ 2 ∧ |energija Q C - 0.0297| < 0.00005 := by
  obtain ⟨e, hQ⟩ := kk_Q hk
  have w := dvo_en hQ h.kapac
  refine ⟨w.1, ?_⟩
  obtain ⟨a, b⟩ := okl_med; obtain ⟨p, q⟩ := pim
  have m := zmnozek (by norm_num) (by norm_num) p q a b
  rw [w.2, (kabel h).2.2.1, hk, e, show 1 / 2 * (2 * π * eps0 * 4.0e4) * (4.0e4 * okl) = 4.0e4 * 4.0e4 * eps0 * (π * okl) by ring]
  unfold eps0; apply med <;> norm_num at m ⊢ <;> linarith [m.1, m.2]
/-- Korak 8: energija na meter pri največji napetosti.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-8
besedilo: »$W' = \frac{1}{2} \cdot 83{,}4 \cdot 10^{-12} \cdot (26{,}68 \cdot 10^3)^2\,\mathrm{J/m} \approx 0{,}0297\,\mathrm{J/m}$.« -/
theorem kabel_8 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hk : kk Q = 4.0e4) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    energija Q C = 1 / 2 * C * U ^ 2 ∧ |C - 83.4e-12| < 0.05e-12 ∧ |U - 26.68e3| < 0.005e3 ∧ |energija Q C - 0.0297| < 0.00005 :=
  ⟨(Wk hk h).1, (kabel_6 (kk_Q hk).2 h).2.2, by rw [(kabel h).2.2.1, hk]; exact U_4.2, (Wk hk h).2⟩
example := kabel_8 kk_4.1 (k3 _)
/-- Odgovor: pri 26,7 kV doseže dopustno polje notranja plast ob vodniku, zunanja ga ne.
trditev: UNI-ULFE-OE1/kapacitivnost#kabel-odgovor
besedilo: »Odgovor: kabel prenese največ okoli $26{,}7\,\mathrm{kV}$, omejuje ga notranja plast ob vodniku. $C' \approx 83\,\mathrm{pF/m}$, ob meji je polje $3{,}3\,\mathrm{MV/m}$ znotraj in $5{,}3\,\mathrm{MV/m}$ zunaj, energija je okoli $30\,\mathrm{mJ}$ na meter.« -/
theorem kabel_9 {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hk : kk Q = 4.0e4) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    |U - 26.7e3| < 0.05e3 ∧ (E₁ 1.0e-3 = 10e6 ∧ E₂ 3.0e-3 < 10e6) ∧ |C - 83e-12| < 0.5e-12 ∧ |E₁ 3.0e-3 - 3.3e6| < 0.05e6 ∧ |E₂ 3.0e-3 - 5.3e6| < 0.05e6 ∧
      |energija Q C - 30e-3| < 0.5e-3 := by
  have k7 := kabel_7 hk h
  have c := abs_lt.1 (kabel_6 (kk_Q hk).2 h).2.2; have w := abs_lt.1 (Wk hk h).2
  refine ⟨by rw [(kabel h).2.2.1, hk]; exact U_4.1, ⟨?_, by rw [k7.2.2.1]; norm_num⟩, ?_, ?_, ?_, ?_⟩
  · rw [(kabel h).1 _ ⟨le_rfl, by norm_num⟩, hk]; norm_num
  · apply med <;> norm_num at * <;> linarith [c.1, c.2]
  · rw [k7.1]; apply med <;> norm_num
  · rw [k7.2.2.1]; apply med <;> norm_num
  · apply med <;> norm_num at * <;> linarith [w.1, w.2]
example := kabel_9 kk_4.1 (k3 _)

/-! ## Primer 4: osamljena krogla -/
/-- Obrazci za osamljeno kroglo iz Gaussovega zakona in U = ∫E dr do neskončnosti.
trditev: UNI-ULFE-OE1/kapacitivnost#obrazci-4
besedilo: »$C = 4\pi\varepsilon_0 a$, $\quad E(a) = \frac{Q}{4\pi\varepsilon_0 a^2}$, $\quad U = \frac{Q}{C}$« -/
theorem obrazci_4 {ε a Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (ha : 0 < a) (hQ : Q ≠ 0) (h : Osamljena ε a Q D E U C) :
    C = 4 * π * ε * a ∧ E a = Q / (4 * π * ε * a ^ 2) ∧ U = Q / C := by
  have k := osamljena hε ha h; have := pi_pos
  exact ⟨k.2.2 hQ, k.1 a le_rfl, by rw [k.2.1, k.2.2 hQ]⟩
example := obrazci_4 one_pos two_pos one_ne_zero (osamljena_je one_pos two_pos one_ne_zero)
/-- Korak 1.
trditev: UNI-ULFE-OE1/kapacitivnost#krogla-1
besedilo: »$C = 4\pi \cdot 8{,}854 \cdot 10^{-12} \cdot 0{,}10\,\mathrm{F} \approx 11{,}1\,\mathrm{pF}$.« -/
theorem krogla_1 {Q U C : ℝ} {D E : ℝ → ℝ} (hQ : Q ≠ 0) (h : Osamljena eps0 0.10 Q D E U C) : C = 4 * π * 8.854e-12 * 0.10 ∧ |C - 11.1e-12| < 0.05e-12 := by
  have e : C = 4 * π * 8.854e-12 * 0.10 := (osamljena e0p (by norm_num) h).2.2 hQ
  obtain ⟨p, q⟩ := pim
  exact ⟨e, by rw [e]; apply med <;> norm_num at * <;> linarith⟩
example := krogla_1 one_ne_zero (osamljena_je e0p (by norm_num) one_ne_zero)
/-- Korak 2: polje ob površini doseže E_p natanko pri Q = 4πε₀a²E_p ≈ 3,34 µC.
trditev: UNI-ULFE-OE1/kapacitivnost#krogla-2
besedilo: »Polje ob površini je enako $E_p$: $Q_{\max} = 4\pi\varepsilon_0 a^2 E_p \approx 3{,}34\,\mu\mathrm{C}$.« -/
theorem krogla_2 {Q U C : ℝ} {D E : ℝ → ℝ} (h : Osamljena eps0 0.10 Q D E U C) :
    (E 0.10 = 3.0e6 ↔ Q = 4 * π * eps0 * 0.10 ^ 2 * 3.0e6) ∧ |4 * π * eps0 * 0.10 ^ 2 * 3.0e6 - 3.34e-6| < 0.005e-6 := by
  have := e0p; have := pi_pos
  rw [(osamljena e0p (by norm_num) h).1 _ le_rfl, div_eq_iff (by positivity)]
  refine ⟨by constructor <;> intro h <;> linarith, ?_⟩
  obtain ⟨p, q⟩ := pim
  unfold eps0; apply med <;> norm_num at * <;> linarith
example := krogla_2 (osamljena_je e0p (by norm_num) one_ne_zero)
/-- Korak 3: največja napetost je E_p·a, brez ε₀, zato je pri večji krogli večja.
trditev: UNI-ULFE-OE1/kapacitivnost#krogla-3
besedilo: »$U_{\max} = Q_{\max}/C = E_p a = 3{,}0 \cdot 10^6 \cdot 0{,}10\,\mathrm{V} = 300\,\mathrm{kV}$. Za višjo napetost potrebuješ večjo kroglo« -/
theorem krogla_3 : (∀ (ε a Ep Q U C : ℝ) (D E : ℝ → ℝ), 0 < ε → 0 < a → 0 < Ep → Osamljena ε a Q D E U C → E a = Ep → U = Q / C ∧ U = Ep * a) ∧
    (3.0e6 * 0.10 : ℝ) = 300e3 ∧ ∀ Ep a a' : ℝ, 0 < Ep → a < a' → Ep * a < Ep * a' := by
  refine ⟨fun ε a Ep Q U C D E hε ha hE h e => ?_, by norm_num, fun _ _ _ h k => mul_lt_mul_of_pos_left k h⟩
  have k := osamljena hε ha h; have hp := pi_pos
  rw [k.1 a le_rfl] at e
  have hQ : Q ≠ 0 := by rintro rfl; rw [zero_div] at e; linarith
  refine ⟨by rw [k.2.1, k.2.2 hQ], ?_⟩
  rw [k.2.1, ← e]; field_simp
example := krogla_3.1 1 2 _ (4 * π * 1 * 2 ^ 2 * 3) _ _ _ _ one_pos two_pos (by have := pi_pos; unfold krogla; positivity)
  (osamljena_je one_pos two_pos (by have := pi_pos; positivity)) rfl
example := krogla_3.2.2 1 2 3 one_pos (by norm_num)

/-! ## Pogoste napake in povzetek -/
/-- U/(b − a) je le povprečje polja; pri kablu iz primera 3 je polje ob notranjem vodniku več kot 2,5-krat tolikšno, v plasti je E ∝ 1/r.
trditev: UNI-ULFE-OE1/kapacitivnost#enakomerno-polje
besedilo: »Kdor računa $E = U/(b - a)$, dobi pri primeru 3 povprečno polje in spregleda, da je ob notranjem vodniku nekajkrat večje. Pri valjni simetriji je $E \propto 1/r$.« -/
theorem enakomerno {Q U₁ U₂ C₁ C₂ U C : ℝ} {D E₁ E₂ : ℝ → ℝ} (hQ : 0 < Q) (h : Kabel Q D E₁ E₂ U₁ U₂ C₁ C₂ U C) :
    U / (8.0e-3 - 1.0e-3) = ((∫ r in 1.0e-3..3.0e-3, E₁ r) + ∫ r in 3.0e-3..8.0e-3, E₂ r) / (8.0e-3 - 1.0e-3) ∧
      E₁ 1.0e-3 > 2.5 * (U / (8.0e-3 - 1.0e-3)) ∧ ∀ r ∈ Set.Icc 1.0e-3 3.0e-3, E₁ r = E₁ 1.0e-3 * 1.0e-3 / r := by
  refine ⟨by rw [h.vsota, h.notranja.napetost, h.zunanja.napetost], ?_, fun r hr => by rw [((kabel_1 hQ h).2.2.1 r hr).1, mul_div_assoc]⟩
  have q := kk_poz hQ; obtain ⟨a, b⟩ := okl_med
  rw [(kabel h).2.2.1, (kabel h).1 _ ⟨le_rfl, by norm_num⟩]
  have := mul_lt_mul_of_pos_left b q
  norm_num at *; linarith
example := enakomerno one_pos (k3 1)
/-- Povzetek: C = Q/U je pri vsakem naboju ista vrednost, odvisna od oblike A in snovi ε = ε_r·ε₀.
trditev: UNI-ULFE-OE1/kapacitivnost#povzetek-c
besedilo: »$C = Q/U$, odvisna le od oblike in snovi; $\varepsilon = \varepsilon_r\varepsilon_0$.« -/
theorem povzetek_C {A : ℝ → ℝ} {εr ε₀ ε a b : ℝ} (he : ε = εr * ε₀) (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) :
    ∀ Q D E U C, Q ≠ 0 → Kond A ε a b Q D E U C → C = Q / U ∧ C = 1 / ∫ r in a..b, 1 / (εr * ε₀ * A r) :=
  fun _ _ _ _ _ hQ h => he ▸ pokrajsa hab hA hQ h
example := povzetek_C (A := fun _ => 2) (εr := 2) (ε₀ := 2) rfl zero_le_one (fun _ _ => two_ne_zero) 3 _ _ _ _ (by norm_num) (kond_je (a := 0) (b := 1) (2 * 2) 3 fun _ _ => two_ne_zero)
/-- Povzetek oblik: koaksialni, krogelni, osamljena krogla.
trditev: UNI-ULFE-OE1/kapacitivnost#povzetek-oblik
besedilo: »Koaksialni $C = 2\pi\varepsilon l/\ln(b/a)$, $E \propto 1/r$, največji ob notranjem vodniku; krogelni $C = 4\pi\varepsilon ab/(b - a)$, osamljena krogla $4\pi\varepsilon a$.« -/
theorem povzetek_oblik {ε l a b Q U C U' C' U'' C'' : ℝ} {D E D' E' D'' E'' : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : 0 < Q)
    (h : Kond (valj l) ε a b Q D E U C) (h' : Kond krogla ε a b Q D' E' U' C') (h'' : Osamljena ε a Q D'' E'' U'' C'') :
    (C = 2 * π * ε * l / log (b / a) ∧ ∀ r ∈ Set.Icc a b, E r = E a * a / r ∧ E r ≤ E a) ∧ C' = 4 * π * ε * a * b / (b - a) ∧ C'' = 4 * π * ε * a := by
  refine ⟨⟨(koaks hε hl ha hab h).2.2.2 hQ.ne', fun r hr => ⟨by rw [(koaks_max hε hl ha hab h).1 r hr, mul_div_assoc], ?_⟩⟩,
    (krogelni hε ha hab h').2.2 hQ.ne', (osamljena hε ha h'').2.2 hQ.ne'⟩
  rcases hr.1.eq_or_lt with rfl | t
  · exact le_rfl
  · exact ((najvecje hε hl ha hab hQ h).1 r t hr.2).le
example := povzetek_oblik one_pos one_pos one_pos one_lt_two one_pos (kond_je 1 1 (valj_ne one_pos one_pos)) (kond_je 1 1 (krogla_ne one_pos)) (osamljena_je one_pos one_pos one_ne_zero)
/-- Povzetek vezav: večja napetost na manjši kapacitivnosti; pri povezavi nabitih se naboj ohrani, energija pa se zmanjša, če napetosti nista enaki.
trditev: UNI-ULFE-OE1/kapacitivnost#povzetek-povezava
besedilo: »Kapacitivni delilnik: večja napetost na manjši kapacitivnosti. Pri povezovanju nabitih kondenzatorjev se ohrani naboj, energija pa ne.« -/
theorem povzetek_povezava {C₁ C₂ Q V₁ V₂ V Cn U₁ U₂ U : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (hV : 0 < V) (hz : Zap C₁ C₂ Q V₁ V₂ V Cn)
    (h : Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U) (hU : U₁ ≠ U₂) : (V₁ > V₂ ↔ C₁ < C₂) ∧ C₁ * U + C₂ * U = C₁ * U₁ + C₂ * U₂ ∧
      energija (C₁ * U) C₁ + energija (C₂ * U) C₂ < energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ := by
  refine ⟨vecja_napetost h1 h2 hV hz, h.symm, ?_⟩
  rw [en_CU h1.ne', en_CU h2.ne', en_CU h1.ne', en_CU h2.ne', (povezi h1 h2).1 h, ← sub_pos]
  have e : 1 / 2 * C₁ * U₁ ^ 2 + 1 / 2 * C₂ * U₂ ^ 2 - (1 / 2 * C₁ * ((C₁ * U₁ + C₂ * U₂) / (C₁ + C₂)) ^ 2 +
      1 / 2 * C₂ * ((C₁ * U₁ + C₂ * U₂) / (C₁ + C₂)) ^ 2) = C₁ * C₂ * (U₁ - U₂) ^ 2 / (2 * (C₁ + C₂)) := by field_simp; ring
  rw [e]; have := sub_ne_zero.2 hU; positivity
example := povzetek_povezava (C₁ := 2) (C₂ := 2) (V := 10) (by norm_num) (by norm_num) (by norm_num) (zap_je (by norm_num) (by norm_num) 10) pov1 (by norm_num)
/-- Povzetek energije: W iz dela pri polnjenju, gostota iz ploščatega kondenzatorja.
trditev: UNI-ULFE-OE1/kapacitivnost#povzetek-energija
besedilo: »$W = \frac{1}{2}CU^2$, gostota $w = \frac{1}{2}ED = \frac{1}{2}\varepsilon E^2$.« -/
theorem povzetek_energija {ε S d Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hQ : Q ≠ 0) (h : Kond (fun _ => S) ε 0 d Q D E U C) :
    energija Q C = 1 / 2 * C * U ^ 2 ∧ ∀ x ∈ Set.Icc 0 d, energija Q C / (S * d) = 1 / 2 * E x * D x ∧ 1 / 2 * E x * D x = 1 / 2 * ε * E x ^ 2 :=
  ⟨(dvo_en hQ h.kapac).1, fun _ hx => gostota hε hS hd hQ h hx⟩
example := povzetek_energija (by norm_num) (by norm_num) (by norm_num) (by norm_num) pl1
/-- Integral gostote w = ½ED po prostoru med elektrodama da W = ½CU² za vsako obliko A.
trditev: UNI-ULFE-OE1/kapacitivnost#energija-polja
besedilo: »$W = \frac{1}{2}CU^2$ in $w = \frac{1}{2}ED$ ter dokaz, da integral $w$ po prostoru da $W$« -/
theorem energija_polja {A : ℝ → ℝ} {ε a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hab : a ≤ b) (hA : ∀ r ∈ Set.Icc a b, A r ≠ 0) (hQ : Q ≠ 0)
    (h : Kond A ε a b Q D E U C) : energija Q C = 1 / 2 * C * U ^ 2 ∧ ∫ r in a..b, 1 / 2 * E r * D r * A r = energija Q C := by
  refine ⟨(dvo_en hQ h.kapac).1, ?_⟩
  rw [en, ← polje_en hε hab hA hQ h, energijaPolja]
  refine intervalIntegral.integral_congr fun r hr => ?_
  rw [Set.uIcc_of_le hab] at hr
  simp only [h.snov r hr]; field_simp
example := energija_polja (by norm_num) one_le_two (krogla_ne one_pos) (by norm_num) kr1

/-! ## Naloga 1: najugodnejši polmer notranjega vodnika -/
/-- pomozno -/
theorem meja_U {ε l a b Q U C Ed : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) : E a = Ed ↔ U = Ed * a * log (b / a) := by
  have hL := lnp ha hab
  rw [(koaks_max hε hl ha hab h).2, div_eq_iff (by positivity), mul_assoc]
/-- Korak 1: največja dopustna napetost je pri vsaki dielektričnosti ε enaka.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-1
besedilo: »$E(a) = \frac{U}{a\ln(b/a)}$. Pogoj $E(a) = E_{\text{dop}}$ da $U_{\max}(a) = E_{\text{dop}}\,a\ln(b/a)$. Dielektričnost se pokrajša.« -/
theorem optimum_1 {ε l a b Q U C Ed : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) :
    E a = U / (a * log (b / a)) ∧ (E a = Ed ↔ U = Ed * a * log (b / a)) := ⟨(koaks_max hε hl ha hab h).2, meja_U hε hl ha hab h⟩
example := optimum_1 (Ed := 3) two_pos (by norm_num) one_pos one_lt_two kx1
/-- Korak 2: odvod največje napetosti in njegova ničla.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-2
besedilo: »Odvod po $a$: $\frac{\mathrm{d}U_{\max}}{\mathrm{d}a} = E_{\text{dop}}\left[\ln(b/a) - 1\right]$. Ničla je pri $\ln(b/a) = 1$, torej $a = b/e$.« -/
theorem optimum_2 {Ed a b : ℝ} (hE : 0 < Ed) (ha : 0 < a) (hb : 0 < b) : HasDerivAt (fun a => Ed * a * log (b / a)) (Ed * (log (b / a) - 1)) a ∧
    (Ed * (log (b / a) - 1) = 0 ↔ log (b / a) = 1) ∧ (log (b / a) = 1 ↔ a = b / exp 1) := by
  refine ⟨?_, ?_, ?_⟩
  · have h1 : HasDerivAt (fun a => b / a) (-b / a ^ 2) a := ((hasDerivAt_inv ha.ne').const_mul b).congr_deriv (by ring)
    have h2 := ((hasDerivAt_id a).const_mul Ed).mul (h1.log (by positivity))
    refine h2.congr_deriv ?_
    simp only [id]; field_simp; ring
  · rw [mul_eq_zero, sub_eq_zero, or_iff_right hE.ne']
  · rw [← exp_eq_exp, exp_log (by positivity), div_eq_iff ha.ne', eq_div_iff (exp_pos 1).ne', mul_comm a, eq_comm]
example := optimum_2 (Ed := 1) (a := 1) (b := 2) one_pos one_pos two_pos
/-- pomozno -/
theorem odv_znak {Ed a b : ℝ} (hE : 0 < Ed) (ha : 0 < a) (hb : 0 < b) : (0 < Ed * (log (b / a) - 1) ↔ a < b / exp 1) ∧ (Ed * (log (b / a) - 1) < 0 ↔ b / exp 1 < a) := by
  have hp := exp_pos 1
  constructor
  · rw [mul_pos_iff_of_pos_left hE, sub_pos, lt_log_iff_exp_lt (by positivity), lt_div_iff₀ ha, lt_div_iff₀ hp, mul_comm]
  · rw [← mul_zero Ed, mul_lt_mul_iff_right₀ hE, sub_neg, log_lt_iff_lt_exp (by positivity), div_lt_iff₀ ha, div_lt_iff₀ hp, mul_comm]
/-- Korak 3: predznak odvoda in maksimum na (0, b).
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-3
besedilo: »Za $a < b/e$ je odvod pozitiven, za $a > b/e$ negativen, zato je to maksimum.« -/
theorem optimum_3 {Ed b : ℝ} (hE : 0 < Ed) (hb : 0 < b) : (∀ a, 0 < a → a < b / exp 1 → 0 < Ed * (log (b / a) - 1)) ∧ (∀ a, b / exp 1 < a → Ed * (log (b / a) - 1) < 0) ∧
    b / exp 1 ∈ Set.Ioo 0 b ∧ IsMaxOn (fun a => Ed * a * log (b / a)) (Set.Ioo 0 b) (b / exp 1) := by
  have hp := exp_pos 1
  have he : (1 : ℝ) < exp 1 := by have := exp_one_gt_d9; linarith
  refine ⟨fun a ha h => (odv_znak hE ha hb).1.2 h, fun a h => (odv_znak hE (lt_trans (by positivity) h) hb).2.2 h, ⟨by positivity, div_lt_self hb he⟩, fun a ha => ?_⟩
  have ha0 := ha.1
  have k := log_le_sub_one_of_pos (x := b / a / exp 1) (by positivity)
  rw [log_div (by positivity) hp.ne', log_exp] at k
  have k' : log (b / a) ≤ b / a / exp 1 := by linarith
  show Ed * a * log (b / a) ≤ Ed * (b / exp 1) * log (b / (b / exp 1))
  rw [show b / (b / exp 1) = exp 1 by field_simp, log_exp, mul_one]
  calc Ed * a * log (b / a) ≤ Ed * a * (b / a / exp 1) := mul_le_mul_of_nonneg_left k' (by positivity)
    _ = Ed * (b / exp 1) := by field_simp
example := (optimum_3 (Ed := 1) (b := 3) one_pos (by norm_num)).1 1 one_pos (by have := exp_one_lt_d9; rw [lt_div_iff₀ (exp_pos 1)]; linarith)
example := (optimum_3 (Ed := 1) (b := 1) one_pos (by norm_num)).2.1 1 (by have := exp_one_gt_d9; rw [div_lt_iff₀ (exp_pos 1)]; linarith)
/-- Najugodnejši polmer a = 8,0/e mm. -/
noncomputable def aopt : ℝ := 8.0e-3 / exp 1
/-- pomozno -/
theorem aopt_med : 2.9430e-3 < aopt ∧ aopt < 2.9431e-3 := by
  have p := exp_one_gt_d9; have q := exp_one_lt_d9
  unfold aopt
  constructor
  · rw [lt_div_iff₀ (exp_pos 1)]; norm_num at *; linarith
  · rw [div_lt_iff₀ (exp_pos 1)]; norm_num at *; linarith
/-- pomozno -/
theorem aopt_ln : log (8.0e-3 / aopt) = 1 := by
  unfold aopt; rw [show (8.0e-3 : ℝ) / (8.0e-3 / exp 1) = exp 1 by field_simp, log_exp]
/-- pomozno -/
theorem aopt_ab : 0 < aopt ∧ aopt < 8.0e-3 := by have := aopt_med; constructor <;> norm_num at * <;> linarith
/-- 1 m kabla iz naloge z notranjim polmerom a: b = 8,0 mm, polietilen ε_r = 2,3. -/
abbrev Pe (a Q : ℝ) (D E : ℝ → ℝ) (U C : ℝ) : Prop := Kond (valj 1) (2.3 * eps0) a 8.0e-3 Q D E U C
/-- pomozno -/
theorem pe_je {a : ℝ} (ha : 0 < a) (hab : a < 8.0e-3) : Pe a (2 * π * (2.3 * eps0) * 1 / log (8.0e-3 / a) * (10e6 * a * log (8.0e-3 / a)))
      (fun r => 2.3 * eps0 * (10e6 * a * log (8.0e-3 / a) / log (8.0e-3 / a) * (1 / r))) (fun r => 10e6 * a * log (8.0e-3 / a) / log (8.0e-3 / a) * (1 / r))
      (10e6 * a * log (8.0e-3 / a)) (2 * π * (2.3 * eps0) * 1 / log (8.0e-3 / a)) :=
  koaks_je (mul_pos (by norm_num) e0p) ha hab (by have := lnp ha hab; positivity)
/-- pomozno -/
theorem pe_E {a : ℝ} (ha : 0 < a) (hab : a < 8.0e-3) : (fun r : ℝ => 10e6 * a * log (8.0e-3 / a) / log (8.0e-3 / a) * (1 / r)) a = 10e6 := by
  have := lnp ha hab; field_simp
/-- pomozno -/
theorem pe_U {a Q U C : ℝ} {D E : ℝ → ℝ} (ha : 0 < a) (hab : a < 8.0e-3) (h : Pe a Q D E U C) (hE : E a = 10e6) : U = 10e6 * a * log (8.0e-3 / a) :=
  (meja_U (mul_pos (by norm_num) e0p) one_pos ha hab h).1 hE
/-- Korak 4: optimalni polmer in napetost, pri kateri je E(a) = E_dop.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-4
besedilo: »$a = 8{,}0/e\,\mathrm{mm} \approx 2{,}94\,\mathrm{mm}$; ker je $\ln(b/a) = 1$, je $U_{\max} = E_{\text{dop}}\,a \approx 10^7 \cdot 2{,}943 \cdot 10^{-3}\,\mathrm{V} \approx 29{,}4\,\mathrm{kV}$.« -/
theorem optimum_4 {Q U C : ℝ} {D E : ℝ → ℝ} (h : Pe aopt Q D E U C) (hE : E aopt = 10e6) :
    |aopt - 2.94e-3| < 0.005e-3 ∧ log (8.0e-3 / aopt) = 1 ∧ U = 10e6 * aopt ∧ |aopt - 2.943e-3| < 0.0005e-3 ∧ |U - 29.4e3| < 0.05e3 := by
  have u := pe_U aopt_ab.1 aopt_ab.2 h hE
  rw [aopt_ln, mul_one] at u
  obtain ⟨a, b⟩ := aopt_med
  refine ⟨?_, aopt_ln, u, ?_, ?_⟩
  · apply med <;> norm_num at * <;> linarith
  · apply med <;> norm_num at * <;> linarith
  · rw [u]; apply med <;> norm_num at * <;> linarith
example := optimum_4 (pe_je aopt_ab.1 aopt_ab.2) (pe_E aopt_ab.1 aopt_ab.2)
/-- Korak 5 (b): dopustna napetost pri a = 1,0 mm in 2,0 mm.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-5
besedilo: »(b) $a = 1{,}0\,\mathrm{mm}$: $U = 10^7 \cdot 10^{-3}\ln 8\,\mathrm{V} \approx 20{,}8\,\mathrm{kV}$; $a = 2{,}0\,\mathrm{mm}$: $U = 10^7 \cdot 2 \cdot 10^{-3}\ln 4\,\mathrm{V} \approx 27{,}7\,\mathrm{kV}$« -/
theorem optimum_5 {Q₁ U₁ C₁ Q₂ U₂ C₂ : ℝ} {D₁ E₁ D₂ E₂ : ℝ → ℝ} (h₁ : Pe 1.0e-3 Q₁ D₁ E₁ U₁ C₁) (hE₁ : E₁ 1.0e-3 = 10e6) (h₂ : Pe 2.0e-3 Q₂ D₂ E₂ U₂ C₂)
    (hE₂ : E₂ 2.0e-3 = 10e6) : U₁ = 1e7 * 1e-3 * log 8 ∧ |U₁ - 20.8e3| < 0.05e3 ∧ U₂ = 1e7 * (2 * 1e-3) * log 4 ∧ |U₂ - 27.7e3| < 0.05e3 := by
  have u1 := pe_U (by norm_num) (by norm_num) h₁ hE₁
  have u2 := pe_U (by norm_num) (by norm_num) h₂ hE₂
  rw [show (8.0e-3 / 1.0e-3 : ℝ) = 8 by norm_num] at u1
  rw [show (8.0e-3 / 2.0e-3 : ℝ) = 4 by norm_num] at u2
  obtain ⟨a, b⟩ := ln2
  refine ⟨by rw [u1]; norm_num, ?_, by rw [u2]; norm_num, ?_⟩
  · rw [u1, ln8]; apply med <;> norm_num at * <;> linarith
  · rw [u2, ln4]; apply med <;> norm_num at * <;> linarith
example := optimum_5 (pe_je (a := 1.0e-3) (by norm_num) (by norm_num)) (pe_E (by norm_num) (by norm_num)) (pe_je (a := 2.0e-3) (by norm_num) (by norm_num))
  (pe_E (by norm_num) (by norm_num))
/-- pomozno -/
theorem pe_opt {Q U C : ℝ} {D E : ℝ → ℝ} (h : Pe aopt Q D E U C) (hE : E aopt = 10e6) : C = 2 * π * eps0 * 2.3 ∧ |C - 128e-12| < 0.5e-12 ∧ energija Q C = 1 / 2 * C * U ^ 2 ∧
    0.055 < energija Q C ∧ energija Q C < 0.0555 := by
  have hu := (optimum_4 h hE).2.2.1
  have hU : U ≠ 0 := by rw [hu]; have := aopt_ab.1; positivity
  have k := koaks (mul_pos (by norm_num) e0p) one_pos aopt_ab.1 aopt_ab.2 h
  rw [aopt_ln] at k
  have hQ : Q ≠ 0 := by rw [k.2.2.1]; have := e0p; have := pi_pos; positivity
  have c : C = 2 * π * eps0 * 2.3 := by rw [k.2.2.2 hQ]; ring
  obtain ⟨p, q⟩ := pim; obtain ⟨a, b⟩ := aopt_med
  have m := zmnozek (by norm_num) (by norm_num) a b a b
  have n := zmnozek (by norm_num) (by norm_num) p q m.1 m.2
  have w := (dvo_en hQ h.kapac).1
  refine ⟨c, by rw [c]; unfold eps0; apply med <;> norm_num at * <;> linarith, w, ?_, ?_⟩ <;>
    rw [w, c, hu, show 1 / 2 * (2 * π * eps0 * 2.3) * (10e6 * aopt) ^ 2 = 2.3 * 10e6 * 10e6 * eps0 * (π * (aopt * aopt)) by ring] <;> unfold eps0 <;>
    norm_num at n ⊢ <;> linarith [n.1, n.2]
/-- Korak 6 (c).
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-6
besedilo: »(c) Pri $\ln(b/a) = 1$ je $C' = 2\pi\varepsilon_0\varepsilon_r \approx 2\pi \cdot 8{,}854 \cdot 10^{-12} \cdot 2{,}3\,\mathrm{F/m} \approx 128\,\mathrm{pF/m}$.« -/
theorem optimum_6 {Q U C : ℝ} {D E : ℝ → ℝ} (h : Pe aopt Q D E U C) (hE : E aopt = 10e6) : log (8.0e-3 / aopt) = 1 ∧ C = 2 * π * eps0 * 2.3 ∧ |C - 128e-12| < 0.5e-12 :=
  ⟨aopt_ln, (pe_opt h hE).1, (pe_opt h hE).2.1⟩
example := optimum_6 (pe_je aopt_ab.1 aopt_ab.2) (pe_E aopt_ab.1 aopt_ab.2)
/-- Korak 7.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-7
besedilo: »$W' = \frac{1}{2} \cdot 128 \cdot 10^{-12} \cdot (29{,}43 \cdot 10^3)^2\,\mathrm{J/m} \approx 0{,}055\,\mathrm{J/m}$.« -/
theorem optimum_7 {Q U C : ℝ} {D E : ℝ → ℝ} (h : Pe aopt Q D E U C) (hE : E aopt = 10e6) :
    energija Q C = 1 / 2 * C * U ^ 2 ∧ |C - 128e-12| < 0.5e-12 ∧ |U - 29.43e3| < 0.005e3 ∧ |energija Q C - 0.055| < 0.0005 := by
  obtain ⟨-, c, w, a, b⟩ := pe_opt h hE
  obtain ⟨p, q⟩ := aopt_med
  refine ⟨w, c, ?_, by apply med <;> linarith⟩
  rw [(optimum_4 h hE).2.2.1]; apply med <;> norm_num at * <;> linarith
example := optimum_7 (pe_je aopt_ab.1 aopt_ab.2) (pe_E aopt_ab.1 aopt_ab.2)
/-- Odgovor.
trditev: UNI-ULFE-OE1/kapacitivnost#optimum-odgovor
besedilo: »Odgovor: $a = b/e \approx 2{,}9\,\mathrm{mm}$, kabel prenese okoli $29\,\mathrm{kV}$ (pri $1\,\mathrm{mm}$ le $21\,\mathrm{kV}$, pri $2\,\mathrm{mm}$ $28\,\mathrm{kV}$); $C' \approx 128\,\mathrm{pF/m}$, $W' \approx 55\,\mathrm{mJ/m}$.« -/
theorem optimum_8 {Q U C Q₁ U₁ C₁ Q₂ U₂ C₂ : ℝ} {D E D₁ E₁ D₂ E₂ : ℝ → ℝ} (h : Pe aopt Q D E U C) (hE : E aopt = 10e6) (h₁ : Pe 1.0e-3 Q₁ D₁ E₁ U₁ C₁) (hE₁ : E₁ 1.0e-3 = 10e6)
    (h₂ : Pe 2.0e-3 Q₂ D₂ E₂ U₂ C₂) (hE₂ : E₂ 2.0e-3 = 10e6) : |aopt - 2.9e-3| < 0.05e-3 ∧ |U - 29e3| < 0.5e3 ∧ |U₁ - 21e3| < 0.5e3 ∧ |U₂ - 28e3| < 0.5e3 ∧
      |C - 128e-12| < 0.5e-12 ∧ |energija Q C - 55e-3| < 0.5e-3 := by
  obtain ⟨-, c, w, a, b⟩ := pe_opt h hE
  obtain ⟨p, q⟩ := aopt_med
  have k := optimum_5 h₁ hE₁ h₂ hE₂
  have k1 := abs_lt.1 k.2.1; have k2 := abs_lt.1 k.2.2.2
  refine ⟨?_, ?_, ?_, ?_, c, ?_⟩
  · apply med <;> norm_num at * <;> linarith
  · rw [(optimum_4 h hE).2.2.1]; apply med <;> norm_num at * <;> linarith
  · apply med <;> norm_num at k1 ⊢ <;> linarith [k1.1, k1.2]
  · apply med <;> norm_num at k2 ⊢ <;> linarith [k2.1, k2.2]
  · apply med <;> norm_num <;> linarith
example := optimum_8 (pe_je aopt_ab.1 aopt_ab.2) (pe_E aopt_ab.1 aopt_ab.2) (pe_je (a := 1.0e-3) (by norm_num) (by norm_num)) (pe_E (by norm_num) (by norm_num))
  (pe_je (a := 2.0e-3) (by norm_num) (by norm_num)) (pe_E (by norm_num) (by norm_num))

/-! ## Naloga 2: energija polja v koaksialnem kondenzatorju -/
/-- Korak 3.
trditev: UNI-ULFE-OE1/kapacitivnost#energija-3
besedilo: »$E = \frac{Q}{2\pi\varepsilon l r}$ (linearnost), $U = \int_a^b E\,\mathrm{d}r = \frac{Q}{2\pi\varepsilon l}\ln\frac{b}{a}$, zato $C = \frac{2\pi\varepsilon l}{\ln(b/a)}$.« -/
theorem energija_3 {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond (valj l) ε a b Q D E U C) :
    (∀ r ∈ Set.Icc a b, E r = Q / (2 * π * ε * l * r)) ∧ (U = ∫ r in a..b, E r) ∧ U = Q / (2 * π * ε * l) * log (b / a) ∧ C = 2 * π * ε * l / log (b / a) :=
  have k := koaks hε hl ha hab h
  ⟨fun r hr => (k.1 r hr).2, h.napetost, k.2.1, k.2.2.2 hQ⟩
example := energija_3 two_pos (by norm_num) one_pos one_lt_two kx1Q kx1
/-- Korak 4: prostornina valja V(r) = πr²l ima odvod 2πrl; gostota krat 2πrl je energija lupine na dr.
trditev: UNI-ULFE-OE1/kapacitivnost#energija-4
besedilo: »tanka valjasta lupina s polmerom $r$ in debelino $\mathrm{d}r$ ima prostornino $2\pi r l\,\mathrm{d}r$, zato $\mathrm{d}W = \frac{1}{2}\varepsilon\frac{Q^2}{4\pi^2\varepsilon^2 l^2 r^2} \cdot 2\pi r l\,\mathrm{d}r = \frac{Q^2}{4\pi\varepsilon l}\frac{\mathrm{d}r}{r}$.« -/
theorem energija_4 {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) {r : ℝ} (hr : r ∈ Set.Icc a b) :
    HasDerivAt (fun r => π * r ^ 2 * l) (2 * π * r * l) r ∧ 1 / 2 * ε * E r ^ 2 * (2 * π * r * l) = 1 / 2 * ε * (Q ^ 2 / (4 * π ^ 2 * ε ^ 2 * l ^ 2 * r ^ 2)) * (2 * π * r * l) ∧
      1 / 2 * ε * (Q ^ 2 / (4 * π ^ 2 * ε ^ 2 * l ^ 2 * r ^ 2)) * (2 * π * r * l) = Q ^ 2 / (4 * π * ε * l) * (1 / r) := by
  have hr0 := ha.trans_le hr.1; have := pi_pos
  refine ⟨(((hasDerivAt_pow 2 r).const_mul π).mul_const l).congr_deriv (by push_cast; ring), ?_, ?_⟩
  · rw [((koaks hε hl ha hab h).1 r hr).2]; congr 2; ring
  · field_simp
example := energija_4 two_pos (by norm_num) one_pos one_lt_two kx1 (r := 1) ⟨le_rfl, one_le_two⟩
/-- pomozno -/
theorem en_do {ε l a b c Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (h : Kond (valj l) ε a b Q D E U C) (h1 : a ≤ c) (h2 : c ≤ b) :
    energijaPolja (valj l) ε a c E = Q ^ 2 / (4 * π * ε * l) * log (c / a) := by
  rw [← integral_one_div_of_pos ha (ha.trans_le h1), ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun r hr => ?_
  rw [Set.uIcc_of_le h1] at hr
  have k := energija_4 hε hl ha hab h (r := r) ⟨hr.1, hr.2.trans h2⟩
  exact k.2.1.trans k.2.2
/-- Korak 5.
trditev: UNI-ULFE-OE1/kapacitivnost#energija-5
besedilo: »Integral od $a$ do $b$: $W = \frac{Q^2}{4\pi\varepsilon l}\ln\frac{b}{a} = \frac{Q^2}{2} \cdot \frac{\ln(b/a)}{2\pi\varepsilon l} = \frac{Q^2}{2C}$.« -/
theorem energija_5 {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond (valj l) ε a b Q D E U C) :
    energijaPolja (valj l) ε a b E = Q ^ 2 / (4 * π * ε * l) * log (b / a) ∧ Q ^ 2 / (4 * π * ε * l) * log (b / a) = Q ^ 2 / 2 * (log (b / a) / (2 * π * ε * l)) ∧
      Q ^ 2 / 2 * (log (b / a) / (2 * π * ε * l)) = Q ^ 2 / (2 * C) := by
  have hL := lnp ha hab; have := pi_pos
  refine ⟨en_do hε hl ha hab h hab.le le_rfl, by field_simp; norm_num, ?_⟩
  rw [(koaks hε hl ha hab h).2.2.2 hQ]; field_simp
example := energija_5 two_pos (by norm_num) one_pos one_lt_two kx1Q kx1
/-- Sklep: energija polja je enaka delu pri polnjenju, polovica je med a in √(ab).
trditev: UNI-ULFE-OE1/kapacitivnost#energija-6
besedilo: »Sklep: energija, ki jo dobimo iz dela pri polnjenju, je v celoti shranjena v polju; polovica je v plasti od $a$ do $\sqrt{ab}$.« -/
theorem energija_6 {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : Q ≠ 0) (h : Kond (valj l) ε a b Q D E U C) :
    energijaPolja (valj l) ε a b E = energija Q C ∧ energijaPolja (valj l) ε a (√(a * b)) E = 1 / 2 * energijaPolja (valj l) ε a b E := by
  have hb := ha.trans hab
  have h1 : a ≤ √(a * b) := le_sqrt_of_sq_le (by nlinarith)
  have h2 : √(a * b) ≤ b := sqrt_le_iff.2 ⟨hb.le, by nlinarith⟩
  refine ⟨by rw [en]; exact polje_en hε hab.le (valj_ne ha hl) hQ h, ?_⟩
  rw [en_do hε hl ha hab h h1 h2, en_do hε hl ha hab h hab.le le_rfl, log_div (by positivity) ha.ne', log_div hb.ne' ha.ne', log_sqrt (by positivity), log_mul ha.ne' hb.ne']
  ring
example := energija_6 two_pos (by norm_num) one_pos one_lt_two kx1Q kx1

/-! ## Naloga 3: povezava nabitih kondenzatorjev -/
/-- C₁ = 2,0 µF pri 300 V in C₂ = 4,0 µF pri 100 V; s = 1 pomeni plusa skupaj, s = −1 plus na minus. -/
abbrev Nab (s U : ℝ) : Prop := Povezava 2.0e-6 4.0e-6 (2.0e-6 * 300) (s * (4.0e-6 * 100)) U
/-- Energija obeh kondenzatorjev pred povezavo in po njej. -/
noncomputable def Wpred : ℝ := energija (2.0e-6 * 300) 2.0e-6 + energija (4.0e-6 * 100) 4.0e-6
/-- Energija po povezavi na skupno napetost U. -/
noncomputable def Wpo (U : ℝ) : ℝ := energija (2.0e-6 * U) 2.0e-6 + energija (4.0e-6 * U) 4.0e-6
/-- pomozno -/
theorem nab_U {s U : ℝ} : Nab s U ↔ U = (600 + s * 400) / 6 := by
  rw [Nab, povezi (by norm_num) (by norm_num), show (2.0e-6 * 300 + s * (4.0e-6 * 100)) / (2.0e-6 + 4.0e-6) = (600 + s * 400) / 6 by norm_num; ring]
/-- pomozno -/
theorem Wpred_je : Wpred = 0.11 := by unfold Wpred; rw [en, en]; norm_num
/-- pomozno -/
theorem Wpo_je (U : ℝ) : Wpo U = 1 / 2 * 6e-6 * U ^ 2 := by unfold Wpo; rw [en_CU (by norm_num), en_CU (by norm_num), ← add_mul]; norm_num
/-- pomozno -/
theorem nab_a : Nab 1 (500 / 3) := nab_U.2 (by norm_num)
/-- pomozno -/
theorem nab_b : Nab (-1) (100 / 3) := nab_U.2 (by norm_num)
/-- Korak 1 (a).
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-1
besedilo: »(a) Naboj na otoku: $Q = C_1U_1 + C_2U_2 = 600\,\mu\mathrm{C} + 400\,\mu\mathrm{C} = 1000\,\mu\mathrm{C}$; $U = \frac{1000}{6{,}0}\,\mathrm{V} \approx 167\,\mathrm{V}$.« -/
theorem povezava_1 {U : ℝ} (h : Nab 1 U) : (2.0e-6 * 300 + 4.0e-6 * 100 : ℝ) = 600e-6 + 400e-6 ∧ (600e-6 + 400e-6 : ℝ) = 1000e-6 ∧ U = 1000 / 6.0 ∧ |U - 167| < 0.5 := by
  rw [nab_U.1 h]; refine ⟨by norm_num, by norm_num, by norm_num, by apply med <;> norm_num⟩
example := povezava_1 nab_a
/-- Korak 2: energija pred povezavo in po njej, izguba.
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-2
besedilo: »Energija pred: $\frac{1}{2} \cdot 2 \cdot 10^{-6} \cdot 300^2 + \frac{1}{2} \cdot 4 \cdot 10^{-6} \cdot 100^2 = 0{,}11\,\mathrm{J}$. Po: $\frac{1}{2} \cdot 6 \cdot 10^{-6} \cdot 166{,}7^2\,\mathrm{J} \approx 0{,}0833\,\mathrm{J}$. Izguba okoli $26{,}7\,\mathrm{mJ}$.« -/
theorem povezava_2 {U : ℝ} (h : Nab 1 U) : Wpred = 1 / 2 * 2e-6 * 300 ^ 2 + 1 / 2 * 4e-6 * 100 ^ 2 ∧ Wpred = 0.11 ∧ Wpo U = 1 / 2 * 6e-6 * U ^ 2 ∧ |U - 166.7| < 0.05 ∧
    |Wpo U - 0.0833| < 0.00005 ∧ |Wpred - Wpo U - 26.7e-3| < 0.05e-3 := by
  rw [Wpo_je, Wpred_je, nab_U.1 h]
  refine ⟨by norm_num, rfl, rfl, ?_, ?_, ?_⟩ <;> apply med <;> norm_num
example := povezava_2 nab_a
/-- Korak 3 (b): naboja se odštejeta.
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-3
besedilo: »(b) Naboja se odštejeta: $Q = 600\,\mu\mathrm{C} - 400\,\mu\mathrm{C} = 200\,\mu\mathrm{C}$, $U \approx 33{,}3\,\mathrm{V}$; energija po $\frac{1}{2} \cdot 6 \cdot 10^{-6} \cdot 33{,}33^2\,\mathrm{J} \approx 3{,}3\,\mathrm{mJ}$, izguba okoli $107\,\mathrm{mJ}$.« -/
theorem povezava_3 {U : ℝ} (h : Nab (-1) U) : 2.0e-6 * U + 4.0e-6 * U = 600e-6 - 400e-6 ∧ (600e-6 - 400e-6 : ℝ) = 200e-6 ∧ |U - 33.3| < 0.05 ∧ Wpo U = 1 / 2 * 6e-6 * U ^ 2 ∧
    |U - 33.33| < 0.005 ∧ |Wpo U - 3.3e-3| < 0.05e-3 ∧ |Wpred - Wpo U - 107e-3| < 0.5e-3 := by
  rw [Wpo_je, Wpred_je, nab_U.1 h]
  refine ⟨by norm_num, by norm_num, ?_, rfl, ?_, ?_, ?_⟩ <;> apply med <;> norm_num
example := povezava_3 nab_b
/-- pomozno -/
theorem izguba {C₁ C₂ U₁ U₂ U : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (h : Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U) :
    energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * U) C₁ + energija (C₂ * U) C₂) =
      1 / 2 * C₁ * U₁ ^ 2 + 1 / 2 * C₂ * U₂ ^ 2 - (C₁ * U₁ + C₂ * U₂) ^ 2 / (2 * (C₁ + C₂)) ∧
    1 / 2 * C₁ * U₁ ^ 2 + 1 / 2 * C₂ * U₂ ^ 2 - (C₁ * U₁ + C₂ * U₂) ^ 2 / (2 * (C₁ + C₂)) =
      (C₁ * C₂ * U₁ ^ 2 + C₁ * C₂ * U₂ ^ 2 - 2 * C₁ * C₂ * U₁ * U₂) / (2 * (C₁ + C₂)) ∧
    (C₁ * C₂ * U₁ ^ 2 + C₁ * C₂ * U₂ ^ 2 - 2 * C₁ * C₂ * U₁ * U₂) / (2 * (C₁ + C₂)) = C₁ * C₂ * (U₁ - U₂) ^ 2 / (2 * (C₁ + C₂)) := by
  refine ⟨?_, by field_simp; ring, by congr 1; ring⟩
  rw [en_CU h1.ne', en_CU h2.ne', en_CU h1.ne', en_CU h2.ne', (povezi h1 h2).1 h]; field_simp
/-- Korak 4: splošna izguba energije pri enaki polariteti.
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-4
besedilo: »Splošno (enaka polariteta): $\Delta W = \frac{1}{2}C_1U_1^2 + \frac{1}{2}C_2U_2^2 - \frac{(C_1U_1 + C_2U_2)^2}{2(C_1 + C_2)}$.« -/
theorem povezava_4 {C₁ C₂ U₁ U₂ U : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (h : Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U) :
    energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * U) C₁ + energija (C₂ * U) C₂) =
      1 / 2 * C₁ * U₁ ^ 2 + 1 / 2 * C₂ * U₂ ^ 2 - (C₁ * U₁ + C₂ * U₂) ^ 2 / (2 * (C₁ + C₂)) := (izguba h1 h2 h).1
example := povezava_4 two_pos two_pos pov1
/-- Korak 5: na skupnem imenovalcu; pri nasprotni polariteti (naboj −C₂U₂ na otoku) je v obrazcu −U₂.
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-5
besedilo: »Na skupnem imenovalcu $2(C_1 + C_2)$ ostane v števcu $C_1C_2U_1^2 + C_1C_2U_2^2 - 2C_1C_2U_1U_2$, torej $\Delta W = \frac{C_1C_2(U_1 - U_2)^2}{2(C_1 + C_2)} \ge 0$. Pri nasprotni polariteti $U_2$ zamenjamo z $-U_2$.« -/
theorem povezava_5 {C₁ C₂ U₁ U₂ U V : ℝ} (h1 : 0 < C₁) (h2 : 0 < C₂) (h : Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U) (h' : Povezava C₁ C₂ (C₁ * U₁) (-(C₂ * U₂)) V) :
    energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * U) C₁ + energija (C₂ * U) C₂) =
      (C₁ * C₂ * U₁ ^ 2 + C₁ * C₂ * U₂ ^ 2 - 2 * C₁ * C₂ * U₁ * U₂) / (2 * (C₁ + C₂)) ∧
    energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * U) C₁ + energija (C₂ * U) C₂) = C₁ * C₂ * (U₁ - U₂) ^ 2 / (2 * (C₁ + C₂)) ∧
    0 ≤ C₁ * C₂ * (U₁ - U₂) ^ 2 / (2 * (C₁ + C₂)) ∧
    energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * V) C₁ + energija (C₂ * V) C₂) = C₁ * C₂ * (U₁ - -U₂) ^ 2 / (2 * (C₁ + C₂)) := by
  have k := izguba h1 h2 h
  rw [← mul_neg] at h'
  have k' := izguba h1 h2 h'
  refine ⟨k.1.trans k.2.1, (k.1.trans k.2.1).trans k.2.2, by positivity, ?_⟩
  rw [← (k'.1.trans k'.2.1).trans k'.2.2, en_CU h2.ne' U₂, en_CU h2.ne' (-U₂), neg_sq]
example := povezava_5 (C₁ := 2) (C₂ := 2) (U₁ := 6) (U₂ := 2) (U := 4) (V := 2) two_pos two_pos (by unfold Povezava; norm_num) (by unfold Povezava; norm_num)
/-- Korak 6: preizkus s splošnim obrazcem (razlika napetosti 200 V oziroma vsota 400 V).
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-6
besedilo: »Preizkus s formulo: (a) $\frac{8 \cdot 10^{-12} \cdot 200^2}{12 \cdot 10^{-6}}\,\mathrm{J} \approx 26{,}7\,\mathrm{mJ}$, (b) $\frac{8 \cdot 10^{-12} \cdot 400^2}{12 \cdot 10^{-6}}\,\mathrm{J} \approx 107\,\mathrm{mJ}$.« -/
theorem povezava_6 {U V : ℝ} (h : Nab 1 U) (h' : Nab (-1) V) : Wpred - Wpo U = 8e-12 * 200 ^ 2 / 12e-6 ∧ |(8e-12 * 200 ^ 2 / 12e-6 : ℝ) - 26.7e-3| < 0.05e-3 ∧
    Wpred - Wpo V = 8e-12 * 400 ^ 2 / 12e-6 ∧ |(8e-12 * 400 ^ 2 / 12e-6 : ℝ) - 107e-3| < 0.5e-3 := by
  rw [Wpo_je, Wpo_je, Wpred_je, nab_U.1 h, nab_U.1 h']
  refine ⟨by norm_num, by apply med <;> norm_num, by norm_num, by apply med <;> norm_num⟩
example := povezava_6 nab_a nab_b
/-- Odgovor; izguba pri enaki polariteti je nič natanko pri U₁ = U₂ (upor povezave v modelu ne nastopa).
trditev: UNI-ULFE-OE1/kapacitivnost#povezava-odgovor
besedilo: »Odgovor: (a) $167\,\mathrm{V}$, izguba $26{,}7\,\mathrm{mJ}$; (b) $33{,}3\,\mathrm{V}$, izguba $107\,\mathrm{mJ}$. Izguba je nič le pri $U_1 = U_2$« -/
theorem povezava_7 {U V : ℝ} (h : Nab 1 U) (h' : Nab (-1) V) : (|U - 167| < 0.5 ∧ |Wpred - Wpo U - 26.7e-3| < 0.05e-3) ∧ (|V - 33.3| < 0.05 ∧ |Wpred - Wpo V - 107e-3| < 0.5e-3) ∧
    ∀ C₁ C₂ U₁ U₂ U : ℝ, 0 < C₁ → 0 < C₂ → Povezava C₁ C₂ (C₁ * U₁) (C₂ * U₂) U →
      (energija (C₁ * U₁) C₁ + energija (C₂ * U₂) C₂ - (energija (C₁ * U) C₁ + energija (C₂ * U) C₂) = 0 ↔ U₁ = U₂) := by
  refine ⟨⟨(povezava_1 h).2.2.2, (povezava_2 h).2.2.2.2.2⟩, ⟨(povezava_3 h').2.2.1, (povezava_3 h').2.2.2.2.2.2⟩, fun C₁ C₂ U₁ U₂ U h1 h2 k => ?_⟩
  have i := izguba h1 h2 k
  rw [(i.1.trans i.2.1).trans i.2.2, div_eq_zero_iff, or_iff_left (by positivity), mul_eq_zero, or_iff_right (by positivity), pow_eq_zero_iff two_ne_zero, sub_eq_zero]
example := (povezava_7 nab_a nab_b).2.2 2 2 6 0 3 two_pos two_pos pov1

/-! ## Bolj natančno: sila med ploščama -/
/-- Odklopljen kondenzator (stalen Q) z razmikom x: dW/dx = Q²/(2εS).
trditev: UNI-ULFE-OE1/kapacitivnost#sila-1
besedilo: »se energija poveča za $\mathrm{d}W = \frac{Q^2}{2}\,\mathrm{d}\!\left(\frac{x}{\varepsilon S}\right) = \frac{Q^2}{2\varepsilon S}\,\mathrm{d}x$« -/
theorem sila_1 {ε S Q : ℝ} (hε : 0 < ε) (hS : 0 < S) (x : ℝ) : (∀ x, 0 < x → energija Q (ε * S / x) = Q ^ 2 / 2 * (x / (ε * S))) ∧
    HasDerivAt (fun x => Q ^ 2 / 2 * (x / (ε * S))) (Q ^ 2 / (2 * ε * S)) x := by
  refine ⟨fun x hx => by rw [en]; field_simp, ?_⟩
  exact (((hasDerivAt_id x).div_const (ε * S)).const_mul (Q ^ 2 / 2)).congr_deriv (by field_simp)
example := (sila_1 (ε := 1) (S := 1) (Q := 2) one_pos one_pos 3).1 2 two_pos
/-- Sila je odvod energije po razmiku; s poljem E med ploščama je ½εE²S.
trditev: UNI-ULFE-OE1/kapacitivnost#sila-2
besedilo: »$$F = \frac{Q^2}{2\varepsilon S} = \frac{1}{2}\varepsilon E^2 S.$$« -/
theorem sila_2 {ε S d Q U C F : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (h : Kond (fun _ => S) ε 0 d Q D E U C)
    (hF : HasDerivAt (fun x => energija Q (ε * S / x)) F d) {x : ℝ} (hx : x ∈ Set.Icc 0 d) : F = Q ^ 2 / (2 * ε * S) ∧ Q ^ 2 / (2 * ε * S) = 1 / 2 * ε * E x ^ 2 * S := by
  have k := sila_1 (Q := Q) hε hS d
  refine ⟨hF.unique (k.2.congr_of_eventuallyEq ?_), by rw [((plosca hε hS hd h).1 x hx).2.1]; field_simp⟩
  filter_upwards [lt_mem_nhds hd] with y hy using k.1 y hy
/-- pomozno -/
theorem sila_je {ε S Q : ℝ} (hε : 0 < ε) (hS : 0 < S) {d : ℝ} (hd : 0 < d) : HasDerivAt (fun x => energija Q (ε * S / x)) (Q ^ 2 / (2 * ε * S)) d := by
  refine (sila_1 (Q := Q) hε hS d).2.congr_of_eventuallyEq ?_
  filter_upwards [lt_mem_nhds hd] with y hy using (sila_1 hε hS d).1 y hy
example := sila_2 (by norm_num) (by norm_num) (by norm_num) pl1 (sila_je (by norm_num) (by norm_num) (by norm_num)) (x := 1) (by constructor <;> norm_num)
/-- Priključen kondenzator (stalna U): pri razmiku x je C = εS/x, Q = CU, W = ½CU². Delo vira U·dQ/dx = U²·dC/dx = 2·dW/dx (vse negativno), delo zunanje
sile dW/dx − U·dQ/dx = −dW/dx pa je enako sili pri stalnem naboju Q = CU.
trditev: UNI-ULFE-OE1/kapacitivnost#sila-3
besedilo: »Pri priključenem kondenzatorju ($U$ stalen) moramo upoštevati še delo vira: $\mathrm{d}W_\text{vir} = U\,\mathrm{d}Q = U^2\,\mathrm{d}C = 2\,\mathrm{d}W$ (enak predznak, pri razmikanju sta obe negativni). Delo zunanje sile je zato $\mathrm{d}W - \mathrm{d}W_\text{vir} = -\mathrm{d}W$ in sila pride enaka.« -/
theorem sila_3 {ε S U x C' Q' W' : ℝ} (hε : 0 < ε) (hS : 0 < S) (hx : 0 < x) (hU : U ≠ 0) (hC : HasDerivAt (fun x => ε * S / x) C' x) (hQ : HasDerivAt (fun x => ε * S / x * U) Q' x)
    (hW : HasDerivAt (fun x => energija (ε * S / x * U) (ε * S / x)) W' x) : U * Q' = U ^ 2 * C' ∧ U ^ 2 * C' = 2 * W' ∧ (U * Q' < 0 ∧ W' < 0) ∧
      W' - U * Q' = -W' ∧ -W' = (ε * S / x * U) ^ 2 / (2 * ε * S) := by
  have c : HasDerivAt (fun x => ε * S / x) (-(ε * S / x ^ 2)) x := by
    refine (((hasDerivAt_inv hx.ne').const_mul (ε * S)).congr_deriv ?_); ring
  have q := hQ.unique (hC.mul_const U)
  have w : W' = 1 / 2 * U ^ 2 * C' := by
    refine hW.unique ((hC.const_mul (1 / 2 * U ^ 2)).congr_of_eventuallyEq ?_)
    filter_upwards [lt_mem_nhds hx] with y hy
    rw [en_CU (by positivity)]; ring
  have cc := hC.unique c
  have n : C' < 0 := by rw [cc]; exact neg_neg_of_pos (by positivity)
  have u : 0 < U ^ 2 := by positivity
  refine ⟨by rw [q]; ring, by rw [w]; ring, ⟨by rw [q]; nlinarith, by rw [w]; nlinarith⟩, by rw [q, w]; ring, ?_⟩
  rw [w, cc]; field_simp
/-- pomozno -/
theorem c_je {x : ℝ} (hx : x ≠ 0) (c : ℝ) : HasDerivAt (fun x => c / x) (-(c / x ^ 2)) x :=
  ((hasDerivAt_inv hx).const_mul c).congr_deriv (by ring)
/-- pomozno -/
theorem w_je : HasDerivAt (fun x : ℝ => energija (1 * 1 / x * 3) (1 * 1 / x)) (9 / 2 * -(1 / 1 ^ 2)) 1 := by
  refine ((c_je one_ne_zero 1).const_mul (9 / 2)).congr_of_eventuallyEq ?_
  filter_upwards [lt_mem_nhds one_pos] with y hy
  rw [en_CU (by positivity)]; ring
example := sila_3 one_pos one_pos one_pos (U := 3) (by norm_num) (c_je one_ne_zero (1 * 1)) ((c_je one_ne_zero (1 * 1)).mul_const 3) w_je

/-! ## Preveri se -/
/-- Iz Gaussovega zakona E ∝ 1/r, največja vrednost pri r = a.
trditev: UNI-ULFE-OE1/kapacitivnost#potek-polja
besedilo: »Iz $D \cdot 2\pi r l = Q$ sledi $E \propto 1/r$; največja vrednost je pri $r = a$.« -/
theorem potek_polja {ε l a b Q U C : ℝ} {D E : ℝ → ℝ} (hε : 0 < ε) (hl : 0 < l) (ha : 0 < a) (hab : a < b) (hQ : 0 < Q) (h : Kond (valj l) ε a b Q D E U C) :
    (∃ k, ∀ r ∈ Set.Icc a b, E r = k * (1 / r)) ∧ IsMaxOn E (Set.Icc a b) a := by
  refine ⟨⟨E a * a, fun r hr => by rw [(koaks_max hε hl ha hab h).1 r hr]; ring⟩, fun r hr => ?_⟩
  rcases hr.1.eq_or_lt with rfl | t
  · exact le_refl (E a)
  · exact ((najvecje hε hl ha hab hQ h).1 r t hr.2).le
example := potek_polja one_pos one_pos one_pos one_lt_two one_pos (kond_je 1 1 (valj_ne one_pos one_pos))
/-- pomozno -/
theorem ln35 : 1.247 < log 3.5 ∧ log 3.5 < 1.256 := by
  obtain ⟨a, b⟩ := ln2; obtain ⟨c, d⟩ := ln3
  have h1 : log ((2 : ℝ) ^ 9) < log (3.5 ^ 5) := log_lt_log (by norm_num) (by norm_num)
  have h2 : log ((3.5 : ℝ) ^ 7) < log (3 ^ 8) := log_lt_log (by norm_num) (by norm_num)
  rw [log_pow, log_pow] at h1 h2
  norm_num at *; constructor <;> linarith
/-- pomozno -/
theorem kab_med {l a b Q U C : ℝ} {D E : ℝ → ℝ} (hl : 0 < l) (ha : 0 < a) (hb : b / a = 3.5) (hQ : Q ≠ 0) (h : Kond (valj l) (2.3 * eps0) a b Q D E U C) :
    C / l = 2 * π * eps0 * 2.3 / log (b / a) ∧ 101e-12 < C / l ∧ C / l < 103e-12 := by
  have hab : a < b := by rw [div_eq_iff ha.ne'] at hb; rw [hb]; norm_num; linarith
  have e : C / l = 2 * π * eps0 * 2.3 / log (b / a) := by rw [(koaks (mul_pos (by norm_num) e0p) hl ha hab h).2.2.2 hQ]; field_simp
  obtain ⟨p, q⟩ := pim; obtain ⟨u, v⟩ := ln35
  refine ⟨e, ?_, ?_⟩ <;> rw [e, hb]
  · rw [lt_div_iff₀ (by linarith)]; unfold eps0; norm_num at *; linarith
  · rw [div_lt_iff₀ (by linarith)]; unfold eps0; norm_num at *; linarith
/-- Kabel dolžine 100 m: okoli 100 pF/m, skupaj okoli 10 nF (na eno mesto natančno: 102 pF/m in 10,2 nF).
trditev: UNI-ULFE-OE1/kapacitivnost#kapacitivnost-kabla
besedilo: »$C' = 2\pi\varepsilon_0\varepsilon_r/\ln(b/a) \approx 100\,\mathrm{pF/m}$ pri $\varepsilon_r \approx 2{,}3$ in $b/a \approx 3{,}5$, torej $100\,\mathrm{m}$ okoli $10\,\mathrm{nF}$.« -/
theorem kabel_100 {a b Q U C : ℝ} {D E : ℝ → ℝ} (ha : 0 < a) (hb : b / a = 3.5) (hQ : Q ≠ 0) (h : Kond (valj 100) (2.3 * eps0) a b Q D E U C) :
    C / 100 = 2 * π * eps0 * 2.3 / log (b / a) ∧ |C / 100 - 100e-12| < 5e-12 ∧ |C - 10e-9| < 0.5e-9 := by
  obtain ⟨e, p, q⟩ := kab_med (by norm_num) ha hb hQ h
  refine ⟨e, ?_, ?_⟩ <;> apply med <;> norm_num at * <;> linarith
example := kabel_100 (a := 1) (b := 3.5) one_pos (by norm_num) one_ne_zero (kond_je _ 1 (valj_ne one_pos (by norm_num)))
/-- V zraku (ε_r2 = 1) je pri istem D polje ε_r1-krat večje kot v izolaciji.
trditev: UNI-ULFE-OE1/kapacitivnost#zracna-reza
besedilo: »$\varepsilon_1E_1 = \varepsilon_2E_2$; v zraku je $E$ večji« -/
theorem zracna_reza {ε₀ εr D Ei Ez : ℝ} (h0 : 0 < ε₀) (hr : 1 < εr) (hD : 0 < D) (a : Ei = D / (εr * ε₀)) (b : Ez = D / (1 * ε₀)) :
    εr * ε₀ * Ei = 1 * ε₀ * Ez ∧ Ez = εr * Ei ∧ Ez > Ei := by
  have hr0 : 0 < εr := by linarith
  have e : Ez = εr * Ei := by rw [a, b]; field_simp
  have : 0 < Ei := by rw [a]; positivity
  exact ⟨by rw [e]; ring, e, by rw [e]; nlinarith⟩
example := zracna_reza (ε₀ := 1) (εr := 4) (D := 4) (Ei := 1) (Ez := 4) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem senzor {S Q U C : ℝ} {D E : ℝ → ℝ} (hS : 0 < S) (hQ : Q ≠ 0) (h : Kond (fun _ => S) eps0 0 0.10e-3 Q D E U C) (hC : C = 1.0e-9) :
    S = 1.0e-9 * 0.10e-3 / eps0 ∧ |S - 0.0113| < 0.00005 := by
  have := e0p
  have k := (plosca e0p hS (by norm_num) h).2.2 hQ
  rw [hC] at k
  have e : S = 1.0e-9 * 0.10e-3 / eps0 := by rw [k]; field_simp
  exact ⟨e, by rw [e]; unfold eps0; apply med <;> norm_num⟩
/-- pomozno -/
def senzor_je := plosca_je (ε := eps0) (S := 1.0e-9 * 0.10e-3 / eps0) (d := 0.10e-3) e0p (by have := e0p; positivity) (by norm_num) (U := 1) one_ne_zero
/-- pomozno -/
theorem senzor_p : 0 < 1.0e-9 * 0.10e-3 / eps0 ∧ eps0 * (1.0e-9 * 0.10e-3 / eps0) / 0.10e-3 * 1 ≠ 0 ∧ eps0 * (1.0e-9 * 0.10e-3 / eps0) / 0.10e-3 = 1.0e-9 := by
  have := e0p; exact ⟨by positivity, by positivity, by field_simp⟩
/-- Površina plošč za 1,0 nF pri reži 0,10 mm.
trditev: UNI-ULFE-OE1/kapacitivnost#povrsina-senzorja
besedilo: »$S = Cd/\varepsilon_0 = 10^{-9} \cdot 10^{-4}/(8{,}854 \cdot 10^{-12})\,\mathrm{m^2} \approx 0{,}0113\,\mathrm{m^2}$.« -/
theorem povrsina {S Q U C : ℝ} {D E : ℝ → ℝ} (hS : 0 < S) (hQ : Q ≠ 0) (h : Kond (fun _ => S) eps0 0 0.10e-3 Q D E U C) (hC : C = 1.0e-9) :
    S = C * 0.10e-3 / eps0 ∧ S = 1e-9 * 1e-4 / 8.854e-12 ∧ |S - 0.0113| < 0.00005 := by
  have k := senzor hS hQ h hC
  exact ⟨by rw [hC]; exact k.1, by rw [k.1]; unfold eps0; norm_num, k.2⟩
example := povrsina senzor_p.1 senzor_p.2.1 senzor_je senzor_p.2.2
/-- Napačna pretvorba (1 m² = 100 cm²) da 1,1 cm², prava (1 m = 100 cm, torej 10⁴ cm²) pa 113 cm².
trditev: UNI-ULFE-OE1/kapacitivnost#kvadratni-centimetri
besedilo: »Pretvoril si, kot da je $1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$; v resnici je $10^4\,\mathrm{cm^2}$, zato $0{,}0113\,\mathrm{m^2} = 113\,\mathrm{cm^2}$.« -/
theorem kvadratni {S Q U C : ℝ} {D E : ℝ → ℝ} (hS : 0 < S) (hQ : Q ≠ 0) (h : Kond (fun _ => S) eps0 0 0.10e-3 Q D E U C) (hC : C = 1.0e-9) :
    |S * 100 - 1.1| < 0.05 ∧ ((1 / 0.01) ^ 2 : ℝ) = 10 ^ 4 ∧ (0.0113 * 10 ^ 4 : ℝ) = 113 ∧ |S / 0.01 ^ 2 - 113| < 0.5 ∧ S * 100 ≠ S / 0.01 ^ 2 := by
  have k := abs_lt.1 (senzor hS hQ h hC).2
  obtain ⟨p, q⟩ := k
  refine ⟨?_, by norm_num, by norm_num, ?_, ?_⟩
  · apply med <;> norm_num at * <;> linarith
  · apply med <;> norm_num at * <;> linarith
  · intro e; norm_num at *; linarith
example := kvadratni senzor_p.1 senzor_p.2.1 senzor_je senzor_p.2.2
/-- Napetost pade na U₀/2, ostane polovica energije.
trditev: UNI-ULFE-OE1/kapacitivnost#skupna-energija
besedilo: »Napetost je $U_0/2$, skupna energija $2 \cdot \frac{1}{2}C(U_0/2)^2 = \frac{1}{4}CU_0^2$, polovica od $\frac{1}{2}CU_0^2$.« -/
theorem skupna {C U₀ U : ℝ} (hC : 0 < C) (h : Povezava C C (C * U₀) (C * 0) U) : U = U₀ / 2 ∧ energija (C * U) C + energija (C * U) C = 2 * (1 / 2 * C * (U₀ / 2) ^ 2) ∧
    2 * (1 / 2 * C * (U₀ / 2) ^ 2) = 1 / 4 * C * U₀ ^ 2 ∧ 1 / 4 * C * U₀ ^ 2 = 1 / 2 * (1 / 2 * C * U₀ ^ 2) := by
  obtain ⟨a, -, b, c⟩ := pol_energije hC h
  exact ⟨a, b, c, by ring⟩
example := skupna two_pos pov1

end Evklid.Lekcije.UNI_ULFE_OE1.Kapacitivnost
