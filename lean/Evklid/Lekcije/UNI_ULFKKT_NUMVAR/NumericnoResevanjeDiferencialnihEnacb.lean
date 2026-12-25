/-
vir: content/lessons/UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb.md
sha256: 736fe8a06cfdb472c06f4f21e4222cc550f7fde524c8ba642f58d379f8c9186e
Model: `pr Φ h t₀ y₀ n` je približek yₙ metode s korakom Φ v času tₙ = t₀ + nh; `kE`, `kH`, `kR`, `kP a b₁ b₂` so koraki Eulerjeve, Heunove, RK4 in splošne metode z dvema
naklonoma (tudi za vektorske y). `Resi f t₀ T y₀ y` pomeni, da y reši začetni problem na [t₀; T] (odvod na intervalu, v krajiščih enostranski). `Pogoji` so predpostavke izreka o
konvergenci Eulerja, y₂ je drugi odvod rešitve. `Lok` je gladka f z rešitvijo v okolici τ; f_t, f_y sta parcialna odvoda. `fL λ` je preizkusna enačba y' = −λy. Izrek o obstoju je dokazan
za skalarno enačbo. Enote so izpuščene.
Ni v Leanu: zgodbe in ali enačbe opisujejo resnični pojav, da za c(t) ni predpisa z osnovnimi funkcijami, globalni red 2 Heunove in red 4 metode RK4 za poljubno gladko f (dokazani so lokalna
napaka O(h³) Heunove metode, globalni red obeh pri y' = −λy ter da red ni večji), približna razmerja napak ob razpolovitvi na splošno, zaokrožitvene napake in čas računanja, Newtonovi
koraki (dokazan je položaj ničle), vgnezdeni pari in izbira koraka, togost kot pojem, trditve o uporabi v stroki, risbe in skica kot slike, nasveti v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoResevanjeDiferencialnihEnacb

open Real Filter Topology Set Asymptotics
open scoped Nat NNReal

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- Eulerjev korak. -/
noncomputable def kE (f : ℝ → E → E) (h t : ℝ) (y : E) : E := y + h • f t y

/-- Splošni korak z dvema naklonoma (parametri a, b₁, b₂). -/
noncomputable def kP (a b₁ b₂ : ℝ) (f : ℝ → E → E) (h t : ℝ) (y : E) : E :=
  y + h • (b₁ • f t y + b₂ • f (t + a * h) (y + (a * h) • f t y))

/-- Heunov korak. -/
noncomputable def kH (f : ℝ → E → E) (h t : ℝ) (y : E) : E := y + (h / 2) • (f t y + f (t + h) (y + h • f t y))

/-- Nakloni metode RK4. -/
noncomputable def n1 (f : ℝ → E → E) (_h t : ℝ) (y : E) : E := f t y
/-- Drugi naklon. -/
noncomputable def n2 (f : ℝ → E → E) (h t : ℝ) (y : E) : E := f (t + h / 2) (y + (h / 2) • n1 f h t y)
/-- Tretji naklon. -/
noncomputable def n3 (f : ℝ → E → E) (h t : ℝ) (y : E) : E := f (t + h / 2) (y + (h / 2) • n2 f h t y)
/-- Četrti naklon. -/
noncomputable def n4 (f : ℝ → E → E) (h t : ℝ) (y : E) : E := f (t + h) (y + h • n3 f h t y)

/-- Korak klasične metode Runge-Kutta reda 4. -/
noncomputable def kR (f : ℝ → E → E) (h t : ℝ) (y : E) : E :=
  y + (h / 6) • (n1 f h t y + (2 : ℝ) • n2 f h t y + (2 : ℝ) • n3 f h t y + n4 f h t y)

/-- Približek yₙ po n korakih metode s korakom Φ, časi so tₙ = t₀ + nh. -/
noncomputable def pr (Φ : ℝ → ℝ → E → E) (h t₀ : ℝ) (y₀ : E) : ℕ → E
  | 0 => y₀
  | n + 1 => Φ h (t₀ + n * h) (pr Φ h t₀ y₀ n)

/-- y reši začetni problem y' = f(t, y), y(t₀) = y₀ na [t₀; T]. -/
def Resi (f : ℝ → ℝ → ℝ) (t₀ T y₀ : ℝ) (y : ℝ → ℝ) : Prop := y t₀ = y₀ ∧ ∀ t ∈ Icc t₀ T, HasDerivWithinAt y (f t (y t)) (Icc t₀ T) t

/-- Pogoji izreka o konvergenci Eulerjeve metode; y₂ je drugi odvod rešitve. -/
def Pogoji (f : ℝ → ℝ → ℝ) (y y₂ : ℝ → ℝ) (t₀ T L M : ℝ) : Prop :=
  0 < L ∧ (∀ t ∈ Icc t₀ T, ∀ u v, |f t u - f t v| ≤ L * |u - v|) ∧ (∀ t ∈ Icc t₀ T, HasDerivWithinAt y (f t (y t)) (Icc t₀ T) t) ∧
  (∀ t ∈ Icc t₀ T, HasDerivWithinAt (fun s => f s (y s)) (y₂ t) (Icc t₀ T) t) ∧ ContinuousOn y₂ (Icc t₀ T) ∧ ∀ t ∈ Icc t₀ T, |y₂ t| ≤ M

/-- Hlapi v hali: f(t, y) = −0,5y. -/
noncomputable def fH (_t y : ℝ) : ℝ := -0.5 * y

/-- Bazen čistilne naprave: f(c) = −6c/(2 + c). -/
noncomputable def fA (_t c : ℝ) : ℝ := -(6 * c / (2 + c))

/-- Preizkusna enačba: f(t, y) = −λy. -/
def fL (l _t y : ℝ) : ℝ := -(l * y)

/-! ## Pomožne numerične ocene -/

/-- pomozno -/
theorem eb {x : ℝ} (hx : |x| ≤ 1) : |exp x - ∑ m ∈ Finset.range 14, x ^ m / m !| ≤ 1 / 10 ^ 10 := by
  refine (Real.exp_bound hx (n := 14) (by norm_num)).trans ?_
  have : |x| ^ 14 ≤ 1 := pow_le_one₀ (abs_nonneg _) hx
  calc _ ≤ 1 * (((14 : ℕ).succ : ℝ) / ((14 ! : ℕ) * (14 : ℕ))) := mul_le_mul_of_nonneg_right this (by positivity)
    _ ≤ _ := by norm_num [Nat.factorial]

/-- pomozno -/
theorem em1 : 0.367879441 < exp (-1) ∧ exp (-1) < 0.367879442 := by
  have := abs_le.mp (eb (x := -1) (by norm_num))
  norm_num [Finset.sum_range_succ, Nat.factorial] at this
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem em2 : 0.606530659 < exp (-0.5) ∧ exp (-0.5) < 0.606530660 := by
  have := abs_le.mp (eb (x := -0.5) (by norm_num [abs_le]))
  norm_num [Finset.sum_range_succ, Nat.factorial] at this ⊢
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem ep2 : 1.648721270 < exp 0.5 ∧ exp 0.5 < 1.648721271 := by
  have := abs_le.mp (eb (x := 0.5) (by norm_num [abs_le]))
  norm_num [Finset.sum_range_succ, Nat.factorial] at this ⊢
  constructor <;> linarith [this.1, this.2]

/-! ## Obstoj in enoličnost -/

/-- pomozno -/
theorem de {f : ℝ → ℝ} {d a b t : ℝ} (h : HasDerivWithinAt f d (Icc a b) t) (ht : t ∈ Ico a b) : HasDerivWithinAt f d (Ici t) t :=
  h.mono_of_mem_nhdsWithin (mem_of_superset (Icc_mem_nhdsGE ht.2) (Icc_subset_Icc_left ht.1))

/-- pomozno -/
theorem lev {f : ℝ → ℝ} {d a b t : ℝ} (h : HasDerivWithinAt f d (Icc a b) t) (ht : t ∈ Ioc a b) : HasDerivWithinAt f d (Iic t) t :=
  h.mono_of_mem_nhdsWithin (mem_of_superset (Icc_mem_nhdsLE ht.1) (Icc_subset_Icc_right ht.2))

/-- Izrek o obstoju in enoličnosti (Picard): f zvezna na pasu in Lipschitzeva v y s konstanto L ⇒ na [t₀; T] natanko ena rešitev.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#obstoj-enolicnost
besedilo: »Tedaj ima začetni problem na $[t_0;\ T]$ natanko eno rešitev.« -/
theorem obstoj_enolicnost {f : ℝ → ℝ → ℝ} {t₀ T L : ℝ} (hT : t₀ ≤ T) (hc : ContinuousOn (fun p : ℝ × ℝ => f p.1 p.2) (Icc t₀ T ×ˢ univ))
    (hL : ∀ t ∈ Icc t₀ T, ∀ y z, |f t y - f t z| ≤ L * |y - z|) (y₀ : ℝ) :
    ∃ y, Resi f t₀ T y₀ y ∧ ∀ z, Resi f t₀ T y₀ z → EqOn z y (Icc t₀ T) := by
  have h0 : t₀ ∈ Icc t₀ T := left_mem_Icc.mpr hT
  have hL0 : 0 ≤ L := by simpa using (abs_nonneg _).trans (hL t₀ h0 1 0)
  have hcx : ∀ x, ContinuousOn (fun t => f t x) (Icc t₀ T) := fun x =>
    hc.comp (f := fun t => (t, x)) (by fun_prop) fun t ht => ⟨ht, mem_univ _⟩
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn (hcx y₀)
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC t₀ h0)
  set R := gronwallBound 0 L C (T - t₀) with hR
  have mono := gronwallBound_mono (le_refl (0 : ℝ)) hC0 hL0
  have hR0 : 0 ≤ R := by have := mono (sub_nonneg.mpr hT); rwa [gronwallBound_x0] at this
  set c : ℝ → ℝ := fun y => max (y₀ - R) (min (y₀ + R) y) with hcd
  have c1 : ∀ y z, |c y - c z| ≤ |y - z| := fun y z => by
    simp only [hcd]; rw [max_comm (y₀ - R), max_comm (y₀ - R)]
    exact (abs_max_sub_max_le_abs _ _ _).trans (by simpa [min_comm] using abs_min_sub_min_le_max (y₀ + R) y (y₀ + R) z)
  have cy : c y₀ = y₀ := by simp [hcd, hR0]
  have c2 : ∀ y, |c y - y₀| ≤ |y - y₀| := fun y => by simpa [cy] using c1 y y₀
  have c3 : ∀ y, |c y - y₀| ≤ R := fun y => by
    rw [abs_le]; constructor
    · linarith [le_max_left (y₀ - R) (min (y₀ + R) y)]
    · have : c y ≤ y₀ + R := max_le (by linarith) (min_le_left _ _)
      linarith
  have c4 : ∀ y, |y - y₀| ≤ R → c y = y := fun y hy => by
    rw [abs_le] at hy
    simp only [hcd]; rw [min_eq_right (by linarith), max_eq_right (by linarith)]
  have b1 : ∀ t ∈ Icc t₀ T, ∀ y, |f t (c y)| ≤ L * |c y - y₀| + C := fun t ht y => by
    have h1 := hL t ht (c y) y₀
    have h2 := hC t ht
    rw [Real.norm_eq_abs] at h2
    calc |f t (c y)| = |(f t (c y) - f t y₀) + f t y₀| := by rw [sub_add_cancel]
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add h1 h2)
  have hB0 : 0 ≤ L * R + C := by positivity
  have hpl : IsPicardLindelof (fun t y => f t (c y)) (⟨t₀, h0⟩ : Icc t₀ T) y₀ (⟨(L * R + C) * (T - t₀), mul_nonneg hB0 (sub_nonneg.mpr hT)⟩ : ℝ≥0) 0 ⟨L * R + C, hB0⟩ ⟨L, hL0⟩ := by
    refine ⟨fun t ht => ?_, fun x _ => hcx _, fun t ht x _ => ?_, ?_⟩
    · refine LipschitzWith.lipschitzOnWith (LipschitzWith.of_dist_le_mul fun y z => ?_)
      rw [Real.dist_eq, Real.dist_eq]
      exact (hL t ht _ _).trans (mul_le_mul_of_nonneg_left (c1 y z) hL0)
    · exact (b1 t ht x).trans (show L * |c x - y₀| + C ≤ L * R + C by linarith [mul_le_mul_of_nonneg_left (c3 x) hL0])
    · change (L * R + C) * max (T - t₀) (t₀ - t₀) ≤ (L * R + C) * (T - t₀) - 0
      rw [sub_self, max_eq_left (sub_nonneg.mpr hT), sub_zero]
  obtain ⟨y, hy0, hy⟩ := hpl.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
  have hy0 : y t₀ = y₀ := hy0
  have hg : ∀ t ∈ Icc t₀ T, |y t - y₀| ≤ R := by
    intro t ht
    have := norm_le_gronwallBound_of_norm_deriv_right_le (f := fun t => y t - y₀) (f' := fun t => f t (c (y t))) (δ := 0) (K := L) (ε := C) (a := t₀) (b := T)
      (fun s hs => ((hy s hs).continuousWithinAt).sub continuousWithinAt_const) (fun s hs => (de (hy s ⟨hs.1, hs.2.le⟩) hs).sub_const y₀) (by simp [hy0])
      (fun s hs => (b1 s ⟨hs.1, hs.2.le⟩ (y s)).trans (by simpa using mul_le_mul_of_nonneg_left (c2 (y s)) hL0)) t ht
    exact (this : |y t - y₀| ≤ _).trans (mono (by linarith [ht.2]))
  have hs : Resi f t₀ T y₀ y := ⟨hy0, fun t ht => by have := hy t ht; simp only [c4 _ (hg t ht)] at this; exact this⟩
  refine ⟨y, hs, fun z hz => ?_⟩
  exact ODE_solution_unique_of_mem_Icc_right (v := f) (s := fun _ => univ) (K := ⟨L, hL0⟩)
    (fun t ht => LipschitzWith.lipschitzOnWith (LipschitzWith.of_dist_le_mul fun u v => by rw [Real.dist_eq, Real.dist_eq]; exact hL t ⟨ht.1, ht.2.le⟩ u v))
    (fun t ht => (hz.2 t ht).continuousWithinAt) (fun t ht => de (hz.2 t ⟨ht.1, ht.2.le⟩) ht) (fun _ _ => mem_univ _)
    (fun t ht => (hs.2 t ht).continuousWithinAt) (fun t ht => de (hs.2 t ⟨ht.1, ht.2.le⟩) ht) (fun _ _ => mem_univ _) (hz.1.trans hs.1.symm)

/-- Razlaga 1, preizkus: za f(t, y) = −0,5y je |f(t, y) − f(t, z)| = 0,5|y − z|, zato je L = 0,5 najmanjša ustrezna konstanta.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#lipschitz-hlapi
besedilo: »koliko je $L$ pri $f(t, y) = -0{,}5y$? $0{,}5$.« -/
theorem lipschitz_hlapi : (∀ t y z, |fH t y - fH t z| = 0.5 * |y - z|) ∧ ∀ L, (∀ t y z, |fH t y - fH t z| ≤ L * |y - z|) ↔ 0.5 ≤ L := by
  have h : ∀ t y z, |fH t y - fH t z| = 0.5 * |y - z| := fun t y z => by
    unfold fH; rw [show -0.5 * y - -0.5 * z = -0.5 * (y - z) by ring, abs_mul]; norm_num [abs_of_pos]
  refine ⟨h, fun L => ⟨fun H => by simpa [h] using H 0 1 0, fun H t y z => ?_⟩⟩
  rw [h]; exact mul_le_mul_of_nonneg_right H (abs_nonneg _)

example := obstoj_enolicnost (f := fH) (t₀ := 0) (T := 2) (L := 0.5) (by norm_num) (by unfold fH; fun_prop) (fun t _ y z => (lipschitz_hlapi.1 t y z).le) 8

/-- Razlaga 1: iz |∂f/∂y| ≤ L sledi Lipschitzev pogoj.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#odvod-da-lipschitz
besedilo: »Če je $f$ odvedljiva po $y$ in je $\left|\frac{\partial f}{\partial y}\right| \le L$, je izpolnjen.« -/
theorem odvod_da_lipschitz {f fy : ℝ → ℝ → ℝ} {L : ℝ} (h : ∀ t y, HasDerivAt (f t) (fy t y) y) (hb : ∀ t y, |fy t y| ≤ L) (t y z : ℝ) :
    |f t y - f t z| ≤ L * |y - z| :=
  convex_univ.norm_image_sub_le_of_norm_hasDerivWithin_le (f := f t) (fun x _ => (h t x).hasDerivWithinAt) (fun x _ => hb t x) (mem_univ z) (mem_univ y)

example := odvod_da_lipschitz (f := fun _ y => y) (fy := fun _ _ => 1) (L := 1) (fun _ y => hasDerivAt_id y) (fun _ _ => by norm_num) 0 1 2

/-! ## Eulerjeva metoda in njena napaka -/

/-- Razlaga 2: Euler s h = 1 da 8 → 4 → 2 → 1, nakloni so −4, −2, −1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#euler-hlapi
besedilo: »Na začetku je naklon $-0{,}5 \cdot 8 = -4$. Če bi ostal enak eno uro, bi koncentracija padla na $8 - 4 = 4$. Tam izmerimo nov naklon, $-2$, in nadaljujemo do $4 - 2 = 2$.« -/
theorem euler_hlapi : (-0.5 * 8 : ℝ) = -4 ∧ pr (kE fH) 1 0 8 1 = 4 ∧ fH 1 4 = -2 ∧ pr (kE fH) 1 0 8 2 = 2 ∧ (2 + 1 * (-1) : ℝ) = 1 ∧ pr (kE fH) 1 0 8 3 = 1 := by
  norm_num [pr, kE, fH]

/-- Razlaga 2: y = 8e^(−0,5t) reši začetni problem in po dveh urah znaša 2,943; Eulerjev približek 2 je prenizek.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#prava-hlapi
besedilo: »Prava rešitev je $y(t) = 8e^{-0{,}5t}$ in po dveh urah znaša $2{,}943$.« -/
theorem prava_hlapi : (∀ t, HasDerivAt (fun t => 8 * exp (-0.5 * t)) (fH t (8 * exp (-0.5 * t))) t) ∧ 8 * exp (-0.5 * 0) = 8 ∧ |8 * exp (-0.5 * 2) - 2.943| < 0.0005 ∧ 2 < 8 * exp (-0.5 * 2) := by
  have h := em1
  have e : (-0.5 * 2 : ℝ) = -1 := by norm_num
  refine ⟨fun t => ?_, by simp, ?_, ?_⟩
  · refine ((((hasDerivAt_id t).const_mul (-0.5)).exp).const_mul 8).congr_deriv ?_
    unfold fH; simp only [id]; ring
  · rw [e, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [e]; linarith [h.1]

/-- pomozno -/
theorem tay2 {y y₁ y₂ : ℝ → ℝ} {a b : ℝ} (hab : a < b) (h1 : ∀ t ∈ Icc a b, HasDerivWithinAt y (y₁ t) (Icc a b) t)
    (h2 : ∀ t ∈ Icc a b, HasDerivWithinAt y₁ (y₂ t) (Icc a b) t) : ∃ ξ ∈ Ioo a b, y b = y a + (b - a) * y₁ a + (b - a) ^ 2 / 2 * y₂ ξ := by
  have hp : 0 < b - a := sub_pos.mpr hab
  set K := (y b - y a - (b - a) * y₁ a) / (b - a) ^ 2 with hK
  have hK' : K * (b - a) ^ 2 = y b - y a - (b - a) * y₁ a := by rw [hK]; field_simp
  obtain ⟨ξ, hξ, h0⟩ := exists_hasDerivAt_eq_zero (f := fun s => y b - y s - (b - s) * y₁ s - K * (b - s) ^ 2)
    (f' := fun s => -((b - s) * y₂ s) + 2 * K * (b - s)) hab
    (by
      intro s hs
      have c1 := (h1 s hs).continuousWithinAt
      have c2 := (h2 s hs).continuousWithinAt
      have c3 : ContinuousWithinAt (fun s => b - s) (Icc a b) s := by fun_prop
      exact ((continuousWithinAt_const.sub c1).sub (c3.mul c2)).sub (continuousWithinAt_const.mul (c3.pow 2)))
    (by linear_combination -hK') (fun s hs => by
      have hn : Icc a b ∈ 𝓝 s := Icc_mem_nhds hs.1 hs.2
      have d1 := (h1 s ⟨hs.1.le, hs.2.le⟩).hasDerivAt hn
      have d2 := (h2 s ⟨hs.1.le, hs.2.le⟩).hasDerivAt hn
      have d3 : HasDerivAt (fun s => b - s) (-1) s := (hasDerivAt_id s).const_sub b
      refine (((d1.const_sub (y b)).sub (d3.mul d2)).sub ((d3.pow 2).const_mul K)).congr_deriv ?_
      norm_num; ring)
  refine ⟨ξ, hξ, ?_⟩
  have hb : b - ξ ≠ 0 := (sub_pos.mpr hξ.2).ne'
  have : y₂ ξ = 2 * K := mul_left_cancel₀ hb (by linear_combination -h0)
  rw [this]; linear_combination -hK'

/-- Razlaga 3: Taylorjeva formula za en korak z ξₙ med tₙ in tₙ₊₁; prva dva člena sta Eulerjev korak, lokalna napaka je največ h²M/2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#taylor-korak
besedilo: »Prva dva člena sta Eulerjev korak, zato je lokalna napaka reda $h^2$.« -/
theorem taylor_korak {f : ℝ → ℝ → ℝ} {y y₂ : ℝ → ℝ} {t₀ T L M : ℝ} (H : Pogoji f y y₂ t₀ T L M) {t h : ℝ} (hh : 0 < h) (ht : t₀ ≤ t) (htT : t + h ≤ T) :
    (∃ ξ ∈ Ioo t (t + h), y (t + h) = y t + h * f t (y t) + h ^ 2 / 2 * y₂ ξ) ∧ |y (t + h) - kE f h t (y t)| ≤ h ^ 2 * M / 2 := by
  obtain ⟨_, _, h1, h2, _, h3⟩ := H
  have hs : Icc t (t + h) ⊆ Icc t₀ T := Icc_subset_Icc ht htT
  obtain ⟨ξ, hξ, e⟩ := tay2 (show t < t + h by linarith) (fun s hs' => (h1 s (hs hs')).mono hs) fun s hs' => (h2 s (hs hs')).mono hs
  rw [add_sub_cancel_left] at e
  refine ⟨⟨ξ, hξ, e⟩, ?_⟩
  rw [e, kE, smul_eq_mul, add_sub_cancel_left, abs_mul, abs_of_nonneg (by positivity)]
  have := mul_le_mul_of_nonneg_left (h3 ξ (hs ⟨hξ.1.le, hξ.2.le⟩)) (show 0 ≤ h ^ 2 / 2 by positivity)
  linarith

