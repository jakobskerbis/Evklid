/-
vir: content/lessons/UNI-ULFGG-GTRDNOST/strig-pri-upogibu.md
sha256: d961b7f1206d6d00e8e7fca0e9047e3414ebc5cb451a7ac9f0739376c93e8d17
Model: prerez je funkcija širine w(ζ) po višini ζ od nevtralne osi; ploščina, statični moment S_y in vztrajnostni moment I_y so integrali `mo 0`, `mo 1`, `mo 2` (∫ ζⁿ w dζ). Normalna napetost je
σ = Mζ/I_y (Bernoulli, predpostavka lekcije), strižna je po širini reza enakomerna (`zur` = T S_y/(I_y b)); formula Žuravskega je izpeljana iz ravnotežja odrezanega kosa vsake dolžine
(`Kos`). Pravokotnik, krog in kolobar imajo prave širine, I- in T-prerez pa stopničasto širino, zato so vsi S_y in I_y izračunani z integrali. Sile so v N, dolžine v mm, napetosti v MPa.
»≈« so meje na zapisana mesta za natančne vrednosti; pri tanki cevi je 2T/A limita, ko gre notranji polmer proti zunanjemu.
Ni v Leanu: da je strižna napetost res enakomerna po širini, trdnosti lesa, jekla in lepila, vodoravni strižni tok v pasovih in njegova slika, približek τ ≈ T/(h_s t_s) za splošne prereze
(dokazan je za prerez iz tretjega primera), strižno središče, Timošenkova teorija, risbe, uporaba v stroki, besedila nalog, navodila, ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFGG_GTRDNOST.StrigPriUpogibu

open Real Set MeasureTheory

/-! ## Orodje: prerez kot funkcija širine -/

/-- Moment reda n dela prereza s širino w med višinama a in b: ∫ ζⁿ w(ζ) dζ (n = 0 ploščina, 1 statični, 2 vztrajnostni moment). -/
noncomputable def mo (n : ℕ) (w : ℝ → ℝ) (a b : ℝ) : ℝ := ∫ z in a..b, z ^ n * w z
/-- Strižna napetost Žuravskega na višini z prereza s širino w, spodnjim robom u in zgornjim v, pri prečni sili T. -/
noncomputable def zur (T : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : ℝ := T * mo 1 w z v / (mo 2 w u v * w z)
/-- Strižni tok na višini z. -/
noncomputable def tok (T : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : ℝ := T * mo 1 w z v / mo 2 w u v
/-- Pravokotnik s širino b in višino h: strižna napetost na višini z od osi. -/
noncomputable def prav (T b h z : ℝ) : ℝ := zur T (fun _ => b) (-(h / 2)) (h / 2) z
/-- Rezultanta normalnih napetosti σ = Mζ/I na delu prereza od z do vrha v. -/
noncomputable def Nor (M : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : ℝ := ∫ s in z..v, M * s / mo 2 w u v * w s
/-- Ravnotežje odrezanega kosa nad višino z v smeri osi nosilca za vsak odsek od x₁ do x₂: razlika rezultant normalnih napetosti je enaka strižni sili na rez širine b. -/
def Kos (M t : ℝ → ℝ) (w : ℝ → ℝ) (u v z : ℝ) : Prop := ∀ x₁ x₂, Nor (M x₂) w u v z - Nor (M x₁) w u v z = ∫ x in x₁..x₂, t x * w z

/-- pomozno -/
theorem pi6 : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem mo_konst (n : ℕ) (c a b : ℝ) : mo n (fun _ => c) a b = c * (b ^ (n + 1) - a ^ (n + 1)) / (n + 1) := by
  rw [mo, intervalIntegral.integral_mul_const, integral_pow]; ring
/-- Odsek, na katerem je širina stalna (razen morda na robu).
pomozno -/
theorem mo_odsek {n : ℕ} {w : ℝ → ℝ} {c a b : ℝ} (h : a ≤ b) (k : ∀ z ∈ Ioo a b, w z = c) :
    IntervalIntegrable (fun z => z ^ n * w z) volume a b ∧ mo n w a b = c * (b ^ (n + 1) - a ^ (n + 1)) / (n + 1) := by
  have e : EqOn (fun z => z ^ n * c) (fun z => z ^ n * w z) (Ioo a b) := fun z hz => by simp only [k z hz]
  refine ⟨?_, ?_⟩
  · have i : IntervalIntegrable (fun z : ℝ => z ^ n * c) volume a b := (by fun_prop : Continuous fun z : ℝ => z ^ n * c).intervalIntegrable _ _
    rw [intervalIntegrable_iff_integrableOn_Ioo_of_le h] at i ⊢
    exact i.congr_fun e measurableSet_Ioo
  · rw [← mo_konst, mo, mo]; exact (intervalIntegral.integral_congr_Ioo_of_le h e).symm
/-- pomozno -/
theorem mo_vsota {n : ℕ} {w : ℝ → ℝ} {c d a b e : ℝ} (h : a ≤ b) (h' : b ≤ e) (k : ∀ z ∈ Ioo a b, w z = c) (k' : ∀ z ∈ Ioo b e, w z = d) :
    IntervalIntegrable (fun z => z ^ n * w z) volume a e ∧ mo n w a e = c * (b ^ (n + 1) - a ^ (n + 1)) / (n + 1) + d * (e ^ (n + 1) - b ^ (n + 1)) / (n + 1) := by
  have p := mo_odsek (n := n) h k; have q := mo_odsek (n := n) h' k'
  exact ⟨p.1.trans q.1, by rw [← p.2, ← q.2, mo, mo, mo, intervalIntegral.integral_add_adjacent_intervals p.1 q.1]⟩
/-- Rezultanta normalnih napetosti je M S_y/I_y.
pomozno -/
theorem nor (M : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : Nor M w u v z = M * mo 1 w z v / mo 2 w u v := by
  rw [Nor, show (fun s => M * s / mo 2 w u v * w s) = fun s => M / mo 2 w u v * (s ^ 1 * w s) by funext s; ring, intervalIntegral.integral_const_mul, ← mo]; ring
/-- Formula Žuravskega iz ravnotežja kosa pri dM/dx = T.
pomozno -/
theorem zuravski {M T t w : ℝ → ℝ} {u v z x : ℝ} (ht : Continuous t) (hM : HasDerivAt M (T x) x) (hw : w z ≠ 0) (k : Kos M t w u v z) : t x = zur (T x) w u v z := by
  have d1 : HasDerivAt (fun y => Nor (M y) w u v z) (T x * mo 1 w z v / mo 2 w u v) x := by
    simp only [nor]; exact (hM.mul_const _).div_const _
  have d2 : HasDerivAt (fun y => Nor (M y) w u v z) (t x * w z) x := by
    have c : Continuous fun s => t s * w z := ht.mul continuous_const
    have := (intervalIntegral.integral_hasDerivAt_right (c.intervalIntegrable 0 x) c.stronglyMeasurable.stronglyMeasurableAtFilter c.continuousAt).add_const (Nor (M 0) w u v z)
    refine this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)
    simp only [← k 0 y, sub_add_cancel]
  rw [zur, ← div_div, d1.unique d2, mul_div_cancel_right₀ _ hw]
/-- Zgled ravnotežja: pravokotnik 1 × 2 z M(x) = x.
pomozno -/
theorem kos_zgled : Kos (fun x => x) (fun _ => zur 1 (fun _ => 1) (-1) 1 0) (fun _ => 1) (-1) 1 0 := by
  intro a b
  rw [nor, nor, intervalIntegral.integral_const, zur, smul_eq_mul]; ring

/-- Pravokotnik.
pomozno -/
theorem prav_eq {T b h : ℝ} (hb : 0 < b) (hh : 0 < h) (z : ℝ) : mo 1 (fun _ => b) z (h / 2) = b / 2 * (h ^ 2 / 4 - z ^ 2) ∧ mo 2 (fun _ => b) (-(h / 2)) (h / 2) = b * h ^ 3 / 12 ∧
    prav T b h z = 3 * T / (2 * b * h) * (1 - 4 * z ^ 2 / h ^ 2) := by
  have a : mo 1 (fun _ => b) z (h / 2) = b / 2 * (h ^ 2 / 4 - z ^ 2) := by rw [mo_konst]; norm_num; ring
  have c : mo 2 (fun _ => b) (-(h / 2)) (h / 2) = b * h ^ 3 / 12 := by rw [mo_konst]; norm_num; ring
  refine ⟨a, c, ?_⟩
  rw [prav, zur, a, c]; field_simp; ring
/-- pomozno -/
theorem prav_max {T b h : ℝ} (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) : IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (3 / 2 * (T / (b * h))) ∧ prav T b h 0 = 3 / 2 * (T / (b * h)) := by
  have e : prav T b h 0 = 3 / 2 * (T / (b * h)) := by rw [(prav_eq hb hh 0).2.2]; field_simp; ring
  refine ⟨⟨⟨0, ⟨by linarith, by linarith⟩, e⟩, ?_⟩, e⟩
  rintro _ ⟨z, -, rfl⟩
  rw [← e, (prav_eq hb hh z).2.2, (prav_eq hb hh 0).2.2]
  exact mul_le_mul_of_nonneg_left (by have : 0 ≤ 4 * z ^ 2 / h ^ 2 := by positivity
                                      simpa using this) (by positivity)

/-! ## Orodje: krog -/

/-- Širina kroga s polmerom r na višini ζ (zunaj kroga je 0, ker je koren negativnega števila v Leanu 0). -/
noncomputable def kr (r z : ℝ) : ℝ := 2 * √(r ^ 2 - z ^ 2)
/-- pomozno -/
theorem kr_cont (r : ℝ) (n : ℕ) : Continuous fun z => z ^ n * kr r z := by unfold kr; fun_prop
/-- Statični moment odseka kroga nad višino z.
pomozno -/
theorem kr_S {r z : ℝ} (h1 : -r ≤ z) (h2 : z ≤ r) : mo 1 (kr r) z r = 2 / 3 * ((r ^ 2 - z ^ 2) * √(r ^ 2 - z ^ 2)) := by
  have c : ContinuousOn (fun s => -(2 / 3) * ((r ^ 2 - s ^ 2) * √(r ^ 2 - s ^ 2))) (Icc z r) := by fun_prop
  rw [mo, intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le h2 c (fun s hs => ?_) ((kr_cont r 1).intervalIntegrable _ _)]
  · simp
  · have p : 0 < r ^ 2 - s ^ 2 := by nlinarith [hs.1, hs.2]
    have q : √(r ^ 2 - s ^ 2) ≠ 0 := (sqrt_pos.2 p).ne'
    have d : HasDerivAt (fun s : ℝ => r ^ 2 - s ^ 2) (-(2 * s)) s := by simpa using (hasDerivAt_pow 2 s).const_sub (r ^ 2)
    refine ((d.mul (d.sqrt p.ne')).const_mul (-(2 / 3))).congr_deriv ?_
    rw [kr]; field_simp; rw [sq_sqrt p.le]; ring
/-- Ploščina kroga.
pomozno -/
theorem kr_A {r : ℝ} (h : 0 < r) : mo 0 (kr r) (-r) r = π * r ^ 2 := by
  have e : (fun x : ℝ => (r * x) ^ 0 * kr r (r * x)) = fun x => 2 * r * √(1 - x ^ 2) := by
    funext x
    rw [kr, show r ^ 2 - (r * x) ^ 2 = r ^ 2 * (1 - x ^ 2) by ring, sqrt_mul (sq_nonneg r), sqrt_sq h.le]; ring
  have k := intervalIntegral.mul_integral_comp_mul_left (f := fun z => z ^ 0 * kr r z) (a := -1) (b := 1) r
  rw [e, intervalIntegral.integral_const_mul, integral_sqrt_one_sub_sq, mul_neg_one, mul_one] at k
  rw [mo, ← k]; ring
/-- Vztrajnostni moment kroga je A r²/4.
pomozno -/
theorem kr_I {r : ℝ} (h : 0 < r) : mo 2 (kr r) (-r) r = mo 0 (kr r) (-r) r * r ^ 2 / 4 := by
  have c : ContinuousOn (fun s => s * ((r ^ 2 - s ^ 2) * √(r ^ 2 - s ^ 2))) (Icc (-r) r) := by fun_prop
  have i0 := (kr_cont r 0).intervalIntegrable (μ := volume) (-r) r
  have i2 := (kr_cont r 2).intervalIntegrable (μ := volume) (-r) r
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (by linarith) c (fun s hs => (?_ : HasDerivAt _ (r ^ 2 / 2 * (s ^ 0 * kr r s) - 2 * (s ^ 2 * kr r s)) s)) ((i0.const_mul _).sub (i2.const_mul _))
  · rw [intervalIntegral.integral_sub (i0.const_mul _) (i2.const_mul _), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, ← mo, ← mo] at this
    simp at this; linarith
  · have p : 0 < r ^ 2 - s ^ 2 := by nlinarith [hs.1, hs.2]
    have q : √(r ^ 2 - s ^ 2) ≠ 0 := (sqrt_pos.2 p).ne'
    have d : HasDerivAt (fun s : ℝ => r ^ 2 - s ^ 2) (-(2 * s)) s := by simpa using (hasDerivAt_pow 2 s).const_sub (r ^ 2)
    refine ((hasDerivAt_id' s).mul (d.mul (d.sqrt p.ne'))).congr_deriv ?_
    simp only [Pi.mul_apply]
    rw [kr]; field_simp; rw [sq_sqrt p.le]; ring

/-- Strižna napetost v krogu in njen maksimum.
pomozno -/
theorem kr_max {T r : ℝ} (hT : 0 ≤ T) (h : 0 < r) : IsGreatest (zur T (kr r) (-r) r '' Ioo (-r) r) (4 / 3 * (T / (π * r ^ 2))) ∧ zur T (kr r) (-r) r 0 = 4 / 3 * (T / (π * r ^ 2)) := by
  have p := pi_pos
  have e : ∀ z ∈ Ioo (-r) r, zur T (kr r) (-r) r z = 4 / 3 * (T / (π * r ^ 2)) * (1 - z ^ 2 / r ^ 2) := fun z hz => by
    have q : 0 < r ^ 2 - z ^ 2 := by nlinarith [hz.1, hz.2]
    have s : √(r ^ 2 - z ^ 2) ≠ 0 := (sqrt_pos.2 q).ne'
    rw [zur, kr_S hz.1.le hz.2.le, kr_I h, kr_A h, kr]; field_simp
  have z0 : (0 : ℝ) ∈ Ioo (-r) r := ⟨by linarith, h⟩
  have e0 : zur T (kr r) (-r) r 0 = 4 / 3 * (T / (π * r ^ 2)) := by rw [e 0 z0]; simp
  refine ⟨⟨⟨0, z0, e0⟩, ?_⟩, e0⟩
  rintro _ ⟨z, hz, rfl⟩
  rw [e z hz]
  exact mul_le_of_le_one_right (by positivity) (by have : 0 ≤ z ^ 2 / r ^ 2 := by positivity
                                                   linarith)
/-- Širina kolobarja (cevi) z zunanjim polmerom R in notranjim r. -/
noncomputable def cev (R r z : ℝ) : ℝ := kr R z - kr r z
/-- Zunaj notranjega kroga je širina 0, zato se moment ne spremeni.
pomozno -/
theorem kr_zun {R r : ℝ} (h : 0 < r) (hr : r ≤ R) (n : ℕ) : mo n (kr r) (-R) R = mo n (kr r) (-r) r ∧ ∀ z ∈ Icc (-R) R, mo 1 (kr r) z R = 2 / 3 * √(r ^ 2 - z ^ 2) ^ 3 := by
  have k0 : ∀ z, r ^ 2 ≤ z ^ 2 → kr r z = 0 := fun z hz => by rw [kr, sqrt_eq_zero_of_nonpos (by linarith), mul_zero]
  have i := fun (m : ℕ) (a b : ℝ) => (kr_cont r m).intervalIntegrable (μ := volume) a b
  have nic : ∀ (m : ℕ) (a b : ℝ), a ≤ b → (∀ z ∈ Ioo a b, r ^ 2 ≤ z ^ 2) → mo m (kr r) a b = 0 := fun m a b hab hz => by
    rw [(mo_odsek hab fun z q => k0 z (hz z q)).2]; ring
  have a1 := fun m => nic m r R hr fun z hz => by nlinarith [hz.1]
  constructor
  · have a2 := nic n (-R) (-r) (by linarith) fun z hz => by nlinarith [hz.2]
    have s := intervalIntegral.integral_add_adjacent_intervals (i n (-R) (-r)) (i n (-r) r)
    have t := intervalIntegral.integral_add_adjacent_intervals (i n (-R) r) (i n r R)
    have := a1 n
    simp only [mo] at *; linarith
  · intro z hz
    have q : ∀ P : ℝ, 0 ≤ P → P * √P = √P ^ 3 := fun P hP => by rw [pow_succ, sq_sqrt hP]
    rcases le_total r z with h1 | h1
    · rw [nic 1 z R hz.2 fun y hy => by nlinarith [hy.1], sqrt_eq_zero_of_nonpos (by nlinarith)]; ring
    · have t := intervalIntegral.integral_add_adjacent_intervals (i 1 z r) (i 1 r R)
      have b1 := a1 1
      rcases le_total (-r) z with h2 | h2
      · have c := kr_S h2 h1
        rw [q _ (by nlinarith)] at c
        simp only [mo] at *; linarith
      · have s := intervalIntegral.integral_add_adjacent_intervals (i 1 z (-r)) (i 1 (-r) r)
        have a2 := nic 1 z (-r) h2 fun y hy => by nlinarith [hy.2]
        have c := kr_S (le_refl (-r)) (by linarith : -r ≤ r)
        rw [neg_sq, sub_self, sqrt_zero, mul_zero, mul_zero] at c
        rw [sqrt_eq_zero_of_nonpos (by nlinarith : r ^ 2 - z ^ 2 ≤ 0)]
        simp only [mo] at *; linarith
/-- Največja strižna napetost v cevi je na nevtralni osi.
pomozno -/
theorem cev_max {T R r : ℝ} (hT : 0 ≤ T) (h : 0 < r) (hr : r < R) :
    IsGreatest (zur T (cev R r) (-R) R '' Ioo (-R) R) (4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2)) * (T / (π * (R ^ 2 - r ^ 2)))) ∧ mo 0 (cev R r) (-R) R = π * (R ^ 2 - r ^ 2) ∧
    zur T (cev R r) (-R) R 0 = 4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2)) * (T / (π * (R ^ 2 - r ^ 2))) := by
  have p := pi_pos
  have hR : 0 < R := h.trans hr
  have i := fun (r : ℝ) (m : ℕ) (a b : ℝ) => (kr_cont r m).intervalIntegrable (μ := volume) a b
  have raz : ∀ (m : ℕ) (a b : ℝ), mo m (cev R r) a b = mo m (kr R) a b - mo m (kr r) a b := fun m a b => by
    rw [mo, mo, mo, ← intervalIntegral.integral_sub (i R m a b) (i r m a b)]; congr 1; funext z; rw [cev]; ring
  have I : mo 2 (cev R r) (-R) R = π * (R ^ 2 - r ^ 2) * (R ^ 2 + r ^ 2) / 4 := by rw [raz, (kr_zun h hr.le 2).1, kr_I h, kr_I hR, kr_A h, kr_A hR]; ring
  have d : 0 < R ^ 2 - r ^ 2 := by nlinarith
  have e : ∀ z ∈ Ioo (-R) R, zur T (cev R r) (-R) R z = 4 / 3 * ((√(R ^ 2 - z ^ 2) ^ 2 + √(R ^ 2 - z ^ 2) * √(r ^ 2 - z ^ 2) + √(r ^ 2 - z ^ 2) ^ 2) / (R ^ 2 + r ^ 2)) * (T / (π * (R ^ 2 - r ^ 2))) := fun z hz => by
    have w : √(r ^ 2 - z ^ 2) < √(R ^ 2 - z ^ 2) := (sqrt_lt_sqrt_iff_of_pos (by nlinarith [hz.1, hz.2])).2 (by linarith)
    rw [zur, I, raz, (kr_zun h hr.le 1).2 z ⟨hz.1.le, hz.2.le⟩, (kr_zun hR le_rfl 1).2 z ⟨hz.1.le, hz.2.le⟩, cev, kr, kr]
    generalize √(R ^ 2 - z ^ 2) = x at *
    generalize √(r ^ 2 - z ^ 2) = y at *
    have : x - y ≠ 0 := by linarith
    rw [show T * (2 / 3 * x ^ 3 - 2 / 3 * y ^ 3) = 2 * (x - y) * (T * (x ^ 2 + x * y + y ^ 2) / 3) by ring, show (2 * x - 2 * y) = 2 * (x - y) by ring]
    field_simp
  have e0 : zur T (cev R r) (-R) R 0 = 4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2)) * (T / (π * (R ^ 2 - r ^ 2))) := by
    rw [e 0 ⟨by linarith, hR⟩]; simp [sqrt_sq hR.le, sqrt_sq h.le]
  refine ⟨⟨⟨0, ⟨by linarith, hR⟩, e0⟩, ?_⟩, by rw [raz, (kr_zun h hr.le 0).1, kr_A h, kr_A hR]; ring, e0⟩
  · rintro _ ⟨z, hz, rfl⟩
    have a : √(R ^ 2 - z ^ 2) ≤ R := by rw [sqrt_le_left hR.le]; nlinarith [sq_nonneg z]
    have b : √(r ^ 2 - z ^ 2) ≤ r := by rw [sqrt_le_left h.le]; nlinarith [sq_nonneg z]
    rw [e z hz]
    gcongr

