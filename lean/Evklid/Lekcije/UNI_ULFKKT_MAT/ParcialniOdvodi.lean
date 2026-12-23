/-
vir: content/lessons/UNI-ULFKKT-MAT/parcialni-odvodi.md
sha256: a57af24ef226b68270ad44a8b11482e5fc6a27f9c9f8cd3adc18116b93cc53e5
Model: funkcija dveh spremenljivk je f : ℝ × ℝ → ℝ; parcialni odvod f_x v (a, b) je odvod funkcije x ↦ f (x, b) v a (`HasDerivAt`), drugi
odvodi so odvodi prvih. Diferenciabilnost s koeficientoma A, B je `Dif f a b A B` (Fréchetov odvod A·h + B·k); izrek `definicija` pokaže,
da je to natanko definicija iz lekcije z limito E/√(h² + k²). Smerni odvod je odvod funkcije t ↦ f (a + t u₁, b + t u₂) v 0. Enote so
izpuščene, zaokrožena števila so dokazana kot meje.
Pri prenosu napak je Δf največja vrednost linearnega dela |A·dx + B·dy| (prvi približek iz lekcije), tudi pri relativni napaki in gostoti. Prava
sprememba f je lahko malo večja (pri x² v 1 z Δx = 0,1 je 0,21 > 0,2); `najvecja_napaka` zanjo dokaže mejo z ostankom ε√(dx² + dy²).
Ni v Leanu: splošna enačba tangentne ravnine z = f + f_x(x − a) + f_y(y − b) kot ravnina s tangentama obeh prerezov (dokazana je definicija z ostankom, ki je
o(√(h² + k²)), enačbe ravnin so preverjene v primerih); zgodbe, risbe, uporaba v stroki (termodinamika, difuzija, prilagajanje modelov), navodila; splošni izrek o obstoju in
enoličnosti implicitne funkcije (dokazana je formula za y', v nalogi 1 tudi obstoj), geometrijski opisi.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.ParcialniOdvodi

open Real Set Filter Topology Asymptotics

/-- Linearna preslikava (h, k) ↦ A h + B k. -/
noncomputable def lin (A B : ℝ) : ℝ × ℝ →L[ℝ] ℝ := A • ContinuousLinearMap.fst ℝ ℝ ℝ + B • ContinuousLinearMap.snd ℝ ℝ ℝ

/-- f je diferenciabilna v (a, b) s koeficientoma A in B. -/
def Dif (f : ℝ × ℝ → ℝ) (a b A B : ℝ) : Prop := HasFDerivAt f (lin A B) (a, b)

/-! ## Orodja -/

/-- Vrednost linearne preslikave.
pomozno -/
theorem lin_v (A B : ℝ) (v : ℝ × ℝ) : lin A B v = A * v.1 + B * v.2 := by simp [lin]

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Odvod polinoma do stopnje 3.
pomozno -/
theorem pol {f : ℝ → ℝ} (b c d e : ℝ) (h : ∀ x, f x = b * x ^ 3 + c * x ^ 2 + d * x + e) {x f' : ℝ}
    (h' : f' = 3 * b * x ^ 2 + 2 * c * x + d) : HasDerivAt f f' x := by
  rw [show f = _ from funext h, h']
  exact ((((((hasDerivAt_pow 3 x).const_mul b)).add ((hasDerivAt_pow 2 x).const_mul c)).add
    ((hasDerivAt_id' x).const_mul d)).add_const e).congr_deriv (by norm_num; ring)

/-- Verižno pravilo za pot.
pomozno -/
theorem ver {f : ℝ × ℝ → ℝ} {A B t x' y' : ℝ} {x y : ℝ → ℝ} (hf : Dif f (x t) (y t) A B) (hx : HasDerivAt x x' t) (hy : HasDerivAt y y' t) :
    HasDerivAt (fun t => f (x t, y t)) (A * x' + B * y') t := by
  have := HasFDerivAt.comp_hasDerivAt (f := fun t => (x t, y t)) t hf (hx.prodMk hy)
  rw [lin_v] at this
  exact this

/-- Zvezna parcialna odvoda dasta diferenciabilnost.
pomozno -/
theorem zad {f fx fy : ℝ × ℝ → ℝ} {a b : ℝ} (hx : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1)
    (hy : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2) (cx : ContinuousAt fx (a, b)) (cy : ContinuousAt fy (a, b)) :
    Dif f a b (fx (a, b)) (fy (a, b)) := by
  have c : ∀ {g : ℝ × ℝ → ℝ}, ContinuousAt g (a, b) → ContinuousAt (fun p => ContinuousLinearMap.toSpanSingleton ℝ (g p)) (a, b) := fun h =>
    (ContinuousLinearMap.toSpanSingletonCLE (𝕜 := ℝ) (E := ℝ)).continuous.continuousAt.comp h
  have h := hasStrictFDerivAt_uncurry_coprod (𝕜 := ℝ) (u := (a, b)) (f := fun x y => f (x, y))
    (f₁ := fun x y => ContinuousLinearMap.toSpanSingleton ℝ (fx (x, y))) (f₂ := fun x y => ContinuousLinearMap.toSpanSingleton ℝ (fy (x, y)))
    (hx.mono fun p hp => hp.hasFDerivAt) (hy.mono fun p hp => hp.hasFDerivAt) (c cx) (c cy)
  refine h.hasFDerivAt.congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
  rw [lin_v]
  simp [Function.HasUncurry.uncurry, mul_comm]

/-- Neenakost za smerni odvod.
pomozno -/
theorem csb (A B u v : ℝ) (h : u ^ 2 + v ^ 2 = 1) : |A * u + B * v| ≤ √(A ^ 2 + B ^ 2) :=
  abs_le_sqrt (by nlinarith [sq_nonneg (A * v - B * u)])

/-! ## Razlaga -/

/-- Parcialna odvoda kot limiti.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#definicija-parcialni
besedilo: »torej smo odvajali funkcijo ene spremenljivke $x \mapsto f(x, b)$. Podobno je $f_y(a, b) = \lim_{h \to 0}\frac{f(a, b + h) - f(a, b)}{h}$.« -/
theorem definicija_parcialni (f : ℝ × ℝ → ℝ) (a b A B : ℝ) :
    (HasDerivAt (fun x => f (x, b)) A a ↔ Tendsto (fun h => (f (a + h, b) - f (a, b)) / h) (𝓝[≠] 0) (𝓝 A)) ∧
    (HasDerivAt (fun y => f (a, y)) B b ↔ Tendsto (fun h => (f (a, b + h) - f (a, b)) / h) (𝓝[≠] 0) (𝓝 B)) := by
  constructor <;> rw [hasDerivAt_iff_tendsto_slope_zero] <;> simp only [smul_eq_mul, inv_mul_eq_div]

/-- Primer x² sin y.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#prakticno-pravilo
besedilo: »za $f(x, y) = x^2\sin y$ je $f_x = 2x\sin y$ in $f_y = x^2\cos y$.« -/
theorem prakticno_pravilo (x y : ℝ) : HasDerivAt (fun x => x ^ 2 * sin y) (2 * x * sin y) x ∧ HasDerivAt (fun y => x ^ 2 * sin y) (x ^ 2 * cos y) y :=
  ⟨pol 0 (sin y) 0 0 (fun x => by ring) (by ring), (hasDerivAt_sin y).const_mul _⟩

/-- Odvoda x^y.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#premisli-potenca
besedilo: »Pri $f_x$ je $y$ konstanten eksponent, zato velja pravilo za potenco: $f_x = y\,x^{y-1}$. Pri $f_y$ je osnova $x$ konstantna, zato velja pravilo za eksponentno funkcijo: $f_y = x^y \ln x$.« -/
theorem premisli_potenca {x : ℝ} (hx : 0 < x) (y : ℝ) : HasDerivAt (fun x => x ^ y) (y * x ^ (y - 1)) x ∧ HasDerivAt (fun y => x ^ y) (x ^ y * log x) y :=
  ⟨hasDerivAt_rpow_const (Or.inl hx.ne'), (hasStrictDerivAt_const_rpow hx y).hasDerivAt⟩

example := premisli_potenca two_pos 3

/-- Dvakratna uporaba Lagrangeevega izreka na drugi diferenci.
pomozno -/
theorem diferenca {F G H : ℝ → ℝ → ℝ} {a b h : ℝ} (h0 : 0 < h)
    (h1 : ∀ x ∈ Icc a (a + h), ∀ y ∈ Icc b (b + h), HasDerivAt (fun x => F x y) (G x y) x)
    (h2 : ∀ x ∈ Icc a (a + h), ∀ y ∈ Icc b (b + h), HasDerivAt (fun y => G x y) (H x y) y) :
    ∃ x ∈ Icc a (a + h), ∃ y ∈ Icc b (b + h), F (a + h) (b + h) - F (a + h) b - F a (b + h) + F a b = h * h * H x y := by
  have hb : b ∈ Icc b (b + h) := ⟨le_rfl, by linarith⟩
  have hb' : b + h ∈ Icc b (b + h) := ⟨by linarith, le_rfl⟩
  have d1 : ∀ x ∈ Icc a (a + h), HasDerivAt (fun x => F x (b + h) - F x b) (G x (b + h) - G x b) x := fun x hx =>
    (h1 x hx _ hb').sub (h1 x hx _ hb)
  obtain ⟨x, hx, e1⟩ := exists_hasDerivAt_eq_slope (fun x => F x (b + h) - F x b) (fun x => G x (b + h) - G x b) (by linarith : a < a + h)
    (fun x hx => (d1 x hx).continuousAt.continuousWithinAt) (fun x hx => d1 x (Ioo_subset_Icc_self hx))
  have hx := Ioo_subset_Icc_self hx
  obtain ⟨y, hy, e2⟩ := exists_hasDerivAt_eq_slope (fun y => G x y) (fun y => H x y) (by linarith : b < b + h)
    (fun y hy => (h2 x hx y hy).continuousAt.continuousWithinAt) (fun y hy => h2 x hx y (Ioo_subset_Icc_self hy))
  refine ⟨x, hx, y, Ioo_subset_Icc_self hy, ?_⟩
  rw [add_sub_cancel_left, eq_div_iff h0.ne'] at e1 e2
  linear_combination -e1 - h * e2

/-- Schwarzev izrek: mešana odvoda, ki obstajata na okolici in sta v točki zvezna, sta tam enaka.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#schwarz
besedilo: »Naj bo $f$ definirana na okolici točke $(a, b)$, naj na tej okolici obstajata mešana odvoda $f_{xy}$ in $f_{yx}$ in naj bosta v $(a, b)$ zvezna. Potem je $f_{xy}(a, b) = f_{yx}(a, b)$« -/
theorem schwarz {f fx fy fxy fyx : ℝ × ℝ → ℝ} {a b : ℝ} (h1 : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1)
    (h2 : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun y => fx (p.1, y)) (fxy p) p.2) (h3 : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (h4 : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun x => fy (x, p.2)) (fyx p) p.1) (c1 : ContinuousAt fxy (a, b)) (c2 : ContinuousAt fyx (a, b)) :
    fxy (a, b) = fyx (a, b) := by
  refine eq_of_forall_dist_le fun ε he => ?_
  have e1 := Metric.tendsto_nhds.1 c1 (ε / 2) (by positivity)
  have e2 := Metric.tendsto_nhds.1 c2 (ε / 2) (by positivity)
  obtain ⟨δ, hd, hb⟩ := Metric.eventually_nhds_iff.1 (h1.and (h2.and (h3.and (h4.and (e1.and e2)))))
  have hk : ∀ x ∈ Icc a (a + δ / 2), ∀ y ∈ Icc b (b + δ / 2), dist (x, y) (a, b) < δ := fun x hx y hy => by
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    exact max_lt (abs_lt.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩) (abs_lt.2 ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have hp : 0 < δ / 2 := by positivity
  obtain ⟨x, hx, y, hy, q1⟩ := diferenca (F := fun x y => f (x, y)) (G := fun x y => fx (x, y)) (H := fun x y => fxy (x, y)) hp
    (fun x hx y hy => (hb (hk x hx y hy)).1) (fun x hx y hy => (hb (hk x hx y hy)).2.1)
  obtain ⟨y', hy', x', hx', q2⟩ := diferenca (F := fun y x => f (x, y)) (G := fun y x => fy (x, y)) (H := fun y x => fyx (x, y)) hp
    (fun y hy x hx => (hb (hk x hx y hy)).2.2.1) (fun y hy x hx => (hb (hk x hx y hy)).2.2.2.1)
  have q : fxy (x, y) = fyx (x', y') := by
    refine mul_left_cancel₀ (mul_pos hp hp).ne' ?_
    rw [← q1, ← q2]; ring
  have r1 := (hb (hk x hx y hy)).2.2.2.2.1
  have r2 := (hb (hk x' hx' y' hy')).2.2.2.2.2
  rw [q] at r1
  linarith [dist_triangle_left (fxy (a, b)) (fyx (a, b)) (fyx (x', y'))]

example := schwarz (f := fun _ => 0) (fx := fun _ => 0) (fy := fun _ => 0) (fxy := fun _ => 0) (fyx := fun _ => 0) (a := 0) (b := 0)
  (Eventually.of_forall fun _ => hasDerivAt_const _ _) (Eventually.of_forall fun _ => hasDerivAt_const _ _)
  (Eventually.of_forall fun _ => hasDerivAt_const _ _) (Eventually.of_forall fun _ => hasDerivAt_const _ _) continuousAt_const continuousAt_const

/-- Definicija diferenciabilnosti z limito ostanka.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#definicija
besedilo: »$$f(a + h, b + k) = f(a, b) + A\,h + B\,k + E(h, k), \qquad \lim_{(h, k) \to (0, 0)}\frac{E(h, k)}{\sqrt{h^2 + k^2}} = 0,$$« -/
theorem definicija (f : ℝ × ℝ → ℝ) (a b A B : ℝ) : Dif f a b A B ↔
    Tendsto (fun v : ℝ × ℝ => (f (a + v.1, b + v.2) - (f (a, b) + A * v.1 + B * v.2)) / √(v.1 ^ 2 + v.2 ^ 2)) (𝓝 0) (𝓝 0) := by
  have t : (fun v : ℝ × ℝ => v) =Θ[𝓝 0] fun v => √(v.1 ^ 2 + v.2 ^ 2) := by
    refine ⟨IsBigO.of_bound 1 (Eventually.of_forall fun v => ?_), IsBigO.of_bound 2 (Eventually.of_forall fun v => ?_)⟩
    · rw [one_mul, Real.norm_of_nonneg (sqrt_nonneg _), Prod.norm_def]
      exact max_le (abs_le_sqrt (by linarith [sq_nonneg v.2])) (abs_le_sqrt (by linarith [sq_nonneg v.1]))
    · rw [Real.norm_of_nonneg (sqrt_nonneg _)]
      have h1 : |v.1| ≤ ‖v‖ := norm_fst_le v
      have h2 : |v.2| ≤ ‖v‖ := norm_snd_le v
      have h3 := pow_le_pow_left₀ (abs_nonneg _) h1 2
      have h4 := pow_le_pow_left₀ (abs_nonneg _) h2 2
      rw [sq_abs] at h3 h4
      exact Real.sqrt_le_iff.2 ⟨by positivity, by nlinarith [sq_nonneg ‖v‖]⟩
  unfold Dif
  rw [hasFDerivAt_iff_isLittleO_nhds_zero, t.isLittleO_congr_right, isLittleO_iff_tendsto]
  · refine tendsto_congr fun v => ?_
    have e : ((a, b) : ℝ × ℝ) + v = (a + v.1, b + v.2) := rfl
    rw [lin_v, e]; ring
  · intro v hv
    rw [sqrt_eq_zero (by positivity)] at hv
    have h1 : v.1 = 0 := by nlinarith [sq_nonneg v.1, sq_nonneg v.2]
    have h2 : v.2 = 0 := by nlinarith [sq_nonneg v.1, sq_nonneg v.2]
    rw [show v = 0 from Prod.ext h1 h2]; simp

/-- Diferenciabilna funkcija je zvezna in A = f_x, B = f_y.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#izrek-zveznost
besedilo: »**Izrek.** Če je $f$ diferenciabilna v $(a, b)$, je tam zvezna, obstajata oba parcialna odvoda in $A = f_x(a, b)$, $B = f_y(a, b)$.« -/
theorem izrek_zveznost {f : ℝ × ℝ → ℝ} {a b A B : ℝ} (h : Dif f a b A B) : ContinuousAt f (a, b) ∧ HasDerivAt (fun x => f (x, b)) A a ∧
    HasDerivAt (fun y => f (a, y)) B b :=
  ⟨h.continuousAt, (ver (x := fun t => t) (y := fun _ => b) h (hasDerivAt_id' a) (hasDerivAt_const a b)).congr_deriv (by ring),
    (ver (x := fun _ => a) (y := fun t => t) h (hasDerivAt_const b a) (hasDerivAt_id' b)).congr_deriv (by ring)⟩

/-- Projekcija x je diferenciabilna.
pomozno -/
theorem dif_x (a b : ℝ) : Dif (fun p => p.1) a b 1 0 := by
  have : lin 1 0 = ContinuousLinearMap.fst ℝ ℝ ℝ := by simp [lin]
  unfold Dif; rw [this]; exact hasFDerivAt_fst

example := izrek_zveznost (dif_x 0 0)

/-- Dokaz zveznosti in A = f_x z limitama.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#izrek-dokaz
besedilo: »$f(a + h, b + k) \to f(a, b)$. Pri $k = 0$ je $\frac{f(a + h, b) - f(a, b)}{h} = A + \frac{E(h, 0)}{h} \to A$, torej $f_x(a, b) = A$; enako pri $h = 0$ dobimo $f_y(a, b) = B$« -/
theorem izrek_dokaz {f : ℝ × ℝ → ℝ} {a b A B : ℝ} (h : Dif f a b A B) : Tendsto (fun v : ℝ × ℝ => f (a + v.1, b + v.2)) (𝓝 0) (𝓝 (f (a, b))) ∧
    Tendsto (fun h => (f (a + h, b) - f (a, b)) / h) (𝓝[≠] 0) (𝓝 A) ∧ Tendsto (fun h => (f (a, b + h) - f (a, b)) / h) (𝓝[≠] 0) (𝓝 B) := by
  refine ⟨?_, (definicija_parcialni f a b A B).1.1 (izrek_zveznost h).2.1, (definicija_parcialni f a b A B).2.1 (izrek_zveznost h).2.2⟩
  have c : ContinuousAt (fun v : ℝ × ℝ => (a + v.1, b + v.2)) 0 := by fun_prop
  refine Tendsto.comp (y := 𝓝 (a, b)) h.continuousAt ?_
  simpa [ContinuousAt] using c

example := izrek_dokaz (dif_x 0 0)

/-- Zadosten pogoj za diferenciabilnost.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#zadosten-pogoj
besedilo: »če parcialna odvoda $f_x$ in $f_y$ obstajata na okolici točke $(a, b)$ in sta v $(a, b)$ zvezna, je $f$ v $(a, b)$ diferenciabilna« -/
theorem zadosten_pogoj {f fx fy : ℝ × ℝ → ℝ} {a b : ℝ} (hx : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun x => f (x, p.2)) (fx p) p.1)
    (hy : ∀ᶠ p in 𝓝 (a, b), HasDerivAt (fun y => f (p.1, y)) (fy p) p.2) (cx : ContinuousAt fx (a, b)) (cy : ContinuousAt fy (a, b)) :
    Dif f a b (fx (a, b)) (fy (a, b)) := zad hx hy cx cy

example := zadosten_pogoj (f := fun _ => 0) (fx := fun _ => 0) (fy := fun _ => 0) (a := 0) (b := 0)
  (Eventually.of_forall fun _ => hasDerivAt_const _ _) (Eventually.of_forall fun _ => hasDerivAt_const _ _) continuousAt_const continuousAt_const

/-- ε-δ oblika definicije.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#epsilon-delta
besedilo: »$f$ je diferenciabilna v $(a, b)$, če obstajata števili $A$, $B$, da za vsak $\varepsilon > 0$ obstaja $\delta > 0$, tako da za $0 < \sqrt{h^2 + k^2} < \delta$ velja $|f(a + h, b + k) - f(a, b) - Ah - Bk| < \varepsilon\sqrt{h^2 + k^2}$. Z izbiro $k = 0$ sledi $A = f_x(a, b)$, z izbiro $h = 0$ pa $B = f_y(a, b)$« -/
theorem epsilon_delta (f : ℝ × ℝ → ℝ) (a b A B : ℝ) : (Dif f a b A B ↔ ∀ ε > 0, ∃ δ > 0, ∀ h k : ℝ, 0 < √(h ^ 2 + k ^ 2) → √(h ^ 2 + k ^ 2) < δ →
      |f (a + h, b + k) - f (a, b) - A * h - B * k| < ε * √(h ^ 2 + k ^ 2)) ∧
    (Dif f a b A B → HasDerivAt (fun x => f (x, b)) A a ∧ HasDerivAt (fun y => f (a, y)) B b) := by
  refine ⟨?_, fun h => (izrek_zveznost h).2⟩
  rw [definicija, Metric.tendsto_nhds]
  refine forall₂_congr fun ε he => ?_
  have e : ∀ v : ℝ × ℝ, 0 < √(v.1 ^ 2 + v.2 ^ 2) → (dist ((f (a + v.1, b + v.2) - (f (a, b) + A * v.1 + B * v.2)) / √(v.1 ^ 2 + v.2 ^ 2)) 0 < ε ↔
      |f (a + v.1, b + v.2) - f (a, b) - A * v.1 - B * v.2| < ε * √(v.1 ^ 2 + v.2 ^ 2)) := fun v hv => by
    rw [dist_zero_right, Real.norm_eq_abs, abs_div, abs_of_pos hv, div_lt_iff₀ hv]
    rw [show f (a + v.1, b + v.2) - (f (a, b) + A * v.1 + B * v.2) = f (a + v.1, b + v.2) - f (a, b) - A * v.1 - B * v.2 by ring]
  constructor
  · intro h
    obtain ⟨δ, hd, hb⟩ := Metric.eventually_nhds_iff.1 h
    refine ⟨δ, hd, fun h k h0 h1 => (e (h, k) h0).1 (hb ?_)⟩
    rw [dist_zero_right, Prod.norm_def]
    exact max_lt (lt_of_le_of_lt (abs_le_sqrt (by linarith [sq_nonneg k])) h1) (lt_of_le_of_lt (abs_le_sqrt (by linarith [sq_nonneg h])) h1)
  · rintro ⟨δ, hd, hb⟩
    have c : Continuous fun v : ℝ × ℝ => √(v.1 ^ 2 + v.2 ^ 2) := by fun_prop
    have t : ∀ᶠ v : ℝ × ℝ in 𝓝 0, √(v.1 ^ 2 + v.2 ^ 2) < δ := (c.tendsto 0).eventually (gt_mem_nhds (by simpa using hd))
    filter_upwards [t] with v hv
    rcases (sqrt_nonneg (v.1 ^ 2 + v.2 ^ 2)).eq_or_lt with h0 | h0
    · rw [← h0, div_zero, dist_self]; exact he
    · exact (e v h0).2 (hb v.1 v.2 h0 hv)

example := (epsilon_delta (fun p => p.1) 0 0 1 0).2 (dif_x 0 0)

/-- Pomožno: meja linearnega dela.
pomozno -/
theorem linearni_del {A B dx dy X Y : ℝ} (hx : |dx| ≤ X) (hy : |dy| ≤ Y) : |A * dx + B * dy| ≤ |A| * X + |B| * Y := by
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [abs_mul]
  · exact mul_le_mul_of_nonneg_left hx (abs_nonneg _)
  · exact mul_le_mul_of_nonneg_left hy (abs_nonneg _)

/-- Pomožno: prava sprememba diferenciabilne funkcije je pod oceno do ostanka, majhnega v primerjavi z odmikom.
pomozno -/
theorem prava_napaka {f : ℝ × ℝ → ℝ} {a b A B : ℝ} (hf : Dif f a b A B) : ∀ ε > 0, ∃ δ > 0, ∀ dx dy X Y : ℝ,
    |dx| ≤ X → |dy| ≤ Y → √(dx ^ 2 + dy ^ 2) < δ →
    |f (a + dx, b + dy) - f (a, b)| ≤ |A| * X + |B| * Y + ε * √(dx ^ 2 + dy ^ 2) := by
  intro ε hε
  obtain ⟨δ, hδ, H⟩ := (epsilon_delta f a b A B).1.1 hf ε hε
  refine ⟨δ, hδ, fun dx dy X Y hx hy hd => ?_⟩
  have hl := linearni_del (A := A) (B := B) hx hy
  rcases (sqrt_nonneg (dx ^ 2 + dy ^ 2)).eq_or_lt with h0 | h0
  · have h1 : dx ^ 2 + dy ^ 2 = 0 := (sqrt_eq_zero (by positivity)).1 h0.symm
    have hx0 : dx = 0 := by nlinarith [sq_nonneg dx, sq_nonneg dy]
    have hy0 : dy = 0 := by nlinarith [sq_nonneg dx, sq_nonneg dy]
    subst hx0 hy0
    have := (abs_nonneg _).trans hl
    simpa using this
  · have h2 := (H dx dy h0 hd).le
    calc _ = |(f (a + dx, b + dy) - f (a, b) - A * dx - B * dy) + (A * dx + B * dy)| := by congr 1; ring
      _ ≤ _ := (abs_add_le _ _).trans (by linarith)

/-- Ocena največje napake v prvem približku: linearni del je največ |A|X + |B|Y in ta vrednost je dosežena; prava sprememba f
jo preseže kvečjemu za ε√(dx² + dy²), brez tega dodatka pa meja za pravo spremembo ne velja (f = x²).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#najvecja-napaka
besedilo: »$$\Delta f \le |f_x|\,\Delta x + |f_y|\,\Delta y.$$« -/
theorem najvecja_napaka {A B X Y : ℝ} (hX : 0 ≤ X) (hY : 0 ≤ Y) :
    IsGreatest {e | ∃ dx dy : ℝ, |dx| ≤ X ∧ |dy| ≤ Y ∧ e = |A * dx + B * dy|} (|A| * X + |B| * Y) ∧
    (∀ (f : ℝ × ℝ → ℝ) (a b : ℝ), Dif f a b A B → ∀ ε > 0, ∃ δ > 0, ∀ dx dy : ℝ, |dx| ≤ X → |dy| ≤ Y → √(dx ^ 2 + dy ^ 2) < δ →
      |f (a + dx, b + dy) - f (a, b)| ≤ |A| * X + |B| * Y + ε * √(dx ^ 2 + dy ^ 2)) ∧
    |(1 + 0.1 : ℝ) ^ 2 - 1 ^ 2| > |2 * 1| * 0.1 := by
  refine ⟨⟨?_, ?_⟩, fun f a b hf ε hε => ?_, by norm_num [abs_of_pos]⟩
  · have h : ∀ C Z : ℝ, 0 ≤ Z → ∃ d, |d| ≤ Z ∧ C * d = |C| * Z := fun C Z hZ => by
      rcases le_total 0 C with hC | hC
      · exact ⟨Z, (abs_of_nonneg hZ).le, by rw [abs_of_nonneg hC]⟩
      · exact ⟨-Z, by rw [abs_neg, abs_of_nonneg hZ], by rw [abs_of_nonpos hC]; ring⟩
    obtain ⟨dx, h1, h2⟩ := h A X hX
    obtain ⟨dy, h3, h4⟩ := h B Y hY
    have h5 : 0 ≤ |A| * X + |B| * Y := by positivity
    exact ⟨dx, dy, h1, h3, by rw [h2, h4, abs_of_nonneg h5]⟩
  · rintro _ ⟨dx, dy, h1, h2, rfl⟩
    exact linearni_del h1 h2
  · obtain ⟨δ, hd, H⟩ := prava_napaka hf ε hε
    exact ⟨δ, hd, fun dx dy => H dx dy X Y⟩

example := najvecja_napaka (A := 1) (B := 0) (X := 1) (Y := 1) zero_le_one zero_le_one
example := (najvecja_napaka (A := 1) (B := 0) (X := 1) (Y := 1) zero_le_one zero_le_one).2.1 _ 0 0 (dif_x 0 0) 1 one_pos

/-- Relativna napaka za f = C x^m y^n (prvi približek: Δf je |f_x|Δx + |f_y|Δy).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#relativna-napaka
besedilo: »Za produkte in kvociente potenc, $f = Cx^my^n$, iz tega v istem približku sledi pravilo za relativne napake: $\frac{\Delta f}{|f|} \le |m|\frac{\Delta x}{|x|} + |n|\frac{\Delta y}{|y|}$.« -/
theorem relativna_napaka {C x y X Y : ℝ} (m n : ℤ) (hC : C ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0) :
    HasDerivAt (fun x => C * x ^ m * y ^ n) (m * (C * x ^ m * y ^ n) / x) x ∧ HasDerivAt (fun y => C * x ^ m * y ^ n) (n * (C * x ^ m * y ^ n) / y) y ∧
    (|m * (C * x ^ m * y ^ n) / x| * X + |n * (C * x ^ m * y ^ n) / y| * Y) / |C * x ^ m * y ^ n| = |(m : ℝ)| * (X / |x|) + |(n : ℝ)| * (Y / |y|) := by
  refine ⟨?_, ?_, ?_⟩
  · refine (((hasDerivAt_zpow m x (Or.inl hx)).const_mul C).mul_const (y ^ n)).congr_deriv ?_
    rw [zpow_sub_one₀ hx]; field_simp
  · refine ((hasDerivAt_zpow n y (Or.inl hy)).const_mul (C * x ^ m)).congr_deriv ?_
    rw [zpow_sub_one₀ hy]; field_simp
  · have hf : 0 < |C * x ^ m * y ^ n| := abs_pos.2 (mul_ne_zero (mul_ne_zero hC (zpow_ne_zero m hx)) (zpow_ne_zero n hy))
    have hx' := abs_pos.2 hx
    have hy' := abs_pos.2 hy
    rw [abs_div, abs_div, abs_mul (m : ℝ), abs_mul (n : ℝ)]
    generalize |C * x ^ m * y ^ n| = F at *
    field_simp

example := relativna_napaka (C := 1) (x := 1) (y := 1) (X := 1) (Y := 1) 1 1 one_ne_zero one_ne_zero one_ne_zero

/-- Smerni odvod je ∇f · u = |∇f| cos φ.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#smerni-odvod
besedilo: »$$\frac{\partial f}{\partial\vec{u}} = \nabla f \cdot \vec{u} = |\nabla f|\cos\varphi,$$« -/
theorem smerni_odvod {f : ℝ × ℝ → ℝ} {a b A B r p s : ℝ} (h : Dif f a b A B) (hr : 0 ≤ r) (hA : A = r * cos p) (hB : B = r * sin p) :
    HasDerivAt (fun t => f (a + t * cos s, b + t * sin s)) (A * cos s + B * sin s) 0 ∧ A * cos s + B * sin s = √(A ^ 2 + B ^ 2) * cos (p - s) := by
  constructor
  · refine ver (x := fun t => a + t * cos s) (y := fun t => b + t * sin s) (by simpa using h) ?_ ?_
    · exact (((hasDerivAt_id' (0 : ℝ)).mul_const (cos s)).const_add a).congr_deriv (by ring)
    · exact (((hasDerivAt_id' (0 : ℝ)).mul_const (sin s)).const_add b).congr_deriv (by ring)
  · have : A ^ 2 + B ^ 2 = r ^ 2 := by rw [hA, hB]; linear_combination r ^ 2 * sin_sq_add_cos_sq p
    rw [this, sqrt_sq hr, cos_sub, hA, hB]; ring

example := smerni_odvod (r := 1) (p := 0) (s := 0) (dif_x 0 0) zero_le_one (by simp) (by simp)

/-- Smerni odvod za enotski vektor u.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#smerni-dokaz
besedilo: »ker je $\sqrt{h^2 + k^2} = |t|$, je $\frac{f(a + tu_1, b + tu_2) - f(a, b)}{t} = f_xu_1 + f_yu_2 + \frac{E}{t} \to \nabla f \cdot \vec{u}$« -/
theorem smerni_dokaz {f : ℝ × ℝ → ℝ} {a b A B u v : ℝ} (h : Dif f a b A B) (hu : u ^ 2 + v ^ 2 = 1) : (∀ t : ℝ, √((t * u) ^ 2 + (t * v) ^ 2) = |t|) ∧
    HasDerivAt (fun t => f (a + t * u, b + t * v)) (A * u + B * v) 0 ∧
    Tendsto (fun t => (f (a + t * u, b + t * v) - f (a, b)) / t) (𝓝[≠] 0) (𝓝 (A * u + B * v)) := by
  have hd : HasDerivAt (fun t => f (a + t * u, b + t * v)) (A * u + B * v) 0 := by
    refine ver (x := fun t => a + t * u) (y := fun t => b + t * v) (by simpa using h) ?_ ?_
    · exact (((hasDerivAt_id' (0 : ℝ)).mul_const u).const_add a).congr_deriv (by ring)
    · exact (((hasDerivAt_id' (0 : ℝ)).mul_const v).const_add b).congr_deriv (by ring)
  refine ⟨fun t => ?_, hd, ?_⟩
  · rw [show (t * u) ^ 2 + (t * v) ^ 2 = t ^ 2 by linear_combination t ^ 2 * hu, sqrt_sq_eq_abs]
  · have := hasDerivAt_iff_tendsto_slope_zero.1 hd
    simpa [inv_mul_eq_div] using this

example := smerni_dokaz (u := 1) (v := 0) (dif_x 0 0) (by norm_num)

/-- Največja vrednost smernega odvoda je |∇f|, dosežena natanko v smeri gradienta; najmanjša −|∇f| v nasprotni smeri.
pomozno -/
theorem najv {A B : ℝ} (h : (A, B) ≠ (0, 0)) : 0 < √(A ^ 2 + B ^ 2) ∧ (A / √(A ^ 2 + B ^ 2)) ^ 2 + (B / √(A ^ 2 + B ^ 2)) ^ 2 = 1 ∧
    (∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → -√(A ^ 2 + B ^ 2) ≤ A * u + B * v ∧ A * u + B * v ≤ √(A ^ 2 + B ^ 2) ∧
      (A * u + B * v = √(A ^ 2 + B ^ 2) ↔ u = A / √(A ^ 2 + B ^ 2) ∧ v = B / √(A ^ 2 + B ^ 2)) ∧
      (A * u + B * v = -√(A ^ 2 + B ^ 2) ↔ u = -A / √(A ^ 2 + B ^ 2) ∧ v = -B / √(A ^ 2 + B ^ 2))) := by
  have h0 : 0 < A ^ 2 + B ^ 2 := by
    by_contra hn
    have a : A = 0 := by nlinarith [sq_nonneg A, sq_nonneg B]
    have b : B = 0 := by nlinarith [sq_nonneg A, sq_nonneg B]
    exact h (by rw [a, b])
  have hs := sq_sqrt h0.le
  have hp := sqrt_pos.2 h0
  have hc := fun u v => csb A B u v
  generalize √(A ^ 2 + B ^ 2) = r at *
  refine ⟨hp, by rw [div_pow, div_pow, ← add_div, ← hs, div_self (pow_pos hp 2).ne'], fun u v hu =>
    ⟨(abs_le.1 (hc u v hu)).1, (abs_le.1 (hc u v hu)).2, ?_, ?_⟩⟩
  · rw [eq_div_iff hp.ne', eq_div_iff hp.ne']
    constructor
    · intro e
      have k : (u * r - A) ^ 2 + (v * r - B) ^ 2 = 0 := by linear_combination r ^ 2 * hu - 2 * r * e - hs
      constructor <;> nlinarith [sq_nonneg (u * r - A), sq_nonneg (v * r - B)]
    · rintro ⟨e1, e2⟩
      refine mul_right_cancel₀ hp.ne' ?_
      linear_combination A * e1 + B * e2 - hs
  · rw [eq_div_iff hp.ne', eq_div_iff hp.ne']
    constructor
    · intro e
      have k : (u * r + A) ^ 2 + (v * r + B) ^ 2 = 0 := by linear_combination r ^ 2 * hu + 2 * r * e - hs
      constructor <;> nlinarith [sq_nonneg (u * r + A), sq_nonneg (v * r + B)]
    · rintro ⟨e1, e2⟩
      refine mul_right_cancel₀ hp.ne' ?_
      linear_combination A * e1 + B * e2 + hs

/-- Gradient kaže v smer najhitrejšega naraščanja.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#najhitrejse-narascanje
besedilo: »gradient kaže v smer **najhitrejšega naraščanja** funkcije, hitrost naraščanja v tej smeri je $|\nabla f|$;« -/
theorem najhitrejse_narascanje {A B : ℝ} (h : (A, B) ≠ (0, 0)) {u v : ℝ} (hu : u ^ 2 + v ^ 2 = 1) : A * u + B * v ≤ √(A ^ 2 + B ^ 2) ∧
    (A * u + B * v = √(A ^ 2 + B ^ 2) ↔ u = A / √(A ^ 2 + B ^ 2) ∧ v = B / √(A ^ 2 + B ^ 2)) := ⟨((najv h).2.2 u v hu).2.1, ((najv h).2.2 u v hu).2.2.1⟩

example := najhitrejse_narascanje (A := 1) (B := 0) (by simp) (u := 1) (v := 0) (by norm_num)

/-- V smeri −∇f funkcija najhitreje pada.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#najhitreje-pada
besedilo: »v smeri $-\nabla f$ funkcija najhitreje pada« -/
theorem najhitreje_pada {A B : ℝ} (h : (A, B) ≠ (0, 0)) {u v : ℝ} (hu : u ^ 2 + v ^ 2 = 1) : -√(A ^ 2 + B ^ 2) ≤ A * u + B * v ∧
    (A * u + B * v = -√(A ^ 2 + B ^ 2) ↔ u = -A / √(A ^ 2 + B ^ 2) ∧ v = -B / √(A ^ 2 + B ^ 2)) := ⟨((najv h).2.2 u v hu).1, ((najv h).2.2 u v hu).2.2.2⟩

example := najhitreje_pada (A := 1) (B := 0) (by simp) (u := 1) (v := 0) (by norm_num)

/-- Gradient je pravokoten na nivojnico.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#pravokoten
besedilo: »če je $(x(t), y(t))$ odvedljiva parametrizacija nivojnice, je $f(x(t), y(t)) = c$, odvajanje da $\nabla f \cdot (\dot{x}, \dot{y}) = 0$, torej je gradient pravokoten na tangentni vektor nivojnice.« -/
theorem pravokoten {f : ℝ × ℝ → ℝ} {A B t x' y' c : ℝ} {x y : ℝ → ℝ} (hf : Dif f (x t) (y t) A B) (hx : HasDerivAt x x' t) (hy : HasDerivAt y y' t)
    (hc : ∀ s, f (x s, y s) = c) : A * x' + B * y' = 0 := by
  have := ver hf hx hy
  simp only [hc] at this
  exact this.unique (hasDerivAt_const t c)

example := pravokoten (x := fun _ => 0) (y := fun t => t) (t := 0) (c := 0) (dif_x 0 0) (hasDerivAt_const _ _) (hasDerivAt_id' _) (fun _ => rfl)

/-- Gradient (5, 12): največja hitrost 13.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#premisli-hitrost
besedilo: »Največja hitrost naraščanja je $|\nabla f| = \sqrt{25 + 144} = 13$, v smeri $(5, 12)/13$.« -/
theorem premisli_hitrost : √(25 + 144) = 13 ∧ (5 : ℝ) ^ 2 = 25 ∧ (12 : ℝ) ^ 2 = 144 ∧ (∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → 5 * u + 12 * v ≤ 13) ∧
    (5 / 13 : ℝ) ^ 2 + (12 / 13) ^ 2 = 1 ∧ (5 : ℝ) * (5 / 13) + 12 * (12 / 13) = 13 := by
  refine ⟨by rw [show (25 : ℝ) + 144 = 13 ^ 2 by norm_num]; exact sqrt_sq (by norm_num), by norm_num, by norm_num, fun u v h => ?_, by norm_num, by norm_num⟩
  nlinarith [sq_nonneg (13 * u - 5), sq_nonneg (13 * v - 12)]

example := premisli_hitrost.2.2.2.1 1 0 (by norm_num)

/-- Verižno pravilo.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#verizno
besedilo: »$$\frac{\mathrm{d}z}{\mathrm{d}t} = \frac{\partial f}{\partial x}\frac{\mathrm{d}x}{\mathrm{d}t} + \frac{\partial f}{\partial y}\frac{\mathrm{d}y}{\mathrm{d}t} = \nabla f \cdot (\dot{x}, \dot{y}).$$« -/
theorem verizno {f : ℝ × ℝ → ℝ} {A B t x' y' : ℝ} {x y : ℝ → ℝ} (hf : Dif f (x t) (y t) A B) (hx : HasDerivAt x x' t) (hy : HasDerivAt y y' t) :
    HasDerivAt (fun t => f (x t, y t)) (A * x' + B * y') t := ver hf hx hy

example := verizno (x := fun t => t) (y := fun t => t) (t := 0) (dif_x 0 0) (hasDerivAt_id' _) (hasDerivAt_id' _)

/-- Verižno pravilo za x(u, v), y(u, v).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#verizno-dve
besedilo: »$$\frac{\partial z}{\partial u} = \frac{\partial f}{\partial x}\frac{\partial x}{\partial u} + \frac{\partial f}{\partial y}\frac{\partial y}{\partial u}, \qquad \frac{\partial z}{\partial v} = \frac{\partial f}{\partial x}\frac{\partial x}{\partial v} + \frac{\partial f}{\partial y}\frac{\partial y}{\partial v}.$$« -/
theorem verizno_dve {f x y : ℝ × ℝ → ℝ} {A B u v xu yu xv yv : ℝ} (hf : Dif f (x (u, v)) (y (u, v)) A B) (h1 : HasDerivAt (fun u => x (u, v)) xu u)
    (h2 : HasDerivAt (fun u => y (u, v)) yu u) (h3 : HasDerivAt (fun v => x (u, v)) xv v) (h4 : HasDerivAt (fun v => y (u, v)) yv v) :
    HasDerivAt (fun u => f (x (u, v), y (u, v))) (A * xu + B * yu) u ∧ HasDerivAt (fun v => f (x (u, v), y (u, v))) (A * xv + B * yv) v :=
  ⟨ver (x := fun u => x (u, v)) (y := fun u => y (u, v)) hf h1 h2, ver (x := fun v => x (u, v)) (y := fun v => y (u, v)) hf h3 h4⟩

example := verizno_dve (x := fun p => p.1) (y := fun p => p.2) (u := 0) (v := 0) (dif_x 0 0) (hasDerivAt_id' _) (hasDerivAt_const _ _) (hasDerivAt_const _ _)
  (hasDerivAt_id' _)

/-- Izpeljava y' = −F_x/F_y.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#implicitno
besedilo: »verižno pravilo za $F(x, y(x)) = 0$ da $F_x \cdot 1 + F_y\,y' = 0$; ker je $F_y \ne 0$, smemo deliti.« -/
theorem implicitno {F : ℝ × ℝ → ℝ} {A B x₀ y' : ℝ} {y : ℝ → ℝ} (hF : Dif F x₀ (y x₀) A B) (hy : HasDerivAt y y' x₀) (h : ∀ᶠ x in 𝓝 x₀, F (x, y x) = 0)
    (hB : B ≠ 0) : A * 1 + B * y' = 0 ∧ y' = -(A / B) := by
  have e := (ver (x := fun t => t) hF (hasDerivAt_id' x₀) hy).unique ((hasDerivAt_const x₀ (0 : ℝ)).congr_of_eventuallyEq h)
  refine ⟨e, ?_⟩
  rw [← neg_div, eq_div_iff hB]; linarith

/-- y² − … : premica y je diferenciabilna.
pomozno -/
theorem dif_y (a b : ℝ) : Dif (fun p => p.2) a b 0 1 := by
  have : lin 0 1 = ContinuousLinearMap.snd ℝ ℝ ℝ := by simp [lin]
  unfold Dif; rw [this]; exact hasFDerivAt_snd

example := implicitno (y := fun _ => 0) (dif_y 0 0) (hasDerivAt_const _ _) (Eventually.of_forall fun _ => rfl) one_ne_zero

/-! ## Primer 1: f = x²y³ − 4xy + 5 -/

/-- Prva odvoda.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-korak1
besedilo: »$f_x = 2xy^3 - 4y$, $f_y = 3x^2y^2 - 4x$.« -/
theorem p1_korak1 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 * y ^ 3 - 4 * x * y + 5) (2 * x * y ^ 3 - 4 * y) x ∧
    HasDerivAt (fun y => x ^ 2 * y ^ 3 - 4 * x * y + 5) (3 * x ^ 2 * y ^ 2 - 4 * x) y :=
  ⟨pol 0 (y ^ 3) (-4 * y) 5 (fun x => by ring) (by ring), pol (x ^ 2) 0 (-4 * x) 5 (fun x => by ring) (by ring)⟩

/-- Vrednosti v (1, −1).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-korak2
besedilo: »V točki $(1, -1)$: $f_x = 2 \cdot 1 \cdot (-1) - 4 \cdot (-1) = 2$, $f_y = 3 \cdot 1 \cdot 1 - 4 = -1$.« -/
theorem p1_korak2 : (2 : ℝ) * 1 * (-1) ^ 3 - 4 * (-1) = 2 ∧ (2 : ℝ) * 1 * (-1) - 4 * (-1) = 2 ∧ (3 : ℝ) * 1 ^ 2 * (-1) ^ 2 - 4 * 1 = -1 ∧ (3 : ℝ) * 1 * 1 - 4 = -1 := by norm_num

/-- Drugi odvodi.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-korak3
besedilo: »Drugi odvodi: $f_{xx} = 2y^3 = -2$, $f_{yy} = 6x^2y = -6$, $f_{xy} = \frac{\partial}{\partial y}(2xy^3 - 4y) = 6xy^2 - 4 = 2$, $f_{yx} = \frac{\partial}{\partial x}(3x^2y^2 - 4x) = 6xy^2 - 4 = 2$. Mešana odvoda sta enaka, kot pravi Schwarzev izrek.« -/
theorem p1_korak3 (x y : ℝ) : HasDerivAt (fun x => 2 * x * y ^ 3 - 4 * y) (2 * y ^ 3) x ∧ HasDerivAt (fun y => 3 * x ^ 2 * y ^ 2 - 4 * x) (6 * x ^ 2 * y) y ∧
    HasDerivAt (fun y => 2 * x * y ^ 3 - 4 * y) (6 * x * y ^ 2 - 4) y ∧ HasDerivAt (fun x => 3 * x ^ 2 * y ^ 2 - 4 * x) (6 * x * y ^ 2 - 4) x ∧
    (2 : ℝ) * (-1) ^ 3 = -2 ∧ (6 : ℝ) * 1 ^ 2 * (-1) = -6 ∧ (6 : ℝ) * 1 * (-1) ^ 2 - 4 = 2 :=
  ⟨pol 0 0 (2 * y ^ 3) (-4 * y) (fun x => by ring) (by ring), pol 0 (3 * x ^ 2) 0 (-4 * x) (fun x => by ring) (by ring),
    pol (2 * x) 0 (-4) 0 (fun x => by ring) (by ring), pol 0 (3 * y ^ 2) (-4) 0 (fun x => by ring) (by ring), by norm_num, by norm_num, by norm_num⟩

/-- Diferenciabilnost v (1, −1) in tangentna ravnina.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-korak4
besedilo: »$f(1, -1) = 1 \cdot (-1) - 4 \cdot (-1) + 5 = 8$. Tangentna ravnina: $z = 8 + 2(x - 1) - (y + 1)$, torej $z = 2x - y + 5$.« -/
theorem p1_korak4 : (1 : ℝ) * (-1) - 4 * (-1) + 5 = 8 ∧ (∀ x y : ℝ, 8 + 2 * (x - 1) - (y + 1) = 2 * x - y + 5) ∧
    Dif (fun p => p.1 ^ 2 * p.2 ^ 3 - 4 * p.1 * p.2 + 5) 1 (-1) 2 (-1) := by
  refine ⟨by norm_num, fun x y => by ring, ?_⟩
  have := zad (f := fun p => p.1 ^ 2 * p.2 ^ 3 - 4 * p.1 * p.2 + 5) (fx := fun p => 2 * p.1 * p.2 ^ 3 - 4 * p.2) (fy := fun p => 3 * p.1 ^ 2 * p.2 ^ 2 - 4 * p.1)
    (a := 1) (b := -1) (Eventually.of_forall fun p => (p1_korak1 p.1 p.2).1) (Eventually.of_forall fun p => (p1_korak1 p.1 p.2).2) (by fun_prop) (by fun_prop)
  norm_num at this; exact this

/-- Ocena 8,1 in natančna vrednost 8,078.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-korak5
besedilo: »Ocena: $f(1{,}1;\,-0{,}9) \approx 2 \cdot 1{,}1 + 0{,}9 + 5 = 8{,}1$. Natančna vrednost je $8{,}078$, napaka približka je okoli $0{,}02$.« -/
theorem p1_korak5 : (2 : ℝ) * 1.1 + 0.9 + 5 = 8.1 ∧ |(1.1 : ℝ) ^ 2 * (-0.9) ^ 3 - 4 * 1.1 * (-0.9) + 5 - 8.078| < 0.0005 ∧
    |(8.1 : ℝ) - (1.1 ^ 2 * (-0.9) ^ 3 - 4 * 1.1 * (-0.9) + 5) - 0.02| < 0.005 :=
  ⟨by norm_num, meja (by norm_num) (by norm_num), meja (by norm_num) (by norm_num)⟩

/-- Odgovor primera 1.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p1-odgovor
besedilo: »$f_x = 2$, $f_y = -1$, $f_{xx} = -2$, $f_{yy} = -6$, $f_{xy} = f_{yx} = 2$; tangentna ravnina je $z = 2x - y + 5$« -/
theorem p1_odgovor : HasDerivAt (fun x : ℝ => x ^ 2 * (-1) ^ 3 - 4 * x * (-1) + 5) 2 1 ∧ HasDerivAt (fun y : ℝ => 1 ^ 2 * y ^ 3 - 4 * 1 * y + 5) (-1) (-1) ∧
    HasDerivAt (fun x : ℝ => 2 * x * (-1) ^ 3 - 4 * (-1)) (-2) 1 ∧ HasDerivAt (fun y : ℝ => 3 * 1 ^ 2 * y ^ 2 - 4 * 1) (-6) (-1) ∧
    HasDerivAt (fun y : ℝ => 2 * 1 * y ^ 3 - 4 * y) 2 (-1) ∧ HasDerivAt (fun x : ℝ => 3 * x ^ 2 * (-1) ^ 2 - 4 * x) 2 1 ∧
    ∀ x y : ℝ, (1 : ℝ) ^ 2 * (-1) ^ 3 - 4 * 1 * (-1) + 5 + 2 * (x - 1) + -1 * (y - -1) = 2 * x - y + 5 :=
  ⟨(p1_korak1 1 (-1)).1.congr_deriv (by norm_num), (p1_korak1 1 (-1)).2.congr_deriv (by norm_num), (p1_korak3 1 (-1)).1.congr_deriv (by norm_num),
    (p1_korak3 1 (-1)).2.1.congr_deriv (by norm_num), (p1_korak3 1 (-1)).2.2.1.congr_deriv (by norm_num), (p1_korak3 1 (-1)).2.2.2.1.congr_deriv (by norm_num),
    fun x y => by ring⟩

/-! ## Primer 2: T = 100 − x² − 2y² -/

/-- √68 med 8,246 in 8,2463.
pomozno -/
theorem k68 : 8.246 < √68 ∧ √68 < 8.2463 := ⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Gradient temperature.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-korak1
besedilo: »$T_x = -2x$, $T_y = -4y$, zato $\nabla T(1, 2) = (-2, -8)$, v $^\circ\mathrm{C/cm}$.« -/
theorem p2_korak1 (x y : ℝ) : HasDerivAt (fun x => 100 - x ^ 2 - 2 * y ^ 2) (-2 * x) x ∧ HasDerivAt (fun y => 100 - x ^ 2 - 2 * y ^ 2) (-4 * y) y ∧
    (-2 : ℝ) * 1 = -2 ∧ (-4 : ℝ) * 2 = -8 :=
  ⟨pol 0 (-1) 0 (100 - 2 * y ^ 2) (fun x => by ring) (by ring), pol 0 (-2) 0 (100 - x ^ 2) (fun x => by ring) (by ring), by norm_num, by norm_num⟩

/-- Enotski vektor.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-korak2
besedilo: »enotski vektor $(-2, -8)/\sqrt{68} \approx (-0{,}24;\,-0{,}97)$« -/
theorem p2_korak2 : |-2 / √68 - -0.24| < 0.005 ∧ |-8 / √68 - -0.97| < 0.005 ∧ (-2 / √68) ^ 2 + (-8 / √68) ^ 2 = 1 := by
  obtain ⟨a, b⟩ := k68
  have h0 : 0 < √68 := by linarith
  refine ⟨meja ?_ ?_, meja ?_ ?_, ?_⟩
  · rw [lt_div_iff₀ h0]; linarith
  · rw [div_lt_iff₀ h0]; linarith
  · rw [lt_div_iff₀ h0]; linarith
  · rw [div_lt_iff₀ h0]; linarith
  · rw [div_pow, div_pow, sq_sqrt (by norm_num)]; norm_num

/-- |∇T| ≈ 8,25.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-korak3
besedilo: »Hitrost spreminjanja v tej smeri: $|\nabla T| = \sqrt{4 + 64} = \sqrt{68} \approx 8{,}25\,^\circ\mathrm{C/cm}$.« -/
theorem p2_korak3 : √((-2) ^ 2 + (-8) ^ 2) = √(4 + 64) ∧ √(4 + 64) = √68 ∧ |√68 - 8.25| < 0.005 := by
  refine ⟨by norm_num, by norm_num, meja (by linarith [k68.1]) (by linarith [k68.2])⟩

/-- Smerni odvod v smeri (3, 4).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-korak4
besedilo: »Smer $(3, 4)$ ima dolžino $5$, enotski vektor $\vec{u} = (0{,}6;\,0{,}8)$. Smerni odvod: $\nabla T \cdot \vec{u} = -2 \cdot 0{,}6 - 8 \cdot 0{,}8 = -7{,}6\,^\circ\mathrm{C/cm}$.« -/
theorem p2_korak4 : √(3 ^ 2 + 4 ^ 2) = 5 ∧ (3 : ℝ) / 5 = 0.6 ∧ (4 : ℝ) / 5 = 0.8 ∧ (-2 : ℝ) * 0.6 - 8 * 0.8 = -7.6 ∧
    HasDerivAt (fun t : ℝ => 100 - (1 + t * 0.6) ^ 2 - 2 * (2 + t * 0.8) ^ 2) (-7.6) 0 := by
  refine ⟨by rw [show (3 : ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 by norm_num]; exact sqrt_sq (by norm_num), by norm_num, by norm_num, by norm_num, ?_⟩
  exact pol 0 (-1.64) (-7.6) 91 (fun t => by ring) (by norm_num)

/-- Smer, pravokotna na gradient.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-korak5
besedilo: »Temperatura se ne spreminja v smeri, pravokotni na gradient, na primer $(8, -2)$ oziroma $(4, -1)$: $(-2) \cdot 4 + (-8) \cdot (-1) = 0$ ✓.« -/
theorem p2_korak5 : (-2 : ℝ) * 4 + (-8) * (-1) = 0 ∧ (-2 : ℝ) * 8 + (-8) * (-2) = 0 := by norm_num

/-- Odgovor primera 2.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p2-odgovor
besedilo: »najhitreje se segreva v smeri $(-2, -8)$, s hitrostjo okoli $8{,}2\,^\circ\mathrm{C}$ na centimeter« -/
theorem p2_odgovor : (∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → -2 * u + -8 * v ≤ √((-2) ^ 2 + (-8) ^ 2) ∧
      (-2 * u + -8 * v = √((-2) ^ 2 + (-8) ^ 2) ↔ u = -2 / √((-2) ^ 2 + (-8) ^ 2) ∧ v = -8 / √((-2) ^ 2 + (-8) ^ 2))) ∧ |√((-2) ^ 2 + (-8) ^ 2) - 8.2| < 0.05 := by
  refine ⟨fun u v hu => najhitrejse_narascanje (by simp) hu, ?_⟩
  rw [p2_korak3.1, p2_korak3.2.1]; exact meja (by linarith [k68.1]) (by linarith [k68.2])

example := p2_odgovor.1 1 0 (by norm_num)

/-! ## Primer 3: p = nRT/V -/

/-- Parcialna odvoda tlaka.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-formula
besedilo: »\dfrac{\partial p}{\partial T} = \dfrac{nR}{V}$, $\dfrac{\partial p}{\partial V} = -\dfrac{nRT}{V^2}« -/
theorem p3_formula (n R T : ℝ) {V : ℝ} (hV : V ≠ 0) : HasDerivAt (fun T => n * R * T / V) (n * R / V) T ∧ HasDerivAt (fun V => n * R * T / V) (-(n * R * T / V ^ 2)) V :=
  ⟨pol 0 0 (n * R / V) 0 (fun x => by ring) (by ring), (((hasDerivAt_inv hV).const_mul (n * R * T)).congr_deriv (by ring)).congr_of_eventuallyEq
    (Eventually.of_forall fun x => div_eq_mul_inv _ _)⟩

example := p3_formula 1 1 1 (V := 1) one_ne_zero

/-- Tlak.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak1
besedilo: »Tlak: $p = 1{,}00 \cdot 8{,}314 \cdot 300/0{,}0250\,\mathrm{Pa} \approx 9{,}98 \cdot 10^4\,\mathrm{Pa}$.« -/
theorem p3_korak1 : |(1.00 : ℝ) * 8.314 * 300 / 0.0250 - 9.98 * 10 ^ 4| < 50 := by rw [abs_lt]; norm_num

/-- ∂p/∂T.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak2
besedilo: »$\partial p/\partial T = nR/V = 8{,}314/0{,}0250\,\mathrm{Pa/K} \approx 333\,\mathrm{Pa/K}$« -/
theorem p3_korak2 : |(8.314 : ℝ) / 0.0250 - 333| < 0.5 := by rw [abs_lt]; norm_num

/-- ∂p/∂V.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak3
besedilo: »$\partial p/\partial V = -nRT/V^2 = -8{,}314 \cdot 300/0{,}0250^2\,\mathrm{Pa/m^3} \approx -3{,}99 \cdot 10^6\,\mathrm{Pa/m^3}$: pri stalni temperaturi tlak z večanjem prostornine pada.« -/
theorem p3_korak3 : |-(8.314 : ℝ) * 300 / 0.0250 ^ 2 - -3.99 * 10 ^ 6| < 5000 ∧ -(8.314 : ℝ) * 300 / 0.0250 ^ 2 < 0 := by rw [abs_lt]; norm_num

/-- Hitrost spreminjanja tlaka.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak4
besedilo: »Verižno pravilo: $\dot{p} = 332{,}6 \cdot 2{,}0 + (-3{,}99 \cdot 10^6) \cdot 1{,}0 \cdot 10^{-4}\,\mathrm{Pa/s} \approx 665 - 399\,\mathrm{Pa/s} = 266\,\mathrm{Pa/s}$.« -/
theorem p3_korak4 : |(332.6 : ℝ) * 2.0 - 665| < 0.5 ∧ (-3.99 * 10 ^ 6 : ℝ) * (1.0 * 10 ^ (-4 : ℤ)) = -399 ∧ (665 : ℝ) - 399 = 266 ∧
    |(8.314 : ℝ) / 0.0250 * 2.0 + -8.314 * 300 / 0.0250 ^ 2 * (1.0 * 10 ^ (-4 : ℤ)) - 266| < 0.5 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩

/-- Logaritemski odvod.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak5
besedilo: »Preizkus z logaritemskim odvodom: $\dot{p}/p = \dot{T}/T - \dot{V}/V = 2{,}0/300 - 10^{-4}/0{,}0250 = 0{,}00667 - 0{,}00400 = 0{,}00267\,\mathrm{s^{-1}}$, in $0{,}00267 \cdot 9{,}98 \cdot 10^4 \approx 266\,\mathrm{Pa/s}$ ✓.« -/
theorem p3_korak5 {n R T V T' V' : ℝ} (hn : n ≠ 0) (hR : R ≠ 0) (hT : T ≠ 0) (hV : V ≠ 0) :
    (n * R / V * T' + -(n * R * T / V ^ 2) * V') / (n * R * T / V) = T' / T - V' / V ∧
    |(2.0 : ℝ) / 300 - 0.00667| < 0.000005 ∧ (10 : ℝ) ^ (-4 : ℤ) / 0.0250 = 0.00400 ∧ (0.00667 : ℝ) - 0.00400 = 0.00267 ∧ |(0.00267 : ℝ) * (9.98 * 10 ^ 4) - 266| < 0.5 := by
  refine ⟨by field_simp; ring, by rw [abs_lt]; norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩

example := p3_korak5 (n := 1) (R := 1) (T := 1) (V := 1) (T' := 1) (V' := 1) one_ne_zero one_ne_zero one_ne_zero one_ne_zero

/-- Obratno vprašanje.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak6
besedilo: »Obratno vprašanje: postavimo $\dot{p} = \frac{\partial p}{\partial T}\dot{T} + \frac{\partial p}{\partial V}\dot{V}^* = 0$ in izrazimo $\dot{V}^* = -\frac{\partial p/\partial T}{\partial p/\partial V}\,\dot{T} = \frac{nR/V}{nRT/V^2}\,\dot{T} = \frac{V}{T}\,\dot{T}$.« -/
theorem p3_korak6 {n R T V T' W : ℝ} (hn : n ≠ 0) (hR : R ≠ 0) (hT : T ≠ 0) (hV : V ≠ 0) :
    (n * R / V * T' + -(n * R * T / V ^ 2) * W = 0 ↔ W = V / T * T') ∧ -(n * R / V / -(n * R * T / V ^ 2)) * T' = n * R / V / (n * R * T / V ^ 2) * T' ∧
    n * R / V / (n * R * T / V ^ 2) * T' = V / T * T' := by
  have e : n * R / V * T' + -(n * R * T / V ^ 2) * W = n * R * T / V ^ 2 * (V / T * T' - W) := by field_simp; ring
  refine ⟨?_, by rw [div_neg, neg_neg], by field_simp⟩
  rw [e, mul_eq_zero, sub_eq_zero]
  exact ⟨fun h => (h.resolve_left (by positivity)).symm, fun h => Or.inr h.symm⟩

example := p3_korak6 (n := 1) (R := 1) (T := 1) (V := 1) (T' := 1) (W := 1) one_ne_zero one_ne_zero one_ne_zero one_ne_zero

/-- Številska vrednost.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-korak7
besedilo: »Številsko: $\dot{V}^* = \frac{0{,}0250}{300} \cdot 2{,}0\,\mathrm{m^3/s} \approx 1{,}67 \cdot 10^{-4}\,\mathrm{m^3/s}$. Enako da logaritemski odvod: $\frac{\dot{T}}{T} - \frac{\dot{V}^*}{V} = 0$.« -/
theorem p3_korak7 : |(0.0250 : ℝ) / 300 * 2.0 - 1.67 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ (2.0 : ℝ) / 300 - 0.0250 / 300 * 2.0 / 0.0250 = 0 := by
  rw [abs_lt]; norm_num

/-- Odgovor primera 3.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#p3-odgovor
besedilo: »tlak je okoli $99{,}8\,\mathrm{kPa}$, $\partial p/\partial T \approx 333\,\mathrm{Pa/K}$, $\partial p/\partial V \approx -3{,}99 \cdot 10^6\,\mathrm{Pa/m^3}$; tlak v tem trenutku narašča s hitrostjo okoli $266\,\mathrm{Pa/s}$« -/
theorem p3_odgovor : |(1.00 : ℝ) * 8.314 * 300 / 0.0250 / 1000 - 99.8| < 0.05 ∧ |(8.314 : ℝ) / 0.0250 - 333| < 0.5 ∧
    |-(8.314 : ℝ) * 300 / 0.0250 ^ 2 - -3.99 * 10 ^ 6| < 5000 ∧ |(8.314 : ℝ) / 0.0250 * 2.0 + -8.314 * 300 / 0.0250 ^ 2 * (1.0 * 10 ^ (-4 : ℤ)) - 266| < 0.5 :=
  ⟨by rw [abs_lt]; norm_num, p3_korak2, p3_korak3.1, p3_korak4.2.2.2⟩

/-! ## Pogoste napake in povzetek -/

/-- ∂(x²y³)/∂x = 2xy³.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#napaka-konstanta
besedilo: »Pri $\partial(x^2y^3)/\partial x$ je $y^3$ konstanten faktor: rezultat je $2xy^3$« -/
theorem napaka_konstanta (x y : ℝ) : HasDerivAt (fun x => x ^ 2 * y ^ 3) (2 * x * y ^ 3) x ∧ HasDerivAt (fun y => x ^ 2 * y ^ 3) (3 * x ^ 2 * y ^ 2) y :=
  ⟨pol 0 (y ^ 3) 0 0 (fun x => by ring) (by ring), pol (x ^ 2) 0 0 0 (fun x => by ring) (by ring)⟩

/-- Z neenotskim vektorjem −38 namesto −7,6.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#napaka-enotski
besedilo: »Z vektorjem $(3, 4)$ namesto $(0{,}6;\,0{,}8)$ bi v Primeru 2 dobil $-38$ namesto $-7{,}6$.« -/
theorem napaka_enotski : (-2 : ℝ) * 3 + -8 * 4 = -38 ∧ (-2 : ℝ) * 0.6 + -8 * 0.8 = -7.6 := by norm_num

/-- Povzetek: Schwarzev izrek.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#povzetek-schwarz
besedilo: »Schwarz: pri zveznih mešanih odvodih je $f_{xy} = f_{yx}$.« -/
theorem povzetek_schwarz {f fx fy fxy fyx : ℝ × ℝ → ℝ} (h1 : ∀ p : ℝ × ℝ, HasDerivAt (fun x => f (x, p.2)) (fx p) p.1)
    (h2 : ∀ p : ℝ × ℝ, HasDerivAt (fun y => fx (p.1, y)) (fxy p) p.2) (h3 : ∀ p : ℝ × ℝ, HasDerivAt (fun y => f (p.1, y)) (fy p) p.2)
    (h4 : ∀ p : ℝ × ℝ, HasDerivAt (fun x => fy (x, p.2)) (fyx p) p.1) (c1 : Continuous fxy) (c2 : Continuous fyx) : fxy = fyx :=
  funext fun p => schwarz (a := p.1) (b := p.2) (Eventually.of_forall h1) (Eventually.of_forall h2) (Eventually.of_forall h3) (Eventually.of_forall h4)
    c1.continuousAt c2.continuousAt

example := povzetek_schwarz (f := fun _ => 0) (fx := fun _ => 0) (fy := fun _ => 0) (fxy := fun _ => 0) (fyx := fun _ => 0)
  (fun _ => hasDerivAt_const _ _) (fun _ => hasDerivAt_const _ _) (fun _ => hasDerivAt_const _ _) (fun _ => hasDerivAt_const _ _) continuous_const continuous_const

/-- Povzetek: verižno pravilo in implicitni odvod.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#povzetek-verizno
besedilo: »Verižno pravilo: $\dfrac{\mathrm{d}z}{\mathrm{d}t} = f_x\dot{x} + f_y\dot{y}$; implicitno $y' = -F_x/F_y$.« -/
theorem povzetek_verizno {f : ℝ × ℝ → ℝ} {A B t x' y' : ℝ} {x y : ℝ → ℝ} (hf : Dif f (x t) (y t) A B) (hx : HasDerivAt x x' t) (hy : HasDerivAt y y' t) :
    HasDerivAt (fun t => f (x t, y t)) (A * x' + B * y') t ∧ ((∀ s, x s = s) → (∀ s, f (s, y s) = 0) → B ≠ 0 → y' = -(A / B)) := by
  refine ⟨ver hf hx hy, fun hs h0 hB => ?_⟩
  rw [hs] at hf
  exact (implicitno hf hy (Eventually.of_forall h0) hB).2

example := (povzetek_verizno (x := fun t => t) (y := fun _ => 0) (t := 0) (dif_y 0 0) (hasDerivAt_id' _) (hasDerivAt_const _ _)).2 (fun _ => rfl) (fun _ => rfl) one_ne_zero

/-! ## Naloga 1: f = x²y − y³ + axy -/

/-- Parcialna odvoda.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak1
besedilo: »$f_x = 2xy + ay$, $f_y = x^2 - 3y^2 + ax$; v $(1, 1)$ je $f_x = 2 + a$, $f_y = a - 2$.« -/
theorem n1_korak1 (a x y : ℝ) : HasDerivAt (fun x => x ^ 2 * y - y ^ 3 + a * x * y) (2 * x * y + a * y) x ∧
    HasDerivAt (fun y => x ^ 2 * y - y ^ 3 + a * x * y) (x ^ 2 - 3 * y ^ 2 + a * x) y ∧ 2 * 1 * 1 + a * 1 = 2 + a ∧ 1 ^ 2 - 3 * 1 ^ 2 + a * 1 = a - 2 :=
  ⟨pol 0 y (a * y) (-y ^ 3) (fun x => by ring) (by ring), pol (-1) 0 (x ^ 2 + a * x) 0 (fun x => by ring) (by ring), by ring, by ring⟩

/-- f je diferenciabilna v (1, 1), enotski vektor (0,6; 0,8).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak2
besedilo: »$f$ je polinom, zato ima zvezne parcialne odvode in je diferenciabilna; smemo uporabiti $\frac{\partial f}{\partial\vec{u}} = \nabla f \cdot \vec{u}$ z enotskim $\vec{u} = \frac{(3, 4)}{5} = (0{,}6;\ 0{,}8)$.« -/
theorem n1_korak2 (a : ℝ) : Dif (fun p => p.1 ^ 2 * p.2 - p.2 ^ 3 + a * p.1 * p.2) 1 1 (2 + a) (a - 2) ∧ (3 : ℝ) / 5 = 0.6 ∧ (4 : ℝ) / 5 = 0.8 ∧ (0.6 : ℝ) ^ 2 + 0.8 ^ 2 = 1 ∧
    HasDerivAt (fun t => (1 + t * 0.6) ^ 2 * (1 + t * 0.8) - (1 + t * 0.8) ^ 3 + a * (1 + t * 0.6) * (1 + t * 0.8)) ((2 + a) * 0.6 + (a - 2) * 0.8) 0 := by
  have h : Dif (fun p => p.1 ^ 2 * p.2 - p.2 ^ 3 + a * p.1 * p.2) 1 1 (2 + a) (a - 2) := by
    have := zad (f := fun p => p.1 ^ 2 * p.2 - p.2 ^ 3 + a * p.1 * p.2) (fx := fun p => 2 * p.1 * p.2 + a * p.2) (fy := fun p => p.1 ^ 2 - 3 * p.2 ^ 2 + a * p.1)
      (a := 1) (b := 1) (Eventually.of_forall fun p => (n1_korak1 a p.1 p.2).1) (Eventually.of_forall fun p => (n1_korak1 a p.1 p.2).2.1) (by fun_prop) (by fun_prop)
    dsimp only at this
    rwa [(n1_korak1 a 1 1).2.2.1, (n1_korak1 a 1 1).2.2.2] at this
  exact ⟨h, by norm_num, by norm_num, by norm_num, (smerni_dokaz h (by norm_num)).2.1⟩

/-- a = 1.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak3
besedilo: »$\nabla f \cdot \vec{u} = 0{,}6(2 + a) + 0{,}8(a - 2) = 1{,}4a - 0{,}4$. Iz $1{,}4a - 0{,}4 = 1$ sledi $a = 1$.« -/
theorem n1_korak3 (a : ℝ) : 0.6 * (2 + a) + 0.8 * (a - 2) = 1.4 * a - 0.4 ∧ (1.4 * a - 0.4 = 1 ↔ a = 1) := by
  refine ⟨by ring, fun h => ?_, fun h => ?_⟩ <;> norm_num at * <;> linarith

/-- Tangentna ravnina.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak4
besedilo: »Za $a = 1$: $f(1, 1) = 1 - 1 + 1 = 1$, $\nabla f(1, 1) = (3, -1)$. Tangentna ravnina: $z = 1 + 3(x - 1) - (y - 1)$, torej $z = 3x - y - 1$.« -/
theorem n1_korak4 : (1 : ℝ) - 1 + 1 = 1 ∧ (2 : ℝ) + 1 = 3 ∧ (1 : ℝ) - 2 = -1 ∧ ∀ x y : ℝ, 1 + 3 * (x - 1) - (y - 1) = 3 * x - y - 1 :=
  ⟨by norm_num, by norm_num, by norm_num, fun x y => by ring⟩

/-- √10 ≈ 3,16.
pomozno -/
theorem k10 : 3.162 < √10 ∧ √10 < 3.163 := ⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Najhitrejše padanje v smeri (−3, 1).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak5
besedilo: »Najhitreje pada v smeri $-\nabla f = (-3, 1)$, enotsko $\frac{(-3, 1)}{\sqrt{10}}$, s hitrostjo $|\nabla f| = \sqrt{10} \approx 3{,}16$ na enoto dolžine.« -/
theorem n1_korak5 : √(3 ^ 2 + (-1) ^ 2) = √10 ∧ |√10 - 3.16| < 0.005 ∧ ∀ u v : ℝ, u ^ 2 + v ^ 2 = 1 → -√10 ≤ 3 * u + -1 * v ∧
    (3 * u + -1 * v = -√10 ↔ u = -3 / √10 ∧ v = 1 / √10) := by
  have e : (3 : ℝ) ^ 2 + (-1) ^ 2 = 10 := by norm_num
  refine ⟨by rw [e], meja (by linarith [k10.1]) (by linarith [k10.2]), fun u v hu => ?_⟩
  have := najhitreje_pada (A := 3) (B := -1) (by simp) hu
  rwa [e, neg_neg] at this

example := n1_korak5.2.2 1 0 (by norm_num)

/-- Nivojnica je blizu x = 1 graf odvedljive funkcije y(x) z y(1) = 1 in y'(1) = 3; to velja za vsako tako odvedljivo funkcijo.
pomozno -/
theorem n1_obstoj : ∃ y : ℝ → ℝ, y 1 = 1 ∧ HasDerivAt y 3 1 ∧ ∀ᶠ x in 𝓝 1, x ^ 2 * y x - y x ^ 3 + 1 * x * y x - 1 = 0 := by
  set X : ℝ → ℝ := fun y => (-1 + √(1 + 4 * ((1 + y ^ 3) / y))) / 2 with hXd
  have hs : √(1 + 4 * ((1 + (1 : ℝ) ^ 3) / 1)) = 3 := by
    rw [show (1 : ℝ) + 4 * ((1 + 1 ^ 3) / 1) = 3 ^ 2 by norm_num]; exact sqrt_sq (by norm_num)
  have X1 : X 1 = 1 := by simp only [hXd, hs]; norm_num
  have a : HasStrictDerivAt (fun y : ℝ => 1 + 4 * ((1 + y ^ 3) / y)) 4 1 :=
    ((((hasStrictDerivAt_pow 3 (1 : ℝ)).const_add 1).div (hasStrictDerivAt_id 1) one_ne_zero).const_mul 4).const_add 1 |>.congr_deriv (by norm_num)
  have hX : HasStrictDerivAt X (1 / 3) 1 := (((a.sqrt (by norm_num)).const_add (-1)).div_const 2).congr_deriv (by rw [hs]; norm_num)
  have h3 : (1 / 3 : ℝ) ≠ 0 := by norm_num
  have H := hX.hasStrictFDerivAt_equiv h3
  have hy := hX.to_localInverse h3
  have e1 := H.eventually_right_inverse
  have e0 := H.localInverse_apply_image
  rw [X1] at hy e1 e0
  change ∀ᶠ x in 𝓝 1, X (hX.localInverse X (1 / 3) 1 h3 x) = x at e1
  change hX.localInverse X (1 / 3) 1 h3 1 = 1 at e0
  generalize hX.localInverse X (1 / 3) 1 h3 = y at *
  refine ⟨y, e0, hy.hasDerivAt.congr_deriv (by norm_num), ?_⟩
  have hp : ∀ᶠ x in 𝓝 1, 0 < y x := hy.hasDerivAt.continuousAt.eventually (lt_mem_nhds (by rw [e0]; exact one_pos))
  filter_upwards [e1, hp] with x h1 h2
  have h4 : √(1 + 4 * ((1 + y x ^ 3) / y x)) = 2 * x + 1 := by simp only [hXd] at h1; linarith
  have h5 := sq_sqrt (show 0 ≤ 1 + 4 * ((1 + y x ^ 3) / y x) by positivity)
  rw [h4] at h5
  have h6 : (1 + y x ^ 3) / y x = x ^ 2 + x := by linarith
  rw [div_eq_iff h2.ne'] at h6
  linarith

/-- Odvod implicitne funkcije: na nivojnici je y'(1) = 3.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak6
besedilo: »Nivojnica: $F(x, y) = f(x, y) - 1 = 0$ z $F(1, 1) = 0$ in $F_y(1, 1) = -1 \neq 0$, zato je blizu $x = 1$ podana z odvedljivo funkcijo $y(x)$ in $y'(1) = -\frac{F_x}{F_y} = -\frac{3}{-1} = 3$.« -/
theorem n1_korak6 : (1 : ℝ) ^ 2 * 1 - 1 ^ 3 + 1 * 1 * 1 - 1 = 0 ∧ HasDerivAt (fun y : ℝ => 1 ^ 2 * y - y ^ 3 + 1 * 1 * y - 1) (-1) 1 ∧ (-1 : ℝ) ≠ 0 ∧
    (∃ y : ℝ → ℝ, y 1 = 1 ∧ HasDerivAt y 3 1 ∧ ∀ᶠ x in 𝓝 1, x ^ 2 * y x - y x ^ 3 + 1 * x * y x - 1 = 0) ∧ -(3 / -1 : ℝ) = 3 ∧
    ∀ (y : ℝ → ℝ) (y' : ℝ), y 1 = 1 → HasDerivAt y y' 1 → (∀ᶠ x in 𝓝 1, x ^ 2 * y x - y x ^ 3 + 1 * x * y x - 1 = 0) → y' = -(3 / -1) := by
  refine ⟨by norm_num, pol (-1) 0 2 (-1) (fun x => by ring) (by norm_num), by norm_num, n1_obstoj, by norm_num, fun y y' h1 hy h => ?_⟩
  have hF : Dif (fun p => p.1 ^ 2 * p.2 - p.2 ^ 3 + 1 * p.1 * p.2 - 1) 1 (y 1) 3 (-1) := by
    have := (n1_korak2 1).1
    unfold Dif at this ⊢
    rw [h1]; norm_num at this ⊢; exact this
  exact (implicitno hF hy h (by norm_num)).2

example := n1_korak6.2.2.2.2.2 _ _ n1_obstoj.choose_spec.1 n1_obstoj.choose_spec.2.1 n1_obstoj.choose_spec.2.2

/-- Tangenta na nivojnico.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n1-korak7
besedilo: »Tangenta na nivojnico: $y = 1 + 3(x - 1) = 3x - 2$. Preizkus: smerni vektor $(1, 3)$ je pravokoten na gradient, $(1, 3) \cdot (3, -1) = 0$ ✓.« -/
theorem n1_korak7 : (∀ x : ℝ, 1 + 3 * (x - 1) = 3 * x - 2) ∧ (1 : ℝ) * 3 + 3 * (-1) = 0 := ⟨fun x => by ring, by norm_num⟩

/-! ## Naloga 2: protiprimer x²y/(x⁴ + y²) -/

/-- Naloga 2, definicija.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-korak1
besedilo: »$g(a + h, b + k) = g(a, b) + Ah + Bk + E(h, k)$ in $\frac{E(h, k)}{\sqrt{h^2 + k^2}} \to 0$, ko $(h, k) \to (0, 0)$.« -/
theorem n2_korak1 (g : ℝ × ℝ → ℝ) (a b A B : ℝ) : Dif g a b A B ↔ ∃ E : ℝ × ℝ → ℝ, (∀ h k : ℝ, g (a + h, b + k) = g (a, b) + A * h + B * k + E (h, k)) ∧
    Tendsto (fun v : ℝ × ℝ => E v / √(v.1 ^ 2 + v.2 ^ 2)) (𝓝 0) (𝓝 0) := by
  rw [definicija]
  constructor
  · intro h
    exact ⟨fun v => g (a + v.1, b + v.2) - (g (a, b) + A * v.1 + B * v.2), fun h k => by ring, h⟩
  · rintro ⟨E, hE, h⟩
    exact h.congr fun v => by rw [hE v.1 v.2]; ring

/-- Naloga 2, zveznost.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-korak2
besedilo: »Zveznost: ker $\frac{E}{\sqrt{h^2 + k^2}} \to 0$ in $\sqrt{h^2 + k^2} \to 0$, gre $E \to 0$; tudi $Ah + Bk \to 0$, zato $g(a + h, b + k) \to g(a, b)$.« -/
theorem n2_korak2 {g E : ℝ × ℝ → ℝ} {a b A B : ℝ} (hE : ∀ h k : ℝ, g (a + h, b + k) = g (a, b) + A * h + B * k + E (h, k))
    (h : Tendsto (fun v : ℝ × ℝ => E v / √(v.1 ^ 2 + v.2 ^ 2)) (𝓝 0) (𝓝 0)) : Tendsto (fun v : ℝ × ℝ => √(v.1 ^ 2 + v.2 ^ 2)) (𝓝 0) (𝓝 0) ∧
    Tendsto E (𝓝 0) (𝓝 0) ∧ Tendsto (fun v : ℝ × ℝ => A * v.1 + B * v.2) (𝓝 0) (𝓝 0) ∧ Tendsto (fun v : ℝ × ℝ => g (a + v.1, b + v.2)) (𝓝 0) (𝓝 (g (a, b))) := by
  have t1 : Tendsto (fun v : ℝ × ℝ => √(v.1 ^ 2 + v.2 ^ 2)) (𝓝 0) (𝓝 0) := by
    have c : Continuous fun v : ℝ × ℝ => √(v.1 ^ 2 + v.2 ^ 2) := by fun_prop
    simpa using c.tendsto 0
  have t3 : Tendsto (fun v : ℝ × ℝ => A * v.1 + B * v.2) (𝓝 0) (𝓝 0) := by
    have c : Continuous fun v : ℝ × ℝ => A * v.1 + B * v.2 := by fun_prop
    simpa using c.tendsto 0
  have t2 : Tendsto E (𝓝 0) (𝓝 0) := by
    have := h.mul t1
    rw [zero_mul] at this
    refine this.congr fun v => ?_
    by_cases hv : √(v.1 ^ 2 + v.2 ^ 2) = 0
    · have hv' := hv
      rw [sqrt_eq_zero (by positivity)] at hv
      have h1 : v.1 = 0 := by nlinarith [sq_nonneg v.1, sq_nonneg v.2]
      have h2 : v.2 = 0 := by nlinarith [sq_nonneg v.1, sq_nonneg v.2]
      have := hE 0 0
      rw [show v = (0, 0) from Prod.ext h1 h2]
      norm_num at this ⊢; exact this.symm
    · exact div_mul_cancel₀ _ hv
  refine ⟨t1, t2, t3, ?_⟩
  have := (t3.add t2).const_add (g (a, b))
  rw [add_zero, add_zero] at this
  exact this.congr fun v => by rw [hE v.1 v.2]; ring

example := n2_korak2 (g := fun _ => 0) (E := fun _ => 0) (a := 0) (b := 0) (A := 0) (B := 0) (fun _ _ => by ring) (by simp)

/-- Funkcija g; v (0, 0) je vrednost 0. -/
noncomputable def g (p : ℝ × ℝ) : ℝ := p.1 ^ 2 * p.2 / (p.1 ^ 4 + p.2 ^ 2)

/-- Funkcija xy/(x² + y²); v (0, 0) je vrednost 0. -/
noncomputable def g₂ (p : ℝ × ℝ) : ℝ := p.1 * p.2 / (p.1 ^ 2 + p.2 ^ 2)

/-- Funkcija, ki je vzdolž poti skozi 0 enaka 1/2, v 0 pa 0, ni zvezna.
pomozno -/
theorem ni_zvezna {F : ℝ × ℝ → ℝ} (c : ℝ → ℝ × ℝ) (hc : Continuous c) (h0 : c 0 = (0, 0)) (h : ∀ x ≠ 0, F (c x) = 1 / 2) (hF : F (0, 0) = 0) :
    ¬ ContinuousAt F (0, 0) := fun hn => by
  have h1 : Tendsto (fun x => F (c x)) (𝓝[≠] 0) (𝓝 0) := by
    have : Tendsto c (𝓝[≠] 0) (𝓝 (0, 0)) := h0 ▸ (hc.tendsto 0).mono_left nhdsWithin_le_nhds
    have k := (show Tendsto F (𝓝 (0, 0)) (𝓝 (F (0, 0))) from hn).comp this
    rw [hF] at k; exact k
  have h2 : Tendsto (fun x => F (c x)) (𝓝[≠] 0) (𝓝 (1 / 2)) :=
    tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with x hx using (h x hx).symm)
  exact absurd (tendsto_nhds_unique h1 h2) (by norm_num)

/-- Parcialna odvoda g v izhodišču.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-korak3
besedilo: »Parcialna odvoda: $g(h, 0) = 0$ in $g(0, k) = 0$ za $h, k \neq 0$, zato sta $g_x(0, 0) = \lim_{h \to 0}\frac{0 - 0}{h} = 0$ in $g_y(0, 0) = 0$. Oba obstajata.« -/
theorem n2_korak3 : g (0, 0) = 0 ∧ (∀ h, g (h, 0) = 0) ∧ (∀ k, g (0, k) = 0) ∧ HasDerivAt (fun x => g (x, 0)) 0 0 ∧ HasDerivAt (fun y => g (0, y)) 0 0 := by
  have a : ∀ h, g (h, 0) = 0 := fun h => by simp [g]
  have b : ∀ k, g (0, k) = 0 := fun k => by simp [g]
  exact ⟨a 0, a, b, by simp only [a]; exact hasDerivAt_const _ _, by simp only [b]; exact hasDerivAt_const _ _⟩

/-- Vzdolž y = x² je g = 1/2.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-korak4
besedilo: »Zveznost v izhodišču: vzdolž parabole $y = x^2$, $x \neq 0$, je $g(x, x^2) = \frac{x^4}{x^4 + x^4} = \frac{1}{2}$, kar ne gre proti $g(0, 0) = 0$. Funkcija v $(0, 0)$ ni zvezna.« -/
theorem n2_korak4 : (∀ x ≠ 0, g (x, x ^ 2) = x ^ 4 / (x ^ 4 + x ^ 4) ∧ x ^ 4 / (x ^ 4 + x ^ 4) = 1 / 2) ∧ ¬ ContinuousAt g (0, 0) := by
  have a : ∀ x : ℝ, x ≠ 0 → g (x, x ^ 2) = x ^ 4 / (x ^ 4 + x ^ 4) ∧ x ^ 4 / (x ^ 4 + x ^ 4) = 1 / 2 := fun x hx =>
    ⟨by simp only [g]; ring_nf, by field_simp; norm_num⟩
  exact ⟨a, ni_zvezna (fun x => (x, x ^ 2)) (by fun_prop) (by simp) (fun x hx => (a x hx).1.trans (a x hx).2) n2_korak3.1⟩

example := n2_korak4.1 1 one_ne_zero

/-- Parcialna odvoda g obstajata povsod.
pomozno -/
theorem g_parc (p : ℝ × ℝ) : DifferentiableAt ℝ (fun x => g (x, p.2)) p.1 ∧ DifferentiableAt ℝ (fun y => g (p.1, y)) p.2 := by
  constructor
  · by_cases h : p.2 = 0
    · rw [h, show (fun x => g (x, 0)) = fun _ => 0 from funext n2_korak3.2.1]; exact differentiableAt_const _
    · change DifferentiableAt ℝ (fun x => x ^ 2 * p.2 / (x ^ 4 + p.2 ^ 2)) p.1
      exact DifferentiableAt.div (by fun_prop) (by fun_prop) (by positivity)
  · by_cases h : p.1 = 0
    · rw [h, show (fun y => g (0, y)) = fun _ => 0 from funext n2_korak3.2.2.1]; exact differentiableAt_const _
    · change DifferentiableAt ℝ (fun y => p.1 ^ 2 * y / (p.1 ^ 4 + y ^ 2)) p.2
      exact DifferentiableAt.div (by fun_prop) (by fun_prop) (by positivity)

/-- g ni diferenciabilna; parcialna odvoda g_x in g_y v izhodišču nista oba zvezna.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-korak5
besedilo: »Po dokazanem izreku bi bila diferenciabilna funkcija zvezna, zato $g$ v $(0, 0)$ ni diferenciabilna. Posledično $g_x$ in $g_y$ v izhodišču ne moreta biti zvezna (sicer bi zadosten pogoj dal diferenciabilnost).« -/
theorem n2_korak5 : (∀ A B, ¬ Dif g 0 0 A B) ∧
    ¬ (ContinuousAt (fun p : ℝ × ℝ => deriv (fun x => g (x, p.2)) p.1) (0, 0) ∧ ContinuousAt (fun p : ℝ × ℝ => deriv (fun y => g (p.1, y)) p.2) (0, 0)) := by
  have a : ∀ A B, ¬ Dif g 0 0 A B := fun A B h => n2_korak4.2 (izrek_zveznost h).1
  exact ⟨a, fun h => a _ _ (zad (Eventually.of_forall fun p => (g_parc p).1.hasDerivAt) (Eventually.of_forall fun p => (g_parc p).2.hasDerivAt) h.1 h.2)⟩

/-- Odgovor naloge 2.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#n2-odgovor
besedilo: »Odgovor: $g_x(0, 0) = g_y(0, 0) = 0$ obstajata, $g$ pa v izhodišču ni niti zvezna niti diferenciabilna.« -/
theorem n2_odgovor : HasDerivAt (fun x => g (x, 0)) 0 0 ∧ HasDerivAt (fun y => g (0, y)) 0 0 ∧ ¬ ContinuousAt g (0, 0) ∧ ¬ ∃ A B, Dif g 0 0 A B :=
  ⟨n2_korak3.2.2.2.1, n2_korak3.2.2.2.2, n2_korak4.2, fun ⟨A, B, h⟩ => n2_korak5.1 A B h⟩

/-- Protiprimer xy/(x² + y²).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#protiprimer
besedilo: »Na obeh oseh je $f = 0$, zato je $f_x(0, 0) = \lim_{h \to 0}\frac{f(h, 0) - f(0, 0)}{h} = 0$ in prav tako $f_y(0, 0) = 0$. Vzdolž premice $y = x$ pa je $f(x, x) = 1/2$ za vsak $x \ne 0$, zato $f$ v izhodišču ni niti zvezna in ne more biti diferenciabilna.« -/
theorem protiprimer : (∀ h, g₂ (h, 0) = 0 ∧ g₂ (0, h) = 0) ∧ HasDerivAt (fun x => g₂ (x, 0)) 0 0 ∧ HasDerivAt (fun y => g₂ (0, y)) 0 0 ∧
    (∀ x ≠ 0, g₂ (x, x) = 1 / 2) ∧ ¬ ContinuousAt g₂ (0, 0) ∧ ∀ A B, ¬ Dif g₂ 0 0 A B := by
  have a : ∀ h, g₂ (h, 0) = 0 := fun h => by simp [g₂]
  have b : ∀ k, g₂ (0, k) = 0 := fun k => by simp [g₂]
  have c : ∀ x : ℝ, x ≠ 0 → g₂ (x, x) = 1 / 2 := fun x hx => by simp only [g₂]; field_simp; norm_num
  have d : ¬ ContinuousAt g₂ (0, 0) := ni_zvezna (fun x => (x, x)) (by fun_prop) (by simp) c (a 0)
  exact ⟨fun h => ⟨a h, b h⟩, by simp only [a]; exact hasDerivAt_const _ _, by simp only [b]; exact hasDerivAt_const _ _, c, d, fun A B h => d (izrek_zveznost h).1⟩

example := protiprimer.2.2.2.1 1 one_ne_zero

/-! ## Prostornina valja in gostota -/

/-- Relativna napaka gostote ρ = 6m/(πd³) v prvem približku (Δρ je |ρ_m|Δm + |ρ_d|Δd).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#gostota
besedilo: »$\rho = 6m/(\pi d^3)$. Po pravilu za relativne napake je v prvem približku $\frac{\Delta\rho}{\rho} \le \frac{\Delta m}{m} + 3\frac{\Delta d}{d}$« -/
theorem gostota {m d M D : ℝ} (hm : 0 < m) (hd : 0 < d) : HasDerivAt (fun m => 6 * m / (π * d ^ 3)) (6 / (π * d ^ 3)) m ∧
    HasDerivAt (fun d => 6 * m / (π * d ^ 3)) (-(18 * m / (π * d ^ 4))) d ∧
    (|6 / (π * d ^ 3)| * M + |-(18 * m / (π * d ^ 4))| * D) / (6 * m / (π * d ^ 3)) = M / m + 3 * (D / d) := by
  have hp := pi_pos
  refine ⟨pol 0 0 (6 / (π * d ^ 3)) 0 (fun x => by ring) (by ring), ?_, ?_⟩
  · refine ((hasDerivAt_const d (6 * m)).div ((hasDerivAt_pow 3 d).const_mul π) (by positivity)).congr_deriv ?_
    field_simp; norm_num; ring
  · rw [abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]
    field_simp; ring

example := gostota (m := 1) (d := 1) (M := 1) (D := 1) one_pos one_pos

/-- Prostornina.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak1
besedilo: »$V = \pi \cdot 4{,}00 \cdot 10{,}0\,\mathrm{cm^3} \approx 125{,}7\,\mathrm{cm^3}$.« -/
theorem kk_korak1 : π * 2.00 ^ 2 * 10.0 = π * 4.00 * 10.0 ∧ |π * 4.00 * 10.0 - 125.7| < 0.05 :=
  ⟨by norm_num, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩

/-- Parcialna odvoda.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak2
besedilo: »**Parcialna odvoda:** $\partial V/\partial r = 2\pi rh = 2\pi \cdot 2{,}00 \cdot 10{,}0\,\mathrm{cm^2} \approx 125{,}7\,\mathrm{cm^2}$, $\partial V/\partial h = \pi r^2 \approx 12{,}57\,\mathrm{cm^2}$.« -/
theorem kk_korak2 (r h : ℝ) : HasDerivAt (fun r => π * r ^ 2 * h) (2 * π * r * h) r ∧ HasDerivAt (fun h => π * r ^ 2 * h) (π * r ^ 2) h ∧
    |2 * π * 2.00 * 10.0 - 125.7| < 0.05 ∧ |π * 2.00 ^ 2 - 12.57| < 0.005 :=
  ⟨pol 0 (π * h) 0 0 (fun x => by ring) (by ring), pol 0 0 (π * r ^ 2) 0 (fun x => by ring) (by ring),
    meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), meja (by norm_num; linarith [pi_gt_d4]) (by norm_num; linarith [pi_lt_d4])⟩

/-- Prispevka napak.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak3
besedilo: »**Prispevka napak:** zaradi polmera $125{,}7 \cdot 0{,}02 \approx 2{,}51\,\mathrm{cm^3}$, zaradi višine $12{,}57 \cdot 0{,}1 \approx 1{,}26\,\mathrm{cm^3}$.« -/
theorem kk_korak3 : |(125.7 : ℝ) * 0.02 - 2.51| < 0.005 ∧ |(12.57 : ℝ) * 0.1 - 1.26| < 0.005 := by
  constructor <;> rw [abs_lt] <;> norm_num

/-- Največja napaka in delež.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak4
besedilo: »**Največja napaka:** $\Delta V \approx 2{,}51 + 1{,}26 = 3{,}77\,\mathrm{cm^3}$, kar je $3{,}0\,\%$ prostornine.« -/
theorem kk_korak4 : (2.51 : ℝ) + 1.26 = 3.77 ∧ (2 * π * 2.00 * 10.0 * 0.02 + π * 2.00 ^ 2 * 0.1) / (π * 2.00 ^ 2 * 10.0) = 0.03 := by
  refine ⟨by norm_num, ?_⟩
  rw [div_eq_iff (by have := pi_pos; positivity)]; norm_num; ring

/-- Relativni napaki.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak5
besedilo: »**Preizkus z relativnimi napakami:** $\frac{\Delta V}{V} = 2\frac{\Delta r}{r} + \frac{\Delta h}{h} = 2 \cdot 1\,\% + 1\,\% = 3\,\%$ ✓.« -/
theorem kk_korak5 : (0.02 : ℝ) / 2.00 = 0.01 ∧ (0.1 : ℝ) / 10.0 = 0.01 ∧ (2 : ℝ) * 0.01 + 0.01 = 0.03 := by norm_num

/-- Natančna vrednost pri robnih merah.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kk-korak6
besedilo: »Natančna vrednost pri $r = 2{,}02\,\mathrm{cm}$ in $h = 10{,}1\,\mathrm{cm}$ je $129{,}5\,\mathrm{cm^3}$, kar se z oceno $125{,}7 + 3{,}8$ dobro ujema.« -/
theorem kk_korak6 : |π * 2.02 ^ 2 * 10.1 - 129.5| < 0.05 ∧ (125.7 : ℝ) + 3.8 = 129.5 :=
  ⟨meja (by norm_num; linarith [pi_gt_d4]) (by norm_num; linarith [pi_lt_d4]), by norm_num⟩

/-- Cauchy-Schwarzeva neenakost za smerni odvod.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#cauchy-schwarz
besedilo: »Največja vrednost smernega odvoda je torej $|\nabla f|$ in jo dosežemo pri $\vec{u} = \nabla f/|\nabla f|$.« -/
theorem cauchy_schwarz {A B : ℝ} (h : (A, B) ≠ (0, 0)) : IsGreatest {s | ∃ u v : ℝ, u ^ 2 + v ^ 2 = 1 ∧ s = A * u + B * v} √(A ^ 2 + B ^ 2) ∧
    A * (A / √(A ^ 2 + B ^ 2)) + B * (B / √(A ^ 2 + B ^ 2)) = √(A ^ 2 + B ^ 2) := by
  obtain ⟨-, h1, h2⟩ := najv h
  have e := (h2 _ _ h1).2.2.1.2 ⟨rfl, rfl⟩
  refine ⟨⟨⟨_, _, h1, e.symm⟩, ?_⟩, e⟩
  rintro s ⟨u, v, hu, rfl⟩
  exact (h2 u v hu).2.1

example := cauchy_schwarz (A := 1) (B := 0) (by simp)

/-! ## Preveri se -/

/-- ∂(x²y)/∂x = 2xy, po y je x².
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kviz1
besedilo: »Pri odvajanju po $x$ je $y$ konstanta: $\partial(x^2y)/\partial x = 2x \cdot y$. $x^2$ je odvod po $y$.« -/
theorem kviz1 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 * y) (2 * x * y) x ∧ HasDerivAt (fun y => x ^ 2 * y) (x ^ 2) y :=
  ⟨pol 0 y 0 0 (fun x => by ring) (by ring), pol 0 0 (x ^ 2) 0 (fun x => by ring) (by ring)⟩

/-- Gradient x² + 3xy v (1, 2).
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kviz2
besedilo: »$f_x = 2x + 3y = 2 + 6 = 8$, $f_y = 3x = 3$.« -/
theorem kviz2 (x y : ℝ) : HasDerivAt (fun x => x ^ 2 + 3 * x * y) (2 * x + 3 * y) x ∧ HasDerivAt (fun y => x ^ 2 + 3 * x * y) (3 * x) y ∧
    (2 : ℝ) * 1 + 3 * 2 = 2 + 6 ∧ (2 : ℝ) + 6 = 8 ∧ (3 : ℝ) * 1 = 3 :=
  ⟨pol 0 1 (3 * y) 0 (fun x => by ring) (by ring), pol 0 0 (3 * x) (x ^ 2) (fun x => by ring) (by ring), by norm_num, by norm_num, by norm_num⟩

/-- Pri |∇f| = 5 je smerni odvod največ 5.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kviz3
besedilo: »smerni odvod je $|\nabla f|\cos\varphi \le 5$.« -/
theorem kviz3 {A B : ℝ} (h : √(A ^ 2 + B ^ 2) = 5) {u v : ℝ} (hu : u ^ 2 + v ^ 2 = 1) : A * u + B * v ≤ 5 := h ▸ (abs_le.1 (csb A B u v hu)).2

example := kviz3 (A := 3) (B := 4) (by rw [show (3 : ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 by norm_num]; exact sqrt_sq (by norm_num)) (u := 1) (v := 0) (by norm_num)

/-- z = cos²t + sin²t = 1.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kviz4-konstanta
besedilo: »$z = \cos^2 t + \sin^2 t = 1$ je konstanta.« -/
theorem kviz4_konstanta (t : ℝ) : cos t ^ 2 + sin t ^ 2 = 1 := cos_sq_add_sin_sq t

/-- ż = 0.
trditev: UNI-ULFKKT-MAT/parcialni-odvodi#kviz4
besedilo: »$\dot{z} = 2x\dot{x} + 2y\dot{y} = -2\cos t\sin t + 2\sin t\cos t = 0$. Točka se giblje po krožnici, ki je nivojnica funkcije $z$.« -/
theorem kviz4 (t : ℝ) : HasDerivAt (fun t => cos t ^ 2 + sin t ^ 2) (2 * cos t * -sin t + 2 * sin t * cos t) t ∧
    2 * cos t * -sin t + 2 * sin t * cos t = -2 * cos t * sin t + 2 * sin t * cos t ∧ -2 * cos t * sin t + 2 * sin t * cos t = 0 :=
  ⟨(((hasDerivAt_cos t).pow 2).add ((hasDerivAt_sin t).pow 2)).congr_deriv (by push_cast; ring), by ring, by ring⟩

end Evklid.Lekcije.UNI_ULFKKT_MAT.ParcialniOdvodi
