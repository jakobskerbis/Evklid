/-
vir: content/lessons/MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah.md
sha256: e848ca3f5a8b525249fce4cef0e23ef379c515ea21d704742004a4ffd4f0d183
Model: ravnina je evklidska ravnina `E2` (točke `!₂[x, y]`, razdalja `dist`, kot `∠ A C B`, pravi kot je π/2), škatla je v
`E3`. Ploščine (nagnjeni kvadrati, kvadrati na stranicah, trikotniki) so Lebesgueova mera `pl` večkotnika `lik` z danimi
oglišči (konveksna ogrinjača) v ℝ × ℝ; tam je pravi kot `PraviPri` (skalarni produkt 0), dolžina pa `dolz`. Rob pulta v
Primeru 4 je os x, A = (0, 3), B = (6, 5), B' = (6, −5). Enote (cm, m, cm²) so izpuščene, računa se s števili; pretvorba
250 cm = 2,5 m uporabi 1 m = 100 cm. Decimalna števila so točna, »približno« je |x − približek| < 0,05.
Ni v Leanu: zgodbe, merjenje pekača in risbe; simulaciji; poimenovanja (hipotenuza, kateta, korak); nasveti (računaj s
kvadrati do konca, koreni enkrat na koncu; ustvari pravi kot s pomožno črto); da razrez okvira na kvadrat in štiri kotne
trikotnike pokrije ves okvir (dokazane so ploščine vseh delov in da se vsota ujema z okvirom); »isti trikotnik kot pri
pekaču« v Premisli o koraku (4, 3) (desetkratna povečava je dokazana v `zgodba`); vprašanji in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.PitagorovIzrekVTekmovalnihNalogah

open MeasureTheory Set EuclideanGeometry Real
open scoped Pointwise

/-! ## Ploščina večkotnikov -/

/-- Ploščina lika v ravnini ℝ × ℝ (Lebesgueova mera). -/
noncomputable def pl (S : Set (ℝ × ℝ)) : ℝ := (volume S).toReal

/-- Večkotnik z danimi oglišči in notranjostjo (konveksna ogrinjača). -/
def lik (O : Set (ℝ × ℝ)) : Set (ℝ × ℝ) := convexHull ℝ O

/-- Ploščina slike lika pri preslikavi (s, t) ↦ A + s·u + t·v: množi se z |det(u, v)|.
pomozno -/
theorem pl_slika (S : Set (ℝ × ℝ)) (A u v : ℝ × ℝ) :
    pl (lik ((fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S)) = |u.1 * v.2 - v.1 * u.2| * pl (lik S) := by
  let L : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ := Matrix.toLin (Module.Basis.finTwoProd ℝ) (Module.Basis.finTwoProd ℝ) !![u.1, v.1; u.2, v.2]
  have hL : ∀ p, L p = p.1 • u + p.2 • v := by
    intro p
    simp only [L, Matrix.toLin_finTwoProd_apply]
    ext <;> simp <;> ring
  have hd : LinearMap.det L = u.1 * v.2 - v.1 * u.2 := by
    simp only [L, LinearMap.det_toLin, Matrix.det_fin_two_of]
  have h1 : (fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S = A +ᵥ (L '' S) := by
    rw [show A +ᵥ (L '' S) = (fun x => A + x) '' (L '' S) from rfl, image_image]
    simp only [hL]
  rw [pl, pl, lik, lik, h1, convexHull_vadd, ← LinearMap.image_convexHull, measure_vadd,
    Measure.addHaar_image_linearMap, ENNReal.toReal_mul, hd, ENNReal.toReal_ofReal (abs_nonneg _)]

/-- Trikotnik (0, 0), (1, 0), (0, 1) je množica x ≥ 0, y ≥ 0, x + y ≤ 1.
pomozno -/
theorem lik_T0 : lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} = {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
  apply Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl) <;> norm_num
    · rintro p ⟨h1, h2, h3⟩ q ⟨h4, h5, h6⟩ a b ha hb hab
      simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      refine ⟨by positivity, by positivity, by nlinarith⟩
  · rintro ⟨x, y⟩ ⟨h1, h2, h3⟩
    simp only at h1 h2 h3
    have h := (convex_convexHull ℝ {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}).sum_mem
      (t := (Finset.univ : Finset (Fin 3))) (w := ![1 - x - y, x, y]) (z := ![(0, 0), (1, 0), (0, 1)])
      (by intro i _; fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_three]; ring)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    simpa [Fin.sum_univ_three, lik] using h

/-- Ploščina trikotnika (0, 0), (1, 0), (0, 1) je 1/2.
pomozno -/
theorem pl_T0 : pl (lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}) = 1 / 2 := by
  have h : volume {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ENNReal.ofReal (1 / 2) := by
    have hm : MeasurableSet {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
      apply IsClosed.measurableSet
      exact (isClosed_le continuous_const continuous_fst).inter
        ((isClosed_le continuous_const continuous_snd).inter
          (isClosed_le (continuous_fst.add continuous_snd) continuous_const))
    rw [Measure.volume_eq_prod, Measure.prod_apply hm]
    have e : ∀ x : ℝ, volume (Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1}) =
        (Icc (0 : ℝ) 1).indicator (fun x => ENNReal.ofReal (1 - x)) x := by
      intro x
      by_cases hx : x ∈ Icc (0 : ℝ) 1
      · rw [indicator_of_mem hx]
        have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = Icc 0 (1 - x) := by
          ext y
          simp only [mem_preimage, mem_ofPred_eq, mem_Icc]
          constructor
          · rintro ⟨-, h2, h3⟩; exact ⟨h2, by linarith⟩
          · rintro ⟨h2, h3⟩; exact ⟨hx.1, h2, by linarith⟩
        rw [this, Real.volume_Icc, sub_zero]
      · rw [indicator_of_notMem hx]
        have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ∅ := by
          ext y
          simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          rintro ⟨h1, h2, h3⟩; exact hx ⟨h1, by linarith⟩
        rw [this, measure_empty]
    simp_rw [e]
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
    · congr 1
      rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
      rw [intervalIntegral.integral_sub (f := fun _ : ℝ => (1 : ℝ)) (g := fun x : ℝ => x) intervalIntegrable_const
        (continuous_id.intervalIntegrable 0 1)]
      norm_num
    · exact (by fun_prop : Continuous fun x : ℝ => 1 - x).integrableOn_Icc
    · filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
      simp only [Pi.zero_apply]; linarith [hx.2]
  rw [pl, lik_T0, h, ENNReal.toReal_ofReal (by norm_num)]

/-- Ploščina trikotnika z danimi oglišči.
pomozno -/
theorem pl_trik (A B C : ℝ × ℝ) :
    pl (lik {A, B, C}) = |(B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)| / 2 := by
  have h : ({A, B, C} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (C - A))) '' {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} := by
    simp [image_insert_eq]
  rw [h, pl_slika, pl_T0]
  simp only [Prod.fst_sub, Prod.snd_sub]
  ring

/-- Ploščina paralelograma ABCD (A + C = B + D) z danimi oglišči.
pomozno -/
theorem pl_par (A B C D : ℝ × ℝ) (h : A + C = B + D) :
    pl (lik {A, B, C, D}) = |(B.1 - A.1) * (D.2 - A.2) - (D.1 - A.1) * (B.2 - A.2)| := by
  have hC : C = B + D - A := by rw [← h]; abel
  have h1 : ({A, B, C, D} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (D - A))) '' ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1}) := by
    rw [hC]
    ext q
    simp only [insert_prod, singleton_prod, image_union, image_insert_eq, image_singleton, mem_union, mem_insert_iff,
      mem_singleton_iff, zero_smul, one_smul, zero_add, add_zero]
    have e1 : A + (B - A) = B := by abel
    have e2 : A + (D - A) = D := by abel
    have e3 : A + (B - A + (D - A)) = B + D - A := by abel
    rw [e1, e2, e3]
    tauto
  have h2 : pl (lik ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1})) = 1 := by
    rw [pl, lik, convexHull_prod, convexHull_pair, segment_eq_Icc zero_le_one, Measure.volume_eq_prod,
      Measure.prod_prod, Real.volume_Icc]
    norm_num
  rw [h1, pl_slika, h2]
  simp only [Prod.fst_sub, Prod.snd_sub, mul_one]

/-- Ravnina s točkami `!₂[x, y]` in evklidsko razdaljo `dist`. -/
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- Prostor s točkami `!₂[x, y, z]`. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- Nagnjeni kvadrat s korakom (a, b): oglišča ležijo na stranicah okvira [0, a+b] × [0, a+b]. -/
def nagnjen (a b : ℝ) : Set (ℝ × ℝ) := lik {(a, 0), (a + b, a), (b, a + b), (0, b)}

/-- Kvadrat, ki stoji na daljici AB (stranica AB, zavrtena za 90°). -/
def kvadratNa (A B : ℝ × ℝ) : Set (ℝ × ℝ) :=
  lik {A, B, (B.1 - (B.2 - A.2), B.2 + (B.1 - A.1)), (A.1 - (B.2 - A.2), A.2 + (B.1 - A.1))}

/-- Dolžina daljice AB v koordinatah. -/
noncomputable def dolz (A B : ℝ × ℝ) : ℝ := √((B.1 - A.1) ^ 2 + (B.2 - A.2) ^ 2)

/-! ## Orodja -/

