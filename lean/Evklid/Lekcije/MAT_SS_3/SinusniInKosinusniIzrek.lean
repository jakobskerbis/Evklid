/-
vir: content/lessons/MAT-SS-3/sinusni-in-kosinusni-izrek.md
sha256: cefc8db21dd82069999b966fa9cd425d8109115c56fd98a94fd8aded378320d1
Model: `Trikotnik a b c α β γ` pomeni, da v evklidski ravnini obstajajo nekolinearne točke A, B, C z |BC| = a, |CA| = b,
|AB| = c in koti α, β, γ pri njih; `Ocrtan … R` doda krožnico s polmerom R skozi vsa tri oglišča. Naloge so trditve o takem
trikotniku; da trikotnik s podatki obstaja, povedo `sas`, `sss`, `asa`, kdaj obstaja pri dveh stranicah in kotu nasproti
ene, pa `ssa`. Enote (m, km, cm) so izpuščene.
Ni v Leanu: simulacija »Sinusni in kosinusni izrek«, slike in analogije (menjalni tečaj, Hawk-Eye, reka,
jadranje; dokazana je le monotonost c v γ, `sestilo`), seznam »Kateri izrek izbrati« in Postopek (navodila
metode), Preveri se 1 (izbira izreka glede na podatke; ni matematična trditev), točkovanje, besedila nalog, vprašanja in
ponujeni odgovori. Trikotnik je v
splošnih izrekih zapisan s točkami evklidskega prostora (`∠`, `dist`, Mathlibov `law_cos`, `law_sin`,
očrtana krožnica `Affine.Triangle.circumradius`); v številskih primerih so koti zapisani v radianih kot
θ·π/180, »≈« pa kot ocena |x − približek| < pol enote zadnjega mesta. Numerične vrednosti sin/cos so
dokazane s Taylorjevim polinomom stopnje 9 z ostankom (`Complex.exp_bound`, n = 10) in mejo
|π − 3,1415926536| ≤ 10⁻¹⁰ (`pi_gt_d20`, `pi_lt_d20`); arcsin/arccos z monotonostjo.
-/
module

public import Mathlib

public section


namespace Evklid.Lekcije.MAT_SS_3.SinusniInKosinusniIzrek

open Real EuclideanGeometry

/-! ## Pomožne numerične ocene -/
/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x` oddaljena od Taylorjevih
polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤ |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq
  have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9, Nat.factorial]
    push_cast
    ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb
  have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb
  have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb
  have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb
  constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
example : |(0:ℝ)| ≤ 1 := by norm_num
/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20
  have h2 := pi_lt_d20
  rw [abs_le]; constructor <;> norm_num at * <;> linarith
/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v `q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)
example : (0:ℝ) = 0 * 3.1415926536 / 180 ∧ (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ 57 := by norm_num
/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v `q = θ·3,1415926536/180` (`pi_blizu` in
Lipschitzova ocena `|sin x − sin q| ≤ |x − q|`).
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)
/-- Pomožna trditev: `cos θ° = sin (90 − θ)°`.
pomozno -/
theorem cos_v_sin (θ : ℝ) : Real.cos (θ * π / 180) = Real.sin ((90 - θ) * π / 180) := by rw [← Real.sin_pi_div_two_sub]; congr 1; ring
/-- Pomožna trditev: `sin θ° = cos (90 − θ)°`.
pomozno -/
theorem sin_v_cos (θ : ℝ) : Real.sin (θ * π / 180) = Real.cos ((90 - θ) * π / 180) := by rw [← Real.cos_pi_div_two_sub]; congr 1; ring
/-- Pomožna trditev: če je `lo² < y < hi²` (`0 ≤ lo`, `0 < hi`), je `lo < √y < hi`.
pomozno -/
theorem sqrt_med (y lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 < hi) (h1 : lo ^ 2 < y) (h2 : y < hi ^ 2) : lo < Real.sqrt y ∧ Real.sqrt y < hi :=
  ⟨(Real.lt_sqrt hlo).mpr h1, (Real.sqrt_lt' hhi).mpr h2⟩
example : (0:ℝ) ≤ 1 ∧ (0:ℝ) < 3 ∧ (1:ℝ) ^ 2 < 4 ∧ (4:ℝ) < 3 ^ 2 := by norm_num
/-- Pomožna trditev: če je `cos b < v < cos a` za `0 ≤ a < b ≤ π`, je `a < arccos v < b`.
pomozno -/
theorem arccos_med (v a b : ℝ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ π) (h1 : Real.cos b < v)
    (h2 : v < Real.cos a) : a < Real.arccos v ∧ Real.arccos v < b := by
  have hv1 : -1 ≤ v := (Real.neg_one_le_cos b).trans h1.le
  have hv2 : v ≤ 1 := h2.le.trans (Real.cos_le_one a)
  have hc := Real.cos_arccos hv1 hv2
  have ht0 := Real.arccos_nonneg v
  have htp := Real.arccos_le_pi v
  constructor
  · by_contra h
    push Not at h
    have : Real.cos a ≤ Real.cos (Real.arccos v) :=
      Real.cos_le_cos_of_nonneg_of_le_pi ht0 (hab.le.trans hb) h
    linarith
  · by_contra h
    push Not at h
    have : Real.cos (Real.arccos v) ≤ Real.cos b :=
      Real.cos_le_cos_of_nonneg_of_le_pi (ha.trans hab.le) htp h
    linarith
example : (0:ℝ) ≤ 0 ∧ (0:ℝ) < π ∧ Real.cos π < 0 ∧ (0:ℝ) < Real.cos 0 := by refine ⟨le_rfl, Real.pi_pos, by simp, by simp⟩
/-- Pomožna trditev: če je `sin a < v < sin b` za `−π/2 ≤ a < b ≤ π/2`, je `a < arcsin v < b`.
pomozno -/
theorem arcsin_med (v a b : ℝ) (ha : -(π / 2) ≤ a) (hab : a < b) (hb : b ≤ π / 2)
    (h1 : Real.sin a < v) (h2 : v < Real.sin b) : a < Real.arcsin v ∧ Real.arcsin v < b := by
  have hv1 : -1 ≤ v := (Real.neg_one_le_sin a).trans h1.le
  have hv2 : v ≤ 1 := h2.le.trans (Real.sin_le_one b)
  have hs := Real.sin_arcsin hv1 hv2
  have ht0 := Real.neg_pi_div_two_le_arcsin v
  have htp := Real.arcsin_le_pi_div_two v
  constructor
  · by_contra h
    push Not at h
    have : Real.sin (Real.arcsin v) ≤ Real.sin a :=
      Real.sin_le_sin_of_le_of_le_pi_div_two ht0 (hab.le.trans hb) h
    linarith
  · by_contra h
    push Not at h
    have : Real.sin b ≤ Real.sin (Real.arcsin v) :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (ha.trans hab.le) htp h
    linarith
example : Real.sin (-(π / 2)) < 0 ∧ (0:ℝ) < Real.sin (π / 2) := by simp

/-! ## Splošna pravila (trikotnik v evklidskem prostoru) -/
section Trikotnik
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
  [NormedAddTorsor V P]
/-- Razlaga in Povzetek, kosinusni izrek: za `a = |BC|`, `b = |CA|`, `c = |AB|` in kot `γ = ∠ACB` velja `c² = a² + b² − 2ab cos γ`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kosinusni-izrek
besedilo: »Tu pomaga **kosinusni izrek**: $$c^2 = a^2 + b^2 - 2ab\cos\gamma$$« -/
theorem kosinusni_izrek (A B C : P) : dist A B ^ 2 = dist B C ^ 2 + dist C A ^ 2 - 2 * dist B C * dist C A * Real.cos (∠ A C B) := by
  have h := EuclideanGeometry.law_cos A C B
  rw [dist_comm C A, dist_comm B C] at *
  nlinarith [h]
/-- Razlaga, sinusni izrek (enakost razmerij): `a sin β = b sin α`, torej `a / sin α = b / sin β`, kadar sinusa nista 0 (`a = |BC|` nasproti
`α = ∠CAB`, `b = |CA|` nasproti `β = ∠ABC`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sinusni-izrek
besedilo: »Razmerje med stranico in sinusom nasprotnega kota je v vsem trikotniku isto število.« -/
theorem sinusni_izrek (A B C : P) (hα : Real.sin (∠ C A B) ≠ 0) (hβ : Real.sin (∠ A B C) ≠ 0) :
    dist B C / Real.sin (∠ C A B) = dist C A / Real.sin (∠ A B C) := by
  have h := EuclideanGeometry.law_sin A B C
  rw [div_eq_div_iff hα hβ]
  linarith
/-- Razlaga in Povzetek, sinusni izrek z očrtano krožnico: v trikotniku je stranica, deljena s sinusom nasprotnega kota, enaka `2R` (`R` je
polmer očrtane krožnice).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sinusni-izrek-2r
besedilo: »Sinusni izrek pravi, da v vsakem trikotniku velja $\frac{a}{\sin\alpha} = \frac{b}{\sin\beta} = \frac{c}{\sin\gamma} = 2R$, kjer je $R$ polmer očrtane krožnice.«
izpolnljivo: ročno – trikotnik je binder (nekolinearnost je v strukturi Affine.Triangle); konkreten trikotnik z dokazano nekolinearnostjo je priča za naloga1 v MesaneNaloge3Letnika.lean, spodnji primer izrek uporabi na indeksih 0, 1, 2 -/
theorem sinusni_izrek_2R (t : Affine.Triangle ℝ P) {i₁ i₂ i₃ : Fin 3} (h₁₂ : i₁ ≠ i₂) (h₁₃ : i₁ ≠ i₃) (h₂₃ : i₂ ≠ i₃) :
    dist (t.points i₁) (t.points i₃) / Real.sin (∠ (t.points i₁) (t.points i₂) (t.points i₃)) = 2 * t.circumradius :=
  t.dist_div_sin_angle_eq_two_mul_circumradius h₁₂ h₁₃ h₂₃
example : (0 : Fin 3) ≠ 1 ∧ (0 : Fin 3) ≠ 2 ∧ (1 : Fin 3) ≠ 2 := by decide
example (t : Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))) :=
  have w : (0 : Fin 3) ≠ 1 ∧ (0 : Fin 3) ≠ 2 ∧ (1 : Fin 3) ≠ 2 := by decide
  sinusni_izrek_2R t (h₁₂ := w.1) (h₁₃ := w.2.1) (h₂₃ := w.2.2)
/-- Postopek in Primer 2: vsota notranjih kotov trikotnika je `180° = π` (tretji kot iz `180°`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#vsota-kotov
besedilo: »Tretji kot izračunaj iz vsote kotov $180^\circ$.« -/
theorem vsota_kotov (A B C : P) (h : B ≠ A) : ∠ A B C + ∠ B C A + ∠ C A B = π := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h
/-- Razlaga in Povzetek: večjemu kotu leži nasproti daljša stranica (v nedegeneriranem trikotniku): `∠ACB < ∠ABC` natanko tedaj, ko `|AB| <
|AC|`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#vecji-kot-daljsa-stranica
besedilo: »Zato večjemu kotu leži nasproti daljša stranica.« -/
theorem vecji_kot_daljsa_stranica (A B C : P) (h : ¬Collinear ℝ ({A, B, C} : Set P)) : ∠ A C B < ∠ A B C ↔ dist A B < dist A C :=
  EuclideanGeometry.angle_lt_iff_dist_lt h
/-- Razlaga (varna bližnjica), Povzetek in Ustno vprašanje 3: kot nasproti stranice, ki ni najdaljša (obstaja daljša), je oster; zato je top
kot lahko le nasproti najdaljše stranice.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kot-nasproti-krajse-oster
besedilo: »Varna bližnjica: top kot leži lahko le nasproti najdaljše stranice. Kot nasproti krajše stranice je zagotovo oster, zato ga s sinusom izračunaš brez skrbi.« -/
theorem kot_nasproti_krajse_oster (A B C : P) (h : ¬Collinear ℝ ({A, B, C} : Set P)) (hd : dist A B < dist A C) : ∠ A C B < π / 2 := by
  have h1 := (vecji_kot_daljsa_stranica A B C h).mpr hd
  have hBA : B ≠ A := by rintro rfl; apply h; simp [collinear_pair]
  have hs := vsota_kotov A B C hBA
  have h3 : 0 ≤ ∠ C A B := EuclideanGeometry.angle_nonneg _ _ _
  rw [EuclideanGeometry.angle_comm B C A] at hs
  linarith
/-- Razlaga (višina): v pravokotnem trikotniku s pravim kotom pri `H` je kateta `|CH|` nasproti kota pri `A` enaka `|AC| sin ∠CAH` (`v_c = b
sin α`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#visina
besedilo: »V levem je hipotenuza $b$, zato je $v_c = b\sin\alpha$.« -/
theorem visina (A H C : P) (h : ∠ C H A = π / 2) : Real.sin (∠ H A C) * dist C A = dist C H :=
  EuclideanGeometry.sin_angle_mul_dist_of_angle_eq_pi_div_two h
end Trikotnik

/-! ### Konkreten trikotnik (predpostavke splošnih trditev se dajo izpolniti) -/
/-- Oglišče `A = (0, 0)` konkretnega trikotnika v ravnini. -/
noncomputable def tA : EuclideanSpace ℝ (Fin 2) := !₂[0, 0]
/-- Oglišče `B = (1, 0)` konkretnega trikotnika v ravnini. -/
noncomputable def tB : EuclideanSpace ℝ (Fin 2) := !₂[1, 0]
/-- Oglišče `C = (0, 2)` konkretnega trikotnika v ravnini. -/
noncomputable def tC : EuclideanSpace ℝ (Fin 2) := !₂[0, 2]
/-- Pomožna trditev: kot pri `A` v trikotniku `A = (0, 0)`, `B = (1, 0)`, `C = (0, 2)` je pravi.
pomozno -/
theorem t_pravi : ∠ tB tA tC = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [tA, tB, tC, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]
/-- Pomožna trditev: točke `A = (0, 0)`, `B = (1, 0)`, `C = (0, 2)` niso kolinearne (trikotnik ni izrojen).
pomozno -/
theorem t_nekolinearen : ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) := by
  rw [Set.insert_comm, collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi, t_pravi]
  have hBA : tB ≠ tA := by intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 0) h; simp [tA, tB] at this
  have hCA : tC ≠ tA := by intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 1) h; simp [tA, tC] at this
  rintro (h | h | h | h)
  · exact hBA h
  · exact hCA h
  · linarith [Real.pi_pos]
  · linarith [Real.pi_pos]
example : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧
    ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
  have h := t_nekolinearen
  have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
  refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
  · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
  · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
  · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
example :=
  have w : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧ ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
    have h := t_nekolinearen
    have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
    refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
    · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
    · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
    · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
  vsota_kotov (h := w.1)

/-! ### Trikotnik s podanimi stranicami in koti -/
/-- Evklidska ravnina. -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)
/-- Točke A, B, C ravnine so oglišča (neizrojenega) trikotnika s stranicami a = |BC|, b = |CA|, c = |AB| in nasprotnimi koti α pri A, β pri B, γ
pri C (v radianih). -/
def Trik (A B C : R2) (a b c α β γ : ℝ) : Prop := ¬Collinear ℝ ({A, B, C} : Set R2) ∧
  dist B C = a ∧ dist C A = b ∧ dist A B = c ∧ ∠ C A B = α ∧ ∠ A B C = β ∧ ∠ B C A = γ
