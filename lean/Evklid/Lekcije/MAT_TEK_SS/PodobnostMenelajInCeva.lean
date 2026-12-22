/-
vir: content/lessons/MAT-TEK-SS/podobnost-menelaj-in-ceva.md
sha256: b2ead60a7974aa664d2266a0883a7d9e20655983857a18cb49a68353fc1bbf3f
Model: ravnina je ℂ, razdalja je `dist`, trikotnik ABC pomeni ¬ Collinear ℝ {A, B, C}. D v notranjosti stranice BC je
`Sbtw ℝ B D C`, D na nosilki BC je D ∈ line[ℝ, B, C], D na podaljšku je D ∉ segment ℝ B C. Premice AD, BE, CF so sočasne:
`Socasne A B C D E F` (obstaja točka na vseh treh). `del B C d` je točka B + d(C − B). `S X Y Z` je ploščina trikotnika.
Merilo 1 : k je razteg z ↦ k·z (vsaka razdalja k-krat večja), ploščina poljubnega lika je Lebesguova mera. Enote (cm, km)
so izpuščene, pri pretvorbah so faktorji zapisani (1 km = 100 000 cm). Dolžine v ulomkih niso predznačene, kot v lekciji.
Ni v Leanu: zgodbe (izlet, koča, proga, obvoznica) kot besedilo in besedila nalog; risbe (dokazana so razmerja točk z risbe);
simulacija; besedilo o menjalnicah in o iskanju ravnovesja s prstom (ravnovesje je dokazano kot težišče mas); navodila za
izbiro izreka in trikotnika; vprašanja kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.PodobnostMenelajInCeva

open Real EuclideanGeometry
open scoped Similar

/-! ## Orodja -/

/-- Točka B + d(C − B) na premici BC. -/
noncomputable def del (B C : ℂ) (d : ℝ) : ℂ := B + d • (C - B)

/-- Premice AD, BE in CF imajo skupno točko. -/
def Socasne (A B C D E F : ℂ) : Prop := ∃ P : ℂ, P ∈ line[ℝ, A, D] ∧ P ∈ line[ℝ, B, E] ∧ P ∈ line[ℝ, C, F]

/-- Determinanta vektorjev. -/
def dd (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- Ploščina trikotnika XYZ. -/
noncomputable def S (X Y Z : ℂ) : ℝ := |dd (Y - X) (Z - X)| / 2

/-- Razdalja iz kvadrata razdalje.
pomozno -/
theorem razd {z w : ℂ} {d : ℝ} (h0 : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq h0]

/-- Točke premice BC so del B C d.
pomozno -/
theorem premica {B C D : ℂ} : D ∈ line[ℝ, B, C] ↔ ∃ d : ℝ, D = del B C d := by
  have h : D = (D - B) +ᵥ B := by rw [vadd_eq_add, sub_add_cancel]
  rw [h, vadd_left_mem_affineSpan_pair, ← h]
  refine exists_congr fun t => ?_
  rw [vsub_eq_sub, eq_sub_iff_add_eq', eq_comm, del]

/-- Razdalji od del B C d do krajišč.
pomozno -/
theorem odseka (B C : ℂ) (d : ℝ) : dist B (del B C d) = |d| * dist B C ∧ dist (del B C d) C = |1 - d| * dist B C := by
  constructor
  · rw [del, dist_comm, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, dist_comm, dist_eq_norm]
  · rw [del, dist_eq_norm, show B + d • (C - B) - C = (1 - d) • (B - C) by module, norm_smul, Real.norm_eq_abs,
      dist_eq_norm]

/-- Razmerje BD/DC za D = del B C d.
pomozno -/
theorem razmerje {B C : ℂ} (h : B ≠ C) (d : ℝ) : dist B (del B C d) / dist (del B C d) C = |d| / |1 - d| := by
  rw [(odseka B C d).1, (odseka B C d).2, mul_div_mul_right _ _ (dist_ne_zero.2 h)]

/-- Razmerje za točko med B in C.
pomozno -/
theorem razmerje' {B C : ℂ} (h : B ≠ C) {d : ℝ} (h0 : 0 < d) (h1 : d < 1) :
    dist B (del B C d) / dist (del B C d) C = d / (1 - d) := by
  rw [razmerje h, abs_of_pos h0, abs_of_pos (by linarith)]

/-- D strogo med B in C.
pomozno -/
theorem vmes {B C D : ℂ} (h : Sbtw ℝ B D C) : B ≠ C ∧ ∃ d : ℝ, 0 < d ∧ d < 1 ∧ D = del B C d := by
  obtain ⟨⟨d, ⟨h0, h1⟩, rfl⟩, hB, hC⟩ := h
  have e : AffineMap.lineMap B C d = del B C d := by rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm, del]
  refine ⟨?_, d, lt_of_le_of_ne h0 (by rintro rfl; exact hB (by simp)),
    lt_of_le_of_ne h1 (by rintro rfl; exact hC (by simp)), e⟩
  rintro rfl
  simp at hB

/-- del B C d je strogo med B in C pri 0 < d < 1.
pomozno -/
theorem del_vmes {B C : ℂ} (h : B ≠ C) {d : ℝ} (h0 : 0 < d) (h1 : d < 1) : Sbtw ℝ B (del B C d) C := by
  have hv : C - B ≠ 0 := sub_ne_zero.2 h.symm
  refine ⟨⟨d, ⟨h0.le, h1.le⟩, by rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm, del]⟩, ?_, ?_⟩
  · intro h2
    rw [del, add_eq_left] at h2
    exact (smul_ne_zero h0.ne' hv) h2
  · intro h2
    have h3 : (1 - d) • (C - B) = 0 := by
      have : (1 - d) • (C - B) = C - del B C d := by rw [del]; module
      rw [this, h2, sub_self]
    exact (smul_ne_zero (by linarith) hv) h3

/-- Tri točke so na premici natanko tedaj, ko je determinanta 0.
pomozno -/
theorem kolin_iff (A B C : ℂ) : Collinear ℝ {A, B, C} ↔ dd (B - A) (C - A) = 0 := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp), dd]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨b, hb⟩ := hv B (by simp)
    obtain ⟨c, hc⟩ := hv C (by simp)
    rw [hb, hc]
    simp only [vadd_eq_add, add_sub_cancel_right, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    ring
  · intro h
    by_cases hBA : B - A = 0
    · refine ⟨C - A, fun p hp => ?_⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨0, by simp⟩
      · exact ⟨0, by simpa using sub_eq_zero.1 hBA⟩
      · exact ⟨1, by simp⟩
    · have hn : (B - A).re ^ 2 + (B - A).im ^ 2 ≠ 0 := by
        intro h0
        apply hBA
        apply Complex.ext
        · rw [Complex.zero_re]; nlinarith [sq_nonneg (B - A).re, sq_nonneg (B - A).im]
        · rw [Complex.zero_im]; nlinarith [sq_nonneg (B - A).re, sq_nonneg (B - A).im]
      refine ⟨B - A, fun p hp => ?_⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨0, by simp⟩
      · exact ⟨1, by simp⟩
      · refine ⟨((B - A).re * (p - A).re + (B - A).im * (p - A).im) / ((B - A).re ^ 2 + (B - A).im ^ 2), ?_⟩
        rw [vadd_eq_add, ← sub_eq_iff_eq_add]
        generalize p - A = c at *
        generalize B - A = b at *
        apply Complex.ext
        · rw [Complex.smul_re, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hn]
          linear_combination (-b.im) * h
        · rw [Complex.smul_im, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hn]
          linear_combination b.re * h

/-- Oglišča trikotnika so različna.
pomozno -/
theorem razlicna {A B C : ℂ} (hn : ¬ Collinear ℝ {A, B, C}) : A ≠ B ∧ B ≠ C ∧ C ≠ A := by
  rw [kolin_iff] at hn
  refine ⟨?_, ?_, ?_⟩ <;> rintro rfl <;> apply hn <;> simp only [dd, sub_self, Complex.zero_re, Complex.zero_im] <;> ring

/-- Koeficienta v bazi u, v sta enolična.
pomozno -/
theorem koef {u v : ℂ} (h : dd u v ≠ 0) {p q r s : ℝ} (e : p • u + q • v = r • u + s • v) : p = r ∧ q = s := by
  have h1 := congrArg Complex.re e
  have h2 := congrArg Complex.im e
  simp only [Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h1 h2
  constructor
  · apply mul_left_cancel₀ h; rw [dd]; linear_combination v.im * h1 - v.re * h2
  · apply mul_left_cancel₀ h; rw [dd]; linear_combination u.re * h2 - u.im * h1

/-- Ceva v deležih d, e, f.
pomozno -/
theorem ceva_del {A B C : ℂ} (hn : ¬ Collinear ℝ {A, B, C}) {d e f : ℝ} (hd0 : 0 < d) (hd1 : d < 1) (he0 : 0 < e)
    (he1 : e < 1) :
    Socasne A B C (del B C d) (del C A e) (del A B f) ↔ d * e * f = (1 - d) * (1 - e) * (1 - f) := by
  rw [kolin_iff] at hn
  constructor
  · rintro ⟨P, h1, h2, h3⟩
    obtain ⟨x, hx⟩ := premica.1 h1
    obtain ⟨y, hy⟩ := premica.1 h2
    obtain ⟨z, hz⟩ := premica.1 h3
    have e1 : P - A = (x * (1 - d)) • (B - A) + (x * d) • (C - A) := by rw [hx]; simp only [del]; module
    have e2 : P - A = (1 - y) • (B - A) + (y * (1 - e)) • (C - A) := by rw [hy]; simp only [del]; module
    have e3 : P - A = (z * f) • (B - A) + (1 - z) • (C - A) := by rw [hz]; simp only [del]; module
    obtain ⟨a1, a2⟩ := koef hn (e1.symm.trans e2)
    obtain ⟨b1, b2⟩ := koef hn (e1.symm.trans e3)
    have E1 : (1 - z) * (1 - d) - z * f * d = 0 := by linear_combination (-(1 - d)) * b2 + d * b1
    have E2 : z * (1 - f + f * e) - e = 0 := by linear_combination (b2 - a2) + (1 - e) * (b1 - a1)
    have hz0 : z ≠ 0 := by rintro rfl; linarith
    have : (d * e * f - (1 - d) * (1 - e) * (1 - f)) * z = 0 := by linear_combination (-(1 - d)) * E2 - e * E1
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h hz0
  · intro G
    have hK : 0 < 1 - e + d * e := by nlinarith
    have hM : 1 - e - d + 2 * (d * e) ≠ 0 := by nlinarith [mul_pos (sub_pos.2 hd1) (sub_pos.2 he1), mul_pos hd0 he0]
    have hf : f * (1 - e - d + 2 * (d * e)) = (1 - d) * (1 - e) := by linear_combination G
    refine ⟨del A (del B C d) ((1 - e) / (1 - e + d * e)), premica.2 ⟨_, rfl⟩,
      premica.2 ⟨d / (1 - e + d * e), ?_⟩, premica.2 ⟨(1 - e - d + 2 * (d * e)) / (1 - e + d * e), ?_⟩⟩
    · have k1 : (1 - e) / (1 - e + d * e) * (1 - d) = 1 - d / (1 - e + d * e) := by field_simp; ring
      have k2 : (1 - e) / (1 - e + d * e) * d = d / (1 - e + d * e) * (1 - e) := by ring
      have l : del A (del B C d) ((1 - e) / (1 - e + d * e)) = A + ((1 - e) / (1 - e + d * e) * (1 - d)) • (B - A) +
        ((1 - e) / (1 - e + d * e) * d) • (C - A) := by simp only [del]; module
      rw [l, k1, k2]; simp only [del]; module
    · have k1 : (1 - e) / (1 - e + d * e) * (1 - d) = (1 - e - d + 2 * (d * e)) / (1 - e + d * e) * f := by
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, mul_comm _ f, hf]; ring
      have k2 : (1 - e) / (1 - e + d * e) * d = 1 - (1 - e - d + 2 * (d * e)) / (1 - e + d * e) := by field_simp; ring
      have l : del A (del B C d) ((1 - e) / (1 - e + d * e)) = A + ((1 - e) / (1 - e + d * e) * (1 - d)) • (B - A) +
        ((1 - e) / (1 - e + d * e) * d) • (C - A) := by simp only [del]; module
      rw [l, k1, k2]; simp only [del]; module

/-- Menelaj v deležih d, e, f (poljubna realna števila).
pomozno -/
theorem menelaj_del {A B C : ℂ} (hn : ¬ Collinear ℝ {A, B, C}) (d e f : ℝ) :
    Collinear ℝ {del B C d, del C A e, del A B f} ↔ d * e * f + (1 - d) * (1 - e) * (1 - f) = 0 := by
  rw [kolin_iff] at hn ⊢
  have h : dd (del C A e - del B C d) (del A B f - del B C d) =
      dd (B - A) (C - A) * (d * e * f + (1 - d) * (1 - e) * (1 - f)) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]
    ring
  rw [h, mul_eq_zero, or_iff_right hn]

/-! ## Podobnost -/

