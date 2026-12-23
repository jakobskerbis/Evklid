/-
vir: content/lessons/UNI-ULFKKT-MAT/uporaba-odvoda.md
sha256: a0751fb433dce657a83ee81677a400caa962e218c90790a7ad6ec443a91e352f
Model: funkcije so ℝ → ℝ, `deriv f` je odvod, »(f)' = d v x« je `HasDerivAt f d x`. Enote so izpuščene; ≈ je dokazan z
mejo napake. Prostornina pločevinke je 1000, polmer r > 0.
Prevoj je zapisan kot točka, kjer f'' spremeni predznak. Taylorjeva formula z ostankom je dokazana za f razreda Cⁿ⁺¹ na odprti
množici, ki vsebuje interval med a in x (lekcija zahteva le odvode do reda n + 1 na intervalu).
Ni v Leanu: L'Hospitalovo pravilo pri ∞/∞ oziroma lim |g| = ∞ (Mathlib ga nima; dokazan je primer 0/0, limita x²e⁻ˣ je dokazana
neposredno), izpeljava koeficientov in enoličnost Taylorjevega polinoma, Taylorjeve vrste, primer funkcije e^(−1/x²), test s prvim
odvodom v delu »če predznaka ne spremeni, ekstrema ni«, koraki dokazov Rollovega in Fermatovega izreka (izreka sta dokazana), približni koordinati prevojev x²e⁻ˣ, negotovost pH ≈ 0,009, embalaža s splošno prostornino V (r = ∛(V/2π),
h = 2r; dokazano za V = 1000), titracijske in reaktorske zgodbe, risbe, navodila za skiciranje in optimizacijo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.UporabaOdvoda

open Filter Topology Set

/-! ## Razlaga 1: Rolle in Lagrange -/

