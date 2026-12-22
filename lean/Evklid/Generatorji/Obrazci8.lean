/-
Obrazci generatorjev nalog, osmi sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci7.lean. Tu: ploščina trikotnika (višina, ½ab sin γ, Heronov obrazec, polmer
očrtane krožnice, enakostranični in pravokotni trikotnik, koordinate oglišč, podobnost), ploščina pravokotnika in
kolobarja, prostornina pokončne prizme, podobni liki in telesa, kotne funkcije in krožne funkcije (arctan, arccot,
arcsec, arccosec), eksponentne enačbe, geometrijska vrsta, racionalne ničle, konjugirani ničli, 2-adična valuacija,
pogojna verjetnost, nasprotni dogodek, pričakovano število. Dogovori zapisa so v Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Modeli:
* Ploščina trikotnika je `Affine.Simplex.volume` iz Mathliba: dvorazsežna Hausdorffova mera zaprtega trikotnika
  (v ravnini enaka Lebesguovi meri, `Affine.Simplex.volume_eq_volume_real_closedInterior`). Trikotnik t ima oglišča
  A = t.points 0, B = t.points 1, C = t.points 2 (nekolinearna); a = |BC|, b = |CA|, c = |AB|, α = ∠BAC,
  γ = ∠BCA (v radianih); v_a = t.height 0 je razdalja oglišča A do nožišča višine na premici BC, v_c = t.height 2;
  R = t.circumradius je polmer očrtane krožnice. Trikotnik leži v poljubnem realnem prostoru s skalarnim produktom;
  za koordinate je ravnina ℂ (x = Re, y = Im).
* Ploščina lika in prostornina telesa sta Lebesguova mera (`volume`): pravokotnik [0, a] × [0, b] v ℝ² = Fin 2 → ℝ,
  lik in telo v `EuclideanSpace ℝ (Fin 2)` in `EuclideanSpace ℝ (Fin 3)`; pokončna prizma z osnovno ploskvijo O in
  višino v je O × [0, v] v ℝ² × ℝ s produktno mero. Podoben lik je slika središčnega raztega s koeficientom k ≥ 0 in
  izometrije (skladnost). Za trikotnik v ravnini je `volume` iz Mathliba enaka Lebesguovi meri zaprtega trikotnika
  (primer na koncu datoteke); v ℂ in drugih prostorih je to dvorazsežna Hausdorffova mera.
* Pogojna verjetnost P(B | A) je `cond μ A B` iz Mathliba (μ, zožena na A in deljena z μ(A)); enakomerna verjetnost
  na končni množici izidov je `uniformOn univ`; n(A) je število izidov v A.
* arccot x, arcsec x in arccosec x niso v Mathlibu: kot θ = arccot x je kot iz (0, π) s cot θ = x (izrek dokaže, da
  obstaja in je en sam), arcsec x je kot iz [0, π] s cos θ = 1/x, arccosec x je kot iz [−π/2, π/2] s sin φ = 1/x.
Ni v Leanu (lasten model): ploščina paralelograma, romba in trapeza, površine teles, prostornina stožca in piramide,
poševna prizma, krožni lok in izsek.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci8

open Real EuclideanGeometry InnerProductGeometry MeasureTheory ProbabilityTheory Polynomial Affine Pointwise

/-! ## Ploščina trikotnika -/

section Trikotnik

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Ploščina iz dveh stranic in vmesnega kota: S = ½·b·c·sin α = ½·a·b·sin γ.
obrazec: »S = \dfrac{1}{2}bc\sin\alpha«
obrazec: »S = \dfrac{1}{2}ab\sin\gamma« -/
theorem ploscina_sin (t : Triangle ℝ P) :
    t.volume = 1 / 2 * dist (t.points 2) (t.points 0) * dist (t.points 0) (t.points 1) *
      Real.sin (∠ (t.points 1) (t.points 0) (t.points 2)) ∧
    t.volume = 1 / 2 * dist (t.points 1) (t.points 2) * dist (t.points 2) (t.points 0) *
      Real.sin (∠ (t.points 1) (t.points 2) (t.points 0)) := by
  constructor
  · rw [t.volume_eq_mul_sin (i₁ := 1) (i₂ := 0) (i₃ := 2) (by decide) (by decide) (by decide)]
    rw [dist_comm (t.points 1) (t.points 0), dist_comm (t.points 0) (t.points 2)]
    ring
  · rw [t.volume_eq_mul_sin (i₁ := 1) (i₂ := 2) (i₃ := 0) (by decide) (by decide) (by decide)]
    ring

/-- Sinus kota iz ploščine: sin α = 2S/(bc).
obrazec: »\sin\alpha = \dfrac{2S}{bc}« -/
theorem sin_iz_ploscine (t : Triangle ℝ P) :
    Real.sin (∠ (t.points 1) (t.points 0) (t.points 2)) =
      2 * t.volume / (dist (t.points 2) (t.points 0) * dist (t.points 0) (t.points 1)) := by
  have hb : dist (t.points 2) (t.points 0) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have hc : dist (t.points 0) (t.points 1) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  rw [(ploscina_sin t).1]
  field_simp

/-- Heronov obrazec, s = (a + b + c)/2.
obrazec: »S = \sqrt{s(s - a)(s - b)(s - c)}«
obrazec: »p = \sqrt{s(s-a)(s-b)(s-c)}« -/
theorem heron (t : Triangle ℝ P) :
    letI a := dist (t.points 1) (t.points 2)
    letI b := dist (t.points 2) (t.points 0)
    letI c := dist (t.points 0) (t.points 1)
    letI s := (a + b + c) / 2
    t.volume = √(s * (s - a) * (s - b) * (s - c)) := by
  rw [t.volume_eq_sqrt_mul_sub_mul_sub_mul_sub (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide)]
  simp only [dist_comm (t.points 0) (t.points 2)]
  congr 1
  ring

