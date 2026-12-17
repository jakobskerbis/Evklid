/-
Obrazci generatorjev nalog, šesti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci5.lean. Tu: koordinatna geometrija (zrcaljenja in vrtenja, premice, razdalja
točke od premice in ravnine, krožnica), parabola kot graf (teme, dotik s premico) in stožnice (elipsa, hiperbola,
parabola). Dogovori zapisa so v Obrazci.lean.

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Model: ravnina je `EuclideanSpace ℝ (Fin 2)` (točka !₂[x, y]), prostor `EuclideanSpace ℝ (Fin 3)`, razdalja je `dist`
(v koordinatah je to Obrazci3.razdalja_tock). Kot v stopinjah je zapisan v radianih (90° = π/2, 180° = π).
Šolski pomen pojmov: T'(x', y') je zrcalna slika T(x, y) čez premico p (skozi točko (p₁, p₂) s smernim vektorjem
(u, v)), kadar razpolovišče daljice TT' leži na p in je TT' pravokotna na p (`Zrcalna`; dokazano je, da je taka točka
ena sama in dana s predpisom); vrtež okoli izhodišča za kot φ je množenje z e^{iφ} v ℂ; premici sta vzporedni, kadar
nimata skupne točke ali sovpadata; razdalja točke od premice ali ravnine je najmanjša razdalja do njenih točk
(IsLeast); premica (ki ni vzporedna osi parabole) se dotika parabole ali elipse, kadar imata natanko eno skupno
točko; elipsa je množica točk z vsoto razdalj do gorišč 2a, hiperbola z absolutno razliko razdalj 2a, parabola z
enako razdaljo do gorišča in vodnice (razdalja do vodnice x = d je |x − d|); e je linearna ekscentričnost (razdalja
gorišča od središča), ε = e/a numerična; asimptota je premica, od katere se graf v neskončnosti oddaljuje proti 0;
LR (latus rectum) je tetiva skozi gorišče, pravokotna na os.
Pri elipsi in hiperboli sta zveza e² = a² ∓ b² predpostavka izreka (gorišči sta na razdalji e od središča); izrek
pove, da je množica točk z dano vsoto (razliko) razdalj natanko krivulja z enačbo.
Ni v Leanu: kot med premicama prek tan φ (definicija naklonskega kota), tan α = k (definicija), premik
(x, y) ↦ (x + p, y + q) (definicija), dve zrcaljenji čez sekajoči se premici (vrtež za 2θ), ploščina trikotnika,
ki ga premica oklepa z osema (ploščina lika bi zahtevala lasten model), smerni koeficient tangente na krožnico
k = −1/k_ST.
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci3

public section

namespace Evklid.Generatorji.Obrazci6

open Real Filter Topology Evklid.Generatorji.Obrazci3

/-! ## Zrcaljenja in vrtenja -/

/-- T'(x', y') je zrcalna slika T(x, y) čez premico skozi (p₁, p₂) s smernim vektorjem (u, v): razpolovišče daljice TT'
leži na premici in TT' je pravokotna na premico. -/
def Zrcalna (p₁ p₂ u v x y x' y' : ℝ) : Prop :=
  (∃ t : ℝ, (x + x') / 2 = p₁ + t * u ∧ (y + y') / 2 = p₂ + t * v) ∧ (x' - x) * u + (y' - y) * v = 0

/-- Zrcaljenje čez os y (premica x = 0).
obrazec: »(x, y) \to (-x, y)«
obrazec: »(x, y) \mapsto (-x, y)« -/
theorem zrcaljenje_os_y (x y x' y' : ℝ) : Zrcalna 0 0 0 1 x y x' y' ↔ x' = -x ∧ y' = y := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨y, by ring, by ring⟩, by ring⟩

/-- Zrcaljenje čez os x (premica y = 0).
obrazec: »(x, y) \to (x, -y)«
obrazec: »(x, y) \mapsto (x, -y)« -/
theorem zrcaljenje_os_x (x y x' y' : ℝ) : Zrcalna 0 0 1 0 x y x' y' ↔ x' = x ∧ y' = -y := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨x, by ring, by ring⟩, by ring⟩

/-- Zrcaljenje čez simetralo lihih kvadrantov y = x.
obrazec: »(x, y) \mapsto (y, x)« -/
theorem zrcaljenje_y_x (x y x' y' : ℝ) : Zrcalna 0 0 1 1 x y x' y' ↔ x' = y ∧ y' = x := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨(x + y) / 2, by ring, by ring⟩, by ring⟩

/-- Zrcaljenje čez simetralo sodih kvadrantov y = −x.
obrazec: »(x, y) \mapsto (-y, -x)« -/
theorem zrcaljenje_y_minus_x (x y x' y' : ℝ) : Zrcalna 0 0 1 (-1) x y x' y' ↔ x' = -y ∧ y' = -x := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨(x - y) / 2, by ring, by ring⟩, by ring⟩

/-- Zrcaljenje čez navpično premico x = a.
obrazec: »x' = 2a - x« -/
theorem zrcaljenje_x_a (a x y x' y' : ℝ) : Zrcalna a 0 0 1 x y x' y' ↔ x' = 2 * a - x ∧ y' = y := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨y, by ring, by ring⟩, by ring⟩

/-- Zrcaljenje čez vodoravno premico y = a.
obrazec: »y' = 2a - y« -/
theorem zrcaljenje_y_a (a x y x' y' : ℝ) : Zrcalna 0 a 1 0 x y x' y' ↔ x' = x ∧ y' = 2 * a - y := by
  constructor
  · rintro ⟨⟨t, h1, h2⟩, h3⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    subst x' y'
    exact ⟨⟨x, by ring, by ring⟩, by ring⟩

/-- Dve zrcaljenji čez vzporedni premici sta premik za 2d v smeri normale premic, d = b − a: pri navpičnih
premicah x = a, x = b in pri vodoravnih premicah y = a, y = b.
obrazec: »\text{dve zrcaljenji čez vzporedni premici} = \text{premik za } 2d« -/
theorem dve_zrcaljenji (a b x y x₁ y₁ x₂ y₂ : ℝ) :
    (Zrcalna a 0 0 1 x y x₁ y₁ → Zrcalna b 0 0 1 x₁ y₁ x₂ y₂ → x₂ = x + 2 * (b - a) ∧ y₂ = y) ∧
    (Zrcalna 0 a 1 0 x y x₁ y₁ → Zrcalna 0 b 1 0 x₁ y₁ x₂ y₂ → x₂ = x ∧ y₂ = y + 2 * (b - a)) := by
  constructor
  · intro h₁ h₂
    obtain ⟨hx₁, hy₁⟩ := (zrcaljenje_x_a a x y x₁ y₁).1 h₁
    obtain ⟨hx₂, hy₂⟩ := (zrcaljenje_x_a b x₁ y₁ x₂ y₂).1 h₂
    constructor <;> linarith
  · intro h₁ h₂
    obtain ⟨hx₁, hy₁⟩ := (zrcaljenje_y_a a x y x₁ y₁).1 h₁
    obtain ⟨hx₂, hy₂⟩ := (zrcaljenje_y_a b x₁ y₁ x₂ y₂).1 h₂
    constructor <;> linarith

