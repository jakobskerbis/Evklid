/-
Obrazci generatorjev nalog, sedmi sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci6.lean. Tu: evklidska geometrija (simetrala, sokota in sovršna kota, Talesov
izrek, potenca točke, tetiva, paralelogram, romb in trapez, Pitagorov izrek v stožcu in piramidi, Evklidov in višinski
izrek, težišče, enakostranični trikotnik, središče včrtane krožnice, izrek o vzporednicah). Dogovori zapisa so v
Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: evklidski prostor iz Mathliba (`EuclideanGeometry`, `∠`, `dist`, `midpoint`, `Sphere`); izrek velja v vsakem
realnem prostoru s skalarnim produktom, ravnina in prostor sta posebna primera. Kjer so točke vektorji (prostor V
s skalarnim produktom kot afini prostor sam nad sabo), je to izrecno zapisano. Kot v stopinjah je zapisan v radianih
(90° = π/2, 180° = π).
Šolski pomen pojmov: s_AB je simetrala daljice (`perpBisector`); tangenta je `Sphere.IsTangentAt`; stožec in
piramida: višina ST je pravokotna na osnovno ploskev (∠TSA = 90° za točko A osnovne ploskve), s = |TA| je stranica
(stranski rob), r = |SA|; kvadrat kot osnovna ploskev: središče S, sosednji oglišči A, B z |SA| = |SB| in
∠ASB = 90°; c_a, c_b sta pravokotni projekciji katet na hipotenuzo (D je nožišče višine v_c); težišče je
T = (A + B + C)/3, t_a = |AM| je težiščnica (M razpolovišče BC); v enakostraničnem trikotniku je R = |TA| polmer
očrtane krožnice (dokazano |TA| = |TB| = |TC|), r = |TM| polmer včrtane (dokazano TM ⊥ BC), v = |AM| višina
(dokazano AM ⊥ BC); središče včrtane krožnice S leži na simetralah kotov (∠SAB = α/2, ∠SBA = β/2).
Ni v Leanu: obodni in središčni kot (Mathlib ima le usmerjene kote po modulu π), tetivni štirikotnik, Ceva,
Menelaj, Eulerjeva razdalja OI, Fermatova točka, tangentni štirikotnik a + c = b + d, dotik krožnic, simetrala kota
kot množica točk, enakokraki trapez (α = β), ploščine likov in površine teles (lasten model).
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci7

open Real EuclideanGeometry InnerProductGeometry

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-! ## Osnovni pojmi -/

/-- Točka T leži na simetrali daljice AB natanko tedaj, ko je enako oddaljena od A in B.
obrazec: »T \in s_{AB} \iff |TA| = |TB|« -/
theorem simetrala_daljice (A B T : P) : T ∈ AffineSubspace.perpBisector A B ↔ dist T A = dist T B :=
  AffineSubspace.mem_perpBisector_iff_dist_eq

/-- Razpolovišče S daljice AB: |AB| = 2·|AS|.
obrazec: »|AB| = 2 \cdot |AS|« -/
theorem razpolovisce_daljice (A B : P) : dist A B = 2 * dist A (midpoint ℝ A B) := by
  rw [dist_left_midpoint, Real.norm_two]
  ring

/-- Premer je najdaljša tetiva krožnice (sfere) s polmerom r ≥ 0: d = 2r.
obrazec: »d = 2 \cdot r«
obrazec: »\text{najdaljša tetiva} = d = 2r« -/
theorem najdaljsa_tetiva [Nontrivial V] (c : V) (r : ℝ) (hr : 0 ≤ r) :
    IsGreatest {d | ∃ p ∈ Metric.sphere c r, ∃ q ∈ Metric.sphere c r, d = dist p q} (2 * r) := by
  constructor
  · obtain ⟨v, hv⟩ := exists_norm_eq V hr
    refine ⟨c + v, ?_, c - v, ?_, ?_⟩
    · rw [mem_sphere_iff_norm, add_sub_cancel_left, hv]
    · rw [mem_sphere_iff_norm, sub_sub_cancel_left, norm_neg, hv]
    · rw [dist_eq_norm, show c + v - (c - v) = (2 : ℝ) • v by module, norm_smul, hv, Real.norm_two]
  · rintro _ ⟨p, hp, q, hq, rfl⟩
    rw [Metric.mem_sphere] at hp hq
    calc dist p q ≤ dist p c + dist c q := dist_triangle p c q
      _ = 2 * r := by rw [hp, dist_comm, hq]; ring

/-- Sovršna kota sta enaka: če je O med A in A' ter med B in B', je ∠AOB = ∠A'OB'.
obrazec: »\alpha = \beta \ (\text{sovršna kota})« -/
theorem sovrsna_kota (A A' B B' O : P) (hA : ∠ A O A' = π) (hB : ∠ B O B' = π) : ∠ A O B = ∠ A' O B' :=
  EuclideanGeometry.angle_eq_angle_of_angle_eq_pi_of_angle_eq_pi hA hB

/-- Sokota (kota ob iztegnjenem kotu AOC) se dopolnjujeta do 180°.
obrazec: »\alpha + \beta = 180^\circ«
obrazec: »\beta = 180^\circ - \alpha«
obrazec: »\alpha' = 180^\circ - \alpha« -/
theorem sokota (A B C O : P) (h : ∠ A O C = π) : ∠ B O A + ∠ B O C = π ∧ ∠ B O C = π - ∠ B O A := by
  have := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi B h
  exact ⟨this, by linarith⟩

