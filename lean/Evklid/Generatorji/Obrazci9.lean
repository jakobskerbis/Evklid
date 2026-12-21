/-
Obrazci generatorjev nalog, deveti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci8.lean. Tu: obseg paralelograma, romba, enakokrakega trikotnika in trapeza,
zrcaljenje čez premico, Pitagorov izrek in kosinusni izrek za diagonalo, ploščina pravokotnika, paralelograma, romba in
trapeza, površina kvadra, enakokraki trapez, NSD iz prafaktorjev, aritmetična sredina in razpršenost, dotik krožnic,
diagonale večkotnika, vsota kotov štirikotnika, tetivni štirikotnik, obodni in središčni kot, tangenti iz točke,
kot med tangento in tetivo, simetrala kota, pravilni večkotnik (notranji in zunanji kot, vrteži), Mantlov izrek.
Dogovori zapisa so v Obrazci.lean (koti v radianih: 180° = π, 360° = 2π).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Modeli:
* Lik ABCD je zaporedje oglišč v realnem prostoru s skalarnim produktom; paralelogram: D − A = C − B; romb še
  |BC| = |AB|; deltoid: |AB| = |DA| in |BC| = |CD|. Obseg je vsota dolžin stranic. Katera dolžina je a, b, c, pove
  docstring vsakega izreka (npr. pri enakokrakem trikotniku je c = |AB| osnovnica, b = |BC| = |CA| krak).
* Ploščina lika in prostornina telesa sta Lebesguova mera (`volume`): pravokotnik [0, a] × [0, b] v ℝ² = Fin 2 → ℝ,
  kvader [0, a] × [0, b] × [0, c] v ℝ³; paralelogram z ogliščem A in stranicama u = AB, w = AD je A + {s·u + t·w :
  s, t ∈ [0, 1]} v `EuclideanSpace ℝ (Fin 2)`; v_a je dolžina pravokotnice w − t·u na u; trapez je lik med premicama
  nad [0, v] (osnovnici a in c sta navpični daljici pri x = 0 in x = v). Diagonali romba sta e = ‖u + w‖ in
  f = ‖w − u‖. Štirikotnik ABCD s pravokotnima diagonalama (deltoid, romb, kvadrat) je po premiku in vrtežu lik
  A(0, 0), B(t, f₁), C(e, 0), D(t, −f₂) z 0 < t < e: lik med lomljenkama −f₂·g in f₁·g, g(x) = min(x/t, (e − x)/(e − t));
  e = |AC|, f = |BD| = f₁ + f₂. Površina kvadra je vsota ploščin njegovih šestih ploskev: seznam ploskev
  (dve a × b, dve a × c, dve b × c) je del modela.
* Trapez je v ℂ (x = Re, y = Im) po premiku in vrtežu postavljen tako, da je A = 0, B = a na realni osi,
  D = (p, v), C = (p + c, v) z osnovnicama a = |AB| > c = |CD| (AB ∥ CD, ni paralelogram); enakokrak pomeni enaka
  kraka |BC| = |AD| = b. Simetrija (p = (a − c)/2, α = β, γ = δ) je dokazana, ne privzeta. D' = (p, 0) je nožišče
  višine iz D na AB.
* Razdalja točke T do premice (podprostora) s je |T T₀|, T₀ = pravokotna projekcija; T' je zrcalna slika (`reflection`).
* Statistika: x̄ = (Σ xᵢ)/n, σ² = (Σ (xᵢ − x̄)²)/n; pri frekvencah fᵢ x̄ = (Σ fᵢxᵢ)/Σ fᵢ in σ² = Σ fᵢ(xᵢ − x̄)²/Σ fᵢ.
* Krožnici se dotikata od zunaj (`Sphere.IsExtTangent`: skupna točka T leži na daljici O₁O₂) ali od znotraj
  (`Sphere.IsIntTangent`: skupna točka T, O₁ leži na daljici O₂T), kot v Mathlibu.
* N-kotnik (N = n + 3) ima oglišča 0, 1, …, N − 1 po vrsti; diagonala je par nesosednjih oglišč.
* Koti štirikotnika, krožnice in tangent so v ravnini (`finrank ℝ V = 2`, izbrana orientacija). Konveksen štirikotnik
  ABCD v pozitivni smeri: vsi štirje usmerjeni notranji koti (npr. ∡ B A D) imajo predznak +. Točki na istem loku
  tetive AB: usmerjena kota ∡ A C B in ∡ A D B imata enak predznak. C leži na večjem loku tetive AB, ko sta C in
  središče O na isti strani AB (enak predznak ∡ACB in ∡AOB), na manjšem, ko sta na nasprotnih.
  Krožnica je `Sphere` s središčem O = s.center; premica AT je tangenta v A (`IsTangentAt`). Kot med tangento AT in
  tetivo AB je enak obodnemu kotu ACB, kadar C leži na loku na drugi strani tetive kot T (enak predznak ∡TAB in
  ∡ACB). Simetrala kota AVB: točka T v notranjosti kota (∡AVT in ∡TVB imata predznak ∡AVB) z ∠AVT = ∠TVB;
  razdalja do kraka je razdalja do njegove nosilke (pravokotna projekcija na premico VA oz. VB).
* Pravilni n-kotnik: oglišča ω^j = exp(2πij/n) na enotski krožnici v ℂ; vrtež okoli središča za φ je z ↦ e^{iφ}·z;
  zunanji kot je α' = π − α.
* Graf je enostaven končen graf (`SimpleGraph`); »brez trikotnika« je `CliqueFree 3`.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci9

open Real EuclideanGeometry InnerProductGeometry MeasureTheory Pointwise Module

/-! ## Obseg, zrcaljenje, diagonale -/

section Obseg

variable {V P : Type*} [NormedAddCommGroup V] [MetricSpace P] [NormedAddTorsor V P]

/-- Obseg paralelograma (in pravokotnika): o = 2a + 2b = 2(a + b), zato a + b = o/2.
obrazec: »o = 2a + 2b«
obrazec: »o = 2(a + b)«
obrazec: »a + b = \dfrac{o}{2}« -/
theorem obseg_paralelograma (A B C D : P) (h : D -ᵥ A = C -ᵥ B) :
    dist A B + dist B C + dist C D + dist D A = 2 * dist A B + 2 * dist B C ∧
    dist A B + dist B C + dist C D + dist D A = 2 * (dist A B + dist B C) ∧
    dist A B + dist B C = (dist A B + dist B C + dist C D + dist D A) / 2 := by
  have hv : D -ᵥ C = A -ᵥ B := by
    rw [← vsub_sub_vsub_cancel_right D C A, h, vsub_sub_vsub_cancel_left]
  have h1 : dist C D = dist A B := by
    rw [dist_comm C D, dist_eq_norm_vsub V D C, dist_eq_norm_vsub V A B, hv]
  have h2 : dist D A = dist B C := by
    rw [dist_eq_norm_vsub V D A, h, ← dist_eq_norm_vsub V, dist_comm]
  refine ⟨?_, ?_, ?_⟩ <;> rw [h1, h2] <;> ring

/-- Obseg deltoida ABCD z a = |AB| = |DA| in b = |BC| = |CD|: o = 2a + 2b.
obrazec: »o = 2a + 2b« -/
theorem obseg_deltoida (A B C D : P) (h₁ : dist D A = dist A B) (h₂ : dist C D = dist B C) :
    dist A B + dist B C + dist C D + dist D A = 2 * dist A B + 2 * dist B C := by
  rw [h₁, h₂]; ring

/-- Obseg romba (in kvadrata): o = 4a.
obrazec: »o = 4a« -/
theorem obseg_romba (A B C D : P) (h : D -ᵥ A = C -ᵥ B) (hr : dist B C = dist A B) :
    dist A B + dist B C + dist C D + dist D A = 4 * dist A B := by
  rw [(obseg_paralelograma A B C D h).1, hr]
  ring

/-- Obseg enakokrakega trikotnika z osnovnico c = |AB| in krakoma b = |BC| = |CA|: o = c + 2b.
obrazec: »o = c + 2b« -/
theorem obseg_enakokrakega (A B C : P) (h : dist B C = dist C A) :
    dist B C + dist C A + dist A B = dist A B + 2 * dist C A := by
  rw [h]; ring

/-- Obseg enakokrakega trapeza z osnovnicama a = |AB|, c = |CD| in krakoma b = |BC| = |DA|: o = a + c + 2b.
obrazec: »o = a + c + 2b« -/
theorem obseg_enakokrakega_trapeza (A B C D : P) (h : dist B C = dist D A) :
    dist A B + dist B C + dist C D + dist D A = dist A B + dist C D + 2 * dist B C := by
  rw [h]; ring

end Obseg

