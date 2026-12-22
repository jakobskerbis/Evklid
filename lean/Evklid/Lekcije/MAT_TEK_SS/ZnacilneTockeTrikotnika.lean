/-
vir: content/lessons/MAT-TEK-SS/znacilne-tocke-trikotnika.md
sha256: a06ea7e1e762a1374124a1dc9630f5bcb00beccd8b469f251f24252861783bd3
Model: v splošnih trditvah je trikotnik `t : Affine.Triangle ℝ V` z oglišči A = t.points 0, B = t.points 1, C = t.points 2 v
realnem prostoru s skalarnim produktom V (ravnina je poseben primer), O = `circumcenter`, R = `circumradius`,
V = `orthocenter`, r = `inradius`, S = `incenter`, P = `volume`, T = (A + B + C)/3. Točka X leži na višini iz A, ko je
⟪X − A, B − C⟫ = 0, na simetrali stranice BC, ko je v `perpBisector B C`. Računi v koordinatnem sistemu so v ℝ × ℝ z
razdaljo `razd`. Enote (km, m, €) so izpuščene. Zgledi za izpolnljivost so trikotniki v ℂ. Trditve Primerov 3 in 4 so
dokazane za vsak trikotnik z danima R in |BC| (tudi če ni ostrokoten).
Ni v Leanu: zgodbe (skladišče, kokice, karton, fotokopiranje kot opis), risbe in simulacija; tabela lege točk (znotraj/zunaj) in
»onkraj C« pri topem kotu; da je S edina skupna točka simetral kotov (dokazano je, da leži na vseh treh); da je včrtani krog
največji krog v trikotniku; da S v raznostraničnem trikotniku ni na Eulerjevi premici; kot ∠BVC = 180° − α;
da pri R = 2r sovpadejo vse značilne točke; ponujeni odgovori kvizov.
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8
public import Evklid.Generatorji.Obrazci12

public section

namespace Evklid.Lekcije.MAT_TEK_SS.ZnacilneTockeTrikotnika

open EuclideanGeometry
open scoped InnerProductSpace

/-! ## Pomožno: trikotniki za izpolnljivost -/

/-- Pomožno: oglišča a, b, 0 v ℂ niso kolinearna, če je determinanta različna od 0.
pomozno -/
theorem neodvisna (a b : ℂ) (h : a.re * b.im - a.im * b.re ≠ 0) : AffineIndependent ℝ ![a, b, 0] := by
  rw [affineIndependent_iff_linearIndependent_vsub ℝ _ (2 : Fin 3), Fintype.linearIndependent_iff]
  intro g hg i
  have e : (Finset.univ : Finset {x : Fin 3 // x ≠ 2}) = {⟨0, by decide⟩, ⟨1, by decide⟩} := by
    decide
  rw [e, Finset.sum_pair (by decide)] at hg
  have hre := congrArg Complex.re hg
  have him := congrArg Complex.im hg
  simp at hre him
  have h0 : g ⟨0, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination b.im * hre - b.re * him
  have h1 : g ⟨1, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination a.re * him - a.im * hre
  obtain ⟨i, hi⟩ := i
  fin_cases i
  · exact (mul_eq_zero.1 h0).resolve_right h
  · exact (mul_eq_zero.1 h1).resolve_right h
  · exact absurd rfl hi

/-- Trikotnik v ℂ z oglišči A = a, B = b, C = 0. -/
noncomputable def trik (a b : ℂ) (h : a.re * b.im - a.im * b.re ≠ 0) : Affine.Triangle ℝ ℂ := ⟨![a, b, 0], neodvisna a b h⟩

/-- Pomožno: razdalja v ℂ iz koordinat.
pomozno -/
theorem razd_C (x y u v d : ℝ) (hd : 0 ≤ d) (h : (x - u) ^ 2 + (y - v) ^ 2 = d ^ 2) :
    dist (⟨x, y⟩ : ℂ) ⟨u, v⟩ = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

/-- Razdalja točk v koordinatnem sistemu. -/
noncomputable def razd (P Q : ℝ × ℝ) : ℝ := √((P.1 - Q.1) ^ 2 + (P.2 - Q.2) ^ 2)

/-- Pomožno: razdalji sta enaki natanko tedaj, ko sta enaka njuna kvadrata.
pomozno -/
theorem razd_enaki (P Q R S : ℝ × ℝ) : razd P Q = razd R S ↔
    (P.1 - Q.1) ^ 2 + (P.2 - Q.2) ^ 2 = (R.1 - S.1) ^ 2 + (R.2 - S.2) ^ 2 :=
  Real.sqrt_inj (by positivity) (by positivity)

section Splosno

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Pomožno: razpolovišče.
pomozno -/
theorem razp (B C : V) : midpoint ℝ B C = (1 / 2 : ℝ) • (B + C) := by
  rw [midpoint_eq_smul_add, invOf_eq_inv, one_div]

/-- Težišče trikotnika: (A + B + C)/3. -/
noncomputable def tez (t : Affine.Triangle ℝ V) : V := (1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2)

/-- Pomožno: Sylvester, V = A + B + C − 2·O.
pomozno -/
theorem visinska (t : Affine.Triangle ℝ V) :
    t.orthocenter = t.points 0 + t.points 1 + t.points 2 - (2 : ℝ) • t.circumcenter := by
  have h := t.orthocenter_vsub_circumcenter_eq_sum_vsub
  rw [Fin.sum_univ_three] at h
  simp only [vsub_eq_sub] at h
  rw [sub_eq_iff_eq_add.1 h]
  module

/-- Pomožno: V − T = 2·(T − O).
pomozno -/
theorem VT_TO (t : Affine.Triangle ℝ V) : t.orthocenter - tez t = (2 : ℝ) • (tez t - t.circumcenter) := by
  rw [visinska, tez]; module

/-- Pomožno: A − V = 2·(O − M_a).
pomozno -/
theorem AV_OM (t : Affine.Triangle ℝ V) :
    t.points 0 - t.orthocenter = (2 : ℝ) • (t.circumcenter - midpoint ℝ (t.points 1) (t.points 2)) := by
  rw [visinska, razp]; module

/-- Pomožno: |VT| = 2|TO|.
pomozno -/
theorem dVT (t : Affine.Triangle ℝ V) : dist t.orthocenter (tez t) = 2 * dist (tez t) t.circumcenter := by
  rw [dist_eq_norm, VT_TO, norm_smul, dist_eq_norm]; norm_num

/-- Pomožno: |AV| = 2|OM_a|.
pomozno -/
theorem dAV (t : Affine.Triangle ℝ V) :
    dist (t.points 0) t.orthocenter = 2 * dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) := by
  rw [dist_eq_norm, AV_OM, norm_smul, dist_eq_norm]; norm_num

/-- Pomožno: T leži med V in O.
pomozno -/
theorem T_med (t : Affine.Triangle ℝ V) : Wbtw ℝ t.orthocenter (tez t) t.circumcenter := by
  refine ⟨2 / 3, by norm_num, ?_⟩
  simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
  rw [visinska, tez]; module

/-- Pomožno: |OA| = |OB| = |OC| = R.
pomozno -/
theorem dO (t : Affine.Triangle ℝ V) (i : Fin 3) : dist t.circumcenter (t.points i) = t.circumradius := by
  rw [dist_comm]; exact t.dist_circumcenter_eq_circumradius i

/-- Pomožno: OM_a ⊥ BC.
pomozno -/
theorem OM_pravokotna (t : Affine.Triangle ℝ V) :
    ⟪t.circumcenter - midpoint ℝ (t.points 1) (t.points 2), t.points 2 - t.points 1⟫_ℝ = 0 := by
  have : t.circumcenter ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2) := by
    rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dO, dO]
  simpa using AffineSubspace.mem_perpBisector_iff_inner_eq_zero.1 this

/-- Pomožno: |OM_a|² = R² − (a/2)².
pomozno -/
theorem OM_sq (t : Affine.Triangle ℝ V) : dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) ^ 2 =
    t.circumradius ^ 2 - (dist (t.points 1) (t.points 2) / 2) ^ 2 := by
  have h := EuclideanGeometry.dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq
    t.circumcenter (t.points 1) (t.points 2)
  rw [dO, dO] at h
  linarith

/-- Pomožno: |OM_a| = √(R² − (a/2)²).
pomozno -/
theorem OM_koren (t : Affine.Triangle ℝ V) : dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) =
    √(t.circumradius ^ 2 - (dist (t.points 1) (t.points 2) / 2) ^ 2) := by
  rw [← OM_sq, Real.sqrt_sq dist_nonneg]

/-- Pomožno: pravi kot pri C, O je razpolovišče hipotenuze AB in R = c/2.
pomozno -/
theorem pravokotni_O (t : Affine.Triangle ℝ V) (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧
      t.circumradius = dist (t.points 0) (t.points 1) / 2 := by
  have hm : midpoint ℝ (t.points 0) (t.points 1) ∈ affineSpan ℝ (Set.range t.points) := by
    apply affineSpan_pair_le_of_mem_of_mem (mem_affineSpan ℝ (Set.mem_range_self 0))
      (mem_affineSpan ℝ (Set.mem_range_self 1))
    exact AffineMap.lineMap_mem_affineSpan_pair _ _ _
  have hC : dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 := by
    have h1 := EuclideanGeometry.dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq
      (t.points 2) (t.points 0) (t.points 1)
    have h2 : dist (t.points 0) (t.points 1) ^ 2 =
        dist (t.points 2) (t.points 0) ^ 2 + dist (t.points 2) (t.points 1) ^ 2 := by
      rw [dist_comm (t.points 2), dist_comm (t.points 2), dist_eq_norm, dist_eq_norm, dist_eq_norm,
        show t.points 0 - t.points 1 = (t.points 0 - t.points 2) - (t.points 1 - t.points 2) by abel,
        @norm_sub_sq_real, h]
      ring
    have h3 : dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) ^ 2 =
        (dist (t.points 0) (t.points 1) / 2) ^ 2 := by linarith
    exact (sq_eq_sq₀ dist_nonneg (by positivity)).1 h3
  have hd : ∀ i, dist (t.points i) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 := by
    intro i
    fin_cases i
    · simp [dist_left_midpoint]; ring
    · simp [dist_right_midpoint]; ring
    · exact hC
  exact ⟨(t.eq_circumcenter_of_dist_eq hm hd).symm, (t.eq_circumradius_of_dist_eq hm hd).symm⟩

end Splosno

