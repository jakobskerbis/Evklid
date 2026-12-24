/-
vir: content/lessons/MAT-SS-1/trikotnik.md
sha256: 887c2f13bce3befc6a783028e404715c14d27eb1e89b12cc823c5d1da4de1e16
Model: točke so v evklidskem prostoru `P` (ali v vektorskem prostoru `V`), konkretni trikotniki v ravnini ℂ (z = x + yi). Koti `∠` so neorientirani in v radianih
(θ° = θ·π/180); enote cm, km so izpuščene. Skladnost je Mathlibova `≅` (enake razdalje istoležnih oglišč), »trikotnik« je `¬ Collinear ℝ {A, B, C}` ali `t : Affine.Triangle`
z oglišči A, B, C = t.points 0, 1, 2; zanj so S = `volume`, r = `inradius`, I = `incenter`, R = `circumradius`, O = `circumcenter`, v_c = `height 2`. Simetrala stranice je
`perpBisector`, višina iz A je množica X z ⟪X − A, B − C⟫ = 0, težišče (A + B + C)/3. Zunanji kot pri C je ∠ACD za D na podaljšku BC čez C. n-kotnik je zaporedje oglišč v ℂ,
konveksen, ko so vse trojice oglišč v vrstnem redu pozitivno orientirane; diagonale so pari različnih nesosednjih oglišč. »≈ a« na k decimalk je |vrednost − a| < ½·10⁻ᵏ.
Ni v Leanu: zgodbe (stojala, okno, vasi, vodnjak), risbe in simulaciji; oznake, definicije in poimenovanja (obseg, polobseg, n-kotnik, diagonala); besedila nalog, točkovanje,
Postopek, Pazi na; lega O in V znotraj oziroma zunaj splošnega ostrokotnega in topokotnega trikotnika in kviz 4 (zahtevno, še ni dokazano; dokazano za pravokotni trikotnik in za
Nalogo 2); splošni obstoj višinske točke (dokazano je, da točka na dveh višinah leži na tretji); da trije manjši trikotniki z vrhom I ploščinsko sestavijo trikotnik, kot razrez
(dokazana sta S = ar/2 + br/2 + cr/2 in razdalja I do stranic); krožnica, ki pri SsK dvakrat seka krak, splošno (dokazan je konkreten par neskladnih trikotnikov, `ssk_krajsa`);
»višina in težiščnica sovpadata le v enakokrakem« (dokazano za Nalogo 2); Naloga 2 b) korak 5 s skladnostjo ADC in BDC (topost γ je dokazana s skalarnim produktom, `naloga2_top`);
ponovitve v Povzetku in formuli Primera 4, ki so za svoj citat prekratke (|a − b| < c < a + b je dokazano v `meje_iff`, `meje_tretje`). Lean: √ negativnega je 0, x/0 = 0.
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8
public import Evklid.Generatorji.Obrazci12

public section

namespace Evklid.Lekcije.MAT_SS_1.Trikotnik

open Real EuclideanGeometry
open scoped Congruent

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Pomožno: razdalja v ℂ iz koordinat.
pomozno – orodje (razdalja v ℂ iz koordinat) -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

/-- Pomožno: kvadrat razdalje v ℂ iz koordinat.
pomozno – orodje (kvadrat razdalje v ℂ) -/
theorem dist_c_sq (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]

/-- Pomožno: trikotnik 0, 1, i v ℂ ni izrojen (kot pri 0 je pravi).
pomozno – orodje za primere izpolnljivosti (trikotnik 0, 1, i ni izrojen) -/
theorem nekolinearni : ¬ Collinear ℝ ({(0 : ℂ), 1, Complex.I} : Set ℂ) := by
  have hang : ∠ (1 : ℂ) 0 Complex.I = π / 2 := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; simp [Complex.inner]
  intro hc
  have hc' : Collinear ℝ ({(1 : ℂ), 0, Complex.I} : Set ℂ) := by rwa [Set.insert_comm]
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hc' with h | h | h | h
  · exact one_ne_zero h
  · exact Complex.I_ne_zero h
  · rw [hang] at h; linarith [pi_pos]
  · rw [hang] at h; linarith [pi_pos]

/-- Pomožno: nekolinearnost ni odvisna od vrstnega reda točk.
pomozno – orodje (nekolinearnost ni odvisna od vrstnega reda) -/
theorem nk {A B C X Y Z : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P))
    (e : ({X, Y, Z} : Set P) = {A, B, C}) : ¬ Collinear ℝ ({X, Y, Z} : Set P) := e ▸ h

/-- Pomožno: točke a, b, 0 v ℂ niso na isti premici, če je determinanta različna od 0.
pomozno – orodje za konkretne trikotnike v ℂ -/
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

/-- Pomožno: pravi kot pri C ⇒ O je razpolovišče hipotenuze AB in R = c/2.
pomozno – orodje (očrtana krožnica pravokotnega trikotnika) -/
theorem pravokotni_O (t : Affine.Triangle ℝ V) (h : ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2) :
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧ t.circumradius = dist (t.points 0) (t.points 1) / 2 ∧
    dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 := by
  have hm : midpoint ℝ (t.points 0) (t.points 1) ∈ affineSpan ℝ (Set.range t.points) := by
    apply affineSpan_pair_le_of_mem_of_mem (mem_affineSpan ℝ (Set.mem_range_self 0))
      (mem_affineSpan ℝ (Set.mem_range_self 1))
    exact AffineMap.lineMap_mem_affineSpan_pair _ _ _
  have hC : dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 := by
    rw [EuclideanGeometry.Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, EuclideanGeometry.mem_sphere] at h; exact h
  have hd : ∀ i, dist (t.points i) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 := by
    intro i
    fin_cases i
    · simp [dist_left_midpoint]; ring
    · simp [dist_right_midpoint]; ring
    · exact hC
  exact ⟨(t.eq_circumcenter_of_dist_eq hm hd).symm, (t.eq_circumradius_of_dist_eq hm hd).symm, hC⟩

/-- Pomožno: točka t(cos θ + i sin θ), t > 0, 0 ≤ θ ≤ π, oklepa s pozitivno realno osjo kot θ.
pomozno – orodje (kot z realno osjo v ℂ) -/
theorem kot_zarek {t θ : ℝ} (ht : 0 < t) (h0 : 0 ≤ θ) (hπ : θ ≤ π) : InnerProductGeometry.angle (1 : ℂ) ⟨t * cos θ, t * sin θ⟩ = θ := by
  unfold InnerProductGeometry.angle
  have hn : ‖(⟨t * cos θ, t * sin θ⟩ : ℂ)‖ = t := by
    rw [Complex.norm_eq_sqrt_sq_add_sq, show (t * cos θ) ^ 2 + (t * sin θ) ^ 2 = t ^ 2 by linear_combination t ^ 2 * sin_sq_add_cos_sq θ]
    exact Real.sqrt_sq ht.le
  have hi : inner ℝ (1 : ℂ) ⟨t * cos θ, t * sin θ⟩ = t * cos θ := by simp [Complex.inner]
  rw [hn, hi, norm_one, one_mul, mul_div_cancel_left₀ _ ht.ne', Real.arccos_cos h0 hπ]

/-- Oglišče C trikotnika z A = 0, B = 1 v ℂ, ki ima pri A kot α in pri B kot β (sinusni izrek). -/
noncomputable def oglC (α β : ℝ) : ℂ := ⟨sin β / sin (α + β) * cos α, sin β / sin (α + β) * sin α⟩

/-- Pomožno: trikotnik 0, 1, `oglC α β` ima res kota α in β in ni izrojen.
pomozno – orodje (trikotnik z danima kotoma obstaja) -/
theorem oglC_kota {α β : ℝ} (ha : 0 < α) (hb : 0 < β) (hab : α + β < π) : ∠ (oglC α β) 0 1 = α ∧ ∠ (0 : ℂ) 1 (oglC α β) = β ∧ 0 < (oglC α β).im := by
  have sa : 0 < sin α := sin_pos_of_pos_of_lt_pi ha (by linarith)
  have sb : 0 < sin β := sin_pos_of_pos_of_lt_pi hb (by linarith)
  have sab : 0 < sin (α + β) := sin_pos_of_pos_of_lt_pi (by linarith) hab
  refine ⟨?_, ?_, by unfold oglC; positivity⟩
  · rw [angle_comm]; simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero, oglC]; exact kot_zarek (by positivity) ha.le (by linarith)
  · have e : oglC α β - 1 = ⟨sin α / sin (α + β) * cos (π - β), sin α / sin (α + β) * sin (π - β)⟩ := by
      apply Complex.ext
      · simp only [oglC, Complex.sub_re, Complex.one_re, cos_pi_sub]; field_simp; rw [sin_add]; ring
      · simp only [oglC, Complex.sub_im, Complex.one_im, sin_pi_sub]; ring
    simp only [EuclideanGeometry.angle, vsub_eq_sub, zero_sub, e]; rw [InnerProductGeometry.angle_neg_left, kot_zarek (by positivity) (by linarith) (by linarith)]
    ring

/-- Pomožno: C je strogo med B in svojo zrcalno sliko D = C + (C − B).
pomozno – orodje (točka D na podaljšku stranice BC čez C) -/
theorem podaljsek {B C : V} (h : B ≠ C) : Sbtw ℝ B C (C + (C - B)) := by
  refine ⟨⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩, h.symm, ?_⟩
  · rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]; module
  · intro e
    exact h (sub_eq_zero.mp (by simpa using e)).symm

/-- Pomožno: v ℂ trikotnik z A, B na realni osi in C nad njo ni izrojen.
pomozno – orodje (nekolinearnost v ℂ) -/
theorem nekolinearni_c {A B C : ℂ} (hA : A.im = 0) (hB : B.im = 0) (hAB : A ≠ B) (hC : C.im ≠ 0) : ¬ Collinear ℝ ({A, B, C} : Set ℂ) := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp)]
  rintro ⟨v, hv⟩; obtain ⟨r₁, h₁⟩ := hv B (by simp)
  obtain ⟨r₂, h₂⟩ := hv C (by simp)
  have i₁ := congrArg Complex.im h₁; have i₂ := congrArg Complex.im h₂
  simp only [vadd_eq_add, Complex.add_im, Complex.real_smul, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, hA, hB] at i₁ i₂
  have hr : r₁ ≠ 0 := by
    rintro rfl; apply hAB; rw [h₁]; simp
  rw [(mul_eq_zero.mp i₁.symm).resolve_left hr, mul_zero] at i₂; exact hC i₂

/-! ## Zakaj se tega učimo -/
/-- Uvod: iz |TA| = 3 in |TB| = 5 sledi |AB| ≤ |TA| + |TB| = 8, zato |AB| = 9 ni mogoče.
trditev: MAT-SS-1/trikotnik#uvod-meritve
besedilo: »Ravna pot od A do B ne more biti daljša od poti prek tebe, ki meri $3 + 5 = 8\,\text{km}$, zato ena od meritev ne drži.« -/
theorem uvod_meritve {A B T : P} (hA : dist T A = 3) (hB : dist T B = 5) : dist A B ≤ dist T A + dist T B ∧ dist T A + dist T B = 3 + 5 ∧ (3 + 5 : ℝ) = 8 ∧ dist A B ≠ 9 := by
  have h := dist_triangle_left A B T
  refine ⟨h, by rw [hA, hB], by norm_num, fun e => ?_⟩
  rw [hA, hB, e] at h; norm_num at h
example := uvod_meritve (T := (0 : ℂ)) (A := 3) (B := 5 * Complex.I) (by simp) (by simp)

/-! ## 2. Koti v trikotniku -/
/-- Razlaga 2, Povzetek, Ustno vprašanje 1: vsota notranjih kotov trikotnika je π (180°).
trditev: MAT-SS-1/trikotnik#vsota-kotov
besedilo: »Vsota notranjih kotov je vedno $180^\circ$« -/
theorem vsota_kotov {A B C : P} (h : B ≠ A) : ∠ C A B + ∠ A B C + ∠ B C A = π := by
  have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h; linarith

/-- Razlaga 2, Povzetek, Ponovitev, v stopinjah: v vsakem (nekolinearnem) trikotniku je vsota velikosti notranjih kotov α = ∠CAB, β = ∠ABC, γ = ∠BCA enaka 180 stopinj.
trditev: MAT-SS-1/trikotnik#vsota-stopinje
besedilo: »\alpha + \beta + \gamma = 180^\circ« -/
theorem vsota_stopinje {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) : ∠ C A B * (180 / π) + ∠ A B C * (180 / π) + ∠ B C A * (180 / π) = 180 := by
  have hBA : B ≠ A := by rintro rfl; simp [collinear_pair] at h
  rw [← add_mul, ← add_mul, vsota_kotov hBA]; field_simp
example := vsota_stopinje nekolinearni

/-- Razlaga 2 in Ustno vprašanje 1 (zunanji kot): če je D na podaljšku stranice BC čez C (C strogo med B in D), je zunanji kot ∠ACD = π − γ in enak vsoti nenaležnih notranjih kotov
α + β.
trditev: MAT-SS-1/trikotnik#zunanji-kot
besedilo: »**Zunanji kot** pri oglišču je sokot notranjega kota, na primer $\gamma' = 180^\circ - \gamma$. Velja: **zunanji kot je enak vsoti obeh nenaležnih notranjih kotov** (kotov pri drugih dveh ogliščih), torej $\gamma' = \alpha + \beta$.« -/
theorem zunanji_kot {A B C D : P} (h : Sbtw ℝ B C D) : ∠ A C D = π - ∠ B C A ∧ ∠ A C D = ∠ C A B + ∠ A B C := by
  have h1 := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi A h.angle₁₂₃_eq_pi; have h2 := EuclideanGeometry.exterior_angle_eq_angle_add_angle (p₃ := A) D h.symm
  refine ⟨by rw [angle_comm B C A]; linarith, ?_⟩
  rw [h2, angle_comm C A B, angle_comm A B C]

/-- Primer 1, formula: vsota kotov je 180°, zunanji kot pri C (D na podaljšku BC čez C) je 180° − γ = α + β.
trditev: MAT-SS-1/trikotnik#primer1-formula
besedilo: »$\alpha + \beta + \gamma = 180^\circ$, zunanji kot $\gamma' = 180^\circ - \gamma = \alpha + \beta$« -/
theorem primer1_formula {A B C D : P} (hBA : B ≠ A) (h : Sbtw ℝ B C D) : ∠ C A B + ∠ A B C + ∠ B C A = π ∧ ∠ A C D = π - ∠ B C A ∧ π - ∠ B C A = ∠ C A B + ∠ A B C :=
  ⟨vsota_kotov hBA, (zunanji_kot h).1, by linarith [vsota_kotov (C := C) hBA]⟩
example := primer1_formula (A := (0 : ℂ)) (B := 1) (C := Complex.I) one_ne_zero
  (podaljsek (by intro e; simpa using congrArg Complex.im e))

/-! ## 3. Stranice in koti, Pitagora, Tales -/
/-- Razlaga 3: nasproti večje stranice leži večji kot: v trikotniku ABC je |AB| < |AC| ⇔ ∠ACB < ∠ABC (kot nasproti AB je pri C, kot nasproti AC je pri B).
trditev: MAT-SS-1/trikotnik#vecja-stranica-vecji-kot
besedilo: »Nasproti večje stranice leži večji kot: $a > b \Leftrightarrow \alpha > \beta$.« -/
theorem vecja_stranica_vecji_kot {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) : dist A B < dist A C ↔ ∠ A C B < ∠ A B C :=
  (angle_lt_iff_dist_lt h).symm

/-- Razlaga 3: v enakokrakem trikotniku (|AB| = |AC|) sta kota ob osnovnici BC enaka.
trditev: MAT-SS-1/trikotnik#enakokraki
besedilo: »V enakokrakem trikotniku sta kota ob osnovnici enaka« -/
theorem enakokraki {A B C : P} (h : dist A B = dist A C) : ∠ A B C = ∠ A C B :=
  angle_eq_angle_of_dist_eq h

/-- Razlaga 3: v enakostraničnem trikotniku je vsak kot π/3 (60°).
trditev: MAT-SS-1/trikotnik#enakostranicni
besedilo: »v enakostraničnem je vsak kot $60^\circ$« -/
theorem enakostranicni {A B C : P} (hAB : B ≠ A) (h1 : dist A B = dist A C) (h2 : dist B C = dist B A) : ∠ C A B = π / 3 ∧ ∠ A B C = π / 3 ∧ ∠ B C A = π / 3 := by
  have e1 := angle_eq_angle_of_dist_eq h1; have e2 := angle_eq_angle_of_dist_eq h2; have hs := vsota_kotov (C := C) hAB; rw [angle_comm A C B] at e1; rw [angle_comm B A C] at e2
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Pomožno: trikotnik 0, 2, 1 + √3·i v ℂ je enakostraničen (stranica 2).
pomozno – orodje (konkretne točke za izpolnljivost) -/
theorem prica_es : (2 : ℂ) ≠ 0 ∧ dist (0 : ℂ) 2 = dist (0 : ℂ) ⟨1, √3⟩ ∧ dist (2 : ℂ) ⟨1, √3⟩ = dist (2 : ℂ) 0 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e1 : dist (0 : ℂ) 2 = 2 := dist_c (by norm_num) (by simp)
  have e2 : dist (0 : ℂ) ⟨1, √3⟩ = 2 := dist_c (by norm_num) (by simp; norm_num)
  have e3 : dist (2 : ℂ) ⟨1, √3⟩ = 2 := dist_c (by norm_num) (by simp; norm_num)
  have e4 : dist (2 : ℂ) 0 = 2 := dist_c (by norm_num) (by simp)
  exact ⟨two_ne_zero, e1.trans e2.symm, e3.trans e4.symm⟩

/-- Razlaga 3 in Povzetek (Pitagorov izrek, v obeh smereh): kot pri C je pravi ⇔ |AB|² = |CA|² + |CB|².
trditev: MAT-SS-1/trikotnik#pitagora
besedilo: »veljata pa Pitagorov izrek $a^2 + b^2 = c^2$« -/
theorem pitagora (A B C : P) : dist A B * dist A B = dist A C * dist A C + dist B C * dist B C ↔ ∠ A C B = π / 2 :=
  dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A C B

/-- Razlaga 3 (Talesov izrek in obrat), Primer 3, premisli 2: kot pri C je pravi natanko tedaj, ko C leži na krožnici s premerom AB (središče je razpolovišče hipotenuze, polmer R =
|AB|/2).
trditev: MAT-SS-1/trikotnik#tales
besedilo: »Talesov izrek: kot v polkrogu je pravi in obratno, oglišče pravega kota leži na krožnici, ki ima hipotenuzo za premer.« -/
theorem tales (A B C : P) : ∠ A C B = π / 2 ↔ dist C (midpoint ℝ A B) = dist A B / 2 := by
  rw [EuclideanGeometry.Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, EuclideanGeometry.mem_sphere]
  rfl