/-- Banka: G' = 0,05G. -/
noncomputable def fG (_t G : ℝ) : ℝ := 0.05 * G

/-- pomozno -/
theorem dG (t : ℝ) : HasDerivAt (fun t => 10000 * exp (0.05 * t)) (fG t (10000 * exp (0.05 * t))) t := by
  refine ((((hasDerivAt_id t).const_mul 0.05).exp).const_mul 10000).congr_deriv ?_
  unfold fG; simp only [id]; ring

/-- Naloga 2 c: za G = 10 000·e^(0,05t) veljajo pogoji izreka na [0; 10] z L = 0,05 in M = 0,05²·G(10).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga2-konstanti
besedilo: »$L = 0{,}05$, $G'' = 0{,}05^2G$, zato je $M = 0{,}05^2\,G(10) \approx 41{,}22$.« -/
theorem naloga2_konstanti : Pogoji fG (fun t => 10000 * exp (0.05 * t)) (fun t => 0.05 ^ 2 * (10000 * exp (0.05 * t))) 0 10 0.05 (0.05 ^ 2 * (10000 * exp (0.05 * 10))) ∧
    |0.05 ^ 2 * (10000 * exp (0.05 * 10)) - 41.22| < 0.005 := by
  refine ⟨⟨by norm_num, fun t _ u v => ?_, fun t _ => (dG t).hasDerivWithinAt, fun t _ => ?_, by fun_prop, fun t ht => ?_⟩, ?_⟩
  · unfold fG; rw [← mul_sub, abs_mul]; norm_num [abs_of_pos]
  · refine (((dG t).const_mul 0.05).congr_deriv ?_).hasDerivWithinAt
    unfold fG; ring
  · rw [abs_of_pos (by positivity)]
    have : exp (0.05 * t) ≤ exp (0.05 * 10) := Real.exp_le_exp.mpr (by linarith [ht.2])
    linarith
  · have h := ep2
    rw [show (0.05 * 10 : ℝ) = 0.5 by norm_num, abs_lt]
    constructor <;> linarith [h.1, h.2]

example := taylor_korak naloga2_konstanti.1 (t := 0) (h := 1) (by norm_num) le_rfl (by norm_num)

/-- pomozno -/
theorem cas {t₀ T h : ℝ} (hh : 0 < h) {n : ℕ} (hn : t₀ + (n + 1 : ℕ) * h ≤ T) : t₀ ≤ t₀ + n * h ∧ (t₀ + n * h) + h ≤ T := by
  constructor
  · have : 0 ≤ (n : ℝ) * h := by positivity
    linarith
  · push_cast at hn; linarith

/-- Izrek o konvergenci, dokaz: eₙ₊₁ ≤ (1 + hL)eₙ + h²M/2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#euler-korak-napake
besedilo: »e_{n+1} \le (1 + hL)\,e_n + \frac{h^2M}{2}« -/
theorem euler_korak_napake {f : ℝ → ℝ → ℝ} {y y₂ : ℝ → ℝ} {t₀ T L M : ℝ} (H : Pogoji f y y₂ t₀ T L M) {h : ℝ} (hh : 0 < h) (n : ℕ) (hn : t₀ + (n + 1 : ℕ) * h ≤ T) :
    |pr (kE f) h t₀ (y t₀) (n + 1) - y (t₀ + (n + 1 : ℕ) * h)| ≤ (1 + h * L) * |pr (kE f) h t₀ (y t₀) n - y (t₀ + n * h)| + h ^ 2 * M / 2 := by
  obtain ⟨c1, c2⟩ := cas hh hn
  have h1 := (taylor_korak H hh c1 c2).2
  set t := t₀ + n * h
  set u := pr (kE f) h t₀ (y t₀) n
  have e : t₀ + (n + 1 : ℕ) * h = t + h := by push_cast; ring
  have h2 := H.2.1 t ⟨c1, by linarith⟩ u (y t)
  rw [e, show pr (kE f) h t₀ (y t₀) (n + 1) = kE f h t u from rfl]
  have h3 : |kE f h t u - kE f h t (y t)| ≤ (1 + h * L) * |u - y t| := by
    unfold kE
    calc _ = |(u - y t) + h * (f t u - f t (y t))| := by congr 1; simp only [smul_eq_mul]; ring
      _ ≤ |u - y t| + h * |f t u - f t (y t)| := (abs_add_le _ _).trans (by rw [abs_mul, abs_of_pos hh])
      _ ≤ |u - y t| + h * (L * |u - y t|) := by gcongr
      _ = _ := by ring
  calc |kE f h t u - y (t + h)| = |(kE f h t u - kE f h t (y t)) - (y (t + h) - kE f h t (y t))| := by congr 1; ring
    _ ≤ _ := (abs_sub _ _).trans (add_le_add h3 h1)

example := euler_korak_napake naloga2_konstanti.1 (h := 1) (by norm_num) 9 (by norm_num)

/-- Izrek o konvergenci, dokaz: po n korakih geometrijska vsota.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#euler-geometrijska
besedilo: »e_n \le \frac{h^2M}{2} \cdot \frac{(1 + hL)^n - 1}{hL}« -/
theorem euler_geometrijska {f : ℝ → ℝ → ℝ} {y y₂ : ℝ → ℝ} {t₀ T L M : ℝ} (H : Pogoji f y y₂ t₀ T L M) {h : ℝ} (hh : 0 < h) (n : ℕ) (hn : t₀ + n * h ≤ T) :
    |pr (kE f) h t₀ (y t₀) n - y (t₀ + n * h)| ≤ h ^ 2 * M / 2 * (((1 + h * L) ^ n - 1) / (h * L)) := by
  have hq : h * L ≠ 0 := (mul_pos hh H.1).ne'
  induction n with
  | zero => simp [pr]
  | succ n ih =>
    have h1 := cas hh hn
    refine (euler_korak_napake H hh n hn).trans ?_
    have h2 := mul_le_mul_of_nonneg_left (ih (by linarith [h1.2])) (show 0 ≤ 1 + h * L by have := mul_pos hh H.1; linarith)
    refine (add_le_add_left h2 _).trans (le_of_eq ?_)
    have hL := H.1.ne'
    have hh' := hh.ne'
    field_simp; ring

example := euler_geometrijska naloga2_konstanti.1 (h := 1) (by norm_num) 10 (by norm_num)

/-- Izrek o konvergenci Eulerjeve metode (tudi Naloga 2 a).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#euler-konvergenca
besedilo: »e_n \le \frac{hM}{2L}\bigl(e^{L(t_n - t_0)} - 1\bigr)« -/
theorem euler_konvergenca {f : ℝ → ℝ → ℝ} {y y₂ : ℝ → ℝ} {t₀ T L M : ℝ} (H : Pogoji f y y₂ t₀ T L M) {h : ℝ} (hh : 0 < h) (n : ℕ) (hn : t₀ + n * h ≤ T) :
    |pr (kE f) h t₀ (y t₀) n - y (t₀ + n * h)| ≤ h * M / (2 * L) * (exp (L * ((t₀ + n * h) - t₀)) - 1) := by
  have hL := H.1
  have h0 : 0 ≤ (n : ℝ) * h := by positivity
  have hM : 0 ≤ M := (abs_nonneg _).trans (H.2.2.2.2.2 t₀ ⟨le_rfl, by linarith⟩)
  refine (euler_geometrijska H hh n hn).trans ?_
  have h1 : (1 + h * L) ^ n ≤ exp (L * ((t₀ + n * h) - t₀)) := by
    calc (1 + h * L) ^ n ≤ exp (h * L) ^ n := pow_le_pow_left₀ (by positivity) (by linarith [Real.add_one_le_exp (h * L)]) n
      _ = _ := by rw [← Real.exp_nat_mul]; congr 1; ring
  calc h ^ 2 * M / 2 * (((1 + h * L) ^ n - 1) / (h * L)) = h * M / (2 * L) * ((1 + h * L) ^ n - 1) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) (by positivity)

example := euler_konvergenca naloga2_konstanti.1 (h := 1) (by norm_num) 10 (by norm_num)

/-- Naloga 2, korak 3: vsota potenc (1 + hL)ʲ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#geometrijska-vsota
besedilo: »Velja $S = \frac{(1 + hL)^n - 1}{hL}$.« -/
theorem geometrijska_vsota {h L : ℝ} (hh : 0 < h) (hL : 0 < L) (n : ℕ) : ∑ j ∈ Finset.range n, (1 + h * L) ^ j = ((1 + h * L) ^ n - 1) / (h * L) := by
  have : 1 + h * L ≠ 1 := by have := mul_pos hh hL; linarith
  rw [geom_sum_eq this, add_sub_cancel_left]

example := geometrijska_vsota (h := 1) (L := 1) (by norm_num) (by norm_num) 3

