/-
vir: content/lessons/UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija.md
sha256: e3bca12b1f985c703eca33ef9d0419fb6f58d80afff0bcc68c2715397d412dbe
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene; vektorji so v ℝ³ (`Fin 3 → ℝ`), dolžina `norma`, kot med
vektorjema `Kot a b θ` (0 ≤ θ ≤ π in a·b = |a||b| cos θ). Naravni zakoni so definicije oziroma predpostavke: Lorentzova sila q(v × B)
(`silaN`), sila na vodnik I(l × B) (`silaV`), Newtonov zakon z odvodi, Amperov zakon samo za poti, ki ju lekcija uporabi (krožnica okoli
vodnika `Vodnik`, pravokotnik skozi steno tuljave `Tuljava`; krožni integral polja je pri tem pravi integral vzdolž poti), Biot-Savartov
zakon kot integral po komponentah (`biot`) in indukcijski zakon za en ovoj U = −dΦ/dt (`Ovoj`). Oblika polja (tangentno in odvisno le od
r; vzdolž osi in zunaj nič) je v modelu predpostavka simetrije. μ₀ = 4π·10⁻⁷ (`mu0`). »≈« je dokazan z mejo pol enote zadnjega
zapisanega mesta.
Ni v Leanu: da zakoni veljajo (izkustvo) in Amperov zakon za poljubno pot; pravilo desne roke kot kretnja; stalna gostota toka in
stacionarnost kot pogoj; tipične velikosti polj; enačbi za sklenjeno ploskev (pretok nič) in za vrtinčno električno polje; zakaj Amperov
zakon pri krožni zanki ne zadošča; dolga tuljava kot približek; navor na zanko, elektromotor, vrtinčni tokovi, kemijski premik; risba
(smeri toka in sile so izračunane); produkt z zaokroženim
2,84 v koraku 6 Naloge 1 (da 0,6965, dokazano je 0,696 z nezaokroženo hitrostjo); besedila nalog (podatki so v predpostavkah izrekov); seznam »Za izpit« kot navodilo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.MagnetnoPoljeInIndukcija

open Real Matrix

/-! ## Količine in zakoni -/

/-- Indukcijska konstanta. -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Osnovni naboj. -/
noncomputable def e0 : ℝ := 1.602 * 10 ^ (-19 : ℤ)
/-- Atomska enota mase. -/
noncomputable def u0 : ℝ := 1.66 * 10 ^ (-27 : ℤ)

/-- Dolžina vektorja. -/
noncomputable def norma (a : Fin 3 → ℝ) : ℝ := √(a ⬝ᵥ a)
/-- θ je kot med vektorjema a in b (med 0 in π). -/
def Kot (a b : Fin 3 → ℝ) (θ : ℝ) : Prop := 0 ≤ θ ∧ θ ≤ π ∧ a ⬝ᵥ b = norma a * norma b * cos θ
/-- Lorentzova sila na naboj q s hitrostjo v v polju B. -/
noncomputable def silaN (q : ℝ) (v B : Fin 3 → ℝ) : Fin 3 → ℝ := q • (v ⨯₃ B)
/-- Sila na raven vodnik l (v smeri toka I) v homogenem polju B. -/
noncomputable def silaV (I : ℝ) (l B : Fin 3 → ℝ) : Fin 3 → ℝ := I • (l ⨯₃ B)

/-- Gibanje naboja q z maso m v ravnini, pravokotni na homogeno polje (0, 0, B): lega (x, y), hitrost (u, w), Newtonov zakon z
Lorentzovo silo. -/
def Gibanje (q m B : ℝ) (x y u w : ℝ → ℝ) : Prop := ∀ t, HasDerivAt x (u t) t ∧ HasDerivAt y (w t) t ∧
  ∃ a b, HasDerivAt u a t ∧ HasDerivAt w b t ∧ m • ![a, b, 0] = silaN q ![u t, w t, 0] ![0, 0, B]

/-- Krožni integral ravninskega polja F po krožnici s polmerom r okoli izhodišča: ∫ F(γ(φ))·γ'(φ) dφ. -/
noncomputable def poKrogu (F : ℝ → ℝ → ℝ × ℝ) (r : ℝ) : ℝ :=
  ∫ φ in (0 : ℝ)..(2 * π), ((F (r * cos φ) (r * sin φ)).1 * (-(r * sin φ)) + (F (r * cos φ) (r * sin φ)).2 * (r * cos φ))
/-- Osno simetrično polje s krožnimi silnicami: na razdalji r je velikosti b(r) in tangentno na krožnico. -/
noncomputable def krozno (b : ℝ → ℝ) (x y : ℝ) : ℝ × ℝ :=
  (b √(x ^ 2 + y ^ 2) * (-y / √(x ^ 2 + y ^ 2)), b √(x ^ 2 + y ^ 2) * (x / √(x ^ 2 + y ^ 2)))
/-- Dolg raven vodnik s tokom I: b(r) je gostota polja na razdalji r; Amperov zakon za krožnice okoli vodnika. -/
def Vodnik (μ I : ℝ) (b : ℝ → ℝ) : Prop := ∀ r, 0 < r → poKrogu (krozno b) r = μ * I

/-- Krožni integral polja F = (vzdolž osi, prečno) po pravokotniku z notranjo stranico x pri ρ₁ in zunanjo pri ρ₂. -/
noncomputable def poPravokotniku (F : ℝ → ℝ → ℝ × ℝ) (x ρ₁ ρ₂ : ℝ) : ℝ :=
  (∫ z in (0 : ℝ)..x, (F z ρ₁).1) + (∫ ρ in ρ₁..ρ₂, (F x ρ).2) - (∫ z in (0 : ℝ)..x, (F z ρ₂).1) - ∫ ρ in ρ₁..ρ₂, (F 0 ρ).2
/-- Polje dolge tuljave s polmerom a: znotraj homogeno in vzdolž osi, zunaj nič. -/
noncomputable def osno (a B : ℝ) (_ ρ : ℝ) : ℝ × ℝ := (if ρ < a then B else 0, 0)
/-- Dolga tuljava z N ovoji na dolžini l: pravokotnik z notranjo stranico x objame N·x/l ovojev s tokom I. -/
def Tuljava (μ N I l B : ℝ) : Prop := ∃ a, 0 < a ∧ ∀ x ρ₁ ρ₂, 0 < x → 0 ≤ ρ₁ → ρ₁ < a → a ≤ ρ₂ →
  poPravokotniku (osno a B) x ρ₁ ρ₂ = μ * (N * x / l * I)

/-- Biot-Savartov zakon: komponenta i polja toka I po poti γ (0 ≤ φ ≤ 2π, γ' njen odvod) v točki P. -/
noncomputable def biot (μ I : ℝ) (γ γ' : ℝ → Fin 3 → ℝ) (P : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  ∫ φ in (0 : ℝ)..(2 * π), (μ * I / (4 * π) * ((γ' φ ⨯₃ ((norma (P - γ φ))⁻¹ • (P - γ φ))) i / norma (P - γ φ) ^ 2))
/-- Krožnica s polmerom R v ravnini z = 0. -/
noncomputable def krog (R φ : ℝ) : Fin 3 → ℝ := ![R * cos φ, R * sin φ, 0]
/-- Njen odvod po φ. -/
noncomputable def krog' (R φ : ℝ) : Fin 3 → ℝ := ![-(R * sin φ), R * cos φ, 0]

/-- Indukcijski zakon za en ovoj: napetost u je negativni odvod pretoka Φ skozi ovoj. -/
def Ovoj (Φ u : ℝ → ℝ) : Prop := ∀ t, HasDerivAt Φ (-u t) t
/-- Tuljava iz N enakih ovojev z istim pretokom Φ: napetost je vsota napetosti ovojev. -/
def Indukcija (N : ℕ) (Φ U : ℝ → ℝ) : Prop := ∃ u : Fin N → ℝ → ℝ, (∀ i, Ovoj Φ (u i)) ∧ ∀ t, U t = ∑ i, u i t

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem dot3 (a b : Fin 3 → ℝ) : a ⬝ᵥ b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by
  simp [dotProduct, Fin.sum_univ_three]
/-- pomozno -/
theorem dot_nn (a : Fin 3 → ℝ) : 0 ≤ a ⬝ᵥ a := by
  rw [dot3]; nlinarith [mul_self_nonneg (a 0), mul_self_nonneg (a 1), mul_self_nonneg (a 2)]
/-- pomozno -/
theorem norma_nn (a : Fin 3 → ℝ) : 0 ≤ norma a := Real.sqrt_nonneg _
/-- pomozno -/
theorem norma_sq (a : Fin 3 → ℝ) : norma a ^ 2 = a ⬝ᵥ a := Real.sq_sqrt (dot_nn a)
/-- pomozno -/
theorem norma_smul (c : ℝ) (a : Fin 3 → ℝ) : norma (c • a) = |c| * norma a := by
  unfold norma
  rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs]
/-- pomozno -/
theorem koren {x y : ℝ} (hy : 0 ≤ y) (h : x = y ^ 2) : √x = y := by rw [h, Real.sqrt_sq hy]
/-- pomozno -/
theorem kv_meje {a b v : ℝ} (hv : 0 ≤ v) (hb : 0 ≤ b) (h1 : a ^ 2 < v ^ 2) (h2 : v ^ 2 < b ^ 2) : a < v ∧ v < b :=
  ⟨lt_of_pow_lt_pow_left₀ 2 hv h1, lt_of_pow_lt_pow_left₀ 2 hb h2⟩

/-- Velikost vektorskega produkta.
pomozno -/
theorem norma_cross {a b : Fin 3 → ℝ} {θ : ℝ} (h : Kot a b θ) : norma (a ⨯₃ b) = norma a * norma b * sin θ := by
  obtain ⟨h0, hp, hd⟩ := h
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have hsq : (a ⨯₃ b) ⬝ᵥ (a ⨯₃ b) = (norma a * norma b * sin θ) ^ 2 := by
    rw [cross_dot_cross, dotProduct_comm b a, hd, ← norma_sq a, ← norma_sq b]
    have := sin_sq_add_cos_sq θ
    linear_combination (norma a ^ 2 * norma b ^ 2) * (-this)
  rw [norma, hsq]
  exact Real.sqrt_sq (mul_nonneg (mul_nonneg (norma_nn a) (norma_nn b)) hs)
/-- pomozno -/
theorem kot_pravi (x y : ℝ) : Kot ![x, 0, 0] ![0, y, 0] (π / 2) := ⟨by positivity, by linarith [pi_pos], by simp⟩
/-- pomozno -/
theorem kot_nic : Kot ![2, 0, 0] ![3, 0, 0] 0 := ⟨le_rfl, pi_pos.le, by
  rw [dot3, norma, norma, koren (y := 2) (by norm_num) (by rw [dot3]; simp; norm_num), koren (y := 3) (by norm_num) (by rw [dot3]; simp; norm_num)]
  simp⟩

/-- Funkcija z ničelnim odvodom za t ≥ 0 je stalna.
pomozno -/
theorem konst {f : ℝ → ℝ} (h : ∀ t, 0 ≤ t → HasDerivWithinAt f 0 (Set.Ici 0) t) {t : ℝ} (ht : 0 ≤ t) : f t = f 0 :=
  constant_of_has_deriv_right_zero (fun x hx => (h x hx.1).continuousWithinAt.mono fun _ hy => hy.1)
    (fun x hx => (h x hx.1).mono (Set.Ici_subset_Ici.2 hx.1)) t ⟨ht, le_rfl⟩
/-- Edina rešitev enačbe f' = k f za t ≥ 0.
pomozno -/
theorem eksp {f : ℝ → ℝ} {k : ℝ} (h : ∀ t, 0 ≤ t → HasDerivWithinAt f (k * f t) (Set.Ici 0) t) {t : ℝ} (ht : 0 ≤ t) :
    f t = f 0 * exp (k * t) := by
  have g : ∀ t, 0 ≤ t → HasDerivWithinAt (fun t => f t * exp (-(k * t))) 0 (Set.Ici 0) t := fun t ht => by
    have h2 : HasDerivWithinAt (fun t => exp (-(k * t))) (exp (-(k * t)) * -(k * 1)) (Set.Ici 0) t :=
      ((hasDerivAt_id t).const_mul k).neg.exp.hasDerivWithinAt
    exact ((h t ht).mul h2).congr_deriv (by ring)
  have e := konst g ht
  simp only [mul_zero, neg_zero, exp_zero, mul_one] at e
  rw [← e, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]
/-- Funkcija A·e^(kt) reši to enačbo.
pomozno -/
theorem eksp_je (A k t : ℝ) : HasDerivAt (fun t => A * exp (k * t)) (k * (A * exp (k * t))) t := by
  have h : HasDerivAt (fun t => A * exp (k * t)) (A * (exp (k * t) * (k * 1))) t := ((hasDerivAt_id t).const_mul k).exp.const_mul A
  exact h.congr_deriv (by ring)

/-- Enačbi u' = ωw, w' = −ωu imata za rešitev vrtenje s kotno hitrostjo ω.
pomozno -/
theorem vrtenje {u w : ℝ → ℝ} {ω : ℝ} (hu : ∀ t, HasDerivAt u (ω * w t) t) (hw : ∀ t, HasDerivAt w (-(ω * u t)) t) (t : ℝ) :
    u t = u 0 * cos (ω * t) + w 0 * sin (ω * t) ∧ w t = w 0 * cos (ω * t) - u 0 * sin (ω * t) := by
  have hc : ∀ t, HasDerivAt (fun t => cos (ω * t)) (-sin (ω * t) * (ω * 1)) t := fun t => ((hasDerivAt_id t).const_mul ω).cos
  have hs : ∀ t, HasDerivAt (fun t => sin (ω * t)) (cos (ω * t) * (ω * 1)) t := fun t => ((hasDerivAt_id t).const_mul ω).sin
  have z : ∀ f : ℝ → ℝ, (∀ t, HasDerivAt f 0 t) → f t = f 0 := fun f h =>
    is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t 0
  have a := z (fun t => u t * cos (ω * t) - w t * sin (ω * t)) fun t => (((hu t).mul (hc t)).sub ((hw t).mul (hs t))).congr_deriv (by ring)
  have b := z (fun t => u t * sin (ω * t) + w t * cos (ω * t)) fun t => (((hu t).mul (hs t)).add ((hw t).mul (hc t))).congr_deriv (by ring)
  simp only [mul_zero, cos_zero, sin_zero, mul_one, sub_zero, zero_add] at a b
  have p := sin_sq_add_cos_sq (ω * t)
  constructor
  · linear_combination cos (ω * t) * a + sin (ω * t) * b - u t * p
  · linear_combination cos (ω * t) * b - sin (ω * t) * a - w t * p

/-! ## Lorentzova sila in kroženje -/

/-- Točka 2: velikost Lorentzove sile q(v × B) je |q||v||B| sin θ.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#lorentz
besedilo: »$$\vec{F} = q\,\vec{v} \times \vec{B}, \qquad F = |q|vB\sin\theta.$$« -/
theorem lorentz (q : ℝ) {v B : Fin 3 → ℝ} {θ : ℝ} (h : Kot v B θ) :
    silaN q v B = q • (v ⨯₃ B) ∧ norma (silaN q v B) = |q| * norma v * norma B * sin θ :=
  ⟨rfl, by rw [silaN, norma_smul, norma_cross h]; ring⟩

example := lorentz (-2) (kot_pravi 2 3)

/-- Točka 2: sila je pravokotna na hitrost in polje, za nasproten naboj nasprotna, vzdolž polja nič; njena moč je nič; skupna sila
q(E + v × B) ima moč samo zaradi električnega polja.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#brez-dela
besedilo: »Sila je pravokotna na hitrost in na polje; smer dobimo s pravilom desne roke (za negativen naboj je nasprotna). Naboj, ki se giblje vzporedno s poljem, ne čuti sile. Ker je sila pravokotna na hitrost, **ne opravlja dela** (njena moč je $P = \vec{F} \cdot \vec{v} = q(\vec{v} \times \vec{B}) \cdot \vec{v} = 0$): spremeni smer, ne pa velikosti hitrosti. Če sta prisotni tudi električno in magnetno polje, je celotna sila $\vec{F} = q(\vec{E} + \vec{v} \times \vec{B})$.« -/
theorem brez_dela (q : ℝ) (v B E : Fin 3 → ℝ) : silaN q v B ⬝ᵥ v = 0 ∧ silaN q v B ⬝ᵥ B = 0 ∧ silaN (-q) v B = -silaN q v B ∧
    (∀ c : ℝ, silaN q (c • B) B = 0) ∧ q • (E + v ⨯₃ B) = q • E + silaN q v B ∧ (q • (E + v ⨯₃ B)) ⬝ᵥ v = (q • E) ⬝ᵥ v := by
  have a : silaN q v B ⬝ᵥ v = 0 := by rw [dotProduct_comm, silaN, dotProduct_smul, dot_self_cross, smul_zero]
  have e : q • (E + v ⨯₃ B) = q • E + silaN q v B := by rw [silaN, smul_add]
  exact ⟨a, by rw [dotProduct_comm, silaN, dotProduct_smul, dot_cross_self, smul_zero], by simp [silaN],
    fun c => by simp [silaN], e, by rw [e, add_dotProduct, a, add_zero]⟩

/-- Newtonov zakon po komponentah.
pomozno -/
theorem gib_enacbi {q m B : ℝ} {x y u w : ℝ → ℝ} (hm : 0 < m) (h : Gibanje q m B x y u w) :
    (∀ t, HasDerivAt u (q * B / m * w t) t) ∧ ∀ t, HasDerivAt w (-(q * B / m * u t)) t := by
  constructor <;> intro t <;> obtain ⟨-, -, a, b, ha, hb, e⟩ := h t
  · have k := congrFun e 0
    simp [silaN, cross_apply] at k
    exact ha.congr_deriv (by field_simp; linarith)
  · have k := congrFun e 1
    simp [silaN, cross_apply] at k
    exact hb.congr_deriv (by field_simp; linarith)

/-- Kroženje s frekvenco ω = qB/m in začetno hitrostjo (v, 0) je gibanje v polju.
pomozno -/
theorem gib_je {q m B : ℝ} (hm : 0 < m) (hq : q ≠ 0) (hB : 0 < B) (v : ℝ) : Gibanje q m B (fun t => m * v / (q * B) * sin (q * B / m * t))
    (fun t => m * v / (q * B) * cos (q * B / m * t)) (fun t => v * cos (q * B / m * t)) (fun t => -(v * sin (q * B / m * t))) := fun t => by
  have hl : HasDerivAt (fun t => q * B / m * t) (q * B / m * 1) t := (hasDerivAt_id t).const_mul (q * B / m)
  have hc : HasDerivAt (fun t => cos (q * B / m * t)) (-sin (q * B / m * t) * (q * B / m * 1)) t := hl.cos
  have hs : HasDerivAt (fun t => sin (q * B / m * t)) (cos (q * B / m * t) * (q * B / m * 1)) t := hl.sin
  refine ⟨(hs.const_mul _).congr_deriv (by field_simp), (hc.const_mul _).congr_deriv (by field_simp), _, _, hc.const_mul v,
    (hs.const_mul v).fun_neg, ?_⟩
  ext i
  fin_cases i <;> simp [silaN, cross_apply] <;> field_simp