/-! ## Razlaga -/

/-- Pravokotnik: na robovih je strig nič, največji je v sredini in 1,5 T/A.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#zmota
besedilo: »Na robu prereza je strižna napetost **nič**, največja pa je v sredini, za pravokotnik kar $50\,\%$ večja od $T/A$.« -/
theorem zmota (T b h : ℝ) (hT : 0 < T) (hb : 0 < b) (hh : 0 < h) : prav T b h (h / 2) = 0 ∧ prav T b h (-(h / 2)) = 0 ∧
    IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (prav T b h 0) ∧ prav T b h 0 = (1 + 50 / 100) * (T / (b * h)) := by
  have m := prav_max hT.le hb hh
  refine ⟨?_, ?_, m.2 ▸ m.1, by rw [m.2]; ring⟩ <;> rw [(prav_eq hb hh _).2.2] <;> field_simp <;> ring
example := zmota 12000 100 200 (by norm_num) (by norm_num) (by norm_num)
/-- Linearne normalne napetosti σ = kz, katerih moment je M, so natanko Mz/I_y.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#sigma
besedilo: »$$\sigma_x = \frac{M\,z}{I_y},$$« -/
theorem sigma (s w : ℝ → ℝ) (k M u v : ℝ) (hs : ∀ z, s z = k * z) (hM : ∫ z in u..v, z * s z * w z = M) (hI : mo 2 w u v ≠ 0) (z : ℝ) : s z = M * z / mo 2 w u v := by
  have : M = k * mo 2 w u v := by
    rw [← hM, mo, ← intervalIntegral.integral_const_mul]; congr 1; funext y; rw [hs]; ring
  rw [this, hs]; field_simp
example := sigma (fun z => 2 * z) (fun _ => 1) 2 (∫ z in (-1 : ℝ)..1, z * (2 * z) * 1) (-1) 1 (fun _ => rfl) rfl (by rw [mo_konst]; norm_num) 1
/-- Normalna napetost je na osi nič, po velikosti največja na robu z = ±c.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#sigma-rob
besedilo: »Na nevtralni osi so nič, na robu največje.« -/
theorem sigma_rob (M I c : ℝ) (hc : 0 ≤ c) : M * 0 / I = 0 ∧ IsGreatest ((fun z => |M * z / I|) '' Icc (-c) c) |M * c / I| ∧ |M * (-c) / I| = |M * c / I| := by
  refine ⟨by simp, ⟨⟨c, ⟨by linarith, le_rfl⟩, rfl⟩, ?_⟩, by rw [mul_neg, neg_div, abs_neg]⟩
  rintro _ ⟨z, hz, rfl⟩
  simp only [abs_div, abs_mul]
  have : |z| ≤ |c| := by rw [abs_of_nonneg hc]; exact abs_le.2 hz
  gcongr
