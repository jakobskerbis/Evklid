/-
vir: content/lessons/UNI-ULFS-PDEKOMPL/holomorfne-funkcije.md
sha256: 1a0ebbd0db5e2150eaf1bbeaad009e93b04b88140e01d48010718fe75bfb1939
Model: f : ℂ → ℂ, u = `Ref f` in v = `Imf f` sta realni in imaginarni del kot funkciji koordinat (x, y); `par u v` je f = u + iv. `DX u a x y` in `DY u a x y` pomenita, da parcialni
odvod u po x oziroma y v točki (x, y) obstaja in je a. `ZP u ux uy x y`: parcialna odvoda ux, uy obstajata v okolici točke in sta v točki zvezna. Kompleksni odvod je `HasDerivAt` (izrek
odvod-limita ga poveže z limito iz lekcije), holomorfna v točki je `Hol` (odvedljiva v okolici), harmonična `Harm` (zvezni drugi parcialni odvodi, tudi mešana, in Laplaceova enačba).
Orientirani koti so v `Real.Angle` (do večkratnika 2π), stopinja je π/180. Enote so izpuščene (naloga 3: λ in y v nanometrih, primer 2: x, y v decimetrih). Fizikalni zakoni so predpostavke
modela: hitrost je gradient potenciala, q = λ|∇T|, Bernoullijeva enačba, lomni zakon. Približki so dokazani z mejo polovice zadnjega zapisanega mesta.
Ni v Leanu: da ima harmonična funkcija na vsakem enostavno povezanem območju konjugiranko (dokazana sta zgleda: vse konjugirane v primerih 2 in 3), odsotnost lokalnih ekstremov harmonične
funkcije, polarni zapis enačb v točki r = 0, zgodba o curku in kolegu, skice in risbe (pokrit je izračun, ki ga skica kaže), opis »skoraj kvadratek«, odlepljanje toka, preslikava
Žukovskega, Mandelbrotova množica, uporaba v stroki, seznam za izpit. Primer 2: 102 K/m in 5100 W/m² sta zaokroženi vrednosti (50 · 10 · √104 ≈ 5099).
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_PDEKOMPL.HolomorfneFunkcije

open Filter Topology Set Asymptotics
open Complex (I)
open scoped ComplexConjugate

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
/-- Realni del funkcije f kot funkcija koordinat: u(x, y) = Re f(x + iy). -/
def Ref (f : ℂ → ℂ) (x y : ℝ) : ℝ := (f ⟨x, y⟩).re
/-- Imaginarni del funkcije f kot funkcija koordinat: v(x, y) = Im f(x + iy). -/
def Imf (f : ℂ → ℂ) (x y : ℝ) : ℝ := (f ⟨x, y⟩).im
/-- Funkcija f = u + iv, sestavljena iz realnih funkcij u in v. -/
def par (u v : ℝ → ℝ → ℝ) (z : ℂ) : ℂ := ⟨u z.re z.im, v z.re z.im⟩
/-- Parcialni odvod funkcije u po x v točki (x, y) obstaja in je enak a. -/
def DX (u : ℝ → ℝ → ℝ) (a x y : ℝ) : Prop := HasDerivAt (fun t => u t y) a x
/-- Parcialni odvod funkcije u po y v točki (x, y) obstaja in je enak a. -/
def DY (u : ℝ → ℝ → ℝ) (a x y : ℝ) : Prop := HasDerivAt (fun t => u x t) a y
/-- Funkcija u ima v okolici točke (x, y) parcialna odvoda ux in uy, ki sta v točki (x, y) zvezna. -/
def ZP (u ux uy : ℝ → ℝ → ℝ) (x y : ℝ) : Prop :=
  (∀ᶠ p in 𝓝 ((x, y) : ℝ × ℝ), DX u (ux p.1 p.2) p.1 p.2 ∧ DY u (uy p.1 p.2) p.1 p.2) ∧ ContinuousAt (fun p : ℝ × ℝ => ux p.1 p.2) (x, y) ∧ ContinuousAt (fun p : ℝ × ℝ => uy p.1 p.2) (x, y)
/-- Funkcija f je holomorfna v točki z: odvedljiva je v neki okolici točke z. -/
def Hol (f : ℂ → ℂ) (z : ℂ) : Prop := ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ f w
/-- Funkcija u je na množici D harmonična: ima zvezne druge parcialne odvode (tudi mešana) in reši Laplaceovo enačbo. -/
def Harm (u : ℝ → ℝ → ℝ) (D : Set ℂ) : Prop := ∃ ux uy uxx uxy uyx uyy : ℝ → ℝ → ℝ, ∀ x y, (⟨x, y⟩ : ℂ) ∈ D → (DX u (ux x y) x y ∧ DY u (uy x y) x y) ∧ (DX ux (uxx x y) x y ∧ DY ux (uxy x y) x y ∧ DX uy (uyx x y) x y ∧ DY uy (uyy x y) x y) ∧
  (ContinuousAt (fun p : ℝ × ℝ => uxx p.1 p.2) (x, y) ∧ ContinuousAt (fun p : ℝ × ℝ => uxy p.1 p.2) (x, y) ∧ ContinuousAt (fun p : ℝ × ℝ => uyx p.1 p.2) (x, y) ∧ ContinuousAt (fun p : ℝ × ℝ => uyy p.1 p.2) (x, y)) ∧ uxx x y + uyy x y = 0