/-! ## 4. Trikotniška neenakost -/
/-- Razlaga 4: v trikotniku (nekolinearne točke) je vsaka stranica strogo krajša od vsote drugih dveh.
trditev: MAT-SS-1/trikotnik#trikotniska-neenakost
besedilo: »a < b + c, \qquad b < a + c, \qquad c < a + b« -/
theorem trikotniska_neenakost {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) :
    dist B C < dist C A + dist A B ∧ dist C A < dist B C + dist A B ∧ dist A B < dist B C + dist C A := by
  have hw : ∀ X Y Z : P, ¬ Collinear ℝ ({X, Y, Z} : Set P) → dist X Z < dist X Y + dist Y Z := fun X Y Z hc => dist_lt_dist_add_dist_iff.mpr (fun hw => hc hw.collinear)
  have p1 := hw B A C (nk h (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto))
  have p2 := hw C B A (nk h (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto))
  have p3 := hw A C B (nk h (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto))
  refine ⟨?_, ?_, ?_⟩
  · linarith [dist_comm B A, dist_comm A C, dist_comm C A]
  · linarith [dist_comm C B, dist_comm B A]
  · linarith [dist_comm C B, dist_comm A C, dist_comm C A]

/-- Razlaga 4: za dve znani stranici velja |a − b| < c < a + b (a = |BC|, b = |CA|, c = |AB|).
trditev: MAT-SS-1/trikotnik#meje-tretje
besedilo: »Če poznamo dve stranici $a$ in $b$, za tretjo velja $|a - b| < c < a + b$.« -/
theorem meje_tretje {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) : |dist B C - dist C A| < dist A B ∧ dist A B < dist B C + dist C A := by
  obtain ⟨h1, h2, h3⟩ := trikotniska_neenakost h; exact ⟨abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩, h3⟩

/-- Razlaga 4: če je c = a + b, ležijo točke na isti premici (C leži na daljici AB), trikotnika ni.
trditev: MAT-SS-1/trikotnik#enakost-kolinearne
besedilo: »Če je $c = a + b$, ležijo vse tri točke na isti premici in trikotnika ni.« -/
theorem enakost_kolinearne {A B C : P} (h : dist A B = dist A C + dist C B) : Wbtw ℝ A C B ∧ Collinear ℝ ({A, C, B} : Set P) :=
  ⟨dist_add_dist_eq_iff.mp h.symm, (dist_add_dist_eq_iff.mp h.symm).collinear⟩

/-- Preveri se 1, odgovor 4, 5, 10: 4 + 10 > 5 velja, a 10 > 4 + 5 = 9, zato treh točk s temi razdaljami ni.
trditev: MAT-SS-1/trikotnik#kviz1-prva
besedilo: »Preveril si le $4 + 10 > 5$. Najdaljša stranica $10$ je daljša od $4 + 5 = 9$.« -/
theorem kviz1_prva : (4 : ℝ) + 10 > 5 ∧ (10 : ℝ) > 4 + 5 ∧ (4 : ℝ) + 5 = 9 ∧ ¬ ∃ A B C : P, dist B C = 4 ∧ dist C A = 5 ∧ dist A B = 10 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rintro ⟨A, B, C, h1, h2, h3⟩; have := dist_triangle A C B; rw [h3, dist_comm A C, h2, dist_comm C B, h1] at this; norm_num at this

/-- Pogoste napake: (1) če je c najdaljša od pozitivnih dolžin a, b, c in je c < a + b, veljajo vsi trije pogoji; (2) pri 4, 5, 10 velja 5 < 4 + 10, a 10 > 4 + 5; (3) pri 3, 4, 7
je 3 + 4 = 7 in vsake tri točke s temi razdaljami ležijo na premici.
trditev: MAT-SS-1/trikotnik#napaka-ena-stranica
besedilo: »Za trojico $4$, $5$, $10$ nekdo preveri samo $5 < 4 + 10$ in sklene, da trikotnik obstaja. Razlog: trikotniška neenakost mora veljati za vse tri stranice hkrati. Pravilno: primerjaj **najdaljšo** stranico z vsoto drugih dveh. Če je ta vsota večja, so izpolnjeni vsi pogoji. Enakost ne zadošča: pri $3$, $4$, $7$ je $3 + 4 = 7$ in točke ležijo na premici.« -/
theorem napaka_ena_stranica : (∀ a b c : ℝ, 0 < a → 0 < b → a ≤ c → b ≤ c → c < a + b → a < b + c ∧ b < a + c ∧ c < a + b) ∧
    ((5 : ℝ) < 4 + 10 ∧ ¬ (10 : ℝ) < 4 + 5 ∧ ¬ ∃ A B C : P, dist B C = 4 ∧ dist C A = 5 ∧ dist A B = 10) ∧
    (3 : ℝ) + 4 = 7 ∧ ∀ A B C : P, dist A C = 3 → dist C B = 4 → dist A B = 7 → Collinear ℝ ({A, C, B} : Set P) := by
  exact ⟨fun a b c ha hb h1 h2 h3 => ⟨by linarith, by linarith, h3⟩, ⟨by norm_num, by norm_num, kviz1_prva.2.2.2⟩, by norm_num,
    fun A B C h1 h2 h3 => (enakost_kolinearne (by rw [h1, h2, h3]; norm_num)).2⟩
example := (napaka_ena_stranica (V := ℂ) (P := ℂ)).1 5 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (napaka_ena_stranica (V := ℂ) (P := ℂ)).2.2.2 0 7 3 (by simp) (by rw [Complex.dist_eq]; norm_num) (by simp)

/-- Preveri se 1, odgovor 3, 4, 7: 3 + 4 = 7, zato so točke na isti premici; pri nekolinearnih točkah je vsota dveh stranic strogo večja od tretje.
trditev: MAT-SS-1/trikotnik#kviz1-druga
besedilo: »Velja $3 + 4 = 7$: točke ležijo na isti premici. Vsota mora biti strogo večja.« -/
theorem kviz1_druga : (3 : ℝ) + 4 = 7 ∧ (∀ A B C : P, dist A C = 3 → dist C B = 4 → dist A B = 7 → Collinear ℝ ({A, C, B} : Set P)) ∧
    ∀ A B C : P, ¬ Collinear ℝ ({A, B, C} : Set P) → dist A B < dist B C + dist C A :=
  ⟨by norm_num, (napaka_ena_stranica (P := P)).2.2.2, fun _ _ _ h => (trikotniska_neenakost h).2.2⟩
example := (kviz1_druga (V := ℂ) (P := ℂ)).2.1 0 7 3 (by simp) (by rw [Complex.dist_eq]; norm_num) (by simp)
example := (kviz1_druga (V := ℂ) (P := ℂ)).2.2 0 1 Complex.I nekolinearni

/-- Razlaga 4 (obstoj): za a, b, c > 0, ki zadoščajo trikotniški neenakosti, obstaja trikotnik v ravnini ℂ s stranicami |BC| = a, |CA| = b, |AB| = c, ki ni izrojen (C ni na premici
AB, Im C > 0).
pomozno – lekcija pove le ekvivalenco (»natanko tedaj«); ta izrek dokaže le smer »obstaja, če« -/
theorem obstoj_trikotnika (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : a < b + c) (h2 : b < a + c) (h3 : c < a + b) :
    ∃ A B C : ℂ, dist B C = a ∧ dist C A = b ∧ dist A B = c ∧ A.im = 0 ∧ B.im = 0 ∧ 0 < C.im := by
  set x := (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) with hx
  have hpos : 0 < b ^ 2 - x ^ 2 := by
    have key : 4 * c ^ 2 * (b ^ 2 - x ^ 2) = (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) := by
      rw [hx]; field_simp; ring
    have q1 : 0 < a - (b - c) := by linarith
    have q2 : 0 < a + (b - c) := by linarith
    have q3 : 0 < b + c - a := by linarith
    have q4 : 0 < b + c + a := by linarith
    have k1 : 0 < a ^ 2 - (b - c) ^ 2 := by nlinarith [mul_pos q1 q2]
    have k2 : 0 < (b + c) ^ 2 - a ^ 2 := by nlinarith [mul_pos q3 q4]
    have : 0 < 4 * c ^ 2 * (b ^ 2 - x ^ 2) := by rw [key]; positivity
    have hc2 : 0 < 4 * c ^ 2 := by positivity
    exact pos_of_mul_pos_right this hc2.le
  set y := √(b ^ 2 - x ^ 2) with hy; have hy0 : 0 < y := Real.sqrt_pos.mpr hpos; have hy2 : y ^ 2 = b ^ 2 - x ^ 2 := Real.sq_sqrt hpos.le
  refine ⟨0, c, ⟨x, y⟩, ?_, ?_, ?_, rfl, by simp, hy0⟩
  · rw [Complex.dist_eq_re_im]; simp only [Complex.ofReal_re, Complex.ofReal_im]
    rw [show (c - x) ^ 2 + (0 - y) ^ 2 = a ^ 2 by rw [show (0 - y) ^ 2 = y ^ 2 by ring, hy2, hx]; field_simp; ring]
    exact Real.sqrt_sq ha.le
  · rw [Complex.dist_eq_re_im]; simp only [Complex.zero_re, Complex.zero_im]; rw [show (x - 0) ^ 2 + (y - 0) ^ 2 = b ^ 2 by rw [show (y - 0) ^ 2 = y ^ 2 by ring, hy2]; ring]
    exact Real.sqrt_sq hb.le
  · rw [Complex.dist_eq_re_im]; simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]; rw [show (0 - c) ^ 2 + (0 - 0) ^ 2 = c ^ 2 by ring]
    exact Real.sqrt_sq hc.le

/-- Povzetek: za a, b > 0 obstaja (neizrojen) trikotnik v ravnini ℂ s |BC| = a, |CA| = b, |AB| = c natanko tedaj, ko je |a − b| < c < a + b.
trditev: MAT-SS-1/trikotnik#meje-iff
besedilo: »$$|a - b| < c < a + b$$« -/
theorem meje_iff {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (c : ℝ) : (∃ A B C : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ dist B C = a ∧ dist C A = b ∧ dist A B = c) ↔
    |a - b| < c ∧ c < a + b := by
  constructor
  · rintro ⟨A, B, C, h, rfl, rfl, rfl⟩; exact meje_tretje h
  · rintro ⟨h1, h2⟩; have hc : 0 < c := lt_of_le_of_lt (abs_nonneg _) h1; obtain ⟨h3, h4⟩ := abs_lt.mp h1
    obtain ⟨A, B, C, e1, e2, e3, i1, i2, i3⟩ := obstoj_trikotnika a b c ha hb hc (by linarith) (by linarith) h2
    have hAB : A ≠ B := by rintro rfl; rw [dist_self] at e3; exact hc.ne e3
    exact ⟨A, B, C, nekolinearni_c i1 i2 hAB i3.ne', e1, e2, e3⟩
example := meje_iff (a := 4) (b := 7) (by norm_num) (by norm_num) 9

/-- Ponovitev: |a − b| < c < a + b velja za vsako od treh stranic (a = |BC|, b = |CA|, c = |AB|).
trditev: MAT-SS-1/trikotnik#meje-vse
besedilo: »$|a - b| < c < a + b$ (na pamet)« -/
theorem meje_vse {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) : (|dist B C - dist C A| < dist A B ∧ dist A B < dist B C + dist C A) ∧
    (|dist C A - dist A B| < dist B C ∧ dist B C < dist C A + dist A B) ∧ (|dist A B - dist B C| < dist C A ∧ dist C A < dist A B + dist B C) := by
  obtain ⟨h1, h2, h3⟩ := trikotniska_neenakost h
  exact ⟨meje_tretje h, ⟨abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩, h1⟩, ⟨abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩, by linarith⟩⟩
example := meje_vse nekolinearni

/-! ## 5. Skladnost -/
/-- Razlaga 5 (SSS), Iz vsakdanjega življenja (togost): trikotnika, ki se ujemata v vseh treh stranicah, sta skladna, zato se ujemata tudi v kotih.
trditev: MAT-SS-1/trikotnik#sss
besedilo: »po izreku SSS tri palice določajo eno samo obliko« -/
theorem sss {A B C A₁ B₁ C₁ : P} (h1 : dist A B = dist A₁ B₁) (h2 : dist B C = dist B₁ C₁) (h3 : dist C A = dist C₁ A₁) : (![A, B, C] ≅ ![A₁, B₁, C₁]) ∧ ∠ A B C = ∠ A₁ B₁ C₁ := by
  have hc := side_side_side h1 h2 h3; exact ⟨hc, by simpa using angle_eq_of_congruent hc 0 1 2⟩

/-- Razlaga 5 (SKS): dve stranici in kot med njima (kot pri B med BA in BC).
trditev: MAT-SS-1/trikotnik#sks
besedilo: »| SKS | dveh stranicah in kotu med njima |« -/
theorem sks {A B C A₁ B₁ C₁ : P} (h : ∠ A B C = ∠ A₁ B₁ C₁) (h1 : dist A B = dist A₁ B₁) (h2 : dist B C = dist B₁ C₁) : ![A, B, C] ≅ ![A₁, B₁, C₁] :=
  side_angle_side h h1 h2

/-- Razlaga 5 (KSK): stranica BC in oba kota ob njej (trikotnik ni izrojen).
trditev: MAT-SS-1/trikotnik#ksk
besedilo: »| KSK | stranici in obeh kotih ob njej |« -/
theorem ksk {A B C A₁ B₁ C₁ : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (h : ∠ A B C = ∠ A₁ B₁ C₁)
    (h1 : dist B C = dist B₁ C₁) (h' : ∠ B C A = ∠ B₁ C₁ A₁) : ![A, B, C] ≅ ![A₁, B₁, C₁] :=
  angle_side_angle hn h h1 h'

/-- Razlaga 5 (SsK): dve stranici |AB| = c, |BC| = a in kot pri A, ki leži nasproti daljše od njiju (c ≤ a); pri A ≠ C in A₁ ≠ C₁ sta trikotnika skladna. Dokaz: po kosinusnem
izreku je |AC| pozitivna rešitev b² − 2bc·cos α + (c² − a²) = 0; zmnožek rešitev je c² − a² ≤ 0, zato je pozitivna rešitev ena sama.
trditev: MAT-SS-1/trikotnik#ssk
besedilo: »| SsK | dveh stranicah in kotu nasproti **daljše** od njiju |« -/
theorem ssk {A B C A₁ B₁ C₁ : P} (hAC : A ≠ C) (hAC₁ : A₁ ≠ C₁) (h : ∠ B A C = ∠ B₁ A₁ C₁) (h1 : dist A B = dist A₁ B₁) (h2 : dist B C = dist B₁ C₁) (hdalj : dist A B ≤ dist B C) :
    ![A, B, C] ≅ ![A₁, B₁, C₁] := by
  have l1 := EuclideanGeometry.law_cos B A C; have l2 := EuclideanGeometry.law_cos B₁ A₁ C₁; have hb : 0 < dist A C := dist_pos.mpr hAC
  have hb₁ : 0 < dist A₁ C₁ := dist_pos.mpr hAC₁; rw [dist_comm B A, dist_comm C A] at l1; rw [dist_comm B₁ A₁, dist_comm C₁ A₁, ← h, ← h1, ← h2] at l2
  have hb_eq : dist A C = dist A₁ C₁ := by
    by_contra hne
    have e : (dist A C - dist A₁ C₁) *
        (dist A C + dist A₁ C₁ - 2 * dist A B * Real.cos (∠ B A C)) = 0 := by
      linear_combination l2 - l1
    have hsum : dist A C + dist A₁ C₁ - 2 * dist A B * Real.cos (∠ B A C) = 0 := by
      rcases mul_eq_zero.mp e with h0 | h0
      · exact absurd (by linarith) hne
      · exact h0
    have hprod : dist A C * dist A₁ C₁ = dist A B * dist A B - dist B C * dist B C := by
      linear_combination l1 + dist A C * hsum
    have : dist A B * dist A B - dist B C * dist B C ≤ 0 := by
      nlinarith [dist_nonneg (x := A) (y := B)]
    nlinarith [mul_pos hb hb₁]
  exact side_side_side h1 h2 (by rw [dist_comm C A, dist_comm C₁ A₁]; exact hb_eq)

/-- Pomožno: trikotnik 0, 1, i ni izrojen, |AB| = 1 ≤ |BC| = √2.
pomozno – orodje (konkretne točke za izpolnljivost) -/
theorem prica_ssk : ¬ Collinear ℝ ({(0 : ℂ), 1, Complex.I} : Set ℂ) ∧ (0 : ℂ) ≠ Complex.I ∧ dist (0 : ℂ) 1 ≤ dist (1 : ℂ) Complex.I := by
  refine ⟨nekolinearni, fun h => by simpa using congrArg Complex.im h, ?_⟩
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp

/-- Razlaga 5: kot nasproti krajše stranice ne zadošča. A = 0, B = 3 + 4i, C₁ = 2, C₂ = 4: kot pri A je isti, |AB| = 5, |BC₁| = |BC₂| = √17 < 5 (kot leži nasproti krajše),
trikotnika pa nista skladna.
trditev: MAT-SS-1/trikotnik#ssk-krajsa
besedilo: »Pri SsK kot nasproti krajše stranice ne zadošča.« -/
theorem ssk_krajsa : ∠ (⟨3, 4⟩ : ℂ) 0 2 = ∠ (⟨3, 4⟩ : ℂ) 0 4 ∧ dist (0 : ℂ) ⟨3, 4⟩ = 5 ∧ dist (⟨3, 4⟩ : ℂ) 2 = √17 ∧ dist (⟨3, 4⟩ : ℂ) 4 = √17 ∧ √17 < 5 ∧
    ¬ (![(0 : ℂ), ⟨3, 4⟩, 2] ≅ ![(0 : ℂ), ⟨3, 4⟩, 4]) := by
  have h17 : (√17 : ℝ) ^ 2 = 17 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, dist_c (by norm_num) (by norm_num), dist_c (by positivity) (by rw [h17]; norm_num),
    dist_c (by positivity) (by rw [h17]; norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), fun h => ?_⟩
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]; rw [show (4 : ℂ) = (2 : ℝ) • (2 : ℂ) by norm_num, InnerProductGeometry.angle_smul_right_of_pos _ _ (by norm_num)]
  · have := h.dist_eq 0 2; simp at this

/-- Razlaga 5, premisli 1 (ni »KKK«): trikotnik, raztegnjen s faktorjem r > 0, r ≠ 1, ima enake kote, a drugačne stranice, zato ni skladen s prvotnim.
trditev: MAT-SS-1/trikotnik#kkk-ne
besedilo: »Trije koti ne povedo ničesar o velikosti: posnetek trikotnika na zaslonu telefona, ki ga povečaš z dvema prstoma, ima enake kote, stranice pa daljše.« -/
theorem kkk_ne (A B C : V) {r : ℝ} (hr : 0 < r) (hr1 : r ≠ 1) (hAB : A ≠ B) : ∠ (r • A) (r • B) (r • C) = ∠ A B C ∧ dist (r • A) (r • B) ≠ dist A B := by
  constructor
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, ← smul_sub]; rw [InnerProductGeometry.angle_smul_left_of_pos _ _ hr, InnerProductGeometry.angle_smul_right_of_pos _ _ hr]
  · rw [dist_smul₀, Real.norm_of_nonneg hr.le]
    intro h
    have hd : 0 < dist A B := dist_pos.mpr hAB; have : (r - 1) * dist A B = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact hr1 (by linarith)
    · linarith

/-! ## 6. Značilne točke trikotnika -/
/-- Razlaga 6, Ustno vprašanje 3, Bolj natančno: točka O na simetralah stranic AB in BC leži tudi na simetrali stranice AC in je enako oddaljena od vseh treh oglišč.
trditev: MAT-SS-1/trikotnik#simetrale-stranic
besedilo: »Presečišče simetral stranic $AB$ in $BC$ je zato točka $O$ z $|OA| = |OB|$ in $|OB| = |OC|$, torej tudi $|OA| = |OC|$. Točka $O$ leži zato tudi na simetrali stranice $AC$.« -/
theorem simetrale_stranic {A B C O : P} (h1 : O ∈ AffineSubspace.perpBisector A B) (h2 : O ∈ AffineSubspace.perpBisector B C) :
    O ∈ AffineSubspace.perpBisector A C ∧ dist O A = dist O B ∧ dist O B = dist O C := by
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq] at h1 h2 ⊢; exact ⟨h1.trans h2, h1, h2⟩