example := sigma_rob 5 2 100 (by norm_num)
/-- Momentno ravnotežje kvadra dx × dy × dz da enaki strižni napetosti; na prosti ploskvi je zato τ_xz = 0 in napetost ni povsod T/A.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#rob
besedilo: »da sta strižni napetosti na pravokotnih ravninah enaki: $\tau_{xz} = \tau_{zx}$. Zgornja ploskev nosilca je prosta, na njej ni strižne obtežbe, torej $\tau_{zx} = 0$. Zato je na robu prereza tudi $\tau_{xz} = 0$. Prva sošolčeva trditev odpade: napetost ne more biti povsod $T/A$.« -/
theorem rob (x z dx dy dz T A : ℝ) (h1 : 0 < dx) (h2 : 0 < dy) (h3 : 0 < dz) (h : x * (dy * dz) * dx = z * (dx * dy) * dz) (hz : z = 0) (hT : T ≠ 0) (hA : 0 < A) : x = z ∧ x = 0 ∧ x ≠ T / A := by
  have e : x = z := by
    have : dx * dy * dz ≠ 0 := by positivity
    exact mul_right_cancel₀ this (by linarith)
  exact ⟨e, by rw [e, hz], by rw [e, hz]; exact (div_ne_zero hT hA.ne').symm⟩
example := rob 0 0 1 2 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num)
/-- 1. Rezultanta normalnih napetosti nad rezom.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#rezultanta
besedilo: »Normalne napetosti na $A_o$ dajo rezultanto $N_o = \int_{A_o}\frac{M\,\zeta}{I_y}\,\mathrm{d}A = \frac{M\,S_y}{I_y}$« -/
theorem rezultanta (M : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : (∫ s in z..v, M * s / mo 2 w u v * w s) = M * (∫ s in z..v, s * w s) / mo 2 w u v := by
  have := nor M w u v z; simpa [Nor, mo] using this
/-- 2. Rezultanta na desni in razlika.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#razlika
besedilo: »Na desni je rezultanta $(M + \mathrm{d}M)S_y/I_y$. Razlika $\mathrm{d}M\,S_y/I_y$ hoče kos potisniti vzdolž nosilca.« -/
theorem razlika (M D : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : Nor (M + D) w u v z = (M + D) * mo 1 w z v / mo 2 w u v ∧ Nor (M + D) w u v z - Nor M w u v z = D * mo 1 w z v / mo 2 w u v := by
  rw [nor, nor]; exact ⟨rfl, by ring⟩
/-- 3. Ravnotežje kosa dolžine d s strižno napetostjo t na rezu širine b = w(z).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#ravnotezje
besedilo: »Uravnoteži jo lahko le strižna napetost na vzdolžnem rezu širine $b$: $\tau\,b\,\mathrm{d}x = \mathrm{d}M\,S_y/I_y$.« -/
theorem ravnotezje (M w : ℝ → ℝ) (t u v z x d : ℝ) (k : Kos M (fun _ => t) w u v z) : t * w z * d = (M (x + d) - M x) * mo 1 w z v / mo 2 w u v := by
  have := k x (x + d)
  rw [nor, nor, intervalIntegral.integral_const, smul_eq_mul, add_sub_cancel_left] at this
  linear_combination -this
example := ravnotezje _ _ _ _ _ _ 3 2 kos_zgled
/-- Izrek Žuravskega: iz ravnotežja vsakega kosa in dM/dx = T.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#zuravski
besedilo: »$$\tau_{xz}(z) = \frac{T\,S_y(z)}{I_y\,b(z)},$$« -/
theorem izrek (M T t w : ℝ → ℝ) (u v z x : ℝ) (ht : Continuous t) (hM : HasDerivAt M (T x) x) (hw : w z ≠ 0) (k : Kos M t w u v z) : t x = T x * mo 1 w z v / (mo 2 w u v * w z) := zuravski ht hM hw k
example := izrek (fun x => x) (fun _ => 1) _ (fun _ => 1) (-1) 1 0 5 continuous_const (hasDerivAt_id' 5) one_ne_zero kos_zgled
/-- Statična momenta delov nad in pod rezom sta nasprotno enaka, ker je os težiščna.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#nad-ali-pod
besedilo: »kjer je $S_y(z)$ statični moment dela prereza nad (ali pod) višino $z$ glede na nevtralno os.« -/
theorem nad_ali_pod (w : ℝ → ℝ) (u v z : ℝ) (h1 : IntervalIntegrable (fun z => z ^ 1 * w z) volume u z) (h2 : IntervalIntegrable (fun z => z ^ 1 * w z) volume z v) (h : mo 1 w u v = 0) :
    mo 1 w z v = -mo 1 w u z ∧ |mo 1 w z v| = |mo 1 w u z| := by
  have e : mo 1 w z v = -mo 1 w u z := by
    have := intervalIntegral.integral_add_adjacent_intervals h1 h2
    rw [mo] at *; rw [mo]; linarith
  exact ⟨e, by rw [e, abs_neg]⟩
example := nad_ali_pod (fun _ => 1) (-1) 1 0 ((by fun_prop : Continuous fun z : ℝ => z ^ 1 * 1).intervalIntegrable _ _) ((by fun_prop : Continuous fun z : ℝ => z ^ 1 * 1).intervalIntegrable _ _) (by rw [mo_konst]; norm_num)
/-- Pravokotnik: ploščina nad rezom, njeno težišče in statični moment.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#prav-moment
besedilo: »Za rez na višini $z$ je $A_o = b(h/2 - z)$ s težiščem na $(h/2 + z)/2$, torej $S_y = \frac{b}{2}\left(\frac{h^2}{4} - z^2\right)$« -/
theorem prav_moment (b h z : ℝ) (hb : 0 < b) (hz : z < h / 2) : mo 0 (fun _ => b) z (h / 2) = b * (h / 2 - z) ∧ mo 1 (fun _ => b) z (h / 2) / mo 0 (fun _ => b) z (h / 2) = (h / 2 + z) / 2 ∧
    mo 1 (fun _ => b) z (h / 2) = b / 2 * (h ^ 2 / 4 - z ^ 2) := by
  have p : h / 2 - z ≠ 0 := by linarith
  have a : mo 0 (fun _ => b) z (h / 2) = b * (h / 2 - z) := by rw [mo_konst]; norm_num
  have c : mo 1 (fun _ => b) z (h / 2) = b / 2 * (h ^ 2 / 4 - z ^ 2) := by rw [mo_konst]; norm_num; ring
  exact ⟨a, by rw [a, c, div_eq_div_iff (mul_ne_zero hb.ne' p) two_ne_zero]; ring, c⟩
example := prav_moment 100 200 50 (by norm_num) (by norm_num)
/-- Pravokotnik: potek in največja vrednost strižne napetosti.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#pravokotnik
besedilo: »$$\tau(z) = \frac{3T}{2bh}\left(1 - \frac{4z^2}{h^2}\right), \qquad \tau_{max} = \frac{3}{2}\,\frac{T}{A}.$$« -/
theorem pravokotnik (T b h z : ℝ) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) : prav T b h z = 3 * T / (2 * b * h) * (1 - 4 * z ^ 2 / h ^ 2) ∧
    IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (3 / 2 * (T / (b * h))) := ⟨(prav_eq hb hh z).2.2, (prav_max hT hb hh).1⟩
example := pravokotnik 12000 100 200 50 (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem cev_lim {R : ℝ} (hR : 0 < R) : Filter.Tendsto (fun r : ℝ => 4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2))) (nhdsWithin R (Iio R)) (nhds 2) := by
  have c : ContinuousAt (fun r : ℝ => 4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2))) R := by
    refine ContinuousAt.mul continuousAt_const (ContinuousAt.div (by fun_prop) (by fun_prop) (by positivity))
  have := c.tendsto
  rw [show 4 / 3 * ((R ^ 2 + R * R + R ^ 2) / (R ^ 2 + R ^ 2)) = 2 by field_simp; norm_num] at this
  exact this.mono_left nhdsWithin_le_nhds
/-- Krog: največja napetost je na osi in je 4/3 T/A; cev: na osi, razmerje proti T/A gre z tanjšanjem stene proti 2.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#krog-in-cev
besedilo: »Za poln krog je največja napetost (na nevtralni osi) $\tau_{max} = \frac{4}{3}\,\frac{T}{A}$, za tanko okroglo cev $\tau_{max} = 2\,\frac{T}{A}$.« -/
theorem krog_in_cev (T r R : ℝ) (hT : 0 ≤ T) (h : 0 < r) (hr : r < R) : (mo 0 (kr r) (-r) r = π * r ^ 2 ∧ IsGreatest (zur T (kr r) (-r) r '' Ioo (-r) r) (4 / 3 * (T / mo 0 (kr r) (-r) r)) ∧ zur T (kr r) (-r) r 0 = 4 / 3 * (T / mo 0 (kr r) (-r) r)) ∧
    IsGreatest (zur T (cev R r) (-R) R '' Ioo (-R) R) (4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2)) * (T / mo 0 (cev R r) (-R) R)) ∧
    Filter.Tendsto (fun r : ℝ => 4 / 3 * ((R ^ 2 + R * r + r ^ 2) / (R ^ 2 + r ^ 2))) (nhdsWithin R (Iio R)) (nhds 2) := by
  have c := cev_max hT h hr
  rw [kr_A h, c.2.1]
  exact ⟨⟨rfl, kr_max hT h⟩, c.1, cev_lim (h.trans hr)⟩
example := krog_in_cev 600 3 4 (by norm_num) (by norm_num) (by norm_num)
/-- Zasuk pravokotnika 10 × 20 v 20 × 10: strig enak, normalna napetost na robu (M/(bh²/6)) dvakratna.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#zasuk-nosilca
besedilo: »Strižna ostane enaka: $\tau_{max} = 1{,}5\,T/A$ je odvisna le od ploščine. Normalna se podvoji, ker se odpornostni moment $bh^2/6$ razpolovi.« -/
theorem zasuk_nosilca (T M b h : ℝ) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) : IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (1.5 * (T / (b * h))) ∧
    M * (h / 2) / mo 2 (fun _ => b) (-(h / 2)) (h / 2) = M / (b * h ^ 2 / 6) ∧ (1.5 * (T / (10 * 20)) = 1.5 * (T / (20 * 10))) ∧ (20 * 10 ^ 2 / 6 : ℝ) = 10 * 20 ^ 2 / 6 / 2 ∧
    M * (10 / 2) / mo 2 (fun _ => 20) (-(10 / 2)) (10 / 2) = 2 * (M * (20 / 2) / mo 2 (fun _ => 10) (-(20 / 2)) (20 / 2)) := by
  refine ⟨by rw [show (1.5 : ℝ) = 3 / 2 by norm_num]; exact (prav_max hT hb hh).1, by rw [(prav_eq (T := 0) hb hh 0).2.1]; field_simp; ring, by norm_num, by norm_num, ?_⟩
  rw [(prav_eq (T := 0) (b := 20) (h := 10) (by norm_num) (by norm_num) 0).2.1, (prav_eq (T := 0) (b := 10) (h := 20) (by norm_num) (by norm_num) 0).2.1]; ring
example := zasuk_nosilca 12000 5 10 20 (by norm_num) (by norm_num) (by norm_num)
/-- Strižni tok q = τb = TS_y/I_y; pri stalni prečni sili prenese spoj na dolžini d silo q·d.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#strizni-tok
besedilo: »$$q = \tau\,b = \frac{T\,S_y}{I_y}.$$« -/
theorem strizni_tok (M t w : ℝ → ℝ) (T u v z d : ℝ) (hw : w z ≠ 0) (hM : ∀ x, M x = T * x) (k : Kos M t w u v z) : zur T w u v z * w z = T * mo 1 w z v / mo 2 w u v ∧
    (∫ x in (0 : ℝ)..d, t x * w z) = tok T w u v z * d := by
  refine ⟨by rw [zur, ← div_div, div_mul_cancel₀ _ hw], ?_⟩
  rw [← k 0 d, nor, nor, hM, hM, tok]; ring