section Liki

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Zrcalna slika T' točke T čez premico s: |TT'| = 2 · razdalja T do s, T' je od nožišča enako oddaljena kot T.
obrazec: »|TT'| = 2 \cdot \text{razdalja do } s«
obrazec: »|AA'| = 2 \cdot \text{razdalja do } p« -/
theorem zrcaljenje (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] (T : P) :
    dist T (reflection s T) = 2 * dist T (orthogonalProjection s T) ∧
    dist (reflection s T) (orthogonalProjection s T) = dist T (orthogonalProjection s T) := by
  have hm : (orthogonalProjection s T : P) ∈ s := orthogonalProjection_mem T
  have h2 : dist (reflection s T) (orthogonalProjection s T) = dist T (orthogonalProjection s T) := by
    rw [dist_comm, dist_reflection_eq_of_mem s hm, dist_comm]
  refine ⟨?_, h2⟩
  rw [reflection_apply', dist_eq_norm_vsub V, vsub_vadd_eq_vsub_sub]
  set p : P := (orthogonalProjection s T : P)
  rw [show T -ᵥ p - (p -ᵥ T) = (2 : ℝ) • (T -ᵥ p) by rw [two_smul, sub_eq_add_neg, neg_vsub_eq_vsub_rev],
    norm_smul, ← dist_eq_norm_vsub V]
  norm_num

/-- Zrcalna slika A' je od premice p oddaljena enako kot A (razdalja do p je razdalja do nožišča pravokotnice).
obrazec: »\text{razdalja } A \text{ do } p = \text{razdalja } A' \text{ do } p« -/
theorem razdalja_zrcalne (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] (T : P) :
    dist (reflection s T) (orthogonalProjection s (reflection s T)) = dist T (orthogonalProjection s T) := by
  rw [dist_orthogonalProjection_eq_infDist, dist_orthogonalProjection_eq_infDist,
    Metric.infDist_eq_iInf, Metric.infDist_eq_iInf]
  congr 1
  funext y
  rw [dist_comm, dist_reflection_eq_of_mem s y.2 T, dist_comm]

/-- Pitagorov izrek za diagonalo pravokotnika (kvadra) s stranicama a = |AB|, b = |BC|: e = √(a² + b²).
obrazec: »e = \sqrt{a^2 + b^2}« -/
theorem diagonala_pravokotnika (A B C : P) (h : ∠ A B C = π / 2) :
    dist A C = √(dist A B ^ 2 + dist B C ^ 2) := by
  rw [← dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two, dist_comm C B] at h
  rw [sq, sq, ← h, Real.sqrt_mul_self dist_nonneg]

/-- Diagonala e = |AC| paralelograma ABCD s stranicama a = |AB|, b = |BC| in kotom α = ∠DAB:
e² = a² + b² − 2ab·cos(π − α) (kot pri B je π − α).
obrazec: »e^2 = a^2 + b^2 - 2ab\cos(180^\circ - \alpha)« -/
theorem diagonala_paralelograma (A B C D : P) (h : D -ᵥ A = C -ᵥ B) :
    dist A C ^ 2 = dist A B ^ 2 + dist B C ^ 2 - 2 * dist A B * dist B C * Real.cos (π - ∠ D A B) := by
  have hang : ∠ A B C = π - ∠ D A B := by
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, ← h, ← neg_vsub_eq_vsub_rev A B,
      InnerProductGeometry.angle_neg_right, InnerProductGeometry.angle_comm]
    ring
  rw [← hang, sq, sq, sq, law_cos A B C, dist_comm C B]

/-- Dotik krožnic s središčema O₁, O₂ in polmeroma r₁, r₂: od zunaj |O₁O₂| = r₁ + r₂, od znotraj |O₁O₂| = r₂ − r₁.
obrazec: »|O_1O_2| = r_1 + r_2«
obrazec: »|O_1O_2| = r_2 - r_1« -/
theorem dotik_kroznic (s₁ s₂ : Sphere P) :
    (s₁.IsExtTangent s₂ → dist s₁.center s₂.center = s₁.radius + s₂.radius) ∧
    (s₁.IsIntTangent s₂ → dist s₁.center s₂.center = s₂.radius - s₁.radius) :=
  ⟨fun h => h.dist_center, fun h => h.dist_center⟩

end Liki

/-! ## Ploščine in površine -/

section Ploscine

/-- Pravokotnik [0, a] × [0, b] s ploščino p: b = p/a.
obrazec: »b = \dfrac{p}{a}« -/
theorem stranica_pravokotnika (a b : ℝ) (ha : 0 < a) (hb : 0 ≤ b) :
    b = volume.real (Set.Icc (0 : Fin 2 → ℝ) ![a, b]) / a := by
  rw [Measure.real, Real.volume_Icc_pi]
  simp [Fin.prod_univ_two, ENNReal.toReal_ofReal ha.le, ENNReal.toReal_ofReal hb]
  field_simp

/-- Kvader [0, a] × [0, b] × [0, c] s prostornino V: c = V/(ab) (višina h = c).
obrazec: »c = \dfrac{V}{a \cdot b}«
obrazec: »h = \dfrac{V}{a \cdot b}« -/
theorem rob_kvadra (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 ≤ c) :
    c = volume.real (Set.Icc (0 : Fin 3 → ℝ) ![a, b, c]) / (a * b) := by
  rw [Measure.real, Real.volume_Icc_pi]
  simp [Fin.prod_univ_three, ENNReal.toReal_ofReal ha.le, ENNReal.toReal_ofReal hb.le,
    ENNReal.toReal_ofReal hc]
  field_simp

/-- Površina kvadra z robovi a, b, c je vsota ploščin šestih pravokotnih ploskev: P = 2(ab + ac + bc); kocka P = 6a².
obrazec: »P = 6 \cdot a^2«
obrazec: »P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)«
obrazec: »P = 2(ab + bc + ac)« -/
theorem povrsina_kvadra (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    let S := fun x y : ℝ => volume.real (Set.Icc (0 : Fin 2 → ℝ) ![x, y])
    S a b + S a b + S a c + S a c + S b c + S b c = 2 * (a * b + a * c + b * c) ∧
    S a a + S a a + S a a + S a a + S a a + S a a = 6 * a ^ 2 := by
  intro S
  have hS : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → S x y = x * y := fun x y hx hy => by
    simp only [S, Measure.real, Real.volume_Icc_pi]
    simp [Fin.prod_univ_two, ENNReal.toReal_ofReal hx, ENNReal.toReal_ofReal hy]
  rw [hS a b ha hb, hS a c ha hc, hS b c hb hc, hS a a ha ha]
  constructor <;> ring

local notation "E2" => EuclideanSpace ℝ (Fin 2)

private lemma ploscina_ppd (u w : E2) :
    volume.real (parallelepiped ![u, w]) = |u 0 * w 1 - w 0 * u 1| := by
  rw [← (EuclideanSpace.basisFun (Fin 2) ℝ).addHaar_eq_volume, Measure.real, Measure.addHaar_parallelepiped,
    Module.Basis.det_apply, Matrix.det_fin_two, ENNReal.toReal_ofReal (abs_nonneg _)]
  simp [Module.Basis.toMatrix_apply]

private lemma norma2 (x : E2) : ‖x‖ = √(x 0 ^ 2 + x 1 ^ 2) := by
  rw [EuclideanSpace.norm_eq]
  simp [Fin.sum_univ_two, sq_abs]

/-- Paralelogram z ogliščem A in stranicama u = AB, w = AD: S = a·v_a, a = ‖u‖, v_a = ‖w − t·u‖ (w − t·u ⊥ u).
obrazec: »S = a \cdot v_a« -/
theorem ploscina_paralelograma (A u w : E2) (t : ℝ) (h : inner ℝ (w - t • u) u = 0) :
    volume.real (A +ᵥ parallelepiped ![u, w]) = ‖u‖ * ‖w - t • u‖ := by
  rw [Measure.real, measure_vadd, ← Measure.real, ploscina_ppd, norma2, norma2, ← Real.sqrt_mul (by positivity),
    ← Real.sqrt_sq_eq_abs]
  congr 1
  simp [PiLp.inner_apply, Fin.sum_univ_two] at h
  simp only [PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]
  linear_combination (-(u 0 * (w 0 - t * u 0) + u 1 * (w 1 - t * u 1))) * h

/-- Romb (‖u‖ = ‖w‖) z diagonalama e = ‖u + w‖ in f = ‖w − u‖: S = e·f/2.
obrazec: »S = \dfrac{e \cdot f}{2}« -/
theorem ploscina_romba (A u w : E2) (h : ‖u‖ = ‖w‖) :
    volume.real (A +ᵥ parallelepiped ![u, w]) = ‖u + w‖ * ‖w - u‖ / 2 := by
  rw [Measure.real, measure_vadd, ← Measure.real, ploscina_ppd, norma2, norma2]
  rw [norma2, norma2] at h
  have h2 := congrArg (· ^ 2) h
  simp only [Real.sq_sqrt (by positivity : (0:ℝ) ≤ u 0 ^ 2 + u 1 ^ 2),
    Real.sq_sqrt (by positivity : (0:ℝ) ≤ w 0 ^ 2 + w 1 ^ 2)] at h2
  rw [← sq_eq_sq₀ (abs_nonneg _) (by positivity), sq_abs, div_pow, mul_pow, Real.sq_sqrt (by positivity),
    Real.sq_sqrt (by positivity)]
  simp only [PiLp.add_apply, PiLp.sub_apply]
  linear_combination ((w 0 ^ 2 + w 1 ^ 2 - u 0 ^ 2 - u 1 ^ 2) / 4) * h2

/-- Trapez nad [0, v] med premicama: osnovnica a je navpična daljica pri x = 0, osnovnica c pri x = v, višina v:
S = (a + c)/2 · v.
obrazec: »p = \dfrac{(a + c) \cdot v}{2}«
obrazec: »p = \dfrac{a + c}{2} \cdot v«
obrazec: »S = \dfrac{a + c}{2} \cdot v« -/
theorem ploscina_trapeza (l₀ l₁ a c v : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hv : 0 < v) :
    volume.real (regionBetween (fun x => l₀ + (l₁ - l₀) * x / v) (fun x => l₀ + a + (l₁ + c - (l₀ + a)) * x / v)
      (Set.Icc 0 v)) = (a + c) / 2 * v := by
  rw [Measure.real, Measure.volume_eq_prod, volume_regionBetween_eq_integral
    (Continuous.integrableOn_Icc (by fun_prop)) (Continuous.integrableOn_Icc (by fun_prop)) measurableSet_Icc]
  · rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hv.le]
    have : (fun x => l₀ + a + (l₁ + c - (l₀ + a)) * x / v) - (fun x => l₀ + (l₁ - l₀) * x / v)
        = fun x => a + (c - a) / v * x := by
      funext x; simp only [Pi.sub_apply]; field_simp; ring
    rw [this]
    have hi : (∫ x in (0:ℝ)..v, (fun x => a + (c - a) / v * x) x) = a * v + (c - a) / v * (v ^ 2 / 2) := by
      show (∫ x in (0:ℝ)..v, (a + (c - a) / v * x)) = _
      have i1 : IntervalIntegrable (fun _ : ℝ => a) volume 0 v := intervalIntegrable_const
      have i2 : IntervalIntegrable (fun x : ℝ => (c - a) / v * x) volume 0 v :=
        (continuous_const.mul continuous_id).intervalIntegrable _ _
      rw [intervalIntegral.integral_add i1 i2, intervalIntegral.integral_const,
        intervalIntegral.integral_const_mul, integral_id]
      simp; ring
    rw [hi, show a * v + (c - a) / v * (v ^ 2 / 2) = (a + c) / 2 * v by field_simp; ring,
      ENNReal.toReal_ofReal (by positivity)]
  · intro x hx
    have h1 : 0 ≤ x / v := div_nonneg hx.1 hv.le
    have h2 : x / v ≤ 1 := (div_le_one hv).2 hx.2
    have : l₀ + a + (l₁ + c - (l₀ + a)) * x / v - (l₀ + (l₁ - l₀) * x / v) = a * (1 - x / v) + c * (x / v) := by
      field_simp; ring
    nlinarith [mul_nonneg ha (sub_nonneg.2 h2), mul_nonneg hc h1]

