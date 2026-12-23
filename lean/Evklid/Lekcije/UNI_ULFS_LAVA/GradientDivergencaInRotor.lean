/-
vir: content/lessons/UNI-ULFS-LAVA/gradient-divergenca-in-rotor.md
sha256: 148ddae14d52267eff57fc94338c9e3ff6a6de38a7794a5b09a9b8fe04495223
Model: točke in vektorji so trojice V = ℝ × ℝ × ℝ s skalarnim produktom `dot`, vektorskim `kri` in dolžino `dol` = √(x² + y² + z²); skalarno polje je
f : V → ℝ, vektorsko F : V → V. Parcialni odvod `dx f (x, y, z)` je odvod funkcije t ↦ f (t, y, z) v x (podobno `dy`, `dz`), iz njih so
sestavljeni `grad`, `div`, `rot`, `lap` natanko po definicijah iz lekcije. Smerni odvod je odvod t ↦ f(r₀ + t e) v 0. Ravninska polja (plošča,
stena, f = xy) so polja, neodvisna od z, ravninski vektor (a, b) je (a, b, 0). Enote so izpuščene, zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodovina, zgodbe, risbe, analogija in uporaba v stroki; fizikalni pomen divergence in rotorja (izvir, vrtinčenje, relativna sprememba
prostornine, zasuk) in Gaussov izrek, izrek o potencialu na splošnih enostavno povezanih območjih (dokazan je za odprte konveksne množice),
Helmholtzov razcep, neodvisnost od koordinat, valjne koordinate, toplotna enačba in ravnotežje napetosti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFS_LAVA.GradientDivergencaInRotor

open Real Set Filter Topology

/-- Prostor: točke in vektorji (x, y, z). -/
abbrev V := ℝ × ℝ × ℝ

/-- Skalarni produkt. -/
def dot (u v : V) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Vektorski produkt. -/
def kri (u v : V) : V := (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)

/-- Dolžina vektorja. -/
noncomputable def dol (u : V) : ℝ := √(u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2)

/-- Parcialni odvod po x. -/
noncomputable def dx (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (t, p.2.1, p.2.2)) p.1

/-- Parcialni odvod po y. -/
noncomputable def dy (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (p.1, t, p.2.2)) p.2.1

/-- Parcialni odvod po z. -/
noncomputable def dz (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (p.1, p.2.1, t)) p.2.2

/-- Gradient. -/
noncomputable def grad (f : V → ℝ) (p : V) : V := (dx f p, dy f p, dz f p)

/-- Divergenca. -/
noncomputable def div (F : V → V) (p : V) : ℝ := dx (fun q => (F q).1) p + dy (fun q => (F q).2.1) p + dz (fun q => (F q).2.2) p

/-- Rotor. -/
noncomputable def rot (F : V → V) (p : V) : V :=
  (dy (fun q => (F q).2.2) p - dz (fun q => (F q).2.1) p, dz (fun q => (F q).1) p - dx (fun q => (F q).2.2) p,
    dx (fun q => (F q).2.1) p - dy (fun q => (F q).1) p)

/-- Laplaceov operator. -/
noncomputable def lap (f : V → ℝ) (p : V) : ℝ := div (grad f) p

/-- Smerni odvod funkcije f v točki p v smeri e (|e| = 1) je d. -/
def Smerni (f : V → ℝ) (p e : V) (d : ℝ) : Prop := HasDerivAt (fun t : ℝ => f (p + t • e)) d 0

/-! ## Orodja -/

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