example := strizni_tok (fun x => x) _ (fun _ => 1) 1 (-1) 1 0 5 one_ne_zero (fun x => (one_mul x).symm) kos_zgled
/-- Spojno sredstvo pri razmiku s prenaša silo qs; nosilnost F₁ zadošča natanko do s = F₁/q.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#razmik
besedilo: »Če spoj tvorijo vijaki ali žeblji z nosilnostjo $F_1$ na kos, mora biti razmik med njimi največ $s = F_1/q$.« -/
theorem razmik (q F : ℝ) (hq : 0 < q) : IsGreatest {s | q * s ≤ F} (F / q) := ⟨(mul_div_cancel₀ F hq.ne').le, fun s h => by rw [le_div_iff₀ hq]; linarith [show q * s ≤ F from h]⟩
example := razmik 30 3000 (by norm_num)

/-! ## Prerez I iz tretjega primera -/

/-- Širina I-prereza na višini ζ od osi: stojina 6 za |ζ| ≤ 90, pasova 120 do ±100. -/
noncomputable def iw (z : ℝ) : ℝ := if |z| ≤ 90 then 6 else 120
/-- pomozno -/
theorem iw_s {z : ℝ} (h : -90 ≤ z) (k : z ≤ 90) : iw z = 6 := ite_eq_left (abs_le.2 ⟨h, k⟩)
/-- pomozno -/
theorem iw_p {z : ℝ} (h : 90 < |z|) : iw z = 120 := ite_eq_right (not_le.2 h)
/-- pomozno -/
theorem iw_S : (∀ z ∈ Icc (-90 : ℝ) 90, mo 1 iw z 100 = 114000 + 3 * (8100 - z ^ 2)) ∧ (∀ z ∈ Icc (90 : ℝ) 100, mo 1 iw z 100 = 60 * (10000 - z ^ 2)) ∧ mo 2 iw (-100) 100 = 24596000 := by
  have a : ∀ z ∈ Ioo (90 : ℝ) 100, iw z = 120 := fun z hz => iw_p (by rw [abs_of_pos (by linarith [hz.1])]; exact hz.1)
  refine ⟨fun z hz => ?_, fun z hz => ?_, ?_⟩
  · rw [(mo_vsota hz.2 (by norm_num) (fun y hy => iw_s (by linarith [hy.1, hz.1]) hy.2.le) a).2]; norm_num; ring
  · rw [(mo_odsek hz.2 fun y hy => a y ⟨by linarith [hy.1, hz.1], hy.2⟩).2]; norm_num; ring
  · have p := mo_odsek (n := 2) (w := iw) (c := 120) (a := -100) (b := -90) (by norm_num) (fun z hz => iw_p (by rw [abs_of_neg (by linarith [hz.2])]; linarith [hz.2]))
    have q := mo_vsota (n := 2) (w := iw) (a := -90) (b := 90) (e := 100) (by norm_num) (by norm_num) (fun y hy => iw_s hy.1.le hy.2.le) a
    have := intervalIntegral.integral_add_adjacent_intervals p.1 q.1
    rw [mo, ← this, ← mo, ← mo, p.2, q.2]; norm_num
/-- pomozno -/
theorem iw_t {z : ℝ} (h : z ∈ Icc (-90 : ℝ) 90) (T : ℝ) : zur T iw (-100) 100 z = T * (114000 + 3 * (8100 - z ^ 2)) / (24596000 * 6) := by rw [zur, iw_S.1 z h, iw_S.2.2, iw_s h.1 h.2]
/-- Pri enakem S_y je napetost v stojini (širina 6) dvajsetkrat večja kot v pasu (širina 120).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#dvajsetkrat
besedilo: »V pasu je širina celotnega pasu (na primer $120\,\mathrm{mm}$), v stojini le debelina stojine ($6\,\mathrm{mm}$). Pri skoraj enakem $S_y$ je napetost v stojini zato okoli $20$-krat večja.« -/
theorem dvajsetkrat (T S I : ℝ) : T * S / (I * 6) = 20 * (T * S / (I * 120)) ∧ zur T iw (-100) 100 90 = 20 * (T * mo 1 iw 90 100 / (mo 2 iw (-100) 100 * 120)) := by
  have a : ∀ S I : ℝ, T * S / (I * 6) = 20 * (T * S / (I * 120)) := fun S I => by rcases eq_or_ne I 0 with rfl | h
                                                                                  · simp
                                                                                  · field_simp; ring
  exact ⟨a S I, by rw [zur, iw_s (by norm_num) le_rfl]; exact a _ _⟩

/-! ## Primera 1 in 2 -/

/-- Potek po pravokotniku s ploščino: 3/2 T/A krat (1 − (2z/h)²).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-formula
besedilo: »$\tau(z) = \dfrac{3T}{2bh}\left(1 - \dfrac{4z^2}{h^2}\right)$, $\tau_{max} = \dfrac{3}{2}\,\dfrac{T}{A}$« -/
theorem p1_formula (T b h z : ℝ) (hb : 0 < b) (hh : 0 < h) : prav T b h z = 3 * T / (2 * b * h) * (1 - 4 * z ^ 2 / h ^ 2) ∧ prav T b h z = prav T b h 0 * (1 - 4 * z ^ 2 / h ^ 2) ∧ prav T b h 0 = 3 / 2 * (T / mo 0 (fun _ => b) (-(h / 2)) (h / 2)) := by
  have a : mo 0 (fun _ => b) (-(h / 2)) (h / 2) = b * h := by rw [mo_konst]; norm_num
  refine ⟨(prav_eq hb hh z).2.2, ?_, ?_⟩ <;> simp only [(prav_eq hb hh _).2.2, a] <;> field_simp <;> ring
example := p1_formula 12000 100 200 50 (by norm_num) (by norm_num)
/-- 1. Ploščina.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-ploscina
besedilo: »Ploščina: $A = 100 \cdot 200\,\mathrm{mm^2} = 20\,000\,\mathrm{mm^2}$.« -/
theorem p1_ploscina : mo 0 (fun _ => 100) (-(200 / 2)) (200 / 2) = 100 * 200 ∧ (100 * 200 : ℝ) = 20000 := by rw [mo_konst]; norm_num
/-- 2. Povprečna strižna napetost T/A.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-povprecje
besedilo: »Povprečje: $T/A = 12\,000/20\,000\,\mathrm{MPa} = 0{,}60\,\mathrm{MPa}$.« -/
theorem p1_povprecje : 12000 / mo 0 (fun _ => 100) (-(200 / 2)) (200 / 2) = 12000 / 20000 ∧ (12000 / 20000 : ℝ) = 0.60 := by rw [p1_ploscina.1]; norm_num
/-- pomozno -/
theorem p1v (z : ℝ) : prav 12000 100 200 z = 0.9 * (1 - z ^ 2 / 10000) := by rw [(prav_eq (by norm_num) (by norm_num) z).2.2]; norm_num; ring
/-- 3. Največja napetost.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-najvecja
besedilo: »Največja (na nevtralni osi): $\tau_{max} = 1{,}5 \cdot 0{,}60\,\mathrm{MPa} = 0{,}90\,\mathrm{MPa}$.« -/
theorem p1_najvecja : IsGreatest (prav 12000 100 200 '' Icc (-(200 / 2)) (200 / 2)) (1.5 * 0.60) ∧ prav 12000 100 200 0 = 1.5 * 0.60 ∧ (1.5 * 0.60 : ℝ) = 0.90 := by
  have h := prav_max (T := 12000) (b := 100) (h := 200) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢; exact h
/-- 4. Napetost na z = h/4 = 50.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-cetrtina
besedilo: »Na $z = h/4$: $1 - 4 \cdot (1/4)^2 = 0{,}75$, zato $\tau = 0{,}75 \cdot 0{,}90\,\mathrm{MPa} = 0{,}675\,\mathrm{MPa}$.« -/
theorem p1_cetrtina : (1 - 4 * (1 / 4) ^ 2 : ℝ) = 0.75 ∧ prav 12000 100 200 (200 / 4) = 0.75 * 0.90 ∧ (0.75 * 0.90 : ℝ) = 0.675 := by rw [p1v]; norm_num
/-- 5. Odgovor; napetost na nevtralni osi je največja v prerezu.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p1-odgovor
besedilo: »povprečje je $0{,}60\,\mathrm{MPa}$, največja napetost $0{,}90\,\mathrm{MPa}$ na nevtralni osi, na četrtini višine $0{,}675\,\mathrm{MPa}$, na robu nič« -/
theorem p1_odgovor : 12000 / mo 0 (fun _ => 100) (-(200 / 2)) (200 / 2) = 0.60 ∧ prav 12000 100 200 0 = 0.90 ∧ prav 12000 100 200 (200 / 4) = 0.675 ∧ prav 12000 100 200 (200 / 2) = 0 ∧
    IsGreatest (prav 12000 100 200 '' Icc (-(200 / 2)) (200 / 2)) 0.90 := by
  refine ⟨?_, ?_, ?_, ?_, p1_najvecja.2.2 ▸ p1_najvecja.1⟩
  · rw [p1_ploscina.1]; norm_num
  all_goals rw [p1v]; norm_num
/-- Tok in razmik skupaj: pri stalnem toku q = TS_y/I_y > 0 sredstvo z nosilnostjo F₁ zadošča do razmika F₁/q.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p2-formula
besedilo: »$q = \dfrac{T\,S_y}{I_y}$, $s = \dfrac{F_1}{q}$« -/
theorem p2_formula (T F u v z : ℝ) (w : ℝ → ℝ) (hq : 0 < tok T w u v z) : tok T w u v z = T * mo 1 w z v / mo 2 w u v ∧ IsGreatest {s | tok T w u v z * s ≤ F} (F / tok T w u v z) := ⟨rfl, razmik _ F hq⟩
/-- pomozno -/
theorem p2 : mo 1 (fun _ => 100) 0 100 = 500000 ∧ mo 2 (fun _ => 100) (-100) 100 = 200000000 / 3 ∧ tok 4000 (fun _ => 100) (-100) 100 0 = 30 := by rw [tok, mo_konst, mo_konst]; norm_num
example := p2_formula 4000 3000 (-100) 100 0 (fun _ => 100) (by rw [p2.2.2]; norm_num)
/-- 2. Statični moment zgornjega ploha.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p2-staticni
besedilo: »Statični moment zgornjega ploha glede na nevtralno os: $S_y = 100 \cdot 100 \cdot 50\,\mathrm{mm^3} = 5{,}0 \cdot 10^5\,\mathrm{mm^3}$.« -/
theorem p2_staticni : mo 1 (fun _ => 100) 0 100 = 100 * 100 * 50 ∧ (100 * 100 * 50 : ℝ) = 5.0 * 10 ^ 5 := by rw [p2.1]; norm_num
/-- 3. Vztrajnostni moment celote.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p2-vztrajnostni
besedilo: »Vztrajnostni moment celote: $I_y = 100 \cdot 200^3/12\,\mathrm{mm^4} \approx 6{,}67 \cdot 10^7\,\mathrm{mm^4}$.« -/
theorem p2_vztrajnostni : mo 2 (fun _ => 100) (-100) 100 = 100 * 200 ^ 3 / 12 ∧ |mo 2 (fun _ => 100) (-100) 100 - 6.67 * 10 ^ 7| < 0.005 * 10 ^ 7 := by rw [p2.2.1]; norm_num [abs_lt]
/-- 4. Strižni tok v stiku.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p2-tok
besedilo: »Strižni tok: $q = 4000 \cdot 5{,}0 \cdot 10^5/(6{,}667 \cdot 10^7)\,\mathrm{N/mm} \approx 30\,\mathrm{N/mm}$.« -/
theorem p2_tok : tok 4000 (fun _ => 100) (-100) 100 0 = 30 ∧ |4000 * (5.0 * 10 ^ 5) / (6.667 * 10 ^ 7) - (30 : ℝ)| < 0.05 := by rw [p2.2.2]; norm_num [abs_lt]
/-- 5. Največji razmik.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p2-razmik
besedilo: »Razmik: $s = 3000/30\,\mathrm{mm} = 100\,\mathrm{mm}$.« -/
theorem p2_razmik : IsGreatest {s | tok 4000 (fun _ => 100) (-100) 100 0 * s ≤ 3000} (3000 / 30) ∧ (3000 / 30 : ℝ) = 100 := by rw [p2.2.2]; exact ⟨razmik 30 3000 (by norm_num), by norm_num⟩

/-! ## Primer 3 -/

/-- Napetost, tok v stiku in napetost v dveh zvarih debeline a: zvara prevzameta tok q natanko pri τ_z = q/(2a).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-formula
besedilo: »$\tau = \dfrac{T\,S_y}{I_y\,t_s}$, $q = \dfrac{T\,S_p}{I_y}$, $\tau_z = \dfrac{q}{2a}$« -/
theorem p3_formula (T u v z a t : ℝ) (w : ℝ → ℝ) (ha : 0 < a) : zur T w u v z = T * mo 1 w z v / (mo 2 w u v * w z) ∧ tok T w u v z = T * mo 1 w z v / mo 2 w u v ∧ (t * a + t * a = tok T w u v z ↔ t = tok T w u v z / (2 * a)) :=
  ⟨rfl, rfl, by rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith⟩
example := p3_formula 30000 (-100) 100 90 3 23.2 iw (by norm_num)
/-- 1. Vztrajnostni moment.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-vztrajnostni
besedilo: »a) Od polnega pravokotnika odštejemo praznini ob stojini: $I_y = (120 \cdot 200^3 - 114 \cdot 180^3)/12\,\mathrm{mm^4} \approx 2{,}46 \cdot 10^7\,\mathrm{mm^4}$.« -/
theorem p3_vztrajnostni : mo 2 iw (-100) 100 = (120 * 200 ^ 3 - 114 * 180 ^ 3) / 12 ∧ |mo 2 iw (-100) 100 - 2.46 * 10 ^ 7| < 0.005 * 10 ^ 7 := by rw [iw_S.2.2]; norm_num [abs_lt]
/-- 2. Statični moment pasu in njegovo težišče.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-pas
besedilo: »b) Statični moment pasu: $S_p = 120 \cdot 10 \cdot 95\,\mathrm{mm^3} = 1{,}14 \cdot 10^5\,\mathrm{mm^3}$ (težišče pasu je $95\,\mathrm{mm}$ od osi).« -/
theorem p3_pas : mo 1 iw 90 100 = 120 * 10 * 95 ∧ (120 * 10 * 95 : ℝ) = 1.14 * 10 ^ 5 ∧ mo 1 iw 90 100 / mo 0 iw 90 100 = 95 := by
  have : mo 0 iw 90 100 = 1200 := by rw [(mo_odsek (by norm_num) fun z hz => iw_p (by rw [abs_of_pos (by linarith [hz.1])]; exact hz.1)).2]; norm_num
  rw [iw_S.2.1 90 (by norm_num), this]; norm_num
