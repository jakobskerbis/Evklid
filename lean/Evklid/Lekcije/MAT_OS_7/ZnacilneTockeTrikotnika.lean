/-
vir: content/lessons/MAT-OS-7/znacilne-tocke-trikotnika.md
sha256: 11e62d3e2684dfa96b8ad0b9374c06f20909577f350e7cebca27374de6383148
Ni v Leanu: zgodovina (Arhimed, Evklid), zgodbe (deska, helikopterska baza, park) in fizikalna trditev
»v težišču je plošča v ravnovesju«; risbe, simulacija in načrtovanje s šestilom (Preveri se 4 in 5, koraki
1–5 v »Korak za korakom«: risanje in merjenje) kot slike oziroma postopek. O središču S: »krožnica s polmerom
|SA| seka stranice« in »v enakostraničnem trikotniku S sovpada s T, v enakokrakem leži S na osi simetrije«
še ni dokazano, prav tako ne, da je S edina skupna točka simetral kotov. Pri pravokotnem trikotniku »simetrala
vsake katete je vzporedna drugi kateti in razpolovi hipotenuzo« ni dokazano kot geometrijska
trditev; dokazano je, da je razpolovišče hipotenuze O in R = c/2.
Preveri se 1 in »točke so v splošnem različne«: za T in V dokazano na protiprimeru (`tocke_razlicne`), za S ni;
dokazano je tudi, da je točka na simetrali stranice natanko tedaj, ko je enako oddaljena od krajišč. Besedilo
naloge v Primeru 2, »skladišče« kot zgodba (dokazana je lega točke O).
Model: točke so vektorji v realnem prostoru s skalarnim produktom V (ravnina je poseben primer), primeri
izpolnljivosti so v ℂ. Razpolovišče je (1/2)•(B + C) (= `midpoint`), težišče (1/3)•(A + B + C). Višina iz A
leži na premici skozi A, pravokotni na BC: točka X je na njej, ko ⟪X − A, B − C⟫ = 0. »T je znotraj« je
dokazano kot T = α·A + β·B + γ·C s pozitivnimi α, β, γ z vsoto 1. Kot ∠ je Mathlibov `EuclideanGeometry.angle`
v radianih (90° = π/2); stopinje v primerih so računane kot števila. Središče očrtane krožnice je
`Affine.Simplex.circumcenter`, središče včrtane krožnice `Affine.Simplex.incenter` s polmerom `inradius`.
»X je znotraj« je `Znotraj` (X = α·A + β·B + γ·C, α, β, γ > 0, vsota 1), »X je zunaj« je ¬ `VTrikotniku` (ni takega
zapisa niti z α, β, γ ≥ 0). Višinska točka trikotnika je `visinska t` = A + B + C − 2·O; dokazano je, da leži na vseh
treh nosilkah višin in da je v ravnini trikotnika edina taka. Dolžine (cm, km) so števila v ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.ZnacilneTockeTrikotnika

open EuclideanGeometry Complex Real
open scoped InnerProductSpace

/-- Pomožna trditev za primere: √a = b, če je b ≥ 0 in a = b².
pomozno -/
theorem koren (a b : ℝ) (hb : 0 ≤ b) (h : a = b ^ 2) : √a = b := by
  rw [h, Real.sqrt_sq hb]

/-- Pomožna trditev za priče izpolnljivosti: oglišča 4, 2i, 0 v ℂ niso kolinearna.
pomozno -/
theorem oglisca_4_2i_0 : AffineIndependent ℝ ![(4 : ℂ), 2 * I, 0] := by
  rw [affineIndependent_iff_linearIndependent_vsub ℝ _ (2 : Fin 3), Fintype.linearIndependent_iff]
  intro g hg i
  have e : (Finset.univ : Finset {x : Fin 3 // x ≠ 2}) = {⟨0, by decide⟩, ⟨1, by decide⟩} := by
    decide
  rw [e, Finset.sum_pair (by decide)] at hg
  have hre := congrArg Complex.re hg
  have him := congrArg Complex.im hg
  simp at hre him
  obtain ⟨i, hi⟩ := i
  fin_cases i
  · simpa using hre
  · simpa using him
  · exact absurd rfl hi

section Vektorji

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-! ## Težiščnice in težišče -/

/-- Razlaga (težiščnice): razpolovišče stranice BC je (1/2)·(B + C).
pomozno – zapis razpolovišča v modelu (midpoint = ½·(B + C)), orodje za ostale izreke -/
theorem razpolovisce (B C : V) : midpoint ℝ B C = (1 / 2 : ℝ) • (B + C) := by
  rw [midpoint_eq_smul_add, invOf_eq_inv, one_div]

/-- Razlaga (težiščnice) in Povzetek: težišče T = (A + B + C)/3 leži na vseh treh težiščnicah: na vsaki
je na dveh tretjinah od oglišča proti razpolovišču nasprotne stranice (težiščnice se sekajo v T).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tezisce-na-tezisnicah
besedilo: »Vse tri se sekajo v **težišču** $T$« -/
theorem tezisce_na_tezisnicah (A B C : V) :
    (1 / 3 : ℝ) • (A + B + C) = A + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (B + C) - A) ∧
      (1 / 3 : ℝ) • (A + B + C) = B + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (A + C) - B) ∧
      (1 / 3 : ℝ) • (A + B + C) = C + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (A + B) - C) := by
  refine ⟨by module, by module, by module⟩

/-- Razlaga (težiščnice), Povzetek in Primer 1 (formula): težišče deli težiščnico v razmerju 2 : 1 od
oglišča: |AT| = (2/3)·t_a in |TA₁| = (1/3)·t_a, kjer je A₁ razpolovišče BC in t_a = |AA₁|.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tezisce-deli
besedilo: »Deli jo v razmerju $2 : 1$, merjeno od oglišča.« -/
theorem tezisce_deli (A B C : V) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ ∧
      ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 1 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ := by
  have e1 : (1 / 3 : ℝ) • (A + B + C) - A = (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (B + C) - A) := by module
  have e2 : (1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C) =
      (1 / 3 : ℝ) • ((1 / 2 : ℝ) • (B + C) - A) := by module
  rw [e1, e2, norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (by norm_num : (0 : ℝ) < 2 / 3), abs_of_pos (by norm_num : (0 : ℝ) < 1 / 3)]
  exact ⟨rfl, rfl⟩

/-- Razlaga (kje ležijo točke) in Povzetek: težišče je vedno znotraj trikotnika: T = α·A + β·B + γ·C
s pozitivnimi α, β, γ (α = β = γ = 1/3) in α + β + γ = 1.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tezisce-znotraj
besedilo: »| težišče $T$ | znotraj | znotraj | znotraj |« -/
theorem tezisce_znotraj (A B C : V) :
    ∃ α β γ : ℝ, 0 < α ∧ 0 < β ∧ 0 < γ ∧ α + β + γ = 1 ∧
      (1 / 3 : ℝ) • (A + B + C) = α • A + β • B + γ • C :=
  ⟨1 / 3, 1 / 3, 1 / 3, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩

/-- Pomožna trditev (dolžina do težišča): 9·|TA|² = 2·|AB|² + 2·|AC|² − |BC|².
pomozno -/
theorem tezisce_razdalja_sq (A B C : V) :
    9 * ‖(1 / 3 : ℝ) • (A + B + C) - A‖ ^ 2 = 2 * ‖B - A‖ ^ 2 + 2 * ‖C - A‖ ^ 2 - ‖B - C‖ ^ 2 := by
  have e : (1 / 3 : ℝ) • (A + B + C) - A = (1 / 3 : ℝ) • ((B - A) + (C - A)) := by module
  have e2 : B - C = (B - A) - (C - A) := by abel
  have h1 := norm_add_sq_real (B - A) (C - A)
  have h2 := norm_sub_sq_real (B - A) (C - A)
  rw [e, e2, norm_smul, mul_pow, h1, h2, Real.norm_eq_abs,
    abs_of_pos (by norm_num : (0 : ℝ) < 1 / 3)]
  ring

/-! ## Simetrale stranic in očrtana krožnica -/

/-- Razlaga (simetrale stranic): simetrala daljice AB gre skozi njeno razpolovišče in je pravokotna na AB
(X je na njej natanko, ko je X − razpolovišče pravokoten na B − A).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#simetrala-def
besedilo: »Simetrala daljice je premica, ki je na daljico pravokotna in gre skozi njeno sredino.« -/
theorem simetrala_def (A B X : V) :
    midpoint ℝ A B ∈ AffineSubspace.perpBisector A B ∧
      (X ∈ AffineSubspace.perpBisector A B ↔ ⟪X - midpoint ℝ A B, B - A⟫_ℝ = 0) :=
  ⟨AffineSubspace.midpoint_mem_perpBisector A B, AffineSubspace.mem_perpBisector_iff_inner_eq_zero⟩

/-- Razlaga (simetrale stranic) in Preveri se 1: točka je na simetrali daljice AB natanko tedaj, ko je
enako oddaljena od krajišč A in B.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#simetrala-enako-dalec
besedilo: »Vsaka njena točka je enako oddaljena od obeh krajišč.« -/
theorem simetrala_enako_dalec (A B X : V) :
    X ∈ AffineSubspace.perpBisector A B ↔ dist X A = dist X B :=
  AffineSubspace.mem_perpBisector_iff_dist_eq

/-- Razlaga (simetrale stranic) in Povzetek: če je O na simetralah stranic AB in BC, je tudi na simetrali
AC (simetrale se sekajo v eni točki) in |OA| = |OB| = |OC|.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#simetrale-sekajo
besedilo: »Simetrale vseh treh stranic se sekajo v točki $O$, ki je zato enako oddaljena od vseh treh oglišč:« -/
theorem simetrale_sekajo (A B C O : V) (h1 : O ∈ AffineSubspace.perpBisector A B)
    (h2 : O ∈ AffineSubspace.perpBisector B C) :
    O ∈ AffineSubspace.perpBisector A C ∧ dist O A = dist O B ∧ dist O B = dist O C := by
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq] at h1 h2 ⊢
  exact ⟨h1.trans h2, h1, h2⟩
/-- Predpostavke trditve `simetrale_sekajo` se dajo izpolniti (A = 1, B = −1, C = i, O = 0 v ℂ). -/
example := simetrale_sekajo (V := ℂ) 1 (-1) I 0
  (by rw [AffineSubspace.mem_perpBisector_iff_dist_eq]; simp [Complex.dist_eq])
  (by rw [AffineSubspace.mem_perpBisector_iff_dist_eq]; simp [Complex.dist_eq])

/-! ## Višine -/

/-- Razlaga (višine) in Povzetek: če točka X leži na nosilkah višin iz A in iz B (⟪X − A, B − C⟫ = 0 in
⟪X − B, C − A⟫ = 0), leži tudi na nosilki višine iz C; zato se nosilke višin sekajo v eni točki V.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#visine-sekajo
besedilo: »Premice, na katerih ležijo višine (nosilke višin), se sekajo v eni točki.« -/
theorem visine_sekajo (A B C X : V) (ha : ⟪X - A, B - C⟫_ℝ = 0) (hb : ⟪X - B, C - A⟫_ℝ = 0) :
    ⟪X - C, A - B⟫_ℝ = 0 := by
  simp only [inner_sub_left, inner_sub_right] at ha hb ⊢
  linarith [real_inner_comm A B, real_inner_comm B C, real_inner_comm A C, real_inner_comm X A,
    real_inner_comm X B, real_inner_comm X C]
/-- Predpostavke trditve `visine_sekajo` se dajo izpolniti (A = 1, B = −1, C = i, X = i v ℂ). -/
example := visine_sekajo (V := ℂ) 1 (-1) I I (by simp [Complex.inner]) (by simp [Complex.inner])

/-! ## Pravokotni trikotnik -/

