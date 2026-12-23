/-
vir: content/lessons/UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti.md
sha256: bf8cd2dc71be77b7aea224f96bcd2cd15c5e9dee18d90b774b84c085d8a3ef2d
Model: funkcije so ℝ → ℝ, odvod je `deriv`/`HasDerivAt`, n-ti odvod `iteratedDeriv n`, interval je konveksna množica I. `dif f x h` = f'(x)·h je
diferencial, sprememba Δf = f(x + h) − f(x). Enote (km, s, m/s, h) so izpuščene; »≈« je dokazan z mejo napake.
Ni v Leanu: zgodbe (Mihova trditev, kamen v besedah, kamera), risba in ravnilo, navodila in seznam za izpit, sklep »odgovor polinom je gladek« kot
splošna trditev, pravilnost napačnih sklepanj iz pogostih napak (dokazani so protiprimeri).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UMFNM_NANA1.IzrekiOSrednjiVrednosti

open Filter Topology Set Real

/-- Diferencial funkcije f v točki x pri spremembi h: f'(x)·h. -/
noncomputable def dif (f : ℝ → ℝ) (x h : ℝ) : ℝ := deriv f x * h

/-- pomozno -/
theorem lag {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) := exists_deriv_eq_slope f hab hc hd

/-- pomozno -/
theorem lagm {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, f b - f a = deriv f ξ * (b - a) := by
  obtain ⟨ξ, h, e⟩ := lag hab hc hd
  exact ⟨ξ, h, by rw [e, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]⟩

/-- pomozno -/
theorem lagI {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I)
    (h : x < y) : ∃ ξ ∈ Ioo x y, ξ ∈ I ∧ f y - f x = deriv f ξ * (y - x) := by
  have s : Icc x y ⊆ I := hI.ordConnected.out hx hy
  obtain ⟨ξ, a, e⟩ := lagm h (fun t ht => (hd t (s ht)).continuousAt.continuousWithinAt)
    (fun t ht => (hd t (s (Ioo_subset_Icc_self ht))).differentiableWithinAt)
  exact ⟨ξ, a, s (Ioo_subset_Icc_self a), e⟩

/-- pomozno -/
theorem konst {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, deriv f x = 0) :
    ∀ x ∈ I, ∀ y ∈ I, f x = f y := by
  intro x hx y hy
  rcases lt_trichotomy x y with k | rfl | k
  · obtain ⟨ξ, -, m, e⟩ := lagI hI hd hx hy k
    rw [h ξ m, zero_mul] at e; linarith
  · rfl
  · obtain ⟨ξ, -, m, e⟩ := lagI hI hd hy hx k
    rw [h ξ m, zero_mul] at e; linarith

/-- pomozno -/
theorem raste {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, 0 < deriv f x) :
    StrictMonoOn f I := by
  intro x hx y hy k
  obtain ⟨ξ, -, m, e⟩ := lagI hI hd hx hy k
  have := mul_pos (h ξ m) (sub_pos.2 k)
  linarith

/-- pomozno -/
theorem pada {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, deriv f x < 0) :
    StrictAntiOn f I := by
  intro x hx y hy k
  obtain ⟨ξ, -, m, e⟩ := lagI hI hd hx hy k
  have := mul_pos (neg_pos.2 (h ξ m)) (sub_pos.2 k)
  linarith

/-- pomozno -/
theorem ocena {f : ℝ → ℝ} {I : Set ℝ} {M : ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x)
    (h : ∀ x ∈ I, |deriv f x| ≤ M) : ∀ x ∈ I, ∀ y ∈ I, |f y - f x| ≤ M * |y - x| := by
  have k : ∀ x ∈ I, ∀ y ∈ I, x < y → |f y - f x| ≤ M * |y - x| := fun x hx y hy k => by
    obtain ⟨ξ, -, m, e⟩ := lagI hI hd hx hy k
    rw [e, abs_mul]; exact mul_le_mul_of_nonneg_right (h ξ m) (abs_nonneg _)
  intro x hx y hy
  rcases lt_trichotomy x y with l | rfl | l
  · exact k x hx y hy l
  · simp
  · rw [abs_sub_comm (f y), abs_sub_comm y]; exact k y hy x hx l

/-- pomozno -/
theorem absd (x : ℝ) : (0 < x → HasDerivAt (fun x : ℝ => |x|) 1 x) ∧ (x < 0 → HasDerivAt (fun x : ℝ => |x|) (-1) x) :=
  ⟨hasDerivAt_abs_pos, hasDerivAt_abs_neg⟩

/-- pomozno -/
theorem abs_brez : ¬ ∃ ξ ∈ Ioo (-1 : ℝ) 1, HasDerivAt (fun x : ℝ => |x|) 0 ξ := by
  rintro ⟨x, -, h⟩
  rcases lt_trichotomy x 0 with k | rfl | k
  · have := h.unique ((absd x).2 k); norm_num at this
  · exact not_differentiableAt_abs_zero h.differentiableAt
  · have := h.unique ((absd x).1 k); norm_num at this

/-- pomozno -/
theorem kub_brez : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 := by
  refine ⟨by simpa using hasDerivAt_pow 3 (0 : ℝ), fun h => ?_, fun h => ?_⟩
  · obtain ⟨e, he, k⟩ := Metric.eventually_nhds_iff.1 h
    have := k (y := e / 2) (by rw [Real.dist_eq, sub_zero, abs_of_pos (by linarith)]; linarith)
    have p : 0 < (e / 2) ^ 3 := by positivity
    norm_num at this p; linarith
  · obtain ⟨e, he, k⟩ := Metric.eventually_nhds_iff.1 h
    have := k (y := -(e / 2)) (by rw [Real.dist_eq, sub_zero, abs_neg, abs_of_pos (by linarith)]; linarith)
    have p : 0 < (e / 2) ^ 3 := by positivity
    have q : (-(e / 2)) ^ 3 = -(e / 2) ^ 3 := by ring
    simp only [q] at this; norm_num at this p; linarith

/-! ## Razlaga -/

/-- Fermatov izrek z razlogom (predznaka diferenčnih količnikov, skupna limita).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#fermat
besedilo: »Če je $f$ v $c$ odvedljiva, je $f'(c) = 0$. Razlog: levo od $c$ je diferenčni količnik $\frac{f(x)-f(c)}{x-c} \ge 0$, desno $\le 0$; limita obeh je isto število $f'(c)$, torej $0$. Enako velja za lokalni minimum (Fermatov izrek).« -/
theorem fermat {f : ℝ → ℝ} {c d : ℝ} (hd : HasDerivAt f d c) :
    ((∀ᶠ x in 𝓝 c, f x ≤ f c) → d = 0 ∧ (∀ᶠ x in 𝓝[<] c, 0 ≤ (f x - f c) / (x - c)) ∧
      (∀ᶠ x in 𝓝[>] c, (f x - f c) / (x - c) ≤ 0) ∧ Tendsto (fun x => (f x - f c) / (x - c)) (𝓝[<] c) (𝓝 d) ∧
      Tendsto (fun x => (f x - f c) / (x - c)) (𝓝[>] c) (𝓝 d)) ∧ ((∀ᶠ x in 𝓝 c, f c ≤ f x) → d = 0) := by
  have t : Tendsto (fun x => (f x - f c) / (x - c)) (𝓝[≠] c) (𝓝 d) :=
    (hasDerivAt_iff_tendsto_slope.1 hd).congr fun x => by rw [slope_def_field]
  refine ⟨fun h => ⟨IsLocalMax.hasDerivAt_eq_zero h hd, ?_, ?_, t.mono_left (nhdsWithin_mono _ fun x hx => ne_of_lt hx),
    t.mono_left (nhdsWithin_mono _ fun x hx => ne_of_gt hx)⟩, fun h => IsLocalMin.hasDerivAt_eq_zero h hd⟩
  · filter_upwards [nhdsWithin_le_nhds h, self_mem_nhdsWithin] with x hx k
    exact div_nonneg_of_nonpos (by linarith) (by linarith [show x < c from k])
  · filter_upwards [nhdsWithin_le_nhds h, self_mem_nhdsWithin] with x hx k
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [show c < x from k])

example := (fermat (f := cos) (c := 0) (hasDerivAt_cos 0)).1 (Filter.Eventually.of_forall fun x => by simpa using cos_le_one x)
example := (fermat (f := fun x => x ^ 2) (c := 0) (hasDerivAt_pow 2 (0 : ℝ))).2 (Filter.Eventually.of_forall fun x => by simpa using sq_nonneg x)

/-- x³ ima v 0 odvod 0, ekstrema ni, funkcija strogo narašča.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kub
besedilo: »$f(x) = x^3$ ima $f'(0) = 0$, a v $0$ samo naraste skozi vodoravno tangento.*« -/
theorem kub : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 ∧ StrictMono fun x : ℝ => x ^ 3 :=
  ⟨kub_brez.1, kub_brez.2.1, kub_brez.2.2, Odd.strictMono_pow (by decide)⟩

/-- Rollov izrek.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#rolle
besedilo: »Naj bo $f$ zvezna na zaprtem intervalu $[a,b]$, odvedljiva na odprtem $(a,b)$ in naj velja $f(a) = f(b)$. Potem obstaja $\xi \in (a,b)$, da je $f'(\xi) = 0$.« -/
theorem rolle {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (_hd : DifferentiableOn ℝ f (Ioo a b)) (h : f a = f b) : ∃ ξ ∈ Ioo a b, deriv f ξ = 0 :=
  exists_deriv_eq_zero hab hc h

example := rolle (f := sin) (a := 0) (b := π) pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn (by simp)

/-- |x| v 0 ni odvedljiva, drugod je odvod ±1.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#abs-odvod
besedilo: »Ker $f$ v $0$ ni odvedljiva; odvod je le $\pm 1$.*« -/
theorem abs_odvod : ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 ∧ ∀ x : ℝ, (0 < x → HasDerivAt (fun x : ℝ => |x|) 1 x) ∧
    (x < 0 → HasDerivAt (fun x : ℝ => |x|) (-1) x) := ⟨not_differentiableAt_abs_zero, absd⟩

example := (abs_odvod.2 1).1 one_pos
example := (abs_odvod.2 (-1)).2 (by norm_num)

/-- Ničle odvoda sin na (0, 4π) so natanko štiri.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#sinus-stiri
besedilo: »Izrek zagotavlja vsaj eno točko, lahko jih je več. Za $\sin x$ na $[0,4\pi]$ so štiri: $\frac{\pi}{2}, \frac{3\pi}{2}, \frac{5\pi}{2}, \frac{7\pi}{2}$« -/
theorem sinus_stiri : (∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Icc a b) → DifferentiableOn ℝ f (Ioo a b) → f a = f b →
      ∃ ξ ∈ Ioo a b, deriv f ξ = 0) ∧ ∀ ξ : ℝ, (ξ ∈ Ioo 0 (4 * π) ∧ deriv sin ξ = 0) ↔ ξ = π / 2 ∨ ξ = 3 * π / 2 ∨ ξ = 5 * π / 2 ∨ ξ = 7 * π / 2 := by
  refine ⟨fun f a b h c d e => rolle h c d e, fun ξ => ?_⟩
  rw [Real.deriv_sin, Real.cos_eq_zero_iff]
  have p := Real.pi_pos
  constructor
  · rintro ⟨⟨h1, h2⟩, k, rfl⟩
    have a1 : (-1 : ℝ) < k := by
      by_contra h; have : (k : ℝ) ≤ -1 := not_lt.1 h
      nlinarith
    have a2 : (k : ℝ) < 4 := by
      by_contra h; have : (4 : ℝ) ≤ k := not_lt.1 h
      nlinarith
    have b1 : -1 < k := by exact_mod_cast a1
    have b2 : k < 4 := by exact_mod_cast a2
    interval_cases k
    · left; norm_num
    · right; left; norm_num
    · right; right; left; norm_num
    · right; right; right; norm_num
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨⟨by linarith, by linarith⟩, 0, by norm_num⟩
    · exact ⟨⟨by linarith, by linarith⟩, 1, by norm_num⟩
    · exact ⟨⟨by linarith, by linarith⟩, 2, by norm_num⟩
    · exact ⟨⟨by linarith, by linarith⟩, 3, by norm_num⟩

example := sinus_stiri.1 sin 0 π pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn (by simp)

