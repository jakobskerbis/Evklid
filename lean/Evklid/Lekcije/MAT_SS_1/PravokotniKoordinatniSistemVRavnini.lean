/-
vir: content/lessons/MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini.md
sha256: 3c3e48e5e5b724a236c07d51a3aea45763f5dba62f5b859539ce78c72fd3f44d
Model: točka je par (x, y) ∈ ℝ × ℝ; razdalja `d` je √((x_B − x_A)² + (y_B − y_A)²), dokazano je, da je to evklidska razdalja v `EuclideanSpace ℝ (Fin 2)` in
hipotenuza trikotnika s pravim kotom pri (x_B, y_A). Razpolovišče je Mathlibov `midpoint`. Ploščina lika `pl (lik {A, B, C})` je ploščinska (Lebesgueova) mera
konveksne ogrinjače oglišč; dokazano je, da je enaka obrazcu `ploscina` = ½|u₁v₂ − u₂v₁|. Kolinearnost je `Collinear` (pri `kolinearne`: C = A + t(B − A), A ≠ B).
Množice točk so množice v ℝ × ℝ, celoštevilske točke Finset v ℤ × ℤ. Smer obhoda: dokazano je, da zamenjava B in C zamenja predznak izraza u₁v₂ − u₂v₁. Približki
(√116, √29, √98) so |točna − približek| < pol enote zadnjega mesta. Enote (m, dm, L) so izpuščene; decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: risbe, simulacija in dogovor risanja (osenčeno, polna/črtkana črta, prazen krožec; dokazano je, katere točke so v množici); merjenje z ravnilom in
tesarsko pravilo 3-4-5 kot praksa (dokazano je 3² + 4² = 5²); poimenovanja (izhodišče, abscisa, ordinata, pas); »pozitiven izraz pomeni obhod v nasprotni smeri
urinega kazalca«; »senca daljice« kot opis; navodila in postopki, besedila nalog, vprašanja, ponujeni odgovori in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.PravokotniKoordinatniSistemVRavnini

open MeasureTheory

/-! ## Definicije -/

/-- Razdalja med A(x_A, y_A) in B(x_B, y_B): √((x_B − x_A)² + (y_B − y_A)²). -/
noncomputable def d (xA yA xB yB : ℝ) : ℝ := √((xB - xA) ^ 2 + (yB - yA) ^ 2)

/-- Ploščina trikotnika ABC: ½|u₁v₂ − u₂v₁|, u = premik od A do B, v = premik od A do C. -/
noncomputable def ploscina (xA yA xB yB xC yC : ℝ) : ℝ :=
  1 / 2 * |(xB - xA) * (yC - yA) - (yB - yA) * (xC - xA)|

/-- Kvadranti (osi ne spadajo v noben kvadrant). -/
def kvadrant (n : ℕ) (x y : ℝ) : Prop :=
  (n = 1 ∧ 0 < x ∧ 0 < y) ∨ (n = 2 ∧ x < 0 ∧ 0 < y) ∨ (n = 3 ∧ x < 0 ∧ y < 0) ∨ (n = 4 ∧ 0 < x ∧ y < 0)

/-- Pomožno: √(a²) = a za a ≥ 0.
pomozno – orodje: √(a²) = a za a ≥ 0 -/
theorem koren_kvadrata (a : ℝ) (ha : 0 ≤ a) : √(a ^ 2) = a := Real.sqrt_sq ha

/-- Predpostavka `koren_kvadrata` se da izpolniti (a = 5). -/
example : (0:ℝ) ≤ 5 := by norm_num

/-! ## Orodja: ploščina kot mera, razpolovišče -/

section
open Set
open scoped Pointwise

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
    intro p; simp only [L, Matrix.toLin_finTwoProd_apply]; ext <;> simp <;> ring
  have hd : LinearMap.det L = u.1 * v.2 - v.1 * u.2 := by
    simp only [L, LinearMap.det_toLin, Matrix.det_fin_two_of]
  have h1 : (fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S = A +ᵥ (L '' S) := by
    rw [show A +ᵥ (L '' S) = (fun x => A + x) '' (L '' S) from rfl, image_image]; simp only [hL]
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
  · rintro ⟨x, y⟩ ⟨h1, h2, h3⟩; simp only at h1 h2 h3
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
      · rw [indicator_of_mem hx]; have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = Icc 0 (1 - x) := by
          ext y; simp only [mem_preimage, mem_ofPred_eq, mem_Icc]; constructor
          · rintro ⟨-, h2, h3⟩; exact ⟨h2, by linarith⟩
          · rintro ⟨h2, h3⟩; exact ⟨hx.1, h2, by linarith⟩
        rw [this, Real.volume_Icc, sub_zero]
      · rw [indicator_of_notMem hx]; have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ∅ := by
          ext y; simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]; rintro ⟨h1, h2, h3⟩; exact hx ⟨h1, by linarith⟩
        rw [this, measure_empty]
    simp_rw [e]
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
    · congr 1; rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
      rw [intervalIntegral.integral_sub (f := fun _ : ℝ => (1 : ℝ)) (g := fun x : ℝ => x) intervalIntegrable_const
        (continuous_id.intervalIntegrable 0 1)]
      norm_num
    · exact (by fun_prop : Continuous fun x : ℝ => 1 - x).integrableOn_Icc
    · filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
      simp only [Pi.zero_apply]; linarith [hx.2]
  rw [pl, lik_T0, h, ENNReal.toReal_ofReal (by norm_num)]

/-- Ploščina trikotnika z danimi oglišči.
pomozno -/
theorem pl_trik (A B C : ℝ × ℝ) : pl (lik {A, B, C}) = |(B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)| / 2 := by
  have h : ({A, B, C} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (C - A))) '' {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} := by
    simp [image_insert_eq]
  rw [h, pl_slika, pl_T0]; simp only [Prod.fst_sub, Prod.snd_sub]; ring

/-- Ploščina paralelograma ABCD (A + C = B + D) z danimi oglišči.
pomozno -/
theorem pl_par (A B C D : ℝ × ℝ) (h : A + C = B + D) : pl (lik {A, B, C, D}) = |(B.1 - A.1) * (D.2 - A.2) - (D.1 - A.1) * (B.2 - A.2)| := by
  have hC : C = B + D - A := by rw [← h]; abel
  have h1 : ({A, B, C, D} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (D - A))) '' ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1}) := by
    rw [hC]; ext q
    simp only [insert_prod, singleton_prod, image_union, image_insert_eq, image_singleton, mem_union, mem_insert_iff,
      mem_singleton_iff, zero_smul, one_smul, zero_add, add_zero]
    have e1 : A + (B - A) = B := by abel
    have e2 : A + (D - A) = D := by abel
    have e3 : A + (B - A + (D - A)) = B + D - A := by abel
    rw [e1, e2, e3]
    tauto
  have h2 : pl (lik ({(0 : ℝ), 1} ×ˢ {(0 : ℝ), 1})) = 1 := by
    rw [pl, lik, convexHull_prod, convexHull_pair, segment_eq_Icc zero_le_one, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc]
    norm_num
  rw [h1, pl_slika, h2]; simp only [Prod.fst_sub, Prod.snd_sub, mul_one]

end

/-- Pomožno: ploščina trikotnika (mera konveksne ogrinjače oglišč) je ½|u₁v₂ − u₂v₁|.
pomozno – orodje (poveže obrazec s ploščinsko mero) -/
theorem pl_ploscina (xA yA xB yB xC yC : ℝ) : pl (lik {(xA, yA), (xB, yB), (xC, yC)}) = ploscina xA yA xB yB xC yC := by
  rw [pl_trik, ploscina]; simp only; rw [mul_comm (xC - xA)]; ring

/-- Pomožno: ploščina pravokotnika [a, b] × [c, e].
pomozno – orodje (mera pravokotnika) -/
theorem pl_pravokotnik (a b c e : ℝ) (h1 : a ≤ b) (h2 : c ≤ e) : pl (Set.Icc a b ×ˢ Set.Icc c e) = (b - a) * (e - c) := by
  rw [pl, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by linarith), ENNReal.toReal_ofReal (by linarith)]

/-- Pomožno: razpolovišče daljice (Mathlibov `midpoint`) ima za koordinati povprečji.
pomozno – orodje (razpolovišče s koordinatama) -/
theorem sredina (xA yA xB yB : ℝ) : midpoint ℝ (xA, yA) (xB, yB) = ((xA + xB) / 2, (yA + yB) / 2) := by
  rw [midpoint_eq_smul_add]; ext <;> simp <;> ring

/-- Pomožno: razpolovišče je S natanko tedaj, ko je B = 2S − A.
pomozno – orodje (krajišče iz razpolovišča) -/
theorem sredina_iff (xA yA xB yB xS yS : ℝ) : midpoint ℝ (xA, yA) (xB, yB) = (xS, yS) ↔ xB = 2 * xS - xA ∧ yB = 2 * yS - yA := by
  rw [sredina, Prod.mk.injEq]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Pomožno: pri n ≥ 0 je d(A, B) = n natanko tedaj, ko je (x_B − x_A)² + (y_B − y_A)² = n².
pomozno – orodje (razdalja brez korena) -/
theorem d_iff (xA yA xB yB n : ℝ) (hn : 0 ≤ n) : d xA yA xB yB = n ↔ (xB - xA) ^ 2 + (yB - yA) ^ 2 = n ^ 2 := by
  rw [d, Real.sqrt_eq_iff_mul_self_eq (by positivity) hn, ← sq]

/-! ## Uvod in razdalja -/

/-- Razlaga, Ustno 1, Bolj natančno: obrazec za razdaljo je evklidska razdalja v ravnini (Pitagorov izrek,
zapisan s koordinatami).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razdalja-pitagora
besedilo: »Formula za razdaljo je Pitagorov izrek, zapisan s koordinatami.« -/
theorem razdalja_evklidska (xA yA xB yB : ℝ) :
    dist (!₂[xA, yA]) (!₂[xB, yB]) = d xA yA xB yB := by
  rw [EuclideanSpace.dist_eq, d]
  congr 1
  simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]
  ring