/-- Koren iz a² je a (a ≥ 0).
pomozno -/
theorem koren (x a : ℝ) (ha : 0 ≤ a) (h : a ^ 2 = x) : √x = a := by rw [← h, Real.sqrt_sq ha]

/-- Za d ≥ 0 in a ≥ 0 je d² = x natanko pri d = a, če je a² = x.
pomozno -/
theorem koren_iff {d a x : ℝ} (hd : 0 ≤ d) (ha : 0 ≤ a) (h : a ^ 2 = x) : d ^ 2 = x ↔ d = a := by
  rw [← h]; exact ⟨fun e => (pow_left_inj₀ hd ha two_ne_zero).mp e, fun e => by rw [e]⟩

/-- Pravokotni trikotnik s pravim kotom v (0, 0) in katetama na oseh.
pomozno -/
theorem pravi_na_oseh (a b : ℝ) : ∠ (!₂[a, 0] : E2) !₂[0, 0] !₂[0, b] = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [EuclideanSpace.inner_eq_star_dotProduct]

/-! ## Razlaga 2–3: nagnjeni kvadrati in izrek -/

/-- Ploščina nagnjenega kvadrata s korakom (a, b): okvir (a + b)² brez štirih kotnih trikotnikov ab/2 je a² + b²;
okvir, kotni trikotniki in kvadrat so liki v ravnini s to ploščino.
pomozno -/
theorem nagnjen_pl (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    pl (nagnjen a b) = a ^ 2 + b ^ 2 ∧
      pl (lik {(0, 0), (a + b, 0), (a + b, a + b), (0, a + b)}) = (a + b) ^ 2 ∧
      pl (lik {(0, 0), (a, 0), (0, b)}) = a * b / 2 ∧ pl (lik {(a + b, 0), (a + b, a), (a, 0)}) = a * b / 2 ∧
      pl (lik {(a + b, a + b), (b, a + b), (a + b, a)}) = a * b / 2 ∧
      pl (lik {(0, a + b), (0, b), (b, a + b)}) = a * b / 2 ∧
      pl (nagnjen a b) = (a + b) ^ 2 - 4 * (a * b / 2) := by
  have h1 : pl (nagnjen a b) = a ^ 2 + b ^ 2 := by
    rw [nagnjen, pl_par _ _ _ _ (by ext <;> simp [add_comm]), ← abs_of_nonneg (by positivity : 0 ≤ a ^ 2 + b ^ 2)]
    congr 1; ring
  have hab : 0 ≤ a * b := by positivity
  refine ⟨h1, ?_, ?_, ?_, ?_, ?_, by rw [h1]; ring⟩
  · rw [pl_par _ _ _ _ (by ext <;> simp), ← abs_of_nonneg (by positivity : 0 ≤ (a + b) ^ 2)]
    congr 1; ring
  all_goals
    rw [pl_trik]
    congr 1
    rw [← abs_of_nonneg hab]
    congr 1; ring

/-- Tabela v Razlagi 2: zadnji stolpec (ploščine nagnjenih kvadratov s koraki (1,1), (2,1), (3,1), (3,2)) je vsota
kvadratov koraka.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#vzorec-v-tabeli
besedilo: »Primerjaj zadnji stolpec s koraki: $1 + 1 = 2$, $4 + 1 = 5$, $9 + 1 = 10$, $9 + 4 = 13$.« -/
theorem vzorec_v_tabeli :
    (pl (nagnjen 1 1) = 1 + 1 ∧ (1 : ℝ) + 1 = 2) ∧ (pl (nagnjen 2 1) = 4 + 1 ∧ (4 : ℝ) + 1 = 5) ∧
      (pl (nagnjen 3 1) = 9 + 1 ∧ (9 : ℝ) + 1 = 10) ∧ (pl (nagnjen 3 2) = 9 + 4 ∧ (9 : ℝ) + 4 = 13) := by
  rw [(nagnjen_pl 1 1 (by norm_num) (by norm_num)).1, (nagnjen_pl 2 1 (by norm_num) (by norm_num)).1,
    (nagnjen_pl 3 1 (by norm_num) (by norm_num)).1, (nagnjen_pl 3 2 (by norm_num) (by norm_num)).1]
  norm_num

/-- Tabela, vrstica (3, 2): okvir 25, štirje trikotniki skupaj 12, kvadrat 25 − 12 = 13.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#tabela-3-2
besedilo: »$(3, 2)$ | $25$ | $12$ | $13$« -/
theorem tabela_3_2 : ((3 : ℝ) + 2) ^ 2 = 25 ∧ 4 * ((3 : ℝ) * 2 / 2) = 12 ∧ pl (nagnjen 3 2) = 25 - 12 ∧
    pl (nagnjen 3 2) = 13 := by
  rw [(nagnjen_pl 3 2 (by norm_num) (by norm_num)).1]; norm_num

/-- Pitagorov izrek z obratom: kot pri C je pravi natanko tedaj, ko je c² = a² + b² (c = |AB|, a = |BC|, b = |AC|).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#pitagora
besedilo: »$$c^2 = a^2 + b^2$$« -/
theorem pitagora (A B C : E2) : ∠ A C B = π / 2 ↔ dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 := by
  rw [← dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A C B, dist_comm B C]
  constructor <;> intro h <;> nlinarith [h]

/-- Razdalja v koordinatah.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#razdalja-v-mrezi
besedilo: »$d = \sqrt{\Delta x^2 + \Delta y^2}$« -/
theorem razdalja (x₁ y₁ x₂ y₂ : ℝ) :
    dist (!₂[x₁, y₁] : E2) !₂[x₂, y₂] = √(|x₂ - x₁| ^ 2 + |y₂ - y₁| ^ 2) := by
  rw [EuclideanSpace.dist_eq, Fin.sum_univ_two]
  simp [Real.dist_eq, abs_sub_comm]

/-- Premisli v Razlagi 2: korak (4, 3): 4² + 3² = 16 + 9 = 25, z okvirjem 49 − 24 = 25, stranica kvadrata je 5.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#korak-4-3
besedilo: »Po vzorcu $4^2 + 3^2 = 16 + 9 = 25$. Z okvirjem: $49 - 24 = 25$. Stranica je $5$, ker je $5 \cdot 5 = 25$.« -/
theorem korak_4_3 : pl (nagnjen 4 3) = 4 ^ 2 + 3 ^ 2 ∧ (4 : ℝ) ^ 2 + 3 ^ 2 = 16 + 9 ∧ (16 : ℝ) + 9 = 25 ∧
    ((4 : ℝ) + 3) ^ 2 = 49 ∧ 4 * ((4 : ℝ) * 3 / 2) = 24 ∧ pl (nagnjen 4 3) = 49 - 24 ∧ (49 : ℝ) - 24 = 25 ∧
    dist (!₂[4, 0] : E2) !₂[4 + 3, 4] = 5 ∧ (5 : ℝ) * 5 = 25 := by
  rw [(nagnjen_pl 4 3 (by norm_num) (by norm_num)).1, razdalja, koren _ 5 (by norm_num) (by norm_num)]
  norm_num

/-- Pot po črtah mreže je za Δx, Δy ≥ 0 vsaj tako dolga kot ravna; enaki sta natanko tedaj, ko je Δx = 0 ali Δy = 0.
pomozno -/
theorem pot_po_crtah (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(x ^ 2 + y ^ 2) ≤ x + y ∧ (√(x ^ 2 + y ^ 2) = x + y ↔ x = 0 ∨ y = 0) := by
  constructor
  · rw [Real.sqrt_le_left (by positivity)]; nlinarith [mul_nonneg hx hy]
  · rw [Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity), ← mul_eq_zero]
    constructor <;> intro h <;> nlinarith

/-- Razlaga 4: razdalja točk mreže je √(Δx² + Δy²); pot po črtah Δx + Δy je daljša natanko tedaj, ko točki nista na
isti mrežni črti (Δx ≠ 0 in Δy ≠ 0), sicer sta enaki.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#pot-po-crtah
besedilo: »Ravna razdalja je $d = \sqrt{\Delta x^2 + \Delta y^2}$. Pot po črtah mreže je $\Delta x + \Delta y$ in je daljša, razen kadar točki ležita na isti mrežni črti.« -/
theorem mreza (x₁ y₁ x₂ y₂ : ℤ) :
    dist (!₂[(x₁ : ℝ), (y₁ : ℝ)] : E2) !₂[(x₂ : ℝ), (y₂ : ℝ)] =
        √(|(x₂ : ℝ) - x₁| ^ 2 + |(y₂ : ℝ) - y₁| ^ 2) ∧
      (dist (!₂[(x₁ : ℝ), (y₁ : ℝ)] : E2) !₂[(x₂ : ℝ), (y₂ : ℝ)] < |(x₂ : ℝ) - x₁| + |(y₂ : ℝ) - y₁| ↔
        ¬ (x₁ = x₂ ∨ y₁ = y₂)) ∧
      ((x₁ = x₂ ∨ y₁ = y₂) →
        dist (!₂[(x₁ : ℝ), (y₁ : ℝ)] : E2) !₂[(x₂ : ℝ), (y₂ : ℝ)] = |(x₂ : ℝ) - x₁| + |(y₂ : ℝ) - y₁|) := by
  have h := pot_po_crtah _ _ (abs_nonneg ((x₂ : ℝ) - x₁)) (abs_nonneg ((y₂ : ℝ) - y₁))
  have e : (|(x₂ : ℝ) - x₁| = 0 ∨ |(y₂ : ℝ) - y₁| = 0) ↔ (x₁ = x₂ ∨ y₁ = y₂) := by
    rw [abs_eq_zero, abs_eq_zero, sub_eq_zero, sub_eq_zero, Int.cast_inj, Int.cast_inj, eq_comm, eq_comm (a := y₂)]
  rw [razdalja, ← e, ← h.2, h.1.lt_iff_ne]
  exact ⟨rfl, Iff.rfl, fun x => x⟩

example := (mreza 0 0 3 0).2.2 (Or.inr rfl)

/-! ## Razlaga 5: trojice in obrat -/

/-- Trojica (a, b, c) naravnih števil ustreza izreku a² + b² = c².
pomozno -/
def Trojica (a b c : ℕ) : Prop := a ^ 2 + b ^ 2 = c ^ 2

/-- Naštete trojice ustrezajo izreku, prav tako vsi njihovi večkratniki (med njimi 6–8–10 in 30–40–50).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#trojice
besedilo: »$3$–$4$–$5$, $5$–$12$–$13$, $8$–$15$–$17$, $7$–$24$–$25$, $20$–$21$–$29$ in njihovi večkratniki ($6$–$8$–$10$, $30$–$40$–$50$).« -/
theorem trojice (k : ℕ) :
    (Trojica 3 4 5 ∧ Trojica 5 12 13 ∧ Trojica 8 15 17 ∧ Trojica 7 24 25 ∧ Trojica 20 21 29) ∧
      (Trojica (k * 3) (k * 4) (k * 5) ∧ Trojica (k * 5) (k * 12) (k * 13) ∧ Trojica (k * 8) (k * 15) (k * 17) ∧
        Trojica (k * 7) (k * 24) (k * 25) ∧ Trojica (k * 20) (k * 21) (k * 29)) ∧
      Trojica (2 * 3) (2 * 4) (2 * 5) ∧ Trojica 6 8 10 ∧ Trojica (10 * 3) (10 * 4) (10 * 5) ∧ Trojica 30 40 50 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Trojica]
  · simp only [Trojica]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring
  · simp [Trojica]