/-- Razlaga (pravokotni trikotnik), Povzetek in Primer 3: pri pravem kotu pri C (⟪A − C, B − C⟫ = 0) je
razpolovišče C₁ hipotenuze AB enako oddaljeno od A, B in C, oddaljenost je c/2. Da je zato O = C₁ in
R = c/2, dokazuje `pravokotni_O_sredisce`.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#pravokotni-razpolovisce
besedilo: »Toliko je baza oddaljena od $A$, $B$ in tudi od $C$.« -/
theorem pravokotni_O (A B C : V) (h : ⟪A - C, B - C⟫_ℝ = 0) :
    ‖A - (1 / 2 : ℝ) • (A + B)‖ = ‖A - B‖ / 2 ∧ ‖B - (1 / 2 : ℝ) • (A + B)‖ = ‖A - B‖ / 2 ∧
      ‖C - (1 / 2 : ℝ) • (A + B)‖ = ‖A - B‖ / 2 := by
  have half : ‖(1 / 2 : ℝ)‖ = 1 / 2 := by
    rw [Real.norm_eq_abs, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
  refine ⟨?_, ?_, ?_⟩
  · rw [show A - (1 / 2 : ℝ) • (A + B) = (1 / 2 : ℝ) • (A - B) by module, norm_smul, half]; ring
  · rw [show B - (1 / 2 : ℝ) • (A + B) = (1 / 2 : ℝ) • (B - A) by module, norm_smul, half,
      norm_sub_rev]; ring
  · have hn : ‖(A - C) + (B - C)‖ = ‖A - B‖ := by
      have e : A - B = (A - C) - (B - C) := by abel
      rw [e]
      have h1 := norm_add_sq_real (A - C) (B - C)
      have h2 := norm_sub_sq_real (A - C) (B - C)
      rw [h] at h1 h2
      exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp (by rw [h1, h2]; ring)
    rw [show C - (1 / 2 : ℝ) • (A + B) = (-(1 / 2) : ℝ) • ((A - C) + (B - C)) by module, norm_smul,
      norm_neg, half, hn]
    ring
/-- Predpostavka trditve `pravokotni_O` se da izpolniti (A = 1, B = −1, C = i v ℂ). -/
example := pravokotni_O (V := ℂ) 1 (-1) I (by simp [Complex.inner])

/-- Razlaga (pravokotni trikotnik), Povzetek in Primer 3: pri pravem kotu pri C je vsaka kateta višina na
drugo; C leži na vseh treh nosilkah višin.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#pravokotni-v
besedilo: »Vsaka kateta je višina na drugo kateto, zato se višine sekajo v oglišču pravega kota.« -/
theorem pravokotni_V (A B C : V) (h : ⟪A - C, B - C⟫_ℝ = 0) :
    ⟪C - A, B - C⟫_ℝ = 0 ∧ ⟪C - B, C - A⟫_ℝ = 0 ∧ ⟪C - C, A - B⟫_ℝ = 0 := by
  have e1 : C - A = -(A - C) := (neg_sub A C).symm
  have e2 : C - B = -(B - C) := (neg_sub B C).symm
  refine ⟨?_, ?_, ?_⟩
  · rw [e1, inner_neg_left, h, neg_zero]
  · rw [e1, e2, inner_neg_left, inner_neg_right, neg_neg, real_inner_comm, h]
  · rw [sub_self, inner_zero_left]
/-- Predpostavka trditve `pravokotni_V` se da izpolniti (A = 1, B = −1, C = i v ℂ). -/
example := pravokotni_V (V := ℂ) 1 (-1) I (by simp [Complex.inner])

/-! ## Enakokraki in enakostranični trikotnik -/

/-- Razlaga (posebni trikotniki) in Pogoste napake 1: težiščnica iz C je pravokotna na AB (je hkrati
višina) natanko tedaj, ko je |CA| = |CB| (enakokraki trikotnik z osnovnico AB).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tezisnica-je-visina
besedilo: »Sovpadata le, kadar ju narišemo na osnovnico enakokrakega trikotnika, in v enakostraničnem trikotniku.« -/
theorem tezisnica_je_visina (A B C : V) :
    ⟪(1 / 2 : ℝ) • (A + B) - C, A - B⟫_ℝ = 0 ↔ ‖A - C‖ = ‖B - C‖ := by
  rw [show (1 / 2 : ℝ) • (A + B) - C = (1 / 2 : ℝ) • ((A - C) + (B - C)) by module,
    show A - B = (A - C) - (B - C) by abel, real_inner_smul_left, mul_eq_zero,
    or_iff_right (by norm_num : (1 / 2 : ℝ) ≠ 0), real_inner_add_sub_eq_zero_iff]

/-- Razlaga (posebni trikotniki): v enakokrakem trikotniku (|CA| = |CB|) ležita C in razpolovišče AB na
simetrali stranice AB; ta premica je tudi nosilka višine in težiščnice iz C. Da ležijo na njej tudi T, V
in O, dokazuje `enakokraki_tocke`.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#enakokraki
besedilo: »V enakokrakem trikotniku to velja za višino na osnovnico« -/
theorem enakokraki (A B C : V) (h : ‖A - C‖ = ‖B - C‖) :
    C ∈ AffineSubspace.perpBisector A B ∧ midpoint ℝ A B ∈ AffineSubspace.perpBisector A B ∧
      ⟪(1 / 2 : ℝ) • (A + B) - C, A - B⟫_ℝ = 0 := by
  refine ⟨?_, AffineSubspace.midpoint_mem_perpBisector A B, (tezisnica_je_visina A B C).mpr h⟩
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dist_eq_norm, dist_eq_norm, norm_sub_rev,
    norm_sub_rev C B, h]
/-- Predpostavka trditve `enakokraki` se da izpolniti (A = 1, B = −1, C = i v ℂ). -/
example := enakokraki (V := ℂ) 1 (-1) I (by
  rw [← norm_neg ((-1 : ℂ) - I)]
  ring_nf
  rw [← Complex.norm_conj]
  simp)

/-- Razlaga (posebni trikotniki): v enakokrakem trikotniku (|CA| = |CB|) ležijo na simetrali osnovnice AB
(osi simetrije) težišče T in vsaka točka X na nosilkah višin iz A in B (višinska točka V); središče O
očrtane krožnice leži na njej po `ocrtana`.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#enakokraki-tocke
besedilo: »ležijo na njeni nosilki, ki je os simetrije.« -/
theorem enakokraki_tocke (A B C X : V) (h : ‖A - C‖ = ‖B - C‖) (ha : ⟪X - A, B - C⟫_ℝ = 0)
    (hb : ⟪X - B, C - A⟫_ℝ = 0) :
    (1 / 3 : ℝ) • (A + B + C) ∈ AffineSubspace.perpBisector A B ∧
      X ∈ AffineSubspace.perpBisector A B := by
  constructor
  · rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dist_eq_norm, dist_eq_norm]
    have dA := tezisce_razdalja_sq A B C
    have dB := tezisce_razdalja_sq B A C
    rw [show B + A + C = A + B + C by abel] at dB
    have e1 : ‖B - A‖ = ‖A - B‖ := norm_sub_rev _ _
    have e2 : ‖C - A‖ = ‖A - C‖ := norm_sub_rev _ _
    have e3 : ‖C - B‖ = ‖B - C‖ := norm_sub_rev _ _
    have e4 : ‖A - C‖ = ‖B - C‖ := h
    rw [e1, e2] at dA
    rw [e3] at dB
    rw [e4] at dA dB
    exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp (by linarith)
  · have hc := visine_sekajo A B C X ha hb
    have hC := (enakokraki A B C h).1
    rw [AffineSubspace.mem_perpBisector_iff_inner_eq_zero] at hC ⊢
    simp only [vsub_eq_sub] at hC ⊢
    rw [show X - midpoint ℝ A B = (X - C) + (C - midpoint ℝ A B) by abel, inner_add_left, hC,
      add_zero, show B - A = -(A - B) by abel, inner_neg_right, hc, neg_zero]
/-- Predpostavke trditve `enakokraki_tocke` se dajo izpolniti (A = 1, B = −1, C = i, X = i v ℂ). -/
example := enakokraki_tocke (V := ℂ) 1 (-1) I I (by
    rw [← norm_neg ((-1 : ℂ) - I)]
    ring_nf
    rw [← Complex.norm_conj]
    simp)
  (by simp [Complex.inner]) (by simp [Complex.inner])

/-- Razlaga (posebni trikotniki) in Povzetek: v enakostraničnem trikotniku je težišče T enako oddaljeno
od vseh oglišč (je središče očrtane krožnice) in leži na vseh treh nosilkah višin (je višinska točka).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#enakostranicni
besedilo: »V enakostraničnem trikotniku je vsaka višina hkrati težiščnica, simetrala stranice« -/
theorem enakostranicni (A B C : V) (s : ℝ) (h1 : ‖A - B‖ = s) (h2 : ‖B - C‖ = s) (h3 : ‖C - A‖ = s) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = ‖(1 / 3 : ℝ) • (A + B + C) - B‖ ∧
      ‖(1 / 3 : ℝ) • (A + B + C) - B‖ = ‖(1 / 3 : ℝ) • (A + B + C) - C‖ ∧
      ⟪(1 / 3 : ℝ) • (A + B + C) - A, B - C⟫_ℝ = 0 ∧ ⟪(1 / 3 : ℝ) • (A + B + C) - B, C - A⟫_ℝ = 0 ∧
      ⟪(1 / 3 : ℝ) • (A + B + C) - C, A - B⟫_ℝ = 0 := by
  have dA := tezisce_razdalja_sq A B C
  have dB := tezisce_razdalja_sq B A C
  have dC := tezisce_razdalja_sq C A B
  rw [show B + A + C = A + B + C by abel] at dB
  rw [show C + A + B = A + B + C by abel] at dC
  have s1 : ‖B - A‖ = s := by rw [norm_sub_rev]; exact h1
  have s2 : ‖C - B‖ = s := by rw [norm_sub_rev]; exact h2
  have s3 : ‖A - C‖ = s := by rw [norm_sub_rev]; exact h3
  rw [s1, h3, h2] at dA
  rw [h1, s2, s3] at dB
  rw [s3, h2, h1] at dC
  have hA_B : ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = ‖(1 / 3 : ℝ) • (A + B + C) - B‖ :=
    (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp (by linarith)
  have hB_C : ‖(1 / 3 : ℝ) • (A + B + C) - B‖ = ‖(1 / 3 : ℝ) • (A + B + C) - C‖ :=
    (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp (by linarith)
  have tA : ⟪(1 / 3 : ℝ) • (A + B + C) - A, B - C⟫_ℝ = 0 := by
    rw [show (1 / 3 : ℝ) • (A + B + C) - A = (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (B + C) - A) by module,
      real_inner_smul_left, (tezisnica_je_visina B C A).mpr (by rw [s1, h3]), mul_zero]
  have tB : ⟪(1 / 3 : ℝ) • (A + B + C) - B, C - A⟫_ℝ = 0 := by
    rw [show (1 / 3 : ℝ) • (A + B + C) - B = (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (C + A) - B) by module,
      real_inner_smul_left, (tezisnica_je_visina C A B).mpr (by rw [s2, h1]), mul_zero]
  exact ⟨hA_B, hB_C, tA, tB, visine_sekajo A B C _ tA tB⟩
/-- Predpostavke trditve `enakostranicni` se dajo izpolniti (A = 0, B = 2, C = 1 + √3·i v ℂ, s = 2). -/
example := enakostranicni (V := ℂ) 0 2 (1 + (√3 : ℝ) * I) 2 (by simp)
  (by
    have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    rw [Complex.norm_eq_sqrt_sq_add_sq]
    apply koren _ _ (by norm_num)
    simp
    linarith)
  (by
    have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    rw [Complex.norm_eq_sqrt_sq_add_sq]
    apply koren _ _ (by norm_num)
    simp
    linarith)

end Vektorji

/-! ## Očrtana krožnica (Mathlibov circumcenter) -/

section Ravnina

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
  [NormedAddTorsor V P]

/-- Razlaga (simetrale stranic) in Povzetek: vsak trikotnik ima središče očrtane krožnice O z
|OA| = |OB| = |OC| = R; O leži na simetralah vseh treh stranic.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#ocrtana
besedilo: »Krožnica s središčem $O$ in polmerom $R$ gre skozi vsa tri oglišča.« -/
theorem ocrtana (t : Affine.Triangle ℝ P) :
    dist (t.points 0) t.circumcenter = t.circumradius ∧
      dist (t.points 1) t.circumcenter = t.circumradius ∧
      dist (t.points 2) t.circumcenter = t.circumradius ∧
      t.circumcenter ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1) ∧
      t.circumcenter ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2) ∧
      t.circumcenter ∈ AffineSubspace.perpBisector (t.points 0) (t.points 2) := by
  simp only [Affine.Simplex.dist_circumcenter_eq_circumradius, AffineSubspace.mem_perpBisector_iff_dist_eq',
    and_self]