/-- Ploščina iz stranice in pripadajoče višine: S = a·v_a/2 = c·v_c/2, v_a = 2S/a (v je višina na osnovnico a; ker
so oznake stranic poljubne, velja v = 2S/d za višino v na katero koli stranico d, tudi najdaljšo).
obrazec: »p = \dfrac{a \cdot v_a}{2}«
obrazec: »S = \dfrac{a \cdot v}{2}«
obrazec: »S = \dfrac{c \cdot v_c}{2}«
obrazec: »v_a = \dfrac{2S}{a}«
obrazec: »v = \frac{2S}{d}\ (d\ \text{najdaljša})« -/
theorem ploscina_visina (t : Triangle ℝ P) :
    t.volume = dist (t.points 1) (t.points 2) * t.height 0 / 2 ∧
    t.volume = dist (t.points 0) (t.points 1) * t.height 2 / 2 ∧
    t.height 0 = 2 * t.volume / dist (t.points 1) (t.points 2) := by
  have ha : dist (t.points 1) (t.points 2) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have h0 := t.volume_eq_height_mul (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide)
  have h2 := t.volume_eq_height_mul (i₁ := 2) (i₂ := 0) (i₃ := 1) (by decide) (by decide) (by decide)
  refine ⟨by rw [h0]; ring, by rw [h2]; ring, ?_⟩
  rw [h0]
  field_simp

/-- Sinusni izrek s polmerom očrtane krožnice: a / sin α = 2R.
obrazec: »\dfrac{a}{\sin\alpha} = 2R« -/
theorem sinusni_izrek_polmer (t : Triangle ℝ P) :
    dist (t.points 1) (t.points 2) / Real.sin (∠ (t.points 1) (t.points 0) (t.points 2)) = 2 * t.circumradius :=
  t.dist_div_sin_angle_eq_two_mul_circumradius (i₁ := 1) (i₂ := 0) (i₃ := 2) (by decide) (by decide) (by decide)

/-- Polmer očrtane krožnice iz stranic in ploščine: R = abc/(4S).
obrazec: »R = \dfrac{abc}{4p}«
obrazec: »R = \frac{abc}{4S}« -/
theorem polmer_ocrtane (t : Triangle ℝ P) :
    t.circumradius = dist (t.points 1) (t.points 2) * dist (t.points 2) (t.points 0) *
      dist (t.points 0) (t.points 1) / (4 * t.volume) := by
  have hb : dist (t.points 2) (t.points 0) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have hc : dist (t.points 0) (t.points 1) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have hs : Real.sin (∠ (t.points 1) (t.points 0) (t.points 2)) ≠ 0 := by
    intro h0
    have := (ploscina_sin t).1
    rw [h0, mul_zero] at this
    exact t.volume_pos.ne' this
  have hR := sinusni_izrek_polmer t
  rw [div_eq_iff hs] at hR
  rw [(ploscina_sin t).1, hR]
  field_simp
  ring