/-- Pomožno: pravokotni trikotnik A = pi, B = q, C = 0: a = |BC| = q, b = |CA| = p in R = h/2 (h hipotenuza).
pomozno -/
theorem pravokotni_zgled (p q h : ℝ) (hp : 0 < p) (hq : 0 < q) (hh : 0 ≤ h) (e : p ^ 2 + q ^ 2 = h ^ 2)
    (hn : (⟨0, p⟩ : ℂ).re * (⟨q, 0⟩ : ℂ).im - (⟨0, p⟩ : ℂ).im * (⟨q, 0⟩ : ℂ).re ≠ 0) :
    dist ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 1) ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 2) = q ∧
      dist ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 2) ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 0) = p ∧
      dist ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 0) ((trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 1) = h ∧
      ⟪(trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 0 - (trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 2,
        (trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 1 - (trik ⟨0, p⟩ ⟨q, 0⟩ hn).points 2⟫_ℝ = 0 ∧
      (trik ⟨0, p⟩ ⟨q, 0⟩ hn).circumradius = h / 2 := by
  have h1 : dist (⟨0, p⟩ : ℂ) ⟨q, 0⟩ = h := razd_C _ _ _ _ _ hh (by rw [← e]; ring)
  have h2 : ⟪(⟨0, p⟩ : ℂ) - 0, (⟨q, 0⟩ : ℂ) - 0⟫_ℝ = 0 := by simp [Complex.inner]
  refine ⟨razd_C _ _ 0 0 _ hq.le (by ring), razd_C 0 0 _ _ _ hp.le (by ring), h1, h2, ?_⟩
  rw [(pravokotni_O _ h2).2]
  exact congrArg (· / 2) h1

/-! ## Razlaga 1: en primer do konca -/

/-- Razlaga 1: simetrala AB je x = 4; |OA| = |OC| je enačba x² + y² = (x − 2)² + (y − 6)², torej x + 3y = 10; skupaj O(4; 2);
razdalja do vsake trgovine je √20 ≈ 4,47.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#skladisce
besedilo: »Pogoj $|OA| = |OC|$ zapišemo s kvadrati razdalj: $x^2 + y^2 = (x - 2)^2 + (y - 6)^2$. Po krajšanju ostane enačba $x + 3y = 10$. Pri $x = 4$ dobimo $y = 2$. Skladišče stoji v $O(4; 2)$, do vsake trgovine je $\sqrt{4^2 + 2^2} = \sqrt{20} \approx 4{,}47$ km.« -/
theorem skladisce :
    (∀ x y : ℝ, (razd (x, y) (0, 0) = razd (x, y) (8, 0) ↔ x = 4) ∧
      (razd (x, y) (0, 0) = razd (x, y) (2, 6) ↔ x ^ 2 + y ^ 2 = (x - 2) ^ 2 + (y - 6) ^ 2) ∧
      (x ^ 2 + y ^ 2 = (x - 2) ^ 2 + (y - 6) ^ 2 ↔ x + 3 * y = 10) ∧
      (razd (x, y) (0, 0) = razd (x, y) (8, 0) ∧ razd (x, y) (0, 0) = razd (x, y) (2, 6) ↔ x = 4 ∧ y = 2)) ∧
    razd (4, 2) (0, 0) = √(4 ^ 2 + 2 ^ 2) ∧ razd (4, 2) (8, 0) = √(4 ^ 2 + 2 ^ 2) ∧
    razd (4, 2) (2, 6) = √(4 ^ 2 + 2 ^ 2) ∧ √((4 : ℝ) ^ 2 + 2 ^ 2) = √20 ∧ |√(20 : ℝ) - 4.47| < 0.005 := by
  have e1 : ∀ x y : ℝ, razd (x, y) (0, 0) = razd (x, y) (8, 0) ↔ x = 4 := by
    intro x y
    rw [razd_enaki]
    constructor <;> intro h
    · simp only at h; linarith
    · subst h; norm_num
  have e2 : ∀ x y : ℝ, razd (x, y) (0, 0) = razd (x, y) (2, 6) ↔ x ^ 2 + y ^ 2 = (x - 2) ^ 2 + (y - 6) ^ 2 := by
    intro x y; rw [razd_enaki]; simp
  have e3 : ∀ x y : ℝ, x ^ 2 + y ^ 2 = (x - 2) ^ 2 + (y - 6) ^ 2 ↔ x + 3 * y = 10 :=
    fun x y => ⟨fun h => by linarith, fun h => by linear_combination 4 * h⟩
  refine ⟨fun x y => ⟨e1 x y, e2 x y, e3 x y, ?_⟩, ?_, ?_, ?_, by norm_num, ?_⟩
  · rw [e1, e2, e3]
    constructor
    · rintro ⟨rfl, h⟩; exact ⟨rfl, by linarith⟩
    · rintro ⟨rfl, rfl⟩; norm_num
  · simp [razd]
  · simp only [razd]; congr 1; norm_num
  · simp only [razd]; congr 1; norm_num
  · have h1 : (4.465 : ℝ) < √20 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √(20 : ℝ) < 4.475 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

/-- Razlaga 1, premisli: za trgovine A(0; 0), B(8; 0), C(2; 6) že pogoja |OA| = |OB| in |OA| = |OC| določata eno samo točko.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#dva-pogoja
besedilo: »Točko $O$ sta določila le pogoja $|OA| = |OB|$ in $|OA| = |OC|$.« -/
theorem dva_pogoja : ∃! O : ℝ × ℝ, razd O (0, 0) = razd O (8, 0) ∧ razd O (0, 0) = razd O (2, 6) := by
  refine ⟨(4, 2), ((skladisce.1 4 2).2.2.2).2 ⟨rfl, rfl⟩, ?_⟩
  rintro ⟨x, y⟩ h
  obtain ⟨rfl, rfl⟩ := ((skladisce.1 x y).2.2.2).1 h
  rfl

section Splosno2

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga 1, premisli: iz |OA| = |OB| in |OA| = |OC| sledi |OB| = |OC|, to pa natanko pomeni, da O leži na simetrali BC.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#tretja-simetrala
besedilo: »Iz obeh pogojev sledi $|OB| = |OA| = |OC|$, torej $|OB| = |OC|$. To pa natanko pomeni, da $O$ leži na simetrali $BC$. Tretja premica gre skozi presečišče prvih dveh sama od sebe.« -/
theorem tretja_simetrala (A B C O : V) (h1 : dist O A = dist O B) (h2 : dist O A = dist O C) :
    dist O B = dist O A ∧ dist O A = dist O C ∧ dist O B = dist O C ∧
      (dist O B = dist O C ↔ O ∈ AffineSubspace.perpBisector B C) ∧ O ∈ AffineSubspace.perpBisector B C :=
  ⟨h1.symm, h2, h1.symm.trans h2, AffineSubspace.mem_perpBisector_iff_dist_eq.symm,
    AffineSubspace.mem_perpBisector_iff_dist_eq.2 (h1.symm.trans h2)⟩

example := tretja_simetrala (⟨0, 0⟩ : ℂ) ⟨8, 0⟩ ⟨2, 6⟩ ⟨4, 2⟩ (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

end Splosno2

/-- Razlaga 1: težišče trikotnika A(0; 0), B(8; 0), C(2; 6): edina skupna točka težiščnic iz A in B (razpolovišči (5; 3) in (1; 3)).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#tezisce-primer
besedilo: »ima za koordinati povprečji koordinat oglišč: $T\left(\frac{10}{3}; 2\right)$, saj je $\frac{0 + 8 + 2}{3} = \frac{10}{3}$ in $\frac{0 + 0 + 6}{3} = 2$.« -/
theorem tezisce_primer : (0 + 8 + 2 : ℝ) / 3 = 10 / 3 ∧ (0 + 0 + 6 : ℝ) / 3 = 2 ∧
    midpoint ℝ ((8, 0) : ℝ × ℝ) (2, 6) = (5, 3) ∧ midpoint ℝ ((0, 0) : ℝ × ℝ) (2, 6) = (1, 3) ∧
    ∀ X : ℝ × ℝ, (∃ s : ℝ, X = (0 + s * (5 - 0), 0 + s * (3 - 0))) ∧ (∃ s : ℝ, X = (8 + s * (1 - 8), 0 + s * (3 - 0))) ↔
      X = (10 / 3, 2) := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [midpoint_eq_smul_add]; ext <;> simp <;> norm_num
  · rw [midpoint_eq_smul_add]; ext <;> norm_num
  · rintro ⟨x, y⟩
    simp only [Prod.mk.injEq]
    constructor
    · rintro ⟨⟨s, h1, h2⟩, u, h3, h4⟩
      have : s = 2 / 3 := by linarith
      subst this
      constructor <;> linarith
    · rintro ⟨rfl, rfl⟩
      exact ⟨⟨2 / 3, by norm_num, by norm_num⟩, 2 / 3, by norm_num, by norm_num⟩

/-- Razlaga 1: višina iz C (pravokotna na AB = (8; 0)) je x = 2, smer BC je (−6; 6), nanjo je pravokotna (1; 1), višina iz A je
y = x; sekata se v V(2; 2).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#visinska-primer
besedilo: »Višina iz $C$ je navpična premica $x = 2$. Stranica $BC$ ima smer $(-6; 6)$, pravokotna nanjo je smer $(1; 1)$, zato je višina iz $A$ premica $y = x$. Sekata se v **višinski točki** (ortocentru) $V(2; 2)$.« -/
theorem visinska_primer : ((2, 6) : ℝ × ℝ) - (8, 0) = (-6, 6) ∧ (1 : ℝ) * (-6) + 1 * 6 = 0 ∧
    ∀ x y : ℝ, ((x - 2) * (8 - 0) + (y - 6) * (0 - 0) = 0 ↔ x = 2) ∧
      ((x - 0) * (-6) + (y - 0) * 6 = 0 ↔ y = x) ∧ (x = 2 ∧ y = x ↔ (x, y) = ((2, 2) : ℝ × ℝ)) := by
  refine ⟨by ext <;> norm_num, by norm_num, fun x y => ⟨?_, ?_, ?_⟩⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · rw [Prod.mk.injEq]
    constructor
    · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩

/-- Razlaga 1: V(2; 2), T(10/3; 2), O(4; 2) so na premici y = 2, T je med V in O, |VT| = 4/3, |TO| = 2/3, |VT| = 2|TO|.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#presenecenje
besedilo: »vse tri točke imajo drugo koordinato $2$, torej ležijo na isti premici. Še več, $|VT| = \frac{10}{3} - 2 = \frac{4}{3}$ in $|TO| = 4 - \frac{10}{3} = \frac{2}{3}$, zato je $T$ med $V$ in $O$ ter $|VT| = 2\,|TO|$.« -/
theorem presenecenje : Collinear ℝ {((2, 2) : ℝ × ℝ), (10 / 3, 2), (4, 2)} ∧
    razd (2, 2) (10 / 3, 2) = 10 / 3 - 2 ∧ (10 / 3 - 2 : ℝ) = 4 / 3 ∧
    razd (10 / 3, 2) (4, 2) = 4 - 10 / 3 ∧ (4 - 10 / 3 : ℝ) = 2 / 3 ∧
    Wbtw ℝ ((2, 2) : ℝ × ℝ) (10 / 3, 2) (4, 2) ∧ razd (2, 2) (10 / 3, 2) = 2 * razd (10 / 3, 2) (4, 2) := by
  have h1 : razd (2, 2) (10 / 3, 2) = 10 / 3 - 2 := by
    simp only [razd]; rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num
  have h2 : razd (10 / 3, 2) (4, 2) = 4 - 10 / 3 := by
    simp only [razd]; rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num
  have h3 : Wbtw ℝ ((2, 2) : ℝ × ℝ) (10 / 3, 2) (4, 2) := by
    refine ⟨2 / 3, by norm_num, ?_⟩
    ext <;> simp [AffineMap.lineMap_apply]
    norm_num
  exact ⟨h3.collinear, h1, by norm_num, h2, by norm_num, h3, by rw [h1, h2]; norm_num⟩

/-! ## Razlaga 2: posplošitev -/

section Splosno3

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga 2, simetrale stranic: O je enako oddaljen od vseh oglišč.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#ocrtana
besedilo: »$$|OA| = |OB| = |OC| = R$$« -/
theorem ocrtana (t : Affine.Triangle ℝ V) : dist t.circumcenter (t.points 0) = dist t.circumcenter (t.points 1) ∧
    dist t.circumcenter (t.points 1) = dist t.circumcenter (t.points 2) ∧
    dist t.circumcenter (t.points 2) = t.circumradius := by
  rw [dO, dO, dO]
  exact ⟨rfl, rfl, rfl⟩

example := ocrtana (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2, simetrale stranic: O leži na vseh treh simetralah in je edina točka ravnine trikotnika, enako oddaljena od oglišč
(že dva pogoja |XA| = |XB|, |XA| = |XC| dasta X = O).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#o-enolicen
besedilo: »simetrale se sekajo v točki $O$, ki je enako oddaljena od vseh oglišč.« -/
theorem O_enolicen (t : Affine.Triangle ℝ V) :
    (t.circumcenter ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1) ∧
      t.circumcenter ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2) ∧
      t.circumcenter ∈ AffineSubspace.perpBisector (t.points 2) (t.points 0)) ∧
    ∀ X ∈ affineSpan ℝ (Set.range t.points), X ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1) →
      X ∈ AffineSubspace.perpBisector (t.points 0) (t.points 2) → X = t.circumcenter := by
  simp only [AffineSubspace.mem_perpBisector_iff_dist_eq]
  refine ⟨⟨by rw [dO, dO], by rw [dO, dO], by rw [dO, dO]⟩, fun X hX h1 h2 => ?_⟩
  refine t.eq_circumcenter_of_dist_eq hX (r := dist X (t.points 0)) (fun i => ?_)
  rw [dist_comm]
  fin_cases i
  · rfl
  · exact h1.symm
  · exact h2.symm

example := O_enolicen (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2, simetrale kotov: S (`incenter`) leži na simetralah vseh treh kotov (vsak kot razdeli na enaka dela, polovici kota) in
je od nosilk vseh treh stranic oddaljen r.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#simetrale-kotov
besedilo: »Enak razmislek kot zgoraj da presečišče $S$, enako oddaljeno od vseh stranic: to je središče **včrtane krožnice** s polmerom $r$.« -/
theorem simetrale_kotov (t : Affine.Triangle ℝ V) :
    (∠ (t.points 1) (t.points 0) t.incenter = ∠ t.incenter (t.points 0) (t.points 2) ∧
      ∠ (t.points 2) (t.points 1) t.incenter = ∠ t.incenter (t.points 1) (t.points 0) ∧
      ∠ (t.points 0) (t.points 2) t.incenter = ∠ t.incenter (t.points 2) (t.points 1)) ∧
    (∠ (t.points 1) (t.points 0) t.incenter = ∠ (t.points 1) (t.points 0) (t.points 2) / 2 ∧
      ∠ (t.points 2) (t.points 1) t.incenter = ∠ (t.points 2) (t.points 1) (t.points 0) / 2 ∧
      ∠ (t.points 0) (t.points 2) t.incenter = ∠ (t.points 0) (t.points 2) (t.points 1) / 2) ∧
    ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius :=
  ⟨⟨t.angle_incenter (by decide) (by decide) (by decide), t.angle_incenter (by decide) (by decide) (by decide),
    t.angle_incenter (by decide) (by decide) (by decide)⟩,
    ⟨t.angle_incenter_eq_angle_div_two (by decide) (by decide) (by decide),
    t.angle_incenter_eq_angle_div_two (by decide) (by decide) (by decide),
    t.angle_incenter_eq_angle_div_two (by decide) (by decide) (by decide)⟩, fun i => t.dist_incenter i⟩

example := simetrale_kotov (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Pomožno: pri |CA| = |CB| je S na simetrali stranice AB.
pomozno -/
theorem enakokraki_S (t : Affine.Triangle ℝ V) (h : dist (t.points 2) (t.points 0) = dist (t.points 2) (t.points 1)) :
    t.incenter ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1) := by
  have ha := (simetrale_kotov t).1.2.2
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq]
  have h1 := EuclideanGeometry.law_cos (t.points 0) (t.points 2) t.incenter
  have h2 := EuclideanGeometry.law_cos t.incenter (t.points 2) (t.points 1)
  rw [ha, dist_comm (t.points 0) (t.points 2), h] at h1
  rw [dist_comm (t.points 1) (t.points 2)] at h2
  have h3 : dist t.incenter (t.points 0) ^ 2 = dist t.incenter (t.points 1) ^ 2 := by
    rw [dist_comm t.incenter (t.points 0)]; linarith
  exact (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 h3


/-- Razlaga 2, simetrale kotov: P = r·s, s = (a + b + c)/2.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#p-rs
besedilo: »$$P = r \cdot s, \quad s = \frac{a + b + c}{2}$$« -/
theorem P_rs (t : Affine.Triangle ℝ V) (a b c s : ℝ) (ha : a = dist (t.points 1) (t.points 2))
    (hb : b = dist (t.points 2) (t.points 0)) (hc : c = dist (t.points 0) (t.points 1)) (hs : s = (a + b + c) / 2) :
    t.volume = t.inradius * s := by
  subst hs ha hb hc
  exact Evklid.Generatorji.Obrazci12.ploscina_vcrtana t

example := P_rs (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)) _ _ _ _ rfl rfl rfl rfl

/-- Razlaga 2, težiščnice: srednjica M_aM_b je vzporedna z AB in pol krajša; težiščnici AM_a in BM_b se sekata natanko v T, enako
AM_a in CM_c; |AT| = 2|TM_a|. Trikotnik ni izrojen: B − A in C − A sta linearno neodvisna.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#teziscnice
besedilo: »Srednjica $M_aM_b$ je vzporedna z $AB$ in pol krajša. Trikotnika $TAB$ in $TM_aM_b$ sta zato podobna v razmerju $2 : 1$, torej $|AT| = 2\,|TM_a|$. Enak razmislek za $AM_a$ in $CM_c$ da presečišče, ki prav tako deli $AM_a$ v razmerju $2 : 1$, torej je to ista točka $T$.« -/
theorem teziscnice (A B C : V) (h : LinearIndependent ℝ ![B - A, C - A]) :
    midpoint ℝ C A - midpoint ℝ B C = (-(1 / 2) : ℝ) • (B - A) ∧
    dist (midpoint ℝ B C) (midpoint ℝ C A) = dist A B / 2 ∧
    (∀ X : V, (∃ s : ℝ, X = A + s • (midpoint ℝ B C - A)) ∧ (∃ s : ℝ, X = B + s • (midpoint ℝ C A - B)) ↔
      X = (1 / 3 : ℝ) • (A + B + C)) ∧
    (∀ X : V, (∃ s : ℝ, X = A + s • (midpoint ℝ B C - A)) ∧ (∃ s : ℝ, X = C + s • (midpoint ℝ A B - C)) ↔
      X = (1 / 3 : ℝ) • (A + B + C)) ∧
    dist A ((1 / 3 : ℝ) • (A + B + C)) = 2 * dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ B C) ∧
    dist B ((1 / 3 : ℝ) • (A + B + C)) = 2 * dist ((1 / 3 : ℝ) • (A + B + C)) (midpoint ℝ C A) ∧
    dist A B = 2 * dist (midpoint ℝ B C) (midpoint ℝ C A) := by
  have hp := LinearIndependent.pair_iff.1 h
  have hd : dist (midpoint ℝ B C) (midpoint ℝ C A) = dist A B / 2 := by
    rw [razp, razp, dist_eq_norm, dist_comm A B, dist_eq_norm,
      show (1 / 2 : ℝ) • (B + C) - (1 / 2 : ℝ) • (C + A) = (1 / 2 : ℝ) • (B - A) by module, norm_smul]
    norm_num; ring
  refine ⟨by rw [razp, razp]; module, hd, fun X => ⟨?_, ?_⟩, fun X => ⟨?_, ?_⟩, ?_, ?_, by rw [hd]; ring⟩
  · rintro ⟨⟨s, rfl⟩, u, hu⟩
    rw [razp, razp] at hu
    have h0 : (s / 2 - 1 + u) • (B - A) + (s / 2 - u / 2) • (C - A) = 0 := by
      rw [← sub_eq_zero] at hu
      rw [← hu]; module
    obtain ⟨h1, h2⟩ := hp _ _ h0
    have : s = 2 / 3 := by linarith
    subst this
    rw [razp]; module
  · rintro rfl
    exact ⟨⟨2 / 3, by rw [razp]; module⟩, 2 / 3, by rw [razp]; module⟩
  · rintro ⟨⟨s, rfl⟩, u, hu⟩
    rw [razp, razp] at hu
    have h0 : (s / 2 - u / 2) • (B - A) + (s / 2 - 1 + u) • (C - A) = 0 := by
      rw [← sub_eq_zero] at hu
      rw [← hu]; module
    obtain ⟨h1, h2⟩ := hp _ _ h0
    have : s = 2 / 3 := by linarith
    subst this
    rw [razp]; module
  · rintro rfl
    exact ⟨⟨2 / 3, by rw [razp]; module⟩, 2 / 3, by rw [razp]; module⟩
  · rw [dist_eq_norm, dist_eq_norm, razp, show A - (1 / 3 : ℝ) • (A + B + C) =
      (2 : ℝ) • ((1 / 3 : ℝ) • (A + B + C) - (1 / 2 : ℝ) • (B + C)) by module, norm_smul]
    norm_num
  · rw [dist_eq_norm, dist_eq_norm, razp, show B - (1 / 3 : ℝ) • (A + B + C) =
      (2 : ℝ) • ((1 / 3 : ℝ) • (A + B + C) - (1 / 2 : ℝ) • (C + A)) by module, norm_smul]
    norm_num

/-- Pomožno: 1 in i sta linearno neodvisna (zgled neizrojenega trikotnika 0, 1, i).
pomozno -/
theorem neodvisna_1_i : LinearIndependent ℝ ![(1 : ℂ) - 0, Complex.I - 0] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp at h1 h2
  exact ⟨h1, h2⟩

example := teziscnice (0 : ℂ) 1 Complex.I neodvisna_1_i

/-- Razlaga 2: koordinati težišča sta povprečji koordinat oglišč; T leži na vseh treh težiščnicah (dve tretjini od oglišča).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#tezisce
besedilo: »$$T = \left(\frac{x_A + x_B + x_C}{3};\ \frac{y_A + y_B + y_C}{3}\right)$$« -/
theorem tezisce (xA yA xB yB xC yC : ℝ) :
    let A : ℝ × ℝ := (xA, yA)
    let B : ℝ × ℝ := (xB, yB)
    let C : ℝ × ℝ := (xC, yC)
    let T : ℝ × ℝ := ((xA + xB + xC) / 3, (yA + yB + yC) / 3)
    T = A + (2 / 3 : ℝ) • (midpoint ℝ B C - A) ∧ T = B + (2 / 3 : ℝ) • (midpoint ℝ C A - B) ∧
      T = C + (2 / 3 : ℝ) • (midpoint ℝ A B - C) := by
  simp only [midpoint_eq_smul_add, invOf_eq_inv]
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp <;> ring

/-- Razlaga 2, višine: v večjem trikotniku z oglišči A₁ = B + C − A, B₁ = C + A − B, C₁ = A + B − C so A, B, C razpolovišča
stranic; višine ABC so simetrale stranic večjega trikotnika; tretja gre skozi presečišče prvih dveh, skupna točka je V.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#visine
besedilo: »Višine trikotnika $ABC$ so torej simetrale stranic večjega trikotnika, te pa se sekajo v eni točki.« -/
theorem visine (t : Affine.Triangle ℝ V) :
    let A := t.points 0
    let B := t.points 1
    let C := t.points 2
    midpoint ℝ (C + A - B) (A + B - C) = A ∧ midpoint ℝ (A + B - C) (B + C - A) = B ∧
    midpoint ℝ (B + C - A) (C + A - B) = C ∧
    (∀ X, X ∈ AffineSubspace.perpBisector (C + A - B) (A + B - C) ↔ ⟪X - A, B - C⟫_ℝ = 0) ∧
    (∀ X, X ∈ AffineSubspace.perpBisector (A + B - C) (B + C - A) ↔ ⟪X - B, C - A⟫_ℝ = 0) ∧
    (∀ X, X ∈ AffineSubspace.perpBisector (B + C - A) (C + A - B) ↔ ⟪X - C, A - B⟫_ℝ = 0) ∧
    ⟪t.orthocenter - A, B - C⟫_ℝ = 0 ∧ ⟪t.orthocenter - B, C - A⟫_ℝ = 0 ∧ ⟪t.orthocenter - C, A - B⟫_ℝ = 0 ∧
    ∀ X, ⟪X - A, B - C⟫_ℝ = 0 → ⟪X - B, C - A⟫_ℝ = 0 → ⟪X - C, A - B⟫_ℝ = 0 := by
  intro A B C
  have key : ∀ A B C X : V, X ∈ AffineSubspace.perpBisector (C + A - B) (A + B - C) ↔ ⟪X - A, B - C⟫_ℝ = 0 := by
    intro A B C X
    rw [AffineSubspace.mem_perpBisector_iff_inner_eq_zero, vsub_eq_sub, vsub_eq_sub, razp,
      show X - (1 / 2 : ℝ) • (C + A - B + (A + B - C)) = X - A by module,
      show A + B - C - (C + A - B) = (2 : ℝ) • (B - C) by module, real_inner_smul_right]
    simp
  have hv : ∀ i j : Fin 3, ∀ X Y : V, X - Y = (t.points i - t.circumcenter) + (t.points j - t.circumcenter) →
      ⟪X - Y, t.points i - t.points j⟫_ℝ = 0 := by
    intro i j X Y h
    rw [h, show t.points i - t.points j = (t.points i - t.circumcenter) - (t.points j - t.circumcenter) by abel,
      real_inner_add_sub_eq_zero_iff, ← dist_eq_norm, ← dist_eq_norm]
    rw [t.dist_circumcenter_eq_circumradius, t.dist_circumcenter_eq_circumradius]
  refine ⟨by rw [razp]; module, by rw [razp]; module, by rw [razp]; module, key A B C, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro X; exact key B C A X
  · intro X; exact key C A B X
  · exact hv 1 2 _ _ (by rw [visinska]; module)
  · exact hv 2 0 _ _ (by rw [visinska]; module)
  · exact hv 0 1 _ _ (by rw [visinska]; module)
  · intro X h1 h2
    simp only [inner_sub_left, inner_sub_right] at *
    linarith [real_inner_comm A B, real_inner_comm B C, real_inner_comm A C]

example := visine (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2, Eulerjeva premica: razteg s središčem T in koeficientom −1/2 preslika A, B, C v M_a, M_b, M_c in V v O.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#razteg
besedilo: »**središčni razteg** s središčem $T$ in koeficientom $-\frac{1}{2}$ preslika $A$ v $M_a$, $B$ v $M_b$ in $C$ v $M_c$« -/
theorem razteg (t : Affine.Triangle ℝ V) :
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) (t.points 0) = midpoint ℝ (t.points 1) (t.points 2) ∧
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) (t.points 1) = midpoint ℝ (t.points 2) (t.points 0) ∧
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) (t.points 2) = midpoint ℝ (t.points 0) (t.points 1) ∧
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) t.orthocenter = t.circumcenter := by
  simp only [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, razp, visinska, tez]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> module