/-- Talesov izrek in obrat: kot pri C je pravi natanko tedaj, ko je C na krožnici s premerom AB, torej ko je
polmer očrtane krožnice R = |SC| = c/2 (S razpolovišče hipotenuze). Obrazec »∠ACB = 90°« je sklep izreka (C na
krožnici s premerom AB). Izrojeni primer C = A ali C = B je po dogovoru Mathliba zajet (kot z ničelnim vektorjem je
π/2); šolski izrek je primer C ≠ A, B.
obrazec: »\angle ACB = 90^\circ«
obrazec: »R = \dfrac{c}{2}«
pogoj: »C \text{ na krožnici s premerom } AB,\ C \ne A, B« -/
theorem tales (A B C : P) : ∠ A C B = π / 2 ↔ dist C (midpoint ℝ A B) = dist A B / 2 := by
  rw [Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, EuclideanGeometry.mem_sphere]
  rfl

/-! ## Potenca točke -/

/-- Izrek o sekantah in tetivah: za točke A, B, C, D na krožnici in P na premicah AB in CD je |PA|·|PB| = |PC|·|PD|.
obrazec: »PA \cdot PB = PC \cdot PD« -/
theorem potenca_tetiv (s : Sphere P) (A B C D T : P) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (hT₁ : T ∈ line[ℝ, A, B]) (hT₂ : T ∈ line[ℝ, C, D]) : dist T A * dist T B = dist T C * dist T D := by
  rw [Sphere.mul_dist_eq_abs_power hT₁ hA hB, Sphere.mul_dist_eq_abs_power hT₂ hC hD]

/-- Izrek o tangenti in sekanti: |PT|² = |PA|·|PB|.
obrazec: »PT^2 = PA \cdot PB« -/
theorem tangenta_sekanta (s : Sphere P) (A B T Q : P) (hA : A ∈ s) (hB : B ∈ s) (hQ : Q ∈ line[ℝ, A, B])
    (ht : s.IsTangentAt T line[ℝ, Q, T]) : dist Q T ^ 2 = dist Q A * dist Q B :=
  Sphere.dist_sq_eq_mul_dist_of_tangent_and_secant hA hB hQ ht

/-- Za točko P v krogu (razdalja d od središča, d ≤ r) in tetivo AB skozi P je |PA|·|PB| = r² − d².
obrazec: »PA \cdot PB = r^2 - d^2« -/
theorem potenca_znotraj (s : Sphere P) (A B Q : P) (hA : A ∈ s) (hB : B ∈ s) (hQ : Q ∈ line[ℝ, A, B])
    (hd : dist Q s.center ≤ s.radius) : dist Q A * dist Q B = s.radius ^ 2 - dist Q s.center ^ 2 := by
  rw [Sphere.mul_dist_eq_neg_power_of_dist_center_le_radius (Sphere.radius_nonneg_of_mem hA) hQ hA hB hd,
    Sphere.power]
  ring

/-- Tangentna odseka iz zunanje točke P sta enaka.
obrazec: »PA = PB« -/
theorem tangentna_odseka (s : Sphere P) (A B Q : P) (hA : s.IsTangentAt A line[ℝ, Q, A])
    (hB : s.IsTangentAt B line[ℝ, Q, B]) : dist Q A = dist Q B := by
  have h := hA.power_eq_dist_sq.symm.trans hB.power_eq_dist_sq
  exact (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 h

/-! ## Tetiva, paralelogram, romb in trapez (točke so vektorji prostora V) -/

/-- Tetiva AB krožnice s središčem O in polmerom r, d = |OS| razdalja središča od razpolovišča S tetive:
(t/2)² = r² − d², t = |AB|.
obrazec: »\left(\dfrac{t}{2}\right)^2 = r^2 - d^2« -/
theorem tetiva (O A B : V) (r : ℝ) (hA : dist A O = r) (hB : dist B O = r) :
    (dist A B / 2) ^ 2 = r ^ 2 - dist O (midpoint ℝ A B) ^ 2 := by
  have h := parallelogram_law_with_norm ℝ (A - O) (B - O)
  rw [dist_eq_norm] at hA hB
  rw [hA, hB] at h
  rw [dist_eq_norm, dist_eq_norm, midpoint_eq_smul_add, invOf_eq_inv,
    show O - (2 : ℝ)⁻¹ • (A + B) = -((2 : ℝ)⁻¹ • ((A - O) + (B - O))) by module, norm_neg, norm_smul,
    show A - B = (A - O) - (B - O) by abel, norm_inv, Real.norm_two]
  linear_combination h / 4

/-- Diagonali paralelograma ABCD (C − B = D − A) se razpolavljata: razpolovišči AC in BD sovpadata, |AS| = e/2,
|BS| = f/2.
obrazec: »|AS| = \dfrac{e}{2},\quad |BS| = \dfrac{f}{2}« -/
theorem diagonali_paralelograma (A B C D : V) (h : C - B = D - A) :
    midpoint ℝ A C = midpoint ℝ B D ∧ dist A (midpoint ℝ A C) = dist A C / 2 ∧
      dist B (midpoint ℝ A C) = dist B D / 2 := by
  have hm : midpoint ℝ A C = midpoint ℝ B D := by
    rw [midpoint_eq_smul_add, midpoint_eq_smul_add, show A + C = B + D by rw [← sub_add_cancel C B, h]; abel]
  refine ⟨hm, ?_, ?_⟩
  · rw [dist_left_midpoint, Real.norm_two]
    ring
  · rw [hm, dist_left_midpoint, Real.norm_two]
    ring

/-- Romb ABCD s stranico a (C = B + D − A, |AB| = |AD| = a) z diagonalama e = |AC|, f = |BD|: (f/2)² = a² − (e/2)².
obrazec: »\left(\dfrac{f}{2}\right)^2 = a^2 - \left(\dfrac{e}{2}\right)^2« -/
theorem diagonali_romba (A B C D : V) (a : ℝ) (h : C = B + D - A) (hAB : dist A B = a) (hAD : dist A D = a) :
    (dist B D / 2) ^ 2 = a ^ 2 - (dist A C / 2) ^ 2 := by
  have hp := parallelogram_law_with_norm ℝ (B - A) (D - A)
  rw [dist_comm, dist_eq_norm] at hAB hAD
  rw [hAB, hAD] at hp
  rw [dist_eq_norm, dist_eq_norm, h, show A - (B + D - A) = -((B - A) + (D - A)) by abel, norm_neg,
    show B - D = (B - A) - (D - A) by abel]
  linear_combination hp / 4

/-- Koti paralelograma ABCD (C − B = D − A): α + β = 180°, γ = α, β = δ. Izrek ne potrebuje pogoja, da A, B, D niso
na premici: velja tudi za izrojeni paralelogram (šolski je poseben primer).
obrazec: »\alpha + \beta = 180^\circ«
obrazec: »\gamma = \alpha«
obrazec: »\beta = \delta« -/
theorem koti_paralelograma (A B C D : V) (h : C - B = D - A) :
    ∠ D A B + ∠ A B C = π ∧ ∠ B C D = ∠ D A B ∧ ∠ A B C = ∠ C D A := by
  have hC : C = B + D - A := by rw [← sub_add_cancel C B, h]; abel
  subst hC
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  rw [show B + D - A - B = D - A by abel, show A - B = -(B - A) by abel, show B - (B + D - A) = -(D - A) by abel,
    show D - (B + D - A) = -(B - A) by abel, show B + D - A - D = B - A by abel, show A - D = -(D - A) by abel,
    InnerProductGeometry.angle_neg_left, InnerProductGeometry.angle_neg_neg, InnerProductGeometry.angle_neg_right,
    InnerProductGeometry.angle_comm (D - A) (B - A)]
  refine ⟨by ring, rfl, rfl⟩

/-- Koti trapeza ABCD z osnovnicama AB ∥ DC (C − D = k(B − A), k > 0): kota ob istem kraku se dopolnjujeta do 180°.
obrazec: »\alpha + \delta = 180^\circ«
obrazec: »\beta + \gamma = 180^\circ« -/
theorem koti_trapeza (A B C D : V) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) :
    ∠ D A B + ∠ A D C = π ∧ ∠ A B C + ∠ B C D = π := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  constructor
  · rw [h, show A - D = -(D - A) by abel, InnerProductGeometry.angle_neg_left,
      InnerProductGeometry.angle_smul_right_of_pos _ _ hk]
    ring
  · rw [show D - C = -(k • (B - A)) by rw [← h]; abel, show B - C = -(C - B) by abel,
      show A - B = -(B - A) by abel, InnerProductGeometry.angle_neg_neg,
      InnerProductGeometry.angle_smul_right_of_pos _ _ hk, InnerProductGeometry.angle_neg_left,
      InnerProductGeometry.angle_comm (C - B) (B - A)]
    ring