/-- Večkratnik vsake pitagorejske trojice je spet trojica; naštete so trojice.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#trojice-povzetek
besedilo: »Trojice: $3$–$4$–$5$, $5$–$12$–$13$, $8$–$15$–$17$, $7$–$24$–$25$, $20$–$21$–$29$ in večkratniki.« -/
theorem veckratniki :
    (Trojica 3 4 5 ∧ Trojica 5 12 13 ∧ Trojica 8 15 17 ∧ Trojica 7 24 25 ∧ Trojica 20 21 29) ∧
      ∀ a b c k : ℕ, Trojica a b c → Trojica (k * a) (k * b) (k * c) := by
  refine ⟨by simp [Trojica], ?_⟩
  intro a b c k h
  unfold Trojica at *
  rw [mul_pow, mul_pow, mul_pow, ← mul_add, h]

example := veckratniki.2 3 4 5 2 (by simp [Trojica])

/-- Obrat izreka in preverjanje vogala: iz c² = a² + b² sledi pravi kot nasproti c; pri oznakah 60 in 80 od vogala je
razdalja 100 natanko tedaj, ko je vogal pravi.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#obrat
besedilo: »Velja tudi obrat: če je $c^2 = a^2 + b^2$, je kot nasproti $c$ pravi. Kuhinjski monter tako preveri vogal pulta: na eni steni označi $60\,\text{cm}$, na drugi $80\,\text{cm}$; če sta oznaki $100\,\text{cm}$ narazen, je vogal pravi.« -/
theorem obrat (A B C : E2) :
    (dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 → ∠ A C B = π / 2) ∧
      (dist B C = 60 → dist A C = 80 → (dist A B = 100 ↔ ∠ A C B = π / 2)) := by
  refine ⟨(pitagora A B C).mpr, fun h1 h2 => ?_⟩
  rw [pitagora, h1, h2, koren_iff dist_nonneg (by norm_num : (0 : ℝ) ≤ 100) (by norm_num)]

example := (obrat (!₂[80, 0]) (!₂[0, 60]) (!₂[0, 0])).1 ((pitagora _ _ _).mp (pravi_na_oseh 80 60))
example := (obrat (!₂[80, 0]) (!₂[0, 60]) (!₂[0, 0])).2
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-- Trikotnik s stranicami 7, 8, 9: 7² + 8² = 113 ≠ 81 = 9²; noben kot ni pravi, kot nasproti 9 je oster.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#sedem-osem-devet
besedilo: »Velja $7^2 + 8^2 = 113$, a $9^2 = 81$. Enakost ne velja, zato trikotnik ni pravokoten (kot nasproti $9$ je oster).« -/
theorem sedem_osem_devet (A B C : E2) (ha : dist B C = 7) (hb : dist A C = 8) (hc : dist A B = 9) :
    (7 : ℝ) ^ 2 + 8 ^ 2 = 113 ∧ (9 : ℝ) ^ 2 = 81 ∧ (113 : ℝ) ≠ 81 ∧
      ∠ A C B ≠ π / 2 ∧ ∠ B A C ≠ π / 2 ∧ ∠ A B C ≠ π / 2 ∧ ∠ A C B < π / 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_⟩
  · rw [Ne, pitagora, ha, hb, hc]; norm_num
  · rw [Ne, pitagora, dist_comm C A, dist_comm B A, ha, hb, hc]; norm_num
  · rw [Ne, pitagora, dist_comm C B, ha, hb, hc]; norm_num
  · by_contra h
    have h1 := Real.cos_nonpos_of_pi_div_two_le_of_le (not_lt.mp h)
      ((EuclideanGeometry.angle_le_pi A C B).trans (by linarith [Real.pi_pos]))
    have h2 := dist_sq_eq_dist_sq_add_dist_sq_sub_two_mul_dist_mul_dist_mul_cos_angle A C B
    rw [ha, hb, hc] at h2
    linarith

example := sedem_osem_devet (!₂[16 / 7, √(2880 / 49)]) (!₂[7, 0]) (!₂[0, 0])
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by
    rw [razdalja]
    refine koren _ _ (by norm_num) ?_
    rw [sq_abs, sq_abs, zero_sub, zero_sub, neg_sq, neg_sq, Real.sq_sqrt (by norm_num)]; norm_num)
  (by
    rw [razdalja]
    refine koren _ _ (by norm_num) ?_
    rw [sq_abs, sq_abs, zero_sub, neg_sq, Real.sq_sqrt (by norm_num)]; norm_num)

/-! ## Primer 1: muha -/

/-- Primer 1, korak 2: d² = 6² + 8² = 36 + 64 = 100 in razdalja je 10 ploščic.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#muha-ploscice
besedilo: »$d^2 = 6^2 + 8^2 = 36 + 64 = 100$, torej $d = 10$ ploščic (trojica $6$–$8$–$10$).« -/
theorem muha_ploscice (x y : ℝ) :
    dist (!₂[x, y] : E2) !₂[x + 6, y + 8] ^ 2 = 6 ^ 2 + 8 ^ 2 ∧ (6 : ℝ) ^ 2 + 8 ^ 2 = 36 + 64 ∧
      (36 : ℝ) + 64 = 100 ∧ dist (!₂[x, y] : E2) !₂[x + 6, y + 8] = 10 ∧ Trojica 6 8 10 := by
  have h : dist (!₂[x, y] : E2) !₂[x + 6, y + 8] = 10 := by
    rw [razdalja, add_sub_cancel_left, add_sub_cancel_left]; exact koren _ _ (by norm_num) (by norm_num)
  rw [h]
  norm_num [Trojica]

/-- Primer 1, korak 3: ploščica meri 25 cm, zato je 10 ploščic 10 · 25 = 250 cm (razdalja v centimetrskih koordinatah).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#muha-cm
besedilo: »Pretvorimo v centimetre: $10 \cdot 25 = 250$.« -/
theorem muha_cm : dist (!₂[0, 0] : E2) !₂[6 * 25, 8 * 25] = 10 * 25 ∧ (10 : ℝ) * 25 = 250 := by
  refine ⟨?_, by norm_num⟩
  rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num)

/-- Primer 1, odgovor: 250 cm = 2,5 m (1 m = 100 cm).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#muha-odgovor
besedilo: »Odgovor: muha preleti $250\,\text{cm} = 2{,}5\,\text{m}$.« -/
theorem muha_odgovor (m cm : ℝ) (h : m = 100 * cm) :
    dist (!₂[0, 0] : E2) !₂[6 * 25, 8 * 25] = 250 ∧ 250 * cm = 2.5 * m := by
  refine ⟨by rw [muha_cm.1]; norm_num, by rw [h]; ring⟩

example := muha_odgovor 1 (1 / 100) (by norm_num)

/-! ## Primer 2: piškoti -/

/-- Kvadrat na daljici AB ima ploščino |AB|².
pomozno -/
theorem pl_kvadratNa (A B : ℝ × ℝ) :
    pl (kvadratNa A B) = (B.1 - A.1) ^ 2 + (B.2 - A.2) ^ 2 ∧ pl (kvadratNa A B) = dolz A B ^ 2 := by
  have h : pl (kvadratNa A B) = (B.1 - A.1) ^ 2 + (B.2 - A.2) ^ 2 := by
    rw [kvadratNa, pl_par _ _ _ _ (by ext <;> simp <;> ring),
      ← abs_of_nonneg (by positivity : 0 ≤ (B.1 - A.1) ^ 2 + (B.2 - A.2) ^ 2)]
    congr 1; ring
  exact ⟨h, by rw [h, dolz, Real.sq_sqrt (by positivity)]⟩