/-! ## Pomožni izreki -/
/-- Odvod po pravilih; preostane preureditev izraza. -/
macro "odv" : tactic => `(tactic| (
  (try unfold DX); (try unfold DY); (try beta_reduce)
  apply HasDerivAt.congr_deriv
  · repeat' first
      | exact hasDerivAt_const _ _
      | exact hasDerivAt_id' _
      | with_reducible apply HasDerivAt.fun_pow
      | with_reducible apply HasDerivAt.fun_add
      | with_reducible apply HasDerivAt.fun_sub
      | with_reducible apply HasDerivAt.fun_neg
      | with_reducible apply HasDerivAt.fun_mul
      | with_reducible apply HasDerivAt.exp
      | with_reducible apply HasDerivAt.sin
      | with_reducible apply HasDerivAt.cos
  all_goals first | ring1 | (norm_num; done) | (norm_num; ring1)))
/-- pomozno -/
theorem potr {f : ℂ → ℂ} {c : ℂ} {x y : ℝ} (h : HasDerivAt f c ⟨x, y⟩) :
    (DX (Ref f) c.re x y ∧ DY (Ref f) (-c.im) x y) ∧ DX (Imf f) c.im x y ∧ DY (Imf f) c.re x y := by
  have h0 := h.hasFDerivAt.restrictScalars ℝ; have a : HasDerivAt (fun t : ℝ => (⟨t, y⟩ : ℂ)) 1 x := by
    have e : (fun t : ℝ => (⟨t, y⟩ : ℂ)) = fun t : ℝ => (t : ℂ) + y * I := by funext t; exact Complex.mk_eq_add_mul_I _ _
    rw [e]; exact (Complex.ofRealCLM.hasDerivAt (x := x)).add_const _
  have b : HasDerivAt (fun t : ℝ => (⟨x, t⟩ : ℂ)) I y := by
    have e : (fun t : ℝ => (⟨x, t⟩ : ℂ)) = fun t : ℝ => (x : ℂ) + t * I := by funext t; exact Complex.mk_eq_add_mul_I _ _
    rw [e]; simpa using ((Complex.ofRealCLM.hasDerivAt (x := y)).mul_const I).const_add (x : ℂ)
  have a1 := HasFDerivAt.comp_hasDerivAt x h0 a; have b1 := HasFDerivAt.comp_hasDerivAt y h0 b; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · exact ((Complex.reCLM.hasFDerivAt).comp_hasDerivAt x a1).congr_deriv (by simp)
  · exact ((Complex.reCLM.hasFDerivAt).comp_hasDerivAt y b1).congr_deriv (by simp)
  · exact ((Complex.imCLM.hasFDerivAt).comp_hasDerivAt x a1).congr_deriv (by simp)
  · exact ((Complex.imCLM.hasFDerivAt).comp_hasDerivAt y b1).congr_deriv (by simp)
/-- pomozno -/
theorem dif {u ux uy : ℝ → ℝ → ℝ} {x y : ℝ} (h : ZP u ux uy x y) :
    HasFDerivAt (fun z : ℂ => u z.re z.im) (ux x y • Complex.reCLM + uy x y • Complex.imCLM) ⟨x, y⟩ := by
  have k := (hasStrictFDerivAt_uncurry_coprod (𝕜 := ℝ) (u := ((x, y) : ℝ × ℝ)) (f := u)
    (f₁ := fun a b => ContinuousLinearMap.toSpanSingleton ℝ (ux a b)) (f₂ := fun a b => ContinuousLinearMap.toSpanSingleton ℝ (uy a b))
    (h.1.mono fun p hp => hp.1.hasFDerivAt) (h.1.mono fun p hp => hp.2.hasFDerivAt)
    ((ContinuousLinearMap.toSpanSingletonCLE (𝕜 := ℝ) (E := ℝ)).continuous.continuousAt.comp h.2.1)
    ((ContinuousLinearMap.toSpanSingletonCLE (𝕜 := ℝ) (E := ℝ)).continuous.continuousAt.comp h.2.2)).hasFDerivAt
  have m := HasFDerivAt.comp (f := fun z : ℂ => (z.re, z.im)) (⟨x, y⟩ : ℂ) k Complex.equivRealProdCLM.hasFDerivAt
  refine HasFDerivAt.congr_fderiv m ?_
  ext1 h
  simp [Function.HasUncurry.uncurry]; ring
/-- pomozno -/
theorem dif1 {f : ℂ → ℂ} {ux uy vx vy : ℝ → ℝ → ℝ} {x y : ℝ} (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) :
    HasFDerivAt f ((ux x y + vx x y * I : ℂ) • Complex.ofRealCLM.comp Complex.reCLM + (uy x y + vy x y * I : ℂ) • Complex.ofRealCLM.comp Complex.imCLM) ⟨x, y⟩ := by
  have m := (Complex.equivRealProdCLM.symm.hasFDerivAt).comp (⟨x, y⟩ : ℂ) ((dif hu).prodMk (dif hv)); refine HasFDerivAt.congr_fderiv (f := f) m ?_
  ext1 h
  have e : ∀ p : ℝ × ℝ, Complex.equivRealProdCLM.symm p = ⟨p.1, p.2⟩ := fun _ => rfl
  apply Complex.ext <;> simp [e]
/-- pomozno -/
theorem dif2 {f : ℂ → ℂ} {ux uy vx vy : ℝ → ℝ → ℝ} {x y : ℝ} (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) :
    (fun h : ℂ => f (⟨x, y⟩ + h) - f ⟨x, y⟩ - ((ux x y + vx x y * I) * h.re + (uy x y + vy x y * I) * h.im)) =o[𝓝 0] fun h => h :=
  (hasFDerivAt_iff_isLittleO_nhds_zero.mp (dif1 hu hv)).congr_left fun h => by simp
/-- pomozno -/
theorem zad {f : ℂ → ℂ} {ux uy vx vy : ℝ → ℝ → ℝ} {x y : ℝ} (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y)
    (h1 : ux x y = vy x y) (h2 : uy x y = -vx x y) : HasDerivAt f (ux x y + vx x y * I) ⟨x, y⟩ := by
  refine HasFDerivAt.hasDerivAt (f' := ContinuousLinearMap.toSpanSingleton ℂ (ux x y + vx x y * I : ℂ)) ?_ |>.congr_deriv (by simp)
  refine hasFDerivAt_of_restrictScalars ℝ (dif1 hu hv) ?_
  ext1 h
  apply Complex.ext <;> simp [← h1, h2] <;> ring
/-- pomozno -/
theorem nik {g : ℝ → ℝ → ℝ} {a : ℝ} {z : ℂ} (h : ∀ᶠ w in 𝓝 z, g w.re w.im = 0) (d : DX g a z.re z.im) : a = 0 := by
  have c : Tendsto (fun t : ℝ => (⟨t, z.im⟩ : ℂ)) (𝓝 z.re) (𝓝 z) := by
    have e : (fun t : ℝ => (⟨t, z.im⟩ : ℂ)) = fun t : ℝ => (t : ℂ) + z.im * I := by funext t; exact Complex.mk_eq_add_mul_I _ _
    have : Continuous fun t : ℝ => (t : ℂ) + z.im * I := by fun_prop
    rw [e]; simpa using this.tendsto z.re
  have k : (fun t => g t z.im) =ᶠ[𝓝 z.re] fun _ => 0 := c.eventually h
  exact d.unique ((hasDerivAt_const z.re (0 : ℝ)).congr_of_eventuallyEq k)
/-- pomozno -/
theorem nikY {g : ℝ → ℝ → ℝ} {a : ℝ} {z : ℂ} (h : ∀ᶠ w in 𝓝 z, g w.re w.im = 0) (d : DY g a z.re z.im) : a = 0 := by
  have c : Tendsto (fun t : ℝ => (⟨z.re, t⟩ : ℂ)) (𝓝 z.im) (𝓝 z) := by
    have e : (fun t : ℝ => (⟨z.re, t⟩ : ℂ)) = fun t : ℝ => (z.re : ℂ) + t * I := by funext t; exact Complex.mk_eq_add_mul_I _ _
    have : Continuous fun t : ℝ => (z.re : ℂ) + t * I := by fun_prop
    rw [e]; simpa using this.tendsto z.im
  have k : (fun t => g z.re t) =ᶠ[𝓝 z.im] fun _ => 0 := c.eventually h
  exact d.unique ((hasDerivAt_const z.im (0 : ℝ)).congr_of_eventuallyEq k)
/-- pomozno -/
theorem zvz {g : ℝ → ℝ → ℝ} (h : Continuous fun z : ℂ => g z.re z.im) (x y : ℝ) : ContinuousAt (fun p : ℝ × ℝ => g p.1 p.2) (x, y) := (h.comp Complex.equivRealProdCLM.symm.continuous).continuousAt
/-- Odvedljiva funkcija z realnim in imaginarnim delom z danimi zveznimi parcialnimi odvodi: enačbi sta enakovredni odvedljivosti.
pomozno -/
theorem cr {f : ℂ → ℂ} {ux uy vx vy : ℝ → ℝ → ℝ} (hu : ∀ x y, DX (Ref f) (ux x y) x y ∧ DY (Ref f) (uy x y) x y)
    (hv : ∀ x y, DX (Imf f) (vx x y) x y ∧ DY (Imf f) (vy x y) x y)
    (c1 : Continuous fun p : ℝ × ℝ => ux p.1 p.2) (c2 : Continuous fun p : ℝ × ℝ => uy p.1 p.2)
    (c3 : Continuous fun p : ℝ × ℝ => vx p.1 p.2) (c4 : Continuous fun p : ℝ × ℝ => vy p.1 p.2) (z : ℂ) :
    (DifferentiableAt ℂ f z ↔ ux z.re z.im = vy z.re z.im ∧ uy z.re z.im = -vx z.re z.im) ∧ (DifferentiableAt ℂ f z → HasDerivAt f (ux z.re z.im + vx z.re z.im * I) z) := by
  have t : (ux z.re z.im = vy z.re z.im ∧ uy z.re z.im = -vx z.re z.im) → HasDerivAt f (ux z.re z.im + vx z.re z.im * I) z := fun h =>
    zad ⟨Eventually.of_forall fun p => hu p.1 p.2, c1.continuousAt, c2.continuousAt⟩ ⟨Eventually.of_forall fun p => hv p.1 p.2, c3.continuousAt, c4.continuousAt⟩ h.1 h.2
  have s : DifferentiableAt ℂ f z → (ux z.re z.im = vy z.re z.im ∧ uy z.re z.im = -vx z.re z.im) := fun h => by
    have k := potr (x := z.re) (y := z.im) h.hasDerivAt; rw [(hu _ _).1.unique k.1.1, (hu _ _).2.unique k.1.2, (hv _ _).1.unique k.2.1, (hv _ _).2.unique k.2.2]; exact ⟨rfl, rfl⟩
  exact ⟨⟨s, fun h => (t h).differentiableAt⟩, fun h => t (s h)⟩
/-- pomozno -/
theorem ceM {D : Set ℂ} (hD : IsOpen D) {x y : ℝ} (h : (⟨x, y⟩ : ℂ) ∈ D) :
    (∀ᶠ t in 𝓝 x, (⟨t, y⟩ : ℂ) ∈ D) ∧ (∀ᶠ t in 𝓝 y, (⟨x, t⟩ : ℂ) ∈ D) := by
  have c : Continuous fun p : ℝ × ℝ => (⟨p.1, p.2⟩ : ℂ) := Complex.equivRealProdCLM.symm.continuous
  exact ⟨((c.comp (Continuous.prodMk_left y)).continuousAt (x := x)).eventually (hD.mem_nhds h), ((c.comp (Continuous.prodMk_right x)).continuousAt (x := y)).eventually (hD.mem_nhds h)⟩
/-- pomozno -/
theorem holH {f : ℂ → ℂ} {D : Set ℂ} (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) : Harm (Ref f) D ∧ Harm (Imf f) D := by
  have h1 : DifferentiableOn ℂ (deriv f) D := hf.deriv hD; have h2 : DifferentiableOn ℂ (deriv (deriv f)) D := h1.deriv hD; have c : ∀ x y, (⟨x, y⟩ : ℂ) ∈ D → ContinuousAt (fun p : ℝ × ℝ => deriv (deriv f) ⟨p.1, p.2⟩) (x, y) := fun x y h =>
    ContinuousAt.comp (g := deriv (deriv f)) (x := ((x, y) : ℝ × ℝ)) (f := fun p : ℝ × ℝ => (⟨p.1, p.2⟩ : ℂ)) ((h2 _ h).differentiableAt (hD.mem_nhds h)).continuousAt Complex.equivRealProdCLM.symm.continuous.continuousAt
  have d : ∀ x y, (⟨x, y⟩ : ℂ) ∈ D → HasDerivAt f (deriv f ⟨x, y⟩) ⟨x, y⟩ := fun x y h => ((hf _ h).differentiableAt (hD.mem_nhds h)).hasDerivAt
  have d' : ∀ x y, (⟨x, y⟩ : ℂ) ∈ D → HasDerivAt (deriv f) (deriv (deriv f) ⟨x, y⟩) ⟨x, y⟩ := fun x y h => ((h1 _ h).differentiableAt (hD.mem_nhds h)).hasDerivAt
  refine ⟨⟨fun x y => (deriv f ⟨x, y⟩).re, fun x y => -(deriv f ⟨x, y⟩).im, fun x y => (deriv (deriv f) ⟨x, y⟩).re, fun x y => -(deriv (deriv f) ⟨x, y⟩).im, fun x y => -(deriv (deriv f) ⟨x, y⟩).im, fun x y => -(deriv (deriv f) ⟨x, y⟩).re, fun x y h => ⟨(potr (d x y h)).1, ?_, ?_, by ring⟩⟩,
    ⟨fun x y => (deriv f ⟨x, y⟩).im, fun x y => (deriv f ⟨x, y⟩).re, fun x y => (deriv (deriv f) ⟨x, y⟩).im, fun x y => (deriv (deriv f) ⟨x, y⟩).re, fun x y => (deriv (deriv f) ⟨x, y⟩).re, fun x y => -(deriv (deriv f) ⟨x, y⟩).im, fun x y h => ⟨(potr (d x y h)).2, ?_, ?_, by ring⟩⟩⟩
  · have k := potr (d' x y h)
    exact ⟨k.1.1, k.1.2, k.2.1.neg, k.2.2.neg⟩
  · have r := Complex.continuous_re.continuousAt.comp (c x y h)
    have i := (Complex.continuous_im.continuousAt.comp (c x y h)).neg; exact ⟨r, i, i, r.neg⟩
  · have k := potr (d' x y h)
    exact ⟨k.2.1, k.2.2, k.1.1, k.1.2⟩
  · have r := Complex.continuous_re.continuousAt.comp (c x y h)
    have i := Complex.continuous_im.continuousAt.comp (c x y h); exact ⟨i, r, r, i.neg⟩
/-- pomozno -/
theorem vsota0 {u p q pp qq : ℝ → ℝ → ℝ} {D : Set ℂ} (hD : IsOpen D) (h : Harm u D) (h1 : ∀ x y, DX u (p x y) x y ∧ DY u (q x y) x y)
    (h2 : ∀ x y, DX p (pp x y) x y ∧ DY q (qq x y) x y) (x y : ℝ) (m : (⟨x, y⟩ : ℂ) ∈ D) : pp x y + qq x y = 0 := by
  obtain ⟨ux, uy, uxx, uxy, uyx, uyy, k⟩ := h; have ⟨_, ⟨a, _, _, b⟩, _, e⟩ := k x y m; have ⟨m1, m2⟩ := ceM hD m; have a' : DX p (uxx x y) x y := HasDerivAt.congr_of_eventuallyEq a (m1.mono fun t ht => (h1 t y).1.unique (k t y ht).1.1)
  have b' : DY q (uyy x y) x y := HasDerivAt.congr_of_eventuallyEq b (m2.mono fun t ht => (h1 x t).2.unique (k x t ht).1.2)
  rw [(h2 x y).1.unique a', (h2 x y).2.unique b', e]
/-- pomozno -/
theorem jeH {u p q pp pq qp qq : ℝ → ℝ → ℝ} (h1 : ∀ x y, DX u (p x y) x y ∧ DY u (q x y) x y)
    (h2 : ∀ x y, DX p (pp x y) x y ∧ DY p (pq x y) x y ∧ DX q (qp x y) x y ∧ DY q (qq x y) x y)
    (c1 : Continuous fun a : ℝ × ℝ => pp a.1 a.2) (c2 : Continuous fun a : ℝ × ℝ => pq a.1 a.2) (c3 : Continuous fun a : ℝ × ℝ => qp a.1 a.2)
    (c4 : Continuous fun a : ℝ × ℝ => qq a.1 a.2) (e : ∀ x y, pp x y + qq x y = 0) : Harm u univ :=
  ⟨p, q, pp, pq, qp, qq, fun x y _ => ⟨h1 x y, h2 x y, ⟨c1.continuousAt, c2.continuousAt, c3.continuousAt, c4.continuousAt⟩, e x y⟩⟩

/-! ## Zakaj se tega učimo in Razlaga 1–2 -/
/-- Kolegov par v točki (2, 1): gradienta (4, −2) in (4, 2) nista pravokotna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kolega
besedilo: »Pri njem sta $(4, -2)$ in $(4, 2)$, skalarni produkt pa je $16 - 4 = 12$, ne $0$.« -/
theorem kolega : (DX (fun x y => x ^ 2 - y ^ 2) 4 2 1 ∧ DY (fun x y => x ^ 2 - y ^ 2) (-2) 2 1) ∧ (DX (fun x y => x ^ 2 + y ^ 2) 4 2 1 ∧ DY (fun x y => x ^ 2 + y ^ 2) 2 2 1) ∧ (4 * 4 + -2 * 2 : ℝ) = 16 - 4 ∧ (16 - 4 : ℝ) = 12 ∧ (12 : ℝ) ≠ 0 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩ <;> odv
/-- Kvadrat kompleksnega števila.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kvadrat
besedilo: »$$z^2 = (x + iy)^2 = x^2 - y^2 + 2ixy,$$« -/
theorem kvadrat (x y : ℝ) : (⟨x, y⟩ : ℂ) = x + I * y ∧ (⟨x, y⟩ : ℂ) ^ 2 = (x + I * y) ^ 2 ∧ (x + I * y : ℂ) ^ 2 = x ^ 2 - y ^ 2 + 2 * I * x * y := by
  have e : (⟨x, y⟩ : ℂ) = x + I * y := by rw [Complex.mk_eq_add_mul_I, mul_comm]
  exact ⟨e, by rw [e], by linear_combination (y : ℂ) ^ 2 * Complex.I_sq⟩
/-- pomozno -/
theorem kv (x y : ℝ) : Ref (fun z => z ^ 2) x y = x ^ 2 - y ^ 2 ∧ Imf (fun z => z ^ 2) x y = 2 * x * y := by simp [Ref, Imf, pow_two]; ring
/-- Realni in imaginarni del kvadrata.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#deli-kvadrata
besedilo: »$u = x^2 - y^2$ in $v = 2xy$.« -/
theorem deli_kvadrata : Ref (fun z => z ^ 2) = (fun x y => x ^ 2 - y ^ 2) ∧ Imf (fun z => z ^ 2) = fun x y => 2 * x * y := ⟨funext₂ fun x y => (kv x y).1, funext₂ fun x y => (kv x y).2⟩
/-- Vrednost v točki 2 + i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kvadrat-2i
besedilo: »($u = 3$ in $v = 4$, saj je $(2 + i)^2 = 3 + 4i$.)« -/
theorem kvadrat_2i : (2 + I) ^ 2 = 3 + 4 * I ∧ Ref (fun z => z ^ 2) 2 1 = 3 ∧ Imf (fun z => z ^ 2) 2 1 = 4 := by refine ⟨by linear_combination Complex.I_sq, by rw [(kv 2 1).1]; norm_num, by rw [(kv 2 1).2]; norm_num⟩
/-- Kompleksni odvod je limita diferenčnega kvocienta.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#odvod-limita
besedilo: »$$f'(z_0) = \lim_{h \to 0} \frac{f(z_0 + h) - f(z_0)}{h},$$« -/
theorem odvod_limita (f : ℂ → ℂ) (c z : ℂ) : HasDerivAt f c z ↔ Tendsto (fun h => (f (z + h) - f z) / h) (𝓝[≠] 0) (𝓝 c) := by
  rw [hasDerivAt_iff_tendsto_slope_zero]; simp only [smul_eq_mul, div_eq_inv_mul]
/-- Odvod potence; polinomi so celi, racionalne funkcije P/Q odvedljive, kjer Q ni nič.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potenca-polinomi
besedilo: »$(z^n)' = n z^{n-1}$. Polinomi so cele funkcije, racionalne funkcije pa so holomorfne povsod, kjer imenovalec ni nič.« -/
theorem potenca_polinomi : (∀ (n : ℕ) (z : ℂ), HasDerivAt (fun z => z ^ n) (n * z ^ (n - 1)) z) ∧ (∀ p : Polynomial ℂ, Differentiable ℂ fun z => p.eval z) ∧ ∀ (p q : Polynomial ℂ) (z : ℂ), q.eval z ≠ 0 → Hol (fun z => p.eval z / q.eval z) z := by
  refine ⟨fun n z => hasDerivAt_pow n z, fun p => p.differentiable, fun p q z h => ?_⟩
  filter_upwards [q.continuous.continuousAt.eventually_ne h] with w hw
  exact p.differentiableAt.div q.differentiableAt hw
example := potenca_polinomi.2.2 1 Polynomial.X 1 (by simp)
/-- pomozno -/
theorem neod {f : ℂ → ℂ} {z a b : ℂ} (h1 : ∀ s : ℝ, s ≠ 0 → (f (z + s) - f z) / s = a) (h2 : ∀ s : ℝ, s ≠ 0 → (f (z + s * I) - f z) / (s * I) = b) (n : a ≠ b) :
    ¬ DifferentiableAt ℂ f z := fun h => by
  have k := (odvod_limita f _ z).mp h.hasDerivAt; have t1 : Tendsto (fun s : ℝ => (s : ℂ)) (𝓝[≠] 0) (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨by simpa using (Complex.continuous_ofReal.tendsto 0).mono_left nhdsWithin_le_nhds, eventually_mem_nhdsWithin.mono fun s hs => by simpa using hs⟩
  have t2 : Tendsto (fun s : ℝ => (s * I : ℂ)) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_mem_nhdsWithin.mono fun s hs => by simpa using hs⟩
    have : Continuous fun s : ℝ => (s * I : ℂ) := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  have e1 := tendsto_nhds_unique ((k.comp t1).congr' (eventually_mem_nhdsWithin.mono fun s hs => h1 s hs)) tendsto_const_nhds
  have e2 := tendsto_nhds_unique ((k.comp t2).congr' (eventually_mem_nhdsWithin.mono fun s hs => h2 s hs)) tendsto_const_nhds
  exact n (e1.symm.trans e2)
/-- Konjugirana vrednost ni odvedljiva v nobeni točki.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#konjugirano
besedilo: »Za $f(z) = \bar z$ je diferenčni kvocient $\frac{\bar h}{h}$. Pri realnem $h$ je enak $1$, pri čisto imaginarnem pa $-1$. Limite ni v nobeni točki.« -/
theorem konjugirano : (∀ z h : ℂ, (conj (z + h) - conj z) / h = conj h / h) ∧ (∀ s : ℝ, s ≠ 0 → conj (s : ℂ) / s = 1) ∧ (∀ s : ℝ, s ≠ 0 → conj (s * I : ℂ) / (s * I) = -1) ∧ ∀ z c : ℂ, ¬ Tendsto (fun h => (conj (z + h) - conj z) / h) (𝓝[≠] 0) (𝓝 c) := by
  have a : ∀ z h : ℂ, (conj (z + h) - conj z) / h = conj h / h := fun z h => by simp
  have b : ∀ s : ℝ, s ≠ 0 → conj (s : ℂ) / s = 1 := fun s h => by rw [Complex.conj_ofReal]; exact div_self (by exact_mod_cast h)
  have c : ∀ s : ℝ, s ≠ 0 → conj (s * I : ℂ) / (s * I) = -1 := fun s h => by
    have : (s : ℂ) ≠ 0 := by exact_mod_cast h
    simp only [map_mul, Complex.conj_ofReal, Complex.conj_I]; field_simp
  refine ⟨a, b, c, fun z d h => ?_⟩
  exact neod (f := fun z => conj z) (z := z) (a := 1) (b := -1) (fun s hs => (a _ _).trans (b s hs)) (fun s hs => (a _ _).trans (c s hs)) (by norm_num)
    ((odvod_limita _ _ _).mpr h).differentiableAt
example := konjugirano.2.1 1 one_ne_zero
/-- Realni del ni odvedljiv v nobeni točki.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#realni-del
besedilo: »(Ne. Kvocient $\frac{\operatorname{Re} h}{h}$ je pri realnem $h$ enak $1$, pri imaginarnem pa $0$.)« -/
theorem realni_del : (∀ z h : ℂ, (((z + h).re : ℂ) - z.re) / h = h.re / h) ∧ (∀ s : ℝ, s ≠ 0 → ((s : ℂ).re : ℂ) / s = 1) ∧ (∀ s : ℝ, s ≠ 0 → ((s * I : ℂ).re : ℂ) / (s * I) = 0) ∧ ∀ z : ℂ, ¬ DifferentiableAt ℂ (fun z : ℂ => (z.re : ℂ)) z := by
  have a : ∀ z h : ℂ, (((z + h).re : ℂ) - z.re) / h = h.re / h := fun z h => by simp
  have b : ∀ s : ℝ, s ≠ 0 → ((s : ℂ).re : ℂ) / s = 1 := fun s h => by rw [Complex.ofReal_re]; exact div_self (by exact_mod_cast h)
  have c : ∀ s : ℝ, s ≠ 0 → ((s * I : ℂ).re : ℂ) / (s * I) = 0 := fun s h => by simp
  exact ⟨a, b, c, fun z => neod (a := 1) (b := 0) (fun s hs => (a _ _).trans (b s hs)) (fun s hs => (a _ _).trans (c s hs)) (by norm_num)⟩
example := realni_del.2.1 1 one_ne_zero

/-! ## Razlaga 3: Cauchy-Riemannovi enačbi -/
/-- pomozno -/
theorem kvO (x y : ℝ) : HasDerivAt (fun z : ℂ => z ^ 2) (2 * ⟨x, y⟩) ⟨x, y⟩ := by simpa using hasDerivAt_pow 2 (⟨x, y⟩ : ℂ)
/-- Izrek o potrebnem pogoju.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potrebni
besedilo: »**Izrek (potrebni pogoj).** Če je $f = u + iv$ kompleksno odvedljiva v $z_0$, potem v tej točki obstajajo parcialni odvodi $u$ in $v$ ter velja« -/
theorem potrebni (f : ℂ → ℂ) (x y : ℝ) (h : DifferentiableAt ℂ f ⟨x, y⟩) : ∃ ux uy vx vy : ℝ, (DX (Ref f) ux x y ∧ DY (Ref f) uy x y) ∧ (DX (Imf f) vx x y ∧ DY (Imf f) vy x y) ∧ ux = vy ∧ uy = -vx := ⟨_, _, _, _, (potr h.hasDerivAt).1, (potr h.hasDerivAt).2, rfl, rfl⟩
example := potrebni (fun z => z ^ 2) 2 1 ((kvO 2 1).differentiableAt)
/-- pomozno -/
theorem crn {f : ℂ → ℂ} {c : ℂ} {x y ux uy vx vy : ℝ} (h : HasDerivAt f c ⟨x, y⟩) (h1 : DX (Ref f) ux x y) (h2 : DY (Ref f) uy x y) (h3 : DX (Imf f) vx x y) (h4 : DY (Imf f) vy x y) :
    c.re = ux ∧ c.im = vx ∧ c.re = vy ∧ -c.im = uy :=
  ⟨(potr h).1.1.unique h1, (potr h).2.1.unique h3, (potr h).2.2.unique h4, (potr h).1.2.unique h2⟩
/-- Cauchy-Riemannovi enačbi v točki, kjer je f odvedljiva.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#cauchy-riemann
besedilo: »u_x = v_y, \qquad u_y = -v_x« -/
theorem cauchy_riemann (f : ℂ → ℂ) (x y ux uy vx vy : ℝ) (h : DifferentiableAt ℂ f ⟨x, y⟩) (h1 : DX (Ref f) ux x y) (h2 : DY (Ref f) uy x y) (h3 : DX (Imf f) vx x y)
    (h4 : DY (Imf f) vy x y) : ux = vy ∧ uy = -vx := by
  have k := crn h.hasDerivAt h1 h2 h3 h4; exact ⟨k.1.symm.trans k.2.2.1, by rw [← k.2.2.2, k.2.1]⟩
example := cauchy_riemann (fun z => z ^ 2) 2 1 _ _ _ _ ((kvO 2 1).differentiableAt) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1) ((potr (kvO 2 1)).2.2)
/-- Odvod vzdolž realne smeri.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#smer-x
besedilo: »$$f'(z_0) = u_x + i\,v_x.$$« -/
theorem smer_x (f : ℂ → ℂ) (c : ℂ) (x y ux vx : ℝ) (h : HasDerivAt f c ⟨x, y⟩) (h1 : DX (Ref f) ux x y) (h3 : DX (Imf f) vx x y) : c = ux + I * vx := by rw [← (potr h).1.1.unique h1, ← (potr h).2.1.unique h3, mul_comm, Complex.re_add_im]
example := smer_x (fun z => z ^ 2) _ 2 1 _ _ (kvO 2 1) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).2.1)
/-- Odvod vzdolž imaginarne smeri.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#smer-y
besedilo: »$$f'(z_0) = \frac{1}{i}\,(u_y + i\,v_y) = v_y - i\,u_y.$$« -/
theorem smer_y (f : ℂ → ℂ) (c : ℂ) (x y uy vy : ℝ) (h : HasDerivAt f c ⟨x, y⟩) (h2 : DY (Ref f) uy x y) (h4 : DY (Imf f) vy x y) :
    c = 1 / I * (uy + I * vy) ∧ 1 / I * (uy + I * vy) = vy - I * uy := by
  have e : 1 / I * (uy + I * vy) = vy - I * uy := by
    rw [one_div, Complex.inv_I]; linear_combination -(vy : ℂ) * Complex.I_sq
  refine ⟨?_, e⟩
  rw [e, ← (potr h).1.2.unique h2, ← (potr h).2.2.unique h4]
  apply Complex.ext <;> simp
example := smer_y (fun z => z ^ 2) _ 2 1 _ _ (kvO 2 1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.2)
/-- Obratna vrednost števila i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#obratni-i
besedilo: »Ker je $\frac1i = -i$« -/
theorem obratni_i : 1 / I = -I := by rw [one_div, Complex.inv_I]
/-- Primerjava obeh izrazov za odvod.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#primerjava
besedilo: »Izraza sta enaka, zato se ujemata realna in imaginarna dela: $u_x = v_y$ in $v_x = -u_y$« -/
theorem primerjava (ux uy vx vy : ℝ) : (ux + I * vx : ℂ) = vy - I * uy ↔ ux = vy ∧ vx = -uy := by rw [Complex.ext_iff]; simp
/-- pomozno -/
theorem zpk (x y : ℝ) : ZP (Ref fun z => z ^ 2) (fun x _ => 2 * x) (fun _ y => -(2 * y)) x y ∧ ZP (Imf fun z => z ^ 2) (fun _ y => 2 * y) (fun x _ => 2 * x) x y := by
  rw [deli_kvadrata.1, deli_kvadrata.2]; refine ⟨⟨Eventually.of_forall fun p => ⟨?_, ?_⟩, by fun_prop, by fun_prop⟩, ⟨Eventually.of_forall fun p => ⟨?_, ?_⟩, by fun_prop, by fun_prop⟩⟩ <;> odv
/-- Izrek o zadostnem pogoju.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#zadostni
besedilo: »**Izrek (zadostni pogoj).** Če imata $u$ in $v$ v okolici $z_0$ parcialne odvode prvega reda, ki so v $z_0$ zvezni, in če v $z_0$ veljata Cauchy-Riemannovi enačbi, potem je $f$ v $z_0$ kompleksno odvedljiva in $f'(z_0) = u_x + i\,v_x$.« -/
theorem zadostni (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ) (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) (h1 : ux x y = vy x y) (h2 : uy x y = -vx x y) :
    HasDerivAt f (ux x y + I * vx x y) ⟨x, y⟩ := by rw [mul_comm]; exact zad hu hv h1 h2
example := zadostni (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2) rfl rfl
/-- Prirastek funkcije z zveznimi parcialnimi odvodi, h = s + it.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#prirastek
besedilo: »$$\Delta f = (u_x + i v_x)\,s + (u_y + i v_y)\,t + o(|h|).$$« -/
theorem prirastek (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ) (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) :
    (fun h : ℂ => f (⟨x, y⟩ + h) - f ⟨x, y⟩ - ((ux x y + I * vx x y) * h.re + (uy x y + I * vy x y) * h.im)) =o[𝓝 0] fun h => h := by simpa only [mul_comm I] using dif2 hu hv
example := prirastek (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2)
/-- Preureditev z enačbama.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#preureditev
besedilo: »$u_y + i v_y = -v_x + i u_x = i\,(u_x + i v_x)$. Torej je« -/
theorem preureditev (ux uy vx vy : ℝ) (h1 : ux = vy) (h2 : uy = -vx) : (uy + I * vy : ℂ) = -vx + I * ux ∧ (-vx + I * ux : ℂ) = I * (ux + I * vx) := by
  subst h1 h2; exact ⟨by push_cast; ring, by linear_combination -(vx : ℂ) * Complex.I_sq⟩
example := preureditev 4 (-2) 2 4 rfl rfl
/-- Prirastek pri veljavnih enačbah.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#prirastek-cr
besedilo: »$$\Delta f = (u_x + i v_x)(s + it) + o(|h|).$$« -/
theorem prirastek_cr (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ) (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) (h1 : ux x y = vy x y) (h2 : uy x y = -vx x y) :
    (fun h : ℂ => f (⟨x, y⟩ + h) - f ⟨x, y⟩ - (ux x y + I * vx x y) * (h.re + I * h.im)) =o[𝓝 0] fun h => h := by
  refine (prirastek f ux uy vx vy x y hu hv).congr_left fun h => ?_
  rw [(preureditev _ _ _ _ h1 h2).1, (preureditev _ _ _ _ h1 h2).2]; ring
example := prirastek_cr (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2) rfl rfl
/-- Kolegov par: enačbi veljata natanko na premici x = y, funkcija ni holomorfna v nobeni točki; pravi par je z².
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kolegov-par
besedilo: »Zdaj lahko ocenimo kolegov par: $u_x = 2x$, $v_y = 2y$, $u_y = -2y$, $-v_x = -2x$. Enačbi veljata samo na premici $x = y$. Okoli nobene točke na njej ni kroga, v katerem bi veljali povsod. Njegova $F$ ni holomorfna v nobeni točki. Pravi par za isti potencial je $\psi = 2xy$, to je $F = z^2$.« -/
theorem kolegov_par : (∀ x y, DX (fun x y => x ^ 2 - y ^ 2) (2 * x) x y ∧ DY (fun x y => x ^ 2 + y ^ 2) (2 * y) x y ∧ DY (fun x y => x ^ 2 - y ^ 2) (-2 * y) x y ∧ DX (fun x y => x ^ 2 + y ^ 2) (2 * x) x y) ∧ (∀ x y : ℝ, (2 * x = 2 * y ∧ -2 * y = -(2 * x)) ↔ x = y) ∧
    (∀ z, ¬ Hol (par (fun x y => x ^ 2 - y ^ 2) fun x y => x ^ 2 + y ^ 2) z) ∧ par (fun x y => x ^ 2 - y ^ 2) (fun x y => 2 * x * y) = fun z => z ^ 2 := by
  have d : ∀ x y, DX (fun x y => x ^ 2 - y ^ 2) (2 * x) x y ∧ DY (fun x y => x ^ 2 + y ^ 2) (2 * y) x y ∧ DY (fun x y => x ^ 2 - y ^ 2) (-2 * y) x y ∧ DX (fun x y => x ^ 2 + y ^ 2) (2 * x) x y := by
    intro x y; refine ⟨?_, ?_, ?_, ?_⟩ <;> odv
  refine ⟨d, fun x y => ⟨fun h => by linarith [h.1], fun h => by subst h; constructor <;> ring⟩, fun z h => ?_, ?_⟩
  · have e : ∀ᶠ w : ℂ in 𝓝 z, (fun x y : ℝ => 2 * x - 2 * y) w.re w.im = 0 := h.mono fun w hw => by
      have := (cauchy_riemann (par (fun x y => x ^ 2 - y ^ 2) fun x y => x ^ 2 + y ^ 2) w.re w.im _ _ _ _ hw (d _ _).1 (d _ _).2.2.1 (d _ _).2.2.2 (d _ _).2.1).1
      simp only; linarith
    have := nik (z := z) (g := fun x y => 2 * x - 2 * y) (a := 2) e (by odv)
    norm_num at this
  · funext z; rw [← Complex.eta z]; exact Complex.ext (kv _ _).1.symm (kv _ _).2.symm
/-- pomozno -/
theorem absK (z : ℂ) : (DifferentiableAt ℂ (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) z ↔ 2 * z.re = 0 ∧ 2 * z.im = 0) ∧ HasDerivAt (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) 0 0 := by
  have eu : Ref (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) = fun x y => x ^ 2 + y ^ 2 := by funext x y; rw [Ref, Complex.ofReal_re, Complex.sq_norm, Complex.normSq_mk]; ring
  have ev : Imf (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) = fun _ _ => 0 := by funext x y; exact Complex.ofReal_im _
  have k := fun z => cr (f := fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) (ux := fun x _ => 2 * x) (uy := fun _ y => 2 * y) (vx := fun _ _ => 0) (vy := fun _ _ => 0)
    (by rw [eu]; intro x y; constructor <;> odv) (by rw [ev]; intro x y; constructor <;> odv) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) z
  refine ⟨(k z).1.trans (by rw [neg_zero]), ?_⟩
  have := (k 0).2 ((k 0).1.mpr (by simp))
  simpa using this
/-- Kvadrat absolutne vrednosti: odvedljiv natanko v 0, holomorfen nikjer.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#absolutna-kvadrat
besedilo: »Tu je $u = x^2 + y^2$ in $v = 0$. Enačbi zahtevata $2x = 0$ in $2y = 0$, torej veljata le v $z = 0$. Parcialni odvodi so zvezni, zato je $f$ v $0$ odvedljiva in $f'(0) = 0$. Holomorfna pa ni nikjer, niti v $0$, ker v nobeni okolici ničle ni odvedljiva povsod.« -/
theorem absolutna_kvadrat : (∀ x y : ℝ, ((‖(⟨x, y⟩ : ℂ)‖ ^ 2 : ℝ) : ℂ) = ⟨x ^ 2 + y ^ 2, 0⟩) ∧ (∀ z : ℂ, (2 * z.re = 0 ∧ 2 * z.im = 0) ↔ z = 0) ∧
    (∀ z, DifferentiableAt ℂ (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) z ↔ z = 0) ∧ HasDerivAt (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) 0 0 ∧ ∀ z, ¬ Hol (fun z : ℂ => ((‖z‖ ^ 2 : ℝ) : ℂ)) z := by
  have e : ∀ z : ℂ, (2 * z.re = 0 ∧ 2 * z.im = 0) ↔ z = 0 := fun z => by rw [Complex.ext_iff]; simp
  refine ⟨fun x y => ?_, e, fun z => (absK z).1.trans (e z), (absK 0).2, fun z h => ?_⟩
  · rw [Complex.sq_norm, Complex.normSq_mk]; apply Complex.ext <;> simp; ring
  · have := nik (z := z) (g := fun x _ => 2 * x) (a := 2) (h.mono fun w hw => ((absK w).1.mp hw).1) (by odv)
    norm_num at this

/-! ## Razlaga 4 in 5 -/
/-- Konformnost: linearni približek, razteg za |f'(z₀)|, zasuk za arg f'(z₀) in ohranitev kota med krivuljama; pri z² se koti v točki 0 podvojijo.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#konformna
besedilo: »**4. Kaj odvod naredi s sliko.** Blizu $z_0$ je $f(z_0 + h) \approx f(z_0) + f'(z_0)\,h$. Množenje s kompleksnim številom $f'(z_0) \ne 0$ majhen vektor $h$ raztegne za faktor $|f'(z_0)|$ in zavrti za kot $\arg f'(z_0)$. Vse vektorje v točki zavrti enako, zato se koti med krivuljami ohranijo. Taka preslikava je **konformna**. Kjer je $f'(z_0) = 0$, sklep odpove: $z^2$ v točki $0$ kote podvoji.« -/
theorem konformna (f : ℂ → ℂ) (c z : ℂ) (h : HasDerivAt f c z) (hc : c ≠ 0) : ((fun h => f (z + h) - (f z + c * h)) =o[𝓝 0] fun h => h) ∧ (∀ h : ℂ, ‖c * h‖ = ‖c‖ * ‖h‖ ∧ (h ≠ 0 → ((c * h).arg : Real.Angle) = c.arg + h.arg)) ∧
    (∀ (γ δ : ℝ → ℂ) (a b : ℂ), γ 0 = z → δ 0 = z → HasDerivAt γ a 0 → HasDerivAt δ b 0 → HasDerivAt (fun t => f (γ t)) (c * a) 0 ∧ HasDerivAt (fun t => f (δ t)) (c * b) 0 ∧
      InnerProductGeometry.angle (c * a) (c * b) = InnerProductGeometry.angle a b ∧ (a ≠ 0 → b ≠ 0 → ((c * b).arg - (c * a).arg : Real.Angle) = b.arg - a.arg)) ∧
    HasDerivAt (fun z : ℂ => z ^ 2) 0 0 ∧ ∀ a b : ℂ, a ≠ 0 → b ≠ 0 → (((b ^ 2).arg : Real.Angle) - (a ^ 2).arg) = (2 : ℕ) • ((b.arg : Real.Angle) - a.arg) := by
  refine ⟨?_, fun h => ⟨norm_mul _ _, fun hh => Complex.arg_mul_coe_angle hc hh⟩, fun γ δ a b h1 h2 h3 h4 => ⟨?_, ?_, Complex.angle_mul_left hc _ _, fun ha hb => ?_⟩, ?_, fun a b ha hb => ?_⟩
  · refine (hasDerivAt_iff_isLittleO_nhds_zero.mp h).congr_left fun h => ?_
    rw [smul_eq_mul]; ring
  · subst h1; exact (HasFDerivAt.comp_hasDerivAt (0 : ℝ) (h.hasFDerivAt.restrictScalars ℝ) h3).congr_deriv (by simp [mul_comm])
  · subst h2; exact (HasFDerivAt.comp_hasDerivAt (0 : ℝ) (h.hasFDerivAt.restrictScalars ℝ) h4).congr_deriv (by simp [mul_comm])
  · rw [Complex.arg_mul_coe_angle hc hb, Complex.arg_mul_coe_angle hc ha]; abel
  · simpa using hasDerivAt_pow 2 (0 : ℂ)
  · rw [pow_two, pow_two, Complex.arg_mul_coe_angle hb hb, Complex.arg_mul_coe_angle ha ha]; abel
example := konformna (fun z => z ^ 2) _ ⟨2, 1⟩ (kvO 2 1) (by simp [Complex.ext_iff])
example := (konformna (fun z => z ^ 2) _ ⟨2, 1⟩ (kvO 2 1) (by simp [Complex.ext_iff])).2.2.1 (fun t => ⟨2, 1⟩ + t) (fun t => ⟨2, 1⟩ + t * I) 1 I (by simp) (by simp)
  (by simpa using (Complex.ofRealCLM.hasDerivAt (x := 0)).const_add (⟨2, 1⟩ : ℂ)) (by simpa using ((Complex.ofRealCLM.hasDerivAt (x := 0)).mul_const I).const_add (⟨2, 1⟩ : ℂ))
/-- Slika kvadratka pri z² okoli 2 + i: odvod 4 + 2i, stranici s in is se preslikata v enako dolga pravokotna vektorja.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kvadratek
besedilo: »tam je odvod $4 + 2i$, zato je slika kvadratka povečana in zavrtena« -/
theorem kvadratek : HasDerivAt (fun z : ℂ => z ^ 2) (4 + 2 * I) (2 + I) ∧ 1 < ‖4 + 2 * I‖ ∧ 0 < (4 + 2 * I).arg ∧ ∀ s : ℝ, (4 + 2 * I) * (s * I) = I * ((4 + 2 * I) * s) ∧ ‖(4 + 2 * I) * (s * I)‖ = ‖(4 + 2 * I) * s‖ ∧ inner ℝ ((4 + 2 * I) * s) ((4 + 2 * I) * (s * I)) = 0 := by
  have e : (4 + 2 * I) = ⟨4, 2⟩ := by apply Complex.ext <;> simp
  refine ⟨(hasDerivAt_pow 2 (2 + I)).congr_deriv (by norm_num; ring), ?_, ?_, fun s => ⟨by ring, by simp, ?_⟩⟩
  · rw [e]; refine lt_of_lt_of_le (by norm_num : (1 : ℝ) < 4) ((le_abs_self _).trans (Complex.abs_re_le_norm ⟨4, 2⟩))
  · rw [e]; exact lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr (by norm_num)) fun h => by have := (Complex.arg_eq_zero_iff.mp h.symm).2; norm_num at this
  · rw [Complex.inner]; simp; ring
/-- pomozno -/
theorem inn (a b : ℂ) : inner ℝ a b = a.re * b.re + a.im * b.im := by rw [Complex.inner]; simp; ring
/-- Krivulji u = konst. in v = konst. (γ in δ) se v točki z, kjer je f'(z) ≠ 0, sekata pravokotno: smerna vektorja sta pravokotna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#pravokotni-krivulji
besedilo: »Če je $f' \ne 0$, se zato pravokotno sekajo tudi krivulje $u(x, y) = c$ in $v(x, y) = d$ v ravnini $z$.« -/
theorem pravokotni_krivulji (f : ℂ → ℂ) (c z : ℂ) (h : HasDerivAt f c z) (hc : c ≠ 0) (γ δ : ℝ → ℂ) (a b : ℂ) (h1 : γ 0 = z) (h2 : δ 0 = z)
    (d1 : HasDerivAt γ a 0) (d2 : HasDerivAt δ b 0) (p q : ℝ) (k1 : ∀ᶠ t in 𝓝 0, (f (γ t)).re = p) (k2 : ∀ᶠ t in 𝓝 0, (f (δ t)).im = q) : inner ℝ a b = 0 := by
  subst h1; have e1 := HasFDerivAt.comp_hasDerivAt (0 : ℝ) (h.hasFDerivAt.restrictScalars ℝ) d1; have e2 := HasFDerivAt.comp_hasDerivAt (0 : ℝ) ((h2 ▸ h).hasFDerivAt.restrictScalars ℝ) d2
  have r1 := ((Complex.reCLM.hasFDerivAt).comp_hasDerivAt (0 : ℝ) e1).unique ((hasDerivAt_const (0 : ℝ) p).congr_of_eventuallyEq k1); have r2 := ((Complex.imCLM.hasFDerivAt).comp_hasDerivAt (0 : ℝ) e2).unique ((hasDerivAt_const (0 : ℝ) q).congr_of_eventuallyEq k2); simp at r1 r2; rw [inn]
  have n : c.re ^ 2 + c.im ^ 2 ≠ 0 := fun h0 => hc (Complex.normSq_eq_zero.mp (by rw [Complex.normSq_apply]; linarith))
  refine (mul_eq_zero.mp (?_ : (c.re ^ 2 + c.im ^ 2) * _ = 0)).resolve_left n
  linear_combination (c.re * b.re - c.im * b.im) * r1 + (c.im * a.re + c.re * a.im) * r2
/-- Izpolnljivost: f = z, premici skozi točko 0.
pomozno -/
theorem pravokotni_krivulji_izpolnljivo : inner ℝ I (1 : ℂ) = 0 :=
  pravokotni_krivulji (fun z => z) 1 0 (hasDerivAt_id' 0) one_ne_zero (fun t => t * I) (fun t => t) I 1 (by simp) (by simp)
    (by simpa using (Complex.ofRealCLM.hasDerivAt (x := 0)).mul_const I) (Complex.ofRealCLM.hasDerivAt (x := 0)) 0 0 (by simp) (by simp)
/-- Presečišče krivulj x² − y² = c in 2xy = d v prvem kvadrantu je kvadratni koren števila c + di; za c = 3, d = 4 je to 2 + i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#presecisce
besedilo: »Presečišče je hkrati kvadratni koren števila $c + di$ iz prvega kvadranta. Pri $c = 3$, $d = 4$ je to $2 + i$.« -/
theorem presecisce : (∀ x y c d : ℝ, (x ^ 2 - y ^ 2 = c ∧ 2 * x * y = d) ↔ (⟨x, y⟩ : ℂ) ^ 2 = c + d * I) ∧ (∀ c d : ℝ, 0 < d → ∃! z : ℂ, 0 < z.re ∧ 0 < z.im ∧ z ^ 2 = c + d * I) ∧ ∀ z : ℂ, (0 < z.re ∧ 0 < z.im ∧ z ^ 2 = 3 + 4 * I) ↔ z = 2 + I := by
  have u : ∀ z w : ℂ, 0 < z.re → 0 < w.re → z ^ 2 = w ^ 2 → z = w := fun z w hz hw h => by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h | h
    · exact h
    · have := congrArg Complex.re h; rw [Complex.neg_re] at this; linarith
  have a : ∀ x y c d : ℝ, (x ^ 2 - y ^ 2 = c ∧ 2 * x * y = d) ↔ (⟨x, y⟩ : ℂ) ^ 2 = c + d * I := fun x y c d => by
    rw [Complex.ext_iff, ← (kv x y).1, ← (kv x y).2]; simp [Ref, Imf]
  refine ⟨a, fun c d hd => ?_, fun z => ⟨fun h => u _ _ h.1 (by simp) (h.2.2.trans kvadrat_2i.1.symm), fun h => by subst h; exact ⟨by simp, by simp, kvadrat_2i.1⟩⟩⟩
  have s : 0 ≤ c ^ 2 + d ^ 2 := by positivity
  have s2 := Real.sq_sqrt s; have s3 : |c| < √(c ^ 2 + d ^ 2) := by rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (sq_nonneg _) (by nlinarith)
  have s4 := (abs_lt.mp s3).1; have p : 0 < (c + √(c ^ 2 + d ^ 2)) / 2 := by linarith
  have q := Real.sqrt_pos.mpr p; have q2 := Real.sq_sqrt p.le; obtain ⟨r, hr⟩ : ∃ r, r = √((c + √(c ^ 2 + d ^ 2)) / 2) := ⟨_, rfl⟩; rw [← hr] at q q2
  refine ⟨⟨r, d / (2 * r)⟩, ⟨q, by positivity, (a _ _ _ _).mp ⟨?_, by field_simp⟩⟩, fun w hw => u _ _ hw.1 q (hw.2.2.trans ((a _ _ _ _).mp ⟨?_, by field_simp⟩).symm)⟩ <;>
  · field_simp
    have : √(c ^ 2 + d ^ 2) = 2 * r ^ 2 - c := by linarith
    rw [this] at s2; linarith
example := presecisce.2.1 3 4 (by norm_num)
/-- Zasuk in razteg v točki i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#zasuk-i
besedilo: »(Odvod je $2i$, zato za $90^\circ$; dolžino podvoji.)« -/
theorem zasuk_i : HasDerivAt (fun z : ℂ => z ^ 2) (2 * I) I ∧ (2 * I).arg = Real.pi / 2 ∧ 90 * (Real.pi / 180) = Real.pi / 2 ∧ ∀ h : ℂ, ‖2 * I * h‖ = 2 * ‖h‖ := ⟨by simpa using hasDerivAt_pow 2 I, by simpa using Complex.arg_real_mul I two_pos, by ring, fun h => by simp⟩
/-- Laplaceova enačba za realni in imaginarni del holomorfne funkcije: parcialni odvodi parcialnih odvodov se seštejejo v 0.
besedilo-kratko: enačba je cela vrstica
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#laplaceova-enacba
besedilo: »$$u_{xx} + u_{yy} = 0.$$« -/
theorem laplaceova_enacba (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) (x y : ℝ) (h : (⟨x, y⟩ : ℂ) ∈ D) :
    deriv (fun s => deriv (fun t => Ref f t y) s) x + deriv (fun s => deriv (fun t => Ref f x t) s) y = 0 ∧ deriv (fun s => deriv (fun t => Imf f t y) s) x + deriv (fun s => deriv (fun t => Imf f x t) s) y = 0 := by
  have k : ∀ u, Harm u D → deriv (fun s => deriv (fun t => u t y) s) x + deriv (fun s => deriv (fun t => u x t) s) y = 0 := by
    rintro u ⟨ux, uy, uxx, uxy, uyx, uyy, k⟩
    obtain ⟨_, ⟨a, _, _, b⟩, _, e⟩ := k x y h; obtain ⟨m1, m2⟩ := ceM hD h; rw [(HasDerivAt.congr_of_eventuallyEq a (m1.mono fun t ht => (k t y ht).1.1.deriv)).deriv, (HasDerivAt.congr_of_eventuallyEq b (m2.mono fun t ht => (k x t ht).1.2.deriv)).deriv, e]
  exact ⟨k _ (holH hD hf).1, k _ (holH hD hf).2⟩
example := laplaceova_enacba (fun z => z ^ 2) univ isOpen_univ (by fun_prop) 2 1 trivial
/-- Izrek o harmoničnosti.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#harmonicna-dela
besedilo: »**Izrek.** Realni in imaginarni del holomorfne funkcije sta harmonični funkciji.« -/
theorem harmonicna_dela (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) : Harm (Ref f) D ∧ Harm (Imf f) D := holH hD hf
example := harmonicna_dela (fun z => z ^ 2) univ isOpen_univ (by fun_prop)
/-- Odvajanje Cauchy-Riemannovih enačb; mešana odvoda v sta enaka.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#mesani-odvodi
besedilo: »$$u_{xx} = v_{yx}, \qquad u_{yy} = -v_{xy}.$$« -/
theorem mesani_odvodi (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) (x y : ℝ) (h : (⟨x, y⟩ : ℂ) ∈ D) :
    deriv (fun s => deriv (fun t => Ref f t y) s) x = deriv (fun s => deriv (fun t => Imf f s t) y) x ∧ deriv (fun s => deriv (fun t => Ref f x t) s) y = -deriv (fun s => deriv (fun t => Imf f t s) x) y ∧
    deriv (fun s => deriv (fun t => Imf f s t) y) x = deriv (fun s => deriv (fun t => Imf f t s) x) y := by
  obtain ⟨m1, m2⟩ := ceM hD h; have d : ∀ x y, (⟨x, y⟩ : ℂ) ∈ D → HasDerivAt f (deriv f ⟨x, y⟩) ⟨x, y⟩ := fun x y h => ((hf _ h).differentiableAt (hD.mem_nhds h)).hasDerivAt
  have e1 : (fun s => deriv (fun t => Ref f t y) s) =ᶠ[𝓝 x] fun s => deriv (fun t => Imf f s t) y := m1.mono fun t ht => by
    simp only; rw [(potr (d t y ht)).1.1.deriv, (potr (d t y ht)).2.2.deriv]
  have e2 : (fun s => deriv (fun t => Ref f x t) s) =ᶠ[𝓝 y] fun s => -deriv (fun t => Imf f t s) x := m2.mono fun t ht => by
    simp only; rw [(potr (d x t ht)).1.2.deriv, (potr (d x t ht)).2.1.deriv]
  have r2 : deriv (fun s => deriv (fun t => Ref f x t) s) y = -deriv (fun s => deriv (fun t => Imf f t s) x) y := by rw [e2.deriv_eq, deriv.fun_neg]
  refine ⟨e1.deriv_eq, r2, ?_⟩
  have := (laplaceova_enacba f D hD hf x y h).1; rw [← e1.deriv_eq]; linarith
example := mesani_odvodi (fun z => z ^ 2) univ isOpen_univ (by fun_prop) 2 1 trivial
/-- Funkcija x² + y² ni realni del nobene holomorfne funkcije.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#ni-harmonicna
besedilo: »(Ne, vsota drugih odvodov je $4$.)« -/
theorem ni_harmonicna : (∀ x y, DX (fun x y => x ^ 2 + y ^ 2) (2 * x) x y ∧ DX (fun x _ => 2 * x) 2 x y ∧ DY (fun x y => x ^ 2 + y ^ 2) (2 * y) x y ∧ DY (fun _ y => 2 * y) 2 x y) ∧
    (2 + 2 : ℝ) = 4 ∧ ∀ (D : Set ℂ) (f : ℂ → ℂ), IsOpen D → D.Nonempty → DifferentiableOn ℂ f D → ¬ Ref f = fun x y => x ^ 2 + y ^ 2 := by
  have d : ∀ x y, DX (fun x y => x ^ 2 + y ^ 2) (2 * x) x y ∧ DX (fun x _ => 2 * x) 2 x y ∧ DY (fun x y => x ^ 2 + y ^ 2) (2 * y) x y ∧ DY (fun _ y => 2 * y) 2 x y := by
    intro x y; refine ⟨?_, ?_, ?_, ?_⟩ <;> odv
  refine ⟨d, by norm_num, fun D f hD ⟨z, hz⟩ hf h => ?_⟩
  have := vsota0 (p := fun x _ => 2 * x) (q := fun _ y => 2 * y) (pp := fun _ _ => 2) (qq := fun _ _ => 2) hD (h ▸ (holH hD hf).1) (fun x y => ⟨(d x y).1, (d x y).2.2.1⟩)
    (fun x y => ⟨(d x y).2.1, (d x y).2.2.2⟩) z.re z.im hz
  norm_num at this
example := ni_harmonicna.2.2 univ (fun z => z ^ 2) isOpen_univ univ_nonempty (by fun_prop)

/-! ## Razlaga 6–8: elementarne funkcije -/
/-- Eksponentna funkcija v kompleksnem.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#eksponentna
besedilo: »$$e^z = e^x(\cos y + i \sin y).$$« -/
theorem eksponentna (x y : ℝ) : Complex.exp ⟨x, y⟩ = Real.exp x * (Real.cos y + I * Real.sin y) := by rw [Complex.mk_eq_add_mul_I, Complex.exp_add_mul_I]; push_cast; ring
/-- pomozno -/
theorem ek (x y : ℝ) : Ref Complex.exp x y = Real.exp x * Real.cos y ∧ Imf Complex.exp x y = Real.exp x * Real.sin y := by rw [Ref, Imf, Complex.exp_re, Complex.exp_im]; exact ⟨rfl, rfl⟩
/-- Cauchy-Riemannovi enačbi, odvod in adicijski izrek za eksponentno funkcijo.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#eksponentna-cr
besedilo: »Tu je $u = e^x \cos y$ in $v = e^x \sin y$. Enačbi veljata povsod: $u_x = e^x \cos y = v_y$ in $u_y = -e^x \sin y = -v_x$. Zato je $e^z$ cela in $(e^z)' = u_x + i v_x = e^z$. Velja še $e^{z + w} = e^z e^w$.« -/
theorem eksponentna_cr : (∀ x y, Ref Complex.exp x y = Real.exp x * Real.cos y ∧ Imf Complex.exp x y = Real.exp x * Real.sin y) ∧ (∀ x y, DX (Ref Complex.exp) (Real.exp x * Real.cos y) x y ∧ DY (Imf Complex.exp) (Real.exp x * Real.cos y) x y ∧ DY (Ref Complex.exp) (-Real.exp x * Real.sin y) x y ∧
      DX (Imf Complex.exp) (Real.exp x * Real.sin y) x y) ∧ Differentiable ℂ Complex.exp ∧ (∀ z, HasDerivAt Complex.exp (Complex.exp z) z) ∧
    (∀ x y : ℝ, (Real.exp x * Real.cos y : ℝ) + I * (Real.exp x * Real.sin y : ℝ) = Complex.exp ⟨x, y⟩) ∧ ∀ z w, Complex.exp (z + w) = Complex.exp z * Complex.exp w := by
  refine ⟨ek, fun x y => ?_, Complex.differentiable_exp, Complex.hasDerivAt_exp, fun x y => by rw [eksponentna]; push_cast; ring, Complex.exp_add⟩
  rw [show Ref Complex.exp = fun x y => Real.exp x * Real.cos y from funext₂ fun x y => (ek x y).1, show Imf Complex.exp = fun x y => Real.exp x * Real.sin y from funext₂ fun x y => (ek x y).2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> odv
/-- Absolutna vrednost, brez ničel, perioda 2πi.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#eksponentna-perioda
besedilo: »Iz definicije preberemo $|e^z| = e^x$, torej $e^z$ nima ničel. Kot $y$ se ponovi na $2\pi$, zato ima $e^z$ periodo $2\pi i$.« -/
theorem eksponentna_perioda : (∀ x y : ℝ, ‖Complex.exp ⟨x, y⟩‖ = Real.exp x) ∧ (∀ z, Complex.exp z ≠ 0) ∧ (∀ x y : ℝ, Complex.exp ⟨x, y + 2 * Real.pi⟩ = Complex.exp ⟨x, y⟩) ∧ Function.Periodic Complex.exp (2 * Real.pi * I) :=
  ⟨fun x y => Complex.norm_exp _, Complex.exp_ne_zero, fun x y => by rw [eksponentna, eksponentna, Real.cos_add_two_pi, Real.sin_add_two_pi], Complex.exp_periodic⟩
/-- Eulerjeva formuli za kosinus in sinus.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#euler
besedilo: »$$\cos z = \frac{e^{iz} + e^{-iz}}{2}, \qquad \sin z = \frac{e^{iz} - e^{-iz}}{2i}.$$« -/
theorem euler (z : ℂ) : Complex.cos z = (Complex.exp (I * z) + Complex.exp (-(I * z))) / 2 ∧ Complex.sin z = (Complex.exp (I * z) - Complex.exp (-(I * z))) / (2 * I) := by
  have h1 := Complex.cos_add_sin_I z; have h2 := Complex.cos_sub_sin_I z; rw [neg_mul] at h2; rw [mul_comm I z, ← h1, ← h2]; refine ⟨by ring, ?_⟩
  field_simp; ring
/-- Odvoda sinusa in kosinusa ter osnovna zveza.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#sinus-kosinus
besedilo: »Funkciji sta celi, $(\sin z)' = \cos z$, $(\cos z)' = -\sin z$ in $\sin^2 z + \cos^2 z = 1$« -/
theorem sinus_kosinus : Differentiable ℂ Complex.sin ∧ Differentiable ℂ Complex.cos ∧ (∀ z, HasDerivAt Complex.sin (Complex.cos z) z) ∧ (∀ z, HasDerivAt Complex.cos (-Complex.sin z) z) ∧ ∀ z, Complex.sin z ^ 2 + Complex.cos z ^ 2 = 1 :=
  ⟨Complex.differentiable_sin, Complex.differentiable_cos, Complex.hasDerivAt_sin, Complex.hasDerivAt_cos, Complex.sin_sq_add_cos_sq⟩
/-- Razstavljen sinus.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#razstavljen-sinus
besedilo: »$$\sin(x + iy) = \sin x \cosh y + i \cos x \sinh y.$$« -/
theorem razstavljen_sinus (x y : ℝ) : Complex.sin (x + I * y) = Real.sin x * Real.cosh y + I * Real.cos x * Real.sinh y := by rw [mul_comm I, Complex.sin_add_mul_I]; push_cast; ring
/-- pomozno -/
theorem cosI (y : ℝ) : Complex.cos (I * y) = Real.cosh y := by rw [mul_comm, Complex.cos_mul_I, Complex.ofReal_cosh]
/-- pomozno -/
theorem coshN (M : ℝ) : ∃ Y, ∀ y ≥ Y, M < Real.cosh y := ⟨|M| * 2, fun y hy => by
  have h1 := Real.add_one_le_exp y; have h2 := Real.exp_pos (-y); have := le_abs_self M; have := abs_nonneg M; rw [Real.cosh_eq]; linarith⟩
/-- Kosinus na imaginarni osi.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kosinus-imaginarno
besedilo: »Dobimo $\cos(iy) = \frac{e^{-y} + e^{y}}{2} = \cosh y$, kar raste prek vseh meja. Kvadrata kompleksnih števil nista nujno nenegativna, zato vsota $1$ ne omeji posameznega člena: $\sin^2(iy) = -\sinh^2 y$.« -/
theorem kosinus_imaginarno : (∀ y : ℝ, Complex.cos (I * y) = (Real.exp (-y) + Real.exp y) / 2 ∧ (Real.exp (-y) + Real.exp y) / 2 = Real.cosh y) ∧ (∀ M : ℝ, ∃ Y, ∀ y ≥ Y, M < Real.cosh y) ∧
    (∃ z : ℂ, ¬ 0 ≤ (z ^ 2).re) ∧ (∃ z : ℂ, Complex.sin z ^ 2 + Complex.cos z ^ 2 = 1 ∧ 1 < ‖Complex.cos z‖) ∧ ∀ y : ℝ, Complex.sin (I * y) ^ 2 = -(Real.sinh y ^ 2 : ℝ) := by
  have e : ∀ y : ℝ, (Real.exp (-y) + Real.exp y) / 2 = Real.cosh y := fun y => by rw [Real.cosh_eq, add_comm]
  refine ⟨fun y => ⟨by rw [cosI, ← e]; push_cast; ring, e y⟩, coshN, ⟨I, by simp [Complex.I_sq]⟩, ⟨I * (2 : ℝ), Complex.sin_sq_add_cos_sq _, ?_⟩, fun y => ?_⟩
  · rw [cosI, Complex.norm_real, Real.norm_of_nonneg (Real.cosh_pos _).le]; exact Real.one_lt_cosh.mpr two_ne_zero
  · rw [mul_comm, Complex.sin_mul_I, mul_pow, Complex.I_sq]; push_cast; ring
/-- V realnem je kosinus omejen z 1, v kompleksnem ne.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#realni-kosinus
besedilo: »V realnem je $|\cos x| \le 1$« -/
theorem realni_kosinus : (∀ x : ℝ, |Real.cos x| ≤ 1) ∧ ¬ ∀ z : ℂ, ‖Complex.cos z‖ ≤ 1 := by
  refine ⟨Real.abs_cos_le_one, fun h => ?_⟩
  obtain ⟨z, _, hz⟩ := kosinus_imaginarno.2.2.2.1; exact absurd (h z) (not_le.mpr hz)
/-- pomozno -/
theorem lnv {w z : ℂ} (hz : z ≠ 0) : Complex.exp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (z.arg + 2 * k * Real.pi) := by
  conv_lhs => rw [← Complex.exp_log hz]
  rw [Complex.exp_eq_exp_iff_exists_int]; refine exists_congr fun k => ?_
  rw [show Complex.log z = Real.log ‖z‖ + z.arg * I from rfl]; constructor <;> intro h <;> rw [h] <;> ring
/-- Absolutna vrednost eksponentne funkcije in obstoj logaritma.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#logaritem-absolutna
besedilo: »Iz $|e^w| = e^{\operatorname{Re} w}$ sledi« -/
theorem logaritem_absolutna (w z : ℂ) (h : Complex.exp w = z) : ‖Complex.exp w‖ = Real.exp w.re ∧ w.re = Real.log ‖z‖ := by
  refine ⟨Complex.norm_exp w, ?_⟩
  rw [← h, Complex.norm_exp, Real.log_exp]
example := logaritem_absolutna 0 1 Complex.exp_zero
/-- Vse rešitve enačbe e^w = z za z ≠ 0.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#logaritem
besedilo: »\ln z = \ln|z| + i(\arg z + 2k\pi)« -/
theorem logaritem (z w : ℂ) (hz : z ≠ 0) : Complex.exp w = z ↔ ∃ k : ℤ, w = Real.log ‖z‖ + I * (z.arg + 2 * k * Real.pi) := lnv hz
example := logaritem I 1 Complex.I_ne_zero
/-- Logaritmov je neskončno; glavna vrednost, njeno območje, odvod in skok čez negativni poltrak.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#glavna-vrednost
besedilo: »Rešitev je neskončno mnogo. **Glavna vrednost** $\operatorname{Ln} z$ vzame argument $\operatorname{Arg} z \in (-\pi, \pi]$. Holomorfna je na ravnini brez poltraka $(-\infty, 0]$, tam je $(\operatorname{Ln} z)' = \frac1z$. Čez poltrak argument skoči za $2\pi$.« -/
theorem glavna_vrednost : (∀ z : ℂ, z ≠ 0 → {w | Complex.exp w = z}.Infinite) ∧ (∀ z : ℂ, z.arg ∈ Ioc (-Real.pi) Real.pi ∧ Complex.log z = Real.log ‖z‖ + I * z.arg) ∧ (∀ z : ℂ, ¬ (z.re ≤ 0 ∧ z.im = 0) → HasDerivAt Complex.log (1 / z) z) ∧
    ∀ x : ℝ, x < 0 → Tendsto Complex.arg (𝓝[{z | 0 ≤ z.im}] (x : ℂ)) (𝓝 Real.pi) ∧ Tendsto Complex.arg (𝓝[{z | z.im < 0}] (x : ℂ)) (𝓝 (-Real.pi)) ∧ Real.pi - -Real.pi = 2 * Real.pi := by
  refine ⟨fun z hz => ?_, fun z => ⟨Complex.arg_mem_Ioc z, by rw [mul_comm]; rfl⟩, fun z hz => ?_, fun x hx => ⟨?_, ?_, by ring⟩⟩
  · refine Set.infinite_of_injective_forall_mem (f := fun k : ℤ => (Real.log ‖z‖ + I * (z.arg + 2 * k * Real.pi) : ℂ)) (fun a b h => ?_) fun k => (lnv hz).mpr ⟨k, rfl⟩
    have := Real.pi_ne_zero; have h := congrArg Complex.im h; simp at h
    tauto
  · rw [one_div]
    refine Complex.hasDerivAt_log ?_
    rw [Complex.mem_slitPlane_iff]
    by_contra h
    rw [not_or, not_lt, not_not] at h; exact hz h
  · exact Complex.tendsto_arg_nhdsWithin_im_nonneg_of_re_neg_of_im_zero (by simpa using hx) (by simp)
  · exact Complex.tendsto_arg_nhdsWithin_im_neg_of_re_neg_of_im_zero (by simpa using hx) (by simp)
example := glavna_vrednost.1 1 one_ne_zero
example := glavna_vrednost.2.2.1 1 (by simp)
example := glavna_vrednost.2.2.2 (-1) (by norm_num)
/-- Splošna potenca: vrednosti e^{a·w} za vse logaritme w števila z; glavna je z Ln; pri celem a je vrednost ena sama, pri a = 1/2 ne.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#splosna-potenca
besedilo: »Splošna potenca je za $z \ne 0$ določena kot $z^a = e^{a \ln z}$ in ima lahko več vrednosti. Glavno dobimo z $\operatorname{Ln}$. Pri celem $a$ je vrednost ena sama.« -/
theorem splosna_potenca (z : ℂ) (hz : z ≠ 0) : (∀ a : ℂ, z ^ a = Complex.exp (a * Complex.log z)) ∧ (∀ (n : ℤ) (w : ℂ), Complex.exp w = z → Complex.exp (n * w) = z ^ n) ∧ ∃ w₁ w₂ : ℂ, Complex.exp w₁ = z ∧ Complex.exp w₂ = z ∧ Complex.exp (1 / 2 * w₁) ≠ Complex.exp (1 / 2 * w₂) := by
  refine ⟨fun a => by rw [Complex.cpow_def_of_ne_zero hz, mul_comm], fun n w h => by rw [Complex.exp_int_mul, h], ⟨Complex.log z, Complex.log z + 2 * Real.pi * I, Complex.exp_log hz, by rw [Complex.exp_periodic, Complex.exp_log hz], fun h => ?_⟩⟩
  rw [show 1 / 2 * (Complex.log z + 2 * Real.pi * I) = 1 / 2 * Complex.log z + Real.pi * I by ring, Complex.exp_add, Complex.exp_pi_mul_I] at h
  have := Complex.exp_ne_zero (1 / 2 * Complex.log z)
  apply this; linear_combination h / 2
example := splosna_potenca I Complex.I_ne_zero
/-- Vrstica tabele: 1/z.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#tabela-obratna
besedilo: »| $\frac1z$ | $\mathbb{C} \setminus \{0\}$ | brez $z = 0$ |« -/
theorem tabela_obratna (z : ℂ) (hz : z ≠ 0) : HasDerivAt (fun z : ℂ => 1 / z) (-1 / z ^ 2) z ∧ ¬ ∃ g : ℂ → ℂ, (∀ w ≠ 0, g w = 1 / w) ∧ DifferentiableAt ℂ g 0 := by
  refine ⟨by simpa [one_div, neg_div] using hasDerivAt_inv hz, fun ⟨g, h1, h2⟩ => ?_⟩
  have t : Tendsto (fun w : ℂ => w * g w) (𝓝[≠] 0) (𝓝 (0 * g 0)) := (continuousAt_id.mul h2.continuousAt).tendsto.mono_left nhdsWithin_le_nhds
  have e : (fun w : ℂ => w * g w) =ᶠ[𝓝[≠] 0] fun _ => 1 := eventually_mem_nhdsWithin.mono fun w hw => by simp only; rw [h1 w hw]; exact mul_one_div_cancel hw
  have := tendsto_nhds_unique (t.congr' e) tendsto_const_nhds; norm_num at this
example := tabela_obratna 1 one_ne_zero
/-- Vrstica tabele: sinus in kosinus sta celi in neomejeni.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#tabela-sinus
besedilo: »| $\sin z$, $\cos z$ | $\mathbb{C}$ | nista omejeni |« -/
theorem tabela_sinus : Differentiable ℂ Complex.sin ∧ Differentiable ℂ Complex.cos ∧ (∀ M : ℝ, ∃ z, M < ‖Complex.sin z‖) ∧ ∀ M : ℝ, ∃ z, M < ‖Complex.cos z‖ := by
  have c : ∀ M : ℝ, ∃ z, M < ‖Complex.cos z‖ := fun M => by
    obtain ⟨Y, h⟩ := coshN M; exact ⟨I * Y, by rw [cosI, Complex.norm_real]; exact (h Y le_rfl).trans_le (le_abs_self _)⟩
  refine ⟨Complex.differentiable_sin, Complex.differentiable_cos, fun M => ?_, c⟩
  obtain ⟨z, h⟩ := c M; exact ⟨Real.pi / 2 - z, by rwa [Complex.sin_pi_div_two_sub]⟩
/-- Glavna vrednost logaritma števila −1.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#ln-minus-ena
besedilo: »($i\pi$, saj je $|-1| = 1$ in $\operatorname{Arg}(-1) = \pi$.)« -/
theorem ln_minus_ena : Complex.log (-1) = I * Real.pi ∧ ‖(-1 : ℂ)‖ = 1 ∧ (-1 : ℂ).arg = Real.pi := ⟨by rw [Complex.log_neg_one, mul_comm], by simp, Complex.arg_neg_one⟩

/-! ## Rešeni primeri -/
/-- pomozno -/
theorem intY {v w p : ℝ → ℝ → ℝ} (hw : ∀ x y, DY w (p x y) x y) : (∀ x y, DY v (p x y) x y) ↔ ∃ g : ℝ → ℝ, ∀ x y, v x y = w x y + g x := by
  refine ⟨fun h => ⟨fun x => v x 0 - w x 0, fun x y => ?_⟩, fun ⟨g, h⟩ x y => ?_⟩
  · have d : ∀ t, HasDerivAt (fun t => v x t - w x t) 0 t := fun t => ((h x t).sub (hw x t)).congr_deriv (sub_self _)
    have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) y 0
    linarith
  · have : v = fun x y => w x y + g x := funext₂ h
    rw [this]; exact HasDerivAt.add_const (g x) (hw x y)
/-- pomozno -/
theorem intX {g h : ℝ → ℝ} {p : ℝ → ℝ} (hh : ∀ x, HasDerivAt h (p x) x) : (∀ x, HasDerivAt g (p x) x) ↔ ∃ C : ℝ, ∀ x, g x = h x + C := by
  refine ⟨fun k => ⟨g 0 - h 0, fun x => ?_⟩, fun ⟨C, k⟩ x => ?_⟩
  · have d : ∀ t, HasDerivAt (fun t => g t - h t) 0 t := fun t => ((k t).sub (hh t)).congr_deriv (sub_self _)
    have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) x 0
    linarith
  · have : g = fun x => h x + C := funext k
    rw [this]; exact HasDerivAt.add_const C (hh x)
/-- Kompleksna hitrost: hitrost (vx, vy) je gradient potenciala φ = Re F.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kompleksna-hitrost
besedilo: »$F'(z) = \varphi_x + i\,\psi_x = \varphi_x - i\,\varphi_y = v_x - i\,v_y$« -/
theorem kompleksna_hitrost (F : ℂ → ℂ) (c : ℂ) (x y vx vy ψx : ℝ) (h : HasDerivAt F c ⟨x, y⟩) (h1 : DX (Ref F) vx x y) (h2 : DY (Ref F) vy x y) (h3 : DX (Imf F) ψx x y) :
    c = deriv (fun t => Ref F t y) x + I * deriv (fun t => Imf F t y) x ∧ c = deriv (fun t => Ref F t y) x - I * deriv (fun t => Ref F x t) y ∧ c = vx - I * vy := by
  rw [h1.deriv, h2.deriv, h3.deriv]; have k := smer_x F c x y vx ψx h h1 h3; have e : c = vx - I * vy := by rw [← (potr h).1.1.unique h1, ← (potr h).1.2.unique h2]; apply Complex.ext <;> simp
  exact ⟨k, e, e⟩
example := kompleksna_hitrost (fun z => z ^ 2) _ 2 1 _ _ _ (kvO 2 1) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1)
/-- Kompleksni potencial curka, F(z) = kz². -/
noncomputable def Fc (k : ℝ) (z : ℂ) : ℂ := k * z ^ 2
/-- Potencial in tokovna funkcija curka.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#curek-1
besedilo: »Dela sta $\varphi = k(x^2 - y^2)$ in $\psi = 2kxy$.« -/
theorem curek_1 (k : ℝ) : Ref (Fc k) = (fun x y => k * (x ^ 2 - y ^ 2)) ∧ Imf (Fc k) = fun x y => 2 * k * x * y := by
  constructor <;> funext x y
  · rw [← (kv x y).1]; simp [Ref, Fc]
  · rw [show 2 * k * x * y = k * (2 * x * y) by ring, ← (kv x y).2]; simp [Imf, Fc]
/-- Cauchy-Riemannovi enačbi za curek.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#curek-2
besedilo: »Cauchy-Riemannovi enačbi: $\varphi_x = 2kx = \psi_y$ in $\varphi_y = -2ky = -\psi_x$. Odvodi so zvezni, zato je $F$ cela.« -/
theorem curek_2 (k x y : ℝ) : (DX (Ref (Fc k)) (2 * k * x) x y ∧ DY (Imf (Fc k)) (2 * k * x) x y) ∧ (DY (Ref (Fc k)) (-2 * k * y) x y ∧ DX (Imf (Fc k)) (2 * k * y) x y ∧ -2 * k * y = -(2 * k * y)) ∧ Differentiable ℂ (Fc k) := by
  rw [(curek_1 k).1, (curek_1 k).2]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, by ring⟩, by unfold Fc; fun_prop⟩ <;> odv
/-- pomozno -/
theorem Fd (k : ℝ) (z : ℂ) : HasDerivAt (Fc k) (2 * k * z) z := ((hasDerivAt_pow 2 z).const_mul (k : ℂ)).congr_deriv (by push_cast; ring)
/-- Odvod v dani točki.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#curek-3
besedilo: »Odvod je $F'(z) = 2kz$. V dani točki: $2 \cdot 15 \cdot 0{,}02 = 0{,}6$ in $2 \cdot 15 \cdot 0{,}01 = 0{,}3$, torej $F' = (0{,}6 + 0{,}3i)\,\mathrm{m/s}$.« -/
theorem curek_3 : (∀ (k : ℝ) z, HasDerivAt (Fc k) (2 * k * z) z) ∧ (2 * 15 * 0.02 : ℝ) = 0.6 ∧ (2 * 15 * 0.01 : ℝ) = 0.3 ∧ HasDerivAt (Fc 15) (0.6 + 0.3 * I) (0.02 + 0.01 * I) := ⟨Fd, by norm_num, by norm_num, (Fd 15 _).congr_deriv (by push_cast; ring)⟩
/-- Komponenti hitrosti iz F' = 0,6 + 0,3i = vx − i vy; to sta tudi parcialna odvoda potenciala.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#curek-4
besedilo: »Ker je $F' = v_x - i\,v_y$, je $v_x = 0{,}6\,\mathrm{m/s}$ in $v_y = -0{,}3\,\mathrm{m/s}$.« -/
theorem curek_4 : (∀ vx vy : ℝ, (0.6 + 0.3 * I : ℂ) = vx - I * vy ↔ vx = 0.6 ∧ vy = -0.3) ∧ DX (Ref (Fc 15)) 0.6 0.02 0.01 ∧ DY (Ref (Fc 15)) (-0.3) 0.02 0.01 := by
  refine ⟨fun vx vy => ?_, ?_, ?_⟩
  · rw [show (0.6 + 0.3 * I : ℂ) = ⟨0.6, 0.3⟩ by rw [Complex.mk_eq_add_mul_I]; push_cast; ring, Complex.ext_iff]
    simp; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · convert (curek_2 15 0.02 0.01).1.1 using 1; norm_num
  · convert (curek_2 15 0.02 0.01).2.1.1 using 1; norm_num
/-- Velikost hitrosti.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#curek-5
besedilo: »Velikost: $|\vec v| = |F'| = \sqrt{0{,}6^2 + 0{,}3^2} \approx 0{,}67\,\mathrm{m/s}$.« -/
theorem curek_5 : ‖(0.6 + 0.3 * I : ℂ)‖ = √(0.6 ^ 2 + 0.3 ^ 2) ∧ |√(0.6 ^ 2 + 0.3 ^ 2) - 0.67| < 0.005 := by
  constructor
  · rw [show (0.6 + 0.3 * I : ℂ) = ⟨0.6, 0.3⟩ by rw [Complex.mk_eq_add_mul_I]; push_cast; ring, Complex.norm_eq_sqrt_sq_add_sq]
  · have a : 0.669 < √(0.6 ^ 2 + 0.3 ^ 2) := Real.lt_sqrt_of_sq_lt (by norm_num)
    have b : √(0.6 ^ 2 + 0.3 ^ 2) < 0.671 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
    rw [abs_lt]; constructor <;> linarith
/-- Temperatura v plošči. -/
def Tp (x y : ℝ) : ℝ := 40 + 3 * x ^ 2 - 3 * y ^ 2 + 4 * x * y
/-- pomozno -/
theorem Tpo (x y : ℝ) : DX Tp (6 * x + 4 * y) x y ∧ DY Tp (4 * x - 6 * y) x y := by unfold Tp; constructor <;> odv
/-- Zveze med temperaturo T in konjugiranko S; velikost gradienta je |f'(z)|, zato je q = λ|f'(z)|.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-zveze
besedilo: »$S_y = T_x$, $\quad S_x = -T_y$, $\quad q = \lambda\,|\nabla T| = \lambda\,|f'(z)|$« -/
theorem plosca_zveze (f : ℂ → ℂ) (c : ℂ) (x y Tx Ty Sx Sy l : ℝ) (h : HasDerivAt f c ⟨x, y⟩) (h1 : DX (Ref f) Tx x y) (h2 : DY (Ref f) Ty x y) (h3 : DX (Imf f) Sx x y) (h4 : DY (Imf f) Sy x y) :
    Sy = Tx ∧ Sx = -Ty ∧ l * √(Tx ^ 2 + Ty ^ 2) = l * ‖c‖ := by
  have k := crn h h1 h2 h3 h4; refine ⟨k.2.2.1.symm.trans k.1, by rw [← k.2.2.2, k.2.1, neg_neg], ?_⟩
  rw [Complex.norm_eq_sqrt_sq_add_sq, ← k.1, ← k.2.2.2, neg_sq]
example := plosca_zveze (fun z => z ^ 2) _ 2 1 _ _ _ _ 50 (kvO 2 1) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1) ((potr (kvO 2 1)).2.2)
/-- Harmoničnost temperature.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-1
besedilo: »Preverimo harmoničnost: $T_{xx} + T_{yy} = 6 - 6 = 0$.« -/
theorem plosca_1 : (∀ x y, DX (fun x y => 6 * x + 4 * y) 6 x y ∧ DY (fun x y => 4 * x - 6 * y) (-6) x y) ∧ (6 + -6 : ℝ) = 6 - 6 ∧ (6 - 6 : ℝ) = 0 ∧ Harm Tp univ := by
  have d : ∀ x y, DX (fun x y => 6 * x + 4 * y) 6 x y ∧ DY (fun x y => 6 * x + 4 * y) 4 x y ∧ DX (fun x y => 4 * x - 6 * y) 4 x y ∧ DY (fun x y => 4 * x - 6 * y) (-6) x y := by
    intro x y; refine ⟨?_, ?_, ?_, ?_⟩ <;> odv
  exact ⟨fun x y => ⟨(d x y).1, (d x y).2.2.2⟩, by norm_num, by norm_num, jeH Tpo d continuous_const continuous_const continuous_const continuous_const fun _ _ => by norm_num⟩
/-- Integriranje po y: »konstanta« je funkcija g(x).
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-2
besedilo: »Iz $S_y = T_x = 6x + 4y$ z integriranjem po $y$ dobimo $S = 6xy + 2y^2 + g(x)$. »Konstanta« je lahko odvisna od $x$.« -/
theorem plosca_2 (S : ℝ → ℝ → ℝ) : (∀ x y, DX Tp (6 * x + 4 * y) x y) ∧ ((∀ x y, DY S (6 * x + 4 * y) x y) ↔ ∃ g : ℝ → ℝ, ∀ x y, S x y = 6 * x * y + 2 * y ^ 2 + g x) := ⟨fun x y => (Tpo x y).1, intY (w := fun x y => 6 * x * y + 2 * y ^ 2) fun x y => by odv⟩
/-- Druga enačba določi g do konstante.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-3
besedilo: »Druga enačba: $S_x = 6y + g'(x)$ mora biti $-T_y = 6y - 4x$. Torej je $g'(x) = -4x$ in $g(x) = -2x^2 + C$.« -/
theorem plosca_3 (g : ℝ → ℝ) : (∀ x y g', HasDerivAt g g' x → DX (fun x y => 6 * x * y + 2 * y ^ 2 + g x) (6 * y + g') x y) ∧ (∀ x y, DY Tp (-(6 * y - 4 * x)) x y) ∧
    ((∀ x y, DX (fun x y => 6 * x * y + 2 * y ^ 2 + g x) (6 * y - 4 * x) x y) ↔ ∀ x, HasDerivAt g (-4 * x) x) ∧ ((∀ x, HasDerivAt g (-4 * x) x) ↔ ∃ C : ℝ, ∀ x, g x = -2 * x ^ 2 + C) := by
  have p : ∀ x y, DX (fun x y => 6 * x * y + 2 * y ^ 2) (6 * y) x y := fun x y => by odv
  refine ⟨fun x y g' h => HasDerivAt.add (p x y) h, fun x y => ?_, ⟨fun h x => ?_, fun h x y => ?_⟩, intX fun x => by odv⟩
  · convert (Tpo x y).2 using 1; ring
  · have := (h x 0).sub (p x 0)
    refine (this.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
    simp
  · exact (HasDerivAt.add (p x y) (h x)).congr_deriv (by ring)
example := (plosca_3 fun x => -2 * x ^ 2).1 1 1 (-4 * 1) (by odv)
/-- Konjugiranka temperature. -/
def Sp (x y : ℝ) : ℝ := 6 * x * y + 2 * y ^ 2 - 2 * x ^ 2
/-- Izbrana konjugiranka izpolni obe enačbi; vse druge se razlikujejo za konstanto.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-4
besedilo: »Izberemo $C = 0$: $S = 6xy + 2y^2 - 2x^2$.« -/
theorem plosca_4 (S : ℝ → ℝ → ℝ) : (∀ x y, DY S (6 * x + 4 * y) x y ∧ DX S (6 * y - 4 * x) x y) ↔ ∃ C : ℝ, ∀ x y, S x y = 6 * x * y + 2 * y ^ 2 - 2 * x ^ 2 + C := by
  constructor
  · intro h
    obtain ⟨g, hg⟩ := (plosca_2 S).2.mp fun x y => (h x y).1
    obtain ⟨C, hC⟩ := (plosca_3 g).2.2.2.mp ((plosca_3 g).2.2.1.mp fun x y => by have := (h x y).2; rwa [show S = _ from funext₂ hg] at this)
    exact ⟨C, fun x y => by rw [hg, hC]; ring⟩
  · rintro ⟨C, h⟩ x y
    rw [show S = _ from funext₂ h]
    constructor <;> odv
/-- Holomorfna funkcija f = T + iS. -/
noncomputable def fp (z : ℂ) : ℂ := 40 + (3 - 2 * I) * z ^ 2
/-- pomozno -/
theorem fpv (x y : ℝ) : fp ⟨x, y⟩ = ⟨Tp x y, Sp x y⟩ := by
  have := (kvadrat x y).2; rw [fp, this.1, this.2, Complex.mk_eq_add_mul_I, Tp, Sp]; push_cast; linear_combination (-4 * x * y : ℂ) * Complex.I_sq
/-- Zapis z z: na realni osi in povsod.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-5
besedilo: »Zapišemo z $z$. Na realni osi ($y = 0$) je $f = 40 + 3x^2 - 2ix^2$, zato poskusimo $f(z) = 40 + (3 - 2i)z^2$. Razčlenitev potrdi oba dela.« -/
theorem plosca_5 : (∀ x : ℝ, (Tp x 0 : ℂ) + I * Sp x 0 = 40 + 3 * x ^ 2 - 2 * I * x ^ 2) ∧ (∀ z, fp z = 40 + (3 - 2 * I) * z ^ 2) ∧ Ref fp = Tp ∧ Imf fp = Sp := ⟨fun x => by rw [Tp, Sp]; push_cast; ring, fun _ => rfl, funext₂ fun x y => by rw [Ref, fpv], funext₂ fun x y => by rw [Imf, fpv]⟩
/-- pomozno -/
theorem fpd (z : ℂ) : HasDerivAt fp (2 * (3 - 2 * I) * z) z := (((hasDerivAt_pow 2 z).const_mul (3 - 2 * I)).const_add 40).congr_deriv (by push_cast; ring)
/-- Odvod v točki 1 + i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-6
besedilo: »Odvod: $f'(z) = 2(3 - 2i)z$. V točki $z = 1 + i$ je $f' = 10 + 2i$.« -/
theorem plosca_6 : (∀ z, HasDerivAt fp (2 * (3 - 2 * I) * z) z) ∧ 2 * (3 - 2 * I) * (1 + I) = 10 + 2 * I := ⟨fpd, by linear_combination -4 * Complex.I_sq⟩
/-- pomozno -/
theorem s104 : 10.198 < √104 ∧ √104 < 10.1981 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
/-- Velikost gradienta: v kelvinih na decimeter in na meter (1 m = 10 dm).
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-7
besedilo: »Velikost gradienta: $|f'| = \sqrt{10^2 + 2^2} = \sqrt{104} \approx 10{,}2$ kelvina na decimeter, to je $102\,\mathrm{K/m}$.« -/
theorem plosca_7 : ‖10 + 2 * I‖ = √(10 ^ 2 + 2 ^ 2) ∧ √(10 ^ 2 + 2 ^ 2) = √104 ∧ |√104 - 10.2| < 0.05 ∧ |10 * √104 - 102| < 0.5 := by
  refine ⟨?_, by norm_num, ?_, ?_⟩
  · rw [show (10 + 2 * I : ℂ) = ⟨10, 2⟩ by rw [Complex.mk_eq_add_mul_I]; push_cast; ring, Complex.norm_eq_sqrt_sq_add_sq]
  all_goals have := s104; rw [abs_lt]; constructor <;> linarith
/-- Gostota toka z zaokroženim gradientom in razlika do nezaokrožene vrednosti.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-8
besedilo: »Gostota toka: $q = 50 \cdot 102 = 5100\,\mathrm{W/m^2}$.« -/
theorem plosca_8 : (50 * 102 : ℝ) = 5100 ∧ |50 * (10 * √104) - 5100| < 1.1 := by
  have := s104; refine ⟨by norm_num, ?_⟩; rw [abs_lt]; constructor <;> linarith
/-- Gostota toka v točki (1, 1) v kW/m² in smer toka: −∇T = (−10, 2) je tangentna na nivojnico S.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#plosca-9
besedilo: »Odgovor: črte toplotnega toka so krivulje $6xy + 2y^2 - 2x^2 = \text{konst.}$, gostota toka v $(1, 1)$ je približno $5{,}1\,\mathrm{kW/m^2}$. Teče v smeri $-\nabla T = (-10, 2)$, proti hladnejšemu.« -/
theorem plosca_9 : (∀ x y C : ℝ, Sp x y = C ↔ 6 * x * y + 2 * y ^ 2 - 2 * x ^ 2 = C) ∧ |50 * (10 * √104) / 1000 - 5.1| < 0.05 ∧ (DX Tp (-(-10)) 1 1 ∧ DY Tp (-2) 1 1) ∧
    (∀ x y, DX Sp (6 * y - 4 * x) x y ∧ DY Sp (6 * x + 4 * y) x y ∧ -(6 * x + 4 * y) * (6 * y - 4 * x) + -(4 * x - 6 * y) * (6 * x + 4 * y) = 0) ∧ (10 * -10 + -2 * 2 : ℝ) < 0 := by
  have := s104; refine ⟨fun _ _ _ => Iff.rfl, by rw [abs_lt]; constructor <;> linarith, ⟨?_, ?_⟩, fun x y => ⟨?_, ?_, by ring⟩, by norm_num⟩
  · convert (Tpo 1 1).1 using 1; norm_num
  · convert (Tpo 1 1).2 using 1; norm_num
  all_goals unfold Sp; odv
/-- Nastavek za potencial. -/
noncomputable def up (a b x y : ℝ) : ℝ := Real.exp (a * x) * Real.cos (3 * y) + x ^ 3 + b * x * y ^ 2
/-- pomozno -/
theorem upo (a b x y : ℝ) : DX (up a b) (a * Real.exp (a * x) * Real.cos (3 * y) + 3 * x ^ 2 + b * y ^ 2) x y ∧ DY (up a b) (-3 * Real.exp (a * x) * Real.sin (3 * y) + 2 * b * x * y) x y := by unfold up; constructor <;> odv
/-- pomozno -/
theorem upo2 (a b x y : ℝ) : DX (fun x y => a * Real.exp (a * x) * Real.cos (3 * y) + 3 * x ^ 2 + b * y ^ 2) (a ^ 2 * Real.exp (a * x) * Real.cos (3 * y) + 6 * x) x y ∧
    DY (fun x y => a * Real.exp (a * x) * Real.cos (3 * y) + 3 * x ^ 2 + b * y ^ 2) (-3 * a * Real.exp (a * x) * Real.sin (3 * y) + 2 * b * y) x y ∧ DX (fun x y => -3 * Real.exp (a * x) * Real.sin (3 * y) + 2 * b * x * y) (-3 * a * Real.exp (a * x) * Real.sin (3 * y) + 2 * b * y) x y ∧
    DY (fun x y => -3 * Real.exp (a * x) * Real.sin (3 * y) + 2 * b * x * y) (-9 * Real.exp (a * x) * Real.cos (3 * y) + 2 * b * x) x y := by refine ⟨?_, ?_, ?_, ?_⟩ <;> odv
/-- Zveze za harmonično konjugiranko in vse vrednosti logaritma.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-zveze
besedilo: »$u_{xx} + u_{yy} = 0$, $\quad v_y = u_x$, $\quad v_x = -u_y$, $\quad \ln w = \ln|w| + i(\arg w + 2k\pi)$« -/
theorem potencial_zveze (f : ℂ → ℂ) (hf : Differentiable ℂ f) (x y : ℝ) (w z : ℂ) (hw : w ≠ 0) :
    deriv (fun s => deriv (fun t => Ref f t y) s) x + deriv (fun s => deriv (fun t => Ref f x t) s) y = 0 ∧ deriv (fun t => Imf f x t) y = deriv (fun t => Ref f t y) x ∧
    deriv (fun t => Imf f t y) x = -deriv (fun t => Ref f x t) y ∧ (Complex.exp z = w ↔ ∃ k : ℤ, z = Real.log ‖w‖ + I * (w.arg + 2 * k * Real.pi)) := by
  have k := potr (hf ⟨x, y⟩).hasDerivAt; exact ⟨(laplaceova_enacba f univ isOpen_univ hf.differentiableOn x y trivial).1, k.2.2.deriv.trans k.1.1.deriv.symm, by rw [k.2.1.deriv, k.1.2.deriv, neg_neg], lnv hw⟩
example := potencial_zveze (fun z => z ^ 2) (by fun_prop) 2 1 I 1 Complex.I_ne_zero
/-- Vsota drugih odvodov nastavka.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-1
besedilo: »Izračunamo $u_{xx} + u_{yy} = (a^2 - 9)\,e^{ax}\cos 3y + (6 + 2b)\,x$.« -/
theorem potencial_1 (a b x y : ℝ) : deriv (fun s => deriv (fun t => up a b t y) s) x + deriv (fun s => deriv (fun t => up a b x t) s) y =
    (a ^ 2 - 9) * Real.exp (a * x) * Real.cos (3 * y) + (6 + 2 * b) * x := by
  rw [show (fun s => deriv (fun t => up a b t y) s) = _ from funext fun s => (upo a b s y).1.deriv, show (fun s => deriv (fun t => up a b x t) s) = _ from funext fun s => (upo a b x s).2.deriv, (upo2 a b x y).1.deriv, (upo2 a b x y).2.2.2.deriv]; ring
/-- pomozno -/
theorem pab (a b : ℝ) : (∀ x y : ℝ, (a ^ 2 - 9) * Real.exp (a * x) * Real.cos (3 * y) + (6 + 2 * b) * x = 0) ↔ a ^ 2 = 9 ∧ 6 + 2 * b = 0 := by
  refine ⟨fun h => ⟨?_, ?_⟩, fun ⟨h1, h2⟩ x y => by rw [h1, h2]; ring⟩
  · have := h 0 0; simp at this; linarith
  · have := h 1 (Real.pi / 6)
    rw [show 3 * (Real.pi / 6) = Real.pi / 2 by ring, Real.cos_pi_div_two] at this; linarith
/-- Določitev a in b iz harmoničnosti.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-2
besedilo: »Vsota je povsod enaka $0$ natanko tedaj, ko je $a^2 = 9$ in $6 + 2b = 0$. Zaradi $a > 0$ je $a = 3$, poleg tega je $b = -3$.« -/
theorem potencial_2 (a b : ℝ) : ((∀ x y : ℝ, (a ^ 2 - 9) * Real.exp (a * x) * Real.cos (3 * y) + (6 + 2 * b) * x = 0) ↔ a ^ 2 = 9 ∧ 6 + 2 * b = 0) ∧ (0 < a → ((a ^ 2 = 9 ∧ 6 + 2 * b = 0) ↔ a = 3 ∧ b = -3) ∧ (Harm (up a b) univ ↔ a = 3 ∧ b = -3)) := by
  refine ⟨pab a b, fun ha => ?_⟩
  have e : (a ^ 2 = 9 ∧ 6 + 2 * b = 0) ↔ a = 3 ∧ b = -3 :=
    ⟨fun h => ⟨by nlinarith [h.1], by linarith [h.2]⟩, fun h => by rw [h.1, h.2]; norm_num⟩
  refine ⟨e, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [← e, ← pab]
    intro x y; have := vsota0 isOpen_univ h (upo a b) (fun x y => ⟨(upo2 a b x y).1, (upo2 a b x y).2.2.2⟩) x y trivial
    linarith
  · refine jeH (upo a b) (upo2 a b) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) fun x y => ?_
    have := (pab a b).mpr (e.mpr h) x y; linarith
example := (potencial_2 3 (-3)).2 (by norm_num)
/-- Integriranje po y v primeru potenciala.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-3
besedilo: »$v_y = u_x = 3e^{3x}\cos 3y + 3x^2 - 3y^2$, zato je $v = e^{3x}\sin 3y + 3x^2 y - y^3 + g(x)$.« -/
theorem potencial_3 (v : ℝ → ℝ → ℝ) : (∀ x y, DX (up 3 (-3)) (3 * Real.exp (3 * x) * Real.cos (3 * y) + 3 * x ^ 2 - 3 * y ^ 2) x y) ∧
    ((∀ x y, DY v (3 * Real.exp (3 * x) * Real.cos (3 * y) + 3 * x ^ 2 - 3 * y ^ 2) x y) ↔ ∃ g : ℝ → ℝ, ∀ x y, v x y = Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3 + g x) := by
  refine ⟨fun x y => ?_, intY (w := fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3) fun x y => by odv⟩
  convert (upo 3 (-3) x y).1 using 1; ring
/-- pomozno -/
theorem vpx (x y : ℝ) : DX (fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3) (3 * Real.exp (3 * x) * Real.sin (3 * y) + 6 * x * y) x y := by odv
/-- Druga enačba: g je konstanta.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-4
besedilo: »$v_x = 3e^{3x}\sin 3y + 6xy + g'(x)$, hkrati je $-u_y = 3e^{3x}\sin 3y + 6xy$. Zato je $g' = 0$ in $g = C$.« -/
theorem potencial_4 (g : ℝ → ℝ) : (∀ x y g', HasDerivAt g g' x → DX (fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3 + g x) (3 * Real.exp (3 * x) * Real.sin (3 * y) + 6 * x * y + g') x y) ∧ (∀ x y, DY (up 3 (-3)) (-(3 * Real.exp (3 * x) * Real.sin (3 * y) + 6 * x * y)) x y) ∧
    ((∀ x y, DX (fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3 + g x) (3 * Real.exp (3 * x) * Real.sin (3 * y) + 6 * x * y) x y) ↔ ∀ x, HasDerivAt g 0 x) ∧ ((∀ x, HasDerivAt g 0 x) ↔ ∃ C : ℝ, ∀ x, g x = C) := by
  refine ⟨fun x y g' h => HasDerivAt.add (vpx x y) h, fun x y => ?_, ⟨fun h x => ?_, fun h x y => ?_⟩, ?_⟩
  · convert (upo 3 (-3) x y).2 using 1; ring
  · refine (((h x 0).sub (vpx x 0)).congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
    simp
  · exact (HasDerivAt.add (vpx x y) (h x)).congr_deriv (by ring)
  · simpa using intX (g := g) (h := fun _ => 0) (p := fun _ => 0) fun x => hasDerivAt_const x 0
example := (potencial_4 fun _ => 1).1 1 1 0 (hasDerivAt_const _ _)
/-- pomozno -/
theorem e3 (x y : ℝ) : Complex.exp (3 * ⟨x, y⟩) = Real.exp (3 * x) * (Real.cos (3 * y) + I * Real.sin (3 * y)) := by rw [← eksponentna]; congr 1; apply Complex.ext <;> simp
/-- pomozno -/
theorem k3 (x y : ℝ) : (⟨x, y⟩ : ℂ) ^ 3 = x ^ 3 - 3 * x * y ^ 2 + I * (3 * x ^ 2 * y - y ^ 3) := by rw [Complex.mk_eq_add_mul_I]; linear_combination (3 * x * y ^ 2 + y ^ 3 * I : ℂ) * Complex.I_sq
/-- Iz delov sestavljena funkcija.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-5
besedilo: »Sestavimo: $e^{3x}(\cos 3y + i \sin 3y) = e^{3z}$ in $x^3 - 3xy^2 + i(3x^2y - y^3) = z^3$. Torej je $f(z) = e^{3z} + z^3 + iC$.« -/
theorem potencial_5 (C : ℝ) : (∀ x y : ℝ, (Real.exp (3 * x) * (Real.cos (3 * y) + I * Real.sin (3 * y)) : ℂ) = Complex.exp (3 * ⟨x, y⟩)) ∧ (∀ x y : ℝ, (x ^ 3 - 3 * x * y ^ 2 + I * (3 * x ^ 2 * y - y ^ 3) : ℂ) = ⟨x, y⟩ ^ 3) ∧
    par (up 3 (-3)) (fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3 + C) = fun z => Complex.exp (3 * z) + z ^ 3 + I * C := by
  refine ⟨fun x y => (e3 x y).symm, fun x y => (k3 x y).symm, funext fun z => ?_⟩
  rw [← Complex.eta z, e3, k3, par, up, Complex.mk_eq_add_mul_I]; push_cast; ring
/-- Edina cela funkcija z realnim delom u in f(0) = 1 + 2i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-6
besedilo: »Pogoj $f(0) = 1 + iC = 1 + 2i$ da $C = 2$ in $f(z) = e^{3z} + z^3 + 2i$.« -/
theorem potencial_6 : (∀ C : ℝ, Complex.exp (3 * 0) + 0 ^ 3 + I * C = 1 + I * C ∧ (1 + I * C = 1 + 2 * I ↔ C = 2)) ∧ ∀ f : ℂ → ℂ, (Differentiable ℂ f ∧ Ref f = up 3 (-3) ∧ f 0 = 1 + 2 * I) ↔ f = fun z => Complex.exp (3 * z) + z ^ 3 + 2 * I := by
  have c : ∀ C : ℝ, Complex.exp (3 * 0) + 0 ^ 3 + I * C = 1 + I * C ∧ (1 + I * C = 1 + 2 * I ↔ C = 2) := fun C => by
    refine ⟨by simp, ⟨fun h => ?_, fun h => by rw [h]; push_cast; ring⟩⟩
    have := congrArg Complex.im h; simpa using this
  refine ⟨c, fun f => ⟨fun ⟨h1, h2, h3⟩ => ?_, fun h => ?_⟩⟩
  · have k := fun x y => potr (h1 ⟨x, y⟩).hasDerivAt
    obtain ⟨g, hg⟩ := (potencial_3 (Imf f)).2.mp fun x y => by
      have := (k x y).2.2
      rwa [(k x y).1.1.unique (h2 ▸ (potencial_3 (Imf f)).1 x y)] at this
    obtain ⟨C, hC⟩ := (potencial_4 g).2.2.2.mp ((potencial_4 g).2.2.1.mp fun x y => by
      have a := (k x y).2.1; have b := (k x y).1.2.unique (h2 ▸ (potencial_4 g).2.1 x y)
      rwa [neg_inj.mp b, show Imf f = _ from funext₂ hg] at a)
    have e : f = fun z => Complex.exp (3 * z) + z ^ 3 + I * C := by
      rw [← (potencial_5 C).2.2]
      funext z
      refine Complex.ext (congrFun₂ h2 z.re z.im) ?_
      have := hg z.re z.im; rw [hC] at this; exact this
    have := (c C).2.mp ((c C).1.symm.trans ((congrFun e 0).symm.trans h3)); rw [e, this]; funext z; push_cast; ring
  · subst h
    refine ⟨by fun_prop, ?_, by simp⟩
    have e : (fun z => Complex.exp (3 * z) + z ^ 3 + 2 * I) = par (up 3 (-3)) (fun x y => Real.exp (3 * x) * Real.sin (3 * y) + 3 * x ^ 2 * y - y ^ 3 + 2) := by
      rw [(potencial_5 2).2.2]; funext z; push_cast; ring
    rw [e]; rfl
example := (potencial_6.2 fun z => Complex.exp (3 * z) + z ^ 3 + 2 * I).2 rfl
/-- Poenostavljena enačba.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-7
besedilo: »Enačba se poenostavi v $e^{3z} = -8$« -/
theorem potencial_7 (z : ℂ) : Complex.exp (3 * z) + z ^ 3 + 2 * I - z ^ 3 = -8 + 2 * I ↔ Complex.exp (3 * z) = -8 := ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
/-- pomozno -/
theorem l8 : Real.log 8 = 3 * Real.log 2 := by rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]; norm_num
/-- pomozno -/
theorem m8 (w : ℂ) : Complex.exp w = -8 ↔ ∃ k : ℤ, w = Real.log 8 + I * (Real.pi + 2 * k * Real.pi) := by
  have a : (-8 : ℂ).arg = Real.pi := by simpa using Complex.arg_ofReal_of_neg (show (-8 : ℝ) < 0 by norm_num)
  rw [lnv (by norm_num), a, norm_neg]; simp
/-- Vse rešitve enačbe e^{3z} = −8, tri v pasu in nobena realna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#potencial-resitve
besedilo: »$3z = \ln 8 + i(\pi + 2k\pi)$. Ker je $\ln 8 = 3 \ln 2$, je $z = \ln 2 + \frac{(2k+1)\pi}{3}\,i$, $k \in \mathbb{Z}$. V pasu so tri: imaginarni deli so $\frac{\pi}{3}$, $\pi$ in $\frac{5\pi}{3}$. Realna enačba $e^{3x} = -8$ rešitve nima.« -/
theorem potencial_resitve : (∀ z : ℂ, Complex.exp (3 * z) = -8 ↔ ∃ k : ℤ, 3 * z = Real.log 8 + I * (Real.pi + 2 * k * Real.pi)) ∧ Real.log 8 = 3 * Real.log 2 ∧ (∀ z : ℂ, Complex.exp (3 * z) = -8 ↔ ∃ k : ℤ, z = Real.log 2 + (2 * k + 1) * Real.pi / 3 * I) ∧
    (∀ z : ℂ, (Complex.exp (3 * z) = -8 ∧ 0 ≤ z.im ∧ z.im < 2 * Real.pi) ↔ z = ⟨Real.log 2, Real.pi / 3⟩ ∨ z = ⟨Real.log 2, Real.pi⟩ ∨ z = ⟨Real.log 2, 5 * Real.pi / 3⟩) ∧
    ((⟨Real.log 2, Real.pi / 3⟩ : ℂ) ≠ ⟨Real.log 2, Real.pi⟩ ∧ (⟨Real.log 2, Real.pi / 3⟩ : ℂ) ≠ ⟨Real.log 2, 5 * Real.pi / 3⟩ ∧ (⟨Real.log 2, Real.pi⟩ : ℂ) ≠ ⟨Real.log 2, 5 * Real.pi / 3⟩) ∧ ¬ ∃ x : ℝ, Real.exp (3 * x) = -8 := by
  have p := Real.pi_pos; have s : ∀ z : ℂ, Complex.exp (3 * z) = -8 ↔ ∃ k : ℤ, z = Real.log 2 + (2 * k + 1) * Real.pi / 3 * I := fun z => by
    rw [m8]; refine exists_congr fun k => ?_
    rw [l8]; push_cast; exact ⟨fun h => by linear_combination h / 3, fun h => by linear_combination 3 * h⟩
  have im : ∀ k : ℤ, (Real.log 2 + (2 * k + 1) * Real.pi / 3 * I : ℂ) = ⟨Real.log 2, (2 * k + 1) * Real.pi / 3⟩ := fun k => by
    rw [Complex.mk_eq_add_mul_I]; push_cast; ring
  refine ⟨fun z => m8 _, l8, s, fun z => ⟨fun ⟨h, h1, h2⟩ => ?_, fun h => ?_⟩, ⟨?_, ?_, ?_⟩, fun ⟨x, h⟩ => ?_⟩
  · obtain ⟨k, rfl⟩ := (s z).mp h
    rw [im] at h1 h2 ⊢; simp only at h1 h2; have k1 : (-1 : ℤ) < k := by
      have : (0 : ℝ) < 2 * k + 1 + 1 := by by_contra hh; nlinarith
      have : (-1 : ℝ) < k := by linarith
      exact_mod_cast this
    have k2 : k < 3 := by
      have : (2 * k + 1 : ℝ) < 6 := by by_contra hh; nlinarith
      have : (k : ℝ) < 3 := by linarith
      exact_mod_cast this
    have : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases this with rfl | rfl | rfl
    · left; congr 1; push_cast; ring
    · right; left; congr 1; push_cast; ring
    · right; right; congr 1; push_cast; ring
  · rcases h with rfl | rfl | rfl
    · exact ⟨(s _).mpr ⟨0, by rw [im]; congr 1; push_cast; ring⟩, by positivity, by simp only; linarith⟩
    · exact ⟨(s _).mpr ⟨1, by rw [im]; congr 1; push_cast; ring⟩, by positivity, by simp only; linarith⟩
    · exact ⟨(s _).mpr ⟨2, by rw [im]; congr 1; push_cast; ring⟩, by positivity, by simp only; linarith⟩
  · intro h; have := congrArg Complex.im h; simp only at this; linarith
  · intro h; have := congrArg Complex.im h; simp only at this; linarith
  · intro h; have := congrArg Complex.im h; simp only at this; linarith
  · have := Real.exp_pos (3 * x); linarith

/-! ## Pogoste napake in Povzetek -/
/-- V točki 0 enačbi za |z|² veljata, v nobeni okolici točke 0 pa povsod.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#napaka-okolica
besedilo: »Pri $|z|^2$ veljata v $0$, a okoli ničle ne.« -/
theorem napaka_okolica : (2 * (0 : ℂ).re = 0 ∧ 2 * (0 : ℂ).im = 0) ∧ ¬ ∀ᶠ z : ℂ in 𝓝 0, 2 * z.re = 0 ∧ 2 * z.im = 0 := by refine ⟨by simp, fun h => absolutna_kvadrat.2.2.2.2 0 (h.mono fun z hz => (absK z).1.mpr hz)⟩
/-- Preskus na z²: u_y = −2y in v_x = 2y, zato enačba brez minusa ne velja, čeprav je funkcija cela.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#izgubljen-minus
besedilo: »$u_y = -2y$ in $v_x = 2y$« -/
theorem izgubljen_minus : (∀ x y, DY (Ref fun z => z ^ 2) (-2 * y) x y ∧ DX (Imf fun z => z ^ 2) (2 * y) x y) ∧ (∀ y : ℝ, -2 * y = 2 * y ↔ y = 0) ∧ Differentiable ℂ fun z : ℂ => z ^ 2 := by
  refine ⟨fun x y => ?_, fun y => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, by fun_prop⟩
  rw [deli_kvadrata.1, deli_kvadrata.2]; constructor <;> odv
/-- Tri realne navade so v kompleksnem napačne.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#realne-navade
besedilo: »Trditve $|\cos z| \le 1$, »$e^z = -8$ nima rešitve« in »logaritem je en sam« so v $\mathbb{C}$ napačne.« -/
theorem realne_navade : (¬ ∀ z : ℂ, ‖Complex.cos z‖ ≤ 1) ∧ (¬ ¬ ∃ z : ℂ, Complex.exp z = -8) ∧ ∀ z : ℂ, z ≠ 0 → ¬ ∃! w, Complex.exp w = z := ⟨realni_kosinus.2, not_not.mpr ⟨_, (m8 _).mpr ⟨0, rfl⟩⟩, fun z hz ⟨w, _, h⟩ => glavna_vrednost.1 z hz ((Set.finite_singleton w).subset fun a ha => h a ha)⟩
example := realne_navade.2.2 1 one_ne_zero
/-- Zadostnost pri zveznih parcialnih odvodih: enačbi sta tedaj enakovredni odvedljivosti.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#povzetek-zadostni
besedilo: »Če so parcialni odvodi še zvezni, enačbi za odvedljivost **zadoščata** in $f' = u_x + i v_x$.« -/
theorem povzetek_zadostni (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ) (hu : ZP (Ref f) ux uy x y) (hv : ZP (Imf f) vx vy x y) :
    (ux x y = vy x y ∧ uy x y = -vx x y) ↔ HasDerivAt f (ux x y + I * vx x y) ⟨x, y⟩ :=
  ⟨fun h => zadostni f ux uy vx vy x y hu hv h.1 h.2, fun h => cauchy_riemann f x y _ _ _ _ h.differentiableAt hu.1.self_of_nhds.1 hu.1.self_of_nhds.2 hv.1.self_of_nhds.1 hv.1.self_of_nhds.2⟩
example := povzetek_zadostni (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2)
/-- Harmoničnost in pravokotnost: gradienta (normali na krivulji u = c, v = d) sta neničelna in pravokotna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#povzetek-harmonicni
besedilo: »Realni in imaginarni del holomorfne funkcije sta **harmonična**; krivulje $u = c$ in $v = d$ se pri $f' \ne 0$ sekajo pravokotno.« -/
theorem povzetek_harmonicni (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) : (Harm (Ref f) D ∧ Harm (Imf f) D) ∧ ∀ x y ux uy vx vy : ℝ, (⟨x, y⟩ : ℂ) ∈ D → deriv f ⟨x, y⟩ ≠ 0 → DX (Ref f) ux x y → DY (Ref f) uy x y → DX (Imf f) vx x y → DY (Imf f) vy x y →
      ux * vx + uy * vy = 0 ∧ 0 < ux ^ 2 + uy ^ 2 ∧ 0 < vx ^ 2 + vy ^ 2 := by
  refine ⟨holH hD hf, fun x y ux uy vx vy m n h1 h2 h3 h4 => ?_⟩
  obtain ⟨a, b, c, d⟩ := crn ((hf _ m).differentiableAt (hD.mem_nhds m)).hasDerivAt h1 h2 h3 h4; have p := Complex.normSq_pos.mpr n; rw [Complex.normSq_apply] at p; rw [← a, ← d, ← b, ← c]; exact ⟨by ring, by nlinarith, by nlinarith⟩
example := (povzetek_harmonicni (fun z => z ^ 2) univ isOpen_univ (by fun_prop)).2 2 1 _ _ _ _ trivial (by rw [((kvO 2 1).deriv)]; simp [Complex.ext_iff])
  ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1) ((potr (kvO 2 1)).2.2)
/-- Povzetek o eksponentni funkciji, sinusu in kosinusu.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#povzetek-eksponentna
besedilo: »**Eksponentna funkcija** ima periodo $2\pi i$ in nima ničel; $\sin z$ in $\cos z$ sta neomejena.« -/
theorem povzetek_eksponentna : Function.Periodic Complex.exp (2 * Real.pi * I) ∧ (∀ z, Complex.exp z ≠ 0) ∧ (∀ M : ℝ, ∃ z, M < ‖Complex.sin z‖) ∧ ∀ M : ℝ, ∃ z, M < ‖Complex.cos z‖ := ⟨Complex.exp_periodic, Complex.exp_ne_zero, tabela_sinus.2.2.1, tabela_sinus.2.2.2⟩

/-! ## Naloga 1: tok okoli valja -/
/-- Kompleksni potencial toka okoli valja. -/
noncomputable def Fv (U R : ℝ) (z : ℂ) : ℂ := U * (z + R ^ 2 / z)
/-- pomozno -/
theorem Fvd (U R : ℝ) {z : ℂ} (hz : z ≠ 0) : HasDerivAt (Fv U R) (U * (1 - R ^ 2 / z ^ 2)) z := by
  have := (((hasDerivAt_id' z).add ((hasDerivAt_inv hz).const_mul (R ^ 2 : ℂ))).const_mul (U : ℂ)); exact this.congr_deriv (by ring)
/-- Potencial je holomorfen zunaj valja.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-1
besedilo: »(a) $F$ je vsota polinoma in funkcije $\frac{UR^2}{z}$, ki je holomorfna za $z \ne 0$. Točka $0$ leži v valju, zato je $F$ zunaj njega holomorfna.« -/
theorem valj_1 (U R : ℝ) (hR : 0 < R) : (∀ z, Fv U R z = U * z + U * R ^ 2 / z) ∧ (∀ z : ℂ, z ≠ 0 → DifferentiableAt ℂ (fun z : ℂ => (U * R ^ 2 / z : ℂ)) z) ∧ (0 : ℂ) ∉ {z : ℂ | R < ‖z‖} ∧ DifferentiableOn ℂ (Fv U R) {z | R < ‖z‖} := by
  refine ⟨fun z => by rw [Fv]; ring, fun z hz => by fun_prop (disch := exact hz), by simpa using hR.le, fun z hz => ?_⟩
  exact (Fvd U R (norm_pos_iff.mp (hR.trans hz))).differentiableAt.differentiableWithinAt
example := valj_1 10 1 one_pos
/-- pomozno -/
theorem pol (r θ : ℝ) : r * Complex.exp (I * θ) = ⟨r * Real.cos θ, r * Real.sin θ⟩ := by rw [mul_comm I, Complex.exp_mul_I, Complex.mk_eq_add_mul_I]; push_cast; ring
/-- Tokovna funkcija v polarnem zapisu.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-2
besedilo: »V polarnem zapisu $z = re^{i\theta}$ je $\frac{1}{z} = \frac1r(\cos\theta - i\sin\theta)$. Imaginarni del je zato $\psi = U\left(r - \frac{R^2}{r}\right)\sin\theta$.« -/
theorem valj_2 (U R r θ : ℝ) (hr : 0 < r) : 1 / (r * Complex.exp (I * θ)) = 1 / r * (Real.cos θ - I * Real.sin θ) ∧ (Fv U R (r * Complex.exp (I * θ))).im = U * (r - R ^ 2 / r) * Real.sin θ := by
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have e : 1 / (r * Complex.exp (I * θ)) = 1 / r * (Real.cos θ - I * Real.sin θ) := by
    rw [one_div, mul_inv, ← Complex.exp_neg, show -(I * θ) = ((-θ : ℝ) : ℂ) * I by push_cast; ring, Complex.exp_mul_I]; push_cast
    rw [Complex.cos_neg, Complex.sin_neg]; ring
  refine ⟨e, ?_⟩
  have : Fv U R (r * Complex.exp (I * θ)) = ⟨U * (r + R ^ 2 / r) * Real.cos θ, U * (r - R ^ 2 / r) * Real.sin θ⟩ := by
    rw [Fv, div_eq_mul_one_div, e, pol, Complex.mk_eq_add_mul_I, Complex.mk_eq_add_mul_I]; push_cast; field_simp; ring
  rw [this]
example := valj_2 10 1 2 0 two_pos
/-- Površina valja je tokovnica: ψ = 0, normalna komponenta hitrosti Re(F'·e^{iθ}) je 0.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-3
besedilo: »Pri $r = R$ je $\psi = 0$ za vsak $\theta$. Tokovna funkcija je na površini konstantna, torej je površina tokovnica in zrak ne teče skoznjo.« -/
theorem valj_3 (U R θ : ℝ) (hR : 0 < R) : (Fv U R (R * Complex.exp (I * θ))).im = 0 ∧ (deriv (Fv U R) (R * Complex.exp (I * θ)) * Complex.exp (I * θ)).re = 0 := by
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have n := Complex.exp_ne_zero (I * θ); constructor
  · rw [(valj_2 U R R θ hR).2]; field_simp; ring
  · rw [(Fvd U R (mul_ne_zero hR' n)).deriv]
    have e : (U * (1 - R ^ 2 / (R * Complex.exp (I * θ)) ^ 2) * Complex.exp (I * θ) : ℂ) = U * (Complex.exp (I * θ) - 1 / (((1 : ℝ) : ℂ) * Complex.exp (I * θ))) := by
      push_cast; field_simp
    rw [e, (valj_2 1 1 1 θ one_pos).1]; have := pol 1 θ; rw [Complex.ofReal_one, one_mul] at this; rw [this, Complex.mk_eq_add_mul_I]; simp
example := valj_3 10 1 0 one_pos
/-- Kompleksna hitrost, splošno in na površini.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-4
besedilo: »(b) $F'(z) = U\left(1 - \frac{R^2}{z^2}\right)$, na površini $F' = U(1 - e^{-2i\theta})$.« -/
theorem valj_4 (U R : ℝ) (hR : 0 < R) : (∀ z : ℂ, z ≠ 0 → HasDerivAt (Fv U R) (U * (1 - R ^ 2 / z ^ 2)) z) ∧ ∀ θ : ℝ, HasDerivAt (Fv U R) (U * (1 - Complex.exp (-2 * I * θ))) (R * Complex.exp (I * θ)) := by
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  refine ⟨fun z hz => Fvd U R hz, fun θ => (Fvd U R (mul_ne_zero hR' (Complex.exp_ne_zero _))).congr_deriv ?_⟩
  rw [show -2 * I * θ = -(I * θ + I * θ) by ring, Complex.exp_neg, Complex.exp_add]
  have n := Complex.exp_ne_zero (I * θ); field_simp
example := (valj_4 10 1 one_pos).1 1 one_ne_zero
/-- pomozno -/
theorem v5 (θ : ℝ) : 1 - Complex.exp (-2 * I * θ) = Complex.exp (-(I * θ)) * (Complex.exp (I * θ) - Complex.exp (-(I * θ))) ∧ Complex.exp (-(I * θ)) * (Complex.exp (I * θ) - Complex.exp (-(I * θ))) = 2 * I * Complex.exp (-(I * θ)) * Real.sin θ := by
  constructor
  · rw [mul_sub, ← Complex.exp_add, ← Complex.exp_add, neg_add_cancel, Complex.exp_zero]; congr 2; ring
  · rw [Complex.ofReal_sin, (euler θ).2]; have := Complex.I_ne_zero; field_simp
/-- pomozno -/
theorem v5n (U θ : ℝ) (hU : 0 ≤ U) : ‖(U * (1 - Complex.exp (-2 * I * θ)) : ℂ)‖ = 2 * U * |Real.sin θ| := by
  rw [(v5 θ).1, (v5 θ).2, norm_mul, norm_mul, norm_mul, norm_mul, Complex.norm_I, show -(I * θ) = ((-θ : ℝ) : ℂ) * I by push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  simp only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hU, Complex.norm_ofNat]; ring
/-- Velikost hitrosti na površini.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-5
besedilo: »Izpostavimo $e^{-i\theta}$: $1 - e^{-2i\theta} = e^{-i\theta}(e^{i\theta} - e^{-i\theta}) = 2i\,e^{-i\theta}\sin\theta$. Zato je $|\vec v| = |F'| = 2U|\sin\theta|$.« -/
theorem valj_5 (U R θ : ℝ) (hU : 0 < U) (hR : 0 < R) : (1 - Complex.exp (-2 * I * θ) = Complex.exp (-(I * θ)) * (Complex.exp (I * θ) - Complex.exp (-(I * θ))) ∧ Complex.exp (-(I * θ)) * (Complex.exp (I * θ) - Complex.exp (-(I * θ))) = 2 * I * Complex.exp (-(I * θ)) * Real.sin θ) ∧
    ‖deriv (Fv U R) (R * Complex.exp (I * θ))‖ = 2 * U * |Real.sin θ| := by
  refine ⟨v5 θ, ?_⟩
  rw [((valj_4 U R hR).2 θ).deriv, v5n U θ hU.le]
example := valj_5 10 1 0 (by norm_num) one_pos
/-- Točki zastoja na površini valja.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-6
besedilo: »Hitrost je $0$ pri $\theta = 0$ in $\theta = \pi$. Točki zastoja sta $z = R$ in $z = -R$.« -/
theorem valj_6 (U R : ℝ) (hU : 0 < U) : (∀ θ ∈ Ico 0 (2 * Real.pi), 2 * U * |Real.sin θ| = 0 ↔ θ = 0 ∨ θ = Real.pi) ∧ ∀ z : ℂ, z ≠ 0 → (deriv (Fv U R) z = 0 ↔ z = R ∨ z = -R) := by
  refine ⟨fun θ hθ => ?_, fun z hz => ?_⟩
  · rw [mul_eq_zero, or_iff_right (by positivity), abs_eq_zero]
    constructor
    · intro h
      obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h; have p := Real.pi_pos; have a : (-1 : ℝ) < n := by by_contra hh; nlinarith [hθ.1]
      have b : (n : ℝ) < 2 := by by_contra hh; nlinarith [hθ.2]
      have a' : -1 < n := by exact_mod_cast a
      have b' : n < 2 := by exact_mod_cast b
      have : n = 0 ∨ n = 1 := by omega
      rcases this with rfl | rfl
      · left; rw [← hn]; simp
      · right; rw [← hn]; simp
    · rintro (rfl | rfl) <;> simp
  · have hU' : (U : ℂ) ≠ 0 := by exact_mod_cast hU.ne'
    rw [(Fvd U R hz).deriv, mul_eq_zero, or_iff_right hU', ← sq_eq_sq_iff_eq_or_eq_neg, sub_eq_zero, eq_comm, div_eq_one_iff_eq (pow_ne_zero 2 hz), eq_comm]
example := (valj_6 10 1 (by norm_num)).1 0 ⟨le_rfl, by positivity⟩
example := (valj_6 10 1 (by norm_num)).2 1 one_ne_zero
/-- Tlak na vrhu valja iz Bernoullijeve enačbe p + ρv²/2 = p∞ + ρU²/2 (zakon je predpostavka).
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-7
besedilo: »(c) Na vrhu je $\theta = \frac{\pi}{2}$ in $|\vec v| = 2 \cdot 10 = 20\,\mathrm{m/s}$. Bernoullijeva enačba (višinsko razliko zanemarimo): $p - p_\infty = \frac{\rho}{2}\left(U^2 - 4U^2\right) = -\frac32 \rho U^2$.« -/
theorem valj_7 (ρ U p p0 : ℝ) (hB : p + ρ / 2 * (2 * U * |Real.sin (Real.pi / 2)|) ^ 2 = p0 + ρ / 2 * U ^ 2) :
    2 * 10 * |Real.sin (Real.pi / 2)| = 2 * 10 ∧ (2 * 10 : ℝ) = 20 ∧ p - p0 = ρ / 2 * (U ^ 2 - 4 * U ^ 2) ∧ ρ / 2 * (U ^ 2 - 4 * U ^ 2) = -(3 / 2) * ρ * U ^ 2 := by
  rw [Real.sin_pi_div_two, abs_one] at hB ⊢; exact ⟨by norm_num, by norm_num, by linear_combination hB, by ring⟩
example := valj_7 1.2 10 (-180) 0 (by rw [Real.sin_pi_div_two, abs_one]; norm_num)
/-- Razlika tlakov s podatki iz besedila.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-8
besedilo: »$p - p_\infty = -1{,}5 \cdot 1{,}2 \cdot 10^2 = -180\,\mathrm{Pa}$. Odgovor: tlak na vrhu je za $180\,\mathrm{Pa}$ nižji.« -/
theorem valj_8 (p p0 : ℝ) (hB : p + 1.2 / 2 * (2 * 10 * |Real.sin (Real.pi / 2)|) ^ 2 = p0 + 1.2 / 2 * 10 ^ 2) :
    p - p0 = -1.5 * 1.2 * 10 ^ 2 ∧ (-1.5 * 1.2 * 10 ^ 2 : ℝ) = -180 ∧ p = p0 - 180 := by
  have h := (valj_7 1.2 10 p p0 hB).2.2.1; refine ⟨by rw [h]; norm_num, by norm_num, by norm_num at h; linarith⟩
example := valj_8 (-180) 0 (by rw [Real.sin_pi_div_two, abs_one]; norm_num)
/-- Koti v stopinjah, pri katerih je hitrost na površini enaka U; tam je po Bernoulliju tlak enak p∞.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#valj-9
besedilo: »(d) $2|\sin\theta| = 1$ da $\theta = 30^\circ, 150^\circ, 210^\circ, 330^\circ$. V teh točkah je tlak v modelu enak $p_\infty$.« -/
theorem valj_9 (U : ℝ) : (∀ x ∈ Ico (0 : ℝ) 360, (2 * |Real.sin (x * (Real.pi / 180))| = 1 ↔ x = 30 ∨ x = 150 ∨ x = 210 ∨ x = 330)) ∧ ∀ θ ρ p p0 : ℝ, 2 * |Real.sin θ| = 1 → 2 * U * |Real.sin θ| = U ∧ (p + ρ / 2 * (2 * U * |Real.sin θ|) ^ 2 = p0 + ρ / 2 * U ^ 2 → p = p0) := by
  refine ⟨fun x hx => ?_, fun θ ρ p p0 h => ?_⟩
  · have p := Real.pi_pos
    have e : 2 * |Real.sin (x * (Real.pi / 180))| = 1 ↔ Real.cos (2 * (x * (Real.pi / 180))) = Real.cos (Real.pi / 3) := by
      rw [Real.cos_pi_div_three, Real.cos_two_mul, Real.cos_sq']; rw [← sq_abs]; have := abs_nonneg (Real.sin (x * (Real.pi / 180))); constructor
      · intro h; nlinarith
      · intro h; nlinarith
    rw [e, eq_comm, Real.cos_eq_cos_iff]; constructor
    · rintro ⟨k, h | h⟩
      · have h : x = 180 * k + 30 := by field_simp at h; linarith
        have a : (-1 : ℝ) < k := by linarith [hx.1]
        have b : (k : ℝ) < 2 := by linarith [hx.2]
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 2 := by exact_mod_cast b
        have : k = 0 ∨ k = 1 := by omega
        rcases this with rfl | rfl <;> norm_num at h <;> simp [h]
      · have h : x = 180 * k - 30 := by field_simp at h; linarith
        have a : (0 : ℝ) < k := by linarith [hx.1]
        have b : (k : ℝ) < 3 := by linarith [hx.2]
        have a' : 0 < k := by exact_mod_cast a
        have b' : k < 3 := by exact_mod_cast b
        have : k = 1 ∨ k = 2 := by omega
        rcases this with rfl | rfl <;> norm_num at h <;> simp [h]
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨0, .inl (by push_cast; ring)⟩
      · exact ⟨1, .inr (by push_cast; ring)⟩
      · exact ⟨1, .inl (by push_cast; ring)⟩
      · exact ⟨2, .inr (by push_cast; ring)⟩
  · have e : 2 * U * |Real.sin θ| = U := by linear_combination U * h
    exact ⟨e, fun hB => by rw [e] at hB; linarith⟩
example := (valj_9 10).1 0 ⟨le_rfl, by norm_num⟩
example := (valj_9 10).2 (Real.pi / 6) 1.2 0 0 (by rw [Real.sin_pi_div_six]; norm_num)

/-! ## Naloga 2 -/
/-- Izrek o potrebnem pogoju, zapisan s parcialnima odvodoma kot `deriv`.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-1
besedilo: »(a) Izrek: če je $f = u + iv$ kompleksno odvedljiva v $z_0$, v $z_0$ obstajajo $u_x, u_y, v_x, v_y$ ter velja $u_x = v_y$, $u_y = -v_x$.« -/
theorem naloga2_1 (f : ℂ → ℂ) (x y : ℝ) (h : DifferentiableAt ℂ f ⟨x, y⟩) :
    (DifferentiableAt ℝ (fun t => Ref f t y) x ∧ DifferentiableAt ℝ (fun t => Ref f x t) y ∧ DifferentiableAt ℝ (fun t => Imf f t y) x ∧ DifferentiableAt ℝ (fun t => Imf f x t) y) ∧
    deriv (fun t => Ref f t y) x = deriv (fun t => Imf f x t) y ∧ deriv (fun t => Ref f x t) y = -deriv (fun t => Imf f t y) x := by
  have k := potr h.hasDerivAt; exact ⟨⟨k.1.1.differentiableAt, k.1.2.differentiableAt, k.2.1.differentiableAt, k.2.2.differentiableAt⟩, k.1.1.deriv.trans k.2.2.deriv.symm, by rw [k.1.2.deriv, k.2.1.deriv]⟩
example := naloga2_1 (fun z => z ^ 2) 2 1 ((kvO 2 1).differentiableAt)
/-- Dokaz po dveh smereh.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-2
besedilo: »Prva da $u_x + iv_x$, druga $\frac1i(u_y + iv_y) = v_y - iu_y$. Primerjava realnih in imaginarnih delov da enačbi.« -/
theorem naloga2_2 (f : ℂ → ℂ) (c : ℂ) (x y ux uy vx vy : ℝ) (h : HasDerivAt f c ⟨x, y⟩) (h1 : DX (Ref f) ux x y) (h2 : DY (Ref f) uy x y) (h3 : DX (Imf f) vx x y) (h4 : DY (Imf f) vy x y) :
    c = ux + I * vx ∧ c = 1 / I * (uy + I * vy) ∧ 1 / I * (uy + I * vy) = vy - I * uy ∧ ((ux + I * vx : ℂ) = vy - I * uy → ux = vy ∧ uy = -vx) := by
  have a := smer_y f c x y uy vy h h2 h4; refine ⟨smer_x f c x y ux vx h h1 h3, a.1, a.2, fun e => ?_⟩
  have := (primerjava ux uy vx vy).mp e; exact ⟨this.1, by rw [this.2, neg_neg]⟩
example := naloga2_2 (fun z => z ^ 2) _ 2 1 _ _ _ _ (kvO 2 1) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1) ((potr (kvO 2 1)).2.2)
example := (naloga2_2 (fun z => z ^ 2) _ 2 1 _ _ _ _ (kvO 2 1) ((potr (kvO 2 1)).1.1) ((potr (kvO 2 1)).1.2) ((potr (kvO 2 1)).2.1) ((potr (kvO 2 1)).2).2).2.2.2 (by apply Complex.ext <;> simp)
/-- pomozno -/
theorem zR : Ref (fun z : ℂ => z * z.re) = (fun x _ => x ^ 2) ∧ Imf (fun z : ℂ => z * z.re) = fun x y => x * y := by
  constructor <;> funext x y <;> simp [Ref, Imf] <;> ring
/-- Realni in imaginarni del funkcije z Re z.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-3
besedilo: »(b) $f = (x + iy)x = x^2 + ixy$, torej $u = x^2$ in $v = xy$.« -/
theorem naloga2_3 : (∀ x y : ℝ, (⟨x, y⟩ : ℂ) * ((⟨x, y⟩ : ℂ).re : ℂ) = (x + I * y) * x ∧ ((x + I * y) * x : ℂ) = x ^ 2 + I * x * y) ∧ Ref (fun z : ℂ => z * z.re) = (fun x _ => x ^ 2) ∧ Imf (fun z : ℂ => z * z.re) = fun x y => x * y := ⟨fun x y => ⟨by rw [(kvadrat x y).1]; simp, by ring⟩, zR⟩
/-- pomozno -/
theorem zRd (x y : ℝ) : (DX (Ref fun z : ℂ => z * z.re) (2 * x) x y ∧ DY (Ref fun z : ℂ => z * z.re) 0 x y) ∧ (DX (Imf fun z : ℂ => z * z.re) y x y ∧ DY (Imf fun z : ℂ => z * z.re) x x y) := by rw [zR.1, zR.2]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> odv
/-- Parcialni odvodi in rešitev enačb.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-4
besedilo: »Odvodi: $u_x = 2x$, $v_y = x$, $u_y = 0$, $v_x = y$. Enačbi $2x = x$ in $0 = -y$ dasta $x = 0$, $y = 0$.« -/
theorem naloga2_4 : (∀ x y, DX (Ref fun z : ℂ => z * z.re) (2 * x) x y ∧ DY (Imf fun z : ℂ => z * z.re) x x y ∧ DY (Ref fun z : ℂ => z * z.re) 0 x y ∧ DX (Imf fun z : ℂ => z * z.re) y x y) ∧ ∀ x y : ℝ, (2 * x = x ∧ 0 = -y) ↔ x = 0 ∧ y = 0 :=
  ⟨fun x y => ⟨(zRd x y).1.1, (zRd x y).2.2, (zRd x y).1.2, (zRd x y).2.1⟩, fun x y => ⟨fun h => ⟨by linarith [h.1], by linarith [h.2]⟩, fun h => by rw [h.1, h.2]; norm_num⟩⟩
/-- pomozno -/
theorem zRi (z : ℂ) : DifferentiableAt ℂ (fun z : ℂ => z * z.re) z ↔ z = 0 := by
  have k := cr (f := fun z : ℂ => z * z.re) (ux := fun x _ => 2 * x) (uy := fun _ _ => 0) (vx := fun _ y => y) (vy := fun x _ => x) (fun x y => (zRd x y).1) (fun x y => (zRd x y).2)
    (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) z
  rw [k.1, naloga2_4.2, Complex.ext_iff]; rfl
/-- Odvedljivost natanko v 0, odvod 0 in neposredna limita.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-5
besedilo: »V $z \ne 0$ potrebni pogoj ne velja, zato $f$ tam ni odvedljiva. V $0$ so parcialni odvodi zvezni in enačbi veljata, zato je odvedljiva, $f'(0) = 0$. Preveri neposredno: $\frac{h \operatorname{Re} h}{h} = \operatorname{Re} h \to 0$.« -/
theorem naloga2_5 : (∀ z : ℂ, z ≠ 0 → ¬ DifferentiableAt ℂ (fun z : ℂ => z * z.re) z) ∧ HasDerivAt (fun z : ℂ => z * z.re) 0 0 ∧ (∀ h : ℂ, h ≠ 0 → h * h.re / h = h.re) ∧ Tendsto (fun h : ℂ => (h.re : ℂ)) (𝓝 0) (𝓝 0) := by
  have e : ∀ h : ℂ, h ≠ 0 → h * h.re / h = h.re := fun h hh => mul_div_cancel_left₀ _ hh
  have t : Tendsto (fun h : ℂ => (h.re : ℂ)) (𝓝 0) (𝓝 0) := by
    have : Continuous fun h : ℂ => (h.re : ℂ) := by fun_prop
    simpa using this.tendsto 0
  refine ⟨fun z hz h => hz ((zRi z).mp h), (odvod_limita _ _ _).mpr ((t.mono_left nhdsWithin_le_nhds).congr' (eventually_mem_nhdsWithin.mono fun h hh => ?_)), e, t⟩
  simp only [zero_add, zero_mul, sub_zero]; exact (e h hh).symm
example := naloga2_5.1 1 one_ne_zero
example := naloga2_5.2.2.1 1 one_ne_zero
/-- Funkcija z Re z ni holomorfna v nobeni točki.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-6
besedilo: »Odvedljiva je samo v eni točki, zato ni holomorfna nikjer.« -/
theorem naloga2_6 : (∃! z : ℂ, DifferentiableAt ℂ (fun z : ℂ => z * z.re) z) ∧ ∀ z, ¬ Hol (fun z : ℂ => z * z.re) z := by
  refine ⟨⟨0, (zRi 0).mpr rfl, fun z hz => (zRi z).mp hz⟩, fun z h => ?_⟩
  have := nik (z := z) (g := fun x _ => x) (a := 1) (h.mono fun w hw => by rw [(zRi w).mp hw]; rfl) (by odv)
  norm_num at this
/-- pomozno -/
theorem re0 {f : ℂ → ℂ} {D : Set ℂ} (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) (h : ∀ z ∈ D, (f z).im = 0) {z : ℂ} (hz : z ∈ D) :
    HasDerivAt f 0 z ∧ DX (Imf f) 0 z.re z.im ∧ DY (Imf f) 0 z.re z.im ∧ DX (Ref f) 0 z.re z.im ∧ DY (Ref f) 0 z.re z.im := by
  have d := ((hf _ hz).differentiableAt (hD.mem_nhds hz)).hasDerivAt; have k := potr (x := z.re) (y := z.im) d; have e : ∀ᶠ w : ℂ in 𝓝 z, Imf f w.re w.im = 0 := Filter.mem_of_superset (hD.mem_nhds hz) fun w hw => h w hw
  have a := nik (g := Imf f) e k.2.1; have b := nikY (g := Imf f) e k.2.2; rw [a, b, neg_zero] at k; refine ⟨d.congr_deriv (Complex.ext b a), k.2.1, k.2.2, k.1.1, k.1.2⟩
/-- Pri realnih vrednostih so vsi parcialni odvodi enaki 0.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-7
besedilo: »(c) Če so vrednosti realne, je $v = 0$ na $D$. Po enačbah je $u_x = v_y = 0$ in $u_y = -v_x = 0$ povsod na $D$.« -/
theorem naloga2_7 (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) (h : ∀ z ∈ D, ∃ r : ℝ, f z = r) :
    (∀ z ∈ D, Imf f z.re z.im = 0) ∧ ∀ z ∈ D, DX (Ref f) 0 z.re z.im ∧ DY (Imf f) 0 z.re z.im ∧ DY (Ref f) 0 z.re z.im ∧ DX (Imf f) (-0) z.re z.im := by
  have h' : ∀ z ∈ D, (f z).im = 0 := fun z hz => by obtain ⟨r, hr⟩ := h z hz; rw [hr, Complex.ofReal_im]
  refine ⟨h', fun z hz => ?_⟩
  have k := re0 hD hf h' hz; exact ⟨k.2.2.2.1, k.2.2.1, k.2.2.2.2, by rw [neg_zero]; exact k.2.1⟩
example := naloga2_7 (fun _ => 1) univ isOpen_univ (by fun_prop) (fun _ _ => ⟨1, by simp⟩)
/-- Realna holomorfna funkcija na povezani odprti množici je konstantna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-8
besedilo: »V povezani odprti množici lahko poljubni točki povežemo z lomljenko iz takih daljic, torej je $u$ konstantna na $D$ in z njo $f$.« -/
theorem naloga2_8 (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hP : IsPreconnected D) (hf : DifferentiableOn ℂ f D) (h : ∀ z ∈ D, ∃ r : ℝ, f z = r) : ∃ r : ℝ, ∀ z ∈ D, f z = r := by
  have h' : ∀ z ∈ D, (f z).im = 0 := fun z hz => by obtain ⟨r, hr⟩ := h z hz; rw [hr, Complex.ofReal_im]
  obtain ⟨a, ha⟩ := hD.exists_is_const_of_deriv_eq_zero hP hf fun z hz => (re0 hD hf h' hz).1.deriv
  rcases D.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact ⟨0, fun z hz => absurd hz (Set.notMem_empty z)⟩
  · obtain ⟨r, hr⟩ := h z hz
    exact ⟨r, fun w hw => by rw [ha w hw, ← ha z hz, hr]⟩
example := naloga2_8 (fun _ => 1) univ isOpen_univ isPreconnected_univ (by fun_prop) (fun _ _ => ⟨1, by simp⟩)
/-- Povezanost je potrebna: ločena kroga z vrednostma 0 in 1.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga2-9
besedilo: »Povezanost je potrebna: na dveh ločenih krogih je lahko $f$ na prvem $0$ in na drugem $1$.« -/
theorem naloga2_9 : Disjoint (Metric.ball (0 : ℂ) 1) (Metric.ball 3 1) ∧ ∃ f : ℂ → ℂ, DifferentiableOn ℂ f (Metric.ball 0 1 ∪ Metric.ball 3 1) ∧ EqOn f (fun _ => 0) (Metric.ball 0 1) ∧ EqOn f (fun _ => 1) (Metric.ball 3 1) := by
  have d : Disjoint (Metric.ball (0 : ℂ) 1) (Metric.ball 3 1) := Metric.ball_disjoint_ball (by rw [dist_comm, Complex.dist_eq, sub_zero]; norm_num)
  classical
  have a : ∀ z ∈ Metric.ball (0 : ℂ) 1, (Metric.ball (3 : ℂ) 1).indicator (fun _ => (1 : ℂ)) z = 0 := fun z hz => Set.indicator_of_notMem (Set.disjoint_left.mp d hz) _
  have b : ∀ z ∈ Metric.ball (3 : ℂ) 1, (Metric.ball (3 : ℂ) 1).indicator (fun _ => (1 : ℂ)) z = 1 := fun z hz => Set.indicator_of_mem hz _
  refine ⟨d, (Metric.ball (3 : ℂ) 1).indicator fun _ => 1, ?_, a, b⟩
  rintro z (hz | hz)
  · exact ((hasDerivAt_const z (0 : ℂ)).congr_of_eventuallyEq (Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hz) a)).differentiableAt.differentiableWithinAt
  · exact ((hasDerivAt_const z (1 : ℂ)).congr_of_eventuallyEq (Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hz) b)).differentiableAt.differentiableWithinAt

/-! ## Naloga 3: popolni odboj -/
/-- Lomni zakon da sin β = 1,25, realnega kota ni.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-1
besedilo: »$n_1 \sin\alpha = n_2 \sin\beta$ da $\sin\beta = 1{,}5 \cdot \frac56 = 1{,}25$. Realnega kota ni, saj je realni sinus največ $1$:« -/
theorem naloga3_1 (α : ℝ) (s : ℂ) (hα : Real.sin α = 5 / 6) : ((1.5 : ℂ) * Real.sin α = 1 * s ↔ s = 1.5 * (5 / 6)) ∧ (1.5 * (5 / 6) : ℂ) = 1.25 ∧ (∀ β : ℝ, Real.sin β ≤ 1) ∧ ¬ ∃ β : ℝ, Real.sin β = 1.25 := by
  rw [hα]; refine ⟨by push_cast; rw [one_mul, eq_comm], by norm_num, Real.sin_le_one, fun ⟨β, h⟩ => ?_⟩
  have := Real.sin_le_one β; rw [h] at this; norm_num at this
example := naloga3_1 (Real.arcsin (5 / 6)) (5 / 4) (Real.sin_arcsin (by norm_num) (by norm_num))
/-- pomozno -/
theorem sw (β : ℂ) : Complex.sin β = 1 / (2 * I) * (Complex.exp (I * β) - 1 / Complex.exp (I * β)) ∧ Complex.cos β = 1 / 2 * (Complex.exp (I * β) + 1 / Complex.exp (I * β)) := by rw [(euler β).1, (euler β).2, Complex.exp_neg]; constructor <;> ring
/-- pomozno -/
theorem kw (w : ℂ) (h : w ≠ 0) : 1 / (2 * I) * (w - 1 / w) = 5 / 4 ↔ w ^ 2 - 5 / 2 * I * w - 1 = 0 := by
  have := Complex.I_ne_zero; field_simp; constructor <;> intro e
  · linear_combination e / 2
  · linear_combination 2 * e
/-- Kvadratna enačba za w = e^{iβ}.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-2
besedilo: »Naj bo $w = e^{i\beta}$. Iz $\frac{1}{2i}\left(w - \frac1w\right) = \frac54$ dobimo kvadratno enačbo $w^2 - \frac52 i\,w - 1 = 0$.« -/
theorem naloga3_2 (β : ℂ) : (Complex.sin β = 1 / (2 * I) * (Complex.exp (I * β) - 1 / Complex.exp (I * β))) ∧ ∀ w, w = Complex.exp (I * β) → (1 / (2 * I) * (w - 1 / w) = 5 / 4 ↔ w ^ 2 - 5 / 2 * I * w - 1 = 0) := ⟨(sw β).1, fun w hw => kw w (hw ▸ Complex.exp_ne_zero _)⟩
example := (naloga3_2 0).2 1 (by simp)
/-- pomozno -/
theorem kr (w : ℂ) : w ^ 2 - 5 / 2 * I * w - 1 = 0 ↔ w = 2 * I ∨ w = I / 2 := by rw [show w ^ 2 - 5 / 2 * I * w - 1 = (w - 2 * I) * (w - I / 2) by linear_combination -Complex.I_sq, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Diskriminanta in rešitvi kvadratne enačbe.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-3
besedilo: »Diskriminanta je $-\frac{25}{4} + 4 = -\frac94$, zato je $w = \frac12\left(\frac52 i \pm \frac32 i\right)$. Rešitvi sta $w = 2i$ in $w = \frac{i}{2}$.« -/
theorem naloga3_3 : ((-(5 / 2 * I)) ^ 2 - 4 * 1 * (-1) = -25 / 4 + 4 ∧ (-25 / 4 + 4 : ℂ) = -9 / 4 ∧ (3 / 2 * I) ^ 2 = -9 / 4) ∧ 1 / 2 * (5 / 2 * I + 3 / 2 * I) = 2 * I ∧ 1 / 2 * (5 / 2 * I - 3 / 2 * I) = I / 2 ∧ ∀ w : ℂ, w ^ 2 - 5 / 2 * I * w - 1 = 0 ↔ w = 2 * I ∨ w = I / 2 :=
  ⟨⟨by linear_combination 25 / 4 * Complex.I_sq, by norm_num, by linear_combination 9 / 4 * Complex.I_sq⟩, by ring, by ring, kr⟩
/-- pomozno -/
theorem e2 (w : ℂ) : (Complex.exp w = 2 * I ↔ ∃ m : ℤ, w = Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi)) ∧ (Complex.exp w = I / 2 ↔ ∃ m : ℤ, w = -Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi)) := by
  have a : (2 * I).arg = Real.pi / 2 := zasuk_i.2.1; have b : (I / 2).arg = Real.pi / 2 := by
    rw [show I / 2 = ((1 / 2 : ℝ) : ℂ) * I by push_cast; ring, Complex.arg_real_mul I (by norm_num), Complex.arg_I]
  constructor
  · rw [lnv (by simp), a]; simp
  · rw [lnv (by simp), b]; simp [Real.log_inv]
/-- Vsi kompleksni koti β s sin β = 5/4.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-4
besedilo: »Logaritem: $i\beta = \ln 2 + i\left(\frac\pi2 + 2m\pi\right)$ oziroma $i\beta = -\ln 2 + i\left(\frac\pi2 + 2m\pi\right)$. Delimo z $i$: $\beta = \frac\pi2 + 2m\pi \mp i\ln 2$, $m \in \mathbb{Z}$.« -/
theorem naloga3_4 (β : ℂ) : (Complex.sin β = 5 / 4 ↔ (∃ m : ℤ, I * β = Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi)) ∨ ∃ m : ℤ, I * β = -Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi)) ∧
    (Complex.sin β = 5 / 4 ↔ ∃ m : ℤ, β = Real.pi / 2 + 2 * m * Real.pi - I * Real.log 2 ∨ β = Real.pi / 2 + 2 * m * Real.pi + I * Real.log 2) := by
  have a : Complex.sin β = 5 / 4 ↔ (∃ m : ℤ, I * β = Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi)) ∨ ∃ m : ℤ, I * β = -Real.log 2 + I * (Real.pi / 2 + 2 * m * Real.pi) := by
    rw [(sw β).1, kw _ (Complex.exp_ne_zero _), kr, (e2 _).1, (e2 _).2]
  refine ⟨a, a.trans ?_⟩
  rw [← exists_or]; refine exists_congr fun m => or_congr ⟨fun h => ?_, fun h => ?_⟩ ⟨fun h => ?_, fun h => ?_⟩
  · linear_combination -I * h + (β - (Real.pi / 2 + 2 * m * Real.pi)) * Complex.I_sq
  · rw [h]; linear_combination -(Real.log 2 : ℂ) * Complex.I_sq
  · linear_combination -I * h + (β - (Real.pi / 2 + 2 * m * Real.pi)) * Complex.I_sq
  · rw [h]; linear_combination (Real.log 2 : ℂ) * Complex.I_sq
/-- Kosinus obeh rešitev in kontrola.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-5
besedilo: »(b) $\cos\beta = \frac12\left(w + \frac1w\right)$. Pri $w = 2i$ je $\cos\beta = \frac12\left(2i - \frac{i}{2}\right) = \frac34 i$, pri $w = \frac{i}{2}$ pa $-\frac34 i$. Kontrola: $\frac{25}{16} - \frac{9}{16} = 1$.« -/
theorem naloga3_5 (β : ℂ) : Complex.cos β = 1 / 2 * (Complex.exp (I * β) + 1 / Complex.exp (I * β)) ∧ (Complex.exp (I * β) = 2 * I → Complex.cos β = 1 / 2 * (2 * I - I / 2) ∧ 1 / 2 * (2 * I - I / 2) = 3 / 4 * I) ∧
    (Complex.exp (I * β) = I / 2 → Complex.cos β = -(3 / 4) * I) ∧ (5 / 4 : ℂ) ^ 2 + (3 / 4 * I) ^ 2 = 25 / 16 - 9 / 16 ∧ (25 / 16 - 9 / 16 : ℂ) = 1 := by
  refine ⟨(sw β).2, fun h => ⟨?_, by ring⟩, fun h => ?_, by linear_combination 9 / 16 * Complex.I_sq, by norm_num⟩
  · rw [(sw β).2, h, one_div (2 * I), mul_inv, Complex.inv_I]; ring
  · rw [(sw β).2, h, one_div (I / 2), inv_div, div_eq_mul_inv 2 I, Complex.inv_I]; ring
example := (naloga3_5 (Real.pi / 2 - I * Real.log 2)).2.1 ((e2 _).1.mpr ⟨0, by push_cast; linear_combination -(Real.log 2 : ℂ) * Complex.I_sq⟩)
example := (naloga3_5 (Real.pi / 2 + I * Real.log 2)).2.2.1 ((e2 _).2.mpr ⟨0, by push_cast; linear_combination (Real.log 2 : ℂ) * Complex.I_sq⟩)
/-- Prva rešitev z oddaljenostjo pojema proti 0, druga raste prek vseh meja.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-6
besedilo: »(c) Pri $\cos\beta = \frac34 i$ je $e^{iky\cos\beta} = e^{-\frac34 ky}$, kar pojema. Druga rešitev bi z oddaljenostjo rasla, zato jo zavržemo.« -/
theorem naloga3_6 (k : ℝ) (hk : 0 < k) : (∀ y : ℝ, Complex.exp (I * k * y * (3 / 4 * I)) = Real.exp (-(3 / 4) * k * y) ∧ Complex.exp (I * k * y * (-(3 / 4) * I)) = Real.exp (3 / 4 * k * y)) ∧
    StrictAnti (fun y : ℝ => Real.exp (-(3 / 4) * k * y)) ∧ Tendsto (fun y : ℝ => Real.exp (-(3 / 4) * k * y)) atTop (𝓝 0) ∧ StrictMono (fun y : ℝ => Real.exp (3 / 4 * k * y)) ∧ Tendsto (fun y : ℝ => Real.exp (3 / 4 * k * y)) atTop atTop := by
  refine ⟨fun y => ⟨?_, ?_⟩, fun a b h => Real.exp_lt_exp.mpr (by nlinarith), ?_, fun a b h => Real.exp_lt_exp.mpr (by nlinarith), ?_⟩
  · rw [Complex.ofReal_exp]; congr 1; push_cast; linear_combination (3 / 4 * k * y : ℂ) * Complex.I_sq
  · rw [Complex.ofReal_exp]; congr 1; push_cast; linear_combination (-3 / 4 * k * y : ℂ) * Complex.I_sq
  · exact Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (by nlinarith))
  · exact Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (by positivity))
example := naloga3_6 1 one_pos
/-- Razdalja, na kateri amplituda pade na 1/e začetne.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-7
besedilo: »Amplituda pade na $\frac1e$ pri $\frac34 k y = 1$: $y = \frac{4}{3k} = \frac{2\lambda}{3\pi}$.« -/
theorem naloga3_7 (k l y : ℝ) (hl : 0 < l) (hk : k = 2 * Real.pi / l) : (Real.exp (-(3 / 4) * k * y) = 1 / Real.exp 1 * Real.exp (-(3 / 4) * k * 0) ↔ 3 / 4 * k * y = 1) ∧ (3 / 4 * k * y = 1 ↔ y = 4 / (3 * k)) ∧ 4 / (3 * k) = 2 * l / (3 * Real.pi) := by
  have p := Real.pi_pos; have q : 0 < k := by rw [hk]; positivity
  refine ⟨?_, ?_, by rw [hk]; field_simp; ring⟩
  · rw [mul_zero, Real.exp_zero, mul_one, one_div, ← Real.exp_neg, Real.exp_eq_exp]; constructor <;> intro h <;> linarith
  · rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := naloga3_7 (2 * Real.pi / 600) 600 1 (by norm_num) rfl
/-- Številska vrednost v nanometrih.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#naloga3-8
besedilo: »$y = \frac{2 \cdot 600}{3\pi} \approx 127\,\mathrm{nm}$.« -/
theorem naloga3_8 : |2 * 600 / (3 * Real.pi) - 127| < 0.5 := by
  have a := Real.pi_gt_d2; have b := Real.pi_lt_d2; have h1 : 2 * 600 / (3 * Real.pi) < 127.5 := by rw [div_lt_iff₀ (by positivity)]; linarith
  have h2 : 126.5 < 2 * 600 / (3 * Real.pi) := by rw [lt_div_iff₀ (by positivity)]; linarith
  rw [abs_lt]; constructor <;> linarith

/-! ## Drugače -/
/-- Enačbi povesta, da je slika koraka i enaka i-kratniku slike koraka 1 (zasuk za 90° v levo, enaka dolžina); L je odvod gladke preslikave kot realna linearna preslikava.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#slika-koraka
besedilo: »slika koraka v smeri $y$ je slika koraka v smeri $x$, zavrtena za $90^\circ$ v levo in enako dolga.« -/
theorem slika_koraka (L : ℂ →L[ℝ] ℂ) : (((L 1).re = (L I).im ∧ (L I).re = -(L 1).im) ↔ L I = I * L 1) ∧ (∀ w : ℂ, ‖I * w‖ = ‖w‖ ∧ (w ≠ 0 → ((I * w).arg : Real.Angle) = ((90 * (Real.pi / 180) : ℝ) : Real.Angle) + w.arg)) := by
  refine ⟨?_, fun w => ⟨by simp, fun h => ?_⟩⟩
  · rw [Complex.ext_iff]; simp; constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith
  · rw [Complex.arg_mul_coe_angle Complex.I_ne_zero h, Complex.arg_I, zasuk_i.2.2.1]
example := (slika_koraka (ContinuousLinearMap.id ℝ ℂ)).2 1 |>.2 one_ne_zero
/-- Konjugiranje ohrani dolžine in prave kote, smer vrtenja obrne; odvedljivo ni nikjer.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#konjugirano-zrcali
besedilo: »Funkcija $\bar z$ kvadratke ohrani kvadratne, a jih prezrcali. Smer vrtenja se obrne, zato $\bar z$ ni holomorfna. Same enake dolžine in pravi koti torej še ne zadoščajo, ohraniti se mora tudi orientacija.« -/
theorem konjugirano_zrcali : (∀ a b : ℂ, conj (a + b) = conj a + conj b ∧ ‖conj a‖ = ‖a‖ ∧ inner ℝ (conj a) (conj b) = inner ℝ a b ∧ ((conj b).arg - (conj a).arg : Real.Angle) = -(b.arg - a.arg)) ∧ conj I = -I * conj 1 ∧ ∀ z : ℂ, ¬ DifferentiableAt ℂ (fun z => conj z) z := by
  refine ⟨fun a b => ⟨map_add _ _ _, Complex.norm_conj a, by rw [inn, inn]; simp, by rw [Complex.arg_conj_coe_angle, Complex.arg_conj_coe_angle]; abel⟩, by simp, fun z h => ?_⟩
  exact konjugirano.2.2.2 z _ ((odvod_limita _ _ _).mp h.hasDerivAt)
/-- Sestava holomorfnih funkcij je holomorfna.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#sestava
besedilo: »sestava holomorfnih funkcij ostane holomorfna« -/
theorem sestava (f g : ℂ → ℂ) (D E : Set ℂ) (hg : DifferentiableOn ℂ g E) (hf : DifferentiableOn ℂ f D) (h : MapsTo f D E) : DifferentiableOn ℂ (fun z => g (f z)) D := hg.comp hf h
example := sestava (fun z => z) (fun z => z ^ 2) univ univ (by fun_prop) (by fun_prop) (mapsTo_univ _ _)
/-- Odvod po konjugirani spremenljivki: ½(f_x + i f_y), kjer je f_x = u_x + i v_x in f_y = u_y + i v_y. -/
noncomputable def dzb (f : ℂ → ℂ) (x y : ℝ) : ℂ :=
  1 / 2 * ((deriv (fun t => Ref f t y) x + I * deriv (fun t => Imf f t y) x) + I * (deriv (fun t => Ref f x t) y + I * deriv (fun t => Imf f x t) y))
/-- Enačbi sta skupaj enakovredni pogoju ∂f/∂z̄ = 0; zapis funkcije z Re z.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#odvod-konjugirana
besedilo: »**Odvod po $\bar z$.** Vpeljemo $\frac{\partial f}{\partial \bar z} = \frac12\left(f_x + i f_y\right)$. Cauchy-Riemannovi enačbi sta skupaj enakovredni pogoju $\frac{\partial f}{\partial \bar z} = 0$. Neformalno: v zapisu z $z$ in $\bar z$ se $\bar z$ ne pojavi. Zato $z \operatorname{Re} z = \frac12(z^2 + z \bar z)$ ni holomorfna.« -/
theorem odvod_konjugirana (f : ℂ → ℂ) (x y : ℝ) : (dzb f x y = 0 ↔ deriv (fun t => Ref f t y) x = deriv (fun t => Imf f x t) y ∧ deriv (fun t => Ref f x t) y = -deriv (fun t => Imf f t y) x) ∧ (∀ z : ℂ, z * z.re = 1 / 2 * (z ^ 2 + z * conj z)) ∧ ∀ z, ¬ Hol (fun z : ℂ => z * z.re) z := by
  refine ⟨?_, fun z => ?_, naloga2_6.2⟩
  · rw [dzb, mul_eq_zero, or_iff_right (by norm_num), Complex.ext_iff]; simp
    constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith
  · rw [Complex.re_eq_add_conj]; ring
/-- pomozno -/
theorem pok {u ux uy : ℝ → ℝ → ℝ} {r θ : ℝ} (h : ZP u ux uy (r * Real.cos θ) (r * Real.sin θ)) :
    DX (fun r θ => u (r * Real.cos θ) (r * Real.sin θ)) (ux (r * Real.cos θ) (r * Real.sin θ) * Real.cos θ + uy (r * Real.cos θ) (r * Real.sin θ) * Real.sin θ) r θ ∧
    DY (fun r θ => u (r * Real.cos θ) (r * Real.sin θ)) (r * (-ux (r * Real.cos θ) (r * Real.sin θ) * Real.sin θ + uy (r * Real.cos θ) (r * Real.sin θ) * Real.cos θ)) r θ := by
  have a : HasDerivAt (fun t : ℝ => (⟨t * Real.cos θ, t * Real.sin θ⟩ : ℂ)) (Complex.exp (I * θ)) r := by
    rw [show (fun t : ℝ => (⟨t * Real.cos θ, t * Real.sin θ⟩ : ℂ)) = fun t : ℝ => (t : ℂ) * Complex.exp (I * θ) from funext fun t => (pol t θ).symm]
    simpa using (Complex.ofRealCLM.hasDerivAt (x := r)).mul_const (Complex.exp (I * θ))
  have b : HasDerivAt (fun t : ℝ => (⟨r * Real.cos t, r * Real.sin t⟩ : ℂ)) (r * (Complex.exp (I * θ) * I)) θ := by
    rw [show (fun t : ℝ => (⟨r * Real.cos t, r * Real.sin t⟩ : ℂ)) = fun t : ℝ => (r : ℂ) * Complex.exp (I * t) from funext fun t => (pol r t).symm]
    have := ((((Complex.ofRealCLM.hasDerivAt (x := θ)).const_mul I)).cexp).const_mul (r : ℂ)
    simpa using this
  have e := pol 1 θ; rw [Complex.ofReal_one, one_mul, one_mul, one_mul] at e; rw [e] at a b; constructor
  · exact (HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (⟨t * Real.cos θ, t * Real.sin θ⟩ : ℂ)) r (dif h) a).congr_deriv (by simp)
  · exact (HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (⟨r * Real.cos t, r * Real.sin t⟩ : ℂ)) θ (dif h) b).congr_deriv (by simp; ring)
/-- Polarna oblika enačb je za r > 0 enakovredna kartezični; preskus z Ln z.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#polarne
besedilo: »**Polarne koordinate.** Za $r > 0$ se enačbi glasita $r\,u_r = v_\theta$ in $u_\theta = -r\,v_r$. Z njima hitro preveriš $\operatorname{Ln} z$: $u = \ln r$, $v = \theta$.« -/
theorem polarne (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (r θ : ℝ) (hr : 0 < r) (hu : ZP (Ref f) ux uy (r * Real.cos θ) (r * Real.sin θ)) (hv : ZP (Imf f) vx vy (r * Real.cos θ) (r * Real.sin θ)) :
    (∃ ur uθ vr vθ : ℝ, (DX (fun r θ => Ref f (r * Real.cos θ) (r * Real.sin θ)) ur r θ ∧ DY (fun r θ => Ref f (r * Real.cos θ) (r * Real.sin θ)) uθ r θ) ∧ (DX (fun r θ => Imf f (r * Real.cos θ) (r * Real.sin θ)) vr r θ ∧ DY (fun r θ => Imf f (r * Real.cos θ) (r * Real.sin θ)) vθ r θ) ∧
      ((r * ur = vθ ∧ uθ = -r * vr) ↔ ux (r * Real.cos θ) (r * Real.sin θ) = vy (r * Real.cos θ) (r * Real.sin θ) ∧ uy (r * Real.cos θ) (r * Real.sin θ) = -vx (r * Real.cos θ) (r * Real.sin θ))) ∧
    (θ ∈ Ioc (-Real.pi) Real.pi → Complex.log (r * Complex.exp (I * θ)) = Real.log r + I * θ) ∧ DX (fun r _ => Real.log r) (1 / r) r θ ∧ DY (fun r _ => Real.log r) 0 r θ ∧ DX (fun _ θ => θ) 0 r θ ∧ DY (fun _ θ => θ) 1 r θ ∧ r * (1 / r) = 1 ∧ (0 : ℝ) = -r * 0 := by
  refine ⟨⟨_, _, _, _, pok hu, pok hv, ?_⟩, fun h => ?_, by simpa [DX] using Real.hasDerivAt_log hr.ne', hasDerivAt_const _ _, hasDerivAt_const _ _, hasDerivAt_id' _, mul_one_div_cancel hr.ne', by ring⟩
  · generalize ux _ _ = a; generalize uy _ _ = b; generalize vx _ _ = c; generalize vy _ _ = d
    have s := Real.sin_sq_add_cos_sq θ; constructor
    · rintro ⟨h1, h2⟩
      have h1 := mul_left_cancel₀ hr.ne' h1; have h2 : -a * Real.sin θ + b * Real.cos θ = -(c * Real.cos θ + d * Real.sin θ) := mul_left_cancel₀ hr.ne' (h2.trans (by ring))
      exact ⟨by linear_combination Real.cos θ * h1 - Real.sin θ * h2 + (d - a) * s, by linear_combination Real.sin θ * h1 + Real.cos θ * h2 - (b + c) * s⟩
    · rintro ⟨rfl, rfl⟩; constructor <;> ring
  · rw [mul_comm I, Complex.log_ofReal_mul hr (Complex.exp_ne_zero _), Complex.log_exp (by simpa using h.1) (by simpa using h.2)]
example := polarne (fun z => z ^ 2) _ _ _ _ 1 0 one_pos ((zpk _ _).1) ((zpk _ _).2)
example := (polarne (fun z => z ^ 2) _ _ _ _ 1 0 one_pos ((zpk _ _).1) ((zpk _ _).2)).2.1 ⟨by linarith [Real.pi_pos], Real.pi_pos.le⟩
/-- Funkcija z⁵/|z|⁴, v točki 0 enaka 0. -/
noncomputable def fz (z : ℂ) : ℂ := if z = 0 then 0 else z ^ 5 / (‖z‖ : ℂ) ^ 4
/-- pomozno -/
theorem fzp (r θ : ℝ) (hr : 0 < r) : fz (r * Complex.exp (I * θ)) = r * Complex.exp (I * θ) * Complex.exp (4 * I * θ) := by
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  rw [fz, ite_eq_right (mul_ne_zero hr' (Complex.exp_ne_zero _)), norm_mul, mul_comm I, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hr.le, show 4 * I * θ = (4 : ℕ) * (θ * I) by push_cast; ring, Complex.exp_nat_mul]
  field_simp
/-- pomozno -/
theorem fzo (t : ℝ) : fz t = t ∧ fz (t * I) = t * I := by
  rcases eq_or_ne t 0 with rfl | h
  · simp [fz]
  · have h' : (t : ℂ) ≠ 0 := by exact_mod_cast h
    have a : ((|t| : ℝ) : ℂ) ^ 4 = (t : ℂ) ^ 4 := by exact_mod_cast (Even.pow_abs (by decide) t)
    rw [fz, fz, ite_eq_right h', ite_eq_right (mul_ne_zero h' Complex.I_ne_zero), norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, a]; constructor
    · field_simp
    · field_simp; linear_combination (I ^ 2 - 1) * Complex.I_sq
/-- Protiprimer: enačbi v točki 0 veljata, odvoda ni.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#protiprimer
besedilo: »**Enačbi v eni točki brez dodatnega pogoja ne zadoščata.** Vzemimo $f(z) = \frac{z^5}{|z|^4}$ za $z \ne 0$ in $f(0) = 0$. Na realni osi je $f(x) = x$, na imaginarni $f(iy) = iy$. V $0$ je torej $u_x = v_y = 1$ in $u_y = v_x = 0$, enačbi veljata. Pri $h = |h|e^{i\theta}$ pa je $\frac{f(h)}{h} = e^{4i\theta}$. Na osi dobimo $1$, na diagonali $\theta = \frac\pi4$ pa $-1$. Limite kvocienta torej ni in $f$ v $0$ ni odvedljiva. Izreka o zadostnem pogoju to ne krši: parcialni odvodi v $0$ niso zvezni.« -/
theorem protiprimer : (∀ t : ℝ, fz t = t ∧ fz (t * I) = t * I) ∧ (DX (Ref fz) 1 0 0 ∧ DY (Imf fz) 1 0 0 ∧ DY (Ref fz) 0 0 0 ∧ DX (Imf fz) 0 0 0) ∧
    (∀ r θ : ℝ, 0 < r → fz (r * Complex.exp (I * θ)) / (r * Complex.exp (I * θ)) = Complex.exp (4 * I * θ)) ∧ Complex.exp (4 * I * (0 : ℝ)) = 1 ∧ Complex.exp (4 * I * (Real.pi / 4 : ℝ)) = -1 ∧
    ¬ DifferentiableAt ℂ fz 0 ∧ ¬ ∃ ux uy vx vy : ℝ → ℝ → ℝ, ZP (Ref fz) ux uy 0 0 ∧ ZP (Imf fz) vx vy 0 0 := by
  have o1 : ∀ t : ℝ, (⟨t, 0⟩ : ℂ) = t := fun t => rfl
  have o2 : ∀ t : ℝ, (⟨0, t⟩ : ℂ) = t * I := fun t => by rw [Complex.mk_eq_add_mul_I]; simp
  have d : DX (Ref fz) 1 0 0 ∧ DY (Imf fz) 1 0 0 ∧ DY (Ref fz) 0 0 0 ∧ DX (Imf fz) 0 0 0 := by
    simp only [DX, DY, Ref, Imf, o1, o2, (fzo _).1, (fzo _).2]; refine ⟨by simpa using hasDerivAt_id' (0 : ℝ), by simpa using hasDerivAt_id' (0 : ℝ), by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ), by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)⟩
  have q : ∀ r θ : ℝ, 0 < r → fz (r * Complex.exp (I * θ)) / (r * Complex.exp (I * θ)) = Complex.exp (4 * I * θ) := fun r θ hr => by
    rw [fzp r θ hr]; exact mul_div_cancel_left₀ _ (mul_ne_zero (by exact_mod_cast hr.ne') (Complex.exp_ne_zero _))
  have e1 : Complex.exp (4 * I * (0 : ℝ)) = 1 := by simp
  have e2 : Complex.exp (4 * I * (Real.pi / 4 : ℝ)) = -1 := by rw [← Complex.exp_pi_mul_I]; congr 1; push_cast; ring
  have n : ¬ DifferentiableAt ℂ fz 0 := fun h => by
    have k := (odvod_limita fz _ 0).mp h.hasDerivAt; have t : ∀ θ : ℝ, deriv fz 0 = Complex.exp (4 * I * θ) := fun θ => by
      have c : Continuous fun r : ℝ => (r * Complex.exp (I * θ) : ℂ) := by fun_prop
      have m : Tendsto (fun r : ℝ => (r * Complex.exp (I * θ) : ℂ)) (𝓝[>] 0) (𝓝[≠] 0) := by
        refine tendsto_nhdsWithin_iff.mpr ⟨by simpa using (c.tendsto 0).mono_left nhdsWithin_le_nhds, eventually_mem_nhdsWithin.mono fun r hr => ?_⟩
        exact mul_ne_zero (by exact_mod_cast (ne_of_gt hr)) (Complex.exp_ne_zero _)
      refine tendsto_nhds_unique (k.comp m) (tendsto_const_nhds.congr' (eventually_mem_nhdsWithin.mono fun r hr => ?_))
      simp only [Function.comp, zero_add]; rw [show fz 0 = 0 by simp [fz], sub_zero, q r θ hr]
    have := (t 0).symm.trans (t (Real.pi / 4)); rw [e1, e2] at this; norm_num at this
  refine ⟨fzo, d, q, e1, e2, n, fun ⟨ux, uy, vx, vy, hu, hv⟩ => n ?_⟩
  exact (zad hu hv ((hu.1.self_of_nhds.1.unique d.1).trans (hv.1.self_of_nhds.2.unique d.2.1).symm)
    ((hu.1.self_of_nhds.2.unique d.2.2.1).trans (by rw [hv.1.self_of_nhds.1.unique d.2.2.2, neg_zero]))).differentiableAt
example := protiprimer.2.2.1 1 0 one_pos
/-- Moč holomorfnosti: odvodi vseh redov in Taylorjeva vrsta; x|x| ima prvi odvod 2|x|, drugega v 0 nima.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#moc-holomorfnosti
besedilo: »**Moč holomorfnosti.** Funkcija, ki je na odprti množici enkrat kompleksno odvedljiva, ima tam odvode vseh redov in je v okolici vsake točke vsota svoje Taylorjeve vrste. V realnem to ne velja: $x|x|$ ima prvi odvod povsod, drugega v $0$ nima.« -/
theorem moc_holomorfnosti (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (hf : DifferentiableOn ℂ f D) : (∀ n, DifferentiableOn ℂ (iteratedDeriv n f) D) ∧ (∀ z ∈ D, ∃ r > 0, ∀ w ∈ Metric.ball z r, HasSum (fun n : ℕ => (n.factorial : ℂ)⁻¹ • (w - z) ^ n • iteratedDeriv n f z) (f w)) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => x * |x|) (2 * |x|) x) ∧ ¬ DifferentiableAt ℝ (deriv fun x : ℝ => x * |x|) 0 := by
  have a : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x * |x|) (2 * |x|) x := fun x => by
    rcases lt_trichotomy x 0 with h | rfl | h
    · refine (((hasDerivAt_id' x).fun_mul (hasDerivAt_abs_neg h))).congr_deriv ?_
      rw [abs_of_neg h]; ring
    · rw [hasDerivAt_iff_tendsto_slope_zero]
      have : Tendsto (fun t : ℝ => |t|) (𝓝[≠] 0) (𝓝 (2 * |0|)) := by simpa using (continuous_abs.tendsto (0 : ℝ)).mono_left nhdsWithin_le_nhds
      refine this.congr' (eventually_mem_nhdsWithin.mono fun t ht => ?_)
      have ht : t ≠ 0 := ht; simp [ht]
    · refine (((hasDerivAt_id' x).fun_mul (hasDerivAt_abs_pos h))).congr_deriv ?_
      rw [abs_of_pos h]; ring
  refine ⟨fun n => ?_, fun z hz => ?_, a, fun h => ?_⟩
  · induction n with
    | zero => simpa [iteratedDeriv_zero] using hf
    | succ n ih => rw [iteratedDeriv_succ]; exact ih.deriv hD
  · obtain ⟨r, hr, h⟩ := Metric.isOpen_iff.mp hD z hz
    exact ⟨r, hr, fun w hw => Complex.hasSum_taylorSeries_on_ball (hf.mono h) hw⟩
  · rw [show (deriv fun x : ℝ => x * |x|) = fun x => 2 * |x| from funext fun x => (a x).deriv] at h
    refine not_differentiableAt_abs_zero ((h.const_mul (1 / 2)).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_))
    simp only; ring
example := moc_holomorfnosti (fun z => z ^ 2) univ isOpen_univ (by fun_prop)

/-! ## Preveri se -/
/-- Zvezni parcialni odvodi dajo realno diferenciabilnost; konjugiranje jih ima, kompleksno odvedljivo pa ni.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-realna
besedilo: »Zvezni parcialni odvodi zagotovijo le realno diferenciabilnost. Protiprimer je $\bar z$.« -/
theorem kviz_realna : (∀ (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ), ZP (Ref f) ux uy x y → ZP (Imf f) vx vy x y → DifferentiableAt ℝ f ⟨x, y⟩) ∧
    ∀ x y, ZP (Ref fun z => conj z) (fun _ _ => 1) (fun _ _ => 0) x y ∧ ZP (Imf fun z => conj z) (fun _ _ => 0) (fun _ _ => -1) x y ∧ ¬ DifferentiableAt ℂ (fun z => conj z) (⟨x, y⟩ : ℂ) := by
  refine ⟨fun _ _ _ _ _ _ _ hu hv => (dif1 hu hv).differentiableAt, fun x y => ⟨⟨Eventually.of_forall fun p => ⟨?_, ?_⟩, by fun_prop, by fun_prop⟩, ⟨Eventually.of_forall fun p => ⟨?_, ?_⟩, by fun_prop, by fun_prop⟩, konjugirano_zrcali.2.2 _⟩⟩
  all_goals simp only [DX, DY, Ref, Imf, Complex.conj_re, Complex.conj_im]
  · exact hasDerivAt_id' _
  · exact hasDerivAt_const _ _
  · exact hasDerivAt_const _ _
  · exact (hasDerivAt_id' _).fun_neg
example := kviz_realna.1 (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2)
/-- Pri zveznih parcialnih odvodih na odprti množici D je holomorfnost enakovredna enačbama povsod na D.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-natanko
besedilo: »Potrebni in zadostni pogoj se pri zveznih parcialnih odvodih združita v »natanko tedaj«.« -/
theorem kviz_natanko (f : ℂ → ℂ) (D : Set ℂ) (hD : IsOpen D) (ux uy vx vy : ℝ → ℝ → ℝ) (h : ∀ z ∈ D, ZP (Ref f) ux uy z.re z.im ∧ ZP (Imf f) vx vy z.re z.im) :
    DifferentiableOn ℂ f D ↔ ∀ z ∈ D, ux z.re z.im = vy z.re z.im ∧ uy z.re z.im = -vx z.re z.im := by
  refine ⟨fun k z hz => ?_, fun k z hz => ((povzetek_zadostni f ux uy vx vy z.re z.im (h z hz).1 (h z hz).2).mp (k z hz)).differentiableAt.differentiableWithinAt⟩
  have ⟨hu, hv⟩ := h z hz; exact cauchy_riemann f z.re z.im _ _ _ _ ((k z hz).differentiableAt (hD.mem_nhds hz)) hu.1.self_of_nhds.1 hu.1.self_of_nhds.2 hv.1.self_of_nhds.1 hv.1.self_of_nhds.2
example := kviz_natanko (fun z => z ^ 2) univ isOpen_univ _ _ _ _ fun z _ => zpk z.re z.im
/-- pomozno -/
theorem a135 : (-2 + 2 * I).arg = 135 * (Real.pi / 180) := by
  have e : (-2 + 2 * I : ℂ) = (2 * √2 : ℝ) * (Real.cos (3 * Real.pi / 4) + Real.sin (3 * Real.pi / 4) * I) := by
    rw [show 3 * Real.pi / 4 = Real.pi - Real.pi / 4 by ring, Real.cos_pi_sub, Real.sin_pi_sub, Real.cos_pi_div_four, Real.sin_pi_div_four]
    have : (√2 : ℂ) * √2 = 2 := by exact_mod_cast Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    push_cast; linear_combination (1 - I) * this
  have p := Real.pi_pos; rw [e, Complex.ofReal_cos, Complex.ofReal_sin, Complex.arg_mul_cos_add_sin_mul_I (by positivity) ⟨by linarith, by linarith⟩]; ring
/-- Kot 270° je argument slike, ne odvoda.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-slika
besedilo: »To je argument slike $f(z_0) = -2i$, ne odvoda.« -/
theorem kviz_slika : (-1 + I) ^ 2 = -2 * I ∧ ((-2 * I).arg : Real.Angle) = ((270 * (Real.pi / 180) : ℝ) : Real.Angle) ∧ (270 : ℝ) ≠ 135 := by
  refine ⟨by linear_combination Complex.I_sq, ?_, by norm_num⟩
  rw [show (-2 * I : ℂ) = (2 : ℝ) * -I by push_cast; ring, Complex.arg_real_mul _ two_pos, Complex.arg_neg_I, Real.Angle.angle_eq_iff_two_pi_dvd_sub]
  exact ⟨-1, by push_cast; ring⟩
/-- Kot arctan |2/−2| = 45° ni argument odvoda, ki leži v drugem kvadrantu.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-arctan
besedilo: »Kot $\arctan$ brez upoštevanja kvadranta ni pravi: $f'(z_0)$ leži v drugem kvadrantu.« -/
theorem kviz_arctan : Real.arctan |2 / -2| = 45 * (Real.pi / 180) ∧ (-2 + 2 * I).arg ≠ 45 * (Real.pi / 180) ∧ (-2 + 2 * I).re < 0 ∧ 0 < (-2 + 2 * I).im := by
  refine ⟨?_, ?_, by simp, by simp⟩
  · rw [show |(2 : ℝ) / -2| = 1 by norm_num, Real.arctan_one]; ring
  · rw [a135]; have := Real.pi_pos; intro h; linarith
/-- Zasuk in razteg preslikave z² v točki −1 + i.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-zasuk
besedilo: »$z_0 = -1 + i$, $f'(z_0) = 2z_0 = -2 + 2i$. Njegov argument je $135^\circ$, faktor raztega pa $2\sqrt2$.« -/
theorem kviz_zasuk : HasDerivAt (fun z : ℂ => z ^ 2) (2 * (-1 + I)) (-1 + I) ∧ 2 * (-1 + I) = -2 + 2 * I ∧ (-2 + 2 * I).arg = 135 * (Real.pi / 180) ∧ ‖-2 + 2 * I‖ = 2 * √2 := by
  refine ⟨by simpa using hasDerivAt_pow 2 (-1 + I), by ring, a135, ?_⟩
  rw [show (-2 + 2 * I : ℂ) = ⟨-2, 2⟩ by rw [Complex.mk_eq_add_mul_I]; push_cast; ring, Complex.norm_eq_sqrt_sq_add_sq, show ((-2) ^ 2 + 2 ^ 2 : ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
/-- pomozno -/
theorem qd (x y : ℝ) : (DX (fun x _ => x ^ 2) (2 * x) x y ∧ DY (fun x _ => x ^ 2) 0 x y) ∧ (DX (fun _ y => y ^ 2) 0 x y ∧ DY (fun _ y => y ^ 2) (2 * y) x y) := by refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> odv
/-- Funkcija x² + iy²: premica je pravilno določena.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-premica
besedilo: »Druga enačba velja povsod ($0 = 0$), prva zahteva $2x = 2y$. Premica je pravilno določena.« -/
theorem kviz_premica : (∀ x y, (DX (fun x _ => x ^ 2) (2 * x) x y ∧ DY (fun x _ => x ^ 2) 0 x y) ∧ (DX (fun _ y => y ^ 2) 0 x y ∧ DY (fun _ y => y ^ 2) (2 * y) x y)) ∧ ∀ x y : ℝ, (0 = -(0 : ℝ)) ∧ ((2 * x = 2 * y ∧ 0 = -(0 : ℝ)) ↔ y = x) :=
  ⟨qd, fun x y => ⟨by norm_num, fun h => by linarith [h.1], fun h => ⟨by rw [h], by norm_num⟩⟩⟩
/-- pomozno -/
theorem qi (z : ℂ) : DifferentiableAt ℂ (par (fun x _ => x ^ 2) fun _ y => y ^ 2) z ↔ z.im = z.re := by
  have k := cr (f := par (fun x _ => x ^ 2) fun _ y => y ^ 2) (ux := fun x _ => 2 * x) (uy := fun _ _ => 0) (vx := fun _ _ => 0) (vy := fun _ y => 2 * y) (fun x y => (qd x y).1) (fun x y => (qd x y).2)
    (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) z
  rw [k.1, (kviz_premica.2 _ _).2]
/-- Zvezni parcialni odvodi in enačbi v točki zadoščajo za odvedljivost; funkcija x² + iy² je odvedljiva natanko na premici.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-zadoscajo
besedilo: »Zvezni parcialni odvodi in veljavni enačbi v točki zadoščajo za odvedljivost v tej točki.« -/
theorem kviz_zadoscajo : (∀ (f : ℂ → ℂ) (ux uy vx vy : ℝ → ℝ → ℝ) (x y : ℝ), ZP (Ref f) ux uy x y → ZP (Imf f) vx vy x y → ux x y = vy x y → uy x y = -vx x y → DifferentiableAt ℂ f ⟨x, y⟩) ∧ ∀ z : ℂ, DifferentiableAt ℂ (par (fun x _ => x ^ 2) fun _ y => y ^ 2) z ↔ z.im = z.re :=
  ⟨fun _ _ _ _ _ _ _ hu hv h1 h2 => (zad hu hv h1 h2).differentiableAt, qi⟩
example := kviz_zadoscajo.1 (fun z => z ^ 2) _ _ _ _ 2 1 ((zpk 2 1).1) ((zpk 2 1).2) rfl rfl
/-- Nobena okolica točke ne leži cela na premici, zato x² + iy² ni holomorfna nikjer.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-nikjer
besedilo: »Holomorfnost zahteva odvedljivost v odprti okolici. Nobena okolica točke na premici ne leži cela na premici, zato $f$ ni holomorfna nikjer.« -/
theorem kviz_nikjer : (∀ z : ℂ, ¬ ∀ᶠ w in 𝓝 z, w.im = w.re) ∧ ∀ z, ¬ Hol (par (fun x _ => x ^ 2) fun _ y => y ^ 2) z := by
  have a : ∀ z : ℂ, ¬ ∀ᶠ w in 𝓝 z, w.im = w.re := fun z h => by
    have := nik (z := z) (g := fun x y => x - y) (a := 1) (h.mono fun w hw => by rw [hw, sub_self]) (by odv)
    norm_num at this
  exact ⟨a, fun z h => a z (h.mono fun w hw => (qi w).mp hw)⟩
/-- Absolutne vrednosti petih števil, urejene po velikosti; pri e^z odloča realni del, kosinus na pozitivni imaginarni osi raste.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-urejanje
besedilo: »Absolutne vrednosti so $0$; $e^{-1} \approx 0{,}37$; $1$; $\cosh 2 \approx 3{,}76$ in $e^3 \approx 20{,}1$. Pri $e^z$ odloča le realni del, kosinus pa v smeri imaginarne osi raste.« -/
theorem kviz_urejanje : ‖Complex.sin Real.pi‖ = 0 ∧ (‖Complex.exp (-1 + 5 * I)‖ = Real.exp (-1) ∧ |Real.exp (-1) - 0.37| < 0.005) ∧ ‖Complex.exp (10 * I)‖ = 1 ∧ (‖Complex.cos (2 * I)‖ = Real.cosh 2 ∧ |Real.cosh 2 - 3.76| < 0.005) ∧
    (‖Complex.exp (3 + I)‖ = Real.exp 3 ∧ |Real.exp 3 - 20.1| < 0.05) ∧ (0 < Real.exp (-1) ∧ Real.exp (-1) < 1 ∧ 1 < Real.cosh 2 ∧ Real.cosh 2 < Real.exp 3) ∧ (∀ z, ‖Complex.exp z‖ = Real.exp z.re) ∧ ∀ a b : ℝ, 0 ≤ a → a < b → ‖Complex.cos (a * I)‖ < ‖Complex.cos (b * I)‖ := by
  have c : ∀ y : ℝ, ‖Complex.cos (y * I)‖ = Real.cosh y := fun y => by rw [mul_comm, cosI, Complex.norm_real, Real.norm_of_nonneg (Real.cosh_pos _).le]
  have a := Real.exp_one_gt_d9; have b := Real.exp_one_lt_d9; have p := Real.exp_pos (-1); have m : Real.exp 1 * Real.exp (-1) = 1 := by rw [← Real.exp_add]; norm_num
  have e2 : Real.exp 2 = Real.exp 1 ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
  have e3 : Real.exp 3 = Real.exp 1 ^ 3 := by rw [← Real.exp_nat_mul]; norm_num
  have em : Real.exp (-2) = Real.exp (-1) ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
  have p1 : 0.3678 < Real.exp (-1) := by nlinarith
  have p2 : Real.exp (-1) < 0.3679 := by nlinarith
  have q1 : 7.389 < Real.exp 2 := by rw [e2]; nlinarith
  have q2 : Real.exp 2 < 7.3891 := by rw [e2]; nlinarith
  have r : Real.exp 3 = Real.exp 2 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
  have r1 : 20.08 < Real.exp 3 := by rw [r]; nlinarith
  have r2 : Real.exp 3 < 20.09 := by rw [r]; nlinarith
  have s1 : 0.1352 < Real.exp (-2) := by rw [em]; nlinarith
  have s2 : Real.exp (-2) < 0.1354 := by rw [em]; nlinarith
  refine ⟨by simp, ⟨by rw [Complex.norm_exp]; simp, by rw [abs_lt]; constructor <;> linarith⟩, by rw [Complex.norm_exp]; simp, ⟨by simpa using c 2, by rw [Real.cosh_eq, abs_lt]; constructor <;> linarith⟩,
    ⟨by rw [Complex.norm_exp]; simp, by rw [abs_lt]; constructor <;> linarith⟩, ⟨p, by linarith, by rw [Real.cosh_eq]; linarith, by rw [Real.cosh_eq]; linarith⟩, Complex.norm_exp, fun a b h1 h2 => ?_⟩
  rw [c, c]; exact Real.cosh_strictMonoOn h1 (h1.trans h2.le) h2
example := kviz_urejanje.2.2.2.2.2.2.2 0 1 le_rfl one_pos
/-- pomozno -/
theorem tq (k x y : ℝ) : (DX (fun x y => 50 + 10 * Real.exp (-k * y) * Real.sin x) (10 * Real.exp (-k * y) * Real.cos x) x y ∧ DY (fun x y => 50 + 10 * Real.exp (-k * y) * Real.sin x) (-(10 * k * Real.exp (-k * y) * Real.sin x)) x y) ∧
    DX (fun x y => 10 * Real.exp (-k * y) * Real.cos x) (-1 * (10 * Real.exp (-k * y) * Real.sin x)) x y ∧ DY (fun x y => 10 * Real.exp (-k * y) * Real.cos x) (-(10 * k * Real.exp (-k * y) * Real.cos x)) x y ∧
    DX (fun x y => -(10 * k * Real.exp (-k * y) * Real.sin x)) (-(10 * k * Real.exp (-k * y) * Real.cos x)) x y ∧ DY (fun x y => -(10 * k * Real.exp (-k * y) * Real.sin x)) (k ^ 2 * (10 * Real.exp (-k * y) * Real.sin x)) x y := by refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> odv
/-- Zapis z e^{−2y}: drugi odvod po y ima faktor 4, po x faktor −1; na nobeni neprazni odprti množici ni harmoničen.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-napacna
besedilo: »Drugi odvod po $y$ prinese faktor $4$, po $x$ pa $-1$. Vsota ni $0$, eksponenta se morata ujemati.« -/
theorem kviz_napacna : (∀ x y, DY (fun x y => -(10 * 2 * Real.exp (-2 * y) * Real.sin x)) (4 * (10 * Real.exp (-2 * y) * Real.sin x)) x y ∧ DX (fun x y => 10 * Real.exp (-2 * y) * Real.cos x) (-1 * (10 * Real.exp (-2 * y) * Real.sin x)) x y) ∧
    ∀ D : Set ℂ, IsOpen D → D.Nonempty → ¬ Harm (fun x y => 50 + 10 * Real.exp (-2 * y) * Real.sin x) D := by
  refine ⟨fun x y => ⟨by convert (tq 2 x y).2.2.2.2 using 1; norm_num, (tq 2 x y).2.1⟩, fun D hD ⟨z, hz⟩ h => ?_⟩
  have s : ∀ w ∈ D, Real.sin w.re = 0 := fun w hw => by
    have := vsota0 hD h (fun x y => (tq 2 x y).1) (fun x y => ⟨(tq 2 x y).2.1, (tq 2 x y).2.2.2.2⟩) w.re w.im hw
    have p := Real.exp_pos (-2 * w.im); have : Real.exp (-2 * w.im) * Real.sin w.re = 0 := by linarith
    exact (mul_eq_zero.mp this).resolve_left p.ne'
  have c := nik (z := z) (g := fun x _ => Real.sin x) (Filter.mem_of_superset (hD.mem_nhds hz) s) (Real.hasDerivAt_sin z.re)
  have := Real.sin_sq_add_cos_sq z.re; rw [s z hz, c] at this; norm_num at this
example := kviz_napacna.2 univ isOpen_univ univ_nonempty
/-- Vsota drugih odvodov je 8, zato zapis ni harmoničen.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-ponor
besedilo: »Funkcija je gladka, a vsota drugih odvodov je $8$.« -/
theorem kviz_ponor : (∀ x y, (DX (fun x y => 50 + 2 * x ^ 2 + 2 * y ^ 2) (4 * x) x y ∧ DY (fun x y => 50 + 2 * x ^ 2 + 2 * y ^ 2) (4 * y) x y) ∧ DX (fun x _ => 4 * x) 4 x y ∧ DY (fun _ y => 4 * y) 4 x y) ∧ (4 + 4 : ℝ) = 8 ∧
    ContDiff ℝ ⊤ (fun p : ℝ × ℝ => 50 + 2 * p.1 ^ 2 + 2 * p.2 ^ 2) ∧ ∀ D : Set ℂ, IsOpen D → D.Nonempty → ¬ Harm (fun x y => 50 + 2 * x ^ 2 + 2 * y ^ 2) D := by
  have d : ∀ x y, (DX (fun x y => 50 + 2 * x ^ 2 + 2 * y ^ 2) (4 * x) x y ∧ DY (fun x y => 50 + 2 * x ^ 2 + 2 * y ^ 2) (4 * y) x y) ∧ DX (fun x _ => 4 * x) 4 x y ∧ DY (fun _ y => 4 * y) 4 x y := by
    intro x y; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> odv
  refine ⟨d, by norm_num, by fun_prop, fun D hD ⟨z, hz⟩ h => ?_⟩
  have := vsota0 (p := fun x _ => 4 * x) (q := fun _ y => 4 * y) (pp := fun _ _ => 4) (qq := fun _ _ => 4) hD h (fun x y => (d x y).1) (fun x y => (d x y).2) z.re z.im hz
  norm_num at this
example := kviz_ponor.2.2.2 univ isOpen_univ univ_nonempty
/-- Pravi zapis temperature je harmoničen.
trditev: UNI-ULFS-PDEKOMPL/holomorfne-funkcije#kviz-prava
besedilo: »Stacionarna temperatura brez virov je harmonična. Tu je $T_{xx} = -10e^{-y}\sin x$ in $T_{yy} = 10e^{-y}\sin x$, vsota je $0$.« -/
theorem kviz_prava : (∀ x y, DX (fun x y => 10 * Real.exp (-1 * y) * Real.cos x) (-10 * Real.exp (-1 * y) * Real.sin x) x y ∧ DY (fun x y => -(10 * 1 * Real.exp (-1 * y) * Real.sin x)) (10 * Real.exp (-1 * y) * Real.sin x) x y ∧
    -10 * Real.exp (-1 * y) * Real.sin x + 10 * Real.exp (-1 * y) * Real.sin x = 0) ∧ Harm (fun x y => 50 + 10 * Real.exp (-1 * y) * Real.sin x) univ :=
  ⟨fun x y => ⟨by convert (tq 1 x y).2.1 using 1; ring, by convert (tq 1 x y).2.2.2.2 using 1; ring, by ring⟩, jeH (fun x y => (tq 1 x y).1) (fun x y => (tq 1 x y).2) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) fun x y => by ring⟩


end Evklid.Lekcije.UNI_ULFS_PDEKOMPL.HolomorfneFunkcije