/-! ## Pitagorov izrek v stožcu, piramidi in pri projekciji -/

/-- Stožec (ali projekcija daljice TA na ravnino): pri ∠TSA = 90° je s² = r² + v², s = |TA|, r = |SA|, v = |ST|.
obrazec: »s^2 = r^2 + v^2«
obrazec: »v^2 = s^2 - r^2«
obrazec: »v = \sqrt{s^2 - r^2}«
obrazec: »l^2 = p^2 + v^2« -/
theorem stozec (S T A : P) (h : ∠ T S A = π / 2) :
    dist T A ^ 2 = dist S A ^ 2 + dist S T ^ 2 ∧ dist S T ^ 2 = dist T A ^ 2 - dist S A ^ 2 ∧
      dist S T = √(dist T A ^ 2 - dist S A ^ 2) := by
  have hp := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two T S A).2 h
  have h1 : dist T A ^ 2 = dist S A ^ 2 + dist S T ^ 2 := by
    rw [dist_comm T S, dist_comm A S] at hp
    linear_combination hp
  refine ⟨h1, by linarith, ?_⟩
  rw [show dist T A ^ 2 - dist S A ^ 2 = dist S T ^ 2 by linarith, Real.sqrt_sq dist_nonneg]

/-- Pravokotna projekcija daljice TA dolžine l na ravnino (S je nožišče pravokotnice iz T, φ = ∠SAT): p = l cos φ.
obrazec: »p = l\cos\varphi« -/
theorem projekcija_daljice (S T A : P) (h : ∠ T S A = π / 2) : dist A S = dist T A * cos (∠ S A T) := by
  rw [← cos_angle_mul_dist_of_angle_eq_pi_div_two h]
  ring

/-- Pravilna štiristrana piramida z osnovnim robom a: S središče kvadrata, A, B sosednji oglišči (|SA| = |SB|,
∠ASB = 90°, |AB| = a), T vrh nad S: v² = s² − (a√2/2)², s = |TA|, v = |ST|.
obrazec: »v^2 = s^2 - \left(\dfrac{a\sqrt{2}}{2}\right)^2« -/
theorem piramida_rob (S T A B : P) (a : ℝ) (hsq : ∠ A S B = π / 2) (hSAB : dist S A = dist S B)
    (ha : dist A B = a) (h : ∠ T S A = π / 2) : dist S T ^ 2 = dist T A ^ 2 - (a * √2 / 2) ^ 2 := by
  have hb := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A S B).2 hsq
  rw [ha, dist_comm A S, dist_comm B S, ← hSAB] at hb
  rw [(stozec S T A h).2.1, div_pow, mul_pow, Real.sq_sqrt (by norm_num)]
  linear_combination hb / 2