/-- Pravi kot pri C v koordinatah: skalarni produkt CA · CB je 0. -/
def PraviPri (C A B : ℝ × ℝ) : Prop := (A.1 - C.1) * (B.1 - C.1) + (A.2 - C.2) * (B.2 - C.2) = 0

/-- Kvadrati na stranicah in ploščina pravokotnega trikotnika (pravi kot pri C, a = |BC|, b = |AC|).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kvadrati-na-stranicah
besedilo: »Kvadrati na stranicah: $p_c = p_a + p_b$; trikotnik: $p = \dfrac{a \cdot b}{2}$« -/
theorem kvadrati_na_stranicah (A B C : ℝ × ℝ) (h : PraviPri C A B) :
    pl (kvadratNa A B) = pl (kvadratNa B C) + pl (kvadratNa A C) ∧
      pl (lik {A, B, C}) = dolz B C * dolz A C / 2 := by
  unfold PraviPri at h
  constructor
  · rw [(pl_kvadratNa A B).1, (pl_kvadratNa B C).1, (pl_kvadratNa A C).1]; linarith
  · rw [pl_trik, dolz, dolz, ← Real.sqrt_mul (by positivity)]
    congr 1
    rw [← Real.sqrt_sq_eq_abs]
    congr 1
    linear_combination (-1 : ℝ) * ((A.1 - C.1) * (B.1 - C.1) + (A.2 - C.2) * (B.2 - C.2)) * h

example := kvadrati_na_stranicah (5, 0) (0, 12) (0, 0) (by simp [PraviPri])

/-- Primer 2, korak 1: hipotenuza AB je daljša od obeh katet, zato je kvadrat na njej največji (A ≠ C, B ≠ C).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#najvecji-piskot
besedilo: »Največji piškot leži ob hipotenuzi, ker je ta najdaljša stranica.« -/
theorem najvecji_piskot (A B C : ℝ × ℝ) (h : PraviPri C A B) (hA : A ≠ C) (hB : B ≠ C) :
    dolz B C < dolz A B ∧ dolz A C < dolz A B ∧
      pl (kvadratNa B C) < pl (kvadratNa A B) ∧ pl (kvadratNa A C) < pl (kvadratNa A B) := by
  have hp : ∀ X : ℝ × ℝ, X ≠ C → 0 < (X.1 - C.1) ^ 2 + (X.2 - C.2) ^ 2 := by
    intro X hX
    by_contra hc
    apply hX
    ext <;> nlinarith [sq_nonneg (X.1 - C.1), sq_nonneg (X.2 - C.2)]
  have a := hp A hA
  have b := hp B hB
  unfold PraviPri at h
  rw [(pl_kvadratNa _ _).1, (pl_kvadratNa _ _).1, (pl_kvadratNa _ _).1]
  refine ⟨Real.sqrt_lt_sqrt (by positivity) ?_, Real.sqrt_lt_sqrt (by positivity) ?_, ?_, ?_⟩ <;> nlinarith

example := najvecji_piskot (5, 0) (0, 12) (0, 0) (by simp [PraviPri]) (by simp) (by simp)

