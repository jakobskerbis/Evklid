/-
Obrazci generatorjev nalog, dvanajsti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi
pod »Pokaži formulo«); nadaljevanje Obrazci11.lean. Tu: včrtana krožnica (S = r·s), Eulerjev obrazec OI² = R² − 2Rr,
izrek o simetrali kota, Cevov in Menelajev izrek, Pitotov izrek, število trikotnikov pri podatkih SSA, kot med
tetivama, razdalja mimobežnic. Dogovori zapisa so v Obrazci.lean (koti v radianih: 180° = π).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Modeli:
* Trikotnik je Mathlibov `Affine.Triangle` (a = BC = dist p₁ p₂, b = CA, c = AB); ploščina `volume`, središče in
  polmer včrtane krožnice `incenter`, `inradius`, očrtane `circumcenter`, `circumradius`.
* Simetrala, Ceva, Menelaj, Pitot: točke so vektorji realnega prostora s skalarnim produktom; »A, B, C niso na
  premici« je linearna neodvisnost B − A in C − A; točka na stranici je dana s parametrom (npr. D = B + d(C − B),
  0 < d < 1), razmerja so razmerja razdalj. Pri Pitotu se krožnica (središče O, polmer r) dotika stranic v Tᵢ
  (OTᵢ ⟂ stranica, |OTᵢ| = r).
* SSA: dani a = BC, b = CA in kot α pri A (nasproti a); trikotnik je do skladnosti določen s tretjo stranico c > 0,
  zato je število nesklednih trikotnikov število rešitev c > 0 kosinusnega izreka a² = b² + c² − 2bc cos α.
* Tetive: krožnica je enotska krožnica v ℂ, A_k = e^{iθ_k} v pozitivnem vrstnem redu; lok med zaporednima točkama
  meri središčni kot θ_{k+1} − θ_k.
* Mimobežnici v ℝ³ (Fin 3 → ℝ, `⬝ᵥ` skalarni, `⨯₃` vektorski produkt): r = a₁ + λb₁, r = a₂ + μb₂; razdalja je
  najmanjša razdalja med točkama premic, |v| = √(v·v).
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8

public section

namespace Evklid.Generatorji.Obrazci12

/-! ## Včrtana krožnica in Eulerjev obrazec -/

section Trikotnik

open Real EuclideanGeometry

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]