/-- Pomožno: točka 0 leži na simetralah daljic −1, 1 in 1, i.
pomozno – orodje (konkretne točke za izpolnljivost) -/
theorem prica_sim : (0 : ℂ) ∈ AffineSubspace.perpBisector (-1 : ℂ) 1 ∧ (0 : ℂ) ∈ AffineSubspace.perpBisector (1 : ℂ) Complex.I := by
  simp only [AffineSubspace.mem_perpBisector_iff_dist_eq, Complex.dist_eq]; simp

/-- Razlaga 6 (obstoj središča očrtane krožnice): za nekolinearne A, B, C obstaja točka O, enako oddaljena od vseh treh oglišč (Mathlibov `circumcenter`), in leži na vseh treh
simetralah stranic.
trditev: MAT-SS-1/trikotnik#obstoj-o
besedilo: »Novo je, da gredo vse tri simetrale stranic trikotnika skozi eno točko.« -/
theorem obstoj_O {A B C : P} (h : AffineIndependent ℝ ![A, B, C]) : ∃ O : P, O ∈ AffineSubspace.perpBisector A B ∧ O ∈ AffineSubspace.perpBisector B C ∧
    O ∈ AffineSubspace.perpBisector A C := by
  let t : Affine.Triangle ℝ P := ⟨![A, B, C], h⟩
  have e : ∀ i, dist (t.points i) t.circumcenter = t.circumradius := t.dist_circumcenter_eq_circumradius; have e0 := e 0; have e1 := e 1; have e2 := e 2
  simp only [t, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at e0 e1 e2
  refine ⟨t.circumcenter, ?_, ?_, ?_⟩ <;> rw [AffineSubspace.mem_perpBisector_iff_dist_eq'] <;> linarith

/-- Ustno vprašanje 3: (1) X leži na simetrali daljice AB natanko tedaj, ko je |XA| = |XB|; (2) presečišče O simetral stranic AB in BC ima |OA| = |OB|, |OB| = |OC|, |OA| = |OC|,
leži tudi na simetrali AC, oglišča A, B, C pa ležijo na krožnici s središčem O.
trditev: MAT-SS-1/trikotnik#simetrale-natanko
besedilo: »Točke simetrale daljice so natanko tiste, ki so enako oddaljene od njenih krajišč. Presečišče $O$ simetral stranic $AB$ in $BC$ zato zadošča $|OA| = |OB|$ in $|OB| = |OC|$. Sledi $|OA| = |OC|$, zato $O$ leži tudi na simetrali stranice $AC$. Točka $O$ je enako oddaljena od vseh treh oglišč, zato je središče trikotniku očrtane krožnice.« -/
theorem simetrale_natanko (A B C : P) : (∀ X, X ∈ AffineSubspace.perpBisector A B ↔ dist X A = dist X B) ∧
    ∀ O, O ∈ AffineSubspace.perpBisector A B → O ∈ AffineSubspace.perpBisector B C →
    dist O A = dist O B ∧ dist O B = dist O C ∧ dist O A = dist O C ∧ O ∈ AffineSubspace.perpBisector A C ∧
    ∃ R, A ∈ Metric.sphere O R ∧ B ∈ Metric.sphere O R ∧ C ∈ Metric.sphere O R := by
  refine ⟨fun X => AffineSubspace.mem_perpBisector_iff_dist_eq, fun O h1 h2 => ?_⟩
  obtain ⟨h3, h4, h5⟩ := simetrale_stranic h1 h2
  exact ⟨h4, h5, h4.trans h5, h3, dist O A, by rw [Metric.mem_sphere, dist_comm], by rw [Metric.mem_sphere, dist_comm, h4], by rw [Metric.mem_sphere, dist_comm, h4, h5]⟩
example := (simetrale_natanko (-1 : ℂ) 1 Complex.I).2 0
  (by simp [AffineSubspace.mem_perpBisector_iff_dist_eq])
  (by simp [AffineSubspace.mem_perpBisector_iff_dist_eq])

/-- Razlaga 6 (višinska točka): če točka H leži na višinah iz A in iz B (⟪H − A, B − C⟫ = 0, ⟪H − B, C − A⟫ = 0), leži tudi na višini iz C.
trditev: MAT-SS-1/trikotnik#visine
besedilo: »**Višine** se sekajo v višinski točki.« -/
theorem visine (A B C H : V) (hA : inner ℝ (H - A) (B - C) = 0) (hB : inner ℝ (H - B) (C - A) = 0) : inner ℝ (H - C) (A - B) = 0 := by
  have key : inner ℝ (H - A) (B - C) + inner ℝ (H - B) (C - A) + inner ℝ (H - C) (A - B) = 0 := by
    simp only [inner_sub_left, inner_sub_right, real_inner_comm A B, real_inner_comm A C, real_inner_comm B C]; ring
  linarith

/-- Razlaga 6 (pravokotni trikotnik): če je kot pri C pravi (⟪A − C, B − C⟫ = 0), leži C na vseh treh višinah, torej je višinska točka V = C.
trditev: MAT-SS-1/trikotnik#visinska-v-pravem-kotu
besedilo: »pri pravokotnem je $V$ v oglišču pravega kota« -/
theorem visinska_v_pravem_kotu (A B C : V) (h : inner ℝ (A - C) (B - C) = 0) : inner ℝ (C - A) (B - C) = 0 ∧ inner ℝ (C - B) (C - A) = 0 ∧ inner ℝ (C - C) (A - B) = 0 := by
  refine ⟨?_, ?_, by simp⟩
  · rw [← neg_sub, inner_neg_left, h, neg_zero]
  · rw [← neg_sub A C, ← neg_sub B C, inner_neg_left, inner_neg_right, neg_neg, real_inner_comm, h]

/-- Razlaga 6 in Povzetek (težišče): T = (A + B + C)/3 leži na vseh treh težiščnicah in deli vsako v razmerju 2 : 1 od oglišča: T − C = ⅔(D − C) za razpolovišče D stranice AB, in
podobno za A in B.
trditev: MAT-SS-1/trikotnik#tezisce
besedilo: »**Težiščnice** se sekajo v težišču, ki deli težiščnico v razmerju $2:1$ od oglišča.« -/
theorem tezisce (A B C : V) : (1 / 3 : ℝ) • (A + B + C) - C = (2 / 3 : ℝ) • (midpoint ℝ A B - C) ∧ (1 / 3 : ℝ) • (A + B + C) - A = (2 / 3 : ℝ) • (midpoint ℝ B C - A) ∧
    (1 / 3 : ℝ) • (A + B + C) - B = (2 / 3 : ℝ) • (midpoint ℝ C A - B) := by
  simp only [midpoint_eq_smul_add, invOf_eq_inv]
  refine ⟨?_, ?_, ?_⟩ <;> module

/-- Razlaga 6 (lega): težišče T (Mathlibov `centroid`) in središče I včrtane krožnice (`incenter`) ležita v notranjosti vsakega trikotnika.
trditev: MAT-SS-1/trikotnik#t-i-znotraj
besedilo: »Težišče $T$ in središče $I$ sta vedno znotraj trikotnika.« -/
theorem T_I_znotraj (t : Affine.Triangle ℝ P) : t.centroid ∈ t.interior ∧ t.incenter ∈ t.interior := by
  refine ⟨?_, t.incenter_mem_interior⟩
  have hs : ∑ i, Finset.centroidWeights ℝ (Finset.univ : Finset (Fin 3)) i = 1 := Finset.sum_centroidWeights_eq_one_of_nonempty ℝ _ Finset.univ_nonempty
  rw [Affine.Simplex.centroid_eq_affineCombination, Affine.Simplex.affineCombination_mem_interior_iff hs]
  intro i
  simp only [Finset.centroidWeights_apply, Finset.card_univ, Fintype.card_fin]; norm_num
example := T_I_znotraj (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num))

/-- Razlaga 6 (simetrale kotov): središče I včrtane krožnice (`incenter`) leži na simetralah vseh treh kotov (vsak kot razdeli na dva enaka) in je od nosilk vseh treh stranic
oddaljeno za isti polmer r (`inradius`).
trditev: MAT-SS-1/trikotnik#simetrale-kotov
besedilo: »simetrale kotov: središče $I$ včrtane krožnice, enako oddaljeno od vseh treh stranic, razdalja je polmer $r$;« -/
theorem simetrale_kotov (t : Affine.Triangle ℝ P) : (∠ (t.points 1) (t.points 0) t.incenter = ∠ t.incenter (t.points 0) (t.points 2) ∧
    ∠ (t.points 2) (t.points 1) t.incenter = ∠ t.incenter (t.points 1) (t.points 0) ∧ ∠ (t.points 0) (t.points 2) t.incenter = ∠ t.incenter (t.points 2) (t.points 1)) ∧
    ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius :=
  ⟨⟨t.angle_incenter (by decide) (by decide) (by decide), t.angle_incenter (by decide) (by decide) (by decide),
    t.angle_incenter (by decide) (by decide) (by decide)⟩, fun i => t.dist_incenter i⟩
example := simetrale_kotov (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num))

/-- Razlaga 6: simetrale stranic se sekajo v središču O očrtane krožnice (`circumcenter`), ki je od vseh oglišč oddaljeno za R (`circumradius`).
trditev: MAT-SS-1/trikotnik#o-sredisce
besedilo: »simetrale stranic: presečišče je središče $O$ očrtane krožnice, enako oddaljeno od vseh treh oglišč, razdalja je polmer $R$;« -/
theorem O_sredisce (t : Affine.Triangle ℝ P) : (∀ i j, t.circumcenter ∈ AffineSubspace.perpBisector (t.points i) (t.points j)) ∧
    ∀ i, dist (t.points i) t.circumcenter = t.circumradius :=
  ⟨fun i j => by rw [AffineSubspace.mem_perpBisector_iff_dist_eq', t.dist_circumcenter_eq_circumradius, t.dist_circumcenter_eq_circumradius], t.dist_circumcenter_eq_circumradius⟩
example := O_sredisce (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num))

/-- Razlaga 7: ploščina trikotnika (Mathlibova `volume`) je S = a·v_a/2 (v_a = `height 0`, višina iz A), središče I včrtane krožnice pa je od nosilke vsake stranice oddaljeno za r
(`inradius`).
trditev: MAT-SS-1/trikotnik#ploscina-visina
besedilo: »Ploščina trikotnika je $S = \dfrac{a \cdot v_a}{2}$. Središče $I$ včrtane krožnice je od vseh stranic oddaljeno za $r$« -/
theorem ploscina_visina (t : Affine.Triangle ℝ P) : t.volume = dist (t.points 1) (t.points 2) * t.height 0 / 2 ∧
    ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius :=
  ⟨(Evklid.Generatorji.Obrazci8.ploscina_visina t).1, fun i => t.dist_incenter i⟩
example := ploscina_visina (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num))

/-- Razlaga 7: ploščina trikotnika S (`volume`) s stranicami a, b, c in polmerom r včrtane krožnice (`inradius`) je S = a·r/2 + b·r/2 + c·r/2 = r·s, s = (a + b + c)/2.
trditev: MAT-SS-1/trikotnik#s-r-s
besedilo: »$$S = \frac{a r}{2} + \frac{b r}{2} + \frac{c r}{2} = r \cdot s$$« -/
theorem ploscina_rs (t : Affine.Triangle ℝ P) {a b c : ℝ} (ha : dist (t.points 1) (t.points 2) = a)
    (hb : dist (t.points 2) (t.points 0) = b) (hc : dist (t.points 0) (t.points 1) = c) : t.volume = a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 ∧
    a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 = t.inradius * ((a + b + c) / 2) := by
  have h := (Evklid.Generatorji.Obrazci12.vcrtana t).1; rw [ha, hb, hc] at h; exact ⟨by rw [h]; ring, by ring⟩
example := ploscina_rs (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) rfl rfl rfl

/-- Razlaga 7, Povzetek, Ponovitev: r = S/s za vsak trikotnik (S = `volume`, r = `inradius`, s je polobseg).
trditev: MAT-SS-1/trikotnik#r-s-s
besedilo: »$r = \dfrac{S}{s}$« -/
theorem polmer_vcrtane (t : Affine.Triangle ℝ P) : t.inradius = t.volume / ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
    dist (t.points 0) (t.points 1)) / 2) :=
  (Evklid.Generatorji.Obrazci12.vcrtana t).2.1
example := polmer_vcrtane (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num))

/-- Povzetek: v pravokotnem trikotniku (pravi kot pri C) je polmer očrtane krožnice (`circumradius`) R = c/2.
trditev: MAT-SS-1/trikotnik#r-pravokotni
besedilo: »V pravokotnem trikotniku je $R = \dfrac{c}{2}$.« -/
theorem R_pravokotni (t : Affine.Triangle ℝ V) (h : ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2) :
    t.circumradius = dist (t.points 0) (t.points 1) / 2 := (pravokotni_O t h).2.1

/-- Trikotnik ABC (oglišča 0, 1, 2) ima pravi kot pri C in kateti a = |BC| = 6, b = |CA| = 8 (Primer 3). -/
def Kateti68 (t : Affine.Triangle ℝ V) : Prop := ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2 ∧
    dist (t.points 1) (t.points 2) = 6 ∧ dist (t.points 2) (t.points 0) = 8

/-- Pomožno: trikotnik A = 8i, B = 6, C = 0 v ℂ ima pravi kot pri C, |BC| = 6 in |CA| = 8.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem prica3 : Kateti68 (trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) := by
  refine ⟨?_, ?_, ?_⟩
  · show ∠ (⟨0, 8⟩ : ℂ) 0 ⟨6, 0⟩ = π / 2
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; simp [Complex.inner]
  · show dist (⟨6, 0⟩ : ℂ) 0 = 6
    exact dist_c (by norm_num) (by simp)
  · show dist (0 : ℂ) ⟨0, 8⟩ = 8
    exact dist_c (by norm_num) (by simp)
example := R_pravokotni _ prica3.1

/-- Povzetek (Pitagorov izrek, v obeh smereh): a² + b² = c² natanko tedaj, ko je kot pri C pravi (a = |BC|, b = |CA|, c = |AB|).
trditev: MAT-SS-1/trikotnik#pitagora-kvadrati
besedilo: »$$a^2 + b^2 = c^2$$« -/
theorem pitagora_kvadrati (A B C : P) : dist B C ^ 2 + dist C A ^ 2 = dist A B ^ 2 ↔ ∠ A C B = π / 2 := by
  rw [← pitagora A B C, dist_comm C A]
  constructor <;> intro h <;> linarith

/-- Ponovitev: v pravokotnem trikotniku (pravi kot pri C) je a² + b² = c² in R = c/2.
trditev: MAT-SS-1/trikotnik#pravokotni-oboje
besedilo: »pravokotni trikotnik: $a^2 + b^2 = c^2$, $R = \dfrac{c}{2}$ (na pamet)« -/
theorem pravokotni_oboje (t : Affine.Triangle ℝ V) (h : ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2) :
    dist (t.points 1) (t.points 2) ^ 2 + dist (t.points 2) (t.points 0) ^ 2 = dist (t.points 0) (t.points 1) ^ 2 ∧ t.circumradius = dist (t.points 0) (t.points 1) / 2 :=
  ⟨(pitagora_kvadrati _ _ _).2 h, R_pravokotni t h⟩
example := pravokotni_oboje _ prica3.1

/-- Razlaga 7 in Povzetek: S = a·r/2 + b·r/2 + c·r/2 = r·s (s = (a + b + c)/2), zato r = S/s (s ≠ 0).
trditev: MAT-SS-1/trikotnik#vcrtana
besedilo: »S = \frac{a r}{2} + \frac{b r}{2} + \frac{c r}{2} = r \cdot s$$ Od tod $r = \dfrac{S}{s}$.« -/
theorem vcrtana (a b c r : ℝ) (hs : (a + b + c) / 2 ≠ 0) : a * r / 2 + b * r / 2 + c * r / 2 = r * ((a + b + c) / 2) ∧
    r = (a * r / 2 + b * r / 2 + c * r / 2) / ((a + b + c) / 2) := by
  refine ⟨by ring, ?_⟩
  rw [eq_div_iff hs]; ring

