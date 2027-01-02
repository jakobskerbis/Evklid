/-
vir: content/lessons/UNI-ULFKKT-FIZ/vrtenje-togega-telesa.md
sha256: c223d79c8965f713e68030d977a42996add66d4286818838427f93a11915da1d
Model: količine so realna števila v osnovnih enotah SI (m, kg, s, N, J); stopinje `st x` = x·π/180, obrati na sekundo ν dajo ω = 2πν. Navor v prostoru je
vektorski produkt `kr`, v ravnini, pravokotni na os, `nav` (ravnina = kompleksna števila, os v izhodišču, pozitivno v nasprotni smeri urnega kazalca).
Telo je končen sistem delcev (`Sistem`: 2. in 3. Newtonov zakon, notranji sili na isti nosilki); togo telo ima stalne razdalje delcev od osi in skupen kot φ(t).
Iz tega so izpeljani dΓ/dt = ΣM, ΣM = Jα in ohranitev Γ. Homogena telesa (`Jobroc`, `Jkolut`, `Jkrogla`, `Jpalica`) so integrali ∫ r² dm. Steinerjev izrek
je v ravnini, pravokotni na osi (za delce) in za palico (integral). `Utez`, `Miza`, `Kotali` so enačbe gibanja iz primerov. »≈« so meje na zapisana mesta
(pri 4,905 ≈ 4,91 točno polovica zadnjega mesta), tudi za račun z zaokroženimi vmesnimi vrednostmi, kjer ga lekcija zapiše.
Ni v Leanu: ravnovesje za vrtenje okoli poljubne osi v prostoru (dokazano je za os s stalno smerjo), enote in pravilo desne roke, definicija togega telesa, Steinerjev izrek in zakon vrtenja za zvezno porazdelitev mase (razen palice),
obstoj glavnih osi tenzorja in opletanje, korak 2 primera 1 (0,217 · 80 = 17,36 se ne zaokroži na 17,3), W_k2 v koraku 4 primera 3 (½ · 2,0 · 9,42² = 88,74 se ne zaokroži na
88,8; vrednost 88,8 je dokazana iz 9π²), vrtljivi stol in kolo, centrifuga (ravnoteženje), vztrajniki, spektri, besedila nalog, risba, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.VrtenjeTogegaTelesa

open Real

/-! ## Orodje: navor, sistem delcev, vrtilna količina -/

/-- Prostor s kartezičnimi koordinatami. -/
abbrev V := EuclideanSpace ℝ (Fin 3)
/-- Vektorski produkt v prostoru. -/
noncomputable def kr : V →ₗ[ℝ] V →ₗ[ℝ] V :=
  LinearMap.mk₂ ℝ (fun a b => WithLp.toLp 2 (crossProduct a.ofLp b.ofLp)) (by intros; simp) (by intros; simp)
    (by intros; simp) (by intros; simp)
/-- pomozno -/
theorem kr_apply (a b : V) : kr a b = WithLp.toLp 2 (crossProduct a.ofLp b.ofLp) := rfl
/-- Navor v ravnini, pravokotni na os (ravnina so kompleksna števila, os gre skozi 0): r_x F_y − r_y F_x. -/
noncomputable def nav : ℂ →ₗ[ℝ] ℂ →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (fun r F => r.re * F.im - r.im * F.re) (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)
/-- pomozno -/
theorem nav_apply (r F : ℂ) : nav r F = r.re * F.im - r.im * F.re := rfl

/-- pomozno -/
theorem bil {E G : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup G]
    [NormedSpace ℝ G] [FiniteDimensional ℝ G] (B : E →ₗ[ℝ] E →ₗ[ℝ] G) {x y : ℝ → E} {x' y' : E} {t : ℝ} (hx : HasDerivAt x x' t)
    (hy : HasDerivAt y y' t) : HasDerivAt (fun s => B (x s) (y s)) (B x' (y t) + B (x t) y') t := by
  let C : E →L[ℝ] E →L[ℝ] G := LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap : (E →ₗ[ℝ] G) ≃ₗ[ℝ] (E →L[ℝ] G)).toLinearMap ∘ₗ B)
  exact (C.hasFDerivAt.comp_hasDerivAt t hx).clm_apply hy

/-- pomozno -/
theorem pari {ι G : Type} [Fintype ι] [AddCommGroup G] [Module ℝ G] (g : ι → ι → G) (h : ∀ i j, g i j + g j i = 0) :
    ∑ i, ∑ j, g i j = 0 := by
  have e : ∑ i, ∑ j, g i j + ∑ i, ∑ j, g i j = 0 := by
    nth_rw 2 [Finset.sum_comm]
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_eq_zero fun i _ => by rw [← Finset.sum_add_distrib]; exact Finset.sum_eq_zero fun j _ => h i j
  rw [← two_smul ℝ] at e
  exact (smul_eq_zero.1 e).resolve_left two_ne_zero

/-- Sistem delcev: lega r i, hitrost v i, pospešek a i; 2. Newtonov zakon z zunanjo silo Z i in notranjimi silami N i j (delec j na i);
notranji sili para sta nasprotno enaki in ležita na isti nosilki (navor zveznice s silo je 0). B je navor (kr v prostoru, nav v ravnini). -/
structure Sistem {ι E G : Type} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [AddCommGroup G] [Module ℝ G]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] G) (m : ι → ℝ) (r v a Z : ι → ℝ → E) (N : ι → ι → ℝ → E) : Prop where
  lega : ∀ i t, HasDerivAt (r i) (v i t) t
  hitrost : ∀ i t, HasDerivAt (v i) (a i t) t
  newton2 : ∀ i t, m i • a i t = Z i t + ∑ j, N i j t
  newton3 : ∀ i j t, N j i t = -N i j t
  nosilka : ∀ i j t, B (r i t - r j t) (N i j t) = 0

/-- pomozno -/
theorem notranji {ι E G : Type} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [AddCommGroup G] [Module ℝ G]
    {B : E →ₗ[ℝ] E →ₗ[ℝ] G} {m : ι → ℝ} {r v a Z : ι → ℝ → E} {N : ι → ι → ℝ → E} (h : Sistem B m r v a Z N) (t : ℝ) :
    ∑ i, ∑ j, B (r i t) (N i j t) = 0 :=
  pari _ fun i j => by
    have := h.nosilka i j t
    rw [map_sub, LinearMap.sub_apply] at this
    rw [h.newton3 i j, map_neg, ← sub_eq_add_neg]; exact this

/-- pomozno -/
theorem vrtilna {ι E G : Type} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] [FiniteDimensional ℝ G]
    {B : E →ₗ[ℝ] E →ₗ[ℝ] G} (hB : ∀ x, B x x = 0) {m : ι → ℝ} {r v a Z : ι → ℝ → E} {N : ι → ι → ℝ → E}
    (h : Sistem B m r v a Z N) (t : ℝ) :
    HasDerivAt (fun s => ∑ i, B (r i s) (m i • v i s)) (∑ i, B (r i t) (Z i t)) t := by
  have e : ∑ i, B (r i t) (Z i t) = ∑ i, (B (v i t) (m i • v i t) + B (r i t) (m i • a i t)) := by
    calc _ = ∑ i, B (r i t) (Z i t) + ∑ i, ∑ j, B (r i t) (N i j t) := by rw [notranji h t, add_zero]
      _ = _ := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i _ => by rw [h.newton2, map_smul, hB, smul_zero, zero_add, map_add, map_sum]
  rw [e]
  exact HasDerivAt.fun_sum fun i _ => bil B (h.lega i t) ((h.hitrost i t).const_smul (m i))

/-- pomozno -/
theorem kr_self (x : V) : kr x x = 0 := by rw [kr_apply, cross_self]; rfl
/-- pomozno -/
theorem nav_self (x : ℂ) : nav x x = 0 := by rw [nav_apply]; ring

/-- Točka na razdalji ρ od osi pri kotu θ (in tudi sila velikosti ρ v smeri θ). -/
noncomputable def toc (ρ θ : ℝ) : ℂ := ρ * Complex.exp (θ * Complex.I)

/-- pomozno -/
theorem toc_odvod {ρ φ : ℝ → ℝ} {ρ' ω β t : ℝ} (h1 : HasDerivAt ρ ρ' t) (h2 : HasDerivAt φ ω t) :
    HasDerivAt (fun s => toc (ρ s) (φ s + β)) ((ρ' + ρ t * ω * Complex.I) * Complex.exp ((φ t + β : ℝ) * Complex.I)) t := by
  have a := h1.ofReal_comp
  have b := ((h2.add_const β).ofReal_comp.mul_const Complex.I).cexp
  refine (a.mul b).congr_deriv ?_
  ring

/-- pomozno -/
theorem nav_toc (ρ θ m x y : ℝ) : nav (toc ρ θ) (m • ((x + y * Complex.I) * Complex.exp (θ * Complex.I))) = m * ρ * y := by
  have := sin_sq_add_cos_sq θ
  rw [nav_apply, toc]
  simp only [Complex.mul_re, Complex.mul_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.add_re, Complex.add_im, Complex.I_re, Complex.I_im, Complex.real_smul]
  linear_combination m * ρ * y * this

/-- pomozno -/
theorem gama {ρ φ : ℝ → ℝ} {r : ℝ → ℂ} {v : ℂ} {ρ' ω β t : ℝ} (m : ℝ) (h1 : HasDerivAt ρ ρ' t) (h2 : HasDerivAt φ ω t)
    (hr : ∀ s, r s = toc (ρ s) (φ s + β)) (hv : HasDerivAt r v t) : nav (r t) (m • v) = m * ρ t ^ 2 * ω := by
  obtain rfl : r = fun s => toc (ρ s) (φ s + β) := funext hr
  rw [hv.unique (toc_odvod h1 h2)]
  have := nav_toc (ρ t) (φ t + β) m ρ' (ρ t * ω)
  push_cast at this ⊢
  rw [this]; ring

/-- pomozno -/
theorem togo {ι : Type} [Fintype ι] {m ρ β : ι → ℝ} {φ ω α : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i) (φ t + β i)) (hφ : ∀ t, HasDerivAt φ (ω t) t)
    (hω : ∀ t, HasDerivAt ω (α t) t) (t : ℝ) : ∑ i, nav (r i t) (Z i t) = (∑ i, m i * ρ i ^ 2) * α t := by
  have e : (fun s => ∑ i, nav (r i s) (m i • v i s)) = fun s => (∑ i, m i * ρ i ^ 2) * ω s := by
    funext s; rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => gama (ρ := fun _ => ρ i) (m i) (hasDerivAt_const s _) (hφ s) (hr i) (h.lega i s)
  have := vrtilna nav_self h t
  rw [e] at this
  exact this.unique ((hω t).const_mul _)

/-- pomozno -/
theorem ohr {ι : Type} [Fintype ι] {m β : ι → ℝ} {ρ ρ' : ι → ℝ → ℝ} {φ ω : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i t) (φ t + β i)) (hρ : ∀ i t, HasDerivAt (ρ i) (ρ' i t) t)
    (hφ : ∀ t, HasDerivAt φ (ω t) t) (hZ : ∀ t, ∑ i, nav (r i t) (Z i t) = 0) (t u : ℝ) :
    (∑ i, m i * ρ i t ^ 2) * ω t = (∑ i, m i * ρ i u ^ 2) * ω u := by
  have e : ∀ s, ∑ i, nav (r i s) (m i • v i s) = (∑ i, m i * ρ i s ^ 2) * ω s := fun s => by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => gama (m i) (hρ i s) (hφ s) (hr i) (h.lega i s)
  rw [← e, ← e]
  exact is_const_of_deriv_eq_zero (fun s => (vrtilna nav_self h s).differentiableAt)
    (fun s => by rw [(vrtilna nav_self h s).deriv, hZ]) t u