/-- Ploščina trikotnika iz polmera včrtane krožnice (`inradius`) in polobsega s = (a + b + c)/2: S = r·s. -/
theorem ploscina_vcrtana (t : Affine.Triangle ℝ P) :
    let s := (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2
    t.volume = t.inradius * s := by
  intro s
  have h0 := t.volume_eq_height_mul (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide)
  have h1 := t.volume_eq_height_mul (i₁ := 1) (i₂ := 2) (i₃ := 0) (by decide) (by decide) (by decide)
  have h2 := t.volume_eq_height_mul (i₁ := 2) (i₂ := 0) (i₃ := 1) (by decide) (by decide) (by decide)
  have hS : 0 < t.volume := t.volume_pos
  have hr := t.inradius_eq_abs_inv_sum
  simp only [Affine.Simplex.excenterWeightsUnnorm, Finset.notMem_empty, ite_false, one_mul] at hr
  have hh0 : 0 < t.height 0 := t.height_pos 0
  have hh1 : 0 < t.height 1 := t.height_pos 1
  have hh2 : 0 < t.height 2 := t.height_pos 2
  have d0 : 0 < dist (t.points 1) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  have d1 : 0 < dist (t.points 2) (t.points 0) := dist_pos.2 (t.independent.injective.ne (by decide))
  have d2 : 0 < dist (t.points 0) (t.points 1) := dist_pos.2 (t.independent.injective.ne (by decide))
  rw [Fin.sum_univ_three] at hr
  rw [hr, abs_of_pos (by positivity)]
  have e0 : (t.height 0)⁻¹ = dist (t.points 1) (t.points 2) / (2 * t.volume) := by
    rw [h0]; field_simp
  have e1 : (t.height 1)⁻¹ = dist (t.points 2) (t.points 0) / (2 * t.volume) := by
    rw [h1]; field_simp
  have e2 : (t.height 2)⁻¹ = dist (t.points 0) (t.points 1) / (2 * t.volume) := by
    rw [h2]; field_simp
  rw [e0, e1, e2]
  simp only [s]
  field_simp

/-- S = r·s, r = S/s, s = S/r (r > 0 je polmer včrtane krožnice, s polobseg, S = p ploščina).
obrazec: »S = r \cdot s«
obrazec: »r = \frac{S}{s}«
obrazec: »s = \frac{S}{r}«
obrazec: »r = \dfrac{p}{s}« -/
theorem vcrtana (t : Affine.Triangle ℝ P) :
    let s := (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2
    t.volume = t.inradius * s ∧ t.inradius = t.volume / s ∧ s = t.volume / t.inradius := by
  intro s
  have h : t.volume = t.inradius * s := ploscina_vcrtana t
  have hr : 0 < t.inradius := t.inradius_pos
  have hs : 0 < s := by
    have := dist_pos.2 (t.independent.injective.ne (show (1 : Fin 3) ≠ 2 by decide))
    simp only [s]; positivity
  refine ⟨h, ?_, ?_⟩
  · rw [h]; field_simp
  · rw [h]; field_simp


/-- Uteži središča včrtane krožnice: a_i/(a + b + c) (a_i je stranica nasproti oglišča i). -/
private lemma utezi (t : Affine.Triangle ℝ P) :
    t.excenterWeights ∅ 0 = dist (t.points 1) (t.points 2) / (dist (t.points 1) (t.points 2) +
      dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) ∧
    t.excenterWeights ∅ 1 = dist (t.points 2) (t.points 0) / (dist (t.points 1) (t.points 2) +
      dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) ∧
    t.excenterWeights ∅ 2 = dist (t.points 0) (t.points 1) / (dist (t.points 1) (t.points 2) +
      dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) := by
  have h0 := t.volume_eq_height_mul (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide)
  have h1 := t.volume_eq_height_mul (i₁ := 1) (i₂ := 2) (i₃ := 0) (by decide) (by decide) (by decide)
  have h2 := t.volume_eq_height_mul (i₁ := 2) (i₂ := 0) (i₃ := 1) (by decide) (by decide) (by decide)
  have hS : 0 < t.volume := t.volume_pos
  have d0 : 0 < dist (t.points 1) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  have d1 : 0 < dist (t.points 2) (t.points 0) := dist_pos.2 (t.independent.injective.ne (by decide))
  have d2 : 0 < dist (t.points 0) (t.points 1) := dist_pos.2 (t.independent.injective.ne (by decide))
  have e0 : (t.height 0)⁻¹ = dist (t.points 1) (t.points 2) / (2 * t.volume) := by rw [h0]; field_simp
  have e1 : (t.height 1)⁻¹ = dist (t.points 2) (t.points 0) / (2 * t.volume) := by rw [h1]; field_simp
  have e2 : (t.height 2)⁻¹ = dist (t.points 0) (t.points 1) / (2 * t.volume) := by rw [h2]; field_simp
  have hs : ∑ i, (t.height i)⁻¹ = (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
      dist (t.points 0) (t.points 1)) / (2 * t.volume) := by
    rw [Fin.sum_univ_three, e0, e1, e2]; ring
  simp only [Affine.Simplex.excenterWeights, Affine.Simplex.excenterWeightsUnnorm, Finset.notMem_empty,
    ite_false, one_mul, Pi.smul_apply, smul_eq_mul, hs]
  refine ⟨?_, ?_, ?_⟩ <;> [rw [e0]; rw [e1]; rw [e2]] <;> field_simp

/-- Eulerjev obrazec: razdalja med središčema očrtane (O) in včrtane (I) krožnice, OI² = R² − 2Rr.
obrazec: »OI^2 = R^2 - 2Rr« -/
theorem euler (t : Affine.Triangle ℝ P) :
    dist t.circumcenter t.incenter ^ 2 = t.circumradius ^ 2 - 2 * t.circumradius * t.inradius := by
  obtain ⟨w0, w1, w2⟩ := utezi t
  set a := dist (t.points 1) (t.points 2)
  set b := dist (t.points 2) (t.points 0)
  set c := dist (t.points 0) (t.points 1)
  have d0 : 0 < a := dist_pos.2 (t.independent.injective.ne (by decide))
  have d1 : 0 < b := dist_pos.2 (t.independent.injective.ne (by decide))
  have d2 : 0 < c := dist_pos.2 (t.independent.injective.ne (by decide))
  have hS : 0 < t.volume := t.volume_pos
  have hsum : ∑ i, t.excenterWeights ∅ i = 1 := by
    rw [Fin.sum_univ_three, w0, w1, w2]; field_simp
  rw [dist_comm, Affine.Simplex.incenter_eq_affineCombination, dist_affineCombination_const_sq _ _ hsum]
  repeat rw [Fin.sum_univ_three]
  simp only [t.dist_circumcenter_eq_circumradius, dist_self, w0, w1, w2]
  rw [Evklid.Generatorji.Obrazci8.polmer_ocrtane t]
  have hr : t.inradius = 2 * t.volume / (a + b + c) := by
    have h := ploscina_vcrtana t
    simp only at h
    rw [eq_div_iff (by positivity)]
    linarith
  rw [hr, dist_comm (t.points 1) (t.points 0), dist_comm (t.points 2) (t.points 1), dist_comm (t.points 0) (t.points 2)]
  field_simp
  ring

end Trikotnik

/-! ## Simetrala kota, Ceva, Menelaj, Pitot -/

section Razmerja

open Real InnerProductGeometry
open scoped RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]


/-- Izrek o simetrali notranjega kota: D na stranici BC (D = B + λ(C − B), 0 ≤ λ ≤ 1) z ∠BAD = ∠DAC, A, B, C niso
na isti premici: BD/DC = AB/AC in BD = a·c/(b + c) (a = BC, b = CA, c = AB). Tretji del dokaže še implikacijo iz
obrazca: vsaka točka D' na BC z BD'/D'C = AB/AC ima BD' = a·c/(b + c).
obrazec: »\dfrac{BD}{DC} = \dfrac{AB}{AC} \Rightarrow BD = \dfrac{a c}{b + c}«
pogoj: »AD \text{ je simetrala kota pri } A« -/
theorem simetrala (A B C : V) (l : ℝ) (hl0 : 0 ≤ l) (hl1 : l ≤ 1)
    (hlin : LinearIndependent ℝ ![B - A, C - A])
    (hk : angle (B - A) (B + l • (C - B) - A) = angle (B + l • (C - B) - A) (C - A)) :
    ‖B + l • (C - B) - B‖ / ‖C - (B + l • (C - B))‖ = ‖B - A‖ / ‖C - A‖ ∧
    ‖B + l • (C - B) - B‖ = ‖C - B‖ * ‖B - A‖ / (‖C - A‖ + ‖B - A‖) ∧
    ∀ m : ℝ, 0 ≤ m → m ≤ 1 → ‖B + m • (C - B) - B‖ / ‖C - (B + m • (C - B))‖ = ‖B - A‖ / ‖C - A‖ →
      ‖B + m • (C - B) - B‖ = ‖C - B‖ * ‖B - A‖ / (‖C - A‖ + ‖B - A‖) := by
  set u := B - A
  set v := C - A
  have hd : B + l • (C - B) - A = (1 - l) • u + l • v := by
    simp only [u, v, sub_smul, one_smul, smul_sub]; abel
  rw [hd] at hk
  have hu : u ≠ 0 := hlin.ne_zero 0
  have hv : v ≠ 0 := hlin.ne_zero 1
  have hnu : 0 < ‖u‖ := norm_pos_iff.2 hu
  have hnv : 0 < ‖v‖ := norm_pos_iff.2 hv
  have hdn : (1 - l) • u + l • v ≠ 0 := by
    intro h0
    have := LinearIndependent.pair_iff.1 hlin (1 - l) l h0
    linarith [this.1, this.2]
  have hnd : 0 < ‖(1 - l) • u + l • v‖ := norm_pos_iff.2 hdn
  have hc := congrArg Real.cos hk
  rw [cos_angle, cos_angle] at hc
  have hcs : ⟪u, v⟫ < ‖u‖ * ‖v‖ := by
    rcases (real_inner_le_norm u v).lt_or_eq with h | h
    · exact h
    · exfalso
      have e := (inner_eq_norm_mul_iff_real (x := u) (y := v)).1 h
      have := LinearIndependent.pair_iff.1 hlin ‖v‖ (-‖u‖) (by rw [neg_smul, e, add_neg_cancel])
      linarith [this.1]
  have key : (1 - l) * ‖u‖ = l * ‖v‖ := by
    rw [div_eq_div_iff (by positivity) (by positivity)] at hc
    have hc2 : (⟪u, (1 - l) • u + l • v⟫ * ‖v‖ - ⟪(1 - l) • u + l • v, v⟫ * ‖u‖) *
        ‖(1 - l) • u + l • v‖ = 0 := by linear_combination hc
    rcases mul_eq_zero.1 hc2 with h | h
    · rw [inner_add_right, inner_add_left, inner_smul_right, inner_smul_right, inner_smul_left, inner_smul_left,
        real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq] at h
      simp only [conj_trivial] at h
      have h2 : ((1 - l) * ‖u‖ - l * ‖v‖) * (‖u‖ * ‖v‖ - ⟪u, v⟫) = 0 := by linear_combination h
      rcases mul_eq_zero.1 h2 with h3 | h3
      · linarith
      · linarith
    · linarith
  have hBD : B + l • (C - B) - B = l • (C - B) := by abel
  have hDC : C - (B + l • (C - B)) = (1 - l) • (C - B) := by
    simp only [sub_smul, one_smul]; abel
  have hCB : 0 < ‖C - B‖ := by
    rw [norm_pos_iff, sub_ne_zero]; intro hCB
    have huv : u = v := by simp only [u, v, hCB]
    have := LinearIndependent.pair_iff.1 hlin 1 (-1) (by rw [huv, neg_smul, one_smul, add_neg_cancel])
    linarith [this.1]
  have tretji : ∀ m : ℝ, 0 ≤ m → m ≤ 1 → ‖B + m • (C - B) - B‖ / ‖C - (B + m • (C - B))‖ = ‖u‖ / ‖v‖ →
      ‖B + m • (C - B) - B‖ = ‖C - B‖ * ‖u‖ / (‖v‖ + ‖u‖) := by
    intro m hm0 hm1 hr
    have hB : B + m • (C - B) - B = m • (C - B) := by abel
    have hC : C - (B + m • (C - B)) = (1 - m) • (C - B) := by simp only [sub_smul, one_smul]; abel
    rw [hB, hC, norm_smul, norm_smul, Real.norm_of_nonneg hm0, Real.norm_of_nonneg (by linarith)] at hr
    rw [hB, norm_smul, Real.norm_of_nonneg hm0]
    rcases (eq_or_lt_of_le hm1) with rfl | hm
    · simp only [sub_self, zero_mul, div_zero] at hr
      exact absurd hr.symm (by positivity)
    · have h1m : 0 < 1 - m := by linarith
      field_simp at hr
      rw [eq_div_iff (by positivity)]
      linear_combination ‖C - B‖ * hr
  rw [hBD, hDC, norm_smul, norm_smul, Real.norm_of_nonneg hl0, Real.norm_of_nonneg (by linarith)]
  have hl : l = ‖u‖ / (‖u‖ + ‖v‖) := by
    rw [eq_div_iff (by positivity)]; linarith
  refine ⟨?_, ?_, tretji⟩
  · have h1l : 0 < 1 - l := by
      rw [hl]; rw [sub_pos, div_lt_one (by positivity)]; linarith
    field_simp
    linarith [key]
  · rw [hl]; field_simp; ring


/-- Koeficienta točke P − A v bazi u = B − A, v = C − A sta enolična. -/
private lemma koef {u v : V} (h : LinearIndependent ℝ ![u, v]) {p q r s : ℝ}
    (e : p • u + q • v = r • u + s • v) : p = r ∧ q = s := by
  have := LinearIndependent.pair_iff.1 h (p - r) (q - s) (by rw [← sub_eq_zero] at e; rw [← e]; module)
  constructor <;> linarith [this.1, this.2]

/-- Cevov izrek: F = A + f(B − A) na AB, D = B + d(C − B) na BC, E = C + e(A − C) na CA (0 < f, d, e < 1), A, B, C
niso na premici; če se AD, BE in CF sekajo v točki P, je (AF/FB)·(BD/DC)·(CE/EA) = 1.
obrazec: »\dfrac{AF}{FB} \cdot \dfrac{BD}{DC} \cdot \dfrac{CE}{EA} = 1«
pogoj: »AD, BE, CF \text{ se sekajo v eni točki}« -/
theorem ceva (A B C P : V) (f d e x y z : ℝ) (hlin : LinearIndependent ℝ ![B - A, C - A])
    (hf0 : 0 < f) (hf1 : f < 1) (hd0 : 0 < d) (hd1 : d < 1) (he0 : 0 < e) (he1 : e < 1)
    (hx : P = A + x • ((B + d • (C - B)) - A)) (hy : P = B + y • ((C + e • (A - C)) - B))
    (hz : P = C + z • ((A + f • (B - A)) - C)) :
    dist A (A + f • (B - A)) / dist (A + f • (B - A)) B * (dist B (B + d • (C - B)) / dist (B + d • (C - B)) C) *
      (dist C (C + e • (A - C)) / dist (C + e • (A - C)) A) = 1 := by
  set u := B - A
  set v := C - A
  have e1 : P - A = (x * (1 - d)) • u + (x * d) • v := by
    rw [hx]; simp only [u, v]; module
  have e2 : P - A = (1 - y) • u + (y * (1 - e)) • v := by
    rw [hy]; simp only [u, v]; module
  have e3 : P - A = (z * f) • u + (1 - z) • v := by
    rw [hz]; simp only [u, v]; module
  obtain ⟨a1, a2⟩ := koef hlin (e1.symm.trans e2)
  obtain ⟨b1, b2⟩ := koef hlin (e1.symm.trans e3)
  have E1 : (1 - z) * (1 - d) - z * f * d = 0 := by linear_combination (-(1 - d)) * b2 + d * b1
  have E2 : z * (1 - f + f * e) - e = 0 := by linear_combination (b2 - a2) + (1 - e) * (b1 - a1)
  have hz0 : z ≠ 0 := by rintro rfl; linarith
  have G : f * d * e = (1 - f) * (1 - d) * (1 - e) := by
    have : (f * d * e - (1 - f) * (1 - d) * (1 - e)) * z = 0 := by linear_combination (-(1 - d)) * E2 - e * E1
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h hz0
  have hBA : 0 < ‖B - A‖ := norm_pos_iff.2 (hlin.ne_zero 0)
  have hCA : 0 < ‖C - A‖ := norm_pos_iff.2 (hlin.ne_zero 1)
  have hCB : 0 < ‖C - B‖ := by
    rw [norm_pos_iff, sub_ne_zero]; intro h
    have := LinearIndependent.pair_iff.1 hlin 1 (-1) (by simp [u, v, h])
    linarith [this.1]
  simp only [dist_eq_norm]
  rw [show A - (A + f • (B - A)) = -(f • (B - A)) by abel, show A + f • (B - A) - B = (1 - f) • -(B - A) by
      simp only [sub_smul, one_smul, smul_neg]; abel,
    show B - (B + d • (C - B)) = -(d • (C - B)) by abel, show B + d • (C - B) - C = (1 - d) • -(C - B) by
      simp only [sub_smul, one_smul, smul_neg]; abel,
    show C - (C + e • (A - C)) = -(e • (A - C)) by abel, show C + e • (A - C) - A = (1 - e) • -(A - C) by
      simp only [sub_smul, one_smul, smul_neg]; abel]
  simp only [norm_neg, norm_smul, Real.norm_of_nonneg hf0.le, Real.norm_of_nonneg hd0.le,
    Real.norm_of_nonneg he0.le, Real.norm_of_nonneg (by linarith : (0:ℝ) ≤ 1 - f),
    Real.norm_of_nonneg (by linarith : (0:ℝ) ≤ 1 - d), Real.norm_of_nonneg (by linarith : (0:ℝ) ≤ 1 - e)]
  have hAC : 0 < ‖A - C‖ := by rw [norm_sub_rev]; exact hCA
  have h1f : (0:ℝ) < 1 - f := by linarith
  have h1d : (0:ℝ) < 1 - d := by linarith
  have h1e : (0:ℝ) < 1 - e := by linarith
  field_simp
  linarith [G]

/-- Menelajev izrek za trikotnik ADC in premico skozi B, P, E: D = B + d(C − B) na BC (D med B in C), E = C + e(A − C)
na CA (0 < d, e < 1), A, B, C niso na premici, P je presečišče AD in BE; tedaj (AP/PD)·(DB/BC)·(CE/EA) = 1.
obrazec: »\dfrac{AP}{PD} \cdot \dfrac{DB}{BC} \cdot \dfrac{CE}{EA} = 1 \text{ (Menelaj za } \triangle ADC\text{)}«
pogoj: »D \in BC,\ E \in CA,\ P = AD \cap BE« -/
theorem menelaj (A B C P : V) (d e x y : ℝ) (hlin : LinearIndependent ℝ ![B - A, C - A])
    (hd0 : 0 < d) (hd1 : d < 1) (he0 : 0 < e) (he1 : e < 1)
    (hx : P = A + x • ((B + d • (C - B)) - A)) (hy : P = B + y • ((C + e • (A - C)) - B)) :
    dist A P / dist P (B + d • (C - B)) * (dist (B + d • (C - B)) B / dist B C) *
      (dist C (C + e • (A - C)) / dist (C + e • (A - C)) A) = 1 := by
  set u := B - A
  set v := C - A
  have e1 : P - A = (x * (1 - d)) • u + (x * d) • v := by rw [hx]; simp only [u, v]; module
  have e2 : P - A = (1 - y) • u + (y * (1 - e)) • v := by rw [hy]; simp only [u, v]; module
  obtain ⟨a1, a2⟩ := koef hlin (e1.symm.trans e2)
  have hK : 0 < 1 - e + d * e := by nlinarith
  have hxK : x * (1 - e + d * e) = 1 - e := by linear_combination (1 - e) * a1 + a2
  have hx0 : 0 < x := by
    by_contra h; push Not at h; nlinarith
  have hx1 : x < 1 := by
    by_contra h; push Not at h; nlinarith
  set D := B + d • (C - B)
  have hDA : D - A = (1 - d) • u + d • v := by simp only [D, u, v]; module
  have hDA0 : 0 < ‖D - A‖ := by
    rw [norm_pos_iff, hDA]; intro h0
    have := LinearIndependent.pair_iff.1 hlin (1 - d) d h0
    linarith [this.2]
  have hCB : 0 < ‖C - B‖ := by
    rw [norm_pos_iff, sub_ne_zero]; intro h
    have := LinearIndependent.pair_iff.1 hlin 1 (-1) (by simp [u, v, h])
    linarith [this.1]
  have hAC : 0 < ‖A - C‖ := by rw [norm_sub_rev]; exact norm_pos_iff.2 (hlin.ne_zero 1)
  simp only [dist_eq_norm]
  rw [show A - P = -(x • (D - A)) by rw [hx]; abel, show P - D = -((1 - x) • (D - A)) by rw [hx]; module,
    show D - B = d • (C - B) by simp only [D]; abel, norm_sub_rev B C,
    show C - (C + e • (A - C)) = -(e • (A - C)) by abel, show C + e • (A - C) - A = (1 - e) • -(A - C) by module]
  simp only [norm_neg, norm_smul, Real.norm_of_nonneg hx0.le, Real.norm_of_nonneg hd0.le,
    Real.norm_of_nonneg he0.le, Real.norm_of_nonneg (by linarith : (0:ℝ) ≤ 1 - x),
    Real.norm_of_nonneg (by linarith : (0:ℝ) ≤ 1 - e)]
  have h1x : (0:ℝ) < 1 - x := by linarith
  have h1e : (0:ℝ) < 1 - e := by linarith
  field_simp
  linarith [hxK]


/-- Dotikališče T na daljici PQ: OT ⟂ PQ. Dolžina tangente iz P: |PT|² = |PO|² − r². -/
private lemma tangenta (P Q T O : V) (hT : T ∈ segment ℝ P Q) (hp : ⟪P - Q, T - O⟫ = 0) :
    dist P T ^ 2 = dist P O ^ 2 - dist T O ^ 2 ∧ dist Q T ^ 2 = dist Q O ^ 2 - dist T O ^ 2 := by
  obtain ⟨θ, -, rfl⟩ := (segment_eq_image' ℝ P Q ▸ hT)
  have e1 : P - (P + θ • (Q - P)) = θ • (P - Q) := by
    rw [smul_sub, smul_sub]; abel
  have e2 : Q - (P + θ • (Q - P)) = (θ - 1) • (P - Q) := by
    simp only [sub_smul, one_smul, smul_sub]; abel
  have i1 : ⟪P - (P + θ • (Q - P)), P + θ • (Q - P) - O⟫ = 0 := by rw [e1, inner_smul_left, hp]; simp
  have i2 : ⟪Q - (P + θ • (Q - P)), P + θ • (Q - P) - O⟫ = 0 := by rw [e2, inner_smul_left, hp]; simp
  have k1 := norm_add_sq_eq_norm_sq_add_norm_sq_real i1
  have k2 := norm_add_sq_eq_norm_sq_add_norm_sq_real i2
  rw [show P - (P + θ • (Q - P)) + (P + θ • (Q - P) - O) = P - O by abel] at k1
  rw [show Q - (P + θ • (Q - P)) + (P + θ • (Q - P) - O) = Q - O by abel] at k2
  simp only [dist_eq_norm, sq]
  constructor <;> linarith

private lemma enaki (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x ^ 2 = y ^ 2) : x = y :=
  (pow_left_inj₀ hx hy two_ne_zero).1 h

/-- Pitotov izrek: štirikotnik ABCD z včrtano krožnico (središče O, polmer r; dotikališča T₁ ∈ AB, T₂ ∈ BC,
T₃ ∈ CD, T₄ ∈ DA, polmer OTᵢ je pravokoten na stranico): a + c = b + d (a = AB, b = BC, c = CD, d = DA).
obrazec: »a + c = b + d«
pogoj: »\text{štirikotnik ima včrtano krožnico}« -/
theorem pitot (A B C D O T₁ T₂ T₃ T₄ : V) (r : ℝ)
    (h₁ : T₁ ∈ segment ℝ A B) (h₂ : T₂ ∈ segment ℝ B C) (h₃ : T₃ ∈ segment ℝ C D) (h₄ : T₄ ∈ segment ℝ D A)
    (r₁ : dist T₁ O = r) (r₂ : dist T₂ O = r) (r₃ : dist T₃ O = r) (r₄ : dist T₄ O = r)
    (p₁ : ⟪A - B, T₁ - O⟫ = 0) (p₂ : ⟪B - C, T₂ - O⟫ = 0) (p₃ : ⟪C - D, T₃ - O⟫ = 0)
    (p₄ : ⟪D - A, T₄ - O⟫ = 0) :
    dist A B + dist C D = dist B C + dist D A := by
  obtain ⟨a1, b1⟩ := tangenta A B T₁ O h₁ p₁
  obtain ⟨b2, c2⟩ := tangenta B C T₂ O h₂ p₂
  obtain ⟨c3, d3⟩ := tangenta C D T₃ O h₃ p₃
  obtain ⟨d4, a4⟩ := tangenta D A T₄ O h₄ p₄
  rw [r₁] at a1 b1; rw [r₂] at b2 c2; rw [r₃] at c3 d3; rw [r₄] at d4 a4
  have hA : dist A T₁ = dist A T₄ := enaki _ _ dist_nonneg dist_nonneg (by rw [a1, a4])
  have hB : dist B T₁ = dist B T₂ := enaki _ _ dist_nonneg dist_nonneg (by rw [b1, b2])
  have hC : dist C T₂ = dist C T₃ := enaki _ _ dist_nonneg dist_nonneg (by rw [c2, c3])
  have hD : dist D T₃ = dist D T₄ := enaki _ _ dist_nonneg dist_nonneg (by rw [d3, d4])
  rw [← dist_add_dist_of_mem_segment h₁, ← dist_add_dist_of_mem_segment h₂, ← dist_add_dist_of_mem_segment h₃,
    ← dist_add_dist_of_mem_segment h₄]
  rw [dist_comm T₁ B, dist_comm T₂ C, dist_comm T₃ D, dist_comm T₄ A, hA, hB, hC, hD]
  ring

end Razmerja

/-! ## Število trikotnikov pri SSA -/

section SSA

open Real

/-- Rešitve naloge SSA: stranici b = CA in a = BC ter kot α pri A (nasproti a) določajo trikotnik do skladnosti
natanko s tretjo stranico c = AB > 0, ki ustreza kosinusnemu izreku a² = b² + c² − 2bc cos α. -/
def resitve (a b α : ℝ) : Set ℝ := {c | 0 < c ∧ a ^ 2 = b ^ 2 + c ^ 2 - 2 * b * c * cos α}

private lemma kvadrat (a b α : ℝ) :
    resitve a b α = {c | 0 < c ∧ (c - b * cos α) ^ 2 = a ^ 2 - (b * sin α) ^ 2} := by
  ext c
  simp only [resitve, Set.mem_ofPred_eq]
  have := sin_sq_add_cos_sq α
  constructor <;> rintro ⟨h0, h⟩ <;> exact ⟨h0, by nlinarith [h]⟩

/-- Pri D = s² > 0 sta rešitvi enačbe (c − p)² = D natanko p − s in p + s. -/
private lemma korena (p s D c : ℝ) (hs2 : s ^ 2 = D) : (c - p) ^ 2 = D ↔ c = p - s ∨ c = p + s := by
  constructor
  · intro he
    have : (c - (p - s)) * (c - (p + s)) = 0 := by rw [← hs2] at he; linear_combination he
    rcases mul_eq_zero.1 this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> rw [← hs2] <;> ring

/-- Število trikotnikov pri SSA, α ostri (0 < α < 90°), h = b·sin α: a < h → 0, a = h → 1, h < a < b → 2,
a ≥ b → 1.
obrazec: »\alpha < 90^\circ:\ a < h \to 0,\ a = h \to 1,\ h < a < b \to 2,\ a \ge b \to 1«
pogoj: »h = b \sin\alpha« -/
theorem ssa_ostri (a b α : ℝ) (ha : 0 < a) (hb : 0 < b) (hα0 : 0 < α) (hα : α < π / 2) :
    (a < b * sin α → (resitve a b α).ncard = 0) ∧ (a = b * sin α → (resitve a b α).ncard = 1) ∧
    (b * sin α < a → a < b → (resitve a b α).ncard = 2) ∧ (b ≤ a → (resitve a b α).ncard = 1) := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, hα⟩
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi hα0 (by linarith [pi_pos])
  have hsc := sin_sq_add_cos_sq α
  have hbc : 0 < b * cos α := mul_pos hb hc
  have hbs : 0 < b * sin α := mul_pos hb hs
  have hcos2 : (b * cos α) ^ 2 = b ^ 2 - (b * sin α) ^ 2 := by nlinarith
  rw [kvadrat]
  refine ⟨fun h => ?_, fun h => ?_, fun h1 h2 => ?_, fun h => ?_⟩
  · have hD : a ^ 2 - (b * sin α) ^ 2 < 0 := by nlinarith
    have : {c | 0 < c ∧ (c - b * cos α) ^ 2 = a ^ 2 - (b * sin α) ^ 2} = ∅ := by
      ext c
      simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and]
      intro _ he; nlinarith [sq_nonneg (c - b * cos α)]
    rw [this, Set.ncard_empty]
  · rw [Set.ncard_eq_one]; refine ⟨b * cos α, ?_⟩; ext c
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, h, sub_self]
    constructor
    · rintro ⟨_, he⟩; have := pow_eq_zero_iff (n := 2) two_ne_zero |>.1 he; linarith
    · rintro rfl; exact ⟨hbc, by ring⟩
  · have hD : 0 < a ^ 2 - (b * sin α) ^ 2 := by nlinarith
    set s := √(a ^ 2 - (b * sin α) ^ 2)
    have hs0 : 0 < s := Real.sqrt_pos.2 hD
    have hs2 : s ^ 2 = a ^ 2 - (b * sin α) ^ 2 := Real.sq_sqrt hD.le
    have h3 : s ^ 2 < (b * cos α) ^ 2 := by rw [hs2, hcos2]; nlinarith
    have hlt : s < b * cos α := lt_of_pow_lt_pow_left₀ 2 hbc.le h3
    have : {c | 0 < c ∧ (c - b * cos α) ^ 2 = a ^ 2 - (b * sin α) ^ 2} = {b * cos α - s, b * cos α + s} := by
      ext c; simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, korena _ _ _ c hs2]
      constructor
      · exact fun h => h.2
      · rintro (rfl | rfl)
        · exact ⟨by linarith, Or.inl rfl⟩
        · exact ⟨by linarith, Or.inr rfl⟩
    rw [this, Set.ncard_pair (by linarith)]
  · have hD : 0 < a ^ 2 - (b * sin α) ^ 2 := by nlinarith
    set s := √(a ^ 2 - (b * sin α) ^ 2)
    have hs0 : 0 < s := Real.sqrt_pos.2 hD
    have hs2 : s ^ 2 = a ^ 2 - (b * sin α) ^ 2 := Real.sq_sqrt hD.le
    have h3 : (b * cos α) ^ 2 ≤ s ^ 2 := by rw [hs2, hcos2]; nlinarith
    have hge : b * cos α ≤ s := le_of_pow_le_pow_left₀ two_ne_zero hs0.le h3
    rw [Set.ncard_eq_one]; refine ⟨b * cos α + s, ?_⟩; ext c
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, korena _ _ _ c hs2]
    constructor
    · rintro ⟨h0, h | h⟩
      · linarith
      · exact h
    · rintro rfl; exact ⟨by linarith, Or.inr rfl⟩