/-- Pravilna štiristrana piramida: M razpolovišče osnovnega roba AB (|AB| = a), v_a = |TM| višina stranske ploskve:
v_a² = v² + (a/2)² (|SM| = a/2 po Talesovem izreku).
obrazec: »v_a^2 = v^2 + \left(\dfrac{a}{2}\right)^2« -/
theorem piramida_apotema (S T A B : P) (a : ℝ) (hsq : ∠ A S B = π / 2) (ha : dist A B = a)
    (h : ∠ T S (midpoint ℝ A B) = π / 2) : dist T (midpoint ℝ A B) ^ 2 = dist S T ^ 2 + (a / 2) ^ 2 := by
  rw [(stozec S T (midpoint ℝ A B) h).1, (tales A B S).1 hsq, ha]
  ring

/-! ## Pravokotni trikotnik: Evklidov in višinski izrek (točke so vektorji prostora V) -/

/-- Pravokotni trikotnik ABC s pravim kotom pri C, D nožišče višine na hipotenuzo (D na premici AB, CD ⊥ AB);
a = |BC|, b = |AC|, c = |AB|, c_a = |BD|, c_b = |AD|, v_c = |CD|. Pri vrtenju okoli hipotenuze je v_c polmer
skupne osnovne ploskve stožcev (r = ab/c).
obrazec: »a^2 = c \cdot c_a«
obrazec: »b^2 = c \cdot c_b«
obrazec: »c = c_a + c_b«
obrazec: »v_c^2 = c_a \cdot c_b«
obrazec: »r = \dfrac{a\,b}{c}« -/
theorem evklid_visinski (A B C D : V) (t : ℝ) (hAB : A ≠ B) (hC : inner ℝ (A - C) (B - C) = 0)
    (hD : D = A + t • (B - A)) (hDC : inner ℝ (D - C) (B - A) = 0) :
    dist B C ^ 2 = dist A B * dist B D ∧ dist A C ^ 2 = dist A B * dist A D ∧
    dist A B = dist B D + dist A D ∧ dist C D ^ 2 = dist B D * dist A D ∧
    dist C D = dist B C * dist A C / dist A B := by
  set u := A - C
  set w := B - C
  have hBA : B - A = w - u := by simp only [u, w]; abel
  have hc0 : 0 < ‖B - A‖ := norm_pos_iff.2 (sub_ne_zero.2 hAB.symm)
  have hc2 : ‖B - A‖ ^ 2 = ‖w‖ ^ 2 + ‖u‖ ^ 2 := by
    rw [hBA, norm_sub_sq_real, real_inner_comm, hC]
    ring
  have hDC' : D - C = u + t • (B - A) := by rw [hD]; simp only [u]; abel
  have hin : inner ℝ u (B - A) = -‖u‖ ^ 2 := by
    rw [hBA, inner_sub_right, hC, real_inner_self_eq_norm_sq]
    ring
  have ht : t * ‖B - A‖ ^ 2 = ‖u‖ ^ 2 := by
    rw [hDC', inner_add_left, real_inner_smul_left, real_inner_self_eq_norm_sq, hin] at hDC
    linear_combination hDC
  have ht0 : 0 ≤ t := (mul_nonneg_iff_of_pos_right (pow_pos hc0 2)).1 (by rw [ht]; positivity)
  have h1t : (1 - t) * ‖B - A‖ ^ 2 = ‖w‖ ^ 2 := by linear_combination hc2 - ht
  have ht1 : 0 ≤ 1 - t := (mul_nonneg_iff_of_pos_right (pow_pos hc0 2)).1 (by rw [h1t]; positivity)
  have hcb : dist A D = t * ‖B - A‖ := by
    rw [dist_eq_norm, hD, show A - (A + t • (B - A)) = -(t • (B - A)) by abel, norm_neg, norm_smul,
      Real.norm_eq_abs, abs_of_nonneg ht0]
  have hca : dist B D = (1 - t) * ‖B - A‖ := by
    rw [dist_eq_norm, hD, show B - (A + t • (B - A)) = (1 - t) • (B - A) by module, norm_smul,
      Real.norm_eq_abs, abs_of_nonneg ht1]
  have hvc : dist C D ^ 2 = ‖u‖ ^ 2 * (1 - t) := by
    rw [dist_comm, dist_eq_norm, hDC', norm_add_sq_real, real_inner_smul_right, hin, norm_smul, Real.norm_eq_abs,
      mul_pow, sq_abs]
    linear_combination t * ht
  have ha : dist B C = ‖w‖ := dist_eq_norm B C
  have hb : dist A C = ‖u‖ := dist_eq_norm A C
  have hc : dist A B = ‖B - A‖ := by rw [dist_comm, dist_eq_norm]
  rw [ha, hb, hc, hca, hcb]
  refine ⟨by linear_combination ht - hc2, by linear_combination -ht, by ring, ?_, ?_⟩
  · rw [hvc]
    linear_combination -(1 - t) * ht
  · have hsq : dist C D ^ 2 = (‖w‖ * ‖u‖ / ‖B - A‖) ^ 2 := by
      rw [hvc, div_pow, eq_div_iff (by positivity)]
      linear_combination ‖u‖ ^ 2 * hc2 - ‖u‖ ^ 2 * ht
    exact (pow_left_inj₀ dist_nonneg (by positivity) two_ne_zero).1 hsq

/-! ## Težišče in enakostranični trikotnik (točke so vektorji prostora V) -/

/-- Težišče T = (A + B + C)/3 deli težiščnico t_a = |AM| v razmerju 2 : 1: |AT| = (2/3)·t_a, |TM| = (1/3)·t_a.
obrazec: »AT = \tfrac{2}{3} t_a« -/
theorem tezisce (A B C : V) :
    dist A ((1 / 3 : ℝ) • (A + B + C)) = 2 / 3 * dist A (midpoint ℝ B C) ∧
    dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) = 1 / 3 * dist A (midpoint ℝ B C) := by
  rw [midpoint_eq_smul_add, invOf_eq_inv, dist_eq_norm, dist_eq_norm, dist_eq_norm,
    show A - (1 / 3 : ℝ) • (A + B + C) = (2 / 3 : ℝ) • (A - (2 : ℝ)⁻¹ • (B + C)) by module,
    show (1 / 3 : ℝ) • (A + B + C) - (2 : ℝ)⁻¹ • (B + C) = (1 / 3 : ℝ) • (A - (2 : ℝ)⁻¹ • (B + C)) by module,
    norm_smul, norm_smul, Real.norm_of_nonneg (by norm_num), Real.norm_of_nonneg (by norm_num)]
  exact ⟨rfl, rfl⟩

