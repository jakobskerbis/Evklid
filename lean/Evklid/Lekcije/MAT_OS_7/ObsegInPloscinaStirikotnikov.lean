/-
vir: content/lessons/MAT-OS-7/obseg-in-ploscina-stirikotnikov.md
sha256: 413b527523f83c5334cf07fdd2efa8c42e84d802626b1b4e7760d2c8d41f1540
Model: ploščina lika je Lebesgueova mera `volume` množice v ℝ × ℝ. Prva koordinata p.1 je smer višine (oz. smer
diagonale f), druga p.2 smer osnovnice (oz. diagonale e). Lik je zapisan z Mathlibovim `regionBetween f g s`
(točke s p.1 ∈ s in f p.1 < p.2 < g p.1): to je notranjost lika z delom roba, rob pa ima ploščino 0.
Paralelogram: osnovnica a na p.1 = 0 (0 < p.2 < a), višina v, zamik t (p.2 od t·p.1 do t·p.1 + a); poševna
stranica je daljica od (0, 0) do (v, t·v), dolga √(v² + (t·v)²); t = 0 je pravokotnik. Trapez: spodnja osnovnica a,
zgornja c (na p.1 = v od t·v do t·v + c), višina v. Lik s pravokotnima diagonalama (romb, deltoid): diagonala e na
p.1 = 0 od 0 do e, diagonala f na p.2 = h od −f₁ do f₂ (f = f₁ + f₂), oglišča (0, 0), (0, e), (f₂, h), (−f₁, h); lik je
unija trikotnikov ob e (Bolj natančno). Pravokotnost diagonal romba in deltoida je dokazana posebej, vektorsko.
Lik kjerkoli v ravnini: štirikotnik ABCD (`stir`) je unija trikotnikov ABC in ACD (konveksni ogrinjači oglišč), B in D sta na
nasprotnih straneh diagonale AC, oglišča si sledijo v nasprotni smeri urnega kazalca (`Usm`); ploščina `pl` je mera v ℝ,
dolžina `raz` razdalja točk, višina `Visina A B D v` razdalja D od premice AB, `obs` vsota dolžin stranic. Trapez, paralelogram,
romb in deltoid (`Trap`, `Par`, `Romb`, `Delt`) so določeni z vektorji oziroma dolžinami.
Obseg je vsota stranic (formule). Enote (m, cm, m², kg) so le v docstringih; decimalna števila so točni ulomki.
Lean: x/0 = 0; pri trapezu je zato v > 0, pri diagonalah f₁, f₂ > 0.
Ni v Leanu: zgodba (Tilen, gredici, sneg) kot opis, dokazani so njeni računi; rezanje in prestavljanje papirja,
risbe na karirastem papirju in simulacija »Ploščine štirikotnikov« kot opis (dokazane so ploščine likov z mero, za
vsak lik v ravnini, in da so oglišča trapeza in zasukane kopije oglišča paralelograma z dvojno ploščino; da trapeza
paralelogram točno pokrijeta, je opis); »deltoid ni paralelogram,
zato a · v zanj ne velja« (opis); »diagonali nista na robu« in »diagonala in višina sta znotraj lika« (opis);
enote in pretvarjanje enot (Povzetek); razlage napačnih odgovorov v kvizih (dokazano je, da so napačne vrednosti
res napačne); »paralelogram iz palčk« pri premisli 1 kot fizični model (dokazano je, da ima pri istih stranicah
manjša višina manjšo ploščino in da je obseg enak).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.ObsegInPloscinaStirikotnikov

open MeasureTheory Set Real

/-! ## Ploščine z mero -/

/-- Pomožno: ploščina lika med grafoma zveznih funkcij f ≤ g nad (p, q] je ∫ₚ^q (g − f).
pomozno – ploščina med grafoma kot integral, orodje za ploščine likov -/
theorem ploscina_med (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) {p q : ℝ} (hpq : p ≤ q)
    (h : ∀ y ∈ Ioc p q, f y ≤ g y) :
    volume (regionBetween f g (Ioc p q)) = ENNReal.ofReal (∫ y in p..q, (g y - f y)) := by
  rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral
    (hf.integrableOn_Icc.mono_set Ioc_subset_Icc_self) (hg.integrableOn_Icc.mono_set Ioc_subset_Icc_self)
    measurableSet_Ioc h, intervalIntegral.integral_of_le hpq]
  rfl
/-- Predpostavke trditve `ploscina_med` se dajo izpolniti: izrek, uporabljen na primeru (f = 0, g = 1, p = 0, q = 1). -/
example := @ploscina_med (fun _ => 0) (fun _ => 1) continuous_const continuous_const 0 1 zero_le_one
    (fun _ _ => zero_le_one)

/-- Gradnik 2, Povzetek (tabela): ploščina paralelograma z osnovnico a ≥ 0, višino v ≥ 0 in poljubnim zamikom t
je S = a · v (ni odvisna od zamika, simulacija: »ploščina ostane 7 · 4 = 28«). Romb je poseben paralelogram, zato
zanj prav tako velja S = a · v.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#ploscina-paralelograma
besedilo: »Papirja ni ne več ne manj, zato: $$S = a \cdot v_a$$« -/
theorem ploscina_paralelograma (a v t : ℝ) (ha : 0 ≤ a) (hv : 0 ≤ v) :
    volume (regionBetween (fun y => t * y) (fun y => t * y + a) (Ioc 0 v)) = ENNReal.ofReal (a * v) := by
  rw [ploscina_med (fun y => t * y) (fun y => t * y + a) (by fun_prop) (by fun_prop) hv
    (fun y _ => by linarith)]
  congr 1
  simp only [add_sub_cancel_left, intervalIntegral.integral_const, sub_zero, smul_eq_mul]
  ring
/-- Predpostavke trditve `ploscina_paralelograma` se dajo izpolniti: izrek, uporabljen na primeru (a = 7, v = 4, simulacija). -/
example := ploscina_paralelograma 7 4 0 (by norm_num) (by norm_num)

