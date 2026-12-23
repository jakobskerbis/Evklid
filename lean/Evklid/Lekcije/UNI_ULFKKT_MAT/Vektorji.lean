/-
vir: content/lessons/UNI-ULFKKT-MAT/vektorji.md
sha256: c0d576195d1657ecdbaf15c414407e16f463a5ed4e1edc21dd17fca484dbb04c
Model: vektor (in točka) je trojica koordinat `V = ℝ × ℝ × ℝ` s seštevanjem in množenjem s skalarjem po komponentah; `sk` je koordinatni
skalarni produkt, `vek` koordinatni vektorski produkt, `mes a b c = (a × b) · c`, `dol a = √(a · a)` dolžina. Kot φ med neničelnima vektorjema določa
kosinusni izrek: `Kot a b φ` pomeni φ ∈ [0, π] in |a − b|² = |a|² + |b|² − 2|a||b| cos φ (tak φ je natanko eden). Ploščina paralelograma je
osnovnica krat višina |a| · (|b| sin φ), prostornina paralelepipeda ploščina osnovne ploskve krat višina |c||cos ψ|; trikotnik je polovica, tetraeder
šestina. Trojica je desnosučna, kadar je mešani produkt pozitiven. Razdalja je najmanjša razdalja med točkama množic (`IsLeast`). Stopinje so
π/180, enote (pm, cm, D, g) so izpuščene; približki so dokazani z mejami, N_A = 6,022 · 10²³. Vektorji v ℝⁿ so `EuclideanSpace ℝ (Fin n)`. Družina mrežnih ravnin (hkl) so ravnine hx + ky + lz = m a, m ∈ ℤ.
Ni v Leanu: kosinusni izrek sam (v modelu določa kot, zato koordinatni zapis sledi iz njega kot v lekciji), ujemanje formule s pravilom desne roke kot fizično dejstvo, ploščine in prostornine kot mere (vzete so elementarne formule), fizikalne
količine in izmerjene vrednosti (dipolni moment vode, gostota NaCl, uklonski vrh), risba in napotki.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.Vektorji

local notation "π" => Real.pi

/-- Vektor ali točka: trojica koordinat. -/
abbrev V : Type := ℝ × ℝ × ℝ

/-- Skalarni produkt v koordinatah. -/
def sk (a b : V) : ℝ := a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2

/-- Vektorski produkt v koordinatah. -/
def vek (a b : V) : V := (a.2.1 * b.2.2 - a.2.2 * b.2.1, a.2.2 * b.1 - a.1 * b.2.2, a.1 * b.2.1 - a.2.1 * b.1)

/-- Dolžina vektorja. -/
noncomputable def dol (a : V) : ℝ := √(sk a a)

/-- Mešani produkt (a × b) · c. -/
def mes (a b c : V) : ℝ := sk (vek a b) c

/-- φ ∈ [0, π] je kot med a in b (kosinusni izrek). -/
def Kot (a b : V) (φ : ℝ) : Prop := φ ∈ Set.Icc 0 π ∧ dol (a - b) ^ 2 = dol a ^ 2 + dol b ^ 2 - 2 * dol a * dol b * Real.cos φ

local macro "rz" : tactic => `(tactic| (simp only [mes, sk, vek, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst,
  Prod.smul_snd, smul_eq_mul, Prod.fst_neg, Prod.snd_neg, Prod.fst_zero, Prod.snd_zero]; ring))

/-- pomozno -/
theorem vx {a b : V} (h1 : a.1 = b.1) (h2 : a.2.1 = b.2.1) (h3 : a.2.2 = b.2.2) : a = b := Prod.ext h1 (Prod.ext h2 h3)

/-- pomozno -/
theorem skn (a : V) : 0 ≤ sk a a := by unfold sk; nlinarith [mul_self_nonneg a.1, mul_self_nonneg a.2.1, mul_self_nonneg a.2.2]

/-- pomozno -/
theorem d2 (a : V) : dol a ^ 2 = sk a a := Real.sq_sqrt (skn a)

/-- pomozno -/
theorem dn (a : V) : 0 ≤ dol a := Real.sqrt_nonneg _

/-- pomozno -/
theorem sk0 (a : V) : sk a a = 0 ↔ a = 0 := by
  constructor
  · intro h
    unfold sk at h
    have h1 := mul_self_nonneg a.1
    have h2 := mul_self_nonneg a.2.1
    have h3 := mul_self_nonneg a.2.2
    exact vx (mul_self_eq_zero.mp (by linarith)) (mul_self_eq_zero.mp (by linarith)) (mul_self_eq_zero.mp (by linarith))
  · rintro rfl; simp [sk]

/-- pomozno -/
theorem skp {a : V} (h : a ≠ 0) : 0 < sk a a := lt_of_le_of_ne (skn a) fun e => h ((sk0 a).mp e.symm)

/-- pomozno -/
theorem dp {a : V} (h : a ≠ 0) : 0 < dol a := Real.sqrt_pos.mpr (skp h)

/-- pomozno -/
theorem d0 (a : V) : dol a = 0 ↔ a = 0 := by
  rw [← sk0, ← d2]; exact (pow_eq_zero_iff two_ne_zero).symm

/-- pomozno -/
theorem dv {a : V} {c : ℝ} (hc : 0 ≤ c) (h : sk a a = c ^ 2) : dol a = c := by unfold dol; rw [h, Real.sqrt_sq hc]

/-- pomozno -/
theorem dsm (t : ℝ) (a : V) : dol (t • a) = |t| * dol a := by
  refine dv (by have := dn a; positivity) ?_
  rw [mul_pow, sq_abs, d2]; rz

/-- pomozno -/
theorem koss (a b : V) : dol (a - b) ^ 2 = dol a ^ 2 + dol b ^ 2 - 2 * sk a b := by rw [d2, d2, d2]; rz

/-- pomozno -/
theorem lag (a b : V) : dol (vek a b) ^ 2 = dol a ^ 2 * dol b ^ 2 - sk a b ^ 2 := by rw [d2, d2, d2]; rz

/-- pomozno -/
theorem cs (a b : V) : |sk a b| ≤ dol a * dol b := by
  refine abs_le_of_sq_le_sq ?_ (mul_nonneg (dn a) (dn b))
  rw [mul_pow]; nlinarith [lag a b, sq_nonneg (dol (vek a b))]

/-- pomozno -/
theorem kotsk (a b : V) (φ : ℝ) : Kot a b φ ↔ φ ∈ Set.Icc 0 π ∧ dol a * dol b * Real.cos φ = sk a b := by
  unfold Kot; rw [koss]
  refine and_congr_right fun _ => ?_
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem kota {a b : V} (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) : Kot a b φ ↔ φ = Real.arccos (sk a b / (dol a * dol b)) := by
  have h := mul_pos (dp ha) (dp hb)
  have h1 := abs_le.mp (cs a b)
  have e : dol a * dol b * Real.cos (Real.arccos (sk a b / (dol a * dol b))) = sk a b := by
    rw [Real.cos_arccos (by rw [le_div_iff₀ h]; linarith) (by rw [div_le_iff₀ h]; linarith), mul_div_assoc', mul_div_cancel_left₀ _ h.ne']
  rw [kotsk]
  constructor
  · rintro ⟨h2, h3⟩
    rw [← h3, mul_div_cancel_left₀ _ h.ne', Real.arccos_cos h2.1 h2.2]
  · rintro rfl; exact ⟨⟨Real.arccos_nonneg _, Real.arccos_le_pi _⟩, e⟩

/-- pomozno -/
theorem dvek {a b : V} {φ : ℝ} (h : Kot a b φ) : dol (vek a b) = dol a * dol b * Real.sin φ := by
  obtain ⟨h1, h2⟩ := (kotsk a b φ).mp h
  have hs := Real.sin_nonneg_of_nonneg_of_le_pi h1.1 h1.2
  refine (pow_left_inj₀ (dn _) (mul_nonneg (mul_nonneg (dn a) (dn b)) hs) two_ne_zero).mp ?_
  rw [lag, ← h2]; linear_combination (-(dol a ^ 2 * dol b ^ 2)) * Real.sin_sq_add_cos_sq φ

/-- pomozno -/
theorem vek0 {a b : V} (ha : a ≠ 0) : (∃ m : ℝ, b = m • a) ↔ vek a b = 0 := by
  constructor
  · rintro ⟨m, rfl⟩; apply vx <;> rz
  · intro h
    refine ⟨sk a b / sk a a, ?_⟩
    have hp := (skp ha).ne'
    have h1 : a.2.1 * b.2.2 - a.2.2 * b.2.1 = 0 := congrArg (fun v : V => v.1) h
    have h2 : a.2.2 * b.1 - a.1 * b.2.2 = 0 := congrArg (fun v : V => v.2.1) h
    have h3 : a.1 * b.2.1 - a.2.1 * b.1 = 0 := congrArg (fun v : V => v.2.2) h
    apply vx <;> simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [div_mul_eq_mul_div, eq_div_iff hp] <;> unfold sk
    · linear_combination a.2.2 * h2 - a.2.1 * h3
    · linear_combination a.1 * h3 - a.2.2 * h1
    · linear_combination a.2.1 * h1 - a.1 * h2

/-- pomozno -/
theorem dec {s t : V} (h : vek s t ≠ 0) (w : V) :
    ∃ α β : ℝ, w = α • s + β • t + (mes s t w / sk (vek s t) (vek s t)) • vek s t := by
  have hp := (skp h).ne'
  refine ⟨mes w t (vek s t) / sk (vek s t) (vek s t), mes s w (vek s t) / sk (vek s t) (vek s t), ?_⟩
  have k1 : w.1 * sk (vek s t) (vek s t) = mes w t (vek s t) * s.1 + mes s w (vek s t) * t.1 + mes s t w * (vek s t).1 := by rz
  have k2 : w.2.1 * sk (vek s t) (vek s t) = mes w t (vek s t) * s.2.1 + mes s w (vek s t) * t.2.1 + mes s t w * (vek s t).2.1 := by rz
  have k3 : w.2.2 * sk (vek s t) (vek s t) = mes w t (vek s t) * s.2.2 + mes s w (vek s t) * t.2.2 + mes s t w * (vek s t).2.2 := by rz
  generalize sk (vek s t) (vek s t) = N at *
  apply vx <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · field_simp; linarith
  · field_simp; linarith
  · field_simp; linarith

/-- Meje za arctan pri x ≥ 0.
pomozno -/
theorem atn {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 ≤ Real.arctan x ∧ Real.arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 := by
  have h1 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => Real.arctan x - (x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7))
      (1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7)) x := fun x => by
    have := (Real.hasDerivAt_arctan x).fun_sub ((((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub ((hasDerivAt_pow 7 x).div_const 7))
    simpa using this
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (x - x ^ 3 / 3 + x ^ 5 / 5) - Real.arctan x)
      ((1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2)) x := fun x => by
    have := (((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub (Real.hasDerivAt_arctan x)
    simpa using this
  have m1 := monotone_of_deriv_nonneg (fun x => (h1 x).differentiableAt) fun x => by
    rw [(h1 x).deriv, show 1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7) = x ^ 8 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have m2 := monotone_of_deriv_nonneg (fun x => (h2 x).differentiableAt) fun x => by
    rw [(h2 x).deriv, show (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2) = x ^ 6 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have h1 := m1 hx
  have h2 := m2 hx
  simp at h1 h2
  constructor <;> linarith

/-- pomozno -/
theorem stop (φ d e : ℝ) (h1 : (d - e) * Real.pi < 180 * φ) (h2 : 180 * φ < (d + e) * Real.pi) : |φ * (180 / Real.pi) - d| < e := by
  have : φ * (180 / Real.pi) = 180 * φ / Real.pi := by ring
  rw [this, abs_lt]
  constructor
  · have := (lt_div_iff₀ Real.pi_pos).mpr h1; linarith
  · have := (div_lt_iff₀ Real.pi_pos).mpr h2; linarith

/-- pomozno -/
theorem at1 {r : ℝ} (hr : 0 ≤ r) : Real.arctan r = π / 4 - Real.arctan ((1 - r) / (1 + r)) := by
  have h : 1 + r ≠ 0 := by positivity
  have h1 : r * ((1 - r) / (1 + r)) < 1 := by
    rw [mul_div_assoc', div_lt_one (by positivity)]; nlinarith
  have h2 : 1 - r * ((1 - r) / (1 + r)) ≠ 0 := by linarith
  rw [eq_sub_iff_add_eq, Real.arctan_add h1, ← Real.arctan_one]
  congr 1
  rw [div_eq_one_iff_eq h2]; field_simp; ring

/-- pomozno -/
theorem am {l u r₁ r₂ y : ℝ} (a1 : r₁ < y) (a2 : y < r₂) (h0 : 0 ≤ r₁) (h1 : l < r₁ - r₁ ^ 3 / 3 + r₁ ^ 5 / 5 - r₁ ^ 7 / 7)
    (h2 : r₂ - r₂ ^ 3 / 3 + r₂ ^ 5 / 5 < u) : l < Real.arctan y ∧ Real.arctan y < u :=
  ⟨(h1.trans_le (atn h0).1).trans (Real.arctan_strictMono a1),
    (Real.arctan_strictMono a2).trans ((atn (h0.trans (a1.trans a2).le)).2.trans_lt h2)⟩

/-- pomozno -/
theorem am1 {l u r₁ r₂ y : ℝ} (a1 : r₁ < y) (a2 : y < r₂) (h0 : 0 ≤ r₁ ∧ r₁ ≤ 1 ∧ r₂ ≤ 1)
    (h1 : l < 3.1415 / 4 - ((1 - r₁) / (1 + r₁) - ((1 - r₁) / (1 + r₁)) ^ 3 / 3 + ((1 - r₁) / (1 + r₁)) ^ 5 / 5))
    (h2 : 3.1416 / 4 - ((1 - r₂) / (1 + r₂) - ((1 - r₂) / (1 + r₂)) ^ 3 / 3 + ((1 - r₂) / (1 + r₂)) ^ 5 / 5 -
      ((1 - r₂) / (1 + r₂)) ^ 7 / 7) < u) : l < Real.arctan y ∧ Real.arctan y < u := by
  have b1 := Real.arctan_strictMono a1
  have b2 := Real.arctan_strictMono a2
  have p : 0 ≤ r₂ := h0.1.trans (a1.trans a2).le
  rw [at1 h0.1] at b1
  rw [at1 p] at b2
  have c1 := (atn (x := (1 - r₁) / (1 + r₁)) (div_nonneg (by linarith [h0.2.1]) (by linarith [h0.1]))).2
  have c2 := (atn (x := (1 - r₂) / (1 + r₂)) (div_nonneg (by linarith [h0.2.2]) (by linarith))).1
  constructor <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

/-! ## Vektorji v koordinatah in skalarni produkt -/

/-- Razstavitev po enotskih vektorjih, vektor med točkama, računanje po komponentah.
trditev: UNI-ULFKKT-MAT/vektorji#koordinate
besedilo: »zapišemo $\vec{a} = a_1\vec{i} + a_2\vec{j} + a_3\vec{k} = (a_1, a_2, a_3)$. Vektor od točke $A$ do točke $B$ je $\overrightarrow{AB} = (b_1 - a_1, b_2 - a_2, b_3 - a_3)$ (»konec minus začetek«). Seštevamo in množimo s skalarjem po komponentah.« -/
theorem koordinate (a₁ a₂ a₃ b₁ b₂ b₃ t : ℝ) : a₁ • ((1, 0, 0) : V) + a₂ • ((0, 1, 0) : V) + a₃ • ((0, 0, 1) : V) = (a₁, a₂, a₃) ∧
    (dol (1, 0, 0) = 1 ∧ dol (0, 1, 0) = 1 ∧ dol (0, 0, 1) = 1) ∧
    ((b₁, b₂, b₃) : V) - (a₁, a₂, a₃) = (b₁ - a₁, b₂ - a₂, b₃ - a₃) ∧ ((a₁, a₂, a₃) : V) + (b₁, b₂, b₃) = (a₁ + b₁, a₂ + b₂, a₃ + b₃) ∧
    t • ((a₁, a₂, a₃) : V) = (t * a₁, t * a₂, t * a₃) := by
  refine ⟨by apply vx <;> simp, ⟨?_, ?_, ?_⟩, rfl, rfl, rfl⟩ <;> exact dv zero_le_one (by simp [sk])

/-- Dolžina vektorja.
trditev: UNI-ULFKKT-MAT/vektorji#dolzina
besedilo: »$$|\vec{a}| = \sqrt{a_1^2 + a_2^2 + a_3^2}.$$« -/
theorem dolzina (a₁ a₂ a₃ : ℝ) : dol (a₁, a₂, a₃) = √(a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) := by
  unfold dol sk; congr 1; ring

/-- Enotski vektor a/|a|.
trditev: UNI-ULFKKT-MAT/vektorji#enotski
besedilo: »Vektor dolžine $1$ je **enotski**; iz neničelnega vektorja ga dobimo kot $\vec{a}/|\vec{a}|$.« -/
theorem enotski (a : V) (ha : a ≠ 0) : dol ((1 / dol a) • a) = 1 := by
  have h := dp ha
  rw [dsm, abs_of_pos (by positivity)]; field_simp

example := enotski (1, 0, 0) (by simp)

/-- pomozno -/
theorem sk00 (a b : V) (h : a = 0 ∨ b = 0) : sk a b = 0 := by rcases h with rfl | rfl <;> simp [sk]

/-- Skalarni produkt je |a||b| cos φ (kot med neničelnima vektorjema je en sam), z ničelnim vektorjem pa 0.
trditev: UNI-ULFKKT-MAT/vektorji#skalarni-definicija
besedilo: »Naj bosta $\vec{a}$ in $\vec{b}$ neničelna vektorja in $\varphi \in [0, \pi]$ kot med njima. **Skalarni produkt** je število $\vec{a} \cdot \vec{b} = |\vec{a}|\,|\vec{b}| \cos\varphi$; če je kateri od vektorjev ničeln, je $\vec{a} \cdot \vec{b} = 0$.« -/
theorem skalarni_definicija (a b : V) : (a ≠ 0 → b ≠ 0 → ∃! φ, Kot a b φ) ∧ (∀ φ, Kot a b φ → sk a b = dol a * dol b * Real.cos φ) ∧
    (a = 0 ∨ b = 0 → sk a b = 0) :=
  ⟨fun ha hb => ⟨_, (kota ha hb _).mpr rfl, fun φ h => (kota ha hb φ).mp h⟩, fun φ h => ((kotsk a b φ).mp h).2.symm, sk00 a b⟩

/-- Koordinatni zapis skalarnega produkta.
trditev: UNI-ULFKKT-MAT/vektorji#skalarni-koordinate
besedilo: »$$\vec{a} \cdot \vec{b} = |\vec{a}|\,|\vec{b}| \cos\varphi = a_1b_1 + a_2b_2 + a_3b_3.$$« -/
theorem skalarni_koordinate (a b : V) (φ : ℝ) (h : Kot a b φ) :
    dol a * dol b * Real.cos φ = a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 := ((kotsk a b φ).mp h).2

/-- pomozno -/
theorem k0 : Kot (1, 0, 0) (1, 0, 0) 0 := by rw [kotsk]; exact ⟨⟨le_rfl, Real.pi_pos.le⟩, by simp [dol, sk]⟩

/-- pomozno -/
theorem k90 : Kot (1, 0, 0) (0, 1, 0) (π / 2) := by
  rw [kotsk]; exact ⟨⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩, by simp [sk]⟩

example := (skalarni_definicija (1, 0, 0) (1, 0, 0)).1 (by simp) (by simp)
example := (skalarni_definicija (1, 0, 0) (1, 0, 0)).2.1 0 k0
example := (skalarni_definicija 0 (1, 0, 0)).2.2 (Or.inl rfl)
example := skalarni_koordinate _ _ _ k0

/-- pomozno -/
theorem vsota (a b : V) : dol (a - b) ^ 2 = (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 ∧
    (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 =
      dol a ^ 2 + dol b ^ 2 - 2 * (a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2) := by
  constructor
  · rw [d2]; rz
  · rw [d2, d2]; rz

/-- Dokaz s kosinusnim izrekom.
trditev: UNI-ULFKKT-MAT/vektorji#skalarni-dokaz
besedilo: »*Dokaz.* Za neničelna vektorja zapišemo kosinusni izrek v (morda izrojenem) trikotniku s stranicami $\vec{a}$, $\vec{b}$ in $\vec{a} - \vec{b}$: $|\vec{a} - \vec{b}|^2 = |\vec{a}|^2 + |\vec{b}|^2 - 2|\vec{a}||\vec{b}|\cos\varphi$. V koordinatah je leva stran $\sum (a_i - b_i)^2 = |\vec{a}|^2 + |\vec{b}|^2 - 2\sum a_ib_i$. Primerjava da $\sum a_ib_i = |\vec{a}||\vec{b}|\cos\varphi$. Če je kateri vektor ničeln, sta obe strani $0$.« -/
theorem skalarni_dokaz (a b : V) : (∀ φ, Kot a b φ → dol (a - b) ^ 2 = dol a ^ 2 + dol b ^ 2 - 2 * dol a * dol b * Real.cos φ ∧
      a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 = dol a * dol b * Real.cos φ) ∧
    dol (a - b) ^ 2 = (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 ∧
    (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 =
      dol a ^ 2 + dol b ^ 2 - 2 * (a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2) ∧
    (a = 0 ∨ b = 0 → sk a b = 0 ∧ a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 = 0) :=
  ⟨fun φ h => ⟨h.2, ((kotsk a b φ).mp h).2.symm⟩, (vsota a b).1, (vsota a b).2, fun h => ⟨sk00 a b h, sk00 a b h⟩⟩

example := (skalarni_dokaz (1, 0, 0) (1, 0, 0)).1 0 k0
example := (skalarni_dokaz 0 (1, 0, 0)).2.2.2 (Or.inl rfl)

/-- Lastnosti skalarnega produkta in Cauchy-Schwarzeva neenakost.
trditev: UNI-ULFKKT-MAT/vektorji#skalarni-lastnosti
besedilo: »Lastnosti: $\vec{a} \cdot \vec{b} = \vec{b} \cdot \vec{a}$, $\vec{a} \cdot (\vec{b} + \vec{c}) = \vec{a} \cdot \vec{b} + \vec{a} \cdot \vec{c}$, $(\lambda\vec{a}) \cdot \vec{b} = \lambda(\vec{a} \cdot \vec{b})$, $\vec{a} \cdot \vec{a} = |\vec{a}|^2$ (vse sledijo iz koordinatnega zapisa). Ker je $|\cos\varphi| \le 1$, velja **Cauchy-Schwarzeva neenakost** $|\vec{a} \cdot \vec{b}| \le |\vec{a}|\,|\vec{b}|$.« -/
theorem skalarni_lastnosti (a b c : V) (l φ : ℝ) : sk a b = sk b a ∧ sk a (b + c) = sk a b + sk a c ∧ sk (l • a) b = l * sk a b ∧
    sk a a = dol a ^ 2 ∧ |Real.cos φ| ≤ 1 ∧ |sk a b| ≤ dol a * dol b :=
  ⟨by rz, by rz, by rz, (d2 a).symm, Real.abs_cos_le_one φ, cs a b⟩

/-- pomozno -/
theorem cos0 {φ : ℝ} (h : φ ∈ Set.Icc 0 π) : Real.cos φ = 0 ↔ φ = π / 2 := by
  constructor
  · intro e
    rw [← Real.arccos_cos h.1 h.2, e, Real.arccos_zero]
  · rintro rfl; exact Real.cos_pi_div_two

/-- Pravokotnost: a · b = 0 ⟺ cos φ = 0 ⟺ φ = π/2.
trditev: UNI-ULFKKT-MAT/vektorji#pravokotnost
besedilo: »Naj bosta $\vec{a}$ in $\vec{b}$ neničelna. Potem sta **pravokotna** natanko tedaj, ko je $\vec{a} \cdot \vec{b} = 0$. *Dokaz:* ker je $|\vec{a}||\vec{b}| \neq 0$, je $\vec{a} \cdot \vec{b} = 0$ natanko tedaj, ko je $\cos\varphi = 0$, torej $\varphi = \frac{\pi}{2}$« -/
theorem pravokotnost (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) (h : Kot a b φ) : (φ = π / 2 ↔ sk a b = 0) ∧ dol a * dol b ≠ 0 ∧
    (sk a b = 0 ↔ Real.cos φ = 0) ∧ (Real.cos φ = 0 ↔ φ = π / 2) := by
  have h0 := (mul_pos (dp ha) (dp hb)).ne'
  obtain ⟨h1, h2⟩ := (kotsk a b φ).mp h
  have e : sk a b = 0 ↔ Real.cos φ = 0 := by rw [← h2, mul_eq_zero, or_iff_right h0]
  exact ⟨by rw [e, cos0 h1], h0, e, cos0 h1⟩

example := pravokotnost (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90

/-- Kot med vektorjema.
trditev: UNI-ULFKKT-MAT/vektorji#kot-formula
besedilo: »$$\cos\varphi = \frac{\vec{a} \cdot \vec{b}}{|\vec{a}|\,|\vec{b}|}.$$« -/
theorem kot_formula (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) (h : Kot a b φ) : Real.cos φ = sk a b / (dol a * dol b) := by
  have h0 := (mul_pos (dp ha) (dp hb)).ne'
  rw [eq_div_iff h0, ← ((kotsk a b φ).mp h).2]; ring

example := kot_formula (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90

/-- pomozno -/
theorem znak {a b : V} (ha : a ≠ 0) (hb : b ≠ 0) {φ : ℝ} (h : Kot a b φ) : (0 < sk a b ↔ φ < π / 2) ∧ (sk a b < 0 ↔ π / 2 < φ) := by
  have h0 := mul_pos (dp ha) (dp hb)
  obtain ⟨h1, h2⟩ := (kotsk a b φ).mp h
  have pp := Real.pi_pos
  have e1 : φ < π / 2 → 0 < Real.cos φ := fun h => Real.cos_pos_of_mem_Ioo ⟨by linarith [h1.1], h⟩
  have e2 : π / 2 < φ → Real.cos φ < 0 := fun h => Real.cos_neg_of_pi_div_two_lt_of_lt h (by linarith [h1.2])
  rw [← h2]
  constructor
  · rw [mul_pos_iff_of_pos_left h0]
    refine ⟨fun h => ?_, e1⟩
    by_contra hc
    rcases (not_lt.mp hc).eq_or_lt with e | e
    · rw [← e, Real.cos_pi_div_two] at h; exact lt_irrefl _ h
    · linarith [e2 e]
  · rw [show dol a * dol b * Real.cos φ < 0 ↔ Real.cos φ < 0 from ⟨fun h => by
      by_contra hc; exact absurd h (not_lt.mpr (mul_nonneg h0.le (not_lt.mp hc))), fun h => mul_neg_of_pos_of_neg h0 h⟩]
    refine ⟨fun h => ?_, e2⟩
    by_contra hc
    rcases (not_lt.mp hc).eq_or_lt with e | e
    · rw [e, Real.cos_pi_div_two] at h; exact lt_irrefl _ h
    · linarith [e1 e]

/-- Oster in topi kot; pravokotna projekcija (vzporedna z b, razlika pravokotna na b).
trditev: UNI-ULFKKT-MAT/vektorji#projekcija
besedilo: »Predznak pove, ali je kot oster ($\vec{a} \cdot \vec{b} > 0$) ali top ($< 0$). **Pravokotna projekcija** vektorja $\vec{a}$ na smer $\vec{b}$ je $\dfrac{\vec{a} \cdot \vec{b}}{|\vec{b}|^2}\,\vec{b}$.« -/
theorem projekcija (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) (h : Kot a b φ) : (0 < sk a b ↔ φ < π / 2) ∧ (sk a b < 0 ↔ π / 2 < φ) ∧
    sk (a - (sk a b / dol b ^ 2) • b) b = 0 := by
  refine ⟨(znak ha hb h).1, (znak ha hb h).2, ?_⟩
  have := (skp hb).ne'
  have e : ∀ t : ℝ, sk (a - t • b) b = sk a b - t * sk b b := fun t => by rz
  rw [e, d2]; field_simp; ring

example := projekcija (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90

/-- |a| = 1, |b| = 2: skalarni produkt je največ 2, nikoli 5; vrednost 2 natanko za b = 2a.
trditev: UNI-ULFKKT-MAT/vektorji#premisli-pet
besedilo: »Po Cauchy-Schwarzevi neenakosti je $|\vec{a} \cdot \vec{b}| \le 1 \cdot 2 = 2$; največjo vrednost $2$ dosežeta vzporedna vektorja z enako smerjo ($\cos\varphi = 1$).« -/
theorem premisli_pet (a b : V) (ha : dol a = 1) (hb : dol b = 2) : |sk a b| ≤ 1 * 2 ∧ (1 : ℝ) * 2 = 2 ∧ sk a b ≠ 5 ∧
    (sk a b = 2 ↔ b = (2 : ℝ) • a) := by
  have h := cs a b
  rw [ha, hb] at h
  refine ⟨h, by norm_num, fun e => by rw [e] at h; norm_num [abs_of_pos] at h, ?_⟩
  have k : dol (b - (2 : ℝ) • a) ^ 2 = 8 - 4 * sk a b := by
    have : dol (b - (2 : ℝ) • a) ^ 2 = dol b ^ 2 + 4 * dol a ^ 2 - 4 * sk a b := by rw [d2, d2, d2]; rz
    rw [this, ha, hb]; ring
  rw [← sub_eq_zero (a := b), ← d0, ← pow_eq_zero_iff two_ne_zero, k]
  constructor <;> intro h <;> linarith

example := premisli_pet (1, 0, 0) (2, 0, 0) (dv (by norm_num) (by norm_num [sk])) (dv (by norm_num) (by norm_num [sk]))

/-! ## Vektorski produkt -/

/-- pomozno -/
theorem prv (a b : V) : sk a (vek a b) = 0 ∧ sk b (vek a b) = 0 := ⟨by rz, by rz⟩

/-- Vektorski produkt je pravokoten na oba faktorja.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-pravokoten
besedilo: »pravokoten na $\vec{a}$ in na $\vec{b}$,« -/
theorem vektorski_pravokoten (a b : V) : sk (vek a b) a = 0 ∧ sk (vek a b) b = 0 := ⟨by rz, by rz⟩

/-- Dolžina vektorskega produkta = |a||b| sin φ = osnovnica · višina paralelograma.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-dolzina
besedilo: »dolg $|\vec{a} \times \vec{b}| = |\vec{a}|\,|\vec{b}| \sin\varphi$, kar je ploščina paralelograma, napetega na $\vec{a}$ in $\vec{b}$,« -/
theorem vektorski_dolzina (a b : V) (φ : ℝ) (h : Kot a b φ) : dol (vek a b) = dol a * dol b * Real.sin φ ∧
    dol a * dol b * Real.sin φ = dol a * (dol b * Real.sin φ) := ⟨dvek h, by ring⟩

example := vektorski_dolzina _ _ _ k90

/-- a, b, a × b je desnosučna trojica (mešani produkt je pozitiven).
trditev: UNI-ULFKKT-MAT/vektorji#desnosucna
besedilo: »usmerjen po pravilu desne roke ($\vec{a}$, $\vec{b}$, $\vec{a} \times \vec{b}$ tvorijo desnosučno trojico).« -/
theorem desnosucna (a b : V) (h : vek a b ≠ 0) : 0 < mes a b (vek a b) := skp h

example := desnosucna (1, 0, 0) (0, 1, 0) (by simp [vek])

/-- Vzporedna ali ničelna vektorja imajo vektorski produkt 0.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-nic
besedilo: »Če sta vektorja vzporedna ali je kateri ničeln, je $\vec{a} \times \vec{b} = \vec{0}$« -/
theorem vektorski_nic (a b : V) (h : (∃ m : ℝ, b = m • a) ∨ (∃ m : ℝ, a = m • b) ∨ a = 0 ∨ b = 0) : vek a b = 0 := by
  rcases h with ⟨m, rfl⟩ | ⟨m, rfl⟩ | rfl | rfl <;> apply vx <;> rz

example := vektorski_nic (1, 0, 0) (2, 0, 0) (Or.inl ⟨2, by simp⟩)

/-- Koordinatna formula; razvoj simbolične determinante: za vsak c je (a × b) · c determinanta s c v prvi vrstici.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-formula
besedilo: »$$\vec{a} \times \vec{b} = \begin{vmatrix} \vec{i} & \vec{j} & \vec{k} \\ a_1 & a_2 & a_3 \\ b_1 & b_2 & b_3 \end{vmatrix} = (a_2b_3 - a_3b_2,\ a_3b_1 - a_1b_3,\ a_1b_2 - a_2b_1).$$« -/
theorem vektorski_formula (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    vek (a₁, a₂, a₃) (b₁, b₂, b₃) = (a₂ * b₃ - a₃ * b₂, a₃ * b₁ - a₁ * b₃, a₁ * b₂ - a₂ * b₁) ∧
    ∀ c : V, sk (vek (a₁, a₂, a₃) (b₁, b₂, b₃)) c = !![c.1, c.2.1, c.2.2; a₁, a₂, a₃; b₁, b₂, b₃].det := by
  refine ⟨rfl, fun c => ?_⟩
  rw [Matrix.det_fin_three]; simp [sk, vek]; ring

/-- Utemeljitev formule: pravokotnost, Lagrangeova identiteta, i × j = k.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-utemeljitev
besedilo: »Vektor na desni je pravokoten na $\vec{a}$: $\vec{a} \cdot (\vec{a} \times \vec{b}) = a_1(a_2b_3 - a_3b_2) + a_2(a_3b_1 - a_1b_3) + a_3(a_1b_2 - a_2b_1) = 0$, ker se členi paroma odštejejo; enako za $\vec{b}$. Dolžino da **Lagrangeova identiteta** $|\vec{a} \times \vec{b}|^2 = |\vec{a}|^2|\vec{b}|^2 - (\vec{a} \cdot \vec{b})^2 = |\vec{a}|^2|\vec{b}|^2\sin^2\varphi$ (preveriš jo z razpisom komponent). Smer se ujema s pravilom desne roke, saj formula da npr. $\vec{i} \times \vec{j} = \vec{k}$« -/
theorem vektorski_utemeljitev (a b : V) : (sk a (vek a b) = a.1 * (a.2.1 * b.2.2 - a.2.2 * b.2.1) + a.2.1 * (a.2.2 * b.1 - a.1 * b.2.2) +
      a.2.2 * (a.1 * b.2.1 - a.2.1 * b.1) ∧ a.1 * (a.2.1 * b.2.2 - a.2.2 * b.2.1) + a.2.1 * (a.2.2 * b.1 - a.1 * b.2.2) +
      a.2.2 * (a.1 * b.2.1 - a.2.1 * b.1) = 0) ∧ sk b (vek a b) = 0 ∧ dol (vek a b) ^ 2 = dol a ^ 2 * dol b ^ 2 - sk a b ^ 2 ∧
    (∀ φ, Kot a b φ → dol a ^ 2 * dol b ^ 2 - sk a b ^ 2 = dol a ^ 2 * dol b ^ 2 * Real.sin φ ^ 2) ∧ vek (1, 0, 0) (0, 1, 0) = (0, 0, 1) := by
  refine ⟨⟨rfl, by ring⟩, (prv a b).2, lag a b, fun φ h => ?_, by simp [vek]⟩
  rw [← lag, dvek h]; ring

example := (vektorski_utemeljitev _ _).2.2.2.1 _ k90

/-- Antikomutativnost, a × a = 0, distributivnost, neasociativnost.
trditev: UNI-ULFKKT-MAT/vektorji#vektorski-lastnosti
besedilo: »Lastnosti: $\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$ (**antikomutativnost**), $\vec{a} \times \vec{a} = \vec{0}$, distributivnost velja, asociativnost pa **ne**.« -/
theorem vektorski_lastnosti (a b c : V) : vek b a = -vek a b ∧ vek a a = 0 ∧ vek a (b + c) = vek a b + vek a c ∧
    vek (a + b) c = vek a c + vek b c ∧ ¬ ∀ a b c : V, vek (vek a b) c = vek a (vek b c) := by
  refine ⟨by apply vx <;> rz, by apply vx <;> rz, by apply vx <;> rz, by apply vx <;> rz, fun h => ?_⟩
  have := congrArg (fun v : V => v.2.1) (h (1, 0, 0) (1, 0, 0) (0, 1, 0))
  simp [vek] at this

/-- pomozno -/
theorem sin0 {φ : ℝ} (h : φ ∈ Set.Icc 0 π) : Real.sin φ = 0 ↔ φ = 0 ∨ φ = π := by
  constructor
  · intro e
    by_contra hc
    push Not at hc
    exact (Real.sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne h.1 hc.1.symm) (lt_of_le_of_ne h.2 hc.2)).ne' e
  · rintro (rfl | rfl) <;> simp

/-- Vzporednost ⟺ a × b = 0 ⟺ sin φ = 0 ⟺ φ = 0 ali φ = π.
trditev: UNI-ULFKKT-MAT/vektorji#vzporednost
besedilo: »Naj bosta $\vec{a}$ in $\vec{b}$ neničelna. Potem sta vzporedna natanko tedaj, ko je $\vec{a} \times \vec{b} = \vec{0}$. *Dokaz:* $|\vec{a} \times \vec{b}| = |\vec{a}||\vec{b}|\sin\varphi = 0$ natanko tedaj, ko je $\sin\varphi = 0$, torej $\varphi = 0$ ali $\varphi = \pi$.« -/
theorem vzporednost (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) (h : Kot a b φ) : ((∃ m : ℝ, b = m • a) ↔ vek a b = 0) ∧
    dol (vek a b) = dol a * dol b * Real.sin φ ∧ (dol a * dol b * Real.sin φ = 0 ↔ Real.sin φ = 0) ∧
    (Real.sin φ = 0 ↔ φ = 0 ∨ φ = π) :=
  ⟨vek0 ha, dvek h, by rw [mul_eq_zero, or_iff_right (mul_pos (dp ha) (dp hb)).ne'], sin0 h.1⟩

example := vzporednost (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90

/-- Ploščina trikotnika (½ |AB||AC| sin φ).
trditev: UNI-ULFKKT-MAT/vektorji#ploscina-trikotnika
besedilo: »Trikotnik je polovica paralelograma, zato je ploščina trikotnika $ABC$ enaka $\frac{1}{2}|\overrightarrow{AB} \times \overrightarrow{AC}|$.« -/
theorem ploscina_trikotnika (A B C : V) (φ : ℝ) (h : Kot (B - A) (C - A) φ) :
    1 / 2 * (dol (B - A) * (dol (C - A) * Real.sin φ)) = 1 / 2 * dol (vek (B - A) (C - A)) := by rw [dvek h]; ring

example := ploscina_trikotnika 0 (1, 0, 0) (0, 1, 0) _ (by simpa using k90)

/-! ## Mešani produkt -/

/-- pomozno -/
theorem mdet (a b c : V) : mes a b c = !![a.1, a.2.1, a.2.2; b.1, b.2.1, b.2.2; c.1, c.2.1, c.2.2].det := by
  rw [Matrix.det_fin_three]; simp [mes, sk, vek]; ring

/-- Mešani produkt je determinanta komponent.
trditev: UNI-ULFKKT-MAT/vektorji#mesani-produkt
besedilo: »$$(\vec{a}, \vec{b}, \vec{c}) = (\vec{a} \times \vec{b}) \cdot \vec{c} = \begin{vmatrix} a_1 & a_2 & a_3 \\ b_1 & b_2 & b_3 \\ c_1 & c_2 & c_3 \end{vmatrix}.$$« -/
theorem mesani_produkt (a b c : V) : mes a b c = sk (vek a b) c ∧
    sk (vek a b) c = !![a.1, a.2.1, a.2.2; b.1, b.2.1, b.2.2; c.1, c.2.1, c.2.2].det := ⟨rfl, mdet a b c⟩

/-- Razvoj po tretji vrstici.
trditev: UNI-ULFKKT-MAT/vektorji#mesani-razvoj
besedilo: »Enakost z determinanto dobimo z razvojem determinante po tretji vrstici: $c_1(a_2b_3 - a_3b_2) - c_2(a_1b_3 - a_3b_1) + c_3(a_1b_2 - a_2b_1) = (\vec{a} \times \vec{b}) \cdot \vec{c}$.« -/
theorem mesani_razvoj (a b c : V) : !![a.1, a.2.1, a.2.2; b.1, b.2.1, b.2.2; c.1, c.2.1, c.2.2].det =
      c.1 * (a.2.1 * b.2.2 - a.2.2 * b.2.1) - c.2.1 * (a.1 * b.2.2 - a.2.2 * b.1) + c.2.2 * (a.1 * b.2.1 - a.2.1 * b.1) ∧
    c.1 * (a.2.1 * b.2.2 - a.2.2 * b.2.1) - c.2.1 * (a.1 * b.2.2 - a.2.2 * b.1) + c.2.2 * (a.1 * b.2.1 - a.2.1 * b.1) = sk (vek a b) c := by
  have h : c.1 * (a.2.1 * b.2.2 - a.2.2 * b.2.1) - c.2.1 * (a.1 * b.2.2 - a.2.2 * b.1) + c.2.2 * (a.1 * b.2.1 - a.2.1 * b.1) =
    sk (vek a b) c := by rz
  exact ⟨by rw [h, ← mdet]; rfl, h⟩

/-- pomozno -/
theorem prost {a b c : V} {ψ : ℝ} (h : Kot c (vek a b) ψ) : dol (vek a b) * (dol c * |Real.cos ψ|) = |mes a b c| := by
  have h2 := ((kotsk _ _ ψ).mp h).2
  have e : mes a b c = sk c (vek a b) := by rz
  rw [e, ← h2, abs_mul, abs_mul, abs_of_nonneg (dn c), abs_of_nonneg (dn _)]; ring

/-- pomozno -/
theorem k0z : Kot (0, 0, 1) (vek (1, 0, 0) (0, 1, 0)) 0 := by
  rw [kotsk]; exact ⟨⟨le_rfl, Real.pi_pos.le⟩, by simp [dol, sk, vek]⟩

/-- Prostornina paralelepipeda (osnovna ploskev |a × b|, višina |c||cos ψ|) in tetraedra.
trditev: UNI-ULFKKT-MAT/vektorji#prostornina
besedilo: »*Izrek.* $|(\vec{a}, \vec{b}, \vec{c})|$ je prostornina paralelepipeda, napetega na $\vec{a}$, $\vec{b}$, $\vec{c}$; prostornina tetraedra s temi robovi je $\frac{1}{6}$ tega. *Dokaz:* osnovna ploskev je paralelogram s ploščino $|\vec{a} \times \vec{b}|$, višina pa je dolžina projekcije $\vec{c}$ na normalo $\vec{a} \times \vec{b}$, torej $v = |\vec{c}|\,|\cos\psi|$, kjer je $\psi$ kot med $\vec{c}$ in $\vec{a} \times \vec{b}$. Zato je $V = |\vec{a} \times \vec{b}|\,|\vec{c}|\,|\cos\psi| = |(\vec{a} \times \vec{b}) \cdot \vec{c}|$.« -/
theorem prostornina (a b c : V) (ψ : ℝ) (h : Kot c (vek a b) ψ) : dol (vek a b) * (dol c * |Real.cos ψ|) = dol (vek a b) * dol c * |Real.cos ψ| ∧
    dol (vek a b) * dol c * |Real.cos ψ| = |sk (vek a b) c| ∧ |sk (vek a b) c| = |mes a b c| ∧
    1 / 3 * (1 / 2 * dol (vek a b)) * (dol c * |Real.cos ψ|) = 1 / 6 * |mes a b c| := by
  have k := prost h
  exact ⟨by ring, by rw [mul_assoc, k]; rfl, rfl, by rw [← k]; ring⟩

example := prostornina _ _ _ 0 k0z

/-- pomozno -/
theorem kopl (a b c : V) : (mes a b c = 0 ↔ ∃ x y z : ℝ, (x, y, z) ≠ (0, 0, 0) ∧ x • a + y • b + z • c = 0) ∧
    (mes a b c = 0 ↔ ∃ n : V, n ≠ 0 ∧ sk n a = 0 ∧ sk n b = 0 ∧ sk n c = 0) := by
  constructor
  · have h1 : mes a b c = !![a.1, b.1, c.1; a.2.1, b.2.1, c.2.1; a.2.2, b.2.2, c.2.2].det := by
      rw [Matrix.det_fin_three]; simp [mes, sk, vek]; ring
    rw [h1, ← Matrix.exists_mulVec_eq_zero_iff]
    constructor
    · rintro ⟨v, hv, h⟩
      have e1 := congrFun h 0
      have e2 := congrFun h 1
      have e3 := congrFun h 2
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three] at e1 e2 e3
      refine ⟨v 0, v 1, v 2, fun e => hv ?_, by apply vx <;> simp <;> linarith⟩
      simp only [Prod.mk.injEq] at e
      funext i; fin_cases i
      · exact e.1
      · exact e.2.1
      · exact e.2.2
    · rintro ⟨x, y, z, hv, h⟩
      have e1 := congrArg (fun v : V => v.1) h
      have e2 := congrArg (fun v : V => v.2.1) h
      have e3 := congrArg (fun v : V => v.2.2) h
      simp at e1 e2 e3
      refine ⟨![x, y, z], fun e => hv ?_, ?_⟩
      · have a1 := congrFun e 0
        have a2 := congrFun e 1
        have a3 := congrFun e 2
        simp at a1 a2 a3
        rw [a1, a2, a3]
      · funext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> linarith
  · rw [mdet, ← Matrix.exists_mulVec_eq_zero_iff]
    constructor
    · rintro ⟨v, hv, h⟩
      have e1 := congrFun h 0
      have e2 := congrFun h 1
      have e3 := congrFun h 2
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three] at e1 e2 e3
      refine ⟨(v 0, v 1, v 2), fun e => hv ?_, ?_, ?_, ?_⟩
      · have a1 : v 0 = 0 := congrArg (fun v : V => v.1) e
        have a2 : v 1 = 0 := congrArg (fun v : V => v.2.1) e
        have a3 : v 2 = 0 := congrArg (fun v : V => v.2.2) e
        funext i; fin_cases i
        · exact a1
        · exact a2
        · exact a3
      all_goals simp only [sk]; linarith
    · rintro ⟨n, hn, h1, h2, h3⟩
      simp only [sk] at h1 h2 h3
      refine ⟨![n.1, n.2.1, n.2.2], fun e => hn (vx (congrFun e 0) (congrFun e 1) (congrFun e 2)), ?_⟩
      funext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> linarith

/-- Koplanarnost (linearna odvisnost; skupna ravnina skozi izhodišče) ⟺ mešani produkt 0; ciklična zamenjava.
trditev: UNI-ULFKKT-MAT/vektorji#koplanarnost
besedilo: »Vektorji so **koplanarni** (ležijo v isti ravnini, so linearno odvisni) natanko tedaj, ko je $(\vec{a}, \vec{b}, \vec{c}) = 0$, ker je natanko takrat paralelepiped izrojen in ima prostornino $0$. Ciklična zamenjava vrstnega reda ne spremeni vrednosti: $(\vec{a}, \vec{b}, \vec{c}) = (\vec{b}, \vec{c}, \vec{a})$.« -/
theorem koplanarnost (a b c : V) : ((∃ x y z : ℝ, (x, y, z) ≠ (0, 0, 0) ∧ x • a + y • b + z • c = 0) ↔ mes a b c = 0) ∧
    ((∃ n : V, n ≠ 0 ∧ sk n a = 0 ∧ sk n b = 0 ∧ sk n c = 0) ↔ mes a b c = 0) ∧ (|mes a b c| = 0 ↔ mes a b c = 0) ∧
    mes a b c = mes b c a := ⟨(kopl a b c).1.symm, (kopl a b c).2.symm, abs_eq_zero, by rz⟩

/-- Zamenjava a in b spremeni predznak, ne pa prostornine.
trditev: UNI-ULFKKT-MAT/vektorji#premisli-zamenjava
besedilo: »$(\vec{b}, \vec{a}, \vec{c}) = (\vec{b} \times \vec{a}) \cdot \vec{c} = -(\vec{a} \times \vec{b}) \cdot \vec{c}$: mešani produkt spremeni predznak (trojica postane levosučna). Prostornina je njegova absolutna vrednost, zato ostane enaka.« -/
theorem premisli_zamenjava (a b c : V) : mes b a c = sk (vek b a) c ∧ sk (vek b a) c = -sk (vek a b) c ∧ mes b a c = -mes a b c ∧
    |mes b a c| = |mes a b c| := by
  have h : mes b a c = -mes a b c := by rz
  exact ⟨rfl, h, h, by rw [h, abs_neg]⟩

/-! ## Premica in ravnina -/

/-- Parametrični in kanonični zapis premice.
trditev: UNI-ULFKKT-MAT/vektorji#premica
besedilo: »$$\vec{r} = \vec{r}_0 + t\,\vec{s}, \quad t \in \mathbb{R}, \qquad \text{oziroma} \qquad \frac{x - x_0}{s_1} = \frac{y - y_0}{s_2} = \frac{z - z_0}{s_3}.$$« -/
theorem premica (x y z x₀ y₀ z₀ s₁ s₂ s₃ : ℝ) (h1 : s₁ ≠ 0) (h2 : s₂ ≠ 0) (h3 : s₃ ≠ 0) :
    (∃ t : ℝ, ((x, y, z) : V) = (x₀, y₀, z₀) + t • ((s₁, s₂, s₃) : V)) ↔ (x - x₀) / s₁ = (y - y₀) / s₂ ∧ (y - y₀) / s₂ = (z - z₀) / s₃ := by
  constructor
  · rintro ⟨t, h⟩
    simp only [Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    constructor <;> field_simp <;> ring
  · rintro ⟨h4, h5⟩
    refine ⟨(x - x₀) / s₁, ?_⟩
    simp only [Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, Prod.mk.injEq]
    refine ⟨by field_simp; ring, ?_, ?_⟩
    · rw [h4]; field_simp; ring
    · rw [h4, h5]; field_simp; ring

example := premica 1 1 1 0 0 0 1 1 1 one_ne_zero one_ne_zero one_ne_zero

/-- Parametrični zapis je enakovreden s × (r − r₀) = 0 (števci so sorazmerni s smerjo); če je s₁ = 0 (enako za druge), je števec 0; premica skozi A in B
ima smer AB.
trditev: UNI-ULFKKT-MAT/vektorji#premica-smer
besedilo: »Prvi zapis je **parametrični** (vektorski), drugi **kanonični** (če je kateri $s_i = 0$, mora biti ustrezni števec enak $0$). Premica skozi točki $A$ in $B$ ima smerni vektor $\overrightarrow{AB}$.« -/
theorem premica_smer (r₀ s r : V) (t : ℝ) (h : r = r₀ + t • s) : (s.1 = 0 → r.1 - r₀.1 = 0) ∧ (s.2.1 = 0 → r.2.1 - r₀.2.1 = 0) ∧
    (s.2.2 = 0 → r.2.2 - r₀.2.2 = 0) ∧ (s ≠ 0 → ∀ q : V, (∃ t : ℝ, q = r₀ + t • s) ↔ vek s (q - r₀) = 0) ∧ ∀ A B : V, (A = A + (0 : ℝ) • (B - A) ∧ B = A + (1 : ℝ) • (B - A)) ∧
      ∀ u v : ℝ, A = r₀ + u • s → B = r₀ + v • s → B - A = (v - u) • s := by
  rw [h]
  refine ⟨fun e => by simp [e], fun e => by simp [e], fun e => by simp [e], fun hs q => ?_, fun A B => ⟨⟨by simp, by simp⟩, ?_⟩⟩
  · refine Iff.trans (exists_congr fun t => ?_) (vek0 hs)
    rw [sub_eq_iff_eq_add']
  rintro u v rfl rfl; rw [sub_smul]; abel

example := (premica_smer 0 (0, 1, 1) (0, 1, 1) 1 (by simp)).1 rfl
example := (premica_smer 0 (1, 0, 1) (1, 0, 1) 1 (by simp)).2.1 rfl
example := (premica_smer 0 (1, 1, 0) (1, 1, 0) 1 (by simp)).2.2.1 rfl
example := (premica_smer 0 (1, 1, 0) (1, 1, 0) 1 (by simp)).2.2.2.1 (by simp) (2, 2, 0)

/-- Normala je pravokotna na vsak vektor med točkama ravnine.
trditev: UNI-ULFKKT-MAT/vektorji#normala
besedilo: »Za vsako točko $T$ ravnine je $\vec{n} \cdot (\vec{r} - \vec{r}_0) = 0$« -/
theorem normala (n r r₀ : V) (d : ℝ) (h0 : sk n r₀ = d) (h : sk n r = d) : sk n (r - r₀) = 0 := by
  have : sk n (r - r₀) = sk n r - sk n r₀ := by rz
  rw [this, h, h0, sub_self]

example := normala (0, 0, 1) (1, 0, 0) (0, 1, 0) 0 (by simp [sk]) (by simp [sk])

/-- Enačba ravnine.
trditev: UNI-ULFKKT-MAT/vektorji#ravnina
besedilo: »$$ax + by + cz = d, \qquad d = \vec{n} \cdot \vec{r}_0.$$« -/
theorem ravnina (a b c x y z : ℝ) (r₀ : V) : sk (a, b, c) ((x, y, z) - r₀) = 0 ↔ a * x + b * y + c * z = sk (a, b, c) r₀ := by
  simp only [sk, Prod.fst_sub, Prod.snd_sub]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem dnv {n : V} (hn : n ≠ 0) (T : V) (d : ℝ) : IsLeast {x | ∃ P, sk n P = d ∧ x = dol (T - P)} (|sk n T - d| / dol n) := by
  have hp := dp hn
  have hs := (skp hn).ne'
  constructor
  · refine ⟨T - ((sk n T - d) / sk n n) • n, ?_, ?_⟩
    · have : ∀ t : ℝ, sk n (T - t • n) = sk n T - t * sk n n := fun t => by rz
      rw [this]; field_simp; ring
    · rw [sub_sub_cancel, dsm, abs_div, abs_of_pos (skp hn), ← d2]; field_simp
  · rintro _ ⟨P, h, rfl⟩
    rw [div_le_iff₀ hp]
    have : sk n T - d = sk n (T - P) := by rw [← h]; rz
    rw [this, mul_comm]; exact cs n (T - P)

/-- Normala ravnine skozi tri nekolinearne točke: AB × AC ni nič, je pravokotna na AB in AC, enačba n · (P − A) = 0 pa opiše natanko ravnino A + u AB + v AC.
trditev: UNI-ULFKKT-MAT/vektorji#normala-tri-tocke
besedilo: »Ravnina skozi tri nekolinearne točke $A$, $B$, $C$ ima normalo $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$.« -/
theorem normala_tri_tocke (A B C : V) (hAB : B - A ≠ 0) (h : ¬ ∃ m : ℝ, C - A = m • (B - A)) : vek (B - A) (C - A) ≠ 0 ∧
    sk (vek (B - A) (C - A)) (B - A) = 0 ∧ sk (vek (B - A) (C - A)) (C - A) = 0 ∧
    ∀ P : V, sk (vek (B - A) (C - A)) (P - A) = 0 ↔ ∃ u v : ℝ, P = A + u • (B - A) + v • (C - A) := by
  have hn : vek (B - A) (C - A) ≠ 0 := fun e => h ((vek0 hAB).mpr e)
  refine ⟨hn, by rz, by rz, fun P => ⟨fun k => ?_, ?_⟩⟩
  · obtain ⟨u, v, e⟩ := dec hn (P - A)
    rw [mes, k, zero_div, zero_smul, add_zero] at e
    exact ⟨u, v, by rw [add_assoc, ← e]; abel⟩
  · rintro ⟨u, v, rfl⟩; rz

example := normala_tri_tocke 0 (1, 0, 0) (0, 1, 0) (by simp) (by simp)

/-- Razdalja točke do ravnine (najmanjša razdalja do točk ravnine).
trditev: UNI-ULFKKT-MAT/vektorji#razdalja-ravnina
besedilo: »$$d(T_1, \Sigma) = \frac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}.$$« -/
theorem razdalja_ravnina (a b c d x₁ y₁ z₁ : ℝ) (h : ((a, b, c) : V) ≠ 0) :
    IsLeast {r | ∃ P : V, a * P.1 + b * P.2.1 + c * P.2.2 = d ∧ r = dol ((x₁, y₁, z₁) - P)}
      (|a * x₁ + b * y₁ + c * z₁ - d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  rw [← dolzina]; exact dnv h (x₁, y₁, z₁) d

example := razdalja_ravnina 1 0 0 0 1 1 1 (by simp)

/-- Izpeljava: dolžina projekcije T₀T₁ na normalo.
trditev: UNI-ULFKKT-MAT/vektorji#razdalja-izpeljava
besedilo: »*Izpeljava:* naj bo $T_0$ poljubna točka ravnine. Razdalja je dolžina projekcije vektorja $\overrightarrow{T_0T_1}$ na normalo, torej $\frac{|\vec{n} \cdot (\vec{r}_1 - \vec{r}_0)|}{|\vec{n}|}$; ker je $\vec{n} \cdot \vec{r}_0 = d$, je števec enak $|ax_1 + by_1 + cz_1 - d|$.« -/
theorem razdalja_izpeljava (n r₀ r₁ : V) (d : ℝ) (hn : n ≠ 0) (h : sk n r₀ = d) :
    dol ((sk (r₁ - r₀) n / dol n ^ 2) • n) = |sk n (r₁ - r₀)| / dol n ∧ |sk n (r₁ - r₀)| = |n.1 * r₁.1 + n.2.1 * r₁.2.1 + n.2.2 * r₁.2.2 - d| := by
  have hp := dp hn
  constructor
  · rw [dsm, abs_div, abs_of_pos (by positivity : 0 < dol n ^ 2), show sk (r₁ - r₀) n = sk n (r₁ - r₀) by rz]; field_simp
  · rw [← h]; congr 1; rz

example := razdalja_izpeljava (1, 0, 0) 0 (1, 1, 1) 0 (by simp) (by simp [sk])

/-- Kot med ravninama (kot med normalama ali njegov suplement) in med premico ter ravnino (α = |π/2 − kot(s, n)|).
trditev: UNI-ULFKKT-MAT/vektorji#koti-ravnin
besedilo: »Kot med dvema ravninama je kot med normalama (če je ta top, vzamemo njegov suplement); kot $\alpha$ med premico in ravnino izračunamo iz $\sin\alpha = \dfrac{|\vec{s} \cdot \vec{n}|}{|\vec{s}|\,|\vec{n}|}$.« -/
theorem koti_ravnin (n m : V) (hn : n ≠ 0) (hm : m ≠ 0) (φ : ℝ) (h : Kot n m φ) : (φ ≤ π / 2 → Real.cos φ = |sk n m| / (dol n * dol m)) ∧
    (π / 2 < φ → Real.cos (π - φ) = |sk n m| / (dol n * dol m) ∧ π - φ < π / 2) ∧ Real.sin |π / 2 - φ| = |sk n m| / (dol n * dol m) := by
  have h0 := mul_pos (dp hn) (dp hm)
  have h1 := h.1
  have e : |sk n m| / (dol n * dol m) = |Real.cos φ| := by
    rw [← ((kotsk n m φ).mp h).2, abs_mul, abs_of_pos h0, mul_div_cancel_left₀ _ h0.ne']
  have c1 : φ ≤ π / 2 → 0 ≤ Real.cos φ := fun h => Real.cos_nonneg_of_mem_Icc ⟨by linarith [h1.1, Real.pi_pos], h⟩
  have c2 : π / 2 ≤ φ → Real.cos φ ≤ 0 := fun h => Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith [h1.2, Real.pi_pos])
  rw [e]
  refine ⟨fun h => (abs_of_nonneg (c1 h)).symm, fun h => ⟨by rw [Real.cos_pi_sub, abs_of_nonpos (c2 h.le)], by linarith⟩, ?_⟩
  rcases le_total φ (π / 2) with h | h
  · rw [abs_of_nonneg (by linarith), Real.sin_pi_div_two_sub, abs_of_nonneg (c1 h)]
  · rw [abs_of_nonpos (by linarith), Real.sin_neg, Real.sin_pi_div_two_sub, abs_of_nonpos (c2 h)]

example := koti_ravnin (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90
example := (koti_ravnin (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90).1 le_rfl
example := (koti_ravnin (1, 0, 0) (-1, 0, 0) (by simp) (by simp) π (by
  rw [kotsk]; exact ⟨⟨Real.pi_pos.le, le_rfl⟩, by simp [dol, sk]⟩)).2.1 (by linarith [Real.pi_pos])

/-- Vzporedni premici.
trditev: UNI-ULFKKT-MAT/vektorji#lega-vzporedni
besedilo: »**vzporedni** (ali sovpadata), če je $\vec{s}_1 \times \vec{s}_2 = \vec{0}$,« -/
theorem lega_vzporedni (s₁ s₂ : V) (h1 : s₁ ≠ 0) : vek s₁ s₂ = 0 ↔ ∃ m : ℝ, s₂ = m • s₁ := (vek0 h1).symm

example := lega_vzporedni (1, 0, 0) (1, 0, 0) (by simp)

/-- pomozno -/
theorem sek {s₁ s₂ : V} (h : vek s₁ s₂ ≠ 0) (T₁ T₂ : V) : mes s₁ s₂ (T₂ - T₁) = 0 ↔ ∃ t u : ℝ, T₁ + t • s₁ = T₂ + u • s₂ := by
  constructor
  · intro h0
    obtain ⟨α, β, e⟩ := dec h (T₂ - T₁)
    rw [h0, zero_div, zero_smul, add_zero] at e
    refine ⟨α, -β, ?_⟩
    rw [eq_add_of_sub_eq e, neg_smul]; abel
  · rintro ⟨t, u, e⟩
    have : T₂ - T₁ = t • s₁ - u • s₂ := by rw [sub_eq_sub_iff_add_eq_add, ← e]; abel
    rw [this]; rz

/-- Nevzporedni premici se sekata natanko tedaj, ko je mešani produkt 0.
trditev: UNI-ULFKKT-MAT/vektorji#lega-sekajoci
besedilo: »**sekajoči se**, če nista vzporedni in je mešani produkt $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) = 0$ (vsi trije vektorji ležijo v isti ravnini, zato tudi obe premici; dve nevzporedni premici v isti ravnini pa se sekata),« -/
theorem lega_sekajoci (s₁ s₂ T₁ T₂ : V) (h : vek s₁ s₂ ≠ 0) : (mes s₁ s₂ (T₂ - T₁) = 0 ↔ ∃ t u : ℝ, T₁ + t • s₁ = T₂ + u • s₂) ∧
    (mes s₁ s₂ (T₂ - T₁) = 0 ↔ ∃ n : V, n ≠ 0 ∧ sk n s₁ = 0 ∧ sk n s₂ = 0 ∧ sk n (T₂ - T₁) = 0) := ⟨sek h T₁ T₂, (kopl _ _ _).2⟩

example := lega_sekajoci (1, 0, 0) (0, 1, 0) 0 (1, 1, 1) (by simp [vek])

/-- Mimobežni premici: nevzporedni brez skupne točke; zgled dveh robov kocke; v nobeni ravnini n · r = d jih ni.
trditev: UNI-ULFKKT-MAT/vektorji#lega-mimobezni
besedilo: »**mimobežni**, če nista vzporedni in je $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) \neq 0$; take premice v ravnini ne obstajajo, v prostoru pa so pogoste (npr. dva nevzporedna robova kocke, ki se ne stikata).« -/
theorem lega_mimobezni : (∀ s₁ s₂ T₁ T₂ : V, vek s₁ s₂ ≠ 0 → (mes s₁ s₂ (T₂ - T₁) ≠ 0 ↔ ¬ ∃ t u : ℝ, T₁ + t • s₁ = T₂ + u • s₂)) ∧
    (∀ (n s₁ s₂ T₁ T₂ : V) (d : ℝ), n ≠ 0 → (∀ t : ℝ, sk n (T₁ + t • s₁) = d) → (∀ u : ℝ, sk n (T₂ + u • s₂) = d) → mes s₁ s₂ (T₂ - T₁) = 0) ∧
    (vek (1, 0, 0) (0, 1, 0) ≠ 0 ∧ mes (1, 0, 0) (0, 1, 0) ((0, 0, 1) - (0, 0, 0)) ≠ 0) := by
  refine ⟨fun s₁ s₂ T₁ T₂ h => not_congr (sek h T₁ T₂), fun n s₁ s₂ T₁ T₂ d hn h1 h2 => ?_, by simp [vek], by simp [mes, sk, vek]⟩
  have a := h1 0; have b := h1 1; have c := h2 0; have e := h2 1
  simp only [sk, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at a b c e
  refine (kopl _ _ _).2.2 ⟨n, hn, ?_, ?_, ?_⟩ <;> simp only [sk, Prod.fst_sub, Prod.snd_sub] <;> linarith

example := lega_mimobezni.1 (1, 0, 0) (0, 1, 0) 0 (1, 1, 1) (by simp [vek])
example := lega_mimobezni.2.1 (0, 0, 1) (1, 0, 0) (0, 1, 0) (0, 0, 2) (1, 1, 2) 2 (by simp) (by simp [sk]) (by simp [sk])

/-- pomozno -/
theorem dtp {s : V} (hs : s ≠ 0) (T T₀ : V) : IsLeast {x | ∃ t : ℝ, x = dol (T - (T₀ + t • s))} (dol (vek s (T - T₀)) / dol s) := by
  have hp := dp hs
  have hq := (skp hs).ne'
  constructor
  · refine ⟨sk s (T - T₀) / sk s s, ?_⟩
    rw [← sub_sub, div_eq_iff hp.ne']
    refine (pow_left_inj₀ (dn _) (mul_nonneg (dn _) hp.le) two_ne_zero).mp ?_
    generalize T - T₀ = w
    have e : ∀ t : ℝ, dol (w - t • s) ^ 2 = dol w ^ 2 - 2 * t * sk s w + t ^ 2 * dol s ^ 2 := fun t => by rw [d2, d2, d2]; rz
    rw [mul_pow, e, lag, d2 s]; field_simp; ring
  · rintro _ ⟨t, rfl⟩
    rw [div_le_iff₀ hp]
    refine (pow_le_pow_iff_left₀ (dn _) (mul_nonneg (dn _) hp.le) two_ne_zero).mp ?_
    have : vek s (T - T₀) = vek s (T - (T₀ + t • s)) := by apply vx <;> rz
    rw [this, lag, mul_pow]; nlinarith [sq_nonneg (sk s (T - (T₀ + t • s)))]

/-- Razdalja točke do premice.
trditev: UNI-ULFKKT-MAT/vektorji#razdalja-premica
besedilo: »$$d = \frac{|\vec{s} \times \overrightarrow{T_0T}|}{|\vec{s}|}.$$« -/
theorem razdalja_premica (s T T₀ : V) (hs : s ≠ 0) :
    IsLeast {x | ∃ t : ℝ, x = dol (T - (T₀ + t • s))} (dol (vek s (T - T₀)) / dol s) := dtp hs T T₀

example := razdalja_premica (1, 0, 0) (1, 1, 1) 0 (by simp)

/-- pomozno -/
theorem dmim {s₁ s₂ : V} (h : vek s₁ s₂ ≠ 0) (T₁ T₂ : V) :
    IsLeast {x | ∃ t u : ℝ, x = dol ((T₂ + u • s₂) - (T₁ + t • s₁))} (|mes s₁ s₂ (T₂ - T₁)| / dol (vek s₁ s₂)) := by
  have hp := dp h
  constructor
  · obtain ⟨α, β, e⟩ := dec h (T₂ - T₁)
    refine ⟨α, -β, ?_⟩
    have : (T₂ + (-β) • s₂) - (T₁ + α • s₁) = (mes s₁ s₂ (T₂ - T₁) / sk (vek s₁ s₂) (vek s₁ s₂)) • vek s₁ s₂ := by
      have e2 : (T₂ + (-β) • s₂) - (T₁ + α • s₁) = (T₂ - T₁) - (α • s₁ + β • s₂) := by rw [neg_smul]; abel
      rw [e2]; nth_rewrite 1 [e]; abel
    rw [this, dsm, abs_div, abs_of_pos (skp h), ← d2]; field_simp
  · rintro _ ⟨t, u, rfl⟩
    rw [div_le_iff₀ hp]
    have : mes s₁ s₂ (T₂ - T₁) = sk ((T₂ + u • s₂) - (T₁ + t • s₁)) (vek s₁ s₂) := by rz
    rw [this]; exact cs _ _

/-- Razdalja med mimobežnicama.
trditev: UNI-ULFKKT-MAT/vektorji#razdalja-mimobeznic
besedilo: »Razdalja med mimobežnicama pa je višina paralelepipeda (prostornina, deljena s ploščino osnovne ploskve): $d = \dfrac{|(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2})|}{|\vec{s}_1 \times \vec{s}_2|}$.« -/
theorem razdalja_mimobeznic (s₁ s₂ T₁ T₂ : V) (h : vek s₁ s₂ ≠ 0) :
    IsLeast {x | ∃ t u : ℝ, x = dol ((T₂ + u • s₂) - (T₁ + t • s₁))} (|mes s₁ s₂ (T₂ - T₁)| / dol (vek s₁ s₂)) := dmim h T₁ T₂

example := razdalja_mimobeznic (1, 0, 0) (0, 1, 0) 0 (0, 0, 1) (by simp [vek])

/-! ## Primer 1 -/

/-- Formule primera 1.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-formule
besedilo: »$|\vec{a}| = \sqrt{a_1^2 + a_2^2 + a_3^2}$, $\vec{a} \cdot \vec{b} = a_1b_1 + a_2b_2 + a_3b_3$, $\cos\varphi = \dfrac{\vec{a} \cdot \vec{b}}{|\vec{a}|\,|\vec{b}|}$« -/
theorem primer1_formule (a₁ a₂ a₃ b₁ b₂ b₃ φ : ℝ) (ha : ((a₁, a₂, a₃) : V) ≠ 0) (hb : ((b₁, b₂, b₃) : V) ≠ 0)
    (h : Kot (a₁, a₂, a₃) (b₁, b₂, b₃) φ) : dol (a₁, a₂, a₃) = √(a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) ∧
    sk (a₁, a₂, a₃) (b₁, b₂, b₃) = a₁ * b₁ + a₂ * b₂ + a₃ * b₃ ∧
    Real.cos φ = sk (a₁, a₂, a₃) (b₁, b₂, b₃) / (dol (a₁, a₂, a₃) * dol (b₁, b₂, b₃)) :=
  ⟨dolzina _ _ _, rfl, kot_formula _ _ ha hb φ h⟩

example := primer1_formule 1 0 0 0 1 0 _ (by simp) (by simp) k90

/-- pomozno -/
theorem p1d : dol (1, 2, 2) = 3 ∧ dol (3, 0, 4) = 5 ∧ sk (1, 2, 2) (3, 0, 4) = 11 :=
  ⟨dv (by norm_num) (by norm_num [sk]), dv (by norm_num) (by norm_num [sk]), by norm_num [sk]⟩

/-- Dolžini.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-dolzini
besedilo: »$|\vec{a}| = \sqrt{1 + 4 + 4} = \sqrt{9} = 3$, $|\vec{b}| = \sqrt{9 + 0 + 16} = 5$.« -/
theorem primer1_dolzini : dol (1, 2, 2) = √(1 + 4 + 4) ∧ √(1 + 4 + 4) = √9 ∧ √9 = 3 ∧ dol (3, 0, 4) = √(9 + 0 + 16) ∧ √(9 + 0 + 16) = 5 := by
  refine ⟨by rw [dolzina]; norm_num, by norm_num, ?_, by rw [dolzina]; norm_num, ?_⟩
  · rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (9 : ℝ) + 0 + 16 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Skalarni produkt.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-skalarni
besedilo: »$\vec{a} \cdot \vec{b} = 1 \cdot 3 + 2 \cdot 0 + 2 \cdot 4 = 11$.« -/
theorem primer1_skalarni : sk (1, 2, 2) (3, 0, 4) = 1 * 3 + 2 * 0 + 2 * 4 ∧ (1 : ℝ) * 3 + 2 * 0 + 2 * 4 = 11 := ⟨rfl, by norm_num⟩

/-- pomozno -/
theorem p1kot : Kot (1, 2, 2) (3, 0, 4) (Real.arccos (11 / 15)) := by
  rw [kota (by simp) (by simp), p1d.1, p1d.2.1, p1d.2.2]; norm_num

/-- Kosinus kota.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-kosinus
besedilo: »$\cos\varphi = \dfrac{11}{3 \cdot 5} = \dfrac{11}{15} \approx 0{,}733$.« -/
theorem primer1_kosinus (φ : ℝ) (h : Kot (1, 2, 2) (3, 0, 4) φ) : Real.cos φ = 11 / (3 * 5) ∧ (11 : ℝ) / (3 * 5) = 11 / 15 ∧
    |(11 : ℝ) / 15 - 0.733| < 0.0005 := by
  refine ⟨?_, by norm_num, by norm_num [abs_lt]⟩
  rw [kot_formula _ _ (by simp) (by simp) φ h, p1d.1, p1d.2.1, p1d.2.2]

example := primer1_kosinus _ p1kot

/-- pomozno -/
theorem p1m : 0.7475 < Real.arccos (11 / 15) ∧ Real.arccos (11 / 15) < 0.7477 := by
  have h : Real.arccos (11 / 15) = Real.arctan (√104 / 11) := by
    rw [Real.arccos_eq_arctan (by norm_num), show 1 - (11 / 15 : ℝ) ^ 2 = 104 / 15 ^ 2 by norm_num, Real.sqrt_div (by norm_num),
      Real.sqrt_sq (by norm_num)]
    congr 1; field_simp
  have a1 : 0.92708 < √104 / 11 := by rw [lt_div_iff₀ (by norm_num), Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : √104 / 11 < 0.9271 := by rw [div_lt_iff₀ (by norm_num), Real.sqrt_lt' (by norm_num)]; norm_num
  rw [h]; exact am1 a1 a2 (by norm_num) (by norm_num) (by norm_num)

/-- Kot v stopinjah in radianih.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-kot
besedilo: »$\varphi = \arccos\frac{11}{15} \approx 42{,}8^\circ$ (v radianih $\approx 0{,}748$).« -/
theorem primer1_kot : Kot (1, 2, 2) (3, 0, 4) (Real.arccos (11 / 15)) ∧ |Real.arccos (11 / 15) * (180 / π) - 42.8| < 0.05 ∧
    |Real.arccos (11 / 15) - 0.748| < 0.0005 := by
  have h := p1m
  refine ⟨p1kot, ?_, by rw [abs_lt]; constructor <;> linarith⟩
  apply stop <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

/-- Odgovor primera 1.
trditev: UNI-ULFKKT-MAT/vektorji#primer1-odgovor
besedilo: »Odgovor: $|\vec{a}| = 3$, $|\vec{b}| = 5$, $\vec{a} \cdot \vec{b} = 11$, vektorja oklepata kot približno $42{,}8^\circ$.« -/
theorem primer1_odgovor : dol (1, 2, 2) = 3 ∧ dol (3, 0, 4) = 5 ∧ sk (1, 2, 2) (3, 0, 4) = 11 ∧
    ∃ φ, Kot (1, 2, 2) (3, 0, 4) φ ∧ |φ * (180 / π) - 42.8| < 0.05 := ⟨p1d.1, p1d.2.1, p1d.2.2, _, p1kot, primer1_kot.2.1⟩

/-! ## Primer 2 -/

/-- Formule primera 2.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-formule
besedilo: »$S = \frac{1}{2}\,|\overrightarrow{AB} \times \overrightarrow{AC}|$, $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$, ravnina $\vec{n} \cdot (\vec{r} - \vec{r}_A) = 0$« -/
theorem primer2_formule (A B C r : V) (φ : ℝ) (h : Kot (B - A) (C - A) φ) :
    1 / 2 * (dol (B - A) * (dol (C - A) * Real.sin φ)) = 1 / 2 * dol (vek (B - A) (C - A)) ∧
    (sk (vek (B - A) (C - A)) (r - A) = 0 ↔ sk (vek (B - A) (C - A)) r = sk (vek (B - A) (C - A)) A) := by
  refine ⟨ploscina_trikotnika A B C φ h, ?_⟩
  have : ∀ n : V, sk n (r - A) = sk n r - sk n A := fun n => by rz
  rw [this, sub_eq_zero]

example := primer2_formule 0 (1, 0, 0) (0, 1, 0) 0 _ (by simpa using k90)

/-- pomozno -/
theorem p2v : ((0, 2, 0) : V) - (1, 0, 0) = (-1, 2, 0) ∧ ((0, 0, 3) : V) - (1, 0, 0) = (-1, 0, 3) ∧ vek (-1, 2, 0) (-1, 0, 3) = (6, 3, 2) := by
  refine ⟨?_, ?_, ?_⟩ <;> apply vx <;> norm_num [vek]

/-- AB in AC.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-vektorja
besedilo: »$\overrightarrow{AB} = (0 - 1, 2 - 0, 0 - 0) = (-1, 2, 0)$, $\overrightarrow{AC} = (-1, 0, 3)$.« -/
theorem primer2_vektorja : ((0, 2, 0) : V) - (1, 0, 0) = (0 - 1, 2 - 0, 0 - 0) ∧ ((0 - 1, 2 - 0, 0 - 0) : V) = (-1, 2, 0) ∧
    ((0, 0, 3) : V) - (1, 0, 0) = (-1, 0, 3) := ⟨rfl, by norm_num, p2v.2.1⟩

/-- AB × AC.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-vektorski
besedilo: »$\overrightarrow{AB} \times \overrightarrow{AC} = (2 \cdot 3 - 0 \cdot 0,\ 0 \cdot (-1) - (-1) \cdot 3,\ (-1) \cdot 0 - 2 \cdot (-1)) = (6, 3, 2)$.« -/
theorem primer2_vektorski : vek (-1, 2, 0) (-1, 0, 3) = (2 * 3 - 0 * 0, 0 * (-1) - (-1) * 3, (-1) * 0 - 2 * (-1)) ∧
    ((2 * 3 - 0 * 0, 0 * (-1) - (-1) * 3, (-1) * 0 - 2 * (-1)) : V) = (6, 3, 2) := ⟨rfl, by norm_num⟩

/-- Preizkus pravokotnosti.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-preizkus
besedilo: »Preizkus pravokotnosti: $(6, 3, 2) \cdot (-1, 2, 0) = -6 + 6 + 0 = 0$ in $(6, 3, 2) \cdot (-1, 0, 3) = -6 + 0 + 6 = 0$.« -/
theorem primer2_preizkus : (sk (6, 3, 2) (-1, 2, 0) = -6 + 6 + 0 ∧ (-6 : ℝ) + 6 + 0 = 0) ∧
    sk (6, 3, 2) (-1, 0, 3) = -6 + 0 + 6 ∧ (-6 : ℝ) + 0 + 6 = 0 := by norm_num [sk]

/-- pomozno -/
theorem d632 : dol (6, 3, 2) = 7 := dv (by norm_num) (by norm_num [sk])

/-- Ploščina.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-ploscina
besedilo: »$|(6, 3, 2)| = \sqrt{36 + 9 + 4} = \sqrt{49} = 7$, zato $S = \frac{7}{2} = 3{,}5$.« -/
theorem primer2_ploscina : dol (6, 3, 2) = √(36 + 9 + 4) ∧ √(36 + 9 + 4) = √49 ∧ √49 = 7 ∧
    1 / 2 * dol (vek ((0, 2, 0) - (1, 0, 0)) ((0, 0, 3) - (1, 0, 0))) = 7 / 2 ∧ (7 : ℝ) / 2 = 3.5 := by
  refine ⟨by rw [dolzina]; norm_num, by norm_num, ?_, by rw [p2v.1, p2v.2.1, p2v.2.2, d632]; norm_num, by norm_num⟩
  rw [show (49 : ℝ) = 7 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Enačba ravnine.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-ravnina
besedilo: »Ravnina: $6x + 3y + 2z = d$, z vstavljeno točko $A$ dobimo $d = 6$. Preizkus: $B$ da $3 \cdot 2 = 6$, $C$ da $2 \cdot 3 = 6$.« -/
theorem primer2_ravnina (d : ℝ) : ((6 : ℝ) * 1 + 3 * 0 + 2 * 0 = d ↔ d = 6) ∧ ((6 : ℝ) * 0 + 3 * 2 + 2 * 0 = 3 * 2 ∧ (3 : ℝ) * 2 = 6) ∧
    (6 : ℝ) * 0 + 3 * 0 + 2 * 3 = 2 * 3 ∧ (2 : ℝ) * 3 = 6 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Odgovor primera 2.
trditev: UNI-ULFKKT-MAT/vektorji#primer2-odgovor
besedilo: »Odgovor: ploščina trikotnika je $3{,}5$ (kvadratnih enot), ravnina ima enačbo $6x + 3y + 2z = 6$.« -/
theorem primer2_odgovor : 1 / 2 * dol (vek ((0, 2, 0) - (1, 0, 0)) ((0, 0, 3) - (1, 0, 0))) = 3.5 ∧
    ∀ x y z : ℝ, sk (vek ((0, 2, 0) - (1, 0, 0)) ((0, 0, 3) - (1, 0, 0))) ((x, y, z) - (1, 0, 0)) = 0 ↔ 6 * x + 3 * y + 2 * z = 6 := by
  rw [p2v.1, p2v.2.1, p2v.2.2, d632]
  refine ⟨by norm_num, fun x y z => ?_⟩
  simp only [sk, Prod.fst_sub, Prod.snd_sub]
  constructor <;> intro h <;> linarith

/-! ## Primer 3 -/

/-- pomozno -/
theorem p3v : ((3, 1, 1) : V) - (1, 1, 0) = (2, 0, 1) ∧ ((1, 4, 1) : V) - (1, 1, 0) = (0, 3, 1) ∧ ((2, 2, 5) : V) - (1, 1, 0) = (1, 1, 5) ∧
    vek (2, 0, 1) (0, 3, 1) = (-3, -2, 6) ∧ dol (-3, -2, 6) = 7 := by
  refine ⟨?_, ?_, ?_, ?_, dv (by norm_num) (by norm_num [sk])⟩ <;> apply vx <;> norm_num [vek]

/-- Formule primera 3 (višina v = |n · AD|/|n| je razdalja D od ravnine ABC).
trditev: UNI-ULFKKT-MAT/vektorji#primer3-formule
besedilo: »$V = \frac{1}{6}\,|(\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD})|$, $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$, $v = \dfrac{|\vec{n} \cdot \overrightarrow{AD}|}{|\vec{n}|}$, premica $\vec{r} = \vec{r}_D + t\,\vec{n}$, $d(T_1, \Sigma) = \dfrac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}$« -/
theorem primer3_formule (A B C D : V) (hn : vek (B - A) (C - A) ≠ 0) (a b c d x₁ y₁ z₁ : ℝ) (h : ((a, b, c) : V) ≠ 0) :
    (∀ ψ, Kot (D - A) (vek (B - A) (C - A)) ψ → 1 / 3 * (1 / 2 * dol (vek (B - A) (C - A))) * (dol (D - A) * |Real.cos ψ|) =
      1 / 6 * |mes (B - A) (C - A) (D - A)|) ∧
    IsLeast {x | ∃ P, sk (vek (B - A) (C - A)) P = sk (vek (B - A) (C - A)) A ∧ x = dol (D - P)}
      (|sk (vek (B - A) (C - A)) (D - A)| / dol (vek (B - A) (C - A))) ∧
    IsLeast {r | ∃ P : V, a * P.1 + b * P.2.1 + c * P.2.2 = d ∧ r = dol ((x₁, y₁, z₁) - P)}
      (|a * x₁ + b * y₁ + c * z₁ - d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  refine ⟨fun ψ hψ => (prostornina _ _ _ ψ hψ).2.2.2, ?_, razdalja_ravnina a b c d x₁ y₁ z₁ h⟩
  have := dnv hn D (sk (vek (B - A) (C - A)) A)
  rwa [show sk (vek (B - A) (C - A)) (D - A) = sk (vek (B - A) (C - A)) D - sk (vek (B - A) (C - A)) A by rz]

example := primer3_formule 0 (1, 0, 0) (0, 1, 0) (0, 0, 1) (by simp [vek]) 1 0 0 0 1 1 1 (by simp)
example := (primer3_formule 0 (1, 0, 0) (0, 1, 0) (0, 0, 1) (by simp [vek]) 1 0 0 0 1 1 1 (by simp)).1 0 (by simpa using k0z)

/-- Vektorji robov.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-robovi
besedilo: »$\overrightarrow{AB} = (2, 0, 1)$, $\overrightarrow{AC} = (0, 3, 1)$, $\overrightarrow{AD} = (1, 1, 5)$.« -/
theorem primer3_robovi : ((3, 1, 1) : V) - (1, 1, 0) = (2, 0, 1) ∧ ((1, 4, 1) : V) - (1, 1, 0) = (0, 3, 1) ∧
    ((2, 2, 5) : V) - (1, 1, 0) = (1, 1, 5) := ⟨p3v.1, p3v.2.1, p3v.2.2.1⟩

/-- pomozno -/
theorem p3m : mes (2, 0, 1) (0, 3, 1) (1, 1, 5) = 25 := by norm_num [mes, sk, vek]

/-- Mešani produkt.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-mesani
besedilo: »Mešani produkt: $\begin{vmatrix} 2 & 0 & 1 \\ 0 & 3 & 1 \\ 1 & 1 & 5 \end{vmatrix} = 2(15 - 1) - 0 + 1(0 - 3) = 28 - 3 = 25$.« -/
theorem primer3_mesani : mes (2, 0, 1) (0, 3, 1) (1, 1, 5) = !![(2 : ℝ), 0, 1; 0, 3, 1; 1, 1, 5].det ∧
    !![(2 : ℝ), 0, 1; 0, 3, 1; 1, 1, 5].det = 2 * (15 - 1) - 0 + 1 * (0 - 3) ∧ (2 : ℝ) * (15 - 1) - 0 + 1 * (0 - 3) = 28 - 3 ∧
    (28 : ℝ) - 3 = 25 := by
  refine ⟨mdet _ _ _, by rw [Matrix.det_fin_three]; simp; norm_num, by norm_num, by norm_num⟩

/-- Prostornina tetraedra.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-prostornina
besedilo: »$V = \frac{25}{6} \approx 4{,}17$.« -/
theorem primer3_prostornina : 1 / 6 * |mes (2, 0, 1) (0, 3, 1) (1, 1, 5)| = 25 / 6 ∧ |(25 : ℝ) / 6 - 4.17| < 0.005 := by
  rw [p3m]; constructor <;> norm_num [abs_of_pos, abs_lt]

/-- Normala.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-normala
besedilo: »Normala: $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC} = (0 \cdot 1 - 1 \cdot 3,\ 1 \cdot 0 - 2 \cdot 1,\ 2 \cdot 3 - 0 \cdot 0) = (-3, -2, 6)$, $|\vec{n}| = \sqrt{9 + 4 + 36} = 7$.« -/
theorem primer3_normala : vek (2, 0, 1) (0, 3, 1) = (0 * 1 - 1 * 3, 1 * 0 - 2 * 1, 2 * 3 - 0 * 0) ∧
    ((0 * 1 - 1 * 3, 1 * 0 - 2 * 1, 2 * 3 - 0 * 0) : V) = (-3, -2, 6) ∧ dol (-3, -2, 6) = √(9 + 4 + 36) ∧ √(9 + 4 + 36) = 7 := by
  have h : √(9 + 4 + 36) = 7 := by rw [show (9 : ℝ) + 4 + 36 = 7 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨rfl, by norm_num, by rw [h, p3v.2.2.2.2], h⟩

/-- Višina.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-visina
besedilo: »Višina: $v = \dfrac{|\vec{n} \cdot \overrightarrow{AD}|}{|\vec{n}|} = \dfrac{|-3 - 2 + 30|}{7} = \dfrac{25}{7} \approx 3{,}57$.« -/
theorem primer3_visina : |sk (-3, -2, 6) (1, 1, 5)| / dol (-3, -2, 6) = |-3 - 2 + 30| / 7 ∧ |(-3 : ℝ) - 2 + 30| / 7 = 25 / 7 ∧
    |(25 : ℝ) / 7 - 3.57| < 0.005 := by
  refine ⟨by rw [p3v.2.2.2.2]; norm_num [sk], by norm_num [abs_of_pos], by norm_num [abs_lt]⟩

/-- Preizkus prostornine.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-preizkus
besedilo: »Preizkus: ploščina osnovne ploskve je $\frac{1}{2} \cdot 7 = 3{,}5$ in $V = \frac{1}{3} \cdot 3{,}5 \cdot \frac{25}{7} = \frac{25}{6}$.« -/
theorem primer3_preizkus : 1 / 2 * dol (vek (2, 0, 1) (0, 3, 1)) = 1 / 2 * 7 ∧ (1 : ℝ) / 2 * 7 = 3.5 ∧
    (1 : ℝ) / 3 * 3.5 * (25 / 7) = 25 / 6 := by
  refine ⟨by rw [p3v.2.2.2.1, p3v.2.2.2.2], by norm_num, by norm_num⟩

/-- pomozno -/
theorem p3pr (x y z : ℝ) : (∃ t : ℝ, ((x, y, z) : V) = (2, 2, 5) + t • ((-3, -2, 6) : V)) ↔
    (x - 2) / (-3) = (y - 2) / (-2) ∧ (y - 2) / (-2) = (z - 5) / 6 :=
  premica x y z 2 2 5 (-3) (-2) 6 (by norm_num) (by norm_num) (by norm_num)

/-- Pravokotnica skozi D.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-premica
besedilo: »Premica skozi $D$ s smerjo normale: $\vec{r} = (2, 2, 5) + t(-3, -2, 6)$, oziroma $\dfrac{x - 2}{-3} = \dfrac{y - 2}{-2} = \dfrac{z - 5}{6}$.« -/
theorem primer3_premica (x y z : ℝ) : (∃ t : ℝ, ((x, y, z) : V) = (2, 2, 5) + t • ((-3, -2, 6) : V)) ↔
    (x - 2) / (-3) = (y - 2) / (-2) ∧ (y - 2) / (-2) = (z - 5) / 6 := p3pr x y z

/-- Ravnina ABC.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-ravnina
besedilo: »Ravnina $ABC$: $-3x - 2y + 6z = d$; točka $A$ da $d = -3 - 2 + 0 = -5$, torej $-3x - 2y + 6z = -5$ (preizkus: $B$ da $-9 - 2 + 6 = -5$).« -/
theorem primer3_ravnina : (∀ d : ℝ, (-3 * 1 - 2 * 1 + 6 * 0 = d ↔ d = -3 - 2 + 0)) ∧ (-3 : ℝ) - 2 + 0 = -5 ∧
    (∀ x y z : ℝ, sk (-3, -2, 6) ((x, y, z) - (1, 1, 0)) = 0 ↔ -3 * x - 2 * y + 6 * z = -5) ∧
    (-3 : ℝ) * 3 - 2 * 1 + 6 * 1 = -9 - 2 + 6 ∧ (-9 : ℝ) - 2 + 6 = -5 := by
  refine ⟨fun d => by constructor <;> intro h <;> linarith, by norm_num, fun x y z => ?_, by norm_num, by norm_num⟩
  simp only [sk, Prod.fst_sub, Prod.snd_sub]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem p3n : ((-3, -2, 6) : V) ≠ 0 := by simp

/-- pomozno -/
theorem p3e (E : V) : IsLeast {x | ∃ P, sk (-3, -2, 6) P = -5 ∧ x = dol (E - P)} (|sk (-3, -2, 6) E + 5| / 7) := by
  have := dnv p3n E (-5)
  rwa [p3v.2.2.2.2, sub_neg_eq_add] at this

/-- pomozno -/
theorem p3me (E : V) : mes (2, 0, 1) (0, 3, 1) (E - (1, 1, 0)) = sk (-3, -2, 6) E + 5 := by
  simp only [mes, sk, vek, Prod.fst_sub, Prod.snd_sub]; ring

/-- Enaka prostornina natanko pri enaki razdalji od ravnine ABC (25/7).
trditev: UNI-ULFKKT-MAT/vektorji#primer3-enaka-prostornina
besedilo: »Tetraedra $ABCD$ in $ABCE$ imata skupno osnovno ploskev $ABC$, zato imata enako prostornino natanko tedaj, ko je $E$ enako oddaljena od ravnine $ABC$ kot $D$: $d(E, ABC) = \frac{25}{7}$.« -/
theorem primer3_enaka_prostornina (E : V) (r : ℝ) (h : IsLeast {x | ∃ P, sk (-3, -2, 6) P = -5 ∧ x = dol (E - P)} r) :
    (1 / 6 * |mes (2, 0, 1) (0, 3, 1) (E - (1, 1, 0))| = 1 / 6 * |mes (2, 0, 1) (0, 3, 1) (1, 1, 5)| ↔ r = 25 / 7) ∧
    IsLeast {x | ∃ P, sk (-3, -2, 6) P = -5 ∧ x = dol ((2, 2, 5) - P)} (25 / 7) := by
  constructor
  · rw [h.unique (p3e E), p3me, p3m, abs_of_pos (show (0 : ℝ) < 25 by norm_num)]
    constructor <;> intro h <;> linarith
  · have := p3e (2, 2, 5)
    norm_num [sk, abs_of_pos] at this ⊢; exact this

example := primer3_enaka_prostornina (2, 2, 5) (25 / 7) (by have := p3e (2, 2, 5); norm_num [sk, abs_of_pos] at this ⊢; exact this)

/-- pomozno -/
theorem p3z (z : ℝ) : |6 * z + 5| = 25 ↔ z = 10 / 3 ∨ z = -5 := by
  rw [abs_eq (by norm_num)]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; rw [h]; norm_num
  · right; rw [h]; norm_num

/-- Točke E na osi z.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-tocke-e
besedilo: »Za $E(0, 0, z)$ je $d(E, ABC) = \dfrac{|6z + 5|}{7}$. Iz $|6z + 5| = 25$ sledi $6z + 5 = 25$ ali $6z + 5 = -25$, torej $z = \frac{10}{3}$ ali $z = -5$.« -/
theorem primer3_tocke_e (z : ℝ) : IsLeast {x | ∃ P, sk (-3, -2, 6) P = -5 ∧ x = dol ((0, 0, z) - P)} (|6 * z + 5| / 7) ∧
    (|6 * z + 5| = 25 ↔ 6 * z + 5 = 25 ∨ 6 * z + 5 = -25) ∧ (|6 * z + 5| = 25 ↔ z = 10 / 3 ∨ z = -5) := by
  refine ⟨?_, abs_eq (by norm_num), p3z z⟩
  have := p3e (0, 0, z)
  rwa [show sk (-3, -2, 6) (0, 0, z) = 6 * z by simp [sk]] at this

/-- Preizkus z mešanim produktom.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-preizkus-e
besedilo: »Preizkus z mešanim produktom za $E(0, 0, -5)$: $\overrightarrow{AE} = (-1, -1, -5)$, $(\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AE}) = \vec{n} \cdot \overrightarrow{AE} = 3 + 2 - 30 = -25$, zato je prostornina $\frac{25}{6}$. Točki ležita na nasprotnih straneh ravnine (predznak $-25$ proti $+25$).« -/
theorem primer3_preizkus_e : ((0, 0, -5) : V) - (1, 1, 0) = (-1, -1, -5) ∧
    mes (2, 0, 1) (0, 3, 1) (-1, -1, -5) = sk (-3, -2, 6) (-1, -1, -5) ∧ sk (-3, -2, 6) (-1, -1, -5) = 3 + 2 - 30 ∧ (3 : ℝ) + 2 - 30 = -25 ∧
    1 / 6 * |mes (2, 0, 1) (0, 3, 1) (-1, -1, -5)| = 25 / 6 ∧
    (sk (-3, -2, 6) (0, 0, -5) - -5 < 0 ∧ 0 < sk (-3, -2, 6) (2, 2, 5) - -5) := by
  have h : mes (2, 0, 1) (0, 3, 1) (-1, -1, -5) = -25 := by norm_num [mes, sk, vek]
  refine ⟨by apply vx <;> norm_num, by rw [h]; norm_num [sk], by norm_num [sk], by norm_num, by rw [h]; norm_num, by norm_num [sk], by norm_num [sk]⟩

/-- Odgovor primera 3.
trditev: UNI-ULFKKT-MAT/vektorji#primer3-odgovor
besedilo: »Odgovor: tetraeder ima prostornino $\frac{25}{6} \approx 4{,}17$, višina iz $D$ je $\frac{25}{7} \approx 3{,}57$, pravokotnica skozi $D$ je $\vec{r} = (2, 2, 5) + t(-3, -2, 6)$, enako prostornino pa dasta točki $E(0, 0, \frac{10}{3})$ in $E(0, 0, -5)$.« -/
theorem primer3_odgovor : (1 / 6 * |mes (2, 0, 1) (0, 3, 1) (1, 1, 5)| = 25 / 6 ∧ |(25 : ℝ) / 6 - 4.17| < 0.005) ∧
    (IsLeast {x | ∃ P, sk (-3, -2, 6) P = -5 ∧ x = dol ((2, 2, 5) - P)} (25 / 7) ∧ |(25 : ℝ) / 7 - 3.57| < 0.005) ∧
    (sk (-3, -2, 6) (2, 0, 1) = 0 ∧ sk (-3, -2, 6) (0, 3, 1) = 0) ∧
    ∀ z : ℝ, 1 / 6 * |mes (2, 0, 1) (0, 3, 1) ((0, 0, z) - (1, 1, 0))| = 1 / 6 * |mes (2, 0, 1) (0, 3, 1) (1, 1, 5)| ↔ z = 10 / 3 ∨ z = -5 := by
  refine ⟨primer3_prostornina, ⟨?_, primer3_visina.2.2⟩, by norm_num [sk], fun z => ?_⟩
  · have := p3e (2, 2, 5)
    norm_num [sk, abs_of_pos] at this ⊢; exact this
  · rw [p3me, p3m, ← p3z, show sk (-3, -2, 6) (0, 0, z) = 6 * z by simp [sk], abs_of_pos (show (0 : ℝ) < 25 by norm_num)]
    constructor <;> intro h <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- Komponentne produkte seštejemo.
trditev: UNI-ULFKKT-MAT/vektorji#napaka-skalarni
besedilo: »komponentne produkte seštejemo; rezultat je število« -/
theorem napaka_skalarni (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : sk (a₁, a₂, a₃) (b₁, b₂, b₃) = a₁ * b₁ + a₂ * b₂ + a₃ * b₃ := by simp only [sk]

/-- pomozno -/
theorem anti (a b : V) : vek b a = -vek a b := by apply vx <;> rz

/-- Vrstni red pri vektorskem produktu; ploščina se ne spremeni.
trditev: UNI-ULFKKT-MAT/vektorji#napaka-vrstni-red
besedilo: »$\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$. Pri ploščini to ni pomembno« -/
theorem napaka_vrstni_red (a b : V) : vek b a = -vek a b ∧ dol (vek b a) = dol (vek a b) := by
  refine ⟨anti a b, ?_⟩
  rw [anti a b, show -vek a b = (-1 : ℝ) • vek a b by rw [neg_smul, one_smul], dsm]; norm_num

/-- Trikotnik je polovica paralelograma, tetraeder šestina paralelepipeda.
trditev: UNI-ULFKKT-MAT/vektorji#napaka-polovica
besedilo: »$|\vec{a} \times \vec{b}|$ je ploščina paralelograma (trikotnik je polovica), mešani produkt pa prostornina paralelepipeda (tetraeder je šestina).« -/
theorem napaka_polovica (a b c : V) (φ ψ : ℝ) (h : Kot a b φ) (h2 : Kot c (vek a b) ψ) : dol (vek a b) = dol a * (dol b * Real.sin φ) ∧
    1 / 2 * (dol a * (dol b * Real.sin φ)) = 1 / 2 * dol (vek a b) ∧ |mes a b c| = dol (vek a b) * (dol c * |Real.cos ψ|) ∧
    1 / 3 * (1 / 2 * dol (vek a b)) * (dol c * |Real.cos ψ|) = 1 / 6 * |mes a b c| := by
  have h3 := dvek h
  exact ⟨by rw [h3]; ring, by rw [h3]; ring, (prost h2).symm, (prostornina a b c ψ h2).2.2.2⟩

example := napaka_polovica _ _ _ _ _ k90 k0z

/-- (a, b, c) je pravokoten na ravnino ax + by + cz = d.
trditev: UNI-ULFKKT-MAT/vektorji#napaka-normala
besedilo: »V enačbi ravnine $ax + by + cz = d$ je $(a, b, c)$ pravokoten na ravnino« -/
theorem napaka_normala (n P Q : V) (d : ℝ) (h1 : n.1 * P.1 + n.2.1 * P.2.1 + n.2.2 * P.2.2 = d)
    (h2 : n.1 * Q.1 + n.2.1 * Q.2.1 + n.2.2 * Q.2.2 = d) : sk n (Q - P) = 0 := normala n Q P d h1 h2

example := napaka_normala (0, 0, 1) (1, 0, 0) (0, 1, 0) 0 (by simp) (by simp)

/-- Povzetek skalarnega produkta.
trditev: UNI-ULFKKT-MAT/vektorji#povzetek-skalarni
besedilo: »$\vec{a} \cdot \vec{b} = a_1b_1 + a_2b_2 + a_3b_3 = |\vec{a}||\vec{b}|\cos\varphi$; pravokotnost $\iff \vec{a} \cdot \vec{b} = 0$.« -/
theorem povzetek_skalarni (a b : V) (φ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (h : Kot a b φ) : sk a b = a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 ∧
    a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 = dol a * dol b * Real.cos φ ∧ (φ = π / 2 ↔ sk a b = 0) :=
  ⟨rfl, (skalarni_koordinate a b φ h).symm, (pravokotnost a b ha hb φ h).1⟩

example := povzetek_skalarni _ _ _ (by simp) (by simp) k90

/-- Povzetek vektorskega produkta.
trditev: UNI-ULFKKT-MAT/vektorji#povzetek-vektorski
besedilo: »$\vec{a} \times \vec{b}$ je pravokoten na oba, dolg kot ploščina paralelograma, $\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$; vzporednost $\iff \vec{a} \times \vec{b} = \vec{0}$.« -/
theorem povzetek_vektorski (a b : V) (φ : ℝ) (ha : a ≠ 0) (h : Kot a b φ) : (sk (vek a b) a = 0 ∧ sk (vek a b) b = 0) ∧
    dol (vek a b) = dol a * (dol b * Real.sin φ) ∧ vek b a = -vek a b ∧ ((∃ m : ℝ, b = m • a) ↔ vek a b = 0) :=
  ⟨vektorski_pravokoten a b, by rw [dvek h]; ring, anti a b, vek0 ha⟩

example := povzetek_vektorski _ _ _ (by simp) k90

/-- Povzetek mešanega produkta.
trditev: UNI-ULFKKT-MAT/vektorji#povzetek-mesani
besedilo: »$(\vec{a}, \vec{b}, \vec{c}) = (\vec{a} \times \vec{b}) \cdot \vec{c}$ je determinanta komponent; absolutna vrednost je prostornina paralelepipeda; koplanarnost $\iff (\vec{a}, \vec{b}, \vec{c}) = 0$.« -/
theorem povzetek_mesani (a b c : V) (ψ : ℝ) (h : Kot c (vek a b) ψ) : mes a b c = sk (vek a b) c ∧
    sk (vek a b) c = !![a.1, a.2.1, a.2.2; b.1, b.2.1, b.2.2; c.1, c.2.1, c.2.2].det ∧
    |mes a b c| = dol (vek a b) * (dol c * |Real.cos ψ|) ∧ ((∃ n : V, n ≠ 0 ∧ sk n a = 0 ∧ sk n b = 0 ∧ sk n c = 0) ↔ mes a b c = 0) :=
  ⟨rfl, mdet a b c, (prost h).symm, (kopl a b c).2.symm⟩

example := povzetek_mesani _ _ _ _ k0z

/-- Povzetek: premica skozi T₀ s smerjo s, ravnina z normalo (a, b, c).
trditev: UNI-ULFKKT-MAT/vektorji#povzetek-premica
besedilo: »Premica: $\vec{r} = \vec{r}_0 + t\vec{s}$. Ravnina: $ax + by + cz = d$ z normalo $(a, b, c)$.« -/
theorem povzetek_premica (r₀ s : V) (a b c x y z : ℝ) : (∀ r : V, (∃ t : ℝ, r = r₀ + t • s) ↔ ∃ t : ℝ, r - r₀ = t • s) ∧
    (sk (a, b, c) ((x, y, z) - r₀) = 0 ↔ a * x + b * y + c * z = sk (a, b, c) r₀) :=
  ⟨fun r => exists_congr fun t => by rw [sub_eq_iff_eq_add, add_comm], ravnina a b c x y z r₀⟩

/-- Povzetek razdalje točke do ravnine.
trditev: UNI-ULFKKT-MAT/vektorji#povzetek-razdalja
besedilo: »Razdalja točke do ravnine: $\frac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}$.« -/
theorem povzetek_razdalja (a b c d x₁ y₁ z₁ : ℝ) (h : ((a, b, c) : V) ≠ 0) :
    IsLeast {r | ∃ P : V, a * P.1 + b * P.2.1 + c * P.2.2 = d ∧ r = dol ((x₁, y₁, z₁) - P)}
      (|a * x₁ + b * y₁ + c * z₁ - d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := razdalja_ravnina a b c d x₁ y₁ z₁ h

example := povzetek_razdalja 1 0 0 0 1 1 1 (by simp)

/-! ## Naloga 1 -/

/-- pomozno -/
theorem n1v : vek (2, -1, 0) (0, 1, -1) = (1, 2, 2) ∧ dol (1, 2, 2) = 3 ∧ vek (2, -1, 0) (0, 1, -1) ≠ 0 := by
  have h : vek (2, -1, 0) (0, 1, -1) = (1, 2, 2) := by apply vx <;> norm_num [vek]
  exact ⟨h, p1d.1, by rw [h]; simp⟩

/-- Premici nista vzporedni.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-smerna
besedilo: »Smerna vektorja $\vec{s}_1 = (2, -1, 0)$, $\vec{s}_2 = (0, 1, -1)$: $\vec{s}_1 \times \vec{s}_2 = ((-1)(-1) - 0 \cdot 1,\ 0 \cdot 0 - 2 \cdot (-1),\ 2 \cdot 1 - (-1) \cdot 0) = (1, 2, 2) \neq \vec{0}$, zato premici nista vzporedni za noben $\lambda$; $|\vec{s}_1 \times \vec{s}_2| = 3$.« -/
theorem naloga1_smerna : vek (2, -1, 0) (0, 1, -1) = ((-1) * (-1) - 0 * 1, 0 * 0 - 2 * (-1), 2 * 1 - (-1) * 0) ∧
    (((-1) * (-1) - 0 * 1, 0 * 0 - 2 * (-1), 2 * 1 - (-1) * 0) : V) = (1, 2, 2) ∧ ((1, 2, 2) : V) ≠ 0 ∧
    (¬ ∃ m : ℝ, ((0, 1, -1) : V) = m • ((2, -1, 0) : V)) ∧ dol (vek (2, -1, 0) (0, 1, -1)) = 3 :=
  ⟨rfl, by norm_num, by simp, fun h => n1v.2.2 ((vek0 (by simp)).mp h), by rw [n1v.1, n1v.2.1]⟩

/-- Vektor T₁T₂.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-tocki
besedilo: »$T_1 = (1, 0, 0)$, $T_2 = (3, \lambda, 2)$, $\overrightarrow{T_1T_2} = (2, \lambda, 2)$.« -/
theorem naloga1_tocki (l : ℝ) : ((3, l, 2) : V) - (1, 0, 0) = (2, l, 2) := by apply vx <;> norm_num

/-- pomozno -/
theorem n1m (l : ℝ) : mes (2, -1, 0) (0, 1, -1) (2, l, 2) = 2 * l + 6 := by simp only [mes, sk, vek]; ring

/-- Mešani produkt.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-mesani
besedilo: »Mešani produkt: $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) = (1, 2, 2) \cdot (2, \lambda, 2) = 2 + 2\lambda + 4 = 2\lambda + 6$.« -/
theorem naloga1_mesani (l : ℝ) : mes (2, -1, 0) (0, 1, -1) (2, l, 2) = sk (1, 2, 2) (2, l, 2) ∧ sk (1, 2, 2) (2, l, 2) = 2 + 2 * l + 4 ∧
    2 + 2 * l + 4 = 2 * l + 6 := by
  refine ⟨by unfold mes; rw [n1v.1], by simp only [sk]; ring, by ring⟩

/-- pomozno -/
theorem n1s (l : ℝ) : (∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, l, 2) + u • ((0, 1, -1) : V)) ↔ l = -3 := by
  rw [← sek n1v.2.2, naloga1_tocki, n1m]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem n1p (t u : ℝ) : ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, -3, 2) + u • ((0, 1, -1) : V) ↔ t = 1 ∧ u = 2 := by
  simp only [Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- pomozno -/
theorem n1x : ((1, 0, 0) : V) + (1 : ℝ) • ((2, -1, 0) : V) = (3, -1, 0) ∧ ((3, -3, 2) : V) + (2 : ℝ) • ((0, 1, -1) : V) = (3, -1, 0) := by
  constructor <;> apply vx <;> norm_num

/-- Presečišče pri λ = −3.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-presecisce
besedilo: »(a) Premici se sekata natanko tedaj, ko je $2\lambda + 6 = 0$, torej pri $\lambda = -3$. Vse točke $q$ imajo $x = 3$, zato iz $1 + 2t = 3$ dobimo $t = 1$ in točko $(3, -1, 0)$ na $p$; na $q$ jo dobimo pri $u = 2$ (iz $2 - u = 0$): $(3, -3 + 2, 2 - 2) = (3, -1, 0)$.« -/
theorem naloga1_presecisce (l : ℝ) : ((∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, l, 2) + u • ((0, 1, -1) : V)) ↔ 2 * l + 6 = 0) ∧
    (2 * l + 6 = 0 ↔ l = -3) ∧ (∀ u : ℝ, (((3, l, 2) : V) + u • ((0, 1, -1) : V)).1 = 3) ∧ (∀ t : ℝ, 1 + 2 * t = 3 ↔ t = 1) ∧
    (∀ u : ℝ, 2 - u = 0 ↔ u = 2) ∧ ((1, 0, 0) : V) + (1 : ℝ) • ((2, -1, 0) : V) = (3, -1, 0) ∧
    ((3, -3, 2) : V) + (2 : ℝ) • ((0, 1, -1) : V) = (3, -1, 0) := by
  have h : 2 * l + 6 = 0 ↔ l = -3 := by constructor <;> intro h <;> linarith
  refine ⟨by rw [n1s, h], h, fun u => by simp, fun t => ?_, fun u => ?_, n1x.1, n1x.2⟩ <;> constructor <;> intro h <;> linarith

/-- pomozno -/
theorem n1d : IsLeast {x | ∃ t u : ℝ, x = dol (((3, 0, 2) + u • ((0, 1, -1) : V)) - ((1, 0, 0) + t • ((2, -1, 0) : V)))} 2 := by
  have := dmim n1v.2.2 (1, 0, 0) (3, 0, 2)
  rw [naloga1_tocki, n1m, n1v.1, n1v.2.1] at this
  norm_num at this ⊢; exact this

/-- pomozno -/
theorem n1b : ¬ ∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, 0, 2) + u • ((0, 1, -1) : V) := by
  rw [n1s]; norm_num

/-- Pri λ = 0 sta premici mimobežni z razdaljo 2.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-razdalja
besedilo: »(b) Pri $\lambda = 0$ je mešani produkt $6 \neq 0$, zato sta premici mimobežni; razdalja je $d = \frac{|6|}{3} = 2$.« -/
theorem naloga1_razdalja : mes (2, -1, 0) (0, 1, -1) (2, 0, 2) = 6 ∧ (6 : ℝ) ≠ 0 ∧
    (¬ ∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, 0, 2) + u • ((0, 1, -1) : V)) ∧
    IsLeast {x | ∃ t u : ℝ, x = dol (((3, 0, 2) + u • ((0, 1, -1) : V)) - ((1, 0, 0) + t • ((2, -1, 0) : V)))} (|6| / 3) ∧ |(6 : ℝ)| / 3 = 2 := by
  have h : |(6 : ℝ)| / 3 = 2 := by norm_num
  exact ⟨by rw [n1m]; norm_num, by norm_num, n1b, by rw [h]; exact n1d, h⟩

/-- Splošni točki in pogoja pravokotnosti.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-pravokotnica
besedilo: »Splošni točki: $P = (1 + 2t, -t, 0)$, $Q = (3, u, 2 - u)$, $\overrightarrow{PQ} = (2 - 2t,\ u + t,\ 2 - u)$. Skupna pravokotnica je pravokotna na obe premici: $\overrightarrow{PQ} \cdot \vec{s}_1 = 4 - 5t - u = 0$ in $\overrightarrow{PQ} \cdot \vec{s}_2 = 2u + t - 2 = 0$.« -/
theorem naloga1_pravokotnica (t u : ℝ) : ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (1 + 2 * t, -t, 0) ∧
    ((3, 0, 2) : V) + u • ((0, 1, -1) : V) = (3, u, 2 - u) ∧ ((3, u, 2 - u) : V) - (1 + 2 * t, -t, 0) = (2 - 2 * t, u + t, 2 - u) ∧
    sk (2 - 2 * t, u + t, 2 - u) (2, -1, 0) = 4 - 5 * t - u ∧ sk (2 - 2 * t, u + t, 2 - u) (0, 1, -1) = 2 * u + t - 2 := by
  refine ⟨?_, ?_, ?_, by simp only [sk]; ring, by simp only [sk]; ring⟩ <;> apply vx <;> simp <;> ring

/-- Rešitev sistema.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-sistem
besedilo: »Iz prve enačbe $u = 4 - 5t$, vstavimo v drugo: $8 - 10t + t - 2 = 0$, torej $t = \frac{2}{3}$ in $u = \frac{2}{3}$.« -/
theorem naloga1_sistem (t u : ℝ) : (4 - 5 * t - u = 0 ↔ u = 4 - 5 * t) ∧ 2 * (4 - 5 * t) + t - 2 = 8 - 10 * t + t - 2 ∧
    (8 - 10 * t + t - 2 = 0 ↔ t = 2 / 3) ∧ (4 - 5 * t - u = 0 ∧ 2 * u + t - 2 = 0 ↔ t = 2 / 3 ∧ u = 2 / 3) := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, by constructor <;> intro h <;> linarith, ?_⟩
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- pomozno -/
theorem n1pq : ((1 + 2 * (2 / 3), -(2 / 3), 0) : V) = (7 / 3, -(2 / 3), 0) ∧ ((3, 2 / 3, 2 - 2 / 3) : V) = (3, 2 / 3, 4 / 3) := by norm_num

/-- Nožišči P in Q ter dolžina PQ.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-nozisci
besedilo: »$P = (\frac{7}{3}, -\frac{2}{3}, 0)$, $Q = (3, \frac{2}{3}, \frac{4}{3})$, $\overrightarrow{PQ} = (\frac{2}{3}, \frac{4}{3}, \frac{4}{3}) = \frac{2}{3}(1, 2, 2)$ z dolžino $\frac{2}{3} \cdot 3 = 2$, kar potrdi razdaljo iz 5. koraka.« -/
theorem naloga1_nozisci : ((1, 0, 0) : V) + (2 / 3 : ℝ) • ((2, -1, 0) : V) = (7 / 3, -(2 / 3), 0) ∧
    ((3, 0, 2) : V) + (2 / 3 : ℝ) • ((0, 1, -1) : V) = (3, 2 / 3, 4 / 3) ∧
    ((3, 2 / 3, 4 / 3) : V) - (7 / 3, -(2 / 3), 0) = (2 / 3, 4 / 3, 4 / 3) ∧ ((2 / 3, 4 / 3, 4 / 3) : V) = (2 / 3 : ℝ) • ((1, 2, 2) : V) ∧
    dol (2 / 3, 4 / 3, 4 / 3) = 2 / 3 * 3 ∧ (2 : ℝ) / 3 * 3 = 2 := by
  have h : ((2 / 3, 4 / 3, 4 / 3) : V) = (2 / 3 : ℝ) • ((1, 2, 2) : V) := by apply vx <;> norm_num
  refine ⟨?_, ?_, ?_, h, by rw [h, dsm, p1d.1]; norm_num, by norm_num⟩ <;> apply vx <;> norm_num

/-- Odgovor naloge 1.
trditev: UNI-ULFKKT-MAT/vektorji#naloga1-odgovor
besedilo: »Odgovor: premici se sekata pri $\lambda = -3$ v točki $(3, -1, 0)$; pri $\lambda = 0$ sta mimobežni z razdaljo $2$, skupna pravokotnica ju seka v $P(\frac{7}{3}, -\frac{2}{3}, 0)$ in $Q(3, \frac{2}{3}, \frac{4}{3})$.« -/
theorem naloga1_odgovor : (∀ l : ℝ, (∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, l, 2) + u • ((0, 1, -1) : V)) ↔ l = -3) ∧
    (∀ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, -3, 2) + u • ((0, 1, -1) : V) ↔ t = 1 ∧ u = 2) ∧
    ((1, 0, 0) : V) + (1 : ℝ) • ((2, -1, 0) : V) = (3, -1, 0) ∧
    (¬ ∃ t u : ℝ, ((1, 0, 0) : V) + t • ((2, -1, 0) : V) = (3, 0, 2) + u • ((0, 1, -1) : V)) ∧
    IsLeast {x | ∃ t u : ℝ, x = dol (((3, 0, 2) + u • ((0, 1, -1) : V)) - ((1, 0, 0) + t • ((2, -1, 0) : V)))} 2 ∧
    (∀ t u : ℝ, sk (((3, 0, 2) + u • ((0, 1, -1) : V)) - ((1, 0, 0) + t • ((2, -1, 0) : V))) (2, -1, 0) = 0 ∧
      sk (((3, 0, 2) + u • ((0, 1, -1) : V)) - ((1, 0, 0) + t • ((2, -1, 0) : V))) (0, 1, -1) = 0 ↔ t = 2 / 3 ∧ u = 2 / 3) ∧
    ((1, 0, 0) : V) + (2 / 3 : ℝ) • ((2, -1, 0) : V) = (7 / 3, -(2 / 3), 0) ∧
    ((3, 0, 2) : V) + (2 / 3 : ℝ) • ((0, 1, -1) : V) = (3, 2 / 3, 4 / 3) := by
  refine ⟨n1s, n1p, n1x.1, n1b, n1d, fun t u => ?_, naloga1_nozisci.1, naloga1_nozisci.2.1⟩
  have h := naloga1_pravokotnica t u
  rw [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]; exact (naloga1_sistem t u).2.2.2

/-! ## Naloga 2 in 3 -/

/-- Definicija skalarnega produkta.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-definicija
besedilo: »Definicija: za neničelna $\vec{a}$, $\vec{b}$ s kotom $\varphi \in [0, \pi]$ je $\vec{a} \cdot \vec{b} = |\vec{a}||\vec{b}|\cos\varphi$, sicer $0$.« -/
theorem naloga2_definicija (a b : V) : (∀ φ, a ≠ 0 → b ≠ 0 → Kot a b φ → φ ∈ Set.Icc 0 π ∧ sk a b = dol a * dol b * Real.cos φ) ∧
    (a = 0 ∨ b = 0 → sk a b = 0) := ⟨fun φ _ _ h => ⟨h.1, ((kotsk a b φ).mp h).2.symm⟩, sk00 a b⟩

example := (naloga2_definicija _ _).1 _ (by simp) (by simp) k90
example := (naloga2_definicija 0 0).2 (Or.inl rfl)

/-- Izrek o koordinatnem zapisu.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-koordinate
besedilo: »V koordinatah: $|\vec{a} - \vec{b}|^2 = \sum (a_i - b_i)^2 = \sum a_i^2 + \sum b_i^2 - 2\sum a_ib_i$. Primerjava z 2. korakom da $|\vec{a}||\vec{b}|\cos\varphi = \sum a_ib_i$.« -/
theorem naloga2_koordinate (a b : V) (φ : ℝ) (h : Kot a b φ) : dol (a - b) ^ 2 = (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 ∧
    (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2 = (a.1 ^ 2 + a.2.1 ^ 2 + a.2.2 ^ 2) + (b.1 ^ 2 + b.2.1 ^ 2 + b.2.2 ^ 2) -
      2 * (a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2) ∧
    dol a * dol b * Real.cos φ = a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2 :=
  ⟨(vsota a b).1, by ring, skalarni_koordinate a b φ h⟩

example := naloga2_koordinate _ _ _ k90

/-- pomozno -/
theorem razv (a b : V) (l : ℝ) : dol (a - l • b) ^ 2 = dol a ^ 2 - 2 * l * sk a b + l ^ 2 * dol b ^ 2 := by rw [d2, d2, d2]; rz

/-- Cauchy-Schwarz, prvi korak.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-razvoj
besedilo: »Cauchy-Schwarz: za $\vec{b} = \vec{0}$ sta obe strani $0$. Naj bo $\vec{b} \neq \vec{0}$; za vsak realen $\lambda$ je $0 \le |\vec{a} - \lambda\vec{b}|^2 = |\vec{a}|^2 - 2\lambda\,\vec{a} \cdot \vec{b} + \lambda^2|\vec{b}|^2$.« -/
theorem naloga2_razvoj (a b : V) (l : ℝ) : (b = 0 → |sk a b| = 0 ∧ dol a * dol b = 0) ∧ 0 ≤ dol (a - l • b) ^ 2 ∧
    dol (a - l • b) ^ 2 = dol a ^ 2 - 2 * l * sk a b + l ^ 2 * dol b ^ 2 := by
  refine ⟨fun h => ⟨by rw [sk00 a b (Or.inr h), abs_zero], by rw [(d0 b).mpr h, mul_zero]⟩, sq_nonneg _, razv a b l⟩

example := (naloga2_razvoj 0 0 1).1 rfl

/-- Cauchy-Schwarz, izbira λ.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-izbira
besedilo: »Izberemo $\lambda = \dfrac{\vec{a} \cdot \vec{b}}{|\vec{b}|^2}$ in dobimo $0 \le |\vec{a}|^2 - \dfrac{(\vec{a} \cdot \vec{b})^2}{|\vec{b}|^2}$, torej $(\vec{a} \cdot \vec{b})^2 \le |\vec{a}|^2|\vec{b}|^2$ in po korenjenju neenakost.« -/
theorem naloga2_izbira (a b : V) (hb : b ≠ 0) : dol (a - (sk a b / dol b ^ 2) • b) ^ 2 = dol a ^ 2 - sk a b ^ 2 / dol b ^ 2 ∧
    0 ≤ dol a ^ 2 - sk a b ^ 2 / dol b ^ 2 ∧ sk a b ^ 2 ≤ dol a ^ 2 * dol b ^ 2 ∧ |sk a b| ≤ dol a * dol b := by
  have hp := (dp hb).ne'
  have h : dol (a - (sk a b / dol b ^ 2) • b) ^ 2 = dol a ^ 2 - sk a b ^ 2 / dol b ^ 2 := by rw [razv]; field_simp; ring
  exact ⟨h, by rw [← h]; exact sq_nonneg _, by nlinarith [lag a b, sq_nonneg (dol (vek a b))], cs a b⟩

example := naloga2_izbira (1, 0, 0) (0, 1, 0) (by simp)

/-- pomozno -/
theorem csen (a b : V) (hb : b ≠ 0) : |sk a b| = dol a * dol b ↔ ∃ l : ℝ, a = l • b := by
  constructor
  · intro h
    refine ⟨sk a b / dol b ^ 2, ?_⟩
    rw [← sub_eq_zero, ← d0, ← pow_eq_zero_iff two_ne_zero, (naloga2_izbira a b hb).1]
    have : sk a b ^ 2 = dol a ^ 2 * dol b ^ 2 := by rw [← sq_abs, h]; ring
    have hp := (dp hb).ne'
    rw [this]; field_simp; ring
  · rintro ⟨l, rfl⟩
    rw [dsm, show sk (l • b) b = l * sk b b by rz, abs_mul, abs_of_nonneg (skn b), ← d2]; ring

/-- Kdaj velja enakost.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-enakost
besedilo: »Enakost velja natanko tedaj, ko je $|\vec{a} - \lambda\vec{b}| = 0$, torej $\vec{a} = \lambda\vec{b}$: vektorja sta vzporedna (ali je kateri ničeln)« -/
theorem naloga2_enakost (a b : V) : (b ≠ 0 → (|sk a b| = dol a * dol b ↔ dol (a - (sk a b / dol b ^ 2) • b) = 0) ∧
      (dol (a - (sk a b / dol b ^ 2) • b) = 0 ↔ a = (sk a b / dol b ^ 2) • b) ∧ (|sk a b| = dol a * dol b ↔ ∃ l : ℝ, a = l • b)) ∧
    (a = 0 ∨ b = 0 → |sk a b| = dol a * dol b) := by
  refine ⟨fun hb => ⟨?_, by rw [d0, sub_eq_zero], csen a b hb⟩, fun h => ?_⟩
  · have hp := (dp hb).ne'
    rw [← pow_eq_zero_iff two_ne_zero, (naloga2_izbira a b hb).1, sub_eq_zero, eq_div_iff (by positivity), ← mul_pow, ← sq_abs (sk a b),
      eq_comm]
    exact (pow_left_inj₀ (mul_nonneg (dn a) (dn b)) (abs_nonneg _) two_ne_zero).symm
  · rw [sk00 a b h, abs_zero]; rcases h with h | h <;> simp [(d0 _).mpr h]

example := (naloga2_enakost (1, 0, 0) (0, 1, 0)).1 (by simp)
example := (naloga2_enakost 0 (0, 1, 0)).2 (Or.inl rfl)

/-- Cauchy-Schwarzeva neenakost v ℝⁿ z enakostjo natanko za vzporedna vektorja.
trditev: UNI-ULFKKT-MAT/vektorji#naloga2-rn
besedilo: »velja tudi v $\mathbb{R}^n$« -/
theorem naloga2_rn {n : ℕ} (a b : EuclideanSpace ℝ (Fin n)) : inner ℝ a b = ∑ i, a i * b i ∧ |inner ℝ a b| ≤ ‖a‖ * ‖b‖ ∧
    (b ≠ 0 → (|inner ℝ a b| = ‖a‖ * ‖b‖ ↔ ∃ l : ℝ, a = l • b)) := by
  refine ⟨by simp [PiLp.inner_apply, mul_comm], abs_real_inner_le_norm a b, fun hb => ?_⟩
  have hp := norm_pos_iff.mpr hb
  constructor
  · intro h
    refine ⟨inner ℝ a b / ‖b‖ ^ 2, ?_⟩
    rw [← sub_eq_zero, ← norm_eq_zero, ← pow_eq_zero_iff two_ne_zero, norm_sub_sq_real, inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
    have : inner ℝ a b ^ 2 = ‖a‖ ^ 2 * ‖b‖ ^ 2 := by rw [← sq_abs, h]; ring
    field_simp; linarith
  · rintro ⟨l, rfl⟩
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq, abs_mul, norm_smul, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg ‖b‖)]; ring

example := (naloga2_rn (n := 4) 0 (EuclideanSpace.single 0 1)).2.2 (by simp)

/-- Protiprimer.
trditev: UNI-ULFKKT-MAT/vektorji#naloga3-protiprimer
besedilo: »Prvi sklep ne velja. Protiprimer: $\vec{a} = (1, 0, 0)$, $\vec{c} = (0, 1, 0)$, $\vec{b} = \vec{c} + \vec{a} = (1, 1, 0)$. Tedaj $\vec{a} \times \vec{b} = \vec{a} \times \vec{c} + \vec{a} \times \vec{a} = \vec{a} \times \vec{c} = (0, 0, 1)$, a $\vec{b} \neq \vec{c}$.« -/
theorem naloga3_protiprimer : (¬ ∀ a b c : V, a ≠ 0 → vek a b = vek a c → b = c) ∧ ((0, 1, 0) : V) + (1, 0, 0) = (1, 1, 0) ∧
    (vek (1, 0, 0) (1, 1, 0) = vek (1, 0, 0) (0, 1, 0) + vek (1, 0, 0) (1, 0, 0) ∧
      vek (1, 0, 0) (0, 1, 0) + vek (1, 0, 0) (1, 0, 0) = vek (1, 0, 0) (0, 1, 0) ∧ vek (1, 0, 0) (0, 1, 0) = (0, 0, 1)) ∧
    ((1, 1, 0) : V) ≠ (0, 1, 0) := by
  refine ⟨fun h => ?_, by simp, ⟨by simp [vek], by simp [vek], by simp [vek]⟩, by simp⟩
  have := h (1, 0, 0) (1, 1, 0) (0, 1, 0) (by simp) (by simp [vek])
  simp at this

/-- pomozno -/
theorem vsub (a b c : V) : vek a (b - c) = vek a b - vek a c ∧ sk a (b - c) = sk a b - sk a c := ⟨by apply vx <;> rz, by rz⟩

/-- Iz a × b = a × c sledi b − c = μa.
trditev: UNI-ULFKKT-MAT/vektorji#naloga3-vzporednost
besedilo: »Z obema pogojema: iz distributivnosti je $\vec{a} \times (\vec{b} - \vec{c}) = \vec{0}$, zato je $\vec{b} - \vec{c}$ ničeln ali vzporeden z $\vec{a}$: $\vec{b} - \vec{c} = \mu\vec{a}$ za neki $\mu \in \mathbb{R}$.« -/
theorem naloga3_vzporednost (a b c : V) (ha : a ≠ 0) (h : vek a b = vek a c) : vek a (b - c) = 0 ∧ ∃ m : ℝ, b - c = m • a := by
  have : vek a (b - c) = 0 := by rw [(vsub a b c).1, h, sub_self]
  exact ⟨this, (vek0 ha).mpr this⟩

example := naloga3_vzporednost (1, 0, 0) (1, 1, 0) (0, 1, 0) (by simp) (by simp [vek])

/-- Iz a · b = a · c sledi μ|a|² = 0.
trditev: UNI-ULFKKT-MAT/vektorji#naloga3-skalarni
besedilo: »Iz drugega pogoja je $\vec{a} \cdot (\vec{b} - \vec{c}) = 0$, torej $\mu\,|\vec{a}|^2 = 0$.« -/
theorem naloga3_skalarni (a b c : V) (m : ℝ) (h : sk a b = sk a c) (hm : b - c = m • a) : sk a (b - c) = 0 ∧ m * dol a ^ 2 = 0 := by
  have h1 : sk a (b - c) = 0 := by rw [(vsub a b c).2, h, sub_self]
  refine ⟨h1, ?_⟩
  rw [hm] at h1; rw [d2, ← h1]; rz

example := naloga3_skalarni (1, 0, 0) 0 0 0 rfl (by simp)

/-- μ = 0.
trditev: UNI-ULFKKT-MAT/vektorji#naloga3-nic
besedilo: »Ker je $\vec{a} \neq \vec{0}$, je $|\vec{a}|^2 > 0$ in $\mu = 0$.« -/
theorem naloga3_nic (a : V) (m : ℝ) (ha : a ≠ 0) (h : m * dol a ^ 2 = 0) : 0 < dol a ^ 2 ∧ m = 0 := by
  have hp : 0 < dol a ^ 2 := pow_pos (dp ha) 2
  exact ⟨hp, (mul_eq_zero.mp h).resolve_right hp.ne'⟩

example := naloga3_nic (1, 0, 0) 0 (by simp) (by simp)

/-- Odgovor naloge 3.
trditev: UNI-ULFKKT-MAT/vektorji#naloga3-odgovor
besedilo: »Odgovor: sam vektorski produkt ne zadošča (krajšati z $\vec{a}$ ne smemo), oba pogoja skupaj pa dasta $\vec{b} = \vec{c}$.« -/
theorem naloga3_odgovor : (¬ ∀ a b c : V, a ≠ 0 → vek a b = vek a c → b = c) ∧
    ∀ a b c : V, a ≠ 0 → vek a b = vek a c → sk a b = sk a c → b = c := by
  refine ⟨naloga3_protiprimer.1, fun a b c ha h1 h2 => ?_⟩
  obtain ⟨m, hm⟩ := (naloga3_vzporednost a b c ha h1).2
  have := (naloga3_nic a m ha (naloga3_skalarni a b c m h2 hm).2).2
  rw [this, zero_smul] at hm
  exact sub_eq_zero.mp hm

example := naloga3_odgovor.2 (1, 0, 0) 0 0 (by simp) rfl rfl

/-! ## Drugače -/

/-- Produkt je dolžina sence (projekcije a na smer b) krat |b|; pri topem kotu ima senca nasprotno smer (negativen večkratnik b) in produkt je negativen.
trditev: UNI-ULFKKT-MAT/vektorji#slika-produkt
besedilo: »- **Skalarni produkt** je dolžina sence vektorja $\vec{a}$ na smeri $\vec{b}$, pomnožena z $|\vec{b}|$ (pri kotu, večjem od $90^\circ$, pade senca na nasprotno stran in je produkt negativen).« -/
theorem slika_produkt (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (φ : ℝ) (h : Kot a b φ) :
    (φ ≤ π / 2 → sk a b = dol ((sk a b / dol b ^ 2) • b) * dol b) ∧
    (π / 2 < φ → sk a b = -(dol ((sk a b / dol b ^ 2) • b) * dol b) ∧ sk a b / dol b ^ 2 < 0 ∧ sk a b < 0) := by
  have hp := dp hb
  have e : dol ((sk a b / dol b ^ 2) • b) * dol b = |sk a b| := by
    rw [dsm, abs_div, abs_of_pos (pow_pos hp 2)]; field_simp
  rw [e]
  refine ⟨fun k => (abs_of_nonneg (not_lt.mp fun q => absurd ((znak ha hb h).2.mp q) (not_lt.mpr k))).symm, fun k => ?_⟩
  have q := (znak ha hb h).2.mpr k
  exact ⟨by rw [abs_of_neg q, neg_neg], div_neg_of_neg_of_pos q (pow_pos hp 2), q⟩

example := (slika_produkt (1, 0, 0) (0, 1, 0) (by simp) (by simp) _ k90).1 le_rfl

/-- Projekcija je 0 natanko tedaj, ko sta vektorja pravokotna.
trditev: UNI-ULFKKT-MAT/vektorji#slika-senca
besedilo: »sence ni, sta vektorja pravokotna« -/
theorem slika_senca (a b : V) (hb : b ≠ 0) : (sk a b / dol b ^ 2) • b = 0 ↔ sk a b = 0 := by
  have hp := (dp hb).ne'
  rw [smul_eq_zero, or_iff_left hb, div_eq_zero_iff, or_iff_left (by positivity)]

example := slika_senca (1, 0, 0) (0, 1, 0) (by simp)

/-- Dolžina vektorskega produkta je ploščina paralelograma (osnovnica · višina).
trditev: UNI-ULFKKT-MAT/vektorji#slika-paralelogram
besedilo: »njena dolžina je ploščina paralelograma« -/
theorem slika_paralelogram (a b : V) (φ : ℝ) (h : Kot a b φ) : dol (vek a b) = dol a * (dol b * Real.sin φ) := by rw [dvek h]; ring

example := slika_paralelogram _ _ _ k90

/-- Prostornina »poševne škatle«.
trditev: UNI-ULFKKT-MAT/vektorji#slika-skatla
besedilo: »njena prostornina je ploščina osnovne ploskve krat višina, višina pa je projekcija $\vec{c}$ na normalo $\vec{a} \times \vec{b}$« -/
theorem slika_skatla (a b c : V) (ψ : ℝ) (h : Kot c (vek a b) ψ) : |mes a b c| = dol (vek a b) * (dol c * |Real.cos ψ|) := (prost h).symm

example := slika_skatla _ _ _ _ k0z

/-- pomozno -/
theorem asin3 : 0.3398 < Real.arcsin (1 / 3) ∧ Real.arcsin (1 / 3) < 0.34 := by
  have h : Real.arcsin (1 / 3) = Real.arctan (√(1 / 8)) := by
    rw [Real.arcsin_eq_arctan (by constructor <;> norm_num)]
    congr 1
    refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).mp ?_
    rw [div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
  have a1 : 0.35355 < √(1 / 8) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : √(1 / 8) < 0.35356 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have b := am (l := 0.3398) (u := 0.34) a1 a2 (by norm_num) (by norm_num) (by norm_num)
  rw [h]; exact b

/-- Tetraedrski kot.
trditev: UNI-ULFKKT-MAT/vektorji#stroka-tetraedrski-kot
besedilo: »Skalarni produkt je $1 - 1 - 1 = -1$, dolžini sta $\sqrt{3}$, zato $\cos\varphi = -\frac{1}{3}$ in $\varphi \approx 109{,}5^\circ$« -/
theorem stroka_tetraedrski_kot : (sk (1, 1, 1) (1, -1, -1) = 1 - 1 - 1 ∧ (1 : ℝ) - 1 - 1 = -1) ∧ (dol (1, 1, 1) = √3 ∧ dol (1, -1, -1) = √3) ∧
    ∀ φ, Kot (1, 1, 1) (1, -1, -1) φ → Real.cos φ = -(1 / 3) ∧ |φ * (180 / π) - 109.5| < 0.05 := by
  have h1 : dol (1, 1, 1) = √3 := by rw [dolzina]; norm_num
  have h2 : dol (1, -1, -1) = √3 := by rw [dolzina]; norm_num
  have h3 : sk (1, 1, 1) (1, -1, -1) = -1 := by norm_num [sk]
  have e : sk (1, 1, 1) (1, -1, -1) / (dol (1, 1, 1) * dol (1, -1, -1)) = -(1 / 3) := by
    rw [h1, h2, h3, Real.mul_self_sqrt (by norm_num)]; norm_num
  refine ⟨by norm_num [sk], ⟨h1, h2⟩, fun φ h => ⟨by rw [kot_formula _ _ (by simp) (by simp) φ h, e], ?_⟩⟩
  rw [(kota (by simp) (by simp) φ).mp h, e, Real.arccos_eq_pi_div_two_sub_arcsin, Real.arcsin_neg]
  have := asin3
  apply stop <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

example := stroka_tetraedrski_kot.2.2 _ ((kota (by simp) (by simp) _).mpr rfl)

/-- pomozno -/
theorem cosar {t c : ℝ} (h : c ^ 2 * (1 + t ^ 2) < 1) : c < Real.cos (Real.arctan t) := by
  rw [Real.cos_arctan, lt_div_iff₀ (by positivity)]
  refine lt_of_pow_lt_pow_left₀ 2 zero_le_one ?_
  rw [mul_pow, Real.sq_sqrt (by positivity)]; linarith

/-- pomozno -/
theorem cosar2 {t c : ℝ} (hc : 0 < c) (h : 1 < c ^ 2 * (1 + t ^ 2)) : Real.cos (Real.arctan t) < c := by
  rw [Real.cos_arctan, div_lt_iff₀ (by positivity)]
  refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_
  rw [mul_pow, Real.sq_sqrt (by positivity)]; linarith

/-- Vsota enako dolgih vektorjev leži na simetrali kota.
pomozno -/
theorem simetrala {a b : V} {r α : ℝ} (ha : dol a = r) (hb : dol b = r) (h0 : 0 ≤ α) (h1 : α ≤ π) (h : Kot a b (2 * α))
    (hl : dol (a + b) = 2 * r * Real.cos α) : Kot a (a + b) α ∧ Kot b (a + b) α := by
  have hs := ((kotsk a b _).1 h).2
  rw [ha, hb, Real.cos_two_mul] at hs
  have k1 : sk a (a + b) = dol a ^ 2 + sk a b := by rw [d2]; rz
  have k2 : sk b (a + b) = dol b ^ 2 + sk a b := by rw [d2]; rz
  constructor <;> rw [kotsk] <;> refine ⟨⟨h0, h1⟩, ?_⟩
  · rw [hl, k1, ha, ← hs]; ring
  · rw [hl, k2, hb, ← hs]; ring

/-- Vsota dveh vektorjev dolžine 1,5 pod kotom 104,5° ima dolžino 2 · 1,5 · cos 52,25° ≈ 1,84 in z obema oklepa 52,25° (simetrala).
trditev: UNI-ULFKKT-MAT/vektorji#stroka-dipol
besedilo: »oklepata $104{,}5^\circ$; vsota leži na simetrali kota in je velika $2 \cdot 1{,}5 \cdot \cos 52{,}25^\circ \approx 1{,}84\,\mathrm{D}$« -/
theorem stroka_dipol : (∀ a b : V, dol a = 1.5 → dol b = 1.5 → Kot a b (104.5 * (π / 180)) →
      dol (a + b) = 2 * 1.5 * Real.cos (52.25 * (π / 180)) ∧ Kot a (a + b) (52.25 * (π / 180)) ∧ Kot b (a + b) (52.25 * (π / 180))) ∧ |2 * 1.5 * Real.cos (52.25 * (π / 180)) - 1.84| < 0.005 := by
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  have k1 : 0.6119 < Real.cos (52.25 * (π / 180)) := by
    refine (cosar (t := 1.2923) (by norm_num)).trans ?_
    refine Real.cos_lt_cos_of_nonneg_of_le_pi (by positivity) (Real.arctan_lt_pi_div_two _ |>.le.trans (by linarith)) ?_
    have e : Real.arctan 1.2923 = π / 4 + Real.arctan (0.2923 / 2.2923) := by
      rw [← Real.arctan_one, Real.arctan_add (by norm_num)]; norm_num
    have := (atn (x := 0.2923 / 2.2923) (by norm_num)).1
    norm_num at this e ⊢
    rw [e]; linarith
  have k2 : Real.cos (52.25 * (π / 180)) < 0.614 := by
    refine lt_trans ?_ (cosar2 (t := 1.2859) (by norm_num) (by norm_num))
    refine Real.cos_lt_cos_of_nonneg_of_le_pi (Real.arctan_nonneg.mpr (by norm_num)) (by linarith) ?_
    have e : Real.arctan 1.2859 = π / 4 + Real.arctan (0.2859 / 2.2859) := by
      rw [← Real.arctan_one, Real.arctan_add (by norm_num)]; norm_num
    have := (atn (x := 0.2859 / 2.2859) (by norm_num)).2
    norm_num at this e ⊢
    rw [e]; linarith
  refine ⟨fun a b ha hb h => ?_, by rw [abs_lt]; constructor <;> linarith⟩
  have e2 : (104.5 : ℝ) * (π / 180) = 2 * (52.25 * (π / 180)) := by ring
  suffices hl : dol (a + b) = 2 * 1.5 * Real.cos (52.25 * (π / 180)) from
    ⟨hl, simetrala ha hb (by positivity) (by linarith) (by rw [← e2]; exact h) hl⟩
  refine (pow_left_inj₀ (dn _) (by linarith) two_ne_zero).mp ?_
  have h1 : dol (a + b) ^ 2 = dol a ^ 2 + dol b ^ 2 + 2 * sk a b := by rw [d2, d2, d2]; rz
  have h2 := ((kotsk _ _ _).mp h).2
  rw [e2, Real.cos_two_mul] at h2
  rw [h1, ← h2, ha, hb]; ring

example := stroka_dipol.1 (1.5, 0, 0) (1.5 * Real.cos (104.5 * (π / 180)), 1.5 * Real.sin (104.5 * (π / 180)), 0)
  (dv (by norm_num) (by norm_num [sk])) (dv (by norm_num) (by simp only [sk]; linear_combination 1.5 ^ 2 * Real.sin_sq_add_cos_sq (104.5 * (π / 180))))
  (by
    have h1 : dol (1.5, 0, 0) = 1.5 := dv (by norm_num) (by norm_num [sk])
    have h2 : dol (1.5 * Real.cos (104.5 * (π / 180)), 1.5 * Real.sin (104.5 * (π / 180)), 0) = 1.5 :=
      dv (by norm_num) (by simp only [sk]; linear_combination 1.5 ^ 2 * Real.sin_sq_add_cos_sq (104.5 * (π / 180)))
    rw [kotsk, h1, h2]
    exact ⟨⟨by positivity, by linarith [Real.pi_pos]⟩, by simp only [sk]; ring⟩)

/-- Prostornina osnovne celice (monoklinska: abc sin β) in gostota NaCl.
trditev: UNI-ULFKKT-MAT/vektorji#stroka-gostota
besedilo: »njena prostornina je $|(\vec{a}, \vec{b}, \vec{c})|$ (za monoklinsko celico to da $abc\sin\beta$). Za kubični $\mathrm{NaCl}$ z robom $564\,\mathrm{pm}$ in $4$ formulskimi enotami v celici je $V = (5{,}64 \cdot 10^{-8}\,\mathrm{cm})^3 \approx 1{,}794 \cdot 10^{-22}\,\mathrm{cm^3}$ in $\rho = \frac{4 \cdot 58{,}44\,\mathrm{g/mol}}{N_\mathrm{A} V} \approx 2{,}16\,\mathrm{g/cm^3}$« -/
theorem stroka_gostota : (∀ a b c β : ℝ, 0 < a → 0 < b → 0 < c → 0 < β → β < π →
      |mes (a, 0, 0) (0, b, 0) (c * Real.cos β, 0, c * Real.sin β)| = a * b * c * Real.sin β) ∧
    |((5.64 * 10⁻¹ ^ 8 : ℝ)) ^ 3 - 1.794 * 10⁻¹ ^ 22| < 0.0005 * 10⁻¹ ^ 22 ∧
    |4 * 58.44 / (6.022 * 10 ^ 23 * (5.64 * 10⁻¹ ^ 8) ^ 3) - (2.16 : ℝ)| < 0.005 := by
  refine ⟨fun a b c β ha hb _ h1 h2 => ?_, by rw [abs_lt]; constructor <;> norm_num, by rw [abs_lt]; constructor <;> norm_num⟩
  have := Real.sin_pos_of_pos_of_lt_pi h1 h2
  rw [show mes (a, 0, 0) (0, b, 0) (c * Real.cos β, 0, c * Real.sin β) = a * b * c * Real.sin β by simp only [mes, sk, vek]; ring]
  exact abs_of_pos (by positivity)

example := stroka_gostota.1 1 1 1 1 one_pos one_pos one_pos one_pos (by linarith [Real.pi_gt_three])

/-- Mrežne ravnine so hx + ky + lz = m a za cele m; razdalja izhodišča do m-te je |m| a/√(h² + k² + l²), od ravnin, ki ne gredo skozi izhodišče, je torej
hx + ky + lz = a med najbližjimi; razdalja vsake točke m-te ravnine do naslednje je razmik d; (200) v NaCl; Braggov zakon.
trditev: UNI-ULFKKT-MAT/vektorji#stroka-difrakcija
besedilo: »normalo $(h, k, l)$; ravnina, najbližja izhodišču, je $hx + ky + lz = a$. Po formuli za razdaljo točke do ravnine je razmik ravnin $d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$. Za ravnine $(200)$ v $\mathrm{NaCl}$ je $d = 282\,\mathrm{pm}$; z Braggovim zakonom $2d\sin\theta = \lambda$ in bakrovim sevanjem $\lambda = 154\,\mathrm{pm}$ dobimo $\sin\theta \approx 0{,}273$, torej uklonski vrh pri $2\theta \approx 31{,}7^\circ$« -/
theorem stroka_difrakcija : (∀ h k l a : ℝ, 0 < a → ((h, k, l) : V) ≠ 0 →
      IsLeast {r | ∃ P : V, h * P.1 + k * P.2.1 + l * P.2.2 = a ∧ r = dol ((0, 0, 0) - P)} (a / √(h ^ 2 + k ^ 2 + l ^ 2)) ∧ ∀ m : ℤ,
        IsLeast {r | ∃ P : V, h * P.1 + k * P.2.1 + l * P.2.2 = m * a ∧ r = dol ((0, 0, 0) - P)} (|(m : ℝ)| * a / √(h ^ 2 + k ^ 2 + l ^ 2)) ∧
        (m ≠ 0 → a / √(h ^ 2 + k ^ 2 + l ^ 2) ≤ |(m : ℝ)| * a / √(h ^ 2 + k ^ 2 + l ^ 2)) ∧
        ∀ T : V, h * T.1 + k * T.2.1 + l * T.2.2 = m * a →
          IsLeast {r | ∃ P : V, h * P.1 + k * P.2.1 + l * P.2.2 = (m + 1) * a ∧ r = dol (T - P)} (a / √(h ^ 2 + k ^ 2 + l ^ 2))) ∧
    564 / √(2 ^ 2 + 0 ^ 2 + 0 ^ 2) = 282 ∧ (∀ s : ℝ, 2 * 282 * s = 154 ↔ s = 154 / 564) ∧ |(154 : ℝ) / 564 - 0.273| < 0.0005 ∧
    |2 * Real.arcsin (154 / 564) * (180 / π) - 31.7| < 0.05 := by
  refine ⟨fun h k l a ha hn => ?_, ?_, fun s => ?_, by norm_num [abs_lt], ?_⟩
  · refine ⟨?_, fun m => ⟨?_, fun hm => ?_, fun T hT => ?_⟩⟩
    rotate_left
    · have := razdalja_ravnina h k l (m * a) 0 0 0 hn
      simpa [abs_mul, abs_of_nonneg ha.le] using this
    · have : (1 : ℝ) ≤ |(m : ℝ)| := by exact_mod_cast Int.one_le_abs hm
      gcongr
      nlinarith
    · have := razdalja_ravnina h k l ((m + 1) * a) T.1 T.2.1 T.2.2 hn
      rwa [hT, show (m : ℝ) * a - (m + 1) * a = -a by ring, abs_neg, abs_of_pos ha] at this
    have := razdalja_ravnina h k l a 0 0 0 hn
    rwa [show |h * 0 + k * 0 + l * 0 - a| = a by rw [show h * 0 + k * 0 + l * 0 - a = -a by ring, abs_neg, abs_of_pos ha]] at this
  · rw [show (2 : ℝ) ^ 2 + 0 ^ 2 + 0 ^ 2 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  · constructor <;> intro h <;> linarith
  · have h : Real.arcsin (154 / 564) = Real.arctan (√(77 ^ 2 / (282 ^ 2 - 77 ^ 2))) := by
      rw [Real.arcsin_eq_arctan (by constructor <;> norm_num)]
      congr 1
      refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).mp ?_
      rw [div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
    have a1 : 0.2838 < √(77 ^ 2 / (282 ^ 2 - 77 ^ 2)) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have a2 : √(77 ^ 2 / (282 ^ 2 - 77 ^ 2)) < 0.2839 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have b := am (l := 0.2765) (u := 0.2767) a1 a2 (by norm_num) (by norm_num) (by norm_num)
    rw [h]; apply stop <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

example := (stroka_difrakcija.1 2 0 0 564 (by norm_num) (by simp)).1
example := ((stroka_difrakcija.1 2 0 0 564 (by norm_num) (by simp)).2 1).2.2 (282, 0, 0) (by norm_num)

/-- Točka na premici.
trditev: UNI-ULFKKT-MAT/vektorji#koraki-tocka
besedilo: »**Točka na premici:** $x = 1 + t$, $y = 1 - t$, $z = 1 + 2t$.« -/
theorem koraki_tocka (t x y z : ℝ) : ((x, y, z) : V) = (1, 1, 1) + t • ((1, -1, 2) : V) ↔ x = 1 + t ∧ y = 1 - t ∧ z = 1 + 2 * t := by
  simp only [Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, Prod.mk.injEq]
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Vstavljanje v ravnino.
trditev: UNI-ULFKKT-MAT/vektorji#koraki-vstavimo
besedilo: »**Vstavimo v ravnino:** $2(1 + t) + (1 - t) - (1 + 2t) = 5$.« -/
theorem koraki_vstavimo (t x y z : ℝ) (h : ((x, y, z) : V) = (1, 1, 1) + t • ((1, -1, 2) : V)) :
    2 * x + y - z = 5 ↔ 2 * (1 + t) + (1 - t) - (1 + 2 * t) = 5 := by
  obtain ⟨rfl, rfl, rfl⟩ := (koraki_tocka t x y z).mp h; exact Iff.rfl

example := koraki_vstavimo 0 1 1 1 (by simp)

/-- Poenostavitev.
trditev: UNI-ULFKKT-MAT/vektorji#koraki-poenostavimo
besedilo: »**Poenostavimo:** $2 + 2t + 1 - t - 1 - 2t = 2 - t = 5$, torej $t = -3$.« -/
theorem koraki_poenostavimo (t : ℝ) : 2 * (1 + t) + (1 - t) - (1 + 2 * t) = 2 + 2 * t + 1 - t - 1 - 2 * t ∧
    2 + 2 * t + 1 - t - 1 - 2 * t = 2 - t ∧ (2 - t = 5 ↔ t = -3) := by
  refine ⟨by ring, by ring, by constructor <;> intro h <;> linarith⟩

/-- Presečišče (edino).
trditev: UNI-ULFKKT-MAT/vektorji#koraki-presecisce
besedilo: »**Presečišče:** $x = -2$, $y = 4$, $z = -5$. Preizkus: $2 \cdot (-2) + 4 - (-5) = 5$.« -/
theorem koraki_presecisce : (∀ x y z : ℝ, (∃ t : ℝ, ((x, y, z) : V) = (1, 1, 1) + t • ((1, -1, 2) : V)) ∧ 2 * x + y - z = 5 ↔
      x = -2 ∧ y = 4 ∧ z = -5) ∧ (2 : ℝ) * (-2) + 4 - (-5) = 5 := by
  refine ⟨fun x y z => ⟨?_, ?_⟩, by norm_num⟩
  · rintro ⟨⟨t, h⟩, h2⟩
    obtain ⟨h3, h4, h5⟩ := (koraki_tocka t x y z).mp h
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨⟨-3, (koraki_tocka _ _ _ _).mpr (by norm_num)⟩, by norm_num⟩

/-- pomozno -/
theorem ksn : sk (1, -1, 2) (2, 1, -1) = -1 ∧ dol (1, -1, 2) = √6 ∧ dol (2, 1, -1) = √6 :=
  ⟨by norm_num [sk], by rw [dolzina]; norm_num, by rw [dolzina]; norm_num⟩

/-- Skalarni produkt in dolžini.
trditev: UNI-ULFKKT-MAT/vektorji#koraki-skalarni
besedilo: »**Skalarni produkt:** $\vec{s} \cdot \vec{n} = 2 - 1 - 2 = -1$; dolžini $|\vec{s}| = |\vec{n}| = \sqrt{6}$.« -/
theorem koraki_skalarni : sk (1, -1, 2) (2, 1, -1) = 2 - 1 - 2 ∧ (2 : ℝ) - 1 - 2 = -1 ∧ dol (1, -1, 2) = dol (2, 1, -1) ∧ dol (2, 1, -1) = √6 :=
  ⟨by norm_num [sk], by norm_num, by rw [ksn.2.1, ksn.2.2], ksn.2.2⟩

/-- pomozno -/
theorem k96 : |-1| / (√6 * √6) = (1 : ℝ) / 6 ∧ |Real.arcsin (1 / 6) * (180 / π) - 9.6| < 0.05 := by
  refine ⟨by rw [Real.mul_self_sqrt (by norm_num)]; norm_num, ?_⟩
  have h : Real.arcsin (1 / 6) = Real.arctan (√(1 / 35)) := by
    rw [Real.arcsin_eq_arctan (by constructor <;> norm_num)]
    congr 1
    refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).mp ?_
    rw [div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
  have a1 : 0.169 < √(1 / 35) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : √(1 / 35) < 0.1691 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have b := am (l := 0.1674) (u := 0.1676) a1 a2 (by norm_num) (by norm_num) (by norm_num)
  rw [h]; apply stop <;> linarith [Real.pi_gt_d4, Real.pi_lt_d4]

/-- Kot med premico in ravnino (oster kot α s sin α = |s · n|/(|s||n|)).
trditev: UNI-ULFKKT-MAT/vektorji#koraki-kot
besedilo: »**Kot:** $\sin\alpha = \dfrac{|-1|}{\sqrt{6} \cdot \sqrt{6}} = \dfrac{1}{6}$, zato $\alpha \approx 9{,}6^\circ$.« -/
theorem koraki_kot (α : ℝ) (h1 : 0 ≤ α) (h2 : α ≤ π / 2) (h : Real.sin α = |sk (1, -1, 2) (2, 1, -1)| / (dol (1, -1, 2) * dol (2, 1, -1))) :
    Real.sin α = |-1| / (√6 * √6) ∧ |-1| / (√6 * √6) = (1 : ℝ) / 6 ∧ |α * (180 / π) - 9.6| < 0.05 := by
  rw [ksn.1, ksn.2.1, ksn.2.2] at h
  refine ⟨h, k96.1, ?_⟩
  rw [← Real.arcsin_sin (by linarith) h2, h, k96.1]; exact k96.2

example := koraki_kot (Real.arcsin (1 / 6)) (Real.arcsin_nonneg.mpr (by norm_num)) (Real.arcsin_le_pi_div_two _)
  (by rw [ksn.1, ksn.2.1, ksn.2.2, k96.1, Real.sin_arcsin (by norm_num) (by norm_num)])

/-- Sklep: prebodišče in kot.
trditev: UNI-ULFKKT-MAT/vektorji#koraki-sklep
besedilo: »prebode ravnino v točki $(-2, 4, -5)$ pod kotom približno $9{,}6^\circ$« -/
theorem koraki_sklep : (∀ x y z : ℝ, (∃ t : ℝ, ((x, y, z) : V) = (1, 1, 1) + t • ((1, -1, 2) : V)) ∧ 2 * x + y - z = 5 ↔
      x = -2 ∧ y = 4 ∧ z = -5) ∧ ∃ α : ℝ, 0 ≤ α ∧ α ≤ π / 2 ∧
      Real.sin α = |sk (1, -1, 2) (2, 1, -1)| / (dol (1, -1, 2) * dol (2, 1, -1)) ∧ |α * (180 / π) - 9.6| < 0.05 :=
  ⟨koraki_presecisce.1, Real.arcsin (1 / 6), Real.arcsin_nonneg.mpr (by norm_num), Real.arcsin_le_pi_div_two _,
    by rw [ksn.1, ksn.2.1, ksn.2.2, k96.1, Real.sin_arcsin (by norm_num) (by norm_num)], k96.2⟩

/-- Cauchy-Schwarzeva neenakost z enakostjo; kvocient je v [−1, 1].
trditev: UNI-ULFKKT-MAT/vektorji#natancno-cauchy
besedilo: »$|\vec{a} \cdot \vec{b}| \le |\vec{a}|\,|\vec{b}|$, z enakostjo natanko za vzporedna vektorja (ali ko je kateri ničeln). Za neničelna vektorja je zato kvocient $\frac{\vec{a} \cdot \vec{b}}{|\vec{a}||\vec{b}|}$ vedno v $[-1, 1]$« -/
theorem natancno_cauchy (a b : V) : |sk a b| ≤ dol a * dol b ∧ (|sk a b| = dol a * dol b ↔ (∃ l : ℝ, a = l • b) ∨ a = 0 ∨ b = 0) ∧
    (a ≠ 0 → b ≠ 0 → sk a b / (dol a * dol b) ∈ Set.Icc (-1) 1) := by
  refine ⟨cs a b, ⟨fun h => ?_, fun h => ?_⟩, fun ha hb => ?_⟩
  · by_cases hb : b = 0
    · exact Or.inr (Or.inr hb)
    · exact Or.inl ((csen a b hb).mp h)
  · by_cases hb : b = 0
    · exact (naloga2_enakost a b).2 (Or.inr hb)
    · rcases h with h | h
      · exact (csen a b hb).mpr h
      · exact (naloga2_enakost a b).2 h
  · have h := mul_pos (dp ha) (dp hb)
    have h1 := abs_le.mp (cs a b)
    exact ⟨by rw [le_div_iff₀ h]; linarith, by rw [div_le_iff₀ h]; linarith⟩

example := (natancno_cauchy (1, 0, 0) (0, 1, 0)).2.2 (by simp) (by simp)

/-- Kot v ℝⁿ: natanko en φ ∈ [0, π] ima cos φ = a · b/(|a||b|).
trditev: UNI-ULFKKT-MAT/vektorji#natancno-kot-rn
besedilo: »kot je dobro definiran tudi v $\mathbb{R}^n$« -/
theorem natancno_kot_rn {n : ℕ} (a b : EuclideanSpace ℝ (Fin n)) (ha : a ≠ 0) (hb : b ≠ 0) :
    inner ℝ a b / (‖a‖ * ‖b‖) ∈ Set.Icc (-1) 1 ∧ ∃! φ : ℝ, φ ∈ Set.Icc 0 π ∧ Real.cos φ = inner ℝ a b / (‖a‖ * ‖b‖) := by
  have h := mul_pos (norm_pos_iff.mpr ha) (norm_pos_iff.mpr hb)
  have h1 := abs_le.mp (abs_real_inner_le_norm a b)
  have h2 : inner ℝ a b / (‖a‖ * ‖b‖) ∈ Set.Icc (-1) 1 := ⟨by rw [le_div_iff₀ h]; linarith, by rw [div_le_iff₀ h]; linarith⟩
  exact ⟨h2, _, ⟨⟨Real.arccos_nonneg _, Real.arccos_le_pi _⟩, Real.cos_arccos h2.1 h2.2⟩, fun φ k => by rw [← k.2, Real.arccos_cos k.1.1 k.1.2]⟩

example := natancno_kot_rn (n := 4) (EuclideanSpace.single 0 1) (EuclideanSpace.single 1 1) (by simp) (by simp)

/-- Lagrangeova identiteta.
trditev: UNI-ULFKKT-MAT/vektorji#natancno-lagrange
besedilo: »**Lagrangeova identiteta.** $|\vec{a} \times \vec{b}|^2 = |\vec{a}|^2|\vec{b}|^2 - (\vec{a} \cdot \vec{b})^2$. Ker je desna stran enaka $|\vec{a}|^2|\vec{b}|^2(1 - \cos^2\varphi)$, sledi $|\vec{a} \times \vec{b}| = |\vec{a}||\vec{b}|\sin\varphi$. Identiteto preveriš z razpisom komponent.« -/
theorem natancno_lagrange (a b : V) (φ : ℝ) (h : Kot a b φ) : dol (vek a b) ^ 2 = dol a ^ 2 * dol b ^ 2 - sk a b ^ 2 ∧
    dol a ^ 2 * dol b ^ 2 - sk a b ^ 2 = dol a ^ 2 * dol b ^ 2 * (1 - Real.cos φ ^ 2) ∧ dol (vek a b) = dol a * dol b * Real.sin φ :=
  ⟨lag a b, by rw [← ((kotsk a b φ).mp h).2]; ring, dvek h⟩

example := natancno_lagrange _ _ _ k90

/-- Dvojni vektorski produkt in neasociativnost.
trditev: UNI-ULFKKT-MAT/vektorji#natancno-dvojni
besedilo: »**Dvojni vektorski produkt.** $\vec{a} \times (\vec{b} \times \vec{c}) = \vec{b}(\vec{a} \cdot \vec{c}) - \vec{c}(\vec{a} \cdot \vec{b})$. Iz nje vidimo, da vektorski produkt ni asociativen: za $\vec{i}$, $\vec{i}$, $\vec{j}$ je $(\vec{i} \times \vec{i}) \times \vec{j} = \vec{0}$, $\vec{i} \times (\vec{i} \times \vec{j}) = \vec{i} \times \vec{k} = -\vec{j}$.« -/
theorem natancno_dvojni (a b c : V) : vek a (vek b c) = sk a c • b - sk a b • c ∧
    vek (vek (1, 0, 0) (1, 0, 0)) (0, 1, 0) = 0 ∧ vek (1, 0, 0) (vek (1, 0, 0) (0, 1, 0)) = vek (1, 0, 0) (0, 0, 1) ∧
    vek (1, 0, 0) (0, 0, 1) = -(0, 1, 0) := by
  refine ⟨by apply vx <;> rz, ?_, ?_, ?_⟩ <;> apply vx <;> simp [vek]

/-- Formula za razdaljo prek enotske normale.
trditev: UNI-ULFKKT-MAT/vektorji#natancno-razdalja
besedilo: »**Formula za razdaljo.** Naj bo $T_0$ poljubna točka ravnine. Razdalja točke $T_1$ do ravnine je absolutna vrednost projekcije vektorja $\overrightarrow{T_0T_1}$ na enotsko normalo: $\frac{|\vec{n} \cdot (\vec{r}_1 - \vec{r}_0)|}{|\vec{n}|} = \frac{|ax_1 + by_1 + cz_1 - d|}{|\vec{n}|}$, ker je $\vec{n} \cdot \vec{r}_0 = d$.« -/
theorem natancno_razdalja (n r₀ r₁ : V) (d : ℝ) (hn : n ≠ 0) (h : sk n r₀ = d) :
    IsLeast {x | ∃ P, sk n P = d ∧ x = dol (r₁ - P)} (|sk n (r₁ - r₀)| / dol n) ∧ |sk ((1 / dol n) • n) (r₁ - r₀)| = |sk n (r₁ - r₀)| / dol n ∧
    |sk n (r₁ - r₀)| / dol n = |n.1 * r₁.1 + n.2.1 * r₁.2.1 + n.2.2 * r₁.2.2 - d| / dol n := by
  have e := (razdalja_izpeljava n r₀ r₁ d hn h).2
  refine ⟨by rw [e]; exact dnv hn r₁ d, ?_, by rw [e]⟩
  rw [show ∀ t : ℝ, sk (t • n) (r₁ - r₀) = t * sk n (r₁ - r₀) from fun t => by rz, abs_mul, abs_of_pos (by have := dp hn; positivity)]
  ring

example := natancno_razdalja (1, 0, 0) 0 (1, 1, 1) 0 (by simp) (by simp [sk])

/-! ## Preveri se -/

/-- Pravokotna vektorja.
trditev: UNI-ULFKKT-MAT/vektorji#kviz-kot
besedilo: »$\vec{a} \cdot \vec{b} = 2 - 2 + 0 = 0$, zato je $\cos\varphi = 0$ in vektorja sta pravokotna.« -/
theorem kviz_kot (φ : ℝ) (h : Kot (1, 2, 3) (2, -1, 0) φ) : sk (1, 2, 3) (2, -1, 0) = 2 - 2 + 0 ∧ (2 : ℝ) - 2 + 0 = 0 ∧ Real.cos φ = 0 ∧
    φ = π / 2 := by
  have h0 : sk (1, 2, 3) (2, -1, 0) = 0 := by norm_num [sk]
  have k := pravokotnost _ _ (by simp) (by simp) φ h
  exact ⟨by rw [h0]; norm_num, by norm_num, k.2.2.1.mp h0, k.1.mpr h0⟩

example := kviz_kot _ ((kota (by simp) (by simp) _).mpr rfl)

/-- Ploščina paralelograma 6, trikotnika 3.
trditev: UNI-ULFKKT-MAT/vektorji#kviz-ploscina
besedilo: »Vektorski produkt je $(0, 0, 6)$, njegova dolžina $6$ je ploščina paralelograma. Odgovor $3$ je ploščina trikotnika.« -/
theorem kviz_ploscina : vek (2, 0, 0) (0, 3, 0) = (0, 0, 6) ∧ dol (0, 0, 6) = 6 ∧ 1 / 2 * dol (0, 0, 6) = 3 := by
  have h : dol (0, 0, 6) = 6 := dv (by norm_num) (by norm_num [sk])
  exact ⟨by apply vx <;> norm_num [vek], h, by rw [h]; norm_num⟩

/-- Mešani produkt 0: koplanarni, linearno odvisni.
trditev: UNI-ULFKKT-MAT/vektorji#kviz-koplanarni
besedilo: »Prostornina paralelepipeda je nič, ker se »škatla« splošči: vektorji so koplanarni (linearno odvisni).« -/
theorem kviz_koplanarni (a b c : V) (h : mes a b c = 0) : |mes a b c| = 0 ∧ (∃ n : V, n ≠ 0 ∧ sk n a = 0 ∧ sk n b = 0 ∧ sk n c = 0) ∧
    ∃ x y z : ℝ, (x, y, z) ≠ (0, 0, 0) ∧ x • a + y • b + z • c = 0 := ⟨by rw [h, abs_zero], (kopl a b c).2.mp h, (kopl a b c).1.mp h⟩

example := kviz_koplanarni (1, 0, 0) (0, 1, 0) (1, 1, 0) (by simp [mes, sk, vek])

/-- Normala ravnine 2x − y + 3z = d ne glede na desno stran.
trditev: UNI-ULFKKT-MAT/vektorji#kviz-normala
besedilo: »Koeficienti pred $x$, $y$ in $z$ so komponente normale« -/
theorem kviz_normala (d x y z x₀ y₀ z₀ : ℝ) (h : 2 * x₀ - y₀ + 3 * z₀ = d) :
    2 * x - y + 3 * z = d ↔ sk (2, -1, 3) ((x, y, z) - (x₀, y₀, z₀)) = 0 := by
  simp only [sk, Prod.fst_sub, Prod.snd_sub]
  constructor <;> intro h <;> linarith

example := kviz_normala 7 0 0 0 2 0 1 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_MAT.Vektorji