/-- Enakostranični trikotnik ABC: težišče T je središče očrtane (|TA| = |TB| = |TC| = R) in včrtane krožnice
(TM ⊥ BC, r = |TM|), težiščnica AM je višina v (AM ⊥ BC); R = (2/3)v, r = (1/3)v, v = R + r, R = 2r.
obrazec: »R = \dfrac{2}{3}\, v«
obrazec: »r = \dfrac{1}{3}\, v«
obrazec: »v = R + r«
obrazec: »R = 2r«
obrazec: »R : r = 2 : 1« -/
theorem enakostranicni (A B C : V) (h₁ : dist A B = dist B C) (h₂ : dist B C = dist C A) :
    dist ((1 / 3 : ℝ) • (A + B + C)) A = dist ((1 / 3 : ℝ) • (A + B + C)) B ∧
    dist ((1 / 3 : ℝ) • (A + B + C)) B = dist ((1 / 3 : ℝ) • (A + B + C)) C ∧
    inner ℝ (A - midpoint ℝ B C) (C - B) = 0 ∧
    dist ((1 / 3 : ℝ) • (A + B + C)) A = 2 / 3 * dist A (midpoint ℝ B C) ∧
    dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) = 1 / 3 * dist A (midpoint ℝ B C) ∧
    dist A (midpoint ℝ B C) =
      dist ((1 / 3 : ℝ) • (A + B + C)) A + dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) ∧
    dist ((1 / 3 : ℝ) • (A + B + C)) A = 2 * dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) := by
  obtain ⟨hT, hM⟩ := tezisce A B C
  rw [dist_comm] at hT
  set x := B - A
  set y := C - A
  have hx : ‖x‖ = dist A B := by rw [dist_comm, dist_eq_norm]
  have hy : ‖y‖ = dist A B := by rw [h₁, h₂, dist_eq_norm]
  have hxy : ‖y - x‖ = dist A B := by rw [h₁, dist_comm, dist_eq_norm]; congr 1; simp only [x, y]; abel
  have hin : inner ℝ x y = dist A B ^ 2 / 2 := by
    have := norm_sub_sq_real y x
    rw [hxy, hx, hy, real_inner_comm] at this
    linarith
  have hTA : dist ((1 / 3 : ℝ) • (A + B + C)) A = ‖(1 / 3 : ℝ) • (x + y)‖ := by
    rw [dist_eq_norm]; congr 1; simp only [x, y]; module
  have hTB : dist ((1 / 3 : ℝ) • (A + B + C)) B = ‖(1 / 3 : ℝ) • (y - (2 : ℝ) • x)‖ := by
    rw [dist_eq_norm]; congr 1; simp only [x, y]; module
  have hTC : dist ((1 / 3 : ℝ) • (A + B + C)) C = ‖(1 / 3 : ℝ) • (x - (2 : ℝ) • y)‖ := by
    rw [dist_eq_norm]; congr 1; simp only [x, y]; module
  have e1 : ‖x + y‖ ^ 2 = 3 * dist A B ^ 2 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_add_left, inner_add_right, real_inner_self_eq_norm_sq, real_inner_comm x y, hin, hx, hy]
    ring
  have e2 : ‖y - (2 : ℝ) • x‖ ^ 2 = 3 * dist A B ^ 2 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right, real_inner_comm x y,
      hin]
    simp only [real_inner_self_eq_norm_sq, hx, hy]
    ring
  have e3 : ‖x - (2 : ℝ) • y‖ ^ 2 = 3 * dist A B ^ 2 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right, real_inner_comm x y,
      hin]
    simp only [real_inner_self_eq_norm_sq, hx, hy]
    ring
  have hAB : dist ((1 / 3 : ℝ) • (A + B + C)) A = dist ((1 / 3 : ℝ) • (A + B + C)) B := by
    rw [hTA, hTB, norm_smul, norm_smul]
    congr 1
    rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), e1, e2]
  have hBC : dist ((1 / 3 : ℝ) • (A + B + C)) B = dist ((1 / 3 : ℝ) • (A + B + C)) C := by
    rw [hTB, hTC, norm_smul, norm_smul]
    congr 1
    rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), e2, e3]
  have hperp : inner ℝ (A - midpoint ℝ B C) (C - B) = 0 := by
    rw [midpoint_eq_smul_add, invOf_eq_inv, show A - (2 : ℝ)⁻¹ • (B + C) = -((2 : ℝ)⁻¹ • (x + y)) by
        simp only [x, y]; module, show C - B = y - x by simp only [x, y]; abel]
    simp only [inner_neg_left, real_inner_smul_left, inner_add_left, inner_sub_right, real_inner_self_eq_norm_sq,
      real_inner_comm x y, hx, hy]
    ring
  refine ⟨hAB, hBC, hperp, hT, hM, ?_, ?_⟩
  · rw [hT, hM]
    ring
  · rw [hT, hM]
    ring

/-! ## Središče včrtane krožnice in izrek o vzporednicah -/