/-- Enakokraki trikotnik s krakoma k, osnovnico 2m in višino h (h² = k² − m²) ima ploščino 2m · h/2, kjer koli leži.
pomozno -/
theorem pl_enakokrak (A B C : ℝ × ℝ) (k m h : ℝ) (hm : 0 ≤ m) (hh : 0 ≤ h) (hv : h ^ 2 = k ^ 2 - m ^ 2)
    (hb : dolz A B = k) (hc : dolz A C = k) (ho : dolz B C = 2 * m) : pl (lik {A, B, C}) = 2 * m * h / 2 := by
  have q : ∀ X Y : ℝ × ℝ, dolz X Y ^ 2 = (Y.1 - X.1) ^ 2 + (Y.2 - X.2) ^ 2 := fun X Y => by
    unfold dolz; exact Real.sq_sqrt (by positivity)
  have b := q A B; have c := q A C; have o := q B C
  rw [hb] at b; rw [hc] at c; rw [ho] at o
  rw [pl_trik]
  congr 1
  rw [← abs_of_nonneg (show 0 ≤ 2 * m * h by positivity), ← sq_eq_sq_iff_abs_eq_abs]
  have d : (B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2) = k ^ 2 - 2 * m ^ 2 := by linarith
  have l : ((B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)) ^ 2 =
      ((B.1 - A.1) ^ 2 + (B.2 - A.2) ^ 2) * ((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2) -
        ((B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2)) ^ 2 := by ring
  rw [l, ← b, ← c, d, mul_pow, hv]; ring

/-- Iz ploščin kvadratov na hipotenuzi (169) in eni kateti (25) sledijo ploščina tretjega kvadrata, kateti
in ploščina trikotnika.
pomozno -/
theorem piskoti (A B C : ℝ × ℝ) (h : PraviPri C A B) (hc : pl (kvadratNa A B) = 169)
    (ha : pl (kvadratNa B C) = 25) :
    pl (kvadratNa A C) = 144 ∧ dolz B C = 5 ∧ dolz A C = 12 ∧ pl (lik {A, B, C}) = 30 := by
  have h1 := kvadrati_na_stranicah A B C h
  have hb : pl (kvadratNa A C) = 144 := by linarith [h1.1]
  have e1 : dolz B C = 5 := by
    rw [(pl_kvadratNa B C).2] at ha
    exact (koren_iff (Real.sqrt_nonneg _) (by norm_num) (by norm_num)).mp ha
  have e2 : dolz A C = 12 := by
    have hb' := hb
    rw [(pl_kvadratNa A C).2] at hb'
    exact (koren_iff (Real.sqrt_nonneg _) (by norm_num) (by norm_num)).mp hb'
  refine ⟨hb, e1, e2, ?_⟩
  rw [h1.2, e1, e2]; norm_num

/-- Primer 2, korak 2: srednji piškot 169 − 25 = 144.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#piskoti-srednji
besedilo: »Srednji piškot: $169 - 25 = 144$, ker je kvadrat na hipotenuzi vsota obeh drugih.« -/
theorem piskoti_srednji (A B C : ℝ × ℝ) (h : PraviPri C A B) (hc : pl (kvadratNa A B) = 169)
    (ha : pl (kvadratNa B C) = 25) :
    pl (kvadratNa A B) = pl (kvadratNa B C) + pl (kvadratNa A C) ∧ pl (kvadratNa A C) = 169 - 25 ∧
      (169 : ℝ) - 25 = 144 := by
  refine ⟨(kvadrati_na_stranicah A B C h).1, ?_, by norm_num⟩
  rw [(piskoti A B C h hc ha).1]; norm_num

example := piskoti_srednji (12, 0) (0, 5) (0, 0) (by simp [PraviPri])
  (by rw [(pl_kvadratNa _ _).1]; norm_num) (by rw [(pl_kvadratNa _ _).1]; norm_num)

/-- Primer 2, korak 3: kateti sta 5 in 12.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#piskoti-kateti
besedilo: »Kateti: $a = 5\,\text{cm}$ (ker $5 \cdot 5 = 25$) in $b = 12\,\text{cm}$ (ker $12 \cdot 12 = 144$).« -/
theorem piskoti_kateti (A B C : ℝ × ℝ) (h : PraviPri C A B) (hc : pl (kvadratNa A B) = 169)
    (ha : pl (kvadratNa B C) = 25) :
    dolz B C = 5 ∧ (5 : ℝ) * 5 = 25 ∧ dolz A C = 12 ∧ (12 : ℝ) * 12 = 144 := by
  have := piskoti A B C h hc ha
  exact ⟨this.2.1, by norm_num, this.2.2.1, by norm_num⟩

example := piskoti_kateti (12, 0) (0, 5) (0, 0) (by simp [PraviPri])
  (by rw [(pl_kvadratNa _ _).1]; norm_num) (by rw [(pl_kvadratNa _ _).1]; norm_num)

/-- Primer 2, korak 4: ploščina peciva.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#pecivo
besedilo: »Pecivo: $p = \dfrac{5 \cdot 12}{2} = 30$.« -/
theorem pecivo (A B C : ℝ × ℝ) (h : PraviPri C A B) (hc : pl (kvadratNa A B) = 169)
    (ha : pl (kvadratNa B C) = 25) : pl (lik {A, B, C}) = 5 * 12 / 2 ∧ (5 : ℝ) * 12 / 2 = 30 := by
  refine ⟨?_, by norm_num⟩
  rw [(piskoti A B C h hc ha).2.2.2]; norm_num

example := pecivo (12, 0) (0, 5) (0, 0) (by simp [PraviPri])
  (by rw [(pl_kvadratNa _ _).1]; norm_num) (by rw [(pl_kvadratNa _ _).1]; norm_num)

/-! ## Primer 3: škatla -/

/-- Razdalja v prostoru.
pomozno -/
theorem razdalja3 (x₁ y₁ z₁ x₂ y₂ z₂ : ℝ) :
    dist (!₂[x₁, y₁, z₁] : E3) !₂[x₂, y₂, z₂] = √((x₂ - x₁) ^ 2 + (y₂ - y₁) ^ 2 + (z₂ - z₁) ^ 2) := by
  rw [EuclideanSpace.dist_eq, Fin.sum_univ_three]
  simp only [Real.dist_eq, sq_abs]
  congr 1
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

/-- Diagonala dna d in telesna diagonala D škatle a × b × c.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#dvakrat-pitagora
besedilo: »Dvakrat Pitagora: $d^2 = a^2 + b^2$, nato $D^2 = d^2 + c^2$« -/
theorem dvakrat_pitagora (a b c : ℝ) :
    dist (!₂[0, 0, 0] : E3) !₂[a, b, 0] ^ 2 = a ^ 2 + b ^ 2 ∧
      dist (!₂[0, 0, 0] : E3) !₂[a, b, c] ^ 2 = dist (!₂[0, 0, 0] : E3) !₂[a, b, 0] ^ 2 + c ^ 2 := by
  rw [razdalja3, razdalja3, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  constructor <;> ring

/-- Primer 3, korak 2: diagonala dna je 20.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#skatla-dno
besedilo: »Diagonala dna: $d^2 = 12^2 + 16^2 = 144 + 256 = 400$, torej $d = 20\,\text{cm}$.« -/
theorem skatla_dno :
    dist (!₂[0, 0, 0] : E3) !₂[12, 16, 0] ^ 2 = 12 ^ 2 + 16 ^ 2 ∧ (12 : ℝ) ^ 2 + 16 ^ 2 = 144 + 256 ∧
      (144 : ℝ) + 256 = 400 ∧ dist (!₂[0, 0, 0] : E3) !₂[12, 16, 0] = 20 := by
  refine ⟨(dvakrat_pitagora 12 16 0).1, by norm_num, by norm_num, ?_⟩
  rw [razdalja3]; exact koren _ _ (by norm_num) (by norm_num)

/-- Primer 3, korak 3: diagonala dna in navpični rob oklepata pravi kot, telesna diagonala je 29.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#skatla-telesna
besedilo: »Diagonala dna in navpični rob $21\,\text{cm}$ oklepata pravi kot, zato: $D^2 = 20^2 + 21^2 = 400 + 441 = 841$, torej $D = 29\,\text{cm}$.« -/
theorem skatla_telesna :
    ∠ (!₂[0, 0, 0] : E3) !₂[12, 16, 0] !₂[12, 16, 21] = π / 2 ∧
      dist (!₂[0, 0, 0] : E3) !₂[12, 16, 21] ^ 2 = 20 ^ 2 + 21 ^ 2 ∧ (20 : ℝ) ^ 2 + 21 ^ 2 = 400 + 441 ∧
      (400 : ℝ) + 441 = 841 ∧ dist (!₂[0, 0, 0] : E3) !₂[12, 16, 21] = 29 := by
  have h : dist (!₂[0, 0, 0] : E3) !₂[12, 16, 21] = 29 := by
    rw [razdalja3]; exact koren _ _ (by norm_num) (by norm_num)
  refine ⟨?_, by rw [h]; norm_num, by norm_num, by norm_num, h⟩
  rw [← dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two, h, skatla_dno.2.2.2, razdalja3,
    koren _ 21 (by norm_num) (by norm_num)]
  norm_num

/-- Primer 3, korak 4: telesna diagonala škatle meri 29, kar je manj od kuhalnice (30).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kuhalnica
besedilo: »Primerjamo: $29\,\text{cm} < 30\,\text{cm}$.« -/
theorem kuhalnica_primerjava : dist (!₂[0, 0, 0] : E3) !₂[12, 16, 21] = 29 ∧ (29 : ℝ) < 30 :=
  ⟨skatla_telesna.2.2.2.2, by norm_num⟩

/-- Primer 3, odgovor: vsaki točki škatle sta narazen največ 29 < 30, zato kuhalnica ne gre vanjo v nobeni legi; je za
30 − 29 = 1 predolga.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kuhalnica-odgovor
besedilo: »Odgovor: kuhalnica v škatlo ne gre, niti poševno; za $1\,\text{cm}$ je predolga.« -/
theorem kuhalnica (x₁ y₁ z₁ x₂ y₂ z₂ : ℝ) (hx₁ : x₁ ∈ Icc 0 12) (hx₂ : x₂ ∈ Icc 0 12) (hy₁ : y₁ ∈ Icc 0 16)
    (hy₂ : y₂ ∈ Icc 0 16) (hz₁ : z₁ ∈ Icc 0 21) (hz₂ : z₂ ∈ Icc 0 21) :
    dist (!₂[x₁, y₁, z₁] : E3) !₂[x₂, y₂, z₂] ≤ 29 ∧ (29 : ℝ) < 30 ∧
      dist (!₂[x₁, y₁, z₁] : E3) !₂[x₂, y₂, z₂] ≠ 30 ∧ (30 : ℝ) - 29 = 1 := by
  have h : dist (!₂[x₁, y₁, z₁] : E3) !₂[x₂, y₂, z₂] ≤ 29 := by
    rw [razdalja3, Real.sqrt_le_left (by norm_num)]
    have e1 : (x₂ - x₁) ^ 2 ≤ 12 ^ 2 := by
      apply sq_le_sq' <;> linarith [hx₁.1, hx₁.2, hx₂.1, hx₂.2]
    have e2 : (y₂ - y₁) ^ 2 ≤ 16 ^ 2 := by
      apply sq_le_sq' <;> linarith [hy₁.1, hy₁.2, hy₂.1, hy₂.2]
    have e3 : (z₂ - z₁) ^ 2 ≤ 21 ^ 2 := by
      apply sq_le_sq' <;> linarith [hz₁.1, hz₁.2, hz₂.1, hz₂.2]
    linarith
  exact ⟨h, by norm_num, by linarith, by norm_num⟩

example := kuhalnica 0 0 0 12 16 21 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4: zrcaljenje. Rob pulta je os x, A = (0, 3), B = (6, 5), B' = (6, −5), P = (t, 0). -/

/-- Korak 1 (splošno): za točko P = (t, 0) na robu in B = (u, v), B' = (u, −v) je PB = PB', zato sta poti enako dolgi.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#zrcaljenje-enako
besedilo: »Za vsako točko $P$ na robu je $PB = PB'$, zato je pot $A \to P \to B$ enako dolga kot $A \to P \to B'$.« -/
theorem zrcaljenje_enako (A : E2) (t u v : ℝ) :
    dist (!₂[t, 0] : E2) !₂[u, v] = dist (!₂[t, 0] : E2) !₂[u, -v] ∧
      dist A !₂[t, 0] + dist (!₂[t, 0] : E2) !₂[u, v] = dist A !₂[t, 0] + dist (!₂[t, 0] : E2) !₂[u, -v] := by
  have h : dist (!₂[t, 0] : E2) !₂[u, v] = dist (!₂[t, 0] : E2) !₂[u, -v] := by
    rw [razdalja, razdalja, sub_zero, sub_zero, abs_neg]
  exact ⟨h, by rw [h]⟩

/-- Korak 2: pot A → P → B' je vsaj |AB'|, enaka pa natanko tedaj, ko P leži na daljici AB' (ravna pot); razlika
navpično je 3 − (−5) = 3 + 5 = 8, vodoravno 6 − 0 = 6.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#zrcaljenje-ravna
besedilo: »Ta je najkrajša, ko je ravna. $B'$ je $5\,\text{m}$ na drugi strani roba, zato je navpična razlika $3 + 5 = 8$, vodoravna pa $6$.« -/
theorem zrcaljenje_ravna (P : E2) :
    dist (!₂[0, 3] : E2) !₂[6, -5] ≤ dist !₂[0, 3] P + dist P !₂[6, -5] ∧
      (dist !₂[0, 3] P + dist P !₂[6, -5] = dist (!₂[0, 3] : E2) !₂[6, -5] ↔ Wbtw ℝ !₂[0, 3] P !₂[6, -5]) ∧
      (3 : ℝ) - (-5) = 3 + 5 ∧ (3 : ℝ) + 5 = 8 ∧ (6 : ℝ) - 0 = 6 :=
  ⟨dist_triangle _ _ _, dist_add_dist_eq_iff, by norm_num, by norm_num, by norm_num⟩

/-- |AB'| = √(6² + (3 + 5)²) = 10.
pomozno -/
theorem AB' : dist (!₂[0, 3] : E2) !₂[6, -5] = √(6 ^ 2 + (3 + 5) ^ 2) ∧ √((6 : ℝ) ^ 2 + (3 + 5) ^ 2) = 10 := by
  refine ⟨?_, koren _ _ (by norm_num) (by norm_num)⟩
  rw [razdalja, sq_abs, sq_abs]
  congr 1; norm_num

/-- Najmanjša dolžina poti A → P → B po vseh točkah P = (t, 0) na robu je |AB'| = √(6² + (3 + 5)²); dosežena je pri
t = 9/4.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#zrcaljenje-najkrajsa
besedilo: »Zrcaljenje: $B$ prezrcalimo čez rob v $B'$; najkrajša pot je $|AB'| = \sqrt{6^2 + (3 + 5)^2}$« -/
theorem zrcaljenje_najkrajsa :
    IsLeast {l : ℝ | ∃ t : ℝ, l = dist (!₂[0, 3] : E2) !₂[t, 0] + dist (!₂[t, 0] : E2) !₂[6, 5]}
        (dist (!₂[0, 3] : E2) !₂[6, -5]) ∧
      dist (!₂[0, 3] : E2) !₂[6, -5] = √(6 ^ 2 + (3 + 5) ^ 2) := by
  refine ⟨⟨⟨9 / 4, ?_⟩, ?_⟩, AB'.1⟩
  · rw [AB'.1, AB'.2, razdalja, razdalja, koren _ (15 / 4) (by norm_num) (by norm_num),
      koren _ (25 / 4) (by norm_num) (by norm_num)]
    norm_num
  · rintro l ⟨t, rfl⟩
    rw [(zrcaljenje_enako !₂[0, 3] t 6 5).2]
    exact dist_triangle _ _ _

/-- Primer 4, odgovor: |AB'|² = 6² + 8² = 36 + 64 = 100, najkrajša pot je 10 m.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#zrcaljenje-odgovor
besedilo: »$|AB'|^2 = 6^2 + 8^2 = 36 + 64 = 100$, torej $10\,\text{m}$. Spet trojica $6$–$8$–$10$.« -/
theorem zrcaljenje_odgovor :
    dist (!₂[0, 3] : E2) !₂[6, -5] ^ 2 = 6 ^ 2 + 8 ^ 2 ∧ (6 : ℝ) ^ 2 + 8 ^ 2 = 36 + 64 ∧ (36 : ℝ) + 64 = 100 ∧
      IsLeast {l : ℝ | ∃ t : ℝ, l = dist (!₂[0, 3] : E2) !₂[t, 0] + dist (!₂[t, 0] : E2) !₂[6, 5]} 10 ∧
      Trojica 6 8 10 := by
  have h : dist (!₂[0, 3] : E2) !₂[6, -5] = 10 := AB'.1.trans AB'.2
  have h2 := zrcaljenje_najkrajsa.1
  rw [h] at h2
  refine ⟨by rw [h]; norm_num, by norm_num, by norm_num, h2, by simp [Trojica]⟩

/-! ## Pogoste napake -/

/-- Kateti 3 in 4: pot po katetah je 7, hipotenuza pa √(9 + 16) = 5.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#napaka-sestevanje
besedilo: »Tako izračunaš pot po robovih, ne ravne poti. Popravek: kvadriraj, seštej, šele nato koreni: $\sqrt{9 + 16} = 5$.« -/
theorem napaka_sestevanje (A B C : E2) (h : ∠ A C B = π / 2) (ha : dist B C = 3) (hb : dist A C = 4) :
    dist A C + dist B C = 7 ∧ dist A B = √(9 + 16) ∧ √((9 : ℝ) + 16) = 5 ∧ dist A B ≠ 7 := by
  have h5 : √((9 : ℝ) + 16) = 5 := koren _ _ (by norm_num) (by norm_num)
  have h1 : dist A B = 5 := by
    rw [pitagora, ha, hb] at h
    exact (koren_iff dist_nonneg (by norm_num) (by norm_num)).mp h
  rw [h1, h5, ha, hb]; norm_num

example := napaka_sestevanje (!₂[4, 0]) (!₂[0, 3]) (!₂[0, 0]) (pravi_na_oseh 4 3)
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-- Hipotenuza je najdaljša, kateta je krajša; b² = c² − a² (A ≠ C, B ≠ C).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#napaka-obratna
besedilo: »Hipotenuza je najdaljša, zato mora biti iskana kateta krajša. Popravek: $b^2 = c^2 - a^2$.« -/
theorem napaka_obratna (A B C : E2) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist B C < dist A B ∧ dist A C < dist A B ∧ dist A C ^ 2 = dist A B ^ 2 - dist B C ^ 2 := by
  have h1 := (pitagora A B C).mp h
  have ha := dist_pos.mpr hB
  have hb := dist_pos.mpr hA
  have hc : 0 ≤ dist A B := dist_nonneg
  refine ⟨?_, ?_, by linarith⟩ <;> nlinarith

example := napaka_obratna (!₂[24, 0]) (!₂[0, 7]) (!₂[0, 0]) (pravi_na_oseh 24 7)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 0; norm_num at this)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 1; norm_num at this)