/-- Štirikotnik s pravokotnima diagonalama e = |AC| in f = |BD| = f₁ + f₂ (deltoid, romb, kvadrat): S = e·f/2.
obrazec: »S = \dfrac{e \cdot f}{2}« -/
theorem ploscina_pravokotni_diagonali (e t f₁ f₂ : ℝ) (ht : 0 < t) (hte : t < e) (hf₁ : 0 ≤ f₁) (hf₂ : 0 ≤ f₂) :
    volume.real (regionBetween (fun x => -f₂ * min (x / t) ((e - x) / (e - t)))
      (fun x => f₁ * min (x / t) ((e - x) / (e - t))) (Set.Icc 0 e)) = e * (f₁ + f₂) / 2 := by
  have he : 0 < e - t := by linarith
  have hg : ∀ x ∈ Set.Icc (0:ℝ) e, 0 ≤ min (x / t) ((e - x) / (e - t)) := fun x hx =>
    le_min (div_nonneg hx.1 ht.le) (div_nonneg (by linarith [hx.2]) he.le)
  rw [Measure.real, Measure.volume_eq_prod, volume_regionBetween_eq_integral
    (Continuous.integrableOn_Icc (by fun_prop)) (Continuous.integrableOn_Icc (by fun_prop)) measurableSet_Icc]
  · rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by linarith)]
    have hfun : (fun x => f₁ * min (x / t) ((e - x) / (e - t))) - (fun x => -f₂ * min (x / t) ((e - x) / (e - t)))
        = fun x => (f₁ + f₂) * min (x / t) ((e - x) / (e - t)) := by
      funext x; simp only [Pi.sub_apply]; ring
    rw [hfun, intervalIntegral.integral_const_mul]
    have hc : Continuous fun x : ℝ => min (x / t) ((e - x) / (e - t)) := by fun_prop
    rw [← intervalIntegral.integral_add_adjacent_intervals (b := t) (hc.intervalIntegrable _ _)
      (hc.intervalIntegrable _ _)]
    have h1 : (∫ x in (0:ℝ)..t, min (x / t) ((e - x) / (e - t))) = ∫ x in (0:ℝ)..t, x / t := by
      apply intervalIntegral.integral_congr
      intro x hx
      rw [Set.uIcc_of_le ht.le] at hx
      apply min_eq_left
      rw [div_le_div_iff₀ ht he]
      nlinarith [hx.1, hx.2]
    have h2 : (∫ x in t..e, min (x / t) ((e - x) / (e - t))) = ∫ x in t..e, (e - x) / (e - t) := by
      apply intervalIntegral.integral_congr
      intro x hx
      rw [Set.uIcc_of_le hte.le] at hx
      apply min_eq_right
      rw [div_le_div_iff₀ he ht]
      nlinarith [hx.1, hx.2]
    have hval : (∫ x in (0:ℝ)..t, x / t) + (∫ x in t..e, (e - x) / (e - t)) = e / 2 := by
      rw [intervalIntegral.integral_div, intervalIntegral.integral_div, integral_id,
        intervalIntegral.integral_sub intervalIntegrable_const intervalIntegral.intervalIntegrable_id,
        integral_id, intervalIntegral.integral_const, smul_eq_mul]
      field_simp; ring
    rw [h1, h2, hval, ENNReal.toReal_ofReal (mul_nonneg (by linarith) (by linarith))]
    ring
  · intro x hx
    have := hg x hx
    nlinarith

end Ploscine

/-! ## Enakokraki trapez -/

section Trapez

open Complex

local notation "cj" => starRingEnd ℂ

private lemma kot_zrcalno (a : ℝ) (x y z : ℂ) : ∠ ((a : ℂ) - cj x) (a - cj y) (a - cj z) = ∠ x y z := by
  let f : ℂ ≃ₗᵢ[ℝ] ℂ := Complex.conjLIE.trans (LinearIsometryEquiv.neg ℝ)
  have h := f.toLinearIsometry.angle_map (x - y) (z - y)
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  convert h using 2 <;> simp [f, map_sub] <;> ring

/-- Enakokraki trapez ABCD (A = 0, B = a, C = (p + c, v), D = (p, v), c < a, kraka |BC| = |AD| = b) z nožiščem
D' = (p, 0): v² = b² − ((a − c)/2)², |AD'| = (a − c)/2, α = β in γ = δ.
obrazec: »v^2 = b^2 - \left(\dfrac{a - c}{2}\right)^2«
obrazec: »|AD'| = \dfrac{a - c}{2}«
obrazec: »\alpha = \beta,\quad \gamma = \delta« -/
theorem enakokraki_trapez (a c p h : ℝ) (hca : c < a)
    (hkrak : dist (a : ℂ) ⟨p + c, h⟩ = dist (0 : ℂ) ⟨p, h⟩) :
    let A : ℂ := 0
    let B : ℂ := a
    let C : ℂ := ⟨p + c, h⟩
    let D : ℂ := ⟨p, h⟩
    h ^ 2 = dist B C ^ 2 - ((a - c) / 2) ^ 2 ∧ dist A ⟨p, 0⟩ = (a - c) / 2 ∧
    ∠ D A B = ∠ C B A ∧ ∠ A D C = ∠ B C D := by
  intro A B C D
  have hp : p = (a - c) / 2 := by
    have e := congrArg (· ^ 2) hkrak
    simp only [Complex.dist_eq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply] at e
    simp at e
    have : (c - a) * (2 * p + c - a) = 0 := by nlinarith [e]
    rcases mul_eq_zero.1 this with h1 | h1
    · exact absurd h1 (by linarith)
    · linarith
  have hσD : (a : ℂ) - cj D = C := by (apply Complex.ext <;> simp [C, D, hp]); ring
  have hσC : (a : ℂ) - cj C = D := by (apply Complex.ext <;> simp [C, D, hp]); ring
  have hσA : (a : ℂ) - cj A = B := by simp [A, B]
  have hσB : (a : ℂ) - cj B = A := by simp [A, B]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Complex.dist_eq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    simp [B, C, hp]
    ring
  · rw [Complex.dist_eq, show A - ⟨p, 0⟩ = ((-p : ℝ) : ℂ) by apply Complex.ext <;> simp [A],
      Complex.norm_real, Real.norm_eq_abs, abs_neg, abs_of_nonneg (by rw [hp]; linarith), hp]
  · rw [← kot_zrcalno a D A B, hσD, hσA, hσB]
  · rw [← kot_zrcalno a A D C, hσA, hσD, hσC]