/-- Zakaj se tega učimo in Razlaga: A(1, 1), B(5, 4): kateti 4 in 3, d² = 4² + 3² = 25, d = 5 (3-4-5).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#uvod
besedilo: »Kateti merita $|x_B - x_A| = 4$ in $|y_B - y_A| = 3$. Iskana razdalja $d$ je hipotenuza. Po Pitagorovem izreku je $d^2 = 4^2 + 3^2 = 25$, torej $d = 5$.« -/
theorem uvod : (5:ℝ) - 1 = 4 ∧ (4:ℝ) - 1 = 3 ∧ (4:ℝ) ^ 2 + 3 ^ 2 = 25 ∧ d 1 1 5 4 = 5 ∧
    (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num⟩
  rw [d, show ((5:ℝ) - 1) ^ 2 + (4 - 1) ^ 2 = 5 ^ 2 by norm_num, koren_kvadrata 5 (by norm_num)]

/-- Razlaga: predznaki v kvadrantih; vsaka točka zunaj osi je v natanko enem kvadrantu; zasuk za 90° v nasprotni smeri urinega kazalca (x, y) ↦ (−y, x) prestavi kvadrant I v II, II v III, III v IV in IV v I.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#kvadranti
besedilo: »Osi razdelita ravnino na štiri **kvadrante**, oštevilčene v nasprotni smeri urinega kazalca: v I. sta obe koordinati pozitivni, v II. je $x < 0$ in $y > 0$, v III. sta obe negativni, v IV. je $x > 0$ in $y < 0$.« -/
theorem kvadranti (x y : ℝ) : ((kvadrant 1 x y ↔ 0 < x ∧ 0 < y) ∧ (kvadrant 2 x y ↔ x < 0 ∧ 0 < y) ∧
    (kvadrant 3 x y ↔ x < 0 ∧ y < 0) ∧ (kvadrant 4 x y ↔ 0 < x ∧ y < 0)) ∧
    (x ≠ 0 → y ≠ 0 → ∃! n, kvadrant n x y) ∧ ∀ n, kvadrant n x y → kvadrant (n % 4 + 1) (-y) x := by
  refine ⟨by simp [kvadrant], fun hx hy => ?_, fun n h => ?_⟩
  · rcases lt_or_gt_of_ne hx with h1 | h1 <;> rcases lt_or_gt_of_ne hy with h2 | h2
    · refine ⟨3, by simp [kvadrant, h1, h2], fun n h => ?_⟩
      rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ <;> first | exact h | (exfalso; linarith)
    · refine ⟨2, by simp [kvadrant, h1, h2], fun n h => ?_⟩
      rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ <;> first | exact h | (exfalso; linarith)
    · refine ⟨4, by simp [kvadrant, h1, h2], fun n h => ?_⟩
      rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ <;> first | exact h | (exfalso; linarith)
    · refine ⟨1, by simp [kvadrant, h1, h2], fun n h => ?_⟩
      rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, a, b⟩ <;> first | exact h | (exfalso; linarith)
  · rcases h with ⟨rfl, a, b⟩ | ⟨rfl, a, b⟩ | ⟨rfl, a, b⟩ | ⟨rfl, a, b⟩ <;> simp [kvadrant, a, b]
/-- Predpostavke trditve `kvadranti` se dajo izpolniti (T(−2, 3)). -/
example := (kvadranti (-2) 3).2.1 (by norm_num) (by norm_num)
example := (kvadranti (-2) 3).2.2 2 ((kvadranti (-2) 3).1.2.1.mpr (by norm_num))

/-- Razlaga, Preveri: T(−2, 3) leži v II. kvadrantu.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri-kvadrant
besedilo: »(V II.: levo od osi $y$, nad osjo $x$.)« -/
theorem preveri_kvadrant : kvadrant 2 (-2) 3 := Or.inr (Or.inl ⟨rfl, by norm_num, by norm_num⟩)

/-- Ustno 2: točke na koordinatnih oseh ne ležijo v nobenem kvadrantu.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#osi-brez-kvadranta
besedilo: »Točke na koordinatnih oseh ne ležijo v nobenem kvadrantu.« -/
theorem osi_brez_kvadranta (n : ℕ) (t : ℝ) : ¬ kvadrant n 0 t ∧ ¬ kvadrant n t 0 := by
  unfold kvadrant
  constructor
  · rintro (⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩) <;> exact lt_irrefl 0 h
  · rintro (⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, h⟩) <;> exact lt_irrefl 0 h

/-- Razlaga (razdalja ob osi): točki z enako drugo koordinato sta oddaljeni |x_B − x_A|; A(−3, 2), B(4, 2):
7 enot; C(1, −5), D(1, 3): |3 − (−5)| = 8.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razdalja-ob-osi
besedilo: »Razdaljo preberemo kot na številski premici: od $-3$ do $4$ je $7$ enot. V splošnem je to $|x_B - x_A|$.« -/
theorem razdalja_ob_osi (xA xB y : ℝ) : d xA y xB y = |xB - xA| ∧ d (-3) 2 4 2 = 7 ∧ d 1 (-5) 1 3 = 8 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [d, sub_self, show (0:ℝ) ^ 2 = 0 by norm_num, add_zero, Real.sqrt_sq_eq_abs]
  · rw [d, show ((4:ℝ) - (-3)) ^ 2 + (2 - 2) ^ 2 = 7 ^ 2 by norm_num, koren_kvadrata 7 (by norm_num)]
  · rw [d, show ((1:ℝ) - 1) ^ 2 + (3 - (-5)) ^ 2 = 8 ^ 2 by norm_num, koren_kvadrata 8 (by norm_num)]

/-- Razlaga, Preveri: točki z isto prvo koordinato sta oddaljeni |y_B − y_A|; za C(1, −5), D(1, 3) je to |3 − (−5)| = 8.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri-navpicnica
besedilo: »Na isti navpičnici sta, razdalja je $|3 - (-5)| = 8$« -/
theorem preveri_navpicnica : (∀ x yA yB : ℝ, d x yA x yB = |yB - yA|) ∧ d 1 (-5) 1 3 = |3 - (-5)| ∧ |(3:ℝ) - (-5)| = 8 := by
  have h : ∀ x yA yB : ℝ, d x yA x yB = |yB - yA| := by
    intro x yA yB; rw [d, sub_self, zero_pow two_ne_zero, zero_add, Real.sqrt_sq_eq_abs]
  exact ⟨h, h 1 (-5) 3, by norm_num [abs_of_pos]⟩

/-- Razlaga: trikotnik A, (x_B, y_A), B ima pri (x_B, y_A) pravi kot, zato je evklidska razdalja (hipotenuza) √((x_B − x_A)² + (y_B − y_A)²).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razdalja
besedilo: »$d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$« -/
theorem razdalja (xA yA xB yB : ℝ) : EuclideanGeometry.angle (!₂[xA, yA] : EuclideanSpace ℝ (Fin 2)) !₂[xB, yA] !₂[xB, yB] = Real.pi / 2 ∧
    dist (!₂[xA, yA] : EuclideanSpace ℝ (Fin 2)) !₂[xB, yB] = √((xB - xA) ^ 2 + (yB - yA) ^ 2) := by
  refine ⟨?_, razdalja_evklidska xA yA xB yB⟩; unfold EuclideanGeometry.angle; rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [PiLp.inner_apply, Fin.sum_univ_two]

/-- Razlaga, Premisli: x_A − x_B = −(x_B − x_A), kvadrata sta enaka (1 − 5 = −4, 5 − 1 = 4, (−4)² = 4² = 16), zato d(A, B) = d(B, A).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#premisli-vrstni-red
besedilo: »Razliki imata le nasprotna predznaka, na primer $1 - 5 = -4$ namesto $5 - 1 = 4$. Ker ju kvadriramo, je $(-4)^2 = 4^2 = 16$. Razdalja od $A$ do $B$ je enaka razdalji od $B$ do $A$.« -/
theorem premisli_vrstni_red (xA yA xB yB : ℝ) : xA - xB = -(xB - xA) ∧ yA - yB = -(yB - yA) ∧
    ((1:ℝ) - 5 = -4 ∧ (5:ℝ) - 1 = 4 ∧ (-4:ℝ) ^ 2 = 4 ^ 2 ∧ (4:ℝ) ^ 2 = 16) ∧ d xA yA xB yB = d xB yB xA yA :=
  ⟨by ring, by ring, by norm_num, by unfold d; congr 1; ring⟩

/-- Razlaga, Premisli, Preveri se 3, Povzetek: vrstni red točk ni pomemben, d(A, B) = d(B, A), ker je
(x_A − x_B)² = (x_B − x_A)² (npr. (−4)² = 4² = 16).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razdalja-simetricna
besedilo: »$(x_A - x_B)^2 = (x_B - x_A)^2$, ker se razlikujeta le v predznaku. Zato je $d(A, B) = d(B, A)$.« -/
theorem razdalja_simetricna (xA yA xB yB : ℝ) : d xA yA xB yB = d xB yB xA yA ∧
    (xA - xB) ^ 2 = (xB - xA) ^ 2 ∧ ((1:ℝ) - 5) ^ 2 = 16 ∧ ((5:ℝ) - 1) ^ 2 = 16 := by
  refine ⟨?_, by ring, by norm_num, by norm_num⟩
  unfold d; congr 1; ring

/-- Bolj natančno: (x_B − x_A)² = |x_B − x_A|²; razdalja od izhodišča je √(x² + y²).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razdalja-absolutna
besedilo: »in zato $(x_B - x_A)^2 = |x_B - x_A|^2$. Poseben primer je razdalja točke $T(x, y)$ od izhodišča, $\sqrt{x^2 + y^2}$.« -/
theorem bolj_natancno_razdalja (a x y : ℝ) : a ^ 2 = |a| ^ 2 ∧ d 0 0 x y = √(x ^ 2 + y ^ 2) := by
  refine ⟨(sq_abs a).symm, ?_⟩
  unfold d; congr 1; ring

/-! ## Razpolovišče -/

/-- Razlaga: razpolovišče daljice AB (točka na sredini, `midpoint`) ima koordinati (x_A + x_B)/2 in (y_A + y_B)/2.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razpolovisce-obrazec
besedilo: »$$S_{AB}\left(\frac{x_A + x_B}{2},\ \frac{y_A + y_B}{2}\right)$$« -/
theorem razpolovisce_obrazec (xA yA xB yB : ℝ) : midpoint ℝ (xA, yA) (xB, yB) = ((xA + xB) / 2, (yA + yB) / 2) := sredina xA yA xB yB

/-- Razlaga, Preveri: sredina med 2 in 8 je (2 + 8)/2 = 5; razpolovišče A(2, 7), B(8, −1) je (5, 3).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razpolovisce-primer
besedilo: »(V točki $(5, 3)$, ker je $\dfrac{2 + 8}{2} = 5$ in $\dfrac{7 + (-1)}{2} = 3$.)« -/
theorem razpolovisce_primer : ((2:ℝ) + 8) / 2 = 5 ∧ ((7:ℝ) + (-1)) / 2 = 3 ∧ midpoint ℝ ((2:ℝ), (7:ℝ)) (8, -1) = (5, 3) := by rw [sredina]; norm_num

/-- Bolj natančno: premik od A do S_AB je enak premiku od S_AB do B in je polovica premika od A do B; zato je
S_AB od obeh krajišč enako oddaljena, za polovico d(A, B).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#razpolovisce
besedilo: »Premik od $A$ do $S_{AB}$ je $\left(\dfrac{x_B - x_A}{2}, \dfrac{y_B - y_A}{2}\right)$, enak kot premik od $S_{AB}$ do $B$. Oba sta natanko polovica premika od $A$ do $B$« -/
theorem razpolovisce (xA yA xB yB : ℝ) :
    (xA + xB) / 2 - xA = xB - (xA + xB) / 2 ∧ (xA + xB) / 2 - xA = (xB - xA) / 2 ∧
    (yA + yB) / 2 - yA = yB - (yA + yB) / 2 ∧ (yA + yB) / 2 - yA = (yB - yA) / 2 ∧
    d xA yA ((xA + xB) / 2) ((yA + yB) / 2) = d ((xA + xB) / 2) ((yA + yB) / 2) xB yB ∧
    d xA yA ((xA + xB) / 2) ((yA + yB) / 2) = d xA yA xB yB / 2 := by
  refine ⟨by ring, by ring, by ring, by ring, ?_, ?_⟩
  · unfold d; congr 1; ring
  · unfold d
    rw [show ((xA + xB) / 2 - xA) ^ 2 + ((yA + yB) / 2 - yA) ^ 2 =
      ((xB - xA) ^ 2 + (yB - yA) ^ 2) / 2 ^ 2 by ring, Real.sqrt_div' _ (by positivity),
      koren_kvadrata 2 (by norm_num)]

/-- Povzetek, Primer 4: x_S = (x_A + x_B)/2 ⇔ x_B = 2x_S − x_A (enako za y).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#krajisce
besedilo: »Iz $A$ in $S_{AB}$ dobiš $B$: $x_B = 2x_S - x_A$, $y_B = 2y_S - y_A$.« -/
theorem krajisce (xA xB xS : ℝ) : xS = (xA + xB) / 2 ↔ xB = 2 * xS - xA :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Ploščina trikotnika -/

/-- Razlaga: najmanjši pravokotnik okrog trikotnika A(1, 1), B(6, 2), C(3, 5) je [1, 6] × [1, 5] (vsebuje trikotnik, vsako stranico pa doseže oglišče), njegova ploščina je 5·4 = 20.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ocrtan-pravokotnik
besedilo: »Sega od $x = 1$ do $x = 6$ in od $y = 1$ do $y = 5$, zato ima ploščino $5 \cdot 4 = 20$« -/
theorem ocrtan_pravokotnik : (∀ a b c e : ℝ, lik {((1:ℝ), (1:ℝ)), (6, 2), (3, 5)} ⊆ Set.Icc a b ×ˢ Set.Icc c e ↔ a ≤ 1 ∧ 6 ≤ b ∧ c ≤ 1 ∧ 5 ≤ e) ∧
    pl (Set.Icc (1:ℝ) 6 ×ˢ Set.Icc (1:ℝ) 5) = 5 * 4 ∧ (5:ℝ) * 4 = 20 := by
  refine ⟨fun a b c e => ⟨fun h => ?_, fun ⟨h1, h2, h3, h4⟩ => ?_⟩, ?_, by norm_num⟩
  · have hA : ((1:ℝ), (1:ℝ)) ∈ Set.Icc a b ×ˢ Set.Icc c e := h (subset_convexHull ℝ _ (by simp))
    have hB : ((6:ℝ), (2:ℝ)) ∈ Set.Icc a b ×ˢ Set.Icc c e := h (subset_convexHull ℝ _ (by simp))
    have hC : ((3:ℝ), (5:ℝ)) ∈ Set.Icc a b ×ˢ Set.Icc c e := h (subset_convexHull ℝ _ (by simp))
    exact ⟨hA.1.1, hB.1.2, hA.2.1, hC.2.2⟩
  · refine convexHull_min ?_ ((convex_Icc a b).prod (convex_Icc c e))
    rintro p (rfl | rfl | rfl) <;> refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp only <;> linarith
  · rw [pl_pravokotnik _ _ _ _ (by norm_num) (by norm_num)]; norm_num

/-- Razlaga: od pravokotnika s ploščino 20 odvzamemo tri pravokotne trikotnike s ploščinami 2,5 (pod AB), 4,5 (desno od BC) in 4 (levo od CA), ostane 9, kar je ploščina trikotnika ABC.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#odrezovanje
besedilo: »Ostane $20 - 2{,}5 - 4{,}5 - 4 = 9$. Ploščina trikotnika $ABC$ je $9$ kvadratnih enot.« -/
theorem odrezovanje : pl (lik {((1:ℝ), (1:ℝ)), (6, 1), (6, 2)}) = 2.5 ∧ pl (lik {((6:ℝ), (2:ℝ)), (6, 5), (3, 5)}) = 4.5 ∧
    pl (lik {((3:ℝ), (5:ℝ)), (1, 5), (1, 1)}) = 4 ∧ (20:ℝ) - 2.5 - 4.5 - 4 = 9 ∧
    pl (lik {((1:ℝ), (1:ℝ)), (6, 2), (3, 5)}) = 9 := by simp only [pl_ploscina, ploscina]; norm_num [abs_of_pos, abs_of_neg]

/-- Razlaga: premik (u₁, u₂) pripelje iz A v B natanko tedaj, ko je u₁ = x_B − x_A in u₂ = y_B − y_A.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#premik-u
besedilo: »$$u_1 = x_B - x_A, \quad u_2 = y_B - y_A$$« -/
theorem premik_u (xA yA xB yB u₁ u₂ : ℝ) : (xA, yA) + (u₁, u₂) = (xB, yB) ↔ u₁ = xB - xA ∧ u₂ = yB - yA := by
  rw [Prod.mk_add_mk, Prod.mk.injEq]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Razlaga: premik (v₁, v₂) pripelje iz A v C natanko tedaj, ko je v₁ = x_C − x_A in v₂ = y_C − y_A.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#premik-v
besedilo: »$$v_1 = x_C - x_A, \quad v_2 = y_C - y_A$$« -/
theorem premik_v (xA yA xC yC v₁ v₂ : ℝ) : (xA, yA) + (v₁, v₂) = (xC, yC) ↔ v₁ = xC - xA ∧ v₂ = yC - yA := premik_u xA yA xC yC v₁ v₂

/-- Razlaga: ploščina (mera) trikotnika z oglišči A, A + u, A + v je ½|u₁v₂ − u₂v₁|.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ploscina-obrazec
besedilo: »$$S = \frac{1}{2}\,\left|u_1 v_2 - u_2 v_1\right|$$« -/
theorem ploscina_obrazec (xA yA u₁ u₂ v₁ v₂ : ℝ) :
    pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + v₁, yA + v₂)}) = 1 / 2 * |u₁ * v₂ - u₂ * v₁| := by rw [pl_ploscina, ploscina]; congr 2; ring