/-- Definicija reda: Eulerjeva napaka je pri pogojih izreka največ Ch, pri y' = 2t, y(0) = 0 pa je ob t = 1 s korakom 1/n natanko 1/n, zato večji red ni mogoč.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#euler-red-ena
besedilo: »Eulerjeva metoda ima red $1$.« -/
theorem euler_red_ena : (∀ (f : ℝ → ℝ → ℝ) (y y₂ : ℝ → ℝ) (t₀ T L M : ℝ), Pogoji f y y₂ t₀ T L M → ∃ C, ∀ h > 0, ∀ n : ℕ, t₀ + n * h ≤ T → |pr (kE f) h t₀ (y t₀) n - y (t₀ + n * h)| ≤ C * h) ∧
    (∀ n : ℕ, 0 < n → |pr (kE fun t _ => 2 * t) (1 / n) 0 0 n - 1| = 1 / n) := by
  constructor
  · intro f y y₂ t₀ T L M H
    refine ⟨M / (2 * L) * (exp (L * (T - t₀)) - 1), fun h hh n hn => (euler_konvergenca H hh n hn).trans ?_⟩
    have hL := H.1
    have h0 : 0 ≤ (n : ℝ) * h := by positivity
    have hM : 0 ≤ M := (abs_nonneg _).trans (H.2.2.2.2.2 t₀ ⟨le_rfl, by linarith⟩)
    have : exp (L * ((t₀ + n * h) - t₀)) ≤ exp (L * (T - t₀)) := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith) hL.le)
    calc _ = h * (M / (2 * L)) * (exp (L * ((t₀ + n * h) - t₀)) - 1) := by ring
      _ ≤ h * (M / (2 * L)) * (exp (L * (T - t₀)) - 1) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      _ = _ := by ring
  · intro n hn
    have h1 : ∀ (h : ℝ) (m : ℕ), pr (kE fun t _ => 2 * t) h 0 0 m = (m * h) ^ 2 - m * h * h := by
      intro h m
      induction m with
      | zero => simp [pr]
      | succ m ih => simp only [pr, kE, ih, smul_eq_mul]; push_cast; ring
    have hn' : (n : ℝ) ≠ 0 := by positivity
    rw [h1, mul_one_div_cancel hn', show (1 : ℝ) ^ 2 - 1 * (1 / n) - 1 = -(1 / n) by ring, abs_neg, abs_of_pos (by positivity)]

example := euler_red_ena.1 _ _ _ _ _ _ _ naloga2_konstanti.1
example := euler_red_ena.2 4 (by norm_num)

/-- Razlaga 3, premisli: pri napaki Ch da desetkrat krajši korak (desetkrat več korakov) desetkrat manjšo napako; Eulerjeva napaka po dveh urah pri h = 0,1 (20 korakov) je približno 0,08.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#desetkrat-vec
besedilo: »Napaka je sorazmerna s $h$, zato mora biti korak desetkrat krajši, korakov pa desetkrat več.« -/
theorem desetkrat_vec (C h T : ℝ) : C * (h / 10) = C * h / 10 ∧ T / (h / 10) = 10 * (T / h) ∧ |(8 * exp (-1) - pr (kE fH) 0.1 0 8 20) - 0.08| < 0.005 := by
  have h0 : ∀ n : ℕ, pr (kE fH) 0.1 0 8 n = 0.95 ^ n * 8 := fun n => by
    induction n with
    | zero => simp [pr]
    | succ n ih => simp only [pr, ih, kE, fH, smul_eq_mul]; ring
  have h1 := h0 20
  refine ⟨by ring, by rw [div_div_eq_mul_div]; ring, ?_⟩
  rw [h1, abs_lt]; constructor <;> norm_num <;> linarith [em1.1, em1.2]

/-! ## Heunova metoda in pogoji reda 2 -/

/-- Razlaga 4: k₁ = −4, napoved 4, k₂ = −2, povprečje −3, y₁ = 5; prava vrednost je 4,852.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#heun-hlapi
besedilo: »Pri hlapih s $h = 1$ je $k_1 = -4$, napoved $4$, $k_2 = -2$, povprečje $-3$ in $y_1 = 5$. Prava vrednost je $4{,}852$; Euler je dal $4$.« -/
theorem heun_hlapi : fH 0 8 = -4 ∧ (8 + 1 * (-4) : ℝ) = 4 ∧ fH 1 4 = -2 ∧ ((-4 + -2) / 2 : ℝ) = -3 ∧ pr (kH fH) 1 0 8 1 = 5 ∧ |8 * exp (-0.5) - 4.852| < 0.0005 := by
  have h := em2
  refine ⟨by norm_num [fH], by norm_num, by norm_num [fH], by norm_num, by norm_num [pr, kH, fH], ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Razlaga 4, preizkus: y₂ = 5 − 1,875 = 3,125.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#heun-hlapi-drugi
besedilo: »$k_1 = -2{,}5$, napoved $2{,}5$, $k_2 = -1{,}25$, zato $y_2 = 5 - 1{,}875 = 3{,}125$.« -/
theorem heun_hlapi_drugi : fH 1 5 = -2.5 ∧ (5 + 1 * (-2.5) : ℝ) = 2.5 ∧ fH 2 2.5 = -1.25 ∧ (5 - 1.875 : ℝ) = 3.125 ∧ pr (kH fH) 1 0 8 2 = 3.125 := by
  norm_num [pr, kH, fH]

/-- Razlaga 4: če je f odvisna samo od t, je Heunov korak trapezno pravilo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#heun-trapez
besedilo: »Heunova metoda ustreza trapeznemu pravilu za integral« -/
theorem heun_trapez (g : ℝ → ℝ) (h t y : ℝ) : kH (fun s _ => g s) h t y = y + h * ((g t + g (t + h)) / 2) := by
  simp only [kH, smul_eq_mul]; ring

/-- Razlaga 5: Heun je izbira a = 1, b₁ = b₂ = 1/2; pri a = 1/2, b₁ = 0, b₂ = 1 pride metoda srednje točke.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#posebni-primeri
besedilo: »Heunova metoda je izbira $a = 1$, $b_1 = b_2 = \frac{1}{2}$. Pri $a = \frac{1}{2}$, $b_1 = 0$ in $b_2 = 1$ dobimo **metodo srednje točke**« -/
theorem posebni_primeri (f : ℝ → E → E) (h t : ℝ) (y : E) : kP 1 (1 / 2) (1 / 2) f h t y = kH f h t y ∧
    kP (1 / 2) 0 1 f h t y = y + h • f (t + h / 2) (y + (h / 2) • f t y) := by
  constructor
  · unfold kP kH; rw [one_mul, ← smul_add, smul_smul]; congr 2; ring
  · unfold kP; rw [zero_smul, zero_add, one_smul, one_div_mul_eq_div]

/-- pomozno -/
theorem lagr {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ uIcc a x, f x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f a / k ! * (x - a) ^ k + iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  rcases eq_or_ne a x with rfl | hx
  · refine ⟨a, left_mem_uIcc, ?_⟩
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by rw [sub_self, zero_pow (Nat.succ_ne_zero k), mul_zero]]
    simp
  · have hc : ContDiffOn ℝ (n + 1) f (uIcc a x) := fun t ht => (h t ht).contDiffWithinAt
    obtain ⟨ξ, h1, h2⟩ := taylor_mean_remainder_lagrange_iteratedDeriv hx hc
    refine ⟨ξ, uIoo_subset_uIcc_self h1, ?_⟩
    have hu : UniqueDiffOn ℝ (uIcc a x) := uniqueDiffOn_uIcc hx
    have e : taylorWithinEval f n (uIcc a x) a x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f a / k ! * (x - a) ^ k := by
      rw [taylor_within_apply]
      refine Finset.sum_congr rfl fun k hk => ?_
      have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ (n : WithTop ℕ∞) + 1 := by exact_mod_cast (Finset.mem_range.mp hk).le
      rw [iteratedDerivWithin_eq_iteratedDeriv hu ((h a left_mem_uIcc).of_le hk') left_mem_uIcc]
      rw [smul_eq_mul]; ring
    rw [e] at h2
    linear_combination h2

/-- pomozno -/
theorem tayO {g : ℝ → ℝ} {n : ℕ} (hg : ContDiffAt ℝ (n + 1) g 0) :
    (fun h => g h - ∑ k ∈ Finset.range (n + 1), iteratedDeriv k g 0 / k ! * h ^ k) =O[𝓝 0] fun h => h ^ (n + 1) := by
  have hc : ContinuousAt (iteratedDeriv (n + 1) g) 0 := by
    have h := hg.continuousAt_iteratedFDeriv (k := n + 1) (by push_cast; exact le_rfl)
    exact (ContinuousMultilinearMap.apply ℝ (fun _ : Fin (n + 1) => ℝ) ℝ fun _ => 1).continuous.continuousAt.comp h
  have h1 : ∀ᶠ t in 𝓝 (0 : ℝ), ContDiffAt ℝ (n + 1) g t := hg.eventually (by exact_mod_cast WithTop.coe_ne_top)
  have h2 : ∀ᶠ t in 𝓝 (0 : ℝ), |iteratedDeriv (n + 1) g t| < |iteratedDeriv (n + 1) g 0| + 1 := hc.abs.eventually (gt_mem_nhds (by linarith))
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff.mp (h1.and h2)
  refine IsBigO.of_bound ((|iteratedDeriv (n + 1) g 0| + 1) / (n + 1)!) ?_
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hε] with h hh
  have hs : ∀ t ∈ uIcc 0 h, dist t 0 < ε := fun t ht => by
    rw [Real.dist_eq, sub_zero]
    have h3 : |h| < ε := by simpa [Real.dist_eq] using hh
    have h4 := abs_sub_left_of_mem_uIcc ht
    simp only [sub_zero] at h4
    exact h4.trans_lt h3
  obtain ⟨ξ, hξ, e⟩ := lagr (n := n) fun t ht => (hb (hs t ht)).1
  simp only [sub_zero] at e
  rw [e, add_sub_cancel_left, norm_mul, Real.norm_eq_abs, abs_div, abs_of_pos (show (0 : ℝ) < ((n + 1)! : ℕ) by positivity)]
  exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (hb (hs ξ hξ)).2.le (by positivity)) (norm_nonneg _)

/-- Gladka rešitev v okolici τ: f je dvakrat zvezno odvedljiva, y pa reši y' = f(t, y) na odprti množici S, ki vsebuje τ. -/
def Lok (f : ℝ → ℝ → ℝ) (y : ℝ → ℝ) (S : Set ℝ) (τ : ℝ) : Prop :=
  ContDiff ℝ 2 (fun p : ℝ × ℝ => f p.1 p.2) ∧ IsOpen S ∧ τ ∈ S ∧ ∀ t ∈ S, HasDerivAt y (f t (y t)) t

/-- Parcialni odvod po času. -/
noncomputable def ft (f : ℝ → ℝ → ℝ) (t y : ℝ) : ℝ := deriv (fun s => f s y) t

/-- Parcialni odvod po y. -/
noncomputable def fy (f : ℝ → ℝ → ℝ) (t y : ℝ) : ℝ := deriv (f t) y

/-- pomozno -/
theorem parc {f : ℝ → ℝ → ℝ} (hf : ContDiff ℝ 2 fun p : ℝ × ℝ => f p.1 p.2) {u v : ℝ → ℝ} {u' v' s : ℝ} (hu : HasDerivAt u u' s) (hv : HasDerivAt v v' s) :
    HasDerivAt (fun s => f (u s) (v s)) (u' * ft f (u s) (v s) + v' * fy f (u s) (v s)) s := by
  have hd := (hf.differentiable (by norm_num) (u s, v s)).hasFDerivAt
  set D := fderiv ℝ (fun p : ℝ × ℝ => f p.1 p.2) (u s, v s)
  have h1 : HasDerivAt (fun r => f r (v s)) (D (1, 0)) (u s) :=
    hd.comp_hasDerivAt (f := fun r => (r, v s)) (u s) ((hasDerivAt_id (u s)).prodMk (hasDerivAt_const (u s) (v s)))
  have h2 : HasDerivAt (f (u s)) (D (0, 1)) (v s) :=
    hd.comp_hasDerivAt (f := fun r => (u s, r)) (v s) ((hasDerivAt_const (v s) (u s)).prodMk (hasDerivAt_id (v s)))
  have h3 : HasDerivAt (fun s => f (u s) (v s)) (D (u', v')) s := hd.comp_hasDerivAt (f := fun s => (u s, v s)) s (hu.prodMk hv)
  refine h3.congr_deriv ?_
  rw [show ft f (u s) (v s) = D (1, 0) from h1.deriv, show fy f (u s) (v s) = D (0, 1) from h2.deriv,
    show (u', v') = u' • ((1, 0) : ℝ × ℝ) + v' • ((0, 1) : ℝ × ℝ) by simp, map_add, map_smul, map_smul]; rfl

/-- Razlaga 5: po verižnem pravilu je y'' = f_t + f_y·f.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#drugi-odvod
besedilo: »Odvod rešitve po verižnem pravilu je $y'' = f_t + f_yf$, kjer sta $f_t$ in $f_y$ parcialna odvoda.« -/
theorem drugi_odvod {f : ℝ → ℝ → ℝ} {y : ℝ → ℝ} {S : Set ℝ} {τ : ℝ} (H : Lok f y S τ) :
    HasDerivAt (fun t => f t (y t)) (ft f τ (y τ) + fy f τ (y τ) * f τ (y τ)) τ ∧ iteratedDeriv 2 y τ = ft f τ (y τ) + fy f τ (y τ) * f τ (y τ) := by
  have h1 : HasDerivAt (fun t => f t (y t)) (ft f τ (y τ) + fy f τ (y τ) * f τ (y τ)) τ :=
    (parc H.1 (hasDerivAt_id τ) (H.2.2.2 τ H.2.2.1)).congr_deriv (by simp only [id]; ring)
  refine ⟨h1, ?_⟩
  have h2 : deriv y =ᶠ[𝓝 τ] fun t => f t (y t) := by
    filter_upwards [H.2.1.mem_nhds H.2.2.1] with t ht using (H.2.2.2 t ht).deriv
  rw [iteratedDeriv_succ, iteratedDeriv_one, h2.deriv_eq, h1.deriv]

/-- pomozno -/
theorem lok1 : Lok (fun _ y => y) exp univ 0 := ⟨by fun_prop, isOpen_univ, mem_univ _, fun t _ => Real.hasDerivAt_exp t⟩

example := drugi_odvod lok1

/-- pomozno -/
theorem glad {f : ℝ → ℝ → ℝ} {y : ℝ → ℝ} {S : Set ℝ} {τ : ℝ} (H : Lok f y S τ) : ContDiffOn ℝ 3 y S := by
  obtain ⟨hf, hS, _, hy⟩ := H
  have hd : DifferentiableOn ℝ y S := fun t ht => (hy t ht).differentiableAt.differentiableWithinAt
  have st : ∀ m : ℕ, m ≤ 2 → ContDiffOn ℝ m y S → ContDiffOn ℝ ((m : ℕ) + 1 : ℕ) y S := by
    intro m hm h
    push_cast
    rw [contDiffOn_succ_iff_deriv_of_isOpen hS]
    refine ⟨hd, fun h => absurd h (by exact_mod_cast WithTop.coe_ne_top), ?_⟩
    have h1 : ContDiffOn ℝ m (fun t => f t (y t)) S :=
      (hf.of_le (by exact_mod_cast hm)).comp_contDiffOn (f := fun t => (t, y t)) (contDiffOn_id.prodMk h)
    exact h1.congr fun t ht => (hy t ht).deriv
  have h0 : ContDiffOn ℝ (0 : ℕ) y S := by simpa using hd.continuousOn
  exact_mod_cast st 2 le_rfl (st 1 (by norm_num) (st 0 (by norm_num) h0))

/-- Razlaga 5: y(τ + h) = y + hf + h²/2·(f_t + f_y f) + O(h³).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#razvoj-resitve
besedilo: »\begin{aligned} y(t_{n+1}) = {} & y + hf + \frac{h^2}{2}(f_t + f_yf) \\ & + O(h^3) \end{aligned}« -/
theorem razvoj_resitve {f : ℝ → ℝ → ℝ} {y : ℝ → ℝ} {S : Set ℝ} {τ : ℝ} (H : Lok f y S τ) :
    (fun h => y (τ + h) - (y τ + h * f τ (y τ) + h ^ 2 / 2 * (ft f τ (y τ) + fy f τ (y τ) * f τ (y τ)))) =O[𝓝 0] fun h => h ^ 3 := by
  have hc : ContDiffAt ℝ 3 (fun h => y (τ + h)) 0 := by
    have h1 : ContDiffAt ℝ 3 y (τ + 0) := by rw [add_zero]; exact (glad H).contDiffAt (H.2.1.mem_nhds H.2.2.1)
    exact h1.comp (0 : ℝ) (contDiffAt_const.add contDiffAt_id)
  have h2 := tayO (n := 2) (by exact_mod_cast hc)
  refine h2.congr_left fun h => ?_
  have e1 : iteratedDeriv 1 (fun h => y (τ + h)) 0 = f τ (y τ) := by
    rw [iteratedDeriv_comp_const_add]; simp only [add_zero]; rw [iteratedDeriv_one]; exact (H.2.2.2 τ H.2.2.1).deriv
  have e2 : iteratedDeriv 2 (fun h => y (τ + h)) 0 = ft f τ (y τ) + fy f τ (y τ) * f τ (y τ) := by
    rw [iteratedDeriv_comp_const_add]; simp only [add_zero]; exact (drugi_odvod H).2
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one, e1, e2, iteratedDeriv_zero]
  norm_num [Nat.factorial]; ring

example := razvoj_resitve lok1

/-- Razlaga 5: k₂ = f + ah(f_t + f_y f) + O(h²).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#razvoj-naklona
besedilo: »Razvijemo še $k_2 = f + ah(f_t + f_yf) + O(h^2)$ in vstavimo:« -/
theorem razvoj_naklona {f : ℝ → ℝ → ℝ} (hf : ContDiff ℝ 2 fun p : ℝ × ℝ => f p.1 p.2) (a τ u : ℝ) :
    (fun h => f (τ + a * h) (u + a * h * f τ u) - (f τ u + a * h * (ft f τ u + fy f τ u * f τ u))) =O[𝓝 0] fun h => h ^ 2 := by
  have hc : ContDiffAt ℝ 2 (fun h => f (τ + a * h) (u + a * h * f τ u)) 0 :=
    (hf.comp (f := fun h : ℝ => (τ + a * h, u + a * h * f τ u)) (by fun_prop)).contDiffAt
  have h2 := tayO (n := 1) (by exact_mod_cast hc)
  refine h2.congr_left fun h => ?_
  have d1 : HasDerivAt (fun h => τ + a * h) a 0 := by simpa using ((hasDerivAt_id (0 : ℝ)).const_mul a).const_add τ
  have d2 : HasDerivAt (fun h => u + a * h * f τ u) (a * f τ u) 0 := by simpa using (((hasDerivAt_id (0 : ℝ)).const_mul a).mul_const (f τ u)).const_add u
  have e1 := (parc hf d1 d2).deriv
  rw [Finset.sum_range_succ, Finset.sum_range_one, iteratedDeriv_one, e1, iteratedDeriv_zero]
  norm_num; ring

example := razvoj_naklona (f := fun _ y => y) (by fun_prop) 1 0 1

/-- Razlaga 5: korak z dvema naklonoma se s pravo rešitvijo za vse dvakrat zvezno odvedljive f ujema do O(h³) natanko pri b₁ + b₂ = 1 in ab₂ = 1/2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#pogoji-reda-dva
besedilo: »b_1 + b_2 = 1, \qquad ab_2 = \frac{1}{2}« -/
theorem pogoji_reda_dva (a b₁ b₂ : ℝ) :
    (∀ f y S τ, Lok f y S τ → (fun h => y (τ + h) - kP a b₁ b₂ f h τ (y τ)) =O[𝓝 0] fun h => h ^ 3) ↔ b₁ + b₂ = 1 ∧ a * b₂ = 1 / 2 := by
  have lim : ∀ (p q r : ℝ), (fun h : ℝ => p * h + q * h ^ 2) =O[𝓝 0] (fun h => h ^ 3) → p = 0 ∧ q = 0 := by
    intro p q _ H
    have g0 : (fun h : ℝ => h ^ 3) =o[𝓝 0] fun h => h := by simpa using isLittleO_pow_pow (𝕜 := ℝ) (show 1 < 3 by norm_num)
    have g1 : (fun h : ℝ => h ^ 3) =o[𝓝 0] fun h => h ^ 2 := isLittleO_pow_pow (by norm_num)
    have g2 : (fun h : ℝ => h ^ 2) =o[𝓝 0] fun h => h := by simpa using isLittleO_pow_pow (𝕜 := ℝ) (show 1 < 2 by norm_num)
    have k : ∀ (c : ℝ) (m : ℕ), (fun h : ℝ => c * h ^ m) =o[𝓝 0] (fun h => h ^ m) → c = 0 := by
      intro c m hc
      have h1 : (fun h : ℝ => c * h ^ m) =o[𝓝[≠] 0] (fun h => h ^ m) := hc.mono nhdsWithin_le_nhds
      have h2 := h1.tendsto_div_nhds_zero
      have h3 : Tendsto (fun h : ℝ => c * h ^ m / h ^ m) (𝓝[≠] 0) (𝓝 c) :=
        tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with h hh; rw [mul_div_cancel_right₀ _ (pow_ne_zero _ hh)])
      exact tendsto_nhds_unique h3 h2
    have hp : p = 0 := by
      refine k p 1 ?_
      have := (H.trans_isLittleO g0).sub (g2.const_mul_left q)
      refine (this.congr_left fun h => by ring).trans_isBigO (by simpa using isBigO_refl _ _)
    refine ⟨hp, k q 2 ?_⟩
    refine (H.trans_isLittleO g1).congr_left fun h => by rw [hp]; ring
  constructor
  · intro H
    have h1 := H (fun _ _ => 1) (fun t => t) univ 0 ⟨by fun_prop, isOpen_univ, mem_univ _, fun t _ => hasDerivAt_id t⟩
    have h2 := H (fun t _ => t) (fun t => t ^ 2 / 2) univ 0 ⟨by fun_prop, isOpen_univ, mem_univ _, fun t _ => by
      refine ((hasDerivAt_pow 2 t).div_const 2).congr_deriv ?_
      norm_num⟩
    have l1 := lim (1 - (b₁ + b₂)) 0 0 (h1.congr_left fun h => by simp only [kP, smul_eq_mul]; ring)
    have l2 := lim 0 (1 / 2 - a * b₂) 0 (h2.congr_left fun h => by simp only [kP, smul_eq_mul]; ring)
    exact ⟨by linarith [l1.1], by linarith [l2.2]⟩
  · rintro ⟨h1, h2⟩ f y S τ H
    have r1 := razvoj_resitve H
    have r2 := ((isBigO_refl (fun h : ℝ => h) (𝓝 0)).mul (razvoj_naklona H.1 a τ (y τ))).const_mul_left b₂
    have r3 := r1.sub (r2.trans (isBigO_of_le _ fun h => le_of_eq (by congr 1; ring)))
    refine r3.congr_left fun h => ?_
    simp only [kP, smul_eq_mul]
    linear_combination h * f τ (y τ) * h1 + h ^ 2 * (ft f τ (y τ) + fy f τ (y τ) * f τ (y τ)) * h2

example := (pogoji_reda_dva 1 (1 / 2) (1 / 2)).mpr (by norm_num) _ _ _ _ lok1

/-- Razlaga 4 in 5: Heunova lokalna napaka je O(h³); predpis z a = b₁ = b₂ = 1/2 tega nima, ker je ab₂ = 1/4.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#heun-red-dva
besedilo: »Ne, ker je $ab_2 = \frac{1}{4}$.« -/
theorem heun_red_dva : (∀ f y S τ, Lok f y S τ → (fun h => y (τ + h) - kH f h τ (y τ)) =O[𝓝 0] fun h => h ^ 3) ∧ (1 / 2 * (1 / 2) : ℝ) = 1 / 4 ∧
    ¬ ∀ f y S τ, Lok f y S τ → (fun h => y (τ + h) - kP (1 / 2) (1 / 2) (1 / 2) f h τ (y τ)) =O[𝓝 0] fun h => h ^ 3 := by
  refine ⟨fun f y S τ H => ?_, by norm_num, fun H => ?_⟩
  · refine ((pogoji_reda_dva 1 (1 / 2) (1 / 2)).mpr (by norm_num) f y S τ H).congr_left fun h => ?_
    rw [(posebni_primeri f h τ (y τ)).1]
  · have := ((pogoji_reda_dva _ _ _).mp H).2; norm_num at this

example := heun_red_dva.1 _ _ _ _ lok1

/-! ## RK4 -/

/-- Razlaga 6: če je f odvisna samo od t, sta srednja naklona enaka in RK4 je Simpsonovo pravilo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#rk4-simpson
besedilo: »Če je $f$ odvisna samo od $t$, sta srednja naklona enaka in dobimo Simpsonovo pravilo z utežmi $1, 4, 1$.« -/
theorem rk4_simpson (g : ℝ → ℝ) (h t y : ℝ) : n2 (fun s _ => g s) h t y = n3 (fun s _ => g s) h t y ∧
    kR (fun s _ => g s) h t y = y + h / 6 * (g t + 4 * g (t + h / 2) + g (t + h)) := by
  refine ⟨rfl, ?_⟩
  simp only [kR, n1, n2, n3, n4, smul_eq_mul]; ring