end Trapez

/-! ## Števila, sredina in razpršenost, dotik krožnic -/

section Stevila

open Finset

/-- D(a, b) je produkt skupnih prafaktorjev, vsak z manjšim od obeh eksponentov.
obrazec: »D(a, b) = \text{produkt skupnih prafaktorjev}« -/
theorem nsd_prafaktorji (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) :
    Nat.gcd a b = (a.factorization ⊓ b.factorization).prod (fun p k => p ^ k) := by
  rw [← Nat.factorization_gcd ha hb]
  exact (Nat.prod_factorization_pow_eq_self (Nat.gcd_pos_of_pos_left b (Nat.pos_of_ne_zero ha)).ne').symm

/-- Vsota podatkov in vsota kvadratov iz sredine in razpršenosti: Σx = n·x̄, Σx² = n(σ² + x̄²), σ² = Σx²/n − x̄².
obrazec: »x_1 + \ldots + x_n = n \cdot \bar{x}«
obrazec: »x_1 + x_2 + \dots + x_N = N \cdot \bar x«
obrazec: »\sum x^2 = n(\sigma^2 + \bar{x}^2),\ \sigma^2 = \frac{\sum x^2}{n} - \bar{x}^2«
obrazec: »\sum x = n\bar{x},\ \sum x^2 = n(\sigma^2 + \bar{x}^2)« -/
theorem razprsenost (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) :
    let xs := (∑ i, x i) / n
    let σ2 := (∑ i, (x i - xs) ^ 2) / n
    ∑ i, x i = n * xs ∧ ∑ i, x i ^ 2 = n * (σ2 + xs ^ 2) ∧ σ2 = (∑ i, x i ^ 2) / n - xs ^ 2 := by
  intro xs σ2
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have h1 : ∑ i, x i = n * xs := by simp only [xs]; field_simp
  have h2 : ∑ i, (x i - xs) ^ 2 = ∑ i, x i ^ 2 - 2 * xs * ∑ i, x i + n * xs ^ 2 := by
    simp only [sub_sq, sum_add_distrib, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_sum]
    congr 1; congr 1; apply sum_congr rfl; intro i _; ring
  have h3 : ∑ i, x i ^ 2 = n * (σ2 + xs ^ 2) := by
    simp only [σ2]; rw [h2, h1]; field_simp; ring
  refine ⟨h1, h3, ?_⟩
  rw [h3]; field_simp; ring

/-- Razpršenost iz frekvenčne tabele: σ² = Σ f x²/Σ f − x̄².
obrazec: »\sigma^2 = \frac{\sum f x^2}{\sum f} - \bar{x}^2« -/
theorem razprsenost_frekvence (m : ℕ) (f x : Fin m → ℝ) (hf : 0 < ∑ i, f i) :
    let xs := (∑ i, f i * x i) / ∑ i, f i
    (∑ i, f i * (x i - xs) ^ 2) / ∑ i, f i = (∑ i, f i * x i ^ 2) / ∑ i, f i - xs ^ 2 := by
  intro xs
  have hF : (∑ i, f i) ≠ 0 := hf.ne'
  have e : ∑ i, f i * (x i - xs) ^ 2 = ∑ i, f i * x i ^ 2 - 2 * xs * ∑ i, f i * x i + xs ^ 2 * ∑ i, f i := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    apply sum_congr rfl; intro i _; ring
  rw [e]
  simp only [xs]
  field_simp
  ring

/-- Linearna preslikava podatkov y = a·x + b: σ_y² = a²σ_x² in σ_y = |a|σ_x.
obrazec: »y = ax + b:\ \sigma_y = |a|\sigma_x,\ \sigma_y^2 = a^2\sigma_x^2« -/
theorem razprsenost_linearna (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (a b : ℝ) :
    let s2 := fun z : Fin n → ℝ => (∑ i, (z i - (∑ j, z j) / n) ^ 2) / n
    s2 (fun i => a * x i + b) = a ^ 2 * s2 x ∧ √(s2 (fun i => a * x i + b)) = |a| * √(s2 x) := by
  intro s2
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have h : s2 (fun i => a * x i + b) = a ^ 2 * s2 x := by
    simp only [s2]
    have hm : (∑ j, (a * x j + b)) / n = a * ((∑ j, x j) / n) + b := by
      rw [sum_add_distrib, ← mul_sum, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
      field_simp
    have hk : ∀ i, (a * x i + b - (a * ((∑ j, x j) / n) + b)) ^ 2 = a ^ 2 * (x i - (∑ j, x j) / n) ^ 2 :=
      fun i => by ring
    rw [hm]
    simp_rw [hk, ← mul_sum, mul_div_assoc]
  refine ⟨h, ?_⟩
  rw [h, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq_eq_abs]

end Stevila

/-! ## Diagonale večkotnika -/

section Diagonale

/-- Oglišči i in j N-kotnika (oglišča 0, 1, …, N − 1 po vrsti) sta nesosednji, če j ≠ i in j ≠ i ± 1 (mod N). -/
@[expose] def nesosednji {N : ℕ} [NeZero N] (i j : Fin N) : Prop := j ≠ i ∧ j ≠ i + 1 ∧ i ≠ j + 1

instance {N : ℕ} [NeZero N] (i j : Fin N) : Decidable (nesosednji i j) := by
  unfold nesosednji; infer_instance

private lemma nesosednji_comm {N : ℕ} [NeZero N] (i j : Fin N) : nesosednji i j ↔ nesosednji j i := by
  unfold nesosednji; tauto

/-- Iz enega oglišča N-kotnika gre N − 3 diagonal.
obrazec: »d_1 = n - 3« -/
theorem diagonale_iz_oglisca (n : ℕ) (i : Fin (n + 3)) :
    (Finset.univ.filter (nesosednji i)).card = (n + 3) - 3 := by
  have hs : Finset.univ.filter (nesosednji i) = Finset.univ \ {i, i + 1, i - 1} := by
    ext j
    simp only [nesosednji, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_sdiff,
      Finset.mem_insert, Finset.mem_singleton, not_or]
    constructor
    · rintro ⟨h1, h2, h3⟩
      exact ⟨h1, h2, fun h => h3 (by rw [h]; abel)⟩
    · rintro ⟨h1, h2, h3⟩
      exact ⟨h1, h2, fun h => h3 (by rw [h]; abel)⟩
  have h1 : (1 : Fin (n + 3)) ≠ 0 := by simp
  have h2 : (1 + 1 : Fin (n + 3)) ≠ 0 := by
    rw [Ne, Fin.ext_iff, Fin.val_add, Fin.val_zero]
    have : ((1 : Fin (n + 3)) : ℕ) = 1 := by simp
    rw [this, Nat.mod_eq_of_lt (by omega)]
    omega
  have c3 : ({i, i + 1, i - 1} : Finset (Fin (n + 3))).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair]
    · intro h
      apply h2
      have : i + 1 - (i - 1) = 0 := by rw [h]; abel
      rw [← this]; abel
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      constructor
      · intro h; apply h1
        have : i + 1 - i = 0 := by rw [← h]; abel
        rw [← this]; abel
      · intro h; apply h1
        have : i - (i - 1) = 0 := by rw [← h]; abel
        rw [← this]; abel
  rw [hs, Finset.card_sdiff_of_subset (Finset.subset_univ _), c3, Finset.card_univ, Fintype.card_fin]

private lemma stevilo_diagonal (n : ℕ) :
    2 * (Finset.univ.filter (fun p : Fin (n + 3) × Fin (n + 3) => p.1 < p.2 ∧ nesosednji p.1 p.2)).card =
      (n + 3) * ((n + 3) - 3) := by
  set S := Finset.univ.filter (fun p : Fin (n + 3) × Fin (n + 3) => nesosednji p.1 p.2)
  have hS : S.card = (n + 3) * ((n + 3) - 3) := by
    rw [Finset.card_filter, Fintype.sum_prod_type]
    simp_rw [← Finset.card_filter, diagonale_iz_oglisca]
    simp
  have hsplit : S = S.filter (fun p => p.1 < p.2) ∪ S.filter (fun p => p.2 < p.1) := by
    ext ⟨i, j⟩
    simp only [S, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro h
      rcases lt_trichotomy i j with hij | hij | hij
      · exact Or.inl ⟨h, hij⟩
      · exact absurd hij.symm h.1
      · exact Or.inr ⟨h, hij⟩
    · rintro (h | h) <;> exact h.1
  have hdisj : Disjoint (S.filter (fun p => p.1 < p.2)) (S.filter (fun p => p.2 < p.1)) := by
    rw [Finset.disjoint_filter]
    intro p _ h1 h2
    exact lt_asymm h1 h2
  have hswap : (S.filter (fun p => p.2 < p.1)).card = (S.filter (fun p => p.1 < p.2)).card := by
    apply Finset.card_bij (fun p _ => (p.2, p.1))
    · intro p hp
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
      exact ⟨(nesosednji_comm _ _).1 hp.1, hp.2⟩
    · intro p _ q _ h
      simp only [Prod.mk.injEq] at h
      exact Prod.ext h.2 h.1
    · intro q hq
      refine ⟨(q.2, q.1), ?_, rfl⟩
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hq ⊢
      exact ⟨(nesosednji_comm _ _).1 hq.1, hq.2⟩
  have hlt : S.filter (fun p => p.1 < p.2) =
      Finset.univ.filter (fun p : Fin (n + 3) × Fin (n + 3) => p.1 < p.2 ∧ nesosednji p.1 p.2) := by
    ext p; simp [S, and_comm]
  have h2 : S.card = 2 * (S.filter (fun p => p.1 < p.2)).card := by
    conv_lhs => rw [hsplit]
    rw [Finset.card_union_of_disjoint hdisj, hswap]
    ring
  rw [← hlt, ← hS, h2]

/-- Število diagonal N-kotnika: d = N(N − 3)/2 = C(N, 2) − N.
obrazec: »d = \dfrac{n(n - 3)}{2}«
obrazec: »d = \dbinom{n}{2} - n« -/
theorem diagonale (n : ℕ) :
    let N := n + 3
    let d := (Finset.univ.filter (fun p : Fin N × Fin N => p.1 < p.2 ∧ nesosednji p.1 p.2)).card
    (d : ℝ) = N * (N - 3) / 2 ∧ (d : ℝ) = (N.choose 2 : ℝ) - N := by
  intro N d
  have h := stevilo_diagonal n
  have hd : (d : ℝ) = N * (N - 3) / 2 := by
    have : (2 * d : ℝ) = N * (N - 3) := by
      have := congrArg (fun x : ℕ => (x : ℝ)) h
      push_cast [Nat.cast_sub (by omega : 3 ≤ n + 3)] at this
      simpa [d, N] using this
    linarith
  refine ⟨hd, ?_⟩
  rw [hd, Nat.cast_choose_two]
  ring

end Diagonale

/-! ## Štirikotnik, krožnica, tangente in simetrala kota (v ravnini) -/

section Krog

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

private lemma kot_med [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (p₁ p₂ p₃ : P)
    (h : (∡ p₁ p₂ p₃).sign = 1) : 0 < ∠ p₁ p₂ p₃ ∧ ∠ p₁ p₂ p₃ < π := by
  have he := oangle_eq_angle_of_sign_eq_one h
  constructor
  · rcases (angle_nonneg p₁ p₂ p₃).lt_or_eq with h0 | h0
    · exact h0
    · rw [he, ← h0] at h; simp at h
  · rcases (angle_le_pi p₁ p₂ p₃).lt_or_eq with h0 | h0
    · exact h0
    · rw [he, h0] at h; simp at h

/-- Vsota notranjih kotov konveksnega štirikotnika ABCD (oglišča v pozitivni smeri) je 2π = 360°.
obrazec: »\alpha + \beta + \gamma + \delta = 360^\circ« -/
theorem vsota_kotov_stirikotnika [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (A B C D : P)
    (hA : (∡ B A D).sign = 1) (hB : (∡ C B A).sign = 1)
    (hC : (∡ D C B).sign = 1) (hD : (∡ A D C).sign = 1) :
    ∠ B A D + ∠ C B A + ∠ D C B + ∠ A D C = 2 * π := by
  have hBA := left_ne_of_oangle_sign_ne_zero (p₃ := D) (by rw [hA]; norm_num)
  have hDA := right_ne_of_oangle_sign_eq_one hA
  have hCB := left_ne_of_oangle_sign_ne_zero (p₃ := A) (by rw [hB]; norm_num)
  have hCA := left_ne_right_of_oangle_sign_eq_one hB
  have hDC := left_ne_of_oangle_sign_ne_zero (p₃ := B) (by rw [hC]; norm_num)
  have hBC := right_ne_of_oangle_sign_eq_one hC
  have hCD := right_ne_of_oangle_sign_eq_one hD
  have s : ∡ B A D + ∡ C B A + ∡ D C B + ∡ A D C = 0 := by
    rw [← oangle_add hBA hCA hDA, ← oangle_add hDC (hCA.symm) hBC]
    have t1 := oangle_add_oangle_add_oangle_eq_pi hBC hBA.symm hCA
    have t2 := oangle_add_oangle_add_oangle_eq_pi hCD hCA.symm hDA
    calc ∡ B A C + ∡ C A D + ∡ C B A + (∡ D C A + ∡ A C B) + ∡ A D C
        = (∡ C B A + ∡ B A C + ∡ A C B) + (∡ D C A + ∡ C A D + ∡ A D C) := by abel
      _ = 0 := by rw [t1, t2, Real.Angle.coe_pi_add_coe_pi]
  rw [oangle_eq_angle_of_sign_eq_one hA, oangle_eq_angle_of_sign_eq_one hB, oangle_eq_angle_of_sign_eq_one hC,
    oangle_eq_angle_of_sign_eq_one hD, ← Real.Angle.coe_add, ← Real.Angle.coe_add, ← Real.Angle.coe_add,
    Real.Angle.coe_eq_zero_iff] at s
  obtain ⟨k, hk⟩ := s
  have a1 := kot_med _ _ _ hA
  have a2 := kot_med _ _ _ hB
  have a3 := kot_med _ _ _ hC
  have a4 := kot_med _ _ _ hD
  rw [zsmul_eq_mul] at hk
  have lo : (0 : ℝ) < k := by
    by_contra h
    nlinarith [Real.pi_pos, not_lt.1 h]
  have hi : (k : ℝ) < 2 := by
    by_contra h
    nlinarith [Real.pi_pos, not_lt.1 h]
  have hk1 : k = 1 := by
    have : (0 : ℤ) < k := by exact_mod_cast lo
    have : k < 2 := by exact_mod_cast hi
    omega
  rw [← hk, hk1]
  simp

/-- Tetivni štirikotnik ABCD (oglišča na krožnici v pozitivni smeri): nasprotna kota merita skupaj π = 180°.
Izrek je zapisan za kota pri B in D (β + δ); za kota pri A in C (α + γ) ga uporabimo na ciklično preimenovanih
ogliščih (A, B, C, D) ↦ (D, A, B, C), ki so prav tako v pozitivni smeri.
obrazec: »\alpha + \gamma = 180^\circ«
obrazec: »\beta + \delta = 180^\circ«
obrazec: »\angle ABC + \angle ADC = 180^\circ«
obrazec: »\angle A + \angle C = 180^\circ«
obrazec: »\angle BAD + \angle BCD = 180^\circ« -/
theorem tetivni_stirikotnik [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B C D : P)
    (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (hBk : (∡ C B A).sign = 1) (hDk : (∡ A D C).sign = 1) :
    ∠ C B A + ∠ A D C = π := by
  have hAB := right_ne_of_oangle_sign_eq_one hBk
  have hCB := left_ne_of_oangle_sign_ne_zero (p₃ := A) (by rw [hBk]; norm_num)
  have hAD := left_ne_of_oangle_sign_ne_zero (p₃ := C) (by rw [hDk]; norm_num)
  have hCD := right_ne_of_oangle_sign_eq_one hDk
  have h := Sphere.two_zsmul_oangle_eq hC hB hD hA hCB.symm hAB.symm hCD.symm hAD.symm
  rw [oangle_rev A D C, smul_neg, ← sub_eq_zero, sub_neg_eq_add, ← smul_add,
    Real.Angle.two_zsmul_eq_zero_iff] at h
  rw [oangle_eq_angle_of_sign_eq_one hBk, oangle_eq_angle_of_sign_eq_one hDk, ← Real.Angle.coe_add] at h
  have a1 := kot_med _ _ _ hBk
  have a2 := kot_med _ _ _ hDk
  rcases h with h | h
  · rw [Real.Angle.coe_eq_zero_iff] at h
    obtain ⟨k, hk⟩ := h
    rw [zsmul_eq_mul] at hk
    have lo : (0 : ℝ) < k := by
      by_contra h
      nlinarith [Real.pi_pos, not_lt.1 h]
    have hi : (k : ℝ) < 1 := by
      by_contra h
      nlinarith [Real.pi_pos, not_lt.1 h]
    have : (0 : ℤ) < k := by exact_mod_cast lo
    have : k < 1 := by exact_mod_cast hi
    omega
  · rw [Real.Angle.angle_eq_iff_two_pi_dvd_sub] at h
    obtain ⟨k, hk⟩ := h
    have lo : (-1 : ℝ) < k := by nlinarith [Real.pi_pos]
    have hi : (k : ℝ) < 1 := by nlinarith [Real.pi_pos]
    have : (-1 : ℤ) < k := by exact_mod_cast lo
    have : k < 1 := by exact_mod_cast hi
    have hk0 : k = 0 := by omega
    rw [hk0] at hk
    simp at hk
    linarith

/-- Obodna kota nad isto tetivo AB na istem loku (C in D na isti strani AB) sta enaka; za ∠DBC = ∠DAC je
tetiva DC, vrha obodnih kotov pa B in A.
obrazec: »\angle ACB = \angle ADB«
obrazec: »\angle DBC = \angle DAC« -/
theorem obodna_kota [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B C D : P)
    (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (hCA : C ≠ A) (hCB : C ≠ B) (hDA : D ≠ A) (hDB : D ≠ B)
    (hstr : (∡ A C B).sign = (∡ A D B).sign) (hne : (∡ A C B).sign ≠ 0) :
    ∠ A C B = ∠ A D B := by
  have h := Sphere.two_zsmul_oangle_eq hA hC hD hB hCA hCB hDA hDB
  rw [Real.Angle.two_zsmul_eq_iff_eq hne hstr] at h
  rw [angle_eq_abs_oangle_toReal hCA.symm hCB.symm, angle_eq_abs_oangle_toReal hDA.symm hDB.symm, h]

/-- Obodni kot ACB, C na večjem loku tetive AB (C in središče O na isti strani AB: enak predznak ∡ACB in ∡AOB),
je pol središčnega kota AOB.
obrazec: »\text{obodni kot} = \tfrac{1}{2}\, \text{središčni kot}«
obrazec: »\angle ACB = \tfrac{1}{2} \angle AOB«
obrazec: »\angle AOB = 2\angle ACB« -/
theorem obodni_vecji [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B C : P)
    (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hCA : C ≠ A) (hCB : C ≠ B)
    (hne : (∡ A C B).sign ≠ 0) (hstr : (∡ A C B).sign = (∡ A s.center B).sign) :
    ∠ A s.center B = 2 * ∠ A C B ∧ ∠ A C B = 1 / 2 * ∠ A s.center B := by
  suffices hs : ∠ A s.center B = 2 * ∠ A C B from ⟨hs, by rw [hs]; ring⟩
  have h := Sphere.oangle_center_eq_two_zsmul_oangle hA hC hB hCA hCB
  have hO : (∡ A s.center B).sign ≠ 0 := hstr ▸ hne
  rw [h] at hstr
  rcases Real.Angle.sign_two_zsmul_eq_sign_iff.1 hstr.symm with hπ | hlt
  · exact absurd (by rw [hπ]; simp) hne
  · have hAO := left_ne_of_oangle_sign_ne_zero hO
    have hBO := right_ne_of_oangle_sign_ne_zero hO
    rw [angle_eq_abs_oangle_toReal hAO hBO, angle_eq_abs_oangle_toReal hCA.symm hCB.symm, h,
      Real.Angle.two_zsmul_toReal_eq_two_mul.2 ⟨by linarith [neg_abs_le (∡ A C B).toReal], by
        linarith [le_abs_self (∡ A C B).toReal]⟩, abs_mul, abs_two]

/-- Obodni kot ACB, C na manjšem loku tetive AB (C in O na nasprotnih straneh AB), je pol izbočenega središčnega kota
2π − ∠AOB.
obrazec: »\angle ACB = \frac{1}{2}\,\text{reflex}\,\angle AOB« -/
theorem obodni_manjsi [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B C : P)
    (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hCA : C ≠ A) (hCB : C ≠ B)
    (hne : (∡ A C B).sign ≠ 0) (hstr : (∡ A C B).sign = -(∡ A s.center B).sign) :
    ∠ A C B = 1 / 2 * (2 * π - ∠ A s.center B) := by
  have h := Sphere.oangle_center_eq_two_zsmul_oangle hA hC hB hCA hCB
  have hO : (∡ A s.center B).sign ≠ 0 := by intro h0; rw [h0] at hstr; exact hne (by simpa using hstr)
  have key : π ≤ 2 * ∠ A C B := by
    by_contra hlt
    push Not at hlt
    rw [h] at hstr
    have hθ : |(∡ A C B).toReal| < π / 2 := by
      rw [← angle_eq_abs_oangle_toReal hCA.symm hCB.symm]; linarith
    have e := Real.Angle.sign_two_zsmul_eq_sign_iff.2 (Or.inr hθ)
    rw [e] at hstr
    revert hstr hne
    generalize (∡ A C B).sign = t
    intro hne hstr
    cases t <;> simp_all
  rw [Sphere.angle_center_eq_two_pi_sub_two_mul_angle_of_pi_le_two_mul_angle hA hC hB hCA hCB key]
  ring

/-- Tangenti iz točke T se krožnice dotikata v A in B (konveksen štirikotnik OATB v pozitivni smeri):
∠AOB + ∠ATB = π = 180°.
obrazec: »\angle AOB + \angle APB = 180^\circ«
obrazec: »\angle AOB = 180^\circ - \angle APB« -/
theorem tangenti_iz_tocke [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B T : P)
    (hA : s.IsTangentAt A line[ℝ, A, T]) (hB : s.IsTangentAt B line[ℝ, B, T])
    (h1 : (∡ A s.center B).sign = 1) (h2 : (∡ T A s.center).sign = 1)
    (h3 : (∡ B T A).sign = 1) (h4 : (∡ s.center B T).sign = 1) :
    ∠ A s.center B + ∠ A T B = π := by
  have hs := vsota_kotov_stirikotnika s.center A T B h1 h2 h3 h4
  have a1 := hA.angle_eq_pi_div_two (right_mem_affineSpan_pair ℝ A T)
  have a2 := hB.angle_eq_pi_div_two (right_mem_affineSpan_pair ℝ B T)
  rw [angle_comm s.center B T, a2, a1, angle_comm B T A] at hs
  linarith

/-- Kot med tangento AT in tetivo AB je enak obodnemu kotu ACB nad to tetivo (C na loku, ki ne leži na strani T;
enak predznak usmerjenih kotov ∡TAB in ∡ACB).
obrazec: »\angle TAB = \angle ACB«
obrazec: »\angle PAB = \angle ACB« -/
theorem tangenta_tetiva [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (s : Sphere P) (A B C T : P)
    (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s)
    (htan : s.IsTangentAt A line[ℝ, A, T]) (hTA : T ≠ A) (hCA : C ≠ A) (hCB : C ≠ B)
    (hstr : (∡ T A B).sign = (∡ A C B).sign) (hne : (∡ T A B).sign ≠ 0) :
    ∠ T A B = ∠ A C B := by
  have h := Sphere.two_zsmul_oangle_tangent_eq hA hB hC htan hTA hCA hCB
  rw [Real.Angle.two_zsmul_eq_iff_eq hne hstr] at h
  have hBA : B ≠ A := right_ne_of_oangle_sign_ne_zero hne
  rw [angle_eq_abs_oangle_toReal hTA hBA, angle_eq_abs_oangle_toReal hCA.symm hCB.symm, h]

/-- Točka T v notranjosti kota AVB je enako oddaljena od krakov VA in VB (od njunih nosilk) natanko tedaj, ko leži
na simetrali kota: ∠AVT = ∠TVB.
obrazec: »T \in s_{\alpha} \iff \text{razdalji do krakov sta enaki}« -/
theorem simetrala_kota [Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)] (V' A B T : P)
    (h0 : (∡ A V' B).sign ≠ 0) (hA : (∡ A V' T).sign = (∡ A V' B).sign)
    (hB : (∡ T V' B).sign = (∡ A V' B).sign) :
    dist T (orthogonalProjection line[ℝ, V', A] T) = dist T (orthogonalProjection line[ℝ, V', B] T) ↔
      ∠ A V' T = ∠ T V' B := by
  have hi : AffineIndependent ℝ ![A, V', B] :=
    oangle_ne_zero_and_ne_pi_iff_affineIndependent.1 (Real.Angle.sign_ne_zero_iff.1 h0)
  have ha : AffineIndependent ℝ ![V', A, B] := by
    rw [affineIndependent_iff_not_collinear_set] at hi ⊢
    rwa [Set.insert_comm]
  have hT : (∡ A V' T).sign ≠ 0 := by rw [hA]; exact h0
  have hT' : (∡ T V' B).sign ≠ 0 := by rw [hB]; exact h0
  rw [dist_orthogonalProjection_line_eq_iff_two_zsmul_oangle_eq ha,
    Real.Angle.two_zsmul_eq_iff_eq hT (hA.trans hB.symm),
    angle_eq_iff_oangle_eq_of_sign_eq (left_ne_of_oangle_sign_ne_zero hT) (right_ne_of_oangle_sign_ne_zero hT)
      (left_ne_of_oangle_sign_ne_zero hT') (right_ne_of_oangle_sign_ne_zero hT') (hA.trans hB.symm)]

end Krog

/-! ## Pravilni večkotnik -/

section Pravilni

open Complex

/-- Oglišče ω^j = exp(2πij/n) pravilnega n-kotnika, včrtanega enotski krožnici. -/
noncomputable def ogl (n : ℕ) (j : ℤ) : ℂ := Complex.exp (((2 * π * j / n : ℝ) : ℂ) * I)

private lemma ogl_razlika (n : ℕ) (j : ℤ) (d : ℤ) :
    ogl n (j + d) - ogl n j = ogl n j * (ogl n d - 1) := by
  unfold ogl
  rw [mul_sub, mul_one, ← Complex.exp_add]
  congr 2
  push_cast
  ring

private lemma exp_ne_one (θ : ℝ) (h0 : 0 < |θ|) (hπ : |θ| < 2 * π) : Complex.exp ((θ : ℂ) * I) ≠ 1 := by
  intro h
  rw [Complex.exp_eq_one_iff] at h
  obtain ⟨m, hm⟩ := h
  have := congrArg Complex.im hm
  simp at this
  rw [this, abs_mul, abs_mul, abs_of_pos Real.pi_pos, abs_two] at h0 hπ
  rcases lt_trichotomy m 0 with hm0 | hm0 | hm0
  · have : (1 : ℝ) ≤ |(m : ℝ)| := by
      rw [abs_of_neg (by exact_mod_cast hm0)]
      have : (m : ℝ) ≤ -1 := by exact_mod_cast (by omega : m ≤ -1)
      linarith
    nlinarith [Real.pi_pos]
  · subst hm0; simp at h0
  · have : (1 : ℝ) ≤ |(m : ℝ)| := by
      rw [abs_of_pos (by exact_mod_cast hm0)]
      exact_mod_cast (by omega : 1 ≤ m)
    nlinarith [Real.pi_pos]

/-- Notranji kot pravilnega n-kotnika: α = (n − 2)·π/n = (n − 2)·180°/n (enako za k-kotnik: α_k = 180°(k − 2)/k).
obrazec: »\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}«
obrazec: »\alpha_k = \dfrac{180^\circ (k-2)}{k}« -/
theorem notranji_kot (n : ℕ) (hn : 3 ≤ n) (j : ℤ) :
    ∠ (ogl n (j - 1)) (ogl n j) (ogl n (j + 1)) = (n - 2) * π / n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  set θ : ℝ := 2 * π / n with hθ
  have hθ0 : 0 < θ := by positivity
  have hθπ : θ < π := by
    rw [hθ, div_lt_iff₀ hn0]
    have : (3 : ℝ) ≤ n := by exact_mod_cast hn
    nlinarith [Real.pi_pos]
  have w1 : ogl n 1 = Complex.exp ((θ : ℂ) * I) := by simp [ogl, hθ]
  have wm : ogl n (-1) = Complex.exp ((-θ : ℝ) * I) := by
    simp [ogl, hθ]; ring_nf
  have hz : ogl n j ≠ 0 := Complex.exp_ne_zero _
  have hw1 : ogl n 1 - 1 ≠ 0 := by
    rw [w1, sub_ne_zero]
    exact exp_ne_one θ (by rw [abs_of_pos hθ0]; exact hθ0) (by rw [abs_of_pos hθ0]; linarith)
  have hwm1 : ogl n (-1) - 1 ≠ 0 := by
    rw [wm, sub_ne_zero]
    exact exp_ne_one (-θ) (by rw [abs_neg, abs_of_pos hθ0]; exact hθ0)
      (by rw [abs_neg, abs_of_pos hθ0]; linarith)
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_eq_add_neg j 1,
    ogl_razlika, ogl_razlika, Complex.angle_eq_abs_arg (mul_ne_zero hz hwm1) (mul_ne_zero hz hw1),
    mul_div_mul_left _ _ hz]
  have hq : (ogl n (-1) - 1) / (ogl n 1 - 1) = Complex.exp (((π - θ : ℝ) : ℂ) * I) := by
    rw [div_eq_iff hw1, wm, w1]
    have e1 : Complex.exp (((π - θ : ℝ) : ℂ) * I) = -Complex.exp ((-θ : ℝ) * I) := by
      rw [show (((π - θ : ℝ) : ℂ) * I) = ((-θ : ℝ) : ℂ) * I + π * I by push_cast; ring,
        Complex.exp_add, Complex.exp_pi_mul_I]; ring
    rw [e1, mul_sub, mul_one, neg_mul, ← Complex.exp_add]
    have : ((-θ : ℝ) : ℂ) * I + (θ : ℂ) * I = 0 := by push_cast; ring
    rw [this, Complex.exp_zero]; ring
  rw [hq, Complex.arg_exp_mul_I, toIocMod_eq_self two_pi_pos |>.mpr ⟨by linarith, by linarith⟩,
    abs_of_pos (by linarith), hθ]
  field_simp

/-- Zunanji kot pravilnega n-kotnika α' = π − α = 2π/n = 360°/n, zato n = 360°/α' = 360°/(180° − α).
obrazec: »n = \dfrac{360^\circ}{\alpha'}«
obrazec: »n = \dfrac{360^\circ}{180^\circ - \alpha}« -/
theorem zunanji_kot (n : ℕ) (hn : 3 ≤ n) (j : ℤ) :
    π - ∠ (ogl n (j - 1)) (ogl n j) (ogl n (j + 1)) = 2 * π / n ∧
    (n : ℝ) = 2 * π / (π - ∠ (ogl n (j - 1)) (ogl n j) (ogl n (j + 1))) := by
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have h1 : π - ∠ (ogl n (j - 1)) (ogl n j) (ogl n (j + 1)) = 2 * π / n := by
    rw [notranji_kot n hn j]; field_simp; ring
  refine ⟨h1, ?_⟩
  rw [h1]; field_simp

/-- Vrtež okoli središča za kot φ preslika oglišča pravilnega n-kotnika nase natanko tedaj, ko je
φ = k · 2π/n = k · 360°/n za neko celo število k.
obrazec: »\varphi_k = k \cdot \dfrac{360^\circ}{n}« -/
theorem vrtez_simetrija (n : ℕ) (hn : 1 ≤ n) (φ : ℝ) :
    (∀ j : ℤ, ∃ j' : ℤ, Complex.exp ((φ : ℂ) * I) * ogl n j = ogl n j') ↔
      ∃ k : ℤ, φ = k * (2 * π / n) := by
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  constructor
  · intro h
    obtain ⟨j', hj'⟩ := h 0
    simp only [ogl, Int.cast_zero, mul_zero, zero_div, Complex.ofReal_zero, zero_mul,
      Complex.exp_zero, mul_one] at hj'
    rw [Complex.exp_eq_exp_iff_exists_int] at hj'
    obtain ⟨m, hm⟩ := hj'
    refine ⟨j' + m * n, ?_⟩
    have := congrArg Complex.im hm
    simp at this
    rw [this]; push_cast; field_simp
  · rintro ⟨k, rfl⟩ j
    refine ⟨k + j, ?_⟩
    unfold ogl
    rw [← Complex.exp_add]; congr 1; push_cast; ring

end Pravilni

/-! ## Grafi -/

section Grafi

open SimpleGraph Finset

/-- Mantlov izrek: graf brez trikotnikov z n točkami ima največ ⌊n²/4⌋ povezav.
obrazec: »|E| \le \left\lfloor \dfrac{n^2}{4} \right\rfloor« -/
theorem mantel {W : Type*} [Fintype W] [DecidableEq W] (G : SimpleGraph W) [DecidableRel G.Adj]
    (h : G.CliqueFree 3) : #G.edgeFinset ≤ Fintype.card W ^ 2 / 4 := by
  rw [← turanNumber_two]
  exact CliqueFree.card_edgeFinset_le h

/-- Meja je dosežena: polni dvodelni graf z delnima množicama velikosti ⌊n/2⌋ in ⌈n/2⌉ (Turánov graf) nima
trikotnika in ima ⌊n²/4⌋ povezav. -/
theorem mantel_dosezena (n : ℕ) :
    (turanGraph n 2).CliqueFree 3 ∧ #(turanGraph n 2).edgeFinset = n ^ 2 / 4 :=
  ⟨turanGraph_cliqueFree (by norm_num), turanNumber_two⟩

end Grafi

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

open Complex

attribute [local instance] Complex.finrank_real_complex_fact

private noncomputable instance orientacija : Module.Oriented ℝ ℂ (Fin 2) := ⟨Complex.orientation⟩

private lemma znak (x y z : ℂ) :
    (∡ x y z).sign = SignType.sign ((starRingEnd ℂ (x - y) * (z - y)).im) := by
  rw [EuclideanGeometry.oangle, vsub_eq_sub, vsub_eq_sub]
  show (Complex.orientation.oangle (x - y) (z - y)).sign = _
  rw [Complex.oangle]
  rcases eq_or_ne (starRingEnd ℂ (x - y) * (z - y)) 0 with h | h
  · rw [h]; simp
  · rw [Real.Angle.sign, Real.Angle.sin_coe, Complex.sin_arg, div_eq_mul_inv, sign_mul,
      sign_pos (inv_pos.2 (norm_pos_iff.2 h)), mul_one]

private lemma pravi_kot (x y z : ℂ) (h : (starRingEnd ℂ (x - y) * (z - y)).re = 0) : ∠ x y z = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub,
    vsub_eq_sub, Complex.inner, mul_comm]
  exact h

private noncomputable abbrev krog : EuclideanGeometry.Sphere ℂ := ⟨0, 1⟩

private lemma na_krogu (z : ℂ) (h : ‖z‖ = 1) : z ∈ krog := by
  rw [EuclideanGeometry.mem_sphere, dist_zero_right]; exact h

private lemma razlicni (x y : ℂ) (h : x.re ≠ y.re ∨ x.im ≠ y.im) : x ≠ y := by
  rintro rfl; simp at h

private noncomputable abbrev e₁ : EuclideanSpace ℝ (Fin 2) := EuclideanSpace.single 0 1
private noncomputable abbrev e₂ : EuclideanSpace ℝ (Fin 2) := EuclideanSpace.single 1 1

-- kvadrat 0, 1, 1 + i, i
example := obseg_paralelograma (0 : ℂ) 1 (1 + I) I (by simp)
example := obseg_romba (0 : ℂ) 5 (8 + 4 * I) (3 + 4 * I) (by rw [vsub_eq_sub, vsub_eq_sub]; ring) (by
  simp [Complex.dist_eq, Complex.norm_def, Complex.normSq_apply]; norm_num)
example := obseg_deltoida (0 : ℂ) 1 (2 + 2 * I) I (by simp) (by
  simp [Complex.dist_eq, Complex.norm_def, Complex.normSq_apply]; norm_num)
example := diagonala_paralelograma (0 : ℂ) 2 (3 + I) (1 + I) (by simp; ring)
-- enakokraki trikotnik 0, 2, 1 + i in enakokraki trapez 0, 3, 2 + i, 1 + i
example := obseg_enakokrakega (0 : ℂ) 2 (1 + I) (by
  rw [Complex.dist_eq, Complex.dist_eq, show (2 : ℂ) - (1 + I) = starRingEnd ℂ (1 + I - 0) by
    apply Complex.ext <;> simp; norm_num, Complex.norm_conj])
example := obseg_enakokrakega_trapeza (0 : ℂ) 3 (2 + I) (1 + I) (by
  rw [Complex.dist_eq, Complex.dist_eq, show (3 : ℂ) - (2 + I) = starRingEnd ℂ (1 + I - 0) by
    apply Complex.ext <;> simp; norm_num, Complex.norm_conj])
-- zrcaljenje točke i čez realno os
example := zrcaljenje line[ℝ, (0 : ℂ), 1] I
example := razdalja_zrcalne line[ℝ, (0 : ℂ), 1] I
example := diagonala_pravokotnika (1 : ℂ) 0 I (pravi_kot _ _ _ (by simp))
example := stranica_pravokotnika 2 3 (by norm_num) (by norm_num)
example := rob_kvadra 2 3 4 (by norm_num) (by norm_num) (by norm_num)
example := povrsina_kvadra 2 3 4 (by norm_num) (by norm_num) (by norm_num)
example := ploscina_paralelograma 0 e₁ (e₂ + e₁) 1 (by simp [EuclideanSpace.inner_single_left])
example := ploscina_romba 0 ((3 : ℝ) • e₁ + (4 : ℝ) • e₂) ((5 : ℝ) • e₁) (by
  rw [norma2, norma2]; simp; norm_num)
example := ploscina_pravokotni_diagonali 4 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := ploscina_trapeza 0 1 3 1 2 (by norm_num) (by norm_num) (by norm_num)
example := enakokraki_trapez 4 2 1 1 (by norm_num) (by
  simp [Complex.dist_eq, Complex.norm_def, Complex.normSq_apply]; norm_num)
example := nsd_prafaktorji 12 18 (by norm_num) (by norm_num)
example := razprsenost 3 (by norm_num) (fun i => (i : ℝ))
example := razprsenost_frekvence 2 (fun i => (i : ℝ) + 1) (fun i => (i : ℝ)) (by simp [Fin.sum_univ_two]; norm_num)
example := razprsenost_linearna 3 (by norm_num) (fun i => (i : ℝ)) 2 1
-- krožnici s polmeroma 1 in 2 se dotikata od zunaj v 1, s polmeroma 2 in 3 od znotraj v 3
example := (dotik_kroznic (⟨0, 1⟩ : EuclideanGeometry.Sphere ℝ) ⟨3, 2⟩).1
  ⟨1, ⟨by rw [EuclideanGeometry.mem_sphere]; norm_num [Real.dist_eq],
    by rw [EuclideanGeometry.mem_sphere]; norm_num [Real.dist_eq],
    ⟨1 / 3, ⟨by norm_num, by norm_num⟩, by simp [AffineMap.lineMap_apply]⟩⟩⟩
example := (dotik_kroznic (⟨1, 2⟩ : EuclideanGeometry.Sphere ℝ) ⟨0, 3⟩).2
  ⟨3, ⟨by rw [EuclideanGeometry.mem_sphere]; norm_num [Real.dist_eq],
    by rw [EuclideanGeometry.mem_sphere]; norm_num [Real.dist_eq],
    ⟨1 / 3, ⟨by norm_num, by norm_num⟩, by simp [AffineMap.lineMap_apply]⟩⟩⟩
-- kvadrat 1, i, −1, −i na enotski krožnici (v pozitivni smeri)
example := vsota_kotov_stirikotnika (1 : ℂ) I (-1) (-I)
  (by rw [znak]; norm_num) (by rw [znak]; norm_num) (by rw [znak]; norm_num) (by rw [znak]; norm_num)
example := tetivni_stirikotnik krog (1 : ℂ) I (-1) (-I) (na_krogu _ (by simp)) (na_krogu _ (by simp))
  (na_krogu _ (by simp)) (na_krogu _ (by simp)) (by rw [znak]; norm_num) (by rw [znak]; norm_num)
example := obodna_kota krog (1 : ℂ) I (-1) (-I) (na_krogu _ (by simp)) (na_krogu _ (by simp))
  (na_krogu _ (by simp)) (na_krogu _ (by simp)) (razlicni _ _ (by simp; norm_num)) (razlicni _ _ (by simp))
  (razlicni _ _ (by simp)) (razlicni _ _ (by simp; norm_num)) (by rw [znak, znak]; norm_num)
  (by rw [znak]; norm_num)
-- C = −1 na večjem loku tetive 1, i; C = (3 + 4i)/5 na manjšem loku
example := obodni_vecji krog (1 : ℂ) I (-1) (na_krogu _ (by simp)) (na_krogu _ (by simp))
  (na_krogu _ (by simp)) (razlicni _ _ (by simp; norm_num)) (razlicni _ _ (by simp))
  (by rw [znak]; norm_num) (by rw [znak, znak]; norm_num)
example := obodni_manjsi krog (1 : ℂ) I ⟨3 / 5, 4 / 5⟩
  (na_krogu _ (by simp)) (na_krogu _ (by simp))
  (na_krogu _ (by simp [Complex.norm_def, Complex.normSq_apply]; norm_num))
  (razlicni _ _ (by simp)) (razlicni _ _ (by simp))
  (by rw [znak]; norm_num) (by rw [znak, znak]; norm_num)
-- tangenti iz 1 + i se dotikata v 1 in i
example := tangenti_iz_tocke krog (1 : ℂ) I (1 + I)
  (Sphere.IsTangentAt_of_angle_eq_pi_div_two (pravi_kot _ _ _ (by simp)) (na_krogu _ (by simp)))
  (Sphere.IsTangentAt_of_angle_eq_pi_div_two (pravi_kot _ _ _ (by simp)) (na_krogu _ (by simp)))
  (by rw [znak]; norm_num) (by rw [znak]; norm_num) (by rw [znak]; norm_num) (by rw [znak]; norm_num)
example := tangenta_tetiva krog (1 : ℂ) I (-1) (1 + I) (na_krogu _ (by simp)) (na_krogu _ (by simp))
  (na_krogu _ (by simp))
  (Sphere.IsTangentAt_of_angle_eq_pi_div_two (pravi_kot _ _ _ (by simp)) (na_krogu _ (by simp)))
  (razlicni _ _ (by simp)) (razlicni _ _ (by simp; norm_num)) (razlicni _ _ (by simp))
  (by rw [znak, znak]; norm_num) (by rw [znak]; norm_num)
example := simetrala_kota (0 : ℂ) 1 I (2 + I) (by rw [znak]; norm_num) (by rw [znak, znak]; norm_num)
  (by rw [znak, znak]; norm_num)
example := notranji_kot 5 (by norm_num) 0
example := zunanji_kot 9 (by norm_num) 0
example := vrtez_simetrija 5 (by norm_num) (2 * π / 5)
-- Turánov graf na 5 točkah (6 povezav)
example := mantel (SimpleGraph.turanGraph 5 2) (mantel_dosezena 5).1

end Primeri

end Evklid.Generatorji.Obrazci9