/-- Razlaga: trikotnik A(1, 1), B(6, 2), C(3, 5): očrtan pravokotnik 5·4 = 20, odrezani trikotniki 5·1/2 = 2,5,
3·3/2 = 4,5, 2·4/2 = 4; 20 − 2,5 − 4,5 − 4 = 9; obrazec: u = (5, 1), v = (2, 4), ½|5·4 − 1·2| = ½·18 = 9.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ploscina-primer
besedilo: »Za naš trikotnik je $u_1 = 5$, $u_2 = 1$, $v_1 = 2$, $v_2 = 4$, zato je $S = \dfrac{1}{2} \cdot |5 \cdot 4 - 1 \cdot 2| = \dfrac{1}{2} \cdot 18 = 9$. Isto kot z odrezovanjem.« -/
theorem ploscina_primer : (6:ℝ) - 1 = 5 ∧ (5:ℝ) - 1 = 4 ∧ (5:ℝ) * 4 = 20 ∧ (5:ℝ) * 1 / 2 = 2.5 ∧
    (3:ℝ) * 3 / 2 = 4.5 ∧ (2:ℝ) * 4 / 2 = 4 ∧ (20:ℝ) - 2.5 - 4.5 - 4 = 9 ∧
    (1 / 2 : ℝ) * |5 * 4 - 1 * 2| = 1 / 2 * 18 ∧ ploscina 1 1 6 2 3 5 = 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num [abs_of_pos], ?_⟩
  unfold ploscina; norm_num [abs_of_pos]

/-- Razlaga, Premisli, Ustno 3, Povzetek: pri A ≠ B je u₁v₂ − u₂v₁ = 0 (ploščina 0) natanko tedaj, ko C leži na
premici AB (C = A + t·(B − A)), torej so točke kolinearne.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#kolinearne
besedilo: »Formula da $0$ natanko tedaj, ko točke $A$, $B$, $C$ ležijo na isti premici (so **kolinearne**).« -/
theorem kolinearne (xA yA xB yB xC yC : ℝ) (hAB : xA ≠ xB ∨ yA ≠ yB) :
    ploscina xA yA xB yB xC yC = 0 ↔ ∃ t : ℝ, xC = xA + t * (xB - xA) ∧ yC = yA + t * (yB - yA) := by
  unfold ploscina
  rw [mul_eq_zero, abs_eq_zero]
  simp only [one_div, inv_eq_zero, OfNat.ofNat_ne_zero, false_or]
  constructor
  · intro h
    rcases hAB with hx | hy
    · have hu : xB - xA ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
      refine ⟨(xC - xA) / (xB - xA), by field_simp; ring, ?_⟩
      field_simp
      linear_combination h
    · have hu : yB - yA ≠ 0 := sub_ne_zero.mpr (Ne.symm hy)
      refine ⟨(yC - yA) / (yB - yA), ?_, by field_simp; ring⟩
      field_simp
      linear_combination -h
  · rintro ⟨t, rfl, rfl⟩
    ring

/-- Predpostavka `kolinearne` se da izpolniti (A(−1, −1), B(1, 2)). -/
example := kolinearne (-1) (-1) 1 2 5 8 (Or.inl (by norm_num))

/-- Bolj natančno: izraz u₁v₂ − u₂v₁ je neodvisen od tega, katero oglišče vzamemo za izhodišče premikov
(iz B dobimo isto vrednost), zato tudi ploščina.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ploscina-neodvisna
besedilo: »Formula deluje ne glede na to, katero oglišče vzameš za izhodišče premikov.« -/
theorem ploscina_neodvisna (xA yA xB yB xC yC : ℝ) :
    (xC - xB) * (yA - yB) - (yC - yB) * (xA - xB) = (xB - xA) * (yC - yA) - (yB - yA) * (xC - xA) ∧
    ploscina xB yB xC yC xA yA = ploscina xA yA xB yB xC yC := by
  have h : (xC - xB) * (yA - yB) - (yC - yB) * (xA - xB) = (xB - xA) * (yC - yA) - (yB - yA) * (xC - xA) := by
    ring
  exact ⟨h, by unfold ploscina; rw [h]⟩

/-- Pogoste napake 4, Bolj natančno: u₁v₂ − u₂v₁ je lahko negativen (pri zamenjanih B in C trikotnika iz
razlage je −18), zato je ploščina polovica absolutne vrednosti.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#predznak
besedilo: »Izraz $u_1 v_2 - u_2 v_1$ je ploščina paralelograma s predznakom, zato je lahko negativen. Ploščina trikotnika je **polovica** njegove **absolutne vrednosti**.« -/
theorem predznak : ((3:ℝ) - 1) * (2 - 1) - (5 - 1) * (6 - 1) = -18 ∧ ploscina 1 1 3 5 6 2 = 9 := by
  refine ⟨by norm_num, ?_⟩
  unfold ploscina; norm_num [abs_of_neg]

/-- Bolj natančno: |u₁v₂ − u₂v₁| je ploščina paralelograma, ki ga napenjata premika u in v iz A, trikotnik je njegova polovica; pri zamenjavi B in C (nasprotna smer obhoda) izraz zamenja predznak.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#paralelogram
besedilo: »Pri ploščini je izraz $u_1 v_2 - u_2 v_1$ ploščina paralelograma, ki ga napenjata premika od $A$ do $B$ in od $A$ do $C$, opremljena s predznakom. Trikotnik je polovica tega paralelograma.« -/
theorem paralelogram (xA yA u₁ u₂ v₁ v₂ : ℝ) :
    pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + u₁ + v₁, yA + u₂ + v₂), (xA + v₁, yA + v₂)}) = |u₁ * v₂ - u₂ * v₁| ∧
    pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + v₁, yA + v₂)}) =
    pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + u₁ + v₁, yA + u₂ + v₂), (xA + v₁, yA + v₂)}) / 2 ∧ v₁ * u₂ - v₂ * u₁ = -(u₁ * v₂ - u₂ * v₁) := by
  have h : pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + u₁ + v₁, yA + u₂ + v₂), (xA + v₁, yA + v₂)}) =
      |u₁ * v₂ - u₂ * v₁| := by
    rw [pl_par _ _ _ _ (by rw [Prod.mk_add_mk, Prod.mk_add_mk]; congr 1 <;> ring)]; simp only; congr 1; ring
  exact ⟨h, by rw [h, ploscina_obrazec]; ring, by ring⟩

/-! ## Množice točk -/

/-- Razlaga: I. kvadrant je množica točk z x > 0 in y > 0 (produkt poltrakov (0, ∞) × (0, ∞)).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#prvi-kvadrant
besedilo: »I. kvadrant so vse točke $T(x, y)$, za katere je $x > 0$ in $y > 0$« -/
theorem prvi_kvadrant : {T : ℝ × ℝ | kvadrant 1 T.1 T.2} = {T | T.1 > 0 ∧ T.2 > 0} ∧ {T : ℝ × ℝ | kvadrant 1 T.1 T.2} = Set.Ioi 0 ×ˢ Set.Ioi 0 := by
  have h : ∀ T : ℝ × ℝ, kvadrant 1 T.1 T.2 ↔ 0 < T.1 ∧ 0 < T.2 := fun T => (kvadranti T.1 T.2).1.1
  exact ⟨Set.ext h, Set.ext h⟩

/-- Razlaga: točke z x = 2 so natanko točke navpične premice (2, 0) + t(0, 1), točke z y = c pa vodoravne premice (0, c) + t(1, 0).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#premica-x2
besedilo: »$x = 2$: vse točke s prvo koordinato $2$. To je navpična premica skozi $(2, 0)$. Podobno je $y = c$ vodoravna premica.« -/
theorem premica_x2 (c : ℝ) : {T : ℝ × ℝ | T.1 = 2} = {T | ∃ t : ℝ, T = (2, 0) + t • (0, 1)} ∧
    {T : ℝ × ℝ | T.2 = c} = {T | ∃ t : ℝ, T = (0, c) + t • (1, 0)} := by constructor <;> ext ⟨x, y⟩ <;> simp [eq_comm]

/-- Razlaga: x ≥ 2 je premica x = 2 skupaj s točkami desno od nje; x < 2 je preostanek ravnine, brez premice.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#polravnina
besedilo: »$x \ge 2$: točke na tej premici in desno od nje. Taki množici rečemo **polravnina**. Pogoj $x < 2$ da polravnino levo od premice, brez nje.« -/
theorem polravnina : {T : ℝ × ℝ | T.1 ≥ 2} = {T | T.1 = 2} ∪ {T | T.1 > 2} ∧
    {T : ℝ × ℝ | T.1 < 2} = {T : ℝ × ℝ | T.1 ≥ 2}ᶜ ∧ {T : ℝ × ℝ | T.1 < 2} ∩ {T | T.1 = 2} = ∅ := by
  refine ⟨?_, ?_, ?_⟩ <;> ext ⟨x, y⟩ <;> simp only [Set.mem_ofPred_eq, Set.mem_union, Set.mem_compl_iff,
    Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false, not_and, not_le, ge_iff_le, gt_iff_lt]
  · rw [le_iff_eq_or_lt, eq_comm]
  · intro h1 h2; linarith

/-- Razlaga: |y| < 2 pomeni −2 < y < 2; dobimo pas ℝ × (−2, 2), premici y = −2 in y = 2 nista v njem.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#pas
besedilo: »$|y| < 2$: to je isto kot $-2 < y < 2$, zato dobimo **pas** med vodoravnicama $y = -2$ in $y = 2$, brez njiju.« -/
theorem pas : (∀ y : ℝ, |y| < 2 ↔ -2 < y ∧ y < 2) ∧ {T : ℝ × ℝ | |T.2| < 2} = Set.univ ×ˢ Set.Ioo (-2) 2 ∧
    ∀ x : ℝ, (x, 2) ∉ {T : ℝ × ℝ | |T.2| < 2} ∧ (x, -2) ∉ {T : ℝ × ℝ | |T.2| < 2} := by
  refine ⟨fun y => abs_lt, ?_, fun x => by simp⟩; ext ⟨x, y⟩; simp [abs_lt]

/-- Razlaga: |x| ≥ 3 je unija polravnin x ≤ −3 in x ≥ 3, to je vse zunaj pasu |x| < 3.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#dve-polravnini
besedilo: »$|x| \ge 3$: to je $x \le -3$ ali $x \ge 3$, torej dve polravnini, levo in desno od pasu $|x| < 3$.« -/
theorem dve_polravnini : {T : ℝ × ℝ | |T.1| ≥ 3} = {T | T.1 ≤ -3} ∪ {T | T.1 ≥ 3} ∧ {T : ℝ × ℝ | |T.1| ≥ 3} = {T : ℝ × ℝ | |T.1| < 3}ᶜ := by
  constructor <;> ext ⟨x, y⟩
  · simp only [Set.mem_ofPred_eq, Set.mem_union, ge_iff_le]; exact le_abs'
  · simp