/-- Razlaga 6: nakloni −4; −3; −3,25; −2,375 in y₁ ≈ 4,8542; prava vrednost je 4,8522.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#rk4-hlapi
besedilo: »Pri hlapih s $h = 1$ so nakloni $-4$; $-3$; $-3{,}25$ in $-2{,}375$, zato je $y_1 \approx 4{,}8542$. Prava vrednost je $4{,}8522$.« -/
theorem rk4_hlapi : n1 fH 1 0 8 = -4 ∧ n2 fH 1 0 8 = -3 ∧ n3 fH 1 0 8 = -3.25 ∧ n4 fH 1 0 8 = -2.375 ∧ |pr (kR fH) 1 0 8 1 - 4.8542| < 0.00005 ∧ |8 * exp (-0.5) - 4.8522| < 0.00005 := by
  have h := em2
  refine ⟨by norm_num [n1, fH], by norm_num [n1, n2, fH], by norm_num [n1, n2, n3, fH], by norm_num [n1, n2, n3, n4, fH], ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num [pr, kR, n1, n2, n3, n4, fH]
  · rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Funkcija stabilnosti metode RK4. -/
noncomputable def Rz (z : ℝ) : ℝ := 1 - z + z ^ 2 / 2 - z ^ 3 / 6 + z ^ 4 / 24

/-- pomozno -/
theorem prF {Φ : ℝ → ℝ → ℝ → ℝ} {h q : ℝ} (H : ∀ t y, Φ h t y = q * y) (t₀ y₀ : ℝ) (n : ℕ) : pr Φ h t₀ y₀ n = q ^ n * y₀ := by
  induction n with
  | zero => simp [pr]
  | succ n ih => rw [pr, H, ih, pow_succ]; ring

/-- Naloga 3 a in Bolj natančno: Euler, Heun in RK4 pri y' = −λy pomnožijo yₙ z 1 − z, 1 − z + z²/2 in R(z), z = hλ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#faktorji
besedilo: »Zato je $y_{n+1} = y_n - \frac{z}{2}(2 - z)y_n$, faktor je $1 - z + \frac{z^2}{2}$.« -/
theorem faktorji (l h t y : ℝ) : kE (fL l) h t y = (1 - h * l) * y ∧ kH (fL l) h t y = y - h * l / 2 * (2 - h * l) * y ∧
    kH (fL l) h t y = (1 - h * l + (h * l) ^ 2 / 2) * y ∧ kR (fL l) h t y = Rz (h * l) * y := by
  simp only [kE, kH, kR, n1, n2, n3, n4, fL, Rz, smul_eq_mul]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- pomozno -/
theorem fHL : fH = fL 0.5 := by ext t y; unfold fH fL; ring

/-- pomozno -/
theorem prE (l h t₀ y₀ : ℝ) (n : ℕ) : pr (kE (fL l)) h t₀ y₀ n = (1 - h * l) ^ n * y₀ := prF (fun t y => (faktorji l h t y).1) _ _ _
/-- pomozno -/
theorem prH (l h t₀ y₀ : ℝ) (n : ℕ) : pr (kH (fL l)) h t₀ y₀ n = (1 - h * l + (h * l) ^ 2 / 2) ^ n * y₀ := prF (fun t y => (faktorji l h t y).2.2.1) _ _ _
/-- pomozno -/
theorem prR (l h t₀ y₀ : ℝ) (n : ℕ) : pr (kR (fL l)) h t₀ y₀ n = Rz (h * l) ^ n * y₀ := prF (fun t y => (faktorji l h t y).2.2.2) _ _ _

/-- pomozno -/
theorem okr {x r d a : ℝ} (h1 : x - 8 * 0.367879441 < r + d) (h2 : r - d < x - 8 * 0.367879442) (ha : a = 8 * exp (-1)) : |(x - a) - r| < d := by
  rw [ha, abs_lt]; constructor <;> linarith [em1.1, em1.2]

/-- Razlaga 6, tabela: napake po dveh urah pri h = 1 (Euler in Heun po predznaku −0,94 in +0,18).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#tabela-h1
besedilo: »| $1$ | $0{,}94$ | $0{,}18$ | $0{,}0023$ |« -/
theorem tabela_h1 : |(8 * exp (-1) - pr (kE fH) 1 0 8 2) - 0.94| < 0.005 ∧ |(pr (kH fH) 1 0 8 2 - 8 * exp (-1)) - 0.18| < 0.005 ∧ |(pr (kR fH) 1 0 8 2 - 8 * exp (-1)) - 0.0023| < 0.00005 := by
  rw [fHL, prE, prH, prR]
  refine ⟨?_, okr (by norm_num) (by norm_num) rfl, okr (by norm_num [Rz]) (by norm_num [Rz]) rfl⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith [em1.1, em1.2]

/-- Razlaga 6, tabela: napake po dveh urah pri h = 0,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#tabela-h05
besedilo: »| $0{,}5$ | $0{,}41$ | $0{,}037$ | $0{,}00012$ |« -/
theorem tabela_h05 : |(8 * exp (-1) - pr (kE fH) 0.5 0 8 4) - 0.41| < 0.005 ∧ |(pr (kH fH) 0.5 0 8 4 - 8 * exp (-1)) - 0.037| < 0.0005 ∧ |(pr (kR fH) 0.5 0 8 4 - 8 * exp (-1)) - 0.00012| < 0.000005 := by
  rw [fHL, prE, prH, prR]
  refine ⟨?_, okr (by norm_num) (by norm_num) rfl, okr (by norm_num [Rz]) (by norm_num [Rz]) rfl⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith [em1.1, em1.2]

/-- Razlaga 6, tabela: napake po dveh urah pri h = 0,25.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#tabela-h025
besedilo: »| $0{,}25$ | $0{,}19$ | $0{,}0084$ | $0{,}0000066$ |« -/
theorem tabela_h025 : |(8 * exp (-1) - pr (kE fH) 0.25 0 8 8) - 0.19| < 0.005 ∧ |(pr (kH fH) 0.25 0 8 8 - 8 * exp (-1)) - 0.0084| < 0.00005 ∧ |(pr (kR fH) 0.25 0 8 8 - 8 * exp (-1)) - 0.0000066| < 0.00000005 := by
  rw [fHL, prE, prH, prR]
  refine ⟨?_, okr (by norm_num) (by norm_num) rfl, okr (by norm_num [Rz]) (by norm_num [Rz]) rfl⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith [em1.1, em1.2]

/-- Razlaga 6, preizkus: RK4 z enim korakom na uro (napaka 0,0023) premaga Eulerja s štirimi (0,19).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#rk4-premaga-eulerja
besedilo: »Kljub temu RK4 z enim samim korakom na uro premaga Eulerja s štirimi.« -/
theorem rk4_premaga_eulerja : |pr (kR fH) 1 0 8 2 - 8 * exp (-1)| < |pr (kE fH) 0.25 0 8 8 - 8 * exp (-1)| := by
  have h1 := abs_lt.mp tabela_h1.2.2
  have h2 := abs_lt.mp tabela_h025.1
  rw [abs_of_pos (by linarith [h1.1]), abs_of_neg (by linarith [h2.1])]; linarith [h1.2, h2.1]

/-- Razlaga 6, pod tabelo: razmerja točnih napak hlapov po dveh urah ob obeh razpolovitvah (1 → 0,5 → 0,25): Euler med 2 in 2,4, Heun med 4 in 5, RK4 med 16 in 20.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#razpolovitev-hlapi
besedilo: »Ko korak razpolovimo, se napaka zmanjša približno $2$-krat, $4$-krat oziroma $16$-krat, kar je $2^p$.« -/
theorem razpolovitev_hlapi {a : ℝ} (ha : a = 8 * exp (-1)) :
    (2 * (a - pr (kE fH) 0.5 0 8 4) < a - pr (kE fH) 1 0 8 2 ∧ a - pr (kE fH) 1 0 8 2 < 2.4 * (a - pr (kE fH) 0.5 0 8 4)) ∧
    (2 * (a - pr (kE fH) 0.25 0 8 8) < a - pr (kE fH) 0.5 0 8 4 ∧ a - pr (kE fH) 0.5 0 8 4 < 2.4 * (a - pr (kE fH) 0.25 0 8 8)) ∧
    (4 * (pr (kH fH) 0.5 0 8 4 - a) < pr (kH fH) 1 0 8 2 - a ∧ pr (kH fH) 1 0 8 2 - a < 5 * (pr (kH fH) 0.5 0 8 4 - a)) ∧
    (4 * (pr (kH fH) 0.25 0 8 8 - a) < pr (kH fH) 0.5 0 8 4 - a ∧ pr (kH fH) 0.5 0 8 4 - a < 5 * (pr (kH fH) 0.25 0 8 8 - a)) ∧
    (16 * (pr (kR fH) 0.5 0 8 4 - a) < pr (kR fH) 1 0 8 2 - a ∧ pr (kR fH) 1 0 8 2 - a < 20 * (pr (kR fH) 0.5 0 8 4 - a)) ∧
    (16 * (pr (kR fH) 0.25 0 8 8 - a) < pr (kR fH) 0.5 0 8 4 - a ∧ pr (kR fH) 0.5 0 8 4 - a < 20 * (pr (kR fH) 0.25 0 8 8 - a)) := by
  have h1 : 8 * 0.367879441 < a := by rw [ha]; linarith [em1.1]
  have h2 : a < 8 * 0.367879442 := by rw [ha]; linarith [em1.2]
  rw [fHL]
  simp only [prE, prH, prR, Rz]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> norm_num at h1 h2 ⊢ <;> linarith

example := razpolovitev_hlapi (a := 8 * exp (-1)) rfl

/-- pomozno -/
theorem tel {a b : ℝ} (ha : |a| ≤ 1) (hb : |b| ≤ 1) (n : ℕ) : |a ^ n - b ^ n| ≤ n * |a - b| := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc |a ^ (n + 1) - b ^ (n + 1)| = |a ^ n * (a - b) + (a ^ n - b ^ n) * b| := by congr 1; ring
      _ ≤ |a| ^ n * |a - b| + |a ^ n - b ^ n| * |b| := (abs_add_le _ _).trans (by rw [abs_mul, abs_mul, abs_pow])
      _ ≤ 1 * |a - b| + n * |a - b| * 1 := add_le_add (mul_le_mul_of_nonneg_right (pow_le_one₀ (abs_nonneg _) ha) (abs_nonneg _))
          (mul_le_mul ih hb (abs_nonneg _) (by positivity))
      _ = _ := by push_cast; ring

/-- pomozno -/
theorem glob {R : ℝ → ℝ} {p : ℕ} {c : ℝ} (h1 : ∀ z, 0 ≤ z → z ≤ 1 → |R z| ≤ 1) (h2 : ∀ z, 0 ≤ z → z ≤ 1 → |R z - exp (-z)| ≤ c * z ^ (p + 1))
    {l h y₀ : ℝ} {n : ℕ} (hz : 0 ≤ h * l) (hz1 : h * l ≤ 1) : |R (h * l) ^ n * y₀ - y₀ * exp (-(l * (n * h)))| ≤ c * |y₀| * (l * (n * h)) * (h * l) ^ p := by
  have e : exp (-(l * (n * h))) = exp (-(h * l)) ^ n := by rw [← Real.exp_nat_mul]; congr 1; ring
  have h3 := tel (h1 _ hz hz1) (show |exp (-(h * l))| ≤ 1 by rw [abs_of_pos (Real.exp_pos _)]; exact Real.exp_le_one_iff.mpr (by linarith)) n
  rw [e]
  calc _ = |y₀| * |R (h * l) ^ n - exp (-(h * l)) ^ n| := by rw [← abs_mul]; congr 1; ring
    _ ≤ |y₀| * (n * (c * (h * l) ^ (p + 1))) := mul_le_mul_of_nonneg_left (h3.trans (mul_le_mul_of_nonneg_left (h2 _ hz hz1) (by positivity))) (abs_nonneg _)
    _ = _ := by ring

/-- pomozno -/
theorem Rmeje {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) : |1 - z| ≤ 1 ∧ |1 - z + z ^ 2 / 2| ≤ 1 ∧ |Rz z| ≤ 1 := by
  have h2 : z ^ 2 ≤ z := by nlinarith
  have h3 : 0 ≤ z ^ 3 := by positivity
  have h4 : z ^ 4 ≤ z ^ 3 := by nlinarith [mul_nonneg h3 (sub_nonneg.mpr h1)]
  have h5 : z ^ 3 ≤ z := by nlinarith [mul_nonneg h0 (sub_nonneg.mpr h2)]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> (try unfold Rz) <;> nlinarith [sq_nonneg z]

/-- pomozno -/
theorem Rred {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) : |(1 - z) - exp (-z)| ≤ 1 * z ^ (1 + 1) ∧ |(1 - z + z ^ 2 / 2) - exp (-z)| ≤ 1 * z ^ (2 + 1) ∧ |Rz z - exp (-z)| ≤ 1 * z ^ (4 + 1) := by
  have hz : |-z| = z := by rw [abs_neg, abs_of_nonneg h0]
  have a := fun (n : ℕ) (hn : 0 < n) => Real.exp_bound (x := -z) (by rw [hz]; exact h1) hn
  have a2 := a 2 (by norm_num); have a3 := a 3 (by norm_num); have a5 := a 5 (by norm_num)
  rw [hz] at a2 a3 a5
  norm_num [Finset.sum_range_succ, Nat.factorial] at a2 a3 a5
  have p2 : 0 ≤ z ^ 2 := by positivity
  have p3 : 0 ≤ z ^ 3 := by positivity
  have p5 : 0 ≤ z ^ 5 := by positivity
  rw [abs_le] at a2 a3 a5
  rw [show z ^ (1 + 1) = z ^ 2 from rfl, show z ^ (2 + 1) = z ^ 3 from rfl, show z ^ (4 + 1) = z ^ 5 from rfl]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> (try unfold Rz) <;> nlinarith [a2.1, a2.2, a3.1, a3.2, a5.1, a5.2]

/-- Razlaga 3 do 6: pri y' = −λy in hλ ≤ 1 je globalna napaka Eulerja, Heuna in RK4 po času tₙ največ |y₀|·λtₙ·(hλ)ᵖ za p = 1, 2, 4.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#redi-preizkusna
besedilo: »Lokalna napaka je zato reda $h^5$, globalna pa $h^4$.« -/
theorem redi_preizkusna {l h : ℝ} (hz : 0 ≤ h * l) (hz1 : h * l ≤ 1) (y₀ : ℝ) (n : ℕ) :
    |pr (kE (fL l)) h 0 y₀ n - y₀ * exp (-(l * (n * h)))| ≤ 1 * |y₀| * (l * (n * h)) * (h * l) ^ 1 ∧
    |pr (kH (fL l)) h 0 y₀ n - y₀ * exp (-(l * (n * h)))| ≤ 1 * |y₀| * (l * (n * h)) * (h * l) ^ 2 ∧
    |pr (kR (fL l)) h 0 y₀ n - y₀ * exp (-(l * (n * h)))| ≤ 1 * |y₀| * (l * (n * h)) * (h * l) ^ 4 := by
  rw [prE, prH, prR]
  exact ⟨glob (R := fun z => 1 - z) (fun z a b => (Rmeje a b).1) (fun z a b => (Rred a b).1) hz hz1,
    glob (R := fun z => 1 - z + z ^ 2 / 2) (fun z a b => (Rmeje a b).2.1) (fun z a b => (Rred a b).2.1) hz hz1,
    glob (R := Rz) (fun z a b => (Rmeje a b).2.2) (fun z a b => (Rred a b).2.2) hz hz1⟩

example := redi_preizkusna (l := 0.5) (h := 1) (by norm_num) (by norm_num) 8 2

