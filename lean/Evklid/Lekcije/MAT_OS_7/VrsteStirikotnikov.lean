/-
vir: content/lessons/MAT-OS-7/vrste-stirikotnikov.md
sha256: 69186efd4c16cf212ee0c30db6351a3e3cd3a267b3e1e4dd5edd85acf0047aea
Model: oglišča A, B, C, D so točke realnega prostora s skalarnim produktom V (ravnina je poseben primer; primeri,
ki pokažejo, da se predpostavke dajo izpolniti, so v ravnini ℂ). Notranji koti so neorientirani koti Mathliba v
radianih: α = ∠DAB, β = ∠ABC, γ = ∠BCD, δ = ∠CDA; θ° je θ · π/180. Liki so definirani z vektorji (stranice
a = |AB|, …, diagonali e = |AC|, f = |BD|):
paralelogram: B − A = C − D; trapez z osnovnicama AB in CD: C − D = k · (B − A) za neki k > 0 (paralelogram je
k = 1); enakokraki trapez: še |AD| = |BC| in k ≠ 1 (kraka nista vzporedna; pri k = 1 bi bil lik paralelogram);
pravokotni trapez: krak AD je pravokoten na osnovnico; romb: paralelogram z |AB| = |AD|; pravokotnik: paralelogram
s pravim kotom α; kvadrat: pravokotnik in romb; deltoid: |AB| = |AD| in |CB| = |CD|.
Lean: kot pri izrojenem oglišču (ničelni vektor) je v Mathlibu π/2; zato imajo trditve, ki to potrebujejo, pogoja
B ≠ A, C ≠ A. Da os simetrije AC prezrcali B v D in razpolavlja BD, je dokazano v ravnini ℂ (v prostoru ne velja) za
A ≠ C in B ≠ D. Definicije zajemajo tudi izrojene like (npr. pri D = A je ∠DAB = π/2, zato je daljica
»pravokotnik« in točka »kvadrat«); trditve zato veljajo splošneje. V Preveri se 2 je vsota kotov 360° predpostavka
računa; v Primeru 2 je izpeljana za konveksen deltoid (`primer2_k5`), v `primer2` pa predpostavka.
Ni v Leanu: zgodovina (Herodot, Evklid, beseda trapez), risbe, simulacija, analogiji (rodbina, naslovi) in zgodbe
(trg, regata, parcela, kolesarska pot) kot besedilo; oznake in »oglišča v nasprotni smeri urnega kazalca«
(dogovor); vsota notranjih kotov 360° v NEKONVEKSNEM štirikotniku (neorientirani kot pri vdrtem oglišču ne meri kota
nad 180°; vsota je dokazana za vsak konveksen štirikotnik, torej tak, v katerem se diagonali sekata v točki E strogo
med oglišči, in za vsak trapez); »deltoid v splošnem nima vzporednih stranic« je dokazan s primerom deltoida brez
vzporednih stranic, prav tako »v splošnem trapezu α ≠ β« in »v deltoidu v splošnem α ≠ γ«;
Pogoste napake 5 je dokazana z ekvivalencama (paralelogram ima enaki diagonali natanko kot pravokotnik in
pravokotni natanko kot romb), ne s posebnim primerom; »okvir
vrat«: da je lik z enakimi nasprotnimi stranicami (in enakima diagonalama) paralelogram oz. pravokotnik (v modelu V
ne velja brez dodatnih pogojev, npr. za štiri oglišča enakoploskovnega tetraedra v prostoru; potrebuje ravnino in
lik brez samopresečišč; ta različica: zahtevno, še ni dokazano; dokazano je, da je
paralelogram z enakima diagonalama pravokotnik in obratno); škarjasto dvigalo, zmaj, znak, nasip, parkirna mesta
kot opisi (dokazane so ustrezne lastnosti likov); vrstni red korakov v Preveri se 5 (dokazani so koraki in
rezultat; oštevilčenih korakov kviza se ne citira); besedilo napačnih odgovorov v Preveri se (dokazane so napačne vrednosti, ki jih razlaga navaja).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.VrsteStirikotnikov

open InnerProductGeometry Real
open scoped EuclideanGeometry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-! ## Definicije likov -/

/-- Paralelogram ABCD: AB⃗ = DC⃗ (dva para vzporednih stranic). -/
def paralelogram (A B C D : V) : Prop := B - A = C - D

/-- Trapez z osnovnicama AB in CD: DC⃗ je pozitiven večkratnik AB⃗. -/
def trapez (A B C D : V) : Prop := ∃ k : ℝ, 0 < k ∧ C - D = k • (B - A)

/-- Romb: paralelogram s štirimi enako dolgimi stranicami (|AB| = |AD|). -/
def romb (A B C D : V) : Prop := paralelogram A B C D ∧ dist A B = dist A D

/-- Pravokotnik: paralelogram s pravim kotom pri A. -/
def pravokotnik (A B C D : V) : Prop := paralelogram A B C D ∧ ∠ D A B = π / 2

/-- Kvadrat: hkrati pravokotnik in romb. -/
def kvadrat (A B C D : V) : Prop := pravokotnik A B C D ∧ romb A B C D

/-- Deltoid: dva para enako dolgih sosednjih stranic, |AB| = |AD| in |CB| = |CD|. -/
def deltoid (A B C D : V) : Prop := dist A B = dist A D ∧ dist C B = dist C D

/-! ## Pomožne trditve -/

/-- Pomožno: kot ∠ABC je kot med vektorjema A − B in C − B.
pomozno -/
theorem kot (A B C : V) : ∠ A B C = angle (A - B) (C - B) := rfl

/-- Pomožno (izrek sss za kote): če se ujemajo dolžine x, y in x − y, se ujema kot med x in y.
pomozno -/
theorem sss (x y x' y' : V) (hx : ‖x‖ = ‖x'‖) (hy : ‖y‖ = ‖y'‖) (hxy : ‖x - y‖ = ‖x' - y'‖) :
    angle x y = angle x' y' := by
  have h1 := norm_sub_sq_real x y
  have h2 := norm_sub_sq_real x' y'
  have hi : inner ℝ x y = inner ℝ x' y' := by rw [hxy, hx, hy] at h1; linarith
  unfold InnerProductGeometry.angle; rw [hi, hx, hy]

/-- Predpostavke `sss` se dajo izpolniti (x = x', y = y'). -/
example : ‖(1:ℂ)‖ = ‖(1:ℂ)‖ ∧ ‖Complex.I‖ = ‖Complex.I‖ ∧ ‖(1:ℂ) - Complex.I‖ = ‖(1:ℂ) - Complex.I‖ :=
  ⟨rfl, rfl, rfl⟩

/-- Pomožno: ‖a + c·b‖² = ‖a‖² + 2c⟨a, b⟩ + c²‖b‖².
pomozno -/
theorem norma_sq (a b : V) (c : ℝ) :
    ‖a + c • b‖ ^ 2 = ‖a‖ ^ 2 + 2 * c * inner ℝ a b + c ^ 2 * ‖b‖ ^ 2 := by
  rw [norm_add_sq_real, real_inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]; ring

/-- Pomožno: ⟨x + y, x − y⟩ = ‖x‖² − ‖y‖².
pomozno -/
theorem inner_vsota_razlika (x y : V) : inner ℝ (x + y) (x - y) = ‖x‖ ^ 2 - ‖y‖ ^ 2 := by
  rw [inner_add_left, inner_sub_right, inner_sub_right, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq,
    real_inner_comm x y]
  ring

/-! ## Paralelogram -/

/-- Razlaga, Povzetek, tabela: v paralelogramu sta nasprotni stranici enako dolgi (|AB| = |DC|, |BC| = |AD|).
trditev: MAT-OS-7/vrste-stirikotnikov#par-stranice
besedilo: »Na sliki zgoraj levo vidiš njegove lastnosti: nasprotni stranici sta enako dolgi« -/
theorem par_stranice {V : Type*} [NormedAddCommGroup V] (A B C D : V) (h : paralelogram A B C D) : dist A B = dist D C ∧ dist B C = dist A D := by
  unfold paralelogram at h
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  rw [dist_eq_norm, dist_eq_norm, dist_eq_norm, dist_eq_norm]
  constructor
  · rw [show D - (B - A + D) = -(B - A) by abel, norm_neg, norm_sub_rev]
  · rw [show B - (B - A + D) = -(D - A) by abel, norm_neg, norm_sub_rev]