example := razteg (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2, Eulerjeva premica: V, T, O so kolinearne, T je med V in O, |VT| = 2|TO|.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#euler-premica
besedilo: »$T$ je med njima in velja $$|VT| = 2\,|TO|$$« -/
theorem euler_premica (t : Affine.Triangle ℝ V) : Collinear ℝ {t.orthocenter, tez t, t.circumcenter} ∧
    Wbtw ℝ t.orthocenter (tez t) t.circumcenter ∧ dist t.orthocenter (tez t) = 2 * dist (tez t) t.circumcenter :=
  ⟨(T_med t).collinear, T_med t, dVT t⟩

example := euler_premica (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2: |AV| = 2|OM_a|.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#av-om
besedilo: »$$|AV| = 2\,|OM_a|$$« -/
theorem av_om (t : Affine.Triangle ℝ V) :
    dist (t.points 0) t.orthocenter = 2 * dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) := dAV t

example := av_om (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Razlaga 2, premisli: v trikotniku z |CA| = |CB| ležijo C, O, V, T in S na simetrali stranice AB; ta je višina iz C, gre skozi razpolovišče AB in
razpolavlja kot pri C.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#enakokraki
besedilo: »Os je hkrati simetrala stranice $AB$, višina, težiščnica in simetrala kota pri $C$, zato so na njej $O$, $V$, $T$ in tudi $S$.« -/
theorem enakokraki (t : Affine.Triangle ℝ V) (h : dist (t.points 2) (t.points 0) = dist (t.points 2) (t.points 1)) :
    let s := AffineSubspace.perpBisector (t.points 0) (t.points 1)
    t.points 2 ∈ s ∧ midpoint ℝ (t.points 0) (t.points 1) ∈ s ∧ t.circumcenter ∈ s ∧ tez t ∈ s ∧ t.orthocenter ∈ s ∧
      (∀ X, X ∈ s ↔ ⟪X - t.points 2, t.points 1 - t.points 0⟫_ℝ = 0) ∧
      t.incenter ∈ s ∧ ∀ X ∈ s, ∠ (t.points 0) (t.points 2) X = ∠ X (t.points 2) (t.points 1) := by
  intro s
  have hC : t.points 2 ∈ s := AffineSubspace.mem_perpBisector_iff_dist_eq.2 h
  have hO : t.circumcenter ∈ s := AffineSubspace.mem_perpBisector_iff_dist_eq.2 (by rw [dO, dO])
  have hm : ∀ X, X ∈ s ↔ ⟪X - midpoint ℝ (t.points 0) (t.points 1), t.points 1 - t.points 0⟫_ℝ = 0 := fun X => by
    simpa using AffineSubspace.mem_perpBisector_iff_inner_eq_zero (c := X) (p₁ := t.points 0) (p₂ := t.points 1)
  have hC' := (hm _).1 hC
  have hO' := (hm _).1 hO
  have hall : ∀ X, X ∈ s ↔ ⟪X - t.points 2, t.points 1 - t.points 0⟫_ℝ = 0 := by
    intro X
    rw [hm, show X - midpoint ℝ (t.points 0) (t.points 1) = (X - t.points 2) +
      (t.points 2 - midpoint ℝ (t.points 0) (t.points 1)) by abel, inner_add_left, hC', add_zero]
  refine ⟨hC, AffineSubspace.midpoint_mem_perpBisector _ _, hO, ?_, ?_, hall, enakokraki_S t h, fun X hX => ?_⟩
  · rw [hm, show tez t - midpoint ℝ (t.points 0) (t.points 1) =
      (1 / 3 : ℝ) • (t.points 2 - midpoint ℝ (t.points 0) (t.points 1)) by rw [tez, razp]; module,
      real_inner_smul_left, hC', mul_zero]
  · rw [hm, show t.orthocenter - midpoint ℝ (t.points 0) (t.points 1) =
      (t.points 2 - midpoint ℝ (t.points 0) (t.points 1)) -
        (2 : ℝ) • (t.circumcenter - midpoint ℝ (t.points 0) (t.points 1)) by rw [visinska, razp]; module,
      inner_sub_left, real_inner_smul_left, hC', hO']
    simp
  · rw [EuclideanGeometry.angle_comm X, EuclideanGeometry.angle, EuclideanGeometry.angle, InnerProductGeometry.angle,
      InnerProductGeometry.angle]
    have e0 : dist (t.points 0) (t.points 2) = dist (t.points 1) (t.points 2) := by
      rw [dist_comm, h, dist_comm]
    have e1 : ⟪t.points 0 -ᵥ t.points 2, X -ᵥ t.points 2⟫_ℝ = ⟪t.points 1 -ᵥ t.points 2, X -ᵥ t.points 2⟫_ℝ := by
      have := (hall X).1 hX
      rw [real_inner_comm, ← sub_eq_zero, ← neg_eq_zero, ← this, real_inner_comm (X -ᵥ t.points 2) (t.points 1 -ᵥ _)]
      simp only [vsub_eq_sub, inner_sub_left, inner_sub_right]
      ring
    rw [e1, ← dist_eq_norm_vsub, ← dist_eq_norm_vsub V (t.points 1), e0]

example := enakokraki (trik 1 Complex.I (by norm_num)) (by simp [trik])

/-! ## Primer 1 -/

/-- Pomožno: pravi kot kot skalarni produkt in kot kot π/2.
pomozno -/
theorem kot_C (t : Affine.Triangle ℝ V) (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    ∠ (t.points 1) (t.points 2) (t.points 0) = Real.pi / 2 := by
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two,
    real_inner_comm]
  exact h

/-- Pomožno: trikotnik s stranicami 60, 80, 100 in pravim kotom pri C.
pomozno -/
theorem prica_sto : dist ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 1) ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 2) = 60 ∧
    dist ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 2) ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 0) = 80 ∧
    dist ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 0) ((trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 1) = 100 ∧
    ⟪(trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 0 - (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 2,
      (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 1 - (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)).points 2⟫_ℝ = 0 := by
  have h := pravokotni_zgled 80 60 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Primer 1, formula: pri pravem kotu pri C je r = P/s, P = ab/2, s = (a + b + c)/2, R = c/2.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#pravokotni-formule
besedilo: »$r = \dfrac{P}{s}$, kjer je $P = \dfrac{a \cdot b}{2}$ in $s = \dfrac{a + b + c}{2}$; pri pravokotnem trikotniku $R = \dfrac{c}{2}$« -/
theorem pravokotni_formule (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) (a b c : ℝ)
    (ha : dist (t.points 1) (t.points 2) = a) (hb : dist (t.points 2) (t.points 0) = b)
    (hc : dist (t.points 0) (t.points 1) = c) :
    t.inradius = t.volume / ((a + b + c) / 2) ∧ t.volume = a * b / 2 ∧ t.circumradius = c / 2 := by
  subst ha hb hc
  exact ⟨(Evklid.Generatorji.Obrazci12.vcrtana t).2.1, Evklid.Generatorji.Obrazci8.pravokotni t (kot_C t h),
    (pravokotni_O t h).2⟩

example := pravokotni_formule (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)) prica_sto.2.2.2 _ _ _ rfl rfl rfl

/-- Primer 1, korak 2: P = 60 · 80 / 2 = 2400.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-ploscina
besedilo: »Ploščina parcele: $P = \frac{60 \cdot 80}{2} = 2400\,\mathrm{m}^2$, ker sta kateti druga drugi višina.« -/
theorem parcela_ploscina (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0)
    (ha : dist (t.points 1) (t.points 2) = 60) (hb : dist (t.points 2) (t.points 0) = 80) :
    t.volume = 60 * 80 / 2 ∧ (60 * 80 / 2 : ℝ) = 2400 :=
  ⟨(pravokotni_formule t h _ _ _ ha hb rfl).2.1, by norm_num⟩

example := parcela_ploscina (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)) prica_sto.2.2.2 prica_sto.1 prica_sto.2.1

/-- Primer 1, korak 3 (tudi: kateti 60 in 80 res dasta hipotenuzo 100).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-polobseg
besedilo: »Polobseg: $s = \frac{60 + 80 + 100}{2} = 120\,\mathrm{m}$.« -/
theorem parcela_polobseg : (60 + 80 + 100 : ℝ) / 2 = 120 ∧ (60 : ℝ) ^ 2 + 80 ^ 2 = 100 ^ 2 := by norm_num

/-- Primer 1, korak 4.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-polmer
besedilo: »Polmer: $r = \frac{2400}{120} = 20\,\mathrm{m}$.« -/
theorem parcela_polmer (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) (ha : dist (t.points 1) (t.points 2) = 60)
    (hb : dist (t.points 2) (t.points 0) = 80) (hc : dist (t.points 0) (t.points 1) = 100) :
    t.inradius = 2400 / 120 ∧ (2400 / 120 : ℝ) = 20 := by
  obtain ⟨h1, h2, -⟩ := pravokotni_formule t h _ _ _ ha hb hc
  exact ⟨by rw [h1, h2]; norm_num, by norm_num⟩

example := parcela_polmer (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)) prica_sto.2.2.2 prica_sto.1 prica_sto.2.1 prica_sto.2.2.1

