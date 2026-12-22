/-
Obrazci generatorjev nalog, štirinajsti sveženj (server/practice/generators/oblike-mat-os.js, polje `formula`, ki ga
učenec vidi pod »Pokaži formulo«): nove oblike nalog za matematiko OŠ (koti trikotnika, potence, koreni, površina
kvadra, podobnost). Večina so drugače zapisani obrazci iz prejšnjih svežnjev, zato se dokazi sklicujejo nanje.
Dogovori zapisa so v Obrazci.lean (koti v radianih: 180° = π).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci3
public import Evklid.Generatorji.Obrazci7
public import Evklid.Generatorji.Obrazci8
public import Evklid.Generatorji.Obrazci9

public section

namespace Evklid.Generatorji.Obrazci14

open Real EuclideanGeometry MeasureTheory

/-! ## Koti trikotnika -/

section Koti

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Koti trikotnika v razmerju x : y : z (α = x·e, β = y·e, γ = z·e, e je en del): e = 180°/(x + y + z).
obrazec: »1\ \text{del} = \dfrac{180^\circ}{\text{vsota delov}}« -/
theorem en_del (A B C : P) (hAB : A ≠ B) (x y z e : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hα : ∠ B A C = x * e) (hβ : ∠ A B C = y * e) (hγ : ∠ A C B = z * e) : e = π / (x + y + z) := by
  have h := (Obrazci3.vsota_kotov A B C hAB).1
  rw [hα, hβ, hγ] at h
  rw [eq_div_iff (by positivity)]
  linarith

/-- Enakokraki trikotnik z osnovnico AB (|CA| = |CB|): kot ob vrhu je γ = 180° − 2α.
obrazec: »\gamma = 180^\circ - 2 \cdot \alpha«
pogoj: »|CA| = |CB|« -/
theorem kot_ob_vrhu (A B C : P) (hAB : A ≠ B) (h : dist C A = dist C B) : ∠ A C B = π - 2 * ∠ B A C := by
  linarith [(Obrazci3.enakokraki A B C hAB h).2.2]

/-- Notranji kot β iz zunanjega kota γ' pri C (D leži na podaljšku AC čez C, γ' = ∠BCD): β = γ' − α.
obrazec: »\beta = \gamma' - \alpha« -/
theorem kot_iz_zunanjega (A B C D : P) (hAB : A ≠ B) (hD : ∠ A C D = π) : ∠ A B C = ∠ B C D - ∠ B A C := by
  linarith [(Obrazci3.zunanji_kot A B C D hAB hD).2]

end Koti

/-! ## Potence in koreni -/

/-- Potenca z naravnim eksponentom je produkt n enakih faktorjev (`Obrazci8.potenca_produkt`).
obrazec: »a^n = a \cdot a \cdot \ldots \cdot a« -/
theorem potenca_produkt (a : ℝ) (n : ℕ) : a ^ n = (List.replicate n a).prod := Obrazci8.potenca_produkt a n

/-- Potenci z enakim naravnim eksponentom (osnovi poljubni).
obrazec: »a^n \cdot b^n = (a \cdot b)^n« -/
theorem enak_eksponent (a b : ℝ) (n : ℕ) : a ^ n * b ^ n = (a * b) ^ n := (mul_pow a b n).symm

/-- Stranica kvadrata iz ploščine: S = a², a ≥ 0 (dolžina), zato a = √S.
obrazec: »a = \sqrt{S}« -/
theorem stranica_kvadrata (a S : ℝ) (ha : 0 ≤ a) (hS : S = a ^ 2) : a = √S := by rw [hS, sqrt_sq ha]

/-- Za a ≥ 0 (v nalogi je a naravno število); za a < 0 je √(a²) = −a (`Obrazci2.koren_kvadrata_abs`).
obrazec: »\sqrt{a^2} = a«
pogoj: »a \ge 0« -/
theorem koren_kvadrata (a : ℝ) (ha : 0 ≤ a) : √(a ^ 2) = a := sqrt_sq ha

/-- Kvadrat korena; a ≥ 0 je definicijsko območje korena.
obrazec: »\sqrt{a}^2 = a« -/
theorem kvadrat_korena (a : ℝ) (ha : 0 ≤ a) : √a ^ 2 = a := sq_sqrt ha

/-! ## Kvader -/