/-- Enakostranični trikotnik s stranico a: S = a²√3/4.
obrazec: »O = \dfrac{a^2\sqrt{3}}{4}«
obrazec: »S_1 = \dfrac{a^2\sqrt{3}}{4}« -/
theorem enakostranicni (t : Triangle ℝ P) (a : ℝ) (h1 : dist (t.points 1) (t.points 2) = a)
    (h2 : dist (t.points 2) (t.points 0) = a) (h3 : dist (t.points 0) (t.points 1) = a) :
    t.volume = a ^ 2 * √3 / 4 := by
  have ha : 0 ≤ a := h1 ▸ dist_nonneg
  rw [heron t]
  simp only [h1, h2, h3]
  rw [show (a + a + a) / 2 * ((a + a + a) / 2 - a) * ((a + a + a) / 2 - a) * ((a + a + a) / 2 - a) =
    (a ^ 2 / 4) ^ 2 * 3 by ring, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
  ring

/-- Pravokotni trikotnik s pravim kotom pri C in katetama k₁ = a, k₂ = b: S = k₁k₂/2.
obrazec: »p_{\triangle} = \dfrac{k_1 \cdot k_2}{2}«
obrazec: »S = \dfrac{k_1 \cdot k_2}{2}« -/
theorem pravokotni (t : Triangle ℝ P) (h : ∠ (t.points 1) (t.points 2) (t.points 0) = π / 2) :
    t.volume = dist (t.points 1) (t.points 2) * dist (t.points 2) (t.points 0) / 2 := by
  rw [(ploscina_sin t).2, h, Real.sin_pi_div_two]
  ring

/-- Podobna trikotnika: vse stranice trikotnika t' so k-kratnik istoležnih stranic t (k > 0). Ploščini sta v
razmerju k² = (a'/a)² = (o'/o)², o je obseg.
obrazec: »\dfrac{S'}{S} = k^2«
obrazec: »\dfrac{\text{ar}(\triangle_1)}{\text{ar}(\triangle_2)} = \left(\dfrac{a_1}{a_2}\right)^2«
obrazec: »\dfrac{\text{ar}_1}{\text{ar}_2} = \left(\dfrac{P_1}{P_2}\right)^2« -/
theorem podobna_trikotnika (t t' : Triangle ℝ P) (k : ℝ) (hk : 0 < k)
    (h1 : dist (t'.points 1) (t'.points 2) = k * dist (t.points 1) (t.points 2))
    (h2 : dist (t'.points 2) (t'.points 0) = k * dist (t.points 2) (t.points 0))
    (h3 : dist (t'.points 0) (t'.points 1) = k * dist (t.points 0) (t.points 1)) :
    t'.volume = k ^ 2 * t.volume ∧ t'.volume / t.volume = k ^ 2 ∧
    t'.volume / t.volume = (dist (t'.points 1) (t'.points 2) / dist (t.points 1) (t.points 2)) ^ 2 ∧
    t'.volume / t.volume = ((dist (t'.points 1) (t'.points 2) + dist (t'.points 2) (t'.points 0) +
      dist (t'.points 0) (t'.points 1)) / (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
      dist (t.points 0) (t.points 1))) ^ 2 := by
  have hv : t'.volume = k ^ 2 * t.volume := by
    rw [heron t', heron t]
    simp only [h1, h2, h3]
    set a := dist (t.points 1) (t.points 2)
    set b := dist (t.points 2) (t.points 0)
    set c := dist (t.points 0) (t.points 1)
    rw [show (k * a + k * b + k * c) / 2 * ((k * a + k * b + k * c) / 2 - k * a) *
        ((k * a + k * b + k * c) / 2 - k * b) * ((k * a + k * b + k * c) / 2 - k * c) =
        (k ^ 2) ^ 2 * ((a + b + c) / 2 * ((a + b + c) / 2 - a) * ((a + b + c) / 2 - b) * ((a + b + c) / 2 - c)) by
      ring, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
  have hS := t.volume_pos.ne'
  have ha : dist (t.points 1) (t.points 2) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have ho : dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1) ≠ 0 := by
    have := dist_nonneg (x := t.points 2) (y := t.points 0)
    have := dist_nonneg (x := t.points 0) (y := t.points 1)
    have := dist_pos.2 (t.independent.injective.ne (show (1 : Fin 3) ≠ 2 by decide))
    positivity
  have hk2 : t'.volume / t.volume = k ^ 2 := by rw [hv]; field_simp
  refine ⟨hv, hk2, ?_, ?_⟩
  · rw [hk2, h1]; field_simp
  · rw [hk2, h1, h2, h3, show k * dist (t.points 1) (t.points 2) + k * dist (t.points 2) (t.points 0) +
      k * dist (t.points 0) (t.points 1) = k * (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
      dist (t.points 0) (t.points 1)) by ring]
    field_simp

/-- Oglišča trikotnika so afino neodvisna: m·(B − A) + n·(C − A) = 0 le pri m = n = 0. -/
private lemma neodvisna (t : Triangle ℝ V) (m n : ℝ)
    (h : m • (t.points 1 - t.points 0) + n • (t.points 2 - t.points 0) = 0) : m = 0 ∧ n = 0 := by
  have hli := (affineIndependent_iff_linearIndependent_vsub ℝ t.points 0).1 t.independent
  rw [Fintype.linearIndependent_iff] at hli
  let g : {x : Fin 3 // x ≠ 0} → ℝ := fun i => if i.1 = 1 then m else n
  have hs := hli g (by
    rw [Fintype.sum_eq_add (⟨1, by decide⟩ : {x : Fin 3 // x ≠ 0}) ⟨2, by decide⟩ (by decide) (fun x hx => by
      obtain ⟨x, hx0⟩ := x
      fin_cases x <;> simp_all)]
    simpa [g] using h)
  exact ⟨by simpa [g] using hs ⟨1, by decide⟩, by simpa [g] using hs ⟨2, by decide⟩⟩

/-- Trikotnik ADE z D na premici AB, E na premici AC in DE ∥ BC (D = A + s(B − A), E = A + u(C − A),
E − D = r(C − B)): ar(ADE)/ar(ABC) = (|AD|/|AB|)². Točke so vektorji prostora V.
obrazec: »\dfrac{\text{ar}(ADE)}{\text{ar}(ABC)} = \left(\dfrac{AD}{AB}\right)^2«
pogoj: »DE \parallel BC« -/
theorem ploscina_ADE (t t' : Triangle ℝ V) (s u r : ℝ) (h0 : t'.points 0 = t.points 0)
    (h1 : t'.points 1 = t.points 0 + s • (t.points 1 - t.points 0))
    (h2 : t'.points 2 = t.points 0 + u • (t.points 2 - t.points 0))
    (hDE : t'.points 2 - t'.points 1 = r • (t.points 2 - t.points 1)) :
    t'.volume / t.volume = (dist (t.points 0) (t'.points 1) / dist (t.points 0) (t.points 1)) ^ 2 := by
  have hl : (r - s) • (t.points 1 - t.points 0) + (u - r) • (t.points 2 - t.points 0) = 0 := by
    rw [h1, h2] at hDE
    rw [show t.points 2 - t.points 1 = (t.points 2 - t.points 0) - (t.points 1 - t.points 0) by abel] at hDE
    rw [sub_smul, sub_smul]
    linear_combination (norm := module) hDE
  obtain ⟨hrs, hur⟩ := neodvisna t _ _ hl
  have hu : u = s := by linarith
  rw [hu] at h2
  have hs : s ≠ 0 := by
    rintro rfl
    have := t'.independent.injective.ne (show (0 : Fin 3) ≠ 1 by decide)
    rw [h0, h1, zero_smul, add_zero] at this
    exact this rfl
  have hk : 0 < |s| := abs_pos.2 hs
  have e1 : dist (t'.points 1) (t'.points 2) = |s| * dist (t.points 1) (t.points 2) := by
    rw [h1, h2, dist_add_left, dist_eq_norm, ← smul_sub, sub_sub_sub_cancel_right, norm_smul, Real.norm_eq_abs,
      dist_eq_norm]
  have e2 : dist (t'.points 2) (t'.points 0) = |s| * dist (t.points 2) (t.points 0) := by
    rw [h2, h0, dist_eq_norm, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
  have e3 : dist (t'.points 0) (t'.points 1) = |s| * dist (t.points 0) (t.points 1) := by
    rw [h1, h0, dist_eq_norm, dist_eq_norm, sub_add_cancel_left, norm_neg, norm_smul, Real.norm_eq_abs,
      ← norm_neg, neg_sub]
  have hc : dist (t.points 0) (t.points 1) ≠ 0 := dist_ne_zero.2 (t.independent.injective.ne (by decide))
  have e3' : dist (t.points 0) (t'.points 1) = |s| * dist (t.points 0) (t.points 1) := by rw [← e3, h0]
  rw [(podobna_trikotnika t t' |s| hk e1 e2 e3).2.1, e3']
  field_simp

end Trikotnik

/-! ## Trikotnik v koordinatah (ravnina ℂ, x = Re, y = Im) -/

/-- Ploščina trikotnika z oglišči (x₁, y₁), (x₂, y₂), (x₃, y₃).
obrazec: »S = \tfrac{1}{2}\left|(x_2 - x_1)(y_3 - y_1) - (x_3 - x_1)(y_2 - y_1)\right|« -/
theorem ploscina_koordinate (t : Triangle ℝ ℂ) :
    t.volume = 1 / 2 * |((t.points 1).re - (t.points 0).re) * ((t.points 2).im - (t.points 0).im) -
      ((t.points 2).re - (t.points 0).re) * ((t.points 1).im - (t.points 0).im)| := by
  rw [(ploscina_sin t).1, EuclideanGeometry.angle, dist_eq_norm, dist_eq_norm, ← norm_neg (t.points 0 - t.points 1),
    neg_sub]
  rw [show 1 / 2 * ‖t.points 2 - t.points 0‖ * ‖t.points 1 - t.points 0‖ *
      Real.sin (angle (t.points 1 -ᵥ t.points 0) (t.points 2 -ᵥ t.points 0)) =
      1 / 2 * (Real.sin (angle (t.points 1 -ᵥ t.points 0) (t.points 2 -ᵥ t.points 0)) *
        (‖t.points 1 -ᵥ t.points 0‖ * ‖t.points 2 -ᵥ t.points 0‖)) by rw [vsub_eq_sub, vsub_eq_sub]; ring,
    sin_angle_mul_norm_mul_norm, ← Real.sqrt_sq_eq_abs]
  congr 2
  simp only [vsub_eq_sub, Complex.inner, Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.sub_re,
    Complex.sub_im]
  ring

/-- Trikotnik, ki ga premica y = kx + n (k ≠ 0, n ≠ 0) oklepa s koordinatnima osema: oglišča O(0, 0), ničla
(x₀, 0) z x₀ = −n/k in N(0, n); S = |n|·|x₀|/2 = n²/(2|k|).
obrazec: »S = \dfrac{|n| \cdot |x_0|}{2}«
obrazec: »p = \dfrac{|n| \cdot |x_0|}{2}«
obrazec: »S = \dfrac{|n| \cdot |x_0|}{2} = \dfrac{n^2}{2|k|}« -/
theorem ploscina_ob_oseh (t : Triangle ℝ ℂ) (k n x₀ : ℝ) (hk : k ≠ 0) (hx : x₀ = -n / k) (h0 : t.points 0 = 0)
    (h1 : t.points 1 = x₀) (h2 : t.points 2 = n * Complex.I) :
    t.volume = |n| * |x₀| / 2 ∧ |n| * |x₀| / 2 = n ^ 2 / (2 * |k|) := by
  constructor
  · rw [ploscina_koordinate t, h0, h1, h2]
    simp [abs_mul]
    ring
  · rw [hx, abs_div, abs_neg]
    have : 0 < |k| := abs_pos.2 hk
    field_simp
    rw [sq_abs]

/-! ## Ploščina lika in prostornina telesa (Lebesguova mera) -/

/-- Pravokotnik [0, a] × [0, b] s stranicama a, b ≥ 0.
obrazec: »S = a \cdot b«
obrazec: »p = a \cdot b« -/
theorem ploscina_pravokotnika (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (volume (Set.Icc (0 : Fin 2 → ℝ) ![a, b])).toReal = a * b := by
  rw [Real.volume_Icc_pi]
  simp [Fin.prod_univ_two, ENNReal.toReal_mul, ENNReal.toReal_ofReal ha, ENNReal.toReal_ofReal hb]

/-- Kolobar: krog s polmerom R brez notranjega kroga s polmerom r (0 ≤ r ≤ R).
obrazec: »S = \pi (R^2 - r^2)« -/
theorem ploscina_kolobarja (S : EuclideanSpace ℝ (Fin 2)) (r R : ℝ) (hr : 0 ≤ r) (hrR : r ≤ R) :
    (volume (Metric.ball S R \ Metric.ball S r)).toReal = π * (R ^ 2 - r ^ 2) := by
  rw [measure_sdiff (Metric.ball_subset_ball hrR) Metric.isOpen_ball.measurableSet.nullMeasurableSet
    measure_ball_lt_top.ne, ENNReal.toReal_sub_of_le (measure_mono (Metric.ball_subset_ball hrR))
    measure_ball_lt_top.ne]
  rw [EuclideanSpace.volume_ball_fin_two, EuclideanSpace.volume_ball_fin_two]
  simp [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr,
    ENNReal.toReal_ofReal (hr.trans hrR), ENNReal.toReal_ofReal pi_pos.le]
  ring

/-- Pokončna prizma z osnovno ploskvijo O (poljuben lik v ravnini) in višino v ≥ 0: V = O·v.
obrazec: »V = O \cdot v« -/
theorem prostornina_prizme (O : Set (EuclideanSpace ℝ (Fin 2))) (v : ℝ) (hv : 0 ≤ v) :
    (volume (O ×ˢ Set.Icc (0 : ℝ) v)).toReal = (volume O).toReal * v := by
  rw [Measure.volume_eq_prod, Measure.prod_prod, ENNReal.toReal_mul, Real.volume_Icc, sub_zero,
    ENNReal.toReal_ofReal hv]

/-- Podoben lik: L' = f(k·L), k ≥ 0 koeficient podobnosti, f izometrija (skladnost): S' = k²·S.
obrazec: »S' = k^2 \cdot S« -/
theorem podoben_lik (L : Set (EuclideanSpace ℝ (Fin 2))) (k : ℝ) (hk : 0 ≤ k)
    (f : EuclideanSpace ℝ (Fin 2) → EuclideanSpace ℝ (Fin 2)) (hf : Isometry f) :
    (volume (f '' (k • L))).toReal = k ^ 2 * (volume L).toReal := by
  rw [← EuclideanSpace.euclideanHausdorffMeasure_eq_volume, Isometry.euclideanHausdorffMeasure_image hf,
    EuclideanSpace.euclideanHausdorffMeasure_eq_volume, Measure.addHaar_smul_of_nonneg _ hk,
    finrank_euclideanSpace_fin, ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity)]

/-- Podobni telesi: T₂ = f(k·T₁), k ≥ 0, f izometrija: V₂ = k³·V₁.
obrazec: »V_2 = k^3 \cdot V_1«
obrazec: »\dfrac{V_2}{V_1} = k^3« -/
theorem podobno_telo (T : Set (EuclideanSpace ℝ (Fin 3))) (k : ℝ) (hk : 0 ≤ k)
    (f : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3)) (hf : Isometry f) :
    (volume (f '' (k • T))).toReal = k ^ 3 * (volume T).toReal ∧
    ((volume T).toReal ≠ 0 → (volume (f '' (k • T))).toReal / (volume T).toReal = k ^ 3) := by
  have h : (volume (f '' (k • T))).toReal = k ^ 3 * (volume T).toReal := by
    rw [← EuclideanSpace.euclideanHausdorffMeasure_eq_volume, Isometry.euclideanHausdorffMeasure_image hf,
      EuclideanSpace.euclideanHausdorffMeasure_eq_volume, Measure.addHaar_smul_of_nonneg _ hk,
      finrank_euclideanSpace_fin, ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity)]
  exact ⟨h, fun hT => by rw [h]; field_simp⟩

/-- Podoben lik (mnogokotnik z oglišči X₀, …, X_{n−1}): podobnost f podaljša vse razdalje s faktorjem k, zato je
obseg o' = k·o.
obrazec: »o' = k \cdot o« -/
theorem obseg_podobnega {P : Type*} [MetricSpace P] (n : ℕ) (X : Fin (n + 1) → P) (f : P → P) (k : ℝ)
    (hf : ∀ x y, dist (f x) (f y) = k * dist x y) :
    ∑ i, dist (f (X i)) (f (X (i + 1))) = k * ∑ i, dist (X i) (X (i + 1)) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => hf _ _

/-! ## Kotne in krožne funkcije -/

/-- obrazec: »\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha}«
obrazec: »\tan\theta = \dfrac{\sin\theta}{\cos\theta}«
obrazec: »\tan x = \dfrac{\sin x}{\cos x}« -/
theorem tangens (x : ℝ) : tan x = sin x / cos x := Real.tan_eq_sin_div_cos x

/-- obrazec: »\tan^{-1}a + \tan^{-1}b = \tan^{-1}\dfrac{a + b}{1 - ab} \quad (ab < 1)« -/
theorem arctan_vsote (a b : ℝ) (h : a * b < 1) : arctan a + arctan b = arctan ((a + b) / (1 - a * b)) :=
  arctan_add h

/-- obrazec: »\tan^{-1}a - \tan^{-1}b = \tan^{-1}\dfrac{a - b}{1 + ab} \quad (ab > -1)« -/
theorem arctan_razlike (a b : ℝ) (h : a * b > -1) : arctan a - arctan b = arctan ((a - b) / (1 + a * b)) := by
  have h' : a * -b < 1 := by linarith
  rw [sub_eq_add_neg, ← arctan_neg, arctan_add h']
  congr 1
  ring_nf

/-- arccot x je kot θ ∈ (0, π) s cot θ = x: tak kot obstaja (θ = π/2 − arctan x) in je en sam, zato
arctan x + arccot x = π/2.
obrazec: »\tan^{-1}x + \cot^{-1}x = \dfrac{\pi}{2}« -/
theorem arctan_arccot (x : ℝ) :
    (π / 2 - arctan x ∈ Set.Ioo 0 π ∧ cot (π / 2 - arctan x) = x) ∧
    ∀ θ ∈ Set.Ioo 0 π, cot θ = x → arctan x + θ = π / 2 := by
  refine ⟨⟨⟨by linarith [arctan_lt_pi_div_two x], by linarith [neg_pi_div_two_lt_arctan x]⟩, ?_⟩, ?_⟩
  · rw [Real.cot_eq_cos_div_sin, Real.cos_pi_div_two_sub, Real.sin_pi_div_two_sub, ← Real.tan_eq_sin_div_cos,
      tan_arctan]
  · rintro θ ⟨h0, hπ⟩ hθ
    have ht : tan (π / 2 - θ) = x := by
      rw [Real.tan_eq_sin_div_cos, Real.sin_pi_div_two_sub, Real.cos_pi_div_two_sub, ← Real.cot_eq_cos_div_sin, hθ]
    rw [← ht, arctan_tan (by linarith) (by linarith)]
    ring

/-- arcsec x = θ ∈ [0, π] s cos θ = 1/x, arccosec x = φ ∈ [−π/2, π/2] s sin φ = 1/x: pri |x| ≥ 1 kota obstajata
(θ = arccos(1/x), φ = arcsin(1/x)) in za vsaka taka kota je θ + φ = π/2.
obrazec: »\sec^{-1}x + \operatorname{cosec}^{-1}x = \dfrac{\pi}{2}« -/
theorem arcsec_arccosec (x : ℝ) :
    (1 ≤ |x| → (arccos (1 / x) ∈ Set.Icc 0 π ∧ cos (arccos (1 / x)) = 1 / x) ∧
      (arcsin (1 / x) ∈ Set.Icc (-(π / 2)) (π / 2) ∧ sin (arcsin (1 / x)) = 1 / x)) ∧
    ∀ θ ∈ Set.Icc 0 π, cos θ = 1 / x → ∀ φ ∈ Set.Icc (-(π / 2)) (π / 2), sin φ = 1 / x → θ + φ = π / 2 := by
  refine ⟨fun hx => ?_, fun θ hθ hc φ hφ hs => ?_⟩
  · have hx0 : 0 < |x| := by linarith
    have h1 : |1 / x| ≤ 1 := by
      rw [abs_div, abs_one, div_le_one hx0]
      exact hx
    obtain ⟨hl, hr⟩ := abs_le.1 h1
    exact ⟨⟨⟨arccos_nonneg _, arccos_le_pi _⟩, cos_arccos hl hr⟩,
      ⟨⟨neg_pi_div_two_le_arcsin _, arcsin_le_pi_div_two _⟩, sin_arcsin hl hr⟩⟩
  · have h1 : θ = arccos (1 / x) := by rw [← hc, arccos_cos hθ.1 hθ.2]
    have h2 : φ = arcsin (1 / x) := by rw [← hs, arcsin_sin hφ.1 hφ.2]
    rw [h1, h2, arccos_eq_pi_div_two_sub_arcsin]
    ring

/-! ## Potence in eksponentne enačbe -/

/-- Potenca z naravnim eksponentom je produkt n enakih faktorjev.
obrazec: »a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n\text{-krat}}« -/
theorem potenca_produkt (a : ℝ) (n : ℕ) : a ^ n = (List.replicate n a).prod := (List.prod_replicate n a).symm

/-- Enakost potenc z isto osnovo a > 0, a ≠ 1 (realna eksponenta).
obrazec: »a^{m} = a^{n} \iff m = n \quad (a > 0,\ a \ne 1)«
obrazec: »a^m = a^n \iff m = n \quad (a > 0,\ a \ne 1)«
obrazec: »a^{m} = a^{n} \Rightarrow m = n \quad (a > 0,\ a \ne 1)«
obrazec: »a^m = a^n \Rightarrow m = n \quad (a > 0,\ a \ne 1)«
obrazec: »a^{x} = a^{y} \Rightarrow x = y \quad (a > 0,\ a \ne 1)« -/
theorem eksponentna_enacba (a x y : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : a ^ x = a ^ y ↔ x = y := by
  constructor
  · intro h
    have hl : Real.log a ≠ 0 := by
      intro h0
      rcases Real.log_eq_zero.1 h0 with h | h | h <;> [linarith; exact ha1 h; linarith]
    have := congrArg Real.log h
    rw [Real.log_rpow ha, Real.log_rpow ha] at this
    exact mul_right_cancel₀ hl this
  · rintro rfl
    rfl

/-! ## Zaporedja in vrste -/

/-- Neskončna geometrijska vrsta a₁ + a₁q + a₁q² + … s |q| < 1 konvergira k a₁/(1 − q).
obrazec: »D + Dq + Dq^2 + \ldots = \dfrac{D}{1 - q} \quad (|q| < 1)«
obrazec: »S_\infty = \dfrac{a_1}{1 - q},\ |q| < 1«
obrazec: »\text{vsota} = \dfrac{a_1}{1 - q},\ |q| < 1«
obrazec: »S = \dfrac{S_1}{1 - q},\ |q| < 1«
obrazec: »o = \dfrac{o_1}{1 - q},\ |q| < 1« -/
theorem geometrijska_vrsta (a q : ℝ) (hq : |q| < 1) : HasSum (fun n : ℕ => a * q ^ n) (a / (1 - q)) := by
  rw [div_eq_mul_inv]
  exact (hasSum_geometric_of_abs_lt_one hq).mul_left a

/-- Vsota kvadratov členov geometrijske vrste (|q| < 1): a₁²/(1 − q²).
obrazec: »s_2 = \dfrac{a_1^2}{1 - q^2},\ |q| < 1« -/
theorem vrsta_kvadratov (a q : ℝ) (hq : |q| < 1) :
    HasSum (fun n : ℕ => (a * q ^ n) ^ 2) (a ^ 2 / (1 - q ^ 2)) := by
  have h2 : |q ^ 2| < 1 := by
    rw [abs_pow]
    nlinarith [abs_nonneg q]
  convert geometrijska_vrsta (a ^ 2) (q ^ 2) h2 using 1
  funext n
  ring

/-- Trije zaporedni pozitivni členi geometrijskega zaporedja (a₂/a₁ = a₃/a₂): a₂ je geometrijska sredina.
obrazec: »a_2 = \sqrt{a_1 a_3},\ a_1, a_2, a_3 > 0« -/
theorem geometrijska_sredina (a₁ a₂ a₃ : ℝ) (h1 : 0 < a₁) (h2 : 0 < a₂) (_h3 : 0 < a₃) (h : a₂ / a₁ = a₃ / a₂) :
    a₂ = √(a₁ * a₃) := by
  rw [div_eq_div_iff h1.ne' h2.ne'] at h
  rw [mul_comm a₁, ← h, ← sq, Real.sqrt_sq h2.le]

/-! ## Polinomi in števila -/

/-- Racionalna ničla x = p/q (okrajšan ulomek, q > 0) polinoma s celimi koeficienti: p | a₀ in q | aₙ.
obrazec: »x = \dfrac{p}{q},\ p \mid a_0,\ q \mid a_n«
pogoj: »a_0, \ldots, a_n \in \mathbb{Z},\ \dfrac{p}{q} \text{ okrajšan}« -/
theorem racionalne_nicle (p : ℤ[X]) (r : ℚ) (hr : aeval r p = 0) :
    r.num ∣ p.coeff 0 ∧ (r.den : ℤ) ∣ p.leadingCoeff := by
  have hd : (r.den : ℤ) ∈ nonZeroDivisors ℤ := mem_nonZeroDivisors_of_ne_zero (by exact_mod_cast r.den_nz)
  have hpr : IsRelPrime r.num (r.den : ℤ) := by
    apply IsCoprime.isRelPrime
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd]
    simpa using r.reduced
  have hmk : IsLocalization.mk' ℚ r.num (⟨(r.den : ℤ), hd⟩ : nonZeroDivisors ℤ) = r := by
    rw [IsFractionRing.mk'_eq_div]
    simp [Rat.num_div_den]
  obtain ⟨h1, h2⟩ := IsFractionRing.num_den_unique ℤ r r.num ⟨_, hd⟩ hpr hmk
  exact ⟨h1.symm.dvd.trans (num_dvd_of_is_root hr), h2.symm.dvd.trans (den_dvd_of_is_root hr)⟩

/-- Kvadratna enačba x² + px + q = 0 z realnima p, q in nerealno rešitvijo x₁: rešitvi sta natanko x₁ in x̄₁.
obrazec: »x_2 = \bar{x}_1,\ p, q \in \mathbb{R},\ x_1 \notin \mathbb{R}« -/
theorem konjugirani_resitvi (p q : ℝ) (x₁ : ℂ) (hx : x₁ ^ 2 + p * x₁ + q = 0) (hi : x₁.im ≠ 0) (z : ℂ) :
    z ^ 2 + p * z + q = 0 ↔ z = x₁ ∨ z = (starRingEnd ℂ) x₁ := by
  have hre := congrArg Complex.re hx
  have him := congrArg Complex.im hx
  simp [sq] at hre him
  have hp : p = -2 * x₁.re := by
    have : x₁.im * (2 * x₁.re + p) = 0 := by linear_combination him
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h hi
    · linarith
  have hq : q = x₁.re ^ 2 + x₁.im ^ 2 := by
    subst hp
    nlinarith
  have hf : z ^ 2 + p * z + q = (z - x₁) * (z - (starRingEnd ℂ) x₁) := by
    apply Complex.ext <;> simp [sq, hp, hq] <;> ring
  rw [hf, mul_eq_zero, sub_eq_zero, sub_eq_zero]

private lemma ne_deli (x : ℤ) (hx : Odd x) : ¬((2 : ℕ) : ℤ) ∣ x := fun h => by
  push_cast at h
  exact (Int.not_even_iff_odd.2 hx) (even_iff_two_dvd.2 h)

/-- Eksponent števila 2 v a^n − 1 za lih n (a celo število): v₂(aⁿ − 1) = v₂(a − 1).
obrazec: »v_2(a^n - 1) = v_2(a - 1) \quad (n \text{ lih})« -/
theorem v2_lihe_potence (a : ℤ) (n : ℕ) (hn : Odd n) :
    padicValInt 2 (a ^ n - 1) = padicValInt 2 (a - 1) := by
  rcases Int.even_or_odd a with ha | ha
  · have hn0 : n ≠ 0 := by
      rcases hn with ⟨k, rfl⟩
      omega
    have h1 : Odd (a - 1) := ha.sub_odd odd_one
    have h2 : Odd (a ^ n - 1) := (Int.even_pow.2 ⟨ha, hn0⟩).sub_odd odd_one
    rw [padicValInt.eq_zero_of_not_dvd (ne_deli _ h1), padicValInt.eq_zero_of_not_dvd (ne_deli _ h2)]
  · rcases eq_or_ne a 1 with rfl | ha1
    · simp
    have hs : Odd (∑ i ∈ Finset.range n, a ^ i) := by
      rw [← ZMod.intCast_eq_one_iff_odd]
      push_cast
      rw [ZMod.intCast_eq_one_iff_odd.2 ha]
      simpa [← ZMod.natCast_eq_one_iff_odd] using hn
    have hf : a ^ n - 1 = (a - 1) * ∑ i ∈ Finset.range n, a ^ i := by
      rw [mul_comm, geom_sum_mul]
    have hs0 : ∑ i ∈ Finset.range n, a ^ i ≠ 0 := fun h => by
      rw [h] at hs
      exact (Int.not_even_iff_odd.2 hs) ⟨0, rfl⟩
    rw [hf, padicValInt.mul (sub_ne_zero.2 ha1) hs0, padicValInt.eq_zero_of_not_dvd (ne_deli _ hs), add_zero]

/-! ## Verjetnost (verjetnostna mera μ, dogodki so merljive množice; A + B = A ∪ B, A · B = A ∩ B) -/

section Verjetnost

variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]

/-- Verjetnost produkta dogodkov: P(A ∩ B) = P(A)·P(B | A); zamenjava vlog A in B da P(A ∩ B) = P(B)·P(A | B).
obrazec: »P(A \cap B) = P(A)\,P(B \mid A)«
obrazec: »P(A \cdot B) = P(A) \cdot P(B \mid A)«
obrazec: »P(R_1 \cap R_2) = P(R_1)\,P(R_2 \mid R_1)« -/
theorem verjetnost_produkta (A B : Set Ω) (hA : MeasurableSet A) :
    μ.real (A ∩ B) = μ.real A * (cond μ A).real B := by
  simp only [measureReal_def]
  rw [← ENNReal.toReal_mul, mul_comm, cond_mul_eq_inter hA B μ]

/-- Pogojna verjetnost: P(A ∩ B) = P(B)·P(A | B) in P(B | A) = P(A ∩ B)/P(A) (pri P(A) = 0 sta obe strani 0).
obrazec: »P(A \cap B) = P(B)\,P(A \mid B),\quad P(B \mid A) = \dfrac{P(A \cap B)}{P(A)}« -/
theorem pogojna_verjetnost (A B : Set Ω) (hA : MeasurableSet A) (hB : MeasurableSet B) :
    μ.real (A ∩ B) = μ.real B * (cond μ B).real A ∧ (cond μ A).real B = μ.real (A ∩ B) / μ.real A := by
  constructor
  · rw [Set.inter_comm, verjetnost_produkta μ B A hB]
  · rcases eq_or_ne (μ.real A) 0 with h0 | h0
    · have hA0 : μ A = 0 := (measureReal_eq_zero_iff (measure_ne_top μ A)).1 h0
      rw [h0, div_zero, measureReal_def, cond_apply hA, hA0, measure_mono_null Set.inter_subset_left hA0,
        mul_zero, ENNReal.toReal_zero]
    · rw [verjetnost_produkta μ A B hA]
      field_simp

/-- Natanko eden od dogodkov A, B (simetrična razlika): P = P(A + B) − P(A · B).
obrazec: »P(\text{natanko eden}) = P(A + B) - P(A \cdot B)« -/
theorem natanko_eden (A B : Set Ω) (hA : MeasurableSet A) (hB : MeasurableSet B) :
    μ.real (symmDiff A B) = μ.real (A ∪ B) - μ.real (A ∩ B) := by
  have hd : Disjoint (symmDiff A B) (A ∩ B) := by
    rw [Set.disjoint_iff]
    intro x ⟨h1, h2⟩
    rcases h1 with ⟨h, hn⟩ | ⟨h, hn⟩ <;> exact hn (by simp_all)
  have hu : symmDiff A B ∪ (A ∩ B) = A ∪ B := by
    ext x
    simp only [Set.mem_union, Set.mem_symmDiff, Set.mem_inter_iff]
    tauto
  have := measureReal_union (μ := μ) hd (hA.inter hB)
  rw [hu] at this
  linarith

/-- Nasprotni dogodek vsote: P(\overline{A + B}) = 1 − P(A + B).
obrazec: »P(\overline{A + B}) = 1 - P(A + B)« -/
theorem nasprotni_vsote (A B : Set Ω) (hA : MeasurableSet A) (hB : MeasurableSet B) :
    μ.real (A ∪ B)ᶜ = 1 - μ.real (A ∪ B) := probReal_compl_eq_one_sub (hA.union hB)

/-- Vsaj eden od dogodkov Aᵢ (števno mnogo) se zgodi z verjetnostjo 1 − P(nobeden).
obrazec: »P(\text{at least one}) = 1 - P(\text{none})« -/
theorem vsaj_eden {ι : Type*} [Countable ι] (A : ι → Set Ω) (hA : ∀ i, MeasurableSet (A i)) :
    μ.real (⋃ i, A i) = 1 - μ.real (⋂ i, (A i)ᶜ) := by
  rw [← Set.compl_iUnion, probReal_compl_eq_one_sub (MeasurableSet.iUnion hA)]
  ring

/-- Celoštevilska slučajna spremenljivka X: P(X ≥ k) = 1 − P(X ≤ k − 1).
obrazec: »P(X \ge k) = 1 - P(X \le k - 1)«
pogoj: »X \text{ ima celoštevilske vrednosti},\ k \in \mathbb{Z}« -/
theorem vsaj_k (X : Ω → ℤ) (hX : Measurable X) (k : ℤ) :
    μ.real {ω | k ≤ X ω} = 1 - μ.real {ω | X ω ≤ k - 1} := by
  have hc : {ω | k ≤ X ω} = {ω | X ω ≤ k - 1}ᶜ := by
    ext ω
    simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_le]
    omega
  rw [hc, probReal_compl_eq_one_sub (measurableSet_le hX measurable_const)]

/-- Pričakovano število dogodkov, ki se zgodijo, med N dogodki z verjetnostjo p: N·p (vsota indikatorjev).
obrazec: »\text{expected number} = N \cdot p« -/
theorem pricakovano_stevilo {ι : Type*} (s : Finset ι) (A : ι → Set Ω) (hA : ∀ i, MeasurableSet (A i)) (p : ℝ)
    (hp : ∀ i ∈ s, μ.real (A i) = p) :
    ∫ ω, (∑ i ∈ s, (A i).indicator (1 : Ω → ℝ) ω) ∂μ = s.card * p := by
  rw [integral_finsetSum]
  · rw [Finset.sum_congr rfl (fun i hi => by rw [integral_indicator_one (hA i), hp i hi])]
    simp [Finset.sum_const, nsmul_eq_mul]
  · intro i _
    exact (integrable_const 1).indicator (hA i)

end Verjetnost

/-- Enakomerna verjetnost na končni množici izidov: P(A | B) = n(A ∩ B)/n(B) (pri n(B) = 0 sta obe strani 0).
obrazec: »P(A \mid B) = \dfrac{n(A \cap B)}{n(B)}«
obrazec: »P(A \mid B) = \dfrac{n(A \cdot B)}{n(B)}«
obrazec: »P(A \mid B) = \dfrac{\text{število izidov v } A \cdot B}{\text{število izidov v } B}« -/
theorem pogojna_enakomerna {Ω : Type*} [Fintype Ω] [DecidableEq Ω] [MeasurableSpace Ω]
    [MeasurableSingletonClass Ω] (A B : Finset Ω) :
    (cond (uniformOn (Set.univ : Set Ω)) (B : Set Ω)).real (A : Set Ω) = ((A ∩ B).card : ℝ) / B.card := by
  rw [measureReal_def, uniformOn, cond_cond_eq_cond_inter MeasurableSet.univ B.measurableSet, Set.univ_inter,
    ← uniformOn, uniformOn_apply_finset, ENNReal.toReal_div, Finset.inter_comm]
  simp

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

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
    (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) : Triangle ℝ ℂ :=
  ⟨![A, B, C], affineIndependent_iff_not_collinear_set.2 (nekolinearne A B C h)⟩

private noncomputable abbrev t₀ : Triangle ℝ ℂ := trikotnik 0 1 Complex.I (by simp)

private noncomputable abbrev t₂ : Triangle ℝ ℂ :=
  trikotnik ((2 : ℝ) • 0) ((2 : ℝ) • 1) ((2 : ℝ) • Complex.I) (by simp)

private lemma raztezek (x y : ℂ) : dist ((2 : ℝ) • x) ((2 : ℝ) • y) = 2 * dist x y := by
  rw [dist_smul₀, Real.norm_two]

private noncomputable abbrev tE : Triangle ℝ ℂ :=
  trikotnik 0 1 (1 / 2 + √3 / 2 * Complex.I) (by simp)

private lemma stranica_E : dist (0 : ℂ) 1 = 1 ∧ dist (1 : ℂ) (1 / 2 + √3 / 2 * Complex.I) = 1 ∧
    dist (1 / 2 + √3 / 2 * Complex.I : ℂ) 0 = 1 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨by simp, ?_, ?_⟩ <;> rw [Complex.dist_eq_re_im, Real.sqrt_eq_one] <;> simp <;> nlinarith

/-- Model: ploščina trikotnika v ravnini je Lebesguova mera zaprtega trikotnika. -/
example (t : Triangle ℝ (EuclideanSpace ℝ (Fin 2))) : t.volume = volume.real t.closedInterior :=
  t.volume_eq_volume_real_closedInterior (by simp)
example := ploscina_sin t₀
example := sin_iz_ploscine t₀
example := heron t₀
example := ploscina_visina t₀
example := sinusni_izrek_polmer t₀
example := polmer_ocrtane t₀
example := ploscina_koordinate t₀
example := enakostranicni tE 1 stranica_E.2.1 stranica_E.2.2 stranica_E.1
example := pravokotni (trikotnik 1 Complex.I 0 (by simp)) (by
  show ∠ Complex.I 0 1 = π / 2
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner])
example := podobna_trikotnika t₀ t₂ 2 two_pos (raztezek _ _) (raztezek _ _) (raztezek _ _)
example := ploscina_ADE t₀ (trikotnik 0 (0 + (1 / 4 : ℝ) • (1 - 0)) (0 + (1 / 4 : ℝ) • (Complex.I - 0)) (by simp))
  (1 / 4) (1 / 4) (1 / 4) rfl rfl rfl (by
    show (0 + (1 / 4 : ℝ) • (Complex.I - 0)) - (0 + (1 / 4 : ℝ) • (1 - 0)) = (1 / 4 : ℝ) • (Complex.I - 1)
    module)