/-- Primer 1, korak 5: π · 20² ≈ 1256,64 in 1256,64 · 30 ≈ 37 699.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-cena
besedilo: »Ploščina ploščadi je $\pi \cdot 20^2 \approx 1256{,}64\,\mathrm{m}^2$, tlakovanje stane $1256{,}64 \cdot 30 \approx 37\,699$ €.« -/
theorem parcela_cena : |Real.pi * 20 ^ 2 - 1256.64| < 0.005 ∧ |(1256.64 * 30 : ℝ) - 37699| < 0.5 ∧
    |Real.pi * 20 ^ 2 * 30 - 37699| < 0.5 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 1, korak 6: O je razpolovišče hipotenuze, R = 100/2 = 50.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-stolp
besedilo: »Po Talesovem izreku je $O$ razpolovišče hipotenuze, zato $R = \frac{100}{2} = 50\,\mathrm{m}$.« -/
theorem parcela_stolp (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) (hc : dist (t.points 0) (t.points 1) = 100) :
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧ t.circumradius = 100 / 2 ∧ (100 / 2 : ℝ) = 50 := by
  obtain ⟨h1, h2⟩ := pravokotni_O t h
  exact ⟨h1, by rw [h2, hc], by norm_num⟩

example := parcela_stolp (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)) prica_sto.2.2.2 prica_sto.2.2.1