/-- Povzetek: Heunov red ni večji od 2 in red RK4 ni večji od 4; pri y' = 3t² oziroma y' = 5t⁴, y(0) = 0 je napaka ob t = 1 s korakom h = 1/n natanko h²/2 oziroma h⁴/24, zato se ob razpolovitvi koraka zmanjša natanko 2²-krat oziroma 2⁴-krat.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#red-ni-vecji
besedilo: »**Red** $p$: ob razpolovitvi koraka se napaka zmanjša približno $2^p$-krat.« -/
theorem red_ni_vecji {n : ℕ} (hn : 0 < n) : pr (kH fun t _ => 3 * t ^ 2) (1 / n) 0 0 n - 1 = (1 / (n : ℝ)) ^ 2 / 2 ∧ pr (kR fun t _ => 5 * t ^ 4) (1 / n) 0 0 n - 1 = (1 / (n : ℝ)) ^ 4 / 24 ∧
    pr (kH fun t _ => 3 * t ^ 2) (1 / n) 0 0 n - 1 = 2 ^ 2 * (pr (kH fun t _ => 3 * t ^ 2) (1 / n / 2) 0 0 (2 * n) - 1) ∧
    pr (kR fun t _ => 5 * t ^ 4) (1 / n) 0 0 n - 1 = 2 ^ 4 * (pr (kR fun t _ => 5 * t ^ 4) (1 / n / 2) 0 0 (2 * n) - 1) := by
  have h1 : ∀ (h : ℝ) (m : ℕ), pr (kH fun t _ => 3 * t ^ 2) h 0 0 m = (m * h) ^ 3 + m * h * (h ^ 2 / 2) := by
    intro h m
    induction m with
    | zero => simp [pr]
    | succ m ih => simp only [pr, kH, ih, smul_eq_mul]; push_cast; ring
  have h2 : ∀ (h : ℝ) (m : ℕ), pr (kR fun t _ => 5 * t ^ 4) h 0 0 m = (m * h) ^ 5 + m * h * (h ^ 4 / 24) := by
    intro h m
    induction m with
    | zero => simp [pr]
    | succ m ih => simp only [pr, (rk4_simpson _ _ _ _).2, ih]; push_cast; ring
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have h3 : ((2 * n : ℕ) : ℝ) * (1 / n / 2) = 1 := by push_cast; field_simp
  rw [h1, h2, h1, h2, h3, mul_one_div_cancel hn']; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

example := red_ni_vecji (n := 3) (by norm_num)

/-- Razlaga 7: če ima y_{h/2} napako E, y_h pa 2ᵖE, je razlika (2ᵖ − 1)E in E = (y_h − y_{h/2})/(2ᵖ − 1); pri p = 4 delimo s 15.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#ocena-napake
besedilo: »Razlika rezultatov je zato približno $(2^p - 1)E$ in« -/
theorem ocena_napake {Y E a b : ℝ} {p : ℕ} (hp : 0 < p) (ha : a = Y + 2 ^ p * E) (hb : b = Y + E) : a - b = (2 ^ p - 1) * E ∧ E = (a - b) / (2 ^ p - 1) ∧ (2 ^ 4 - 1 : ℝ) = 15 := by
  have h1 : a - b = (2 ^ p - 1) * E := by rw [ha, hb]; ring
  have h2 : (2 : ℝ) ^ p - 1 ≠ 0 := by have := one_lt_pow₀ (show (1 : ℝ) < 2 by norm_num) hp.ne'; linarith
  exact ⟨h1, by rw [h1, mul_div_cancel_left₀ _ h2], by norm_num⟩

example := ocena_napake (Y := 1) (E := 1) (a := 17) (b := 2) (p := 4) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7, preizkus: (5,30 − 5,15)/15 = 0,01.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#ocena-napake-zgled
besedilo: »Ocenjena napaka? $\frac{0{,}15}{15} = 0{,}01$.« -/
theorem ocena_napake_zgled : (5.30 - 5.15 : ℝ) = 0.15 ∧ (0.15 / 15 : ℝ) = 0.01 := by norm_num

/-! ## Stabilnost -/

/-- pomozno -/
theorem gre0 {q y₀ : ℝ} (hy : y₀ ≠ 0) : Tendsto (fun n : ℕ => q ^ n * y₀) atTop (𝓝 0) ↔ |q| < 1 := by
  constructor
  · intro h
    have h1 := h.mul_const y₀⁻¹
    simp only [mul_assoc, mul_inv_cancel₀ hy, mul_one, zero_mul] at h1
    exact tendsto_pow_atTop_nhds_zero_iff.mp h1
  · intro h
    simpa using (tendsto_pow_atTop_nhds_zero_of_abs_lt_one h).mul_const y₀

/-- Razlaga 8: Eulerjevi približki za y' = −λy gredo proti 0 natanko tedaj, ko je |1 − hλ| < 1, torej h < 2/λ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#stabilnost-eulerja
besedilo: »Približki pojemajo natanko tedaj, ko je $|1 - h\lambda| < 1$, torej« -/
theorem stabilnost_eulerja {l h y₀ : ℝ} (hl : 0 < l) (hh : 0 < h) (hy : y₀ ≠ 0) : (Tendsto (pr (kE (fL l)) h 0 y₀) atTop (𝓝 0) ↔ |1 - h * l| < 1) ∧ (|1 - h * l| < 1 ↔ h < 2 / l) := by
  constructor
  · rw [show pr (kE (fL l)) h 0 y₀ = fun n => (1 - h * l) ^ n * y₀ from funext fun n => prE _ _ _ _ _]; exact gre0 hy
  · have := mul_pos hh hl
    rw [lt_div_iff₀ hl, abs_lt]; constructor
    · intro h; linarith [h.1]
    · intro h; constructor <;> linarith

example := stabilnost_eulerja (l := 0.5) (h := 1) (y₀ := 8) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 8: pri h > 2/λ zaporedna približka menjata predznak in po velikosti rasteta.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#nestabilni-euler
besedilo: »Pri daljšem koraku približki menjajo predznak in rastejo, čeprav prava rešitev mirno ugaša.« -/
theorem nestabilni_euler {l h y₀ : ℝ} (hl : 0 < l) (hh : 2 / l < h) (hy : y₀ ≠ 0) (n : ℕ) :
    pr (kE (fL l)) h 0 y₀ n * pr (kE (fL l)) h 0 y₀ (n + 1) < 0 ∧ |pr (kE (fL l)) h 0 y₀ n| < |pr (kE (fL l)) h 0 y₀ (n + 1)| := by
  rw [div_lt_iff₀ hl] at hh
  have hq : 1 - h * l < -1 := by linarith
  have hp : (1 - h * l) ^ n * y₀ ≠ 0 := mul_ne_zero (pow_ne_zero _ (by linarith)) hy
  rw [prE, prE, pow_succ, show (1 - h * l) ^ n * (1 - h * l) * y₀ = (1 - h * l) * ((1 - h * l) ^ n * y₀) by ring]
  constructor
  · have := mul_self_pos.mpr hp; nlinarith
  · have h1 : 1 < |1 - h * l| := by rw [abs_of_neg (by linarith)]; linarith
    rw [abs_mul (1 - h * l)]
    exact lt_mul_of_one_lt_left (abs_pos.mpr hp) h1

example := nestabilni_euler (l := 0.5) (h := 5) (y₀ := 8) (by norm_num) (by norm_num) (by norm_num) 0

/-- Naloga 3 c in Razlaga 8: Heunov faktor je ½(z − 1)² + ½ > 0, približki pojemajo natanko za z < 2, torej h < 2/λ.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#stabilnost-heuna
besedilo: »$1 - z + \frac{z^2}{2} = \frac{1}{2}(z - 1)^2 + \frac{1}{2}$ je vedno pozitivno, zato zadošča pogoj $1 - z + \frac{z^2}{2} < 1$.« -/
theorem stabilnost_heuna {l h y₀ : ℝ} (hl : 0 < l) (hh : 0 < h) (hy : y₀ ≠ 0) :
    (∀ z : ℝ, 1 - z + z ^ 2 / 2 = 1 / 2 * (z - 1) ^ 2 + 1 / 2 ∧ 0 < 1 - z + z ^ 2 / 2 ∧ (1 - z + z ^ 2 / 2 < 1 ↔ z * (z / 2 - 1) < 0)) ∧
    (Tendsto (pr (kH (fL l)) h 0 y₀) atTop (𝓝 0) ↔ h < 2 / l) := by
  have h1 : ∀ z : ℝ, 1 - z + z ^ 2 / 2 = 1 / 2 * (z - 1) ^ 2 + 1 / 2 ∧ 0 < 1 - z + z ^ 2 / 2 ∧ (1 - z + z ^ 2 / 2 < 1 ↔ z * (z / 2 - 1) < 0) := fun z =>
    ⟨by ring, by nlinarith [sq_nonneg (z - 1)], by constructor <;> intro h <;> nlinarith⟩
  refine ⟨h1, ?_⟩
  have hz := mul_pos hh hl
  rw [show pr (kH (fL l)) h 0 y₀ = fun n => (1 - h * l + (h * l) ^ 2 / 2) ^ n * y₀ from funext fun n => prH _ _ _ _ _, gre0 hy, abs_of_pos (h1 _).2.1, (h1 _).2.2, lt_div_iff₀ hl]
  constructor
  · intro h'; by_contra hc; linarith [mul_nonneg hz.le (show 0 ≤ h * l / 2 - 1 by linarith)]
  · intro h; exact mul_neg_of_pos_of_neg hz (by linarith)

example := stabilnost_heuna (l := 0.5) (h := 1) (y₀ := 8) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 8 in Bolj natančno: obstaja meja z* med 2,785 in 2,786, da je za z > 0 |R(z)| < 1 natanko pri z < z*.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#stabilnost-rk4
besedilo: »Pogoj $|R(z)| < 1$ velja za $0 < z < 2{,}785$.« -/
theorem stabilnost_rk4 : ∃ m : ℝ, 2.785 < m ∧ m < 2.786 ∧ (∀ z, 0 < z → (|Rz z| < 1 ↔ z < m)) ∧ ∀ l h y₀ : ℝ, 0 < l → 0 < h → y₀ ≠ 0 → (Tendsto (pr (kR (fL l)) h 0 y₀) atTop (𝓝 0) ↔ h < m / l) := by
  set g : ℝ → ℝ := fun z => z ^ 3 - 4 * z ^ 2 + 12 * z - 24 with hg
  have mono : StrictMono g := fun a b hab => by
    simp only [hg]
    nlinarith [mul_pos (sub_pos.mpr hab) (show 0 < a ^ 2 + a * b + b ^ 2 - 4 * (a + b) + 12 by nlinarith [sq_nonneg (a + b - 8 / 3), sq_nonneg (a - b)])]
  obtain ⟨m, hm, h0⟩ := intermediate_value_Ioo (show (2.785 : ℝ) ≤ 2.786 by norm_num) (f := g) (by simp only [hg]; fun_prop) (show (0 : ℝ) ∈ Ioo (g 2.785) (g 2.786) by simp only [hg]; constructor <;> norm_num)
  have h1 : ∀ z, 0 < z → (|Rz z| < 1 ↔ z < m) := by
    intro z hz
    have hp : 0 < Rz z := by
      have : Rz z = (z ^ 2 / 2 - z) ^ 2 / 6 + (z ^ 2 / 3 - z + 1) := by unfold Rz; ring
      rw [this]; nlinarith [sq_nonneg (z ^ 2 / 2 - z), sq_nonneg (z - 3 / 2)]
    have e : Rz z - 1 = z / 24 * g z := by simp only [hg]; unfold Rz; ring
    rw [abs_of_pos hp, ← mono.lt_iff_lt (a := z) (b := m), h0, ← sub_neg, e]
    constructor
    · intro h; by_contra hc; have := mul_nonneg (show 0 ≤ z / 24 by positivity) (not_lt.mp hc); linarith
    · intro h; exact mul_neg_of_pos_of_neg (by positivity) h
  refine ⟨m, hm.1, hm.2, h1, fun l h y₀ hl hh hy => ?_⟩
  rw [show pr (kR (fL l)) h 0 y₀ = fun n => Rz (h * l) ^ n * y₀ from funext fun n => prR _ _ _ _ _, gre0 hy, h1 _ (mul_pos hh hl), lt_div_iff₀ hl]

/-- pomozno -/
theorem stabilnost_rk4_izpolnljivo : ∃ m : ℝ, 2.785 < m ∧ (Tendsto (pr (kR (fL 0.5)) 1 0 8) atTop (𝓝 0) ↔ 1 < m / 0.5) := by
  obtain ⟨m, h1, _, _, h⟩ := stabilnost_rk4
  exact ⟨m, h1, h 0.5 1 8 (by norm_num) (by norm_num) (by norm_num)⟩

/-- Razlaga 8 in Naloga 3 a: enačba yₙ₊₁ = yₙ + h·(−λyₙ₊₁) ima edino rešitev yₙ/(1 + hλ); zaporedje pojema pri vsakem h > 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#implicitni-euler
besedilo: »Pri preizkusni enačbi je $y_{n+1} = \frac{y_n}{1 + h\lambda}$, kar pojema pri vsakem $h > 0$.« -/
theorem implicitni_euler {l h : ℝ} (hl : 0 < l) (hh : 0 < h) : (∀ t u v : ℝ, v = u + h * fL l t v ↔ v = u / (1 + h * l)) ∧
    ∀ w : ℕ → ℝ, (∀ n, w (n + 1) = w n / (1 + h * l)) → Tendsto w atTop (𝓝 0) := by
  have hp := mul_pos hh hl
  constructor
  · intro t u v; unfold fL; rw [eq_div_iff (by linarith)]; constructor <;> intro h <;> linarith
  · intro w hw
    have h1 : ∀ n, w n = (1 / (1 + h * l)) ^ n * w 0 := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [hw, ih, pow_succ]; ring
    rw [funext h1]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (show 0 ≤ 1 / (1 + h * l) by positivity) (by rw [div_lt_one (by linarith)]; linarith)).mul_const (w 0)

example := (implicitni_euler (l := 1) (h := 1) (by norm_num) (by norm_num)).2 (fun n => (1 / 2) ^ n) (fun n => by rw [pow_succ]; ring)

/-- Razlaga 8, premisli: pri λ = 0,5 in h = 5 je faktor −1,5 in dobimo 8, −12, 18, −27.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#dolg-korak
besedilo: »Faktor je $1 - 2{,}5 = -1{,}5$, zato dobimo $8;\ -12;\ 18;\ -27$.« -/
theorem dolg_korak : (1 - 5 * 0.5 : ℝ) = -1.5 ∧ pr (kE fH) 5 0 8 0 = 8 ∧ pr (kE fH) 5 0 8 1 = -12 ∧ pr (kE fH) 5 0 8 2 = 18 ∧ pr (kE fH) 5 0 8 3 = -27 := by
  norm_num [pr, kE, fH]

/-- Razlaga 9: x'' = −4x je enakovredna sistemu x' = v, v' = −4x.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#drugi-red-sistem
besedilo: »Za nihalo na vzmeti $x'' = -4x$ uvedemo hitrost $v = x'$ in dobimo $x' = v$, $v' = -4x$.« -/
theorem drugi_red_sistem (x : ℝ → ℝ) : (Differentiable ℝ x ∧ ∀ t, HasDerivAt (deriv x) (-4 * x t) t) ↔ ∃ v : ℝ → ℝ, ∀ t, HasDerivAt x (v t) t ∧ HasDerivAt v (-4 * x t) t := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨deriv x, fun t => ⟨(h1 t).hasDerivAt, h2 t⟩⟩
  · rintro ⟨v, h⟩
    have : deriv x = v := funext fun t => (h t).1.deriv
    exact ⟨fun t => (h t).1.differentiableAt, fun t => by rw [this]; exact (h t).2⟩

/-- Razlaga 9, preizkus: rešitev sistema x' = v, v' = −4x je določena z začetno lego in hitrostjo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#dve-zacetni-vrednosti
besedilo: »Dve, lego in hitrost.« -/
theorem dve_zacetni_vrednosti {x v u w : ℝ → ℝ} (h1 : ∀ t, HasDerivAt x (v t) t ∧ HasDerivAt v (-4 * x t) t) (h2 : ∀ t, HasDerivAt u (w t) t ∧ HasDerivAt w (-4 * u t) t)
    (hx : x 0 = u 0) (hv : v 0 = w 0) : x = u ∧ v = w := by
  have hd : ∀ t, HasDerivAt (fun t => 4 * (x t - u t) ^ 2 + (v t - w t) ^ 2) 0 t := fun t => by
    refine (((((h1 t).1.sub (h2 t).1).pow 2).const_mul 4).add (((h1 t).2.sub (h2 t).2).pow 2)).congr_deriv ?_
    norm_num; ring
  have hc : ∀ t, 4 * (x t - u t) ^ 2 + (v t - w t) ^ 2 = 0 := fun t => by
    have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
    simpa [hx, hv] using this
  constructor <;> ext t
  · have := hc t
    have h3 : x t - u t = 0 := by apply pow_eq_zero_iff (two_ne_zero) |>.mp; nlinarith [sq_nonneg (x t - u t), sq_nonneg (v t - w t)]
    linarith
  · have := hc t
    have h3 : v t - w t = 0 := by apply pow_eq_zero_iff (two_ne_zero) |>.mp; nlinarith [sq_nonneg (x t - u t), sq_nonneg (v t - w t)]
    linarith

example := dve_zacetni_vrednosti (x := 0) (v := 0) (u := 0) (w := 0) (fun t => ⟨hasDerivAt_const t (0 : ℝ), (hasDerivAt_const t (0 : ℝ)).congr_deriv (by simp)⟩)
  (fun t => ⟨hasDerivAt_const t (0 : ℝ), (hasDerivAt_const t (0 : ℝ)).congr_deriv (by simp)⟩) rfl rfl

/-! ## Primer 1: kondenzator -/

/-- Kondenzator: f(t, u) = (4 − u)/2. -/
noncomputable def fK (_t u : ℝ) : ℝ := (4 - u) / 2

/-- Primer 1, koraki 1 do 3: u₁ = 2, u₂ = 3, u₃ = 3,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer1-koraki
besedilo: »$u_3 = 3 + \frac{4 - 3}{2} = 3{,}5$.« -/
theorem primer1_koraki : pr (kE fK) 1 0 0 1 = 0 + 1 * ((4 - 0) / 2) ∧ pr (kE fK) 1 0 0 1 = 2 ∧ pr (kE fK) 1 0 0 2 = 2 + (4 - 2) / 2 ∧ pr (kE fK) 1 0 0 2 = 3 ∧
    pr (kE fK) 1 0 0 3 = 3 + (4 - 3) / 2 ∧ pr (kE fK) 1 0 0 3 = 3.5 := by
  norm_num [pr, kE, fK]

/-- pomozno -/
theorem em15 : 0.2231301 < exp (-1.5) ∧ exp (-1.5) < 0.2231302 := by
  have e : exp (-1.5) = exp (-1) * exp (-0.5) := by rw [← Real.exp_add]; norm_num
  have h1 := em1; have h2 := em2
  rw [e]
  constructor
  · nlinarith [mul_pos (sub_pos.mpr h1.1) (sub_pos.mpr h2.1)]
  · nlinarith [mul_pos (sub_pos.mpr h1.2) (sub_pos.mpr h2.2), h1.1, h2.1]