/-- Binder `t` trditve `ocrtana` se da izpolniti (trikotnik z oglišči 4, 2i, 0 v ℂ). -/
example := ocrtana (V := ℂ) (P := ℂ) ⟨_, oglisca_4_2i_0⟩

/-- Razlaga (simetrale stranic): središče očrtane krožnice je edina točka ravnine trikotnika, ki je enako
oddaljena od vseh treh oglišč.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#ocrtana-enolicna
besedilo: »Točka, enako oddaljena od vseh treh oglišč, je središče očrtane krožnice $O$.« -/
theorem ocrtana_enolicna (t : Affine.Triangle ℝ P) (p : P) (hp : p ∈ affineSpan ℝ (Set.range t.points))
    (r : ℝ) (hr : ∀ i, dist (t.points i) p = r) : p = t.circumcenter ∧ r = t.circumradius :=
  ⟨t.eq_circumcenter_of_dist_eq hp hr, t.eq_circumradius_of_dist_eq hp hr⟩
/-- Predpostavke trditve `ocrtana_enolicna` se dajo izpolniti (trikotnik 4, 2i, 0 v ℂ, p = O, r = R). -/
example := ocrtana_enolicna (V := ℂ) (P := ℂ) ⟨_, oglisca_4_2i_0⟩ _
  (Affine.Simplex.circumcenter_mem_affineSpan _) _
  (fun i => Affine.Simplex.dist_circumcenter_eq_circumradius _ i)

/-- Primer 2 (formula): v trikotniku (B ≠ A) je γ = 180° − α − β, tj. ∠BCA = π − ∠ABC − ∠CAB.
(Trditev velja tudi, če C sovpada z A ali B, a le zaradi dogovora, da je kot z ničelnim vektorjem π/2;
za pravi trikotnik je C ≠ A, B.)
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tretji-kot
besedilo: »$\gamma = 180^\circ - \alpha - \beta$« -/
theorem tretji_kot (A B C : P) (h : B ≠ A) : ∠ B C A = π - ∠ A B C - ∠ C A B := by
  have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h
  linarith
/-- Predpostavka trditve `tretji_kot` se da izpolniti (A = 0, B = 1 v ℂ). -/
example := tretji_kot (V := ℂ) (P := ℂ) 0 1 I one_ne_zero

/-- Korak za korakom: trikotnik s stranicami |AB| = 10, |BC| = 6, |CA| = 8 ima pri C pravi kot
(6² + 8² = 10²).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#sss-pravokotni
besedilo: »Dobiš $90^\circ$, trikotnik je pravokotni.« -/
theorem sss_pravokotni (A B C : P) (hAB : dist A B = 10) (hBC : dist B C = 6) (hCA : dist C A = 8) :
    ∠ A C B = π / 2 := by
  rw [← EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two, hAB, dist_comm A C,
    hCA, hBC]
  norm_num
/-- Predpostavke trditve `sss_pravokotni` se dajo izpolniti (A = 8i, B = 6, C = 0 v ℂ). -/
example := sss_pravokotni (V := ℂ) (P := ℂ) (8 * I) 6 0
  (by
    rw [Complex.dist_eq_re_im]
    apply koren _ _ (by norm_num)
    simp
    norm_num)
  (by simp) (by simp)

end Ravnina

/-! ## Pravokotni trikotnik: O je razpolovišče hipotenuze -/