/-- Središče S včrtane krožnice (presečišče simetral kotov α = ∠CAB in β = ∠CBA): ∠ASB = 180° − (α + β)/2.
obrazec: »\angle ASB = 180^\circ - \dfrac{\alpha + \beta}{2}«
obrazec: »\angle ASB = 180^\circ - \dfrac{\alpha}{2} - \dfrac{\beta}{2}« -/
theorem kot_pri_sredriscu_vcrtane (A B C S : P) (hSA : S ≠ A) (hα : ∠ S A B = ∠ C A B / 2)
    (hβ : ∠ S B A = ∠ C B A / 2) :
    ∠ A S B = π - (∠ C A B + ∠ C B A) / 2 ∧ ∠ A S B = π - ∠ C A B / 2 - ∠ C B A / 2 := by
  have h := angle_add_angle_add_angle_eq_pi (p₁ := A) (p₂ := S) B hSA
  rw [angle_comm B A S] at h
  constructor <;> linarith

/-- Izrek o vzporednicah (točke so vektorji): A, B, C nekolinearne, D na premici AB, E na premici AC, DE ∥ BC.
Tedaj D in E delita premici v istem razmerju s: |AD| = |s||AB|, |AE| = |s||AC|, |DE| = |s||BC|, |DB| = |1 − s||AB|,
|EC| = |1 − s||AC| (s ≠ 1: D na stranici, za B ali na drugi strani vrha A; s = 0 je izrojeni primer D = A), zato veljajo enakosti razmerij.
obrazec: »\dfrac{AD}{AB} = \dfrac{AE}{AC}«
obrazec: »\dfrac{AD}{DB} = \dfrac{AE}{EC}«
obrazec: »\dfrac{|A'B'|}{|AB|} = \dfrac{|SA'|}{|SA|}«
obrazec: »|SA| : |AA'| = |SB| : |BB'|« -/
theorem izrek_o_vzporednicah (A B C D E : V) (s u t : ℝ)
    (hind : ∀ m n : ℝ, m • (B - A) + n • (C - A) = 0 → m = 0 ∧ n = 0)
    (hD : D = A + s • (B - A)) (hE : E = A + u • (C - A)) (hDE : E - D = t • (C - B)) (hs1 : s ≠ 1) :
    dist A D / dist A B = dist A E / dist A C ∧ dist A D / dist D B = dist A E / dist E C ∧
    dist D E / dist B C = dist A D / dist A B := by
  have hu : u = s := by
    have := hind (t - s) (u - t) (by rw [hD, hE] at hDE; rw [← sub_eq_zero] at hDE; rw [← hDE]; module)
    linarith [this.1, this.2]
  subst hu
  have hBA : B - A ≠ 0 := fun h => by simpa using (hind 1 0 (by rw [h]; simp)).1
  have hCA : C - A ≠ 0 := fun h => by simpa using (hind 0 1 (by rw [h]; simp)).2
  have ht : t = u := by
    have := hind (t - u) (u - t) (by rw [hD, hE] at hDE; rw [← sub_eq_zero] at hDE; rw [← hDE]; module)
    linarith [this.1]
  subst ht
  have d1 : dist A D = |t| * dist A B := by
    rw [hD, dist_eq_norm, dist_eq_norm, show A - (A + t • (B - A)) = -(t • (B - A)) by abel, norm_neg,
      norm_smul, Real.norm_eq_abs, ← norm_neg (A - B), neg_sub]
  have d2 : dist A E = |t| * dist A C := by
    rw [hE, dist_eq_norm, dist_eq_norm, show A - (A + t • (C - A)) = -(t • (C - A)) by abel, norm_neg,
      norm_smul, Real.norm_eq_abs, ← norm_neg (A - C), neg_sub]
  have d3 : dist D B = |1 - t| * dist A B := by
    rw [hD, dist_eq_norm, dist_eq_norm, show A + t • (B - A) - B = -((1 - t) • (B - A)) by module, norm_neg,
      norm_smul, Real.norm_eq_abs, ← norm_neg (A - B), neg_sub]
  have d4 : dist E C = |1 - t| * dist A C := by
    rw [hE, dist_eq_norm, dist_eq_norm, show A + t • (C - A) - C = -((1 - t) • (C - A)) by module, norm_neg,
      norm_smul, Real.norm_eq_abs, ← norm_neg (A - C), neg_sub]
  have d5 : dist D E = |t| * dist B C := by
    rw [dist_comm, dist_eq_norm, hDE, norm_smul, Real.norm_eq_abs, dist_comm, dist_eq_norm]
  have hAB : dist A B ≠ 0 := by rw [dist_comm, dist_eq_norm]; exact norm_ne_zero_iff.2 hBA
  have hAC : dist A C ≠ 0 := by rw [dist_comm, dist_eq_norm]; exact norm_ne_zero_iff.2 hCA
  have hBC : dist B C ≠ 0 := by
    rw [dist_comm, dist_eq_norm]
    intro h
    have := (hind (-1) 1 (by rw [show (-1 : ℝ) • (B - A) + (1 : ℝ) • (C - A) = C - B by module,
      norm_eq_zero.1 h])).2
    norm_num at this
  have h1t : |1 - t| ≠ 0 := abs_ne_zero.2 (sub_ne_zero.2 (Ne.symm hs1))
  rw [d1, d2, d3, d4, d5]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

private lemma pravi_kot_C : ∠ (1 : ℂ) 0 Complex.I = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]

private lemma sredina_1 : AffineMap.lineMap (1 : ℂ) (-1) (1 / 2 : ℝ) = 0 := by
  rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
  apply Complex.ext <;> norm_num

private lemma sredina_I : AffineMap.lineMap Complex.I (-Complex.I) (1 / 2 : ℝ) = 0 := by
  rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
  apply Complex.ext <;> norm_num

