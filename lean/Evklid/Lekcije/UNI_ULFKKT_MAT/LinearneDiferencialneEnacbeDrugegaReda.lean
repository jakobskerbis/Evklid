/-
vir: content/lessons/UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda.md
sha256: 9d635e9909e973eb3d1899de2a7845b4815fd7af6b9a7f620f3d226640b64d4c
Model: rešitev enačbe y'' + p(x)y' + q(x)y = f(x) na I je `Res2 p q f I y y₁`: v vsakem x ∈ I ima y odvod y₁ x, y₁ pa odvod
f x − p x·y₁ x − q x·y x (y₁ je torej y'). Pri konstantnih koeficientih je `R a b f y y₁` rešitev na vsej osi. Odprt interval I je odprta
povezana množica (`IsOpen I`, `IsPreconnected I`). Wronskijeva determinanta je y₁y₂' − y₁'y₂. Enote (kg, N/m, s, m) so izpuščene,
zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe in uporaba v stroki (spektroskopija, QCM, RLC, regulacija), risbe, navodila; obstoj rešitve pri splošnih zveznih p, q, f
(v tej obliki ga v Mathlibu ni; enoličnost je dokazana), splošno pravilo nastavka x^k za poljubne polinome in enačbe višjega reda (dokazani so
primeri), da je prostor rešitev homogene enačbe dvorazsežen (sledilo bi iz obstoja; dokazano je, da rešitvi z W ≠ 0 razpenjata vse rešitve), opisi dušenja (»najhitrejša vrnitev«, »lezenje«) in resonanca pri šibkem dušenju.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.LinearneDiferencialneEnacbeDrugegaReda

open Real Set Filter Topology

/-- y z odvodom y₁ je rešitev enačbe y'' + p y' + q y = f na I. -/
def Res2 (p q f : ℝ → ℝ) (I : Set ℝ) (y y₁ : ℝ → ℝ) : Prop :=
  ∀ x ∈ I, HasDerivAt y (y₁ x) x ∧ HasDerivAt y₁ (f x - p x * y₁ x - q x * y x) x

/-- Konstantna koeficienta a, b na vsej osi: y'' + a y' + b y = f. -/
def R (a b : ℝ) (f y y₁ : ℝ → ℝ) : Prop := Res2 (fun _ => a) (fun _ => b) f univ y y₁

/-! ## Orodja -/

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Odvod e^(kx).
pomozno -/
theorem hexp (k x : ℝ) : HasDerivAt (fun x => exp (k * x)) (k * exp (k * x)) x :=
  (((hasDerivAt_id' x).const_mul k).exp).congr_deriv (by ring)

/-- Odvod cos(kx).
pomozno -/
theorem hcos (k x : ℝ) : HasDerivAt (fun x => cos (k * x)) (-k * sin (k * x)) x :=
  (((hasDerivAt_id' x).const_mul k).cos).congr_deriv (by ring)

/-- Odvod sin(kx).
pomozno -/
theorem hsin (k x : ℝ) : HasDerivAt (fun x => sin (k * x)) (k * cos (k * x)) x :=
  (((hasDerivAt_id' x).const_mul k).sin).congr_deriv (by ring)

/-- Funkcija z ničelnim odvodom na intervalu je konstantna.
pomozno -/
theorem konst_na {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {u : ℝ → ℝ}
    (hu : ∀ x ∈ I, HasDerivAt u 0 x) {a b : ℝ} (ha : a ∈ I) (hb : b ∈ I) : u a = u b :=
  hI.is_const_of_deriv_eq_zero hc (fun x hx => (hu x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hu x hx).deriv) ha hb

/-- Zvezna funkcija na odprtem intervalu ima primitivno funkcijo z vrednostjo 0 v x₀.
pomozno -/
theorem primitivna {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p : ℝ → ℝ} (hp : ContinuousOn p I) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    ∀ x ∈ I, HasDerivAt (fun x => ∫ t in x₀..x, p t) (p x) x := fun x hx => by
  have hs : uIcc x₀ x ⊆ I := hc.ordConnected.uIcc_subset h0 hx
  exact intervalIntegral.integral_hasDerivAt_right (hp.mono hs).intervalIntegrable
    (hp.stronglyMeasurableAtFilter hI x hx) (hp.continuousAt (hI.mem_nhds hx))

/-- Linearna kombinacija rešitev z desnima stranema f in g.
pomozno -/
theorem lk {p q f g : ℝ → ℝ} {I : Set ℝ} {y y₁ z z₁ : ℝ → ℝ} (hy : Res2 p q f I y y₁) (hz : Res2 p q g I z z₁) (a b : ℝ) :
    Res2 p q (fun x => a * f x + b * g x) I (fun x => a * y x + b * z x) (fun x => a * y₁ x + b * z₁ x) := fun x hx =>
  ⟨((hy x hx).1.const_mul a).add ((hz x hx).1.const_mul b),
    (((hy x hx).2.const_mul a).add ((hz x hx).2.const_mul b)).congr_deriv (by ring)⟩

/-- Rešitev homogene enačbe z ničelnima začetnima vrednostma je nič (energijska ocena).
pomozno -/
theorem nicla {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u v : ℝ → ℝ} (h : Res2 p q (fun _ => 0) I u v) {x₀ : ℝ} (h0 : x₀ ∈ I) (hu : u x₀ = 0) (hv : v x₀ = 0) :
    ∀ x ∈ I, u x = 0 ∧ v x = 0 := by
  have hk : ContinuousOn (fun x => 1 + |q x| + 2 * |p x|) I := by fun_prop
  have hK := primitivna hI hc hk h0
  set K := fun x => ∫ t in x₀..x, (1 + |q t| + 2 * |p t|)
  have hE : ∀ x ∈ I, HasDerivAt (fun x => u x ^ 2 + v x ^ 2) (2 * u x * v x + 2 * v x * (0 - p x * v x - q x * u x)) x := fun x hx =>
    (((h x hx).1.pow 2).add ((h x hx).2.pow 2)).congr_deriv (by push_cast; ring)
  have hb : ∀ x, |2 * u x * v x + 2 * v x * (0 - p x * v x - q x * u x)| ≤ (1 + |q x| + 2 * |p x|) * (u x ^ 2 + v x ^ 2) := fun x => by
    have a1 : |2 * u x * v x| ≤ u x ^ 2 + v x ^ 2 := abs_le.2 ⟨by nlinarith [sq_nonneg (u x + v x)], by nlinarith [sq_nonneg (u x - v x)]⟩
    have a2 : |q x * (2 * u x * v x)| ≤ |q x| * (u x ^ 2 + v x ^ 2) := by rw [abs_mul]; gcongr
    have a3 : |2 * p x * v x ^ 2| ≤ 2 * |p x| * (u x ^ 2 + v x ^ 2) := by
      rw [abs_mul, abs_mul, abs_two, abs_of_nonneg (sq_nonneg (v x))]; gcongr; linarith [sq_nonneg (u x)]
    have e : 2 * u x * v x + 2 * v x * (0 - p x * v x - q x * u x) = 2 * u x * v x - q x * (2 * u x * v x) - 2 * p x * v x ^ 2 := by ring
    rw [e]
    calc _ ≤ |2 * u x * v x - q x * (2 * u x * v x)| + |2 * p x * v x ^ 2| := abs_sub _ _
      _ ≤ |2 * u x * v x| + |q x * (2 * u x * v x)| + |2 * p x * v x ^ 2| := by gcongr; exact abs_sub _ _
      _ ≤ _ := by linarith
  have hG : ∀ x ∈ I, HasDerivAt (fun x => (u x ^ 2 + v x ^ 2) * exp (-K x)) ((2 * u x * v x + 2 * v x * (0 - p x * v x - q x * u x) -
      (1 + |q x| + 2 * |p x|) * (u x ^ 2 + v x ^ 2)) * exp (-K x)) x := fun x hx => ((hE x hx).mul (hK x hx).neg.exp).congr_deriv (by simp only [Pi.neg_apply]; ring)
  have hH : ∀ x ∈ I, HasDerivAt (fun x => (u x ^ 2 + v x ^ 2) * exp (K x)) ((2 * u x * v x + 2 * v x * (0 - p x * v x - q x * u x) +
      (1 + |q x| + 2 * |p x|) * (u x ^ 2 + v x ^ 2)) * exp (K x)) x := fun x hx => ((hE x hx).mul (hK x hx).exp).congr_deriv (by ring)
  have hcv : Convex ℝ I := hc.ordConnected.convex
  have mG : AntitoneOn (fun x => (u x ^ 2 + v x ^ 2) * exp (-K x)) I := by
    refine antitoneOn_of_deriv_nonpos hcv (fun x hx => (hG x hx).continuousAt.continuousWithinAt) (fun x hx => ?_) (fun x hx => ?_)
    · exact (hG x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · rw [(hG x (interior_subset hx)).deriv]
      exact mul_nonpos_of_nonpos_of_nonneg (by linarith [(abs_le.1 (hb x)).2]) (exp_pos _).le
  have mH : MonotoneOn (fun x => (u x ^ 2 + v x ^ 2) * exp (K x)) I := by
    refine monotoneOn_of_deriv_nonneg hcv (fun x hx => (hH x hx).continuousAt.continuousWithinAt) (fun x hx => ?_) (fun x hx => ?_)
    · exact (hH x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · rw [(hH x (interior_subset hx)).deriv]
      exact mul_nonneg (by linarith [(abs_le.1 (hb x)).1]) (exp_pos _).le
  intro x hx
  have hz : u x ^ 2 + v x ^ 2 ≤ 0 := by
    rcases le_total x₀ x with h1 | h1
    · have := mG h0 hx h1
      simp only [hu, hv] at this
      norm_num at this
      exact nonpos_of_mul_nonpos_left this (exp_pos _)
    · have := mH hx h0 h1
      simp only [hu, hv] at this
      norm_num at this
      exact nonpos_of_mul_nonpos_left this (exp_pos _)
  constructor <;> nlinarith [sq_nonneg (u x), sq_nonneg (v x)]

/-- Enoličnost začetnega problema.
pomozno -/
theorem enol {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q f : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {y y₁ z z₁ : ℝ → ℝ} (hy : Res2 p q f I y y₁) (hz : Res2 p q f I z z₁) {x₀ : ℝ} (h0 : x₀ ∈ I) (h1 : y x₀ = z x₀) (h2 : y₁ x₀ = z₁ x₀) :
    ∀ x ∈ I, y x = z x ∧ y₁ x = z₁ x := by
  have h : Res2 p q (fun _ => 0) I (fun x => y x - z x) (fun x => y₁ x - z₁ x) := fun x hx =>
    ⟨(hy x hx).1.sub (hz x hx).1, ((hy x hx).2.sub (hz x hx).2).congr_deriv (by ring)⟩
  intro x hx
  have := nicla hI hc hp hq h h0 (by simp [h1]) (by simp [h2]) x hx
  exact ⟨sub_eq_zero.1 this.1, sub_eq_zero.1 this.2⟩

/-- Zgradba rešitev: vse rešitve so C₁y₁ + C₂y₂ + y_p, če je W(x₀) ≠ 0.
pomozno -/
theorem zg {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q f : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ w w₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) (hw : Res2 p q f I w w₁)
    {x₀ : ℝ} (h0 : x₀ ∈ I) (hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0) {y y₁ : ℝ → ℝ} (hy : Res2 p q f I y y₁) :
    ∃ C₁ C₂, ∀ x ∈ I, y x = C₁ * u x + C₂ * v x + w x ∧ y₁ x = C₁ * u₁ x + C₂ * v₁ x + w₁ x := by
  set W := u x₀ * v₁ x₀ - u₁ x₀ * v x₀ with hWd
  refine ⟨((y x₀ - w x₀) * v₁ x₀ - (y₁ x₀ - w₁ x₀) * v x₀) / W, (u x₀ * (y₁ x₀ - w₁ x₀) - u₁ x₀ * (y x₀ - w x₀)) / W, ?_⟩
  generalize e1 : ((y x₀ - w x₀) * v₁ x₀ - (y₁ x₀ - w₁ x₀) * v x₀) / W = A
  generalize e2 : (u x₀ * (y₁ x₀ - w₁ x₀) - u₁ x₀ * (y x₀ - w x₀)) / W = B
  rw [div_eq_iff hW] at e1 e2
  have hr : Res2 p q f I (fun x => A * u x + B * v x + w x) (fun x => A * u₁ x + B * v₁ x + w₁ x) := fun x hx =>
    ⟨(((hu x hx).1.const_mul A).add ((hv x hx).1.const_mul B)).add (hw x hx).1,
      ((((hu x hx).2.const_mul A).add ((hv x hx).2.const_mul B)).add (hw x hx).2).congr_deriv (by ring)⟩
  refine enol hI hc hp hq hy hr h0 (mul_right_cancel₀ hW ?_) (mul_right_cancel₀ hW ?_)
  · rw [hWd] at e1 e2 ⊢; linear_combination u x₀ * e1 + v x₀ * e2
  · rw [hWd] at e1 e2 ⊢; linear_combination u₁ x₀ * e1 + v₁ x₀ * e2

/-- Zgradba za konstantna koeficienta, ↔.
pomozno -/
theorem zgk {a b : ℝ} {f u u₁ v v₁ w w₁ : ℝ → ℝ} (hu : R a b (fun _ => 0) u u₁) (hv : R a b (fun _ => 0) v v₁) (hw : R a b f w w₁)
    (hW : u 0 * v₁ 0 - u₁ 0 * v 0 ≠ 0) (y y₁ : ℝ → ℝ) :
    R a b f y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * u x + C₂ * v x + w x ∧ y₁ x = C₁ * u₁ x + C₂ * v₁ x + w₁ x := by
  constructor
  · intro hy
    obtain ⟨A, B, h⟩ := zg isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const hu hv hw (mem_univ 0) hW hy
    exact ⟨A, B, fun x => h x (mem_univ x)⟩
  · rintro ⟨A, B, h⟩
    obtain rfl : y = _ := funext fun x => (h x).1
    obtain rfl : y₁ = _ := funext fun x => (h x).2
    intro x hx
    exact ⟨(((hu x hx).1.const_mul A).add ((hv x hx).1.const_mul B)).add (hw x hx).1,
      ((((hu x hx).2.const_mul A).add ((hv x hx).2.const_mul B)).add (hw x hx).2).congr_deriv (by ring)⟩

/-- Homogena oblika.
pomozno -/
theorem zgh {a b : ℝ} {u u₁ v v₁ : ℝ → ℝ} (hu : R a b (fun _ => 0) u u₁) (hv : R a b (fun _ => 0) v v₁)
    (hW : u 0 * v₁ 0 - u₁ 0 * v 0 ≠ 0) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * u x + C₂ * v x ∧ y₁ x = C₁ * u₁ x + C₂ * v₁ x := by
  have h0 : R a b (fun _ => 0) (fun _ => 0) (fun _ => 0) := fun x _ => ⟨hasDerivAt_const x _, (hasDerivAt_const x _).congr_deriv (by ring)⟩
  simpa using zgk hu hv h0 hW y y₁

/-- Začetni problem z znano rešitvijo.
pomozno -/
theorem ivp {a b : ℝ} {f g g₁ : ℝ → ℝ} (hg : R a b f g g₁) {c d : ℝ} (h0 : g 0 = c) (h1 : g₁ 0 = d) (y y₁ : ℝ → ℝ) :
    (R a b f y y₁ ∧ y 0 = c ∧ y₁ 0 = d) ↔ y = g ∧ y₁ = g₁ := by
  constructor
  · rintro ⟨hy, e0, e1⟩
    have := enol isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const hy hg (mem_univ 0) (e0.trans h0.symm) (e1.trans h1.symm)
    exact ⟨funext fun x => (this x (mem_univ x)).1, funext fun x => (this x (mem_univ x)).2⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨hg, h0, h1⟩

/-- e^(λx) pri ničli λ.
pomozno -/
theorem r_exp {a b l : ℝ} (h : l ^ 2 + a * l + b = 0) : R a b (fun _ => 0) (fun x => exp (l * x)) (fun x => l * exp (l * x)) := fun x _ =>
  ⟨hexp l x, ((hexp l x).const_mul l).congr_deriv (by linear_combination exp (l * x) * h)⟩

/-- x e^(λx) pri dvojni ničli.
pomozno -/
theorem r_xexp {a b l : ℝ} (h : l ^ 2 + a * l + b = 0) (h2 : 2 * l + a = 0) :
    R a b (fun _ => 0) (fun x => x * exp (l * x)) (fun x => (1 + l * x) * exp (l * x)) := fun x _ =>
  ⟨((hasDerivAt_id' x).mul (hexp l x)).congr_deriv (by ring),
    ((((hasDerivAt_id' x).const_mul l).const_add 1).mul (hexp l x)).congr_deriv (by linear_combination exp (l * x) * x * h + exp (l * x) * h2)⟩

/-- e^(αx) cos βx.
pomozno -/
theorem r_cos {a b α β : ℝ} (h1 : a = -2 * α) (h2 : b = α ^ 2 + β ^ 2) : R a b (fun _ => 0) (fun x => exp (α * x) * cos (β * x))
    (fun x => exp (α * x) * (α * cos (β * x) - β * sin (β * x))) := fun x _ =>
  ⟨((hexp α x).mul (hcos β x)).congr_deriv (by ring),
    ((hexp α x).mul (((hcos β x).const_mul α).sub ((hsin β x).const_mul β))).congr_deriv (by rw [h1, h2]; simp only [Pi.sub_apply]; ring)⟩

/-- e^(αx) sin βx.
pomozno -/
theorem r_sin {a b α β : ℝ} (h1 : a = -2 * α) (h2 : b = α ^ 2 + β ^ 2) : R a b (fun _ => 0) (fun x => exp (α * x) * sin (β * x))
    (fun x => exp (α * x) * (α * sin (β * x) + β * cos (β * x))) := fun x _ =>
  ⟨((hexp α x).mul (hsin β x)).congr_deriv (by ring),
    ((hexp α x).mul (((hsin β x).const_mul α).add ((hcos β x).const_mul β))).congr_deriv (by rw [h1, h2]; simp only [Pi.add_apply]; ring)⟩

/-- Splošna rešitev pri različnih realnih ničlah.
pomozno -/
theorem s_realni {a b l m : ℝ} (h1 : l ^ 2 + a * l + b = 0) (h2 : m ^ 2 + a * m + b = 0) (h : l ≠ m) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (l * x) + C₂ * exp (m * x) ∧
      y₁ x = C₁ * (l * exp (l * x)) + C₂ * (m * exp (m * x)) :=
  zgh (r_exp h1) (r_exp h2) (by simp only [mul_zero, exp_zero, mul_one, one_mul]; exact sub_ne_zero.2 h.symm) y y₁

/-- Splošna rešitev pri dvojni ničli.
pomozno -/
theorem s_dvojna {a b l : ℝ} (h1 : l ^ 2 + a * l + b = 0) (h2 : 2 * l + a = 0) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (l * x) ∧ y₁ x = (C₂ + l * (C₁ + C₂ * x)) * exp (l * x) := by
  rw [zgh (r_exp h1) (r_xexp h1 h2) (by simp) y y₁]
  refine exists_congr fun A => exists_congr fun B => forall_congr' fun x => ?_
  rw [show A * exp (l * x) + B * (x * exp (l * x)) = (A + B * x) * exp (l * x) by ring,
    show A * (l * exp (l * x)) + B * ((1 + l * x) * exp (l * x)) = (B + l * (A + B * x)) * exp (l * x) by ring]

/-- Splošna rešitev pri kompleksnih ničlah α ± iβ.
pomozno -/
theorem s_kompl {a b α β : ℝ} (h1 : a = -2 * α) (h2 : b = α ^ 2 + β ^ 2) (hβ : β ≠ 0) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = exp (α * x) * (C₁ * cos (β * x) + C₂ * sin (β * x)) ∧
      y₁ x = exp (α * x) * ((α * C₁ + β * C₂) * cos (β * x) + (α * C₂ - β * C₁) * sin (β * x)) := by
  rw [zgh (r_cos h1 h2) (r_sin h1 h2) (by simpa using hβ) y y₁]
  refine exists_congr fun A => exists_congr fun B => forall_congr' fun x => ?_
  rw [show A * (exp (α * x) * cos (β * x)) + B * (exp (α * x) * sin (β * x)) = exp (α * x) * (A * cos (β * x) + B * sin (β * x)) by ring,
    show A * (exp (α * x) * (α * cos (β * x) - β * sin (β * x))) + B * (exp (α * x) * (α * sin (β * x) + β * cos (β * x))) =
      exp (α * x) * ((α * A + β * B) * cos (β * x) + (α * B - β * A) * sin (β * x)) by ring]

/-! ## Razlaga -/

/-- Načelo superpozicije: linearna kombinacija rešitev homogene enačbe je rešitev.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#superpozicija
besedilo: »če sta $y_1$ in $y_2$ rešitvi homogene enačbe, je rešitev tudi vsaka linearna kombinacija $C_1y_1 + C_2y_2$« -/
theorem superpozicija {p q : ℝ → ℝ} {I : Set ℝ} {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁)
    (C₁ C₂ : ℝ) : Res2 p q (fun _ => 0) I (fun x => C₁ * u x + C₂ * v x) (fun x => C₁ * u₁ x + C₂ * v₁ x) := by
  simpa using lk hu hv C₁ C₂

example := superpozicija (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) 1 1

/-- Wronskijeva determinanta kot determinanta 2 × 2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#wronski
besedilo: »$$W(x) = \begin{vmatrix} y_1 & y_2 \\ y_1' & y_2' \end{vmatrix} = y_1 y_2' - y_1' y_2.$$« -/
theorem wronski (y₁ y₂ y₁' y₂' : ℝ) : (!![y₁, y₂; y₁', y₂'] : Matrix (Fin 2) (Fin 2) ℝ).det = y₁ * y₂' - y₁' * y₂ := by
  rw [Matrix.det_fin_two_of]; ring

/-- Abelova formula.
pomozno -/
theorem abel {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    (∀ x ∈ I, HasDerivAt (fun x => u x * v₁ x - u₁ x * v x) (-p x * (u x * v₁ x - u₁ x * v x)) x) ∧
      ∀ x ∈ I, u x * v₁ x - u₁ x * v x = (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) * exp (-∫ t in x₀..x, p t) := by
  have hW : ∀ x ∈ I, HasDerivAt (fun x => u x * v₁ x - u₁ x * v x) (-p x * (u x * v₁ x - u₁ x * v x)) x := fun x hx =>
    (((hu x hx).1.mul (hv x hx).2).sub ((hu x hx).2.mul (hv x hx).1)).congr_deriv (by ring)
  refine ⟨hW, fun x hx => ?_⟩
  have hP := primitivna hI hc hp h0
  have hz : ∀ x ∈ I, HasDerivAt (fun x => (u x * v₁ x - u₁ x * v x) * exp (∫ t in x₀..x, p t)) 0 x := fun x hx =>
    ((hW x hx).mul (hP x hx).exp).congr_deriv (by ring)
  have := konst_na hI hc hz hx h0
  simp only [intervalIntegral.integral_same, exp_zero, mul_one] at this
  rw [← this, mul_assoc, ← exp_add]; simp

/-- Izrek o zgradbi rešitev homogene enačbe z Abelovo formulo.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#zgradba
besedilo: »Naj bosta $p$, $q$ zvezni na $I$ ter $y_1$, $y_2$ rešitvi homogene enačbe na $I$. Potem je $W$ bodisi povsod na $I$ enaka $0$ bodisi nikjer (**Abelova formula** $W(x) = W(x_0)\,e^{-\int_{x_0}^x p(t)\,dt}$). Če je $W(x_0) \neq 0$ v neki točki $x_0 \in I$, sta $y_1$, $y_2$ linearno neodvisni in je **vsaka** rešitev homogene enačbe oblike« -/
theorem zgradba {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    ((∀ x ∈ I, u x * v₁ x - u₁ x * v x = 0) ∨ ∀ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0) ∧
    (∀ x ∈ I, u x * v₁ x - u₁ x * v x = (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) * exp (-∫ t in x₀..x, p t)) ∧
    (u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0 → (∀ C₁ C₂ : ℝ, (∀ x ∈ I, C₁ * u x + C₂ * v x = 0) → C₁ = 0 ∧ C₂ = 0) ∧
      ∀ y y₁, Res2 p q (fun _ => 0) I y y₁ → ∃ C₁ C₂, ∀ x ∈ I, y x = C₁ * u x + C₂ * v x) := by
  have hA := (abel hI hc hp hu hv h0).2
  refine ⟨?_, hA, fun hW => ⟨fun A B h => ?_, fun y y₁ hy => ?_⟩⟩
  · by_cases hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ = 0
    · left; intro x hx; rw [hA x hx, hW, zero_mul]
    · right; intro x hx; rw [hA x hx]; exact mul_ne_zero hW (exp_pos _).ne'
  · have h1 : A * u x₀ + B * v x₀ = 0 := h x₀ h0
    have h2 : A * u₁ x₀ + B * v₁ x₀ = 0 := by
      have d1 : HasDerivAt (fun x => A * u x + B * v x) (A * u₁ x₀ + B * v₁ x₀) x₀ := ((hu x₀ h0).1.const_mul A).add ((hv x₀ h0).1.const_mul B)
      have e : (fun x => A * u x + B * v x) =ᶠ[𝓝 x₀] fun _ => 0 := by filter_upwards [hI.mem_nhds h0] with t ht using h t ht
      exact d1.unique ((hasDerivAt_const x₀ (0 : ℝ)).congr_of_eventuallyEq e)
    constructor
    · refine (mul_eq_zero.1 (?_ : A * (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) = 0)).resolve_right hW
      linear_combination v₁ x₀ * h1 - v x₀ * h2
    · refine (mul_eq_zero.1 (?_ : B * (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) = 0)).resolve_right hW
      linear_combination u x₀ * h2 - u₁ x₀ * h1
  · have hz : Res2 p q (fun _ => 0) I (fun _ => 0) (fun _ => 0) := fun x _ => ⟨hasDerivAt_const x _, (hasDerivAt_const x _).congr_deriv (by ring)⟩
    obtain ⟨A, B, h⟩ := zg hI hc hp hq hu hv hz h0 hW hy
    exact ⟨A, B, fun x hx => by rw [(h x hx).1, add_zero]⟩

example := (zgradba isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (mem_univ 0)).2.2 (by norm_num)

/-- Neodvisnost rešitev je natanko W(x₀) ≠ 0.
pomozno -/
theorem neodvisni_iff {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    (∀ C₁ C₂ : ℝ, (∀ x ∈ I, C₁ * u x + C₂ * v x = 0) → C₁ = 0 ∧ C₂ = 0) ↔ u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0 := by
  refine ⟨fun h hW => ?_, fun hW => ((zgradba hI hc hp hq hu hv h0).2.2 hW).1⟩
  have k : ∀ A B : ℝ, A * u x₀ + B * v x₀ = 0 → A * u₁ x₀ + B * v₁ x₀ = 0 → A = 0 ∧ B = 0 := fun A B e1 e2 =>
    h A B fun x hx => (nicla hI hc hp hq (superpozicija hu hv A B) h0 e1 e2 x hx).1
  obtain ⟨a1, a2⟩ := k (v x₀) (-u x₀) (by ring) (by linarith)
  obtain ⟨b1, b2⟩ := k (v₁ x₀) (-u₁ x₀) (by linarith) (by ring)
  exact one_ne_zero (k 1 0 (by rw [a1, neg_eq_zero.1 a2]; ring) (by rw [b1, neg_eq_zero.1 b2]; ring)).1

example := (neodvisni_iff isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (mem_univ 0)).2 (by norm_num)

/-- Karakteristična enačba: e^(λx) je rešitev natanko tedaj, ko je λ² + aλ + b = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#karakteristicna
besedilo: »poskusimo z $y = e^{\lambda x}$. Ker je $y' = \lambda e^{\lambda x}$ in $y'' = \lambda^2 e^{\lambda x}$, dobimo $(\lambda^2 + a\lambda + b)\, e^{\lambda x} = 0$. Eksponentna funkcija ni nikoli nič, zato mora veljati **karakteristična enačba**« -/
theorem karakteristicna (a b l : ℝ) : (∀ x, HasDerivAt (fun x => exp (l * x)) (l * exp (l * x)) x ∧
      HasDerivAt (fun x => l * exp (l * x)) (l ^ 2 * exp (l * x)) x ∧
      l ^ 2 * exp (l * x) + a * (l * exp (l * x)) + b * exp (l * x) = (l ^ 2 + a * l + b) * exp (l * x) ∧ exp (l * x) ≠ 0) ∧
    (R a b (fun _ => 0) (fun x => exp (l * x)) (fun x => l * exp (l * x)) ↔ l ^ 2 + a * l + b = 0) := by
  refine ⟨fun x => ⟨hexp l x, ((hexp l x).const_mul l).congr_deriv (by ring), by ring, (exp_pos _).ne'⟩, fun h => ?_, r_exp⟩
  have := (h 0 (mem_univ _)).2.unique ((hexp l 0).const_mul l)
  simp at this; linarith

/-- D > 0: dve realni ničli.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#primer-realni
besedilo: »| $D > 0$: realni $\lambda_1 \neq \lambda_2$ | $e^{\lambda_1 x}$, $e^{\lambda_2 x}$ | $C_1 e^{\lambda_1 x} + C_2 e^{\lambda_2 x}$ |« -/
theorem primer_realni {a b l m : ℝ} (h1 : l ^ 2 + a * l + b = 0) (h2 : m ^ 2 + a * m + b = 0) (h : l ≠ m) (y y₁ : ℝ → ℝ) :
    0 < a ^ 2 - 4 * b ∧ (R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (l * x) + C₂ * exp (m * x) ∧
      y₁ x = C₁ * (l * exp (l * x)) + C₂ * (m * exp (m * x))) := by
  refine ⟨?_, s_realni h1 h2 h y y₁⟩
  have e : l + m + a = 0 := (mul_eq_zero.1 (by linear_combination h1 - h2 : (l - m) * (l + m + a) = 0)).resolve_left (sub_ne_zero.2 h)
  have hd : 0 < (l - m) ^ 2 := by have := sub_ne_zero.2 h; positivity
  have ha : a = -(l + m) := by linarith
  have hb : b = l * m := by rw [ha] at h1; linarith
  rw [ha, hb]; linarith

example := primer_realni (a := 0) (b := -1) (l := 1) (m := -1) (by norm_num) (by norm_num) (by norm_num) (fun _ => 0) (fun _ => 0)

/-- D = 0: dvojna ničla λ = −a/2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#primer-dvojna
besedilo: »| $D = 0$: dvojna $\lambda$ | $e^{\lambda x}$, $x e^{\lambda x}$ | $(C_1 + C_2 x)\, e^{\lambda x}$ |« -/
theorem primer_dvojna {a b : ℝ} (hD : a ^ 2 - 4 * b = 0) (y y₁ : ℝ → ℝ) :
    (∀ l : ℝ, l ^ 2 + a * l + b = 0 ↔ l = -a / 2) ∧ (R a b (fun _ => 0) y y₁ ↔
      ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (-a / 2 * x) ∧ y₁ x = (C₂ + -a / 2 * (C₁ + C₂ * x)) * exp (-a / 2 * x)) := by
  have e : ∀ l : ℝ, l ^ 2 + a * l + b = (l + a / 2) ^ 2 := fun l => by linear_combination -hD / 4
  refine ⟨fun l => ?_, s_dvojna (by rw [e]; ring) (by ring) y y₁⟩
  rw [e, pow_eq_zero_iff two_ne_zero]; constructor <;> intro h <;> linarith

example := primer_dvojna (a := 2) (b := 1) (by norm_num) (fun _ => 0) (fun _ => 0)

/-- D < 0: kompleksni ničli α ± iβ.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#primer-kompleksni
besedilo: »| $D < 0$: $\lambda = \alpha \pm i\beta$ | $e^{\alpha x}\cos\beta x$, $e^{\alpha x}\sin\beta x$ | $e^{\alpha x}(C_1\cos\beta x + C_2\sin\beta x)$ |« -/
theorem primer_kompleksni {a b α β : ℝ} (h : ((α : ℂ) + β * Complex.I) ^ 2 + a * ((α : ℂ) + β * Complex.I) + b = 0) (hβ : β ≠ 0) (y y₁ : ℝ → ℝ) :
    a ^ 2 - 4 * b < 0 ∧ (R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = exp (α * x) * (C₁ * cos (β * x) + C₂ * sin (β * x)) ∧
      y₁ x = exp (α * x) * ((α * C₁ + β * C₂) * cos (β * x) + (α * C₂ - β * C₁) * sin (β * x))) := by
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp [pow_two] at hr hi
  have ha : a = -2 * α := by
    have : β * (2 * α + a) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hβ]
  have hb : b = α ^ 2 + β ^ 2 := by rw [ha] at hr; linarith
  refine ⟨?_, s_kompl ha hb hβ y y₁⟩
  have : 0 < β ^ 2 := by positivity
  rw [ha, hb]; linarith

example := primer_kompleksni (a := 0) (b := 1) (α := 0) (β := 1) (by simp) one_ne_zero (fun _ => 0) (fun _ => 0)

/-- L[x e^(λx)] = [(2λ + a) + x(λ² + aλ + b)] e^(λx).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#dvojna-izpeljava
besedilo: »$$L[xe^{\lambda x}] = \big[(2\lambda + a) + x(\lambda^2 + a\lambda + b)\big]e^{\lambda x}« -/
theorem dvojna_izpeljava (a b l x : ℝ) : HasDerivAt (fun x => x * exp (l * x)) ((1 + l * x) * exp (l * x)) x ∧
    HasDerivAt (fun x => (1 + l * x) * exp (l * x)) ((2 * l + l ^ 2 * x) * exp (l * x)) x ∧
    (2 * l + l ^ 2 * x) * exp (l * x) + a * ((1 + l * x) * exp (l * x)) + b * (x * exp (l * x)) =
      ((2 * l + a) + x * (l ^ 2 + a * l + b)) * exp (l * x) :=
  ⟨((hasDerivAt_id' x).mul (hexp l x)).congr_deriv (by ring), ((((hasDerivAt_id' x).const_mul l).const_add 1).mul (hexp l x)).congr_deriv (by ring), by ring⟩

/-- Harmonično nihanje.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#harmonicno
besedilo: »$y'' + \omega^2 y = 0$ z ničlama $\pm i\omega$ in rešitvijo $y = C_1\cos\omega x + C_2\sin\omega x$« -/
theorem harmonicno {w : ℝ} (hw : w ≠ 0) (y y₁ : ℝ → ℝ) : (((w : ℂ) * Complex.I) ^ 2 + (w : ℂ) ^ 2 = 0 ∧ (-(w : ℂ) * Complex.I) ^ 2 + (w : ℂ) ^ 2 = 0) ∧
    (R 0 (w ^ 2) (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * cos (w * x) + C₂ * sin (w * x) ∧
      y₁ x = w * C₂ * cos (w * x) + -(w * C₁) * sin (w * x)) := by
  refine ⟨⟨by linear_combination (w : ℂ) ^ 2 * Complex.I_sq, by linear_combination (w : ℂ) ^ 2 * Complex.I_sq⟩, ?_⟩
  have := s_kompl (a := 0) (b := w ^ 2) (α := 0) (β := w) (by ring) (by ring) hw y y₁
  simpa using this

example := harmonicno one_ne_zero (fun _ => 0) (fun _ => 0)

/-- Pomožno: splošna rešitev y'' + y' + 5y = 0 so dušena nihanja.
pomozno -/
theorem nihanje (y y₁ : ℝ → ℝ) : R 1 5 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x,
    y x = exp (-1 / 2 * x) * (C₁ * cos (√19 / 2 * x) + C₂ * sin (√19 / 2 * x)) ∧
    y₁ x = exp (-1 / 2 * x) * ((-1 / 2 * C₁ + √19 / 2 * C₂) * cos (√19 / 2 * x) + (-1 / 2 * C₂ - √19 / 2 * C₁) * sin (√19 / 2 * x)) :=
  s_kompl (by norm_num) (by have := sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num); linear_combination (-1 / 4) * this) (by positivity) y y₁

/-- Pri D < 0 vsaka rešitev seka os poljubno daleč.
pomozno -/
theorem neskoncno_nicel {α β : ℝ} (hβ : 0 < β) (C₁ C₂ N : ℝ) : ∃ x > N, exp (α * x) * (C₁ * cos (β * x) + C₂ * sin (β * x)) = 0 := by
  set g : ℝ → ℝ := fun x => C₁ * cos (β * x) + C₂ * sin (β * x) with hg
  have hs : g (N + 1 + π / β) = -g (N + 1) := by
    have e : β * (N + 1 + π / β) = β * (N + 1) + π := by field_simp
    simp only [hg, e, cos_add_pi, sin_add_pi]; ring
  have hc : ContinuousOn g (uIcc (N + 1) (N + 1 + π / β)) := by fun_prop
  have h0 : (0 : ℝ) ∈ uIcc (g (N + 1)) (g (N + 1 + π / β)) := by
    rw [hs, mem_uIcc]; rcases le_total 0 (g (N + 1)) with h | h
    · right; constructor <;> linarith
    · left; constructor <;> linarith
  obtain ⟨x, hx, h⟩ := intermediate_value_uIcc hc h0
  rw [uIcc_of_le (by have := div_pos pi_pos hβ; linarith)] at hx
  exact ⟨x, by linarith [hx.1], by simp only [hg] at h; rw [h, mul_zero]⟩

example := neskoncno_nicel (α := -1 / 2) (β := 2) two_pos 1 1 100

/-- Pri D > 0 ima neničelna rešitev največ eno ničlo.
pomozno -/
theorem najvec_ena {l m C₁ C₂ x z : ℝ} (hlm : l ≠ m) (hC : (C₁, C₂) ≠ (0, 0)) (hx : C₁ * exp (l * x) + C₂ * exp (m * x) = 0)
    (hz : C₁ * exp (l * z) + C₂ * exp (m * z) = 0) : x = z := by
  have key : ∀ t, C₁ * exp (l * t) + C₂ * exp (m * t) = 0 → C₁ * exp ((l - m) * t) = -C₂ := fun t ht => by
    refine mul_right_cancel₀ (exp_pos (m * t)).ne' ?_
    rw [mul_assoc, ← exp_add, show (l - m) * t + m * t = l * t by ring]; linarith
  have h1 := key x hx
  have h2 := key z hz
  have hC1 : C₁ ≠ 0 := by
    rintro rfl
    exact hC (by simp at h1; simp [h1])
  exact mul_left_cancel₀ (sub_ne_zero.2 hlm) (exp_injective (mul_left_cancel₀ hC1 (h1.trans h2.symm)))

example := najvec_ena (l := 1) (m := 0) (C₁ := 1) (C₂ := -1) (x := 0) (z := 0) one_ne_zero (by simp) (by norm_num) (by norm_num)

/-- Rešitve y'' + y' + 5y = 0 sekajo os neskončnokrat, neničelne rešitve y'' + 5y' + y = 0 največ enkrat.
pomozno -/
theorem prva_da_druga_ne (y y₁ : ℝ → ℝ) : (R 1 5 (fun _ => 0) y y₁ → ∀ N : ℝ, ∃ x > N, y x = 0) ∧
    (R 5 1 (fun _ => 0) y y₁ → (∃ t, y t ≠ 0) → ∀ x z, y x = 0 → y z = 0 → x = z) := by
  constructor
  · intro h N
    obtain ⟨A, B, e⟩ := (s_kompl (α := -1 / 2) (β := √19 / 2) (by norm_num) (by rw [div_pow, div_pow, sq_sqrt (by norm_num)]; norm_num)
      (by positivity) y y₁).1 h
    obtain ⟨x, hx, h0⟩ := neskoncno_nicel (α := -1 / 2) (β := √19 / 2) (by positivity) A B N
    exact ⟨x, hx, (e x).1.trans h0⟩
  · intro h ⟨t, ht⟩ x z hx hz
    have s : √21 ^ 2 = 21 := sq_sqrt (by norm_num)
    have p : 0 < √21 := by positivity
    obtain ⟨A, B, e⟩ := (s_realni (l := (-5 + √21) / 2) (m := (-5 - √21) / 2) (by linear_combination s / 4) (by linear_combination s / 4)
      (by intro h; linarith) y y₁).1 h
    refine najvec_ena (l := (-5 + √21) / 2) (m := (-5 - √21) / 2) (C₁ := A) (C₂ := B) (by intro h; linarith) ?_ ((e x).1 ▸ hx) ((e z).1 ▸ hz)
    intro hC
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hC
    exact ht (by simp [(e t).1])

example := (prva_da_druga_ne _ _).1 ((nihanje _ _).2 ⟨1, 0, fun _ => ⟨rfl, rfl⟩⟩)

/-- Zaporedni ničli rešitve z ničlama α ± iβ sta natanko π/β narazen: če je x ničla, so vse ničle x + kπ/β.
pomozno -/
theorem razmik_nicel {α β C₁ C₂ x : ℝ} (hβ : 0 < β) (hC : (C₁, C₂) ≠ (0, 0)) (h : exp (α * x) * (C₁ * cos (β * x) + C₂ * sin (β * x)) = 0) (z : ℝ) :
    exp (α * z) * (C₁ * cos (β * z) + C₂ * sin (β * z)) = 0 ↔ ∃ k : ℤ, z = x + k * (π / β) := by
  have h1 := (mul_eq_zero.1 h).resolve_left (exp_pos _).ne'
  have c1 := sin_sq_add_cos_sq (β * x)
  have hr : C₁ * sin (β * x) - C₂ * cos (β * x) ≠ 0 := fun h2 => hC (Prod.ext
    (by linear_combination cos (β * x) * h1 + sin (β * x) * h2 - C₁ * c1) (by linear_combination sin (β * x) * h1 - cos (β * x) * h2 - C₂ * c1))
  have e : C₁ * cos (β * z) + C₂ * sin (β * z) = -(C₁ * sin (β * x) - C₂ * cos (β * x)) * sin (β * (z - x)) := by
    rw [show β * (z - x) = β * z - β * x by ring, sin_sub]
    linear_combination (cos (β * z) * cos (β * x) + sin (β * z) * sin (β * x)) * h1 - (C₁ * cos (β * z) + C₂ * sin (β * z)) * c1
  rw [mul_eq_zero, or_iff_right (exp_pos _).ne', e, mul_eq_zero, or_iff_right (neg_ne_zero.2 hr), sin_eq_zero_iff]
  refine exists_congr fun k => ⟨fun hk => ?_, fun hk => ?_⟩
  · have : z - x = k * π / β := by rw [eq_div_iff hβ.ne', hk]; ring
    rw [← mul_div_assoc]; linarith
  · rw [hk]; field_simp; ring

example := (razmik_nicel (α := -2) (β := 3) (C₁ := 0) (C₂ := 1) (x := 0) three_pos (by simp) (by simp) (π / 3)).2 ⟨1, by simp⟩

/-- Diskriminanti 1 − 20 < 0 in 25 − 4 > 0; prve rešitve so dušena nihanja, druge vsote dveh padajočih eksponentnih funkcij. Prve sekajo os poljubno daleč, druge (neničelne) največ enkrat.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#nihanje-diskriminanta
besedilo: »Prva da: $D = 1 - 20 < 0$, ničli sta kompleksni, rešitve so dušena nihanja. Druga ne: $D = 25 - 4 > 0$, ničli sta realni, rešitve so vsote dveh eksponentnih funkcij.« -/
theorem nihanje_diskriminanta : (1 : ℝ) ^ 2 - 4 * 5 = 1 - 20 ∧ (1 : ℝ) - 20 < 0 ∧ (5 : ℝ) ^ 2 - 4 * 1 = 25 - 4 ∧ (25 : ℝ) - 4 > 0 ∧
    (∀ l : ℝ, l ^ 2 + 1 * l + 5 ≠ 0) ∧
    (∀ y y₁ : ℝ → ℝ, R 1 5 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x,
      y x = exp (-1 / 2 * x) * (C₁ * cos (√19 / 2 * x) + C₂ * sin (√19 / 2 * x)) ∧
      y₁ x = exp (-1 / 2 * x) * ((-1 / 2 * C₁ + √19 / 2 * C₂) * cos (√19 / 2 * x) + (-1 / 2 * C₂ - √19 / 2 * C₁) * sin (√19 / 2 * x))) ∧
    (∃ l m : ℝ, l < 0 ∧ m < 0 ∧ l ≠ m ∧ l ^ 2 + 5 * l + 1 = 0 ∧ m ^ 2 + 5 * m + 1 = 0 ∧
      ∀ y y₁ : ℝ → ℝ, R 5 1 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (l * x) + C₂ * exp (m * x) ∧
        y₁ x = C₁ * (l * exp (l * x)) + C₂ * (m * exp (m * x))) ∧
    ∀ y y₁ : ℝ → ℝ, (R 1 5 (fun _ => 0) y y₁ → ∀ N : ℝ, ∃ x > N, y x = 0) ∧
      (R 5 1 (fun _ => 0) y y₁ → (∃ t, y t ≠ 0) → ∀ x z, y x = 0 → y z = 0 → x = z) := by
  have h : √21 ^ 2 = 21 := sq_sqrt (by norm_num)
  have h0 : 0 < √21 := by positivity
  have h1 : (-5 + √21) / 2 ≠ (-5 - √21) / 2 := by intro h; linarith
  have h2 : ((-5 + √21) / 2) ^ 2 + 5 * ((-5 + √21) / 2) + 1 = 0 := by linear_combination h / 4
  have h3 : ((-5 - √21) / 2) ^ 2 + 5 * ((-5 - √21) / 2) + 1 = 0 := by linear_combination h / 4
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun l => by nlinarith [sq_nonneg (l + 1 / 2)], nihanje,
    ⟨(-5 + √21) / 2, (-5 - √21) / 2, by nlinarith, by linarith, h1, h2, h3, s_realni h2 h3 h1⟩, prva_da_druga_ne⟩

example := (nihanje_diskriminanta.2.2.2.2.2.2.2 _ _).1 ((nihanje _ _).2 ⟨1, 0, fun _ => ⟨rfl, rfl⟩⟩)

/-- Zgradba nehomogene enačbe: razlika dveh rešitev reši homogeno, vsota y_h + y_p nehomogeno.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#nehomogena
besedilo: »za vsako rešitev $y$ nehomogene enačbe je $L[y - y_p] = f - f = 0$, torej je $y - y_p$ rešitev homogene enačbe, $y - y_p = C_1y_1 + C_2y_2$. Obratno je $L[y_h + y_p] = 0 + f = f$« -/
theorem nehomogena {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q f : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ w w₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) (hw : Res2 p q f I w w₁)
    {x₀ : ℝ} (h0 : x₀ ∈ I) (hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0) :
    (∀ y y₁, Res2 p q f I y y₁ → Res2 p q (fun _ => 0) I (fun x => y x - w x) (fun x => y₁ x - w₁ x) ∧
      ∃ C₁ C₂, ∀ x ∈ I, y x - w x = C₁ * u x + C₂ * v x) ∧
    ∀ z z₁, Res2 p q (fun _ => 0) I z z₁ → Res2 p q f I (fun x => z x + w x) (fun x => z₁ x + w₁ x) := by
  refine ⟨fun y y₁ hy => ⟨fun x hx => ⟨(hy x hx).1.sub (hw x hx).1, ((hy x hx).2.sub (hw x hx).2).congr_deriv (by ring)⟩, ?_⟩,
    fun z z₁ hz x hx => ⟨(hz x hx).1.add (hw x hx).1, ((hz x hx).2.add (hw x hx).2).congr_deriv (by ring)⟩⟩
  obtain ⟨A, B, h⟩ := zg hI hc hp hq hu hv hw h0 hW hy
  exact ⟨A, B, fun x hx => by rw [(h x hx).1]; ring⟩

example := (nehomogena isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (mem_univ 0) (by norm_num)).2 _ _
  (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))

/-- Superpozicija desnih strani.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#vsota-desnih
besedilo: »Če je desna stran vsota, na primer $f = f_1 + f_2$, poiščemo partikularni rešitvi za vsak del posebej in ju seštejemo (superpozicija).« -/
theorem vsota_desnih {p q f g : ℝ → ℝ} {I : Set ℝ} {y y₁ z z₁ : ℝ → ℝ} (hy : Res2 p q f I y y₁) (hz : Res2 p q g I z z₁) :
    Res2 p q (fun x => f x + g x) I (fun x => y x + z x) (fun x => y₁ x + z₁ x) := by simpa using lk hy hz 1 1

example := vsota_desnih (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))

/-- y'' − 4y = e^(2x) + e^(3x): nastavek Axe^(2x) + Be^(3x) uspe (A = 1/4, B = 1/5), Ae^(2x) pa reši homogeno enačbo.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#premisli-nastavek
besedilo: »Ničli sta $\pm 2$. Za $e^{2x}$ je $\mu = 2$ enojna ničla, $k = 1$, nastavek $Axe^{2x}$; za $e^{3x}$ je $k = 0$, nastavek $Be^{3x}$. Skupaj $y_p = Axe^{2x} + Be^{3x}$.« -/
theorem premisli_nastavek : (∀ l : ℝ, l ^ 2 - 4 = 0 ↔ l = 2 ∨ l = -2) ∧
    R 0 (-4) (fun x => exp (2 * x) + exp (3 * x)) (fun x => 1 / 4 * x * exp (2 * x) + 1 / 5 * exp (3 * x))
      (fun x => (1 / 4 + 1 / 2 * x) * exp (2 * x) + 3 / 5 * exp (3 * x)) ∧
    ∀ A : ℝ, R 0 (-4) (fun _ => 0) (fun x => A * exp (2 * x)) (fun x => A * (2 * exp (2 * x))) := by
  refine ⟨fun l => ?_, fun x _ => ⟨?_, ?_⟩, fun A x _ => ⟨(hexp 2 x).const_mul A, (((hexp 2 x).const_mul 2).const_mul A).congr_deriv (by ring)⟩⟩
  · rw [show l ^ 2 - 4 = (l - 2) * (l + 2) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · exact ((((hasDerivAt_id' x).const_mul (1 / 4)).mul (hexp 2 x)).add ((hexp 3 x).const_mul (1 / 5))).congr_deriv (by ring)
  · exact (((((hasDerivAt_id' x).const_mul (1 / 2)).const_add (1 / 4)).mul (hexp 2 x)).add ((hexp 3 x).const_mul (3 / 5))).congr_deriv (by ring)

/-- Podkritično dušenje b² < 4mk: x = e^(−δt)(C₁cos ωt + C₂ sin ωt), δ = b/(2m), ω = √(ω₀² − δ²).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#podkriticno
besedilo: »**podkritično dušenje** ($b^2 < 4mk$): kompleksni ničli, dušeno nihanje $x = e^{-\delta t}(C_1\cos\omega t + C_2\sin\omega t)$ z $\delta = \frac{b}{2m}$ in $\omega = \sqrt{\omega_0^2 - \delta^2}$« -/
theorem podkriticno {m b k : ℝ} (hm : 0 < m) (h : b ^ 2 < 4 * m * k) (x x₁ : ℝ → ℝ) :
    0 < k / m - (b / (2 * m)) ^ 2 ∧ (R (b / m) (k / m) (fun _ => 0) x x₁ ↔
      ∃ C₁ C₂, ∀ t, x t = exp (-(b / (2 * m)) * t) * (C₁ * cos (√(k / m - (b / (2 * m)) ^ 2) * t) + C₂ * sin (√(k / m - (b / (2 * m)) ^ 2) * t)) ∧
        x₁ t = exp (-(b / (2 * m)) * t) * ((-(b / (2 * m)) * C₁ + √(k / m - (b / (2 * m)) ^ 2) * C₂) * cos (√(k / m - (b / (2 * m)) ^ 2) * t) +
          (-(b / (2 * m)) * C₂ - √(k / m - (b / (2 * m)) ^ 2) * C₁) * sin (√(k / m - (b / (2 * m)) ^ 2) * t))) := by
  have h0 : 0 < k / m - (b / (2 * m)) ^ 2 := by
    rw [show k / m - (b / (2 * m)) ^ 2 = (4 * m * k - b ^ 2) / (4 * m ^ 2) by field_simp; ring]
    exact div_pos (by linarith) (by positivity)
  refine ⟨h0, s_kompl (by field_simp) (by rw [sq_sqrt h0.le]; ring) (sqrt_pos.2 h0).ne' x x₁⟩

example := podkriticno (m := 1) (b := 0) (k := 1) one_pos (by norm_num) (fun _ => 0) (fun _ => 0)

/-- Nadkritično dušenje: pri b² > 4mk (m, b, k > 0) sta ničli realni, različni in negativni.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#nadkriticno
besedilo: »**nadkritično dušenje** ($b^2 > 4mk$): dve negativni realni ničli« -/
theorem nadkriticno {m b k : ℝ} (hm : 0 < m) (hb : 0 < b) (hk : 0 < k) (h : b ^ 2 > 4 * m * k) :
    ∃ l₁ l₂ : ℝ, l₁ < l₂ ∧ l₂ < 0 ∧ ∀ l, m * l ^ 2 + b * l + k = 0 ↔ l = l₁ ∨ l = l₂ := by
  have h0 : 0 < b ^ 2 - 4 * m * k := by linarith
  have hs := sq_sqrt h0.le
  have hp := sqrt_pos.2 h0
  have hlt : √(b ^ 2 - 4 * m * k) < b := by
    rw [sqrt_lt' hb]; have := mul_pos hm hk; linarith
  refine ⟨(-b - √(b ^ 2 - 4 * m * k)) / (2 * m), (-b + √(b ^ 2 - 4 * m * k)) / (2 * m), by gcongr; linarith,
    div_neg_of_neg_of_pos (by linarith) (by positivity), fun l => ?_⟩
  generalize √(b ^ 2 - 4 * m * k) = s at *
  have e : 4 * m * (m * l ^ 2 + b * l + k) = (2 * m * l + b + s) * (2 * m * l + b - s) := by linear_combination hs
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor
  · intro h1
    rw [h1, mul_zero] at e
    rcases mul_eq_zero.1 e.symm with h2 | h2
    · left; linarith
    · right; linarith
  · intro h1
    have : (2 * m * l + b + s) * (2 * m * l + b - s) = 0 := by
      rcases h1 with h1 | h1
      · rw [show 2 * m * l + b + s = 0 by linarith, zero_mul]
      · rw [show 2 * m * l + b - s = 0 by linarith, mul_zero]
    rw [this] at e
    exact (mul_eq_zero.1 e).resolve_left (by positivity)

example := nadkriticno (m := 1) (b := 3) (k := 1) one_pos three_pos one_pos (by norm_num)

/-! ## Primer 1 -/

/-- Rešitev primera 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-odgovor
besedilo: »Odgovor: $y = 3e^{2x} - 2e^{3x}$.« -/
theorem p1_odgovor (y y₁ : ℝ → ℝ) : (R (-5) 6 (fun _ => 0) y y₁ ∧ y 0 = 1 ∧ y₁ 0 = 0) ↔
    y = (fun x => 3 * exp (2 * x) - 2 * exp (3 * x)) ∧ y₁ = fun x => 6 * exp (2 * x) - 6 * exp (3 * x) :=
  ivp (fun x _ => ⟨(((hexp 2 x).const_mul 3).sub ((hexp 3 x).const_mul 2)).congr_deriv (by simp only [Pi.sub_apply]; ring),
    (((hexp 2 x).const_mul 6).sub ((hexp 3 x).const_mul 6)).congr_deriv (by simp only [Pi.sub_apply]; ring)⟩) (by norm_num) (by norm_num) y y₁

/-- Karakteristična formula.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-formula
besedilo: »pri realnih $\lambda_1 \neq \lambda_2$ je $y = C_1 e^{\lambda_1 x} + C_2 e^{\lambda_2 x}$.« -/
theorem p1_formula {a b l m : ℝ} (h1 : l ^ 2 + a * l + b = 0) (h2 : m ^ 2 + a * m + b = 0) (h : l ≠ m) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (l * x) + C₂ * exp (m * x) ∧
      y₁ x = C₁ * (l * exp (l * x)) + C₂ * (m * exp (m * x)) := s_realni h1 h2 h y y₁

example := p1_formula (a := 0) (b := -1) (l := 1) (m := -1) (by norm_num) (by norm_num) (by norm_num) (fun _ => 0) (fun _ => 0)

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-korak1
besedilo: »Karakteristična enačba: $\lambda^2 - 5\lambda + 6 = 0$, $(\lambda - 2)(\lambda - 3) = 0$, ničli $\lambda_1 = 2$, $\lambda_2 = 3$.« -/
theorem p1_korak1 (l : ℝ) : l ^ 2 - 5 * l + 6 = (l - 2) * (l - 3) ∧ ((l - 2) * (l - 3) = 0 ↔ l = 2 ∨ l = 3) :=
  ⟨by ring, by rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]⟩

/-- Korak 2: splošna rešitev z odvodom.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-korak2
besedilo: »Splošna rešitev: $y = C_1 e^{2x} + C_2 e^{3x}$, odvod $y' = 2C_1 e^{2x} + 3C_2 e^{3x}$.« -/
theorem p1_korak2 (y y₁ : ℝ → ℝ) : R (-5) 6 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (2 * x) + C₂ * exp (3 * x) ∧
    y₁ x = C₁ * (2 * exp (2 * x)) + C₂ * (3 * exp (3 * x)) := s_realni (by norm_num) (by norm_num) (by norm_num) y y₁

/-- Korak 3: začetna pogoja.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-korak3
besedilo: »Začetna pogoja: $y(0) = C_1 + C_2 = 1$ in $y'(0) = 2C_1 + 3C_2 = 0$.« -/
theorem p1_korak3 (C₁ C₂ : ℝ) : C₁ * exp (2 * 0) + C₂ * exp (3 * 0) = C₁ + C₂ ∧ C₁ * (2 * exp (2 * 0)) + C₂ * (3 * exp (3 * 0)) = 2 * C₁ + 3 * C₂ := by
  exact ⟨by simp, by simp; ring⟩

/-- Korak 4: C₂ = −2, C₁ = 3.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-korak4
besedilo: »Iz prve $C_1 = 1 - C_2$, vstavimo: $2 - 2C_2 + 3C_2 = 0$, $C_2 = -2$, $C_1 = 3$.« -/
theorem p1_korak4 (C₁ C₂ : ℝ) : (C₁ + C₂ = 1 ↔ C₁ = 1 - C₂) ∧ 2 * (1 - C₂) + 3 * C₂ = 2 - 2 * C₂ + 3 * C₂ ∧
    (2 - 2 * C₂ + 3 * C₂ = 0 ↔ C₂ = -2) ∧ (C₁ + C₂ = 1 ∧ 2 * C₁ + 3 * C₂ = 0 ↔ C₁ = 3 ∧ C₂ = -2) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring, ⟨fun h => by linarith, fun h => by linarith⟩,
    by constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith⟩

/-! ## Primer 2: dušeno nihanje -/

/-- Korak 2: ničli −2 ± 3i.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak2
besedilo: »Karakteristična enačba: $\lambda^2 + 4\lambda + 13 = 0$, $D = 16 - 52 = -36$, $\lambda = \frac{-4 \pm 6i}{2} = -2 \pm 3i$.« -/
theorem p2_korak2 (l : ℂ) : (4 : ℝ) ^ 2 - 4 * 13 = 16 - 52 ∧ (16 : ℝ) - 52 = -36 ∧ (-4 + 6 * Complex.I) / 2 = -2 + 3 * Complex.I ∧
    (-4 - 6 * Complex.I) / 2 = -2 - 3 * Complex.I ∧ (l ^ 2 + 4 * l + 13 = 0 ↔ l = -2 + 3 * Complex.I ∨ l = -2 - 3 * Complex.I) := by
  refine ⟨by norm_num, by norm_num, by ring, by ring, ?_⟩
  have h : l ^ 2 + 4 * l + 13 = (l - (-2 + 3 * Complex.I)) * (l - (-2 - 3 * Complex.I)) := by linear_combination (9 : ℂ) * Complex.I_sq
  rw [h, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Korak 3: splošna rešitev, dušenje je podkritično.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak3
besedilo: »Splošna rešitev: $x = e^{-2t}(C_1\cos 3t + C_2\sin 3t)$; dušenje je podkritično.« -/
theorem p2_korak3 (x x₁ : ℝ → ℝ) : (R 4 13 (fun _ => 0) x x₁ ↔ ∃ C₁ C₂, ∀ t, x t = exp (-2 * t) * (C₁ * cos (3 * t) + C₂ * sin (3 * t)) ∧
    x₁ t = exp (-2 * t) * ((-2 * C₁ + 3 * C₂) * cos (3 * t) + (-2 * C₂ - 3 * C₁) * sin (3 * t))) ∧ (4 : ℝ) ^ 2 < 4 * 1 * 13 :=
  ⟨s_kompl (by norm_num) (by norm_num) (by norm_num) x x₁, by norm_num⟩

/-- Korak 5: odvod in konstanta C₂ = 0,01.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak5
besedilo: »Odvod: $\dot x = e^{-2t}\big((-2C_1 + 3C_2)\cos 3t + (-2C_2 - 3C_1)\sin 3t\big)$, torej $\dot x(0) = -2C_1 + 3C_2 = -0{,}01$; $3C_2 = -0{,}01 + 0{,}04 = 0{,}03$; $C_2 = 0{,}01$.« -/
theorem p2_korak5 (C₁ C₂ t : ℝ) : HasDerivAt (fun t => exp (-2 * t) * (C₁ * cos (3 * t) + C₂ * sin (3 * t)))
      (exp (-2 * t) * ((-2 * C₁ + 3 * C₂) * cos (3 * t) + (-2 * C₂ - 3 * C₁) * sin (3 * t))) t ∧
    exp (-2 * 0) * ((-2 * C₁ + 3 * C₂) * cos (3 * 0) + (-2 * C₂ - 3 * C₁) * sin (3 * 0)) = -2 * C₁ + 3 * C₂ ∧
    (-2 * 0.02 + 3 * C₂ = -0.01 ↔ 3 * C₂ = -0.01 + 0.04) ∧ (-0.01 : ℝ) + 0.04 = 0.03 ∧ (3 * C₂ = 0.03 ↔ C₂ = 0.01) := by
  refine ⟨((hexp (-2) t).mul (((hcos 3 t).const_mul C₁).add ((hsin 3 t).const_mul C₂))).congr_deriv (by simp only [Pi.add_apply]; ring), by simp, ?_, by norm_num, ?_⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

/-- Korak 6: T = 2π/3 ≈ 2,09.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak6
besedilo: »Nihajni čas: $T = \frac{2\pi}{3\,\mathrm{s^{-1}}} = 2{,}09\,\mathrm{s}$.« -/
theorem p2_korak6 : |2 * π / 3 - 2.09| < 0.005 ∧ ∀ t, cos (3 * (t + 2 * π / 3)) = cos (3 * t) := by
  refine ⟨meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), fun t => ?_⟩
  rw [show 3 * (t + 2 * π / 3) = 3 * t + 2 * π by ring, cos_add_two_pi]

/-- Odgovor primera 2: enolična rešitev začetnega problema.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-odgovor
besedilo: »$x(t) = e^{-2t}\big(0{,}02\cos 3t + 0{,}01\sin 3t\big)\,\mathrm{m}$« -/
theorem p2_odgovor (x x₁ : ℝ → ℝ) : (R 4 13 (fun _ => 0) x x₁ ∧ x 0 = 0.02 ∧ x₁ 0 = -0.01) ↔
    x = (fun t => exp (-2 * t) * (0.02 * cos (3 * t) + 0.01 * sin (3 * t))) ∧
      x₁ = fun t => exp (-2 * t) * ((-2 * 0.02 + 3 * 0.01) * cos (3 * t) + (-2 * 0.01 - 3 * 0.02) * sin (3 * t)) :=
  ivp ((p2_korak3 _ _).1.2 ⟨0.02, 0.01, fun _ => ⟨rfl, rfl⟩⟩) (by simp) (by simp; norm_num) x x₁

/-! ## Primer 3: resonanca -/

/-- Partikularna rešitev y_p = x − 2x cos 2x.
pomozno -/
theorem p3_p : R 0 4 (fun x => 8 * sin (2 * x) + 4 * x) (fun x => x - 2 * x * cos (2 * x))
    (fun x => 1 - 2 * cos (2 * x) + 4 * x * sin (2 * x)) := fun x _ =>
  ⟨((hasDerivAt_id' x).sub (((hasDerivAt_id' x).const_mul 2).mul (hcos 2 x))).congr_deriv (by ring),
    ((((hcos 2 x).const_mul 2).const_sub 1).add (((hasDerivAt_id' x).const_mul 4).mul (hsin 2 x))).congr_deriv (by ring)⟩

/-- Odvoda funkcije ½ sin 2x + x − 2x cos 2x.
pomozno -/
theorem p3_z : R 0 4 (fun x => 8 * sin (2 * x) + 4 * x) (fun x => 1 / 2 * sin (2 * x) + x - 2 * x * cos (2 * x))
    (fun x => cos (2 * x) + 1 - 2 * cos (2 * x) + 4 * x * sin (2 * x)) := fun x hx =>
  ⟨((((hsin 2 x).const_mul (1 / 2)).add (hasDerivAt_id' x)).sub (((hasDerivAt_id' x).const_mul 2).mul (hcos 2 x))).congr_deriv (by ring),
    ((((hcos 2 x).add_const 1).sub ((hcos 2 x).const_mul 2)).add (((hasDerivAt_id' x).const_mul 4).mul (hsin 2 x))).congr_deriv (by ring)⟩

/-- Korak 1: homogena rešitev.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak1
besedilo: »Karakteristična enačba: $\lambda^2 + 4 = 0$, ničli $\pm 2i$. Homogena rešitev: $y_h = C_1\cos 2x + C_2\sin 2x$.« -/
theorem p3_korak1 (y y₁ : ℝ → ℝ) : (∀ l : ℂ, l ^ 2 + 4 = 0 ↔ l = 2 * Complex.I ∨ l = -(2 * Complex.I)) ∧
    (R 0 4 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * cos (2 * x) + C₂ * sin (2 * x) ∧ y₁ x = 2 * C₂ * cos (2 * x) + -(2 * C₁) * sin (2 * x)) := by
  constructor
  · intro l
    have h : l ^ 2 + 4 = (l - 2 * Complex.I) * (l + 2 * Complex.I) := by linear_combination (4 : ℂ) * Complex.I_sq
    rw [h, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · have := (harmonicno (w := 2) two_ne_zero y y₁).2
    norm_num at this ⊢; exact this

/-- Korak 3: nastavek Ax + B za desno stran 4x.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak3
besedilo: »Za $4x$: število $0$ ni ničla, $k = 0$, nastavek $y_{p1} = Ax + B$. Vstavimo: $4Ax + 4B = 4x$, torej $A = 1$, $B = 0$ in $y_{p1} = x$.« -/
theorem p3_korak3 (A B : ℝ) : ((0 : ℝ) ^ 2 + 4 ≠ 0) ∧ ((∀ x : ℝ, 4 * (A * x + B) = 4 * x) ↔ A = 1 ∧ B = 0) ∧ R 0 4 (fun x => 4 * x) (fun x => x) (fun _ => 1) := by
  refine ⟨by norm_num, ⟨fun h => ?_, by rintro ⟨rfl, rfl⟩ x; ring⟩, fun x _ => ⟨hasDerivAt_id' x, (hasDerivAt_const x (1 : ℝ)).congr_deriv (by ring)⟩⟩
  have a := h 0
  have b := h 1
  constructor <;> linarith

/-- Korak 5: odvoda nastavka.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak5
besedilo: »Odvoda: $y_{p2}' = (P + 2Qx)\cos 2x + (Q - 2Px)\sin 2x$, $y_{p2}'' = (4Q - 4Px)\cos 2x + (-4P - 4Qx)\sin 2x$.« -/
theorem p3_korak5 (P Q x : ℝ) : HasDerivAt (fun x => x * (P * cos (2 * x) + Q * sin (2 * x)))
      ((P + 2 * Q * x) * cos (2 * x) + (Q - 2 * P * x) * sin (2 * x)) x ∧
    HasDerivAt (fun x => (P + 2 * Q * x) * cos (2 * x) + (Q - 2 * P * x) * sin (2 * x))
      ((4 * Q - 4 * P * x) * cos (2 * x) + (-4 * P - 4 * Q * x) * sin (2 * x)) x :=
  ⟨((hasDerivAt_id' x).mul (((hcos 2 x).const_mul P).add ((hsin 2 x).const_mul Q))).congr_deriv (by simp only [Pi.add_apply]; ring),
    (((((hasDerivAt_id' x).const_mul (2 * Q)).const_add P).mul (hcos 2 x)).add
      ((((hasDerivAt_id' x).const_mul (2 * P)).const_sub Q).mul (hsin 2 x))).congr_deriv (by ring)⟩

/-- Korak 6: členi z x se odštejejo.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak6
besedilo: »Vstavimo: $y_{p2}'' + 4y_{p2} = 4Q\cos 2x - 4P\sin 2x$; členi z $x$ se odštejejo, kot morajo pri resonanci.« -/
theorem p3_korak6 (P Q x : ℝ) : ((4 * Q - 4 * P * x) * cos (2 * x) + (-4 * P - 4 * Q * x) * sin (2 * x)) + 4 * (x * (P * cos (2 * x) + Q * sin (2 * x))) =
    4 * Q * cos (2 * x) - 4 * P * sin (2 * x) := by ring

/-- Korak 7: P = −2, Q = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak7
besedilo: »Primerjamo z $8\sin 2x$: $4Q = 0$ in $-4P = 8$, torej $Q = 0$, $P = -2$ in $y_{p2} = -2x\cos 2x$.« -/
theorem p3_korak7 (P Q : ℝ) : (∀ x : ℝ, 4 * Q * cos (2 * x) - 4 * P * sin (2 * x) = 8 * sin (2 * x)) ↔ (4 * Q = 0 ∧ -4 * P = 8) ∧ Q = 0 ∧ P = -2 := by
  constructor
  · intro h
    have a := h 0
    have b := h (π / 4)
    rw [show 2 * (π / 4) = π / 2 by ring] at b
    simp at a b
    refine ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  · rintro ⟨-, rfl, rfl⟩ x; ring

/-- Korak 8: splošna rešitev.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak8
besedilo: »Splošna rešitev: $y = C_1\cos 2x + C_2\sin 2x + x - 2x\cos 2x$.« -/
theorem p3_korak8 (y y₁ : ℝ → ℝ) : R 0 4 (fun x => 8 * sin (2 * x) + 4 * x) y y₁ ↔ ∃ C₁ C₂, ∀ x,
    y x = C₁ * cos (2 * x) + C₂ * sin (2 * x) + (x - 2 * x * cos (2 * x)) ∧
      y₁ x = C₁ * (-2 * sin (2 * x)) + C₂ * (2 * cos (2 * x)) + (1 - 2 * cos (2 * x) + 4 * x * sin (2 * x)) :=
  zgk (u := fun x => cos (2 * x)) (v := fun x => sin (2 * x))
    (fun x _ => ⟨hcos 2 x, ((hsin 2 x).const_mul (-2)).congr_deriv (by ring)⟩)
    (fun x _ => ⟨hsin 2 x, ((hcos 2 x).const_mul 2).congr_deriv (by ring)⟩) p3_p (by simp) y y₁

/-- Korak 9: C₁ = 0, C₂ = 1/2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak9
besedilo: »Pogoja: $y(0) = C_1 = 0$. Odvod $y' = -2C_1\sin 2x + 2C_2\cos 2x + 1 - 2\cos 2x + 4x\sin 2x$, torej $y'(0) = 2C_2 + 1 - 2 = 0$ in $C_2 = \frac12$.« -/
theorem p3_korak9 (C₁ C₂ : ℝ) : C₁ * cos (2 * 0) + C₂ * sin (2 * 0) + (0 - 2 * 0 * cos (2 * 0)) = C₁ ∧
    (∀ x, HasDerivAt (fun x => C₁ * cos (2 * x) + C₂ * sin (2 * x) + x - 2 * x * cos (2 * x))
      (-2 * C₁ * sin (2 * x) + 2 * C₂ * cos (2 * x) + 1 - 2 * cos (2 * x) + 4 * x * sin (2 * x)) x) ∧
    -2 * C₁ * sin (2 * 0) + 2 * C₂ * cos (2 * 0) + 1 - 2 * cos (2 * 0) + 4 * 0 * sin (2 * 0) = 2 * C₂ + 1 - 2 ∧ (2 * C₂ + 1 - 2 = 0 ↔ C₂ = 1 / 2) := by
  refine ⟨by simp, fun x => ?_, by simp, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  exact (((((hcos 2 x).const_mul C₁).add ((hsin 2 x).const_mul C₂)).add (hasDerivAt_id' x)).sub (((hasDerivAt_id' x).const_mul 2).mul (hcos 2 x))).congr_deriv (by ring)

/-- Vrednosti rešitve v točkah nπ.
pomozno -/
theorem p3_tocke (n : ℕ) : sin (2 * (n * π)) = 0 ∧ cos (2 * (n * π)) = 1 ∧
    1 / 2 * sin (2 * (n * π)) + n * π - 2 * (n * π) * cos (2 * (n * π)) = -(n * π) := by
  have a : sin (2 * (n * π)) = 0 := by rw [show 2 * (n * π) = ((2 * n : ℕ) : ℝ) * π by push_cast; ring]; exact sin_nat_mul_pi _
  have b : cos (2 * (n * π)) = 1 := by rw [show 2 * (n * π) = n * (2 * π) by ring]; exact cos_nat_mul_two_pi n
  exact ⟨a, b, by rw [a, b]; ring⟩

/-- Korak 10: y(nπ) = −nπ → −∞, rešitev ni omejena.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-korak10
besedilo: »Omejenost: v točkah $x_n = n\pi$ je $\sin 2x_n = 0$, $\cos 2x_n = 1$, torej $y(n\pi) = n\pi - 2n\pi = -n\pi \to -\infty$. Rešitev ni omejena« -/
theorem p3_korak10 : (∀ n : ℕ, sin (2 * (n * π)) = 0 ∧ cos (2 * (n * π)) = 1 ∧
      1 / 2 * sin (2 * (n * π)) + n * π - 2 * (n * π) * cos (2 * (n * π)) = -(n * π)) ∧
    Tendsto (fun n : ℕ => -((n : ℝ) * π)) atTop atBot ∧
    ∀ M : ℝ, ∃ x ≥ 0, 1 / 2 * sin (2 * x) + x - 2 * x * cos (2 * x) < M := by
  have ht : Tendsto (fun n : ℕ => -((n : ℝ) * π)) atTop atBot :=
    tendsto_neg_atTop_atBot.comp (tendsto_natCast_atTop_atTop.atTop_mul_const pi_pos)
  refine ⟨p3_tocke, ht, fun M => ?_⟩
  obtain ⟨n, hn⟩ := (ht.eventually (eventually_lt_atBot M)).exists
  exact ⟨n * π, by positivity, by rw [(p3_tocke n).2.2]; exact hn⟩

/-- Odgovor primera 3.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p3-odgovor
besedilo: »$y = \frac12\sin 2x + x - 2x\cos 2x$; rešitev na $[0, \infty)$ ni omejena« -/
theorem p3_odgovor (y y₁ : ℝ → ℝ) (h : R 0 4 (fun x => 8 * sin (2 * x) + 4 * x) y y₁ ∧ y 0 = 0 ∧ y₁ 0 = 0) :
    (∀ x, y x = 1 / 2 * sin (2 * x) + x - 2 * x * cos (2 * x)) ∧ ¬ ∃ M, ∀ x ≥ 0, |y x| ≤ M := by
  have e := ((ivp p3_z (by simp) (by norm_num) y y₁).1 h).1
  refine ⟨fun x => congrFun e x, ?_⟩
  rintro ⟨M, hM⟩
  obtain ⟨x, hx, hl⟩ := p3_korak10.2.2 (-M)
  have := (abs_le.1 (hM x hx)).1
  rw [e] at this
  linarith

example := p3_odgovor _ _ ((ivp p3_z (by simp) (by norm_num) _ _).2 ⟨rfl, rfl⟩)

/-! ## Pogoste napake -/

/-- Dvojna ničla 2: splošna rešitev (C₁ + C₂x)e^(2x); en sam Ce^(2x) ne zadosti pogojema y(0) = 0, y'(0) = 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#napaka-dvojna
besedilo: »Pri $y'' - 4y' + 4y = 0$ je $\lambda = 2$ dvojna, splošna rešitev pa $(C_1 + C_2x)e^{2x}$. Ena sama eksponentna funkcija ne more zadostiti dvema poljubnima pogojema.« -/
theorem napaka_dvojna (y y₁ : ℝ → ℝ) : (R (-4) 4 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (2 * x) ∧
    y₁ x = (C₂ + 2 * (C₁ + C₂ * x)) * exp (2 * x)) ∧ ¬ ∃ C : ℝ, C * exp (2 * 0) = 0 ∧ C * (2 * exp (2 * 0)) = 1 := by
  refine ⟨s_dvojna (by norm_num) (by norm_num) y y₁, ?_⟩
  rintro ⟨C, h1, h2⟩
  simp at h1 h2
  rw [h1] at h2; norm_num at h2

/-- Resonanca: Be^(2x) da 0, Bxe^(2x) z B = 4 reši y'' − 3y' + 2y = 4e^(2x).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#napaka-resonanca
besedilo: »Pri $y'' - 3y' + 2y = 4e^{2x}$ (ničli $1$ in $2$) nastavek $Be^{2x}$ da $B(4 - 6 + 2)e^{2x} = 0$, kar nikoli ni $4e^{2x}$; pravilni nastavek $Bxe^{2x}$ da $B = 4$« -/
theorem napaka_resonanca : (∀ B x : ℝ, 4 * (B * exp (2 * x)) - 3 * (2 * (B * exp (2 * x))) + 2 * (B * exp (2 * x)) = B * (4 - 6 + 2) * exp (2 * x) ∧
      B * (4 - 6 + 2) * exp (2 * x) = 0 ∧ 4 * exp (2 * x) ≠ 0) ∧
    ∀ B : ℝ, R (-3) 2 (fun x => 4 * exp (2 * x)) (fun x => B * x * exp (2 * x)) (fun x => (B + 2 * B * x) * exp (2 * x)) ↔ B = 4 := by
  have h2 : ∀ B x : ℝ, HasDerivAt (fun x => (B + 2 * B * x) * exp (2 * x)) ((4 * B + 4 * B * x) * exp (2 * x)) x := fun B x =>
    ((((hasDerivAt_id' x).const_mul (2 * B)).const_add B).mul (hexp 2 x)).congr_deriv (by ring)
  refine ⟨fun B x => ⟨by ring, by ring, by positivity⟩, fun B => ⟨fun h => ?_, ?_⟩⟩
  · have := (h 0 (mem_univ _)).2.unique (h2 B 0)
    simp at this; linarith
  · rintro rfl x _
    exact ⟨(((hasDerivAt_id' x).const_mul 4).mul (hexp 2 x)).congr_deriv (by ring), (h2 4 x).congr_deriv (by ring)⟩

/-- Karakteristična enačba y'' + 2y' − 3y = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#napaka-predznaki
besedilo: »Enačba $y'' + 2y' - 3y = 0$ ima karakteristično enačbo $\lambda^2 + 2\lambda - 3 = 0$« -/
theorem napaka_predznaki (l : ℝ) : R 2 (-3) (fun _ => 0) (fun x => exp (l * x)) (fun x => l * exp (l * x)) ↔ l ^ 2 + 2 * l - 3 = 0 := by
  rw [(karakteristicna 2 (-3) l).2, sub_eq_add_neg]

/-- Povzetek: tri oblike splošne rešitve.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#povzetek-konstantni
besedilo: »Konstantni koeficienti: $\lambda^2 + a\lambda + b = 0$. Realni ničli: $C_1e^{\lambda_1x} + C_2e^{\lambda_2x}$; dvojna: $(C_1 + C_2x)e^{\lambda x}$; $\alpha \pm i\beta$: $e^{\alpha x}(C_1\cos\beta x + C_2\sin\beta x)$.« -/
theorem povzetek_konstantni (a b : ℝ) (y y₁ : ℝ → ℝ) :
    (∀ l m : ℝ, l ^ 2 + a * l + b = 0 → m ^ 2 + a * m + b = 0 → l ≠ m → (R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x,
      y x = C₁ * exp (l * x) + C₂ * exp (m * x) ∧ y₁ x = C₁ * (l * exp (l * x)) + C₂ * (m * exp (m * x)))) ∧
    (∀ l : ℝ, l ^ 2 + a * l + b = 0 → 2 * l + a = 0 → (R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x,
      y x = (C₁ + C₂ * x) * exp (l * x) ∧ y₁ x = (C₂ + l * (C₁ + C₂ * x)) * exp (l * x))) ∧
    ∀ α β : ℝ, a = -2 * α → b = α ^ 2 + β ^ 2 → β ≠ 0 → (R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x,
      y x = exp (α * x) * (C₁ * cos (β * x) + C₂ * sin (β * x)) ∧
      y₁ x = exp (α * x) * ((α * C₁ + β * C₂) * cos (β * x) + (α * C₂ - β * C₁) * sin (β * x))) :=
  ⟨fun _ _ h1 h2 h => s_realni h1 h2 h y y₁, fun _ h1 h2 => s_dvojna h1 h2 y y₁, fun _ _ h1 h2 h => s_kompl h1 h2 h y y₁⟩

example := (povzetek_konstantni 0 (-1) (fun _ => 0) (fun _ => 0)).1 1 (-1) (by norm_num) (by norm_num) (by norm_num)
example := (povzetek_konstantni 2 1 (fun _ => 0) (fun _ => 0)).2.1 (-1) (by norm_num) (by norm_num)
example := (povzetek_konstantni 0 1 (fun _ => 0) (fun _ => 0)).2.2 0 1 (by norm_num) (by norm_num) one_ne_zero

/-! ## Naloga 1 -/

/-- Rešitev naloge 1 za izpit.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-odgovor
besedilo: »Odgovor: $y = (x^3 + 2x - 2)e^x + 2$. Preizkus: $y(0) = -2 + 2 = 0$, $y'(0) = -2 + 2 = 0$.« -/
theorem n1_odgovor (y y₁ : ℝ → ℝ) : ((R (-2) 1 (fun x => 6 * x * exp (1 * x) + 2) y y₁ ∧ y 0 = 0 ∧ y₁ 0 = 0) ↔
    y = (fun x => (x ^ 3 + 2 * x - 2) * exp (1 * x) + 2) ∧ y₁ = fun x => (x ^ 3 + 3 * x ^ 2 + 2 * x) * exp (1 * x)) ∧
    (-2 : ℝ) + 2 = 0 := by
  have h3 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * x ^ 2) x := fun x => (hasDerivAt_pow 3 x).congr_deriv (by norm_num)
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num)
  refine ⟨ivp (fun x _ => ⟨?_, ?_⟩) (by norm_num) (by norm_num) y y₁, by norm_num⟩
  · exact (((((h3 x).add ((hasDerivAt_id' x).const_mul 2)).sub_const 2).mul (hexp 1 x)).add_const 2).congr_deriv (by simp only [Pi.add_apply]; ring)
  · exact ((((h3 x).add ((h2 x).const_mul 3)).add ((hasDerivAt_id' x).const_mul 2)).mul (hexp 1 x)).congr_deriv (by simp only [Pi.add_apply]; ring)

/-- Korak 4: za y = u e^x je y'' − 2y' + y = u'' e^x.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak4
besedilo: »Za $y = ue^x$ je $y' = (u' + u)e^x$, $y'' = (u'' + 2u' + u)e^x$, torej $y'' - 2y' + y = (u'' + 2u' + u - 2u' - 2u + u)e^x = u''e^x$.« -/
theorem n1_korak4 {u u₁ : ℝ → ℝ} {u₂ x : ℝ} (h1 : ∀ x, HasDerivAt u (u₁ x) x) (h2 : HasDerivAt u₁ u₂ x) :
    HasDerivAt (fun x => u x * exp (1 * x)) ((u₁ x + u x) * exp (1 * x)) x ∧
    HasDerivAt (fun x => (u₁ x + u x) * exp (1 * x)) ((u₂ + 2 * u₁ x + u x) * exp (1 * x)) x ∧
    (u₂ + 2 * u₁ x + u x) * exp (1 * x) - 2 * ((u₁ x + u x) * exp (1 * x)) + u x * exp (1 * x) =
      (u₂ + 2 * u₁ x + u x - 2 * u₁ x - 2 * u x + u x) * exp (1 * x) ∧
    (u₂ + 2 * u₁ x + u x - 2 * u₁ x - 2 * u x + u x) * exp (1 * x) = u₂ * exp (1 * x) :=
  ⟨((h1 x).mul (hexp 1 x)).congr_deriv (by ring), ((h2.add (h1 x)).mul (hexp 1 x)).congr_deriv (by simp only [Pi.add_apply]; ring), by ring, by ring⟩

example := n1_korak4 (u := fun _ => 0) (u₁ := fun _ => 0) (u₂ := 0) (x := 0) (fun x => hasDerivAt_const x _) (hasDerivAt_const _ _)

/-- Korak 5: 6Ax + 2B = 6x da A = 1, B = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak5
besedilo: »Pogoj $u'' = 6Ax + 2B = 6x$ da $A = 1$, $B = 0$, torej $y_{p2} = x^3e^x$.« -/
theorem n1_korak5 (A B : ℝ) : (∀ x, HasDerivAt (fun x => 3 * A * x ^ 2 + 2 * B * x) (6 * A * x + 2 * B) x) ∧
    ((∀ x : ℝ, 6 * A * x + 2 * B = 6 * x) ↔ A = 1 ∧ B = 0) := by
  refine ⟨fun x => (((hasDerivAt_pow 2 x).const_mul (3 * A)).add ((hasDerivAt_id' x).const_mul (2 * B))).congr_deriv (by norm_num; ring),
    fun h => ?_, by rintro ⟨rfl, rfl⟩ x; ring⟩
  have a := h 0
  have b := h 1
  constructor <;> linarith

/-- Korak 6: splošna rešitev y = (C₁ + C₂x + x³)e^x + 2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak6
besedilo: »Splošna rešitev: $y = (C_1 + C_2x + x^3)e^x + 2$.« -/
theorem n1_korak6 (y y₁ : ℝ → ℝ) : R (-2) 1 (fun x => 6 * x * exp (1 * x) + 2) y y₁ ↔
    ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x + x ^ 3) * exp (1 * x) + 2 ∧ y₁ x = (C₁ + C₂ + C₂ * x + 3 * x ^ 2 + x ^ 3) * exp (1 * x) := by
  have h3 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * x ^ 2) x := fun x => (hasDerivAt_pow 3 x).congr_deriv (by norm_num)
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num)
  have hp : R (-2) 1 (fun x => 6 * x * exp (1 * x) + 2) (fun x => x ^ 3 * exp (1 * x) + 2) (fun x => (3 * x ^ 2 + x ^ 3) * exp (1 * x)) := fun x _ =>
    ⟨(((h3 x).mul (hexp 1 x)).add_const 2).congr_deriv (by ring), ((((h2 x).const_mul 3).add (h3 x)).mul (hexp 1 x)).congr_deriv (by simp only [Pi.add_apply]; ring)⟩
  rw [zgk (r_exp (l := 1) (by norm_num)) (r_xexp (l := 1) (by norm_num) (by norm_num)) hp (by simp) y y₁]
  refine exists_congr fun A => exists_congr fun B => forall_congr' fun x => ?_
  rw [show A * exp (1 * x) + B * (x * exp (1 * x)) + (x ^ 3 * exp (1 * x) + 2) = (A + B * x + x ^ 3) * exp (1 * x) + 2 by ring,
    show A * (1 * exp (1 * x)) + B * ((1 + 1 * x) * exp (1 * x)) + (3 * x ^ 2 + x ^ 3) * exp (1 * x) = (A + B + B * x + 3 * x ^ 2 + x ^ 3) * exp (1 * x) by ring]

/-! ## Naloga 3 in Korak za korakom -/

/-- W(x, x²) = x².
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-korak4
besedilo: »Za $y_1 = x$, $y_2 = x^2$: $W = x \cdot 2x - 1 \cdot x^2 = x^2$.« -/
theorem n3_korak4 (x : ℝ) : HasDerivAt (fun x : ℝ => x) 1 x ∧ HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x ∧ x * (2 * x) - 1 * x ^ 2 = x ^ 2 :=
  ⟨hasDerivAt_id' x, (hasDerivAt_pow 2 x).congr_deriv (by norm_num), by ring⟩

/-- x in x² nista obe rešitvi enačbe z zveznima p, q na (−1, 1).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-korak5
besedilo: »$W(0) = 0$, $W\big(\frac12\big) = \frac14 \neq 0$. To nasprotuje Abelovi formuli, zato $x$ in $x^2$ ne moreta biti obe rešitvi take enačbe z zveznima $p$, $q$ na $(-1, 1)$.« -/
theorem n3_korak5 : (0 : ℝ) ^ 2 = 0 ∧ (1 / 2 : ℝ) ^ 2 = 1 / 4 ∧ (1 / 4 : ℝ) ≠ 0 ∧ ¬ ∃ p q : ℝ → ℝ, ContinuousOn p (Ioo (-1) 1) ∧ ContinuousOn q (Ioo (-1) 1) ∧
    Res2 p q (fun _ => 0) (Ioo (-1) 1) (fun x => x) (fun _ => 1) ∧ Res2 p q (fun _ => 0) (Ioo (-1) 1) (fun x => x ^ 2) (fun x => 2 * x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rintro ⟨p, q, hp, -, hu, hv⟩
  have := (abel isOpen_Ioo isPreconnected_Ioo hp hu hv (x₀ := 0) (by norm_num)).2 (1 / 2) (by norm_num)
  norm_num at this

/-- Odgovor: na (0, 1) sta x in x² rešitvi y'' − (2/x)y' + (2/x²)y = 0 z W = x² ≠ 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-odgovor
besedilo: »Na $(0, 1)$ pa sta fundamentalni sistem enačbe $y'' - \frac2x y' + \frac{2}{x^2}y = 0$« -/
theorem n3_odgovor : Res2 (fun x => -(2 / x)) (fun x => 2 / x ^ 2) (fun _ => 0) (Ioo 0 1) (fun x => x) (fun _ => 1) ∧
    Res2 (fun x => -(2 / x)) (fun x => 2 / x ^ 2) (fun _ => 0) (Ioo 0 1) (fun x => x ^ 2) (fun x => 2 * x) ∧
    ∀ x ∈ Ioo (0 : ℝ) 1, x * (2 * x) - 1 * x ^ 2 ≠ 0 := by
  refine ⟨fun x hx => ⟨hasDerivAt_id' x, (hasDerivAt_const x (1 : ℝ)).congr_deriv ?_⟩, fun x hx => ⟨(n3_korak4 x).2.1, ((hasDerivAt_id' x).const_mul 2).congr_deriv ?_⟩, fun x hx => ?_⟩
  · have := hx.1.ne'; field_simp; ring
  · have := hx.1.ne'; field_simp; ring
  · rw [(n3_korak4 x).2.2]; exact pow_ne_zero 2 hx.1.ne'

example := n3_odgovor.2.2 (1 / 2) (by norm_num)

/-- Korak 1: dvojna ničla −1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak1
besedilo: »**Karakteristična enačba:** $\lambda^2 + 2\lambda + 1 = (\lambda + 1)^2 = 0$, dvojna ničla $\lambda = -1$.« -/
theorem kk_korak1 (l : ℝ) : l ^ 2 + 2 * l + 1 = (l + 1) ^ 2 ∧ ((l + 1) ^ 2 = 0 ↔ l = -1) :=
  ⟨by ring, by rw [pow_eq_zero_iff two_ne_zero, add_eq_zero_iff_eq_neg]⟩

/-- Korak 2: homogena rešitev.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak2
besedilo: »**Homogena rešitev:** $y_h = (C_1 + C_2x)e^{-x}$.« -/
theorem kk_korak2 (y y₁ : ℝ → ℝ) : R 2 1 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (-1 * x) ∧
    y₁ x = (C₂ + -1 * (C₁ + C₂ * x)) * exp (-1 * x) := s_dvojna (by norm_num) (by norm_num) y y₁

/-- Korak 5: A = 3, B = −5.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak5
besedilo: »**Primerjamo koeficiente:** pri $x$: $A = 3$; prosti člen: $2A + B = 1$, $B = 1 - 6 = -5$. Torej $y_p = 3x - 5$.« -/
theorem kk_korak5 (A B : ℝ) : ((∀ x : ℝ, 0 + 2 * A + A * x + B = 3 * x + 1) ↔ A = 3 ∧ 2 * A + B = 1) ∧ (A = 3 ∧ 2 * A + B = 1 ↔ A = 3 ∧ B = 1 - 6) ∧ (1 : ℝ) - 6 = -5 := by
  refine ⟨⟨fun h => ?_, by rintro ⟨rfl, h⟩ x; linarith⟩, ?_, by norm_num⟩
  · have a := h 0
    have b := h 1
    constructor <;> linarith
  · constructor <;> rintro ⟨rfl, h⟩ <;> exact ⟨rfl, by linarith⟩

/-- Korak 6: splošna rešitev.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak6
besedilo: »**Splošna rešitev:** $y = (C_1 + C_2x)e^{-x} + 3x - 5$.« -/
theorem kk_korak6 (y y₁ : ℝ → ℝ) : R 2 1 (fun x => 3 * x + 1) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (-1 * x) + 3 * x - 5 ∧
    y₁ x = (C₂ - C₁ - C₂ * x) * exp (-1 * x) + 3 := by
  have hp : R 2 1 (fun x => 3 * x + 1) (fun x => 3 * x - 5) (fun _ => 3) := fun x _ =>
    ⟨(((hasDerivAt_id' x).const_mul 3).sub_const 5).congr_deriv (by ring), (hasDerivAt_const x (3 : ℝ)).congr_deriv (by ring)⟩
  rw [zgk (r_exp (l := -1) (by norm_num)) (r_xexp (l := -1) (by norm_num) (by norm_num)) hp (by simp) y y₁]
  refine exists_congr fun A => exists_congr fun B => forall_congr' fun x => ?_
  rw [show A * exp (-1 * x) + B * (x * exp (-1 * x)) + (3 * x - 5) = (A + B * x) * exp (-1 * x) + 3 * x - 5 by ring,
    show A * (-1 * exp (-1 * x)) + B * ((1 + -1 * x) * exp (-1 * x)) + 3 = (B - A - B * x) * exp (-1 * x) + 3 by ring]

/-- Korak 7: C₁ = 5.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak7
besedilo: »**Prvi pogoj:** $y(0) = C_1 - 5 = 0$, $C_1 = 5$.« -/
theorem kk_korak7 (C₁ C₂ : ℝ) : (C₁ + C₂ * 0) * exp (-1 * 0) + 3 * 0 - 5 = C₁ - 5 ∧ (C₁ - 5 = 0 ↔ C₁ = 5) :=
  ⟨by simp, sub_eq_zero⟩

/-- Korak 8: C₂ = 2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak8
besedilo: »**Drugi pogoj:** $y' = (C_2 - C_1 - C_2x)e^{-x} + 3$, $y'(0) = C_2 - C_1 + 3 = 0$, $C_2 = 2$.« -/
theorem kk_korak8 (C₁ C₂ : ℝ) : (∀ x, HasDerivAt (fun x => (C₁ + C₂ * x) * exp (-1 * x) + 3 * x - 5) ((C₂ - C₁ - C₂ * x) * exp (-1 * x) + 3) x) ∧
    (C₂ - C₁ - C₂ * 0) * exp (-1 * 0) + 3 = C₂ - C₁ + 3 ∧ (C₂ - 5 + 3 = 0 ↔ C₂ = 2) :=
  ⟨fun x => ((((((hasDerivAt_id' x).const_mul C₂).const_add C₁).mul (hexp (-1) x)).add ((hasDerivAt_id' x).const_mul 3)).sub_const 5).congr_deriv (by ring),
    by simp, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Korak 9: rešitev začetnega problema.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak9
besedilo: »**Rešitev:** $y = (5 + 2x)e^{-x} + 3x - 5$.« -/
theorem kk_korak9 (y y₁ : ℝ → ℝ) : (R 2 1 (fun x => 3 * x + 1) y y₁ ∧ y 0 = 0 ∧ y₁ 0 = 0) ↔
    y = (fun x => (5 + 2 * x) * exp (-1 * x) + 3 * x - 5) ∧ y₁ = fun x => (2 - 5 - 2 * x) * exp (-1 * x) + 3 :=
  ivp ((kk_korak6 _ _).2 ⟨5, 2, fun _ => ⟨rfl, rfl⟩⟩) (by norm_num) (by norm_num) y y₁

/-- Abelova formula in neodvisnost.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#abelova-formula
besedilo: »Za rešitvi $y_1$, $y_2$ homogene enačbe velja $W' = y_1y_2'' - y_1''y_2 = -p\,W$, zato je po **Abelovi formuli** $W(x) = W(x_0)\, e^{-\int_{x_0}^x p(t)\, dt}$. Wronskijeva determinanta je torej bodisi povsod enaka nič bodisi nikjer, in rešitvi sta neodvisni natanko tedaj, ko je $W(x_0) \neq 0$ v vsaj eni točki $x_0$.« -/
theorem abelova_formula {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    (∀ x ∈ I, HasDerivAt (fun x => u x * v₁ x - u₁ x * v x) (-p x * (u x * v₁ x - u₁ x * v x)) x) ∧
    (∀ x ∈ I, u x * v₁ x - u₁ x * v x = (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) * exp (-∫ t in x₀..x, p t)) ∧
    ((∀ x ∈ I, u x * v₁ x - u₁ x * v x = 0) ∨ ∀ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0) ∧
    (ContinuousOn q I → ((∀ C₁ C₂ : ℝ, (∀ x ∈ I, C₁ * u x + C₂ * v x = 0) → C₁ = 0 ∧ C₂ = 0) ↔ ∃ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0)) := by
  have hA := abel hI hc hp hu hv h0
  refine ⟨hA.1, hA.2, ?_, fun hq => ⟨fun h => ⟨x₀, h0, (neodvisni_iff hI hc hp hq hu hv h0).1 h⟩,
    fun ⟨x, hx, h⟩ => (neodvisni_iff hI hc hp hq hu hv hx).2 h⟩⟩
  by_cases hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ = 0
  · left; intro x hx; rw [hA.2 x hx, hW, zero_mul]
  · right; intro x hx; rw [hA.2 x hx]; exact mul_ne_zero hW (exp_pos _).ne'

example := (abelova_formula isOpen_univ isPreconnected_univ continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (mem_univ 0)).2.2.2 continuousOn_const

/-- Variacija konstant: C₁' in C₂' sta rešitvi sistema z determinanto W ≠ 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#variacija-konstant
besedilo: »$$C_1' = -\frac{y_2 f}{W}, \qquad C_2' = \frac{y_1 f}{W}.$$« -/
theorem variacija_konstant {y₁ y₂ y₁' y₂' f c d : ℝ} (hW : y₁ * y₂' - y₁' * y₂ ≠ 0) :
    (c * y₁ + d * y₂ = 0 ∧ c * y₁' + d * y₂' = f) ↔ c = -(y₂ * f / (y₁ * y₂' - y₁' * y₂)) ∧ d = y₁ * f / (y₁ * y₂' - y₁' * y₂) := by
  constructor
  · rintro ⟨h1, h2⟩
    constructor
    · rw [← neg_div, eq_div_iff hW]; linear_combination y₂' * h1 - y₂ * h2
    · rw [eq_div_iff hW]; linear_combination y₁ * h2 - y₁' * h1
  · rintro ⟨rfl, rfl⟩
    constructor <;> rw [← neg_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hW] <;> ring

example := variacija_konstant (y₁ := 1) (y₂ := 0) (y₁' := 0) (y₂' := 1) (f := 1) (c := 0) (d := 1) (by norm_num)

/-- Variacija konstant: C₁' = −y₂f/W, C₂' = y₁f/W da rešitev nehomogene enačbe.
pomozno -/
theorem variacija_splosno {p q f : ℝ → ℝ} {I : Set ℝ} {u u₁ v v₁ C₁ C₂ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁)
    (hv : Res2 p q (fun _ => 0) I v v₁) (hW : ∀ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0)
    (h1 : ∀ x ∈ I, HasDerivAt C₁ (-(v x * f x) / (u x * v₁ x - u₁ x * v x)) x)
    (h2 : ∀ x ∈ I, HasDerivAt C₂ (u x * f x / (u x * v₁ x - u₁ x * v x)) x) :
    Res2 p q f I (fun x => C₁ x * u x + C₂ x * v x) (fun x => C₁ x * u₁ x + C₂ x * v₁ x) := fun x hx => by
  have w := hW x hx
  refine ⟨(((h1 x hx).mul (hu x hx).1).add ((h2 x hx).mul (hv x hx).1)).congr_deriv ?_,
    (((h1 x hx).mul (hu x hx).2).add ((h2 x hx).mul (hv x hx).2)).congr_deriv ?_⟩
  · field_simp; ring
  · have e : -(v x * f x) / (u x * v₁ x - u₁ x * v x) * u₁ x + u x * f x / (u x * v₁ x - u₁ x * v x) * v₁ x = f x := by
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff w]; ring
    linear_combination e

example := variacija_splosno (p := fun _ => 0) (q := fun _ => 1) (f := fun _ => 1) (I := univ) (u := fun x => cos (1 * x)) (u₁ := fun x => -1 * sin (1 * x))
  (v := fun x => sin (1 * x)) (v₁ := fun x => 1 * cos (1 * x)) (C₁ := fun x => cos (1 * x)) (C₂ := fun x => sin (1 * x))
  (fun x _ => ⟨hcos 1 x, ((hsin 1 x).const_mul (-1)).congr_deriv (by ring)⟩) (fun x _ => ⟨hsin 1 x, ((hcos 1 x).const_mul 1).congr_deriv (by ring)⟩)
  (fun x _ => by have := sin_sq_add_cos_sq (1 * x); rw [show cos (1 * x) * (1 * cos (1 * x)) - -1 * sin (1 * x) * sin (1 * x) = 1 by linarith]; norm_num)
  (fun x _ => by
    have := sin_sq_add_cos_sq (1 * x)
    rw [show cos (1 * x) * (1 * cos (1 * x)) - -1 * sin (1 * x) * sin (1 * x) = 1 by linarith]; exact (hcos 1 x).congr_deriv (by ring))
  (fun x _ => by
    have := sin_sq_add_cos_sq (1 * x)
    rw [show cos (1 * x) * (1 * cos (1 * x)) - -1 * sin (1 * x) * sin (1 * x) = 1 by linarith]; exact (hsin 1 x).congr_deriv (by ring))

/-- Variacija konstant za poljubno zvezno f: ob pogoju C₁'y₁ + C₂'y₂ = 0 je y_p rešitev natanko tedaj, ko je C₁'y₁' + C₂'y₂' = f; pri W ≠ 0 taki C₁, C₂ obstajata.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#variacija-pogoj
besedilo: »Za poljubno zvezno desno stran $f$ (ne le za tiste iz tabele) iščemo $y_p = C_1(x)y_1 + C_2(x)y_2$ s pogojem $C_1'y_1 + C_2'y_2 = 0$. Tedaj $C_1'y_1' + C_2'y_2' = f$, od koder« -/
theorem variacija_pogoj {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q f : ℝ → ℝ} (hf : ContinuousOn f I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) (hW : ∀ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0) :
    (∀ C₁ C₂ c₁ c₂ : ℝ → ℝ, (∀ x ∈ I, HasDerivAt C₁ (c₁ x) x ∧ HasDerivAt C₂ (c₂ x) x ∧ c₁ x * u x + c₂ x * v x = 0) →
      (Res2 p q f I (fun x => C₁ x * u x + C₂ x * v x) (fun x => C₁ x * u₁ x + C₂ x * v₁ x) ↔ ∀ x ∈ I, c₁ x * u₁ x + c₂ x * v₁ x = f x)) ∧
    ∃ C₁ C₂ c₁ c₂ : ℝ → ℝ, (∀ x ∈ I, HasDerivAt C₁ (c₁ x) x ∧ HasDerivAt C₂ (c₂ x) x ∧ c₁ x * u x + c₂ x * v x = 0 ∧ c₁ x * u₁ x + c₂ x * v₁ x = f x) ∧
      Res2 p q f I (fun x => C₁ x * u x + C₂ x * v x) (fun x => C₁ x * u₁ x + C₂ x * v₁ x) := by
  constructor
  · intro C₁ C₂ c₁ c₂ h
    have d : ∀ x ∈ I, HasDerivAt (fun x => C₁ x * u₁ x + C₂ x * v₁ x)
        (c₁ x * u₁ x + C₁ x * (0 - p x * u₁ x - q x * u x) + (c₂ x * v₁ x + C₂ x * (0 - p x * v₁ x - q x * v x))) x := fun x hx =>
      ((h x hx).1.mul (hu x hx).2).add ((h x hx).2.1.mul (hv x hx).2)
    refine ⟨fun H x hx => ?_, fun H x hx => ⟨?_, (d x hx).congr_deriv ?_⟩⟩
    · have := (d x hx).unique (H x hx).2
      linear_combination this
    · exact (((h x hx).1.mul (hu x hx).1).add ((h x hx).2.1.mul (hv x hx).1)).congr_deriv (by linear_combination (h x hx).2.2)
    · linear_combination H x hx
  · rcases I.eq_empty_or_nonempty with rfl | ⟨x₀, h0⟩
    · exact ⟨0, 0, 0, 0, fun x hx => hx.elim, fun x hx => hx.elim⟩
    · have cu : ContinuousOn u I := fun x hx => (hu x hx).1.continuousAt.continuousWithinAt
      have cu₁ : ContinuousOn u₁ I := fun x hx => (hu x hx).2.continuousAt.continuousWithinAt
      have cv : ContinuousOn v I := fun x hx => (hv x hx).1.continuousAt.continuousWithinAt
      have cv₁ : ContinuousOn v₁ I := fun x hx => (hv x hx).2.continuousAt.continuousWithinAt
      have cW := (cu.mul cv₁).sub (cu₁.mul cv)
      have h1 := primitivna hI hc ((cv.mul hf).neg.div cW hW) h0
      have h2 := primitivna hI hc ((cu.mul hf).div cW hW) h0
      refine ⟨_, _, _, _, fun x hx => ⟨h1 x hx, h2 x hx, ?_⟩, variacija_splosno hu hv hW h1 h2⟩
      have := (variacija_konstant (f := f x) (hW x hx)).2 ⟨(neg_div _ _), rfl⟩
      exact this

example := (variacija_pogoj isOpen_univ isPreconnected_univ (f := fun x => |x|) continuous_abs.continuousOn
  (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := -1) (by norm_num))
  (fun x _ => by
    rw [show exp (1 * x) * (-1 * exp (-1 * x)) - 1 * exp (1 * x) * exp (-1 * x) = -2 * (exp (1 * x) * exp (-1 * x)) by ring, ← exp_add]; simp)).1
  (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun x _ => ⟨hasDerivAt_const x _, hasDerivAt_const x _, by ring⟩)

/-- y'' + y = 1/cos x: y_p = cos x ln(cos x) + x sin x na (−π/2, π/2).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#variacija-primer
besedilo: »Primer: za $y'' + y = \frac{1}{\cos x}$ na $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ je $y_1 = \cos x$, $y_2 = \sin x$, $W = 1$, $C_1' = -\tan x$, $C_2' = 1$, torej $y_p = \cos x \ln(\cos x) + x\sin x$« -/
theorem variacija_primer : (∀ x : ℝ, cos x * cos x - -sin x * sin x = 1) ∧
    (∀ x ∈ Ioo (-(π / 2)) (π / 2), -(sin x * (1 / cos x) / 1) = -tan x ∧ cos x * (1 / cos x) / 1 = 1) ∧
    Res2 (fun _ => 0) (fun _ => 1) (fun x => 1 / cos x) (Ioo (-(π / 2)) (π / 2)) (fun x => cos x * log (cos x) + x * sin x)
      (fun x => -sin x * log (cos x) + x * cos x) := by
  refine ⟨fun x => by nlinarith [sin_sq_add_cos_sq x], fun x hx => ?_, fun x hx => ?_⟩
  · have := (cos_pos_of_mem_Ioo hx).ne'
    exact ⟨by rw [tan_eq_sin_div_cos]; ring, by field_simp⟩
  · have h0 := (cos_pos_of_mem_Ioo hx).ne'
    have hl : HasDerivAt (fun x => log (cos x)) (-sin x / cos x) x := (hasDerivAt_cos x).log h0
    refine ⟨(((hasDerivAt_cos x).mul hl).add ((hasDerivAt_id' x).mul (hasDerivAt_sin x))).congr_deriv (by field_simp; ring),
      (((hasDerivAt_sin x).neg.mul hl).add ((hasDerivAt_id' x).mul (hasDerivAt_cos x))).congr_deriv ?_⟩
    have := sin_sq_add_cos_sq x
    simp only [Pi.neg_apply]
    field_simp
    linear_combination this

example := variacija_primer.2.1 0 (by constructor <;> linarith [pi_pos])

/-! ## Preveri se -/

/-- y'' + 2y' − 3y = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kviz1
besedilo: »Karakteristična enačba $\lambda^2 + 2\lambda - 3 = (\lambda - 1)(\lambda + 3) = 0$ ima ničli $1$ in $-3$.« -/
theorem kviz1 (y y₁ : ℝ → ℝ) : (∀ l : ℝ, l ^ 2 + 2 * l - 3 = (l - 1) * (l + 3) ∧ ((l - 1) * (l + 3) = 0 ↔ l = 1 ∨ l = -3)) ∧
    (R 2 (-3) (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * exp (1 * x) + C₂ * exp (-3 * x) ∧ y₁ x = C₁ * (1 * exp (1 * x)) + C₂ * (-3 * exp (-3 * x))) :=
  ⟨fun l => ⟨by ring, by rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩, s_realni (by norm_num) (by norm_num) (by norm_num) y y₁⟩

/-- y'' + 9y = 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kviz2
besedilo: »Iz $\lambda^2 + 9 = 0$ dobimo $\lambda = \pm 3i$, torej $\alpha = 0$ in $\beta = 3$. Krožna frekvenca je $\sqrt 9 = 3$, ne $9$.« -/
theorem kviz2 (y y₁ : ℝ → ℝ) : (∀ l : ℂ, l ^ 2 + 9 = 0 ↔ l = 3 * Complex.I ∨ l = -(3 * Complex.I)) ∧ √9 = 3 ∧
    (R 0 9 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * cos (3 * x) + C₂ * sin (3 * x) ∧ y₁ x = 3 * C₂ * cos (3 * x) + -(3 * C₁) * sin (3 * x)) := by
  refine ⟨fun l => ?_, by rw [show (9 : ℝ) = 3 ^ 2 by norm_num]; exact sqrt_sq (by norm_num), ?_⟩
  · have h : l ^ 2 + 9 = (l - 3 * Complex.I) * (l + 3 * Complex.I) := by linear_combination (9 : ℂ) * Complex.I_sq
    rw [h, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · have := (harmonicno (w := 3) three_ne_zero y y₁).2
    norm_num at this ⊢; exact this

/-- y'' − y = e^x: nastavek Ae^x reši homogeno enačbo (na levi da 0), Axe^x uspe.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kviz3
besedilo: »Ničli karakteristične enačbe $\lambda^2 - 1 = 0$ sta $\pm 1$. Število $1$ je enojna ničla, zato pomnožimo z $x^1$. Nastavek $Ae^x$ bi dal $0$.« -/
theorem kviz3 : (∀ l : ℝ, l ^ 2 - 1 = 0 ↔ l = 1 ∨ l = -1) ∧ (∀ A : ℝ, R 0 (-1) (fun _ => 0) (fun x => A * exp x) (fun x => A * exp x)) ∧
    R 0 (-1) (fun x => exp (1 * x)) (fun x => 1 / 2 * x * exp (1 * x)) (fun x => (1 / 2 + 1 / 2 * x) * exp (1 * x)) := by
  refine ⟨fun l => ?_, fun A x _ => ⟨(hasDerivAt_exp x).const_mul A, ((hasDerivAt_exp x).const_mul A).congr_deriv (by ring)⟩, fun x _ => ⟨?_, ?_⟩⟩
  · rw [show l ^ 2 - 1 = (l - 1) * (l + 1) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · exact (((hasDerivAt_id' x).const_mul (1 / 2)).mul (hexp 1 x)).congr_deriv (by ring)
  · exact ((((hasDerivAt_id' x).const_mul (1 / 2)).const_add (1 / 2)).mul (hexp 1 x)).congr_deriv (by ring)

/-- y'' − 4y' + 4y = 0: dvojna ničla 2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kviz4
besedilo: »$\lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$, dvojna ničla $2$. Druga neodvisna rešitev je $xe^{2x}$.« -/
theorem kviz4 : (∀ l : ℝ, l ^ 2 - 4 * l + 4 = (l - 2) ^ 2 ∧ ((l - 2) ^ 2 = 0 ↔ l = 2)) ∧
    R (-4) 4 (fun _ => 0) (fun x => x * exp (2 * x)) (fun x => (1 + 2 * x) * exp (2 * x)) ∧
    ∀ A B : ℝ, (∀ x : ℝ, A * exp (2 * x) + B * (x * exp (2 * x)) = 0) → A = 0 ∧ B = 0 := by
  refine ⟨fun l => ⟨by ring, by rw [pow_eq_zero_iff two_ne_zero, sub_eq_zero]⟩, r_xexp (by norm_num) (by norm_num), fun A B h => ?_⟩
  have a := h 0
  have b := h 1
  simp at a
  rw [a, zero_mul, zero_add, one_mul] at b
  exact ⟨a, (mul_eq_zero.1 b).resolve_right (exp_pos _).ne'⟩

example := kviz4.2.2 0 0 (by simp)

/-! ## Dopolnitve k razlagi in primerom -/

/-- Operator L[y] = y'' + p y' + q y je linearen.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#linearen-operator
besedilo: »$L[C_1y_1 + C_2y_2] = C_1L[y_1] + C_2L[y_2]$, ker sta odvajanje in množenje s funkcijo linearna« -/
theorem linearen_operator {p q u u₁ v v₁ : ℝ → ℝ} {u₂ v₂ x : ℝ} (a : HasDerivAt u (u₁ x) x) (a' : HasDerivAt u₁ u₂ x)
    (b : HasDerivAt v (v₁ x) x) (b' : HasDerivAt v₁ v₂ x) (C₁ C₂ : ℝ) :
    HasDerivAt (fun x => C₁ * u x + C₂ * v x) (C₁ * u₁ x + C₂ * v₁ x) x ∧ HasDerivAt (fun x => C₁ * u₁ x + C₂ * v₁ x) (C₁ * u₂ + C₂ * v₂) x ∧
    (C₁ * u₂ + C₂ * v₂) + p x * (C₁ * u₁ x + C₂ * v₁ x) + q x * (C₁ * u x + C₂ * v x) =
      C₁ * (u₂ + p x * u₁ x + q x * u x) + C₂ * (v₂ + p x * v₁ x + q x * v x) :=
  ⟨(a.const_mul C₁).add (b.const_mul C₂), (a'.const_mul C₁).add (b'.const_mul C₂), by ring⟩

example := linearen_operator (p := fun _ => 1) (q := fun _ => 1) (u := fun _ => 0) (u₁ := fun _ => 0) (v := fun _ => 0) (v₁ := fun _ => 0) (x := 0)
  (hasDerivAt_const _ _) (hasDerivAt_const _ _) (hasDerivAt_const _ _) (hasDerivAt_const _ _) 1 1

/-- Eulerjeva formula ter realni in imaginarni del kompleksne rešitve.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#euler
besedilo: »$e^{(\alpha + i\beta)x} = e^{\alpha x}(\cos\beta x + i\sin\beta x)$. Realni in imaginarni del kompleksne rešitve sta realni rešitvi: ker sta $a$, $b$ realna, iz $L[u + iv] = L[u] + iL[v] = 0$ sledi $L[u] = L[v] = 0$« -/
theorem euler (α β x a b u u' u'' v v' v'' : ℝ) :
    Complex.exp ((α + β * Complex.I) * x) = Real.exp (α * x) * (Real.cos (β * x) + Real.sin (β * x) * Complex.I) ∧
    ((u'' + v'' * Complex.I) + a * (u' + v' * Complex.I) + b * (u + v * Complex.I) = ((u'' + a * u' + b * u : ℝ) : ℂ) + ((v'' + a * v' + b * v : ℝ) : ℂ) * Complex.I) ∧
    ((u'' + v'' * Complex.I) + a * (u' + v' * Complex.I) + b * (u + v * Complex.I) = 0 ↔ u'' + a * u' + b * u = 0 ∧ v'' + a * v' + b * v = 0) := by
  have e : ((u'' : ℂ) + v'' * Complex.I) + a * (u' + v' * Complex.I) + b * (u + v * Complex.I) =
      ((u'' + a * u' + b * u : ℝ) : ℂ) + ((v'' + a * v' + b * v : ℝ) : ℂ) * Complex.I := by push_cast; ring
  refine ⟨?_, e, ?_⟩
  · rw [show (α + β * Complex.I) * x = ((α * x : ℝ) : ℂ) + ((β * x : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_add, Complex.exp_mul_I]
    push_cast; ring
  · rw [e, Complex.ext_iff]; simp

/-- Pri dvojni ničli je W = e^(2λx) ≠ 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#dvojna-wronski
besedilo: »Ker je $W = e^{2\lambda x} \neq 0$, sta $e^{\lambda x}$ in $xe^{\lambda x}$ fundamentalni sistem.« -/
theorem dvojna_wronski (l x : ℝ) : exp (l * x) * ((1 + l * x) * exp (l * x)) - l * exp (l * x) * (x * exp (l * x)) = exp (2 * l * x) ∧ exp (2 * l * x) ≠ 0 := by
  refine ⟨?_, (exp_pos _).ne'⟩
  rw [show 2 * l * x = l * x + l * x by ring, exp_add]; ring

/-- Preizkus primera 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p1-preizkus
besedilo: »Preizkus: $y(0) = 3 - 2 = 1$, $y'(0) = 6 - 6 = 0$.« -/
theorem p1_preizkus : 3 * exp (2 * 0) - 2 * exp (3 * 0) = 1 ∧ (3 : ℝ) - 2 = 1 ∧ 6 * exp (2 * 0) - 6 * exp (3 * 0) = 0 ∧ (6 : ℝ) - 6 = 0 := by
  norm_num

/-- Vrednost splošne rešitve v 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak4
besedilo: »Iz $x(0) = C_1 = 0{,}02$.« -/
theorem p2_korak4 (C₁ C₂ : ℝ) : exp (-2 * 0) * (C₁ * cos (3 * 0) + C₂ * sin (3 * 0)) = C₁ := by simp

set_option exponentiation.threshold 1000 in
/-- Ovojnica: e^(−2T) ≈ 0,015.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#p2-korak7
besedilo: »Ovojnica $e^{-2t}$ se v času $T$ zmanjša za faktor $e^{-2 \cdot 2{,}094} = e^{-4{,}19} = 0{,}015$.« -/
theorem p2_korak7 : |exp (-2 * (2 * π / 3)) - 0.015| < 0.0005 ∧ |2 * π / 3 - 2.094| < 0.0005 ∧ |2 * (2 * π / 3) - 4.19| < 0.005 ∧
    ∀ t T : ℝ, exp (-2 * (t + T)) = exp (-2 * T) * exp (-2 * t) := by
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  refine ⟨?_, meja (by linarith) (by linarith), meja (by linarith) (by linarith), fun t T => by rw [← exp_add]; ring_nf⟩
  have k : ∀ n : ℕ, exp (-(n : ℝ) * 0.01) = (exp (-0.01)) ^ n := fun n => by rw [← exp_nat_mul]; ring_nf
  have u1 : exp (-0.01) ≤ 0.99005 := by
    have := exp_bound' (x := 0.01) (by norm_num) (by norm_num) (n := 3) (by norm_num)
    have g : (1.01005 : ℝ) ≤ exp 0.01 := by have := quadratic_le_exp_of_nonneg (x := 0.01) (by norm_num); norm_num at this ⊢; linarith
    rw [exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]; exact le_trans (by norm_num) g
  have u2 : (0.99 : ℝ) ≤ exp (-0.01) := by have := add_one_le_exp (-0.01 : ℝ); norm_num at this ⊢; linarith
  have a1 : exp (-2 * (2 * π / 3)) ≤ exp (-((418 : ℕ) : ℝ) * 0.01) := exp_le_exp.2 (by norm_num; linarith)
  have a2 : exp (-((419 : ℕ) : ℝ) * 0.01) ≤ exp (-2 * (2 * π / 3)) := exp_le_exp.2 (by norm_num; linarith)
  rw [k] at a1 a2
  have b1 : exp (-0.01) ^ 418 ≤ 0.99005 ^ 418 := pow_le_pow_left₀ (exp_pos _).le u1 _
  have b2 : (0.99 : ℝ) ^ 419 ≤ exp (-0.01) ^ 419 := pow_le_pow_left₀ (by norm_num) u2 _
  have c1 : (0.99005 : ℝ) ^ 418 < 0.0155 := by norm_num
  have c2 : (0.0146 : ℝ) < 0.99 ^ 419 := by norm_num
  exact meja (lt_of_lt_of_le (by norm_num) (c2.le.trans (b2.trans a2))) (lt_of_le_of_lt (a1.trans b1) (lt_of_lt_of_le c1 (by norm_num)))

/-- Korak 1 naloge za izpit: dvojna ničla 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak1
besedilo: »Karakteristična enačba $\lambda^2 - 2\lambda + 1 = (\lambda - 1)^2 = 0$ ima dvojno ničlo $1$, zato $y_h = (C_1 + C_2x)e^x$.« -/
theorem n1_korak1 (y y₁ : ℝ → ℝ) : (∀ l : ℝ, l ^ 2 - 2 * l + 1 = (l - 1) ^ 2 ∧ ((l - 1) ^ 2 = 0 ↔ l = 1)) ∧
    (R (-2) 1 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (1 * x) ∧ y₁ x = (C₂ + 1 * (C₁ + C₂ * x)) * exp (1 * x)) :=
  ⟨fun l => ⟨by ring, by rw [pow_eq_zero_iff two_ne_zero, sub_eq_zero]⟩, s_dvojna (by norm_num) (by norm_num) y y₁⟩

/-- Korak 2: konstanta 2.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak2
besedilo: »Za konstanto $2$: $0$ ni ničla, nastavek $y_{p1} = A$, iz $A = 2$ sledi $y_{p1} = 2$.« -/
theorem n1_korak2 : (0 : ℝ) ^ 2 - 2 * 0 + 1 ≠ 0 ∧ ∀ A : ℝ, R (-2) 1 (fun _ => 2) (fun _ => A) (fun _ => 0) ↔ A = 2 := by
  refine ⟨by norm_num, fun A => ⟨fun h => ?_, ?_⟩⟩
  · have := (h 0 (mem_univ _)).2.unique (hasDerivAt_const (0 : ℝ) (0 : ℝ))
    linarith
  · rintro rfl x _
    exact ⟨hasDerivAt_const x _, (hasDerivAt_const x _).congr_deriv (by ring)⟩

/-- Korak 7: konstanti.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n1-korak7
besedilo: »$y(0) = C_1 + 2 = 0$, torej $C_1 = -2$. Odvod $y' = (C_1 + C_2 + C_2x + 3x^2 + x^3)e^x$, torej $y'(0) = C_1 + C_2 = 0$ in $C_2 = 2$.« -/
theorem n1_korak7 (C₁ C₂ : ℝ) : (C₁ + C₂ * 0 + 0 ^ 3) * exp (1 * 0) + 2 = C₁ + 2 ∧ (C₁ + 2 = 0 ↔ C₁ = -2) ∧
    (∀ x, HasDerivAt (fun x => (C₁ + C₂ * x + x ^ 3) * exp (1 * x) + 2) ((C₁ + C₂ + C₂ * x + 3 * x ^ 2 + x ^ 3) * exp (1 * x)) x) ∧
    (C₁ + C₂ + C₂ * 0 + 3 * 0 ^ 2 + 0 ^ 3) * exp (1 * 0) = C₁ + C₂ ∧ (-2 + C₂ = 0 ↔ C₂ = 2) := by
  refine ⟨by simp, ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ?_, by simp, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  exact (((n1_korak6 _ _).2 ⟨C₁, C₂, fun _ => ⟨rfl, rfl⟩⟩) x (mem_univ x)).1

/-! ## Naloga 2: kdaj gredo vse rešitve k 0 -/

/-- e^(lx) → 0 za l < 0.
pomozno -/
theorem lim_exp {l : ℝ} (h : l < 0) : Tendsto (fun x => exp (l * x)) atTop (𝓝 0) :=
  tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg h)

/-- Korak 1: ničli −1 ± √(1 − a).
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-korak1
besedilo: »Karakteristična enačba $\lambda^2 + 2\lambda + a = 0$, $D = 4 - 4a$, ničli $\lambda = -1 \pm \sqrt{1 - a}$.« -/
theorem n2_korak1 (a : ℝ) : (2 : ℝ) ^ 2 - 4 * a = 4 - 4 * a ∧ (a ≤ 1 → ∀ l : ℝ, l ^ 2 + 2 * l + a = 0 ↔ l = -1 + √(1 - a) ∨ l = -1 - √(1 - a)) := by
  refine ⟨by ring, fun h l => ?_⟩
  have hs := sq_sqrt (sub_nonneg.2 h)
  have e : l ^ 2 + 2 * l + a = (l - (-1 + √(1 - a))) * (l - (-1 - √(1 - a))) := by linear_combination hs
  rw [e, mul_eq_zero, sub_eq_zero, sub_eq_zero]

example := (n2_korak1 0).2 zero_le_one 0

/-- Korak 2: a > 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-korak2
besedilo: »$a > 1$: ničli $-1 \pm i\beta$ z $\beta = \sqrt{a - 1}$, rešitve $e^{-x}(C_1\cos\beta x + C_2\sin\beta x) \to 0$, ker je $|\cos|, |\sin| \le 1$.« -/
theorem n2_korak2 {a : ℝ} (h : 1 < a) : (∀ y y₁, R 2 a (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = exp (-1 * x) * (C₁ * cos (√(a - 1) * x) + C₂ * sin (√(a - 1) * x)) ∧
      y₁ x = exp (-1 * x) * ((-1 * C₁ + √(a - 1) * C₂) * cos (√(a - 1) * x) + (-1 * C₂ - √(a - 1) * C₁) * sin (√(a - 1) * x))) ∧
    ∀ C₁ C₂ : ℝ, Tendsto (fun x => exp (-1 * x) * (C₁ * cos (√(a - 1) * x) + C₂ * sin (√(a - 1) * x))) atTop (𝓝 0) := by
  have h0 : 0 < a - 1 := by linarith
  refine ⟨fun y y₁ => s_kompl (by norm_num) (by rw [sq_sqrt h0.le]; ring) (sqrt_pos.2 h0).ne' y y₁, fun C₁ C₂ => ?_⟩
  have hl := (lim_exp (l := -1) (by norm_num)).mul_const (|C₁| + |C₂|)
  rw [zero_mul] at hl
  refine squeeze_zero_norm (fun x => ?_) hl
  rw [norm_mul, norm_of_nonneg (exp_pos _).le]
  refine mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add ?_ ?_)) (exp_pos _).le
  · rw [norm_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)
  · rw [norm_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_sin_le_one _)

example := n2_korak2 one_lt_two

/-- Korak 3: a = 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-korak3
besedilo: »$a = 1$: dvojna ničla $-1$, $(C_1 + C_2x)e^{-x} \to 0$, ker eksponentna funkcija premaga polinom.« -/
theorem n2_korak3 : (∀ y y₁, R 2 1 (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = (C₁ + C₂ * x) * exp (-1 * x) ∧ y₁ x = (C₂ + -1 * (C₁ + C₂ * x)) * exp (-1 * x)) ∧
    ∀ C₁ C₂ : ℝ, Tendsto (fun x => (C₁ + C₂ * x) * exp (-1 * x)) atTop (𝓝 0) := by
  refine ⟨fun y y₁ => s_dvojna (by norm_num) (by norm_num) y y₁, fun C₁ C₂ => ?_⟩
  have h1 := (lim_exp (l := -1) (by norm_num)).const_mul C₁
  have h2 := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).const_mul C₂
  have := h1.add h2
  rw [mul_zero, mul_zero, add_zero] at this
  refine this.congr fun x => ?_
  rw [neg_one_mul]; ring

/-- Korak 4: a < 1.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-korak4
besedilo: »$a < 1$: realni ničli; vse rešitve gredo k $0$ natanko tedaj, ko sta obe negativni. Večja je $-1 + \sqrt{1 - a} < 0 \iff \sqrt{1 - a} < 1 \iff a > 0$.« -/
theorem n2_korak4 {a : ℝ} (h : a < 1) : (-1 + √(1 - a) < 0 ↔ √(1 - a) < 1) ∧ (√(1 - a) < 1 ↔ a > 0) ∧ -1 - √(1 - a) ≤ -1 + √(1 - a) ∧
    ((∀ C₁ C₂ : ℝ, Tendsto (fun x => C₁ * exp ((-1 + √(1 - a)) * x) + C₂ * exp ((-1 - √(1 - a)) * x)) atTop (𝓝 0)) ↔ -1 + √(1 - a) < 0 ∧ -1 - √(1 - a) < 0) ∧
    (∀ l : ℝ, l ^ 2 + 2 * l + a = 0 ↔ l = -1 + √(1 - a) ∨ l = -1 - √(1 - a)) := by
  have h0 := sqrt_nonneg (1 - a)
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, by linarith, ⟨fun hC => ?_, fun hn C₁ C₂ => ?_⟩, (n2_korak1 a).2 h.le⟩
  · rw [sqrt_lt' one_pos]; constructor <;> intro h <;> linarith
  · refine ⟨?_, by linarith⟩
    by_contra hl
    have hl := not_lt.1 hl
    have h1 := hC 1 0
    simp only [one_mul, zero_mul, add_zero] at h1
    have h2 : ∀ᶠ x in atTop, (1 : ℝ) ≤ exp ((-1 + √(1 - a)) * x) := by
      filter_upwards [eventually_ge_atTop 0] with x hx using one_le_exp (mul_nonneg hl hx)
    exact absurd (ge_of_tendsto h1 h2) (by norm_num)
  · simpa using ((lim_exp hn.1).const_mul C₁).add ((lim_exp hn.2).const_mul C₂)

example := n2_korak4 zero_lt_one

/-- Korak 5: a ≤ 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-korak5
besedilo: »Pri $a = 0$ sta ničli $0$ in $-2$; rešitev $y = 1$ ne gre k $0$. Pri $a < 0$ je ena ničla pozitivna in rešitev raste čez vse meje.« -/
theorem n2_korak5 : (∀ l : ℝ, l ^ 2 + 2 * l + 0 = 0 ↔ l = 0 ∨ l = -2) ∧ R 2 0 (fun _ => 0) (fun _ => 1) (fun _ => 0) ∧
    ¬ Tendsto (fun _ : ℝ => (1 : ℝ)) atTop (𝓝 0) ∧
    ∀ a < 0, 0 < -1 + √(1 - a) ∧ R 2 a (fun _ => 0) (fun x => exp ((-1 + √(1 - a)) * x)) (fun x => (-1 + √(1 - a)) * exp ((-1 + √(1 - a)) * x)) ∧
      Tendsto (fun x => exp ((-1 + √(1 - a)) * x)) atTop atTop := by
  refine ⟨fun l => ?_, fun x _ => ⟨hasDerivAt_const x _, (hasDerivAt_const x _).congr_deriv (by ring)⟩,
    fun h => one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h), fun a ha => ?_⟩
  · rw [show l ^ 2 + 2 * l + 0 = l * (l + 2) by ring, mul_eq_zero, add_eq_zero_iff_eq_neg]
  · have hp : 0 < -1 + √(1 - a) := by
      have : 1 < √(1 - a) := (lt_sqrt zero_le_one).2 (by linarith)
      linarith
    exact ⟨hp, r_exp (((n2_korak1 a).2 (by linarith) _).2 (Or.inl rfl)), tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop hp)⟩

example := n2_korak5.2.2.2 (-1) (by norm_num)

/-- Odgovor: vse rešitve gredo k 0 natanko za a > 0.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n2-odgovor
besedilo: »natanko za $a > 0$ (pri $0 < a < 1$ brez nihanja, pri $a > 1$ z dušenim nihanjem).« -/
theorem n2_odgovor (a : ℝ) : ((∀ y y₁, R 2 a (fun _ => 0) y y₁ → Tendsto y atTop (𝓝 0)) ↔ 0 < a) ∧ (a < 1 → 0 < (2 : ℝ) ^ 2 - 4 * a) ∧
    (1 < a → (2 : ℝ) ^ 2 - 4 * a < 0) := by
  refine ⟨⟨fun h => ?_, fun ha y y₁ hy => ?_⟩, fun h => by linarith, fun h => by linarith⟩
  · by_contra hn
    rcases (not_lt.1 hn).lt_or_eq with h0 | rfl
    · obtain ⟨-, hr, ht⟩ := n2_korak5.2.2.2 a h0
      exact not_tendsto_nhds_of_tendsto_atTop ht 0 (h _ _ hr)
    · exact n2_korak5.2.2.1 (h _ _ n2_korak5.2.1)
  · rcases lt_trichotomy a 1 with h | rfl | h
    · have hs : 0 < √(1 - a) := sqrt_pos.2 (by linarith)
      have k := n2_korak1 a
      have m := n2_korak4 h
      obtain ⟨A, B, e⟩ := (s_realni ((k.2 h.le _).2 (Or.inl rfl)) ((k.2 h.le _).2 (Or.inr rfl)) (fun h => by linarith [h]) y y₁).1 hy
      have hl := m.1.2 (m.2.1.2 ha)
      exact (m.2.2.2.1.2 ⟨hl, by linarith⟩ A B).congr fun x => (e x).1.symm
    · obtain ⟨A, B, e⟩ := (n2_korak3.1 y y₁).1 hy
      exact (n2_korak3.2 A B).congr fun x => (e x).1.symm
    · obtain ⟨A, B, e⟩ := ((n2_korak2 h).1 y y₁).1 hy
      exact ((n2_korak2 h).2 A B).congr fun x => (e x).1.symm

example := (n2_odgovor 1).1.2 one_pos _ _ (r_exp (a := 2) (b := 1) (l := -1) (by norm_num))
example := (n2_odgovor 0).2.1 one_pos
example := (n2_odgovor 2).2.2 one_lt_two

/-- Naloga 3, korak 1: izrek o zgradbi.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-korak1
besedilo: »če sta $y_1$, $y_2$ rešitvi in $W(x_0) \neq 0$ za neki $x_0 \in I$, je vsaka rešitev oblike $C_1y_1 + C_2y_2$; poleg tega je $W$ bodisi povsod $0$ bodisi nikjer.« -/
theorem n3_korak1 {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I)
    (hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0) : (∀ y y₁, Res2 p q (fun _ => 0) I y y₁ → ∃ C₁ C₂, ∀ x ∈ I, y x = C₁ * u x + C₂ * v x) ∧
    ((∀ x ∈ I, u x * v₁ x - u₁ x * v x = 0) ∨ ∀ x ∈ I, u x * v₁ x - u₁ x * v x ≠ 0) :=
  ⟨((zgradba hI hc hp hq hu hv h0).2.2 hW).2, (zgradba hI hc hp hq hu hv h0).1⟩

example := n3_korak1 isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (mem_univ 0) (by norm_num)

/-- Naloga 3, korak 2: Abelova formula.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-korak2
besedilo: »Dokaz Abelove formule: $W' = y_1y_2'' - y_1''y_2 = -pW$, torej $W(x) = W(x_0)e^{-\int_{x_0}^x p}$.« -/
theorem n3_korak2 {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I)
    {u u₁ v v₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    (∀ x ∈ I, HasDerivAt (fun x => u x * v₁ x - u₁ x * v x) (u x * (0 - p x * v₁ x - q x * v x) - (0 - p x * u₁ x - q x * u x) * v x) x ∧
      u x * (0 - p x * v₁ x - q x * v x) - (0 - p x * u₁ x - q x * u x) * v x = -p x * (u x * v₁ x - u₁ x * v x)) ∧
    ∀ x ∈ I, u x * v₁ x - u₁ x * v x = (u x₀ * v₁ x₀ - u₁ x₀ * v x₀) * exp (-∫ t in x₀..x, p t) :=
  ⟨fun x hx => ⟨((abel hI hc hp hu hv h0).1 x hx).congr_deriv (by ring), by ring⟩, (abel hI hc hp hu hv h0).2⟩

example := n3_korak2 isOpen_univ isPreconnected_univ continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (mem_univ 0)

/-- Korak 4: vstavljen nastavek.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak4
besedilo: »**Vstavimo:** $y_p' = A$, $y_p'' = 0$, torej $0 + 2A + Ax + B = 3x + 1$.« -/
theorem kk_korak4 (A B : ℝ) : (∀ x, HasDerivAt (fun x => A * x + B) A x ∧ HasDerivAt (fun _ : ℝ => A) 0 x) ∧
    (R 2 1 (fun x => 3 * x + 1) (fun x => A * x + B) (fun _ => A) ↔ ∀ x : ℝ, 0 + 2 * A + A * x + B = 3 * x + 1) := by
  have h : ∀ x, HasDerivAt (fun x => A * x + B) A x := fun x => (((hasDerivAt_id' x).const_mul A).add_const B).congr_deriv (by ring)
  refine ⟨fun x => ⟨h x, hasDerivAt_const x A⟩, fun hR x => ?_, fun e x _ => ⟨h x, (hasDerivAt_const x A).congr_deriv (by linarith [e x])⟩⟩
  have := (hR x (mem_univ x)).2.unique (hasDerivAt_const x A)
  linarith

/-- Korak 10: preizkus in asimptota 3x − 5.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak10
besedilo: »**Preizkus:** $y(0) = 5 - 5 = 0$; $y'(0) = 2 - 5 + 3 = 0$. Za velike $x$ člen z $e^{-x}$ izgine in rešitev se približuje premici $3x - 5$.« -/
theorem kk_korak10 : (5 + 2 * 0) * exp (-1 * 0) + 3 * 0 - 5 = (0 : ℝ) ∧ (2 - 5 - 2 * 0) * exp (-1 * 0) + 3 = (0 : ℝ) ∧
    Tendsto (fun x => ((5 + 2 * x) * exp (-1 * x) + 3 * x - 5) - (3 * x - 5)) atTop (𝓝 0) :=
  ⟨by norm_num, by norm_num, (n2_korak3.2 5 2).congr fun x => by ring⟩

/-- Splošna rešitev homogene enačbe.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#splosna-homogena
besedilo: »$$y_h = C_1 y_1 + C_2 y_2.$$« -/
theorem splosna_homogena {a b : ℝ} {u u₁ v v₁ : ℝ → ℝ} (hu : R a b (fun _ => 0) u u₁) (hv : R a b (fun _ => 0) v v₁)
    (hW : u 0 * v₁ 0 - u₁ 0 * v 0 ≠ 0) (y y₁ : ℝ → ℝ) :
    R a b (fun _ => 0) y y₁ ↔ ∃ C₁ C₂, ∀ x, y x = C₁ * u x + C₂ * v x ∧ y₁ x = C₁ * u₁ x + C₂ * v₁ x := zgh hu hv hW y y₁

example := splosna_homogena (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (by norm_num)
  (fun _ => 0) (fun _ => 0)

/-- Sistem v x₀ z W ≠ 0: homogeni ima le ničelno rešitev, sistem za začetna pogoja pa enolično.
pomozno -/
theorem sistem {u v u' v' c d : ℝ} (hW : u * v' - u' * v ≠ 0) : (∀ A B : ℝ, A * u + B * v = 0 → A * u' + B * v' = 0 → A = 0 ∧ B = 0) ∧
    ∃! C : ℝ × ℝ, C.1 * u + C.2 * v = c ∧ C.1 * u' + C.2 * v' = d := by
  have k : ∀ A B : ℝ, A * u + B * v = 0 → A * u' + B * v' = 0 → A = 0 ∧ B = 0 := fun A B h1 h2 =>
    ⟨(mul_eq_zero.1 (by linear_combination v' * h1 - v * h2 : A * (u * v' - u' * v) = 0)).resolve_right hW,
      (mul_eq_zero.1 (by linear_combination u * h2 - u' * h1 : B * (u * v' - u' * v) = 0)).resolve_right hW⟩
  refine ⟨k, ((c * v' - d * v) / (u * v' - u' * v), (u * d - u' * c) / (u * v' - u' * v)), ⟨?_, ?_⟩, ?_⟩
  · dsimp only; rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hW]; ring
  · dsimp only; rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hW]; ring
  · rintro ⟨A, B⟩ ⟨h1, h2⟩
    dsimp only at h1 h2
    rw [Prod.mk.injEq, eq_div_iff hW, eq_div_iff hW]
    exact ⟨by linear_combination v' * h1 - v * h2, by linear_combination u * h2 - u' * h1⟩

/-- Dokaz izreka o zgradbi: neodvisnost, sistem za konstanti in enoličnost.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#zgradba-dokaz
besedilo: »Neodvisnost: iz $C_1y_1 + C_2y_2 = 0$ na $I$ z odvajanjem sledi še $C_1y_1' + C_2y_2' = 0$; v točki $x_0$ je to sistem z determinanto $W(x_0) \neq 0$, zato $C_1 = C_2 = 0$. Naj bo $y$ poljubna rešitev. Sistem $C_1y_1(x_0) + C_2y_2(x_0) = y(x_0)$, $C_1y_1'(x_0) + C_2y_2'(x_0) = y'(x_0)$ ima determinanto $W(x_0) \neq 0$, zato enolično rešitev $C_1$, $C_2$. Funkciji $y$ in $C_1y_1 + C_2y_2$ rešita isti začetni problem, zato sta po izreku o enoličnosti enaki« -/
theorem zgradba_dokaz {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ y y₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) (hy : Res2 p q (fun _ => 0) I y y₁)
    {x₀ : ℝ} (h0 : x₀ ∈ I) (hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0) :
    (∀ A B : ℝ, (∀ x ∈ I, A * u x + B * v x = 0) → A * u₁ x₀ + B * v₁ x₀ = 0 ∧ A = 0 ∧ B = 0) ∧
    (∃! C : ℝ × ℝ, C.1 * u x₀ + C.2 * v x₀ = y x₀ ∧ C.1 * u₁ x₀ + C.2 * v₁ x₀ = y₁ x₀) ∧
    ∀ C₁ C₂ : ℝ, C₁ * u x₀ + C₂ * v x₀ = y x₀ → C₁ * u₁ x₀ + C₂ * v₁ x₀ = y₁ x₀ → ∀ x ∈ I, y x = C₁ * u x + C₂ * v x := by
  refine ⟨fun A B h => ?_, (sistem hW).2, fun A B h1 h2 x hx => ?_⟩
  · obtain ⟨rfl, rfl⟩ := ((zgradba hI hc hp hq hu hv h0).2.2 hW).1 A B h
    exact ⟨by ring, rfl, rfl⟩
  · exact (enol hI hc hp hq hy (superpozicija hu hv A B) h0 h1.symm h2.symm x hx).1

example := (zgradba_dokaz isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (mem_univ 0) (by norm_num)).2.2 1 0
  (by norm_num) (by norm_num)

/-- Naloga 3, korak 3: dokaz zgradbe.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#n3-korak3
besedilo: »Dokaz zgradbe: iz $C_1y_1 + C_2y_2 = 0$ sledi tudi $C_1y_1' + C_2y_2' = 0$, sistem v $x_0$ ima determinanto $W(x_0) \neq 0$, zato $C_1 = C_2 = 0$ (neodvisnost). Za poljubno rešitev $y$ ima sistem za $C_1$, $C_2$ v točki $x_0$ determinanto $W(x_0) \neq 0$, zato rešitev; $y$ in $C_1y_1 + C_2y_2$ imata enaka začetna pogoja, po izreku o enoličnosti sta enaki.« -/
theorem n3_korak3 {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q : ℝ → ℝ} (hp : ContinuousOn p I) (hq : ContinuousOn q I)
    {u u₁ v v₁ y y₁ : ℝ → ℝ} (hu : Res2 p q (fun _ => 0) I u u₁) (hv : Res2 p q (fun _ => 0) I v v₁) (hy : Res2 p q (fun _ => 0) I y y₁)
    {x₀ : ℝ} (h0 : x₀ ∈ I) (hW : u x₀ * v₁ x₀ - u₁ x₀ * v x₀ ≠ 0) :
    (∀ A B : ℝ, (∀ x ∈ I, A * u x + B * v x = 0) → A * u₁ x₀ + B * v₁ x₀ = 0 ∧ A = 0 ∧ B = 0) ∧
    ∃ C₁ C₂ : ℝ, C₁ * u x₀ + C₂ * v x₀ = y x₀ ∧ C₁ * u₁ x₀ + C₂ * v₁ x₀ = y₁ x₀ ∧ ∀ x ∈ I, y x = C₁ * u x + C₂ * v x := by
  obtain ⟨a, ⟨C, ⟨h1, h2⟩, -⟩, c⟩ := zgradba_dokaz hI hc hp hq hu hv hy h0 hW
  exact ⟨a, C.1, C.2, h1, h2, c C.1 C.2 h1 h2⟩

example := n3_korak3 isOpen_univ isPreconnected_univ continuousOn_const continuousOn_const (r_exp (a := 0) (b := -1) (l := 1) (by norm_num))
  (r_exp (a := 0) (b := -1) (l := -1) (by norm_num)) (r_exp (a := 0) (b := -1) (l := 1) (by norm_num)) (mem_univ 0) (by norm_num)

/-- Dve negativni ničli −1 in −3: rešitev gre k 0 in največ enkrat seka os.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#dve-negativni
besedilo: »(na primer $-1$ in $-3$): graf se brez nihanja približuje osi $x$; največ enkrat preseka os« -/
theorem dve_negativni {A B : ℝ} (h : (A, B) ≠ (0, 0)) : R 4 3 (fun _ => 0) (fun x => A * exp (-1 * x) + B * exp (-3 * x))
      (fun x => A * (-1 * exp (-1 * x)) + B * (-3 * exp (-3 * x))) ∧
    Tendsto (fun x => A * exp (-1 * x) + B * exp (-3 * x)) atTop (𝓝 0) ∧
    ∀ s t : ℝ, A * exp (-1 * s) + B * exp (-3 * s) = 0 → A * exp (-1 * t) + B * exp (-3 * t) = 0 → s = t := by
  refine ⟨(s_realni (by norm_num) (by norm_num) (by norm_num) _ _).2 ⟨A, B, fun _ => ⟨rfl, rfl⟩⟩, ?_, fun s t h1 h2 => ?_⟩
  · simpa using ((lim_exp (l := -1) (by norm_num)).const_mul A).add ((lim_exp (l := -3) (by norm_num)).const_mul B)
  · have e : ∀ x, A * exp (-1 * x) + B * exp (-3 * x) = exp (-1 * x) * (A + B * exp (-2 * x)) := fun x => by
      rw [show -3 * x = -1 * x + -2 * x by ring, exp_add]; ring
    rw [e] at h1 h2
    have k1 := (mul_eq_zero.1 h1).resolve_left (exp_pos _).ne'
    have k2 := (mul_eq_zero.1 h2).resolve_left (exp_pos _).ne'
    have hB : B ≠ 0 := by
      rintro rfl
      exact h (by rw [zero_mul, add_zero] at k1; rw [k1])
    have := mul_left_cancel₀ hB (by linarith : B * exp (-2 * s) = B * exp (-2 * t))
    linarith [exp_injective this]

example := (dve_negativni (A := 1) (B := 0) (by simp)).2.2
example := (dve_negativni (A := 1) (B := -1) (by simp)).2.2 0 0 (by norm_num) (by norm_num)

/-- Korak 3: 0 ni ničla karakteristične enačbe, nastavek Ax + B.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#kk-korak3
besedilo: »število $0$ ni ničla, zato $k = 0$ in $y_p = Ax + B$.« -/
theorem kk_korak3 : (0 : ℝ) ^ 2 + 2 * 0 + 1 ≠ 0 ∧ ∃ A B : ℝ, R 2 1 (fun x => 3 * x + 1) (fun x => A * x + B) (fun _ => A) :=
  ⟨by norm_num, 3, -5, ((kk_korak4 3 (-5)).2).2 fun x => by ring⟩

/-- Ničli −2 ± 3i: naslednje presečišče z osjo je natanko π/3 za prejšnjim, to je polovica nihajnega časa 2π/3.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#razmik-presecisc
besedilo: »Razmik med zaporednima presečiščema z osjo je polovica nihajnega časa, $\frac{\pi}{3}$.« -/
theorem razmik_presecisc {C₁ C₂ x : ℝ} (hC : (C₁, C₂) ≠ (0, 0)) (h : exp (-2 * x) * (C₁ * cos (3 * x) + C₂ * sin (3 * x)) = 0) :
    IsLeast {z | x < z ∧ exp (-2 * z) * (C₁ * cos (3 * z) + C₂ * sin (3 * z)) = 0} (x + π / 3) ∧ π / 3 = 2 * π / 3 / 2 := by
  refine ⟨⟨⟨by linarith [pi_pos], (razmik_nicel three_pos hC h _).2 ⟨1, by simp⟩⟩, fun z ⟨hz, h0⟩ => ?_⟩, by ring⟩
  obtain ⟨k, rfl⟩ := (razmik_nicel three_pos hC h z).1 h0
  have hp : 0 < π / 3 := by positivity
  have hk : 0 < (k : ℝ) := pos_of_mul_pos_left (by linarith : 0 < (k : ℝ) * (π / 3)) hp.le
  have : (1 : ℝ) ≤ k := by exact_mod_cast Int.cast_pos.1 hk
  nlinarith

example := razmik_presecisc (C₁ := 0) (C₂ := 1) (x := 0) (by simp) (by simp)

/-- Resonanca brez dušenja: mẍ + kx = F₀ cos ω₀t, ω₀ = √(k/m), ima rešitev F₀/(2mω₀)·t·sin ω₀t; ovojnica F₀t/(2mω₀) raste linearno in je dosežena v vsakem nihaju.
trditev: UNI-ULFKKT-MAT/linearne-diferencialne-enacbe-drugega-reda#resonanca-linearno
besedilo: »Brez dušenja in pri $\Omega = \omega_0$ amplituda raste linearno s časom (nastavek s faktorjem $t$).« -/
theorem resonanca_linearno {m k F w : ℝ} (hm : 0 < m) (hk : 0 < k) (hF : 0 < F) (hw : w = √(k / m)) :
    R 0 (k / m) (fun t => F / m * cos (w * t)) (fun t => F / (2 * m * w) * t * sin (w * t))
      (fun t => F / (2 * m * w) * sin (w * t) + F / (2 * m * w) * w * t * cos (w * t)) ∧ 0 < F / (2 * m * w) ∧
    (∀ t ≥ 0, |F / (2 * m * w) * t * sin (w * t)| ≤ F / (2 * m * w) * t) ∧
    ∀ n : ℕ, sin (w * ((π / 2 + n * (2 * π)) / w)) = 1 := by
  have w0 : 0 < w := hw ▸ sqrt_pos.2 (div_pos hk hm)
  have w2 : k / m = w ^ 2 := by rw [hw, sq_sqrt (div_pos hk hm).le]
  have a0 : 0 < F / (2 * m * w) := by positivity
  have ae : F / m = 2 * (F / (2 * m * w)) * w := by field_simp
  rw [w2, ae]
  generalize F / (2 * m * w) = a at a0
  refine ⟨fun t _ => ⟨?_, ?_⟩, a0, fun t ht => ?_, fun n => ?_⟩
  · exact (((hasDerivAt_id' t).const_mul a).mul (hsin w t)).congr_deriv (by ring)
  · exact (((hsin w t).const_mul a).add (((hasDerivAt_id' t).const_mul (a * w)).mul (hcos w t))).congr_deriv (by ring)
  · rw [abs_mul, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity) (abs_sin_le_one _)
  · rw [mul_div_cancel₀ _ w0.ne', sin_add_nat_mul_two_pi, sin_pi_div_two]

example := resonanca_linearno (m := 1) (k := 4) (F := 1) one_pos four_pos one_pos rfl

end Evklid.Lekcije.UNI_ULFKKT_MAT.LinearneDiferencialneEnacbeDrugegaReda