/-- Lagrangeov izrek, pogoji.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#lagrange
besedilo: »Naj bo $f$ zvezna na $[a,b]$ in odvedljiva na $(a,b)$. Potem obstaja $\xi \in (a,b)$, da je« -/
theorem lagrange {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, (f b - f a) / (b - a) = deriv f ξ := by
  obtain ⟨ξ, h, e⟩ := lag hab hc hd
  exact ⟨ξ, h, e.symm⟩

example := lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- Lagrangeov izrek, formula.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#lagrange-formula
besedilo: »$$\frac{f(b)-f(a)}{b-a} = f'(\xi).$$« -/
theorem lagrange_formula {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, (f b - f a) / (b - a) = deriv f ξ := lagrange hab hc hd

example := lagrange_formula (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- Tangenta v ξ in sekanta imata stalno razliko (sta vzporedni); pri f(a) = f(b) je sekanta vodoravna.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#vzporednost
besedilo: »Izrek torej pravi: nekje vmes je tangenta vzporedna sekanti. Rollov izrek je poseben primer, ko je sekanta vodoravna.« -/
theorem vzporednost {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) :
    (∃ ξ ∈ Ioo a b, ∃ C, ∀ x, (f ξ + deriv f ξ * (x - ξ)) - (f a + (f b - f a) / (b - a) * (x - a)) = C) ∧
    (f a = f b → (∀ x, f a + (f b - f a) / (b - a) * (x - a) = f a) ∧ ∃ ξ ∈ Ioo a b, deriv f ξ = 0) := by
  constructor
  · obtain ⟨ξ, h, e⟩ := lag hab hc hd
    exact ⟨ξ, h, f ξ - f a + deriv f ξ * (a - ξ), fun x => by rw [← e]; ring⟩
  · intro h; exact ⟨fun x => by rw [h]; simp, rolle hab hc hd h⟩

example := (vzporednost (f := sin) (a := 0) (b := π) pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn).2 (by simp)

/-- Sonda: 36000 km v 7200 s.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#sonda
besedilo: »Povprečna hitrost je $\frac{36\,000}{7200} = 5\,\mathrm{km/s}$, zato obstaja trenutek $\xi$ z $s'(\xi) = 5\,\mathrm{km/s}$« -/
theorem sonda {s : ℝ → ℝ} (hc : ContinuousOn s (Icc 0 7200)) (hd : DifferentiableOn ℝ s (Ioo 0 7200))
    (h : s 7200 - s 0 = 36000) : (s 7200 - s 0) / (7200 - 0) = 36000 / 7200 ∧ (36000 : ℝ) / 7200 = 5 ∧
      ∃ ξ ∈ Ioo (0 : ℝ) 7200, deriv s ξ = 5 := by
  obtain ⟨ξ, k, e⟩ := lag (by norm_num) hc hd
  exact ⟨by rw [h]; norm_num, by norm_num, ξ, k, by rw [e, h]; norm_num⟩

example := sonda (s := fun t => 5 * t) (by fun_prop) (by fun_prop) (by norm_num)

/-- pomozno -/
theorem kub03 : ((3 : ℝ) ^ 3 - 0 ^ 3) / (3 - 0) = 9 ∧ (∀ ξ : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * ξ ^ 2) ξ) ∧
    (∀ ξ ∈ Ioo (0 : ℝ) 3, 3 * ξ ^ 2 = 9 ↔ ξ = √3) ∧ √3 ∈ Ioo (0 : ℝ) 3 ∧ |√3 - 1.73| < 0.005 ∧ ((0 : ℝ) + 3) / 2 = 1.5 ∧ √3 ≠ 1.5 := by
  have s := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have l : 1.73 < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have u : √3 < 1.735 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, fun ξ => by simpa using hasDerivAt_pow 3 ξ, fun ξ h => ⟨fun e => ?_, fun e => by rw [e, s]; norm_num⟩,
    ⟨by linarith, by linarith⟩, by rw [abs_lt]; constructor <;> linarith, by norm_num, by intro h; linarith⟩
  rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) h.1.le]; linarith

/-- x³ na [0, 3].
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kub-tocka
besedilo: »za $f(x) = x^3$ na $[0,3]$ je naklon sekante $9$. Kje je $\xi$? *Iz $3\xi^2 = 9$ sledi $\xi = \sqrt 3 \approx 1{,}73$, ne sredina $1{,}5$.*« -/
theorem kub_tocka : ((3 : ℝ) ^ 3 - 0 ^ 3) / (3 - 0) = 9 ∧ (∀ ξ : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * ξ ^ 2) ξ) ∧
    (∀ ξ ∈ Ioo (0 : ℝ) 3, 3 * ξ ^ 2 = 9 ↔ ξ = √3) ∧ √3 ∈ Ioo (0 : ℝ) 3 ∧ |√3 - 1.73| < 0.005 ∧ ((0 : ℝ) + 3) / 2 = 1.5 ∧
    √3 ≠ 1.5 := kub03

example := kub_tocka.2.2.1 1 (by norm_num)

/-- Lagrange v obliki f(y) − f(x) = f'(ξ)(y − x); iz f' > 0 in y > x sledi f(y) > f(x).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#zapis
besedilo: »Lagrangeov izrek zapišemo kot $f(y) - f(x) = f'(\xi)(y - x)$ za neki $\xi$ med $x$ in $y$« -/
theorem zapis {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I)
    (h : x ≠ y) : ∃ ξ ∈ Ioo (min x y) (max x y), f y - f x = deriv f ξ * (y - x) := by
  rcases lt_or_gt_of_ne h with k | k
  · obtain ⟨ξ, a, -, e⟩ := lagI hI hd hx hy k
    exact ⟨ξ, by rwa [min_eq_left k.le, max_eq_right k.le], e⟩
  · obtain ⟨ξ, a, -, e⟩ := lagI hI hd hy hx k
    exact ⟨ξ, by rwa [min_eq_right k.le, max_eq_left k.le], by linarith⟩

example := zapis (f := Real.exp) convex_univ (fun _ _ => Real.differentiableAt_exp) (mem_univ 0) (mem_univ 1) zero_ne_one

/-- Tabela: f' = 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#tabela-nic
besedilo: »| $f'(x) = 0$ povsod | $f$ je konstantna |« -/
theorem tabela_nic {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, deriv f x = 0) :
    ∀ x ∈ I, ∀ y ∈ I, f x = f y := konst hI hd h

example := tabela_nic (f := fun _ => 1) convex_univ (by simp) (by simp)

/-- Tabela: f' > 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#tabela-poz
besedilo: »| $f'(x) > 0$ povsod | $f$ strogo narašča |« -/
theorem tabela_poz {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, 0 < deriv f x) :
    StrictMonoOn f I := raste hI hd h

example := tabela_poz (f := fun x => x) convex_univ (by simp) (by simp)

/-- Tabela: f' < 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#tabela-neg
besedilo: »| $f'(x) < 0$ povsod | $f$ strogo pada |« -/
theorem tabela_neg {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) (h : ∀ x ∈ I, deriv f x < 0) :
    StrictAntiOn f I := pada hI hd h

example := tabela_neg (f := fun x => -x) convex_univ (fun x _ => by fun_prop) (by simp)

/-- Tabela: |f'| ≤ M.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#tabela-ocena
besedilo: »| $\lvert f'(x)\rvert \le M$ povsod | $\lvert f(y) - f(x)\rvert \le M\lvert y - x\rvert$ |« -/
theorem tabela_ocena {f : ℝ → ℝ} {I : Set ℝ} {M : ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x)
    (h : ∀ x ∈ I, |deriv f x| ≤ M) : ∀ x ∈ I, ∀ y ∈ I, |f y - f x| ≤ M * |y - x| := ocena hI hd h

example := tabela_ocena (f := fun x => x) (M := 1) convex_univ (by simp) (by simp)

/-- |sin y − sin x| ≤ |y − x|.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#sinus-ocena
besedilo: »ker je $|\cos x| \le 1$, velja $|\sin y - \sin x| \le |y - x|$ za vse $x, y$.« -/
theorem sinus_ocena : (∀ x : ℝ, |cos x| ≤ 1) ∧ ∀ x y : ℝ, |sin y - sin x| ≤ |y - x| := by
  refine ⟨Real.abs_cos_le_one, fun x y => ?_⟩
  have := ocena (f := sin) (M := 1) convex_univ (fun _ _ => Real.differentiableAt_sin)
    (fun x _ => by rw [Real.deriv_sin]; exact Real.abs_cos_le_one x) x (mem_univ _) y (mem_univ _)
  rwa [one_mul] at this

/-- f' = g' na intervalu: (f − g)' = 0, f in g se razlikujeta za konstanto.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#enaka-odvoda
besedilo: »Razlikujeta se za konstanto, ker je $(f-g)' = 0$.*« -/
theorem enaka_odvoda {f g : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hf : ∀ x ∈ I, DifferentiableAt ℝ f x)
    (hg : ∀ x ∈ I, DifferentiableAt ℝ g x) (h : ∀ x ∈ I, deriv f x = deriv g x) :
    (∀ x ∈ I, deriv (f - g) x = 0) ∧ ∃ C, ∀ x ∈ I, f x = g x + C := by
  have e : ∀ x ∈ I, deriv (f - g) x = 0 := fun x hx => by rw [deriv_sub (hf x hx) (hg x hx), h x hx, sub_self]
  refine ⟨e, ?_⟩
  rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨0, by simp⟩
  · refine ⟨f a - g a, fun x hx => ?_⟩
    have := konst hI (fun x hx => (hf x hx).sub (hg x hx)) e x hx a ha
    simp only [Pi.sub_apply] at this; linarith

example := enaka_odvoda (f := fun x => x) (g := fun x => x) convex_univ (by simp) (by simp) (by simp)

/-- pomozno -/
theorem oh {f : ℝ → ℝ} {d x : ℝ} : HasDerivAt f d x ↔ Tendsto (fun h => (f (x + h) - f x - d * h) / h) (𝓝[≠] 0) (𝓝 0) := by
  rw [hasDerivAt_iff_tendsto_slope_zero, ← tendsto_sub_nhds_zero_iff]
  refine tendsto_congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  have : h ≠ 0 := hh
  rw [smul_eq_mul]; field_simp

/-- Diferencial je sprememba po tangenti T: T(x + h) − T(x) = f'(x)·h.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#diferencial
besedilo: »$$\mathrm{d}f = f'(x)\,\mathrm{d}x, \qquad \mathrm{d}x = \Delta x.$$« -/
theorem diferencial (f : ℝ → ℝ) (x h : ℝ) : dif f x h = deriv f x * h ∧
    dif f x ((x + h) - x) = (f x + deriv f x * ((x + h) - x)) - (f x + deriv f x * (x - x)) := by
  unfold dif; exact ⟨rfl, by ring⟩

/-- df je sprememba po tangenti; (Δf − df)/Δx → 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#diferencial-napaka
besedilo: »To je sprememba, ki bi jo dobili, če bi se gibali po tangenti namesto po grafu. Za majhne $\Delta x$ velja $\Delta f \approx \mathrm{d}f$, napaka pa gre proti $0$ hitreje kot $\Delta x$.« -/
theorem diferencial_napaka {f : ℝ → ℝ} {x : ℝ} (hf : DifferentiableAt ℝ f x) :
    (∀ h, dif f x h = (f x + deriv f x * ((x + h) - x)) - f x) ∧
    Tendsto (fun h => f (x + h) - f x - dif f x h) (𝓝 0) (𝓝 0) ∧
    Tendsto (fun h => (f (x + h) - f x - dif f x h) / h) (𝓝[≠] 0) (𝓝 0) := by
  refine ⟨fun h => by unfold dif; ring, ?_, oh.1 hf.hasDerivAt⟩
  have c : ContinuousAt (fun h => f (x + h) - f x - dif f x h) 0 := by
    have : ContinuousAt (fun h => f (x + h)) 0 := ContinuousAt.comp (g := f) (by simpa using hf.continuousAt) (by fun_prop)
    unfold dif; exact (this.sub continuousAt_const).sub (by fun_prop)
  simpa [dif] using c.tendsto

example := diferencial_napaka (f := fun x => x) (x := 0) (by simp)

/-- √4,1 ≈ 2,025.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#koren-41
besedilo: »$\mathrm{d}f = \frac{1}{2\sqrt 4}\cdot 0{,}1 = 0{,}025$, torej $\sqrt{4{,}1} \approx 2{,}025$; točno je $2{,}0248\ldots$*« -/
theorem koren_41 : dif sqrt 4 0.1 = 1 / (2 * √4) * 0.1 ∧ 1 / (2 * √4) * 0.1 = 0.025 ∧ √4 + 0.025 = 2.025 ∧ |√4.1 - 2.025| < 0.0005 ∧
    2.0248 ≤ √4.1 ∧ √4.1 < 2.0249 := by
  have h4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have l : 2.0248 ≤ √(4.1 : ℝ) := Real.le_sqrt_of_sq_le (by norm_num)
  have u : √(4.1 : ℝ) < 2.0249 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by unfold dif; rw [(Real.hasDerivAt_sqrt (by norm_num)).deriv], by rw [h4]; norm_num, by rw [h4]; norm_num, ?_, l, u⟩
  rw [abs_lt]; constructor <;> linarith