/-- Pri ostrem kotu α (0 < α < 90°) in h = b·sin α: h < a < b → 2 trikotnika, a = h → 1 (iz `ssa_ostri`).
obrazec: »h < a < b \to 2 \text{ rešitvi},\ a = h \to 1«
pogoj: »\alpha < 90^\circ,\ h = b \sin\alpha« -/
theorem ssa_ostri_dve (a b α : ℝ) (ha : 0 < a) (hb : 0 < b) (hα0 : 0 < α) (hα : α < π / 2) :
    (b * sin α < a → a < b → (resitve a b α).ncard = 2) ∧ (a = b * sin α → (resitve a b α).ncard = 1) :=
  ⟨(ssa_ostri a b α ha hb hα0 hα).2.2.1, (ssa_ostri a b α ha hb hα0 hα).2.1⟩

/-- Število trikotnikov pri SSA, α topi ali pravi (90° ≤ α < 180°): a > b → 1, a ≤ b → 0.
obrazec: »\alpha \ge 90^\circ:\ a > b \to 1,\ a \le b \to 0« -/
theorem ssa_topi (a b α : ℝ) (ha : 0 < a) (hb : 0 < b) (hα0 : π / 2 ≤ α) (hα : α < π) :
    (b < a → (resitve a b α).ncard = 1) ∧ (a ≤ b → (resitve a b α).ncard = 0) := by
  have hc : cos α ≤ 0 := cos_nonpos_of_pi_div_two_le_of_le hα0 (by linarith)
  have hsn : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi (by linarith [pi_pos]) hα.le
  have hsc := sin_sq_add_cos_sq α
  have hbc : b * cos α ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hb.le hc
  have hcos2 : (b * cos α) ^ 2 = b ^ 2 - (b * sin α) ^ 2 := by nlinarith
  rw [kvadrat]
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have hD : 0 < a ^ 2 - (b * sin α) ^ 2 := by nlinarith
    set s := √(a ^ 2 - (b * sin α) ^ 2)
    have hs0 : 0 < s := Real.sqrt_pos.2 hD
    have hs2 : s ^ 2 = a ^ 2 - (b * sin α) ^ 2 := Real.sq_sqrt hD.le
    have h3 : (-(b * cos α)) ^ 2 < s ^ 2 := by rw [neg_sq, hs2, hcos2]; nlinarith
    have hpos : 0 < b * cos α + s := by
      have := lt_of_pow_lt_pow_left₀ 2 hs0.le h3; linarith
    rw [Set.ncard_eq_one]; refine ⟨b * cos α + s, ?_⟩; ext c
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, korena _ _ _ c hs2]
    constructor
    · rintro ⟨h0, h | h⟩
      · linarith
      · exact h
    · rintro rfl; exact ⟨hpos, Or.inr rfl⟩
  · have : {c | 0 < c ∧ (c - b * cos α) ^ 2 = a ^ 2 - (b * sin α) ^ 2} = ∅ := by
      ext c
      simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and]
      intro h0 he
      have h4 : (c - b * cos α) ^ 2 ≤ (b * cos α) ^ 2 := by rw [he, hcos2]; nlinarith
      nlinarith
    rw [this, Set.ncard_empty]