/-- 3. Tik pod pasom.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-pod-pasom
besedilo: »Tik pod pasom (širina reza je $t_s$): $\tau = 30\,000 \cdot 1{,}14 \cdot 10^5/(2{,}4596 \cdot 10^7 \cdot 6)\,\mathrm{MPa} \approx 23{,}2\,\mathrm{MPa}$.« -/
theorem p3_pod_pasom : zur 30000 iw (-100) 100 90 = 30000 * (1.14 * 10 ^ 5) / (2.4596 * 10 ^ 7 * 6) ∧ |zur 30000 iw (-100) 100 90 - 23.2| < 0.05 := by rw [iw_t (by norm_num)]; norm_num [abs_lt]
/-- Največja napetost v celem I-prerezu je na nevtralni osi.
pomozno -/
theorem iw_max (T : ℝ) (hT : 0 ≤ T) : IsGreatest (zur T iw (-100) 100 '' Icc (-100) 100) (zur T iw (-100) 100 0) := by
  refine ⟨⟨0, by norm_num, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  rw [iw_t (z := 0) (by norm_num)]
  rcases le_or_gt |z| 90 with h | h
  · rw [iw_t (abs_le.1 h)]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg z]) hT) (by norm_num)
  · have k : mo 1 iw z 100 ≤ 114000 := by
      rcases le_or_gt 0 z with p | p
      · rw [abs_of_nonneg p] at h; rw [iw_S.2.1 z ⟨h.le, hz.2⟩]; nlinarith
      · rw [abs_of_neg p] at h
        have a := mo_odsek (n := 1) (w := iw) (c := 120) (a := z) (b := -90) (by linarith) (fun y hy => iw_p (by rw [abs_of_neg (by linarith [hy.2])]; linarith [hy.2]))
        have b := mo_vsota (n := 1) (w := iw) (a := -90) (b := 90) (e := 100) (by norm_num) (by norm_num) (fun y hy => iw_s hy.1.le hy.2.le) (fun y (hy : y ∈ Ioo (90 : ℝ) 100) => iw_p (by rw [abs_of_pos (by linarith [hy.1])]; exact hy.1))
        have := intervalIntegral.integral_add_adjacent_intervals a.1 b.1
        rw [mo, ← this, ← mo, ← mo, a.2, b.2]; norm_num; nlinarith
    rw [zur, iw_p h, iw_S.2.2, div_le_div_iff₀ (by norm_num) (by norm_num)]
    nlinarith [mul_le_mul_of_nonneg_left k hT]
/-- 4. Na nevtralni osi; to je največja napetost v prerezu.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-na-osi
besedilo: »Na nevtralni osi dodamo še zgornjo polovico stojine: $S_{max} = 1{,}14 \cdot 10^5 + 6 \cdot 90 \cdot 45 = 1{,}383 \cdot 10^5\,\mathrm{mm^3}$, zato $\tau_{max} \approx 28{,}1\,\mathrm{MPa}$.« -/
theorem p3_na_osi : mo 1 iw 0 100 = 1.14 * 10 ^ 5 + 6 * 90 * 45 ∧ mo 1 iw 0 100 = 1.383 * 10 ^ 5 ∧ IsGreatest (zur 30000 iw (-100) 100 '' Icc (-100) 100) (zur 30000 iw (-100) 100 0) ∧ |zur 30000 iw (-100) 100 0 - 28.1| < 0.05 := by
  rw [iw_S.1 0 (by norm_num)]
  exact ⟨by norm_num, by norm_num, iw_max _ (by norm_num), by rw [iw_t (by norm_num)]; norm_num [abs_lt]⟩
/-- 5. Potek po stojini je kvadraten, pri 30 kN od 23,2 (stik s pasom) do 28,1 (nevtralna os); delež stojine.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-delez
besedilo: »Po stojini se napetost spreminja parabolično od $23{,}2$ do $28{,}1\,\mathrm{MPa}$. Integral $\int \tau\,t_s\,\mathrm{d}z$ po stojini da okoli $0{,}953\,T$: stojina nosi $95\,\%$ prečne sile« -/
theorem p3_delez (T : ℝ) (hT : 0 < T) : (∀ z ∈ Icc (-90 : ℝ) 90, zur T iw (-100) 100 z = zur T iw (-100) 100 0 - 3 * T / (24596000 * 6) * z ^ 2) ∧ |(∫ z in (-90 : ℝ)..90, zur T iw (-100) 100 z * 6) / T - 0.953| < 0.0005 ∧
    |(∫ z in (-90 : ℝ)..90, zur T iw (-100) 100 z * 6) / T - 0.95| < 0.005 ∧
    |zur 30000 iw (-100) 100 90 - 23.2| < 0.05 ∧ |zur 30000 iw (-100) 100 0 - 28.1| < 0.05 := by
  have e : (∫ z in (-90 : ℝ)..90, zur T iw (-100) 100 z * 6) / T = 23436000 / 24596000 := by
    rw [show (∫ z in (-90 : ℝ)..90, zur T iw (-100) 100 z * 6) = ∫ z in (-90 : ℝ)..90, (T * 138300 / 24596000 - T * 3 / 24596000 * z ^ 2) from
      intervalIntegral.integral_congr fun z hz => by rw [uIcc_of_le (by norm_num)] at hz; simp only [iw_t hz]; ring,
      intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun z : ℝ => T * 3 / 24596000 * z ^ 2).intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_pow, intervalIntegral.integral_const, smul_eq_mul]
    field_simp; norm_num
  refine ⟨fun z hz => by rw [iw_t hz, iw_t (by norm_num)]; ring, ?_, ?_, p3_pod_pasom.2, p3_na_osi.2.2.2⟩ <;> rw [e] <;> norm_num [abs_lt]
example := (p3_delez 30000 (by norm_num)).1 90 (by norm_num)
/-- 6. Približek je okrog 1 % pod največjo napetostjo.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-priblizek
besedilo: »Približek: $T/(h_s t_s) = 30\,000/(180 \cdot 6)\,\mathrm{MPa} \approx 27{,}8\,\mathrm{MPa}$, le $1\,\%$ pod točnim $\tau_{max}$.« -/
theorem p3_priblizek : |30000 / (180 * 6) - (27.8 : ℝ)| < 0.05 ∧ 30000 / (180 * 6) < zur 30000 iw (-100) 100 0 ∧ |1 - 30000 / (180 * 6) / zur 30000 iw (-100) 100 0 - 0.01| < 0.005 := by
  rw [iw_t (by norm_num)]; norm_num [abs_lt]
/-- 7. Strižni tok v stiku.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-tok
besedilo: »d) Strižni tok v stiku pas–stojina: $q = 30\,000 \cdot 1{,}14 \cdot 10^5/(2{,}4596 \cdot 10^7)\,\mathrm{N/mm} \approx 139\,\mathrm{N/mm}$.« -/
theorem p3_tok : tok 30000 iw (-100) 100 90 = 30000 * (1.14 * 10 ^ 5) / (2.4596 * 10 ^ 7) ∧ |tok 30000 iw (-100) 100 90 - 139| < 0.5 := by rw [tok, iw_S.1 90 (by norm_num), iw_S.2.2]; norm_num [abs_lt]
/-- 8. Napetost v zvarih.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-zvara
besedilo: »Dva zvara s skupno debelino $2a = 6\,\mathrm{mm}$: $\tau_z = 139/6\,\mathrm{MPa} \approx 23{,}2\,\mathrm{MPa}$.« -/
theorem p3_zvara : |tok 30000 iw (-100) 100 90 / (2 * 3) - 23.2| < 0.05 ∧ |139 / 6 - (23.2 : ℝ)| < 0.05 ∧ (2 * 3 : ℝ) = 6 := by rw [p3_tok.1]; norm_num [abs_lt]
/-- 9. Odgovor.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p3-odgovor
besedilo: »$I_y \approx 2{,}46 \cdot 10^7\,\mathrm{mm^4}$; v stojini $23{,}2\,\mathrm{MPa}$ pod pasom in $28{,}1\,\mathrm{MPa}$ na osi; stojina nosi $95\,\%$ sile; zvara prenašata $139\,\mathrm{N/mm}$ z napetostjo okoli $23\,\mathrm{MPa}$« -/
theorem p3_odgovor : |mo 2 iw (-100) 100 - 2.46 * 10 ^ 7| < 0.005 * 10 ^ 7 ∧ |zur 30000 iw (-100) 100 90 - 23.2| < 0.05 ∧ |zur 30000 iw (-100) 100 0 - 28.1| < 0.05 ∧
    |(∫ z in (-90 : ℝ)..90, zur 30000 iw (-100) 100 z * 6) / 30000 - 0.95| < 0.005 ∧ |tok 30000 iw (-100) 100 90 - 139| < 0.5 ∧ |tok 30000 iw (-100) 100 90 / (2 * 3) - 23| < 0.5 :=
  ⟨p3_vztrajnostni.2, p3_pod_pasom.2, p3_na_osi.2.2.2, (p3_delez 30000 (by norm_num)).2.2.1, p3_tok.2, by rw [p3_tok.1]; norm_num [abs_lt]⟩

/-! ## Primer 4 -/

/-- Krog s premerom d.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p4-formula
besedilo: »$A = \dfrac{\pi d^2}{4}$, $\tau_{max} = \dfrac{4}{3}\,\dfrac{T}{A}$« -/
theorem p4_formula (T d : ℝ) (hT : 0 ≤ T) (hd : 0 < d) : mo 0 (kr (d / 2)) (-(d / 2)) (d / 2) = π * d ^ 2 / 4 ∧ IsGreatest (zur T (kr (d / 2)) (-(d / 2)) (d / 2) '' Ioo (-(d / 2)) (d / 2)) (4 / 3 * (T / (π * d ^ 2 / 4))) := by
  have e : π * (d / 2) ^ 2 = π * d ^ 2 / 4 := by ring
  rw [← e]; exact ⟨kr_A (by positivity), (kr_max hT (by positivity)).1⟩
example := p4_formula 600 6 (by norm_num) (by norm_num)
/-- 1. Ploščina zatiča.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p4-ploscina
besedilo: »Ploščina: $A = \pi \cdot 6{,}0^2/4\,\mathrm{mm^2} \approx 28{,}3\,\mathrm{mm^2}$.« -/
theorem p4_ploscina : mo 0 (kr 3) (-3) 3 = π * 6.0 ^ 2 / 4 ∧ |mo 0 (kr 3) (-3) 3 - 28.3| < 0.05 := by
  have ⟨a, b⟩ := pi6
  rw [kr_A (by norm_num), abs_lt]; exact ⟨by norm_num; ring, by linarith, by linarith⟩
