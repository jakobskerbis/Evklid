/-
vir: content/lessons/MAT-OS-6/simetrija.md
sha256: 3f48a2f34d17297f3c66dcd97ecdbad553a7aeb6c0cda5b07cd7cf479e7f95cd
Model: točke so v evklidskem prostoru `P` (»v ravnini«: `finrank ℝ V = 2`; zgledi, slika in obstoj presečišč lokov v ravnini ℂ).
Zrcaljenje čez os s je Mathlibovo `EuclideanGeometry.reflection s` (skrajšano `zrc s`), kjer je s premica (večina trditev velja
za vsak afin podprostor). `zrcalna_slika_iff` dokaže, da je to v ravnini za točko zunaj osi natanko definicija iz lekcije: os je
simetrala daljice AA'. Razdalja točke od osi je d = `Metric.infDist A s`. »Na drugi strani osi« je `SOppSide`. Slika: navpična os
je premica Re z = 5 v ℂ, točke so odčitane z mreže; smer obhoda je predznak `orient` (> 0: nasproti urinemu kazalcu), ploščina
je `volume` v ℂ, zasuk (z morebitnim premikom) je z ↦ uz + b, |u| = 1. Enote (cm, kvadratki, koraki) so izpuščene. V nalogah je »levo/desno od osi« izraženo kot nasprotna stran osi.
Ni v Leanu: zgodbe (ogledalo, majica, odbojka, izložba kot zgodba); risbe in simulacija; navodila za konstrukcijo; besedilo nalog;
število simetrijskih osi likov in črk (tabela, Povzetek, razvrščanje v »Preveri se«: zahteva klasifikacijo vseh premic, še ni
dokazano; dokazano je, da je pri krogu os vsaka premica skozi središče, da je diagonala kvadrata os in da diagonala pravokotnika z
različnima stranicama ni); »vogal štrli čez lik«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.Simetrija

open Real Module
open scoped Affine

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Zrcaljenje čez os s. -/
noncomputable def zrc (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] (A : P) : P :=
  EuclideanGeometry.reflection s A

/-- Velikost kota ∠AOB v stopinjah. -/
noncomputable def kot (A O B : P) : ℝ := EuclideanGeometry.angle A O B * 180 / π

/-! ## Osnovne lastnosti zrcaljenja -/

/-- Zrcaljenje ohranja razdalje.
pomozno -/
theorem zrc_dist (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A B : P) : dist (zrc s A) (zrc s B) = dist A B := (EuclideanGeometry.reflection s).dist_map A B