/-- Zrcaljenje čez izhodišče (točka O je razpolovišče TT') je vrtež za 180°.
obrazec: »(x, y) \mapsto (-x, -y)«
obrazec: »(x, y) \mapsto (-x, -y)\ (180^\circ)« -/
theorem zrcaljenje_izhodisce (x y x' y' : ℝ) :
    ((x + x') / 2 = 0 ∧ (y + y') / 2 = 0 ↔ x' = -x ∧ y' = -y) ∧
    Complex.exp (π * Complex.I) * ⟨x, y⟩ = ⟨-x, -y⟩ := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by rw [h1]; ring, by rw [h2]; ring⟩⟩, ?_⟩
  rw [Complex.exp_pi_mul_I]
  apply Complex.ext <;> simp

/-- Vrtež za 90° okoli izhodišča (v pozitivni smeri) je množenje z e^{iπ/2} = i.
obrazec: »(x, y) \mapsto (-y, x)\ (90^\circ)«
obrazec: »(x, y) \mapsto (-y, x)« -/
theorem vrtez_90 (x y : ℝ) : Complex.exp (π / 2 * Complex.I) * ⟨x, y⟩ = ⟨-y, x⟩ := by
  rw [show (π / 2 : ℂ) * Complex.I = (π / 2 : ℝ) * Complex.I by push_cast; ring, Complex.exp_mul_I]
  apply Complex.ext <;> simp

/-- Razdalja točk z enako absciso ali enako ordinato.
obrazec: »|AB| = |y_B - y_A|«
obrazec: »|AB| = |x_B - x_A|« -/
theorem razdalja_vzporedno_z_osjo (x y y_A y_B x_A x_B : ℝ) :
    dist !₂[x, y_A] !₂[x, y_B] = |y_B - y_A| ∧ dist !₂[x_A, y] !₂[x_B, y] = |x_B - x_A| := by
  rw [razdalja_tock, razdalja_tock, sub_self, sub_self, zero_pow two_ne_zero, zero_add, add_zero,
    Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs]
  exact ⟨rfl, rfl⟩

/-! ## Premice in krožnica -/

/-- Odsekovna oblika: za m, n ≠ 0 je x/m + y/n = 1 natanko premica skozi (m, 0) in (0, n).
obrazec: »\frac{x}{m} + \frac{y}{n} = 1:\ (m, 0) \text{ in } (0, n)« -/
theorem odsekovna_oblika (m n x y : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) :
    x / m + y / n = 1 ↔ ∃ t : ℝ, x = m + t * (0 - m) ∧ y = 0 + t * (n - 0) := by
  constructor
  · intro h
    refine ⟨y / n, ?_, by field_simp; ring⟩
    have hx : x = m * (1 - y / n) := by rw [← h]; field_simp; ring
    rw [hx]
    ring
  · rintro ⟨t, rfl, rfl⟩
    field_simp
    ring

/-- Premici y = k₁x + n₁ in y = k₂x + n₂ sta vzporedni (nimata skupne točke ali sovpadata) natanko tedaj, ko je
k₁ = k₂. Vzporednica dani premici ima zato isti smerni koeficient.
obrazec: »k_1 = k_2«
obrazec: »k_p = k« -/
theorem vzporedni_premici (k₁ n₁ k₂ n₂ : ℝ) :
    ((¬∃ x, k₁ * x + n₁ = k₂ * x + n₂) ∨ ∀ x, k₁ * x + n₁ = k₂ * x + n₂) ↔ k₁ = k₂ := by
  constructor
  · rintro (h | h)
    · by_contra hk
      exact h ⟨(n₂ - n₁) / (k₁ - k₂), by field_simp [sub_ne_zero.2 hk]; ring⟩
    · have h0 := h 0
      have h1 := h 1
      linarith
  · rintro rfl
    by_cases hn : n₁ = n₂
    · exact Or.inr fun x => by rw [hn]
    · exact Or.inl fun ⟨x, hx⟩ => hn (by linarith)

/-- Splošna oblika enačbe krožnice s središčem S(p, q) in polmerom r ≥ 0.
obrazec: »x^2 + y^2 - 2px - 2qy + \ldots = 0« -/
theorem kroznica_splosna (p q r x y : ℝ) (hr : 0 ≤ r) :
    !₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ x ^ 2 + y ^ 2 - 2 * p * x - 2 * q * y + (p ^ 2 + q ^ 2 - r ^ 2) = 0 := by
  rw [kroznica p q r x y hr]
  constructor <;> intro h <;> linarith

/-! ## Razdalja točke od premice in ravnine -/

/-- Razdalja točke a od ravnine (premice, hiperravnine) ⟨x, n⟩ = d je |⟨a, n⟩ − d|/‖n‖ (najmanjša razdalja).
obrazec: »D = \dfrac{|\vec{a}\cdot\vec{n} - d|}{|\vec{n}|}« -/
theorem razdalja_od_ravnine {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (n a : E) (d : ℝ)
    (hn : n ≠ 0) : IsLeast (dist a '' {x | inner ℝ x n = d}) (|inner ℝ a n - d| / ‖n‖) := by
  have hn' : 0 < ‖n‖ := norm_pos_iff.2 hn
  constructor
  · refine ⟨a - ((inner ℝ a n - d) / ‖n‖ ^ 2) • n, ?_, ?_⟩
    · show inner ℝ (a - ((inner ℝ a n - d) / ‖n‖ ^ 2) • n) n = d
      rw [inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq]
      field_simp
      ring
    · rw [dist_eq_norm, sub_sub_cancel, norm_smul, Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : 0 < ‖n‖ ^ 2)]
      field_simp
  · rintro _ ⟨x, hx, rfl⟩
    have hx : inner ℝ x n = d := hx
    rw [div_le_iff₀ hn', dist_eq_norm]
    calc |inner ℝ a n - d| = |inner ℝ (a - x) n| := by rw [inner_sub_left, hx]
      _ ≤ ‖a - x‖ * ‖n‖ := abs_real_inner_le_norm _ _

/-- Razdalja med vzporednima ravninama ⟨x, n⟩ = d₁ in ⟨x, n⟩ = d₂ (najmanjša razdalja med njunima točkama). -/
theorem razdalja_vzporednih {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (n : E) (d₁ d₂ : ℝ)
    (hn : n ≠ 0) :
    IsLeast {r | ∃ x y, inner ℝ x n = d₁ ∧ inner ℝ y n = d₂ ∧ r = dist x y} (|d₁ - d₂| / ‖n‖) := by
  have hn' : 0 < ‖n‖ := norm_pos_iff.2 hn
  have hv : ∀ c : ℝ, inner ℝ ((c / ‖n‖ ^ 2) • n) n = c := fun c => by
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq]
    field_simp
  constructor
  · refine ⟨(d₁ / ‖n‖ ^ 2) • n, (d₂ / ‖n‖ ^ 2) • n, hv d₁, hv d₂, ?_⟩
    rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs, ← sub_div, abs_div,
      abs_of_pos (by positivity : 0 < ‖n‖ ^ 2)]
    field_simp
  · rintro _ ⟨x, y, hx, hy, rfl⟩
    rw [div_le_iff₀ hn', dist_eq_norm]
    calc |d₁ - d₂| = |inner ℝ (x - y) n| := by rw [inner_sub_left, hx, hy]
      _ ≤ ‖x - y‖ * ‖n‖ := abs_real_inner_le_norm _ _

private lemma skalarni_2 (X : EuclideanSpace ℝ (Fin 2)) (a b : ℝ) : inner ℝ X !₂[a, b] = a * X 0 + b * X 1 := by
  simp [PiLp.inner_apply, Fin.sum_univ_two]

private lemma skalarni_3 (X : EuclideanSpace ℝ (Fin 3)) (a b c : ℝ) :
    inner ℝ X !₂[a, b, c] = a * X 0 + b * X 1 + c * X 2 := by
  simp [PiLp.inner_apply, Fin.sum_univ_three]

private lemma norma_2 (a b : ℝ) : ‖!₂[a, b]‖ = √(a ^ 2 + b ^ 2) := by
  simp [EuclideanSpace.norm_eq, Fin.sum_univ_two]

private lemma norma_3 (a b c : ℝ) : ‖!₂[a, b, c]‖ = √(a ^ 2 + b ^ 2 + c ^ 2) := by
  simp [EuclideanSpace.norm_eq, Fin.sum_univ_three]

/-- Razdalja točke S(p₀, q₀) od premice ax + by + c = 0, (a, b) ≠ (0, 0).
obrazec: »d(S, p) = \dfrac{|ap_0 + bq_0 + c|}{\sqrt{a^2 + b^2}}«
obrazec: »d = \dfrac{|ap_0 + bq_0 + c|}{\sqrt{a^2 + b^2}}« -/
theorem razdalja_od_premice (a b c p₀ q₀ : ℝ) (hab : a ≠ 0 ∨ b ≠ 0) :
    IsLeast (dist !₂[p₀, q₀] '' {X : EuclideanSpace ℝ (Fin 2) | a * X 0 + b * X 1 + c = 0})
      (|a * p₀ + b * q₀ + c| / √(a ^ 2 + b ^ 2)) := by
  have hn : !₂[a, b] ≠ 0 := by
    intro h
    have h0 := congrArg (· 0) h
    have h1 := congrArg (· 1) h
    simp at h0 h1
    rcases hab with hab | hab <;> contradiction
  have hs : {X : EuclideanSpace ℝ (Fin 2) | a * X 0 + b * X 1 + c = 0} = {X | inner ℝ X !₂[a, b] = -c} := by
    ext X
    simp only [Set.mem_ofPred_eq, skalarni_2]
    constructor <;> intro h <;> linarith
  have h := razdalja_od_ravnine !₂[a, b] !₂[p₀, q₀] (-c) hn
  rw [skalarni_2, norma_2] at h
  rw [hs]
  convert h using 3
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

/-- Razdalja točke T(x₁, y₁, z₁) od ravnine ax + by + cz + d = 0, (a, b, c) ≠ 0.
obrazec: »d = \dfrac{|ax_1 + by_1 + cz_1 + d|}{\sqrt{a^2 + b^2 + c^2}}« -/
theorem razdalja_od_ravnine_3 (a b c d x₁ y₁ z₁ : ℝ) (hn : !₂[a, b, c] ≠ 0) :
    IsLeast (dist !₂[x₁, y₁, z₁] '' {X : EuclideanSpace ℝ (Fin 3) | a * X 0 + b * X 1 + c * X 2 + d = 0})
      (|a * x₁ + b * y₁ + c * z₁ + d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  have hs : {X : EuclideanSpace ℝ (Fin 3) | a * X 0 + b * X 1 + c * X 2 + d = 0} =
      {X | inner ℝ X !₂[a, b, c] = -d} := by
    ext X
    simp only [Set.mem_ofPred_eq, skalarni_3]
    constructor <;> intro h <;> linarith
  have h := razdalja_od_ravnine !₂[a, b, c] !₂[x₁, y₁, z₁] (-d) hn
  rw [skalarni_3, norma_3] at h
  rw [hs]
  convert h using 3
  simp

/-- Razdalja med vzporednima ravninama ax + by + cz + d₁ = 0 in ax + by + cz + d₂ = 0.
obrazec: »d = \dfrac{|d_1 - d_2|}{\sqrt{a^2 + b^2 + c^2}}« -/
theorem razdalja_vzporednih_ravnin (a b c d₁ d₂ : ℝ) (hn : !₂[a, b, c] ≠ 0) :
    IsLeast {r | ∃ X Y : EuclideanSpace ℝ (Fin 3), a * X 0 + b * X 1 + c * X 2 + d₁ = 0 ∧
      a * Y 0 + b * Y 1 + c * Y 2 + d₂ = 0 ∧ r = dist X Y} (|d₁ - d₂| / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  have h := razdalja_vzporednih !₂[a, b, c] (-d₁) (-d₂) hn
  rw [norma_3, show -d₁ - -d₂ = -(d₁ - d₂) by ring, abs_neg] at h
  convert h using 2
  ext r
  simp only [skalarni_3]
  constructor
  · rintro ⟨X, Y, hX, hY, rfl⟩
    exact ⟨X, Y, by linarith, by linarith, rfl⟩
  · rintro ⟨X, Y, hX, hY, rfl⟩
    exact ⟨X, Y, by linarith, by linarith, rfl⟩

/-! ## Parabola kot graf: teme in dotik s premico -/

/-- Kvadratna enačba z a ≠ 0 ima natanko eno rešitev natanko tedaj, ko je diskriminanta 0. -/
private lemma ena_resitev (a b c : ℝ) (ha : a ≠ 0) :
    (∃! x, a * x ^ 2 + b * x + c = 0) ↔ discrim a b c = 0 := by
  constructor
  · rintro ⟨x, hx, hu⟩
    have hD : discrim a b c = (2 * a * x + b) ^ 2 := discrim_eq_sq_of_quadratic_eq_zero (by linear_combination hx)
    by_contra hne
    have hpos : 0 < √(discrim a b c) := Real.sqrt_pos.2 (lt_of_le_of_ne (by rw [hD]; positivity) (Ne.symm hne))
    have hs : discrim a b c = √(discrim a b c) * √(discrim a b c) :=
      (Real.mul_self_sqrt (by rw [hD]; positivity)).symm
    set r := √(discrim a b c)
    have h2a : 2 * a ≠ 0 := mul_ne_zero two_ne_zero ha
    have h1 := hu ((-b + r) / (2 * a)) (by
      have := (quadratic_eq_zero_iff ha hs ((-b + r) / (2 * a))).2 (Or.inl rfl)
      linear_combination this)
    have h2 := hu ((-b - r) / (2 * a)) (by
      have := (quadratic_eq_zero_iff ha hs ((-b - r) / (2 * a))).2 (Or.inr rfl)
      linear_combination this)
    have h3 := congrArg (fun t => t * (2 * a)) (h1.trans h2.symm)
    rw [div_mul_cancel₀ _ h2a, div_mul_cancel₀ _ h2a] at h3
    linarith
  · intro hD
    refine ⟨-b / (2 * a), ?_, fun y hy => ?_⟩
    · linear_combination (quadratic_eq_zero_iff_of_discrim_eq_zero ha hD (-b / (2 * a))).2 rfl
    · exact (quadratic_eq_zero_iff_of_discrim_eq_zero ha hD y).1 (by linear_combination hy)

/-- Parabola y = ax² + bx + c (a ≠ 0) in premica y = kx + n: premica se parabole dotika (natanko ena skupna točka)
natanko tedaj, ko je D = (b − k)² − 4a(c − n) = 0; dotikališče ima absciso x₀ = −(b − k)/(2a).
obrazec: »D = (b - k)^2 - 4a(c - n)«
obrazec: »\text{tangenta: } D = 0«
obrazec: »D = 0:\ x_0 = -\dfrac{b - k}{2a}« -/
theorem dotik_parabole (a b c k n : ℝ) (ha : a ≠ 0) :
    ((∃! x, a * x ^ 2 + b * x + c = k * x + n) ↔ (b - k) ^ 2 - 4 * a * (c - n) = 0) ∧
    ((b - k) ^ 2 - 4 * a * (c - n) = 0 → ∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ x = -(b - k) / (2 * a)) := by
  have e : ∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ a * (x * x) + (b - k) * x + (c - n) = 0 :=
    fun x => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
  refine ⟨?_, fun hD x => ?_⟩
  · have e' : ∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ a * x ^ 2 + (b - k) * x + (c - n) = 0 :=
      fun x => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
    simp only [e']
    rw [ena_resitev _ _ _ ha, discrim]
  · rw [e, quadratic_eq_zero_iff_of_discrim_eq_zero ha (by rw [discrim]; linarith), neg_div]

/-- Premica y = kx + n se krožnice (x − p)² + (y − q)² = r² dotika (natanko ena skupna točka) natanko tedaj, ko je
(kp − q + n)² = r²(k² + 1).
obrazec: »(kp - q + n)^2 = r^2(k^2 + 1)« -/
theorem dotik_kroznice (k n p q r : ℝ) :
    (∃! x, (x - p) ^ 2 + (k * x + n - q) ^ 2 = r ^ 2) ↔ (k * p - q + n) ^ 2 = r ^ 2 * (k ^ 2 + 1) := by
  have e : ∀ x, (x - p) ^ 2 + (k * x + n - q) ^ 2 = r ^ 2 ↔
      (1 + k ^ 2) * x ^ 2 + (2 * k * (n - q) - 2 * p) * x + (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0 :=
    fun x => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
  simp only [e]
  rw [ena_resitev _ _ _ (by positivity), discrim]
  constructor <;> intro h <;> linarith

/-- Teme parabole y = ax² + bx + c ima absciso p = −b/(2a) in ordinato q = f(p): pri a > 0 je tam najmanjša, pri
a < 0 največja vrednost.
obrazec: »p = -\frac{b}{2a}«
obrazec: »q = f(p)« -/
theorem teme_parabole (a b c : ℝ) (ha : a ≠ 0) (x : ℝ) :
    (0 < a → a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c ≤ a * x ^ 2 + b * x + c) ∧
    (a < 0 → a * x ^ 2 + b * x + c ≤ a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := by
  have key : a * x ^ 2 + b * x + c - (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) =
      a * (x + b / (2 * a)) ^ 2 := by
    field_simp
    ring
  refine ⟨fun h => ?_, fun h => ?_⟩
  · nlinarith [mul_nonneg h.le (sq_nonneg (x + b / (2 * a)))]
  · nlinarith [mul_nonneg (neg_nonneg.2 h.le) (sq_nonneg (x + b / (2 * a)))]

/-! ## Stožnice -/

/-- Ključna zveza za elipso in hiperbolo: (u² + v² − 4a²)² = 4u²v² natanko tedaj, ko je u + v = 2a ali |u − v| = 2a. -/
private lemma vsota_ali_razlika (u v a : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (ha : 0 < a) :
    (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 = 4 * u ^ 2 * v ^ 2 ↔ u + v = 2 * a ∨ |u - v| = 2 * a := by
  have e : (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 - 4 * u ^ 2 * v ^ 2 =
      ((u + v) ^ 2 - (2 * a) ^ 2) * (|u - v| ^ 2 - (2 * a) ^ 2) := by
    rw [sq_abs]
    ring
  rw [← sub_eq_zero, e, mul_eq_zero, sub_eq_zero, sub_eq_zero, pow_left_inj₀ (by positivity) (by positivity) two_ne_zero,
    pow_left_inj₀ (abs_nonneg _) (by positivity) two_ne_zero]

private lemma kvadrat_do_gorisca (x y x₀ y₀ e : ℝ) :
    dist !₂[x, y] !₂[x₀ + e, y₀] ^ 2 = ((x - x₀) - e) ^ 2 + (y - y₀) ^ 2 := by
  rw [dist_comm, kvadrat_razdalje]
  ring

/-- Elipsa s središčem (x₀, y₀), polosema a ≥ b > 0 in goriščema (x₀ ± e, y₀), e ≥ 0, e² = a² − b²: množica točk z
vsoto razdalj do gorišč 2a je krivulja z enačbo.
obrazec: »\dfrac{(x - x_0)^2}{a^2} + \dfrac{(y - y_0)^2}{b^2} = 1« -/
theorem elipsa_premaknjena (x₀ y₀ a b e x y : ℝ) (hb : 0 < b) (he : 0 ≤ e) (hab : e ^ 2 = a ^ 2 - b ^ 2)
    (ha : 0 < a) :
    dist !₂[x, y] !₂[x₀ + -e, y₀] + dist !₂[x, y] !₂[x₀ + e, y₀] = 2 * a ↔
      (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 := by
  set u := dist !₂[x, y] !₂[x₀ + -e, y₀]
  set v := dist !₂[x, y] !₂[x₀ + e, y₀]
  have hu := kvadrat_do_gorisca x y x₀ y₀ (-e)
  have hv := kvadrat_do_gorisca x y x₀ y₀ e
  have hpoly : (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 - 4 * u ^ 2 * v ^ 2 =
      16 * (a ^ 2 * b ^ 2 - (x - x₀) ^ 2 * b ^ 2 - a ^ 2 * (y - y₀) ^ 2) := by
    rw [hu, hv]
    linear_combination 16 * ((x - x₀) ^ 2 - a ^ 2) * hab
  have heq : (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      a ^ 2 * b ^ 2 - (x - x₀) ^ 2 * b ^ 2 - a ^ 2 * (y - y₀) ^ 2 = 0 := by
    rw [div_add_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]
    constructor <;> intro h <;> linarith
  rw [heq]
  constructor
  · intro h
    have := (vsota_ali_razlika u v a dist_nonneg dist_nonneg ha).2 (Or.inl h)
    linarith
  · intro h
    rcases (vsota_ali_razlika u v a dist_nonneg dist_nonneg ha).1 (by linarith) with h1 | h1
    · exact h1
    · exfalso
      have hF : dist !₂[x₀ + -e, y₀] !₂[x₀ + e, y₀] = 2 * e := by
        rw [razdalja_tock, show (x₀ + e - (x₀ + -e)) ^ 2 + (y₀ - y₀) ^ 2 = (2 * e) ^ 2 by ring,
          Real.sqrt_sq (by linarith)]
      have h2 := abs_dist_sub_le !₂[x₀ + -e, y₀] !₂[x₀ + e, y₀] !₂[x, y]
      rw [dist_comm _ !₂[x, y], dist_comm _ !₂[x, y], hF] at h2
      nlinarith

/-- Zamenjava koordinat ohrani razdaljo v ravnini. -/
private lemma razdalja_zamenjava (x y p q : ℝ) : dist !₂[x, y] !₂[p, q] = dist !₂[y, x] !₂[q, p] := by
  rw [razdalja_tock, razdalja_tock, add_comm]

/-- Elipsa z navpično veliko osjo (b ≥ a > 0): središče (x₀, y₀), gorišči (x₀, y₀ ± e), e ≥ 0,
e² = b² − a²; množica točk z vsoto razdalj do gorišč 2b je ista krivulja (x − x₀)²/a² + (y − y₀)²/b² = 1. Skupaj z
`elipsa_premaknjena` (a ≥ b) zajame vse a, b > 0.
obrazec: »\dfrac{(x - x_0)^2}{a^2} + \dfrac{(y - y_0)^2}{b^2} = 1«
obrazec: »\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1« -/
theorem elipsa_navpicna (x₀ y₀ a b e x y : ℝ) (ha : 0 < a) (he : 0 ≤ e) (hab : e ^ 2 = b ^ 2 - a ^ 2) (hb : 0 < b) :
    dist !₂[x, y] !₂[x₀, y₀ + -e] + dist !₂[x, y] !₂[x₀, y₀ + e] = 2 * b ↔
      (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 := by
  rw [razdalja_zamenjava x y x₀, razdalja_zamenjava x y x₀, elipsa_premaknjena y₀ x₀ b a e y x ha he hab hb]
  constructor <;> intro h <;> linarith

/-- Elipsa s središčem v izhodišču, polosema a ≥ b > 0 in goriščema (±e, 0), e = √(a² − b²) (linearna
ekscentričnost; v angleških nalogah c): množica točk z vsoto razdalj do gorišč 2a je krivulja z enačbo. Gorišči sta
s tem določeni: če ima ista krivulja gorišči (±f, 0), f ≥ 0, je f = √(a² − b²), f² = a² − b² in b² = a² − f².
obrazec: »\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1«
obrazec: »e = \sqrt{a^2 - b^2}«
obrazec: »e^2 = a^2 - b^2«
obrazec: »c^2 = a^2 - b^2«
obrazec: »b^2 = a^2 - c^2« -/
theorem elipsa (a b e x y : ℝ) (hb : 0 < b) (hba : b ≤ a) (he : e = √(a ^ 2 - b ^ 2)) :
    (dist !₂[x, y] !₂[-e, 0] + dist !₂[x, y] !₂[e, 0] = 2 * a ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) ∧
    ∀ f : ℝ, 0 ≤ f →
      (∀ x y : ℝ, dist !₂[x, y] !₂[-f, 0] + dist !₂[x, y] !₂[f, 0] = 2 * a ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) →
      f = √(a ^ 2 - b ^ 2) ∧ f ^ 2 = a ^ 2 - b ^ 2 ∧ b ^ 2 = a ^ 2 - f ^ 2 := by
  have he2 : e ^ 2 = a ^ 2 - b ^ 2 := by rw [he, Real.sq_sqrt (by nlinarith)]
  refine ⟨?_, fun f hf hloc => ?_⟩
  · have h := elipsa_premaknjena 0 0 a b e x y hb (by rw [he]; positivity) he2 (by linarith)
    simp only [zero_add, sub_zero] at h
    exact h
  · have hpt := (hloc 0 b).2 (by field_simp; ring)
    have h1 := kvadrat_do_gorisca 0 b 0 0 (-f)
    have h2 := kvadrat_do_gorisca 0 b 0 0 f
    simp only [zero_add] at h1 h2
    set u := dist !₂[(0 : ℝ), b] !₂[-f, 0]
    set v := dist !₂[(0 : ℝ), b] !₂[f, 0]
    have hu0 : 0 ≤ u := dist_nonneg
    have hv0 : 0 ≤ v := dist_nonneg
    have huv : u = v := by nlinarith
    have hua : u = a := by linarith
    have hf2 : f ^ 2 = a ^ 2 - b ^ 2 := by rw [← hua]; nlinarith
    refine ⟨?_, hf2, by linarith⟩
    rw [← hf2, Real.sqrt_sq hf]

/-- Numerična ekscentričnost ε = e/a: b² = a²(1 − ε²) pri elipsi (e² = a² − b²) in b²/a² = ε² − 1 pri hiperboli
(e² = a² + b²).
obrazec: »b^2 = a^2(1 - e^2)«
obrazec: »\frac{b^2}{a^2} = e^2 - 1« -/
theorem numericna_ekscentricnost (a b e : ℝ) (ha : a ≠ 0) :
    (e ^ 2 = a ^ 2 - b ^ 2 → b ^ 2 = a ^ 2 * (1 - (e / a) ^ 2)) ∧
    (e ^ 2 = a ^ 2 + b ^ 2 → b ^ 2 / a ^ 2 = (e / a) ^ 2 - 1) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · field_simp
    linarith
  · field_simp
    linarith

/-- Latus rectum elipse: tetiva skozi gorišče (e, 0), pravokotna na veliko os, ima krajišči (e, ±b²/a) in dolžino 2b²/a.
obrazec: »\text{LR} = \frac{2b^2}{a}« -/
theorem latus_rectum_elipse (a b e : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : e ^ 2 = a ^ 2 - b ^ 2) :
    {y : ℝ | e ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1} = {b ^ 2 / a, -(b ^ 2 / a)} ∧
    dist !₂[e, b ^ 2 / a] !₂[e, -(b ^ 2 / a)] = 2 * b ^ 2 / a := by
  constructor
  · ext y
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    have hy : e ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ (y - b ^ 2 / a) * (y + b ^ 2 / a) = 0 := by
      rw [hab]
      constructor <;> intro h
      · field_simp at h ⊢
        linarith
      · field_simp at h ⊢
        linarith
    rw [hy, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · rw [(razdalja_vzporedno_z_osjo e 0 (b ^ 2 / a) (-(b ^ 2 / a)) 0 0).1, abs_of_neg (by
      have : 0 < b ^ 2 / a := by positivity
      linarith)]
    ring

/-- Hiperbola s središčem v izhodišču, a, b > 0, gorišči (±e, 0), e ≥ 0, e² = a² + b²: množica točk z absolutno
razliko razdalj do gorišč 2a je krivulja z enačbo.
obrazec: »\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1« -/
theorem hiperbola (a b e x y : ℝ) (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (hab : e ^ 2 = a ^ 2 + b ^ 2) :
    |dist !₂[x, y] !₂[0 + -e, 0] - dist !₂[x, y] !₂[0 + e, 0]| = 2 * a ↔ x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 := by
  set u := dist !₂[x, y] !₂[0 + -e, 0]
  set v := dist !₂[x, y] !₂[0 + e, 0]
  have hu := kvadrat_do_gorisca x y 0 0 (-e)
  have hv := kvadrat_do_gorisca x y 0 0 e
  have hpoly : (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 - 4 * u ^ 2 * v ^ 2 =
      16 * (x ^ 2 * b ^ 2 - a ^ 2 * y ^ 2 - a ^ 2 * b ^ 2) := by
    rw [hu, hv]
    linear_combination 16 * (x ^ 2 - a ^ 2) * hab
  have heq : x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ x ^ 2 * b ^ 2 - a ^ 2 * y ^ 2 - a ^ 2 * b ^ 2 = 0 := by
    rw [div_sub_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]
    constructor <;> intro h <;> linarith
  rw [heq]
  constructor
  · intro h
    have := (vsota_ali_razlika u v a dist_nonneg dist_nonneg ha).2 (Or.inr h)
    linarith
  · intro h
    rcases (vsota_ali_razlika u v a dist_nonneg dist_nonneg ha).1 (by linarith) with h1 | h1
    · exfalso
      have hF : dist !₂[0 + -e, (0 : ℝ)] !₂[0 + e, 0] = 2 * e := by
        rw [razdalja_tock, show (0 + e - (0 + -e)) ^ 2 + ((0 : ℝ) - 0) ^ 2 = (2 * e) ^ 2 by ring,
          Real.sqrt_sq (by linarith)]
      have h2 := dist_triangle !₂[0 + -e, (0 : ℝ)] !₂[x, y] !₂[0 + e, 0]
      rw [dist_comm _ !₂[x, y], hF] at h2
      nlinarith
    · exact h1

/-- Gorišči hiperbole sta z enačbo določeni: če je x²/a² − y²/b² = 1 natanko množica točk z |d₁ − d₂| = 2a do
točk (±f, 0), je f² = a² + b² (preizkus v točki (a√2, b) krivulje).
obrazec: »e^2 = a^2 + b^2« -/
theorem hiperbola_gorisci (a b f : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hloc : ∀ x y : ℝ, |dist !₂[x, y] !₂[0 + -f, 0] - dist !₂[x, y] !₂[0 + f, 0]| = 2 * a ↔
      x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1) : f ^ 2 = a ^ 2 + b ^ 2 := by
  have hs2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hpt := (hloc (a * √2) b).2 (by
    rw [mul_pow, hs2]
    field_simp
    ring)
  have hu := kvadrat_do_gorisca (a * √2) b 0 0 (-f)
  have hv := kvadrat_do_gorisca (a * √2) b 0 0 f
  set u := dist !₂[a * √2, b] !₂[0 + -f, 0]
  set v := dist !₂[a * √2, b] !₂[0 + f, 0]
  have hsq : (u - v) ^ 2 = (2 * a) ^ 2 := by rw [← sq_abs, hpt]
  have key : (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 - 4 * u ^ 2 * v ^ 2 = 0 := by
    have : u ^ 2 + v ^ 2 - 4 * a ^ 2 = 2 * u * v := by linear_combination hsq
    rw [this]
    ring
  have hpoly : (u ^ 2 + v ^ 2 - 4 * a ^ 2) ^ 2 - 4 * u ^ 2 * v ^ 2 = 16 * a ^ 2 * (f ^ 2 - a ^ 2 - b ^ 2) := by
    rw [hu, hv]
    linear_combination (16 * a ^ 2 * f ^ 2 - 16 * a ^ 4) * hs2
  have h16 : 16 * a ^ 2 * (f ^ 2 - a ^ 2 - b ^ 2) = 0 := by rw [← hpoly, key]
  have ha2 : 16 * a ^ 2 ≠ 0 := by positivity
  have := (mul_eq_zero.1 h16).resolve_left ha2
  linarith

/-- Asimptoti hiperbole x²/a² − y²/b² = 1: točke (x, ±(b/a)√(x² − a²)) pri |x| ≥ a ležijo na hiperboli; na desni veji
(x → +∞) se polovici približujeta premicama y = ±(b/a)x, na levi veji (x → −∞) premicama y = ∓(b/a)x.
obrazec: »y = \pm\dfrac{b}{a}x«
obrazec: »y = \pm \frac{b}{a}x« -/
theorem asimptoti_hiperbole (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (∀ x, a ≤ |x| → x ^ 2 / a ^ 2 - (b / a * √(x ^ 2 - a ^ 2)) ^ 2 / b ^ 2 = 1 ∧
      x ^ 2 / a ^ 2 - (-(b / a) * √(x ^ 2 - a ^ 2)) ^ 2 / b ^ 2 = 1) ∧
    Tendsto (fun x => b / a * √(x ^ 2 - a ^ 2) - b / a * x) atTop (𝓝 0) ∧
    Tendsto (fun x => -(b / a) * √(x ^ 2 - a ^ 2) - -(b / a) * x) atTop (𝓝 0) ∧
    Tendsto (fun x => b / a * √(x ^ 2 - a ^ 2) - -(b / a) * x) atBot (𝓝 0) ∧
    Tendsto (fun x => -(b / a) * √(x ^ 2 - a ^ 2) - b / a * x) atBot (𝓝 0) := by
  have hlim : Tendsto (fun x => x - √(x ^ 2 - a ^ 2)) atTop (𝓝 0) := by
    have hup : Tendsto (fun x : ℝ => a ^ 2 / x) atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
    · filter_upwards [eventually_ge_atTop a] with x hx
      have hs : √(x ^ 2 - a ^ 2) ≤ x := Real.sqrt_le_iff.2 ⟨by linarith, by nlinarith⟩
      linarith
    · filter_upwards [eventually_ge_atTop a] with x hx
      have hx0 : 0 < x := by linarith
      have hs0 := Real.sqrt_nonneg (x ^ 2 - a ^ 2)
      have hs2 := Real.sq_sqrt (show 0 ≤ x ^ 2 - a ^ 2 by nlinarith)
      rw [le_div_iff₀ hx0]
      nlinarith
  have hlim' : Tendsto (fun x => -x - √(x ^ 2 - a ^ 2)) atBot (𝓝 0) := by
    have := hlim.comp tendsto_neg_atBot_atTop
    refine this.congr fun x => ?_
    simp
  refine ⟨fun x hx => ?_, ?_, ?_, ?_, ?_⟩
  · have hs2 := Real.sq_sqrt (show 0 ≤ x ^ 2 - a ^ 2 by nlinarith [sq_abs x, abs_nonneg x])
    constructor <;> (rw [mul_pow, hs2]; field_simp; ring)
  · have := hlim.const_mul (-(b / a))
    rw [mul_zero] at this
    refine this.congr fun x => ?_
    ring
  · have := hlim.const_mul (b / a)
    rw [mul_zero] at this
    refine this.congr fun x => ?_
    ring
  · have := hlim'.const_mul (-(b / a))
    rw [mul_zero] at this
    refine this.congr fun x => ?_
    ring
  · have := hlim'.const_mul (b / a)
    rw [mul_zero] at this
    refine this.congr fun x => ?_
    ring

/-- Parabola z vodoravno osjo: točke z enako razdaljo do gorišča (x₀ + p/2, y₀) in vodnice x = x₀ − p/2. -/
private lemma parabola_vodoravna (x₀ y₀ p x y : ℝ) :
    dist !₂[x, y] !₂[x₀ + p / 2, y₀] = |x - (x₀ - p / 2)| ↔ (y - y₀) ^ 2 = 2 * p * (x - x₀) := by
  rw [dist_comm, razdalja_tock, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (by positivity)]
  constructor <;> intro h <;> linarith

/-- Parabola z navpično osjo: gorišče (x₀, y₀ + p/2), vodnica y = y₀ − p/2. -/
private lemma parabola_navpicna (x₀ y₀ p x y : ℝ) :
    dist !₂[x, y] !₂[x₀, y₀ + p / 2] = |y - (y₀ - p / 2)| ↔ (x - x₀) ^ 2 = 2 * p * (y - y₀) := by
  rw [dist_comm, razdalja_tock, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (by positivity)]
  constructor <;> intro h <;> linarith

/-- Parabola y² = 2px je množica točk, enako oddaljenih od gorišča F(p/2, 0) in vodnice x = −p/2.
obrazec: »y^2 = 2px«
obrazec: »F\left(\dfrac{p}{2}, 0\right),\ x = -\dfrac{p}{2}« -/
theorem parabola (p x y : ℝ) : dist !₂[x, y] !₂[p / 2, 0] = |x - -(p / 2)| ↔ y ^ 2 = 2 * p * x := by
  have h := parabola_vodoravna 0 0 p x y
  simp only [zero_add, zero_sub, sub_zero] at h
  exact h

/-- Premaknjena parabola z vodoravno osjo in temenom (x₀, y₀).
obrazec: »(y - y_0)^2 = 2p(x - x_0)«
obrazec: »F\left(x_0 + \frac{p}{2}, y_0\right),\ x = x_0 - \frac{p}{2}« -/
theorem parabola_premaknjena (x₀ y₀ p x y : ℝ) :
    dist !₂[x, y] !₂[x₀ + p / 2, y₀] = |x - (x₀ - p / 2)| ↔ (y - y₀) ^ 2 = 2 * p * (x - x₀) :=
  parabola_vodoravna x₀ y₀ p x y

/-- Premaknjena parabola z navpično osjo in temenom (x₀, y₀).
obrazec: »(x - x_0)^2 = 2p(y - y_0)«
obrazec: »F\left(x_0, y_0 + \frac{p}{2}\right),\ y = y_0 - \frac{p}{2}« -/
theorem parabola_navpicna_premaknjena (x₀ y₀ p x y : ℝ) :
    dist !₂[x, y] !₂[x₀, y₀ + p / 2] = |y - (y₀ - p / 2)| ↔ (x - x₀) ^ 2 = 2 * p * (y - y₀) :=
  parabola_navpicna x₀ y₀ p x y

private lemma lr_mnozica (a : ℝ) : {y : ℝ | y ^ 2 = 4 * a * a} = {2 * a, -(2 * a)} := by
  ext y
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · intro h
    have : (y - 2 * a) * (y + 2 * a) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> ring

private lemma lr_dolzina (a c : ℝ) (ha : 0 < a) : dist !₂[c, 2 * a] !₂[c, -(2 * a)] = 4 * a := by
  rw [(razdalja_vzporedno_z_osjo c 0 (2 * a) (-(2 * a)) 0 0).1, abs_of_neg (by linarith)]
  ring

/-- Parabola y² = 4ax, a > 0: gorišče S(a, 0), vodnica x = −a; tetiva skozi gorišče, pravokotna na os, ima
krajišči (a, ±2a) in dolžino 4a; razdalja točke P parabole do gorišča je x_P + a.
obrazec: »y^2 = 4ax:\ S(a, 0),\ x = -a,\ \text{LR} = 4a«
obrazec: »y^2 = 4ax:\ S(a, 0),\ \text{LR} = 4a«
obrazec: »PS = x_P + a« -/
theorem parabola_4ax (a x y : ℝ) (ha : 0 < a) :
    (dist !₂[x, y] !₂[a, 0] = |x - -a| ↔ y ^ 2 = 4 * a * x) ∧
    {y : ℝ | y ^ 2 = 4 * a * a} = {2 * a, -(2 * a)} ∧ dist !₂[a, 2 * a] !₂[a, -(2 * a)] = 4 * a ∧
    (y ^ 2 = 4 * a * x → dist !₂[x, y] !₂[a, 0] = x + a) := by
  have h := parabola (2 * a) x y
  rw [show 2 * a / 2 = a by ring, show 2 * (2 * a) * x = 4 * a * x by ring] at h
  refine ⟨h, lr_mnozica a, lr_dolzina a a ha, fun hp => ?_⟩
  rw [h.2 hp, abs_of_nonneg (by nlinarith [sq_nonneg y]), sub_neg_eq_add]

/-- Parabola x² = 4ay, a > 0: gorišče S(0, a), vodnica y = −a, LR = 4a; razdalja točke P do gorišča je y_P + a.
obrazec: »x^2 = 4ay:\ S(0, a),\ y = -a,\ \text{LR} = 4a«
obrazec: »x^2 = 4ay:\ S(0, a),\ \text{LR} = 4a«
obrazec: »PS = y_P + a« -/
theorem parabola_4ay (a x y : ℝ) (ha : 0 < a) :
    (dist !₂[x, y] !₂[0, a] = |y - -a| ↔ x ^ 2 = 4 * a * y) ∧
    {x : ℝ | x ^ 2 = 4 * a * a} = {2 * a, -(2 * a)} ∧ dist !₂[2 * a, a] !₂[-(2 * a), a] = 4 * a ∧
    (x ^ 2 = 4 * a * y → dist !₂[x, y] !₂[0, a] = y + a) := by
  have h := parabola_navpicna 0 0 (2 * a) x y
  simp only [zero_add, zero_sub, sub_zero] at h
  rw [show 2 * a / 2 = a by ring, show 2 * (2 * a) * y = 4 * a * y by ring] at h
  refine ⟨h, lr_mnozica a, ?_, fun hp => ?_⟩
  · rw [(razdalja_vzporedno_z_osjo 0 a 0 0 (2 * a) (-(2 * a))).2, abs_of_neg (by linarith)]
    ring
  · rw [h.2 hp, abs_of_nonneg (by nlinarith [sq_nonneg x]), sub_neg_eq_add]

/-- Parabola y² = −4ax, a > 0: gorišče S(−a, 0), vodnica x = a, LR = 4a.
obrazec: »y^2 = -4ax:\ S(-a, 0),\ x = a,\ \text{LR} = 4a« -/
theorem parabola_minus_4ax (a x y : ℝ) (ha : 0 < a) :
    (dist !₂[x, y] !₂[-a, 0] = |x - a| ↔ y ^ 2 = -4 * a * x) ∧
    {y : ℝ | y ^ 2 = 4 * a * a} = {2 * a, -(2 * a)} ∧ dist !₂[-a, 2 * a] !₂[-a, -(2 * a)] = 4 * a := by
  have h := parabola (-2 * a) x y
  rw [show -2 * a / 2 = -a by ring, show 2 * (-2 * a) * x = -4 * a * x by ring, neg_neg] at h
  exact ⟨h, lr_mnozica a, lr_dolzina a (-a) ha⟩

/-- Parabola x² = −4ay, a > 0: gorišče S(0, −a), vodnica y = a, LR = 4a.
obrazec: »x^2 = -4ay:\ S(0, -a),\ y = a,\ \text{LR} = 4a« -/
theorem parabola_minus_4ay (a x y : ℝ) (ha : 0 < a) :
    (dist !₂[x, y] !₂[0, -a] = |y - a| ↔ x ^ 2 = -4 * a * y) ∧
    {x : ℝ | x ^ 2 = 4 * a * a} = {2 * a, -(2 * a)} ∧ dist !₂[2 * a, -a] !₂[-(2 * a), -a] = 4 * a := by
  have h := parabola_navpicna 0 0 (-2 * a) x y
  simp only [zero_add, zero_sub, sub_zero] at h
  rw [show -2 * a / 2 = -a by ring, show 2 * (-2 * a) * y = -4 * a * y by ring, neg_neg] at h
  refine ⟨h, lr_mnozica a, ?_⟩
  rw [(razdalja_vzporedno_z_osjo 0 (-a) 0 0 (2 * a) (-(2 * a))).2, abs_of_neg (by linarith)]
  ring

/-- Tangenta na premaknjeno elipso v točki (x₁, y₁) elipse: točka leži na premici in je njena edina skupna točka z
elipso.
obrazec: »\dfrac{(x_1 - x_0)(x - x_0)}{a^2} + \dfrac{(y_1 - y_0)(y - y_0)}{b^2} = 1« -/
theorem tangenta_elipse (a b x₀ y₀ x₁ y₁ : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h₁ : (x₁ - x₀) ^ 2 / a ^ 2 + (y₁ - y₀) ^ 2 / b ^ 2 = 1) :
    ((x₁ - x₀) * (x₁ - x₀) / a ^ 2 + (y₁ - y₀) * (y₁ - y₀) / b ^ 2 = 1) ∧
    ∀ x y, (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 →
      (x₁ - x₀) * (x - x₀) / a ^ 2 + (y₁ - y₀) * (y - y₀) / b ^ 2 = 1 → x = x₁ ∧ y = y₁ := by
  refine ⟨by rw [← sq, ← sq]; exact h₁, fun x y h hL => ?_⟩
  have h0 : (x - x₁) ^ 2 / a ^ 2 + (y - y₁) ^ 2 / b ^ 2 = 0 := by linear_combination h + h₁ - 2 * hL
  have hx := div_nonneg (sq_nonneg (x - x₁)) (sq_nonneg a)
  have hy := div_nonneg (sq_nonneg (y - y₁)) (sq_nonneg b)
  have hx0 : (x - x₁) ^ 2 / a ^ 2 = 0 := by linarith
  have hy0 : (y - y₁) ^ 2 / b ^ 2 = 0 := by linarith
  rw [div_eq_zero_iff, pow_eq_zero_iff two_ne_zero] at hx0 hy0
  rcases hx0 with hx0 | hx0
  · rcases hy0 with hy0 | hy0
    · exact ⟨by linarith, by linarith⟩
    · exact absurd hy0 (by positivity)
  · exact absurd hx0 (by positivity)

/-- Tangenta na premaknjeno parabolo (y − y₀)² = 2p(x − x₀), p ≠ 0, v točki (x₁, y₁) parabole: točka leži na premici,
ki ni vzporedna osi (koeficient pri x je p ≠ 0), in je njena edina skupna točka s parabolo.
obrazec: »(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)« -/
theorem tangenta_parabole (p x₀ y₀ x₁ y₁ : ℝ) (hp : p ≠ 0) (h₁ : (y₁ - y₀) ^ 2 = 2 * p * (x₁ - x₀)) :
    ((y₁ - y₀) * (y₁ - y₀) = p * ((x₁ - x₀) + (x₁ - x₀))) ∧
    ∀ x y, (y - y₀) ^ 2 = 2 * p * (x - x₀) → (y₁ - y₀) * (y - y₀) = p * ((x - x₀) + (x₁ - x₀)) →
      x = x₁ ∧ y = y₁ := by
  refine ⟨by linear_combination h₁, fun x y h hL => ?_⟩
  have hy : (y - y₁) ^ 2 = 0 := by linear_combination h + h₁ - 2 * hL
  have hy' : y = y₁ := by linarith [pow_eq_zero_iff (n := 2) two_ne_zero |>.1 hy]
  subst hy'
  have : 2 * p * (x - x₁) = 0 := by linear_combination h₁ - h
  rcases mul_eq_zero.1 this with h2 | h2
  · exact absurd h2 (mul_ne_zero two_ne_zero hp)
  · exact ⟨by linarith, rfl⟩

/-! ## Primeri: predpostavke izrekov so izpolnljive -/

example := (dve_zrcaljenji 1 3 0 5 2 5 4 5).1 ((zrcaljenje_x_a 1 0 5 2 5).2 ⟨by norm_num, rfl⟩)
  ((zrcaljenje_x_a 3 2 5 4 5).2 ⟨by norm_num, rfl⟩)
example := (dve_zrcaljenji 1 3 5 0 5 2 5 4).2 ((zrcaljenje_y_a 1 5 0 5 2).2 ⟨rfl, by norm_num⟩)
  ((zrcaljenje_y_a 3 5 2 5 4).2 ⟨rfl, by norm_num⟩)
example := kroznica_splosna 1 2 5 4 6 (by norm_num)
example := odsekovna_oblika 2 3 1 (3 / 2) (by norm_num) (by norm_num)
example := razdalja_od_ravnine (!₂[(1 : ℝ), 0]) (!₂[3, 4]) 1 (by
  intro h
  have := congrArg (· 0) h
  simp at this)
example := razdalja_vzporednih (!₂[(1 : ℝ), 0]) 1 2 (by
  intro h
  have := congrArg (· 0) h
  simp at this)
example := razdalja_od_premice 3 4 5 1 1 (Or.inl (by norm_num))
example := razdalja_od_premice 0 4 5 1 1 (Or.inr (by norm_num))
example := razdalja_od_ravnine_3 1 2 2 3 1 1 1 (by
  intro h
  have := congrArg (· 0) h
  simp at this)
example := razdalja_vzporednih_ravnin 1 2 2 3 5 (by
  intro h
  have := congrArg (· 0) h
  simp at this)
example := dotik_parabole 1 0 0 2 (-1) one_ne_zero
example := (dotik_parabole 1 0 0 2 (-1) one_ne_zero).2 (by norm_num) 1
example := teme_parabole 1 2 3 one_ne_zero 0
example := (teme_parabole 1 2 3 one_ne_zero 0).1 one_pos
example := (teme_parabole (-1) 2 3 (by norm_num) 0).2 (by norm_num)
example := elipsa_premaknjena 1 2 5 4 3 6 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := elipsa_navpicna 1 2 4 5 3 1 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
private lemma e_5_4 : (3 : ℝ) = √(5 ^ 2 - 4 ^ 2) := by
  rw [show (5 : ℝ) ^ 2 - 4 ^ 2 = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := elipsa 5 4 3 5 0 (by norm_num) (by norm_num) e_5_4
example := (elipsa 5 4 3 0 0 (by norm_num) (by norm_num) e_5_4).2 3 (by norm_num)
  (fun x y => (elipsa 5 4 3 x y (by norm_num) (by norm_num) e_5_4).1)
example := (numericna_ekscentricnost 5 4 3 (by norm_num)).1 (by norm_num)
example := (numericna_ekscentricnost 3 4 5 (by norm_num)).2 (by norm_num)
example := latus_rectum_elipse 5 4 3 (by norm_num) (by norm_num) (by norm_num)
example := hiperbola 3 4 5 3 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := hiperbola_gorisci 3 4 5 (by norm_num) (by norm_num)
  (fun x y => hiperbola 3 4 5 x y (by norm_num) (by norm_num) (by norm_num) (by norm_num))
example := asimptoti_hiperbole 3 4 (by norm_num) (by norm_num)
example := (asimptoti_hiperbole 3 4 (by norm_num) (by norm_num)).1 5 (by norm_num)
example := (asimptoti_hiperbole 3 4 (by norm_num) (by norm_num)).1 (-5) (by norm_num)
example := parabola_4ax 1 1 2 one_pos
example := (parabola_4ax 1 1 2 one_pos).2.2.2 (by norm_num)
example := parabola_4ay 1 2 1 one_pos
example := (parabola_4ay 1 2 1 one_pos).2.2.2 (by norm_num)
example := parabola_minus_4ax 1 (-1) 2 one_pos
example := parabola_minus_4ay 1 2 (-1) one_pos
example := tangenta_elipse 5 4 0 0 5 0 (by norm_num) (by norm_num) (by norm_num)
example := (tangenta_elipse 5 4 0 0 5 0 (by norm_num) (by norm_num) (by norm_num)).2 5 0 (by norm_num) (by norm_num)
example := tangenta_parabole 1 0 0 2 2 one_ne_zero (by norm_num)
example := (tangenta_parabole 1 0 0 2 2 one_ne_zero (by norm_num)).2 2 2 (by norm_num) (by norm_num)

end Evklid.Generatorji.Obrazci6