/-- 2. Povprečna napetost.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p4-povprecje
besedilo: »Povprečje: $T/A = 600/28{,}27\,\mathrm{MPa} \approx 21{,}2\,\mathrm{MPa}$.« -/
theorem p4_povprecje : |600 / mo 0 (kr 3) (-3) 3 - 21.2| < 0.05 ∧ |600 / 28.27 - (21.2 : ℝ)| < 0.05 := by
  have ⟨a, b⟩ := pi6
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [kr_A (by norm_num), abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> linarith
/-- 3. Največja napetost; za tretjino nad povprečjem, pri pravokotniku za polovico.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#p4-najvecja
besedilo: »$\tau_{max} = \frac{4}{3} \cdot 21{,}2\,\mathrm{MPa} \approx 28{,}3\,\mathrm{MPa}$, za tretjino več od povprečja (pri pravokotniku je razlika polovica)« -/
theorem p4_najvecja (m : ℝ) (h : IsGreatest (zur 600 (kr 3) (-3) 3 '' Ioo (-3) 3) m) : |m - 28.3| < 0.05 ∧ |4 / 3 * 21.2 - (28.3 : ℝ)| < 0.05 ∧ m = (1 + 1 / 3) * (600 / mo 0 (kr 3) (-3) 3) ∧
    prav 600 5 6 0 = (1 + 1 / 2) * (600 / (5 * 6)) := by
  have ⟨a, b⟩ := pi6
  have e := h.unique (kr_max (T := 600) (r := 3) (by norm_num) (by norm_num)).1
  refine ⟨?_, by norm_num [abs_lt], by rw [e, kr_A (by norm_num)]; ring, by rw [(prav_max (by norm_num) (by norm_num) (by norm_num)).2]; ring⟩
  rw [e, mul_div_assoc', abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> linarith
example := p4_najvecja _ (kr_max (T := 600) (r := 3) (by norm_num) (by norm_num)).1

/-! ## Pogoste napake in povzetek -/

/-- T/A je povprečje (rezultanta τ, deljena s ploščino); na robu je 0, na osi 1,5-krat povprečje.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#napaka-povprecje
besedilo: »To je le povprečje. Na robu je strig nič (konjugirane napetosti), na nevtralni osi je za pravokotnik $1{,}5$-krat večji.« -/
theorem napaka_povprecje (T b h : ℝ) (hb : 0 < b) (hh : 0 < h) : (∫ z in (-(h / 2))..h / 2, prav T b h z * b) / (b * h) = T / (b * h) ∧ prav T b h (h / 2) = 0 ∧ prav T b h (-(h / 2)) = 0 ∧ prav T b h 0 = 1.5 * (T / (b * h)) := by
  have e : (∫ z in (-(h / 2))..h / 2, prav T b h z * b) = T := by
    rw [show (fun z => prav T b h z * b) = fun z => 3 * T / (2 * h) - 6 * T / h ^ 3 * z ^ 2 by funext z; rw [(prav_eq hb hh z).2.2]; field_simp; ring,
      intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun z : ℝ => 6 * T / h ^ 3 * z ^ 2).intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_pow, intervalIntegral.integral_const, smul_eq_mul]
    field_simp; ring
  refine ⟨by rw [e], ?_, ?_, ?_⟩ <;> rw [(prav_eq hb hh _).2.2] <;> field_simp <;> ring
example := napaka_povprecje 12000 100 200 (by norm_num) (by norm_num)
/-- Prosti rob: iz enakosti konjugiranih napetosti in τ_zx = 0; formula Žuravskega da tam prav tako 0, ker nad robom ni prereza.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#povzetek-rob
besedilo: »na prostem robu so nič ($\tau_{xz} = \tau_{zx}$).« -/
theorem povzetek_rob (x z dx dy dz T u v : ℝ) (w : ℝ → ℝ) (h1 : 0 < dx) (h2 : 0 < dy) (h3 : 0 < dz) (h : x * (dy * dz) * dx = z * (dx * dy) * dz) : x = z ∧ (z = 0 → x = 0) ∧ zur T w u v v = 0 := by
  have e : x = z := mul_right_cancel₀ (show dx * dy * dz ≠ 0 by positivity) (by linarith)
  exact ⟨e, fun hz => by rw [e, hz], by rw [zur, mo, intervalIntegral.integral_same]; simp⟩
example := (povzetek_rob 0 0 1 2 3 5 (-1) 1 (fun _ => 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1 rfl
/-- Formula Žuravskega in enoličnost: ravnotežje kosa določi strižno napetost v vsakem prerezu.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#povzetek-formula
besedilo: »$\tau = T S_y/(I_y b)$« -/
theorem povzetek_formula (M T t t' w : ℝ → ℝ) (u v z : ℝ) (ht : Continuous t) (ht' : Continuous t') (hM : ∀ x, HasDerivAt M (T x) x) (hw : w z ≠ 0) (k : Kos M t w u v z) (k' : Kos M t' w u v z) :
    (∀ x, t x = T x * mo 1 w z v / (mo 2 w u v * w z)) ∧ t = t' :=
  ⟨fun x => zuravski ht (hM x) hw k, funext fun x => by rw [zuravski ht (hM x) hw k, zuravski ht' (hM x) hw k']⟩
example := povzetek_formula (fun x => x) (fun _ => 1) _ _ (fun _ => 1) (-1) 1 0 continuous_const continuous_const hasDerivAt_id' one_ne_zero kos_zgled kos_zgled
/-- Pravokotnik je parabola z vrhom 1,5 T/A, krog 4/3 T/A, tanka cev 2 T/A (limita, ko gre r proti R).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#povzetek-oblike
besedilo: »Pravokotnik: parabola, $\tau_{max} = 1{,}5\,T/A$; poln krog $\tfrac{4}{3}T/A$; tanka cev $2T/A$.« -/
theorem povzetek_oblike (T b h r R : ℝ) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) (hr : 0 < r) (hR : 0 < R) : (∀ z, prav T b h z = 1.5 * (T / (b * h)) - 6 * T / (b * h ^ 3) * z ^ 2) ∧ IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (1.5 * (T / (b * h))) ∧
    IsGreatest (zur T (kr r) (-r) r '' Ioo (-r) r) (4 / 3 * (T / mo 0 (kr r) (-r) r)) ∧
    Filter.Tendsto (fun s => zur T (cev R s) (-R) R 0 * mo 0 (cev R s) (-R) R) (nhdsWithin R (Iio R)) (nhds (2 * T)) := by
  refine ⟨fun z => by rw [(prav_eq hb hh z).2.2]; field_simp; ring, by rw [show (1.5 : ℝ) = 3 / 2 by norm_num]; exact (prav_max hT hb hh).1, by rw [kr_A hr]; exact (kr_max hT hr).1, ?_⟩
  refine ((cev_lim hR).mul_const T).congr' ?_
  filter_upwards [Ioo_mem_nhdsLT hR] with s hs
  have c := cev_max (T := T) hT hs.1 hs.2
  have d : 0 < R ^ 2 - s ^ 2 := by nlinarith [hs.1, hs.2]
  have := pi_pos
  rw [c.2.2, c.2.1]; field_simp
example := povzetek_oblike 600 10 20 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Strižni tok in razmik.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#povzetek-tok
besedilo: »Strižni tok $q = T S_y/I_y$ (N/m); razmik spojnih sredstev $s = F_1/q$.« -/
theorem povzetek_tok (T F u v z : ℝ) (w : ℝ → ℝ) (hw : w z ≠ 0) (hq : 0 < tok T w u v z) : zur T w u v z * w z = T * mo 1 w z v / mo 2 w u v ∧ IsGreatest {s | tok T w u v z * s ≤ F} (F / tok T w u v z) :=
  ⟨by rw [zur, ← div_div, div_mul_cancel₀ _ hw], razmik _ F hq⟩
example := povzetek_tok 4000 3000 (-100) 100 0 (fun _ => 100) (by norm_num) (by rw [p2.2.2]; norm_num)
/-- pomozno -/
theorem rezult {T b h : ℝ} (hb : 0 < b) (hh : 0 < h) : (∫ z in (-(h / 2))..h / 2, prav T b h z * b) = T := by
  have := (napaka_povprecje T b h hb hh).1
  have p : b * h ≠ 0 := by positivity
  exact (div_left_inj₀ p).1 this
/-- Dokazani del izpitnega vprašanja: največja vrednost in rezultanta.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#izpit-pravokotnik
besedilo: »je $\tau_{max} = 1{,}5\,T/A$ in da je rezultanta enaka $T$« -/
theorem izpit_pravokotnik (T b h : ℝ) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) : IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) (1.5 * (T / (b * h))) ∧ (∫ z in (-(h / 2))..h / 2, prav T b h z * b) = T :=
  ⟨(povzetek_oblike T b h 1 1 hT hb hh one_pos one_pos).2.1, rezult hb hh⟩
example := izpit_pravokotnik 12000 100 200 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: prerez T -/

/-- Širina T-prereza z nevtralno osjo na globini c pod vrhom: pas 200 × 40, pod njim stojina 60 × 200. -/
noncomputable def tw (c z : ℝ) : ℝ := if z ≤ c - 40 then 60 else 200
/-- pomozno -/
theorem tw_mo (c : ℝ) (n : ℕ) (a : ℝ) (h : a ≤ c - 40) : mo n (tw c) a c = 60 * ((c - 40) ^ (n + 1) - a ^ (n + 1)) / (n + 1) + 200 * (c ^ (n + 1) - (c - 40) ^ (n + 1)) / (n + 1) :=
  (mo_vsota h (by linarith) (fun _ hz => ite_eq_left hz.2.le) (fun _ hz => ite_eq_right (not_le.2 hz.1))).2
/-- pomozno -/
theorem tw_p {z : ℝ} (h : z ∈ Icc (52 : ℝ) 92) : mo 1 (tw 92) z 92 = 100 * (8464 - z ^ 2) := by
  rw [(mo_odsek (w := tw 92) (c := 200) h.2 fun y hy => ite_eq_right (not_le.2 (by linarith [hy.1, h.1]))).2]; norm_num; ring
/-- pomozno -/
theorem tw_v : (∀ z ≤ 52, mo 1 (tw 92) z 92 = 576000 + 30 * (2704 - z ^ 2)) ∧ mo 2 (tw 92) (-148) 92 = 330560000 / 3 := by
  refine ⟨fun z hz => ?_, ?_⟩ <;> rw [tw_mo _ _ _ (by linarith)] <;> norm_num; ring
/-- pomozno -/
theorem tw_z (T : ℝ) {z : ℝ} (h : z ≤ 52) : zur T (tw 92) (-148) 92 z = T * (576000 + 30 * (2704 - z ^ 2)) / (330560000 / 3 * 60) := by
  rw [zur, tw_v.1 z h, tw_v.2, tw, ite_eq_left (by linarith)]
/-- 1. Ploščini in vsota.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-ploscini
besedilo: »a) Ploščini: pas $8000\,\mathrm{mm^2}$, stojina $12\,000\,\mathrm{mm^2}$, skupaj $20\,000\,\mathrm{mm^2}$.« -/
theorem n1_ploscini : mo 0 (tw 92) 52 92 = 8000 ∧ mo 0 (tw 92) (-148) 52 = 12000 ∧ mo 0 (tw 92) (-148) 92 = 20000 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [(mo_odsek (w := tw 92) (a := 52) (b := 92) (c := 200) (by norm_num) fun y hy => ite_eq_right (not_le.2 (by linarith [hy.1]))).2]; norm_num
  · rw [(mo_odsek (w := tw 92) (a := -148) (b := 52) (c := 60) (by norm_num) fun y hy => ite_eq_left (by linarith [hy.2])).2]; norm_num
  · rw [tw_mo _ _ _ (by norm_num)]; norm_num
/-- 2. Os skozi težišče (statični moment celote nič) je natanko 92 pod vrhom.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-tezisce
besedilo: »Težišče od zgornjega roba: $z_T = (8000 \cdot 20 + 12\,000 \cdot 140)/20\,000\,\mathrm{mm} = 92\,\mathrm{mm}$.« -/
theorem n1_tezisce (c : ℝ) : ((8000 * 20 + 12000 * 140) / 20000 : ℝ) = 92 ∧ (mo 1 (tw c) (c - 240) c = 0 ↔ c = 92) := by
  refine ⟨by norm_num, ?_⟩
  rw [tw_mo _ _ _ (by linarith)]
  constructor
  · intro h; norm_num at h; linarith
  · rintro rfl; norm_num