section RavninaV

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga (pravokotni trikotnik), Povzetek in Primer 3: pri pravem kotu pri oglišču C = t.points 2 je
središče očrtane krožnice O razpolovišče hipotenuze AB in R = c/2 (iz `pravokotni_O` in enoličnosti
`ocrtana_enolicna`).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#pravokotni-o
besedilo: »zato se simetrali sekata na sredini hipotenuze $c$. Tam je $O$, zato je $R = \dfrac{c}{2}$.« -/
theorem pravokotni_O_sredisce (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧
      t.circumradius = ‖t.points 0 - t.points 1‖ / 2 := by
  have hm : midpoint ℝ (t.points 0) (t.points 1) ∈ affineSpan ℝ (Set.range t.points) := by
    apply affineSpan_pair_le_of_mem_of_mem (mem_affineSpan ℝ (Set.mem_range_self 0))
      (mem_affineSpan ℝ (Set.mem_range_self 1))
    exact AffineMap.lineMap_mem_affineSpan_pair _ _ _
  have hO := pravokotni_O (t.points 0) (t.points 1) (t.points 2) h
  have hd : ∀ i, dist (t.points i) (midpoint ℝ (t.points 0) (t.points 1)) =
      ‖t.points 0 - t.points 1‖ / 2 := by
    intro i
    rw [dist_eq_norm, razpolovisce]
    fin_cases i
    · exact hO.1
    · exact hO.2.1
    · exact hO.2.2
  obtain ⟨h1, h2⟩ := ocrtana_enolicna t _ hm _ hd
  exact ⟨h1.symm, h2.symm⟩
/-- Predpostavka trditve `pravokotni_O_sredisce` se da izpolniti: trikotnik z oglišči 4, 2i, 0 v ℂ
(oglišča niso kolinearna) ima pravi kot pri tretjem oglišču 0. -/
example := pravokotni_O_sredisce (V := ℂ) ⟨_, oglisca_4_2i_0⟩ (by simp [Complex.inner])

end RavninaV

/-! ## Težišče, lega točk O, V, S in rešeni primeri v trikotniku -/

section Lega

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga (težiščnice): |AT| = (2/3)·t_a, kjer je T = (A + B + C)/3 in t_a = |AA₁|, A₁ = (B + C)/2.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#at-dve-tretjini
besedilo: »$$|AT| = \frac{2}{3}\, t_a$$« -/
theorem at_dve_tretjini (A B C : V) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ := (tezisce_deli A B C).1

/-- Razlaga (težiščnice): |TA₁| = (1/3)·t_a; preostali del težiščnice, |AT| + |TA₁| = t_a.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#ta1-tretjina
besedilo: »$$|TA_1| = \frac{1}{3}\, t_a$$« -/
theorem ta1_tretjina (A B C : V) :
    ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 1 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ ∧
      ‖(1 / 3 : ℝ) • (A + B + C) - A‖ + ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ =
        ‖(1 / 2 : ℝ) • (B + C) - A‖ := by
  obtain ⟨a, b⟩ := tezisce_deli A B C
  exact ⟨b, by rw [a, b]; ring⟩

/-- Trikotnik v ℂ z oglišči a, b, 0 (determinanta ≠ 0) ni izrojen.
pomozno – konkretni trikotniki za izpolnljivost -/
theorem neodvisna (a b : ℂ) (h : a.re * b.im - a.im * b.re ≠ 0) : AffineIndependent ℝ ![a, b, 0] := by
  rw [affineIndependent_iff_linearIndependent_vsub ℝ _ (2 : Fin 3), Fintype.linearIndependent_iff]
  intro g hg i
  have e : (Finset.univ : Finset {x : Fin 3 // x ≠ 2}) = {⟨0, by decide⟩, ⟨1, by decide⟩} := by
    decide
  rw [e, Finset.sum_pair (by decide)] at hg
  have hre := congrArg Complex.re hg; have him := congrArg Complex.im hg; simp at hre him
  have h0 : g ⟨0, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination b.im * hre - b.re * him
  have h1 : g ⟨1, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination a.re * him - a.im * hre
  obtain ⟨i, hi⟩ := i
  fin_cases i
  · exact (mul_eq_zero.1 h0).resolve_right h
  · exact (mul_eq_zero.1 h1).resolve_right h
  · exact absurd rfl hi

/-- Trikotnik v ℂ z oglišči A = a, B = b, C = 0. -/
noncomputable def trik (a b : ℂ) (h : a.re * b.im - a.im * b.re ≠ 0) : Affine.Triangle ℝ ℂ :=
  ⟨![a, b, 0], neodvisna a b h⟩

/-- X je v notranjosti trikotnika ABC: X = α·A + β·B + γ·C z α, β, γ > 0 in vsoto 1. -/
def Znotraj (A B C X : V) : Prop :=
  ∃ α β γ : ℝ, 0 < α ∧ 0 < β ∧ 0 < γ ∧ α + β + γ = 1 ∧ X = α • A + β • B + γ • C

/-- X je v trikotniku ABC ali na robu: X = α·A + β·B + γ·C z α, β, γ ≥ 0 in vsoto 1 (»zunaj« je ¬ VTrikotniku). -/
def VTrikotniku (A B C X : V) : Prop :=
  ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ X = α • A + β • B + γ • C

/-- Višinska točka trikotnika: A + B + C − 2·O. -/
noncomputable def visinska (t : Affine.Triangle ℝ V) : V :=
  t.points 0 + t.points 1 + t.points 2 - (2 : ℝ) • t.circumcenter

/-- Točka v ravnini trikotnika je α·A + β·B + γ·C z vsoto α + β + γ = 1.
pomozno – orodje za lego točk -/
theorem ravnina (t : Affine.Triangle ℝ V) {X : V} (h : X ∈ affineSpan ℝ (Set.range t.points)) :
    ∃ α β γ : ℝ, α + β + γ = 1 ∧ X = α • t.points 0 + β • t.points 1 + γ • t.points 2 := by
  obtain ⟨w, hw, rfl⟩ := eq_affineCombination_of_mem_affineSpan_of_fintype h
  refine ⟨w 0, w 1, w 2, by simpa [Fin.sum_univ_three] using hw, ?_⟩
  rw [Finset.affineCombination_eq_linear_combination _ _ _ hw, Fin.sum_univ_three]

/-- Skalarna produkta stranic iz C s krajišči: 2·⟪O − C, A − C⟫ = |AC|² in 2·⟪O − C, B − C⟫ = |BC|².
pomozno – orodje za lego točke O -/
theorem O_enacbi (t : Affine.Triangle ℝ V) :
    2 * ⟪t.circumcenter - t.points 2, t.points 0 - t.points 2⟫_ℝ =
        ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ ∧
      2 * ⟪t.circumcenter - t.points 2, t.points 1 - t.points 2⟫_ℝ =
        ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ := by
  have key : ∀ i, 2 * ⟪t.circumcenter - t.points 2, t.points i - t.points 2⟫_ℝ =
      ⟪t.points i - t.points 2, t.points i - t.points 2⟫_ℝ := by
    intro i
    have h : ‖(t.circumcenter - t.points 2) - (t.points i - t.points 2)‖ = ‖t.circumcenter - t.points 2‖ := by
      rw [sub_sub_sub_cancel_right, ← dist_eq_norm, ← dist_eq_norm, dist_comm, dist_comm _ (t.points 2),
        t.dist_circumcenter_eq_circumradius, t.dist_circumcenter_eq_circumradius]
    have e := norm_sub_sq_real (t.circumcenter - t.points 2) (t.points i - t.points 2)
    rw [h] at e; rw [real_inner_self_eq_norm_sq]; linarith
  exact ⟨key 0, key 1⟩

/-- Algebra za O: iz enačb za ⟪x, a⟫, ⟪x, b⟫ pri x = α·a + β·b (D = |a|²|b|² − ⟪a, b⟫²).
pomozno – orodje za lego točke O -/
theorem racun_O (A2 B2 p α β : ℝ) (h1 : 2 * (α * A2 + β * p) = A2) (h2 : 2 * (α * p + β * B2) = B2) :
    (A2 * B2 - p ^ 2) * α = B2 * (A2 - p) / 2 ∧ (A2 * B2 - p ^ 2) * β = A2 * (B2 - p) / 2 ∧
      (A2 * B2 - p ^ 2) * (1 - α - β) = p * ((A2 - p) + (B2 - p)) / 2 := by
  refine ⟨by linear_combination B2 / 2 * h1 - p / 2 * h2, by linear_combination A2 / 2 * h2 - p / 2 * h1, ?_⟩
  linear_combination (p / 2 - B2 / 2) * h1 + (p / 2 - A2 / 2) * h2

/-- Algebra za V: iz ⟪x, a⟫ = ⟪x, b⟫ = ⟪a, b⟫ pri x = α·a + β·b.
pomozno – orodje za lego točke V -/
theorem racun_V (A2 B2 p α β : ℝ) (h1 : α * A2 + β * p = p) (h2 : α * p + β * B2 = p) :
    (A2 * B2 - p ^ 2) * α = p * (B2 - p) ∧ (A2 * B2 - p ^ 2) * β = p * (A2 - p) ∧
      (A2 * B2 - p ^ 2) * (1 - α - β) = (A2 - p) * (B2 - p) := by
  refine ⟨by linear_combination B2 * h1 - p * h2, by linear_combination A2 * h2 - p * h1, ?_⟩
  linear_combination (p - B2) * h1 + (p - A2) * h2

/-- Zapis X = α·A + β·B + γ·C z vsoto 1 da X − C = α·(A − C) + β·(B − C).
pomozno – orodje za lego točk -/
theorem razlika {A B C X : V} {α β γ : ℝ} (hs : α + β + γ = 1) (hX : X = α • A + β • B + γ • C) :
    X - C = α • (A - C) + β • (B - C) := by
  rw [hX, show γ = 1 - α - β by linarith]; module

/-- Skalarna produkta točke x = α·a + β·b.
pomozno – orodje za lego točk -/
theorem produkta (a b : V) (α β : ℝ) :
    ⟪α • a + β • b, a⟫_ℝ = α * ⟪a, a⟫_ℝ + β * ⟪a, b⟫_ℝ ∧
      ⟪α • a + β • b, b⟫_ℝ = α * ⟪a, b⟫_ℝ + β * ⟪b, b⟫_ℝ := by
  simp only [inner_add_left, real_inner_smul_left, real_inner_comm a b, and_self]

/-- Predznaki skalarnih produktov: pri oglišču Y je kot oster, pravi, top, ko je ⟪X − Y, Z − Y⟫ > 0, = 0, < 0.
pomozno – prevod med koti in skalarnimi produkti -/
theorem kot_predznak (X Y Z : V) : (∠ X Y Z < π / 2 ↔ 0 < ⟪X - Y, Z - Y⟫_ℝ) ∧
    (∠ X Y Z = π / 2 ↔ ⟪X - Y, Z - Y⟫_ℝ = 0) ∧ (π / 2 < ∠ X Y Z ↔ ⟪X - Y, Z - Y⟫_ℝ < 0) := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  refine ⟨?_, InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _ |>.symm,
    InnerProductGeometry.inner_neg_iff_pi_div_two_lt_angle.symm⟩
  rw [← not_le, ← InnerProductGeometry.inner_nonpos_iff_pi_div_two_le_angle, not_le]

/-- V trikotniku je D = |AC|²·|BC|² − ⟪A − C, B − C⟫² > 0.
pomozno – orodje za lego točk -/
theorem determinanta (t : Affine.Triangle ℝ V) :
    0 < ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ * ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ -
      ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ ^ 2 := by
  have hn : ¬ Collinear ℝ ({t.points 0, t.points 2, t.points 1} : Set V) := by
    rw [Set.pair_comm]
    exact (affineIndependent_iff_not_collinear_of_ne (by decide) (by decide) (by decide)).mp t.independent
  have s := EuclideanGeometry.sin_pos_of_not_collinear hn
  have e := InnerProductGeometry.sin_angle_mul_norm_mul_norm (t.points 0 - t.points 2) (t.points 1 - t.points 2)
  have a : 0 < ‖t.points 0 - t.points 2‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (t.independent.injective.ne (by decide)))
  have b : 0 < ‖t.points 1 - t.points 2‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (t.independent.injective.ne (by decide)))
  simp only [EuclideanGeometry.angle, vsub_eq_sub] at s
  have k : 0 < √(⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ *
      ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ - ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ *
        ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ) := by rw [← e]; positivity
  rw [pow_two]; exact Real.sqrt_pos.mp k

/-- V trikotniku je težišče edina skupna točka premic skozi A in A₁ ter skozi B in B₁.
pomozno – enoličnost presečišča težiščnic, orodje za `povzetek_tezisce` -/
theorem tezisce_edino (t : Affine.Triangle ℝ V) (X : V) (r s : ℝ)
    (h1 : X = t.points 0 + r • ((1 / 2 : ℝ) • (t.points 1 + t.points 2) - t.points 0))
    (h2 : X = t.points 1 + s • ((1 / 2 : ℝ) • (t.points 0 + t.points 2) - t.points 1)) :
    X = (1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2) := by
  have hd := determinanta t
  set A := t.points 0
  set B := t.points 1
  set C := t.points 2
  have e : (1 - r - s / 2) • (A - C) + (r / 2 - 1 + s) • (B - C) = 0 := by
    have : X - X = 0 := sub_self X
    nth_rewrite 1 [h1] at this; rw [h2] at this
    rw [← this]; module
  have a := congrArg (fun v => ⟪v, A - C⟫_ℝ) e
  have b := congrArg (fun v => ⟪v, B - C⟫_ℝ) e
  simp only [(produkta _ _ _ _).1, (produkta _ _ _ _).2, inner_zero_left] at a b
  have x0 : (1 - r - s / 2) = 0 := by
    apply (mul_eq_zero.mp _).resolve_right hd.ne'
    linear_combination ⟪B - C, B - C⟫_ℝ * a - ⟪A - C, B - C⟫_ℝ * b
  have y0 : (r / 2 - 1 + s) = 0 := by
    apply (mul_eq_zero.mp _).resolve_right hd.ne'
    linear_combination ⟪A - C, A - C⟫_ℝ * b - ⟪A - C, B - C⟫_ℝ * a
  have hr : r = 2 / 3 := by linarith
  rw [h1, hr]; module

/-- Povzetek: T leži na vseh treh težiščnicah in vsako deli v razmerju 2 : 1 od oglišča (|AT| = 2·|TA₁| itd.),
|AT| = (2/3)·t_a. Če A, B, C niso na isti premici, je T edina skupna točka nosilk težiščnic iz A in iz B.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#povzetek-tezisce
besedilo: »Težiščnice (iz oglišča do sredine nasprotne stranice) se sekajo v težišču $T$, ki jih deli v razmerju $2 : 1$ od oglišča: $|AT| = \dfrac{2}{3}\, t_a$.« -/
theorem povzetek_tezisce (A B C : V) :
    ((1 / 3 : ℝ) • (A + B + C) = A + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (B + C) - A) ∧
      (1 / 3 : ℝ) • (A + B + C) = B + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (A + C) - B) ∧
      (1 / 3 : ℝ) • (A + B + C) = C + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • (A + B) - C)) ∧
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 * ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ ∧
    ‖(1 / 3 : ℝ) • (A + B + C) - B‖ = 2 * ‖(1 / 2 : ℝ) • (A + C) - (1 / 3 : ℝ) • (A + B + C)‖ ∧
    ‖(1 / 3 : ℝ) • (A + B + C) - C‖ = 2 * ‖(1 / 2 : ℝ) • (A + B) - (1 / 3 : ℝ) • (A + B + C)‖ ∧
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ ∧
    (AffineIndependent ℝ ![A, B, C] → ∀ (X : V) (r s : ℝ), X = A + r • ((1 / 2 : ℝ) • (B + C) - A) →
      X = B + s • ((1 / 2 : ℝ) • (A + C) - B) → X = (1 / 3 : ℝ) • (A + B + C)) := by
  obtain ⟨a, a'⟩ := tezisce_deli A B C
  obtain ⟨b, b'⟩ := tezisce_deli B A C
  obtain ⟨c, c'⟩ := tezisce_deli C A B
  rw [show B + A + C = A + B + C by abel] at b b'
  rw [show C + A + B = A + B + C by abel] at c c'
  refine ⟨tezisce_na_tezisnicah A B C, ?_, ?_, ?_, a, fun h X r s h1 h2 => tezisce_edino ⟨_, h⟩ X r s h1 h2⟩
  · rw [a, a']; ring
  · rw [b, b']; ring
  · rw [c, c']; ring

/-- Predpostavke zadnjega dela `povzetek_tezisce` se dajo izpolniti (oglišča 4, 2i, 0 in X = T, r = s = 2/3). -/
example := (povzetek_tezisce (4 : ℂ) (2 * I) 0).2.2.2.2.2 oglisca_4_2i_0 _ (2 / 3) (2 / 3)
  (tezisce_na_tezisnicah _ _ _).1 (tezisce_na_tezisnicah _ _ _).2.1

/-- Koeficienti točk O in V v zapisu α·A + β·B + γ·C, pomnoženi z D > 0.
pomozno – orodje za lego točk O in V -/
theorem koeficienti (t : Affine.Triangle ℝ V) {α β γ : ℝ} (hs : α + β + γ = 1) :
    let A2 := ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ
    let B2 := ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ
    let p := ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ
    (t.circumcenter = α • t.points 0 + β • t.points 1 + γ • t.points 2 →
      (A2 * B2 - p ^ 2) * α = B2 * (A2 - p) / 2 ∧ (A2 * B2 - p ^ 2) * β = A2 * (B2 - p) / 2 ∧
        (A2 * B2 - p ^ 2) * γ = p * ((A2 - p) + (B2 - p)) / 2) ∧
    (visinska t = α • t.points 0 + β • t.points 1 + γ • t.points 2 →
      (A2 * B2 - p ^ 2) * α = p * (B2 - p) ∧ (A2 * B2 - p ^ 2) * β = p * (A2 - p) ∧
        (A2 * B2 - p ^ 2) * γ = (A2 - p) * (B2 - p)) := by
  intro A2 B2 p
  have hγ : γ = 1 - α - β := by linarith
  obtain ⟨o1, o2⟩ := O_enacbi t
  obtain ⟨q1, q2⟩ := produkta (t.points 0 - t.points 2) (t.points 1 - t.points 2) α β
  constructor
  · intro h
    rw [razlika hs h, q1] at o1
    rw [razlika hs h, q2] at o2
    rw [hγ]; exact racun_O A2 B2 p α β o1 o2
  · intro h
    have r := razlika hs h
    have e : visinska t - t.points 2 = (t.points 0 - t.points 2) + (t.points 1 - t.points 2) -
        (2 : ℝ) • (t.circumcenter - t.points 2) := by unfold visinska; module
    rw [← r, e, inner_sub_left, inner_add_left, real_inner_smul_left, o1,
      real_inner_comm (t.points 0 - t.points 2) (t.points 1 - t.points 2)] at q1
    rw [← r, e, inner_sub_left, inner_add_left, real_inner_smul_left, o2] at q2
    rw [hγ]; exact racun_V A2 B2 p α β (by simp only [A2, p]; linarith) (by simp only [B2, p]; linarith)

/-- Ostra kota pri A in B: |AC|² − ⟪A − C, B − C⟫ = ⟪B − A, C − A⟫ in |BC|² − ⟪A − C, B − C⟫ = ⟪A − B, C − B⟫.
pomozno – orodje za lego točk -/
theorem robova (A B C : V) : ⟪A - C, A - C⟫_ℝ - ⟪A - C, B - C⟫_ℝ = ⟪B - A, C - A⟫_ℝ ∧
    ⟪B - C, B - C⟫_ℝ - ⟪A - C, B - C⟫_ℝ = ⟪A - B, C - B⟫_ℝ := by
  simp only [inner_sub_left, inner_sub_right, real_inner_comm A B, real_inner_comm A C, real_inner_comm B C]
  constructor <;> ring

/-- V je v ravnini trikotnika s koeficienti 1 − 2α, 1 − 2β, 1 − 2γ, če so α, β, γ koeficienti točke O.
pomozno – orodje za lego točke V -/
theorem visinska_ravnina (t : Affine.Triangle ℝ V) :
    ∃ α β γ : ℝ, α + β + γ = 1 ∧ visinska t = α • t.points 0 + β • t.points 1 + γ • t.points 2 := by
  obtain ⟨α, β, γ, hs, h⟩ := ravnina t t.circumcenter_mem_affineSpan
  refine ⟨1 - 2 * α, 1 - 2 * β, 1 - 2 * γ, by linarith, ?_⟩
  unfold visinska; rw [h]; module

/-- Razlaga (lega, tabela), Pogoste napake 5, Primer 2 in Kot zgodba: O je v ostrokotnem trikotniku znotraj, v
pravokotnem (pravi kot pri C) na sredini hipotenuze AB, v topokotnem (topi kot pri C) pa zunaj, onkraj stranice AB
(koeficient pri C je negativen, pri A in B pozitiven).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#lega-o
besedilo: »| središče očrtane $O$ | znotraj | sredina hipotenuze | zunaj |« -/
theorem lega_O (t : Affine.Triangle ℝ V) :
    (∠ (t.points 1) (t.points 0) (t.points 2) < π / 2 → ∠ (t.points 0) (t.points 1) (t.points 2) < π / 2 →
      ∠ (t.points 0) (t.points 2) (t.points 1) < π / 2 →
      Znotraj (t.points 0) (t.points 1) (t.points 2) t.circumcenter) ∧
    (∠ (t.points 0) (t.points 2) (t.points 1) = π / 2 → t.circumcenter = midpoint ℝ (t.points 0) (t.points 1)) ∧
    (π / 2 < ∠ (t.points 0) (t.points 2) (t.points 1) →
      ¬ VTrikotniku (t.points 0) (t.points 1) (t.points 2) t.circumcenter ∧
      ∃ α β γ : ℝ, 0 < α ∧ 0 < β ∧ γ < 0 ∧ α + β + γ = 1 ∧
        t.circumcenter = α • t.points 0 + β • t.points 1 + γ • t.points 2) := by
  have hD := determinanta t
  obtain ⟨α, β, γ, hs, h⟩ := ravnina t t.circumcenter_mem_affineSpan
  obtain ⟨ka, kb, kc⟩ := (koeficienti t hs).1 h
  obtain ⟨r1, r2⟩ := robova (t.points 0) (t.points 1) (t.points 2)
  have A2 : 0 ≤ ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ := real_inner_self_nonneg
  have B2 : 0 ≤ ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ := real_inner_self_nonneg
  have poz : ∀ x : ℝ, 0 < (⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ *
      ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ -
      ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ ^ 2) * x → 0 < x :=
    fun x hx => pos_of_mul_pos_right hx hD.le
  refine ⟨fun hA hB hC => ?_, fun hC => ?_, fun hC => ?_⟩
  · rw [(kot_predznak _ _ _).1, ← r1] at hA
    rw [(kot_predznak _ _ _).1, ← r2] at hB
    rw [(kot_predznak _ _ _).1] at hC
    refine ⟨α, β, γ, poz α ?_, poz β ?_, poz γ ?_, hs, h⟩
    · rw [ka]; exact div_pos (mul_pos (by linarith) hA) two_pos
    · rw [kb]; exact div_pos (mul_pos (by linarith) hB) two_pos
    · rw [kc]; exact div_pos (mul_pos hC (by linarith)) two_pos
  · exact (pravokotni_O_sredisce t ((kot_predznak _ _ _).2.1.mp hC)).1
  · rw [(kot_predznak _ _ _).2.2] at hC
    have hA : 0 < ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ := by
      refine lt_of_le_of_ne A2 fun e => ?_
      rw [← e] at hD; nlinarith [sq_nonneg ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ]
    have hB : 0 < ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ := by
      refine lt_of_le_of_ne B2 fun e => ?_
      rw [← e] at hD; nlinarith [sq_nonneg ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ]
    have neg : ∀ {x : ℝ}, (⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ *
        ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ -
        ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ ^ 2) * x = ⟪t.points 0 - t.points 2,
          t.points 1 - t.points 2⟫_ℝ * ((⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ -
          ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ) + (⟪t.points 1 - t.points 2,
          t.points 1 - t.points 2⟫_ℝ - ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ)) / 2 → x < 0 := by
      intro x hx
      by_contra hx0
      have := mul_nonneg hD.le (not_lt.mp hx0)
      rw [hx] at this
      exact absurd this (not_le.mpr (div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hC (by linarith)) two_pos))
    refine ⟨?_, α, β, γ, poz α ?_, poz β ?_, neg kc, hs, h⟩
    · rintro ⟨x, y, z, -, -, hz, hs', h'⟩
      exact absurd (neg ((koeficienti t hs').1 h').2.2) (not_lt.mpr hz)
    · rw [ka]; exact div_pos (mul_pos hB (by linarith)) two_pos
    · rw [kb]; exact div_pos (mul_pos hA (by linarith)) two_pos

/-- Ostrokotni trikotnik 2, 1 + 2i, 0.
pomozno – priča za izpolnljivost -/
theorem ostrokotni_t : ∠ (2 : ℂ) 0 (1 + 2 * I) < π / 2 ∧ ∠ (1 + 2 * I : ℂ) 2 0 < π / 2 ∧
    ∠ (2 : ℂ) (1 + 2 * I) 0 < π / 2 := by
  refine ⟨(kot_predznak _ _ _).1.mpr ?_, (kot_predznak _ _ _).1.mpr ?_, (kot_predznak _ _ _).1.mpr ?_⟩ <;>
    simp [Complex.inner] <;> norm_num

/-- Topokotni trikotnik 2, −1 + i, 0 (topi kot pri 0) in pravokotni 4, 2i, 0.
pomozno – priča za izpolnljivost -/
theorem topokotni_t : π / 2 < ∠ (2 : ℂ) 0 (-1 + I) ∧ ∠ (4 : ℂ) 0 (2 * I) = π / 2 := by
  refine ⟨(kot_predznak _ _ _).2.2.mpr ?_, (kot_predznak _ _ _).2.1.mpr ?_⟩ <;> simp [Complex.inner]

example := (lega_O (trik 2 (1 + 2 * I) (by simp))).1 (ostrokotni_t.2.1) (ostrokotni_t.2.2) (ostrokotni_t.1)

example := (lega_O (trik 4 (2 * I) (by simp))).2.1 (topokotni_t.2)

example := (lega_O (trik 2 (-1 + I) (by simp))).2.2 (topokotni_t.1)

/-- Razlaga (lega, tabela), Povzetek, Preveri se 3: višinska točka V je v ostrokotnem trikotniku znotraj, v pravokotnem
v oglišču C pravega kota, v topokotnem (topi kot pri C) pa zunaj, za ogliščem C (koeficienta pri A in B sta
negativna, pri C večji od 1).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#lega-v
besedilo: »| višinska točka $V$ | znotraj | oglišče pravega kota | zunaj |« -/
theorem lega_V (t : Affine.Triangle ℝ V) :
    (∠ (t.points 1) (t.points 0) (t.points 2) < π / 2 → ∠ (t.points 0) (t.points 1) (t.points 2) < π / 2 →
      ∠ (t.points 0) (t.points 2) (t.points 1) < π / 2 →
      Znotraj (t.points 0) (t.points 1) (t.points 2) (visinska t)) ∧
    (∠ (t.points 0) (t.points 2) (t.points 1) = π / 2 → visinska t = t.points 2) ∧
    (π / 2 < ∠ (t.points 0) (t.points 2) (t.points 1) →
      ¬ VTrikotniku (t.points 0) (t.points 1) (t.points 2) (visinska t) ∧
      ∃ α β γ : ℝ, α < 0 ∧ β < 0 ∧ 1 < γ ∧ α + β + γ = 1 ∧
        visinska t = α • t.points 0 + β • t.points 1 + γ • t.points 2) := by
  have hD := determinanta t
  obtain ⟨α, β, γ, hs, h⟩ := visinska_ravnina t
  obtain ⟨ka, kb, kc⟩ := (koeficienti t hs).2 h
  obtain ⟨r1, r2⟩ := robova (t.points 0) (t.points 1) (t.points 2)
  have A2 : 0 ≤ ⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ := real_inner_self_nonneg
  have B2 : 0 ≤ ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ := real_inner_self_nonneg
  have poz : ∀ x : ℝ, 0 < (⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ *
      ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ -
      ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ ^ 2) * x → 0 < x :=
    fun x hx => pos_of_mul_pos_right hx hD.le
  have neg : ∀ x : ℝ, (⟪t.points 0 - t.points 2, t.points 0 - t.points 2⟫_ℝ *
      ⟪t.points 1 - t.points 2, t.points 1 - t.points 2⟫_ℝ -
      ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ ^ 2) * x < 0 → x < 0 :=
    fun x hx => by by_contra hx0; exact absurd (mul_nonneg hD.le (not_lt.mp hx0)) (not_le.mpr hx)
  refine ⟨fun hA hB hC => ?_, fun hC => ?_, fun hC => ?_⟩
  · rw [(kot_predznak _ _ _).1, ← r1] at hA
    rw [(kot_predznak _ _ _).1, ← r2] at hB
    rw [(kot_predznak _ _ _).1] at hC
    exact ⟨α, β, γ, poz α (by rw [ka]; exact mul_pos hC hB), poz β (by rw [kb]; exact mul_pos hC hA),
      poz γ (by rw [kc]; exact mul_pos hA hB), hs, h⟩
  · have e := (lega_O t).2.1 hC
    unfold visinska; rw [e, razpolovisce]; module
  · rw [(kot_predznak _ _ _).2.2] at hC
    have na : ∀ {x y z : ℝ}, x + y + z = 1 → visinska t = x • t.points 0 + y • t.points 1 + z • t.points 2 →
        x < 0 ∧ y < 0 := by
      intro x y z hs' h'
      obtain ⟨a, b, -⟩ := (koeficienti t hs').2 h'
      exact ⟨neg x (by rw [a]; exact mul_neg_of_neg_of_pos hC (by linarith)),
        neg y (by rw [b]; exact mul_neg_of_neg_of_pos hC (by linarith))⟩
    obtain ⟨n1, n2⟩ := na hs h
    refine ⟨?_, α, β, γ, n1, n2, by linarith, hs, h⟩
    rintro ⟨x, y, z, hx, -, -, hs', h'⟩
    exact absurd (na hs' h').1 (not_lt.mpr hx)

example := (lega_V (trik 2 (1 + 2 * I) (by simp))).1 (ostrokotni_t.2.1) (ostrokotni_t.2.2) (ostrokotni_t.1)

example := (lega_V (trik 4 (2 * I) (by simp))).2.1 (topokotni_t.2)

example := (lega_V (trik 2 (-1 + I) (by simp))).2.2 (topokotni_t.1)

/-- Dve skupni točki nosilk višin iz A in B, obe v ravnini trikotnika, sta enaki.
pomozno – enoličnost višinske točke -/
theorem visinska_ena {A B C X Y : V} {α β γ x y z : ℝ} (h1 : α + β + γ = 1) (hX : X = α • A + β • B + γ • C)
    (h2 : x + y + z = 1) (hY : Y = x • A + y • B + z • C) (xa : ⟪X - A, B - C⟫_ℝ = 0) (xb : ⟪X - B, C - A⟫_ℝ = 0)
    (ya : ⟪Y - A, B - C⟫_ℝ = 0) (yb : ⟪Y - B, C - A⟫_ℝ = 0) : X = Y := by
  have b : ⟪X - Y, B - C⟫_ℝ = 0 := by
    rw [show X - Y = (X - A) - (Y - A) by abel, inner_sub_left, xa, ya, sub_zero]
  have a : ⟪X - Y, A - C⟫_ℝ = 0 := by
    rw [show X - Y = (X - B) - (Y - B) by abel, show A - C = -(C - A) by abel, inner_neg_right, inner_sub_left,
      xb, yb, sub_zero, neg_zero]
  have e : X - Y = (α - x) • (A - C) + (β - y) • (B - C) := by
    rw [show X - Y = (X - C) - (Y - C) by abel, razlika h1 hX, razlika h2 hY]; module
  have n : ⟪X - Y, X - Y⟫_ℝ = 0 := by
    nth_rewrite 2 [e]; rw [inner_add_right, real_inner_smul_right, real_inner_smul_right, a, b]; ring
  exact sub_eq_zero.mp (inner_self_eq_zero.mp n)

/-- Razlaga (višine) in Povzetek: `visinska t` leži na vseh treh nosilkah višin (skozi oglišče pravokotno na nasprotno
stranico) in je edina taka točka v ravnini trikotnika, torej se nosilke višin sekajo v eni točki V.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#visinska-tocka
besedilo: »Nosilke višin (pravokotnic iz oglišča na nasprotno stranico ali njen podaljšek) se sekajo v višinski točki $V$.« -/
theorem visinska_tocka (t : Affine.Triangle ℝ V) :
    (⟪visinska t - t.points 0, t.points 1 - t.points 2⟫_ℝ = 0 ∧ ⟪visinska t - t.points 1, t.points 2 - t.points 0⟫_ℝ = 0 ∧
      ⟪visinska t - t.points 2, t.points 0 - t.points 1⟫_ℝ = 0) ∧
    ∀ X ∈ affineSpan ℝ (Set.range t.points), ⟪X - t.points 0, t.points 1 - t.points 2⟫_ℝ = 0 →
      ⟪X - t.points 1, t.points 2 - t.points 0⟫_ℝ = 0 → X = visinska t := by
  have key : ∀ i j k, visinska t = t.points i + t.points j + t.points k - (2 : ℝ) • t.circumcenter →
      ⟪visinska t - t.points i, t.points j - t.points k⟫_ℝ = 0 := by
    intro i j k h
    rw [h, show t.points i + t.points j + t.points k - (2 : ℝ) • t.circumcenter - t.points i =
      (t.points j - t.circumcenter) + (t.points k - t.circumcenter) by module,
      show t.points j - t.points k = (t.points j - t.circumcenter) - (t.points k - t.circumcenter) by abel,
      real_inner_add_sub_eq_zero_iff, ← dist_eq_norm, ← dist_eq_norm, t.dist_circumcenter_eq_circumradius,
      t.dist_circumcenter_eq_circumradius]
  have a := key 0 1 2 (by unfold visinska; abel)
  have b := key 1 2 0 (by unfold visinska; abel)
  refine ⟨⟨a, b, key 2 0 1 (by unfold visinska; abel)⟩, fun X hX xa xb => ?_⟩
  obtain ⟨α, β, γ, hs, h⟩ := ravnina t hX
  obtain ⟨x, y, z, hs', h'⟩ := visinska_ravnina t
  exact visinska_ena hs h hs' h' xa xb a b
/-- Predpostavke trditve `visinska_tocka` se dajo izpolniti (pravokotni trikotnik 4, 2i, 0, X = C = 0). -/
example := (visinska_tocka (trik 4 (2 * I) (by simp))).2 0 (mem_affineSpan ℝ ⟨2, by simp [trik]⟩)
  (by simp [trik, Complex.inner]) (by simp [trik, Complex.inner])

/-- Razlaga (simetrale kotov) in Povzetek: središče S (`incenter`) leži na simetralah vseh treh notranjih kotov (vsakega
razdeli na dva enaka) in je od vseh treh stranic oddaljeno za r (`inradius`; razdalja do vznožja pravokotnice na
nosilko stranice).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#vcrtana
besedilo: »Simetrale vseh treh notranjih kotov se sekajo v točki $S$, ki je enako oddaljena od vseh treh stranic.« -/
theorem vcrtana (t : Affine.Triangle ℝ V) :
    (∠ (t.points 1) (t.points 0) t.incenter = ∠ t.incenter (t.points 0) (t.points 2) ∧
      ∠ (t.points 2) (t.points 1) t.incenter = ∠ t.incenter (t.points 1) (t.points 0) ∧
      ∠ (t.points 0) (t.points 2) t.incenter = ∠ t.incenter (t.points 2) (t.points 1)) ∧
    ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius :=
  ⟨⟨t.angle_incenter (by decide) (by decide) (by decide), t.angle_incenter (by decide) (by decide) (by decide),
    t.angle_incenter (by decide) (by decide) (by decide)⟩, fun i => t.dist_incenter i⟩

example := vcrtana (trik 4 (2 * I) (by simp))

/-- Razlaga (lega, tabela) in Povzetek: središče S včrtane krožnice je v notranjosti vsakega trikotnika.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#lega-s
besedilo: »| središče včrtane $S$ | znotraj | znotraj | znotraj |« -/
theorem lega_S (t : Affine.Triangle ℝ V) : Znotraj (t.points 0) (t.points 1) (t.points 2) t.incenter := by
  obtain ⟨w, hw, h01, h⟩ := t.incenter_mem_interior
  refine ⟨w 0, w 1, w 2, (h01 0).1, (h01 1).1, (h01 2).1, by simpa [Fin.sum_univ_three] using hw, ?_⟩
  rw [← h, Finset.affineCombination_eq_linear_combination _ _ _ hw, Fin.sum_univ_three]

example := lega_S (trik 4 (2 * I) (by simp))

/-- Razlaga (simetrale stranic): središče O je od vseh treh oglišč oddaljeno za R.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#oa-ob-oc
besedilo: »$$|OA| = |OB| = |OC| = R$$« -/
theorem oa_ob_oc (t : Affine.Triangle ℝ V) :
    dist t.circumcenter (t.points 0) = dist t.circumcenter (t.points 1) ∧
      dist t.circumcenter (t.points 1) = dist t.circumcenter (t.points 2) ∧
      dist t.circumcenter (t.points 2) = t.circumradius := by
  simp only [t.dist_circumcenter_eq_circumradius', and_self]

example := oa_ob_oc (trik 4 (2 * I) (by simp))

/-- Povzetek: O leži na simetralah vseh treh stranic in |OA| = |OB| = |OC| = R; je edina točka ravnine trikotnika na
simetralah stranic AB in BC.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#povzetek-o
besedilo: »Simetrale stranic se sekajo v središču $O$ očrtane krožnice: $|OA| = |OB| = |OC| = R$.« -/
theorem povzetek_O (t : Affine.Triangle ℝ V) :
    (∀ i j, t.circumcenter ∈ AffineSubspace.perpBisector (t.points i) (t.points j)) ∧
      (∀ i, dist t.circumcenter (t.points i) = t.circumradius) ∧
      ∀ X ∈ affineSpan ℝ (Set.range t.points), X ∈ AffineSubspace.perpBisector (t.points 0) (t.points 1) →
        X ∈ AffineSubspace.perpBisector (t.points 1) (t.points 2) → X = t.circumcenter := by
  refine ⟨fun i j => ?_, fun i => t.dist_circumcenter_eq_circumradius' i, fun X hX h1 h2 => ?_⟩
  · rw [AffineSubspace.mem_perpBisector_iff_dist_eq, t.dist_circumcenter_eq_circumradius',
      t.dist_circumcenter_eq_circumradius']
  · rw [AffineSubspace.mem_perpBisector_iff_dist_eq] at h1 h2
    refine (ocrtana_enolicna t X hX (dist X (t.points 0)) fun i => ?_).1
    fin_cases i
    · exact dist_comm _ _
    · exact (dist_comm _ _).trans h1.symm
    · exact (dist_comm _ _).trans (h1.trans h2).symm
/-- Predpostavke trditve `povzetek_O` se dajo izpolniti (X = O trikotnika 4, 2i, 0). -/
example := (povzetek_O (trik 4 (2 * I) (by simp))).2.2 _ (Affine.Simplex.circumcenter_mem_affineSpan _)
  ((ocrtana _).2.2.2.1) ((ocrtana _).2.2.2.2.1)

/-- Povzetek: pri pravem kotu pri C je V = C, O razpolovišče hipotenuze AB in R = c/2.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#povzetek-pravokotni
besedilo: »Pri pravokotnem trikotniku je $V$ v oglišču pravega kota, $O$ pa na razpolovišču hipotenuze, zato $R = \dfrac{c}{2}$.« -/
theorem povzetek_pravokotni (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    visinska t = t.points 2 ∧ t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧
      t.circumradius = ‖t.points 0 - t.points 1‖ / 2 :=
  ⟨(lega_V t).2.1 ((kot_predznak _ _ _).2.1.mpr h), pravokotni_O_sredisce t h⟩

example := povzetek_pravokotni (trik 4 (2 * I) (by simp)) (by simp [trik, Complex.inner])

/-! ### Primer 1: težiščnica t_a = 15 -/

/-- Priča: oglišča A = 0, B = 15 + i, C = 15 − i v ℂ imajo t_a = |AA₁| = 15.
pomozno – priča za izpolnljivost -/
theorem ta15 : ‖(1 / 2 : ℝ) • ((15 + I : ℂ) + (15 - I)) - 0‖ = 15 := by
  rw [show (15 + I : ℂ) + (15 - I) = 30 by ring, Complex.real_smul]; norm_num

/-- Primer 1, formula: T deli težiščnico v razmerju 2 : 1 od oglišča (|AT| = 2·|TA₁|), |AT| = (2/3)·t_a,
|TA₁| = (1/3)·t_a.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1-formula
besedilo: »Težišče deli težiščnico v razmerju $2 : 1$ od oglišča: $|AT| = \dfrac{2}{3}\, t_a$, $|TA_1| = \dfrac{1}{3}\, t_a$« -/
theorem primer1_formula (A B C : V) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 * ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ ∧
      ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ ∧
      ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 1 / 3 * ‖(1 / 2 : ℝ) • (B + C) - A‖ := by
  obtain ⟨a, b⟩ := tezisce_deli A B C
  exact ⟨by rw [a, b]; ring, a, b⟩

/-- Primer 1, 1. korak: pri t_a = 15 so deli 2 + 1 = 3, vsak meri 15 : 3 = 5: |AT| sta dva taka dela, |TA₁| en.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1-deli
besedilo: »Težiščnico razdelimo na $2 + 1 = 3$ enake dele: $15\,\text{cm} : 3 = 5\,\text{cm}$.« -/
theorem primer1_deli (A B C : V) (h : ‖(1 / 2 : ℝ) • (B + C) - A‖ = 15) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 * (15 / 3) ∧
      ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 1 * (15 / 3) ∧ (2 : ℝ) + 1 = 3 ∧ (15 : ℝ) / 3 = 5 := by
  obtain ⟨a, b⟩ := tezisce_deli A B C
  rw [h] at a b
  exact ⟨by rw [a]; norm_num, by rw [b]; norm_num, by norm_num, by norm_num⟩

example := primer1_deli 0 (15 + I) (15 - I) ta15

/-- Primer 1, 2. korak: |AT| = 2·5 = 10.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1-at
besedilo: »Od oglišča do težišča sta dva dela: $|AT| = 2 \cdot 5\,\text{cm} = 10\,\text{cm}$.« -/
theorem primer1_at (A B C : V) (h : ‖(1 / 2 : ℝ) • (B + C) - A‖ = 15) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ = 2 * 5 ∧ (2 : ℝ) * 5 = 10 :=
  ⟨by rw [(primer1_deli A B C h).1]; norm_num, by norm_num⟩

example := primer1_at 0 (15 + I) (15 - I) ta15

/-- Primer 1, 3. korak: |TA₁| = 5.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1-ta1
besedilo: »Od težišča do sredine stranice je en del: $|TA_1| = 5\,\text{cm}$.« -/
theorem primer1_ta1 (A B C : V) (h : ‖(1 / 2 : ℝ) • (B + C) - A‖ = 15) :
    ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 5 := by
  rw [(primer1_deli A B C h).2.1]; norm_num

example := primer1_ta1 0 (15 + I) (15 - I) ta15

/-- Primer 1, 4. korak: |AT| + |TA₁| = 10 + 5 = 15 = t_a in |AT| : |TA₁| = 10 : 5 = 2 : 1.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1-preizkus
besedilo: »Preverimo: $10\,\text{cm} + 5\,\text{cm} = 15\,\text{cm}$ in $10 : 5 = 2 : 1$. ✓« -/
theorem primer1_preizkus (A B C : V) (h : ‖(1 / 2 : ℝ) • (B + C) - A‖ = 15) :
    ‖(1 / 3 : ℝ) • (A + B + C) - A‖ + ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 10 + 5 ∧
      (10 : ℝ) + 5 = 15 ∧
      ‖(1 / 3 : ℝ) • (A + B + C) - A‖ / ‖(1 / 2 : ℝ) • (B + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 10 / 5 ∧
      (10 : ℝ) / 5 = 2 / 1 := by
  rw [(primer1_at A B C h).1, primer1_ta1 A B C h]; norm_num

example := primer1_preizkus 0 (15 + I) (15 - I) ta15

/-! ### Primer 2: trikotnik s kotoma 35° in 25° -/

/-- Kot točke t(cos θ + i sin θ) s pozitivno realno osjo je θ.
pomozno – orodje za trikotnik z danima kotoma -/
theorem kot_zarek {t θ : ℝ} (ht : 0 < t) (h0 : 0 ≤ θ) (hπ : θ ≤ π) :
    InnerProductGeometry.angle (1 : ℂ) ⟨t * Real.cos θ, t * Real.sin θ⟩ = θ := by
  unfold InnerProductGeometry.angle
  have hn : ‖(⟨t * Real.cos θ, t * Real.sin θ⟩ : ℂ)‖ = t := by
    rw [Complex.norm_eq_sqrt_sq_add_sq, show (t * Real.cos θ) ^ 2 + (t * Real.sin θ) ^ 2 = t ^ 2 by
      linear_combination t ^ 2 * Real.sin_sq_add_cos_sq θ]
    exact Real.sqrt_sq ht.le
  have hi : inner ℝ (1 : ℂ) ⟨t * Real.cos θ, t * Real.sin θ⟩ = t * Real.cos θ := by simp [Complex.inner]
  rw [hn, hi, norm_one, one_mul, mul_div_cancel_left₀ _ ht.ne', Real.arccos_cos h0 hπ]

/-- Oglišče C trikotnika z A = 0, B = 1 v ℂ, ki ima pri A kot α in pri B kot β (sinusni izrek). -/
noncomputable def oglC (α β : ℝ) : ℂ :=
  ⟨Real.sin β / Real.sin (α + β) * Real.cos α, Real.sin β / Real.sin (α + β) * Real.sin α⟩

/-- Trikotnik 0, 1, `oglC α β` ima res kota α in β.
pomozno – orodje (trikotnik z danima kotoma obstaja) -/
theorem oglC_kota {α β : ℝ} (ha : 0 < α) (hb : 0 < β) (hab : α + β < π) :
    ∠ (oglC α β) 0 1 = α ∧ ∠ (0 : ℂ) 1 (oglC α β) = β ∧ 0 < (oglC α β).im := by
  have sa : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi ha (by linarith)
  have sb : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hb (by linarith)
  have sab : 0 < Real.sin (α + β) := Real.sin_pos_of_pos_of_lt_pi (by linarith) hab
  refine ⟨?_, ?_, by unfold oglC; positivity⟩
  · rw [angle_comm]; simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero, oglC]
    exact kot_zarek (by positivity) ha.le (by linarith)
  · have e : oglC α β - 1 = ⟨Real.sin α / Real.sin (α + β) * Real.cos (π - β),
        Real.sin α / Real.sin (α + β) * Real.sin (π - β)⟩ := by
      apply Complex.ext
      · simp only [oglC, Complex.sub_re, Complex.one_re, Real.cos_pi_sub]; field_simp; rw [Real.sin_add]; ring
      · simp only [oglC, Complex.sub_im, Complex.one_im, Real.sin_pi_sub]; ring
    simp only [EuclideanGeometry.angle, vsub_eq_sub, zero_sub, e]
    rw [InnerProductGeometry.angle_neg_left, kot_zarek (by positivity) (by linarith) (by linarith)]
    ring

/-- Kota 35° in 25° v trikotniku 0, 1, `oglC`.
pomozno – priča za izpolnljivost -/
theorem k35 : ∠ (oglC (35 * π / 180) (25 * π / 180)) 0 1 = 35 * π / 180 ∧
    ∠ (0 : ℂ) 1 (oglC (35 * π / 180) (25 * π / 180)) = 25 * π / 180 ∧
    AffineIndependent ℝ ![(0 : ℂ), 1, oglC (35 * π / 180) (25 * π / 180)] := by
  have hp := Real.pi_pos
  obtain ⟨a, b, c⟩ := oglC_kota (α := 35 * π / 180) (β := 25 * π / 180) (by positivity) (by positivity) (by linarith)
  refine ⟨a, b, affineIndependent_iff_not_collinear_set.mpr fun h => ?_⟩
  have h' : Collinear ℝ ({oglC (35 * π / 180) (25 * π / 180), 0, 1} : Set ℂ) := by
    convert h using 1; ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp h' with e | e | e | e
  · rw [e] at c; simp at c
  · exact one_ne_zero e
  · rw [a] at e; linarith
  · rw [a] at e; linarith

/-- Primer 2, 1. korak: v trikotniku z α = 35° in β = 25° je γ = 180° − 35° − 25° = 120° (120·π/180).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer2-gama
besedilo: »Izračunamo tretji kot: $\gamma = 180^\circ - 35^\circ - 25^\circ = 120^\circ$.« -/
theorem primer2_gama (A B C : V) (h : B ≠ A) (hα : ∠ C A B = 35 * π / 180) (hβ : ∠ A B C = 25 * π / 180) :
    ∠ B C A = (180 - 35 - 25) * π / 180 ∧ (180 : ℝ) - 35 - 25 = 120 := by
  rw [tretji_kot A B C h, hα, hβ]; exact ⟨by ring, by norm_num⟩

example := primer2_gama 0 1 (oglC (35 * π / 180) (25 * π / 180)) one_ne_zero (k35.1) (k35.2.1)

/-- Primer 2, odgovor: v trikotniku z α = 35°, β = 25° je γ = 120° > 90° (topokotni); T in S sta znotraj, O in V zunaj;
O je od vseh treh oglišč enako oddaljen.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer2-odgovor
besedilo: »Odgovor: $\gamma = 120^\circ$, trikotnik je topokotni; $T$ in $S$ ležita znotraj, $O$ in $V$ pa zunaj. Skladišče, enako oddaljeno od vseh treh postaj, bi stalo zunaj trikotnika med njimi.« -/
theorem primer2_odgovor (t : Affine.Triangle ℝ V) (hα : ∠ (t.points 2) (t.points 0) (t.points 1) = 35 * π / 180)
    (hβ : ∠ (t.points 0) (t.points 1) (t.points 2) = 25 * π / 180) :
    ∠ (t.points 1) (t.points 2) (t.points 0) = 120 * π / 180 ∧
      π / 2 < ∠ (t.points 1) (t.points 2) (t.points 0) ∧
      Znotraj (t.points 0) (t.points 1) (t.points 2) ((1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2)) ∧
      Znotraj (t.points 0) (t.points 1) (t.points 2) t.incenter ∧
      ¬ VTrikotniku (t.points 0) (t.points 1) (t.points 2) t.circumcenter ∧
      ¬ VTrikotniku (t.points 0) (t.points 1) (t.points 2) (visinska t) ∧
      ∀ i, dist t.circumcenter (t.points i) = t.circumradius := by
  have hp := Real.pi_pos
  have g : ∠ (t.points 1) (t.points 2) (t.points 0) = 120 * π / 180 := by
    rw [(primer2_gama _ _ _ (t.independent.injective.ne (by decide)) hα hβ).1]; ring
  have top : π / 2 < ∠ (t.points 1) (t.points 2) (t.points 0) := by rw [g]; linarith
  have top' := top
  rw [angle_comm] at top'
  exact ⟨g, top, tezisce_znotraj _ _ _, lega_S t, ((lega_O t).2.2 top').1, ((lega_V t).2.2 top').1,
    fun i => t.dist_circumcenter_eq_circumradius' i⟩

example := primer2_odgovor (V := ℂ) ⟨_, k35.2.2⟩ (k35.1) (k35.2.1)

/-! ### Primera 3 in 4 ter trikotnik 6, 8, 10 -/

/-- Primer 3, formula: v pravokotnem trikotniku (pravi kot pri C) je O razpolovišče hipotenuze, R = c/2, V = C in
|CT| = (2/3)·t_c.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer3-formula
besedilo: »V pravokotnem trikotniku je $O$ na razpolovišču hipotenuze, $R = \dfrac{c}{2}$; $V$ je v oglišču pravega kota; $|CT| = \dfrac{2}{3}\, t_c$.« -/
theorem primer3_formula (t : Affine.Triangle ℝ V)
    (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0) :
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧ t.circumradius = ‖t.points 0 - t.points 1‖ / 2 ∧
      visinska t = t.points 2 ∧
      ‖(1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2) - t.points 2‖ =
        2 / 3 * ‖midpoint ℝ (t.points 0) (t.points 1) - t.points 2‖ := by
  obtain ⟨a, b, c⟩ := povzetek_pravokotni t h
  refine ⟨b, c, a, ?_⟩
  have e := (tezisce_deli (t.points 2) (t.points 0) (t.points 1)).1
  rw [show t.points 2 + t.points 0 + t.points 1 = t.points 0 + t.points 1 + t.points 2 by abel] at e
  rw [razpolovisce]; exact e

example := primer3_formula (trik 4 (2 * I) (by simp)) (by simp [trik, Complex.inner])

/-- Primer 3, 3. korak: kateti sta pravokotni, zato je CA višina na BC in CB višina na CA (obe gresta skozi C); edina
točka X ravnine trikotnika, ki je na nosilkah obeh višin, je X = C.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer3-v
besedilo: »Kateti sta pravokotni, zato je vsaka višina na drugo; obe gresta skozi $C$. Višinska točka je $V = C$.« -/
theorem primer3_V (A B C X : V) (h : ⟪A - C, B - C⟫_ℝ = 0) {α β γ : ℝ} (hs : α + β + γ = 1)
    (hX : X = α • A + β • B + γ • C) :
    (⟪C - A, B - C⟫_ℝ = 0 ∧ ⟪C - B, C - A⟫_ℝ = 0) ∧
      (⟪X - A, B - C⟫_ℝ = 0 ∧ ⟪X - B, C - A⟫_ℝ = 0 ↔ X = C) := by
  obtain ⟨a, b, -⟩ := pravokotni_V A B C h
  refine ⟨⟨a, b⟩, fun ⟨xa, xb⟩ => ?_, fun e => by rw [e]; exact ⟨a, b⟩⟩
  exact visinska_ena hs hX (x := 0) (y := 0) (z := 1) (by norm_num) (by module) xa xb a b

example := primer3_V (4 : ℂ) (2 * I) 0 (2 + I) (by simp [Complex.inner]) (α := 1 / 2) (β := 1 / 2) (γ := 0)
  (by norm_num) (by simp only [Complex.real_smul]; push_cast; ring)

/-- Primer 3, 4. korak: pri c = |AB| = 12 je razpolovišče C₁ hipotenuze ravno O, zato t_c = |CC₁| = |CO| = 6.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer3-tc
besedilo: »Težiščnica $t_c$ povezuje $C$ z razpoloviščem $C_1$ hipotenuze, ki je ravno točka $O$. Torej je $t_c = |CO| = 6\,\text{km}$.« -/
theorem primer3_tc (t : Affine.Triangle ℝ V) (h : ⟪t.points 0 - t.points 2, t.points 1 - t.points 2⟫_ℝ = 0)
    (hc : ‖t.points 0 - t.points 1‖ = 12) :
    midpoint ℝ (t.points 0) (t.points 1) = t.circumcenter ∧
      dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 2) t.circumcenter ∧
      dist (t.points 2) t.circumcenter = 6 := by
  obtain ⟨a, b⟩ := pravokotni_O_sredisce t h
  refine ⟨a.symm, by rw [a], ?_⟩
  rw [t.dist_circumcenter_eq_circumradius, b, hc]; norm_num

example := primer3_tc (trik ⟨36 / 5, 0⟩ ⟨0, 48 / 5⟩ (by norm_num)) (by simp [trik, Complex.inner]) (by
  simp only [trik, Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; norm_num)

/-- Primer 4, formula: |BT| = (2/3)·t_b in |TB₁| = (1/3)·t_b, B₁ = (A + C)/2, t_b = |BB₁|.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer4-formula
besedilo: »$|BT| = \dfrac{2}{3}\, t_b$, $|TB_1| = \dfrac{1}{3}\, t_b$« -/
theorem primer4_formula (A B C : V) :
    ‖(1 / 3 : ℝ) • (A + B + C) - B‖ = 2 / 3 * ‖(1 / 2 : ℝ) • (A + C) - B‖ ∧
      ‖(1 / 2 : ℝ) • (A + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 1 / 3 * ‖(1 / 2 : ℝ) • (A + C) - B‖ := by
  have h := tezisce_deli B A C
  rwa [show B + A + C = A + B + C by abel] at h

/-- Primer 4, 2. korak: če je |BT| = 14 (dva dela), je en del 14 : 2 = 7 in to je |TB₁|.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer4-del
besedilo: »En del meri $14\,\text{cm} : 2 = 7\,\text{cm}$.« -/
theorem primer4_del (A B C : V) (h : ‖(1 / 3 : ℝ) • (A + B + C) - B‖ = 14) :
    ‖(1 / 2 : ℝ) • (A + C) - (1 / 3 : ℝ) • (A + B + C)‖ = 14 / 2 ∧ (14 : ℝ) / 2 = 7 := by
  obtain ⟨a, b⟩ := primer4_formula A B C
  exact ⟨by linarith, by norm_num⟩

example := primer4_del (21 + I) 0 (21 - I) (by
  rw [show (21 + I : ℂ) + 0 + (21 - I) = 42 by ring, Complex.real_smul]; norm_num)

/-- Trikotnik s stranicami a = |BC| = 6, b = |CA| = 8, c = |AB| = 10. -/
def Str6810 (t : Affine.Triangle ℝ V) : Prop :=
  dist (t.points 1) (t.points 2) = 6 ∧ dist (t.points 2) (t.points 0) = 8 ∧ dist (t.points 0) (t.points 1) = 10

/-- Oglišča 8i, 6, 0 v ℂ dajo trikotnik s stranicami 6, 8, 10.
pomozno – priča za izpolnljivost -/
theorem str_prica : Str6810 (trik (8 * I) 6 (by simp)) := by
  refine ⟨by simp [trik], by simp [trik], ?_⟩
  simp only [trik, Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [Complex.dist_eq_re_im]; apply koren _ _ (by norm_num); simp; norm_num

open scoped Congruent in
/-- Korak za korakom, 1. korak: trikotnik s stranicami 6, 8, 10 obstaja in je po izreku sss do skladnosti en sam.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#korak-sss
besedilo: »Nariši trikotnik s stranicami $a = 6\,\text{cm}$, $b = 8\,\text{cm}$, $c = 10\,\text{cm}$ (izrek sss).« -/
theorem korak_sss : (∃ t : Affine.Triangle ℝ ℂ, Str6810 t) ∧
    ∀ t u : Affine.Triangle ℝ V, Str6810 t → Str6810 u →
      ![t.points 0, t.points 1, t.points 2] ≅ ![u.points 0, u.points 1, u.points 2] := by
  refine ⟨⟨_, str_prica⟩, fun t u ⟨a, b, c⟩ ⟨a', b', c'⟩ => ?_⟩
  exact side_side_side (c.trans c'.symm) (a.trans a'.symm) (b.trans b'.symm)

example := korak_sss.2 (trik (8 * I) 6 (by simp)) (trik (8 * I) 6 (by simp)) str_prica str_prica

/-- Korak za korakom, 5. korak: v trikotniku s stranicami 6, 8, 10 je |OA| = |OB| = |OC| = 5 = R, polovica
hipotenuze 10.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#korak-r
besedilo: »Izmeri $|OA|$, $|OB|$ in $|OC|$. Vse tri merijo $5\,\text{cm}$, zato je $R = 5\,\text{cm}$, polovica hipotenuze.« -/
theorem korak_R (t : Affine.Triangle ℝ V) (h : Str6810 t) :
    (dist t.circumcenter (t.points 0) = 5 ∧ dist t.circumcenter (t.points 1) = 5 ∧
      dist t.circumcenter (t.points 2) = 5) ∧ t.circumradius = 5 ∧ (5 : ℝ) = 10 / 2 ∧
      t.circumradius = dist (t.points 0) (t.points 1) / 2 := by
  obtain ⟨a, b, c⟩ := h
  have g := (kot_predznak _ _ _).2.1.mp (sss_pravokotni _ _ _ c a b)
  have r := (pravokotni_O_sredisce t g).2
  rw [← dist_eq_norm] at r
  have r5 : t.circumradius = 5 := by rw [r, c]; norm_num
  simp only [t.dist_circumcenter_eq_circumradius', r5, c]
  norm_num

example := korak_R (trik (8 * I) 6 (by simp)) str_prica

end Lega

/-- Zakaj se tega učimo, Kot zgodba (»štiri točke, štiri različna mesta«) in Preveri se 1: značilne točke
so v splošnem različne. Zgled: pravokotni trikotnik A = 4, B = 2i, C = 0 v ℂ (pravi kot pri C).
Razpolovišče hipotenuze 2 + i je enako oddaljeno od vseh oglišč (O, `pravokotni_O_sredisce`), C leži na
vseh nosilkah višin (V = C, `pravokotni_V`), težišče je T = (4 + 2i)/3. Velja T ≠ O, T ≠ C, O ≠ C; T ni enako
oddaljen od A in C (|TA|² = 68/9, |TC|² = 20/9), C pa ne od A in C (|CA| = 4, |CC| = 0).
trditev: MAT-OS-7/znacilne-tocke-trikotnika#tocke-razlicne
besedilo: »Težiščnice dajo težišče $T$, točko ravnovesja, ki v splošnem ni enako oddaljena od oglišč.« -/
theorem tocke_razlicne :
    ⟪(4 : ℂ) - 0, 2 * I - 0⟫_ℝ = 0 ∧ (1 / 2 : ℝ) • ((4 : ℂ) + 2 * I) = 2 + I ∧
      (1 / 3 : ℝ) • ((4 : ℂ) + 2 * I + 0) = 4 / 3 + 2 / 3 * I ∧
      (4 / 3 + 2 / 3 * I : ℂ) ≠ 2 + I ∧ (4 / 3 + 2 / 3 * I : ℂ) ≠ 0 ∧ (2 + I : ℂ) ≠ 0 ∧
      ‖(4 / 3 + 2 / 3 * I : ℂ) - 4‖ ^ 2 = 68 / 9 ∧ ‖(4 / 3 + 2 / 3 * I : ℂ) - 0‖ ^ 2 = 20 / 9 ∧
      ‖(0 : ℂ) - 4‖ = 4 ∧ ‖(0 : ℂ) - 0‖ = 0 := by
  refine ⟨by simp [Complex.inner], ?_, ?_, ?_, ?_, ?_, ?_, ?_, by simp, by simp⟩
  · rw [Complex.real_smul]; push_cast; ring
  · rw [Complex.real_smul]; push_cast; ring
  · intro h; have := congrArg Complex.re h; norm_num at this
  · intro h; have := congrArg Complex.re h; norm_num at this
  · intro h; have := congrArg Complex.re h; norm_num at this
  · rw [Complex.sq_norm, Complex.normSq_apply]; simp; norm_num
  · rw [Complex.sq_norm, Complex.normSq_apply]; simp; norm_num

/-! ## Rešeni primeri in računi -/

/-- Razlaga (slika): vznožje višine iz C = (7, 5) na AB (točka (7, 0)) in razpolovišče M = (4, 0) stranice
AB z A = (0, 0), B = (8, 0) sta različni točki; |AM| = |MB| = 4.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#slika
besedilo: »Pristaneta v različnih točkah, torej nista ista črta.« -/
theorem slika : ((0 : ℝ) + 8) / 2 = 4 ∧ (7 : ℝ) ≠ 4 ∧ (4 : ℝ) - 0 = 4 ∧ (8 : ℝ) - 4 = 4 := by norm_num

/-- Primer 1: t_a = 15: 2 + 1 = 3 deli, 15 : 3 = 5; |AT| = 2·5 = 10, |TA₁| = 5; 10 + 5 = 15 in 10 : 5 = 2 : 1;
to sta (2/3)·15 in (1/3)·15.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer1
besedilo: »Odgovor: podpora mora biti $10\,\text{cm}$ od oglišča $A$ in $5\,\text{cm}$ od razpolovišča stranice $a$.« -/
theorem primer1 : (2 : ℝ) + 1 = 3 ∧ (15 : ℝ) / 3 = 5 ∧ (2 : ℝ) * 5 = 10 ∧ (10 : ℝ) + 5 = 15 ∧
    (10 : ℝ) / 5 = 2 / 1 ∧ (2 / 3 : ℝ) * 15 = 10 ∧ (1 / 3 : ℝ) * 15 = 5 := by norm_num

/-- Primer 2: γ = 180° − 35° − 25° = 120° > 90°, trikotnik je topokotni.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer2
besedilo: »Ker je $\gamma = 120^\circ > 90^\circ$, je trikotnik **topokotni**.« -/
theorem primer2 : (180 : ℝ) - 35 - 25 = 120 ∧ (120 : ℝ) > 90 := by norm_num

/-- Primer 3: R = c/2 = 12/2 = 6 km; t_c = |CO| = 6, |CT| = (2/3)·6 = 4 km.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer3
besedilo: »Težišče deli težiščnico v razmerju $2 : 1$: $|CT| = \dfrac{2}{3} \cdot 6\,\text{km} = 4\,\text{km}$.« -/
theorem primer3 : (12 : ℝ) / 2 = 6 ∧ (2 / 3 : ℝ) * 6 = 4 := by norm_num

/-- Primer 4: |BT| = (2/3)·t_b = 14 natanko pri t_b = 21; en del 14 : 2 = 7 = |TB₁|, t_b = 3·7 = 21,
14 + 7 = 21.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#primer4
besedilo: »Težiščnica ima tri dele: $t_b = 3 \cdot 7\,\text{cm} = 21\,\text{cm}$.« -/
theorem primer4 (t : ℝ) : ((2 / 3 : ℝ) * t = 14 ↔ t = 21) ∧ (14 : ℝ) / 2 = 7 ∧ (1 / 3 : ℝ) * 21 = 7 ∧
    (3 : ℝ) * 7 = 21 ∧ (14 : ℝ) + 7 = 21 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Pogoste napake 4: pri t_a = 9 je |AT| = (2/3)·9 = 6 cm, ne 4,5 cm.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#napaka-polovica
besedilo: »Pri $t_a = 9\,\text{cm}$ je $|AT| = 6\,\text{cm}$, ne $4{,}5\,\text{cm}$.« -/
theorem napaka_polovica : (2 / 3 : ℝ) * 9 = 6 ∧ (9 : ℝ) / 2 = 4.5 ∧ (6 : ℝ) ≠ 4.5 := by norm_num

/-- Preveri se 2: t_b = 18 ⇒ |BT| = (2/3)·18 = 12 cm; napačni: 9 (polovica), 6 (|TB₁|), 27 = (3/2)·18.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#kviz2
besedilo: »$|BT| = \dfrac{2}{3} \cdot 18\,\text{cm} = 12\,\text{cm}$.« -/
theorem kviz2 : (2 / 3 : ℝ) * 18 = 12 ∧ (18 : ℝ) / 2 = 9 ∧ (1 / 3 : ℝ) * 18 = 6 ∧ (3 / 2 : ℝ) * 18 = 27 ∧
    (9 : ℝ) ≠ 12 ∧ (6 : ℝ) ≠ 12 ∧ (27 : ℝ) ≠ 12 := by norm_num

/-- Korak za korakom: 6² + 8² = 10² (pravi kot, `sss_pravokotni`); polovica hipotenuze 10 : 2 = 5 = R;
težišče je (2/3)·5 ≈ 3,3 cm od C.
trditev: MAT-OS-7/znacilne-tocke-trikotnika#korak
besedilo: »Težišče je na dveh tretjinah od oglišča: $\dfrac{2}{3} \cdot 5\,\text{cm} \approx 3{,}3\,\text{cm}$ od $C$.« -/
theorem korak : (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 ∧ (10 : ℝ) / 2 = 5 ∧ |(2 / 3 : ℝ) * 5 - 3.3| < 0.05 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Blok RACUN: vse vrstice (3,3 je približek (2/3)·5 na desetinko).
pomozno – vrednosti skritega bloka RACUN (ni vidno besedilo); iste račune pokrivajo primer1–primer4, kviz2, korak, napaka_polovica -/
theorem racun :
    (15 : ℝ) / 3 = 5 ∧ (2 : ℝ) * 5 = 10 ∧ (180 : ℝ) - 35 - 25 = 120 ∧ (12 : ℝ) / 2 = 6 ∧
      (2 / 3 : ℝ) * 6 = 4 ∧ (14 : ℝ) / 2 = 7 ∧ (3 : ℝ) * 7 = 21 ∧ (2 / 3 : ℝ) * 18 = 12 ∧
      (2 / 3 : ℝ) * 9 = 6 ∧ (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 ∧ (10 : ℝ) / 2 = 5 ∧
      |(2 / 3 : ℝ) * 5 - 3.3| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

end Evklid.Lekcije.MAT_OS_7.ZnacilneTockeTrikotnika