/-- Primer 1, odgovor.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#parcela-odgovor
besedilo: »Odgovor: ploščad ima polmer $20\,\mathrm{m}$, tlakovanje stane približno $37\,700$ €, stolp je od vsakega vogala oddaljen $50\,\mathrm{m}$.« -/
theorem parcela_odgovor (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) (ha : dist (t.points 1) (t.points 2) = 60)
    (hb : dist (t.points 2) (t.points 0) = 80) (hc : dist (t.points 0) (t.points 1) = 100) :
    t.inradius = 20 ∧ |Real.pi * t.inradius ^ 2 * 30 - 37700| < 1 ∧ ∀ i, dist t.circumcenter (t.points i) = 50 := by
  have hr : t.inradius = 20 := (parcela_polmer t h ha hb hc).1.trans (by norm_num)
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨hr, ?_, fun i => ?_⟩
  · rw [hr, abs_lt]; constructor <;> linarith
  · rw [dO, (parcela_stolp t h hc).2.1]; norm_num

example := parcela_odgovor (trik ⟨0, 80⟩ ⟨60, 0⟩ (by norm_num)) prica_sto.2.2.2 prica_sto.1 prica_sto.2.1 prica_sto.2.2.1

/-! ## Primer 2 -/

/-- Primer 2, formula: iz |VT| = 2|TO| in lege T med V in O sledi T − V = 2(O − T), torej V = 3T − 2O.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#v-iz-t-o
besedilo: »Iz $|VT| = 2\,|TO|$ in lege $T$ med $V$ in $O$ sledi $T - V = 2(O - T)$, torej $V = 3T - 2O$ (po koordinatah).« -/
theorem v_iz_t_o (W T O : V) (h : Wbtw ℝ W T O) (hd : dist W T = 2 * dist T O) :
    T - W = (2 : ℝ) • (O - T) ∧ W = (3 : ℝ) • T - (2 : ℝ) • O := by
  obtain ⟨r, ⟨hr0, hr1⟩, rfl⟩ := h
  rw [dist_left_lineMap, dist_lineMap_right, Real.norm_of_nonneg hr0, Real.norm_of_nonneg (by linarith)] at hd
  have h1 : (3 * r - 2) * dist W O = 0 := by linarith
  have h2 : (3 * r - 2) • (O - W) = 0 := by
    rcases mul_eq_zero.1 h1 with h | h
    · rw [h, zero_smul]
    · rw [dist_eq_zero.1 h, sub_self, smul_zero]
  simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
  constructor
  · rw [← sub_eq_zero, ← h2]; module
  · rw [← sub_eq_zero, ← neg_eq_zero, ← h2]; module

example := v_iz_t_o (2 : ℝ) (10 / 3) 4 ⟨2 / 3, by norm_num, by norm_num [AffineMap.lineMap_apply]⟩
  (by norm_num [Real.dist_eq, abs_of_neg])

end Splosno3

/-- Primer 2, korak 1.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#primer-dva-t
besedilo: »Težišče: $x_T = \frac{0 + 10 + 4}{3} = \frac{14}{3}$, $y_T = \frac{0 + 0 + 8}{3} = \frac{8}{3}$.« -/
theorem primer_dva_T : (0 + 10 + 4 : ℝ) / 3 = 14 / 3 ∧ (0 + 0 + 8 : ℝ) / 3 = 8 / 3 ∧
    ((14 / 3, 8 / 3) : ℝ × ℝ) = (1 / 3 : ℝ) • ((0, 0) + (10, 0) + (4, 8)) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext <;> norm_num

/-- Primer 2, korak 2: |OA| = |OB| ⇔ x = 5, |OA| = |OC| ⇔ x + 2y = 10; skupaj O(5; 2,5).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#primer-dva-o
besedilo: »Simetrala $AB$ je $x = 5$. Pogoj $|OA| = |OC|$ da $x^2 + y^2 = (x - 4)^2 + (y - 8)^2$, po krajšanju $x + 2y = 10$. Pri $x = 5$ je $y = 2{,}5$, torej $O(5; 2{,}5)$.« -/
theorem primer_dva_O (x y : ℝ) : (razd (x, y) (0, 0) = razd (x, y) (10, 0) ↔ x = 5) ∧
    (razd (x, y) (0, 0) = razd (x, y) (4, 8) ↔ x ^ 2 + y ^ 2 = (x - 4) ^ 2 + (y - 8) ^ 2) ∧
    (x ^ 2 + y ^ 2 = (x - 4) ^ 2 + (y - 8) ^ 2 ↔ x + 2 * y = 10) ∧
    (razd (x, y) (0, 0) = razd (x, y) (10, 0) ∧ razd (x, y) (0, 0) = razd (x, y) (4, 8) ↔ x = 5 ∧ y = 2.5) := by
  have e1 : razd (x, y) (0, 0) = razd (x, y) (10, 0) ↔ x = 5 := by
    rw [razd_enaki]
    constructor <;> intro h
    · simp only at h; linarith
    · subst h; norm_num
  have e2 : razd (x, y) (0, 0) = razd (x, y) (4, 8) ↔ x ^ 2 + y ^ 2 = (x - 4) ^ 2 + (y - 8) ^ 2 := by
    rw [razd_enaki]; simp
  have e3 : x ^ 2 + y ^ 2 = (x - 4) ^ 2 + (y - 8) ^ 2 ↔ x + 2 * y = 10 :=
    ⟨fun h => by linarith, fun h => by linear_combination 8 * h⟩
  refine ⟨e1, e2, e3, ?_⟩
  rw [e1, e2, e3]
  constructor
  · rintro ⟨rfl, h⟩; exact ⟨rfl, by norm_num; linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 2, korak 3: V = 3T − 2O.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#primer-dva-v
besedilo: »Po Eulerjevi premici: $x_V = 3 \cdot \frac{14}{3} - 2 \cdot 5 = 4$ in $y_V = 3 \cdot \frac{8}{3} - 2 \cdot 2{,}5 = 3$.« -/
theorem primer_dva_V : (3 * (14 / 3) - 2 * 5 : ℝ) = 4 ∧ (3 * (8 / 3) - 2 * 2.5 : ℝ) = 3 ∧
    (3 : ℝ) • ((14 / 3, 8 / 3) : ℝ × ℝ) - (2 : ℝ) • ((5, 2.5) : ℝ × ℝ) = (4, 3) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext <;> norm_num

/-- Primer 2, korak 4: V(4; 3) leži na višini iz C (x = 4) in AV ⊥ BC.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#primer-dva-preizkus
besedilo: »Vektor $\overrightarrow{AV} = (4; 3)$ je pravokoten na $\overrightarrow{BC} = (-6; 8)$, saj je $4 \cdot (-6) + 3 \cdot 8 = 0$.« -/
theorem primer_dva_preizkus : ((4, 3) : ℝ × ℝ) - (0, 0) = (4, 3) ∧ ((4, 8) : ℝ × ℝ) - (10, 0) = (-6, 8) ∧
    (4 * (-6) + 3 * 8 : ℝ) = 0 ∧ ∀ x y : ℝ, (x - 4) * (10 - 0) + (y - 8) * (0 - 0) = 0 ↔ x = 4 := by
  refine ⟨by ext <;> norm_num, by ext <;> norm_num, by norm_num, fun x y => ?_⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, odgovor: edina točka na višinah iz A in C je V(4; 3).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#primer-dva-odgovor
besedilo: »Odgovor: višinska točka je $V(4; 3)$.« -/
theorem primer_dva_odgovor (x y : ℝ) :
    (x - 4) * (10 - 0) + (y - 8) * (0 - 0) = 0 ∧ (x - 0) * (4 - 10) + (y - 0) * (8 - 0) = 0 ↔ x = 4 ∧ y = 3 := by
  constructor
  · rintro ⟨h1, h2⟩
    have : x = 4 := by linarith
    subst this
    exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primera 3 in 4 -/

section Splosno4

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Primer 3, formula: |AV| = 2|OM_a| in |OM_a|² + |M_aB|² = |OB|² (Pitagorov izrek v trikotniku OM_aB).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#av-pitagora
besedilo: »$|AV| = 2\,|OM_a|$, razdaljo $|OM_a|$ pa dobimo s Pitagorovim izrekom v trikotniku $OM_aB$.« -/
theorem av_pitagora (t : Affine.Triangle ℝ V) :
    dist (t.points 0) t.orthocenter = 2 * dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) ∧
    dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) ^ 2 +
      dist (midpoint ℝ (t.points 1) (t.points 2)) (t.points 1) ^ 2 = dist t.circumcenter (t.points 1) ^ 2 := by
  refine ⟨dAV t, ?_⟩
  rw [OM_sq, dO, dist_midpoint_left]
  norm_num; ring

example := av_pitagora (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Primer 3, korak 1: |BC| = 8 da |BM_a| = 4.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#bm-stiri
besedilo: »Razpolovišče $M_a$ stranice $BC$: $|BM_a| = \frac{8}{2} = 4$.« -/
theorem bm_stiri (B C : V) (h : dist B C = 8) : dist B (midpoint ℝ B C) = 8 / 2 ∧ (8 / 2 : ℝ) = 4 := by
  refine ⟨?_, by norm_num⟩
  rw [dist_left_midpoint, h]; norm_num

example := bm_stiri (0 : ℝ) 8 (by norm_num)

/-- Primer 3, korak 2: O leži na simetrali BC, OM_a ⊥ BC, |OB| = R = 5, zato |OM_a| = √(5² − 4²) = 3.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#om-tri
besedilo: »Točka $O$ leži na simetrali $BC$, zato je $OM_a \perp BC$. V pravokotnem trikotniku $OM_aB$ je hipotenuza $|OB| = R$: $|OM_a| = \sqrt{5^2 - 4^2} = 3$.« -/
theorem om_tri (t : Affine.Triangle ℝ V) (hR : t.circumradius = 5) (ha : dist (t.points 1) (t.points 2) = 8) :
    t.circumcenter ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2) ∧
    ⟪t.circumcenter - midpoint ℝ (t.points 1) (t.points 2), t.points 2 - t.points 1⟫_ℝ = 0 ∧
    dist t.circumcenter (t.points 1) = t.circumradius ∧
    dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) = √(5 ^ 2 - 4 ^ 2) ∧ √((5 : ℝ) ^ 2 - 4 ^ 2) = 3 := by
  refine ⟨AffineSubspace.mem_perpBisector_iff_dist_eq.2 (by rw [dO, dO]), OM_pravokotna t, dO t 1, ?_, ?_⟩
  · rw [OM_koren, hR, ha]; norm_num
  · rw [show (5 : ℝ) ^ 2 - 4 ^ 2 = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Pomožno: trikotnik z R = 5 in |BC| = 8.
pomozno -/
theorem prica_pet : (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)).circumradius = 5 ∧
    dist ((trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)).points 1) ((trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)).points 2) = 8 := by
  have h := pravokotni_zgled 6 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h.2.2.2.2.trans (by norm_num), h.1⟩