/-- V ravnini obstaja trikotnik s stranicami a, b, c in nasprotnimi koti α, β, γ. -/
def Trikotnik (a b c α β γ : ℝ) : Prop := ∃ A B C : R2, Trik A B C a b c α β γ
/-- V ravnini obstaja trikotnik s temi stranicami in koti ter krožnica s polmerom R skozi vsa tri oglišča. -/
def Ocrtan (a b c α β γ R : ℝ) : Prop := ∃ A B C O : R2, Trik A B C a b c α β γ ∧ dist A O = R ∧ dist B O = R ∧ dist C O = R
/-- Kot med stranicama a in b nasproti stranice c po kosinusnem izreku. -/
noncomputable def kotS (a b c : ℝ) : ℝ := Real.arccos ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b))
/-- Oglišča trikotnika smemo krožno zamenjati.
pomozno -/
theorem Trikotnik.rot {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : Trikotnik b c a β γ α := by
  obtain ⟨A, B, C, h0, h1, h2, h3, h4, h5, h6⟩ := h
  refine ⟨B, C, A, ?_, h2, h3, h1, h5, h6, h4⟩
  rw [Set.insert_comm, Set.pair_comm] at h0; exact h0
/-- Stranice so pozitivne, koti so med 0 in π, njihova vsota je π.
pomozno -/
theorem Trikotnik.koti {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    (0 < a ∧ 0 < b ∧ 0 < c) ∧ (0 < α ∧ 0 < β ∧ 0 < γ) ∧ α + β + γ = π := by
  have k : ∀ {a b c α β γ : ℝ}, Trikotnik a b c α β γ → 0 < c ∧ 0 < β := by
    rintro a b c α β γ ⟨A, B, C, h0, -, -, rfl, -, rfl, -⟩
    exact ⟨dist_pos.2 (ne₁₂_of_not_collinear h0), angle_pos_of_not_collinear h0⟩
  refine ⟨⟨(k h.rot).1, (k h.rot.rot).1, (k h).1⟩, ⟨(k h.rot.rot).2, (k h).2, (k h.rot).2⟩, ?_⟩
  obtain ⟨A, B, C, h0, -, -, -, rfl, rfl, rfl⟩ := h
  linarith [vsota_kotov A B C (ne₁₂_of_not_collinear h0).symm]
/-- Koti trikotnika so manjši od π, njihovi sinusi so pozitivni.
pomozno -/
theorem Trikotnik.sinusi {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    (α < π ∧ β < π ∧ γ < π) ∧ 0 < Real.sin α ∧ 0 < Real.sin β ∧ 0 < Real.sin γ := by
  obtain ⟨-, ⟨h1, h2, h3⟩, h4⟩ := h.koti
  exact ⟨⟨by linarith, by linarith, by linarith⟩, Real.sin_pos_of_pos_of_lt_pi h1 (by linarith),
    Real.sin_pos_of_pos_of_lt_pi h2 (by linarith), Real.sin_pos_of_pos_of_lt_pi h3 (by linarith)⟩
/-- Kosinusni izrek za stranico c.
pomozno -/
theorem Trikotnik.kos {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : c ^ 2 = a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ := by
  obtain ⟨A, B, C, -, rfl, rfl, rfl, -, -, rfl⟩ := h
  rw [angle_comm B C A]; exact kosinusni_izrek A B C
/-- Sinusni izrek brez ulomkov: b sin α = a sin β, c sin β = b sin γ.
pomozno -/
theorem Trikotnik.sin {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    b * Real.sin α = a * Real.sin β ∧ c * Real.sin β = b * Real.sin γ := by
  have k : ∀ {a b c α β γ : ℝ}, Trikotnik a b c α β γ → b * Real.sin α = a * Real.sin β := by
    rintro a b c α β γ ⟨A, B, C, -, rfl, rfl, -, rfl, rfl, -⟩
    linarith [EuclideanGeometry.law_sin A B C]
  exact ⟨k h, k h.rot⟩
/-- Sinusni izrek: razmerja stranic in sinusov nasprotnih kotov so enaka.
pomozno -/
theorem Trikotnik.razmerja {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    a / Real.sin α = b / Real.sin β ∧ b / Real.sin β = c / Real.sin γ := by
  obtain ⟨-, s1, s2, s3⟩ := h.sinusi
  constructor
  · rw [div_eq_div_iff s1.ne' s2.ne']; linarith [h.sin.1]
  · rw [div_eq_div_iff s2.ne' s3.ne']; linarith [h.sin.2]
/-- Večjemu kotu leži nasproti daljša stranica (za b in c).
pomozno -/
theorem Trikotnik.lega {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : (b < c ↔ β < γ) ∧ (c < b ↔ γ < β) := by
  obtain ⟨A, B, C, h0, -, rfl, rfl, -, rfl, rfl⟩ := h
  have h0' : ¬Collinear ℝ ({A, C, B} : Set R2) := by rwa [Set.pair_comm C B]
  rw [angle_comm B C A, dist_comm C A]
  exact ⟨(vecji_kot_daljsa_stranica A C B h0').symm, (vecji_kot_daljsa_stranica A B C h0).symm⟩
/-- Kot je določen s tremi stranicami: γ = arccos((a² + b² − c²)/(2ab)).
pomozno -/
theorem Trikotnik.kot {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    Real.cos γ = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) ∧ γ = kotS a b c := by
  obtain ⟨⟨ha, hb, hc⟩, ⟨-, -, hγ⟩, -⟩ := h.koti
  have e : Real.cos γ = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) := by rw [eq_div_iff (by positivity)]; linarith [h.kos]
  exact ⟨e, by rw [kotS, ← e, Real.arccos_cos hγ.le h.sinusi.1.2.2.le]⟩
/-- Trikotnik z danima stranicama a, b in kotom γ med njima obstaja za vse a, b > 0 in 0 < γ < π; c in druga kota da kosinusni izrek.
pomozno -/
theorem sas (a b γ : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 < γ) (h1 : γ < π) :
    Trikotnik a b (√(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ)) (kotS b (√(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ)) a)
      (kotS (√(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ)) a b) γ := by
  have e := Real.sin_sq_add_cos_sq γ
  have d : ∀ x y u v : ℝ, dist !₂[x, y] !₂[u, v] = √((x - u) ^ 2 + (y - v) ^ 2) := fun x y u v => by
    rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]
  have d1 : dist (!₂[a, 0] : R2) !₂[0, 0] = a := by rw [d]; norm_num [Real.sqrt_sq ha.le]
  have d2 : dist (!₂[0, 0] : R2) !₂[b * Real.cos γ, b * Real.sin γ] = b := by
    rw [d, show (0 - b * Real.cos γ) ^ 2 + (0 - b * Real.sin γ) ^ 2 = b ^ 2 * (Real.sin γ ^ 2 + Real.cos γ ^ 2) by ring, e,
      mul_one, Real.sqrt_sq hb.le]
  have d3 : dist (!₂[b * Real.cos γ, b * Real.sin γ] : R2) !₂[a, 0] = √(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ) := by
    rw [d]; congr 1; linear_combination b ^ 2 * e
  have p : 0 ≤ a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ := by have := Real.cos_le_one γ; nlinarith [sq_nonneg (a - b), mul_pos ha hb]
  have g : ∠ (!₂[a, 0] : R2) !₂[0, 0] !₂[b * Real.cos γ, b * Real.sin γ] = γ := by
    have k := kosinusni_izrek (!₂[b * Real.cos γ, b * Real.sin γ] : R2) !₂[a, 0] !₂[0, 0]
    rw [d1, d2, d3, Real.sq_sqrt p, angle_comm] at k
    refine Real.injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨h0.le, h1.le⟩ ?_
    exact mul_left_cancel₀ (by positivity : 2 * a * b ≠ 0) (by linarith)
  have n : ¬Collinear ℝ ({!₂[b * Real.cos γ, b * Real.sin γ], !₂[a, 0], !₂[0, 0]} : Set R2) := by
    rw [Set.insert_comm, Set.pair_comm, collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi, g]
    rintro (h | h | h | h)
    · rw [h, dist_self] at d1; exact ha.ne d1
    · rw [h, dist_self] at d2; exact hb.ne d2
    · exact h0.ne' h
    · exact h1.ne h
  have t : Trikotnik a b (√(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ)) _ _ γ := ⟨_, _, _, n, d1, d2, d3, rfl, rfl, g⟩
  have k1 := t.rot.kot.2
  have k2 := t.rot.rot.kot.2
  rwa [k1, k2] at t
/-- Trikotnik z danimi stranicami obstaja, če je vsaka krajša od vsote drugih dveh.
pomozno -/
theorem sss (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : c < a + b) (h2 : a < b + c) (h3 : b < a + c) :
    Trikotnik a b c (kotS b c a) (kotS c a b) (kotS a b c) := by
  have v1 : -1 < (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) := by rw [lt_div_iff₀ (by positivity)]; nlinarith
  have v2 : (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) < 1 := by rw [div_lt_iff₀ (by positivity)]; nlinarith
  have t := sas a b (kotS a b c) ha hb (Real.arccos_pos.2 v2)
    (lt_of_le_of_ne (Real.arccos_le_pi _) fun h => absurd (Real.arccos_eq_pi.1 h) (not_le.2 v1))
  have e : √(a ^ 2 + b ^ 2 - 2 * a * b * Real.cos (kotS a b c)) = c := by
    rw [kotS, Real.cos_arccos v1.le v2.le, mul_div_cancel₀ _ (by positivity), sub_sub_cancel, Real.sqrt_sq hc.le]
  rwa [e] at t
/-- sin²α + sin²β + 2 sin α sin β cos(α + β) = sin²(α + β).
pomozno -/
theorem identiteta (α β : ℝ) : Real.sin α ^ 2 + Real.sin β ^ 2 + 2 * Real.sin α * Real.sin β * Real.cos (α + β) = Real.sin (α + β) ^ 2 := by
  rw [Real.sin_add, Real.cos_add]
  linear_combination (-(Real.sin α) ^ 2) * Real.sin_sq_add_cos_sq β - (Real.sin β) ^ 2 * Real.sin_sq_add_cos_sq α
/-- Trikotnik z dano stranico a in kotoma α, β obstaja, če je α + β < π; drugi stranici da sinusni izrek.
pomozno -/
theorem asa (a α β : ℝ) (ha : 0 < a) (h0 : 0 < α) (h1 : 0 < β) (h2 : α + β < π) :
    Trikotnik a (a / Real.sin α * Real.sin β) (a / Real.sin α * Real.sin (α + β)) α β (π - α - β) := by
  have s1 := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have s2 := Real.sin_pos_of_pos_of_lt_pi h1 (by linarith)
  have s3 := Real.sin_pos_of_pos_of_lt_pi (by linarith) h2
  have ea : a = a / Real.sin α * Real.sin α := (div_mul_cancel₀ a s1.ne').symm
  have hk : 0 < a / Real.sin α := div_pos ha s1
  have t := sas a (a / Real.sin α * Real.sin β) (π - α - β) ha (mul_pos hk s2) (by linarith) (by linarith)
  generalize a / Real.sin α = k at *
  have c1 : Real.cos (π - α - β) = -Real.cos (α + β) := by rw [sub_sub, Real.cos_pi_sub]
  have e : √(a ^ 2 + (k * Real.sin β) ^ 2 - 2 * a * (k * Real.sin β) * Real.cos (π - α - β)) = k * Real.sin (α + β) := by
    rw [show a ^ 2 + (k * Real.sin β) ^ 2 - 2 * a * (k * Real.sin β) * Real.cos (π - α - β) = (k * Real.sin (α + β)) ^ 2 from by
      rw [c1, ea]; linear_combination k ^ 2 * identiteta α β, Real.sqrt_sq (by positivity)]
  rw [e] at t
  generalize hα : kotS (k * Real.sin β) (k * Real.sin (α + β)) a = α' at t
  generalize kotS (k * Real.sin (α + β)) a (k * Real.sin β) = β' at t
  have i := identiteta β (π - α - β)
  rw [show β + (π - α - β) = π - α by ring, Real.sin_pi_sub, Real.cos_pi_sub, sub_sub, Real.sin_pi_sub] at i
  have q : Real.cos α' = Real.cos α := by
    have l := t.rot.kos
    have l' : a ^ 2 = (k * Real.sin β) ^ 2 + (k * Real.sin (α + β)) ^ 2 -
        2 * (k * Real.sin β) * (k * Real.sin (α + β)) * Real.cos α := by
      conv_lhs => rw [ea]
      linear_combination -k ^ 2 * i
    exact mul_left_cancel₀ (by positivity : 2 * (k * Real.sin β) * (k * Real.sin (α + β)) ≠ 0) (by linarith)
  have eα : α' = α := Real.injOn_cos ⟨t.koti.2.1.1.le, t.sinusi.1.1.le⟩ ⟨h0.le, by linarith⟩ q
  have eβ : β' = β := by linarith [t.koti.2.2]
  rwa [eα, eβ] at t
/-- Dani stranici a, b in kot β nasproti b: kot α je kot takega trikotnika natanko tedaj, ko je 0 < α, α + β < π in sin α = a sin β / b.
pomozno -/
theorem ssa (a b α β : ℝ) (ha : 0 < a) (hb : 0 < b) (hβ : 0 < β) :
    (∃ c γ, Trikotnik a b c α β γ) ↔ 0 < α ∧ α + β < π ∧ Real.sin α = a * Real.sin β / b := by
  constructor
  · rintro ⟨c, γ, t⟩
    obtain ⟨-, ⟨h1, -, h3⟩, h4⟩ := t.koti
    exact ⟨h1, by linarith, by rw [eq_div_iff hb.ne']; linarith [t.sin.1]⟩
  · rintro ⟨h1, h2, h3⟩
    have t := asa a α β ha h1 hβ h2
    have s := Real.sin_pos_of_pos_of_lt_pi h1 (by linarith)
    have e : a / Real.sin α * Real.sin β = b := by rw [eq_div_iff hb.ne'] at h3; rw [div_mul_eq_mul_div, div_eq_iff s.ne']; linarith
    rw [e] at t; exact ⟨_, _, t⟩
/-- V trikotniku s krožnico polmera R skozi oglišča je a = 2R sin α (in krožno).
pomozno -/
theorem Ocrtan.polmer {a b c α β γ R : ℝ} (h : Ocrtan a b c α β γ R) : a / Real.sin α = 2 * R := by
  obtain ⟨A, B, C, O, ⟨h0, rfl, -, -, rfl, -, -⟩, r1, r2, r3⟩ := h
  let t : Affine.Triangle ℝ R2 := ⟨![A, B, C], affineIndependent_iff_not_collinear_set.2 h0⟩
  have m : affineSpan ℝ (Set.range t.points) = ⊤ := by rw [t.independent.affineSpan_eq_top_iff_card_eq_finrank_add_one]; simp
  have r := t.eq_circumradius_of_dist_eq (p := O) (r := R) (by rw [m]; trivial)
    (fun i => by fin_cases i <;> simpa [t])
  have k := sinusni_izrek_2R t (i₁ := 2) (i₂ := 0) (i₃ := 1) (by decide) (by decide) (by decide)
  rw [r, ← k, dist_comm B C]; rfl
/-- Vsak trikotnik ima krožnico skozi oglišča, njen polmer je a/(2 sin α).
pomozno -/
theorem ocrtan {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : Ocrtan a b c α β γ (a / (2 * Real.sin α)) := by
  have ⟨A, B, C, k⟩ := h
  let t : Affine.Triangle ℝ R2 := ⟨![A, B, C], affineIndependent_iff_not_collinear_set.2 k.1⟩
  have o : Ocrtan a b c α β γ t.circumradius := ⟨A, B, C, t.circumcenter, k, t.dist_circumcenter_eq_circumradius 0,
    t.dist_circumcenter_eq_circumradius 1, t.dist_circumcenter_eq_circumradius 2⟩
  have e : a / (2 * Real.sin α) = t.circumradius := by rw [mul_comm, ← div_div, o.polmer]; ring
  rwa [e]
/-- Razlaga in Povzetek, sinusni izrek: v trikotniku z oglišči A, B, C je a/sin α = b/sin β = c/sin γ = 2R (R je polmer očrtane krožnice).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sinusni-izrek-veriga
besedilo: »$$\frac{a}{\sin\alpha} = \frac{b}{\sin\beta} = \frac{c}{\sin\gamma} = 2R$$« -/
theorem sinusni_izrek_veriga {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] (t : Affine.Triangle ℝ P) : let A := t.points 0; let B := t.points 1; let C := t.points 2
    dist B C / Real.sin (∠ C A B) = dist C A / Real.sin (∠ A B C) ∧
    dist C A / Real.sin (∠ A B C) = dist A B / Real.sin (∠ B C A) ∧ dist A B / Real.sin (∠ B C A) = 2 * t.circumradius := by
  intro A B C
  have h1 := sinusni_izrek_2R t (i₁ := 1) (i₂ := 0) (i₃ := 2) (by decide) (by decide) (by decide)
  have h2 := sinusni_izrek_2R t (i₁ := 2) (i₂ := 1) (i₃ := 0) (by decide) (by decide) (by decide)
  have h3 := sinusni_izrek_2R t (i₁ := 0) (i₂ := 2) (i₃ := 1) (by decide) (by decide) (by decide)
  rw [angle_comm] at h1 h2 h3
  exact ⟨h1.trans h2.symm, h2.trans h3.symm, h3⟩
example := sinusni_izrek_veriga (⟨![tA, tB, tC], affineIndependent_iff_not_collinear_set.2 t_nekolinearen⟩ : Affine.Triangle ℝ R2)
/-- Razlaga (višina): iz `b sin α = a sin β` po deljenju s `sin α sin β` sledi `a / sin α = b / sin β`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#visina-sklep
besedilo: »Ko obe strani deliš s $\sin\alpha\sin\beta$, dobiš $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta}$.« -/
theorem visina_sklep (a b sα sβ : ℝ) (hα : sα ≠ 0) (hβ : sβ ≠ 0) (h : b * sα = a * sβ) : a / sα = b / sβ := by
  rw [div_eq_div_iff hα hβ]; linarith
example : (1:ℝ) ≠ 0 ∧ (1:ℝ) * 1 = 1 * 1 := by norm_num
example :=
  have w : (1:ℝ) ≠ 0 ∧ (1:ℝ) * 1 = 1 * 1 := by norm_num
  visina_sklep (hα := w.1) (hβ := w.1) (h := w.2)
/-- Razlaga, Povzetek, Ponovitev in Primer 1: kosinusni izrek c² = a² + b² − 2ab cos γ, z zamenjanimi črkami za vsako stranico.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kosinusni-izrek-obrazec
besedilo: »$c^2 = a^2 + b^2 - 2ab\cos\gamma$« -/
theorem kosinusni_izrek_obrazec {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    c ^ 2 = a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ ∧ a ^ 2 = b ^ 2 + c ^ 2 - 2 * b * c * Real.cos α ∧
    b ^ 2 = c ^ 2 + a ^ 2 - 2 * c * a * Real.cos β := ⟨h.kos, h.rot.kos, h.rot.rot.kos⟩
example := kosinusni_izrek_obrazec (sss 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Razlaga (šestilo): pri γ = 90° je c² = a² + b²; sicer se c² od a² + b² razlikuje za popravek −2ab cos γ ≠ 0.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sestilo-popravek
besedilo: »Pri pravem kotu je $c^2 = a^2 + b^2$, kar je Pitagorov izrek. Člen $-2ab\cos\gamma$ je popravek, ko kot ni pravi.« -/
theorem sestilo_popravek {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : (γ = π / 2 ↔ c ^ 2 = a ^ 2 + b ^ 2) ∧
    c ^ 2 - (a ^ 2 + b ^ 2) = -2 * a * b * Real.cos γ ∧ (γ ≠ π / 2 ↔ -2 * a * b * Real.cos γ ≠ 0) := by
  have k := h.kos
  obtain ⟨⟨ha, hb, -⟩, ⟨-, -, g0⟩, -⟩ := h.koti
  have e : γ = π / 2 ↔ Real.cos γ = 0 := by
    refine ⟨fun g => by rw [g, Real.cos_pi_div_two], fun g => ?_⟩
    exact Real.injOn_cos ⟨g0.le, h.sinusi.1.2.2.le⟩ ⟨by positivity, by linarith [Real.pi_pos]⟩ (by rw [g, Real.cos_pi_div_two])
  have hab : 0 < 2 * a * b := by positivity
  have z : Real.cos γ = 0 ↔ -2 * a * b * Real.cos γ = 0 := by
    rw [show -2 * a * b * Real.cos γ = -(2 * a * b) * Real.cos γ by ring, mul_eq_zero]
    exact ⟨Or.inr, fun g => g.resolve_left (by linarith)⟩
  exact ⟨by rw [e, z]; constructor <;> intro g <;> linarith, by linarith, not_congr (e.trans z)⟩
example := sestilo_popravek (sas 3 4 (π / 2) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos]))
/-- Razlaga, premisli: v trikotniku z a = 3, b = 4 in γ = 90° je c = 5.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#premisli-90
besedilo: »Pri $\gamma = 90^\circ$ je $c = 5$.« -/
theorem premisli_90 {c α β : ℝ} (h : Trikotnik 3 4 c α β (90 * π / 180)) : c = 5 := by
  have k := h.kos
  rw [show 90 * π / 180 = π / 2 by ring, Real.cos_pi_div_two] at k
  exact (sq_eq_sq₀ h.koti.1.2.2.le (by norm_num)).1 (by linarith)
example := premisli_90 (sas 3 4 (90 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos]))
/-- Razlaga, Ponovitev in Pogoste napake: `sin(180° − x) = sin x`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sin-suplement
besedilo: »$\sin x = \sin(180^\circ - x)$« -/
theorem sin_suplement (x : ℝ) : Real.sin (π - x) = Real.sin x := Real.sin_pi_sub x
/-- Razlaga (past pri sinusu), Pogoste napake in Ustno vprašanje 3: za `x₀ ∈ [0°, 90°]` ima `sin x = sin x₀` na `[0°, 180°]` natanko rešitvi
`x₀` in `180° − x₀`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#dve-resitvi-sinus
besedilo: »Kot iz sinusa ima lahko dve vrednosti, $x$ in $180^\circ - x$.« -/
theorem dve_resitvi_sinus (x₀ x : ℝ) (h0 : 0 ≤ x₀) (h1 : x₀ ≤ π / 2) (hx0 : 0 ≤ x) (hx1 : x ≤ π) :
    Real.sin x = Real.sin x₀ ↔ x = x₀ ∨ x = π - x₀ := by
  have hm : x₀ ∈ Set.Icc (-(π / 2)) (π / 2) := ⟨by linarith [Real.pi_pos], h1⟩
  constructor
  · intro h
    by_cases hx : x ≤ π / 2
    · exact Or.inl (Real.injOn_sin ⟨by linarith [Real.pi_pos], hx⟩ hm h)
    · right
      have : π - x = x₀ :=
        Real.injOn_sin ⟨by linarith, by linarith [Real.pi_pos]⟩ hm (by rw [Real.sin_pi_sub, h])
      linarith
  · rintro (rfl | rfl)
    · rfl
    · exact Real.sin_pi_sub x₀
example : (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ π / 2 ∧ (0:ℝ) ≤ π := ⟨le_rfl, by positivity, Real.pi_pos.le⟩
example :=
  have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ π / 2 ∧ (0:ℝ) ≤ π := ⟨le_rfl, by positivity, Real.pi_pos.le⟩
  dve_resitvi_sinus 0 0 w.1 w.2.1 w.1 w.2.2
/-- Razlaga (premisli) in Povzetek: med 0° in 180° ima vsak kot drugačen kosinus, zato da kosinus en sam kot.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kosinus-en-kot
besedilo: »Med $0^\circ$ in $180^\circ$ ima vsak kot drugačen kosinus.« -/
theorem kosinus_en_kot (x y : ℝ) (hx : x ∈ Set.Icc 0 π) (hy : y ∈ Set.Icc 0 π) (h : Real.cos x = Real.cos y) :
    x = y := Real.injOn_cos hx hy h
example : (0:ℝ) ∈ Set.Icc 0 π := ⟨le_rfl, Real.pi_pos.le⟩
/-- Razlaga (tabela), Povzetek in Ustno vprašanje 2: pri `c² = a² + b² − 2ab cos γ`, `a, b > 0`, je `c² < a² + b²` natanko pri `cos γ > 0`,
`c² = a² + b²` (Pitagora) natanko pri `cos γ = 0`, `c² > a² + b²` natanko pri `cos γ < 0`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primerjava
besedilo: »Kot $\gamma$ je pravi natanko tedaj, ko je $\cos\gamma = 0$ oziroma $c^2 = a^2 + b^2$, takrat izrek preide v Pitagorov izrek. Če je $c^2 < a^2 + b^2$, je $\cos\gamma > 0$ in je kot $\gamma$ oster. Če je $c^2 > a^2 + b^2$, je $\cos\gamma < 0$ in je kot $\gamma$ top.« -/
theorem primerjava (a b c cγ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : c ^ 2 = a ^ 2 + b ^ 2 - 2 * a * b * cγ) :
    (c ^ 2 < a ^ 2 + b ^ 2 ↔ 0 < cγ) ∧ (c ^ 2 = a ^ 2 + b ^ 2 ↔ cγ = 0) ∧ (a ^ 2 + b ^ 2 < c ^ 2 ↔ cγ < 0) := by
  have hab : 0 < 2 * a * b := by positivity
  refine ⟨⟨fun h1 => ?_, fun h1 => ?_⟩, ⟨fun h1 => ?_, fun h1 => ?_⟩, ⟨fun h1 => ?_, fun h1 => ?_⟩⟩
  · by_contra hc; push Not at hc; nlinarith
  · nlinarith
  · have : 2 * a * b * cγ = 0 := by linarith
    rcases mul_eq_zero.mp this with h2 | h2
    · linarith
    · exact h2
  · rw [h, h1]; ring
  · by_contra hc; push Not at hc; nlinarith
  · nlinarith
example : (0:ℝ) < 3 ∧ (0:ℝ) < 4 ∧ (5:ℝ) ^ 2 = 3 ^ 2 + 4 ^ 2 - 2 * 3 * 4 * 0 := by norm_num
example :=
  have w : (0:ℝ) < 3 ∧ (0:ℝ) < 4 ∧ (5:ℝ) ^ 2 = 3 ^ 2 + 4 ^ 2 - 2 * 3 * 4 * 0 := by norm_num
  primerjava (ha := w.1) (hb := w.2.1) (h := w.2.2)
/-- Razlaga, tabela: za kot `γ ∈ [0°, 180°]` je `cos γ > 0` natanko pri ostrem, `= 0` pri pravem, `< 0` pri topem kotu.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kosinus-vrsta-kota
besedilo: »| oster | pozitiven | $c^2 < a^2 + b^2$ | | pravi | $0$ | $c^2 = a^2 + b^2$ | | top | negativen | $c^2 > a^2 + b^2$ |« -/
theorem kosinus_vrsta_kota (γ : ℝ) (h0 : 0 ≤ γ) (h1 : γ ≤ π) :
    (0 < Real.cos γ ↔ γ < π / 2) ∧ (Real.cos γ = 0 ↔ γ = π / 2) ∧ (Real.cos γ < 0 ↔ π / 2 < γ) := by
  have key : ∀ t, 0 ≤ t → t ≤ π → (0 < Real.cos t ↔ t < π / 2) := fun t ht0 ht1 => by
    constructor
    · intro hc; by_contra h; push Not at h
      exact absurd hc (not_lt.mpr (Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith)))
    · intro h; exact Real.cos_pos_of_mem_Ioo ⟨by linarith, h⟩
  have key2 : (Real.cos γ < 0 ↔ π / 2 < γ) := by
    constructor
    · intro hc; by_contra h; push Not at h
      rcases h.lt_or_eq with h | h
      · linarith [(key γ h0 h1).mpr h]
      · rw [h, Real.cos_pi_div_two] at hc; exact lt_irrefl _ hc
    · intro h; exact Real.cos_neg_of_pi_div_two_lt_of_lt h (by linarith)
  refine ⟨key γ h0 h1, ⟨fun hc => ?_, fun h => by rw [h, Real.cos_pi_div_two]⟩, key2⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · linarith [(key γ h0 h1).mpr h]
  · linarith [key2.mpr h]
example : (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ π := ⟨le_rfl, Real.pi_pos.le⟩
example :=
  have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ π := ⟨le_rfl, Real.pi_pos.le⟩
  kosinus_vrsta_kota (h0 := w.1) (h1 := w.2)
/-- Razlaga, tabela: kot γ trikotnika je oster natanko tedaj, ko je cos γ > 0, in natanko tedaj, ko je c² < a² + b².
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#tabela-oster
besedilo: »| oster | pozitiven | $c^2 < a^2 + b^2$ |« -/
theorem tabela_oster {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    (γ < π / 2 ↔ 0 < Real.cos γ) ∧ (γ < π / 2 ↔ c ^ 2 < a ^ 2 + b ^ 2) := by
  have k := (kosinus_vrsta_kota γ h.koti.2.1.2.2.le h.sinusi.1.2.2.le).1
  exact ⟨k.symm, k.symm.trans (primerjava a b c _ h.koti.1.1 h.koti.1.2.1 h.kos).1.symm⟩
/-- Razlaga, tabela: kot γ trikotnika je pravi natanko tedaj, ko je cos γ = 0, in natanko tedaj, ko je c² = a² + b².
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#tabela-pravi
besedilo: »| pravi | $0$ | $c^2 = a^2 + b^2$ |« -/
theorem tabela_pravi {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) :
    (γ = π / 2 ↔ Real.cos γ = 0) ∧ (γ = π / 2 ↔ c ^ 2 = a ^ 2 + b ^ 2) := by
  have k := (kosinus_vrsta_kota γ h.koti.2.1.2.2.le h.sinusi.1.2.2.le).2.1
  exact ⟨k.symm, k.symm.trans (primerjava a b c _ h.koti.1.1 h.koti.1.2.1 h.kos).2.1.symm⟩
/-- Razlaga, tabela: kot γ trikotnika je top natanko tedaj, ko je cos γ < 0, in natanko tedaj, ko je c² > a² + b².
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#tabela-top
besedilo: »| top | negativen | $c^2 > a^2 + b^2$ |« -/
theorem tabela_top {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : (π / 2 < γ ↔ Real.cos γ < 0) ∧ (π / 2 < γ ↔ c ^ 2 > a ^ 2 + b ^ 2) := by
  have k := (kosinus_vrsta_kota γ h.koti.2.1.2.2.le h.sinusi.1.2.2.le).2.2
  exact ⟨k.symm, k.symm.trans (primerjava a b c _ h.koti.1.1 h.koti.1.2.1 h.kos).2.2.symm⟩
example := tabela_oster (sss 4 5 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
example := tabela_pravi (sss 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
example := tabela_top (sss 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Razlaga in Ponovitev: iz `c² = a² + b² − 2ab cos γ` (`a, b ≠ 0`) sledi `cos γ = (a² + b² − c²)/(2ab)`; z zamenjavo črk velja tudi `a² =
b² + c² − 2bc cos α`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kosinus-iz-stranic
besedilo: »Če poznaš vse tri stranice, ga preoblikuješ za kot: $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab}$.« -/
theorem kosinus_iz_stranic (a b c cγ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : c ^ 2 = a ^ 2 + b ^ 2 - 2 * a * b * cγ) : cγ = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) := by
  rw [eq_div_iff (by positivity)]; linarith
example : (3:ℝ) ≠ 0 ∧ (4:ℝ) ≠ 0 ∧ (5:ℝ) ^ 2 = 3 ^ 2 + 4 ^ 2 - 2 * 3 * 4 * 0 := by norm_num
example :=
  have w : (3:ℝ) ≠ 0 ∧ (4:ℝ) ≠ 0 ∧ (5:ℝ) ^ 2 = 3 ^ 2 + 4 ^ 2 - 2 * 3 * 4 * 0 := by norm_num
  kosinus_iz_stranic (ha := w.1) (hb := w.2.1) (h := w.2.2)
/-- Razlaga in Povzetek: pri `γ = 90°` kosinusni izrek preide v Pitagorov izrek.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#pitagora
besedilo: »Pri $\gamma = 90^\circ$ preide v Pitagorov izrek.« -/
theorem pitagora (a b : ℝ) : a ^ 2 + b ^ 2 - 2 * a * b * Real.cos (π / 2) = a ^ 2 + b ^ 2 := by rw [Real.cos_pi_div_two]; ring
/-- Razlaga (sinusni izrek): ker je `α + β < 180°`, ima večji kot večji sinus (`0 < α < β`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#vecji-kot-vecji-sinus
besedilo: »Ker sta dva kota trikotnika skupaj manj kot $180^\circ$, ima večji kot tudi večji sinus.« -/
theorem vecji_kot_vecji_sinus (α β : ℝ) (h0 : 0 < α) (hαβ : α < β) (hs : α + β < π) : Real.sin α < Real.sin β := by
  by_cases hb : β ≤ π / 2
  · exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) hb hαβ
  · rw [← Real.sin_pi_sub β]
    exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
example : (0:ℝ) < π / 6 ∧ π / 6 < π / 3 ∧ π / 6 + π / 3 < π := by
  refine ⟨by positivity, by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
example :=
  have w : (0:ℝ) < π / 6 ∧ π / 6 < π / 3 ∧ π / 6 + π / 3 < π := by
    refine ⟨by positivity, by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  vecji_kot_vecji_sinus (h0 := w.1) (hαβ := w.2.1) (hs := w.2.2)
/-- Razlaga (šestilo) in Z analogijo: pri stalnih `a, b > 0` je `c² = a² + b² − 2ab cos γ` strogo naraščajoč v `γ ∈ [0°, 180°]`: bolj odprto
šestilo, bolj oddaljeni konici.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sestilo
besedilo: »Ko šestilo zapiraš, se konici bližata; ko ga odpiraš, se oddaljujeta.« -/
theorem sestilo (a b γ₁ γ₂ : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 ≤ γ₁) (h12 : γ₁ < γ₂) (h2 : γ₂ ≤ π) :
    a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ₁ < a ^ 2 + b ^ 2 - 2 * a * b * Real.cos γ₂ := by
  have := Real.cos_lt_cos_of_nonneg_of_le_pi h0 h2 h12
  nlinarith [mul_pos ha hb]
example : (0:ℝ) < 1 ∧ (0:ℝ) < π := ⟨one_pos, Real.pi_pos⟩

/-! ## Znane vrednosti -/
/-- `cos 120° = −0,5` in `cos 60° = 0,5` (Razlaga, premisli; Preveri se 2).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#cos-120-60
besedilo: »Ker je $\cos 120^\circ = -0{,}5$« -/
theorem cos_120_60 : Real.cos (120 * π / 180) = -0.5 ∧ Real.cos (60 * π / 180) = 0.5 := by
  constructor
  · rw [show 120 * π / 180 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  · rw [show 60 * π / 180 = π / 3 by ring, Real.cos_pi_div_three]; norm_num
/-- Razlaga, premisli: pri `a = 3`, `b = 4` je pri `γ = 90°` `c = 5`, pri `γ = 120°` pa popravek `−2·3·4·(−0,5) = 12`, `c² = 25 + 12 = 37`,
`c ≈ 6,1 > 5`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#premisli-120
besedilo: »Daljša. Ker je $\cos 120^\circ = -0{,}5$, je popravek $-2 \cdot 3 \cdot 4 \cdot (-0{,}5) = +12$. Zato je $c^2 = 25 + 12 = 37$ in $c \approx 6{,}1$. Bolj odprto šestilo, bolj oddaljeni konici.« -/
theorem premisli_120 : (3:ℝ) ^ 2 + 4 ^ 2 - 2 * 3 * 4 * Real.cos (π / 2) = 5 ^ 2 ∧
    -2 * 3 * 4 * Real.cos (120 * π / 180) = 12 ∧ (25:ℝ) + 12 = 37 ∧ |Real.sqrt 37 - 6.1| < 0.05 ∧ 5 < Real.sqrt 37 := by
  obtain ⟨h1, h2⟩ := sqrt_med 37 6.08 6.09 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [Real.cos_pi_div_two]; norm_num, by rw [cos_120_60.1]; norm_num, by norm_num, ?_, by linarith⟩
  rw [abs_lt]; constructor <;> linarith
/-- Razlaga (past pri sinusu): `sin x = 0,9` ima na `[0°, 180°]` natanko rešitvi `arcsin 0,9 ≈ 64,2°` in `180° − arcsin 0,9 ≈ 115,8°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#sinus-09
besedilo: »Iz lekcije o trigonometrijskih enačbah veš, da ima $\sin x = 0{,}9$ med $0^\circ$ in $180^\circ$ dve rešitvi: $x \approx 64{,}2^\circ$ in $x \approx 115{,}8^\circ$.« -/
theorem sinus_09 : (∀ x, 0 ≤ x → x ≤ π → (Real.sin x = 0.9 ↔ x = Real.arcsin 0.9 ∨ x = π - Real.arcsin 0.9)) ∧
    |Real.arcsin 0.9 * 180 / π - 64.2| < 0.05 ∧ |(π - Real.arcsin 0.9) * 180 / π - 115.8| < 0.05 := by
  have hs : Real.sin (Real.arcsin 0.9) = 0.9 := Real.sin_arcsin (by norm_num) (by norm_num)
  have hb := arcsin_med 0.9 (64.15 * π / 180) (64.25 * π / 180) (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by
      have h := cos_stopinj 25.85 _ rfl (by norm_num) (by norm_num)
      rw [sin_v_cos]; rw [abs_le] at h; norm_num at h ⊢; linarith [h.2])
    (by
      have h := cos_stopinj 25.75 _ rfl (by norm_num) (by norm_num)
      rw [sin_v_cos]; rw [abs_le] at h; norm_num at h ⊢; linarith [h.1])
  have hpi := Real.pi_pos
  have h0 : 0 ≤ Real.arcsin 0.9 := Real.arcsin_nonneg.mpr (by norm_num)
  have hle : Real.arcsin 0.9 ≤ π / 2 := Real.arcsin_le_pi_div_two _
  refine ⟨fun x hx0 hx1 => ?_, ?_, ?_⟩
  · have := dve_resitvi_sinus _ x h0 hle hx0 hx1
    rw [hs] at this; exact this
  · obtain ⟨l, u⟩ := hb
    rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ hpi]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · obtain ⟨l, u⟩ := hb
    rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ hpi]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
example := sinus_09.1 0 le_rfl Real.pi_pos.le
/-- Razlaga (past pri sinusu): če sinusni izrek da sin α = a sin β/b = 0,9, sta kandidata x₀ = arcsin 0,9 in 180° − x₀; trikotnik obstaja
natanko s kandidati, pri katerih je vsota z β pod 180°. Pri β = 30° sta to oba, pri β = 90° le x₀, pri β = 150° nobeden.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#past-sinus
besedilo: »Trikotnik lahko obstaja z obema kotoma, le z enim ali z nobenim. Zato za vsakega kandidata preveri, ali je njegova vsota z znanim kotom manjša od $180^\circ$.« -/
theorem past_sinus (a b β : ℝ) (ha : 0 < a) (hb : 0 < b) (hβ : 0 < β) (h : a * Real.sin β / b = 0.9) :
    {α | ∃ c γ, Trikotnik a b c α β γ} = {α | (α = Real.arcsin 0.9 ∨ α = π - Real.arcsin 0.9) ∧ α + β < π} ∧
    (β = 30 * π / 180 → {α | ∃ c γ, Trikotnik a b c α β γ} = {Real.arcsin 0.9, π - Real.arcsin 0.9}) ∧
    (β = 90 * π / 180 → {α | ∃ c γ, Trikotnik a b c α β γ} = {Real.arcsin 0.9}) ∧
    (β = 150 * π / 180 → {α | ∃ c γ, Trikotnik a b c α β γ} = ∅) := by
  have hp := Real.pi_pos
  obtain ⟨s, k1, -⟩ := sinus_09
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp] at k1
  have e : {α | ∃ c γ, Trikotnik a b c α β γ} = {α | (α = Real.arcsin 0.9 ∨ α = π - Real.arcsin 0.9) ∧ α + β < π} := by
    ext α
    refine (ssa a b α β ha hb hβ).trans ?_
    rw [h]
    constructor
    · rintro ⟨h1, h2, h3⟩; exact ⟨(s α h1.le (by linarith)).1 h3, h2⟩
    · rintro ⟨h1, h2⟩
      have h0 : 0 < α := by rcases h1 with h1 | h1 <;> rw [h1] <;> nlinarith
      exact ⟨h0, h2, (s α h0.le (by linarith)).2 h1⟩
  refine ⟨e, fun hb => ?_, fun hb => ?_, fun hb => ?_⟩ <;> rw [e] <;> ext α <;> constructor
  · exact fun h => h.1
  · intro h; refine ⟨h, ?_⟩; rcases h with h | h <;> rw [h, hb] <;> nlinarith
  · rintro ⟨h | h, h'⟩
    · exact h
    · rw [h, hb] at h'; nlinarith
  · intro h; have h : α = _ := h; exact ⟨Or.inl h, by rw [h, hb]; nlinarith⟩
  · rintro ⟨h | h, h'⟩ <;> rw [h, hb] at h' <;> nlinarith
  · exact fun h => h.elim
example := (past_sinus 9 5 (30 * π / 180) (by norm_num) (by norm_num) (by positivity)
  (by rw [show 30 * π / 180 = π / 6 by ring, Real.sin_pi_div_six]; norm_num)).2.1 rfl
/-- Pomožna trditev: spodnja in zgornja meja za `cos θ°` iz Taylorjevega polinoma (preverita jih `norm_num`).
pomozno -/
theorem cos_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (hlo : lo ≤ (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.cos (θ * π / 180) ∧ Real.cos (θ * π / 180) ≤ hi := by
  have h := cos_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
example : (0:ℝ) ≤ (1 - (0 * 3.1415926536 / 180) ^ 2 / 2 + (0 * 3.1415926536 / 180) ^ 4 / 24 -
      (0 * 3.1415926536 / 180) ^ 6 / 720 + (0 * 3.1415926536 / 180) ^ 8 / 40320) -
      (0 / 180 * (1 / 10 ^ 10) + (0 * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ∧
    (1 - (0 * 3.1415926536 / 180) ^ 2 / 2 + (0 * 3.1415926536 / 180) ^ 4 / 24 -
      (0 * 3.1415926536 / 180) ^ 6 / 720 + (0 * 3.1415926536 / 180) ^ 8 / 40320) +
      (0 / 180 * (1 / 10 ^ 10) + (0 * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ (2:ℝ) := by constructor <;> norm_num
/-- Pomožna trditev: spodnja in zgornja meja za `sin θ°` iz Taylorjevega polinoma.
pomozno -/
theorem sin_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (hlo : lo ≤ ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 + (θ * 3.1415926536 / 180) ^ 9 / 362880) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 + (θ * 3.1415926536 / 180) ^ 9 / 362880) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.sin (θ * π / 180) ∧ Real.sin (θ * π / 180) ≤ hi := by
  have h := sin_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
example : (-1:ℝ) ≤ ((0 * 3.1415926536 / 180) - (0 * 3.1415926536 / 180) ^ 3 / 6 +
      (0 * 3.1415926536 / 180) ^ 5 / 120 - (0 * 3.1415926536 / 180) ^ 7 / 5040 + (0 * 3.1415926536 / 180) ^ 9 / 362880) -
      (0 / 180 * (1 / 10 ^ 10) + (0 * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ∧
    ((0 * 3.1415926536 / 180) - (0 * 3.1415926536 / 180) ^ 3 / 6 +
      (0 * 3.1415926536 / 180) ^ 5 / 120 - (0 * 3.1415926536 / 180) ^ 7 / 5040 + (0 * 3.1415926536 / 180) ^ 9 / 362880) +
      (0 / 180 * (1 / 10 ^ 10) + (0 * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ (1:ℝ) := by constructor <;> norm_num
/-- Pomožna trditev: iz `a·π/180 < x < b·π/180` sledi `a < x·180/π < b` (pretvorba v stopinje).
pomozno -/
theorem v_stopinje (x a b : ℝ) (ha : a * π / 180 < x) (hb : x < b * π / 180) : a < x * 180 / π ∧ x * 180 / π < b := by
  have hpi := Real.pi_pos
  constructor
  · rw [lt_div_iff₀ hpi]; nlinarith
  · rw [div_lt_iff₀ hpi]; nlinarith
example : (0:ℝ) * π / 180 < π / 180 ∧ π / 180 < 2 * π / 180 := by constructor <;> nlinarith [Real.pi_pos]

/-! ## Rešeni primeri -/
/-- Primer 1, koraki 2–5: `a² = 14400`, `b² = 22500`, `2ab = 36000`; `cos 20° ≈ 0,9397`; popravek `2ab cos γ ≈ 33829`; `c² ≈ 14400 + 22500 −
33829 = 3071`; `c ≈ 55,4 m`; brez odstopanja bi ostalo `150 − 120 = 30 m`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer1
besedilo: »Kvadrata: $a^2 = 14400\,\mathrm{m^2}$, $b^2 = 22500\,\mathrm{m^2}$. Še $2ab = 36000\,\mathrm{m^2}$. 3. Ker je $\cos 20^\circ \approx 0{,}9397$, je popravek $2ab\cos\gamma \approx 33829\,\mathrm{m^2}$. 4. $c^2 \approx 14400 + 22500 - 33829 = 3071$, torej $c^2 \approx 3071\,\mathrm{m^2}$. 5. Korenimo: $c \approx 55{,}4\,\mathrm{m}$. 6. Odgovor: žoga je približno $55\,\mathrm{m}$ od zastavice. Brez odstopanja bi ji ostalo le $30\,\mathrm{m}$.« -/
theorem primer1 : (120:ℝ) ^ 2 = 14400 ∧ (150:ℝ) ^ 2 = 22500 ∧ (2:ℝ) * 120 * 150 = 36000 ∧ |Real.cos (20 * π / 180) - 0.9397| < 0.00005 ∧
    |36000 * Real.cos (20 * π / 180) - 33829| < 0.5 ∧ (14400:ℝ) + 22500 - 33829 = 3071 ∧
    |14400 + 22500 - 36000 * Real.cos (20 * π / 180) - 3071| < 0.5 ∧
    |Real.sqrt (14400 + 22500 - 36000 * Real.cos (20 * π / 180)) - 55.4| < 0.05 ∧ (150:ℝ) - 120 = 30 := by
  obtain ⟨l, u⟩ := cos_meja 20 0.939692 0.939693 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨sl, su⟩ := sqrt_med (14400 + 22500 - 36000 * Real.cos (20 * π / 180)) 55.41 55.42
    (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, by norm_num, ?_, ?_, by norm_num⟩ <;>
    (rw [abs_lt]; constructor <;> linarith)
/-- Primer 1, korak 2: v Nikinem trikotniku (a = 120, b = 150, γ = 20°) je a² = 14400, b² = 22500, 2ab = 36000, torej c² = 14400 + 22500 −
36000 cos 20°.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer1-k2
besedilo: »Kvadrata: $a^2 = 14400\,\mathrm{m^2}$, $b^2 = 22500\,\mathrm{m^2}$. Še $2ab = 36000\,\mathrm{m^2}$.« -/
theorem primer1_k2 {a b c α β : ℝ} (h : Trikotnik a b c α β (20 * π / 180)) (ha : a = 120) (hb : b = 150) :
    a ^ 2 = 14400 ∧ b ^ 2 = 22500 ∧ 2 * a * b = 36000 ∧ c ^ 2 = 14400 + 22500 - 36000 * Real.cos (20 * π / 180) := by
  have k := h.kos
  subst ha hb
  exact ⟨by norm_num, by norm_num, by norm_num, by rw [k]; norm_num⟩
example := primer1_k2 (sas 120 150 (20 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])) rfl rfl
/-- Primer 1, korak 4: kvadrat razdalje c med žogo in zastavico je ≈ 14400 + 22500 − 33829 = 3071 m² (c ≈ 55,4 m).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer1-k4
besedilo: »$c^2 \approx 14400 + 22500 - 33829 = 3071$, torej $c^2 \approx 3071\,\mathrm{m^2}$.« -/
theorem primer1_k4 {c α β : ℝ} (h : Trikotnik 120 150 c α β (20 * π / 180)) :
    (14400 + 22500 - 33829 : ℝ) = 3071 ∧ |c ^ 2 - 3071| < 0.5 ∧ |c - 55.4| < 0.05 := by
  have k := (primer1_k2 h rfl rfl).2.2.2
  have p := primer1.2.2.2.2.2.2
  exact ⟨by norm_num, by rw [k]; exact p.1, by rw [← Real.sqrt_sq h.koti.1.2.2.le, k]; exact p.2.1⟩
example := primer1_k4 (sas 120 150 (20 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos]))
/-- Primer 2, obrazec: γ = 180° − α − β in a/sin α = b/sin β = c/sin γ.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer2-obrazec
besedilo: »$\gamma = 180^\circ - \alpha - \beta$, nato $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta} = \dfrac{c}{\sin\gamma}$« -/
theorem primer2_obrazec {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : γ = π - α - β ∧
    a / Real.sin α = b / Real.sin β ∧ b / Real.sin β = c / Real.sin γ := ⟨by linarith [h.koti.2.2], h.razmerja⟩
example := primer2_obrazec (asa 1 (π / 3) (π / 4) one_pos (by positivity) (by positivity) (by linarith [Real.pi_pos]))
/-- Primer 2, koraki 1–4: `γ = 180° − 52° − 71° = 57°`; `c / sin γ = 400 / sin 57° ≈ 476,9 m`; `b ≈ 476,9·sin 71° ≈ 451,0 m`; `a ≈ 476,9·sin
52° ≈ 375,8 m`; kontrola: `b` je najdaljša stranica.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer2
besedilo: »Tretji kot: $\gamma = 180^\circ - 52^\circ - 71^\circ = 57^\circ$. Zdaj imamo cel par $c$ in $\gamma$. 2. Skupno razmerje: $\dfrac{c}{\sin\gamma} = \dfrac{400\,\mathrm{m}}{\sin 57^\circ} \approx 476{,}9\,\mathrm{m}$. 3. Stranica $b$ leži nasproti $\beta$, zato $b = \dfrac{c}{\sin\gamma} \cdot \sin\beta \approx 476{,}9\,\mathrm{m} \cdot \sin 71^\circ \approx 451{,}0\,\mathrm{m}$. 4. Stranica $a$ leži nasproti $\alpha$: $a \approx 476{,}9\,\mathrm{m} \cdot \sin 52^\circ \approx 375{,}8\,\mathrm{m}$. 5. Kontrola: največji kot $\beta$ ima nasproti najdaljšo stranico $b$. Ujema se.« -/
theorem primer2 : (180:ℝ) - 52 - 71 = 57 ∧ |400 / Real.sin (57 * π / 180) - 476.9| < 0.05 ∧
    |400 / Real.sin (57 * π / 180) * Real.sin (71 * π / 180) - 451.0| < 0.05 ∧
    |400 / Real.sin (57 * π / 180) * Real.sin (52 * π / 180) - 375.8| < 0.05 ∧ 400 / Real.sin (57 * π / 180) * Real.sin (52 * π / 180) <
      400 / Real.sin (57 * π / 180) * Real.sin (71 * π / 180) ∧ (400:ℝ) < 400 / Real.sin (57 * π / 180) * Real.sin (71 * π / 180) := by
  obtain ⟨l1, u1⟩ := cos_meja 33 0.838670 0.838671 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := cos_meja 19 0.945518 0.945519 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l3, u3⟩ := cos_meja 38 0.788010 0.788011 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [sin_v_cos 57, sin_v_cos 71, sin_v_cos 52]
  rw [show (90:ℝ) - 57 = 33 by norm_num, show (90:ℝ) - 71 = 19 by norm_num,
    show (90:ℝ) - 52 = 38 by norm_num]
  set s1 := Real.cos (33 * π / 180)
  set s2 := Real.cos (19 * π / 180)
  set s3 := Real.cos (38 * π / 180)
  have hs1 : 0 < s1 := by linarith
  have hr1 : 476.94 < 400 / s1 := by rw [lt_div_iff₀ hs1]; nlinarith
  have hr2 : 400 / s1 < 476.95 := by rw [div_lt_iff₀ hs1]; nlinarith
  refine ⟨by norm_num, ?_, ?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [abs_lt]; constructor <;> nlinarith
  · nlinarith
  · nlinarith
/-- Trikotnik s c = 400, α = 52°, β = 71° obstaja.
pomozno -/
theorem regata : Trikotnik (400 / Real.sin (57 * π / 180) * Real.sin (52 * π / 180)) (400 / Real.sin (57 * π / 180) *
    Real.sin (71 * π / 180)) 400 (52 * π / 180) (71 * π / 180) (57 * π / 180) := by
  have t := (asa 400 (57 * π / 180) (52 * π / 180) (by norm_num) (by positivity) (by positivity) (by linarith [Real.pi_pos])).rot
  rw [show 57 * π / 180 + 52 * π / 180 = π - 71 * π / 180 by ring, Real.sin_pi_sub,
    show π - 57 * π / 180 - 52 * π / 180 = 71 * π / 180 by ring] at t
  exact t
/-- Primer 2, korak 1: tretji kot je γ = 180° − 52° − 71° = 57° (c in γ sta zdaj znan par).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer2-k1
besedilo: »Tretji kot: $\gamma = 180^\circ - 52^\circ - 71^\circ = 57^\circ$. Zdaj imamo cel par $c$ in $\gamma$.« -/
theorem primer2_k1 {a b γ : ℝ} (h : Trikotnik a b 400 (52 * π / 180) (71 * π / 180) γ) :
    (180 - 52 - 71 : ℝ) = 57 ∧ γ = 57 * π / 180 := ⟨by norm_num, by linarith [h.koti.2.2]⟩
example := primer2_k1 regata
/-- Primer 2, korak 2: skupno razmerje a/sin α = b/sin β = c/sin γ = 400/sin 57° ≈ 476,9 m.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer2-k2
besedilo: »Skupno razmerje: $\dfrac{c}{\sin\gamma} = \dfrac{400\,\mathrm{m}}{\sin 57^\circ} \approx 476{,}9\,\mathrm{m}$.« -/
theorem primer2_k2 {a b γ : ℝ} (h : Trikotnik a b 400 (52 * π / 180) (71 * π / 180) γ) :
    a / Real.sin (52 * π / 180) = 400 / Real.sin γ ∧ b / Real.sin (71 * π / 180) = 400 / Real.sin γ ∧
    400 / Real.sin γ = 400 / Real.sin (57 * π / 180) ∧ |400 / Real.sin γ - 476.9| < 0.05 := by
  have r := h.razmerja
  exact ⟨r.1.trans r.2, r.2, by rw [(primer2_k1 h).2], by rw [(primer2_k1 h).2]; exact primer2.2.1⟩
example := primer2_k2 regata
/-- Primer 2, korak 3: b = c/sin γ·sin β ≈ 451,0 m (z nezaokroženim razmerjem; 476,9·sin 71° se od 451,0 razlikuje za manj kot 0,1).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer2-k3
besedilo: »Stranica $b$ leži nasproti $\beta$, zato $b = \dfrac{c}{\sin\gamma} \cdot \sin\beta \approx 476{,}9\,\mathrm{m} \cdot \sin 71^\circ \approx 451{,}0\,\mathrm{m}$.« -/
theorem primer2_k3 {a b γ : ℝ} (h : Trikotnik a b 400 (52 * π / 180) (71 * π / 180) γ) :
    b = 400 / Real.sin γ * Real.sin (71 * π / 180) ∧ |b - 451.0| < 0.05 ∧ |476.9 * Real.sin (71 * π / 180) - 451.0| < 0.1 := by
  have e : b = 400 / Real.sin γ * Real.sin (71 * π / 180) := by rw [← (primer2_k2 h).2.1, div_mul_cancel₀ _ h.sinusi.2.2.1.ne']
  refine ⟨e, by rw [e, (primer2_k1 h).2]; exact primer2.2.2.1, ?_⟩
  obtain ⟨l, u⟩ := cos_meja 19 0.945518 0.945519 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [sin_v_cos, show (90:ℝ) - 71 = 19 by norm_num, abs_lt]; constructor <;> linarith
example := primer2_k3 regata
/-- Primer 3, obrazec: v trikotniku s stranicami l, d, p in nasprotnimi koti λ, δ, φ je cos φ = (l² + d² − p²)/(2ld).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-obrazec1
besedilo: »$\cos\varphi = \dfrac{l^2 + d^2 - p^2}{2ld}$« -/
theorem primer3_obrazec1 {l d p lam δ φ : ℝ} (h : Trikotnik l d p lam δ φ) : Real.cos φ = (l ^ 2 + d ^ 2 - p ^ 2) / (2 * l * d) := h.kot.1
/-- Primer 3, obrazec: sin δ = d sin φ/p in λ = 180° − φ − δ.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-obrazec2
besedilo: »nato $\sin\delta = \dfrac{d\sin\varphi}{p}$ in $\lambda = 180^\circ - \varphi - \delta$« -/
theorem primer3_obrazec2 {l d p lam δ φ : ℝ} (h : Trikotnik l d p lam δ φ) : Real.sin δ = d * Real.sin φ / p ∧ lam = π - φ - δ :=
  ⟨by rw [eq_div_iff h.koti.1.2.2.ne']; linarith [h.sin.2], by linarith [h.koti.2.2]⟩
/-- Trikotnik s stranicami 20, 18, 7,32 obstaja.
pomozno -/
theorem gol : Trikotnik 20 18 7.32 (kotS 18 7.32 20) (kotS 7.32 20 18) (kotS 20 18 7.32) :=
  sss 20 18 7.32 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := primer3_obrazec1 gol
example := primer3_obrazec2 gol
/-- Primer 3, korak 2: l² = 400, d² = 324, p² = 53,5824 ≈ 53,58 in 2ld = 720; to da cos φ = (400 + 324 − p²)/720.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-k2
besedilo: »$l^2 = 400\,\mathrm{m^2}$; $d^2 = 324\,\mathrm{m^2}$; $p^2 \approx 53{,}58\,\mathrm{m^2}$; $2ld = 720\,\mathrm{m^2}$.« -/
theorem primer3_k2 {l d p lam δ φ : ℝ} (h : Trikotnik l d p lam δ φ) (hl : l = 20) (hd : d = 18) (hp : p = 7.32) :
    l ^ 2 = 400 ∧ d ^ 2 = 324 ∧ |p ^ 2 - 53.58| < 0.005 ∧ 2 * l * d = 720 ∧ Real.cos φ = (400 + 324 - p ^ 2) / 720 := by
  have k := primer3_obrazec1 h
  have e : 2 * l * d = 720 := by rw [hl, hd]; norm_num
  have e1 : l ^ 2 = 400 := by rw [hl]; norm_num
  have e2 : d ^ 2 = 324 := by rw [hd]; norm_num
  exact ⟨e1, e2, by rw [hp, abs_lt]; constructor <;> norm_num, e, by rw [k, e, e1, e2]⟩
example := primer3_k2 gol rfl rfl rfl
/-- Primer 3, koraki 2 in 3: `p² = 7,32² ≈ 53,58`, `2ld = 720`, `cos φ = (400 + 324 − 53,5824)/720 ≈ 0,9311`, `φ = arccos(…) ≈ 21,4°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-phi
besedilo: »$l^2 = 400\,\mathrm{m^2}$; $d^2 = 324\,\mathrm{m^2}$; $p^2 \approx 53{,}58\,\mathrm{m^2}$; $2ld = 720\,\mathrm{m^2}$. 3. $\cos\varphi \approx \dfrac{400 + 324 - 53{,}58}{720} \approx 0{,}9311$, zato je $\varphi \approx 21{,}4^\circ$.« -/
theorem primer3_phi : (20:ℝ) ^ 2 = 400 ∧ (18:ℝ) ^ 2 = 324 ∧ (7.32:ℝ) ^ 2 = 53.5824 ∧ |(53.5824:ℝ) - 53.58| < 0.005 ∧
    (2:ℝ) * 20 * 18 = 720 ∧ |((400:ℝ) + 324 - 7.32 ^ 2) / 720 - 0.9311| < 0.00005 ∧
    21.38 < Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) * 180 / π ∧ Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) * 180 / π < 21.39 ∧
    |Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) * 180 / π - 21.4| < 0.05 := by
  obtain ⟨l1, u1⟩ := cos_meja 21.38 0.931183 0.931184 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := cos_meja 21.39 0.931119 0.931120 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arccos_med ((400 + 324 - 7.32 ^ 2) / 720) (21.38 * π / 180) (21.39 * π / 180)
    (by positivity) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by norm_num at u2 ⊢; linarith) (by norm_num at l1 ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, d1, d2, ?_⟩
  rw [abs_lt]; constructor <;> linarith
/-- Primer 3, koraki 4–7: `δ` leži nasproti `d = 18`, ki ni najdaljša stranica, zato je oster; `sin δ = 18 sin φ / 7,32 ≈ 0,8967`, `δ ≈
63,7°`; `λ = 180° − φ − δ ≈ 94,9°` (iz zaokroženih `180 − 21,4 − 63,7 = 94,9`), top in nasproti najdaljše stranice `l = 20`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-delta-lambda
besedilo: »Iz sinusnega izreka (z nezaokroženim $\varphi$): $\sin\delta = \dfrac{18\,\mathrm{m} \cdot \sin\varphi}{7{,}32\,\mathrm{m}} \approx 0{,}8967$, zato je $\delta \approx 63{,}7^\circ$. 6. Tretji kot: $\lambda \approx 180^\circ - 21{,}4^\circ - 63{,}7^\circ = 94{,}9^\circ$. Je top in leži nasproti najdaljše stranice $l$, kot mora.« -/
theorem primer3_delta_lambda : let φ := Real.arccos ((400 + 324 - 7.32 ^ 2) / 720)
    let w := 18 * Real.sin φ / 7.32
    |w - 0.8967| < 0.00005 ∧
    63.73 < Real.arcsin w * 180 / π ∧ Real.arcsin w * 180 / π < 63.74 ∧
    |Real.arcsin w * 180 / π - 63.7| < 0.05 ∧
    |180 - φ * 180 / π - Real.arcsin w * 180 / π - 94.9| < 0.05 ∧
    90 < 180 - φ * 180 / π - Real.arcsin w * 180 / π ∧ (180:ℝ) - 21.4 - 63.7 = 94.9 ∧
    (18:ℝ) < 20 ∧ (7.32:ℝ) < 20 := by
  intro φ w
  have hv : Real.sin φ = Real.sqrt (1 - ((400 + 324 - 7.32 ^ 2) / 720) ^ 2) := Real.sin_arccos _
  obtain ⟨q1, q2⟩ := sqrt_med (1 - ((400 + 324 - 7.32 ^ 2) / 720) ^ 2) 0.3646732 0.3646733
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hwe : w = 18 * Real.sqrt (1 - ((400 + 324 - 7.32 ^ 2) / 720) ^ 2) / 7.32 := by simp only [w]; rw [hv]
  have hw1 : 0.8967373 < w := by rw [hwe, lt_div_iff₀ (by norm_num)]; linarith
  have hw2 : w < 0.89673766 := by rw [hwe, div_lt_iff₀ (by norm_num)]; linarith
  obtain ⟨l1, u1⟩ := cos_meja 26.27 0.896718 0.896719 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := cos_meja 26.26 0.896795 0.896796 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arcsin_med w (63.73 * π / 180) (63.74 * π / 180) (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [sin_v_cos]; norm_num at u1 ⊢; linarith) (by rw [sin_v_cos]; norm_num at l2 ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  obtain ⟨p1, p2⟩ := (primer3_phi).2.2.2.2.2.2
  have p2' := p2.1
  refine ⟨?_, d1, d2, ?_, ?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · simp only [φ] at *; rw [abs_lt]; constructor <;> linarith
  · simp only [φ] at *; linarith
/-- Primer 3, korak 4: δ leži nasproti d = 18, ki je krajša od l = 20, zato je δ oster.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-k4
besedilo: »Kot $\delta$ leži nasproti $d = 18\,\mathrm{m}$, ki ni najdaljša stranica, zato je $\delta$ zagotovo oster.« -/
theorem primer3_k4 {p lam δ φ : ℝ} (h : Trikotnik 20 18 p lam δ φ) : δ < lam ∧ δ < π / 2 := by
  have k := h.rot.rot.lega.2.1 (by norm_num)
  exact ⟨k, by linarith [h.koti.2.2, h.koti.2.1.2.2]⟩
example := primer3_k4 gol
/-- Kota φ in δ trikotnika s stranicami 20, 18, 7,32, zapisana z arccos in arcsin.
pomozno -/
theorem primer3_koti {lam δ φ : ℝ} (h : Trikotnik 20 18 7.32 lam δ φ) : φ = Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) ∧
    δ = Real.arcsin (18 * Real.sin (Real.arccos ((400 + 324 - 7.32 ^ 2) / 720)) / 7.32) := by
  have e : φ = Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) := by rw [h.kot.2, kotS]; norm_num
  refine ⟨e, ?_⟩
  rw [← e, ← (primer3_obrazec2 h).1, Real.arcsin_sin (by linarith [h.koti.2.1.2.1, Real.pi_pos]) (primer3_k4 h).2.le]
/-- Primer 3, korak 5: sin δ = 18 sin φ/7,32 ≈ 0,8967 in δ ≈ 63,7°.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-k5
besedilo: »Iz sinusnega izreka (z nezaokroženim $\varphi$): $\sin\delta = \dfrac{18\,\mathrm{m} \cdot \sin\varphi}{7{,}32\,\mathrm{m}} \approx 0{,}8967$, zato je $\delta \approx 63{,}7^\circ$.« -/
theorem primer3_k5 {lam δ φ : ℝ} (h : Trikotnik 20 18 7.32 lam δ φ) : Real.sin δ = 18 * Real.sin φ / 7.32 ∧
    |Real.sin δ - 0.8967| < 0.00005 ∧ |δ * 180 / π - 63.7| < 0.05 := by
  obtain ⟨e1, e2⟩ := primer3_koti h
  have s := (primer3_obrazec2 h).1
  have q := primer3_delta_lambda
  exact ⟨s, by rw [s, e1]; exact q.1, by rw [e2]; exact q.2.2.2.1⟩
example := primer3_k5 gol
/-- Primer 3, korak 6: λ = 180° − φ − δ ≈ 180° − 21,4° − 63,7° = 94,9°; kot je top in leži nasproti najdaljše stranice l = 20.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-k6
besedilo: »Tretji kot: $\lambda \approx 180^\circ - 21{,}4^\circ - 63{,}7^\circ = 94{,}9^\circ$. Je top in leži nasproti najdaljše stranice $l$, kot mora.« -/
theorem primer3_k6 {lam δ φ : ℝ} (h : Trikotnik 20 18 7.32 lam δ φ) : (180 - 21.4 - 63.7 : ℝ) = 94.9 ∧
    |φ * 180 / π - 21.4| < 0.05 ∧ |lam * 180 / π - 94.9| < 0.05 ∧ π / 2 < lam ∧ (18 : ℝ) < 20 ∧ (7.32 : ℝ) < 20 := by
  obtain ⟨e1, e2⟩ := primer3_koti h
  have hp := Real.pi_pos
  have q := primer3_delta_lambda
  have e : lam * 180 / π = 180 - φ * 180 / π - δ * 180 / π := by rw [(primer3_obrazec2 h).2]; field_simp
  have k : 90 < lam * 180 / π := by rw [e, e1, e2]; exact q.2.2.2.2.2.1
  rw [lt_div_iff₀ hp] at k
  exact ⟨by norm_num, by rw [e1]; exact primer3_phi.2.2.2.2.2.2.2.2, by rw [e, e1, e2]; exact q.2.2.2.2.1, by linarith,
    by norm_num, by norm_num⟩
example := primer3_k6 gol
/-- Primer 3, opomba: kalkulator za `λ` iz sinusa vrne `180° − λ ≈ 85,1°`, ker je `arcsin(sin λ) = 180° − λ` za `90° ≤ λ ≤ 270°`; `180 −
85,1 = 94,9`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-kalkulator
besedilo: »Enačba za sinus ima dve rešitvi in kalkulator vrne napačno: pravi kot je $180^\circ - 85{,}1^\circ = 94{,}9^\circ$.« -/
theorem primer3_kalkulator (x : ℝ) (h1 : π / 2 ≤ x) (h2 : x ≤ 3 * π / 2) : Real.arcsin (Real.sin x) = π - x ∧ (180:ℝ) - 85.1 = 94.9 := by
  refine ⟨?_, by norm_num⟩
  rw [← Real.sin_pi_sub]
  exact Real.arcsin_sin (by linarith) (by linarith)
example : π / 2 ≤ π ∧ π ≤ 3 * π / 2 := by constructor <;> linarith [Real.pi_pos]
example :=
  have w : π / 2 ≤ π ∧ π ≤ 3 * π / 2 := by constructor <;> linarith [Real.pi_pos]
  primer3_kalkulator (h1 := w.1) (h2 := w.2)
/-- Primer 3, opomba (za dejanski `λ` iz računa): kalkulator iz `sin λ` vrne kot `≈ 85,1°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer3-kalkulator-lambda
besedilo: »Če bi s sinusom računal kot $\lambda$, bi kalkulator vrnil $85{,}1^\circ$.« -/
theorem primer3_kalkulator_lambda : |Real.arcsin (Real.sin ((180 - Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) * 180 / π -
      Real.arcsin (18 * Real.sin (Real.arccos ((400 + 324 - 7.32 ^ 2) / 720)) / 7.32) * 180 / π) * π / 180)) * 180 / π - 85.1| < 0.05 := by
  obtain ⟨-, -, -, -, h5, h6, -⟩ := primer3_delta_lambda
  set L := 180 - Real.arccos ((400 + 324 - 7.32 ^ 2) / 720) * 180 / π -
      Real.arcsin (18 * Real.sin (Real.arccos ((400 + 324 - 7.32 ^ 2) / 720)) / 7.32) * 180 / π
  rw [abs_lt] at h5
  have hpi := Real.pi_pos
  have hx := (primer3_kalkulator (L * π / 180) (by nlinarith) (by nlinarith)).1
  rw [hx, show (π - L * π / 180) * 180 / π = 180 - L by field_simp, abs_lt]
  constructor <;> linarith
/-- Primer 4: kvadrati `2,4² = 5,76`, `3,1² = 9,61`, `3,5² = 12,25`, imenovalec `2·2,4·3,1 = 14,88`; `cos κ = 3,12/14,88 ≈ 0,2097`, `κ ≈
77,9°`, oster (`cos κ > 0`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer4
besedilo: »$\cos\kappa = \dfrac{5{,}76 + 9{,}61 - 12{,}25}{14{,}88} = \dfrac{3{,}12}{14{,}88} \approx 0{,}2097$, zato je $\kappa \approx 77{,}9^\circ$. Kosinus je pozitiven, zato je tudi največji kot oster.« -/
theorem primer4 : (2.4:ℝ) ^ 2 = 5.76 ∧ (3.1:ℝ) ^ 2 = 9.61 ∧ (3.5:ℝ) ^ 2 = 12.25 ∧ (2:ℝ) * 2.4 * 3.1 = 14.88 ∧
    ((5.76:ℝ) + 9.61 - 12.25) / 14.88 = 3.12 / 14.88 ∧ |(3.12:ℝ) / 14.88 - 0.2097| < 0.00005 ∧
    |Real.arccos (3.12 / 14.88) * 180 / π - 77.9| < 0.05 ∧ Real.arccos (3.12 / 14.88) < π / 2 := by
  obtain ⟨l1, u1⟩ := sin_meja 12.05 0.208765 0.208766 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := sin_meja 12.15 0.210471 0.210472 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arccos_med (3.12 / 14.88) (77.85 * π / 180) (77.95 * π / 180)
    (by positivity) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [cos_v_sin]; norm_num at u1 ⊢; linarith) (by rw [cos_v_sin]; norm_num at l2 ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · nlinarith [Real.pi_pos, hb.2]
/-- Primer 4, obrazec: kot κ med stranicama x in y, nasproti z, ima cos κ = (x² + y² − z²)/(2xy).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer4-obrazec
besedilo: »$\cos\kappa = \dfrac{x^2 + y^2 - z^2}{2xy}$« -/
theorem primer4_obrazec {x y z σ τ κ : ℝ} (h : Trikotnik x y z σ τ κ) : Real.cos κ = (x ^ 2 + y ^ 2 - z ^ 2) / (2 * x * y) := h.kot.1
/-- Trikotnik s stranicami 2,4, 3,1, 3,5 obstaja.
pomozno -/
theorem proga : Trikotnik 2.4 3.1 3.5 (kotS 3.1 3.5 2.4) (kotS 3.5 2.4 3.1) (kotS 2.4 3.1 3.5) :=
  sss 2.4 3.1 3.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := primer4_obrazec proga
/-- Primer 4, korak 1: največji kot κ leži nasproti najdaljše stranice z = 3,5 (oglišče K₁ je skupno stranicama x = |SK₁| in y = |K₁K₂|).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer4-k1
besedilo: »Največji kot leži nasproti najdaljše stranice $z = 3{,}5\,\mathrm{km}$, torej pri točki $K_1$, med stranicama $x$ in $y$.« -/
theorem primer4_k1 {σ τ κ : ℝ} (S K₁ K₂ : R2) (h : Trik K₂ S K₁ 2.4 3.1 3.5 σ τ κ) :
    dist S K₁ = 2.4 ∧ dist K₁ K₂ = 3.1 ∧ dist K₂ S = 3.5 ∧ ∠ S K₁ K₂ = κ ∧ σ < κ ∧ τ < κ := by
  have t : Trikotnik 2.4 3.1 3.5 σ τ κ := ⟨_, _, _, h⟩
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.2, t.rot.lega.2.1 (by norm_num), t.lega.1.1 (by norm_num)⟩
example := primer4_k1 _ _ _ proga.choose_spec.choose_spec.choose_spec
/-- Primer 4, korak 2: x² = 5,76, y² = 9,61, z² = 12,25 in 2xy = 14,88, torej cos κ = (5,76 + 9,61 − 12,25)/14,88.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#primer4-k2
besedilo: »Kvadrati: $2{,}4^2 = 5{,}76$; $3{,}1^2 = 9{,}61$; $3{,}5^2 = 12{,}25$. Imenovalec: $2 \cdot 2{,}4 \cdot 3{,}1 = 14{,}88$.« -/
theorem primer4_k2 {x y z σ τ κ : ℝ} (h : Trikotnik x y z σ τ κ) (hx : x = 2.4) (hy : y = 3.1) (hz : z = 3.5) :
    x ^ 2 = 5.76 ∧ y ^ 2 = 9.61 ∧ z ^ 2 = 12.25 ∧ 2 * x * y = 14.88 ∧ Real.cos κ = (5.76 + 9.61 - 12.25) / 14.88 := by
  have k := h.kot.1
  subst hx hy hz
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [k]; norm_num⟩
example := primer4_k2 proga rfl rfl rfl
/-- Primer 1 in Primer 2, zaokroženi odgovori: `c ≈ 55 m` in `a ≈ 376 m`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#zaokrozeni-odgovori
besedilo: »Odgovor: žoga je približno $55\,\mathrm{m}$ od zastavice.« -/
theorem zaokrozeni_odgovori : |Real.sqrt (14400 + 22500 - 36000 * Real.cos (20 * π / 180)) - 55| < 0.5 ∧
    |400 / Real.sin (57 * π / 180) * Real.sin (52 * π / 180) - 376| < 0.5 := by
  obtain ⟨-, -, -, -, -, -, -, h1, -⟩ := primer1
  obtain ⟨-, -, -, h2, -⟩ := primer2
  rw [abs_lt] at h1 h2 ⊢
  rw [abs_lt]
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩

/-! ## Pogoste napake -/
/-- Pogoste napake: arcsin 0,9 ≈ 64,2°, top kot 180° − arcsin 0,9 ≈ 115,8° ima enak sinus 0,9; splošno je sin(180° − x) = sin x.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#napaka-ena-resitev
besedilo: »Kalkulator za $\sin\alpha = 0{,}9$ vrne $64{,}2^\circ$, top kot $115{,}8^\circ$ pa izpustiš. Sinus je za kota $x$ in $180^\circ - x$ enak.« -/
theorem napaka_ena_resitev : |Real.arcsin 0.9 * 180 / π - 64.2| < 0.05 ∧ |(π - Real.arcsin 0.9) * 180 / π - 115.8| < 0.05 ∧
    π / 2 < π - Real.arcsin 0.9 ∧ Real.sin (π - Real.arcsin 0.9) = 0.9 ∧ ∀ x, Real.sin (π - x) = Real.sin x := by
  refine ⟨sinus_09.2.1, sinus_09.2.2, ?_, by rw [Real.sin_pi_sub, Real.sin_arcsin (by norm_num) (by norm_num)], Real.sin_pi_sub⟩
  linarith [Real.arcsin_lt_pi_div_two.2 (by norm_num : (0.9 : ℝ) < 1)]
/-- Pogoste napake (kot zavoja): pri zavoju za 50° je notranji kot `180° − 50° = 130°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#napaka-zavoj
besedilo: »Tekač se obrne za $50^\circ$, a notranji kot trikotnika je $180^\circ - 50^\circ = 130^\circ$.« -/
theorem napaka_zavoj : (180:ℝ) - 50 = 130 := by norm_num
/-- Pogoste napake (pozabljen koren): `c² = 39` pomeni `c = √39 ≈ 6,24`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#napaka-koren
besedilo: »Rezultat $c^2 = 39$ pomeni $c \approx 6{,}24$.« -/
theorem napaka_koren (c : ℝ) (hc : 0 ≤ c) (h : c ^ 2 = 39) : c = Real.sqrt 39 ∧ |c - 6.24| < 0.005 := by
  have hs : c = Real.sqrt 39 := by rw [← h, Real.sqrt_sq hc]
  obtain ⟨l, u⟩ := sqrt_med 39 6.2449 6.245 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨hs, ?_⟩
  rw [hs, abs_lt]; constructor <;> linarith
example : 0 ≤ Real.sqrt 39 ∧ Real.sqrt 39 ^ 2 = 39 := ⟨Real.sqrt_nonneg _, Real.sq_sqrt (by norm_num)⟩
example :=
  have w : 0 ≤ Real.sqrt 39 ∧ Real.sqrt 39 ^ 2 = 39 := ⟨Real.sqrt_nonneg _, Real.sq_sqrt (by norm_num)⟩
  napaka_koren (hc := w.1) (h := w.2)
/-- Pogoste napake (vrstni red računanja): `(a² + b² − 2ab)·cos γ` v splošnem ni `a² + b² − 2ab cos γ` (npr. `a = 3`, `b = 4`, `γ = 60°`:
`1·0,5 = 0,5`, pravilno pa `25 − 12 = 13`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#napaka-vrstni-red
besedilo: »Računaš $(a^2 + b^2 - 2ab) \cdot \cos\gamma$. Kosinus pripada le popravku: najprej izračunaj $2ab\cos\gamma$, nato ga odštej od $a^2 + b^2$.« -/
theorem napaka_vrstni_red : ((3:ℝ) ^ 2 + 4 ^ 2 - 2 * 3 * 4) * Real.cos (60 * π / 180) = 0.5 ∧
    (3:ℝ) ^ 2 + 4 ^ 2 - 2 * 3 * 4 * Real.cos (60 * π / 180) = 13 := by rw [cos_120_60.2]; norm_num

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: pri topem γ je c² > a² + b².
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#povzetek-top
besedilo: »Pri topem $\gamma$ je $c^2 > a^2 + b^2$.« -/
theorem povzetek_top {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) (hγ : π / 2 < γ) : c ^ 2 > a ^ 2 + b ^ 2 := (tabela_top h).2.1 hγ
example := povzetek_top (sas 1 1 (2 * π / 3) one_pos one_pos (by positivity) (by linarith [Real.pi_pos])) (by linarith [Real.pi_pos])
/-- Ponovitev: a/sin α = b/sin β = c/sin γ = 2R, kjer je R polmer krožnice skozi vsa tri oglišča; taka krožnica obstaja za vsak trikotnik.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#ponovitev-sinusni
besedilo: »$\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta} = \dfrac{c}{\sin\gamma} = 2R$ (na pamet)« -/
theorem ponovitev_sinusni {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : (∃ R, Ocrtan a b c α β γ R) ∧
    ∀ R, Ocrtan a b c α β γ R → a / Real.sin α = b / Real.sin β ∧ b / Real.sin β = c / Real.sin γ ∧ c / Real.sin γ = 2 * R :=
  ⟨⟨_, ocrtan h⟩, fun _ o => ⟨h.razmerja.1, h.razmerja.2, by rw [← h.razmerja.2, ← h.razmerja.1, o.polmer]⟩⟩
example := (ponovitev_sinusni regata).2 _ (ocrtan regata)
/-- Ponovitev: cos γ = (a² + b² − c²)/(2ab); s tem je kot γ trikotnika natanko določen.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#ponovitev-kosinus
besedilo: »$\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab}$ (na pamet)« -/
theorem ponovitev_kosinus {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) : Real.cos γ = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) ∧
    ∀ x ∈ Set.Icc 0 π, Real.cos x = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) → x = γ :=
  ⟨h.kot.1, fun x hx e => kosinus_en_kot x γ hx ⟨h.koti.2.1.2.2.le, h.sinusi.1.2.2.le⟩ (e.trans h.kot.1.symm)⟩
example := (ponovitev_kosinus proga).2 (kotS 2.4 3.1 3.5) ⟨Real.arccos_nonneg _, Real.arccos_le_pi _⟩ proga.kot.1

/-! ## Za maturo -/
/-- Trikotnik s stranicami 3, 5, 7 obstaja.
pomozno -/
theorem trikotnik357 : Trikotnik 3 5 7 (kotS 5 7 3) (kotS 7 3 5) (kotS 3 5 7) :=
  sss 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 1, korak 1: v trikotniku z a = 3, b = 5, c = 7 je največji kot γ, nasproti najdaljše stranice c.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura1-k1
besedilo: »Največji kot leži nasproti najdaljše stranice. Označimo $a = 3\,\mathrm{cm}$, $b = 5\,\mathrm{cm}$, $c = 7\,\mathrm{cm}$; iščemo kot $\gamma$.« -/
theorem matura1_k1 {α β γ : ℝ} (h : Trikotnik 3 5 7 α β γ) : α < γ ∧ β < γ := ⟨h.rot.lega.2.1 (by norm_num), h.lega.1.1 (by norm_num)⟩
example := matura1_k1 trikotnik357
/-- Naloga 1, korak 2: cos γ = (a² + b² − c²)/(2ab) = (9 + 25 − 49)/30 = −15/30 = −1/2.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura1-k2
besedilo: »Po kosinusnem izreku: $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab} = \dfrac{9 + 25 - 49}{30} = \dfrac{-15}{30} = -\dfrac{1}{2}$.« -/
theorem matura1_k2 {a b c α β γ : ℝ} (h : Trikotnik a b c α β γ) (ha : a = 3) (hb : b = 5) (hc : c = 7) :
    Real.cos γ = (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) ∧ (a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b) = (9 + 25 - 49) / 30 ∧
    (9 + 25 - 49 : ℝ) / 30 = -15 / 30 ∧ (-15 : ℝ) / 30 = -(1 / 2) := by
  refine ⟨h.kot.1, by rw [ha, hb, hc]; norm_num, by norm_num, by norm_num⟩
example := matura1_k2 trikotnik357 rfl rfl rfl
/-- Naloga 1: stranice 3, 5, 7; `cos γ = (9 + 25 − 49)/30 = −15/30 = −1/2`; med 0° in 180° ima kosinus `−1/2` le kot 120°.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura1
besedilo: »Po kosinusnem izreku: $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab} = \dfrac{9 + 25 - 49}{30} = \dfrac{-15}{30} = -\dfrac{1}{2}$. 3. Med $0^\circ$ in $180^\circ$ ima kosinus $-\frac{1}{2}$ le kot $120^\circ$.« -/
theorem matura1 (γ : ℝ) (h0 : 0 ≤ γ) (h1 : γ ≤ π) (h : (7:ℝ) ^ 2 = 3 ^ 2 + 5 ^ 2 - 2 * 3 * 5 * Real.cos γ) :
    ((3:ℝ) ^ 2 + 5 ^ 2 - 7 ^ 2) / (2 * 3 * 5) = (9 + 25 - 49) / 30 ∧ ((9:ℝ) + 25 - 49) / 30 = -15 / 30 ∧
    (-15:ℝ) / 30 = -1 / 2 ∧ Real.cos γ = -1 / 2 ∧ γ = 120 * π / 180 := by
  have hc : Real.cos γ = -1 / 2 := by linarith
  refine ⟨by norm_num, by norm_num, by norm_num, hc, ?_⟩
  apply Real.injOn_cos ⟨h0, h1⟩ ⟨by positivity, by nlinarith [Real.pi_pos]⟩
  rw [hc, cos_120_60.1]; norm_num
example : (0:ℝ) ≤ 120 * π / 180 ∧ 120 * π / 180 ≤ π ∧ (7:ℝ) ^ 2 = 3 ^ 2 + 5 ^ 2 - 2 * 3 * 5 * Real.cos (120 * π / 180) := by
  refine ⟨by positivity, by nlinarith [Real.pi_pos], ?_⟩
  rw [cos_120_60.1]; norm_num
example :=
  have w : (0:ℝ) ≤ 120 * π / 180 ∧ 120 * π / 180 ≤ π ∧ (7:ℝ) ^ 2 = 3 ^ 2 + 5 ^ 2 - 2 * 3 * 5 * Real.cos (120 * π / 180) := by
    refine ⟨by positivity, by nlinarith [Real.pi_pos], ?_⟩
    rw [cos_120_60.1]; norm_num
  matura1 (h0 := w.1) (h1 := w.2.1) (h := w.2.2)
/-- `<<RACUN`: `arccos(−1/2)·180/π = 120`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#arccos-minus-pol
besedilo: »Med $0^\circ$ in $180^\circ$ ima kosinus $-\frac{1}{2}$ le kot $120^\circ$.« -/
theorem arccos_minus_pol : Real.arccos (-1 / 2) * 180 / π = 120 := by
  have h : Real.arccos (-1 / 2) = 120 * π / 180 := by
    have e : (-1 / 2 : ℝ) = Real.cos (120 * π / 180) := by rw [cos_120_60.1]; norm_num
    rw [e]
    exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
  rw [h]; field_simp
/-- Trikotnik z b = 62, c = 85, α = 74° obstaja.
pomozno -/
theorem parcela : let a := √(62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos (74 * π / 180))
    Trikotnik a 62 85 (74 * π / 180) (kotS 85 a 62) (kotS a 62 85) :=
  (sas 62 85 (74 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])).rot.rot
/-- Naloga 2 a), korak 1: iz b = 62, c = 85 in vmesnega kota α = 74° kosinusni izrek stranico a enolično določi (trikotnik obstaja).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2-k1
besedilo: »Znani sta dve stranici in kot med njima, zato uporabimo kosinusni izrek.« -/
theorem matura2_k1 : (∃! a, ∃ β γ, Trikotnik a 62 85 (74 * π / 180) β γ) ∧ ∀ a β γ, Trikotnik a 62 85 (74 * π / 180) β γ →
    a ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos (74 * π / 180) := by
  have k : ∀ a β γ, Trikotnik a 62 85 (74 * π / 180) β γ → a ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos (74 * π / 180) :=
    fun a β γ h => h.rot.kos
  refine ⟨⟨_, ⟨_, _, parcela⟩, fun a ⟨β, γ, h⟩ => ?_⟩, k⟩
  rw [← k a β γ h, Real.sqrt_sq h.koti.1.1.le]
example := matura2_k1.2 _ _ _ parcela
/-- Naloga 2 a): `a² = 62² + 85² − 2·62·85·cos 74° = 3844 + 7225 − 10540 cos 74° ≈ 8163,78`, `a ≈ 90,354 ≈ 90,4 m`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2a
besedilo: »a) $a^2 = b^2 + c^2 - 2bc\cos\alpha = 3844 + 7225 - 10540\cos 74^\circ \approx 8163{,}78\,\mathrm{m^2}$, torej $a \approx 90{,}354\,\mathrm{m} \approx 90{,}4\,\mathrm{m}$.« -/
theorem matura2a : (62:ℝ) ^ 2 = 3844 ∧ (85:ℝ) ^ 2 = 7225 ∧ (2:ℝ) * 62 * 85 = 10540 ∧
    |3844 + 7225 - 10540 * Real.cos (74 * π / 180) - 8163.78| < 0.005 ∧
    |Real.sqrt (3844 + 7225 - 10540 * Real.cos (74 * π / 180)) - 90.354| < 0.0005 ∧
    |Real.sqrt (3844 + 7225 - 10540 * Real.cos (74 * π / 180)) - 90.4| < 0.05 := by
  obtain ⟨l, u⟩ := sin_meja 16 0.27563735 0.27563736 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [cos_v_sin, show (90:ℝ) - 74 = 16 by norm_num]
  obtain ⟨sl, su⟩ := sqrt_med (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) 90.3536 90.3537
    (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> linarith)
/-- Naloga 2 b): `β` leži nasproti `b = 62`, ki ni najdaljša, zato je oster; `sin β = b sin α / a ≈ 62·0,96126/90,354 ≈ 0,65961`, `β ≈
41,270° ≈ 41,27°`; z zaokroženim `a = 90,4` pa `β ≈ 41,24°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2b
besedilo: »b) $\sin\beta = \dfrac{b\sin\alpha}{a} \approx \dfrac{62 \cdot 0{,}96126}{90{,}354} \approx 0{,}65961$, zato $\beta \approx 41{,}270^\circ \approx 41{,}27^\circ$.« -/
theorem matura2b : let a := Real.sqrt (3844 + 7225 - 10540 * Real.cos (74 * π / 180))
    |Real.sin (74 * π / 180) - 0.96126| < 0.000005 ∧
    |62 * Real.sin (74 * π / 180) / a - 0.65961| < 0.000005 ∧
    |Real.arcsin (62 * Real.sin (74 * π / 180) / a) * 180 / π - 41.27| < 0.005 ∧
    |Real.arcsin (62 * Real.sin (74 * π / 180) / 90.4) * 180 / π - 41.24| < 0.005 ∧ (62:ℝ) < 85 := by
  intro a
  obtain ⟨l, u⟩ := sin_meja 16 0.27563735 0.27563736 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨cl, cu⟩ := cos_meja 16 0.96126169 0.96126170 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have ha : a = Real.sqrt (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) := by
    simp only [a]; rw [cos_v_sin, show (90:ℝ) - 74 = 16 by norm_num]
  obtain ⟨sl, su⟩ := sqrt_med (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) 90.35365 90.353652
    (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
  rw [← ha] at sl su
  have hs : Real.sin (74 * π / 180) = Real.cos (16 * π / 180) := by rw [sin_v_cos, show (90:ℝ) - 74 = 16 by norm_num]
  rw [hs]
  have hpos : 0 < a := by linarith
  have hq1 : 0.6596105 < 62 * Real.cos (16 * π / 180) / a := by rw [lt_div_iff₀ hpos]; nlinarith
  have hq2 : 62 * Real.cos (16 * π / 180) / a < 0.6596107 := by rw [div_lt_iff₀ hpos]; nlinarith
  obtain ⟨b1l, b1u⟩ := cos_meja 48.735 0.6595425 0.6595428 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  obtain ⟨b2l, b2u⟩ := cos_meja 48.725 0.6596737 0.6596740 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  have hb := arcsin_med (62 * Real.cos (16 * π / 180) / a) (41.265 * π / 180) (41.275 * π / 180)
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [sin_v_cos]; norm_num at b1u ⊢; linarith) (by rw [sin_v_cos]; norm_num at b2l ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  obtain ⟨c1l, c1u⟩ := cos_meja 48.765 0.6591488 0.6591491 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  obtain ⟨c2l, c2u⟩ := cos_meja 48.755 0.6592801 0.6592804 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  have hb' := arcsin_med (62 * Real.cos (16 * π / 180) / 90.4) (41.235 * π / 180) (41.245 * π / 180)
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [sin_v_cos]; norm_num at c1u ⊢; linarith) (by rw [sin_v_cos]; norm_num at c2l ⊢; linarith)
  obtain ⟨e1, e2⟩ := v_stopinje _ _ _ hb'.1 hb'.2
  refine ⟨?_, ?_, ?_, ?_, by norm_num⟩ <;> (rw [abs_lt]; constructor <;> linarith)
/-- Naloga 2 c): polmer očrtane krožnice `R = a / (2 sin α) ≈ 90,354/(2 sin 74°) ≈ 46,997 ≈ 47,0 m`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2c
besedilo: »Iz sinusnega izreka $2R = \dfrac{a}{\sin\alpha}$ sledi $R = \dfrac{90{,}354\,\mathrm{m}}{2\sin 74^\circ} \approx 46{,}997\,\mathrm{m}$.« -/
theorem matura2c : |Real.sqrt (3844 + 7225 - 10540 * Real.cos (74 * π / 180)) / (2 * Real.sin (74 * π / 180)) - 46.997| < 0.0005 ∧
    |Real.sqrt (3844 + 7225 - 10540 * Real.cos (74 * π / 180)) / (2 * Real.sin (74 * π / 180)) - 47.0| < 0.05 := by
  obtain ⟨l, u⟩ := sin_meja 16 0.27563735 0.27563736 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨cl, cu⟩ := cos_meja 16 0.96126169 0.96126170 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [cos_v_sin 74, sin_v_cos 74, show (90:ℝ) - 74 = 16 by norm_num]
  obtain ⟨sl, su⟩ := sqrt_med (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) 90.35365 90.353652
    (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
  have hpos : 0 < 2 * Real.cos (16 * π / 180) := by linarith
  have r1 : 46.99741 < Real.sqrt (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) /
      (2 * Real.cos (16 * π / 180)) := by rw [lt_div_iff₀ hpos]; nlinarith
  have r2 : Real.sqrt (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) /
      (2 * Real.cos (16 * π / 180)) < 46.99745 := by rw [div_lt_iff₀ hpos]; nlinarith
  constructor <;> (rw [abs_lt]; constructor <;> linarith)
/-- Stranica a trikotnika z b = 62, c = 85, α = 74°.
pomozno -/
theorem parcela_a {a β γ : ℝ} (h : Trikotnik a 62 85 (74 * π / 180) β γ) : a = √(3844 + 7225 - 10540 * Real.cos (74 * π / 180)) := by
  rw [show 3844 + 7225 - 10540 * Real.cos (74 * π / 180) = a ^ 2 by rw [matura2_k1.2 a β γ h]; ring, Real.sqrt_sq h.koti.1.1.le]
/-- Naloga 2 b), korak 3: β leži nasproti b = 62 < 85, zato je oster in je edini ostri kot s sinusom b sin α/a.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2-k3
besedilo: »b) Iščemo $\beta$, ki leži nasproti $b = 62\,\mathrm{m}$. Ta stranica ni najdaljša, zato je $\beta$ oster in sinusni izrek da en sam kot.« -/
theorem matura2_k3 {a β γ : ℝ} (h : Trikotnik a 62 85 (74 * π / 180) β γ) : β < π / 2 ∧
    ∀ x, 0 < x → x < π / 2 → (Real.sin x = 62 * Real.sin (74 * π / 180) / a ↔ x = β) := by
  have o : β < π / 2 := by linarith [h.lega.1.1 (by norm_num), h.koti.2.2, h.koti.2.1.1]
  have s : Real.sin β = 62 * Real.sin (74 * π / 180) / a := by rw [eq_div_iff h.koti.1.1.ne']; linarith [h.sin.1]
  have b0 := h.koti.2.1.2.1
  refine ⟨o, fun x x0 x1 => ⟨fun e => ?_, fun e => by rw [e, s]⟩⟩
  exact Real.injOn_sin ⟨by linarith, x1.le⟩ ⟨by linarith, o.le⟩ (e.trans s.symm)
example := (matura2_k3 parcela).2 _ parcela.koti.2.1.2.1 (matura2_k3 parcela).1
/-- Naloga 2 b), korak 4: sin β = b sin α/a ≈ 62·0,96126/90,354 ≈ 0,65961 in β ≈ 41,270° ≈ 41,27°.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2-k4
besedilo: »b) $\sin\beta = \dfrac{b\sin\alpha}{a} \approx \dfrac{62 \cdot 0{,}96126}{90{,}354} \approx 0{,}65961$, zato $\beta \approx 41{,}270^\circ \approx 41{,}27^\circ$.« -/
theorem matura2_k4 {a β γ : ℝ} (h : Trikotnik a 62 85 (74 * π / 180) β γ) :
    Real.sin β = 62 * Real.sin (74 * π / 180) / a ∧ |Real.sin (74 * π / 180) - 0.96126| < 0.000005 ∧ |a - 90.354| < 0.0005 ∧
    |(62 * 0.96126 / 90.354 : ℝ) - 0.65961| < 0.000005 ∧ |Real.sin β - 0.65961| < 0.000005 ∧
    |β * 180 / π - 41.270| < 0.0005 ∧ |β * 180 / π - 41.27| < 0.005 := by
  have hp := Real.pi_pos
  have ea := parcela_a h
  have s : Real.sin β = 62 * Real.sin (74 * π / 180) / a := by rw [eq_div_iff h.koti.1.1.ne']; linarith [h.sin.1]
  obtain ⟨l, u⟩ := sin_meja 16 0.27563735 0.27563736 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨cl, cu⟩ := cos_meja 16 0.96126169 0.96126170 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hc : Real.cos (74 * π / 180) = Real.sin (16 * π / 180) := by rw [cos_v_sin]; norm_num
  have hs : Real.sin (74 * π / 180) = Real.cos (16 * π / 180) := by rw [sin_v_cos]; norm_num
  obtain ⟨sl, su⟩ := sqrt_med (3844 + 7225 - 10540 * Real.sin (16 * π / 180)) 90.35365 90.353652
    (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
  rw [← hc, ← ea] at sl su
  have ha := h.koti.1.1
  have q1 : 0.6596105 < Real.sin β := by rw [s, hs, lt_div_iff₀ ha]; nlinarith
  have q2 : Real.sin β < 0.6596107 := by rw [s, hs, div_lt_iff₀ ha]; nlinarith
  obtain ⟨-, b1u⟩ := cos_meja 48.7305 0.6596014 0.6596019 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b2l, -⟩ := cos_meja 48.7295 0.6596145 0.6596151 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arcsin_med (Real.sin β) (41.2695 * π / 180) (41.2705 * π / 180) (by nlinarith) (by nlinarith) (by nlinarith)
    (by rw [sin_v_cos]; norm_num at b1u ⊢; linarith) (by rw [sin_v_cos]; norm_num at b2l ⊢; linarith)
  rw [Real.arcsin_sin (by linarith [h.koti.2.1.2.1]) (matura2_k3 h).1.le] at hb
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  refine ⟨s, by rw [hs, abs_lt]; constructor <;> linarith, ?_, by rw [abs_lt]; constructor <;> norm_num, ?_, ?_, ?_⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith
example := matura2_k4 parcela
/-- Naloga 2 c), korak 5: krožnica skozi vsa tri oglišča parcele ima 2R = a/sin α, torej R = a/(2 sin 74°) ≈ 46,997 m.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#matura2-k5
besedilo: »c) Krožnica skozi vsa tri oglišča je očrtana krožnica. Iz sinusnega izreka $2R = \dfrac{a}{\sin\alpha}$ sledi $R = \dfrac{90{,}354\,\mathrm{m}}{2\sin 74^\circ} \approx 46{,}997\,\mathrm{m}$.« -/
theorem matura2_k5 {a β γ R : ℝ} (h : Ocrtan a 62 85 (74 * π / 180) β γ R) : 2 * R = a / Real.sin (74 * π / 180) ∧
    R = a / (2 * Real.sin (74 * π / 180)) ∧ |a - 90.354| < 0.0005 ∧ |R - 46.997| < 0.0005 := by
  have ⟨A, B, C, O, t, _⟩ := h
  have t : Trikotnik a 62 85 (74 * π / 180) β γ := ⟨A, B, C, t⟩
  have e : R = a / (2 * Real.sin (74 * π / 180)) := by rw [mul_comm, ← div_div, h.polmer]; ring
  exact ⟨h.polmer.symm, e, (matura2_k4 t).2.2.1, by rw [e, parcela_a t]; exact matura2c.1⟩
example := matura2_k5 (ocrtan parcela)
/-- Ustno vprašanje 3: dani sta stranici a, b in kot β nasproti b. Trikotnik s kotom α obstaja natanko za kandidate (0 < α, sin α = a sin
β/b), pri katerih je α + β < 180°; če je a < b, je tak kot α en sam in oster.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#ustno3
besedilo: »Trikotnik obstaja z vsakim kandidatom, pri katerem je vsota z danim kotom manjša od $180^\circ$. Če dani kot leži nasproti daljše od obeh danih stranic, je iskani kot nasproti krajše stranice in zato oster, tako da je trikotnik en sam.« -/
theorem ustno3 (a b β : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 < β) (h1 : β < π) :
    (∀ α, (∃ c γ, Trikotnik a b c α β γ) ↔ 0 < α ∧ α + β < π ∧ Real.sin α = a * Real.sin β / b) ∧
    (a < b → (∃! α, ∃ c γ, Trikotnik a b c α β γ) ∧ ∀ α c γ, Trikotnik a b c α β γ → α < π / 2) := by
  have k := fun α => ssa a b α β ha hb h0
  refine ⟨k, fun hab => ?_⟩
  have o : ∀ α c γ, Trikotnik a b c α β γ → α < π / 2 := fun α c γ h => by linarith [h.rot.rot.lega.1.1 hab, h.koti.2.2, h.koti.2.1.2.2]
  have s := Real.sin_pos_of_pos_of_lt_pi h0 h1
  have v0 : 0 < a * Real.sin β / b := by positivity
  have v1 : a * Real.sin β / b < Real.sin β := by rw [div_lt_iff₀ hb]; nlinarith
  have v2 := Real.sin_le_one β
  have es : Real.sin (Real.arcsin (a * Real.sin β / b)) = a * Real.sin β / b := Real.sin_arcsin (by linarith) (by linarith)
  have p0 : 0 < Real.arcsin (a * Real.sin β / b) := Real.arcsin_pos.2 v0
  have p1 : Real.arcsin (a * Real.sin β / b) < π / 2 := Real.arcsin_lt_pi_div_two.2 (by linarith)
  have p2 : Real.arcsin (a * Real.sin β / b) + β < π := by
    rcases le_or_gt β (π / 2) with g | g
    · linarith
    · by_contra hc; push Not at hc
      have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) p1.le (by linarith : π - β ≤ _)
      rw [es, Real.sin_pi_sub] at this; linarith
  refine ⟨⟨_, (k _).2 ⟨p0, p2, es⟩, fun α h => ?_⟩, o⟩
  obtain ⟨h3, -, h5⟩ := (k α).1 h
  obtain ⟨c, γ, t⟩ := h
  rw [← h5, Real.arcsin_sin (by linarith) (o α c γ t).le]
example := (ustno3 62 85 (74 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])).2 (by norm_num)

/-! ## Preveri se -/
/-- Preveri se 2: `cos 60° = 0,5`, `cos 120° = −0,5`; pri istih `a, b > 0` je stranica pri 120° daljša: `a² + b² − 2ab·cos 120° > a² + b² −
2ab·cos 60°`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz2
besedilo: »Pri $\gamma = 120^\circ$ je $\cos\gamma < 0$, zato je $c^2 = a^2 + b^2 + 2ab \cdot 0{,}5$, kar je več kot pri $60^\circ$.« -/
theorem kviz2 (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : a ^ 2 + b ^ 2 - 2 * a * b * Real.cos (60 * π / 180) <
      a ^ 2 + b ^ 2 - 2 * a * b * Real.cos (120 * π / 180) := by rw [cos_120_60.1, cos_120_60.2]; nlinarith [mul_pos ha hb]
example : (0:ℝ) < 1 := one_pos
example :=
  have w : (0:ℝ) < 1 := one_pos
  kviz2 (ha := w) (hb := w)
/-- Preveri se 2, napačna pot: sinusa kotov 60° in 120° sta enaka, kosinusa pa ne: cos 60° = 0,5, cos 120° = −0,5.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz2-kosinusa
besedilo: »Enaka sta sinusa, a v kosinusnem izreku nastopa kosinus. $\cos 60^\circ = 0{,}5$, $\cos 120^\circ = -0{,}5$.« -/
theorem kviz2_kosinusa : Real.sin (60 * π / 180) = Real.sin (120 * π / 180) ∧ Real.cos (60 * π / 180) = 0.5 ∧
    Real.cos (120 * π / 180) = -0.5 := ⟨by rw [show 60 * π / 180 = π - 120 * π / 180 by ring, Real.sin_pi_sub], cos_120_60.2, cos_120_60.1⟩
/-- Preveri se 3 (in `<<RACUN`): `a = 5`, `b = 7`, `γ = 60°`: `c² = 25 + 49 − 2·5·7·0,5 = 39`, `c = √39 ≈ 6,24 cm`; napačni `√74 ≈ 8,60`
(Pitagora), `√109 ≈ 10,44` (popravek prištet).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz3
besedilo: »$c^2 = 25 + 49 - 2 \cdot 5 \cdot 7 \cdot 0{,}5 = 39$, torej $c = \sqrt{39}\,\mathrm{cm} \approx 6{,}24\,\mathrm{cm}$.« -/
theorem kviz3 : (5:ℝ) ^ 2 + 7 ^ 2 - 2 * 5 * 7 * Real.cos (60 * π / 180) = 39 ∧
    |Real.sqrt 39 - 6.24| < 0.005 ∧ |Real.sqrt (25 + 49) - 8.60| < 0.005 ∧ |Real.sqrt (74 + 35) - 10.44| < 0.005 := by
  obtain ⟨a1, a2⟩ := sqrt_med 39 6.2449 6.245 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b1, b2⟩ := sqrt_med (25 + 49) 8.602 8.6024 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := sqrt_med (74 + 35) 10.4403 10.4404 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  refine ⟨by rw [cos_120_60.2]; norm_num, ?_, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> linarith)
/-- Preveri se 4, korak 2: sin 30° = 0,5 in 9·0,5 : 5 = 0,9; v Lukovem trikotniku (a = 9, b = 5, β = 30°) je zato sin α = 0,9.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz4-racun
besedilo: »Račun je pravilen: $\sin 30^\circ = 0{,}5$ in $9 \cdot 0{,}5 : 5 = 0{,}9$.« -/
theorem kviz4_racun {c α γ : ℝ} (h : Trikotnik 9 5 c α (30 * π / 180) γ) : Real.sin (30 * π / 180) = 0.5 ∧
    (9 * 0.5 / 5 : ℝ) = 0.9 ∧ Real.sin α = 0.9 := by
  have s : Real.sin (30 * π / 180) = 0.5 := by rw [show 30 * π / 180 = π / 6 by ring, Real.sin_pi_div_six]; norm_num
  have k := h.sin.1
  rw [s] at k
  exact ⟨s, by norm_num, by linarith⟩
/-- Preveri se 4: `a = 9`, `b = 5`, `β = 30°`: `sin α = 9·0,5/5 = 0,9`; poleg `α ≈ 64,2°` je rešitev tudi `α ≈ 115,8°` z `γ ≈ 34,2°`, obe
vsoti z β sta pod 180°, trikotnika sta dva (natanko ta dva kota α nastopita).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz4
besedilo: »Tudi $\alpha \approx 115{,}8^\circ$ ima sinus $0{,}9$, z $\beta = 30^\circ$ pa je vsota še pod $180^\circ$ ($\gamma \approx 34{,}2^\circ$). Trikotnika sta dva.« -/
theorem kviz4 : (9:ℝ) * 0.5 / 5 = 0.9 ∧ Real.arcsin 0.9 * 180 / π + 30 < 180 ∧ (π - Real.arcsin 0.9) * 180 / π + 30 < 180 ∧
    |180 - 30 - (π - Real.arcsin 0.9) * 180 / π - 34.2| < 0.05 ∧
    {α | ∃ c γ, Trikotnik 9 5 c α (30 * π / 180) γ} = {Real.arcsin 0.9, π - Real.arcsin 0.9} := by
  obtain ⟨-, h1, h2⟩ := sinus_09
  rw [abs_lt] at h1 h2
  refine ⟨by norm_num, by linarith, by linarith, ?_, (past_sinus 9 5 (30 * π / 180) (by norm_num) (by norm_num) (by positivity)
    (by rw [show 30 * π / 180 = π / 6 by ring, Real.sin_pi_div_six]; norm_num)).2.1 rfl⟩
  rw [abs_lt]; constructor <;> linarith
example := kviz4_racun ((Set.ext_iff.1 kviz4.2.2.2.2 (Real.arcsin 0.9)).2 (Or.inl rfl)).choose_spec.choose_spec
/-- Preveri se 5 (in `<<RACUN`): notranji kot 130°, `c² = 9 + 4 − 12 cos 130° ≈ 20,71`, `c ≈ 4,55 km`; napačni: s kotom 50° `≈ 2,30`,
naravnost 5, Pitagora `√13 ≈ 3,61`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz5
besedilo: »Notranji kot je $180^\circ - 50^\circ = 130^\circ$. Torej $c^2 = 9 + 4 - 12\cos 130^\circ \approx 20{,}71$ in $c \approx 4{,}55\,\mathrm{km}$.« -/
theorem kviz5 : |9 + 4 - 12 * Real.cos (130 * π / 180) - 20.71| < 0.005 ∧
    |Real.sqrt (9 + 4 - 12 * Real.cos (130 * π / 180)) - 4.55| < 0.005 ∧ |Real.sqrt (9 + 4 - 12 * Real.cos (50 * π / 180)) - 2.30| < 0.005 ∧
    (3:ℝ) + 2 = 5 ∧ |Real.sqrt 13 - 3.61| < 0.005 := by
  obtain ⟨l, u⟩ := sin_meja 40 0.64278760 0.64278762 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h130 : Real.cos (130 * π / 180) = -Real.sin (40 * π / 180) := by
    rw [show 130 * π / 180 = 40 * π / 180 + π / 2 by ring, Real.cos_add_pi_div_two]
  have h50 : Real.cos (50 * π / 180) = Real.sin (40 * π / 180) := by rw [cos_v_sin]; norm_num
  rw [h130, h50]
  obtain ⟨s1, s2⟩ := sqrt_med (9 + 4 - 12 * -Real.sin (40 * π / 180)) 4.5512 4.5513 (by norm_num) (by norm_num)
    (by nlinarith) (by nlinarith)
  obtain ⟨t1, t2⟩ := sqrt_med (9 + 4 - 12 * Real.sin (40 * π / 180)) 2.2992 2.2993 (by norm_num) (by norm_num)
    (by nlinarith) (by nlinarith)
  obtain ⟨r1, r2⟩ := sqrt_med 13 3.6055 3.6056 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, ?_, by norm_num, ?_⟩ <;> (rw [abs_lt]; constructor <;> linarith)
/-- Preveri se 5, razlaga napačnega odgovora 5: zaradi zavoja je razdalja `≈ 4,55` strogo krajša od vsote odsekov `3 + 2`.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz5-krajse
besedilo: »To bi veljalo le, če bi tekel naravnost. Zaradi zavoja je razdalja krajša od vsote odsekov.« -/
theorem kviz5_krajse : Real.sqrt (9 + 4 - 12 * Real.cos (130 * π / 180)) < 3 + 2 := by
  obtain ⟨-, h, -⟩ := kviz5
  rw [abs_lt] at h
  linarith [h.2]
/-- Preveri se 6 (in `<<RACUN`): `a = 7`, `b = 8`, `γ = 120°`: `c² = 49 + 64 − 2·7·8·(−1/2) = 113 + 56 = 169`, `c = 13 cm`; napačni `√57 ≈
7,55`, `√113 ≈ 10,63`, 169 (`c²`).
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz6
besedilo: »$c^2 = 49 + 64 - 2 \cdot 7 \cdot 8 \cdot \left(-\frac{1}{2}\right) = 113 + 56 = 169$, torej $c = 13\,\mathrm{cm}$.« -/
theorem kviz6 : (7:ℝ) ^ 2 + 8 ^ 2 - 2 * 7 * 8 * Real.cos (120 * π / 180) = 113 + 56 ∧ (113:ℝ) + 56 = 169 ∧
    Real.sqrt 169 = 13 ∧ |Real.sqrt 57 - 7.55| < 0.005 ∧ |Real.sqrt 113 - 10.63| < 0.005 := by
  obtain ⟨a1, a2⟩ := sqrt_med 57 7.5498 7.5499 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b1, b2⟩ := sqrt_med 113 10.6301 10.6302 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [cos_120_60.1]; norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [show (169:ℝ) = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  all_goals (rw [abs_lt]; constructor <;> linarith)
/-- Preveri se 6, napačna pot: z napačno vrednostjo cos 120° = 0,5 dobimo √(49 + 64 − 2ab·0,5) = √57 ≈ 7,55; pravilno je cos 120° = −0,5
(kot je top) in se popravek 2ab·0,5 = 56 prišteje.
trditev: MAT-SS-3/sinusni-in-kosinusni-izrek#kviz6-predznak
besedilo: »Vzel si $\cos 120^\circ = 0{,}5$. Kot je top, zato je $\cos 120^\circ = -0{,}5$ in se popravek $2ab \cdot 0{,}5$ prišteje.« -/
theorem kviz6_predznak : |√(7 ^ 2 + 8 ^ 2 - 2 * 7 * 8 * 0.5) - 7.55| < 0.005 ∧ π / 2 < 120 * π / 180 ∧
    Real.cos (120 * π / 180) = -0.5 ∧ Real.cos (120 * π / 180) ≠ 0.5 ∧
    (7 : ℝ) ^ 2 + 8 ^ 2 - 2 * 7 * 8 * Real.cos (120 * π / 180) = 7 ^ 2 + 8 ^ 2 + 2 * 7 * 8 * 0.5 := by
  have c := cos_120_60.1
  refine ⟨?_, by linarith [Real.pi_pos], c, by rw [c]; norm_num, by rw [c]; ring⟩
  rw [show (7 ^ 2 + 8 ^ 2 - 2 * 7 * 8 * 0.5 : ℝ) = 57 by norm_num]; exact kviz6.2.2.2.1

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example :=
  have w : (0:ℝ) ∈ Set.Icc 0 π := ⟨le_rfl, Real.pi_pos.le⟩
  kosinus_en_kot (hx := w) (hy := w) (h := rfl)
example :=
  have w : (0:ℝ) < 1 ∧ (0:ℝ) < π := ⟨one_pos, Real.pi_pos⟩
  sestilo (ha := w.1) (hb := w.1) (h0 := le_refl (0:ℝ)) (h12 := w.2) (h2 := le_refl π)
example :=
  have w : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧ ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
    have h := t_nekolinearen
    have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
    refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
    · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
    · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
    · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
  sinusni_izrek (hα := w.1) (hβ := w.2.1)
example :=
  have w : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧ ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
    have h := t_nekolinearen
    have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
    refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
    · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
    · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
    · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
  vecji_kot_daljsa_stranica (h := w.2.2.2.1)
example :=
  have w : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧ ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
    have h := t_nekolinearen
    have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
    refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
    · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
    · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
    · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
  kot_nasproti_krajse_oster (h := w.2.2.2.1) (hd := w.2.2.2.2.1)
example :=
  have w : Real.sin (∠ tC tA tB) ≠ 0 ∧ Real.sin (∠ tA tB tC) ≠ 0 ∧ tB ≠ tA ∧ ¬Collinear ℝ ({tA, tB, tC} : Set (EuclideanSpace ℝ (Fin 2))) ∧ dist tA tB < dist tA tC ∧ ∠ tC tA tB = π / 2 := by
    have h := t_nekolinearen
    have hp : ∠ tC tA tB = π / 2 := by rw [EuclideanGeometry.angle_comm]; exact t_pravi
    refine ⟨?_, sin_ne_zero_of_not_collinear h, ?_, h, ?_, hp⟩
    · rw [hp, Real.sin_pi_div_two]; exact one_ne_zero
    · intro hBA; apply h; rw [hBA]; simp [collinear_pair]
    · simp [EuclideanSpace.dist_eq, tA, tB, tC, Fin.sum_univ_two]
  visina (h := w.2.2.2.2.2)

end Evklid.Lekcije.MAT_SS_3.SinusniInKosinusniIzrek
