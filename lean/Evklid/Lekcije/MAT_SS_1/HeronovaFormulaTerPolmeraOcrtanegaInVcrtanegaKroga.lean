/-
vir: content/lessons/MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga.md
sha256: 95de273c095b408307b0ffb861d4f61153f4431880322c8f5130377683763176
Model: `pol a b c = (a + b + c)/2` je polobseg, `heron a b c = √(s(s − a)(s − b)(s − c))`. Trikotnik je
`Affine.Triangle ℝ P` z oglišči A, B, C = `t.points 0, 1, 2`; `Stranice t a b c` pomeni |BC| = a, |CA| = b, |AB| = c.
S je Mathlibova ploščina `volume`, r `inradius` (I = `incenter`), R `circumradius` (O = `circumcenter`), višina iz C je
`height 2`; splošne formule so iz `Generatorji/Obrazci8` in `Obrazci12`. Trikotnik s stranicami a, b, c za izpolnljivost
je `trikS a b c` v ℂ. Starejši trditvi `heronova_formula` in `ocrtana` sta v ravnini ℂ z A = 0, B = c > 0, C = x + yi in
S = c·|y|/2. Decimalna števila so točna; »≈ a« na k decimalk je |vrednost − a| < ½·10⁻ᵏ, tudi pri vmesnih približkih.
Merilo 1 : 1000 je množenje dolžin s 1000. Lean: √ negativnega je 0 in x/0 = 0, zato je trditev »pod korenom je
negativno število, ploščine ni« zapisana kot »ne obstaja realni S z S² = s(s − a)(s − b)(s − c)«. Lega O je izpeljana
iz težnostnih koordinat (`O_lega`): zunaj = ni v `closedInterior`, znotraj = v `interior`.
Ni v Leanu: zgodba (Maja, reševalci, Egipt, Heron), risbe in simulacija; razrez trikotnika na tri dele z oglišči v I kot
razrez množic (dokazani sta vsota ploščin ar/2 + br/2 + cr/2 = S in enaka oddaljenost I od nosilk stranic); I = (1, 1)
pri 3, 4, 5 (opis risbe); da je včrtani krog največji v trikotniku (uporabljen je kot dejstvo); da pri 8 gre za
prostornino teles (kviz 2); definicija polobsega, vprašanja, ponujeni odgovori, razvrščanje korakov in točkovanje (opis).
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8
public import Evklid.Generatorji.Obrazci12

public section

namespace Evklid.Lekcije.MAT_SS_1.HeronovaFormulaTerPolmeraOcrtanegaInVcrtanegaKroga

open Real EuclideanGeometry

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Polobseg s = (a + b + c)/2. -/
noncomputable def pol (a b c : ℝ) : ℝ := (a + b + c) / 2

/-- Heronova formula: √(s(s − a)(s − b)(s − c)). -/
noncomputable def heron (a b c : ℝ) : ℝ :=
  √(pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c))

/-- Pomožno: kvadrat razdalje v ℂ iz koordinat.
pomozno – orodje: kvadrat razdalje v ℂ iz koordinat -/
theorem dist_c_sq (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]

/-- Pomožno: produkt pod korenom, izražen s kvadrati stranic: 16·s(s − a)(s − b)(s − c) =
2a²b² + 2a²c² + 2b²c² − a⁴ − b⁴ − c⁴.
pomozno – orodje: produkt pod korenom, izražen s kvadrati stranic -/
theorem produkt (a b c : ℝ) : pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c) =
    (2 * a ^ 2 * b ^ 2 + 2 * a ^ 2 * c ^ 2 + 2 * b ^ 2 * c ^ 2 - (a ^ 2) ^ 2 - (b ^ 2) ^ 2 - c ^ 4) / 16 := by
  unfold pol; ring

/-- Pomožno: √(k²) = k za k ≥ 0.
pomozno – orodje: √(k²) = k za k ≥ 0 -/
theorem sqrt_kv {k : ℝ} (hk : 0 ≤ k) : √(k ^ 2) = k := Real.sqrt_sq hk

/-- Trikotnik t (oglišča A, B, C = t.points 0, 1, 2) ima stranice a = |BC|, b = |CA|, c = |AB|. -/
def Stranice (t : Affine.Triangle ℝ P) (a b c : ℝ) : Prop :=
  dist (t.points 1) (t.points 2) = a ∧ dist (t.points 2) (t.points 0) = b ∧ dist (t.points 0) (t.points 1) = c

/-- Pomožno: za vsak trikotnik s stranicami a, b, c je S = √(s(s − a)(s − b)(s − c)), r = S/s, R = abc/(4S).
pomozno – orodje (tri formule za trikotnik `Stranice t a b c`) -/
theorem kolicine {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.volume = heron a b c ∧ t.inradius = t.volume / pol a b c ∧ t.circumradius = a * b * c / (4 * t.volume) := by
  obtain ⟨rfl, rfl, rfl⟩ := h
  exact ⟨Evklid.Generatorji.Obrazci8.heron t, (Evklid.Generatorji.Obrazci12.vcrtana t).2.1,
    Evklid.Generatorji.Obrazci8.polmer_ocrtane t⟩

/-- Pogoji za obstoj trikotnika s stranicami a, b, c. -/
def Mozne (a b c : ℝ) : Prop := 0 < a ∧ 0 < b ∧ 0 < c ∧ a < b + c ∧ b < a + c ∧ c < a + b

/-- Pomožno: a, b, 0 v ℂ so afino neodvisne, če je determinanta različna od 0.
pomozno – orodje (konkretni trikotniki v ℂ) -/
theorem neodvisna (a b : ℂ) (h : a.re * b.im - a.im * b.re ≠ 0) : AffineIndependent ℝ ![a, b, 0] := by
  rw [affineIndependent_iff_linearIndependent_vsub ℝ _ (2 : Fin 3), Fintype.linearIndependent_iff]
  intro g hg i
  have e : (Finset.univ : Finset {x : Fin 3 // x ≠ 2}) = {⟨0, by decide⟩, ⟨1, by decide⟩} := by
    decide
  rw [e, Finset.sum_pair (by decide)] at hg
  have hre := congrArg Complex.re hg
  have him := congrArg Complex.im hg
  simp at hre him
  have h0 : g ⟨0, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination b.im * hre - b.re * him
  have h1 : g ⟨1, by decide⟩ * (a.re * b.im - a.im * b.re) = 0 := by linear_combination a.re * him - a.im * hre
  obtain ⟨i, hi⟩ := i
  fin_cases i
  · exact (mul_eq_zero.1 h0).resolve_right h
  · exact (mul_eq_zero.1 h1).resolve_right h
  · exact absurd rfl hi

/-- Oglišče B trikotnika z A = b, C = 0, ki ima |BC| = a in |AB| = c. -/
noncomputable def ogB (a b c : ℝ) : ℂ :=
  ⟨(a ^ 2 + b ^ 2 - c ^ 2) / (2 * b), √(a ^ 2 - ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * b)) ^ 2)⟩

/-- Pomožno: `ogB a b c` leži strogo nad realno osjo.
pomozno – orodje (konkretni trikotniki v ℂ) -/
theorem ogB_im {a b c : ℝ} (h : Mozne a b c) : 0 < a ^ 2 - ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * b)) ^ 2 := by
  obtain ⟨ha, hb, hc, h1, h2, h3⟩ := h
  have key : a ^ 2 - ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * b)) ^ 2 =
      ((a + b - c) * (a + b + c)) * ((c - a + b) * (c + a - b)) / (4 * b ^ 2) := by field_simp; ring
  rw [key]
  have k1 : 0 < a + b - c := by linarith
  have k2 : 0 < c - a + b := by linarith
  have k3 : 0 < c + a - b := by linarith
  positivity