end SSA

/-! ## Kot med tetivama -/

section Tetive

open Real Complex

/-- Tetiva krožnice: e^{iα} − e^{iγ} = 2 sin((α − γ)/2) · i · e^{i(α + γ)/2}. -/
private lemma tetiva (α γ : ℝ) :
    exp (α * I) - exp (γ * I) = (2 * Real.sin ((α - γ) / 2) : ℝ) * I * exp (((α + γ) / 2 : ℝ) * I) := by
  have hα : (α : ℂ) = ((α + γ) / 2 : ℝ) + ((α - γ) / 2 : ℝ) := by push_cast; ring
  have hγ : (γ : ℂ) = ((α + γ) / 2 : ℝ) - ((α - γ) / 2 : ℝ) := by push_cast; ring
  rw [hα, hγ]
  generalize ((α + γ) / 2 : ℝ) = m
  generalize ((α - γ) / 2 : ℝ) = d
  push_cast
  rw [Complex.sin]
  simp only [add_mul, sub_mul, Complex.exp_add, Complex.exp_sub, neg_mul, Complex.exp_neg]
  have h1 : exp (↑d * I) ≠ 0 := Complex.exp_ne_zero _
  field_simp
  ring_nf
  rw [I_sq]; ring

/-- Kot med tetivama: točke A_k = e^{iθ_k} na enotski krožnici v tem vrstnem redu (θ₁ < θ₂ < θ₃ < θ₄ < θ₁ + 2π),
tetivi A₁A₃ in A₂A₄ se sekata v P (P strogo med krajišči obeh). Lok A₁A₂ (brez A₃, A₄) ima središčni kot θ₂ − θ₁,
lok A₃A₄ pa θ₄ − θ₃; ∠A₁PA₂ = ½(lok A₁A₂ + lok A₃A₄). Dokaz je za enotsko krožnico in pozitivni obhod; poljubna
krožnica (podobnost) in negativni obhod (zrcaljenje) kot ohranita, zato velja splošno. Če se tetivi sekata zunaj
kroga, je kot polovica razlike lokov (ni zajeto).
obrazec: »\angle A_1 P A_2 = \tfrac{1}{2}(\text{lok } A_1A_2 + \text{lok } A_3A_4)«
pogoj: »\text{tetivi } A_1A_3 \text{ in } A_2A_4 \text{ se sekata v } P \text{ znotraj kroga}« -/
theorem kot_tetiv (θ₁ θ₂ θ₃ θ₄ : ℝ) (h12 : θ₁ < θ₂) (h23 : θ₂ < θ₃) (h34 : θ₃ < θ₄) (h41 : θ₄ < θ₁ + 2 * π)
    (P : ℂ) (h13 : Sbtw ℝ (exp (θ₃ * I)) P (exp (θ₁ * I))) (h24 : Sbtw ℝ (exp (θ₄ * I)) P (exp (θ₂ * I))) :
    EuclideanGeometry.angle (exp (θ₁ * I)) P (exp (θ₂ * I)) = ((θ₂ - θ₁) + (θ₄ - θ₃)) / 2 := by
  obtain ⟨⟨s, ⟨hs0, hs1⟩, hsP⟩, hP3, hP1⟩ := h13
  obtain ⟨⟨t, ⟨ht0, ht1⟩, htP⟩, hP4, hP2⟩ := h24
  have hs1' : s < 1 := lt_of_le_of_ne hs1 (by rintro rfl; apply hP1; rw [← hsP]; simp)
  have ht1' : t < 1 := lt_of_le_of_ne ht1 (by rintro rfl; apply hP2; rw [← htP]; simp)
  have e1 : exp (θ₁ * I) -ᵥ P = (1 - s) • (exp (θ₁ * I) - exp (θ₃ * I)) := by
    rw [← hsP, AffineMap.lineMap_apply]; simp only [vsub_eq_sub, vadd_eq_add]; module
  have e2 : exp (θ₂ * I) -ᵥ P = (1 - t) • (exp (θ₂ * I) - exp (θ₄ * I)) := by
    rw [← htP, AffineMap.lineMap_apply]; simp only [vsub_eq_sub, vadd_eq_add]; module
  rw [EuclideanGeometry.angle, e1, e2, InnerProductGeometry.angle_smul_left_of_pos _ _ (by linarith),
    InnerProductGeometry.angle_smul_right_of_pos _ _ (by linarith), tetiva, tetiva]
  have hs13 : Real.sin ((θ₁ - θ₃) / 2) < 0 := by
    have := Real.sin_pos_of_pos_of_lt_pi (x := (θ₃ - θ₁) / 2) (by linarith) (by linarith)
    rw [show (θ₁ - θ₃) / 2 = -((θ₃ - θ₁) / 2) by ring, Real.sin_neg]; linarith
  have hs24 : Real.sin ((θ₂ - θ₄) / 2) < 0 := by
    have := Real.sin_pos_of_pos_of_lt_pi (x := (θ₄ - θ₂) / 2) (by linarith) (by linarith)
    rw [show (θ₂ - θ₄) / 2 = -((θ₄ - θ₂) / 2) by ring, Real.sin_neg]; linarith
  set φ := -(((θ₂ - θ₁) + (θ₄ - θ₃)) / 2)
  have hq : (2 * Real.sin ((θ₁ - θ₃) / 2) : ℝ) * I * exp (((θ₁ + θ₃) / 2 : ℝ) * I) /
      ((2 * Real.sin ((θ₂ - θ₄) / 2) : ℝ) * I * exp (((θ₂ + θ₄) / 2 : ℝ) * I)) =
      ((Real.sin ((θ₁ - θ₃) / 2) / Real.sin ((θ₂ - θ₄) / 2) : ℝ) : ℂ) * exp (φ * I) := by
    have hφ : exp (φ * I) = exp (((θ₁ + θ₃) / 2 : ℝ) * I) / exp (((θ₂ + θ₄) / 2 : ℝ) * I) := by
      rw [← Complex.exp_sub]; congr 1; simp only [φ]; push_cast; ring
    rw [hφ]
    have : (Real.sin ((θ₂ - θ₄) / 2) : ℂ) ≠ 0 := by exact_mod_cast hs24.ne
    push_cast
    field_simp
  have hne1 : (2 * Real.sin ((θ₁ - θ₃) / 2) : ℝ) * I * exp (((θ₁ + θ₃) / 2 : ℝ) * I) ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero ?_ I_ne_zero) (Complex.exp_ne_zero _)
    exact_mod_cast (by linarith : 2 * Real.sin ((θ₁ - θ₃) / 2) ≠ 0)
  have hne2 : (2 * Real.sin ((θ₂ - θ₄) / 2) : ℝ) * I * exp (((θ₂ + θ₄) / 2 : ℝ) * I) ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero ?_ I_ne_zero) (Complex.exp_ne_zero _)
    exact_mod_cast (by linarith : 2 * Real.sin ((θ₂ - θ₄) / 2) ≠ 0)
  rw [Complex.angle_eq_abs_arg hne1 hne2, hq, arg_real_mul _ (div_pos_of_neg_of_neg hs13 hs24),
    Complex.exp_mul_I, arg_cos_add_sin_mul_I ⟨by simp only [φ]; linarith, by
      simp only [φ]; linarith⟩]
  simp only [φ, abs_neg]
  rw [abs_of_pos (by linarith)]