/-- 3. Vztrajnostni moment, s Steinerjevimi členi in z integralom.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-steiner
besedilo: »Steinerjevo pravilo: $I_y = 200 \cdot 40^3/12 + 8000 \cdot 72^2 + 60 \cdot 200^3/12 + 12\,000 \cdot 48^2 \approx 1{,}102 \cdot 10^8\,\mathrm{mm^4}$.« -/
theorem n1_steiner : mo 2 (tw 92) (-148) 92 = 200 * 40 ^ 3 / 12 + 8000 * 72 ^ 2 + 60 * 200 ^ 3 / 12 + 12000 * 48 ^ 2 ∧ |mo 2 (tw 92) (-148) 92 - 1.102 * 10 ^ 8| < 0.0005 * 10 ^ 8 := by rw [tw_v.2]; norm_num [abs_lt]
/-- 4. Statični moment pasu nad stikom (stik je 40 pod vrhom, 52 nad osjo).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-pas
besedilo: »b) Lepilo je na stiku pasu in stojine, $40\,\mathrm{mm}$ od vrha. Statični moment pasu: $S_p = 8000 \cdot 72 = 576\,000\,\mathrm{mm^3}$.« -/
theorem n1_pas : (92 - 40 : ℝ) = 52 ∧ mo 1 (tw 92) 52 92 = 8000 * 72 ∧ (8000 * 72 : ℝ) = 576000 := by rw [tw_v.1 52 le_rfl]; norm_num
/-- 5. Napetost v lepilu.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-lepilo
besedilo: »Širina reza v lepilu je $60\,\mathrm{mm}$: $\tau_l = 15\,000 \cdot 576\,000/(1{,}102 \cdot 10^8 \cdot 60)\,\mathrm{MPa} \approx 1{,}31\,\mathrm{MPa}$.« -/
theorem n1_lepilo : tw 92 52 = 60 ∧ |zur 15000 (tw 92) (-148) 92 52 - 1.31| < 0.005 ∧ |15000 * 576000 / (1.102 * 10 ^ 8 * 60) - (1.31 : ℝ)| < 0.005 := by
  rw [tw_z _ le_rfl]; exact ⟨ite_eq_left (by norm_num), by norm_num [abs_lt], by norm_num [abs_lt]⟩
/-- 6. Statični moment nad osjo in preverba od spodaj.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-smax
besedilo: »Nevtralna os leži $52\,\mathrm{mm}$ pod stikom, v stojini. Statični moment nad njo: $S_{max} = 576\,000 + 60 \cdot 52^2/2 = 657\,120\,\mathrm{mm^3}$ (preverba od spodaj: $60 \cdot 148^2/2 = 657\,120\,\mathrm{mm^3}$).« -/
theorem n1_smax : (92 - 40 : ℝ) = 52 ∧ mo 1 (tw 92) 0 92 = 576000 + 60 * 52 ^ 2 / 2 ∧ mo 1 (tw 92) 0 92 = 657120 ∧ -mo 1 (tw 92) (-148) 0 = 60 * 148 ^ 2 / 2 ∧ (60 * 148 ^ 2 / 2 : ℝ) = 657120 := by
  rw [tw_v.1 0 (by norm_num), (mo_odsek (w := tw 92) (a := -148) (b := 0) (c := 60) (by norm_num) fun y hy => ite_eq_left (by linarith [hy.2])).2]; norm_num
/-- pomozno -/
theorem tw_max (T : ℝ) (hT : 0 ≤ T) : IsGreatest (zur T (tw 92) (-148) 92 '' Icc (-148) 92) (zur T (tw 92) (-148) 92 0) := by
  refine ⟨⟨0, by norm_num, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  rw [tw_z T (show (0 : ℝ) ≤ 52 by norm_num)]
  rcases le_or_gt z 52 with h | h
  · rw [tw_z T h]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg z]) hT) (by norm_num)
  · rw [zur, tw_p ⟨h.le, hz.2⟩, tw_v.2, tw, ite_eq_right (by linarith), div_le_div_iff₀ (by norm_num) (by norm_num)]
    have k : 100 * (8464 - z ^ 2) ≤ 576000 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left k hT]
/-- 7. Največja napetost v prerezu je na nevtralni osi.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-najvecja
besedilo: »$\tau_{max} = 15\,000 \cdot 657\,120/(1{,}102 \cdot 10^8 \cdot 60)\,\mathrm{MPa} \approx 1{,}49\,\mathrm{MPa}$.« -/
theorem n1_najvecja : IsGreatest (zur 15000 (tw 92) (-148) 92 '' Icc (-148) 92) (zur 15000 (tw 92) (-148) 92 0) ∧ |zur 15000 (tw 92) (-148) 92 0 - 1.49| < 0.005 ∧ |15000 * 657120 / (1.102 * 10 ^ 8 * 60) - (1.49 : ℝ)| < 0.005 :=
  ⟨tw_max _ (by norm_num), by rw [tw_z _ (by norm_num)]; norm_num [abs_lt], by norm_num [abs_lt]⟩
/-- 8. Lepilo pri 15 kN ne zdrži; napetost je sorazmerna s T, dopustna sila (N).
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-dopustna
besedilo: »c) $1{,}31\,\mathrm{MPa} > 1{,}0\,\mathrm{MPa}$: lepilo ne zdrži. Napetost je sorazmerna s $T$, zato $T_{dop} = 15\,\mathrm{kN} \cdot 1{,}0/1{,}307 \approx 11{,}5\,\mathrm{kN}$.« -/
theorem n1_dopustna (T : ℝ) : 1.0 < zur 15000 (tw 92) (-148) 92 52 ∧ zur T (tw 92) (-148) 92 52 = T / 15000 * zur 15000 (tw 92) (-148) 92 52 ∧
    ∃ D, (zur T (tw 92) (-148) 92 52 ≤ 1.0 ↔ T ≤ D) ∧ D = 15000 * 1.0 / zur 15000 (tw 92) (-148) 92 52 ∧ |D - 11500| < 50 ∧ |15 * 1.0 / 1.307 - (11.5 : ℝ)| < 0.05 := by
  rw [tw_z _ le_rfl, tw_z _ le_rfl]
  refine ⟨by norm_num, by ring, _, ?_, rfl, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  norm_num; constructor <;> intro h <;> linarith
/-- 9. Odgovor; povprečje po stojini 1,25 je manjše od največje napetosti.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n1-odgovor
besedilo: »Odgovor: nevtralna os je $92\,\mathrm{mm}$ pod vrhom, $I_y \approx 1{,}10 \cdot 10^8\,\mathrm{mm^4}$; v lepilu je $1{,}31\,\mathrm{MPa}$, največja napetost $1{,}49\,\mathrm{MPa}$ v stojini na nevtralni osi; lepilo ne zdrži, dopustna sila je okoli $11{,}5\,\mathrm{kN}$ (ali širši stik). Opazi, da povprečje $T/A_s$ po stojini ($15\,000/12\,000 = 1{,}25\,\mathrm{MPa}$) nevarnost podceni.« -/
theorem n1_odgovor : mo 1 (tw 92) (92 - 240) 92 = 0 ∧ |mo 2 (tw 92) (-148) 92 - 1.10 * 10 ^ 8| < 0.005 * 10 ^ 8 ∧ |zur 15000 (tw 92) (-148) 92 52 - 1.31| < 0.005 ∧ |zur 15000 (tw 92) (-148) 92 0 - 1.49| < 0.005 ∧
    ¬ zur 15000 (tw 92) (-148) 92 52 ≤ 1.0 ∧ (∃ D, (∀ T, zur T (tw 92) (-148) 92 52 ≤ 1.0 ↔ T ≤ D) ∧ |D - 11500| < 50) ∧ 15000 / mo 0 (tw 92) (-148) 52 = 1.25 ∧ 1.25 < zur 15000 (tw 92) (-148) 92 52 ∧
    IsGreatest (zur 15000 (tw 92) (-148) 92 '' Icc (-148) 92) (zur 15000 (tw 92) (-148) 92 0) := by
  refine ⟨(n1_tezisce 92).2.2 rfl, by rw [tw_v.2]; norm_num [abs_lt], n1_lepilo.2.1, n1_najvecja.2.1, not_le.2 (n1_dopustna 0).1, ⟨15000 * 1.0 / zur 15000 (tw 92) (-148) 92 52, fun T => ?_, ?_⟩, ?_, ?_, n1_najvecja.1⟩
  · obtain ⟨-, -, D, h, rfl, -⟩ := n1_dopustna T; exact h
  · obtain ⟨-, -, D, -, rfl, h, -⟩ := n1_dopustna 0; exact h
  · rw [n1_ploscini.2.1]; norm_num
  · rw [tw_z _ le_rfl]; norm_num

/-! ## Naloga 2 -/

/-- 3. Rezultanti na levi in desni ploskvi.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-rezultanta
besedilo: »Rezultanta normalnih napetosti na $A_o$: $N_o = \frac{M}{I_y}\int_{A_o}\zeta\,\mathrm{d}A = \frac{M S_y}{I_y}$; na drugi ploskvi $\frac{(M + \mathrm{d}M)S_y}{I_y}$.« -/
theorem n2_rezultanta (M D : ℝ) (w : ℝ → ℝ) (u v z : ℝ) : Nor M w u v z = M / mo 2 w u v * (∫ s in z..v, s * w s) ∧ Nor M w u v z = M * mo 1 w z v / mo 2 w u v ∧ Nor (M + D) w u v z = (M + D) * mo 1 w z v / mo 2 w u v := by
  refine ⟨?_, nor _ _ _ _ _, nor _ _ _ _ _⟩
  rw [nor, show (∫ s in z..v, s * w s) = mo 1 w z v by simp [mo]]; ring
/-- 4. Ravnotežje za končen odsek in iz njega formula Žuravskega.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-ravnotezje
besedilo: »Ravnotežje v smeri $x$: $\tau\,b\,\mathrm{d}x = \frac{\mathrm{d}M\,S_y}{I_y}$, z $\mathrm{d}M/\mathrm{d}x = T$ sledi $\tau = \frac{T S_y}{I_y b}$« -/
theorem n2_ravnotezje (M T t w : ℝ → ℝ) (u v z x d : ℝ) (ht : Continuous t) (hM : HasDerivAt M (T x) x) (hw : w z ≠ 0) (k : Kos M t w u v z) :
    (∫ y in x..x + d, t y * w z) = (M (x + d) - M x) * mo 1 w z v / mo 2 w u v ∧ t x * w z = T x * mo 1 w z v / mo 2 w u v ∧ t x = T x * mo 1 w z v / (mo 2 w u v * w z) := by
  have e := zuravski ht hM hw k
  refine ⟨by rw [← k, nor, nor]; ring, ?_, e⟩
  rw [e, zur, ← div_div, div_mul_cancel₀ _ hw]
example := n2_ravnotezje (fun x => x) (fun _ => 1) _ (fun _ => 1) (-1) 1 0 5 2 continuous_const (hasDerivAt_id' 5) one_ne_zero kos_zgled
/-- 5. Statični moment pravokotnika nad rezom kot ploščina krat težišče.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-staticni
besedilo: »Pravokotnik: $S_y(z) = b\left(\frac{h}{2} - z\right) \cdot \frac{1}{2}\left(\frac{h}{2} + z\right) = \frac{b}{2}\left(\frac{h^2}{4} - z^2\right)$.« -/
theorem n2_staticni (b h z : ℝ) : mo 1 (fun _ => b) z (h / 2) = b * (h / 2 - z) * (1 / 2 * (h / 2 + z)) ∧ b * (h / 2 - z) * (1 / 2 * (h / 2 + z)) = b / 2 * (h ^ 2 / 4 - z ^ 2) := by
  rw [mo_konst]; norm_num; constructor <;> ring
/-- 6. Vstavimo I_y.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-potek
besedilo: »Vstavimo $I_y = bh^3/12$: $\tau(z) = \frac{6T}{bh^3}\left(\frac{h^2}{4} - z^2\right) = \frac{3T}{2bh}\left(1 - \frac{4z^2}{h^2}\right)$.« -/
theorem n2_potek (T b h z : ℝ) (hb : 0 < b) (hh : 0 < h) : mo 2 (fun _ => b) (-(h / 2)) (h / 2) = b * h ^ 3 / 12 ∧ prav T b h z = 6 * T / (b * h ^ 3) * (h ^ 2 / 4 - z ^ 2) ∧ prav T b h z = 3 * T / (2 * b * h) * (1 - 4 * z ^ 2 / h ^ 2) := by
  have e := prav_eq (T := T) hb hh z
  exact ⟨e.2.1, by rw [e.2.2]; field_simp; ring, e.2.2⟩
example := n2_potek 12000 100 200 50 (by norm_num) (by norm_num)
/-- 7. Rezultanta strižnih napetosti je T.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-rezultanta-t
besedilo: »Rezultanta: $\int_{-h/2}^{h/2}\tau\,b\,\mathrm{d}z = \frac{3T}{2h}\int_{-h/2}^{h/2}\left(1 - \frac{4z^2}{h^2}\right)\mathrm{d}z = \frac{3T}{2h}\left(h - \frac{h}{3}\right) = T$.« -/
theorem n2_rezultanta_t (T b h : ℝ) (hb : 0 < b) (hh : 0 < h) : (∫ z in (-(h / 2))..h / 2, prav T b h z * b) = 3 * T / (2 * h) * ∫ z in (-(h / 2))..h / 2, (1 - 4 * z ^ 2 / h ^ 2) ∧
    (∫ z in (-(h / 2))..h / 2, (1 - 4 * z ^ 2 / h ^ 2)) = h - h / 3 ∧ 3 * T / (2 * h) * (h - h / 3) = T := by
  refine ⟨?_, ?_, by field_simp; ring⟩
  · rw [← intervalIntegral.integral_const_mul]; congr 1; funext z; rw [(prav_eq hb hh z).2.2]; field_simp
  · rw [show (fun z : ℝ => 1 - 4 * z ^ 2 / h ^ 2) = fun z => 1 - 4 / h ^ 2 * z ^ 2 by funext z; ring,
      intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun z : ℝ => 4 / h ^ 2 * z ^ 2).intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_pow, intervalIntegral.integral_const, smul_eq_mul]
    field_simp; ring