/-- pomozno -/
theorem zgled1 : Sistem nav (fun _ : Fin 1 => 2) (fun _ t => toc 3 (t ^ 2 / 2 + 0))
    (fun _ t => ((0 : ℝ) + (3 : ℝ) * t * Complex.I) * Complex.exp ((t ^ 2 / 2 + 0 : ℝ) * Complex.I))
    (fun _ t => 3 * (Complex.I - t ^ 2) * Complex.exp ((t ^ 2 / 2 + 0 : ℝ) * Complex.I))
    (fun _ t => 2 * (3 * (Complex.I - t ^ 2) * Complex.exp ((t ^ 2 / 2 + 0 : ℝ) * Complex.I))) (fun _ _ _ => 0) := by
  have k : ∀ t : ℝ, HasDerivAt (fun t : ℝ => t ^ 2 / 2) t t := fun t => by
    simpa using (hasDerivAt_pow 2 t).div_const 2
  refine ⟨fun _ t => toc_odvod (ρ := fun _ => 3) (hasDerivAt_const t _) (k t), fun _ t => ?_, fun _ t => ?_, by simp, by simp⟩
  · have b := (((k t).add_const 0).ofReal_comp.mul_const Complex.I).cexp
    have a := (((hasDerivAt_id' t).ofReal_comp.const_mul (3 : ℂ)).mul_const Complex.I)
    refine ((a.mul b).congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => ?_)).congr_deriv ?_
    · simp
    · push_cast
      linear_combination (3 * t ^ 2 * Complex.exp ((t ^ 2 / 2 + 0 : ℂ) * Complex.I)) * Complex.I_sq
  · simp

/-- pomozno -/
theorem zgled2 : Sistem nav (fun _ : Fin 1 => 2) (fun _ t => 1 + t * Complex.I) (fun _ _ => Complex.I) (fun _ _ => 0) (fun _ _ => 0)
    (fun _ _ _ => 0) := by
  refine ⟨fun _ t => ?_, fun _ t => hasDerivAt_const t _, by simp, by simp, by simp⟩
  simpa using ((hasDerivAt_id' t).ofReal_comp.mul_const Complex.I).const_add 1

/-- pomozno -/
theorem premica (t : ℝ) : (1 + t * Complex.I : ℂ) = toc √(1 + t ^ 2) (arctan t + 0) := by
  have h : 0 < √(1 + t ^ 2) := by positivity
  rw [toc]
  apply Complex.ext
  · simp [Complex.exp_ofReal_mul_I_re, -Complex.ofReal_arctan, cos_arctan]
    field_simp
  · simp [Complex.exp_ofReal_mul_I_im, -Complex.ofReal_arctan, sin_arctan]
    field_simp

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- d je ročica: najmanjša razdalja od osi (izhodišča) do točk nosilke r + tF. -/
def Rocica {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (r F : E) (d : ℝ) : Prop :=
  IsLeast (Set.range fun t : ℝ => ‖r + t • F‖) d

/-- pomozno -/
theorem rocica {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (r F : E) (hF : F ≠ 0) :
    Rocica r F (‖r‖ * sin (InnerProductGeometry.angle r F)) := by
  have f0 : 0 < ‖F‖ := norm_pos_iff.2 hF
  have hs := InnerProductGeometry.sin_angle_nonneg r F
  have hq := sin_sq_add_cos_sq (InnerProductGeometry.angle r F)
  have hc := InnerProductGeometry.cos_angle_mul_norm_mul_norm r F
  have e : ∀ t : ℝ, ‖r + t • F‖ ^ 2 = (‖r‖ * sin (InnerProductGeometry.angle r F)) ^ 2 +
      (t * ‖F‖ + ‖r‖ * cos (InnerProductGeometry.angle r F)) ^ 2 := fun t => by
    rw [norm_add_sq_real, inner_smul_right, ← hc, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
    linear_combination (-‖r‖ ^ 2) * hq
  constructor
  · refine ⟨-(‖r‖ * cos (InnerProductGeometry.angle r F)) / ‖F‖, ?_⟩
    refine (sq_eq_sq₀ (norm_nonneg _) (by positivity)).1 ?_
    rw [e, div_mul_cancel₀ _ f0.ne', neg_add_cancel, zero_pow two_ne_zero, add_zero]
  · rintro _ ⟨t, rfl⟩
    refine (sq_le_sq₀ (by positivity) (norm_nonneg _)).1 ?_
    rw [e]; linarith [sq_nonneg (t * ‖F‖ + ‖r‖ * cos (InnerProductGeometry.angle r F))]

/-- pomozno -/
theorem kr_norm (r F : V) : ‖kr r F‖ = ‖r‖ * ‖F‖ * sin (InnerProductGeometry.angle r F) :=
  InnerProductGeometry.norm_ofLp_crossProduct r F

/-- pomozno -/
theorem kr_rocica (r F : V) (hF : F ≠ 0) (d : ℝ) (hd : Rocica r F d) : ‖kr r F‖ = d * ‖F‖ := by
  rw [hd.unique (rocica r F hF), kr_norm]; ring

/-- pomozno -/
theorem nav_polar (r F p : ℝ) : nav (r : ℂ) (toc F p) = r * F * sin p := by
  rw [nav_apply, toc]
  simp [Complex.exp_ofReal_mul_I_im, Complex.exp_ofReal_mul_I_re, -Complex.ofReal_cos, -Complex.ofReal_sin]
  ring

/-- pomozno -/
theorem rocica_polar (r F p : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) : Rocica (r : ℂ) (toc F p) (r * sin p) := by
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 h1
  have hq := sin_sq_add_cos_sq p
  have e : ∀ t : ℝ, ‖(r : ℂ) + t • toc F p‖ ^ 2 = (r * sin p) ^ 2 + (t * F + r * cos p) ^ 2 := fun t => by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, toc]
    simp only [Complex.add_re, Complex.add_im, Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im,
      Complex.ofReal_re, Complex.ofReal_im]
    linear_combination (t ^ 2 * F ^ 2 - r ^ 2) * hq
  constructor
  · refine ⟨-(r * cos p) / F, ?_⟩
    refine (sq_eq_sq₀ (norm_nonneg _) (by positivity)).1 ?_
    rw [e, div_mul_cancel₀ _ hF.ne', neg_add_cancel, zero_pow two_ne_zero, add_zero]
  · rintro _ ⟨t, rfl⟩
    refine (sq_le_sq₀ (by positivity) (norm_nonneg _)).1 ?_
    rw [e]; linarith [sq_nonneg (t * F + r * cos p)]

/-! Steiner -/
/-- Vztrajnostni moment točkastih delcev m i na mestih P i (v ravnini, pravokotni na os) glede na os skozi točko a. -/
def Jos {ι E : Type} [Fintype ι] [NormedAddCommGroup E] (m : ι → ℝ) (P : ι → E) (a : E) : ℝ := ∑ i, m i * ‖P i - a‖ ^ 2

/-- pomozno -/
theorem steiner {ι E : Type} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ι → ℝ) (P : ι → E) (T a : E)
    (hT : ∑ i, m i • (P i - T) = 0) : Jos m P a = Jos m P T + (∑ i, m i) * ‖T - a‖ ^ 2 := by
  have e : ∀ i, m i * ‖P i - a‖ ^ 2 = m i * ‖P i - T‖ ^ 2 + 2 * inner ℝ (m i • (P i - T)) (T - a) + m i * ‖T - a‖ ^ 2 := fun i => by
    rw [← sub_add_sub_cancel (P i) T a, norm_add_sq_real, real_inner_smul_left]; ring
  rw [Jos, Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← sum_inner, hT,
    inner_zero_left, mul_zero, add_zero, Finset.sum_mul, Jos]

/-! Vztrajnostni momenti -/
/-- Tanek obroč: masa enakomerno po kotu, vsa na razdalji R (integral r² dm). -/
noncomputable def Jobroc (m R : ℝ) : ℝ := ∫ _φ in (0 : ℝ)..2 * π, m / (2 * π) * R ^ 2
/-- Poln valj: ∫ r² dm po lupinah, dm = m/(πR²)·2πr dr. -/
noncomputable def Jkolut (m R : ℝ) : ℝ := ∫ r in (0 : ℝ)..R, r ^ 2 * (m / (π * R ^ 2) * (2 * π * r))
/-- Polna krogla: vsota kolutov na višini z s kvadratom polmera R² − z² in maso ρ π (R² − z²) dz. -/
noncomputable def Jkrogla (m R : ℝ) : ℝ :=
  ∫ z in -R..R, 1 / 2 * (m / (4 / 3 * π * R ^ 3) * (π * (R ^ 2 - z ^ 2))) * (R ^ 2 - z ^ 2)
/-- Tanka palica dolžine l s središčem v 0, os pravokotno skozi točko a na premici palice: ∫ (x − a)² dm, dm = (m/l) dx. -/
noncomputable def Jpalica (m l a : ℝ) : ℝ := ∫ x in -(l / 2)..l / 2, (x - a) ^ 2 * (m / l)

/-- pomozno -/
theorem jobroc (m r : ℝ) : Jobroc m r = m * r ^ 2 := by
  have hp := pi_pos
  rw [Jobroc, intervalIntegral.integral_const]
  simp only [sub_zero, smul_eq_mul]
  field_simp

/-- pomozno -/
theorem jkolut (m r : ℝ) (hr : 0 < r) : Jkolut m r = 1 / 2 * m * r ^ 2 := by
  have hp := pi_pos
  have e : (fun x : ℝ => x ^ 2 * (m / (π * r ^ 2) * (2 * π * x))) = fun x => 2 * m / r ^ 2 * x ^ 3 := by
    funext x; field_simp
  rw [Jkolut, e, intervalIntegral.integral_const_mul, integral_pow]
  norm_num
  field_simp
  ring

/-- pomozno -/
theorem jkrogla (m r : ℝ) (hr : 0 < r) : Jkrogla m r = 2 / 5 * m * r ^ 2 := by
  have hp := pi_pos
  have e : (fun z : ℝ => 1 / 2 * (m / (4 / 3 * π * r ^ 3) * (π * (r ^ 2 - z ^ 2))) * (r ^ 2 - z ^ 2)) =
      fun z => 3 * m / (8 * r ^ 3) * (r ^ 4 - 2 * r ^ 2 * z ^ 2 + z ^ 4) := by
    funext z; field_simp; ring
  rw [Jkrogla, e, intervalIntegral.integral_const_mul, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_pow, integral_pow]
  simp only [smul_eq_mul]
  norm_num
  field_simp
  ring

/-- pomozno -/
theorem jpalica (m l a : ℝ) (hl : 0 < l) : Jpalica m l a = 1 / 12 * m * l ^ 2 + m * a ^ 2 := by
  rw [Jpalica, intervalIntegral.integral_mul_const, intervalIntegral.integral_comp_sub_right (fun x => x ^ 2), integral_pow]
  norm_num
  field_simp
  ring

/-! prosti pad -/
/-- Gibanje iz mirovanja s stalnim pospeškom a: pot s, hitrost v. -/
structure IzMirovanja (a : ℝ) (s v : ℝ → ℝ) : Prop where
  s0 : s 0 = 0
  v0 : v 0 = 0
  pot : ∀ t, HasDerivAt s (v t) t
  hit : ∀ t, HasDerivAt v a t

/-- pomozno -/
theorem iz_mir {a : ℝ} {s v : ℝ → ℝ} (h : IzMirovanja a s v) (t : ℝ) : v t ^ 2 = 2 * a * s t ∧ v t = a * t := by
  constructor
  · have d : ∀ t, HasDerivAt (fun t => v t ^ 2 - 2 * a * s t) 0 t := fun t =>
      (((h.hit t).pow 2).sub ((h.pot t).const_mul (2 * a))).congr_deriv (by push_cast; ring)
    have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
    simp only [h.s0, h.v0] at this
    linarith
  · have d : ∀ t, HasDerivAt (fun t => v t - a * t) 0 t := fun t =>
      ((h.hit t).sub ((hasDerivAt_id' t).const_mul a)).congr_deriv (by ring)
    have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
    simp only [h.v0] at this
    linarith

/-- pomozno -/
theorem iz_mir_zgled (a : ℝ) : IzMirovanja a (fun t => a * t ^ 2 / 2) (fun t => a * t) :=
  ⟨by simp, by simp, fun t => (((hasDerivAt_pow 2 t).const_mul a).div_const 2).congr_deriv (by push_cast; ring),
    fun t => ((hasDerivAt_id' t).const_mul a).congr_deriv (by ring)⟩

/-- pomozno -/
theorem iz_mir_kor {a : ℝ} {s v : ℝ → ℝ} (h : IzMirovanja a s v) (ha : 0 ≤ a) {t : ℝ} (ht : 0 ≤ t) : v t = √(2 * a * s t) := by
  rw [← (iz_mir h t).1, Real.sqrt_sq (by rw [(iz_mir h t).2]; positivity)]

/-! Utez -/
/-- Utež m na vrvici, naviti na kolut (J, R): 2. Newtonov zakon za utež, zakon vrtenja za kolut, vrvica ne drsi. -/
structure Utez (m g J R a al Fv : ℝ) : Prop where
  utez : m * g - Fv = m * a
  kolut : Fv * R = J * al
  vez : a = al * R

/-- pomozno -/
theorem utez_iff {m g J R a al Fv : ℝ} (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R) :
    Utez m g J R a al Fv ↔ a = m * g / (m + J / R ^ 2) ∧ Fv = J / R ^ 2 * a ∧ al = a / R := by
  have h0 : 0 < m + J / R ^ 2 := by positivity
  constructor
  · rintro ⟨h1, h2, h3⟩
    have e : Fv = J / R ^ 2 * a := by rw [h3]; field_simp; linarith
    exact ⟨by rw [eq_div_iff h0.ne']; rw [e] at h1; linarith, e, by rw [h3]; field_simp⟩
  · rintro ⟨h1, h2, h3⟩
    rw [eq_div_iff h0.ne'] at h1
    exact ⟨by rw [h2]; linarith, by rw [h2, h3]; field_simp, by rw [h3]; field_simp⟩

/-! Škripec na mizi -/
/-- Klada m₁ na mizi (trenje k), utež m₂, škripec (J, R): zakoni gibanja za tri telesa in vez vrvice. -/
structure Miza (m₁ m₂ k g J R a al F₁ F₂ : ℝ) : Prop where
  utez : m₂ * g - F₂ = m₂ * a
  klada : F₁ - k * (m₁ * g) = m₁ * a
  skripec : (F₂ - F₁) * R = J * al
  vez : a = al * R

/-- pomozno -/
theorem miza {m₁ m₂ k g J R a al F₁ F₂ : ℝ} (hR : 0 < R) (h : Miza m₁ m₂ k g J R a al F₁ F₂) :
    F₂ - F₁ = J / R ^ 2 * a ∧ m₂ * g - k * (m₁ * g) = (m₁ + m₂ + J / R ^ 2) * a := by
  have e : F₂ - F₁ = J / R ^ 2 * a := by rw [h.vez]; field_simp; linarith [h.skripec]
  exact ⟨e, by linarith [h.utez, h.klada]⟩

/-! kotaljenje po klancu -/
/-- Kotaljenje po klancu z naklonom b iz mirovanja: s pot, v hitrost središča, F lepenje; 2. Newtonov zakon za težišče, zakon vrtenja okoli
središča, vez ω = v/R (brez spodrsavanja). -/
structure Kotali (m J R g b : ℝ) (s v F : ℝ → ℝ) : Prop where
  s0 : s 0 = 0
  v0 : v 0 = 0
  pot : ∀ t, HasDerivAt s (v t) t
  premo : ∀ t, HasDerivAt (fun t => m * v t) (m * g * sin b - F t) t
  vrt : ∀ t, HasDerivAt (fun t => J * (v t / R)) (F t * R) t

/-- pomozno -/
theorem kotali {m J R g b : ℝ} {s v F : ℝ → ℝ} (hm : 0 < m) (hR : 0 < R) (h : Kotali m J R g b s v F) (t : ℝ) :
    m * g * (s t * sin b) = 1 / 2 * m * v t ^ 2 + 1 / 2 * J * (v t / R) ^ 2 := by
  have hv : ∀ t, HasDerivAt v ((m * g * sin b - F t) / m) t := fun t => by
    have := (h.premo t).div_const m
    refine (this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => ?_))
    simp only []; field_simp
  have d : ∀ t, HasDerivAt (fun t => m * g * (s t * sin b) - (1 / 2 * (v t * (m * v t)) + 1 / 2 * (v t / R * (J * (v t / R))))) 0 t :=
    fun t => by
    have e1 := (h.vrt t).unique (((hv t).div_const R).const_mul J)
    refine ((((h.pot t).mul_const (sin b)).const_mul (m * g)).sub ((((hv t).mul (h.premo t)).const_mul (1 / 2)).add
      ((((hv t).div_const R).mul (h.vrt t)).const_mul (1 / 2)))).congr_deriv ?_
    have e2 := (h.premo t).unique ((hv t).const_mul m)
    generalize (m * g * sin b - F t) / m = q at *
    have e3 : F t = J * (q / R) / R := by rw [← e1]; field_simp
    have e4 : m * g * (v t * sin b) = v t * (m * q + F t) := by rw [← e2]; ring
    rw [e4, e2, e3]; field_simp; ring
  have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
  simp only [h.s0, h.v0, zero_div, mul_zero, zero_mul, add_zero, sub_zero] at this
  linear_combination this

/-! ## Dno klanca in 3D zgled -/

/-- Kotaljenje s stalnim pospeškom je rešitev enačb.
pomozno -/
theorem kotali_zgled (m J R g b : ℝ) (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R) : Kotali m J R g b
    (fun t => g * sin b / (1 + J / (m * R ^ 2)) * t ^ 2 / 2) (fun t => g * sin b / (1 + J / (m * R ^ 2)) * t)
    (fun _ => J * (g * sin b / (1 + J / (m * R ^ 2))) / R ^ 2) := by
  have h := iz_mir_zgled (g * sin b / (1 + J / (m * R ^ 2)))
  have h0 : m * R ^ 2 + J ≠ 0 := by positivity
  refine ⟨h.s0, h.v0, h.pot, fun t => ((h.hit t).const_mul m).congr_deriv ?_, fun t => (((h.hit t).div_const R).const_mul J).congr_deriv ?_⟩
  · field_simp; ring
  · field_simp

/-- Telo (m, J, R), ki se iz mirovanja skotali po nekem klancu, ima, ko se spusti za h, hitrost v (v smeri gibanja). -/
def Dno (m J R g h v : ℝ) : Prop :=
  0 ≤ v ∧ ∃ (b : ℝ) (s w F : ℝ → ℝ) (t : ℝ), Kotali m J R g b s w F ∧ s t * sin b = h ∧ w t = v

/-- pomozno -/
theorem dno_energija {m J R g h v : ℝ} (hm : 0 < m) (hR : 0 < R) (H : Dno m J R g h v) :
    m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * J * (v / R) ^ 2 := by
  obtain ⟨-, b, s, w, F, t, hk, rfl, rfl⟩ := H
  exact kotali hm hR hk t

/-- pomozno -/
theorem dno_kv {m J R g h v : ℝ} (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R)
    (H : m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * J * (v / R) ^ 2) : v ^ 2 = 2 * g * h / (1 + J / (m * R ^ 2)) := by
  rw [eq_div_iff (by positivity)]
  field_simp
  field_simp at H
  linarith

/-- pomozno -/
theorem dno {m J R g h v : ℝ} (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R) (hg : 0 < g) (hh : 0 < h) :
    Dno m J R g h v ↔ v = √(2 * g * h / (1 + J / (m * R ^ 2))) := by
  constructor
  · intro H
    rw [← dno_kv hm hJ hR (dno_energija hm hR H), Real.sqrt_sq H.1]
  · intro H
    have k := kotali_zgled m J R g (π / 2) hm hJ hR
    simp only [sin_pi_div_two, mul_one] at k
    have h0 : 0 < g / (1 + J / (m * R ^ 2)) := by positivity
    have e : 2 * g * h / (1 + J / (m * R ^ 2)) = 2 * h * (g / (1 + J / (m * R ^ 2))) := by ring
    rw [e] at H
    generalize g / (1 + J / (m * R ^ 2)) = q at *
    refine ⟨by rw [H]; positivity, π / 2, _, _, _, √(2 * h / q), k, ?_, ?_⟩
    · rw [sin_pi_div_two, Real.sq_sqrt (by positivity)]; field_simp
    · rw [H, show 2 * h * q = q ^ 2 * (2 * h / q) by field_simp, Real.sqrt_mul (by positivity), Real.sqrt_sq h0.le]

/-- pomozno -/
theorem zgled3 : Sistem kr (fun _ : Fin 1 => 2) (fun _ t => WithLp.toLp 2 ![1, 0, 0] + (t ^ 2 / 2) • WithLp.toLp 2 ![0, 1, 0])
    (fun _ t => t • WithLp.toLp 2 ![0, 1, 0]) (fun _ _ => WithLp.toLp 2 ![0, 1, 0]) (fun _ _ => (2 : ℝ) • WithLp.toLp 2 ![0, 1, 0])
    (fun _ _ _ => 0) := by
  refine ⟨fun _ t => ?_, fun _ t => ?_, by simp, by simp, by simp⟩
  · have k : HasDerivAt (fun t : ℝ => t ^ 2 / 2) t t := by simpa using (hasDerivAt_pow 2 t).div_const 2
    exact (k.smul_const _).const_add _
  · simpa using (hasDerivAt_id' t).smul_const (WithLp.toLp 2 ![0, 1, 0] : V)

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- pomozno -/
theorem sin60 : sin (st 60) = √3 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three]
/-- pomozno -/
theorem kor3 : |√3 - 1.73205| < 0.00001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-! ## Razlaga: primerjava z gibanjem naravnost, kinematika, navor -/

/-- Preglednica, 1. vrstica: točka na stalni razdalji ρ od osi, kot φ(t) + β; velikost hitrosti je ωρ, zato imata točki z istim ω enako
hitrost natanko tedaj, ko sta enako daleč od osi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tabela-hitrost
besedilo: »| pot $x$, hitrost $v$ | kot $\varphi$, kotna hitrost $\omega$ | vse točke imajo isto $\omega$, ne pa iste $v = \omega r$ |« -/
theorem tabela_hitrost (φ : ℝ → ℝ) (ω t ρ₁ ρ₂ β₁ β₂ : ℝ) (hφ : HasDerivAt φ ω t) (hω : 0 < ω) (h1 : 0 ≤ ρ₁) (h2 : 0 ≤ ρ₂) :
    ‖deriv (fun s => toc ρ₁ (φ s + β₁)) t‖ = ω * ρ₁ ∧
      (‖deriv (fun s => toc ρ₁ (φ s + β₁)) t‖ = ‖deriv (fun s => toc ρ₂ (φ s + β₂)) t‖ ↔ ρ₁ = ρ₂) := by
  have e : ∀ ρ β : ℝ, 0 ≤ ρ → ‖deriv (fun s => toc ρ (φ s + β)) t‖ = ω * ρ := fun ρ β h => by
    rw [(toc_odvod (ρ := fun _ => ρ) (β := β) (hasDerivAt_const t ρ) hφ).deriv, norm_mul, Complex.norm_exp_ofReal_mul_I]
    simp [abs_of_nonneg h, abs_of_pos hω]; ring
  exact ⟨e _ _ h1, by rw [e _ _ h1, e _ _ h2, mul_right_inj' hω.ne']⟩

example := tabela_hitrost (fun t => 2 * t) 2 0 1 3 0 1 (((hasDerivAt_id' 0).const_mul 2).congr_deriv (by norm_num)) (by norm_num) (by norm_num)
  (by norm_num)

/-- Preglednica, 2. vrstica: navor je ročica krat sila; ista sila (0, 1, 0) ima v točkah (1, 0, 0) in (2, 0, 0) različen navor (kje) in v isti
točki različen navor za enako velike sile v smereh y in x (smer).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tabela-navor
besedilo: »navor $M = r_\perp F$ | šteje tudi, kje in v kateri smeri sila prijemlje« -/
theorem tabela_navor : (∀ (r F : V) (d : ℝ), F ≠ 0 → Rocica r F d → ‖kr r F‖ = d * ‖F‖) ∧
    kr (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) ≠ kr (WithLp.toLp 2 ![2, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) ∧
    kr (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) ≠ kr (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![1, 0, 0]) := by
  refine ⟨fun r F d hF hd => kr_rocica r F hF d hd, fun h => ?_, fun h => ?_⟩
  · have := congrArg (fun x : V => x 2) h
    simp [kr_apply, cross_apply] at this
  · have := congrArg (fun x : V => x 2) h
    simp [kr_apply, cross_apply] at this

example := tabela_navor.1 (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) _ (fun h => by simpa using congrArg (fun x : V => x 1) h)
  (rocica _ _ (fun h => by simpa using congrArg (fun x : V => x 1) h))

/-- Preglednica, 3. vrstica: delec mase m ima dlje od osi večji J (razporeditev); telo z maso ∑ m > 0 ima okoli osi, ki je dlje od masnega središča T,
večji J (izbira osi).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tabela-j
besedilo: »vztrajnostni moment $J = \sum m_ir_i^2$ | odvisen od razporeditve mase in izbire osi« -/
theorem tabela_j {ι : Type} [Fintype ι] (m : ι → ℝ) (P : ι → ℂ) (T a b : ℂ) (hT : ∑ i, m i • (P i - T) = 0) (hm : 0 < ∑ i, m i)
    (hab : ‖T - a‖ < ‖T - b‖) : (∀ M r₁ r₂ : ℝ, 0 < M → 0 ≤ r₁ → r₁ < r₂ →
      Jos (fun _ : Fin 1 => M) (fun _ => r₁) 0 < Jos (fun _ : Fin 1 => M) (fun _ => r₂) 0) ∧ Jos m P a < Jos m P b := by
  constructor
  · intro M r₁ r₂ hM h0 h
    simp only [Jos, Finset.univ_unique, Finset.sum_singleton, sub_zero, Real.norm_eq_abs, sq_abs]
    exact mul_lt_mul_of_pos_left (by nlinarith) hM
  · rw [steiner m P T a hT, steiner m P T b hT]
    have := pow_lt_pow_left₀ hab (norm_nonneg _) two_ne_zero
    nlinarith

example := (tabela_j (fun _ : Fin 2 => 1) (![1, -1]) 0 0 1 (by simp) (by simp) (by simp)).1 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Preglednica, 4. vrstica: iz F = ma za vsak delec togega telesa (z notranjimi silami) sledi za navore zunanjih sil M = Jα.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tabela-zakon
besedilo: »| $F = ma$ | $M = J\alpha$ | |« -/
theorem tabela_zakon {ι : Type} [Fintype ι] {m ρ β : ι → ℝ} {φ ω α : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i) (φ t + β i)) (hφ : ∀ t, HasDerivAt φ (ω t) t)
    (hω : ∀ t, HasDerivAt ω (α t) t) (t : ℝ) :
      ∑ i, nav (r i t) (Z i t) = (∑ i, m i * ρ i ^ 2) * α t := togo h hr hφ hω t

/-- pomozno -/
theorem kv2 (t : ℝ) : HasDerivAt (fun t : ℝ => t ^ 2 / 2) t t := by simpa using (hasDerivAt_pow 2 t).div_const 2

example := tabela_zakon (ρ := fun _ => 3) (β := fun _ => 0) (φ := fun t => t ^ 2 / 2) (ω := fun t => t) (α := fun _ => 1) zgled1 (fun _ _ => rfl) kv2
  (fun t => hasDerivAt_id' t) 1

/-- Preglednica, 5. vrstica: delci togega telesa imajo gibalne količine G i = m i v i, njihova skupna vrtilna količina je Jω.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tabela-gama
besedilo: »$G = mv$ | $\Gamma = J\omega$« -/
theorem tabela_gama {ι : Type} [Fintype ι] (m ρ β : ι → ℝ) (φ : ℝ → ℝ) (ω t : ℝ) (v G : ι → ℂ) (hφ : HasDerivAt φ ω t)
    (hv : ∀ i, HasDerivAt (fun s => toc (ρ i) (φ s + β i)) (v i) t) (hG : ∀ i, G i = m i • v i) :
    ∑ i, nav (toc (ρ i) (φ t + β i)) (G i) = (∑ i, m i * ρ i ^ 2) * ω := by
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by
    rw [hG]; exact gama (r := fun s => toc (ρ i) (φ s + β i)) (ρ := fun _ => ρ i) (φ := φ) (β := β i) (m i) (hasDerivAt_const t _) hφ (fun _ => rfl) (hv i)

example := tabela_gama (fun _ : Fin 1 => 2) (fun _ => 3) (fun _ => 0) (fun t => t ^ 2 / 2) 1 1 _ _ (kv2 1)
  (fun _ => toc_odvod (ρ := fun _ => 3) (hasDerivAt_const 1 _) (kv2 1)) (fun _ => rfl)

/-- Razlaga 1: obodna hitrost točke na razdalji r od osi (ω ≥ 0); kotna hitrost je za vse točke odvod istega kota.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#obodna-hitrost
besedilo: »Točka na razdalji $r$ od osi ima obodno hitrost $v = \omega r$.« -/
theorem obodna_hitrost (φ : ℝ → ℝ) (ω t r β : ℝ) (hφ : HasDerivAt φ ω t) (hω : 0 ≤ ω) (h1 : 0 ≤ r) :
    HasDerivAt (fun s => φ s + β) ω t ∧ ‖deriv (fun s => toc r (φ s + β)) t‖ = ω * r := by
  refine ⟨hφ.add_const β, ?_⟩
  rw [(toc_odvod (ρ := fun _ => r) (β := β) (hasDerivAt_const t r) hφ).deriv, norm_mul, Complex.norm_exp_ofReal_mul_I]
  simp [abs_of_nonneg h1, abs_of_nonneg hω]; ring

example := obodna_hitrost (fun t => 2 * t) 2 0 3 1 (((hasDerivAt_id' 0).const_mul 2).congr_deriv (by norm_num)) (by norm_num) (by norm_num)

/-- Razlaga 2: velikost vektorskega produkta; φ je kot med r in F, ročica pa najmanjša razdalja od osi do nosilke.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#navor
besedilo: »$$\vec{M} = \vec{r} \times \vec{F}, \qquad M = rF\sin\varphi = r_\perp F.$$« -/
theorem navor (r F : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica r F d) :
    ‖kr r F‖ = ‖r‖ * ‖F‖ * sin (InnerProductGeometry.angle r F) ∧ ‖kr r F‖ = d * ‖F‖ := ⟨kr_norm r F, kr_rocica r F hF d hd⟩

example := navor (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) _ (fun h => by simpa using congrArg (fun x : V => x 1) h)
  (rocica _ _ (fun h => by simpa using congrArg (fun x : V => x 1) h))

/-- Razlaga 2: ročica je natanko r sin φ, najmanjša razdalja od osi do točk nosilke.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#rocica
besedilo: »$r_\perp = r\sin\varphi$ pa **ročica**: pravokotna razdalja od osi do nosilke sile.« -/
theorem rocica_sin (r F : V) (hF : F ≠ 0) (d : ℝ) : Rocica r F d ↔ d = ‖r‖ * sin (InnerProductGeometry.angle r F) :=
  ⟨fun h => h.unique (rocica r F hF), fun h => h ▸ rocica r F hF⟩

example := rocica_sin (WithLp.toLp 2 ![1, 0, 0]) (WithLp.toLp 2 ![0, 1, 0]) (fun h => by simpa using congrArg (fun x : V => x 1) h) 1

/-- Razlaga 2: če nosilka r + tF vsebuje izhodišče, je navor nič; če seka os skozi izhodišče s smerjo e, je nič komponenta navora vzdolž osi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#skozi-os
besedilo: »Sila, katere nosilka gre skozi os, nima navora.« -/
theorem skozi_os : (∀ r F : V, (∃ t : ℝ, r + t • F = 0) → kr r F = 0) ∧
    ∀ (e r F : V) (t c : ℝ), r + t • F = c • e → inner ℝ e (kr r F) = 0 := by
  refine ⟨fun r F ⟨t, h⟩ => ?_, fun e r F t c h => ?_⟩
  swap
  · rw [eq_sub_of_add_eq h]
    simp [kr_apply, crossProduct, PiLp.inner_apply, Fin.sum_univ_three]; ring
  rw [eq_neg_of_add_eq_zero_left h, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, kr_self]; simp

example := skozi_os.1 (WithLp.toLp 2 ![-3, 0, 0]) (WithLp.toLp 2 ![1, 0, 0]) ⟨3, by ext i; fin_cases i <;> simp⟩
example := skozi_os.2 (WithLp.toLp 2 ![0, 0, 1]) (WithLp.toLp 2 ![-3, 0, 2]) (WithLp.toLp 2 ![1, 0, 0]) 3 2 (by ext i; fin_cases i <;> simp)

/-! ## Vztrajnostni moment -/

/-- Razlaga 3: kinetična energija delcev s hitrostmi v i = ω r i.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kineticna
besedilo: »$W_k = \sum\tfrac{1}{2}m_iv_i^2 = \tfrac{1}{2}\left(\sum m_ir_i^2\right)\omega^2$« -/
theorem kineticna {ι : Type} [Fintype ι] (m r v : ι → ℝ) (ω : ℝ) (hv : ∀ i, v i = ω * r i) :
    ∑ i, 1 / 2 * m i * v i ^ 2 = 1 / 2 * (∑ i, m i * r i ^ 2) * ω ^ 2 := by
  rw [Finset.mul_sum, Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by rw [hv i]; ring

example := kineticna (fun _ : Fin 2 => 2) (![1, 3]) (![5, 15]) 5 (by intro i; fin_cases i <;> norm_num)

/-- Razlaga 3: J je edino število, pri katerem je kinetična energija za vsak ω enaka ½Jω²: za delce vsota, za porazdelitev mase μ po telesu (r je
razdalja od osi) integral po masi, če je ρ² integrabilna.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-definicija
besedilo: »$$J = \sum_i m_ir_i^2 \quad\text{oziroma}\quad J = \int r^2\,\mathrm{d}m.$$« -/
theorem j_definicija {ι : Type} [Fintype ι] (m r : ι → ℝ) (μ : MeasureTheory.Measure V) (ρ : V → ℝ) (J : ℝ)
    (_hμ : MeasureTheory.Integrable (fun x => ρ x ^ 2) μ) :
    ((∀ ω : ℝ, ∑ i, 1 / 2 * m i * (ω * r i) ^ 2 = 1 / 2 * J * ω ^ 2) ↔ J = ∑ i, m i * r i ^ 2) ∧
      ((∀ ω : ℝ, ∫ x, 1 / 2 * (ω * ρ x) ^ 2 ∂μ = 1 / 2 * J * ω ^ 2) ↔ J = ∫ x, ρ x ^ 2 ∂μ) := by
  have e : ∀ ω : ℝ, ∫ x, 1 / 2 * (ω * ρ x) ^ 2 ∂μ = 1 / 2 * (∫ x, ρ x ^ 2 ∂μ) * ω ^ 2 := fun ω => by
    rw [show (fun x => 1 / 2 * (ω * ρ x) ^ 2) = fun x => 1 / 2 * ω ^ 2 * ρ x ^ 2 by funext x; ring, MeasureTheory.integral_const_mul]; ring
  constructor
  · constructor
    · intro h; have := h 1; rw [kineticna m r _ 1 fun _ => rfl] at this; linarith
    · rintro rfl ω; exact kineticna m r _ ω fun _ => rfl
  · constructor
    · intro h; have := h 1; rw [e] at this; linarith
    · rintro rfl ω; exact e ω

example := j_definicija (![2, 3]) (![1, 4]) (MeasureTheory.Measure.dirac (0 : V)) (fun _ => 2) 50 (MeasureTheory.integrable_const _)

/-- Preglednica J: obroč.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-obroc
besedilo: »| tanek obroč, polmer $R$ | skozi središče, pravokotno | $mR^2$ |« -/
theorem j_obroc (m R : ℝ) : Jobroc m R = m * R ^ 2 := jobroc m R

/-- Preglednica J: poln valj, integral po lupinah.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-valj
besedilo: »| poln valj (kolut), polmer $R$ | geometrijska os | $\tfrac{1}{2}mR^2$ |« -/
theorem j_valj (m R : ℝ) (hR : 0 < R) : Jkolut m R = 1 / 2 * m * R ^ 2 := jkolut m R hR

example := j_valj 2 3 (by norm_num)

/-- Preglednica J: krogla, integral po rezinah.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-krogla
besedilo: »| polna krogla, polmer $R$ | skozi središče | $\tfrac{2}{5}mR^2$ |« -/
theorem j_krogla (m R : ℝ) (hR : 0 < R) : Jkrogla m R = 2 / 5 * m * R ^ 2 := jkrogla m R hR

example := j_krogla 2 3 (by norm_num)

/-- Preglednica J: palica, os skozi središče.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-palica
besedilo: »| tanka palica, dolžina $l$ | skozi središče, pravokotno | $\tfrac{1}{12}ml^2$ |« -/
theorem j_palica (m l : ℝ) (hl : 0 < l) : Jpalica m l 0 = 1 / 12 * m * l ^ 2 := by rw [jpalica m l 0 hl]; ring

example := j_palica 2 3 (by norm_num)

/-- Preglednica J: palica, os skozi eno ali drugo krajišče.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#j-krajisce
besedilo: »| tanka palica, dolžina $l$ | skozi krajišče, pravokotno | $\tfrac{1}{3}ml^2$ |« -/
theorem j_krajisce (m l : ℝ) (hl : 0 < l) : Jpalica m l (l / 2) = 1 / 3 * m * l ^ 2 ∧ Jpalica m l (-(l / 2)) = 1 / 3 * m * l ^ 2 := by
  rw [jpalica m l _ hl, jpalica m l _ hl]; constructor <;> ring

example := j_krajisce 2 3 (by norm_num)

/-- Primer izračuna: palica od 0 do l z dolžinsko gostoto λ = m/l.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#palica-integral
besedilo: »$J = \int_0^l x^2\lambda\,\mathrm{d}x = \lambda l^3/3 = \tfrac13 ml^2$.« -/
theorem palica_integral (m l lam : ℝ) (hl : 0 < l) (hlam : lam = m / l) :
    ∫ x in (0 : ℝ)..l, x ^ 2 * lam = lam * l ^ 3 / 3 ∧ lam * l ^ 3 / 3 = 1 / 3 * m * l ^ 2 := by
  constructor
  · rw [intervalIntegral.integral_mul_const, integral_pow]; norm_num; ring
  · rw [hlam]; field_simp

example := palica_integral 2 4 0.5 (by norm_num) (by norm_num)

/-- Steinerjev izrek za delce v ravnini, pravokotni na osi: T je masno središče (∑ m i (P i − T) = 0), a sled druge osi, d = |T − a|.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#steiner
besedilo: »$$J = J_{ms} + md^2.$$« -/
theorem steinerjev {ι E : Type} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ι → ℝ) (P : ι → E) (T a : E) (M d : ℝ)
    (hT : ∑ i, m i • (P i - T) = 0) (hM : M = ∑ i, m i) (hd : d = ‖T - a‖) : Jos m P a = Jos m P T + M * d ^ 2 := by
  rw [hM, hd]; exact steiner m P T a hT

example := steinerjev (fun _ : Fin 2 => 1) (![1, -1]) 0 (3 : ℝ) 2 3 (by simp) (by simp) (by simp)

/-- Dokaz Steinerjevega izreka: r i = d + r i', masno središče je izhodišče za r i'; razvoj vsote in srednji člen nič.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#steiner-dokaz
besedilo: »Potem je $\sum m_ir_i^2 = md^2 + 2\vec{d}\cdot\sum m_i\vec{r}_i\,' + \sum m_ir_i'^2$; srednji člen je nič, ker je po definiciji masnega središča $\sum m_i\vec{r}_i\,' = 0$.« -/
theorem steiner_dokaz {ι E : Type} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ι → ℝ) (r r' : ι → E) (d : E)
    (hr : ∀ i, r i = d + r' i) (hT : ∑ i, m i • r' i = 0) :
    ∑ i, m i * ‖r i‖ ^ 2 = (∑ i, m i) * ‖d‖ ^ 2 + 2 * inner ℝ d (∑ i, m i • r' i) + ∑ i, m i * ‖r' i‖ ^ 2 ∧
      2 * inner ℝ d (∑ i, m i • r' i) = 0 := by
  constructor
  · rw [inner_sum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [hr, norm_add_sq_real, real_inner_smul_right]; ring
  · rw [hT, inner_zero_right, mul_zero]

example := steiner_dokaz (fun _ : Fin 2 => 1) (![4, 2]) (![1, -1]) (3 : ℝ) (by intro i; fin_cases i <;> norm_num) (by simp)

/-- Posledica: J je okoli osi skozi masno središče najmanjši, enak pa le pri d = 0.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#najmanjsi
besedilo: »Posledica: med vsemi vzporednimi osmi ima telo najmanjši $J$ okoli osi skozi masno središče.« -/
theorem najmanjsi {ι E : Type} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ι → ℝ) (P : ι → E) (T : E)
    (hT : ∑ i, m i • (P i - T) = 0) (hM : 0 < ∑ i, m i) : ∀ a, Jos m P T ≤ Jos m P a ∧ (Jos m P a = Jos m P T ↔ a = T) := by
  intro a
  rw [steiner m P T a hT]
  constructor
  · nlinarith [sq_nonneg ‖T - a‖]
  · rw [add_eq_left, mul_eq_zero, or_iff_right hM.ne', sq_eq_zero_iff, norm_eq_zero, sub_eq_zero, eq_comm]

example := najmanjsi (fun _ : Fin 2 => 1) (![1, -1]) (0 : ℝ) (by simp) (by simp)

/-! ## Zakon vrtenja -/

/-- Osnovni zakon vrtenja: togo telo okoli nepremične osi, navori le zunanjih sil (tudi sile osi).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#zakon-vrtenja
besedilo: »$$\sum M = J\alpha.$$« -/
theorem zakon_vrtenja {ι : Type} [Fintype ι] {m ρ β : ι → ℝ} {φ ω α : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i) (φ t + β i)) (hφ : ∀ t, HasDerivAt φ (ω t) t)
    (hω : ∀ t, HasDerivAt ω (α t) t) (t : ℝ) : ∑ i, nav (r i t) (Z i t) = (∑ i, m i * ρ i ^ 2) * α t := togo h hr hφ hω t

example := zakon_vrtenja (ρ := fun _ => 3) (β := fun _ => 0) (φ := fun t => t ^ 2 / 2) (ω := fun t => t) (α := fun _ => 1) zgled1 (fun _ _ => rfl) kv2
  (fun t => hasDerivAt_id' t) 1

/-- Dokaz zakona vrtenja: a_t je komponenta drugega odvoda lege v smeri i e^{iθ} (tangenta); a_t = rα, sila F_t = m a_t, vsota r F_t je Jα.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#zakon-dokaz
besedilo: »tangentno velja $F_{i,t} = m_ia_{i,t} = m_ir_i\alpha$. Pomnožimo z $r_i$ in seštejemo: $\sum r_iF_{i,t} = \left(\sum m_ir_i^2\right)\alpha = J\alpha$.« -/
theorem zakon_dokaz {ι : Type} [Fintype ι] (m ρ β Ft : ι → ℝ) (φ ω : ℝ → ℝ) (α t : ℝ) (hφ : ∀ t, HasDerivAt φ (ω t) t) (hω : HasDerivAt ω α t)
    (hF : ∀ i, Ft i = m i * nav (toc 1 (φ t + β i)) (deriv (deriv fun s => toc (ρ i) (φ s + β i)) t)) :
    (∀ i, Ft i = m i * (ρ i * α)) ∧ ∑ i, ρ i * Ft i = (∑ i, m i * ρ i ^ 2) * α := by
  have a : ∀ i, Ft i = m i * (ρ i * α) := fun i => by
    have e : (deriv fun s => toc (ρ i) (φ s + β i)) = fun s => (((0 : ℝ) + ρ i * ω s * Complex.I) * Complex.exp ((φ s + β i : ℝ) * Complex.I)) :=
      funext fun s => (toc_odvod (ρ := fun _ => ρ i) (hasDerivAt_const s _) (hφ s)).deriv
    have d : HasDerivAt (fun s => ((0 : ℝ) + ρ i * ω s * Complex.I) * Complex.exp ((φ s + β i : ℝ) * Complex.I))
        ((((-(ρ i * ω t ^ 2) : ℝ) : ℂ) + (ρ i * α : ℝ) * Complex.I) * Complex.exp ((φ t + β i : ℝ) * Complex.I)) t := by
      have b := (((hφ t).add_const (β i)).ofReal_comp.mul_const Complex.I).cexp
      have a := ((hω.ofReal_comp.const_mul (ρ i : ℂ)).mul_const Complex.I).const_add (((0 : ℝ) : ℂ))
      refine (a.mul b).congr_deriv ?_
      push_cast
      linear_combination (ρ i * ω t ^ 2 * Complex.exp ((φ t + β i : ℂ) * Complex.I)) * Complex.I_sq
    have k := nav_toc 1 (φ t + β i) 1 (-(ρ i * ω t ^ 2)) (ρ i * α)
    rw [one_smul] at k
    rw [hF, e, d.deriv, k]; ring
  refine ⟨a, ?_⟩
  rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by rw [a]; ring

example := zakon_dokaz (fun _ : Fin 1 => 2) (fun _ => 3) (fun _ => 0) _ (fun t => t ^ 2 / 2) (fun t => t) 1 1 kv2 (hasDerivAt_id' 1) (fun _ => rfl)

/-- Dokaz zakona vrtenja: vsota navorov vseh notranjih sil je nič.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#notranji-navori
besedilo: »Notranje sile delujejo v parih, nasprotno enakih in na isti nosilki, zato je vsota njihovih navorov nič« -/
theorem notranji_navori {ι : Type} [Fintype ι] (r : ι → ℂ) (N : ι → ι → ℂ) (h3 : ∀ i j, N j i = -N i j)
    (hp : ∀ i j, ∃ k : ℝ, N i j = k • (r i - r j)) : ∑ i, ∑ j, nav (r i) (N i j) = 0 :=
  pari _ fun i j => by
    obtain ⟨k, hk⟩ := hp i j
    have : nav (r i - r j) (N i j) = 0 := by rw [hk, map_smul, nav_self, smul_zero]
    rw [map_sub, LinearMap.sub_apply] at this
    rw [h3 i j, map_neg, ← sub_eq_add_neg]; exact this

example := notranji_navori (![1, Complex.I]) (![![0, 1 - Complex.I], ![Complex.I - 1, 0]]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)
  (by intro i j; refine ⟨1, ?_⟩; fin_cases i <;> fin_cases j <;> simp)

/-- Premisli: obroč in kolut enake mase in polmera pri enakem navoru M: kolut ima dvakrat večji kotni pospešek.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#obroc-kolut
besedilo: »Obroč ima $J = mR^2$, kolut le $\tfrac{1}{2}mR^2$, ker je del njegove mase blizu osi. Pri enakem navoru ima kolut dvakrat večji kotni pospešek, čeprav sta kolesi enako težki.« -/
theorem obroc_kolut (m R M α₁ α₂ : ℝ) (hm : 0 < m) (hR : 0 < R) (h1 : M = Jobroc m R * α₁) (h2 : M = Jkolut m R * α₂) :
    Jobroc m R = m * R ^ 2 ∧ Jkolut m R = 1 / 2 * m * R ^ 2 ∧ α₂ = 2 * α₁ := by
  refine ⟨jobroc m R, jkolut m R hR, ?_⟩
  rw [jobroc] at h1; rw [jkolut m R hR] at h2
  have : m * R ^ 2 * (α₂ - 2 * α₁) = 0 := by linarith
  linarith [(mul_eq_zero.1 this).resolve_left (by positivity)]

example := obroc_kolut 1 1 1 1 2 (by norm_num) (by norm_num) (by rw [jobroc]; norm_num) (by rw [jkolut 1 1 one_pos]; norm_num)

/-! ## Energija in vrtilna količina -/

/-- Razlaga 5: iz M = J dω/dt sledi, da je delo ∫ M ω dt (dφ = ω dt) enako spremembi ½Jω².
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#delo-energija
besedilo: »iz $M = J\,\mathrm{d}\omega/\mathrm{d}t$ pa sledi $M\,\mathrm{d}\varphi = J\omega\,\mathrm{d}\omega$ (ker je $\mathrm{d}\varphi/\mathrm{d}t = \omega$) in po integraciji $A = \Delta\left(\tfrac12 J\omega^2\right)$.« -/
theorem delo_energija (J t₁ t₂ : ℝ) (φ ω α M : ℝ → ℝ) (hφ : ∀ t, HasDerivAt φ (ω t) t) (hω : ∀ t, HasDerivAt ω (α t) t)
    (hM : ∀ t, M t = J * α t) (hc : Continuous α) : (∀ t, M t * deriv φ t = J * ω t * deriv ω t) ∧
      ∫ t in t₁..t₂, M t * deriv φ t = 1 / 2 * J * ω t₂ ^ 2 - 1 / 2 * J * ω t₁ ^ 2 := by
  have e : ∀ t, M t * deriv φ t = J * ω t * deriv ω t := fun t => by rw [(hφ t).deriv, (hω t).deriv, hM]; ring
  refine ⟨e, ?_⟩
  have hcω : Continuous ω := continuous_iff_continuousAt.2 fun t => (hω t).continuousAt
  have d : ∀ t, HasDerivAt (fun t => 1 / 2 * J * ω t ^ 2) (M t * deriv φ t) t := fun t =>
    (((hω t).pow 2).const_mul (1 / 2 * J)).congr_deriv (by rw [e, (hω t).deriv]; push_cast; ring)
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) (Continuous.intervalIntegrable ?_ _ _)
  have : (fun t => M t * deriv φ t) = fun t => J * α t * ω t := by funext t; rw [hM, (hφ t).deriv]
  rw [this]; fun_prop

example := delo_energija 2 0 3 (fun t => t ^ 2 / 2) (fun t => t) (fun _ => 1) (fun _ => 2) kv2 (fun t => hasDerivAt_id' t) (by simp) (by fun_prop)

/-- Kotaljenje v desno s hitrostjo središča v in kotno hitrostjo ω v smeri urnega kazalca: delec na q (glede na masno središče) ima hitrost v − iωq,
stična točka je q = −iR. Energija vseh delcev je vsota obeh vrst; stična točka miruje natanko tedaj, ko je v = ωR.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kotaljenje-energija
besedilo: »$$W_k = \tfrac{1}{2}mv_{ms}^2 + \tfrac{1}{2}J_{ms}\omega^2, \qquad v_{ms} = \omega R.$$« -/
theorem kotaljenje_energija {ι : Type} [Fintype ι] (m : ι → ℝ) (q : ι → ℂ) (v ω R : ℝ) (hT : ∑ i, m i • (q i - 0) = 0) :
    ∑ i, 1 / 2 * m i * ‖(v : ℂ) - Complex.I * ω * q i‖ ^ 2 = 1 / 2 * (∑ i, m i) * v ^ 2 + 1 / 2 * Jos m q 0 * ω ^ 2 ∧
      ((v : ℂ) - Complex.I * ω * (-Complex.I * R) = 0 ↔ v = ω * R) := by
  constructor
  · have hy : ∑ i, m i * (q i).im = 0 := by
      have := congrArg Complex.im hT
      simpa using this
    have e : ∀ i, 1 / 2 * m i * ‖(v : ℂ) - Complex.I * ω * q i‖ ^ 2 =
        1 / 2 * m i * v ^ 2 + v * ω * (m i * (q i).im) + 1 / 2 * (m i * ‖q i - 0‖ ^ 2) * ω ^ 2 := fun i => by
      rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.normSq_apply]
      simp; ring
    rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hy, Jos, Finset.mul_sum,
      Finset.mul_sum, Finset.sum_mul, Finset.sum_mul, mul_zero, add_zero]
  · rw [show (v : ℂ) - Complex.I * ω * (-Complex.I * R) = ((v - ω * R : ℝ) : ℂ) by push_cast; linear_combination (ω * R : ℂ) * Complex.I_sq,
      Complex.ofReal_eq_zero, sub_eq_zero]

example := kotaljenje_energija (fun _ : Fin 2 => 1) (![1, -1]) 2 2 1 (by simp)

/-- Izpeljava: pri v = ωR je hitrost vsakega delca −iω(q − stična točka), torej vrtenje okoli stične točke z J = J_ms + mR²; energija je
½(J_ms + mR²)ω² in je enaka vsoti obeh vrst.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kotaljenje-izpeljava
besedilo: »v danem trenutku se telo vrti okoli stične točke, za katero je po Steinerjevem izreku $J = J_{ms} + mR^2$; zato je $W_k = \tfrac12(J_{ms} + mR^2)\omega^2$, z $\omega R = v_{ms}$ pa dobimo zgornji izraz.« -/
theorem kotaljenje_izpeljava {ι : Type} [Fintype ι] (m : ι → ℝ) (q : ι → ℂ) (v ω R M : ℝ) (hT : ∑ i, m i • (q i - 0) = 0) (hM : M = ∑ i, m i)
    (hv : ω * R = v) : (∀ i, (v : ℂ) - Complex.I * ω * q i = -Complex.I * ω * (q i - -Complex.I * R)) ∧
      Jos m q (-Complex.I * R) = Jos m q 0 + M * R ^ 2 ∧
      ∑ i, 1 / 2 * m i * ‖(v : ℂ) - Complex.I * ω * q i‖ ^ 2 = 1 / 2 * (Jos m q 0 + M * R ^ 2) * ω ^ 2 ∧
      1 / 2 * (Jos m q 0 + M * R ^ 2) * ω ^ 2 = 1 / 2 * M * v ^ 2 + 1 / 2 * Jos m q 0 * ω ^ 2 := by
  have a : 1 / 2 * (Jos m q 0 + M * R ^ 2) * ω ^ 2 = 1 / 2 * M * v ^ 2 + 1 / 2 * Jos m q 0 * ω ^ 2 := by rw [← hv]; ring
  refine ⟨fun i => ?_, ?_, ?_, a⟩
  · rw [← hv]; push_cast; linear_combination (ω * R : ℂ) * Complex.I_sq
  · rw [steiner m q 0 _ hT, hM]; simp
  · rw [(kotaljenje_energija m q v ω R hT).1, a, hM]

example := kotaljenje_izpeljava (fun _ : Fin 2 => 1) (![1, -1]) 2 2 1 2 (by simp) (by simp) (by norm_num)

/-- Razlaga 6: telo, simetrično glede na os z (za vsak delec na (x, y, z) je enako težek na (−x, −y, z)), ki se vrti z vektorjem ω = (0, 0, w):
hitrost delca je ω × r, vsota r × mv je Jω z J = ∑ m (x² + y²).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#gama-simetrijska
besedilo: »za togo telo, ki se vrti okoli simetrijske osi, pa $\vec{\Gamma} = J\vec{\omega}$.« -/
theorem gama_simetrijska {ι : Type} [Fintype ι] (m : ι → ℝ) (r : ι → Fin 3 → ℝ) (w : ℝ) (σ : Equiv.Perm ι) (hm : ∀ i, m (σ i) = m i)
    (hs : ∀ i, r (σ i) = ![-r i 0, -r i 1, r i 2]) :
    ∑ i, crossProduct (r i) (m i • crossProduct ![0, 0, w] (r i)) = (∑ i, m i * (r i 0 ^ 2 + r i 1 ^ 2)) • ![0, 0, w] := by
  have z : ∀ f : ι → ℝ, (∀ i, f (σ i) = -f i) → ∑ i, f i = 0 := fun f hf => by
    have := Equiv.sum_comp σ f
    rw [Finset.sum_congr rfl fun i _ => hf i, Finset.sum_neg_distrib] at this
    linarith
  have zx := z (fun i => m i * r i 0 * r i 2 * w) fun i => by simp only [hm, hs]; simp
  have zy := z (fun i => m i * r i 1 * r i 2 * w) fun i => by simp only [hm, hs]; simp
  ext j
  rw [Finset.sum_apply]
  fin_cases j
  · rw [Finset.sum_congr rfl fun i _ => show _ = -(m i * r i 0 * r i 2 * w) by simp [cross_apply]; ring, Finset.sum_neg_distrib, zx]; simp
  · rw [Finset.sum_congr rfl fun i _ => show _ = -(m i * r i 1 * r i 2 * w) by simp [cross_apply]; ring, Finset.sum_neg_distrib, zy]; simp
  · simp only [Pi.smul_apply, smul_eq_mul]
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by simp [cross_apply]; ring

example := gama_simetrijska (fun _ : Fin 2 => 1) (![![1, 2, 3], ![-1, -2, 3]]) 5 (Equiv.swap 0 1) (fun _ => rfl)
  (by intro i; fin_cases i <;> simp)

/-- Splošni zakon vrtenja za sistem delcev v prostoru (2. in 3. Newtonov zakon, notranji sili na isti nosilki): odvod skupne vrtilne količine je vsota
navorov zunanjih sil.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#splosni-zakon
besedilo: »$$\sum\vec{M} = \frac{\mathrm{d}\vec{\Gamma}}{\mathrm{d}t}.$$« -/
theorem splosni_zakon {ι : Type} [Fintype ι] {m : ι → ℝ} {r v a Z : ι → ℝ → V} {N : ι → ι → ℝ → V} (h : Sistem kr m r v a Z N) (t : ℝ) :
    HasDerivAt (fun s => ∑ i, kr (r i s) (m i • v i s)) (∑ i, kr (r i t) (Z i t)) t := vrtilna kr_self h t

example := splosni_zakon zgled3 1

/-- Dokaz za delec: odvod produkta, v × mv = 0 in F = ma.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#zakon-delec
besedilo: »$\dot{\vec{\Gamma}} = \dot{\vec{r}}\times m\vec{v} + \vec{r}\times m\dot{\vec{v}} = \vec{v}\times m\vec{v} + \vec{r}\times\vec{F} = \vec{M}$.« -/
theorem zakon_delec (m : ℝ) (r v : ℝ → V) (a F : V) (t : ℝ) (hr : ∀ s, HasDerivAt r (v s) s) (hv : HasDerivAt v a t) (hF : F = m • a) :
    deriv (fun s => kr (r s) (m • v s)) t = kr (deriv r t) (m • v t) + kr (r t) (m • deriv v t) ∧
      kr (deriv r t) (m • v t) + kr (r t) (m • deriv v t) = kr (v t) (m • v t) + kr (r t) F ∧
      kr (v t) (m • v t) + kr (r t) F = kr (r t) F := by
  refine ⟨?_, by rw [(hr t).deriv, hv.deriv, hF], by rw [map_smul, kr_self, smul_zero, zero_add]⟩
  rw [(hr t).deriv, hv.deriv]
  exact (bil kr (hr t) (hv.const_smul m)).deriv

example := zakon_delec 2 _ _ _ _ 1 (zgled3.lega 0) (zgled3.hitrost 0 1) rfl

/-- pomozno -/
theorem odvod_ro (t : ℝ) : HasDerivAt (fun t : ℝ => √(1 + t ^ 2)) (t / √(1 + t ^ 2)) t := by
  have := ((hasDerivAt_pow 2 t).const_add 1).sqrt (by positivity)
  refine this.congr_deriv ?_
  push_cast; field_simp

/-- Izrek o ohranitvi v ravnini: delci se smejo osi približevati (ρ i se spreminja zaradi notranjih sil), vrtijo se s skupnim ω; brez navora zunanjih
sil je Jω ob vseh časih enak in pri manjšem J je ω večji.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#ohranitev
besedilo: »Če je vsota navorov zunanjih sil enaka nič, je vrtilna količina sistema stalna. Za telo, ki okoli stalne osi spremeni vztrajnostni moment, velja $J_1\omega_1 = J_2\omega_2$. Telo, ki zmanjša vztrajnostni moment (drsalka pritegne roke), se zavrti hitreje.« -/
theorem ohranitev {ι : Type} [Fintype ι] {m β : ι → ℝ} {ρ ρ' : ι → ℝ → ℝ} {φ ω : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ} {J : ℝ → ℝ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i t) (φ t + β i)) (hρ : ∀ i t, HasDerivAt (ρ i) (ρ' i t) t)
    (hφ : ∀ t, HasDerivAt φ (ω t) t) (hZ : ∀ t, ∑ i, nav (r i t) (Z i t) = 0) (hJ : ∀ t, J t = ∑ i, m i * ρ i t ^ 2) (t₁ t₂ : ℝ) :
    ∑ i, nav (r i t₁) (m i • v i t₁) = ∑ i, nav (r i t₂) (m i • v i t₂) ∧ J t₁ * ω t₁ = J t₂ * ω t₂ ∧
      (0 < J t₂ → J t₂ < J t₁ → 0 < ω t₁ → ω t₁ < ω t₂) := by
  have e : J t₁ * ω t₁ = J t₂ * ω t₂ := by rw [hJ, hJ]; exact ohr h hr hρ hφ hZ t₁ t₂
  refine ⟨is_const_of_deriv_eq_zero (fun s => (vrtilna nav_self h s).differentiableAt)
    (fun s => by rw [(vrtilna nav_self h s).deriv, hZ]) t₁ t₂, e, fun h0 h1 h2 => ?_⟩
  by_contra hh
  nlinarith

example := (ohranitev (J := fun t => 2 * √(1 + t ^ 2) ^ 2) (β := fun _ => 0) zgled2 (fun _ t => premica t) (fun _ t => odvod_ro t)
  (fun t => hasDerivAt_arctan t) (by simp) (by simp) 1 0).2.2 (by simp) (by norm_num) (by norm_num)

/-! ## Ravnovesje -/

/-- Razlaga 7: togo telo (masa m, vztrajnostni moment J), ki na začetku miruje: ostane na miru natanko tedaj, ko sta vsoti zunanjih sil in navorov ves
čas nič (2. Newtonov zakon za masno središče x in zakon vrtenja za zasuk φ).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#ravnovesje
besedilo: »$$\sum\vec{F} = 0, \qquad \sum\vec{M} = 0.$$« -/
theorem ravnovesje (m J : ℝ) (x v a F : ℝ → V) (φ ω α M : ℝ → ℝ) (hm : m ≠ 0) (hJ : J ≠ 0) (h1 : ∀ t, HasDerivAt x (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) (h3 : ∀ t, HasDerivAt φ (ω t) t) (h4 : ∀ t, HasDerivAt ω (α t) t) (hF : ∀ t, F t = m • a t)
    (hM : ∀ t, M t = J * α t) (hv : v 0 = 0) (hω : ω 0 = 0) :
    (∀ t, F t = 0 ∧ M t = 0) ↔ ∀ t, x t = x 0 ∧ φ t = φ 0 := by
  constructor
  · intro h t
    have ha : ∀ t, a t = 0 := fun t => by have := (h t).1; rw [hF] at this; exact (smul_eq_zero.1 this).resolve_left hm
    have hα : ∀ t, α t = 0 := fun t => by have := (h t).2; rw [hM] at this; exact (mul_eq_zero.1 this).resolve_left hJ
    have v0 : ∀ t, v t = 0 := fun t => by
      rw [← hv]; exact is_const_of_deriv_eq_zero (fun s => (h2 s).differentiableAt) (fun s => by rw [(h2 s).deriv, ha]) t 0
    have w0 : ∀ t, ω t = 0 := fun t => by
      rw [← hω]; exact is_const_of_deriv_eq_zero (fun s => (h4 s).differentiableAt) (fun s => by rw [(h4 s).deriv, hα]) t 0
    exact ⟨is_const_of_deriv_eq_zero (fun s => (h1 s).differentiableAt) (fun s => by rw [(h1 s).deriv, v0]) t 0,
      is_const_of_deriv_eq_zero (fun s => (h3 s).differentiableAt) (fun s => by rw [(h3 s).deriv, w0]) t 0⟩
  · intro h t
    have ex : x = fun _ => x 0 := funext fun t => (h t).1
    have ep : φ = fun _ => φ 0 := funext fun t => (h t).2
    have v0 : v = fun _ => 0 := funext fun t => by have := h1 t; rw [ex] at this; exact this.unique (hasDerivAt_const t _)
    have w0 : ω = fun _ => 0 := funext fun t => by have := h3 t; rw [ep] at this; exact this.unique (hasDerivAt_const t _)
    have a0 : a t = 0 := by have := h2 t; rw [v0] at this; exact this.unique (hasDerivAt_const t _)
    have b0 : α t = 0 := by have := h4 t; rw [w0] at this; exact this.unique (hasDerivAt_const t _)
    rw [hF, hM, a0, b0]; simp

example := ravnovesje 2 3 (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun t => t ^ 2 / 2) (fun t => t) (fun _ => 1) (fun _ => 3) (by norm_num)
  (by norm_num) (fun t => hasDerivAt_const t _) (fun t => hasDerivAt_const t _) kv2 (fun t => hasDerivAt_id' t) (by simp) (by simp) rfl rfl

/-- Razlaga 7: vsota navorov glede na točko a, ko je vsota sil nič.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#izbira-tocke
besedilo: »če je $\sum\vec{F} = 0$, je vsota navorov glede na točko $\vec{a}$ enaka $\sum(\vec{r}_i - \vec{a})\times\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i - \vec{a}\times\sum\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i$, torej neodvisna od izbire točke.« -/
theorem izbira_tocke {ι : Type} [Fintype ι] (r F : ι → V) (hF : ∑ i, F i = 0) (a : V) :
    ∑ i, kr (r i - a) (F i) = ∑ i, kr (r i) (F i) - kr a (∑ i, F i) ∧
      ∑ i, kr (r i) (F i) - kr a (∑ i, F i) = ∑ i, kr (r i) (F i) := by
  constructor
  · rw [map_sum, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun i _ => by rw [map_sub, LinearMap.sub_apply]
  · rw [hF, map_zero, sub_zero]

example := izbira_tocke (fun _ : Fin 2 => WithLp.toLp 2 (![1, 2, 3])) (![WithLp.toLp 2 (![1, 0, 0]), -WithLp.toLp 2 (![1, 0, 0])])
  (by simp) (WithLp.toLp 2 (![1, 0, 0]))

/-- Razlaga 7: sila, ki prijemlje v izbrani točki, glede nanjo nima navora.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#izbira-neznana
besedilo: »skozi katero gre neznana sila, ker ta potem nima navora.« -/
theorem izbira_neznana (a F : V) : kr (a - a) F = 0 := by simp

/-- Razlaga 8: vrv se s koluta odvija brez drsenja, pot vrvi je Rφ; dvakratni odvod da a = αR.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#vez-vrvi
besedilo: »$a = \alpha R$ za vrv, ki ne drsi po kolutu« -/
theorem vez_vrvi (R : ℝ) (x v φ ω : ℝ → ℝ) (a α t : ℝ) (hx : ∀ s, x s = R * φ s) (h1 : ∀ s, HasDerivAt x (v s) s) (h2 : HasDerivAt v a t)
    (h3 : ∀ s, HasDerivAt φ (ω s) s) (h4 : HasDerivAt ω α t) : a = α * R := by
  obtain rfl : x = fun s => R * φ s := funext hx
  obtain rfl : v = fun s => R * ω s := funext fun s => (h1 s).unique ((h3 s).const_mul R)
  rw [h2.unique (h4.const_mul R)]; ring

example := vez_vrvi 2 (fun s => 2 * (s ^ 2 / 2)) (fun s => 2 * s) (fun s => s ^ 2 / 2) (fun s => s) 2 1 3 (fun _ => rfl) (fun s => (kv2 s).const_mul 2)
  (((hasDerivAt_id' 3).const_mul 2).congr_deriv (by norm_num)) kv2 (hasDerivAt_id' 3)

/-! ## Primer 1 -/

/-- Primer 1, obrazec: ročaj leži v smeri x, sila velikosti F pod kotom φ glede nanj.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer1-obrazec
besedilo: »$M = rF\sin\varphi$« -/
theorem primer1_obrazec (r F p : ℝ) : nav (r : ℂ) (toc F p) = r * F * sin p := nav_polar r F p

/-- Primer 1, korak 1: ročica sile 80 N pod kotom 60° v točki 0,25 m od osi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer1-rocica
besedilo: »Šteje le pravokotna razdalja od osi do nosilke sile, zato je ročica $r_\perp = r\sin\varphi = 0{,}25\,\mathrm{m} \cdot \sin 60^\circ \approx 0{,}217\,\mathrm{m}$.« -/
theorem primer1_rocica : Rocica ((0.25 : ℝ) : ℂ) (toc 80 (st 60)) (0.25 * sin (st 60)) ∧ |0.25 * sin (st 60) - 0.217| < 0.0005 := by
  have h := pi_pos
  refine ⟨rocica_polar 0.25 80 (st 60) (by norm_num) (by norm_num) (by unfold st; positivity) (by unfold st; linarith), ?_⟩
  have := abs_lt.1 kor3
  rw [sin60, abs_lt]; constructor <;> linarith

/-- Primer 1, korak 3: pri pravem kotu 20 N m, pri nobenem kotu več.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer1-najvec
besedilo: »Pri pravokotni sili bi bil navor $0{,}25 \cdot 80\,\mathrm{N\,m} = 20\,\mathrm{N\,m}$, kar je največ, kar lahko s to silo dosežemo.« -/
theorem primer1_najvec : nav ((0.25 : ℝ) : ℂ) (toc 80 (st 90)) = 20 ∧ (0.25 * 80 : ℝ) = 20 ∧ ∀ p : ℝ, nav ((0.25 : ℝ) : ℂ) (toc 80 p) ≤ 20 := by
  refine ⟨?_, by norm_num, fun p => ?_⟩
  · rw [nav_polar, show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]; norm_num
  · rw [nav_polar]; linarith [sin_le_one p]

/-- Primer 1, odgovor (natančna vrednost je 10√3).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer1-odgovor
besedilo: »navor na matico je približno $17{,}3\,\mathrm{N\,m}$.« -/
theorem primer1_odgovor : nav ((0.25 : ℝ) : ℂ) (toc 80 (st 60)) = 10 * √3 ∧ |nav ((0.25 : ℝ) : ℂ) (toc 80 (st 60)) - 17.3| < 0.05 := by
  have e : nav ((0.25 : ℝ) : ℂ) (toc 80 (st 60)) = 10 * √3 := by rw [nav_polar, sin60]; ring
  have := abs_lt.1 kor3
  exact ⟨e, by rw [e, abs_lt]; constructor <;> linarith⟩

/-! ## Primer 2 -/

/-- Primer 2, obrazec: iz enačb za utež, kolut in vez sledi pospešek; pri gibanju iz mirovanja je v² = 2ah.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-obrazec
besedilo: »Utež: $mg - F_v = ma$. Kolut: $F_vR = J\alpha$. Vez: $a = \alpha R$. Sledi $a = \dfrac{mg}{m + J/R^2}$; $v^2 = 2ah$.« -/
theorem primer2_obrazec (m g J R a al Fv : ℝ) (s v : ℝ → ℝ) (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R) (h1 : m * g - Fv = m * a) (h2 : Fv * R = J * al)
    (h3 : a = al * R) (hs : IzMirovanja a s v) : a = m * g / (m + J / R ^ 2) ∧ ∀ t, v t ^ 2 = 2 * a * s t :=
  ⟨((utez_iff hm hJ hR).1 ⟨h1, h2, h3⟩).1, fun t => (iz_mir hs t).1⟩

example := primer2_obrazec 1 10 1 1 5 5 5 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (iz_mir_zgled 5)

/-- pomozno -/
theorem p2 {a al Fv : ℝ} : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv ↔ a = 2.4525 ∧ Fv = 3.67875 ∧ al = 24.525 := by
  rw [utez_iff (by norm_num) (by rw [jkolut 3 0.1 (by norm_num)]; norm_num) (by norm_num), jkolut 3 0.1 (by norm_num)]
  constructor
  · rintro ⟨rfl, rfl, rfl⟩; norm_num
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Primer 2, korak 1: vztrajnostni moment koluta (integral) in J/R².
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-j
besedilo: »$J = \tfrac{1}{2} \cdot 3{,}0\,\mathrm{kg} \cdot (0{,}10\,\mathrm{m})^2 = 0{,}015\,\mathrm{kg\,m^2}$, torej $J/R^2 = 1{,}5\,\mathrm{kg}$.« -/
theorem primer2_j : Jkolut 3 0.1 = 1 / 2 * 3 * 0.1 ^ 2 ∧ (1 / 2 * 3 * 0.1 ^ 2 : ℝ) = 0.015 ∧ Jkolut 3 0.1 / 0.1 ^ 2 = 1.5 := by
  rw [jkolut _ _ (by norm_num)]; norm_num

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-izlocitev
besedilo: »Iz enačbe za kolut in vezi: $F_v = J\alpha/R = (J/R^2)\,a$. Vstavimo v enačbo za utež: $mg = (m + J/R^2)\,a$.« -/
theorem primer2_izlocitev (m g J R a al Fv : ℝ) (hR : 0 < R) (h : Utez m g J R a al Fv) :
    Fv = J * al / R ∧ Fv = J / R ^ 2 * a ∧ m * g = (m + J / R ^ 2) * a := by
  have e1 : Fv = J * al / R := by rw [eq_div_iff hR.ne', h.kolut]
  have e2 : Fv = J / R ^ 2 * a := by rw [e1, h.vez]; field_simp
  exact ⟨e1, e2, by linarith [h.utez]⟩

example := primer2_izlocitev 0.5 9.81 (Jkolut 3 0.1) 0.1 _ _ _ (by norm_num) (p2.2 ⟨rfl, rfl, rfl⟩)

/-- Primer 2, korak 3.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-pospesek
besedilo: »Pospešek: $a = \dfrac{0{,}50 \cdot 9{,}81}{0{,}50 + 1{,}5}\,\mathrm{m/s^2} \approx 2{,}45\,\mathrm{m/s^2}$.« -/
theorem primer2_pospesek (a al Fv : ℝ) (h : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv) :
    a = 0.5 * 9.81 / (0.5 + 1.5) ∧ |a - 2.45| < 0.005 := by
  rw [(p2.1 h).1, abs_lt]; norm_num

example := primer2_pospesek _ _ _ (p2.2 ⟨rfl, rfl, rfl⟩)

/-- Primer 2, korak 4: sila iz enačbe za utež, zaokroženi račun, in primerjava s težo (4,905 ≈ 4,91).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-sila
besedilo: »Sila vrvice iz enačbe za utež: $F_v = m(g - a) = 0{,}50\,\mathrm{kg} \cdot (9{,}81 - 2{,}45)\,\mathrm{m/s^2} \approx 3{,}68\,\mathrm{N}$, kar je manj od teže uteži ($4{,}91\,\mathrm{N}$).« -/
theorem primer2_sila (a al Fv : ℝ) (h : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv) :
    Fv = 0.5 * (9.81 - a) ∧ |(0.5 * (9.81 - 2.45) : ℝ) - 3.68| < 0.005 ∧ |Fv - 3.68| < 0.005 ∧ Fv < 0.5 * 9.81 ∧
      |(0.5 * 9.81 : ℝ) - 4.91| ≤ 0.005 := by
  rw [(p2.1 h).1, (p2.1 h).2.1, abs_lt, abs_lt, abs_le]; norm_num

example := primer2_sila _ _ _ (p2.2 ⟨rfl, rfl, rfl⟩)

/-- pomozno -/
theorem p2v {a al Fv t : ℝ} {s v : ℝ → ℝ} (h : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv) (hs : IzMirovanja a s v) (ht : 0 ≤ t) (h1 : s t = 1) :
    v t = √4.905 := by
  rw [iz_mir_kor hs (by rw [(p2.1 h).1]; norm_num) ht, h1, (p2.1 h).1]; norm_num

/-- pomozno -/
theorem p2t : √(2 / 2.4525) ^ 2 = 2 / 2.4525 := Real.sq_sqrt (by norm_num)

/-- Primer 2, korak 5: ob času t je utež 1,0 m nižje.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-hitrost
besedilo: »hitrost po $1{,}0\,\mathrm{m}$: $v = \sqrt{2ah} = \sqrt{2 \cdot 2{,}45 \cdot 1{,}0}\,\mathrm{m/s} \approx 2{,}21\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (a al Fv t : ℝ) (s v : ℝ → ℝ) (h : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv) (hs : IzMirovanja a s v) (ht : 0 ≤ t)
    (h1 : s t = 1) : v t = √(2 * a * 1) ∧ |√(2 * 2.45 * 1) - 2.21| < 0.005 ∧ |v t - 2.21| < 0.005 := by
  refine ⟨by rw [iz_mir_kor hs (by rw [(p2.1 h).1]; norm_num) ht, h1], kor _ _ _ ?_ ?_ ?_ ?_, ?_⟩
  any_goals norm_num
  rw [p2v h hs ht h1]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := primer2_hitrost _ _ _ (√(2 / 2.4525)) _ _ (p2.2 ⟨rfl, rfl, rfl⟩) (iz_mir_zgled 2.4525) (by positivity)
  (by rw [p2t]; norm_num)

/-- Primer 2, korak 6: energija uteži in koluta ob spustu za 1,0 m je natanko mgh = 4,905 J (zapisano 4,91).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer2-energija
besedilo: »Preizkus z energijo: $mgh = 4{,}905\,\mathrm{J}$; $\tfrac{1}{2}mv^2 + \tfrac{1}{2}J(v/R)^2 \approx 1{,}23\,\mathrm{J} + 3{,}68\,\mathrm{J} = 4{,}91\,\mathrm{J}$.« -/
theorem primer2_energija (a al Fv t : ℝ) (s v : ℝ → ℝ) (h : Utez 0.5 9.81 (Jkolut 3 0.1) 0.1 a al Fv) (hs : IzMirovanja a s v) (ht : 0 ≤ t)
    (h1 : s t = 1) : (0.5 * 9.81 * 1 : ℝ) = 4.905 ∧ |1 / 2 * 0.5 * v t ^ 2 - 1.23| < 0.005 ∧
      |1 / 2 * Jkolut 3 0.1 * (v t / 0.1) ^ 2 - 3.68| < 0.005 ∧ (1.23 + 3.68 : ℝ) = 4.91 ∧
      1 / 2 * 0.5 * v t ^ 2 + 1 / 2 * Jkolut 3 0.1 * (v t / 0.1) ^ 2 = 4.905 := by
  rw [p2v h hs ht h1, jkolut _ _ (by norm_num), div_pow, Real.sq_sqrt (by norm_num), abs_lt, abs_lt]; norm_num

example := primer2_energija _ _ _ (√(2 / 2.4525)) _ _ (p2.2 ⟨rfl, rfl, rfl⟩) (iz_mir_zgled 2.4525) (by positivity)
  (by rw [p2t]; norm_num)

/-! ## Primer 3: vrtljivi stol -/

/-- Primer 3, obrazec: telo z J₁, ω₁ preide brez zunanjega navora v J₃, ω₃ (vrtilna količina Γ ostane); energija je Γ²/(2J), delo je njena
sprememba.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-obrazec
besedilo: »$W_k = \tfrac{1}{2}J\omega^2 = \dfrac{\Gamma^2}{2J}$, $A = \dfrac{\Gamma^2}{2}\left(\dfrac{1}{J_3} - \dfrac{1}{J_1}\right)$« -/
theorem primer3_obrazec (J₁ J₃ ω₁ ω₃ G : ℝ) (h1 : 0 < J₁) (h3 : 0 < J₃) (e1 : G = J₁ * ω₁) (e3 : G = J₃ * ω₃) :
    1 / 2 * J₁ * ω₁ ^ 2 = G ^ 2 / (2 * J₁) ∧ 1 / 2 * J₃ * ω₃ ^ 2 - 1 / 2 * J₁ * ω₁ ^ 2 = G ^ 2 / 2 * (1 / J₃ - 1 / J₁) := by
  have a : 1 / 2 * J₁ * ω₁ ^ 2 = G ^ 2 / (2 * J₁) := by rw [e1]; field_simp
  have b : 1 / 2 * J₃ * ω₃ ^ 2 = G ^ 2 / (2 * J₃) := by rw [e3]; field_simp
  exact ⟨a, by rw [a, b]; field_simp⟩

example := primer3_obrazec 6 2 1 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2: iz ohranitve Γ = Jω z ω = 2πν.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-frekvenca
besedilo: »$\nu_2 = \nu_1 J_1/J_2 = 0{,}50\,\mathrm{s^{-1}} \cdot 6{,}0/2{,}0 = 1{,}5\,\mathrm{s^{-1}}$.« -/
theorem primer3_frekvenca (n₂ : ℝ) : 6 * (2 * π * 0.5) = 2 * (2 * π * n₂) ↔ n₂ = 0.5 * 6 / 2 ∧ n₂ = 1.5 := by
  have := pi_pos
  constructor
  · intro h
    have e : π * (n₂ - 1.5) = 0 := by linarith
    have := (mul_eq_zero.1 e).resolve_left pi_ne_zero
    constructor <;> linarith
  · rintro ⟨-, rfl⟩; ring

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-omega
besedilo: »$\omega_1 = 2\pi \cdot 0{,}50\,\mathrm{s^{-1}} = \pi\,\mathrm{s^{-1}} \approx 3{,}14\,\mathrm{s^{-1}}$, $\omega_2 = 3\pi\,\mathrm{s^{-1}} \approx 9{,}42\,\mathrm{s^{-1}}$.« -/
theorem primer3_omega : 2 * π * 0.5 = π ∧ |π - 3.14| < 0.005 ∧ 2 * π * 1.5 = 3 * π ∧ |3 * π - 9.42| < 0.005 := by
  have := pi_meji
  refine ⟨by ring, ?_, by ring, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith

/-- Primer 3, korak 4, prva energija: s 3,14 in z natančnim ω₁ = π.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-wk1
besedilo: »$W_{k1} = \tfrac{1}{2} \cdot 6{,}0 \cdot 3{,}14^2\,\mathrm{J} \approx 29{,}6\,\mathrm{J}$« -/
theorem primer3_wk1 : |(1 / 2 * 6 * 3.14 ^ 2 : ℝ) - 29.6| < 0.05 ∧ |1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 29.6| < 0.05 := by
  have := pi_kv
  constructor
  · rw [abs_lt]; norm_num
  · rw [show 1 / 2 * 6 * (2 * π * 0.5) ^ 2 = 3 * π ^ 2 by ring, abs_lt]; constructor <;> linarith

/-- Primer 3, korak 5: razlika energij pri ω₁ = 2π·0,50 in ω₂ iz ohranitve; faktor J₁/J₂ velja splošno.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-faktor
besedilo: »Kinetična energija se je povečala za približno $59{,}2\,\mathrm{J}$. Ker je $W_k = \Gamma^2/(2J)$ in se $\Gamma$ ohranja, se energija poveča za faktor $J_1/J_2 = 3$.« -/
theorem primer3_faktor (ω₁ ω₂ : ℝ) (h1 : ω₁ = 2 * π * 0.5) (h : 6 * ω₁ = 2 * ω₂) :
    |1 / 2 * 2 * ω₂ ^ 2 - 1 / 2 * 6 * ω₁ ^ 2 - 59.2| < 0.05 ∧ 1 / 2 * 2 * ω₂ ^ 2 = 3 * (1 / 2 * 6 * ω₁ ^ 2) ∧ (6 / 2 : ℝ) = 3 ∧
      ∀ J₁ J₂ w₁ w₂ : ℝ, 0 < J₁ → 0 < J₂ → J₁ * w₁ = J₂ * w₂ →
        1 / 2 * J₁ * w₁ ^ 2 = (J₁ * w₁) ^ 2 / (2 * J₁) ∧ 1 / 2 * J₂ * w₂ ^ 2 = J₁ / J₂ * (1 / 2 * J₁ * w₁ ^ 2) := by
  have := pi_kv
  have e : ω₂ = 3 * π := by rw [h1] at h; linarith
  refine ⟨?_, by rw [e, h1]; ring, by norm_num, fun J₁ J₂ w₁ w₂ a b h => ⟨by field_simp, ?_⟩⟩
  · rw [e, h1, show 1 / 2 * 2 * (3 * π) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 59.2 = 6 * π ^ 2 - 59.2 by ring, abs_lt]
    constructor <;> linarith
  · have : w₂ = J₁ * w₁ / J₂ := by rw [eq_div_iff b.ne']; linarith
    rw [this]; field_simp

example := (primer3_faktor _ (3 * π) rfl (by ring)).2.2.2 6 2 1 3 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 6.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-obratno
besedilo: »iz $J_1\nu_1 = J_3\nu_3$ je $J_3 = 6{,}0 \cdot 0{,}50/2{,}0\,\mathrm{kg\,m^2} = 1{,}5\,\mathrm{kg\,m^2}$.« -/
theorem primer3_obratno (J₃ : ℝ) : 6 * (2 * π * 0.5) = J₃ * (2 * π * 2) ↔ J₃ = 6 * 0.5 / 2 ∧ J₃ = 1.5 := by
  have := pi_pos
  constructor
  · intro h
    have e : π * (J₃ - 1.5) = 0 := by linarith
    have := (mul_eq_zero.1 e).resolve_left pi_ne_zero
    constructor <;> linarith
  · rintro ⟨-, rfl⟩; ring

/-- Primer 3, korak 7: Γ = 6π, energija pri J₃ = 1,5 in delo kot razlika energij; tudi z zaokroženimi vmesnimi vrednostmi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-delo
besedilo: »$\Gamma = J_1\omega_1 = 6{,}0 \cdot \pi\,\mathrm{kg\,m^2/s} \approx 18{,}85\,\mathrm{kg\,m^2/s}$, $W_{k3} = \Gamma^2/(2J_3) = 18{,}85^2/3{,}0\,\mathrm{J} \approx 118{,}4\,\mathrm{J}$, zato $A = 118{,}4\,\mathrm{J} - 29{,}6\,\mathrm{J} \approx 88{,}8\,\mathrm{J}$.« -/
theorem primer3_delo (G : ℝ) (hG : G = 6 * π) : |G - 18.85| < 0.005 ∧ |(18.85 ^ 2 / 3 : ℝ) - 118.4| < 0.05 ∧
    |G ^ 2 / (2 * 1.5) - 118.4| < 0.05 ∧ |(118.4 - 29.6 : ℝ) - 88.8| < 0.05 ∧
    |1 / 2 * 1.5 * (2 * π * 2) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 88.8| < 0.05 := by
  have p := pi_kv
  have q := pi_meji
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [hG, abs_lt]; constructor <;> linarith
  · rw [hG, show (6 * π) ^ 2 / (2 * 1.5) = 12 * π ^ 2 by ring, abs_lt]; constructor <;> linarith
  · rw [show 1 / 2 * 1.5 * (2 * π * 2) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 88.8 = 9 * π ^ 2 - 88.8 by ring, abs_lt]
    constructor <;> linarith

example := primer3_delo _ rfl

/-- Primer 3, korak 7: delo Γ²/2·(1/J₃ − 1/J₁) je premica v 1/J₃; pri enakem dodatnem zmanjšanju J za e (J − 2e > 0) stane drugi korak več kot prvi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-raste
besedilo: »Delo raste kot $1/J_3$, zato vsako nadaljnje zmanjšanje $J$ stane več.« -/
theorem primer3_raste (G J e : ℝ) (hG : G ≠ 0) (he : 0 < e) (hJ : 0 < J - 2 * e) :
    G ^ 2 / 2 * (1 / (J - e) - 1 / J) < G ^ 2 / 2 * (1 / (J - 2 * e) - 1 / (J - e)) := by
  have h1 : 0 < J - e := by linarith
  have h2 : 0 < J := by linarith
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  rw [div_sub_div _ _ h1.ne' h2.ne', div_sub_div _ _ hJ.ne' h1.ne', div_lt_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_pos h1 (mul_pos he he)]

example := primer3_raste 2 5 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, odgovor: ω₁ = 2π·0,50, ω₂ in ω₃ iz ohranitve pri J₂ = 2,0 in J₃ = 1,5.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer3-odgovor
besedilo: »stol se vrti z $1{,}5$ obrata na sekundo, kinetična energija naraste z $29{,}6\,\mathrm{J}$ na $88{,}8\,\mathrm{J}$; razliko, približno $59\,\mathrm{J}$, opravijo študentove mišice, ko vlečejo uteži proti osi. Za $2{,}0$ obrata na sekundo bi moral $J$ zmanjšati na $1{,}5\,\mathrm{kg\,m^2}$ in opraviti približno $88{,}8\,\mathrm{J}$ dela.« -/
theorem primer3_odgovor (n₂ J₃ : ℝ) (h2 : 6 * (2 * π * 0.5) = 2 * (2 * π * n₂)) (h3 : 6 * (2 * π * 0.5) = J₃ * (2 * π * 2)) :
    n₂ = 1.5 ∧ |1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 29.6| < 0.05 ∧ |1 / 2 * 2 * (2 * π * n₂) ^ 2 - 88.8| < 0.05 ∧
      |1 / 2 * 2 * (2 * π * n₂) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 59| < 0.5 ∧ J₃ = 1.5 ∧
      |1 / 2 * J₃ * (2 * π * 2) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 88.8| < 0.05 := by
  have p := pi_kv
  rw [((primer3_frekvenca n₂).1 h2).2, ((primer3_obratno J₃).1 h3).2]
  refine ⟨rfl, primer3_wk1.2, ?_, ?_, rfl, (primer3_delo _ rfl).2.2.2.2⟩
  · rw [show 1 / 2 * 2 * (2 * π * 1.5) ^ 2 - 88.8 = 9 * π ^ 2 - 88.8 by ring, abs_lt]; constructor <;> linarith
  · rw [show 1 / 2 * 2 * (2 * π * 1.5) ^ 2 - 1 / 2 * 6 * (2 * π * 0.5) ^ 2 - 59 = 6 * π ^ 2 - 59 by ring, abs_lt]; constructor <;> linarith

example := primer3_odgovor 1.5 1.5 (by ring) (by ring)

/-! ## Primer 4: vrtljiva ploščad -/

/-- Primer 4, obrazec: enakomerno pospeševanje iz mirovanja, ω(τ) = ατ, v času t do 2πν.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer4-obrazec
besedilo: »$J_p = \tfrac{1}{2}m_pR^2$, $J = J_p + J_t$, $\omega = 2\pi\nu$, $\alpha = \omega/t$, $M = J\alpha$« -/
theorem primer4_obrazec (mp R Jt n t al : ℝ) (w : ℝ → ℝ) (hR : 0 < R) (ht : t ≠ 0) (h0 : w 0 = 0) (hw : ∀ τ, HasDerivAt w al τ)
    (h1 : w t = 2 * π * n) : Jkolut mp R = 1 / 2 * mp * R ^ 2 ∧ al = 2 * π * n / t ∧
      (Jkolut mp R + Jt) * al = (1 / 2 * mp * R ^ 2 + Jt) * (2 * π * n / t) := by
  have d : ∀ t, HasDerivAt (fun t => w t - al * t) 0 t := fun t =>
    ((hw t).sub ((hasDerivAt_id' t).const_mul al)).congr_deriv (by ring)
  have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
  simp only [h0, h1] at this
  have e : al = 2 * π * n / t := by rw [eq_div_iff ht]; linarith
  exact ⟨jkolut _ _ hR, e, by rw [jkolut _ _ hR, e]⟩

example := primer4_obrazec 1 1 1 1 1 (2 * π) (fun t => 2 * π * t) (by norm_num) (by norm_num) (by simp)
  (fun τ => ((hasDerivAt_id' τ).const_mul (2 * π)).congr_deriv (by ring)) (by ring)

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer4-ploscad
besedilo: »$J_p = 0{,}5 \cdot 0{,}80 \cdot 0{,}15^2\,\mathrm{kg\,m^2} = 0{,}0090\,\mathrm{kg\,m^2}$.« -/
theorem primer4_ploscad : Jkolut 0.8 0.15 = 0.5 * 0.8 * 0.15 ^ 2 ∧ (0.5 * 0.8 * 0.15 ^ 2 : ℝ) = 0.009 := by
  rw [jkolut _ _ (by norm_num)]; norm_num

/-- Primer 4, korak 2: delci ploščadi in telefona okoli iste osi; J je vsota obeh, tu 0,0092.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer4-vsota
besedilo: »Vztrajnostna momenta okoli iste osi se seštejeta: $J = 0{,}0090\,\mathrm{kg\,m^2} + 0{,}00020\,\mathrm{kg\,m^2} = 0{,}0092\,\mathrm{kg\,m^2}$.« -/
theorem primer4_vsota : (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (m r : ι → ℝ) (m' r' : κ → ℝ),
      ∑ i, Sum.elim m m' i * Sum.elim r r' i ^ 2 = ∑ i, m i * r i ^ 2 + ∑ i, m' i * r' i ^ 2) ∧
    Jkolut 0.8 0.15 + 2 * 10 ^ (-4 : ℤ) = 0.009 + 0.0002 ∧ (0.009 + 0.0002 : ℝ) = 0.0092 := by
  refine ⟨fun m r m' r' => by rw [Fintype.sum_sum_type]; simp, ?_, by norm_num⟩
  rw [jkolut _ _ (by norm_num)]; norm_num

/-- Primer 4, korak 3.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer4-omega
besedilo: »$\omega = 2\pi \cdot 0{,}25\,\mathrm{s^{-1}} \approx 1{,}57\,\mathrm{s^{-1}}$.« -/
theorem primer4_omega : |2 * π * 0.25 - 1.57| < 0.005 := by
  have := pi_meji; rw [abs_lt]; constructor <;> linarith

/-- Primer 4, rešitev: α = ω/t, navor, zaokroženi računi in delež telefona (2,2 % na celo mesto).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#primer4-navor
besedilo: »$\alpha = \omega/t = 1{,}57\,\mathrm{s^{-1}}/2{,}0\,\mathrm{s} \approx 0{,}785\,\mathrm{s^{-2}}$, $M = J\alpha = 0{,}0092\,\mathrm{kg\,m^2} \cdot 0{,}785\,\mathrm{s^{-2}} \approx 7{,}2 \cdot 10^{-3}\,\mathrm{N\,m}$. Telefon prispeva le okoli $2\,\%$ vztrajnostnega momenta« -/
theorem primer4_navor (al M : ℝ) (h1 : al = 2 * π * 0.25 / 2) (h2 : M = (Jkolut 0.8 0.15 + 2 * 10 ^ (-4 : ℤ)) * al) :
    |(1.57 / 2 : ℝ) - 0.785| < 0.0005 ∧ |al - 0.785| < 0.0005 ∧ |(0.0092 * 0.785 : ℝ) - 7.2 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧
      |M - 7.2 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧
      |2 * 10 ^ (-4 : ℤ) / (Jkolut 0.8 0.15 + 2 * 10 ^ (-4 : ℤ)) - 0.02| < 0.005 := by
  have := pi_meji
  rw [primer4_vsota.2.1, primer4_vsota.2.2] at *
  have e : al = π / 4 := by rw [h1]; ring
  refine ⟨by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num⟩
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [h2, e, abs_lt]; constructor <;> norm_num <;> linarith

example := primer4_navor _ _ rfl rfl

/-! ## Pogoste napake -/

/-- Napaka 1: sila vzdolž ročaja (kot 0) nima navora, čeprav je rF ≠ 0.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-kot
besedilo: »Sila vzdolž ročaja ključa nima navora.« -/
theorem napaka_kot (r F : ℝ) (hr : 0 < r) (hF : 0 < F) : nav (r : ℂ) (toc F 0) = 0 ∧ r * F ≠ 0 :=
  ⟨by rw [nav_polar, sin_zero, mul_zero], by positivity⟩

example := napaka_kot 1 2 (by norm_num) (by norm_num)

/-- Napaka 2: palica okoli krajišča.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-palica
besedilo: »$J$ je odvisen od izbire osi. Palica ima okoli krajišča štirikrat večji $J$ kot okoli središča.« -/
theorem napaka_palica (m l : ℝ) (hm : 0 < m) (hl : 0 < l) : Jpalica m l (l / 2) = 4 * Jpalica m l 0 ∧ Jpalica m l (l / 2) ≠ Jpalica m l 0 := by
  have : 0 < m * l ^ 2 := by positivity
  rw [jpalica m l _ hl, jpalica m l _ hl]
  exact ⟨by ring, fun h => by linarith⟩

example := napaka_palica 1 2 (by norm_num) (by norm_num)

/-- Napaka 3: utež na kolutu z J > 0: pospešek je manjši od g, sila manjša od mg.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-kolut
besedilo: »Pri uteži na vrvici, naviti na kolut, pospešek ni $g$ in sila vrvice ni $mg$« -/
theorem napaka_kolut (m g J R a al Fv : ℝ) (hm : 0 < m) (hg : 0 < g) (hJ : 0 < J) (hR : 0 < R) (h : Utez m g J R a al Fv) :
    a < g ∧ 0 < a ∧ Fv < m * g := by
  have h1 := ((utez_iff hm hJ.le hR).1 h).1
  have q : 0 < J / R ^ 2 := by positivity
  have ha : 0 < a := by rw [h1]; positivity
  refine ⟨?_, ha, ?_⟩
  · rw [h1, div_lt_iff₀ (by positivity)]; nlinarith
  · have := h.utez; nlinarith

example := napaka_kolut 0.5 9.81 (Jkolut 3 0.1) 0.1 _ _ _ (by norm_num) (by norm_num) (by rw [jkolut 3 0.1 (by norm_num)]; norm_num) (by norm_num)
  (p2.2 ⟨rfl, rfl, rfl⟩)

/-- pomozno -/
theorem dno_r {m R g h v c J : ℝ} (hm : 0 < m) (hR : 0 < R) (hg : 0 < g) (hh : 0 < h) (hc : 0 ≤ c) (hJ : J = c * m * R ^ 2)
    (H : Dno m J R g h v) : v = √(2 * g * h / (1 + c)) ∧ v ^ 2 = 2 * g * h / (1 + c) ∧ J / (m * R ^ 2) = c := by
  have e : J / (m * R ^ 2) = c := by rw [hJ]; field_simp
  have := (dno hm (by rw [hJ]; positivity) hR hg hh).1 H
  rw [e] at this
  exact ⟨this, by rw [this, Real.sq_sqrt (by positivity)], e⟩

/-- pomozno -/
theorem dno_obstaja (m R g h c J : ℝ) (hm : 0 < m) (hR : 0 < R) (hg : 0 < g) (hh : 0 < h) (hc : 0 ≤ c) (hJ : J = c * m * R ^ 2) :
    Dno m J R g h √(2 * g * h / (1 + c)) := by
  refine (dno hm (by rw [hJ]; positivity) hR hg hh).2 ?_
  rw [show J / (m * R ^ 2) = c by rw [hJ]; field_simp]

/-- pomozno -/
theorem dno_red {g h c c' v v' : ℝ} (hg : 0 < g) (hh : 0 < h) (hc : 0 ≤ c) (hcc : c < c') (h1 : v = √(2 * g * h / (1 + c)))
    (h2 : v' = √(2 * g * h / (1 + c'))) : v' < v := by
  rw [h1, h2]
  exact Real.sqrt_lt_sqrt (by have : 0 < 1 + c' := by linarith
                              positivity) (div_lt_div_of_pos_left (by positivity) (by linarith) (by linarith))

/-- Napaka 4: energija kotalečega se valja; po spustu za h ima manjšo hitrost v kot klada, ki drsi brez trenja (mgh = ½mu²).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-kotaljenje
besedilo: »Pri kotaljenju je $W_k = \tfrac{1}{2}mv^2 + \tfrac{1}{2}J\omega^2$, zato se valj po klancu spusti počasneje kot klada, ki drsi brez trenja.« -/
theorem napaka_kotaljenje (m R g h v u : ℝ) (hm : 0 < m) (hR : 0 < R) (hg : 0 < g) (hh : 0 < h) (H : Dno m (Jkolut m R) R g h v) (hu : 0 ≤ u)
    (hU : m * g * h = 1 / 2 * m * u ^ 2) : m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * Jkolut m R * (v / R) ^ 2 ∧ v < u := by
  refine ⟨dno_energija hm hR H, dno_red hg hh le_rfl (c' := 1 / 2) (by norm_num) ?_
    (dno_r hm hR hg hh (by norm_num) (by rw [jkolut m R hR]) H).1⟩
  have : u ^ 2 = 2 * g * h / (1 + 0) := by field_simp at hU ⊢; linarith
  rw [← this, Real.sqrt_sq hu]

example := napaka_kotaljenje 1 1 5 1 _ (√10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dno_obstaja 1 1 5 1 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkolut 1 1 one_pos)) (by positivity)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Napaka 5: J₁ ≠ J₂, Γ = J₁ω₁ = J₂ω₂ ≠ 0: kinetični energiji sta različni.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-energija
besedilo: »Ko se $J$ spremeni zaradi notranjih sil, se ohranja $\Gamma = J\omega$, kinetična energija pa se spremeni.« -/
theorem napaka_energija (J₁ J₂ ω₁ ω₂ : ℝ) (h1 : 0 < J₁) (h2 : 0 < J₂) (hJ : J₁ ≠ J₂) (hw : ω₁ ≠ 0) (h : J₁ * ω₁ = J₂ * ω₂) :
    1 / 2 * J₁ * ω₁ ^ 2 ≠ 1 / 2 * J₂ * ω₂ ^ 2 := by
  have : ω₂ = J₁ * ω₁ / J₂ := by rw [eq_div_iff h2.ne']; linarith
  rw [this]
  intro e
  field_simp at e
  exact hJ e.symm

example := napaka_energija 6 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 6: s frekvenco ν namesto ω = 2πν dobiš energijo, ki je (2π)²-krat premajhna, in hitrost, ki je 2π-krat premajhna.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#napaka-obrati
besedilo: »V $W_k = \tfrac{1}{2}J\omega^2$ in $v = \omega R$ vstavi $\omega$ v $\mathrm{s^{-1}}$ (rad/s), ne frekvence v obratih na sekundo.« -/
theorem napaka_obrati (J R n : ℝ) (hJ : 0 < J) (hR : 0 < R) (hn : 0 < n) :
    1 / 2 * J * (2 * π * n) ^ 2 = (2 * π) ^ 2 * (1 / 2 * J * n ^ 2) ∧ 1 / 2 * J * (2 * π * n) ^ 2 ≠ 1 / 2 * J * n ^ 2 ∧
      2 * π * n * R = 2 * π * (n * R) ∧ 2 * π * n * R ≠ n * R := by
  have := pi_gt_three
  have e1 : 1 / 2 * J * (2 * π * n) ^ 2 = (2 * π) ^ 2 * (1 / 2 * J * n ^ 2) := by ring
  have e2 : 2 * π * n * R = 2 * π * (n * R) := by ring
  have a : 0 < 1 / 2 * J * n ^ 2 := by positivity
  have b : 0 < n * R := by positivity
  refine ⟨e1, ?_, e2, ?_⟩
  · rw [e1]; intro h; nlinarith [sq_nonneg (2 * π - 1)]
  · rw [e2]; intro h; nlinarith

example := napaka_obrati 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek in izpit -/

/-- Povzetek, 1. alineja.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#povzetek-navor
besedilo: »Navor $\vec{M} = \vec{r}\times\vec{F}$, $M = r_\perp F$« -/
theorem povzetek_navor (r F : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica r F d) :
    kr r F = WithLp.toLp 2 ![r 1 * F 2 - r 2 * F 1, r 2 * F 0 - r 0 * F 2, r 0 * F 1 - r 1 * F 0] ∧ ‖kr r F‖ = d * ‖F‖ :=
  ⟨by rw [kr_apply, cross_apply], kr_rocica r F hF d hd⟩

example := povzetek_navor (WithLp.toLp 2 (![1, 0, 0])) (WithLp.toLp 2 (![0, 1, 0])) _ (fun h => by simpa using congrArg (fun x : V => x 1) h)
  (rocica _ _ (fun h => by simpa using congrArg (fun x : V => x 1) h))

/-- Povzetek, 2. alineja: homogena telesa in Steiner za palico (integral okoli poljubne vzporedne osi na razdalji |a| od središča).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#povzetek-j
besedilo: »obroč $mR^2$, valj $\tfrac{1}{2}mR^2$, krogla $\tfrac{2}{5}mR^2$, palica $\tfrac{1}{12}ml^2$; Steiner $J = J_{ms} + md^2$« -/
theorem povzetek_j (m R l : ℝ) (hR : 0 < R) (hl : 0 < l) : Jobroc m R = m * R ^ 2 ∧ Jkolut m R = 1 / 2 * m * R ^ 2 ∧
    Jkrogla m R = 2 / 5 * m * R ^ 2 ∧ Jpalica m l 0 = 1 / 12 * m * l ^ 2 ∧ ∀ a, Jpalica m l a = Jpalica m l 0 + m * a ^ 2 :=
  ⟨jobroc m R, jkolut m R hR, jkrogla m R hR, j_palica m l hl, fun a => by rw [jpalica m l a hl, jpalica m l 0 hl]; ring⟩

example := povzetek_j 1 2 3 (by norm_num) (by norm_num)

/-- Povzetek, 3. alineja: togo telo okoli stalne osi in sistem delcev v prostoru.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#povzetek-zakon
besedilo: »Zakon vrtenja: $\sum M = J\alpha$, splošno $\sum\vec{M} = \mathrm{d}\vec{\Gamma}/\mathrm{d}t$.« -/
theorem povzetek_zakon {ι : Type} [Fintype ι] {m ρ β : ι → ℝ} {φ ω α : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ} {r' v' a' Z' : ι → ℝ → V}
    {N' : ι → ι → ℝ → V} (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i) (φ t + β i)) (hφ : ∀ t, HasDerivAt φ (ω t) t)
    (hω : ∀ t, HasDerivAt ω (α t) t) (h' : Sistem kr m r' v' a' Z' N') (t : ℝ) :
    ∑ i, nav (r i t) (Z i t) = (∑ i, m i * ρ i ^ 2) * α t ∧
      ∑ i, kr (r' i t) (Z' i t) = deriv (fun s => ∑ i, kr (r' i s) (m i • v' i s)) t :=
  ⟨togo h hr hφ hω t, (vrtilna kr_self h' t).deriv.symm⟩

example := povzetek_zakon (ρ := fun _ => 3) (β := fun _ => 0) (φ := fun t => t ^ 2 / 2) (ω := fun t => t) (α := fun _ => 1) zgled1 (fun _ _ => rfl) kv2
  (fun t => hasDerivAt_id' t) zgled3 1

/-- Povzetek, 5. alineja: vsota zunanjih navorov je ves čas nič, delci se smejo premikati proti osi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#povzetek-ohranitev
besedilo: »Vrtilna količina $\Gamma = J\omega$ se brez zunanjih navorov ohranja: $J_1\omega_1 = J_2\omega_2$.« -/
theorem povzetek_ohranitev {ι : Type} [Fintype ι] {m β : ι → ℝ} {ρ ρ' : ι → ℝ → ℝ} {φ ω : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i t) (φ t + β i)) (hρ : ∀ i t, HasDerivAt (ρ i) (ρ' i t) t)
    (hφ : ∀ t, HasDerivAt φ (ω t) t) (hZ : ∀ t, ∑ i, nav (r i t) (Z i t) = 0) (t₁ t₂ : ℝ) :
    ∑ i, nav (r i t₁) (m i • v i t₁) = (∑ i, m i * ρ i t₁ ^ 2) * ω t₁ ∧
      (∑ i, m i * ρ i t₁ ^ 2) * ω t₁ = (∑ i, m i * ρ i t₂ ^ 2) * ω t₂ := by
  refine ⟨?_, ohr h hr hρ hφ hZ t₁ t₂⟩
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => gama (m i) (hρ i t₁) (hφ t₁) (hr i) (h.lega i t₁)

example := povzetek_ohranitev (β := fun _ => 0) zgled2 (fun _ t => premica t) (fun _ t => odvod_ro t) (fun t => hasDerivAt_arctan t) (by simp) 1 0

/-- Izpit: vsota notranjih navorov je nič, zato je vsota navorov zunanjih sil Jα.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#izpit-zakon
besedilo: »izpeljavo $\sum M = J\alpha$ za togo telo okoli nepremične osi in zakaj notranji navori odpadejo;« -/
theorem izpit_zakon {ι : Type} [Fintype ι] {m ρ β : ι → ℝ} {φ ω α : ℝ → ℝ} {r v a Z : ι → ℝ → ℂ} {N : ι → ι → ℝ → ℂ}
    (h : Sistem nav m r v a Z N) (hr : ∀ i t, r i t = toc (ρ i) (φ t + β i)) (hφ : ∀ t, HasDerivAt φ (ω t) t)
    (hω : ∀ t, HasDerivAt ω (α t) t) (t : ℝ) :
    ∑ i, ∑ j, nav (r i t) (N i j t) = 0 ∧ ∑ i, nav (r i t) (Z i t) = (∑ i, m i * ρ i ^ 2) * α t := ⟨notranji h t, togo h hr hφ hω t⟩

example := izpit_zakon (ρ := fun _ => 3) (β := fun _ => 0) (φ := fun t => t ^ 2 / 2) (ω := fun t => t) (α := fun _ => 1) zgled1 (fun _ _ => rfl) kv2
  (fun t => hasDerivAt_id' t) 1

/-- Izpit: splošni zakon in ohranitev skupne vrtilne količine v prostoru, ko je vsota zunanjih navorov ves čas nič.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#izpit-ohranitev
besedilo: »zakon $\sum\vec{M} = \mathrm{d}\vec{\Gamma}/\mathrm{d}t$ z dokazom in izrek o ohranitvi vrtilne količine s pogojem;« -/
theorem izpit_ohranitev {ι : Type} [Fintype ι] {m : ι → ℝ} {r v a Z : ι → ℝ → V} {N : ι → ι → ℝ → V} (h : Sistem kr m r v a Z N) :
    (∀ t, HasDerivAt (fun s => ∑ i, kr (r i s) (m i • v i s)) (∑ i, kr (r i t) (Z i t)) t) ∧
      ((∀ t, ∑ i, kr (r i t) (Z i t) = 0) → ∀ t u, ∑ i, kr (r i t) (m i • v i t) = ∑ i, kr (r i u) (m i • v i u)) :=
  ⟨vrtilna kr_self h, fun hZ => is_const_of_deriv_eq_zero (fun s => (vrtilna kr_self h s).differentiableAt)
    (fun s => by rw [(vrtilna kr_self h s).deriv, hZ])⟩

/-- Enakomerno premo gibanje mimo osi.
pomozno -/
theorem zgled4 : Sistem kr (fun _ : Fin 1 => 2) (fun _ t => WithLp.toLp 2 ![1, 0, 0] + t • WithLp.toLp 2 ![0, 1, 0])
    (fun _ _ => WithLp.toLp 2 ![0, 1, 0]) (fun _ _ => 0) (fun _ _ => 0) (fun _ _ _ => 0) := by
  refine ⟨fun _ t => ?_, fun _ t => hasDerivAt_const t _, by simp, by simp, by simp⟩
  simpa using ((hasDerivAt_id' t).smul_const (WithLp.toLp 2 ![0, 1, 0] : V)).const_add (WithLp.toLp 2 ![1, 0, 0])

example := (izpit_ohranitev zgled4).2 (by simp) 1 0

/-- Izpit: moč sil F i na delce togega telesa (hitrost iωr) je Mω, delo navora N(φ), ∫ P dt, je ∫ N dφ (pri stalnem M je to
M(φ₂ − φ₁)), energija kotaljenja iz delcev.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#izpit-energija
besedilo: »izpeljavo $A = \int M\,\mathrm{d}\varphi$, $P = M\omega$ in kinetične energije kotaljenja.« -/
theorem izpit_energija {ι : Type} [Fintype ι] (m : ι → ℝ) (r F q : ι → ℂ) (v ω M p₁ p₂ : ℝ) (hM : M = ∑ i, nav (r i) (F i))
    (hT : ∑ i, m i • (q i - 0) = 0) : ∑ i, ((F i).re * (Complex.I * ω * r i).re + (F i).im * (Complex.I * ω * r i).im) = M * ω ∧
      ∫ _p in p₁..p₂, M = M * (p₂ - p₁) ∧
      (∀ N φ w : ℝ → ℝ, Continuous N → Continuous w → (∀ t, HasDerivAt φ (w t) t) →
        ∀ t₁ t₂, ∫ t in t₁..t₂, N (φ t) * w t = ∫ p in φ t₁..φ t₂, N p) ∧
      ∑ i, 1 / 2 * m i * ‖(v : ℂ) - Complex.I * ω * q i‖ ^ 2 = 1 / 2 * (∑ i, m i) * v ^ 2 + 1 / 2 * Jos m q 0 * ω ^ 2 := by
  refine ⟨?_, by rw [intervalIntegral.integral_const, smul_eq_mul]; ring, fun N φ w hN hw hφ t₁ t₂ =>
    intervalIntegral.integral_comp_mul_deriv (fun t _ => hφ t) hw.continuousOn hN, (kotaljenje_energija m q v ω 1 hT).1⟩
  rw [hM, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by rw [nav_apply]; simp; ring

example := izpit_energija (fun _ : Fin 2 => 1) (![1, 2]) (![Complex.I, Complex.I]) (![1, -1]) 1 1 3 0 1 (by simp [nav_apply]; norm_num) (by simp)

/-- Povzetek, 6. alineja: pogoja sta enakovredna ničelnemu pospešku masnega središča in ničelnemu kotnemu pospešku; mirovanje skozi čas je v
`ravnovesje`; glede na drugo točko je pogoj za navore isti.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#povzetek-ravnovesje
besedilo: »Ravnovesje: $\sum\vec{F} = 0$ in $\sum\vec{M} = 0$.« -/
theorem povzetek_ravnovesje {ι : Type} [Fintype ι] (m J : ℝ) (r F : ι → V) (hm : m ≠ 0) (hJ : J ≠ 0) (a : V) (α : ℝ) (e : V) (he : e ≠ 0)
    (h1 : ∑ i, F i = m • a) (h2 : ∑ i, kr (r i) (F i) = (J * α) • e) :
    (∑ i, F i = 0 ∧ ∑ i, kr (r i) (F i) = 0 ↔ a = 0 ∧ α = 0) ∧
      (∑ i, F i = 0 → ∀ b, ∑ i, kr (r i - b) (F i) = ∑ i, kr (r i) (F i)) := by
  refine ⟨by rw [h1, h2]; simp [hm, hJ, he], fun hF b => ?_⟩
  rw [(izbira_tocke r F hF b).1, (izbira_tocke r F hF b).2]

example := (povzetek_ravnovesje 2 3 (fun _ : Fin 2 => WithLp.toLp 2 (![1, 2, 3])) (![WithLp.toLp 2 (![1, 0, 0]), -WithLp.toLp 2 (![1, 0, 0])])
  (by norm_num) (by norm_num) 0 0 (WithLp.toLp 2 (![1, 0, 0])) (fun h => by simpa using congrArg (fun x : V => x 0) h) (by simp) (by simp)).2
  (by simp) (WithLp.toLp 2 (![1, 0, 0]))

/-! ## Naloga 1: klada, škripec, utež -/

/-- pomozno -/
theorem n1 {a al F₁ F₂ : ℝ} : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂ ↔ a = 2.69775 ∧ F₂ = 10.668375 ∧ F₁ = 9.3195 ∧ al = 26.9775 := by
  constructor
  · intro h
    have e := miza (by norm_num) h
    rw [jkolut 1 0.1 (by norm_num)] at e
    have ha : a = 2.69775 := by have := e.2; norm_num at this; linarith
    refine ⟨ha, ?_, ?_, ?_⟩
    · have := h.utez; rw [ha] at this; linarith
    · have := h.klada; rw [ha] at this; linarith
    · have := h.vez; rw [ha] at this; linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    constructor <;> try rw [jkolut 1 0.1 (by norm_num)]
    all_goals norm_num

/-- Naloga 1, korak 1.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-j
besedilo: »$J = \tfrac12 \cdot 1{,}0 \cdot 0{,}10^2\,\mathrm{kg\,m^2} = 0{,}0050\,\mathrm{kg\,m^2}$, torej $J/R^2 = 0{,}50\,\mathrm{kg}$.« -/
theorem naloga1_j : Jkolut 1 0.1 = 1 / 2 * 1 * 0.1 ^ 2 ∧ (1 / 2 * 1 * 0.1 ^ 2 : ℝ) = 0.005 ∧ Jkolut 1 0.1 / 0.1 ^ 2 = 0.5 := by
  rw [jkolut _ _ (by norm_num)]; norm_num

/-- Naloga 1, korak 2: iz štirih enačb sledi razlika sil; sili sta različni, brž ko sta J in a različna od 0.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-enacbe
besedilo: »utež $m_2g - F_2 = m_2a$; klada $F_1 - k_\mathrm{tr}m_1g = m_1a$; škripec $(F_2 - F_1)R = J\alpha$; vez $a = \alpha R$, zato $F_2 - F_1 = (J/R^2)\,a$. Sili v vrvici sta različni, ker mora razlika navorov pospeševati škripec.« -/
theorem naloga1_enacbe (m₁ m₂ k g J R a al F₁ F₂ : ℝ) (hR : 0 < R) (hJ : 0 < J) (ha : a ≠ 0) (h1 : m₂ * g - F₂ = m₂ * a) (h2 : F₁ - k * (m₁ * g) = m₁ * a)
    (h3 : (F₂ - F₁) * R = J * al) (h4 : a = al * R) : F₂ - F₁ = J / R ^ 2 * a ∧ F₂ ≠ F₁ := by
  have e := (miza hR ⟨h1, h2, h3, h4⟩).1
  refine ⟨e, fun h => ?_⟩
  rw [h, sub_self, eq_comm, mul_eq_zero] at e
  rcases e with e | e
  · have : 0 < J / R ^ 2 := by positivity
    linarith
  · exact ha e

example := naloga1_enacbe 1 1 0 4 2 1 1 1 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1, korak 3.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-vsota
besedilo: »Seštejemo vse tri enačbe: $m_2g - k_\mathrm{tr}m_1g = (m_1 + m_2 + J/R^2)\,a$« -/
theorem naloga1_vsota (m₁ m₂ k g J R a al F₁ F₂ : ℝ) (hR : 0 < R) (h : Miza m₁ m₂ k g J R a al F₁ F₂) :
    m₂ * g - k * (m₁ * g) = (m₁ + m₂ + J / R ^ 2) * a := (miza hR h).2

example := naloga1_vsota 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 _ _ _ _ (by norm_num) (n1.2 ⟨rfl, rfl, rfl, rfl⟩)

/-- Naloga 1, korak 4.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-pospesek
besedilo: »$a = \dfrac{1{,}5 \cdot 9{,}81 - 0{,}20 \cdot 2{,}0 \cdot 9{,}81}{2{,}0 + 1{,}5 + 0{,}50}\,\mathrm{m/s^2} = \dfrac{10{,}791}{4{,}0}\,\mathrm{m/s^2} \approx 2{,}70\,\mathrm{m/s^2}$.« -/
theorem naloga1_pospesek (a al F₁ F₂ : ℝ) (h : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂) :
    a = (1.5 * 9.81 - 0.2 * 2 * 9.81) / (2 + 1.5 + 0.5) ∧ ((1.5 * 9.81 - 0.2 * 2 * 9.81) / (2 + 1.5 + 0.5) : ℝ) = 10.791 / 4 ∧
      |a - 2.7| < 0.005 := by
  rw [(n1.1 h).1, abs_lt]; norm_num

example := naloga1_pospesek _ _ _ _ (n1.2 ⟨rfl, rfl, rfl, rfl⟩)

/-- Naloga 1, korak 5: sili iz enačb gibanja in zaokroženi računi z a ≈ 2,698.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-sili
besedilo: »$F_2 = m_2(g - a) = 1{,}5 \cdot (9{,}81 - 2{,}698)\,\mathrm{N} \approx 10{,}67\,\mathrm{N}$; $F_1 = m_1a + k_\mathrm{tr}m_1g = 2{,}0 \cdot 2{,}698\,\mathrm{N} + 3{,}924\,\mathrm{N} \approx 9{,}32\,\mathrm{N}$. Preizkus: $F_2 - F_1 \approx 1{,}35\,\mathrm{N} = 0{,}50\,\mathrm{kg} \cdot 2{,}698\,\mathrm{m/s^2}$« -/
theorem naloga1_sili (a al F₁ F₂ : ℝ) (h : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂) :
    F₂ = 1.5 * (9.81 - a) ∧ |a - 2.698| < 0.0005 ∧ |(1.5 * (9.81 - 2.698) : ℝ) - 10.67| < 0.005 ∧ |F₂ - 10.67| < 0.005 ∧
      F₁ = 2 * a + 3.924 ∧ (0.2 * (2 * 9.81) : ℝ) = 3.924 ∧ |(2 * 2.698 + 3.924 : ℝ) - 9.32| < 0.005 ∧ |F₁ - 9.32| < 0.005 ∧
      |F₂ - F₁ - 1.35| < 0.005 ∧ F₂ - F₁ = 0.5 * a ∧ |(0.5 * 2.698 : ℝ) - 1.35| < 0.005 := by
  rw [(n1.1 h).1, (n1.1 h).2.1, (n1.1 h).2.2.1]; simp only [abs_lt]; norm_num

example := naloga1_sili _ _ _ _ (n1.2 ⟨rfl, rfl, rfl, rfl⟩)

/-- pomozno -/
theorem n1v {a al F₁ F₂ t : ℝ} {s v : ℝ → ℝ} (h : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂) (hs : IzMirovanja a s v) (ht : 0 ≤ t)
    (h1 : s t = 0.8) : v t = √4.3164 := by
  rw [iz_mir_kor hs (by rw [(n1.1 h).1]; norm_num) ht, h1, (n1.1 h).1]; norm_num

/-- pomozno -/
theorem n1t : √(1.6 / 2.69775) ^ 2 = 1.6 / 2.69775 := Real.sq_sqrt (by norm_num)

/-- Naloga 1, korak 6: hitrost, ko se utež spusti za 0,80 m.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-hitrost
besedilo: »$v = \sqrt{2ah} = \sqrt{2 \cdot 2{,}698 \cdot 0{,}80}\,\mathrm{m/s} \approx 2{,}08\,\mathrm{m/s}$.« -/
theorem naloga1_hitrost (a al F₁ F₂ t : ℝ) (s v : ℝ → ℝ) (h : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂) (hs : IzMirovanja a s v)
    (ht : 0 ≤ t) (h1 : s t = 0.8) : v t = √(2 * a * 0.8) ∧ |√(2 * 2.698 * 0.8) - 2.08| < 0.005 ∧ |v t - 2.08| < 0.005 := by
  refine ⟨by rw [iz_mir_kor hs (by rw [(n1.1 h).1]; norm_num) ht, h1], kor _ _ _ ?_ ?_ ?_ ?_, ?_⟩
  any_goals norm_num
  rw [n1v h hs ht h1]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := naloga1_hitrost _ _ _ _ (√(1.6 / 2.69775)) _ _ (n1.2 ⟨rfl, rfl, rfl, rfl⟩) (iz_mir_zgled 2.69775) (by positivity)
  (by rw [n1t]; norm_num)

/-- Naloga 1, korak 7: delo teže in trenja je natanko kinetična energija klade, uteži in škripca; obe približno 8,63 J (v² ≈ 4,316).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga1-energija
besedilo: »$m_2gh - k_\mathrm{tr}m_1gh = 10{,}791 \cdot 0{,}80\,\mathrm{J} \approx 8{,}63\,\mathrm{J}$ in $\tfrac12(m_1 + m_2 + J/R^2)v^2 = \tfrac12 \cdot 4{,}0 \cdot 4{,}316\,\mathrm{J} \approx 8{,}63\,\mathrm{J}$.« -/
theorem naloga1_energija (a al F₁ F₂ t : ℝ) (s v : ℝ → ℝ) (h : Miza 2 1.5 0.2 9.81 (Jkolut 1 0.1) 0.1 a al F₁ F₂) (hs : IzMirovanja a s v)
    (ht : 0 ≤ t) (h1 : s t = 0.8) : (1.5 * 9.81 * 0.8 - 0.2 * (2 * 9.81) * 0.8 : ℝ) = 10.791 * 0.8 ∧ |(10.791 * 0.8 : ℝ) - 8.63| < 0.005 ∧
      |v t ^ 2 - 4.316| < 0.0005 ∧ |(1 / 2 * 4 * 4.316 : ℝ) - 8.63| < 0.005 ∧
      1 / 2 * (2 + 1.5 + Jkolut 1 0.1 / 0.1 ^ 2) * v t ^ 2 = 10.791 * 0.8 := by
  rw [n1v h hs ht h1, jkolut _ _ (by norm_num), Real.sq_sqrt (by norm_num)]; simp only [abs_lt]; norm_num

example := naloga1_energija _ _ _ _ (√(1.6 / 2.69775)) _ _ (n1.2 ⟨rfl, rfl, rfl, rfl⟩) (iz_mir_zgled 2.69775) (by positivity)
  (by rw [n1t]; norm_num)

/-! ## Naloga 2: Steinerjev izrek in palica -/

/-- Naloga 2, korak 1: masno središče T, os skozi a na razdalji d.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-izrek
besedilo: »naj ima telo z maso $m$ vztrajnostni moment $J_{ms}$ okoli osi skozi masno središče; za vzporedno os na razdalji $d$ je $J = J_{ms} + md^2$.« -/
theorem naloga2_izrek {ι : Type} [Fintype ι] (m : ι → ℝ) (P : ι → ℂ) (T a : ℂ) (M d : ℝ) (hM : ∑ i, m i = M) (hM0 : M ≠ 0)
    (hT : T = (1 / M) • ∑ i, m i • P i) (hd : ‖a - T‖ = d) : Jos m P a = Jos m P T + M * d ^ 2 := by
  have h : ∑ i, m i • (P i - T) = 0 := by
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← Finset.sum_smul, hM, hT, smul_smul, mul_one_div_cancel hM0, one_smul, sub_self]
  rw [steiner m P T a h, hM, ← hd, norm_sub_rev]

example := naloga2_izrek (fun _ : Fin 2 => 1) (![1, 3]) 2 5 2 3 (by simp) (by norm_num) (by simp [Complex.ext_iff]; norm_num) (by norm_num)

/-- Naloga 2, korak 2.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-kvadrat
besedilo: »v ravnini, pravokotni na osi, je $\vec{r}_i = \vec{d} + \vec{r}_i\,'$, zato $r_i^2 = d^2 + 2\vec{d}\cdot\vec{r}_i\,' + r_i'^2$.« -/
theorem naloga2_kvadrat {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (r r' d : E) (h : r = d + r') :
    ‖r‖ ^ 2 = ‖d‖ ^ 2 + 2 * inner ℝ d r' + ‖r'‖ ^ 2 := by rw [h, norm_add_sq_real]

example := naloga2_kvadrat (5 : ℝ) 2 3 (by norm_num)

/-- Naloga 2, korak 3: os je izhodišče, masno središče je na d, r i' = r i − d.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-vsota
besedilo: »Pomnožimo z $m_i$ in seštejemo: $J = md^2 + 2\vec{d}\cdot\sum m_i\vec{r}_i\,' + J_{ms}$; srednji člen je nič, ker je masno središče izhodišče za $\vec{r}_i\,'$.« -/
theorem naloga2_vsota {ι : Type} [Fintype ι] (m : ι → ℝ) (r r' : ι → ℂ) (d : ℂ) (hr : ∀ i, r i = d + r' i) (hT : ∑ i, m i • r' i = 0) :
    Jos m r 0 = (∑ i, m i) * ‖d‖ ^ 2 + 2 * inner ℝ d (∑ i, m i • r' i) + Jos m r d ∧ 2 * inner ℝ d (∑ i, m i • r' i) = 0 := by
  have e := steiner_dokaz m r r' d hr hT
  refine ⟨?_, e.2⟩
  have a : Jos m r 0 = ∑ i, m i * ‖r i‖ ^ 2 := by simp [Jos]
  have b : Jos m r d = ∑ i, m i * ‖r' i‖ ^ 2 := Finset.sum_congr rfl fun i _ => by rw [hr, add_sub_cancel_left]
  rw [a, b, e.1]

example := naloga2_vsota (fun _ : Fin 2 => 1) (![4, 2]) (![1, -1]) 3 (by intro i; fin_cases i <;> norm_num) (by simp)

/-- Naloga 2, korak 4.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-sredisce
besedilo: »$J_{ms} = \int_{-l/2}^{l/2} x^2\frac{m}{l}\,\mathrm{d}x = \frac{m}{l}\cdot\frac{2}{3}\left(\frac{l}{2}\right)^3 = \tfrac{1}{12}ml^2$.« -/
theorem naloga2_sredisce (m l : ℝ) (hl : 0 < l) : ∫ x in -(l / 2)..l / 2, x ^ 2 * (m / l) = m / l * (2 / 3) * (l / 2) ^ 3 ∧
    m / l * (2 / 3) * (l / 2) ^ 3 = 1 / 12 * m * l ^ 2 ∧ Jpalica m l 0 = 1 / 12 * m * l ^ 2 := by
  refine ⟨?_, by field_simp; ring, by rw [jpalica m l 0 hl]; ring⟩
  rw [intervalIntegral.integral_mul_const, integral_pow]; norm_num; ring

example := naloga2_sredisce 1 2 (by norm_num)

/-- Naloga 2, korak 5: os skozi krajišče l/2.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-krajisce
besedilo: »Okoli krajišča: $d = l/2$, $J = \tfrac{1}{12}ml^2 + \tfrac14 ml^2 = \tfrac13 ml^2$.« -/
theorem naloga2_krajisce (m l : ℝ) (hl : 0 < l) : Jpalica m l (l / 2) = 1 / 12 * m * l ^ 2 + m * (l / 2) ^ 2 ∧
    1 / 12 * m * l ^ 2 + m * (l / 2) ^ 2 = 1 / 12 * m * l ^ 2 + 1 / 4 * m * l ^ 2 ∧
    1 / 12 * m * l ^ 2 + 1 / 4 * m * l ^ 2 = 1 / 3 * m * l ^ 2 := ⟨jpalica m l _ hl, by ring, by ring⟩

example := naloga2_krajisce 1 2 (by norm_num)

/-- Naloga 2, korak 6: palica okoli vzporedne osi skozi točko a na premici palice in telo iz delcev okoli poljubne vzporedne osi.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga2-najmanjsi
besedilo: »Ker je $md^2 \geq 0$ in je enak nič le pri $d = 0$, je $J_{ms}$ najmanjši med vsemi vzporednimi osmi; manjšega ni.« -/
theorem naloga2_najmanjsi {ι : Type} [Fintype ι] (m l : ℝ) (hm : 0 < m) (hl : 0 < l) (n : ι → ℝ) (P : ι → ℂ) (T : ℂ)
    (hT : ∑ i, n i • (P i - T) = 0) (hM : 0 < ∑ i, n i) :
    (∀ d : ℝ, 0 ≤ m * d ^ 2 ∧ (m * d ^ 2 = 0 ↔ d = 0)) ∧ (∀ a, Jpalica m l 0 ≤ Jpalica m l a ∧ (Jpalica m l a = Jpalica m l 0 ↔ a = 0)) ∧
      ∀ a, Jos n P T ≤ Jos n P a ∧ (Jos n P a = Jos n P T ↔ a = T) := by
  have q : ∀ d : ℝ, 0 ≤ m * d ^ 2 ∧ (m * d ^ 2 = 0 ↔ d = 0) := fun d => ⟨by positivity, by simp [hm.ne']⟩
  refine ⟨q, fun a => ?_, najmanjsi n P T hT hM⟩
  rw [jpalica m l 0 hl, jpalica m l a hl]
  refine ⟨by linarith [(q a).1], ?_⟩
  rw [← (q a).2]; constructor <;> intro h <;> linarith

example := naloga2_najmanjsi 1 2 (by norm_num) (by norm_num) (fun _ : Fin 2 => 1) (![1, -1]) 0 (by simp) (by simp)

/-! ## Naloga 3: kotaljenje s klanca -/

/-- Naloga 3, korak 1: iz enačb gibanja (teža vzdolž klanca, lepenje, ω = v/R) sledi, da je izgubljena potencialna energija ves čas enaka vsoti obeh
kinetičnih.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga3-energija
besedilo: »se mehanska energija ohranja: $mgh = \tfrac12 mv^2 + \tfrac12 J_{ms}\omega^2$.« -/
theorem naloga3_energija (m J R g b : ℝ) (s v F : ℝ → ℝ) (hm : 0 < m) (hR : 0 < R) (H : Kotali m J R g b s v F) (t h ω : ℝ) (hh : h = s t * sin b)
    (hw : ω = v t / R) : m * g * h = 1 / 2 * m * v t ^ 2 + 1 / 2 * J * ω ^ 2 := by rw [hh, hw]; exact kotali hm hR H t

example := naloga3_energija 1 1 1 10 (π / 2) _ _ _ (by norm_num) (by norm_num) (kotali_zgled 1 1 1 10 (π / 2) (by norm_num) (by norm_num) (by norm_num))
  1 _ _ rfl rfl

/-- Naloga 3, korak 2: energijska enačba z ω = v/R je enakovredna izrazu za hitrost v ≥ 0.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga3-hitrost
besedilo: »Z $\omega = v/R$: $mgh = \tfrac12 mv^2\left(1 + \dfrac{J_{ms}}{mR^2}\right)$, torej $v = \sqrt{\dfrac{2gh}{1 + J_{ms}/(mR^2)}}$.« -/
theorem naloga3_hitrost (m J R g h v : ℝ) (hm : 0 < m) (hJ : 0 ≤ J) (hR : 0 < R) (hg : 0 < g) (hh : 0 < h) (hv : 0 ≤ v) :
    1 / 2 * m * v ^ 2 + 1 / 2 * J * (v / R) ^ 2 = 1 / 2 * m * v ^ 2 * (1 + J / (m * R ^ 2)) ∧
      (m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * J * (v / R) ^ 2 ↔ v = √(2 * g * h / (1 + J / (m * R ^ 2)))) := by
  refine ⟨by field_simp, fun H => by rw [← dno_kv hm hJ hR H, Real.sqrt_sq hv], fun H => dno_energija hm hR ((dno hm hJ hR hg hh).2 H)⟩

example := naloga3_hitrost 1 1 1 10 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 3, korak 3: razmerja za krogle, valje in obroče poljubne mase in polmera; hitrosti teles iste oblike z različnima m in R sta enaki.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga3-razmerje
besedilo: »krogla $2/5$, valj $1/2$, obroč $1$. Masa in polmer se pokrajšata, zato vrstni red od njiju ni odvisen.« -/
theorem naloga3_razmerje (m R m' R' g h v v' : ℝ) (hm : 0 < m) (hR : 0 < R) (hm' : 0 < m') (hR' : 0 < R') (hg : 0 < g) (hh : 0 < h) :
    Jkrogla m R / (m * R ^ 2) = 2 / 5 ∧ Jkolut m R / (m * R ^ 2) = 1 / 2 ∧ Jobroc m R / (m * R ^ 2) = 1 ∧
      (Dno m (Jkrogla m R) R g h v → Dno m' (Jkrogla m' R') R' g h v' → v = v') ∧
      (Dno m (Jkolut m R) R g h v → Dno m' (Jkolut m' R') R' g h v' → v = v') ∧
      (Dno m (Jobroc m R) R g h v → Dno m' (Jobroc m' R') R' g h v' → v = v') := by
  refine ⟨by rw [jkrogla m R hR]; field_simp, by rw [jkolut m R hR]; field_simp, by rw [jobroc]; field_simp, fun a b => ?_, fun a b => ?_, fun a b => ?_⟩
  · rw [(dno_r hm hR hg hh (by norm_num) (jkrogla m R hR) a).1, (dno_r hm' hR' hg hh (by norm_num) (jkrogla m' R' hR') b).1]
  · rw [(dno_r hm hR hg hh (by norm_num) (jkolut m R hR) a).1, (dno_r hm' hR' hg hh (by norm_num) (jkolut m' R' hR') b).1]
  · rw [(dno_r hm hR hg hh zero_le_one (by rw [jobroc, one_mul]) a).1, (dno_r hm' hR' hg hh zero_le_one (by rw [jobroc, one_mul]) b).1]

example := (naloga3_razmerje 1 1 2 3 5 1 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2.1
  (dno_obstaja 1 1 5 1 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 1 1 one_pos))
  (dno_obstaja 2 3 5 1 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 2 3 (by norm_num)))

/-- Naloga 3, korak 4: poljubne mase in polmeri, h = 0,50 m.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga3-stevilke
besedilo: »Pri $h = 0{,}50\,\mathrm{m}$ ($2gh = 9{,}81\,\mathrm{m^2/s^2}$): krogla $v = \sqrt{9{,}81/1{,}4}\,\mathrm{m/s} \approx 2{,}65\,\mathrm{m/s}$, valj $\sqrt{9{,}81/1{,}5}\,\mathrm{m/s} \approx 2{,}56\,\mathrm{m/s}$, obroč $\sqrt{9{,}81/2}\,\mathrm{m/s} \approx 2{,}21\,\mathrm{m/s}$.« -/
theorem naloga3_stevilke (m₁ R₁ m₂ R₂ m₃ R₃ v₁ v₂ v₃ : ℝ) (a1 : 0 < m₁) (b1 : 0 < R₁) (a2 : 0 < m₂) (b2 : 0 < R₂) (a3 : 0 < m₃) (b3 : 0 < R₃)
    (h1 : Dno m₁ (Jkrogla m₁ R₁) R₁ 9.81 0.5 v₁) (h2 : Dno m₂ (Jkolut m₂ R₂) R₂ 9.81 0.5 v₂) (h3 : Dno m₃ (Jobroc m₃ R₃) R₃ 9.81 0.5 v₃) :
    (2 * 9.81 * 0.5 : ℝ) = 9.81 ∧ v₁ = √(9.81 / 1.4) ∧ |v₁ - 2.65| < 0.005 ∧ v₂ = √(9.81 / 1.5) ∧ |v₂ - 2.56| < 0.005 ∧
      v₃ = √(9.81 / 2) ∧ |v₃ - 2.21| < 0.005 := by
  have e1 : v₁ = √(9.81 / 1.4) := by
    rw [(dno_r a1 b1 (by norm_num) (by norm_num) (by norm_num) (jkrogla _ _ b1) h1).1]; norm_num
  have e2 : v₂ = √(9.81 / 1.5) := by
    rw [(dno_r a2 b2 (by norm_num) (by norm_num) (by norm_num) (jkolut _ _ b2) h2).1]; norm_num
  have e3 : v₃ = √(9.81 / 2) := by
    rw [(dno_r a3 b3 (by norm_num) (by norm_num) zero_le_one (by rw [jobroc, one_mul]) h3).1]; norm_num
  refine ⟨by norm_num, e1, ?_, e2, ?_, e3, ?_⟩
  · rw [e1]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · rw [e2]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · rw [e3]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := naloga3_stevilke 1 1 2 3 4 5 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dno_obstaja 1 1 9.81 0.5 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 1 1 one_pos))
  (dno_obstaja 2 3 9.81 0.5 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkolut 2 3 (by norm_num)))
  (dno_obstaja 4 5 9.81 0.5 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [jobroc, one_mul]))

/-- pomozno -/
theorem vrstni_red {m₁ R₁ m₂ R₂ m₃ R₃ g h v₁ v₂ v₃ : ℝ} (hg : 0 < g) (hh : 0 < h) (a1 : 0 < m₁) (b1 : 0 < R₁) (a2 : 0 < m₂) (b2 : 0 < R₂) (a3 : 0 < m₃)
    (b3 : 0 < R₃) (h1 : Dno m₁ (Jkrogla m₁ R₁) R₁ g h v₁) (h2 : Dno m₂ (Jkolut m₂ R₂) R₂ g h v₂) (h3 : Dno m₃ (Jobroc m₃ R₃) R₃ g h v₃) :
    v₂ < v₁ ∧ v₃ < v₂ := by
  have e1 := (dno_r a1 b1 hg hh (by norm_num) (jkrogla _ _ b1) h1).1
  have e2 := (dno_r a2 b2 hg hh (by norm_num) (jkolut _ _ b2) h2).1
  have e3 := (dno_r a3 b3 hg hh zero_le_one (by rw [jobroc, one_mul]) h3).1
  exact ⟨dno_red hg hh (by norm_num) (by norm_num) e1 e2, dno_red hg hh (by norm_num) (by norm_num) e2 e3⟩

/-- Naloga 3, odgovor.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#naloga3-odgovor
besedilo: »najhitrejša je krogla, nato valj, nato obroč, ne glede na maso in polmer.« -/
theorem naloga3_odgovor (m₁ R₁ m₂ R₂ m₃ R₃ g h v₁ v₂ v₃ : ℝ) (hg : 0 < g) (hh : 0 < h) (a1 : 0 < m₁) (b1 : 0 < R₁) (a2 : 0 < m₂) (b2 : 0 < R₂)
    (a3 : 0 < m₃) (b3 : 0 < R₃) (h1 : Dno m₁ (Jkrogla m₁ R₁) R₁ g h v₁) (h2 : Dno m₂ (Jkolut m₂ R₂) R₂ g h v₂)
    (h3 : Dno m₃ (Jobroc m₃ R₃) R₃ g h v₃) : v₂ < v₁ ∧ v₃ < v₂ := vrstni_red hg hh a1 b1 a2 b2 a3 b3 h1 h2 h3

example := naloga3_odgovor 1 1 2 3 4 5 9.81 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dno_obstaja 1 1 9.81 1 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 1 1 one_pos))
  (dno_obstaja 2 3 9.81 1 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkolut 2 3 (by norm_num)))
  (dno_obstaja 4 5 9.81 1 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [jobroc, one_mul]))

/-! ## Dodatni pogledi -/

/-- Tabela analogij, zadnja para: delci togega telesa z v i = ωr i; vsota r i (m i v i) je Jω, vsota ½ m i v i² je ½Jω².
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#analogije
besedilo: »$G = mv \leftrightarrow \Gamma = J\omega$, $\tfrac{1}{2}mv^2 \leftrightarrow \tfrac{1}{2}J\omega^2$.« -/
theorem analogije {ι : Type} [Fintype ι] (m r v : ι → ℝ) (ω J : ℝ) (hv : ∀ i, v i = ω * r i) (hJ : J = ∑ i, m i * r i ^ 2) :
    ∑ i, r i * (m i * v i) = J * ω ∧ ∑ i, 1 / 2 * m i * v i ^ 2 = 1 / 2 * J * ω ^ 2 := by
  refine ⟨?_, by rw [hJ]; exact kineticna m r v ω hv⟩
  rw [hJ, Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by rw [hv i]; ring

example := analogije (fun _ : Fin 2 => 2) (![1, 3]) (![5, 15]) 5 20 (by intro i; fin_cases i <;> norm_num) (by simp; norm_num)

/-- Centrifuga: 12 000 obratov na minuto, polmer 8,0 cm, J = 0,020 kg m²; 12 900 g je na stotice.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#centrifuga
besedilo: »Pri $12\,000$ obratih na minuto je $\omega \approx 1257\,\mathrm{s^{-1}}$; na polmeru $8{,}0\,\mathrm{cm}$ je centripetalni pospešek $\omega^2r \approx 1{,}26 \cdot 10^5\,\mathrm{m/s^2}$, okoli $12\,900\,g$ (relativna centrifugalna sila). Rotor z $J = 0{,}020\,\mathrm{kg\,m^2}$ ima tedaj $\tfrac12 J\omega^2 \approx 16\,\mathrm{kJ}$ energije« -/
theorem centrifuga (w : ℝ) (hw : w = 2 * π * (12000 / 60)) : |w - 1257| < 0.5 ∧ |w ^ 2 * 0.08 - 1.26 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧
    |w ^ 2 * 0.08 / 9.81 - 12900| < 50 ∧ |1 / 2 * 0.02 * w ^ 2 - 16 * 1000| < 0.5 * 1000 := by
  have q := pi_kv
  have p := pi_meji
  have e : w ^ 2 = 160000 * π ^ 2 := by rw [hw]; ring
  refine ⟨by rw [hw, abs_lt]; constructor <;> linarith, ?_, ?_, ?_⟩ <;> rw [e, abs_lt] <;> constructor <;> norm_num <;> linarith

example := centrifuga _ rfl

/-- Dvoatomna molekula: atoma m₁ in m₂ na osi x na x₁ in x₂, masno središče v 0, razdalja r₀; μ = m₁m₂/(m₁ + m₂).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#molekula
besedilo: »z vztrajnostnim momentom $J = \mu_r r_0^2$ (reducirana masa $\mu_r$, dolžina vezi $r_0$)« -/
theorem molekula (m₁ m₂ x₁ x₂ r₀ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hT : m₁ * x₁ + m₂ * x₂ = 0) (hr : |x₂ - x₁| = r₀) :
    m₁ * x₁ ^ 2 + m₂ * x₂ ^ 2 = m₁ * m₂ / (m₁ + m₂) * r₀ ^ 2 := by
  rw [← hr, sq_abs]
  field_simp
  linear_combination (m₁ * x₁ + m₂ * x₂) * hT

example := molekula 1 2 (-2) 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak za korakom 1.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#koraki-sredisce
besedilo: »$J_{ms} = \tfrac{1}{12}ml^2 = \tfrac{1}{12} \cdot 1{,}2 \cdot 1{,}0^2\,\mathrm{kg\,m^2} = 0{,}10\,\mathrm{kg\,m^2}$.« -/
theorem koraki_sredisce : Jpalica 1.2 1 0 = 1 / 12 * 1.2 * 1 ^ 2 ∧ (1 / 12 * 1.2 * 1 ^ 2 : ℝ) = 0.1 := by
  rw [jpalica _ _ _ (by norm_num)]; norm_num

/-- Korak za korakom 3 (z razdaljo iz koraka 2, d = 1,0/2 = 0,50): integral okoli krajišča je Steinerjeva vsota.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#koraki-steiner
besedilo: »$J = J_{ms} + md^2 = 0{,}10 + 1{,}2 \cdot 0{,}25 = 0{,}10 + 0{,}30 = 0{,}40\,\mathrm{kg\,m^2}$.« -/
theorem koraki_steiner (d : ℝ) (hd : d = 1 / 2) : Jpalica 1.2 1 d = Jpalica 1.2 1 0 + 1.2 * d ^ 2 ∧
    Jpalica 1.2 1 0 + 1.2 * d ^ 2 = 0.1 + 1.2 * 0.25 ∧ (0.1 + 1.2 * 0.25 : ℝ) = 0.1 + 0.3 ∧ (0.1 + 0.3 : ℝ) = 0.4 := by
  rw [jpalica _ _ _ (by norm_num), jpalica _ _ _ (by norm_num), hd]; norm_num

example := koraki_steiner _ rfl

/-- Korak za korakom 4: neposredno integral okoli krajišča.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#koraki-preizkus
besedilo: »$\tfrac{1}{3}ml^2 = 0{,}40\,\mathrm{kg\,m^2}$.« -/
theorem koraki_preizkus : Jpalica 1.2 1 (1 / 2) = 1 / 3 * 1.2 * 1 ^ 2 ∧ (1 / 3 * 1.2 * 1 ^ 2 : ℝ) = 0.4 := by
  rw [jpalica _ _ _ (by norm_num)]; norm_num

/-- Korak za korakom 5: razmerje pospeškov pri enakem navoru M je 4.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#koraki-pomen
besedilo: »**Pomen:** isto palico je okoli krajišča štirikrat težje pospešiti kot okoli središča« -/
theorem koraki_pomen (M α₁ α₂ : ℝ) (h1 : M = Jpalica 1.2 1 0 * α₁) (h2 : M = Jpalica 1.2 1 (1 / 2) * α₂) :
    Jpalica 1.2 1 (1 / 2) = 4 * Jpalica 1.2 1 0 ∧ α₁ = 4 * α₂ := by
  rw [koraki_sredisce.1, koraki_sredisce.2] at *
  rw [koraki_preizkus.1, koraki_preizkus.2] at *
  exact ⟨by norm_num, by linarith⟩

example := koraki_pomen 0.4 4 1 (by rw [koraki_sredisce.1]; norm_num) (by rw [koraki_preizkus.1]; norm_num)

/-- Bolj natančno: lupine s polmerom r in maso dm(r) dr imajo skupno maso m, integral r² dm pa je ½mR².
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#valj-lupine
besedilo: »Za poln valj razdelimo telo na tanke cilindrične lupine s polmerom $r$ in maso $\mathrm{d}m = \frac{m}{\pi R^2}2\pi r\,\mathrm{d}r$; integral $\int_0^R r^2\,\mathrm{d}m$ da $\tfrac{1}{2}mR^2$.« -/
theorem valj_lupine (m R : ℝ) (hR : 0 < R) (dm : ℝ → ℝ) (h : ∀ r, dm r = m / (π * R ^ 2) * (2 * π * r)) :
    ∫ r in (0 : ℝ)..R, dm r = m ∧ ∫ r in (0 : ℝ)..R, r ^ 2 * dm r = 1 / 2 * m * R ^ 2 := by
  have hp := pi_pos
  simp only [h]
  refine ⟨?_, jkolut m R hR⟩
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_id]; field_simp; norm_num

example := valj_lupine 1 2 (by norm_num) _ (fun _ => rfl)

/-- Tenzor vztrajnostnega momenta delcev m i na r i. -/
def Jten {ι : Type} [Fintype ι] (m : ι → ℝ) (r : ι → Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun j k => ∑ i, m i * ((if j = k then r i ⬝ᵥ r i else 0) - r i j * r i k)

/-- Tenzor: pri hitrostih ω × r je vsota r × mv enaka Jω s simetrično matriko; delec na (1, 1, 0) pri ω = (1, 0, 0) ima Γ, ki ni vzporeden z ω.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#tenzor
besedilo: »V splošnem $\vec{\Gamma}$ ni vzporeden z $\vec{\omega}$: velja $\vec{\Gamma} = \underline{J}\,\vec{\omega}$, kjer je $\underline{J}$ simetrična matrika $3\times 3$.« -/
theorem tenzor : (∀ {ι : Type} [Fintype ι] (m : ι → ℝ) (r : ι → Fin 3 → ℝ) (w : Fin 3 → ℝ),
      ∑ i, crossProduct (r i) (m i • crossProduct w (r i)) = Matrix.mulVec (Jten m r) w ∧ (Jten m r).IsSymm) ∧
    ¬∃ k : ℝ, crossProduct ![1, 1, 0] (crossProduct ![1, 0, 0] ![1, 1, 0]) = k • (![1, 0, 0] : Fin 3 → ℝ) := by
  refine ⟨fun m r w => ⟨?_, ?_⟩, ?_⟩
  · ext j
    rw [Finset.sum_apply]
    simp only [Matrix.mulVec, dotProduct, Jten, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    fin_cases j <;> simp [cross_apply, Fin.sum_univ_three] <;> ring
  · ext j k
    simp only [Matrix.transpose_apply, Jten]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases h : j = k
    · rw [h]
    · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]; ring
  · rintro ⟨k, h⟩
    have := congrFun h 1
    simp [cross_apply] at this

/-! ## Preveri se -/

/-- Kviz 1: deljenje sile z ročico da 40, navor pa je 10.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz1-deljenje
besedilo: »Silo si delil z ročico: $20/0{,}50 = 40$. Navor je zmnožek ročice in sile.« -/
theorem kviz1_deljenje : (20 / 0.5 : ℝ) = 40 ∧ nav ((0.5 : ℝ) : ℂ) (toc 20 (st 90)) = 0.5 * 20 ∧
    nav ((0.5 : ℝ) : ℂ) (toc 20 (st 90)) ≠ 20 / 0.5 := by
  have e : nav ((0.5 : ℝ) : ℂ) (toc 20 (st 90)) = 0.5 * 20 := by
    rw [nav_polar, show st 90 = π / 2 by unfold st; ring, sin_pi_div_two, mul_one]
  exact ⟨by norm_num, e, by rw [e]; norm_num⟩

/-- Kviz 1: z dodatnim faktorjem ½ dobiš 5, kar ni navor pravokotne sile.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz1-pol
besedilo: »Pri pravokotni sili je navor kar $rF$.« -/
theorem kviz1_pol : (∀ r F : ℝ, nav (r : ℂ) (toc F (st 90)) = r * F) ∧ (1 / 2 * 0.5 * 20 : ℝ) = 5 ∧
    nav ((0.5 : ℝ) : ℂ) (toc 20 (st 90)) ≠ 1 / 2 * 0.5 * 20 := by
  have e : ∀ r F : ℝ, nav (r : ℂ) (toc F (st 90)) = r * F := fun r F => by
    rw [nav_polar, show st 90 = π / 2 by unfold st; ring, sin_pi_div_two, mul_one]
  exact ⟨e, by norm_num, by rw [e]; norm_num⟩

/-- Kviz 1, odgovor.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz1
besedilo: »$M = rF = 0{,}50\,\mathrm{m} \cdot 20\,\mathrm{N} = 10\,\mathrm{N\,m}$. $40\,\mathrm{N\,m}$ dobiš, če silo deliš z ročico namesto množiš.« -/
theorem kviz1 : nav ((0.5 : ℝ) : ℂ) (toc 20 (st 90)) = 0.5 * 20 ∧ (0.5 * 20 : ℝ) = 10 ∧ (20 / 0.5 : ℝ) = 40 :=
  ⟨kviz1_deljenje.2.1, by norm_num, by norm_num⟩

/-- Kviz 2: okoli krajišča je J večji kot okoli središča.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz2-sredisce
besedilo: »To velja za os skozi središče. Okoli krajišča je masa v povprečju dlje od osi, zato je $J$ večji (Steinerjev izrek).« -/
theorem kviz2_sredisce (m l : ℝ) (hm : 0 < m) (hl : 0 < l) : Jpalica m l 0 = 1 / 12 * m * l ^ 2 ∧ Jpalica m l 0 < Jpalica m l (l / 2) := by
  have : 0 < m * l ^ 2 := by positivity
  rw [jpalica m l _ hl, jpalica m l _ hl]
  exact ⟨by ring, by linarith⟩

example := kviz2_sredisce 1 2 (by norm_num) (by norm_num)

/-- Kviz 2: točkasta masa m na razdalji l ima ml², palica od 0 do l pa manj.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz2-konec
besedilo: »Tako bi bilo, če bi bila vsa masa na drugem koncu, na razdalji $l$. Palica ima maso razporejeno od $0$ do $l$.« -/
theorem kviz2_konec (m l : ℝ) (hm : 0 < m) (hl : 0 < l) : Jos (fun _ : Fin 1 => m) (fun _ => l) 0 = m * l ^ 2 ∧
    ∫ x in (0 : ℝ)..l, x ^ 2 * (m / l) < m * l ^ 2 := by
  have : 0 < m * l ^ 2 := by positivity
  refine ⟨by simp [Jos], ?_⟩
  rw [(palica_integral m l _ hl rfl).1, (palica_integral m l _ hl rfl).2]; linarith

example := kviz2_konec 1 2 (by norm_num) (by norm_num)

/-- Kviz 2, odgovor.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz2
besedilo: »Po Steinerjevem izreku je $J = \tfrac{1}{12}ml^2 + m(l/2)^2 = \tfrac{1}{3}ml^2$. $\tfrac{1}{12}ml^2$ velja za os skozi središče.« -/
theorem kviz2 (m l : ℝ) (hl : 0 < l) : Jpalica m l (l / 2) = 1 / 12 * m * l ^ 2 + m * (l / 2) ^ 2 ∧
    1 / 12 * m * l ^ 2 + m * (l / 2) ^ 2 = 1 / 3 * m * l ^ 2 ∧ Jpalica m l 0 = 1 / 12 * m * l ^ 2 :=
  ⟨jpalica m l _ hl, by ring, by rw [jpalica m l 0 hl]; ring⟩

example := kviz2 1 2 (by norm_num)

/-- Kviz 3, obroč: delež vrtenja v energiji mgh je pri obroču 1/2, pri valju 1/3, pri krogli 2/7; obroč ima najmanjšo hitrost.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz3-obroc
besedilo: »Obroč ima vso maso daleč od osi ($J = mR^2$), zato gre pri njem največji delež energije v vrtenje in je najpočasnejši.« -/
theorem kviz3_obroc (m₁ R₁ m₂ R₂ m₃ R₃ g h v₁ v₂ v₃ : ℝ) (hg : 0 < g) (hh : 0 < h) (a1 : 0 < m₁) (b1 : 0 < R₁) (a2 : 0 < m₂) (b2 : 0 < R₂)
    (a3 : 0 < m₃) (b3 : 0 < R₃) (h1 : Dno m₁ (Jkrogla m₁ R₁) R₁ g h v₁) (h2 : Dno m₂ (Jkolut m₂ R₂) R₂ g h v₂)
    (h3 : Dno m₃ (Jobroc m₃ R₃) R₃ g h v₃) : 1 / 2 * Jobroc m₃ R₃ * (v₃ / R₃) ^ 2 = 1 / 2 * (m₃ * g * h) ∧
      1 / 2 * Jkolut m₂ R₂ * (v₂ / R₂) ^ 2 = 1 / 3 * (m₂ * g * h) ∧ 1 / 2 * Jkrogla m₁ R₁ * (v₁ / R₁) ^ 2 = 2 / 7 * (m₁ * g * h) ∧
      v₃ < v₂ ∧ v₃ < v₁ := by
  have r := vrstni_red hg hh a1 b1 a2 b2 a3 b3 h1 h2 h3
  have e1 := (dno_r a1 b1 hg hh (by norm_num) (jkrogla _ _ b1) h1).2.1
  have e2 := (dno_r a2 b2 hg hh (by norm_num) (jkolut _ _ b2) h2).2.1
  have e3 := (dno_r a3 b3 hg hh zero_le_one (by rw [jobroc, one_mul]) h3).2.1
  refine ⟨?_, ?_, ?_, r.2, r.2.trans r.1⟩
  · rw [jobroc, div_pow, e3]; field_simp; norm_num
  · rw [jkolut _ _ b2, div_pow, e2]; field_simp; norm_num
  · rw [jkrogla _ _ b1, div_pow, e1]; field_simp; norm_num

example := kviz3_obroc 1 1 2 3 4 5 9.81 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dno_obstaja 1 1 9.81 1 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 1 1 one_pos))
  (dno_obstaja 2 3 9.81 1 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkolut 2 3 (by norm_num)))
  (dno_obstaja 4 5 9.81 1 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [jobroc, one_mul]))

/-- Kviz 3, odgovor: splošni izraz za v², razmerja in vrstni red (valj je vmes).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz3
besedilo: »Pri kotaljenju je $v^2 = 2gh/(1 + J/(mR^2))$. Krogla ima najmanjše razmerje $J/(mR^2) = 2/5$, zato je najhitrejša; obroč z razmerjem $1$ je najpočasnejši.« -/
theorem kviz3 (m₁ R₁ m₂ R₂ m₃ R₃ g h v₁ v₂ v₃ : ℝ) (hg : 0 < g) (hh : 0 < h) (a1 : 0 < m₁) (b1 : 0 < R₁) (a2 : 0 < m₂) (b2 : 0 < R₂)
    (a3 : 0 < m₃) (b3 : 0 < R₃) (h1 : Dno m₁ (Jkrogla m₁ R₁) R₁ g h v₁) (h2 : Dno m₂ (Jkolut m₂ R₂) R₂ g h v₂)
    (h3 : Dno m₃ (Jobroc m₃ R₃) R₃ g h v₃) :
    (∀ m J R v : ℝ, 0 < m → 0 ≤ J → 0 < R → Dno m J R g h v → v ^ 2 = 2 * g * h / (1 + J / (m * R ^ 2))) ∧
      Jkrogla m₁ R₁ / (m₁ * R₁ ^ 2) = 2 / 5 ∧ Jkolut m₂ R₂ / (m₂ * R₂ ^ 2) = 1 / 2 ∧ Jobroc m₃ R₃ / (m₃ * R₃ ^ 2) = 1 ∧ v₂ < v₁ ∧ v₃ < v₂ :=
  ⟨fun _ _ _ _ a b c H => dno_kv a b c (dno_energija a c H), (dno_r a1 b1 hg hh (by norm_num) (jkrogla _ _ b1) h1).2.2,
    (dno_r a2 b2 hg hh (by norm_num) (jkolut _ _ b2) h2).2.2, (dno_r a3 b3 hg hh zero_le_one (by rw [jobroc, one_mul]) h3).2.2,
    vrstni_red hg hh a1 b1 a2 b2 a3 b3 h1 h2 h3⟩

example := (kviz3 1 1 2 3 4 5 9.81 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dno_obstaja 1 1 9.81 1 (2 / 5) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkrogla 1 1 one_pos))
  (dno_obstaja 2 3 9.81 1 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (jkolut 2 3 (by norm_num)))
  (dno_obstaja 4 5 9.81 1 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [jobroc, one_mul]))).1 1 (1 / 2 * 1 * 1 ^ 2) 1 _
  (by norm_num) (by norm_num) (by norm_num) (dno_obstaja 1 1 9.81 1 (1 / 2) _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl)

/-- Kviz 4: iz ohranjene vrtilne količine Γ = Jω ≠ 0 in manjšega J sledi večja energija Γ²/(2J).
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz4
besedilo: »Ker je $W_k = \Gamma^2/(2J)$ in se $J$ zmanjša, se kinetična energija poveča; razliko opravijo mišice.« -/
theorem kviz4 (J₁ J₂ ω₁ ω₂ G : ℝ) (h2 : 0 < J₂) (hJ : J₂ < J₁) (hG : G ≠ 0) (e1 : G = J₁ * ω₁) (e2 : G = J₂ * ω₂) :
    1 / 2 * J₁ * ω₁ ^ 2 = G ^ 2 / (2 * J₁) ∧ 1 / 2 * J₁ * ω₁ ^ 2 < 1 / 2 * J₂ * ω₂ ^ 2 := by
  have h1 : 0 < J₁ := h2.trans hJ
  have a := (primer3_obrazec J₁ J₂ ω₁ ω₂ G h1 h2 e1 e2).1
  have b := (primer3_obrazec J₂ J₁ ω₂ ω₁ G h2 h1 e2 e1).1
  exact ⟨a, by rw [a, b]; exact div_lt_div_of_pos_left (by positivity) (by positivity) (by linarith)⟩

example := kviz4 6 2 1 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: s pospeškom »ωt« = 200 dobiš 4,0·10⁻⁴, prav pa je α = ω/t.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz5-mnozenje
besedilo: »Kotno hitrost si s časom pomnožil, namesto da bi jo delil: $\alpha = \omega/t$.« -/
theorem kviz5_mnozenje (al : ℝ) (h : 400 = al * 0.5) : al = 400 / 0.5 ∧ (2 * 10 ^ (-6 : ℤ) * (400 * 0.5) : ℝ) = 4 * 10 ^ (-4 : ℤ) ∧
    2 * 10 ^ (-6 : ℤ) * (400 * 0.5) ≠ 2 * 10 ^ (-6 : ℤ) * al := by
  have : al = 800 := by linarith
  rw [this]; norm_num

example := kviz5_mnozenje 800 (by norm_num)

/-- Kviz 5: Jω = 8,0·10⁻⁴ je vrtilna količina; navor je njena sprememba na časovno enoto, 1,6·10⁻³.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz5-gama
besedilo: »To je vrtilna količina $J\omega$ (v $\mathrm{kg\,m^2/s}$), ne navor. Navor je sprememba vrtilne količine na enoto časa.« -/
theorem kviz5_gama : (2 * 10 ^ (-6 : ℤ) * 400 : ℝ) = 8 * 10 ^ (-4 : ℤ) ∧ (2 * 10 ^ (-6 : ℤ) * 400 / 0.5 : ℝ) = 1.6 * 10 ^ (-3 : ℤ) ∧
    (2 * 10 ^ (-6 : ℤ) * 400 : ℝ) ≠ 1.6 * 10 ^ (-3 : ℤ) := by norm_num

/-- Kviz 5, odgovor: enakomerno pospeševanje iz mirovanja do 400 v 0,50 s, navor Jα.
trditev: UNI-ULFKKT-FIZ/vrtenje-togega-telesa#kviz5
besedilo: »$\alpha = \omega/t = 400\,\mathrm{s^{-1}}/0{,}50\,\mathrm{s} = 800\,\mathrm{s^{-2}}$, zato $M = J\alpha = 2{,}0 \cdot 10^{-6}\,\mathrm{kg\,m^2} \cdot 800\,\mathrm{s^{-2}} = 1{,}6 \cdot 10^{-3}\,\mathrm{N\,m}$.« -/
theorem kviz5 (w : ℝ → ℝ) (al : ℝ) (h0 : w 0 = 0) (hw : ∀ t, HasDerivAt w al t) (h1 : w 0.5 = 400) : al = 400 / 0.5 ∧ (400 / 0.5 : ℝ) = 800 ∧
    2 * 10 ^ (-6 : ℤ) * al = 1.6 * 10 ^ (-3 : ℤ) := by
  have d : ∀ t, HasDerivAt (fun t => w t - al * t) 0 t := fun t =>
    ((hw t).sub ((hasDerivAt_id' t).const_mul al)).congr_deriv (by ring)
  have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) 0.5 0
  simp only [h0, h1] at this
  have e : al = 800 := by linarith
  rw [e]; norm_num

example := kviz5 (fun t => 800 * t) 800 (by simp) (fun t => ((hasDerivAt_id' t).const_mul 800).congr_deriv (by ring)) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.VrtenjeTogegaTelesa