/-- Zemljevid v merilu 1 : k (lekcija: k = 25 000): razdalje so k-krat večje, koti enaki, razmerja razdalj enaka, ploščina
poljubnega lika L je k²-krat večja.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#merilo
besedilo: »Pri merilu $1 : 25\,000$ je vsaka razdalja v naravi $25\,000$-krat daljša kot na papirju, koti pa ostanejo enaki. Taka lika sta **podobna**, število $k = 25\,000$ je **koeficient podobnosti**. Razmerje dveh razdalj je na zemljevidu in v naravi enako. Ploščina pa se poveča $k^2$-krat, saj se raztegneta obe smeri.« -/
theorem merilo (k : ℝ) (hk : 0 < k) :
    (∀ X Y : ℂ, dist (k • X) (k • Y) = k * dist X Y) ∧ (∀ X Y Z : ℂ, ∠ (k • X) (k • Y) (k • Z) = ∠ X Y Z) ∧
    (∀ X Y Z W : ℂ, dist (k • X) (k • Y) / dist (k • Z) (k • W) = dist X Y / dist Z W) ∧
    ∀ L : Set ℂ, MeasureTheory.volume ((fun z : ℂ => k • z) '' L) = ENNReal.ofReal (k ^ 2) * MeasureTheory.volume L := by
  have h1 : ∀ X Y : ℂ, dist (k • X) (k • Y) = k * dist X Y := by
    intro X Y; rw [dist_smul₀, Real.norm_of_nonneg hk.le]
  refine ⟨h1, fun X Y Z => ?_, fun X Y Z W => ?_, fun L => ?_⟩
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, ← smul_sub]
    rw [InnerProductGeometry.angle_smul_smul hk.ne']
  · rw [h1, h1, mul_div_mul_left _ _ hk.ne']
  · have h := MeasureTheory.Measure.addHaar_smul (MeasureTheory.volume : MeasureTheory.Measure ℂ) k L
    rw [Complex.finrank_real_complex, abs_of_pos (by positivity)] at h
    exact h

example := merilo 25000 (by norm_num)

/-! ## Cevov izrek -/

/-- Risba k Cevovemu izreku: A(0; 0), B(6; 0), C(2; 5), D(3,6; 3), E(1,5; 3,75), F(4; 0), vse tri daljice gredo skozi P(3; 2,5).
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#risba-ceva
besedilo: »Zmnožek je $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$.« -/
theorem risba_ceva : dist (6 : ℂ) ⟨3.6, 3⟩ / dist (⟨3.6, 3⟩ : ℂ) ⟨2, 5⟩ = 3 / 2 ∧
    dist (⟨2, 5⟩ : ℂ) ⟨1.5, 3.75⟩ / dist (⟨1.5, 3.75⟩ : ℂ) 0 = 1 / 3 ∧ dist (0 : ℂ) 4 / dist (4 : ℂ) 6 = 2 ∧
    (3 : ℝ) / 2 * (1 / 3) * 2 = 1 ∧
    (⟨3, 2.5⟩ : ℂ) ∈ line[ℝ, (0 : ℂ), ⟨3.6, 3⟩] ∧ (⟨3, 2.5⟩ : ℂ) ∈ line[ℝ, (6 : ℂ), ⟨1.5, 3.75⟩] ∧
    (⟨3, 2.5⟩ : ℂ) ∈ line[ℝ, (⟨2, 5⟩ : ℂ), 4] := by
  have eD : (⟨3.6, 3⟩ : ℂ) = del 6 ⟨2, 5⟩ (3 / 5) := by rw [del]; apply Complex.ext <;> norm_num
  have eE : (⟨1.5, 3.75⟩ : ℂ) = del ⟨2, 5⟩ 0 (1 / 4) := by rw [del]; apply Complex.ext <;> norm_num
  have eF : (4 : ℂ) = del 0 6 (2 / 3) := by rw [del]; apply Complex.ext <;> norm_num
  refine ⟨?_, ?_, ?_, by norm_num, premica.2 ⟨5 / 6, ?_⟩, premica.2 ⟨2 / 3, ?_⟩, premica.2 ⟨1 / 2, ?_⟩⟩
  · rw [eD, razmerje' (by intro h; have := congrArg Complex.re h; norm_num at this) (by norm_num) (by norm_num)]; norm_num
  · rw [eE, razmerje' (by intro h; have := congrArg Complex.re h; norm_num at this) (by norm_num) (by norm_num)]; norm_num
  · rw [eF, razmerje' (by norm_num) (by norm_num) (by norm_num)]; norm_num
  all_goals rw [del]; apply Complex.ext <;> norm_num

/-- Cevov izrek v obe smeri: D, E, F v notranjosti stranic BC, CA, AB.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#ceva
besedilo: »$$\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$$« -/
theorem ceva (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) :
    Socasne A B C D E F ↔ dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 := by
  obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨hCA, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨hAB, f, hf0, hf1, rfl⟩ := vmes hF
  rw [ceva_del hn hd0 hd1 he0 he1, razmerje' hBC hd0 hd1, razmerje' hCA he0 he1, razmerje' hAB hf0 hf1,
    div_mul_div_comm, div_mul_div_comm, div_eq_one_iff_eq]
  exact (mul_pos (mul_pos (sub_pos.2 hd1) (sub_pos.2 he1)) (sub_pos.2 hf1)).ne'

/-- Trikotnik 0, 1, i.
pomozno -/
theorem tri_ok : ¬ Collinear ℝ {(0 : ℂ), 1, Complex.I} := by rw [kolin_iff]; norm_num [dd]

/-- Točke na stranicah trikotnika 0, 1, i.
pomozno -/
theorem tri_tocke (d : ℝ) (h0 : 0 < d) (h1 : d < 1) : Sbtw ℝ (1 : ℂ) (del 1 Complex.I d) Complex.I ∧
    Sbtw ℝ Complex.I (del Complex.I 0 d) 0 ∧ Sbtw ℝ (0 : ℂ) (del 0 1 d) 1 := by
  obtain ⟨h2, h3, h4⟩ := razlicna tri_ok
  exact ⟨del_vmes h3 h0 h1, del_vmes h4 h0 h1, del_vmes h2 h0 h1⟩

example := ceva 0 1 Complex.I _ _ _ tri_ok ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).1)
  ((tri_tocke (1 / 4) (by norm_num) (by norm_num)).2.1) ((tri_tocke (2 / 3) (by norm_num) (by norm_num)).2.2)

/-- Skupna višina: trikotnika AXY in AZW z istim vrhom A in osnovnicama na isti premici BC (A ni na njej) imata isto višino iz A;
ploščini sta v razmerju osnovnic.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#skupna-visina
besedilo: »- **Skupna višina.** Trikotnika z isto višino imata ploščini v enakem razmerju kot osnovnici.« -/
theorem skupna_visina (A B C X Y Z W : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hX : X ∈ line[ℝ, B, C]) (hY : Y ∈ line[ℝ, B, C])
    (hZ : Z ∈ line[ℝ, B, C]) (hW : W ∈ line[ℝ, B, C]) (hZW : Z ≠ W) : S A X Y / S A Z W = dist X Y / dist Z W := by
  obtain ⟨x, rfl⟩ := premica.1 hX
  obtain ⟨y, rfl⟩ := premica.1 hY
  obtain ⟨z, rfl⟩ := premica.1 hZ
  obtain ⟨w, rfl⟩ := premica.1 hW
  have hBC : 0 < dist B C := dist_pos.2 (razlicna hn).2.1
  have hΔ : 0 < |dd (B - A) (C - A)| := abs_pos.2 (by rwa [kolin_iff] at hn)
  have hwz : 0 < |w - z| := abs_pos.2 (by intro h; apply hZW; rw [sub_eq_zero.1 h])
  have hS : ∀ s t : ℝ, S A (del B C s) (del B C t) = |t - s| * |dd (B - A) (C - A)| / 2 := fun s t => by
    rw [S, ← abs_mul]; congr 2
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have hd : ∀ s t : ℝ, dist (del B C s) (del B C t) = |t - s| * dist B C := fun s t => by
    rw [dist_eq_norm, dist_eq_norm, show del B C s - del B C t = (t - s) • (B - C) by simp only [del]; module, norm_smul,
      Real.norm_eq_abs]
  rw [hS, hS, hd, hd]
  field_simp

example := skupna_visina 0 1 Complex.I 1 _ _ Complex.I tri_ok (left_mem_affineSpan_pair ℝ _ _)
  (premica.2 ⟨1 / 3, rfl⟩) (premica.2 ⟨1 / 3, rfl⟩) (right_mem_affineSpan_pair ℝ _ _)
  (tri_tocke (1 / 3) (by norm_num) (by norm_num)).1.ne_right

/-- Ploščine: D na BC, P na AD; razmerje ploščin je BD/DC.
pomozno -/
theorem ploscine {A B C D P : ℂ} (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hP : Sbtw ℝ A P D) :
    S A B D / S A D C = dist B D / dist D C ∧ S P B D / S P D C = dist B D / dist D C ∧
      dist B D / dist D C = S A B P / S C A P := by
  rw [kolin_iff] at hn
  obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨hAD, t, ht0, ht1, rfl⟩ := vmes hP
  rw [razmerje' hBC hd0 hd1]
  have hΔ : 0 < |dd (B - A) (C - A)| := abs_pos.2 hn
  have h1d : 0 < 1 - d := by linarith
  have h1t : 0 < 1 - t := by linarith
  have a1 : dd (B - A) (del B C d - A) = d * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a2 : dd (del B C d - A) (C - A) = (1 - d) * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a3 : dd (B - del A (del B C d) t) (del B C d - del A (del B C d) t) = (1 - t) * d * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a4 : dd (del B C d - del A (del B C d) t) (C - del A (del B C d) t) = (1 - t) * (1 - d) * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a5 : dd (B - A) (del A (del B C d) t - A) = t * d * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a6 : dd (A - C) (del A (del B C d) t - C) = t * (1 - d) * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  simp only [S, a1, a2, a3, a4, a5, a6, abs_mul, abs_of_pos hd0, abs_of_pos h1d, abs_of_pos ht0, abs_of_pos h1t]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

/-- Dokaz Cevovega izreka s ploščinami: D, E, F na stranicah, P na vseh treh daljicah AD, BE, CF (S je ploščina).
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#ceva-ploscine
besedilo: »Trikotnika $ABD$ in $ADC$ imata isto višino iz $A$, prav tako $PBD$ in $PDC$ iz $P$. Oba para imata zato razmerje ploščin $\frac{BD}{DC}$. Če od $ABD$ odštejemo $PBD$ in od $ADC$ odštejemo $PDC$, se razmerje ohrani, zato je $\frac{BD}{DC} = \frac{S_{ABP}}{S_{CAP}}$. Enako je $\frac{CE}{EA} = \frac{S_{BCP}}{S_{ABP}}$ in $\frac{AF}{FB} = \frac{S_{CAP}}{S_{BCP}}$. Ko vse zmnožimo, se ploščine pokrajšajo in ostane $1$.« -/
theorem ceva_ploscine (A B C D E F P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (hPD : Sbtw ℝ A P D) (hPE : Sbtw ℝ B P E) (hPF : Sbtw ℝ C P F) :
    (S A B D / S A D C = dist B D / dist D C ∧ S P B D / S P D C = dist B D / dist D C) ∧
    dist B D / dist D C = S A B P / S C A P ∧ dist C E / dist E A = S B C P / S A B P ∧
    dist A F / dist F B = S C A P / S B C P ∧
    S A B P / S C A P * (S B C P / S A B P) * (S C A P / S B C P) = 1 := by
  have hn1 : ¬ Collinear ℝ {B, C, A} := by
    rw [kolin_iff] at hn ⊢
    intro h; apply hn
    simp only [dd, Complex.sub_re, Complex.sub_im] at h ⊢; linear_combination h
  have hn2 : ¬ Collinear ℝ {C, A, B} := by
    rw [kolin_iff] at hn ⊢
    intro h; apply hn
    simp only [dd, Complex.sub_re, Complex.sub_im] at h ⊢; linear_combination h
  obtain ⟨p1, p2, p3⟩ := ploscine hn hD hPD
  obtain ⟨-, -, p4⟩ := ploscine hn1 hE hPE
  obtain ⟨-, -, p5⟩ := ploscine hn2 hF hPF
  refine ⟨⟨p1, p2⟩, p3, p4, p5, ?_⟩
  have pos : ∀ {X Y Z : ℂ}, Sbtw ℝ X Y Z → 0 < dist X Y / dist Y Z := fun h =>
    div_pos (dist_pos.2 h.left_ne) (dist_pos.2 h.ne_right)
  have s1 : S A B P ≠ 0 := by intro h; have := pos hD; rw [p3, h, zero_div] at this; exact lt_irrefl _ this
  have s2 : S C A P ≠ 0 := by intro h; have := pos hD; rw [p3, h, div_zero] at this; exact lt_irrefl _ this
  have s3 : S B C P ≠ 0 := by intro h; have := pos hE; rw [p4, h, zero_div] at this; exact lt_irrefl _ this
  field_simp

/-- Težišče T = (1 + i)/3 trikotnika 0, 1, i leži na težiščnicah.
pomozno -/
theorem tezisce : Sbtw ℝ (0 : ℂ) ⟨1 / 3, 1 / 3⟩ (del 1 Complex.I (1 / 2)) ∧
    Sbtw ℝ (1 : ℂ) ⟨1 / 3, 1 / 3⟩ (del Complex.I 0 (1 / 2)) ∧
    Sbtw ℝ Complex.I ⟨1 / 3, 1 / 3⟩ (del 0 1 (1 / 2)) := by
  have e1 : (⟨1 / 3, 1 / 3⟩ : ℂ) = del 0 (del 1 Complex.I (1 / 2)) (2 / 3) := by
    simp only [del]; apply Complex.ext <;> norm_num
  have e2 : (⟨1 / 3, 1 / 3⟩ : ℂ) = del 1 (del Complex.I 0 (1 / 2)) (2 / 3) := by
    simp only [del]; apply Complex.ext <;> norm_num
  have e3 : (⟨1 / 3, 1 / 3⟩ : ℂ) = del Complex.I (del 0 1 (1 / 2)) (2 / 3) := by
    simp only [del]; apply Complex.ext <;> norm_num
  refine ⟨?_, ?_, ?_⟩
  · rw [e1]; refine del_vmes ?_ (by norm_num) (by norm_num)
    intro h; have := congrArg Complex.re h; norm_num [del] at this
  · rw [e2]; refine del_vmes ?_ (by norm_num) (by norm_num)
    intro h; have := congrArg Complex.re h; norm_num [del] at this
  · rw [e3]; refine del_vmes ?_ (by norm_num) (by norm_num)
    intro h; have := congrArg Complex.re h; norm_num [del] at this

example := ceva_ploscine 0 1 Complex.I _ _ _ ⟨1 / 3, 1 / 3⟩ tri_ok ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).1)
  ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).2.1) ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).2.2)
  tezisce.1 tezisce.2.1 tezisce.2.2

/-! ## Menelajev izrek -/