/-- Točka 3: iz Newtonovega zakona z Lorentzovo silo sledi: hitrost v = √(u² + w²) je stalna, sila ima stalno velikost |q|vB, tir je
krožnica s polmerom mv/(|q|B) okoli stalnega središča, lega glede na središče pa se vrti s kotno hitrostjo qB/m.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#krozenje
besedilo: »Potem ima sila stalno velikost $|q|vB$ in je ves čas pravokotna na hitrost, zato naboj enakomerno kroži.« -/
theorem krozenje {q m B : ℝ} {x y u w : ℝ → ℝ} (hm : 0 < m) (hq : q ≠ 0) (hB : 0 < B) (h : Gibanje q m B x y u w) :
    (∀ t, √(u t ^ 2 + w t ^ 2) = √(u 0 ^ 2 + w 0 ^ 2)) ∧
    (∀ t, norma (silaN q ![u t, w t, 0] ![0, 0, B]) = |q| * √(u 0 ^ 2 + w 0 ^ 2) * B) ∧
    ∃ X Y, ∀ t, √((x t - X) ^ 2 + (y t - Y) ^ 2) = m * √(u 0 ^ 2 + w 0 ^ 2) / (|q| * B) ∧
      x t - X = (x 0 - X) * cos (q * B / m * t) + (y 0 - Y) * sin (q * B / m * t) ∧
      y t - Y = (y 0 - Y) * cos (q * B / m * t) - (x 0 - X) * sin (q * B / m * t) := by
  obtain ⟨hu, hw⟩ := gib_enacbi hm h
  have r := vrtenje hu hw
  have s : ∀ t, u t ^ 2 + w t ^ 2 = u 0 ^ 2 + w 0 ^ 2 := fun t => by
    rw [(r t).1, (r t).2]; linear_combination (u 0 ^ 2 + w 0 ^ 2) * sin_sq_add_cos_sq (q * B / m * t)
  have hω : q * B / m ≠ 0 := div_ne_zero (mul_ne_zero hq hB.ne') hm.ne'
  have qa : 0 < |q| := abs_pos.2 hq
  refine ⟨fun t => by rw [s t], fun t => ?_, x 0 + w 0 / (q * B / m), y 0 - u 0 / (q * B / m), fun t => ?_⟩
  · refine koren (by positivity) ?_
    rw [mul_pow, mul_pow, sq_abs, Real.sq_sqrt (by positivity), ← s t, dot3]
    simp [silaN, cross_apply]; ring
  · have z : ∀ f : ℝ → ℝ, (∀ t, HasDerivAt f 0 t) → f t = f 0 := fun f h =>
      is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t 0
    have a : x t - (x 0 + w 0 / (q * B / m)) = -(w t / (q * B / m)) := by
      have := z (fun t => x t + w t / (q * B / m)) fun t => ((h t).1.add ((hw t).div_const _)).congr_deriv (by
        rw [neg_div, mul_div_cancel_left₀ _ hω, add_neg_cancel])
      linarith
    have b : y t - (y 0 - u 0 / (q * B / m)) = u t / (q * B / m) := by
      have := z (fun t => y t - u t / (q * B / m)) fun t => ((h t).2.1.sub ((hu t).div_const _)).congr_deriv (by
        rw [mul_div_cancel_left₀ _ hω, sub_self])
      linarith
    refine ⟨koren (by positivity) ?_, ?_, ?_⟩
    · have e : (-(w t / (q * B / m))) ^ 2 + (u t / (q * B / m)) ^ 2 = (u t ^ 2 + w t ^ 2) * m ^ 2 / (q ^ 2 * B ^ 2) := by field_simp; ring
      rw [a, b, e, s t, div_pow, mul_pow m, mul_pow |q|, sq_abs, Real.sq_sqrt (by positivity), mul_comm]
    · rw [a, (r t).2]; ring
    · rw [b, (r t).1]; ring

example := krozenje one_pos (by norm_num) two_pos (gib_je (q := -3) (m := 1) (B := 2) one_pos (by norm_num) two_pos 5)

/-- Točka 3: enačba |q|vB = mv²/r in ω = v/r dasta polmer in ciklotronsko frekvenco, ki je pri vseh hitrostih enaka.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#polmer
besedilo: »$$r = \frac{mv}{|q|B}, \qquad \omega = \frac{|q|B}{m}.$$« -/
theorem polmer {q m v B r ω : ℝ} (hq : q ≠ 0) (hm : 0 < m) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r) (hc : |q| * v * B = m * v ^ 2 / r) (hω : ω = v / r) :
    r = m * v / (|q| * B) ∧ ω = |q| * B / m := by
  have qa : 0 < |q| := abs_pos.2 hq
  rw [eq_div_iff hr.ne'] at hc
  have k : |q| * B * r = m * v := mul_left_cancel₀ hv.ne' (by linarith)
  exact ⟨by rw [eq_div_iff (by positivity)]; linarith, by rw [hω, div_eq_div_iff hr.ne' hm.ne']; linarith⟩

example := polmer (q := -1) (m := 6) (v := 2) (B := 3) (r := 4) (ω := 1 / 2) (by norm_num) (by norm_num) two_pos three_pos (by norm_num) (by norm_num)
  (by norm_num)

/-- Točka 3: ω ni odvisna od hitrosti; pri enaki energiji W in naboju je polmer √(2mW)/(|q|B), zato ima večja masa večji polmer.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#ciklotron
besedilo: »Krožna frekvenca (**ciklotronska frekvenca**) ni odvisna od hitrosti. Na tem delujeta ciklotron in masni spektrometer: ioni z enako energijo in nabojem, a različno maso, opišejo krožnice z različnim polmerom.« -/
theorem ciklotron {q B : ℝ} (hq : q ≠ 0) (hB : 0 < B) :
    (∀ m v v' r r', 0 < m → 0 < v → 0 < v' → 0 < r → 0 < r' → |q| * v * B = m * v ^ 2 / r → |q| * v' * B = m * v' ^ 2 / r' → v / r = v' / r') ∧
    ∀ m m' v v' r r' W, 0 < m → m < m' → 0 < v → 0 < v' → 0 < r → 0 < r' → W = m * v ^ 2 / 2 → W = m' * v' ^ 2 / 2 → |q| * v * B = m * v ^ 2 / r →
      |q| * v' * B = m' * v' ^ 2 / r' → r < r' := by
  have qa : 0 < |q| := abs_pos.2 hq
  constructor
  · intro m v v' r r' hm hv hv' hr hr' h h'
    rw [(polmer hq hm hv hB hr h rfl).2, (polmer hq hm hv' hB hr' h' rfl).2]
  · intro m m' v v' r r' W hm hmm hv hv' hr hr' hW hW' h h'
    have hm' := hm.trans hmm
    rw [(polmer hq hm hv hB hr h rfl).1, (polmer hq hm' hv' hB hr' h' rfl).1]
    refine div_lt_div_of_pos_right (lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_) (by positivity)
    have e1 : (m * v) ^ 2 = m * (2 * W) := by rw [hW]; ring
    have e2 : (m' * v') ^ 2 = m' * (2 * W) := by rw [hW']; ring
    have hW0 : 0 < W := by rw [hW]; positivity
    rw [e1, e2]; gcongr

example := (ciklotron (q := 1) (B := 1) one_ne_zero one_pos).1 1 1 2 1 2 one_pos one_pos two_pos one_pos two_pos (by norm_num) (by norm_num)
example := (ciklotron (q := 1) (B := 1) one_ne_zero one_pos).2 1 4 2 1 2 4 2 one_pos (by norm_num) two_pos one_pos two_pos (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: pri nabojih e in −e, enaki hitrosti in 1836-krat manjši masi je polmer elektrona 1836-krat manjši; lega protona glede na
središče se vrti s kotom −(eB/m)t, elektrona s kotom nasprotnega predznaka.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#elektron-proton
besedilo: »Elektron. Naboja sta po velikosti enaka, elektron pa ima okoli $1836$-krat manjšo maso, zato je po $r = mv/(|q|B)$ tudi njegov polmer toliko manjši. Krožita v nasprotnih smereh, ker imata naboja nasproten predznak.« -/
theorem elektron_proton {e m v B rp re : ℝ} (he : 0 < e) (hm : 0 < m) (hv : 0 < v) (hB : 0 < B) (hp : 0 < rp) (hr : 0 < re)
    (cp : |e| * v * B = 1836 * m * v ^ 2 / rp) (ce : |-e| * v * B = m * v ^ 2 / re) :
    rp = 1836 * re ∧ silaN (-e) ![v, 0, 0] ![0, 0, B] = -silaN e ![v, 0, 0] ![0, 0, B] ∧ e * B / (1836 * m) * ((-e) * B / m) < 0 := by
  have a := (polmer he.ne' (by positivity) hv hB hp cp rfl).1
  have b := (polmer (neg_ne_zero.2 he.ne') hm hv hB hr ce rfl).1
  rw [abs_neg] at b
  refine ⟨by rw [a, b]; ring, by simp [silaN], ?_⟩
  have : e * B / (1836 * m) * ((-e) * B / m) = -(e * B / (1836 * m) * (e * B / m)) := by ring
  rw [this, neg_lt_zero]; positivity

example := elektron_proton (e := 1) (m := 1) (v := 1) (B := 1) (rp := 1836) (re := 1) one_pos one_pos one_pos one_pos (by norm_num) one_pos (by norm_num)
  (by norm_num)

/-! ## Sila na vodnik in Amperov zakon -/

/-- Točka 4: velikost sile I(l × B) na raven vodnik je IlB sin θ.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#sila-vodnik
besedilo: »$$\vec{F} = I\,\vec{l} \times \vec{B}, \qquad F = IlB\sin\theta,$$« -/
theorem sila_vodnik {I : ℝ} (hI : 0 ≤ I) {l B : Fin 3 → ℝ} {θ : ℝ} (h : Kot l B θ) :
    silaV I l B = I • (l ⨯₃ B) ∧ norma (silaV I l B) = I * norma l * norma B * sin θ :=
  ⟨rfl, by rw [silaV, norma_smul, norma_cross h, abs_of_nonneg hI]; ring⟩

example := sila_vodnik (I := 2) (by norm_num) (kot_pravi 2 3)

/-- Točka 4: vsota nSl enakih Lorentzovih sil na nosilce e₀ s hitrostjo v_d vzdolž vodnika (enotski vektor smeri s) je I(l × B) z
I = ne₀v_dS; po velikosti nSl·e₀v_dB sin θ = IlB sin θ.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#izpeljava-sile
besedilo: »*Izpeljava:* v vodniku s presekom $S$ je $n$ nosilcev osnovnega naboja $e_0$ na enoto prostornine, ki potujejo s povprečno hitrostjo $v_d$, zato je $I = ne_0v_dS$. Na $nSl$ nosilcev deluje skupna sila $nSl\,e_0v_dB\sin\theta = IlB\sin\theta$.« -/
theorem izpeljava_sile {n e₀ vd S l I θ : ℝ} (hI : I = n * e₀ * vd * S) (s B : Fin 3 → ℝ) :
    (n * (S * l)) • silaN e₀ (vd • s) B = silaV I (l • s) B ∧ ∀ b : ℝ, n * S * l * (e₀ * vd * b * sin θ) = I * l * b * sin θ := by
  subst hI
  refine ⟨?_, fun b => by ring⟩
  simp only [silaN, silaV, map_smul, LinearMap.smul_apply, smul_smul]
  congr 1; ring

example := izpeljava_sile (n := 1) (e₀ := 2) (vd := 3) (S := 4) (l := 5) (I := 24) (θ := 1) (by norm_num) ![1, 0, 0] ![0, 1, 0]

/-- Krožni integral tangentnega polja po krožnici je b(r)·2πr.
pomozno -/
theorem krog_int (b : ℝ → ℝ) {r : ℝ} (hr : 0 < r) : poKrogu (krozno b) r = b r * (2 * π * r) := by
  have e : ∀ φ, √((r * cos φ) ^ 2 + (r * sin φ) ^ 2) = r := fun φ =>
    koren hr.le (by linear_combination r ^ 2 * sin_sq_add_cos_sq φ)
  have f : ∀ φ, (krozno b (r * cos φ) (r * sin φ)).1 * (-(r * sin φ)) + (krozno b (r * cos φ) (r * sin φ)).2 * (r * cos φ) = b r * r := fun φ => by
    simp only [krozno, e]; field_simp; linear_combination b r * sin_sq_add_cos_sq φ
  simp only [poKrogu, f, intervalIntegral.integral_const, smul_eq_mul]; ring

/-- pomozno -/
theorem vodnik_je (μ I : ℝ) : Vodnik μ I (fun r => μ * I / (2 * π * r)) := fun r hr => by
  rw [krog_int _ hr]; field_simp

/-- pomozno -/
theorem vodnik_b {μ I r : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hr : 0 < r) : b r = μ * I / (2 * π * r) := by
  rw [eq_div_iff (by positivity), ← h r hr, krog_int b hr]

/-- Točka 5: integral tangentnega polja po krožnici je B·2πr, po Amperovem zakonu je enak μ₀I.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#vodnik-integral
besedilo: »**Dolg raven vodnik.** Silnice so krožnice okoli vodnika; zaradi simetrije je $B$ na krožnici s polmerom $r$ povsod enako velik in tangenten nanjo, zato je $B \cdot 2\pi r = \mu_0I$, torej« -/
theorem vodnik_integral {μ I : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) {r : ℝ} (hr : 0 < r) :
    poKrogu (krozno b) r = b r * (2 * π * r) ∧ b r * (2 * π * r) = μ * I ∧ ∀ φ, √((krozno b (r * cos φ) (r * sin φ)).1 ^ 2 +
      (krozno b (r * cos φ) (r * sin φ)).2 ^ 2) = |b r| := by
  refine ⟨krog_int b hr, by rw [← krog_int b hr, h r hr], fun φ => koren (abs_nonneg _) ?_⟩
  have e : √((r * cos φ) ^ 2 + (r * sin φ) ^ 2) = r := koren hr.le (by linear_combination r ^ 2 * sin_sq_add_cos_sq φ)
  simp only [krozno, e, sq_abs]; field_simp; linear_combination b r ^ 2 * sin_sq_add_cos_sq φ

example := vodnik_integral (vodnik_je 2 3) one_pos

/-- Točka 5: iz Amperovega zakona za krožnico sledi polje dolgega ravnega vodnika.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#vodnik-polje
besedilo: »$$B = \frac{\mu_0I}{2\pi r}.$$« -/
theorem vodnik_polje {μ I r : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hr : 0 < r) : b r = μ * I / (2 * π * r) := vodnik_b h hr

example := vodnik_polje (vodnik_je 2 3) one_pos

/-- Krožni integral po pravokotniku skozi steno tuljave je Bx.
pomozno -/
theorem prav_int {a B x ρ₁ ρ₂ : ℝ} (h1 : ρ₁ < a) (h2 : a ≤ ρ₂) : poPravokotniku (osno a B) x ρ₁ ρ₂ = B * x := by
  simp [poPravokotniku, osno, h1, not_lt.2 h2, mul_comm]
/-- pomozno -/
theorem tuljava_B {μ N I l B : ℝ} (hl : 0 < l) (h : Tuljava μ N I l B) : B = μ * N * I / l := by
  obtain ⟨a, ha, h⟩ := h
  have := h 1 0 a one_pos le_rfl ha le_rfl
  rw [prav_int ha le_rfl] at this
  rw [← mul_one B, this]; field_simp
/-- pomozno -/
theorem tuljava_je {l : ℝ} (hl : 0 < l) (μ N I : ℝ) : Tuljava μ N I l (μ * N * I / l) :=
  ⟨1, one_pos, fun x ρ₁ ρ₂ _ _ h1 h2 => by rw [prav_int h1 h2]; field_simp⟩

/-- Točka 5: krožni integral po pravokotniku je Bx (prispevki zunanje in obeh prečnih stranic so nič), objeti tok je NIx/l.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#tuljava-integral
besedilo: »**Dolga tuljava** z $N$ ovoji na dolžini $l$. V notranjosti je polje homogeno in vzporedno z osjo, zunaj pa skoraj nič. Pot v obliki pravokotnika z eno stranico dolžine $x$ v notranjosti objame $Nx/l$ ovojev. K integralu prispeva le notranja stranica ($Bx$): zunaj je polje zanemarljivo, na stranicah, pravokotnih na os, pa je $\vec{B}$ pravokoten na pot. Iz $Bx = \mu_0NIx/l$ sledi« -/
theorem tuljava_integral {μ N I l B x a : ℝ} (hx : 0 < x) (h : poPravokotniku (osno a B) x 0 (2 * a) = μ * (N * x / l * I)) (ha : 0 < a) :
    (∫ z in (0 : ℝ)..x, (osno a B z 0).1) = B * x ∧ (∫ z in (0 : ℝ)..x, (osno a B z (2 * a)).1) = 0 ∧
      (∀ z, (∫ ρ in (0 : ℝ)..(2 * a), (osno a B z ρ).2) = 0) ∧ B * x = μ * N * I * x / l ∧ B = μ * N * I / l := by
  have e := h
  rw [prav_int ha (by linarith)] at e
  have k : B * x = μ * N * I * x / l := by rw [e]; ring
  refine ⟨by simp [osno, ha, mul_comm], ?_, fun z => by simp [osno], k, mul_right_cancel₀ hx.ne' (by rw [k]; ring)⟩
  have : ¬ 2 * a < a := by linarith
  simp [osno, this]

example := tuljava_integral (μ := 1) (N := 6) (I := 2) (l := 3) (B := 4) (x := 5) (a := 1) (by norm_num)
  (by rw [prav_int one_pos (by norm_num)]; norm_num) one_pos

/-- Točka 5: polje v dolgi tuljavi iz Amperovega zakona.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#tuljava-polje
besedilo: »$$B = \frac{\mu_0NI}{l}.$$« -/
theorem tuljava_polje {μ N I l B : ℝ} (hl : 0 < l) (h : Tuljava μ N I l B) : B = μ * N * I / l := tuljava_B hl h

example := tuljava_polje two_pos (tuljava_je two_pos 1 3 5)

/-- krog' je odvod poti krog.
pomozno -/
theorem krog_odvod (R φ : ℝ) : HasDerivAt (krog R) (krog' R φ) φ := by
  rw [hasDerivAt_pi]; intro i
  fin_cases i
  · simpa [krog, krog'] using (hasDerivAt_cos φ).const_mul R
  · simpa [krog, krog'] using (hasDerivAt_sin φ).const_mul R
  · simpa [krog, krog'] using hasDerivAt_const φ (0 : ℝ)
/-- pomozno -/
theorem krog_norma {R : ℝ} (hR : 0 < R) (φ : ℝ) : norma (0 - krog R φ) = R := by
  refine koren hR.le ?_
  rw [dot3]; simp [krog]; linear_combination R ^ 2 * sin_sq_add_cos_sq φ
/-- Prispevek dl × r̂ v središču kroga je (0, 0, R).
pomozno -/
theorem krog_cross {R : ℝ} (hR : 0 < R) (φ : ℝ) : krog' R φ ⨯₃ ((norma (0 - krog R φ))⁻¹ • (0 - krog R φ)) = ![0, 0, R] := by
  rw [krog_norma hR]; ext i
  fin_cases i
  · simp [krog, krog', cross_apply]
  · simp [krog, krog', cross_apply]
  · simp [krog, krog', cross_apply]; field_simp; linear_combination sin_sq_add_cos_sq φ
/-- Polje v središču krožne zanke iz Biot-Savartovega zakona, po komponentah.
pomozno -/
theorem zanka_B (μ I : ℝ) {R : ℝ} (hR : 0 < R) (i : Fin 3) : biot μ I (krog R) (krog' R) 0 i = ![0, 0, μ * I / (2 * R)] i := by
  have e : ∀ φ, krog' R φ ⨯₃ (R⁻¹ • (0 - krog R φ)) = ![0, 0, R] := fun φ => by have := krog_cross hR φ; rwa [krog_norma hR] at this
  simp only [biot, krog_norma hR, e, intervalIntegral.integral_const, smul_eq_mul, sub_zero]
  have := pi_pos.ne'
  fin_cases i
  · simp
  · simp
  · simp; field_simp; ring

/-- Točka 5: polje v središču krožne zanke po Biot-Savartovem zakonu.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#zanka-sredisce
besedilo: »Polje v središču krožne zanke s polmerom $R$ je $B = \mu_0I/(2R)$; to izračunamo z Biot-Savartovim zakonom, ker Amperov tu ni dovolj.« -/
theorem zanka_sredisce (μ I : ℝ) {R : ℝ} (hR : 0 < R) : biot μ I (krog R) (krog' R) 0 2 = μ * I / (2 * R) := zanka_B μ I hR 2

example := zanka_sredisce 1 2 three_pos

/-- Točka 6: vodnika sta vzdolž osi z, prvi skozi izhodišče, drugi skozi (r, 0, 0). Polje prvega na mestu drugega je tangentno na
krožnico, sila na dolžino l drugega vodnika pa kaže k prvemu pri tokovih istega predznaka in stran od njega pri nasprotnih.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#vzporedna-vodnika
besedilo: »**6. Sila med vzporednima vodnikoma.** Vodnik 1 ustvari na mestu vodnika 2 polje $\mu_0I_1/(2\pi r)$, ki deluje na vodnik 2 s silo $F/l = \mu_0I_1I_2/(2\pi r)$. Vodnika z enako usmerjenima tokovoma se privlačita, z nasprotno usmerjenima se odbijata.« -/
theorem vzporedna_vodnika {μ I₁ r : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I₁ b) (hμ : 0 < μ) (hr : 0 < r) (I₂ : ℝ) {l : ℝ} (hl : 0 < l) :
    krozno b r 0 = (0, μ * I₁ / (2 * π * r)) ∧
    silaV I₂ ![0, 0, l] ![(krozno b r 0).1, (krozno b r 0).2, 0] = ![-(μ * I₁ * I₂ / (2 * π * r) * l), 0, 0] ∧
    (0 < I₁ * I₂ → -(μ * I₁ * I₂ / (2 * π * r) * l) < 0) ∧ (I₁ * I₂ < 0 → 0 < -(μ * I₁ * I₂ / (2 * π * r) * l)) := by
  have k : krozno b r 0 = (0, μ * I₁ / (2 * π * r)) := by
    have : √(r ^ 2 + 0 ^ 2) = r := koren hr.le (by ring)
    simp only [krozno, this, neg_zero, zero_div, mul_zero, div_self hr.ne', mul_one, vodnik_b h hr]
  have e : μ * I₁ * I₂ / (2 * π * r) * l = I₁ * I₂ * (μ * l / (2 * π * r)) := by ring
  have p : 0 < μ * l / (2 * π * r) := by positivity
  refine ⟨k, ?_, fun h' => ?_, fun h' => ?_⟩
  · rw [k]; ext i; fin_cases i <;> simp [silaV, cross_apply]; ring
  · rw [e, neg_lt_zero]; positivity
  · rw [e, neg_pos]; exact mul_neg_of_neg_of_pos h' p

example := (vzporedna_vodnika (vodnik_je 1 2) one_pos one_pos 3 one_pos).2.2.1 (by norm_num)
example := (vzporedna_vodnika (vodnik_je 1 2) one_pos one_pos (-3) one_pos).2.2.2 (by norm_num)

/-! ## Pretok, indukcija, generator, samoindukcija -/

/-- Točka 7: pretok skozi pravokotnik a×b z normalo n (|n| = 1) kot integral B·n po ploskvi; v homogenem polju je BS cos θ = B·S, S = (ab)n.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#pretok
besedilo: »$$\Phi_m = BS\cos\theta = \vec{B} \cdot \vec{S},$$« -/
theorem pretok {B n : Fin 3 → ℝ} {a b θ : ℝ} (hn : norma n = 1) (h : Kot B n θ) :
    (∫ _ in (0 : ℝ)..a, ∫ _ in (0 : ℝ)..b, B ⬝ᵥ n) = norma B * (a * b) * cos θ ∧ norma B * (a * b) * cos θ = B ⬝ᵥ ((a * b) • n) := by
  have e : B ⬝ᵥ n = norma B * cos θ := by rw [h.2.2, hn, mul_one]
  simp only [intervalIntegral.integral_const, smul_eq_mul, sub_zero, dotProduct_smul, e]
  constructor <;> ring

/-- pomozno -/
theorem norma_ena : norma ![0, 1, 0] = 1 := koren zero_le_one (by rw [dot3]; simp)
example := pretok (B := ![2, 0, 0]) (a := 1) (b := 2) norma_ena (kot_pravi 2 1)

/-- Obstoj: ovoji s podanim odvajalnim pretokom.
pomozno -/
theorem ind_iff {N : ℕ} {Φ U φ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) : Indukcija N Φ U ↔ ∀ t, U t = -(N * φ t) := by
  constructor
  · rintro ⟨u, h, hU⟩ t
    have : ∀ i, u i t = -φ t := fun i => by have := (h i t).unique (hΦ t); linarith
    rw [hU t, Finset.sum_congr rfl fun i _ => this i]; simp
  · intro h
    exact ⟨fun _ t => -φ t, fun _ t => by simpa using hΦ t, fun t => by rw [h t]; simp⟩
/-- pomozno -/
theorem lin_odvod (a c t : ℝ) : HasDerivAt (fun t => c + a * t) a t := by simpa using ((hasDerivAt_id t).const_mul a).const_add c

/-- Tabela: stalen pretok, kakršenkoli že je, ne da napetosti.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#miruje
besedilo: »| Magnet miruje zunaj ali v tuljavi | $0$ |« -/
theorem miruje {N : ℕ} {U : ℝ → ℝ} {Φ₀ : ℝ} (h : Indukcija N (fun _ => Φ₀) U) (t : ℝ) : U t = 0 := by
  rw [(ind_iff (fun t => hasDerivAt_const t Φ₀)).1 h]; simp

example := miruje (N := 2) (Φ₀ := 5) ((ind_iff (fun t => hasDerivAt_const t 5)).2 fun _ => rfl) 1

/-- Če se pretok med t₁ in t₂ spremeni, je vmes napetost različna od nič; njeno povprečje ima predznak −ΔΦ.
pomozno -/
theorem odklon {N : ℕ} (hN : 0 < N) {Φ U : ℝ → ℝ} (h : Indukcija N Φ U) {t₁ t₂ : ℝ} (ht : t₁ < t₂) :
    ∃ t, t₁ < t ∧ t < t₂ ∧ U t = -(N * ((Φ t₂ - Φ t₁) / (t₂ - t₁))) := by
  have hd : ∀ t, HasDerivAt Φ (deriv Φ t) t := fun t => by
    obtain ⟨u, k, -⟩ := h; exact (k ⟨0, hN⟩ t).differentiableAt.hasDerivAt
  obtain ⟨c, hc, e⟩ := exists_hasDerivAt_eq_slope Φ (deriv Φ) ht (fun x _ => (hd x).continuousAt.continuousWithinAt) (fun x _ => hd x)
  exact ⟨c, hc.1, hc.2, by rw [(ind_iff hd).1 h c, e]⟩

/-- Tabela: ko pretok skozi tuljavo naraste, se vmes pojavi napetost.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#noter
besedilo: »| Magnet potiskamo v tuljavo | odklon |« -/
theorem noter {N : ℕ} (hN : 0 < N) {Φ U : ℝ → ℝ} (h : Indukcija N Φ U) {t₁ t₂ : ℝ} (ht : t₁ < t₂) (hΦ : Φ t₁ < Φ t₂) :
    ∃ t, t₁ < t ∧ t < t₂ ∧ U t < 0 := by
  obtain ⟨t, a, b, e⟩ := odklon hN h ht
  have := sub_pos.2 ht
  have := sub_pos.2 hΦ
  exact ⟨t, a, b, by rw [e, neg_lt_zero]; positivity⟩

/-- pomozno -/
theorem ind_lin (N : ℕ) (a c : ℝ) : Indukcija N (fun t => c + a * t) (fun _ => -(N * a)) := (ind_iff fun t => lin_odvod a c t).2 fun _ => rfl
example := noter two_pos (ind_lin 2 3 1) (t₁ := 0) (t₂ := 1) one_pos (by norm_num)

/-- Tabela: pri obratnem gibanju (isti potek pretoka v obratnem vrstnem redu) je napetost ob ustreznem času nasprotna.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#ven
besedilo: »| Magnet vlečemo ven | odklon v nasprotno smer |« -/
theorem ven {N : ℕ} {Φ U V : ℝ → ℝ} {T : ℝ} (hd : Differentiable ℝ Φ) (h : Indukcija N Φ U) (h' : Indukcija N (fun t => Φ (T - t)) V) (t : ℝ) :
    V t = -U (T - t) := by
  have a := (ind_iff fun t => (hd t).hasDerivAt).1 h (T - t)
  have k : ∀ t, HasDerivAt (fun t => Φ (T - t)) (-deriv Φ (T - t)) t := fun t => by
    simpa using (hd (T - t)).hasDerivAt.comp_const_sub T t
  rw [(ind_iff k).1 h' t, a]; ring

/-- pomozno -/
theorem lin_dif (a c : ℝ) : Differentiable ℝ fun t : ℝ => c + a * t := fun t => (lin_odvod a c t).differentiableAt
/-- pomozno -/
theorem ind_ven (N : ℕ) (a c T : ℝ) : Indukcija N (fun t => c + a * (T - t)) (fun _ => N * a) :=
  (ind_iff (φ := fun _ => -a) fun t => by simpa using (((hasDerivAt_id t).const_sub T).const_mul a).const_add c).2 fun _ => by ring
example := ven (T := 4) (lin_dif 3 1) (ind_lin 2 3 1) (ind_ven 2 3 1 4) 1

/-- Tabela: k-krat hitrejše gibanje (Φ(kt), k > 1) da ob isti legi k-krat večjo napetost.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#hitreje
besedilo: »| Magnet potisnemo hitreje | večji odklon |« -/
theorem hitreje {N : ℕ} {Φ U V : ℝ → ℝ} {k : ℝ} (hk : 1 < k) (hd : Differentiable ℝ Φ) (h : Indukcija N Φ U) (h' : Indukcija N (fun t => Φ (k * t)) V)
    (t : ℝ) (hU : U (k * t) ≠ 0) : V t = k * U (k * t) ∧ |U (k * t)| < |V t| := by
  have a := (ind_iff fun t => (hd t).hasDerivAt).1 h (k * t)
  have j : ∀ t, HasDerivAt (fun t => Φ (k * t)) (deriv Φ (k * t) * (k * 1)) t := fun t =>
    (hd (k * t)).hasDerivAt.comp t ((hasDerivAt_id t).const_mul k)
  have e : V t = k * U (k * t) := by rw [(ind_iff j).1 h' t, a]; ring
  refine ⟨e, ?_⟩
  rw [e, abs_mul, abs_of_pos (one_pos.trans hk)]
  exact lt_mul_of_one_lt_left (abs_pos.2 hU) hk

/-- pomozno -/
theorem ind_hit (N : ℕ) (a c k : ℝ) : Indukcija N (fun t => c + a * (k * t)) (fun _ => -(N * (a * k))) :=
  (ind_iff (φ := fun _ => a * k) fun t => by simpa using (((hasDerivAt_id t).const_mul k).const_mul a).const_add c).2 fun _ => rfl
example := hitreje one_lt_two (lin_dif 3 1) (ind_lin 2 3 1) (ind_hit 2 3 1 2) 1 (by norm_num)

/-- Pretok BS cos ωt vrteče se tuljave in njegov odvod.
pomozno -/
theorem vrt_odvod (B S ω t : ℝ) : HasDerivAt (fun t => B * S * cos (ω * t)) (-(B * S * ω * sin (ω * t))) t := by
  have h : HasDerivAt (fun t => B * S * cos (ω * t)) (B * S * (-sin (ω * t) * (ω * 1))) t := ((hasDerivAt_id t).const_mul ω).cos.const_mul _
  exact h.congr_deriv (by ring)

/-- Tabela: ko tuljavo ob mirujočem polju zavrtimo iz lege, v kateri je normala vzdolž polja, v pravokotno lego (kot ωt gre od 0 do π/2),
je vmes napetost različna od nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#zavrtimo
besedilo: »| Tuljavo zavrtimo ob mirujočem magnetu | odklon |« -/
theorem zavrtimo {N : ℕ} (hN : 0 < N) {B S ω : ℝ} (hB : 0 < B) (hS : 0 < S) (hω : 0 < ω) {U : ℝ → ℝ}
    (h : Indukcija N (fun t => B * S * cos (ω * t)) U) : ∃ t, 0 < t ∧ ω * t < π / 2 ∧ U t ≠ 0 := by
  obtain ⟨t, a, b, e⟩ := odklon hN h (t₁ := 0) (t₂ := π / 2 / ω) (by positivity)
  have k : ω * (π / 2 / ω) = π / 2 := by field_simp
  refine ⟨t, a, by rw [← k]; gcongr, ?_⟩
  rw [e, k, mul_zero, cos_zero, cos_pi_div_two, sub_zero, mul_zero, mul_one, zero_sub, neg_div, mul_neg, neg_neg]
  positivity

/-- pomozno -/
theorem ind_vrt (N : ℕ) (B S ω : ℝ) : Indukcija N (fun t => B * S * cos (ω * t)) (fun t => N * B * S * ω * sin (ω * t)) :=
  (ind_iff fun t => vrt_odvod B S ω t).2 fun _ => by ring
example := zavrtimo two_pos one_pos one_pos one_pos (ind_vrt 2 1 1 1)

/-- Tabela: pretok skozi tuljavo je M·I sosednjega toka. Med vklopom (I iz 0 na I₀ med t₁ in t₂) je napetost različna od nič, ko tok spet
miruje, je nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#sosednja
besedilo: »| V sosednji tuljavi tok vklopimo ali izklopimo | kratek odklon |« -/
theorem sosednja {N : ℕ} (hN : 0 < N) {M I₀ t₁ t₂ : ℝ} {I U : ℝ → ℝ} (hM : 0 < M) (hI : I₀ ≠ 0) (ht : t₁ < t₂) (h : Indukcija N (fun t => M * I t) U)
    (h1 : ∀ t, t ≤ t₁ → I t = 0) (h2 : ∀ t, t₂ ≤ t → I t = I₀) :
    (∃ t, t₁ < t ∧ t < t₂ ∧ U t ≠ 0) ∧ (∀ t, t < t₁ → U t = 0) ∧ ∀ t, t₂ < t → U t = 0 := by
  have hd : ∀ t, HasDerivAt (fun t => M * I t) (deriv (fun t => M * I t) t) t := fun t => by
    obtain ⟨u, k, -⟩ := h; exact (k ⟨0, hN⟩ t).differentiableAt.hasDerivAt
  refine ⟨?_, fun t k => ?_, fun t k => ?_⟩
  · obtain ⟨t, a, b, e⟩ := odklon hN h ht
    refine ⟨t, a, b, ?_⟩
    rw [e, h1 _ le_rfl, h2 _ le_rfl, mul_zero, sub_zero, neg_ne_zero]
    have := (sub_pos.2 ht).ne'
    have := hM.ne'
    positivity
  · have e : (fun t => M * I t) =ᶠ[nhds t] fun _ => 0 := by
      filter_upwards [Iio_mem_nhds k] with s hs; rw [h1 s (le_of_lt hs), mul_zero]
    rw [(ind_iff hd).1 h t, e.deriv_eq, deriv_const]; ring
  · have e : (fun t => M * I t) =ᶠ[nhds t] fun _ => M * I₀ := by
      filter_upwards [Ioi_mem_nhds k] with s hs; rw [h2 s (le_of_lt hs)]
    rw [(ind_iff hd).1 h t, e.deriv_eq, deriv_const]; ring

/-- Gladek vklop toka: 0 do t = 0, 1 od t = 1.
pomozno -/
theorem vklop_je : Indukcija 1 (fun t => 1 * smoothTransition t) (fun t => -((1 : ℕ) * (1 * deriv smoothTransition t))) :=
  (ind_iff fun t => (((smoothTransition.contDiff (n := 1)).differentiable one_ne_zero t).hasDerivAt.const_mul 1)).2 fun _ => rfl
example := sosednja one_pos one_pos one_ne_zero one_pos vklop_je (fun _ => smoothTransition.zero_of_nonpos) (fun _ => smoothTransition.one_of_one_le)

/-- Premisli: napetost je različna od nič natanko tedaj, ko ima pretok neničelni odvod; ob stalnem pretoku je nič ne glede na njegovo
velikost; k-krat večja hitrost spremembe da k-krat večjo napetost, nasprotna sprememba nasprotno.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#skupno
besedilo: »V vseh se s časom **spreminja** magnetni pretok skozi tuljavo: zaradi spremembe polja, lege ali kota. Mirujoč magnet da stalen pretok, zato napetosti ni, ne glede na to, kako močan je. Hitrejša sprememba da večjo napetost, obratna sprememba nasprotno.« -/
theorem skupno {N : ℕ} (hN : 0 < N) {Φ φ U : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (h : Indukcija N Φ U) (t : ℝ) : (U t ≠ 0 ↔ φ t ≠ 0) ∧
    (∀ Φ₀ V, Indukcija N (fun _ => Φ₀) V → V t = 0) ∧ ∀ k V, Indukcija N (fun t => k * Φ t) V → V t = k * U t := by
  have hN' : (N : ℝ) ≠ 0 := by positivity
  have a := (ind_iff hΦ).1 h t
  refine ⟨by rw [a, neg_ne_zero, mul_ne_zero_iff, and_iff_right hN'], fun Φ₀ V h' => miruje h' t, fun k V h' => ?_⟩
  rw [(ind_iff fun t => (hΦ t).const_mul k).1 h' t, a]; ring

example := (skupno two_pos (lin_odvod 3 1) (ind_lin 2 3 1) 0).2.1 5 _ ((ind_iff (fun t => hasDerivAt_const t 5)).2 fun _ => rfl)
example := (skupno two_pos (lin_odvod 3 1) (ind_lin 2 3 1) 0).2.2 4 _ ((ind_iff fun t => (lin_odvod 3 1 t).const_mul 4).2 fun _ => rfl)

/-- Točka 8: vsota napetosti N ovojev z istim pretokom je −N dΦ/dt.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#indukcijski-zakon
besedilo: »$$U_i = -N\,\frac{\mathrm{d}\Phi_m}{\mathrm{d}t}$$« -/
theorem indukcijski_zakon {N : ℕ} {Φ U : ℝ → ℝ} (hd : Differentiable ℝ Φ) (h : Indukcija N Φ U) (t : ℝ) : U t = -N * deriv Φ t := by
  rw [(ind_iff fun t => (hd t).hasDerivAt).1 h t]; ring

example := indukcijski_zakon (lin_dif 3 1) (ind_lin 2 3 1) 0

/-- Točka 8: tok I = U/R v sklenjeni tuljavi ustvari skozi ovoj lastni pretok LI/N; njegov predznak je nasproten spremembi zunanjega pretoka.
Tuljava brez vira: RI = −L dI/dt da eksponentno pojemanje; če bi inducirana napetost spremembo krepila (RI = +L dI/dt), bi vsak
neničelni tok brez vira presegel vsako mejo.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#lenz
besedilo: »inducirani tok teče tako, da njegovo magnetno polje nasprotuje spremembi pretoka, ki ga je povzročila. To je posledica ohranitve energije: če bi inducirani tok spremembo krepil, bi se sam od sebe večal brez vloženega dela.« -/
theorem lenz {N : ℕ} (hN : 0 < N) {R L : ℝ} (hR : 0 < R) (hL : 0 < L) :
    (∀ Φ φ U : ℝ → ℝ, (∀ t, HasDerivAt Φ (φ t) t) → Indukcija N Φ U → ∀ t, φ t ≠ 0 → L * (U t / R) / N * φ t < 0) ∧
    (∀ I i : ℝ → ℝ, (∀ t, 0 ≤ t → HasDerivWithinAt I (i t) (Set.Ici 0) t) → (∀ t, 0 ≤ t → R * I t = -(L * i t)) →
      ∀ t, 0 ≤ t → I t = I 0 * exp (-(R / L) * t)) ∧
    (∀ I i : ℝ → ℝ, (∀ t, 0 ≤ t → HasDerivWithinAt I (i t) (Set.Ici 0) t) → (∀ t, 0 ≤ t → R * I t = L * i t) → I 0 ≠ 0 →
      ∀ M : ℝ, ∃ t, 0 ≤ t ∧ M < |I t|) := by
  have hN' : (0 : ℝ) < N := by positivity
  refine ⟨fun Φ φ U hΦ h t h0 => ?_, fun I i hi e t ht => ?_, fun I i hi e h0 M => ?_⟩
  · rw [(ind_iff hΦ).1 h t]
    have : L * (-(N * φ t) / R) / N * φ t = -(L / R * φ t ^ 2) := by field_simp
    rw [this, neg_lt_zero]; positivity
  · exact eksp (k := -(R / L)) (fun t ht => (hi t ht).congr_deriv (by have := e t ht; field_simp; linarith)) ht
  · have a := fun t ht => eksp (k := R / L) (f := I) (fun t ht => (hi t ht).congr_deriv (by have := e t ht; field_simp; linarith)) (t := t) ht
    have p : 0 < |I 0| := abs_pos.2 h0
    refine ⟨L / R * (|M| / |I 0|), by positivity, ?_⟩
    rw [a _ (by positivity), abs_mul, abs_of_pos (exp_pos _)]
    have b := Real.add_one_le_exp (R / L * (L / R * (|M| / |I 0|)))
    have c : R / L * (L / R * (|M| / |I 0|)) = |M| / |I 0| := by field_simp
    rw [c] at b ⊢
    have d : |M| + |I 0| ≤ |I 0| * exp (|M| / |I 0|) := by
      calc |M| + |I 0| = |I 0| * (|M| / |I 0| + 1) := by field_simp
        _ ≤ _ := by gcongr
    linarith [le_abs_self M]

example := (lenz two_pos one_pos one_pos).1 _ _ _ (lin_odvod 3 1) (ind_lin 2 3 1) 0 (by norm_num)
example := (lenz two_pos one_pos two_pos).2.1 _ _ (fun t _ => (eksp_je 1 (-(1 / 2)) t).hasDerivWithinAt) (fun _ _ => by ring)
example := (lenz two_pos one_pos two_pos).2.2 _ _ (fun t _ => (eksp_je 1 (1 / 2) t).hasDerivWithinAt) (fun _ _ => by ring) (by norm_num) 5

/-- Točka 9: palica l v smeri y, hitrost v v smeri x, polje B v smeri z: magnetna sila na elektron je vzdolž palice, velikosti e₀vB; ko jo
uravnoteži električna sila (vsota sil nič), je napetost ∫E dy velikosti Blv.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#palica
besedilo: »$$U_i = Blv.$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem palica {e₀ v B l E : ℝ} (he : e₀ ≠ 0) (h : (-e₀) • ![0, E, 0] + silaN (-e₀) ![v, 0, 0] ![0, 0, B] = 0) :
    silaN (-e₀) ![v, 0, 0] ![0, 0, B] = ![0, e₀ * v * B, 0] ∧ (∫ _ in (0 : ℝ)..l, E) = B * l * v := by
  have k := congrFun h 1
  simp [silaN, cross_apply] at k
  have e : E = v * B := mul_left_cancel₀ he (by linarith)
  refine ⟨?_, by rw [e]; simp; ring⟩
  ext i; fin_cases i <;> simp [silaN, cross_apply]; ring

example := palica (e₀ := 2) (v := 3) (B := 4) (l := 5) (E := 12) two_ne_zero
  (by ext i; fin_cases i <;> simp [silaN, cross_apply]; norm_num)

/-- Točka 9: oba računa; ravnovesje sil e₀E = e₀vB da U = El = Blv, zanka s površino l·x(t), dx/dt = v, pa dS/dt = lv in dΦ/dt = Blv.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#palica-izpeljava
besedilo: »*Izpeljava:* na elektron v palici deluje sila $e_0vB$ vzdolž palice. Elektroni se premikajo, dokler električno polje nabojev na koncih ne uravnoteži magnetne sile, $e_0E = e_0vB$, zato je $U = El = Blv$. Enako da indukcijski zakon: površina zanke, ki jo zapira palica, raste s hitrostjo $\mathrm{d}S/\mathrm{d}t = lv$, zato $\mathrm{d}\Phi_m/\mathrm{d}t = Blv$.« -/
theorem palica_izpeljava {e₀ v B l E U : ℝ} {x : ℝ → ℝ} (he : e₀ ≠ 0) (h : e₀ * E = e₀ * v * B) (hU : U = E * l) (hx : ∀ t, HasDerivAt x v t) :
    U = B * l * v ∧ (∀ t, HasDerivAt (fun t => l * x t) (l * v) t) ∧ (∀ t, HasDerivAt (fun t => B * (l * x t)) (B * l * v) t) ∧
      ∀ V, Indukcija 1 (fun t => B * (l * x t)) V → ∀ t, |V t| = |U| := by
  have e : E = v * B := mul_left_cancel₀ he (by linarith)
  have u : U = B * l * v := by rw [hU, e]; ring
  have d : ∀ t, HasDerivAt (fun t => B * (l * x t)) (B * l * v) t := fun t => (((hx t).const_mul l).const_mul B).congr_deriv (by ring)
  refine ⟨u, fun t => (hx t).const_mul l, d, fun V hV t => ?_⟩
  rw [(ind_iff d).1 hV t, u, Nat.cast_one, one_mul, abs_neg]

example := (palica_izpeljava (e₀ := 1) (v := 2) (B := 3) (l := 4) (E := 6) one_ne_zero (by norm_num) rfl fun t => lin_odvod 2 0 t).2.2.2 _
  ((ind_iff fun t => (((lin_odvod 2 0 t).const_mul 4).const_mul 3)).2 fun _ => rfl)

/-- Točka 10: pretok BS cos ωt, njegov odvod in inducirana napetost NBSω sin ωt.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#generator
besedilo: »Tuljava z $N$ ovoji in površino $S$, ki se vrti s kotno hitrostjo $\omega$ v homogenem polju, ima pretok $BS\cos\omega t$; njegov časovni odvod je $-BS\omega\sin\omega t$, zato se v njej inducira izmenična napetost $U_i = NBS\omega\sin\omega t$« -/
theorem generator {N : ℕ} {B S ω : ℝ} {U : ℝ → ℝ} (h : Indukcija N (fun t => B * S * cos (ω * t)) U) (t : ℝ) :
    HasDerivAt (fun t => B * S * cos (ω * t)) (-(B * S * ω * sin (ω * t))) t ∧ U t = N * B * S * ω * sin (ω * t) :=
  ⟨vrt_odvod B S ω t, by rw [(ind_iff fun t => vrt_odvod B S ω t).1 h t]; ring⟩

example := generator (ind_vrt 2 1 1 1) 3

/-- Točka 10: tuljavi z istim pretokom; razmerje napetosti je razmerje števil ovojev (kadar se pretok spreminja).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#transformator
besedilo: »V **idealnem transformatorju** (ves pretok ostane v železnem jedru, izgub ni) dve tuljavi objemata isti pretok, zato se v vsakem ovoju inducira enaka napetost $-\mathrm{d}\Phi_m/\mathrm{d}t$ in je razmerje napetosti enako razmerju števil ovojev: $U_2/U_1 = N_2/N_1$« -/
theorem transformator {N₁ N₂ : ℕ} (h1 : 0 < N₁) {Φ φ U₁ U₂ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija N₁ Φ U₁) (b : Indukcija N₂ Φ U₂)
    {t : ℝ} (h0 : φ t ≠ 0) : U₂ t / U₁ t = N₂ / N₁ := by
  have : (N₁ : ℝ) ≠ 0 := by positivity
  rw [(ind_iff hΦ).1 a t, (ind_iff hΦ).1 b t]; field_simp

example := transformator (N₂ := 5) two_pos (lin_odvod 3 1) (ind_lin 2 3 1) (ind_lin 5 3 1) (t := 0) (by norm_num)

/-- Točka 11: skupni pretok NBS dolge tuljave je LI z L = μ₀N²S/l; pri spremenljivem toku je U = −L dI/dt; delo vira z močjo P = LI dI/dt od
I = 0 naprej je ½LI².
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#samoindukcija
besedilo: »Ko se tok spreminja, se inducira napetost $U_i = -L\,\mathrm{d}I/\mathrm{d}t$. Za dolgo tuljavo je $L = \mu_0N^2S/l$, shranjena energija pa $W = \tfrac{1}{2}LI^2$. *Izpeljava:* z $B = \mu_0NI/l$ je $N\Phi_m = NBS = \mu_0N^2SI/l$. Ko tok narašča, vir opravlja delo proti inducirani napetosti z močjo $P = LI\,\mathrm{d}I/\mathrm{d}t$; integracija od $0$ do $I$ da $W = \tfrac{1}{2}LI^2$.« -/
theorem samoindukcija {μ S l L : ℝ} {N : ℕ} (hl : 0 < l) {I i B U W : ℝ → ℝ} (hB : ∀ t, Tuljava μ N (I t) l (B t)) (hL : L = μ * N ^ 2 * S / l)
    (hi : ∀ t, HasDerivAt I (i t) t) (hU : Indukcija N (fun t => B t * S) U) (h0 : I 0 = 0) (hW0 : W 0 = 0)
    (hW : ∀ t, HasDerivAt W (-U t * I t) t) (t : ℝ) :
    N * (B t * S) = L * I t ∧ U t = -(L * i t) ∧ -U t * I t = L * I t * i t ∧ W t = 1 / 2 * L * I t ^ 2 := by
  have b : ∀ t, B t = μ * N * I t / l := fun t => tuljava_B hl (hB t)
  have d : ∀ t, HasDerivAt (fun t => B t * S) (μ * N * i t / l * S) t := fun t => by
    have : (fun t => B t * S) = fun t => μ * N * I t / l * S := by funext t; rw [b]
    rw [this]; exact (((hi t).const_mul (μ * N)).div_const l).mul_const S
  have u : ∀ t, U t = -(L * i t) := fun t => by rw [(ind_iff d).1 hU t, hL]; ring
  refine ⟨by rw [b, hL]; ring, u t, by rw [u]; ring, ?_⟩
  have z := is_const_of_deriv_eq_zero (f := fun t => W t - 1 / 2 * L * I t ^ 2)
    (fun t => ((hW t).sub (((hi t).pow 2).const_mul (1 / 2 * L))).differentiableAt)
    (fun t => (((hW t).sub (((hi t).pow 2).const_mul (1 / 2 * L))).congr_deriv (by rw [u]; norm_num; ring)).deriv) t 0
  simp only [h0, hW0] at z; linarith

/-- Tuljava s tokom I = t.
pomozno -/
theorem samo_je : ∀ t : ℝ, HasDerivAt (fun t : ℝ => (1 : ℝ) * (1 : ℕ) * t / 1 * 1) 1 t := fun t => by simpa using hasDerivAt_id' t
example := samoindukcija (μ := 1) (N := 1) (S := 1) (l := 1) (L := 1) one_pos (I := fun t => t) (W := fun t => t ^ 2 / 2)
  (fun t => tuljava_je one_pos 1 (1 : ℕ) t) (by norm_num) (fun t => hasDerivAt_id t) ((ind_iff samo_je).2 fun _ => rfl) rfl (by norm_num)
  (fun t => (((hasDerivAt_id t).pow 2).div_const 2).congr_deriv (by norm_num)) 3

/-! ## Primer 1: polje vodnika in sila na drugega -/

/-- Primer 1: obrazca iz zakonov; b je polje prvega vodnika, sila na drugega (vzdolž osi z, na razdalji r) je po velikosti I₂lB.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p1-obrazca
besedilo: »$B = \dfrac{\mu_0I_1}{2\pi r}$, $F = I_2lB$« -/
theorem p1_obrazca {μ I₁ I₂ l r : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I₁ b) (hr : 0 < r) (hl : 0 < l) (hI : 0 < I₂) (hb : 0 < b r) :
    b r = μ * I₁ / (2 * π * r) ∧ norma (silaV I₂ ![0, 0, l] ![0, b r, 0]) = I₂ * l * b r := by
  refine ⟨vodnik_b h hr, koren (by positivity) ?_⟩
  rw [dot3]; simp [silaV, cross_apply]; ring

/-- pomozno -/
theorem p1_B {b : ℝ → ℝ} (h : Vodnik mu0 10 b) : b 0.020 = 1.0 * 10 ^ (-4 : ℤ) := by
  rw [vodnik_b h (by norm_num), mu0]; have := pi_pos.ne'; field_simp; norm_num
example := p1_obrazca (I₂ := 5) (l := 1) (vodnik_je mu0 10) (r := 0.020) (by norm_num) one_pos (by norm_num) (by rw [p1_B (vodnik_je _ _)]; norm_num)

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p1-polje
besedilo: »Vodnik je dolg in raven, zato velja $B = \mu_0I_1/(2\pi r)$ iz Amperovega zakona: $B = 4\pi \cdot 10^{-7} \cdot 10/(2\pi \cdot 0{,}020)\,\mathrm{T} = 2 \cdot 10^{-7} \cdot 10/0{,}020\,\mathrm{T} = 1{,}0 \cdot 10^{-4}\,\mathrm{T}$.« -/
theorem p1_polje {b : ℝ → ℝ} (h : Vodnik mu0 10 b) : b 0.020 = 4 * π * 10 ^ (-7 : ℤ) * 10 / (2 * π * 0.020) ∧
    4 * π * 10 ^ (-7 : ℤ) * 10 / (2 * π * 0.020) = 2 * 10 ^ (-7 : ℤ) * 10 / 0.020 ∧ (2 * 10 ^ (-7 : ℤ) * 10 / 0.020 : ℝ) = 1.0 * 10 ^ (-4 : ℤ) := by
  have := pi_pos.ne'
  exact ⟨vodnik_b h (by norm_num), by field_simp; norm_num, by norm_num⟩

example := p1_polje (vodnik_je mu0 10)

/-- Primer 1, korak 2: 100 µT je dvakrat toliko kot zemeljskih 50 µT.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p1-zemlja
besedilo: »To je $100\,\mu\mathrm{T}$, dvakrat več od zemeljskega polja« -/
theorem p1_zemlja {b : ℝ → ℝ} (h : Vodnik mu0 10 b) : b 0.020 = 100 * 10 ^ (-6 : ℤ) ∧ b 0.020 = 2 * (50 * 10 ^ (-6 : ℤ)) := by
  rw [p1_B h]; norm_num

example := p1_zemlja (vodnik_je mu0 10)

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p1-sila
besedilo: »Polje je pravokotno na drugi vodnik, zato $F = I_2lB = 5{,}0 \cdot 1{,}0 \cdot 1{,}0 \cdot 10^{-4}\,\mathrm{N} = 5{,}0 \cdot 10^{-4}\,\mathrm{N}$.« -/
theorem p1_sila {b : ℝ → ℝ} (h : Vodnik mu0 10 b) : norma (silaV 5.0 ![0, 0, 1.0] ![0, b 0.020, 0]) = 5.0 * 1.0 * (1.0 * 10 ^ (-4 : ℤ)) ∧
    (5.0 * 1.0 * (1.0 * 10 ^ (-4 : ℤ)) : ℝ) = 5.0 * 10 ^ (-4 : ℤ) := by
  refine ⟨?_, by norm_num⟩
  rw [(p1_obrazca h (by norm_num) (by norm_num) (by norm_num) (by rw [p1_B h]; norm_num)).2, p1_B h]

example := p1_sila (vodnik_je mu0 10)

/-- Primer 1, odgovor: sila na 1 m drugega vodnika (na mestu x = r) ima komponento −0,50 mN, torej kaže k prvemu.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p1-odgovor
besedilo: »Odgovor: polje na razdalji $2{,}0\,\mathrm{cm}$ je $1{,}0 \cdot 10^{-4}\,\mathrm{T}$; vodnika se privlačita, ker tokova tečeta v isto smer, sila na meter drugega vodnika je $0{,}50\,\mathrm{mN}$.« -/
theorem p1_odgovor {b : ℝ → ℝ} (h : Vodnik mu0 10 b) : b 0.020 = 1.0 * 10 ^ (-4 : ℤ) ∧
    silaV 5.0 ![0, 0, 1.0] ![(krozno b 0.020 0).1, (krozno b 0.020 0).2, 0] = ![-(0.50 * 10 ^ (-3 : ℤ)), 0, 0] := by
  have k := vzporedna_vodnika h (by unfold mu0; positivity) (r := 0.020) (by norm_num) 5.0 (l := 1.0) (by norm_num)
  refine ⟨p1_B h, ?_⟩
  rw [k.2.1]
  have e : mu0 * 10 * 5.0 / (2 * π * 0.020) * 1.0 = 0.50 * 10 ^ (-3 : ℤ) := by rw [mu0]; have := pi_pos.ne'; field_simp; norm_num
  rw [e]

example := p1_odgovor (vodnik_je mu0 10)

/-! ## Primer 2: masni spektrometer -/

/-- Ion z nabojem e₀ in maso m: pospešen z napetostjo U iz mirovanja (e₀U = ½mv²), nato kroži s polmerom r v polju B. -/
structure Ion (m U B v r : ℝ) : Prop where
  hitrost : 0 < v
  polmer : 0 < r
  energija : e0 * U = 1 / 2 * m * v ^ 2
  krog : |e0| * v * B = m * v ^ 2 / r

/-- pomozno -/
theorem e0_poz : 0 < e0 := by unfold e0; norm_num
/-- pomozno -/
theorem ion_vse {m U B v r : ℝ} (hm : 0 < m) (hB : 0 < B) (h : Ion m U B v r) :
    v = √(2 * e0 * U / m) ∧ r = m * v / (e0 * B) ∧ r ^ 2 = 2 * m * U / e0 / B ^ 2 ∧ r = 1 / B * √(2 * m * U / e0) := by
  have e := e0_poz
  have a := (polmer e.ne' hm h.hitrost hB h.polmer h.krog rfl).1
  rw [abs_of_pos e] at a
  have k : r ^ 2 = 2 * m * U / e0 / B ^ 2 := by
    rw [a]; field_simp; linear_combination -2 * h.energija
  refine ⟨(koren h.hitrost.le ?_).symm, a, k, ?_⟩
  · rw [div_eq_iff hm.ne']; linear_combination 2 * h.energija
  · rw [koren (y := B * r) (mul_nonneg hB.le h.polmer.le) (by rw [mul_pow, k]; field_simp)]; field_simp

/-- Ion z vsakimi pozitivnimi podatki obstaja.
pomozno -/
theorem ion_je {m U B : ℝ} (hm : 0 < m) (hU : 0 < U) (hB : 0 < B) : Ion m U B √(2 * e0 * U / m) (m * √(2 * e0 * U / m) / (e0 * B)) := by
  have e := e0_poz
  have v : 0 < √(2 * e0 * U / m) := Real.sqrt_pos.2 (by positivity)
  exact ⟨v, by positivity, by rw [Real.sq_sqrt (by positivity)]; field_simp, by rw [abs_of_pos e]; field_simp⟩

/-- Primer 2: obrazci iz energije in centripetalne sile; Δx je razlika premerov (iona zadeneta po pol kroga pri x = 2r).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-obrazci
besedilo: »$e_0U = \tfrac{1}{2}mv^2$, $r = \dfrac{mv}{e_0B} = \dfrac{1}{B}\sqrt{\dfrac{2mU}{e_0}}$, $\Delta x = 2(r_{13} - r_{12})$« -/
theorem p2_obrazci {m m' U B v r v' r' : ℝ} (hm : 0 < m) (hm' : 0 < m') (hB : 0 < B) (h : Ion m U B v r) (h' : Ion m' U B v' r') :
    e0 * U = 1 / 2 * m * v ^ 2 ∧ r = m * v / (e0 * B) ∧ m * v / (e0 * B) = 1 / B * √(2 * m * U / e0) ∧ 2 * r' - 2 * r = 2 * (r' - r) ∧
      2 * (r' - r) = 2 * (1 / B * √(2 * m' * U / e0) - 1 / B * √(2 * m * U / e0)) := by
  obtain ⟨-, a, -, b⟩ := ion_vse hm hB h
  exact ⟨h.energija, a, by rw [← a, b], by ring, by rw [← b, ← (ion_vse hm' hB h').2.2.2]⟩

example := p2_obrazci one_pos two_pos three_pos (ion_je one_pos one_pos three_pos) (ion_je two_pos one_pos three_pos)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-masa
besedilo: »$m_{12} = 12 \cdot 1{,}66 \cdot 10^{-27}\,\mathrm{kg} = 1{,}992 \cdot 10^{-26}\,\mathrm{kg}$.« -/
theorem p2_masa : 12 * u0 = 12 * 1.66 * 10 ^ (-27 : ℤ) ∧ (12 * 1.66 * 10 ^ (-27 : ℤ) : ℝ) = 1.992 * 10 ^ (-26 : ℤ) := by
  unfold u0; norm_num

/-- pomozno -/
theorem p2_v {v r : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) : v = √(2 * 1.602 * 10 ^ (-19 : ℤ) * 2000 / (1.992 * 10 ^ (-26 : ℤ))) ∧
    1.7935 * 10 ^ 5 < v ∧ v < 1.7937 * 10 ^ 5 := by
  have a := (ion_vse (by unfold u0; norm_num) (by norm_num) h).1
  have e : 2 * e0 * 2000 / (12 * u0) = 2 * 1.602 * 10 ^ (-19 : ℤ) * 2000 / (1.992 * 10 ^ (-26 : ℤ)) := by unfold e0 u0; norm_num
  rw [e] at a
  have s : v ^ 2 = 2 * 1.602 * 10 ^ (-19 : ℤ) * 2000 / (1.992 * 10 ^ (-26 : ℤ)) := by rw [a]; exact Real.sq_sqrt (by norm_num)
  exact ⟨a, kv_meje h.hitrost.le (by norm_num) (by rw [s]; norm_num) (by rw [s]; norm_num)⟩
/-- pomozno -/
theorem p2_r12 {v r : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) : 0.111509 < r ∧ r < 0.111511 := by
  have a := (ion_vse (by unfold u0; norm_num) (by norm_num) h).2.2.1
  exact kv_meje h.polmer.le (by norm_num) (by rw [a]; unfold u0 e0; norm_num) (by rw [a]; unfold u0 e0; norm_num)
/-- pomozno -/
theorem p2_r13 {v r : ℝ} (h : Ion (13 * u0) 2000 0.20 v r) : 0.116062 < r ∧ r < 0.116064 := by
  have a := (ion_vse (by unfold u0; norm_num) (by norm_num) h).2.2.1
  exact kv_meje h.polmer.le (by norm_num) (by rw [a]; unfold u0 e0; norm_num) (by rw [a]; unfold u0 e0; norm_num)
/-- pomozno -/
theorem ion12 : Ion (12 * u0) 2000 0.20 √(2 * e0 * 2000 / (12 * u0)) (12 * u0 * √(2 * e0 * 2000 / (12 * u0)) / (e0 * 0.20)) :=
  ion_je (by unfold u0; norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem ion13 : Ion (13 * u0) 2000 0.20 √(2 * e0 * 2000 / (13 * u0)) (13 * u0 * √(2 * e0 * 2000 / (13 * u0)) / (e0 * 0.20)) :=
  ion_je (by unfold u0; norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-hitrost
besedilo: »Delo električnega polja $e_0U$ se pretvori v kinetično energijo, zato $v_{12} = \sqrt{2e_0U/m_{12}} = \sqrt{2 \cdot 1{,}602 \cdot 10^{-19} \cdot 2000/1{,}992 \cdot 10^{-26}}\,\mathrm{m/s} \approx 1{,}794 \cdot 10^5\,\mathrm{m/s}$.« -/
theorem p2_hitrost {v r : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) : v = √(2 * e0 * 2000 / (12 * u0)) ∧
    v = √(2 * 1.602 * 10 ^ (-19 : ℤ) * 2000 / (1.992 * 10 ^ (-26 : ℤ))) ∧ |v - 1.794 * 10 ^ 5| < 0.0005 * 10 ^ 5 := by
  obtain ⟨a, b, c⟩ := p2_v h
  exact ⟨(ion_vse (by unfold u0; norm_num) (by norm_num) h).1, a, by rw [abs_lt]; constructor <;> linarith⟩

example := p2_hitrost ion12

/-- Primer 2, korak 3: tudi račun z zaokroženo hitrostjo da 0,1115; natančna vrednost je 0,11151.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-polmer
besedilo: »Lorentzova sila opravlja vlogo centripetalne sile: $r_{12} = m_{12}v_{12}/(e_0B) = 1{,}992 \cdot 10^{-26} \cdot 1{,}794 \cdot 10^5/(1{,}602 \cdot 10^{-19} \cdot 0{,}20)\,\mathrm{m} \approx 0{,}1115\,\mathrm{m}$ (natančneje $0{,}11151\,\mathrm{m}$).« -/
theorem p2_polmer {v r : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) : |e0| * v * 0.20 = 12 * u0 * v ^ 2 / r ∧ r = 12 * u0 * v / (e0 * 0.20) ∧
    |(1.992 * 10 ^ (-26 : ℤ) * (1.794 * 10 ^ 5) / (1.602 * 10 ^ (-19 : ℤ) * 0.20) : ℝ) - 0.1115| < 0.00005 ∧ |r - 0.1115| < 0.00005 ∧
      |r - 0.11151| < 0.000005 := by
  obtain ⟨a, b⟩ := p2_r12 h
  refine ⟨h.krog, (ion_vse (by unfold u0; norm_num) (by norm_num) h).2.1, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := p2_polmer ion12

/-- Primer 2, korak 4: pri istih U in B je razmerje polmerov koren razmerja mas.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-koren
besedilo: »Ker je $r \propto \sqrt{m}$: $r_{13} = r_{12}\sqrt{13/12} \approx 0{,}11606\,\mathrm{m}$.« -/
theorem p2_koren {v r v' r' : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) (h' : Ion (13 * u0) 2000 0.20 v' r') :
    (∀ m m' U B w s w' s', 0 < m → 0 < m' → 0 < B → Ion m U B w s → Ion m' U B w' s' → s' = s * √(m' / m)) ∧
      r' = r * √(13 / 12) ∧ |r' - 0.11606| < 0.000005 := by
  have k : ∀ m m' U B w s w' s', 0 < m → 0 < m' → 0 < B → Ion m U B w s → Ion m' U B w' s' → s' = s * √(m' / m) := by
    intro m m' U B w s w' s' hm hm' hB i i'
    have e := e0_poz
    have q : √(m' / m) = s' / s := koren (div_nonneg i'.polmer.le i.polmer.le) (by
      have hU : 0 < U := by have := i.energija; have := i.hitrost; exact pos_of_mul_pos_right (by rw [i.energija]; positivity) e.le
      rw [div_pow, (ion_vse hm hB i).2.2.1, (ion_vse hm' hB i').2.2.1]; field_simp)
    rw [q]; have := i.polmer.ne'; field_simp
  have u : 0 < u0 := by unfold u0; norm_num
  refine ⟨k, ?_, ?_⟩
  · have := k _ _ _ _ _ _ _ _ (by positivity) (by positivity) (by norm_num) h h'
    rwa [mul_div_mul_right _ _ u.ne'] at this
  · have := p2_r13 h'; rw [abs_lt]; constructor <;> linarith

example := (p2_koren ion12 ion13).1 1 2 1 1 _ _ _ _ one_pos two_pos one_pos (ion_je one_pos one_pos one_pos) (ion_je two_pos one_pos one_pos)

/-- Primer 2, korak 5: ion, ki vstopi v točki (0, 0) s hitrostjo v v smeri x (središče v (0, −r)), je po polovici obhoda na razdalji 2r;
razlika premerov je 9,1 mm.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-razdalja
besedilo: »Ioni zadenejo detektor po polovici kroga, torej na razdalji premera od vstopa: $\Delta x = 2(0{,}11606 - 0{,}11151)\,\mathrm{m} \approx 9{,}1\,\mathrm{mm}$.« -/
theorem p2_razdalja {v r v' r' : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) (h' : Ion (13 * u0) 2000 0.20 v' r') :
    (∀ ρ : ℝ, 0 < ρ → √((ρ * sin π - ρ * sin 0) ^ 2 + (ρ * cos π - ρ * cos 0) ^ 2) = 2 * ρ) ∧
    |(2 * (0.11606 - 0.11151) : ℝ) - 9.1 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ |2 * r' - 2 * r - 9.1 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  have a := p2_r12 h
  have b := p2_r13 h'
  refine ⟨fun ρ hρ => koren (by positivity) (by simp; ring), by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith

example := (p2_razdalja ion12 ion13).1 1 one_pos

/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p2-odgovor
besedilo: »Odgovor: ion $\mathrm{^{12}C^+}$ ima hitrost okoli $1{,}8 \cdot 10^5\,\mathrm{m/s}$ in kroži s polmerom $11{,}2\,\mathrm{cm}$, ion $\mathrm{^{13}C^+}$ s polmerom $11{,}6\,\mathrm{cm}$; izotopa zadeneta detektor približno $9\,\mathrm{mm}$ narazen.« -/
theorem p2_odgovor {v r v' r' : ℝ} (h : Ion (12 * u0) 2000 0.20 v r) (h' : Ion (13 * u0) 2000 0.20 v' r') : |v - 1.8 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧
    |r - 0.112| < 0.0005 ∧ |r' - 0.116| < 0.0005 ∧ |2 * (r' - r) - 9 * 10 ^ (-3 : ℤ)| < 0.5 * 10 ^ (-3 : ℤ) := by
  have a := p2_r12 h
  have b := p2_r13 h'
  have c := (p2_v h).2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith

example := p2_odgovor ion12 ion13

/-! ## Primer 3: palica na tirnicah -/

/-- Palica na tirnicah: polje B vzdolž z, hitrost v v smeri x, palica vzdolž y; napetost je delo sile v × B na enoto naboja vzdolž
palice v smeri −y (pozitivna, torej tja teče tok), I = U/R, magnetna sila je I(l × B).
pomozno -/
theorem palica_sila (B l v R : ℝ) : (![v, 0, 0] ⨯₃ ![0, 0, B]) ⬝ᵥ ![0, -l, 0] = B * l * v ∧
    silaV (B * l * v / R) ![0, -l, 0] ![0, 0, B] = ![-(B ^ 2 * l ^ 2 * v / R), 0, 0] := by
  constructor
  · rw [dot3]; simp [cross_apply]; ring
  · ext i; fin_cases i <;> simp [silaV, cross_apply]; ring

/-- Vlečenje s stalno hitrostjo v: napetost U, tok I, vlečna sila F uravnoteži magnetno silo, moč P. -/
structure Vlek (B l R v U I F P : ℝ) : Prop where
  napetost : U = (![v, 0, 0] ⨯₃ ![0, 0, B]) ⬝ᵥ ![0, -l, 0]
  ohm : U = R * I
  sile : ![F, 0, 0] + silaV I ![0, -l, 0] ![0, 0, B] = 0
  moc : P = ![F, 0, 0] ⬝ᵥ ![v, 0, 0]

/-- pomozno -/
theorem vlek_iff {B l R v U I F P : ℝ} (hR : 0 < R) : Vlek B l R v U I F P ↔ U = B * l * v ∧ I = U / R ∧ F = I * l * B ∧ P = F * v := by
  have s : silaV I ![0, -l, 0] ![0, 0, B] = ![-(I * l * B), 0, 0] := by
    ext i; fin_cases i <;> simp [silaV, cross_apply]; ring
  have z : ![F, 0, 0] + silaV I ![0, -l, 0] ![0, 0, B] = 0 ↔ F = I * l * B := by
    rw [s]
    constructor
    · intro h; have := congrFun h 0; simp at this; linarith
    · intro h; rw [h]; ext i; fin_cases i <;> simp
  have m : ![F, 0, 0] ⬝ᵥ ![v, 0, 0] = F * v := by rw [dot3]; simp
  constructor
  · rintro ⟨a, b, c, d⟩
    exact ⟨by rw [a, (palica_sila B l v R).1], by rw [b]; field_simp, z.1 c, by rw [d, m]⟩
  · rintro ⟨a, b, c, d⟩
    exact ⟨by rw [a, (palica_sila B l v R).1], by rw [b]; field_simp, z.2 c, by rw [d, m]⟩

/-- Spuščena palica: lega x, hitrost v, sprejeta toplota Q na uporu; Newtonov zakon z magnetno silo toka Blv/R, Q' = I²R. -/
structure Spust (B l R m v₀ : ℝ) (x v Q : ℝ → ℝ) : Prop where
  lega : ∀ t, 0 ≤ t → HasDerivWithinAt x (v t) (Set.Ici 0) t
  newton : ∀ t, 0 ≤ t → ∃ a, HasDerivWithinAt v a (Set.Ici 0) t ∧ m * a = silaV (B * l * v t / R) ![0, -l, 0] ![0, 0, B] 0
  toplota : ∀ t, 0 ≤ t → HasDerivWithinAt Q ((B * l * v t / R) ^ 2 * R) (Set.Ici 0) t
  zacetek : x 0 = 0 ∧ v 0 = v₀ ∧ Q 0 = 0

/-- Vse o spuščeni palici: v pojema eksponentno, linearno s potjo, energija se ohrani.
pomozno -/
theorem spust_vse {B l R m v₀ : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {x v Q : ℝ → ℝ} (h : Spust B l R m v₀ x v Q) :
    (∀ t, 0 ≤ t → HasDerivWithinAt v (-(B ^ 2 * l ^ 2 / (m * R)) * v t) (Set.Ici 0) t) ∧
    (∀ t, 0 ≤ t → v t = v₀ * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t)) ∧ (∀ t, 0 ≤ t → m * (v t - v₀) = -(B ^ 2 * l ^ 2 / R) * x t) ∧
      (∀ t, 0 ≤ t → 1 / 2 * m * v t ^ 2 + Q t = 1 / 2 * m * v₀ ^ 2) ∧
      Filter.Tendsto v Filter.atTop (nhds 0) ∧ Filter.Tendsto x Filter.atTop (nhds (m * v₀ * R / (B ^ 2 * l ^ 2))) ∧
      Filter.Tendsto Q Filter.atTop (nhds (1 / 2 * m * v₀ ^ 2)) := by
  obtain ⟨x0, v0, q0⟩ := h.zacetek
  have d : ∀ t, 0 ≤ t → HasDerivWithinAt v (-(B ^ 2 * l ^ 2 / (m * R)) * v t) (Set.Ici 0) t := fun t ht => by
    obtain ⟨a, ha, e⟩ := h.newton t ht
    rw [(palica_sila B l (v t) R).2] at e
    simp only [Matrix.cons_val_zero] at e
    refine ha.congr_deriv (mul_left_cancel₀ hm.ne' ?_)
    rw [e]; field_simp
  have s : ∀ t, 0 ≤ t → v t = v₀ * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t) := fun t ht => by rw [eksp d ht, v0]
  have p : ∀ t, 0 ≤ t → m * (v t - v₀) = -(B ^ 2 * l ^ 2 / R) * x t := fun t ht => by
    have := konst (f := fun t => m * v t + B ^ 2 * l ^ 2 / R * x t)
      (fun t ht => (((d t ht).const_mul m).add ((h.lega t ht).const_mul _)).congr_deriv (by field_simp; ring)) ht
    simp only [x0, v0, mul_zero, add_zero] at this; linarith
  have q : ∀ t, 0 ≤ t → 1 / 2 * m * v t ^ 2 + Q t = 1 / 2 * m * v₀ ^ 2 := fun t ht => by
    have := konst (f := fun t => 1 / 2 * m * v t ^ 2 + Q t)
      (fun t ht => ((((d t ht).pow 2).const_mul (1 / 2 * m)).add (h.toplota t ht)).congr_deriv (by norm_num; field_simp; ring)) ht
    simp only [v0, q0, add_zero] at this; exact this
  have k : 0 < B ^ 2 * l ^ 2 / (m * R) := by positivity
  have ev : ∀ᶠ t : ℝ in Filter.atTop, 0 ≤ t := Filter.eventually_ge_atTop 0
  have l0 : Filter.Tendsto v Filter.atTop (nhds 0) := by
    have a : Filter.Tendsto (fun t => v₀ * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t)) Filter.atTop (nhds (v₀ * 0)) :=
      (Real.tendsto_exp_atBot.comp (Filter.tendsto_id.const_mul_atTop_of_neg (neg_lt_zero.2 k))).const_mul v₀
    rw [mul_zero] at a
    exact a.congr' (ev.mono fun t ht => (s t ht).symm)
  refine ⟨d, s, p, q, l0, ?_, ?_⟩
  · have a := ((l0.const_sub v₀).const_mul (m * R / (B ^ 2 * l ^ 2)))
    rw [sub_zero, show m * R / (B ^ 2 * l ^ 2) * v₀ = m * v₀ * R / (B ^ 2 * l ^ 2) by ring] at a
    refine a.congr' (ev.mono fun t ht => ?_)
    have := p t ht
    rw [div_mul_eq_mul_div, div_eq_iff (by positivity)]; field_simp at this; linarith
  · have a := ((l0.pow 2).const_mul (1 / 2 * m)).const_sub (1 / 2 * m * v₀ ^ 2)
    norm_num at a
    refine (by norm_num; exact a : Filter.Tendsto (fun t => 1 / 2 * m * v₀ ^ 2 - 1 / 2 * m * v t ^ 2) Filter.atTop (nhds (1 / 2 * m * v₀ ^ 2))).congr'
      (ev.mono fun t ht => ?_)
    linarith [q t ht]

/-- Spust s podatki obstaja.
pomozno -/
theorem spust_je {B l R m : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) (v₀ : ℝ) :
    Spust B l R m v₀ (fun t => m * v₀ * R / (B ^ 2 * l ^ 2) * (1 - 1 * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t)))
      (fun t => v₀ * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t))
      (fun t => 1 / 2 * m * v₀ ^ 2 - 1 / 2 * m * (v₀ * exp (-(B ^ 2 * l ^ 2 / (m * R)) * t)) ^ 2) := by
  refine ⟨fun t _ => ?_, fun t _ => ⟨_, (eksp_je v₀ _ t).hasDerivWithinAt, ?_⟩, fun t _ => ?_, by simp⟩
  · exact (((eksp_je 1 _ t).const_sub 1).const_mul _).hasDerivWithinAt.congr_deriv (by field_simp)
  · rw [(palica_sila B l _ R).2]; simp only [Matrix.cons_val_zero]; field_simp
  · exact ((((eksp_je v₀ _ t).pow 2).const_mul (1 / 2 * m)).const_sub _).hasDerivWithinAt.congr_deriv (by norm_num; field_simp)

/-- pomozno -/
theorem vl3 : Vlek 0.40 0.50 0.80 2.0 0.40 0.50 0.10 0.20 := (vlek_iff (by norm_num)).2 (by norm_num)

/-- Primer 3: obrazci iz sil, Ohmovega in Newtonovega zakona.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-obrazci
besedilo: »$U_i = Blv$, $I = U_i/R$, $F = IlB = \dfrac{B^2l^2v}{R}$, $P = Fv = I^2R$; $m\dfrac{\mathrm{d}v}{\mathrm{d}t} = -\dfrac{B^2l^2v}{R}$« -/
theorem p3_obrazci {B l R m v₀ U I F P : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) (h : Vlek B l R v₀ U I F P) {x v Q : ℝ → ℝ}
    (s : Spust B l R m v₀ x v Q) : U = B * l * v₀ ∧ I = U / R ∧ F = I * l * B ∧ I * l * B = B ^ 2 * l ^ 2 * v₀ / R ∧ P = F * v₀ ∧ F * v₀ = I ^ 2 * R ∧
      ∀ t, 0 ≤ t → ∃ a, HasDerivWithinAt v a (Set.Ici 0) t ∧ m * a = -(B ^ 2 * l ^ 2 * v t / R) := by
  obtain ⟨a, b, c, d⟩ := (vlek_iff hR).1 h
  refine ⟨a, b, c, by rw [b, a]; field_simp, d, by rw [c, b, a]; field_simp, fun t ht => ⟨_, (spust_vse hB hl hR hm s).1 t ht, by field_simp⟩⟩

example := (p3_obrazci (by norm_num) (by norm_num) (by norm_num) (by norm_num) vl3 (spust_je (m := 0.10) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) 2.0)).2.2.2.2.2.2 1 zero_le_one

/-- Primer 3, korak 1.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-napetost
besedilo: »Palica, hitrost in polje so medsebojno pravokotni, zato velja $U_i = Blv$: $U_i = 0{,}40\,\mathrm{T} \cdot 0{,}50\,\mathrm{m} \cdot 2{,}0\,\mathrm{m/s} = 0{,}40\,\mathrm{V}$.« -/
theorem p3_napetost {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : U = 0.40 * 0.50 * 2.0 ∧ U = 0.40 := by
  obtain ⟨a, -, -, -⟩ := (vlek_iff (by norm_num)).1 h
  exact ⟨a, by rw [a]; norm_num⟩

example := p3_napetost vl3

/-- pomozno -/
theorem p3_vse {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : U = 0.40 ∧ I = 0.50 ∧ F = 0.10 ∧ P = 0.20 := by
  obtain ⟨a, b, c, d⟩ := (vlek_iff (by norm_num)).1 h
  have u : U = 0.40 := by rw [a]; norm_num
  have i : I = 0.50 := by rw [b, u]; norm_num
  have f : F = 0.10 := by rw [c, i]; norm_num
  exact ⟨u, i, f, by rw [d, f]; norm_num⟩

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-tok
besedilo: »Tok: $I = 0{,}40\,\mathrm{V}/0{,}80\,\Omega = 0{,}50\,\mathrm{A}$.« -/
theorem p3_tok {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : I = 0.40 / 0.80 ∧ (0.40 / 0.80 : ℝ) = 0.50 := by
  rw [(p3_vse h).2.1]; norm_num

example := p3_tok vl3

/-- Primer 3, korak 3: magnetna sila je po velikosti 0,10 N in ima predznak, nasproten hitrosti.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-magnetna
besedilo: »Na palico s tokom deluje magnetna sila $F_m = IlB = 0{,}50 \cdot 0{,}50 \cdot 0{,}40\,\mathrm{N} = 0{,}10\,\mathrm{N}$. Po Lenzovem pravilu nasprotuje gibanju (zavira palico).« -/
theorem p3_magnetna {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : silaV I ![0, -0.50, 0] ![0, 0, 0.40] = ![-(0.50 * 0.50 * 0.40), 0, 0] ∧
    norma (silaV I ![0, -0.50, 0] ![0, 0, 0.40]) = 0.10 ∧ silaV I ![0, -0.50, 0] ![0, 0, 0.40] ⬝ᵥ ![2.0, 0, 0] < 0 := by
  have s : silaV I ![0, -0.50, 0] ![0, 0, 0.40] = ![-(0.50 * 0.50 * 0.40), 0, 0] := by
    rw [(p3_vse h).2.1]; ext i; fin_cases i <;> simp [silaV, cross_apply]; norm_num
  rw [s]
  exact ⟨rfl, koren (by norm_num) (by rw [dot3]; norm_num), by rw [dot3]; norm_num⟩

example := p3_magnetna vl3

/-- Primer 3, korak 4: iz ravnovesja sil pri stalni hitrosti.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-vlecna
besedilo: »Za stalno hitrost mora biti vlečna sila enako velika: $F = 0{,}10\,\mathrm{N}$.« -/
theorem p3_vlecna {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : ![F, 0, 0] = -silaV I ![0, -0.50, 0] ![0, 0, 0.40] ∧ F = 0.10 :=
  ⟨eq_neg_of_add_eq_zero_left h.sile, (p3_vse h).2.2.1⟩

example := p3_vlecna vl3

/-- Primer 3, korak 5: moč vlečenja in Joulova moč.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-moc
besedilo: »Moč vlečenja: $P = Fv = 0{,}10\,\mathrm{N} \cdot 2{,}0\,\mathrm{m/s} = 0{,}20\,\mathrm{W}$. Preizkus: $I^2R = 0{,}25 \cdot 0{,}80\,\mathrm{W} = 0{,}20\,\mathrm{W}$ ✓.« -/
theorem p3_moc {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) : P = F * 2.0 ∧ F * 2.0 = 0.10 * 2.0 ∧ (0.10 * 2.0 : ℝ) = 0.20 ∧
    I ^ 2 * 0.80 = 0.25 * 0.80 ∧ (0.25 * 0.80 : ℝ) = 0.20 := by
  obtain ⟨-, i, f, p⟩ := p3_vse h
  rw [p, f, i]; norm_num

example := p3_moc vl3

/-- Primer 3, korak 6: magnetna sila pri poljubni hitrosti v in Newtonov zakon.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-newton
besedilo: »Po spustu je edina vodoravna sila zaviralna magnetna sila; iz korakov 1 do 3 za poljubno hitrost $F_m = B^2l^2v/R$, zato $m\,\mathrm{d}v/\mathrm{d}t = -B^2l^2v/R$.« -/
theorem p3_newton {B l R m v₀ : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {x v Q : ℝ → ℝ} (s : Spust B l R m v₀ x v Q) {t : ℝ} (ht : 0 ≤ t) :
    silaV (B * l * v t / R) ![0, -l, 0] ![0, 0, B] = ![-(B ^ 2 * l ^ 2 * v t / R), 0, 0] ∧
      ∃ a, HasDerivWithinAt v a (Set.Ici 0) t ∧ m * a = -(B ^ 2 * l ^ 2 * v t) / R :=
  ⟨(palica_sila B l (v t) R).2, _, (spust_vse hB hl hR hm s).1 t ht, by field_simp⟩

example := p3_newton one_pos two_pos three_pos one_pos (spust_je one_pos two_pos three_pos one_pos 5) zero_le_one

/-- Primer 3, korak 7: hitrost je linearna funkcija poti, strmina dv/dx je −B²l²/(mR).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-linearno
besedilo: »Zanima nas pot, zato zapišemo $\mathrm{d}v/\mathrm{d}t = v\,\mathrm{d}v/\mathrm{d}x$ in krajšamo $v$: $m\,\mathrm{d}v = -(B^2l^2/R)\,\mathrm{d}x$. Hitrost torej pada linearno s potjo.« -/
theorem p3_linearno {B l R m v₀ : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {x v Q : ℝ → ℝ} (s : Spust B l R m v₀ x v Q) :
    ∃ f : ℝ → ℝ, (∀ t, 0 ≤ t → v t = f (x t)) ∧ (∀ X, HasDerivAt f (-(B ^ 2 * l ^ 2 / R) / m) X) ∧
      ∀ t, 0 ≤ t → HasDerivWithinAt v (v t * (-(B ^ 2 * l ^ 2 / R) / m)) (Set.Ici 0) t := by
  obtain ⟨d, -, p, -⟩ := spust_vse hB hl hR hm s
  refine ⟨fun X => v₀ + -(B ^ 2 * l ^ 2 / R) / m * X, fun t ht => ?_, fun X => lin_odvod _ _ X, fun t ht => (d t ht).congr_deriv (by field_simp)⟩
  have := p t ht
  change v t = v₀ + -(B ^ 2 * l ^ 2 / R) / m * x t
  rw [div_mul_eq_mul_div, ← this]; field_simp; ring

example := p3_linearno one_pos two_pos three_pos one_pos (spust_je one_pos two_pos three_pos one_pos 5)

/-- Primer 3, korak 8: v linearni zvezi je v = 0 pri x = mv₀R/(B²l²) = 4,0; lega se tej vrednosti približuje; hitrost je v₀e^(−t/τ), τ = 2,0.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-pot
besedilo: »Do ustavitve: $x = \dfrac{mvR}{B^2l^2} = \dfrac{0{,}10 \cdot 2{,}0 \cdot 0{,}80}{0{,}40^2 \cdot 0{,}50^2}\,\mathrm{m} = 4{,}0\,\mathrm{m}$. (S časom hitrost pada eksponentno s časovno konstanto $mR/(B^2l^2) = 2{,}0\,\mathrm{s}$, pot pa je končna.)« -/
theorem p3_pot {x v Q : ℝ → ℝ} (s : Spust 0.40 0.50 0.80 0.10 2.0 x v Q) : Filter.Tendsto x Filter.atTop (nhds (0.10 * 2.0 * 0.80 / (0.40 ^ 2 * 0.50 ^ 2))) ∧
    (0.10 * 2.0 * 0.80 / (0.40 ^ 2 * 0.50 ^ 2) : ℝ) = 4.0 ∧ (∀ t, 0 ≤ t → (v t = 0 ↔ x t = 4.0) ∧ v t = 2.0 * exp (-t / 2.0)) ∧
      (0.10 * 0.80 / (0.40 ^ 2 * 0.50 ^ 2) : ℝ) = 2.0 := by
  obtain ⟨-, e, p, -, -, k, -⟩ := spust_vse (by norm_num) (by norm_num) (by norm_num) (by norm_num) s
  refine ⟨k, by norm_num, fun t ht => ⟨?_, ?_⟩, by norm_num⟩
  · have := p t ht
    norm_num at this ⊢
    constructor <;> intro h' <;> rw [h'] at this <;> linarith
  · rw [e t ht]; congr 2; norm_num; ring

example := (p3_pot (spust_je (by norm_num) (by norm_num) (by norm_num) (by norm_num) 2.0)).2.2.1 1 zero_le_one

/-- Primer 3, korak 9: ob vsakem času je Q(t) izgubljena kinetična energija; v celoti gre v toploto 0,20.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-toplota
besedilo: »Vsa kinetična energija se pretvori v toploto na uporu: $Q = \tfrac{1}{2}mv^2 = 0{,}5 \cdot 0{,}10 \cdot 2{,}0^2\,\mathrm{J} = 0{,}20\,\mathrm{J}$.« -/
theorem p3_toplota {x v Q : ℝ → ℝ} (s : Spust 0.40 0.50 0.80 0.10 2.0 x v Q) : (∀ t, 0 ≤ t → 1 / 2 * 0.10 * v t ^ 2 + Q t = 1 / 2 * 0.10 * 2.0 ^ 2) ∧
    Filter.Tendsto Q Filter.atTop (nhds (0.5 * 0.10 * 2.0 ^ 2)) ∧ (0.5 * 0.10 * 2.0 ^ 2 : ℝ) = 0.20 := by
  obtain ⟨-, -, -, q, -, -, k⟩ := spust_vse (by norm_num) (by norm_num) (by norm_num) (by norm_num) s
  refine ⟨q, ?_, by norm_num⟩
  rwa [show (0.5 : ℝ) = 1 / 2 by norm_num]

example := (p3_toplota (spust_je (by norm_num) (by norm_num) (by norm_num) (by norm_num) 2.0)).1 1 zero_le_one

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p3-odgovor
besedilo: »Odgovor: inducira se napetost $0{,}40\,\mathrm{V}$, teče tok $0{,}50\,\mathrm{A}$, palico vlečemo s silo $0{,}10\,\mathrm{N}$ in z močjo $0{,}20\,\mathrm{W}$, ki se v celoti pretvori v toploto na uporu. Spuščena palica prevozi še $4{,}0\,\mathrm{m}$, na uporu se sprosti $0{,}20\,\mathrm{J}$ toplote.« -/
theorem p3_odgovor {U I F P : ℝ} (h : Vlek 0.40 0.50 0.80 2.0 U I F P) {x v Q : ℝ → ℝ} (s : Spust 0.40 0.50 0.80 0.10 2.0 x v Q) :
    U = 0.40 ∧ I = 0.50 ∧ F = 0.10 ∧ P = 0.20 ∧ P = I ^ 2 * 0.80 ∧ Filter.Tendsto x Filter.atTop (nhds 4.0) ∧ Filter.Tendsto Q Filter.atTop (nhds 0.20) := by
  obtain ⟨u, i, f, p⟩ := p3_vse h
  refine ⟨u, i, f, p, by rw [p, i]; norm_num, ?_, ?_⟩
  · have := p3_pot s; rw [← this.2.1]; exact this.1
  · have := (p3_toplota s).2; rw [← this.2]; exact this.1

example := p3_odgovor vl3 (spust_je (by norm_num) (by norm_num) (by norm_num) (by norm_num) 2.0)

/-! ## Primer 4: izklop tuljave -/

/-- Povprečna inducirana napetost v času od 0 do T je −N(Φ(T) − Φ(0))/T.
pomozno -/
theorem povprecna {N : ℕ} {Φ φ U : ℝ → ℝ} {T : ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (hc : Continuous φ) (h : Indukcija N Φ U) :
    (∫ t in (0 : ℝ)..T, U t) / T = -(N * (Φ T - Φ 0) / T) := by
  have e : ∀ t, U t = -(N * φ t) := (ind_iff hΦ).1 h
  simp only [e, intervalIntegral.integral_neg, intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hΦ t) (hc.intervalIntegrable 0 T), neg_div]

/-- Primer 4: polje iz Amperovega zakona, pretok skozi ovoj, pravokoten na os, in povprečna napetost v času T.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p4-obrazci
besedilo: »$B = \dfrac{\mu_0NI}{l}$, $\Phi_m = BS$, $|U_i| = N\dfrac{\Delta\Phi_m}{\Delta t}$« -/
theorem p4_obrazci {μ I l B S T : ℝ} {N : ℕ} (hl : 0 < l) (hT : 0 < T) (h : Tuljava μ N I l B) {Φ φ U : ℝ → ℝ} (h0 : Φ 0 = ![0, 0, B] ⬝ᵥ (S • ![0, 0, 1]))
    (h1 : Φ T = 0) (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (hc : Continuous φ) (hU : Indukcija N Φ U) :
    B = μ * N * I / l ∧ Φ 0 = B * S ∧ |(∫ t in (0 : ℝ)..T, U t) / T| = N * |Φ T - Φ 0| / T := by
  refine ⟨tuljava_B hl h, by rw [h0, dot3]; simp, ?_⟩
  rw [povprecna hΦ hc hU, abs_neg, abs_div, abs_mul, abs_of_pos hT, abs_of_nonneg (Nat.cast_nonneg N), h1]

example := p4_obrazci (N := 2) (S := 1) (T := 1) one_pos one_pos (tuljava_je one_pos 1 (2 : ℕ) 3) (Φ := fun t => 6 + -6 * t) (by rw [dot3]; norm_num)
  (by norm_num) (fun t => lin_odvod (-6) 6 t) continuous_const (ind_lin 2 (-6) 6)

/-- pomozno -/
theorem p4_B {B : ℝ} (h : Tuljava mu0 800 0.50 0.10 B) : B = 4 * π * 10 ^ (-7 : ℤ) * 800 * 0.50 / 0.10 ∧ 5.026 * 10 ^ (-3 : ℤ) < B ∧
    B < 5.027 * 10 ^ (-3 : ℤ) := by
  have b : B = 4 * π * 10 ^ (-7 : ℤ) * 800 * 0.50 / 0.10 := tuljava_B (by norm_num) h
  have := pi_gt_d6
  have := pi_lt_d6
  refine ⟨b, ?_, ?_⟩ <;> rw [b] <;> norm_num <;> linarith

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p4-polje
besedilo: »Tuljava je mnogo daljša od premera, zato je polje v notranjosti homogeno: $B = 4\pi \cdot 10^{-7} \cdot 800 \cdot 0{,}50/0{,}10\,\mathrm{T} \approx 5{,}03 \cdot 10^{-3}\,\mathrm{T}$.« -/
theorem p4_polje {B : ℝ} (h : Tuljava mu0 800 0.50 0.10 B) : B = 4 * π * 10 ^ (-7 : ℤ) * 800 * 0.50 / 0.10 ∧
    |B - 5.03 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b, c⟩ := p4_B h
  refine ⟨a, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith

example := p4_polje (tuljava_je (by norm_num) mu0 800 0.50)

/-- Primer 4, korak 2: polje in normala ovoja sta vzdolž osi, cos θ = 1; ujema se račun z zaokroženim in z natančnim poljem.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p4-pretok
besedilo: »Polje je vzporedno z osjo, torej z normalo na ovoj ($\cos\theta = 1$): $\Phi_m = 5{,}03 \cdot 10^{-3} \cdot 2{,}0 \cdot 10^{-4}\,\mathrm{Wb} \approx 1{,}01 \cdot 10^{-6}\,\mathrm{Wb}$.« -/
theorem p4_pretok {B : ℝ} (h : Tuljava mu0 800 0.50 0.10 B) : ![0, 0, B] ⬝ᵥ ((2.0 * 10 ^ (-4 : ℤ) : ℝ) • ![0, 0, 1]) = B * (2.0 * 10 ^ (-4 : ℤ)) * cos 0 ∧
    |(5.03 * 10 ^ (-3 : ℤ) * (2.0 * 10 ^ (-4 : ℤ)) : ℝ) - 1.01 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) ∧
      |B * (2.0 * 10 ^ (-4 : ℤ)) - 1.01 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  obtain ⟨-, b, c⟩ := p4_B h
  refine ⟨by rw [dot3, cos_zero]; simp, by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith

example := p4_pretok (tuljava_je (by norm_num) mu0 800 0.50)

/-- Primer 4, korak 3: pretok skozi ovoj v času T = 2,0 ms pade z BS na 0. Povprečna napetost je 0,40 (tudi z zaokroženim pretokom) in ima
predznak prvotnega toka in pretoka (poganja tok v isto smer); enako da LΔI/Δt.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#p4-napetost
besedilo: »$|U_i| = 800 \cdot 1{,}01 \cdot 10^{-6}\,\mathrm{Wb}/(2{,}0 \cdot 10^{-3}\,\mathrm{s}) \approx 0{,}40\,\mathrm{V}$. Po Lenzovem pravilu inducirani tok nasprotuje zmanjšanju pretoka, zato teče v isti smeri kot prvotni tok in ga skuša ohraniti. Enako da $L\,\Delta I/\Delta t$ z $L = \mu_0N^2S/l$.« -/
theorem p4_napetost {B : ℝ} (h : Tuljava mu0 800 0.50 0.10 B) {Φ φ U : ℝ → ℝ} (h0 : Φ 0 = B * (2.0 * 10 ^ (-4 : ℤ))) (h1 : Φ (2.0 * 10 ^ (-3 : ℤ)) = 0)
    (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (hc : Continuous φ) (hU : Indukcija 800 Φ U) :
    |(800 * (1.01 * 10 ^ (-6 : ℤ)) / (2.0 * 10 ^ (-3 : ℤ)) : ℝ) - 0.40| < 0.005 ∧
    |(∫ t in (0 : ℝ)..(2.0 * 10 ^ (-3 : ℤ)), U t) / (2.0 * 10 ^ (-3 : ℤ)) - 0.40| < 0.005 ∧
    0 < (∫ t in (0 : ℝ)..(2.0 * 10 ^ (-3 : ℤ)), U t) / (2.0 * 10 ^ (-3 : ℤ)) ∧
    (∫ t in (0 : ℝ)..(2.0 * 10 ^ (-3 : ℤ)), U t) / (2.0 * 10 ^ (-3 : ℤ)) = mu0 * 800 ^ 2 * (2.0 * 10 ^ (-4 : ℤ)) / 0.10 * (0.50 / (2.0 * 10 ^ (-3 : ℤ))) := by
  obtain ⟨a, b, c⟩ := p4_B h
  have e : (∫ t in (0 : ℝ)..(2.0 * 10 ^ (-3 : ℤ)), U t) / (2.0 * 10 ^ (-3 : ℤ)) = 80 * B := by
    rw [povprecna hΦ hc hU, h0, h1]; norm_num; ring
  rw [e]
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, by rw [a, mu0]; norm_num; ring⟩
  · rw [abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith
  · norm_num at b; linarith

example := p4_napetost (tuljava_je (by norm_num) mu0 800 0.50) (Φ := fun t => mu0 * 800 * 0.50 / 0.10 * (2.0 * 10 ^ (-4 : ℤ)) +
  -(mu0 * 800 * 0.50 / 0.10 * (2.0 * 10 ^ (-4 : ℤ)) / (2.0 * 10 ^ (-3 : ℤ))) * t) (by simp) (by norm_num) (fun t => lin_odvod _ _ t) continuous_const
  (ind_lin 800 _ _)

/-! ## Pogoste napake in povzetek -/

/-- Napaka: sila je pravokotna na B in v; če bi bila vzporedna s poljem, bi bila nič; pri gibanju vzdolž silnic je nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#napaka-smer
besedilo: »**Lorentzova sila v smeri polja.** Sila je pravokotna na $\vec{B}$ in na $\vec{v}$, ne vzporedna s poljem. Pri gibanju vzdolž silnic je sila nič.« -/
theorem napaka_smer (q : ℝ) (v B : Fin 3 → ℝ) : silaN q v B ⬝ᵥ B = 0 ∧ silaN q v B ⬝ᵥ v = 0 ∧ (∀ c : ℝ, silaN q v B = c • B → silaN q v B = 0) ∧
    ∀ c : ℝ, silaN q (c • B) B = 0 := by
  obtain ⟨a, b, -, d, -⟩ := brez_dela q v B 0
  refine ⟨b, a, fun c h => ?_, d⟩
  have k : silaN q v B ⬝ᵥ silaN q v B = 0 := by
    nth_rewrite 2 [h]; rw [dotProduct_smul, b, smul_zero]
  rw [dot3] at k
  ext i
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Pi.zero_apply] <;>
    nlinarith [mul_self_nonneg (silaN q v B 0), mul_self_nonneg (silaN q v B 1), mul_self_nonneg (silaN q v B 2)]

example := (napaka_smer 1 ![2, 0, 0] ![3, 0, 0]).2.2.1 0 (by ext i; fin_cases i <;> simp [silaN, cross_apply])

/-- Napaka: pri gibanju v magnetnem polju kinetična energija ostane ves čas enaka.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#napaka-delo
besedilo: »Lorentzova sila je pravokotna na hitrost, zato ne spremeni kinetične energije delca.« -/
theorem napaka_delo {q m B : ℝ} {x y u w : ℝ → ℝ} (hm : 0 < m) (h : Gibanje q m B x y u w) (t : ℝ) :
    silaN q ![u t, w t, 0] ![0, 0, B] ⬝ᵥ ![u t, w t, 0] = 0 ∧ m * (u t ^ 2 + w t ^ 2) / 2 = m * (u 0 ^ 2 + w 0 ^ 2) / 2 := by
  refine ⟨(brez_dela q _ _ 0).1, ?_⟩
  obtain ⟨hu, hw⟩ := gib_enacbi hm h
  rw [(vrtenje hu hw t).1, (vrtenje hu hw t).2]
  linear_combination m * (u 0 ^ 2 + w 0 ^ 2) / 2 * sin_sq_add_cos_sq (q * B / m * t)

example := napaka_delo one_pos (gib_je (q := -3) (m := 1) (B := 2) one_pos (by norm_num) two_pos 5) 1

/-- Napaka: na k-krat večji razdalji je polje k-krat, ne k²-krat manjše (I ≠ 0, k ≠ 1).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#napaka-kvadrat
besedilo: »**Polje vodnika z $1/r^2$.** Polje dolgega ravnega vodnika pada z $1/r$, ne z $1/r^2$.« -/
theorem napaka_kvadrat {μ I r k : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hμ : μ ≠ 0) (hI : I ≠ 0) (hr : 0 < r) (hk : 0 < k) (h1 : k ≠ 1) :
    b (k * r) = b r / k ∧ b (k * r) ≠ b r / k ^ 2 := by
  have e : b (k * r) = b r / k := by rw [vodnik_b h (by positivity), vodnik_b h hr]; field_simp
  have p : b r ≠ 0 := by rw [vodnik_b h hr]; positivity
  refine ⟨e, fun h' => h1 ?_⟩
  rw [e, div_eq_div_iff hk.ne' (by positivity)] at h'
  have := mul_left_cancel₀ p h'
  exact mul_left_cancel₀ hk.ne' (by linarith)

example := napaka_kvadrat (vodnik_je 1 2) one_ne_zero two_ne_zero one_pos two_pos (by norm_num)

/-- Napaka: stalen pretok, še tako velik, ne da napetosti; ob času, ko je pretok nič, a se spreminja, napetost je.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#napaka-pretok
besedilo: »**Napetost se inducira zaradi polja.** Napetost povzroči **sprememba** pretoka, ne pretok sam.« -/
theorem napaka_pretok {N : ℕ} (hN : 0 < N) : (∀ Φ₀ U, Indukcija N (fun _ => Φ₀) U → ∀ t, U t = 0) ∧
    ∀ Φ φ U : ℝ → ℝ, (∀ t, HasDerivAt Φ (φ t) t) → Indukcija N Φ U → ∀ t, Φ t = 0 → φ t ≠ 0 → U t ≠ 0 :=
  ⟨fun _ _ h t => miruje h t, fun _ _ _ hΦ h t _ h0 => ((skupno hN hΦ h t).1).2 h0⟩

example := (napaka_pretok two_pos).1 5 _ ((ind_iff (fun t => hasDerivAt_const t 5)).2 fun _ => rfl) 1
example := (napaka_pretok two_pos).2 _ _ _ (lin_odvod 3 0) (ind_lin 2 3 0) 0 (by norm_num) (by norm_num)

/-- Napaka: napetost tuljave je N-krat napetost enega ovoja (brez N je pri N ≠ 1 napačna, če se pretok spreminja).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#napaka-ovoji
besedilo: »**Pozabljeno število ovojev.** Pri tuljavi pomnoži spremembo pretoka skozi en ovoj z $N$.« -/
theorem napaka_ovoji {N : ℕ} {Φ φ U u : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (h : Indukcija N Φ U) (h' : Ovoj Φ u) (t : ℝ) :
    U t = N * u t ∧ u t = -φ t ∧ (N ≠ 1 → φ t ≠ 0 → U t ≠ u t) := by
  have a : u t = -φ t := by have := (h' t).unique (hΦ t); linarith
  have e : U t = N * u t := by rw [(ind_iff hΦ).1 h t, a]; ring
  refine ⟨e, a, fun hN h0 k => hN ?_⟩
  rw [e] at k
  have := mul_right_cancel₀ (a := (N : ℝ)) (b := u t) (c := 1) (by rw [a]; exact neg_ne_zero.2 h0) (by rw [k, one_mul])
  exact_mod_cast this

example := (napaka_ovoji (lin_odvod 3 1) (ind_lin 2 3 1) (u := fun _ => -3) (fun t => by simpa using lin_odvod 3 1 t) 0).2.2 (by norm_num) (by norm_num)

/-- pomozno -/
theorem norma_xz : norma (silaN 1 ![2, 0, 0] ![0, 0, 3]) = 6 := koren (by norm_num) (by rw [dot3]; simp [silaN, cross_apply]; norm_num)
/-- Povzetek: velikosti obeh sil ter polmer in frekvenca kroženja.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#povzetek-sila
besedilo: »Lorentzova sila $\vec{F} = q\vec{v} \times \vec{B}$; kroženje: $r = mv/(|q|B)$, $\omega = |q|B/m$; sila na vodnik $\vec{F} = I\vec{l} \times \vec{B}$.« -/
theorem povzetek_sila {q m v B r ω I n S vd l : ℝ} (hq : q ≠ 0) (hm : 0 < m) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r)
    (hc : norma (silaN q ![v, 0, 0] ![0, 0, B]) = m * v ^ 2 / r) (hω : ω = v / r) (hI : I = n * q * vd * S)
    (s Bv : Fin 3 → ℝ) :
    r = m * v / (|q| * B) ∧ ω = |q| * B / m ∧ (n * (S * l)) • silaN q (vd • s) Bv = silaV I (l • s) Bv := by
  have e : norma (silaN q ![v, 0, 0] ![0, 0, B]) = |q| * v * B :=
    koren (by positivity) (by rw [dot3, mul_pow, mul_pow, sq_abs]; simp [silaN, cross_apply]; ring)
  rw [e] at hc
  exact ⟨(polmer hq hm hv hB hr hc hω).1, (polmer hq hm hv hB hr hc hω).2, (izpeljava_sile (θ := 0) hI s Bv).1⟩

example := povzetek_sila (m := 6) (r := 4) (ω := 1 / 2) (I := 6) (n := 1) (S := 2) (vd := 3) (l := 4) one_ne_zero (by norm_num) two_pos three_pos (by norm_num) (by rw [norma_xz]; norm_num)
  (by norm_num) (by norm_num) ![1, 0, 0] ![0, 1, 0]

/-- Povzetek: Amperov zakon za krožnico in pravokotnik da obe polji.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#povzetek-amper
besedilo: »Amperov zakon $\oint\vec{B} \cdot \mathrm{d}\vec{s} = \mu_0I$; raven vodnik $B = \mu_0I/(2\pi r)$; dolga tuljava $B = \mu_0NI/l$.« -/
theorem povzetek_amper {μ I r N I' l B : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hr : 0 < r) (hl : 0 < l) (h' : Tuljava μ N I' l B) :
    poKrogu (krozno b) r = μ * I ∧ b r = μ * I / (2 * π * r) ∧ B = μ * N * I' / l := ⟨h r hr, vodnik_b h hr, tuljava_B hl h'⟩

example := povzetek_amper (vodnik_je 2 3) one_pos two_pos (tuljava_je two_pos 2 3 5)

/-- Povzetek: magnetni pretok kot integral po ploskvi a×b.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#povzetek-pretok
besedilo: »Magnetni pretok $\Phi_m = BS\cos\theta$.« -/
theorem povzetek_pretok {B n : Fin 3 → ℝ} {a b θ : ℝ} (hn : norma n = 1) (h : Kot B n θ) :
    (∫ _ in (0 : ℝ)..a, ∫ _ in (0 : ℝ)..b, B ⬝ᵥ n) = norma B * (a * b) * cos θ := (pretok hn h).1

example := povzetek_pretok (B := ![2, 0, 0]) (a := 1) (b := 2) norma_ena (kot_pravi 2 1)

/-- Povzetek: indukcijski zakon, predznak induciranega toka U/R glede na spremembo pretoka, gibajoča se palica (pretok Blx(t)).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#povzetek-indukcija
besedilo: »Indukcijski zakon $U_i = -N\,\mathrm{d}\Phi_m/\mathrm{d}t$; Lenzovo pravilo: inducirani tok nasprotuje spremembi; gibajoča palica $U_i = Blv$.« -/
theorem povzetek_indukcija {N : ℕ} (hN : 0 < N) {R : ℝ} (hR : 0 < R) {Φ U : ℝ → ℝ} (hd : Differentiable ℝ Φ) (h : Indukcija N Φ U) (t : ℝ) :
    U t = -N * deriv Φ t ∧ (deriv Φ t ≠ 0 → U t / R * deriv Φ t < 0) ∧ ∀ (B l v : ℝ) (x V : ℝ → ℝ), (∀ t, HasDerivAt x v t) →
      Indukcija 1 (fun t => B * (l * x t)) V → |V t| = |B * l * v| := by
  have e := indukcijski_zakon hd h t
  refine ⟨e, fun h0 => ?_, fun B l v x V hx hV => (palica_izpeljava (e₀ := 1) (E := v * B) one_ne_zero (by ring) (by ring) hx).2.2.2 V hV t⟩
  have : U t / R * deriv Φ t = -(N / R * deriv Φ t ^ 2) := by rw [e]; ring
  have hN' : (0 : ℝ) < N := by positivity
  rw [this, neg_lt_zero]; positivity

example := (povzetek_indukcija two_pos one_pos (lin_dif 3 1) (ind_lin 2 3 1) 0).2.1 (by rw [(lin_odvod 3 1 0).deriv]; norm_num)
example := (povzetek_indukcija two_pos one_pos (lin_dif 3 1) (ind_lin 2 3 1) 0).2.2 3 4 2 _ _ (fun t => lin_odvod 2 0 t)
  ((ind_iff fun t => (((lin_odvod 2 0 t).const_mul 4).const_mul 3)).2 fun _ => rfl)

/-- Povzetek: generator, transformator in samoindukcija (pretok LI/N skozi vsak ovoj).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#povzetek-generator
besedilo: »Generator $U_i = NBS\omega\sin\omega t$; transformator $U_2/U_1 = N_2/N_1$; samoindukcija $U_i = -L\,\mathrm{d}I/\mathrm{d}t$.« -/
theorem povzetek_generator {N N₁ N₂ : ℕ} (hN : 0 < N) (h1 : 0 < N₁) {B S ω L : ℝ} {U Φ φ U₁ U₂ I i V : ℝ → ℝ}
    (h : Indukcija N (fun t => B * S * cos (ω * t)) U) (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija N₁ Φ U₁) (b : Indukcija N₂ Φ U₂)
    (hi : ∀ t, HasDerivAt I (i t) t) (c : Indukcija N (fun t => L * I t / N) V) {t : ℝ} (h0 : φ t ≠ 0) :
    U t = N * B * S * ω * sin (ω * t) ∧ U₂ t / U₁ t = N₂ / N₁ ∧ V t = -L * i t := by
  have hN' : (N : ℝ) ≠ 0 := by positivity
  refine ⟨(generator h t).2, transformator h1 hΦ a b h0, ?_⟩
  rw [(ind_iff fun t => ((hi t).const_mul L).div_const N).1 c t]; field_simp

example := povzetek_generator two_pos two_pos (L := 6) (ind_vrt 2 1 1 1) (lin_odvod 3 1) (ind_lin 2 3 1) (ind_lin 5 3 1) (lin_odvod 1 0)
  ((ind_iff fun t => ((lin_odvod 1 0 t).const_mul 6).div_const _).2 fun _ => rfl) (t := 0) (by norm_num)

/-! ## Naloga 1: palica na klancu -/

/-- Enotski vektor vzdolž klanca navzdol. -/
noncomputable def navzdol (α : ℝ) : Fin 3 → ℝ := ![cos α, 0, -sin α]
/-- Enotska normala na ravnino tirnic. -/
noncomputable def normala (α : ℝ) : Fin 3 → ℝ := ![sin α, 0, cos α]

/-- Korak 1: normala oklepa z navpičnim poljem kot α; pretok skozi zanko s površino l·d(t), d' = v, je BS cos α, napetost Blv cos α. Enako
da delo sile v × B vzdolž palice (v smeri −y).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-pretok
besedilo: »Normala na ravnino tirnic oklepa z navpičnim poljem kot $\alpha$, zato je pretok skozi zanko $BS\cos\alpha$. Palica s hitrostjo $v$ vzdolž tirnic spreminja površino zanke s hitrostjo $lv$, zato $|U_i| = Blv\cos\alpha$ in $I = Blv\cos\alpha/R$.« -/
theorem n1_pretok {B l R α : ℝ} (hB : 0 < B) (hα : 0 ≤ α) (hα' : α < π / 2) {d v V : ℝ → ℝ} (hd : ∀ t, HasDerivAt d (v t) t) (hl : 0 < l)
    (hV : Indukcija 1 (fun t => ![0, 0, B] ⬝ᵥ ((l * d t) • normala α)) V) {t : ℝ} (hv : 0 ≤ v t) : Kot ![0, 0, B] (normala α) α ∧
      (∀ S : ℝ, ![0, 0, B] ⬝ᵥ (S • normala α) = B * S * cos α) ∧ HasDerivAt (fun t => l * d t) (l * v t) t ∧ |V t| = B * l * v t * cos α ∧
      |V t| / R = B * l * v t * cos α / R ∧ ((v t • navzdol α) ⨯₃ ![0, 0, B]) ⬝ᵥ ![0, -l, 0] = B * l * v t * cos α := by
  have c := cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) hα'.le
  have f : ∀ S : ℝ, ![0, 0, B] ⬝ᵥ (S • normala α) = B * S * cos α := fun S => by rw [dot3]; simp [normala]; ring
  have n1 : norma (normala α) = 1 := koren zero_le_one (by rw [dot3]; simp [normala]; linear_combination sin_sq_add_cos_sq α)
  have nB : norma ![0, 0, B] = B := koren hB.le (by rw [dot3]; simp; ring)
  have k : |V t| = B * l * v t * cos α := by
    simp only [f] at hV
    rw [(ind_iff fun t => (((hd t).const_mul l).const_mul B).mul_const (cos α)).1 hV t, Nat.cast_one, one_mul, abs_neg, abs_of_nonneg (by positivity)]
    ring
  refine ⟨⟨hα, by linarith [pi_pos], ?_⟩, f, (hd t).const_mul l, k, by rw [k], ?_⟩
  · rw [n1, nB, dot3]; simp [normala]
  · rw [dot3]; simp [navzdol, cross_apply]; ring

example := n1_pretok (R := 1) (α := 0) (l := 1) one_pos le_rfl (by positivity) (fun t => lin_odvod 3 1 t) one_pos ((ind_iff (φ := fun _ => 3) fun t => by
  simpa [dot3, normala] using lin_odvod 3 1 t).2 fun _ => rfl) (t := 0) (by norm_num)

/-- Korak 2: sila na palico s tokom I v smeri −y je vodoravna, pravokotna na palico, velikosti IlB; vzdolž klanca navzdol ima komponento
−IlB cos α, zavira.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-sila
besedilo: »Palica je vodoravna, polje navpično, zato je sila $I\vec{l} \times \vec{B}$ vodoravna, velikosti $IlB$ in pravokotna na palico. Po Lenzovem pravilu zavira gibanje; komponenta vzdolž klanca je $IlB\cos\alpha$.« -/
theorem n1_sila {I l B : ℝ} (hI : 0 < I) (hl : 0 < l) (hB : 0 < B) {α : ℝ} (hα : 0 ≤ α) (hα' : α < π / 2) :
    silaV I ![0, -l, 0] ![0, 0, B] 2 = 0 ∧ silaV I ![0, -l, 0] ![0, 0, B] ⬝ᵥ ![0, -l, 0] = 0 ∧ norma (silaV I ![0, -l, 0] ![0, 0, B]) = I * l * B ∧
      silaV I ![0, -l, 0] ![0, 0, B] ⬝ᵥ navzdol α = -(I * l * B * cos α) ∧ -(I * l * B * cos α) < 0 := by
  have s : silaV I ![0, -l, 0] ![0, 0, B] = ![-(I * l * B), 0, 0] := by
    ext i; fin_cases i <;> simp [silaV, cross_apply]; ring
  have c := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hα'⟩
  rw [s]
  exact ⟨rfl, by rw [dot3]; simp, koren (by positivity) (by rw [dot3]; simp; ring), by rw [dot3]; simp [navzdol], by rw [neg_lt_zero]; positivity⟩

example := n1_sila one_pos two_pos three_pos le_rfl (show (0 : ℝ) < π / 2 by positivity)

/-- Drsenje iz mirovanja: na palico delujejo teža, sila tirnic K(t) vzdolž normale in magnetna sila toka Blv cos α/R; Newtonov zakon vzdolž
klanca. -/
structure Klanec (B l R m g α : ℝ) (v : ℝ → ℝ) : Prop where
  newton : ∀ t, 0 ≤ t → ∃ a K : ℝ, HasDerivWithinAt v a (Set.Ici 0) t ∧
    m * a = (![0, 0, -(m * g)] + K • normala α + silaV (B * l * v t * cos α / R) ![0, -l, 0] ![0, 0, B]) ⬝ᵥ navzdol α
  zacetek : v 0 = 0

/-- Končna hitrost. -/
noncomputable def vk (B l R m g α : ℝ) : ℝ := m * g * R * sin α / (B ^ 2 * l ^ 2 * cos α ^ 2)

/-- Komponenta vsote sil vzdolž klanca.
pomozno -/
theorem klanec_sila (B l R m g α v K : ℝ) : (![0, 0, -(m * g)] + K • normala α + silaV (B * l * v * cos α / R) ![0, -l, 0] ![0, 0, B]) ⬝ᵥ navzdol α =
    m * g * sin α - B ^ 2 * l ^ 2 * v * cos α ^ 2 / R := by
  rw [dot3]; simp [silaV, cross_apply, navzdol, normala]; ring

/-- Korak 3: Newtonov zakon vzdolž klanca; zaviralna sila raste s hitrostjo, pospešek gre proti nič, hitrost pa proti v_k.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-newton
besedilo: »Drugi Newtonov zakon vzdolž klanca: $ma = mg\sin\alpha - \dfrac{B^2l^2v\cos^2\alpha}{R}$. Zaviralna sila raste s hitrostjo, zato pospešek pada proti nič.« -/
theorem n1_newton {B l R m g α : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) (hα : 0 ≤ α) (hα' : α < π / 2) {v : ℝ → ℝ}
    (h : Klanec B l R m g α v) :
    ∃ a : ℝ → ℝ, (∀ t, 0 ≤ t → HasDerivWithinAt v (a t) (Set.Ici 0) t ∧ m * a t = m * g * sin α - B ^ 2 * l ^ 2 * v t * cos α ^ 2 / R) ∧
      (∀ w w', w < w' → B ^ 2 * l ^ 2 * w * cos α ^ 2 / R < B ^ 2 * l ^ 2 * w' * cos α ^ 2 / R) ∧ Filter.Tendsto a Filter.atTop (nhds 0) ∧
      Filter.Tendsto v Filter.atTop (nhds (vk B l R m g α)) := by
  have c := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hα'⟩
  have d : ∀ t, 0 ≤ t → HasDerivWithinAt v (-(B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R)) * (v t - vk B l R m g α)) (Set.Ici 0) t := fun t ht => by
    obtain ⟨a, K, ha, e⟩ := h.newton t ht
    rw [klanec_sila] at e
    refine ha.congr_deriv (mul_left_cancel₀ hm.ne' ?_)
    rw [e, vk]; field_simp; ring
  have s : ∀ t, 0 ≤ t → v t - vk B l R m g α = (v 0 - vk B l R m g α) * exp (-(B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R)) * t) := fun t ht =>
    eksp (f := fun t => v t - vk B l R m g α) (fun t ht => (d t ht).sub_const _) ht
  have k : 0 < B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R) := by positivity
  have l0 : Filter.Tendsto (fun t => v t - vk B l R m g α) Filter.atTop (nhds 0) := by
    have a : Filter.Tendsto (fun t => (v 0 - vk B l R m g α) * exp (-(B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R)) * t)) Filter.atTop
        (nhds ((v 0 - vk B l R m g α) * 0)) :=
      (Real.tendsto_exp_atBot.comp (Filter.tendsto_id.const_mul_atTop_of_neg (neg_lt_zero.2 k))).const_mul _
    rw [mul_zero] at a
    exact a.congr' ((Filter.eventually_ge_atTop 0).mono fun t ht => (s t ht).symm)
  refine ⟨_, fun t ht => ⟨d t ht, by rw [vk]; field_simp; ring⟩, fun w w' hw => by gcongr, ?_, by simpa using l0.add_const (vk B l R m g α)⟩
  simpa using l0.const_mul (-(B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R)))

/-- pomozno -/
theorem klanec_je {B l R m α : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) (hα : 0 ≤ α) (hα' : α < π / 2) (g : ℝ) :
    Klanec B l R m g α (fun t => vk B l R m g α + -vk B l R m g α * exp (-(B ^ 2 * l ^ 2 * cos α ^ 2 / (m * R)) * t)) := by
  have c := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hα'⟩
  refine ⟨fun t _ => ⟨_, 0, ((eksp_je (-vk B l R m g α) _ t).const_add _).hasDerivWithinAt, ?_⟩, by simp⟩
  rw [klanec_sila, vk]; field_simp; ring

example := n1_newton one_pos one_pos one_pos one_pos le_rfl (by positivity) (klanec_je one_pos one_pos one_pos one_pos le_rfl (by positivity) 1)

/-- pomozno -/
theorem cos30 : cos (π / 6) ^ 2 = 0.75 := by rw [cos_pi_div_six, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
/-- pomozno -/
theorem n1_v : vk 0.60 0.40 0.50 0.050 9.81 (π / 6) = 0.050 * 9.81 * 0.50 * 0.50 / (0.60 ^ 2 * 0.40 ^ 2 * 0.75) := by
  rw [vk, cos30, sin_pi_div_six]; norm_num
/-- Tok pri končni hitrosti. -/
noncomputable def Ik : ℝ := 0.60 * 0.40 * vk 0.60 0.40 0.50 0.050 9.81 (π / 6) * cos (π / 6) / 0.50
/-- pomozno -/
theorem n1_I2 : Ik ^ 2 * 0.50 = 0.050 * 9.81 * 0.50 * vk 0.60 0.40 0.50 0.050 9.81 (π / 6) := by
  have : Ik ^ 2 = (0.60 * 0.40 * vk 0.60 0.40 0.50 0.050 9.81 (π / 6) / 0.50) ^ 2 * cos (π / 6) ^ 2 := by rw [Ik]; ring
  rw [this, cos30, n1_v]; norm_num
/-- pomozno -/
theorem n1_I : 1.1799 < Ik ∧ Ik < 1.18 := by
  have c := cos_pos_of_mem_Ioo (x := π / 6) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  have p : 0 ≤ Ik := by rw [Ik, n1_v]; positivity
  have k := n1_I2
  rw [n1_v] at k
  exact kv_meje p (by norm_num) (by norm_num at k ⊢; linarith) (by norm_num at k ⊢; linarith)

/-- Korak 4: pospešek je nič natanko pri v = v_k; številska vrednost.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-koncna
besedilo: »Končna hitrost ($a = 0$): $v_k = \dfrac{mgR\sin\alpha}{B^2l^2\cos^2\alpha} = \dfrac{0{,}050 \cdot 9{,}81 \cdot 0{,}50 \cdot 0{,}50}{0{,}60^2 \cdot 0{,}40^2 \cdot 0{,}75}\,\mathrm{m/s} \approx 2{,}84\,\mathrm{m/s}$.« -/
theorem n1_koncna {B l R m g α : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hα : 0 ≤ α) (hα' : α < π / 2) (v : ℝ) :
    (0 = m * g * sin α - B ^ 2 * l ^ 2 * v * cos α ^ 2 / R ↔ v = m * g * R * sin α / (B ^ 2 * l ^ 2 * cos α ^ 2)) ∧
    vk 0.60 0.40 0.50 0.050 9.81 (π / 6) = 0.050 * 9.81 * 0.50 * 0.50 / (0.60 ^ 2 * 0.40 ^ 2 * 0.75) ∧
    |vk 0.60 0.40 0.50 0.050 9.81 (π / 6) - 2.84| < 0.005 := by
  have c := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hα'⟩
  refine ⟨?_, n1_v, by rw [n1_v, abs_lt]; norm_num⟩
  rw [eq_div_iff (by positivity), eq_comm, sub_eq_zero, eq_div_iff hR.ne']
  constructor <;> intro h <;> linarith

example := n1_koncna (m := 1) (g := 1) one_pos one_pos one_pos le_rfl (show (0 : ℝ) < π / 2 by positivity) 1

/-- Korak 5: tok pri končni hitrosti in račun z zaokroženima 2,84 in 0,866.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-tok
besedilo: »Tok: $I = \dfrac{0{,}60 \cdot 0{,}40 \cdot 2{,}84 \cdot 0{,}866}{0{,}50}\,\mathrm{A} \approx 1{,}18\,\mathrm{A}$.« -/
theorem n1_tok : |Ik - 1.18| < 0.005 ∧ |(0.60 * 0.40 * 2.84 * 0.866 / 0.50 : ℝ) - 1.18| < 0.005 ∧ |cos (π / 6) - 0.866| < 0.0005 := by
  have a := n1_I
  have c := cos_pos_of_mem_Ioo (x := π / 6) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  have b := kv_meje (a := 0.8659) (b := 0.8661) c.le (by norm_num) (by rw [cos30]; norm_num) (by rw [cos30]; norm_num)
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Korak 6: moč teže mg sin α·v_k (z nezaokroženim v_k) in toplotna moč sta 0,696; splošno sta enaki, kadar je pospešek nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-moc
besedilo: »toplotna moč $I^2R = 1{,}18^2 \cdot 0{,}50\,\mathrm{W} \approx 0{,}696\,\mathrm{W}$. Splošno: pri $a = 0$ je $mg\sin\alpha = B^2l^2v_k\cos^2\alpha/R$, pomnoženo z $v_k$ to da $mg\sin\alpha\,v_k = (Blv_k\cos\alpha)^2/R = I^2R$.« -/
theorem n1_moc {B l R m g α v : ℝ} (hR : 0 < R) (h : m * g * sin α = B ^ 2 * l ^ 2 * v * cos α ^ 2 / R) :
    |(1.18 ^ 2 * 0.50 : ℝ) - 0.696| < 0.0005 ∧ |Ik ^ 2 * 0.50 - 0.696| < 0.0005 ∧
    |0.050 * 9.81 * sin (π / 6) * vk 0.60 0.40 0.50 0.050 9.81 (π / 6) - 0.696| < 0.0005 ∧
    m * g * sin α * v = (B * l * v * cos α) ^ 2 / R ∧ (B * l * v * cos α) ^ 2 / R = (B * l * v * cos α / R) ^ 2 * R := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [n1_I2, n1_v, abs_lt]; norm_num, by rw [n1_v, sin_pi_div_six, abs_lt]; norm_num, by rw [h]; ring, by field_simp⟩

example := n1_moc (B := 1) (l := 1) (R := 1) (m := 1) (g := 0) (α := 0) (v := 0) one_pos (by simp)

/-- Korak 7: končna hitrost, h kateri palica teži, tok pri njej in izenačenje moči teže s toplotno močjo pri končni hitrosti.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n1-odgovor
besedilo: »Odgovor: $v_k = mgR\sin\alpha/(B^2l^2\cos^2\alpha) \approx 2{,}84\,\mathrm{m/s}$, tok je okoli $1{,}18\,\mathrm{A}$; pri končni hitrosti se vsa sproščena potencialna energija pretvori v toploto na uporu.« -/
theorem n1_odgovor {v : ℝ → ℝ} (h : Klanec 0.60 0.40 0.50 0.050 9.81 (π / 6) v) : Filter.Tendsto v Filter.atTop (nhds (vk 0.60 0.40 0.50 0.050 9.81 (π / 6))) ∧
    |vk 0.60 0.40 0.50 0.050 9.81 (π / 6) - 2.84| < 0.005 ∧ |Ik - 1.18| < 0.005 ∧
    0.050 * 9.81 * sin (π / 6) * vk 0.60 0.40 0.50 0.050 9.81 (π / 6) = Ik ^ 2 * 0.50 := by
  obtain ⟨-, -, -, -, k⟩ := n1_newton (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos]) h
  exact ⟨k, by rw [n1_v, abs_lt]; norm_num, n1_tok.1, by rw [n1_I2, sin_pi_div_six]; norm_num⟩

example := n1_odgovor (klanec_je (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos]) 9.81)

/-! ## Naloga 2 -/

/-- Raven vodnik: krožni integral polja s krožnimi silnicami in Amperov zakon.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n2-vodnik
besedilo: »Raven vodnik: zaradi osne simetrije je $B$ odvisen le od $r$ in tangenten na krožnice okoli vodnika. Za pot po krožnici s polmerom $r$ je integral $B \cdot 2\pi r = \mu_0I$, torej $B = \mu_0I/(2\pi r)$.« -/
theorem n2_vodnik {μ I : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) {r : ℝ} (hr : 0 < r) :
    poKrogu (krozno b) r = b r * (2 * π * r) ∧ b r * (2 * π * r) = μ * I ∧ b r = μ * I / (2 * π * r) :=
  ⟨(vodnik_integral h hr).1, (vodnik_integral h hr).2.1, vodnik_b h hr⟩

example := n2_vodnik (vodnik_je 2 3) one_pos

/-- Tuljava: integral po pravokotniku skozi steno je Bx, prispevki zunanje in prečnih stranic so nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n2-pravokotnik
besedilo: »Tuljava: v notranjosti je polje homogeno in vzporedno z osjo, zunaj zanemarljivo. Pot v obliki pravokotnika z notranjo stranico $x$ da integral $Bx$; zunanja stranica prispeva nič, stranici, pravokotni na os, tudi nič ($\vec{B} \perp \mathrm{d}\vec{s}$).« -/
theorem n2_pravokotnik {a B x ρ₁ ρ₂ : ℝ} (h1 : ρ₁ < a) (h2 : a ≤ ρ₂) : poPravokotniku (osno a B) x ρ₁ ρ₂ = B * x ∧
    (∫ z in (0 : ℝ)..x, (osno a B z ρ₁).1) = B * x ∧ (∫ z in (0 : ℝ)..x, (osno a B z ρ₂).1) = 0 ∧ ∀ z, (∫ ρ in ρ₁..ρ₂, (osno a B z ρ).2) = 0 :=
  ⟨prav_int h1 h2, by simp [osno, h1, mul_comm], by simp [osno, not_lt.2 h2], fun z => by simp [osno]⟩

example := n2_pravokotnik (a := 1) (B := 5) (x := 2) (ρ₁ := 0) (ρ₂ := 3) one_pos (by norm_num)

/-- Tuljava: iz Bx = μ₀NIx/l sledi polje.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n2-tuljava
besedilo: »Pot objame $Nx/l$ ovojev, torej tok $NIx/l$; iz $Bx = \mu_0NIx/l$ sledi $B = \mu_0NI/l$.« -/
theorem n2_tuljava {μ N I l B : ℝ} (x : ℝ) (hl : 0 < l) (h : Tuljava μ N I l B) : B * x = μ * (N * I * x / l) ∧ B = μ * N * I / l := by
  have b := tuljava_B hl h
  exact ⟨by rw [b]; ring, b⟩

example := n2_tuljava 1 two_pos (tuljava_je two_pos 1 3 5)

/-- Središče zanke po Biot-Savartovem zakonu: polje je vzdolž osi in velikosti μ₀I/(2R).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#n2-zanka
besedilo: »uporabimo Biot-Savartov zakon, ki da $B = \mu_0I/(2R)$.« -/
theorem n2_zanka (μ I : ℝ) {R : ℝ} (hR : 0 < R) : (fun i => biot μ I (krog R) (krog' R) 0 i) = ![0, 0, μ * I / (2 * R)] :=
  funext fun i => zanka_B μ I hR i

example := n2_zanka 1 2 three_pos

/-! ## Na sliki, uporaba, natančneje -/

/-- Na sliki: pri hitrosti v desno (v > 0) pretok B·l·x narašča; tok palice (smer −y) ustvari na levi strani palice, kjer je zanka, polje v
smeri −z (v list; vektorski produkt iz Biot-Savartovega zakona za točko (−a, c) glede na element palice); sila na palico kaže v levo.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#slika
besedilo: »Palica drsi v desno, pretok narašča; inducirani tok ustvari polje v list, magnetna sila na palico pa kaže v levo, proti gibanju.« -/
theorem slika {B l v R : ℝ} (hB : 0 < B) (hl : 0 < l) (hv : 0 < v) (hR : 0 < R) : (∀ x : ℝ → ℝ, (∀ t, HasDerivAt x v t) → ∀ t,
    HasDerivAt (fun t => B * (l * x t)) (B * (l * v)) t) ∧ 0 < B * (l * v) ∧ 0 < (![v, 0, 0] ⨯₃ ![0, 0, B]) ⬝ᵥ ![0, -l, 0] ∧
    (∀ a c, 0 < a → ![0, -l, 0] ⨯₃ ![-a, c, 0] = ![0, 0, -(l * a)] ∧ -(l * a) < 0) ∧
    silaV (B * l * v / R) ![0, -l, 0] ![0, 0, B] = ![-(B ^ 2 * l ^ 2 * v / R), 0, 0] ∧ -(B ^ 2 * l ^ 2 * v / R) < 0 := by
  refine ⟨fun x hx t => ((hx t).const_mul l).const_mul B, by positivity, by rw [(palica_sila B l v R).1]; positivity, fun a c ha => ⟨?_, ?_⟩,
    (palica_sila B l v R).2, by rw [neg_lt_zero]; positivity⟩
  · ext i; fin_cases i <;> simp [cross_apply]
  · rw [neg_lt_zero]; positivity

example := (slika one_pos two_pos three_pos one_pos).1 _ (lin_odvod 3 1) 0
example := (slika one_pos two_pos three_pos one_pos).2.2.2.1 1 1 one_pos

/-- NMR: magnetni moment z enačbo M' = γM × B (B vzdolž z) se vrti okoli polja s frekvenco ν = γB/(2π); pri γ/(2π) = 42,6 MHz/T in 1,5 T je
ν = 63,9 MHz, zaokroženo 64 MHz.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#nmr
besedilo: »Protoni v polju $B$ precesirajo s frekvenco $\nu = \gamma B/(2\pi)$, kjer je $\gamma/(2\pi) \approx 42{,}6\,\mathrm{MHz/T}$; v polju $1{,}5\,\mathrm{T}$ je to okoli $64\,\mathrm{MHz}$« -/
theorem nmr {γ B ν : ℝ} {M : ℝ → Fin 3 → ℝ} (h : ∀ t, HasDerivAt M (γ • (M t ⨯₃ ![0, 0, B])) t) (hν : ν = γ * B / (2 * π)) :
    (∀ t, M t 0 = M 0 0 * cos (2 * π * ν * t) + M 0 1 * sin (2 * π * ν * t) ∧ M t 1 = M 0 1 * cos (2 * π * ν * t) - M 0 0 * sin (2 * π * ν * t) ∧
      M t 2 = M 0 2) ∧ (γ / (2 * π) = 42.6 * 10 ^ 6 → B = 1.5 → ν = 63.9 * 10 ^ 6 ∧ |ν - 64 * 10 ^ 6| < 0.5 * 10 ^ 6) := by
  have e : 2 * π * ν = γ * B := by rw [hν]; have := pi_pos.ne'; field_simp
  have c := fun t => hasDerivAt_pi.1 (h t)
  constructor
  · intro t
    have v := vrtenje (u := fun t => M t 0) (w := fun t => M t 1) (ω := γ * B)
      (fun t => (c t 0).congr_deriv (by simp [cross_apply]; ring)) (fun t => (c t 1).congr_deriv (by simp [cross_apply]; ring)) t
    rw [e]
    refine ⟨v.1, v.2, ?_⟩
    exact is_const_of_deriv_eq_zero (f := fun t => M t 2) (fun t => (c t 2).differentiableAt)
      (fun t => ((c t 2).congr_deriv (by simp [cross_apply])).deriv) t 0
  · intro g b
    have : ν = 63.9 * 10 ^ 6 := by rw [hν, mul_div_right_comm, g, b]; norm_num
    exact ⟨this, by rw [this, abs_lt]; norm_num⟩

/-- pomozno -/
theorem nmr_je (γ B : ℝ) : ∀ t, HasDerivAt (fun t => ![cos (γ * B * t), -sin (γ * B * t), 0]) (γ • (![cos (γ * B * t), -sin (γ * B * t), 0] ⨯₃ ![0, 0, B])) t :=
  fun t => by
  have hl : HasDerivAt (fun t => γ * B * t) (γ * B * 1) t := (hasDerivAt_id t).const_mul (γ * B)
  rw [hasDerivAt_pi]; intro i
  fin_cases i
  · exact hl.cos.congr_deriv (by simp [cross_apply]; ring)
  · exact hl.sin.fun_neg.congr_deriv (by simp [cross_apply]; ring)
  · exact (hasDerivAt_const t (0 : ℝ)).congr_deriv (by simp [cross_apply])
example := (nmr (nmr_je 2 3) rfl).1 1
example := (nmr (nmr_je (42.6 * 10 ^ 6 * (2 * π)) 1.5) rfl).2 (by have := pi_pos.ne'; field_simp) rfl

/-- Merilnik pretoka: ione obeh predznakov (q ≠ 0) s hitrostjo v loči Lorentzova sila; ko jo med elektrodama na razdalji d uravnoteži električna,
je napetost velikosti Bdv.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#merilnik
besedilo: »Lorentzova sila loči ione, zato se med elektrodama na steni pojavi napetost $U = Bdv$« -/
theorem merilnik {q v B d E : ℝ} (hq : q ≠ 0) (h : q • ![0, E, 0] + silaN q ![v, 0, 0] ![0, 0, B] = 0) : (∫ _ in (0 : ℝ)..d, E) = B * d * v ∧
    silaN (-q) ![v, 0, 0] ![0, 0, B] = -silaN q ![v, 0, 0] ![0, 0, B] := by
  have a := palica (e₀ := -q) (l := d) (neg_ne_zero.2 hq) (by rwa [neg_neg])
  exact ⟨a.2, by simp [silaN]⟩

example := merilnik (q := -2) (v := 3) (B := 4) (d := 5) (E := 12) (by norm_num)
  (by ext i; fin_cases i <;> simp [silaN, cross_apply]; norm_num)

/-- Prenos: pri isti moči P in k-krat višji napetosti je tok k-krat, izguba I²R pa k²-krat manjša.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#prenos
besedilo: »**Prenos energije.** Transformatorji dvignejo napetost na več sto kilovoltov, da so tok in izgube $I^2R$ v daljnovodu majhni.« -/
theorem prenos {P U k R I I' : ℝ} (hU : 0 < U) (hk : 0 < k) (h : P = U * I) (h' : P = k * U * I') : I' = I / k ∧ I' ^ 2 * R = I ^ 2 * R / k ^ 2 := by
  have e : I' = I / k := by rw [eq_div_iff hk.ne']; exact mul_left_cancel₀ hU.ne' (by linarith)
  exact ⟨e, by rw [e]; ring⟩

example := prenos (P := 12) (U := 2) (k := 3) (R := 1) (I := 6) (I' := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: prispevki vseh elementov kroga so vzporedni z osjo in enaki; integral je (μ₀I/4πR²)·2πR = μ₀I/(2R).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#biot-zanka
besedilo: »Za središče krožne zanke so vsi prispevki vzporedni in $r = R$, zato je $B = \frac{\mu_0I}{4\pi R^2} \cdot 2\pi R = \frac{\mu_0I}{2R}$. Amperov zakon je integralna oblika istih zakonitosti za stacionarne tokove.« -/
theorem biot_zanka (μ I : ℝ) {R : ℝ} (hR : 0 < R) : (∀ φ, HasDerivAt (krog R) (krog' R φ) φ ∧ norma (0 - krog R φ) = R ∧
    krog' R φ ⨯₃ ((norma (0 - krog R φ))⁻¹ • (0 - krog R φ)) = ![0, 0, R]) ∧ biot μ I (krog R) (krog' R) 0 2 = μ * I / (4 * π * R ^ 2) * (2 * π * R) ∧
    μ * I / (4 * π * R ^ 2) * (2 * π * R) = μ * I / (2 * R) := by
  have := pi_pos.ne'
  have e : μ * I / (4 * π * R ^ 2) * (2 * π * R) = μ * I / (2 * R) := by field_simp; norm_num
  exact ⟨fun φ => ⟨krog_odvod R φ, krog_norma hR φ, krog_cross hR φ⟩, by rw [e]; exact zanka_B μ I hR 2, e⟩

example := biot_zanka 1 2 three_pos

/-! ## Preveri se -/

/-- Velikost sile |q|vB sin θ pri kotu θ je največja pri 90°, kjer je sin θ = 1; tam je |q|vB.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-najvecja
besedilo: »Zamenjal si vzporedno in pravokotno: največja je sila pri gibanju pravokotno na silnice, ko je $\sin\theta = 1$.« -/
theorem kviz_najvecja {q : ℝ} {v B v' B' : Fin 3 → ℝ} {θ : ℝ} (h : Kot v B θ) (h' : Kot v' B' (π / 2)) (h1 : norma v' = norma v) (h2 : norma B' = norma B) :
    norma (silaN q v' B') = |q| * norma v * norma B ∧ norma (silaN q v B) ≤ norma (silaN q v' B') ∧ sin (π / 2) = 1 := by
  have e : norma (silaN q v' B') = |q| * norma v * norma B := by rw [(lorentz q h').2, sin_pi_div_two, h1, h2, mul_one]
  refine ⟨e, ?_, sin_pi_div_two⟩
  rw [e, (lorentz q h).2]
  exact mul_le_of_le_one_right (mul_nonneg (mul_nonneg (abs_nonneg q) (norma_nn v)) (norma_nn B)) (sin_le_one θ)

example := kviz_najvecja (q := 2) (kot_pravi 2 3) (kot_pravi 2 3) rfl rfl

/-- Pri kotu 30° je sila polovica največje, pri 0° nič.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-polovica
besedilo: »Polovico bi dobil pri kotu $30^\circ$; pri gibanju vzdolž silnic je $\sin 0^\circ = 0$.« -/
theorem kviz_polovica (q : ℝ) {v B v' B' : Fin 3 → ℝ} (h : Kot v B (30 * π / 180)) (h' : Kot v' B' 0) :
    norma (silaN q v B) = |q| * norma v * norma B / 2 ∧ sin 0 = 0 ∧ silaN q v' B' = 0 := by
  refine ⟨?_, sin_zero, ?_⟩
  · rw [(lorentz q h).2, show 30 * π / 180 = π / 6 by ring, sin_pi_div_six]; ring
  · have k := (lorentz q h').2
    rw [sin_zero, mul_zero] at k
    have n := norma_sq (silaN q v' B')
    rw [k, dot3] at n
    ext i
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Pi.zero_apply] <;>
      nlinarith [mul_self_nonneg (silaN q v' B' 0), mul_self_nonneg (silaN q v' B' 1), mul_self_nonneg (silaN q v' B' 2)]

/-- pomozno -/
theorem kot_30 : Kot ![1, 0, 0] ![cos (30 * π / 180), sin (30 * π / 180), 0] (30 * π / 180) := by
  refine ⟨by positivity, by linarith [pi_pos], ?_⟩
  rw [dot3, norma, norma, koren (y := 1) zero_le_one (by rw [dot3]; simp),
    koren (y := 1) zero_le_one (by rw [dot3]; simp; linear_combination sin_sq_add_cos_sq (30 * π / 180))]
  simp
example := kviz_polovica 2 kot_30 kot_nic

/-- Pri θ = 0 je sila |q|vB sin 0 = 0.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-nic
besedilo: »$F = |q|vB\sin\theta$, pri $\theta = 0$ je $\sin\theta = 0$.« -/
theorem kviz_nic (q : ℝ) {v B : Fin 3 → ℝ} (h : Kot v B 0) : norma (silaN q v B) = |q| * norma v * norma B * sin 0 ∧ sin 0 = 0 ∧ norma (silaN q v B) = 0 := by
  have k := (lorentz q h).2
  exact ⟨k, sin_zero, by rw [k, sin_zero, mul_zero]⟩

example := kviz_nic 2 kot_nic

/-- Pri 2r je polje vodnika polovica (ne četrtina), točkastega naboja kq/r² pa četrtina.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-cetrtina
besedilo: »Uporabil si padanje z $1/r^2$, ki velja za točkast naboj; polje dolgega ravnega vodnika pada z $1/r$.« -/
theorem kviz_cetrtina {μ I r : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hμ : μ ≠ 0) (hI : I ≠ 0) (hr : 0 < r) (k q : ℝ) :
    b (2 * r) = b r / 2 ∧ b (2 * r) ≠ b r / 4 ∧ k * q / (2 * r) ^ 2 = k * q / r ^ 2 / 4 := by
  have a := napaka_kvadrat h hμ hI hr two_pos (by norm_num)
  exact ⟨a.1, by have := a.2; norm_num at this; exact this, by field_simp; norm_num⟩

example := kviz_cetrtina (vodnik_je 1 2) one_ne_zero two_ne_zero one_pos 1 1

/-- Isti krožni integral μ₀I na daljši krožnici pomeni šibkejše polje (I > 0).
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-dlje
besedilo: »Polje z razdaljo ne narašča: dlje od vodnika so silnice redkejše, ker se isti $\mu_0I$ iz Amperovega zakona razporedi po daljši krožnici.« -/
theorem kviz_dlje {μ I r r' : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) (hμ : 0 < μ) (hI : 0 < I) (hr : 0 < r) (h' : r < r') :
    b r * (2 * π * r) = b r' * (2 * π * r') ∧ 2 * π * r < 2 * π * r' ∧ b r' < b r := by
  have hr' := hr.trans h'
  refine ⟨by rw [(vodnik_integral h hr).2.1, (vodnik_integral h hr').2.1], by gcongr, ?_⟩
  rw [vodnik_b h hr, vodnik_b h hr']; gcongr

example := kviz_dlje (vodnik_je 1 2) one_pos two_pos one_pos one_lt_two

/-- Produkt b(r)·r je stalen: polje pada z 1/r.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-pada
besedilo: »$B = \mu_0I/(2\pi r)$ pada z $1/r$.« -/
theorem kviz_pada {μ I : ℝ} {b : ℝ → ℝ} (h : Vodnik μ I b) {r k : ℝ} (hr : 0 < r) (hk : 0 < k) :
    b r = μ * I / (2 * π * r) ∧ b (k * r) = 1 / k * b r := by
  refine ⟨vodnik_b h hr, ?_⟩
  rw [vodnik_b h (by positivity), vodnik_b h hr]; field_simp

example := kviz_pada (vodnik_je 1 2) one_pos two_pos

/-- pomozno -/
theorem B_500 {B : ℝ} (h : Tuljava mu0 500 2.0 0.25 B) : B = 4 * π * 10 ^ (-7 : ℤ) * 500 * 2.0 / 0.25 ∧ 5.02 * 10 ^ (-3 : ℤ) < B ∧ B < 5.03 * 10 ^ (-3 : ℤ) := by
  have b : B = 4 * π * 10 ^ (-7 : ℤ) * 500 * 2.0 / 0.25 := tuljava_B (by norm_num) h
  have := pi_gt_d6
  have := pi_lt_d6
  refine ⟨b, ?_, ?_⟩ <;> rw [b] <;> norm_num <;> linarith

/-- Ponujena vrednost 0,50 mT je desetina prave: dobimo jo z μ₀ = 4π·10⁻⁸; od prave se razlikuje za več kot 4 mT.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-potenca
besedilo: »Rezultat je za faktor $10$ premajhen: zmotil si se v potenci, preveri $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.« -/
theorem kviz_potenca {B : ℝ} (h : Tuljava mu0 500 2.0 0.25 B) : |B / 10 - 0.50 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧
    4 * π * 10 ^ (-8 : ℤ) * 500 * 2.0 / 0.25 = B / 10 ∧ 4 * 10 ^ (-3 : ℤ) < B - 0.50 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b, c⟩ := B_500 h
  have o : ∀ p x a b c : ℝ, 4 * p * (x / 10) * a * b / c = 4 * p * x * a * b / c / 10 := fun _ _ _ _ _ => by ring
  refine ⟨?_, by rw [a, show (10 : ℝ) ^ (-8 : ℤ) = 10 ^ (-7 : ℤ) / 10 by norm_num]; exact o _ _ _ _ _, by norm_num at b ⊢; linarith⟩
  rw [abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith

example := kviz_potenca (tuljava_je (by norm_num) mu0 500 2.0)

/-- Ponujena vrednost 2,5 mT je polovica prave, torej μ₀NI/(2l); faktor 1/2 ima krožna zanka.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-pol
besedilo: »Primešal si faktor $\tfrac{1}{2}$ iz formule za krožno zanko $\mu_0I/(2R)$; v $B = \mu_0NI/l$ ga ni.« -/
theorem kviz_pol {B : ℝ} (h : Tuljava mu0 500 2.0 0.25 B) (I : ℝ) {R : ℝ} (hR : 0 < R) : B = mu0 * 500 * 2.0 / 0.25 ∧
    |mu0 * 500 * 2.0 / (2 * 0.25) - 2.5 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ mu0 * 500 * 2.0 / (2 * 0.25) = B / 2 ∧
      biot mu0 I (krog R) (krog' R) 0 2 = 1 / 2 * (mu0 * I / R) := by
  obtain ⟨-, b, c⟩ := B_500 h
  have a : B = mu0 * 500 * 2.0 / 0.25 := tuljava_B (by norm_num) h
  have e : mu0 * 500 * 2.0 / (2 * 0.25) = B / 2 := by
    have o : ∀ m a b c : ℝ, m * a * b / (2 * c) = m * a * b / c / 2 := fun _ _ _ _ => by ring
    rw [a]; exact o _ _ _ _
  refine ⟨a, ?_, e, by rw [zanka_sredisce mu0 I hR]; ring⟩
  rw [e, abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith

example := kviz_pol (tuljava_je (by norm_num) mu0 500 2.0) 1 one_pos

/-- Polje tuljave.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-tuljava
besedilo: »$B = \mu_0NI/l = 4\pi \cdot 10^{-7} \cdot 500 \cdot 2{,}0/0{,}25\,\mathrm{T} \approx 5{,}0 \cdot 10^{-3}\,\mathrm{T}$.« -/
theorem kviz_tuljava {B : ℝ} (h : Tuljava mu0 500 2.0 0.25 B) : B = 4 * π * 10 ^ (-7 : ℤ) * 500 * 2.0 / 0.25 ∧
    |B - 5.0 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b, c⟩ := B_500 h
  refine ⟨a, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at b c ⊢ <;> linarith

example := kviz_tuljava (tuljava_je (by norm_num) mu0 500 2.0)

/-- pomozno -/
theorem trafo {N₁ N₂ : ℕ} (h1 : 0 < N₁) {Φ φ U₁ U₂ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija N₁ Φ U₁) (b : Indukcija N₂ Φ U₂) (t : ℝ) :
    U₂ t = U₁ t * N₂ / N₁ ∧ U₁ t = N₁ * -φ t ∧ U₂ t = N₂ * -φ t := by
  have : (N₁ : ℝ) ≠ 0 := by positivity
  rw [(ind_iff hΦ).1 a t, (ind_iff hΦ).1 b t]
  exact ⟨by field_simp, by ring, by ring⟩

/-- 4600 V da obrnjeno razmerje; sekundar z manj ovoji ima (po velikosti) nižjo napetost.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-obrnjeno
besedilo: »Obrnil si razmerje: sekundar z manj ovoji napetost zniža, ne zviša.« -/
theorem kviz_obrnjeno {N₁ N₂ : ℕ} (h1 : 0 < N₁) (h2 : N₂ < N₁) {Φ φ U₁ U₂ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija N₁ Φ U₁)
    (b : Indukcija N₂ Φ U₂) {t : ℝ} (h0 : φ t ≠ 0) : (230 * 1000 / 50 : ℝ) = 4600 ∧ (230 * 50 / 1000 : ℝ) = 11.5 ∧ |U₂ t| < |U₁ t| := by
  obtain ⟨-, e, f⟩ := trafo h1 hΦ a b t
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [e, f, abs_mul, abs_mul, abs_neg, Nat.abs_cast, Nat.abs_cast]
  have : (N₂ : ℝ) < N₁ := by exact_mod_cast h2
  have := abs_pos.2 h0
  gcongr

example := kviz_obrnjeno (N₁ := 5) (by norm_num) (by norm_num) (lin_odvod 3 1) (ind_lin 5 3 1) (ind_lin 2 3 1) (t := 0) (by norm_num)

/-- V vsakem ovoju je ista napetost −dΦ/dt, skupna je N-krat tolikšna; pri različnih številih ovojev sta napetosti različni.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-nespremenjena
besedilo: »Transformator napetosti ne prenese nespremenjene: v vsakem ovoju se inducira enaka napetost, zato je skupna sorazmerna s številom ovojev.« -/
theorem kviz_nespremenjena {N₁ N₂ : ℕ} (h1 : 0 < N₁) (h2 : N₂ ≠ N₁) {Φ φ U₁ U₂ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija N₁ Φ U₁)
    (b : Indukcija N₂ Φ U₂) {t : ℝ} (h0 : φ t ≠ 0) : (∀ u, Ovoj Φ u → u t = -φ t) ∧ U₁ t = N₁ * -φ t ∧ U₂ t = N₂ * -φ t ∧ U₂ t ≠ U₁ t := by
  obtain ⟨-, e, f⟩ := trafo h1 hΦ a b t
  refine ⟨fun u hu => by have := (hu t).unique (hΦ t); linarith, e, f, fun h => h2 ?_⟩
  rw [e, f] at h
  exact_mod_cast mul_right_cancel₀ (neg_ne_zero.2 h0) h

example := kviz_nespremenjena (N₁ := 5) (by norm_num) (by norm_num) (lin_odvod 3 1) (ind_lin 5 3 1) (ind_lin 2 3 1) (t := 0) (by norm_num)
example := (kviz_nespremenjena (N₁ := 5) (by norm_num) (by norm_num) (lin_odvod 3 1) (ind_lin 5 3 1) (ind_lin 2 3 1) (t := 0) (by norm_num)).1
  (fun _ => -3) (fun t => by simpa using lin_odvod 3 1 t)

/-- Sekundarna napetost v trenutku, ko je primarna 230.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-sekundar
besedilo: »$U_2 = U_1N_2/N_1 = 230 \cdot 50/1000\,\mathrm{V} = 11{,}5\,\mathrm{V}$.« -/
theorem kviz_sekundar {Φ φ U₁ U₂ : ℝ → ℝ} (hΦ : ∀ t, HasDerivAt Φ (φ t) t) (a : Indukcija 1000 Φ U₁) (b : Indukcija 50 Φ U₂) {t : ℝ} (h : U₁ t = 230) :
    U₂ t = U₁ t * 50 / 1000 ∧ U₂ t = 230 * 50 / 1000 ∧ (230 * 50 / 1000 : ℝ) = 11.5 := by
  have e : U₂ t = U₁ t * 50 / 1000 := by have := (trafo (by norm_num) hΦ a b t).1; exact_mod_cast this
  exact ⟨e, by rw [e, h], by norm_num⟩

example := kviz_sekundar (lin_odvod (-0.23) 1) (ind_lin 1000 (-0.23) 1) (ind_lin 50 (-0.23) 1) (t := 0) (by norm_num)

/-- Napačna domneva sošolke: sila toka Blv/R bi imela smer gibanja (+IlB), na uporu pa se sprošča I²R; druge sile ni. -/
structure Napacno (B l R m : ℝ) (v Q : ℝ → ℝ) : Prop where
  newton : ∀ t, 0 ≤ t → ∃ a, HasDerivWithinAt v a (Set.Ici 0) t ∧ m * a = B * l * v t / R * l * B
  toplota : ∀ t, 0 ≤ t → HasDerivWithinAt Q ((B * l * v t / R) ^ 2 * R) (Set.Ici 0) t
  zacetek : Q 0 = 0

/-- pomozno -/
theorem nap_vse {B l R m : ℝ} (hR : 0 < R) (hm : 0 < m) {v Q : ℝ → ℝ} (h : Napacno B l R m v Q) {t : ℝ} (ht : 0 ≤ t) :
    v t = v 0 * exp (B ^ 2 * l ^ 2 / (m * R) * t) ∧ 1 / 2 * m * v t ^ 2 - Q t = 1 / 2 * m * v 0 ^ 2 := by
  have d : ∀ t, 0 ≤ t → HasDerivWithinAt v (B ^ 2 * l ^ 2 / (m * R) * v t) (Set.Ici 0) t := fun t ht => by
    obtain ⟨a, ha, e⟩ := h.newton t ht
    refine ha.congr_deriv (mul_left_cancel₀ hm.ne' ?_)
    rw [e]; field_simp
  refine ⟨eksp d ht, ?_⟩
  have := konst (f := fun t => 1 / 2 * m * v t ^ 2 - Q t)
    (fun t ht => ((((d t ht).pow 2).const_mul (1 / 2 * m)).sub (h.toplota t ht)).congr_deriv (by norm_num; field_simp; ring)) ht
  simp only [h.zacetek, sub_zero] at this; exact this

/-- pomozno -/
theorem nap_je {B l R m : ℝ} (hR : 0 < R) (hm : 0 < m) (v₀ : ℝ) : Napacno B l R m (fun t => v₀ * exp (B ^ 2 * l ^ 2 / (m * R) * t))
    (fun t => 1 / 2 * m * (v₀ * exp (B ^ 2 * l ^ 2 / (m * R) * t)) ^ 2 - 1 / 2 * m * v₀ ^ 2) := by
  refine ⟨fun t _ => ⟨_, (eksp_je v₀ _ t).hasDerivWithinAt, by field_simp⟩, fun t _ => ?_, by simp⟩
  exact ((((eksp_je v₀ _ t).pow 2).const_mul (1 / 2 * m)).sub_const _).hasDerivWithinAt.congr_deriv (by norm_num; field_simp)

/-- Sila v smeri gibanja bi palico brez druge sile pospeševala: hitrost strogo narašča.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-smer
besedilo: »sila v smeri gibanja bi palico pospeševala brez vloženega dela.« -/
theorem kviz_smer {B l R m : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {v Q : ℝ → ℝ} (h : Napacno B l R m v Q) (hv : 0 < v 0) {s t : ℝ}
    (hs : 0 ≤ s) (ht : s < t) : v s < v t := by
  rw [(nap_vse hR hm h hs).1, (nap_vse hR hm h (hs.trans ht.le)).1]; gcongr

example := kviz_smer one_pos one_pos one_pos one_pos (nap_je one_pos one_pos 3) (by norm_num) le_rfl one_pos

/-- Moč sile na posamezen naboj je nič; moč sile IlB na palico pa je −I²R, zato palica izgublja kinetično energijo natanko za toploto Q.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-zavira
besedilo: »Lorentzova sila na posamezen naboj res ne opravlja dela, sila $IlB$ na palico pa jo zavira in pretvarja njeno kinetično energijo v toploto.« -/
theorem kviz_zavira {B l R m v₀ : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {x v Q : ℝ → ℝ} (h : Spust B l R m v₀ x v Q) {t : ℝ}
    (ht : 0 ≤ t) (q : ℝ) (w Bv : Fin 3 → ℝ) : silaN q w Bv ⬝ᵥ w = 0 ∧
      silaV (B * l * v t / R) ![0, -l, 0] ![0, 0, B] ⬝ᵥ ![v t, 0, 0] = -((B * l * v t / R) ^ 2 * R) ∧ 1 / 2 * m * v₀ ^ 2 - 1 / 2 * m * v t ^ 2 = Q t := by
  refine ⟨(brez_dela q w Bv 0).1, ?_, by linarith [(spust_vse hB hl hR hm h).2.2.2.1 t ht]⟩
  rw [(palica_sila B l (v t) R).2, dot3]; simp; field_simp

example := kviz_zavira one_pos two_pos three_pos one_pos (spust_je one_pos two_pos three_pos one_pos 5) zero_le_one 1 ![1, 0, 0] ![0, 1, 0]

/-- Pri sili v smeri gibanja bi skupna energija ½mv² + Q brez vloženega dela rasla (za 2Q); pri pravi smeri se ohrani.
trditev: UNI-ULFKKT-FIZ/magnetno-polje-in-indukcija#kviz-energija
besedilo: »Sila v smeri gibanja bi palico pospeševala in grela upor brez vloženega dela, kar krši ohranitev energije.« -/
theorem kviz_energija {B l R m : ℝ} (hB : 0 < B) (hl : 0 < l) (hR : 0 < R) (hm : 0 < m) {v Q : ℝ → ℝ} (h : Napacno B l R m v Q) (hv : 0 < v 0) {t : ℝ}
    (ht : 0 < t) : 0 < Q t ∧ 1 / 2 * m * v t ^ 2 + Q t = 1 / 2 * m * v 0 ^ 2 + 2 * Q t ∧ 1 / 2 * m * v 0 ^ 2 < 1 / 2 * m * v t ^ 2 + Q t ∧
      ∀ v₀ x w q, Spust B l R m v₀ x w q → 1 / 2 * m * w t ^ 2 + q t = 1 / 2 * m * v₀ ^ 2 := by
  have e := (nap_vse hR hm h ht.le).2
  have k := kviz_smer hB hl hR hm h hv le_rfl ht
  have k2 : 1 / 2 * m * v 0 ^ 2 < 1 / 2 * m * v t ^ 2 := by gcongr
  exact ⟨by linarith, by linarith, by linarith, fun v₀ x w q s => (spust_vse hB hl hR hm s).2.2.2.1 t ht.le⟩

example := kviz_energija one_pos one_pos one_pos one_pos (nap_je one_pos one_pos 3) (by norm_num) one_pos
example := (kviz_energija one_pos two_pos three_pos one_pos (nap_je three_pos one_pos 3) (by norm_num) one_pos).2.2.2 5 _ _ _
  (spust_je one_pos two_pos three_pos one_pos 5)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.MagnetnoPoljeInIndukcija