example := om_tri _ prica_pet.1 prica_pet.2

/-- Primer 3, korak 3: |AV| = 2 · 3 = 6.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#av-sest
besedilo: »Iz Eulerjevega raztega: $|AV| = 2 \cdot 3 = 6$.« -/
theorem av_sest (t : Affine.Triangle ℝ V) (hR : t.circumradius = 5) (ha : dist (t.points 1) (t.points 2) = 8) :
    dist (t.points 0) t.orthocenter = 2 * 3 ∧ (2 * 3 : ℝ) = 6 := by
  refine ⟨?_, by norm_num⟩
  have h := om_tri t hR ha
  rw [dAV, h.2.2.2.1, h.2.2.2.2]

example := av_sest _ prica_pet.1 prica_pet.2

/-- Primer 3, korak 4: trikotnika z istima O in stranico BC imata V′ − V = A′ − A (V se premika z A) in enako razdaljo od A do V;
vsak trikotnik z R = 5 in |BC| = 8 ima |AV| = 6.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#neodvisnost
besedilo: »Ko se $A$ premika po krožnici, se premika tudi $V$, razdalja pa ostaja enaka: vsi ostrokotni trikotniki s to očrtano krožnico in to stranico $BC$ imajo $|AV| = 6$.« -/
theorem neodvisnost (t u : Affine.Triangle ℝ V) (hO : u.circumcenter = t.circumcenter) (hB : u.points 1 = t.points 1)
    (hC : u.points 2 = t.points 2) (hR : t.circumradius = 5) (ha : dist (t.points 1) (t.points 2) = 8) :
    u.orthocenter - t.orthocenter = u.points 0 - t.points 0 ∧
      dist (u.points 0) u.orthocenter = dist (t.points 0) t.orthocenter ∧ dist (t.points 0) t.orthocenter = 6 ∧
      dist (u.points 0) u.orthocenter = 6 := by
  have h6 : dist (t.points 0) t.orthocenter = 6 := (av_sest t hR ha).1.trans (by norm_num)
  have he : dist (u.points 0) u.orthocenter = dist (t.points 0) t.orthocenter := by rw [dAV, dAV, hO, hB, hC]
  refine ⟨?_, he, h6, he.trans h6⟩
  rw [visinska, visinska, hO, hB, hC]; module

/-- Pomožno: središče in polmer očrtane krožnice trikotnika v ℂ iz enakih razdalj.
pomozno -/
theorem ocrtana_C (t : Affine.Triangle ℝ ℂ) (X : ℂ) (h1 : dist X (t.points 0) = dist X (t.points 1))
    (h2 : dist X (t.points 0) = dist X (t.points 2)) : t.circumcenter = X ∧ t.circumradius = dist X (t.points 0) := by
  have ht : affineSpan ℝ (Set.range t.points) = ⊤ :=
    t.independent.affineSpan_eq_top_iff_card_eq_finrank_add_one.2 (by simp [Complex.finrank_real_complex])
  have h := (O_enolicen t).2 X (by rw [ht]; exact AffineSubspace.mem_top _ _ _)
    (AffineSubspace.mem_perpBisector_iff_dist_eq.2 h1) (AffineSubspace.mem_perpBisector_iff_dist_eq.2 h2)
  exact ⟨h.symm, by rw [h, dO]⟩

/-- Pomožno: ostrokotna trikotnika z A = (4; 8) in A = (1; 7), B = (8; 0), C = (0; 0), oba z O = (4; 3) in R = 5.
pomozno -/
theorem prica_dva : (trik ⟨1, 7⟩ ⟨8, 0⟩ (by norm_num)).circumcenter = (trik ⟨4, 8⟩ ⟨8, 0⟩ (by norm_num)).circumcenter ∧
    (trik ⟨4, 8⟩ ⟨8, 0⟩ (by norm_num)).circumradius = 5 ∧
    (trik ⟨1, 7⟩ ⟨8, 0⟩ (by norm_num)).points 0 ≠ (trik ⟨4, 8⟩ ⟨8, 0⟩ (by norm_num)).points 0 := by
  have a1 : dist (⟨4, 3⟩ : ℂ) ⟨4, 8⟩ = 5 := razd_C _ _ _ _ _ (by norm_num) (by norm_num)
  have a2 : dist (⟨4, 3⟩ : ℂ) ⟨8, 0⟩ = 5 := razd_C _ _ _ _ _ (by norm_num) (by norm_num)
  have a3 : dist (⟨4, 3⟩ : ℂ) 0 = 5 := razd_C _ _ 0 0 _ (by norm_num) (by norm_num)
  have a4 : dist (⟨4, 3⟩ : ℂ) ⟨1, 7⟩ = 5 := razd_C _ _ _ _ _ (by norm_num) (by norm_num)
  have h1 := ocrtana_C (trik ⟨4, 8⟩ ⟨8, 0⟩ (by norm_num)) ⟨4, 3⟩ (a1.trans a2.symm) (a1.trans a3.symm)
  have h2 := ocrtana_C (trik ⟨1, 7⟩ ⟨8, 0⟩ (by norm_num)) ⟨4, 3⟩ (a4.trans a2.symm) (a4.trans a3.symm)
  refine ⟨h2.1.trans h1.1.symm, h1.2.trans a1, fun h => ?_⟩
  have := congrArg Complex.re h
  norm_num [trik] at this

example := neodvisnost (trik ⟨4, 8⟩ ⟨8, 0⟩ (by norm_num)) (trik ⟨1, 7⟩ ⟨8, 0⟩ (by norm_num)) prica_dva.1 rfl rfl prica_dva.2.1
  (razd_C 8 0 0 0 8 (by norm_num) (by norm_num))

/-- Primer 3, odgovor.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#av-odgovor
besedilo: »Odgovor: višinska točka je od oglišča $A$ oddaljena $6$ enot.« -/
theorem av_odgovor (t : Affine.Triangle ℝ V) (hR : t.circumradius = 5) (ha : dist (t.points 1) (t.points 2) = 8) :
    dist t.orthocenter (t.points 0) = 6 := by
  rw [dist_comm]; exact (av_sest t hR ha).1.trans (by norm_num)

example := av_odgovor _ prica_pet.1 prica_pet.2

/-- Primer 4, formula: |OM_a| = √(R² − (a/2)²), |AV| = 2|OM_a|.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#om-koren
besedilo: »$|OM_a| = \sqrt{R^2 - \left(\dfrac{a}{2}\right)^2}$, nato $|AV| = 2\,|OM_a|$« -/
theorem om_koren (t : Affine.Triangle ℝ V) (a : ℝ) (ha : dist (t.points 1) (t.points 2) = a) :
    dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) = √(t.circumradius ^ 2 - (a / 2) ^ 2) ∧
    dist (t.points 0) t.orthocenter = 2 * dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) := by
  subst ha
  exact ⟨OM_koren t, dAV t⟩

example := om_koren _ 8 prica_pet.2

/-- Primer 4, korak 1.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#bm-dvanajst
besedilo: »Polovica stranice: $|BM_a| = \frac{24}{2} = 12$.« -/
theorem bm_dvanajst (B C : V) (h : dist B C = 24) : dist B (midpoint ℝ B C) = 24 / 2 ∧ (24 / 2 : ℝ) = 12 := by
  refine ⟨?_, by norm_num⟩
  rw [dist_left_midpoint, h]; norm_num

example := bm_dvanajst (0 : ℝ) 24 (by norm_num)

/-- Primer 4, rezultat: R = 13, |BC| = 24.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#av-deset
besedilo: »$|OM_a| = \sqrt{13^2 - 12^2} = \sqrt{25} = 5$ in $|AV| = 2 \cdot 5 = 10$.« -/
theorem av_deset (t : Affine.Triangle ℝ V) (hR : t.circumradius = 13) (ha : dist (t.points 1) (t.points 2) = 24) :
    dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) = √(13 ^ 2 - 12 ^ 2) ∧
    √((13 : ℝ) ^ 2 - 12 ^ 2) = √25 ∧ √(25 : ℝ) = 5 ∧ dist (t.points 0) t.orthocenter = 2 * 5 ∧ (2 * 5 : ℝ) = 10 := by
  have h1 : dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) = √(13 ^ 2 - 12 ^ 2) := by
    rw [OM_koren, hR, ha]; norm_num
  have h2 : √((13 : ℝ) ^ 2 - 12 ^ 2) = √25 := by norm_num
  have h3 : √(25 : ℝ) = 5 := by rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨h1, h2, h3, by rw [dAV, h1, h2, h3], by norm_num⟩