/-- Razlaga: |y| < 2 ⇔ −2 < y < 2 (pas; RACUN: (−2, 2)); |x| ≥ 3 ⇔ x ≤ −3 ali x ≥ 3 (dve polravnini).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#mnozice
besedilo: »$|y| < 2$: to je isto kot $-2 < y < 2$, zato dobimo **pas** med vodoravnicama $y = -2$ in $y = 2$, brez njiju. - $|x| \ge 3$: to je $x \le -3$ ali $x \ge 3$, torej dve polravnini, levo in desno od pasu $|x| < 3$.« -/
theorem mnozice (x y : ℝ) : (|y| < 2 ↔ -2 < y ∧ y < 2) ∧ (|x| ≥ 3 ↔ x ≤ -3 ∨ x ≥ 3) := by
  refine ⟨abs_lt, ?_⟩
  rw [ge_iff_le, le_abs']

/-- Razlaga: pri 1 ≤ x < 4 in y > −1 oglišče (1, −1) ne spada zraven (y > −1 ne velja), točke nad njim pa
(npr. (1, 0)).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#oglisce-prazno
besedilo: »Oglišče $(1, -1)$ leži na polni črti, a ne spada zraven, ker zanj ne velja $y > -1$.« -/
theorem oglisce_prazno : ¬ ((1:ℝ) ≤ 1 ∧ (1:ℝ) < 4 ∧ (-1:ℝ) > -1) ∧ ((1:ℝ) ≤ 1 ∧ (1:ℝ) < 4 ∧ (0:ℝ) > -1) := by
  norm_num

/-- Razlaga, Premisli: |x| < 1 in |y| < 1 je odprt kvadrat (−1, 1) × (−1, 1); pri »ali« je to unija pasov
(križ, npr. (5, 0) je v njej, v kvadratu pa ne).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#kvadrat-kriz
besedilo: »Pri »in« je to kvadrat s stranico $2$ in središčem v izhodišču, brez roba: presek navpičnega in vodoravnega pasu. Pri »ali« je to unija obeh pasov, torej križ, ki se razteza v vse štiri smeri.« -/
theorem kvadrat_kriz (x y : ℝ) : ((|x| < 1 ∧ |y| < 1) ↔ (x, y) ∈ Set.Ioo (-1:ℝ) 1 ×ˢ Set.Ioo (-1:ℝ) 1) ∧
    ((|x| < 1 ∨ |y| < 1) ↔ (x, y) ∈ {p : ℝ × ℝ | |p.1| < 1} ∪ {p : ℝ × ℝ | |p.2| < 1}) ∧
    (|(5:ℝ)| < 1 ∨ |(0:ℝ)| < 1) ∧ ¬ (|(5:ℝ)| < 1 ∧ |(0:ℝ)| < 1) := by
  refine ⟨?_, Iff.rfl, by norm_num, by norm_num⟩
  simp only [Set.mem_prod, Set.mem_Ioo, abs_lt]

/-- Pogoste napake 6: rob (topološka meja) množice x ≥ 2 je natanko navpična premica x = 2; (3, 0) je v polravnini, (1, 0) ne.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#rob-navpicen
besedilo: »Pogoj $x \ge 2$ omeji množico z leve strani (točke ležijo na premici $x = 2$ in desno od nje), zato je njen rob navpična premica $x = 2$, ne vodoravna.« -/
theorem rob_navpicen : frontier {T : ℝ × ℝ | T.1 ≥ 2} = {T | T.1 = 2} ∧ (3:ℝ) ≥ 2 ∧ ¬ ((1:ℝ) ≥ 2) := by
  refine ⟨?_, by norm_num, by norm_num⟩; have e : {T : ℝ × ℝ | T.1 ≥ 2} = Set.Ici 2 ×ˢ Set.univ := by ext ⟨x, y⟩; simp
  rw [e, frontier_prod_univ_eq, frontier_Ici]; ext ⟨x, y⟩; simp

/-! ## Primeri -/

/-- Primer 1, korak 1: od A(−2, 1) do B(4, 9) gremo v smeri x za 4 − (−2) = 6 (odštejemo negativno število, ne 4 − 2).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p1-vodoravno
besedilo: »Vodoravna razlika: $x_B - x_A = 4 - (-2) = 6$« -/
theorem p1_vodoravno (u : ℝ) : (-2 + u = 4 ↔ u = 4 - (-2)) ∧ (4:ℝ) - (-2) = 6 := ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, korak 2: v smeri y gremo za 9 − 1 = 8.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p1-navpicno
besedilo: »Navpična razlika: $y_B - y_A = 9 - 1 = 8$.« -/
theorem p1_navpicno (v : ℝ) : (1 + v = 9 ↔ v = 9 - 1) ∧ (9:ℝ) - 1 = 8 := ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, korak 3: razdalja med A(−2, 1) in B(4, 9) je √(36 + 64) = √100 = 10.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p1-razdalja
besedilo: »$$d = \sqrt{36 + 64} = \sqrt{100} = 10$$« -/
theorem p1_razdalja : d (-2) 1 4 9 = √(36 + 64) ∧ √(36 + 64 : ℝ) = √100 ∧ √(100:ℝ) = 10 := by
  refine ⟨by unfold d; norm_num, by norm_num, ?_⟩; rw [show (100:ℝ) = 10 ^ 2 by norm_num, koren_kvadrata 10 (by norm_num)]

/-- Primer 1, Pogoste napake 1: x_B − x_A = 4 − (−2) = 6 (ne 4 − 2 = 2), y_B − y_A = 9 − 1 = 8,
d = √(36 + 64) = √100 = 10 m.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer1
besedilo: »Odgovor: stebra sta $10\,\text{m}$ narazen.« -/
theorem p1 : (4:ℝ) - (-2) = 6 ∧ (4:ℝ) - 2 ≠ 6 ∧ (9:ℝ) - 1 = 8 ∧ (6:ℝ) ^ 2 + 8 ^ 2 = 36 + 64 ∧
    √(36 + 64 : ℝ) = √100 ∧ √(100:ℝ) = 10 ∧ d (-2) 1 4 9 = 10 := by
  have h10 : √(100:ℝ) = 10 := by rw [show (100:ℝ) = 10 ^ 2 by norm_num, koren_kvadrata 10 (by norm_num)]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, h10, ?_⟩
  rw [d, show ((4:ℝ) - (-2)) ^ 2 + (9 - 1) ^ 2 = 100 by norm_num, h10]

/-- Primer 2, korak 1: prva koordinata razpolovišča A(−4, 3), B(6, −1) je (−4 + 6)/2 = 2/2 = 1.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p2-prva
besedilo: »Prva koordinata razpolovišča: $\dfrac{-4 + 6}{2} = \dfrac{2}{2} = 1$.« -/
theorem p2_prva : (midpoint ℝ ((-4:ℝ), (3:ℝ)) (6, -1)).1 = (-4 + 6) / 2 ∧ ((-4:ℝ) + 6) / 2 = 2 / 2 ∧ (2:ℝ) / 2 = 1 := by rw [sredina]; norm_num

/-- Primer 2, korak 2: druga koordinata je (3 + (−1))/2 = 2/2 = 1, razpolovišče je (1, 1).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p2-druga
besedilo: »Druga koordinata: $\dfrac{3 + (-1)}{2} = \dfrac{2}{2} = 1$. Podpora je v točki $S_{AB}(1, 1)$.« -/
theorem p2_druga : (midpoint ℝ ((-4:ℝ), (3:ℝ)) (6, -1)).2 = (3 + (-1)) / 2 ∧ ((3:ℝ) + (-1)) / 2 = 2 / 2 ∧ (2:ℝ) / 2 = 1 ∧
    midpoint ℝ ((-4:ℝ), (3:ℝ)) (6, -1) = (1, 1) := by rw [sredina]; norm_num

/-- Primer 2, korak 3: premik od A(−4, 3) do B(6, −1) je natanko (10, −4).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p2-razliki
besedilo: »razliki sta $6 - (-4) = 10$ in $-1 - 3 = -4$« -/
theorem p2_razliki (u₁ u₂ : ℝ) : ((-4:ℝ), (3:ℝ)) + (u₁, u₂) = (6, -1) ↔ u₁ = 10 ∧ u₂ = -4 := by rw [premik_u]; norm_num

/-- Primer 2, koraki 1–3: S_AB = ((−4 + 6)/2, (3 + (−1))/2) = (2/2, 2/2) = (1, 1); razliki 10 in −4,
d(A, B) = √(100 + 16) = √116 ≈ 10,77 ≈ 10,8.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer2-tram
besedilo: »Odgovor: podpora je v točki $S_{AB}(1, 1)$, tram je dolg približno $10{,}8\,\text{dm}$« -/
theorem p2_tram : ((-4:ℝ) + 6) / 2 = 2 / 2 ∧ (2:ℝ) / 2 = 1 ∧ ((3:ℝ) + (-1)) / 2 = 2 / 2 ∧
    (6:ℝ) - (-4) = 10 ∧ (-1:ℝ) - 3 = -4 ∧ d (-4) 3 6 (-1) = √(100 + 16) ∧ (100:ℝ) + 16 = 116 ∧
    |√116 - 10.77| < 0.005 ∧ |√116 - 10.8| < 0.05 := by
  have h1 : (10.765:ℝ) < √116 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : √116 < (10.775:ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by unfold d; norm_num,
    by norm_num, ?_, ?_⟩ <;> rw [abs_sub_lt_iff] <;> constructor <;> linarith

/-- Primer 2, korak 3: dolžina trama je √(100 + 16) = √116 ≈ 10,77.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p2-dolzina
besedilo: »$$d(A, B) = \sqrt{100 + 16} = \sqrt{116} \approx 10{,}77$$« -/
theorem p2_dolzina : d (-4) 3 6 (-1) = √(100 + 16) ∧ √(100 + 16 : ℝ) = √116 ∧ |√(116:ℝ) - 10.77| < 0.005 :=
  ⟨p2_tram.2.2.2.2.2.1, by norm_num, p2_tram.2.2.2.2.2.2.2.1⟩

/-- Primer 2, korak 4: od A do S_AB in od S_AB do B sta razliki 5 in −2, obe razdalji √(25 + 4) = √29 ≈ 5,39
≈ 5,4, kar je točno polovica od √116.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer2-sredina
besedilo: »$$d = \sqrt{25 + 4} = \sqrt{29} \approx 5{,}39$$ kar je polovica od $10{,}77$.« -/
theorem p2_sredina : d (-4) 3 1 1 = √(25 + 4) ∧ d 1 1 6 (-1) = √(25 + 4) ∧ √(25 + 4 : ℝ) = √116 / 2 ∧
    |√(29:ℝ) - 5.39| < 0.005 ∧ |√(29:ℝ) - 5.4| < 0.05 := by
  have h1 : (5.385:ℝ) < √29 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : √29 < (5.395:ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by unfold d; norm_num, by unfold d; norm_num, ?_, ?_, ?_⟩
  · rw [show (116:ℝ) = 2 ^ 2 * 29 by norm_num, Real.sqrt_mul (by norm_num), koren_kvadrata 2 (by norm_num)]
    norm_num
  all_goals rw [abs_sub_lt_iff]; constructor <;> linarith

/-- Primer 2, korak 4: obe polovici trama, od A do S(1, 1) in od S do B, merita √(25 + 4) = √29 ≈ 5,39.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p2-polovici
besedilo: »$$d = \sqrt{25 + 4} = \sqrt{29} \approx 5{,}39$$« -/
theorem p2_polovici : d (-4) 3 1 1 = √(25 + 4) ∧ d 1 1 6 (-1) = √(25 + 4) ∧ √(25 + 4 : ℝ) = √29 ∧
    |√(29:ℝ) - 5.39| < 0.005 := ⟨p2_sredina.1, p2_sredina.2.1, by norm_num, p2_sredina.2.2.2.1⟩

/-- Primer 3, formula: ploščina trikotnika A, A + u, A + v je ½|u₁v₂ − u₂v₁|; V litrov pokrije 6V m², zato za ploščino S potrebujemo V = S/6 litrov.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#formula-terasa
besedilo: »$S = \dfrac{1}{2}\,\left|u_1 v_2 - u_2 v_1\right|$, kjer sta $(u_1, u_2)$ premik od $A$ do $B$ in $(v_1, v_2)$ premik od $A$ do $C$; nato $V = \dfrac{S}{6\,\text{m}^2} \cdot 1\,\text{L}$« -/
theorem formula_terasa (xA yA u₁ u₂ v₁ v₂ S V : ℝ) (hS : S = pl (lik {(xA, yA), (xA + u₁, yA + u₂), (xA + v₁, yA + v₂)})) :
    S = 1 / 2 * |u₁ * v₂ - u₂ * v₁| ∧ (6 * V = S ↔ V = S / 6 * 1) := ⟨by rw [hS, ploscina_obrazec], ⟨fun h => by linarith, fun h => by linarith⟩⟩
/-- Predpostavka trditve `formula_terasa` se da izpolniti (terasa A(−2, −1), u = (6, 2), v = (3, 6)). -/
example := formula_terasa (-2) (-1) 6 2 3 6 (pl (lik {((-2:ℝ), (-1:ℝ)), (-2 + 6, -1 + 2), (-2 + 3, -1 + 6)})) 2.5 rfl

/-- Primer 3, korak 1: premik od A(−2, −1) do B(4, 1) je natanko (6, 2).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p3-premik-u
besedilo: »$u_1 = 4 - (-2) = 6$, $u_2 = 1 - (-1) = 2$.« -/
theorem p3_premik_u (u₁ u₂ : ℝ) : (((-2:ℝ), (-1:ℝ)) + (u₁, u₂) = (4, 1) ↔ u₁ = 4 - (-2) ∧ u₂ = 1 - (-1)) ∧
    (4:ℝ) - (-2) = 6 ∧ (1:ℝ) - (-1) = 2 := ⟨premik_u _ _ _ _ _ _, by norm_num, by norm_num⟩

/-- Primer 3, korak 2: premik od A(−2, −1) do C(1, 5) je natanko (3, 6).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p3-premik-v
besedilo: »$v_1 = 1 - (-2) = 3$, $v_2 = 5 - (-1) = 6$.« -/
theorem p3_premik_v (v₁ v₂ : ℝ) : (((-2:ℝ), (-1:ℝ)) + (v₁, v₂) = (1, 5) ↔ v₁ = 1 - (-2) ∧ v₂ = 5 - (-1)) ∧
    (1:ℝ) - (-2) = 3 ∧ (5:ℝ) - (-1) = 6 := ⟨premik_u _ _ _ _ _ _, by norm_num, by norm_num⟩

/-- Primer 3, korak 3: ploščina terase A(−2, −1), B(4, 1), C(1, 5) je ½·|6·6 − 2·3| = ½·30 = 15.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p3-ploscina
besedilo: »$$S = \frac{1}{2} \cdot |6 \cdot 6 - 2 \cdot 3| = \frac{1}{2} \cdot 30 = 15$$« -/
theorem p3_ploscina : pl (lik {((-2:ℝ), (-1:ℝ)), (4, 1), (1, 5)}) = 1 / 2 * |6 * 6 - 2 * 3| ∧
    (1 / 2 : ℝ) * |6 * 6 - 2 * 3| = 1 / 2 * 30 ∧ (1 / 2 : ℝ) * 30 = 15 := by
  rw [pl_ploscina, ploscina]; refine ⟨by norm_num, by norm_num [abs_of_pos], by norm_num⟩

/-- Primer 3, korak 4: pravokotnik [−2, 4] × [−1, 5] ima ploščino 36, odrezani trikotniki 6, 6 in 9, ostane 15.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p3-odrezovanje
besedilo: »Pravokotnik okrog terase meri $6 \cdot 6 = 36$, odrezani trikotniki pa $6$, $6$ in $9$. Ostane $36 - 6 - 6 - 9 = 15$« -/
theorem p3_odrezovanje : pl (Set.Icc (-2:ℝ) 4 ×ˢ Set.Icc (-1:ℝ) 5) = 6 * 6 ∧ (6:ℝ) * 6 = 36 ∧
    pl (lik {((-2:ℝ), (-1:ℝ)), (4, -1), (4, 1)}) = 6 ∧ pl (lik {((4:ℝ), (1:ℝ)), (4, 5), (1, 5)}) = 6 ∧
    pl (lik {((1:ℝ), (5:ℝ)), (-2, 5), (-2, -1)}) = 9 ∧ (36:ℝ) - 6 - 6 - 9 = 15 := by
  rw [pl_pravokotnik _ _ _ _ (by norm_num) (by norm_num)]; simp only [pl_ploscina, ploscina]; norm_num [abs_of_pos, abs_of_neg]

/-- Primer 3, korak 5: V litrov pokrije 6V m²; za teraso je potrebnih natanko 15/6 = 2,5 litra.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p3-lazura
besedilo: »Lazura: vsak liter pokrije $6\,\text{m}^2$, zato potrebujemo $\dfrac{15}{6} = 2{,}5$ litra.« -/
theorem p3_lazura (V : ℝ) : (6 * V = pl (lik {((-2:ℝ), (-1:ℝ)), (4, 1), (1, 5)}) ↔ V = 15 / 6) ∧ (15:ℝ) / 6 = 2.5 := by
  rw [p3_ploscina.1, p3_ploscina.2.1]; exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 3: u = (4 − (−2), 1 − (−1)) = (6, 2), v = (1 − (−2), 5 − (−1)) = (3, 6), S = ½|6·6 − 2·3| = ½·30 = 15 m²;
odrezovanje 6·6 = 36, 36 − 6 − 6 − 9 = 15; lazura 15/6 = 2,5 L.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer3
besedilo: »Odgovor: terasa ima ploščino $15\,\text{m}^2$, za en premaz potrebuješ $2{,}5\,\text{L}$ lazure.« -/
theorem p3 : ((4:ℝ) - (-2) = 6 ∧ (1:ℝ) - (-1) = 2) ∧ ((1:ℝ) - (-2) = 3 ∧ (5:ℝ) - (-1) = 6) ∧
    (1 / 2 : ℝ) * |6 * 6 - 2 * 3| = 1 / 2 * 30 ∧ ploscina (-2) (-1) 4 1 1 5 = 15 ∧
    (6:ℝ) * 6 = 36 ∧ (36:ℝ) - 6 - 6 - 9 = 15 ∧ (15:ℝ) / 6 = 2.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_of_pos], ?_, by norm_num, by norm_num, by norm_num⟩
  unfold ploscina; norm_num [abs_of_pos]

/-- Primer 3, korak 4: odrezani trikotniki imajo ploščine 6, 6 in 9 (kateti 6 in 2, 3 in 4, 3 in 6).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer3-odrezani
besedilo: »odrezani trikotniki pa $6$, $6$ in $9$« -/
theorem p3_odrezani : (6:ℝ) * 2 / 2 = 6 ∧ (3:ℝ) * 4 / 2 = 6 ∧ (3:ℝ) * 6 / 2 = 9 := by norm_num

/-- Primer 4, formula: razpolovišče daljice AB je S natanko tedaj, ko je x_B = 2x_S − x_A in y_B = 2y_S − y_A.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#formula-krajisce
besedilo: »$x_{S} = \dfrac{x_A + x_B}{2}$, zato $x_B = 2 x_{S} - x_A$; enako za $y$.« -/
theorem formula_krajisce (xA yA xB yB xS yS : ℝ) : (xS = (xA + xB) / 2 ↔ xB = 2 * xS - xA) ∧ (yS = (yA + yB) / 2 ↔ yB = 2 * yS - yA) ∧
    (midpoint ℝ (xA, yA) (xB, yB) = (xS, yS) ↔ xB = 2 * xS - xA ∧ yB = 2 * yS - yA) :=
  ⟨krajisce xA xB xS, krajisce yA yB yS, sredina_iff _ _ _ _ _ _⟩

/-- Primer 4, korak 1: (3, 0) je razpolovišče daljice od A(−1, 2) do B natanko pri 3 = (−1 + x_B)/2 in 0 = (2 + y_B)/2.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p4-enacba
besedilo: »Znane vrednosti vstavimo v formulo za prvo koordinato razpolovišča: $3 = \dfrac{-1 + x_B}{2}$« -/
theorem p4_enacba (xB yB : ℝ) : midpoint ℝ ((-1:ℝ), (2:ℝ)) (xB, yB) = (3, 0) ↔ 3 = (-1 + xB) / 2 ∧ 0 = (2 + yB) / 2 := by
  rw [sredina, Prod.mk.injEq]; exact and_congr eq_comm eq_comm

/-- Primer 4, korak 2: 3 = (−1 + x_B)/2 ⇔ −1 + x_B = 6 ⇔ x_B = 7.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p4-xb
besedilo: »Pomnožimo z $2$: $-1 + x_B = 6$, torej $x_B = 7$.« -/
theorem p4_xb (xB : ℝ) : (3 = (-1 + xB) / 2 ↔ -1 + xB = 6) ∧ (-1 + xB = 6 ↔ xB = 7) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 4, korak 3: enačba 0 = (2 + y_B)/2 ima edino rešitev y_B = −2, zato je B = (7, −2) edina točka z razpoloviščem (3, 0).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p4-yb
besedilo: »$y_B$ iz enačbe $0 = \dfrac{2 + y_B}{2}$ in zapiši točko $B$« -/
theorem p4_yb (xB yB : ℝ) : (0 = (2 + yB) / 2 ↔ yB = -2) ∧ (midpoint ℝ ((-1:ℝ), (2:ℝ)) (xB, yB) = (3, 0) ↔ (xB, yB) = (7, -2)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩; rw [sredina_iff, Prod.mk.injEq]; norm_num

/-- Primer 4, Premisli: 3 = (−1 + x_B)/2 ⇔ −1 + x_B = 6 ⇔ x_B = 7; 0 = (2 + y_B)/2 ⇔ y_B = −2; B(7, −2);
preizkus (−1 + 7)/2 = 3, (2 + (−2))/2 = 0.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer4
besedilo: »Iz $2 + y_B = 0$ dobimo $y_B = -2$, torej $B(7, -2)$. Preizkus: $\dfrac{-1 + 7}{2} = 3$ in $\dfrac{2 + (-2)}{2} = 0$.« -/
theorem p4 (xB yB : ℝ) : (3 = (-1 + xB) / 2 ↔ -1 + xB = 6) ∧ (-1 + xB = 6 ↔ xB = 7) ∧
    (0 = (2 + yB) / 2 ↔ yB = -2) ∧ ((-1:ℝ) + 7) / 2 = 3 ∧ ((2:ℝ) + (-2)) / 2 = 0 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Pomožno: množica M iz Primera 5: −1 ≤ x < 3 in |y| ≤ 2. -/
def M (x y : ℝ) : Prop := -1 ≤ x ∧ x < 3 ∧ |y| ≤ 2

/-- Primer 5, formula: |y| ≤ b pomeni −b ≤ y ≤ b (za vsak b); množica z dvema pogojema z »in« je presek množic s posameznim pogojem.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#formula-pogoji
besedilo: »$|y| \le b$ pomeni $-b \le y \le b$. Pri »in« vzamemo presek« -/
theorem formula_pogoji (y b : ℝ) (P Q : ℝ × ℝ → Prop) : (|y| ≤ b ↔ -b ≤ y ∧ y ≤ b) ∧ {T | P T ∧ Q T} = {T | P T} ∩ {T | Q T} := ⟨abs_le, rfl⟩

/-- Primer 5, korak 1: pogoj |y| ≤ 2 opisuje isto množico točk kot −2 ≤ y ≤ 2.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-korak1
besedilo: »Drugi pogoj zapišemo brez absolutne vrednosti: $-2 \le y \le 2$.« -/
theorem p5_korak1 : {T : ℝ × ℝ | |T.2| ≤ 2} = {T | -2 ≤ T.2 ∧ T.2 ≤ 2} := by ext T; simp only [Set.mem_ofPred_eq, abs_le]

/-- Primer 5, korak 2: M je presek pasov −1 ≤ x < 3 in −2 ≤ y ≤ 2, to je pravokotnik [−1, 3) × [−2, 2].
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-korak2
besedilo: »Prvi pogoj da navpični pas med $x = -1$ in $x = 3$, drugi vodoravni pas med $y = -2$ in $y = 2$. Presek je pravokotnik.« -/
theorem p5_korak2 : {T : ℝ × ℝ | M T.1 T.2} = {T | -1 ≤ T.1 ∧ T.1 < 3} ∩ {T | -2 ≤ T.2 ∧ T.2 ≤ 2} ∧
    {T : ℝ × ℝ | M T.1 T.2} = Set.Ico (-1) 3 ×ˢ Set.Icc (-2) 2 := by constructor <;> ext ⟨x, y⟩ <;> simp [M, abs_le, and_assoc]

/-- Primer 5, koraki 1–6: |y| ≤ 2 ⇔ −2 ≤ y ≤ 2; M je pravokotnik [−1, 3) × [−2, 2]; (3, 2), (3, −2) in A(3, 0)
niso v M, B(−1, −2) je (|−2| = 2 ≤ 2), C(1, 3) ni (|3| = 3 > 2).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer5
besedilo: »Odgovor: $M$ je pravokotnik na sliki brez desnega roba; $B \in M$, $A \notin M$, $C \notin M$« -/
theorem p5 (x y : ℝ) : (|y| ≤ 2 ↔ -2 ≤ y ∧ y ≤ 2) ∧ (M x y ↔ (x, y) ∈ Set.Ico (-1:ℝ) 3 ×ˢ Set.Icc (-2:ℝ) 2) ∧
    ¬ M 3 2 ∧ ¬ M 3 (-2) ∧ ¬ M 3 0 ∧ M (-1) (-2) ∧ ¬ M 1 3 := by
  refine ⟨abs_le, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [M, Set.mem_prod, Set.mem_Ico, Set.mem_Icc, abs_le, and_assoc]
  all_goals norm_num [M, abs_le]

/-- Primer 5, korak 7, RACUN: širina 3 − (−1) = 4, višina 2 − (−2) = 4, ploščina 4·4 = 16; mera množice M je
16, enako kot zaprtega pravokotnika (robovi ne vplivajo).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#primer5-ploscina
besedilo: »Ploščina: pravokotnik je širok $3 - (-1) = 4$ in visok $2 - (-2) = 4$, zato meri ploščina $4 \cdot 4 = 16$. Robovi so črte brez širine, zato na ploščino ne vplivajo.« -/
theorem p5_ploscina : (3:ℝ) - (-1) = 4 ∧ (2:ℝ) - (-2) = 4 ∧ ((3:ℝ) - (-1)) * (2 - (-2)) = 16 ∧
    volume (Set.Ico (-1:ℝ) 3 ×ˢ Set.Icc (-2:ℝ) 2) = 16 ∧
    volume (Set.Icc (-1:ℝ) 3 ×ˢ Set.Icc (-2:ℝ) 2) = 16 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico, Real.volume_Icc,
      ← ENNReal.ofReal_mul (by norm_num)]
    norm_num
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
      ← ENNReal.ofReal_mul (by norm_num)]
    norm_num

/-- Primer 5, korak 3: daljice x = −1 (−2 ≤ y ≤ 2) ter y = −2 in y = 2 (−1 ≤ x < 3) so v M, noben (3, y) ni, zato tudi oglišči (3, 2) in (3, −2) nista.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-robovi
besedilo: »Robovi: $x = -1$, $y = -2$ in $y = 2$ spadajo zraven (polna črta), $x = 3$ ne (črtkana). Oglišči $(3, 2)$ in $(3, -2)$ zato nista v $M$.« -/
theorem p5_robovi : (∀ y ∈ Set.Icc (-2:ℝ) 2, M (-1) y) ∧ (∀ x ∈ Set.Ico (-1:ℝ) 3, M x (-2) ∧ M x 2) ∧ (∀ y, ¬ M 3 y) ∧ ¬ M 3 2 ∧ ¬ M 3 (-2) := by
  have h : ∀ y, ¬ M 3 y := fun y hy => lt_irrefl _ hy.2.1
  refine ⟨fun y hy => ⟨le_rfl, by norm_num, abs_le.mpr hy⟩, fun x hx => ⟨⟨hx.1, hx.2, ?_⟩, ⟨hx.1, hx.2, ?_⟩⟩, h, h 2, h (-2)⟩ <;>
    norm_num
/-- Predpostavke trditve `p5_robovi` se dajo izpolniti (točki (−1, 0) in (0, ±2)). -/
example := p5_robovi.1 0 (by norm_num)
example := p5_robovi.2.1 0 (by norm_num)

/-- Primer 5, korak 4: 3 < 3 ne velja, zato A(3, 0) ni v M, je pa na robu (v topološki meji) pravokotnika.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-a
besedilo: »Točka $A(3, 0)$: $3 < 3$ ne velja, zato $A \notin M$, čeprav leži na robu pravokotnika.« -/
theorem p5_a : ¬ (3:ℝ) < 3 ∧ ((3:ℝ), (0:ℝ)) ∉ {T : ℝ × ℝ | M T.1 T.2} ∧ ((3:ℝ), (0:ℝ)) ∈ frontier {T : ℝ × ℝ | M T.1 T.2} := by
  refine ⟨lt_irrefl _, fun h => p5_robovi.2.2.1 0 h, ?_⟩
  rw [p5_korak2.2, frontier, closure_prod_eq, interior_prod_eq, closure_Ico (by norm_num), interior_Ico, closure_Icc, interior_Icc]
  constructor
  · constructor <;> constructor <;> norm_num
  · intro h; exact lt_irrefl _ h.1.2

/-- Primer 5, korak 5: za B(−1, −2) veljata oba pogoja (−1 ≤ −1 < 3, |−2| = 2 ≤ 2), zato je v M.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-b
besedilo: »Točka $B(-1, -2)$: $-1 \le -1 < 3$ in $|-2| = 2 \le 2$, oba pogoja veljata, zato $B \in M$.« -/
theorem p5_b : ((-1:ℝ) ≤ -1 ∧ (-1:ℝ) < 3) ∧ (|(-2:ℝ)| = 2 ∧ |(-2:ℝ)| ≤ 2) ∧ ((-1:ℝ), (-2:ℝ)) ∈ {T : ℝ × ℝ | M T.1 T.2} := by
  refine ⟨by norm_num, by norm_num, ?_⟩; change M (-1) (-2); exact (p5 0 0).2.2.2.2.2.1

/-- Primer 5, korak 6: za C(1, 3) je |3| = 3 > 2, zato C ni v M (pogoj za x pa velja).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#p5-c
besedilo: »Točka $C(1, 3)$: $|3| = 3 > 2$, zato $C \notin M$.« -/
theorem p5_c : |(3:ℝ)| = 3 ∧ (3:ℝ) > 2 ∧ ((1:ℝ), (3:ℝ)) ∉ {T : ℝ × ℝ | M T.1 T.2} ∧ ((-1:ℝ) ≤ 1 ∧ (1:ℝ) < 3) :=
  ⟨by norm_num, by norm_num, fun h => (p5 0 0).2.2.2.2.2.2 h, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: vodoravni premik od A(−2, 1) do B(4, 9) je 4 − (−2) = 6; 4 − 2 = 2 ne pripelje iz A do B.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#napaka-minus
besedilo: »Pri $A(-2, 1)$ in $B(4, 9)$ nekdo računa $4 - 2 = 2$. Pravilno je $4 - (-2) = 6$« -/
theorem napaka_minus : (4:ℝ) - 2 = 2 ∧ (-2:ℝ) + 2 ≠ 4 ∧ (4:ℝ) - (-2) = 6 ∧ (-2:ℝ) + (4 - (-2)) = 4 := by norm_num

/-- Pogoste napake 2, Na sliki: razdalja ni vsota katet (4 + 3 = 7 ≠ 5); razdalja je krajša od poti po
kvadratkih, razen če ležita točki na isti vodoravnici ali navpičnici.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#napaka-vsota
besedilo: »Razdalja je vedno krajša od poti po kvadratkih, razen če ležita točki na isti vodoravnici ali navpičnici.« -/
theorem napaka_vsota (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : (4:ℝ) + 3 ≠ 5 ∧ √(a ^ 2 + b ^ 2) < |a| + |b| ∧
    √(a ^ 2 + 0 ^ 2) = |a| + |0| := by
  refine ⟨by norm_num, ?_, ?_⟩
  · rw [Real.sqrt_lt' (by positivity)]
    have h1 : 0 < |a| := abs_pos.mpr ha
    have h2 : 0 < |b| := abs_pos.mpr hb
    nlinarith [sq_abs a, sq_abs b, mul_pos h1 h2]
  · simp [Real.sqrt_sq_eq_abs]

/-- Predpostavki `napaka_vsota` se dasta izpolniti (a = 4, b = 3). -/
example := napaka_vsota 4 3 (by norm_num) (by norm_num)

/-- Pogoste napake 3: (x_B − x_A)/2 ni koordinata sredine: za 2 in 8 je (8 − 2)/2 = 3 ≠ 5.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#napaka-sredina
besedilo: »$\dfrac{x_B - x_A}{2}$ je polovica dolžine v smeri $x$, ne koordinata sredine.« -/
theorem napaka_sredina : ((8:ℝ) - 2) / 2 = 3 ∧ (3:ℝ) ≠ (2 + 8) / 2 := by norm_num

/-- Pogoste napake 5: (3, −2) in (−2, 3) sta različni točki.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#napaka-zamenjane
besedilo: »Točka $(-2, 3)$ je povsem druga točka.« -/
theorem napaka_zamenjane : ((3:ℝ), (-2:ℝ)) ≠ ((-2:ℝ), (3:ℝ)) := by
  intro h; have := congrArg Prod.fst h; norm_num at this

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: kateti med A in B merita |x_B − x_A| (do točke (x_B, y_A)) in |y_B − y_A|, zanju in za d velja Pitagorov izrek.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#povzetek-pitagora
besedilo: »**Razdalja** $d = d(A, B)$ (Pitagorov izrek za kateti $|x_B - x_A|$ in $|y_B - y_A|$):« -/
theorem povzetek_pitagora (xA yA xB yB : ℝ) : d xA yA xB yA = |xB - xA| ∧ d xB yA xB yB = |yB - yA| ∧
    d xA yA xB yB ^ 2 = |xB - xA| ^ 2 + |yB - yA| ^ 2 := by
  refine ⟨(razdalja_ob_osi xA xB yA).1, preveri_navpicnica.1 xB yA yB, ?_⟩; rw [d, Real.sq_sqrt (by positivity), sq_abs, sq_abs]

/-- Povzetek: obrazec za razdaljo je evklidska razdalja točk (x_A, y_A), (x_B, y_B); je nenegativna in enaka 0 samo pri A = B.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#povzetek-razdalja
besedilo: »$$d = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$$« -/
theorem povzetek_razdalja (xA yA xB yB : ℝ) : dist (!₂[xA, yA] : EuclideanSpace ℝ (Fin 2)) !₂[xB, yB] = √((xB - xA) ^ 2 + (yB - yA) ^ 2) ∧
    (√((xB - xA) ^ 2 + (yB - yA) ^ 2) = 0 ↔ xA = xB ∧ yA = yB) := by
  refine ⟨(razdalja xA yA xB yB).2, ?_⟩
  rw [Real.sqrt_eq_zero (by positivity), add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _), sq_eq_zero_iff,
    sq_eq_zero_iff, sub_eq_zero, sub_eq_zero]
  exact and_congr eq_comm eq_comm

/-- Povzetek, Ponovitev, Ustno 3: S = ½|u₁v₂ − u₂v₁| za premika u od A do B in v od A do C.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#povzetek-ploscina
besedilo: »$S = \frac{1}{2}|u_1 v_2 - u_2 v_1|$« -/
theorem povzetek_ploscina (A B C u v : ℝ × ℝ) (hu : A + u = B) (hv : A + v = C) :
    pl (lik {A, B, C}) = 1 / 2 * |u.1 * v.2 - u.2 * v.1| := by subst hu hv; exact ploscina_obrazec A.1 A.2 u.1 u.2 v.1 v.2
/-- Predpostavki trditve `povzetek_ploscina` se dasta izpolniti (A(1, 1), u = (5, 1), v = (2, 4)). -/
example := povzetek_ploscina (1, 1) (6, 2) (3, 5) (5, 1) (2, 4) (by norm_num) (by norm_num)

/-- Povzetek: x ≥ a je polravnina (premica x = a in vse desno od nje), |y| < b je pas −b < y < b.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#povzetek-mnozice
besedilo: »$x \ge a$ je polravnina, $|y| < b$ je pas $-b < y < b$.« -/
theorem povzetek_mnozice (a b : ℝ) : {T : ℝ × ℝ | T.1 ≥ a} = {T | T.1 = a} ∪ {T | T.1 > a} ∧ {T : ℝ × ℝ | |T.2| < b} = {T | -b < T.2 ∧ T.2 < b} := by
  refine ⟨?_, by ext T; simp only [Set.mem_ofPred_eq, abs_lt]⟩; ext ⟨x, y⟩; simp only [Set.mem_ofPred_eq, Set.mem_union, ge_iff_le, gt_iff_lt]
  rw [le_iff_eq_or_lt, eq_comm]

/-- Ponovitev: iz A in razpolovišča S dobimo edino krajišče B(2x_S − x_A, 2y_S − y_A).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ponovitev-krajisce
besedilo: »$x_B = 2x_S - x_A$, $y_B = 2y_S - y_A$« -/
theorem ponovitev_krajisce (xA yA xS yS : ℝ) (B : ℝ × ℝ) :
    midpoint ℝ (xA, yA) B = (xS, yS) ↔ B = (2 * xS - xA, 2 * yS - yA) := by rw [show B = (B.1, B.2) from rfl, sredina_iff, Prod.mk.injEq]

/-- Ponovitev: ploščina trikotnika z oglišči A, B, C je 0 natanko tedaj, ko so točke kolinearne (na isti premici).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ponovitev-kolinearne
besedilo: »$S = 0$: točke so kolinearne« -/
theorem ponovitev_kolinearne (A B C : ℝ × ℝ) : pl (lik {A, B, C}) = 0 ↔ Collinear ℝ {A, B, C} := by
  rw [pl_trik, div_eq_zero_iff, or_iff_left two_ne_zero, abs_eq_zero, collinear_iff_of_mem (p₀ := A) (by simp)]; constructor
  · intro h
    by_cases hAB : A = B
    · refine ⟨C - A, ?_⟩; rintro p (rfl | rfl | rfl)
      · exact ⟨0, by simp⟩
      · exact ⟨0, by simp [hAB]⟩
      · exact ⟨1, by simp⟩
    · refine ⟨B - A, ?_⟩; have hC : ∃ t : ℝ, C.1 = A.1 + t * (B.1 - A.1) ∧ C.2 = A.2 + t * (B.2 - A.2) := by
        refine (kolinearne A.1 A.2 B.1 B.2 C.1 C.2 ?_).mp ?_
        · by_contra hc; push Not at hc; exact hAB (Prod.ext hc.1 hc.2)
        · rw [ploscina, show (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1) = 0 by linarith]; simp
      obtain ⟨t, h1, h2⟩ := hC
      rintro p (rfl | rfl | rfl)
      · exact ⟨0, by simp⟩
      · exact ⟨1, by simp⟩
      · exact ⟨t, Prod.ext (by simp [h1, add_comm]) (by simp [h2, add_comm])⟩
  · rintro ⟨w, h⟩; obtain ⟨r, hr⟩ := h B (by simp)
    obtain ⟨s, hs⟩ := h C (by simp)
    rw [hr, hs]; simp only [vadd_eq_add, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- Ponovitev, Pazi na 1, Preveri se 3: vodoravna daljica od x = −2 do x = 4 meri 4 − (−2) = 6, ne 2.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#pazi-minus
besedilo: »$4 - (-2) = 6$, ne $2$« -/
theorem pazi_minus (y : ℝ) : d (-2) y 4 y = 4 - (-2) ∧ (4:ℝ) - (-2) = 6 ∧ d (-2) y 4 y ≠ 2 := by
  have h : d (-2) y 4 y = 4 - (-2) := by rw [(razdalja_ob_osi (-2) 4 y).1]; norm_num [abs_of_pos]
  exact ⟨h, by norm_num, by rw [h]; norm_num⟩

/-! ## Za maturo -/

/-- Naloga 1, korak 1: točki A(2, −1) in B(x_B, 5) sta 10 enot narazen natanko tedaj, ko je √((x_B − 2)² + (5 − (−1))²) = 10.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m1-enacba
besedilo: »Po formuli za razdaljo: $\sqrt{(x_B - 2)^2 + (5 - (-1))^2} = 10$.« -/
theorem m1_enacba (x : ℝ) : dist (!₂[2, -1] : EuclideanSpace ℝ (Fin 2)) !₂[x, 5] = 10 ↔
    √((x - 2) ^ 2 + (5 - (-1)) ^ 2) = 10 := by rw [(razdalja 2 (-1) x 5).2]

/-- Naloga 1, korak 2: kvadriranje je tu enakovredno (10 ≥ 0): (x_B − 2)² + 36 = 100, torej (x_B − 2)² = 64.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m1-kvadrat
besedilo: »Kvadriramo: $(x_B - 2)^2 + 36 = 100$, zato je $(x_B - 2)^2 = 64$.« -/
theorem m1_kvadrat (x : ℝ) : (√((x - 2) ^ 2 + (5 - (-1)) ^ 2) = 10 ↔ (x - 2) ^ 2 + 36 = 100) ∧ ((x - 2) ^ 2 + 36 = 100 ↔ (x - 2) ^ 2 = 64) := by
  refine ⟨(d_iff 2 (-1) x 5 10 (by norm_num)).trans (by norm_num), ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Naloga 1, RACUN: √((x_B − 2)² + (5 − (−1))²) = 10 ⇔ (x_B − 2)² + 36 = 100 ⇔ (x_B − 2)² = 64 (100 − 36 = 64)
⇔ x_B = 10 ali x_B = −6.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#naloga1
besedilo: »Odgovor: $x_B = 10$ ali $x_B = -6$, torej $B(10, 5)$ ali $B(-6, 5)$.« -/
theorem m1 (x : ℝ) : (d 2 (-1) x 5 = 10 ↔ (x - 2) ^ 2 + 36 = 100) ∧ ((x - 2) ^ 2 + 36 = 100 ↔ (x - 2) ^ 2 = 64) ∧
    ((x - 2) ^ 2 = 64 ↔ x = 10 ∨ x = -6) ∧ (100:ℝ) - 36 = 64 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, by norm_num⟩
  · unfold d
    rw [show ((5:ℝ) - (-1)) ^ 2 = 36 by norm_num, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]
    constructor <;> intro h <;> linarith
  · constructor
    · intro h
      have : (x - 10) * (x + 6) = 0 := by linear_combination h
      rcases mul_eq_zero.mp this with h0 | h0
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> norm_num

/-- Naloga 1, korak 3: (x_B − 2)² = 64 pomeni x_B − 2 = 8 ali x_B − 2 = −8, torej x_B = 10 ali x_B = −6.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m1-resitvi
besedilo: »$x_B - 2 = 8$ ali $x_B - 2 = -8$, torej $x_B = 10$ ali $x_B = -6$.« -/
theorem m1_resitvi (x : ℝ) : ((x - 2) ^ 2 = 64 ↔ x - 2 = 8 ∨ x - 2 = -8) ∧ (x - 2 = 8 ↔ x = 10) ∧ (x - 2 = -8 ↔ x = -6) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [show (64:ℝ) = 8 ^ 2 by norm_num]; exact sq_eq_sq_iff_eq_or_eq_neg

/-- Naloga 2 a), korak 1: d(A, B) = √((7 − (−1))² + (3 − (−3))²) = √(64 + 36) = √100 = 10.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-dolzina
besedilo: »$d(A, B) = \sqrt{(7 - (-1))^2 + (3 - (-3))^2} = \sqrt{64 + 36} = \sqrt{100} = 10$.« -/
theorem m2_dolzina : d (-1) (-3) 7 3 = √((7 - (-1)) ^ 2 + (3 - (-3)) ^ 2) ∧
    √((7 - (-1)) ^ 2 + (3 - (-3)) ^ 2 : ℝ) = √(64 + 36) ∧ √(64 + 36 : ℝ) = √100 ∧ √(100:ℝ) = 10 := ⟨rfl, by norm_num, by norm_num, p1_razdalja.2.2⟩

/-- Naloga 2 a), korak 2: razpolovišče daljice od A(−1, −3) do B(7, 3) je (3, 0).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-sredina
besedilo: »$S_{AB}\left(\dfrac{-1 + 7}{2}, \dfrac{-3 + 3}{2}\right) = S_{AB}(3, 0)$.« -/
theorem m2_sredina : midpoint ℝ ((-1:ℝ), (-3:ℝ)) (7, 3) = ((-1 + 7) / 2, (-3 + 3) / 2) ∧
    ((((-1:ℝ) + 7) / 2, ((-3:ℝ) + 3) / 2) : ℝ × ℝ) = (3, 0) := ⟨sredina _ _ _ _, by norm_num⟩

/-- Naloga 2 b), korak 1: d(A, C) = √((−3 − (−1))² + (8 − (−3))²) = √(4 + 121) = √125 = 5√5.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-ac
besedilo: »$d(A, C) = \sqrt{(-3 - (-1))^2 + (8 - (-3))^2} = \sqrt{4 + 121} = \sqrt{125} = 5\sqrt{5}$.« -/
theorem m2_ac : d (-1) (-3) (-3) 8 = √((-3 - (-1)) ^ 2 + (8 - (-3)) ^ 2) ∧
    √((-3 - (-1)) ^ 2 + (8 - (-3)) ^ 2 : ℝ) = √(4 + 121) ∧ √(4 + 121 : ℝ) = √125 ∧ √(125:ℝ) = 5 * √5 := by
  refine ⟨rfl, by norm_num, by norm_num, ?_⟩; rw [show (125:ℝ) = 5 ^ 2 * 5 by norm_num, Real.sqrt_mul (by norm_num), koren_kvadrata 5 (by norm_num)]