end Tetive

/-! ## Razdalja mimobežnic -/

section Mimobezni

open Matrix

/-- Dolžina vektorja v ℝ³: |v| = √(v·v). -/
noncomputable def dol (v : Fin 3 → ℝ) : ℝ := √(v ⬝ᵥ v)

private lemma kvadrat_nenegativen (v : Fin 3 → ℝ) : 0 ≤ v ⬝ᵥ v := by
  exact Finset.sum_nonneg fun i _ => mul_self_nonneg (v i)

/-- Razdalja mimobežnic r = a₁ + λb₁ in r = a₂ + μb₂ (b₁ × b₂ ≠ 0): najmanjša razdalja med točkama premic je
|(a₂ − a₁)·(b₁ × b₂)| / |b₁ × b₂| (dosežena na skupni pravokotnici).
obrazec: »d = \dfrac{\left|(\vec{a}_2 - \vec{a}_1)\cdot(\vec{b}_1 \times \vec{b}_2)\right|}{\left|\vec{b}_1 \times \vec{b}_2\right|}« -/
theorem mimobezni (a₁ a₂ b₁ b₂ : Fin 3 → ℝ) (hn : b₁ ⨯₃ b₂ ≠ 0) :
    IsLeast {x | ∃ l m : ℝ, x = dol ((a₁ + l • b₁) - (a₂ + m • b₂))}
      (|(a₂ - a₁) ⬝ᵥ (b₁ ⨯₃ b₂)| / dol (b₁ ⨯₃ b₂)) := by
  set n := b₁ ⨯₃ b₂
  have hN : 0 < n ⬝ᵥ n := by
    rcases (kvadrat_nenegativen n).lt_or_eq with h | h
    · exact h
    · exact absurd (dotProduct_self_eq_zero.1 h.symm) hn
  have hdn : 0 < dol n := Real.sqrt_pos.2 hN
  have w_n : ∀ l m : ℝ, ((a₁ + l • b₁) - (a₂ + m • b₂)) ⬝ᵥ n = -((a₂ - a₁) ⬝ᵥ n) := by
    intro l m
    have e : (a₁ + l • b₁) - (a₂ + m • b₂) = -(a₂ - a₁) + l • b₁ - m • b₂ := by abel
    rw [e, sub_dotProduct, add_dotProduct, neg_dotProduct, smul_dotProduct, smul_dotProduct, dot_self_cross,
      dot_cross_self]
    simp
  -- Lagrangeeva identiteta: (w·w)(n·n) − (w·n)² = |w × n|² ≥ 0
  have lagrange : ∀ w : Fin 3 → ℝ, (w ⨯₃ n) ⬝ᵥ (w ⨯₃ n) = (w ⬝ᵥ w) * (n ⬝ᵥ n) - (w ⬝ᵥ n) ^ 2 := by
    intro w; rw [cross_dot_cross, dotProduct_comm n w]; ring
  refine ⟨?_, ?_⟩
  · -- dosežena: rešitev sistema w·b₁ = 0, w·b₂ = 0
    set c := a₁ - a₂
    have hNB : n ⬝ᵥ n = (b₁ ⬝ᵥ b₁) * (b₂ ⬝ᵥ b₂) - (b₁ ⬝ᵥ b₂) ^ 2 := by
      rw [cross_dot_cross, dotProduct_comm b₂ b₁]; ring
    have hN' : (b₁ ⬝ᵥ b₁) * (b₂ ⬝ᵥ b₂) - (b₁ ⬝ᵥ b₂) ^ 2 ≠ 0 := hNB ▸ hN.ne'
    have hD : (b₂ ⬝ᵥ b₂) * (b₁ ⬝ᵥ b₁) - (b₁ ⬝ᵥ b₂) ^ 2 ≠ 0 := by rw [mul_comm]; exact hN'
    refine ⟨(-(b₂ ⬝ᵥ b₂) * (c ⬝ᵥ b₁) + (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₂)) / (n ⬝ᵥ n),
      ((b₁ ⬝ᵥ b₁) * (c ⬝ᵥ b₂) - (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₁)) / (n ⬝ᵥ n), ?_⟩
    set w := (a₁ + ((-(b₂ ⬝ᵥ b₂) * (c ⬝ᵥ b₁) + (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₂)) / (n ⬝ᵥ n)) • b₁) -
      (a₂ + (((b₁ ⬝ᵥ b₁) * (c ⬝ᵥ b₂) - (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₁)) / (n ⬝ᵥ n)) • b₂)
    have hw : w = c + ((-(b₂ ⬝ᵥ b₂) * (c ⬝ᵥ b₁) + (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₂)) / (n ⬝ᵥ n)) • b₁ -
        (((b₁ ⬝ᵥ b₁) * (c ⬝ᵥ b₂) - (b₁ ⬝ᵥ b₂) * (c ⬝ᵥ b₁)) / (n ⬝ᵥ n)) • b₂ := by
      simp only [w, c]; abel
    have h1 : w ⬝ᵥ b₁ = 0 := by
      rw [hw, sub_dotProduct, add_dotProduct, smul_dotProduct, smul_dotProduct, dotProduct_comm b₂ b₁, hNB]
      simp only [smul_eq_mul]
      field_simp; ring
    have h2 : w ⬝ᵥ b₂ = 0 := by
      rw [hw, sub_dotProduct, add_dotProduct, smul_dotProduct, smul_dotProduct, hNB]
      simp only [smul_eq_mul]
      field_simp; ring
    have hx : w ⨯₃ n = 0 := by
      rw [← cross_anticomm, cross_cross_eq_smul_sub_smul, dotProduct_comm b₁ w, dotProduct_comm b₂ w, h1, h2]
      simp
    have hl := lagrange w
    rw [hx, zero_dotProduct, w_n] at hl
    have hww : w ⬝ᵥ w = ((a₂ - a₁) ⬝ᵥ n) ^ 2 / (n ⬝ᵥ n) := by
      rw [eq_div_iff hN.ne']; nlinarith [hl]
    simp only [dol]
    rw [hww, Real.sqrt_div' _ (le_of_lt hN), Real.sqrt_sq_eq_abs]
  · rintro x ⟨l, m, rfl⟩
    set w := (a₁ + l • b₁) - (a₂ + m • b₂)
    have hl := lagrange w
    rw [w_n] at hl
    have h0 := kvadrat_nenegativen (w ⨯₃ n)
    rw [div_le_iff₀ hdn]
    simp only [dol]
    rw [← Real.sqrt_mul (kvadrat_nenegativen w), ← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (by nlinarith [hl, h0])

end Mimobezni

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

open Real Complex Matrix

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

/-- Pravokotni trikotnik z oglišči 0, 1, i. -/
private noncomputable def t₀ : Affine.Triangle ℝ ℂ :=
  ⟨![0, 1, Complex.I], affineIndependent_iff_not_collinear_set.2 (nekolinearne 0 1 Complex.I (by simp))⟩

private lemma neodvisna : LinearIndependent ℝ ![(1 : ℂ) - 0, Complex.I - 0] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp at h1 h2
  exact ⟨h1, h2⟩

example := ploscina_vcrtana t₀
example := vcrtana t₀
example := euler t₀

example := simetrala (0 : ℂ) 1 Complex.I (1 / 2) (by norm_num) (by norm_num) neodvisna (by
  simp only [InnerProductGeometry.angle, Complex.inner]
  congr 1
  simp [Complex.norm_I]
  ring_nf)

private lemma neodvisna₂ : LinearIndependent ℝ ![(4 : ℂ) - 0, 3 * Complex.I - 0] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp at h1 h2
  exact ⟨h1, h2⟩

/-- Raznostranični trikotnik 3-4-5 (A = 0, B = 4, C = 3i): simetrala seka BC pri λ = c/(b + c) = 4/7. -/
private lemma simetrala₂ : InnerProductGeometry.angle ((4 : ℂ) - 0) (4 + (4 / 7 : ℝ) • (3 * Complex.I - 4) - 0) =
    InnerProductGeometry.angle (4 + (4 / 7 : ℝ) • (3 * Complex.I - 4) - 0) (3 * Complex.I - 0) := by
  have hD : (4 : ℂ) + (4 / 7 : ℝ) • (3 * Complex.I - 4) - 0 = (12 / 7 : ℝ) • (1 + Complex.I) := by
    apply Complex.ext <;> simp <;> norm_num
  rw [hD, InnerProductGeometry.angle_smul_right_of_pos _ _ (by norm_num),
    InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num)]
  simp only [InnerProductGeometry.angle, Complex.inner]
  congr 1
  simp [Complex.norm_I]
  ring_nf

/-- V trikotniku 3-4-5 ima D' = B + (4/7)(C − B) razmerje BD'/D'C = 4/3 = AB/AC. -/
private lemma razmerje₂ : ‖(4 : ℂ) + (4 / 7 : ℝ) • (3 * Complex.I - 4) - 4‖ /
    ‖3 * Complex.I - (4 + (4 / 7 : ℝ) • (3 * Complex.I - 4))‖ = ‖(4 : ℂ) - 0‖ / ‖3 * Complex.I - 0‖ := by
  have h1 : (4 : ℂ) + (4 / 7 : ℝ) • (3 * Complex.I - 4) - 4 = (4 / 7 : ℝ) • (3 * Complex.I - 4) := by abel
  have h2 : 3 * Complex.I - (4 + (4 / 7 : ℝ) • (3 * Complex.I - 4)) = (3 / 7 : ℝ) • (3 * Complex.I - 4) := by
    apply Complex.ext <;> simp <;> norm_num
  have hn : 0 < ‖3 * Complex.I - 4‖ := norm_pos_iff.2 (by simp [Complex.ext_iff])
  rw [h1, h2, norm_smul, norm_smul]
  simp [Complex.norm_I]
  field_simp

example := (simetrala (0 : ℂ) 4 (3 * Complex.I) (4 / 7) (by norm_num) (by norm_num) neodvisna₂ simetrala₂).2.2
  (4 / 7) (by norm_num) (by norm_num) razmerje₂

/-- Raznostranični primer: P = (A + 2B + 3C)/6, f = 2/3, d = 3/5, e = 1/4. -/
example := ceva (0 : ℂ) 1 Complex.I ((2 + 3 * Complex.I) / 6) (2 / 3) (3 / 5) (1 / 4) (5 / 6) (2 / 3) (1 / 2)
  neodvisna (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by apply Complex.ext <;> norm_num) (by apply Complex.ext <;> simp <;> norm_num)
  (by apply Complex.ext <;> simp <;> norm_num)

example := ceva (0 : ℂ) 1 Complex.I ((1 + Complex.I) / 3) (1 / 2) (1 / 2) (1 / 2) (2 / 3) (2 / 3) (2 / 3) neodvisna
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by apply Complex.ext <;> simp <;> norm_num) (by apply Complex.ext <;> simp <;> norm_num)
  (by apply Complex.ext <;> simp <;> norm_num)

example := menelaj (0 : ℂ) 1 Complex.I ((2 + 3 * Complex.I) / 6) (3 / 5) (1 / 4) (5 / 6) (2 / 3) neodvisna
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by apply Complex.ext <;> norm_num) (by apply Complex.ext <;> simp <;> norm_num)