example := n2_rezultanta_t 12000 100 200 (by norm_num) (by norm_num)
/-- 8. Odgovor.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#n2-odgovor
besedilo: »za pravokotnik parabola z vrhom $1{,}5\,T/A$ na nevtralni osi in ničlama na robovih; integral da natanko $T$« -/
theorem n2_odgovor (T b h : ℝ) (hT : 0 < T) (hb : 0 < b) (hh : 0 < h) : prav T b h 0 = 1.5 * (T / (b * h)) ∧ {z | prav T b h z = 0} = {h / 2, -(h / 2)} ∧ (∫ z in (-(h / 2))..h / 2, prav T b h z * b) = T := by
  refine ⟨(napaka_povprecje T b h hb hh).2.2.2, ?_, rezult hb hh⟩
  ext z
  rw [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff, (n2_potek T b h z hb hh).2.1, mul_eq_zero, or_iff_right (by positivity), show h ^ 2 / 4 - z ^ 2 = -((z - h / 2) * (z - -(h / 2))) by ring, neg_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
example := n2_odgovor 12000 100 200 (by norm_num) (by norm_num) (by norm_num)
/-- Preverjanje ob podporah: τ_max je v vsakem prerezu 1,5 T/A, pogoj τ_max ≤ f je zato pogoj za T.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#stroka-les
besedilo: »$\tau_{max} = 1{,}5\,T/A$« -/
theorem stroka_les (T b h m : ℝ) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) (hm : IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) m) : m = 1.5 * (T / (b * h)) := hm.unique (povzetek_oblike T b h 1 1 hT hb hh one_pos one_pos).2.1
example := stroka_les 12000 100 200 _ (by norm_num) (by norm_num) (by norm_num) (prav_max (by norm_num) (by norm_num) (by norm_num)).1

/-! ## Preveri se -/

/-- Kviz 1: S_y je pri vsakem prerezu s širino w ≥ 0 največji za rez na nevtralni osi; pri stalni širini je zato tam tudi največja napetost.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz1
besedilo: »Iz $\tau = TS_y/(I_y b)$: $S_y$ je največji pri rezu na nevtralni osi (deli onkraj nje bi ga že zmanjševali), širina $b$ pa je povsod enaka.« -/
theorem kviz1 (w : ℝ → ℝ) (v z T b h : ℝ) (hw : ∀ y, 0 ≤ w y) (i : ∀ a b, IntervalIntegrable (fun z => z ^ 1 * w z) volume a b) (hT : 0 ≤ T) (hb : 0 < b) (hh : 0 < h) :
    mo 1 w z v ≤ mo 1 w 0 v ∧ prav T b h z ≤ prav T b h 0 := by
  constructor
  · have s := intervalIntegral.integral_add_adjacent_intervals (i 0 z) (i z v)
    have p : 0 ≤ mo 1 w 0 z := by
      rcases le_total 0 z with h | h
      · exact intervalIntegral.integral_nonneg h fun y hy => mul_nonneg (by simpa using hy.1) (hw y)
      · rw [mo, intervalIntegral.integral_symm, ← intervalIntegral.integral_neg]
        exact intervalIntegral.integral_nonneg h fun y hy => by have := mul_nonneg (neg_nonneg.2 hy.2) (hw y); linarith
    simp only [mo] at *; linarith
  · rw [(p1_formula T b h z hb hh).2.1]
    have q : 0 ≤ 4 * z ^ 2 / h ^ 2 := by positivity
    exact mul_le_of_le_one_right (by rw [(prav_max hT hb hh).2]; positivity) (by linarith)
example := kviz1 (fun _ => 1) 1 (1 / 2) 1 1 1 (fun _ => zero_le_one) (fun _ _ => (by fun_prop : Continuous fun z : ℝ => z ^ 1 * 1).intervalIntegrable _ _) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem k2 {m : ℝ} (h : IsGreatest (prav 20000 80 250 '' Icc (-(250 / 2)) (250 / 2)) m) : m = 1.5 := by
  rw [h.unique (prav_max (by norm_num) (by norm_num) (by norm_num)).1]; norm_num
/-- Kviz 2: povprečje 1,0 ni največja vrednost.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz2-povprecje
besedilo: »To je povprečje $T/A$; manjka faktor $1{,}5$.« -/
theorem kviz2_povprecje (m : ℝ) (h : IsGreatest (prav 20000 80 250 '' Icc (-(250 / 2)) (250 / 2)) m) : (20000 / (80 * 250) : ℝ) = 1.0 ∧ m ≠ 1.0 ∧ m = 1.5 * (20000 / (80 * 250)) := by rw [k2 h]; norm_num
example := kviz2_povprecje _ (prav_max (by norm_num) (by norm_num) (by norm_num)).1
/-- Kviz 2: faktor 2 da 2,0, kar ni prav.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz2-cev
besedilo: »Uporabil si faktor $2$ za tanko cev; za pravokotnik je $1{,}5$.« -/
theorem kviz2_cev (m : ℝ) (h : IsGreatest (prav 20000 80 250 '' Icc (-(250 / 2)) (250 / 2)) m) : (2 * (20000 / (80 * 250)) : ℝ) = 2.0 ∧ m ≠ 2.0 ∧ m = 1.5 * (20000 / (80 * 250)) := by rw [k2 h]; norm_num
example := kviz2_cev _ (prav_max (by norm_num) (by norm_num) (by norm_num)).1
/-- Kviz 2, odgovor.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz2
besedilo: »$A = 80 \cdot 250 = 20\,000\,\mathrm{mm^2}$, $\tau_{max} = 1{,}5 \cdot 20\,000/20\,000\,\mathrm{MPa} = 1{,}5\,\mathrm{MPa}$.« -/
theorem kviz2 (m : ℝ) (h : IsGreatest (prav 20000 80 250 '' Icc (-(250 / 2)) (250 / 2)) m) : mo 0 (fun _ => 80) (-(250 / 2)) (250 / 2) = 80 * 250 ∧ (80 * 250 : ℝ) = 20000 ∧ m = 1.5 * 20000 / 20000 ∧ m = 1.5 := by
  rw [k2 h, mo_konst]; norm_num
example := kviz2 _ (prav_max (by norm_num) (by norm_num) (by norm_num)).1
/-- Kviz 3: statični moment pasu je pravilen.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz3-moment
besedilo: »$S_y$ pasu je pravilen: $120 \cdot 10 \cdot 95\,\mathrm{mm^3}$.« -/
theorem kviz3_moment : mo 1 iw 90 100 = 120 * 10 * 95 ∧ (120 * 10 * 95 : ℝ) = 1.14 * 10 ^ 5 := ⟨p3_pas.1, p3_pas.2.1⟩
/-- Kviz 3, odgovor: v stojini s širino 6 je okrog 23, s širino 120 dobimo 1,2.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz3
besedilo: »Tik pod pasom je rez v stojini, $b = t_s = 6\,\mathrm{mm}$: $\tau \approx 23\,\mathrm{MPa}$. Z $b = 120\,\mathrm{mm}$ je izračunana napetost v pasu.« -/
theorem kviz3 : iw 90 = 6 ∧ |zur 30000 iw (-100) 100 90 - 23| < 0.5 ∧ |30000 * mo 1 iw 90 100 / (mo 2 iw (-100) 100 * 120) - 1.2| < 0.05 ∧ iw 95 = 120 := by
  refine ⟨iw_s (by norm_num) le_rfl, by rw [iw_t (by norm_num)]; norm_num [abs_lt], by rw [p3_pas.1, iw_S.2.2]; norm_num [abs_lt], iw_p (by norm_num [abs_of_pos])⟩
/-- Kviz 4: krog ima pri isti ploščini manjšo največjo napetost od pravokotnika.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz4-krog
besedilo: »Za krog je faktor $4/3 \approx 1{,}33$, za pravokotnik $1{,}5$; krog ima torej manjšo napetost od pravokotnika.« -/
theorem kviz4_krog (T b h r m n : ℝ) (hT : 0 < T) (hb : 0 < b) (hh : 0 < h) (hr : 0 < r) (hA : b * h = mo 0 (kr r) (-r) r) (hm : IsGreatest (zur T (kr r) (-r) r '' Ioo (-r) r) m) (hn : IsGreatest (prav T b h '' Icc (-(h / 2)) (h / 2)) n) :
    |4 / 3 - (1.33 : ℝ)| < 0.005 ∧ m = 4 / 3 * (T / (b * h)) ∧ n = 1.5 * (T / (b * h)) ∧ m < n := by
  have a := hm.unique (kr_max hT.le hr).1
  rw [← kr_A hr, ← hA] at a
  have c := stroka_les T b h n hT.le hb hh hn
  have : 0 < T / (b * h) := by positivity
  exact ⟨by norm_num [abs_lt], a, c, by rw [a, c]; linarith⟩
example := kviz4_krog 600 (π * 9) 1 3 _ _ (by norm_num) (by positivity) (by norm_num) (by norm_num) (by rw [kr_A (by norm_num)]; ring) (And.left (kr_max (by norm_num) (by norm_num))) (And.left (prav_max (by norm_num) (by positivity) (by norm_num)))
/-- Kviz 4: faktor tanke cevi je limita 2 in je večji od obeh drugih.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz4-cev
besedilo: »Tanka cev ima faktor $2$, največjega od vseh treh.« -/
theorem kviz4_cev (T R : ℝ) (hT : 0 ≤ T) (hR : 0 < R) : Filter.Tendsto (fun s => zur T (cev R s) (-R) R 0 * mo 0 (cev R s) (-R) R) (nhdsWithin R (Iio R)) (nhds (2 * T)) ∧ (4 / 3 : ℝ) < 1.5 ∧ (1.5 : ℝ) < 2 :=
  ⟨(povzetek_oblike T 1 1 1 R hT one_pos one_pos one_pos hR).2.2.2, by norm_num, by norm_num⟩
example := kviz4_cev 600 4 (by norm_num) (by norm_num)
/-- Prečna sila prostoležečega nosilca dolžine L z enakomerno obtežbo p in njen vpliv na strižni tok.
trditev: UNI-ULFGG-GTRDNOST/strig-pri-upogibu#kviz5
besedilo: »$q = TS_y/I_y$ je sorazmeren s $T$; ob podporah je največji, v sredini nič.« -/
theorem kviz5 (p L u v z : ℝ) (w : ℝ → ℝ) (hL : 0 ≤ L) (hp : 0 ≤ p) : (∀ T, tok T w u v z = T * tok 1 w u v z) ∧ tok (p * L / 2 - p * (L / 2)) w u v z = 0 ∧
    IsGreatest ((fun x => |tok (p * L / 2 - p * x) w u v z|) '' Icc 0 L) |tok (p * L / 2 - p * 0) w u v z| ∧ |tok (p * L / 2 - p * L) w u v z| = |tok (p * L / 2 - p * 0) w u v z| := by
  have e : ∀ T, tok T w u v z = T * tok 1 w u v z := fun T => by rw [tok, tok]; ring
  refine ⟨e, by rw [e]; ring, ⟨⟨0, ⟨le_rfl, hL⟩, rfl⟩, ?_⟩, by rw [e, e (p * L / 2 - p * 0), abs_mul, abs_mul, show p * L / 2 - p * L = -(p * L / 2 - p * 0) by ring, abs_neg]⟩
  rintro _ ⟨x, hx, rfl⟩
  simp only [e (_ - _), abs_mul]
  refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
  rw [abs_of_nonneg (show 0 ≤ p * L / 2 - p * 0 by rw [mul_zero, sub_zero]; positivity), abs_le]
  constructor <;> nlinarith [mul_nonneg hp hx.1, mul_le_mul_of_nonneg_left hx.2 hp]
example := kviz5 400 3 (-1) 1 0 (fun _ => 1) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFGG_GTRDNOST.StrigPriUpogibu
