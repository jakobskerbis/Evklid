/-
vir: content/lessons/MAT-OS-8/uporaba-pitagorovega-izreka.md
sha256: 84793aa81ffc272c2c8285c90bda95f0565aa151d0e97d8aa84f38797ba3f59d
Model: splošna pravila so dokazana geometrijsko v evklidskem prostoru (točke v `P`, razdalja `dist`, kot `∠`;
pravi kot je ∠ = π/2), iz Mathlibovega Pitagorovega izreka
`EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two`; zgledi, da se predpostavke dajo
izpolniti, so v ravnini `EuclideanSpace ℝ (Fin 2)` ali v ℂ. Obrazca d = √(a² + b²) in v = √(b² − (a/2)²) nista ločeni
definiciji: sledita iz geometrijskih izrekov (`hipotenuza`, `kateta`, `visina`); koraki primerov so dokazani za vsak
trikotnik z danimi stranicami; pravokotnik ima oglišča (0, 0), (a, 0), (a, b), (0, b) v ℂ; ploščina trikotnika je
Mathlibova `Affine.Triangle.volume`; računi s števili so v ℝ;
decimalna števila so točni ulomki. »≈ a« na k decimalk je |x − a| < ½·10⁻ᵏ. Lean ima
√x = 0 za x < 0; vse dokazane enakosti s korenom imajo nenegativen radikand (pri formuli za višino pogoj
a/2 ≤ b, ki velja v vsakem enakokrakem trikotniku).
Ni v Leanu: zgodovina (mezopotamske tablice, pisarji, naloga s tramom kot zgodba; dokazani so njeni računi);
risbe, skice in simulacija z lestvijo (opažanje, da višina na zidu pri večjem odmiku pada vse hitreje —
konkavnost √(L² − x²) — zahtevno, še ni dokazano); postopek »nariši skico, označi pravi kot, odgovori s stavkom
in enoto« (navodila); da je pri lestvi, rampi, toboganu ali zastavici pravi kot tam, kjer pravi lekcija (podatek
modela; dokazano je pravilo za pravokotni trikotnik s pravim kotom v danem oglišču); »ravna pot je najkrajša« za
krive poti (dokazano je za lomljene črte); Lukov napačni račun kot vprašanje kviza (dokazan je pravilni);
enote (m, cm, cm²) in »brez robov«; Preveri se 1 (razvrstitev nalog v besedah; dokazano je, da se hipotenuza
dobi s seštevanjem, kateta z odštevanjem kvadratov).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.UporabaPitagorovegaIzreka

open Real EuclideanGeometry

/-! ## Pomožno -/

/-- Pomožno: √x = a, če je a ≥ 0 in a² = x (za korake »√2500 = 50«).
pomozno – orodje za korenjenje v korakih -/
theorem koren (x a : ℝ) (ha : 0 ≤ a) (h : a ^ 2 = x) : √x = a := by
  rw [← h, Real.sqrt_sq ha]

/-- Predpostavke `koren` se dajo izpolniti (a = 50, x = 2500). -/
example : (0 : ℝ) ≤ 50 ∧ (50 : ℝ) ^ 2 = 2500 := by norm_num

/-- Pomožno: |√x − a| < e, če je e > 0, a − e ≥ 0 in (a − e)² < x < (a + e)².
pomozno – orodje za ocene korenov -/
theorem blizu_koren (x a e : ℝ) (he : 0 < e) (h0 : 0 ≤ a - e) (h1 : (a - e) ^ 2 < x) (h2 : x < (a + e) ^ 2) :
    |√x - a| < e := by
  rw [abs_lt]
  constructor
  · have := (Real.lt_sqrt h0).2 h1; linarith
  · have := (Real.sqrt_lt' (by linarith : 0 < a + e)).2 h2; linarith

/-- Predpostavke `blizu_koren` se dajo izpolniti (√2 ≈ 1,41). -/
example : (0 : ℝ) < 0.005 ∧ (0 : ℝ) ≤ 1.41 - 0.005 ∧ ((1.41 : ℝ) - 0.005) ^ 2 < 2 ∧ (2 : ℝ) < (1.41 + 0.005) ^ 2 := by norm_num

/-! ## Splošna pravila (geometrija) -/

section Geometrija

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Pitagorov izrek v obliki lekcije: v trikotniku ABC s pravim kotom pri B je AC² = AB² + BC².
pomozno – Pitagorov izrek iz prejšnje lekcije, tu orodje (lekcija ga le uporablja) -/
theorem pitagora (A B C : P) (h : ∠ A B C = π / 2) : dist A C ^ 2 = dist A B ^ 2 + dist B C ^ 2 := by
  have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A B C).2 h
  rw [dist_comm C B] at this
  nlinarith

/-- Višina na osnovnico enakokrakega trikotnika ABC z osnovnico AB: AC = BC, vznožje D leži na daljici AB, pri D sta prava kota. -/
def VisinaEnakokrakega (A B C D : P) : Prop :=
  dist A C = dist B C ∧ ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 ∧ Wbtw ℝ A D B

/-- Pomožno: razdalja v ℂ iz koordinat.
pomozno – orodje za račun razdalje -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

/-- Pomožno: kot v ℂ je pravi natanko tedaj, ko je skalarni produkt krakov 0.
pomozno – orodje za prave kote iz koordinat -/
theorem pravi_c (z w u : ℂ) :
    ∠ z w u = π / 2 ↔ (z.re - w.re) * (u.re - w.re) + (z.im - w.im) * (u.im - w.im) = 0 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp only [Complex.inner, vsub_eq_sub]
  simp
  constructor <;> intro h <;> linarith

/-- Pomožno: pravokotni trikotnik s katetama a, b in hipotenuzo c obstaja, če je a² + b² = c².
pomozno – orodje za izpolnljivost predpostavk -/
theorem pravokotni (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a ^ 2 + b ^ 2 = c ^ 2) :
    ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A B = a ∧ dist B C = b ∧ dist A C = c ∧ A ≠ B ∧ B ≠ C := by
  have h1 : dist (⟨a, 0⟩ : ℂ) 0 = a := dist_c ha.le (by simp)
  have h2 : dist (0 : ℂ) ⟨0, b⟩ = b := dist_c hb.le (by simp)
  exact ⟨⟨a, 0⟩, 0, ⟨0, b⟩, by rw [pravi_c]; simp, h1, h2, dist_c hc.le (by simpa using h),
    dist_pos.1 (by rw [h1]; exact ha), dist_pos.1 (by rw [h2]; exact hb)⟩

/-- Pomožno: enakokraki trikotnik z osnovnico a, višino v in krakom b obstaja, če je (a/2)² + v² = b².
pomozno – orodje za izpolnljivost predpostavk -/
theorem enakokraki (a v b : ℝ) (ha : 0 < a) (hv : 0 < v) (hb : 0 < b) (h : (a / 2) ^ 2 + v ^ 2 = b ^ 2) :
    ∃ A B C D : ℂ, VisinaEnakokrakega A B C D ∧ dist A B = a ∧ dist A C = b ∧ dist C D = v := by
  have h1 : dist (⟨-(a / 2), 0⟩ : ℂ) ⟨0, v⟩ = b := dist_c hb.le (by simp; linarith)
  have h2 : dist (⟨a / 2, 0⟩ : ℂ) ⟨0, v⟩ = b := dist_c hb.le (by simp; linarith)
  refine ⟨⟨-(a / 2), 0⟩, ⟨a / 2, 0⟩, ⟨0, v⟩, 0, ⟨by rw [h1, h2], by rw [pravi_c]; simp, by rw [pravi_c]; simp, ?_⟩,
    dist_c ha.le (by simp; ring), h1, dist_c hv.le (by simp)⟩
  refine ⟨1 / 2, by norm_num, ?_⟩
  apply Complex.ext <;> simp [AffineMap.lineMap_apply]; ring

/-- Razlaga 2, 3 in Povzetek 4: hipotenuzo (nasproti pravega kota) dobiš s seštevanjem kvadratov:
AC = √(AB² + BC²); diagonala pravokotnika d = √(a² + b²) (pravi kot v oglišču B).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#hipotenuza
besedilo: »Če iščeš hipotenuzo, kvadrata **seštej**.« -/
theorem hipotenuza (A B C : P) (h : ∠ A B C = π / 2) : dist A C = √(dist A B ^ 2 + dist B C ^ 2) := by
  rw [← pitagora A B C h, Real.sqrt_sq dist_nonneg]
/-- Predpostavke trditve `hipotenuza` se dajo izpolniti. -/
example : ∃ A B C : ℂ, dist A B = 40 ∧ dist B C = 30 ∧ dist A C = √(dist A B ^ 2 + dist B C ^ 2) := by
  obtain ⟨A, B, C, h, h1, h2, -⟩ := pravokotni 40 30 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h1, h2, hipotenuza A B C h⟩