/-- Naloga 2 b), korak 2: d(B, C) = √((−3 − 7)² + (8 − 3)²) = √(100 + 25) = √125 = 5√5 = d(A, C), osnovnica AB pa ni enako dolga.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-bc
besedilo: »$d(B, C) = \sqrt{(-3 - 7)^2 + (8 - 3)^2} = \sqrt{100 + 25} = \sqrt{125} = 5\sqrt{5}$. Kraka $AC$ in $BC$ sta enako dolga, zato je trikotnik enakokrak z osnovnico $AB$.« -/
theorem m2_bc : d 7 3 (-3) 8 = √((-3 - 7) ^ 2 + (8 - 3) ^ 2) ∧ √((-3 - 7) ^ 2 + (8 - 3) ^ 2 : ℝ) = √(100 + 25) ∧
    √(100 + 25 : ℝ) = √125 ∧ √(125:ℝ) = 5 * √5 ∧ d (-1) (-3) (-3) 8 = d 7 3 (-3) 8 ∧ d (-1) (-3) 7 3 ≠ d 7 3 (-3) 8 := by
  refine ⟨rfl, by norm_num, by norm_num, m2_ac.2.2.2, by unfold d; norm_num, ?_⟩; unfold d
  rw [Ne, Real.sqrt_inj (by positivity) (by positivity)]; norm_num