/-- Predpostavka `par_stranice` se da izpolniti (A = 0, B = 1, C = 3 + i, D = 2 + i v ℂ). -/
example :=
  par_stranice (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Razlaga, Povzetek, tabela: diagonali paralelograma se razpolavljata (sredina AC je sredina BD).
trditev: MAT-OS-7/vrste-stirikotnikov#par-diagonali
besedilo: »Diagonali paralelograma se **razpolavljata**: sekata se v točki, ki je sredina obeh.« -/
theorem par_diagonali (A B C D : V) (h : paralelogram A B C D) : midpoint ℝ A C = midpoint ℝ B D := by
  unfold paralelogram at h
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  rw [midpoint_eq_smul_add, midpoint_eq_smul_add]
  congr 1; abel

/-- Predpostavka `par_diagonali` se da izpolniti (isti paralelogram v ℂ). -/
example :=
  par_diagonali (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Razlaga, Povzetek, tabela: v paralelogramu sta nasprotna kota enaka (α = γ, β = δ), sosednja kota skupaj
merita 180° (α + β = π).
trditev: MAT-OS-7/vrste-stirikotnikov#par-koti
besedilo: »V paralelogramu je $\alpha = \gamma$, $\beta = \delta$ in $\alpha + \beta = 180^\circ$.« -/
theorem par_koti (A B C D : V) (h : paralelogram A B C D) :
    ∠ D A B = ∠ B C D ∧ ∠ A B C = ∠ C D A ∧ ∠ D A B + ∠ A B C = π := by
  unfold paralelogram at h
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  simp only [kot]
  rw [show B - (B - A + D) = -(D - A) by abel, show D - (B - A + D) = -(B - A) by abel,
    show A - B = -(B - A) by abel, show B - A + D - B = D - A by abel,
    show B - A + D - D = B - A by abel, show A - D = -(D - A) by abel,
    angle_neg_neg, angle_neg_left, angle_neg_right, angle_comm (D - A) (B - A)]
  exact ⟨rfl, rfl, by ring⟩

/-- Predpostavka `par_koti` se da izpolniti (isti paralelogram v ℂ). -/
example :=
  par_koti (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Razlaga (oznake), Povzetek: v paralelogramu je α + β + γ + δ = 360° (2π).
pomozno – velja le za paralelogram; splošne vsote kotov štirikotnika iz Povzetka Lean še ne dokaže (glava). -/
theorem par_vsota (A B C D : V) (h : paralelogram A B C D) : ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 2 * π := by
  obtain ⟨h1, h2, h3⟩ := par_koti A B C D h
  linarith

/-- Predpostavka `par_vsota` se da izpolniti (isti paralelogram v ℂ). -/
example :=
  par_vsota (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Razlaga, premisli: v paralelogramu s kotom 70° merijo drugi trije koti 110°, 70° in 110°.
trditev: MAT-OS-7/vrste-stirikotnikov#premisli-70
besedilo: »$110^\circ$, $70^\circ$ in $110^\circ$. Sosednji kot je $180^\circ - 70^\circ = 110^\circ$, nasprotna kota pa sta enaka.« -/
theorem premisli_70 (A B C D : V) (h : paralelogram A B C D) (hα : ∠ D A B = 70 * π / 180) :
    ∠ A B C = 110 * π / 180 ∧ ∠ B C D = 70 * π / 180 ∧ ∠ C D A = 110 * π / 180 ∧ (180:ℝ) - 70 = 110 := by
  obtain ⟨h1, h2, h3⟩ := par_koti A B C D h
  refine ⟨by linarith, by linarith, by linarith, by norm_num⟩

/-- Pomožno: v ℂ je kot med e^{it} in pozitivnim realnim b natanko t (0 ≤ t ≤ π).
pomozno -/
theorem kot_exp (t b : ℝ) (hb : 0 < b) (h0 : 0 ≤ t) (hπ : t ≤ π) :
    ∠ (Complex.exp (t * Complex.I)) (0:ℂ) (b:ℂ) = t := by
  rw [kot, sub_zero, sub_zero, show (b:ℂ) = b • (1:ℂ) by rw [Complex.real_smul, mul_one],
    angle_smul_right_of_pos _ _ hb]
  unfold InnerProductGeometry.angle
  rw [Complex.norm_exp_ofReal_mul_I, norm_one, mul_one, div_one, Complex.inner, one_mul, Complex.conj_re,
    Complex.exp_ofReal_mul_I_re]
  exact Real.arccos_cos h0 hπ

/-- Predpostavke `kot_exp` se dajo izpolniti (b = 1, t = π/2). -/
example : (0:ℝ) < 1 ∧ (0:ℝ) ≤ π / 2 ∧ π / 2 ≤ π := ⟨one_pos, by positivity, by linarith [Real.pi_pos]⟩

/-- Pomožno: za vsak kot t ∈ [0, π] obstaja paralelogram (v ℂ: A = 0, B = 1, D = e^{it}, C = 1 + e^{it}) s kotom
t pri A.
pomozno -/
theorem par_obstaja (t : ℝ) (h0 : 0 ≤ t) (hπ : t ≤ π) :
    paralelogram (0:ℂ) 1 (1 + Complex.exp (t * Complex.I)) (Complex.exp (t * Complex.I)) ∧
    ∠ (Complex.exp (t * Complex.I)) (0:ℂ) 1 = t := by
  refine ⟨by unfold paralelogram; ring, ?_⟩
  have := kot_exp t 1 one_pos h0 hπ
  rwa [Complex.ofReal_one] at this

/-- Predpostavke `par_obstaja` se dajo izpolniti (t = π/2). -/
example : (0:ℝ) ≤ π / 2 ∧ π / 2 ≤ π := ⟨by positivity, by linarith [Real.pi_pos]⟩

/-- Predpostavke `premisli_70` se dajo izpolniti (paralelogram v ℂ s kotom 70° pri A, `par_obstaja`). -/
example :=
  premisli_70 (0:ℂ) 1 (1 + (Complex.exp ((70 * π / 180 : ℝ) * Complex.I))) (Complex.exp ((70 * π / 180 : ℝ) * Complex.I)) ((par_obstaja (70 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1)
    ((par_obstaja (70 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2)

/-! ## Trapez -/

/-- Paralelogram je poseben trapez (k = 1).
trditev: MAT-OS-7/vrste-stirikotnikov#par-je-trapez
besedilo: »Paralelogram je poseben trapez, saj ima celo dva para vzporednih stranic.« -/
theorem par_je_trapez (A B C D : V) (h : paralelogram A B C D) : trapez A B C D :=
  ⟨1, one_pos, by rw [one_smul]; exact h.symm⟩

/-- Predpostavka `par_je_trapez` se da izpolniti (isti paralelogram v ℂ). -/
example :=
  par_je_trapez (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Razlaga (trapez), Povzetek, tabela, Pogoste napake 3: kota ob istem kraku se dopolnjujeta do 180°:
α + δ = π in β + γ = π; zato je vsota vseh štirih 2π.
trditev: MAT-OS-7/vrste-stirikotnikov#trapez-koti
besedilo: »Trapez: vsaj en par vzporednih stranic (osnovnici); kota ob kraku skupaj $180^\circ$: $\alpha + \delta = 180^\circ$, $\beta + \gamma = 180^\circ$.« -/
theorem trapez_koti (A B C D : V) (h : trapez A B C D) :
    ∠ D A B + ∠ C D A = π ∧ ∠ A B C + ∠ B C D = π ∧
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 2 * π := by
  obtain ⟨k, hk, h⟩ := h
  have e1 : ∠ D A B + ∠ C D A = π := by
    rw [kot, kot, h, show A - D = -(D - A) by abel, angle_smul_left_of_pos _ _ hk, angle_neg_right,
      angle_comm]
    ring
  have e2 : ∠ A B C + ∠ B C D = π := by
    rw [kot, kot, show A - B = -(B - A) by abel, show B - C = -(C - B) by abel,
      show D - C = -(C - D) by abel, h, angle_neg_neg, angle_smul_right_of_pos _ _ hk, angle_neg_left,
      angle_comm (C - B)]
    ring
  exact ⟨e1, e2, by linarith⟩

/-- Predpostavka `trapez_koti` se da izpolniti (A = 0, B = 4, C = 3 + i, D = 1 + i, k = 1/2). -/
example :=
  trapez_koti (0:ℂ) 4 (3 + Complex.I) (1 + Complex.I) ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩

/-- Razlaga (pravokotni trapez): če je krak AD pravokoten na osnovnico AB, ima trapez dva prava kota (α = δ = π/2).
trditev: MAT-OS-7/vrste-stirikotnikov#pravokotni-trapez
besedilo: »**Pravokotni trapez** ima krak, ki je pravokoten na osnovnici, zato ima dva prava kota.« -/
theorem pravokotni_trapez (A B C D : V) (h : trapez A B C D) (hp : inner ℝ (B - A) (D - A) = 0) :
    ∠ D A B = π / 2 ∧ ∠ C D A = π / 2 := by
  have hα : ∠ D A B = π / 2 := by
    rw [kot, angle_comm]; exact (inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp hp
  exact ⟨hα, by linarith [(trapez_koti A B C D h).1]⟩

/-- Predpostavki `pravokotni_trapez` se dajo izpolniti (A = 0, B = 2, C = 1 + i, D = i). -/
example :=
  pravokotni_trapez (0:ℂ) 2 (1 + Complex.I) Complex.I ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩
    (by rw [Complex.inner]; simp)

/-- Razlaga (enakokraki trapez), Povzetek, tabela: v enakokrakem trapezu (|AD| = |BC|, kraka nevzporedna, k ≠ 1)
sta kota ob isti osnovnici enaka (α = β, γ = δ) in diagonali sta enako dolgi (e = f).
trditev: MAT-OS-7/vrste-stirikotnikov#enakokraki-trapez
besedilo: »Enakokraki trapez: kraka enaka in nevzporedna; $\alpha = \beta$, $\gamma = \delta$, $e = f$.« -/
theorem enakokraki_trapez (A B C D : V) (k : ℝ) (hk : 0 < k) (hk1 : k ≠ 1) (h : C - D = k • (B - A))
    (hkr : dist A D = dist B C) :
    ∠ D A B = ∠ A B C ∧ ∠ B C D = ∠ C D A ∧ dist A C = dist B D := by
  have hsum := trapez_koti A B C D ⟨k, hk, h⟩
  have hC : C = k • (B - A) + D := by rw [← h]; abel
  subst hC
  set u := B - A with hu
  set v := D - A with hv
  have ew : k • u + D - B = v + (k - 1) • u := by rw [sub_smul, one_smul, hu, hv]; abel
  have hkr' : ‖v‖ = ‖v + (k - 1) • u‖ := by
    rw [dist_eq_norm, dist_eq_norm, norm_sub_rev, norm_sub_rev B, ew] at hkr; exact hkr
  have hsq : ‖v + (k - 1) • u‖ ^ 2 = ‖v‖ ^ 2 + 2 * (k - 1) * inner ℝ v u + (k - 1) ^ 2 * ‖u‖ ^ 2 :=
    norma_sq v u (k - 1)
  have key : 2 * inner ℝ v u + (k - 1) * ‖u‖ ^ 2 = 0 := by
    have h0 : (k - 1) * (2 * inner ℝ v u + (k - 1) * ‖u‖ ^ 2) = 0 := by
      rw [← hkr'] at hsq; linarith
    rcases mul_eq_zero.mp h0 with h0 | h0
    · exact absurd (by linarith : k = 1) hk1
    · exact h0
  have hαβ : ∠ D A B = ∠ A B (k • u + D) := by
    rw [kot, kot, show A - B = -u by rw [hu]; abel, ew]
    unfold InnerProductGeometry.angle
    rw [← hkr', norm_neg, inner_neg_left, inner_add_right, real_inner_smul_right,
      real_inner_self_eq_norm_sq, real_inner_comm u v]
    congr 1
    rw [mul_comm ‖u‖ ‖v‖]
    congr 1
    linarith [real_inner_comm u v]
  refine ⟨hαβ, by linarith [hsum.1, hsum.2.1], ?_⟩
  rw [dist_eq_norm, dist_eq_norm, norm_sub_rev, show k • u + D - A = v + k • u by rw [hv]; abel,
    norm_sub_rev, show D - B = v + (-1:ℝ) • u by rw [neg_one_smul, hu, hv]; abel]
  rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), norma_sq, norma_sq]
  nlinarith [key]

/-- Predpostavke `enakokraki_trapez` se dajo izpolniti (A = 0, B = 4, C = 3 + i, D = 1 + i, k = 1/2). -/
example :=
  enakokraki_trapez (0:ℂ) 4 (3 + Complex.I) (1 + Complex.I) (1 / 2) (by norm_num) (by norm_num)
    (by rw [Complex.real_smul]; push_cast; ring)
    (by
      rw [Complex.dist_eq, Complex.dist_eq,
        show (0:ℂ) - (1 + Complex.I) = ((-1:ℝ):ℂ) + ((-1:ℝ):ℂ) * Complex.I by push_cast; ring,
        show (4:ℂ) - (3 + Complex.I) = ((1:ℝ):ℂ) + ((-1:ℝ):ℂ) * Complex.I by push_cast; ring,
        Complex.norm_add_mul_I, Complex.norm_add_mul_I]
      norm_num)

/-- Pomožno: za vsak kot t, 0 < t < π/2, obstaja enakokraki trapez (v ℂ: A = 0, B = 4, D = e^{it},
C = 4 − cos t + i·sin t) s kotom t pri A.
pomozno -/
theorem enakokraki_obstaja (t : ℝ) (h0 : 0 < t) (h1 : t < π / 2) :
    ∃ C D : ℂ, ∃ k : ℝ, 0 < k ∧ k ≠ 1 ∧ C - D = k • ((4:ℂ) - 0) ∧ dist (0:ℂ) D = dist (4:ℂ) C ∧
      ∠ D (0:ℂ) 4 = t := by
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  refine ⟨((4 - Real.cos t : ℝ) : ℂ) + (Real.sin t : ℂ) * Complex.I, Complex.exp (t * Complex.I),
    (4 - 2 * Real.cos t) / 4, div_pos (by linarith [Real.cos_le_one t]) (by norm_num), ?_, ?_, ?_, ?_⟩
  · intro e; linarith
  · rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Complex.real_smul]; push_cast; ring
  · rw [Complex.dist_eq, Complex.dist_eq, zero_sub, norm_neg, Complex.norm_exp_ofReal_mul_I,
      show (4:ℂ) - (((4 - Real.cos t : ℝ) : ℂ) + (Real.sin t : ℂ) * Complex.I) =
        ((Real.cos t : ℝ) : ℂ) + ((-Real.sin t : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.norm_add_mul_I, neg_sq, Real.cos_sq_add_sin_sq, Real.sqrt_one]
  · have := kot_exp t 4 (by norm_num) h0.le (by linarith [Real.pi_pos])
    rwa [show ((4:ℝ):ℂ) = 4 by norm_num] at this

/-- Predpostavki `enakokraki_obstaja` se dajo izpolniti (t = π/4). -/
example : (0:ℝ) < π / 4 ∧ π / 4 < π / 2 := ⟨by positivity, by linarith [Real.pi_pos]⟩

/-! ## Pravokotnik, romb, kvadrat -/

/-- Razlaga, Povzetek, tabela, Iz vsakdanjega življenja (okvir vrat): paralelogram ima pravi kot natanko tedaj,
ko sta diagonali enako dolgi (e = f); takrat so vsi štirje koti pravi.
trditev: MAT-OS-7/vrste-stirikotnikov#pravokotnik-diagonali
besedilo: »**Pravokotnik** ima štiri prave kote; njegovi diagonali sta enako dolgi.« -/
theorem pravokotnik_diagonali (A B C D : V) (h : paralelogram A B C D) :
    (∠ D A B = π / 2 ↔ dist A C = dist B D) ∧
    (∠ D A B = π / 2 → ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2) := by
  have hk := par_koti A B C D h
  unfold paralelogram at h
  have hC : C = B - A + D := by rw [h]; abel
  refine ⟨?_, fun hα => ⟨by linarith [hk.2.2], by linarith [hk.1], by linarith [hk.2.1, hk.2.2]⟩⟩
  rw [kot, dist_eq_norm, dist_eq_norm, norm_sub_rev A, norm_sub_rev B, hC,
    show B - A + D - A = (D - A) + (B - A) by abel, show D - B = (D - A) - (B - A) by abel,
    norm_add_eq_norm_sub_iff_angle_eq_pi_div_two]

/-- Predpostavka `pravokotnik_diagonali` se da izpolniti (kvadrat A = 0, B = 1, C = 1 + i, D = i), in pravi kot pri A tudi. -/
example :=
  (pravokotnik_diagonali (0:ℂ) 1 (1 + Complex.I) Complex.I (by unfold paralelogram; ring)).2
    (by rw [kot, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp)

/-- Razlaga (romb), Povzetek, tabela, Preveri se 3: v rombu so vse štiri stranice enako dolge; paralelogram ima
pravokotni diagonali natanko tedaj, ko je romb.
trditev: MAT-OS-7/vrste-stirikotnikov#romb-diagonali
besedilo: »**Romb** ima štiri enako dolge stranice; njegovi diagonali sta pravokotni« -/
theorem romb_diagonali (A B C D : V) (h : paralelogram A B C D) :
    (dist A B = dist A D ↔ inner ℝ (C - A) (D - B) = 0) ∧
    (dist A B = dist A D → dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A) := by
  have hs := par_stranice A B C D h
  unfold paralelogram at h
  have hC : C = B - A + D := by rw [h]; abel
  refine ⟨?_, fun hr => ⟨by rw [hr, hs.2], by rw [hs.2, ← hr, hs.1, dist_comm], by
    rw [dist_comm C D, ← hs.1, hr, dist_comm]⟩⟩
  rw [hC, show B - A + D - A = (D - A) + (B - A) by abel, show D - B = (D - A) - (B - A) by abel,
    inner_vsota_razlika, dist_eq_norm, dist_eq_norm, norm_sub_rev A, norm_sub_rev A]
  constructor
  · intro e; rw [e]; ring
  · intro e
    have : ‖B - A‖ ^ 2 = ‖D - A‖ ^ 2 := by linarith
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp this

/-! ## Deltoid -/

/-- Razlaga (deltoid), premisli, Povzetek, tabela, Primer 2, Pogoste napake 4: v deltoidu z |AB| = |AD|,
|CB| = |CD| je β = δ (trikotnika ABC in ADC sta skladna po sss), diagonala AC razpolavlja kota pri A in C, in
diagonali sta pravokotni.
trditev: MAT-OS-7/vrste-stirikotnikov#deltoid-lastnosti
besedilo: »V deltoidu z $|AB| = |AD|$ in $|CB| = |CD|$ je $\beta = \delta$.« -/
theorem deltoid_lastnosti (A B C D : V) (h : deltoid A B C D) :
    ∠ A B C = ∠ C D A ∧ ∠ B A C = ∠ D A C ∧ ∠ B C A = ∠ D C A ∧ inner ℝ (C - A) (D - B) = 0 := by
  obtain ⟨h1, h2⟩ := h
  rw [dist_eq_norm, dist_eq_norm] at h1 h2
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [kot, kot, angle_comm (C - D)]
    exact sss _ _ _ _ h1 h2 (by rw [show A - B - (C - B) = A - C by abel, show A - D - (C - D) = A - C by abel])
  · rw [kot, kot]
    refine sss _ _ _ _ (by rw [norm_sub_rev, h1, norm_sub_rev]) rfl ?_
    rw [show B - A - (C - A) = -(C - B) by abel, show D - A - (C - A) = -(C - D) by abel, norm_neg, norm_neg, h2]
  · rw [kot, kot]
    refine sss _ _ _ _ (by rw [norm_sub_rev, h2, norm_sub_rev]) rfl ?_
    rw [show B - C - (A - C) = -(A - B) by abel, show D - C - (A - C) = -(A - D) by abel, norm_neg, norm_neg, h1]
  · have e1 : C - B = (C - A) + (A - B) := by abel
    have e2 : C - D = (C - A) + (A - D) := by abel
    rw [e1, e2] at h2
    have s1 := norm_add_sq_real (C - A) (A - B)
    have s2 := norm_add_sq_real (C - A) (A - D)
    rw [h2, h1] at s1
    rw [show D - B = (A - B) - (A - D) by abel, inner_sub_right]
    linarith

/-- Predpostavka `deltoid_lastnosti` se da izpolniti (A = −2, B = −i, C = 1, D = i). -/
example :=
  deltoid_lastnosti (-2:ℂ) (-Complex.I) 1 Complex.I (by
    unfold deltoid
    rw [Complex.dist_eq, Complex.dist_eq, Complex.dist_eq, Complex.dist_eq,
      show (-2:ℂ) - -Complex.I = ((-2:ℝ):ℂ) + ((1:ℝ):ℂ) * Complex.I by push_cast; ring,
      show (-2:ℂ) - Complex.I = ((-2:ℝ):ℂ) + ((-1:ℝ):ℂ) * Complex.I by push_cast; ring,
      show (1:ℂ) - -Complex.I = ((1:ℝ):ℂ) + ((1:ℝ):ℂ) * Complex.I by push_cast; ring,
      show (1:ℂ) - Complex.I = ((1:ℝ):ℂ) + ((-1:ℝ):ℂ) * Complex.I by push_cast; ring]
    simp only [Complex.norm_add_mul_I]
    norm_num)

/-- Preveri se 1: deltoid v splošnem nima vzporednih stranic: deltoid A = −2, B = −i, C = 1, D = i nima ne
AB ∥ CD ne AD ∥ BC (zato ni paralelogram).
trditev: MAT-OS-7/vrste-stirikotnikov#deltoid-brez-vzporednih
besedilo: »Deltoid ima dva para enakih *sosednjih* stranic, vzporednih pa v splošnem nima.« -/
theorem deltoid_brez_vzporednih :
    (¬ ∃ k : ℝ, (1:ℂ) - Complex.I = k • (-Complex.I - (-2))) ∧
    (¬ ∃ k : ℝ, Complex.I - (-2:ℂ) = k • ((1:ℂ) - (-Complex.I))) := by
  constructor
  · rintro ⟨k, hk⟩
    rw [Complex.real_smul, Complex.ext_iff] at hk
    simp at hk
    obtain ⟨h1, h2⟩ := hk
    linarith
  · rintro ⟨k, hk⟩
    rw [Complex.real_smul, Complex.ext_iff] at hk
    simp at hk
    obtain ⟨h1, h2⟩ := hk
    linarith

/-! ## Družina likov -/

/-- Razlaga (družina), Povzetek, Z analogijo, Pogoste napake 2, Iz vsakdanjega življenja: kvadrat je pravokotnik
in romb; romb je paralelogram in deltoid; paralelogram je trapez; paralelogram, ki je deltoid, je romb.
trditev: MAT-OS-7/vrste-stirikotnikov#druzina
besedilo: »Kvadrat je romb in pravokotnik; romb je paralelogram in deltoid.« -/
theorem druzina (A B C D : V) :
    (kvadrat A B C D → pravokotnik A B C D ∧ romb A B C D) ∧
    (romb A B C D → paralelogram A B C D ∧ deltoid A B C D) ∧
    (paralelogram A B C D → trapez A B C D) ∧
    (paralelogram A B C D → deltoid A B C D → romb A B C D) := by
  refine ⟨id, fun ⟨hp, hr⟩ => ⟨hp, hr, ?_⟩, par_je_trapez A B C D, fun hp hd => ⟨hp, hd.1⟩⟩
  have hs := par_stranice A B C D hp
  rw [dist_comm C B, hs.2, dist_comm C D, ← hs.1, hr]

/-- Razlaga (družina), Z analogijo: »vsak romb je kvadrat« ne velja: romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i
nima pravega kota.
trditev: MAT-OS-7/vrste-stirikotnikov#romb-ni-kvadrat
besedilo: »Prav tako je vsak kvadrat romb, ni pa vsak romb kvadrat.« -/
theorem romb_ni_kvadrat : romb (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) ∧
    ¬ kvadrat (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) := by
  have hr : romb (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) := by
    refine ⟨by unfold paralelogram; ring, ?_⟩
    rw [Complex.dist_eq, Complex.dist_eq,
      show (0:ℂ) - 5 = ((-5:ℝ):ℂ) + ((0:ℝ):ℂ) * Complex.I by push_cast; ring,
      show (0:ℂ) - (3 + 4 * Complex.I) = ((-3:ℝ):ℂ) + ((-4:ℝ):ℂ) * Complex.I by push_cast; ring,
      Complex.norm_add_mul_I, Complex.norm_add_mul_I]
    norm_num
  refine ⟨hr, fun ⟨⟨_, hα⟩, _⟩ => ?_⟩
  rw [kot, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner] at hα
  simp at hα

/-- Predpostavki `romb_diagonali` se dajo izpolniti (romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i). -/
example :=
  (romb_diagonali (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) romb_ni_kvadrat.1.1).2 romb_ni_kvadrat.1.2

/-- Predpostavke v sklepu `druzina` se dajo izpolniti (romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i). -/
example :=
  (druzina (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I)).2.2.2 romb_ni_kvadrat.1.1
    ((druzina (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I)).2.1 romb_ni_kvadrat.1).2

/-- Razlaga (romb), Povzetek: diagonali romba razpolavljata vse štiri notranje kote (AC kota pri A in C, BD kota
pri B in D), ker je romb deltoid glede na obe diagonali.
trditev: MAT-OS-7/vrste-stirikotnikov#romb-razpolavlja
besedilo: »Diagonala romba razpolavlja kota, skozi katera gre« -/
theorem romb_razpolavlja (A B C D : V) (h : romb A B C D) :
    ∠ B A C = ∠ D A C ∧ ∠ B C A = ∠ D C A ∧ ∠ C B D = ∠ A B D ∧ ∠ C D B = ∠ A D B := by
  obtain ⟨hp, hr⟩ := h
  have hs := (romb_diagonali A B C D hp).2 hr
  have hd1 := (druzina A B C D).2.1 ⟨hp, hr⟩
  have hd2 : deltoid B C D A :=
    ⟨by rw [← hs.1, dist_comm], by rw [dist_comm D C, hs.2.2]⟩
  have k1 := deltoid_lastnosti A B C D hd1.2
  have k2 := deltoid_lastnosti B C D A hd2
  exact ⟨k1.2.1, k1.2.2.1, k2.2.1, k2.2.2.1⟩

/-- Predpostavka `romb_razpolavlja` se da izpolniti (`romb_ni_kvadrat`: romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i). -/
example :=
  romb_razpolavlja (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) romb_ni_kvadrat.1

/-- Razlaga (romb), Povzetek, Primer 4: diagonala AC romba razpolavlja kot α in α = 2 · ∠BAC (B ≠ A, C ≠ A).
trditev: MAT-OS-7/vrste-stirikotnikov#romb-kot
besedilo: »Diagonala romba razpolavlja kota, skozi katera gre« -/
theorem romb_kot (A B C D : V) (h : romb A B C D) (hB : B ≠ A) (hCA : C ≠ A) :
    ∠ B A C = ∠ C A D ∧ ∠ D A B = 2 * ∠ B A C := by
  obtain ⟨hp, hr⟩ := h
  have hd := (druzina A B C D).2.1 ⟨hp, hr⟩
  refine ⟨by rw [(deltoid_lastnosti A B C D hd.2).2.1, EuclideanGeometry.angle_comm], ?_⟩
  unfold paralelogram at hp
  have hC : C = B - A + D := by rw [hp]; abel
  subst hC
  set u := B - A with hu
  set v := D - A with hv
  have hn : ‖u‖ = ‖v‖ := by rw [dist_eq_norm, dist_eq_norm, norm_sub_rev, norm_sub_rev A] at hr; exact hr
  have hu0 : u ≠ 0 := sub_ne_zero.mpr hB
  have hs0 : u + v ≠ 0 := by
    rw [hu, hv, show B - A + (D - A) = B - A + D - A by abel]; exact sub_ne_zero.mpr hCA
  have hr0 : 0 < ‖u‖ := norm_pos_iff.mpr hu0
  have hsn : 0 < ‖u + v‖ := norm_pos_iff.mpr hs0
  rw [kot, kot, show B - A + D - A = u + v by rw [hu, hv]; abel, angle_comm]
  have hs2 : ‖u + v‖ ^ 2 = 2 * ‖u‖ ^ 2 + 2 * inner ℝ u v := by rw [norm_add_sq_real, ← hn]; ring
  have hi : inner ℝ u (u + v) = ‖u‖ ^ 2 + inner ℝ u v := by rw [inner_add_right, real_inner_self_eq_norm_sq]
  have hcs : |inner ℝ u v| ≤ ‖u‖ * ‖v‖ := abs_real_inner_le_norm u v
  rw [← hn] at hcs
  have hθ : Real.cos (angle u (u + v)) = (‖u‖ ^ 2 + inner ℝ u v) / (‖u‖ * ‖u + v‖) := by rw [cos_angle, hi]
  have hα : Real.cos (angle u v) = inner ℝ u v / (‖u‖ * ‖u‖) := by rw [cos_angle, ← hn]
  have h2 : Real.cos (2 * angle u (u + v)) = Real.cos (angle u v) := by
    rw [Real.cos_two_mul, hθ, hα, div_pow, mul_pow, hs2]
    have hpos : 0 < 2 * ‖u‖ ^ 2 + 2 * inner ℝ u v := by rw [← hs2]; positivity
    field_simp
    ring
  have hθle : angle u (u + v) ≤ π / 2 := by
    unfold InnerProductGeometry.angle
    rw [Real.arccos_le_pi_div_two, hi]
    have := (abs_le.mp hcs).1
    exact div_nonneg (by nlinarith) (by positivity)
  exact Real.injOn_cos ⟨angle_nonneg _ _, angle_le_pi _ _⟩
    ⟨by linarith [angle_nonneg u (u + v)], by linarith⟩ h2.symm

/-- Predpostavke `romb_kot` se dajo izpolniti (romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i). -/
example :=
  romb_kot (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) romb_ni_kvadrat.1 (by norm_num)
    (fun h => by have := congrArg Complex.re h; simp at this)

/-- Razlaga (kvadrat), Povzetek, tabela: kvadrat ima vse kote prave, enako dolgi in pravokotni diagonali.
trditev: MAT-OS-7/vrste-stirikotnikov#kvadrat-lastnosti
besedilo: »| kvadrat | vse enake | vsi $90^\circ$ | enako dolgi, pravokotni |« -/
theorem kvadrat_lastnosti (A B C D : V) (h : kvadrat A B C D) :
    (∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2) ∧ dist A C = dist B D ∧
    inner ℝ (C - A) (D - B) = 0 := by
  obtain ⟨⟨hp, hα⟩, ⟨_, hr⟩⟩ := h
  exact ⟨(pravokotnik_diagonali A B C D hp).2 hα, (pravokotnik_diagonali A B C D hp).1.mp hα,
    (romb_diagonali A B C D hp).1.mp hr⟩

/-- Predpostavka `kvadrat_lastnosti` se da izpolniti (A = 0, B = 1, C = 1 + i, D = i). -/
example :=
  kvadrat_lastnosti (0:ℂ) 1 (1 + Complex.I) Complex.I (by
    refine ⟨⟨by unfold paralelogram; ring, ?_⟩, ⟨by unfold paralelogram; ring, ?_⟩⟩
    · rw [kot, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
    · rw [Complex.dist_eq, Complex.dist_eq]; simp)

/-! ## Rešeni primeri -/

/-! ## Orodja za dopolnitev: zrcaljenje, enakokraki trapez, podatki -/

/-- Enakokraki trapez z osnovnicama AB in CD (vzporedni, kraka nevzporedna: k ≠ 1) in enakima krakoma AD, BC. -/
def enakokraki (A B C D : V) : Prop :=
  ∃ k : ℝ, 0 < k ∧ k ≠ 1 ∧ C - D = k • (B - A) ∧ dist A D = dist B C

/-- Zgled enakokrakega trapeza s kotom t pri A = 0 (B = 4): oglišči C in D.
Uporabljen je le v primerih izpolnljivosti. -/
noncomputable def Tc (t : ℝ) : ℂ := ((4 - Real.cos t : ℝ) : ℂ) + (Real.sin t : ℂ) * Complex.I

/-- Oglišče D istega zgleda. -/
noncomputable def Td (t : ℝ) : ℂ := Complex.exp (t * Complex.I)

/-- Pomožno: 0, 4, Tc t, Td t je enakokraki trapez s kotom t pri A (0 < t < π/2).
pomozno -/
theorem trapez_zgled (t : ℝ) (h0 : 0 < t) (h1 : t < π / 2) :
    enakokraki (0:ℂ) 4 (Tc t) (Td t) ∧ ∠ (Td t) (0:ℂ) 4 = t ∧ ∠ (Tc t) (Td t) (0:ℂ) = π - t := by
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  have e : enakokraki (0:ℂ) 4 (Tc t) (Td t) := by
    refine ⟨(4 - 2 * Real.cos t) / 4, div_pos (by linarith [Real.cos_le_one t]) (by norm_num), ?_, ?_, ?_⟩
    · intro e; linarith
    · unfold Tc Td
      rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Complex.real_smul]; push_cast; ring
    · unfold Tc Td
      rw [Complex.dist_eq, Complex.dist_eq, zero_sub, norm_neg, Complex.norm_exp_ofReal_mul_I,
        show (4:ℂ) - (((4 - Real.cos t : ℝ) : ℂ) + (Real.sin t : ℂ) * Complex.I) =
          ((Real.cos t : ℝ) : ℂ) + ((-Real.sin t : ℝ) : ℂ) * Complex.I by push_cast; ring,
        Complex.norm_add_mul_I, neg_sq, Real.cos_sq_add_sin_sq, Real.sqrt_one]
  have hα : ∠ (Td t) (0:ℂ) 4 = t := by
    have := kot_exp t 4 (by norm_num) h0.le (by linarith [Real.pi_pos])
    rwa [show ((4:ℝ):ℂ) = 4 by norm_num] at this
  have e' := e
  obtain ⟨k, hk, -, h, -⟩ := e'
  exact ⟨e, hα, by linarith [(trapez_koti (0:ℂ) 4 (Tc t) (Td t) ⟨k, hk, h⟩).1]⟩

/-- Pomožno: koti enakokrakega trapeza: α + δ = π, β = α, γ = δ.
pomozno -/
theorem enakokraki_koti (A B C D : V) (h : enakokraki A B C D) :
    ∠ D A B + ∠ C D A = π ∧ ∠ A B C = ∠ D A B ∧ ∠ B C D = ∠ C D A := by
  obtain ⟨k, hk, hk1, h, hkr⟩ := h
  have e := enakokraki_trapez A B C D k hk hk1 h hkr
  exact ⟨(trapez_koti A B C D ⟨k, hk, h⟩).1, e.1.symm, e.2.1⟩

/-- Pomožno: če je B na premici AC (A ≠ C) in je D enako oddaljen od A in od C kot B, je D = B.
pomozno -/
theorem na_osi (A C B D : V) (t : ℝ) (hB : B = A + t • (C - A)) (h1 : dist A B = dist A D)
    (h2 : dist C B = dist C D) : D = B := by
  rw [dist_eq_norm, dist_eq_norm, norm_sub_rev, norm_sub_rev A] at h1
  rw [dist_eq_norm, dist_eq_norm, norm_sub_rev, norm_sub_rev C] at h2
  have e1 : B - A = t • (C - A) := by rw [hB]; abel
  have e2 : B - C = (B - A) - (C - A) := by abel
  have e3 : D - C = (D - A) - (C - A) := by abel
  rw [e2, e3] at h2
  have s1 := norm_sub_sq_real (B - A) (C - A)
  have s2 := norm_sub_sq_real (D - A) (C - A)
  rw [h2, h1] at s1
  have hi : inner ℝ (D - A) (B - A) = inner ℝ (B - A) (B - A) := by
    conv_lhs => rw [e1]
    conv_rhs => rw [e1]
    rw [real_inner_smul_right, real_inner_smul_right, ← e1]; congr 1; linarith
  have s3 := norm_sub_sq_real (D - A) (B - A)
  rw [hi, real_inner_self_eq_norm_sq, h1] at s3
  have : ‖(D - A) - (B - A)‖ = 0 := by
    apply pow_eq_zero_iff (n := 2) (by norm_num) |>.mp; rw [s3]; ring
  have := norm_eq_zero.mp this
  rw [sub_sub_sub_cancel_right] at this
  exact sub_eq_zero.mp this

/-- Pomožno: v ravnini ℂ zrcaljenje čez premico AC preslika B v D, če je ABCD deltoid (A ≠ C, B ≠ D); razpolovišče
diagonale BD leži na premici AC.
pomozno -/
theorem os_simetrije (A B C D : ℂ) (h : deltoid A B C D) (hAC : A ≠ C) (hBD : B ≠ D) :
    EuclideanGeometry.reflection line[ℝ, A, C] B = D ∧ midpoint ℝ B D ∈ line[ℝ, A, C] := by
  obtain ⟨h1, h2⟩ := h
  set R := EuclideanGeometry.reflection line[ℝ, A, C] B with hR
  have r1 : dist A R = dist A B :=
    EuclideanGeometry.dist_reflection_eq_of_mem _ (left_mem_affineSpan_pair ℝ A C) B
  have r2 : dist C R = dist C B :=
    EuclideanGeometry.dist_reflection_eq_of_mem _ (right_mem_affineSpan_pair ℝ A C) B
  have hne : R ≠ B := by
    intro e
    have hB : B ∈ line[ℝ, A, C] := (EuclideanGeometry.reflection_eq_self_iff B).mp e
    obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hB
    refine hBD (na_osi A C B D t ?_ h1 h2).symm
    rw [← ht, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  have hRD : R = D := by
    rcases EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two (V := ℂ) (P := ℂ)
      Complex.finrank_real_complex hAC hBD (p := R) (dist_comm B A) (by rw [dist_comm, h1])
      (by rw [dist_comm, r1]) (dist_comm B C) (by rw [dist_comm, h2]) (by rw [dist_comm, r2]) with e | e
    · exact absurd e hne
    · exact e
  refine ⟨hRD, ?_⟩
  have hm : midpoint ℝ B D = EuclideanGeometry.orthogonalProjection line[ℝ, A, C] B := by
    rw [← hRD, hR, EuclideanGeometry.reflection_apply', midpoint_eq_iff, AffineEquiv.pointReflection_apply]
  rw [hm]; exact EuclideanGeometry.orthogonalProjection_mem _

/-- Pomožno: kot med poltrakoma a·e^{ix} in b·e^{iy} (a, b > 0, x ≤ y ≤ x + π) je y − x.
pomozno -/
theorem kot_polarno {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h0 : x ≤ y) (h1 : y ≤ x + π) :
    angle ((a : ℂ) * Complex.exp (x * Complex.I)) (b * Complex.exp (y * Complex.I)) = y - x := by
  unfold InnerProductGeometry.angle
  rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I, Complex.norm_real,
    Complex.norm_real, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg hb.le, mul_one, mul_one]
  have hi : inner ℝ ((a : ℂ) * Complex.exp (x * Complex.I)) ((b : ℂ) * Complex.exp (y * Complex.I)) =
      a * b * Real.cos (y - x) := by
    rw [Complex.inner, Complex.exp_mul_I, Complex.exp_mul_I, Real.cos_sub]
    simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]; ring
  rw [hi, mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos (by linarith) (by linarith)]

/-- Pomožno: kot ∠(i, P, −i) za P = −(cos s / sin s) je 2s (0 < s < π/2), za P = cos s / sin s prav tako 2s.
pomozno -/
theorem kot_regata (s : ℝ) (h0 : 0 < s) (h1 : s < π / 2) :
    ∠ Complex.I ((-(Real.cos s / Real.sin s) : ℝ) : ℂ) (-Complex.I) = 2 * s ∧
    ∠ (-Complex.I) ((Real.cos s / Real.sin s : ℝ) : ℂ) Complex.I = 2 * s := by
  have hs : 0 < Real.sin s := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith [Real.pi_pos])
  have g : ∀ x : ℝ, ((1 / Real.sin s : ℝ) : ℂ) * Complex.exp (x * Complex.I) =
      ((Real.cos x / Real.sin s : ℝ) : ℂ) + ((Real.sin x / Real.sin s : ℝ) : ℂ) * Complex.I := by
    intro x; rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]; push_cast; ring
  have hq : Real.sin s / Real.sin s = 1 := div_self hs.ne'
  constructor
  · rw [kot, angle_comm,
      show Complex.I - ((-(Real.cos s / Real.sin s) : ℝ) : ℂ) = ((1 / Real.sin s : ℝ) : ℂ) * Complex.exp (s * Complex.I) by
        rw [g, hq]; push_cast; ring,
      show -Complex.I - ((-(Real.cos s / Real.sin s) : ℝ) : ℂ) =
          ((1 / Real.sin s : ℝ) : ℂ) * Complex.exp ((-s : ℝ) * Complex.I) by
        rw [g, Real.sin_neg, Real.cos_neg, neg_div, hq]; push_cast; ring,
      kot_polarno (by positivity) (by positivity) (by linarith) (by linarith)]
    ring
  · rw [kot, angle_comm,
      show Complex.I - ((Real.cos s / Real.sin s : ℝ) : ℂ) =
          ((1 / Real.sin s : ℝ) : ℂ) * Complex.exp ((π - s : ℝ) * Complex.I) by
        rw [g, Real.sin_pi_sub, Real.cos_pi_sub, hq, neg_div]; push_cast; ring,
      show -Complex.I - ((Real.cos s / Real.sin s : ℝ) : ℂ) =
          ((1 / Real.sin s : ℝ) : ℂ) * Complex.exp ((π + s : ℝ) * Complex.I) by
        rw [g, add_comm π s, Real.sin_add_pi, Real.cos_add_pi, neg_div, neg_div, hq]; push_cast; ring,
      kot_polarno (by positivity) (by positivity) (by linarith) (by linarith)]
    ring

/-- Zgled regatne proge: A levo, C desno od diagonale BD (B = −i, D = i), kota pri A in C sta 2s in 2t. -/
noncomputable def Ra (s : ℝ) : ℂ := ((-(Real.cos s / Real.sin s) : ℝ) : ℂ)

/-- Zgled regatne proge: oglišče C. -/
noncomputable def Rc (t : ℝ) : ℂ := ((Real.cos t / Real.sin t : ℝ) : ℂ)

/-- Pomožno: ±i sta enako oddaljena od vsake točke realne osi.
pomozno -/
theorem dist_os (x : ℝ) : dist (x:ℂ) (-Complex.I) = dist (x:ℂ) Complex.I := by
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp

/-- Pomožno: točka na realni osi levo od 0 in točka desno od 0: 0 je strogo med njima; 0 je strogo med −i in i.
pomozno -/
theorem med_nic {x y : ℝ} (hx : x < 0) (hy : 0 < y) :
    Sbtw ℝ (x:ℂ) 0 (y:ℂ) ∧ Sbtw ℝ (-Complex.I) 0 Complex.I := by
  have hw : ∀ (u v : ℂ) (r : ℝ), 0 ≤ r → r ≤ 1 → AffineMap.lineMap u v r = (0:ℂ) → u ≠ 0 → v ≠ 0 → Sbtw ℝ u 0 v :=
    fun u v r h0 h1 e hu hv => ⟨⟨r, ⟨h0, h1⟩, e⟩, hu.symm, hv.symm⟩
  have hd : 0 < y - x := by linarith
  refine ⟨hw _ _ (-x / (y - x)) (div_nonneg (by linarith) hd.le) ((div_le_one hd).mpr (by linarith)) ?_
    (by exact_mod_cast hx.ne) (by exact_mod_cast hy.ne'), hw _ _ (1 / 2) (by norm_num) (by norm_num) ?_
    (by simp) (by simp)⟩
  · rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, Complex.real_smul]
    have hd' : ((y:ℂ) - x) ≠ 0 := by exact_mod_cast hd.ne'
    push_cast; field_simp; ring
  · rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, Complex.real_smul]; push_cast; ring

/-- Pomožno: regatna proga (s = 40°, t = 20°) je konveksni deltoid (diagonali se sekata v 0) s kotoma 80° in 40°.
pomozno -/
theorem regata : Sbtw ℝ (Ra (40 * π / 180)) 0 (Rc (20 * π / 180)) ∧ Sbtw ℝ (-Complex.I) 0 Complex.I ∧
    deltoid (Ra (40 * π / 180)) (-Complex.I) (Rc (20 * π / 180)) Complex.I ∧
    ∠ Complex.I (Ra (40 * π / 180)) (-Complex.I) = 80 * π / 180 ∧
    ∠ (-Complex.I) (Rc (20 * π / 180)) Complex.I = 40 * π / 180 := by
  have hp := Real.pi_pos
  have q : ∀ s : ℝ, 0 < s → s < π / 2 → 0 < Real.cos s / Real.sin s := fun s h0 h1 =>
    div_pos (Real.cos_pos_of_mem_Ioo ⟨by linarith, h1⟩) (Real.sin_pos_of_pos_of_lt_pi h0 (by linarith))
  have q1 := q (40 * π / 180) (by positivity) (by linarith)
  have q2 := q (20 * π / 180) (by positivity) (by linarith)
  have m := med_nic (neg_neg_of_pos q1) q2
  refine ⟨m.1, m.2, ⟨dist_os _, dist_os _⟩, ?_, ?_⟩
  · unfold Ra; rw [(kot_regata (40 * π / 180) (by positivity) (by linarith)).1]; ring
  · unfold Rc; rw [(kot_regata (20 * π / 180) (by positivity) (by linarith)).2]; ring

/-! ## Vsota kotov v konveksnem štirikotniku, os simetrije deltoida -/

/-- Razlaga (oznake): v konveksnem štirikotniku (diagonali AC in BD se sekata v E) diagonala AC da trikotnika ABC
in ACD; vsak ima vsoto kotov 180° (π), koti štirikotnika so sestavljeni iz kotov obeh trikotnikov.
trditev: MAT-OS-7/vrste-stirikotnikov#vsota-dva-trikotnika
besedilo: »Diagonala razdeli štirikotnik na dva trikotnika, vsak ima vsoto kotov $180^\circ$, zato je« -/
theorem vsota_dva_trikotnika (A B C D E : V) (h1 : Sbtw ℝ A E C) (h2 : Sbtw ℝ B E D) :
    ∠ C A B + ∠ A B C + ∠ B C A = π ∧ ∠ D A C + ∠ A C D + ∠ C D A = π ∧
    ∠ D A B = ∠ D A C + ∠ C A B ∧ ∠ B C D = ∠ B C A + ∠ A C D := by
  have hAC := h1.left_ne_right
  have t1 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi B hAC.symm
  have t2 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi D hAC
  have a1 := EuclideanGeometry.angle_add_angle_eq_of_sbtw_of_sameRay (p := A) h2.symm h1.wbtw.sameRay_vsub_left hAC.symm
  have a2 := EuclideanGeometry.angle_add_angle_eq_of_sbtw_of_sameRay (p := C) h2 h1.symm.wbtw.sameRay_vsub_left hAC
  have e1 := EuclideanGeometry.angle_comm C A B; have e2 := EuclideanGeometry.angle_comm A B C
  have e3 := EuclideanGeometry.angle_comm B C A; have e4 := EuclideanGeometry.angle_comm D A C
  have e5 := EuclideanGeometry.angle_comm A C D; have e6 := EuclideanGeometry.angle_comm C D A
  have e7 := EuclideanGeometry.angle_comm D A B; have e10 := EuclideanGeometry.angle_comm B C D
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Predpostavki `vsota_dva_trikotnika` se dajo izpolniti (regatna proga iz Primera 2, diagonali se sekata v 0). -/
example := vsota_dva_trikotnika _ _ _ _ _ regata.1 regata.2.1

/-- Razlaga, Primer 2 (formula), Povzetek: vsota notranjih kotov konveksnega štirikotnika je 360° (2π). Nekonveksni
štirikotnik tu ni zajet (glava).
trditev: MAT-OS-7/vrste-stirikotnikov#vsota-360
besedilo: »\alpha + \beta + \gamma + \delta = 360^\circ« -/
theorem vsota_360 (A B C D E : V) (h1 : Sbtw ℝ A E C) (h2 : Sbtw ℝ B E D) :
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 360 * π / 180 := by
  obtain ⟨t1, t2, e1, e2⟩ := vsota_dva_trikotnika A B C D E h1 h2
  rw [e1, e2]; linarith

/-- Predpostavki `vsota_360` se dajo izpolniti (regatna proga iz Primera 2). -/
example := vsota_360 _ _ _ _ _ regata.1 regata.2.1

/-- Razlaga (oznake, trapez): v vsakem trapezu z osnovnicama AB in CD sta kota ob kraku AD skupaj 180°.
trditev: MAT-OS-7/vrste-stirikotnikov#trapez-krak-ad
besedilo: »\alpha + \delta = 180^\circ« -/
theorem trapez_krak_ad (A B C D : V) (h : trapez A B C D) : ∠ D A B + ∠ C D A = 180 * π / 180 := by
  rw [(trapez_koti A B C D h).1]; ring

/-- Predpostavka `trapez_krak_ad` se da izpolniti (A = 0, B = 4, C = 3 + i, D = 1 + i, k = 1/2). -/
example :=
  trapez_krak_ad (0:ℂ) 4 (3 + Complex.I) (1 + Complex.I) ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩

/-- Razlaga (oznake, trapez): v vsakem trapezu z osnovnicama AB in CD sta kota ob kraku BC skupaj 180°.
trditev: MAT-OS-7/vrste-stirikotnikov#trapez-krak-bc
besedilo: »\beta + \gamma = 180^\circ« -/
theorem trapez_krak_bc (A B C D : V) (h : trapez A B C D) : ∠ A B C + ∠ B C D = 180 * π / 180 := by
  rw [(trapez_koti A B C D h).2.1]; ring

/-- Predpostavka `trapez_krak_bc` se da izpolniti (isti trapez). -/
example :=
  trapez_krak_bc (0:ℂ) 4 (3 + Complex.I) (1 + Complex.I) ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩

/-- Razlaga (premisli o deltoidu): trikotnika ABC in ADC imata enake vse tri stranice, zato sta skladna (Mathlib:
`Congruent`), zato imata enaka kota pri B in D (∠ABC = ∠ADC); enaka sta tudi druga dva para istoležnih kotov.
trditev: MAT-OS-7/vrste-stirikotnikov#deltoid-skladna
besedilo: »Trikotnika $ABC$ in $ADC$ imata enake vse tri stranice: $|AB| = |AD|$, $|CB| = |CD|$, stranica $AC$ pa je skupna. Po izreku sss sta skladna, zato imata enake istoležne kote; kot pri $B$ je enak kotu pri $D$.« -/
theorem deltoid_skladna (A B C D : V) (h1 : dist A B = dist A D) (h2 : dist C B = dist C D) :
    Congruent ![A, B, C] ![A, D, C] ∧ ∠ A B C = ∠ A D C ∧ ∠ B C A = ∠ D C A ∧ ∠ C A B = ∠ C A D := by
  have hc : Congruent ![A, B, C] ![A, D, C] :=
    EuclideanGeometry.side_side_side h1 (by rw [dist_comm, h2, dist_comm]) rfl
  exact ⟨hc, EuclideanGeometry.angle_eq_of_congruent hc 0 1 2, EuclideanGeometry.angle_eq_of_congruent hc 1 2 0,
    EuclideanGeometry.angle_eq_of_congruent hc 2 0 1⟩

/-- Predpostavki `deltoid_skladna` se dajo izpolniti (regatna proga iz Primera 2). -/
example := deltoid_skladna _ _ _ _ regata.2.2.1.1 regata.2.2.1.2

/-- Primer 1 (formula): v paralelogramu je α + β = 180°, γ = α, δ = β.
trditev: MAT-OS-7/vrste-stirikotnikov#primer1-formula
besedilo: »V paralelogramu: $\alpha + \beta = 180^\circ$, $\gamma = \alpha$, $\delta = \beta$« -/
theorem primer1_formula (A B C D : V) (h : paralelogram A B C D) :
    ∠ D A B + ∠ A B C = 180 * π / 180 ∧ ∠ B C D = ∠ D A B ∧ ∠ C D A = ∠ A B C := by
  obtain ⟨h1, h2, h3⟩ := par_koti A B C D h
  exact ⟨by rw [h3]; ring, h1.symm, h2.symm⟩

/-- Predpostavka `primer1_formula` se da izpolniti (A = 0, B = 1, C = 3 + i, D = 2 + i v ℂ). -/
example := primer1_formula (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Primer 1: paralelogram z α = 65°: β = 180° − 65° = 115°, γ = 65°, δ = 115°; preizkus vsote
65 + 115 + 65 + 115 = 360.
trditev: MAT-OS-7/vrste-stirikotnikov#primer1
besedilo: »Odgovor: kot pri $B$ meri $115^\circ$, pri $C$ $65^\circ$ in pri $D$ $115^\circ$.« -/
theorem primer1 (A B C D : V) (h : paralelogram A B C D) (hα : ∠ D A B = 65 * π / 180) :
    ∠ A B C = 115 * π / 180 ∧ ∠ B C D = 65 * π / 180 ∧ ∠ C D A = 115 * π / 180 ∧ (180:ℝ) - 65 = 115 ∧
    (65:ℝ) + 115 + 65 + 115 = 360 := by
  obtain ⟨h1, h2, h3⟩ := par_koti A B C D h
  refine ⟨by linarith, by linarith, by linarith, by norm_num, by norm_num⟩

/-- Predpostavke `primer1` se dajo izpolniti (paralelogram v ℂ s kotom 65° pri A, `par_obstaja`). -/
example :=
  primer1 (0:ℂ) 1 (1 + (Complex.exp ((65 * π / 180 : ℝ) * Complex.I))) (Complex.exp ((65 * π / 180 : ℝ) * Complex.I)) ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1)
    ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2)

/-- Primer 1, korak 1: sosednja kota paralelograma sta skupaj 180°, zato pri α = 65° velja β = 180° − 65° = 115°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer1-k1
besedilo: »Kota $\alpha$ in $\beta$ sta sosednja, zato skupaj merita $180^\circ$: $\beta = 180^\circ - 65^\circ = 115^\circ$.« -/
theorem primer1_k1 (A B C D : V) (h : paralelogram A B C D) (hα : ∠ D A B = 65 * π / 180) :
    ∠ D A B + ∠ A B C = 180 * π / 180 ∧ ∠ A B C = (180 - 65) * π / 180 ∧ ((180:ℝ) - 65) * π / 180 = 115 * π / 180 := by
  have := (primer1_formula A B C D h).1
  exact ⟨this, by linarith, by ring⟩

/-- Primer 1, korak 2: nasprotna kota sta enaka: γ = α = 65°, δ = β = 115°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer1-k2
besedilo: »Nasprotna kota sta enaka: $\gamma = \alpha = 65^\circ$ in $\delta = \beta = 115^\circ$.« -/
theorem primer1_k2 (A B C D : V) (h : paralelogram A B C D) (hα : ∠ D A B = 65 * π / 180) :
    (∠ B C D = ∠ D A B ∧ ∠ D A B = 65 * π / 180) ∧ ∠ C D A = ∠ A B C ∧ ∠ A B C = 115 * π / 180 := by
  have f := primer1_formula A B C D h
  exact ⟨⟨f.2.1, hα⟩, f.2.2, (primer1 A B C D h hα).1⟩

/-- Primer 1, korak 3: vsota dobljenih kotov je 65° + 115° + 65° + 115° = 360°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer1-k3
besedilo: »Preverimo vsoto: $65^\circ + 115^\circ + 65^\circ + 115^\circ = 360^\circ$« -/
theorem primer1_k3 (A B C D : V) (h : paralelogram A B C D) (hα : ∠ D A B = 65 * π / 180) :
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = (65 + 115 + 65 + 115) * π / 180 ∧
    (65:ℝ) + 115 + 65 + 115 = 360 := by
  obtain ⟨a, b, c, -⟩ := primer1 A B C D h hα
  exact ⟨by rw [hα, a, b, c]; ring, by norm_num⟩

/-- Predpostavke `primer1_k1` se dajo izpolniti (paralelogram v ℂ s kotom 65° pri A, `par_obstaja`). -/
example := primer1_k1 (0:ℂ) 1 (1 + Complex.exp ((65 * π / 180 : ℝ) * Complex.I))
  (Complex.exp ((65 * π / 180 : ℝ) * Complex.I)) ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1)
  ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2)

/-- Predpostavke `primer1_k2` se dajo izpolniti (isti paralelogram). -/
example := primer1_k2 (0:ℂ) 1 (1 + Complex.exp ((65 * π / 180 : ℝ) * Complex.I))
  (Complex.exp ((65 * π / 180 : ℝ) * Complex.I)) ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1)
  ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2)

/-- Predpostavke `primer1_k3` se dajo izpolniti (isti paralelogram). -/
example := primer1_k3 (0:ℂ) 1 (1 + Complex.exp ((65 * π / 180 : ℝ) * Complex.I))
  (Complex.exp ((65 * π / 180 : ℝ) * Complex.I)) ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1)
  ((par_obstaja (65 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2)

/-- Primer 2, korak 2 (ravnina ℂ, A ≠ C, B ≠ D): pri |AB| = |AD|, |CB| = |CD| zrcaljenje čez premico AC pusti A in C pri
miru in preslika B v D; zato je β = δ.
trditev: MAT-OS-7/vrste-stirikotnikov#primer2-os
besedilo: »Enaki stranici se stikata v $A$ in v $C$, zato je os simetrije diagonala $AC$. Ta prezrcali $B$ v $D$, torej je $\beta = \delta$.« -/
theorem primer2_os (A B C D : ℂ) (h1 : dist A B = dist A D) (h2 : dist C B = dist C D) (hAC : A ≠ C) (hBD : B ≠ D) :
    EuclideanGeometry.reflection line[ℝ, A, C] A = A ∧ EuclideanGeometry.reflection line[ℝ, A, C] C = C ∧
    EuclideanGeometry.reflection line[ℝ, A, C] B = D ∧ ∠ A B C = ∠ C D A :=
  ⟨(EuclideanGeometry.reflection_eq_self_iff A).mpr (left_mem_affineSpan_pair ℝ A C),
    (EuclideanGeometry.reflection_eq_self_iff C).mpr (right_mem_affineSpan_pair ℝ A C),
    (os_simetrije A B C D ⟨h1, h2⟩ hAC hBD).1, (deltoid_lastnosti A B C D ⟨h1, h2⟩).1⟩

/-- Predpostavke `primer2_os` se dajo izpolniti (regatna proga s kotoma 80° in 40°). -/
example := primer2_os _ _ _ _ regata.2.2.1.1 regata.2.2.1.2 regata.1.left_ne_right regata.2.1.left_ne_right

/-- Primer 2, koraki 3–5 s koti lika: v konveksnem deltoidu z α = 80° in γ = 40° je β = δ = 120°, vsota kotov pa
80° + 120° + 40° + 120° = 360°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer2-k5
besedilo: »Preverimo: $80^\circ + 120^\circ + 40^\circ + 120^\circ = 360^\circ$« -/
theorem primer2_k5 (A B C D E : V) (h1 : Sbtw ℝ A E C) (h2 : Sbtw ℝ B E D) (h : deltoid A B C D)
    (hα : ∠ D A B = 80 * π / 180) (hγ : ∠ B C D = 40 * π / 180) :
    ∠ A B C = 120 * π / 180 ∧ ∠ C D A = 120 * π / 180 ∧
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = (80 + 120 + 40 + 120) * π / 180 ∧ (80:ℝ) + 120 + 40 + 120 = 360 := by
  have s := vsota_360 A B C D E h1 h2
  have e := (deltoid_lastnosti A B C D h).1
  exact ⟨by linarith, by linarith, by linarith, by norm_num⟩

/-- Predpostavke `primer2_k5` se dajo izpolniti (regatna proga `regata`: B = −i, D = i, A in C na realni osi). -/
example := primer2_k5 _ _ _ _ _ regata.1 regata.2.1 regata.2.2.1 regata.2.2.2.1 regata.2.2.2.2

/-- Primer 2: v deltoidu je β = δ (`deltoid_lastnosti`); z vsoto kotov 360° in α = 80°, γ = 40° je
β = δ natanko 120° (360 − 80 − 40 = 240, 240 : 2 = 120; preizkus 80 + 120 + 40 + 120 = 360).
trditev: MAT-OS-7/vrste-stirikotnikov#primer2
besedilo: »Kota sta enaka, zato vsak meri $240^\circ : 2 = 120^\circ$.« -/
theorem primer2 (β δ : ℝ) (hbd : β = δ) : 80 + β + 40 + δ = 360 ↔ β = 120 ∧ δ = 120 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 2, koraki 3–5 (in `<<RACUN`).
trditev: MAT-OS-7/vrste-stirikotnikov#primer2-koraki
besedilo: »Za kota $\beta$ in $\delta$ skupaj ostane $360^\circ - 80^\circ - 40^\circ = 240^\circ$.« -/
theorem primer2_koraki : (360:ℝ) - 80 - 40 = 240 ∧ (240:ℝ) / 2 = 120 ∧ (80:ℝ) + 120 + 40 + 120 = 360 := by
  norm_num

/-- Predpostavka `primer2` se da izpolniti (β = δ = 120). -/
example :=
  primer2 120 120 rfl

/-- Primer 3: enakokraki trapez z δ = 3α: α = 45°, δ = 3 · 45° = 135°, β = α = 45°, γ = δ = 135°
(α + 3α = 180°, 4α = 180°).
trditev: MAT-OS-7/vrste-stirikotnikov#primer3
besedilo: »Odgovor: kota ob cesti $AB$ merita po $45^\circ$, kota ob cesti $CD$ pa po $135^\circ$.« -/
theorem primer3 (A B C D : V) (k : ℝ) (hk : 0 < k) (hk1 : k ≠ 1) (h : C - D = k • (B - A))
    (hkr : dist A D = dist B C) (h3 : ∠ C D A = 3 * ∠ D A B) :
    ∠ D A B = 45 * π / 180 ∧ ∠ C D A = 135 * π / 180 ∧ ∠ A B C = 45 * π / 180 ∧ ∠ B C D = 135 * π / 180 := by
  have hs := (trapez_koti A B C D ⟨k, hk, h⟩).1
  obtain ⟨e1, e2, _⟩ := enakokraki_trapez A B C D k hk hk1 h hkr
  have hα : ∠ D A B = 45 * π / 180 := by linarith
  refine ⟨hα, by linarith, by linarith, by linarith⟩

/-- Primer 3 in `<<RACUN`: α + 3α = 180 natanko pri α = 45; 3 · 45 = 135; vsota 45 + 45 + 135 + 135 = 360.
trditev: MAT-OS-7/vrste-stirikotnikov#primer3-racun
besedilo: »Delimo s $4$: $\alpha = 45^\circ$.« -/
theorem primer3_racun (x : ℝ) : (x + 3 * x = 180 ↔ x = 45) ∧ (3:ℝ) * 45 = 135 ∧ (45:ℝ) + 45 + 135 + 135 = 360 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩

/-- Predpostavke `primer3` se dajo izpolniti: enakokraki trapez iz `enakokraki_obstaja` (A = 0, B = 4) s kotom 45° pri A. -/
example : True := by
  obtain ⟨C, D, k, hk, hk1, h, hkr, hα⟩ :=
    enakokraki_obstaja (45 * π / 180) (by positivity) (by linarith [Real.pi_pos])
  have hs := (trapez_koti (0:ℂ) 4 C D ⟨k, hk, h⟩).1
  have := primer3 (0:ℂ) 4 C D k hk hk1 h hkr (by linarith)
  trivial

/-- Primer 3, korak 3: iz α + δ = 180° in δ = 3α sledi α + 3α = 180° oziroma 4α = 180°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer3-k3
besedilo: »Vstavimo $\delta = 3\alpha$: $\alpha + 3\alpha = 180^\circ$, torej $4\alpha = 180^\circ$.« -/
theorem primer3_k3 (A B C D : V) (h : enakokraki A B C D) (h3 : ∠ C D A = 3 * ∠ D A B) :
    ∠ D A B + 3 * ∠ D A B = 180 * π / 180 ∧ 4 * ∠ D A B = 180 * π / 180 := by
  have := (enakokraki_koti A B C D h).1
  constructor <;> linarith

/-- Primer 3, korak 5: δ = 3 · 45° = 135°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer3-k5
besedilo: »Potem je $\delta = 3 \cdot 45^\circ = 135^\circ$.« -/
theorem primer3_k5 (A B C D : V) (h : enakokraki A B C D) (h3 : ∠ C D A = 3 * ∠ D A B) :
    ∠ C D A = 3 * (45 * π / 180) ∧ ∠ C D A = 135 * π / 180 ∧ (3:ℝ) * 45 = 135 := by
  have := (enakokraki_koti A B C D h).1
  exact ⟨by linarith, by linarith, by norm_num⟩

/-- Primer 3, korak 6: trapez je enakokrak, zato β = α = 45° in γ = δ = 135°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer3-k6
besedilo: »Trapez je enakokrak, zato je $\beta = \alpha = 45^\circ$ in $\gamma = \delta = 135^\circ$.« -/
theorem primer3_k6 (A B C D : V) (h : enakokraki A B C D) (h3 : ∠ C D A = 3 * ∠ D A B) :
    (∠ A B C = ∠ D A B ∧ ∠ D A B = 45 * π / 180) ∧ ∠ B C D = ∠ C D A ∧ ∠ C D A = 135 * π / 180 := by
  have := enakokraki_koti A B C D h
  exact ⟨⟨this.2.1, by linarith [this.1]⟩, this.2.2, by linarith [this.1]⟩

/-- Primer 3, korak 7: vsota dobljenih kotov je 45° + 45° + 135° + 135° = 360°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer3-k7
besedilo: »Preverimo: $45^\circ + 45^\circ + 135^\circ + 135^\circ = 360^\circ$« -/
theorem primer3_k7 (A B C D : V) (h : enakokraki A B C D) (h3 : ∠ C D A = 3 * ∠ D A B) :
    (∠ D A B = 45 * π / 180 ∧ ∠ A B C = 45 * π / 180 ∧ ∠ B C D = 135 * π / 180 ∧ ∠ C D A = 135 * π / 180) ∧
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = (45 + 45 + 135 + 135) * π / 180 ∧ (45:ℝ) + 45 + 135 + 135 = 360 := by
  obtain ⟨a, b, c⟩ := enakokraki_koti A B C D h
  exact ⟨⟨by linarith, by linarith, by linarith, by linarith⟩, by linarith, by norm_num⟩

/-- Pomožno: enakokraki trapez z δ = 3α obstaja (`trapez_zgled` s kotom 45°).
pomozno -/
theorem parcela : enakokraki (0:ℂ) 4 (Tc (45 * π / 180)) (Td (45 * π / 180)) ∧
    ∠ (Tc (45 * π / 180)) (Td (45 * π / 180)) (0:ℂ) = 3 * ∠ (Td (45 * π / 180)) (0:ℂ) 4 := by
  have z := trapez_zgled (45 * π / 180) (by positivity) (by linarith [Real.pi_pos])
  exact ⟨z.1, by rw [z.2.1, z.2.2]; ring⟩

/-- Predpostavki `primer3_k3` se dajo izpolniti (enakokraki trapez s kotom 45° pri A). -/
example := primer3_k3 _ _ _ _ parcela.1 parcela.2

/-- Predpostavki `primer3_k5` se dajo izpolniti (isti trapez). -/
example := primer3_k5 _ _ _ _ parcela.1 parcela.2

/-- Predpostavki `primer3_k6` se dajo izpolniti (isti trapez). -/
example := primer3_k6 _ _ _ _ parcela.1 parcela.2

/-- Predpostavki `primer3_k7` se dajo izpolniti (isti trapez). -/
example := primer3_k7 _ _ _ _ parcela.1 parcela.2

/-- Primer 4 (romb, kot med AC in AB 35°): α = 2 · 35° = 70°, γ = α = 70°, β = δ = 180° − 70° = 110°
(B ≠ A, C ≠ A); preizkus 70 + 110 + 70 + 110 = 360.
trditev: MAT-OS-7/vrste-stirikotnikov#primer4
besedilo: »$\beta = 180^\circ - 70^\circ = 110^\circ$ in $\delta = \beta = 110^\circ$.« -/
theorem primer4 (A B C D : V) (h : romb A B C D) (hB : B ≠ A) (hCA : C ≠ A) (h35 : ∠ B A C = 35 * π / 180) :
    ∠ D A B = 70 * π / 180 ∧ ∠ B C D = 70 * π / 180 ∧ ∠ A B C = 110 * π / 180 ∧ ∠ C D A = 110 * π / 180 ∧
    (2:ℝ) * 35 = 70 ∧ (180:ℝ) - 70 = 110 ∧ (70:ℝ) + 110 + 70 + 110 = 360 := by
  have hk := par_koti A B C D h.1
  have hα : ∠ D A B = 70 * π / 180 := by rw [(romb_kot A B C D h hB hCA).2, h35]; ring
  refine ⟨hα, by linarith [hk.1], by linarith [hk.2.2], by linarith [hk.2.1, hk.2.2], by norm_num, by norm_num,
    by norm_num⟩

/-- Predpostavke `primer4` se dajo izpolniti: romb A = 0, B = 1, D = e^{i·70°}, C = 1 + D ima ∠BAC = 35°. -/
example : True := by
  set t : ℝ := 70 * π / 180 with ht
  have h0 : 0 ≤ t := by rw [ht]; positivity
  have hπ : t ≤ π := by rw [ht]; linarith [Real.pi_pos]
  obtain ⟨hp, hα⟩ := par_obstaja t h0 hπ
  have hr : romb (0:ℂ) 1 (1 + Complex.exp (t * Complex.I)) (Complex.exp (t * Complex.I)) :=
    ⟨hp, by rw [Complex.dist_eq, Complex.dist_eq, zero_sub, zero_sub, norm_neg, norm_neg, norm_one,
      Complex.norm_exp_ofReal_mul_I]⟩
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by rw [ht]; linarith [Real.pi_pos]⟩
  have hC : (1 + Complex.exp (t * Complex.I)) ≠ 0 := by
    intro e
    have := congrArg Complex.re e
    rw [Complex.add_re, Complex.one_re, Complex.exp_ofReal_mul_I_re, Complex.zero_re] at this
    linarith
  have h35 : ∠ (1:ℂ) 0 (1 + Complex.exp (t * Complex.I)) = 35 * π / 180 := by
    have := (romb_kot _ _ _ _ hr one_ne_zero hC).2
    rw [hα] at this
    linarith
  have := primer4 (0:ℂ) 1 (1 + Complex.exp (t * Complex.I)) (Complex.exp (t * Complex.I)) hr one_ne_zero hC h35
  trivial

/-- Primer 4, korak 1: diagonala AC romba razpolavlja kot α, zato je α = 2 · 35° = 70° (B ≠ A, C ≠ A).
trditev: MAT-OS-7/vrste-stirikotnikov#primer4-k1
besedilo: »Bližnjica $AC$ je diagonala, ki razpolavlja kot $\alpha$: $\alpha = 2 \cdot 35^\circ = 70^\circ$.« -/
theorem primer4_k1 (A B C D : V) (h : romb A B C D) (hB : B ≠ A) (hCA : C ≠ A) (h35 : ∠ B A C = 35 * π / 180) :
    ∠ B A C = ∠ C A D ∧ ∠ D A B = 2 * (35 * π / 180) ∧ ∠ D A B = 70 * π / 180 ∧ (2:ℝ) * 35 = 70 := by
  have k := romb_kot A B C D h hB hCA
  exact ⟨k.1, by rw [k.2, h35], by rw [k.2, h35]; ring, by norm_num⟩

/-- Primer 4, korak 2: nasprotna kota romba sta enaka: γ = α = 70°.
trditev: MAT-OS-7/vrste-stirikotnikov#primer4-k2
besedilo: »Nasprotna kota sta enaka: $\gamma = \alpha = 70^\circ$.« -/
theorem primer4_k2 (A B C D : V) (h : romb A B C D) (hB : B ≠ A) (hCA : C ≠ A) (h35 : ∠ B A C = 35 * π / 180) :
    ∠ B C D = ∠ D A B ∧ ∠ D A B = 70 * π / 180 :=
  ⟨(par_koti A B C D h.1).1.symm, (primer4 A B C D h hB hCA h35).1⟩

/-- Pomožno: romb 0, 1, 1 + e^{i·70°}, e^{i·70°} ima ∠BAC = 35° (B ≠ A, C ≠ A).
pomozno -/
theorem pot : romb (0:ℂ) 1 (1 + Td (70 * π / 180)) (Td (70 * π / 180)) ∧ 1 + Td (70 * π / 180) ≠ 0 ∧
    ∠ (1:ℂ) 0 (1 + Td (70 * π / 180)) = 35 * π / 180 := by
  have hp := Real.pi_pos
  obtain ⟨p, hα⟩ := par_obstaja (70 * π / 180) (by positivity) (by linarith)
  have hr : romb (0:ℂ) 1 (1 + Td (70 * π / 180)) (Td (70 * π / 180)) :=
    ⟨p, by unfold Td; rw [Complex.dist_eq, Complex.dist_eq, zero_sub, zero_sub, norm_neg, norm_neg, norm_one,
      Complex.norm_exp_ofReal_mul_I]⟩
  have hc : 0 < Real.cos (70 * π / 180) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hC : 1 + Td (70 * π / 180) ≠ 0 := by
    intro e
    have := congrArg Complex.re e
    unfold Td at this
    rw [Complex.add_re, Complex.one_re, Complex.exp_ofReal_mul_I_re, Complex.zero_re] at this
    linarith
  refine ⟨hr, hC, ?_⟩
  have := (romb_kot _ _ _ _ hr one_ne_zero hC).2
  unfold Td at this ⊢
  rw [hα] at this
  linarith

/-- Predpostavke `primer4_k1` se dajo izpolniti (romb v ℂ s kotom 70° pri A). -/
example := primer4_k1 _ _ _ _ pot.1 one_ne_zero pot.2.1 pot.2.2

/-- Predpostavke `primer4_k2` se dajo izpolniti (isti romb). -/
example := primer4_k2 _ _ _ _ pot.1 one_ne_zero pot.2.1 pot.2.2

/-! ## Pogoste napake in Preveri se -/

/-- Pogoste napake 1: vsota kotov štirikotnika ni 180°, ampak 2 · 180° = 360° (dokazano za trapez in paralelogram,
`trapez_koti`, `par_vsota`).
pomozno – le račun 2 · 180 = 360; razrez štirikotnika na dva trikotnika ni dokazan (glava). -/
theorem dva_trikotnika : (2:ℝ) * 180 = 360 := by norm_num

/-- Pogoste napake 1: konveksni štirikotnik z diagonalo AC razpade na dva trikotnika, zato je vsota njegovih kotov
2 · 180° = 360°, ne 180°.
trditev: MAT-OS-7/vrste-stirikotnikov#napaka-vsota
besedilo: »štirikotnik razpade na dva trikotnika, zato je vsota $2 \cdot 180^\circ = 360^\circ$« -/
theorem napaka_vsota (A B C D E : V) (h1 : Sbtw ℝ A E C) (h2 : Sbtw ℝ B E D) :
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A =
      (∠ C A B + ∠ A B C + ∠ B C A) + (∠ D A C + ∠ A C D + ∠ C D A) ∧
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A = 2 * (180 * π / 180) ∧ (2:ℝ) * 180 = 360 ∧
    ∠ D A B + ∠ A B C + ∠ B C D + ∠ C D A ≠ 180 * π / 180 := by
  obtain ⟨t1, t2, e1, e2⟩ := vsota_dva_trikotnika A B C D E h1 h2
  have s := vsota_360 A B C D E h1 h2
  refine ⟨by rw [e1, e2]; ring, by linarith, by norm_num, ?_⟩
  rw [s]; intro e; have := Real.pi_pos; linarith

/-- Predpostavki `napaka_vsota` se dajo izpolniti (regatna proga iz Primera 2). -/
example := napaka_vsota _ _ _ _ _ regata.1 regata.2.1

/-- Pogoste napake 3: v vsakem trapezu sta kota ob kraku skupaj 180° (α + δ in β + γ), v enakokrakem je še α = β in γ = δ; v
splošnem pa ne: trapez A = 0, B = 4, C = 2 + i, D = i ima α ≠ β, α + β ≠ 180° in α ≠ γ.
trditev: MAT-OS-7/vrste-stirikotnikov#napaka-trapez
besedilo: »do $180^\circ$ se dopolnjujeta kota ob istem **kraku** ($\alpha + \delta$ in $\beta + \gamma$), ker sta osnovnici vzporedni. Kota ob isti osnovnici sta enaka na primer v enakokrakem trapezu, v splošnem pa ne.« -/
theorem napaka_trapez (A B C D : V) (h : trapez A B C D) :
    (∠ D A B + ∠ C D A = π ∧ ∠ A B C + ∠ B C D = π) ∧ (enakokraki A B C D → ∠ D A B = ∠ A B C ∧ ∠ B C D = ∠ C D A) ∧
    (trapez (0:ℂ) 4 (2 + Complex.I) Complex.I ∧ ∠ Complex.I (0:ℂ) 4 ≠ ∠ (0:ℂ) 4 (2 + Complex.I) ∧
      ∠ Complex.I (0:ℂ) 4 + ∠ (0:ℂ) 4 (2 + Complex.I) ≠ π ∧ ∠ Complex.I (0:ℂ) 4 ≠ ∠ 4 (2 + Complex.I) Complex.I) := by
  have k := trapez_koti A B C D h
  have hz : trapez (0:ℂ) 4 (2 + Complex.I) Complex.I :=
    ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩
  have hα : ∠ Complex.I (0:ℂ) 4 = π / 2 := by
    rw [kot, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
  have hβ : ∠ (0:ℂ) 4 (2 + Complex.I) ≠ π / 2 := by
    rw [kot, Ne, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; norm_num
  have hz2 := (trapez_koti _ _ _ _ hz).2.1
  refine ⟨⟨k.1, k.2.1⟩, fun e => ⟨(enakokraki_koti A B C D e).2.1.symm, (enakokraki_koti A B C D e).2.2⟩, hz,
    ?_, ?_, ?_⟩
  · rw [hα]; exact hβ.symm
  · rw [hα]; intro e; exact hβ (by linarith)
  · rw [hα]; intro e; exact hβ (by linarith)

/-- Predpostavki `napaka_trapez` se dajo izpolniti (enakokraki trapez s kotom 45°). -/
example := (napaka_trapez _ _ _ _
    ⟨1 / 2, by norm_num, show (3 + Complex.I) - (1 + Complex.I) = (1 / 2 : ℝ) • ((4:ℂ) - 0) by
      rw [Complex.real_smul]; push_cast; ring⟩).2.1
  ⟨1 / 2, by norm_num, by norm_num, by rw [Complex.real_smul]; push_cast; ring, by
    rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num⟩

/-- Pogoste napake 4 (ravnina ℂ): v deltoidu os simetrije AC prezrcali B v D, zato je β = δ; oglišči A in C sta na osi.
Kota α in γ v splošnem nista enaka: deltoid A = −2, B = −i, C = 1, D = i ima γ = 90° in α ≠ 90°.
trditev: MAT-OS-7/vrste-stirikotnikov#napaka-deltoid
besedilo: »enaka sta le kota, ki ju os simetrije prezrcali enega v drugega, torej kota med različno dolgima stranicama ($\beta = \delta$).« -/
theorem napaka_deltoid (A B C D : ℂ) (h : deltoid A B C D) (hAC : A ≠ C) (hBD : B ≠ D) :
    EuclideanGeometry.reflection line[ℝ, A, C] B = D ∧ ∠ A B C = ∠ C D A ∧
    (deltoid (-2:ℂ) (-Complex.I) 1 Complex.I ∧ dist (-2:ℂ) (-Complex.I) ≠ dist (1:ℂ) (-Complex.I) ∧
      ∠ (-Complex.I) (1:ℂ) Complex.I = π / 2 ∧
      ∠ Complex.I (-2:ℂ) (-Complex.I) ≠ ∠ (-Complex.I) (1:ℂ) Complex.I) := by
  have hγ : ∠ (-Complex.I) (1:ℂ) Complex.I = π / 2 := by
    rw [kot, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
  refine ⟨(os_simetrije A B C D h hAC hBD).1, (deltoid_lastnosti A B C D h).1, ⟨?_, ?_⟩, ?_, hγ, ?_⟩
  · have := dist_os (-2); push_cast at this; exact this
  · have := dist_os 1; push_cast at this; exact this
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
  · rw [hγ, kot, Ne, ← inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; norm_num

/-- Predpostavke `napaka_deltoid` se dajo izpolniti (regatna proga iz Primera 2). -/
example := napaka_deltoid _ _ _ _ regata.2.2.1 regata.1.left_ne_right regata.2.1.left_ne_right

/-! ## Povzetek -/

/-- Povzetek (paralelogram): dva para vzporednih (in enako dolgih) stranic, B − A = C − D in D − A = C − B; α = γ,
β = δ, α + β = 180°; diagonali se razpolavljata.
trditev: MAT-OS-7/vrste-stirikotnikov#povzetek-paralelogram
besedilo: »Paralelogram: dva para vzporednih stranic; $\alpha = \gamma$, $\beta = \delta$, $\alpha + \beta = 180^\circ$; diagonali se razpolavljata.« -/
theorem povzetek_paralelogram (A B C D : V) (h : paralelogram A B C D) :
    (B - A = C - D ∧ D - A = C - B) ∧ ∠ D A B = ∠ B C D ∧ ∠ A B C = ∠ C D A ∧ ∠ D A B + ∠ A B C = 180 * π / 180 ∧
    midpoint ℝ A C = midpoint ℝ B D := by
  obtain ⟨h1, h2, h3⟩ := par_koti A B C D h
  refine ⟨⟨h, ?_⟩, h1, h2, by rw [h3]; ring, par_diagonali A B C D h⟩
  unfold paralelogram at h
  rw [show C = B - A + D by rw [h]; abel]; abel

/-- Predpostavka `povzetek_paralelogram` se da izpolniti (A = 0, B = 1, C = 3 + i, D = 2 + i v ℂ). -/
example := povzetek_paralelogram (0:ℂ) 1 (3 + Complex.I) (2 + Complex.I) (by unfold paralelogram; ring)

/-- Povzetek (pravokotnik, romb, kvadrat): pravokotnik ima vse kote 90° in e = f; romb vse stranice enake, diagonali
pravokotni in razpolavljata kote; kvadrat ima oboje: vse naštete lastnosti pravokotnika in romba.
trditev: MAT-OS-7/vrste-stirikotnikov#povzetek-posebni
besedilo: »Pravokotnik: vsi koti $90^\circ$, $e = f$. Romb: vse stranice enake, diagonali pravokotni in razpolavljata kote. Kvadrat: oboje.« -/
theorem povzetek_posebni (A B C D : V) :
    (pravokotnik A B C D → ∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 ∧
      dist A C = dist B D) ∧
    (romb A B C D → (dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A) ∧
      inner ℝ (C - A) (D - B) = 0 ∧
      ∠ B A C = ∠ D A C ∧ ∠ B C A = ∠ D C A ∧ ∠ C B D = ∠ A B D ∧ ∠ C D B = ∠ A D B) ∧
    (kvadrat A B C D → (∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 ∧ dist A C = dist B D) ∧
      (dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A) ∧ inner ℝ (C - A) (D - B) = 0 ∧
      ∠ B A C = ∠ D A C ∧ ∠ B C A = ∠ D C A ∧ ∠ C B D = ∠ A B D ∧ ∠ C D B = ∠ A D B) := by
  have hp : pravokotnik A B C D → ∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 ∧
      dist A C = dist B D := fun h => by
    have k := pravokotnik_diagonali A B C D h.1
    have q := k.2 h.2
    exact ⟨h.2, q.1, q.2.1, q.2.2, k.1.mp h.2⟩
  have hr : romb A B C D → (dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A) ∧
      inner ℝ (C - A) (D - B) = 0 ∧
      ∠ B A C = ∠ D A C ∧ ∠ B C A = ∠ D C A ∧ ∠ C B D = ∠ A B D ∧ ∠ C D B = ∠ A D B := fun h => by
    have k := romb_diagonali A B C D h.1
    exact ⟨k.2 h.2, k.1.mp h.2, romb_razpolavlja A B C D h⟩
  exact ⟨hp, hr, fun h => ⟨hp h.1, hr h.2⟩⟩

/-- Predpostavka v `povzetek_posebni` (romb) se da izpolniti (`romb_ni_kvadrat`). -/
example := (povzetek_posebni (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I)).2.1 romb_ni_kvadrat.1

/-- Povzetek (deltoid, ravnina ℂ): dva para enakih sosednjih stranic; zrcaljenje čez AC preslika B v D (os simetrije) in
razpolovišče BD leži na AC; diagonali sta pravokotni; β = δ.
trditev: MAT-OS-7/vrste-stirikotnikov#povzetek-deltoid
besedilo: »Deltoid: dva para enakih sosednjih stranic; os simetrije je diagonala $AC$; diagonali pravokotni; $\beta = \delta$.« -/
theorem povzetek_deltoid (A B C D : ℂ) (h : deltoid A B C D) (hAC : A ≠ C) (hBD : B ≠ D) :
    (dist A B = dist A D ∧ dist C B = dist C D) ∧ EuclideanGeometry.reflection line[ℝ, A, C] B = D ∧
    midpoint ℝ B D ∈ line[ℝ, A, C] ∧ inner ℝ (C - A) (D - B) = 0 ∧ ∠ A B C = ∠ C D A := by
  have o := os_simetrije A B C D h hAC hBD
  have l := deltoid_lastnosti A B C D h
  exact ⟨h, o.1, o.2, l.2.2.2, l.1⟩

/-- Predpostavke `povzetek_deltoid` se dajo izpolniti (regatna proga iz Primera 2). -/
example := povzetek_deltoid _ _ _ _ regata.2.2.1 regata.1.left_ne_right regata.2.1.left_ne_right

/-! ## Preveri se, povratne informacije -/

/-- Preveri se 2: z vsoto kotov 360° in α = 90°, β = 75°, γ = 110° je δ natanko 85°; napačni odgovori
275 (vsota danih), 75 (δ = β kot v paralelogramu) in 70 (γ + δ = 180° kot v trapezu: 180 − 110 = 70) ne
ustrezajo.
trditev: MAT-OS-7/vrste-stirikotnikov#preveri2
besedilo: »$\delta = 360^\circ - 90^\circ - 75^\circ - 110^\circ = 85^\circ$.« -/
theorem preveri2 (δ : ℝ) : (90 + 75 + 110 + δ = 360 ↔ δ = 85) ∧ (360:ℝ) - 90 - 75 - 110 = 85 ∧
    (90:ℝ) + 75 + 110 = 275 ∧ (180:ℝ) - 110 = 70 ∧ (90:ℝ) + 75 + 110 + 75 ≠ 360 ∧
    (90:ℝ) + 75 + 110 + 70 ≠ 360 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Preveri se 2 (napačni odgovor 70): štirikotnik s koti naloge nima vzporednih stranic. Če bi bil trapez z AB ∥ CD, ne bi
moglo biti β = 75° in γ = 110° (75 + 110 ≠ 180); če bi bil trapez z BC ∥ DA, ne bi moglo biti α = 90° in β = 75°
(90 + 75 ≠ 180). Iz γ + δ = 180° in γ = 110° bi dobil δ = 70°, vsota kotov pa bi bila 345° ≠ 360°.
trditev: MAT-OS-7/vrste-stirikotnikov#preveri2-ni-trapez
besedilo: »Uporabil si $\gamma + \delta = 180^\circ$ kot pri trapezu, $ABCD$ pa nima vzporednih stranic.« -/
theorem preveri2_ni_trapez (A B C D : V) :
    (trapez A B C D → ¬ (∠ A B C = 75 * π / 180 ∧ ∠ B C D = 110 * π / 180)) ∧
    (trapez B C D A → ¬ (∠ D A B = 90 * π / 180 ∧ ∠ A B C = 75 * π / 180)) ∧
    (∀ δ : ℝ, 110 + δ = 180 ↔ δ = 70) ∧ (90:ℝ) + 75 + 110 + 70 = 345 ∧ (345:ℝ) ≠ 360 := by
  refine ⟨fun h e => ?_, fun h e => ?_, fun δ => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩
  · have := trapez_krak_bc A B C D h
    rw [e.1, e.2] at this; nlinarith [Real.pi_pos]
  · have := trapez_krak_ad B C D A h
    rw [e.2, e.1] at this
    nlinarith [Real.pi_pos]

/-- Predpostavka prvega dela `preveri2_ni_trapez` se da izpolniti (trapez 0, 4, 3 + i, 1 + i). -/
example := (preveri2_ni_trapez (0:ℂ) 4 (3 + Complex.I) (1 + Complex.I)).1
  ⟨1 / 2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩

/-- Predpostavka drugega dela `preveri2_ni_trapez` se da izpolniti (trapez z BC ∥ DA: 0, 4, 4 + i, 2i). -/
example := (preveri2_ni_trapez (0:ℂ) 4 (4 + Complex.I) (2 * Complex.I)).2.1
  ⟨2, by norm_num, by rw [Complex.real_smul]; push_cast; ring⟩

/-- Preveri se 3: paralelogram z enakimi stranicami je romb: diagonali sta pravokotni, se še vedno razpolavljata,
enako dolgi pa sta le, če je kot pravi (kvadrat).
trditev: MAT-OS-7/vrste-stirikotnikov#preveri3
besedilo: »Lik z vsemi stranicami enakimi je romb. Diagonali romba sta pravokotni in se razpolavljata.« -/
theorem preveri3 (A B C D : V) (h : romb A B C D) :
    inner ℝ (C - A) (D - B) = 0 ∧ midpoint ℝ A C = midpoint ℝ B D ∧ (dist A C = dist B D ↔ ∠ D A B = π / 2) :=
  ⟨(romb_diagonali A B C D h.1).1.mp h.2, par_diagonali A B C D h.1, (pravokotnik_diagonali A B C D h.1).1.symm⟩

/-- Predpostavka `preveri3` se da izpolniti (romb A = 0, B = 5, C = 8 + 4i, D = 3 + 4i). -/
example :=
  preveri3 (0:ℂ) 5 (8 + 4 * Complex.I) (3 + 4 * Complex.I) romb_ni_kvadrat.1

/-- Preveri se 4: v enakokrakem trapezu z α = 50° je β = 50°, γ = δ = 180° − 50° = 130° (vsota 360°); Nikini koti
dajo 50 · 4 = 200 ≠ 360, napaka je v 2. koraku (γ ≠ α).
trditev: MAT-OS-7/vrste-stirikotnikov#preveri4
besedilo: »Pravilno: $\gamma = 180^\circ - 50^\circ = 130^\circ$ (kota ob kraku $BC$), zato $\delta = 130^\circ$.« -/
theorem preveri4 (A B C D : V) (k : ℝ) (hk : 0 < k) (hk1 : k ≠ 1) (h : C - D = k • (B - A))
    (hkr : dist A D = dist B C) (h50 : ∠ D A B = 50 * π / 180) :
    ∠ A B C = 50 * π / 180 ∧ ∠ B C D = 130 * π / 180 ∧ ∠ C D A = 130 * π / 180 ∧ ∠ B C D ≠ ∠ D A B ∧
    (180:ℝ) - 50 = 130 ∧ (50:ℝ) + 50 + 130 + 130 = 360 ∧ (50:ℝ) * 4 = 200 := by
  have hs := trapez_koti A B C D ⟨k, hk, h⟩
  obtain ⟨e1, e2, _⟩ := enakokraki_trapez A B C D k hk hk1 h hkr
  have hγ : ∠ B C D = 130 * π / 180 := by linarith [hs.2.1]
  refine ⟨by linarith, hγ, by linarith [hs.1], ?_, by norm_num, by norm_num, by norm_num⟩
  rw [hγ, h50]; intro e; have := Real.pi_pos; nlinarith

/-- Predpostavke `preveri4` se dajo izpolniti: enakokraki trapez iz `enakokraki_obstaja` (A = 0, B = 4) s kotom 50° pri A. -/
example : True := by
  obtain ⟨C, D, k, hk, hk1, h, hkr, hα⟩ :=
    enakokraki_obstaja (50 * π / 180) (by positivity) (by linarith [Real.pi_pos])
  have := preveri4 (0:ℂ) 4 C D k hk hk1 h hkr hα
  trivial

/-- Preveri se 4 (1. korak je pravilen): v enakokrakem trapezu sta kota ob isti osnovnici enaka, β = α, γ = δ; pri
α = 50° je zato β = 50°.
trditev: MAT-OS-7/vrste-stirikotnikov#preveri4-korak1
besedilo: »V enakokrakem trapezu sta kota ob isti osnovnici enaka, zato $\beta = \alpha$ drži.« -/
theorem preveri4_korak1 (A B C D : V) (h : enakokraki A B C D) :
    ∠ A B C = ∠ D A B ∧ ∠ B C D = ∠ C D A ∧ (∠ D A B = 50 * π / 180 → ∠ A B C = 50 * π / 180) := by
  have k := enakokraki_koti A B C D h
  exact ⟨k.2.1, k.2.2, fun e => by rw [k.2.1, e]⟩

/-- Predpostavki `preveri4_korak1` se dajo izpolniti (enakokraki trapez s kotom 50°). -/
example :=
  (preveri4_korak1 _ _ _ _ (trapez_zgled (50 * π / 180) (by positivity) (by linarith [Real.pi_pos])).1).2.2
    (trapez_zgled (50 * π / 180) (by positivity) (by linarith [Real.pi_pos])).2.1

/-- Preveri se 5 in `<<RACUN`: enakokraki trapez z δ = 2α: α + 2α = 180° da α = 60°, δ = 2 · 60° = 120°,
β = α = 60°, γ = δ = 120°.
trditev: MAT-OS-7/vrste-stirikotnikov#preveri5
besedilo: »$\alpha = \beta = 60^\circ$, $\gamma = \delta = 120^\circ$.« -/
theorem preveri5 (A B C D : V) (k : ℝ) (hk : 0 < k) (hk1 : k ≠ 1) (h : C - D = k • (B - A))
    (hkr : dist A D = dist B C) (h2 : ∠ C D A = 2 * ∠ D A B) :
    ∠ D A B = 60 * π / 180 ∧ ∠ C D A = 120 * π / 180 ∧ ∠ A B C = 60 * π / 180 ∧ ∠ B C D = 120 * π / 180 := by
  have hs := (trapez_koti A B C D ⟨k, hk, h⟩).1
  obtain ⟨e1, e2, _⟩ := enakokraki_trapez A B C D k hk hk1 h hkr
  have hα : ∠ D A B = 60 * π / 180 := by linarith
  refine ⟨hα, by linarith, by linarith, by linarith⟩

/-- Predpostavke `preveri5` se dajo izpolniti: enakokraki trapez iz `enakokraki_obstaja` (A = 0, B = 4) s kotom 60° pri A. -/
example : True := by
  obtain ⟨C, D, k, hk, hk1, h, hkr, hα⟩ :=
    enakokraki_obstaja (60 * π / 180) (by positivity) (by linarith [Real.pi_pos])
  have hs := (trapez_koti (0:ℂ) 4 C D ⟨k, hk, h⟩).1
  have := preveri5 (0:ℂ) 4 C D k hk hk1 h hkr (by linarith)
  trivial

/-- Preveri se 5 in `<<RACUN`: x + 2x = 180 natanko pri x = 60; 2 · 60 = 120. Ostale vrstice `<<RACUN`.
pomozno – strojni preizkus vrstic <<RACUN (vsak račun je citiran pri izreku svoje razlage) -/
theorem racun (x : ℝ) : (x + 2 * x = 180 ↔ x = 60) ∧ (2:ℝ) * 60 = 120 ∧ (180:ℝ) - 65 = 115 ∧
    (65:ℝ) + 115 + 65 + 115 = 360 ∧ (360:ℝ) - 80 - 40 = 240 ∧ (240:ℝ) / 2 = 120 ∧ (3:ℝ) * 45 = 135 ∧
    (2:ℝ) * 35 = 70 ∧ (180:ℝ) - 70 = 110 ∧ (360:ℝ) - 90 - 75 - 110 = 85 ∧ (180:ℝ) - 50 = 130 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_7.VrsteStirikotnikov