/-- Površina kvadra z robovi a, b, c je vsota ploščin šestih pravokotnih ploskev.
obrazec: »P = 2(ab + ac + bc)« -/
theorem povrsina_kvadra (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    let S := fun x y : ℝ => volume.real (Set.Icc (0 : Fin 2 → ℝ) ![x, y])
    S a b + S a b + S a c + S a c + S b c + S b c = 2 * (a * b + a * c + b * c) :=
  (Obrazci9.povrsina_kvadra a b c ha hb hc).1

/-! ## Podobnost -/

section Podobnost

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Podobna trikotnika: stranice trikotnika t' so k-kratnik istoležnih stranic t (k > 0). Ploščini (tu P, P') sta v
zvezi P' = k²·P, zato je k = √(P'/P).
obrazec: »P' = k^2 \cdot P«
obrazec: »k = \sqrt{\dfrac{P'}{P}}« -/
theorem ploscini_podobnih (t t' : Affine.Triangle ℝ P) (k : ℝ) (hk : 0 < k)
    (h1 : dist (t'.points 1) (t'.points 2) = k * dist (t.points 1) (t.points 2))
    (h2 : dist (t'.points 2) (t'.points 0) = k * dist (t.points 2) (t.points 0))
    (h3 : dist (t'.points 0) (t'.points 1) = k * dist (t.points 0) (t.points 1)) :
    t'.volume = k ^ 2 * t.volume ∧ k = √(t'.volume / t.volume) := by
  obtain ⟨h, hr, -⟩ := Obrazci8.podobna_trikotnika t t' k hk h1 h2 h3
  exact ⟨h, by rw [hr, sqrt_sq hk.le]⟩

/-- Talesov izrek (točke so vektorji): A, B, C nekolinearne, D na premici AB pred B (s < 1; v nalogi na
stranici, 0 < s < 1), E na premici AC, DE ∥ BC; tedaj |AD|/|DB| = |AE|/|EC|.
obrazec: »\dfrac{|AD|}{|DB|} = \dfrac{|AE|}{|EC|}«
pogoj: »DE \parallel BC« -/
theorem tales (A B C D E : V) (s u t : ℝ) (hind : ∀ m n : ℝ, m • (B - A) + n • (C - A) = 0 → m = 0 ∧ n = 0)
    (hs1 : s < 1) (hD : D = A + s • (B - A)) (hE : E = A + u • (C - A))
    (hDE : E - D = t • (C - B)) : dist A D / dist D B = dist A E / dist E C :=
  (Obrazci7.izrek_o_vzporednicah A B C D E s u t hind hD hE hDE hs1.ne).2.1

end Podobnost

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

private lemma pravi_kot : ∠ (1 : ℂ) 0 Complex.I = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]

/-- Trikotnik 0, 1, i ima kote 90°, 45°, 45° (razmerje 2 : 1 : 1). -/
private lemma koti_45 : ∠ (0 : ℂ) 1 Complex.I = π / 4 ∧ ∠ (0 : ℂ) Complex.I 1 = π / 4 := by
  have h := EuclideanGeometry.angle_eq_angle_of_dist_eq
    (show dist (0 : ℂ) 1 = dist (0 : ℂ) Complex.I by simp [dist_eq_norm])
  have hs := (Obrazci3.vsota_kotov (0 : ℂ) 1 Complex.I (by norm_num)).1
  rw [pravi_kot] at hs
  constructor <;> linarith

example := en_del (0 : ℂ) 1 Complex.I (by norm_num) 2 1 1 (π / 4) two_pos one_pos one_pos
  (by rw [pravi_kot]; ring) (by rw [koti_45.1]; ring) (by rw [koti_45.2]; ring)

example := kot_ob_vrhu (1 : ℂ) (-1) (2 * Complex.I) (by norm_num [Complex.ext_iff])
  (by simp only [Complex.dist_eq_re_im]; norm_num)

example := kot_iz_zunanjega (0 : ℂ) Complex.I (midpoint ℝ 0 2) 2 Complex.I_ne_zero.symm
  (EuclideanGeometry.angle_midpoint_eq_pi 0 2 (by norm_num))

example := stranica_kvadrata 3 9 (by norm_num) (by norm_num)
example := koren_kvadrata 7 (by norm_num)
example := kvadrat_korena 7 (by norm_num)
example := povrsina_kvadra 2 3 4 (by norm_num) (by norm_num) (by norm_num)

private lemma neodvisna (m n : ℝ) (h : m • ((4 : ℂ) - 0) + n • (3 * Complex.I - 0) = 0) : m = 0 ∧ n = 0 := by
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp at h1 h2
  exact ⟨h1, h2⟩

/-- Trikotnik 0, 4, 3i in vzporednica pri s = 1/4: |AD| : |DB| = |AE| : |EC| = 1 : 3. -/
example := tales (0 : ℂ) 4 (3 * Complex.I) (0 + (1 / 4 : ℝ) • (4 - 0)) (0 + (1 / 4 : ℝ) • (3 * Complex.I - 0))
  (1 / 4) (1 / 4) (1 / 4) neodvisna (by norm_num) rfl rfl (by module)

private lemma nekolinearne (A B C : ℂ) (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) :
    ¬Collinear ℝ ({A, B, C} : Set ℂ) := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨r, hr⟩ := hv B (by simp)
  obtain ⟨s, hs⟩ := hv C (by simp)
  apply h
  have h1 := congrArg Complex.re hr
  have h2 := congrArg Complex.im hr
  have h3 := congrArg Complex.re hs
  have h4 := congrArg Complex.im hs
  simp only [vadd_eq_add, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h1 h2 h3 h4
  rw [h1, h2, h3, h4]
  ring

/-- Trikotnik z oglišči A, B, C v ravnini ℂ. -/
private noncomputable def trikotnik (A B C : ℂ)
    (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) : Affine.Triangle ℝ ℂ :=
  ⟨![A, B, C], affineIndependent_iff_not_collinear_set.2 (nekolinearne A B C h)⟩

private lemma raztezek (x y : ℂ) : dist ((2 : ℝ) • x) ((2 : ℝ) • y) = 2 * dist x y := by
  rw [dist_smul₀, Real.norm_two]

private noncomputable abbrev t₁ : Affine.Triangle ℝ ℂ := trikotnik 0 1 Complex.I (by simp)

/-- Dvakrat povečan trikotnik t₁ (k = 2). -/
private noncomputable abbrev t₂ : Affine.Triangle ℝ ℂ :=
  trikotnik ((2 : ℝ) • 0) ((2 : ℝ) • 1) ((2 : ℝ) • Complex.I) (by simp)

example := ploscini_podobnih t₁ t₂ 2 two_pos (raztezek _ _) (raztezek _ _) (raztezek _ _)

end Primeri

end Evklid.Generatorji.Obrazci14