/-- Parcialni odvod polinoma po x.
pomozno -/
theorem px {f : V → ℝ} {x y z v : ℝ} (b c d e : ℝ) (h : ∀ t, f (t, y, z) = b * t ^ 3 + c * t ^ 2 + d * t + e) (h' : v = 3 * b * x ^ 2 + 2 * c * x + d) :
    dx f (x, y, z) = v := (pol b c d e h h').deriv

/-- Parcialni odvod polinoma po y.
pomozno -/
theorem py {f : V → ℝ} {x y z v : ℝ} (b c d e : ℝ) (h : ∀ t, f (x, t, z) = b * t ^ 3 + c * t ^ 2 + d * t + e) (h' : v = 3 * b * y ^ 2 + 2 * c * y + d) :
    dy f (x, y, z) = v := (pol b c d e h h').deriv

/-- Parcialni odvod polinoma po z.
pomozno -/
theorem pz {f : V → ℝ} {x y z v : ℝ} (b c d e : ℝ) (h : ∀ t, f (x, y, t) = b * t ^ 3 + c * t ^ 2 + d * t + e) (h' : v = 3 * b * z ^ 2 + 2 * c * z + d) :
    dz f (x, y, z) = v := (pol b c d e h h').deriv

/-- Parcialni odvodi iz diferenciala.
pomozno -/
theorem par {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) :
    HasDerivAt (fun t => f (t, p.2.1, p.2.2)) (dx f p) p.1 ∧ HasDerivAt (fun t => f (p.1, t, p.2.2)) (dy f p) p.2.1 ∧
    HasDerivAt (fun t => f (p.1, p.2.1, t)) (dz f p) p.2.2 ∧
    dx f p = fderiv ℝ f p (1, 0, 0) ∧ dy f p = fderiv ℝ f p (0, 1, 0) ∧ dz f p = fderiv ℝ f p (0, 0, 1) := by
  have a := HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (t, p.2.1, p.2.2)) p.1 h.hasFDerivAt
    ((hasDerivAt_id' p.1).prodMk ((hasDerivAt_const p.1 p.2.1).prodMk (hasDerivAt_const p.1 p.2.2)))
  have b := HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (p.1, t, p.2.2)) p.2.1 h.hasFDerivAt
    ((hasDerivAt_const p.2.1 p.1).prodMk ((hasDerivAt_id' p.2.1).prodMk (hasDerivAt_const p.2.1 p.2.2)))
  have c := HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (p.1, p.2.1, t)) p.2.2 h.hasFDerivAt
    ((hasDerivAt_const p.2.2 p.1).prodMk ((hasDerivAt_const p.2.2 p.2.1).prodMk (hasDerivAt_id' p.2.2)))
  have a' : dx f p = _ := a.deriv
  have b' : dy f p = _ := b.deriv
  have c' : dz f p = _ := c.deriv
  exact ⟨a'.symm ▸ a, b'.symm ▸ b, c'.symm ▸ c, a', b', c'⟩

/-- Diferencial je skalarni produkt z gradientom.
pomozno -/
theorem dif {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) (v : V) : fderiv ℝ f p v = dot (grad f p) v := by
  obtain ⟨-, -, -, a, b, c⟩ := par h
  have e : v = v.1 • ((1, 0, 0) : V) + v.2.1 • ((0, 1, 0) : V) + v.2.2 • ((0, 0, 1) : V) := by ext <;> simp
  conv_lhs => rw [e]
  rw [map_add, map_add, map_smul, map_smul, map_smul, ← a, ← b, ← c]
  simp only [dot, grad, smul_eq_mul]; ring

/-- Verižno pravilo vzdolž krivulje.
pomozno -/
theorem ver {f : V → ℝ} {r : ℝ → V} {r' : V} {t : ℝ} (h : DifferentiableAt ℝ f (r t)) (hr : HasDerivAt r r' t) :
    HasDerivAt (fun t => f (r t)) (dot (grad f (r t)) r') t := by
  rw [← dif h]; exact HasFDerivAt.comp_hasDerivAt t h.hasFDerivAt hr

/-- Lokalna odvisnost parcialnih odvodov.
pomozno -/
theorem lok {f g : V → ℝ} {p : V} (h : f =ᶠ[𝓝 p] g) : dx f p = dx g p ∧ dy f p = dy g p ∧ dz f p = dz g p := by
  have c1 : ContinuousAt (fun t : ℝ => (t, p.2.1, p.2.2)) p.1 := by fun_prop
  have c2 : ContinuousAt (fun t : ℝ => (p.1, t, p.2.2)) p.2.1 := by fun_prop
  have c3 : ContinuousAt (fun t : ℝ => (p.1, p.2.1, t)) p.2.2 := by fun_prop
  exact ⟨Filter.EventuallyEq.deriv_eq (c1.eventually h), Filter.EventuallyEq.deriv_eq (c2.eventually h), Filter.EventuallyEq.deriv_eq (c3.eventually h)⟩

/-- Smerni odvod za enotski in neenotski e.
pomozno -/
theorem sme {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) (e : V) : Smerni f p e (dot (grad f p) e) := by
  have hr : HasDerivAt (fun t : ℝ => p + t • e) e 0 := by simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const e).const_add p
  have h' : DifferentiableAt ℝ f (p + (0 : ℝ) • e) := by simpa using h
  have := ver h' hr
  simpa [Smerni] using this

/-- Kvadrat dolžine.
pomozno -/
theorem dol2 (u : V) : dol u ^ 2 = dot u u ∧ 0 ≤ dol u :=
  ⟨by rw [dol, sq_sqrt (by positivity), dot]; ring, sqrt_nonneg _⟩

/-- Cauchy-Schwarz.
pomozno -/
theorem cs (u v : V) : |dot u v| ≤ dol u * dol v := by
  refine abs_le_of_sq_le_sq ?_ (mul_nonneg (dol2 u).2 (dol2 v).2)
  rw [mul_pow, (dol2 u).1, (dol2 v).1]
  simp only [dot]
  nlinarith [sq_nonneg (u.1 * v.2.1 - u.2.1 * v.1), sq_nonneg (u.1 * v.2.2 - u.2.2 * v.1), sq_nonneg (u.2.1 * v.2.2 - u.2.2 * v.2.1)]

/-- Dolžina iz kvadrata.
pomozno -/
theorem dol_eq {u : V} {d : ℝ} (hd : 0 ≤ d) (h : u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = d ^ 2) : dol u = d := by rw [dol, h, sqrt_sq hd]

/-- Mešana odvoda: Schwarzev izrek.
pomozno -/
theorem schw {f : V → ℝ} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) {p : V} (hp : p ∈ D) :
    dy (dz f) p = dz (dy f) p ∧ dz (dx f) p = dx (dz f) p ∧ dx (dy f) p = dy (dx f) p := by
  have hc : ContDiffAt ℝ 2 f p := hf.contDiffAt (hD.mem_nhds hp)
  have hs : IsSymmSndFDerivAt ℝ f p := hc.isSymmSndFDerivAt (by simp)
  have hd : DifferentiableAt ℝ (fderiv ℝ f) p := (hc.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have ev : ∀ᶠ q in 𝓝 p, DifferentiableAt ℝ f q := (hD.eventually_mem hp).mono fun q hq => (hf.contDiffAt (hD.mem_nhds hq)).differentiableAt two_ne_zero
  have k : ∀ a b : V, fderiv ℝ (fun q => fderiv ℝ f q a) p b = fderiv ℝ (fderiv ℝ f) p b a := fun a b => by
    rw [(hd.hasFDerivAt.clm_apply (hasFDerivAt_const a p)).fderiv]; simp
  have hd' : ∀ a : V, DifferentiableAt ℝ (fun q => fderiv ℝ f q a) p := fun a => hd.clm_apply (differentiableAt_const a)
  have e1 : dx f =ᶠ[𝓝 p] fun q => fderiv ℝ f q (1, 0, 0) := ev.mono fun q hq => (par hq).2.2.2.1
  have e2 : dy f =ᶠ[𝓝 p] fun q => fderiv ℝ f q (0, 1, 0) := ev.mono fun q hq => (par hq).2.2.2.2.1
  have e3 : dz f =ᶠ[𝓝 p] fun q => fderiv ℝ f q (0, 0, 1) := ev.mono fun q hq => (par hq).2.2.2.2.2
  refine ⟨?_, ?_, ?_⟩
  · rw [(lok e3).2.1, (lok e2).2.2, (par (hd' _)).2.2.2.2.1, (par (hd' _)).2.2.2.2.2, k, k]; exact hs _ _
  · rw [(lok e1).2.2, (lok e3).1, (par (hd' _)).2.2.2.2.2, (par (hd' _)).2.2.2.1, k, k]; exact hs _ _
  · rw [(lok e2).1, (lok e1).2.1, (par (hd' _)).2.2.2.1, (par (hd' _)).2.2.2.2.1, k, k]; exact hs _ _

/-- Parcialni odvod C² funkcije je diferenciabilen.
pomozno -/
theorem dd {f : V → ℝ} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) {p : V} (hp : p ∈ D) :
    DifferentiableAt ℝ (dx f) p ∧ DifferentiableAt ℝ (dy f) p ∧ DifferentiableAt ℝ (dz f) p := by
  have hc : ContDiffAt ℝ 2 f p := hf.contDiffAt (hD.mem_nhds hp)
  have hd : DifferentiableAt ℝ (fderiv ℝ f) p := (hc.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have ev : ∀ᶠ q in 𝓝 p, DifferentiableAt ℝ f q := (hD.eventually_mem hp).mono fun q hq => (hf.contDiffAt (hD.mem_nhds hq)).differentiableAt two_ne_zero
  have hd' : ∀ a : V, DifferentiableAt ℝ (fun q => fderiv ℝ f q a) p := fun a => hd.clm_apply (differentiableAt_const a)
  exact ⟨(hd' _).congr_of_eventuallyEq (ev.mono fun q hq => (par hq).2.2.2.1), (hd' _).congr_of_eventuallyEq (ev.mono fun q hq => (par hq).2.2.2.2.1),
    (hd' _).congr_of_eventuallyEq (ev.mono fun q hq => (par hq).2.2.2.2.2)⟩

/-- Razlika in vsota.
pomozno -/
theorem dsub {f g : V → ℝ} {p : V} (hf : DifferentiableAt ℝ f p) (hg : DifferentiableAt ℝ g p) :
    dx (fun q => f q - g q) p = dx f p - dx g p ∧ dy (fun q => f q - g q) p = dy f p - dy g p ∧ dz (fun q => f q - g q) p = dz f p - dz g p :=
  ⟨((par hf).1.sub (par hg).1).deriv, ((par hf).2.1.sub (par hg).2.1).deriv, ((par hf).2.2.1.sub (par hg).2.2.1).deriv⟩

/-- rot grad = 0.
pomozno -/
theorem rg {f : V → ℝ} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) {p : V} (hp : p ∈ D) : rot (grad f) p = 0 := by
  obtain ⟨a, b, c⟩ := schw hD hf hp
  change (dy (dz f) p - dz (dy f) p, dz (dx f) p - dx (dz f) p, dx (dy f) p - dy (dx f) p) = 0
  rw [a, b, c]; simp

/-- div rot = 0, razpisano.
pomozno -/
theorem dr {F : V → V} {D : Set V} (hD : IsOpen D) (hF : ContDiffOn ℝ 2 F D) {p : V} (hp : p ∈ D) :
    div (rot F) p = (dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p) + (dy (dz fun q => (F q).1) p - dz (dy fun q => (F q).1) p) +
      (dz (dx fun q => (F q).2.1) p - dx (dz fun q => (F q).2.1) p) ∧ div (rot F) p = 0 := by
  have h1 : ContDiffOn ℝ 2 (fun q => (F q).1) D := contDiff_fst.comp_contDiffOn hF
  have h2 : ContDiffOn ℝ 2 (fun q => (F q).2.1) D := (contDiff_fst.comp contDiff_snd).comp_contDiffOn hF
  have h3 : ContDiffOn ℝ 2 (fun q => (F q).2.2) D := (contDiff_snd.comp contDiff_snd).comp_contDiffOn hF
  obtain ⟨a1, a2, a3⟩ := dd hD h1 hp
  obtain ⟨b1, b2, b3⟩ := dd hD h2 hp
  obtain ⟨c1, c2, c3⟩ := dd hD h3 hp
  have e : div (rot F) p = (dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p) + (dy (dz fun q => (F q).1) p - dz (dy fun q => (F q).1) p) +
      (dz (dx fun q => (F q).2.1) p - dx (dz fun q => (F q).2.1) p) := by
    change dx (fun q => (dy fun q => (F q).2.2) q - (dz fun q => (F q).2.1) q) p + dy (fun q => (dz fun q => (F q).1) q - (dx fun q => (F q).2.2) q) p +
      dz (fun q => (dx fun q => (F q).2.1) q - (dy fun q => (F q).1) q) p = _
    rw [(dsub c2 b3).1, (dsub a3 c1).2.1, (dsub b1 a2).2.2]; ring
  refine ⟨e, ?_⟩
  rw [e, (schw hD h3 hp).2.2, (schw hD h1 hp).1, (schw hD h2 hp).2.1]; ring

/-- Obstoj potenciala na odprti konveksni množici (Poincaréjeva lema).
pomozno -/
theorem pot {F : V → V} {D : Set V} (hD : IsOpen D) (hk : Convex ℝ D) (hF : DifferentiableOn ℝ F D) (hr : ∀ p ∈ D, rot F p = 0) :
    ∃ φ : V → ℝ, ∀ p ∈ D, DifferentiableAt ℝ φ p ∧ grad φ p = F p := by
  let e1 : V →L[ℝ] ℝ := ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)
  let e2 : V →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))
  let e3 : V →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))
  have h0 : ∀ p ∈ D, DifferentiableAt ℝ F p := fun p hp => hF.differentiableAt (hD.mem_nhds hp)
  have hd : ∀ p ∈ D, DifferentiableAt ℝ (fun q => (F q).1) p ∧ DifferentiableAt ℝ (fun q => (F q).2.1) p ∧ DifferentiableAt ℝ (fun q => (F q).2.2) p :=
    fun p hp => ⟨(h0 p hp).fst, (h0 p hp).snd.fst, (h0 p hp).snd.snd⟩
  have hω : ∀ p ∈ D, HasFDerivAt (fun q => (F q).1 • e1 + (F q).2.1 • e2 + (F q).2.2 • e3)
      ((fderiv ℝ (fun q => (F q).1) p).smulRight e1 + (fderiv ℝ (fun q => (F q).2.1) p).smulRight e2 + (fderiv ℝ (fun q => (F q).2.2) p).smulRight e3) p :=
    fun p hp => (((hd p hp).1.hasFDerivAt.smul_const e1).add ((hd p hp).2.1.hasFDerivAt.smul_const e2)).add ((hd p hp).2.2.hasFDerivAt.smul_const e3)
  obtain ⟨φ, hφ⟩ := hk.exists_forall_hasFDerivAt_of_fderiv_symmetric hD (fun p hp => (hω p hp).differentiableAt.differentiableWithinAt) fun p hp x y => by
    rw [(hω p hp).fderiv]
    have r := hr p hp
    simp only [rot, Prod.mk_eq_zero, sub_eq_zero] at r
    obtain ⟨r1, r2, r3⟩ := r
    simp only [add_apply, ContinuousLinearMap.smulRight_apply, smul_apply, smul_eq_mul, dif (hd p hp).1, dif (hd p hp).2.1,
      dif (hd p hp).2.2, dot, grad]
    have k1 : ∀ v : V, e1 v = v.1 := fun _ => rfl
    have k2 : ∀ v : V, e2 v = v.2.1 := fun _ => rfl
    have k3 : ∀ v : V, e3 v = v.2.2 := fun _ => rfl
    simp only [k1, k2, k3]
    linear_combination (x.2.1 * y.2.2 - x.2.2 * y.2.1) * r1 + (x.2.2 * y.1 - x.1 * y.2.2) * r2 + (x.1 * y.2.1 - x.2.1 * y.1) * r3
  refine ⟨φ, fun p hp => ⟨(hφ p hp).differentiableAt, ?_⟩⟩
  obtain ⟨-, -, -, a, b, c⟩ := par (hφ p hp).differentiableAt
  rw [(hφ p hp).fderiv] at a b c
  ext
  · change dx φ p = _; rw [a]; simp [e1, e2, e3]
  · change dy φ p = _; rw [b]; simp [e1, e2, e3]
  · change dz φ p = _; rw [c]; simp [e1, e2, e3]

/-- Funkciji z enakim odvodom se razlikujeta za konstanto.
pomozno -/
theorem en_odvod {f g d : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (d t) t) (hg : ∀ t, HasDerivAt g (d t) t) (t : ℝ) : f t = g t + (f 0 - g 0) := by
  have h : ∀ t, HasDerivAt (fun t => f t - g t) 0 t := fun t => ((hf t).sub (hg t)).congr_deriv (sub_self _)
  have := is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t 0
  linarith

/-- Polinomski gradient po točkah.
pomozno -/
theorem grad_eq {f : V → ℝ} {p : V} {a b c : ℝ} (h1 : dx f p = a) (h2 : dy f p = b) (h3 : dz f p = c) : grad f p = (a, b, c) := by rw [grad, h1, h2, h3]

/-- Rotor in divergenca iz parcialnih odvodov (na diagonali P_x, Q_y, R_z).
pomozno -/
theorem rot_eq {F : V → V} {p : V} {a b c d e f : ℝ} (h1 : dy (fun q => (F q).2.2) p = a) (h2 : dz (fun q => (F q).2.1) p = b)
    (h3 : dz (fun q => (F q).1) p = c) (h4 : dx (fun q => (F q).2.2) p = d) (h5 : dx (fun q => (F q).2.1) p = e) (h6 : dy (fun q => (F q).1) p = f) :
    rot F p = (a - b, c - d, e - f) := by rw [rot, h1, h2, h3, h4, h5, h6]

/-- pomozno -/
theorem div_eq {F : V → V} {p : V} {a b c : ℝ} (h1 : dx (fun q => (F q).1) p = a) (h2 : dy (fun q => (F q).2.1) p = b)
    (h3 : dz (fun q => (F q).2.2) p = c) : div F p = a + b + c := by rw [div, h1, h2, h3]

/-! ## Razlaga -/

/-- Temperatura plošče T(x, y) = 100 − x² − 2y². -/
def Tp (p : V) : ℝ := 100 - p.1 ^ 2 - 2 * p.2.1 ^ 2

/-- Vroča plošča.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#plosca
besedilo: »Parcialna odvoda sta $T_x = -2x$, $T_y = -4y$; v točki $(1, 1)$ dobimo vektor $(-2, -4)$. Smer $(3, 4)$ normiramo v $\vec e = \left(\frac35, \frac45\right)$ in vzamemo skalarni produkt: $(-2) \cdot \frac35 + (-4) \cdot \frac45 = -4{,}4\,\mathrm{^\circ C/m}$. Temperatura v tej smeri pada. Najhitreje raste v smeri $(-2, -4)$, proti toplejšemu delu plošče okoli izhodišča, s hitrostjo $\sqrt{4 + 16} = 4{,}47\,\mathrm{^\circ C/m}$. Vektor« -/
theorem plosca : (∀ x y z : ℝ, grad Tp (x, y, z) = (-2 * x, -4 * y, 0)) ∧ grad Tp (1, 1, 0) = (-2, -4, 0) ∧ dol (3, 4, 0) = 5 ∧
    dol (3 / 5, 4 / 5, 0) = 1 ∧ dot (grad Tp (1, 1, 0)) (3 / 5, 4 / 5, 0) = (-2) * (3 / 5) + (-4) * (4 / 5) ∧
    Smerni Tp (1, 1, 0) (3 / 5, 4 / 5, 0) (-4.4) ∧ dol (-2, -4, 0) = √(4 + 16) ∧ |√(4 + 16 : ℝ) - 4.47| < 0.005 ∧
    (∀ e : V, dol e = 1 → dot (grad Tp (1, 1, 0)) e ≤ √(4 + 16)) ∧ dot (grad Tp (1, 1, 0)) ((1 / √(4 + 16)) • (-2, -4, 0)) = √(4 + 16) := by
  have g : ∀ x y z : ℝ, grad Tp (x, y, z) = (-2 * x, -4 * y, 0) := fun x y z =>
    grad_eq (px 0 (-1) 0 (100 - 2 * y ^ 2) (fun t => by simp only [Tp]; ring) (by ring)) (py 0 (-2) 0 (100 - x ^ 2) (fun t => by simp only [Tp]; ring) (by ring))
      (pz 0 0 0 (100 - x ^ 2 - 2 * y ^ 2) (fun t => by simp only [Tp]; ring) (by ring))
  have g1 : grad Tp (1, 1, 0) = (-2, -4, 0) := by rw [g]; norm_num
  have l : dol (-2, -4, 0) = √(4 + 16) := by rw [dol]; norm_num
  have s : √(4 + 16 : ℝ) ^ 2 = 4 + 16 := sq_sqrt (by norm_num)
  have p : 0 < √(4 + 16 : ℝ) := sqrt_pos.2 (by norm_num)
  have hd : DifferentiableAt ℝ Tp (1, 1, 0) := by unfold Tp; fun_prop
  have d : dot (grad Tp (1, 1, 0)) (3 / 5, 4 / 5, 0) = (-2) * (3 / 5) + (-4) * (4 / 5) := by rw [g1]; simp [dot]
  refine ⟨g, g1, dol_eq (by norm_num) (by norm_num), dol_eq (by norm_num) (by norm_num), d, ?_, l,
    meja (lt_sqrt_of_sq_lt (by norm_num)) ((sqrt_lt' (by norm_num)).2 (by norm_num)), fun e he => ?_, ?_⟩
  · have := sme hd (3 / 5, 4 / 5, 0)
    rw [d] at this
    convert this using 1; norm_num
  · have := (le_abs_self _).trans (cs (grad Tp (1, 1, 0)) e)
    rwa [he, mul_one, g1, l, ← g1] at this
  · rw [g1]
    simp only [dot, Prod.smul_mk, smul_eq_mul]
    field_simp
    rw [s]; norm_num

example := plosca.2.2.2.2.2.2.2.2.1 (1, 0, 0) (dol_eq zero_le_one (by norm_num))

/-- Gradient diferenciabilnega polja določa diferencial.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#gradient
besedilo: »$$\nabla f = \left(f_x, f_y, f_z\right).$$« -/
theorem gradient {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) : grad f p = (dx f p, dy f p, dz f p) ∧ ∀ v, fderiv ℝ f p v = dot (grad f p) v :=
  ⟨rfl, dif h⟩

example := gradient (f := fun p => p.1) (p := 0) (by fun_prop)

/-- Smerni odvod kot limita.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#smerni-limita
besedilo: »je $D_{\vec e}f(\vec r_0) = \lim_{t \to 0} \frac{f(\vec r_0 + t\vec e) - f(\vec r_0)}{t}$« -/
theorem smerni_limita (f : V → ℝ) (r₀ e : V) (d : ℝ) : Smerni f r₀ e d ↔ Tendsto (fun t : ℝ => (f (r₀ + t • e) - f r₀) / t) (𝓝[≠] 0) (𝓝 d) := by
  rw [Smerni, hasDerivAt_iff_tendsto_slope_zero]
  simp only [smul_eq_mul, inv_mul_eq_div, zero_add, zero_smul, add_zero]

/-- Smerni odvod je skalarni produkt z gradientom (velja za vsak e, tudi enotski).
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#smerni
besedilo: »Če je $f$ diferenciabilna v $\vec r_0$ in $|\vec e| = 1$, je $D_{\vec e}f(\vec r_0) = \nabla f(\vec r_0) \cdot \vec e$.« -/
theorem smerni {f : V → ℝ} {r₀ : V} (h : DifferentiableAt ℝ f r₀) (e : V) : Smerni f r₀ e (dot (grad f r₀) e) ∧
    ∀ d, Smerni f r₀ e d → d = dot (grad f r₀) e := ⟨sme h e, fun _ hd => hd.unique (sme h e)⟩

example := smerni (f := fun p => p.1) (r₀ := 0) (by fun_prop) (1, 0, 0)

/-- Dokaz z verižnim pravilom.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#smerni-dokaz
besedilo: »Naj bo $g(t) = f(\vec r_0 + t\vec e)$. Po verižnem pravilu je $g'(0) = f_x e_1 + f_y e_2 + f_z e_3 = \nabla f \cdot \vec e$, smerni odvod pa je po definiciji ravno $g'(0)$. $\square$« -/
theorem smerni_dokaz {f : V → ℝ} {r₀ : V} (h : DifferentiableAt ℝ f r₀) (e : V) (g : ℝ → ℝ) (hg : g = fun t => f (r₀ + t • e)) :
    deriv g 0 = dx f r₀ * e.1 + dy f r₀ * e.2.1 + dz f r₀ * e.2.2 ∧ dx f r₀ * e.1 + dy f r₀ * e.2.1 + dz f r₀ * e.2.2 = dot (grad f r₀) e ∧
    ∀ d, Smerni f r₀ e d ↔ HasDerivAt g d 0 := by
  subst hg
  exact ⟨(sme h e).deriv, rfl, fun d => Iff.rfl⟩

example := smerni_dokaz (f := fun p => p.1) (r₀ := 0) (by fun_prop) (1, 0, 0) _ rfl

/-- Kot med vektorjema. -/
noncomputable def kot (u v : V) : ℝ := arccos (dot u v / (dol u * dol v))

/-- Skalarni produkt in kot.
pomozno -/
theorem dot_kot {u v : V} (hu : dol u ≠ 0) (hv : dol v ≠ 0) : dot u v = dol u * dol v * cos (kot u v) := by
  have p : 0 < dol u * dol v := mul_pos (lt_of_le_of_ne (dol2 u).2 hu.symm) (lt_of_le_of_ne (dol2 v).2 hv.symm)
  have := abs_le.1 (cs u v)
  rw [kot, cos_arccos (by rw [le_div_iff₀ p]; linarith) (by rw [div_le_one p]; linarith), mul_div_cancel₀ _ p.ne']

/-- Največji in najmanjši smerni odvod.
pomozno -/
theorem naj {g : V} (hg : dol g ≠ 0) : (∀ e, dol e = 1 → dot g e = dol g * cos (kot g e) ∧ dot g e ≤ dol g ∧ -dol g ≤ dot g e) ∧
    dol ((1 / dol g) • g) = 1 ∧ dot g ((1 / dol g) • g) = dol g ∧ dot g (-((1 / dol g) • g)) = -dol g := by
  have q := (dol2 g).1
  have a : dot g ((1 / dol g) • g) = dol g := by
    have : dot g ((1 / dol g) • g) = 1 / dol g * dot g g := by simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    rw [this, ← q]; field_simp
  refine ⟨fun e he => ⟨by have := dot_kot hg (by rw [he]; exact one_ne_zero : dol e ≠ 0); rwa [he, mul_one] at this, ?_, ?_⟩, ?_, a, ?_⟩
  · have := (abs_le.1 (cs g e)).2; rwa [he, mul_one] at this
  · have := (abs_le.1 (cs g e)).1; rwa [he, mul_one] at this
  · refine dol_eq zero_le_one ?_
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    simp only [dot] at q
    field_simp
    linarith
  · have : dot g (-((1 / dol g) • g)) = -dot g ((1 / dol g) • g) := by simp only [dot, Prod.fst_neg, Prod.snd_neg]; ring
    rw [this, a]

/-- Smerni odvod je največji v smeri gradienta; g je gradient, e enotski.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#najvecji
besedilo: »Ker je $\nabla f \cdot \vec e = |\nabla f|\cos\alpha$ ($\alpha$ je kot med gradientom in smerjo $\vec e$), je smerni odvod največji v smeri gradienta in tam enak $|\nabla f|$; v nasprotni smeri je najmanjši, $-|\nabla f|$.« -/
theorem najvecji {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) (hg : dol (grad f p) ≠ 0) :
    (∀ e, dol e = 1 → Smerni f p e (dol (grad f p) * cos (kot (grad f p) e)) ∧ ∀ d, Smerni f p e d → -dol (grad f p) ≤ d ∧ d ≤ dol (grad f p)) ∧
    Smerni f p ((1 / dol (grad f p)) • grad f p) (dol (grad f p)) ∧ Smerni f p (-((1 / dol (grad f p)) • grad f p)) (-dol (grad f p)) := by
  obtain ⟨a, -, b, c⟩ := naj hg
  refine ⟨fun e he => ⟨(a e he).1 ▸ sme h e, fun d hd => ?_⟩, ?_, ?_⟩
  · rw [hd.unique (sme h e)]; exact ⟨(a e he).2.2, (a e he).2.1⟩
  · have := sme h ((1 / dol (grad f p)) • grad f p); rwa [b] at this
  · have := sme h (-((1 / dol (grad f p)) • grad f p)); rwa [c] at this

example := najvecji (f := Tp) (p := (1, 1, 0)) (by unfold Tp; fun_prop) (by rw [plosca.2.1, plosca.2.2.2.2.2.2.1]; exact (sqrt_pos.2 (by norm_num)).ne')

/-- Pravokotnost na nivojsko ploskev.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#nivojska
besedilo: »Gradient je pravokoten na nivojsko ploskev $f = c$. Če krivulja $\vec r(t)$ leži na ploskvi, je $f(\vec r(t)) = c$; odvod da $\nabla f \cdot \vec r\,' = 0$, torej je gradient pravokoten na vsako tangento.« -/
theorem nivojska {f : V → ℝ} {c : ℝ} {r : ℝ → V} {r' : V} {t : ℝ} (h : DifferentiableAt ℝ f (r t)) (hr : HasDerivAt r r' t) (hc : ∀ t, f (r t) = c) :
    dot (grad f (r t)) r' = 0 := by
  have a := ver h hr
  simp only [hc] at a
  exact a.unique (hasDerivAt_const t c)

example (t : ℝ) := nivojska (f := fun p => p.1 ^ 2 + p.2.1 ^ 2) (c := 1) (r := fun t => (cos t, sin t, 0)) (r' := (-sin t, cos t, 0)) (t := t)
  (by fun_prop) ((hasDerivAt_cos t).prodMk ((hasDerivAt_sin t).prodMk (hasDerivAt_const t 0))) fun t => cos_sq_add_sin_sq t

/-- Divergenca kot formalni skalarni produkt.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#divergenca
besedilo: »$$\operatorname{div} \vec F = \nabla \cdot \vec F = P_x + Q_y + R_z.$$« -/
theorem divergenca (P Q R : V → ℝ) (p : V) : div (fun q => (P q, Q q, R q)) p = dx P p + dy Q p + dz R p := by rw [div]

/-- Rotor: razvoj formalne determinante po prvi vrstici (koeficienti i, j, k) in po komponentah.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#rotor
besedilo: »po komponentah $\operatorname{rot}\vec F = \left(R_y - Q_z,\; P_z - R_x,\; Q_x - P_y\right)$.« -/
theorem rotor (P Q R : V → ℝ) (p : V) : rot (fun q => (P q, Q q, R q)) p = (dy R p - dz Q p, dz P p - dx R p, dx Q p - dy P p) := by rw [rot]

/-- Formalna determinanta: razvoj po prvi vrstici z odvodi namesto druge vrstice (∂_y R namesto produkta ∂_y · R).
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#rotor-det
besedilo: »$$\operatorname{rot}\vec F = \nabla \times \vec F = \begin{vmatrix} \vec i & \vec j & \vec k \\ \partial_x & \partial_y & \partial_z \\ P & Q & R \end{vmatrix},$$« -/
theorem rotor_det (P Q R : V → ℝ) (p : V) : (∀ i j k a b c u v w : ℝ, !![i, j, k; a, b, c; u, v, w].det = i * (b * w - c * v) - j * (a * w - c * u) + k * (a * v - b * u)) ∧
    rot (fun q => (P q, Q q, R q)) p = (dy R p - dz Q p) • (1, 0, 0) - (dx R p - dz P p) • (0, 1, 0) + (dx Q p - dy P p) • (0, 0, 1) := by
  refine ⟨fun i j k a b c u v w => ?_, ?_⟩
  · rw [Matrix.det_fin_three]; simp; ring
  · ext <;> simp [rot]

/-- Razvoj determinante po prvi vrstici: pri i, j, k stojijo komponente rotorja s predznaki +, −, +.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#rotor-predznaki
besedilo: »Druga komponenta je $P_z - R_x$, ne $R_x - P_z$. Varno: razvij determinanto po prvi vrstici z znaki $+, -, +$ ali uporabi ciklični vzorec $x \to y \to z$.« -/
theorem rotor_predznaki (P Q R : V → ℝ) (p : V) : (rot (fun q => (P q, Q q, R q)) p).2.1 = dz P p - dx R p ∧
    ∀ i j k : ℝ, dot (i, j, k) (rot (fun q => (P q, Q q, R q)) p) = i * (dy R p - dz Q p) - j * (dx R p - dz P p) + k * (dx Q p - dy P p) := by
  refine ⟨rfl, fun i j k => ?_⟩
  simp only [dot, rot]; ring

/-- Togo vrtenje v = ω × r.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#togo
besedilo: »Pri togem vrtenju s kotno hitrostjo $\vec\omega$ je hitrost $\vec v = \vec\omega \times \vec r$ in $\operatorname{rot}\vec v = 2\vec\omega$« -/
theorem togo (w : V) (x y z : ℝ) : kri w (x, y, z) = (w.2.1 * z - w.2.2 * y, w.2.2 * x - w.1 * z, w.1 * y - w.2.1 * x) ∧ rot (kri w) (x, y, z) = (2 : ℝ) • w := by
  refine ⟨rfl, ?_⟩
  rw [rot_eq (F := kri w) (py 0 0 w.1 (-w.2.1 * x) (fun t => by simp only [kri]; ring) rfl) (pz 0 0 (-w.1) (w.2.2 * x) (fun t => by simp only [kri]; ring) rfl)
    (pz 0 0 w.2.1 (-w.2.2 * y) (fun t => by simp only [kri]; ring) rfl) (px 0 0 (-w.2.1) (w.1 * y) (fun t => by simp only [kri]; ring) rfl)
    (px 0 0 w.2.2 (-w.1 * z) (fun t => by simp only [kri]; ring) rfl) (py 0 0 (-w.2.2) (w.2.1 * z) (fun t => by simp only [kri]; ring) rfl)]
  ext <;> simp <;> ring

/-- Ravninsko polje.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#ravninsko
besedilo: »Na ravnini $\vec F = (P, Q, 0)$ s $P$, $Q$ neodvisnima od $z$ ostane le tretja komponenta $Q_x - P_y$.« -/
theorem ravninsko (P Q : ℝ → ℝ → ℝ) (p : V) : rot (fun q => (P q.1 q.2.1, Q q.1 q.2.1, 0)) p =
    (0, 0, dx (fun q => Q q.1 q.2.1) p - dy (fun q => P q.1 q.2.1) p) := by
  simp [rot, dx, dy, dz]

/-- Identiteti.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#identiteti
besedilo: »$$\operatorname{rot}(\nabla f) = \vec 0, \qquad \operatorname{div}(\operatorname{rot}\vec F) = 0.$$« -/
theorem identiteti {f : V → ℝ} {F : V → V} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) (hF : ContDiffOn ℝ 2 F D) :
    ∀ p ∈ D, rot (grad f) p = 0 ∧ div (rot F) p = 0 := fun _ hp => ⟨rg hD hf hp, (dr hD hF hp).2⟩

example := identiteti (f := fun p => p.1) (F := fun p => p) isOpen_univ (by fun_prop) (by fun_prop) 0 (Set.mem_univ _)

/-- Dokaz identitet.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#identiteti-dokaz
besedilo: »Prva komponenta $\operatorname{rot}(\nabla f)$ je $f_{zy} - f_{yz} = 0$ po Schwarzovem izreku (mešana odvoda sta enaka pri $C^2$); drugi dve enako. Za drugo identiteto: $\operatorname{div}(\operatorname{rot}\vec F) = (R_y - Q_z)_x + (P_z - R_x)_y + (Q_x - P_y)_z$; členi se paroma odštejejo, na primer $R_{yx} - R_{xy} = 0$. $\square$« -/
theorem identiteti_dokaz {f : V → ℝ} {F : V → V} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) (hF : ContDiffOn ℝ 2 F D) {p : V} (hp : p ∈ D) :
    (rot (grad f) p).1 = dy (dz f) p - dz (dy f) p ∧ dy (dz f) p - dz (dy f) p = 0 ∧ (rot (grad f) p).2 = 0 ∧
    div (rot F) p = dx (fun q => dy (fun q => (F q).2.2) q - dz (fun q => (F q).2.1) q) p + dy (fun q => dz (fun q => (F q).1) q - dx (fun q => (F q).2.2) q) p +
      dz (fun q => dx (fun q => (F q).2.1) q - dy (fun q => (F q).1) q) p ∧ div (rot F) p = 0 ∧
    dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p = 0 := by
  have h3 : ContDiffOn ℝ 2 (fun q => (F q).2.2) D := (contDiff_snd.comp contDiff_snd).comp_contDiffOn hF
  exact ⟨rfl, sub_eq_zero.2 (schw hD hf hp).1, by rw [rg hD hf hp]; rfl, rfl, (dr hD hF hp).2, sub_eq_zero.2 (schw hD h3 hp).2.2⟩

example := identiteti_dokaz (f := fun p => p.1) (F := fun p => p) (p := 0) isOpen_univ (by fun_prop) (by fun_prop) (Set.mem_univ _)

/-- F je na D potencialno: obstaja potencial φ z ∇φ = F. -/
def Potencialno (F : V → V) (D : Set V) : Prop := ∃ φ : V → ℝ, ∀ p ∈ D, DifferentiableAt ℝ φ p ∧ grad φ p = F p

/-- Potencial polja razreda C¹ je razreda C², zato je rotor nič.
pomozno -/
theorem pot_rot {F : V → V} {D : Set V} (hD : IsOpen D) (hF : ContDiffOn ℝ 1 F D) (h : Potencialno F D) : ∀ p ∈ D, rot F p = 0 := by
  obtain ⟨φ, hφ⟩ := h
  let e1 : V →L[ℝ] ℝ := ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)
  let e2 : V →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))
  let e3 : V →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))
  have h1 : ContDiffOn ℝ 1 (fun q => (F q).1) D := contDiff_fst.comp_contDiffOn hF
  have h2 : ContDiffOn ℝ 1 (fun q => (F q).2.1) D := (contDiff_fst.comp contDiff_snd).comp_contDiffOn hF
  have h3 : ContDiffOn ℝ 1 (fun q => (F q).2.2) D := (contDiff_snd.comp contDiff_snd).comp_contDiffOn hF
  have e : ∀ p ∈ D, fderiv ℝ φ p = (F p).1 • e1 + (F p).2.1 • e2 + (F p).2.2 • e3 := fun p hp => ContinuousLinearMap.ext fun v => by
    rw [dif (hφ p hp).1, (hφ p hp).2]; rfl
  have hc : ContDiffOn ℝ (1 + 1) φ D := (contDiffOn_succ_iff_fderiv_of_isOpen hD).2 ⟨fun p hp => (hφ p hp).1.differentiableWithinAt, by simp,
    (((h1.smul contDiffOn_const).add (h2.smul contDiffOn_const)).add (h3.smul contDiffOn_const)).congr e⟩
  intro p hp
  have r := rg hD (by simpa [one_add_one_eq_two] using hc) hp
  have ev : ∀ᶠ q in 𝓝 p, grad φ q = F q := (hD.eventually_mem hp).mono fun q hq => (hφ q hq).2
  have k1 := lok (ev.mono fun q hq => congrArg (fun v : V => v.1) hq)
  have k2 := lok (ev.mono fun q hq => congrArg (fun v : V => v.2.1) hq)
  have k3 := lok (ev.mono fun q hq => congrArg (fun v : V => v.2.2) hq)
  rw [← r, rot, rot, k1.2.1, k1.2.2, k2.1, k2.2.2, k3.1, k3.2.1]

/-- Potencialno polje razreda C¹ ima rotor nič.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#potencialno-rot
besedilo: »Po izreku ima potencialno polje rotor nič« -/
theorem potencialno_rot {F : V → V} {D : Set V} (hD : IsOpen D) (hF : ContDiffOn ℝ 1 F D) (h : Potencialno F D) : ∀ p ∈ D, rot F p = 0 := pot_rot hD hF h

/-- Ničelno polje je potencialno.
pomozno -/
theorem pot_0 (D : Set V) : Potencialno (fun _ => 0) D := ⟨fun _ => 0, fun p _ => ⟨by fun_prop, by simp [grad, dx, dy, dz]⟩⟩

/-- Polje (y, x, 0) ima potencial xy.
pomozno -/
theorem pxy (D : Set V) : Potencialno (fun p => (p.2.1, p.1, 0)) D :=
  ⟨fun p => p.1 * p.2.1, fun p _ => ⟨by fun_prop, by simp [grad, dx, dy, dz]⟩⟩

example := potencialno_rot (F := fun p => (p.2.1, p.1, 0)) isOpen_univ (by fun_prop) (pxy univ) 0 (Set.mem_univ _)

/-- Obstoj potenciala: na ℝ³ in na vsaki odprti konveksni množici (kvader, krogla).
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#potencial
besedilo: »Če je $\vec F$ razreda $C^1$ na $\mathbb R^3$ (ali na kvadru, krogli) in $\operatorname{rot}\vec F = \vec 0$, je $\vec F$ potencialno.« -/
theorem potencial {F : V → V} : (ContDiff ℝ 1 F → (∀ p, rot F p = 0) → Potencialno F univ) ∧
    ∀ D : Set V, IsOpen D → Convex ℝ D → ContDiffOn ℝ 1 F D → (∀ p ∈ D, rot F p = 0) → Potencialno F D :=
  ⟨fun h hr => pot isOpen_univ convex_univ (h.differentiable one_ne_zero).differentiableOn fun p _ => hr p,
    fun _ hD hk h hr => pot hD hk (h.differentiableOn one_ne_zero) hr⟩

example := (potencial (F := fun p => (p.2.1, p.1, 0))).1 (by fun_prop) fun p => by simp [rot, dx, dy, dz]

/-- Divergenca produkta in Laplaceov operator.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#produkt
besedilo: »Še dve pravili: $\operatorname{div}(f\vec F) = \nabla f \cdot \vec F + f\operatorname{div}\vec F$ in **Laplaceov operator** $\Delta f = \operatorname{div}(\nabla f) = f_{xx} + f_{yy} + f_{zz}$.« -/
theorem produkt {f : V → ℝ} {F : V → V} {p : V} (hf : DifferentiableAt ℝ f p) (hF : DifferentiableAt ℝ F p) :
    div (fun q => f q • F q) p = dot (grad f p) (F p) + f p * div F p ∧ lap f p = div (grad f) p ∧ div (grad f) p = dx (dx f) p + dy (dy f) p + dz (dz f) p := by
  refine ⟨?_, rfl, rfl⟩
  have a := (par hf).1.mul (par hF.fst).1
  have b := (par hf).2.1.mul (par hF.snd.fst).2.1
  have c := (par hf).2.2.1.mul (par hF.snd.snd).2.2.1
  rw [div_eq (F := fun q => f q • F q) a.deriv b.deriv c.deriv]
  simp only [dot, grad, div]; ring

example := produkt (f := fun p => p.1) (F := fun p => p) (p := 0) (by fun_prop) (by fun_prop)

/-- Polje vrtenja (−ωy, ωx, 0).
pomozno -/
theorem vrt (w x y z : ℝ) : div (fun p => (-w * p.2.1, w * p.1, 0)) (x, y, z) = 0 + 0 + 0 ∧ rot (fun p => (-w * p.2.1, w * p.1, 0)) (x, y, z) = (0, 0, w + w) := by
  constructor
  · exact div_eq (px 0 0 0 (-w * y) (fun t => by ring) (by ring)) (py 0 0 0 (w * x) (fun t => by ring) (by ring)) (pz 0 0 0 0 (fun t => by ring) (by ring))
  · rw [rot_eq (F := fun p => (-w * p.2.1, w * p.1, 0)) (a := 0) (b := 0) (c := 0) (d := 0) (e := w) (f := -w) (py 0 0 0 0 (fun t => by ring) (by ring))
      (pz 0 0 0 (w * x) (fun t => by ring) (by ring)) (pz 0 0 0 (-w * y) (fun t => by ring) (by ring)) (px 0 0 0 0 (fun t => by ring) (by ring))
      (px 0 0 w 0 (fun t => by ring) (by ring)) (py 0 0 (-w) 0 (fun t => by ring) (by ring))]
    norm_num

/-- Polje (−y, x, 0).
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#premisli
besedilo: »Divergenca je $0 + 0 + 0 = 0$: tok kroži, nikjer ne izvira. Rotor je $(0, 0, 2) \ne \vec 0$, zato polje ni gradient (gradient ima rotor nič).« -/
theorem premisli : (∀ p, div (fun p => (-p.2.1, p.1, 0)) p = 0 + 0 + 0) ∧ (0 : ℝ) + 0 + 0 = 0 ∧ (∀ p, rot (fun p => (-p.2.1, p.1, 0)) p = (0, 0, 2)) ∧
    ((0, 0, 2) : V) ≠ 0 ∧ ¬ Potencialno (fun p => (-p.2.1, p.1, 0)) univ := by
  have e : (fun p : V => ((-p.2.1, p.1, 0) : V)) = fun p => (-1 * p.2.1, 1 * p.1, 0) := by ext p <;> simp
  have r : ∀ p, rot (fun p => (-p.2.1, p.1, 0)) p = (0, 0, 2) := fun p => by rw [e, (vrt 1 p.1 p.2.1 p.2.2).2]; norm_num
  have n : ((0, 0, 2) : V) ≠ 0 := by simp
  exact ⟨fun p => by rw [e]; exact (vrt 1 p.1 p.2.1 p.2.2).1, by norm_num, r, n,
    fun h => n (by rw [← r 0]; exact pot_rot isOpen_univ (by fun_prop) h 0 (Set.mem_univ _))⟩

/-! ## Primer 1 -/

/-- Formula primera.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-formula
besedilo: »$D_{\vec e}f = \nabla f \cdot \vec e$, $\vec e = \frac{\vec a}{|\vec a|}$; največja hitrost je $|\nabla f|$« -/
theorem p1_formula {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) (a : V) (hg : dol (grad f p) ≠ 0) :
    Smerni f p ((1 / dol a) • a) (dot (grad f p) ((1 / dol a) • a)) ∧ (∀ e d, dol e = 1 → Smerni f p e d → d ≤ dol (grad f p)) ∧
    Smerni f p ((1 / dol (grad f p)) • grad f p) (dol (grad f p)) :=
  ⟨sme h _, fun e d he hd => (((najvecji h hg).1 e he).2 d hd).2, (najvecji h hg).2.1⟩

example := p1_formula (f := Tp) (p := (1, 1, 0)) (by unfold Tp; fun_prop) (1, 0, 0) (by rw [plosca.2.1, plosca.2.2.2.2.2.2.1]; exact (sqrt_pos.2 (by norm_num)).ne')

/-- f = x²y + yz³. -/
def f1 (p : V) : ℝ := p.1 ^ 2 * p.2.1 + p.2.1 * p.2.2 ^ 3

/-- Gradient.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-1
besedilo: »Gradient: $\nabla f = (2xy,\; x^2 + z^3,\; 3yz^2)$.« -/
theorem p1_1 (x y z : ℝ) : grad f1 (x, y, z) = (2 * x * y, x ^ 2 + z ^ 3, 3 * y * z ^ 2) :=
  grad_eq (px 0 y 0 (y * z ^ 3) (fun t => by simp only [f1]; ring) (by ring)) (py 0 0 (x ^ 2 + z ^ 3) 0 (fun t => by simp only [f1]; ring) (by ring))
    (pz y 0 0 (x ^ 2 * y) (fun t => by simp only [f1]; ring) (by ring))

/-- V točki.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-2
besedilo: »V točki $(1, 2, 1)$: $\nabla f = (4, 2, 6)$.« -/
theorem p1_2 : grad f1 (1, 2, 1) = (4, 2, 6) := by rw [p1_1]; norm_num

/-- Enotska smer.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-3
besedilo: »$|\vec a| = \sqrt{4 + 1 + 4} = 3$, zato $\vec e = \frac13(2, -1, 2)$; smer mora biti enotska.« -/
theorem p1_3 : dol (2, -1, 2) = √(4 + 1 + 4) ∧ √(4 + 1 + 4 : ℝ) = 3 ∧ (1 / dol (2, -1, 2)) • ((2, -1, 2) : V) = (1 / 3 : ℝ) • (2, -1, 2) ∧
    dol ((1 / 3 : ℝ) • (2, -1, 2)) = 1 := by
  have h : dol (2, -1, 2) = 3 := dol_eq (by norm_num) (by norm_num)
  have s : √(4 + 1 + 4 : ℝ) = 3 := by rw [show (4 + 1 + 4 : ℝ) = 3 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  exact ⟨by rw [h, s], s, by rw [h], dol_eq zero_le_one (by norm_num)⟩

/-- Smerni odvod.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-4
besedilo: »$D_{\vec e}f = \frac{8 - 2 + 12}{3} = 6$.« -/
theorem p1_4 : Smerni f1 (1, 2, 1) ((1 / 3 : ℝ) • (2, -1, 2)) ((8 - 2 + 12) / 3) ∧ ((8 : ℝ) - 2 + 12) / 3 = 6 := by
  refine ⟨?_, by norm_num⟩
  have := sme (f := f1) (p := (1, 2, 1)) (by unfold f1; fun_prop) ((1 / 3 : ℝ) • (2, -1, 2))
  rw [p1_2] at this
  convert this using 1
  simp [dot]; norm_num

/-- Dolžina gradienta.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-5
besedilo: »$|\nabla f| = \sqrt{16 + 4 + 36} = \sqrt{56} = 7{,}48$.« -/
theorem p1_5 : dol (grad f1 (1, 2, 1)) = √(16 + 4 + 36) ∧ √(16 + 4 + 36 : ℝ) = √56 ∧ |√56 - 7.48| < 0.005 :=
  ⟨by rw [p1_2, dol]; norm_num, by norm_num, meja (lt_sqrt_of_sq_lt (by norm_num)) ((sqrt_lt' (by norm_num)).2 (by norm_num))⟩

/-- Odgovor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p1-6
besedilo: »Odgovor: smerni odvod je $6$, največja hitrost naraščanja $\sqrt{56} \approx 7{,}48$ v smeri $(4, 2, 6)$.« -/
theorem p1_6 : Smerni f1 (1, 2, 1) ((1 / dol (2, -1, 2)) • (2, -1, 2)) 6 ∧ (∀ e d, dol e = 1 → Smerni f1 (1, 2, 1) e d → d ≤ √56) ∧
    Smerni f1 (1, 2, 1) ((1 / √56) • (4, 2, 6)) √56 ∧ |√56 - 7.48| < 0.005 := by
  have h : DifferentiableAt ℝ f1 (1, 2, 1) := by unfold f1; fun_prop
  have l : dol (grad f1 (1, 2, 1)) = √56 := p1_5.1.trans p1_5.2.1
  have k := p1_formula h (2, -1, 2) (by rw [l]; exact (sqrt_pos.2 (by norm_num)).ne')
  rw [l, p1_2] at k
  exact ⟨by rw [p1_3.2.2.1]; exact p1_4.2 ▸ p1_4.1, k.2.1, k.2.2, p1_5.2.2⟩

example := p1_6.2.1 ((1 / dol (2, -1, 2)) • (2, -1, 2)) 6 (by rw [p1_3.2.2.1]; exact p1_3.2.2.2) p1_6.1

/-- Neenotska smer.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#napaka-smer
besedilo: »Pri $\vec a = (2, -1, 2)$ je $\nabla f \cdot \vec a = 18$, smerni odvod pa $6$.« -/
theorem napaka_smer : dot (grad f1 (1, 2, 1)) (2, -1, 2) = 18 ∧ Smerni f1 (1, 2, 1) ((1 / dol (2, -1, 2)) • (2, -1, 2)) 6 ∧ (18 : ℝ) / 3 = 6 :=
  ⟨by rw [p1_2]; norm_num [dot], p1_6.1, by norm_num⟩

/-! ## Primer 2 -/

/-- Polje pomikov. -/
noncomputable def u2 (p : V) : V := (1 / 1000 * (2 * p.1 + p.2.1), 1 / 1000 * (-p.1 + 0.5 * p.2.1), 0)

/-- Divergenca.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p2-1
besedilo: »Divergenca: $\operatorname{div}\vec u = 10^{-3}(2 + 0{,}5 + 0) = 2{,}5 \cdot 10^{-3}$.« -/
theorem p2_1 (p : V) : div u2 p = 1 / 1000 * (2 + 0.5 + 0) ∧ (1 / 1000 : ℝ) * (2 + 0.5 + 0) = 2.5 * (1 / 1000) := by
  refine ⟨?_, by norm_num⟩
  rw [show p = (p.1, p.2.1, p.2.2) from rfl, div_eq (F := u2) (px 0 0 (2 / 1000) (1 / 1000 * p.2.1) (fun t => by simp only [u2]; ring) rfl)
    (py 0 0 (1 / 1000 * 0.5) (-(1 / 1000) * p.1) (fun t => by simp only [u2]; ring) rfl) (pz 0 0 0 0 (fun t => by simp only [u2]; ring) rfl)]
  norm_num

/-- Sprememba prostornine.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p2-2
besedilo: »Sprememba prostornine: $\Delta V = 2{,}5 \cdot 10^{-3} \cdot 1000\,\mathrm{mL} = 2{,}5\,\mathrm{mL}$; material se razširi.« -/
theorem p2_2 (p : V) : div u2 p * 1000 = 2.5 * (1 / 1000) * 1000 ∧ (2.5 : ℝ) * (1 / 1000) * 1000 = 2.5 ∧ (0 : ℝ) < 2.5 :=
  ⟨by rw [(p2_1 p).1, (p2_1 p).2], by norm_num, by norm_num⟩

/-- Rotor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p2-3
besedilo: »Rotor: ostane le $z$-komponenta, $Q_x - P_y = 10^{-3}(-1 - 1) = -2 \cdot 10^{-3}$.« -/
theorem p2_3 (p : V) : rot u2 p = (0, 0, 1 / 1000 * (-1 - 1)) ∧ (1 / 1000 : ℝ) * (-1 - 1) = -2 * (1 / 1000) := by
  refine ⟨?_, by norm_num⟩
  rw [show p = (p.1, p.2.1, p.2.2) from rfl, rot_eq (F := u2) (py 0 0 0 0 (fun t => by simp only [u2]; ring) rfl)
    (pz 0 0 0 (1 / 1000 * (-p.1 + 0.5 * p.2.1)) (fun t => by simp only [u2]; ring) rfl) (pz 0 0 0 (1 / 1000 * (2 * p.1 + p.2.1)) (fun t => by simp only [u2]; ring) rfl)
    (px 0 0 0 0 (fun t => by simp only [u2]; ring) rfl) (px 0 0 (-(1 / 1000)) (1 / 1000 * 0.5 * p.2.1) (fun t => by simp only [u2]; ring) rfl)
    (py 0 0 (1 / 1000) (1 / 1000 * 2 * p.1) (fun t => by simp only [u2]; ring) rfl)]
  norm_num

/-- Zasuk.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p2-4
besedilo: »Zasuk: $\theta_z = \frac12 \cdot (-2 \cdot 10^{-3}) = -10^{-3}\,\mathrm{rad}$« -/
theorem p2_4 (p : V) : ((1 / 2 : ℝ) • rot u2 p).2.2 = 1 / 2 * (-2 * (1 / 1000)) ∧ (1 / 2 : ℝ) * (-2 * (1 / 1000)) = -(1 / 1000) :=
  ⟨by rw [(p2_3 p).1, (p2_3 p).2]; rfl, by norm_num⟩

/-- Odgovor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p2-5
besedilo: »Odgovor: prostornina se poveča za $0{,}25\,\%$ ($2{,}5\,\mathrm{mL}$ na liter), koščki materiala se zasukajo za $10^{-3}\,\mathrm{rad} \approx 0{,}057^\circ$ v smeri urinega kazalca.« -/
theorem p2_5 (p : V) : div u2 p = 0.25 / 100 ∧ div u2 p * 1000 = 2.5 ∧ ((1 / 2 : ℝ) • rot u2 p) = (0, 0, -(1 / 1000)) ∧ |1 / 1000 * (180 / π) - 0.057| < 0.0005 := by
  refine ⟨by rw [(p2_1 p).1]; norm_num, by rw [(p2_1 p).1]; norm_num, by rw [(p2_3 p).1]; ext <;> norm_num, ?_⟩
  have a := pi_gt_d4
  have b := pi_lt_d4
  have p := pi_pos
  rw [show 1 / 1000 * (180 / π) = 0.18 / π by ring]
  exact meja (by rw [lt_div_iff₀ p]; nlinarith) (by rw [div_lt_iff₀ p]; nlinarith)

/-! ## Primer 3 -/

/-- Polje s parametrom a. -/
def F3 (a : ℝ) (p : V) : V := (2 * p.1 * p.2.1 + p.2.2 ^ 3, p.1 ^ 2 + 2 * p.2.1 * p.2.2, a * p.1 * p.2.2 ^ 2 + p.2.1 ^ 2)

/-- Formule primera 3.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-formula
besedilo: »$\operatorname{rot}\vec F = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$; na $\mathbb R^3$: $\operatorname{rot}\vec F = \vec 0 \Rightarrow \vec F = \nabla\varphi$; $\operatorname{div}\vec F = P_x + Q_y + R_z$« -/
theorem p3_formula {P Q R : V → ℝ} (hF : ContDiff ℝ 1 fun q => ((P q, Q q, R q) : V)) (p : V) :
    rot (fun q => (P q, Q q, R q)) p = (dy R p - dz Q p, dz P p - dx R p, dx Q p - dy P p) ∧
    ((∀ p, rot (fun q => (P q, Q q, R q)) p = 0) → ∃ φ : V → ℝ, ∀ p, (P p, Q p, R p) = grad φ p) ∧ div (fun q => (P q, Q q, R q)) p = dx P p + dy Q p + dz R p :=
  ⟨rfl, fun h => by obtain ⟨φ, hφ⟩ := potencial.1 hF h; exact ⟨φ, fun p => (hφ p (Set.mem_univ _)).2.symm⟩, rfl⟩

example := (p3_formula (P := fun p => p.2.1) (Q := fun p => p.1) (R := fun _ => 0) (by fun_prop) 0).2.1 fun p => by simp [rot, dx, dy, dz]

/-- Komponente rotorja.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-1
besedilo: »Komponente rotorja: $R_y - Q_z = 2y - 2y = 0$; $P_z - R_x = 3z^2 - az^2$; $Q_x - P_y = 2x - 2x = 0$.« -/
theorem p3_1 (a x y z : ℝ) : dy (fun q => (F3 a q).2.2) (x, y, z) - dz (fun q => (F3 a q).2.1) (x, y, z) = 2 * y - 2 * y ∧ 2 * y - 2 * y = 0 ∧
    dz (fun q => (F3 a q).1) (x, y, z) - dx (fun q => (F3 a q).2.2) (x, y, z) = 3 * z ^ 2 - a * z ^ 2 ∧
    dx (fun q => (F3 a q).2.1) (x, y, z) - dy (fun q => (F3 a q).1) (x, y, z) = 2 * x - 2 * x ∧ 2 * x - 2 * x = 0 := by
  rw [py (f := fun q => (F3 a q).2.2) 0 1 0 (a * x * z ^ 2) (fun t => by simp only [F3]; ring) rfl, pz (f := fun q => (F3 a q).2.1) 0 0 (2 * y) (x ^ 2) (fun t => by simp only [F3]; ring) rfl,
    pz (f := fun q => (F3 a q).1) 1 0 0 (2 * x * y) (fun t => by simp only [F3]; ring) rfl, px (f := fun q => (F3 a q).2.2) 0 0 (a * z ^ 2) (y ^ 2) (fun t => by simp only [F3]; ring) rfl,
    px (f := fun q => (F3 a q).2.1) 0 1 0 (2 * y * z) (fun t => by simp only [F3]; ring) rfl, py (f := fun q => (F3 a q).1) 0 0 (2 * x) (z ^ 3) (fun t => by simp only [F3]; ring) rfl]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Rotor je nič natanko pri a = 3; tedaj je polje potencialno.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-2
besedilo: »Rotor je nič natanko pri $a = 3$. Polje je razreda $C^1$ na vsem $\mathbb R^3$, zato je po izreku tedaj potencialno.« -/
theorem p3_2 (a : ℝ) : ((∀ p, rot (F3 a) p = 0) ↔ a = 3) ∧ ContDiff ℝ 1 (F3 a) ∧ (Potencialno (F3 a) univ ↔ a = 3) := by
  have r : ∀ x y z, rot (F3 a) (x, y, z) = (0, (3 - a) * z ^ 2, 0) := fun x y z => by
    have h := p3_1 a x y z
    rw [rot, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]; ext <;> simp; ring
  have c : ContDiff ℝ 1 (F3 a) := by unfold F3; fun_prop
  have k : (∀ p, rot (F3 a) p = 0) ↔ a = 3 := by
    constructor
    · intro h
      have := congrArg (fun v : V => v.2.1) ((r 0 0 1).symm.trans (h _))
      simp at this; linarith
    · rintro rfl p; rw [show p = (p.1, p.2.1, p.2.2) from rfl, r]; simp
  exact ⟨k, c, fun h => k.1 fun p => pot_rot isOpen_univ c.contDiffOn h p (Set.mem_univ _), fun h => potencial.1 c (k.2 h)⟩

/-- Integracija po x.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-3
besedilo: »Iz $\varphi_x = 2xy + z^3$ z integracijo po $x$: $\varphi = x^2y + xz^3 + g(y, z)$.« -/
theorem p3_3 {φ : V → ℝ} (h : ∀ x y z, HasDerivAt (fun t => φ (t, y, z)) (2 * x * y + z ^ 3) x) :
    ∃ g : ℝ → ℝ → ℝ, ∀ x y z, φ (x, y, z) = x ^ 2 * y + x * z ^ 3 + g y z :=
  ⟨fun y z => φ (0, y, z), fun x y z => by
    have := en_odvod (h · y z) (g := fun t => t ^ 2 * y + t * z ^ 3) (fun t => pol 0 y (z ^ 3) 0 (fun t => by ring) (by ring)) x
    rw [this]; ring⟩

/-- Potencial.
pomozno -/
def fi (p : V) : ℝ := p.1 ^ 2 * p.2.1 + p.1 * p.2.2 ^ 3 + p.2.1 ^ 2 * p.2.2

example := p3_3 (φ := fi) fun x y z => pol 0 y (z ^ 3) (y ^ 2 * z) (fun t => by simp only [fi]; ring) (by ring)

/-- Integracija po y.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-4
besedilo: »Iz $\varphi_y = x^2 + g_y = x^2 + 2yz$ sledi $g_y = 2yz$, torej $g = y^2z + h(z)$.« -/
theorem p3_4 {g g' : ℝ → ℝ → ℝ} (hg : ∀ y z, HasDerivAt (fun t => g t z) (g' y z) y) (h : ∀ x y z : ℝ, x ^ 2 + g' y z = x ^ 2 + 2 * y * z) :
    (∀ y z, g' y z = 2 * y * z) ∧ ∃ k : ℝ → ℝ, ∀ y z, g y z = y ^ 2 * z + k z := by
  have e : ∀ y z, g' y z = 2 * y * z := fun y z => by have := h 0 y z; linarith
  refine ⟨e, fun z => g 0 z, fun y z => ?_⟩
  have := en_odvod (fun t => (hg t z).congr_deriv (e t z)) (g := fun t => t ^ 2 * z) (fun t => pol 0 z 0 0 (fun t => by ring) (by ring)) y
  rw [this]; ring

example := p3_4 (g := fun y z => y ^ 2 * z) (g' := fun y z => 2 * y * z) (fun y z => pol 0 z 0 0 (fun t => by ring) (by ring)) fun _ _ _ => rfl

/-- Integracija po z.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-5
besedilo: »Iz $\varphi_z = 3xz^2 + y^2 + h'(z) = 3xz^2 + y^2$ sledi $h' = 0$, $h = C$; pogoj v izhodišču da $C = 0$.« -/
theorem p3_5 {k k' : ℝ → ℝ} (hk : ∀ z, HasDerivAt k (k' z) z) (h : ∀ x y z : ℝ, 3 * x * z ^ 2 + y ^ 2 + k' z = 3 * x * z ^ 2 + y ^ 2)
    (h0 : (0 : ℝ) ^ 2 * 0 + 0 * 0 ^ 3 + (0 ^ 2 * 0 + k 0) = 0) : (∀ z, k' z = 0) ∧ (∃ C, ∀ z, k z = C) ∧ ∀ z, k z = 0 := by
  have e : ∀ z, k' z = 0 := fun z => by have := h 0 0 z; linarith
  have c : ∀ z, k z = k 0 := fun z => by have := en_odvod (fun t => (hk t).congr_deriv (e t)) (fun t => hasDerivAt_const t (0 : ℝ)) z; linarith
  exact ⟨e, ⟨k 0, c⟩, fun z => by rw [c]; linarith⟩

example := p3_5 (k := fun _ => 0) (k' := fun _ => 0) (fun z => hasDerivAt_const z 0) (fun _ _ _ => add_zero _) (by norm_num)

/-- Preizkus potenciala.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-6
besedilo: »Potencial: $\varphi = x^2y + xz^3 + y^2z$. Preizkus: $\nabla\varphi = (2xy + z^3,\; x^2 + 2yz,\; 3xz^2 + y^2) = \vec F$.« -/
theorem p3_6 (x y z : ℝ) : fi (x, y, z) = x ^ 2 * y + x * z ^ 3 + y ^ 2 * z ∧ grad fi (x, y, z) = (2 * x * y + z ^ 3, x ^ 2 + 2 * y * z, 3 * x * z ^ 2 + y ^ 2) ∧
    grad fi (x, y, z) = F3 3 (x, y, z) := by
  have g : grad fi (x, y, z) = (2 * x * y + z ^ 3, x ^ 2 + 2 * y * z, 3 * x * z ^ 2 + y ^ 2) :=
    grad_eq (px 0 y (z ^ 3) (y ^ 2 * z) (fun t => by simp only [fi]; ring) (by ring)) (py 0 z (x ^ 2) (x * z ^ 3) (fun t => by simp only [fi]; ring) (by ring))
      (pz x 0 (y ^ 2) (x ^ 2 * y) (fun t => by simp only [fi]; ring) (by ring))
  exact ⟨rfl, g, g⟩

/-- Divergenca.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-7
besedilo: »Divergenca: $\operatorname{div}\vec F = 2y + 2z + 6xz$; v točki $(1, -1, 2)$: $-2 + 4 + 12 = 14$.« -/
theorem p3_7 : (∀ x y z : ℝ, div (F3 3) (x, y, z) = 2 * y + 2 * z + 6 * x * z) ∧ div (F3 3) (1, -1, 2) = -2 + 4 + 12 ∧ (-2 : ℝ) + 4 + 12 = 14 := by
  have d : ∀ x y z : ℝ, div (F3 3) (x, y, z) = 2 * y + 2 * z + 6 * x * z := fun x y z =>
    div_eq (px 0 0 (2 * y) (z ^ 3) (fun t => by simp only [F3]; ring) (by ring)) (py 0 0 (2 * z) (x ^ 2) (fun t => by simp only [F3]; ring) (by ring))
      (pz 0 (3 * x) 0 (y ^ 2) (fun t => by simp only [F3]; ring) (by ring))
  exact ⟨d, by rw [d]; norm_num, by norm_num⟩

/-- Odgovor: a = 3 in edini potencial z φ(0) = 0.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p3-8
besedilo: »Odgovor: $a = 3$, $\varphi = x^2y + xz^3 + y^2z$, $\operatorname{div}\vec F(1, -1, 2) = 14$. (Vrednost $\varphi(1, -1, 2) = 9$« -/
theorem p3_8 : (∀ a, Potencialno (F3 a) univ ↔ a = 3) ∧
    (∀ φ : V → ℝ, ((∀ p, DifferentiableAt ℝ φ p ∧ grad φ p = F3 3 p) ∧ φ (0, 0, 0) = 0) ↔ φ = fun p => p.1 ^ 2 * p.2.1 + p.1 * p.2.2 ^ 3 + p.2.1 ^ 2 * p.2.2) ∧
    div (F3 3) (1, -1, 2) = 14 ∧ fi (1, -1, 2) = 9 := by
  refine ⟨fun a => (p3_2 a).2.2, fun φ => ⟨fun ⟨h, h0⟩ => ?_, ?_⟩, p3_7.2.1.trans p3_7.2.2, by norm_num [fi]⟩
  · have hx : ∀ x y z, HasDerivAt (fun t => φ (t, y, z)) (2 * x * y + z ^ 3) x := fun x y z =>
      (par (h (x, y, z)).1).1.congr_deriv (congrArg (fun v : V => v.1) (h (x, y, z)).2)
    have hy : ∀ x y z, HasDerivAt (fun t => φ (x, t, z)) (x ^ 2 + 2 * y * z) y := fun x y z =>
      (par (h (x, y, z)).1).2.1.congr_deriv (congrArg (fun v : V => v.2.1) (h (x, y, z)).2)
    have hz : ∀ x y z, HasDerivAt (fun t => φ (x, y, t)) (3 * x * z ^ 2 + y ^ 2) z := fun x y z =>
      (par (h (x, y, z)).1).2.2.1.congr_deriv (congrArg (fun v : V => v.2.2) (h (x, y, z)).2)
    funext p
    obtain ⟨x, y, z⟩ := p
    have a := en_odvod (hx · y z) (g := fun t => t ^ 2 * y + t * z ^ 3) (fun t => pol 0 y (z ^ 3) 0 (fun t => by ring) (by ring)) x
    have b := en_odvod (hy 0 · z) (g := fun t => t ^ 2 * z) (fun t => pol 0 z 0 0 (fun t => by ring) (by ring)) y
    have c := en_odvod (hz 0 0 ·) (g := fun _ => 0) (fun t => (hasDerivAt_const t (0 : ℝ)).congr_deriv (by ring)) z
    rw [a, b, c, h0]; ring
  · rintro rfl
    exact ⟨fun p => ⟨by fun_prop, (p3_6 p.1 p.2.1 p.2.2).2.2⟩, by norm_num⟩

example := (p3_8.2.1 fi).2 rfl

/-! ## Primer 4 -/

/-- Formuli.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p4-formula
besedilo: »$\operatorname{div}\vec v = P_x + Q_y + R_z$; $\operatorname{rot}\vec v = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$« -/
theorem p4_formula (P Q R : V → ℝ) (p : V) : div (fun q => (P q, Q q, R q)) p = dx P p + dy Q p + dz R p ∧
    rot (fun q => (P q, Q q, R q)) p = (dy R p - dz Q p, dz P p - dx R p, dx Q p - dy P p) := ⟨rfl, rfl⟩

/-- Parcialni odvodi.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p4-1
besedilo: »$P = -\omega y$, $Q = \omega x$, $R = 0$; $P_x = 0$, $Q_y = 0$, $R_z = 0$.« -/
theorem p4_1 (w x y z : ℝ) : dx (fun p => -w * p.2.1) (x, y, z) = 0 ∧ dy (fun p => w * p.1) (x, y, z) = 0 ∧ dz (fun _ => 0) (x, y, z) = 0 :=
  ⟨px 0 0 0 (-w * y) (fun t => by ring) (by ring), py 0 0 0 (w * x) (fun t => by ring) (by ring), pz 0 0 0 0 (fun t => by ring) (by ring)⟩

/-- Rezultat.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#p4-2
besedilo: »$\operatorname{div}\vec v = 0$ (togo vrtenje ne stiska materiala) in $\operatorname{rot}\vec v = (0, 0, \omega + \omega) = (0, 0, 2\omega)$, kar je res $2\vec\omega$ z $\vec\omega = (0, 0, \omega)$.« -/
theorem p4_2 (w : ℝ) (p : V) : div (fun p => (-w * p.2.1, w * p.1, 0)) p = 0 ∧ rot (fun p => (-w * p.2.1, w * p.1, 0)) p = (0, 0, w + w) ∧
    ((0, 0, w + w) : V) = (0, 0, 2 * w) ∧ ((0, 0, 2 * w) : V) = (2 : ℝ) • (0, 0, w) ∧ (fun p : V => ((-w * p.2.1, w * p.1, 0) : V)) = kri (0, 0, w) := by
  refine ⟨by rw [show p = (p.1, p.2.1, p.2.2) from rfl, (vrt w _ _ _).1]; norm_num, (vrt w p.1 p.2.1 p.2.2).2, by rw [two_mul], by simp, ?_⟩
  ext p <;> simp [kri]

/-! ## Polje okoli osi -/

/-- Polje (−y, x, 0)/(x² + y²). -/
noncomputable def Fo (p : V) : V := (-p.2.1 / (p.1 ^ 2 + p.2.1 ^ 2), p.1 / (p.1 ^ 2 + p.2.1 ^ 2), 0)

/-- Prostor brez osi z. -/
def Do : Set V := {p | p.1 ≠ 0 ∨ p.2.1 ≠ 0}

/-- Rotor polja okoli osi.
pomozno -/
theorem Fo_rot : ∀ p ∈ Do, rot Fo p = 0 := by
  rintro ⟨x, y, z⟩ hp
  have h : x ^ 2 + y ^ 2 ≠ 0 := by
    rcases hp with h | h
    · have h : x ≠ 0 := h
      positivity
    · have h : y ≠ 0 := h
      positivity
  have a : dx (fun q => (Fo q).2.1) (x, y, z) = (1 * (x ^ 2 + y ^ 2) - x * (2 * x)) / (x ^ 2 + y ^ 2) ^ 2 :=
    ((hasDerivAt_id' x).fun_div (pol 0 1 0 (y ^ 2) (fun t => by ring) (by ring) : HasDerivAt (fun t => t ^ 2 + y ^ 2) (2 * x) x) h).deriv
  have b : dy (fun q => (Fo q).1) (x, y, z) = (-1 * (x ^ 2 + y ^ 2) - -y * (2 * y)) / (x ^ 2 + y ^ 2) ^ 2 :=
    ((hasDerivAt_neg y).fun_div (pol 0 1 0 (x ^ 2) (fun t => by ring) (by ring) : HasDerivAt (fun t => x ^ 2 + t ^ 2) (2 * y) y) h).deriv
  rw [rot, a, b]
  ext
  · simp [dy, dz, Fo]
  · simp [dx, dz, Fo]
  · simp only [Prod.snd_zero]; field_simp; ring

/-- Polje okoli osi ni potencialno.
pomozno -/
theorem Fo_ni : ¬ Potencialno Fo Do := by
  rintro ⟨φ, hφ⟩
  have hD : ∀ t : ℝ, (cos t, sin t, 0) ∈ Do := fun t => by
    by_contra h
    simp only [Do, mem_ofPred_eq, not_or, not_not] at h
    have := sin_sq_add_cos_sq t
    rw [h.1, h.2] at this; norm_num at this
  have hr : ∀ t : ℝ, HasDerivAt (fun t => ((cos t, sin t, 0) : V)) (-sin t, cos t, 0) t := fun t =>
    (hasDerivAt_cos t).prodMk ((hasDerivAt_sin t).prodMk (hasDerivAt_const t 0))
  have hg : ∀ t : ℝ, HasDerivAt (fun t => φ (cos t, sin t, 0)) 1 t := fun t => by
    refine (ver (r := fun t => ((cos t, sin t, 0) : V)) (hφ _ (hD t)).1 (hr t)).congr_deriv ?_
    rw [(hφ _ (hD t)).2]
    simp only [dot, Fo, cos_sq_add_sin_sq, div_one]
    linear_combination sin_sq_add_cos_sq t
  have := en_odvod hg hasDerivAt_id' (2 * π)
  simp at this

/-- Območje je pomembno.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#obmocje
besedilo: »Polje $\vec F = \left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$ na $D = \mathbb R^3 \setminus \{\text{os } z\}$ ima $\operatorname{rot}\vec F = \vec 0$, a ni potencialno: krivuljni integral po krožnici okoli osi $z$ je $2\pi$, za gradient pa bi bil $0$.« -/
theorem obmocje : (∀ p ∈ Do, rot Fo p = 0) ∧ ¬ Potencialno Fo Do ∧ ∫ t in 0..2 * π, dot (Fo (cos t, sin t, 0)) (-sin t, cos t, 0) = 2 * π ∧
    ∀ φ : V → ℝ, ContDiffOn ℝ 1 φ Do → ∫ t in 0..2 * π, dot (grad φ (cos t, sin t, 0)) (-sin t, cos t, 0) = 0 := by
  refine ⟨Fo_rot, Fo_ni, ?_, fun φ hφ => ?_⟩
  · have : ∀ t : ℝ, dot (Fo (cos t, sin t, 0)) (-sin t, cos t, 0) = 1 := fun t => by
      simp only [dot, Fo, cos_sq_add_sin_sq, div_one]; linear_combination sin_sq_add_cos_sq t
    simp only [this]; simp
  · have ho : IsOpen Do := (isOpen_ne_fun (by fun_prop) (by fun_prop)).union (isOpen_ne_fun (by fun_prop) (by fun_prop))
    have hD : ∀ t : ℝ, (cos t, sin t, 0) ∈ Do := fun t => by
      by_contra h
      simp only [Do, mem_ofPred_eq, not_or, not_not] at h
      have := sin_sq_add_cos_sq t
      rw [h.1, h.2] at this; norm_num at this
    have hd : ∀ t, DifferentiableAt ℝ φ (cos t, sin t, 0) := fun t => (hφ.contDiffAt (ho.mem_nhds (hD t))).differentiableAt one_ne_zero
    have hr : ∀ t : ℝ, HasDerivAt (fun t => ((cos t, sin t, 0) : V)) (-sin t, cos t, 0) t := fun t =>
      (hasDerivAt_cos t).prodMk ((hasDerivAt_sin t).prodMk (hasDerivAt_const t 0))
    have hc : Continuous fun t : ℝ => fderiv ℝ φ (cos t, sin t, 0) (-sin t, cos t, 0) :=
      ((hφ.continuousOn_fderiv_of_isOpen ho le_rfl).comp_continuous (by fun_prop) hD).clm_apply (by fun_prop)
    simp only [dif (hd _)] at hc
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => ver (r := fun t => ((cos t, sin t, 0) : V)) (hd t) (hr t)) (hc.intervalIntegrable _ _)]
    simp

example := obmocje.2.2.2 (fun _ => 0) contDiffOn_const

/-- Rotor je lastnost točke.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#napaka-rotor
besedilo: »Polje $\left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$ ima zunaj osi $z$ rotor nič, a kroži okoli osi; potencialno na tem območju ni (glej »Bolj natančno«).« -/
theorem napaka_rotor : (∀ p ∈ Do, rot Fo p = 0) ∧ ¬ Potencialno Fo Do ∧ ∀ p, dot (Fo p) (p.1, p.2.1, 0) = 0 :=
  ⟨Fo_rot, Fo_ni, fun p => by simp only [dot, Fo]; ring⟩

example := napaka_rotor.1 (1, 0, 0) (Or.inl one_ne_zero)

/-! ## Povzetek -/

/-- Smerni odvod in lega gradienta.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#povzetek-smerni
besedilo: »$D_{\vec e}f = \nabla f \cdot \vec e$; gradient kaže v smer najhitrejšega naraščanja in je pravokoten na nivojske ploskve.« -/
theorem povzetek_smerni {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) : (∀ e, Smerni f p e (dot (grad f p) e)) ∧
    (dol (grad f p) ≠ 0 → Smerni f p ((1 / dol (grad f p)) • grad f p) (dol (grad f p)) ∧ ∀ e d, dol e = 1 → Smerni f p e d → d ≤ dol (grad f p)) ∧
    ∀ (r : ℝ → V) (r' : V) (t c : ℝ), r t = p → HasDerivAt r r' t → (∀ t, f (r t) = c) → dot (grad f p) r' = 0 := by
  refine ⟨sme h, fun hg => ⟨(najvecji h hg).2.1, fun e d he hd => (((najvecji h hg).1 e he).2 d hd).2⟩, fun r r' t c hr hd hc => ?_⟩
  subst hr
  exact nivojska h hd hc

example := povzetek_smerni (f := fun p => p.1) (p := 0) (by fun_prop)

/-- Divergenca po komponentah.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#povzetek-div-rot
besedilo: »$\operatorname{div}\vec F = P_x + Q_y + R_z$« -/
theorem povzetek_div_rot (P Q R : V → ℝ) (p : V) : div (fun q => (P q, Q q, R q)) p = dx P p + dy Q p + dz R p := by rfl

/-- Rotor po komponentah.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#povzetek-rot
besedilo: »$\operatorname{rot}\vec F = (R_y - Q_z, P_z - R_x, Q_x - P_y)$« -/
theorem povzetek_rot (P Q R : V → ℝ) (p : V) : rot (fun q => (P q, Q q, R q)) p = (dy R p - dz Q p, dz P p - dx R p, dx Q p - dy P p) := by rfl

/-- Rotor hitrosti ω × r pri togem vrtenju.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#povzetek-togo
besedilo: »pri togem vrtenju $2\vec\omega$« -/
theorem povzetek_togo (w p : V) : rot (kri w) p = (2 : ℝ) • w := (togo w p.1 p.2.1 p.2.2).2

/-- Identiteti in obstoj potenciala na ℝ³.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#povzetek-potencial
besedilo: »Za $C^2$: $\operatorname{rot}\nabla f = \vec 0$, $\operatorname{div}\operatorname{rot}\vec F = 0$; na $\mathbb R^3$ je $\operatorname{rot}\vec F = \vec 0$ ekvivalentno obstoju potenciala.« -/
theorem povzetek_potencial : (∀ f : V → ℝ, ContDiff ℝ 2 f → ∀ p, rot (grad f) p = 0) ∧ (∀ F : V → V, ContDiff ℝ 2 F → ∀ p, div (rot F) p = 0) ∧
    ∀ F : V → V, ContDiff ℝ 1 F → ((∀ p, rot F p = 0) ↔ Potencialno F univ) :=
  ⟨fun _ h p => rg isOpen_univ h.contDiffOn (mem_univ p), fun _ h p => (dr isOpen_univ h.contDiffOn (mem_univ p)).2,
    fun _ h => ⟨potencial.1 h, fun k p => pot_rot isOpen_univ h.contDiffOn k p (mem_univ p)⟩⟩

example := (povzetek_potencial.2.2 (fun p => (p.2.1, p.1, 0)) (by fun_prop)).2 (pxy univ)

/-- Izrek o smernem odvodu z obema posledicama.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#izpit-smerni
besedilo: »izrek $D_{\vec e}f = \nabla f \cdot \vec e$ z dokazom in obe posledici (največja rast, pravokotnost na nivojske ploskve),« -/
theorem izpit_smerni {f : V → ℝ} {p : V} (h : DifferentiableAt ℝ f p) (hg : dol (grad f p) ≠ 0) : (∀ e, Smerni f p e (dot (grad f p) e)) ∧
    (∀ e d, dol e = 1 → Smerni f p e d → d ≤ dol (grad f p)) ∧ Smerni f p ((1 / dol (grad f p)) • grad f p) (dol (grad f p)) ∧
    ∀ (r : ℝ → V) (r' : V) (t c : ℝ), r t = p → HasDerivAt r r' t → (∀ t, f (r t) = c) → dot (grad f p) r' = 0 :=
  ⟨sme h, ((povzetek_smerni h).2.1 hg).2, ((povzetek_smerni h).2.1 hg).1, (povzetek_smerni h).2.2⟩

example := izpit_smerni (f := Tp) (p := (1, 1, 0)) (by unfold Tp; fun_prop) (by rw [plosca.2.1, plosca.2.2.2.2.2.2.1]; exact (sqrt_pos.2 (by norm_num)).ne')

/-- Identiteti pod pogojem C².
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#izpit-identiteti
besedilo: »identiteti $\operatorname{rot}\nabla f = \vec 0$ in $\operatorname{div}\operatorname{rot}\vec F = 0$ s pogojem $C^2$ in dokazom,« -/
theorem izpit_identiteti {f : V → ℝ} {F : V → V} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) (hF : ContDiffOn ℝ 2 F D) {p : V} (hp : p ∈ D) :
    rot (grad f) p = 0 ∧ div (rot F) p = 0 := identiteti hD hf hF p hp

example := izpit_identiteti (f := fun p => p.1) (F := fun p => p) (p := 0) isOpen_univ (by fun_prop) (by fun_prop) (mem_univ _)

/-! ## Naloga 1 -/

/-- Odvod razdalje vzdolž ene koordinate.
pomozno -/
theorem rd {g : ℝ → ℝ} {c x : ℝ} (h : ∀ t, g t = √(t ^ 2 + c)) (hp : g x ≠ 0) : HasDerivAt g (x / g x) x := by
  have k : x ^ 2 + c ≠ 0 := fun e => hp (by rw [h, e, sqrt_zero])
  have a := (pol 0 1 0 c (fun t => by ring) (by ring) : HasDerivAt (fun t => t ^ 2 + c) (2 * x) x).sqrt k
  rw [show g = fun t => √(t ^ 2 + c) from funext h]
  exact a.congr_deriv (by field_simp)

/-- Obratna vrednost, t/r³ in k/r³ vzdolž ene koordinate.
pomozno -/
theorem re {g : ℝ → ℝ} {x : ℝ} (hp : g x ≠ 0) (h : HasDerivAt g (x / g x) x) : HasDerivAt (fun t => 1 / g t) (-x / g x ^ 3) x ∧
    HasDerivAt (fun t => t / g t ^ 3) (1 / g x ^ 3 - 3 * x ^ 2 / g x ^ 5) x ∧ ∀ k, HasDerivAt (fun t => k / g t ^ 3) (-3 * k * x / g x ^ 5) x := by
  refine ⟨((hasDerivAt_const x (1 : ℝ)).fun_div h hp).congr_deriv ?_, ((hasDerivAt_id' x).fun_div (h.fun_pow 3) (pow_ne_zero 3 hp)).congr_deriv ?_,
    fun k => ((hasDerivAt_const x k).fun_div (h.fun_pow 3) (pow_ne_zero 3 hp)).congr_deriv ?_⟩
  · field_simp; ring
  · push_cast; field_simp
  · push_cast; field_simp; ring

/-- Vse tri koordinate hkrati.
pomozno -/
theorem r3 {x y z : ℝ} (h : dol (x, y, z) ≠ 0) : HasDerivAt (fun t => dol (t, y, z)) (x / dol (x, y, z)) x ∧ HasDerivAt (fun t => dol (x, t, z)) (y / dol (x, y, z)) y ∧
    HasDerivAt (fun t => dol (x, y, t)) (z / dol (x, y, z)) z :=
  ⟨rd (g := fun t => dol (t, y, z)) (c := y ^ 2 + z ^ 2) (fun t => by simp only [dol]; congr 1; ring) h,
    rd (g := fun t => dol (x, t, z)) (c := x ^ 2 + z ^ 2) (fun t => by simp only [dol]; congr 1; ring) h,
    rd (g := fun t => dol (x, y, t)) (c := x ^ 2 + y ^ 2) (fun t => by simp only [dol]; congr 1; ring) h⟩

/-- r ≠ 0 zunaj izhodišča.
pomozno -/
theorem dol_ne {p : V} (h : p ≠ 0) : dol p ≠ 0 := fun e => h (by
  have := (dol2 p).1
  rw [e] at this; simp only [dot] at this
  have a : p.1 = 0 := by nlinarith [sq_nonneg p.1, sq_nonneg p.2.1, sq_nonneg p.2.2]
  have b : p.2.1 = 0 := by nlinarith [sq_nonneg p.1, sq_nonneg p.2.1, sq_nonneg p.2.2]
  have c : p.2.2 = 0 := by nlinarith [sq_nonneg p.1, sq_nonneg p.2.1, sq_nonneg p.2.2]
  exact Prod.ext a (Prod.ext b c))

/-- Točka (1, 2, 2) ni izhodišče.
pomozno -/
theorem t122 : ((1, 2, 2) : V) ≠ 0 := fun h => one_ne_zero (congrArg (fun v : V => v.1) h)

/-- Gradient razdalje.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-1
besedilo: »$r_x = \frac{2x}{2\sqrt{x^2 + y^2 + z^2}} = \frac xr$, enako $r_y = \frac yr$, $r_z = \frac zr$; torej $\nabla r = \frac{\vec r}{r}$.« -/
theorem n1_1 {x y z : ℝ} (h : ((x, y, z) : V) ≠ 0) : dx dol (x, y, z) = 2 * x / (2 * √(x ^ 2 + y ^ 2 + z ^ 2)) ∧
    2 * x / (2 * √(x ^ 2 + y ^ 2 + z ^ 2)) = x / dol (x, y, z) ∧ dy dol (x, y, z) = y / dol (x, y, z) ∧ dz dol (x, y, z) = z / dol (x, y, z) ∧
    grad dol (x, y, z) = (1 / dol (x, y, z)) • (x, y, z) := by
  obtain ⟨a, b, c⟩ := r3 (dol_ne h)
  have e : 2 * x / (2 * √(x ^ 2 + y ^ 2 + z ^ 2)) = x / dol (x, y, z) := by rw [mul_div_mul_left _ _ two_ne_zero, dol]
  refine ⟨by rw [e]; exact a.deriv, e, b.deriv, c.deriv, ?_⟩
  rw [grad_eq (f := dol) (p := (x, y, z)) a.deriv b.deriv c.deriv]
  simp only [Prod.smul_mk, smul_eq_mul, one_div_mul_eq_div]

example := n1_1 t122

/-- Gradient 1/r.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-2
besedilo: »Verižno pravilo: $\nabla\frac1r = -\frac{1}{r^2}\nabla r = -\frac{\vec r}{r^3}$.« -/
theorem n1_2 {p : V} (h : p ≠ 0) : grad (fun q => 1 / dol q) p = -(1 / dol p ^ 2) • grad dol p ∧ -(1 / dol p ^ 2) • grad dol p = -((1 / dol p ^ 3) • p) := by
  obtain ⟨x, y, z⟩ := p
  have hd := dol_ne h
  obtain ⟨a, b, c⟩ := r3 hd
  have g : grad (fun q => 1 / dol q) (x, y, z) = (-x / dol (x, y, z) ^ 3, -y / dol (x, y, z) ^ 3, -z / dol (x, y, z) ^ 3) :=
    grad_eq (f := fun q => 1 / dol q) (p := (x, y, z)) (re (g := fun t => dol (t, y, z)) hd a).1.deriv (re (g := fun t => dol (x, t, z)) hd b).1.deriv (re (g := fun t => dol (x, y, t)) hd c).1.deriv
  rw [g, (n1_1 h).2.2.2.2]
  constructor <;> (simp only [Prod.smul_mk, Prod.neg_mk, smul_eq_mul]; refine Prod.ext ?_ (Prod.ext ?_ ?_)) <;> simp only <;> field_simp

example := n1_2 t122

/-- Električno polje točkastega naboja r/r³. -/
noncomputable def El (p : V) : V := (p.1 / dol p ^ 3, p.2.1 / dol p ^ 3, p.2.2 / dol p ^ 3)

/-- Rotor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-3
besedilo: »Rotor: $\vec E = -\nabla\frac1r$ je gradient funkcije razreda $C^2$ na $\mathbb R^3 \setminus \{0\}$, zato $\operatorname{rot}\vec E = \vec 0$.« -/
theorem n1_3 : ContDiffOn ℝ 2 (fun q => 1 / dol q) {0}ᶜ ∧ ∀ p : V, p ≠ 0 → El p = -grad (fun q => 1 / dol q) p ∧ rot El p = 0 := by
  refine ⟨fun p hp => ?_, fun p h => ⟨?_, ?_⟩⟩
  · have hd := dol_ne hp
    have k : p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 ≠ 0 := fun e => hd (by rw [dol, e, sqrt_zero])
    have a : ContDiffAt ℝ 2 dol p := by unfold dol; exact ContDiffAt.sqrt (by fun_prop) k
    exact (contDiffAt_const.div a hd).contDiffWithinAt
  · rw [(n1_2 h).1, (n1_2 h).2, neg_neg]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [El, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  · obtain ⟨x, y, z⟩ := p
    have hd := dol_ne h
    obtain ⟨a, b, c⟩ := r3 hd
    have a := (re (g := fun t => dol (t, y, z)) hd a).2.2
    have b := (re (g := fun t => dol (x, t, z)) hd b).2.2
    have c := (re (g := fun t => dol (x, y, t)) hd c).2.2
    rw [rot_eq (F := El) (p := (x, y, z)) (b z).deriv (c y).deriv (c x).deriv (a z).deriv (a y).deriv (b x).deriv]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.fst_zero, Prod.snd_zero] <;> ring

example := n1_3.2 (1, 2, 2) t122

/-- Odvod x/r³.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-4
besedilo: »Divergenca: $\frac{\partial}{\partial x}\frac{x}{r^3} = \frac{1}{r^3} - \frac{3x \cdot r_x}{r^4} = \frac{1}{r^3} - \frac{3x^2}{r^5}$; enako za $y$, $z$.« -/
theorem n1_4 {x y z : ℝ} (h : ((x, y, z) : V) ≠ 0) :
    dx (fun p => p.1 / dol p ^ 3) (x, y, z) = 1 / dol (x, y, z) ^ 3 - 3 * x * dx dol (x, y, z) / dol (x, y, z) ^ 4 ∧
    1 / dol (x, y, z) ^ 3 - 3 * x * dx dol (x, y, z) / dol (x, y, z) ^ 4 = 1 / dol (x, y, z) ^ 3 - 3 * x ^ 2 / dol (x, y, z) ^ 5 ∧
    dy (fun p => p.2.1 / dol p ^ 3) (x, y, z) = 1 / dol (x, y, z) ^ 3 - 3 * y ^ 2 / dol (x, y, z) ^ 5 ∧
    dz (fun p => p.2.2 / dol p ^ 3) (x, y, z) = 1 / dol (x, y, z) ^ 3 - 3 * z ^ 2 / dol (x, y, z) ^ 5 := by
  have hd := dol_ne h
  obtain ⟨a, b, c⟩ := r3 hd
  have e : 1 / dol (x, y, z) ^ 3 - 3 * x * dx dol (x, y, z) / dol (x, y, z) ^ 4 = 1 / dol (x, y, z) ^ 3 - 3 * x ^ 2 / dol (x, y, z) ^ 5 := by
    rw [show dx dol (x, y, z) = x / dol (x, y, z) from a.deriv]; field_simp
  exact ⟨e ▸ (re (g := fun t => dol (t, y, z)) hd a).2.1.deriv, e, (re (g := fun t => dol (x, t, z)) hd b).2.1.deriv, (re (g := fun t => dol (x, y, t)) hd c).2.1.deriv⟩

example := n1_4 t122

/-- Divergenca.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-5
besedilo: »Vsota: $\frac{3}{r^3} - \frac{3(x^2 + y^2 + z^2)}{r^5} = \frac{3}{r^3} - \frac{3}{r^3} = 0$.« -/
theorem n1_5 {x y z : ℝ} (h : ((x, y, z) : V) ≠ 0) : div El (x, y, z) = 3 / dol (x, y, z) ^ 3 - 3 * (x ^ 2 + y ^ 2 + z ^ 2) / dol (x, y, z) ^ 5 ∧
    3 / dol (x, y, z) ^ 3 - 3 * (x ^ 2 + y ^ 2 + z ^ 2) / dol (x, y, z) ^ 5 = 3 / dol (x, y, z) ^ 3 - 3 / dol (x, y, z) ^ 3 ∧ div El (x, y, z) = 0 := by
  obtain ⟨a, b, c, d⟩ := n1_4 h
  have hd := dol_ne h
  have e : div El (x, y, z) = 3 / dol (x, y, z) ^ 3 - 3 * (x ^ 2 + y ^ 2 + z ^ 2) / dol (x, y, z) ^ 5 := by
    rw [div_eq (F := El) (p := (x, y, z)) (a.trans b) c d]; ring
  have q : x ^ 2 + y ^ 2 + z ^ 2 = dol (x, y, z) ^ 2 := by have := (dol2 (x, y, z)).1; simp only [dot] at this; linarith
  have s : 3 / dol (x, y, z) ^ 3 - 3 * (x ^ 2 + y ^ 2 + z ^ 2) / dol (x, y, z) ^ 5 = 3 / dol (x, y, z) ^ 3 - 3 / dol (x, y, z) ^ 3 := by
    rw [q]; field_simp
  exact ⟨e, s, by rw [e, s, sub_self]⟩

example := n1_5 t122

/-- V točki (1, 2, 2).
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-6
besedilo: »V točki $(1, 2, 2)$ je $r = 3$, $\vec E = \frac{1}{27}(1, 2, 2)$, $|\vec E| = \frac{3}{27} = \frac19$.« -/
theorem n1_6 : dol (1, 2, 2) = 3 ∧ El (1, 2, 2) = (1 / 27 : ℝ) • (1, 2, 2) ∧ dol (El (1, 2, 2)) = 3 / 27 ∧ (3 : ℝ) / 27 = 1 / 9 := by
  have h : dol (1, 2, 2) = 3 := dol_eq (by norm_num) (by norm_num)
  have e : El (1, 2, 2) = (1 / 27 : ℝ) • (1, 2, 2) := by
    simp only [El, h, Prod.smul_mk, smul_eq_mul]; norm_num
  exact ⟨h, e, by rw [e]; exact dol_eq (by norm_num) (by norm_num), by norm_num⟩

/-- Odgovor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n1-7
besedilo: »Odgovor: zunaj izhodišča je polje brezizvirno in brezvrtinčno« -/
theorem n1_7 : (∀ p : V, p ≠ 0 → grad dol p = (1 / dol p) • p ∧ grad (fun q => 1 / dol q) p = -((1 / dol p ^ 3) • p) ∧ div El p = 0 ∧ rot El p = 0) ∧
    El (1, 2, 2) = (1 / 27 : ℝ) • (1, 2, 2) ∧ dol (El (1, 2, 2)) = 1 / 9 :=
  ⟨fun _ h => ⟨(n1_1 h).2.2.2.2, (n1_2 h).1.trans (n1_2 h).2, (n1_5 h).2.2, (n1_3.2 _ h).2⟩, n1_6.2.1, n1_6.2.2.1.trans n1_6.2.2.2⟩

example := n1_7.1 (1, 2, 2) t122

/-! ## Naloga 2 -/

/-- Temperatura v steni. -/
def Ts (p : V) : ℝ := 20 + 1000 * (3 * p.1 ^ 2 * p.2.1 - p.2.1 ^ 3)

/-- Gradient.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-1
besedilo: »Gradient: $\nabla T = 1000\,(6xy,\; 3x^2 - 3y^2)$.« -/
theorem n2_1 (x y z : ℝ) : grad Ts (x, y, z) = (1000 * (6 * x * y), 1000 * (3 * x ^ 2 - 3 * y ^ 2), 0) :=
  grad_eq (px 0 (3000 * y) 0 (20 - 1000 * y ^ 3) (fun t => by simp only [Ts]; ring) (by ring))
    (py (-1000) 0 (3000 * x ^ 2) 20 (fun t => by simp only [Ts]; ring) (by ring)) (pz 0 0 0 (Ts (x, y, z)) (fun t => by simp only [Ts]; ring) (by ring))

/-- V točki.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-2
besedilo: »V točki: $\nabla T = 1000\,(0{,}12;\; -0{,}09) = (120, -90)\,\mathrm{K/m}$, $|\nabla T| = 150\,\mathrm{K/m}$.« -/
theorem n2_2 : grad Ts (0.1, 0.2, 0) = (1000 * 0.12, 1000 * -0.09, 0) ∧ ((1000 * 0.12, 1000 * -0.09, 0) : V) = (120, -90, 0) ∧ dol (grad Ts (0.1, 0.2, 0)) = 150 := by
  have a : grad Ts (0.1, 0.2, 0) = (1000 * 0.12, 1000 * -0.09, 0) := by rw [n2_1]; norm_num
  have b : ((1000 * 0.12, 1000 * -0.09, 0) : V) = (120, -90, 0) := by norm_num
  exact ⟨a, b, by rw [a, b]; exact dol_eq (by norm_num) (by norm_num)⟩

/-- Gostota toplotnega toka q = −λ∇T. -/
noncomputable def qs (p : V) : V := (-50 : ℝ) • grad Ts p

/-- Tok; teče proti nižji temperaturi: smerni odvod T v smeri q je negativen.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-3
besedilo: »Tok: $\vec q = -50 \cdot (120, -90) = (-6000, 4500)\,\mathrm{W/m^2}$, $|\vec q| = 7500\,\mathrm{W/m^2}$; teče proti nižji temperaturi.« -/
theorem n2_3 : qs (0.1, 0.2, 0) = (-50 : ℝ) • (120, -90, 0) ∧ qs (0.1, 0.2, 0) = (-6000, 4500, 0) ∧ dol (qs (0.1, 0.2, 0)) = 7500 ∧
    ∃ d < 0, Smerni Ts (0.1, 0.2, 0) (qs (0.1, 0.2, 0)) d := by
  have g := n2_2.1.trans n2_2.2.1
  have a : qs (0.1, 0.2, 0) = (-50 : ℝ) • (120, -90, 0) := by rw [qs, g]
  have b : qs (0.1, 0.2, 0) = (-6000, 4500, 0) := by rw [a]; norm_num
  refine ⟨a, b, by rw [b]; exact dol_eq (by norm_num) (by norm_num), _, ?_, sme (f := Ts) (p := (0.1, 0.2, 0)) (by unfold Ts; fun_prop) _⟩
  rw [g, b]; norm_num [dot]

/-- Smer brez spremembe.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-4
besedilo: »Smer brez spremembe je pravokotna na gradient: $\vec e = (0{,}6;\; 0{,}8)$, saj je $120 \cdot 0{,}6 - 90 \cdot 0{,}8 = 0$.« -/
theorem n2_4 : dol (0.6, 0.8, 0) = 1 ∧ (120 : ℝ) * 0.6 - 90 * 0.8 = 0 ∧ dot (grad Ts (0.1, 0.2, 0)) (0.6, 0.8, 0) = 0 ∧ Smerni Ts (0.1, 0.2, 0) (0.6, 0.8, 0) 0 := by
  have g : dot (grad Ts (0.1, 0.2, 0)) (0.6, 0.8, 0) = 0 := by rw [n2_2.1]; norm_num [dot]
  exact ⟨dol_eq (by norm_num) (by norm_num), by norm_num, g, by
    have := sme (f := Ts) (p := (0.1, 0.2, 0)) (by unfold Ts; fun_prop) (0.6, 0.8, 0)
    rwa [g] at this⟩

/-- Laplace je nič, zato tok nima izvirov.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-5
besedilo: »Izviri: $\operatorname{div}\vec q = -\lambda\Delta T$ in $\Delta T = 1000\,(6y - 6y) = 0$.« -/
theorem n2_5 (x y z : ℝ) : div qs (x, y, z) = -50 * lap Ts (x, y, z) ∧ lap Ts (x, y, z) = 1000 * (6 * y - 6 * y) ∧ (1000 : ℝ) * (6 * y - 6 * y) = 0 := by
  have l : lap Ts (x, y, z) = 1000 * (6 * y - 6 * y) := by
    rw [lap, div_eq (F := grad Ts) (px 0 0 (6000 * y) 0 (fun t => by rw [n2_1]; ring) rfl) (py 0 (-3000) 0 (3000 * x ^ 2) (fun t => by rw [n2_1]; ring) rfl)
      (pz 0 0 0 0 (fun t => by rw [n2_1]; ring) rfl)]
    ring
  refine ⟨?_, l, by ring⟩
  rw [l, div_eq (F := qs) (px 0 0 (-300000 * y) 0 (fun t => by rw [qs, n2_1]; simp only [Prod.smul_mk, smul_eq_mul]; ring) rfl)
    (py 0 150000 0 (-150000 * x ^ 2) (fun t => by rw [qs, n2_1]; simp only [Prod.smul_mk, smul_eq_mul]; ring) rfl)
    (pz 0 0 0 0 (fun t => by rw [qs, n2_1]; simp only [Prod.smul_mk, smul_eq_mul]; ring) rfl)]
  ring

/-- Odgovor.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n2-6
besedilo: »Odgovor: $\vec q = (-6000, 4500)\,\mathrm{W/m^2}$, $|\vec q| = 7{,}5\,\mathrm{kW/m^2}$; temperatura se ne spreminja v smeri $(0{,}6;\; 0{,}8)$; ker je $\operatorname{div}\vec q = 0$« -/
theorem n2_6 : qs (0.1, 0.2, 0) = (-6000, 4500, 0) ∧ dol (qs (0.1, 0.2, 0)) = 7.5 * 1000 ∧ Smerni Ts (0.1, 0.2, 0) (0.6, 0.8, 0) 0 ∧ ∀ p, div qs p = 0 :=
  ⟨n2_3.2.1, by rw [n2_3.2.2.1]; norm_num, n2_4.2.2.2, fun p => by
    have := n2_5 p.1 p.2.1 p.2.2
    rw [show p = (p.1, p.2.1, p.2.2) from rfl, this.1, this.2.1, this.2.2, mul_zero]⟩

/-! ## Naloga 3 -/

/-- Izrek.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-1
besedilo: »Izrek: če sta $f$ in $\vec F$ razreda $C^2$ na odprti množici $D \subseteq \mathbb R^3$, je na $D$ $\operatorname{rot}(\nabla f) = \vec 0$ in $\operatorname{div}(\operatorname{rot}\vec F) = 0$.« -/
theorem n3_1 {D : Set V} (hD : IsOpen D) : (∀ f : V → ℝ, ContDiffOn ℝ 2 f D → ∀ p ∈ D, rot (grad f) p = 0) ∧
    ∀ F : V → V, ContDiffOn ℝ 2 F D → ∀ p ∈ D, div (rot F) p = 0 := ⟨fun _ h _ hp => rg hD h hp, fun _ h _ hp => (dr hD h hp).2⟩

example := (n3_1 isOpen_univ).1 (fun p => p.1) (by fun_prop)

/-- Prva identiteta po Schwarzu.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-2
besedilo: »Dokaz prve: komponente so $f_{zy} - f_{yz}$, $f_{xz} - f_{zx}$, $f_{yx} - f_{xy}$; vse so nič po Schwarzovem izreku, ki zahteva zvezne mešane odvode ($C^2$).« -/
theorem n3_2 {f : V → ℝ} {D : Set V} (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f D) {p : V} (hp : p ∈ D) :
    rot (grad f) p = (dy (dz f) p - dz (dy f) p, dz (dx f) p - dx (dz f) p, dx (dy f) p - dy (dx f) p) ∧
    dy (dz f) p - dz (dy f) p = 0 ∧ dz (dx f) p - dx (dz f) p = 0 ∧ dx (dy f) p - dy (dx f) p = 0 := by
  obtain ⟨a, b, c⟩ := schw hD hf hp
  exact ⟨rfl, sub_eq_zero.2 a, sub_eq_zero.2 b, sub_eq_zero.2 c⟩

example := n3_2 (f := fun p => p.1) (p := 0) isOpen_univ (by fun_prop) (mem_univ _)

/-- Druga identiteta po Schwarzu.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-3
besedilo: »Dokaz druge: $(R_y - Q_z)_x + (P_z - R_x)_y + (Q_x - P_y)_z = (R_{yx} - R_{xy}) + (P_{zy} - P_{yz}) + (Q_{xz} - Q_{zx}) = 0$, spet po Schwarzu.« -/
theorem n3_3 {F : V → V} {D : Set V} (hD : IsOpen D) (hF : ContDiffOn ℝ 2 F D) {p : V} (hp : p ∈ D) :
    div (rot F) p = (dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p) + (dy (dz fun q => (F q).1) p - dz (dy fun q => (F q).1) p) +
      (dz (dx fun q => (F q).2.1) p - dx (dz fun q => (F q).2.1) p) ∧
    (dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p) + (dy (dz fun q => (F q).1) p - dz (dy fun q => (F q).1) p) +
      (dz (dx fun q => (F q).2.1) p - dx (dz fun q => (F q).2.1) p) = 0 := by
  have h1 : ContDiffOn ℝ 2 (fun q => (F q).1) D := contDiff_fst.comp_contDiffOn hF
  have h2 : ContDiffOn ℝ 2 (fun q => (F q).2.1) D := (contDiff_fst.comp contDiff_snd).comp_contDiffOn hF
  have h3 : ContDiffOn ℝ 2 (fun q => (F q).2.2) D := (contDiff_snd.comp contDiff_snd).comp_contDiffOn hF
  have e : (dx (dy fun q => (F q).2.2) p - dy (dx fun q => (F q).2.2) p) + (dy (dz fun q => (F q).1) p - dz (dy fun q => (F q).1) p) +
      (dz (dx fun q => (F q).2.1) p - dx (dz fun q => (F q).2.1) p) = 0 := by
    linear_combination (schw hD h3 hp).2.2 + (schw hD h1 hp).1 + (schw hD h2 hp).2.1
  exact ⟨by rw [(dr hD hF hp).2, e], e⟩

example := n3_3 (F := fun p => p) (p := 0) isOpen_univ (by fun_prop) (mem_univ _)

/-- Vsak rotor H ima divergenco nič; za H = (x, y, z) je to korak iz rešitve.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-4
besedilo: »Če bi bil $\operatorname{rot}\vec G = (x, y, z)$, bi po drugi identiteti veljalo $\operatorname{div}(x, y, z) = 0$.« -/
theorem n3_4 {G H : V → V} (hG : ContDiff ℝ 2 G) (h : ∀ p, rot G p = H p) (p : V) : div H p = 0 := by
  rw [← show rot G = H from funext h]
  exact (dr isOpen_univ hG.contDiffOn (mem_univ p)).2

example := n3_4 (G := kri (1, 0, 0)) (H := fun _ => (2 : ℝ) • (1, 0, 0)) (by unfold kri; fun_prop) (fun p => (togo (1, 0, 0) p.1 p.2.1 p.2.2).2) 0

/-- Divergenca krajevnega vektorja.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-5
besedilo: »Toda $\operatorname{div}(x, y, z) = 1 + 1 + 1 = 3 \ne 0$.« -/
theorem n3_5 (p : V) : div (fun q => (q.1, q.2.1, q.2.2)) p = 1 + 1 + 1 ∧ (1 : ℝ) + 1 + 1 = 3 ∧ (3 : ℝ) ≠ 0 :=
  ⟨div_eq (F := fun q => (q.1, q.2.1, q.2.2)) (p := (p.1, p.2.1, p.2.2)) (px 0 0 1 0 (fun t => by ring) (by ring)) (py 0 0 1 0 (fun t => by ring) (by ring))
    (pz 0 0 1 0 (fun t => by ring) (by ring)), by norm_num, by norm_num⟩

/-- Takega polja ni.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#n3-6
besedilo: »Odgovor: takega polja $\vec G$ ni. Rotor je vedno brezizvirno polje.« -/
theorem n3_6 : (¬ ∃ G : V → V, ContDiff ℝ 2 G ∧ ∀ p, rot G p = (p.1, p.2.1, p.2.2)) ∧ ∀ F : V → V, ContDiff ℝ 2 F → ∀ p, div (rot F) p = 0 := by
  refine ⟨fun ⟨G, hG, h⟩ => ?_, povzetek_potencial.2.1⟩
  have a := n3_4 (H := fun q => (q.1, q.2.1, q.2.2)) hG h 0
  rw [(n3_5 0).1] at a; norm_num at a

example := n3_6.2 (kri (1, 0, 0)) (by unfold kri; fun_prop) 0

/-! ## Preveri se -/

/-- Odvod xy po y.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k1a
besedilo: »Pri $Q = xy$ je $Q_y = x = 1$, ne $y = 2$.« -/
theorem k1a : (∀ x y z, dy (fun p => p.1 * p.2.1) (x, y, z) = x) ∧ dy (fun p => p.1 * p.2.1) (1, 2, 0) = 1 ∧ (1 : ℝ) ≠ 2 :=
  ⟨fun x y z => py 0 0 x 0 (fun t => by ring) (by ring), py 0 0 1 0 (fun t => by ring) (by ring), by norm_num⟩

/-- Najprej odvajamo.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k1b
besedilo: »$R = 3z$ je treba najprej odvajati ($R_z = 3$), šele nato vstaviti $z = 0$.« -/
theorem k1b (x y : ℝ) : dz (fun p => 3 * p.2.2) (x, y, 0) = 3 := pz 0 0 3 0 (fun t => by ring) (by ring)

/-- Divergenca v točki.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k1
besedilo: »$P_x = 2x = 2$, $Q_y = x = 1$, $R_z = 3$; vsota je $6$.« -/
theorem k1 : dx (fun p => p.1 ^ 2) (1, 2, 0) = 2 * 1 ∧ dy (fun p => p.1 * p.2.1) (1, 2, 0) = 1 ∧ dz (fun p => 3 * p.2.2) (1, 2, 0) = 3 ∧
    div (fun p => (p.1 ^ 2, p.1 * p.2.1, 3 * p.2.2)) (1, 2, 0) = 6 := by
  have a : dx (fun p => p.1 ^ 2) (1, 2, 0) = 2 * 1 := px 0 1 0 0 (fun t => by ring) (by ring)
  refine ⟨a, k1a.2.1, k1b 1 2, ?_⟩
  rw [div_eq (F := fun p => (p.1 ^ 2, p.1 * p.2.1, 3 * p.2.2)) a k1a.2.1 (k1b 1 2)]; norm_num

/-- Gradient x² ni konstanten.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k2a
besedilo: »Gradient se od točke do točke spreminja, na primer $\nabla(x^2) = (2x, 0, 0)$.« -/
theorem k2a : (∀ x y z, grad (fun p => p.1 ^ 2) (x, y, z) = (2 * x, 0, 0)) ∧ grad (fun p => p.1 ^ 2) (0, 0, 0) ≠ grad (fun p => p.1 ^ 2) (1, 0, 0) := by
  have g : ∀ x y z, grad (fun p => p.1 ^ 2) (x, y, z) = (2 * x, 0, 0) := fun x y z =>
    grad_eq (px 0 1 0 0 (fun t => by ring) (by ring)) (py 0 0 0 (x ^ 2) (fun t => by ring) (by ring)) (pz 0 0 0 (x ^ 2) (fun t => by ring) (by ring))
  exact ⟨g, by rw [g, g]; simp⟩

/-- Laplace x².
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k2b
besedilo: »$\operatorname{div}\nabla f = \Delta f$ v splošnem ni nič, na primer $\Delta(x^2) = 2$.« -/
theorem k2b : (∀ f p, div (grad f) p = lap f p) ∧ ∀ x y z, lap (fun p => p.1 ^ 2) (x, y, z) = 2 := by
  refine ⟨fun f p => by rw [lap], fun x y z => ?_⟩
  rw [lap, div_eq (F := grad fun p => p.1 ^ 2) (px 0 0 2 0 (fun t => by rw [k2a.1]; ring) rfl) (py 0 0 0 0 (fun t => by rw [k2a.1]; ring) rfl)
    (pz 0 0 0 0 (fun t => by rw [k2a.1]; ring) rfl)]
  norm_num

/-- Rotor gradienta.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k2
besedilo: »Komponente rotorja gradienta so razlike $f_{zy} - f_{yz}$ ipd., ki so po Schwarzovem izreku nič.« -/
theorem k2 {f : V → ℝ} (hf : ContDiff ℝ 2 f) (p : V) : rot (grad f) p = (dy (dz f) p - dz (dy f) p, dz (dx f) p - dx (dz f) p, dx (dy f) p - dy (dx f) p) ∧
    rot (grad f) p = 0 := ⟨rfl, rg isOpen_univ hf.contDiffOn (mem_univ p)⟩

example := k2 (f := fun p => p.1) (by fun_prop) 0

/-- Gradient xy.
pomozno -/
theorem k3g : grad (fun p => p.1 * p.2.1) (2, 3, 0) = (3, 2, 0) :=
  grad_eq (px 0 0 3 0 (fun t => by ring) (by ring)) (py 0 0 2 0 (fun t => by ring) (by ring)) (pz 0 0 0 6 (fun t => by ring) (by ring))

/-- Neenotska smer.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k3a
besedilo: »To je $\nabla f \cdot \vec a$; smer ni enotska ($|\vec a| = 5$), zato je treba še deliti s $5$.« -/
theorem k3a : dot (grad (fun p => p.1 * p.2.1) (2, 3, 0)) (3, 4, 0) = 17 ∧ dol (3, 4, 0) = 5 ∧ Smerni (fun p => p.1 * p.2.1) (2, 3, 0) ((1 / dol (3, 4, 0)) • (3, 4, 0)) (17 / 5) := by
  have l : dol (3, 4, 0) = 5 := dol_eq (by norm_num) (by norm_num)
  refine ⟨by rw [k3g]; norm_num [dot], l, ?_⟩
  have := sme (f := fun p => p.1 * p.2.1) (p := (2, 3, 0)) (by fun_prop) ((1 / dol (3, 4, 0)) • (3, 4, 0))
  rw [k3g, l] at this
  rw [l]
  convert this using 1; norm_num [dot]

/-- Deljenje, ne množenje.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k3b
besedilo: »Z dolžino $|\vec a| = 5$ je treba deliti, ne množiti.« -/
theorem k3b : dol (3, 4, 0) = 5 ∧ Smerni (fun p => p.1 * p.2.1) (2, 3, 0) ((1 / dol (3, 4, 0)) • (3, 4, 0)) (17 / 5) ∧ (17 : ℝ) / 5 ≠ 17 * 5 :=
  ⟨k3a.2.1, k3a.2.2, by norm_num⟩

/-- Vrstni red komponent.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k3c
besedilo: »Zamenjana sta $f_x$ in $f_y$: $f_x = y = 3$, $f_y = x = 2$, torej $\nabla f = (3, 2)$, ne $(2, 3)$.« -/
theorem k3c : dx (fun p => p.1 * p.2.1) (2, 3, 0) = 3 ∧ dy (fun p => p.1 * p.2.1) (2, 3, 0) = 2 ∧ grad (fun p => p.1 * p.2.1) (2, 3, 0) = (3, 2, 0) ∧
    ((3, 2, 0) : V) ≠ (2, 3, 0) :=
  ⟨congrArg (fun v : V => v.1) k3g, congrArg (fun v : V => v.2.1) k3g, k3g, by simp⟩

/-- Smerni odvod.
trditev: UNI-ULFS-LAVA/gradient-divergenca-in-rotor#k3
besedilo: »$\nabla f = (y, x) = (3, 2)$, $\vec e = \left(\frac35, \frac45\right)$, $D_{\vec e}f = \frac{9 + 8}{5} = 3{,}4$.« -/
theorem k3 : (∀ x y z, grad (fun p => p.1 * p.2.1) (x, y, z) = (y, x, 0)) ∧ grad (fun p => p.1 * p.2.1) (2, 3, 0) = (3, 2, 0) ∧
    (1 / dol (3, 4, 0)) • ((3, 4, 0) : V) = (3 / 5, 4 / 5, 0) ∧ Smerni (fun p => p.1 * p.2.1) (2, 3, 0) (3 / 5, 4 / 5, 0) ((9 + 8) / 5) ∧ ((9 : ℝ) + 8) / 5 = 3.4 := by
  have e : (1 / dol (3, 4, 0)) • ((3, 4, 0) : V) = (3 / 5, 4 / 5, 0) := by rw [k3a.2.1]; norm_num
  refine ⟨fun x y z => grad_eq (px 0 0 y 0 (fun t => by ring) (by ring)) (py 0 0 x 0 (fun t => by ring) (by ring)) (pz 0 0 0 (x * y) (fun t => by ring) (by ring)),
    k3g, e, ?_, by norm_num⟩
  have := k3a.2.2
  rw [e] at this
  convert this using 1; norm_num

end Evklid.Lekcije.UNI_ULFS_LAVA.GradientDivergencaInRotor