/-- Višji odvodi.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#visji
besedilo: »je njen odvod **drugi odvod** $f'' = (f')'$. Naprej $f''' = (f'')'$, splošno $f^{(n)} = \big(f^{(n-1)}\big)'$« -/
theorem visji (f : ℝ → ℝ) : iteratedDeriv 1 f = deriv f ∧ iteratedDeriv 2 f = deriv (deriv f) ∧
    iteratedDeriv 3 f = deriv (iteratedDeriv 2 f) ∧ ∀ n : ℕ, 1 ≤ n → iteratedDeriv n f = deriv (iteratedDeriv (n - 1) f) := by
  refine ⟨iteratedDeriv_one, by rw [iteratedDeriv_succ, iteratedDeriv_one], iteratedDeriv_succ, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact iteratedDeriv_succ

example := (visji exp).2.2.2 1 le_rfl

/-- Predznak drugega odvoda pove, ali f' narašča ali pada in ali je graf konveksen ali konkaven.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#predznak-drugega
besedilo: »Predznak $f''$ pove, ali $f'$ narašča ali pada, torej kako se graf ukrivlja.« -/
theorem predznak_drugega {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hf : ContinuousOn f I) (hc : ContinuousOn (deriv f) I) :
    ((∀ x ∈ interior I, 0 < deriv (deriv f) x) → StrictMonoOn (deriv f) I ∧ StrictConvexOn ℝ I f) ∧
    ((∀ x ∈ interior I, deriv (deriv f) x < 0) → StrictAntiOn (deriv f) I ∧ StrictConcaveOn ℝ I f) :=
  ⟨fun h => ⟨strictMonoOn_of_deriv_pos hI hc h, strictConvexOn_of_deriv2_pos hI hf h⟩,
    fun h => ⟨strictAntiOn_of_deriv_neg hI hc h, strictConcaveOn_of_deriv2_neg hI hf h⟩⟩

example := (predznak_drugega (f := exp) convex_univ (by fun_prop) (by rw [Real.deriv_exp]; fun_prop)).1 fun x _ => by
  rw [Real.deriv_exp, Real.deriv_exp]; exact exp_pos x
example := (predznak_drugega (f := fun x => -exp x) convex_univ (by fun_prop) (by simp only [deriv.fun_neg', Real.deriv_exp]; fun_prop)).2 fun x _ => by
  simp only [deriv.fun_neg', Real.deriv_exp]; linarith [exp_pos x]

/-- pomozno -/
theorem polid (p : Polynomial ℝ) (k : ℕ) : iteratedDeriv k (fun x => p.eval x) = fun x => (Polynomial.derivative^[k] p).eval x := by
  induction k with
  | zero => simp
  | succ k ih => rw [iteratedDeriv_succ, ih, Function.iterate_succ_apply']; ext x; simp

/-- Odvodi x⁴; odvod zniža stopnjo za 1, po n odvodih ostane n!·aₙ, nato 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#polinom
besedilo: »$f' = 4x^3$, $f'' = 12x^2$, $f''' = 24x$, $f^{(4)} = 24$, $f^{(5)} = 0$. Vsak odvod zniža stopnjo za $1$. Po $n$ odvodih ostane konstanta $n!\cdot a_n$, naslednji odvod je $0$, in vsi nadaljnji tudi.« -/
theorem polinom : (deriv (fun x : ℝ => x ^ 4) = fun x => 4 * x ^ 3) ∧ (iteratedDeriv 2 (fun x : ℝ => x ^ 4) = fun x => 12 * x ^ 2) ∧
    (iteratedDeriv 3 (fun x : ℝ => x ^ 4) = fun x => 24 * x) ∧ (iteratedDeriv 4 (fun x : ℝ => x ^ 4) = fun _ => 24) ∧
    (iteratedDeriv 5 (fun x : ℝ => x ^ 4) = fun _ => 0) ∧
    ∀ p : Polynomial ℝ, (p.natDegree ≠ 0 → p.derivative.natDegree = p.natDegree - 1) ∧
      (iteratedDeriv p.natDegree (fun x => p.eval x) = fun _ => (p.natDegree.factorial : ℝ) * p.leadingCoeff) ∧
      ∀ m > p.natDegree, iteratedDeriv m (fun x => p.eval x) = fun _ => 0 := by
  have h1 : deriv (fun x : ℝ => x ^ 4) = fun x => 4 * x ^ 3 := by ext x; simp
  have h2 : iteratedDeriv 2 (fun x : ℝ => x ^ 4) = fun x => 12 * x ^ 2 := by
    rw [iteratedDeriv_succ, iteratedDeriv_one, h1]; ext x
    rw [((hasDerivAt_pow 3 x).const_mul 4).deriv]; norm_num; ring
  have h3 : iteratedDeriv 3 (fun x : ℝ => x ^ 4) = fun x => 24 * x := by
    rw [iteratedDeriv_succ, h2]; ext x
    rw [((hasDerivAt_pow 2 x).const_mul 12).deriv]; norm_num; ring
  have h4 : iteratedDeriv 4 (fun x : ℝ => x ^ 4) = fun _ => 24 := by
    rw [iteratedDeriv_succ, h3]; ext x
    rw [((hasDerivAt_id' x).const_mul 24).deriv]; norm_num
  have h5 : iteratedDeriv 5 (fun x : ℝ => x ^ 4) = fun _ => 0 := by
    rw [iteratedDeriv_succ, h4]; ext x; simp
  refine ⟨h1, h2, h3, h4, h5, fun p => ⟨fun _ => Polynomial.natDegree_derivative p, ?_, fun m hm => ?_⟩⟩
  · rw [polid]; ext x
    have : Polynomial.derivative^[p.natDegree] p = Polynomial.C ((p.natDegree.factorial : ℝ) * p.leadingCoeff) := by
      ext m
      rw [Polynomial.coeff_iterate_derivative, Polynomial.coeff_C]
      split_ifs with h
      · subst h; simp [Nat.descFactorial_self]
      · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega), smul_zero]
    rw [this, Polynomial.eval_C]
  · rw [polid, Polynomial.iterate_derivative_eq_zero hm]; ext x; simp

example := (polinom.2.2.2.2.2 Polynomial.X).1 (by simp)
example := (polinom.2.2.2.2.2 Polynomial.X).2.2 2 (by simp)

/-! ## Primer 1 -/

/-- Višina kamna h(t) = 8,1t − 0,81t². -/
noncomputable def h1 (t : ℝ) : ℝ := 8.1 * t - 0.81 * t ^ 2

/-- pomozno -/
theorem h1d (t : ℝ) : HasDerivAt h1 (8.1 - 1.62 * t) t := by
  show HasDerivAt (fun t => 8.1 * t - 0.81 * t ^ 2) _ t
  exact (((hasDerivAt_id' t).const_mul 8.1).sub ((hasDerivAt_pow 2 t).const_mul 0.81)).congr_deriv (by norm_num; ring)

/-- Formula: Rollov izrek.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-rolle
besedilo: »Rollov izrek: $f$ zvezna na $[a,b]$, odvedljiva na $(a,b)$, $f(a) = f(b)$ $\Rightarrow$ obstaja $\xi \in (a,b)$, $f'(\xi) = 0$.« -/
theorem p1_rolle {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) (h : f a = f b) : ∃ ξ ∈ Ioo a b, deriv f ξ = 0 := rolle hab hc hd h

example := p1_rolle (f := sin) (a := 0) (b := π) pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn (by simp)

/-- Pogoji.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-pogoji
besedilo: »Pogoji: $h$ je polinom, torej zvezen in odvedljiv povsod; $h(10) = 81 - 81 = 0 = h(0)$.« -/
theorem p1_pogoji : (∃ p : Polynomial ℝ, ∀ t, h1 t = p.eval t) ∧ Continuous h1 ∧ Differentiable ℝ h1 ∧ h1 10 = 81 - 81 ∧ (81 : ℝ) - 81 = 0 ∧ h1 0 = 0 := by
  have d : Differentiable ℝ h1 := fun t => (h1d t).differentiableAt
  refine ⟨⟨Polynomial.C 8.1 * Polynomial.X - Polynomial.C 0.81 * Polynomial.X ^ 2, fun t => by simp [h1]⟩, d.continuous, d, ?_, ?_, ?_⟩ <;>
    norm_num [h1]

/-- Odvod.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-odvod
besedilo: »Odvod: $h'(t) = 8{,}1 - 1{,}62\,t$.« -/
theorem p1_odvod (t : ℝ) : deriv h1 t = 8.1 - 1.62 * t := (h1d t).deriv

/-- ξ = 5.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-xi
besedilo: »Iz $h'(\xi) = 0$ dobimo $\xi = \dfrac{8{,}1}{1{,}62} = 5\,\mathrm{s}$, kar leži v $(0,10)$.« -/
theorem p1_xi : (∀ ξ, deriv h1 ξ = 0 ↔ ξ = 8.1 / 1.62) ∧ (8.1 : ℝ) / 1.62 = 5 ∧ (5 : ℝ) ∈ Ioo (0 : ℝ) 10 := by
  refine ⟨fun ξ => ?_, by norm_num, by norm_num⟩
  rw [(h1d ξ).deriv, eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Višina.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-visina
besedilo: »Višina: $h(5) = 40{,}5 - 20{,}25 = 20{,}25\,\mathrm{m}$.« -/
theorem p1_visina : h1 5 = 40.5 - 20.25 ∧ (40.5 : ℝ) - 20.25 = 20.25 := by norm_num [h1]

/-- Odgovor: hitrost 0, največja višina 20,25 nad h(0).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p1-odgovor
besedilo: »Odgovor: ob $t = 5\,\mathrm{s}$ kamen miruje v najvišji točki, $20{,}25\,\mathrm{m}$ nad točko meta.« -/
theorem p1_odgovor : deriv h1 5 = 0 ∧ (∀ t, h1 t ≤ h1 5) ∧ h1 5 - h1 0 = 20.25 := by
  refine ⟨by rw [(h1d 5).deriv]; norm_num, fun t => ?_, by norm_num [h1]⟩
  norm_num [h1]; nlinarith [sq_nonneg (t - 5)]

/-! ## Primer 2 -/

/-- Prostornina krogle. -/
noncomputable def V (r : ℝ) : ℝ := 4 / 3 * π * r ^ 3

/-- pomozno -/
theorem Vd (r : ℝ) : HasDerivAt V (4 * π * r ^ 2) r := by
  show HasDerivAt (fun r => 4 / 3 * π * r ^ 3) _ r
  exact ((hasDerivAt_pow 3 r).const_mul (4 / 3 * π)).congr_deriv (by norm_num; ring)

/-- pomozno -/
theorem Vrel {r : ℝ} (hr : r ≠ 0) (dr : ℝ) : dif V r dr / V r = 3 * dr / r := by
  unfold dif V; rw [show (fun r => 4 / 3 * π * r ^ 3) = V from rfl, (Vd r).deriv]
  have := Real.pi_ne_zero
  field_simp

/-- dV in dV/V.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-formula
besedilo: »$\mathrm{d}V = V'(r)\,\mathrm{d}r = 4\pi r^2\,\mathrm{d}r$, $\quad \dfrac{\mathrm{d}V}{V} = \dfrac{3\,\mathrm{d}r}{r}$« -/
theorem p2_formula (r dr : ℝ) : dif V r dr = deriv V r * dr ∧ deriv V r * dr = 4 * π * r ^ 2 * dr ∧ (r ≠ 0 → dif V r dr / V r = 3 * dr / r) :=
  ⟨rfl, by rw [(Vd r).deriv], fun h => Vrel h dr⟩

example := (p2_formula 1 1).2.2 one_ne_zero

/-- Odvod prostornine.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-odvod
besedilo: »Odvod: $V'(r) = 4\pi r^2$« -/
theorem p2_odvod (r : ℝ) : deriv V r = 4 * π * r ^ 2 := (Vd r).deriv

/-- pomozno -/
theorem p2n : dif V 1737 2 = 4 * π * 1737 ^ 2 * 2 ∧ |dif V 1737 2 - 7.58 * 10 ^ 7| < 5 * 10 ^ 4 ∧ |V 1737 - 2.20 * 10 ^ 10| < 5 * 10 ^ 7 := by
  have e : dif V 1737 2 = 4 * π * 1737 ^ 2 * 2 := by unfold dif; rw [(Vd _).deriv]
  have l := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  refine ⟨e, ?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> norm_num <;> linarith
  · unfold V; rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- dV ≈ 7,58·10⁷.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-dv
besedilo: »Diferencial: $\mathrm{d}V = 4\pi \cdot 1737^2 \cdot 2 \approx 7{,}58\cdot 10^{7}\,\mathrm{km^3}$.« -/
theorem p2_dv : dif V 1737 2 = 4 * π * 1737 ^ 2 * 2 ∧ |dif V 1737 2 - 7.58 * 10 ^ 7| < 5 * 10 ^ 4 := ⟨p2n.1, p2n.2.1⟩

/-- V ≈ 2,20·10¹⁰.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-v
besedilo: »Prostornina: $V \approx 2{,}20 \cdot 10^{10}\,\mathrm{km^3}$.« -/
theorem p2_v : |V 1737 - 2.20 * 10 ^ 10| < 5 * 10 ^ 7 := p2n.2.2

/-- Relativna napaka.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-rel
besedilo: »Relativno: $\dfrac{\mathrm{d}V}{V} = \dfrac{3 \cdot 2}{1737} \approx 0{,}0035$, ker se $\pi$ in $r^2$ okrajšata.« -/
theorem p2_rel : dif V 1737 2 / V 1737 = 3 * 2 / 1737 ∧ |(3 : ℝ) * 2 / 1737 - 0.0035| < 0.00005 ∧
    ∀ r dr : ℝ, r ≠ 0 → (4 * π * r ^ 2 * dr) / (4 / 3 * π * r ^ 3) = 3 * dr / r := by
  refine ⟨Vrel (by norm_num) 2, by norm_num [abs_lt], fun r dr hr => ?_⟩
  have := Real.pi_ne_zero
  field_simp

example := p2_rel.2.2 1 1 one_ne_zero

/-- Odgovor.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p2-odgovor
besedilo: »Odgovor: prostornina je negotova za približno $7{,}6\cdot 10^7\,\mathrm{km^3}$, kar je $0{,}35\,\%$; relativna napaka prostornine je trikrat večja od relativne napake polmera.« -/
theorem p2_odgovor : |dif V 1737 2 - 7.6 * 10 ^ 7| < 5 * 10 ^ 5 ∧ (0.35 : ℝ) / 100 = 0.0035 ∧ |dif V 1737 2 / V 1737 - 0.0035| < 0.00005 ∧
    ∀ r dr : ℝ, r ≠ 0 → dif V r dr / V r = 3 * (dr / r) := by
  refine ⟨?_, by norm_num, by rw [p2_rel.1]; exact p2_rel.2.1, fun r dr h => by rw [Vrel h, mul_div_assoc]⟩
  have := abs_lt.1 p2n.2.1
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := p2_odgovor.2.2.2 1 1 one_ne_zero

/-! ## Primer 3 -/

/-- pomozno -/
theorem p3 {v : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : ContinuousOn v (Icc 0 T)) (hd : DifferentiableOn ℝ v (Ioo 0 T))
    (h0 : v 0 = 3000) (h1 : v T = 11200) : ∃ ξ ∈ Ioo 0 T, 11200 - 3000 = deriv v ξ * T ∧ 8200 = deriv v ξ * T := by
  obtain ⟨ξ, h, e⟩ := lagm hT hc hd
  rw [h0, h1, sub_zero] at e
  exact ⟨ξ, h, e, by linarith⟩

/-- pomozno -/
theorem p3l {v : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : ContinuousOn v (Icc 0 T)) (hd : DifferentiableOn ℝ v (Ioo 0 T))
    (h0 : v 0 = 3000) (h1 : v T = 11200) (hM : ∀ t ∈ Ioo 0 T, |deriv v t| ≤ 40) : 8200 ≤ 40 * T ∧ 205 ≤ T := by
  obtain ⟨ξ, h, -, e⟩ := p3 hT hc hd h0 h1
  have := mul_le_mul_of_nonneg_right ((le_abs_self _).trans (hM ξ h)) hT.le
  constructor <;> linarith

/-- pomozno -/
theorem p3w : ContinuousOn (fun t : ℝ => 3000 + 40 * t) (Icc 0 205) ∧ DifferentiableOn ℝ (fun t : ℝ => 3000 + 40 * t) (Ioo 0 205) ∧
    (fun t : ℝ => 3000 + 40 * t) 0 = 3000 ∧ (fun t : ℝ => 3000 + 40 * t) 205 = 11200 ∧
    ∀ t ∈ Ioo (0 : ℝ) 205, |deriv (fun t : ℝ => 3000 + 40 * t) t| ≤ 40 := by
  refine ⟨by fun_prop, by fun_prop, by norm_num, by norm_num, fun t _ => ?_⟩
  rw [(((hasDerivAt_id' t).const_mul 40).const_add 3000).deriv]; norm_num

/-- Lagrange za v; v' = s''.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-formula
besedilo: »$v(T) - v(0) = v'(\xi)\,T$, in $v' = s''$ je pospešek.« -/
theorem p3_formula {v s : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : ContinuousOn v (Icc 0 T)) (hd : DifferentiableOn ℝ v (Ioo 0 T)) (hs : v = deriv s) :
    (∃ ξ ∈ Ioo 0 T, v T - v 0 = deriv v ξ * T) ∧ deriv v = iteratedDeriv 2 s := by
  obtain ⟨ξ, h, e⟩ := lagm hT hc hd
  exact ⟨⟨ξ, h, by rwa [sub_zero] at e⟩, by rw [hs, (visji s).2.1]⟩

example := p3_formula (v := deriv exp) (s := exp) (T := 1) one_pos (by rw [Real.deriv_exp]; exact Real.continuous_exp.continuousOn)
  (by rw [Real.deriv_exp]; exact Real.differentiable_exp.differentiableOn) rfl

/-- Pospešek je drugi odvod lege in prvi odvod hitrosti v = s'.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-pospesek
besedilo: »Pospešek je drugi odvod lege, torej prvi odvod hitrosti« -/
theorem p3_pospesek (s : ℝ → ℝ) : iteratedDeriv 2 s = deriv (deriv s) := (visji s).2.1

/-- Korak 2.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-lagrange
besedilo: »Obstaja $\xi \in (0,T)$: $11\,200 - 3000 = v'(\xi)\,T$, torej $8200 = v'(\xi)\,T$.« -/
theorem p3_lagrange {v : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : ContinuousOn v (Icc 0 T)) (hd : DifferentiableOn ℝ v (Ioo 0 T))
    (h0 : v 0 = 3000) (h1 : v T = 11200) : ∃ ξ ∈ Ioo 0 T, 11200 - 3000 = deriv v ξ * T ∧ 8200 = deriv v ξ * T := p3 hT hc hd h0 h1

example := p3_lagrange (T := 205) (by norm_num) p3w.1 p3w.2.1 p3w.2.2.1 p3w.2.2.2.1

/-- Korak 3.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-meja
besedilo: »Ker je $v'(\xi) \le 40$, je $8200 \le 40\,T$.« -/
theorem p3_meja {v : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : ContinuousOn v (Icc 0 T)) (hd : DifferentiableOn ℝ v (Ioo 0 T))
    (h0 : v 0 = 3000) (h1 : v T = 11200) (hM : ∀ t ∈ Ioo 0 T, |deriv v t| ≤ 40) : 8200 ≤ 40 * T := (p3l hT hc hd h0 h1 hM).1

example := p3_meja (T := 205) (by norm_num) p3w.1 p3w.2.1 p3w.2.2.1 p3w.2.2.2.1 p3w.2.2.2.2

/-- Korak 4.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-cas
besedilo: »Od tod $T \ge \dfrac{8200}{40} = 205\,\mathrm{s}$.« -/
theorem p3_cas : (8200 : ℝ) / 40 = 205 ∧ ∀ T : ℝ, 8200 ≤ 40 * T ↔ T ≥ 8200 / 40 :=
  ⟨by norm_num, fun T => by constructor <;> intro h <;> linarith⟩

/-- Odgovor: vsaj 205 s (doseženo pri stalnem pospešku 40), manj kot 210 s = 3,5 min.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p3-odgovor
besedilo: »Odgovor: potrebuje vsaj $205\,\mathrm{s}$, malo manj kot $3{,}5$ minute; manj ne gre pri nobenem načinu pospeševanja.« -/
theorem p3_odgovor : IsLeast {T : ℝ | 0 < T ∧ ∃ v : ℝ → ℝ, ContinuousOn v (Icc 0 T) ∧ DifferentiableOn ℝ v (Ioo 0 T) ∧ v 0 = 3000 ∧
    v T = 11200 ∧ ∀ t ∈ Ioo 0 T, |deriv v t| ≤ 40} 205 ∧ (205 : ℝ) < 3.5 * 60 :=
  ⟨⟨⟨by norm_num, _, p3w⟩, fun _ ⟨hT, _, a, b, c, d, e⟩ => (p3l hT a b c d e).2⟩, by norm_num⟩

/-! ## Primer 4 -/

/-- pomozno -/
theorem xe (n : ℕ) : iteratedDeriv n (fun x : ℝ => x * exp x) = fun x => (x + n) * exp x := by
  induction n with
  | zero => ext x; simp
  | succ n ih =>
    rw [iteratedDeriv_succ, ih]; ext x
    exact (((hasDerivAt_id' x).add_const (n : ℝ)).mul (Real.hasDerivAt_exp x)).deriv.trans (by push_cast; ring)

/-- Pravilo za produkt in (eˣ)' = eˣ.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p4-formula
besedilo: »Pravilo za produkt: $(uv)' = u'v + uv'$; $(e^x)' = e^x$« -/
theorem p4_formula : (∀ (u v : ℝ → ℝ) (x : ℝ), DifferentiableAt ℝ u x → DifferentiableAt ℝ v x →
    deriv (fun x => u x * v x) x = deriv u x * v x + u x * deriv v x) ∧ ∀ x : ℝ, deriv exp x = exp x :=
  ⟨fun _ _ _ a b => (a.hasDerivAt.mul b.hasDerivAt).deriv, fun x => (Real.hasDerivAt_exp x).deriv⟩

example := p4_formula.1 exp exp 0 Real.differentiableAt_exp Real.differentiableAt_exp

/-- Prvi odvod.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p4-prvi
besedilo: »$f'(x) = e^x + x e^x = (x+1)\,e^x$.« -/
theorem p4_prvi (x : ℝ) : deriv (fun x : ℝ => x * exp x) x = exp x + x * exp x ∧ exp x + x * exp x = (x + 1) * exp x := by
  have := congrFun (xe 1) x
  rw [iteratedDeriv_one] at this
  refine ⟨by rw [this]; push_cast; ring, by ring⟩

/-- Drugi odvod.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p4-drugi
besedilo: »$f''(x) = e^x + (x+1)\,e^x = (x+2)\,e^x$.« -/
theorem p4_drugi (x : ℝ) : iteratedDeriv 2 (fun x : ℝ => x * exp x) x = exp x + (x + 1) * exp x ∧
    exp x + (x + 1) * exp x = (x + 2) * exp x := by
  refine ⟨by rw [xe]; push_cast; ring, by ring⟩

/-- Peti in n-ti odvod.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#p4-odgovor
besedilo: »$f^{(5)}(x) = (x+5)\,e^x$, zato $f^{(5)}(0) = 5 \cdot e^0 = 5$. Formulo $f^{(n)}(x) = (x+n)\,e^x$ dokažeš z indukcijo.« -/
theorem p4_odgovor : (∀ x : ℝ, iteratedDeriv 5 (fun x : ℝ => x * exp x) x = (x + 5) * exp x) ∧
    iteratedDeriv 5 (fun x : ℝ => x * exp x) 0 = 5 * exp 0 ∧ 5 * exp 0 = 5 ∧
    ∀ (n : ℕ) (x : ℝ), iteratedDeriv n (fun x : ℝ => x * exp x) x = (x + n) * exp x :=
  ⟨fun x => by rw [xe]; norm_num, by rw [xe]; norm_num, by simp, fun n x => by rw [xe]⟩

/-! ## Pogoste napake -/

/-- |x| na [−1, 1].
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#napaka-abs
besedilo: »$|x|$ ima v krajiščih intervala $[-1,1]$ enaki vrednosti, torej je nekje $f' = 0$.« Napačno, ker $|x|$ v $0$ ni odvedljiva« -/
theorem napaka_abs : |(-1 : ℝ)| = |1| ∧ (¬ ∃ ξ ∈ Ioo (-1 : ℝ) 1, HasDerivAt (fun x : ℝ => |x|) 0 ξ) ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 := ⟨by norm_num, abs_brez, not_differentiableAt_abs_zero⟩

/-- ξ = √3, ne 1,5.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#napaka-sredina
besedilo: »Za $x^3$ na $[0,3]$ je $\xi = \sqrt 3$, ne $1{,}5$. Točko izračunaš iz enačbe $f'(\xi) = \frac{f(b)-f(a)}{b-a}$.« -/
theorem napaka_sredina : (∀ ξ ∈ Ioo (0 : ℝ) 3, deriv (fun x : ℝ => x ^ 3) ξ = (3 ^ 3 - 0 ^ 3) / (3 - 0) ↔ ξ = √3) ∧ √3 ≠ 1.5 := by
  refine ⟨fun ξ h => ?_, kub03.2.2.2.2.2.2⟩
  rw [(kub03.2.1 ξ).deriv, kub03.1]; exact kub03.2.2.1 ξ h

example := napaka_sredina.1 1 (by norm_num)

/-- Obrat Fermatovega izreka ne velja.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#napaka-ekstrem
besedilo: »Velja le obrat. Pri $x^3$ v $0$ je odvod $0$, ekstrema ni« -/
theorem napaka_ekstrem : (∀ (f : ℝ → ℝ) (c d : ℝ), HasDerivAt f d c → IsLocalExtr f c → d = 0) ∧ deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧
    ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0 :=
  ⟨fun _ _ _ hd h => h.hasDerivAt_eq_zero hd, kub_brez.1.deriv, fun h => h.elim kub_brez.2.2 kub_brez.2.1⟩

example := napaka_ekstrem.1 cos 0 0 (by simpa using hasDerivAt_cos 0) (Or.inr (Filter.Eventually.of_forall fun x => by simpa using cos_le_one x))

/-- pomozno -/
theorem kv3 (h : ℝ) : dif (fun x : ℝ => x ^ 2) 3 h = 2 * 3 * h ∧ (3 + h) ^ 2 - 3 ^ 2 - dif (fun x : ℝ => x ^ 2) 3 h = h ^ 2 := by
  have : dif (fun x : ℝ => x ^ 2) 3 h = 2 * 3 * h := by unfold dif; rw [(hasDerivAt_pow 2 (3 : ℝ)).deriv]; norm_num
  exact ⟨this, by rw [this]; ring⟩

/-- df = 0,6, Δf = 0,61.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#napaka-diferencial
besedilo: »Za $x^2$ v $3$ pri $\mathrm{d}x = 0{,}1$ je $\mathrm{d}f = 0{,}6$, $\Delta f = 0{,}61$« -/
theorem napaka_diferencial : dif (fun x : ℝ => x ^ 2) 3 0.1 = 0.6 ∧ ((3 : ℝ) + 0.1) ^ 2 - 3 ^ 2 = 0.61 := by
  rw [(kv3 _).1]; norm_num

/-- f'' = 6x, (f')² = 9x⁴ za x³.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#napaka-kvadrat
besedilo: »Drugi odvod je odvod odvoda, ne kvadrat. Za $f = x^3$ je $f'' = 6x$, $(f')^2 = 9x^4$.« -/
theorem napaka_kvadrat : (∀ f : ℝ → ℝ, iteratedDeriv 2 f = deriv (deriv f)) ∧ (∀ x : ℝ, iteratedDeriv 2 (fun x : ℝ => x ^ 3) x = 6 * x) ∧
    (∀ x : ℝ, deriv (fun x : ℝ => x ^ 3) x ^ 2 = 9 * x ^ 4) ∧ iteratedDeriv 2 (fun x : ℝ => x ^ 3) ≠ fun x => deriv (fun x : ℝ => x ^ 3) x ^ 2 := by
  have e : deriv (fun x : ℝ => x ^ 3) = fun x => 3 * x ^ 2 := funext fun x => (kub03.2.1 x).deriv
  have a : ∀ x : ℝ, iteratedDeriv 2 (fun x : ℝ => x ^ 3) x = 6 * x := fun x => by
    rw [iteratedDeriv_succ, iteratedDeriv_one, e, ((hasDerivAt_pow 2 x).const_mul 3).deriv]; norm_num; ring
  have b : ∀ x : ℝ, deriv (fun x : ℝ => x ^ 3) x ^ 2 = 9 * x ^ 4 := fun x => by rw [e]; ring
  refine ⟨fun f => (visji f).2.1, a, b, fun h => ?_⟩
  have := congrFun h 1
  rw [a, b] at this; norm_num at this

/-! ## Povzetek -/

/-- Fermat.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-fermat
besedilo: »Fermat: v notranjem lokalnem ekstremu odvedljive funkcije je $f'(c) = 0$.« -/
theorem povz_fermat {f : ℝ → ℝ} {c : ℝ} (_hd : DifferentiableAt ℝ f c) (h : IsLocalExtr f c) : deriv f c = 0 := h.deriv_eq_zero

example := povz_fermat (f := cos) (c := 0) differentiableAt_cos (Or.inr (Filter.Eventually.of_forall fun x => by simpa using cos_le_one x))

/-- Rolle.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-rolle
besedilo: »Rolle: $f$ zvezna na $[a,b]$, odvedljiva na $(a,b)$, $f(a) = f(b)$ $\Rightarrow$ $f'(\xi) = 0$ za neki $\xi \in (a,b)$.« -/
theorem povz_rolle {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) (h : f a = f b) : ∃ ξ ∈ Ioo a b, deriv f ξ = 0 := rolle hab hc hd h

example := povz_rolle (f := sin) (a := 0) (b := π) pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn (by simp)

/-- Lagrange.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-lagrange
besedilo: »Lagrange: pri istih pogojih brez $f(a) = f(b)$ obstaja $\xi$ z $f'(\xi) = \frac{f(b)-f(a)}{b-a}$« -/
theorem povz_lagrange {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) := lag hab hc hd

example := povz_lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- pomozno -/
theorem posl {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) :
    ((∀ x ∈ I, deriv f x = 0) → ∀ x ∈ I, ∀ y ∈ I, f x = f y) ∧ ((∀ x ∈ I, 0 < deriv f x) → StrictMonoOn f I) ∧
    ∀ M, (∀ x ∈ I, |deriv f x| ≤ M) → ∀ x ∈ I, ∀ y ∈ I, |f y - f x| ≤ M * |y - x| :=
  ⟨konst hI hd, raste hI hd, fun _ => ocena hI hd⟩

/-- Posledice.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-posledice
besedilo: »Posledice: $f' = 0 \Rightarrow$ konstanta; $f' > 0 \Rightarrow$ narašča; $|f'| \le M \Rightarrow |f(y)-f(x)| \le M|y-x|$.« -/
theorem povz_posledice {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) :
    ((∀ x ∈ I, deriv f x = 0) → ∀ x ∈ I, ∀ y ∈ I, f x = f y) ∧ ((∀ x ∈ I, 0 < deriv f x) → StrictMonoOn f I) ∧
    ∀ M, (∀ x ∈ I, |deriv f x| ≤ M) → ∀ x ∈ I, ∀ y ∈ I, |f y - f x| ≤ M * |y - x| := posl hI hd

example := (povz_posledice (f := fun _ => 1) convex_univ (by simp)).1 (by simp)
example := (povz_posledice (f := fun x => x) convex_univ (by simp)).2.1 (by simp)
example := (povz_posledice (f := fun x => x) convex_univ (by simp)).2.2 1 (by simp)

/-- Diferencial kot linearni približek.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-diferencial
besedilo: »Diferencial $\mathrm{d}f = f'(x)\,\mathrm{d}x$ je linearni približek spremembe $\Delta f$.« -/
theorem povz_diferencial {f : ℝ → ℝ} {x : ℝ} (hf : DifferentiableAt ℝ f x) : (∀ h, dif f x h = deriv f x * h) ∧ IsLinearMap ℝ (dif f x) ∧
    Tendsto (fun h => (f (x + h) - f x - dif f x h) / h) (𝓝[≠] 0) (𝓝 0) :=
  ⟨fun _ => rfl, ⟨fun a b => by unfold dif; ring, fun c a => by unfold dif; simp only [smul_eq_mul]; ring⟩, oh.1 hf.hasDerivAt⟩

example := povz_diferencial (f := fun x => x) (x := 0) (by simp)

/-- Višji odvodi.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#povz-visji
besedilo: »Višji odvodi: $f^{(n)} = (f^{(n-1)})'$; $s''$ je pospešek.« -/
theorem povz_visji (f : ℝ → ℝ) : (∀ n : ℕ, iteratedDeriv (n + 1) f = deriv (iteratedDeriv n f)) ∧ iteratedDeriv 2 f = deriv (deriv f) :=
  ⟨fun _ => iteratedDeriv_succ, (visji f).2.1⟩

/-- Posledice Lagrangeovega izreka (za izpit).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#izpit-posledice
besedilo: »$f' = 0 \Rightarrow f$ konstantna, $f' > 0 \Rightarrow f$ strogo narašča, $|f'| \le M \Rightarrow |f(y)-f(x)| \le M|y-x|$;« -/
theorem izpit_posledice {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hd : ∀ x ∈ I, DifferentiableAt ℝ f x) :
    ((∀ x ∈ I, deriv f x = 0) → ∀ x ∈ I, ∀ y ∈ I, f x = f y) ∧ ((∀ x ∈ I, 0 < deriv f x) → StrictMonoOn f I) ∧
    ∀ M, (∀ x ∈ I, |deriv f x| ≤ M) → ∀ x ∈ I, ∀ y ∈ I, |f y - f x| ≤ M * |y - x| := posl hI hd

example := (izpit_posledice (f := fun _ => 1) convex_univ (by simp)).1 (by simp)
example := (izpit_posledice (f := fun x => x) convex_univ (by simp)).2.1 (by simp)
example := (izpit_posledice (f := fun x => x) convex_univ (by simp)).2.2 1 (by simp)

/-! ## Naloga 1 -/

/-- pomozno -/
theorem kor {a b : ℝ} (ha : 0 < a) : ContinuousOn sqrt (Icc a b) ∧ DifferentiableOn ℝ sqrt (Ioo a b) ∧
    ∀ x, 0 < x → HasDerivAt sqrt (1 / (2 * √x)) x :=
  ⟨Real.continuous_sqrt.continuousOn, fun _ hx => (Real.hasDerivAt_sqrt (ne_of_gt (ha.trans hx.1))).differentiableAt.differentiableWithinAt,
    fun _ hx => Real.hasDerivAt_sqrt hx.ne'⟩

/-- pomozno -/
theorem k10 : √(100 : ℝ) = 10 ∧ √(121 : ℝ) = 11 := by
  constructor
  · rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (121 : ℝ) = 11 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Pogoji in odvod.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-pogoji
besedilo: »Pogoji: $f$ je zvezna na $[100,121]$ in odvedljiva na $(100,121)$, $f'(x) = \dfrac{1}{2\sqrt{x}}$.« -/
theorem n1_pogoji : ContinuousOn sqrt (Icc 100 121) ∧ DifferentiableOn ℝ sqrt (Ioo 100 121) ∧ ∀ x ∈ Ioo (100 : ℝ) 121, deriv sqrt x = 1 / (2 * √x) :=
  ⟨(kor (by norm_num)).1, (kor (by norm_num)).2.1, fun x h => ((kor (a := 1) (b := 1) one_pos).2.2 x (by linarith [h.1])).deriv⟩

example := n1_pogoji.2.2 101 (by norm_num)

/-- Naklon sekante.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-naklon
besedilo: »(a) Naklon sekante: $\dfrac{\sqrt{121}-\sqrt{100}}{121-100} = \dfrac{11 - 10}{21} = \dfrac{1}{21}$.« -/
theorem n1_naklon : (√121 - √100) / (121 - 100) = (11 - 10) / 21 ∧ ((11 : ℝ) - 10) / 21 = 1 / 21 := by
  rw [k10.1, k10.2]; norm_num

/-- pomozno -/
theorem n1x (ξ : ℝ) (h : 0 < ξ) : (1 / (2 * √ξ) = 1 / 21 ↔ √ξ = 10.5) ∧ (√ξ = 10.5 ↔ ξ = 110.25) := by
  have p := Real.sqrt_pos.2 h
  constructor
  · rw [one_div, one_div, inv_inj]; constructor <;> intro k <;> linarith
  · rw [Real.sqrt_eq_iff_mul_self_eq h.le (by norm_num)]; constructor <;> intro k <;> linarith

/-- ξ = 110,25.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-xi
besedilo: »Iz $\dfrac{1}{2\sqrt{\xi}} = \dfrac{1}{21}$ sledi $\sqrt{\xi} = 10{,}5$, torej $\xi = 10{,}5^2 = 110{,}25$. Točka leži v $(100,121)$ in ni sredina intervala $110{,}5$.« -/
theorem n1_xi : (∀ ξ : ℝ, 0 < ξ → (1 / (2 * √ξ) = 1 / 21 ↔ √ξ = 10.5) ∧ (√ξ = 10.5 ↔ ξ = 110.25)) ∧ (10.5 : ℝ) ^ 2 = 110.25 ∧
    (110.25 : ℝ) ∈ Ioo (100 : ℝ) 121 ∧ ((100 : ℝ) + 121) / 2 = 110.5 ∧ (110.25 : ℝ) ≠ 110.5 :=
  ⟨n1x, by norm_num, by norm_num, by norm_num, by norm_num⟩

example := n1_xi.1 1 one_pos

/-- pomozno -/
theorem n1b : ∃ ξ ∈ Ioo (100 : ℝ) 102, √102 - 10 = 1 / (2 * √ξ) * 2 ∧ 1 / (2 * √ξ) * 2 = 1 / √ξ := by
  obtain ⟨ξ, h, e⟩ := lagm (by norm_num : (100 : ℝ) < 102) (kor (by norm_num)).1 (kor (by norm_num)).2.1
  have p : 0 < ξ := by linarith [h.1]
  rw [((kor (a := 1) (b := 1) one_pos).2.2 ξ p).deriv, k10.1] at e
  have := Real.sqrt_pos.2 p
  exact ⟨ξ, h, by rw [e]; norm_num, by field_simp⟩

/-- Lagrange na [100, 102].
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-lagrange
besedilo: »(b) Lagrange na $[100,102]$: obstaja $\xi \in (100,102)$, da je $\sqrt{102} - 10 = \dfrac{1}{2\sqrt{\xi}}\cdot 2 = \dfrac{1}{\sqrt{\xi}}$.« -/
theorem n1_lagrange : ∃ ξ ∈ Ioo (100 : ℝ) 102, √102 - 10 = 1 / (2 * √ξ) * 2 ∧ 1 / (2 * √ξ) * 2 = 1 / √ξ := n1b

/-- pomozno -/
theorem n1m {ξ : ℝ} (h : 100 < ξ) (h' : ξ < 102) : (10 < √ξ ∧ √ξ < 11) ∧ 1 / 11 < 1 / √ξ ∧ 1 / √ξ < 1 / 10 := by
  have a : 10 < √ξ := Real.lt_sqrt_of_sq_lt (by linarith)
  have b : √ξ < 11 := (Real.sqrt_lt' (by norm_num)).2 (by linarith)
  exact ⟨⟨a, b⟩, one_div_lt_one_div_of_lt (by linarith) b, one_div_lt_one_div_of_lt (by norm_num) a⟩

/-- Meji za √102.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-meji
besedilo: »Ker je $100 < \xi < 102 < 121$, je $10 < \sqrt{\xi} < 11$, zato $\dfrac{1}{11} < \dfrac{1}{\sqrt{\xi}} < \dfrac{1}{10}$. Od tod $10 + \dfrac{1}{11} < \sqrt{102} < 10 + \dfrac{1}{10}$, torej $10{,}0909 < \sqrt{102} < 10{,}1$.« -/
theorem n1_meji : (∀ ξ : ℝ, 100 < ξ → ξ < 102 → (10 < √ξ ∧ √ξ < 11) ∧ 1 / 11 < 1 / √ξ ∧ 1 / √ξ < 1 / 10) ∧ (102 : ℝ) < 121 ∧
    (10 + 1 / 11 < √102 ∧ √102 < 10 + 1 / 10) ∧ 10.0909 < √102 ∧ √102 < 10.1 := by
  obtain ⟨ξ, h, e, e'⟩ := n1b
  have m := (n1m h.1 h.2).2
  rw [e'] at e
  refine ⟨fun _ => n1m, by norm_num, ⟨by linarith [m.1], by linarith [m.2]⟩, by linarith [m.1], by linarith [m.2]⟩

example := n1_meji.1 101 (by norm_num) (by norm_num)

/-- Diferencial.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-diferencial
besedilo: »(c) Diferencial: $\mathrm{d}f = f'(100)\,\mathrm{d}x = \dfrac{1}{20}\cdot 2 = 0{,}1$, zato $\sqrt{102} \approx 10{,}1$.« -/
theorem n1_diferencial : dif sqrt 100 2 = deriv sqrt 100 * 2 ∧ dif sqrt 100 2 = 1 / 20 * 2 ∧ (1 : ℝ) / 20 * 2 = 0.1 ∧ √100 + dif sqrt 100 2 = 10.1 ∧
    |√102 - 10.1| < 0.001 := by
  have e : dif sqrt 100 2 = 1 / 20 * 2 := by
    unfold dif; rw [((kor (a := 1) (b := 1) one_pos).2.2 100 (by norm_num)).deriv, k10.1]; norm_num
  have l : 10.0995 < √(102 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have u : √(102 : ℝ) < 10.1 := n1_meji.2.2.2.2
  exact ⟨rfl, e, by norm_num, by rw [e, k10.1]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- pomozno -/
theorem kor2 {x : ℝ} (hx : 0 < x) : deriv (deriv sqrt) x = -(1 / 4) * x ^ (-(3 / 2) : ℝ) := by
  have e : deriv sqrt =ᶠ[𝓝 x] fun x => 1 / 2 * x ^ (-(1 / 2) : ℝ) := by
    filter_upwards [lt_mem_nhds hx] with y hy
    rw [(Real.hasDerivAt_sqrt hy.ne').deriv, Real.rpow_neg hy.le, ← Real.sqrt_eq_rpow, one_div_mul_eq_div, one_div, mul_inv]; ring
  rw [e.deriv_eq, ((Real.hasDerivAt_rpow_const (p := -(1 / 2)) (Or.inl hx.ne')).const_mul (1 / 2)).deriv]
  norm_num; ring

/-- Graf korena leži pod tangento v točki 100 povsod razen v dotikališču.
pomozno -/
theorem pod_tangento : ∀ x : ℝ, 0 ≤ x → x ≠ 100 → √x < √100 + deriv sqrt 100 * (x - 100) := by
  intro x hx h
  have e : √100 = 10 := by rw [show (100 : ℝ) = 10 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  rw [(Real.hasDerivAt_sqrt (by norm_num : (100 : ℝ) ≠ 0)).deriv, e]
  have s := Real.sq_sqrt hx
  have n : √x - 10 ≠ 0 := fun k => h (by rw [← s, show √x = 10 by linarith]; norm_num)
  nlinarith [sq_pos_of_ne_zero n]

example := pod_tangento 0 le_rfl (by norm_num)

/-- Drugi odvod je negativen, f' pada, Δf < df; graf je povsod pod tangento v točki 100.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-drugi
besedilo: »Drugi odvod: $f''(x) = -\dfrac{1}{4}x^{-3/2} < 0$, torej $f'$ pada. Za $\xi > 100$ je $f'(\xi) < f'(100)$, zato je $\Delta f = f'(\xi)\cdot 2 < f'(100)\cdot 2 = \mathrm{d}f$: graf leži pod tangento.« -/
theorem n1_drugi : (∀ x : ℝ, 0 < x → deriv (deriv sqrt) x = -(1 / 4) * x ^ (-(3 / 2) : ℝ) ∧ deriv (deriv sqrt) x < 0) ∧
    StrictAntiOn (deriv sqrt) (Ioi 0) ∧ (∀ ξ > 100, deriv sqrt ξ < deriv sqrt 100) ∧
    (∃ ξ ∈ Ioo (100 : ℝ) 102, √102 - √100 = deriv sqrt ξ * 2 ∧ deriv sqrt ξ * 2 < deriv sqrt 100 * 2) ∧ √102 - √100 < dif sqrt 100 2 ∧
    ∀ x : ℝ, 0 ≤ x → x ≠ 100 → √x < √100 + deriv sqrt 100 * (x - 100) := by
  have a : StrictAntiOn (deriv sqrt) (Ioi 0) := fun x hx y hy k => by
    have hx : 0 < x := hx
    have hy : 0 < y := hy
    rw [(Real.hasDerivAt_sqrt hx.ne').deriv, (Real.hasDerivAt_sqrt hy.ne').deriv]
    have := Real.sqrt_lt_sqrt hx.le k
    have p := Real.sqrt_pos.2 hx
    exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
  have b : ∀ ξ > 100, deriv sqrt ξ < deriv sqrt 100 := fun ξ h =>
    a (show (0 : ℝ) < 100 by norm_num) (show 0 < ξ by linarith [show 100 < ξ from h]) h
  obtain ⟨ξ, h, e⟩ := lagm (by norm_num : (100 : ℝ) < 102) (kor (by norm_num)).1 (kor (by norm_num)).2.1
  have e : √102 - √100 = deriv sqrt ξ * 2 := by rw [e]; norm_num
  have l : deriv sqrt ξ * 2 < deriv sqrt 100 * 2 := by linarith [b ξ h.1]
  refine ⟨fun x hx => ⟨kor2 hx, ?_⟩, a, b, ⟨ξ, h, e, l⟩, by rw [e]; exact l, pod_tangento⟩
  rw [kor2 hx]
  have : 0 < x ^ (-(3 / 2) : ℝ) := Real.rpow_pos_of_pos hx _
  linarith

example := n1_drugi.1 1 one_pos
example := n1_drugi.2.2.1 101 (by norm_num)

/-- Odgovor.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n1-odgovor
besedilo: »Odgovor: $\xi = 110{,}25$; ocena z diferencialom $10{,}1$ je prevelika (to je ravno zgornja meja iz (b)), točna vrednost je $\sqrt{102} = 10{,}0995\ldots$, napaka je približno $0{,}0005$.« -/
theorem n1_odgovor : deriv sqrt 110.25 = (√121 - √100) / (121 - 100) ∧ √102 < 10.1 ∧ (10.1 : ℝ) = 10 + 1 / 10 ∧ (10.0995 ≤ √102 ∧ √102 < 10.0996) ∧
    |(10.1 - √102) - 0.0005| < 0.00001 := by
  have l : 10.0995 ≤ √(102 : ℝ) := Real.le_sqrt_of_sq_le (by norm_num)
  have u : √(102 : ℝ) < 10.09951 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, by linarith, by norm_num, ⟨l, by linarith⟩, by rw [abs_lt]; constructor <;> linarith⟩
  rw [((kor (a := 1) (b := 1) one_pos).2.2 110.25 (by norm_num)).deriv, n1_naklon.1, n1_naklon.2]
  exact (n1x _ (by norm_num)).1.2 ((n1x _ (by norm_num)).2.2 rfl)

/-! ## Naloga 2 -/

/-- Lagrangeov izrek.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-izrek
besedilo: »Izrek: če je $f$ zvezna na $[a,b]$ in odvedljiva na $(a,b)$, obstaja $\xi \in (a,b)$, da je $f'(\xi) = \dfrac{f(b)-f(a)}{b-a}$.« -/
theorem n2_izrek {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv f ξ = (f b - f a) / (b - a) := lag hab hc hd

example := n2_izrek (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- pomozno -/
theorem pom {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b))
    (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    ContinuousOn g (Icc a b) ∧ DifferentiableOn ℝ g (Ioo a b) ∧ g a = 0 ∧ g b = f b - f a - k * (b - a) ∧ g b = 0 ∧
    (∀ x ∈ Ioo a b, deriv g x = deriv f x - k) ∧ ∃ ξ ∈ Ioo a b, deriv g ξ = 0 ∧ deriv f ξ = k := by
  obtain rfl : g = fun x => f x - f a - k * (x - a) := funext hg
  have c : ContinuousOn (fun x => f x - f a - k * (x - a)) (Icc a b) := (hc.sub continuousOn_const).sub (by fun_prop)
  have d : DifferentiableOn ℝ (fun x => f x - f a - k * (x - a)) (Ioo a b) := (hd.sub (differentiableOn_const _)).sub (by fun_prop)
  have e1 : f a - f a - k * (a - a) = 0 := by ring
  have e2 : f b - f a - k * (b - a) = 0 := by rw [hk, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]; ring
  have e3 : ∀ x ∈ Ioo a b, deriv (fun x => f x - f a - k * (x - a)) x = deriv f x - k := fun x hx => by
    have := (((hd.differentiableAt (Ioo_mem_nhds hx.1 hx.2)).hasDerivAt.sub_const (f a)).sub
      (((hasDerivAt_id' x).sub_const a).const_mul k)).deriv
    rw [mul_one] at this; exact this
  obtain ⟨ξ, h, e⟩ := rolle hab c d (e1.trans e2.symm)
  exact ⟨c, d, e1, rfl, e2, e3, ξ, h, e, by linarith [e3 ξ h]⟩

/-- Pomožna funkcija g = f minus sekanta (sekanta je premica skozi krajišči z naklonom k).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-pomozna
besedilo: »Izpeljava: naj bo $k = \dfrac{f(b)-f(a)}{b-a}$ in $g(x) = f(x) - f(a) - k\,(x-a)$. Od $f$ smo odšteli sekanto.« -/
theorem n2_pomozna {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    (∀ x, g x = f x - (f a + k * (x - a))) ∧ f a + k * (a - a) = f a ∧ f a + k * (b - a) = f b := by
  refine ⟨fun x => by rw [hg]; ring, by ring, ?_⟩
  rw [hk, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]; ring

example := n2_pomozna (f := exp) (a := 0) (b := 1) one_pos rfl (fun _ => rfl)

/-- g je zvezna in odvedljiva.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-gladka
besedilo: »$g$ je zvezna na $[a,b]$ in odvedljiva na $(a,b)$, ker je razlika funkcije $f$ in linearne funkcije.« -/
theorem n2_gladka {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b)) :
    ContinuousOn (fun x => f x - f a - (f b - f a) / (b - a) * (x - a)) (Icc a b) ∧
    DifferentiableOn ℝ (fun x => f x - f a - (f b - f a) / (b - a) * (x - a)) (Ioo a b) :=
  ⟨(pom hab hc hd rfl fun _ => rfl).1, (pom hab hc hd rfl fun _ => rfl).2.1⟩

example := n2_gladka (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- Krajišči.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-krajisci
besedilo: »Krajišči: $g(a) = 0$ in $g(b) = f(b) - f(a) - k\,(b-a) = 0$, torej $g(a) = g(b)$.« -/
theorem n2_krajisci {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    g a = 0 ∧ g b = f b - f a - k * (b - a) ∧ f b - f a - k * (b - a) = 0 ∧ g a = g b := by
  have e : f b - f a - k * (b - a) = 0 := by rw [hk, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]; ring
  have a1 : g a = 0 := by rw [hg]; ring
  exact ⟨a1, hg b, e, by rw [a1, hg b, e]⟩

example := n2_krajisci (f := exp) (a := 0) (b := 1) one_pos rfl (fun _ => rfl)

/-- Rolle za g.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-sklep
besedilo: »Po Rollovem izreku obstaja $\xi \in (a,b)$ z $g'(\xi) = 0$. Ker je $g'(x) = f'(x) - k$, je $f'(\xi) = k$.« -/
theorem n2_sklep {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b))
    (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    (∀ x ∈ Ioo a b, deriv g x = deriv f x - k) ∧ ∃ ξ ∈ Ioo a b, deriv g ξ = 0 ∧ deriv f ξ = k := (pom hab hc hd hk hg).2.2.2.2.2

example := n2_sklep (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn rfl (fun _ => rfl)

/-- Brez odvedljivosti.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-abs
besedilo: »Brez odvedljivosti: $f(x) = |x|$ na $[-1,1]$ je zvezna, naklon sekante je $\dfrac{1-1}{2} = 0$, a $f'(x) = \pm 1$ za $x \ne 0$ in v $0$ odvoda ni. Točke $\xi$ ni.« -/
theorem n2_abs : ContinuousOn (fun x : ℝ => |x|) (Icc (-1) 1) ∧ (|(1 : ℝ)| - |(-1)|) / (1 - (-1)) = (1 - 1) / 2 ∧ ((1 : ℝ) - 1) / 2 = 0 ∧
    (∀ x : ℝ, x ≠ 0 → deriv (fun x : ℝ => |x|) x = 1 ∨ deriv (fun x : ℝ => |x|) x = -1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 ∧
    ¬ ∃ ξ ∈ Ioo (-1 : ℝ) 1, HasDerivAt (fun x : ℝ => |x|) 0 ξ := by
  refine ⟨continuous_abs.continuousOn, by norm_num, by norm_num, fun x h => ?_, not_differentiableAt_abs_zero, abs_brez⟩
  rcases lt_or_gt_of_ne h with k | k
  · exact Or.inr ((absd x).2 k).deriv
  · exact Or.inl ((absd x).1 k).deriv

example := n2_abs.2.2.2.1 1 one_ne_zero

/-- Brez zveznosti v krajišču.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n2-skok
besedilo: »Brez zveznosti v krajišču: $f(x) = x$ za $0 \le x < 1$ in $f(1) = 0$. Funkcija je odvedljiva na $(0,1)$ z $f' = 1$, naklon sekante pa je $\dfrac{0-0}{1} = 0$. Točke $\xi$ ni.« -/
theorem n2_skok {f : ℝ → ℝ} (h : ∀ x, 0 ≤ x → x < 1 → f x = x) (h1 : f 1 = 0) : (∀ x ∈ Ioo (0 : ℝ) 1, HasDerivAt f 1 x) ∧
    (f 1 - f 0) / (1 - 0) = (0 - 0) / 1 ∧ ((0 : ℝ) - 0) / 1 = 0 ∧ (¬ ∃ ξ ∈ Ioo (0 : ℝ) 1, HasDerivAt f 0 ξ) ∧ ¬ ContinuousOn f (Icc 0 1) := by
  have d : ∀ x ∈ Ioo (0 : ℝ) 1, HasDerivAt f 1 x := fun x hx => (hasDerivAt_id' x).congr_of_eventuallyEq (by
    filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy using h y hy.1.le hy.2)
  have b : ¬ ∃ ξ ∈ Ioo (0 : ℝ) 1, HasDerivAt f 0 ξ := fun ⟨ξ, k, e⟩ => zero_ne_one (e.unique (d ξ k))
  refine ⟨d, by rw [h1, h 0 le_rfl one_pos]; norm_num, by norm_num, b, fun c => b ?_⟩
  obtain ⟨ξ, k, e⟩ := lag one_pos c fun x hx => (d x hx).differentiableAt.differentiableWithinAt
  rw [h1, h 0 le_rfl one_pos] at e
  norm_num at e
  exact ⟨ξ, k, e ▸ (d ξ k).differentiableAt.hasDerivAt⟩

example := n2_skok (f := fun x => if x < 1 then x else 0) (fun x _ h => by simp [h]) (by simp)

/-! ## Naloga 3 -/

/-- f(x) = x⁵ + 5x − 3. -/
def f3 (x : ℝ) : ℝ := x ^ 5 + 5 * x - 3

/-- pomozno -/
theorem f3d (x : ℝ) : HasDerivAt f3 (5 * x ^ 4 + 5) x := by
  show HasDerivAt (fun x => x ^ 5 + 5 * x - 3) _ x
  exact (((hasDerivAt_pow 5 x).add ((hasDerivAt_id' x).const_mul 5)).sub_const 3).congr_deriv (by norm_num)

/-- pomozno -/
theorem f3c : Continuous f3 := by unfold f3; fun_prop

/-- pomozno -/
theorem f3p (x : ℝ) : deriv f3 x = 5 * x ^ 4 + 5 ∧ 5 ≤ 5 * x ^ 4 + 5 := ⟨(f3d x).deriv, by nlinarith [sq_nonneg (x ^ 2)]⟩

/-- pomozno -/
theorem f3m : StrictMono f3 := strictMono_of_deriv_pos fun x => by rw [(f3p x).1]; linarith [(f3p x).2]

/-- pomozno -/
theorem f3o : ∃ x ∈ Ioo (0.5 : ℝ) 0.6, f3 x = 0 :=
  intermediate_value_Ioo (by norm_num) f3c.continuousOn ⟨by norm_num [f3], by norm_num [f3]⟩

/-- Polinom.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-polinom
besedilo: »Naj bo $f(x) = x^5 + 5x - 3$. To je polinom, zato je zvezen in odvedljiv na vsej realni osi.« -/
theorem n3_polinom : (∃ p : Polynomial ℝ, ∀ x, f3 x = p.eval x) ∧ Continuous f3 ∧ Differentiable ℝ f3 :=
  ⟨⟨Polynomial.X ^ 5 + Polynomial.C 5 * Polynomial.X - Polynomial.C 3, fun x => by simp [f3]⟩, f3c, fun x => (f3d x).differentiableAt⟩

/-- Obstoj.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-obstoj
besedilo: »Obstoj: $f(0{,}5) = 0{,}03125 + 2{,}5 - 3 = -0{,}46875 < 0$ in $f(0{,}6) = 0{,}07776 + 3 - 3 = 0{,}07776 > 0$. Zvezna funkcija, ki na krajiščih intervala spremeni predznak, ima na $(0{,}5;\ 0{,}6)$ vsaj eno ničlo.« -/
theorem n3_obstoj : f3 0.5 = 0.03125 + 2.5 - 3 ∧ (0.03125 : ℝ) + 2.5 - 3 = -0.46875 ∧ (-0.46875 : ℝ) < 0 ∧ f3 0.6 = 0.07776 + 3 - 3 ∧
    (0.07776 : ℝ) + 3 - 3 = 0.07776 ∧ (0.07776 : ℝ) > 0 ∧
    (∀ (g : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn g (Icc a b) → g a < 0 → 0 < g b → ∃ x ∈ Ioo a b, g x = 0) ∧ ∃ x ∈ Ioo (0.5 : ℝ) 0.6, f3 x = 0 :=
  ⟨by norm_num [f3], by norm_num, by norm_num, by norm_num [f3], by norm_num, by norm_num,
    fun _ _ _ h c k l => intermediate_value_Ioo h.le c ⟨k, l⟩, f3o⟩

example := n3_obstoj.2.2.2.2.2.2.1 (fun x => x) (-1) 1 (by norm_num) continuousOn_id (by norm_num) (by norm_num)

/-- Rolle med dvema ničlama (za poljubno odvedljivo funkcijo).
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-enolicnost
besedilo: »Enoličnost: denimo, da sta ničli dve, $x_1 < x_2$. Potem je $f(x_1) = f(x_2) = 0$ in po Rollovem izreku obstaja $\xi \in (x_1, x_2)$ z $f'(\xi) = 0$.« -/
theorem n3_enolicnost {f : ℝ → ℝ} (hf : Differentiable ℝ f) {x₁ x₂ : ℝ} (h : x₁ < x₂) (h1 : f x₁ = 0) (h2 : f x₂ = 0) :
    f x₁ = f x₂ ∧ ∃ ξ ∈ Ioo x₁ x₂, deriv f ξ = 0 :=
  ⟨h1.trans h2.symm, rolle h hf.continuous.continuousOn hf.differentiableOn (h1.trans h2.symm)⟩

example := n3_enolicnost (f := fun x : ℝ => x ^ 2 - 1) (by fun_prop) (x₁ := -1) (x₂ := 1) (by norm_num) (by norm_num) (by norm_num)

/-- f' ≥ 5 > 0; dveh ničel ni.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-protislovje
besedilo: »Toda $f'(x) = 5x^4 + 5 \ge 5 > 0$ za vsak $x$. To je protislovje, zato dveh ničel ni.« -/
theorem n3_protislovje : (∀ x, deriv f3 x = 5 * x ^ 4 + 5 ∧ 5 * x ^ 4 + 5 ≥ 5 ∧ (5 : ℝ) > 0) ∧ ¬ ∃ x₁ x₂, x₁ < x₂ ∧ f3 x₁ = 0 ∧ f3 x₂ = 0 := by
  refine ⟨fun x => ⟨(f3p x).1, (f3p x).2, by norm_num⟩, fun ⟨a, b, h, h1, h2⟩ => ?_⟩
  obtain ⟨-, ξ, -, e⟩ := n3_enolicnost n3_polinom.2.2 h h1 h2
  have := f3p ξ; linarith [this.1, this.2]

/-- f strogo narašča, vsako vrednost zavzame največ enkrat.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-narasca
besedilo: »Isto pove posledica Lagrangeovega izreka: ker je $f' > 0$ povsod, $f$ strogo narašča in vsako vrednost zavzame največ enkrat.« -/
theorem n3_narasca : (∀ x, 0 < deriv f3 x) ∧ StrictMono f3 ∧ ∀ y x₁ x₂, f3 x₁ = y → f3 x₂ = y → x₁ = x₂ :=
  ⟨fun x => by rw [(f3p x).1]; linarith [(f3p x).2], f3m, fun _ _ _ a b => f3m.injective (a.trans b.symm)⟩

example := n3_narasca.2.2 (-3) 0 0 (by norm_num [f3]) (by norm_num [f3])

/-- Natanko ena rešitev, med 0,5 in 0,6.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#n3-odgovor
besedilo: »Odgovor: enačba ima natanko eno realno rešitev in ta leži med $0{,}5$ in $0{,}6$.« -/
theorem n3_odgovor : (∃! x : ℝ, x ^ 5 + 5 * x - 3 = 0) ∧ ∀ x : ℝ, x ^ 5 + 5 * x - 3 = 0 → 0.5 < x ∧ x < 0.6 := by
  obtain ⟨r, h, e⟩ := f3o
  exact ⟨⟨r, e, fun y hy => f3m.injective (Eq.trans hy e.symm)⟩, fun x hx => by
    rw [f3m.injective (Eq.trans hx e.symm)]; exact h⟩

example := n3_odgovor.2 _ n3_odgovor.1.choose_spec.1

/-! ## Bolj natančno -/

/-- Dokaz Rollovega izreka: maksimum M in minimum m obstajata; M = m ⟹ f' = 0 povsod; sicer je ekstrem v notranji točki.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#dokaz-rolle
besedilo: »Zvezna funkcija na zaprtem intervalu doseže maksimum $M$ in minimum $m$. Če je $M = m$, je $f$ konstantna in $f' = 0$ povsod. Sicer se vsaj ena od vrednosti $M, m$ razlikuje od $f(a) = f(b)$, zato je dosežena v notranji točki $\xi$. Po Fermatovem izreku je $f'(\xi) = 0$.« -/
theorem dokaz_rolle {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b))
    (h : f a = f b) :
    ∃ m M : ℝ, (∃ x ∈ Icc a b, f x = m) ∧ (∃ x ∈ Icc a b, f x = M) ∧ (∀ x ∈ Icc a b, m ≤ f x ∧ f x ≤ M) ∧
      (M = m → (∀ x ∈ Icc a b, f x = m) ∧ ∀ x ∈ Ioo a b, HasDerivAt f 0 x) ∧
      (M ≠ m → (M ≠ f a ∨ m ≠ f a) ∧ ∃ ξ ∈ Ioo a b, (f ξ = M ∨ f ξ = m) ∧ IsLocalExtr f ξ ∧ HasDerivAt f 0 ξ) := by
  have z : ∀ x ∈ Ioo a b, IsLocalExtr f x → HasDerivAt f 0 x := fun x hx e =>
    e.deriv_eq_zero ▸ ((hd x hx).differentiableAt (Ioo_mem_nhds hx.1 hx.2)).hasDerivAt
  have ne : (Icc a b).Nonempty := ⟨a, le_rfl, hab.le⟩
  obtain ⟨p, hp, mp⟩ := isCompact_Icc.exists_isMinOn ne hc
  obtain ⟨q, hq, mq⟩ := isCompact_Icc.exists_isMaxOn ne hc
  have l : ∀ x ∈ Icc a b, f p ≤ f x := fun x hx => mp hx
  have u : ∀ x ∈ Icc a b, f x ≤ f q := fun x hx => mq hx
  refine ⟨f p, f q, ⟨p, hp, rfl⟩, ⟨q, hq, rfl⟩, fun x hx => ⟨l x hx, u x hx⟩, fun e => ?_, fun e => ?_⟩
  · have k : ∀ x ∈ Icc a b, f x = f p := fun x hx => le_antisymm (e ▸ u x hx) (l x hx)
    refine ⟨k, fun x hx => ?_⟩
    have : f =ᶠ[𝓝 x] fun _ => f p := by filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy using k y (Ioo_subset_Icc_self hy)
    exact (hasDerivAt_const x (f p)).congr_of_eventuallyEq this
  · have o : f q ≠ f a ∨ f p ≠ f a := by
      by_contra k; push Not at k; exact e (k.1.trans k.2.symm)
    have n : ∀ t ∈ Icc a b, f t ≠ f a → t ∈ Ioo a b := fun t ht k =>
      ⟨lt_of_le_of_ne ht.1 fun s => k (by rw [s]), lt_of_le_of_ne ht.2 fun s => k (by rw [s, h])⟩
    refine ⟨o, ?_⟩
    rcases o with o | o
    · have i := n q hq o
      have x : IsLocalExtr f q := Or.inr (by filter_upwards [Ioo_mem_nhds i.1 i.2] with y hy using u y (Ioo_subset_Icc_self hy))
      exact ⟨q, i, Or.inl rfl, x, z q i x⟩
    · have i := n p hp o
      have x : IsLocalExtr f p := Or.inl (by filter_upwards [Ioo_mem_nhds i.1 i.2] with y hy using l y (Ioo_subset_Icc_self hy))
      exact ⟨p, i, Or.inr rfl, x, z p i x⟩

example := dokaz_rolle (f := sin) (a := 0) (b := π) pi_pos continuous_sin.continuousOn differentiable_sin.differentiableOn (by simp)

/-- Pomožna funkcija: razlika med f in sekanto y = f(a) + k(x − a), ki gre skozi obe krajišči.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#dokaz-funkcija
besedilo: »$$g(x) = f(x) - f(a) - k\,(x-a).$$« -/
theorem dokaz_funkcija {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    (∀ x, g x = f x - (f a + k * (x - a))) ∧ f a + k * (a - a) = f a ∧ f a + k * (b - a) = f b := n2_pomozna hab hk hg

example := dokaz_funkcija (f := exp) (a := 0) (b := 1) one_pos rfl (fun _ => rfl)

/-- Funkcija g in Rolle.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#dokaz-lagrange
besedilo: »Funkcija $g$ je zvezna na $[a,b]$, odvedljiva na $(a,b)$, $g(a) = g(b) = 0$. Po Rollu obstaja $\xi$ z $g'(\xi) = f'(\xi) - k = 0$.« -/
theorem dokaz_lagrange {f g : ℝ → ℝ} {a b k : ℝ} (hab : a < b) (hc : ContinuousOn f (Icc a b)) (hd : DifferentiableOn ℝ f (Ioo a b))
    (hk : k = (f b - f a) / (b - a)) (hg : ∀ x, g x = f x - f a - k * (x - a)) :
    ContinuousOn g (Icc a b) ∧ DifferentiableOn ℝ g (Ioo a b) ∧ g a = 0 ∧ g b = 0 ∧
    ∃ ξ ∈ Ioo a b, deriv g ξ = deriv f ξ - k ∧ deriv f ξ - k = 0 := by
  obtain ⟨c, d, e1, -, e2, e3, ξ, h, e4, e5⟩ := pom hab hc hd hk hg
  exact ⟨c, d, e1, e2, ξ, h, e3 ξ h, by rw [e5, sub_self]⟩

example := dokaz_lagrange (f := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn rfl (fun _ => rfl)

/-- pomozno -/
theorem cauchy' {f g : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (df : DifferentiableOn ℝ f (Ioo a b)) (dg : DifferentiableOn ℝ g (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, (f b - f a) * deriv g ξ = (g b - g a) * deriv f ξ := by
  obtain ⟨c, hc, h⟩ := exists_ratio_deriv_eq_ratio_slope f hab hf df g hg dg
  exact ⟨c, hc, h.symm⟩

/-- Cauchyjev izrek.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#cauchy
besedilo: »Za $f, g$ zvezni na $[a,b]$, odvedljivi na $(a,b)$, obstaja $\xi \in (a,b)$, da je« -/
theorem cauchy {f g : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (df : DifferentiableOn ℝ f (Ioo a b)) (dg : DifferentiableOn ℝ g (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, (f b - f a) * deriv g ξ = (g b - g a) * deriv f ξ := cauchy' hab hf hg df dg

example := cauchy (f := Real.exp) (g := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.continuous_exp.continuousOn Real.differentiable_exp.differentiableOn Real.differentiable_exp.differentiableOn

/-- Cauchyjev izrek, formula.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#cauchy-formula
besedilo: »$$\big(f(b)-f(a)\big)\,g'(\xi) = \big(g(b)-g(a)\big)\,f'(\xi).$$« -/
theorem cauchy_formula {f g : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (df : DifferentiableOn ℝ f (Ioo a b)) (dg : DifferentiableOn ℝ g (Ioo a b)) :
    ∃ ξ ∈ Ioo a b, (f b - f a) * deriv g ξ = (g b - g a) * deriv f ξ := cauchy' hab hf hg df dg

example := cauchy_formula (f := Real.exp) (g := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.continuous_exp.continuousOn Real.differentiable_exp.differentiableOn Real.differentiable_exp.differentiableOn

/-- h(a) = h(b), h' = (f(b) − f(a))g' − (g(b) − g(a))f' = 0 v ξ; za g(x) = x dobimo Lagrangea.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#cauchy-dokaz
besedilo: »Dokaz: Rolle za $h = \big(f(b)-f(a)\big)g - \big(g(b)-g(a)\big)f$. Lagrange je primer $g(x) = x$.« -/
theorem cauchy_dokaz {f g : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (df : DifferentiableOn ℝ f (Ioo a b)) (dg : DifferentiableOn ℝ g (Ioo a b)) :
    ((f b - f a) * g a - (g b - g a) * f a = (f b - f a) * g b - (g b - g a) * f b) ∧
    (∃ ξ ∈ Ioo a b, deriv (fun x => (f b - f a) * g x - (g b - g a) * f x) ξ = 0 ∧ (f b - f a) * deriv g ξ = (g b - g a) * deriv f ξ) ∧
    ∃ ξ ∈ Ioo a b, (f b - f a) * deriv (fun x : ℝ => x) ξ = (b - a) * deriv f ξ ∧ (f b - f a) / (b - a) = deriv f ξ := by
  have e : (f b - f a) * g a - (g b - g a) * f a = (f b - f a) * g b - (g b - g a) * f b := by ring
  refine ⟨e, ?_, ?_⟩
  · obtain ⟨ξ, h, k⟩ := rolle (f := fun x => (f b - f a) * g x - (g b - g a) * f x) hab
      ((continuousOn_const.mul hg).sub (continuousOn_const.mul hf)) ((dg.const_mul _).sub (df.const_mul _)) e
    have := (((dg.differentiableAt (Ioo_mem_nhds h.1 h.2)).hasDerivAt.const_mul (f b - f a)).sub
      ((df.differentiableAt (Ioo_mem_nhds h.1 h.2)).hasDerivAt.const_mul (g b - g a))).deriv
    exact ⟨ξ, h, k, by have := this.symm.trans k; linarith⟩
  · obtain ⟨ξ, h, k⟩ := cauchy' (g := fun x => x) hab hf continuousOn_id df differentiableOn_id
    refine ⟨ξ, h, k, ?_⟩
    rw [(hasDerivAt_id' ξ).deriv] at k
    rw [div_eq_iff (sub_ne_zero.2 hab.ne')]; linarith

example := cauchy_dokaz (f := Real.exp) (g := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.continuous_exp.continuousOn Real.differentiable_exp.differentiableOn Real.differentiable_exp.differentiableOn

/-- Diferenciabilnost.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#diferenciabilnost
besedilo: »$f$ je odvedljiva v $x$ natanko tedaj, ko obstaja število $A$, da je $f(x+h) = f(x) + A h + o(h)$, kjer $\frac{o(h)}{h} \to 0$. Takrat je $A = f'(x)$, linearna preslikava $h \mapsto f'(x)h$ pa je diferencial $\mathrm{d}f$.« -/
theorem diferenciabilnost {f : ℝ → ℝ} {x : ℝ} : (DifferentiableAt ℝ f x ↔ ∃ A : ℝ, ∃ o : ℝ → ℝ, (∀ h, f (x + h) = f x + A * h + o h) ∧
      Tendsto (fun h => o h / h) (𝓝[≠] 0) (𝓝 0)) ∧
    (∀ (A : ℝ) (o : ℝ → ℝ), (∀ h, f (x + h) = f x + A * h + o h) → Tendsto (fun h => o h / h) (𝓝[≠] 0) (𝓝 0) → A = deriv f x) ∧
    IsLinearMap ℝ (fun h => deriv f x * h) ∧ dif f x = fun h => deriv f x * h := by
  have k : ∀ (A : ℝ) (o : ℝ → ℝ), (∀ h, f (x + h) = f x + A * h + o h) → Tendsto (fun h => o h / h) (𝓝[≠] 0) (𝓝 0) → HasDerivAt f A x :=
    fun A o e t => oh.2 (t.congr fun h => by rw [e h]; congr 1; ring)
  refine ⟨⟨fun h => ⟨deriv f x, fun h => f (x + h) - f x - deriv f x * h, fun h => by ring, oh.1 h.hasDerivAt⟩,
    fun ⟨A, o, e, t⟩ => (k A o e t).differentiableAt⟩, fun A o e t => (k A o e t).deriv.symm,
    ⟨fun a b => by ring, fun c a => by simp only [smul_eq_mul]; ring⟩, rfl⟩

example := (diferenciabilnost (f := fun _ => 1) (x := 0)).2.1 0 (fun _ => 0) (by simp) (by simp)

/-- pomozno -/
theorem leibniz' {f g : ℝ → ℝ} {n : ℕ} (hf : ContDiff ℝ n f) (hg : ContDiff ℝ n g) (x : ℝ) :
    iteratedDeriv n (fun x => f x * g x) x =
      ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * iteratedDeriv k f x * iteratedDeriv (n - k) g x := by
  exact iteratedDeriv_fun_mul hf.contDiffAt hg.contDiffAt

/-- Leibnizova formula.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#leibniz
besedilo: »$$(fg)^{(n)} = \sum_{k=0}^{n} \binom{n}{k} f^{(k)} g^{(n-k)}.$$« -/
theorem leibniz {f g : ℝ → ℝ} {n : ℕ} (hf : ContDiff ℝ n f) (hg : ContDiff ℝ n g) (x : ℝ) :
    iteratedDeriv n (fun x => f x * g x) x =
      ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * iteratedDeriv k f x * iteratedDeriv (n - k) g x := leibniz' hf hg x

example := leibniz (f := exp) (g := exp) (n := 2) Real.contDiff_exp Real.contDiff_exp 0

/-- (x eˣ)⁽ⁿ⁾ = x eˣ + n eˣ; odvodi x od reda 2 naprej so 0.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#leibniz-xe
besedilo: »Za $x\,e^x$ sta neničelna le člena s $k = 0, 1$: $(x e^x)^{(n)} = x e^x + n e^x$.« -/
theorem leibniz_xe : (∀ k : ℕ, 2 ≤ k → iteratedDeriv k (fun x : ℝ => x) = fun _ => 0) ∧ iteratedDeriv 0 (fun x : ℝ => x) 1 ≠ 0 ∧
    (∀ x, iteratedDeriv 1 (fun x : ℝ => x) x = 1) ∧
    ∀ (n : ℕ) (x : ℝ), iteratedDeriv n (fun x : ℝ => x * exp x) x = x * exp x + n * exp x := by
  refine ⟨fun k hk => ?_, by simp, fun x => by simp, fun n x => by rw [xe]; ring⟩
  have := polid Polynomial.X k
  rw [Polynomial.iterate_derivative_eq_zero (by rw [Polynomial.natDegree_X]; omega)] at this
  simpa using this

example := leibniz_xe.1 2 le_rfl

/-! ## Preveri se -/

/-- |x| je protiprimer.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-pogoj
besedilo: »Manjka pogoj odvedljivosti (in zveznosti). Protiprimer: $|x|$ na $[-1,1]$.« -/
theorem kviz_pogoj : |(-1 : ℝ)| = |1| ∧ (¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0) ∧ ¬ ∃ ξ ∈ Ioo (-1 : ℝ) 1, HasDerivAt (fun x : ℝ => |x|) 0 ξ :=
  ⟨by norm_num, not_differentiableAt_abs_zero, abs_brez⟩

/-- Obrat Fermatovega izreka ne velja.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-obrat
besedilo: »To je obrat Fermatovega izreka, ki ne velja: $x^3$ v $0$.« -/
theorem kviz_obrat : ¬ ∀ (f : ℝ → ℝ) (c : ℝ), HasDerivAt f 0 c → IsLocalExtr f c :=
  fun h => napaka_ekstrem.2.2 (h _ 0 kub_brez.1)

/-- pomozno -/
theorem kvd (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by simpa using hasDerivAt_pow 2 x

/-- 6 je naklon, 2ξ = 6.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-kvadrat-6
besedilo: »$6$ je naklon sekante, torej vrednost $f'(\xi)$, ne $\xi$. Reši še $2\xi = 6$.« -/
theorem kviz_kvadrat_6 : ((5 : ℝ) ^ 2 - 1 ^ 2) / (5 - 1) = 6 ∧ (∀ ξ : ℝ, deriv (fun x : ℝ => x ^ 2) ξ = 2 * ξ) ∧ ∀ ξ : ℝ, 2 * ξ = 6 ↔ ξ = 3 :=
  ⟨by norm_num, fun ξ => (kvd ξ).deriv, fun ξ => by constructor <;> intro h <;> linarith⟩

/-- Naklon 24/4 = 6.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-kvadrat-12
besedilo: »Pozabil si deliti z dolžino intervala $b - a = 4$: naklon je $\frac{24}{4} = 6$, ne $24$.« -/
theorem kviz_kvadrat_12 : (5 : ℝ) - 1 = 4 ∧ (5 : ℝ) ^ 2 - 1 ^ 2 = 24 ∧ (24 : ℝ) / 4 = 6 ∧ (24 : ℝ) / 4 ≠ 24 := by norm_num

/-- ξ = 3.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-kvadrat
besedilo: »Naklon sekante je $\frac{25 - 1}{5 - 1} = 6$, iz $f'(\xi) = 2\xi = 6$ sledi $\xi = 3$.« -/
theorem kviz_kvadrat : ((25 : ℝ) - 1) / (5 - 1) = 6 ∧ (5 : ℝ) ^ 2 = 25 ∧ (1 : ℝ) ^ 2 = 1 ∧
    ∀ ξ : ℝ, deriv (fun x : ℝ => x ^ 2) ξ = 2 * ξ ∧ (deriv (fun x : ℝ => x ^ 2) ξ = 6 ↔ ξ = 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun ξ => ⟨(kvd ξ).deriv, ?_⟩⟩
  rw [(kvd ξ).deriv]; constructor <;> intro h <;> linarith

/-- Naklon za 1/x.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-obratna-naklon
besedilo: »Naklon je pravilen: $\frac{f(1)-f(-1)}{1-(-1)} = \frac{2}{2} = 1$.« -/
theorem kviz_obratna_naklon : ((1 : ℝ) / 1 - 1 / (-1)) / (1 - (-1)) = 2 / 2 ∧ (2 : ℝ) / 2 = 1 := by norm_num

/-- Odvod 1/x je −1/x².
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-obratna-odvod
besedilo: »Odvod je pravilen, $-\frac{1}{x^2}$.« -/
theorem kviz_obratna_odvod (x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun x : ℝ => 1 / x) (-(1 / x ^ 2)) x := by
  simpa [one_div] using hasDerivAt_inv hx

example := kviz_obratna_odvod 1 one_ne_zero

/-- Nobena razširitev 1/x na [−1, 1] ni zvezna.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-obratna
besedilo: »tu ni izpolnjen pogoj zveznosti na zaprtem intervalu« -/
theorem kviz_obratna {f : ℝ → ℝ} (h : ∀ x, x ≠ 0 → f x = 1 / x) : ¬ ContinuousOn f (Icc (-1) 1) := by
  intro c
  have c0 : ContinuousAt f 0 := c.continuousAt (Icc_mem_nhds (by norm_num) (by norm_num))
  have t := c0.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  have i : Tendsto f (𝓝[>] 0) atTop := tendsto_inv_nhdsGT_zero.congr' (by
    filter_upwards [self_mem_nhdsWithin] with x hx
    rw [h x (ne_of_gt hx), one_div])
  exact not_tendsto_nhds_of_tendsto_atTop i _ t

example := kviz_obratna (f := fun x => 1 / x) (fun _ _ => rfl)

/-- Diferencial je sprememba po tangenti; Δf = df za vse h natanko pri linearnih (afinih) funkcijah.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-df-enako
besedilo: »Diferencial je sprememba po tangenti, ne po grafu; enaka sta le pri linearnih funkcijah.« -/
theorem kviz_df_enako {f : ℝ → ℝ} (x : ℝ) : (∀ h, dif f x h = (f x + deriv f x * ((x + h) - x)) - f x) ∧
    ((∀ h, f (x + h) - f x = dif f x h) ↔ ∃ k n : ℝ, ∀ t, f t = k * t + n) := by
  refine ⟨fun h => by unfold dif; ring, fun h => ⟨deriv f x, f x - deriv f x * x, fun t => ?_⟩, fun ⟨k, n, e⟩ h => ?_⟩
  · have := h (t - x); unfold dif at this; rw [add_sub_cancel] at this; linarith
  · have : deriv f x = k := by
      rw [show f = fun t => k * t + n from funext e]; simp
    unfold dif; rw [this, e, e]; ring

/-- Graf x² leži nad tangento.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-df-manj
besedilo: »Graf $x^2$ leži nad tangento, zato po grafu narasteš več kot po tangenti.« -/
theorem kviz_df_manj (a x : ℝ) : (a ^ 2 + 2 * a * (x - a) ≤ x ^ 2) ∧ (x ≠ a → a ^ 2 + 2 * a * (x - a) < x ^ 2 ∧
    dif (fun x : ℝ => x ^ 2) a (x - a) < x ^ 2 - a ^ 2) := by
  refine ⟨by nlinarith [sq_nonneg (x - a)], fun h => ?_⟩
  have : 0 < (x - a) ^ 2 := by have := sub_ne_zero.2 h; positivity
  refine ⟨by nlinarith, ?_⟩
  unfold dif; rw [(kvd a).deriv]; nlinarith

example := (kviz_df_manj 3 3.1).2 (by norm_num)

/-- df = 0,6, Δf = 0,61, razlika 0,01.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-df
besedilo: »$\mathrm{d}f = 2\cdot 3\cdot 0{,}1 = 0{,}6$, $\Delta f = 3{,}1^2 - 9 = 0{,}61$. Razlika je $(\mathrm{d}x)^2 = 0{,}01$.« -/
theorem kviz_df : dif (fun x : ℝ => x ^ 2) 3 0.1 = 2 * 3 * 0.1 ∧ (2 : ℝ) * 3 * 0.1 = 0.6 ∧ ((3.1 : ℝ) ^ 2 - 9 = 0.61) ∧
    ((3.1 : ℝ) ^ 2 - 9) - dif (fun x : ℝ => x ^ 2) 3 0.1 = 0.1 ^ 2 ∧ (0.1 : ℝ) ^ 2 = 0.01 := by
  rw [(kv3 _).1]; norm_num

/-- Povprečna hitrost je vsaj enkrat enaka trenutni.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-kamera-nic
besedilo: »Lagrangeov izrek iz povprečja sklepa o trenutni hitrosti: vsaj enkrat je bila enaka povprečni.« -/
theorem kviz_kamera_nic {s : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hc : ContinuousOn s (Icc a b))
    (hd : DifferentiableOn ℝ s (Ioo a b)) : ∃ ξ ∈ Ioo a b, deriv s ξ = (s b - s a) / (b - a) := lag hab hc hd

example := kviz_kamera_nic (s := Real.exp) (a := 0) (b := 1) one_pos Real.continuous_exp.continuousOn
  Real.differentiable_exp.differentiableOn

/-- 30 km v 0,25 h: 120 km/h.
trditev: UNI-UMFNM-NANA1/izreki-o-srednji-vrednosti#kviz-kamera
besedilo: »Povprečna hitrost je $\frac{30\,\mathrm{km}}{0{,}25\,\mathrm{h}} = 120\,\mathrm{km/h}$; ker je lega odvedljiva funkcija časa, po Lagrangeu obstaja trenutek s to hitrostjo.« -/
theorem kviz_kamera {s : ℝ → ℝ} (hc : ContinuousOn s (Icc 0 0.25)) (hd : DifferentiableOn ℝ s (Ioo 0 0.25)) (h : s 0.25 - s 0 = 30) :
    (15 : ℝ) / 60 = 0.25 ∧ (30 : ℝ) / 0.25 = 120 ∧ ∃ ξ ∈ Ioo (0 : ℝ) 0.25, deriv s ξ = 120 := by
  obtain ⟨ξ, k, e⟩ := lag (by norm_num) hc hd
  exact ⟨by norm_num, by norm_num, ξ, k, by rw [e, h]; norm_num⟩

example := kviz_kamera (s := fun t => 120 * t) (by fun_prop) (by fun_prop) (by norm_num)

end Evklid.Lekcije.UNI_UMFNM_NANA1.IzrekiOSrednjiVrednosti