/-- Risba k Menelajevemu izreku: A(0; 0), B(6; 0), C(2; 4), D(8; −2), F(4,5; 0), E(1; 2) na eni premici.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#risba-menelaj
besedilo: »Razmerja so $\frac{BD}{DC} = \frac{1}{3}$, $\frac{CE}{EA} = 1$ in $\frac{AF}{FB} = 3$, zmnožek je spet $1$.« -/
theorem risba_menelaj : dist (6 : ℂ) ⟨8, -2⟩ / dist (⟨8, -2⟩ : ℂ) ⟨2, 4⟩ = 1 / 3 ∧
    dist (⟨2, 4⟩ : ℂ) ⟨1, 2⟩ / dist (⟨1, 2⟩ : ℂ) 0 = 1 ∧ dist (0 : ℂ) ⟨4.5, 0⟩ / dist (⟨4.5, 0⟩ : ℂ) 6 = 3 ∧
    (1 : ℝ) / 3 * 1 * 3 = 1 ∧ Collinear ℝ {(⟨8, -2⟩ : ℂ), ⟨1, 2⟩, ⟨4.5, 0⟩} := by
  have eD : (⟨8, -2⟩ : ℂ) = del 6 ⟨2, 4⟩ (-1 / 2) := by rw [del]; apply Complex.ext <;> norm_num
  have eE : (⟨1, 2⟩ : ℂ) = del ⟨2, 4⟩ 0 (1 / 2) := by rw [del]; apply Complex.ext <;> norm_num
  have eF : (⟨4.5, 0⟩ : ℂ) = del 0 6 (3 / 4) := by rw [del]; apply Complex.ext <;> norm_num
  refine ⟨?_, ?_, ?_, by norm_num, ?_⟩
  · rw [eD, razmerje (by intro h; have := congrArg Complex.re h; norm_num at this)]; norm_num [abs_div]
  · rw [eE, razmerje' (by intro h; have := congrArg Complex.re h; norm_num at this) (by norm_num) (by norm_num)]; norm_num
  · rw [eF, razmerje' (by norm_num) (by norm_num) (by norm_num)]; norm_num
  · rw [kolin_iff, dd]; norm_num

/-- D je na podaljšku natanko tedaj, ko je d(1 − d) < 0.
pomozno -/
theorem podaljsek {B C : ℂ} (h : B ≠ C) (d : ℝ) : del B C d ∉ segment ℝ B C ↔ d * (1 - d) < 0 := by
  have hv : C - B ≠ 0 := sub_ne_zero.2 h.symm
  have h1 : del B C d ∈ segment ℝ B C ↔ 0 ≤ d ∧ d ≤ 1 := by
    rw [segment_eq_image']
    constructor
    · rintro ⟨t, ht, h2⟩
      have h2' : B + t • (C - B) = B + d • (C - B) := h2
      have h3 : (t - d) • (C - B) = 0 := by rw [sub_smul, sub_eq_zero]; exact add_left_cancel h2'
      have h4 : t = d := sub_eq_zero.1 ((smul_eq_zero.1 h3).resolve_right hv)
      exact h4 ▸ ht
    · intro ht; exact ⟨d, ht, rfl⟩
  rw [h1]
  constructor
  · intro h2
    by_contra h3
    push Not at h3
    apply h2
    constructor <;> by_contra h4 <;> push Not at h4 <;> nlinarith
  · rintro h2 ⟨h3, h4⟩; nlinarith

/-- D na nosilki BC, različna od oglišč.
pomozno -/
theorem nosilka {B C D : ℂ} (hD : D ∈ line[ℝ, B, C]) (h1 : D ≠ B) (h2 : D ≠ C) :
    ∃ d : ℝ, D = del B C d ∧ d ≠ 0 ∧ d ≠ 1 := by
  obtain ⟨d, rfl⟩ := premica.1 hD
  refine ⟨d, rfl, ?_, ?_⟩
  · rintro rfl; apply h1; simp [del]
  · rintro rfl; apply h2; simp [del]

/-- Menelajev izrek v obe smeri: D, E, F na nosilkah BC, CA, AB, različne od oglišč; na premici so natanko tedaj, ko je zmnožek
razmerij 1 in je na podaljških natanko ena ali vse tri. Zadnji del: usmerjeno razmerje je (D − B)/(C − D) (realno število, ker
so B, D, C na premici), zmnožek usmerjenih razmerij je −1.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#menelaj
besedilo: »**Menelajev izrek**: točke $D$, $E$, $F$ na nosilkah $BC$, $CA$, $AB$ ležijo na isti premici (so **kolinearne**) natanko tedaj, ko je zmnožek istih treh razmerij $1$ in ko ena ali vse tri točke ležijo na podaljških stranic. Če dolžinam damo predznak glede na smer (usmerjene dolžine), se to zapiše kot zmnožek $-1$.« -/
theorem menelaj (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D ∈ line[ℝ, B, C]) (hE : E ∈ line[ℝ, C, A])
    (hF : F ∈ line[ℝ, A, B]) (hDB : D ≠ B) (hDC : D ≠ C) (hEC : E ≠ C) (hEA : E ≠ A) (hFA : F ≠ A) (hFB : F ≠ B) :
    (Collinear ℝ {D, E, F} ↔ dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 ∧
      ((D ∉ segment ℝ B C ∧ E ∈ segment ℝ C A ∧ F ∈ segment ℝ A B) ∨
        (D ∈ segment ℝ B C ∧ E ∉ segment ℝ C A ∧ F ∈ segment ℝ A B) ∨
        (D ∈ segment ℝ B C ∧ E ∈ segment ℝ C A ∧ F ∉ segment ℝ A B) ∨
        (D ∉ segment ℝ B C ∧ E ∉ segment ℝ C A ∧ F ∉ segment ℝ A B))) ∧
    (Collinear ℝ {D, E, F} ↔ (D - B) / (C - D) * ((E - C) / (A - E)) * ((F - A) / (B - F)) = -1) := by
  obtain ⟨hAB, hBC, hCA⟩ := razlicna hn
  obtain ⟨d, rfl, d0, d1⟩ := nosilka hD hDB hDC
  obtain ⟨e, rfl, e0, e1⟩ := nosilka hE hEC hEA
  obtain ⟨f, rfl, f0, f1⟩ := nosilka hF hFA hFB
  have d1' : 1 - d ≠ 0 := sub_ne_zero.2 d1.symm
  have e1' : 1 - e ≠ 0 := sub_ne_zero.2 e1.symm
  have f1' : 1 - f ≠ 0 := sub_ne_zero.2 f1.symm
  have hP : (1 - d) * (1 - e) * (1 - f) ≠ 0 := mul_ne_zero (mul_ne_zero d1' e1') f1'
  rw [menelaj_del hn]
  constructor
  · rw [razmerje hBC, razmerje hCA, razmerje hAB, div_mul_div_comm, div_mul_div_comm, ← abs_mul, ← abs_mul, ← abs_mul,
      ← abs_mul, div_eq_one_iff_eq (abs_ne_zero.2 hP), abs_eq_abs]
    have pD := podaljsek hBC d
    have pE := podaljsek hCA e
    have pF := podaljsek hAB f
    have nD : del B C d ∈ segment ℝ B C ↔ 0 < d * (1 - d) := by
      rw [← not_iff_not, pD, not_lt]
      exact ⟨le_of_lt, fun h => lt_of_le_of_ne h (mul_ne_zero d0 d1')⟩
    have nE : del C A e ∈ segment ℝ C A ↔ 0 < e * (1 - e) := by
      rw [← not_iff_not, pE, not_lt]
      exact ⟨le_of_lt, fun h => lt_of_le_of_ne h (mul_ne_zero e0 e1')⟩
    have nF : del A B f ∈ segment ℝ A B ↔ 0 < f * (1 - f) := by
      rw [← not_iff_not, pF, not_lt]
      exact ⟨le_of_lt, fun h => lt_of_le_of_ne h (mul_ne_zero f0 f1')⟩
    rw [pD, pE, pF, nD, nE, nF]
    have hprod : d * (1 - d) * (e * (1 - e)) * (f * (1 - f)) = d * e * f * ((1 - d) * (1 - e) * (1 - f)) := by ring
    have hznak : (d * (1 - d) < 0 ∧ 0 < e * (1 - e) ∧ 0 < f * (1 - f)) ∨
        (0 < d * (1 - d) ∧ e * (1 - e) < 0 ∧ 0 < f * (1 - f)) ∨
        (0 < d * (1 - d) ∧ 0 < e * (1 - e) ∧ f * (1 - f) < 0) ∨
        (d * (1 - d) < 0 ∧ e * (1 - e) < 0 ∧ f * (1 - f) < 0) ↔ d * e * f * ((1 - d) * (1 - e) * (1 - f)) < 0 := by
      rw [← hprod]
      have x0 := mul_ne_zero d0 d1'
      have y0 := mul_ne_zero e0 e1'
      have z0 := mul_ne_zero f0 f1'
      generalize d * (1 - d) = x at *
      generalize e * (1 - e) = y at *
      generalize f * (1 - f) = z at *
      rcases lt_or_gt_of_ne x0 with hx | hx <;> rcases lt_or_gt_of_ne y0 with hy | hy <;>
        rcases lt_or_gt_of_ne z0 with hz | hz <;>
        simp only [hx, hy, hz, not_lt_of_gt hx, not_lt_of_gt hy, not_lt_of_gt hz, and_true, and_false,
          or_false, or_true, true_iff, false_iff, not_lt]
      · exact mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg hx hy) hz
      · exact (mul_pos (mul_pos_of_neg_of_neg hx hy) hz).le
      · exact (mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos hx hy) hz).le
      · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hx hy) hz
      · exact (mul_pos_of_neg_of_neg (mul_neg_of_pos_of_neg hx hy) hz).le
      · exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hx hy) hz
      · exact mul_neg_of_pos_of_neg (mul_pos hx hy) hz
      · exact (mul_pos (mul_pos hx hy) hz).le
    rw [hznak]
    generalize d * e * f = x at *
    generalize (1 - d) * (1 - e) * (1 - f) = y at *
    constructor
    · intro h
      have hx : x = -y := by linarith
      refine ⟨Or.inr hx, ?_⟩
      have : 0 < y ^ 2 := by positivity
      rw [hx]; linarith
    · rintro ⟨h | h, h2⟩
      · rw [h] at h2; nlinarith [sq_nonneg y]
      · linarith
  · have key : ∀ {X Y : ℂ}, X ≠ Y → ∀ t : ℝ, 1 - t ≠ 0 →
        (del X Y t - X) / (Y - del X Y t) = ((t / (1 - t) : ℝ) : ℂ) := by
      intro X Y hXY t ht
      have h1 : Y - X ≠ 0 := sub_ne_zero.2 hXY.symm
      have h2 : ((1 - t : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 ht
      have e1 : del X Y t - X = (t : ℂ) * (Y - X) := by rw [del, Complex.real_smul]; ring
      have e2 : Y - del X Y t = ((1 - t : ℝ) : ℂ) * (Y - X) := by rw [del, Complex.real_smul]; push_cast; ring
      rw [e1, e2, mul_div_mul_right _ _ h1, Complex.ofReal_div]
    rw [key hBC d d1', key hCA e e1', key hAB f f1', ← Complex.ofReal_mul, ← Complex.ofReal_mul,
      show (-1 : ℂ) = ((-1 : ℝ) : ℂ) by push_cast; rfl, Complex.ofReal_inj, div_mul_div_comm, div_mul_div_comm,
      div_eq_iff hP]
    constructor <;> intro h <;> linarith

/-- Trikotnik z risbe Menelajevega izreka.
pomozno -/
theorem tri_m : ¬ Collinear ℝ {(0 : ℂ), 6, ⟨2, 4⟩} := by rw [kolin_iff]; norm_num [dd]

example := menelaj 0 6 ⟨2, 4⟩ ⟨8, -2⟩ ⟨1, 2⟩ ⟨4.5, 0⟩ tri_m
  (premica.2 ⟨-1 / 2, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (premica.2 ⟨1 / 2, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (premica.2 ⟨3 / 4, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)

/-- Kviz 3 in Premisli: premica ne seka vseh treh stranic v notranjosti.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#tri-notranjosti
besedilo: »Premica ne more sekati vseh treh stranic v notranjosti.« -/
theorem tri_notranjosti (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) : ¬ Collinear ℝ {D, E, F} := by
  obtain ⟨-, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨-, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨-, f, hf0, hf1, rfl⟩ := vmes hF
  rw [menelaj_del hn]
  have h1 := mul_pos (mul_pos hd0 he0) hf0
  have h2 := mul_pos (mul_pos (sub_pos.2 hd1) (sub_pos.2 he1)) (sub_pos.2 hf1)
  exact (add_pos h1 h2).ne'

example := tri_notranjosti 0 1 Complex.I _ _ _ tri_ok ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).1)
  ((tri_tocke (1 / 4) (by norm_num) (by norm_num)).2.1) ((tri_tocke (2 / 3) (by norm_num) (by norm_num)).2.2)

/-- Točka Z je na premici PQ natanko tedaj, ko je determinanta 0.
pomozno -/
theorem na_premici {P Q Z : ℂ} (h : P ≠ Q) : Z ∈ line[ℝ, P, Q] ↔ dd (Q - P) (Z - P) = 0 := by
  constructor
  · rw [premica]; rintro ⟨t, rfl⟩
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  · intro h0
    exact ((kolin_iff _ _ _).2 h0).mem_affineSpan_of_mem_of_ne (by simp) (by simp) (by simp) h

/-- Premica PQ seka daljico XY v notranjosti natanko tedaj, ko sta X in Y na različnih straneh (determinanti različnih predznakov).
pomozno -/
theorem presek_stranice (P Q X Y : ℂ) (h : P ≠ Q) (hY : Y ∉ line[ℝ, P, Q]) :
    (∃ Z ∈ line[ℝ, P, Q], Sbtw ℝ X Z Y) ↔ dd (Q - P) (X - P) * dd (Q - P) (Y - P) < 0 := by
  rw [na_premici h] at hY
  have key : ∀ t : ℝ, dd (Q - P) (del X Y t - P) = (1 - t) * dd (Q - P) (X - P) + t * dd (Q - P) (Y - P) := fun t => by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  constructor
  · rintro ⟨Z, hZ, hs⟩
    obtain ⟨-, t, t0, t1, rfl⟩ := vmes hs
    rw [na_premici h, key] at hZ
    have h1 : (1 - t) * (dd (Q - P) (X - P) * dd (Q - P) (Y - P)) = -(t * dd (Q - P) (Y - P) ^ 2) := by
      linear_combination dd (Q - P) (Y - P) * hZ
    have h2 : 0 < t * dd (Q - P) (Y - P) ^ 2 := by positivity
    by_contra hc
    have := mul_nonneg (sub_pos.2 t1).le (not_lt.1 hc)
    linarith
  · intro hneg
    have hne : X ≠ Y := by rintro rfl; exact absurd hneg (not_lt.2 (mul_self_nonneg _))
    generalize hx : dd (Q - P) (X - P) = x at *
    generalize hy : dd (Q - P) (Y - P) = y at *
    have hxy : x - y ≠ 0 := by intro h0; rw [sub_eq_zero.1 h0] at hneg; exact absurd hneg (not_lt.2 (mul_self_nonneg _))
    have ht : 0 < x / (x - y) ∧ x / (x - y) < 1 := by
      rcases mul_neg_iff.1 hneg with ⟨a, b⟩ | ⟨a, b⟩
      · exact ⟨div_pos a (by linarith), by rw [div_lt_one (by linarith)]; linarith⟩
      · exact ⟨div_pos_of_neg_of_neg a (by linarith), by rw [div_lt_one_of_neg (by linarith)]; linarith⟩
    refine ⟨del X Y (x / (x - y)), (na_premici h).2 ?_, del_vmes hne ht.1 ht.2⟩
    rw [key]; field_simp; ring

/-- Premisli 2: premica PQ, ki ne gre skozi oglišča A, B, C. Stran točke X določa predznak determinante dd (Q − P) (X − P):
točke zunaj premice so v natanko dveh delih (negativna, pozitivna), vsako oglišče v enem od njiju;
stranico seka v notranjosti natanko tedaj, ko sta krajišči na različnih straneh, zato seka natanko dve stranici ali nobene.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#dve-ali-nobene
besedilo: »Premica, ki ne gre skozi oglišče, razdeli ravnino na dva dela, oglišča pa ležijo na eni ali drugi strani. Stranico seka v notranjosti le, če sta njeni krajišči na različnih straneh. Tri oglišča se razdelijo $2 : 1$ ali $3 : 0$, zato premica seka v notranjosti dve stranici ali nobene.« -/
theorem dve_ali_nobene (A B C P Q : ℂ) (h : P ≠ Q) (hA : A ∉ line[ℝ, P, Q]) (hB : B ∉ line[ℝ, P, Q]) (hC : C ∉ line[ℝ, P, Q]) :
    let seka := fun X Y : ℂ => ∃ Z ∈ line[ℝ, P, Q], Sbtw ℝ X Z Y
    let stran := fun X : ℂ => dd (Q - P) (X - P)
    (∀ X, X ∉ line[ℝ, P, Q] ↔ stran X < 0 ∨ 0 < stran X) ∧
    ((stran A < 0 ∨ 0 < stran A) ∧ (stran B < 0 ∨ 0 < stran B) ∧ (stran C < 0 ∨ 0 < stran C)) ∧
    ((seka A B ↔ stran A * stran B < 0) ∧ (seka B C ↔ stran B * stran C < 0) ∧ (seka C A ↔ stran C * stran A < 0)) ∧
    ((seka A B ∧ seka B C ∧ ¬ seka C A) ∨ (seka A B ∧ ¬ seka B C ∧ seka C A) ∨ (¬ seka A B ∧ seka B C ∧ seka C A) ∨
      (¬ seka A B ∧ ¬ seka B C ∧ ¬ seka C A)) := by
  intro seka stran
  have h1 : seka A B ↔ stran A * stran B < 0 := presek_stranice P Q A B h hB
  have h2 : seka B C ↔ stran B * stran C < 0 := presek_stranice P Q B C h hC
  have h3 : seka C A ↔ stran C * stran A < 0 := presek_stranice P Q C A h hA
  have h4 : ∀ X, X ∉ line[ℝ, P, Q] ↔ stran X < 0 ∨ 0 < stran X := fun X => by
    rw [na_premici h]; exact ne_iff_lt_or_gt
  refine ⟨h4, ⟨(h4 A).1 hA, (h4 B).1 hB, (h4 C).1 hC⟩, ⟨h1, h2, h3⟩, ?_⟩
  clear h4
  have a : stran A ≠ 0 := fun h0 => hA ((na_premici h).2 h0)
  have b : stran B ≠ 0 := fun h0 => hB ((na_premici h).2 h0)
  have c : stran C ≠ 0 := fun h0 => hC ((na_premici h).2 h0)
  rw [h1, h2, h3]
  generalize stran A = x at *
  generalize stran B = y at *
  generalize stran C = z at *
  simp only [not_lt]
  rcases lt_or_gt_of_ne a with a | a <;> rcases lt_or_gt_of_ne b with b | b <;> rcases lt_or_gt_of_ne c with c | c <;>
    first
    | exact Or.inl ⟨by nlinarith, by nlinarith, by nlinarith⟩
    | exact Or.inr (Or.inl ⟨by nlinarith, by nlinarith, by nlinarith⟩)
    | exact Or.inr (Or.inr (Or.inl ⟨by nlinarith, by nlinarith, by nlinarith⟩))
    | exact Or.inr (Or.inr (Or.inr ⟨by nlinarith, by nlinarith, by nlinarith⟩))

example := dve_ali_nobene 0 6 ⟨2, 4⟩ ⟨0, 1⟩ ⟨1, 1⟩ (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by rw [na_premici (by intro h; have := congrArg Complex.re h; norm_num at this)]; norm_num [dd])
  (by rw [na_premici (by intro h; have := congrArg Complex.re h; norm_num at this)]; norm_num [dd])
  (by rw [na_premici (by intro h; have := congrArg Complex.re h; norm_num at this)]; norm_num [dd])

/-- Podobna trikotnika ob vzporednici: C na DB, G na DF, CG ∥ BF.
pomozno -/
theorem vzporednica {D B F C G : ℂ} {c g m : ℝ} (h : dd (F - D) (B - D) ≠ 0) (hC : C - D = c • (B - D)) (hc : c ≠ 0)
    (hG : G - D = g • (F - D)) (hp : G - C = m • (F - B)) :
    (![D, C, G] ∼ ![D, B, F]) ∧ dist B D / dist D C = dist B F / dist C G := by
  have e1 : g • (F - D) + (-c) • (B - D) = m • (F - D) + (-m) • (B - D) := by
    have : G - C = (G - D) - (C - D) := by ring
    rw [this, hC, hG] at hp
    have h2 : F - B = (F - D) - (B - D) := by ring
    rw [h2] at hp
    rw [neg_smul, neg_smul, ← sub_eq_add_neg, ← sub_eq_add_neg, hp, smul_sub]
  obtain ⟨h1, h2⟩ := koef h e1
  have hm : m = c := by linarith
  subst hm
  subst h1
  have hc' : 0 < |g| := abs_pos.2 hc
  have d1 : dist D C = |g| * dist D B := by
    rw [dist_comm D C, dist_eq_norm, hC, norm_smul, Real.norm_eq_abs, dist_comm D B, dist_eq_norm]
  have d2 : dist D G = |g| * dist D F := by
    rw [dist_comm D G, dist_eq_norm, hG, norm_smul, Real.norm_eq_abs, dist_comm D F, dist_eq_norm]
  have d3 : dist C G = |g| * dist B F := by
    rw [dist_comm C G, dist_eq_norm, hp, norm_smul, Real.norm_eq_abs, dist_comm B F, dist_eq_norm]
  have hBD : dist D B ≠ 0 := by
    rw [dist_ne_zero]; rintro rfl; apply h; simp [dd]
  have hBF : dist B F ≠ 0 := by
    rw [dist_ne_zero]; rintro rfl; apply h; simp only [dd]; ring
  constructor
  · rw [similar_iff_exists_pos_dist_eq]
    refine ⟨|g|, hc', fun i j => ?_⟩
    fin_cases i <;> fin_cases j <;> simp [d1, d2, d3, dist_comm C D, dist_comm G D, dist_comm G C, dist_comm B D, dist_comm F D,
      dist_comm F B]
  · rw [d1, d3, dist_comm B D]
    field_simp

/-- Vzporednica: D na stranici AB, E na stranici AC, DE vzporedna z BC (E − D je večkratnik C − B); trikotnik ADE je podoben
trikotniku ABC, razmerja stranic so enaka in stranici sta razdeljeni v istem razmerju.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#vzporednica-odreze
besedilo: »- **Vzporednica.** Premica, vzporedna stranici trikotnika, odreže manjši trikotnik, ki je podoben prvotnemu. Iz podobnosti dobimo enakost razmerij.« -/
theorem vzporednica_odreze (A B C D E : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ A D B) (hE : Sbtw ℝ A E C)
    (hp : ∃ m : ℝ, E - D = m • (C - B)) :
    (![A, D, E] ∼ ![A, B, C]) ∧ dist A D / dist A B = dist A E / dist A C ∧ dist A E / dist A C = dist D E / dist B C ∧
      dist A D / dist D B = dist A E / dist E C := by
  obtain ⟨hAB, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨hAC, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨m, hm⟩ := hp
  have hBC := (razlicna hn).2.1
  rw [kolin_iff] at hn
  have e1 : (-d) • (B - A) + e • (C - A) = (-m) • (B - A) + m • (C - A) := by
    have h1 : del A C e - del A B d = (-d) • (B - A) + e • (C - A) := by simp only [del]; module
    rw [← h1, hm]; module
  obtain ⟨h1, h2⟩ := koef hn e1
  have hde : e = d := by linarith
  subst hde
  subst h2
  have d1 := (odseka A B e).1
  have d2 := (odseka A C e).1
  have d3 : dist (del A B e) (del A C e) = |e| * dist B C := by
    rw [dist_comm, dist_eq_norm, hm, norm_smul, Real.norm_eq_abs, dist_comm, dist_eq_norm]
  rw [abs_of_pos he0] at d1 d2 d3
  have b1 : 0 < dist A B := dist_pos.2 hAB
  have b2 : 0 < dist A C := dist_pos.2 hAC
  have b3 : 0 < dist B C := dist_pos.2 hBC
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [similar_iff_exists_pos_dist_eq]
    refine ⟨e, he0, fun i j => ?_⟩
    fin_cases i <;> fin_cases j <;> simp [d1, d2, d3, dist_comm (del A B e) A, dist_comm (del A C e) A,
      dist_comm (del A C e) (del A B e), dist_comm B A, dist_comm C A, dist_comm C B]
  · rw [d1, d2]; field_simp
  · rw [d2, d3]; field_simp
  · rw [razmerje' hAB he0 he1, razmerje' hAC he0 he1]

example := vzporednica_odreze 0 1 Complex.I (del 0 1 (1 / 3)) (del 0 Complex.I (1 / 3)) tri_ok
  (del_vmes (razlicna tri_ok).1 (by norm_num) (by norm_num)) (del_vmes (razlicna tri_ok).2.2.symm (by norm_num) (by norm_num))
  ⟨1 / 3, by simp only [del]; module⟩

/-- Dokaz Menelajevega izreka z vzporednico: D, E, F na transverzali in na nosilkah stranic (niso oglišča), G na transverzali,
CG ∥ AB.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#menelaj-vzporednica
besedilo: »Skozi $C$ potegnimo vzporednico z $AB$, ki seka transverzalo v $G$. Trikotnika $DCG$ in $DBF$ sta podobna, zato $\frac{BD}{DC} = \frac{BF}{CG}$. Trikotnika $ECG$ in $EAF$ sta podobna, zato $\frac{CE}{EA} = \frac{CG}{AF}$. Zmnožimo: $\frac{BF}{CG} \cdot \frac{CG}{AF} \cdot \frac{AF}{FB} = 1$.« -/
theorem menelaj_vzporednica (A B C D E F G : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D ∈ line[ℝ, B, C])
    (hE : E ∈ line[ℝ, C, A]) (hF : F ∈ line[ℝ, A, B]) (hDB : D ≠ B) (hDC : D ≠ C) (hEC : E ≠ C) (hEA : E ≠ A)
    (hFA : F ≠ A) (hFB : F ≠ B) (hG₁ : G ∈ line[ℝ, D, F]) (hG₂ : G ∈ line[ℝ, E, F]) (hG : ∃ m : ℝ, G - C = m • (B - A)) :
    (![D, C, G] ∼ ![D, B, F]) ∧ dist B D / dist D C = dist B F / dist C G ∧
    (![E, C, G] ∼ ![E, A, F]) ∧ dist C E / dist E A = dist C G / dist A F ∧
    dist B F / dist C G * (dist C G / dist A F) * (dist A F / dist F B) = 1 := by
  rw [kolin_iff] at hn
  obtain ⟨d, rfl, d0, d1⟩ := nosilka hD hDB hDC
  obtain ⟨e, rfl, e0, e1⟩ := nosilka hE hEC hEA
  obtain ⟨f, rfl, f0, f1⟩ := nosilka hF hFA hFB
  obtain ⟨g, hg⟩ := premica.1 hG₁
  obtain ⟨g', hg'⟩ := premica.1 hG₂
  obtain ⟨m, hm⟩ := hG
  have d1' : 1 - d ≠ 0 := sub_ne_zero.2 d1.symm
  have e1' : 1 - e ≠ 0 := sub_ne_zero.2 e1.symm
  have f1' : 1 - f ≠ 0 := sub_ne_zero.2 f1.symm
  have a1 : dd (del A B f - del B C d) (B - del B C d) = (1 - f) * d * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  have a2 : dd (del A B f - del C A e) (A - del C A e) = -(f * (1 - e)) * dd (B - A) (C - A) := by
    simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
      smul_eq_mul]; ring
  obtain ⟨s1, r1⟩ := vzporednica (D := del B C d) (B := B) (F := del A B f) (C := C) (G := G) (c := -(1 - d) / d) (g := g)
    (m := -m / (1 - f)) (by rw [a1]; exact mul_ne_zero (mul_ne_zero f1' d0) hn)
    (by
      have : B - del B C d = (-d) • (C - B) := by rw [del]; module
      rw [this, smul_smul, show -(1 - d) / d * -d = 1 - d by field_simp, del]; module)
    (div_ne_zero (neg_ne_zero.2 d1') d0) (by rw [hg, del]; module)
    (by
      have : del A B f - B = (-(1 - f)) • (B - A) := by rw [del]; module
      rw [this, smul_smul, hm, show -m / (1 - f) * -(1 - f) = m by field_simp])
  obtain ⟨s2, r2⟩ := vzporednica (D := del C A e) (B := A) (F := del A B f) (C := C) (G := G) (c := -e / (1 - e)) (g := g')
    (m := m / f) (by rw [a2]; exact mul_ne_zero (neg_ne_zero.2 (mul_ne_zero f0 e1')) hn)
    (by
      have : A - del C A e = (1 - e) • (A - C) := by rw [del]; module
      rw [this, smul_smul, show -e / (1 - e) * (1 - e) = -e by field_simp, del]; module)
    (div_ne_zero (neg_ne_zero.2 e0) e1') (by rw [hg', del]; module)
    (by
      have : del A B f - A = f • (B - A) := by rw [del]; module
      rw [this, smul_smul, hm, show m / f * f = m by field_simp])
  have r2' : dist C (del C A e) / dist (del C A e) A = dist C G / dist A (del A B f) := by
    rw [dist_comm C, dist_comm _ A, ← inv_div, r2, inv_div]
  refine ⟨s1, r1, s2, r2', ?_⟩
  have n1 : dist B (del A B f) ≠ 0 := dist_ne_zero.2 hFB.symm
  have n2 : dist A (del A B f) ≠ 0 := dist_ne_zero.2 hFA.symm
  have n3 : dist C G ≠ 0 := by
    intro h0
    have h1 : dist C (del C A e) / dist (del C A e) A = 0 := by rw [r2', h0, zero_div]
    rcases div_eq_zero_iff.1 h1 with h2 | h2
    · exact hEC (dist_eq_zero.1 h2).symm
    · exact hEA (dist_eq_zero.1 h2)
  rw [dist_comm _ B]
  field_simp

example := menelaj_vzporednica 0 6 ⟨2, 4⟩ ⟨8, -2⟩ ⟨1, 2⟩ ⟨4.5, 0⟩ ⟨-2.5, 4⟩ tri_m
  (premica.2 ⟨-1 / 2, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (premica.2 ⟨1 / 2, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (premica.2 ⟨3 / 4, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.re h; norm_num at this)
  (premica.2 ⟨3, by rw [del]; apply Complex.ext <;> norm_num⟩)
  (premica.2 ⟨-1, by rw [del]; apply Complex.ext <;> norm_num⟩)
  ⟨-3 / 4, by apply Complex.ext <;> norm_num⟩

/-! ## Primer 1: koča na zemljevidu -/

/-- Cevov izrek za sočasne poti.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#ceva-poti
besedilo: »Cevov izrek: $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$, ker so poti sočasne« -/
theorem ceva_poti (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) :
    dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 := (ceva A B C D E F hn hD hE hF).1 h

/-- Premisli 1: E ostane, D premaknemo proti C v D′ (|BD| < |BD′|); če so cevijane obakrat sočasne, se BD/DC poveča, AF/FB
zmanjša in F′ je bližje A.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#premik-proti-a
besedilo: »Proti $A$. Razmerje $\frac{BD}{DC}$ se poveča, zato se mora $\frac{AF}{FB}$ zmanjšati, da zmnožek ostane $1$.« -/
theorem premik_proti_a (A B C D D' E F F' : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hD' : Sbtw ℝ B D' C)
    (hE : Sbtw ℝ C E A) (hF : Sbtw ℝ A F B) (hF' : Sbtw ℝ A F' B) (h : Socasne A B C D E F) (h' : Socasne A B C D' E F')
    (hp : dist B D < dist B D') :
    dist B D / dist D C < dist B D' / dist D' C ∧ dist A F' / dist F' B < dist A F / dist F B ∧ dist A F' < dist A F := by
  have p1 := ceva_poti A B C D E F hn hD hE hF h
  have p2 := ceva_poti A B C D' E F' hn hD' hE hF' h'
  have s1 := hD.wbtw.dist_add_dist
  have s2 := hD'.wbtw.dist_add_dist
  have s3 := hF.wbtw.dist_add_dist
  have s4 := hF'.wbtw.dist_add_dist
  have c1 : 0 < dist D C := dist_pos.2 hD.ne_right
  have c2 : 0 < dist D' C := dist_pos.2 hD'.ne_right
  have c3 : 0 < dist F B := dist_pos.2 hF.ne_right
  have c4 : 0 < dist F' B := dist_pos.2 hF'.ne_right
  have b1 : 0 < dist B D := dist_pos.2 hD.left_ne
  have b3 : 0 < dist A F := dist_pos.2 hF.left_ne
  have r0 : 0 < dist B D / dist D C := by positivity
  have k0 : 0 < dist C E / dist E A := div_pos (dist_pos.2 hE.left_ne) (dist_pos.2 hE.ne_right)
  have q0 : 0 < dist A F / dist F B := by positivity
  have hr : dist B D / dist D C < dist B D' / dist D' C := by
    rw [div_lt_div_iff₀ c1 c2]; nlinarith
  have hq : dist A F' / dist F' B < dist A F / dist F B := by
    by_contra hc
    have h1 := mul_lt_mul_of_pos_right hr k0
    have h2 := mul_lt_mul_of_pos_right h1 q0
    have h3 := mul_le_mul_of_nonneg_left (not_lt.1 hc) ((mul_pos r0 k0).trans h1).le
    linarith
  refine ⟨hr, hq, ?_⟩
  rw [div_lt_div_iff₀ c4 c3] at hq
  by_contra hc
  nlinarith

example := premik_proti_a 0 1 Complex.I (del 1 Complex.I (1 / 2)) (del 1 Complex.I (2 / 3)) (del Complex.I 0 (1 / 2)) (del 0 1 (1 / 2))
  (del 0 1 (1 / 3)) tri_ok ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).1) ((tri_tocke (2 / 3) (by norm_num) (by norm_num)).1)
  ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).2.1) ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).2.2)
  ((tri_tocke (1 / 3) (by norm_num) (by norm_num)).2.2)
  ((ceva_del tri_ok (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
  ((ceva_del tri_ok (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
  (by rw [(odseka _ _ _).1, (odseka _ _ _).1]
      exact mul_lt_mul_of_pos_right (by norm_num [abs_of_pos]) (dist_pos.2 (razlicna tri_ok).2.1))

/-- Trikotnik A = 0, B = 10, C = 10 + 6i z BC = 6, AB = 10.
pomozno -/
theorem tri_1 : ¬ Collinear ℝ {(0 : ℂ), 10, ⟨10, 6⟩} ∧ (10 : ℂ) ≠ ⟨10, 6⟩ ∧ (⟨10, 6⟩ : ℂ) ≠ 0 ∧ (0 : ℂ) ≠ 10 ∧
    dist (10 : ℂ) ⟨10, 6⟩ = 6 ∧ dist (0 : ℂ) 10 = 10 := by
  have h : ¬ Collinear ℝ {(0 : ℂ), 10, ⟨10, 6⟩} := by rw [kolin_iff]; norm_num [dd]
  obtain ⟨h1, h2, h3⟩ := razlicna h
  exact ⟨h, h2, h3, h1, razd (by norm_num) (by norm_num), razd (by norm_num) (by norm_num)⟩

/-- Točke D, E, F v trikotniku `tri_1` z deleži 2/5, 1/3, 3/4: sočasne daljice.
pomozno -/
theorem tri_1_tocke : Sbtw ℝ (10 : ℂ) (del 10 ⟨10, 6⟩ (2 / 5)) ⟨10, 6⟩ ∧ Sbtw ℝ (⟨10, 6⟩ : ℂ) (del ⟨10, 6⟩ 0 (1 / 3)) 0 ∧
    Sbtw ℝ (0 : ℂ) (del 0 10 (3 / 4)) 10 ∧
    Socasne 0 10 ⟨10, 6⟩ (del 10 ⟨10, 6⟩ (2 / 5)) (del ⟨10, 6⟩ 0 (1 / 3)) (del 0 10 (3 / 4)) :=
  ⟨del_vmes tri_1.2.1 (by norm_num) (by norm_num), del_vmes tri_1.2.2.1 (by norm_num) (by norm_num),
    del_vmes tri_1.2.2.2.1 (by norm_num) (by norm_num),
    (ceva_del tri_1.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)⟩

example := ceva_poti _ _ _ _ _ _ tri_1.1 tri_1_tocke.1 tri_1_tocke.2.1 tri_1_tocke.2.2.1 tri_1_tocke.2.2.2

/-- Korak 1: BC = 6, BD = 2,4, D med B in C (zato DC = 3,6).
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer1-bd
besedilo: »1. $\frac{BD}{DC} = \frac{2{,}4}{3{,}6} = \frac{2}{3}$.« -/
theorem primer1_bd (B C D : ℂ) (hD : Sbtw ℝ B D C) (h6 : dist B C = 6) (h : dist B D = 2.4) :
    dist D C = 3.6 ∧ dist B D / dist D C = 2.4 / 3.6 ∧ (2.4 : ℝ) / 3.6 = 2 / 3 := by
  have h1 := hD.wbtw.dist_add_dist
  have h2 : dist D C = 3.6 := by linarith
  exact ⟨h2, by rw [h, h2], by norm_num⟩

example := primer1_bd _ _ _ tri_1_tocke.1 tri_1.2.2.2.2.1
  (by rw [(odseka _ _ _).1, tri_1.2.2.2.2.1, abs_of_pos (by norm_num)]; norm_num)

/-- Korak 2: BD/DC = 2/3, CE : EA = 1 : 2, poti sočasne; enačba ima edino rešitev AF/FB = 3.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer1-af-fb
besedilo: »2. Vstavimo: $\frac{2}{3} \cdot \frac{1}{2} \cdot \frac{AF}{FB} = 1$, torej $\frac{AF}{FB} = 3$.« -/
theorem primer1_af_fb (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h1 : dist B D / dist D C = 2 / 3) (h2 : dist C E / dist E A = 1 / 2) :
    2 / 3 * (1 / 2) * (dist A F / dist F B) = 1 ∧ dist A F / dist F B = 3 := by
  have h3 := ceva_poti A B C D E F hn hD hE hF h
  rw [h1, h2] at h3
  exact ⟨h3, by linarith⟩

example := primer1_af_fb _ _ _ _ _ _ tri_1.1 tri_1_tocke.1 tri_1_tocke.2.1 tri_1_tocke.2.2.1 tri_1_tocke.2.2.2
  (by rw [razmerje' tri_1.2.1 (by norm_num) (by norm_num)]; norm_num)
  (by rw [razmerje' tri_1.2.2.1 (by norm_num) (by norm_num)]; norm_num)

/-- Korak 3: AB = 10, F med A in B, AF : FB = 3 : 1.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer1-af
besedilo: »3. $AF$ so trije deli od štirih: $AF = \frac{3}{4} \cdot 10 = 7{,}5\,\mathrm{cm}$.« -/
theorem primer1_af (A B F : ℂ) (hF : Sbtw ℝ A F B) (h10 : dist A B = 10) (h : dist A F / dist F B = 3) :
    dist A F = 3 / 4 * dist A B ∧ dist A F = 3 / 4 * 10 ∧ (3 : ℝ) / 4 * 10 = 7.5 := by
  have h1 := hF.wbtw.dist_add_dist
  have h2 : 0 < dist F B := dist_pos.2 hF.ne_right
  rw [div_eq_iff h2.ne'] at h
  have h3 : dist A F = 3 / 4 * dist A B := by linarith
  exact ⟨h3, by rw [h3, h10], by norm_num⟩

example := primer1_af _ _ _ tri_1_tocke.2.2.1 tri_1.2.2.2.2.2
  (by rw [razmerje' tri_1.2.2.2.1 (by norm_num) (by norm_num)]; norm_num)

/-- Korak 4: merilo 1 : 25 000, 1 km = 1000 · 100 cm.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer1-narava
besedilo: »4. V naravi: $7{,}5\,\mathrm{cm} \cdot 25\,000 = 187\,500\,\mathrm{cm} = 1{,}875\,\mathrm{km}$.« -/
theorem primer1_narava : (7.5 : ℝ) * 25000 = 187500 ∧ (187500 : ℝ) = 1.875 * (1000 * 100) := by norm_num

/-- Korak 5: 1,875 km zaokroženo na desetinko.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer1-odgovor
besedilo: »5. Odgovor: tretja pot zadene cesto $AB$ približno $1{,}9\,\mathrm{km}$ od vasi $A$.« -/
theorem primer1_odgovor (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h1 : dist B D / dist D C = 2 / 3) (h2 : dist C E / dist E A = 1 / 2)
    (h10 : dist A B = 10) :
    dist A F * 25000 / (1000 * 100) = 1.875 ∧ |dist A F * 25000 / (1000 * 100) - 1.9| ≤ 0.05 := by
  have h3 := (primer1_af A B F hF h10 (primer1_af_fb A B C D E F hn hD hE hF h h1 h2).2).2.1
  have h4 : dist A F * 25000 / (1000 * 100) = 1.875 := by rw [h3]; norm_num
  exact ⟨h4, by rw [h4]; norm_num [abs_le]⟩

example := primer1_odgovor _ _ _ _ _ _ tri_1.1 tri_1_tocke.1 tri_1_tocke.2.1 tri_1_tocke.2.2.1 tri_1_tocke.2.2.2
  (by rw [razmerje' tri_1.2.1 (by norm_num) (by norm_num)]; norm_num)
  (by rw [razmerje' tri_1.2.2.1 (by norm_num) (by norm_num)]; norm_num) tri_1.2.2.2.2.2

/-! ## Primer 2: težiščnica in cevijana -/

/-- Menelaj za trikotnik ADC in premico B, P, E: D na BC, E na CA, P = AD ∩ BE.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#menelaj-adc
besedilo: »Menelaj za trikotnik $ADC$ in premico $B$, $P$, $E$: $\frac{AP}{PD} \cdot \frac{DB}{BC} \cdot \frac{CE}{EA} = 1$« -/
theorem menelaj_adc (A B C D E P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (h1 : P ∈ line[ℝ, A, D]) (h2 : P ∈ line[ℝ, B, E]) :
    dist A P / dist P D * (dist D B / dist B C) * (dist C E / dist E A) = 1 := by
  rw [kolin_iff] at hn
  obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨hCA, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨x, hx⟩ := premica.1 h1
  obtain ⟨y, hy⟩ := premica.1 h2
  have e1 : P - A = (x * (1 - d)) • (B - A) + (x * d) • (C - A) := by rw [hx]; simp only [del]; module
  have e2 : P - A = (1 - y) • (B - A) + (y * (1 - e)) • (C - A) := by rw [hy]; simp only [del]; module
  obtain ⟨a1, a2⟩ := koef hn (e1.symm.trans e2)
  have hK : 0 < 1 - e + d * e := by nlinarith
  have hxK : x = (1 - e) / (1 - e + d * e) := by
    rw [eq_div_iff hK.ne']; linear_combination (1 - e) * a1 + a2
  have h1x : 1 - x = d * e / (1 - e + d * e) := by rw [hxK]; field_simp; ring
  have h1e : 0 < 1 - e := by linarith
  have hx0 : 0 < x := by rw [hxK]; positivity
  have hx1 : 0 < 1 - x := by rw [h1x]; positivity
  have hAD : A ≠ del B C d := by
    intro h
    apply hn
    have := congrArg (fun z => dd (B - A) (z - A)) h
    have h3 : dd (B - A) (del B C d - A) = d * dd (B - A) (C - A) := by
      simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    simp only [h3, sub_self] at this
    have h4 : dd (B - A) 0 = 0 := by simp [dd]
    rw [h4] at this
    exact (mul_eq_zero.1 this.symm).resolve_left hd0.ne'
  rw [hx, razmerje' hAD hx0 (by linarith), razmerje' hCA he0 he1, dist_comm _ B, (odseka B C d).1, abs_of_pos hd0,
    mul_div_cancel_right₀ _ (dist_ne_zero.2 hBC), h1x, hxK]
  field_simp

/-- V trikotniku 0, 1, i: D razpolovišče BC, CE : EA = 3 : 2, P na AD in BE.
pomozno -/
theorem tri_p2 : del 0 (del 1 Complex.I (1 / 2)) (4 / 7) ∈ line[ℝ, (0 : ℂ), del 1 Complex.I (1 / 2)] ∧
    del 0 (del 1 Complex.I (1 / 2)) (4 / 7) ∈ line[ℝ, (1 : ℂ), del Complex.I 0 (3 / 5)] := by
  refine ⟨premica.2 ⟨_, rfl⟩, premica.2 ⟨5 / 7, ?_⟩⟩
  simp only [del]; apply Complex.ext <;> norm_num

example := menelaj_adc 0 1 Complex.I _ _ _ tri_ok ((tri_tocke (1 / 2) (by norm_num) (by norm_num)).1)
  ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).2.1) tri_p2.1 tri_p2.2

/-- Korak 3: D razpolovišče BC, AE : EC = 2 : 3; B je na podaljšku stranice DC trikotnika ADC, DB in BC sta razdalji od B do D in C.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer2-razmerji
besedilo: »3. $\frac{DB}{BC} = \frac{1}{2}$, ker je $D$ razpolovišče, in $\frac{CE}{EA} = \frac{3}{2}$. Tu je $B$ točka na podaljšku stranice $DC$« -/
theorem primer2_razmerji (A B C D E : ℂ) (hBC : B ≠ C) (hD : D = midpoint ℝ B C) (h : dist A E / dist E C = 2 / 3) :
    dist D B / dist B C = 1 / 2 ∧ dist C E / dist E A = 3 / 2 ∧ Sbtw ℝ B D C := by
  have hd : D = del B C (1 / 2) := by rw [hD, midpoint_eq_smul_add, invOf_eq_inv, del]; module
  refine ⟨?_, ?_, ?_⟩
  · rw [hd, dist_comm _ B, (odseka _ _ _).1, abs_of_pos (by norm_num), mul_div_cancel_right₀ _ (dist_ne_zero.2 hBC)]
  · rw [dist_comm C E, dist_comm E A, ← inv_div, h]; norm_num
  · rw [hd]; exact del_vmes hBC (by norm_num) (by norm_num)

/-- Razmerje AE : EC = 2 : 3 na stranici CA.
pomozno -/
theorem raz_ae : dist (0 : ℂ) (del Complex.I 0 (3 / 5)) / dist (del Complex.I 0 (3 / 5)) Complex.I = 2 / 3 := by
  have h := razmerje' (razlicna tri_ok).2.2 (d := 3 / 5) (by norm_num) (by norm_num)
  rw [dist_comm 0, dist_comm _ Complex.I, ← inv_div, h]; norm_num

example := primer2_razmerji 0 1 Complex.I _ (del Complex.I 0 (3 / 5)) ((razlicna tri_ok).2.1) rfl raz_ae

/-- Korak 4.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer2-ap-pd
besedilo: »4. $\frac{AP}{PD} \cdot \frac{1}{2} \cdot \frac{3}{2} = 1$, torej $\frac{AP}{PD} = \frac{4}{3}$.« -/
theorem primer2_ap_pd (A B C D E P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D = midpoint ℝ B C) (hE : Sbtw ℝ C E A)
    (h : dist A E / dist E C = 2 / 3) (h1 : P ∈ line[ℝ, A, D]) (h2 : P ∈ line[ℝ, B, E]) :
    dist A P / dist P D * (1 / 2) * (3 / 2) = 1 ∧ dist A P / dist P D = 4 / 3 := by
  obtain ⟨r1, r2, r3⟩ := primer2_razmerji A B C D E (razlicna hn).2.1 hD h
  have h3 := menelaj_adc A B C D E P hn r3 hE h1 h2
  rw [r1, r2] at h3
  exact ⟨h3, by linarith⟩

/-- Razpolovišče stranice BC v trikotniku 0, 1, i.
pomozno -/
theorem raz_d : del 1 Complex.I (1 / 2) = midpoint ℝ (1 : ℂ) Complex.I := by
  rw [midpoint_eq_smul_add, invOf_eq_inv, del]; module

example := primer2_ap_pd 0 1 Complex.I _ _ _ tri_ok raz_d ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).2.1) raz_ae
  tri_p2.1 tri_p2.2

/-- Presečišče P premic AD in BE je med A in D, ko sta D in E v notranjosti stranic BC in CA.
pomozno -/
theorem p2_vmes (A B C D E P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (h1 : P ∈ line[ℝ, A, D]) (h2 : P ∈ line[ℝ, B, E]) : Sbtw ℝ A P D := by
  rw [kolin_iff] at hn
  obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨hCA, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨x, hx⟩ := premica.1 h1
  obtain ⟨y, hy⟩ := premica.1 h2
  have e1 : P - A = (x * (1 - d)) • (B - A) + (x * d) • (C - A) := by rw [hx]; simp only [del]; module
  have e2 : P - A = (1 - y) • (B - A) + (y * (1 - e)) • (C - A) := by rw [hy]; simp only [del]; module
  obtain ⟨a1, a2⟩ := koef hn (e1.symm.trans e2)
  have hK : 0 < 1 - e + d * e := by nlinarith
  have hxK : x = (1 - e) / (1 - e + d * e) := by
    rw [eq_div_iff hK.ne']; linear_combination (1 - e) * a1 + a2
  have h1e : 0 < 1 - e := by linarith
  have hx0 : 0 < x := by rw [hxK]; positivity
  have hx1 : x < 1 := by rw [hxK, div_lt_one hK]; nlinarith [mul_pos hd0 he0]
  have hAD : A ≠ del B C d := by
    intro h
    apply hn
    have h3 : dd (B - A) (del B C d - A) = d * dd (B - A) (C - A) := by
      simp only [dd, del, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    rw [← h, sub_self] at h3
    have h4 : dd (B - A) 0 = 0 := by simp [dd]
    rw [h4] at h3
    exact (mul_eq_zero.1 h3.symm).resolve_left hd0.ne'
  rw [hx]; exact del_vmes hAD hx0 hx1

/-- Korak 5: P leži med A in D, AP : PD = 4 : 3.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer2-odgovor
besedilo: »5. Odgovor: $P$ deli težiščnico v razmerju $AP : PD = 4 : 3$.« -/
theorem primer2_odgovor (A B C D E P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D = midpoint ℝ B C) (hE : Sbtw ℝ C E A)
    (h : dist A E / dist E C = 2 / 3) (h1 : P ∈ line[ℝ, A, D]) (h2 : P ∈ line[ℝ, B, E]) :
    3 * dist A P = 4 * dist P D ∧ dist A P / dist P D = 4 / 3 ∧ Sbtw ℝ A P D := by
  have hs : Sbtw ℝ B D C := by rw [hD]; exact sbtw_midpoint_of_ne ℝ (razlicna hn).2.1
  have h3 := (primer2_ap_pd A B C D E P hn hD hE h h1 h2).2
  have h4 : dist P D ≠ 0 := by intro h0; rw [h0, div_zero] at h3; norm_num at h3
  refine ⟨?_, h3, p2_vmes A B C D E P hn hs hE h1 h2⟩
  rw [div_eq_iff h4] at h3
  linarith

example := primer2_odgovor 0 1 Complex.I _ _ _ tri_ok raz_d ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).2.1) raz_ae
  tri_p2.1 tri_p2.2

/-! ## Primer 3: kje cesta prečka progo -/

/-- Korak 1: BD = 6, DC = 10, ceste sočasne.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer3-ceva
besedilo: »1. Ceva: $\frac{CE}{EA} \cdot \frac{AF}{FB} = \frac{DC}{BD} = \frac{10}{6} = \frac{5}{3}$.« -/
theorem primer3_ceva (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h16 : dist B C = 16) (h6 : dist B D = 6) :
    dist C E / dist E A * (dist A F / dist F B) = dist D C / dist B D ∧ dist D C / dist B D = 10 / 6 ∧
      (10 : ℝ) / 6 = 5 / 3 := by
  have h1 := hD.wbtw.dist_add_dist
  have h2 : dist D C = 10 := by linarith
  have h3 := ceva_poti A B C D E F hn hD hE hF h
  rw [h6, h2] at h3 ⊢
  exact ⟨by linarith, rfl, by norm_num⟩

/-- Trikotnik A = 16i, B = 0, C = 16 z deleži 3/8, 1/2, 5/8 in Q = −24.
pomozno -/
theorem tri_3 : ¬ Collinear ℝ {(⟨0, 16⟩ : ℂ), 0, 16} ∧ dist (0 : ℂ) 16 = 16 ∧ Sbtw ℝ (0 : ℂ) (del 0 16 (3 / 8)) 16 ∧
    Sbtw ℝ (16 : ℂ) (del 16 ⟨0, 16⟩ (1 / 2)) ⟨0, 16⟩ ∧ Sbtw ℝ (⟨0, 16⟩ : ℂ) (del ⟨0, 16⟩ 0 (5 / 8)) 0 ∧
    Socasne ⟨0, 16⟩ 0 16 (del 0 16 (3 / 8)) (del 16 ⟨0, 16⟩ (1 / 2)) (del ⟨0, 16⟩ 0 (5 / 8)) ∧
    dist (0 : ℂ) (del 0 16 (3 / 8)) = 6 ∧ (-24 : ℂ) ∈ line[ℝ, (0 : ℂ), 16] ∧
    (-24 : ℂ) ∈ line[ℝ, del 16 ⟨0, 16⟩ (1 / 2), del ⟨0, 16⟩ 0 (5 / 8)] := by
  have hn : ¬ Collinear ℝ {(⟨0, 16⟩ : ℂ), 0, 16} := by rw [kolin_iff]; norm_num [dd]
  obtain ⟨h1, h2, h3⟩ := razlicna hn
  have h4 : dist (0 : ℂ) 16 = 16 := razd (by norm_num) (by norm_num)
  refine ⟨hn, h4, del_vmes h2 (by norm_num) (by norm_num), del_vmes h3 (by norm_num) (by norm_num),
    del_vmes h1 (by norm_num) (by norm_num),
    (ceva_del hn (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num),
    ?_, premica.2 ⟨-3 / 2, ?_⟩, premica.2 ⟨4, ?_⟩⟩
  · rw [(odseka _ _ _).1, h4, abs_of_pos (by norm_num)]; norm_num
  · simp only [del]; apply Complex.ext <;> norm_num
  · simp only [del]; apply Complex.ext <;> norm_num

example := primer3_ceva _ _ _ _ _ _ tri_3.1 tri_3.2.2.1 tri_3.2.2.2.1 tri_3.2.2.2.2.1 tri_3.2.2.2.2.2.1 tri_3.2.1
  tri_3.2.2.2.2.2.2.1

/-- Q = EF ∩ BC in D z sočasnimi AD, BE, CF (v deležih): q(1 − d) + (1 − q)d = 0.
pomozno -/
theorem harmonicni {A B C E F Q : ℂ} (hn : ¬ Collinear ℝ {A, B, C}) {d : ℝ} (hd0 : 0 < d) (hd1 : d < 1)
    (hE : Sbtw ℝ C E A) (hF : Sbtw ℝ A F B) (h : Socasne A B C (del B C d) E F) (hQ : Q ∈ line[ℝ, B, C])
    (hQ' : Q ∈ line[ℝ, E, F]) : ∃ q : ℝ, Q = del B C q ∧ q * (1 - d) + (1 - q) * d = 0 := by
  obtain ⟨-, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨-, f, hf0, hf1, rfl⟩ := vmes hF
  rw [ceva_del hn hd0 hd1 he0 he1] at h
  obtain ⟨q, rfl⟩ := premica.1 hQ
  have hc := collinear_insert_of_mem_affineSpan_pair hQ'
  rw [menelaj_del hn] at hc
  refine ⟨q, rfl, ?_⟩
  have hp := mul_pos he0 hf0
  apply mul_left_cancel₀ hp.ne'
  linear_combination (1 - d) * hc + (1 - q) * h

/-- Korak 2: Menelaj za Q, E, F.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer3-menelaj
besedilo: »2. Menelaj za trikotnik $ABC$ in transverzalo $Q$, $E$, $F$: $\frac{BQ}{QC} \cdot \frac{5}{3} = 1$, torej $\frac{BQ}{QC} = \frac{3}{5}$.« -/
theorem primer3_menelaj (A B C D E F Q : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h16 : dist B C = 16) (h6 : dist B D = 6) (hQ : Q ∈ line[ℝ, B, C])
    (hQ' : Q ∈ line[ℝ, E, F]) :
    dist B Q / dist Q C * (dist C E / dist E A) * (dist A F / dist F B) = 1 ∧ dist B Q / dist Q C * (5 / 3) = 1 ∧
      dist B Q / dist Q C = 3 / 5 := by
  obtain ⟨c1, c2, c3⟩ := primer3_ceva A B C D E F hn hD hE hF h h16 h6
  obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
  obtain ⟨q, rfl, hq⟩ := harmonicni hn hd0 hd1 hE hF h hQ hQ'
  rw [(odseka B C d).1, h16, abs_of_pos hd0] at h6
  have hd : d = 3 / 8 := by linarith
  have hq' : q = -3 / 2 := by rw [hd] at hq; linarith
  have r : dist B (del B C q) / dist (del B C q) C = 3 / 5 := by
    rw [razmerje hBC, hq']; norm_num [abs_div]
  refine ⟨?_, by rw [r]; norm_num, r⟩
  rw [mul_assoc, c1, c2, r]; norm_num

example := primer3_menelaj _ _ _ _ _ _ _ tri_3.1 tri_3.2.2.1 tri_3.2.2.2.1 tri_3.2.2.2.2.1 tri_3.2.2.2.2.2.1 tri_3.2.1
  tri_3.2.2.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.2

/-- Korak 3: E, F v notranjosti stranic, Q na premicah EF in BC; Q je na podaljšku, pri BQ < QC je B med Q in C.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer3-lega
besedilo: »3. $E$ in $F$ ležita na stranicah, zato je $Q$ na podaljšku. Ker je $BQ < QC$, leži onkraj $B$.« -/
theorem primer3_lega (A B C E F Q : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hE : Sbtw ℝ C E A) (hF : Sbtw ℝ A F B)
    (hQ : Q ∈ line[ℝ, B, C]) (hQ' : Q ∈ line[ℝ, E, F]) (h : dist B Q < dist Q C) :
    Q ∉ segment ℝ B C ∧ Sbtw ℝ Q B C := by
  obtain ⟨-, hBC, -⟩ := razlicna hn
  obtain ⟨-, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨-, f, hf0, hf1, rfl⟩ := vmes hF
  obtain ⟨q, rfl⟩ := premica.1 hQ
  have hc := collinear_insert_of_mem_affineSpan_pair hQ'
  rw [menelaj_del hn] at hc
  have p1 := mul_pos he0 hf0
  have p2 := mul_pos (sub_pos.2 he1) (sub_pos.2 hf1)
  have hneg : q * (1 - q) < 0 := by
    by_contra h0
    push Not at h0
    have h1 : q * (e * f) = -((1 - q) * ((1 - e) * (1 - f))) := by linear_combination hc
    have h2 : q ^ 2 * (e * f) = -(q * (1 - q) * ((1 - e) * (1 - f))) := by linear_combination q * h1
    have h3 : 0 ≤ q * (1 - q) * ((1 - e) * (1 - f)) := mul_nonneg h0 p2.le
    have h4 : q ^ 2 * (e * f) ≤ 0 := by linarith
    have h5 : q = 0 := by
      by_contra h6
      have : 0 < q ^ 2 * (e * f) := by positivity
      linarith
    rw [h5] at h1
    linarith
  refine ⟨(podaljsek hBC q).2 hneg, ?_⟩
  rw [(odseka B C q).1, (odseka B C q).2] at h
  have hlt : |q| < |1 - q| := lt_of_mul_lt_mul_right h dist_nonneg
  rw [← sq_lt_sq] at hlt
  have q0 : q < 0 := by
    by_contra h0
    push Not at h0
    nlinarith
  have hq1 : 0 < 1 - q := by linarith
  have hne : del B C q ≠ C := by
    intro h0
    have : |1 - q| * dist B C = 0 := by rw [← (odseka B C q).2, h0, dist_self]
    rw [abs_of_pos hq1] at this
    exact (mul_pos hq1 (dist_pos.2 hBC)).ne' this
  have hB : B = del (del B C q) C (-q / (1 - q)) := by
    have h1 : C - del B C q = (1 - q) • (C - B) := by rw [del]; module
    rw [del, h1, smul_smul, div_mul_cancel₀ _ hq1.ne', del]; module
  have := del_vmes hne (d := -q / (1 - q)) (div_pos (by linarith) hq1) ((div_lt_one hq1).2 (by linarith))
  rwa [← hB] at this

example := primer3_lega _ _ _ _ _ _ tri_3.1 tri_3.2.2.2.1 tri_3.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.1
  tri_3.2.2.2.2.2.2.2.2 (by
    rw [show dist (0 : ℂ) (-24) = 24 from razd (by norm_num) (by norm_num),
      show dist (-24 : ℂ) 16 = 40 from razd (by norm_num) (by norm_num)]; norm_num)

/-- Korak 4: enačba za razdaljo q ≥ 0 ima edino rešitev 24.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer3-q
besedilo: »4. Označimo $QB = q$. Enačba $\frac{q}{q + 16} = \frac{3}{5}$ da $5q = 3q + 48$, torej $q = 24$.« -/
theorem primer3_q (q : ℝ) (hq : 0 ≤ q) : (q / (q + 16) = 3 / 5 ↔ 5 * q = 3 * q + 48) ∧ (5 * q = 3 * q + 48 ↔ q = 24) := by
  constructor
  · rw [div_eq_div_iff (by linarith) (by norm_num)]
    constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

example := primer3_q 24 (by norm_num)

/-- Korak 5: Q je na podaljšku, 24 od B.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer3-odgovor
besedilo: »5. Odgovor: cesta prečka podaljšek proge $24\,\mathrm{km}$ od $B$.« -/
theorem primer3_odgovor (A B C D E F Q : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h16 : dist B C = 16) (h6 : dist B D = 6) (hQ : Q ∈ line[ℝ, B, C])
    (hQ' : Q ∈ line[ℝ, E, F]) : Sbtw ℝ Q B C ∧ dist Q B = 24 := by
  have hr := (primer3_menelaj A B C D E F Q hn hD hE hF h h16 h6 hQ hQ').2.2
  have h0 : dist Q C ≠ 0 := by intro h0; rw [h0, div_zero] at hr; norm_num at hr
  have h1 : 0 < dist Q C := lt_of_le_of_ne dist_nonneg h0.symm
  rw [div_eq_iff h0] at hr
  have hs := (primer3_lega A B C E F Q hn hE hF hQ hQ' (by linarith)).2
  have h2 := hs.wbtw.dist_add_dist
  rw [dist_comm Q B] at h2 ⊢
  exact ⟨hs, by linarith⟩

example := primer3_odgovor _ _ _ _ _ _ _ tri_3.1 tri_3.2.2.1 tri_3.2.2.2.1 tri_3.2.2.2.2.1 tri_3.2.2.2.2.2.1 tri_3.2.1
  tri_3.2.2.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.2

/-- Opazi: Q (na premicah BC in EF) deli BC v istem razmerju kot D; če je D' razpolovišče BC in so AD', BE', CF' sočasne, je
E'F' ∥ BC.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#opazi
besedilo: »Opazi: $\frac{BQ}{QC} = \frac{BD}{DC}$. Točka $Q$ deli $BC$ od zunaj v istem razmerju kot $D$ od znotraj. Če bi bil $D$ razpolovišče, bi bila $EF$ vzporedna z $BC$.« -/
theorem opazi (A B C D E F Q E' F' : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (hQ : Q ∈ line[ℝ, B, C]) (hQ' : Q ∈ line[ℝ, E, F])
    (hE' : Sbtw ℝ C E' A) (hF' : Sbtw ℝ A F' B) (h' : Socasne A B C (midpoint ℝ B C) E' F') :
    dist B Q / dist Q C = dist B D / dist D C ∧ Q ∉ segment ℝ B C ∧ ∃ k : ℝ, k ≠ 0 ∧ E' - F' = k • (C - B) := by
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
    obtain ⟨q, rfl, hq⟩ := harmonicni hn hd0 hd1 hE hF h hQ hQ'
    have h1d : 0 < 1 - d := by linarith
    have hq1 : 1 - q ≠ 0 := by
      intro h0
      rw [h0, zero_mul, add_zero] at hq
      have : q = 0 := (mul_eq_zero.1 hq).resolve_right h1d.ne'
      linarith
    rw [razmerje' hBC hd0 hd1, razmerje hBC, ← abs_div]
    have : q / (1 - q) = -(d / (1 - d)) := by
      rw [← neg_div, div_eq_div_iff hq1 h1d.ne']; linarith
    rw [this, abs_neg, abs_of_pos (div_pos hd0 h1d)]
  · obtain ⟨hBC, d, hd0, hd1, rfl⟩ := vmes hD
    obtain ⟨q, rfl, hq⟩ := harmonicni hn hd0 hd1 hE hF h hQ hQ'
    rw [podaljsek hBC]
    by_contra h0
    push Not at h0
    have h1d : 0 < 1 - d := by linarith
    have h1 : q ^ 2 * (1 - d) + q * (1 - q) * d = 0 := by linear_combination q * hq
    have h2 : 0 ≤ q * (1 - q) * d := mul_nonneg h0 hd0.le
    have h5 : q = 0 := by
      by_contra h6
      have : 0 < q ^ 2 * (1 - d) := by positivity
      linarith
    rw [h5] at hq
    linarith
  · obtain ⟨-, e, he0, he1, rfl⟩ := vmes hE'
    obtain ⟨-, f, hf0, hf1, rfl⟩ := vmes hF'
    have hm : midpoint ℝ B C = del B C (1 / 2) := by rw [midpoint_eq_smul_add, invOf_eq_inv, del]; module
    rw [hm, ceva_del hn (by norm_num) (by norm_num) he0 he1] at h'
    have hef : e = 1 - f := by linarith
    refine ⟨f, hf0.ne', ?_⟩
    rw [hef]; simp only [del]; module

example := opazi _ _ _ _ _ _ _ _ _ tri_3.1 tri_3.2.2.1 tri_3.2.2.2.1 tri_3.2.2.2.2.1 tri_3.2.2.2.2.2.1
  tri_3.2.2.2.2.2.2.2.1 tri_3.2.2.2.2.2.2.2.2 tri_3.2.2.2.1
  (del_vmes (razlicna tri_3.1).1 (d := 1 / 2) (by norm_num) (by norm_num)) (by
    have hm : midpoint ℝ (0 : ℂ) 16 = del 0 16 (1 / 2) := by rw [midpoint_eq_smul_add, invOf_eq_inv, del]; module
    rw [hm, ceva_del tri_3.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    norm_num)

/-! ## Primer 4: obvoznica -/

/-- Menelajev izrek v eno smer: D, E, F na premici, E in F v notranjosti stranic CA in AB, D na nosilki BC.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#menelaj-obvoznica
besedilo: »Menelajev izrek: $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$, ker so $D$, $E$, $F$ na premici« -/
theorem menelaj_obvoznica (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D ∈ line[ℝ, B, C]) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Collinear ℝ {D, E, F}) :
    dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 := by
  obtain ⟨-, hBC, -⟩ := razlicna hn
  obtain ⟨hCA, e, he0, he1, rfl⟩ := vmes hE
  obtain ⟨hAB, f, hf0, hf1, rfl⟩ := vmes hF
  obtain ⟨d, rfl⟩ := premica.1 hD
  rw [menelaj_del hn] at h
  have h1e : 0 < 1 - e := by linarith
  have h1f : 0 < 1 - f := by linarith
  have h1 : d * (e * f) = -((1 - d) * ((1 - e) * (1 - f))) := by linear_combination h
  have h2 : |d| * (e * f) = |1 - d| * ((1 - e) * (1 - f)) := by
    have := congrArg abs h1
    rwa [abs_neg, abs_mul, abs_mul (1 - d), abs_of_pos (mul_pos he0 hf0), abs_of_pos (mul_pos h1e h1f)] at this
  have h3 : |1 - d| ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at h2
    have h4 := (mul_eq_zero.1 h2).resolve_right (mul_pos he0 hf0).ne'
    rw [abs_eq_zero] at h0 h4
    linarith
  rw [razmerje hBC, razmerje' hCA he0 he1, razmerje' hAB hf0 hf1, div_mul_div_comm, div_mul_div_comm,
    div_eq_one_iff_eq (mul_ne_zero (mul_ne_zero h3 h1e.ne') h1f.ne')]
  linear_combination h2

/-- Trikotnik A = 6i, B = 0, C = 6 z deležema 3/4 in 1/3 ter D = −12.
pomozno -/
theorem tri_4 : ¬ Collinear ℝ {(⟨0, 6⟩ : ℂ), 0, 6} ∧ dist (0 : ℂ) 6 = 6 ∧ Sbtw ℝ (6 : ℂ) (del 6 ⟨0, 6⟩ (3 / 4)) ⟨0, 6⟩ ∧
    Sbtw ℝ (⟨0, 6⟩ : ℂ) (del ⟨0, 6⟩ 0 (1 / 3)) 0 ∧ (del 0 6 (-2)) ∈ line[ℝ, (0 : ℂ), 6] ∧
    Collinear ℝ {del 0 6 (-2), del 6 ⟨0, 6⟩ (3 / 4), del ⟨0, 6⟩ 0 (1 / 3)} ∧
    dist (6 : ℂ) (del 6 ⟨0, 6⟩ (3 / 4)) / dist (del 6 ⟨0, 6⟩ (3 / 4)) ⟨0, 6⟩ = 3 ∧
    dist (⟨0, 6⟩ : ℂ) (del ⟨0, 6⟩ 0 (1 / 3)) / dist (del ⟨0, 6⟩ 0 (1 / 3)) 0 = 1 / 2 := by
  have hn : ¬ Collinear ℝ {(⟨0, 6⟩ : ℂ), 0, 6} := by rw [kolin_iff]; norm_num [dd]
  obtain ⟨h1, h2, h3⟩ := razlicna hn
  refine ⟨hn, razd (by norm_num) (by norm_num), del_vmes h3 (by norm_num) (by norm_num),
    del_vmes h1 (by norm_num) (by norm_num), premica.2 ⟨_, rfl⟩, (menelaj_del hn _ _ _).2 (by norm_num), ?_, ?_⟩
  · rw [razmerje' h3 (by norm_num) (by norm_num)]; norm_num
  · rw [razmerje' h1 (by norm_num) (by norm_num)]; norm_num

example := menelaj_obvoznica _ _ _ _ _ _ tri_4.1 tri_4.2.2.2.2.1 tri_4.2.2.1 tri_4.2.2.2.1 tri_4.2.2.2.2.2.1

/-- Korak 1: CE : EA = 3 : 1, AF : FB = 1 : 2.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer4-vstavimo
besedilo: »1. Vstavimo: $\frac{BD}{DC} \cdot 3 \cdot \frac{1}{2} = 1$.« -/
theorem primer4_vstavimo (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D ∈ line[ℝ, B, C]) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Collinear ℝ {D, E, F}) (h1 : dist C E / dist E A = 3) (h2 : dist A F / dist F B = 1 / 2) :
    dist B D / dist D C * 3 * (1 / 2) = 1 := by
  have h3 := menelaj_obvoznica A B C D E F hn hD hE hF h
  rwa [h1, h2] at h3

example := primer4_vstavimo _ _ _ _ _ _ tri_4.1 tri_4.2.2.2.2.1 tri_4.2.2.1 tri_4.2.2.2.1 tri_4.2.2.2.2.2.1
  tri_4.2.2.2.2.2.2.1 tri_4.2.2.2.2.2.2.2

/-- Rešitev primera 4: BC = 6.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#primer4-resitev
besedilo: »$\frac{BD}{DC} = \frac{2}{3}$. $E$ in $F$ sta na stranicah, zato je $D$ na podaljšku, in ker je $BD < DC$, onkraj $B$. Iz $\frac{x}{x + 6} = \frac{2}{3}$ sledi $x = 12$: $D$ je $12\,\mathrm{km}$ od $B$.« -/
theorem primer4_resitev (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : D ∈ line[ℝ, B, C]) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Collinear ℝ {D, E, F}) (h1 : dist C E / dist E A = 3) (h2 : dist A F / dist F B = 1 / 2)
    (h6 : dist B C = 6) :
    dist B D / dist D C = 2 / 3 ∧ D ∉ segment ℝ B C ∧ dist B D < dist D C ∧ Sbtw ℝ D B C ∧
      (∀ x : ℝ, 0 ≤ x → (x / (x + 6) = 2 / 3 ↔ x = 12)) ∧ dist B D = 12 := by
  have hr : dist B D / dist D C = 2 / 3 := by
    have := primer4_vstavimo A B C D E F hn hD hE hF h h1 h2; linarith
  have h0 : dist D C ≠ 0 := by intro h0; rw [h0, div_zero] at hr; norm_num at hr
  have hp : 0 < dist D C := lt_of_le_of_ne dist_nonneg h0.symm
  have hr' := hr
  rw [div_eq_iff h0] at hr'
  have hlt : dist B D < dist D C := by linarith
  have hEF : E ≠ F := by
    intro h3
    obtain ⟨-, e, he0, he1, rfl⟩ := vmes hE
    obtain ⟨-, f, hf0, hf1, rfl⟩ := vmes hF
    have h4 : (1 - e) • (C - A) + (0 : ℝ) • (B - A) = (0 : ℝ) • (C - A) + f • (B - A) := by
      have h5 : del C A e - A = del A B f - A := by rw [h3]
      simp only [del] at h5
      calc (1 - e) • (C - A) + (0 : ℝ) • (B - A) = C + e • (A - C) - A := by module
        _ = A + f • (B - A) - A := h5
        _ = _ := by module
    rw [kolin_iff] at hn
    have h6 := koef (u := C - A) (v := B - A) (by
      intro h7; apply hn; simp only [dd] at h7 ⊢; linear_combination -h7) h4
    linarith [h6.1]
  have hQ' : D ∈ line[ℝ, E, F] := h.mem_affineSpan_of_mem_of_ne (by simp) (by simp) (by simp) hEF
  obtain ⟨l1, l2⟩ := primer3_lega A B C E F D hn hE hF hD hQ' hlt
  have h7 := l2.wbtw.dist_add_dist
  rw [dist_comm D B] at h7
  refine ⟨hr, l1, hlt, l2, fun x hx => ?_, by linarith⟩
  rw [div_eq_div_iff (by linarith) (by norm_num)]
  constructor <;> intro h <;> linarith

example := primer4_resitev _ _ _ _ _ _ tri_4.1 tri_4.2.2.2.2.1 tri_4.2.2.1 tri_4.2.2.2.1 tri_4.2.2.2.2.2.1
  tri_4.2.2.2.2.2.2.1 tri_4.2.2.2.2.2.2.2 tri_4.2.1

/-! ## Povzetek in druge razlage -/

/-- Povzetek: Cevov izrek (D, E, F v notranjosti stranic).
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#povzetek-ceva
besedilo: »- Cevov izrek: za $D$, $E$, $F$ v notranjosti stranic so $AD$, $BE$, $CF$ sočasne natanko tedaj, ko je $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$.« -/
theorem povzetek_ceva (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) :
    (∃ P : ℂ, P ∈ line[ℝ, A, D] ∧ P ∈ line[ℝ, B, E] ∧ P ∈ line[ℝ, C, F]) ↔
      dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 := ceva A B C D E F hn hD hE hF

example := povzetek_ceva 0 1 Complex.I _ _ _ tri_ok ((tri_tocke (3 / 5) (by norm_num) (by norm_num)).1)
  ((tri_tocke (1 / 4) (by norm_num) (by norm_num)).2.1) ((tri_tocke (2 / 3) (by norm_num) (by norm_num)).2.2)

/-- Menjalnice: 1 evro → 3/2 X → (3/2)·(1/3) Y → 1 evro.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#menjalnice
besedilo: »Če zamenjaš evro v krogu, se vrneš z $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$ evrom« -/
theorem menjalnice (x : ℝ) : x * (3 / 2) * (1 / 3) * 2 = x ∧ (3 : ℝ) / 2 * (1 / 3) * 2 = 1 := ⟨by ring, by norm_num⟩

/-- Masne točke: uteži 1, 2, 3 v A, B, C. D, E, F so težišča parov, T težišče vseh treh (vsota momentov je 0); T leži na daljicah
AD, BE, CF.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#utezi
besedilo: »Uteži v $B$ in $C$ sami bi uravnovesila točka $D$ na $BC$, bližje težji uteži: $\frac{BD}{DC} = \frac{3}{2}$. Enako dobimo $\frac{CE}{EA} = \frac{1}{3}$ in $\frac{AF}{FB} = 2$. Ravnovesna točka vseh treh uteži leži na vseh treh daljicah $AD$, $BE$, $CF$, zato se te sekajo v eni točki. Zmnožek razmerij je $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$, kot na prvi risbi.« -/
theorem utezi (A B C D E F P : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : (2 : ℝ) • (B - D) + (3 : ℝ) • (C - D) = 0)
    (hE : (3 : ℝ) • (C - E) + (1 : ℝ) • (A - E) = 0) (hF : (1 : ℝ) • (A - F) + (2 : ℝ) • (B - F) = 0)
    (hP : (1 : ℝ) • (A - P) + (2 : ℝ) • (B - P) + (3 : ℝ) • (C - P) = 0) :
    dist B D / dist D C = 3 / 2 ∧ dist C E / dist E A = 1 / 3 ∧ dist A F / dist F B = 2 ∧
    (P ∈ segment ℝ A D ∧ P ∈ segment ℝ B E ∧ P ∈ segment ℝ C F) ∧ (3 : ℝ) / 2 * (1 / 3) * 2 = 1 := by
  obtain ⟨hAB, hBC, hCA⟩ := razlicna hn
  have eD : D = del B C (3 / 5) := by
    have : D = B + (3 / 5 : ℝ) • (C - B) - (1 / 5 : ℝ) • ((2 : ℝ) • (B - D) + (3 : ℝ) • (C - D)) := by module
    rw [hD] at this; rw [del, this]; simp
  have eE : E = del C A (1 / 4) := by
    have : E = C + (1 / 4 : ℝ) • (A - C) - (1 / 4 : ℝ) • ((3 : ℝ) • (C - E) + (1 : ℝ) • (A - E)) := by module
    rw [hE] at this; rw [del, this]; simp
  have eF : F = del A B (2 / 3) := by
    have : F = A + (2 / 3 : ℝ) • (B - A) - (1 / 3 : ℝ) • ((1 : ℝ) • (A - F) + (2 : ℝ) • (B - F)) := by module
    rw [hF] at this; rw [del, this]; simp
  have eP : P = (1 / 6 : ℝ) • A + (1 / 3 : ℝ) • B + (1 / 2 : ℝ) • C := by
    have : P = (1 / 6 : ℝ) • A + (1 / 3 : ℝ) • B + (1 / 2 : ℝ) • C -
      (1 / 6 : ℝ) • ((1 : ℝ) • (A - P) + (2 : ℝ) • (B - P) + (3 : ℝ) • (C - P)) := by module
    rw [hP] at this; rw [this]; simp
  rw [eD, eE, eF, eP]
  refine ⟨?_, ?_, ?_, ⟨?_, ?_, ?_⟩, by norm_num⟩
  · rw [razmerje' hBC (by norm_num) (by norm_num)]; norm_num
  · rw [razmerje' hCA (by norm_num) (by norm_num)]; norm_num
  · rw [razmerje' hAB (by norm_num) (by norm_num)]; norm_num
  · rw [segment_eq_image']; exact ⟨5 / 6, by norm_num, by simp only [del]; module⟩
  · rw [segment_eq_image']; exact ⟨2 / 3, by norm_num, by simp only [del]; module⟩
  · rw [segment_eq_image']; exact ⟨1 / 2, by norm_num, by simp only [del]; module⟩

example := utezi 0 1 Complex.I ⟨2 / 5, 3 / 5⟩ ⟨0, 3 / 4⟩ ⟨2 / 3, 0⟩ ⟨1 / 3, 1 / 2⟩ tri_ok (by apply Complex.ext <;> norm_num)
  (by apply Complex.ext <;> norm_num) (by apply Complex.ext <;> norm_num) (by apply Complex.ext <;> norm_num)

/-! ## Preveri se -/

/-- Kviz 2: BD = 2, DC = 4, CE = 3, EA = 1, AB = 5, ceste sočasne; AF = 2.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#kviz-af
besedilo: »> $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = \frac{1}{2} \cdot 3 \cdot \frac{AF}{FB} = 1$, torej $\frac{AF}{FB} = \frac{2}{3}$ in $AF = \frac{2}{5} \cdot 5 = 2\,\mathrm{km}$.« -/
theorem kviz_af (A B C D E F : ℂ) (hn : ¬ Collinear ℝ {A, B, C}) (hD : Sbtw ℝ B D C) (hE : Sbtw ℝ C E A)
    (hF : Sbtw ℝ A F B) (h : Socasne A B C D E F) (h1 : dist B D = 2) (h2 : dist D C = 4) (h3 : dist C E = 3)
    (h4 : dist E A = 1) (h5 : dist A B = 5) :
    dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 / 2 * 3 * (dist A F / dist F B) ∧
    1 / 2 * 3 * (dist A F / dist F B) = 1 ∧ dist A F / dist F B = 2 / 3 ∧ dist A F = 2 / 5 * 5 ∧ (2 : ℝ) / 5 * 5 = 2 := by
  have h6 := ceva_poti A B C D E F hn hD hE hF h
  have h7 : dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1 / 2 * 3 * (dist A F / dist F B) := by
    rw [h1, h2, h3, h4]; norm_num
  rw [h7] at h6
  have h8 : dist A F / dist F B = 2 / 3 := by linarith
  have h9 := hF.wbtw.dist_add_dist
  have h10 : 0 < dist F B := dist_pos.2 hF.ne_right
  refine ⟨h7, h6, h8, ?_, by norm_num⟩
  rw [div_eq_iff h10.ne'] at h8
  linarith

/-- Trikotnik s stranicami AB = 5, BC = 6, CA = 4 in deleži 1/3, 3/4, 2/5.
pomozno -/
theorem tri_k : ¬ Collinear ℝ {(0 : ℂ), 5, ⟨1 / 2, 3 * √7 / 2⟩} ∧ dist (0 : ℂ) 5 = 5 ∧ dist (5 : ℂ) ⟨1 / 2, 3 * √7 / 2⟩ = 6 ∧
    dist (⟨1 / 2, 3 * √7 / 2⟩ : ℂ) 0 = 4 := by
  have h : √7 ^ 2 = 7 := Real.sq_sqrt (by norm_num)
  have h0 : 0 < √7 := Real.sqrt_pos.2 (by norm_num)
  refine ⟨?_, razd (by norm_num) (by norm_num), razd (by norm_num) ?_, razd (by norm_num) ?_⟩
  · rw [kolin_iff]; simp [dd]
  · simp only [Complex.re_ofNat, Complex.im_ofNat]; linear_combination (9 / 4) * h
  · simp only [Complex.zero_re, Complex.zero_im]; linear_combination (9 / 4) * h

example := kviz_af _ _ _ _ _ _ tri_k.1 (del_vmes (razlicna tri_k.1).2.1 (d := 1 / 3) (by norm_num) (by norm_num))
  (del_vmes (razlicna tri_k.1).2.2 (d := 3 / 4) (by norm_num) (by norm_num))
  (del_vmes (razlicna tri_k.1).1 (d := 2 / 5) (by norm_num) (by norm_num))
  ((ceva_del tri_k.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
  (by rw [(odseka _ _ _).1, tri_k.2.2.1, abs_of_pos (by norm_num)]; norm_num)
  (by rw [(odseka _ _ _).2, tri_k.2.2.1, abs_of_pos (by norm_num)]; norm_num)
  (by rw [(odseka _ _ _).1, tri_k.2.2.2, abs_of_pos (by norm_num)]; norm_num)
  (by rw [(odseka _ _ _).2, tri_k.2.2.2, abs_of_pos (by norm_num)]; norm_num) tri_k.2.1

/-- Kviz 2, napaka 3: enačba (1/2)·3·x = 1 ima rešitev 2/3, ne 3/2; obrnjeno razmerje 3/2 da AF = 3.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#kviz-obrnjeno
besedilo: »Razmerje si obrnil: iz Ceve sledi $\frac{AF}{FB} = \frac{2}{3}$, ne $\frac{3}{2}$.« -/
theorem kviz_obrnjeno (x : ℝ) : (1 / 2 * 3 * x = 1 ↔ x = 2 / 3) ∧ (2 : ℝ) / 3 ≠ 3 / 2 ∧ (3 : ℝ) / (3 + 2) * 5 = 3 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Pogosta napaka 1: če v zmnožku razmerij x·y·z = 1 (y = CE/EA) ulomek y obrnemo, je zmnožek še 1 natanko tedaj, ko je y = 1
(E razpolovišče CA).
pomozno -/
theorem obrnjen (x y z : ℝ) (hy : 0 < y) (h : x * y * z = 1) : x * y⁻¹ * z = 1 ↔ y = 1 := by
  have hxz : x * z = y⁻¹ := by field_simp; linarith
  rw [show x * y⁻¹ * z = y⁻¹ * (x * z) by ring, hxz]
  constructor
  · intro h1
    have : y ^ 2 = 1 := by field_simp at h1; linarith
    nlinarith
  · rintro rfl; norm_num

example := obrnjen (3 / 2) (1 / 3) 2 (by norm_num) (by norm_num)

/-- Pogosta napaka 1: če je BD/DC · CE/EA · AF/FB = 1 (Ceva ali Menelaj) in E ni oglišče, je zmnožek z obrnjenim srednjim ulomkom
EA/CE enak 1 natanko tedaj, ko je CE = EA; sicer ni 1.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#napaka-obrnjen
besedilo: »Toda en ulomek je obrnjen, zato zmnožek v splošnem ni več $1$ (razen če je $CE = EA$).« -/
theorem napaka_obrnjen (A B C D E F : ℂ) (hC : C ≠ E) (hA : E ≠ A)
    (h : dist B D / dist D C * (dist C E / dist E A) * (dist A F / dist F B) = 1) :
    dist B D / dist D C * (dist E A / dist C E) * (dist A F / dist F B) = 1 ↔ dist C E = dist E A := by
  have h1 := dist_pos.2 hC
  have h2 := dist_pos.2 hA
  have := obrnjen _ _ _ (div_pos h1 h2) h
  rwa [inv_div, div_eq_one_iff_eq h2.ne'] at this

example := napaka_obrnjen 0 2 (2 * Complex.I) (1 + Complex.I) Complex.I 1
  (by intro h; have := congrArg Complex.im h; norm_num at this) (by intro h; have := congrArg Complex.im h; norm_num at this)
  (by
    rw [show dist (2 : ℂ) (1 + Complex.I) = √2 by rw [Complex.dist_eq_re_im]; norm_num,
      show dist (1 + Complex.I) (2 * Complex.I) = √2 by rw [Complex.dist_eq_re_im]; norm_num,
      show dist (2 * Complex.I) Complex.I = 1 from razd (by norm_num) (by norm_num),
      show dist Complex.I (0 : ℂ) = 1 from razd (by norm_num) (by norm_num),
      show dist (0 : ℂ) 1 = 1 from razd (by norm_num) (by norm_num),
      show dist (1 : ℂ) 2 = 1 from razd (by norm_num) (by norm_num)]
    field_simp)

/-- Kviz 2, napaka 4,29: CE = 3, EA = 1; obrnjen ulomek EA/CE = 1/3 da x = 6 in AF = 6/7 · 5 ≈ 4,29.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#kviz-ca
besedilo: »Ulomek za $CA$ si zapisal kot $\frac{EA}{CE}$. Obhod v krogu da $\frac{CE}{EA} = 3$.« -/
theorem kviz_ca (C E A : ℂ) (h3 : dist C E = 3) (h1 : dist E A = 1) : dist C E / dist E A = 3 ∧
    (∀ x : ℝ, 1 / 2 * (dist E A / dist C E) * x = 1 ↔ x = 6) ∧ |(6 : ℝ) / (6 + 1) * 5 - 4.29| < 0.005 := by
  rw [h3, h1]
  refine ⟨by norm_num, fun x => ?_, by norm_num [abs_lt]⟩
  constructor <;> intro h <;> linarith

example := kviz_ca 0 3 4 (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num))

/-- Kviz 2, napaka 2,5: BD = 2, DC = 4, D med B in C; z BD/BC = 2/6 dobimo x = 1 in AF = 2,5.
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#kviz-del-celota
besedilo: »Vzel si del proti celoti, $\frac{BD}{BC} = \frac{2}{6}$. V ulomku sta oba dela stranice: $\frac{BD}{DC} = \frac{2}{4}$.« -/
theorem kviz_del_celota (B C D : ℂ) (hD : Sbtw ℝ B D C) (h2 : dist B D = 2) (h4 : dist D C = 4) :
    dist B D / dist B C = 2 / 6 ∧ dist B D / dist D C = 2 / 4 ∧ (∀ x : ℝ, 2 / 6 * 3 * x = 1 ↔ x = 1) ∧
      (1 : ℝ) / (1 + 1) * 5 = 2.5 := by
  have h := hD.wbtw.dist_add_dist
  refine ⟨by rw [← h, h2, h4]; norm_num, by rw [h2, h4], fun x => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

example := kviz_del_celota _ _ _ (del_vmes (razlicna tri_k.1).2.1 (d := 1 / 3) (by norm_num) (by norm_num))
  (by rw [(odseka _ _ _).1, tri_k.2.2.1, abs_of_pos (by norm_num)]; norm_num)
  (by rw [(odseka _ _ _).2, tri_k.2.2.1, abs_of_pos (by norm_num)]; norm_num)

/-- Kviz 4: merilo 1 : 50 000, 1 cm je v naravi 50 000 cm = 0,5 km (1 km = 100 000 cm); 2 cm² ustreza 0,5 km².
trditev: MAT-TEK-SS/podobnost-menelaj-in-ceva#kviz-jezero
besedilo: »> $1\,\mathrm{cm}^2$ na zemljevidu je $(0{,}5\,\mathrm{km})^2 = 0{,}25\,\mathrm{km}^2$, zato $2\,\mathrm{cm}^2$ ustreza $0{,}5\,\mathrm{km}^2$.« -/
theorem kviz_jezero : (50000 : ℝ) / 100000 = 0.5 ∧ (0.5 : ℝ) ^ 2 = 0.25 ∧ (2 : ℝ) * 0.25 = 0.5 ∧
    (2 : ℝ) * 50000 ^ 2 / 100000 ^ 2 = 0.5 := by norm_num

end Evklid.Lekcije.MAT_TEK_SS.PodobnostMenelajInCeva