/-- Naloga 2 a), RACUN: d(A, B) = √((7 − (−1))² + (3 − (−3))²) = √(64 + 36) = √100 = 10, S_AB((−1 + 7)/2, (−3 + 3)/2)
= (3, 0).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#naloga2a
besedilo: »$d(A, B) = \sqrt{(7 - (-1))^2 + (3 - (-3))^2} = \sqrt{64 + 36} = \sqrt{100} = 10$. 2. a) $S_{AB}\left(\dfrac{-1 + 7}{2}, \dfrac{-3 + 3}{2}\right) = S_{AB}(3, 0)$.« -/
theorem m2_a : d (-1) (-3) 7 3 = √(64 + 36) ∧ √(64 + 36 : ℝ) = √100 ∧ √(100:ℝ) = 10 ∧
    ((-1:ℝ) + 7) / 2 = 3 ∧ ((-3:ℝ) + 3) / 2 = 0 := by
  refine ⟨by unfold d; norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [show (100:ℝ) = 10 ^ 2 by norm_num, koren_kvadrata 10 (by norm_num)]

/-- Naloga 2 b), RACUN: d(A, C) = √(4 + 121) = √125 = 5√5 in d(B, C) = √(100 + 25) = √125 = 5√5, kraka sta enaka.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#naloga2b
besedilo: »$d(A, C) = \sqrt{(-3 - (-1))^2 + (8 - (-3))^2} = \sqrt{4 + 121} = \sqrt{125} = 5\sqrt{5}$. 4. b) $d(B, C) = \sqrt{(-3 - 7)^2 + (8 - 3)^2} = \sqrt{100 + 25} = \sqrt{125} = 5\sqrt{5}$. Kraka $AC$ in $BC$ sta enako dolga, zato je trikotnik enakokrak z osnovnico $AB$.« -/
theorem m2_b : d (-1) (-3) (-3) 8 = √(4 + 121) ∧ d 7 3 (-3) 8 = √(100 + 25) ∧ √(4 + 121 : ℝ) = √125 ∧
    √(100 + 25 : ℝ) = √125 ∧ √(125:ℝ) = 5 * √5 ∧ d (-1) (-3) (-3) 8 = d 7 3 (-3) 8 := by
  have h5 : √(125:ℝ) = 5 * √5 := by
    rw [show (125:ℝ) = 5 ^ 2 * 5 by norm_num, Real.sqrt_mul (by norm_num), koren_kvadrata 5 (by norm_num)]
  refine ⟨by unfold d; norm_num, by unfold d; norm_num, by norm_num, by norm_num, h5, ?_⟩
  unfold d; norm_num