example := av_deset (trik ⟨0, 10⟩ ⟨24, 0⟩ (by norm_num)) ((pravokotni_zgled 10 24 26 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.trans (by norm_num)) (pravokotni_zgled 10 24 26 (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: P = r·s; če namesto polobsega vstavimo obseg o = 2s, dobimo r/2.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#obseg-napaka
besedilo: »Zveza je $P = r \cdot s$ s polobsegom $s$. Kdor vstavi cel obseg, dobi polovico pravega polmera.« -/
theorem obseg_napaka (t : Affine.Triangle ℝ V) :
    let o := dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)
    t.volume = t.inradius * (o / 2) ∧ t.volume / o = t.inradius / 2 := by
  intro o
  have h : t.volume = t.inradius * (o / 2) := Evklid.Generatorji.Obrazci12.ploscina_vcrtana t
  have ho : 0 < o := by
    have := dist_pos.2 (t.independent.injective.ne (show (1 : Fin 3) ≠ 2 by decide))
    simp only [o]; positivity
  refine ⟨h, ?_⟩
  rw [h]; field_simp

example := obseg_napaka (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Povzetek: O leži na vseh treh simetralah stranic in je enako oddaljen od oglišč.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#simetrale-povzetek
besedilo: »Simetrale stranic se sekajo v $O$, središču očrtane krožnice ($|OA| = |OB| = |OC| = R$)« -/
theorem simetrale_povzetek (t : Affine.Triangle ℝ V) :
    (∀ i j, t.circumcenter ∈ AffineSubspace.perpBisector (t.points i) (t.points j)) ∧
      ∀ i, dist t.circumcenter (t.points i) = t.circumradius :=
  ⟨fun i j => AffineSubspace.mem_perpBisector_iff_dist_eq.2 (by rw [dO, dO]), dO t⟩

example := simetrale_povzetek (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Povzetek: Eulerjeva premica, V = 3T − 2O, |AV| = 2|OM_a|, razteg s središčem T in koeficientom −1/2.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#euler-povzetek
besedilo: »Eulerjeva premica: $V$, $T$, $O$ so kolinearne, $|VT| = 2\,|TO|$, $V = 3T - 2O$; poleg tega $|AV| = 2\,|OM_a|$ (razteg s središčem $T$ in koeficientom $-\frac{1}{2}$).« -/
theorem euler_povzetek (t : Affine.Triangle ℝ V) : Collinear ℝ {t.orthocenter, tez t, t.circumcenter} ∧
    dist t.orthocenter (tez t) = 2 * dist (tez t) t.circumcenter ∧
    t.orthocenter = (3 : ℝ) • tez t - (2 : ℝ) • t.circumcenter ∧
    dist (t.points 0) t.orthocenter = 2 * dist t.circumcenter (midpoint ℝ (t.points 1) (t.points 2)) ∧
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) (t.points 0) = midpoint ℝ (t.points 1) (t.points 2) ∧
    AffineMap.homothety (tez t) (-(1 / 2) : ℝ) t.orthocenter = t.circumcenter := by
  refine ⟨(T_med t).collinear, dVT t, ?_, dAV t, (razteg t).1, (razteg t).2.2.2⟩
  rw [visinska, tez]; module

example := euler_povzetek (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Z analogijo: razteg preslika oglišča v razpolovišča, višine v simetrale stranic in V v O; |VT| = 2|TO|.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kopija
besedilo: »Kopija trikotnika je trikotnik razpolovišč, kopija višin so simetrale stranic, kopija točke $V$ je točka $O$. Ker kopija leži na nasprotni strani $T$ in je pol manjša, dobimo $|VT| = 2\,|TO|$.« -/
theorem kopija (t : Affine.Triangle ℝ V) :
    let f := AffineMap.homothety (tez t) (-(1 / 2) : ℝ)
    f (t.points 0) = midpoint ℝ (t.points 1) (t.points 2) ∧ f (t.points 1) = midpoint ℝ (t.points 2) (t.points 0) ∧
    f (t.points 2) = midpoint ℝ (t.points 0) (t.points 1) ∧
    (∀ X, ⟪X - t.points 0, t.points 2 - t.points 1⟫_ℝ = 0 ↔ f X ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2)) ∧
    (∀ X, ⟪X - t.points 1, t.points 0 - t.points 2⟫_ℝ = 0 ↔ f X ∈ AffineSubspace.perpBisector (t.points 2) (t.points 0)) ∧
    (∀ X, ⟪X - t.points 2, t.points 1 - t.points 0⟫_ℝ = 0 ↔ f X ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1)) ∧
    f t.orthocenter = t.circumcenter ∧ dist t.orthocenter (tez t) = 2 * dist (tez t) (f t.orthocenter) := by
  intro f
  obtain ⟨h0, h1, h2, h3⟩ := razteg t
  have key : ∀ A B C X : V, f A = midpoint ℝ B C →
      (⟪X - A, C - B⟫_ℝ = 0 ↔ f X ∈ AffineSubspace.perpBisector B C) := by
    intro A B C X hA
    rw [AffineSubspace.mem_perpBisector_iff_inner_eq_zero, ← hA, vsub_eq_sub, vsub_eq_sub]
    have : f X - f A = (-(1 / 2) : ℝ) • (X - A) := by
      simp only [f, AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add]; module
    rw [this, real_inner_smul_left]
    simp
  exact ⟨h0, h1, h2, fun X => key _ _ _ X h0, fun X => key _ _ _ X h1, fun X => key _ _ _ X h2, h3,
    by rw [show f t.orthocenter = t.circumcenter from h3]; exact dVT t⟩

example := kopija (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-! ## Bolj natančno -/

/-- Bolj natančno, vektorski dokaz z izhodiščem v O: v = a + b + c leži na vseh treh višinah in v = 3t.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#vektorski-dokaz
besedilo: »Naj bo $\vec{v} = \vec{a} + \vec{b} + \vec{c}$. Potem $(\vec{v} - \vec{a}) \cdot (\vec{b} - \vec{c}) = (\vec{b} + \vec{c}) \cdot (\vec{b} - \vec{c}) = R^2 - R^2 = 0$. Točka $\vec{v}$ torej leži na višini iz $A$ in prav tako na drugih dveh: to je $V$. Ker je $\vec{t} = \frac{\vec{a} + \vec{b} + \vec{c}}{3}$, velja $\vec{v} = 3\vec{t}$« -/
theorem vektorski_dokaz (a b c : V) (R : ℝ) (ha : ‖a‖ = R) (hb : ‖b‖ = R) (hc : ‖c‖ = R) :
    ⟪(a + b + c) - a, b - c⟫_ℝ = ⟪b + c, b - c⟫_ℝ ∧ ⟪b + c, b - c⟫_ℝ = R ^ 2 - R ^ 2 ∧ R ^ 2 - R ^ 2 = 0 ∧
    ⟪(a + b + c) - b, c - a⟫_ℝ = 0 ∧ ⟪(a + b + c) - c, a - b⟫_ℝ = 0 ∧
    a + b + c = (3 : ℝ) • ((1 / 3 : ℝ) • (a + b + c)) := by
  have key : ∀ x y : V, ⟪x + y, x - y⟫_ℝ = ‖x‖ ^ 2 - ‖y‖ ^ 2 := by
    intro x y
    simp only [inner_add_left, inner_sub_right, real_inner_self_eq_norm_sq]
    rw [real_inner_comm]; ring
  refine ⟨by congr 1; abel, by rw [key, hb, hc], sub_self _, ?_, ?_, by module⟩
  · rw [show a + b + c - b = c + a by abel, key, hc, ha, sub_self]
  · rw [show a + b + c - c = a + b by abel, key, ha, hb, sub_self]

example := vektorski_dokaz (1 : ℂ) (-1) Complex.I 1 (by simp) (by simp) (by simp)

/-- Bolj natančno: zrcalna slika V čez stranico BC je od O oddaljena R.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#zrcalna-slika
besedilo: »Zrcalna slika $V$ čez stranico $BC$ leži na očrtani krožnici« -/
theorem zrcalna_slika (t : Affine.Triangle ℝ V) :
    dist t.circumcenter (reflection (affineSpan ℝ (t.points '' {1, 2})) t.orthocenter) = t.circumradius :=
  t.dist_circumcenter_reflection_orthocenter (by decide)

example := zrcalna_slika (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Bolj natančno: krožnica devetih točk s središčem v razpolovišču VO in polmerom R/2 gre skozi razpolovišča stranic,
nožišča višin in razpolovišča AV, BV, CV.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#devet-tock
besedilo: »Razpolovišče daljice $VO$ je središče krožnice devetih točk s polmerom $\frac{R}{2}$: skoznjo gredo razpolovišča stranic, nožišča višin in razpolovišča daljic $AV$, $BV$, $CV$.« -/
theorem devet_tock (t : Affine.Triangle ℝ V) :
    let N := midpoint ℝ t.orthocenter t.circumcenter
    (dist (midpoint ℝ (t.points 1) (t.points 2)) N = t.circumradius / 2 ∧
      dist (midpoint ℝ (t.points 2) (t.points 0)) N = t.circumradius / 2 ∧
      dist (midpoint ℝ (t.points 0) (t.points 1)) N = t.circumradius / 2) ∧
    (∀ i, dist (t.altitudeFoot i) N = t.circumradius / 2) ∧
    ∀ i, dist (midpoint ℝ (t.points i) t.orthocenter) N = t.circumradius / 2 := by
  intro N
  have hn : ∀ (X : V) (i : Fin 3) (e : ℝ), |e| = 1 / 2 → X - N = e • (t.points i - t.circumcenter) →
      dist X N = t.circumradius / 2 := by
    intro X i e he h
    rw [dist_eq_norm, h, norm_smul, ← dist_eq_norm, t.dist_circumcenter_eq_circumradius, Real.norm_eq_abs, he]; ring
  have hN : N = t.ninePointCircle.center := by
    simp only [N]
    rw [Affine.Simplex.ninePointCircle_center, razp, t.orthocenter_eq_smul_vsub_vadd_circumcenter]
    simp only [vsub_eq_sub, vadd_eq_add, Affine.Simplex.centroid]
    norm_num
    module
  have h1 : |(-(1 / 2) : ℝ)| = 1 / 2 := by norm_num [abs_of_neg]
  have h2 : |(1 / 2 : ℝ)| = 1 / 2 := by norm_num
  refine ⟨⟨hn _ 0 _ h1 ?_, hn _ 1 _ h1 ?_, hn _ 2 _ h1 ?_⟩, fun i => ?_, fun i => hn _ i _ h2 ?_⟩
  · simp only [N, razp, visinska]; module
  · simp only [N, razp, visinska]; module
  · simp only [N, razp, visinska]; module
  · rw [hN]
    have := t.altitudeFoot_mem_ninePointCircle i
    rw [mem_sphere, Affine.Simplex.ninePointCircle_radius] at this
    rw [this]; norm_num
  · simp only [N, razp]; module

example := devet_tock (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Bolj natančno: |OS|² = R² − 2Rr, zato R ≥ 2r; enakost velja natanko v enakostraničnem trikotniku.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#euler-formula
besedilo: »Eulerjeva formula $|OS|^2 = R^2 - 2Rr$ da neenakost $R \ge 2r$, enakost velja le v enakostraničnem trikotniku« -/
theorem euler_formula (t : Affine.Triangle ℝ V) :
    dist t.circumcenter t.incenter ^ 2 = t.circumradius ^ 2 - 2 * t.circumradius * t.inradius ∧
    2 * t.inradius ≤ t.circumradius ∧
    (t.circumradius = 2 * t.inradius ↔ dist (t.points 1) (t.points 2) = dist (t.points 2) (t.points 0) ∧
      dist (t.points 2) (t.points 0) = dist (t.points 0) (t.points 1)) := by
  have hE := Evklid.Generatorji.Obrazci12.euler t
  have hR : 0 < t.circumradius := t.circumradius_pos
  have h0 : 0 ≤ t.circumradius * (t.circumradius - 2 * t.inradius) := by
    have := sq_nonneg (dist t.circumcenter t.incenter); linarith
  refine ⟨hE, by linarith [nonneg_of_mul_nonneg_right h0 hR], ?_⟩
  have h1 := Evklid.Generatorji.Obrazci8.polmer_ocrtane t
  have h2 := (Evklid.Generatorji.Obrazci12.vcrtana t).2.1
  have h3 := Evklid.Generatorji.Obrazci8.heron t
  have hP : 0 < t.volume := t.volume_pos
  have ta : dist (t.points 1) (t.points 2) < dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1) := by
    by_contra hc
    have : t.volume = 0 := by
      rw [h3]
      refine Real.sqrt_eq_zero_of_nonpos ?_
      have e1 := dist_triangle (t.points 2) (t.points 1) (t.points 0)
      have e2 := dist_triangle (t.points 0) (t.points 2) (t.points 1)
      rw [dist_comm (t.points 2) (t.points 1), dist_comm (t.points 1) (t.points 0)] at e1
      rw [dist_comm (t.points 0) (t.points 2), dist_comm (t.points 2) (t.points 1)] at e2
      push Not at hc
      have p1 := mul_nonneg (dist_nonneg (x := t.points 2) (y := t.points 0)) (dist_nonneg (x := t.points 0) (y := t.points 1))
      have q : 0 ≤ (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 := by
        positivity
      have q2 := mul_nonneg (mul_nonneg q (sub_nonneg.2 (show dist (t.points 2) (t.points 0) ≤
        (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 by linarith)))
        (sub_nonneg.2 (show dist (t.points 0) (t.points 1) ≤
        (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 by linarith))
      nlinarith [mul_nonneg q2 (sub_nonneg.2 (show (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
        dist (t.points 0) (t.points 1)) / 2 ≤ dist (t.points 1) (t.points 2) by linarith))]
    exact hP.ne' this
  have hP2 : t.volume ^ 2 = (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 *
      ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 -
        dist (t.points 1) (t.points 2)) *
      ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 -
        dist (t.points 2) (t.points 0)) *
      ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 -
        dist (t.points 0) (t.points 1)) := by
    rw [h3]
    exact Real.sq_sqrt (Real.sqrt_pos.1 (h3 ▸ hP)).le
  have hpos := Real.sqrt_pos.1 (h3 ▸ hP)
  have da : 0 < dist (t.points 1) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  have db : 0 < dist (t.points 2) (t.points 0) := dist_pos.2 (t.independent.injective.ne (by decide))
  have dc : 0 < dist (t.points 0) (t.points 1) := dist_pos.2 (t.independent.injective.ne (by decide))
  have e1 := dist_triangle (t.points 2) (t.points 1) (t.points 0)
  have e2 := dist_triangle (t.points 0) (t.points 2) (t.points 1)
  rw [dist_comm (t.points 2) (t.points 1), dist_comm (t.points 1) (t.points 0)] at e1
  rw [dist_comm (t.points 0) (t.points 2), dist_comm (t.points 2) (t.points 1)] at e2
  rw [h1, h2]
  generalize dist (t.points 1) (t.points 2) = a at *
  generalize dist (t.points 2) (t.points 0) = b at *
  generalize dist (t.points 0) (t.points 1) = c at *
  have hx : 0 < b + c - a := by linarith
  have hy : 0 < c + a - b := by
    rcases (show 0 ≤ c + a - b by linarith).lt_or_eq with h | h
    · exact h
    · rw [show (a + b + c) / 2 - b = (c + a - b) / 2 by ring, ← h] at hpos; simp at hpos
  have hz : 0 < a + b - c := by
    rcases (show 0 ≤ a + b - c by linarith).lt_or_eq with h | h
    · exact h
    · rw [show (a + b + c) / 2 - c = (a + b - c) / 2 by ring, ← h] at hpos; simp at hpos
  have key : a * b * c / (4 * t.volume) = 2 * (t.volume / ((a + b + c) / 2)) ↔
      a * b * c = (b + c - a) * (c + a - b) * (a + b - c) := by
    rw [show 2 * (t.volume / ((a + b + c) / 2)) = 4 * t.volume / (a + b + c) by field_simp; ring,
      div_eq_div_iff (by positivity) (by positivity),
      show 4 * t.volume * (4 * t.volume) = 16 * t.volume ^ 2 by ring, hP2,
      show 16 * ((a + b + c) / 2 * ((a + b + c) / 2 - a) * ((a + b + c) / 2 - b) * ((a + b + c) / 2 - c)) =
        (b + c - a) * (c + a - b) * (a + b - c) * (a + b + c) by ring]
    exact mul_left_inj' (by positivity)
  rw [key]
  constructor
  · intro h
    have hs : (b + c - a) * (b - c) ^ 2 + (c + a - b) * (c - a) ^ 2 + (a + b - c) * (a - b) ^ 2 = 0 := by
      linear_combination 2 * h
    have n1 := mul_nonneg hx.le (sq_nonneg (b - c))
    have n2 := mul_nonneg hy.le (sq_nonneg (c - a))
    have n3 := mul_nonneg hz.le (sq_nonneg (a - b))
    have m1 : (b + c - a) * (b - c) ^ 2 = 0 := by linarith
    have m3 : (a + b - c) * (a - b) ^ 2 = 0 := by linarith
    have k1 := (mul_eq_zero.1 m1).resolve_left hx.ne'
    have k3 := (mul_eq_zero.1 m3).resolve_left hz.ne'
    exact ⟨by linarith [pow_eq_zero_iff (two_ne_zero) |>.1 k3], by linarith [pow_eq_zero_iff (two_ne_zero) |>.1 k1]⟩
  · rintro ⟨rfl, rfl⟩; ring

example := euler_formula (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num))

/-- Bolj natančno: P = ½·b·c·sin α in R = abc/(4P).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#abc-skozi-4p
besedilo: »Iz sinusnega izreka in $P = \frac{1}{2} b c \sin\alpha$ sledi $R = \frac{abc}{4P}$.« -/
theorem abc_skozi_4P (t : Affine.Triangle ℝ V) (a b c α : ℝ) (ha : dist (t.points 1) (t.points 2) = a)
    (hb : dist (t.points 2) (t.points 0) = b) (hc : dist (t.points 0) (t.points 1) = c)
    (hα : ∠ (t.points 1) (t.points 0) (t.points 2) = α) :
    a / Real.sin α = 2 * t.circumradius ∧ t.volume = 1 / 2 * b * c * Real.sin α ∧
      t.circumradius = a * b * c / (4 * t.volume) := by
  subst ha hb hc hα
  refine ⟨Evklid.Generatorji.Obrazci8.sinusni_izrek_polmer t, ?_, Evklid.Generatorji.Obrazci8.polmer_ocrtane t⟩
  rw [(Evklid.Generatorji.Obrazci8.ploscina_sin t).1]

example := abc_skozi_4P (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)) _ _ _ _ rfl rfl rfl rfl

/-! ## Preveri se -/

/-- Preveri se 2: pri pravem kotu pri C je V = C.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#pravi-kot-v
besedilo: »Pri pravem kotu pri $C$ sta kateti višini, zato $V = C$.« -/
theorem pravi_kot_V (t : Affine.Triangle ℝ V) (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    t.orthocenter = t.points 2 := by
  rw [visinska, (pravokotni_O t h).1, razp]; module

example := pravi_kot_V (trik ⟨0, 6⟩ ⟨8, 0⟩ (by norm_num)) (by simp [trik, Complex.inner])

end Splosno4

/-- Preveri se 4: V pri 1, T pri 4; pri O = 7 bi bilo |VT| = |TO|, ne |VT| = 2|TO|, T bi bilo razpolovišče.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kviz-sedem
besedilo: »Težišče ni razpolovišče daljice $VO$: $|VT| = 2\,|TO|$, ne $|VT| = |TO|$.« -/
theorem kviz_sedem (o : ℝ) (h : Wbtw ℝ 1 4 o) (hd : dist (1 : ℝ) 4 = 2 * dist 4 o) :
    dist (1 : ℝ) 4 ≠ dist 4 o ∧ midpoint ℝ 1 o ≠ 4 ∧ midpoint ℝ (1 : ℝ) 7 = 4 := by
  have ho := (v_iz_t_o (1 : ℝ) 4 o h hd).2
  simp only [smul_eq_mul] at ho
  have h1 : dist (1 : ℝ) 4 = 3 := by norm_num [Real.dist_eq]
  refine ⟨fun he => by rw [← he, h1] at hd; norm_num at hd, fun he => ?_, ?_⟩
  · rw [razp, smul_eq_mul] at he; linarith
  · rw [razp, smul_eq_mul]; norm_num

example := kviz_sedem 5.5 ⟨2 / 3, by norm_num, by norm_num [AffineMap.lineMap_apply]⟩ (by norm_num [Real.dist_eq, abs_of_neg])

/-- Preveri se 4, razlaga: V pri 1, T pri 4: |VT| = 3, |TO| = 3/2, O pri 5,5 (edina možnost s T med V in O).
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kviz-premica
besedilo: »$|VT| = 3$, zato $|TO| = \frac{3}{2}$ in $O$ leži pri $4 + 1{,}5 = 5{,}5$.« -/
theorem kviz_premica (o : ℝ) : dist (1 : ℝ) 4 = 3 ∧ (4 + 1.5 : ℝ) = 5.5 ∧
    (Wbtw ℝ 1 4 o ∧ dist (1 : ℝ) 4 = 2 * dist 4 o ↔ o = 5.5) ∧ dist (4 : ℝ) 5.5 = 3 / 2 := by
  have h2 : dist (4 : ℝ) 5.5 = 3 / 2 := by norm_num [Real.dist_eq, abs_of_neg]
  have h1 : dist (1 : ℝ) 4 = 3 := by norm_num [Real.dist_eq]
  refine ⟨h1, by norm_num, ⟨fun ⟨h, hd⟩ => ?_, ?_⟩, h2⟩
  · have ho := (v_iz_t_o (1 : ℝ) 4 o h hd).2
    simp only [smul_eq_mul] at ho
    norm_num; linarith
  · rintro rfl
    exact ⟨⟨2 / 3, by norm_num, by norm_num [AffineMap.lineMap_apply]⟩, by rw [h1, h2]; norm_num⟩

/-- Preveri se 5: obseg je 42, polobseg 21; 84 : 42 = 2 je polovica pravega polmera 84 : 21 = 4.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kviz-obseg
besedilo: »Delil si s celim obsegom $42\,\mathrm{m}$. V $P = r \cdot s$ je $s$ polobseg.« -/
theorem kviz_obseg : (13 + 14 + 15 : ℝ) = 42 ∧ (84 / 42 : ℝ) = 2 ∧ (42 / 2 : ℝ) = 21 ∧ (84 / 21 : ℝ) = 2 * (84 / 42) := by
  norm_num

/-- Preveri se 5: podvojena ploščina 14 · 12 = 168 bi dala 8; pravilno P = 84, r = 84/21.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kviz-podvojena
besedilo: »Ploščino si podvojil. $P = \frac{14 \cdot 12}{2} = 84\,\mathrm{m}^2$, nato $r = \frac{84}{21}$.« -/
theorem kviz_podvojena : (14 * 12 / 21 : ℝ) = 8 ∧ (14 * 12 / 2 : ℝ) = 84 ∧ (14 * 12 : ℝ) = 2 * 84 ∧ (84 / 21 : ℝ) = 4 := by
  norm_num

/-- Preveri se 5, razlaga: trikotnik s stranicami 13, 14, 15 ima višino na stranico 14 enako 12, P = 84, s = 21, r = 4.
trditev: MAT-TEK-SS/znacilne-tocke-trikotnika#kviz-miza
besedilo: »$P = \frac{14 \cdot 12}{2} = 84\,\mathrm{m}^2$, $s = 21\,\mathrm{m}$, $r = \frac{84}{21} = 4\,\mathrm{m}$.« -/
theorem kviz_miza {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (t : Affine.Triangle ℝ V)
    (ha : dist (t.points 1) (t.points 2) = 14) (hb : dist (t.points 2) (t.points 0) = 13)
    (hc : dist (t.points 0) (t.points 1) = 15) :
    t.height 0 = 12 ∧ t.volume = 14 * 12 / 2 ∧ (14 * 12 / 2 : ℝ) = 84 ∧ (14 + 13 + 15 : ℝ) / 2 = 21 ∧
      t.inradius = 84 / 21 ∧ (84 / 21 : ℝ) = 4 := by
  have hP : t.volume = 84 := by
    rw [Evklid.Generatorji.Obrazci8.heron t, ha, hb, hc,
      show ((14 + 13 + 15 : ℝ) / 2 * ((14 + 13 + 15) / 2 - 14) * ((14 + 13 + 15) / 2 - 13) * ((14 + 13 + 15) / 2 - 15)) =
        84 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hr := (Evklid.Generatorji.Obrazci12.vcrtana t).2.1
  have hv := (Evklid.Generatorji.Obrazci8.ploscina_visina t).2.2
  rw [ha, hP] at hv
  simp only [ha, hb, hc, hP] at hr
  exact ⟨by rw [hv]; norm_num, by rw [hP]; norm_num, by norm_num, by norm_num, by rw [hr]; norm_num, by norm_num⟩

example := kviz_miza (trik ⟨5, 12⟩ ⟨14, 0⟩ (by norm_num)) (razd_C 14 0 0 0 14 (by norm_num) (by norm_num))
  (razd_C 0 0 5 12 13 (by norm_num) (by norm_num)) (razd_C 5 12 14 0 15 (by norm_num) (by norm_num))

end Evklid.Lekcije.MAT_TEK_SS.ZnacilneTockeTrikotnika