private lemma sekanta : AffineMap.lineMap (-1 : ℂ) (3 / 5 + 4 / 5 * Complex.I) (5 / 4 : ℝ) = 1 + Complex.I := by
  rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
  apply Complex.ext <;> norm_num

private lemma na_kroznici_1 : (1 : ℂ) ∈ (⟨0, 1⟩ : Sphere ℂ) := EuclideanGeometry.mem_sphere.2 (by simp)

private lemma na_kroznici_35 : (3 / 5 + 4 / 5 * Complex.I : ℂ) ∈ (⟨0, 1⟩ : Sphere ℂ) := by
  rw [EuclideanGeometry.mem_sphere, Complex.dist_eq, sub_zero, Complex.norm_def, Complex.normSq_apply]
  norm_num

private lemma tangenta_1 : (⟨0, 1⟩ : Sphere ℂ).IsTangentAt 1 line[ℝ, 1 + Complex.I, 1] := by
  rw [Sphere.isTangentAt_iff_dist_sq_eq_power na_kroznici_1, Sphere.power]
  simp only [Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  norm_num

private lemma tangenta_I : (⟨0, 1⟩ : Sphere ℂ).IsTangentAt Complex.I line[ℝ, 1 + Complex.I, Complex.I] := by
  rw [Sphere.isTangentAt_iff_dist_sq_eq_power (EuclideanGeometry.mem_sphere.2 (by simp)), Sphere.power]
  simp only [Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  norm_num

private lemma enakostranicni_C : dist (0 : ℂ) 1 = dist (1 : ℂ) (1 / 2 + √3 / 2 * Complex.I) ∧
    dist (1 : ℂ) (1 / 2 + √3 / 2 * Complex.I) = dist (1 / 2 + √3 / 2 * Complex.I) (0 : ℂ) := by
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  simp only [Complex.dist_eq, Complex.norm_def, Complex.normSq_apply]
  simp
  constructor
  · rw [eq_comm, Real.sqrt_eq_one]; ring_nf; nlinarith
  · congr 1; ring_nf

private lemma kot_C (z w : ℂ) :
    InnerProductGeometry.angle z w = Real.arccos ((z.re * w.re + z.im * w.im) / (‖z‖ * ‖w‖)) := by
  rw [InnerProductGeometry.angle]
  congr 2
  simp [Complex.inner]
  ring

private lemma norma_C (x y : ℝ) : ‖(x + y * Complex.I : ℂ)‖ = √(x ^ 2 + y ^ 2) := by
  rw [Complex.norm_def, Complex.normSq_apply]
  simp
  ring_nf

/-- Enakostranični trikotnik A = 0, B = 1, C = 1/2 + (√3/2)i, središče včrtane krožnice S = 1/2 + (√3/6)i:
∠SAB = π/6 = ∠CAB/2. -/
private lemma vcrtana_A : ∠ (1 / 2 + √3 / 6 * Complex.I : ℂ) 0 1 = ∠ (1 / 2 + √3 / 2 * Complex.I : ℂ) 0 1 / 2 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < √3 := by positivity
  have hS : ‖(1 / 2 + √3 / 6 * Complex.I : ℂ)‖ = √3 / 3 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    simp
    rw [Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    ring_nf
    rw [h3]
    norm_num
  have hC : ‖(1 / 2 + √3 / 2 * Complex.I : ℂ)‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    simp
    ring_nf
    rw [h3]
    norm_num
  rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero,
    sub_zero, kot_C, kot_C, hS, hC]
  simp
  have e1 : (2⁻¹ : ℝ) / (√3 / 3) = cos (π / 6) := by
    rw [cos_pi_div_six]
    field_simp
    nlinarith
  have e2 : (2⁻¹ : ℝ) = cos (π / 3) := by rw [cos_pi_div_three]; norm_num
  rw [e1, e2, arccos_cos (by positivity) (by linarith [pi_pos]), arccos_cos (by positivity) (by linarith [pi_pos])]
  ring

/-- Isti trikotnik pri oglišču B = 1: ∠SBA = π/6 = ∠CBA/2. -/
private lemma vcrtana_B : ∠ (1 / 2 + √3 / 6 * Complex.I : ℂ) 1 0 = ∠ (1 / 2 + √3 / 2 * Complex.I : ℂ) 1 0 / 2 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < √3 := by positivity
  rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
    show (1 / 2 + √3 / 6 * Complex.I : ℂ) - 1 = ((-1 / 2 : ℝ) + (√3 / 6 : ℝ) * Complex.I) by push_cast; ring,
    show (1 / 2 + √3 / 2 * Complex.I : ℂ) - 1 = ((-1 / 2 : ℝ) + (√3 / 2 : ℝ) * Complex.I) by push_cast; ring,
    show (0 : ℂ) - 1 = ((-1 : ℝ) + (0 : ℝ) * Complex.I) by push_cast; ring, kot_C, kot_C, norma_C, norma_C, norma_C]
  have hS : √((-1 / 2 : ℝ) ^ 2 + (√3 / 6) ^ 2) = √3 / 3 := by
    rw [Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    ring_nf
    rw [h3]
    norm_num
  have hC : √((-1 / 2 : ℝ) ^ 2 + (√3 / 2) ^ 2) = 1 := by
    rw [Real.sqrt_eq_one]
    ring_nf
    rw [h3]
    norm_num
  have hA : √((-1 : ℝ) ^ 2 + 0 ^ 2) = 1 := by norm_num
  rw [hS, hC, hA]
  simp
  rw [show -(-1 / 2 : ℝ) = 2⁻¹ by norm_num]
  have e1 : (2⁻¹ : ℝ) / (√3 / 3) = cos (π / 6) := by
    rw [cos_pi_div_six]
    field_simp
    nlinarith
  have e2 : (2⁻¹ : ℝ) = cos (π / 3) := by rw [cos_pi_div_three]; norm_num
  rw [e1, e2, arccos_cos (by positivity) (by linarith [pi_pos]), arccos_cos (by positivity) (by linarith [pi_pos])]
  ring

/-- Prostor ℝ³ za primer pravilne piramide: S = 0, A = e₁, B = e₂, vrh T = e₃. -/
private abbrev R3 := EuclideanSpace ℝ (Fin 3)

private lemma pravi_R3 (i j : Fin 3) (hij : i ≠ j) :
    ∠ (EuclideanSpace.single i (1 : ℝ) : R3) 0 (EuclideanSpace.single j 1) = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [EuclideanSpace.inner_single_left, hij]

private lemma razdalja_R3 (i j : Fin 3) :
    dist (0 : R3) (EuclideanSpace.single i 1) = dist (0 : R3) (EuclideanSpace.single j 1) := by
  simp [dist_eq_norm]

example := najdaljsa_tetiva (0 : ℂ) 1 zero_le_one
example := sovrsna_kota (1 : ℂ) (-1) Complex.I (-Complex.I) 0 (by
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero]
  exact InnerProductGeometry.angle_self_neg_of_ne_zero one_ne_zero) (by
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero]
  exact InnerProductGeometry.angle_self_neg_of_ne_zero Complex.I_ne_zero)