/-- Naloga 2 c), RACUN: u = (8, 6), v = (−2, 11), S = ½|8·11 − 6·(−2)| = ½|88 + 12| = 50; višina 2S/d(A, B) =
100/10 = 10; d(C, S_AB) = √(36 + 64) = 10 in CS_AB ⊥ AB ((6, −8)·(8, 6) = 0), višina pade v razpolovišče.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#naloga2c
besedilo: »ploščina je $50$ kvadratnih enot, višina na $AB$ meri $10$ enot.« -/
theorem m2_c : ploscina (-1) (-3) 7 3 (-3) 8 = 50 ∧ (1 / 2 : ℝ) * |88 + 12| = 50 ∧ (2:ℝ) * 50 / 10 = 10 ∧
    d (-3) 8 3 0 = 10 ∧ ((3:ℝ) - (-3)) * (7 - (-1)) + (0 - 8) * (3 - (-3)) = 0 := by
  refine ⟨?_, by norm_num [abs_of_pos], by norm_num, ?_, by norm_num⟩
  · unfold ploscina; norm_num [abs_of_pos]
  · rw [d, show ((3:ℝ) - (-3)) ^ 2 + (0 - 8) ^ 2 = 10 ^ 2 by norm_num, koren_kvadrata 10 (by norm_num)]

/-! ## Preveri se -/

/-- Naloga 2 c), korak 1: iz A sta premika do B in C natanko (8, 6) in (−2, 11); ploščina (mera) je ½|8·11 − 6·(−2)| = ½|88 + 12| = 50.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-ploscina
besedilo: »Premik od $A$ do $B$: $u_1 = 8$, $u_2 = 6$; premik od $A$ do $C$: $v_1 = -2$, $v_2 = 11$. Ploščina je $S = \dfrac{1}{2}\,|8 \cdot 11 - 6 \cdot (-2)| = \dfrac{1}{2} \cdot |88 + 12| = 50$.« -/
theorem m2_ploscina (u v : ℝ × ℝ) : (((-1:ℝ), (-3:ℝ)) + u = (7, 3) ↔ u = (8, 6)) ∧ (((-1:ℝ), (-3:ℝ)) + v = (-3, 8) ↔ v = (-2, 11)) ∧
    pl (lik {((-1:ℝ), (-3:ℝ)), (7, 3), (-3, 8)}) = 1 / 2 * |8 * 11 - 6 * (-2)| ∧
    (1 / 2 : ℝ) * |8 * 11 - 6 * (-2)| = 1 / 2 * |88 + 12| ∧ (1 / 2 : ℝ) * |88 + 12| = 50 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num [abs_of_pos]⟩
  · rw [show u = (u.1, u.2) from rfl, premik_u, Prod.mk.injEq]; norm_num
  · rw [show v = (v.1, v.2) from rfl, premik_u, Prod.mk.injEq]; norm_num
  · rw [pl_ploscina, ploscina]; norm_num

/-- Naloga 2 c), korak 2: višina v, za katero je ploščina polovica produkta osnovnice d(A, B) in v, je natanko 2S/d(A, B) = 100/10 = 10.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-visina
besedilo: »Ploščina je polovica produkta osnovnice in višine, zato je višina na $AB$ enaka $\dfrac{2S}{d(A, B)} = \dfrac{100}{10} = 10$.« -/
theorem m2_visina (v : ℝ) : (pl (lik {((-1:ℝ), (-3:ℝ)), (7, 3), (-3, 8)}) = 1 / 2 * (d (-1) (-3) 7 3 * v) ↔
    v = 2 * pl (lik {((-1:ℝ), (-3:ℝ)), (7, 3), (-3, 8)}) / d (-1) (-3) 7 3) ∧
    2 * pl (lik {((-1:ℝ), (-3:ℝ)), (7, 3), (-3, 8)}) / d (-1) (-3) 7 3 = 100 / 10 ∧ (100:ℝ) / 10 = 10 := by
  have hS : pl (lik {((-1:ℝ), (-3:ℝ)), (7, 3), (-3, 8)}) = 50 := by rw [pl_ploscina]; exact m2_c.1
  have hd : d (-1) (-3) 7 3 = 10 := by rw [m2_dolzina.1, m2_dolzina.2.1, m2_dolzina.2.2.1, m2_dolzina.2.2.2]
  rw [hS, hd]; exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Naloga 2 c), preizkus: med točkami A + t(B − A) premice AB je C najbližja natanko razpolovišču (t = 1/2, točka (3, 0)), razdalja je √(36 + 64) = 10; tja torej pade višina.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#m2-preizkus
besedilo: »v enakokrakem trikotniku pade višina na osnovnico v njeno razpolovišče, in res je $d(C, S_{AB}) = \sqrt{(3 - (-3))^2 + (0 - 8)^2} = \sqrt{36 + 64} = 10$.« -/
theorem m2_preizkus : (∀ t : ℝ, 10 ≤ d (-3) 8 (-1 + t * (7 - (-1))) (-3 + t * (3 - (-3))) ∧
    (d (-3) 8 (-1 + t * (7 - (-1))) (-3 + t * (3 - (-3))) = 10 ↔ t = 1 / 2)) ∧
    d (-3) 8 3 0 = √((3 - (-3)) ^ 2 + (0 - 8) ^ 2) ∧ √((3 - (-3)) ^ 2 + (0 - 8) ^ 2 : ℝ) = √(36 + 64) ∧ √(36 + 64 : ℝ) = 10 := by
  refine ⟨fun t => ⟨?_, ?_⟩, rfl, by norm_num, by rw [p1_razdalja.2.1, p1_razdalja.2.2]⟩
  · rw [d]; apply Real.le_sqrt_of_sq_le; nlinarith [sq_nonneg (2 * t - 1)]
  · rw [d_iff _ _ _ _ _ (by norm_num)]; constructor
    · intro h; have : (2 * t - 1) ^ 2 = 0 := by linear_combination h / 25
      have := pow_eq_zero_iff two_ne_zero |>.mp this
      linarith
    · rintro rfl; norm_num

/-! ## Ustni vprašanji -/

/-- Ustno vprašanje 1: trikotnik A, (x_B, y_A), B ima pri (x_B, y_A) pravi kot, kateti |x_B − x_A| in |y_B − y_A|, zato je d² = |x_B − x_A|² + |y_B − y_A|² = (x_B − x_A)² + (y_B − y_A)² in d je koren te vsote.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ustno1
besedilo: »Iz točke $A$ gremo vodoravno do točke $(x_B, y_A)$ in nato navpično do $B$, tako nastane pravokotni trikotnik s hipotenuzo $AB$. Njegovi kateti merita $|x_B - x_A|$ in $|y_B - y_A|$. Po Pitagorovem izreku je $d(A, B)^2 = |x_B - x_A|^2 + |y_B - y_A|^2$, kvadrat absolutne vrednosti pa je enak kvadratu razlike. Zato je $d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$.« -/
theorem ustno1 (xA yA xB yB : ℝ) : EuclideanGeometry.angle (!₂[xA, yA] : EuclideanSpace ℝ (Fin 2)) !₂[xB, yA] !₂[xB, yB] = Real.pi / 2 ∧
    d xA yA xB yA = |xB - xA| ∧ d xB yA xB yB = |yB - yA| ∧ d xA yA xB yB ^ 2 = |xB - xA| ^ 2 + |yB - yA| ^ 2 ∧
    |xB - xA| ^ 2 = (xB - xA) ^ 2 ∧ |yB - yA| ^ 2 = (yB - yA) ^ 2 ∧ d xA yA xB yB = √((xB - xA) ^ 2 + (yB - yA) ^ 2) :=
  ⟨(razdalja xA yA xB yB).1, (povzetek_pitagora xA yA xB yB).1, (povzetek_pitagora xA yA xB yB).2.1,
    (povzetek_pitagora xA yA xB yB).2.2, sq_abs _, sq_abs _, rfl⟩