/-- Gradnik 3, Povzetek, Bolj natančno: ploščina trapeza z osnovnicama a, c ≥ 0, višino v > 0 in zamikom t je
S = (a + c) · v / 2 (kraka v ploščini ne nastopata).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#ploscina-trapeza
besedilo: »En trapez je polovica tega paralelograma: $$S = \frac{(a + c) \cdot v}{2}$$« -/
theorem ploscina_trapeza (a c v t : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hv : 0 < v) :
    volume (regionBetween (fun y => t * y) (fun y => t * y + a - (a - c) * y / v) (Ioc 0 v)) =
      ENNReal.ofReal ((a + c) * v / 2) := by
  have hle : ∀ y ∈ Ioc (0 : ℝ) v, t * y ≤ t * y + a - (a - c) * y / v := by
    intro y hy
    have hu0 : 0 ≤ y / v := div_nonneg hy.1.le hv.le
    have hu1 : y / v ≤ 1 := (div_le_one hv).mpr hy.2
    have e : (a - c) * y / v = (a - c) * (y / v) := by ring
    rw [e]
    nlinarith [mul_nonneg ha (sub_nonneg.2 hu1), mul_nonneg hc hu0]
  rw [ploscina_med (fun y => t * y) (fun y => t * y + a - (a - c) * y / v) (by fun_prop) (by fun_prop) hv.le hle]
  congr 1
  have hF : ∀ y ∈ uIcc (0 : ℝ) v,
      HasDerivAt (fun y => a * y - (a - c) / v * y ^ 2 / 2) (t * y + a - (a - c) * y / v - t * y) y := by
    intro y _
    have := ((hasDerivAt_id' y).const_mul a).sub (((hasDerivAt_pow 2 y).const_mul ((a - c) / v)).div_const 2)
    convert this using 1
    push_cast; ring
  have hint : IntervalIntegrable (fun y => t * y + a - (a - c) * y / v - t * y) volume 0 v :=
    ((((continuous_const.mul continuous_id).add continuous_const).sub
      ((continuous_const.mul continuous_id).div_const v)).sub (continuous_const.mul continuous_id)).intervalIntegrable 0 v
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
  field_simp
  ring
/-- Predpostavke trditve `ploscina_trapeza` se dajo izpolniti: izrek, uporabljen na primeru (a = 7, c = 3, v = 4). -/
example := ploscina_trapeza 7 3 4 0 (by norm_num) (by norm_num) (by norm_num)

/-- Pomožno (Bolj natančno): ploščina trikotnika z osnovnico e (na p.1 = 0) in višino d > 0, katerega vrh je na
p.1 = d, p.2 = h, je e · d / 2.
pomozno – ploščina trikotnika ob diagonali, orodje za `ploscina_diagonali` -/
theorem ploscina_trikotnika (e d h : ℝ) (he : 0 ≤ e) (hd : 0 < d) :
    volume (regionBetween (fun y => h * y / d) (fun y => e - (e - h) * y / d) (Ioc 0 d)) =
      ENNReal.ofReal (e * d / 2) := by
  have hle : ∀ y ∈ Ioc (0 : ℝ) d, h * y / d ≤ e - (e - h) * y / d := by
    intro y hy
    have hu1 : y / d ≤ 1 := (div_le_one hd).mpr hy.2
    have e1 : e - (e - h) * y / d - h * y / d = e * (1 - y / d) := by ring
    nlinarith [mul_nonneg he (sub_nonneg.2 hu1)]
  rw [ploscina_med (fun y => h * y / d) (fun y => e - (e - h) * y / d) (by fun_prop) (by fun_prop) hd.le hle]
  congr 1
  have hF : ∀ y ∈ uIcc (0 : ℝ) d,
      HasDerivAt (fun y => e * y - e / d * y ^ 2 / 2) (e - (e - h) * y / d - h * y / d) y := by
    intro y _
    have := ((hasDerivAt_id' y).const_mul e).sub (((hasDerivAt_pow 2 y).const_mul (e / d)).div_const 2)
    convert this using 1
    push_cast; ring
  have hint : IntervalIntegrable (fun y => e - (e - h) * y / d - h * y / d) volume 0 d :=
    ((continuous_const.sub ((continuous_const.mul continuous_id).div_const d)).sub
      ((continuous_const.mul continuous_id).div_const d)).intervalIntegrable 0 d
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint]
  field_simp
  ring
/-- Predpostavke trditve `ploscina_trikotnika` se dajo izpolniti: izrek, uporabljen na primeru (e = 8, d = 3). -/
example := ploscina_trikotnika 8 3 0 (by norm_num) (by norm_num)

/-- Gradnik 4 in 5, Povzetek, Bolj natančno, Preveri se 2: lik s pravokotnima diagonalama e in f = f₁ + f₂
(romb ali deltoid; f₁, f₂ > 0 sta dela diagonale f na obeh straneh e) je unija dveh trikotnikov z osnovnico e in
višinama f₂, f₁; njegova ploščina je e · f₂/2 + e · f₁/2 = e · (f₁ + f₂)/2 = e · f/2. Trikotnika se ne prekrivata:
`diagonali_ne_prekrivata`.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#ploscina-diagonali
besedilo: »Romb je zato natanko polovica velikega pravokotnika: $$S = \frac{e \cdot f}{2}$$« -/
theorem ploscina_diagonali (e f₁ f₂ h : ℝ) (he : 0 ≤ e) (h1 : 0 < f₁) (h2 : 0 < f₂) :
    volume (regionBetween (fun y => h * y / f₂) (fun y => e - (e - h) * y / f₂) (Ioc 0 f₂) ∪
        regionBetween (fun y => h * (-y) / f₁) (fun y => e - (e - h) * (-y) / f₁) (Ioc (-f₁) 0)) =
      ENNReal.ofReal (e * (f₁ + f₂) / 2) := by
  have hd : Disjoint (regionBetween (fun y => h * y / f₂) (fun y => e - (e - h) * y / f₂) (Ioc 0 f₂))
      (regionBetween (fun y => h * (-y) / f₁) (fun y => e - (e - h) * (-y) / f₁) (Ioc (-f₁) 0)) := by
    rw [Set.disjoint_left]
    rintro p ⟨hp1, -⟩ ⟨hp2, -⟩
    exact absurd hp2.2 (not_le.mpr hp1.1)
  have hm : MeasurableSet
      (regionBetween (fun y => h * (-y) / f₁) (fun y => e - (e - h) * (-y) / f₁) (Ioc (-f₁) 0)) :=
    measurableSet_regionBetween (by fun_prop) (by fun_prop) measurableSet_Ioc
  rw [measure_union hd hm, ploscina_trikotnika e f₂ h he h2]
  -- spodnji trikotnik: zrcaljenje p.1 ↦ −p.1 ohranja mero
  have hle : ∀ y ∈ Ioc (-f₁) 0, h * (-y) / f₁ ≤ e - (e - h) * (-y) / f₁ := by
    intro y hy
    have hu1 : -y / f₁ ≤ 1 := (div_le_one h1).mpr (by linarith [hy.1])
    have e1 : e - (e - h) * (-y) / f₁ - h * (-y) / f₁ = e * (1 - -y / f₁) := by ring
    nlinarith [mul_nonneg he (sub_nonneg.2 hu1)]
  rw [ploscina_med (fun y => h * (-y) / f₁) (fun y => e - (e - h) * (-y) / f₁) (by fun_prop) (by fun_prop)
    (by linarith) hle]
  have hF : ∀ y ∈ uIcc (-f₁) 0,
      HasDerivAt (fun y => e * y + e / f₁ * y ^ 2 / 2) (e - (e - h) * (-y) / f₁ - h * (-y) / f₁) y := by
    intro y _
    have := ((hasDerivAt_id' y).const_mul e).add (((hasDerivAt_pow 2 y).const_mul (e / f₁)).div_const 2)
    convert this using 1
    push_cast; ring
  have hint : IntervalIntegrable (fun y => e - (e - h) * (-y) / f₁ - h * (-y) / f₁) volume (-f₁) 0 := by
    apply Continuous.intervalIntegrable; fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hint, ← ENNReal.ofReal_add (by positivity)]
  · congr 1
    field_simp
    ring
  · field_simp
    nlinarith [mul_pos h1 h1]

/-- Bolj natančno: trikotnika, iz katerih je sestavljen lik s pravokotnima diagonalama, se ne prekrivata (prvi ima
p.1 > 0, drugi p.1 ≤ 0).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#diagonali-ne-prekrivata
besedilo: »Diagonala $e$ razdeli romb ali deltoid na dva trikotnika z osnovnico $e$.« -/
theorem diagonali_ne_prekrivata (e f₁ f₂ h : ℝ) :
    Disjoint (regionBetween (fun y => h * y / f₂) (fun y => e - (e - h) * y / f₂) (Ioc 0 f₂))
      (regionBetween (fun y => h * (-y) / f₁) (fun y => e - (e - h) * (-y) / f₁) (Ioc (-f₁) 0)) := by
  rw [Set.disjoint_left]
  rintro p ⟨hp1, -⟩ ⟨hp2, -⟩
  exact absurd hp2.2 (not_le.mpr hp1.1)
/-- Predpostavke trditve `ploscina_diagonali` se dajo izpolniti: izrek, uporabljen na primeru (romb e = 8, f₁ = f₂ = 3, h = 4: Na sliki). -/
example := ploscina_diagonali 8 3 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: S = e · f₁/2 + e · f₂/2 = e · (f₁ + f₂)/2 = e · f/2 (pri f₁ + f₂ = f).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#diagonali-racun
besedilo: »S = \frac{e \cdot (f_1 + f_2)}{2} = \frac{e \cdot f}{2}« -/
theorem diagonali_racun (e f f₁ f₂ : ℝ) (h : f₁ + f₂ = f) :
    e * f₁ / 2 + e * f₂ / 2 = e * (f₁ + f₂) / 2 ∧ e * (f₁ + f₂) / 2 = e * f / 2 := by
  refine ⟨by ring, by rw [h]⟩
/-- Predpostavka trditve `diagonali_racun` se da izpolniti: izrek, uporabljen na primeru (f₁ = f₂ = 3, f = 6). -/
example := diagonali_racun 8 6 3 3 (by norm_num)

/-! ## Pravokotni diagonali, poševna stranica, obseg -/

/-- Gradnik 4: diagonali romba sta pravokotni: pri stranicah u, w z ‖u‖ = ‖w‖ sta diagonali u + w in w − u
pravokotni (skalarni produkt 0).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#romb-diagonali
besedilo: »Ima pa še eno lastnost: diagonali $e$ in $f$ sta pravokotni.« -/
theorem romb_diagonali {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (u w : E)
    (h : ‖u‖ = ‖w‖) : inner ℝ (w + u) (w - u) = 0 :=
  (real_inner_add_sub_eq_zero_iff w u).mpr h.symm
/-- Predpostavka trditve `romb_diagonali` se da izpolniti: izrek, uporabljen na primeru (u = 1, w = i v ℂ). -/
example := romb_diagonali (1 : ℂ) Complex.I (by simp)

/-- Gradnik 5: diagonali deltoida sta pravokotni: če je |AB| = |AD| in |CB| = |CD|, je ⟪C − A, D − B⟫ = 0.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#deltoid-diagonali
besedilo: »Tudi deltoid ima pravokotni diagonali« -/
theorem deltoid_diagonali {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (A B C D : E)
    (h1 : ‖B - A‖ = ‖D - A‖) (h2 : ‖B - C‖ = ‖D - C‖) : inner ℝ (C - A) (D - B) = 0 := by
  have e1 : ‖B - A‖ ^ 2 = ‖D - A‖ ^ 2 := by rw [h1]
  have e2 : ‖B - C‖ ^ 2 = ‖D - C‖ ^ 2 := by rw [h2]
  rw [norm_sub_sq_real, norm_sub_sq_real] at e1 e2
  simp only [inner_sub_left, inner_sub_right]
  linarith [real_inner_comm A B, real_inner_comm C D, real_inner_comm A D, real_inner_comm B C]
/-- Predpostavke trditve `deltoid_diagonali` se dajo izpolniti: izrek, uporabljen na primeru (A = 0, B = 1, C = 1 + i, D = i v ℂ, kvadrat). -/
example := deltoid_diagonali (0 : ℂ) 1 (1 + Complex.I) Complex.I (by simp)
    (by rw [show (1 : ℂ) - (1 + Complex.I) = -Complex.I by ring, show Complex.I - (1 + Complex.I) = -1 by ring]; simp)

/-- Gradnik 2, Bolj natančno (kvadrat ima največjo ploščino), Pogoste napake 1: poševna stranica paralelograma
b = √(v² + (t·v)²) je vsaj tako dolga kot višina v ≥ 0, zato je S = a · v ≤ a · b (a ≥ 0); pri v > 0 je b = v
natanko tedaj, ko je t = 0 (pravi kot).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#posevna-stranica
besedilo: »Poševna stranica $b$ ni višina. Je daljša od višine, zato bi $a \cdot b$ dal preveliko ploščino.« -/
theorem posevna_stranica (a v t : ℝ) (ha : 0 ≤ a) (hv : 0 ≤ v) :
    v ≤ √(v ^ 2 + (t * v) ^ 2) ∧ a * v ≤ a * √(v ^ 2 + (t * v) ^ 2) ∧
      (0 < v → (√(v ^ 2 + (t * v) ^ 2) = v ↔ t = 0)) := by
  have h1 : v ≤ √(v ^ 2 + (t * v) ^ 2) := Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg (t * v)])
  refine ⟨h1, mul_le_mul_of_nonneg_left h1 ha, fun hv' => ?_⟩
  constructor
  · intro h
    have := Real.sq_sqrt (show 0 ≤ v ^ 2 + (t * v) ^ 2 by positivity)
    rw [h] at this
    have : (t * v) ^ 2 = 0 := by linarith
    have : t * v = 0 := pow_eq_zero_iff (by norm_num) |>.mp this
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · linarith
  · rintro rfl
    simp [Real.sqrt_sq hv]
/-- Predpostavke trditve `posevna_stranica` se dajo izpolniti: izrek, uporabljen na primeru (a = 4, v = 2). -/
example := (posevna_stranica 4 2 0 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Bolj natančno: med rombi s stranico 4 m (poševna stranica b = √(v² + (t·v)²) = 4, višina v ≥ 0) je v ≤ 4
(`posevna_stranica`), zato ploščina 4 · v ≤ 16 m²; kvadrat (t = 0, v = 4) jo doseže: 4 · 4 = 16 m².
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#najvecji-romb
besedilo: »Med vsemi rombi s stranico $4\,\text{m}$ ima zato največjo ploščino kvadrat, $16\,\text{m}^2$.« -/
theorem najvecji_romb (v t : ℝ) (hv : 0 ≤ v) (hb : √(v ^ 2 + (t * v) ^ 2) = 4) :
    v ≤ 4 ∧ 4 * v ≤ 16 ∧ (4 : ℝ) * 4 = 16 ∧ √((4 : ℝ) ^ 2 + (0 * 4) ^ 2) = 4 := by
  have h := (posevna_stranica 4 v t (by norm_num) hv).1
  rw [hb] at h
  refine ⟨h, by linarith, by norm_num, ?_⟩
  rw [show (4 : ℝ) ^ 2 + (0 * 4) ^ 2 = 4 ^ 2 by norm_num]
  exact Real.sqrt_sq (by norm_num)
/-- Predpostavke trditve `najvecji_romb` se dajo izpolniti: izrek, uporabljen na primeru (v = 4, t = 0: kvadrat). -/
example := najvecji_romb 4 0 (by norm_num)
    (by rw [show (4 : ℝ) ^ 2 + (0 * 4) ^ 2 = 4 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num))

/-- Gradnik 1, Povzetek (tabela): obseg je vsota stranic; paralelogram (a, b, a, b) ima o = 2(a + b), romb
(a, a, a, a) o = 4a, deltoid (a, a, b, b) o = 2(a + b).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#obseg
besedilo: »Paralelogram ima dva para enakih stranic, zato je $o = 2(a + b)$. Romb ima vse štiri enake, zato je $o = 4a$.« -/
theorem obseg (a b : ℝ) : a + b + a + b = 2 * (a + b) ∧ a + a + a + a = 4 * a ∧ a + a + b + b = 2 * (a + b) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Premisli 2: formula za trapez pri c = a da ploščino paralelograma: (a + a) · v/2 = 2a · v/2 = a · v.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#trapez-c-eq-a
besedilo: »$\dfrac{(a + a) \cdot v}{2} = \dfrac{2a \cdot v}{2} = a \cdot v$, kar je ploščina paralelograma.« -/
theorem trapez_c_eq_a (a v : ℝ) : (a + a) * v / 2 = 2 * a * v / 2 ∧ 2 * a * v / 2 = a * v := by
  refine ⟨by ring, by ring⟩

/-- Premisli 1, Povzetek 3, Pogoste napake 2: paralelogram iz palčk 6 cm in 5 cm ima obseg 2 · (6 + 5) = 22 cm
pri vsaki višini, ploščina 6 · v pa je pri manjši višini manjša: enak obseg ne pomeni enake ploščine.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#palcke
besedilo: »Obseg ostane $2 \cdot (6 + 5) = 22\,\text{cm}$, ker se palčke ne spremenijo. Ploščina se zmanjša, ker se zmanjša višina.« -/
theorem palcke (v₁ v₂ : ℝ) (h : v₁ < v₂) : (2 : ℝ) * (6 + 5) = 22 ∧ 6 * v₁ < 6 * v₂ :=
  ⟨by norm_num, by linarith⟩
/-- Predpostavka trditve `palcke` se da izpolniti: izrek, uporabljen na primeru (v₁ = 3, v₂ = 4). -/
example := palcke 3 4 (by norm_num)

/-! ## Orodja: ploščina kot mera iz oglišč, višina -/

section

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

end

/-- Razdalja med točkama ravnine (Pitagorov izrek): dolžina daljice. -/
noncomputable def raz (A B : ℝ × ℝ) : ℝ := √((A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2)

/-- v je višina iz R na stranico PQ: N leži na premici PQ (na stranici ali njenem podaljšku), RN ⟂ PQ in |RN| = v. -/
def Visina (P Q R : ℝ × ℝ) (v : ℝ) : Prop :=
  ∃ N : ℝ × ℝ, (∃ t : ℝ, N = P + t • (Q - P)) ∧ (Q.1 - P.1) * (R.1 - N.1) + (Q.2 - P.2) * (R.2 - N.2) = 0 ∧ raz R N = v

/-- Pomožno: |AB| = r natanko tedaj, ko je vsota kvadratov razlik r² (r ≥ 0).
pomozno -/
theorem raz_iff (A B : ℝ × ℝ) {r : ℝ} (hr : 0 ≤ r) : raz A B = r ↔ (A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2 = r ^ 2 := by
  unfold raz
  constructor
  · intro h; rw [← h, Real.sq_sqrt (by positivity)]
  · intro h; rw [h, Real.sqrt_sq hr]

/-- Pomožno: dolžina je nenegativna.
pomozno -/
theorem raz_nonneg (A B : ℝ × ℝ) : 0 ≤ raz A B := Real.sqrt_nonneg _

/-- Pomožno: |AB| = |BA|.
pomozno -/
theorem raz_comm (A B : ℝ × ℝ) : raz A B = raz B A := by unfold raz; congr 1; ring

/-- Pomožno: |det(Q − P, R − P)| = |PQ| · v za višino v iz R na PQ.
pomozno -/
theorem det_visina {P Q R : ℝ × ℝ} {v : ℝ} (h : Visina P Q R v) :
    |(Q.1 - P.1) * (R.2 - P.2) - (R.1 - P.1) * (Q.2 - P.2)| = raz P Q * v := by
  obtain ⟨N, ⟨t, hN⟩, ho, rfl⟩ := h
  have e1 : N.1 = P.1 + t * (Q.1 - P.1) := by rw [hN]; simp
  have e2 : N.2 = P.2 + t * (Q.2 - P.2) := by rw [hN]; simp
  unfold raz
  rw [← Real.sqrt_mul (by positivity), ← Real.sqrt_sq_eq_abs]
  congr 1
  rw [e1, e2] at ho ⊢
  linear_combination ((Q.1 - P.1) * (R.1 - (P.1 + t * (Q.1 - P.1))) + (Q.2 - P.2) * (R.2 - (P.2 + t * (Q.2 - P.2)))) * (-1) * ho
/-- Dvojna podpisana ploščina trikotnika ABC (pozitivna, ko je C levo od smeri AB). -/
def kr (A B C : ℝ × ℝ) : ℝ := (B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)

/-- Štirikotnik ABCD kot množica točk: diagonala AC ga razdeli na trikotnika ABC in ACD. -/
def stir (A B C D : ℝ × ℝ) : Set (ℝ × ℝ) := lik {A, B, C} ∪ lik {A, C, D}

/-- Oglišča si sledijo v nasprotni smeri urnega kazalca: B in D sta na nasprotnih straneh diagonale AC. -/
def Usm (A B C D : ℝ × ℝ) : Prop := 0 < kr A B C ∧ 0 < kr A C D

/-- Obseg štirikotnika: vsota dolžin vseh štirih stranic. -/
noncomputable def obs (A B C D : ℝ × ℝ) : ℝ := raz A B + raz B C + raz C D + raz D A

/-- Trapez v ravnini: osnovnici AB in CD sta vzporedni (C − D = k(B − A), k > 0). Pri k = 1 je paralelogram. -/
def Trap (A B C D : ℝ × ℝ) : Prop := Usm A B C D ∧ ∃ k : ℝ, 0 < k ∧ C - D = k • (B - A)

/-- Paralelogram v ravnini. -/
def Par (A B C D : ℝ × ℝ) : Prop := Usm A B C D ∧ C - D = B - A

/-- Romb: paralelogram z enakima sosednjima stranicama. -/
def Romb (A B C D : ℝ × ℝ) : Prop := Par A B C D ∧ raz A B = raz D A

/-- Deltoid: |AB| = |DA| in |BC| = |CD|. -/
def Delt (A B C D : ℝ × ℝ) : Prop := Usm A B C D ∧ raz A B = raz D A ∧ raz B C = raz C D

/-- Pomožno: ploščina štirikotnika je vsota ploščin trikotnikov ABC in ACD (skupna točka je le na premici AC, z mero 0).
pomozno -/
theorem pl_stir {A B C D : ℝ × ℝ} (h : Usm A B C D) : pl (stir A B C D) = (kr A B C + kr A C D) / 2 := by
  obtain ⟨h1, h2⟩ := h
  let l : ℝ × ℝ →ₗ[ℝ] ℝ := (C.1 - A.1) • LinearMap.snd ℝ ℝ ℝ - (C.2 - A.2) • LinearMap.fst ℝ ℝ ℝ
  have hl : ∀ p : ℝ × ℝ, l p = (C.1 - A.1) * p.2 - (C.2 - A.2) * p.1 := fun p => by simp [l]
  have c1 : lik {A, B, C} ⊆ {p | l p ≤ l A} := by
    refine convexHull_min ?_ (convex_halfSpace_le l.isLinear _)
    rintro p (rfl | rfl | rfl) <;> simp only [mem_ofPred_eq, hl] <;> unfold kr at h1 <;> nlinarith
  have c2 : lik {A, C, D} ⊆ {p | l A ≤ l p} := by
    refine convexHull_min ?_ (convex_halfSpace_ge l.isLinear _)
    rintro p (rfl | rfl | rfl) <;> simp only [mem_ofPred_eq, hl] <;> unfold kr at h2 <;> nlinarith
  have hs : volume ((AffineSubspace.mk' A (LinearMap.ker l) : AffineSubspace ℝ (ℝ × ℝ)) : Set (ℝ × ℝ)) = 0 := by
    apply Measure.addHaar_affineSubspace
    intro e
    have hD : D ∈ AffineSubspace.mk' A (LinearMap.ker l) := by rw [e]; exact AffineSubspace.mem_top ..
    rw [AffineSubspace.mem_mk', LinearMap.mem_ker, vsub_eq_sub, hl] at hD
    unfold kr at h2; simp only [Prod.fst_sub, Prod.snd_sub] at hD; nlinarith
  have hn : volume (lik {A, B, C} ∩ lik {A, C, D}) = 0 := by
    refine measure_mono_null (fun p hp => ?_) hs
    have a1 := c1 hp.1; have a2 := c2 hp.2
    simp only [mem_ofPred_eq] at a1 a2
    rw [SetLike.mem_coe, AffineSubspace.mem_mk', LinearMap.mem_ker, vsub_eq_sub, map_sub]
    linarith
  have k1 : IsCompact (lik {A, B, C}) := (Set.toFinite _).isCompact_convexHull ℝ
  have k2 : IsCompact (lik {A, C, D}) := (Set.toFinite _).isCompact_convexHull ℝ
  have t1 := pl_trik A B C; have t2 := pl_trik A C D
  unfold stir pl at *
  rw [measure_union₀ k2.measurableSet.nullMeasurableSet hn, ENNReal.toReal_add k1.measure_lt_top.ne k2.measure_lt_top.ne,
    t1, t2]
  unfold kr at h1 h2 ⊢
  rw [abs_of_pos h1, abs_of_pos h2]; ring

/-- Pomožno: enaka vektorja imata enako dolžino.
pomozno -/
theorem raz_enaka {A B C D : ℝ × ℝ} (h : C - D = B - A) : raz A B = raz C D ∧ raz B C = raz D A := by
  have e1 := congrArg Prod.fst h; have e2 := congrArg Prod.snd h
  simp only [Prod.fst_sub, Prod.snd_sub] at e1 e2
  unfold raz
  constructor <;> congr 1
  · rw [show A.1 - B.1 = -(C.1 - D.1) by linarith, show A.2 - B.2 = -(C.2 - D.2) by linarith]; ring
  · rw [show B.1 - C.1 = -(D.1 - A.1) by linarith, show B.2 - C.2 = -(D.2 - A.2) by linarith]; ring

/-- Pomožno: paralelogram je trapez (k = 1).
pomozno -/
theorem par_trap {A B C D : ℝ × ℝ} (h : Par A B C D) : Trap A B C D := ⟨h.1, 1, one_pos, by rw [one_smul]; exact h.2⟩

/-- Pomožno: pravokotna diagonala v deltoidu.
pomozno -/
theorem delt_prav {A B C D : ℝ × ℝ} (h1 : raz A B = raz D A) (h2 : raz B C = raz C D) :
    (C.1 - A.1) * (D.1 - B.1) + (C.2 - A.2) * (D.2 - B.2) = 0 := by
  have g : ∀ X Y : ℝ × ℝ, (X.1 - Y.1) ^ 2 + (X.2 - Y.2) ^ 2 = raz X Y ^ 2 := fun X Y => (raz_iff X Y (raz_nonneg X Y)).mp rfl
  have a1 := g A B; have a2 := g D A; have a3 := g B C; have a4 := g C D
  rw [h1] at a1; rw [h2] at a3
  linarith

/-- Pomožno: romb je deltoid.
pomozno -/
theorem romb_delt {A B C D : ℝ × ℝ} (h : Romb A B C D) : Delt A B C D :=
  ⟨h.1.1, h.2, by rw [(raz_enaka h.1.2).2, ← h.2, (raz_enaka h.1.2).1]⟩

/-- Pomožno: višina na AB z nožiščem A, če je DA ⟂ AB.
pomozno -/
theorem visina_krak {A B D : ℝ × ℝ} {v : ℝ} (h : (B.1 - A.1) * (D.1 - A.1) + (B.2 - A.2) * (D.2 - A.2) = 0)
    (hv : raz D A = v) : Visina A B D v := ⟨A, ⟨0, by simp⟩, h, hv⟩

/-! ## Ploščine štirikotnikov z oglišči kjerkoli v ravnini -/

/-- Gradnik 3: trapez ABCD kjerkoli v ravnini z osnovnicama a = |AB|, c = |CD| in višino v (razdalja D od premice AB) ima
ploščino (a + c) · v/2.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#trapez-splosno
besedilo: »$$S = \frac{(a + c) \cdot v}{2}$$« -/
theorem trapez_splosno (A B C D : ℝ × ℝ) (a c v : ℝ) (h : Trap A B C D) (ha : raz A B = a) (hc : raz C D = c)
    (hv : Visina A B D v) : pl (stir A B C D) = (a + c) * v / 2 := by
  obtain ⟨hu, k, hk, h⟩ := h
  have e1 := congrArg Prod.fst h; have e2 := congrArg Prod.snd h
  simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e1 e2
  have f1 : C.1 = D.1 + k * (B.1 - A.1) := by linarith
  have f2 : C.2 = D.2 + k * (B.2 - A.2) := by linarith
  have g1 : kr A B C = kr A B D := by unfold kr; rw [f1, f2]; ring
  have g2 : kr A C D = k * kr A B D := by unfold kr; rw [f1, f2]; ring
  have hc' : c = k * a := by
    rw [← hc, raz_iff _ _ (by rw [← ha]; exact mul_nonneg hk.le (raz_nonneg _ _)), mul_pow,
      ← (raz_iff A B (by rw [← ha]; exact raz_nonneg _ _)).mp ha, e1, e2]; ring
  have d := det_visina hv
  have hp : 0 < kr A B D := by rw [← g1]; exact hu.1
  rw [show (B.1 - A.1) * (D.2 - A.2) - (D.1 - A.1) * (B.2 - A.2) = kr A B D from rfl, abs_of_pos hp, ha] at d
  rw [pl_stir hu, g1, g2, d, hc']; ring

/-- Gradnik 2: paralelogram ABCD kjerkoli v ravnini z osnovnico a = |AB| in višino v_a na to osnovnico ima ploščino a · v_a.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#paralelogram-splosno
besedilo: »$$S = a \cdot v_a$$« -/
theorem paralelogram_splosno (A B C D : ℝ × ℝ) (a v : ℝ) (h : Par A B C D) (ha : raz A B = a) (hv : Visina A B D v) :
    pl (stir A B C D) = a * v := by
  rw [trapez_splosno A B C D a a v (par_trap h) ha (by rw [← (raz_enaka h.2).1, ha]) hv]; ring

/-- Gradnik 5: deltoid ABCD kjerkoli v ravnini (|AB| = |DA|, |BC| = |CD|) z diagonalama e = |AC|, f = |BD| ima ploščino
e · f/2.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#deltoid-splosno
besedilo: »$S = \dfrac{e \cdot f}{2}$« -/
theorem deltoid_splosno (A B C D : ℝ × ℝ) (e f : ℝ) (h : Delt A B C D) (he : raz A C = e) (hf : raz B D = f) :
    pl (stir A B C D) = e * f / 2 := by
  obtain ⟨hu, h1, h2⟩ := h
  have ho := delt_prav h1 h2
  rw [pl_stir hu, ← he, ← hf]
  have hp : 0 < kr A B C + kr A C D := add_pos hu.1 hu.2
  congr 1
  unfold raz
  rw [← Real.sqrt_mul (by positivity), eq_comm, Real.sqrt_eq_iff_eq_sq (by positivity) hp.le]
  unfold kr
  linear_combination ((C.1 - A.1) * (D.1 - B.1) + (C.2 - A.2) * (D.2 - B.2)) * ho

/-- Gradnik 4: romb kjerkoli v ravnini z diagonalama e, f ima ploščino e · f/2.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#romb-splosno
besedilo: »$$S = \frac{e \cdot f}{2}$$« -/
theorem romb_splosno (A B C D : ℝ × ℝ) (e f : ℝ) (h : Romb A B C D) (he : raz A C = e) (hf : raz B D = f) :
    pl (stir A B C D) = e * f / 2 := deltoid_splosno A B C D e f (romb_delt h) he hf

/-- Bolj natančno: diagonala e = |AC| razdeli štirikotnik na trikotnika z višinama f₁ (iz B) in f₂ (iz D), zato je ploščina
e · f₁/2 + e · f₂/2.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#diagonala-razdeli
besedilo: »$$S = \frac{e \cdot f_1}{2} + \frac{e \cdot f_2}{2}$$« -/
theorem diagonala_razdeli (A B C D : ℝ × ℝ) (e f₁ f₂ : ℝ) (h : Usm A B C D) (he : raz A C = e) (h1 : Visina A C B f₁)
    (h2 : Visina A C D f₂) : pl (stir A B C D) = e * f₁ / 2 + e * f₂ / 2 := by
  have d1 := det_visina h1; have d2 := det_visina h2
  rw [show (C.1 - A.1) * (B.2 - A.2) - (B.1 - A.1) * (C.2 - A.2) = -kr A B C by unfold kr; ring, abs_neg, abs_of_pos h.1,
    he] at d1
  rw [show (C.1 - A.1) * (D.2 - A.2) - (D.1 - A.1) * (C.2 - A.2) = kr A C D from rfl, abs_of_pos h.2, he] at d2
  rw [pl_stir h, d1, d2]; ring

/-- Pomožno: paralelogrami, trapez, romba in deltoid iz lekcije v koordinatah (podatki za izpolnljivost).
pomozno -/
theorem lik_par : (Par (0, 0) (9, 0) (12, 4) (3, 4) ∧ raz (0, 0) (9, 0) = 9 ∧ raz (9, 0) (12, 4) = 5 ∧
      Visina (0, 0) (9, 0) (3, 4) 4) ∧
    (Par (0, 0) (120, 0) (165, 60) (45, 60) ∧ raz (0, 0) (120, 0) = 120 ∧ raz (120, 0) (165, 60) = 75 ∧
      Visina (0, 0) (120, 0) (45, 60) 60) ∧
    (Trap (0, 0) (7, 0) (4, 4) (1, 4) ∧ raz (0, 0) (7, 0) = 7 ∧ raz (4, 4) (1, 4) = 3 ∧ Visina (0, 0) (7, 0) (1, 4) 4) := by
  refine ⟨⟨⟨by unfold Usm kr; norm_num, by ext <;> norm_num⟩, ?_, ?_, ⟨(3, 0), ⟨1 / 3, by ext <;> norm_num⟩, by norm_num, ?_⟩⟩,
    ⟨⟨by unfold Usm kr; norm_num, by ext <;> norm_num⟩, ?_, ?_, ⟨(45, 0), ⟨3 / 8, by ext <;> norm_num⟩, by norm_num, ?_⟩⟩,
    ⟨⟨by unfold Usm kr; norm_num, 3 / 7, by norm_num, by ext <;> norm_num⟩, ?_, ?_,
      ⟨(1, 0), ⟨1 / 7, by ext <;> norm_num⟩, by norm_num, ?_⟩⟩⟩ <;>
  · rw [raz_iff _ _ (by norm_num)]; norm_num

/-- Pomožno: lik (0, 0), (q, −h), (e, 0), (q, h) je deltoid z diagonalama e in 2h, pri e = 2q pa romb (0 < h, 0 < e).
pomozno -/
theorem lik_delt (e q h : ℝ) (he : 0 < e) (hh : 0 < h) : Delt (0, 0) (q, -h) (e, 0) (q, h) ∧
    (e = 2 * q → Romb (0, 0) (q, -h) (e, 0) (q, h)) ∧ raz (0, 0) (e, 0) = e ∧ raz (q, -h) (q, h) = 2 * h := by
  have hu : Usm (0, 0) (q, -h) (e, 0) (q, h) := by
    unfold Usm kr; constructor <;> · simp only [sub_zero, zero_sub, mul_zero]; nlinarith [mul_pos he hh]
  have h1 : raz (0, 0) (q, -h) = raz (q, h) (0, 0) := by unfold raz; congr 1; simp only; ring
  refine ⟨⟨hu, h1, by unfold raz; congr 1; simp only; ring⟩, fun e1 => ⟨⟨hu, ?_⟩, h1⟩, ?_, ?_⟩
  · ext
    · simp only [Prod.fst_sub]; linarith
    · simp only [Prod.snd_sub]; ring
  · rw [raz_iff _ _ he.le]; simp only; ring
  · rw [raz_iff _ _ (by linarith)]; simp only; ring

/-- Pomožno: konkretna romba in deltoid iz lekcije z diagonalama 10 in 4, 16 in 12, 9 in 4 (podatki za izpolnljivost).
pomozno -/
theorem lik_diag : (Romb (0, 0) (5, -2) (10, 0) (5, 2) ∧ raz (0, 0) (10, 0) = 10 ∧ raz (5, -2) (5, 2) = 4) ∧
    (Romb (0, 0) (8, -6) (16, 0) (8, 6) ∧ raz (0, 0) (16, 0) = 16 ∧ raz (8, -6) (8, 6) = 12) ∧
    (Delt (0, 0) (3, -2) (9, 0) (3, 2) ∧ raz (0, 0) (9, 0) = 9 ∧ raz (3, -2) (3, 2) = 4) := by
  have a := lik_delt 10 5 2 (by norm_num) (by norm_num)
  have b := lik_delt 16 8 6 (by norm_num) (by norm_num)
  have c := lik_delt 9 3 2 (by norm_num) (by norm_num)
  exact ⟨⟨a.2.1 (by norm_num), a.2.2.1, by rw [a.2.2.2]; norm_num⟩, ⟨b.2.1 (by norm_num), b.2.2.1, by rw [b.2.2.2]; norm_num⟩,
    c.1, c.2.2.1, by rw [c.2.2.2]; norm_num⟩

/-- Predpostavke `trapez_splosno` se dajo izpolniti (trapez 7, 3, 4). -/
example := trapez_splosno (0, 0) (7, 0) (4, 4) (1, 4) 7 3 4 lik_par.2.2.1 lik_par.2.2.2.1 lik_par.2.2.2.2.1 lik_par.2.2.2.2.2

/-- Predpostavke `paralelogram_splosno` se dajo izpolniti (paralelogram 9, 5 z višino 4). -/
example := paralelogram_splosno (0, 0) (9, 0) (12, 4) (3, 4) 9 4 lik_par.1.1 lik_par.1.2.1 lik_par.1.2.2.2

/-- Predpostavke `deltoid_splosno` se dajo izpolniti (deltoid z diagonalama 9 in 4). -/
example := deltoid_splosno (0, 0) (3, -2) (9, 0) (3, 2) 9 4 lik_diag.2.2.1 lik_diag.2.2.2.1 lik_diag.2.2.2.2

/-- Predpostavke `romb_splosno` se dajo izpolniti (romb z diagonalama 10 in 4). -/
example := romb_splosno (0, 0) (5, -2) (10, 0) (5, 2) 10 4 lik_diag.1.1 lik_diag.1.2.1 lik_diag.1.2.2

/-- Predpostavke `diagonala_razdeli` se dajo izpolniti (deltoid z diagonalama 9 in 4, dela 2 in 2). -/
example := diagonala_razdeli (0, 0) (3, -2) (9, 0) (3, 2) 9 2 2 lik_diag.2.2.1.1 lik_diag.2.2.2.1
  ⟨(3, 0), ⟨1 / 3, by ext <;> norm_num⟩, by norm_num, by rw [raz_iff _ _ (by norm_num)]; norm_num⟩
  ⟨(3, 0), ⟨1 / 3, by ext <;> norm_num⟩, by norm_num, by rw [raz_iff _ _ (by norm_num)]; norm_num⟩

/-- Zakaj se tega učimo: vsak romb s stranico 4 (tudi kvadrat) ima obseg 4 · 4 = 16; kvadrat (še pravi kot) s stranico 4 ima
ploščino 16.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#sneg-obseg
besedilo: »Obseg res imata enak: $4 \cdot 4 = 16\,\text{m}$. Kaj pa ploščina? Ploščina kvadrata je $16\,\text{m}^2$.« -/
theorem sneg_obseg (A B C D : ℝ × ℝ) (h : Romb A B C D) (h4 : raz A B = 4) : obs A B C D = 4 * 4 ∧ (4:ℝ) * 4 = 16 ∧
    ((B.1 - A.1) * (D.1 - A.1) + (B.2 - A.2) * (D.2 - A.2) = 0 → pl (stir A B C D) = 16) := by
  have e := raz_enaka h.1.2
  refine ⟨?_, by norm_num, fun hp => ?_⟩
  · unfold obs; rw [e.2, ← e.1, ← h.2, h4]; norm_num
  · rw [paralelogram_splosno A B C D 4 4 h.1 h4 (visina_krak hp (by rw [← h.2, h4]))]; norm_num

/-- Predpostavke `sneg_obseg` se dajo izpolniti (kvadrat (0, 0), (4, 0), (4, 4), (0, 4)). -/
example := (sneg_obseg (0, 0) (4, 0) (4, 4) (0, 4)
  ⟨⟨by unfold Usm kr; norm_num, by ext <;> norm_num⟩, by unfold raz; congr 1; norm_num⟩
  (by rw [raz_iff _ _ (by norm_num)]; norm_num)).2.2 (by norm_num)

/-- Gradnik 2, kratko vprašanje: paralelogram z a = 9, b = 5 in v_a = 4 ima ploščino 9 · 4 = 36 (b ne nastopa).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#vprasanje-paralelogram
besedilo: »9 \cdot 4 = 36\,\text{cm}^2$« -/
theorem vprasanje_paralelogram (A B C D : ℝ × ℝ) (h : Par A B C D) (ha : raz A B = 9) (hv : Visina A B D 4) :
    pl (stir A B C D) = 9 * 4 ∧ (9:ℝ) * 4 = 36 :=
  ⟨paralelogram_splosno A B C D 9 4 h ha hv, by norm_num⟩

/-- Predpostavke `vprasanje_paralelogram` se dajo izpolniti (paralelogram 9, 5 z višino 4). -/
example := vprasanje_paralelogram (0, 0) (9, 0) (12, 4) (3, 4) lik_par.1.1 lik_par.1.2.1 lik_par.1.2.2.2

/-- Gradnik 2 (simulacija): pri a = 7, v = 4 je ploščina 7 · 4 = 28 za vsak zamik t; ko se lik bolj nagne (0 ≤ t < t'), je
poševna stranica daljša.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#simulacija-zamik
besedilo: »Lik se nagiba, poševna stranica se daljša, ploščina pa ostane $7 \cdot 4 = 28$ kvadratkov.« -/
theorem simulacija_zamik (t t' : ℝ) (h0 : 0 ≤ t) (h : t < t') :
    volume (regionBetween (fun y => t * y) (fun y => t * y + 7) (Ioc 0 4)) = ENNReal.ofReal 28 ∧
    volume (regionBetween (fun y => t' * y) (fun y => t' * y + 7) (Ioc 0 4)) = ENNReal.ofReal 28 ∧
    √(4 ^ 2 + (t * 4) ^ 2) < √(4 ^ 2 + (t' * 4) ^ 2) ∧ (7:ℝ) * 4 = 28 := by
  have g : ∀ s : ℝ, volume (regionBetween (fun y => s * y) (fun y => s * y + 7) (Ioc 0 4)) = ENNReal.ofReal 28 := by
    intro s; rw [ploscina_paralelograma 7 4 s (by norm_num) (by norm_num)]; norm_num
  exact ⟨g t, g t', Real.sqrt_lt_sqrt (by positivity) (by nlinarith), by norm_num⟩

/-- Predpostavki `simulacija_zamik` se dajo izpolniti (zamik od 0 do 1). -/
example := simulacija_zamik 0 1 le_rfl one_pos

/-- Gradnik 3, kratko vprašanje: trapez z osnovnicama 7 in 3 ter višino 4 ima ploščino (7 + 3) · 4/2 = 20.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#vprasanje-trapez
besedilo: »\dfrac{(7 + 3) \cdot 4}{2} = 20\,\text{cm}^2$« -/
theorem vprasanje_trapez (A B C D : ℝ × ℝ) (h : Trap A B C D) (ha : raz A B = 7) (hc : raz C D = 3) (hv : Visina A B D 4) :
    pl (stir A B C D) = (7 + 3) * 4 / 2 ∧ ((7:ℝ) + 3) * 4 / 2 = 20 :=
  ⟨trapez_splosno A B C D 7 3 4 h ha hc hv, by norm_num⟩

/-- Predpostavke `vprasanje_trapez` se dajo izpolniti (trapez (0, 0), (7, 0), (4, 4), (1, 4)). -/
example := vprasanje_trapez (0, 0) (7, 0) (4, 4) (1, 4) lik_par.2.2.1 lik_par.2.2.2.1 lik_par.2.2.2.2.1 lik_par.2.2.2.2.2

/-- Gradnik 4, kratko vprašanje: romb z diagonalama 10 in 4 ima ploščino 10 · 4/2 = 20.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#vprasanje-romb
besedilo: »\dfrac{10 \cdot 4}{2} = 20\,\text{cm}^2$« -/
theorem vprasanje_romb (A B C D : ℝ × ℝ) (h : Romb A B C D) (he : raz A C = 10) (hf : raz B D = 4) :
    pl (stir A B C D) = 10 * 4 / 2 ∧ (10:ℝ) * 4 / 2 = 20 := ⟨romb_splosno A B C D 10 4 h he hf, by norm_num⟩

/-- Predpostavke `vprasanje_romb` se dajo izpolniti (romb z diagonalama 10 in 4). -/
example := vprasanje_romb (0, 0) (5, -2) (10, 0) (5, 2) lik_diag.1.1 lik_diag.1.2.1 lik_diag.1.2.2

/-- Gradnik 5, kratko vprašanje: deltoid z diagonalama 9 in 4 ima ploščino 9 · 4/2 = 18.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#vprasanje-deltoid
besedilo: »\dfrac{9 \cdot 4}{2} = 18\,\text{cm}^2$« -/
theorem vprasanje_deltoid (A B C D : ℝ × ℝ) (h : Delt A B C D) (he : raz A C = 9) (hf : raz B D = 4) :
    pl (stir A B C D) = 9 * 4 / 2 ∧ (9:ℝ) * 4 / 2 = 18 := ⟨deltoid_splosno A B C D 9 4 h he hf, by norm_num⟩

/-- Predpostavke `vprasanje_deltoid` se dajo izpolniti (deltoid z diagonalama 9 in 4). -/
example := vprasanje_deltoid (0, 0) (3, -2) (9, 0) (3, 2) lik_diag.2.2.1 lik_diag.2.2.2.1 lik_diag.2.2.2.2

/-! ## Kratka vprašanja, sneg -/

/-- Zakaj se tega učimo in Nazaj k snegu: obseg kvadrata in romba s stranico 4 m je 4 · 4 = 16 m; ploščina kvadrata
4 · 4 = 16 m², romba 4 · 2 = 8 m², kar je pol manj (16 = 2 · 8).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#sneg
besedilo: »Romb na gredici je paralelogram z $a = 4\,\text{m}$ in $v = 2\,\text{m}$: $S = 4 \cdot 2 = 8\,\text{m}^2$. Kvadrat ima $16\,\text{m}^2$. Na rombu je pol manj snega« -/
theorem sneg : (4 : ℝ) * 4 = 16 ∧ (4 : ℝ) * 2 = 8 ∧ (16 : ℝ) = 2 * 8 := by norm_num

/-- Kratka vprašanja (Gradniki 1–5): 2 · (9 + 5) = 28 cm; 9 · 4 = 36 cm²; (7 + 3) · 4/2 = 20 cm²; 10 · 4/2 = 20 cm²;
9 · 4/2 = 18 cm²; simulacija 7 · 4 = 28.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#kratka-vprasanja
besedilo: »Odgovor: $2 \cdot (9 + 5) = 28\,\text{cm}$.« -/
theorem kratka_vprasanja : (2 : ℝ) * (9 + 5) = 28 ∧ (9 : ℝ) * 4 = 36 ∧ ((7 : ℝ) + 3) * 4 / 2 = 20 ∧
    (10 : ℝ) * 4 / 2 = 20 ∧ (9 : ℝ) * 4 / 2 = 18 ∧ (7 : ℝ) * 4 = 28 := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1: o = 2 · (120 + 75) = 2 · 195 = 390 m, S = 120 · 60 = 7200 m².
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer1
besedilo: »Odgovor: obseg njive je $390\,\text{m}$, ploščina $7200\,\text{m}^2$.« -/
theorem primer1 : (2 : ℝ) * (120 + 75) = 2 * 195 ∧ (2 : ℝ) * 195 = 390 ∧ (120 : ℝ) * 60 = 7200 := by norm_num

/-- Primer 1 z mero: njiva (paralelogram a = 120, v = 60, poljuben zamik t) ima ploščino 7200 m².
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer1-mera
besedilo: »Ploščina: višina $60\,\text{m}$ je razdalja med stranicama $a$, zato množimo z $a$: $S = 120 \cdot 60 = 7200\,\text{m}^2$.« -/
theorem primer1_mera (t : ℝ) :
    volume (regionBetween (fun y => t * y) (fun y => t * y + 120) (Ioc 0 60)) = ENNReal.ofReal 7200 := by
  rw [ploscina_paralelograma 120 60 t (by norm_num) (by norm_num)]; norm_num

/-- Primer 2: 80 + 50 = 130, 130 · 40 = 5200, 5200 : 2 = 2600 m², o = 80 + 50 + 50 + 40 = 220 m; podatki so skladni:
poševni krak √((80 − 50)² + 40²) = 50.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2
besedilo: »Odgovor: poplavljena je površina $2600\,\text{m}^2$, ograje je $220\,\text{m}$.« -/
theorem primer2 : (80 : ℝ) + 50 = 130 ∧ (130 : ℝ) * 40 = 5200 ∧ (5200 : ℝ) / 2 = 2600 ∧
    ((80 : ℝ) + 50) * 40 / 2 = 2600 ∧ (80 : ℝ) + 50 + 50 + 40 = 220 ∧ √((80 - 50) ^ 2 + 40 ^ 2 : ℝ) = 50 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show ((80 - 50) ^ 2 + 40 ^ 2 : ℝ) = 50 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 2 z mero: pravokotni trapez a = 80, c = 50, v = 40 (t = 0) ima ploščino 2600 m².
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-mera
besedilo: »Delimo z $2$, ker je trapez polovica paralelograma: $5200 : 2 = 2600$, torej $S = 2600\,\text{m}^2$.« -/
theorem primer2_mera :
    volume (regionBetween (fun y => 0 * y) (fun y => 0 * y + 80 - (80 - 50) * y / 40) (Ioc 0 40)) =
      ENNReal.ofReal 2600 := by
  rw [ploscina_trapeza 80 50 40 0 (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Primer 3, korak 1–3 (enolično): 1260 = e · 40/2 natanko tedaj, ko je e = 63.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3
besedilo: »Delimo s $40$: $e = 2520 : 40 = 63\,\text{cm}$.« -/
theorem primer3 (e : ℝ) : 1260 = e * 40 / 2 ↔ e = 63 := by
  constructor <;> intro h <;> linarith

/-- Primer 3 (koraki): e · 40 = 2 · 1260 = 2520, e = 2520 : 40 = 63, preizkus 63 · 40/2 = 1260,
o = 2 · (25 + 52) = 2 · 77 = 154 cm; podatki so skladni: √(25² − 20²) + √(52² − 20²) = 15 + 48 = 63.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3-racun
besedilo: »Odgovor: vzdolžna palica je dolga $63\,\text{cm}$, traku potrebujemo $154\,\text{cm}$.« -/
theorem primer3_racun : (2 : ℝ) * 1260 = 2520 ∧ (2520 : ℝ) / 40 = 63 ∧ (63 : ℝ) * 40 / 2 = 1260 ∧
    (2 : ℝ) * (25 + 52) = 2 * 77 ∧ (2 : ℝ) * 77 = 154 ∧
    √((25 : ℝ) ^ 2 - 20 ^ 2) + √((52 : ℝ) ^ 2 - 20 ^ 2) = 15 + 48 ∧ (15 : ℝ) + 48 = 63 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num⟩
  rw [show ((25 : ℝ) ^ 2 - 20 ^ 2) = 15 ^ 2 by norm_num, show ((52 : ℝ) ^ 2 - 20 ^ 2) = 48 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num), Real.sqrt_sq (by norm_num)]

/-- Primer 4 (enolično): S = 16 · 12/2 = 96 m² in 96 = 10 · v natanko tedaj, ko je v = 9,6 m < 10 m.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer4
besedilo: »$v = 96 : 10 = 9{,}6\,\text{m}$. Odgovor: led pokriva $96\,\text{m}^2$, višina romba je $9{,}6\,\text{m}$.« -/
theorem primer4 (v : ℝ) : (16 : ℝ) * 12 / 2 = 96 ∧ (96 = 10 * v ↔ v = 9.6) ∧ (9.6 : ℝ) < 10 := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Skladnost podatkov: romb z diagonalama 16 in 12 ima stranico √(8² + 6²) = 10.
pomozno – skladnost podatkov naloge (stranica 10 iz diagonal 16 in 12); lekcija tega ne trdi -/
theorem primer4_stranica : √((8 : ℝ) ^ 2 + 6 ^ 2) = 10 := by
  rw [show ((8 : ℝ) ^ 2 + 6 ^ 2) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Primeri z liki v ravnini -/

/-- Primer 1 (formula): paralelogram s stranicama a = |AB|, b = |BC| in višino v_a ima obseg 2(a + b) in ploščino a · v_a.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer1-formula
besedilo: »$o = 2(a + b)$, $S = a \cdot v_a$« -/
theorem primer1_formula (A B C D : ℝ × ℝ) (a b v : ℝ) (h : Par A B C D) (ha : raz A B = a) (hb : raz B C = b)
    (hv : Visina A B D v) : obs A B C D = 2 * (a + b) ∧ pl (stir A B C D) = a * v := by
  have e := raz_enaka h.2
  refine ⟨?_, paralelogram_splosno A B C D a v h ha hv⟩
  unfold obs; rw [← e.1, ← e.2, ha, hb]; ring

/-- Primer 1, korak 1: nasprotni stranici njive sta enaki, zato je obseg 2 · (120 + 75) = 2 · 195 = 390.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer1-obseg
besedilo: »Obseg: nasprotni stranici sta enaki, zato $o = 2 \cdot (120 + 75) = 2 \cdot 195 = 390\,\text{m}$.« -/
theorem primer1_obseg (A B C D : ℝ × ℝ) (h : Par A B C D) (ha : raz A B = 120) (hb : raz B C = 75) :
    (raz C D = raz A B ∧ raz D A = raz B C) ∧ obs A B C D = 2 * (120 + 75) ∧ (2:ℝ) * (120 + 75) = 2 * 195 ∧
    (2:ℝ) * 195 = 390 := by
  have e := raz_enaka h.2
  refine ⟨⟨e.1.symm, e.2.symm⟩, ?_, by norm_num, by norm_num⟩
  unfold obs; rw [← e.1, ← e.2, ha, hb]; ring

/-- Primer 1, korak 3: stranica b = 75 ni pravokotna na a (sicer bi bila višina 75, ne 60) in v ploščini ne nastopa:
ploščina je 120 · 60, ne 120 · 75.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer1-stranica-b
besedilo: »Stranica $b = 75\,\text{m}$ v ploščini ne nastopa, ker ni pravokotna na $a$.« -/
theorem primer1_stranica_b (A B C D : ℝ × ℝ) (h : Par A B C D) (ha : raz A B = 120) (hb : raz D A = 75)
    (hv : Visina A B D 60) : (B.1 - A.1) * (D.1 - A.1) + (B.2 - A.2) * (D.2 - A.2) ≠ 0 ∧
    pl (stir A B C D) = 120 * 60 ∧ pl (stir A B C D) ≠ 120 * 75 := by
  have p := paralelogram_splosno A B C D 120 60 h ha hv
  refine ⟨fun e => ?_, p, by rw [p]; norm_num⟩
  have q := paralelogram_splosno A B C D 120 75 h ha (visina_krak e hb)
  rw [p] at q; norm_num at q

/-- Predpostavke `primer1_formula` se dajo izpolniti (njiva (0, 0), (120, 0), (165, 60), (45, 60)). -/
example := primer1_formula (0, 0) (120, 0) (165, 60) (45, 60) 120 75 60 lik_par.2.1.1 lik_par.2.1.2.1 lik_par.2.1.2.2.1
  lik_par.2.1.2.2.2

/-- Predpostavke `primer1_obseg` se dajo izpolniti (ista njiva). -/
example := primer1_obseg (0, 0) (120, 0) (165, 60) (45, 60) lik_par.2.1.1 lik_par.2.1.2.1 lik_par.2.1.2.2.1

/-- Predpostavke `primer1_stranica_b` se dajo izpolniti (ista njiva). -/
example := primer1_stranica_b (0, 0) (120, 0) (165, 60) (45, 60) lik_par.2.1.1 lik_par.2.1.2.1
  (by rw [raz_iff _ _ (by norm_num)]; norm_num) lik_par.2.1.2.2.2

/-- Travnik iz Primera 2: trapez z osnovnicama 80 in 50, poševnim krakom |BC| = 50 in krakom |DA| = 40, pravokotnim na AB. -/
def Travnik (A B C D : ℝ × ℝ) : Prop := Trap A B C D ∧ raz A B = 80 ∧ raz B C = 50 ∧ raz C D = 50 ∧ raz D A = 40 ∧
  (B.1 - A.1) * (D.1 - A.1) + (B.2 - A.2) * (D.2 - A.2) = 0

/-- Pomožno: tak travnik obstaja: (0, 0), (80, 0), (50, 40), (0, 40).
pomozno -/
theorem travnik : Travnik (0, 0) (80, 0) (50, 40) (0, 40) := by
  refine ⟨⟨by unfold Usm kr; norm_num, 5 / 8, by norm_num, by ext <;> norm_num⟩, ?_, ?_, ?_, ?_, by norm_num⟩ <;>
  · rw [raz_iff _ _ (by norm_num)]; norm_num

/-- Primer 2 (formula): trapez ima ploščino (a + c) · v/2 in obseg a + b + c + d.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-formula
besedilo: »$S = \dfrac{(a + c) \cdot v}{2}$, $o = a + b + c + d$« -/
theorem primer2_formula (A B C D : ℝ × ℝ) (a b c d v : ℝ) (h : Trap A B C D) (ha : raz A B = a) (hb : raz B C = b)
    (hc : raz C D = c) (hd : raz D A = d) (hv : Visina A B D v) :
    pl (stir A B C D) = (a + c) * v / 2 ∧ obs A B C D = a + b + c + d :=
  ⟨trapez_splosno A B C D a c v h ha hc hv, by unfold obs; rw [ha, hb, hc, hd]⟩

/-- Primer 2, korak 1: pravokotni krak |DA| = 40 je višina na osnovnico AB (nožišče je A).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-visina
besedilo: »Pravokotni krak je hkrati razdalja med osnovnicama, zato $v = 40\,\text{m}$.« -/
theorem primer2_visina (A B C D : ℝ × ℝ) (h : Travnik A B C D) : Visina A B D 40 := visina_krak h.2.2.2.2.2 h.2.2.2.2.1

/-- Primer 2, korak 2: vsota osnovnic je |AB| + |CD| = 80 + 50 = 130.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-osnovnici
besedilo: »Vsota osnovnic: $80 + 50 = 130\,\text{m}$.« -/
theorem primer2_osnovnici (A B C D : ℝ × ℝ) (h : Travnik A B C D) : raz A B + raz C D = 80 + 50 ∧ (80:ℝ) + 50 = 130 :=
  ⟨by rw [h.2.1, h.2.2.2.1], by norm_num⟩

/-- Primer 2, korak 3: vsota osnovnic krat višina je 130 · 40 = 5200, dvakratnik ploščine travnika.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-zmnozek
besedilo: »Pomnožimo z višino: $130 \cdot 40 = 5200$.« -/
theorem primer2_zmnozek (A B C D : ℝ × ℝ) (h : Travnik A B C D) :
    (raz A B + raz C D) * raz D A = 130 * 40 ∧ (130:ℝ) * 40 = 5200 ∧ 2 * pl (stir A B C D) = 5200 := by
  refine ⟨by rw [h.2.1, h.2.2.2.1, h.2.2.2.2.1]; norm_num, by norm_num, ?_⟩
  rw [trapez_splosno A B C D 80 50 40 h.1 h.2.1 h.2.2.2.1 (primer2_visina A B C D h)]; norm_num

/-- Primer 2, korak 5: obseg travnika je 80 + 50 + 50 + 40 = 220.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer2-obseg
besedilo: »Obseg: $80 + 50 + 50 + 40 = 220\,\text{m}$.« -/
theorem primer2_obseg (A B C D : ℝ × ℝ) (h : Travnik A B C D) :
    obs A B C D = 80 + 50 + 50 + 40 ∧ (80:ℝ) + 50 + 50 + 40 = 220 :=
  ⟨by unfold obs; rw [h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1], by norm_num⟩

/-- Predpostavke `primer2_formula` se dajo izpolniti (`travnik`). -/
example := primer2_formula (0, 0) (80, 0) (50, 40) (0, 40) 80 50 50 40 40 travnik.1 travnik.2.1 travnik.2.2.1
  travnik.2.2.2.1 travnik.2.2.2.2.1 (visina_krak travnik.2.2.2.2.2 travnik.2.2.2.2.1)

/-- Predpostavka `primer2_visina` se da izpolniti (`travnik`). -/
example := primer2_visina _ _ _ _ travnik

/-- Predpostavka `primer2_osnovnici` se da izpolniti (`travnik`). -/
example := primer2_osnovnici _ _ _ _ travnik

/-- Predpostavka `primer2_zmnozek` se da izpolniti (`travnik`). -/
example := primer2_zmnozek _ _ _ _ travnik

/-- Predpostavka `primer2_obseg` se da izpolniti (`travnik`). -/
example := primer2_obseg _ _ _ _ travnik

/-- Zmaj iz Primera 3: deltoid s stranicama 25 in 52, prečno diagonalo f = |BD| = 40 in ploščino 1260. -/
def Zmaj (A B C D : ℝ × ℝ) : Prop :=
  Delt A B C D ∧ raz A B = 25 ∧ raz B C = 52 ∧ raz B D = 40 ∧ pl (stir A B C D) = 1260

/-- Pomožno: tak zmaj obstaja: (0, 0), (15, −20), (63, 0), (15, 20).
pomozno -/
theorem zmaj : Zmaj (0, 0) (15, -20) (63, 0) (15, 20) := by
  have k := lik_delt 63 15 20 (by norm_num) (by norm_num)
  refine ⟨k.1, by rw [raz_iff _ _ (by norm_num)]; norm_num, by rw [raz_iff _ _ (by norm_num)]; norm_num,
    by rw [k.2.2.2]; norm_num, ?_⟩
  rw [deltoid_splosno _ _ _ _ 63 (2 * 20) k.1 k.2.2.1 k.2.2.2]; norm_num

/-- Primer 3, korak 1: iz formule za deltoid sledi 1260 = e · 40/2 za neznano diagonalo e = |AC|.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3-vstavimo
besedilo: »Vstavimo podatke: $1260 = \dfrac{e \cdot 40}{2}$.« -/
theorem primer3_vstavimo (A B C D : ℝ × ℝ) (e : ℝ) (h : Zmaj A B C D) (he : raz A C = e) : 1260 = e * 40 / 2 := by
  rw [← h.2.2.2.2, deltoid_splosno A B C D e 40 h.1 he h.2.2.2.1]

/-- Primer 3, korak 2: enačba, pomnožena z 2: e · 40 = 2 · 1260 = 2520.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3-pomnozimo
besedilo: »Obe strani pomnožimo z $2$: $e \cdot 40 = 2 \cdot 1260 = 2520$.« -/
theorem primer3_pomnozimo (A B C D : ℝ × ℝ) (e : ℝ) (h : Zmaj A B C D) (he : raz A C = e) :
    (1260 = e * 40 / 2 ↔ e * 40 = 2 * 1260) ∧ e * 40 = 2 * 1260 ∧ (2:ℝ) * 1260 = 2520 := by
  have := primer3_vstavimo A B C D e h he
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by linarith, by norm_num⟩

/-- Primer 3, korak 4 (preizkus): diagonala zmaja je 63 in ploščina iz nje je 63 · 40/2 = 1260.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3-preizkus
besedilo: »Preizkus: $\dfrac{63 \cdot 40}{2} = 1260$« -/
theorem primer3_preizkus (A B C D : ℝ × ℝ) (h : Zmaj A B C D) :
    raz A C = 63 ∧ pl (stir A B C D) = 63 * 40 / 2 ∧ (63:ℝ) * 40 / 2 = 1260 := by
  have := (primer3_pomnozimo A B C D _ h rfl).2.1
  exact ⟨by linarith, by rw [h.2.2.2.2]; norm_num, by norm_num⟩

/-- Primer 3, korak 5: obseg zmaja je 2 · (25 + 52) = 2 · 77 = 154.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer3-obseg
besedilo: »Obseg: $o = 2 \cdot (25 + 52) = 2 \cdot 77 = 154\,\text{cm}$« -/
theorem primer3_obseg (A B C D : ℝ × ℝ) (h : Zmaj A B C D) :
    obs A B C D = 2 * (25 + 52) ∧ (2:ℝ) * (25 + 52) = 2 * 77 ∧ (2:ℝ) * 77 = 154 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  unfold obs; rw [← h.1.2.1, ← h.1.2.2, h.2.1, h.2.2.1]; ring

/-- Predpostavki `primer3_vstavimo` se dajo izpolniti (`zmaj`, e = 63). -/
example := primer3_vstavimo _ _ _ _ 63 zmaj (primer3_preizkus _ _ _ _ zmaj).1

/-- Predpostavki `primer3_pomnozimo` se dajo izpolniti (`zmaj`, e = 63). -/
example := primer3_pomnozimo _ _ _ _ 63 zmaj (primer3_preizkus _ _ _ _ zmaj).1

/-- Predpostavka `primer3_preizkus` se da izpolniti (`zmaj`). -/
example := primer3_preizkus _ _ _ _ zmaj

/-- Predpostavka `primer3_obseg` se da izpolniti (`zmaj`). -/
example := primer3_obseg _ _ _ _ zmaj

/-- Primer 4, korak 1: ribnik (romb z diagonalama 16 in 12) ima ploščino 16 · 12/2 = 96.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer4-diagonali
besedilo: »Iz diagonal: $S = \dfrac{16 \cdot 12}{2} = 96\,\text{m}^2$.« -/
theorem primer4_diagonali (A B C D : ℝ × ℝ) (h : Romb A B C D) (he : raz A C = 16) (hf : raz B D = 12) :
    pl (stir A B C D) = 16 * 12 / 2 ∧ (16:ℝ) * 12 / 2 = 96 := ⟨romb_splosno A B C D 16 12 h he hf, by norm_num⟩

/-- Primer 4, korak 2: romb je paralelogram, zato je ploščina tudi a · v; pri a = 10 je torej 96 = 10 · v.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#primer4-enacba
besedilo: »Romb je paralelogram, zato velja tudi $S = a \cdot v$, torej $96 = 10 \cdot v$.« -/
theorem primer4_enacba (A B C D : ℝ × ℝ) (v : ℝ) (h : Romb A B C D) (he : raz A C = 16) (hf : raz B D = 12)
    (ha : raz A B = 10) (hv : Visina A B D v) : Par A B C D ∧ pl (stir A B C D) = 10 * v ∧ 96 = 10 * v := by
  have p := paralelogram_splosno A B C D 10 v h.1 ha hv
  have q := primer4_diagonali A B C D h he hf
  exact ⟨h.1, p, by rw [← p, q.1, q.2]⟩

/-- Predpostavke `primer4_diagonali` se dajo izpolniti (romb (0, 0), (8, −6), (16, 0), (8, 6)). -/
example := primer4_diagonali (0, 0) (8, -6) (16, 0) (8, 6) lik_diag.2.1.1 lik_diag.2.1.2.1 lik_diag.2.1.2.2

/-- Predpostavke `primer4_enacba` se dajo izpolniti (isti romb, v = 9,6). -/
example := primer4_enacba (0, 0) (8, -6) (16, 0) (8, 6) 9.6 lik_diag.2.1.1 lik_diag.2.1.2.1 lik_diag.2.1.2.2
  (by rw [raz_iff _ _ (by norm_num)]; norm_num)
  ⟨(2.24, -1.68), ⟨0.28, by ext <;> norm_num⟩, by norm_num, by rw [raz_iff _ _ (by norm_num)]; norm_num⟩

/-- Pogoste napake 3: v formulah za trapez, romb (z diagonalama) in deltoid je deljenje z 2, pri paralelogramu ga ni: a · v_a/2
(formula za trikotnik ABD) je pri paralelogramu napačna.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#napaka-deljenje
besedilo: »Pri trapezu, rombu (z diagonalama) in deltoidu je v formuli deljenje z $2$. Pri paralelogramu ga ni, $S = a \cdot v_a$« -/
theorem napaka_deljenje (A B C D : ℝ × ℝ) (a c v : ℝ) (ha : raz A B = a) (hc : raz C D = c) (hv : Visina A B D v) :
    (Trap A B C D → pl (stir A B C D) = (a + c) * v / 2) ∧
    (Romb A B C D → pl (stir A B C D) = raz A C * raz B D / 2) ∧
    (Delt A B C D → pl (stir A B C D) = raz A C * raz B D / 2) ∧
    (Par A B C D → pl (stir A B C D) = a * v ∧ pl (stir A B C D) ≠ a * v / 2 ∧ pl (lik {A, B, D}) = a * v / 2) := by
  refine ⟨fun h => trapez_splosno A B C D a c v h ha hc hv, fun h => romb_splosno A B C D _ _ h rfl rfl,
    fun h => deltoid_splosno A B C D _ _ h rfl rfl, fun h => ?_⟩
  have p := paralelogram_splosno A B C D a v h ha hv
  have q : 0 < pl (stir A B C D) := by rw [pl_stir h.1]; exact half_pos (add_pos h.1.1 h.1.2)
  exact ⟨p, fun e => by rw [e] at p; rw [e] at q; linarith, by rw [pl_trik, det_visina hv, ha]⟩

/-- Predpostavke `napaka_deljenje` se dajo izpolniti (paralelogram 9, 5 z višino 4). -/
example := (napaka_deljenje (0, 0) (9, 0) (12, 4) (3, 4) 9 9 4 lik_par.1.2.1
  (by rw [raz_iff _ _ (by norm_num)]; norm_num) lik_par.1.2.2.2).2.2.2 lik_par.1.1

/-- Pomožno (Bolj natančno): zasuk trapeza ABCD za 180° okoli razpolovišča kraka BC (X ↦ B + C − X) da trapez z oglišči
A' = B + C − A in D' = B + C − D; skupaj z izvirnikom ima oglišča paralelograma A D' A' D z osnovnico a + c in višino v.
pomozno -/
theorem dva_trapeza (A B C D : ℝ × ℝ) (a c v : ℝ) (h : Trap A B C D) (ha : raz A B = a) (hc : raz C D = c)
    (hv : Visina A B D v) : Par A (B + C - D) (B + C - A) D ∧ raz A (B + C - D) = a + c ∧
    Visina A (B + C - D) D v ∧ pl (stir A (B + C - D) (B + C - A) D) = (a + c) * v ∧
    pl (stir A (B + C - D) (B + C - A) D) = 2 * pl (stir A B C D) := by
  have ht := trapez_splosno A B C D a c v h ha hc hv
  obtain ⟨hu, k, hk, h⟩ := h
  have e1 := congrArg Prod.fst h; have e2 := congrArg Prod.snd h
  simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e1 e2
  have f1 : C.1 = D.1 + k * (B.1 - A.1) := by linarith
  have f2 : C.2 = D.2 + k * (B.2 - A.2) := by linarith
  have a0 : 0 ≤ a := by rw [← ha]; exact raz_nonneg _ _
  have hsq := (raz_iff A B a0).mp ha
  have hc' : c = k * a := by
    rw [← hc, raz_iff _ _ (mul_nonneg hk.le a0), mul_pow, ← hsq, e1, e2]; ring
  have hr : raz A (B + C - D) = a + c := by
    rw [raz_iff _ _ (by rw [hc']; positivity), hc']
    simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add]
    rw [f1, f2]; linear_combination (1 + k) ^ 2 * hsq
  have hP : Par A (B + C - D) (B + C - A) D := by
    refine ⟨?_, by abel⟩
    obtain ⟨u1, u2⟩ := hu
    unfold Usm kr at *
    simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add]
    rw [f1, f2] at u1 ⊢
    constructor <;> nlinarith
  have hV : Visina A (B + C - D) D v := by
    obtain ⟨N, ⟨t, hN⟩, ho, hd⟩ := hv
    refine ⟨N, ⟨t / (1 + k), ?_⟩, ?_, hd⟩
    · rw [hN]; ext
      · simp only [Prod.fst_add, Prod.smul_fst, Prod.fst_sub, smul_eq_mul]; rw [f1]; field_simp; ring
      · simp only [Prod.snd_add, Prod.smul_snd, Prod.snd_sub, smul_eq_mul]; rw [f2]; field_simp; ring
    · simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add]
      rw [f1, f2]; linear_combination (1 + k) * ho
  have p := paralelogram_splosno _ _ _ _ _ v hP hr hV
  exact ⟨hP, hr, hV, p, by rw [p, ht]; ring⟩

/-- Na sliki (trapez 7, 3, 4): trapez in njegova zasukana kopija tvorita paralelogram z osnovnico 7 + 3 = 10 in višino 4 s
ploščino 40; en trapez je polovica, 20 kvadratkov.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#slika-trapez
besedilo: »paralelogram z osnovnico $7 + 3 = 10$ in višino $4$, to je $40$ kvadratkov. En trapez je pol: $20$ kvadratkov.« -/
theorem slika_trapez (A B C D : ℝ × ℝ) (h : Trap A B C D) (ha : raz A B = 7) (hc : raz C D = 3) (hv : Visina A B D 4) :
    Par A (B + C - D) (B + C - A) D ∧ raz A (B + C - D) = 7 + 3 ∧ (7:ℝ) + 3 = 10 ∧ Visina A (B + C - D) D 4 ∧
    pl (stir A (B + C - D) (B + C - A) D) = 40 ∧ pl (stir A B C D) = 40 / 2 ∧ (40:ℝ) / 2 = 20 := by
  obtain ⟨p, r, V, q, w⟩ := dva_trapeza A B C D 7 3 4 h ha hc hv
  have q' : pl (stir A (B + C - D) (B + C - A) D) = 40 := by rw [q]; norm_num
  exact ⟨p, r, by norm_num, V, q', by rw [q'] at w; linarith, by norm_num⟩

/-- Predpostavke `slika_trapez` se dajo izpolniti (trapez (0, 0), (7, 0), (4, 4), (1, 4)). -/
example := slika_trapez (0, 0) (7, 0) (4, 4) (1, 4) lik_par.2.2.1 lik_par.2.2.2.1 lik_par.2.2.2.2.1 lik_par.2.2.2.2.2

/-- Bolj natančno (od kod formula za trapez): paralelogram iz trapeza in kopije, zasukane okoli razpolovišča kraka BC, ima
osnovnico a + c, višino v in ploščino (a + c) · v; trapez je polovica.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#trapez-od-kod
besedilo: »Njegova ploščina je $(a + c) \cdot v$, trapez je polovica.« -/
theorem trapez_od_kod (A B C D : ℝ × ℝ) (a c v : ℝ) (h : Trap A B C D) (ha : raz A B = a) (hc : raz C D = c)
    (hv : Visina A B D v) : Par A (B + C - D) (B + C - A) D ∧ raz A (B + C - D) = a + c ∧ Visina A (B + C - D) D v ∧
    pl (stir A (B + C - D) (B + C - A) D) = (a + c) * v ∧ pl (stir A B C D) = (a + c) * v / 2 := by
  obtain ⟨p, r, V, q, -⟩ := dva_trapeza A B C D a c v h ha hc hv
  exact ⟨p, r, V, q, trapez_splosno A B C D a c v h ha hc hv⟩

/-- Predpostavke `trapez_od_kod` se dajo izpolniti (trapez 7, 3, 4). -/
example := trapez_od_kod (0, 0) (7, 0) (4, 4) (1, 4) 7 3 4 lik_par.2.2.1 lik_par.2.2.2.1 lik_par.2.2.2.2.1 lik_par.2.2.2.2.2

/-- Na sliki (romb in deltoid, e = 8, f = 6): deltoid (in z njim romb) leži v pravokotniku 8 krat 6 z 48 kvadratki in ima
24 kvadratkov, pol pravokotnika. Lik je postavljen z diagonalo e na os x: (0, 0), (q, −3), (8, 0), (q, 3), 0 ≤ q ≤ 8; pri q = 4 je romb.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#slika-deltoid
besedilo: »Lik ima $24$ kvadratkov, pol pravokotnika.« -/
theorem slika_deltoid (q : ℝ) (h0 : 0 ≤ q) (h8 : q ≤ 8) :
    stir (0, 0) (q, -3) (8, 0) (q, 3) ⊆ Icc (0:ℝ) 8 ×ˢ Icc (-3:ℝ) 3 ∧ pl (Icc (0:ℝ) 8 ×ˢ Icc (-3:ℝ) 3) = 8 * 6 ∧
    (8:ℝ) * 6 = 48 ∧ pl (stir (0, 0) (q, -3) (8, 0) (q, 3)) = 24 ∧ (24:ℝ) = 48 / 2 ∧
    (q = 4 → Romb (0, 0) (q, -3) (8, 0) (q, 3)) := by
  have k := lik_delt 8 q 3 (by norm_num) (by norm_num)
  have cx : Convex ℝ (Icc (0:ℝ) 8 ×ˢ Icc (-3:ℝ) 3) := (convex_Icc _ _).prod (convex_Icc _ _)
  refine ⟨union_subset (convexHull_min ?_ cx) (convexHull_min ?_ cx), ?_, by norm_num, ?_, by norm_num, fun e => k.2.1 (by linarith)⟩
  · rintro p (rfl | rfl | rfl) <;> simp only [mem_prod, mem_Icc] <;> refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  · rintro p (rfl | rfl | rfl) <;> simp only [mem_prod, mem_Icc] <;> refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  · unfold pl
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (by norm_num), ENNReal.toReal_ofReal (by norm_num)]; norm_num
  · rw [deltoid_splosno _ _ _ _ 8 (2 * 3) k.1 k.2.2.1 k.2.2.2]; norm_num

/-- Predpostavki `slika_deltoid` se dajo izpolniti (q = 4, romb). -/
example := (slika_deltoid 4 (by norm_num) (by norm_num)).2.2.2.2.2 rfl

/-! ## Drugače -/

/-- Na sliki: paralelogram 7 · 4 = 28; trapez 7 + 3 = 10, 10 · 4 = 40, 40/2 = 20; romb in deltoid 8 · 6 = 48,
48/2 = 24 kvadratkov.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#na-sliki
besedilo: »Lik postane pravokotnik $7$ krat $4$, to je $28$ kvadratkov.« -/
theorem na_sliki : (7 : ℝ) * 4 = 28 ∧ (7 : ℝ) + 3 = 10 ∧ (10 : ℝ) * 4 = 40 ∧ (40 : ℝ) / 2 = 20 ∧
    (8 : ℝ) * 6 = 48 ∧ (48 : ℝ) / 2 = 24 := by norm_num

/-- Bolj natančno (obe formuli za romb se ujemata): 8 · 6/2 = 24 cm², v = 24 : 5 = 4,8 cm, 5 · 4,8 = 24; stranica
je res √(4² + 3²) = 5.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#romb-ujemanje
besedilo: »Njegova višina je zato $24 : 5 = 4{,}8\,\text{cm}$ in res je $5 \cdot 4{,}8 = 24$.« -/
theorem romb_ujemanje : (8 : ℝ) * 6 / 2 = 24 ∧ (24 : ℝ) / 5 = 4.8 ∧ (5 : ℝ) * 4.8 = 24 ∧
    √((4 : ℝ) ^ 2 + 3 ^ 2) = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show ((4 : ℝ) ^ 2 + 3 ^ 2) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Preveri se -/

/-- Preveri se 1: (9 + 5) · 6/2 = 84/2 = 42 cm² (ne 84, ne 9 · 5 · 6/2 = 135, ne 9 + 5 + 6 = 20).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#kviz1
besedilo: »$S = \dfrac{(9 + 5) \cdot 6}{2} = \dfrac{84}{2} = 42\,\text{cm}^2$.« -/
theorem kviz1 : ((9 : ℝ) + 5) * 6 / 2 = 84 / 2 ∧ (84 : ℝ) / 2 = 42 ∧ (9 : ℝ) * 5 * 6 / 2 = 135 ∧
    (9 : ℝ) + 5 + 6 = 20 ∧ (42 : ℝ) ≠ 84 := by norm_num

/-- Preveri se 3: pravilno je 12 · 5 = 60 cm², ne 12 · 7 = 84, ne 84/2 = 42; 2 · (12 + 7) = 38 je obseg.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#kviz3
besedilo: »Ploščina paralelograma je $a \cdot v_a = 12 \cdot 5 = 60\,\text{cm}^2$.« -/
theorem kviz3 : (12 : ℝ) * 5 = 60 ∧ (12 : ℝ) * 7 = 84 ∧ (60 : ℝ) ≠ 84 ∧ (84 : ℝ) / 2 = 42 ∧
    (2 : ℝ) * (12 + 7) = 38 := by norm_num

/-- Preveri se 4: romb 10 · 6/2 = 30 cm², paralelogram 10 · 3 = 30 cm²: ploščini sta enaki (ne 60, ne 50).
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#kviz4
besedilo: »Romb: $\dfrac{10 \cdot 6}{2} = 30\,\text{cm}^2$. Paralelogram: $10 \cdot 3 = 30\,\text{cm}^2$.« -/
theorem kviz4 : (10 : ℝ) * 6 / 2 = 30 ∧ (10 : ℝ) * 3 = 30 ∧ (10 : ℝ) * 6 = 60 ∧ (10 : ℝ) * 5 = 50 := by norm_num

/-- Preveri se 5: S = (14 + 8) · 4/2 = 44 m², snega 44 · 50 = 2200 kg (ne 88 · 50 = 4400, ne (14 + 8) · 5/2 · 50 =
2750, ne obseg 14 + 8 + 5 + 5 = 32 krat 50 = 1600); podatki so skladni: √(((14 − 8)/2)² + 4²) = 5.
trditev: MAT-OS-7/obseg-in-ploscina-stirikotnikov#kviz5
besedilo: »$S = \dfrac{(14 + 8) \cdot 4}{2} = 44\,\text{m}^2$, snega je $44 \cdot 50 = 2200\,\text{kg}$.« -/
theorem kviz5 : ((14 : ℝ) + 8) * 4 / 2 = 44 ∧ (44 : ℝ) * 50 = 2200 ∧ (88 : ℝ) * 50 = 4400 ∧
    ((14 : ℝ) + 8) * 5 / 2 * 50 = 2750 ∧ (14 : ℝ) + 8 + 5 + 5 = 32 ∧ (32 : ℝ) * 50 = 1600 ∧
    √(((14 - 8) / 2) ^ 2 + 4 ^ 2 : ℝ) = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show (((14 - 8) / 2) ^ 2 + 4 ^ 2 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

end Evklid.Lekcije.MAT_OS_7.ObsegInPloscinaStirikotnikov