/-- Determinanta (orientirana dvojna ploščina) vektorjev u, v v ravnini ℂ. -/
def kriz (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- Konveksni n-kotnik A₀A₁…Aₙ₋₁ v pozitivni smeri: vsaka tri oglišča v tem vrstnem redu tvorijo pozitivno orientiran (nedegeneriran) trikotnik. -/
def Konveksen (n : ℕ) (A : ℕ → ℂ) : Prop :=
  ∀ i j k, i < j → j < k → k < n → 0 < kriz (A j - A i) (A k - A i)

/-- Notranji kot n-kotnika pri oglišču Aᵢ (med sosednjima ogliščema, indeksi po modulu n). -/
noncomputable def notranji (n : ℕ) (A : ℕ → ℂ) (i : ℕ) : ℝ := ∠ (A ((i + n - 1) % n)) (A i) (A ((i + 1) % n))

/-- Pomožno: če leži v med u in w (vse tri determinante pozitivne), je kot (u, w) vsota kotov (u, v) in (v, w).
pomozno – orodje (seštevanje kotov v ravnini) -/
theorem kot_vsota {u v w : ℂ} (h1 : 0 < kriz u v) (h2 : 0 < kriz v w) (h3 : 0 < kriz u w) :
    InnerProductGeometry.angle u w = InnerProductGeometry.angle u v + InnerProductGeometry.angle v w := by
  have hin : ∀ a b : ℂ, inner ℝ a b = a.re * b.re + a.im * b.im := by intro a b; simp [Complex.inner]; ring
  have key : ∀ x y : ℂ, 0 < kriz x y → 0 < ‖x‖ ∧ 0 < ‖y‖ ∧ sin (InnerProductGeometry.angle x y) * (‖x‖ * ‖y‖) = kriz x y ∧
      cos (InnerProductGeometry.angle x y) * (‖x‖ * ‖y‖) = x.re * y.re + x.im * y.im := by
    intro x y h
    have hx : x ≠ 0 := by rintro rfl; simp [kriz] at h
    have hy : y ≠ 0 := by rintro rfl; simp [kriz] at h
    refine ⟨norm_pos_iff.2 hx, norm_pos_iff.2 hy, ?_, ?_⟩
    · rw [InnerProductGeometry.sin_angle_mul_norm_mul_norm,
        show inner ℝ x x * inner ℝ y y - inner ℝ x y * inner ℝ x y = kriz x y ^ 2 by
          rw [hin, hin, hin, kriz]; ring, Real.sqrt_sq h.le]
    · rw [InnerProductGeometry.cos_angle_mul_norm_mul_norm, hin]
  obtain ⟨u0, v0, s1, c1⟩ := key u v h1; obtain ⟨-, w0, s2, c2⟩ := key v w h2; obtain ⟨-, -, s3, c3⟩ := key u w h3
  have hv : ‖v‖ ^ 2 = v.re ^ 2 + v.im ^ 2 := by rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  set α := InnerProductGeometry.angle u v; set β := InnerProductGeometry.angle v w; set γ := InnerProductGeometry.angle u w; have hp : 0 < ‖u‖ * ‖w‖ * ‖v‖ ^ 2 := by positivity
  have es : sin (α + β) = sin γ := by
    apply mul_right_cancel₀ hp.ne'; rw [sin_add]
    have : (sin α * cos β + cos α * sin β) * (‖u‖ * ‖w‖ * ‖v‖ ^ 2) = (sin α * (‖u‖ * ‖v‖)) * (cos β * (‖v‖ * ‖w‖)) + (cos α * (‖u‖ * ‖v‖)) * (sin β * (‖v‖ * ‖w‖)) := by ring
    rw [this, s1, c1, s2, c2, show sin γ * (‖u‖ * ‖w‖ * ‖v‖ ^ 2) = sin γ * (‖u‖ * ‖w‖) * ‖v‖ ^ 2 by ring, s3, hv]
    unfold kriz; ring
  have ec : cos (α + β) = cos γ := by
    apply mul_right_cancel₀ hp.ne'; rw [cos_add]
    have : (cos α * cos β - sin α * sin β) * (‖u‖ * ‖w‖ * ‖v‖ ^ 2) = (cos α * (‖u‖ * ‖v‖)) * (cos β * (‖v‖ * ‖w‖)) - (sin α * (‖u‖ * ‖v‖)) * (sin β * (‖v‖ * ‖w‖)) := by ring
    rw [this, s1, c1, s2, c2, show cos γ * (‖u‖ * ‖w‖ * ‖v‖ ^ 2) = cos γ * (‖u‖ * ‖w‖) * ‖v‖ ^ 2 by ring, c3, hv]
    unfold kriz; ring
  have sg : 0 < sin γ := by
    by_contra hc; have := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hc) (mul_pos u0 w0).le; linarith
  have a0 : 0 ≤ α := InnerProductGeometry.angle_nonneg _ _; have b0 : 0 ≤ β := InnerProductGeometry.angle_nonneg _ _; have a1 : α ≤ π := InnerProductGeometry.angle_le_pi _ _
  have b1 : β ≤ π := InnerProductGeometry.angle_le_pi _ _
  have hlt : α + β ≤ π := by
    by_contra hc; have := sin_nonpos_of_nonpos_of_neg_pi_le (x := α + β - 2 * π) (by linarith) (by linarith)
    rw [sin_sub_two_pi, es] at this; linarith
  exact (injOn_cos ⟨InnerProductGeometry.angle_nonneg _ _, InnerProductGeometry.angle_le_pi _ _⟩ ⟨by linarith, hlt⟩ ec.symm)

/-- Pomožno: razrez konveksnega (m + 3)-kotnika z diagonalami iz A₀ na m + 1 trikotnikov (indukcija po m).
pomozno – orodje (indukcija za vsoto notranjih kotov) -/
theorem razrez (A : ℕ → ℂ) (m : ℕ) (h : Konveksen (m + 3) A) : ∠ (A (m + 2)) (A 0) (A 1) + ∑ i ∈ Finset.range (m + 1), ∠ (A i) (A (i + 1)) (A (i + 2)) +
    ∠ (A (m + 1)) (A (m + 2)) (A 0) = (m + 1) * π := by
  have ne : ∀ i j k, i < j → j < k → k < m + 3 → A j ≠ A i := by
    intro i j k h1 h2 h3 e
    have := h i j k h1 h2 h3; simp [e, kriz] at this
  induction m with
  | zero =>
    have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (A 2) (ne 0 1 2 (by lia) (by lia) (by lia))
    simp only [Finset.range_one, Finset.sum_singleton, zero_add, Nat.cast_zero, one_mul]; linarith
  | succ m ih =>
    have ih' := ih (fun i j k h1 h2 h3 => h i j k h1 h2 (by lia)) (fun i j k h1 h2 h3 => ne i j k h1 h2 (by lia))
    have o1 := h 0 1 (m + 2) (by lia) (by lia) (by lia)
    have o2 := h 0 (m + 2) (m + 3) (by lia) (by lia) (by lia)
    have o3 := h 0 1 (m + 3) (by lia) (by lia) (by lia)
    have o4 := h 0 (m + 1) (m + 2) (by lia) (by lia) (by lia)
    have o5 := h (m + 1) (m + 2) (m + 3) (by lia) (by lia) (by lia)
    have e1 : ∠ (A 1) (A 0) (A (m + 3)) = ∠ (A 1) (A 0) (A (m + 2)) + ∠ (A (m + 2)) (A 0) (A (m + 3)) := kot_vsota o1 o2 o3
    have e2 : ∠ (A (m + 3)) (A (m + 2)) (A (m + 1)) =
        ∠ (A (m + 3)) (A (m + 2)) (A 0) + ∠ (A 0) (A (m + 2)) (A (m + 1)) := by
      refine kot_vsota ?_ ?_ ?_
      · convert o2 using 1; simp [kriz]; ring
      · convert o4 using 1; simp [kriz]; ring
      · convert o5 using 1; simp [kriz]; ring
    have e3 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (A (m + 3))
      (ne 0 (m + 2) (m + 3) (by lia) (by lia) (by lia))
    rw [Finset.sum_range_succ]; rw [angle_comm (A 1) _ _, angle_comm (A 1) _ _] at e1
    rw [angle_comm (A (m + 3)) _ (A (m + 1)), angle_comm (A 0) _ (A (m + 1)), angle_comm (A (m + 3)) _ (A 0)] at e2; push_cast
    rw [show m + 1 + 2 = m + 3 by lia, show m + 1 + 1 = m + 2 by lia]
    rw [angle_comm (A (m + 2)) (A 0) (A (m + 3))] at e1; linarith

/-- Pomožno: vsota notranjih kotov konveksnega n-kotnika (n ≥ 3) je (n − 2)π.
pomozno – orodje (vsota kotov n-kotnika v radianih) -/
theorem vsota_n {n : ℕ} (hn : 3 ≤ n) {A : ℕ → ℂ} (h : Konveksen n A) : ∑ i ∈ Finset.range n, notranji n A i = (n - 2) * π := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn; have hr := razrez A m h; rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have e0 : notranji (m + 3) A 0 = ∠ (A (m + 2)) (A 0) (A 1) := by
    unfold notranji
    rw [show (0 + (m + 3) - 1) % (m + 3) = m + 2 by rw [Nat.mod_eq_of_lt] <;> lia, show (0 + 1) % (m + 3) = 1 by rw [Nat.mod_eq_of_lt]; lia]
  have e2 : notranji (m + 3) A (m + 2) = ∠ (A (m + 1)) (A (m + 2)) (A 0) := by
    unfold notranji
    rw [show (m + 2 + (m + 3) - 1) = m + 1 + (m + 3) by lia, Nat.add_mod_right, show m + 2 + 1 = m + 3 by lia, Nat.mod_self, Nat.mod_eq_of_lt (by lia)]
  have e1 : ∀ i ∈ Finset.range (m + 1), notranji (m + 3) A (i + 1) = ∠ (A i) (A (i + 1)) (A (i + 2)) := by
    intro i hi
    have := Finset.mem_range.1 hi; unfold notranji
    rw [show (i + 1 + (m + 3) - 1) = i + (m + 3) by lia, Nat.add_mod_right, Nat.mod_eq_of_lt (by lia), Nat.mod_eq_of_lt (by lia)]
  rw [Finset.sum_congr rfl e1, e0, e2]; push_cast; linarith

/-- Oglišča pravilnega n-kotnika na enotski krožnici: Aₖ = cos(2πk/n) + i sin(2πk/n). -/
noncomputable def prav (n k : ℕ) : ℂ := ⟨cos (2 * π * k / n), sin (2 * π * k / n)⟩

/-- Pomožno: tetiva enotske krožnice od kota x do x + 2p.
pomozno – orodje (razlika točk na enotski krožnici) -/
theorem tetiva_v (x p : ℝ) : (⟨cos (x + 2 * p), sin (x + 2 * p)⟩ : ℂ) - ⟨cos x, sin x⟩ = ⟨2 * sin p * -sin (x + p), 2 * sin p * cos (x + p)⟩ := by
  apply Complex.ext
  · simp only [Complex.sub_re]; rw [cos_sub_cos, show (x + 2 * p + x) / 2 = x + p by ring, show (x + 2 * p - x) / 2 = p by ring]; ring
  · simp only [Complex.sub_im]; rw [sin_sub_sin, show (x + 2 * p + x) / 2 = x + p by ring, show (x + 2 * p - x) / 2 = p by ring]

/-- Pomožno: pravilni n-kotnik je konveksen.
pomozno – orodje (konveksnost pravilnega n-kotnika) -/
theorem prav_konveksen (n : ℕ) : Konveksen n (prav n) := by
  intro i j k h1 h2 h3
  have hn : (0 : ℝ) < n := by exact_mod_cast (by lia : 0 < n)
  have c1 : (i : ℝ) < j := by exact_mod_cast h1
  have c2 : (j : ℝ) < k := by exact_mod_cast h2
  have c3 : (k : ℝ) < n := by exact_mod_cast h3
  have c0 : (0 : ℝ) ≤ i := by positivity
  set p := π * (j - i) / n with hp; set q := π * (k - j) / n with hq; have p0 : 0 < p := div_pos (mul_pos pi_pos (by linarith)) hn
  have q0 : 0 < q := div_pos (mul_pos pi_pos (by linarith)) hn
  have pq : p + q < π := by
    rw [hp, hq, ← add_div, div_lt_iff₀ hn]; nlinarith [pi_pos]
  have ej : prav n j - prav n i = ⟨2 * sin p * -sin (2 * π * i / n + p), 2 * sin p * cos (2 * π * i / n + p)⟩ := by
    rw [prav, prav, show 2 * π * (j : ℝ) / n = 2 * π * i / n + 2 * p by rw [hp]; field_simp; ring, tetiva_v]
  have ek : prav n k - prav n i = ⟨2 * sin (p + q) * -sin (2 * π * i / n + (p + q)),
      2 * sin (p + q) * cos (2 * π * i / n + (p + q))⟩ := by
    rw [prav, prav, show 2 * π * (k : ℝ) / n = 2 * π * i / n + 2 * (p + q) by rw [hp, hq]; field_simp; ring, tetiva_v]
  rw [ej, ek]; set x := 2 * π * (i : ℝ) / n; have s1 := sin_pos_of_pos_of_lt_pi p0 (by linarith)
  have s2 := sin_pos_of_pos_of_lt_pi q0 (by linarith)
  have s3 := sin_pos_of_pos_of_lt_pi (add_pos p0 q0) pq
  have e : sin q = sin (x + (p + q)) * cos (x + p) - cos (x + (p + q)) * sin (x + p) := by
    rw [← sin_sub]; congr 1; ring
  have : kriz ⟨2 * sin p * -sin (x + p), 2 * sin p * cos (x + p)⟩
      ⟨2 * sin (p + q) * -sin (x + (p + q)), 2 * sin (p + q) * cos (x + (p + q))⟩ = 4 * sin p * sin (p + q) * sin q := by
    rw [e]; simp only [kriz]; ring
  rw [this]; positivity

/-- Pomožno: vsak notranji kot pravilnega n-kotnika (n ≥ 3) je π − 2π/n.
pomozno – orodje (notranji kot pravilnega n-kotnika) -/
theorem prav_kot {n : ℕ} (hn : 3 ≤ n) (i : ℕ) : notranji n (prav n) i = π - 2 * π / n := by
  have hn0 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hper : ∀ k : ℕ, prav n (k % n) = prav n k := by
    intro k
    have hk : (k : ℝ) = n * ((k / n : ℕ) : ℝ) + ((k % n : ℕ) : ℝ) := by exact_mod_cast (Nat.div_add_mod k n).symm
    have : 2 * π * (k : ℝ) / n = 2 * π * ((k % n : ℕ) : ℝ) / n + ((k / n : ℕ) : ℝ) * (2 * π) := by
      rw [hk]; field_simp; ring
    unfold prav; rw [this, cos_add_nat_mul_two_pi, sin_add_nat_mul_two_pi]
  set p := π / n with hp; have p0 : 0 < p := by positivity
  have p1 : 2 * p ≤ π := by rw [hp, ← mul_div_assoc, div_le_iff₀ (by linarith)]; nlinarith [pi_pos]
  have sp := sin_pos_of_pos_of_lt_pi p0 (by linarith)
  set x := 2 * π * (i : ℝ) / n with hx
  have e1 : prav n (i + 1) - prav n i = ⟨2 * sin p * -sin (x + p), 2 * sin p * cos (x + p)⟩ := by
    rw [prav, prav, show 2 * π * ((i + 1 : ℕ) : ℝ) / n = x + 2 * p by rw [hp, hx]; push_cast; ring, tetiva_v]
  have e2 : prav n (i + n - 1) - prav n i = ⟨2 * sin (-p) * -sin (x + -p), 2 * sin (-p) * cos (x + -p)⟩ := by
    rw [prav, prav, show 2 * π * ((i + n - 1 : ℕ) : ℝ) / n = x + 2 * -p + 2 * π by
      rw [hp, hx, Nat.cast_sub (by lia)]; push_cast; field_simp; ring, cos_add_two_pi, sin_add_two_pi, tetiva_v]
  unfold notranji EuclideanGeometry.angle; rw [hper, hper, vsub_eq_sub, vsub_eq_sub, e1, e2, sin_neg]
  have n1 : ∀ a y : ℝ, 0 < a → ‖(⟨2 * a * -sin y, 2 * a * cos y⟩ : ℂ)‖ = 2 * a := by
    intro a y ha
    rw [Complex.norm_eq_sqrt_sq_add_sq, show (2 * a * -sin y) ^ 2 + (2 * a * cos y) ^ 2 = (2 * a) ^ 2 by
      linear_combination (2 * a) ^ 2 * sin_sq_add_cos_sq y, Real.sqrt_sq (by positivity)]
  have n2 : (⟨2 * -sin p * -sin (x + -p), 2 * -sin p * cos (x + -p)⟩ : ℂ) =
      -⟨2 * sin p * -sin (x + -p), 2 * sin p * cos (x + -p)⟩ := by
    apply Complex.ext <;> simp
  rw [n2, InnerProductGeometry.angle_neg_left]; unfold InnerProductGeometry.angle; rw [n1 _ _ sp, n1 _ _ sp]
  have hi : inner ℝ (⟨2 * sin p * -sin (x + -p), 2 * sin p * cos (x + -p)⟩ : ℂ)
      ⟨2 * sin p * -sin (x + p), 2 * sin p * cos (x + p)⟩ = 2 * sin p * (2 * sin p) * cos (2 * p) := by
    rw [show 2 * p = (x + p) - (x + -p) by ring, cos_sub]
    simp [Complex.inner]; ring
  rw [hi, mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos (by linarith) p1, hp]
  ring

/-- Graf diagonal n-kotnika: oglišči i, j sta povezani natanko tedaj, ko sta različni in nista sosednji (komplement cikla z n oglišči); število diagonal je število povezav. -/
noncomputable def steviloDiagonal (n : ℕ) : ℕ := (SimpleGraph.cycleGraph n)ᶜ.edgeSet.ncard