/-- Ustno vprašanje 3: točke A, B, C so na isti premici natanko tedaj, ko je ploščina 0, to je natanko tedaj, ko je u₁v₂ − u₂v₁ = 0.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#ustno3
besedilo: »Če točke ležijo na isti premici, se trikotnik splošči v daljico in ima ploščino $0$. Velja tudi obratno: ploščina je $0$ natanko tedaj, ko so točke kolinearne. Zato so točke na isti premici natanko tedaj, ko je $u_1 v_2 - u_2 v_1 = 0$.« -/
theorem ustno3 (A B C u v : ℝ × ℝ) (hu : A + u = B) (hv : A + v = C) :
    (Collinear ℝ {A, B, C} ↔ pl (lik {A, B, C}) = 0) ∧ (Collinear ℝ {A, B, C} ↔ u.1 * v.2 - u.2 * v.1 = 0) := by
  refine ⟨(ponovitev_kolinearne A B C).symm, ?_⟩; rw [← ponovitev_kolinearne, povzetek_ploscina A B C u v hu hv]; simp
/-- Predpostavki trditve `ustno3` se dasta izpolniti (A(−1, −1), B(1, 2), C(5, 8)). -/
example := ustno3 (-1, -1) (1, 2) (5, 8) (2, 3) (6, 9) (by norm_num) (by norm_num)

/-- Preveri se 1: A(−2, 3), B(4, 3) ležita na vodoravnici y = 3 > 0 (nad osjo x), dolžina |4 − (−2)| = 6
(ne 2).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri1
besedilo: »Obe točki imata $y = 3$, zato ležita na vodoravnici nad osjo $x$. Dolžina je $|4 - (-2)| = 6$.« -/
theorem preveri_1 : d (-2) 3 4 3 = 6 ∧ (0:ℝ) < 3 ∧ (4:ℝ) + (-2) ≠ 6 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [(razdalja_ob_osi (-2) 4 3).1]; norm_num [abs_of_pos]

/-- Preveri se 1: 4 + (−2) = 2 ni dolžina; dolžina daljice od A(−2, 3) do B(4, 3) je 4 − (−2) = 6.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri1-razlika
besedilo: »To je $4 + (-2)$. Dolžina je razlika: $4 - (-2) = 6$.« -/
theorem preveri1_razlika : (4:ℝ) + (-2) = 2 ∧ d (-2) 3 4 3 = 4 - (-2) ∧ (4:ℝ) - (-2) = 6 := ⟨by norm_num, (pazi_minus 3).1, by norm_num⟩

/-- Preveri se 1: vse točke daljice od A(−2, 3) do B(4, 3) imajo drugo koordinato 3 > 0, zato je daljica nad osjo x.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri1-nad-osjo
besedilo: »Druga koordinata je $3 > 0$, zato je daljica nad osjo $x$.« -/
theorem preveri1_nad_osjo : ∀ T ∈ segment ℝ ((-2:ℝ), (3:ℝ)) (4, 3), T.2 = 3 ∧ T.2 > 0 := by
  rintro T ⟨a, b, _, _, hab, rfl⟩; have h : (a • ((-2:ℝ), (3:ℝ)) + b • ((4:ℝ), (3:ℝ))).2 = 3 := by simp; linear_combination 3 * hab
  exact ⟨h, by rw [h]; norm_num⟩
/-- Predpostavka trditve `preveri1_nad_osjo` se da izpolniti (krajišče A). -/
example := preveri1_nad_osjo (-2, 3) (left_mem_segment ℝ _ _)

/-- Preveri se 2: d(O, T(7, 7)) = √98 ≈ 9,9, najbližje celo število je 10 (|√98 − 10| < ½, √98 < 10); ne 7, 14
ali 49.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri2
besedilo: »$d = \sqrt{49 + 49} = \sqrt{98} \approx 9{,}9$, kar je skoraj $10$. Ker je $\sqrt{100} = 10$, je razdalja malo manj kot $10$.« -/
theorem preveri_2 : d 0 0 7 7 = √98 ∧ |√(98:ℝ) - 10| < 1 / 2 ∧ √(98:ℝ) < 10 ∧ |√(98:ℝ) - 9.9| < 0.05 ∧
    1 / 2 < |√(98:ℝ) - 7| ∧ 1 / 2 < |√(98:ℝ) - 14| := by
  have h1 : (9.895:ℝ) < √98 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : √98 < (9.9:ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by unfold d; norm_num, ?_, by linarith, ?_, ?_, ?_⟩
  · rw [abs_sub_lt_iff]; constructor <;> linarith
  · rw [abs_sub_lt_iff]; constructor <;> linarith
  · rw [abs_of_pos (by linarith)]; linarith
  · rw [abs_of_neg (by linarith)]; linarith

/-- Preveri se 4: iz S_AB(1, −2) in A(−3, 4): x_B = 2·1 − (−3) = 5, y_B = 2·(−2) − 4 = −8; preizkus
(−3 + 5)/2 = 1, (4 + (−8))/2 = −2; (−1, 1), (4, −6), (−1, 0) niso B.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri4
besedilo: »$x_B = 2 \cdot 1 - (-3) = 5$ in $y_B = 2 \cdot (-2) - 4 = -8$. Preizkus: $\dfrac{-3 + 5}{2} = 1$ in $\dfrac{4 + (-8)}{2} = -2$.« -/
theorem preveri_4 : (2:ℝ) * 1 - (-3) = 5 ∧ (2:ℝ) * (-2) - 4 = -8 ∧ ((-3:ℝ) + 5) / 2 = 1 ∧
    ((4:ℝ) + (-8)) / 2 = -2 ∧ ((-3:ℝ) + (-1)) / 2 ≠ 1 ∧ ((-3:ℝ) + 4) / 2 ≠ 1 ∧ ((4:ℝ) + 0) / 2 ≠ -2 := by
  norm_num

/-- Preveri se 4, napačni odgovor (−1, 0): to je (2x_S + x_A, 2y_S + y_A); iz x_A + x_B = 2x_S sledi x_B = 2x_S − x_A, razpolovišče do (−1, 0) pa ni (1, −2).
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri4-pristeto
besedilo: »Računal si $2x_S + x_A$ in $2y_S + y_A$. Iz $x_A + x_B = 2x_S$ sledi $x_B = 2x_S - x_A$: točko $A$ odšteješ.« -/
theorem preveri4_pristeto (xA xB xS : ℝ) : (xA + xB = 2 * xS ↔ xB = 2 * xS - xA) ∧
    ((2:ℝ) * 1 + (-3) = -1 ∧ (2:ℝ) * (-2) + 4 = 0) ∧ midpoint ℝ ((-3:ℝ), (4:ℝ)) (-1, 0) ≠ (1, -2) ∧ midpoint ℝ ((-3:ℝ), (4:ℝ)) (5, -8) = (1, -2) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_, ?_⟩
  · rw [Ne, sredina_iff]; norm_num
  · rw [sredina_iff]; norm_num

/-- Preveri se 5: A(−1, −1), B(1, 2), C(5, 8): u = (2, 3), v = (6, 9), S = ½|2·9 − 3·6| = 0, točke so kolinearne
(C = A + 3·(B − A)); ½·2·9 = 9 ni ploščina; A je v III. kvadrantu.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri5
besedilo: »$u_1 = 2$, $u_2 = 3$, $v_1 = 6$, $v_2 = 9$; $S = \frac{1}{2}|2 \cdot 9 - 3 \cdot 6| = 0$. Točke so kolinearne« -/
theorem preveri_5 : ploscina (-1) (-1) 1 2 5 8 = 0 ∧
    ((5:ℝ) = -1 + 3 * (1 - (-1)) ∧ (8:ℝ) = -1 + 3 * (2 - (-1))) ∧ (1 / 2 : ℝ) * 2 * 9 = 9 ∧
    kvadrant 3 (-1) (-1) := by
  refine ⟨by unfold ploscina; norm_num, by norm_num, by norm_num,
    Or.inr (Or.inr (Or.inl ⟨rfl, by norm_num, by norm_num⟩))⟩

/-- Preveri se 5, napačni odgovor 9: ½·u₁v₂ = ½·2·9 = 9 izpusti u₂v₁ = 3·6; prava ploščina je 0.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri5-brez-odstetega
besedilo: »To dobiš, če izračunaš samo $\frac{1}{2} u_1 v_2 = \frac{1}{2} \cdot 2 \cdot 9$ in pozabiš odšteti $u_2 v_1 = 3 \cdot 6$.« -/
theorem preveri5_brez_odstetega : (1 / 2 : ℝ) * 2 * 9 = 9 ∧ (1 / 2 : ℝ) * |2 * 9 - 3 * 6| = 0 ∧
    pl (lik {((-1:ℝ), (-1:ℝ)), (1, 2), (5, 8)}) = 0 ∧ Collinear ℝ {((-1:ℝ), (-1:ℝ)), (1, 2), (5, 8)} := by
  have h : pl (lik {((-1:ℝ), (-1:ℝ)), (1, 2), (5, 8)}) = 0 := by rw [pl_ploscina]; exact preveri_5.1
  exact ⟨by norm_num, by norm_num, h, (ponovitev_kolinearne _ _ _).mp h⟩

/-- Preveri se 6: točke (−2, y) niso v množici −2 < x ≤ 1, točke (1, y) so; pri »ali« (x > −2 ali x ≤ 1) je to
vsaka točka ravnine.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri6
besedilo: »Levi rob je črtkan ($x > -2$), desni poln ($x \le 1$).« -/
theorem preveri_6 (x : ℝ) : ¬ ((-2:ℝ) < -2 ∧ (-2:ℝ) ≤ 1) ∧ ((-2:ℝ) < 1 ∧ (1:ℝ) ≤ 1) ∧ (x > -2 ∨ x ≤ 1) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rcases le_or_gt x 1 with h | h
  · right; exact h
  · left; linarith

/-- Preveri se 6, zamenjana robova: v množici −2 < x ≤ 1 je premica x = 1, premica x = −2 pa ne; pri −2 ≤ x < 1 je ravno obratno.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri6-robova
besedilo: »Zamenjal si robova. Poln je desni rob $x = 1$, zato tam velja $\le$; levi rob je črtkan, zato $x > -2$.« -/
theorem preveri6_robova (y : ℝ) : ((1, y) ∈ {T : ℝ × ℝ | -2 < T.1 ∧ T.1 ≤ 1} ∧ (-2, y) ∉ {T : ℝ × ℝ | -2 < T.1 ∧ T.1 ≤ 1}) ∧
    ((1, y) ∉ {T : ℝ × ℝ | -2 ≤ T.1 ∧ T.1 < 1} ∧ (-2, y) ∈ {T : ℝ × ℝ | -2 ≤ T.1 ∧ T.1 < 1}) := by simp only [Set.mem_ofPred_eq]; norm_num

/-- Preveri se 7, RACUN: celoštevilske točke z −1 ≤ x < 3 in |y| < 2 so natanko x ∈ {−1, 0, 1, 2},
y ∈ {−1, 0, 1}; teh je 4·3 = 12.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri7
besedilo: »Za $x$ pridejo v poštev $-1$, $0$, $1$, $2$ (štiri vrednosti), za $y$ pa $-1$, $0$, $1$ (tri vrednosti). Vseh točk je $4 \cdot 3 = 12$.« -/
theorem preveri_7 : (∀ x y : ℤ, (-1 ≤ x ∧ x < 3 ∧ |y| < 2) ↔ (x, y) ∈ Finset.Ico (-1:ℤ) 3 ×ˢ Finset.Ioo (-2:ℤ) 2) ∧
    (Finset.Ico (-1:ℤ) 3 ×ˢ Finset.Ioo (-2:ℤ) 2).card = 12 ∧ (4:ℕ) * 3 = 12 := by
  refine ⟨fun x y => ?_, by decide, by norm_num⟩
  simp only [Finset.mem_product, Finset.mem_Ico, Finset.mem_Ioo, abs_lt]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨⟨h1, h2⟩, h3, h4⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩; exact ⟨h1, h2, h3, h4⟩

/-- Preveri se 7, napačni odgovor 25: toliko je celoštevilskih točk z vsemi robovi (−1 ≤ x ≤ 3, |y| ≤ 2); x = 3 in y = ±2 pogojem ne ustrezajo.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri7-vsi-robovi
besedilo: »Štel si vse robove: $x = 3$ ne spada zraven ($x < 3$), prav tako ne $y = \pm 2$ ($|y| < 2$).« -/
theorem preveri7_vsi_robovi : (Finset.Icc (-1:ℤ) 3 ×ˢ Finset.Icc (-2:ℤ) 2).card = 25 ∧ ¬ (3:ℤ) < 3 ∧ ¬ |(2:ℤ)| < 2 ∧ ¬ |(-2:ℤ)| < 2 := by decide

/-- Preveri se 7, napačni odgovor 20: toliko jih je, če štejemo tudi y = ±2; celi y z |y| < 2 so natanko −1, 0, 1.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri7-y
besedilo: »Štel si tudi $y = -2$ in $y = 2$. Pri $|y| < 2$ so dovoljeni le $y = -1, 0, 1$.« -/
theorem preveri7_y : (Finset.Ico (-1:ℤ) 3 ×ˢ Finset.Icc (-2:ℤ) 2).card = 20 ∧
    ∀ y : ℤ, |y| < 2 ↔ y = -1 ∨ y = 0 ∨ y = 1 := by refine ⟨by decide, fun y => ?_⟩; rw [abs_lt]; omega

/-- Preveri se 7, napačni odgovor 15: toliko jih je, če štejemo tudi x = 3; celi x z −1 ≤ x < 3 so natanko −1, 0, 1, 2.
trditev: MAT-SS-1/pravokotni-koordinatni-sistem-v-ravnini#preveri7-x
besedilo: »Štel si tudi $x = 3$, a pogoj je $x < 3$. Prva koordinata je lahko $-1$, $0$, $1$ ali $2$.« -/
theorem preveri7_x : (Finset.Icc (-1:ℤ) 3 ×ˢ Finset.Ioo (-2:ℤ) 2).card = 15 ∧ ∀ x : ℤ, (-1 ≤ x ∧ x < 3) ↔ x = -1 ∨ x = 0 ∨ x = 1 ∨ x = 2 := by
  refine ⟨by decide, fun x => ?_⟩
  omega

end Evklid.Lekcije.MAT_SS_1.PravokotniKoordinatniSistemVRavnini