/-- Razpolovišče daljice AA' je na osi (nožišče pravokotnice).
pomozno -/
theorem zrc_razpolovisce (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) : midpoint ℝ A (zrc s A) ∈ s ∧ dist A (midpoint ℝ A (zrc s A)) = Metric.infDist A s := by
  have h : midpoint ℝ A (zrc s A) = EuclideanGeometry.orthogonalProjection s A := by
    rw [midpoint_eq_iff, zrc, EuclideanGeometry.reflection_apply', AffineEquiv.pointReflection_apply]
  rw [h]
  exact ⟨EuclideanGeometry.orthogonalProjection_mem A, 
    EuclideanGeometry.dist_orthogonalProjection_eq_infDist s A⟩

/-- Slika je od osi enako oddaljena kot točka: d' = d.
trditev: MAT-OS-6/simetrija#enaka-razdalja
besedilo: »Če je točka od osi oddaljena $d$, je njena slika od osi oddaljena $d' = d$. Razdalja med točko in sliko je dvakrat večja:« -/
theorem enaka_razdalja (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) : Metric.infDist (zrc s A) s = Metric.infDist A s ∧
    dist A (zrc s A) = 2 * Metric.infDist A s := by
  have hne : (s : Set P).Nonempty := Set.nonempty_coe_sort.mp ‹_›
  have key : ∀ X ∈ s, dist (zrc s A) X = dist A X := fun X hX => by
    rw [dist_comm _ X, dist_comm _ X]; exact EuclideanGeometry.dist_reflection_eq_of_mem s hX A
  refine ⟨le_antisymm ?_ ?_, ?_⟩
  · exact (Metric.le_infDist hne).mpr fun {X} hX => (Metric.infDist_le_dist_of_mem hX).trans (key X hX).le
  · exact (Metric.le_infDist hne).mpr fun {X} hX => (Metric.infDist_le_dist_of_mem hX).trans (key X hX).ge
  · have h := (zrc_razpolovisce s A).2
    rw [dist_left_midpoint, Real.norm_of_nonneg (by norm_num)] at h
    linarith

/-- |AA'| = 2d, kjer je d razdalja točke od osi.
trditev: MAT-OS-6/simetrija#dvakratna-razdalja
besedilo: »$$\lvert AA'\rvert = 2d$$« -/
theorem dvakratna_razdalja (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) (d : ℝ) (hd : Metric.infDist A s = d) : dist A (zrc s A) = 2 * d :=
  hd ▸ (enaka_razdalja s A).2

/-- Daljica AA' je pravokotna na os.
pomozno -/
theorem zrc_pravokotna (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) : ∀ v ∈ s.direction, inner ℝ (zrc s A -ᵥ A) v = 0 := by
  intro v hv
  have h : zrc s A -ᵥ A = (2 : ℝ) • ((EuclideanGeometry.orthogonalProjection s A : P) -ᵥ A) := by
    rw [zrc, EuclideanGeometry.reflection_apply', vadd_vsub_assoc, two_smul]
  rw [h, inner_smul_left, real_inner_comm,
    (Submodule.mem_orthogonal _ _).mp (EuclideanGeometry.orthogonalProjection_vsub_mem_direction_orthogonal s A) v hv,
    mul_zero]

/-- Točka zunaj osi in njena slika sta na nasprotnih straneh osi.
trditev: MAT-OS-6/simetrija#nasprotni-strani
besedilo: »Os mora razpoloviti daljico $AA'$, zato sta točka in slika na nasprotnih straneh.« -/
theorem nasprotni_strani (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} (hA : A ∉ s) : midpoint ℝ A (zrc s A) ∈ s ∧ s.SOppSide A (zrc s A) := by
  have hne : A ≠ zrc s A := fun h => hA ((EuclideanGeometry.reflection_eq_self_iff A).mp h.symm)
  exact ⟨(zrc_razpolovisce s A).1, (sbtw_midpoint_of_ne ℝ hne).sOppSide_of_notMem_of_mem hA (zrc_razpolovisce s A).1⟩

/-- Točka je sama sebi slika natanko tedaj, ko leži na osi.
trditev: MAT-OS-6/simetrija#tocka-na-osi
besedilo: »Točka, ki leži na osi, je sama sebi slika: $A' = A$.« -/
theorem tocka_na_osi (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) : zrc s A = A ↔ A ∈ s := EuclideanGeometry.reflection_eq_self_iff A

/-- Točka T na osi je od A' enako oddaljena kot od A.
trditev: MAT-OS-6/simetrija#t-na-osi
besedilo: »$\lvert TA'\rvert = \lvert TA\rvert$« -/
theorem t_na_osi (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {T : P} (hT : T ∈ s) (A : P) : dist T (zrc s A) = dist T A :=
  EuclideanGeometry.dist_reflection_eq_of_mem s hT A

/-- Povzetek: AA' je pravokotna na os; d' = d, |AA'| = 2d; točke osi so negibne.
trditev: MAT-OS-6/simetrija#povzetek-razdalje
besedilo: »Daljica $AA'$ je pravokotna na os, točka in slika sta enako daleč od osi: $d' = d$, $\lvert AA'\rvert = 2d$. Točka na osi je sama sebi slika.« -/
theorem povzetek_razdalje (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A : P) : (∀ v ∈ s.direction, inner ℝ (zrc s A -ᵥ A) v = 0) ∧
    Metric.infDist (zrc s A) s = Metric.infDist A s ∧ dist A (zrc s A) = 2 * Metric.infDist A s ∧
    ∀ X ∈ s, zrc s X = X :=
  ⟨zrc_pravokotna s A, (enaka_razdalja s A).1, (enaka_razdalja s A).2, fun X hX => (tocka_na_osi s X).mpr hX⟩

/-- Zrcaljenje ohrani dolžine, kote in obseg trikotnika.
trditev: MAT-OS-6/simetrija#kaj-se-ohrani
besedilo: »Ohranijo se dolžine stranic, velikosti kotov, obseg« -/
theorem kaj_se_ohrani (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (A B C : P) : dist (zrc s A) (zrc s B) = dist A B ∧
    kot (zrc s A) (zrc s B) (zrc s C) = kot A B C ∧
    dist (zrc s A) (zrc s B) + dist (zrc s B) (zrc s C) + dist (zrc s C) (zrc s A) =
      dist A B + dist B C + dist C A := by
  refine ⟨zrc_dist s A B, ?_, by rw [zrc_dist, zrc_dist, zrc_dist]⟩
  have h := AffineIsometry.angle_map (EuclideanGeometry.reflection s).toAffineIsometry A B C
  rw [kot, kot, zrc, zrc, zrc]
  exact congrArg (· * 180 / π) h

/-- Krog se pri zrcaljenju čez vsako premico skozi središče S preslika vase.
trditev: MAT-OS-6/simetrija#osi-kroga
besedilo: »Pri krogu je os vsaka premica skozi središče.« -/
theorem osi_kroga (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {S : P} (hS : S ∈ s) (r : ℝ) : zrc s '' Metric.closedBall S r = Metric.closedBall S r := by
  have h : ∀ X, dist (zrc s X) S = dist X S := fun X => by
    rw [dist_comm _ S, dist_comm _ S]; exact t_na_osi s hS X
  ext X
  constructor
  · rintro ⟨Y, hY, rfl⟩
    rw [Metric.mem_closedBall, h]; exact hY
  · intro hX
    refine ⟨zrc s X, ?_, EuclideanGeometry.reflection_reflection s X⟩
    rw [Metric.mem_closedBall, h]; exact hX

/-- Konstrukcija: premica skozi različni presečišči C, D enakih krožnic okrog A in B je simetrala daljice AB (v ravnini).
pomozno -/
theorem premica_presecisc (hV : finrank ℝ V = 2) {A B C D : P} {r : ℝ} (hAB : A ≠ B) (hCD : C ≠ D)
    (hC : dist C A = r ∧ dist C B = r) (hD : dist D A = r ∧ dist D B = r) :
    line[ℝ, C, D] = AffineSubspace.perpBisector A B := by
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  have h1 : C ∈ AffineSubspace.perpBisector A B := AffineSubspace.mem_perpBisector_iff_dist_eq.mpr (hC.1.trans hC.2.symm)
  have h2 : D ∈ AffineSubspace.perpBisector A B := AffineSubspace.mem_perpBisector_iff_dist_eq.mpr (hD.1.trans hD.2.symm)
  have hle : line[ℝ, C, D] ≤ AffineSubspace.perpBisector A B := affineSpan_pair_le_of_mem_of_mem h1 h2
  have f1 : finrank ℝ (line[ℝ, C, D]).direction = 1 := by
    rw [direction_affineSpan, vectorSpan_pair]; exact finrank_span_singleton (vsub_ne_zero.mpr hCD)
  have f2 : finrank ℝ (AffineSubspace.perpBisector A B).direction = 1 := by
    rw [AffineSubspace.direction_perpBisector]
    have := Submodule.finrank_add_finrank_orthogonal (ℝ ∙ (B -ᵥ A))
    have h3 : finrank ℝ (ℝ ∙ (B -ᵥ A)) = 1 := finrank_span_singleton (vsub_ne_zero.mpr hAB.symm)
    omega
  exact AffineSubspace.eq_of_direction_eq_of_nonempty_of_le
    (Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [f1, f2]))
    ⟨C, left_mem_affineSpan_pair ℝ C D⟩ hle

/-- V ravnini imata krožnici s polmerom r > |AB|/2 okrog A in B dve različni presečišči.
pomozno -/
theorem presecisci {A B : ℂ} {r : ℝ} (hAB : A ≠ B) (hr : dist A B / 2 < r) :
    ∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r := by
  have hd : 0 < dist A B := dist_pos.mpr hAB
  have hu : B - A ≠ 0 := sub_ne_zero.mpr hAB.symm
  have hn : ‖B - A‖ = dist A B := by rw [dist_comm, dist_eq_norm]
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 < k ∧ (1 / 4 + k ^ 2) * dist A B ^ 2 = r ^ 2 := by
    have hp : 0 < (r ^ 2 - (dist A B / 2) ^ 2) / dist A B ^ 2 := by
      refine div_pos ?_ (by positivity)
      have : 0 < dist A B / 2 := by positivity
      nlinarith
    refine ⟨√((r ^ 2 - (dist A B / 2) ^ 2) / dist A B ^ 2), Real.sqrt_pos.mpr hp, ?_⟩
    rw [Real.sq_sqrt hp.le]
    field_simp
    ring
  have key : ∀ x y : ℝ, x ^ 2 = 1 / 4 → y ^ 2 = k ^ 2 → ‖((x : ℂ) + y * Complex.I) * (B - A)‖ = r := by
    intro x y hx hy
    have hr0 : 0 ≤ r := by linarith
    have h0 : ‖((x : ℂ) + y * Complex.I)‖ ^ 2 = 1 / 4 + k ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_add_mul_I, hx, hy]
    rw [← Real.sqrt_sq (norm_nonneg _), norm_mul, mul_pow, h0, hn, hk, Real.sqrt_sq hr0]
  have e : ∀ x y : ℝ, dist ((A + B) / 2 + y * Complex.I * (B - A)) (A) = ‖(((1 / 2 : ℝ) : ℂ) + y * Complex.I) * (B - A)‖ ∧
      dist ((A + B) / 2 + y * Complex.I * (B - A)) (B) = ‖(((-1 / 2 : ℝ) : ℂ) + y * Complex.I) * (B - A)‖ := by
    intro x y
    constructor <;> rw [dist_eq_norm] <;> congr 1 <;> push_cast <;> ring
  refine ⟨(A + B) / 2 + (k : ℝ) * Complex.I * (B - A), (A + B) / 2 + ((-k : ℝ) : ℂ) * Complex.I * (B - A), ?_,
    ⟨?_, ?_⟩, ?_, ?_⟩
  · intro h
    have h1 : (2 * k : ℂ) * (Complex.I * (B - A)) = 0 := by
      push_cast at h
      linear_combination h
    rcases mul_eq_zero.mp h1 with h2 | h2
    · have : (2 * k : ℝ) = 0 := by exact_mod_cast h2
      linarith
    · exact mul_ne_zero Complex.I_ne_zero hu h2
  · rw [(e 0 k).1]; exact key _ _ (by norm_num) rfl
  · rw [(e 0 k).2]; exact key _ _ (by norm_num) rfl
  · rw [(e 0 (-k)).1]; exact key _ _ (by norm_num) (by ring)
  · rw [(e 0 (-k)).2]; exact key _ _ (by norm_num) (by ring)

/-- Definicija iz lekcije: v ravnini je za točko A zunaj osi s točka A' zrcalna slika natanko tedaj, ko je s simetrala daljice AA'.
trditev: MAT-OS-6/simetrija#zrcalna-slika
besedilo: »Točka $A'$ je **zrcalna slika** točke $A$, če je os $o$ simetrala daljice $AA'$.« -/
theorem zrcalna_slika_iff (hV : finrank ℝ V = 2) (s : AffineSubspace ℝ P) [Nonempty s]
    [s.direction.HasOrthogonalProjection] (hs : finrank ℝ s.direction = 1) {A A' : P} (hA : A ∉ s) :
    A' = zrc s A ↔ s = AffineSubspace.perpBisector A A' := by
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  constructor
  · rintro rfl
    have hne : A ≠ zrc s A := fun h => hA ((tocka_na_osi s A).mp h.symm)
    have hle : s ≤ AffineSubspace.perpBisector A (zrc s A) := EuclideanGeometry.le_perpBisector_self_reflection s A
    have f2 : finrank ℝ (AffineSubspace.perpBisector A (zrc s A)).direction = 1 := by
      rw [AffineSubspace.direction_perpBisector]
      have := Submodule.finrank_add_finrank_orthogonal (ℝ ∙ (zrc s A -ᵥ A))
      have h3 : finrank ℝ (ℝ ∙ (zrc s A -ᵥ A)) = 1 := finrank_span_singleton (vsub_ne_zero.mpr hne.symm)
      omega
    exact AffineSubspace.eq_of_direction_eq_of_nonempty_of_le
      (Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [hs, f2]))
      (Set.nonempty_coe_sort.mp ‹_›) hle
  · intro h
    subst h
    exact (EuclideanGeometry.reflection_perpBisector_left A A').symm

/-! ## Navpična os v ℂ (slika in zgledi) -/

/-- Navpična os skozi točko a na realni osi. -/
noncomputable def nav (a : ℝ) : AffineSubspace ℝ ℂ := AffineSubspace.mk' (a : ℂ) (ℝ ∙ Complex.I)

/-- Točke osi `nav a`.
pomozno -/
theorem mem_nav (a : ℝ) (X : ℂ) : X ∈ nav a ↔ X.re = a := by
  rw [nav, AffineSubspace.mem_mk', Submodule.mem_span_singleton]
  constructor
  · rintro ⟨r, hr⟩
    have := congrArg Complex.re hr
    simp at this
    linarith
  · intro hX
    refine ⟨X.im, ?_⟩
    apply Complex.ext <;> simp [hX]

instance (a : ℝ) : Nonempty (nav a) := ⟨⟨a, (mem_nav a _).mpr (Complex.ofReal_re a)⟩⟩

/-- `nav a` je premica.
pomozno -/
theorem premica_nav (a : ℝ) : finrank ℝ (nav a).direction = 1 := by
  rw [nav, AffineSubspace.direction_mk']; exact finrank_span_singleton Complex.I_ne_zero

/-- Zrcaljenje čez navpično os: (x, y) ↦ (2a − x, y); razdalja do osi je |x − a|.
pomozno -/
theorem zrc_nav (a x y : ℝ) : zrc (nav a) ⟨x, y⟩ = ⟨2 * a - x, y⟩ ∧ Metric.infDist (⟨x, y⟩ : ℂ) (nav a) = |x - a| := by
  have hp : (⟨a, y⟩ : ℂ) ∈ nav a := (mem_nav a _).mpr rfl
  have hv : ((x - a : ℝ) : ℂ) ∈ (nav a).directionᗮ := by
    rw [nav, AffineSubspace.direction_mk', Submodule.mem_orthogonal_singleton_iff_inner_right]
    simp [Complex.inner]
  have h := EuclideanGeometry.reflection_orthogonal_vadd hp hv
  have e : ((x - a : ℝ) : ℂ) +ᵥ (⟨a, y⟩ : ℂ) = ⟨x, y⟩ := by apply Complex.ext <;> simp
  have h1 : zrc (nav a) ⟨x, y⟩ = ⟨2 * a - x, y⟩ := by
    rw [zrc, ← e, h]
    apply Complex.ext <;> simp
    ring
  refine ⟨h1, ?_⟩
  have h2 := (enaka_razdalja (nav a) ⟨x, y⟩).2
  have h3 : dist (⟨x, y⟩ : ℂ) ⟨2 * a - x, y⟩ = 2 * |x - a| := by
    rw [Complex.dist_eq_re_im]
    simp only [sub_self]
    rw [show (x - (2 * a - x)) ^ 2 + 0 ^ 2 = (2 * |x - a|) ^ 2 by rw [mul_pow, sq_abs]; ring,
      Real.sqrt_sq (by positivity)]
  rw [h1, h3] at h2
  linarith

example := dvakratna_razdalja (nav 5) ⟨1, 1⟩ _ (zrc_nav 5 1 1).2

example := enaka_razdalja (nav 5) ⟨1, 1⟩

example := tocka_na_osi (nav 5) ⟨5, 0⟩

example := kaj_se_ohrani (nav 5) ⟨1, 1⟩ ⟨4, 2⟩ ⟨2, 4⟩

/-- Točka (1, 1) ni na osi x = 5.
pomozno -/
theorem ni_na_nav : (⟨1, 1⟩ : ℂ) ∉ nav 5 := by rw [mem_nav]; norm_num

example := nasprotni_strani (nav 5) ni_na_nav

example := t_na_osi (nav 5) (T := ⟨5, 0⟩) ((mem_nav _ _).mpr rfl) ⟨1, 1⟩

example := (povzetek_razdalje (nav 5) ⟨1, 1⟩).2.2.2 ⟨5, 0⟩ ((mem_nav _ _).mpr rfl)

example := osi_kroga (nav 5) (S := ⟨5, 0⟩) ((mem_nav _ _).mpr rfl) 2

example := zrcalna_slika_iff Complex.finrank_real_complex (nav 5) (premica_nav 5) (A' := ⟨9, 1⟩) ni_na_nav

/-- Slika: A(1, 1), B(4, 2), C(2, 4), os x = 5. Slike so v isti vrstici, razdalje do osi so 4, 1 in 3.
trditev: MAT-OS-6/simetrija#slika-kvadratki
besedilo: »Oglišče $A$ je $4$ kvadratke levo od osi, $A'$ pa $4$ kvadratke desno, v isti vrstici. Pri $B$ in $B'$ je razdalja do osi $1$ kvadratek, pri $C$ in $C'$ pa $3$.« -/
theorem slika_kvadratki :
    (zrc (nav 5) ⟨1, 1⟩ = ⟨9, 1⟩ ∧ zrc (nav 5) ⟨4, 2⟩ = ⟨6, 2⟩ ∧ zrc (nav 5) ⟨2, 4⟩ = ⟨8, 4⟩) ∧
      ((1 : ℝ) = 5 - 4 ∧ (9 : ℝ) = 5 + 4) ∧
      (Metric.infDist (⟨1, 1⟩ : ℂ) (nav 5) = 4 ∧ Metric.infDist (⟨9, 1⟩ : ℂ) (nav 5) = 4) ∧
      (Metric.infDist (⟨4, 2⟩ : ℂ) (nav 5) = 1 ∧ Metric.infDist (⟨6, 2⟩ : ℂ) (nav 5) = 1) ∧
      Metric.infDist (⟨2, 4⟩ : ℂ) (nav 5) = 3 ∧ Metric.infDist (⟨8, 4⟩ : ℂ) (nav 5) = 3 := by
  simp only [(zrc_nav _ _ _).1, (zrc_nav _ _ _).2]
  norm_num

/-- Orientacija trikotnika ABC (> 0: oglišča si sledijo nasproti urinemu kazalcu). -/
def orient (A B C : ℂ) : ℝ := (B - A).re * (C - A).im - (B - A).im * (C - A).re

/-- Na sliki ima ABC smer nasproti urinemu kazalcu, A'B'C' pa v smeri urinega kazalca.
trditev: MAT-OS-6/simetrija#smer-obhoda
besedilo: »Na sliki gre $A \to B \to C$ v nasprotni smeri urnega kazalca, $A' \to B' \to C'$ pa v smeri urnega kazalca.« -/
theorem smer_obhoda : 0 < orient ⟨1, 1⟩ ⟨4, 2⟩ ⟨2, 4⟩ ∧
    orient (zrc (nav 5) ⟨1, 1⟩) (zrc (nav 5) ⟨4, 2⟩) (zrc (nav 5) ⟨2, 4⟩) < 0 := by
  simp only [(zrc_nav _ _ _).1, orient, Complex.sub_re, Complex.sub_im]
  norm_num

/-- Zrcaljenje čez vsako premico obrne predznak orientacije.
pomozno -/
theorem smer_splosno (s : AffineSubspace ℝ ℂ) [Nonempty s] (hs : finrank ℝ s.direction = 1) (A B C : ℂ) :
    orient (zrc s A) (zrc s B) (zrc s C) = - orient A B C := by
  obtain ⟨⟨u, hu⟩, hu0, hsp⟩ := finrank_eq_one_iff'.mp hs
  have hu1 : u ≠ 0 := fun h => hu0 (Subtype.ext h)
  have hdir : s.direction = ℝ ∙ u := by
    ext v; rw [Submodule.mem_span_singleton]
    constructor
    · intro hv; obtain ⟨c, hc⟩ := hsp ⟨v, hv⟩; exact ⟨c, congrArg Subtype.val hc⟩
    · rintro ⟨c, rfl⟩; exact Submodule.smul_mem _ _ hu
  have hn : 0 < u.re ^ 2 + u.im ^ 2 := by
    have := Complex.normSq_pos.mpr hu1
    rw [Complex.normSq_apply] at this; nlinarith
  have key : ∀ X Y : ℂ, zrc s X - zrc s Y =
      ((2 * (u.re * (X - Y).re + u.im * (X - Y).im) / (u.re ^ 2 + u.im ^ 2) : ℝ) : ℂ) * u - (X - Y) := by
    intro X Y
    have h1 : zrc s X - zrc s Y = s.direction.reflection (X - Y) := by
      rw [zrc, zrc, EuclideanGeometry.reflection_apply, EuclideanGeometry.reflection_apply]
      simp only [vsub_eq_sub, vadd_eq_add, map_sub]; ring
    have h2 : s.direction.reflection (X - Y) = (ℝ ∙ u).reflection (X - Y) := by
      simp only [hdir]
    have h3 : ‖u‖ ^ 2 = u.re ^ 2 + u.im ^ 2 := by rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
    rw [h1, h2, Submodule.reflection_singleton_apply, RCLike.ofReal_real_eq_id, id, h3, Complex.inner]
    have e : (X - Y).re * u.re + (X - Y).im * u.im = u.re * (X - Y).re + u.im * (X - Y).im := by ring
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, two_smul, Complex.real_smul]
    rw [← add_mul, ← Complex.ofReal_add]
    congr 3
    ring
  unfold orient
  rw [key B A, key C A]
  generalize B - A = b
  generalize C - A = c
  simp only [Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul]
  field_simp
  ring

/-- Zrcaljenje ohrani ploščino vsake množice v ravnini.
pomozno -/
theorem ploscina (s : AffineSubspace ℝ ℂ) [Nonempty s] (K : Set ℂ) :
    MeasureTheory.volume (zrc s '' K) = MeasureTheory.volume K := by
  obtain ⟨O⟩ := ‹Nonempty s›
  have h : zrc s '' K = (fun x : ℂ => x + (zrc s 0)) '' ((EuclideanGeometry.reflection s).linearIsometryEquiv '' K) := by
    rw [Set.image_image]
    refine Set.image_congr fun x _ => ?_
    have := (EuclideanGeometry.reflection s).map_vadd 0 x
    simpa [zrc] using this
  rw [h, Set.image_add_right, MeasureTheory.measure_preimage_add_right]
  rw [← LinearIsometryEquiv.coe_toHomeomorph, ← Homeomorph.preimage_symm]
  exact ((EuclideanGeometry.reflection s).linearIsometryEquiv.symm.measurePreserving).measure_preimage_emb
    (EuclideanGeometry.reflection s).linearIsometryEquiv.symm.toHomeomorph.measurableEmbedding K

/-- Povzetek: zrcaljenje čez premico ohrani dolžine, kote, obseg in ploščino (trikotnika in vsakega lika K), smer obhoda se obrne.
trditev: MAT-OS-6/simetrija#povzetek-skladna
besedilo: »Slika je skladna z izvirnikom (dolžine, koti, obseg, ploščina), smer obhoda se obrne.« -/
theorem povzetek_skladna (s : AffineSubspace ℝ ℂ) [Nonempty s] (hs : finrank ℝ s.direction = 1) (A B C : ℂ) (K : Set ℂ) :
    (dist (zrc s A) (zrc s B) = dist A B ∧ kot (zrc s A) (zrc s B) (zrc s C) = kot A B C ∧
      dist (zrc s A) (zrc s B) + dist (zrc s B) (zrc s C) + dist (zrc s C) (zrc s A) =
        dist A B + dist B C + dist C A) ∧
      MeasureTheory.volume (zrc s '' K) = MeasureTheory.volume K ∧
      orient (zrc s A) (zrc s B) (zrc s C) = - orient A B C :=
  ⟨kaj_se_ohrani s A B C, ploscina s K, smer_splosno s hs A B C⟩

example := povzetek_skladna (nav 5) (premica_nav 5) ⟨1, 1⟩ ⟨4, 2⟩ ⟨2, 4⟩ (convexHull ℝ {⟨1, 1⟩, ⟨4, 2⟩, ⟨2, 4⟩})

/-- Zasuk (z morebitnim premikom) ohrani orientacijo.
pomozno -/
theorem zasuk_smer {u : ℂ} (hu : ‖u‖ = 1) (b A B C : ℂ) : orient (u * A + b) (u * B + b) (u * C + b) = orient A B C := by
  have h : u.re ^ 2 + u.im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq u
    rw [Complex.normSq_apply, hu] at this; linarith
  simp only [orient, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im]
  linear_combination ((B.re - A.re) * (C.im - A.im) - (B.im - A.im) * (C.re - A.re)) * h

/-- Pogosta napaka: zrcaljenje obrne smer obhoda, zasuk jo ohrani; zato zrcalne slike trikotnika (oglišča niso na isti premici) ne
dobimo z nobenim zasukom v ravnini.
trditev: MAT-OS-6/simetrija#zasuk-ne-nadomesti
besedilo: »zrcaljenje zamenja smer obhoda, zasuk ne. Pravilno: zrcaljenja ne moreš nadomestiti z vrtenjem lika na listu.« -/
theorem zasuk_ne_nadomesti (s : AffineSubspace ℝ ℂ) [Nonempty s] (hs : finrank ℝ s.direction = 1) {A B C : ℂ}
    (h : orient A B C ≠ 0) : orient (zrc s A) (zrc s B) (zrc s C) = - orient A B C ∧
      (∀ u b : ℂ, ‖u‖ = 1 → orient (u * A + b) (u * B + b) (u * C + b) = orient A B C) ∧
      ¬ ∃ u b : ℂ, ‖u‖ = 1 ∧ u * A + b = zrc s A ∧ u * B + b = zrc s B ∧ u * C + b = zrc s C := by
  have h1 := smer_splosno s hs A B C
  refine ⟨h1, fun u b hu => zasuk_smer hu b A B C, ?_⟩
  rintro ⟨u, b, hu, hA, hB, hC⟩
  have h2 := zasuk_smer hu b A B C
  rw [hA, hB, hC, h1] at h2
  exact h (by linarith)

example := zasuk_ne_nadomesti (nav 5) (premica_nav 5) smer_obhoda.1.ne'

/-! ## Razdalje: razlaga, primer 1, napake, analogija, Preveri se -/

/-- Premisli: C pride z razdalje 3 na 2; tudi C' je potem 2 od osi, |CC'| = 2 + 2 = 4 namesto 6.
trditev: MAT-OS-6/simetrija#premik-c
besedilo: »Tudi $C'$ se premakne za $1$ kvadratek bliže osi, ker mora biti od nje enako daleč kot $C$. Obe točki sta zdaj $2$ kvadratka od osi, zato je $CC'$ dolga $2 + 2 = 4$ kvadratke namesto $6$.« -/
theorem premik_c (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {C C₁ : P} (h : Metric.infDist C s = 3) (h₁ : Metric.infDist C₁ s = 3 - 1) :
    Metric.infDist (zrc s C₁) s = Metric.infDist (zrc s C) s - 1 ∧
      (Metric.infDist C₁ s = 2 ∧ Metric.infDist (zrc s C₁) s = 2) ∧
      dist C₁ (zrc s C₁) = 2 + 2 ∧ (2 : ℝ) + 2 = 4 ∧ dist C (zrc s C) = 6 := by
  rw [(enaka_razdalja s C).1, (enaka_razdalja s C₁).1, (enaka_razdalja s C).2, (enaka_razdalja s C₁).2, h, h₁]
  norm_num

/-- Točka A na sliki: d = 4, |AA'| = 8.
trditev: MAT-OS-6/simetrija#aa-osem
besedilo: »Za točko $A$ na sliki je $d = 4$ kvadratke, zato je $\lvert AA'\rvert = 2 \cdot 4 = 8$ kvadratkov.« -/
theorem aa_osem : Metric.infDist (⟨1, 1⟩ : ℂ) (nav 5) = 4 ∧
    dist (⟨1, 1⟩ : ℂ) (zrc (nav 5) ⟨1, 1⟩) = 2 * 4 ∧ (2 : ℝ) * 4 = 8 := by
  have h := slika_kvadratki.2.2.1.1
  exact ⟨h, dvakratna_razdalja _ _ _ h, by norm_num⟩

/-- Primer 1, formula.
trditev: MAT-OS-6/simetrija#primer-1-formula
besedilo: »$d' = d$ in $\lvert AA'\rvert = 2d$« -/
theorem primer1_formula (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} {d d' : ℝ} (hd : Metric.infDist A s = d) (hd' : Metric.infDist (zrc s A) s = d') :
    d' = d ∧ dist A (zrc s A) = 2 * d := by
  rw [← hd, ← hd', (enaka_razdalja s A).1]
  exact ⟨rfl, (enaka_razdalja s A).2⟩

/-- Primer 1, korak 2: A' je na drugi strani osi, 3 od nje.
trditev: MAT-OS-6/simetrija#primer-1-korak-2
besedilo: »Točko $A'$ nariše na drugi strani osi, $d' = 3\,\text{cm}$ od nje, ker sta točka in slika enako daleč od osi.« -/
theorem primer1_korak2 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} (h : Metric.infDist A s = 3) :
    s.SOppSide A (zrc s A) ∧ Metric.infDist (zrc s A) s = 3 := by
  refine ⟨(nasprotni_strani s fun hA => ?_).2, (enaka_razdalja s A).1.trans h⟩
  rw [Metric.infDist_zero_of_mem hA] at h
  norm_num at h

/-- Primer 1, korak 3.
trditev: MAT-OS-6/simetrija#primer-1-korak-3
besedilo: »$\lvert AA'\rvert = 2 \cdot 3\,\text{cm} = 6\,\text{cm}$, ker sta na poti od $A$ do $A'$ dve enaki razdalji do osi.« -/
theorem primer1_korak3 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} (h : Metric.infDist A s = 3) : dist A (zrc s A) = 2 * 3 ∧ (2 : ℝ) * 3 = 6 ∧
    dist A (zrc s A) = Metric.infDist A s + Metric.infDist (zrc s A) s := by
  rw [(enaka_razdalja s A).1, (enaka_razdalja s A).2, h]
  norm_num

/-- Primer 1, odgovor.
trditev: MAT-OS-6/simetrija#primer-1-odgovor
besedilo: »Odgovor: $A'$ je na drugi strani osi, $3\,\text{cm}$ od nje, na pravokotnici skozi $A$; od $A$ je oddaljena $6\,\text{cm}$.« -/
theorem primer1_odgovor (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} (h : Metric.infDist A s = 3) :
    s.SOppSide A (zrc s A) ∧ Metric.infDist (zrc s A) s = 3 ∧ (∀ v ∈ s.direction, inner ℝ (zrc s A -ᵥ A) v = 0) ∧
      dist A (zrc s A) = 6 :=
  ⟨(primer1_korak2 s h).1, (primer1_korak2 s h).2, zrc_pravokotna s A, (primer1_korak3 s h).1.trans (by norm_num)⟩

/-- Pogosta napaka: pri d = 3 je slika od točke oddaljena 6, ne 3.
trditev: MAT-OS-6/simetrija#napaka-razdalja
besedilo: »To je le pol poti: do osi je $d$, od osi do slike še enkrat $d$. Pravilno: $\lvert AA'\rvert = 2d$.« -/
theorem napaka_razdalja (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} {d : ℝ} (h : Metric.infDist A s = d) :
    Metric.infDist (zrc s A) s = d ∧ dist A (zrc s A) = 2 * d ∧ d = dist A (zrc s A) / 2 ∧
      (d = 3 → dist A (zrc s A) ≠ 3) := by
  have h1 := dvakratna_razdalja s A d h
  refine ⟨(enaka_razdalja s A).1.trans h, h1, by rw [h1]; ring, fun h3 => ?_⟩
  rw [h1, h3]; norm_num

/-- Analogija: igralec se umakne za korak (d → d + 1), par tudi; razdalja se poveča za 2.
trditev: MAT-OS-6/simetrija#igralec
besedilo: »Če se igralec umakne en korak nazaj, se mora tudi par umakniti en korak. Razdalja med njima se poveča za dva koraka, to je $\lvert AA'\rvert = 2d$.« -/
theorem igralec (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B : P} (h : Metric.infDist B s = Metric.infDist A s + 1) :
    Metric.infDist (zrc s B) s = Metric.infDist (zrc s A) s + 1 ∧ dist B (zrc s B) = dist A (zrc s A) + 2 ∧
      dist A (zrc s A) = 2 * Metric.infDist A s ∧ dist B (zrc s B) = 2 * Metric.infDist B s := by
  rw [(enaka_razdalja s A).1, (enaka_razdalja s B).1, (enaka_razdalja s A).2, (enaka_razdalja s B).2, h]
  exact ⟨rfl, by ring, rfl, rfl⟩

/-- Preveri se: d = 2 ⇒ 4, d = 3 ⇒ 6, za 2 več.
trditev: MAT-OS-6/simetrija#preveri-odmik
besedilo: »Prej: $d = 2\,\text{cm}$, $\lvert AA'\rvert = 4\,\text{cm}$. Potem: $d = 3\,\text{cm}$, $\lvert AA'\rvert = 6\,\text{cm}$, kar je $2\,\text{cm}$ več.« -/
theorem preveri_odmik (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B : P} (hA : Metric.infDist A s = 2) (hB : Metric.infDist B s = 3) :
    dist A (zrc s A) = 4 ∧ dist B (zrc s B) = 6 ∧ dist B (zrc s B) = dist A (zrc s A) + 2 := by
  rw [(enaka_razdalja s A).2, (enaka_razdalja s B).2, hA, hB]; norm_num

/-- Preveri se: listek 4,5 pred ogledalom.
trditev: MAT-OS-6/simetrija#preveri-ogledalo
besedilo: »Slika je $4{,}5\,\text{cm}$ za ogledalom, zato je razdalja $2 \cdot 4{,}5\,\text{cm} = 9\,\text{cm}$.« -/
theorem preveri_ogledalo (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A : P} (h : Metric.infDist A s = 4.5) :
    Metric.infDist (zrc s A) s = 4.5 ∧ dist A (zrc s A) = 2 * 4.5 ∧ (2 : ℝ) * 4.5 = 9 := by
  rw [(enaka_razdalja s A).1, (enaka_razdalja s A).2, h]; norm_num

/-- Preveri se: |AA'| = 6 ⇒ os je od A oddaljena 6 : 2 = 3; v ravnini je os natanko simetrala daljice AA'.
trditev: MAT-OS-6/simetrija#preveri-kvadratki
besedilo: »Med $A$ in $A'$ je $6$ kvadratkov. Os je simetrala daljice $AA'$, zato je od $A$ oddaljena $6 : 2 = 3$ kvadratke.« -/
theorem preveri_kvadratki (hV : finrank ℝ V = 2) (s : AffineSubspace ℝ P) [Nonempty s]
    [s.direction.HasOrthogonalProjection] (hs : finrank ℝ s.direction = 1) {A : P} (h : dist A (zrc s A) = 6) :
    s = AffineSubspace.perpBisector A (zrc s A) ∧ midpoint ℝ A (zrc s A) ∈ s ∧ Metric.infDist A s = 6 / 2 ∧
      (6 : ℝ) / 2 = 3 := by
  have hA : A ∉ s := fun hA => by rw [(tocka_na_osi s A).mpr hA, dist_self] at h; norm_num at h
  exact ⟨(zrcalna_slika_iff hV s hs hA).mp rfl, (zrc_razpolovisce s A).1, by linarith [(enaka_razdalja s A).2],
    by norm_num⟩

/-- Točka (−d, 0) je od osi x = 0 oddaljena d (d ≥ 0).
pomozno -/
theorem zgled_d {d : ℝ} (hd : 0 ≤ d) (y : ℝ) : Metric.infDist (⟨-d, y⟩ : ℂ) (nav 0) = d := by
  rw [(zrc_nav 0 (-d) y).2, sub_zero, abs_neg, abs_of_nonneg hd]

example := premik_c (nav 0) (zgled_d (d := 3) (by norm_num) 0) (zgled_d (d := 3 - 1) (by norm_num) 0)
example := primer1_formula (nav 0) (A := ⟨-3, 0⟩) rfl rfl
example := primer1_korak2 (nav 0) (zgled_d (d := 3) (by norm_num) 0)
example := primer1_korak3 (nav 0) (zgled_d (d := 3) (by norm_num) 0)
example := primer1_odgovor (nav 0) (zgled_d (d := 3) (by norm_num) 0)
example := (napaka_razdalja (nav 0) (zgled_d (d := 3) (by norm_num) 0)).2.2.2 rfl
example := igralec (nav 0) (A := ⟨-3, 0⟩) (B := ⟨-(3 + 1), 0⟩)
  (by rw [zgled_d (by norm_num), zgled_d (by norm_num)])
example := preveri_odmik (nav 0) (zgled_d (d := 2) (by norm_num) 0) (zgled_d (d := 3) (by norm_num) 0)
example := preveri_ogledalo (nav 0) (zgled_d (d := 4.5) (by norm_num) 0)
example := preveri_kvadratki Complex.finrank_real_complex (nav 0) (premica_nav 0) (A := ⟨-3, 0⟩)
  ((dvakratna_razdalja (nav 0) _ _ (zgled_d (d := 3) (by norm_num) 0)).trans (by norm_num))

/-! ## Diagonala pravokotnika in kvadrata -/

/-- Zrcaljenje je injektivno.
pomozno -/
theorem zrc_inj (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] {X Y : P}
    (h : zrc s X = zrc s Y) : X = Y := dist_eq_zero.mp (by rw [← zrc_dist s, h, dist_self])

/-- Če sta sosednji stranici AB, AD različno dolgi, zrcaljenje čez diagonalo AC ohrani dolžino stranice AB, zato B ne pride v D, pa
tudi v nobeno drugo oglišče ne: diagonala AC ni simetrijska os.
trditev: MAT-OS-6/simetrija#diagonala-pravokotnika
besedilo: »Zrcaljenje ohrani dolžine. Čez diagonalo bi se daljša stranica preslikala na krajšo, kar ni mogoče« -/
theorem diagonala_pravokotnika {A B C D : P} (h : dist A B ≠ dist A D) (hB : B ∉ line[ℝ, A, C]) :
    dist A (zrc line[ℝ, A, C] B) = dist A B ∧ zrc line[ℝ, A, C] B ≠ D ∧
      zrc line[ℝ, A, C] B ∉ ({A, B, C, D} : Set P) := by
  have hA := left_mem_affineSpan_pair ℝ A C
  have hC := right_mem_affineSpan_pair ℝ A C
  have h1 := t_na_osi line[ℝ, A, C] hA B
  have h2 : zrc line[ℝ, A, C] B ≠ D := fun e => h (by rw [← h1, e])
  refine ⟨h1, h2, ?_⟩
  rintro (e | e | e | e)
  · exact hB (zrc_inj _ (e.trans ((tocka_na_osi _ A).mpr hA).symm) ▸ hA)
  · exact hB ((tocka_na_osi _ B).mp e)
  · exact hB (zrc_inj _ (Eq.trans e ((tocka_na_osi _ C).mpr hC).symm) ▸ hC)
  · exact h2 e

/-- Razdalja v ℂ iz koordinat.
pomozno -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

example := diagonala_pravokotnika (A := (⟨0, 0⟩ : ℂ)) (B := ⟨2, 0⟩) (C := ⟨2, 1⟩) (D := ⟨0, 1⟩) (by
  rw [dist_c (d := 2) (by norm_num) (by norm_num), dist_c (d := 1) (by norm_num) (by norm_num)]; norm_num) (by
  intro h
  obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp h
  have h1 := congrArg Complex.re ht
  have h2 := congrArg Complex.im ht
  simp [AffineMap.lineMap_apply] at h1 h2
  rw [h2] at h1; norm_num at h1)

/-- Če so vse štiri stranice enake (A ≠ C, B ≠ D), zrcaljenje čez diagonalo AC zamenja B in D, A in C pusti pri miru.
pomozno -/
theorem diagonala_zamenja (hV : finrank ℝ V = 2) {A B C D : P} (hAC : A ≠ C) (hBD : B ≠ D)
    (h1 : dist A B = dist A D) (h2 : dist C B = dist A B) (h3 : dist C D = dist A B) :
    zrc line[ℝ, A, C] B = D ∧ zrc line[ℝ, A, C] D = B ∧ zrc line[ℝ, A, C] A = A ∧ zrc line[ℝ, A, C] C = C := by
  have hs := premica_presecisc hV hBD hAC ⟨rfl, h1.symm⟩ ⟨h2, h3⟩
  have k : zrc line[ℝ, A, C] B = D := by
    rw [zrc]
    exact (EuclideanGeometry.eq_reflection_of_eq_subspace hs B).trans
      (EuclideanGeometry.reflection_perpBisector_left B D)
  refine ⟨k, ?_, (tocka_na_osi _ A).mpr (left_mem_affineSpan_pair ℝ A C),
    (tocka_na_osi _ C).mpr (right_mem_affineSpan_pair ℝ A C)⟩
  rw [← k]
  exact EuclideanGeometry.reflection_reflection _ B

/-- Zrcaljenje preslika konveksno ogrinjačo oglišč v konveksno ogrinjačo slik.
pomozno -/
theorem zrc_ogrinjaca (s : AffineSubspace ℝ ℂ) [Nonempty s] (T : Set ℂ) :
    zrc s '' convexHull ℝ T = convexHull ℝ (zrc s '' T) :=
  (EuclideanGeometry.reflection s).toAffineEquiv.toAffineMap.image_convexHull T

/-- Pri kvadratu ABCD (vse stranice enake) zrcaljenje čez diagonalo AC preslika polovico ABC natanko na polovico ADC in obratno, cel lik
pa samega vase: polovici se prekrijeta, AC je os.
trditev: MAT-OS-6/simetrija#diagonala-kvadrata
besedilo: »Pri kvadratu sta stranici enako dolgi, zato se polovici prekrijeta.« -/
theorem diagonala_kvadrata {A B C D : ℂ} (hAC : A ≠ C) (hBD : B ≠ D)
    (h1 : dist A B = dist A D) (h2 : dist C B = dist A B) (h3 : dist C D = dist A B) :
    zrc line[ℝ, A, C] '' convexHull ℝ {A, B, C} = convexHull ℝ {A, D, C} ∧
      zrc line[ℝ, A, C] '' convexHull ℝ {A, D, C} = convexHull ℝ {A, B, C} ∧
      zrc line[ℝ, A, C] '' convexHull ℝ {A, B, C, D} = convexHull ℝ {A, B, C, D} := by
  obtain ⟨kB, kD, kA, kC⟩ := diagonala_zamenja Complex.finrank_real_complex hAC hBD h1 h2 h3
  simp only [zrc_ogrinjaca, Set.image_insert_eq, Set.image_singleton, kA, kB, kC, kD, true_and]
  congr 1
  ext X
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  tauto

example := diagonala_kvadrata (A := (⟨0, 0⟩ : ℂ)) (B := ⟨1, 0⟩) (C := ⟨1, 1⟩) (D := ⟨0, 1⟩)
  (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by rw [dist_c (d := 1) (by norm_num) (by norm_num), dist_c (d := 1) (by norm_num) (by norm_num)])
  (by rw [dist_c (d := 1) (by norm_num) (by norm_num), dist_c (d := 1) (by norm_num) (by norm_num)])
  (by rw [dist_c (d := 1) (by norm_num) (by norm_num), dist_c (d := 1) (by norm_num) (by norm_num)])

/-! ## Primer 2: nalepka -/

/-- Podatki Primera 2: razdalje oglišč do osi in dolžine stranic. -/
def Nalepka (s : AffineSubspace ℝ P) (A B C : P) : Prop :=
  (Metric.infDist A s = 2 ∧ Metric.infDist B s = 5 ∧ Metric.infDist C s = 2) ∧
    dist A B = 3 ∧ dist A C = 4 ∧ dist B C = 5

/-- Primer 2, formula.
trditev: MAT-OS-6/simetrija#primer-2-formula
besedilo: »$d' = d$, $\lvert XX'\rvert = 2d$ in $\lvert A'B'\rvert = \lvert AB\rvert$ (zrcaljenje ohranja dolžine)« -/
theorem primer2_formula (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (X A B : P) : Metric.infDist (zrc s X) s = Metric.infDist X s ∧
    dist X (zrc s X) = 2 * Metric.infDist X s ∧ dist (zrc s A) (zrc s B) = dist A B :=
  ⟨(enaka_razdalja s X).1, (enaka_razdalja s X).2, zrc_dist s A B⟩

/-- Primer 2, korak 1: slike so na drugi strani osi, enako daleč.
trditev: MAT-OS-6/simetrija#primer-2-korak-1
besedilo: »Slike so desno od osi, enako daleč kot izvirniki: $A'$ in $C'$ po $2\,\text{cm}$, $B'$ $5\,\text{cm}$.« -/
theorem primer2_korak1 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B C : P} (h : Nalepka s A B C) :
    (s.SOppSide A (zrc s A) ∧ s.SOppSide B (zrc s B) ∧ s.SOppSide C (zrc s C)) ∧
      Metric.infDist (zrc s A) s = 2 ∧ Metric.infDist (zrc s C) s = 2 ∧ Metric.infDist (zrc s B) s = 5 := by
  have hn : ∀ {X : P} {d : ℝ}, 0 < d → Metric.infDist X s = d → X ∉ s := fun hd h hX => by
    rw [Metric.infDist_zero_of_mem hX] at h; exact hd.ne h
  obtain ⟨⟨hA, hB, hC⟩, -⟩ := h
  exact ⟨⟨(nasprotni_strani s (hn (by norm_num) hA)).2, (nasprotni_strani s (hn (by norm_num) hB)).2,
    (nasprotni_strani s (hn (by norm_num) hC)).2⟩, (enaka_razdalja s A).1.trans hA, (enaka_razdalja s C).1.trans hC,
    (enaka_razdalja s B).1.trans hB⟩

/-- Primer 2, korak 2.
trditev: MAT-OS-6/simetrija#primer-2-korak-2
besedilo: »Razdalje do slik so dvojne: $\lvert AA'\rvert = 2 \cdot 2\,\text{cm} = 4\,\text{cm}$, $\lvert BB'\rvert = 2 \cdot 5\,\text{cm} = 10\,\text{cm}$, $\lvert CC'\rvert = 2 \cdot 2\,\text{cm} = 4\,\text{cm}$.« -/
theorem primer2_korak2 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B C : P} (h : Nalepka s A B C) :
    (dist A (zrc s A) = 2 * 2 ∧ (2 : ℝ) * 2 = 4) ∧ (dist B (zrc s B) = 2 * 5 ∧ (2 : ℝ) * 5 = 10) ∧
      dist C (zrc s C) = 2 * 2 := by
  obtain ⟨⟨hA, hB, hC⟩, -⟩ := h
  exact ⟨⟨dvakratna_razdalja s A 2 hA, by norm_num⟩, ⟨dvakratna_razdalja s B 5 hB, by norm_num⟩,
    dvakratna_razdalja s C 2 hC⟩

/-- Primer 2, korak 3.
trditev: MAT-OS-6/simetrija#primer-2-korak-3
besedilo: »Zrcaljenje ohranja dolžine, zato ima slika stranice $3\,\text{cm}$, $4\,\text{cm}$ in $5\,\text{cm}$.« -/
theorem primer2_korak3 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B C : P} (h : Nalepka s A B C) :
    dist (zrc s A) (zrc s B) = 3 ∧ dist (zrc s A) (zrc s C) = 4 ∧ dist (zrc s B) (zrc s C) = 5 := by
  rw [zrc_dist, zrc_dist, zrc_dist]; exact h.2

/-- Primer 2, korak 4.
trditev: MAT-OS-6/simetrija#primer-2-korak-4
besedilo: »Obseg slike: $3\,\text{cm} + 4\,\text{cm} + 5\,\text{cm} = 12\,\text{cm}$, enako kot obseg izvirnika.« -/
theorem primer2_korak4 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B C : P} (h : Nalepka s A B C) :
    dist (zrc s A) (zrc s B) + dist (zrc s A) (zrc s C) + dist (zrc s B) (zrc s C) = 3 + 4 + 5 ∧
      (3 : ℝ) + 4 + 5 = 12 ∧ dist A B + dist A C + dist B C = 12 := by
  obtain ⟨h1, h2, h3⟩ := primer2_korak3 s h
  obtain ⟨-, k1, k2, k3⟩ := h
  rw [h1, h2, h3, k1, k2, k3]; norm_num

/-- Primer 2, odgovor.
trditev: MAT-OS-6/simetrija#primer-2-odgovor
besedilo: »Odgovor: $A'$ in $C'$ sta $2\,\text{cm}$, $B'$ pa $5\,\text{cm}$ desno od osi; $\lvert AA'\rvert = \lvert CC'\rvert = 4\,\text{cm}$, $\lvert BB'\rvert = 10\,\text{cm}$. Za obrobo potrebujejo $12\,\text{cm}$ traku.« -/
theorem primer2_odgovor (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    {A B C : P} (h : Nalepka s A B C) :
    ((s.SOppSide A (zrc s A) ∧ s.SOppSide B (zrc s B) ∧ s.SOppSide C (zrc s C)) ∧
      Metric.infDist (zrc s A) s = 2 ∧ Metric.infDist (zrc s C) s = 2 ∧ Metric.infDist (zrc s B) s = 5) ∧
      (dist A (zrc s A) = 4 ∧ dist C (zrc s C) = 4 ∧ dist B (zrc s B) = 10) ∧
      dist (zrc s A) (zrc s B) + dist (zrc s A) (zrc s C) + dist (zrc s B) (zrc s C) = 12 := by
  obtain ⟨⟨a, a'⟩, ⟨b, b'⟩, c⟩ := primer2_korak2 s h
  exact ⟨primer2_korak1 s h, ⟨a.trans a', c.trans a', b.trans b'⟩,
    (primer2_korak4 s h).1.trans (primer2_korak4 s h).2.1⟩

/-- Tak trikotnik obstaja: A = (−2, 0), B = (−5, 0), C = (−2, 4), os x = 0.
pomozno -/
theorem nalepka_obstaja : Nalepka (nav 0) (⟨-2, 0⟩ : ℂ) ⟨-5, 0⟩ ⟨-2, 4⟩ :=
  ⟨⟨zgled_d (by norm_num) 0, zgled_d (by norm_num) 0, zgled_d (by norm_num) 4⟩, dist_c (by norm_num) (by norm_num),
    dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num)⟩

example := primer2_formula (nav 0) ⟨-2, 0⟩ ⟨-2, 0⟩ ⟨-5, 0⟩
example := primer2_korak1 (nav 0) nalepka_obstaja
example := primer2_korak2 (nav 0) nalepka_obstaja
example := primer2_korak3 (nav 0) nalepka_obstaja
example := primer2_korak4 (nav 0) nalepka_obstaja
example := primer2_odgovor (nav 0) nalepka_obstaja

/-! ## Primer 3: logotip brez osi -/

/-- Primer 3, formula: os je simetrala daljice AA'; vsaka točka simetrale je enako oddaljena od A in A'.
trditev: MAT-OS-6/simetrija#primer-3-formula
besedilo: »Os je simetrala daljice $AA'$. Vsaka točka simetrale je enako oddaljena od $A$ in $A'$: $\lvert TA'\rvert = \lvert TA\rvert$.« -/
theorem primer3_formula (hV : finrank ℝ V = 2) (s : AffineSubspace ℝ P) [Nonempty s]
    [s.direction.HasOrthogonalProjection] (hs : finrank ℝ s.direction = 1) {A : P} (hA : A ∉ s) :
    s = AffineSubspace.perpBisector A (zrc s A) ∧ ∀ T, T ∈ s ↔ dist T (zrc s A) = dist T A := by
  have h := (zrcalna_slika_iff hV s hs hA).mp rfl
  refine ⟨h, fun T => ⟨fun hT => t_na_osi s hT A, fun hT => ?_⟩⟩
  rw [h]; exact AffineSubspace.mem_perpBisector_iff_dist_eq.mpr hT.symm

example := primer3_formula Complex.finrank_real_complex (nav 5) (premica_nav 5) ni_na_nav

/-- Točka, ki ni enaka svoji sliki, ni na osi.
pomozno -/
theorem ni_na_osi (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] {A : P}
    (h : dist A (zrc s A) = 10) : A ∉ s := fun hA => by
  rw [(tocka_na_osi s A).mpr hA, dist_self] at h; norm_num at h

/-- Primer 3, korak 1: os je simetrala daljice AA'; loka s polmerom 7 > 10 : 2 = 5 okrog A in A' imata dve presečišči, premica skozi
njiju je os.
trditev: MAT-OS-6/simetrija#primer-3-korak-1
besedilo: »Os je simetrala daljice $AA'$, ker je tako določena zrcalna slika (razdelek 2). Narišemo loka z enakim polmerom okrog $A$ in $A'$, večjim od $10\,\text{cm} : 2 = 5\,\text{cm}$, npr. $7\,\text{cm}$, in povežemo presečišči.« -/
theorem primer3_korak1 (s : AffineSubspace ℝ ℂ) [Nonempty s] (hs : finrank ℝ s.direction = 1) {A : ℂ}
    (h : dist A (zrc s A) = 10) : s = AffineSubspace.perpBisector A (zrc s A) ∧ ((10 : ℝ) / 2 = 5 ∧ (5 : ℝ) < 7) ∧
      ∀ r > (5 : ℝ), ∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C (zrc s A) = r) ∧
        (dist D A = r ∧ dist D (zrc s A) = r) ∧ line[ℝ, C, D] = s := by
  have h1 := (primer3_formula Complex.finrank_real_complex s hs (ni_na_osi s h)).1
  have hne : A ≠ zrc s A := fun e => by rw [← e, dist_self] at h; norm_num at h
  refine ⟨h1, by norm_num, fun r hr => ?_⟩
  obtain ⟨C, D, hCD, hC, hD⟩ := presecisci hne (r := r) (by rw [h]; linarith)
  exact ⟨C, D, hCD, hC, hD, (premica_presecisc Complex.finrank_real_complex hne hCD hC hD).trans h1.symm⟩

/-- Zgled: A = −5, os x = 0, |AA'| = 10.
pomozno -/
theorem logotip : dist (⟨-5, 0⟩ : ℂ) (zrc (nav 0) ⟨-5, 0⟩) = 10 :=
  (dvakratna_razdalja (nav 0) _ _ (zgled_d (d := 5) (by norm_num) 0)).trans (by norm_num)

example := (primer3_korak1 (nav 0) (premica_nav 0) logotip).2.2 7 (by norm_num)

/-- Primer 3, korak 2.
trditev: MAT-OS-6/simetrija#primer-3-korak-2
besedilo: »Os razpolovi daljico $AA'$, zato je $d = 10\,\text{cm} : 2 = 5\,\text{cm}$.« -/
theorem primer3_korak2 (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] {A : P}
    (h : dist A (zrc s A) = 10) :
    midpoint ℝ A (zrc s A) ∈ s ∧ Metric.infDist A s = 10 / 2 ∧ (10 : ℝ) / 2 = 5 := by
  have h1 := (enaka_razdalja s A).2
  exact ⟨(zrc_razpolovisce s A).1, by linarith, by norm_num⟩

example := primer3_korak2 (nav 0) logotip

/-- Primer 3, odgovor.
trditev: MAT-OS-6/simetrija#primer-3-odgovor
besedilo: »$\lvert TA'\rvert = 6\,\text{cm}$. Točka $T$ leži na simetrali daljice $AA'$, zato je od $A'$ enako daleč kot od $A$. Odgovor: os je simetrala daljice $AA'$, točka $A$ je od nje oddaljena $5\,\text{cm}$, $\lvert TA'\rvert = 6\,\text{cm}$.« -/
theorem primer3_odgovor (hV : finrank ℝ V = 2) (s : AffineSubspace ℝ P) [Nonempty s]
    [s.direction.HasOrthogonalProjection] (hs : finrank ℝ s.direction = 1) {A T : P}
    (h : dist A (zrc s A) = 10) (hT : T ∈ s) (hTA : dist T A = 6) :
    s = AffineSubspace.perpBisector A (zrc s A) ∧ dist T (zrc s A) = dist T A ∧ Metric.infDist A s = 5 ∧
      dist T (zrc s A) = 6 := by
  have h1 := t_na_osi s hT A
  exact ⟨(primer3_formula hV s hs (ni_na_osi s h)).1, h1, (primer3_korak2 s h).2.1.trans (by norm_num), h1.trans hTA⟩

example := primer3_odgovor Complex.finrank_real_complex (nav 0) (premica_nav 0) (T := ⟨0, √11⟩) logotip
  ((mem_nav _ _).mpr rfl) (dist_c (by norm_num) (by
    simp only [sub_zero, Real.sq_sqrt (show (0 : ℝ) ≤ 11 by norm_num)]; norm_num))

end Evklid.Lekcije.MAT_OS_6.Simetrija