example := menelaj (0 : ℂ) 1 Complex.I ((1 + Complex.I) / 3) (1 / 2) (1 / 2) (2 / 3) (2 / 3) neodvisna
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by apply Complex.ext <;> simp <;> norm_num) (by apply Complex.ext <;> simp <;> norm_num)

/-- Razpolovišče daljice leži na daljici. -/
private lemma razpolovisce (x y m : ℂ) (h : (1 / 2 : ℝ) • x + (1 / 2 : ℝ) • y = m) : m ∈ segment ℝ x y :=
  ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, h⟩

/-- Kvadrat z oglišči ±1 ± i in včrtano enotsko krožnico (dotikališča so razpolovišča stranic −i, 1, i, −1). -/
example := pitot (-1 - Complex.I) (1 - Complex.I) (1 + Complex.I) (-1 + Complex.I) 0 (-Complex.I) 1 Complex.I (-1) 1
  (razpolovisce _ _ _ (by apply Complex.ext <;> norm_num))
  (razpolovisce _ _ _ (by apply Complex.ext <;> norm_num))
  (razpolovisce _ _ _ (by apply Complex.ext <;> norm_num))
  (razpolovisce _ _ _ (by apply Complex.ext <;> norm_num))
  (by simp) (by simp) (by simp) (by simp)
  (by simp [Complex.inner]) (by simp [Complex.inner]) (by simp [Complex.inner]) (by simp [Complex.inner])