/-- Razlaga 2 in Povzetek 4: kateto dobiš z odštevanjem: AB = √(AC² − BC²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#kateta
besedilo: »Če iščeš kateto, od kvadrata hipotenuze **odštej** kvadrat znane katete.« -/
theorem kateta (A B C : P) (h : ∠ A B C = π / 2) : dist A B = √(dist A C ^ 2 - dist B C ^ 2) := by
  rw [pitagora A B C h, add_sub_cancel_right, Real.sqrt_sq dist_nonneg]
/-- Predpostavke trditve `kateta` se dajo izpolniti. -/
example : ∃ A B C : ℂ, dist A C = 13 ∧ dist B C = 5 ∧ dist A B = √(dist A C ^ 2 - dist B C ^ 2) := by
  obtain ⟨A, B, C, h, -, h2, h3, -⟩ := pravokotni 12 5 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h3, h2, kateta A B C h⟩

/-- Razlaga 5, korak 4 in Povzetek 5: v pravokotnem trikotniku (B ≠ A, B ≠ C) je hipotenuza najdaljša stranica.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#hipotenuza-najdaljsa
besedilo: »hipotenuza mora biti najdaljša stranica« -/
theorem hipotenuza_najdaljsa (A B C : P) (h : ∠ A B C = π / 2) (hA : A ≠ B) (hC : B ≠ C) :
    dist A B < dist A C ∧ dist B C < dist A C := by
  have e := pitagora A B C h
  have h1 : 0 < dist A B := dist_pos.2 hA
  have h2 : 0 < dist B C := dist_pos.2 hC
  constructor <;> nlinarith [dist_nonneg (x := A) (y := C)]
/-- Predpostavke trditve `hipotenuza_najdaljsa` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A B < dist A C ∧ dist B C < dist A C := by
  obtain ⟨A, B, C, h, -, -, -, hA, hC⟩ := pravokotni 40 30 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, hipotenuza_najdaljsa A B C h hA hC⟩

/-- Razlaga 3 (obrazec): diagonala od (0, 0) do (a, b) razdeli pravokotnik z oglišči (0, 0), (a, 0), (a, b), (0, b) na dva
pravokotna trikotnika (prava kota v (a, 0) in (0, b)) in meri d = √(a² + b²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#obrazec-diagonala
besedilo: »$$d = \sqrt{a^2 + b^2}$$« -/
theorem obrazec_diagonala (a b : ℝ) :
    ∠ (0 : ℂ) ⟨a, 0⟩ ⟨a, b⟩ = π / 2 ∧ ∠ (0 : ℂ) ⟨0, b⟩ ⟨a, b⟩ = π / 2 ∧ dist (0 : ℂ) ⟨a, b⟩ = √(a ^ 2 + b ^ 2) := by
  refine ⟨by rw [pravi_c]; simp, by rw [pravi_c]; simp, dist_c (Real.sqrt_nonneg _) ?_⟩
  rw [Real.sq_sqrt (by positivity)]; simp

/-- Razlaga 3, Premisli: v vsakem (nerazrojenem) trikotniku je vsaka stranica krajša od vsote drugih dveh, zato je d < a + b
za pravokotnik s stranicama a, b > 0; ravna pot je najkrajša: nobena pot po lomljeni črti s točkami p 0, …, p n ni krajša od
daljice med krajiščema.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#ravna-pot
besedilo: »V vsakem trikotniku je ena stranica krajša od vsote drugih dveh, zato je $d < a + b$. Ravna pot je najkrajša.« -/
theorem ravna_pot (A B C : P) (h : ¬ Collinear ℝ ({A, B, C} : Set P)) :
    (dist A C < dist A B + dist B C ∧ dist A B < dist A C + dist C B ∧ dist B C < dist B A + dist A C) ∧
      (∀ a b : ℝ, 0 < a → 0 < b → dist (0 : ℂ) ⟨a, b⟩ < a + b) ∧
      ∀ (p : ℕ → P) (n : ℕ), dist (p 0) (p n) ≤ ∑ i ∈ Finset.range n, dist (p i) (p (i + 1)) := by
  refine ⟨⟨?_, ?_, ?_⟩, fun a b ha hb => ?_, dist_le_range_sum_dist⟩
  · exact dist_lt_dist_add_dist_iff.2 fun w => h w.collinear
  · refine dist_lt_dist_add_dist_iff.2 fun w => h ?_
    have := w.collinear; rwa [Set.pair_comm C B] at this
  · refine dist_lt_dist_add_dist_iff.2 fun w => h ?_
    have := w.collinear; rwa [Set.insert_comm] at this
  · rw [(obrazec_diagonala a b).2.2, Real.sqrt_lt' (by linarith)]; nlinarith

/-- Pomožno: točke 0, 1, i ne ležijo na isti premici.
pomozno – orodje za izpolnljivost predpostavk -/
theorem nekolinearne : ¬ Collinear ℝ ({0, 1, Complex.I} : Set ℂ) := by
  intro h
  rw [collinear_iff_of_mem (p₀ := (0 : ℂ)) (by simp)] at h
  obtain ⟨v, hv⟩ := h
  obtain ⟨r, hr⟩ := hv 1 (by simp)
  obtain ⟨s, hs⟩ := hv Complex.I (by simp)
  have r1 := congrArg Complex.re hr; have r2 := congrArg Complex.im hr
  have s1 := congrArg Complex.re hs; have s2 := congrArg Complex.im hs
  simp at r1 r2 s1 s2
  rcases r2 with r2 | r2
  · simp [r2] at r1
  · simp [r2] at s2

/-- Predpostavke `ravna_pot` se dajo izpolniti. -/
example := (ravna_pot (0 : ℂ) 1 Complex.I nekolinearne).2.1 40 30 (by norm_num) (by norm_num)

/-- Bolj natančno: če je v enakokrakem trikotniku AC = BC in je D vznožje višine iz C (pravi kot pri D v obeh
trikotnikih ADC, BDC), je AD² = AC² − CD² = BC² − CD² = DB², torej AD = DB.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#visina-razpolovi
besedilo: »Desni strani sta enaki, zato je $AD = DB$« -/
theorem visina_razpolovi (A B C D : P) (hk : dist A C = dist B C) (h1 : ∠ A D C = π / 2)
    (h2 : ∠ B D C = π / 2) : dist A D = dist D B := by
  have e1 := pitagora A D C h1
  have e2 := pitagora B D C h2
  have : dist A D ^ 2 = dist B D ^ 2 := by rw [hk] at e1; linarith
  rw [dist_comm D B]
  exact (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 this
/-- Predpostavke trditve `visina_razpolovi` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 10 ∧ dist A C = 13 ∧ dist A D = dist D B := by
  obtain ⟨A, B, C, D, ⟨hk, h1, h2, -⟩, ha, hb, -⟩ := enakokraki 10 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, ha, hb, visina_razpolovi A B C D hk h1 h2⟩

/-- Razlaga 4 in Povzetek 3: višina enakokrakega trikotnika z osnovnico a = AB in krakom b = AC = BC, ki ima
vznožje D na osnovnici: CD = √(b² − (a/2)²) (višina razpolovi osnovnico).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#visina
besedilo: »Višina enakokrakega trikotnika: $v = \sqrt{b^2 - \left(\frac{a}{2}\right)^2}$« -/
theorem visina (A B C D : P) (hk : dist A C = dist B C) (h1 : ∠ A D C = π / 2) (h2 : ∠ B D C = π / 2)
    (hD : Wbtw ℝ A D B) : dist C D = √(dist A C ^ 2 - (dist A B / 2) ^ 2) := by
  have hr := visina_razpolovi A B C D hk h1 h2
  have hs := hD.dist_add_dist
  have hpol : dist A D = dist A B / 2 := by linarith
  have e := pitagora A D C h1
  rw [← hpol, e, add_sub_cancel_left, Real.sqrt_sq dist_nonneg, dist_comm]
/-- Predpostavke trditve `visina` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 10 ∧ dist A C = 13 ∧ dist C D = √(dist A C ^ 2 - (dist A B / 2) ^ 2) := by
  obtain ⟨A, B, C, D, ⟨hk, h1, h2, hD⟩, ha, hb, -⟩ := enakokraki 10 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, ha, hb, visina A B C D hk h1 h2 hD⟩

end Geometrija

/-- Zgled za `pitagora`, `hipotenuza`, `kateta`, `hipotenuza_najdaljsa`, `visina_razpolovi` in `visina`:
enakokraki trikotnik A(−5, 0), B(5, 0), C(0, 12) z vznožjem višine D(0, 0) izpolni vse predpostavke
(pravi kot pri D v ADC in BDC, AC = BC, D med A in B, A ≠ D, D ≠ C). -/
example :
    let A : EuclideanSpace ℝ (Fin 2) := !₂[-5, 0]
    let B : EuclideanSpace ℝ (Fin 2) := !₂[5, 0]
    let C : EuclideanSpace ℝ (Fin 2) := !₂[0, 12]
    let D : EuclideanSpace ℝ (Fin 2) := !₂[0, 0]
    ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 ∧ dist A C = dist B C ∧ Wbtw ℝ A D B ∧ A ≠ D ∧ D ≠ C := by
  intro A B C D
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [A, C, D, PiLp.inner_apply, Fin.sum_univ_two]
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [B, C, D, PiLp.inner_apply, Fin.sum_univ_two]
  · simp [A, B, C, EuclideanSpace.dist_eq, Fin.sum_univ_two]
  · refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
    ext i; fin_cases i <;> simp [A, B, D, AffineMap.lineMap_apply] ; norm_num
  · intro h; have := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 0) h; simp [A, D] at this
  · intro h; have := congrArg (fun x : EuclideanSpace ℝ (Fin 2) => x 1) h; simp [C, D] at this

/-! ## Obrazci (algebra) -/

section Zgledi
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Razlaga 4 (obrazec): v enakokrakem trikotniku z osnovnico a in krakom b je a/2 druga kateta in višina v = √(b² − (a/2)²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#obrazec-visina
besedilo: »$$v = \sqrt{b^2 - \left(\frac{a}{2}\right)^2}$$« -/
theorem obrazec_visina (A B C D : P) (a b v : ℝ) (h : VisinaEnakokrakega A B C D) (ha : dist A B = a) (hb : dist A C = b)
    (hv : dist C D = v) : dist A D = a / 2 ∧ v = √(b ^ 2 - (a / 2) ^ 2) := by
  obtain ⟨hk, h1, h2, hD⟩ := h
  have hr := visina_razpolovi A B C D hk h1 h2
  exact ⟨by linarith [hD.dist_add_dist], by rw [← ha, ← hb, ← hv]; exact visina A B C D hk h1 h2 hD⟩

/-- Predpostavke `obrazec_visina` se dajo izpolniti (a = 10, b = 13, v = 12). -/
example : ∃ A B C D : ℂ, VisinaEnakokrakega A B C D ∧ dist A D = 10 / 2 ∧ (12 : ℝ) = √(13 ^ 2 - (10 / 2) ^ 2) := by
  obtain ⟨A, B, C, D, h, ha, hb, hv⟩ := enakokraki 10 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, h, obrazec_visina A B C D 10 13 12 h ha hb hv⟩

/-- Razlaga 4: enakostranični trikotnik s stranico a je enakokrak s krakom a, zato je njegova višina v = √(a² − (a/2)²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#enakostranicni-poseben
besedilo: »Enakostranični trikotnik s stranico $a$ je poseben primer: krak je enak osnovnici, zato je $v = \sqrt{a^2 - \left(\frac{a}{2}\right)^2}$.« -/
theorem enakostranicni_poseben (A B C D : P) (a v : ℝ) (hD : Wbtw ℝ A D B) (h1 : ∠ A D C = π / 2) (h2 : ∠ B D C = π / 2)
    (ha : dist A B = a) (hb : dist A C = a) (hc : dist B C = a) (hv : dist C D = v) :
    VisinaEnakokrakega A B C D ∧ v = √(a ^ 2 - (a / 2) ^ 2) := by
  have h : VisinaEnakokrakega A B C D := ⟨by rw [hb, hc], h1, h2, hD⟩
  exact ⟨h, (obrazec_visina A B C D a a v h ha hb hv).2⟩

/-- Predpostavke `enakostranicni_poseben` se dajo izpolniti (a = 2, v = √3). -/
example : ∃ A B C D : ℂ, VisinaEnakokrakega A B C D ∧ (√3 : ℝ) = √(2 ^ 2 - (2 / 2) ^ 2) := by
  obtain ⟨A, B, C, D, ⟨hk, h1, h2, hD⟩, ha, hb, hv⟩ := enakokraki 2 (√3) 2 (by norm_num) (by positivity) (by norm_num)
    (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
  exact ⟨A, B, C, D, enakostranicni_poseben A B C D 2 (√3) hD h1 h2 ha hb (hk ▸ hb) hv⟩
end Zgledi

/-- Razlaga 3 in Povzetek 2: diagonala kvadrata d = √(a² + a²) = √(2a²) = a√2 (a ≥ 0).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#diagonala-kvadrata
besedilo: »$d = \sqrt{a^2 + a^2} = \sqrt{2a^2} = a\sqrt{2}$« -/
theorem diagonala_kvadrata (a : ℝ) (ha : 0 ≤ a) : √(a ^ 2 + a ^ 2) = √(2 * a ^ 2) ∧ √(2 * a ^ 2) = a * √2 := by
  refine ⟨by ring_nf, ?_⟩
  rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq ha, mul_comm]

/-- Predpostavka `diagonala_kvadrata` se da izpolniti (a = 1). -/
example := diagonala_kvadrata 1 (by norm_num)

/-- Zakaj se tega učimo in Razlaga 3: diagonala kvadrata je √2 ≈ 1,41-krat daljša od stranice.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#tablica
besedilo: »Danes vemo, da je to $\sqrt{2} \approx 1{,}41$.« -/
theorem tablica : |√2 - 1.41| < 0.005 := blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3, »Premisli«: pot po diagonali je krajša od poti ob dveh stranicah: √(a² + b²) < a + b (a, b > 0).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#diagonala-krajsa
besedilo: »zato je $d < a + b$« -/
theorem diagonala_krajsa (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : √(a ^ 2 + b ^ 2) < a + b := by
  rw [Real.sqrt_lt' (by linarith)]; nlinarith

/-- Predpostavke `diagonala_krajsa` se dajo izpolniti (a = 40, b = 30). -/
example := diagonala_krajsa 40 30 (by norm_num) (by norm_num)

/-- Razlaga 4 in Bolj natančno: višina enakostraničnega trikotnika √(a² − (a/2)²) = √(a² − a²/4) = √(3a²/4) = a√3/2
(a ≥ 0).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#enakostranicni
besedilo: »$$v = \sqrt{a^2 - \frac{a^2}{4}} = \sqrt{\frac{3a^2}{4}} = \frac{a\sqrt{3}}{2}$$« -/
theorem enakostranicni (a : ℝ) (ha : 0 ≤ a) :
    √(a ^ 2 - (a / 2) ^ 2) = √(a ^ 2 - a ^ 2 / 4) ∧ √(a ^ 2 - a ^ 2 / 4) = √(3 * a ^ 2 / 4) ∧
      √(3 * a ^ 2 / 4) = a * √3 / 2 := by
  refine ⟨by ring_nf, by ring_nf, ?_⟩
  have h3 : (a * √3 / 2) ^ 2 = 3 * a ^ 2 / 4 := by
    rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num)]; ring
  rw [← h3, Real.sqrt_sq (by positivity)]

/-- Predpostavka `enakostranicni` se da izpolniti (a = 30). -/
example := enakostranicni 30 (by norm_num)

/-- Razlaga 4 »Premisli« in Preveri se 3: pri enakem kraku b daljša osnovnica (0 ≤ a₁ < a₂ ≤ 2b) da manjšo
višino: √(b² − (a₂/2)²) < √(b² − (a₁/2)²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#visina-pada
besedilo: »ko se $\frac{a}{2}$ poveča, odštejemo več, zato je $v$ manjša.« -/
theorem visina_pada (a₁ a₂ b : ℝ) (h0 : 0 ≤ a₁) (h12 : a₁ < a₂) (h2 : a₂ ≤ 2 * b) :
    √(b ^ 2 - (a₂ / 2) ^ 2) < √(b ^ 2 - (a₁ / 2) ^ 2) := by
  apply Real.sqrt_lt_sqrt
  · nlinarith
  · nlinarith

/-- Predpostavke `visina_pada` se dajo izpolniti (b = 13, a₁ = 10, a₂ = 24). -/
example := visina_pada 10 24 13 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4, tabela trojic (Korak za korakom): 3² + 4² = 5², 5² + 12² = 13², 8² + 15² = 17², 7² + 24² = 25².
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#trojice
besedilo: »| $3$ | $4$ | $5$ | | $5$ | $12$ | $13$ | | $8$ | $15$ | $17$ | | $7$ | $24$ | $25$ |« -/
theorem trojice : (3 : ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 ∧ (5 : ℝ) ^ 2 + 12 ^ 2 = 13 ^ 2 ∧ (8 : ℝ) ^ 2 + 15 ^ 2 = 17 ^ 2 ∧
    (7 : ℝ) ^ 2 + 24 ^ 2 = 25 ^ 2 := by norm_num

/-- Korak za korakom: veljajo tudi večkratniki trojic: (ka)² + (kb)² = (kc)², npr. 30, 40, 50 = 10·(3, 4, 5) in
15, 36, 39 = 3·(5, 12, 13).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#veckratniki
besedilo: »Veljajo tudi njihovi večkratniki: $30$, $40$, $50$ iz primera 1 je $10$-krat $3$, $4$, $5$, zastavica $15$, $36$, $39$ pa $3$-krat $5$, $12$, $13$.« -/
theorem veckratniki (a b c k : ℝ) (h : a ^ 2 + b ^ 2 = c ^ 2) : (k * a) ^ 2 + (k * b) ^ 2 = (k * c) ^ 2 ∧
    ((10 : ℝ) * 3 = 30 ∧ (10 : ℝ) * 4 = 40 ∧ (10 : ℝ) * 5 = 50) ∧ ((3 : ℝ) * 5 = 15 ∧ (3 : ℝ) * 12 = 36 ∧
    (3 : ℝ) * 13 = 39) := by
  refine ⟨by linear_combination k ^ 2 * h, by norm_num, by norm_num⟩

/-- Predpostavka `veckratniki` se da izpolniti (3, 4, 5). -/
example := veckratniki 3 4 5 10 (by norm_num)

/-! ## Razlaga: računi -/

/-- Razlaga 1: napačno vstavljanje da √(10² + 13²) = √269 ≈ 16,4, kar je več od kraka 13 (višina mora biti
krajša).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#skusnjava
besedilo: »Dobiš $\sqrt{10^2 + 13^2} = \sqrt{269} \approx 16{,}4\,\text{cm}$.« -/
theorem skusnjava : (10 : ℝ) ^ 2 + 13 ^ 2 = 269 ∧ |√269 - 16.4| < 0.05 ∧ 13 < √269 := by
  refine ⟨by norm_num, blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [Real.lt_sqrt (by norm_num)]; norm_num

/-- Razlaga 2 in Pogoste napake 1, 2: kateta je polovica osnovnice 10/2 = 5; v² = 13² − 5² = 169 − 25 = 144,
v = 12 cm < 13 cm.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#popravek
besedilo: »$v^2 = 13^2 - 5^2 = 169 - 25 = 144$, torej $v = 12\,\text{cm}$. Višina je res krajša od kraka.« -/
theorem popravek : (10 : ℝ) / 2 = 5 ∧ (13 : ℝ) ^ 2 - 5 ^ 2 = 169 - 25 ∧ (169 : ℝ) - 25 = 144 ∧ √144 = 12 ∧
    (12 : ℝ) < 13 := by
  refine ⟨by norm_num, by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num⟩

/-- Razlaga 4, »Premisli«: krak 13, osnovnica 24: kateta 24/2 = 12, v = √(13² − 12²) = √25 = 5 cm.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#premisli-24
besedilo: »$v = \sqrt{13^2 - 12^2} = \sqrt{25} = 5\,\text{cm}$« -/
theorem premisli_24 : (24 : ℝ) / 2 = 12 ∧ (13 : ℝ) ^ 2 - 12 ^ 2 = 25 ∧ √25 = 5 := by
  refine ⟨by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num)⟩

/-! ## Rešeni primeri -/

section Primer1
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Primer 1 (in 4), obrazec: diagonala pravokotnika s stranicama AB = a in BC = b (pravi kot pri B) je d = √(a² + b²).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer1-obrazec
besedilo: »$d = \sqrt{a^2 + b^2}$« -/
theorem primer1_obrazec (A B C : P) (a b d : ℝ) (h : ∠ A B C = π / 2) (ha : dist A B = a) (hb : dist B C = b)
    (hd : dist A C = d) : d = √(a ^ 2 + b ^ 2) := by rw [← ha, ← hb, ← hd]; exact hipotenuza A B C h

/-- Predpostavke `primer1_obrazec` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A C = 50 ∧ (50 : ℝ) = √(40 ^ 2 + 30 ^ 2) := by
  obtain ⟨A, B, C, h, h1, h2, h3, -⟩ := pravokotni 40 30 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, h3, primer1_obrazec A B C 40 30 50 h h1 h2 h3⟩

/-- Primer 1, korak 2: d² = 40² + 30² = 1600 + 900 = 2500.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer1-vsota
besedilo: »Iščemo hipotenuzo, zato kvadrata seštejemo: $d^2 = 40^2 + 30^2 = 1600 + 900 = 2500$.« -/
theorem primer1_vsota (A B C : P) (h : ∠ A B C = π / 2) (ha : dist A B = 40) (hb : dist B C = 30) :
    dist A C ^ 2 = 40 ^ 2 + 30 ^ 2 ∧ (40 : ℝ) ^ 2 + 30 ^ 2 = 1600 + 900 ∧ (1600 : ℝ) + 900 = 2500 := by
  rw [pitagora A B C h, ha, hb]; norm_num

/-- Predpostavke `primer1_vsota` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A C ^ 2 = 40 ^ 2 + 30 ^ 2 := by
  obtain ⟨A, B, C, h, h1, h2, -⟩ := pravokotni 40 30 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer1_vsota A B C h h1 h2).1⟩

/-- Pomožno: iz d² = x in d ≥ 0 sledi natanko d = √x (x ≥ 0).
pomozno – orodje za korake »korenimo« -/
theorem korenimo (d x : ℝ) (hd : 0 ≤ d) (hx : 0 ≤ x) : d ^ 2 = x ↔ d = √x := by
  rw [eq_comm (a := d), Real.sqrt_eq_iff_eq_sq hx hd, eq_comm]

/-- Primer 1, korak 3: iz d² = 2500 (d ≥ 0) sledi natanko d = √2500 = 50.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer1-koren
besedilo: »Korenimo, ker iščemo $d$, ne $d^2$: $d = \sqrt{2500} = 50\,\text{m}$.« -/
theorem primer1_koren (d : ℝ) (hd : 0 ≤ d) : (d ^ 2 = 2500 ↔ d = √2500) ∧ √(2500 : ℝ) = 50 :=
  ⟨korenimo d _ hd (by norm_num), koren _ _ (by norm_num) (by norm_num)⟩

/-- Predpostavka `primer1_koren` se da izpolniti. -/
example := primer1_koren 50 (by norm_num)

/-- Primer 1, korak 4: diagonala 50 je daljša od stranice 40 in krajša od poti ob stranicah 40 + 30 = 70.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer1-preizkus
besedilo: »Preverimo: $50$ je več kot $40$ in manj kot $40 + 30 = 70$.« -/
theorem primer1_preizkus (A B C : P) (h : ∠ A B C = π / 2) (ha : dist A B = 40) (hb : dist B C = 30) :
    dist A C = 50 ∧ (50 : ℝ) > 40 ∧ (50 : ℝ) < 40 + 30 ∧ (40 : ℝ) + 30 = 70 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [hipotenuza A B C h, ha, hb]; exact koren _ _ (by norm_num) (by norm_num)

/-- Predpostavke `primer1_preizkus` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A C = 50 := by
  obtain ⟨A, B, C, h, h1, h2, -⟩ := pravokotni 40 30 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer1_preizkus A B C h h1 h2).1⟩
end Primer1

/-- Primer 1: d² = 40² + 30² = 1600 + 900 = 2500, d = √2500 = 50 m; 40 < 50 < 40 + 30 = 70; 70 − 50 = 20 m.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer1
besedilo: »Odgovor: igralec preteče $50\,\text{m}$, kar je $20\,\text{m}$ manj kot ob robu igrišča.« -/
theorem primer1 : (40 : ℝ) ^ 2 + 30 ^ 2 = 1600 + 900 ∧ (1600 : ℝ) + 900 = 2500 ∧ √2500 = 50 ∧ (40 : ℝ) < 50 ∧
    (50 : ℝ) < 40 + 30 ∧ (40 : ℝ) + 30 - 50 = 20 := by
  refine ⟨by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num⟩

section Primer2
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Primer 2 (obrazca): enakokraki trikotnik t = ABC z osnovnico AB = a, krakoma b in vznožjem višine D ima višino
v = √(b² − (a/2)²) in ploščino (Mathlibova `volume`) S = a·v/2.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-obrazca
besedilo: »$v = \sqrt{b^2 - \left(\dfrac{a}{2}\right)^2}$, nato $S = \dfrac{a \cdot v}{2}$« -/
theorem primer2_obrazca (t : Affine.Triangle ℝ P) (D : P) (a b v : ℝ)
    (h : VisinaEnakokrakega (t.points 0) (t.points 1) (t.points 2) D) (ha : dist (t.points 0) (t.points 1) = a)
    (hb : dist (t.points 0) (t.points 2) = b) (hv : dist (t.points 2) D = v) :
    v = √(b ^ 2 - (a / 2) ^ 2) ∧ t.volume = a * v / 2 := by
  have e := (obrazec_visina _ _ _ D a b v h ha hb hv).2
  have p := pitagora _ D _ h.2.1
  have q := (obrazec_visina _ _ _ D a b v h ha hb hv).1
  have hv0 : 0 ≤ v := hv ▸ dist_nonneg
  have ha0 : 0 ≤ a := ha ▸ dist_nonneg
  have hb' : dist (t.points 1) (t.points 2) = b := by rw [← h.1, hb]
  refine ⟨e, ?_⟩
  rw [hb, q, _root_.dist_comm D, hv] at p
  rw [t.volume_eq_sqrt_mul_sub_mul_sub_mul_sub (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide), ha, hb, hb']
  refine koren _ _ (by positivity) ?_
  linear_combination (-(a ^ 2) / 4) * p

/-- Pomožno: točke a, b, 0 v ℂ z neničelno determinanto so oglišča trikotnika.
pomozno – orodje za izpolnljivost predpostavk -/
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

/-- Pomožno: zastavica z oglišči (−15, −36), (15, −36), (0, 0) in vznožjem višine (0, −36).
pomozno – orodje za izpolnljivost predpostavk -/
theorem zastavica_obstaja : ∃ (t : Affine.Triangle ℝ ℂ) (D : ℂ),
    VisinaEnakokrakega (t.points 0) (t.points 1) (t.points 2) D ∧ dist (t.points 0) (t.points 1) = 30 ∧
      dist (t.points 0) (t.points 2) = 39 ∧ dist (t.points 2) D = 36 := by
  refine ⟨⟨![⟨-15, -36⟩, ⟨15, -36⟩, 0], neodvisna _ _ (by norm_num)⟩, ⟨0, -36⟩, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · have h1 : dist (⟨-15, -36⟩ : ℂ) 0 = 39 := dist_c (by norm_num) (by norm_num)
    have h2 : dist (⟨15, -36⟩ : ℂ) 0 = 39 := dist_c (by norm_num) (by norm_num)
    exact h1.trans h2.symm
  · exact (pravi_c _ _ _).2 (by simp)
  · exact (pravi_c _ _ _).2 (by simp)
  · refine ⟨1 / 2, by norm_num, ?_⟩
    apply Complex.ext <;> simp [AffineMap.lineMap_apply]; norm_num
  · exact dist_c (z := ⟨-15, -36⟩) (w := ⟨15, -36⟩) (by norm_num) (by norm_num)
  · exact dist_c (z := ⟨-15, -36⟩) (w := 0) (by norm_num) (by norm_num)
  · exact dist_c (z := 0) (w := ⟨0, -36⟩) (by norm_num) (by norm_num)

/-- Predpostavke `primer2_obrazca` se dajo izpolniti (zastavica 30, 39, 39). -/
example : ∃ t : Affine.Triangle ℝ ℂ, dist (t.points 0) (t.points 1) = 30 ∧ t.volume = 30 * 36 / 2 := by
  obtain ⟨t, D, h, ha, hb, hv⟩ := zastavica_obstaja
  exact ⟨t, ha, (primer2_obrazca t D 30 39 36 h ha hb hv).2⟩

/-- Primer 2, korak 1: višina razpolovi osnovnico 30, zato je kateta AD = 30/2 = 15; hipotenuza trikotnika ADC (pravi kot
pri D) je krak 39, torej 39² = AD² + CD².
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-kateta
besedilo: »Višina razpolovi osnovnico, zato je ena kateta $\dfrac{a}{2} = 15\,\text{cm}$. Hipotenuza je krak $39\,\text{cm}$.« -/
theorem primer2_kateta (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 39) :
    dist A D = dist D B ∧ dist A D = 30 / 2 ∧ (30 : ℝ) / 2 = 15 ∧ ∠ A D C = π / 2 ∧
      39 ^ 2 = dist A D ^ 2 + dist C D ^ 2 :=
  ⟨visina_razpolovi A B C D h.1 h.2.1 h.2.2.1, (obrazec_visina A B C D 30 39 _ h ha hb rfl).1, by norm_num, h.2.1,
    by rw [← hb, dist_comm C D]; exact pitagora A D C h.2.1⟩

/-- Predpostavke `primer2_kateta` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 39 ∧ dist A D = 30 / 2 := by
  obtain ⟨A, B, C, D, h, ha, hb, hv⟩ := enakokraki 30 36 39 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, ha, hb, (primer2_kateta A B C D h ha hb).2.1⟩

/-- Primer 2, korak 2: v² = 39² − 15² = 1521 − 225 = 1296.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-razlika
besedilo: »Iščemo kateto, zato odštejemo: $v^2 = 39^2 - 15^2 = 1521 - 225 = 1296$.« -/
theorem primer2_razlika (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 39) :
    dist C D ^ 2 = 39 ^ 2 - 15 ^ 2 ∧ (39 : ℝ) ^ 2 - 15 ^ 2 = 1521 - 225 ∧ (1521 : ℝ) - 225 = 1296 := by
  have p := pitagora A D C h.2.1
  rw [hb, (primer2_kateta A B C D h ha hb).2.1, _root_.dist_comm D] at p
  exact ⟨by linarith, by norm_num, by norm_num⟩

/-- Predpostavke `primer2_razlika` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 39 ∧ dist C D ^ 2 = 39 ^ 2 - 15 ^ 2 := by
  obtain ⟨A, B, C, D, h, ha, hb, hv⟩ := enakokraki 30 36 39 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, ha, hb, (primer2_razlika A B C D h ha hb).1⟩

/-- Primer 2, korak 3: iz v² = 1296 (v ≥ 0) sledi natanko v = √1296 = 36.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-koren
besedilo: »Korenimo: $v = \sqrt{1296} = 36\,\text{cm}$.« -/
theorem primer2_koren (v : ℝ) (hv : 0 ≤ v) : (v ^ 2 = 1296 ↔ v = √1296) ∧ √(1296 : ℝ) = 36 :=
  ⟨korenimo v _ hv (by norm_num), koren _ _ (by norm_num) (by norm_num)⟩

/-- Predpostavka `primer2_koren` se da izpolniti. -/
example := primer2_koren 36 (by norm_num)

/-- Primer 2, korak 4: ploščina zastavice (trikotnik z osnovnico 30 in krakoma 39) je polovica produkta osnovnice in
višine: S = 30 · 36/2 = 540.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-ploscina
besedilo: »Ploščina trikotnika je polovica produkta osnovnice in višine: $S = \dfrac{30 \cdot 36}{2} = 540\,\text{cm}^2$.« -/
theorem primer2_ploscina (t : Affine.Triangle ℝ P) (D : P)
    (h : VisinaEnakokrakega (t.points 0) (t.points 1) (t.points 2) D) (ha : dist (t.points 0) (t.points 1) = 30)
    (hb : dist (t.points 0) (t.points 2) = 39) :
    t.volume = dist (t.points 0) (t.points 1) * dist (t.points 2) D / 2 ∧ t.volume = 30 * 36 / 2 ∧
      (30 : ℝ) * 36 / 2 = 540 := by
  obtain ⟨h1, h2⟩ := primer2_obrazca t D 30 39 _ h ha hb rfl
  have h3 : dist (t.points 2) D = 36 := by rw [h1]; exact koren _ _ (by norm_num) (by norm_num)
  exact ⟨by rw [ha, h2], by rw [h2, h3], by norm_num⟩

/-- Predpostavke `primer2_ploscina` se dajo izpolniti. -/
example : ∃ t : Affine.Triangle ℝ ℂ, dist (t.points 0) (t.points 1) = 30 ∧ t.volume = 30 * 36 / 2 := by
  obtain ⟨t, D, h, ha, hb, hv⟩ := zastavica_obstaja
  exact ⟨t, ha, (primer2_ploscina t D h ha hb).2.1⟩

/-- Primer 2, korak 5 (preizkus): za kateti AD = 15 in CD = 36 je 15² + 36² = 225 + 1296 = 1521 = 39², kvadrat kraka.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2-preizkus
besedilo: »Preverimo: $15^2 + 36^2 = 225 + 1296 = 1521 = 39^2$.« -/
theorem primer2_preizkus (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 39) :
    dist A D ^ 2 + dist C D ^ 2 = dist A C ^ 2 ∧ dist A D = 15 ∧ dist C D = 36 ∧ (15 : ℝ) ^ 2 + 36 ^ 2 = 225 + 1296 ∧
      (225 : ℝ) + 1296 = 1521 ∧ (1521 : ℝ) = 39 ^ 2 := by
  have p := pitagora A D C h.2.1
  have e := primer2_kateta A B C D h ha hb
  refine ⟨by rw [p, _root_.dist_comm D], e.2.1.trans e.2.2.1, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [(obrazec_visina A B C D 30 39 _ h ha hb rfl).2]; exact koren _ _ (by norm_num) (by norm_num)

/-- Predpostavke `primer2_preizkus` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 39 ∧ dist A D = 15 := by
  obtain ⟨A, B, C, D, h, ha, hb, hv⟩ := enakokraki 30 36 39 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, D, ha, hb, (primer2_preizkus A B C D h ha hb).2.1⟩
end Primer2

/-- Primer 2: kateta 30/2 = 15; v² = 39² − 15² = 1521 − 225 = 1296, v = √1296 = 36 cm; S = 30·36/2 = 540 cm²;
preizkus 15² + 36² = 225 + 1296 = 1521 = 39².
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer2
besedilo: »Odgovor: višina zastavice je $36\,\text{cm}$, za eno zastavico potrebujemo $540\,\text{cm}^2$ blaga« -/
theorem primer2 : (30 : ℝ) / 2 = 15 ∧ (39 : ℝ) ^ 2 - 15 ^ 2 = 1521 - 225 ∧ (1521 : ℝ) - 225 = 1296 ∧ √1296 = 36 ∧
    (30 : ℝ) * 36 / 2 = 540 ∧ (15 : ℝ) ^ 2 + 36 ^ 2 = 225 + 1296 ∧ (225 : ℝ) + 1296 = 1521 ∧ (1521 : ℝ) = 39 ^ 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num, by norm_num,
    by norm_num, by norm_num⟩

section Primer3
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Primer 3 (obrazca): rampa zavzame tla od A do B, pravi kot je pri B pod zgornjim robom C; a = AB = √(c² − b²), od 6 m
pasu tal od A do E (B med A in E) ostane BE = 6 − a.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3-obrazca
besedilo: »$a = \sqrt{c^2 - b^2}$, preostanek $= 6\,\text{m} - a$« -/
theorem primer3_obrazca (A B C E : P) (a b c : ℝ) (h : ∠ A B C = π / 2) (ha : dist A B = a) (hb : dist B C = b)
    (hc : dist A C = c) (hE : Wbtw ℝ A B E) (h6 : dist A E = 6) : a = √(c ^ 2 - b ^ 2) ∧ dist B E = 6 - a :=
  ⟨by rw [← ha, ← hb, ← hc]; exact kateta A B C h, by linarith [hE.dist_add_dist]⟩

/-- Pomožno: rampa z oglišči A = (0, 0), B = (2,4; 0), C = (2,4; 1) na pasu tal do E = (6, 0).
pomozno – orodje za izpolnljivost predpostavk -/
theorem rampa : ∠ (0 : ℂ) ⟨2.4, 0⟩ ⟨2.4, 1⟩ = π / 2 ∧ dist (0 : ℂ) ⟨2.4, 0⟩ = 2.4 ∧ dist (⟨2.4, 0⟩ : ℂ) ⟨2.4, 1⟩ = 1 ∧
    dist (0 : ℂ) ⟨2.4, 1⟩ = 2.6 ∧ Wbtw ℝ (0 : ℂ) ⟨2.4, 0⟩ ⟨6, 0⟩ ∧ dist (0 : ℂ) ⟨6, 0⟩ = 6 := by
  refine ⟨by rw [pravi_c]; simp, dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num),
    dist_c (by norm_num) (by norm_num), ⟨0.4, by norm_num, ?_⟩, dist_c (by norm_num) (by norm_num)⟩
  apply Complex.ext <;> simp [AffineMap.lineMap_apply]; norm_num

/-- Predpostavke `primer3_obrazca` se dajo izpolniti. -/
example := primer3_obrazca (0 : ℂ) (⟨2.4, 0⟩) (⟨2.4, 1⟩) (⟨6, 0⟩) 2.4 1 2.6 rampa.1 rampa.2.1 rampa.2.2.1 rampa.2.2.2.1
  rampa.2.2.2.2.1 rampa.2.2.2.2.2

/-- Primer 3, korak 2: a² = 2,6² − 1² = 6,76 − 1 = 5,76.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3-razlika
besedilo: »Iščemo kateto na tleh, zato odštejemo: $a^2 = 2{,}6^2 - 1^2 = 6{,}76 - 1 = 5{,}76$.« -/
theorem primer3_razlika (A B C : P) (h : ∠ A B C = π / 2) (hb : dist B C = 1) (hc : dist A C = 2.6) :
    dist A B ^ 2 = 2.6 ^ 2 - 1 ^ 2 ∧ (2.6 : ℝ) ^ 2 - 1 ^ 2 = 6.76 - 1 ∧ (6.76 : ℝ) - 1 = 5.76 := by
  have p := pitagora A B C h
  rw [hb, hc] at p
  exact ⟨by rw [p]; ring, by norm_num, by norm_num⟩

/-- Predpostavke `primer3_razlika` se dajo izpolniti. -/
example := primer3_razlika (0 : ℂ) (⟨2.4, 0⟩) (⟨2.4, 1⟩) rampa.1 rampa.2.2.1 rampa.2.2.2.1

/-- Primer 3, korak 3: iz a² = 5,76 (a ≥ 0) sledi natanko a = √5,76 = 2,4, ker je 24² = 576.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3-koren
besedilo: »Korenimo: $a = \sqrt{5{,}76} = 2{,}4\,\text{m}$ (ker $24^2 = 576$).« -/
theorem primer3_koren (a : ℝ) (ha : 0 ≤ a) : (a ^ 2 = 5.76 ↔ a = √5.76) ∧ √(5.76 : ℝ) = 2.4 ∧ (24 : ℝ) ^ 2 = 576 :=
  ⟨korenimo a _ ha (by norm_num), koren _ _ (by norm_num) (by norm_num), by norm_num⟩

/-- Predpostavka `primer3_koren` se da izpolniti. -/
example := primer3_koren 2.4 (by norm_num)

/-- Primer 3, korak 4: od pasu AE = 6 ostane za zalet BE = 6 − 2,4 = 3,6.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3-zalet
besedilo: »Drugi korak naloge: $6 - 2{,}4 = 3{,}6\,\text{m}$ ostane za zalet.« -/
theorem primer3_zalet (A B C E : P) (h : ∠ A B C = π / 2) (hb : dist B C = 1) (hc : dist A C = 2.6)
    (hE : Wbtw ℝ A B E) (h6 : dist A E = 6) : dist B E = 6 - 2.4 ∧ (6 : ℝ) - 2.4 = 3.6 := by
  obtain ⟨h1, h2⟩ := primer3_obrazca A B C E _ 1 2.6 h rfl hb hc hE h6
  rw [h2, h1, koren (2.6 ^ 2 - 1 ^ 2) 2.4 (by norm_num) (by norm_num)]; norm_num

/-- Predpostavke `primer3_zalet` se dajo izpolniti. -/
example := primer3_zalet (0 : ℂ) (⟨2.4, 0⟩) (⟨2.4, 1⟩) (⟨6, 0⟩) rampa.1 rampa.2.2.1 rampa.2.2.2.1 rampa.2.2.2.2.1
  rampa.2.2.2.2.2

/-- Primer 3, korak 5: kateta 2,4 je krajša od hipotenuze 2,6; to velja za kateto vsakega pravokotnega trikotnika.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3-preizkus
besedilo: »Preverimo: $2{,}4 < 2{,}6$, kateta je krajša od hipotenuze.« -/
theorem primer3_preizkus (A B C : P) (h : ∠ A B C = π / 2) (hb : dist B C = 1) (hc : dist A C = 2.6) :
    dist A B = 2.4 ∧ (2.4 : ℝ) < 2.6 ∧ dist A B < dist A C := by
  have e : dist A B = 2.4 := by rw [kateta A B C h, hb, hc]; exact koren _ _ (by norm_num) (by norm_num)
  exact ⟨e, by norm_num, by rw [e, hc]; norm_num⟩

/-- Predpostavke `primer3_preizkus` se dajo izpolniti. -/
example := primer3_preizkus (0 : ℂ) (⟨2.4, 0⟩) (⟨2.4, 1⟩) rampa.1 rampa.2.2.1 rampa.2.2.2.1
end Primer3

/-- Primer 3: a² = 2,6² − 1² = 6,76 − 1 = 5,76, a = √5,76 = 2,4 m (24² = 576); 6 − 2,4 = 3,6 m; 2,4 < 2,6.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer3
besedilo: »Odgovor: rampa zavzame $2{,}4\,\text{m}$ tal, za zalet ostane $3{,}6\,\text{m}$.« -/
theorem primer3 : (2.6 : ℝ) ^ 2 - 1 ^ 2 = 6.76 - 1 ∧ (6.76 : ℝ) - 1 = 5.76 ∧ √5.76 = 2.4 ∧ (24 : ℝ) ^ 2 = 576 ∧
    (6 : ℝ) - 2.4 = 3.6 ∧ (2.4 : ℝ) < 2.6 := by
  refine ⟨by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num⟩

/-- Primer 4, korak 2: kvadrata stranic igrišča sta 105² = 11025 in 68² = 4624, njuna vsota je kvadrat diagonale.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer4-kvadrata
besedilo: »Kvadrata: $105^2 = 11025$ in $68^2 = 4624$.« -/
theorem primer4_kvadrata (A B C : ℂ) (h : ∠ A B C = π / 2) (ha : dist A B = 105) (hb : dist B C = 68) :
    dist A B ^ 2 = 105 ^ 2 ∧ (105 : ℝ) ^ 2 = 11025 ∧ dist B C ^ 2 = 68 ^ 2 ∧ (68 : ℝ) ^ 2 = 4624 ∧
      dist A C ^ 2 = 11025 + 4624 := by
  rw [pitagora A B C h, ha, hb]; norm_num

/-- Predpostavke `primer4_kvadrata` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C = π / 2 ∧ dist A C ^ 2 = 11025 + 4624 := by
  obtain ⟨A, B, C, h, h1, h2, -⟩ := pravokotni 105 68 (√(105 ^ 2 + 68 ^ 2)) (by norm_num) (by norm_num) (by positivity)
    (by rw [Real.sq_sqrt (by positivity)])
  exact ⟨A, B, C, h, (primer4_kvadrata A B C h h1 h2).2.2.2.2⟩

/-- Primer 4: 105² = 11025, 68² = 4624, d² = 11025 + 4624 = 15649, d = √15649 ≈ 125,1 m; ker 125² = 15625 < 15649,
je d malo nad 125.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#primer4
besedilo: »$d^2 = 11025 + 4624 = 15649$, $d = \sqrt{15649} \approx 125{,}1\,\text{m}$. Ker $125^2 = 15625$, je rezultat malo nad $125$« -/
theorem primer4 : (105 : ℝ) ^ 2 = 11025 ∧ (68 : ℝ) ^ 2 = 4624 ∧ (11025 : ℝ) + 4624 = 15649 ∧
    |√15649 - 125.1| < 0.05 ∧ (125 : ℝ) ^ 2 = 15625 ∧ 125 < √15649 := by
  refine ⟨by norm_num, by norm_num, by norm_num, blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    by norm_num, ?_⟩
  rw [Real.lt_sqrt (by norm_num)]; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (pozabljen koren): d² = 2500 še ni diagonala; za d ≥ 0 je d² = 2500 natanko pri d = 50, in 2500 ≠ 50.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#napaka-koren
besedilo: »$d^2 = 2500$ še ni diagonala. Na koncu koreni in zapiši enoto: $d = 50\,\text{m}$.« -/
theorem napaka_koren (d : ℝ) (hd : 0 ≤ d) : (d ^ 2 = 2500 ↔ d = 50) ∧ (d ^ 2 = 2500 → d ≠ 2500) := by
  have e : d ^ 2 = 2500 ↔ d = 50 := by rw [korenimo d _ hd (by norm_num), koren 2500 50 (by norm_num) (by norm_num)]
  exact ⟨e, fun h => by rw [e.1 h]; norm_num⟩

/-- Predpostavki `napaka_koren` se dasta izpolniti (d = 50). -/
example := (napaka_koren 50 (by norm_num)).2 (by norm_num)

/-- Pogoste napake 4: √(2,6² − 1²) = 2,4 ni 2,6 − 1 = 1,6; Pogoste napake 5: d² = 2500 še ni diagonala (2500 ≠ 50).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#napaka-dolzine
besedilo: »$\sqrt{2{,}6^2 - 1^2}$ ni $2{,}6 - 1 = 1{,}6$.« -/
theorem napaka_dolzine : √((2.6 : ℝ) ^ 2 - 1 ^ 2) = 2.4 ∧ (2.6 : ℝ) - 1 = 1.6 ∧ √((2.6 : ℝ) ^ 2 - 1 ^ 2) ≠ 2.6 - 1 ∧
    (2500 : ℝ) ≠ 50 := by
  have h : √((2.6 : ℝ) ^ 2 - 1 ^ 2) = 2.4 := koren _ _ (by norm_num) (by norm_num)
  refine ⟨h, by norm_num, by rw [h]; norm_num, by norm_num⟩

/-- Pogoste napake 3: če iščeš kateto (krak oz. hipotenuza c, druga kateta k > 0) in kvadrata sešteješ, je
rezultat daljši od c; pravilno odštevanje da največ c.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#napaka-sestel
besedilo: »Če je višina daljša od kraka, si seštel namesto odštel.« -/
theorem napaka_sestel (c k : ℝ) (hc : 0 ≤ c) (hk : 0 < k) : c < √(c ^ 2 + k ^ 2) ∧ √(c ^ 2 - k ^ 2) ≤ c := by
  constructor
  · rw [Real.lt_sqrt hc]; nlinarith
  · rw [Real.sqrt_le_iff]; exact ⟨hc, by nlinarith⟩

/-- Predpostavke `napaka_sestel` se dajo izpolniti (krak 10, polovica osnovnice 8). -/
example := napaka_sestel 10 8 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: diagonala pravokotnika s stranicama a, b je d = √(a² + b²), diagonala kvadrata s stranico a ≥ 0 pa a√2.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#povzetek-diagonali
besedilo: »Diagonala pravokotnika: $d = \sqrt{a^2 + b^2}$; diagonala kvadrata: $d = a\sqrt{2}$.« -/
theorem povzetek_diagonali (a b : ℝ) (ha : 0 ≤ a) :
    dist (0 : ℂ) ⟨a, b⟩ = √(a ^ 2 + b ^ 2) ∧ dist (0 : ℂ) ⟨a, a⟩ = a * √2 := by
  refine ⟨(obrazec_diagonala a b).2.2, ?_⟩
  rw [(obrazec_diagonala a a).2.2, (diagonala_kvadrata a ha).1, (diagonala_kvadrata a ha).2]

/-- Predpostavka `povzetek_diagonali` se da izpolniti. -/
example := povzetek_diagonali 40 30 (by norm_num)

/-! ## Drugače -/

/-- Kot zgodba (tram): 30 − 6 = 24; 30² − 24² = 900 − 576 = 324; √324 = 18.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#tram
besedilo: »$30^2 - 24^2 = 900 - 576 = 324$. Korenjenje da $\sqrt{324} = 18$ enot.« -/
theorem tram : (30 : ℝ) - 6 = 24 ∧ (30 : ℝ) ^ 2 - 24 ^ 2 = 900 - 576 ∧ (900 : ℝ) - 576 = 324 ∧ √324 = 18 := by
  refine ⟨by norm_num, by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num)⟩

section Biljard
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Korak za korakom, korak 2: v enakostraničnem trikotniku s stranico 30 je trikotnik ADC pravokoten s hipotenuzo 30,
kateto AD = 30/2 = 15 in drugo kateto CD (višino): 30² = AD² + CD².
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard-kateta
besedilo: »Pravokotni trikotnik: hipotenuza $30$, kateta $\dfrac{30}{2} = 15$, druga kateta je višina $v$.« -/
theorem biljard_kateta (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 30) :
    ∠ A D C = π / 2 ∧ 30 ^ 2 = dist A D ^ 2 + dist C D ^ 2 ∧ dist A D = 30 / 2 ∧ (30 : ℝ) / 2 = 15 :=
  ⟨h.2.1, by rw [← hb, dist_comm C D]; exact pitagora A D C h.2.1, (obrazec_visina A B C D 30 30 _ h ha hb rfl).1, by norm_num⟩

/-- Pomožno: enakostranični trikotnik s stranico 30 in višino √675 obstaja.
pomozno – orodje za izpolnljivost predpostavk -/
theorem biljard_obstaja : ∃ A B C D : ℂ, VisinaEnakokrakega A B C D ∧ dist A B = 30 ∧ dist A C = 30 ∧ dist C D = √675 :=
  enakokraki 30 (√675) 30 (by norm_num) (by positivity) (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Predpostavke `biljard_kateta` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 30 ∧ dist A D = 30 / 2 := by
  obtain ⟨A, B, C, D, h, ha, hb, -⟩ := biljard_obstaja
  exact ⟨A, B, C, D, ha, hb, (biljard_kateta A B C D h ha hb).2.2.1⟩

/-- Korak za korakom, korak 3: v² = 30² − 15².
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard-razlika
besedilo: »Iščemo kateto, zato odštejemo: $v^2 = 30^2 - 15^2$.« -/
theorem biljard_razlika (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 30) :
    dist C D ^ 2 = 30 ^ 2 - 15 ^ 2 := by
  have p := pitagora A D C h.2.1
  rw [hb, (biljard_kateta A B C D h ha hb).2.2.1, _root_.dist_comm D] at p
  linarith

/-- Predpostavke `biljard_razlika` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 30 ∧ dist C D ^ 2 = 30 ^ 2 - 15 ^ 2 := by
  obtain ⟨A, B, C, D, h, ha, hb, -⟩ := biljard_obstaja
  exact ⟨A, B, C, D, ha, hb, biljard_razlika A B C D h ha hb⟩

/-- Korak za korakom, korak 4: kvadrata hipotenuze AC in katete AD sta 30² = 900 in 15² = 225.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard-kvadrata
besedilo: »Kvadrata posebej: $30^2 = 900$, $15^2 = 225$.« -/
theorem biljard_kvadrata (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 30) :
    dist A C ^ 2 = 900 ∧ dist A D ^ 2 = 225 ∧ (30 : ℝ) ^ 2 = 900 ∧ (15 : ℝ) ^ 2 = 225 := by
  rw [(biljard_kateta A B C D h ha hb).2.2.1, hb]; norm_num

/-- Predpostavke `biljard_kvadrata` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 30 ∧ dist A D ^ 2 = 225 := by
  obtain ⟨A, B, C, D, h, ha, hb, -⟩ := biljard_obstaja
  exact ⟨A, B, C, D, ha, hb, (biljard_kvadrata A B C D h ha hb).2.1⟩

/-- Korak za korakom, korak 5: v² = 900 − 225 = 675.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard-odstejemo
besedilo: »Odštejemo: $900 - 225 = 675$.« -/
theorem biljard_odstejemo (A B C D : P) (h : VisinaEnakokrakega A B C D) (ha : dist A B = 30) (hb : dist A C = 30) :
    dist C D ^ 2 = 900 - 225 ∧ (900 : ℝ) - 225 = 675 := by
  rw [biljard_razlika A B C D h ha hb]; norm_num

/-- Predpostavke `biljard_odstejemo` se dajo izpolniti. -/
example : ∃ A B C D : ℂ, dist A B = 30 ∧ dist A C = 30 ∧ dist C D ^ 2 = 900 - 225 := by
  obtain ⟨A, B, C, D, h, ha, hb, -⟩ := biljard_obstaja
  exact ⟨A, B, C, D, ha, hb, (biljard_odstejemo A B C D h ha hb).1⟩
end Biljard

/-- Bolj natančno: naj bo AC = BC in naj višina iz C seka nosilko osnovnice v točki D = A + t·(B − A), CD ⟂ AB (A ≠ B). Trikotnika
ADC in BDC imata skupno stranico CD, enaka kraka (podatek) in pravi kot pri D; zato je AD = DB in D razpolovišče (t = 1/2).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#trikotnika-adc-bdc
besedilo: »Trikotnika $ADC$ in $BDC$ imata skupno stranico $CD$, enaka kraka $AC = BC$ in pravi kot pri $D$.« -/
theorem trikotnika_adc_bdc {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C D : V) (t : ℝ) (hAB : A ≠ B)
    (hD : D = A + t • (B - A)) (hv : inner ℝ (C - D) (B - A) = 0) (hk : dist A C = dist B C) :
    ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 ∧ dist A D = dist D B ∧ t = 1 / 2 := by
  have h1 : ∠ A D C = π / 2 := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub, vsub_eq_sub,
      show A - D = (-t) • (B - A) by rw [hD]; module, inner_smul_left, real_inner_comm, hv, mul_zero]
  have h2 : ∠ B D C = π / 2 := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub, vsub_eq_sub,
      show B - D = (1 - t) • (B - A) by rw [hD]; module, inner_smul_left, real_inner_comm, hv, mul_zero]
  have e := visina_razpolovi A B C D hk h1 h2
  refine ⟨h1, h2, e, ?_⟩
  rw [dist_eq_norm, dist_eq_norm, show A - D = (-t) • (B - A) by rw [hD]; module,
    show D - B = (t - 1) • (B - A) by rw [hD]; module, norm_smul, norm_smul] at e
  have n : ‖B - A‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hAB.symm)
  have k := mul_right_cancel₀ n e
  rw [Real.norm_eq_abs, Real.norm_eq_abs] at k
  rcases abs_eq_abs.1 k with k | k <;> linarith

/-- Predpostavke `trikotnika_adc_bdc` se dajo izpolniti (A = −1, B = 1, C = i, D = 0). -/
example := trikotnika_adc_bdc (-1 : ℂ) 1 Complex.I 0 (1 / 2) (by norm_num) (by simp; norm_num) (by simp [Complex.inner])
  (dist_c (z := -1) (w := Complex.I) (d := √2) (by positivity) (by simp; norm_num) |>.trans
    (dist_c (z := 1) (w := Complex.I) (d := √2) (by positivity) (by simp; norm_num)).symm)

/-- Korak za korakom (biljard): 30/2 = 15; v² = 30² − 15² = 900 − 225 = 675; 25² = 625 < 675 < 676 = 26², zato
je v tik pod 26; v ≈ 25,98 ≈ 26,0 cm; v < 30.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard
besedilo: »Ocena: $25^2 = 625$ in $26^2 = 676$, zato je $v$ tik pod $26$. Natančneje $v \approx 25{,}98\,\text{cm}$, zaokroženo $26{,}0\,\text{cm}$.« -/
theorem biljard : (30 : ℝ) / 2 = 15 ∧ (30 : ℝ) ^ 2 = 900 ∧ (15 : ℝ) ^ 2 = 225 ∧ (900 : ℝ) - 225 = 675 ∧
    (25 : ℝ) ^ 2 = 625 ∧ (26 : ℝ) ^ 2 = 676 ∧ (25 < √675 ∧ √675 < 26) ∧ |√675 - 25.98| < 0.005 ∧
    |√675 - 26.0| < 0.05 ∧ √675 < 30 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ⟨?_, ?_⟩,
    blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Bolj natančno: pri a = 30 je v = 30√3/2 = 15√3 = √675 ≈ 25,98 cm.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#biljard-tocno
besedilo: »Pri $a = 30\,\text{cm}$ je $v = 15\sqrt{3} \approx 25{,}98\,\text{cm}$« -/
theorem biljard_tocno : (30 : ℝ) * √3 / 2 = 15 * √3 ∧ 15 * √3 = √675 ∧ |15 * √3 - 25.98| < 0.005 := by
  have h : 15 * √3 = √675 := by
    rw [show (675 : ℝ) = 15 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  refine ⟨by ring, h, ?_⟩
  rw [h]; exact blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 2: d = √(28² + 15²) = √(784 + 225) = √1009 ≈ 31,8 m; napačni: vsota 28 + 15 = 43, d² = 1009,
odštevanje √(784 − 225) = √559 ≈ 23,6; diagonala je daljša od 28.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#kviz2
besedilo: »$d = \sqrt{28^2 + 15^2} = \sqrt{784 + 225} = \sqrt{1009} \approx 31{,}8\,\text{m}$.« -/
theorem kviz2 : (28 : ℝ) ^ 2 + 15 ^ 2 = 784 + 225 ∧ (784 : ℝ) + 225 = 1009 ∧ |√1009 - 31.8| < 0.05 ∧
    (28 : ℝ) + 15 = 43 ∧ |√((784 : ℝ) - 225) - 23.6| < 0.05 ∧ 28 < √1009 := by
  refine ⟨by norm_num, by norm_num, blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num,
    blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [Real.lt_sqrt (by norm_num)]; norm_num

/-- Preveri se 4: osnovnica 16, krak 10: kateta 16/2 = 8; pravilno v² = 100 − 64 = 36, v = 6 cm; Lukov korak (3)
10² + 8² = 164 je napačen, √164 ≈ 12,8 > 10 (daljše od kraka).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#kviz4
besedilo: »Iščemo kateto, zato bi moral odšteti: $v^2 = 100 - 64 = 36$, $v = 6\,\text{cm}$.« -/
theorem kviz4 : (16 : ℝ) / 2 = 8 ∧ (10 : ℝ) ^ 2 - 8 ^ 2 = 100 - 64 ∧ (100 : ℝ) - 64 = 36 ∧ √36 = 6 ∧
    (10 : ℝ) ^ 2 + 8 ^ 2 = 164 ∧ |√164 - 12.8| < 0.05 ∧ 10 < √164 := by
  refine ⟨by norm_num, by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num,
    blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [Real.lt_sqrt (by norm_num)]; norm_num

/-- Preveri se 5: √(3,4² − 1,6²) = √(11,56 − 2,56) = √9 = 3 m; napačni: 3,4 − 1,6 = 1,8, √(11,56 + 2,56) ≈ 3,8,
kar je daljše od drsne ploskve 3,4; 9 = 3² je kvadrat razdalje.
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#kviz5
besedilo: »$\sqrt{3{,}4^2 - 1{,}6^2} = \sqrt{11{,}56 - 2{,}56} = \sqrt{9} = 3\,\text{m}$« -/
theorem kviz5 : (3.4 : ℝ) ^ 2 - 1.6 ^ 2 = 11.56 - 2.56 ∧ (11.56 : ℝ) - 2.56 = 9 ∧ √9 = 3 ∧ (3.4 : ℝ) - 1.6 = 1.8 ∧
    |√((11.56 : ℝ) + 2.56) - 3.8| < 0.05 ∧ 3.4 < √((11.56 : ℝ) + 2.56) ∧ (9 : ℝ) = 3 ^ 2 := by
  refine ⟨by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num,
    blizu_koren _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, by norm_num⟩
  rw [Real.lt_sqrt (by norm_num)]; norm_num

/-- Preveri se 5: pri toboganu s hipotenuzo 3,4 in kateto 1,6 je 9 kvadrat iskane razdalje, razdalja pa √9 = 3 (ne 9).
trditev: MAT-OS-8/uporaba-pitagorovega-izreka#kviz5-kvadrat
besedilo: »To je kvadrat iskane razdalje. Koreni še: $\sqrt{9} = 3$.« -/
theorem kviz5_kvadrat (A B C : ℂ) (h : ∠ A B C = π / 2) (hb : dist B C = 1.6) (hc : dist A C = 3.4) :
    dist A B ^ 2 = 9 ∧ dist A B = √9 ∧ √(9 : ℝ) = 3 ∧ dist A B ≠ 9 := by
  have k : √(9 : ℝ) = 3 := koren _ _ (by norm_num) (by norm_num)
  have e : dist A B = √9 := by rw [kateta A B C h, hb, hc]; congr 1; norm_num
  exact ⟨by rw [e, k]; norm_num, e, k, by rw [e, k]; norm_num⟩

/-- Predpostavke `kviz5_kvadrat` se dajo izpolniti. -/
example : ∃ A B C : ℂ, dist A C = 3.4 ∧ dist A B = √9 := by
  obtain ⟨A, B, C, h, -, h2, h3, -⟩ := pravokotni 3 1.6 3.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h3, (kviz5_kvadrat A B C h h2 h3).2.1⟩

end Evklid.Lekcije.MAT_OS_8.UporabaPitagorovegaIzreka