/-- Iz d² = 100 (d ≥ 0) sledi d = 10, ne d = 100.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#napaka-koren
besedilo: »**Pozabljen koren ali prezgoden koren.** Iz $d^2 = 100$ zapišeš $d = 100$« -/
theorem napaka_koren (d : ℝ) (hd : 0 ≤ d) : (d ^ 2 = 100 ↔ d = 10) ∧ (100 : ℝ) ^ 2 ≠ 100 :=
  ⟨koren_iff hd (by norm_num) (by norm_num), by norm_num⟩

example := napaka_koren 10 (by norm_num)

/-- Enakokraki trikotnik (krak k, osnovnica 2m): višina na osnovnico gre skozi razpolovišče M, stoji pravokotno in je
|AM|² = k² − m².
pomozno -/
theorem visina (A B C : E2) (k m : ℝ) (hb : dist A B = k) (hc : dist A C = k) (ho : dist B C = 2 * m) :
    ∠ A (midpoint ℝ B C) B = π / 2 ∧ dist B (midpoint ℝ B C) = m ∧ dist A (midpoint ℝ B C) ^ 2 = k ^ 2 - m ^ 2 := by
  have h1 := dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq A B C
  have h2 : dist B (midpoint ℝ B C) = m := by
    rw [dist_left_midpoint, ho, Real.norm_eq_abs, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
  rw [hb, hc, ho] at h1
  have h3 : dist A (midpoint ℝ B C) ^ 2 = k ^ 2 - m ^ 2 := by nlinarith
  refine ⟨?_, h2, h3⟩
  rw [pitagora, hb, h2, h3]; ring

/-- Višina enakokrakega trikotnika s krakom 13 in osnovnico 10 je √(13² − 5²) = 12, ne 13.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#napaka-krak
besedilo: »Krak je hipotenuza skritega trikotnika; višina je kateta: $\sqrt{13^2 - 5^2} = 12$.« -/
theorem napaka_krak (A B C : E2) (hb : dist A B = 13) (hc : dist A C = 13) (ho : dist B C = 10) :
    ∠ A (midpoint ℝ B C) B = π / 2 ∧ dist B (midpoint ℝ B C) = 5 ∧
      dist A (midpoint ℝ B C) = √(13 ^ 2 - 5 ^ 2) ∧ √((13 : ℝ) ^ 2 - 5 ^ 2) = 12 := by
  obtain ⟨h1, h2, h3⟩ := visina A B C 13 5 hb hc (by rw [ho]; norm_num)
  refine ⟨h1, h2, ?_, koren _ _ (by norm_num) (by norm_num)⟩
  rw [← h3, Real.sqrt_sq dist_nonneg]

example := napaka_krak (!₂[5, 12]) (!₂[0, 0]) (!₂[10, 0])
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-! ## Povzetek -/

/-- V pravokotnem trikotniku (pravi kot pri C, A ≠ C, B ≠ C) je c² = a² + b²; c = |AB| leži nasproti pravega kota in je
najdaljša stranica.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#povzetek-izrek
besedilo: »V pravokotnem trikotniku je $c^2 = a^2 + b^2$; $c$ je hipotenuza, nasproti pravega kota.« -/
theorem povzetek_izrek (A B C : E2) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 ∧ dist B C < dist A B ∧ dist A C < dist A B :=
  ⟨(pitagora A B C).mp h, (napaka_obratna A B C h hA hB).1, (napaka_obratna A B C h hA hB).2.1⟩

example := povzetek_izrek (!₂[4, 0]) (!₂[0, 3]) (!₂[0, 0]) (pravi_na_oseh 4 3)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 0; norm_num at this)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 1; norm_num at this)

/-- Povzetek: kvadrat na hipotenuzi ima ploščino vsote kvadratov na katetah.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#povzetek-kvadrati
besedilo: »Kvadrat na hipotenuzi ima ploščino enako vsoti ploščin kvadratov na katetah« -/
theorem povzetek_kvadrati (A B C : ℝ × ℝ) (h : PraviPri C A B) :
    pl (kvadratNa A B) = pl (kvadratNa B C) + pl (kvadratNa A C) := (kvadrati_na_stranicah A B C h).1

example := povzetek_kvadrati (4, 0) (0, 3) (0, 0) (by simp [PraviPri])

/-- Povzetek: razdalja v mreži in pot po črtah (Δx, Δy ≥ 0): pot je daljša, razen ko je Δx = 0 ali Δy = 0.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#povzetek-mreza
besedilo: »Razdalja v mreži: $d = \sqrt{\Delta x^2 + \Delta y^2}$; pot po črtah $\Delta x + \Delta y$ je daljša (razen na isti mrežni črti).« -/
theorem povzetek_mreza (x y Δx Δy : ℝ) (hx : 0 ≤ Δx) (hy : 0 ≤ Δy) :
    dist (!₂[x, y] : E2) !₂[x + Δx, y + Δy] = √(Δx ^ 2 + Δy ^ 2) ∧
      (√(Δx ^ 2 + Δy ^ 2) < Δx + Δy ↔ ¬ (Δx = 0 ∨ Δy = 0)) := by
  have h := pot_po_crtah Δx Δy hx hy
  refine ⟨?_, by rw [← h.2, h.1.lt_iff_ne]⟩
  rw [razdalja, add_sub_cancel_left, add_sub_cancel_left, sq_abs, sq_abs]