private lemma sin_pi_sest : 4 * Real.sin (π / 6) = 2 := by rw [Real.sin_pi_div_six]; norm_num

example := (ssa_ostri 1 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).1
  (by rw [sin_pi_sest]; norm_num)
example := (ssa_ostri 2 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).2.1
  sin_pi_sest.symm
example := (ssa_ostri 3 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).2.2.1
  (by rw [sin_pi_sest]; norm_num) (by norm_num)
example := (ssa_ostri 5 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).2.2.2
  (by norm_num)
example := (ssa_ostri_dve 3 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).1
  (by rw [sin_pi_sest]; norm_num) (by norm_num)
example := (ssa_ostri_dve 2 4 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])).2
  sin_pi_sest.symm
example := (ssa_topi 5 4 (2 * π / 3) (by norm_num) (by norm_num) (by linarith [pi_pos]) (by linarith [pi_pos])).1
  (by norm_num)
example := (ssa_topi 3 4 (2 * π / 3) (by norm_num) (by norm_num) (by linarith [pi_pos]) (by linarith [pi_pos])).2
  (by norm_num)

/-- −w, 0, w: 0 je strogo med −w in w (w ≠ 0). -/
private lemma sredina (w : ℂ) (hw : w ≠ 0) : Sbtw ℝ (-w) 0 w :=
  ⟨⟨1 / 2, ⟨by norm_num, by norm_num⟩, by simp [AffineMap.lineMap_apply]; ring⟩,
    by simpa using hw, by simpa using hw.symm⟩