/-- Rollov izrek za f, zvezno na [a, b] in odvedljivo na (a, b).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#rolle
besedilo: »**Rollov izrek:** če je $f(a) = f(b)$, obstaja $\xi \in (a, b)$ z $f'(\xi) = 0$.« -/
theorem rolle {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (_hd : DifferentiableOn ℝ f (Ioo a b)) (h : f a = f b) : ∃ ξ ∈ Ioo a b, deriv f ξ = 0 :=
  exists_deriv_eq_zero hab hc h

example := rolle (f := fun x => x * (1 - x)) (a := 0) (b := 1) one_pos (by fun_prop) (by fun_prop) (by norm_num)

/-- Lagrangeov izrek o srednji vrednosti.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#lagrange
besedilo: »$$f'(\xi) = \frac{f(b) - f(a)}{b - a}.$$« -/
theorem lagrange {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) :=
  exists_deriv_eq_slope f hab hc hd

example := lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- Pomožna funkcija φ: φ(a) = φ(b) = f(a), po Rollu φ'(ξ) = 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#dokaz-lagrange
besedilo: »Funkcija $\varphi(x) = f(x) - \frac{f(b) - f(a)}{b - a}(x - a)$ je zvezna na $[a, b]$, odvedljiva na $(a, b)$ in $\varphi(a) = \varphi(b) = f(a)$. Po Rollovem izreku obstaja $\xi$ z $0 = \varphi'(\xi) = f'(\xi) - \frac{f(b) - f(a)}{b - a}$. $\square$« -/
theorem dokaz_lagrange {f φ : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) (hφ : ∀ x, φ x = f x - (f b - f a) / (b - a) * (x - a)) :
    ContinuousOn φ (Icc a b) ∧ DifferentiableOn ℝ φ (Ioo a b) ∧ φ a = f a ∧ φ b = f a ∧
    ∃ ξ ∈ Ioo a b, deriv φ ξ = 0 ∧ deriv φ ξ = deriv f ξ - (f b - f a) / (b - a) := by
  have hb : b - a ≠ 0 := sub_ne_zero.2 hab.ne'
  obtain rfl : φ = fun x => f x - (f b - f a) / (b - a) * (x - a) := funext hφ
  have c : ContinuousOn (fun x => f x - (f b - f a) / (b - a) * (x - a)) (Icc a b) := hc.sub (by fun_prop)
  have d : DifferentiableOn ℝ (fun x => f x - (f b - f a) / (b - a) * (x - a)) (Ioo a b) := hd.sub (by fun_prop)
  have e1 : f a - (f b - f a) / (b - a) * (a - a) = f a := by simp
  have e2 : f b - (f b - f a) / (b - a) * (b - a) = f a := by rw [div_mul_cancel₀ _ hb]; ring
  obtain ⟨ξ, hξ, h⟩ := rolle hab c d (e1.trans e2.symm)
  refine ⟨c, d, e1, e2, ξ, hξ, h, ?_⟩
  have h1 := (hd.differentiableAt (Ioo_mem_nhds hξ.1 hξ.2)).hasDerivAt
  have h2 := h1.sub (((hasDerivAt_id' ξ).sub_const a).const_mul ((f b - f a) / (b - a)))
  rw [mul_one] at h2
  exact h2.deriv

example := dokaz_lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn (fun _ => rfl)

/-- f' > 0 v notranjosti intervala I ⇒ f na I strogo narašča.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#monotonost-narasca
besedilo: »Če je $f' > 0$ v notranjosti $I$, je $f$ na $I$ strogo naraščajoča,« -/
theorem monotonost_narasca {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hc : ContinuousOn f I)
    (h : ∀ x ∈ interior I, 0 < deriv f x) : StrictMonoOn f I := strictMonoOn_of_deriv_pos hI hc h

example := monotonost_narasca (f := Real.exp) convex_univ Real.continuous_exp.continuousOn
  (fun x _ => by rw [Real.deriv_exp]; exact Real.exp_pos x)

/-- f' < 0 v notranjosti intervala I ⇒ f na I strogo pada.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#monotonost-pada
besedilo: »če je $f' < 0$, je $f$ strogo padajoča,« -/
theorem monotonost_pada {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hc : ContinuousOn f I)
    (h : ∀ x ∈ interior I, deriv f x < 0) : StrictAntiOn f I := strictAntiOn_of_deriv_neg hI hc h

example := monotonost_pada (f := fun x => -x) convex_univ continuous_neg.continuousOn (fun x _ => by simp)

/-- f' = 0 v notranjosti intervala I ⇒ f je na I konstantna.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#konstantna
besedilo: »če je $f' = 0$, je $f$ konstantna.« -/
theorem konstantna {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hc : ContinuousOn f I)
    (hd : DifferentiableOn ℝ f (interior I)) (h : ∀ x ∈ interior I, deriv f x = 0) :
    ∀ x ∈ I, ∀ y ∈ I, f x = f y := by
  have m := monotoneOn_of_deriv_nonneg hI hc hd fun x hx => (h x hx).ge
  have a := antitoneOn_of_deriv_nonpos hI hc hd fun x hx => (h x hx).le
  intro x hx y hy
  rcases le_total x y with k | k
  · exact le_antisymm (m hx hy k) (a hx hy k)
  · exact le_antisymm (a hy hx k) (m hy hx k)

example := konstantna (f := fun _ => 1) convex_univ continuousOn_const (differentiableOn_const 1) (by simp)

/-- x³ strogo narašča, a f'(0) = 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#obrat-kub
besedilo: »Obrat ne velja strogo: $x^3$ je strogo naraščajoča, a $f'(0) = 0$« -/
theorem obrat_kub : (StrictMono fun x : ℝ => x ^ 3) ∧ HasDerivAt (fun x : ℝ => x ^ 3) 0 0 :=
  ⟨Odd.strictMono_pow (by decide), by simpa using hasDerivAt_pow 3 (0 : ℝ)⟩

/-- |f(b) − f(a)| ≤ M|b − a|, če je |f'| ≤ M na (a, b).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#ocena-spremembe
besedilo: »Iz Lagrangeovega izreka sledi tudi ocena $|f(b) - f(a)| \le M |b - a|$, kjer je $M$ zgornja meja za $|f'|$.« -/
theorem ocena_spremembe {f : ℝ → ℝ} {a b M : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) (hM : ∀ x ∈ Ioo a b, |deriv f x| ≤ M) : |f b - f a| ≤ M * |b - a| := by
  obtain ⟨ξ, hξ, h⟩ := lagrange hab hc hd
  have e : f b - f a = deriv f ξ * (b - a) := by rw [h, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]
  rw [e, abs_mul]
  exact mul_le_mul_of_nonneg_right (hM ξ hξ) (abs_nonneg _)

example := ocena_spremembe (f := Real.sin) (a := 0) (b := 1) (M := 1) one_pos Real.continuous_sin.continuousOn
  Real.differentiable_sin.differentiableOn (fun x _ => by rw [Real.deriv_sin]; exact Real.abs_cos_le_one x)

/-! ## Razlaga 2–6 -/

/-- Fermatov izrek: v lokalnem ekstremu je odvod 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#fermat
besedilo: »naj bo $x_0$ notranja točka definicijskega območja, $f$ odvedljiva v $x_0$ in naj ima $f$ v $x_0$ lokalni ekstrem; potem je $f'(x_0) = 0$.« -/
theorem fermat {f : ℝ → ℝ} {x₀ d : ℝ} (h : IsLocalMax f x₀ ∨ IsLocalMin f x₀) (hd : HasDerivAt f d x₀) : d = 0 :=
  h.elim (fun h => h.hasDerivAt_eq_zero hd) fun h => h.hasDerivAt_eq_zero hd

example := fermat (f := fun x => x ^ 2) (x₀ := 0) (d := 0) (Or.inr (Eventually.of_forall fun x => by simp [sq_nonneg]))
  (by simpa using hasDerivAt_pow 2 (0 : ℝ))

/-- x³ v 0 nima ekstrema.
pomozno -/
theorem kub_brez : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 := by
  refine ⟨obrat_kub.2, fun h => ?_, fun h => ?_⟩
  · obtain ⟨e, he, k⟩ := Metric.eventually_nhds_iff.1 h
    have := k (y := e / 2) (by rw [Real.dist_eq, sub_zero, abs_of_pos (by linarith)]; linarith)
    have p : 0 < (e / 2) ^ 3 := by positivity
    norm_num at this p; linarith
  · obtain ⟨e, he, k⟩ := Metric.eventually_nhds_iff.1 h
    have := k (y := -(e / 2)) (by rw [Real.dist_eq, sub_zero, abs_neg, abs_of_pos (by linarith)]; linarith)
    have p : 0 < (e / 2) ^ 3 := by positivity
    have q : (-(e / 2)) ^ 3 = -(e / 2) ^ 3 := by ring
    simp only [q] at this; norm_num at this p; linarith

/-- f(x) = x³ ima f'(0) = 0, a v 0 ni ekstrema.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#nicla-ni-ekstrem
besedilo: »$f(x) = x^3$ ima $f'(0) = 0$, a v $0$ nima ekstrema« -/
theorem nicla_ni_ekstrem : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 := kub_brez

/-- Drugi odvod x² v 0 je pozitiven.
pomozno -/
theorem kvadrat_drugi : deriv (deriv fun x : ℝ => x ^ 2) 0 > 0 := by
  have h : (deriv fun x : ℝ => x ^ 2) = fun x => 2 * x := by ext x; simp
  rw [h, ((hasDerivAt_id' (0 : ℝ)).const_mul 2).deriv]; norm_num

/-- Test z drugim odvodom.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#drugi-odvod
besedilo: »če je $f'(x_0) = 0$ in $f''(x_0) < 0$, je tam lokalni maksimum; če je $f''(x_0) > 0$, lokalni minimum« -/
theorem drugi_odvod {f : ℝ → ℝ} {x₀ : ℝ} (hc : ContinuousAt f x₀) (h : deriv f x₀ = 0) :
    (deriv (deriv f) x₀ < 0 → IsLocalMax f x₀) ∧ (deriv (deriv f) x₀ > 0 → IsLocalMin f x₀) :=
  ⟨fun k => isLocalMax_of_deriv_deriv_neg k h hc, fun k => isLocalMin_of_deriv_deriv_pos k h hc⟩

example := (drugi_odvod (f := fun x : ℝ => x ^ 2) (x₀ := 0) (by fun_prop) (by simp)).2 kvadrat_drugi
example := (drugi_odvod (f := fun x : ℝ => -x ^ 2) (x₀ := 0) (by fun_prop) (by simp)).1 (by simp)

/-- f'' > 0 ⇒ konveksna, f'' < 0 ⇒ konkavna.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#konveksnost
besedilo: »Če je $f'' > 0$ na intervalu, je $f$ tam **konveksna**« -/
theorem konveksnost {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hc : ContinuousOn f I) :
    ((∀ x ∈ interior I, 0 < deriv^[2] f x) → ConvexOn ℝ I f) ∧
    ((∀ x ∈ interior I, deriv^[2] f x < 0) → ConcaveOn ℝ I f) :=
  ⟨fun h => (strictConvexOn_of_deriv2_pos hI hc h).convexOn, fun h => (strictConcaveOn_of_deriv2_neg hI hc h).concaveOn⟩

example := (konveksnost (f := Real.exp) convex_univ Real.continuous_exp.continuousOn).1
  (fun x _ => by rw [Real.iter_deriv_exp]; exact Real.exp_pos x)
example := (konveksnost (f := fun x : ℝ => -x ^ 2) convex_univ (by fun_prop)).2 (fun x _ => by simp)

/-- Cauchyjev izrek.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#cauchy
besedilo: »če sta $f$ in $g$ zvezni na $[a, b]$ in odvedljivi na $(a, b)$, obstaja $\xi \in (a, b)$ z $\big(f(b) - f(a)\big)g'(\xi) = \big(g(b) - g(a)\big)f'(\xi)$.« -/
theorem cauchy {f g : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (df : DifferentiableOn ℝ f (Ioo a b)) (dg : DifferentiableOn ℝ g (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, (f b - f a) * deriv g ξ = (g b - g a) * deriv f ξ := by
  obtain ⟨c, hc, h⟩ := exists_ratio_deriv_eq_ratio_slope f hab hf df g hg dg
  exact ⟨c, hc, h.symm⟩

example := cauchy (f := Real.exp) (g := fun x => x) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  continuousOn_id Real.differentiable_exp.differentiableOn differentiableOn_id

/-- x ln x → 0 z desne in preoblikovanja za x > 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#x-ln-x
besedilo: »$\lim_{x \to 0^+} x \ln x = \lim \frac{\ln x}{1/x} = \lim \frac{1/x}{-1/x^2} = \lim (-x) = 0$« -/
theorem x_ln_x : Tendsto (fun x : ℝ => x * Real.log x) (𝓝[>] 0) (𝓝 0) ∧
    (∀ x : ℝ, 0 < x → x * Real.log x = Real.log x / (1 / x) ∧ 1 / x / (-(1 / x ^ 2)) = -x) ∧
    Tendsto (fun x : ℝ => 1 / x / (-(1 / x ^ 2))) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (fun x : ℝ => -x) (𝓝[>] 0) (𝓝 0) := by
  have h : ∀ x : ℝ, 0 < x → x * Real.log x = Real.log x / (1 / x) ∧ 1 / x / (-(1 / x ^ 2)) = -x := fun x hx => by
    constructor <;> field_simp
  have n : Tendsto (fun x : ℝ => -x) (𝓝[>] 0) (𝓝 0) := by
    have : ContinuousAt (fun x : ℝ => -x) 0 := by fun_prop
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  refine ⟨?_, h, n.congr' ?_, n⟩
  · have := (Real.continuous_mul_log).tendsto 0
    simpa using this.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  · filter_upwards [self_mem_nhdsWithin] with x hx using (h x hx).2.symm

example := x_ln_x.2.1 1 one_pos

/-! ## Primer 1 -/

/-- Funkcija iz Primera 1. -/
def f1 (x : ℝ) : ℝ := x ^ 3 - 3 * x ^ 2 - 9 * x + 5

/-- Prvi in drugi odvod f1.
pomozno -/
theorem f1_odvoda : (∀ x, HasDerivAt f1 (3 * x ^ 2 - 6 * x - 9) x) ∧
    ∀ x : ℝ, HasDerivAt (fun x => 3 * x ^ 2 - 6 * x - 9) (6 * x - 6) x := by
  refine ⟨fun x => ?_, fun x => ?_⟩
  · show HasDerivAt (fun x => x ^ 3 - 3 * x ^ 2 - 9 * x + 5) _ x
    convert (((hasDerivAt_pow 3 x).sub ((hasDerivAt_pow 2 x).const_mul 3)).sub
      ((hasDerivAt_id' x).const_mul 9)).add_const 5 using 1
    norm_num; ring
  · convert (((hasDerivAt_pow 2 x).const_mul 3).sub ((hasDerivAt_id' x).const_mul 6)).sub_const 9 using 1
    norm_num; ring

/-- Odvod f1 kot funkcija.
pomozno -/
theorem f1_deriv : deriv f1 = fun x => 3 * x ^ 2 - 6 * x - 9 := funext fun x => (f1_odvoda.1 x).deriv

/-- Drugi odvod f1 kot funkcija.
pomozno -/
theorem f1_deriv2 (x : ℝ) : deriv (deriv f1) x = 6 * x - 6 := by rw [f1_deriv]; exact (f1_odvoda.2 x).deriv

/-- f1 je zvezna.
pomozno -/
theorem f1_zv : Continuous f1 := by unfold f1; fun_prop

/-- Odvod, razcep in stacionarni točki.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-stacionarni
besedilo: »$f'(x) = 3x^2 - 6x - 9 = 3(x^2 - 2x - 3) = 3(x - 3)(x + 1)$; stacionarni točki sta $x = -1$ in $x = 3$.« -/
theorem primer1_stacionarni : (∀ x, HasDerivAt f1 (3 * x ^ 2 - 6 * x - 9) x) ∧
    (∀ x : ℝ, 3 * x ^ 2 - 6 * x - 9 = 3 * (x ^ 2 - 2 * x - 3) ∧
      3 * (x ^ 2 - 2 * x - 3) = 3 * (x - 3) * (x + 1)) ∧ ∀ x, deriv f1 x = 0 ↔ x = -1 ∨ x = 3 := by
  refine ⟨f1_odvoda.1, fun x => ⟨by ring, by ring⟩, fun x => ?_⟩
  rw [f1_deriv]
  constructor
  · intro h
    have : (x + 1) * (x - 3) = 0 := by linear_combination h / 3
    rcases mul_eq_zero.1 this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Predznak odvoda; f narašča na (−∞, −1) in (3, ∞), pada na (−1, 3).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-monotonost
besedilo: »Predznak $f'$: pozitiven za $x < -1$, negativen za $-1 < x < 3$, pozitiven za $x > 3$. Funkcija narašča na $(-\infty, -1)$ in $(3, \infty)$, pada na $(-1, 3)$.« -/
theorem primer1_monotonost : (∀ x < -1, 0 < deriv f1 x) ∧ (∀ x, -1 < x ∧ x < 3 → deriv f1 x < 0) ∧
    (∀ x > 3, 0 < deriv f1 x) ∧ StrictMonoOn f1 (Iio (-1)) ∧ StrictMonoOn f1 (Ioi 3) ∧ StrictAntiOn f1 (Ioo (-1) 3) := by
  have a : ∀ x < -1, 0 < deriv f1 x := fun x hx => by rw [f1_deriv]; nlinarith
  have b : ∀ x, -1 < x ∧ x < 3 → deriv f1 x < 0 := fun x hx => by rw [f1_deriv]; nlinarith [hx.1, hx.2]
  have c : ∀ x > 3, 0 < deriv f1 x := fun x hx => by rw [f1_deriv]; nlinarith
  refine ⟨a, b, c, strictMonoOn_of_deriv_pos (convex_Iio _) f1_zv.continuousOn fun x hx => a x (interior_subset hx),
    strictMonoOn_of_deriv_pos (convex_Ioi _) f1_zv.continuousOn fun x hx => c x (interior_subset hx),
    strictAntiOn_of_deriv_neg (convex_Ioo _ _) f1_zv.continuousOn fun x hx => b x (interior_subset hx)⟩

example := primer1_monotonost.1 (-2) (by norm_num)
example := primer1_monotonost.2.1 0 (by norm_num)
example := primer1_monotonost.2.2.1 4 (by norm_num)

/-- f''(x) = 6x − 6, f''(−1) = −12 < 0, lokalni maksimum f(−1) = 10.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-maksimum
besedilo: »$f''(x) = 6x - 6$; $f''(-1) = -12 < 0$, zato je v $x = -1$ lokalni maksimum $f(-1) = -1 - 3 + 9 + 5 = 10$.« -/
theorem primer1_maksimum : (∀ x, deriv (deriv f1) x = 6 * x - 6) ∧ (6 : ℝ) * (-1) - 6 = -12 ∧ (-12 : ℝ) < 0 ∧
    IsLocalMax f1 (-1) ∧ f1 (-1) = -1 - 3 + 9 + 5 ∧ (-1 : ℝ) - 3 + 9 + 5 = 10 := by
  refine ⟨f1_deriv2, by norm_num, by norm_num, ?_, by norm_num [f1], by norm_num⟩
  refine isLocalMax_of_deriv_deriv_neg ?_ (by rw [f1_deriv]; norm_num) f1_zv.continuousAt
  rw [f1_deriv2]; norm_num

/-- f''(3) = 12 > 0, lokalni minimum f(3) = −22.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-minimum
besedilo: »$f''(3) = 12 > 0$, zato je v $x = 3$ lokalni minimum $f(3) = 27 - 27 - 27 + 5 = -22$.« -/
theorem primer1_minimum : deriv (deriv f1) 3 = 12 ∧ (12 : ℝ) > 0 ∧ IsLocalMin f1 3 ∧ f1 3 = 27 - 27 - 27 + 5 ∧
    (27 : ℝ) - 27 - 27 + 5 = -22 := by
  have e : deriv (deriv f1) 3 = 12 := by rw [f1_deriv2]; norm_num
  refine ⟨e, by norm_num, ?_, by norm_num [f1], by norm_num⟩
  exact isLocalMin_of_deriv_deriv_pos (by rw [e]; norm_num) (by rw [f1_deriv]; norm_num) f1_zv.continuousAt

/-- f'' = 0 natanko v x = 1, kjer spremeni predznak; f(1) = −6.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-prevoj
besedilo: »$f''(x) = 0$ pri $x = 1$, kjer $f''$ spremeni predznak; prevoj je v točki $(1, f(1)) = (1, -6)$.« -/
theorem primer1_prevoj : (∀ x, deriv (deriv f1) x = 0 ↔ x = 1) ∧ (∀ x < 1, deriv (deriv f1) x < 0) ∧
    (∀ x > 1, deriv (deriv f1) x > 0) ∧ f1 1 = -6 := by
  refine ⟨fun x => ?_, fun x hx => ?_, fun x hx => ?_, by norm_num [f1]⟩ <;> rw [f1_deriv2]
  · constructor <;> intro h <;> linarith
  · linarith
  · linarith

example := primer1_prevoj.2.1 0 one_pos
example := primer1_prevoj.2.2.1 2 (by norm_num)

/-- Ekstrema, prevoj (f'' v x = 1 spremeni predznak) in padanje na (−1, 3).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer1-odgovor
besedilo: »Odgovor: lokalni maksimum $T_{\max}(-1, 10)$, lokalni minimum $T_{\min}(3, -22)$, prevoj $P(1, -6)$; funkcija pada na $(-1, 3)$ in drugod narašča.« -/
theorem primer1_odgovor : (IsLocalMax f1 (-1) ∧ f1 (-1) = 10) ∧ (IsLocalMin f1 3 ∧ f1 3 = -22) ∧
    ((∀ x < 1, deriv (deriv f1) x < 0) ∧ (∀ x > 1, deriv (deriv f1) x > 0) ∧ f1 1 = -6) ∧
    StrictAntiOn f1 (Ioo (-1) 3) ∧ StrictMonoOn f1 (Iio (-1)) ∧ StrictMonoOn f1 (Ioi 3) :=
  ⟨⟨primer1_maksimum.2.2.2.1, by norm_num [f1]⟩, ⟨primer1_minimum.2.2.1, by norm_num [f1]⟩, primer1_prevoj.2,
    primer1_monotonost.2.2.2.2.2, primer1_monotonost.2.2.2.1, primer1_monotonost.2.2.2.2.1⟩

example := primer1_odgovor.2.2.1.1 0 one_pos
example := primer1_odgovor.2.2.1.2.1 2 one_lt_two

/-! ## Primer 2 -/

/-- Če je |F(x) − L| ≤ C|x| za 0 < |x| ≤ 1, gre F(x) proti L, ko gre x → 0.
pomozno -/
theorem stisni {F : ℝ → ℝ} {L C : ℝ} (h : ∀ x : ℝ, x ≠ 0 → |x| ≤ 1 → |F x - L| ≤ C * |x|) :
    Tendsto F (𝓝[≠] 0) (𝓝 L) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have t : Tendsto (fun x : ℝ => C * |x|) (𝓝[≠] 0) (𝓝 0) := by
    have : ContinuousAt (fun x : ℝ => C * |x|) 0 := by fun_prop
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))
  refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ t
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Metric.closedBall_mem_nhds (0 : ℝ) one_pos)] with x hx h1
  refine h x hx ?_
  simpa using h1

/-- (eˣ − 1 − x)/x² → 1/2.
pomozno -/
theorem lim2 : Tendsto (fun x : ℝ => (Real.exp x - 1 - x) / x ^ 2) (𝓝[≠] 0) (𝓝 (1 / 2)) := by
  refine stisni (C := 4 / 18) fun x hx h1 => ?_
  have b := Real.exp_bound h1 (n := 3) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at b
  have e : (Real.exp x - 1 - x) / x ^ 2 - 1 / 2 = (Real.exp x - (1 + x + x ^ 2 / 2)) / x ^ 2 := by
    field_simp; ring
  rw [e, abs_div, abs_of_pos (by positivity : 0 < x ^ 2), div_le_iff₀ (by positivity)]
  calc _ ≤ _ := b
    _ = _ := by rw [← sq_abs x]; ring

/-- (eˣ − 1)/(2x) → 1/2 in eˣ/2 → 1/2.
pomozno -/
theorem lim2b : Tendsto (fun x : ℝ => (Real.exp x - 1) / (2 * x)) (𝓝[≠] 0) (𝓝 (1 / 2)) ∧
    Tendsto (fun x : ℝ => Real.exp x / 2) (𝓝[≠] 0) (𝓝 (1 / 2)) := by
  constructor
  · have h := (hasDerivAt_iff_tendsto_slope_zero.1 (Real.hasDerivAt_exp 0)).div_const 2
    rw [Real.exp_zero] at h
    refine h.congr fun x => ?_
    simp only [zero_add, smul_eq_mul]; rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring
  · have : ContinuousAt (fun x : ℝ => Real.exp x / 2) 0 := by fun_prop
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))

/-- Števec in imenovalec sta v 0 enaka 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer2-vstavimo
besedilo: »Pri $x = 0$: $f(0) = 1 - 1 - 0 = 0$ in $g(0) = 0$« -/
theorem primer2_vstavimo : Real.exp 0 - 1 - 0 = 1 - 1 - 0 ∧ (1 : ℝ) - 1 - 0 = 0 ∧ (0 : ℝ) ^ 2 = 0 := by simp

/-- Odvoda števca in imenovalca; pri x = 0 sta spet oba 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer2-prvic
besedilo: »Prvič odvajamo števec in imenovalec: $\frac{f'(x)}{g'(x)} = \frac{e^x - 1}{2x}$. Pri $x = 0$ je spet $\frac{0}{0}$.« -/
theorem primer2_prvic : (∀ x : ℝ, HasDerivAt (fun x => Real.exp x - 1 - x) (Real.exp x - 1) x ∧
    HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x) ∧ Real.exp 0 - 1 = 0 ∧ (2 : ℝ) * 0 = 0 :=
  ⟨fun x => ⟨((Real.hasDerivAt_exp x).sub_const 1).sub (hasDerivAt_id' x), by simpa using hasDerivAt_pow 2 x⟩,
    by simp, by simp⟩

/-- Drugi kvocient odvodov eˣ/2 je zvezen v 0 z vrednostjo 1/2.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer2-drugic
besedilo: »Drugič: $\frac{e^x}{2}$, kar je zvezno v $0$ in ima vrednost $\frac{1}{2}$.« -/
theorem primer2_drugic : (∀ x : ℝ, HasDerivAt (fun x => Real.exp x - 1) (Real.exp x) x ∧
    HasDerivAt (fun x : ℝ => 2 * x) 2 x) ∧ ContinuousAt (fun x : ℝ => Real.exp x / 2) 0 ∧ Real.exp 0 / 2 = 1 / 2 :=
  ⟨fun x => ⟨(Real.hasDerivAt_exp x).sub_const 1, by simpa using (hasDerivAt_id' x).const_mul 2⟩, by fun_prop, by simp⟩

/-- Vse tri limite so enake 1/2.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer2-obstoj
besedilo: »obstajata tudi prejšnji limiti in sta ji enaki« -/
theorem primer2_obstoj : Tendsto (fun x : ℝ => Real.exp x / 2) (𝓝[≠] 0) (𝓝 (1 / 2)) ∧
    Tendsto (fun x : ℝ => (Real.exp x - 1) / (2 * x)) (𝓝[≠] 0) (𝓝 (1 / 2)) ∧
    Tendsto (fun x : ℝ => (Real.exp x - 1 - x) / x ^ 2) (𝓝[≠] 0) (𝓝 (1 / 2)) := ⟨lim2b.2, lim2b.1, lim2⟩

/-- Limita je 1/2.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer2-odgovor
besedilo: »Odgovor: limita je $\frac{1}{2}$.« -/
theorem primer2_odgovor : Tendsto (fun x : ℝ => (Real.exp x - 1 - x) / x ^ 2) (𝓝[≠] 0) (𝓝 (1 / 2)) := lim2

/-! ## Primer 3 -/

/-- Odvod potence 1/(1 + x)ᵏ s koeficientom.
pomozno -/
theorem odvod_pot (c : ℝ) (k : ℕ) {x : ℝ} (hx : -1 < x) :
    HasDerivAt (fun x => c / (1 + x) ^ (k + 1)) (-(c * (k + 1)) / (1 + x) ^ (k + 2)) x := by
  have h0 : 1 + x ≠ 0 := by linarith
  have h := (hasDerivAt_const x c).div (((hasDerivAt_id' x).const_add 1).pow (k + 1)) (pow_ne_zero _ h0)
  convert h using 1
  show _ = (0 * (1 + x) ^ (k + 1) - c * (((k + 1 : ℕ) : ℝ) * (1 + x) ^ (k + 1 - 1) * 1)) / ((1 + x) ^ (k + 1)) ^ 2
  rw [Nat.add_sub_cancel, div_eq_div_iff (pow_ne_zero _ h0) (pow_ne_zero _ (pow_ne_zero _ h0))]
  push_cast; ring

/-- Odvod ln(1 + x).
pomozno -/
theorem odvod_ln {x : ℝ} (hx : -1 < x) : HasDerivAt (fun x => Real.log (1 + x)) (1 / (1 + x)) x :=
  ((hasDerivAt_id' x).const_add 1).log (by linarith)

/-- Prvi štirje odvodi ln(1 + x) za x > −1.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-odvodi
besedilo: »Odvodi: $f'(x) = \frac{1}{1 + x}$, $f''(x) = -\frac{1}{(1 + x)^2}$, $f'''(x) = \frac{2}{(1 + x)^3}$, $f^{(4)}(x) = -\frac{6}{(1 + x)^4}$.« -/
theorem primer3_odvodi {x : ℝ} (hx : -1 < x) : HasDerivAt (fun x => Real.log (1 + x)) (1 / (1 + x)) x ∧
    HasDerivAt (fun x : ℝ => 1 / (1 + x)) (-(1 / (1 + x) ^ 2)) x ∧
    HasDerivAt (fun x : ℝ => -(1 / (1 + x) ^ 2)) (2 / (1 + x) ^ 3) x ∧
    HasDerivAt (fun x : ℝ => 2 / (1 + x) ^ 3) (-(6 / (1 + x) ^ 4)) x := by
  refine ⟨odvod_ln hx, ?_, ?_, ?_⟩
  · convert odvod_pot 1 0 hx using 1
    · ext; simp
    · norm_num; ring
  · convert odvod_pot (-1) 1 hx using 1
    · ext; ring
    · norm_num
  · convert odvod_pot 2 2 hx using 1
    norm_num; ring

example := primer3_odvodi (x := 0) (by norm_num)

/-- Vrednosti odvodov v 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-vrednosti
besedilo: »Vrednosti v $0$: $f(0) = 0$, $f'(0) = 1$, $f''(0) = -1$, $f'''(0) = 2$.« -/
theorem primer3_vrednosti : Real.log (1 + 0) = 0 ∧ (1 : ℝ) / (1 + 0) = 1 ∧ -(1 / (1 + 0) ^ 2 : ℝ) = -1 ∧
    (2 : ℝ) / (1 + 0) ^ 3 = 2 := by norm_num

/-- Taylorjev polinom tretje stopnje za ln(1 + x). -/
noncomputable def T3 (x : ℝ) : ℝ := x - x ^ 2 / 2 + x ^ 3 / 3

/-- Taylorjev polinom četrte stopnje za ln(1 + x). -/
noncomputable def T4 (x : ℝ) : ℝ := T3 x - x ^ 4 / 4

/-- T₃(x) = 0 + x − x²/2! + 2x³/3!.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-t3
besedilo: »$T_3(x) = 0 + x - \frac{1}{2!}x^2 + \frac{2}{3!}x^3 = x - \frac{x^2}{2} + \frac{x^3}{3}$.« -/
theorem primer3_T3 (x : ℝ) : 0 + x - 1 / (Nat.factorial 2 : ℝ) * x ^ 2 + 2 / (Nat.factorial 3 : ℝ) * x ^ 3 =
    x - x ^ 2 / 2 + x ^ 3 / 3 ∧ T3 x = x - x ^ 2 / 2 + x ^ 3 / 3 := by
  refine ⟨?_, rfl⟩
  norm_num [Nat.factorial]; ring

/-- T₃(0,2) ≈ 0,182667.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-t3-vrednost
besedilo: »$T_3(0{,}2) = 0{,}2 - 0{,}02 + \frac{0{,}008}{3} \approx 0{,}2 - 0{,}02 + 0{,}002667 = 0{,}182667$.« -/
theorem primer3_T3_vrednost : T3 0.2 = 0.2 - 0.02 + 0.008 / 3 ∧ |(0.008 : ℝ) / 3 - 0.002667| < 0.0000005 ∧
    (0.2 : ℝ) - 0.02 + 0.002667 = 0.182667 := by norm_num [T3, abs_lt]

/-- Ocena izraza ostanka za ξ ∈ (0; 0,2).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-ocena
besedilo: »$(1 + \xi)^4 \ge 1$ za $\xi \in (0;\ 0{,}2)$« -/
theorem primer3_ocena {ξ : ℝ} (h : ξ ∈ Ioo (0 : ℝ) 0.2) : (1 + ξ) ^ 4 ≥ 1 ∧
    6 / ((1 + ξ) ^ 4 * (Nat.factorial 4 : ℝ)) * 0.2 ^ 4 ≤ 6 / 24 * 0.0016 ∧ (6 : ℝ) / 24 * 0.0016 = 0.0004 := by
  have a : (1 + ξ) ^ 4 ≥ 1 := one_le_pow₀ (by linarith [h.1])
  refine ⟨a, ?_, by norm_num⟩
  rw [show (Nat.factorial 4 : ℝ) = 24 by norm_num [Nat.factorial], show (0.2 : ℝ) ^ 4 = 0.0016 by norm_num]
  refine mul_le_mul_of_nonneg_right ?_ (by norm_num)
  exact div_le_div_of_nonneg_left (by norm_num) (by norm_num) (by linarith)

example := primer3_ocena (ξ := 0.1) (by constructor <;> norm_num)

/-- ln 1,2 na šest decimalk.
pomozno -/
theorem ln12 : 0.1823215 < Real.log 1.2 ∧ Real.log 1.2 < 0.1823225 := by
  have h := Real.abs_log_sub_add_sum_range_le (x := -0.2) (by norm_num [abs_lt]) 10
  rw [show (1 : ℝ) - -0.2 = 1.2 by norm_num] at h
  norm_num [Finset.sum_range_succ, abs_le] at h ⊢
  constructor <;> linarith [h.1, h.2]

/-- ln 1,2 ≈ 0,182322; napaka T₃ je približno 0,000345, pod 0,0004 in nad 10⁻⁴.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-primerjava
besedilo: »Primerjava: natančno je $\ln 1{,}2 \approx 0{,}182322$; dejanska napaka je približno $0{,}000345$, kar je pod oceno $0{,}0004$. To je več od $10^{-4}$, zato potrebujemo višjo stopnjo.« -/
theorem primer3_primerjava : |Real.log 1.2 - 0.182322| < 0.0000005 ∧ |T3 0.2 - Real.log 1.2 - 0.000345| < 0.000001 ∧
    |Real.log 1.2 - T3 0.2| < 0.0004 ∧ |Real.log 1.2 - T3 0.2| > 0.0001 := by
  obtain ⟨a, b⟩ := ln12
  have t : T3 0.2 = 137 / 750 := by norm_num [T3]
  rw [t]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [gt_iff_lt, lt_abs]; right; linarith

/-- Splošni odvod funkcije ln(1 + x) za x > −1 (k = j + 1 ≥ 1), dokazan z indukcijo.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-splosni-odvod
besedilo: »$f^{(k)}(x) = \frac{(-1)^{k-1}(k - 1)!}{(1 + x)^k}$« -/
theorem primer3_splosni {x : ℝ} (hx : -1 < x) (j : ℕ) : iteratedDeriv (j + 1) (fun x => Real.log (1 + x)) x =
    (-1) ^ j * (j.factorial : ℝ) / (1 + x) ^ (j + 1) := by
  induction j generalizing x with
  | zero => rw [zero_add, iteratedDeriv_one, (odvod_ln hx).deriv]; simp
  | succ j ih =>
    rw [iteratedDeriv_succ]
    have e : iteratedDeriv (j + 1) (fun x => Real.log (1 + x)) =ᶠ[𝓝 x]
        fun x => (-1) ^ j * (j.factorial : ℝ) / (1 + x) ^ (j + 1) := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using ih hy
    rw [e.deriv_eq, (odvod_pot ((-1) ^ j * (j.factorial : ℝ)) j hx).deriv, Nat.factorial_succ]
    push_cast; ring

example := (primer3_splosni (x := 0) (by norm_num) 0)

/-- Meja 0,2ⁿ⁺¹/(n + 1) je pod 10⁻⁴ prvič pri n = 4.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-stopnja
besedilo: »Pri $n = 3$ je meja $\frac{0{,}0016}{4} = 0{,}0004$ (kot zgoraj), pri $n = 4$ pa $\frac{0{,}00032}{5} = 0{,}000064 < 10^{-4}$. Najmanjša stopnja je $n = 4$.« -/
theorem primer3_stopnja : (0.2 : ℝ) ^ 4 / 4 = 0.0016 / 4 ∧ (0.0016 : ℝ) / 4 = 0.0004 ∧
    (0.2 : ℝ) ^ 5 / 5 = 0.00032 / 5 ∧ (0.00032 : ℝ) / 5 = 0.000064 ∧ (0.000064 : ℝ) < 10⁻¹ ^ 4 ∧
    IsLeast {n : ℕ | (0.2 : ℝ) ^ (n + 1) / (n + 1) < 10⁻¹ ^ 4} 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, fun n hn => ?_⟩
  · show (0.2 : ℝ) ^ (4 + 1) / ((4 : ℕ) + 1) < 10⁻¹ ^ 4
    norm_num
  · by_contra h
    have hn : (0.2 : ℝ) ^ (n + 1) / (n + 1) < 10⁻¹ ^ 4 := hn
    have : n ≤ 3 := by omega
    interval_cases n <;> norm_num at hn

/-- Koeficient −1/4 in T₄(0,2) ≈ 0,182267.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-t4
besedilo: »Koeficient pri $x^4$ je $\frac{f^{(4)}(0)}{4!} = -\frac{6}{24} = -\frac{1}{4}$, zato $T_4(0{,}2) = T_3(0{,}2) - \frac{0{,}2^4}{4} = 0{,}182667 - 0{,}0004 = 0{,}182267$.« -/
theorem primer3_T4 : -(6 / (1 + 0) ^ 4) / (Nat.factorial 4 : ℝ) = -(6 / 24) ∧ -(6 / 24 : ℝ) = -(1 / 4) ∧
    T4 0.2 = T3 0.2 - 0.2 ^ 4 / 4 ∧ |T4 0.2 - (0.182667 - 0.0004)| < 0.0000005 ∧
    (0.182667 : ℝ) - 0.0004 = 0.182267 := by
  refine ⟨by norm_num [Nat.factorial], by norm_num, rfl, by norm_num [T4, T3, abs_lt], by norm_num⟩

/-- Razlika 0,000055 je pod mejo 0,000064; tudi natančna napaka je pod njo.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-preizkus
besedilo: »Preizkus: $0{,}182322 - 0{,}182267 = 0{,}000055$, kar je pod mejo $0{,}000064$.« -/
theorem primer3_preizkus : (0.182322 : ℝ) - 0.182267 = 0.000055 ∧ (0.000055 : ℝ) < 0.000064 ∧
    |Real.log 1.2 - T4 0.2| < 0.000064 := by
  obtain ⟨a, b⟩ := ln12
  have t : T4 0.2 = 137 / 750 - 0.0004 := by norm_num [T4, T3]
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [t, abs_lt]; constructor <;> linarith

/-- T₃(0,2) ≈ 0,1827 z napako pod 0,0004.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-odgovor
besedilo: »$T_3(x) = x - \frac{x^2}{2} + \frac{x^3}{3}$ da $\ln 1{,}2 \approx 0{,}1827$ z napako največ $0{,}0004$« -/
theorem primer3_odgovor : (∀ x, T3 x = x - x ^ 2 / 2 + x ^ 3 / 3) ∧ |T3 0.2 - 0.1827| < 0.00005 ∧
    |Real.log 1.2 - T3 0.2| ≤ 0.0004 :=
  ⟨fun _ => rfl, by norm_num [T3, abs_lt], primer3_primerjava.2.2.1.le⟩

/-! ## Pogoste napake in povzetek -/

/-- x³: f'(0) = 0, ekstrema ni.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#napaka-kub
besedilo: »Pri $x^3$ je $f'(0) = 0$, a ekstrema ni« -/
theorem napaka_kub : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 := kub_brez

/-- cos x/(x + 1) → 1, kvocient odvodov v 0 pa je 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#napaka-brez-nedolocenega
besedilo: »Pri $\lim_{x \to 0} \frac{\cos x}{x + 1} = 1$ pravila ne smemo uporabiti; odvajanje bi dalo napačno vrednost $\frac{-\sin 0}{1} = 0$« -/
theorem napaka_brez : Tendsto (fun x : ℝ => Real.cos x / (x + 1)) (𝓝[≠] 0) (𝓝 1) ∧ -Real.sin 0 / 1 = 0 := by
  have : ContinuousAt (fun x : ℝ => Real.cos x / (x + 1)) 0 :=
    ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)
  exact ⟨by simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ)), by simp⟩

/-- x⁴: f''(x) = 12x² je v 0 enak 0 in ne spremeni predznaka.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#napaka-prevoj
besedilo: »Pri $x^4$ je $f''(0) = 0$, a prevoja ni, ker $f''$ ne spremeni predznaka.« -/
theorem napaka_prevoj : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 4) (4 * x ^ 3) x ∧
    HasDerivAt (fun x : ℝ => 4 * x ^ 3) (12 * x ^ 2) x) ∧ (12 : ℝ) * 0 ^ 2 = 0 ∧ ∀ x : ℝ, 0 ≤ 12 * x ^ 2 := by
  refine ⟨fun x => ⟨by simpa using hasDerivAt_pow 4 x, ?_⟩, by norm_num, fun x => by positivity⟩
  convert (hasDerivAt_pow 3 x).const_mul 4 using 1; norm_num; ring

/-- Lagrangeov izrek (povzetek).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#povzetek-lagrange
besedilo: »$f'(\xi) = \frac{f(b) - f(a)}{b - a}$ za neki $\xi \in (a, b)$« -/
theorem povzetek_lagrange {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) := lagrange hab hc hd

example := povzetek_lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- Vrsta ekstrema v stacionarni točki z drugim odvodom.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#povzetek-stacionarne
besedilo: »maksimum pri $f''(x_0) < 0$, minimum pri $f''(x_0) > 0$« -/
theorem povzetek_stacionarne {f : ℝ → ℝ} {x₀ : ℝ} (hc : ContinuousAt f x₀) (h : deriv f x₀ = 0) :
    (deriv (deriv f) x₀ < 0 → IsLocalMax f x₀) ∧ (deriv (deriv f) x₀ > 0 → IsLocalMin f x₀) := drugi_odvod hc h

example := (povzetek_stacionarne (f := fun x : ℝ => x ^ 2) (x₀ := 0) (by fun_prop) (by simp)).2 kvadrat_drugi

/-! ## Naloga 1 -/

/-- Funkcija iz Naloge 1: x²e⁻ˣ. -/
noncomputable def n1 (x : ℝ) : ℝ := x ^ 2 * Real.exp (-x)

/-- Odvod e⁻ˣ.
pomozno -/
theorem exp_neg_odvod (x : ℝ) : HasDerivAt (fun x => Real.exp (-x)) (-Real.exp (-x)) x := by
  simpa using (hasDerivAt_neg x).exp

/-- Prvi in drugi odvod n1.
pomozno -/
theorem n1_odvoda (x : ℝ) : HasDerivAt n1 (2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x)) x ∧
    HasDerivAt (fun x => 2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x))
      ((2 - 2 * x) * Real.exp (-x) - (2 * x - x ^ 2) * Real.exp (-x)) x := by
  have s : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by simpa using hasDerivAt_pow 2 x
  have k := s.mul (exp_neg_odvod x)
  have l := ((hasDerivAt_id' x).const_mul 2).mul (exp_neg_odvod x)
  constructor
  · show HasDerivAt (fun x => x ^ 2 * Real.exp (-x)) _ x
    convert k using 1; ring
  · convert l.sub k using 1; ring

/-- Odvod n1 v razcepljeni obliki.
pomozno -/
theorem n1_deriv (x : ℝ) : deriv n1 x = x * (2 - x) * Real.exp (-x) := by
  rw [(n1_odvoda x).1.deriv]; ring

/-- n1 je zvezna.
pomozno -/
theorem n1_zv : Continuous n1 := by unfold n1; fun_prop

/-- Edina ničla je 0 in f(x) ≥ 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-nicla
besedilo: »Edina ničla je $x = 0$ (dvojna), $f(x) \ge 0$ povsod« -/
theorem naloga1_nicla : (∀ x, n1 x = 0 ↔ x = 0) ∧ ∀ x, 0 ≤ n1 x := by
  refine ⟨fun x => ?_, fun x => by unfold n1; positivity⟩
  simp [n1, Real.exp_ne_zero]

/-- Odvod, stacionarni točki, predznak in intervali monotonosti.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-monotonost
besedilo: »$f'(x) = 2x e^{-x} - x^2 e^{-x} = x(2 - x)e^{-x}$; stacionarni točki $x = 0$ in $x = 2$. Ker je $e^{-x} > 0$, je predznak $f'$ enak predznaku $x(2 - x)$: $f$ pada na $(-\infty, 0)$, narašča na $(0, 2)$ in pada na $(2, \infty)$.« -/
theorem naloga1_monotonost : (∀ x, HasDerivAt n1 (2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x)) x ∧
      2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x) = x * (2 - x) * Real.exp (-x)) ∧
    (∀ x, deriv n1 x = 0 ↔ x = 0 ∨ x = 2) ∧ (∀ x : ℝ, Real.exp (-x) > 0 ∧ (0 < deriv n1 x ↔ 0 < x * (2 - x))) ∧
    StrictAntiOn n1 (Iio 0) ∧ StrictMonoOn n1 (Ioo 0 2) ∧ StrictAntiOn n1 (Ioi 2) := by
  refine ⟨fun x => ⟨(n1_odvoda x).1, by ring⟩, fun x => ?_, fun x => ⟨Real.exp_pos _, ?_⟩, ?_, ?_, ?_⟩
  · rw [n1_deriv, mul_eq_zero, mul_eq_zero]
    simp only [Real.exp_ne_zero, or_false, sub_eq_zero]
    constructor <;> rintro (h | h) <;> simp [h]
  · rw [n1_deriv, mul_pos_iff_of_pos_right (Real.exp_pos _)]
  · refine strictAntiOn_of_deriv_neg (convex_Iio _) n1_zv.continuousOn fun x hx => ?_
    have hx : x < 0 := interior_subset hx
    rw [n1_deriv]; exact mul_neg_of_neg_of_pos (by nlinarith) (Real.exp_pos _)
  · refine strictMonoOn_of_deriv_pos (convex_Ioo _ _) n1_zv.continuousOn fun x hx => ?_
    have hx : x ∈ Ioo (0 : ℝ) 2 := interior_subset hx
    rw [n1_deriv]; exact mul_pos (mul_pos hx.1 (by linarith [hx.2])) (Real.exp_pos _)
  · refine strictAntiOn_of_deriv_neg (convex_Ioi _) n1_zv.continuousOn fun x hx => ?_
    have hx : 2 < x := interior_subset hx
    rw [n1_deriv]; exact mul_neg_of_neg_of_pos (by nlinarith) (Real.exp_pos _)

/-- Meji za e⁻¹.
pomozno -/
theorem einv : 0.36787 < Real.exp (-1) ∧ Real.exp (-1) < 0.36789 := by
  rw [Real.exp_neg]
  constructor
  · rw [lt_inv_comm₀ (by norm_num) (Real.exp_pos 1)]
    exact lt_trans Real.exp_one_lt_d9 (by norm_num)
  · rw [inv_lt_comm₀ (Real.exp_pos 1) (by norm_num)]
    exact lt_trans (by norm_num) Real.exp_one_gt_d9

/-- Približka f(2) in f(4).
pomozno -/
theorem n1_vred : |n1 2 - 0.541| < 0.0005 ∧ |n1 4 - 0.293| < 0.0005 := by
  have e2 : Real.exp (-2) = Real.exp (-1) ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
  have e4 : Real.exp (-4) = Real.exp (-1) ^ 4 := by rw [← Real.exp_nat_mul]; norm_num
  have l2 := pow_lt_pow_left₀ einv.1 (by norm_num) (by norm_num : 2 ≠ 0)
  have u2 := pow_lt_pow_left₀ einv.2 (Real.exp_pos _).le (by norm_num : 2 ≠ 0)
  have l4 := pow_lt_pow_left₀ einv.1 (by norm_num) (by norm_num : 4 ≠ 0)
  have u4 := pow_lt_pow_left₀ einv.2 (Real.exp_pos _).le (by norm_num : 4 ≠ 0)
  rw [← e2] at l2 u2
  rw [← e4] at l4 u4
  norm_num at l2 u2 l4 u4
  constructor <;> rw [n1, abs_lt] <;> constructor <;> linarith

/-- Lokalni minimum f(0) = 0, lokalni maksimum f(2) = 4e⁻² ≈ 0,541.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-ekstrema
besedilo: »lokalni minimum $f(0) = 0$. V $x = 2$ iz $+$ v $-$: lokalni maksimum $f(2) = 4e^{-2} \approx 0{,}541$« -/
theorem naloga1_ekstrema : IsLocalMin n1 0 ∧ n1 0 = 0 ∧ IsLocalMax n1 2 ∧ n1 2 = 4 * Real.exp (-2) ∧
    |n1 2 - 0.541| < 0.0005 := by
  have d : deriv n1 = fun x => 2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x) := funext fun x => (n1_odvoda x).1.deriv
  refine ⟨Eventually.of_forall fun x => ?_, by simp [n1], ?_, by norm_num [n1], n1_vred.1⟩
  · rw [show n1 0 = 0 by simp [n1]]; exact naloga1_nicla.2 x
  · refine isLocalMax_of_deriv_deriv_neg ?_ (by rw [n1_deriv]; simp) n1_zv.continuousAt
    rw [d, (n1_odvoda 2).2.deriv]
    have := Real.exp_pos (-2)
    norm_num; linarith

/-- Drugi odvod in njegovi ničli 2 ± √2.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-drugi-odvod
besedilo: »$f''(x) = (2 - 2x)e^{-x} - (2x - x^2)e^{-x} = (x^2 - 4x + 2)e^{-x}$, ničle $x = 2 \pm \sqrt{2}$, torej $x \approx 0{,}586$ in $x \approx 3{,}414$.« -/
theorem naloga1_drugi : (∀ x, HasDerivAt (deriv n1) ((2 - 2 * x) * Real.exp (-x) - (2 * x - x ^ 2) * Real.exp (-x)) x ∧
      (2 - 2 * x) * Real.exp (-x) - (2 * x - x ^ 2) * Real.exp (-x) = (x ^ 2 - 4 * x + 2) * Real.exp (-x)) ∧
    (∀ x, (x ^ 2 - 4 * x + 2) * Real.exp (-x) = 0 ↔ x = 2 - √2 ∨ x = 2 + √2) ∧
    |2 - √2 - 0.586| < 0.0005 ∧ |2 + √2 - 3.414| < 0.0005 := by
  have d : deriv n1 = fun x => 2 * x * Real.exp (-x) - x ^ 2 * Real.exp (-x) := funext fun x => (n1_odvoda x).1.deriv
  have q := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have a : (1.4142 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √2 < (1.4143 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨fun x => ⟨by rw [d]; exact (n1_odvoda x).2, by ring⟩, fun x => ?_, ?_, ?_⟩
  · rw [mul_eq_zero, or_iff_left (Real.exp_ne_zero _),
      show x ^ 2 - 4 * x + 2 = (x - (2 - √2)) * (x - (2 + √2)) by linear_combination q, mul_eq_zero, sub_eq_zero,
      sub_eq_zero]
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

/-- Predznak izraza za drugi odvod na treh intervalih.
pomozno -/
theorem predznak_izraza : (∀ x, x < 2 - √2 ∨ 2 + √2 < x → 0 < (x ^ 2 - 4 * x + 2) * Real.exp (-x)) ∧
    ∀ x, 2 - √2 < x ∧ x < 2 + √2 → (x ^ 2 - 4 * x + 2) * Real.exp (-x) < 0 := by
  have q := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have p := Real.sqrt_nonneg (2 : ℝ)
  have e (x : ℝ) : x ^ 2 - 4 * x + 2 = (x - (2 - √2)) * (x - (2 + √2)) := by linear_combination q
  refine ⟨fun x h => mul_pos ?_ (Real.exp_pos _), fun x h => mul_neg_of_neg_of_pos ?_ (Real.exp_pos _)⟩ <;> rw [e]
  · rcases h with h | h
    · exact mul_pos_of_neg_of_neg (by linarith) (by linarith)
    · exact mul_pos (by linarith) (by linarith)
  · exact mul_neg_of_pos_of_neg (by linarith [h.1]) (by linarith [h.2])

/-- Predznak drugega odvoda na treh intervalih ter konveksnost oziroma konkavnost.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-predznak-drugega
besedilo: »$f'' > 0$ na $(-\infty, 2 - \sqrt2)$ in $(2 + \sqrt2, \infty)$ (konveksna), $f'' < 0$ vmes (konkavna)« -/
theorem naloga1_predznak : (∀ x, x < 2 - √2 ∨ 2 + √2 < x → 0 < deriv (deriv n1) x) ∧
    (∀ x, 2 - √2 < x ∧ x < 2 + √2 → deriv (deriv n1) x < 0) ∧
    ConvexOn ℝ (Iio (2 - √2)) n1 ∧ ConvexOn ℝ (Ioi (2 + √2)) n1 ∧ ConcaveOn ℝ (Ioo (2 - √2) (2 + √2)) n1 := by
  have e (x : ℝ) : deriv (deriv n1) x = (x ^ 2 - 4 * x + 2) * Real.exp (-x) :=
    (naloga1_drugi.1 x).1.deriv.trans (naloga1_drugi.1 x).2
  have p : ∀ x, x < 2 - √2 ∨ 2 + √2 < x → 0 < deriv (deriv n1) x := fun x h => e x ▸ predznak_izraza.1 x h
  have m : ∀ x, 2 - √2 < x ∧ x < 2 + √2 → deriv (deriv n1) x < 0 := fun x h => e x ▸ predznak_izraza.2 x h
  refine ⟨p, m, (konveksnost (convex_Iio _) n1_zv.continuousOn).1 fun x hx => p x ?_,
    (konveksnost (convex_Ioi _) n1_zv.continuousOn).1 fun x hx => p x ?_,
    (konveksnost (convex_Ioo _ _) n1_zv.continuousOn).2 fun x hx => m x ?_⟩
  · rw [interior_Iio] at hx; exact .inl hx
  · rw [interior_Ioi] at hx; exact .inr hx
  · rw [interior_Ioo] at hx; exact hx

example := naloga1_predznak.1 0 (Or.inl (by
  have : √2 < (1.5 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  linarith))
example := naloga1_predznak.2.1 2 (by have : 0 < √(2 : ℝ) := by positivity
                                      constructor <;> linarith)

/-- Stacionarni točki sta v [−1, 4]; vrednosti f(−1), f(0), f(2), f(4).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-vrednosti
besedilo: »Globalni ekstremi na $[-1, 4]$: obe stacionarni točki ležita v intervalu, primerjamo $f(-1) = e \approx 2{,}718$, $f(0) = 0$, $f(2) \approx 0{,}541$ in $f(4) = 16e^{-4} \approx 0{,}293$.« -/
theorem naloga1_vrednosti : (0 : ℝ) ∈ Icc (-1 : ℝ) 4 ∧ (2 : ℝ) ∈ Icc (-1 : ℝ) 4 ∧ n1 (-1) = Real.exp 1 ∧
    |Real.exp 1 - 2.718| < 0.0005 ∧ n1 0 = 0 ∧ |n1 2 - 0.541| < 0.0005 ∧ n1 4 = 16 * Real.exp (-4) ∧
    |n1 4 - 0.293| < 0.0005 := by
  refine ⟨by constructor <;> norm_num, by constructor <;> norm_num, by simp [n1], ?_, by simp [n1], n1_vred.1,
    by norm_num [n1], n1_vred.2⟩
  rw [abs_lt]; constructor <;> linarith [Real.exp_one_gt_d9, Real.exp_one_lt_d9]

/-- Na [−1, 4] je globalni maksimum e v −1, globalni minimum 0 v 0.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-globalna
besedilo: »Na $[-1, 4]$ je globalni maksimum $e \approx 2{,}718$ v krajišču $x = -1$ (ne v lokalnem maksimumu), globalni minimum pa $0$ pri $x = 0$.« -/
theorem naloga1_globalna : IsMaxOn n1 (Icc (-1) 4) (-1) ∧ n1 (-1) = Real.exp 1 ∧ |Real.exp 1 - 2.718| < 0.0005 ∧
    IsMinOn n1 (Icc (-1) 4) 0 ∧ n1 0 = 0 := by
  refine ⟨fun x hx => ?_, naloga1_vrednosti.2.2.1, naloga1_vrednosti.2.2.2.1, fun x _ => ?_, by simp [n1]⟩
  · show n1 x ≤ n1 (-1)
    rw [naloga1_vrednosti.2.2.1]
    rcases le_total x 0 with h | h
    · have a : x ^ 2 ≤ 1 := by nlinarith [hx.1]
      have b : Real.exp (-x) ≤ Real.exp 1 := Real.exp_le_exp.2 (by linarith [hx.1])
      calc x ^ 2 * Real.exp (-x) ≤ 1 * Real.exp 1 := mul_le_mul a b (Real.exp_pos _).le one_pos.le
        _ = _ := one_mul _
    · have a := Real.quadratic_le_exp_of_nonneg h
      have b : x ^ 2 * Real.exp (-x) ≤ 2 := by
        rw [Real.exp_neg, ← div_eq_mul_inv, div_le_iff₀ (Real.exp_pos x)]; linarith
      exact b.trans (by linarith [Real.exp_one_gt_d9])
  · show n1 0 ≤ n1 x
    rw [show n1 0 = 0 by simp [n1]]; exact naloga1_nicla.2 x

/-! ## Naloga 2 -/

/-- Lagrangeov izrek z vsemi pogoji.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga2-izrek
besedilo: »naj bo $f$ zvezna na $[a, b]$ in odvedljiva na $(a, b)$. Potem obstaja $\xi \in (a, b)$, da je $f'(\xi) = \frac{f(b) - f(a)}{b - a}$.« -/
theorem naloga2_izrek {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) := lagrange hab hc hd

example := naloga2_izrek (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- f odvedljiva na intervalu I z f' = 0 je konstantna.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga2-posledica
besedilo: »izberimo poljubna $x_1 < x_2$ iz $I$. Na $[x_1, x_2]$ so pogoji izpolnjeni, zato $f(x_2) - f(x_1) = f'(\xi)(x_2 - x_1) = 0$. Ker sta $x_1$, $x_2$ poljubna, je $f$ konstantna. $\square$« -/
theorem naloga2_posledica {f : ℝ → ℝ} {I : Set ℝ} (hI : I.OrdConnected) (hd : ∀ x ∈ I, HasDerivAt f 0 x) :
    (∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → ∃ ξ ∈ Ioo x₁ x₂, f x₂ - f x₁ = deriv f ξ * (x₂ - x₁) ∧
      deriv f ξ * (x₂ - x₁) = 0) ∧ ∀ x ∈ I, ∀ y ∈ I, f x = f y := by
  have k : ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → ∃ ξ ∈ Ioo x₁ x₂, f x₂ - f x₁ = deriv f ξ * (x₂ - x₁) ∧
      deriv f ξ * (x₂ - x₁) = 0 := fun a ha b hb hab => by
    have s := hI.out ha hb
    obtain ⟨ξ, hξ, h⟩ := lagrange hab (fun x hx => (hd x (s hx)).continuousAt.continuousWithinAt)
      (fun x hx => (hd x (s (Ioo_subset_Icc_self hx))).differentiableAt.differentiableWithinAt)
    refine ⟨ξ, hξ, by rw [h, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')], ?_⟩
    rw [(hd ξ (s (Ioo_subset_Icc_self hξ))).deriv, zero_mul]
  refine ⟨k, fun x hx y hy => ?_⟩
  rcases lt_trichotomy x y with h | h | h
  · obtain ⟨_, _, a, b⟩ := k x hx y hy h; linarith
  · rw [h]
  · obtain ⟨_, _, a, b⟩ := k y hy x hx h; linarith

example := (naloga2_posledica (f := fun _ => 1) (I := univ) ordConnected_univ (fun x _ => hasDerivAt_const x 1)).1 0
  (mem_univ _) 1 (mem_univ _) one_pos

/-- g(x) = eˣ + x − 2. -/
noncomputable def g2 (x : ℝ) : ℝ := Real.exp x + x - 2

/-- g2 je zvezna in strogo naraščajoča.
pomozno -/
theorem g2_mon : Continuous g2 ∧ StrictMono g2 := by
  refine ⟨by unfold g2; fun_prop, fun x y h => ?_⟩
  have := Real.exp_lt_exp.2 h
  unfold g2; linarith

/-- g(0) = −1 < 0, g(1) = e − 1 > 0, ničla v (0, 1).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga2-obstoj
besedilo: »Enačba: naj bo $g(x) = e^x + x - 2$. Ker je $g(0) = -1 < 0$ in $g(1) = e - 1 > 0$ in je $g$ zvezna, ima po Bolzanovem izreku (zvezna funkcija, ki na intervalu spremeni predznak, ima na njem ničlo) ničlo v $(0, 1)$.« -/
theorem naloga2_obstoj : g2 0 = -1 ∧ (-1 : ℝ) < 0 ∧ g2 1 = Real.exp 1 - 1 ∧ Real.exp 1 - 1 > 0 ∧ Continuous g2 ∧
    ∃ x ∈ Ioo (0 : ℝ) 1, g2 x = 0 := by
  have a : g2 0 = -1 := by norm_num [g2]
  have b : g2 1 = Real.exp 1 - 1 := by unfold g2; ring
  have c : Real.exp 1 - 1 > 0 := by linarith [Real.exp_one_gt_d9]
  refine ⟨a, by norm_num, b, c, g2_mon.1, ?_⟩
  obtain ⟨x, hx, h⟩ := intermediate_value_Ioo zero_le_one g2_mon.1.continuousOn
    (show (0 : ℝ) ∈ Ioo (g2 0) (g2 1) by rw [a, b]; exact ⟨by norm_num, c⟩)
  exact ⟨x, hx, h⟩

/-- g'(x) = eˣ + 1 > 0, zato največ ena ničla.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga2-enolicnost
besedilo: »$g'(x) = e^x + 1 > 0$, zato je $g$ strogo naraščajoča in ima največ eno ničlo« -/
theorem naloga2_enolicnost : (∀ x, HasDerivAt g2 (Real.exp x + 1) x ∧ Real.exp x + 1 > 0) ∧ StrictMono g2 ∧
    ¬ ∃ x y, x ≠ y ∧ g2 x = 0 ∧ g2 y = 0 :=
  ⟨fun x => ⟨((Real.hasDerivAt_exp x).add (hasDerivAt_id' x)).sub_const 2, by positivity⟩, g2_mon.2,
    fun ⟨_, _, h, hx, hy⟩ => h (g2_mon.2.injective (hx.trans hy.symm))⟩

/-- eˣ = 2 − x ima na ℝ natanko eno rešitev, in ta je v (0, 1).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga2-odgovor
besedilo: »Odgovor: enačba $e^x = 2 - x$ ima natanko eno realno rešitev, in ta leži na intervalu $(0, 1)$.« -/
theorem naloga2_odgovor : (∃! x : ℝ, Real.exp x = 2 - x) ∧ ∀ x : ℝ, Real.exp x = 2 - x → x ∈ Ioo (0 : ℝ) 1 := by
  obtain ⟨x, hx, h⟩ := naloga2_obstoj.2.2.2.2.2
  have u : ∀ y : ℝ, Real.exp y = 2 - y → y = x := fun y hy => g2_mon.2.injective (by rw [h]; unfold g2; linarith)
  exact ⟨⟨x, by unfold g2 at h; linarith, u⟩, fun y hy => u y hy ▸ hx⟩

example : ∃ x : ℝ, x ∈ Ioo (0 : ℝ) 1 := naloga2_odgovor.1.exists.imp fun x hx => naloga2_odgovor.2 x hx

/-! ## Drugače -/

/-- k₁e^(−k₁t) = k₂e^(−k₂t) ⇔ t = ln(k₂/k₁)/(k₂ − k₁).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#reaktor
besedilo: »$k_1 e^{-k_1 t} = k_2 e^{-k_2 t}$ in $t_{\max} = \frac{\ln(k_2/k_1)}{k_2 - k_1}$« -/
theorem reaktor {k₁ k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) (h : k₁ ≠ k₂) (t : ℝ) :
    k₁ * Real.exp (-k₁ * t) = k₂ * Real.exp (-k₂ * t) ↔ t = Real.log (k₂ / k₁) / (k₂ - k₁) := by
  have h0 : k₂ - k₁ ≠ 0 := sub_ne_zero.2 h.symm
  rw [eq_div_iff h0, ← Real.exp_eq_exp (x := t * (k₂ - k₁)), Real.exp_log (by positivity), eq_div_iff h1.ne',
    show t * (k₂ - k₁) = -k₁ * t - -k₂ * t by ring, Real.exp_sub, div_mul_eq_mul_div, div_eq_iff (Real.exp_ne_zero _),
    mul_comm (Real.exp _) k₁]

example := reaktor (k₁ := 0.2) (k₂ := 0.1) (by norm_num) (by norm_num) (by norm_num) 1

/-- Vmesni produkt B: c_B' in njegova edina ničla t_max, v t_max je največja koncentracija; pri k₁ = 0,20 in k₂ = 0,10 je t_max ≈ 6,9.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#reaktor-maksimum
besedilo: »$t_{\max} = \frac{\ln 0{,}5}{-0{,}10} \approx 6{,}9\,\mathrm{min}$: takrat reakcijo ustavimo, če je B želeni produkt« -/
theorem reaktor_maksimum {c₀ k₁ k₂ : ℝ} (h0 : 0 < c₀) (h1 : 0 < k₁) (h2 : 0 < k₂) (h : k₁ ≠ k₂) :
    (∀ t, HasDerivAt (fun t => c₀ * k₁ / (k₂ - k₁) * (Real.exp (-k₁ * t) - Real.exp (-k₂ * t)))
      (c₀ * k₁ / (k₂ - k₁) * (k₂ * Real.exp (-k₂ * t) - k₁ * Real.exp (-k₁ * t))) t) ∧
    (∀ t, c₀ * k₁ / (k₂ - k₁) * (k₂ * Real.exp (-k₂ * t) - k₁ * Real.exp (-k₁ * t)) = 0 ↔
      t = Real.log (k₂ / k₁) / (k₂ - k₁)) ∧
    IsMaxOn (fun t => c₀ * k₁ / (k₂ - k₁) * (Real.exp (-k₁ * t) - Real.exp (-k₂ * t))) univ
      (Real.log (k₂ / k₁) / (k₂ - k₁)) ∧
    Real.log (0.10 / 0.20) / (0.10 - 0.20) = Real.log 0.5 / -0.10 ∧ |Real.log 0.5 / -0.10 - 6.9| < 0.05 := by
  have d0 : k₂ - k₁ ≠ 0 := sub_ne_zero.2 h.symm
  have D (t : ℝ) : HasDerivAt (fun t => c₀ * k₁ / (k₂ - k₁) * (Real.exp (-k₁ * t) - Real.exp (-k₂ * t)))
      (c₀ * k₁ / (k₂ - k₁) * (k₂ * Real.exp (-k₂ * t) - k₁ * Real.exp (-k₁ * t))) t := by
    have e (k : ℝ) : HasDerivAt (fun t => Real.exp (-k * t)) (Real.exp (-k * t) * -k) t := by
      simpa using ((hasDerivAt_id' t).const_mul (-k)).exp
    exact (((e k₁).fun_sub (e k₂)).const_mul _).congr_deriv (by ring)
  have q {d y : ℝ} (hd : d ≠ 0) : (0 ≤ y → 0 ≤ (Real.exp (d * y) - 1) / d) ∧ (y ≤ 0 → (Real.exp (d * y) - 1) / d ≤ 0) := by
    rcases lt_or_gt_of_ne hd with hd | hd
    · exact ⟨fun hy => div_nonneg_of_nonpos (by have := Real.exp_le_one_iff.2 (mul_nonpos_of_nonpos_of_nonneg hd.le hy); linarith) hd.le,
        fun hy => div_nonpos_of_nonneg_of_nonpos (by have := Real.one_le_exp (mul_nonneg_of_nonpos_of_nonpos hd.le hy); linarith) hd.le⟩
    · exact ⟨fun hy => div_nonneg (by have := Real.one_le_exp (mul_nonneg hd.le hy); linarith) hd.le,
        fun hy => div_nonpos_of_nonpos_of_nonneg (by have := Real.exp_le_one_iff.2 (mul_nonpos_of_nonneg_of_nonpos hd.le hy); linarith) hd.le⟩
  have z (t : ℝ) : c₀ * k₁ / (k₂ - k₁) * (k₂ * Real.exp (-k₂ * t) - k₁ * Real.exp (-k₁ * t)) =
      c₀ * k₁ * (k₁ * Real.exp (-k₁ * t)) *
        ((Real.exp ((k₂ - k₁) * (Real.log (k₂ / k₁) / (k₂ - k₁) - t)) - 1) / (k₂ - k₁)) := by
    rw [show (k₂ - k₁) * (Real.log (k₂ / k₁) / (k₂ - k₁) - t) = Real.log (k₂ / k₁) - (k₂ - k₁) * t by field_simp, Real.exp_sub, Real.exp_log (by positivity),
      show -k₂ * t = -k₁ * t - (k₂ - k₁) * t by ring, Real.exp_sub (-k₁ * t)]
    have := Real.exp_ne_zero ((k₂ - k₁) * t)
    field_simp
  have pp (t : ℝ) : 0 ≤ c₀ * k₁ * (k₁ * Real.exp (-k₁ * t)) := by positivity
  refine ⟨D, fun t => ?_, fun t _ => ?_, by norm_num, ?_⟩
  · rw [mul_eq_zero, or_iff_right (by positivity), sub_eq_zero, eq_comm]; exact reaktor h1 h2 h t
  · show _ ≤ _
    rcases lt_trichotomy t (Real.log (k₂ / k₁) / (k₂ - k₁)) with k | k | k
    · obtain ⟨ξ, hξ, e⟩ := lagrange k (fun x _ => (D x).continuousAt.continuousWithinAt)
        (fun x _ => (D x).differentiableAt.differentiableWithinAt)
      rw [(D ξ).deriv, z, eq_div_iff (sub_pos.2 k).ne'] at e
      have := mul_nonneg (mul_nonneg (pp ξ) ((q d0).1 (sub_nonneg.2 hξ.2.le))) (sub_pos.2 k).le
      linarith
    · rw [← k]
    · obtain ⟨ξ, hξ, e⟩ := lagrange k (fun x _ => (D x).continuousAt.continuousWithinAt)
        (fun x _ => (D x).differentiableAt.differentiableWithinAt)
      rw [(D ξ).deriv, z, eq_div_iff (sub_pos.2 k).ne'] at e
      have := mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (pp ξ) ((q d0).2 (sub_nonpos.2 hξ.1.le))) (sub_pos.2 k).le
      linarith
  · rw [show (0.5 : ℝ) = 2⁻¹ by norm_num, Real.log_inv, abs_lt]
    constructor <;> norm_num <;> linarith [Real.log_two_gt_d9, Real.log_two_lt_d9]

example := reaktor_maksimum (c₀ := 1) (k₁ := 0.2) (k₂ := 0.1) one_pos (by norm_num) (by norm_num) (by norm_num)

/-- c'(t) = A e^(−kt)(1 − kt); ničla pri t = 1/k, prej pozitiven, potem negativen (A, k > 0).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#farmakokinetika
besedilo: »Odvod $c'(t) = A e^{-kt}(1 - kt)$ je enak $0$ pri $t = \frac{1}{k}$; pred tem koncentracija raste, potem pada« -/
theorem farmakokinetika {A k : ℝ} (hA : 0 < A) (hk : 0 < k) (t : ℝ) :
    HasDerivAt (fun t => A * t * Real.exp (-k * t)) (A * Real.exp (-k * t) * (1 - k * t)) t ∧
    (A * Real.exp (-k * t) * (1 - k * t) = 0 ↔ t = 1 / k) ∧
    (0 < A * Real.exp (-k * t) * (1 - k * t) ↔ t < 1 / k) ∧
    (A * Real.exp (-k * t) * (1 - k * t) < 0 ↔ 1 / k < t) := by
  have p : 0 < A * Real.exp (-k * t) := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · convert ((hasDerivAt_id' t).const_mul A).mul (((hasDerivAt_id' t).const_mul (-k)).exp) using 1
    ring
  · rw [mul_eq_zero, or_iff_right p.ne', eq_div_iff hk.ne']; constructor <;> intro h <;> linarith
  · rw [mul_pos_iff_of_pos_left p, lt_div_iff₀ hk]; constructor <;> intro h <;> linarith
  · rw [div_lt_iff₀ hk]
    refine ⟨fun h => ?_, fun h => mul_neg_of_pos_of_neg p (by linarith)⟩
    by_contra h'
    have := mul_nonneg p.le (by linarith : 0 ≤ 1 - k * t)
    linarith

example := farmakokinetika (A := 1) (k := 0.25) one_pos (by norm_num) 4

/-- Površina pločevinke s prostornino 1000 in polmerom r. -/
noncomputable def S (r : ℝ) : ℝ := 2 * Real.pi * r ^ 2 + 2000 / r

/-- Površina z višino h = 1000/(πr²).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-povrsina
besedilo: »**Površina.** $S(r) = 2\pi r^2 + 2\pi r h = 2\pi r^2 + \frac{2000}{r}$.« -/
theorem plocevinka_povrsina {r h : ℝ} (hr : 0 < r) (hh : h = 1000 / (Real.pi * r ^ 2)) :
    2 * Real.pi * r ^ 2 + 2 * Real.pi * r * h = 2 * Real.pi * r ^ 2 + 2000 / r ∧
    S r = 2 * Real.pi * r ^ 2 + 2000 / r := by
  refine ⟨?_, rfl⟩
  rw [hh]; field_simp; ring

example := plocevinka_povrsina (r := 1) one_pos rfl

/-- Višina iz prostornine πr²h = 1000.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-visina
besedilo: »**Višina iz pogoja.** $h = \frac{V}{\pi r^2} = \frac{1000}{\pi r^2}$.« -/
theorem plocevinka_visina {r : ℝ} (hr : 0 < r) (h : ℝ) :
    Real.pi * r ^ 2 * h = 1000 ↔ h = 1000 / (Real.pi * r ^ 2) := by
  rw [eq_div_iff (by positivity), mul_comm]

example := plocevinka_visina (r := 1) one_pos 1

/-- S'(r) = 4πr − 2000/r².
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-odvod
besedilo: »**Odvod.** $S'(r) = 4\pi r - \frac{2000}{r^2}$.« -/
theorem plocevinka_odvod {r : ℝ} (hr : r ≠ 0) : HasDerivAt S (4 * Real.pi * r - 2000 / r ^ 2) r := by
  show HasDerivAt (fun r => 2 * Real.pi * r ^ 2 + 2000 / r) _ r
  convert ((hasDerivAt_pow 2 r).const_mul (2 * Real.pi)).add ((hasDerivAt_const r (2000 : ℝ)).div (hasDerivAt_id' r) hr) using 1
  norm_num; ring

example := plocevinka_odvod (r := 1) one_ne_zero

/-- Stacionarni polmer je med 5,418 in 5,420.
pomozno -/
theorem polmer_meje {r : ℝ} (hr : 0 < r) (h : r ^ 3 = 500 / Real.pi) : 5.418 < r ∧ r < 5.420 := by
  have p := Real.pi_pos
  have l : 159.1 < 500 / Real.pi := by rw [lt_div_iff₀ p]; linarith [Real.pi_lt_d4]
  have u : 500 / Real.pi < 159.2 := by rw [div_lt_iff₀ p]; linarith [Real.pi_gt_d4]
  constructor
  · refine lt_of_pow_lt_pow_left₀ 3 hr.le ?_
    rw [h]; exact lt_trans (by norm_num) l
  · refine lt_of_pow_lt_pow_left₀ 3 (by norm_num) ?_
    rw [h]; exact lt_trans u (by norm_num)

/-- S'(r) = 0 ⇔ 4πr³ = 2000 ⇔ r³ = 500/π ≈ 159,15; r ≈ 5,42.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-stacionarna
besedilo: »**Stacionarna točka.** $4\pi r^3 = 2000$, $r^3 = \frac{500}{\pi} \approx 159{,}15$, $r \approx 5{,}42\,\mathrm{cm}$.« -/
theorem plocevinka_stacionarna {r : ℝ} (hr : 0 < r) : (4 * Real.pi * r - 2000 / r ^ 2 = 0 ↔ 4 * Real.pi * r ^ 3 = 2000) ∧
    (4 * Real.pi * r ^ 3 = 2000 ↔ r ^ 3 = 500 / Real.pi) ∧ |500 / Real.pi - 159.15| < 0.01 ∧
    (r ^ 3 = 500 / Real.pi → |r - 5.42| < 0.005) := by
  have p := Real.pi_pos
  refine ⟨?_, ?_, ?_, fun h => ?_⟩
  · rw [sub_eq_zero, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · rw [eq_div_iff p.ne']; constructor <;> intro h <;> linarith
  · have l : 159.14 < 500 / Real.pi := by rw [lt_div_iff₀ p]; linarith [Real.pi_lt_d6]
    have u : 500 / Real.pi < 159.16 := by rw [div_lt_iff₀ p]; linarith [Real.pi_gt_d6]
    rw [abs_lt]; constructor <;> linarith
  · obtain ⟨a, b⟩ := polmer_meje hr h
    rw [abs_lt]; constructor <;> linarith

/-- Obstaja pozitiven r z r³ = 500/π.
pomozno -/
theorem polmer_obstaja : ∃ r : ℝ, 0 < r ∧ r ^ 3 = 500 / Real.pi := by
  have p : 0 < 500 / Real.pi := by positivity
  refine ⟨(500 / Real.pi) ^ ((1 : ℝ) / 3), by positivity, ?_⟩
  rw [← Real.rpow_natCast, ← Real.rpow_mul p.le]; norm_num

example : ∃ r : ℝ, |r - 5.42| < 0.005 :=
  polmer_obstaja.elim fun r h => ⟨r, (plocevinka_stacionarna h.1).2.2.2 h.2⟩

/-- S''(r) = 4π + 4000/r³ > 0; v stacionarni točki je najmanjša površina.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-minimum
besedilo: »**Vrsta ekstrema.** $S''(r) = 4\pi + \frac{4000}{r^3} > 0$, zato je to minimum.« -/
theorem plocevinka_minimum {r : ℝ} (hr : 0 < r) (h : r ^ 3 = 500 / Real.pi) :
    HasDerivAt (fun r => 4 * Real.pi * r - 2000 / r ^ 2) (4 * Real.pi + 4000 / r ^ 3) r ∧
    4 * Real.pi + 4000 / r ^ 3 > 0 ∧ ∀ s > 0, S r ≤ S s := by
  have p := Real.pi_pos
  refine ⟨?_, by positivity, fun s hs => ?_⟩
  · convert ((hasDerivAt_id' r).const_mul (4 * Real.pi)).sub ((hasDerivAt_const r (2000 : ℝ)).div (hasDerivAt_pow 2 r)
      (pow_ne_zero 2 hr.ne')) using 1
    norm_num; field_simp; ring
  · have e : (2000 : ℝ) = 4 * Real.pi * r ^ 3 := by rw [h]; field_simp; norm_num
    have k : S s - S r = 2 * Real.pi * (s - r) ^ 2 * (s + 2 * r) / s := by
      unfold S; rw [e]; field_simp; ring
    have : 0 ≤ 2 * Real.pi * (s - r) ^ 2 * (s + 2 * r) / s := by positivity
    linarith

example : ∃ r : ℝ, ∀ s > 0, S r ≤ S s := polmer_obstaja.elim fun r h => ⟨r, (plocevinka_minimum h.1 h.2).2.2⟩

/-- Vrednost površine pri r = 5,419 je približno 553,6.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-povrsina-vrednost
besedilo: »**Površina.** $S \approx 2\pi \cdot 5{,}419^2 + \frac{2000}{5{,}419} \approx 184{,}5 + 369{,}1 \approx 553{,}6\,\mathrm{cm^2}$.« -/
theorem plocevinka_vrednost : |2 * Real.pi * 5.419 ^ 2 - 184.5| < 0.05 ∧ |(2000 : ℝ) / 5.419 - 369.1| < 0.05 ∧
    |2 * Real.pi * 5.419 ^ 2 + 2000 / 5.419 - 553.6| < 0.05 := by
  have a := Real.pi_gt_d4
  have b := Real.pi_lt_d4
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at a b ⊢ <;> linarith

/-- Pri stacionarnem polmeru je h = 2r; vrednost ≈ 10,84.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#plocevinka-visina-vrednost
besedilo: »**Višina.** $h = \frac{1000}{\pi \cdot 5{,}419^2} \approx 10{,}84\,\mathrm{cm} = 2r$.« -/
theorem plocevinka_visina_vrednost : |1000 / (Real.pi * 5.419 ^ 2) - 10.84| < 0.005 ∧
    ∀ r : ℝ, 0 < r → r ^ 3 = 500 / Real.pi → 1000 / (Real.pi * r ^ 2) = 2 * r := by
  have a := Real.pi_gt_d4
  have b := Real.pi_lt_d4
  refine ⟨?_, fun r hr h => ?_⟩
  · have l : 10.836 < 1000 / (Real.pi * 5.419 ^ 2) := by
      rw [lt_div_iff₀ (by positivity)]; norm_num at a b ⊢; linarith
    have u : 1000 / (Real.pi * 5.419 ^ 2) < 10.844 := by
      rw [div_lt_iff₀ (by positivity)]; norm_num at a b ⊢; linarith
    rw [abs_lt]; constructor <;> linarith
  · rw [eq_div_iff Real.pi_pos.ne'] at h
    rw [div_eq_iff (by positivity)]; linarith

example : ∃ r : ℝ, 1000 / (Real.pi * r ^ 2) = 2 * r :=
  polmer_obstaja.elim fun r h => ⟨r, plocevinka_visina_vrednost.2 r h.1 h.2⟩

/-! ## Preveri se -/

/-- x² − 4x + 1: f'(x) = 2x − 4, minimum f(2) = −3.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#kviz-minimum
besedilo: »$f'(x) = 2x - 4 = 0$ pri $x = 2$, $f''(x) = 2 > 0$. Minimalna vrednost je $f(2) = -3$.« -/
theorem kviz_minimum : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 4 * x + 1) (2 * x - 4) x ∧
      HasDerivAt (fun x : ℝ => 2 * x - 4) 2 x) ∧ (∀ x : ℝ, 2 * x - 4 = 0 ↔ x = 2) ∧ (2 : ℝ) > 0 ∧
    (2 : ℝ) ^ 2 - 4 * 2 + 1 = -3 ∧ ∀ x : ℝ, -3 ≤ x ^ 2 - 4 * x + 1 := by
  refine ⟨fun x => ⟨?_, ?_⟩, fun x => ?_, by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 2)]⟩
  · convert ((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul 4)).add_const 1 using 1; norm_num
  · simpa using ((hasDerivAt_id' x).const_mul 2).sub_const 4
  · constructor <;> intro h <;> linarith

/-- Vsi trije kvocienti odvodov in (sin x − x)/x³ gredo proti −1/6.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#kviz-sinus
besedilo: »$\frac{\cos x - 1}{3x^2} \to \frac{-\sin x}{6x} \to \frac{-\cos x}{6} \to -\frac{1}{6}$« -/
theorem kviz_sinus : Tendsto (fun x : ℝ => (Real.sin x - x) / x ^ 3) (𝓝[≠] 0) (𝓝 (-(1 / 6))) ∧
    Tendsto (fun x : ℝ => (Real.cos x - 1) / (3 * x ^ 2)) (𝓝[≠] 0) (𝓝 (-(1 / 6))) ∧
    Tendsto (fun x : ℝ => -Real.sin x / (6 * x)) (𝓝[≠] 0) (𝓝 (-(1 / 6))) ∧
    Tendsto (fun x : ℝ => -Real.cos x / 6) (𝓝[≠] 0) (𝓝 (-(1 / 6))) := by
  refine ⟨stisni (C := 5 / 96) fun x hx h1 => ?_, stisni (C := 5 / 96) fun x hx h1 => ?_, ?_, ?_⟩
  · have b := Real.sin_bound h1
    have e : (Real.sin x - x) / x ^ 3 - -(1 / 6) = (Real.sin x - (x - x ^ 3 / 6)) / x ^ 3 := by field_simp; ring
    have p : 0 < |x| ^ 3 := by positivity
    rw [e, abs_div, abs_pow, div_le_iff₀ p]
    have k : |x| ^ 5 ≤ |x| ^ 4 := pow_le_pow_of_le_one (abs_nonneg x) h1 (by norm_num)
    rw [show 5 / 96 * |x| * |x| ^ 3 = 5 / 96 * |x| ^ 4 by ring]
    linarith [pow_nonneg (abs_nonneg x) 4]
  · have b := Real.cos_bound h1
    have e : (Real.cos x - 1) / (3 * x ^ 2) - -(1 / 6) = (Real.cos x - (1 - x ^ 2 / 2)) / (3 * x ^ 2) := by
      field_simp; ring
    have p : 0 < |x| := abs_pos.2 hx
    rw [e, abs_div, abs_of_pos (by positivity : 0 < 3 * x ^ 2), div_le_iff₀ (by positivity)]
    refine b.trans ?_
    rw [← sq_abs x]
    have : |x| ^ 4 ≤ |x| ^ 3 := pow_le_pow_of_le_one p.le h1 (by norm_num)
    nlinarith [pow_pos p 3]
  · have h := (hasDerivAt_iff_tendsto_slope_zero.1 (Real.hasDerivAt_sin 0)).mul_const (-(1 / 6 : ℝ))
    rw [Real.cos_zero, one_mul] at h
    refine h.congr fun x => ?_
    simp only [zero_add, smul_eq_mul, Real.sin_zero, sub_zero]
    ring
  · have : ContinuousAt (fun x : ℝ => -Real.cos x / 6) 0 := by fun_prop
    have h := this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))
    simpa [neg_div] using h

/-- Vsi odvodi eˣ v 0 so 1; koeficienti 1/k! so 1, 1, 1/2.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#kviz-koeficienti
besedilo: »Vsi odvodi $e^x$ so v $0$ enaki $1$, koeficienti so $\frac{1}{k!}$: $1$, $1$, $\frac{1}{2}$.« -/
theorem kviz_koeficienti : (∀ k : ℕ, deriv^[k] Real.exp 0 = 1) ∧ (1 : ℝ) / (Nat.factorial 0) = 1 ∧
    (1 : ℝ) / (Nat.factorial 1) = 1 ∧ (1 : ℝ) / (Nat.factorial 2) = 1 / 2 := by
  refine ⟨fun k => by rw [Real.iter_deriv_exp, Real.exp_zero], ?_, ?_, ?_⟩ <;> norm_num [Nat.factorial]

/-- f' = 0 in f'' < 0 ⇒ lokalni maksimum.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#kviz-maksimum
besedilo: »Stacionarna točka z negativnim drugim odvodom je lokalni maksimum« -/
theorem kviz_maksimum {f : ℝ → ℝ} {x₀ : ℝ} (hc : ContinuousAt f x₀) (h : deriv f x₀ = 0)
    (h2 : deriv (deriv f) x₀ < 0) : IsLocalMax f x₀ := (drugi_odvod hc h).1 h2

example := kviz_maksimum (f := fun x : ℝ => -x ^ 2) (x₀ := 0) (by fun_prop) (by simp) (by simp)

/-! ## Dopolnitve -/

/-- Test s prvim odvodom: f zvezna v b, odvedljiva v okolici (razen morda v b); f' ≥ 0 levo in ≤ 0 desno ⇒ maksimum, obratno ⇒ minimum.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#prvi-odvod
besedilo: »**s prvim odvodom:** če $f'$ v $x_0$ spremeni predznak iz $+$ v $-$, je tam maksimum; iz $-$ v $+$ minimum« -/
theorem prvi_odvod_test {f : ℝ → ℝ} {b : ℝ} (h : ContinuousAt f b) (hd : ∀ᶠ x in 𝓝[≠] b, DifferentiableAt ℝ f x) :
    ((∀ᶠ x in 𝓝[<] b, 0 ≤ deriv f x) → (∀ᶠ x in 𝓝[>] b, deriv f x ≤ 0) → IsLocalMax f b) ∧
    ((∀ᶠ x in 𝓝[<] b, deriv f x ≤ 0) → (∀ᶠ x in 𝓝[>] b, 0 ≤ deriv f x) → IsLocalMin f b) :=
  ⟨fun h1 h2 => isLocalMax_of_deriv h hd h1 h2, fun h1 h2 => isLocalMin_of_deriv h hd h1 h2⟩

example := (prvi_odvod_test (f := fun _ => 1) (b := 0) (by fun_prop) (Eventually.of_forall fun _ => by fun_prop)).1
  (Eventually.of_forall fun _ => by simp) (Eventually.of_forall fun _ => by simp)
example := (prvi_odvod_test (f := fun x : ℝ => x ^ 2) (b := 0) (by fun_prop) (Eventually.of_forall fun _ => by fun_prop)).2
  (by filter_upwards [self_mem_nhdsWithin] with x hx; have hx : x < 0 := hx; simp; linarith)
  (by filter_upwards [self_mem_nhdsWithin] with x hx; have hx : 0 < x := hx; simp; linarith)

/-- Desno je f(x) → 0 (asimptota y = 0), za x → −∞ gre f(x) → ∞.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#naloga1-asimptota
besedilo: »Desno je vodoravna asimptota $y = 0$. Za $x \to -\infty$ gre $f(x) \to \infty$« -/
theorem naloga1_asimptota : Tendsto n1 atTop (𝓝 0) ∧ Tendsto n1 atBot atTop := by
  refine ⟨Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 2, ?_⟩
  have h1 : Tendsto (fun x : ℝ => x ^ 2) atBot atTop := by
    refine ((tendsto_pow_atTop (α := ℝ) two_ne_zero).comp tendsto_abs_atBot_atTop).congr fun x => ?_
    simp
  exact h1.atTop_mul_atTop₀ (Real.tendsto_exp_atTop.comp tendsto_neg_atBot_atTop)

/-- L'Hospitalovo pravilo pri 0/0: blizu a je f(x)/g(x) = f'(ξ)/g'(ξ) za neki ξ med a in x, zato ima f/g isto limito l (končno ali ±∞) kot f'/g'.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#lhopital-nic
besedilo: »Za L'Hospitalovo pravilo pri $\frac{0}{0}$ definiramo $f(a) = g(a) = 0$ in dobimo $\frac{f(x)}{g(x)} = \frac{f'(\xi_x)}{g'(\xi_x)}$ za $\xi_x$ med $a$ in $x$. Ko gre $x \to a$, gre tudi $\xi_x \to a$.« -/
theorem lhopital_nic {f g f' g' : ℝ → ℝ} {a : ℝ} (hf : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hg : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x) (h : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hf0 : Tendsto f (𝓝[≠] a) (𝓝 0)) (hg0 : Tendsto g (𝓝[≠] a) (𝓝 0)) :
    (f a = 0 → g a = 0 → ∀ᶠ x in 𝓝[≠] a, ∃ ξ ∈ uIoo a x, f x / g x = f' ξ / g' ξ) ∧
    ∀ l : Filter ℝ, Tendsto (fun x => f' x / g' x) (𝓝[≠] a) l → Tendsto (fun x => f x / g x) (𝓝[≠] a) l := by
  refine ⟨fun fa ga => ?_, fun l hq => HasDerivAt.lhopital_zero_nhdsNE hf hg h hf0 hg0 hq⟩
  obtain ⟨r, hr, H⟩ := Metric.mem_nhdsWithin_iff.1 (hf.and (hg.and h))
  have H : ∀ y, |y - a| < r → y ≠ a → HasDerivAt f (f' y) y ∧ HasDerivAt g (g' y) y ∧ g' y ≠ 0 := fun y h1 h2 => H ⟨h1, h2⟩
  have cf : ∀ y, |y - a| < r → ContinuousAt f y := fun y hy => by
    rcases eq_or_ne y a with rfl | hne
    · exact continuousAt_iff_punctured_nhds.2 (by rwa [fa])
    · exact (H y hy hne).1.continuousAt
  have cg : ∀ y, |y - a| < r → ContinuousAt g y := fun y hy => by
    rcases eq_or_ne y a with rfl | hne
    · exact continuousAt_iff_punctured_nhds.2 (by rwa [ga])
    · exact (H y hy hne).2.1.continuousAt
  have key : ∀ p q, p < q → |p - a| < r → |q - a| < r → a ∉ Ioo p q →
      ∃ ξ ∈ Ioo p q, (g q - g p) * f' ξ = (f q - f p) * g' ξ ∧ g' ξ ≠ 0 ∧ g q - g p ≠ 0 := fun p q hpq hp hq ha => by
    have s : ∀ y ∈ Icc p q, |y - a| < r := fun y hy => by
      rw [abs_lt] at *; constructor <;> linarith [hy.1, hy.2]
    have s' : ∀ y ∈ Ioo p q, HasDerivAt f (f' y) y ∧ HasDerivAt g (g' y) y ∧ g' y ≠ 0 := fun y hy =>
      H y (s y (Ioo_subset_Icc_self hy)) fun e => ha (e ▸ hy)
    have c1 : ContinuousOn f (Icc p q) := fun y hy => (cf y (s y hy)).continuousWithinAt
    have c2 : ContinuousOn g (Icc p q) := fun y hy => (cg y (s y hy)).continuousWithinAt
    obtain ⟨ξ, hξ, e⟩ := exists_ratio_hasDerivAt_eq_ratio_slope f f' hpq c1 (fun y hy => (s' y hy).1) g g' c2
      (fun y hy => (s' y hy).2.1)
    obtain ⟨c, hc, e'⟩ := exists_hasDerivAt_eq_slope g g' hpq c2 (fun y hy => (s' y hy).2.1)
    refine ⟨ξ, hξ, e, (s' ξ hξ).2.2, fun h0 => (s' c hc).2.2 ?_⟩
    rw [e', h0, zero_div]
  have ha : |a - a| < r := by simpa using hr
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Metric.ball_mem_nhds a hr)] with x hx hb
  have hb : |x - a| < r := hb
  rcases lt_or_gt_of_ne (show x ≠ a from hx) with hlt | hlt
  · obtain ⟨ξ, hξ, e, h1, h2⟩ := key x a hlt hb ha (fun h => lt_irrefl _ h.2)
    rw [fa, ga] at e
    rw [ga] at h2
    refine ⟨ξ, by rwa [uIoo_of_gt hlt], ?_⟩
    rw [div_eq_div_iff (fun h0 => h2 (by rw [h0, sub_zero])) h1]; linarith
  · obtain ⟨ξ, hξ, e, h1, h2⟩ := key a x hlt ha hb (fun h => lt_irrefl _ h.1)
    rw [fa, ga] at e
    rw [ga] at h2
    refine ⟨ξ, by rwa [uIoo_of_lt hlt], ?_⟩
    rw [div_eq_div_iff (fun h0 => h2 (by rw [h0, sub_zero])) h1]; linarith

example := (lhopital_nic (f := Real.sin) (g := fun x => x) (f' := Real.cos) (g' := fun _ => 1) (a := 0)
  (Eventually.of_forall Real.hasDerivAt_sin) (Eventually.of_forall hasDerivAt_id') (Eventually.of_forall fun _ => one_ne_zero)
  (by simpa using (Real.continuous_sin.tendsto 0).mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ)))
  (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))).1 Real.sin_zero rfl

/-- Taylorjeva formula (x₀ je a iz lekcije, f razreda Cⁿ⁺¹ na odprti množici U, ki vsebuje interval med x₀ in x): f(x) = Tₙ(x) + Rₙ(x) z Lagrangeovim ostankom za neki ξ med x₀ in x.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#taylor-ostanek
besedilo: »$$R_n(x) = \frac{f^{(n+1)}(\xi)}{(n + 1)!}(x - a)^{n+1}$$« -/
theorem taylor_lagrange {f : ℝ → ℝ} {x x₀ : ℝ} {U : Set ℝ} (n : ℕ) (hx : x₀ ≠ x) (hU : IsOpen U) (hs : uIcc x₀ x ⊆ U)
    (hf : ContDiffOn ℝ (n + 1) f U) :
    ∃ ξ ∈ uIoo x₀ x, f x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f x₀ / (k.factorial : ℝ) * (x - x₀) ^ k +
      iteratedDeriv (n + 1) f ξ / ((n + 1).factorial : ℝ) * (x - x₀) ^ (n + 1) := by
  have us : UniqueDiffOn ℝ (uIcc x₀ x) := uniqueDiffOn_uIcc hx
  have ca (y : ℝ) (hy : y ∈ uIcc x₀ x) : ContDiffAt ℝ (n + 1) f y := hf.contDiffAt (hU.mem_nhds (hs hy))
  obtain ⟨ξ, hξ, h⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (n := n) hx (hf.mono hs)
  refine ⟨ξ, hξ, ?_⟩
  rw [sub_eq_iff_eq_add] at h
  rw [h, add_comm, taylor_within_apply]
  congr 1
  · refine Finset.sum_congr rfl fun k hk => ?_
    rw [iteratedDerivWithin_eq_iteratedDeriv us ((ca _ left_mem_uIcc).of_le
      (by exact_mod_cast (Finset.mem_range.mp hk).le)) left_mem_uIcc, smul_eq_mul]
    ring
  · ring

example := taylor_lagrange (f := Real.log) (x := 2) (x₀ := 1) (U := Ioi 0) 2 (by norm_num) isOpen_Ioi
  (by rw [uIcc_of_le (by norm_num)]; exact fun y hy => lt_of_lt_of_le (zero_lt_one (α := ℝ)) hy.1)
  (contDiffOn_id.log fun y hy => ne_of_gt hy)

/-- Ocena napake Tₙ, če je |f⁽ⁿ⁺¹⁾| ≤ M med a in x (f razreda Cⁿ⁺¹ na odprti množici U, ki vsebuje ta interval).
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#taylor-napaka
besedilo: »Če je $|f^{(n+1)}| \le M$, je napaka največ $\frac{M}{(n + 1)!}|x - a|^{n+1}$.« -/
theorem taylor_napaka {f : ℝ → ℝ} {x a M : ℝ} {U : Set ℝ} (n : ℕ) (hx : a ≠ x) (hU : IsOpen U) (hs : uIcc a x ⊆ U)
    (hf : ContDiffOn ℝ (n + 1) f U)
    (hM : ∀ ξ ∈ uIoo a x, |iteratedDeriv (n + 1) f ξ| ≤ M) :
    |f x - ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f a / (k.factorial : ℝ) * (x - a) ^ k| ≤
      M / ((n + 1).factorial : ℝ) * |x - a| ^ (n + 1) := by
  obtain ⟨ξ, hξ, h⟩ := taylor_lagrange n hx hU hs hf
  rw [h, add_sub_cancel_left, abs_mul, abs_pow, abs_div, Nat.abs_cast]
  have := hM ξ hξ
  gcongr

example := taylor_napaka (f := Real.sin) (x := 1) (a := 0) (M := 1) (U := univ) 0 zero_ne_one isOpen_univ
  (subset_univ _) Real.contDiff_sin.contDiffOn (fun ξ _ => by
  rw [zero_add, iteratedDeriv_one, Real.deriv_sin]; exact Real.abs_cos_le_one ξ)

/-- Lagrangeov ostanek za ln(1 + x) pri x = 0,2 s predznakom.
pomozno -/
theorem ln_ostanek_p (n : ℕ) : ∃ ξ ∈ Ioo (0 : ℝ) 0.2, Real.log (1 + 0.2) - ∑ k ∈ Finset.range (n + 1),
      iteratedDeriv k (fun x => Real.log (1 + x)) 0 / (k.factorial : ℝ) * 0.2 ^ k =
    (-1) ^ n * (n.factorial : ℝ) / (1 + ξ) ^ (n + 1) / ((n + 1).factorial : ℝ) * 0.2 ^ (n + 1) := by
  obtain ⟨ξ, hξ, h⟩ := taylor_lagrange (f := fun x => Real.log (1 + x)) (x₀ := 0) (x := 0.2) (U := Ioi (-1)) n (by norm_num)
    isOpen_Ioi (by rw [uIcc_of_le (by norm_num)]; exact fun y hy => lt_of_lt_of_le (show (-1 : ℝ) < 0 by norm_num) hy.1)
    (ContDiffOn.log (by fun_prop) fun y hy => by have : -1 < y := hy; linarith)
  rw [uIoo_of_lt (by norm_num)] at hξ
  refine ⟨ξ, hξ, ?_⟩
  simp only [sub_zero] at h
  rw [h, primer3_splosni (by linarith [hξ.1]), add_sub_cancel_left]

/-- Ostanek R₃(0,2) za ln(1 + x): T₃ je Taylorjev polinom iz odvodov v 0, |R₃(0,2)| = 6/((1 + ξ)⁴·4!)·0,2⁴ za neki ξ ∈ (0; 0,2) in ocena 0,0004.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-ostanek
besedilo: »Ocena ostanka: $|R_3(0{,}2)| = \frac{6}{(1 + \xi)^4 \cdot 4!} \cdot 0{,}2^4 \le \frac{6}{24} \cdot 0{,}0016 = 0{,}0004$, ker je $(1 + \xi)^4 \ge 1$ za $\xi \in (0;\ 0{,}2)$.« -/
theorem primer3_ostanek :
    (∀ x, T3 x = ∑ k ∈ Finset.range 4, iteratedDeriv k (fun x => Real.log (1 + x)) 0 / (k.factorial : ℝ) * x ^ k) ∧
    ∃ ξ ∈ Ioo (0 : ℝ) 0.2, |Real.log 1.2 - T3 0.2| = 6 / ((1 + ξ) ^ 4 * (Nat.factorial 4 : ℝ)) * 0.2 ^ 4 ∧
      6 / ((1 + ξ) ^ 4 * (Nat.factorial 4 : ℝ)) * 0.2 ^ 4 ≤ 6 / 24 * 0.0016 ∧ (6 : ℝ) / 24 * 0.0016 = 0.0004 ∧
      (1 + ξ) ^ 4 ≥ 1 := by
  have T (x : ℝ) : T3 x = ∑ k ∈ Finset.range 4, iteratedDeriv k (fun x => Real.log (1 + x)) 0 / (k.factorial : ℝ) * x ^ k := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, primer3_splosni (show (-1 : ℝ) < 0 by norm_num), iteratedDeriv_zero]
    norm_num [T3, Nat.factorial]; ring
  obtain ⟨ξ, hξ, h⟩ := ln_ostanek_p 3
  have o := primer3_ocena hξ
  refine ⟨T, ξ, hξ, ?_, o.2.1, o.2.2, o.1⟩
  have p : 0 < 1 + ξ := by linarith [hξ.1]
  have e : Real.log 1.2 - T3 0.2 = -(6 / ((1 + ξ) ^ 4 * (Nat.factorial 4 : ℝ)) * 0.2 ^ 4) := by
    rw [T, show (1.2 : ℝ) = 1 + 0.2 by norm_num, h]; norm_num [Nat.factorial, div_div]; ring
  rw [e, abs_neg, abs_of_nonneg (by positivity)]

/-- Ostanek Rₙ(0,2) za ln(1 + x) in vsak n: splošna oblika z ξ ∈ (0; 0,2) in ocena.
trditev: UNI-ULFKKT-MAT/uporaba-odvoda#primer3-ostanek-n
besedilo: »Zato je $|R_n(0{,}2)| = \frac{n!}{(1 + \xi)^{n+1}(n + 1)!}\, 0{,}2^{n+1} \le \frac{0{,}2^{n+1}}{n + 1}$.« -/
theorem primer3_ostanek_n (n : ℕ) : ∃ ξ ∈ Ioo (0 : ℝ) 0.2,
    |Real.log (1 + 0.2) - ∑ k ∈ Finset.range (n + 1), iteratedDeriv k (fun x => Real.log (1 + x)) 0 /
      (k.factorial : ℝ) * 0.2 ^ k| = (n.factorial : ℝ) / ((1 + ξ) ^ (n + 1) * ((n + 1).factorial : ℝ)) * 0.2 ^ (n + 1) ∧
    (n.factorial : ℝ) / ((1 + ξ) ^ (n + 1) * ((n + 1).factorial : ℝ)) * 0.2 ^ (n + 1) ≤ 0.2 ^ (n + 1) / (n + 1) := by
  obtain ⟨ξ, hξ, h⟩ := ln_ostanek_p n
  have p : 1 ≤ (1 + ξ) ^ (n + 1) := one_le_pow₀ (by linarith [hξ.1])
  have p0 : 0 < (1 + ξ) ^ (n + 1) := by linarith
  have hn : (0 : ℝ) < n.factorial := by positivity
  refine ⟨ξ, hξ, ?_, ?_⟩
  · rw [h, abs_mul, abs_div, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, Nat.abs_cast, Nat.abs_cast,
      abs_of_pos (by positivity : (0 : ℝ) < 0.2 ^ (n + 1)), abs_of_pos p0, div_div]
  · rw [Nat.factorial_succ]
    push_cast
    rw [show (n.factorial : ℝ) / ((1 + ξ) ^ (n + 1) * ((n + 1) * n.factorial)) * 0.2 ^ (n + 1) =
      0.2 ^ (n + 1) / (n + 1) / (1 + ξ) ^ (n + 1) by field_simp]
    exact div_le_self (by positivity) p

end Evklid.Lekcije.UNI_ULFKKT_MAT.UporabaOdvoda