example := povzetek_mreza 0 0 6 8 (by norm_num) (by norm_num)

/-- Povzetek: kateta iz hipotenuze in druge katete.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#povzetek-obratna
besedilo: »Obratna naloga: $b^2 = c^2 - a^2$.« -/
theorem povzetek_obratna (A B C : E2) (h : ∠ A C B = π / 2) :
    dist A C ^ 2 = dist A B ^ 2 - dist B C ^ 2 ∧ dist A C = √(dist A B ^ 2 - dist B C ^ 2) := by
  have h1 : dist A C ^ 2 = dist A B ^ 2 - dist B C ^ 2 := by linarith [(pitagora A B C).mp h]
  exact ⟨h1, by rw [← h1, Real.sqrt_sq dist_nonneg]⟩

example := povzetek_obratna (!₂[4, 0]) (!₂[0, 3]) (!₂[0, 0]) (pravi_na_oseh 4 3)

/-! ## Drugače: Korak za korakom (kraka 17, osnovnica 16) -/

/-- Korak 1: višina na osnovnico razpolovi osnovnico: nožišče D višine je na osnovnici in |BD| = |DC| = 16 : 2 = 8.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#koraki-1
besedilo: »Nariši višino na osnovnico. Razpolovi jo: $16 : 2 = 8$.« -/
theorem koraki_1 (A B C D : E2) (hb : dist A B = 17) (hc : dist A C = 17) (ho : dist B C = 16)
    (hD : Wbtw ℝ B D C) (h1 : ∠ A D B = π / 2) (h2 : ∠ A D C = π / 2) :
    dist B D = 16 / 2 ∧ dist C D = 16 / 2 ∧ (16 : ℝ) / 2 = 8 := by
  rw [pitagora, hb] at h1
  rw [pitagora, hc] at h2
  have h3 := dist_add_dist_eq_iff.mpr hD
  rw [ho, dist_comm D C] at h3
  have e : dist B D = dist C D := by
    have hb0 : 0 ≤ dist B D := dist_nonneg
    have hc0 : 0 ≤ dist C D := dist_nonneg
    exact (pow_left_inj₀ hb0 hc0 two_ne_zero).mp (by linarith)
  refine ⟨by linarith, by linarith, by norm_num⟩

example := koraki_1 (!₂[0, 15]) (!₂[-8, 0]) (!₂[8, 0]) (!₂[0, 0])
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by
    rw [← dist_add_dist_eq_iff, razdalja, razdalja, razdalja, koren _ 8 (by norm_num) (by norm_num),
      koren _ 8 (by norm_num) (by norm_num), koren _ 16 (by norm_num) (by norm_num)]
    norm_num)
  (by rw [EuclideanGeometry.angle_comm]; exact pravi_na_oseh (-8) 15)
  (by rw [EuclideanGeometry.angle_comm]; exact pravi_na_oseh 8 15)

/-- Korak 3.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#koraki-3
besedilo: »Kvadriraj: $17^2 = 289$, $8^2 = 64$.« -/
theorem koraki_3 : (17 : ℝ) ^ 2 = 289 ∧ (8 : ℝ) ^ 2 = 64 := by norm_num

/-- Korak 4: kvadrat višine h (kateta) je 289 − 64 = 225.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#koraki-4
besedilo: »Odštej, ker iščeš kateto: $289 - 64 = 225$.« -/
theorem koraki_4 (h : ℝ) : (17 ^ 2 = h ^ 2 + 8 ^ 2 ↔ h ^ 2 = 289 - 64) ∧ (289 : ℝ) - 64 = 225 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro e <;> linarith

/-- Korak 5: višina enakokrakega trikotnika s krakoma 17 in osnovnico 16 je 15.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#koraki-5
besedilo: »Koreni: $15 \cdot 15 = 225$, višina je $15\,\text{cm}$ (trojica $8$–$15$–$17$).« -/
theorem koraki_5 (A B C : E2) (hb : dist A B = 17) (hc : dist A C = 17) (ho : dist B C = 16) :
    (15 : ℝ) * 15 = 225 ∧ ∠ A (midpoint ℝ B C) B = π / 2 ∧ dist A (midpoint ℝ B C) = 15 ∧ Trojica 8 15 17 := by
  obtain ⟨h1, -, h3⟩ := visina A B C 17 8 hb hc (by rw [ho]; norm_num)
  refine ⟨by norm_num, h1, ?_, by simp [Trojica]⟩
  exact (koren_iff dist_nonneg (by norm_num) (by norm_num)).mp h3

example := koraki_5 (!₂[0, 15]) (!₂[-8, 0]) (!₂[8, 0])
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-- Korak 6: trikotnik z oglišči (0, 0), (16, 0), (8, 15) ima kraka 17 in ploščino 16 · 15 / 2 = 120.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#koraki-6
besedilo: »Ploščina: $\dfrac{16 \cdot 15}{2} = 120$, torej $120\,\text{cm}^2$.« -/
theorem koraki_6 (A B C : ℝ × ℝ) (hb : dolz A B = 17) (hc : dolz A C = 17) (ho : dolz B C = 16) :
    pl (lik {A, B, C}) = 16 * 15 / 2 ∧ (16 : ℝ) * 15 / 2 = 120 := by
  refine ⟨?_, by norm_num⟩
  rw [pl_enakokrak A B C 17 8 15 (by norm_num) (by norm_num) (by norm_num) hb hc (by rw [ho]; norm_num)]
  norm_num

example := koraki_6 (8, 15) (0, 0) (16, 0) (koren _ _ (by norm_num) (by norm_num)) (koren _ _ (by norm_num) (by norm_num))
  (koren _ _ (by norm_num) (by norm_num))

/-! ## Drugače: Kot zgodba -/

/-- Kvadrata na katetah 3 in 4 merita 9 in 16, na hipotenuzi 25; polovica pekača 30 × 40 je trikotnik 3–4–5, povečan
desetkrat (stranice 30, 40, 50).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#zgodba
besedilo: »Prešteje: $9$ in $16$, na hipotenuzi pa z dopolnjevanjem $25$. »Aha,« pravi, »$9 + 16 = 25$, polovica pekača $30 \times 40$ pa je le desetkrat večji trikotnik $3$–$4$–$5$.« -/
theorem zgodba :
    pl (kvadratNa (0, 0) (3, 0)) = 9 ∧ pl (kvadratNa (0, 0) (0, 4)) = 16 ∧ pl (kvadratNa (3, 0) (0, 4)) = 25 ∧
      (9 : ℝ) + 16 = 25 ∧
      pl (lik {(0, 0), (30, 0), (0, 40)}) = 30 * 40 / 2 ∧
      dolz (0, 0) (30, 0) = 10 * 3 ∧ dolz (0, 0) (0, 40) = 10 * 4 ∧ dolz (30, 0) (0, 40) = 10 * 5 ∧
      dolz (0, 0) (3, 0) = 3 ∧ dolz (0, 0) (0, 4) = 4 ∧ dolz (3, 0) (0, 4) = 5 := by
  rw [(pl_kvadratNa _ _).1, (pl_kvadratNa _ _).1, (pl_kvadratNa _ _).1]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [pl_trik]; norm_num, ?_, ?_, ?_,
    ?_, ?_, ?_⟩ <;>
    exact koren _ _ (by norm_num) (by norm_num)

/-! ## Preveri se (povratne informacije in razlage) -/

/-- 2 + 3 = 5, a 2² + 3² ≠ 5²; točke s temi razdaljami ležijo na isti premici (ploščat »trikotnik«).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-1-ploscat
besedilo: »Velja $2 + 3 = 5$, a izrek govori o kvadratih. Tak »trikotnik« je celo ploščat.« -/
theorem kviz1_ploscat (A B C : E2) (ha : dist B C = 2) (hb : dist A C = 3) (hc : dist A B = 5) :
    (2 : ℝ) + 3 = 5 ∧ (2 : ℝ) ^ 2 + 3 ^ 2 ≠ 5 ^ 2 ∧ Wbtw ℝ A C B := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [← dist_add_dist_eq_iff, dist_comm C B, ha, hb, hc]; norm_num

example := kviz1_ploscat (!₂[0, 0]) (!₂[5, 0]) (!₂[3, 0])
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-- 7, 8, 9 niso trojica, čeprav so zaporedna kot 3, 4, 5.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-1-zaporedna
besedilo: »Zaporedna števila kot $3$, $4$, $5$ niso dovolj: $49 + 64 = 113 \ne 81$.« -/
theorem kviz1_zaporedna : Trojica 3 4 5 ∧ 7 ^ 2 + 8 ^ 2 = 49 + 64 ∧ 49 + 64 = 113 ∧ 113 ≠ 81 ∧ 9 ^ 2 = 81 ∧
    ¬ Trojica 7 8 9 := by simp [Trojica]

/-- 5 + 12 = 17, a 5–12–17 ni trojica; prava je 5–12–13.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-1-vsota
besedilo: »$5 + 12 = 17$, kar spet sešteje stranice; prava trojica je $5$–$12$–$13$.« -/
theorem kviz1_vsota (c : ℕ) : 5 + 12 = 17 ∧ ¬ Trojica 5 12 17 ∧ (Trojica 5 12 c ↔ c = 13) := by
  refine ⟨by norm_num, by simp [Trojica], ?_⟩
  unfold Trojica
  constructor
  · intro h
    exact (Nat.pow_left_injective (n := 2) (by norm_num) (by simpa using h.symm : c ^ 2 = 13 ^ 2))
  · rintro rfl; norm_num