private lemma nasprotna (θ : ℝ) : exp (((θ + π : ℝ) : ℂ) * I) = -exp ((θ : ℂ) * I) := by
  push_cast; rw [add_mul, Complex.exp_add, Complex.exp_pi_mul_I]; ring

example := kot_tetiv 0 1 (0 + π) (1 + π) (by norm_num) (by linarith [pi_gt_three]) (by linarith)
  (by linarith [pi_gt_three]) 0 (by rw [nasprotna]; exact sredina _ (Complex.exp_ne_zero _))
  (by rw [nasprotna]; exact sredina _ (Complex.exp_ne_zero _))

private lemma tocke : exp (((π / 2 : ℝ) : ℂ) * I) = I ∧ exp (((0 : ℝ) : ℂ) * I) = 1 ∧
    exp (((π : ℝ) : ℂ) * I) = -1 ∧ exp (((π / 4 : ℝ) : ℂ) * I) = ((√2 / 2 : ℝ) : ℂ) + ((√2 / 2 : ℝ) : ℂ) * I := by
  refine ⟨?_, by simp, by simp [Complex.exp_pi_mul_I], ?_⟩ <;>
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  · simp [Real.cos_pi_div_two, Real.sin_pi_div_two]
  · rw [Real.cos_pi_div_four, Real.sin_pi_div_four]

private lemma koren : 1 < √2 ∧ √2 < 3 / 2 ∧ √2 ^ 2 = 2 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h0 := Real.sqrt_nonneg 2
  refine ⟨?_, ?_, h⟩ <;> nlinarith

/-- Presečišče P₀ tetiv i–1 in (−1)–e^{iπ/4} (ni središče kroga). -/
private noncomputable def P₀ : ℂ := AffineMap.lineMap I (1 : ℂ) (√2 - 1)

private lemma presek : P₀ =
    AffineMap.lineMap (-1 : ℂ) (((√2 / 2 : ℝ) : ℂ) + ((√2 / 2 : ℝ) : ℂ) * I) (2 * (√2 - 1)) := by
  obtain ⟨_, _, h⟩ := koren
  simp only [P₀, AffineMap.lineMap_apply_module]
  apply Complex.ext <;> simp <;> nlinarith

private lemma tetiva₁ : Sbtw ℝ (exp (((π / 2 : ℝ) : ℂ) * I)) P₀ (exp (((0 : ℝ) : ℂ) * I)) := by
  obtain ⟨k1, k2, _⟩ := koren
  rw [tocke.1, tocke.2.1]
  exact (sbtw_lineMap_iff (R := ℝ)).2 ⟨by simp [Complex.ext_iff], by constructor <;> linarith⟩

private lemma tetiva₂ : Sbtw ℝ (exp (((π : ℝ) : ℂ) * I)) P₀ (exp (((π / 4 : ℝ) : ℂ) * I)) := by
  obtain ⟨k1, k2, _⟩ := koren
  rw [tocke.2.2.1, tocke.2.2.2, presek]
  exact (sbtw_lineMap_iff (R := ℝ)).2 ⟨by intro h; have := congrArg Complex.re h; simp at this; linarith,
    by constructor <;> linarith⟩

/-- Tetivi se ne sekata v središču: A₁ = 1, A₂ = e^{iπ/4}, A₃ = i, A₄ = −1. -/
example := kot_tetiv 0 (π / 4) (π / 2) π (by positivity) (by linarith [pi_pos]) (by linarith [pi_pos])
  (by linarith [pi_pos]) P₀ tetiva₁ tetiva₂

private def e₁ : Fin 3 → ℝ := ![1, 0, 0]
private def e₂ : Fin 3 → ℝ := ![0, 1, 0]
private def e₃ : Fin 3 → ℝ := ![0, 0, 1]

private lemma e₁₂ : e₁ ⨯₃ e₂ ≠ 0 := by
  intro h
  have := congrFun h 2
  simp [cross_apply, e₁, e₂] at this

example := mimobezni 0 e₃ e₁ e₂ e₁₂

end Primeri


end Evklid.Generatorji.Obrazci12