example := sokota (1 : ℂ) Complex.I (-1) 0 (by
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero]
  exact InnerProductGeometry.angle_self_neg_of_ne_zero one_ne_zero)
example := tetiva (0 : ℂ) 1 (-1) 1 (by simp) (by simp)
example := diagonali_paralelograma (0 : ℂ) 1 (1 + Complex.I) Complex.I (by ring)
example := diagonali_romba (0 : ℂ) 1 (1 + Complex.I) Complex.I 1 (by ring) (by simp) (by simp)
example := koti_paralelograma (0 : ℂ) 1 (1 + Complex.I) Complex.I (by ring)
example := koti_trapeza (0 : ℂ) 1 (1 + Complex.I) Complex.I 1 one_pos (by simp)
example := stozec (0 : ℂ) 1 Complex.I pravi_kot_C
example := projekcija_daljice (0 : ℂ) 1 Complex.I pravi_kot_C
example := piramida_rob (0 : R3) (EuclideanSpace.single 2 1) (EuclideanSpace.single 0 1) (EuclideanSpace.single 1 1)
  (dist (EuclideanSpace.single 0 1 : R3) (EuclideanSpace.single 1 1)) (pravi_R3 0 1 (by decide)) (razdalja_R3 0 1) rfl
  (pravi_R3 2 0 (by decide))
example := piramida_apotema (0 : ℂ) (1 - Complex.I) 1 Complex.I (dist (1 : ℂ) Complex.I) pravi_kot_C rfl (by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner, midpoint_eq_smul_add])
example := potenca_tetiv ⟨0, 1⟩ 1 (-1) Complex.I (-Complex.I) 0 na_kroznici_1 (EuclideanGeometry.mem_sphere.2 (by simp))
  (EuclideanGeometry.mem_sphere.2 (by simp)) (EuclideanGeometry.mem_sphere.2 (by simp))
  (by rw [← sredina_1]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _)
  (by rw [← sredina_I]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _)
example := potenca_znotraj ⟨0, 1⟩ 1 (-1) 0 na_kroznici_1
  (EuclideanGeometry.mem_sphere.2 (by simp))
  (by rw [← sredina_1]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _) (by simp)
example := tangentna_odseka ⟨0, 1⟩ 1 Complex.I (1 + Complex.I) tangenta_1 tangenta_I
example := tangenta_sekanta ⟨0, 1⟩ (-1) (3 / 5 + 4 / 5 * Complex.I) 1 (1 + Complex.I)
  (EuclideanGeometry.mem_sphere.2 (by simp)) na_kroznici_35
  (by rw [← sekanta]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _) tangenta_1
example := kot_pri_sredriscu_vcrtane (0 : ℂ) 1 (1 / 2 + √3 / 2 * Complex.I) (1 / 2 + √3 / 6 * Complex.I)
  (fun h => by simpa using congrArg Complex.re h) vcrtana_A vcrtana_B
example := izrek_o_vzporednicah (0 : ℂ) 1 Complex.I (0 + (1 / 2 : ℝ) • (1 - 0)) (0 + (1 / 2 : ℝ) • (Complex.I - 0))
  (1 / 2) (1 / 2) (1 / 2) (fun m n h => by
    have h1 := congrArg Complex.re h
    have h2 := congrArg Complex.im h
    simp at h1 h2
    exact ⟨h1, h2⟩) rfl rfl (by module) (by norm_num)
example := izrek_o_vzporednicah (0 : ℂ) 1 Complex.I (0 + (2 : ℝ) • (1 - 0)) (0 + (2 : ℝ) • (Complex.I - 0))
  2 2 2 (fun m n h => by
    have h1 := congrArg Complex.re h
    have h2 := congrArg Complex.im h
    simp at h1 h2
    exact ⟨h1, h2⟩) rfl rfl (by module) (by norm_num)
example := tezisce (0 : ℂ) 1 Complex.I
example := enakostranicni (0 : ℂ) 1 (1 / 2 + √3 / 2 * Complex.I) enakostranicni_C.1 enakostranicni_C.2
example := evklid_visinski (1 : ℂ) Complex.I 0 ((1 / 2 : ℝ) • (1 + Complex.I)) (1 / 2)
  (by intro h; simpa using congrArg Complex.re h) (by simp [Complex.inner]) (by module) (by
    simp [Complex.inner])

end Evklid.Generatorji.Obrazci7