/-- 6, 8, 10 je pravilni odgovor.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-1
besedilo: »$36 + 64 = 100 = 10^2$; to je trojica $3$–$4$–$5$, pomnožena z $2$.« -/
theorem kviz1 : 6 ^ 2 + 8 ^ 2 = 36 + 64 ∧ 36 + 64 = 100 ∧ 100 = 10 ^ 2 ∧ Trojica 6 8 10 ∧ Trojica 3 4 5 ∧
    6 = 2 * 3 ∧ 8 = 2 * 4 ∧ 10 = 2 * 5 := by simp [Trojica]

/-- Diagonala kvadrata s stranico 10: d² = 100 + 100 = 200, d ni 200.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-2-koren
besedilo: »To je $d^2 = 100 + 100$, pozabil si koreniti.« -/
theorem kviz2_koren : dist (!₂[0, 0] : E2) !₂[10, 10] ^ 2 = 100 + 100 ∧ (100 : ℝ) + 100 = 200 ∧
    dist (!₂[0, 0] : E2) !₂[10, 10] = √200 ∧ √(200 : ℝ) ≠ 200 := by
  have h : dist (!₂[0, 0] : E2) !₂[10, 10] = √200 := by
    rw [razdalja]; congr 1; norm_num
  refine ⟨by rw [h, Real.sq_sqrt (by norm_num)]; norm_num, by norm_num, h, ?_⟩
  rw [Ne, Real.sqrt_eq_iff_eq_sq (by norm_num) (by norm_num)]; norm_num

/-- Približek: 14² = 196 < 200 in |d − 14,1| < 0,05.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-2
besedilo: »$d^2 = 200$; ker je $14^2 = 196$, je $d \approx 14{,}1\,\text{cm}$.« -/
theorem kviz2 : dist (!₂[0, 0] : E2) !₂[10, 10] ^ 2 = 200 ∧ (14 : ℝ) ^ 2 = 196 ∧
    14 < dist (!₂[0, 0] : E2) !₂[10, 10] ∧ |dist (!₂[0, 0] : E2) !₂[10, 10] - 14.1| < 0.05 := by
  rw [kviz2_koren.2.2.1, abs_lt]
  have h1 : (14.05 : ℝ) < √200 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √200 < (14.15 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  exact ⟨Real.sq_sqrt (by norm_num), by norm_num, by linarith, by linarith, by linarith⟩

/-- Od (0, 0) do (3, 4) je pot po črtah za 2 daljša, od (0, 0) do (1, 1) pa ne: pot je 2, ravna razdalja √2 ≈ 1,4.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-3-slucajno
besedilo: »To velja le slučajno tu. Od $(0, 0)$ do $(1, 1)$ je pot $2$, ravna razdalja pa $\sqrt{2} \approx 1{,}4$.« -/
theorem kviz3_slucajno : (3 + 4 : ℝ) - dist (!₂[0, 0] : E2) !₂[3, 4] = 2 ∧ (1 : ℝ) + 1 = 2 ∧
    dist (!₂[0, 0] : E2) !₂[1, 1] = √2 ∧ |√2 - 1.4| < 0.05 ∧ 2 - √2 ≠ (2 : ℝ) := by
  have h1 : (1.4 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √2 < (1.45 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨?_, by norm_num, by rw [razdalja]; congr 1; norm_num, ?_, by linarith⟩
  · rw [razdalja, koren _ 5 (by norm_num) (by norm_num)]; norm_num
  · rw [abs_lt]; constructor <;> linarith

/-- Hipotenuza je krajša od vsote katet (A ≠ C, B ≠ C).
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-3
besedilo: »Pot po črtah je vsota katet, ravna črta je hipotenuza. Hipotenuza je vedno krajša od vsote katet.« -/
theorem kviz3 (A B C : E2) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist A B < dist A C + dist B C := by
  have h1 := (pitagora A B C).mp h
  have ha := dist_pos.mpr hB
  have hb := dist_pos.mpr hA
  have hc : 0 ≤ dist A B := dist_nonneg
  nlinarith

example := kviz3 (!₂[3, 0]) (!₂[0, 4]) (!₂[0, 0]) (pravi_na_oseh 3 4)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 0; norm_num at this)
  (by intro h; have := congrFun (congrArg WithLp.ofLp h) 1; norm_num at this)

/-- 25 − 7 = 18 ne ustreza izreku: 7² + 18² ≠ 25².
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-4-odstevanje
besedilo: »Odšteti moraš kvadrate, ne stranic: $25 - 7 = 18$ ne upošteva izreka.« -/
theorem kviz4_odstevanje : (25 : ℝ) - 7 = 18 ∧ (7 : ℝ) ^ 2 + 18 ^ 2 ≠ 25 ^ 2 := by norm_num

/-- Hipotenuza 25, kateta 7: druga kateta je 24.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-4
besedilo: »$b^2 = 625 - 49 = 576$, $b = 24\,\text{cm}$ (trojica $7$–$24$–$25$).« -/
theorem kviz4 (A B C : E2) (h : ∠ A C B = π / 2) (hc : dist A B = 25) (ha : dist B C = 7) :
    dist A C ^ 2 = 625 - 49 ∧ (625 : ℝ) - 49 = 576 ∧ dist A C = 24 ∧ Trojica 7 24 25 := by
  have h1 := (povzetek_obratna A B C h).1
  rw [hc, ha] at h1
  refine ⟨by rw [h1]; norm_num, by norm_num, ?_, by simp [Trojica]⟩
  exact (koren_iff dist_nonneg (by norm_num) (by norm_num)).mp h1

example := kviz4 (!₂[24, 0]) (!₂[0, 7]) (!₂[0, 0]) (pravi_na_oseh 24 7)
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))
  (by rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num))

/-- Enakokrak trikotnik s krakoma 13 in osnovnico 10 (oglišča (0, 0), (10, 0), (5, 12)): višina 12, ploščina 60.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#kviz-5
besedilo: »Polovica osnovnice $5$, višina $\sqrt{169 - 25} = 12$, ploščina $\dfrac{10 \cdot 12}{2} = 60\,\text{cm}^2$.« -/
theorem kviz5 (A B C : ℝ × ℝ) (hb : dolz A B = 13) (hc : dolz A C = 13) (ho : dolz B C = 10) :
    (10 : ℝ) / 2 = 5 ∧ (13 : ℝ) ^ 2 = 169 ∧ (5 : ℝ) ^ 2 = 25 ∧ √((169 : ℝ) - 25) = 12 ∧
      pl (lik {A, B, C}) = 10 * √(169 - 25) / 2 ∧ pl (lik {A, B, C}) = 10 * 12 / 2 ∧ (10 : ℝ) * 12 / 2 = 60 := by
  have h : √((169 : ℝ) - 25) = 12 := koren _ _ (by norm_num) (by norm_num)
  have p : pl (lik {A, B, C}) = 10 * 12 / 2 := by
    rw [pl_enakokrak A B C 13 5 12 (by norm_num) (by norm_num) (by norm_num) hb hc (by rw [ho]; norm_num)]
    norm_num
  exact ⟨by norm_num, by norm_num, by norm_num, h, by rw [h, p], p, by norm_num⟩

example := kviz5 (5, 12) (0, 0) (10, 0) (koren _ _ (by norm_num) (by norm_num)) (koren _ _ (by norm_num) (by norm_num))
  (koren _ _ (by norm_num) (by norm_num))

/-! ## Uvod -/

/-- Pekač 30 × 40 ima diagonalo 50, ne 30 + 40 = 70.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#pekac
besedilo: »Pri velikem pekaču $30\,\text{cm} \times 40\,\text{cm}$ dobiš diagonalo natanko $50\,\text{cm}$, ne $70\,\text{cm}$.« -/
theorem pekac : dist (!₂[0, 0] : E2) !₂[30, 40] = 50 ∧ (30 : ℝ) + 40 = 70 ∧ (50 : ℝ) ≠ 70 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [razdalja]; exact koren _ _ (by norm_num) (by norm_num)

/-- Diagonala pravokotnika s stranicama a, b > 0 je krajša od a + b in daljša od a in od b.
trditev: MAT-TEK-OS/pitagorov-izrek-v-tekmovalnih-nalogah#diagonala-meje
besedilo: »Diagonala je torej krajša od vsote stranic, a daljša od vsake posebej.« -/
theorem diagonala_meje (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    dist (!₂[0, 0] : E2) !₂[a, b] < a + b ∧ a < dist (!₂[0, 0] : E2) !₂[a, b] ∧
      b < dist (!₂[0, 0] : E2) !₂[a, b] := by
  rw [razdalja, sq_abs, sq_abs, sub_zero, sub_zero]
  refine ⟨?_, Real.lt_sqrt_of_sq_lt (by nlinarith), Real.lt_sqrt_of_sq_lt (by nlinarith)⟩
  rw [Real.sqrt_lt' (by positivity)]; nlinarith [mul_pos ha hb]

example := diagonala_meje 30 40 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_TEK_OS.PitagorovIzrekVTekmovalnihNalogah