/-- Pomožno: iz vsakega oglišča gre n − 3 diagonal, vseh je n(n − 3)/2 (vsaka je šteta z obeh krajišč).
pomozno – orodje (štetje diagonal) -/
theorem diagonale_graf {n : ℕ} (hn : 3 ≤ n) : (∀ v, ((SimpleGraph.cycleGraph n)ᶜ.neighborSet v).ncard = n - 3) ∧ 2 * steviloDiagonal n = n * (n - 3) := by
  classical
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have hd : ∀ v, (SimpleGraph.cycleGraph (m + 3))ᶜ.degree v = m := by
    intro v
    rw [SimpleGraph.degree_compl, SimpleGraph.cycleGraph_degree_three_le, Fintype.card_fin]; lia
  constructor
  · intro v
    rw [Set.ncard_eq_toFinset_card', ← SimpleGraph.neighborFinset_def, SimpleGraph.card_neighborFinset_eq_degree, hd]; lia
  · have := SimpleGraph.sum_degrees_eq_twice_card_edges (SimpleGraph.cycleGraph (m + 3))ᶜ; unfold steviloDiagonal
    rw [Set.ncard_eq_toFinset_card', ← SimpleGraph.edgeFinset, ← this, Finset.sum_congr rfl (fun v _ => hd v)]
    simp

/-! ## 8. Večkotniki (algebra formul) -/
/-- Razlaga 8: vsota notranjih kotov (v stopinjah) konveksnega n-kotnika A₀…Aₙ₋₁ (n ≥ 3) je (n − 2)·180. Dokaz sledi lekciji: diagonale iz A₀ ga razrežejo na n − 2 trikotnikov,
katerih koti sestavijo notranje kote (`razrez`).
trditev: MAT-SS-1/trikotnik#vsota-n-kotnik
besedilo: »$$\alpha_1 + \alpha_2 + \ldots + \alpha_n = (n - 2) \cdot 180^\circ$$« -/
theorem vsota_n_kotnik {n : ℕ} (hn : 3 ≤ n) {A : ℕ → ℂ} (h : Konveksen n A) : ∑ i ∈ Finset.range n, notranji n A i * (180 / π) = (n - 2) * 180 := by
  rw [← Finset.sum_mul, vsota_n hn h]; field_simp
example := vsota_n_kotnik (n := 5) (by norm_num) (prav_konveksen 5)

/-- Razlaga 8: vsota zunanjih kotov: n·180° − (n − 2)·180° = 360°.
trditev: MAT-SS-1/trikotnik#zunanji-koti
besedilo: »$n \cdot 180^\circ - (n - 2) \cdot 180^\circ = 360^\circ$« -/
theorem zunanji_koti (n : ℝ) : n * 180 - (n - 2) * 180 = 360 := by ring

/-- Razlaga 8: število diagonal: vseh daljic med n oglišči je C(n, 2), stranic je n, zato je diagonal C(n, 2) − n = n(n − 3)/2.
trditev: MAT-SS-1/trikotnik#diagonale
besedilo: »Število diagonal je $\dfrac{n(n - 3)}{2}$.« -/
theorem diagonale (n : ℕ) : ((n.choose 2 : ℕ) : ℝ) - n = n * (n - 3) / 2 := by
  rw [Nat.cast_choose_two]; ring

/-- Razlaga 8: število diagonal n-kotnika (n ≥ 3), štetih kot neurejeni pari različnih nesosednjih oglišč, je dₙ = n(n − 3)/2; iz vsakega oglišča jih gre n − 3.
trditev: MAT-SS-1/trikotnik#d-n
besedilo: »$$d_n = \frac{n(n - 3)}{2}$$« -/
theorem d_n {n : ℕ} (hn : 3 ≤ n) : (steviloDiagonal n : ℝ) = n * (n - 3) / 2 ∧ ∀ v, ((SimpleGraph.cycleGraph n)ᶜ.neighborSet v).ncard = n - 3 := by
  obtain ⟨h1, h2⟩ := diagonale_graf hn
  refine ⟨?_, h1⟩
  have h3 : (2 : ℝ) * steviloDiagonal n = n * ((n - 3 : ℕ) : ℝ) := by exact_mod_cast h2
  rw [Nat.cast_sub hn] at h3; push_cast at h3; linarith
example := d_n (n := 6) (by norm_num)

/-- Razlaga 8: petkotnik ima 5 diagonal, šestkotnik 6·3/2 = 9 (dejansko število parov nesosednjih oglišč).
trditev: MAT-SS-1/trikotnik#diagonale-5-6
besedilo: »Petkotnik ima $5$ diagonal, šestkotnik $\dfrac{6 \cdot 3}{2} = 9$.« -/
theorem diagonale_5_6 : steviloDiagonal 5 = 5 ∧ steviloDiagonal 6 = 6 * 3 / 2 ∧ 6 * 3 / 2 = 9 := by
  have h5 := (diagonale_graf (n := 5) (by norm_num)).2
  have h6 := (diagonale_graf (n := 6) (by norm_num)).2
  exact ⟨by lia, by lia, by norm_num⟩

/-- Razlaga 8: pravilni n-kotnik (n ≠ 0): φ = (n − 2)·180/n, zunanji kot 180 − φ = 360/n.
trditev: MAT-SS-1/trikotnik#pravilni
besedilo: »Ker so koti enaki, meri notranji kot $\varphi = \dfrac{(n - 2) \cdot 180^\circ}{n}$, zunanji pa $\varphi' = \dfrac{360^\circ}{n}$.« -/
theorem pravilni (n : ℝ) (hn : n ≠ 0) : 180 - (n - 2) * 180 / n = 360 / n := by
  field_simp; ring

/-- Razlaga 8 in `RACUN`: štirikotnik 360°, petkotnik 3·180° = 540°, šestkotnik 720°; d₅ = 5, d₆ = 6·3/2 = 9; pravilni šestkotnik φ' = 360/6 = 60°, φ = (6 − 2)·180/6 = 120°.
trditev: MAT-SS-1/trikotnik#vecko-vrednosti
besedilo: »Štirikotnik ima vsoto $360^\circ$, petkotnik $3 \cdot 180^\circ = 540^\circ$, šestkotnik $720^\circ$.« -/
theorem vecko_vrednosti : (4 - 2 : ℝ) * 180 = 360 ∧ (5 - 2 : ℝ) * 180 = 3 * 180 ∧ (3 : ℝ) * 180 = 540 ∧
    (6 - 2 : ℝ) * 180 = 720 ∧ (5 : ℝ) * (5 - 3) / 2 = 5 ∧ (6 : ℝ) * (6 - 3) / 2 = 9 ∧ (6 : ℝ) * 3 / 2 = 9 ∧
    (360 : ℝ) / 6 = 60 ∧ (6 - 2 : ℝ) * 180 / 6 = 120 := by norm_num

/-! ## Rešeni primeri -/
/-- Primer 1: γ = 180 − 48 − 75 = 57, γ' = 180 − 57 = 123, preverba α + β = 48 + 75 = 123.
trditev: MAT-SS-1/trikotnik#primer1
besedilo: »Odgovor: $\gamma = 57^\circ$, zunanji kot pri $C$ je $123^\circ$.« -/
theorem primer1 : (180 : ℝ) - 48 - 75 = 57 ∧ (180 : ℝ) - 57 = 123 ∧ (48 : ℝ) + 75 = 123 := by norm_num

/-- Primer 1 (vse rešitve): iz α + β + γ = 180, α = 48, β = 75 sledi natanko γ = 57.
trditev: MAT-SS-1/trikotnik#primer1-iff
besedilo: »Notranji kot: $\gamma = 180^\circ - 48^\circ - 75^\circ = 57^\circ$.« -/
theorem primer1_iff (γ : ℝ) : 48 + 75 + γ = 180 ↔ γ = 57 := by
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 2: pri α = 48° in β = 75° je γ = 57° in zunanji kot pri C (D na podaljšku BC) 180° − 57° = 123°.
trditev: MAT-SS-1/trikotnik#primer1-zunanji
besedilo: »Zunanji kot: $\gamma' = 180^\circ - 57^\circ = 123^\circ$.« -/
theorem primer1_zunanji {A B C D : P} (hBA : B ≠ A) (h : Sbtw ℝ B C D) (hα : ∠ C A B = 48 * π / 180) (hβ : ∠ A B C = 75 * π / 180) :
    ∠ B C A = 57 * π / 180 ∧ ∠ A C D = (180 - 57) * π / 180 ∧ (180 - 57 : ℝ) = 123 := by
  have h1 := vsota_kotov (C := C) hBA; have h2 := (zunanji_kot (A := A) h).1; rw [hα, hβ] at h1; exact ⟨by linarith, by rw [h2]; linarith, by norm_num⟩

/-- Primer 1, korak 3: α + β = 48° + 75° = 123°, kar je enako zunanjemu kotu pri C.
trditev: MAT-SS-1/trikotnik#primer1-preverba
besedilo: »Preverimo z drugim izrazom: $\alpha + \beta = 48^\circ + 75^\circ = 123^\circ$, kar se ujema.« -/
theorem primer1_preverba {A B C D : P} (h : Sbtw ℝ B C D) (hα : ∠ C A B = 48 * π / 180) (hβ : ∠ A B C = 75 * π / 180) :
    ∠ C A B + ∠ A B C = (48 + 75) * π / 180 ∧ (48 + 75 : ℝ) = 123 ∧ ∠ A C D = 123 * π / 180 := by
  refine ⟨by rw [hα, hβ]; ring, by norm_num, ?_⟩
  rw [(zunanji_kot (A := A) h).2, hα, hβ]; ring

/-- Pomožno: trikotnik A = 0, B = 1, C = `oglC 48° 75°` ima kota 48° in 75°.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem prica1 : ∠ (oglC (48 * π / 180) (75 * π / 180)) 0 1 = 48 * π / 180 ∧ ∠ (0 : ℂ) 1 (oglC (48 * π / 180) (75 * π / 180)) = 75 * π / 180 ∧
    (1 : ℂ) ≠ oglC (48 * π / 180) (75 * π / 180) := by
  have h := oglC_kota (α := 48 * π / 180) (β := 75 * π / 180) (by positivity) (by positivity) (by linarith [pi_pos])
  exact ⟨h.1, h.2.1, fun e => by have := h.2.2; rw [← e] at this; simp at this⟩
example := primer1_zunanji one_ne_zero (podaljsek prica1.2.2) prica1.1 prica1.2.1
example := primer1_preverba (podaljsek prica1.2.2) prica1.1 prica1.2.1

/-- Primer 2, formula: SKS (stranici a = |BC|, b = |CA| in kot γ med njima) in vsota kotov.
trditev: MAT-SS-1/trikotnik#primer2-formula
besedilo: »Izrek SKS: trikotnika sta skladna, če se ujemata v dveh stranicah in kotu med njima. Vsota kotov: $\alpha + \beta + \gamma = 180^\circ$.« -/
theorem primer2_formula {A B C A₁ B₁ C₁ : P} (hBA : B ≠ A) (h1 : dist B C = dist B₁ C₁) (h2 : dist C A = dist C₁ A₁)
    (h : ∠ B C A = ∠ B₁ C₁ A₁) : (![A, B, C] ≅ ![A₁, B₁, C₁]) ∧ ∠ C A B + ∠ A B C + ∠ B C A = π := by
  refine ⟨?_, vsota_kotov hBA⟩
  have hc := side_angle_side h h1 h2; have := hc.dist_eq 2 0; simp only [Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons] at this
  exact side_side_side this h1 h2
example := primer2_formula (A := (0 : ℂ)) (B := 1) (C := Complex.I) (A₁ := 0) (B₁ := 1) (C₁ := Complex.I)
  one_ne_zero rfl rfl rfl

/-- Primer 2: a = |BC| = 5, b = |CA| = 7, γ = ∠BCA = 50°; f = |DE| = 5, d = |EF| = 7, ε = ∠DEF = 50°. Po SKS je △ABC ≅ △FDE (A ↔ F, B ↔ D, C ↔ E), zato je δ = ∠EDF = ∠CBA = β in φ
= ∠DFE = ∠CAB = α.
trditev: MAT-SS-1/trikotnik#primer2
besedilo: »$A \leftrightarrow F$ (nasproti obeh je stranica $5\,\text{cm}$), $B \leftrightarrow D$ (nasproti obeh $7\,\text{cm}$), $C \leftrightarrow E$. Zapišemo $\triangle ABC \cong \triangle FDE$.« -/
theorem primer2 {A B C D E F : P} (ha : dist B C = 5) (hb : dist C A = 7) (hf : dist D E = 5) (hd : dist E F = 7) (hγ : ∠ B C A = 50 * π / 180) (hε : ∠ D E F = 50 * π / 180) :
    (![B, C, A] ≅ ![D, E, F]) ∧ ∠ C B A = ∠ E D F ∧ ∠ C A B = ∠ E F D := by
  have hc := side_angle_side (hγ.trans hε.symm) (ha.trans hf.symm) (hb.trans hd.symm)
  refine ⟨hc, ?_, ?_⟩
  · simpa using angle_eq_of_congruent hc 1 0 2
  · simpa using angle_eq_of_congruent hc 1 2 0

/-- Pomožno: C = 0, B = 5, A = 7·e^{iθ} z θ = 50° v ℂ ima |BC| = 5, |CA| = 7 in ∠BCA = 50°.
pomozno – orodje (konkretne točke za izpolnljivost) -/
theorem prica2 : dist (5 : ℂ) 0 = 5 ∧ dist (0 : ℂ) (7 * Complex.exp ((50 * π / 180 : ℝ) * Complex.I)) = 7 ∧
    ∠ (5 : ℂ) 0 (7 * Complex.exp ((50 * π / 180 : ℝ) * Complex.I)) = 50 * π / 180 := by
  refine ⟨dist_c (by norm_num) (by simp), ?_, ?_⟩
  · rw [Complex.dist_eq, zero_sub, norm_neg, norm_mul, Complex.norm_exp_ofReal_mul_I]; simp
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
    rw [show (5 : ℂ) = (5 : ℝ) • (1 : ℂ) by simp, show (7 : ℂ) * Complex.exp ((50 * π / 180 : ℝ) * Complex.I) = (7 : ℝ) • Complex.exp ((50 * π / 180 : ℝ) * Complex.I) by simp,
      InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num),
      InnerProductGeometry.angle_smul_right_of_pos _ _ (by norm_num), InnerProductGeometry.angle_comm,
      Complex.angle_exp_one, toIocMod_eq_self _ |>.mpr ⟨by linarith [pi_pos], by linarith [pi_pos]⟩,
      abs_of_pos (by positivity)]

/-- Primer 2, korak 5: α ≈ 180 − 50 − 85 = 45.
trditev: MAT-SS-1/trikotnik#primer2-alfa
besedilo: »$\alpha \approx 180^\circ - 50^\circ - 85^\circ = 45^\circ$« -/
theorem primer2_alfa : (180 : ℝ) - 50 - 85 = 45 := by norm_num

/-- Primer 2, korak 2: a = 5 = f, b = 7 = d in γ = 50° = ε, zato je po SKS △ABC ≅ △FDE.
trditev: MAT-SS-1/trikotnik#primer2-skladna
besedilo: »Stranici se ujemata: $a = 5\,\text{cm} = f$ in $b = 7\,\text{cm} = d$, kota med njima pa sta enaka: $\gamma = 50^\circ = \varepsilon$. Po izreku SKS sta trikotnika skladna.« -/
theorem primer2_skladna {A B C D E F : P} (ha : dist B C = 5) (hb : dist C A = 7) (hf : dist D E = 5)
    (hd : dist E F = 7) (hγ : ∠ B C A = 50 * π / 180) (hε : ∠ D E F = 50 * π / 180) :
    dist B C = dist D E ∧ dist C A = dist E F ∧ ∠ B C A = ∠ D E F ∧ (![A, B, C] ≅ ![F, D, E]) := by
  have hc := (primer2 ha hb hf hd hγ hε).1
  refine ⟨ha.trans hf.symm, hb.trans hd.symm, hγ.trans hε.symm, ?_⟩
  have := hc.dist_eq 2 0; simp only [Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons] at this
  exact side_side_side this (ha.trans hf.symm) (hb.trans hd.symm)

/-- Pomožno: pri |BC| = 5, |CA| = 7, γ = 50° je β = ∠ABC med 84,5° in 85,5° (cos 50° iz 4c³ − 3c = cos 150°, c·cos β = 5 − 7cos 50°, c·sin β = 7sin 50°).
pomozno – orodje (β ≈ 85° iz a, b, γ) -/
theorem kot85 {A B C : P} (ha : dist B C = 5) (hb : dist C A = 7) (hγ : ∠ B C A = 50 * π / 180) : |∠ A B C - 85 * π / 180| < 1 / 2 * π / 180 := by
  set k := cos (50 * π / 180) with hk; set s := sin (50 * π / 180) with hs; have hπ := pi_pos
  have k1 : 1 / 2 < k := by
    rw [hk, ← cos_pi_div_three]; exact cos_lt_cos_of_nonneg_of_le_pi (by positivity) (by linarith) (by linarith)
  have k3 : 4 * k ^ 3 - 3 * k = -(√3 / 2) := by
    rw [hk, ← cos_three_mul, show 3 * (50 * π / 180) = π - π / 6 by ring, cos_pi_sub, cos_pi_div_six]
  have r1 : (1732 / 1000 : ℝ) < √3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have r2 : √3 < 1733 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have k5 : 642 / 1000 < k := by
    by_contra hc; nlinarith [mul_nonneg (sub_nonneg.2 (not_lt.1 hc)) (by nlinarith : (0:ℝ) ≤ 4 * (k ^ 2 + k * (642/1000) + (642/1000)^2) - 3)]
  have k6 : k < 644 / 1000 := by
    by_contra hc; nlinarith [mul_nonneg (sub_nonneg.2 (not_lt.1 hc)) (by nlinarith : (0:ℝ) ≤ 4 * (k ^ 2 + k * (644/1000) + (644/1000)^2) - 3)]
  have s0 : 0 < s := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have hks : s ^ 2 + k ^ 2 = 1 := sin_sq_add_cos_sq _; have s1 : 764 / 1000 < s := by nlinarith
  have s2 : s < 768 / 1000 := by nlinarith
  have l1 := EuclideanGeometry.law_cos B C A; have l2 := EuclideanGeometry.law_cos A B C; have l3 := EuclideanGeometry.law_sin C B A; rw [hγ, ← hk, dist_comm A C, hb, ha] at l1
  rw [dist_comm A C, hb, dist_comm C B, ha] at l2; rw [angle_comm C B A, dist_comm A C, hb, angle_comm A C B, hγ, ← hs, dist_comm B A] at l3; rw [dist_comm B A] at l1
  set β := ∠ A B C; set c := dist A B
  have c0 : 0 < c := by
    rcases (dist_nonneg (x := A) (y := B)).lt_or_eq with h | h
    · exact h
    · exfalso; have : c = 0 := h.symm
      rw [this] at l1; nlinarith
  have e1 : c * cos β = 5 - 7 * k := by nlinarith
  have e2 : c * sin β = 7 * s := by linarith
  have b0 : 0 ≤ β := EuclideanGeometry.angle_nonneg _ _ _; have b1 : β ≤ π := EuclideanGeometry.angle_le_pi _ _ _; have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have test : ∀ x : ℝ, c * sin (β - x) = 7 * s * cos x - (5 - 7 * k) * sin x := by
    intro x; rw [sin_sub]; linear_combination cos x * e2 - sin x * e1
  have cs : ∀ y : ℝ, cos (π / 2 - y) = sin y ∧ sin (π / 2 - y) = cos y := fun y => ⟨cos_pi_div_two_sub y, sin_pi_div_two_sub y⟩
  rw [abs_lt]
  constructor
  · have hy : (0 : ℝ) < 55 / 10 * π / 180 := by positivity
    have h1 := sin_gt_sub_cube hy; have h2 := cos_le_one (55 / 10 * π / 180); have h3 := test (π / 2 - 55 / 10 * π / 180); rw [(cs _).1, (cs _).2] at h3
    have hy2 : (0.0957 : ℝ) < sin (55 / 10 * π / 180) := by
      have : (55 / 10 * π / 180) ^ 3 ≤ (0.096 : ℝ) ^ 3 := by gcongr; linarith
      norm_num at this ⊢; linarith
    by_contra hc; have hn : sin (β - (π / 2 - 55 / 10 * π / 180)) ≤ 0 := sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith)
    have : c * sin (β - (π / 2 - 55 / 10 * π / 180)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos c0.le hn; rw [h3] at this; have a1 := mul_lt_mul'' s1 hy2 (by norm_num) (by norm_num)
    have a2 := mul_le_mul_of_nonneg_left h2 (by linarith : 0 ≤ 5 - 7 * k)
    linarith
  · have hy : (0 : ℝ) < 45 / 10 * π / 180 := by positivity
    have h1 := sin_lt hy; have h2 := one_sub_sq_div_two_le_cos (x := 45 / 10 * π / 180); have h3 := test (π / 2 - 45 / 10 * π / 180); rw [(cs _).1, (cs _).2] at h3
    have hs3 : 0 < sin (45 / 10 * π / 180) := sin_pos_of_pos_of_lt_pi hy (by linarith)
    have hy3 : (0.99 : ℝ) < cos (45 / 10 * π / 180) := by nlinarith
    have hy4 : sin (45 / 10 * π / 180) < 0.08 := by linarith
    by_contra hc; have hn : 0 ≤ sin (β - (π / 2 - 45 / 10 * π / 180)) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    have : 0 ≤ c * sin (β - (π / 2 - 45 / 10 * π / 180)) := mul_nonneg c0.le hn; rw [h3] at this; have a1 := mul_lt_mul'' s2 hy4 s0.le hs3.le
    have a2 := mul_lt_mul'' (by linarith : (0.492 : ℝ) < 5 - 7 * k) hy3 (by norm_num) (by norm_num)
    linarith

/-- Primer 2, korak 4: ujemajoča se kota sta enaka, δ = ∠EDF = β = ∠ABC, in oba merita (na stopinjo) 85°; vrednost sledi iz a = 5, b = 7, γ = 50°.
trditev: MAT-SS-1/trikotnik#primer2-delta
besedilo: »Ujemajoči se koti so enaki: $\delta = \beta \approx 85^\circ$.« -/
theorem primer2_delta {A B C D E F : P} (ha : dist B C = 5) (hb : dist C A = 7) (hf : dist D E = 5)
    (hd : dist E F = 7) (hγ : ∠ B C A = 50 * π / 180) (hε : ∠ D E F = 50 * π / 180) :
    ∠ E D F = ∠ A B C ∧ |∠ A B C - 85 * π / 180| < 1 / 2 * π / 180 ∧ |∠ E D F - 85 * π / 180| < 1 / 2 * π / 180 := by
  have h := (primer2 ha hb hf hd hγ hε).2.1; rw [angle_comm C B A] at h; exact ⟨h.symm, kot85 ha hb hγ, h ▸ kot85 ha hb hγ⟩
example := primer2_skladna prica2.1 prica2.2.1 prica2.1 prica2.2.1 prica2.2.2 prica2.2.2
example := primer2_delta prica2.1 prica2.2.1 prica2.1 prica2.2.1 prica2.2.2 prica2.2.2

/-- Pomožno: |TC| = ⅔·|C D| za težišče T = (A + B + C)/3 in razpolovišče D stranice AB.
pomozno – orodje (razdalja težišča od oglišča) -/
theorem TC (A B C : V) : dist ((1 / 3 : ℝ) • (A + B + C)) C = 2 / 3 * dist C (midpoint ℝ A B) := by
  rw [dist_eq_norm, (tezisce A B C).1, norm_smul, dist_comm, dist_eq_norm]; norm_num

/-- Primer 3, formule: pri pravem kotu pri C je c² = a² + b², R = c/2, S = ab/2, S = r·s in |TC| = ⅔·t_c (t_c je razdalja od C do razpolovišča AB, T = (A + B + C)/3).
trditev: MAT-SS-1/trikotnik#primer3-formula
besedilo: »$c^2 = a^2 + b^2$, $\;R = \dfrac{c}{2}$ (Talesov izrek), $\;S = \dfrac{a b}{2}$, $\;S = r \cdot s$, $\;|TC| = \dfrac{2}{3}\, t_c$« -/
theorem primer3_formula (t : Affine.Triangle ℝ V) (h : ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2) {a b c : ℝ}
    (ha : dist (t.points 1) (t.points 2) = a) (hb : dist (t.points 2) (t.points 0) = b) (hc : dist (t.points 0) (t.points 1) = c) :
    c ^ 2 = a ^ 2 + b ^ 2 ∧ t.circumradius = c / 2 ∧ t.volume = a * b / 2 ∧ t.volume = t.inradius * ((a + b + c) / 2) ∧
    dist ((1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2)) (t.points 2) = 2 / 3 * dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) := by
  subst ha hb hc
  exact ⟨((pitagora_kvadrati _ _ _).2 h).symm, R_pravokotni t h, Evklid.Generatorji.Obrazci8.pravokotni t (by rw [angle_comm]; exact h),
    (Evklid.Generatorji.Obrazci12.vcrtana t).1, TC _ _ _⟩
example := primer3_formula _ prica3.1 rfl rfl rfl

/-- Primer 3, korak 1: kateti 6 in 8 dasta hipotenuzo c = √(6² + 8²) = √100 = 10.
trditev: MAT-SS-1/trikotnik#primer3-hipotenuza
besedilo: »Hipotenuza: $c = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$.« -/
theorem primer3_hipotenuza {A B C : P} (h : ∠ A C B = π / 2) (ha : dist B C = 6) (hb : dist C A = 8) :
    dist A B = √(6 ^ 2 + 8 ^ 2) ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = √100 ∧ √(100 : ℝ) = 10 := by
  have := (pitagora_kvadrati A B C).2 h; rw [ha, hb] at this
  refine ⟨by rw [this, Real.sqrt_sq dist_nonneg], by norm_num, ?_⟩
  rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Pomožno: vse količine trikotnika s katetama 6 in 8 iz formul.
pomozno – orodje (količine trikotnika 6, 8, 10) -/
theorem kolicine3 {t : Affine.Triangle ℝ V} (h : Kateti68 t) : dist (t.points 0) (t.points 1) = 10 ∧ t.volume = 24 ∧ t.inradius = 2 ∧ t.circumradius = 5 ∧
    dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = 5 := by
  obtain ⟨h, ha, hb⟩ := h
  have hc : dist (t.points 0) (t.points 1) = 10 := by
    obtain ⟨h1, h2, h3⟩ := primer3_hipotenuza h ha hb; rw [h1, h2, h3]
  obtain ⟨-, h2, h3, h4, -⟩ := primer3_formula t h ha hb hc
  refine ⟨hc, by rw [h3]; norm_num, by linarith, by rw [h2]; norm_num, ?_⟩
  rw [(pravokotni_O t h).2.2, hc]; norm_num

/-- Primer 3, korak 2: C leži na krožnici s premerom AB (razdalja od razpolovišča AB je c/2), središče O očrtane krožnice je razpolovišče hipotenuze in R = c/2 = 5.
trditev: MAT-SS-1/trikotnik#primer3-tales
besedilo: »Po Talesovem izreku leži $C$ na krožnici s premerom $AB$, zato je središče $O$ očrtane krožnice na sredini hipotenuze: $R = \dfrac{c}{2} = 5\,\text{cm}$.« -/
theorem primer3_tales {t : Affine.Triangle ℝ V} (h : Kateti68 t) : dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = dist (t.points 0) (t.points 1) / 2 ∧
    t.circumcenter = midpoint ℝ (t.points 0) (t.points 1) ∧ t.circumradius = dist (t.points 0) (t.points 1) / 2 ∧ dist (t.points 0) (t.points 1) / 2 = 5 := by
  obtain ⟨h1, h2, h3⟩ := pravokotni_O t h.1; exact ⟨h3, h1, h2, by rw [(kolicine3 h).1]; norm_num⟩

/-- Primer 3, korak 3: ploščina S = 6·8/2 = 24, polobseg s = (6 + 8 + 10)/2 = 12.
trditev: MAT-SS-1/trikotnik#primer3-ploscina
besedilo: »Ploščina: $S = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$, polobseg $s = \dfrac{6 + 8 + 10}{2} = 12\,\text{cm}$.« -/
theorem primer3_ploscina {t : Affine.Triangle ℝ V} (h : Kateti68 t) :
    t.volume = 6 * 8 / 2 ∧ (6 * 8 / 2 : ℝ) = 24 ∧ (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
    dist (t.points 0) (t.points 1)) / 2 = (6 + 8 + 10) / 2 ∧ ((6 + 8 + 10) / 2 : ℝ) = 12 := by
  obtain ⟨h1, h2, -⟩ := kolicine3 h; exact ⟨by rw [h2]; norm_num, by norm_num, by rw [h1, h.2.1, h.2.2], by norm_num⟩

/-- Primer 3, korak 4: polmer včrtane krožnice r = S/s = 24/12 = 2.
trditev: MAT-SS-1/trikotnik#primer3-r
besedilo: »Polmer včrtane krožnice: $r = \dfrac{S}{s} = \dfrac{24}{12} = 2\,\text{cm}$.« -/
theorem primer3_r {t : Affine.Triangle ℝ V} (h : Kateti68 t) : t.inradius = t.volume / ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) +
    dist (t.points 0) (t.points 1)) / 2) ∧ t.inradius = 24 / 12 ∧ (24 / 12 : ℝ) = 2 :=
  ⟨polmer_vcrtane t, by rw [(kolicine3 h).2.2.1]; norm_num, by norm_num⟩

/-- Primer 3, korak 5: razpolovišče hipotenuze je O, zato je t_c = |CO| = R = 5.
trditev: MAT-SS-1/trikotnik#primer3-tc
besedilo: »Težiščnica $t_c$ iz oglišča $C$ vodi do sredine hipotenuze, torej do središča $O$, zato je $t_c = R = 5\,\text{cm}$.« -/
theorem primer3_tc {t : Affine.Triangle ℝ V} (h : Kateti68 t) : midpoint ℝ (t.points 0) (t.points 1) = t.circumcenter ∧
    dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = t.circumradius ∧ t.circumradius = 5 := by
  obtain ⟨-, -, -, h4, h5⟩ := kolicine3 h; exact ⟨(pravokotni_O t h.1).1.symm, by rw [h4, h5], h4⟩

/-- Primer 3, korak 6: |TC| = ⅔·5 = 10/3 ≈ 3,33 za težišče T = (A + B + C)/3.
trditev: MAT-SS-1/trikotnik#primer3-t
besedilo: »Težišče deli težiščnico v razmerju $2:1$ od oglišča: $|TC| = \dfrac{2}{3} \cdot 5\,\text{cm} = \dfrac{10}{3}\,\text{cm} \approx 3{,}33\,\text{cm}$.« -/
theorem primer3_T {t : Affine.Triangle ℝ V} (h : Kateti68 t) : dist ((1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2)) (t.points 2) = 2 / 3 * 5 ∧ (2 / 3 * 5 : ℝ) = 10 / 3 ∧
    |(10 / 3 : ℝ) - 333 / 100| < 5 / 1000 :=
  ⟨by rw [TC, (kolicine3 h).2.2.2.2], by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 3, odgovor: c = 10, R = 5, r = 2, |TC| = 10/3 ≈ 3,33.
trditev: MAT-SS-1/trikotnik#primer3-odgovor
besedilo: »Odgovor: $c = 10\,\text{cm}$, $R = 5\,\text{cm}$, $r = 2\,\text{cm}$, $|TC| = \dfrac{10}{3}\,\text{cm} \approx 3{,}33\,\text{cm}$.« -/
theorem primer3_odgovor {t : Affine.Triangle ℝ V} (h : Kateti68 t) : dist (t.points 0) (t.points 1) = 10 ∧ t.circumradius = 5 ∧ t.inradius = 2 ∧
    dist ((1 / 3 : ℝ) • (t.points 0 + t.points 1 + t.points 2)) (t.points 2) = 10 / 3 ∧ |(10 / 3 : ℝ) - 333 / 100| < 5 / 1000 := by
  obtain ⟨h1, -, h3, h4, -⟩ := kolicine3 h; obtain ⟨h5, h6, h7⟩ := primer3_T h; exact ⟨h1, h4, h3, h5.trans h6, h7⟩
example := primer3_hipotenuza prica3.1 prica3.2.1 prica3.2.2
example := primer3_tales (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3
example := primer3_ploscina (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3
example := primer3_r (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3
example := primer3_tc (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3
example := primer3_T (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3
example := primer3_odgovor (t := trik ⟨0, 8⟩ ⟨6, 0⟩ (by norm_num)) prica3

/-- Primer 3 (C = 0, A = 6, B = 8i v ℂ): c = √(6² + 8²) = √100 = 10; središče O očrtane krožnice je razpolovišče hipotenuze in R = |OC| = c/2 = 5 (pravi kot pri C, Tales); težišče
T = (A + B + C)/3 ima |TC| = ⅔·t_c = ⅔·5 = 10/3, t_c = |CO| = 5.
trditev: MAT-SS-1/trikotnik#primer3
besedilo: »Hipotenuza: $c = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$. 2. Po Talesovem izreku leži $C$ na krožnici s premerom $AB$, zato je središče $O$ očrtane krožnice na sredini hipotenuze: $R = \dfrac{c}{2} = 5\,\text{cm}$.« -/
theorem primer3 : dist (6 : ℂ) (8 * Complex.I) = √(6 ^ 2 + 8 ^ 2) ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = √100 ∧ √(100 : ℝ) = 10 ∧
    ∠ (6 : ℂ) 0 (8 * Complex.I) = π / 2 ∧ dist (0 : ℂ) (midpoint ℝ 6 (8 * Complex.I)) = 5 ∧
    dist ((1 / 3 : ℝ) • ((6 : ℂ) + 8 * Complex.I + 0)) 0 = 2 / 3 * 5 ∧ (2 / 3 : ℝ) * 5 = 10 / 3 := by
  have h100 : √(100 : ℝ) = 10 := by
    rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h25 : √(25 : ℝ) = 5 := by
    rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨?_, by norm_num, h100, ?_, ?_, ?_, by norm_num⟩
  · rw [Complex.dist_eq_re_im]; simp
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; simp [Complex.inner]
  · rw [midpoint_eq_smul_add]; exact dist_c (by norm_num) (by simp; norm_num)
  · exact dist_c (by norm_num) (by simp; norm_num)

/-- Primer 3: S = 6·8/2 = 24, s = (6 + 8 + 10)/2 = 12, r = S/s = 24/12 = 2, |TC| = 10/3 ≈ 3,33.
trditev: MAT-SS-1/trikotnik#primer3-racun
besedilo: »Ploščina: $S = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$, polobseg $s = \dfrac{6 + 8 + 10}{2} = 12\,\text{cm}$. 4. Polmer včrtane krožnice: $r = \dfrac{S}{s} = \dfrac{24}{12} = 2\,\text{cm}$.« -/
theorem primer3_racun : (6 : ℝ) * 8 / 2 = 24 ∧ ((6 : ℝ) + 8 + 10) / 2 = 12 ∧ (24 : ℝ) / 12 = 2 ∧ (10 / 2 : ℝ) = 5 ∧ |(10 / 3 : ℝ) - 333 / 100| < 5 / 1000 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 4: |4 − 7| = 3 < c < 11 = 4 + 7; 9 km je v mejah, 12 km ni.
trditev: MAT-SS-1/trikotnik#primer4
besedilo: »$7 - 4 = 3$ in $7 + 4 = 11$, zato je $3\,\text{km} < c < 11\,\text{km}$. Razdalja $9\,\text{km}$ je torej mogoča, $12\,\text{km}$ pa ne.« -/
theorem primer4 : |(4 : ℝ) - 7| = 3 ∧ (4 : ℝ) + 7 = 11 ∧ (3 < (9 : ℝ) ∧ (9 : ℝ) < 11) ∧ ¬ ((12 : ℝ) < 11) := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [abs_of_neg (by norm_num)]; norm_num

/-- Primer 5: pravilni n-kotnik z notranjim kotom 140°: 180 − 140 = 360/n natanko pri n = 9 (n > 0).
trditev: MAT-SS-1/trikotnik#primer5
besedilo: »Vsi zunanji koti so enaki in skupaj merijo $360^\circ$, zato je $n = \dfrac{360^\circ}{40^\circ} = 9$.« -/
theorem primer5 (n : ℝ) (hn : 0 < n) : 180 - 140 = 360 / n ↔ n = 9 := by
  constructor
  · intro h
    have h40 : (40 : ℝ) = 360 / n := by linarith
    field_simp at h40; linarith
  · rintro rfl; norm_num

/-- Primer 5 in `RACUN`: 180 − 140 = 40, 360/40 = 9, d₉ = 9·6/2 = 27, (9 − 2)·180 = 7·180 = 1260 = 9·140.
trditev: MAT-SS-1/trikotnik#primer5-racun
besedilo: »Odgovor: okno je pravilni devetkotnik s $27$ diagonalami, vsota notranjih kotov je $1260^\circ$.« -/
theorem primer5_racun : (180 : ℝ) - 140 = 40 ∧ (360 : ℝ) / 40 = 9 ∧ (9 : ℝ) * (9 - 3) / 2 = 27 ∧
    (9 : ℝ) * 6 / 2 = 27 ∧ (9 - 2 : ℝ) * 180 = 7 * 180 ∧ (7 : ℝ) * 180 = 1260 ∧ (9 : ℝ) * 140 = 1260 := by
  norm_num

/-- Primer 5, formule: konveksni n-kotnik (n ≥ 3) z enakimi notranjimi koti φ ima 180° − φ = 360°/n, dₙ = n(n − 3)/2 diagonal in vsoto notranjih kotov (n − 2)·180° (v radianih:
180° = π).
trditev: MAT-SS-1/trikotnik#primer5-formula
besedilo: »Zunanji kot $\varphi' = 180^\circ - \varphi = \dfrac{360^\circ}{n}$; $\;d_n = \dfrac{n(n - 3)}{2}$; vsota notranjih kotov je $(n - 2) \cdot 180^\circ$.« -/
theorem primer5_formula {n : ℕ} (hn : 3 ≤ n) {A : ℕ → ℂ} (h : Konveksen n A) {φ : ℝ} (hφ : ∀ i < n, notranji n A i = φ) :
    π - φ = 2 * π / n ∧ (steviloDiagonal n : ℝ) = n * (n - 3) / 2 ∧ ∑ i ∈ Finset.range n, notranji n A i = (n - 2) * π := by
  have hs := vsota_n hn h
  refine ⟨?_, (d_n hn).1, hs⟩
  rw [Finset.sum_congr rfl (fun i hi => hφ i (Finset.mem_range.1 hi))] at hs
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by lia : 0 < n)
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hs; rw [eq_div_iff hn0.ne']; linarith

/-- Pomožno: pravilni devetkotnik ima notranje kote 140°.
pomozno – orodje (konkretni devetkotnik za izpolnljivost) -/
theorem prica9 : ∀ i < 9, notranji 9 (prav 9) i = 140 * π / 180 := by
  intro i _; rw [prav_kot (by norm_num)]; push_cast; ring

/-- Primer 5, korak 1: zunanji kot (D na podaljšku stranice čez oglišče Aᵢ) je sokot notranjega: 180° − 140° = 40°.
trditev: MAT-SS-1/trikotnik#primer5-zunanji
besedilo: »Zunanji kot je sokot notranjega: $\varphi' = 180^\circ - 140^\circ = 40^\circ$.« -/
theorem primer5_zunanji {n : ℕ} {A : ℕ → ℂ} {i : ℕ} (hφ : notranji n A i = 140 * π / 180) {D : ℂ} (hD : Sbtw ℝ (A ((i + n - 1) % n)) (A i) D) :
    ∠ (A ((i + 1) % n)) (A i) D = π - 140 * π / 180 ∧ π - 140 * π / 180 = 40 * π / 180 ∧ (180 - 140 : ℝ) = 40 := by
  have := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi (A ((i + 1) % n)) hD.angle₁₂₃_eq_pi; unfold notranji at hφ; rw [angle_comm] at hφ
  exact ⟨by linarith, by ring, by norm_num⟩

/-- Primer 5, korak 3: devetkotnik ima d₉ = 9·6/2 = 27 diagonal (parov nesosednjih oglišč).
trditev: MAT-SS-1/trikotnik#primer5-diagonale
besedilo: »Diagonale: $d_9 = \dfrac{9 \cdot 6}{2} = 27$.« -/
theorem primer5_diagonale : steviloDiagonal 9 = 9 * 6 / 2 ∧ 9 * 6 / 2 = 27 := by
  have h := (diagonale_graf (n := 9) (by norm_num)).2
  exact ⟨by lia, by norm_num⟩

/-- Primer 5, korak 4: konveksni n-kotnik z vsemi notranjimi koti 140° ima n = 9 in vsoto notranjih kotov (9 − 2)·180° = 7·180° = 1260°.
trditev: MAT-SS-1/trikotnik#primer5-vsota
besedilo: »Vsota notranjih kotov: $(9 - 2) \cdot 180^\circ = 7 \cdot 180^\circ = 1260^\circ$.« -/
theorem primer5_vsota {n : ℕ} (hn : 3 ≤ n) {A : ℕ → ℂ} (h : Konveksen n A) (hφ : ∀ i < n, notranji n A i = 140 * π / 180) :
    n = 9 ∧ ∑ i ∈ Finset.range n, notranji n A i = (9 - 2) * π ∧ (9 - 2 : ℝ) * 180 = 7 * 180 ∧ (7 * 180 : ℝ) = 1260 := by
  obtain ⟨h1, -, h3⟩ := primer5_formula hn h hφ; have hn0 : (0 : ℝ) < n := by exact_mod_cast (by lia : 0 < n)
  have h9 : (n : ℝ) = 9 := by
    rw [eq_div_iff hn0.ne'] at h1; have : π * (n - 9) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h pi_ne_zero
    · linarith
  exact ⟨by exact_mod_cast h9, by rw [h3, h9], by norm_num, by norm_num⟩

/-- Primer 5, korak 5: devet kotov po 140° da 9·140° = 1260°, enako kot (9 − 2)·180°.
trditev: MAT-SS-1/trikotnik#primer5-preizkus
besedilo: »Preizkus: devet kotov po $140^\circ$ da $9 \cdot 140^\circ = 1260^\circ$, kar se ujema.« -/
theorem primer5_preizkus {A : ℕ → ℂ} (hφ : ∀ i < 9, notranji 9 A i = 140 * π / 180) :
    ∑ i ∈ Finset.range 9, notranji 9 A i = 9 * 140 * π / 180 ∧ (9 * 140 : ℝ) = 1260 ∧ ((9 - 2) * 180 : ℝ) = 1260 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [Finset.sum_congr rfl (fun i hi => hφ i (Finset.mem_range.1 hi))]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; push_cast; ring

/-- Pomožno: sosednji oglišči pravilnega devetkotnika sta različni.
pomozno – orodje (različni oglišči za izpolnljivost) -/
theorem prica9_ne : prav 9 ((1 + 9 - 1) % 9) ≠ prav 9 1 := by
  intro e
  have := prav_konveksen 9 0 1 2 (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at this; simp [kriz] at this
example := primer5_formula (n := 9) (by norm_num) (prav_konveksen 9) prica9
example := primer5_zunanji (n := 9) (i := 1) (prica9 1 (by norm_num)) (podaljsek prica9_ne)
example := primer5_vsota (n := 9) (by norm_num) (prav_konveksen 9) prica9
example := primer5_preizkus prica9

/-! ## Za maturo -/
/-- Naloga 1: γ' = 126°, α − β = 18°: γ = 180 − 126 = 54; α + β = 126 in α − β = 18 ⇔ α = 72, β = 54 (2α = 144).
trditev: MAT-SS-1/trikotnik#naloga1
besedilo: »Ker je $\alpha - \beta = 18^\circ$, sledi $2\alpha = 126^\circ + 18^\circ = 144^\circ$, zato $\alpha = 72^\circ$ in $\beta = 126^\circ - 72^\circ = 54^\circ$.« -/
theorem naloga1 (α β : ℝ) : (α + β = 126 ∧ α - β = 18) ↔ (α = 72 ∧ β = 54) := by
  constructor
  · rintro ⟨h1, h2⟩; have h3 : 2 * α = 126 + 18 := by linarith
    have h4 : (126 : ℝ) + 18 = 144 := by norm_num
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 1 in `RACUN`: 180 − 126 = 54, (126 + 18)/2 = 72, (126 − 18)/2 = 54, 72 + 54 + 54 = 180.
trditev: MAT-SS-1/trikotnik#naloga1-racun
besedilo: »Odgovor: $\alpha = 72^\circ$, $\beta = 54^\circ$, $\gamma = 54^\circ$« -/
theorem naloga1_racun : (180 : ℝ) - 126 = 54 ∧ ((126 : ℝ) + 18) / 2 = 72 ∧ ((126 : ℝ) - 18) / 2 = 54 ∧
    (72 : ℝ) + 54 + 54 = 180 := by norm_num

/-- Naloga 1, korak 1: zunanji kot pri C (D na podaljšku BC) meri 126°, zato je γ = 180° − 126° = 54°.
trditev: MAT-SS-1/trikotnik#naloga1-gama
besedilo: »Notranji kot pri $C$ je sokot zunanjega: $\gamma = 180^\circ - 126^\circ = 54^\circ$.« -/
theorem naloga1_gama {A B C D : P} (h : Sbtw ℝ B C D) (hγ : ∠ A C D = 126 * π / 180) : ∠ B C A = (180 - 126) * π / 180 ∧ (180 - 126 : ℝ) = 54 :=
  ⟨by have := (zunanji_kot (A := A) h).1; rw [hγ] at this; linarith, by norm_num⟩

/-- Naloga 1, korak 3: iz γ' = 126° in α − β = 18° dobljeni koti 72°, 54°, 54° so res koti trikotnika in njihova vsota je 180°.
trditev: MAT-SS-1/trikotnik#naloga1-vsota
besedilo: »Preverimo: $72^\circ + 54^\circ + 54^\circ = 180^\circ$.« -/
theorem naloga1_vsota {A B C D : P} (h : Sbtw ℝ B C D) (hγ : ∠ A C D = 126 * π / 180) (hαβ : ∠ C A B - ∠ A B C = 18 * π / 180) :
    ∠ C A B = 72 * π / 180 ∧ ∠ A B C = 54 * π / 180 ∧ ∠ B C A = 54 * π / 180 ∧ (72 + 54 + 54 : ℝ) = 180 := by
  obtain ⟨h1, h2⟩ := zunanji_kot (A := A) h; rw [hγ] at h1 h2; exact ⟨by linarith, by linarith, by linarith, by norm_num⟩

/-- Pomožno: trikotnik A = 0, B = 1, C = `oglC 72° 54°` ima zunanji kot 126° in α − β = 18°.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem prica_n1 : (1 : ℂ) ≠ oglC (72 * π / 180) (54 * π / 180) ∧ ∠ (0 : ℂ) (oglC (72 * π / 180) (54 * π / 180)) (oglC (72 * π / 180) (54 * π / 180) +
    (oglC (72 * π / 180) (54 * π / 180) - 1)) = 126 * π / 180 ∧ ∠ (oglC (72 * π / 180) (54 * π / 180)) 0 1 - ∠ (0 : ℂ) 1 (oglC (72 * π / 180) (54 * π / 180)) = 18 * π / 180 := by
  have h := oglC_kota (α := 72 * π / 180) (β := 54 * π / 180) (by positivity) (by positivity) (by linarith [pi_pos])
  have hne : (1 : ℂ) ≠ oglC (72 * π / 180) (54 * π / 180) := fun e => by have := h.2.2; rw [← e] at this; simp at this
  refine ⟨hne, ?_, by rw [h.1, h.2.1]; ring⟩
  rw [(zunanji_kot (podaljsek hne)).2, h.1, h.2.1]; ring

/-- Pomožno: trikotnik iz `prica_n1` ni izrojen in ima α > β = γ.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem prica_n1s : ¬ Collinear ℝ ({(0 : ℂ), 1, oglC (72 * π / 180) (54 * π / 180)} : Set ℂ) ∧
    ∠ (0 : ℂ) 1 (oglC (72 * π / 180) (54 * π / 180)) < ∠ (oglC (72 * π / 180) (54 * π / 180)) 0 1 ∧
    ∠ (1 : ℂ) (oglC (72 * π / 180) (54 * π / 180)) 0 < ∠ (oglC (72 * π / 180) (54 * π / 180)) 0 1 ∧
    ∠ (0 : ℂ) 1 (oglC (72 * π / 180) (54 * π / 180)) = ∠ (1 : ℂ) (oglC (72 * π / 180) (54 * π / 180)) 0 := by
  obtain ⟨h1, h2, h3, -⟩ := naloga1_vsota (podaljsek prica_n1.1) prica_n1.2.1 prica_n1.2.2
  have h := (oglC_kota (α := 72 * π / 180) (β := 54 * π / 180) (by positivity) (by positivity) (by linarith [pi_pos])).2.2
  exact ⟨nekolinearni_c (by simp) (by simp) zero_ne_one h.ne', by rw [h1, h2]; linarith [pi_pos], by rw [h1, h3]; linarith [pi_pos], h2.trans h3.symm⟩
example := naloga1_gama (podaljsek prica_n1.1) prica_n1.2.1
example := naloga1_vsota (podaljsek prica_n1.1) prica_n1.2.1 prica_n1.2.2

/-- Naloga 1 (najdaljša stranica): v trikotniku z α = ∠CAB večjim od β = ∠ABC in od γ = ∠BCA je a = |BC| večja od b = |CA| in od c = |AB|; pri β = γ je b = c.
trditev: MAT-SS-1/trikotnik#naloga1-stranice
besedilo: »Največji kot je $\alpha = 72^\circ$, zato je najdaljša stranica $a$. Ker je $\beta = \gamma$, je $b = c$« -/
theorem naloga1_stranice {A B C : P} (h : ¬ Collinear ℝ ({A, B, C} : Set P)) (hαβ : ∠ A B C < ∠ C A B) (hαγ : ∠ B C A < ∠ C A B) (hβγ : ∠ A B C = ∠ B C A) :
    dist C A < dist B C ∧ dist A B < dist B C ∧ dist C A = dist A B := by
  have hC : ¬ Collinear ℝ ({C, A, B} : Set P) := nk h (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto)
  have hB : ¬ Collinear ℝ ({B, A, C} : Set P) := nk h (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto)
  refine ⟨?_, ?_, ?_⟩
  · have := (angle_lt_iff_dist_lt hC).mp (by rw [angle_comm C B A]; exact hαβ)
    linarith [dist_comm C B]
  · have := (angle_lt_iff_dist_lt hB).mp (by rw [angle_comm B A C]; exact hαγ)
    linarith [dist_comm B A]
  · have := dist_eq_of_angle_eq_angle_of_angle_ne_pi (p₁ := A) (p₂ := B) (p₃ := C)
      (by rw [hβγ, angle_comm]) (angle_lt_pi_of_not_collinear hB).ne
    linarith [dist_comm C A]

/-- Pomožno: trikotnik A = i/2, B = −1, C = 1 v ℂ ni izrojen (kot pri B ni 0 ne π).
pomozno – orodje za primer izpolnljivosti (trikotnik i/2, −1, 1 ni izrojen) -/
theorem nekolinearni2 : ¬ Collinear ℝ ({(⟨0, 1 / 2⟩ : ℂ), -1, 1} : Set ℂ) :=
  nk (nekolinearni_c (A := -1) (B := 1) (C := ⟨0, 1 / 2⟩) (by simp) (by simp) (by intro e; have := congrArg Complex.re e; norm_num at this) (by norm_num))
    (by ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto)

/-- Pomožno: √24 je med 4,898979 in 4,898980.
pomozno – orodje (meje za √24) -/
theorem sqrt24_meje : (4898979 / 1000000 : ℝ) < √24 ∧ √24 < 4898980 / 1000000 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Naloga 2 (A = −5, B = 5, C = √24·i, D = 0 v ℂ): |AB| = 10, |AC| = |BC| = 7, D je razpolovišče AB, kot pri D je pravi in v_c = |DC| = √(7² − 5²) = √24.
trditev: MAT-SS-1/trikotnik#naloga2-trikotnik
besedilo: »$v_c = |DC| = \sqrt{7^2 - 5^2}\,\text{cm} = \sqrt{24}\,\text{cm}« -/
theorem naloga2_trikotnik : dist (-5 : ℂ) 5 = 10 ∧ dist (-5 : ℂ) (√24 * Complex.I) = 7 ∧ dist (5 : ℂ) (√24 * Complex.I) = 7 ∧
    midpoint ℝ (-5 : ℂ) 5 = 0 ∧ ∠ (-5 : ℂ) 0 (√24 * Complex.I) = π / 2 ∧ dist (0 : ℂ) (√24 * Complex.I) = √(7 ^ 2 - 5 ^ 2) ∧ √((7 : ℝ) ^ 2 - 5 ^ 2) = √24 := by
  have h24 : (√24 : ℝ) ^ 2 = 24 := Real.sq_sqrt (by norm_num)
  refine ⟨dist_c (by norm_num) (by simp; norm_num), dist_c (by norm_num) (by simp; norm_num), dist_c (by norm_num) (by simp; norm_num), ?_, ?_, ?_, by norm_num⟩
  · rw [midpoint_eq_smul_add]; norm_num
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; simp [Complex.inner]
  · exact dist_c (Real.sqrt_nonneg _) (by simp; rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Naloga 2 a), c), d) in `RACUN`: v_c = √24 ≈ 4,899 ≈ 4,90; S = 10·√24/2 = 5√24 ≈ 24,495 ≈ 24,49; s = (10 + 7 + 7)/2 = 12; r = 5√24/12 ≈ 2,041 ≈ 2,04; t_c = v_c in |TC| = ⅔√24 ≈
3,266 ≈ 3,27.
trditev: MAT-SS-1/trikotnik#naloga2-racun
besedilo: »Polobseg: $s = \dfrac{10 + 7 + 7}{2}\,\text{cm} = 12\,\text{cm}$. 8. c) $r = \dfrac{S}{s} = \dfrac{5\sqrt{24}}{12}\,\text{cm} \approx 2{,}041\,\text{cm} \approx 2{,}04\,\text{cm}$. 9. d) Težiščnica $t_c$ gre od $C$ do razpolovišča $D$, torej sovpada z višino: $t_c = v_c = \sqrt{24}\,\text{cm}$. 10. d) Težišče deli težiščnico v razmerju $2:1$ od oglišča: $|TC| = \dfrac{2}{3}\sqrt{24}\,\text{cm} \approx 3{,}266\,\text{cm} \approx 3{,}27\,\text{cm}$.« -/
theorem naloga2_racun : |√24 - 4899 / 1000| < 5 / 10000 ∧ |√24 - 490 / 100| < 5 / 1000 ∧
    10 * √24 / 2 = 5 * √24 ∧ |5 * √24 - 24495 / 1000| < 5 / 10000 ∧ |5 * √24 - 2449 / 100| < 5 / 1000 ∧
    ((10 : ℝ) + 7 + 7) / 2 = 12 ∧ |5 * √24 / 12 - 2041 / 1000| < 5 / 10000 ∧ |5 * √24 / 12 - 204 / 100| < 5 / 1000 ∧
    |2 * √24 / 3 - 3266 / 1000| < 5 / 10000 ∧ |2 * √24 / 3 - 327 / 100| < 5 / 1000 := by
  obtain ⟨l, u⟩ := sqrt24_meje
  refine ⟨?_, ?_, by ring, ?_, ?_, by norm_num, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Trikotnik iz Naloge 2: c = |AB| = 10, a = |BC| = 7, b = |CA| = 7. -/
def Kraka7 (A B C : P) : Prop := dist A B = 10 ∧ dist B C = 7 ∧ dist C A = 7

/-- Naloga 2, korak 1: pri |BC| = |CA| = 7 in |AB| = 10 je CD (D razpolovišče AB) pravokotna na AB (višina), trikotnik ADC ima pravi kot pri D, hipotenuzo 7 in kateto |AD| = 5
(druga kateta je √24).
trditev: MAT-SS-1/trikotnik#naloga2-visina
besedilo: »a) V enakokrakem trikotniku pade višina iz vrha $C$ v razpolovišče $D$ osnovnice. Trikotnik $ADC$ je pravokoten s pravim kotom pri $D$, s hipotenuzo $b = 7\,\text{cm}$ in kateto $|AD| = 5\,\text{cm}$.« -/
theorem naloga2_visina {A B C : V} (h : Kraka7 A B C) : inner ℝ (C - midpoint ℝ A B) (B - A) = 0 ∧ ∠ A (midpoint ℝ A B) C = π / 2 ∧ dist A C = 7 ∧
    dist A (midpoint ℝ A B) = 5 ∧ dist C (midpoint ℝ A B) = √24 := by
  obtain ⟨hc, ha, hb⟩ := h; have hD : dist A (midpoint ℝ A B) = 5 := by rw [dist_left_midpoint, hc]; norm_num
  have h1 := EuclideanGeometry.dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq C A B; rw [hc, hb, dist_comm C B, ha] at h1
  have h2 : dist C (midpoint ℝ A B) ^ 2 = 24 := by linarith
  have h3 : dist C (midpoint ℝ A B) = √24 := by rw [← h2, Real.sqrt_sq dist_nonneg]
  refine ⟨?_, ?_, by rw [dist_comm, hb], hD, h3⟩
  · have e1 : ‖B - C‖ ^ 2 = ‖C - A‖ ^ 2 := by rw [← dist_eq_norm, ← dist_eq_norm, ha, hb]
    rw [show C - midpoint ℝ A B = (1 / 2 : ℝ) • ((C - A) - (B - C)) by rw [midpoint_eq_smul_add, invOf_eq_inv]; module,
      show B - A = (C - A) + (B - C) by abel, inner_smul_left, inner_sub_left, inner_add_right, inner_add_right,
      real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, real_inner_comm (C - A) (B - C), e1]
    simp; ring
  · rw [← pitagora A C (midpoint ℝ A B), hD, dist_comm A C, hb]; nlinarith

/-- Pomožno: količine trikotnika 7, 7, 10: S = 5√24, višina na AB je √24, r = 5√24/12.
pomozno – orodje (količine trikotnika 7, 7, 10) -/
theorem kolicine7 {t : Affine.Triangle ℝ V} (h : Kraka7 (t.points 0) (t.points 1) (t.points 2)) : t.volume = 5 * √24 ∧ t.height 2 = √24 ∧ t.inradius = 5 * √24 / 12 := by
  obtain ⟨hc, ha, hb⟩ := h; have h := Evklid.Generatorji.Obrazci8.heron t; simp only [ha, hb, hc] at h
  have h1 : t.volume = 5 * √24 := by
    rw [h, show ((7 : ℝ) + 7 + 10) / 2 * ((7 + 7 + 10) / 2 - 7) * ((7 + 7 + 10) / 2 - 7) * ((7 + 7 + 10) / 2 - 10) =
      5 ^ 2 * 24 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have h2 := (Evklid.Generatorji.Obrazci8.ploscina_visina t).2.1; rw [hc, h1] at h2; have h3 := polmer_vcrtane t; rw [ha, hb, hc, h1] at h3
  exact ⟨h1, by linarith, by rw [h3]; norm_num⟩

/-- Naloga 2, korak 3: S = c·v_c/2 = 10·√24/2 = 5√24 ≈ 24,495 ≈ 24,49 (v_c = `height 2`).
trditev: MAT-SS-1/trikotnik#naloga2-ploscina
besedilo: »a) $S = \dfrac{c \cdot v_c}{2} = \dfrac{10 \cdot \sqrt{24}}{2}\,\text{cm}^2 = 5\sqrt{24}\,\text{cm}^2 \approx 24{,}495\,\text{cm}^2 \approx 24{,}49\,\text{cm}^2$.« -/
theorem naloga2_ploscina {t : Affine.Triangle ℝ V} (h : Kraka7 (t.points 0) (t.points 1) (t.points 2)) :
    t.volume = dist (t.points 0) (t.points 1) * t.height 2 / 2 ∧ t.volume = 10 * √24 / 2 ∧ 10 * √24 / 2 = 5 * √24 ∧
    |5 * √24 - 24495 / 1000| < 5 / 10000 ∧ |5 * √24 - 2449 / 100| < 5 / 1000 := by
  obtain ⟨h1, h2, -⟩ := kolicine7 h; obtain ⟨-, -, h3, h4, h5, -⟩ := naloga2_racun; exact ⟨(Evklid.Generatorji.Obrazci8.ploscina_visina t).2.1, by rw [h1, h3], h3, h4, h5⟩

/-- Naloga 2, korak 4: v trikotniku ADC s pravim kotom pri D je |AD| = 5 > |DC| ≈ 4,90, zato je ∠ACD > ∠CAD; skupaj merita 90°, zato je ∠ACD > 45°.
trditev: MAT-SS-1/trikotnik#naloga2-koti
besedilo: »b) V pravokotnem trikotniku $ADC$ je $|AD| = 5\,\text{cm} > |DC| \approx 4{,}90\,\text{cm}$. Nasproti večje stranice leži večji kot, zato je $\angle ACD > \angle CAD$. Kota skupaj merita $90^\circ$, zato je $\angle ACD > 45^\circ$.« -/
theorem naloga2_koti {A B C : V} (h : Kraka7 A B C) : dist A (midpoint ℝ A B) = 5 ∧ dist C (midpoint ℝ A B) < 5 ∧ |dist C (midpoint ℝ A B) - 490 / 100| < 5 / 1000 ∧
    ∠ C A (midpoint ℝ A B) < ∠ A C (midpoint ℝ A B) ∧ ∠ A C (midpoint ℝ A B) + ∠ C A (midpoint ℝ A B) = π / 2 ∧ π / 4 < ∠ A C (midpoint ℝ A B) := by
  obtain ⟨-, h2, -, h4, h5⟩ := naloga2_visina h; set D := midpoint ℝ A B; have u : √(24 : ℝ) < 5 := by linarith [sqrt24_meje.2]
  have hAD : A ≠ D := by intro e; rw [← e, dist_self] at h4; norm_num at h4
  have hCD : C ≠ D := by
    intro e; rw [← e, dist_self] at h5
    have : (0 : ℝ) < √24 := Real.sqrt_pos.2 (by norm_num)
    linarith
  have hn : ¬ Collinear ℝ ({D, C, A} : Set V) := by
    intro hh
    have hh' : Collinear ℝ ({A, D, C} : Set V) := by
      convert hh using 1; ext; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
    rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hh' with h | h | h | h
    · exact hAD h
    · exact hCD h
    · rw [h2] at h; linarith [pi_pos]
    · rw [h2] at h; linarith [pi_pos]
  have h6 := (angle_lt_iff_dist_lt hn).mpr (by rw [dist_comm D C, dist_comm D A, h4, h5]; exact u)
  rw [angle_comm D A C, angle_comm D C A] at h6; have h7 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C hAD.symm; rw [h2, angle_comm D C A] at h7
  exact ⟨h4, by rw [h5]; exact u, by rw [h5]; exact naloga2_racun.2.1, h6, by linarith, by linarith⟩

/-- Naloga 2, korak 7: polobseg trikotnika s stranicami 10, 7, 7 je (10 + 7 + 7)/2 = 12.
trditev: MAT-SS-1/trikotnik#naloga2-polobseg
besedilo: »c) Polobseg: $s = \dfrac{10 + 7 + 7}{2}\,\text{cm} = 12\,\text{cm}$.« -/
theorem naloga2_polobseg {A B C : P} (h : Kraka7 A B C) : (dist A B + dist B C + dist C A) / 2 = (10 + 7 + 7) / 2 ∧ ((10 + 7 + 7) / 2 : ℝ) = 12 :=
  ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Naloga 2, korak 8: r = S/s = 5√24/12 ≈ 2,041 ≈ 2,04.
trditev: MAT-SS-1/trikotnik#naloga2-r
besedilo: »c) $r = \dfrac{S}{s} = \dfrac{5\sqrt{24}}{12}\,\text{cm} \approx 2{,}041\,\text{cm} \approx 2{,}04\,\text{cm}$.« -/
theorem naloga2_r {t : Affine.Triangle ℝ V} (h : Kraka7 (t.points 0) (t.points 1) (t.points 2)) :
    t.inradius = t.volume / ((dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2) ∧ t.inradius = 5 * √24 / 12 ∧
    |5 * √24 / 12 - 2041 / 1000| < 5 / 10000 ∧ |5 * √24 / 12 - 204 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, -, -, -, h1, h2, -⟩ := naloga2_racun; exact ⟨polmer_vcrtane t, (kolicine7 h).2.2, h1, h2⟩

/-- Naloga 2, korak 9: težiščnica t_c = |CD| (D razpolovišče AB) je pravokotna na AB in enaka višini v_c = √24.
trditev: MAT-SS-1/trikotnik#naloga2-tc
besedilo: »d) Težiščnica $t_c$ gre od $C$ do razpolovišča $D$, torej sovpada z višino: $t_c = v_c = \sqrt{24}\,\text{cm}$.« -/
theorem naloga2_tc {t : Affine.Triangle ℝ V} (h : Kraka7 (t.points 0) (t.points 1) (t.points 2)) :
    inner ℝ (t.points 2 - midpoint ℝ (t.points 0) (t.points 1)) (t.points 1 - t.points 0) = 0 ∧
    dist (t.points 2) (midpoint ℝ (t.points 0) (t.points 1)) = t.height 2 ∧ t.height 2 = √24 := by
  obtain ⟨h1, -, -, -, h5⟩ := naloga2_visina h; have h6 := (kolicine7 h).2.1; exact ⟨h1, h5.trans h6.symm, h6⟩

/-- Naloga 2, korak 10: |TC| = ⅔·√24 ≈ 3,266 ≈ 3,27 za težišče T = (A + B + C)/3.
trditev: MAT-SS-1/trikotnik#naloga2-t
besedilo: »d) Težišče deli težiščnico v razmerju $2:1$ od oglišča: $|TC| = \dfrac{2}{3}\sqrt{24}\,\text{cm} \approx 3{,}266\,\text{cm} \approx 3{,}27\,\text{cm}$.« -/
theorem naloga2_T {A B C : V} (h : Kraka7 A B C) : dist ((1 / 3 : ℝ) • (A + B + C)) C = 2 / 3 * √24 ∧ |2 / 3 * √24 - 3266 / 1000| < 5 / 10000 ∧
    |2 / 3 * √24 - 327 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, -, -, -, -, -, h1, h2⟩ := naloga2_racun; rw [show 2 * √24 / 3 = 2 / 3 * √24 by ring] at h1 h2
  exact ⟨by rw [TC, (naloga2_visina h).2.2.2.2], h1, h2⟩

/-- Pomožno: determinanta trikotnika −5 − √24·i, 5 − √24·i, 0 ni 0.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem det7 : (⟨-5, -√24⟩ : ℂ).re * (⟨5, -√24⟩ : ℂ).im - (⟨-5, -√24⟩ : ℂ).im * (⟨5, -√24⟩ : ℂ).re ≠ 0 := by
  have : (0 : ℝ) < √24 := Real.sqrt_pos.2 (by norm_num)
  show (-5) * -√24 - -√24 * 5 ≠ 0
  nlinarith

/-- Pomožno: trikotnik −5 − √24·i, 5 − √24·i, 0 ima stranice 10, 7, 7.
pomozno – orodje (konkretni trikotnik za izpolnljivost) -/
theorem prica7 : Kraka7 ((trik _ _ det7).points 0) ((trik _ _ det7).points 1) ((trik _ _ det7).points 2) := by
  have h24 : (√24 : ℝ) ^ 2 = 24 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · show dist (⟨-5, -√24⟩ : ℂ) ⟨5, -√24⟩ = 10
    exact dist_c (by norm_num) (by norm_num)
  · show dist (⟨5, -√24⟩ : ℂ) 0 = 7
    exact dist_c (by norm_num) (by simp; norm_num)
  · show dist (0 : ℂ) ⟨-5, -√24⟩ = 7
    exact dist_c (by norm_num) (by simp; norm_num)
example := naloga2_visina prica7
example := naloga2_ploscina (t := trik _ _ det7) prica7
example := naloga2_koti prica7
example := naloga2_polobseg prica7
example := naloga2_r (t := trik _ _ det7) prica7
example := naloga2_tc (t := trik _ _ det7) prica7
example := naloga2_T prica7

/-- Naloga 2 b): kot γ = ∠ACB pri vrhu C = √24·i je top (⟪A − C, B − C⟫ = −25 + 24 = −1 < 0).
trditev: MAT-SS-1/trikotnik#naloga2-top
besedilo: »$\gamma = 2 \cdot \angle ACD > 90^\circ$: kot $\gamma$ je top.« -/
theorem naloga2_top : π / 2 < ∠ (-5 : ℂ) (√24 * Complex.I) 5 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_neg_iff_pi_div_two_lt_angle]; have h24 : (√24 : ℝ) ^ 2 = 24 := Real.sq_sqrt (by norm_num)
  simp [Complex.inner]; nlinarith [h24]

/-- Naloga 2 b): središče O očrtane krožnice (|OA| = |OB| = |OC|) leži pod osnovnico AB (Im O < 0), trikotnik pa v zgornji polravnini (vse točke konveksne ogrinjače A, B, C imajo
Im ≥ 0), zato je O zunaj trikotnika.
trditev: MAT-SS-1/trikotnik#naloga2-o-zunaj
besedilo: »Trikotnik je topokoten, zato središče $O$ očrtane krožnice leži zunaj trikotnika (onkraj osnovnice $AB$).« -/
theorem naloga2_O_zunaj (O : ℂ) (h1 : dist O (-5) = dist O 5) (h2 : dist O 5 = dist O (√24 * Complex.I)) :
    O.im < 0 ∧ O ∉ convexHull ℝ ({(-5 : ℂ), 5, √24 * Complex.I} : Set ℂ) := by
  have h24 : (√24 : ℝ) ^ 2 = 24 := Real.sq_sqrt (by norm_num)
  have hpos : 0 < √(24 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  have e1 := congrArg (· ^ 2) h1; have e2 := congrArg (· ^ 2) h2; simp only [dist_c_sq] at e1 e2; simp at e1 e2; have hre : O.re = 0 := by nlinarith
  have him : O.im * (2 * √24) = -1 := by rw [hre] at e2; nlinarith
  have hneg : O.im < 0 := by nlinarith
  refine ⟨hneg, fun hO => ?_⟩
  have hsub : convexHull ℝ ({(-5 : ℂ), 5, √24 * Complex.I} : Set ℂ) ⊆ {z : ℂ | 0 ≤ z.im} := by
    apply convexHull_min _ (convex_halfSpace_im_ge 0)
    intro z hz
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hz; rcases hz with rfl | rfl | rfl <;> simp [hpos.le]
  have := hsub hO; simp at this; linarith

/-- Pomožno: O = −i/(2√24) je enako oddaljen od −5, 5 in √24·i.
pomozno – orodje (konkretne točke za izpolnljivost) -/
theorem prica_O : dist ((-(1 / (2 * √24)) : ℝ) * Complex.I) (-5) = dist ((-(1 / (2 * √24)) : ℝ) * Complex.I) 5 ∧
    dist ((-(1 / (2 * √24)) : ℝ) * Complex.I) 5 = dist ((-(1 / (2 * √24)) : ℝ) * Complex.I) (√24 * Complex.I) := by
  have h24 : (√24 : ℝ) ^ 2 = 24 := Real.sq_sqrt (by norm_num)
  have hpos : 0 < √(24 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  have hne : (√24 : ℝ) ≠ 0 := hpos.ne'
  refine ⟨?_, ?_⟩ <;> rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im] <;> simp
  congr 1
  field_simp; nlinarith [h24]

/-- Ustno vprašanje 1 (dokaz z vzporednico): E = C + (A − B) in F = C + (B − A) ležita na vzporednici k AB skozi C, na nasprotnih straneh C; izmenična kota sta ∠ECA = α in ∠FCB =
β, skupaj z γ tvorijo iztegnjeni kot, zato je α + β + γ = π; zunanji kot pri C (D na podaljšku BC) je π − γ = α + β.
trditev: MAT-SS-1/trikotnik#ustno1
besedilo: »Skozi oglišče $C$ potegnemo vzporednico stranici $AB$. Ob kotu $\gamma$ nastaneta pri $C$ še dva kota, ki sta kot izmenična kota ob vzporednicah enaka kotoma $\alpha$ in $\beta$. Ti trije koti skupaj tvorijo iztegnjeni kot, zato je $\alpha + \beta + \gamma = 180^\circ$. Zunanji kot pri $C$ je sokot notranjega kota, $\gamma' = 180^\circ - \gamma$. Iz vsote kotov sledi $\gamma' = \alpha + \beta$, torej je zunanji kot enak vsoti nenaležnih notranjih kotov.« -/
theorem ustno1 {A B C D : V} (hAB : A ≠ B) (hD : Sbtw ℝ B C D) : ∠ (C + (A - B)) C A = ∠ C A B ∧ ∠ (C + (B - A)) C B = ∠ A B C ∧ ∠ (C + (A - B)) C (C + (B - A)) = π ∧
    ∠ (C + (A - B)) C A + ∠ B C A + ∠ (C + (B - A)) C B = π ∧ ∠ C A B + ∠ A B C + ∠ B C A = π ∧ ∠ A C D = π - ∠ B C A ∧ ∠ A C D = ∠ C A B + ∠ A B C := by
  have e1 : ∠ (C + (A - B)) C A = ∠ C A B := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]; rw [← neg_sub B A, ← neg_sub C A, InnerProductGeometry.angle_neg_neg, InnerProductGeometry.angle_comm]
  have e2 : ∠ (C + (B - A)) C B = ∠ A B C := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]; rw [← neg_sub A B, ← neg_sub C B, InnerProductGeometry.angle_neg_neg]
  have h := vsota_kotov (C := C) hAB.symm; obtain ⟨h1, h2⟩ := zunanji_kot (A := A) hD
  refine ⟨e1, e2, ?_, by rw [e1, e2]; linarith, h, h1, h2⟩
  simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]; rw [← neg_sub A B]; exact InnerProductGeometry.angle_self_neg_of_ne_zero (sub_ne_zero.2 hAB)
example := ustno1 (A := (0 : ℂ)) (B := 1) (C := Complex.I) zero_ne_one
  (podaljsek (by intro e; simpa using congrArg Complex.im e))

/-! ## Preveri se
Preveri se 5 (središče očrtane krožnice kot presečišče simetral stranic) pokrivata `simetrale_stranic` in
`obstoj_O`. -/

/-- Pogoj obstoja trikotnika s stranicami a, b, c. -/
def obstaja (a b c : ℝ) : Prop := a < b + c ∧ b < a + c ∧ c < a + b

/-- Preveri se 1: trikotnik obstaja za 5, 6, 10, ne pa za 4, 5, 10 (10 > 9) in ne za 3, 4, 7 (3 + 4 = 7).
trditev: MAT-SS-1/trikotnik#kviz1
besedilo: »Najdaljša stranica je $10$, vsota drugih dveh je $11 > 10$, zato trikotnik obstaja.« -/
theorem kviz1 : obstaja 5 6 10 ∧ ¬ obstaja 4 5 10 ∧ ¬ obstaja 3 4 7 ∧ (3 : ℝ) + 4 = 7 := by
  unfold obstaja; norm_num

/-- Preveri se 2: težišče je ⅔·8 = 16/3 ≈ 5,3 cm od oglišča (ne 4 = ½·8 in ne ⅓·8 ≈ 2,7).
trditev: MAT-SS-1/trikotnik#kviz2
besedilo: »Od oglišča do težišča sta dve tretjini težiščnice: $\dfrac{2}{3} \cdot 8 \approx 5{,}3\,\text{cm}$.« -/
theorem kviz2 : |(2 / 3 : ℝ) * 8 - 53 / 10| < 5 / 100 ∧ (1 / 2 : ℝ) * 8 ≠ 2 / 3 * 8 ∧ |(1 / 3 : ℝ) * 8 - 27 / 10| < 5 / 100 := by
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- Preveri se 6 in `RACUN`: osemkotnik ima d₈ = 8·5/2 = 20 diagonal; 8·5 = 40 (dvojno štetje), C(8, 2) = 28 vseh daljic, 8 − 3 = 5 iz enega oglišča.
trditev: MAT-SS-1/trikotnik#kviz6
besedilo: »Iz vsakega oglišča gre $8 - 3 = 5$ diagonal, vseh skupaj je $d_8 = \dfrac{8 \cdot 5}{2} = 20$.« -/
theorem kviz6 : (8 : ℝ) * (8 - 3) / 2 = 20 ∧ (8 : ℝ) * 5 = 40 ∧ Nat.choose 8 2 = 28 ∧ Nat.choose 8 2 - 8 = 20 ∧ 8 - 3 = 5 := by
  refine ⟨by norm_num, by norm_num, by decide, by decide, by norm_num⟩

/-! ## Primeri izpolnjivosti -/
example := vsota_kotov (A := (0 : ℂ)) (B := 1) (C := Complex.I) one_ne_zero
example := zunanji_kot (A := (0 : ℂ)) (podaljsek (B := 1) (C := Complex.I)
  (by intro e; simpa using congrArg Complex.im e))
example := vecja_stranica_vecji_kot nekolinearni
example := enakokraki (A := (0 : ℂ)) (B := 1) (C := Complex.I) (by simp)
example := enakostranicni prica_es.1 prica_es.2.1 prica_es.2.2
example := trikotniska_neenakost nekolinearni
example := meje_tretje nekolinearni
example := enakost_kolinearne (A := (0 : ℂ)) (B := 2) (C := 1) (by simp [Complex.dist_eq]; norm_num)
example := sss (A := (0 : ℂ)) (B := 1) (C := Complex.I) (A₁ := 0) (B₁ := 1) (C₁ := -Complex.I) rfl
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp) (by simp)
example := sks (A := (0 : ℂ)) (B := 1) (C := Complex.I) (A₁ := 0) (B₁ := 1) (C₁ := Complex.I) rfl rfl rfl
example := ksk (A₁ := (0 : ℂ)) (B₁ := 1) (C₁ := Complex.I) nekolinearni rfl rfl rfl
example := ssk (A := (0 : ℂ)) (B := 1) (C := Complex.I) (A₁ := 0) (B₁ := 1) (C₁ := Complex.I) prica_ssk.2.1
  prica_ssk.2.1 rfl rfl rfl prica_ssk.2.2
example := kkk_ne (0 : ℂ) 1 Complex.I (r := 2) (by norm_num) (by norm_num) zero_ne_one
example := simetrale_stranic prica_sim.1 prica_sim.2
example := obstoj_O (affineIndependent_iff_not_collinear_set.mpr nekolinearni)
example := visine (1 : ℂ) Complex.I 0 0 (by simp [Complex.inner]) (by simp [Complex.inner])
example := visinska_v_pravem_kotu (1 : ℂ) Complex.I 0 (by simp [Complex.inner])
example := vcrtana 6 8 10 2 (by norm_num)
example := pravilni 6 (by norm_num)
example := primer2 prica2.1 prica2.2.1 prica2.1 prica2.2.1 prica2.2.2 prica2.2.2
example := primer5 9 (by norm_num)
example := naloga1_stranice prica_n1s.1 prica_n1s.2.1 prica_n1s.2.2.1 prica_n1s.2.2.2
example := naloga2_O_zunaj _ prica_O.1 prica_O.2

end Evklid.Lekcije.MAT_SS_1.Trikotnik