example := ploscina_ob_oseh (trikotnik 0 ((-1 : ℝ) : ℂ) ((1 : ℝ) * Complex.I) (by simp)) 1 1 (-1) one_ne_zero
  (by norm_num) rfl rfl rfl
example := ploscina_pravokotnika 1 2 (by norm_num) (by norm_num)
example := ploscina_kolobarja 0 1 2 (by norm_num) (by norm_num)
example := prostornina_prizme (Metric.ball 0 1) 1 (by norm_num)
example := podoben_lik (Metric.ball 0 1) 2 (by norm_num) id isometry_id
example := podobno_telo (Metric.ball 0 1) (3 / 2) (by norm_num) id isometry_id
private abbrev oglisca : Fin 3 → ℂ := ![0, 1, Complex.I]

private noncomputable abbrev raztezek_2 (z : ℂ) : ℂ := (2 : ℝ) • z

example := obseg_podobnega 2 oglisca raztezek_2 2 raztezek
example := arctan_arccot 1
example := arctan_vsote (2 / 7) (3 / 5) (by norm_num)
example := arctan_razlike (3 / 8) (1 / 5) (by norm_num)
example := arcsec_arccosec 2
example := eksponentna_enacba 2 (2 * 3 - 1) 5 (by norm_num) (by norm_num)
example := geometrijska_vrsta 1 (1 / 2) (by norm_num [abs_of_pos])
example := vrsta_kvadratov 1 (1 / 2) (by norm_num [abs_of_pos])
example := geometrijska_sredina 1 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := racionalne_nicle (X - C 1) 1 (by simp)
example := konjugirani_resitvi 0 1 Complex.I (by simp [sq]) (by simp) 0
example := v2_lihe_potence 3 65 ⟨32, rfl⟩
example := verjetnost_produkta (Measure.dirac true) {true} {true} (measurableSet_singleton _)
example := pogojna_verjetnost (Measure.dirac true) {true} {true} (measurableSet_singleton _) (measurableSet_singleton _)
example := natanko_eden (Measure.dirac true) {true} {false} (measurableSet_singleton _) (measurableSet_singleton _)
example := nasprotni_vsote (Measure.dirac true) {true} {false} (measurableSet_singleton _) (measurableSet_singleton _)
example := vsaj_eden (Measure.dirac true) (fun _ : ℕ => {true}) (fun _ => measurableSet_singleton _)
example := vsaj_k (Measure.dirac true) (fun b => if b then 1 else 0) (measurable_of_finite _) 1
example := pogojna_enakomerna (Ω := Bool) {true} {true}
example := pricakovano_stevilo (Measure.dirac true) (Finset.range 2) (fun _ => {true}) (fun _ => measurableSet_singleton _)
  1 (fun _ _ => by simp)

end Evklid.Generatorji.Obrazci8