/-- Trikotnik A = b, B = `ogB a b c`, C = 0 v ℂ s stranicami a, b, c. -/
noncomputable def trikS (a b c : ℝ) (h : Mozne a b c) : Affine.Triangle ℝ ℂ :=
  ⟨![(b : ℂ), ogB a b c, 0], neodvisna _ _ (by
    have := mul_pos h.2.1 (Real.sqrt_pos.2 (ogB_im h))
    simpa [ogB] using this.ne')⟩

/-- Pomožno: `trikS a b c` ima res stranice a, b, c (obstoj trikotnika za izpolnljivost trditev).
pomozno – orodje (konkretni trikotniki v ℂ) -/
theorem trikS_ok {a b c : ℝ} (h : Mozne a b c) : Stranice (trikS a b c h) a b c := by
  have h1 := Real.sq_sqrt (ogB_im h).le
  obtain ⟨ha, hb, hc, -⟩ := h
  have e : ∀ z w : ℂ, ∀ d : ℝ, 0 < d → (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2 → dist z w = d := by
    intro z w d hd h; rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd.le]
  refine ⟨?_, ?_, ?_⟩
  · refine e (ogB a b c) 0 a ha ?_
    simp only [ogB, Complex.zero_re, Complex.zero_im, sub_zero]; rw [h1]; ring
  · exact e 0 b b hb (by simp)
  · refine e b (ogB a b c) c hc ?_
    simp only [ogB, Complex.ofReal_re, Complex.ofReal_im]
    rw [zero_sub, neg_sq, h1]; field_simp; ring

/-! ## 1. Mamljiva bližnjica -/

/-- Razlaga 1 (napačna pot): polovica produkta krakov 5·5/2 = 12,5 ni ploščina trikotnika 5, 5, 6; ta je 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#bliznjica
besedilo: »Izračuna $\dfrac{5 \cdot 5}{2} = 12{,}5$ in zapiše $12{,}5\,\text{km}^2$.« -/
theorem bliznjica {t : Affine.Triangle ℝ P} (h : Stranice t 5 5 6) :
    (5 * 5 / 2 : ℝ) = 12.5 ∧ t.volume = 12 ∧ t.volume ≠ 12.5 := by
  have e : t.volume = 12 := by
    rw [(kolicine h).1]
    unfold heron pol; rw [show ((5 : ℝ) + 5 + 6) / 2 * ((5 + 5 + 6) / 2 - 5) * ((5 + 5 + 6) / 2 - 5) *
      ((5 + 5 + 6) / 2 - 6) = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  exact ⟨by norm_num, e, by rw [e]; norm_num⟩

/-- Predpostavka. -/
example := bliznjica (t := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _)

/-! ## 2. Heronova formula -/

/-- Razlaga 2, Povzetek (Heronova formula): za trikotnik A = 0, B = c, C = x + yi (c ≥ 0) s stranicama a = |BC|,
b = |AC| je ploščina S = c·|y|/2 enaka √(s(s − a)(s − b)(s − c)).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#heronova-formula
besedilo: »$$S = \sqrt{s(s - a)(s - b)(s - c)}$$« -/
theorem heronova_formula (c x y : ℝ) (hc : 0 ≤ c) :
    c * |y| / 2 = heron (dist (c : ℂ) ⟨x, y⟩) (dist (0 : ℂ) ⟨x, y⟩) c := by
  have ha := dist_c_sq (c : ℂ) ⟨x, y⟩
  have hb := dist_c_sq (0 : ℂ) ⟨x, y⟩
  simp only [Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re, Complex.zero_im] at ha hb
  unfold heron
  rw [produkt, ha, hb]
  have : (2 * ((c - x) ^ 2 + (0 - y) ^ 2) * ((0 - x) ^ 2 + (0 - y) ^ 2) + 2 * ((c - x) ^ 2 + (0 - y) ^ 2) * c ^ 2 +
      2 * ((0 - x) ^ 2 + (0 - y) ^ 2) * c ^ 2 - ((c - x) ^ 2 + (0 - y) ^ 2) ^ 2 -
      ((0 - x) ^ 2 + (0 - y) ^ 2) ^ 2 - c ^ 4) / 16 = (c * |y| / 2) ^ 2 := by
    rw [div_pow, mul_pow, sq_abs]; ring
  rw [this, Real.sqrt_sq (by positivity)]

/-- Razlaga 1 in Pogoste napake: S = ab/2 velja, kadar sta a, b kateti: pri C = yi (pravi kot pri A) je
S = c·|y|/2 = |AB|·|AC|/2.
pomozno – lekcija povsod pove »velja le/samo za kateti« (le-smer), izrek dokaže le, da formula za kateti velja -/
theorem katete (c y : ℝ) (hc : 0 ≤ c) : c * |y| / 2 = dist (0 : ℂ) c * dist (0 : ℂ) ⟨0, y⟩ / 2 := by
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]
  simp [Real.sqrt_sq_eq_abs, abs_of_nonneg hc]

/-- Primer 1, formula in Povzetek: za vsak trikotnik s stranicami a, b, c in s = (a + b + c)/2 je ploščina
S = √(s(s − a)(s − b)(s − c)).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#heron-formula
besedilo: »$s = \dfrac{a + b + c}{2}$, $\;S = \sqrt{s(s - a)(s - b)(s - c)}$« -/
theorem heron_formula {t : Affine.Triangle ℝ P} {a b c s : ℝ} (h : Stranice t a b c) (hs : s = (a + b + c) / 2) :
    t.volume = √(s * (s - a) * (s - b) * (s - c)) := by
  subst hs; exact (kolicine h).1

/-- Ponovitev: ista formula s stranicami, zapisanimi kot razdalje med oglišči.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#heron-priloga
besedilo: »$S = \sqrt{s(s - a)(s - b)(s - c)}$ (priloga)« -/
theorem heron_priloga (t : Affine.Triangle ℝ P) :
    t.volume = heron (dist (t.points 1) (t.points 2)) (dist (t.points 2) (t.points 0)) (dist (t.points 0) (t.points 1)) :=
  (kolicine ⟨rfl, rfl, rfl⟩).1

/-- Ponovitev, Preveri se 1 (merilo za ab/2): ploščina je S = ab/2 natanko tedaj, ko je kot med stranicama a in b pravi.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#ab-pol
besedilo: »$\dfrac{ab}{2}$ velja le, če sta $a$ in $b$ kateti pravokotnega trikotnika.« -/
theorem ab_pol {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.volume = a * b / 2 ↔ ∠ (t.points 1) (t.points 2) (t.points 0) = π / 2 := by
  obtain ⟨rfl, rfl, rfl⟩ := h
  have ha : 0 < dist (t.points 1) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  have hb : 0 < dist (t.points 2) (t.points 0) := dist_pos.2 (t.independent.injective.ne (by decide))
  refine ⟨fun h => ?_, fun h => Evklid.Generatorji.Obrazci8.pravokotni t h⟩
  rw [(Evklid.Generatorji.Obrazci8.ploscina_sin t).2] at h
  have h1 : sin (∠ (t.points 1) (t.points 2) (t.points 0)) = 1 := by
    apply mul_left_cancel₀ (mul_pos ha hb).ne'; linarith
  have h2 : cos (∠ (t.points 1) (t.points 2) (t.points 0)) = 0 := by
    have := sin_sq_add_cos_sq (∠ (t.points 1) (t.points 2) (t.points 0)); rw [h1] at this; nlinarith
  exact (InnerProductGeometry.cos_eq_zero_iff_angle_eq_pi_div_two).1 h2

/-- Pogoste napake: S = ab/2 velja natanko pri pravem kotu med a in b; pri 5, 5, 6 da 12,5 namesto ploščine 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#napaka-ab
besedilo: »$S = \dfrac{ab}{2}$ velja samo za kateti pravokotnega trikotnika. Pri trikotniku $5$, $5$, $6$ da $12{,}5$ namesto $12$.« -/
theorem napaka_ab {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) (hu : Stranice u 5 5 6) :
    (t.volume = a * b / 2 ↔ ∠ (t.points 1) (t.points 2) (t.points 0) = π / 2) ∧ (5 * 5 / 2 : ℝ) = 12.5 ∧
    u.volume = 12 := ⟨ab_pol h, by norm_num, (bliznjica hu).2.1⟩

/-- Ponovitev (Pazi na): S = ab/2 le pri katetah a, b (pravi kot med njima); Heronova formula velja za vsak trikotnik.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#pazi-ab
besedilo: »$S = \frac{ab}{2}$ velja le za kateti; sicer uporabi Heronovo formulo.« -/
theorem pazi_ab {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    (t.volume = a * b / 2 ↔ ∠ (t.points 1) (t.points 2) (t.points 0) = π / 2) ∧ t.volume = heron a b c :=
  ⟨ab_pol h, (kolicine h).1⟩

/-- Predpostavke. -/
example := heron_formula (t := trikS 11 13 20 (by norm_num [Mozne])) (trikS_ok _) rfl
example := heron_priloga (trikS 11 13 20 (by norm_num [Mozne]))
example := ab_pol (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := napaka_ab (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)
example := pazi_ab (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)

/-- Pogoste napake: produkt s(s − a)(s − b)(s − c) je S², ne S; pri 5, 5, 6 je produkt 144, ploščina pa 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#s-kvadrat
besedilo: »Produkt $s(s - a)(s - b)(s - c)$ je $S^2$, ne $S$. Pri $5$, $5$, $6$ je produkt $144$, ploščina pa $12$.« -/
theorem S_kvadrat {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) (hu : Stranice u 5 5 6) :
    pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c) = t.volume ^ 2 ∧
    pol 5 5 6 * (pol 5 5 6 - 5) * (pol 5 5 6 - 5) * (pol 5 5 6 - 6) = 144 ∧ u.volume = 12 := by
  refine ⟨?_, by unfold pol; norm_num, (bliznjica hu).2.1⟩
  have h1 := (kolicine h).1
  have h2 : 0 < t.volume := t.volume_pos
  rw [h1] at h2 ⊢
  unfold heron at h2 ⊢
  exact (Real.sq_sqrt (Real.sqrt_pos.1 h2).le).symm

/-- Predpostavke. -/
example := S_kvadrat (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)

/-- Razlaga 2, premisli 1 in Ustno vprašanje 2: če je c > a + b (a, b > 0), je s − c < 0, drugi faktorji so
pozitivni, zato je s(s − a)(s − b)(s − c) < 0 in ni realnega S z S² = s(s − a)(s − b)(s − c) (trikotnika ni).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#heron-ne-obstaja
besedilo: »Če je ena dolžina večja od vsote drugih dveh, je ustrezna razlika, na primer $s - c$, negativna in pod korenom je negativno število, zato trikotnik s temi stranicami ne obstaja.« -/
theorem heron_ne_obstaja (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (h : a + b < c) :
    pol a b c - c < 0 ∧ pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c) < 0 ∧
      ¬ ∃ S : ℝ, S ^ 2 = pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c) := by
  unfold pol
  have h1 : (a + b + c) / 2 - c < 0 := by linarith
  have h2 : 0 < (a + b + c) / 2 * ((a + b + c) / 2 - a) * ((a + b + c) / 2 - b) := by
    have : 0 < (a + b + c) / 2 := by linarith
    have : 0 < (a + b + c) / 2 - a := by linarith
    have : 0 < (a + b + c) / 2 - b := by linarith
    positivity
  have h3 := mul_neg_of_pos_of_neg h2 h1
  refine ⟨h1, h3, ?_⟩
  rintro ⟨S, hS⟩
  nlinarith [sq_nonneg S]

/-- Premisli 1: za 2, 3, 6 je s = 5,5 in s − c = −0,5.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#premisli-236
besedilo: »$s = 5{,}5$ in $s - c = -0{,}5$« -/
theorem premisli_236 : pol 2 3 6 = 11 / 2 ∧ pol 2 3 6 - 6 = -1 / 2 := by
  unfold pol; norm_num

/-- Ustno vprašanje 2: če je c = a + b, je S = 0 (točke so na premici).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#heron-izrojen
besedilo: »Če je ena dolžina enaka vsoti drugih dveh, dobimo $S = 0$« -/
theorem heron_izrojen (a b : ℝ) : heron a b (a + b) = 0 := by
  unfold heron pol
  rw [show (a + b + (a + b)) / 2 - (a + b) = 0 by ring, mul_zero, Real.sqrt_zero]

/-! ## 3., 4. Polmera -/

/-- Razlaga 3, Ustno vprašanje 1, Povzetek: S = ar/2 + br/2 + cr/2 = r·s, zato r = S/s (s ≠ 0).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#vcrtana
besedilo: »Seštejemo ploščine treh delov: $S = \dfrac{ar}{2} + \dfrac{br}{2} + \dfrac{cr}{2} = r \cdot \dfrac{a + b + c}{2} = r \cdot s$, zato $$r = \frac{S}{s}$$« -/
theorem vcrtana (a b c r : ℝ) (hs : pol a b c ≠ 0) :
    a * r / 2 + b * r / 2 + c * r / 2 = r * pol a b c ∧
      r = (a * r / 2 + b * r / 2 + c * r / 2) / pol a b c := by
  refine ⟨by unfold pol; ring, ?_⟩
  rw [eq_div_iff hs]; unfold pol; ring

/-- Razlaga 4 in Povzetek (R = abc/(4S)): za trikotnik A = 0, B = c > 0, C = x + yi (y ≠ 0) in točko O, enako
oddaljeno R od A, B, C, je R = a·b·c/(4S) s S = c·|y|/2, a = |BC|, b = |AC|.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#ocrtana
besedilo: »Njen polmer je $$R = \frac{abc}{4S}$$« -/
theorem ocrtana (c x y R : ℝ) (O : ℂ) (hc : 0 < c) (hy : y ≠ 0) (h1 : dist O 0 = R) (h2 : dist O c = R)
    (h3 : dist O ⟨x, y⟩ = R) :
    R = dist (c : ℂ) ⟨x, y⟩ * dist (0 : ℂ) ⟨x, y⟩ * c / (4 * (c * |y| / 2)) := by
  have hR : 0 ≤ R := h1 ▸ dist_nonneg
  have e1 := dist_c_sq O 0
  have e2 := dist_c_sq O c
  have e3 := dist_c_sq O ⟨x, y⟩
  have ha := dist_c_sq (c : ℂ) ⟨x, y⟩
  have hb := dist_c_sq (0 : ℂ) ⟨x, y⟩
  rw [h1] at e1; rw [h2] at e2; rw [h3] at e3
  simp only [Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re, Complex.zero_im] at e1 e2 e3 ha hb
  set p := O.re; set q := O.im
  set a := dist (c : ℂ) ⟨x, y⟩; set b := dist (0 : ℂ) ⟨x, y⟩
  have ha0 : 0 ≤ a := dist_nonneg
  have hb0 : 0 ≤ b := dist_nonneg
  have hp : p = c / 2 := by
    have : c * (c - 2 * p) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hc.ne'
    · linarith
  have hq : 2 * q * y = x ^ 2 + y ^ 2 - c * x := by rw [hp] at e1 e3; nlinarith
  have key : 4 * y ^ 2 * R ^ 2 = a ^ 2 * b ^ 2 := by
    rw [ha, hb, e1, hp]
    have : 4 * y ^ 2 * ((c / 2 - 0) ^ 2 + (q - 0) ^ 2) = c ^ 2 * y ^ 2 + (2 * q * y) ^ 2 := by ring
    rw [this, hq]; ring
  have hyabs : 0 < |y| := abs_pos.mpr hy
  have hden : 4 * (c * |y| / 2) ≠ 0 := by positivity
  rw [eq_div_iff hden]
  have hsq : (R * (4 * (c * |y| / 2))) ^ 2 = (a * b * c) ^ 2 := by
    have : (R * (4 * (c * |y| / 2))) ^ 2 = c ^ 2 * (4 * y ^ 2 * R ^ 2) := by
      rw [show (R * (4 * (c * |y| / 2))) ^ 2 = 4 * c ^ 2 * |y| ^ 2 * R ^ 2 by ring, sq_abs]; ring
    rw [this, key]; ring
  have h0 : 0 ≤ R * (4 * (c * |y| / 2)) := by positivity
  have h0' : 0 ≤ a * b * c := by positivity
  exact (sq_eq_sq₀ h0 h0').mp hsq

/-- Pomožno: trikotnik 0, 4, 4i ima središče O = 2 + 2i, R = √8.
pomozno – orodje (izpolnljivost trditve `ocrtana`) -/
theorem prica_oc : dist (⟨2, 2⟩ : ℂ) 0 = √8 ∧ dist (⟨2, 2⟩ : ℂ) (4 : ℝ) = √8 ∧ dist (⟨2, 2⟩ : ℂ) ⟨0, 4⟩ = √8 ∧
    (0 : ℝ) < 4 ∧ (4 : ℝ) ≠ 0 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [Complex.dist_eq_re_im] <;> norm_num

/-- Razlaga 3: ploščina je vsota ploščin treh delov z višino r: S = ar/2 + br/2 + cr/2 = r·(a + b + c)/2 = r·s (r je
`inradius`, S `volume`).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#deli
besedilo: »$S = \dfrac{ar}{2} + \dfrac{br}{2} + \dfrac{cr}{2} = r \cdot \dfrac{a + b + c}{2} = r \cdot s$« -/
theorem deli {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.volume = a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 ∧
    a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 = t.inradius * ((a + b + c) / 2) ∧
    t.inradius * ((a + b + c) / 2) = t.inradius * pol a b c := by
  obtain ⟨rfl, rfl, rfl⟩ := h
  have := Evklid.Generatorji.Obrazci12.ploscina_vcrtana t
  simp only at this
  exact ⟨by rw [this]; ring, by ring, rfl⟩

/-- Razlaga 3, Ponovitev: polmer včrtane krožnice (`inradius`) je r = S/s.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#r-frac
besedilo: »$r = \frac{S}{s}$« -/
theorem r_frac {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) : t.inradius = t.volume / pol a b c :=
  (kolicine h).2.1

/-- Povzetek: r = S/s, kjer je r razdalja od središča I (`incenter`) do nosilke vsake stranice.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#r-dfrac
besedilo: »$$r = \dfrac{S}{s}$$« -/
theorem r_dfrac {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) : t.inradius = t.volume / pol a b c ∧
    ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius :=
  ⟨r_frac h, fun i => t.dist_incenter i⟩

/-- Ustno vprašanje 1: središče I je od nosilk vseh treh stranic oddaljeno za r, S = ar/2 + br/2 + cr/2 = r·s, zato r = S/s.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#ustno1
besedilo: »Ploščina trikotnika je vsota njihovih ploščin: $S = \dfrac{ar}{2} + \dfrac{br}{2} + \dfrac{cr}{2} = r \cdot \dfrac{a + b + c}{2} = r \cdot s$. Od tod sledi $r = \dfrac{S}{s}$.« -/
theorem ustno1 {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    (∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius) ∧
    t.volume = a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 ∧
    a * t.inradius / 2 + b * t.inradius / 2 + c * t.inradius / 2 = t.inradius * ((a + b + c) / 2) ∧
    t.inradius * ((a + b + c) / 2) = t.inradius * pol a b c ∧ t.inradius = t.volume / pol a b c :=
  ⟨(r_dfrac h).2, (deli h).1, (deli h).2.1, (deli h).2.2, r_frac h⟩

/-- Razlaga 4, Ponovitev: polmer očrtane krožnice (`circumradius`) je R = abc/(4S).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#r-velik-frac
besedilo: »$R = \frac{abc}{4S}$« -/
theorem R_frac {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.circumradius = a * b * c / (4 * t.volume) := (kolicine h).2.2

/-- Povzetek: R = abc/(4S), kjer je R razdalja od središča O (`circumcenter`) do vsakega oglišča.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#r-velik-dfrac
besedilo: »$$R = \dfrac{abc}{4S}$$« -/
theorem R_dfrac {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.circumradius = a * b * c / (4 * t.volume) ∧ ∀ i, dist (t.points i) t.circumcenter = t.circumradius :=
  ⟨R_frac h, t.dist_circumcenter_eq_circumradius⟩

/-- Primer 2, formule: S, r in R iz treh stranic.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2-formula
besedilo: »$S = \sqrt{s(s - a)(s - b)(s - c)}$, $\;r = \dfrac{S}{s}$, $\;R = \dfrac{abc}{4S}$« -/
theorem primer2_formula {t : Affine.Triangle ℝ P} {a b c s : ℝ} (h : Stranice t a b c) (hs : s = (a + b + c) / 2) :
    t.volume = √(s * (s - a) * (s - b) * (s - c)) ∧ t.inradius = t.volume / s ∧
    t.circumradius = a * b * c / (4 * t.volume) := by
  subst hs; exact kolicine h

/-- Primer 4, formuli: r = S/s in R = abc/(4S).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer4-formula
besedilo: »$r = \dfrac{S}{s}$, $\;R = \dfrac{abc}{4S}$« -/
theorem primer4_formula {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.inradius = t.volume / pol a b c ∧ t.circumradius = a * b * c / (4 * t.volume) := (kolicine h).2

/-- Pomožno: R ≥ 2r (iz |OI|² = R² − 2Rr), zato R > r.
pomozno – orodje (Eulerjeva neenakost) -/
theorem R_r (t : Affine.Triangle ℝ P) : 2 * t.inradius ≤ t.circumradius ∧ t.inradius < t.circumradius := by
  have hE := Evklid.Generatorji.Obrazci12.euler t
  have hR : 0 < t.circumradius := t.circumradius_pos
  have hr : 0 < t.inradius := t.inradius_pos
  have h0 : 0 ≤ t.circumradius * (t.circumradius - 2 * t.inradius) := by
    have := sq_nonneg (dist t.circumcenter t.incenter); linarith
  have := nonneg_of_mul_nonneg_right h0 hR
  exact ⟨by linarith, by linarith⟩

/-- Pogoste napake (zamenjana polmera): r = S/s je razdalja od I do stranic, R = abc/(4S) razdalja od O do oglišč, in vedno je
R > r (celo R ≥ 2r).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#zamenjana-polmera
besedilo: »$r = \dfrac{S}{s}$ je za včrtano (dotika se stranic), $R = \dfrac{abc}{4S}$ za očrtano krožnico (gre skozi oglišča). Pomaga razmislek: $R$ je vedno večji od $r$.« -/
theorem zamenjana_polmera {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    (t.inradius = t.volume / pol a b c ∧
      ∀ i, dist t.incenter ((t.faceOpposite i).orthogonalProjectionSpan t.incenter) = t.inradius) ∧
    (t.circumradius = a * b * c / (4 * t.volume) ∧ ∀ i, dist (t.points i) t.circumcenter = t.circumradius) ∧
    t.inradius < t.circumradius := ⟨r_dfrac h, R_dfrac h, (R_r t).2⟩

/-- Pomožno: ploščina in polmera trikotnika 3, 4, 5.
pomozno – orodje (trikotnik 3, 4, 5) -/
theorem kol345 {t : Affine.Triangle ℝ P} (h : Stranice t 3 4 5) :
    t.volume = 6 ∧ t.inradius = 1 ∧ t.circumradius = 25 / 10 := by
  obtain ⟨h1, h2, h3⟩ := kolicine h
  have e : t.volume = 6 := by
    rw [h1]; unfold heron pol
    rw [show ((3 : ℝ) + 4 + 5) / 2 * ((3 + 4 + 5) / 2 - 3) * ((3 + 4 + 5) / 2 - 4) * ((3 + 4 + 5) / 2 - 5) = 6 ^ 2 by
      norm_num, sqrt_kv (by norm_num)]
  exact ⟨e, by rw [h2, e]; unfold pol; norm_num, by rw [h3, e]; norm_num⟩

/-- Ponovitev (preveri): R > r v vsakem trikotniku; pri 3, 4, 5 je S = 6 in r = 1.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#preveri-r
besedilo: »$R > r$; pri $3$, $4$, $5$ je $S = 6$, $r = 1$.« -/
theorem preveri_R {t u : Affine.Triangle ℝ P} (h : Stranice t 3 4 5) :
    u.inradius < u.circumradius ∧ t.volume = 6 ∧ t.inradius = 1 := ⟨(R_r u).2, (kol345 h).1, (kol345 h).2.1⟩

/-- Predpostavke. -/
example := deli (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := r_frac (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := r_dfrac (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := ustno1 (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := R_frac (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := R_dfrac (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := primer2_formula (t := trikS 10 17 21 (by norm_num [Mozne])) (trikS_ok _) rfl
example := primer4_formula (t := trikS 5 12 13 (by norm_num [Mozne])) (trikS_ok _)
example := zamenjana_polmera (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := preveri_R (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _)

/-- Pomožno: lega središča O očrtane krožnice iz kvadratov stranic: pri a² + b² < c² (kot pri C top) je zunaj trikotnika, pri vseh
treh ostrih kotih v notranjosti.
pomozno – orodje (težnostne koordinate središča O) -/
theorem O_lega {t : Affine.Triangle ℝ V} {a b c : ℝ} (h : Stranice t a b c) :
    (a ^ 2 + b ^ 2 < c ^ 2 → t.circumcenter ∉ t.closedInterior) ∧
    (c ^ 2 < a ^ 2 + b ^ 2 → a ^ 2 < b ^ 2 + c ^ 2 → b ^ 2 < a ^ 2 + c ^ 2 → t.circumcenter ∈ t.interior) := by
  obtain ⟨w, hw, hO⟩ := eq_affineCombination_of_mem_affineSpan_of_fintype t.circumcenter_mem_affineSpan
  have hS := t.volume_sq_eq_mul_sub_mul_sub_mul_sub (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide)
  have hS0 : 0 < t.volume := t.volume_pos
  obtain ⟨ha, hb, hc⟩ := h
  rw [hc, dist_comm (t.points 0) (t.points 2), hb, ha] at hS
  have d0 := t.dist_circumcenter_eq_circumradius 0
  have d1 := t.dist_circumcenter_eq_circumradius 1
  have d2 := t.dist_circumcenter_eq_circumradius 2
  have hsum : w 0 + w 1 + w 2 = 1 := by rw [← hw, Fin.sum_univ_three]
  set x := t.points 0 - t.points 2 with hx
  set y := t.points 1 - t.points 2 with hy
  set o := t.circumcenter - t.points 2 with ho
  have eo : o = w 0 • x + w 1 • y := by
    have : t.circumcenter = w 0 • t.points 0 + w 1 • t.points 1 + w 2 • t.points 2 := by
      conv_lhs => rw [hO, Finset.affineCombination_eq_linear_combination _ _ _ hw, Fin.sum_univ_three]
    rw [ho, this, show w 2 = 1 - w 0 - w 1 by linarith, hx, hy]; module
  have p1 : inner ℝ x x = b ^ 2 := by rw [real_inner_self_eq_norm_sq, hx, ← dist_eq_norm, dist_comm, hb]
  have q1 : inner ℝ y y = a ^ 2 := by rw [real_inner_self_eq_norm_sq, hy, ← dist_eq_norm, ha]
  have g1 : 2 * inner ℝ x y = a ^ 2 + b ^ 2 - c ^ 2 := by
    have := @norm_sub_sq_real V _ _ x y
    rw [show x - y = t.points 0 - t.points 1 by rw [hx, hy]; abel, ← dist_eq_norm, hc, ← real_inner_self_eq_norm_sq x,
      ← real_inner_self_eq_norm_sq y, p1, q1] at this
    linarith
  have hoo : ‖o‖ = t.circumradius := by rw [ho, ← dist_eq_norm, dist_comm, d2]
  have e0 : 2 * inner ℝ o x = b ^ 2 := by
    have := @norm_sub_sq_real V _ _ o x
    rw [show o - x = t.circumcenter - t.points 0 by rw [ho, hx]; abel, ← dist_eq_norm, dist_comm, d0, hoo,
      ← real_inner_self_eq_norm_sq x, p1] at this
    linarith
  have e1 : 2 * inner ℝ o y = a ^ 2 := by
    have := @norm_sub_sq_real V _ _ o y
    rw [show o - y = t.circumcenter - t.points 1 by rw [ho, hy]; abel, ← dist_eq_norm, dist_comm, d1, hoo,
      ← real_inner_self_eq_norm_sq y, q1] at this
    linarith
  rw [eo, inner_add_left, inner_smul_left, inner_smul_left, p1, real_inner_comm x y] at e0
  rw [eo, inner_add_left, inner_smul_left, inner_smul_left, q1] at e1
  simp only [conj_trivial] at e0 e1
  set g := inner ℝ x y
  have a0 : 0 < a ^ 2 := by rw [← ha]; exact pow_pos (dist_pos.2 (t.independent.injective.ne (by decide))) 2
  have b0 : 0 < b ^ 2 := by rw [← hb]; exact pow_pos (dist_pos.2 (t.independent.injective.ne (by decide))) 2
  rw [hO]
  constructor
  · intro ht hm
    rw [Affine.Simplex.affineCombination_mem_closedInterior_iff hw] at hm
    have m0 := (hm 0).1
    have m1 := (hm 1).1
    have m2 := (hm 2).1
    have hg : g < 0 := by linarith
    have k0 : 1 / 2 ≤ w 0 := by
      by_contra hc
      nlinarith [mul_nonneg m1 (neg_pos.2 hg).le]
    have k1 : 1 / 2 ≤ w 1 := by
      by_contra hc
      nlinarith [mul_nonneg m0 (neg_pos.2 hg).le]
    have k2 : 1 / 2 < w 0 := by
      by_contra hc
      nlinarith [mul_pos (by linarith : 0 < w 1) (neg_pos.2 hg)]
    linarith
  · intro h1 h2 h3
    rw [Affine.Simplex.affineCombination_mem_interior_iff hw]
    have hD : 0 < a ^ 2 * b ^ 2 - g ^ 2 := by
      have : a ^ 2 * b ^ 2 - g ^ 2 = 4 * t.volume ^ 2 := by
        rw [hS, show g = (a ^ 2 + b ^ 2 - c ^ 2) / 2 by linarith]; ring
      rw [this]; positivity
    have hg : 0 < g := by linarith
    have w0 : 2 * w 0 * (a ^ 2 * b ^ 2 - g ^ 2) = a ^ 2 * (b ^ 2 - g) := by linear_combination a ^ 2 * e0 - g * e1
    have w1 : 2 * w 1 * (a ^ 2 * b ^ 2 - g ^ 2) = b ^ 2 * (a ^ 2 - g) := by linear_combination b ^ 2 * e1 - g * e0
    have w2 : 2 * w 2 * (a ^ 2 * b ^ 2 - g ^ 2) = g * (a ^ 2 + b ^ 2 - 2 * g) := by
      rw [show w 2 = 1 - w 0 - w 1 by linarith]; linear_combination -w0 - w1
    have c0 : 0 < c ^ 2 := by rw [← hc]; exact pow_pos (dist_pos.2 (t.independent.injective.ne (by decide))) 2
    have n0 : 0 < w 0 := by
      have : 0 < 2 * w 0 * (a ^ 2 * b ^ 2 - g ^ 2) := by rw [w0]; exact mul_pos a0 (by linarith)
      have := pos_of_mul_pos_left this hD.le; linarith
    have n1 : 0 < w 1 := by
      have : 0 < 2 * w 1 * (a ^ 2 * b ^ 2 - g ^ 2) := by rw [w1]; exact mul_pos b0 (by linarith)
      have := pos_of_mul_pos_left this hD.le; linarith
    have n2 : 0 < w 2 := by
      have : 0 < 2 * w 2 * (a ^ 2 * b ^ 2 - g ^ 2) := by rw [w2]; exact mul_pos hg (by linarith)
      have := pos_of_mul_pos_left this hD.le; linarith
    intro i
    fin_cases i
    · exact ⟨n0, by show w 0 < 1; linarith⟩
    · exact ⟨n1, by show w 1 < 1; linarith⟩
    · exact ⟨n2, by show w 2 < 1; linarith⟩

/-- Razlaga 4, premisli 2, Ustno vprašanje 3: vsaka stranica je tetiva očrtane krožnice, zato |AB| ≤ 2R; če je
|AB| = 2R, je O razpolovišče AB in kot pri C je pravi (Tales).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#tetiva
besedilo: »Vsaka stranica je tetiva očrtane krožnice (daljica med dvema točkama krožnice), tetiva pa ni nikoli daljša od premera $2R$. Zato je $R \ge \dfrac{c}{2}$ za najdaljšo stranico $c$. Enakost velja le, ko je $c$ premer, torej pri pravokotnem trikotniku.« -/
theorem tetiva {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C O : P} {R : ℝ} (hA : dist O A = R) (hB : dist O B = R) (hC : dist O C = R) :
    dist A B ≤ 2 * R ∧ (dist A B = 2 * R → ∠ A C B = π / 2) := by
  refine ⟨by linarith [dist_triangle A O B, dist_comm A O], fun h => ?_⟩
  have hm : O = midpoint ℝ A B := by
    apply eq_midpoint_of_dist_eq_half
    · rw [dist_comm, hA, h]; ring
    · rw [hB, h]; ring
  rw [EuclideanGeometry.Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, EuclideanGeometry.mem_sphere]
  show dist C (midpoint ℝ A B) = dist A B / 2
  rw [← hm, dist_comm, hC, h]; ring

/-- Pogoste napake in kviz 2 (merilo): če vse stranice pomnožimo s k (merilo, k > 0; enakost velja za vsak
realni k), se ploščina pomnoži s k².
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#merilo
besedilo: »Ploščina se poveča s kvadratom merila.« -/
theorem merilo (a b c k : ℝ) : heron (k * a) (k * b) (k * c) = k ^ 2 * heron a b c := by
  unfold heron pol
  have : (k * a + k * b + k * c) / 2 * ((k * a + k * b + k * c) / 2 - k * a) *
      ((k * a + k * b + k * c) / 2 - k * b) * ((k * a + k * b + k * c) / 2 - k * c) =
      (k ^ 2) ^ 2 * ((a + b + c) / 2 * ((a + b + c) / 2 - a) * ((a + b + c) / 2 - b) * ((a + b + c) / 2 - c)) := by
    ring
  rw [this, Real.sqrt_mul (by positivity), sqrt_kv (by positivity)]

/-- Pomožno: kot pri C je oster, če je c² < a² + b² (kosinusni izrek), in top, če je c² > a² + b².
pomozno – orodje: oster/top kot iz kosinusnega izreka (uporabljen v primer2 in naloga2d) -/
theorem kot_iz_stranic {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C : P} (hA : A ≠ C) (hB : B ≠ C) :
    (dist A B ^ 2 < dist C A ^ 2 + dist C B ^ 2 → ∠ A C B < π / 2) ∧
      (dist C A ^ 2 + dist C B ^ 2 < dist A B ^ 2 → π / 2 < ∠ A C B) := by
  have l := EuclideanGeometry.law_cos A C B
  have ha : 0 < dist A C := dist_pos.mpr hA
  have hb : 0 < dist B C := dist_pos.mpr hB
  rw [dist_comm C A, dist_comm C B]
  constructor
  · intro h
    by_contra hc
    replace hc := not_lt.mp hc
    have : Real.cos (∠ A C B) ≤ 0 :=
      Real.cos_nonpos_of_pi_div_two_le_of_le hc (by linarith [EuclideanGeometry.angle_le_pi A C B, pi_pos])
    nlinarith [mul_pos ha hb]
  · intro h
    by_contra hc
    replace hc := not_lt.mp hc
    have : 0 ≤ Real.cos (∠ A C B) :=
      Real.cos_nonneg_of_mem_Icc ⟨by linarith [EuclideanGeometry.angle_nonneg A C B, pi_pos], hc⟩
    nlinarith [mul_pos ha hb]

/-! ## Računi iz lekcije -/

/-- Razlaga 1: višina v = √(5² − 3²) = √16 = 4, ploščina 6·4/2 = 12, bližnjica 5·5/2 = 12,5 ≠ 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga1
besedilo: »Po Pitagorovem izreku je višina $v = \sqrt{5^2 - 3^2} = \sqrt{16} = 4$, ploščina pa $\dfrac{6 \cdot 4}{2} = 12$. Bližnjica se je zmotila.« -/
theorem razlaga1 : √((5 : ℝ) ^ 2 - 3 ^ 2) = √16 ∧ √(16 : ℝ) = 4 ∧ (6 : ℝ) * 4 / 2 = 12 ∧ (5 : ℝ) * 5 / 2 = 25 / 2 ∧
    (25 / 2 : ℝ) ≠ 12 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (16 : ℝ) = 4 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Razlaga 2 in `RACUN`: za 5, 5, 6 je s = 8, faktorji 8, 3, 3, 2, S = √(8·3·3·2) = √144 = 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga2
besedilo: »Pri Majinem trikotniku: $s = \dfrac{5 + 5 + 6}{2} = 8$, faktorji pod korenom so $8$, $3$, $3$ in $2$, zato $S = \sqrt{8 \cdot 3 \cdot 3 \cdot 2} = \sqrt{144} = 12$.« -/
theorem razlaga2 : pol 5 5 6 = 8 ∧ heron 5 5 6 = √(8 * 3 * 3 * 2) ∧ √((8 : ℝ) * 3 * 3 * 2) = √144 ∧
    √(144 : ℝ) = 12 := by
  refine ⟨by unfold pol; norm_num, by unfold heron pol; norm_num, by norm_num, ?_⟩
  rw [show (144 : ℝ) = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Razlaga 4 in `RACUN`: R = 5·5·6/(4·12) = 150/48 = 3,125.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga4
besedilo: »$R = \dfrac{5 \cdot 5 \cdot 6}{4 \cdot 12} = \dfrac{150}{48} = 3{,}125$. Seči mora vsaj $3{,}125\,\text{km}$.« -/
theorem razlaga4 : (5 : ℝ) * 5 * 6 / (4 * 12) = 150 / 48 ∧ (150 / 48 : ℝ) = 3.125 := by norm_num

/-- Razlaga 5 in `RACUN` (3, 4, 5): s = 6, S = √(6·3·2·1) = √36 = 6 = 3·4/2, r = 6/6 = 1,
R = 3·4·5/(4·6) = 2,5 = 5/2.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga5
besedilo: »**Preizkus** s $3$, $4$, $5$: $S = 6$, $r = 1$, $R = 2{,}5 = \dfrac{c}{2}$.« -/
theorem razlaga5 : pol 3 4 5 = 6 ∧ heron 3 4 5 = √(6 * 3 * 2 * 1) ∧ √((6 : ℝ) * 3 * 2 * 1) = √36 ∧ √(36 : ℝ) = 6 ∧
    (3 : ℝ) * 4 / 2 = 6 ∧ (6 : ℝ) / 6 = 1 ∧ (3 : ℝ) * 4 * 5 / (4 * 6) = 25 / 10 ∧ (25 / 10 : ℝ) = 5 / 2 := by
  refine ⟨by unfold pol; norm_num, by unfold heron pol; norm_num, by norm_num, ?_, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  rw [show (36 : ℝ) = 6 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Razlaga 5: trikotnik 3, 4, 5 ima s = 6 in po Heronu S = √(6·3·2·1) = √36 = 6 = 3·4/2.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga5-s
besedilo: »Polobseg je $s = 6$, Heron da $S = \sqrt{6 \cdot 3 \cdot 2 \cdot 1} = \sqrt{36} = 6$, kar se ujema s $\dfrac{3 \cdot 4}{2} = 6$.« -/
theorem razlaga5_S {t : Affine.Triangle ℝ P} (h : Stranice t 3 4 5) :
    pol 3 4 5 = 6 ∧ t.volume = √(6 * 3 * 2 * 1) ∧ √((6 : ℝ) * 3 * 2 * 1) = √36 ∧ √(36 : ℝ) = 6 ∧
    (3 * 4 / 2 : ℝ) = 6 := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := razlaga5
  exact ⟨h1, by rw [(kolicine h).1, h2], h3, h4, h5⟩

/-- Razlaga 5: trikotnik 3, 4, 5 ima r = 6/6 = 1.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#razlaga5-r
besedilo: »Dalje $r = \dfrac{6}{6} = 1$« -/
theorem razlaga5_r {t : Affine.Triangle ℝ P} (h : Stranice t 3 4 5) : t.inradius = 6 / 6 ∧ (6 / 6 : ℝ) = 1 :=
  ⟨by rw [(kol345 h).2.1]; norm_num, by norm_num⟩

/-- Predpostavke. -/
example := razlaga5_S (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
example := razlaga5_r (t := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)

/-- Pomožno: |AB| ≤ 2R, |BC| ≤ 2R, |CA| ≤ 2R; enakost da pravi kot nasproti te stranice.
pomozno – orodje (`tetiva` za vse tri stranice trikotnika) -/
theorem tetive (t : Affine.Triangle ℝ P) (i j k : Fin 3) : dist (t.points i) (t.points j) ≤ 2 * t.circumradius ∧
    (dist (t.points i) (t.points j) = 2 * t.circumradius → ∠ (t.points i) (t.points k) (t.points j) = π / 2) :=
  tetiva (O := t.circumcenter) (by rw [dist_comm]; exact t.dist_circumcenter_eq_circumradius i)
    (by rw [dist_comm]; exact t.dist_circumcenter_eq_circumradius j)
    (by rw [dist_comm]; exact t.dist_circumcenter_eq_circumradius k)

/-- Pomožno: pri pravem kotu pri C je R = c/2.
pomozno – orodje (Talesov izrek za `circumradius`) -/
theorem R_pravokotni {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) :
    t.circumradius = c / 2 ↔ ∠ (t.points 0) (t.points 2) (t.points 1) = π / 2 := by
  constructor
  · intro e; exact (tetive t 0 1 2).2 (by rw [h.2.2, e]; ring)
  · intro e
    have hs := (ab_pol h).2 (by rw [angle_comm]; exact e)
    have hS : 0 < t.volume := t.volume_pos
    rw [R_frac h, div_eq_div_iff (by positivity) (by norm_num), hs]; ring

/-- Pomožno: če je R polovica stranice AB, je središče O očrtane krožnice razpolovišče te stranice.
pomozno – orodje (O na sredini hipotenuze v `ustno3`) -/
theorem o_sredina (u : Affine.Triangle ℝ P) {c : ℝ} (hc : dist (u.points 0) (u.points 1) = c)
    (e : u.circumradius = c / 2) : u.circumcenter = midpoint ℝ (u.points 0) (u.points 1) := by
  refine eq_midpoint_of_dist_eq_half ?_ ?_
  · rw [u.dist_circumcenter_eq_circumradius, e, hc]
  · rw [dist_comm, u.dist_circumcenter_eq_circumradius, e, hc]

/-- Ustno vprašanje 3: trikotnik 3, 4, 5 ima S = 6 in R = 3·4·5/(4·6) = 2,5 = 5/2 (polovica hipotenuze); pri vsakem trikotniku s
pravim kotom pri C je R = c/2 in O je razpolovišče hipotenuze; če pa noben kot ni pravi, je vsaka stranica krajša od premera 2R in R večji od njene polovice.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#ustno3
besedilo: »Primer je pravokotni trikotnik s stranicami $3$, $4$ in $5$: zanj je $S = 6$ in $R = \dfrac{3 \cdot 4 \cdot 5}{4 \cdot 6} = 2{,}5$, kar je polovica hipotenuze. Po Talesovem izreku leži oglišče pravega kota na krožnici, ki ima hipotenuzo za premer. Ta krožnica gre skozi vsa tri oglišča, zato je očrtana in velja $R = \dfrac{c}{2}$. Pri drugih trikotnikih je vsaka stranica tetiva, krajša od premera, zato je $R$ večji od polovice vsake stranice.« -/
theorem ustno3 {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t 3 4 5) (hu : Stranice u a b c) :
    (∠ (t.points 0) (t.points 2) (t.points 1) = π / 2 ∧ t.volume = 6 ∧ t.circumradius = 3 * 4 * 5 / (4 * 6) ∧
      (3 * 4 * 5 / (4 * 6) : ℝ) = 2.5 ∧ (2.5 : ℝ) = 5 / 2) ∧
    (∠ (u.points 0) (u.points 2) (u.points 1) = π / 2 → u.circumradius = c / 2 ∧
      u.circumcenter = midpoint ℝ (u.points 0) (u.points 1) ∧
      ∀ i, u.points i ∈ Metric.sphere u.circumcenter u.circumradius) ∧
    ((∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∠ (u.points i) (u.points k) (u.points j) ≠ π / 2) →
      ∀ i j, i ≠ j → dist (u.points i) (u.points j) < 2 * u.circumradius ∧
        dist (u.points i) (u.points j) / 2 < u.circumradius) := by
  obtain ⟨h1, -, h3⟩ := kol345 h
  refine ⟨⟨(R_pravokotni h).1 (by rw [h3]; norm_num), h1, by rw [h3]; norm_num, by norm_num, by norm_num⟩,
    fun e => ⟨(R_pravokotni hu).2 e, o_sredina u hu.2.2 ((R_pravokotni hu).2 e), fun i => u.dist_circumcenter_eq_circumradius i⟩, fun hn i j hij => ?_⟩
  obtain ⟨k, hk1, hk2⟩ : ∃ k : Fin 3, j ≠ k ∧ i ≠ k := by revert hij; revert i j; decide
  have h4 := tetive u i j k
  have : dist (u.points i) (u.points j) < 2 * u.circumradius :=
    lt_of_le_of_ne h4.1 (fun e => hn i j k hij hk1 hk2 (h4.2 e))
  exact ⟨this, by linarith⟩

/-- Pomožno: v trikotniku s stranicami, ki ne zadoščajo Pitagorovemu izreku v nobenem vrstnem redu, ni pravega kota.
pomozno – orodje (izpolnljivost pogoja »noben kot ni pravi«) -/
theorem ni_pravega {t : Affine.Triangle ℝ P} (h : Stranice t 5 5 6) (i j k : Fin 3) (hij : i ≠ j) (hjk : j ≠ k)
    (hik : i ≠ k) : ∠ (t.points i) (t.points k) (t.points j) ≠ π / 2 := by
  intro e
  have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two (t.points i) (t.points k) (t.points j)).2 e
  obtain ⟨h1, h2, h3⟩ := h
  have h1' := dist_comm (t.points 1) (t.points 2)
  have h2' := dist_comm (t.points 2) (t.points 0)
  have h3' := dist_comm (t.points 0) (t.points 1)
  rw [h1] at h1'; rw [h2] at h2'; rw [h3] at h3'
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp_all <;>
    (rw [← h2', ← h3'] at this; linarith)

/-- Predpostavke. -/
example := ustno3 (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)
example := (ustno3 (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _)
  (trikS_ok _)).2.1 (ustno3 (u := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok (by norm_num [Mozne])) (trikS_ok _)).1.1
example := (ustno3 (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _)
  (trikS_ok _)).2.2 (ni_pravega (trikS_ok _)) 0 1 (by decide)

/-- Simulacija (Razlaga 4): če je kot pri kateremkoli oglišču top (σ je poljubna razporeditev oglišč), središče O očrtane
krožnice leži zunaj trikotnika, središče I včrtane krožnice pa je
v vsakem trikotniku v notranjosti.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#sredisci
besedilo: »Opazuj, da središče očrtane krožnice pride iz trikotnika, središče včrtane krožnice (v simulaciji S) pa ostane vedno v njem.« -/
theorem sredisci (t : Affine.Triangle ℝ V) :
    (∀ σ : Equiv.Perm (Fin 3), π / 2 < ∠ (t.points (σ 0)) (t.points (σ 2)) (t.points (σ 1)) →
      t.circumcenter ∉ t.closedInterior) ∧ t.incenter ∈ t.interior := by
  suffices H : ∀ t : Affine.Triangle ℝ V, π / 2 < ∠ (t.points 0) (t.points 2) (t.points 1) →
      t.circumcenter ∉ t.closedInterior by
    refine ⟨fun σ h => ?_, t.incenter_mem_interior⟩
    simpa using H (t.reindex σ.symm) (by simpa using h)
  intro t h
  refine (O_lega (t := t) ⟨rfl, rfl, rfl⟩).1 ?_
  have l := law_cos (t.points 0) (t.points 2) (t.points 1)
  have hc := cos_neg_of_pi_div_two_lt_of_lt h (by linarith [angle_le_pi (t.points 0) (t.points 2) (t.points 1), pi_pos])
  have ha : 0 < dist (t.points 0) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  have hb : 0 < dist (t.points 1) (t.points 2) := dist_pos.2 (t.independent.injective.ne (by decide))
  rw [dist_comm (t.points 2) (t.points 0)]
  nlinarith [mul_pos (mul_pos ha hb) (neg_pos.2 hc)]

/-- Primer 1 in `RACUN`: 11, 13, 20: s = 22, razlike 11, 9, 2, S = √(22·11·9·2) = √4356 = 66.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer1
besedilo: »Odgovor: trikotnik meri $66\,\text{km}^2$.« -/
theorem primer1 : pol 11 13 20 = 22 ∧ (22 : ℝ) - 11 = 11 ∧ (22 : ℝ) - 13 = 9 ∧ (22 : ℝ) - 20 = 2 ∧
    heron 11 13 20 = √(22 * 11 * 9 * 2) ∧ √((22 : ℝ) * 11 * 9 * 2) = √4356 ∧ √(4356 : ℝ) = 66 := by
  refine ⟨by unfold pol; norm_num, by norm_num, by norm_num, by norm_num, by unfold heron pol; norm_num,
    by norm_num, ?_⟩
  rw [show (4356 : ℝ) = 66 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Primer 1, korak 1: polobseg trikotnika 11, 13, 20 je 22.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer1-s
besedilo: »Polobseg: $s = \dfrac{11 + 13 + 20}{2} = 22\,\text{km}$.« -/
theorem primer1_s {t : Affine.Triangle ℝ P} (h : Stranice t 11 13 20) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (11 + 13 + 20) / 2 ∧ ((11 + 13 + 20) / 2 : ℝ) = 22 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Primer 1, korak 2: razlike s − a = 11, s − b = 9, s − c = 2 so pozitivne in trikotnik s temi stranicami res obstaja.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer1-razlike
besedilo: »Razlike: $s - a = 11$, $s - b = 9$, $s - c = 2$ (vse pozitivne, trikotnik obstaja).« -/
theorem primer1_razlike : pol 11 13 20 - 11 = 11 ∧ pol 11 13 20 - 13 = 9 ∧ pol 11 13 20 - 20 = 2 ∧
    ∃ t : Affine.Triangle ℝ ℂ, Stranice t 11 13 20 :=
  ⟨by unfold pol; norm_num, by unfold pol; norm_num, by unfold pol; norm_num, _, trikS_ok (by norm_num [Mozne])⟩

/-- Primer 1, korak 3: S = √(22·11·9·2) = √4356 = 66.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer1-ploscina
besedilo: »$S = \sqrt{22 \cdot 11 \cdot 9 \cdot 2} = \sqrt{4356} = 66$.« -/
theorem primer1_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 11 13 20) :
    t.volume = √(22 * 11 * 9 * 2) ∧ √((22 : ℝ) * 11 * 9 * 2) = √4356 ∧ √(4356 : ℝ) = 66 := by
  obtain ⟨-, -, -, -, h1, h2, h3⟩ := primer1
  exact ⟨by rw [(kolicine h).1, h1], h2, h3⟩

/-- Predpostavke. -/
example := primer1_s (t := trikS 11 13 20 (by norm_num [Mozne])) (trikS_ok _)
example := primer1_ploscina (t := trikS 11 13 20 (by norm_num [Mozne])) (trikS_ok _)

/-- Primer 2 in `RACUN`: 10, 17, 21: s = 24, S = √(24·14·7·3) = √7056 = 84, R = 10·17·21/(4·84) = 3570/336 =
10,625, r = 84/24 = 3,5; 21² = 441 > 10² + 17² = 389 (kot nasproti c je top, `kot_iz_stranic`).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2
besedilo: »Odgovor: oddajnik mora seči vsaj $10{,}625\,\text{km}$; največje krožno območje ima polmer $3{,}5\,\text{km}$.« -/
theorem primer2 : pol 10 17 21 = 24 ∧ heron 10 17 21 = √(24 * 14 * 7 * 3) ∧ √((24 : ℝ) * 14 * 7 * 3) = √7056 ∧
    √(7056 : ℝ) = 84 ∧ (10 : ℝ) * 17 * 21 / (4 * 84) = 3570 / 336 ∧ (3570 / 336 : ℝ) = 10625 / 1000 ∧
    (84 : ℝ) / 24 = 35 / 10 ∧ (21 : ℝ) ^ 2 = 441 ∧
    (10 : ℝ) ^ 2 + 17 ^ 2 = 389 ∧ (389 : ℝ) < 441 := by
  refine ⟨by unfold pol; norm_num, by unfold heron pol; norm_num, by norm_num, ?_, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (7056 : ℝ) = 84 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Primer 2, korak 1: polobseg trikotnika 10, 17, 21 je 24.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2-s
besedilo: »$s = \dfrac{10 + 17 + 21}{2} = 24\,\text{km}$.« -/
theorem primer2_s {t : Affine.Triangle ℝ P} (h : Stranice t 10 17 21) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (10 + 17 + 21) / 2 ∧ ((10 + 17 + 21) / 2 : ℝ) = 24 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Primer 2, korak 2: S = √(24·14·7·3) = √7056 = 84.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2-ploscina
besedilo: »$S = \sqrt{24 \cdot 14 \cdot 7 \cdot 3} = \sqrt{7056} = 84$, torej $84\,\text{km}^2$.« -/
theorem primer2_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 10 17 21) :
    t.volume = √(24 * 14 * 7 * 3) ∧ √((24 : ℝ) * 14 * 7 * 3) = √7056 ∧ √(7056 : ℝ) = 84 ∧ t.volume = 84 := by
  obtain ⟨-, h1, h2, h3, -⟩ := primer2
  exact ⟨by rw [(kolicine h).1, h1], h2, h3, by rw [(kolicine h).1, h1, h2, h3]⟩

/-- Primer 2, korak 3: točka O (`circumcenter`) je od vseh oglišč oddaljena R = 10·17·21/(4·84) = 3570/336 = 10,625; ker je
21² = 441 > 10² + 17² = 389, je kot pri C top in O leži zunaj trikotnika.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2-r-velik
besedilo: »Točka, enako oddaljena od vseh oglišč, je središče očrtane krožnice: $R = \dfrac{10 \cdot 17 \cdot 21}{4 \cdot 84} = \dfrac{3570}{336} = 10{,}625$. Ker je $21^2 = 441 > 10^2 + 17^2 = 389$, je trikotnik topokoten in oddajnik stoji zunaj trikotnika koč.« -/
theorem primer2_R {t : Affine.Triangle ℝ V} (h : Stranice t 10 17 21) :
    (∀ i, dist (t.points i) t.circumcenter = t.circumradius) ∧ t.circumradius = 10 * 17 * 21 / (4 * 84) ∧
    (10 * 17 * 21 / (4 * 84) : ℝ) = 3570 / 336 ∧ (3570 / 336 : ℝ) = 10.625 ∧
    ((21 : ℝ) ^ 2 = 441 ∧ (441 : ℝ) > 10 ^ 2 + 17 ^ 2 ∧ (10 : ℝ) ^ 2 + 17 ^ 2 = 389) ∧
    π / 2 < ∠ (t.points 0) (t.points 2) (t.points 1) ∧ t.circumcenter ∉ t.closedInterior := by
  refine ⟨t.dist_circumcenter_eq_circumradius, by rw [R_frac h, (primer2_ploscina h).2.2.2], by norm_num, by norm_num,
    ⟨by norm_num, by norm_num, by norm_num⟩, ?_, (O_lega h).1 (by norm_num)⟩
  refine (kot_iz_stranic (t.independent.injective.ne (by decide)) (t.independent.injective.ne (by decide))).2 ?_
  rw [h.2.1, dist_comm (t.points 2) (t.points 1), h.1, h.2.2]; norm_num

/-- Primer 2, korak 4: polmer včrtane krožnice je r = 84/24 = 3,5.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer2-r
besedilo: »$r = \dfrac{84}{24} = 3{,}5$« -/
theorem primer2_r {t : Affine.Triangle ℝ P} (h : Stranice t 10 17 21) : t.inradius = 84 / 24 ∧ (84 / 24 : ℝ) = 3.5 := by
  refine ⟨?_, by norm_num⟩
  rw [r_frac h, (primer2_ploscina h).2.2.2, show pol 10 17 21 = 24 by unfold pol; norm_num]

/-- Predpostavke. -/
example := primer2_s (t := trikS 10 17 21 (by norm_num [Mozne])) (trikS_ok _)
example := primer2_ploscina (t := trikS 10 17 21 (by norm_num [Mozne])) (trikS_ok _)
example := primer2_R (t := trikS 10 17 21 (by norm_num [Mozne])) (trikS_ok _)
example := primer2_r (t := trikS 10 17 21 (by norm_num [Mozne])) (trikS_ok _)

/-- Predpostavke (primer s topim kotom pri C: 10, 17, 21). -/
example := (sredisci (trikS 10 17 21 (by norm_num [Mozne]))).1 (Equiv.refl _) (primer2_R (trikS_ok _)).2.2.2.2.2.1

/-- Primer 3 in `RACUN`: 9, 10, 17 cm pri merilu 1 : 1000 so 90, 100, 170 m; s = 180, razlike 90, 80, 10,
S = √(180·90·80·10) = √12960000 = 3600 m² = 0,36 ha; kontrola: na načrtu s = 18, S = √(18·9·8·1) = 36 cm²,
36·100 = 3600; r = 3600/180 = 20 m.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3
besedilo: »Odgovor: parcela meri $3600\,\text{m}^2$ ($0{,}36\,\text{ha}$); okrogla gredica ima lahko polmer največ $20\,\text{m}$.« -/
theorem primer3 : (9 : ℝ) * 10 = 90 ∧ (10 : ℝ) * 10 = 100 ∧ (17 : ℝ) * 10 = 170 ∧ pol 90 100 170 = 180 ∧
    (180 : ℝ) - 90 = 90 ∧ (180 : ℝ) - 100 = 80 ∧ (180 : ℝ) - 170 = 10 ∧
    heron 90 100 170 = √(180 * 90 * 80 * 10) ∧ √((180 : ℝ) * 90 * 80 * 10) = √12960000 ∧
    √(12960000 : ℝ) = 3600 ∧ (3600 : ℝ) / 10000 = 36 / 100 ∧ pol 9 10 17 = 18 ∧
    heron 9 10 17 = √(18 * 9 * 8 * 1) ∧ √((18 : ℝ) * 9 * 8 * 1) = 36 ∧ (36 : ℝ) * 100 = 3600 ∧
    (3600 : ℝ) / 180 = 20 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by unfold pol; norm_num, by norm_num, by norm_num, by norm_num,
    by unfold heron pol; norm_num, by norm_num, ?_, by norm_num, by unfold pol; norm_num,
    by unfold heron pol; norm_num, ?_, by norm_num, by norm_num⟩
  · rw [show (12960000 : ℝ) = 3600 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  · rw [show (18 : ℝ) * 9 * 8 * 1 = 36 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Primer 3, formula: če ima načrt stranice a, b, c, ima trikotnik v naravi stranice 1000a, 1000b, 1000c; zanj sta S iz Heronove
formule in r = S/s s polobsegom s teh dolžin.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-formula
besedilo: »Dolžine v naravi so $1000$-krat večje. Nato $S = \sqrt{s(s - a)(s - b)(s - c)}$ in $r = \dfrac{S}{s}$.« -/
theorem primer3_formula {t : Affine.Triangle ℝ P} {a b c s : ℝ} (h : Stranice t (1000 * a) (1000 * b) (1000 * c))
    (hs : s = (1000 * a + 1000 * b + 1000 * c) / 2) :
    t.volume = √(s * (s - 1000 * a) * (s - 1000 * b) * (s - 1000 * c)) ∧ t.inradius = t.volume / s := by
  subst hs; exact ⟨(kolicine h).1, (kolicine h).2.1⟩

/-- Dolžina v naravi (v metrih) za x cm na načrtu v merilu 1 : 1000 (1 cm = 1/100 m). -/
noncomputable def vNaravi (x : ℝ) : ℝ := 1000 * (x * (1 / 100))

/-- Primer 3, korak 1: 1 cm na načrtu je 1000 cm = 10 m, zato so stranice 9, 10, 17 cm v naravi 90, 100, 170 m.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-dolzine
besedilo: »$1\,\text{cm}$ na načrtu je $1000\,\text{cm} = 10\,\text{m}$, zato $a = 90\,\text{m}$, $b = 100\,\text{m}$, $c = 170\,\text{m}$.« -/
theorem primer3_dolzine : vNaravi 1 = 1000 * (1 / 100) ∧ (1000 * (1 / 100) : ℝ) = 10 ∧ vNaravi 9 = 90 ∧
    vNaravi 10 = 100 ∧ vNaravi 17 = 170 := by unfold vNaravi; norm_num

/-- Primer 3, korak 2: s = (90 + 100 + 170)/2 = 180, razlike 90, 80, 10.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-s
besedilo: »$s = \dfrac{90 + 100 + 170}{2} = 180\,\text{m}$; razlike so $90$, $80$ in $10$.« -/
theorem primer3_s : pol 90 100 170 = (90 + 100 + 170) / 2 ∧ ((90 + 100 + 170) / 2 : ℝ) = 180 ∧ pol 90 100 170 - 90 = 90 ∧
    pol 90 100 170 - 100 = 80 ∧ pol 90 100 170 - 170 = 10 := by unfold pol; norm_num

/-- Primer 3, korak 3: S = √(180·90·80·10) = √12960000 = 3600 m², to je 0,36 ha (1 ha = 10 000 m²).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-ploscina
besedilo: »$S = \sqrt{180 \cdot 90 \cdot 80 \cdot 10} = \sqrt{12960000} = 3600$, torej $3600\,\text{m}^2 = 0{,}36\,\text{ha}$.« -/
theorem primer3_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 90 100 170) :
    t.volume = √(180 * 90 * 80 * 10) ∧ √((180 : ℝ) * 90 * 80 * 10) = √12960000 ∧ √(12960000 : ℝ) = 3600 ∧
    t.volume = 3600 ∧ (3600 / 10000 : ℝ) = 0.36 := by
  obtain ⟨-, -, -, -, -, -, -, h1, h2, h3, -⟩ := primer3
  exact ⟨by rw [(kolicine h).1, h1], h2, h3, by rw [(kolicine h).1, h1, h2, h3], by norm_num⟩

/-- Primer 3, korak 4: trikotnik 9, 10, 17 na načrtu ima s = 18 in S = √(18·9·8·1) = 36 cm²; 1 cm² načrta je 10·10 = 100 m²,
36·100 = 3600 m² pa je ploščina trikotnika 90, 100, 170 v naravi.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-kontrola
besedilo: »Kontrola po drugi poti: na načrtu je $s = 18$ in $S = \sqrt{18 \cdot 9 \cdot 8 \cdot 1} = 36\,\text{cm}^2$. Vsak $\text{cm}^2$ načrta je $10\,\text{m} \cdot 10\,\text{m} = 100\,\text{m}^2$, torej $3600\,\text{m}^2$. Ujema se.« -/
theorem primer3_kontrola {t u : Affine.Triangle ℝ P} (h : Stranice t 9 10 17) (hu : Stranice u 90 100 170) :
    pol 9 10 17 = 18 ∧ t.volume = √(18 * 9 * 8 * 1) ∧ √((18 : ℝ) * 9 * 8 * 1) = 36 ∧ (10 * 10 : ℝ) = 100 ∧
    t.volume * (10 * 10) = 3600 ∧ u.volume = t.volume * (10 * 10) := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, h1, h2, h3, -⟩ := primer3
  have e : t.volume = 36 := by rw [(kolicine h).1, h2, h3]
  exact ⟨h1, by rw [(kolicine h).1, h2], h3, by norm_num, by rw [e]; norm_num,
    by rw [e, (primer3_ploscina hu).2.2.2.1]; norm_num⟩

/-- Primer 3, korak 5: polmer včrtane krožnice (največje gredice) je r = 3600/180 = 20.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-r
besedilo: »Gredica: $r = \dfrac{3600}{180} = 20$, torej $20\,\text{m}$.« -/
theorem primer3_r {t : Affine.Triangle ℝ P} (h : Stranice t 90 100 170) :
    t.inradius = 3600 / 180 ∧ (3600 / 180 : ℝ) = 20 :=
  ⟨by rw [r_frac h, (primer3_ploscina h).2.2.2.1, primer3_s.1, primer3_s.2.1], by norm_num⟩

/-- Predpostavke. -/
example := primer3_formula (t := trikS (1000 * 9) (1000 * 10) (1000 * 17) (by norm_num [Mozne])) (trikS_ok _) rfl
example := primer3_ploscina (t := trikS 90 100 170 (by norm_num [Mozne])) (trikS_ok _)
example := primer3_kontrola (t := trikS 9 10 17 (by norm_num [Mozne])) (u := trikS 90 100 170 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)
example := primer3_r (t := trikS 90 100 170 (by norm_num [Mozne])) (trikS_ok _)

/-- Primer 4, korak 1: polobseg trikotnika 5, 12, 13 je 15.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer4-s
besedilo: »$s = \dfrac{5 + 12 + 13}{2} = 15$.« -/
theorem primer4_s {t : Affine.Triangle ℝ P} (h : Stranice t 5 12 13) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (5 + 12 + 13) / 2 ∧ ((5 + 12 + 13) / 2 : ℝ) = 15 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Primer 4, korak 2: S = √(15·10·3·2) = √900 = 30.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer4-ploscina
besedilo: »$S = \sqrt{15 \cdot 10 \cdot 3 \cdot 2} = \sqrt{900} = 30$, torej $30\,\text{km}^2$.« -/
theorem primer4_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 5 12 13) :
    t.volume = √(15 * 10 * 3 * 2) ∧ √((15 : ℝ) * 10 * 3 * 2) = √900 ∧ √(900 : ℝ) = 30 := by
  have h1 : heron 5 12 13 = √(15 * 10 * 3 * 2) := by unfold heron pol; norm_num
  exact ⟨by rw [(kolicine h).1, h1], by norm_num, by rw [show (900 : ℝ) = 30 ^ 2 by norm_num, sqrt_kv (by norm_num)]⟩

/-- Predpostavke. -/
example := primer4_s (t := trikS 5 12 13 (by norm_num [Mozne])) (trikS_ok _)
example := primer4_ploscina (t := trikS 5 12 13 (by norm_num [Mozne])) (trikS_ok _)

/-- Primer 3 (merilo): stranice v naravi so 1000-krat daljše, ploščina 1000²-krat večja: 36 cm² na načrtu je
36·1000² cm² = 3600 m² (kot `merilo` s k = 1000).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer3-merilo
besedilo: »Pri merilu $1 : 1000$ je ploščina v naravi $1000^2$-krat večja, ne $1000$-krat.« -/
theorem primer3_merilo : heron (1000 * 9) (1000 * 10) (1000 * 17) = 1000 ^ 2 * heron 9 10 17 :=
  merilo 9 10 17 1000

/-- Primer 4 (premisli) in `RACUN`: 5, 12, 13: s = 15, S = √(15·10·3·2) = √900 = 30, r = 30/15 = 2,
R = 5·12·13/(4·30) = 6,5 = 13/2; 5² + 12² = 13².
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#primer4
besedilo: »$r = \dfrac{30}{15} = 2\,\text{km}$ in $R = \dfrac{5 \cdot 12 \cdot 13}{4 \cdot 30} = 6{,}5\,\text{km}$.« -/
theorem primer4 : pol 5 12 13 = 15 ∧ heron 5 12 13 = √(15 * 10 * 3 * 2) ∧ √((15 : ℝ) * 10 * 3 * 2) = √900 ∧
    √(900 : ℝ) = 30 ∧ (30 : ℝ) / 15 = 2 ∧ (5 : ℝ) * 12 * 13 / (4 * 30) = 65 / 10 ∧ (65 / 10 : ℝ) = 13 / 2 ∧
    (5 : ℝ) ^ 2 + 12 ^ 2 = 13 ^ 2 := by
  refine ⟨by unfold pol; norm_num, by unfold heron pol; norm_num, by norm_num, ?_, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  rw [show (900 : ℝ) = 30 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Pogoste napake: z obsegom namesto polobsega pri 3, 4, 5 dobimo √(12·9·8·7) = √6048 ≈ 77,8 ≠ 6; S/o je
polovica r = S/s; produkt pri 5, 5, 6 je 144 = S², ploščina pa 12.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#napake-obseg
besedilo: »Kdor v formulo vstavi $o = a + b + c$, dobi pri trikotniku $3$, $4$, $5$ napačno $\sqrt{12 \cdot 9 \cdot 8 \cdot 7} \approx 77{,}8$ namesto $6$.« -/
theorem napake : |√((12 : ℝ) * 9 * 8 * 7) - 778 / 10| < 5 / 100 ∧ (∀ S s : ℝ, S / (2 * s) = (S / s) / 2) ∧
    pol 5 5 6 * (pol 5 5 6 - 5) * (pol 5 5 6 - 5) * (pol 5 5 6 - 6) = 144 ∧ heron 5 5 6 = 12 := by
  refine ⟨?_, fun S s => by ring, by unfold pol; norm_num, ?_⟩
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, Real.lt_sqrt (by norm_num)]; norm_num
    · rw [sub_lt_iff_lt_add, Real.sqrt_lt' (by norm_num)]; norm_num
  · unfold heron pol; rw [show ((5 : ℝ) + 5 + 6) / 2 * ((5 + 5 + 6) / 2 - 5) * ((5 + 5 + 6) / 2 - 5) *
      ((5 + 5 + 6) / 2 - 6) = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Naloga 1 in `RACUN`: 25, 29, 6: s = 30, razlike 5, 1, 24, S = √(30·5·1·24) = √3600 = 60, v_c = 2S/c =
2·60/6 = 20 (in to je edina rešitev S = c·v_c/2).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga1
besedilo: »Odgovor: višina na stranico $c$ meri $20\,\text{cm}$.« -/
theorem naloga1 : pol 25 29 6 = 30 ∧ (30 : ℝ) - 25 = 5 ∧ (30 : ℝ) - 29 = 1 ∧ (30 : ℝ) - 6 = 24 ∧
    heron 25 29 6 = √(30 * 5 * 1 * 24) ∧ √((30 : ℝ) * 5 * 1 * 24) = √3600 ∧ √(3600 : ℝ) = 60 ∧
    (2 : ℝ) * 60 / 6 = 20 ∧ ∀ v : ℝ, 60 = 6 * v / 2 ↔ v = 20 := by
  refine ⟨by unfold pol; norm_num, by norm_num, by norm_num, by norm_num, by unfold heron pol; norm_num,
    by norm_num, ?_, by norm_num, fun v => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
  rw [show (3600 : ℝ) = 60 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Naloga 1, korak 1: polobseg trikotnika 25, 29, 6 je 30.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga1-s
besedilo: »Polobseg: $s = \dfrac{25 + 29 + 6}{2}\,\text{cm} = 30\,\text{cm}$.« -/
theorem naloga1_s {t : Affine.Triangle ℝ P} (h : Stranice t 25 29 6) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (25 + 29 + 6) / 2 ∧ ((25 + 29 + 6) / 2 : ℝ) = 30 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Naloga 1, korak 2: razlike 5, 1, 24 in S = √(30·5·1·24) = √3600 = 60.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga1-ploscina
besedilo: »Razlike so $s - a = 5\,\text{cm}$, $s - b = 1\,\text{cm}$ in $s - c = 24\,\text{cm}$, zato je po Heronovi formuli $S = \sqrt{30 \cdot 5 \cdot 1 \cdot 24}\,\text{cm}^2 = \sqrt{3600}\,\text{cm}^2 = 60\,\text{cm}^2$.« -/
theorem naloga1_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 25 29 6) :
    pol 25 29 6 - 25 = 5 ∧ pol 25 29 6 - 29 = 1 ∧ pol 25 29 6 - 6 = 24 ∧ t.volume = √(30 * 5 * 1 * 24) ∧
    √((30 : ℝ) * 5 * 1 * 24) = √3600 ∧ √(3600 : ℝ) = 60 ∧ t.volume = 60 := by
  obtain ⟨-, -, -, -, h1, h2, h3, -⟩ := naloga1
  exact ⟨by unfold pol; norm_num, by unfold pol; norm_num, by unfold pol; norm_num, by rw [(kolicine h).1, h1], h2, h3,
    by rw [(kolicine h).1, h1, h2, h3]⟩

/-- Naloga 1, korak 3: iz S = c·v_c/2 (v_c je višina `height 2` iz C na AB) sledi v_c = 2S/c = 2·60/6 = 20.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga1-visina
besedilo: »Iz $S = \dfrac{c \cdot v_c}{2}$ sledi $v_c = \dfrac{2S}{c} = \dfrac{2 \cdot 60}{6}\,\text{cm} = 20\,\text{cm}$.« -/
theorem naloga1_visina {t : Affine.Triangle ℝ P} (h : Stranice t 25 29 6) :
    t.volume = 6 * t.height 2 / 2 ∧ t.height 2 = 2 * t.volume / 6 ∧ t.height 2 = 2 * 60 / 6 ∧ (2 * 60 / 6 : ℝ) = 20 := by
  have h1 := (Evklid.Generatorji.Obrazci8.ploscina_visina t).2.1
  rw [h.2.2] at h1
  have h2 := (naloga1_ploscina h).2.2.2.2.2.2
  exact ⟨h1, by linarith, by linarith, by norm_num⟩

/-- Predpostavke. -/
example := naloga1_s (t := trikS 25 29 6 (by norm_num [Mozne])) (trikS_ok _)
example := naloga1_ploscina (t := trikS 25 29 6 (by norm_num [Mozne])) (trikS_ok _)
example := naloga1_visina (t := trikS 25 29 6 (by norm_num [Mozne])) (trikS_ok _)

/-- Pomožno: meje za √50,5856.
pomozno – orodje: meje za √50,5856 -/
theorem meje_S : (7112355 / 1000000 : ℝ) < √(505856 / 10000) ∧ √(505856 / 10000) < 7112356 / 1000000 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Naloga 2 a), b), c) in `RACUN`: s = 6,4, razlike 3,2, 1,9, 1,3; produkt 50,5856; S = √50,5856 ≈ 7,1124 ≈ 7,11;
r = S/6,4 ≈ 1,1113 ≈ 1,11; R = 3,2·4,5·5,1/(4S) = 73,44/(4S) ≈ 2,5814 ≈ 2,58 (točna 4S je ≈ 28,4494).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2
besedilo: »a) jadro meri približno $7{,}11\,\text{m}^2$; b) znak ima lahko polmer približno $1{,}11\,\text{m}$; c) polmer očrtane krožnice je približno $2{,}58\,\text{m}$« -/
theorem naloga2 :
    pol (32 / 10) (45 / 10) (51 / 10) = 64 / 10 ∧ (64 / 10 : ℝ) - 32 / 10 = 32 / 10 ∧
    (64 / 10 : ℝ) - 45 / 10 = 19 / 10 ∧ (64 / 10 : ℝ) - 51 / 10 = 13 / 10 ∧
    (64 / 10 : ℝ) * (32 / 10) * (19 / 10) * (13 / 10) = 505856 / 10000 ∧
    heron (32 / 10) (45 / 10) (51 / 10) = √(505856 / 10000) ∧
    |√(505856 / 10000 : ℝ) - 71124 / 10000| < 5 / 100000 ∧ |√(505856 / 10000 : ℝ) - 711 / 100| < 5 / 1000 ∧
    |√(505856 / 10000 : ℝ) / (64 / 10) - 11113 / 10000| < 5 / 100000 ∧
    |√(505856 / 10000 : ℝ) / (64 / 10) - 111 / 100| < 5 / 1000 ∧
    (32 / 10 : ℝ) * (45 / 10) * (51 / 10) = 7344 / 100 ∧
    |4 * √(505856 / 10000 : ℝ) - 284494 / 10000| < 5 / 100000 ∧
    |(7344 / 100 : ℝ) / (4 * √(505856 / 10000)) - 25814 / 10000| < 5 / 100000 ∧
    |(7344 / 100 : ℝ) / (4 * √(505856 / 10000)) - 258 / 100| < 5 / 1000 := by
  obtain ⟨l, u⟩ := meje_S
  have hpos : 0 < √(505856 / 10000 : ℝ) := by linarith
  refine ⟨by unfold pol; norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by unfold heron pol; norm_num, ?_, ?_, ?_, ?_, by norm_num, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; nlinarith
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; nlinarith

/-- Naloga 2, korak 1: polobseg jadra 3,2; 4,5; 5,1 je 6,4.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-s
besedilo: »a) Polobseg: $s = \dfrac{3{,}2 + 4{,}5 + 5{,}1}{2}\,\text{m} = 6{,}4\,\text{m}$.« -/
theorem naloga2_s {t : Affine.Triangle ℝ P} (h : Stranice t (32 / 10) (45 / 10) (51 / 10)) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (3.2 + 4.5 + 5.1) / 2 ∧ ((3.2 + 4.5 + 5.1) / 2 : ℝ) = 6.4 := ⟨by rw [h.1, h.2.1, h.2.2]; norm_num, by norm_num⟩

/-- Naloga 2, korak 2: razlike s − a = 3,2, s − b = 1,9, s − c = 1,3.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-razlike
besedilo: »a) Razlike: $s - a = 3{,}2\,\text{m}$; $s - b = 1{,}9\,\text{m}$; $s - c = 1{,}3\,\text{m}$.« -/
theorem naloga2_razlike : pol 3.2 4.5 5.1 - 3.2 = 3.2 ∧ pol 3.2 4.5 5.1 - 4.5 = 1.9 ∧ pol 3.2 4.5 5.1 - 5.1 = 1.3 := by
  unfold pol; norm_num

/-- Naloga 2, korak 3: S = √(6,4·3,2·1,9·1,3) = √50,5856 ≈ 7,1124 ≈ 7,11.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-ploscina
besedilo: »a) $S = \sqrt{6{,}4 \cdot 3{,}2 \cdot 1{,}9 \cdot 1{,}3}\,\text{m}^2 = \sqrt{50{,}5856}\,\text{m}^2 \approx 7{,}1124\,\text{m}^2 \approx 7{,}11\,\text{m}^2$.« -/
theorem naloga2_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t (32 / 10) (45 / 10) (51 / 10)) :
    t.volume = √(6.4 * 3.2 * 1.9 * 1.3) ∧ √((6.4 : ℝ) * 3.2 * 1.9 * 1.3) = √50.5856 ∧
    |t.volume - 7.1124| < 0.00005 ∧ |t.volume - 7.11| < 0.005 := by
  obtain ⟨-, -, -, -, -, h1, h2, h3, -⟩ := naloga2
  have e := (kolicine h).1
  rw [h1] at e
  refine ⟨by rw [e]; norm_num, by norm_num, ?_, ?_⟩
  · rw [e]; norm_num at h2 ⊢; exact h2
  · rw [e]; norm_num at h3 ⊢; exact h3

/-- Naloga 2, korak 4: polmer včrtanega kroga r = S/s ≈ 7,1124/6,4 ≈ 1,1113 ≈ 1,11 (vsi približki so na zapisana mesta).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-r
besedilo: »$r = \dfrac{S}{s} \approx \dfrac{7{,}1124}{6{,}4}\,\text{m} \approx 1{,}1113\,\text{m} \approx 1{,}11\,\text{m}$« -/
theorem naloga2_r {t : Affine.Triangle ℝ P} (h : Stranice t (32 / 10) (45 / 10) (51 / 10)) :
    t.inradius = t.volume / pol (32 / 10) (45 / 10) (51 / 10) ∧ |t.inradius - 7.1124 / 6.4| < 0.00005 ∧
    |t.inradius - 1.1113| < 0.00005 ∧ |t.inradius - 1.11| < 0.005 := by
  obtain ⟨h0, -, -, -, -, h1, h2, -, h3, h4, -⟩ := naloga2
  have e := r_frac h
  refine ⟨e, ?_⟩
  rw [(kolicine h).1, h1, h0] at e
  rw [e]
  refine ⟨?_, by norm_num at h3 ⊢; exact h3, by norm_num at h4 ⊢; exact h4⟩
  rw [abs_lt] at h2 ⊢; constructor <;> linarith [h2.1, h2.2]

/-- Naloga 2, korak 5: R = abc/(4S) ≈ 3,2·4,5·5,1/(4·7,1124) = 73,44/28,4496 ≈ 2,5814 ≈ 2,58 (3,2·4,5·5,1 = 73,44;
4·7,1124 = 28,4496).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-r-velik
besedilo: »c) $R = \dfrac{abc}{4S} \approx \dfrac{3{,}2 \cdot 4{,}5 \cdot 5{,}1}{4 \cdot 7{,}1124}\,\text{m} = \dfrac{73{,}44}{28{,}4496}\,\text{m} \approx 2{,}5814\,\text{m} \approx 2{,}58\,\text{m}$.« -/
theorem naloga2_R {t : Affine.Triangle ℝ P} (h : Stranice t (32 / 10) (45 / 10) (51 / 10)) :
    t.circumradius = 32 / 10 * (45 / 10) * (51 / 10) / (4 * t.volume) ∧
    |t.circumradius - 3.2 * 4.5 * 5.1 / (4 * 7.1124)| < 0.00005 ∧ (3.2 * 4.5 * 5.1 : ℝ) = 73.44 ∧
    (4 * 7.1124 : ℝ) = 28.4496 ∧ |t.circumradius - 73.44 / 28.4496| < 0.00005 ∧
    |t.circumradius - 2.5814| < 0.00005 ∧ |t.circumradius - 2.58| < 0.005 := by
  obtain ⟨-, -, -, -, -, h1, -, -, -, -, h5, -, h7, h8⟩ := naloga2
  have e := R_frac h
  have eS := (kolicine h).1
  rw [h1] at eS
  obtain ⟨l, u⟩ := meje_S
  refine ⟨e, ?_⟩
  rw [eS, h5] at e
  rw [e]
  have hS : (0 : ℝ) < √(505856 / 10000) := by linarith
  have k : ∀ q : ℝ, 2.58139 < q → q < 2.58143 → |7344 / 100 / (4 * √(505856 / 10000)) - q| < 0.00005 := by
    intro q q1 q2
    have k1 : 2.58140 < 7344 / 100 / (4 * √(505856 / 10000)) := by rw [lt_div_iff₀ (by positivity)]; linarith
    have k2 : 7344 / 100 / (4 * √(505856 / 10000)) < 2.58143 := by rw [div_lt_iff₀ (by positivity)]; linarith
    rw [abs_lt]; constructor <;> linarith
  refine ⟨k _ (by norm_num) (by norm_num), by norm_num, by norm_num, k _ (by norm_num) (by norm_num),
    by norm_num at h7 ⊢; exact h7, by norm_num at h8 ⊢; exact h8⟩

/-- Naloga 2 d): jadro je ostrokoten trikotnik (kvadrat vsake stranice je manjši od vsote kvadratov drugih dveh, zato so vsi koti
ostri) in središče očrtane krožnice leži v njegovi notranjosti.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2-o-znotraj
besedilo: »Jadro je ostrokoten trikotnik, zato središče očrtane krožnice leži znotraj jadra.« -/
theorem naloga2_O {t : Affine.Triangle ℝ V} (h : Stranice t (32 / 10) (45 / 10) (51 / 10)) :
    ∠ (t.points 0) (t.points 2) (t.points 1) < π / 2 ∧ ∠ (t.points 1) (t.points 0) (t.points 2) < π / 2 ∧
    ∠ (t.points 2) (t.points 1) (t.points 0) < π / 2 ∧ t.circumcenter ∈ t.interior := by
  have ne : ∀ i j : Fin 3, i ≠ j → t.points i ≠ t.points j := fun i j hij => t.independent.injective.ne hij
  have h1 := h.1; have h2 := h.2.1; have h3 := h.2.2
  have h1' := (dist_comm _ _).trans h1; have h2' := (dist_comm _ _).trans h2; have h3' := (dist_comm _ _).trans h3
  refine ⟨(kot_iz_stranic (ne _ _ (by decide)) (ne _ _ (by decide))).1 (by rw [h2, h1', h3]; norm_num),
    (kot_iz_stranic (ne _ _ (by decide)) (ne _ _ (by decide))).1 (by rw [h1, h3, h2']; norm_num),
    (kot_iz_stranic (ne _ _ (by decide)) (ne _ _ (by decide))).1 (by rw [h2, h1, h3']; norm_num),
    (O_lega h).2 (by norm_num) (by norm_num) (by norm_num)⟩

/-- Predpostavke. -/
example := naloga2_s (t := trikS (32 / 10) (45 / 10) (51 / 10) (by norm_num [Mozne])) (trikS_ok _)
example := naloga2_ploscina (t := trikS (32 / 10) (45 / 10) (51 / 10) (by norm_num [Mozne])) (trikS_ok _)
example := naloga2_r (t := trikS (32 / 10) (45 / 10) (51 / 10) (by norm_num [Mozne])) (trikS_ok _)
example := naloga2_R (t := trikS (32 / 10) (45 / 10) (51 / 10) (by norm_num [Mozne])) (trikS_ok _)
example := naloga2_O (t := trikS (32 / 10) (45 / 10) (51 / 10) (by norm_num [Mozne])) (trikS_ok _)

/-- Naloga 2 d) in `RACUN`: c² = 5,1² = 26,01 < a² + b² = 3,2² + 4,5² = 10,24 + 20,25 = 30,49 (kot γ je oster,
`kot_iz_stranic`).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#naloga2d
besedilo: »$c^2 = 26{,}01 < a^2 + b^2 = 10{,}24 + 20{,}25 = 30{,}49$« -/
theorem naloga2d : (51 / 10 : ℝ) ^ 2 = 2601 / 100 ∧ (32 / 10 : ℝ) ^ 2 + (45 / 10) ^ 2 = 1024 / 100 + 2025 / 100 ∧
    (1024 / 100 : ℝ) + 2025 / 100 = 3049 / 100 ∧ (2601 / 100 : ℝ) < 3049 / 100 := by norm_num

/-- Korak za korakom (13, 14, 15) in `RACUN`: s = 21, razlike 8, 7, 6, S = √(21·8·7·6) = 84, r = 84/21 = 4,
R = 13·14·15/(4·84) = 8,125; kontrola √(13² − 5²) = √(15² − 9²) = 12, 5 + 9 = 14, 14·12/2 = 84.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-za-korakom
besedilo: »| polobseg | $\frac{13 + 14 + 15}{2}$ | $s = 21$ | | razlike | $21 - 13$, $21 - 14$, $21 - 15$ | $8$, $7$, $6$ | | ploščina | $\sqrt{21 \cdot 8 \cdot 7 \cdot 6}$ | $S = 84$ | | včrtana | $\frac{84}{21}$ | $r = 4$ | | očrtana | $\frac{13 \cdot 14 \cdot 15}{4 \cdot 84}$ | $R = 8{,}125$ |« -/
theorem korak_za_korakom : pol 13 14 15 = 21 ∧ (21 : ℝ) - 13 = 8 ∧ (21 : ℝ) - 14 = 7 ∧ (21 : ℝ) - 15 = 6 ∧
    heron 13 14 15 = 84 ∧ (84 : ℝ) / 21 = 4 ∧ (13 : ℝ) * 14 * 15 / (4 * 84) = 8125 / 1000 ∧
    √((13 : ℝ) ^ 2 - 5 ^ 2) = 12 ∧ √((15 : ℝ) ^ 2 - 9 ^ 2) = 12 ∧ (5 : ℝ) + 9 = 14 ∧ (14 : ℝ) * 12 / 2 = 84 := by
  refine ⟨by unfold pol; norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num, ?_, ?_,
    by norm_num, by norm_num⟩
  · unfold heron pol
    rw [show ((13 : ℝ) + 14 + 15) / 2 * ((13 + 14 + 15) / 2 - 13) * ((13 + 14 + 15) / 2 - 14) *
      ((13 + 14 + 15) / 2 - 15) = 84 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  · rw [show (13 : ℝ) ^ 2 - 5 ^ 2 = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  · rw [show (15 : ℝ) ^ 2 - 9 ^ 2 = 12 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Korak za korakom, polobseg trikotnika 13, 14, 15.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-s
besedilo: »| polobseg | $\frac{13 + 14 + 15}{2}$ | $s = 21$ |« -/
theorem korak_s {t : Affine.Triangle ℝ P} (h : Stranice t 13 14 15) :
    (dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1)) / 2 =
      (13 + 14 + 15) / 2 ∧ ((13 + 14 + 15) / 2 : ℝ) = 21 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Korak za korakom, ploščina: S = √(21·8·7·6) = 84.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-ploscina
besedilo: »| ploščina | $\sqrt{21 \cdot 8 \cdot 7 \cdot 6}$ | $S = 84$ |« -/
theorem korak_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 13 14 15) :
    t.volume = √(21 * 8 * 7 * 6) ∧ t.volume = 84 := by
  refine ⟨?_, (kolicine h).1.trans korak_za_korakom.2.2.2.2.1⟩
  rw [(kolicine h).1]; unfold heron pol; norm_num

/-- Korak za korakom, včrtana krožnica: r = 84/21 = 4.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-r
besedilo: »| včrtana | $\frac{84}{21}$ | $r = 4$ |« -/
theorem korak_r {t : Affine.Triangle ℝ P} (h : Stranice t 13 14 15) : t.inradius = 84 / 21 ∧ (84 / 21 : ℝ) = 4 :=
  ⟨by rw [r_frac h, (korak_ploscina h).2, korak_za_korakom.1], by norm_num⟩

/-- Korak za korakom, očrtana krožnica: R = 13·14·15/(4·84) = 8,125.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-r-velik
besedilo: »| očrtana | $\frac{13 \cdot 14 \cdot 15}{4 \cdot 84}$ | $R = 8{,}125$ |« -/
theorem korak_R {t : Affine.Triangle ℝ P} (h : Stranice t 13 14 15) :
    t.circumradius = 13 * 14 * 15 / (4 * 84) ∧ (13 * 14 * 15 / (4 * 84) : ℝ) = 8.125 :=
  ⟨by rw [R_frac h, (korak_ploscina h).2], by norm_num⟩

/-- Korak za korakom, kontrola: višina na stranico 14 (`height 1`) je 12, razdeli jo na 5 in 9 (5 + 9 = 14, 5² + 12² = 13²,
9² + 12² = 15²), ploščina je 14·12/2 = 84.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#korak-kontrola
besedilo: »višina $12$ na stranico $14$ jo razdeli na $5$ in $9$, saj sta $5$, $12$, $13$ in $9$, $12$, $15$ pravokotna trikotnika. Ploščina je $\dfrac{14 \cdot 12}{2} = 84$.« -/
theorem korak_kontrola {t : Affine.Triangle ℝ P} (h : Stranice t 13 14 15) :
    t.height 1 = 12 ∧ (5 + 9 : ℝ) = 14 ∧ (5 : ℝ) ^ 2 + 12 ^ 2 = 13 ^ 2 ∧ (9 : ℝ) ^ 2 + 12 ^ 2 = 15 ^ 2 ∧
    dist (t.points 2) (t.altitudeFoot 1) = 5 ∧ dist (t.points 0) (t.altitudeFoot 1) = 9 ∧
    t.volume = 14 * 12 / 2 ∧ (14 * 12 / 2 : ℝ) = 84 := by
  have h1 := t.volume_eq_height_mul (i₁ := 1) (i₂ := 2) (i₃ := 0) (by decide) (by decide) (by decide)
  rw [h.2.1, (korak_ploscina h).2] at h1
  have hh : t.height 1 = 12 := by linarith
  have k : ∀ i : Fin 3, i ≠ 1 → dist (t.points 1) (t.points i) ^ 2 = 12 ^ 2 + dist (t.points i) (t.altitudeFoot 1) ^ 2 := by
    intro i hi
    have h2 := t.inner_vsub_altitudeFoot_vsub_altitudeFoot_eq_zero (i := 1) (j := i) hi.symm
    have h3 : dist (t.points 1) (t.altitudeFoot 1) = 12 := hh
    rw [← h3, dist_eq_norm_vsub V, dist_eq_norm_vsub V (t.points 1) (t.altitudeFoot 1),
      dist_eq_norm_vsub V (t.points i) (t.altitudeFoot 1), ← vsub_sub_vsub_cancel_right (t.points 1) (t.points i)
      (t.altitudeFoot 1), norm_sub_sq_real, real_inner_comm]
    have h4 := h2
    simp only at h4
    rw [h4]; ring
  have k2 := k 2 (by decide)
  have k0 := k 0 (by decide)
  rw [h.1] at k2
  rw [dist_comm, h.2.2] at k0
  refine ⟨hh, by norm_num, by norm_num, by norm_num, ?_, ?_, by rw [(korak_ploscina h).2]; norm_num, by norm_num⟩
  · nlinarith [dist_nonneg (x := t.points 2) (y := t.altitudeFoot 1)]
  · nlinarith [dist_nonneg (x := t.points 0) (y := t.altitudeFoot 1)]

/-- Predpostavke. -/
example := korak_s (t := trikS 13 14 15 (by norm_num [Mozne])) (trikS_ok _)
example := korak_ploscina (t := trikS 13 14 15 (by norm_num [Mozne])) (trikS_ok _)
example := korak_r (t := trikS 13 14 15 (by norm_num [Mozne])) (trikS_ok _)
example := korak_R (t := trikS 13 14 15 (by norm_num [Mozne])) (trikS_ok _)
example := korak_kontrola (t := trikS 13 14 15 (by norm_num [Mozne])) (trikS_ok _)

/-! ## Preveri se -/

/-- Preveri se 1: S = ab/2 ne velja za poljuben trikotnik (5, 5, 6: 12,5 ≠ 12 = Heron).
pomozno – razlaga kviza 1 pove splošno »ab/2 le za kateti«, izrek dokaže le protiprimer 5, 5, 6 (12,5 ≠ 12) -/
theorem kviz1 : (5 : ℝ) * 5 / 2 ≠ heron 5 5 6 := by
  rw [(napake).2.2.2]; norm_num

/-- Preveri se 1: Heronova formula da ploščino vsakega trikotnika (s stranicami a, b, c).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz1-heron
besedilo: »To je Heronova formula; velja za vsak trikotnik.« -/
theorem kviz1_heron {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) : t.volume = heron a b c := (kolicine h).1

/-- Preveri se 1: S = c·v_c/2 velja v vsakem trikotniku (v_c je višina iz C).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz1-visina
besedilo: »Osnovnica krat pripadajoča višina, deljeno z $2$, velja vedno.« -/
theorem kviz1_visina {t : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) : t.volume = c * t.height 2 / 2 := by
  rw [← h.2.2]; exact (Evklid.Generatorji.Obrazci8.ploscina_visina t).2.1

/-- Predpostavke. -/
example := kviz1_heron (t := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _)
example := kviz1_visina (t := trikS 5 5 6 (by norm_num [Mozne])) (trikS_ok _)

/-- Preveri se 2, odgovor 2: dolžine se podvojijo, ploščina pa pomnoži z 2² = 4 (in zato ne z 2).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz2-dva
besedilo: »Podvojijo se dolžine, ploščina pa raste s kvadratom: $2^2 = 4$.« -/
theorem kviz2_dva {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) (hu : Stranice u (2 * a) (2 * b) (2 * c)) :
    u.volume = 2 ^ 2 * t.volume ∧ (2 ^ 2 : ℝ) = 4 ∧ u.volume ≠ 2 * t.volume := by
  have hS : 0 < t.volume := t.volume_pos
  have e : u.volume = 2 ^ 2 * t.volume := by rw [(kolicine h).1, (kolicine hu).1, merilo]
  exact ⟨e, by norm_num, by rw [e]; intro h; linarith⟩

/-- Preveri se 2, odgovor 16: produkt pod korenom se pomnoži s 16, ploščina pa s √16 = 4 (in zato ne s 16).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz2-sestnajst
besedilo: »Pod korenom se res pojavi faktor $16$, a ploščina je koren tega: $\sqrt{16} = 4$.« -/
theorem kviz2_sestnajst {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c)
    (hu : Stranice u (2 * a) (2 * b) (2 * c)) :
    pol (2 * a) (2 * b) (2 * c) * (pol (2 * a) (2 * b) (2 * c) - 2 * a) * (pol (2 * a) (2 * b) (2 * c) - 2 * b) *
      (pol (2 * a) (2 * b) (2 * c) - 2 * c) = 16 * (pol a b c * (pol a b c - a) * (pol a b c - b) * (pol a b c - c)) ∧
    u.volume = √16 * t.volume ∧ √(16 : ℝ) = 4 ∧ u.volume ≠ 16 * t.volume := by
  have hS : 0 < t.volume := t.volume_pos
  have h4 : √(16 : ℝ) = 4 := by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  obtain ⟨e, e2, -⟩ := kviz2_dva h hu
  rw [e2] at e
  exact ⟨by unfold pol; ring, by rw [h4, e], h4, by rw [e]; intro h; linarith⟩

/-- Predpostavke. -/
example := kviz2_dva (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS (2 * 3) (2 * 4) (2 * 5) (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)
example := kviz2_sestnajst (t := trikS 3 4 5 (by norm_num [Mozne])) (u := trikS (2 * 3) (2 * 4) (2 * 5) (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)

/-- Preveri se 2: podvojene stranice ⇒ ploščina 2² = 4-krat večja. Dokazana je ta enakost; da faktor ni 2, 8 ali 16
(16 = 2⁴ je pod korenom), sledi iz nje za vsak trikotnik s ploščino S ≠ 0 (ni zapisano posebej).
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz2
besedilo: »Polobseg in vse razlike se podvojijo, zato je pod korenom $2^4 = 16$-krat več in ploščina $\sqrt{16} = 4$-krat večja.« -/
theorem kviz2 (a b c : ℝ) : heron (2 * a) (2 * b) (2 * c) = 4 * heron a b c := by
  rw [merilo a b c 2]; norm_num

/-- Preveri se 3 in `RACUN`: 7, 15, 20: o = 42, S = √(21·14·6·1) = √1764 = 42, napačno S/o = 1, pravilno
r = S/s = 42/21 = 2.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz3
besedilo: »V formuli je polobseg: $r = \dfrac{S}{s} = \dfrac{42}{21} = 2$.« -/
theorem kviz3 : (7 : ℝ) + 15 + 20 = 42 ∧ heron 7 15 20 = √(21 * 14 * 6 * 1) ∧ √((21 : ℝ) * 14 * 6 * 1) = √1764 ∧
    √(1764 : ℝ) = 42 ∧ (42 : ℝ) / 42 = 1 ∧ (42 : ℝ) / 21 = 2 := by
  refine ⟨by norm_num, by unfold heron pol; norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [show (1764 : ℝ) = 42 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Preveri se 3, korak 1: obseg trikotnika 7, 15, 20 je 42.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz3-obseg
besedilo: »Obseg $7 + 15 + 20 = 42$ je pravilen« -/
theorem kviz3_obseg {t : Affine.Triangle ℝ P} (h : Stranice t 7 15 20) :
    dist (t.points 1) (t.points 2) + dist (t.points 2) (t.points 0) + dist (t.points 0) (t.points 1) = 7 + 15 + 20 ∧
    (7 + 15 + 20 : ℝ) = 42 := ⟨by rw [h.1, h.2.1, h.2.2], by norm_num⟩

/-- Preveri se 3, korak 2: polobseg je 21 in ploščina S = 42.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz3-ploscina
besedilo: »V koraku 2 je pravilno uporabljen polobseg $21$; $S = 42$ drži.« -/
theorem kviz3_ploscina {t : Affine.Triangle ℝ P} (h : Stranice t 7 15 20) : pol 7 15 20 = 21 ∧ t.volume = 42 := by
  refine ⟨by unfold pol; norm_num, ?_⟩
  obtain ⟨-, h1, h2, h3, -⟩ := kviz3
  rw [(kolicine h).1, h1, h2, h3]

/-- Preveri se 3, napaka: S/o (o je obseg) je polovica pravega polmera r, zato nikoli ni enako r; pri 7, 15, 20 da 1 namesto 2.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz3-napaka
besedilo: »Napaka je: $r = \dfrac{S}{o}$ ni prava formula, rezultat je za polovico premajhen.« -/
theorem kviz3_napaka {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t a b c) (hu : Stranice u 7 15 20) :
    t.volume / (a + b + c) = t.inradius / 2 ∧ t.volume / (a + b + c) ≠ t.inradius ∧
    u.volume / (7 + 15 + 20) = 1 ∧ u.inradius = 2 := by
  have hr : 0 < t.inradius := t.inradius_pos
  have e : t.volume / (a + b + c) = t.inradius / 2 := by rw [r_frac h, pol, div_div]; congr 1; ring
  obtain ⟨h1, h2⟩ := kviz3_ploscina hu
  exact ⟨e, by rw [e]; intro h; linarith, by rw [h2]; norm_num, by rw [r_frac hu, h1, h2]; norm_num⟩

/-- Predpostavke. -/
example := kviz3_obseg (t := trikS 7 15 20 (by norm_num [Mozne])) (trikS_ok _)
example := kviz3_ploscina (t := trikS 7 15 20 (by norm_num [Mozne])) (trikS_ok _)
example := kviz3_napaka (t := trikS 7 15 20 (by norm_num [Mozne])) (u := trikS 7 15 20 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)

/-- Preveri se 4 in `RACUN`: 10, 10, 12: s = 16, S = √(16·6·6·4) = 48, R = 10·10·12/(4·48) = 1200/192 = 6,25;
r = 48/16 = 3, polovica najdaljše 6, z 2S v imenovalcu 12,5.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz4
besedilo: »$s = 16$, $S = \sqrt{16 \cdot 6 \cdot 6 \cdot 4} = 48$, $R = \dfrac{10 \cdot 10 \cdot 12}{4 \cdot 48} = \dfrac{1200}{192} = 6{,}25\,\text{cm}$.« -/
theorem kviz4 : pol 10 10 12 = 16 ∧ heron 10 10 12 = √(16 * 6 * 6 * 4) ∧ √((16 : ℝ) * 6 * 6 * 4) = 48 ∧
    (10 : ℝ) * 10 * 12 / (4 * 48) = 1200 / 192 ∧ (1200 / 192 : ℝ) = 625 / 100 ∧ (48 : ℝ) / 16 = 3 ∧
    (12 : ℝ) / 2 = 6 ∧ (10 : ℝ) * 10 * 12 / (2 * 48) = 125 / 10 := by
  refine ⟨by unfold pol; norm_num, by unfold heron pol; norm_num, ?_, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  rw [show (16 : ℝ) * 6 * 6 * 4 = 48 ^ 2 by norm_num, sqrt_kv (by norm_num)]

/-- Pomožno: trikotnik 10, 10, 12 ima S = 48 in R = 6,25.
pomozno – orodje (trikotnik 10, 10, 12) -/
theorem kol101012 {t : Affine.Triangle ℝ P} (h : Stranice t 10 10 12) : t.volume = 48 ∧ t.circumradius = 6.25 := by
  obtain ⟨-, h1, h2, -⟩ := kviz4
  have e : t.volume = 48 := by rw [(kolicine h).1, h1, h2]
  exact ⟨e, by rw [R_frac h, e]; norm_num⟩

/-- Preveri se 4, odgovor 3: 3 je polmer včrtane krožnice r = S/s, ne R.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz4-tri
besedilo: »To je polmer včrtane krožnice $r = \dfrac{S}{s}$.« -/
theorem kviz4_tri {t : Affine.Triangle ℝ P} (h : Stranice t 10 10 12) :
    t.inradius = t.volume / pol 10 10 12 ∧ t.inradius = 3 ∧ t.circumradius ≠ 3 := by
  obtain ⟨h1, h2⟩ := kol101012 h
  exact ⟨r_frac h, by rw [r_frac h, h1]; unfold pol; norm_num, by rw [h2]; norm_num⟩

/-- Preveri se 4, odgovor 6: 6 = 12/2 je polovica najdaljše stranice; R = c/2 velja natanko pri pravem kotu nasproti c, tu pa je
R = 6,25 ≠ 6.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz4-sest
besedilo: »To je polovica najdaljše stranice; $R = \dfrac{c}{2}$ velja le za pravokotni trikotnik.« -/
theorem kviz4_sest {t u : Affine.Triangle ℝ P} {a b c : ℝ} (h : Stranice t 10 10 12) (hu : Stranice u a b c) :
    (12 / 2 : ℝ) = 6 ∧ t.circumradius ≠ 6 ∧
    (u.circumradius = c / 2 ↔ ∠ (u.points 0) (u.points 2) (u.points 1) = π / 2) :=
  ⟨by norm_num, by rw [(kol101012 h).2]; norm_num, R_pravokotni hu⟩

/-- Preveri se 4, odgovor 12,5: z 2S v imenovalcu dobimo 10·10·12/(2·48) = 12,5; pravilno je R = 10·10·12/(4S) = 6,25.
trditev: MAT-SS-1/heronova-formula-ter-polmera-ocrtanega-in-vcrtanega-kroga#kviz4-dva-s
besedilo: »V imenovalcu je $4S$, ne $2S$.« -/
theorem kviz4_dvaS {t : Affine.Triangle ℝ P} (h : Stranice t 10 10 12) :
    10 * 10 * 12 / (2 * t.volume) = 12.5 ∧ t.circumradius = 10 * 10 * 12 / (4 * t.volume) ∧ t.circumradius ≠ 12.5 :=
  ⟨by rw [(kol101012 h).1]; norm_num, R_frac h, by rw [(kol101012 h).2]; norm_num⟩

/-- Predpostavke. -/
example := kviz4_tri (t := trikS 10 10 12 (by norm_num [Mozne])) (trikS_ok _)
example := kviz4_sest (t := trikS 10 10 12 (by norm_num [Mozne])) (u := trikS 3 4 5 (by norm_num [Mozne])) (trikS_ok _) (trikS_ok _)
example := kviz4_dvaS (t := trikS 10 10 12 (by norm_num [Mozne])) (trikS_ok _)

/-- Preveri se 4 (geometrijsko): trikotnik A = 0, B = 12, C = 6 + 8i ima kraka 10 in ploščino 12·8/2 = 48 = Heron.
pomozno – geometrijska potrditev (trikotnik s krakoma 10 in ploščino 48 v koordinatah); razlaga kviza 4 tega ne pove -/
theorem kviz4_geo : dist (12 : ℂ) ⟨6, 8⟩ = 10 ∧ dist (0 : ℂ) ⟨6, 8⟩ = 10 ∧ (12 : ℝ) * |8| / 2 = 48 := by
  refine ⟨?_, ?_, by norm_num⟩ <;> rw [Complex.dist_eq_re_im] <;> norm_num

/-! ## Primeri izpolnjivosti -/

/-- Predpostavke starejših trditev se dajo izpolniti (trikotniki v ℂ). -/
example := heronova_formula 6 3 4 (by norm_num)
example := katete 3 4 (by norm_num)
example := heron_ne_obstaja 2 3 6 (by norm_num) (by norm_num) (by norm_num)
example := vcrtana 3 4 5 1 (by unfold pol; norm_num)
example := ocrtana 4 0 4 (√8) ⟨2, 2⟩ (by norm_num) (by norm_num) prica_oc.1 prica_oc.2.1 prica_oc.2.2.1
example := (tetiva (A := (-1 : ℂ)) (B := 1) (C := Complex.I) (O := 0) (R := 1) (by simp [Complex.dist_eq])
  (by simp [Complex.dist_eq]) (by simp [Complex.dist_eq])).2 (by rw [Complex.dist_eq]; norm_num)

end Evklid.Lekcije.MAT_SS_1.HeronovaFormulaTerPolmeraOcrtanegaInVcrtanegaKroga