/-- Primer 1, koraka 4 in 5: prava rešitev 4(1 − e^(−0,5t)), pri t = 3 približno 3,107, napaka približno 0,393.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer1-napaka
besedilo: »Prava vrednost je $4\,(1 - e^{-1{,}5}) \approx 3{,}107$, zato je $e_3 \approx 3{,}5 - 3{,}107 = 0{,}393$.« -/
theorem primer1_napaka : (∀ t, HasDerivAt (fun t => 4 * (1 - exp (-0.5 * t))) (fK t (4 * (1 - exp (-0.5 * t)))) t) ∧ 4 * (1 - exp (-0.5 * 0)) = 0 ∧
    |4 * (1 - exp (-1.5)) - 3.107| < 0.0005 ∧ |(pr (kE fK) 1 0 0 3 - 4 * (1 - exp (-0.5 * 3))) - 0.393| < 0.0005 := by
  have h := em15
  refine ⟨fun t => ?_, by simp, ?_, ?_⟩
  · refine (((((hasDerivAt_id t).const_mul (-0.5)).exp).const_sub 1).const_mul 4).congr_deriv ?_
    unfold fK; simp only [id]; ring
  · rw [abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [primer1_koraki.2.2.2.2.2, show (-0.5 * 3 : ℝ) = -1.5 by norm_num, abs_lt]; constructor <;> linarith [h.1, h.2]

/-! ## Primer 2: jeklo v peči -/

/-- Vzorec v peči: f(t, T) = 100t − 0,5T. -/
noncomputable def fJ (t T : ℝ) : ℝ := 100 * t - 0.5 * T

/-- Primer 2: prava rešitev je 200t − 400 + 400e^(−t/2), po dveh urah približno 147,2; predpisa 0,5(200t − T) in 100t − 0,5T sta enaka.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer2-prava
besedilo: »Primerjaj s pravo vrednostjo $147{,}2\,\mathrm{K}$.« -/
theorem primer2_prava : (∀ t T : ℝ, 0.5 * (200 * t - T) = fJ t T) ∧ (∀ t, HasDerivAt (fun t => 200 * t - 400 + 400 * exp (-0.5 * t)) (fJ t (200 * t - 400 + 400 * exp (-0.5 * t))) t) ∧
    200 * 0 - 400 + 400 * exp (-0.5 * 0) = 0 ∧ |200 * 2 - 400 + 400 * exp (-0.5 * 2) - 147.2| < 0.05 := by
  refine ⟨fun t T => by unfold fJ; ring, fun t => ?_, by simp, ?_⟩
  · refine ((((hasDerivAt_id t).const_mul 200).sub_const 400).add ((((hasDerivAt_id t).const_mul (-0.5)).exp).const_mul 400)).congr_deriv ?_
    unfold fJ; simp only [id]; ring
  · rw [show (-0.5 * 2 : ℝ) = -1 by norm_num, abs_lt]; constructor <;> linarith [em1.1, em1.2]

/-- Primer 2, korak 1: Euler da T₁ = 0 in T₂ = 100.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer2-euler
besedilo: »Nato $T_2 = 0 + (100 \cdot 1 - 0) = 100$.« -/
theorem primer2_euler : pr (kE fJ) 1 0 0 1 = 0 ∧ pr (kE fJ) 1 0 0 2 = 0 + (100 * 1 - 0) ∧ pr (kE fJ) 1 0 0 2 = 100 := by norm_num [pr, kE, fJ]

/-- Primer 2, korak 2: k₁ = 0, k₂ = 100, T₁ = 50.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer2-heun-prvi
besedilo: »$k_1 = 0$, napoved $0$, $k_2 = 100 \cdot 1 - 0 = 100$, zato $T_1 = \frac{0 + 100}{2} = 50$.« -/
theorem primer2_heun_prvi : fJ 0 0 = 0 ∧ (0 + 1 * 0 : ℝ) = 0 ∧ fJ 1 0 = 100 ∧ pr (kH fJ) 1 0 0 1 = (0 + 100) / 2 ∧ pr (kH fJ) 1 0 0 1 = 50 := by norm_num [pr, kH, fJ]

/-- Primer 2, koraka 3 in 4: k₁ = 75, napoved 125, k₂ = 137,5, T₂ = 156,25.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer2-heun-drugi
besedilo: »$T_2 = 50 + \frac{75 + 137{,}5}{2} = 156{,}25$.« -/
theorem primer2_heun_drugi : fJ 1 50 = 75 ∧ (50 + 75 : ℝ) = 125 ∧ fJ 2 125 = 137.5 ∧ pr (kH fJ) 1 0 0 2 = 50 + (75 + 137.5) / 2 ∧ pr (kH fJ) 1 0 0 2 = 156.25 := by norm_num [pr, kH, fJ]

/-- Primer 2, korak 5: prava vrednost je 147,15 (na dve decimalki), napaki sta 47,15 in 9,10 (tudi pri računu s točno vrednostjo); Heun je več kot petkrat natančnejši.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer2-napaki
besedilo: »Napaki: Euler $147{,}15 - 100 = 47{,}15$, Heun $156{,}25 - 147{,}15 = 9{,}10$.« -/
theorem primer2_napaki : |200 * 2 - 400 + 400 * exp (-0.5 * 2) - 147.15| < 0.005 ∧ (147.15 - 100 : ℝ) = 47.15 ∧ (156.25 - 147.15 : ℝ) = 9.10 ∧
    |((200 * 2 - 400 + 400 * exp (-0.5 * 2)) - pr (kE fJ) 1 0 0 2) - 47.15| < 0.005 ∧ |(pr (kH fJ) 1 0 0 2 - (200 * 2 - 400 + 400 * exp (-0.5 * 2))) - 9.10| < 0.005 ∧
    5 * |pr (kH fJ) 1 0 0 2 - (200 * 2 - 400 + 400 * exp (-0.5 * 2))| < |pr (kE fJ) 1 0 0 2 - (200 * 2 - 400 + 400 * exp (-0.5 * 2))| := by
  rw [primer2_euler.2.2, primer2_heun_drugi.2.2.2.2, show (-0.5 * 2 : ℝ) = -1 by norm_num]
  refine ⟨by rw [abs_lt]; constructor <;> linarith [em1.1, em1.2], by norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith [em1.1, em1.2],
    by rw [abs_lt]; constructor <;> linarith [em1.1, em1.2], ?_⟩
  rw [abs_of_pos (by linarith [em1.2]), abs_of_neg (by linarith [em1.1])]
  linarith [em1.1]

/-- Pogoste napake: s starim časom bi bil k₂ = 100 − 62,5 = 37,5 namesto 137,5.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#star-cas
besedilo: »V Primeru 2 bi v drugem koraku dobil $100 - 62{,}5 = 37{,}5$ namesto $137{,}5$.« -/
theorem star_cas : fJ 1 125 = 100 - 62.5 ∧ (100 - 62.5 : ℝ) = 37.5 ∧ fJ 2 125 = 137.5 := by norm_num [fJ]

/-! ## Primer 3: bazen čistilne naprave -/

/-- pomozno -/
theorem fAb {c l u a b : ℝ} (h : l ≤ c ∧ c ≤ u) (t : ℝ) (hl : 0 < l) (ha : a * (2 + u) ≤ -(6 * u)) (hb : -(6 * l) ≤ b * (2 + l)) : a ≤ fA t c ∧ fA t c ≤ b := by
  have hc : 0 < 2 + c := by linarith [h.1]
  have hu : 0 < 2 + u := by linarith [h.1, h.2]
  have h2 : 0 < 2 + l := by linarith
  have e : ∀ x : ℝ, 0 < 2 + x → -(6 * x / (2 + x)) = -6 + 12 / (2 + x) := fun x hx => by field_simp; ring
  unfold fA
  constructor
  · calc a ≤ -(6 * u) / (2 + u) := (le_div_iff₀ hu).mpr ha
      _ = -6 + 12 / (2 + u) := by rw [neg_div, e u hu]
      _ ≤ -6 + 12 / (2 + c) := by have := div_le_div_of_nonneg_left (show (0 : ℝ) ≤ 12 by norm_num) hc (show 2 + c ≤ 2 + u by linarith [h.2]); linarith
      _ = _ := (e c hc).symm
  · calc _ = -6 + 12 / (2 + c) := e c hc
      _ ≤ -6 + 12 / (2 + l) := by have := div_le_div_of_nonneg_left (show (0 : ℝ) ≤ 12 by norm_num) h2 (show 2 + l ≤ 2 + c by linarith [h.1]); linarith
      _ = -(6 * l) / (2 + l) := by rw [neg_div, e l h2]
      _ ≤ b := (div_le_iff₀ h2).mpr hb

/-- pomozno -/
theorem rkA {h t c l u : ℝ} (hc : l ≤ c ∧ c ≤ u) (a1 b1 a2 b2 a3 b3 a4 b4 l' u' : ℝ) (hh : 0 ≤ h) (hl : 0 < l) (h1 : a1 * (2 + u) ≤ -(6 * u)) (h1' : -(6 * l) ≤ b1 * (2 + l))
    (p2 : 0 < l + h / 2 * a1) (h2 : a2 * (2 + (u + h / 2 * b1)) ≤ -(6 * (u + h / 2 * b1))) (h2' : -(6 * (l + h / 2 * a1)) ≤ b2 * (2 + (l + h / 2 * a1)))
    (p3 : 0 < l + h / 2 * a2) (h3 : a3 * (2 + (u + h / 2 * b2)) ≤ -(6 * (u + h / 2 * b2))) (h3' : -(6 * (l + h / 2 * a2)) ≤ b3 * (2 + (l + h / 2 * a2)))
    (p4 : 0 < l + h * a3) (h4 : a4 * (2 + (u + h * b3)) ≤ -(6 * (u + h * b3))) (h4' : -(6 * (l + h * a3)) ≤ b4 * (2 + (l + h * a3)))
    (q1 : l' ≤ l + h / 6 * (a1 + 2 * a2 + 2 * a3 + a4)) (q2 : u + h / 6 * (b1 + 2 * b2 + 2 * b3 + b4) ≤ u') : l' ≤ kR fA h t c ∧ kR fA h t c ≤ u' := by
  have add : ∀ {s k a b : ℝ}, 0 ≤ s → a ≤ k ∧ k ≤ b → l + s * a ≤ c + s • k ∧ c + s • k ≤ u + s * b := fun hs hk =>
    ⟨add_le_add hc.1 (mul_le_mul_of_nonneg_left hk.1 hs), add_le_add hc.2 (mul_le_mul_of_nonneg_left hk.2 hs)⟩
  have k1 : a1 ≤ n1 fA h t c ∧ n1 fA h t c ≤ b1 := fAb hc _ hl h1 h1'
  have k2 : a2 ≤ n2 fA h t c ∧ n2 fA h t c ≤ b2 := fAb (add (by linarith) k1) _ p2 h2 h2'
  have k3 : a3 ≤ n3 fA h t c ∧ n3 fA h t c ≤ b3 := fAb (add (by linarith) k2) _ p3 h3 h3'
  have k4 : a4 ≤ n4 fA h t c ∧ n4 fA h t c ≤ b4 := fAb (add hh k3) _ p4 h4 h4'
  have := add (s := h / 6) (k := n1 fA h t c + (2 : ℝ) • n2 fA h t c + (2 : ℝ) • n3 fA h t c + n4 fA h t c) (a := a1 + 2 * a2 + 2 * a3 + a4) (b := b1 + 2 * b2 + 2 * b3 + b4)
    (by linarith) (by simp only [smul_eq_mul]; constructor <;> linarith [k1.1, k1.2, k2.1, k2.2, k3.1, k3.2, k4.1, k4.2])
  exact ⟨q1.trans this.1, this.2.trans q2⟩

/-- pomozno -/
theorem bz1 : 1.645794139 ≤ pr (kR fA) 1 0 10 2 ∧ pr (kR fA) 1 0 10 2 ≤ 1.6457941394 := by
  have c0 : (10 : ℝ) ≤ pr (kR fA) 1 0 10 0 ∧ pr (kR fA) 1 0 10 0 ≤ 10 := ⟨le_rfl, le_rfl⟩
  have c1 := rkA (h := 1) (t := (0 : ℝ) + (0 : ℕ) * 1) c0 (-5.0) (-5.0) (-4.7368421053) (-4.7368421052) (-4.7540983607) (-4.7540983606) (-4.3438914028) (-4.3438914027) 5.2790379442 5.2790379443
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c2 := rkA (h := 1) (t := (0 : ℝ) + (1 : ℕ) * 1) c1 (-4.3514304924) (-4.3514304923) (-3.6485907889) (-3.6485907887) (-3.8000794923) (-3.8000794921) (-2.5506917761) (-2.5506917757) 1.645794139 1.6457941394
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact c2

/-- pomozno -/
theorem bz2 : 1.630308541 ≤ pr (kR fA) 0.5 0 10 4 ∧ pr (kR fA) 0.5 0 10 4 ≤ 1.6303085419 := by
  have c0 : (10 : ℝ) ≤ pr (kR fA) 0.5 0 10 0 ∧ pr (kR fA) 0.5 0 10 0 ≤ 10 := ⟨le_rfl, le_rfl⟩
  have c1 := rkA (h := 0.5) (t := (0 : ℝ) + (0 : ℕ) * 0.5) c0 (-5.0) (-5.0) (-4.8837209303) (-4.8837209302) (-4.8867313916) (-4.8867313915) (-4.7443278023) (-4.7443278022) 7.5595639628 7.5595639629
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c2 := rkA (h := 0.5) (t := (0 : ℝ) + (1 : ℕ) * 0.5) c1 (-4.7447126201) (-4.74471262) (-4.5668879621) (-4.5668879619) (-4.5744564891) (-4.574456489) (-4.3499111614) (-4.3499111612) 5.2781212391 5.2781212394
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c3 := rkA (h := 0.5) (t := (0 : ℝ) + (2 : ℕ) * 0.5) c2 (-4.3512228493) (-4.3512228491) (-4.0614881508) (-4.0614881506) (-4.0839085818) (-4.0839085816) (-3.7082472508) (-3.7082472505) 3.2489326086 3.2489326091
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c4 := rkA (h := 0.5) (t := (0 : ℝ) + (3 : ℕ) * 0.5) c3 (-3.7138209054) (-3.7138209051) (-3.2225291475) (-3.222529147) (-3.2993047669) (-3.2993047664) (-2.6660000759) (-2.6660000751) 1.630308541 1.6303085419
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact c4

/-- Primer 3 a: nakloni k₁ = −5, k₂ ≈ −4,7368, k₃ ≈ −4,7541, k₄ ≈ −4,3439 in c₁ ≈ 5,279.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer3-rk4
besedilo: »Zato je $c_1 \approx 10 - \frac{28{,}3257}{6} \approx 5{,}279$.« -/
theorem primer3_rk4 : n1 fA 1 0 10 = -5 ∧ |n2 fA 1 0 10 - (-4.7368)| < 0.00005 ∧ |n3 fA 1 0 10 - (-4.7541)| < 0.00005 ∧ |n4 fA 1 0 10 - (-4.3439)| < 0.00005 ∧
    |(n1 fA 1 0 10 + 2 * n2 fA 1 0 10 + 2 * n3 fA 1 0 10 + n4 fA 1 0 10) - (-28.3257)| < 0.0001 ∧ |pr (kR fA) 1 0 10 1 - 5.279| < 0.0005 := by
  refine ⟨by norm_num [n1, fA], ?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [pr, kR, n1, n2, n3, n4, fA]

/-- Primer 3 b: RK4 po dveh urah da s korakom 1 približno 1,6458, s korakom 0,5 pa 1,6303; ocena (razlika)/15 ≈ 0,001.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer3-ocena
besedilo: »$E \approx \frac{1{,}6458 - 1{,}6303}{15} \approx 0{,}001$, kar je desetkrat manj od dovoljenega.« -/
theorem primer3_ocena : |pr (kR fA) 1 0 10 2 - 1.6458| < 0.00005 ∧ |pr (kR fA) 0.5 0 10 4 - 1.6303| < 0.00005 ∧ |((1.6458 - 1.6303) / 15 : ℝ) - 0.001| < 0.00005 ∧ (0.001 * 10 : ℝ) = 0.01 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith [bz1.1, bz1.2, bz2.1, bz2.2]

/-- pomozno -/
theorem poz {c : ℝ → ℝ} {T : ℝ} (h : Resi fA 0 T 10 c) : ∀ t ∈ Icc 0 T, 0 < c t := by
  intro t ht
  by_contra hn
  have cont : ContinuousOn c (Icc 0 T) := fun t ht => (h.2 t ht).continuousWithinAt
  have hK : IsCompact (Icc 0 T ∩ c ⁻¹' Iic 0) :=
    isCompact_Icc.of_isClosed_subset (cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic) inter_subset_left
  obtain ⟨s, ⟨hs, hs0⟩, hm⟩ := hK.exists_isLeast ⟨t, ht, not_lt.mp hn⟩
  have hss : Icc 0 s ⊆ Icc 0 T := Icc_subset_Icc_right hs.2
  have hd : ∀ r ∈ Icc 0 s, HasDerivWithinAt (fun r => c r * exp (3 * r)) (fA r (c r) * exp (3 * r) + c r * (exp (3 * r) * 3)) (Icc 0 s) r := fun r hr =>
    ((h.2 r (hss hr)).mono hss).mul ((((hasDerivAt_id r).const_mul 3).exp.congr_deriv (by simp)).hasDerivWithinAt)
  have hM := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc 0 s) (fun r hr => (hd r hr).continuousWithinAt)
    (fun r hr => (hd r (interior_subset hr)).mono interior_subset) (fun r hr => by
      rw [interior_Icc] at hr
      have hc : 0 < c r := by
        by_contra hx
        exact absurd (hm ⟨⟨hr.1.le, hr.2.le.trans hs.2⟩, not_lt.mp hx⟩) (not_le.mpr hr.2)
      have e : fA r (c r) * exp (3 * r) + c r * (exp (3 * r) * 3) = 3 * c r ^ 2 / (2 + c r) * exp (3 * r) := by unfold fA; field_simp; ring
      rw [e]; positivity)
  have h1 := hM (left_mem_Icc.mpr hs.1) (right_mem_Icc.mpr hs.1) hs.1
  simp only [h.1, mul_zero, Real.exp_zero, mul_one] at h1
  have h2 := mul_nonpos_of_nonpos_of_nonneg hs0 (Real.exp_pos (3 * s)).le
  linarith

/-- Uvod in Primer 3 c: vsaka rešitev c' = −6c/(2 + c), c(0) = 10 (ki je nujno pozitivna) zadošča c + 2 ln c = 10 + 2 ln 10 − 6t oziroma 2 ln(c/10) + c − 10 = −6t.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#implicitna-resitev
besedilo: »Integriramo od začetka: $2\ln\frac{c}{10} + c - 10 = -6t$.« -/
theorem implicitna_resitev {c : ℝ → ℝ} {T : ℝ} (hT : 0 ≤ T) (h : Resi fA 0 T 10 c) {t : ℝ} (ht : t ∈ Icc 0 T) :
    c t + 2 * log (c t) = 10 + 2 * log 10 - 6 * t ∧ 2 * log (c t / 10) + c t - 10 = -6 * t := by
  have hp := poz h
  have hd : ∀ s ∈ Icc 0 T, HasDerivWithinAt (fun s => c s + 2 * log (c s) + 6 * s) 0 (Icc 0 T) s := fun s hs => by
    have hc := hp s hs
    refine (((h.2 s hs).add (((h.2 s hs).log hc.ne').const_mul 2)).add ((hasDerivWithinAt_id s _).const_mul 6)).congr_deriv ?_
    unfold fA; field_simp; ring
  have h1 := (convex_Icc (0 : ℝ) T).norm_image_sub_le_of_norm_hasDerivWithin_le hd (C := 0) (fun _ _ => by simp) (left_mem_Icc.mpr hT) ht
  rw [zero_mul, norm_le_zero_iff, sub_eq_zero, h.1] at h1
  refine ⟨by linarith, ?_⟩
  rw [Real.log_div (hp t ht).ne' (by norm_num)]; linarith

/-- Primer 3 c: odvod leve strani 2 ln(c/10) + c po c je 2/c + 1, kar je obratna vrednost f(c), pomnožena z −6.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#locene-spremenljivke
besedilo: »Ločimo spremenljivki: $\left(\frac{2}{c} + 1\right)dc = -6\,dt$.« -/
theorem locene_spremenljivke {c : ℝ} (hc : 0 < c) : HasDerivAt (fun c => 2 * log (c / 10) + c - 10) (2 / c + 1) c ∧ (2 / c + 1) * fA 0 c = -6 := by
  constructor
  · refine (((((hasDerivAt_id c).div_const 10).log (by simp only [id]; positivity)).const_mul 2).add (hasDerivAt_id c) |>.sub_const 10).congr_deriv ?_
    simp only [id]; field_simp
  · unfold fA; field_simp

example := locene_spremenljivke (c := 1) (by norm_num)

/-- pomozno -/
theorem fA_lip (u v : ℝ) : |fA 0 (max u 0) - fA 0 (max v 0)| ≤ 3 * |u - v| := by
  have h1 : 0 ≤ max u 0 := le_max_right _ _
  have h2 : 0 ≤ max v 0 := le_max_right _ _
  have h3 : |max u 0 - max v 0| ≤ |u - v| := abs_max_sub_max_le_abs _ _ _
  set a := max u 0
  set b := max v 0
  have e : fA 0 a - fA 0 b = -(12 / ((2 + a) * (2 + b))) * (a - b) := by unfold fA; field_simp; ring
  rw [e, abs_mul, abs_neg, abs_of_nonneg (by positivity)]
  refine mul_le_mul ?_ h3 (abs_nonneg _) (by norm_num)
  rw [div_le_iff₀ (by positivity)]; nlinarith [mul_nonneg h1 h2]

/-- pomozno -/
theorem bazen_obstaja (T : ℝ) (hT : 0 ≤ T) : ∃ c, Resi fA 0 T 10 c ∧ ∀ t ∈ Icc 0 T, 0 < c t := by
  have hcf : Continuous fun p : ℝ × ℝ => fA 0 (max p.2 0) := by
    unfold fA
    refine (Continuous.div (by fun_prop) (by fun_prop) fun p => ?_).neg
    have : 0 ≤ max p.2 0 := le_max_right _ _
    linarith
  obtain ⟨c, hc, -⟩ := obstoj_enolicnost (f := fun _ y => fA 0 (max y 0)) hT hcf.continuousOn (fun _ _ y z => fA_lip y z) 10
  have cont : ContinuousOn c (Icc 0 T) := fun t ht => (hc.2 t ht).continuousWithinAt
  have hp : ∀ t ∈ Icc 0 T, 0 < c t := by
    intro t ht
    by_contra hn
    have hs : Icc 0 t ⊆ Icc 0 T := Icc_subset_Icc_right ht.2
    obtain ⟨s, hs1, hs0⟩ := intermediate_value_Icc' ht.1 (cont.mono hs) (show (0 : ℝ) ∈ Icc (c t) (c 0) from ⟨not_lt.mp hn, by rw [hc.1]; norm_num⟩)
    have hss : Icc 0 s ⊆ Icc 0 T := (Icc_subset_Icc_right hs1.2).trans hs
    have := ODE_solution_unique_of_mem_Icc_left (v := fun _ y => fA 0 (max y 0)) (s := fun _ => univ) (K := 3) (f := c) (g := fun _ => 0) (a := 0) (b := s)
      (fun _ _ => LipschitzWith.lipschitzOnWith (LipschitzWith.of_dist_le_mul fun u v => by rw [Real.dist_eq, Real.dist_eq]; exact fA_lip u v))
      (cont.mono hss) (fun r hr => lev ((hc.2 r (hss ⟨hr.1.le, hr.2⟩)).mono hss) hr) (fun _ _ => mem_univ _) continuousOn_const
      (fun r _ => (hasDerivWithinAt_const r _ (0 : ℝ)).congr_deriv (by simp [fA])) (fun _ _ => mem_univ _) hs0 (left_mem_Icc.mpr hs1.1)
    simp only [hc.1] at this; norm_num at this
  exact ⟨c, ⟨hc.1, fun t ht => by have := hc.2 t ht; simp only [max_eq_left (hp t ht).le] at this; exact this⟩, hp⟩

/-- pomozno -/
theorem implicitna_resitev_izpolnljivo : ∃ c : ℝ → ℝ, c 2 + 2 * log (c 2) = 10 + 2 * log 10 - 6 * 2 := by
  obtain ⟨c, h1, -⟩ := bazen_obstaja 2 (by norm_num)
  exact ⟨c, (implicitna_resitev (by norm_num) h1 ⟨by norm_num, le_rfl⟩).1⟩

/-- pomozno -/
theorem koren {c : ℝ} (hc : 0 < c) (h : c + 2 * log c = 2 * log 10 - 2) : 1.62905 < c ∧ c < 1.62915 := by
  have e : exp (c + 2) * c ^ 2 = 100 := by
    calc exp (c + 2) * c ^ 2 = exp (c + 2) * exp (2 * log c) := by rw [show 2 * log c = log (c ^ 2) by rw [Real.log_pow]; norm_num, Real.exp_log (by positivity)]
      _ = exp (log (10 ^ 2)) := by rw [← Real.exp_add, Real.log_pow]; congr 1; push_cast; linarith
      _ = 100 := by rw [Real.exp_log (by norm_num)]; norm_num
  have a1 := abs_le.mp (eb (x := 0.62905) (by norm_num [abs_le]))
  have a2 := abs_le.mp (eb (x := 0.62915) (by norm_num [abs_le]))
  norm_num [Finset.sum_range_succ, Nat.factorial] at a1 a2
  have g1 := Real.exp_one_gt_d9
  have g2 := Real.exp_one_lt_d9
  have c1 : exp 1 ^ 3 < 20.08553693 := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos _).le g2.le 3) (by norm_num)
  have c2 : 20.08553690 < exp 1 ^ 3 := lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) g1.le 3)
  constructor
  · by_contra hn
    push Not at hn
    have b1 : exp (c + 2) ≤ exp 1 ^ 3 * exp (12581 / 20000) := by
      rw [← Real.exp_nat_mul, ← Real.exp_add]; exact Real.exp_le_exp.mpr (by push_cast; linarith)
    have b2 : exp (12581 / 20000 : ℝ) ≤ 1.87583 := by linarith [a1.2]
    have b3 : c ^ 2 ≤ 1.62905 ^ 2 := pow_le_pow_left₀ hc.le hn 2
    have : exp (c + 2) * c ^ 2 ≤ 20.08553693 * 1.87583 * 1.62905 ^ 2 :=
      mul_le_mul (b1.trans (mul_le_mul c1.le b2 (Real.exp_pos _).le (by norm_num))) b3 (by positivity) (by norm_num)
    norm_num at this; linarith
  · by_contra hn
    push Not at hn
    have b1 : exp 1 ^ 3 * exp (12583 / 20000) ≤ exp (c + 2) := by
      rw [← Real.exp_nat_mul, ← Real.exp_add]; exact Real.exp_le_exp.mpr (by push_cast; linarith)
    have b2 : 1.87601 ≤ exp (12583 / 20000 : ℝ) := by linarith [a2.1]
    have b3 : 1.62915 ^ 2 ≤ c ^ 2 := pow_le_pow_left₀ (by norm_num) hn 2
    have : 20.08553690 * 1.87601 * 1.62915 ^ 2 ≤ exp (c + 2) * c ^ 2 :=
      mul_le_mul ((mul_le_mul c2.le b2 (by norm_num) (by positivity)).trans b1) b3 (by norm_num) (Real.exp_pos _).le
    norm_num at this; linarith

/-- Primer 3 c: enačba c + 2 ln c = 2 ln 10 − 2 (desna stran ≈ 2,6052) ima za c > 0 rešitev le pri c ≈ 1,6291.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer3-koren
besedilo: »Newtonova metoda da $c \approx 1{,}6291$. Razlika do $1{,}6303$ je $0{,}0012$« -/
theorem primer3_koren {c : ℝ} (hc : 0 < c) (h : c + 2 * log c = 2 * log 10 - 2) : |c - 1.6291| < 0.00005 ∧ (1.6303 - 1.6291 : ℝ) = 0.0012 := by
  have := koren hc h
  exact ⟨by rw [abs_lt]; constructor <;> linarith [this.1, this.2], by norm_num⟩

/-- Primer 3 c: 2 ln 10 − 2 je približno 2,6052.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer3-desna-stran
besedilo: »$c + 2\ln c = 2\ln 10 - 2$; desna stran je približno $2{,}6052$.« -/
theorem primer3_desna_stran : |2 * log 10 - 2 - 2.6052| < 0.00005 := by
  have g1 := Real.exp_one_gt_d9
  have g2 := Real.exp_one_lt_d9
  have a1 := abs_le.mp (eb (x := 0.302580) (by norm_num [abs_le]))
  have a2 := abs_le.mp (eb (x := 0.302590) (by norm_num [abs_le]))
  norm_num [Finset.sum_range_succ, Nat.factorial] at a1 a2
  have h1 : 2.302580 < log 10 := by
    rw [Real.lt_log_iff_exp_lt (by norm_num), show (2.302580 : ℝ) = (2 : ℕ) * 1 + 0.302580 by norm_num, Real.exp_add, Real.exp_nat_mul]
    calc exp 1 ^ 2 * exp 0.302580 ≤ 2.7182818286 ^ 2 * 1.353347 := mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le g2.le 2) (by norm_num at a1 ⊢; linarith [a1.2]) (Real.exp_pos _).le (by norm_num)
      _ < 10 := by norm_num
  have h2 : log 10 < 2.302590 := by
    rw [Real.log_lt_iff_lt_exp (by norm_num), show (2.302590 : ℝ) = (2 : ℕ) * 1 + 0.302590 by norm_num, Real.exp_add, Real.exp_nat_mul]
    calc (10 : ℝ) < 2.7182818283 ^ 2 * 1.353359 := by norm_num
      _ ≤ _ := mul_le_mul (pow_le_pow_left₀ (by norm_num) g1.le 2) (by norm_num at a2 ⊢; linarith [a2.1]) (by norm_num) (by positivity)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3, odgovor: prava rešitev je po dveh urah približno 1,63, napaka RK4 s korakom 0,5 pa pod 0,01.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer3-odgovor
besedilo: »po dveh urah je v bazenu približno $1{,}63\,\mathrm{mg/L}$ amonija, napaka je zagotovo pod $0{,}01\,\mathrm{mg/L}$.« -/
theorem primer3_odgovor {c : ℝ → ℝ} (h : Resi fA 0 2 10 c) : |c 2 - 1.63| < 0.005 ∧ |pr (kR fA) 0.5 0 10 4 - c 2| < 0.01 := by
  have h2 : (2 : ℝ) ∈ Icc (0 : ℝ) 2 := ⟨by norm_num, le_rfl⟩
  have h1 := (implicitna_resitev (by norm_num) h h2).1
  have h3 := koren (poz h 2 h2) (by linarith)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [h3.1, h3.2, bz2.1, bz2.2]

/-- pomozno -/
theorem primer3_odgovor_izpolnljivo : ∃ c : ℝ → ℝ, Resi fA 0 2 10 c ∧ |c 2 - 1.63| < 0.005 := by
  obtain ⟨c, h1, -⟩ := bazen_obstaja 2 (by norm_num)
  exact ⟨c, h1, (primer3_odgovor h1).1⟩

/-- pomozno -/
theorem primer3_koren_izpolnljivo : ∃ c : ℝ, |c - 1.6291| < 0.00005 := by
  obtain ⟨c, h1, h2⟩ := bazen_obstaja 2 (by norm_num)
  have h3 := (implicitna_resitev (by norm_num) h1 (t := 2) ⟨by norm_num, le_rfl⟩).1
  exact ⟨c 2, (primer3_koren (h2 2 ⟨by norm_num, le_rfl⟩) (by linarith)).1⟩

/-- Uvod: pri veliki koncentraciji gre hitrost razgradnje 6c/(2 + c) proti 6, pri majhni proti 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#skoraj-polna-hitrost
besedilo: »Enačba pove, da pri veliki koncentraciji bakterije delajo skoraj s polno hitrostjo, pri majhni pa jim zmanjkuje hrane.« -/
theorem skoraj_polna_hitrost : Tendsto (fun c : ℝ => 6 * c / (2 + c)) atTop (𝓝 6) ∧ Tendsto (fun c : ℝ => 6 * c / (2 + c)) (𝓝 0) (𝓝 0) := by
  constructor
  · have h : Tendsto (fun c : ℝ => 6 - 12 / (2 + c)) atTop (𝓝 (6 - 0)) := tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_id))
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with c hc
    field_simp; ring
  · have : ContinuousAt (fun c : ℝ => 6 * c / (2 + c)) 0 := ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)
    simpa [ContinuousAt] using this

/-! ## Primer 4: prašni delec -/

/-- Prašni delec: f(t, v) = 9,81 − 20v. -/
noncomputable def fV (_t v : ℝ) : ℝ := 9.81 - 20 * v

/-- Primer 4, korak 1: odmik od končne hitrosti 9,81/20 se vsak korak pomnoži z 1 − 20h; približki gredo k njej natanko za h < 0,1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer4-stabilnost
besedilo: »Zato mora biti $h < \frac{2}{20} = 0{,}1\,\mathrm{s}$.« -/
theorem primer4_stabilnost {h v₀ : ℝ} (hh : 0 < h) (hv : v₀ ≠ 9.81 / 20) : (1 / 0.05 : ℝ) = 20 ∧ (2 / 20 : ℝ) = 0.1 ∧ (∀ t v : ℝ, 9.81 - v / 0.05 = fV t v) ∧
    (∀ n, pr (kE fV) h 0 v₀ n - 9.81 / 20 = (1 - 20 * h) ^ n * (v₀ - 9.81 / 20)) ∧ (Tendsto (pr (kE fV) h 0 v₀) atTop (𝓝 (9.81 / 20)) ↔ h < 0.1) := by
  have h1 : ∀ n, pr (kE fV) h 0 v₀ n - 9.81 / 20 = (1 - 20 * h) ^ n * (v₀ - 9.81 / 20) := by
    intro n
    induction n with
    | zero => simp [pr]
    | succ n ih => rw [pow_succ, mul_right_comm, ← ih]; simp only [pr, kE, fV, smul_eq_mul]; ring
  refine ⟨by norm_num, by norm_num, fun t v => by unfold fV; ring, h1, ?_⟩
  rw [← tendsto_sub_nhds_zero_iff, funext h1, gre0 (sub_ne_zero.mpr hv), abs_lt]
  constructor
  · intro h; linarith [h.1]
  · intro h; constructor <;> linarith

example := primer4_stabilnost (h := 0.02) (v₀ := 0) (by norm_num) (by norm_num)

/-- Primer 4: v₁ = 0,1962, naklon 5,886, v₂ ≈ 0,314.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer4-koraka
besedilo: »Naklon $9{,}81 - 20 \cdot 0{,}1962$ je $5{,}886$, prirastek $0{,}02 \cdot 5{,}886 \approx 0{,}118$. Vsota da $v_2 \approx 0{,}314\,\mathrm{m/s}$.« -/
theorem primer4_koraka : pr (kE fV) 0.02 0 0 1 = 0.1962 ∧ (9.81 - 20 * 0.1962 : ℝ) = 5.886 ∧ |(0.02 * 5.886 : ℝ) - 0.118| < 0.0005 ∧ |pr (kE fV) 0.02 0 0 2 - 0.314| < 0.0005 := by
  norm_num [pr, kE, fV, abs_lt]

/-- Primer 4: v' = 0 natanko pri v = 9,81/20 ≈ 0,49; pri h = 0,12 je faktor −1,4 in odmiki od končne hitrosti rastejo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#primer4-koncna
besedilo: »Pri $h = 0{,}12\,\mathrm{s}$ je faktor $1 - 2{,}4 = -1{,}4$: hitrost bi nihala okoli končne z vse večjimi odmiki.« -/
theorem primer4_koncna : (∀ t v : ℝ, fV t v = 0 ↔ v = 9.81 / 20) ∧ |(9.81 / 20 : ℝ) - 0.49| < 0.005 ∧ (1 - 20 * 0.12 : ℝ) = -1.4 ∧
    ∀ n, pr (kE fV) 0.12 0 0 (n + 1) - 9.81 / 20 = -1.4 * (pr (kE fV) 0.12 0 0 n - 9.81 / 20) := by
  refine ⟨fun t v => ?_, by norm_num [abs_lt], by norm_num, fun n => ?_⟩
  · unfold fV; constructor <;> intro h <;> linarith
  · simp only [pr, kE, fV, smul_eq_mul]; ring

/-! ## Naloga 1 -/

/-- Razpadna veriga: x' = −x, y' = x − 0,5y. -/
noncomputable def fR (_t : ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (-p.1, p.1 - 0.5 * p.2)

/-- pomozno -/
theorem hR1 : pr (kH fR) 0.5 0 (10, 0) 1 = (6.25, 3.125) := by
  ext <;> norm_num [pr, kH, fR]

/-- pomozno -/
theorem hR2 : pr (kH fR) 0.5 0 (10, 0) 2 = (3.90625, 4.39453125) := by
  rw [show pr (kH fR) 0.5 0 (10, 0) 2 = kH fR 0.5 (0 + (1 : ℕ) * 0.5) (pr (kH fR) 0.5 0 (10, 0) 1) from rfl, hR1]
  ext <;> norm_num [kH, fR]

/-- Naloga 1 a, koraka 1 in 2: nakloni (−10; 10), napoved (5; 5), nakloni (−5; 2,5), x₁ = 6,25, y₁ = 3,125.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga1-prvi-korak
besedilo: »zato je $x_1 = 10 - 0{,}5 \cdot 7{,}5 = 6{,}25$ in $y_1 = 0{,}5 \cdot 6{,}25 = 3{,}125$.« -/
theorem naloga1_prvi_korak : fR 0 (10, 0) = (-10, 10) ∧ ((10 - 5, 0 + 5) : ℝ × ℝ) = (5, 5) ∧ fR 0.5 (5, 5) = (-5, 2.5) ∧ ((-10 + -5) / 2 : ℝ) = -7.5 ∧ ((10 + 2.5) / 2 : ℝ) = 6.25 ∧
    pr (kH fR) 0.5 0 (10, 0) 1 = (10 - 0.5 * 7.5, 0.5 * 6.25) ∧ pr (kH fR) 0.5 0 (10, 0) 1 = (6.25, 3.125) := by
  rw [hR1]
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, ?_, rfl⟩ <;> ext <;> norm_num [fR]

/-- Naloga 1 a, koraki 3 do 5: nakloni, napoved (3,125; 5,46875) in x₂ ≈ 3,906, y₂ ≈ 4,395 (točno 3,90625 in 4,39453125).
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga1-drugi-korak
besedilo: »dobimo $x_2 = 6{,}25 - 2{,}34375 \approx 3{,}906$ ter $y_2 \approx 3{,}125 + 1{,}2695 \approx 4{,}395$.« -/
theorem naloga1_drugi_korak : fR 0.5 (6.25, 3.125) = (-6.25, 4.6875) ∧ ((6.25 + 0.5 * (-6.25), 3.125 + 0.5 * 4.6875) : ℝ × ℝ) = (3.125, 5.46875) ∧ fR 1 (3.125, 5.46875) = (-3.125, 0.390625) ∧
    ((-6.25 + -3.125) / 2 : ℝ) = -4.6875 ∧ ((4.6875 + 0.390625) / 2 : ℝ) = 2.5390625 ∧ (6.25 - 2.34375 : ℝ) = 3.90625 ∧ (3.125 + 0.5 * 2.5390625 : ℝ) = 4.39453125 ∧
    pr (kH fR) 0.5 0 (10, 0) 2 = (3.90625, 4.39453125) ∧ |(3.90625 : ℝ) - 3.906| < 0.0005 ∧ |(4.39453125 : ℝ) - 4.395| < 0.0005 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, hR2, by norm_num [abs_lt], by norm_num [abs_lt]⟩ <;> ext <;> norm_num [fR]

/-- Naloga 1 b, korak 6: x = 10e^(−t), y = 20(e^(−0,5t) − e^(−t)) reši sistem z začetnima vrednostma 10 in 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga1-prava
besedilo: »Desna stran je $10e^{-t} - 10e^{-0{,}5t} + 10e^{-t}$, kar je enako. Tudi začetni vrednosti se ujemata.« -/
theorem naloga1_prava : (∀ t, HasDerivAt (fun t => 10 * exp (-t)) (fR t (10 * exp (-t), 20 * (exp (-0.5 * t) - exp (-t)))).1 t ∧
      HasDerivAt (fun t => 20 * (exp (-0.5 * t) - exp (-t))) (-10 * exp (-0.5 * t) + 20 * exp (-t)) t ∧
      (fR t (10 * exp (-t), 20 * (exp (-0.5 * t) - exp (-t)))).2 = -10 * exp (-0.5 * t) + 20 * exp (-t)) ∧
    10 * exp (-0) = 10 ∧ 20 * (exp (-0.5 * 0) - exp (-0)) = 0 := by
  refine ⟨fun t => ⟨?_, ?_, ?_⟩, by simp, by simp⟩
  · refine (((hasDerivAt_neg t).exp).const_mul 10).congr_deriv ?_
    simp only [fR]; ring
  · refine (((((hasDerivAt_id t).const_mul (-0.5)).exp).sub ((hasDerivAt_neg t).exp)).const_mul 20).congr_deriv ?_
    simp only [id]; ring
  · simp only [fR]; ring

/-- Naloga 1 b, korak 7: prava vrednost ≈ 4,773, napaka ≈ 0,378.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga1-napaka
besedilo: »Prava vrednost $20\,(e^{-0{,}5} - e^{-1})$ je približno $4{,}773$, zato je napaka približno $0{,}378$.« -/
theorem naloga1_napaka : |20 * (exp (-0.5) - exp (-1)) - 4.773| < 0.0005 ∧ |(20 * (exp (-0.5) - exp (-1)) - (pr (kH fR) 0.5 0 (10, 0) 2).2) - 0.378| < 0.0005 := by
  rw [hR2]
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [em1.1, em1.2, em2.1, em2.2]

/-- Naloga 1 c: iz 0,378·(h/0,5)² < 0,01 sledi h < 0,5√(0,01/0,378) ≈ 0,0813, 1/h je večje od obratne vrednosti te meje, ki je približno 12,3 (12,296); pri h = 1/n je pogoj izpolnjen natanko za n ≥ 13.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga1-stevilo-korakov
besedilo: »sledi $h < 0{,}5\sqrt{\frac{0{,}01}{0{,}378}} \approx 0{,}0813$, zato mora biti $\frac{1}{h}$ večje od približno $12{,}3$.« -/
theorem naloga1_stevilo_korakov : (∀ h : ℝ, 0 < h → (0.378 * (h / 0.5) ^ 2 < 0.01 ↔ h < 0.5 * √(0.01 / 0.378))) ∧ |0.5 * √(0.01 / 0.378) - 0.0813| < 0.00005 ∧
    (∀ h : ℝ, 0 < h → 0.378 * (h / 0.5) ^ 2 < 0.01 → 1 / h > 1 / (0.5 * √(0.01 / 0.378))) ∧ |1 / (0.5 * √(0.01 / 0.378)) - 12.3| < 0.01 ∧ ∀ n : ℕ, 0 < n → (0.378 * (1 / (n : ℝ) / 0.5) ^ 2 < 0.01 ↔ 13 ≤ n) := by
  have s1 : 0.16264 < √(0.01 / 0.378) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √(0.01 / 0.378) < 0.16266 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h1 : ∀ h : ℝ, 0 < h → (0.378 * (h / 0.5) ^ 2 < 0.01 ↔ h < 0.5 * √(0.01 / 0.378)) := by
    intro h hh
    have : h < 0.5 * √(0.01 / 0.378) ↔ h / 0.5 < √(0.01 / 0.378) := by rw [div_lt_iff₀ (by norm_num), mul_comm]
    rw [this, Real.lt_sqrt (by positivity), lt_div_iff₀ (by norm_num), mul_comm]
  refine ⟨h1, by rw [abs_lt]; constructor <;> linarith, fun h hh hc => ?_, ?_, fun n hn => ?_⟩
  · have h2 := (h1 h hh).mp hc
    exact one_div_lt_one_div_of_lt hh h2
  · have hp : 0 < 0.5 * √(0.01 / 0.378) := by linarith
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith
  · have hn' : (0 : ℝ) < n := by positivity
    rw [show 0.378 * (1 / (n : ℝ) / 0.5) ^ 2 = 1.512 / (n : ℝ) ^ 2 by field_simp; norm_num, div_lt_iff₀ (by positivity)]
    constructor
    · intro h; by_contra hc
      have : (n : ℝ) ≤ 12 := by exact_mod_cast (show n ≤ 12 by omega)
      nlinarith
    · intro h
      have : (13 : ℝ) ≤ n := by exact_mod_cast h
      nlinarith

example := naloga1_stevilo_korakov.2.2.1 0.05 (by norm_num) (by norm_num)

/-! ## Naloga 2 -/

/-- Naloga 2 b: Euler s korakom eno leto je letno obrestovanje, G₁₀ = 10 000·1,05¹⁰ ≈ 16 288,95.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga2-letno
besedilo: »To je letni pripis obresti, zato je $G_{10} = 10\,000 \cdot 1{,}05^{10}$, približno $16\,288{,}95$ evra.« -/
theorem naloga2_letno : (∀ t G : ℝ, kE fG 1 t G = G + 0.05 * G ∧ kE fG 1 t G = 1.05 * G) ∧ pr (kE fG) 1 0 10000 10 = 10000 * 1.05 ^ 10 ∧ |(10000 * 1.05 ^ 10 : ℝ) - 16288.95| < 0.005 := by
  have h : ∀ t G : ℝ, kE fG 1 t G = G + 0.05 * G ∧ kE fG 1 t G = 1.05 * G := fun t G => by
    simp only [kE, fG, smul_eq_mul]; constructor <;> ring
  refine ⟨h, ?_, by norm_num [abs_lt]⟩
  rw [prF (fun t G => (h t G).2)]; ring

/-- Naloga 2 c: prava vrednost ≈ 16 487,21, dejanska napaka (iz nezaokroženih vrednosti) ≈ 198,27.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga2-dejanska
besedilo: »Prava vrednost je $10\,000\,e^{0{,}5} \approx 16\,487{,}21$, dejanska napaka (iz nezaokroženih vrednosti) torej približno $198{,}27$ evra.« -/
theorem naloga2_dejanska : |10000 * exp 0.5 - 16487.21| < 0.005 ∧ |(10000 * exp 0.5 - pr (kE fG) 1 0 10000 10) - 198.27| < 0.005 := by
  rw [naloga2_letno.2.1]
  refine ⟨?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith [ep2.1, ep2.2]

/-- Naloga 2 c: ocena iz izreka je ≈ 267,4 in dejanska napaka je pod njo.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga2-primerjava
besedilo: »dejanska napaka $198{,}27$ evra je pod mejo $267{,}4$ evra; ocena velja in je istega velikostnega reda.« -/
theorem naloga2_primerjava : |1 * (0.05 ^ 2 * (10000 * exp 0.5)) / (2 * 0.05) * (exp 0.5 - 1) - 267.4| < 0.05 ∧ |(41.22 / 0.1 : ℝ) * (exp 0.5 - 1) - 267.4| < 0.05 ∧
    |pr (kE fG) 1 0 10000 10 - 10000 * exp 0.5| ≤ 1 * (0.05 ^ 2 * (10000 * exp 0.5)) / (2 * 0.05) * (exp 0.5 - 1) := by
  have a := ep2
  refine ⟨?_, ?_, ?_⟩
  · have b1 : 1.648721270 * 0.648721270 < exp 0.5 * (exp 0.5 - 1) := mul_lt_mul a.1 (by linarith [a.1]) (by norm_num) (Real.exp_pos _).le
    have b2 : exp 0.5 * (exp 0.5 - 1) < 1.648721271 * 0.648721271 := mul_lt_mul a.2 (by linarith [a.2]) (by linarith [a.1]) (by norm_num)
    rw [show 1 * (0.05 ^ 2 * (10000 * exp 0.5)) / (2 * 0.05) * (exp 0.5 - 1) = 250 * (exp 0.5 * (exp 0.5 - 1)) by ring, abs_lt]
    constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · have h := euler_konvergenca naloga2_konstanti.1 (h := 1) (by norm_num) 10 (by norm_num)
    norm_num at h ⊢
    exact h

/-! ## Naloga 3 -/

/-- Naloga 3 b: pri λ = 50, h = 0,05 je z = 2,5; faktorji −1,5, 1,625 in 1/3,5 ≈ 0,286, le zadnji je po velikosti pod 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#naloga3-faktorji
besedilo: »Faktorji so $1 - 2{,}5 = -1{,}5$, nato $1 - 2{,}5 + 3{,}125 = 1{,}625$ in $\frac{1}{3{,}5} \approx 0{,}286$.« -/
theorem naloga3_faktorji : (50 * 0.05 : ℝ) = 2.5 ∧ (1 - 2.5 : ℝ) = -1.5 ∧ (2.5 ^ 2 / 2 : ℝ) = 3.125 ∧ (1 - 2.5 + 3.125 : ℝ) = 1.625 ∧ |(1 / 3.5 : ℝ) - 0.286| < 0.0005 ∧
    1 < |(-1.5 : ℝ)| ∧ 1 < |(1.625 : ℝ)| ∧ |(1 / (1 + 2.5) : ℝ)| < 1 ∧ (2 / 50 : ℝ) = 0.04 := by
  norm_num [abs_lt, abs_of_pos]

/-! ## Na sliki in bolj natančno -/

/-- Na sliki: razpolovitev koraka pri redu p prinese log₁₀ 2ᵖ decimalk, približno 0,3, 0,6 in 1,2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#decimalke-na-razpolovitev
besedilo: »Vsaka razpolovitev Eulerju prinese približno $0{,}3$ decimalke, Heunu $0{,}6$, metodi RK4 pa $1{,}2$.« -/
theorem decimalke_na_razpolovitev : |Real.logb 10 (2 ^ 1) - 0.3| < 0.01 ∧ |Real.logb 10 (2 ^ 2) - 0.6| < 0.01 ∧ |Real.logb 10 (2 ^ 4) - 1.2| < 0.01 := by
  have h := abs_lt.mp primer3_desna_stran
  have a1 := Real.log_two_gt_d9
  have a2 := Real.log_two_lt_d9
  have hp : 0 < log 10 := by linarith [h.1]
  have k : 0.3 < log 2 / log 10 ∧ log 2 / log 10 < 0.302 := by
    rw [lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith [h.1, h.2]
  simp only [Real.logb, Real.log_pow, mul_div_assoc]
  push_cast
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

/-- Bolj natančno: R(z) metode RK4 je vsota členov Taylorjeve vrste za e^(−z) do četrte potence, naslednji člen je −z⁵/120; na [0; 1] je razlika največ z⁵.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#funkcija-stabilnosti
besedilo: »To so natanko členi Taylorjeve vrste za $e^{-z}$ do četrte potence; prvi manjkajoči je $-\frac{z^5}{120}$.« -/
theorem funkcija_stabilnosti (z : ℝ) : Rz z = ∑ k ∈ Finset.range 5, (-z) ^ k / k ! ∧ (-z) ^ 5 / 5 ! = -(z ^ 5 / 120) ∧ (0 ≤ z → z ≤ 1 → |Rz z - exp (-z)| ≤ z ^ 5) := by
  refine ⟨?_, ?_, fun h0 h1 => by simpa using (Rred h0 h1).2.2⟩
  · unfold Rz; norm_num [Finset.sum_range_succ, Nat.factorial]; ring
  · norm_num [Nat.factorial]; ring

example := (funkcija_stabilnosti 0.5).2.2 (by norm_num) (by norm_num)

/-- Bolj natančno: za y' = 2√|y|, y(0) = 0, Lipschitzev pogoj ne velja; na t ≥ 0 sta rešitvi y = 0 in y = t², Eulerjeva metoda pa iz 0 ne odide.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#dve-resitvi
besedilo: »Pri $y' = 2\sqrt{|y|}$, $y(0) = 0$, ni izpolnjen in rešitvi sta tako $y = 0$ kot $y = t^2$ za $t \ge 0$.« -/
theorem dve_resitvi : (¬ ∃ L : ℝ, ∀ y z : ℝ, abs (2 * √|y| - 2 * √|z|) ≤ L * |y - z|) ∧ (∀ t ∈ Ici (0 : ℝ), HasDerivWithinAt (fun _ => (0 : ℝ)) (2 * √|(0 : ℝ)|) (Ici 0) t) ∧
    (∀ t ∈ Ici (0 : ℝ), HasDerivWithinAt (fun t : ℝ => t ^ 2) (2 * √|t ^ 2|) (Ici 0) t) ∧ ∀ h : ℝ, ∀ n, pr (kE fun _ y : ℝ => 2 * √|y|) h 0 0 n = 0 := by
  refine ⟨?_, fun t _ => (hasDerivWithinAt_const t _ (0 : ℝ)).congr_deriv (by simp), fun t ht => ?_, fun h n => ?_⟩
  · rintro ⟨L, H⟩
    obtain ⟨q, hq, hqL⟩ : ∃ q : ℝ, 0 < q ∧ q * (|L| + 1) = 1 := ⟨1 / (|L| + 1), by positivity, by field_simp⟩
    have h1 := H (q ^ 2) 0
    rw [abs_of_pos (show 0 < q ^ 2 by positivity), Real.sqrt_sq hq.le, abs_zero, Real.sqrt_zero, mul_zero, sub_zero, sub_zero, abs_of_pos (show 0 < 2 * q by positivity),
      abs_of_pos (show 0 < q ^ 2 by positivity)] at h1
    have h2 : 2 ≤ L * q := le_of_mul_le_mul_right (h1.trans (le_of_eq (by ring))) hq
    nlinarith [mul_le_mul_of_nonneg_right (le_abs_self L) hq.le]
  · refine (hasDerivAt_pow 2 t).hasDerivWithinAt.congr_deriv ?_
    rw [abs_of_nonneg (sq_nonneg t), Real.sqrt_sq ht]; norm_num
  · induction n with
    | zero => rfl
    | succ n ih => simp [pr, kE, ih]

example := dve_resitvi.2.2.1 1 (by simp)

/-! ## Preveri se -/

/-- Preveri se, 1. vprašanje: naklon drugega koraka (3,6 − 6)/(4 − 2) = −1,2.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#kviz-naklon
besedilo: »Naklon drugega koraka je $\frac{3{,}6 - 6}{4 - 2} = -1{,}2$.« -/
theorem kviz_naklon : ((3.6 - 6) / (4 - 2) : ℝ) = -1.2 := by norm_num

/-- Preveri se, 2. vprašanje: 0,0032/16 = 0,0002.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#kviz-rk4
besedilo: »Napaka se zmanjša približno $2^4 = 16$-krat: $\frac{0{,}0032}{16} = 0{,}0002$.« -/
theorem kviz_rk4 : (2 ^ 4 : ℝ) = 16 ∧ (0.0032 / 16 : ℝ) = 0.0002 := by norm_num

/-- Preveri se, 3. vprašanje: pri strogo konveksni krivulji tangenta leži pod njo, zato Eulerjev korak pristane strogo prenizko; pri ohlajanju y' = −λy (y je razlika do okolice) s kratkim korakom hλ ≤ 1 je prenizek vsak približek.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#kviz-tangenta
besedilo: »Krivulja je konveksna, zato tangenta leži pod njo in vsak korak pristane prenizko.« -/
theorem kviz_tangenta : (∀ (y : ℝ → ℝ) (d t h : ℝ), StrictConvexOn ℝ univ y → HasDerivAt y d t → 0 < h → y t + h * d < y (t + h)) ∧
    (∀ l y₀ : ℝ, 0 < l → 0 < y₀ → StrictConvexOn ℝ univ fun t => y₀ * exp (-(l * t))) ∧
    ∀ l h y₀ : ℝ, 0 < h * l → h * l ≤ 1 → 0 < y₀ → ∀ n : ℕ, 0 < n → pr (kE (fL l)) h 0 y₀ n < y₀ * exp (-(l * (n * h))) := by
  refine ⟨fun y d t h hc hd hh => ?_, fun l y₀ hl hy => ?_, fun l h y₀ hz hz1 hy n hn => ?_⟩
  · have := hc.lt_slope_of_hasDerivAt (mem_univ t) (mem_univ (t + h)) (by linarith) hd
    rw [slope_def_field, add_sub_cancel_left, lt_div_iff₀ hh] at this
    linarith
  · refine ⟨convex_univ, fun u _ v _ huv a b ha hb hab => ?_⟩
    have := strictConvexOn_exp.2 (mem_univ (-(l * u))) (mem_univ (-(l * v))) (fun e => huv (mul_left_cancel₀ hl.ne' (neg_injective e))) ha hb hab
    simp only [smul_eq_mul] at this ⊢
    rw [show -(l * (a * u + b * v)) = a * -(l * u) + b * -(l * v) by ring]
    nlinarith [mul_lt_mul_of_pos_left this hy]
  · rw [prE, show -(l * (n * h)) = (n : ℕ) * -(h * l) by ring, Real.exp_nat_mul, mul_comm]
    refine mul_lt_mul_of_pos_left (pow_lt_pow_left₀ ?_ (by linarith) hn.ne') hy
    linarith [Real.add_one_lt_exp (neg_ne_zero.mpr hz.ne')]

example := kviz_tangenta.1 _ _ 0 1 (kviz_tangenta.2.1 1 1 one_pos one_pos) (((hasDerivAt_id (0 : ℝ)).const_mul 1).neg.exp.const_mul 1) one_pos

example := kviz_tangenta.2.2 0.5 1 8 (by norm_num) (by norm_num) (by norm_num) 2 (by norm_num)

/-- Preveri se, 4. vprašanje: iz 1 − 0,5λ = −0,5 sledi λ = 3; zaporedje je res 10, −5, 2,5 in račun je stabilen, ker je 0,5 < 2/3.
trditev: UNI-ULFKKT-NUMVAR/numericno-resevanje-diferencialnih-enacb#kviz-lambda
besedilo: »Faktor je $1 - 0{,}5\lambda = -0{,}5$, torej $\lambda = \frac{1{,}5}{0{,}5} = 3$.« -/
theorem kviz_lambda : (∀ l : ℝ, 1 - 0.5 * l = -0.5 ↔ l = 3) ∧ (1.5 / 0.5 : ℝ) = 3 ∧ pr (kE (fL 3)) 0.5 0 10 1 = -5 ∧ pr (kE (fL 3)) 0.5 0 10 2 = 2.5 ∧ (0.5 : ℝ) < 2 / 3 := by
  refine ⟨fun l => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_, ?_, by norm_num⟩ <;> norm_num [pr, kE, fL]

end Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoResevanjeDiferencialnihEnacb
