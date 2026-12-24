/-
vir: content/lessons/UNI-ULFKKT-KI1/hidrostatika.md
sha256: 7a2e751b3dc121c3935ee8d1b28100a126147fc02f3bddacf87293c0b88a407b
Model: količine so realna števila v osnovnih enotah SI, 1 bar = 10⁵ Pa; os z (tretja koordinata) kaže navzgor. Tekočina zavzema odprto povezano množico Ω v prostoru, tlak P je
zvezna funkcija lege. »Miruje« (`Mirno`) pomeni ravnovesje tlačnih sil in teže za vsak kvader tekočine v Ω v vseh treh smereh; `Bazen` je mirujoča tekočina s stalno gostoto ρ, ki ima na
višini gladine H tlak p₀. Iz tega so izpeljani osnovna enačba, tlak v globini (za poljubno obliko posode), sila na ravno ploskev, središče tlaka in vzgon. Ploskev je množica točk
(vodoravna koordinata, razdalja y od gladine vzdolž ploskve) v ravnini z naklonom θ; sila je integral nadtlaka, zračni tlak deluje z druge strani. Potopljeno telo je med ploskvama
u ≤ w nad osnovo A (tanki navpični stolpci iz opombe lekcije); splošno telo je sestavljeno iz takih kosov. Plavanje je ravnovesje vzgona in teže. »≈« so meje pol enote zadnjega
zapisanega mesta, »okoli« pa meje, ki jih izrek zapiše.
Ni v Leanu: dokaz Arhimedovega zakona z zamenjavo telesa s tekočino v ravnovesju (2. korak naloge 2; tu je zakon izračunan s stolpci), definicije tlaka, nadtlaka in enot, da je resnična tekočina idealna in v mirovanju (predpostavka), bobnič, merilniki, vodoravna rezultanta na telo splošne oblike in Gaussov izrek
za poljubno ploskev, stabilnost plavanja, stisljiva žoga, plavalčevo občutje, piramida navijačev, uporaba v stroki (razen obrnjenih obrazcev), besedila nalog, navodila, risbe.
-/
module
public import Mathlib
@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
open Real MeasureTheory Set Filter Topology

namespace Evklid.Lekcije.UNI_ULFKKT_KI1.Hidrostatika
/-- Tekočina z gostoto ρ in tlakom P miruje v težnem polju g: za vsak kvader v Ω se tlačni sili na nasprotni navpični ploskvi izničita, tlak na spodnjo in zgornjo ploskev pa
uravnoteži težo (integral gostote). -/
structure Mirno (g : ℝ) (ρ P : ℝ × ℝ × ℝ → ℝ) (Ω : Set (ℝ × ℝ × ℝ)) : Prop where
  smer_x : ∀ x₁ x₂ y₁ y₂ z₁ z₂, x₁ ≤ x₂ → y₁ ≤ y₂ → z₁ ≤ z₂ → Icc x₁ x₂ ×ˢ Icc y₁ y₂ ×ˢ Icc z₁ z₂ ⊆ Ω →
    ∫ y in y₁..y₂, ∫ z in z₁..z₂, (P (x₁, y, z) - P (x₂, y, z)) = 0
  smer_y : ∀ x₁ x₂ y₁ y₂ z₁ z₂, x₁ ≤ x₂ → y₁ ≤ y₂ → z₁ ≤ z₂ → Icc x₁ x₂ ×ˢ Icc y₁ y₂ ×ˢ Icc z₁ z₂ ⊆ Ω →
    ∫ x in x₁..x₂, ∫ z in z₁..z₂, (P (x, y₁, z) - P (x, y₂, z)) = 0
  smer_z : ∀ x₁ x₂ y₁ y₂ z₁ z₂, x₁ ≤ x₂ → y₁ ≤ y₂ → z₁ ≤ z₂ → Icc x₁ x₂ ×ˢ Icc y₁ y₂ ×ˢ Icc z₁ z₂ ⊆ Ω →
    ∫ x in x₁..x₂, ∫ y in y₁..y₂, (P (x, y, z₁) - P (x, y, z₂) - g * ∫ z in z₁..z₂, ρ (x, y, z)) = 0

/-- pomozno -/
theorem nic1 {f : ℝ → ℝ} (hf : Continuous f) {s ε : ℝ} (h : ∀ a b, s - ε < a → a ≤ b → b < s + ε → ∫ t in a..b, f t = 0) (t : ℝ) (ht : |t - s| < ε) : f t = 0 := by
  rw [abs_lt] at ht
  have d := intervalIntegral.integral_hasDerivAt_right (hf.intervalIntegrable t t) hf.stronglyMeasurable.stronglyMeasurableAtFilter hf.continuousAt
  have e : (fun u => ∫ v in t..u, f v) =ᶠ[𝓝 t] fun _ => 0 := by
    filter_upwards [Ioo_mem_nhds (show s - ε < t by linarith) (show t < s + ε by linarith)] with u hu
    rcases le_total t u with k | k
    · exact h t u (by linarith) k hu.2
    · rw [intervalIntegral.integral_symm, h u t hu.1 k (by linarith), neg_zero]
  exact (d.congr_of_eventuallyEq e.symm).unique (hasDerivAt_const t 0)

/-- pomozno -/
theorem nic2 {F : ℝ → ℝ → ℝ} (hF : Continuous (Function.uncurry F)) {s r ε : ℝ}
    (h : ∀ a b c d, s - ε < a → a ≤ b → b < s + ε → r - ε < c → c ≤ d → d < r + ε → ∫ u in a..b, ∫ v in c..d, F u v = 0) (u v : ℝ)
    (hu : |u - s| < ε) (hv : |v - r| < ε) : F u v = 0 := by
  refine nic1 (hF.comp (by fun_prop : Continuous fun v => (u, v))) (fun c d hc hcd hd => ?_) v hv
  exact nic1 (f := fun u => ∫ v in c..d, F u v) (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hF c d)
    (fun a b ha hab hb => h a b c d ha hab hb hc hcd hd) u hu

/-- pomozno -/
theorem lokalno {g : ℝ} {ρ P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (o : IsOpen Ω) (hρ : Continuous ρ) (hP : Continuous P) (m : Mirno g ρ P Ω)
    (a b c : ℝ) (hc : (a, b, c) ∈ Ω) : ∃ ε > 0, ∀ x y z, |x - a| < ε → |y - b| < ε → |z - c| < ε →
      P (x, y, z) = P (a, b, z) ∧ P (x, y, z) = P (x, y, c) - g * ∫ v in c..z, ρ (x, y, v) := by
  obtain ⟨ε, h0, hb⟩ := Metric.isOpen_iff.1 o _ hc
  have box : ∀ x₁ x₂ y₁ y₂ z₁ z₂, a - ε < x₁ → x₂ < a + ε → b - ε < y₁ → y₂ < b + ε → c - ε < z₁ → z₂ < c + ε →
      Icc x₁ x₂ ×ˢ Icc y₁ y₂ ×ˢ Icc z₁ z₂ ⊆ Ω := by
    rintro x₁ x₂ y₁ y₂ z₁ z₂ h1 h2 h3 h4 h5 h6 ⟨x, y, z⟩ ⟨hx, hy, hz⟩
    refine hb ?_
    simp only [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, max_lt_iff, abs_lt]
    exact ⟨⟨by linarith [hx.1], by linarith [hx.2]⟩, ⟨by linarith [hy.1], by linarith [hy.2]⟩, by linarith [hz.1], by linarith [hz.2]⟩
  have X : ∀ x₁ x₂, a - ε < x₁ → x₁ ≤ x₂ → x₂ < a + ε → ∀ y z, |y - b| < ε → |z - c| < ε → P (x₁, y, z) - P (x₂, y, z) = 0 :=
    fun x₁ x₂ h1 h2 h3 y z => nic2 (F := fun y z => P (x₁, y, z) - P (x₂, y, z)) (by unfold Function.uncurry; fun_prop)
      (fun y₁ y₂ z₁ z₂ k1 k2 k3 k4 k5 k6 => m.smer_x _ _ _ _ _ _ h2 k2 k5 (box _ _ _ _ _ _ h1 h3 k1 k3 k4 k6)) y z
  have Y : ∀ y₁ y₂, b - ε < y₁ → y₁ ≤ y₂ → y₂ < b + ε → ∀ x z, |x - a| < ε → |z - c| < ε → P (x, y₁, z) - P (x, y₂, z) = 0 :=
    fun y₁ y₂ h1 h2 h3 x z => nic2 (F := fun x z => P (x, y₁, z) - P (x, y₂, z)) (by unfold Function.uncurry; fun_prop)
      (fun x₁ x₂ z₁ z₂ k1 k2 k3 k4 k5 k6 => m.smer_y _ _ _ _ _ _ k2 h2 k5 (box _ _ _ _ _ _ k1 k3 h1 h3 k4 k6)) x z
  have Z : ∀ z₁ z₂, c - ε < z₁ → z₁ ≤ z₂ → z₂ < c + ε → ∀ x y, |x - a| < ε → |y - b| < ε →
      P (x, y, z₁) - P (x, y, z₂) - g * ∫ z in z₁..z₂, ρ (x, y, z) = 0 :=
    fun z₁ z₂ h1 h2 h3 x y => nic2 (F := fun x y => P (x, y, z₁) - P (x, y, z₂) - g * ∫ z in z₁..z₂, ρ (x, y, z))
      (((by fun_prop : Continuous fun q : ℝ × ℝ => P (q.1, q.2, z₁) - P (q.1, q.2, z₂))).sub
        (continuous_const.mul (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
          (f := fun (q : ℝ × ℝ) z => ρ (q.1, q.2, z)) (by unfold Function.uncurry; fun_prop) z₁ z₂)))
      (fun x₁ x₂ y₁ y₂ k1 k2 k3 k4 k5 k6 => m.smer_z _ _ _ _ _ _ k2 k5 h2 (box _ _ _ _ _ _ k1 k3 k4 k6 h1 h3)) x y
  refine ⟨ε, h0, fun x y z hx hy hz => ⟨?_, ?_⟩⟩
  · have hx' := abs_lt.1 hx; have hy' := abs_lt.1 hy
    have e1 : P (x, y, z) = P (a, y, z) := by
      rcases le_total x a with k | k
      · linarith [X x a (by linarith) k (by linarith) y z hy hz]
      · linarith [X a x (by linarith) k (by linarith) y z hy hz]
    have ha : |a - a| < ε := by simpa using h0
    rw [e1]
    rcases le_total y b with k | k
    · linarith [Y y b (by linarith) k (by linarith) a z ha hz]
    · linarith [Y b y (by linarith) k (by linarith) a z ha hz]
  · have hz' := abs_lt.1 hz
    rcases le_total z c with k | k
    · have := Z z c (by linarith) k (by linarith) x y hx hy
      rw [intervalIntegral.integral_symm z c]; linarith
    · linarith [Z c z (by linarith) k (by linarith) x y hx hy]

/-- pomozno -/
theorem povezana {g ρ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (o : IsOpen Ω) (c : IsPreconnected Ω) (hP : Continuous P)
    (m : Mirno g (fun _ => ρ) P Ω) {a b : ℝ × ℝ × ℝ} (ha : a ∈ closure Ω) (hb : b ∈ closure Ω) : P a + ρ * g * a.2.2 = P b + ρ * g * b.2.2 := by
  have d : ∀ q ∈ Ω, HasFDerivAt (fun q => P q + ρ * g * q.2.2) (0 : ℝ × ℝ × ℝ →L[ℝ] ℝ) q := by
    rintro ⟨x, y, z⟩ hq
    obtain ⟨ε, h0, h⟩ := lokalno o continuous_const hP m x y z hq
    refine (hasFDerivAt_const (P (x, y, z) + ρ * g * z) _).congr_of_eventuallyEq ?_
    filter_upwards [Metric.ball_mem_nhds _ h0] with ⟨u, v, w⟩ hw
    simp only [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, max_lt_iff] at hw
    have h1 := (h u v w hw.1 hw.2.1 hw.2.2).1
    have h2 := (h x y w (by simpa using h0) (by simpa using h0) hw.2.2).2
    rw [intervalIntegral.integral_const, smul_eq_mul] at h2
    simp only [h1, h2]; ring
  have k : ∀ q ∈ Ω, ∀ r ∈ Ω, P q + ρ * g * q.2.2 = P r + ρ * g * r.2.2 := fun q hq r hr =>
    o.is_const_of_fderiv_eq_zero (𝕜 := ℝ) (f := fun q => P q + ρ * g * q.2.2) c (fun s hs => (d s hs).differentiableAt.differentiableWithinAt) (fun s hs => (d s hs).fderiv) hq hr
  have cc : Continuous fun q : ℝ × ℝ × ℝ => P q + ρ * g * q.2.2 := by fun_prop
  have k1 : ∀ r ∈ Ω, ∀ q ∈ closure Ω, P q + ρ * g * q.2.2 = P r + ρ * g * r.2.2 := fun r hr q hq =>
    (show Ω ⊆ {q | P q + ρ * g * q.2.2 = P r + ρ * g * r.2.2} from fun q hq => k q hq r hr) |> fun s => closure_minimal s (isClosed_eq cc continuous_const) hq
  obtain ⟨r, hr⟩ := closure_nonempty_iff.1 ⟨a, ha⟩
  rw [k1 r hr a ha, k1 r hr b hb]

/-- Mirujoča tekočina s stalno gostoto ρ v povezani posodi Ω; na višini H (gladina) je tlak p₀. -/
structure Bazen (g ρ p₀ H : ℝ) (P : ℝ × ℝ × ℝ → ℝ) (Ω : Set (ℝ × ℝ × ℝ)) : Prop where
  odprta : IsOpen Ω
  povezana : IsPreconnected Ω
  zvezna : Continuous P
  mirno : Mirno g (fun _ => ρ) P Ω
  gladina : ∃ s ∈ closure Ω, s.2.2 = H ∧ P s = p₀

/-- pomozno -/
theorem tlak {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {q : ℝ × ℝ × ℝ} (hq : q ∈ closure Ω) :
    P q = p₀ + ρ * g * (H - q.2.2) := by
  obtain ⟨s, hs, h1, h2⟩ := b.gladina
  have := Hidrostatika.povezana b.odprta b.povezana b.zvezna b.mirno hq hs
  rw [h1, h2] at this; linarith

/-- Zgled: tekočina v polprostoru pod gladino.
pomozno -/
theorem zgled (g ρ p₀ H : ℝ) : Bazen g ρ p₀ H (fun q => p₀ + ρ * g * (H - q.2.2)) (univ ×ˢ univ ×ˢ Iio H) where
  odprta := isOpen_univ.prod (isOpen_univ.prod isOpen_Iio)
  povezana := isPreconnected_univ.prod (isPreconnected_univ.prod isPreconnected_Iio)
  zvezna := by fun_prop
  mirno := by
    constructor
    · intros; simp
    · intros; simp
    · intro x₁ x₂ y₁ y₂ z₁ z₂ _ _ _ _
      simp only [intervalIntegral.integral_const, smul_eq_mul]
      rw [show p₀ + ρ * g * (H - z₁) - (p₀ + ρ * g * (H - z₂)) - g * ((z₂ - z₁) * ρ) = 0 by ring]
      simp
  gladina := ⟨(0, 0, H), by rw [closure_prod_eq, closure_prod_eq, closure_Iio]; simp, rfl, by simp⟩

/-- pomozno -/
theorem pod {x y z H : ℝ} (h : z ≤ H) : ((x, y, z) : ℝ × ℝ × ℝ) ∈ closure ((univ : Set ℝ) ×ˢ (univ : Set ℝ) ×ˢ Iio H) := by
  rw [closure_prod_eq, closure_prod_eq, closure_Iio]; simp [h]

/-! ## Orodje: ravna ploskev -/

/-- Točka ploskve z naklonom θ: q.1 vodoravno, q.2 od presečišča z gladino navzdol po ploskvi. -/
noncomputable def lega (H θ : ℝ) (q : ℝ × ℝ) : ℝ × ℝ × ℝ := (q.1, q.2 * cos θ, H - q.2 * sin θ)
/-- Ploščina. -/
noncomputable def ploscina (A : Set (ℝ × ℝ)) : ℝ := (volume A).toReal
/-- Težišče, merjeno vzdolž ploskve. -/
noncomputable def yT (A : Set (ℝ × ℝ)) : ℝ := (∫ q in A, q.2) / ploscina A
/-- Ploskovni vztrajnostni moment okoli vodoravne osi skozi težišče. -/
noncomputable def IT (A : Set (ℝ × ℝ)) : ℝ := ∫ q in A, (q.2 - yT A) ^ 2
/-- Rezultanta nadtlaka P − p₀ na ploskev. -/
noncomputable def sila (P : ℝ × ℝ × ℝ → ℝ) (p₀ H θ : ℝ) (A : Set (ℝ × ℝ)) : ℝ := ∫ q in A, (P (lega H θ q) - p₀)
/-- Moment nadtlaka okoli vodoravne osi na razdalji t od presečišča z gladino. -/
noncomputable def moment (P : ℝ × ℝ × ℝ → ℝ) (p₀ H θ t : ℝ) (A : Set (ℝ × ℝ)) : ℝ := ∫ q in A, (q.2 - t) * (P (lega H θ q) - p₀)
/-- Središče tlaka: razdalja, na kateri ima rezultanta isti moment. -/
noncomputable def yP (P : ℝ × ℝ × ℝ → ℝ) (p₀ H θ : ℝ) (A : Set (ℝ × ℝ)) : ℝ := moment P p₀ H θ 0 A / sila P p₀ H θ A

/-- pomozno -/
theorem integr {A : Set (ℝ × ℝ)} (hA : IsCompact A) {f : ℝ × ℝ → ℝ} (hf : Continuous f) : IntegrableOn f A := hf.continuousOn.integrableOn_compact hA

/-- pomozno -/
theorem steiner {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A) :
    (∫ q in A, q.2) = yT A * ploscina A ∧ (∫ q in A, q.2 ^ 2) = IT A + yT A ^ 2 * ploscina A := by
  have h1 : (∫ q in A, q.2) = yT A * ploscina A := by unfold yT; field_simp
  refine ⟨h1, ?_⟩
  have e : ∀ q : ℝ × ℝ, (q.2 - yT A) ^ 2 = q.2 ^ 2 - 2 * yT A * q.2 + yT A ^ 2 := fun q => by ring
  have hc : IntegrableOn (fun _ : ℝ × ℝ => yT A ^ 2) A := integr hA continuous_const
  have hy : IntegrableOn (fun q : ℝ × ℝ => 2 * yT A * q.2) A := integr hA (by fun_prop)
  have hyy : IntegrableOn (fun q : ℝ × ℝ => q.2 ^ 2) A := integr hA (by fun_prop)
  have k : ∀ t : ℝ, yT A = t → IT A = (∫ q in A, q.2 ^ 2) - t ^ 2 * ploscina A := by
    rintro t rfl
    have hd : IntegrableOn (fun q : ℝ × ℝ => q.2 ^ 2 - 2 * yT A * q.2) A := integr hA (by fun_prop)
    unfold IT
    simp only [e]
    rw [integral_add hd hc, integral_sub hyy hy, integral_const_mul, h1, setIntegral_const, smul_eq_mul]
    change _ + ploscina A * _ = _
    ring
  linarith [k _ rfl]

/-- pomozno -/
theorem ploskev {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) : sila P p₀ H θ A = ρ * g * sin θ * (∫ q in A, q.2) ∧ sila P p₀ H θ A = ρ * g * (yT A * sin θ) * ploscina A ∧
      moment P p₀ H θ 0 A = ρ * g * sin θ * (∫ q in A, q.2 ^ 2) ∧ moment P p₀ H θ 0 A = ρ * g * sin θ * (IT A + yT A ^ 2 * ploscina A) := by
  have s := steiner hA h0
  have a : sila P p₀ H θ A = ρ * g * sin θ * (∫ q in A, q.2) := by
    rw [sila, ← integral_const_mul]
    refine setIntegral_congr_fun hA.measurableSet fun q hq => ?_
    change P (lega H θ q) - p₀ = _
    rw [tlak b (hp q hq)]; simp only [lega]; ring
  have c : moment P p₀ H θ 0 A = ρ * g * sin θ * (∫ q in A, q.2 ^ 2) := by
    rw [moment, ← integral_const_mul]
    refine setIntegral_congr_fun hA.measurableSet fun q hq => ?_
    change (q.2 - 0) * (P (lega H θ q) - p₀) = _
    rw [tlak b (hp q hq)]; simp only [lega]; ring
  exact ⟨a, by rw [a, s.1]; ring, c, by rw [c, s.2]⟩

/-- pomozno -/
theorem prijemalisce {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hk : ρ * g * sin θ ≠ 0) (hy : yT A ≠ 0) : yP P p₀ H θ A = yT A + IT A / (yT A * ploscina A) := by
  obtain ⟨-, a, -, c⟩ := ploskev b hA h0 hp
  have := h0.ne'
  rw [yP, a, c, show ρ * g * (yT A * sin θ) * ploscina A = ρ * g * sin θ * (yT A * ploscina A) by ring, mul_div_mul_left _ _ hk]
  field_simp; ring

/-- Pravokotnik širine b in višine a z zgornjim robom na razdalji c. -/
def prav (b c a : ℝ) : Set (ℝ × ℝ) := Icc 0 b ×ˢ Icc c (c + a)
/-- pomozno -/
theorem prav_k (b c a : ℝ) : IsCompact (prav b c a) := isCompact_Icc.prod isCompact_Icc
/-- pomozno -/
theorem prav_int {b a : ℝ} (c : ℝ) (hb : 0 ≤ b) (ha : 0 ≤ a) (f : ℝ → ℝ) : ∫ q in prav b c a, f q.2 = b * ∫ y in c..c + a, f y := by
  have := setIntegral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ)) (fun _ : ℝ => (1 : ℝ)) f (Icc 0 b) (Icc c (c + a))
  simp only [one_mul] at this
  rw [prav, Measure.volume_eq_prod, this, intervalIntegral.integral_of_le (by linarith), ← integral_Icc_eq_integral_Ioc]
  simp [hb]
/-- pomozno -/
theorem prav_mere {b a : ℝ} (c : ℝ) (hb : 0 < b) (ha : 0 < a) :
    ploscina (prav b c a) = a * b ∧ yT (prav b c a) = c + a / 2 ∧ IT (prav b c a) = b * a ^ 3 / 12 := by
  have h1 : ploscina (prav b c a) = a * b := by
    have := prav_int c hb.le ha.le fun _ => 1
    rw [setIntegral_const, intervalIntegral.integral_const] at this
    simp only [smul_eq_mul, mul_one] at this
    rw [ploscina]; change (volume (prav b c a)).toReal = _ at this; rw [this]; ring
  have h2 : yT (prav b c a) = c + a / 2 := by
    rw [yT, h1, prav_int c hb.le ha.le fun y => y, integral_id]; field_simp; ring
  refine ⟨h1, h2, ?_⟩
  rw [IT, h2, prav_int c hb.le ha.le fun y => (y - (c + a / 2)) ^ 2, intervalIntegral.integral_comp_sub_right (fun y => y ^ 2), integral_pow]
  norm_num; ring

/-- Navpična pravokotna ploskev: sila, središče tlaka in moment okoli zgornjega roba.
pomozno -/
theorem okno {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b' : Bazen g ρ p₀ H P Ω) {b a c : ℝ} (hb : 0 < b) (ha : 0 < a) (hc : 0 ≤ c)
    (hp : ∀ q ∈ prav b c a, lega H (π / 2) q ∈ closure Ω) (hk : ρ * g ≠ 0) :
    sila P p₀ H (π / 2) (prav b c a) = ρ * g * (c + a / 2) * (a * b) ∧
      yP P p₀ H (π / 2) (prav b c a) = c + a / 2 + b * a ^ 3 / 12 / ((c + a / 2) * (a * b)) ∧
      moment P p₀ H (π / 2) c (prav b c a) = ρ * g * (c + a / 2) * (a * b) * (yP P p₀ H (π / 2) (prav b c a) - c) := by
  obtain ⟨h1, h2, h3⟩ := prav_mere c hb ha
  have h0 : 0 < ploscina (prav b c a) := by rw [h1]; positivity
  have F := (ploskev b' (prav_k b c a) h0 hp).2.1
  have M := (ploskev b' (prav_k b c a) h0 hp).2.2.2
  have Y := prijemalisce b' (prav_k b c a) h0 hp (by rwa [sin_pi_div_two, mul_one]) (by rw [h2]; positivity)
  rw [sin_pi_div_two, h1, h2, mul_one] at F
  rw [sin_pi_div_two, h1, h2, h3, mul_one] at M
  rw [h1, h2, h3] at Y
  refine ⟨F, Y, ?_⟩
  have e : moment P p₀ H (π / 2) c (prav b c a) = moment P p₀ H (π / 2) 0 (prav b c a) - c * sila P p₀ H (π / 2) (prav b c a) := by
    have z := b'.zvezna
    rw [moment, moment, sila, ← integral_const_mul, ← integral_sub (integr (prav_k b c a) (by unfold lega; fun_prop)) (integr (prav_k b c a) (by unfold lega; fun_prop))]
    exact integral_congr_ae (Eventually.of_forall fun q => by ring)
  rw [e, M, F, Y]
  have : c + a / 2 ≠ 0 := by positivity
  field_simp; ring

/-- pomozno -/
theorem okno_pod {b c a H : ℝ} (hc : 0 ≤ c) : ∀ q ∈ prav b c a, lega H (π / 2) q ∈ closure ((univ : Set ℝ) ×ˢ (univ : Set ℝ) ×ˢ Iio H) := by
  rintro ⟨x, y⟩ ⟨-, hy⟩
  refine pod ?_
  rw [sin_pi_div_two]; simp only [mem_Icc] at hy; linarith [hy.1]

/-! ## Orodje: vzgon -/

/-- pomozno -/
theorem stolpci {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u) (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) {φ : ℝ × ℝ → ℝ} (hφ : Continuous φ) :
    ∫ r in regionBetween u w A, φ r.1 = ∫ q in A, φ q * (w q - u q) := by
  have hR := measurableSet_regionBetween hu.measurable hw.measurable hA.measurableSet
  obtain ⟨m, hm⟩ := (hA.image hu).bddBelow
  obtain ⟨M, hM⟩ := (hA.image hw).bddAbove
  have sub : regionBetween u w A ⊆ A ×ˢ Icc m M := fun r hr =>
    ⟨hr.1, (hm (mem_image_of_mem u hr.1)).trans hr.2.1.le, hr.2.2.le.trans (hM (mem_image_of_mem w hr.1))⟩
  have i : IntegrableOn (fun r : (ℝ × ℝ) × ℝ => φ r.1) (regionBetween u w A) :=
    ((hφ.comp continuous_fst).continuousOn.integrableOn_compact (hA.prod isCompact_Icc)).mono_set sub
  rw [← integral_indicator hR, ← integral_indicator hA.measurableSet, Measure.volume_eq_prod, integral_prod _ (by rw [← Measure.volume_eq_prod]; exact i.integrable_indicator hR)]
  refine integral_congr_ae (Eventually.of_forall fun q => ?_)
  by_cases hq : q ∈ A
  · have e : (fun z => (regionBetween u w A).indicator (fun r : (ℝ × ℝ) × ℝ => φ r.1) (q, z)) = (Ioo (u q) (w q)).indicator fun _ => φ q := by
      ext z; simp only [indicator, regionBetween, Set.mem_ofPred_eq, hq, true_and]
    simp only [e, indicator_of_mem hq]
    rw [integral_indicator measurableSet_Ioo, setIntegral_const, smul_eq_mul]
    simp [h q hq, mul_comm]
  · have e : (fun z => (regionBetween u w A).indicator (fun r : (ℝ × ℝ) × ℝ => φ r.1) (q, z)) = fun _ => 0 := by
      ext z; simp only [indicator, regionBetween, Set.mem_ofPred_eq, hq, false_and, ite_false]
    simp only [e, indicator_of_notMem hq, integral_zero]

/-- Prostornina telesa med ploskvama u in w nad osnovo A. -/
noncomputable def prostornina (u w : ℝ × ℝ → ℝ) (A : Set (ℝ × ℝ)) : ℝ := (volume (regionBetween u w A)).toReal

/-- Rezultanta tlaka na spodnjo minus na zgornjo ploskev telesa in momenta te rezultante.
pomozno -/
theorem arhimed {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u)
    (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) (h1 : ∀ q ∈ A, (q.1, q.2, u q) ∈ closure Ω) (h2 : ∀ q ∈ A, (q.1, q.2, w q) ∈ closure Ω) :
    ∫ q in A, (P (q.1, q.2, u q) - P (q.1, q.2, w q)) = ρ * g * prostornina u w A ∧
      (∫ q in A, q.1 * (P (q.1, q.2, u q) - P (q.1, q.2, w q))) = ρ * g * ∫ r in regionBetween u w A, r.1.1 ∧
      (∫ q in A, q.2 * (P (q.1, q.2, u q) - P (q.1, q.2, w q))) = ρ * g * ∫ r in regionBetween u w A, r.1.2 := by
  have k : ∀ φ : ℝ × ℝ → ℝ, Continuous φ → ∫ q in A, φ q * (P (q.1, q.2, u q) - P (q.1, q.2, w q)) = ρ * g * ∫ r in regionBetween u w A, φ r.1 := fun φ hφ => by
    rw [stolpci hA hu hw h hφ, ← integral_const_mul]
    refine setIntegral_congr_fun hA.measurableSet fun q hq => ?_
    simp only [tlak b (h1 q hq), tlak b (h2 q hq)]; ring
  refine ⟨?_, k _ continuous_fst, k _ continuous_snd⟩
  have := k (fun _ => 1) continuous_const
  simp only [one_mul, setIntegral_const, smul_eq_mul, mul_one] at this
  exact this

/-- Kocka z robom 1 ali kvader z osnovo 1 × 1 pod gladino.
pomozno -/
theorem kv : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := isCompact_Icc.prod isCompact_Icc

/-- pomozno -/
theorem bar_meja (x a e : ℝ) (h1 : a - e ≤ x) (h2 : x ≤ a + e) : |x - a| ≤ e := abs_le.2 ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem prost {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u) (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) :
    prostornina u w A = ∫ q in A, (w q - u q) := by
  have := stolpci hA hu hw h (φ := fun _ => 1) continuous_const
  simp only [one_mul, setIntegral_const, smul_eq_mul, mul_one] at this
  exact this

/-- Sila tlaka na vodoravno ploskev A na višini z, zmanjšana za stalni tlak t z druge strani.
pomozno -/
theorem dno {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (z t : ℝ)
    (h : ∀ q ∈ A, (q.1, q.2, z) ∈ closure Ω) : ∫ q in A, (P (q.1, q.2, z) - t) = (p₀ + ρ * g * (H - z) - t) * ploscina A := by
  rw [show ∫ q in A, (P (q.1, q.2, z) - t) = ∫ _ in A, (p₀ + ρ * g * (H - z) - t) from
    setIntegral_congr_fun hA.measurableSet fun q hq => by simp only [tlak b (h q hq)], setIntegral_const, smul_eq_mul]
  exact mul_comm _ _

/-- pomozno -/
theorem IT_poz {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A) : 0 < IT A := by
  rw [IT, setIntegral_pos_iff_support_of_nonneg_ae (Eventually.of_forall fun q => sq_nonneg _) (integr hA (by fun_prop))]
  have n : volume {q : ℝ × ℝ | q.2 = yT A} = 0 := by
    have : {q : ℝ × ℝ | q.2 = yT A} = univ ×ˢ {yT A} := by ext q; simp
    rw [this, Measure.volume_eq_prod, Measure.prod_prod]; simp
  have e : Function.support (fun q : ℝ × ℝ => (q.2 - yT A) ^ 2) ∩ A = A \ {q | q.2 = yT A} := by
    ext q; simp [sub_eq_zero, and_comm]
  rw [e, measure_sdiff_null n]
  exact (ENNReal.toReal_pos_iff.1 h0).1

/-- Vzgon in teža plavajočega telesa.
pomozno -/
theorem plavanje {g ρ ρt V : ℝ} (hg : 0 < g) (hρ : 0 < ρ) (ht : 0 < ρt) (hV : 0 < V) :
    (ρt < ρ → ∀ Vp, (0 < Vp ∧ Vp < V ∧ ρ * g * Vp = ρt * g * V ↔ Vp / V = ρt / ρ)) ∧ (ρ < ρt → ∀ Vp ≤ V, ρ * g * Vp < ρt * g * V) := by
  refine ⟨fun hlt Vp => ?_, fun hlt Vp hVp => ?_⟩
  · rw [div_eq_div_iff hV.ne' hρ.ne']
    constructor
    · rintro ⟨-, -, e⟩; exact mul_right_cancel₀ hg.ne' (by linarith)
    · intro e
      have := mul_pos ht hV
      refine ⟨by_contra fun h => ?_, by_contra fun h => ?_, by linear_combination g * e⟩ <;> nlinarith
  · have : ρ * Vp < ρt * V := by nlinarith
    nlinarith

/-- 1 bar v paskalih. -/
def bar : ℝ := 100000

/-! ## Razlaga: tlak v globini -/

/-- Stolpec vode nad kvadratom s stranico 1, visok 2. -/
def stolpec : Set (ℝ × ℝ × ℝ) := Icc 0 1 ×ˢ Icc 0 1 ×ˢ Icc 0 2

/-- Prostornina stolpca kot mera množice.
trditev: UNI-ULFKKT-KI1/hidrostatika#stolpec-prostornina
besedilo: »Prostornina stolpca: $1\,\mathrm{m^2} \cdot 2\,\mathrm{m} = 2\,\mathrm{m^3}$.« -/
theorem stolpec_prostornina : (volume stolpec).toReal = 1 * 2 ∧ (1 * 2 : ℝ) = 2 := by
  constructor
  · simp only [stolpec, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc]; norm_num
  · norm_num

/-- Masa je gostota krat prostornina stolpca.
trditev: UNI-ULFKKT-KI1/hidrostatika#stolpec-masa
besedilo: »Masa: $1000\,\mathrm{kg/m^3} \cdot 2\,\mathrm{m^3} = 2000\,\mathrm{kg}$.« -/
theorem stolpec_masa : 1000 * (volume stolpec).toReal = 2000 := by rw [stolpec_prostornina.1]; norm_num

/-- Teža stolpca.
trditev: UNI-ULFKKT-KI1/hidrostatika#stolpec-teza
besedilo: »Teža: $2000\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 19\,620\,\mathrm{N}$.« -/
theorem stolpec_teza : 1000 * (volume stolpec).toReal * 9.81 = 19620 := by rw [stolpec_prostornina.1]; norm_num

/-- Sila vode (brez zračnega tlaka) na kvadrat 1 × 1 v globini 2 m, tlak kot sila na ploščino in absolutni tlak v vsaki točki te globine.
trditev: UNI-ULFKKT-KI1/hidrostatika#tlak-dva-metra
besedilo: »Voda torej pritiska na kvadrat z $19\,620\,\mathrm{N}$. **Tlak** je sila na enoto ploskve, $p = F/A$, torej $19\,620\,\mathrm{Pa}$. Nad gladino je še zrak z zračnim tlakom $p_0 \approx 101\,325\,\mathrm{Pa}$, ki se prenese skozi vodo. Skupaj: $120\,945\,\mathrm{Pa}$, okoli $1{,}21\,\mathrm{bar}$.« -/
theorem tlak_dva_metra {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω)
    (h : ∀ q ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, (q.1, q.2, H - 2) ∈ closure Ω) :
    ∫ q in Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, (P (q.1, q.2, H - 2) - 101325) = 19620 ∧
      (∫ q in Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, (P (q.1, q.2, H - 2) - 101325)) / ploscina (Icc 0 1 ×ˢ Icc 0 1) = 19620 ∧
      ∀ q ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, P (q.1, q.2, H - 2) = 101325 + 19620 ∧ P (q.1, q.2, H - 2) = 120945 ∧ |P (q.1, q.2, H - 2) / bar - 1.21| ≤ 0.005 := by
  have e : ploscina (Icc 0 1 ×ˢ Icc 0 1) = 1 := by
    simp only [ploscina, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc]; norm_num
  rw [dno b kv _ _ h, e]
  refine ⟨by norm_num, by norm_num, fun q hq => ?_⟩
  rw [tlak b (h q hq), bar]
  exact ⟨by norm_num, by norm_num, by rw [abs_le]; constructor <;> norm_num⟩

example := tlak_dva_metra (zgled 9.81 1000 101325 3) (fun q _ => pod (by norm_num))

/-- Tlak v vsaki točki na globini h, za posodo poljubne oblike in velikosti.
trditev: UNI-ULFKKT-KI1/hidrostatika#tlak-v-globini
besedilo: »$$p = p_0 + \rho g h$$« -/
theorem tlak_v_globini {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (h : ℝ) (hh : q.2.2 = H - h) :
    P q = p₀ + ρ * g * h := by rw [tlak b hq, hh]; ring

example := tlak_v_globini (zgled 9.81 1000 101325 3) (0, 0, 1) (pod (by norm_num)) 2 (by norm_num)

/-- Osnovna enačba za poljubno zvezno gostoto, izpeljana iz ravnovesja kvadrov.
trditev: UNI-ULFKKT-KI1/hidrostatika#osnovna-enacba
besedilo: »$$\frac{\mathrm{d}p}{\mathrm{d}z} = -\rho g, \qquad \frac{\partial p}{\partial x} = \frac{\partial p}{\partial y} = 0.$$« -/
theorem osnovna_enacba {g : ℝ} {ρ P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (o : IsOpen Ω) (hρ : Continuous ρ) (hP : Continuous P) (m : Mirno g ρ P Ω)
    (x y z : ℝ) (h : (x, y, z) ∈ Ω) :
    HasDerivAt (fun s => P (x, y, s)) (-ρ (x, y, z) * g) z ∧ HasDerivAt (fun s => P (s, y, z)) 0 x ∧ HasDerivAt (fun s => P (x, s, z)) 0 y := by
  obtain ⟨ε, h0, k⟩ := lokalno o hρ hP m x y z h
  have a0 : ∀ t : ℝ, |t - t| < ε := fun t => by simpa using h0
  have nb : ∀ t : ℝ, ∀ᶠ s in 𝓝 t, |s - t| < ε := fun t => by
    filter_upwards [Metric.ball_mem_nhds t h0] with s hs; simpa [Real.dist_eq] using hs
  refine ⟨?_, ?_, ?_⟩
  · have hc : Continuous fun v => ρ (x, y, v) := by fun_prop
    have d := ((intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable z z) hc.stronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt).const_mul g).const_sub (P (x, y, z))
    refine (d.congr_deriv (by ring)).congr_of_eventuallyEq ?_
    filter_upwards [nb z] with s hs using (k x y s (a0 x) (a0 y) hs).2
  · refine (hasDerivAt_const x (P (x, y, z))).congr_of_eventuallyEq ?_
    filter_upwards [nb x] with s hs using (k s y z hs (a0 y) (a0 z)).1
  · refine (hasDerivAt_const y (P (x, y, z))).congr_of_eventuallyEq ?_
    filter_upwards [nb y] with s hs using (k x s z (a0 x) hs (a0 z)).1

example := osnovna_enacba ((zgled 9.81 1000 101325 3).odprta) (continuous_const) ((zgled 9.81 1000 101325 3).zvezna) ((zgled 9.81 1000 101325 3).mirno) 0 0 1 (by simp)

/-- Izpeljava pri stalni gostoti: vsota sil na kvader z dnom S in višino d, dp po krajšanju, enak tlak v vodoravni smeri, tlak v globini h.
trditev: UNI-ULFKKT-KI1/hidrostatika#izpeljava-tlaka
besedilo: »Na kvader tekočine z dnom $\mathrm{d}A$ in višino $\mathrm{d}z$ delujejo tlačna sila od spodaj $p\,\mathrm{d}A$, od zgoraj $(p + \mathrm{d}p)\,\mathrm{d}A$ in teža $\rho g\,\mathrm{d}A\,\mathrm{d}z$. V mirovanju je vsota nič, po krajšanju z $\mathrm{d}A$ ostane $\mathrm{d}p = -\rho g\,\mathrm{d}z$; vodoravno teže ni, zato se tlak vodoravno ne spreminja. Če je $\rho$ stalna (nestisljiva tekočina), integracija od gladine s tlakom $p_0$ navzdol do globine $h$ da $p = p_0 + \rho g h$.« -/
theorem izpeljava_tlaka {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (x y z : ℝ) (h : (x, y, z) ∈ closure Ω) :
    (∀ d, (x, y, z + d) ∈ closure Ω → (∀ S, P (x, y, z) * S - (P (x, y, z) + (P (x, y, z + d) - P (x, y, z))) * S - ρ * g * S * d = 0) ∧
      P (x, y, z + d) - P (x, y, z) = -ρ * g * d) ∧
      (∀ x' y', (x', y', z) ∈ closure Ω → P (x', y', z) = P (x, y, z)) ∧ ∀ h, z = H - h → P (x, y, z) = p₀ + ρ * g * h := by
  refine ⟨fun d hd => ⟨fun S => ?_, ?_⟩, fun x' y' hh => ?_, fun t ht => tlak_v_globini b _ h t ht⟩
  · rw [tlak b h, tlak b hd]; ring
  · rw [tlak b h, tlak b hd]; ring
  · rw [tlak b h, tlak b hh]

example := izpeljava_tlaka (zgled 9.81 1000 101325 3) 0 0 1 (pod (by norm_num))

/-- Vezne posode; U-cevni manometer: tekočini gostote ρ v levem in desnem kraku (tlaka p₁ in p₂ na priključkih na isti višini z), merilna tekočina se ju dotika v točkah s in r,
katerih višini se razlikujeta za d (= Δh; gladina je nižja na strani tlaka p₁).
trditev: UNI-ULFKKT-KI1/hidrostatika#vezne-posode
besedilo: »V povezani mirujoči tekočini iste gostote je tlak na isti višini povsod enak (vezne posode). Pri U-cevnem manometru z merilno tekočino gostote $\rho_\mathrm{m}$, priključenem na dve točki na isti višini v tekočini gostote $\rho$, od tod sledi $p_1 - p_2 = (\rho_\mathrm{m} - \rho)\,g\,\Delta h$, kjer je $\Delta h$ razlika gladin merilne tekočine.« -/
theorem vezne_posode {g ρ ρm p₁ p₂ pm z hm : ℝ} {L D M : ℝ × ℝ × ℝ → ℝ} {ΩL ΩD ΩM : Set (ℝ × ℝ × ℝ)} (bL : Bazen g ρ p₁ z L ΩL) (bD : Bazen g ρ p₂ z D ΩD)
    (bM : Bazen g ρm pm hm M ΩM) (s r : ℝ × ℝ × ℝ) (d : ℝ) (hs : s ∈ closure ΩL) (hs' : s ∈ closure ΩM) (hr : r ∈ closure ΩD) (hr' : r ∈ closure ΩM) (es : L s = M s) (er : D r = M r)
    (hd : r.2.2 = s.2.2 + d) : (∀ a ∈ closure ΩL, ∀ c ∈ closure ΩL, a.2.2 = c.2.2 → L a = L c) ∧ p₁ - p₂ = (ρm - ρ) * g * d := by
  refine ⟨fun a ha c hc e => by rw [tlak bL ha, tlak bL hc, e], ?_⟩
  rw [tlak bL hs, tlak bM hs'] at es
  rw [tlak bD hr, tlak bM hr', hd] at er
  linarith

example := vezne_posode (zgled 10 1 1000 5) (zgled 10 1 960 5) (zgled 10 3 980 3) (0, 0, 1) (1, 0, 3) 2 (pod (by norm_num)) (pod (by norm_num)) (pod (by norm_num)) (pod (by norm_num))
  (by norm_num) (by norm_num) (by norm_num)

/-- Prizma velikosti t (poševna stranica s = t, dz = t sin α, dx = t cos α) z globino dy; px, pz, ps so povprečni tlaki na njenih ploskvah, X, Z, S pa njihove limite, ko
prizmo skrčimo v točko. Predpostavki sta ravnovesji sil v smereh x in z.
trditev: UNI-ULFKKT-KI1/hidrostatika#tlak-v-vse-smeri
besedilo: »Ker je $\mathrm{d}s\sin\alpha = \mathrm{d}z$ in $\mathrm{d}s\cos\alpha = \mathrm{d}x$, da ravnovesje v smeri $x$: $p_x\,\mathrm{d}z\,\mathrm{d}y = p_s\,\mathrm{d}s\sin\alpha\,\mathrm{d}y$, torej $p_x = p_s$. V smeri $z$: $p_z\,\mathrm{d}x\,\mathrm{d}y = p_s\,\mathrm{d}s\cos\alpha\,\mathrm{d}y + \tfrac12\rho g\,\mathrm{d}x\,\mathrm{d}z\,\mathrm{d}y$, torej $p_z = p_s + \tfrac12\rho g\,\mathrm{d}z \to p_s$, ko prizmo skrčimo v točko. Ker je $\alpha$ poljuben, je tlak v točki neodvisen od smeri.« -/
theorem tlak_v_vse_smeri {g ρ α dy X Z S : ℝ} {px pz ps : ℝ → ℝ} (h1 : 0 < sin α) (h2 : 0 < cos α) (hy : 0 < dy)
    (ex : ∀ t > 0, px t * (t * sin α) * dy = ps t * t * sin α * dy)
    (ez : ∀ t > 0, pz t * (t * cos α) * dy = ps t * t * cos α * dy + 1 / 2 * ρ * g * (t * cos α) * (t * sin α) * dy)
    (lx : Tendsto px (𝓝[>] 0) (𝓝 X)) (lz : Tendsto pz (𝓝[>] 0) (𝓝 Z)) (ls : Tendsto ps (𝓝[>] 0) (𝓝 S)) :
    (∀ t > 0, px t = ps t ∧ pz t = ps t + 1 / 2 * ρ * g * (t * sin α)) ∧ X = S ∧ Z = S := by
  have k : ∀ t > 0, px t = ps t ∧ pz t = ps t + 1 / 2 * ρ * g * (t * sin α) := fun t ht =>
    ⟨mul_right_cancel₀ (mul_pos (mul_pos ht h1) hy).ne' (by linear_combination ex t ht), mul_right_cancel₀ (mul_pos (mul_pos ht h2) hy).ne' (by linear_combination ez t ht)⟩
  refine ⟨k, tendsto_nhds_unique (lx.congr' ?_) ls, tendsto_nhds_unique (f := fun t => ps t + 1 / 2 * ρ * g * (t * sin α)) (l := 𝓝[>] (0 : ℝ)) (lz.congr' ?_) ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with t ht using (k t ht).1
  · filter_upwards [self_mem_nhdsWithin] with t ht using (k t ht).2
  · have c : Tendsto (fun t : ℝ => 1 / 2 * ρ * g * (t * sin α)) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => 1 / 2 * ρ * g * (t * sin α) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    simpa using ls.add c

example := tlak_v_vse_smeri (g := 2) (ρ := 1) (α := π / 4) (dy := 1) (X := 5) (Z := 5) (S := 5) (px := fun _ => 5) (pz := fun t => 5 + 1 / 2 * 1 * 2 * (t * sin (π / 4)))
  (ps := fun _ => 5) (by rw [sin_pi_div_four]; positivity) (by rw [cos_pi_div_four]; positivity) one_pos (fun t _ => by ring) (fun t _ => by ring) tendsto_const_nhds
  (by simpa using ((by fun_prop : Continuous fun t : ℝ => 5 + 1 / 2 * 1 * 2 * (t * sin (π / 4))).tendsto 0).mono_left nhdsWithin_le_nhds) tendsto_const_nhds

/-- Nadtlak 4 bar je z zračnim tlakom 101 325 Pa okoli 5 bar absolutno; 10 m vode doda med 0,95 in 1,05 bar.
trditev: UNI-ULFKKT-KI1/hidrostatika#enote-in-nadtlak
besedilo: »Merilnik v pnevmatiki kolesa, ki kaže $4\,\mathrm{bar}$, pomeni okoli $5\,\mathrm{bar}$ absolutno. Enote: $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$. Pri vodi vsakih $10\,\mathrm{m}$ globine doda približno $1\,\mathrm{bar}$.« -/
theorem enote_in_nadtlak : bar = 10 ^ 5 ∧ |(4 * bar + 101325) / bar - 5| ≤ 0.05 ∧
    ∀ {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)}, Bazen 9.81 1000 101325 H P Ω → ∀ q ∈ closure Ω, ∀ r ∈ closure Ω, r.2.2 = q.2.2 - 10 → |(P r - P q) / bar - 1| ≤ 0.05 := by
  refine ⟨by norm_num [bar], by rw [abs_le, bar]; constructor <;> norm_num, fun b q hq r hr e => ?_⟩
  rw [tlak b hq, tlak b hr, e, abs_le, bar]; constructor <;> ring_nf <;> norm_num

example := enote_in_nadtlak.2.2 (zgled 9.81 1000 101325 20) (0, 0, 15) (pod (by norm_num)) (0, 0, 5) (pod (by norm_num)) (by norm_num)

/-! ## Razlaga: sila na ravno ploskev -/

/-- Dno: sila je tlak krat ploščina. Ploskev z naklonom θ: tlak je linearna funkcija razdalje y, povprečni tlak je tlak v točki na globini težišča.
trditev: UNI-ULFKKT-KI1/hidrostatika#povprecni-tlak
besedilo: »Na vodoravno ploskev (dno) je tlak povsod enak, zato je sila $F = pA$. Na navpično steno pa tlak z globino linearno narašča. Ker je odvisnost linearna, je povprečni tlak na ploskvi enak tlaku v njenem **težišču**« -/
theorem povprecni_tlak {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A) :
    (∀ z, (∀ q ∈ A, (q.1, q.2, z) ∈ closure Ω) → ∀ s ∈ A, ∫ q in A, P (q.1, q.2, z) = P (s.1, s.2, z) * ploscina A) ∧
      ((∀ q ∈ A, lega H θ q ∈ closure Ω) → (∀ q ∈ A, P (lega H θ q) = p₀ + ρ * g * sin θ * q.2) ∧
        ∀ t ∈ closure Ω, t.2.2 = H - yT A * sin θ → (∫ q in A, P (lega H θ q)) / ploscina A = P t) := by
  refine ⟨fun z h s hs => ?_, fun hp => ⟨fun q hq => by rw [tlak b (hp q hq)]; simp only [lega]; ring, fun t ht e => ?_⟩⟩
  · have := dno b hA z 0 h
    simp only [sub_zero] at this
    rw [this, tlak b (h s hs)]
  · have z := b.zvezna
    have F := (ploskev b hA h0 hp).2.1
    rw [sila, integral_sub (integr hA (by unfold lega; fun_prop)) (integr hA continuous_const), setIntegral_const, smul_eq_mul] at F
    change _ - ploscina A * p₀ = _ at F
    rw [tlak b ht, e, div_eq_iff h0.ne']; linarith

example := (povprecni_tlak (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num)).2 (okno_pod (by norm_num))

/-- Rezultanta nadtlaka na ploskev poljubne oblike z naklonom θ; globina težišča je yT·sin θ.
trditev: UNI-ULFKKT-KI1/hidrostatika#sila-na-ploskev
besedilo: »$$F = \rho g h_\mathrm{T} A,$$« -/
theorem sila_na_ploskev {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hT : ℝ) (e : hT = yT A * sin θ) : sila P p₀ H θ A = ρ * g * hT * ploscina A := by rw [e]; exact (ploskev b hA h0 hp).2.1

example := sila_na_ploskev (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num) (okno_pod (by norm_num)) 2
  (by rw [(prav_mere 1 one_pos two_pos).2.1, sin_pi_div_two]; norm_num)

/-- Izpeljava sile in momenta okoli presečišča z gladino; pogoj: ρ g sin θ ≠ 0 in težišče ni na gladini.
trditev: UNI-ULFKKT-KI1/hidrostatika#izpeljava-sile
besedilo: »$F = \rho g \sin\theta \int_A y\,\mathrm{d}A = \rho g \sin\theta\, y_\mathrm{T} A = \rho g h_\mathrm{T} A$, ker je po definiciji težišča $\int_A y\,\mathrm{d}A = y_\mathrm{T} A$. Moment okoli presečišča z gladino: $F y_\mathrm{P} = \rho g \sin\theta \int_A y^2\,\mathrm{d}A = \rho g \sin\theta\,(I_\mathrm{T} + y_\mathrm{T}^2 A)$ po Steinerjevem izreku« -/
theorem izpeljava_sile {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hk : ρ * g * sin θ ≠ 0) (hy : yT A ≠ 0) :
    sila P p₀ H θ A = ρ * g * sin θ * (∫ q in A, q.2) ∧ sila P p₀ H θ A = ρ * g * sin θ * yT A * ploscina A ∧ sila P p₀ H θ A = ρ * g * (yT A * sin θ) * ploscina A ∧
      (∫ q in A, q.2) = yT A * ploscina A ∧ sila P p₀ H θ A * yP P p₀ H θ A = ρ * g * sin θ * (∫ q in A, q.2 ^ 2) ∧
      sila P p₀ H θ A * yP P p₀ H θ A = ρ * g * sin θ * (IT A + yT A ^ 2 * ploscina A) := by
  obtain ⟨a, a', c, d⟩ := ploskev b hA h0 hp
  have f0 : sila P p₀ H θ A ≠ 0 := by
    rw [a', show ρ * g * (yT A * sin θ) * ploscina A = ρ * g * sin θ * yT A * ploscina A by ring]; exact mul_ne_zero (mul_ne_zero hk hy) h0.ne'
  refine ⟨a, by rw [a']; ring, a', (steiner hA h0).1, ?_, ?_⟩ <;> rw [yP, mul_div_cancel₀ _ f0]
  exacts [c, d]

example := izpeljava_sile (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num) (okno_pod (by norm_num))
  (by rw [sin_pi_div_two]; norm_num) (by rw [(prav_mere 1 one_pos two_pos).2.1]; norm_num)

/-- Lega središča tlaka (ρ g sin θ ≠ 0, težišče ni na gladini).
trditev: UNI-ULFKKT-KI1/hidrostatika#sredisce-tlaka
besedilo: »$$y_\mathrm{P} = y_\mathrm{T} + \frac{I_\mathrm{T}}{y_\mathrm{T} A}.$$« -/
theorem sredisce_tlaka {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hk : ρ * g * sin θ ≠ 0) (hy : yT A ≠ 0) : yP P p₀ H θ A = yT A + IT A / (yT A * ploscina A) := prijemalisce b hA h0 hp hk hy

example := sredisce_tlaka (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num) (okno_pod (by norm_num))
  (by rw [sin_pi_div_two]; norm_num) (by rw [(prav_mere 1 one_pos two_pos).2.1]; norm_num)

/-! ## Razlaga: vzgon -/

/-- Kocka z robom a, dno na višini z: razlika sil na spodnjo in zgornjo ploskev.
trditev: UNI-ULFKKT-KI1/hidrostatika#vzgon-kocke
besedilo: »$$F_\mathrm{vz} = \rho g a \cdot a^2 = \rho g V.$$« -/
theorem vzgon_kocke {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (a z : ℝ) (ha : 0 < a)
    (h : ∀ q ∈ Icc 0 a ×ˢ Icc 0 a, (q.1, q.2, z) ∈ closure Ω ∧ (q.1, q.2, z + a) ∈ closure Ω) :
    ∫ q in Icc 0 a ×ˢ Icc 0 a, (P (q.1, q.2, z) - P (q.1, q.2, z + a)) = ρ * g * a * a ^ 2 ∧
      ρ * g * a * a ^ 2 = ρ * g * prostornina (fun _ => z) (fun _ => z + a) (Icc 0 a ×ˢ Icc 0 a) := by
  have hA : IsCompact (Icc (0 : ℝ) a ×ˢ Icc (0 : ℝ) a) := isCompact_Icc.prod isCompact_Icc
  have V : prostornina (fun _ => z) (fun _ => z + a) (Icc 0 a ×ˢ Icc 0 a) = a * a ^ 2 := by
    rw [prost hA continuous_const continuous_const fun _ _ => by linarith, setIntegral_const, measureReal_def, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc,
      sub_zero, ENNReal.toReal_mul, ENNReal.toReal_ofReal ha.le, smul_eq_mul]; ring
  have F := (arhimed b hA (u := fun _ => z) (w := fun _ => z + a) continuous_const continuous_const (fun _ _ => by linarith) (fun q hq => (h q hq).1) (fun q hq => (h q hq).2)).1
  rw [F, V]; exact ⟨by ring, by ring⟩

example := vzgon_kocke (zgled 9.81 1000 101325 5) 2 1 (by norm_num) (fun q _ => ⟨pod (by norm_num), pod (by norm_num)⟩)

/-- Arhimedov zakon za telo med ploskvama u ≤ w nad osnovo A, potopljeno v celoti: navpična rezultanta, vodoravni rezultanti (telo med ploskvama l in d v smeri x ali y nad
navpično projekcijo B) in navora: rezultanta v težišču izpodrinjene tekočine ima enak navor kot navpične tlačne sile, navor vodoravnih tlačnih sil pa je
pri vsaki ročici r(q) (y ali z, x ali z) nič, ker se sili v paru točk na isti vodoravni premici izničita.
trditev: UNI-ULFKKT-KI1/hidrostatika#arhimedov-zakon
besedilo: »naj bo telo s prostornino $V$ v mirujoči tekočini s stalno gostoto $\rho$ in naj tekočina obdaja vso njegovo površino. Potem je rezultanta tlačnih sil nanj navpično navzgor, $F_\mathrm{vz} = \rho g V$, in prijemlje v težišču izpodrinjene tekočine (**središče vzgona**)« -/
theorem arhimedov_zakon {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u)
    (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) (h1 : ∀ q ∈ A, (q.1, q.2, u q) ∈ closure Ω) (h2 : ∀ q ∈ A, (q.1, q.2, w q) ∈ closure Ω) (hV : prostornina u w A ≠ 0) :
    ∫ q in A, (P (q.1, q.2, u q) - P (q.1, q.2, w q)) = ρ * g * prostornina u w A ∧
      (∫ q in A, q.1 * (P (q.1, q.2, u q) - P (q.1, q.2, w q))) = ρ * g * prostornina u w A * ((∫ r in regionBetween u w A, r.1.1) / prostornina u w A) ∧
      (∫ q in A, q.2 * (P (q.1, q.2, u q) - P (q.1, q.2, w q))) = ρ * g * prostornina u w A * ((∫ r in regionBetween u w A, r.1.2) / prostornina u w A) ∧
      ∀ (B : Set (ℝ × ℝ)) (l d r : ℝ × ℝ → ℝ), MeasurableSet B →
        ((∀ q ∈ B, (l q, q.1, q.2) ∈ closure Ω ∧ (d q, q.1, q.2) ∈ closure Ω) → ∫ q in B, (P (l q, q.1, q.2) - P (d q, q.1, q.2)) = 0 ∧ ∫ q in B, r q * (P (l q, q.1, q.2) - P (d q, q.1, q.2)) = 0) ∧
        ((∀ q ∈ B, (q.1, l q, q.2) ∈ closure Ω ∧ (q.1, d q, q.2) ∈ closure Ω) → ∫ q in B, (P (q.1, l q, q.2) - P (q.1, d q, q.2)) = 0 ∧ ∫ q in B, r q * (P (q.1, l q, q.2) - P (q.1, d q, q.2)) = 0) := by
  obtain ⟨a, c, d⟩ := arhimed b hA hu hw h h1 h2
  refine ⟨a, by rw [c]; field_simp, by rw [d]; field_simp, fun B l d r hB => ⟨fun k => ⟨?_, ?_⟩, fun k => ⟨?_, ?_⟩⟩⟩ <;>
  · rw [setIntegral_congr_fun hB (g := fun _ => 0) fun q hq => by simp only [tlak b (k q hq).1, tlak b (k q hq).2, sub_self, mul_zero]]; simp

/-- pomozno -/
theorem kv_prost : prostornina (fun _ => 1) (fun _ => 3) (Icc 0 1 ×ˢ Icc 0 1) = 2 := by
  rw [prost kv continuous_const continuous_const fun _ _ => by norm_num, setIntegral_const, measureReal_def, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc]; norm_num

example := (arhimedov_zakon (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by rw [kv_prost]; norm_num)).2.2.2 (Icc 0 1 ×ˢ Icc 0 1) (fun _ => 0) (fun _ => 1) (fun q => q.2) (measurableSet_Icc.prod measurableSet_Icc)
example := (arhimedov_zakon (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by rw [kv_prost]; norm_num)).2.2.2 (Icc 0 1 ×ˢ Icc 0 1) (fun _ => 0) (fun _ => 1) (fun q => q.2) (measurableSet_Icc.prod measurableSet_Icc)
  |>.1 (fun q hq => ⟨pod (hq.2.2.trans (by norm_num)), pod (hq.2.2.trans (by norm_num))⟩)
example := (arhimedov_zakon (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by rw [kv_prost]; norm_num)).2.2.2 (Icc 0 1 ×ˢ Icc 0 1) (fun _ => 0) (fun _ => 1) (fun q => q.2) (measurableSet_Icc.prod measurableSet_Icc)
  |>.2 (fun q hq => ⟨pod (hq.2.2.trans (by norm_num)), pod (hq.2.2.trans (by norm_num))⟩)

/-- Ravnovesje vzgona in teže z deloma potopljeno prostornino obstaja pri manjši gostoti telesa natanko pri deležu ρt/ρ; gostejše telo je tudi povsem potopljeno težje od vzgona.
trditev: UNI-ULFKKT-KI1/hidrostatika#plavanje-telesa
besedilo: »Telo plava, če je njegova povprečna gostota $\bar\rho$ manjša od gostote tekočine. Tedaj se potopi le toliko, da vzgon potopljenega dela uravnoteži težo: $\rho g V_\mathrm{pot} = \bar\rho g V$, torej $V_\mathrm{pot}/V = \bar\rho/\rho$.« -/
theorem plavanje_telesa {g ρ ρt V : ℝ} (hg : 0 < g) (hρ : 0 < ρ) (ht : 0 < ρt) (hV : 0 < V) :
    (ρt < ρ → ∀ Vp, (0 < Vp ∧ Vp < V ∧ ρ * g * Vp = ρt * g * V ↔ Vp / V = ρt / ρ)) ∧ (ρ < ρt → ∀ Vp ≤ V, ρ * g * Vp < ρt * g * V) := plavanje hg hρ ht hV

example := (plavanje_telesa (g := 9.81) (ρ := 1000) (ρt := 600) (V := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) 1.2
example := (plavanje_telesa (g := 9.81) (ρ := 1000) (ρt := 7800) (V := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num) 1 (by norm_num)

/-! ## Rešeni primeri 1 in 2 -/

/-- Nadtlak in absolutni tlak na globini h.
trditev: UNI-ULFKKT-KI1/hidrostatika#nadtlak-in-tlak
besedilo: »$p_\mathrm{n} = \rho g h$, $\quad p = p_0 + \rho g h$« -/
theorem nadtlak_in_tlak {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) :
    P q - p₀ = ρ * g * (H - q.2.2) ∧ P q = p₀ + ρ * g * (H - q.2.2) := ⟨by rw [tlak b hq]; ring, tlak b hq⟩

example := nadtlak_in_tlak (zgled 9.81 1000 101325 3) (0, 0, 1) (pod (by norm_num))

/-- Nadtlak v točki na globini 5 m.
trditev: UNI-ULFKKT-KI1/hidrostatika#bazen-nadtlak
besedilo: »Nadtlak: $p_\mathrm{n} = 1000\,\mathrm{kg/m^3} \cdot 9{,}81\,\mathrm{m/s^2} \cdot 5{,}0\,\mathrm{m} = 49\,050\,\mathrm{Pa}$.« -/
theorem bazen_nadtlak {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (h : q.2.2 = H - 5) :
    P q - 101325 = 1000 * 9.81 * 5 ∧ P q - 101325 = 49050 := by rw [tlak b hq, h]; constructor <;> ring_nf

example := bazen_nadtlak (zgled 9.81 1000 101325 6) (0, 0, 1) (pod (by norm_num)) (by norm_num)

/-- Absolutni tlak v točki na globini 5 m.
trditev: UNI-ULFKKT-KI1/hidrostatika#bazen-tlak
besedilo: »Prištejemo zračni tlak, ker na gladino pritiska atmosfera: $101\,325 + 49\,050 = 150\,375$, torej $p = 150\,375\,\mathrm{Pa}$.« -/
theorem bazen_tlak {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (h : q.2.2 = H - 5) :
    P q = 101325 + 49050 ∧ P q = 150375 := by rw [tlak b hq, h]; constructor <;> ring_nf <;> norm_num

example := bazen_tlak (zgled 9.81 1000 101325 6) (0, 0, 1) (pod (by norm_num)) (by norm_num)

/-- Pravokotno okno v navpični steni (globina težišča in ploščina sta izračunani iz množice točk).
trditev: UNI-ULFKKT-KI1/hidrostatika#okno-obrazec
besedilo: »$F = \rho g h_\mathrm{T} A$, $\quad h_\mathrm{T} = h_1 + \dfrac{a}{2}$, $\quad A = a b$« -/
theorem okno_obrazec {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b' : Bazen g ρ p₀ H P Ω) {b a h₁ : ℝ} (hb : 0 < b) (ha : 0 < a)
    (hp : ∀ q ∈ prav b h₁ a, lega H (π / 2) q ∈ closure Ω) :
    sila P p₀ H (π / 2) (prav b h₁ a) = ρ * g * yT (prav b h₁ a) * ploscina (prav b h₁ a) ∧ yT (prav b h₁ a) = h₁ + a / 2 ∧ ploscina (prav b h₁ a) = a * b := by
  have m := prav_mere h₁ hb ha
  refine ⟨?_, m.2.1, m.1⟩
  have := (ploskev b' (prav_k b h₁ a) (by rw [m.1]; positivity) hp).2.1
  rwa [sin_pi_div_two, mul_one] at this

example := okno_obrazec (zgled 9.81 1000 101325 5) (b := 1.2) (a := 0.8) (h₁ := 2) (by norm_num) (by norm_num) (okno_pod (by norm_num))

/-- Ploščina okna.
trditev: UNI-ULFKKT-KI1/hidrostatika#okno-ploscina
besedilo: »Ploščina okna: $A = 0{,}8 \cdot 1{,}2 = 0{,}96$, torej $0{,}96\,\mathrm{m^2}$.« -/
theorem okno_ploscina (h₁ : ℝ) : ploscina (prav 1.2 h₁ 0.8) = 0.8 * 1.2 ∧ ploscina (prav 1.2 h₁ 0.8) = 0.96 := by
  rw [(prav_mere h₁ (by norm_num) (by norm_num)).1]; norm_num

/-- Težišče okna.
trditev: UNI-ULFKKT-KI1/hidrostatika#okno-tezisce
besedilo: »Težišče pravokotnika je na polovici višine: $h_\mathrm{T} = 2{,}0 + 0{,}4 = 2{,}4$, torej $2{,}4\,\mathrm{m}$.« -/
theorem okno_tezisce : (∀ b c a : ℝ, 0 < b → 0 < a → yT (prav b c a) = c + a / 2) ∧ yT (prav 1.2 2 0.8) = 2 + 0.4 ∧ yT (prav 1.2 2 0.8) = 2.4 := by
  refine ⟨fun b c a hb ha => (prav_mere c hb ha).2.1, ?_⟩
  rw [(prav_mere 2 (by norm_num) (by norm_num)).2.1]; norm_num

example := okno_tezisce.1 1.2 2 0.8 (by norm_num) (by norm_num)

/-- Nadtlak v točkah na globini težišča.
trditev: UNI-ULFKKT-KI1/hidrostatika#okno-tlak
besedilo: »Tlak v težišču: $\rho g h_\mathrm{T} = 1000 \cdot 9{,}81 \cdot 2{,}4 = 23\,544$, torej $23\,544\,\mathrm{Pa}$.« -/
theorem okno_tlak {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (t : ℝ × ℝ × ℝ) (ht : t ∈ closure Ω)
    (h : t.2.2 = H - yT (prav 1.2 2 0.8)) : P t - 101325 = 1000 * 9.81 * 2.4 ∧ P t - 101325 = 23544 := by
  rw [tlak b ht, h, okno_tezisce.2.2]; constructor <;> ring_nf

example := okno_tlak (zgled 9.81 1000 101325 5) (0, 0, 2.6) (pod (by norm_num)) (by rw [okno_tezisce.2.2]; norm_num)

/-- Sila na okno; `sila` je integral razlike med tlakom vode in zračnim tlakom na drugi strani. Tlak vode z zračnim tlakom vred minus sila zraka od zunaj da isto.
trditev: UNI-ULFKKT-KI1/hidrostatika#okno-sila
besedilo: »Sila: $F = 23\,544\,\mathrm{Pa} \cdot 0{,}96\,\mathrm{m^2} \approx 22\,602\,\mathrm{N}$. Zračni tlak ne šteje, ker deluje z obeh strani.« -/
theorem okno_sila {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.2 2 0.8, lega H (π / 2) q ∈ closure Ω) :
    sila P 101325 H (π / 2) (prav 1.2 2 0.8) = 23544 * 0.96 ∧ |sila P 101325 H (π / 2) (prav 1.2 2 0.8) - 22602| ≤ 0.5 ∧
      (∫ q in prav 1.2 2 0.8, P (lega H (π / 2) q)) - 101325 * ploscina (prav 1.2 2 0.8) = sila P 101325 H (π / 2) (prav 1.2 2 0.8) := by
  have F := (okno b (b := 1.2) (a := 0.8) (c := 2) (by norm_num) (by norm_num) (by norm_num) hp (by norm_num)).1
  have z := b.zvezna
  refine ⟨by rw [F]; norm_num, by rw [F, abs_le]; constructor <;> norm_num, ?_⟩
  rw [sila, integral_sub (integr (prav_k _ _ _) (by unfold lega; fun_prop)) (integr (prav_k _ _ _) continuous_const), setIntegral_const, smul_eq_mul, ploscina, measureReal_def, mul_comm (101325 : ℝ)]

example := okno_sila (zgled 9.81 1000 101325 5) (okno_pod (by norm_num))

/-! ## Rešeni primer 3: žoga -/

/-- Prostornina krogle s polmerom r. -/
noncomputable def krogla (r : ℝ) : ℝ := (volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r)).toReal
/-- pomozno -/
theorem krogla_v {r : ℝ} (hr : 0 ≤ r) : krogla r = 4 / 3 * π * r ^ 3 := by
  rw [krogla, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]; ring
/-- Prostornina žoge.
pomozno -/
theorem zoga : 0.00557527 < krogla 0.11 ∧ krogla 0.11 < 0.00557529 := by
  rw [krogla_v (by norm_num)]
  have h1 := pi_gt_d6; have h2 := pi_lt_d6
  constructor <;> nlinarith

/-- Prostornina krogle kot mera; sila roke F navzdol iz ravnovesja sil na potopljeno mirujočo žogo.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-obrazci
besedilo: »$V = \dfrac{4}{3}\pi r^3$, $\quad F_\mathrm{vz} = \rho g V$, $\quad F = F_\mathrm{vz} - m g$« -/
theorem zoga_obrazci (r m ρ g F : ℝ) (hr : 0 ≤ r) : krogla r = 4 / 3 * π * r ^ 3 ∧ (ρ * g * krogla r - m * g - F = 0 ↔ F = ρ * g * krogla r - m * g) :=
  ⟨krogla_v hr, by constructor <;> intro h <;> linarith⟩

example := zoga_obrazci 0.11 0.43 1000 9.81 50 (by norm_num)

/-- Plavajoča žoga (vzgon potopljenega dela je enak teži) in žoga z utežjo (skupna teža je enaka vzgonu obeh teles); drugo ravnovesje je razrešeno po masi uteži.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-ravnovesji
besedilo: »$\dfrac{V_\mathrm{pot}}{V} = \dfrac{m}{\rho V}$, $\quad (m + m_\mathrm{Pb})\,g = \rho g \left(V + \dfrac{m_\mathrm{Pb}}{\rho_\mathrm{Pb}}\right)$« -/
theorem zoga_ravnovesji {ρ g V m ρP : ℝ} (hρ : 0 < ρ) (hg : 0 < g) (hV : 0 < V) (hP : ρ < ρP) :
    (∀ Vp, ρ * g * Vp - m * g = 0 ↔ Vp / V = m / (ρ * V)) ∧
      ∀ M, (ρ * g * V + ρ * g * (M / ρP) - m * g - M * g = 0 ↔ (m + M) * g = ρ * g * (V + M / ρP)) ∧
        ((m + M) * g = ρ * g * (V + M / ρP) ↔ M = (ρ * V - m) / (1 - ρ / ρP)) := by
  have hP0 : 0 < ρP := hρ.trans hP
  have k : 0 < 1 - ρ / ρP := by rw [sub_pos, div_lt_one hP0]; exact hP
  refine ⟨fun Vp => ?_, fun M => ⟨by constructor <;> intro h <;> linarith, ?_⟩⟩
  · rw [div_eq_div_iff hV.ne' (by positivity)]
    constructor
    · intro h; have : ρ * Vp = m := mul_right_cancel₀ hg.ne' (by linarith)
      rw [← this]; ring
    · intro h; have : ρ * Vp = m := mul_right_cancel₀ hV.ne' (by linarith)
      rw [← this]; ring
  · rw [eq_div_iff k.ne']
    have e : ρ * (M / ρP) = M * (ρ / ρP) := by ring
    constructor
    · intro h; have : m + M = ρ * (V + M / ρP) := mul_right_cancel₀ hg.ne' (by linarith)
      linarith
    · intro h; have : m + M = ρ * (V + M / ρP) := by linarith
      rw [this]; ring

example := zoga_ravnovesji (ρ := 1000) (g := 9.81) (V := 0.0056) (m := 0.43) (ρP := 11340) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Polovica premera 22 cm v metrih.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-polmer
besedilo: »Polmer v metrih: $r = 0{,}11\,\mathrm{m}$.« -/
theorem zoga_polmer (r : ℝ) (h : 2 * r = 22 * 10⁻¹ ^ 2) : r = 0.11 := by norm_num at h ⊢; linarith
example := zoga_polmer 0.11 (by norm_num)

/-- Prostornina žoge; litrov je okoli 5,6.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-prostornina
besedilo: »Prostornina: $V = \dfrac{4}{3}\pi (0{,}11\,\mathrm{m})^3 \approx 5{,}575 \cdot 10^{-3}\,\mathrm{m^3}$ (okoli $5{,}6$ litra).« -/
theorem zoga_prostornina : krogla 0.11 = 4 / 3 * π * 0.11 ^ 3 ∧ |krogla 0.11 - 5.575 * 10⁻¹ ^ 3| ≤ 0.0005 * 10⁻¹ ^ 3 ∧ |krogla 0.11 * 1000 - 5.6| ≤ 0.05 := by
  have := zoga
  refine ⟨krogla_v (by norm_num), ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith

/-- Vzgon na potopljeno žogo.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-vzgon
besedilo: »Vzgon: $F_\mathrm{vz} = 1000 \cdot 9{,}81 \cdot 5{,}575 \cdot 10^{-3}\,\mathrm{N} \approx 54{,}7\,\mathrm{N}$.« -/
theorem zoga_vzgon : |1000 * 9.81 * krogla 0.11 - 54.7| ≤ 0.05 ∧ |1000 * 9.81 * (5.575 * 10⁻¹ ^ 3) - (54.7 : ℝ)| ≤ 0.05 := by
  have := zoga
  refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith

/-- Teža žoge.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-teza
besedilo: »Teža žoge: $0{,}43 \cdot 9{,}81 = 4{,}2183$, torej $4{,}22\,\mathrm{N}$.« -/
theorem zoga_teza : (0.43 * 9.81 : ℝ) = 4.2183 ∧ |(0.43 * 9.81 : ℝ) - 4.22| ≤ 0.005 := by
  constructor
  · norm_num
  · rw [abs_le]; constructor <;> norm_num

/-- Iz ravnovesja sil na žogo je sila roke navzdol natanko razlika vzgona in teže.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-sila-roke
besedilo: »Žoga miruje, zato je vsota sil nič: roka potiska navzdol s $F = 54{,}7\,\mathrm{N} - 4{,}2\,\mathrm{N} \approx 50{,}5\,\mathrm{N}$.« -/
theorem zoga_sila_roke (F : ℝ) (h : 1000 * 9.81 * krogla 0.11 - 0.43 * 9.81 - F = 0) : F = 1000 * 9.81 * krogla 0.11 - 0.43 * 9.81 ∧ |F - 50.5| ≤ 0.05 ∧ (54.7 - 4.2 : ℝ) = 50.5 := by
  have := zoga
  refine ⟨by linarith, ?_, by norm_num⟩
  rw [abs_le]; constructor <;> norm_num at h ⊢ <;> linarith

example := zoga_sila_roke (1000 * 9.81 * krogla 0.11 - 0.43 * 9.81) (by ring)

/-- Delež potopljene prostornine proste žoge iz ravnovesja.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-delez
besedilo: »Prosto plavajoča žoga: vzgon potopljenega dela je enak teži, $\rho V_\mathrm{pot} = m$, zato $\dfrac{V_\mathrm{pot}}{V} = \dfrac{0{,}43}{1000 \cdot 5{,}575 \cdot 10^{-3}} \approx 0{,}077$.« -/
theorem zoga_delez (Vp : ℝ) (h : 1000 * 9.81 * Vp - 0.43 * 9.81 = 0) : 1000 * Vp = 0.43 ∧ Vp / krogla 0.11 = 0.43 / (1000 * krogla 0.11) ∧ |Vp / krogla 0.11 - 0.077| ≤ 0.0005 := by
  have z := zoga
  have z0 : 0 < krogla 0.11 := by linarith
  have e : Vp = 0.00043 := by norm_num at h ⊢; linarith
  refine ⟨by rw [e]; norm_num, by rw [e]; field_simp; norm_num, ?_⟩
  rw [e, abs_le, neg_le_sub_iff_le_add, sub_le_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ z0, div_le_iff₀ z0]
  constructor <;> norm_num <;> linarith

example := zoga_delez 0.00043 (by norm_num)

/-- Žoga z utežjo M: ravnovesje teže in vzgona obeh teles; masa izpodrinjene vode in njena razlika z maso žoge na tri decimalke.
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-utez
besedilo: »Utež: na sistem žoga + utež deluje vzgon obeh teles, utež pa izpodrine $m_\mathrm{Pb}/\rho_\mathrm{Pb}$. Iz ravnovesja $m_\mathrm{Pb}\left(1 - \dfrac{\rho}{\rho_\mathrm{Pb}}\right) = \rho V - m = 5{,}575 - 0{,}43 = 5{,}145\,\mathrm{kg}$ (masa izpodrinjene vode je $\rho V = 5{,}575\,\mathrm{kg}$).« -/
theorem zoga_utez (M : ℝ) (h : 1000 * 9.81 * krogla 0.11 + 1000 * 9.81 * (M / 11340) - 0.43 * 9.81 - M * 9.81 = 0) :
    M * (1 - 1000 / 11340) = 1000 * krogla 0.11 - 0.43 ∧ |1000 * krogla 0.11 - 5.575| ≤ 0.0005 ∧ |(1000 * krogla 0.11 - 0.43) - 5.145| ≤ 0.0005 ∧ (5.575 - 0.43 : ℝ) = 5.145 := by
  have := zoga
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · norm_num at h ⊢; linarith
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> norm_num <;> linarith

example := zoga_utez ((1000 * krogla 0.11 - 0.43) / (1 - 1000 / 11340)) (by field_simp; norm_num; ring)

/-- Najmanjša masa uteži, pri kateri teža sistema ni manjša od vzgona (pri manjši masi je vzgon povsem potopljenega sistema večji od teže).
trditev: UNI-ULFKKT-KI1/hidrostatika#zoga-najmanjsa-utez
besedilo: »$1 - \dfrac{1000}{11\,340} \approx 0{,}9118$, zato $m_\mathrm{Pb} = \dfrac{5{,}145\,\mathrm{kg}}{0{,}9118} \approx 5{,}64\,\mathrm{kg}$; pri manjši masi sistem splava.« -/
theorem zoga_najmanjsa_utez : |(1 - 1000 / 11340 : ℝ) - 0.9118| ≤ 0.00005 ∧
    IsLeast {M : ℝ | 0 ≤ M ∧ 1000 * 9.81 * krogla 0.11 + 1000 * 9.81 * (M / 11340) ≤ 0.43 * 9.81 + M * 9.81} ((1000 * krogla 0.11 - 0.43) / (1 - 1000 / 11340)) ∧
    |(1000 * krogla 0.11 - 0.43) / (1 - 1000 / 11340) - 5.64| ≤ 0.005 ∧
    ∀ M ≥ 0, M < (1000 * krogla 0.11 - 0.43) / (1 - 1000 / 11340) → 0.43 * 9.81 + M * 9.81 < 1000 * 9.81 * krogla 0.11 + 1000 * 9.81 * (M / 11340) := by
  have z := zoga
  have e : (1000 * krogla 0.11 - 0.43) / (1 - 1000 / 11340) = (1000 * krogla 0.11 - 0.43) * (567 / 517) := by
    rw [show (1 - 1000 / 11340 : ℝ) = (567 / 517)⁻¹ by norm_num, div_inv_eq_mul]
  rw [e]
  refine ⟨by rw [abs_le]; constructor <;> norm_num, ⟨⟨by norm_num; linarith, by norm_num; linarith⟩, fun M hM => ?_⟩, by rw [abs_le]; constructor <;> norm_num <;> linarith, fun M _ hM => ?_⟩
  · have := hM.2; norm_num at this ⊢; linarith
  · norm_num at hM ⊢; linarith

example := zoga_najmanjsa_utez.2.2.2 1 (by norm_num) (by have := zoga; rw [lt_div_iff₀ (by norm_num)]; norm_num; linarith)

/-! ## Rešeni primer 4: potapljač -/

/-- Globina iz absolutnega tlaka (ρ g ≠ 0).
trditev: UNI-ULFKKT-KI1/hidrostatika#globina-iz-tlaka
besedilo: »$h = \dfrac{p - p_0}{\rho g}$« -/
theorem globina_iz_tlaka {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (hk : ρ * g ≠ 0) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) :
    H - q.2.2 = (P q - p₀) / (ρ * g) := by rw [tlak b hq, eq_div_iff hk]; ring

example := globina_iz_tlaka (zgled 9.81 1000 101325 3) (by norm_num) (0, 0, 1) (pod (by norm_num))

/-- Nadtlak iz odčitka 2,50 bar.
trditev: UNI-ULFKKT-KI1/hidrostatika#potapljac-nadtlak
besedilo: »najprej odštejemo zračnega: $p - p_0 = 2{,}50 - 1{,}013 = 1{,}487$, torej $1{,}487\,\mathrm{bar} = 148\,700\,\mathrm{Pa}$.« -/
theorem potapljac_nadtlak : (2.50 - 1.013 : ℝ) = 1.487 ∧ 2.50 * bar - 1.013 * bar = 1.487 * bar ∧ 1.487 * bar = 148700 := by norm_num [bar]

/-- Naraščanje tlaka na meter globine v morski vodi.
trditev: UNI-ULFKKT-KI1/hidrostatika#potapljac-imenovalec
besedilo: »Imenovalec: $\rho g = 1025 \cdot 9{,}81 = 10\,055{,}25$, torej $10\,055{,}25\,\mathrm{Pa/m}$.« -/
theorem potapljac_imenovalec {p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1025 p₀ H P Ω) (q r : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (hr : r ∈ closure Ω)
    (h : r.2.2 = q.2.2 - 1) : (1025 * 9.81 : ℝ) = 10055.25 ∧ P r - P q = 10055.25 := by
  rw [tlak b hq, tlak b hr, h]; constructor <;> ring_nf <;> norm_num

example := potapljac_imenovalec (zgled 9.81 1025 101300 30) (0, 0, 15) (0, 0, 14) (pod (by norm_num)) (pod (by norm_num)) (by norm_num)

/-- Globina točke z absolutnim tlakom 2,50 bar; brez odštevanja zračnega tlaka je izid približno 10 m večji, torej napačen.
trditev: UNI-ULFKKT-KI1/hidrostatika#potapljac-globina
besedilo: »$h = \dfrac{148\,700\,\mathrm{Pa}}{10\,055{,}25\,\mathrm{Pa/m}} \approx 14{,}8\,\mathrm{m}$. Brez odštevanja $p_0$ bi dobil okoli $24{,}9\,\mathrm{m}$, kar je okoli $10\,\mathrm{m}$ preveč.« -/
theorem potapljac_globina {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1025 (1.013 * bar) H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (h : P q = 2.50 * bar) :
    H - q.2.2 = 148700 / 10055.25 ∧ |(H - q.2.2) - 14.8| ≤ 0.05 ∧ |2.50 * bar / (1025 * 9.81) - 24.9| ≤ 0.05 ∧ |2.50 * bar / (1025 * 9.81) - (H - q.2.2) - 10| ≤ 0.5 := by
  have e : H - q.2.2 = 148700 / 10055.25 := by rw [globina_iz_tlaka b (by norm_num) q hq, h, bar]; norm_num
  rw [e, bar]
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := potapljac_globina (zgled 9.81 1025 (1.013 * bar) 100) (0, 0, 100 - 148700 / 10055.25) (pod (by norm_num)) (by norm_num [bar])

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Ploščina se pokrajša: povprečni tlak na dnu poljubne ploščine je p₀ + ρgh; zato je v posodah z isto tekočino in globino enak, ne glede na velikost dna.
trditev: UNI-ULFKKT-KI1/hidrostatika#vecja-posoda
besedilo: »Tlak je sila na enoto ploskve, zato se ploščina pokrajša: $p = p_0 + \rho g h$. Šteje le globina.« -/
theorem vecja_posoda {g ρ p₀ H H' : ℝ} {P P' : ℝ × ℝ × ℝ → ℝ} {Ω Ω' : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (b' : Bazen g ρ p₀ H' P' Ω') {A A' : Set (ℝ × ℝ)} (hA : IsCompact A)
    (hA' : IsCompact A') (h0 : 0 < ploscina A) (h0' : 0 < ploscina A') (h : ℝ) (k : ∀ q ∈ A, (q.1, q.2, H - h) ∈ closure Ω) (k' : ∀ q ∈ A', (q.1, q.2, H' - h) ∈ closure Ω') :
    (∫ q in A, P (q.1, q.2, H - h)) / ploscina A = p₀ + ρ * g * h ∧
      (∫ q in A', P' (q.1, q.2, H' - h)) / ploscina A' = (∫ q in A, P (q.1, q.2, H - h)) / ploscina A := by
  have a := dno b hA (H - h) 0 k
  have a' := dno b' hA' (H' - h) 0 k'
  simp only [sub_zero, sub_sub_cancel] at a a'
  rw [a, a', mul_div_cancel_right₀ _ h0.ne', mul_div_cancel_right₀ _ h0'.ne']; exact ⟨rfl, rfl⟩

example := vecja_posoda (zgled 9.81 1000 101325 5) (zgled 9.81 1000 101325 8) (prav_k 1 1 2) (prav_k 3 1 4) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num)
  (by rw [(prav_mere 1 (by norm_num) (by norm_num)).1]; norm_num) 2 (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num))

/-- Posodi poljubnih oblik Ω in Ω' z isto tekočino in istim zračnim tlakom imata na isti globini isti tlak.
trditev: UNI-ULFKKT-KI1/hidrostatika#tlak-povzetek
besedilo: »Tlak v mirujoči tekočini: $p = p_0 + \rho g h$; odvisen je le od globine in gostote, ne od oblike posode.« -/
theorem tlak_povzetek {g ρ p₀ H H' : ℝ} {P P' : ℝ × ℝ × ℝ → ℝ} {Ω Ω' : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (b' : Bazen g ρ p₀ H' P' Ω') (q r : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω)
    (hr : r ∈ closure Ω') : P q = p₀ + ρ * g * (H - q.2.2) ∧ (H - q.2.2 = H' - r.2.2 → P q = P' r) :=
  ⟨tlak b hq, fun h => by rw [tlak b hq, tlak b' hr, h]⟩

example := (tlak_povzetek (zgled 9.81 1000 101325 5) (zgled 9.81 1000 101325 8) (0, 0, 1) (2, 0, 4) (pod (by norm_num)) (pod (by norm_num))).2 (by norm_num)

/-- Nadtlak P − p₀ v vodi: vsakih 10 m globine doda med 0,95 in 1,05 bar.
trditev: UNI-ULFKKT-KI1/hidrostatika#nadtlak-povzetek
besedilo: »Nadtlak $p_\mathrm{n} = p - p_0$ kažejo merilniki; v vodi približno $1\,\mathrm{bar}$ na $10\,\mathrm{m}$.« -/
theorem nadtlak_povzetek {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (q r : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (hr : r ∈ closure Ω)
    (h : r.2.2 = q.2.2 - 10) : P q - 101325 = 9810 * (H - q.2.2) ∧ |((P r - 101325) - (P q - 101325)) / bar - 1| ≤ 0.05 := by
  rw [tlak b hq, tlak b hr, h, bar]
  exact ⟨by ring_nf, by rw [abs_le]; constructor <;> ring_nf <;> norm_num⟩

example := nadtlak_povzetek (zgled 9.81 1000 101325 20) (0, 0, 15) (0, 0, 5) (pod (by norm_num)) (pod (by norm_num)) (by norm_num)

/-- Sila in lega prijemališča za ploskev, ki ni vodoravna (ρ g sin θ ≠ 0) in ima težišče pod gladino: prijemališče je strogo globlje od težišča.
trditev: UNI-ULFKKT-KI1/hidrostatika#sila-povzetek
besedilo: »Sila na ravno ploskev: $F = \rho g h_\mathrm{T} A$ z globino težišča $h_\mathrm{T}$; prijemališče je globlje od težišča.« -/
theorem sila_povzetek {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hk : ρ * g ≠ 0) (hs : 0 < sin θ) (hy : 0 < yT A) :
    sila P p₀ H θ A = ρ * g * (yT A * sin θ) * ploscina A ∧ yT A * sin θ < yP P p₀ H θ A * sin θ := by
  refine ⟨(ploskev b hA h0 hp).2.1, ?_⟩
  rw [prijemalisce b hA h0 hp (mul_ne_zero hk hs.ne') hy.ne']
  have := div_pos (IT_poz hA h0) (mul_pos hy h0)
  nlinarith

example := sila_povzetek (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num) (okno_pod (by norm_num))
  (by norm_num) (by rw [sin_pi_div_two]; norm_num) (by rw [(prav_mere 1 one_pos two_pos).2.1]; norm_num)

/-- Vzgon je teža ρVg izpodrinjene tekočine (telo med ploskvama u ≤ w); telo z manjšo gostoto plava v ravnovesju z deloma potopljeno prostornino, gostejše ne more.
trditev: UNI-ULFKKT-KI1/hidrostatika#vzgon-povzetek
besedilo: »Vzgon: $F_\mathrm{vz} = \rho g V$, teža izpodrinjene tekočine; telo plava, če je njegova povprečna gostota manjša od gostote tekočine.« -/
theorem vzgon_povzetek {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u)
    (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) (h1 : ∀ q ∈ A, (q.1, q.2, u q) ∈ closure Ω) (h2 : ∀ q ∈ A, (q.1, q.2, w q) ∈ closure Ω) (hg : 0 < g) (hρ : 0 < ρ)
    (hV : 0 < prostornina u w A) : ∫ q in A, (P (q.1, q.2, u q) - P (q.1, q.2, w q)) = ρ * prostornina u w A * g ∧
      ∀ ρt, 0 < ρt → (ρt < ρ → ∃ Vp, 0 < Vp ∧ Vp < prostornina u w A ∧ ρ * g * Vp = ρt * g * prostornina u w A) ∧
        (ρ < ρt → ∀ Vp ≤ prostornina u w A, ρ * g * Vp ≠ ρt * g * prostornina u w A) := by
  refine ⟨by rw [(arhimed b hA hu hw h h1 h2).1]; ring, fun ρt ht => ⟨fun k => ⟨ρt / ρ * prostornina u w A, ?_⟩, fun k Vp hVp => ((plavanje hg hρ ht hV).2 k Vp hVp).ne⟩⟩
  exact ((plavanje hg hρ ht hV).1 k _).2 (by field_simp)

example := (vzgon_povzetek (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by norm_num) (by norm_num) (by rw [kv_prost]; norm_num)).2 600 (by norm_num)
example := ((vzgon_povzetek (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by norm_num) (by norm_num) (by rw [kv_prost]; norm_num)).2 600 (by norm_num)).1 (by norm_num)
example := ((vzgon_povzetek (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by norm_num) (by norm_num) (by rw [kv_prost]; norm_num)).2 7800 (by norm_num)).2 (by norm_num) 1
  (by rw [kv_prost]; norm_num)

/-- Osnovna enačba v notranjosti tekočine s stalno gostoto in njena integracija do gladine.
trditev: UNI-ULFKKT-KI1/hidrostatika#enacba-in-integracija
besedilo: »osnovno enačbo hidrostatike $\mathrm{d}p/\mathrm{d}z = -\rho g$ s pogoji, njeno izpeljavo in integracijo v $p = p_0 + \rho g h$« -/
theorem enacba_in_integracija {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) :
    (∀ x y z, (x, y, z) ∈ Ω → HasDerivAt (fun s => P (x, y, s)) (-ρ * g) z) ∧ ∀ q ∈ closure Ω, ∀ h, q.2.2 = H - h → P q = p₀ + ρ * g * h :=
  ⟨fun x y z h => (osnovna_enacba b.odprta continuous_const b.zvezna b.mirno x y z h).1, fun q hq h hh => tlak_v_globini b q hq h hh⟩

example := (enacba_in_integracija (zgled 9.81 1000 101325 3)).1 0 0 1 (by simp)
example := (enacba_in_integracija (zgled 9.81 1000 101325 3)).2 (0, 0, 1) (pod (by norm_num)) 2 (by norm_num)

/-- Sila in lega središča tlaka z integraloma, iz katerih sta izpeljani (ρ g sin θ ≠ 0, težišče ni na gladini).
trditev: UNI-ULFKKT-KI1/hidrostatika#izpeljava-povzetek
besedilo: »izpeljavo sile na ravno ploskev $F = \rho g h_\mathrm{T} A$ in lege središča tlaka $y_\mathrm{P} = y_\mathrm{T} + I_\mathrm{T}/(y_\mathrm{T} A)$;« -/
theorem izpeljava_povzetek {g ρ p₀ H θ : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) (h0 : 0 < ploscina A)
    (hp : ∀ q ∈ A, lega H θ q ∈ closure Ω) (hk : ρ * g * sin θ ≠ 0) (hy : yT A ≠ 0) :
    sila P p₀ H θ A = ρ * g * sin θ * (∫ q in A, q.2) ∧ sila P p₀ H θ A = ρ * g * (yT A * sin θ) * ploscina A ∧
      yP P p₀ H θ A = (∫ q in A, q.2 ^ 2) / (∫ q in A, q.2) ∧ yP P p₀ H θ A = yT A + IT A / (yT A * ploscina A) := by
  obtain ⟨a, a', c, -⟩ := ploskev b hA h0 hp
  exact ⟨a, a', by rw [yP, a, c, mul_div_mul_left _ _ hk], prijemalisce b hA h0 hp hk hy⟩

example := izpeljava_povzetek (θ := π / 2) (zgled 9.81 1000 101325 5) (prav_k 1 1 2) (by rw [(prav_mere 1 one_pos two_pos).1]; norm_num) (okno_pod (by norm_num))
  (by rw [sin_pi_div_two]; norm_num) (by rw [(prav_mere 1 one_pos two_pos).2.1]; norm_num)

/-! ## Naloga 1: loputa širine 1,5 in višine 2, zgornji rob na globini 1 -/

/-- Sila, središče tlaka in moment okoli tečaja za loputo.
pomozno -/
theorem loputa {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) :
    sila P 101325 H (π / 2) (prav 1.5 1 2) = 58860 ∧ yP P 101325 H (π / 2) (prav 1.5 1 2) = 13 / 6 ∧ moment P 101325 H (π / 2) 1 (prav 1.5 1 2) = 68670 := by
  obtain ⟨a, c, d⟩ := okno b (b := 1.5) (a := 2) (c := 1) (by norm_num) (by norm_num) (by norm_num) hp (by norm_num)
  have c' : yP P 101325 H (π / 2) (prav 1.5 1 2) = 13 / 6 := by rw [c]; norm_num
  rw [c'] at d
  exact ⟨by rw [a]; norm_num, c', by rw [d]; norm_num⟩

/-- Ploščina in globina težišča lopute.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-ploscina
besedilo: »$A = 1{,}5 \cdot 2{,}0 = 3{,}0\,\mathrm{m^2}$; težišče je na polovici višine, $h_\mathrm{T} = 1{,}0 + 1{,}0 = 2{,}0\,\mathrm{m}$.« -/
theorem loputa_ploscina : ploscina (prav 1.5 1 2) = 1.5 * 2 ∧ ploscina (prav 1.5 1 2) = 3 ∧ yT (prav 1.5 1 2) = 1 + 1 ∧ yT (prav 1.5 1 2) = 2 := by
  obtain ⟨a, c, -⟩ := prav_mere (b := 1.5) (a := 2) 1 (by norm_num) (by norm_num)
  rw [a, c]; norm_num

/-- Sila vode na loputo; tlak vode z zračnim vred minus zračni tlak z druge strani da isto.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-sila
besedilo: »$F = \rho g h_\mathrm{T} A = 1000 \cdot 9{,}81 \cdot 2{,}0 \cdot 3{,}0\,\mathrm{N} = 58\,860\,\mathrm{N}$; zračni tlak deluje z obeh strani in ne šteje.« -/
theorem loputa_sila {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) :
    sila P 101325 H (π / 2) (prav 1.5 1 2) = 1000 * 9.81 * 2 * 3 ∧ sila P 101325 H (π / 2) (prav 1.5 1 2) = 58860 ∧
      (∫ q in prav 1.5 1 2, P (lega H (π / 2) q)) - 101325 * ploscina (prav 1.5 1 2) = 58860 := by
  have F := (loputa b hp).1
  have z := b.zvezna
  refine ⟨by rw [F]; norm_num, F, ?_⟩
  rw [← F, sila, integral_sub (integr (prav_k _ _ _) (by unfold lega; fun_prop)) (integr (prav_k _ _ _) continuous_const), setIntegral_const, smul_eq_mul, ploscina, measureReal_def, mul_comm (101325 : ℝ)]

example := loputa_sila (zgled 9.81 1000 101325 5) (okno_pod (by norm_num))

/-- Vztrajnostni moment pravokotnika (kot integral) in lopute.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-vztrajnostni
besedilo: »$I_\mathrm{T} = \dfrac{b a^3}{12} = \dfrac{1{,}5 \cdot 2{,}0^3}{12} = 1{,}0\,\mathrm{m^4}$.« -/
theorem loputa_vztrajnostni : (∀ b c a : ℝ, 0 < b → 0 < a → IT (prav b c a) = b * a ^ 3 / 12) ∧ IT (prav 1.5 1 2) = 1.5 * 2 ^ 3 / 12 ∧ IT (prav 1.5 1 2) = 1 := by
  refine ⟨fun b c a hb ha => (prav_mere c hb ha).2.2, ?_⟩
  rw [(prav_mere (b := 1.5) (a := 2) 1 (by norm_num) (by norm_num)).2.2]; norm_num

example := loputa_vztrajnostni.1 1.2 2 0.8 (by norm_num) (by norm_num)

/-- Globina središča tlaka.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-sredisce
besedilo: »$h_\mathrm{P} = 2{,}0 + \dfrac{1{,}0}{2{,}0 \cdot 3{,}0}\,\mathrm{m} \approx 2{,}1667\,\mathrm{m}$, torej $16{,}7\,\mathrm{cm}$ pod težiščem.« -/
theorem loputa_sredisce {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) :
    yP P 101325 H (π / 2) (prav 1.5 1 2) = 2 + 1 / (2 * 3) ∧ |yP P 101325 H (π / 2) (prav 1.5 1 2) - 2.1667| ≤ 0.00005 ∧
      |(yP P 101325 H (π / 2) (prav 1.5 1 2) - 2) * 100 - 16.7| ≤ 0.05 := by
  rw [(loputa b hp).2.1]
  refine ⟨by norm_num, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := loputa_sredisce (zgled 9.81 1000 101325 5) (okno_pod (by norm_num))

/-- Moment tlačnih sil okoli tečaja (integral ročice krat nadtlak) je sila krat ročica središča tlaka.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-moment
besedilo: »Ročica sile glede na tečaj: $2{,}1667 - 1{,}0 = 1{,}1667\,\mathrm{m}$; moment $M = 58\,860 \cdot 1{,}1667\,\mathrm{N\,m} \approx 68\,670\,\mathrm{N\,m}$.« -/
theorem loputa_moment {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) :
    (2.1667 - 1 : ℝ) = 1.1667 ∧ |yP P 101325 H (π / 2) (prav 1.5 1 2) - 1 - 1.1667| ≤ 0.00005 ∧
      moment P 101325 H (π / 2) 1 (prav 1.5 1 2) = sila P 101325 H (π / 2) (prav 1.5 1 2) * (yP P 101325 H (π / 2) (prav 1.5 1 2) - 1) ∧
      moment P 101325 H (π / 2) 1 (prav 1.5 1 2) = 68670 ∧ |(58860 * 1.1667 : ℝ) - 68670| ≤ 5 := by
  obtain ⟨a, c, d⟩ := loputa b hp
  rw [a, c, d]
  refine ⟨by norm_num, ?_, by norm_num, rfl, ?_⟩
  all_goals rw [abs_le]; constructor <;> norm_num

example := loputa_moment (zgled 9.81 1000 101325 5) (okno_pod (by norm_num))

/-- Zapah na spodnjem robu, 2 m od tečaja: ravnovesje momentov okoli tečaja določa silo.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-zapah
besedilo: »Zapah je $2{,}0\,\mathrm{m}$ od tečaja; ravnovesje momentov: $F_\mathrm{z} = \dfrac{68\,670}{2{,}0}\,\mathrm{N} \approx 34\,335\,\mathrm{N}$.« -/
theorem loputa_zapah {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) (Fz : ℝ) :
    (moment P 101325 H (π / 2) 1 (prav 1.5 1 2) - Fz * 2 = 0 ↔ Fz = 68670 / 2) ∧ (68670 / 2 : ℝ) = 34335 := by
  rw [(loputa b hp).2.2]; exact ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

example := loputa_zapah (zgled 9.81 1000 101325 5) (okno_pod (by norm_num)) 34335

/-- Iz ravnovesja momentov in sil sta sili v zapahu in tečaju enolični.
trditev: UNI-ULFKKT-KI1/hidrostatika#loputa-tecaj
besedilo: »Ravnovesje sil: $F_\mathrm{t} = 58\,860 - 34\,335 = 24\,525\,\mathrm{N}$.« -/
theorem loputa_tecaj {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.5 1 2, lega H (π / 2) q ∈ closure Ω) (Fz Ft : ℝ) :
    (moment P 101325 H (π / 2) 1 (prav 1.5 1 2) - Fz * 2 = 0 ∧ sila P 101325 H (π / 2) (prav 1.5 1 2) - Fz - Ft = 0 ↔ Fz = 34335 ∧ Ft = 58860 - 34335) ∧ (58860 - 34335 : ℝ) = 24525 := by
  rw [(loputa b hp).2.2, (loputa b hp).1]
  exact ⟨⟨fun h => ⟨by linarith [h.1], by linarith [h.1, h.2]⟩, fun h => ⟨by linarith [h.1], by linarith [h.1, h.2]⟩⟩, by norm_num⟩

example := loputa_tecaj (zgled 9.81 1000 101325 5) (okno_pod (by norm_num)) 34335 24525

/-! ## Naloga 2 in druge razlage -/

/-- Arhimedov zakon za telo med ploskvama u ≤ w, ki je v celoti v tekočini: rezultanta navzgor je teža izpodrinjene tekočine, navor navpičnih tlačnih sil okoli vodoravnih osi pa enak, kot če
rezultanta prijemlje v točki s koordinatama težišča prostornine. Vodoravne tlačne sile in njihov navor se izničijo (izrek `arhimedov_zakon`).
trditev: UNI-ULFKKT-KI1/hidrostatika#arhimed-trditev
besedilo: »telo s prostornino $V$, ki ga z vseh strani obdaja mirujoča tekočina s stalno gostoto $\rho$, čuti rezultanto tlačnih sil $F_\mathrm{vz} = \rho g V$ navpično navzgor, s prijemališčem v težišču izpodrinjene tekočine.« -/
theorem arhimed_trditev {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u)
    (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) (h1 : ∀ q ∈ A, (q.1, q.2, u q) ∈ closure Ω) (h2 : ∀ q ∈ A, (q.1, q.2, w q) ∈ closure Ω) (hg : 0 < ρ * g) (hV : 0 < prostornina u w A)
    (F xB yB : ℝ) (hF : F = ∫ q in A, (P (q.1, q.2, u q) - P (q.1, q.2, w q))) :
    F = ρ * g * prostornina u w A ∧ 0 < F ∧
      (xB * F = ∫ q in A, q.1 * (P (q.1, q.2, u q) - P (q.1, q.2, w q)) ↔ xB = (∫ r in regionBetween u w A, r.1.1) / prostornina u w A) ∧
      (yB * F = ∫ q in A, q.2 * (P (q.1, q.2, u q) - P (q.1, q.2, w q)) ↔ yB = (∫ r in regionBetween u w A, r.1.2) / prostornina u w A) := by
  obtain ⟨a, c, d⟩ := arhimed b hA hu hw h h1 h2
  rw [hF, a, c, d]
  refine ⟨rfl, mul_pos hg hV, ?_, ?_⟩ <;> rw [eq_div_iff hV.ne'] <;> constructor <;> intro k
  · exact mul_left_cancel₀ hg.ne' (by linarith)
  · rw [← k]; ring
  · exact mul_left_cancel₀ hg.ne' (by linarith)
  · rw [← k]; ring

example := arhimed_trditev (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num)
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num)) (by norm_num) (by rw [kv_prost]; norm_num) _ (1 / 2) (1 / 2) rfl

/-- Dve stanji z istima gladino in tekočino, okoli telesa (Ω) in brez njega (Ω'): na skupni površini je tlak isti, zato je na vsak del površine z lego f isti tudi integral tlaka.
trditev: UNI-ULFKKT-KI1/hidrostatika#tlak-na-povrsini
besedilo: »Tlak na površini je odvisen le od globine, $p = p_0 + \rho g h$, ne od snovi znotraj, zato na telo deluje enaka rezultanta.« -/
theorem tlak_na_povrsini {g ρ p₀ H : ℝ} {P P' : ℝ × ℝ × ℝ → ℝ} {Ω Ω' : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (b' : Bazen g ρ p₀ H P' Ω') :
    (∀ q ∈ closure Ω ∩ closure Ω', P q = p₀ + ρ * g * (H - q.2.2) ∧ P q = P' q) ∧
      ∀ (A : Set (ℝ × ℝ)) (f : ℝ × ℝ → ℝ × ℝ × ℝ), MeasurableSet A → (∀ q ∈ A, f q ∈ closure Ω ∩ closure Ω') → ∫ q in A, P (f q) = ∫ q in A, P' (f q) := by
  have k : ∀ q ∈ closure Ω ∩ closure Ω', P q = p₀ + ρ * g * (H - q.2.2) ∧ P q = P' q := fun q hq => ⟨tlak b hq.1, by rw [tlak b hq.1, tlak b' hq.2]⟩
  exact ⟨k, fun A f hA hf => setIntegral_congr_fun hA fun q hq => (k _ (hf q hq)).2⟩

example := (tlak_na_povrsini (zgled 9.81 1000 101325 5) (zgled 9.81 1000 101325 5)).2 (Icc 0 1 ×ˢ Icc 0 1) (fun q => (q.1, q.2, 1)) (measurableSet_Icc.prod measurableSet_Icc)
  (fun _ _ => ⟨pod (by norm_num), pod (by norm_num)⟩)

/-- Kvader z osnovo [0, a] × [0, c] in zgornjo ploskvijo na višini z₁ tesno nalega na dno na višini z₀, zato pod njim ni vode: na zgornjo ploskev deluje tlak p₀ + ρgh_zg,
sili na nasprotni stranski ploskvi se v obeh smereh izničita.
trditev: UNI-ULFKKT-KI1/hidrostatika#kvader-na-dnu
besedilo: »Na spodnjo ploskev ne deluje tlak vode, na zgornjo pa $p_0 + \rho g h_\mathrm{zg}$, stranske sile se izničijo.« -/
theorem kvader_na_dnu {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (a c z₀ z₁ hz : ℝ) (hh : hz = H - z₁)
    (h1 : ∀ q ∈ Icc 0 a ×ˢ Icc 0 c, (q.1, q.2, z₁) ∈ closure Ω) (hx : ∀ q ∈ Icc 0 c ×ˢ Icc z₀ z₁, (0, q.1, q.2) ∈ closure Ω ∧ (a, q.1, q.2) ∈ closure Ω)
    (hy : ∀ q ∈ Icc 0 a ×ˢ Icc z₀ z₁, (q.1, 0, q.2) ∈ closure Ω ∧ (q.1, c, q.2) ∈ closure Ω) :
    (∀ q ∈ Icc 0 a ×ˢ Icc 0 c, P (q.1, q.2, z₁) = p₀ + ρ * g * hz) ∧ ∫ q in Icc 0 c ×ˢ Icc z₀ z₁, (P (0, q.1, q.2) - P (a, q.1, q.2)) = 0 ∧
      ∫ q in Icc 0 a ×ˢ Icc z₀ z₁, (P (q.1, 0, q.2) - P (q.1, c, q.2)) = 0 := by
  refine ⟨fun q hq => by rw [tlak b (h1 q hq), hh], ?_, ?_⟩
  · rw [setIntegral_congr_fun (measurableSet_Icc.prod measurableSet_Icc) (g := fun _ => 0) fun q hq => by simp only [tlak b (hx q hq).1, tlak b (hx q hq).2, sub_self]]; simp
  · rw [setIntegral_congr_fun (measurableSet_Icc.prod measurableSet_Icc) (g := fun _ => 0) fun q hq => by simp only [tlak b (hy q hq).1, tlak b (hy q hq).2, sub_self]]; simp

example := kvader_na_dnu (zgled 9.81 1000 101325 5) 1 2 0 1 4 (by norm_num) (fun _ _ => pod (by norm_num)) (fun q hq => ⟨pod (hq.2.2.trans (by norm_num)), pod (hq.2.2.trans (by norm_num))⟩)
  (fun q hq => ⟨pod (hq.2.2.trans (by norm_num)), pod (hq.2.2.trans (by norm_num))⟩)

/-- Navpična sila vode F (navzgor pozitivna) na kvader na dnu, na katerega deluje le tlak na zgornjo ploskev: kaže navzdol, velika je (p₀ + ρgh_zg)A, zato ni enaka ρgV.
trditev: UNI-ULFKKT-KI1/hidrostatika#kvader-na-dnu-sila
besedilo: »za kvader, ki tesno nalega na dno, zakon ne velja: tekočina ga s silo $(p_0 + \rho g h_\mathrm{zg})A$ tišči navzdol« -/
theorem kvader_na_dnu_sila {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (a c z₀ z₁ hz F : ℝ) (ha : 0 < a) (hc : 0 < c) (hv : z₀ < z₁)
    (hh : hz = H - z₁) (h0 : 0 ≤ hz) (hp : 0 < p₀) (hg : 0 < ρ * g) (h1 : ∀ q ∈ Icc 0 a ×ˢ Icc 0 c, (q.1, q.2, z₁) ∈ closure Ω)
    (hF : F = -∫ q in Icc 0 a ×ˢ Icc 0 c, P (q.1, q.2, z₁)) :
    F = -((p₀ + ρ * g * hz) * ploscina (Icc 0 a ×ˢ Icc 0 c)) ∧ ploscina (Icc 0 a ×ˢ Icc 0 c) = a * c ∧ F < 0 ∧ F ≠ ρ * g * (a * c * (z₁ - z₀)) := by
  have A : ploscina (Icc 0 a ×ˢ Icc 0 c) = a * c := by
    rw [ploscina, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, sub_zero, sub_zero, ENNReal.toReal_mul, ENNReal.toReal_ofReal ha.le, ENNReal.toReal_ofReal hc.le]
  have e := dno b (isCompact_Icc.prod isCompact_Icc) z₁ 0 h1
  simp only [sub_zero] at e
  rw [← hh] at e
  have n : F < 0 := by
    rw [hF, e, A]; have := mul_nonneg hg.le h0
    exact neg_neg_of_pos (mul_pos (by linarith) (mul_pos ha hc))
  have v : 0 < ρ * g * (a * c * (z₁ - z₀)) := mul_pos hg (mul_pos (mul_pos ha hc) (sub_pos.2 hv))
  exact ⟨by rw [hF, e], A, n, (n.trans v).ne⟩

example := kvader_na_dnu_sila (zgled 9.81 1000 101325 5) 1 2 0 1 4 _ one_pos two_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num) (fun _ _ => pod (by norm_num)) rfl

/-- Nivo iz tlačne razlike; če je resnična gostota ρ', krmilnik pa računa z ρ, je odčitek pri nepraznem rezervoarju pravi natanko tedaj, ko je ρ' = ρ.
trditev: UNI-ULFKKT-KI1/hidrostatika#merjenje-nivoja
besedilo: »Diferenčni tlačni pretvornik na dnu rezervoarja meri $\Delta p = \rho g h$, krmilnik izračuna $h = \Delta p/(\rho g)$. Če se gostota spremeni (temperatura, sestava), je odčitek napačen« -/
theorem merjenje_nivoja {g ρ ρ' h : ℝ} (hg : 0 < g) (hρ : 0 < ρ) (hh : 0 < h) : (∀ dp, dp = ρ * g * h ↔ h = dp / (ρ * g)) ∧ (ρ' * g * h / (ρ * g) = h ↔ ρ' = ρ) := by
  refine ⟨fun dp => ?_, ?_⟩
  · rw [eq_div_iff (by positivity)]; constructor <;> intro e <;> linarith
  · rw [div_eq_iff (by positivity)]
    constructor
    · intro e; exact mul_right_cancel₀ (mul_pos hg hh).ne' (by linarith)
    · rintro rfl; ring

example := merjenje_nivoja (g := 9.81) (ρ := 1000) (ρ' := 980) (h := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Areometer s povprečno gostoto r in prostornino V: ravnovesje teže in vzgona; v gostejši raztopini je potopljen manjši delež.
trditev: UNI-ULFKKT-KI1/hidrostatika#areometer
besedilo: »plava v raztopini in potone toliko, da je $V_\mathrm{pot}/V = \bar\rho/\rho$« -/
theorem areometer {g ρ r V Vp : ℝ} (hg : 0 < g) (hρ : 0 < ρ) (hr : 0 < r) (hV : 0 < V) (h : ρ * g * Vp = r * g * V) :
    Vp / V = r / ρ ∧ ∀ ρ' Vp', ρ < ρ' → ρ' * g * Vp' = r * g * V → Vp' / V < Vp / V := by
  have k : ∀ s W, 0 < s → s * g * W = r * g * V → W / V = r / s := fun s W hs e => by
    rw [div_eq_div_iff hV.ne' hs.ne']; exact mul_right_cancel₀ hg.ne' (by linarith)
  refine ⟨k ρ Vp hρ h, fun ρ' Vp' hl e => ?_⟩
  rw [k ρ Vp hρ h, k ρ' Vp' (hρ.trans hl) e]
  exact div_lt_div_of_pos_left hr hρ hl

example := (areometer (g := 9.81) (ρ := 1000) (r := 600) (V := 2) (Vp := 1.2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 1200 1 (by norm_num) (by norm_num)

/-- Idealni plin pri stalni temperaturi T v mirovanju: gostota je pM/(RT); osnovna enačba velja, tlak pa pada eksponentno (tlak, ki reši enačbo, je en sam).
trditev: UNI-ULFKKT-KI1/hidrostatika#stisljiva-tekocina
besedilo: »Enačba $\mathrm{d}p/\mathrm{d}z = -\rho g$ velja tudi za plin, le da $\rho$ ni stalna. Za idealni plin je $\rho = pM/(RT)$; pri stalni temperaturi integracija da eksponentno upadanje tlaka z višino.« -/
theorem stisljiva_tekocina {g M R T : ℝ} {P : ℝ × ℝ × ℝ → ℝ} (hP : Continuous P) (m : Mirno g (fun q => P q * M / (R * T)) P univ) (x y z : ℝ) :
    HasDerivAt (fun s => P (x, y, s)) (-(P (x, y, z) * M / (R * T)) * g) z ∧ P (x, y, z) = P (x, y, 0) * exp (-(M * g / (R * T)) * z) := by
  have d : ∀ z, HasDerivAt (fun s => P (x, y, s)) (-(P (x, y, z) * M / (R * T)) * g) z := fun z =>
    (osnovna_enacba (ρ := fun q => P q * M / (R * T)) isOpen_univ (by fun_prop) hP m x y z (mem_univ _)).1
  refine ⟨d z, ?_⟩
  have c : ∀ z, HasDerivAt (fun s => P (x, y, s) * exp (M * g / (R * T) * s)) 0 z := fun z =>
    ((d z).mul (((hasDerivAt_id' z).const_mul (M * g / (R * T))).exp)).congr_deriv (by ring)
  have e := is_const_of_deriv_eq_zero (fun s => (c s).differentiableAt) (fun s => (c s).deriv) z 0
  simp only [mul_zero, exp_zero, mul_one] at e
  rw [← e, mul_assoc, ← exp_add, show M * g / (R * T) * z + -(M * g / (R * T)) * z = 0 by ring, exp_zero, mul_one]

/-- Zgled: P = e^(−z) je plin v ravnovesju pri M g = R T.
pomozno -/
theorem plin : Mirno 1 (fun q => exp (-q.2.2) * 1 / (1 * 1)) (fun q => exp (-q.2.2)) univ := by
  have e : ∀ a b : ℝ, exp (-a) - exp (-b) - 1 * ∫ z in a..b, exp (-z) * 1 / (1 * 1) = 0 := fun a b => by
    have : ∫ z in a..b, exp (-z) * 1 / (1 * 1) = exp (-a) - exp (-b) := by
      simp only [mul_one, div_one]
      rw [intervalIntegral.integral_comp_neg (fun z => exp z), integral_exp]
    rw [this]; ring
  constructor
  · intros; simp
  · intros; simp
  · intro x₁ x₂ y₁ y₂ z₁ z₂ _ _ _ _; simp only [e]; simp

example := stisljiva_tekocina (by fun_prop) (plin) 0 0 2

/-- Okno iz primera 2: vztrajnostni moment, središče tlaka in odmik od težišča; za večjo globino zgornjega roba je odmik strogo manjši.
trditev: UNI-ULFKKT-KI1/hidrostatika#sredisce-v-stevilkah
besedilo: »$I_\mathrm{T} = \dfrac{b a^3}{12} = \dfrac{1{,}2 \cdot 0{,}8^3}{12} = 0{,}0512\,\mathrm{m^4}$, zato $y_\mathrm{P} = 2{,}4 + \dfrac{0{,}0512}{2{,}4 \cdot 0{,}96} \approx 2{,}422\,\mathrm{m}$. Prijemališče je $2{,}2\,\mathrm{cm}$ pod težiščem; z globino se razlika manjša, ker $y_\mathrm{T}$ v imenovalcu raste« -/
theorem sredisce_v_stevilkah {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (hp : ∀ q ∈ prav 1.2 2 0.8, lega H (π / 2) q ∈ closure Ω) :
    IT (prav 1.2 2 0.8) = 1.2 * 0.8 ^ 3 / 12 ∧ IT (prav 1.2 2 0.8) = 0.0512 ∧ yP P 101325 H (π / 2) (prav 1.2 2 0.8) = 2.4 + 0.0512 / (2.4 * 0.96) ∧
      |yP P 101325 H (π / 2) (prav 1.2 2 0.8) - 2.422| ≤ 0.0005 ∧ |(yP P 101325 H (π / 2) (prav 1.2 2 0.8) - yT (prav 1.2 2 0.8)) * 100 - 2.2| ≤ 0.05 ∧
      ∀ c ≥ 0, ∀ c' > c, (∀ q ∈ prav 1.2 c 0.8, lega H (π / 2) q ∈ closure Ω) → (∀ q ∈ prav 1.2 c' 0.8, lega H (π / 2) q ∈ closure Ω) →
        yP P 101325 H (π / 2) (prav 1.2 c' 0.8) - yT (prav 1.2 c' 0.8) < yP P 101325 H (π / 2) (prav 1.2 c 0.8) - yT (prav 1.2 c 0.8) := by
  have k : ∀ c ≥ 0, (∀ q ∈ prav 1.2 c 0.8, lega H (π / 2) q ∈ closure Ω) →
      yP P 101325 H (π / 2) (prav 1.2 c 0.8) = c + 0.4 + 0.0512 / ((c + 0.4) * 0.96) ∧ yT (prav 1.2 c 0.8) = c + 0.4 := fun c hc h => by
    rw [(okno b (b := 1.2) (a := 0.8) (c := c) (by norm_num) (by norm_num) hc h (by norm_num)).2.1, (prav_mere c (by norm_num) (by norm_num)).2.1]
    constructor <;> norm_num
  have e := k 2 (by norm_num) hp
  have i := (prav_mere (b := 1.2) (a := 0.8) 2 (by norm_num) (by norm_num)).2.2
  refine ⟨i, by rw [i]; norm_num, by rw [e.1]; norm_num, ?_, ?_, fun c hc c' hc' h h' => ?_⟩
  · rw [e.1, abs_le]; constructor <;> norm_num
  · rw [e.1, e.2, abs_le]; constructor <;> norm_num
  · rw [(k c hc h).1, (k c hc h).2, (k c' (by linarith) h').1, (k c' (by linarith) h').2, add_sub_cancel_left, add_sub_cancel_left]
    exact div_lt_div_of_pos_left (by norm_num) (by linarith) (by linarith)

example := (sredisce_v_stevilkah (zgled 9.81 1000 101325 5) (okno_pod (by norm_num))).2.2.2.2.2 1 (by norm_num) 3 (by norm_num) (okno_pod (by norm_num)) (okno_pod (by norm_num))

/-- Prostorninski integral −∇p po množici V v tekočini s stalno gostoto: vodoravni komponenti sta nič, navpična je ρgV.
trditev: UNI-ULFKKT-KI1/hidrostatika#gauss-desna-stran
besedilo: »$-\int_V \nabla p\,\mathrm{d}V = \rho g V\,\vec e_z$, saj je $\nabla p = -\rho g\,\vec e_z$« -/
theorem gauss_desna_stran {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) (V : Set (ℝ × ℝ × ℝ)) (hV : MeasurableSet V) (hs : V ⊆ Ω) :
    (∀ q ∈ V, deriv (fun s => P (s, q.2.1, q.2.2)) q.1 = 0 ∧ deriv (fun s => P (q.1, s, q.2.2)) q.2.1 = 0 ∧ deriv (fun s => P (q.1, q.2.1, s)) q.2.2 = -(ρ * g)) ∧
      -∫ q in V, deriv (fun s => P (s, q.2.1, q.2.2)) q.1 = 0 ∧ -∫ q in V, deriv (fun s => P (q.1, s, q.2.2)) q.2.1 = 0 ∧
      -∫ q in V, deriv (fun s => P (q.1, q.2.1, s)) q.2.2 = ρ * g * (volume V).toReal := by
  have k : ∀ q ∈ V, deriv (fun s => P (s, q.2.1, q.2.2)) q.1 = 0 ∧ deriv (fun s => P (q.1, s, q.2.2)) q.2.1 = 0 ∧ deriv (fun s => P (q.1, q.2.1, s)) q.2.2 = -(ρ * g) := by
    rintro ⟨x, y, z⟩ hq
    obtain ⟨c, a, d⟩ := osnovna_enacba b.odprta continuous_const b.zvezna b.mirno x y z (hs hq)
    exact ⟨a.deriv, d.deriv, by rw [c.deriv]; ring⟩
  refine ⟨k, ?_, ?_, ?_⟩
  · rw [setIntegral_congr_fun hV (g := fun _ => 0) fun q hq => (k q hq).1]; simp
  · rw [setIntegral_congr_fun hV (g := fun _ => 0) fun q hq => (k q hq).2.1]; simp
  · rw [setIntegral_congr_fun hV (g := fun _ => -(ρ * g)) fun q hq => (k q hq).2.2, setIntegral_const, smul_eq_mul, measureReal_def]; ring

example := gauss_desna_stran (zgled 9.81 1000 101325 5) (Icc 0 1 ×ˢ Icc 0 1 ×ˢ Icc 0 2) (measurableSet_Icc.prod (measurableSet_Icc.prod measurableSet_Icc))
  (fun q hq => ⟨trivial, trivial, lt_of_le_of_lt hq.2.2.2 (by norm_num)⟩)

/-! ## Preveri se -/

/-- Kviz: nadtlak na dnu treh posod (globina vode 3,0 m, glicerola 2,5 m, olja 4,0 m) je ρh krat g; največji je v olju, najmanjši v vodi.
trditev: UNI-ULFKKT-KI1/hidrostatika#kviz-tri-posode
besedilo: »$\rho h$: olje $3680$, glicerol $3150$, voda $3000\,\mathrm{kg/m^2}$; tlak je ta produkt, pomnožen z $g$.« -/
theorem kviz_tri_posode {g p₀ Ho Hg Hv : ℝ} {Po Pg Pv : ℝ × ℝ × ℝ → ℝ} {Ωo Ωg Ωv : Set (ℝ × ℝ × ℝ)} (hg : 0 < g) (bo : Bazen g 920 p₀ Ho Po Ωo) (bg : Bazen g 1260 p₀ Hg Pg Ωg)
    (bv : Bazen g 1000 p₀ Hv Pv Ωv) (o q v : ℝ × ℝ × ℝ) (ho : o ∈ closure Ωo) (hq : q ∈ closure Ωg) (hv : v ∈ closure Ωv) (zo : o.2.2 = Ho - 4.0) (zq : q.2.2 = Hg - 2.5)
    (zv : v.2.2 = Hv - 3.0) : ((920 * 4.0 : ℝ) = 3680 ∧ (1260 * 2.5 : ℝ) = 3150 ∧ (1000 * 3.0 : ℝ) = 3000) ∧
      (Po o - p₀ = 3680 * g ∧ Pg q - p₀ = 3150 * g ∧ Pv v - p₀ = 3000 * g) ∧ Pg q - p₀ < Po o - p₀ ∧ Pv v - p₀ < Pg q - p₀ := by
  norm_num at zo zq zv
  have eo : Po o - p₀ = 3680 * g := by rw [tlak bo ho, zo]; ring
  have eg : Pg q - p₀ = 3150 * g := by rw [tlak bg hq, zq]; ring
  have ev : Pv v - p₀ = 3000 * g := by rw [tlak bv hv, zv]; ring
  refine ⟨by norm_num, ⟨eo, eg, ev⟩, ?_, ?_⟩
  · rw [eo, eg]; linarith
  · rw [eg, ev]; linarith

example := kviz_tri_posode (by norm_num) (zgled 9.81 920 101325 4) (zgled 9.81 1260 101325 2.5) (zgled 9.81 1000 101325 3) (0, 0, 0) (0, 0, 0) (0, 0, 0)
  (pod (by norm_num)) (pod (by norm_num)) (pod (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Isto (nestisljivo) telo, spuščeno za d, ima isti vzgon ρgV.
trditev: UNI-ULFKKT-KI1/hidrostatika#vzgon-brez-globine
besedilo: »$F_\mathrm{vz} = \rho g V$ ne vsebuje globine« -/
theorem vzgon_brez_globine {g ρ p₀ H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen g ρ p₀ H P Ω) {A : Set (ℝ × ℝ)} (hA : IsCompact A) {u w : ℝ × ℝ → ℝ} (hu : Continuous u)
    (hw : Continuous w) (h : ∀ q ∈ A, u q ≤ w q) (d : ℝ) (h1 : ∀ q ∈ A, (q.1, q.2, u q - d) ∈ closure Ω) (h2 : ∀ q ∈ A, (q.1, q.2, w q - d) ∈ closure Ω) :
    ∫ q in A, (P (q.1, q.2, u q - d) - P (q.1, q.2, w q - d)) = ρ * g * prostornina u w A := by
  rw [prost hA hu hw h, ← integral_const_mul]
  refine setIntegral_congr_fun hA.measurableSet fun q hq => ?_
  simp only [tlak b (h1 q hq), tlak b (h2 q hq)]; ring

example := vzgon_brez_globine (zgled 9.81 1000 101325 5) kv (u := fun _ => 1) (w := fun _ => 3) continuous_const continuous_const (fun _ _ => by norm_num) 2.5
  (fun _ _ => pod (by norm_num)) (fun _ _ => pod (by norm_num))

/-- Nadtlak na globini 10 m.
trditev: UNI-ULFKKT-KI1/hidrostatika#nadtlak-deset
besedilo: »$\rho g h = 1000 \cdot 9{,}81 \cdot 10\,\mathrm{Pa} = 98\,100\,\mathrm{Pa} \approx 0{,}98\,\mathrm{bar}$.« -/
theorem nadtlak_deset {H : ℝ} {P : ℝ × ℝ × ℝ → ℝ} {Ω : Set (ℝ × ℝ × ℝ)} (b : Bazen 9.81 1000 101325 H P Ω) (q : ℝ × ℝ × ℝ) (hq : q ∈ closure Ω) (h : q.2.2 = H - 10) :
    P q - 101325 = 1000 * 9.81 * 10 ∧ P q - 101325 = 98100 ∧ |(P q - 101325) / bar - 0.98| ≤ 0.005 := by
  have e : P q - 101325 = 98100 := by rw [tlak b hq, h]; ring_nf
  rw [e, bar]; exact ⟨by norm_num, rfl, by rw [abs_le]; constructor <;> norm_num⟩

example := nadtlak_deset (zgled 9.81 1000 101325 11) (0, 0, 1) (pod (by norm_num)) (by norm_num)

/-- 2943 N je vzgon povsem potopljene deske, ne največja masa tovora (290 kg).
trditev: UNI-ULFKKT-KI1/hidrostatika#deska-sila
besedilo: »Pomešal si silo in maso: $\rho g V = 2943\,\mathrm{N}$, kar je sila, ne masa.« -/
theorem deska_sila : (1000 * 9.81 * 0.30 : ℝ) = 2943 ∧ ∀ M : ℝ, 1000 * 9.81 * 0.30 = (10 + M) * 9.81 → M ≠ 1000 * 9.81 * 0.30 := by
  refine ⟨by norm_num, fun M h e => ?_⟩
  norm_num at h e; linarith

example := deska_sila.2 290 (by norm_num)

/-- Ob polni potopitvi mirujoče deske je ρV vsota mas; 290 kg je največja masa tovora, katere teža z desko vred ne preseže vzgona.
trditev: UNI-ULFKKT-KI1/hidrostatika#deska-tovor
besedilo: »Ob polni potopitvi $\rho V = (m_\text{deska} + m_\text{tovor})$: $1000 \cdot 0{,}30 - 10 = 290\,\mathrm{kg}$.« -/
theorem deska_tovor : (∀ M : ℝ, (1000 * 9.81 * 0.30 = (10 + M) * 9.81 ↔ 1000 * 0.30 = 10 + M) ∧ (1000 * 0.30 = 10 + M ↔ M = 1000 * 0.30 - 10)) ∧ (1000 * 0.30 - 10 : ℝ) = 290 ∧
    IsGreatest {M : ℝ | (10 + M) * 9.81 ≤ 1000 * 9.81 * 0.30} 290 := by
  refine ⟨fun M => ⟨?_, ?_⟩, by norm_num, by norm_num, fun M hM => ?_⟩
  · norm_num; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · norm_num at hM; linarith

end Evklid.Lekcije.UNI_ULFKKT_KI1.Hidrostatika
