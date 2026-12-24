/-
vir: content/lessons/UNI-ULFS-STATKIN/kinematika-togega-telesa.md
sha256: ca4bda0f8f632fbdb542099304365998960abbccfd49e88fca165e3d696d5752
Model: ravnina so kompleksna števila, `⟨x, y⟩` je vektor s komponentama x, y, ‖z‖ njegova dolžina, `sk a b` skalarni produkt, `kr ω r` = ω k × r = (−ωy, ωx) (enakost z vektorskim produktom v prostoru je v izreku `ravninsko`).
Togo telo: `T A φ b t` = A(t) + e^(iφ(t)) b je lega točke z lego b v telesu (izhodišče telesa v A, zasuk φ). Ustreznost tega modela potrjuje izrek `dokaz_hitrosti`, ki ω dobi samo iz stalnih razdalj.
`V vA ω r` = vA + ω k × r in `Ac aA α ω r` = aA + α k × r − ω² r sta hitrost in pospešek točke z lego r glede na A (izreka `hitrosti`, `pospeski`). Pozitivna smer je nasprotna od urinega kazalca,
ω, α imata predznak, velikosti pišemo z |ω|. Kotaljenje brez spodrsavanja: hitrost stične točke je nič. Koti v stopinjah: `st`. »≈« so meje na zapisana mesta. Dolžine v m, časi v s.
Ni v Leanu: polodiji, prostorsko gibanje, uporaba v stroki, zgodba o parnih strojih, risbi, besedila nalog, ponujeni odgovori kviza, razvrstitev primerov gibanja (ojnica, lestev, vrtavka).
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFS_STATKIN.KinematikaTogegaTelesa

open Real Set
open scoped Matrix

/-! ## Orodje -/

/-- Vektorski produkt ω k × r v ravnini. -/
noncomputable def kr (w : ℝ) (r : ℂ) : ℂ := ⟨-(w * r.im), w * r.re⟩
/-- Skalarni produkt. -/
noncomputable def sk (a b : ℂ) : ℝ := a.re * b.re + a.im * b.im
/-- Lega točke b togega telesa ob času t. -/
noncomputable def T (A : ℝ → ℂ) (f : ℝ → ℝ) (b : ℂ) (t : ℝ) : ℂ := A t + Complex.exp (f t * Complex.I) * b
/-- Hitrost točke z lego r glede na točko s hitrostjo a. -/
noncomputable def V (a : ℂ) (w : ℝ) (r : ℂ) : ℂ := a + kr w r
/-- Pospešek točke z lego r glede na točko s pospeškom a. -/
noncomputable def Ac (a : ℂ) (al w : ℝ) (r : ℂ) : ℂ := a + kr al r - ((w ^ 2 : ℝ) : ℂ) * r
/-- Stopinje v radiane. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- pomozno -/
theorem V_re (a : ℂ) (w : ℝ) (r : ℂ) : (V a w r).re = a.re - w * r.im := by simp [V, kr]; ring
/-- pomozno -/
theorem V_im (a : ℂ) (w : ℝ) (r : ℂ) : (V a w r).im = a.im + w * r.re := by simp [V, kr]
/-- pomozno -/
theorem Ac_re (a : ℂ) (al w : ℝ) (r : ℂ) : (Ac a al w r).re = a.re - al * r.im - w ^ 2 * r.re := by simp only [Ac, kr, Complex.sub_re, Complex.add_re, Complex.re_ofReal_mul]; ring
/-- pomozno -/
theorem Ac_im (a : ℂ) (al w : ℝ) (r : ℂ) : (Ac a al w r).im = a.im + al * r.re - w ^ 2 * r.im := by simp only [Ac, kr, Complex.sub_im, Complex.add_im, Complex.im_ofReal_mul]
/-- pomozno -/
theorem kr_eq (w : ℝ) (r : ℂ) : kr w r = w * Complex.I * r := by apply Complex.ext <;> simp [kr]
/-- pomozno -/
theorem dol (z : ℂ) : ‖z‖ = √(z.re ^ 2 + z.im ^ 2) := by rw [Complex.norm_def, Complex.normSq_apply, sq, sq]
/-- pomozno -/
theorem dol2 (z : ℂ) : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by rw [dol, Real.sq_sqrt (by positivity)]
/-- pomozno -/
theorem nkr (w : ℝ) (r : ℂ) : ‖kr w r‖ = |w| * ‖r‖ := by rw [kr_eq, norm_mul, norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs]
/-- pomozno -/
theorem prv (w : ℝ) (r : ℂ) : sk (kr w r) r = 0 := by simp only [sk, kr]; ring
/-- pomozno -/
theorem krkr (w : ℝ) (r : ℂ) : kr w (kr w r) = -((w ^ 2 : ℝ) : ℂ) * r := by rw [kr_eq, kr_eq]; push_cast; linear_combination (w : ℂ) ^ 2 * r * Complex.I_sq
/-- pomozno -/
theorem kvp {r : ℂ} (h : r ≠ 0) : 0 < r.re ^ 2 + r.im ^ 2 := by rw [← dol2]; exact pow_pos (norm_pos_iff.2 h) 2
/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  exact ⟨by linarith [Real.lt_sqrt_of_sq_lt h2], by linarith [(Real.sqrt_lt' he).2 h3]⟩
/-- pomozno -/
theorem dT {A : ℝ → ℂ} {f : ℝ → ℝ} {a : ℂ} {w t : ℝ} (hA : HasDerivAt A a t) (hf : HasDerivAt f w t) (b : ℂ) : HasDerivAt (T A f b) (a + kr w (T A f b t - A t)) t := by
  refine (hA.add (((hf.ofReal_comp.mul_const Complex.I).cexp).mul_const b)).congr_deriv ?_
  rw [kr_eq, T]; ring

/-! ## Razlaga: togo telo -/

/-- V modelu telesa je razdalja med poljubnima točkama ves čas enaka.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#togo-telo
besedilo: »**Definicija.** **Togo telo** je telo, pri katerem je razdalja med poljubnima točkama ves čas enaka: $|\vec{r}_B - \vec{r}_A| = \text{konst.}$« -/
theorem togo_telo (A : ℝ → ℂ) (f : ℝ → ℝ) (a b : ℂ) (t : ℝ) : ‖T A f b t - T A f a t‖ = ‖b - a‖ := by
  rw [T, T, show A t + Complex.exp (f t * Complex.I) * b - (A t + Complex.exp (f t * Complex.I) * a) = Complex.exp (f t * Complex.I) * (b - a) by ring, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]

/-- Če pri vrtenju s kotno hitrostjo W(t) (vektor v prostoru) hitrosti W × r vseh vektorjev r iz ravnine z = 0 ostanejo v tej ravnini, je W = ω k in tudi odvod je α k; W × r je tedaj `kr ω r`.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#ravninsko
besedilo: »vrtenje je tedaj vedno okoli osi, pravokotne na ravnino, zato je kotna hitrost $\vec{\omega} = \omega\,\vec{k}$ in kotni pospešek $\vec{\alpha} = \alpha\,\vec{k}$« -/
theorem ravninsko (W : ℝ → Fin 3 → ℝ) (h : ∀ t x y, (W t ⨯₃ ![x, y, 0]) 2 = 0) : (∀ t, W t = W t 2 • ![0, 0, 1]) ∧ (∀ t (al : Fin 3 → ℝ), (∀ i, HasDerivAt (fun s => W s i) (al i) t) → al = al 2 • ![0, 0, 1]) ∧
    ∀ t (r : ℂ), W t ⨯₃ ![r.re, r.im, 0] = ![(kr (W t 2) r).re, (kr (W t 2) r).im, 0] := by
  have h0 : ∀ t, W t 0 = 0 := fun t => by have := h t 0 1; simpa [cross_apply] using this
  have h1 : ∀ t, W t 1 = 0 := fun t => by have := h t 1 0; simpa [cross_apply] using this
  refine ⟨fun t => ?_, fun t al k => ?_, fun t r => ?_⟩
  · ext i; fin_cases i <;> simp [h0, h1]
  · have a0 := k 0; have a1 := k 1
    simp only [h0, h1] at a0 a1
    have b0 := a0.unique (hasDerivAt_const t (0 : ℝ)); have b1 := a1.unique (hasDerivAt_const t (0 : ℝ))
    ext i; fin_cases i <;> simp [b0, b1]
  · ext i; fin_cases i <;> simp [cross_apply, h0, h1, kr]

example := (ravninsko (fun t => ![0, 0, 5 * t]) (fun t x y => by simp [cross_apply])).2.1 1 ![0, 0, 5] (fun i => by fin_cases i <;> simp <;> first | exact hasDerivAt_const _ _ | simpa using (hasDerivAt_id (1 : ℝ)).const_mul 5)

/-- pomozno -/
theorem hitrosti0 {A : ℝ → ℂ} {f : ℝ → ℝ} (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (a b : ℂ) (t : ℝ) : deriv (T A f b) t = deriv (T A f a) t + kr (deriv f t) (T A f b t - T A f a t) := by
  rw [(dT (hA t).hasDerivAt (hf t).hasDerivAt b).deriv, (dT (hA t).hasDerivAt (hf t).hasDerivAt a).deriv, kr_eq, kr_eq, kr_eq]; ring
/-- pomozno -/
theorem pospeski0 {A : ℝ → ℂ} {f : ℝ → ℝ} (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (hA' : Differentiable ℝ (deriv A)) (hf' : Differentiable ℝ (deriv f)) (a b : ℂ) (t : ℝ) :
    deriv (deriv (T A f b)) t = deriv (deriv (T A f a)) t + kr (deriv (deriv f) t) (T A f b t - T A f a t) - ((deriv f t ^ 2 : ℝ) : ℂ) * (T A f b t - T A f a t) := by
  have k : ∀ c, deriv (deriv (T A f c)) t = deriv (deriv A) t + kr (deriv (deriv f) t) (T A f c t - A t) - ((deriv f t ^ 2 : ℝ) : ℂ) * (T A f c t - A t) := fun c => by
    have e : deriv (T A f c) = fun s => deriv A s + ((deriv f s : ℝ) : ℂ) * Complex.I * (T A f c s - A s) := funext fun s => by rw [(dT (hA s).hasDerivAt (hf s).hasDerivAt c).deriv, kr_eq]
    rw [e]
    have d := (hA' t).hasDerivAt.add (((hf' t).hasDerivAt.ofReal_comp.mul_const Complex.I).mul ((dT (hA t).hasDerivAt (hf t).hasDerivAt c).sub (hA t).hasDerivAt))
    refine (d.congr_deriv ?_).deriv
    simp only [Pi.sub_apply]
    rw [kr_eq, kr_eq]; push_cast
    linear_combination ((deriv f t : ℝ) : ℂ) ^ 2 * (T A f c t - A t) * Complex.I_sq
  rw [k b, k a, kr_eq, kr_eq, kr_eq]; ring

/-- Translacija: ω = 0 ves čas. Hitrosti in pospeški vseh točk so enaki, vektor med točkama je stalen (daljica ostaja vzporedna sama sebi). Če je ω = 0 le v enem trenutku in α ≠ 0, so enake samo hitrosti:
pospeška točk z r ≠ 0 se razlikujeta za α k × r.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#translacija
besedilo: »vse točke imajo v danem trenutku enako hitrost in enak pospešek; daljica v telesu ostaja vzporedna sama sebi« -/
theorem translacija (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (hA' : Differentiable ℝ (deriv A)) (h : ∀ s, deriv f s = 0) (a b : ℂ) (t : ℝ) :
    deriv (T A f b) t = deriv (T A f a) t ∧ deriv (deriv (T A f b)) t = deriv (deriv (T A f a)) t ∧ (∀ s, T A f b s - T A f a s = T A f b t - T A f a t) ∧ ∀ (aA r : ℂ) (al : ℝ), al ≠ 0 → r ≠ 0 → Ac aA al 0 r ≠ aA := by
  have e : deriv f = fun _ => 0 := funext h
  refine ⟨by rw [hitrosti0 hA hf a b, h, kr_eq]; simp, ?_, fun s => ?_, fun aA r al h1 h2 k => ?_⟩
  · rw [pospeski0 hA hf hA' (by rw [e]; exact differentiable_const _) a b, e]; simp [kr_eq]
  · rw [T, T, T, T, is_const_of_deriv_eq_zero hf h s t]; ring
  · have : ‖kr al r‖ = 0 := by rw [norm_eq_zero]; simpa [Ac] using k
    rw [nkr] at this
    exact (mul_pos (abs_pos.2 h1) (norm_pos_iff.2 h2)).ne' this

example := translacija (fun t => ((5 * t : ℝ) : ℂ)) (fun _ => 2) (fun t => ((hasDerivAt_id t).const_mul (5 : ℝ)).ofReal_comp.differentiableAt) (differentiable_const _) (by
  have : deriv (fun t : ℝ => ((5 * t : ℝ) : ℂ)) = fun _ => ((5 * 1 : ℝ) : ℂ) := funext fun t => ((hasDerivAt_id t).const_mul (5 : ℝ)).ofReal_comp.deriv
  rw [this]; exact differentiable_const _) (fun s => deriv_const s _) 1 2 3
example := (translacija (fun _ => 0) (fun _ => 2) (differentiable_const _) (differentiable_const _) (by simp) (fun s => deriv_const s _) 1 2 3).2.2.2 0 1 1 one_ne_zero one_ne_zero

/-- Nepremična os O: točka ostaja na krogu okoli O in ima velikost hitrosti |ω| r.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#vrtenje-os
besedilo: »**vrtenje okoli nepremične osi**: točke krožijo, $v = \omega r$;« -/
theorem vrtenje_os (O : ℂ) (f : ℝ → ℝ) (hf : Differentiable ℝ f) (b : ℂ) (t : ℝ) : ‖T (fun _ => O) f b t - O‖ = ‖b‖ ∧ ‖deriv (T (fun _ => O) f b) t‖ = |deriv f t| * ‖T (fun _ => O) f b t - O‖ := by
  refine ⟨by rw [T, add_sub_cancel_left, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul], ?_⟩
  rw [(dT (hasDerivAt_const t O) (hf t).hasDerivAt b).deriv, zero_add, nkr]

example := vrtenje_os 1 (fun t => 5 * t) (differentiable_id.const_mul 5) 2 3

/-! ## Razlaga: hitrosti -/

/-- Izrek o hitrostih: hitrosti sta odvoda leg dveh točk telesa, ω je odvod zasuka.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#hitrosti
besedilo: »$$\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB},$$« -/
theorem hitrosti (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (a b : ℂ) (t : ℝ) : deriv (T A f b) t = deriv (T A f a) t + kr (deriv f t) (T A f b t - T A f a t) := hitrosti0 hA hf a b t

example := hitrosti (fun _ => 1) (fun t => 5 * t) (differentiable_const _) (differentiable_id.const_mul 5) 0 2 3

/-- Relativna hitrost (|ω| je velikost kotne hitrosti).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#relativna
besedilo: »Relativna hitrost $\vec{\omega} \times \vec{r}_{AB}$ je pravokotna na $AB$ in ima velikost $\omega\,|AB|$.« -/
theorem relativna (w : ℝ) (r : ℂ) : sk (kr w r) r = 0 ∧ ‖kr w r‖ = |w| * ‖r‖ := ⟨prv w r, nkr w r⟩

/-- pomozno -/
theorem konst {b : ℝ → ℂ} {b' : ℂ} {t : ℝ} (hb : HasDerivAt b b' t) (K : ∀ s, ‖b s‖ = ‖b t‖) : 2 * sk (b t) b' = 0 := by
  have h1 : HasDerivAt (fun s => (b s).re) b'.re t := Complex.reCLM.hasFDerivAt.comp_hasDerivAt t hb
  have h2 : HasDerivAt (fun s => (b s).im) b'.im t := Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hb
  have h := (h1.pow 2).add (h2.pow 2)
  have e : ((fun s => (b s).re) ^ 2 + (fun s => (b s).im) ^ 2) = fun _ => ‖b t‖ ^ 2 := funext fun s => by
    simp only [Pi.add_apply, Pi.pow_apply]; rw [← dol2, K]
  rw [e] at h
  have := h.unique (hasDerivAt_const t _)
  rw [sk]; norm_num at this; linarith
/-- pomozno -/
theorem obst {r v : ℂ} (h : r ≠ 0) (k : sk r v = 0) : ∃! w : ℝ, v = kr w r := by
  have p := kvp h
  rw [sk] at k
  refine ⟨(r.re * v.im - r.im * v.re) / (r.re ^ 2 + r.im ^ 2), ?_, fun y hy => ?_⟩
  · apply Complex.ext <;> simp only [kr] <;> field_simp
    · linear_combination r.re * k
    · linear_combination r.im * k
  · rw [eq_div_iff p.ne', hy]; simp only [kr]; ring
/-- pomozno -/
theorem enaka {b c : ℝ → ℂ} {t w₁ w₂ : ℝ} (hb : HasDerivAt b (kr w₁ (b t)) t) (hc : HasDerivAt c (kr w₂ (c t)) t) (Kb : ∀ s, ‖b s‖ = ‖b t‖) (Kc : ∀ s, ‖c s‖ = ‖c t‖) (Kd : ∀ s, ‖c s - b s‖ = ‖c t - b t‖) (b0 : b t ≠ 0) :
    kr w₂ (c t) = kr w₁ (c t) := by
  have p := kvp b0
  have k := konst (hc.sub hb) Kd
  simp only [sk, kr, Pi.sub_apply, Complex.sub_re, Complex.sub_im] at k
  have k2 : (w₁ - w₂) * ((b t).re * (c t).im - (b t).im * (c t).re) = 0 := by linarith
  rcases mul_eq_zero.1 k2 with h | h
  · rw [show w₂ = w₁ by linarith]
  · obtain ⟨l, hl⟩ : ∃ l, l = sk (b t) (c t) / ‖b t‖ ^ 2 := ⟨_, rfl⟩
    have po : ∀ s, 2 * sk (b s) (c s) = ‖b s‖ ^ 2 + ‖c s‖ ^ 2 - ‖c s - b s‖ ^ 2 := fun s => by rw [dol2, dol2, dol2, sk, Complex.sub_re, Complex.sub_im]; ring
    have q : ∀ s, ‖c s - (l : ℂ) * b s‖ ^ 2 = ‖c s‖ ^ 2 - 2 * sk (b s) (c s) * l + l ^ 2 * ‖b s‖ ^ 2 := fun s => by
      rw [dol2, dol2, dol2, sk, Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring
    have z : ‖c t‖ ^ 2 - 2 * sk (b t) (c t) * l + l ^ 2 * ‖b t‖ ^ 2 = 0 := by
      rw [hl, dol2, dol2, sk]; field_simp
      linear_combination ((b t).re * (c t).im - (b t).im * (c t).re) * h
    have e : c = fun s => (l : ℂ) * b s := funext fun s => by
      have : ‖c s - (l : ℂ) * b s‖ ^ 2 = 0 := by rw [q, po, Kb, Kc, Kd, ← po, z]
      exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this))
    have u := (hb.const_mul (l : ℂ))
    rw [← e] at u
    rw [hc.unique u, congrFun e t, kr_eq, kr_eq]; ring

/-- Dokaz iz togosti: iz stalnih razdalj med točkami A, B, C (B, C različni od A) sledi r · (v_B − v_A) = 0 in en sam ω, isti za para AB in AC, s katerim je v_B − v_A = ω k × r_AB. Zasuk φ tu ni predpostavljen;
da je v modelu ω odvod zasuka, pove izrek `hitrosti`.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#dokaz-hitrosti
besedilo: »Ker je telo togo, je $\vec{r}_{AB} \cdot \vec{r}_{AB} = \text{konst.}$; odvod da $2\,\vec{r}_{AB} \cdot \dot{\vec{r}}_{AB} = 0$. Vektor $\dot{\vec{r}}_{AB} = \vec{v}_B - \vec{v}_A$ je torej pravokoten na $\vec{r}_{AB}$, v ravnini pa ga zato lahko zapišemo kot $\omega\,\vec{k} \times \vec{r}_{AB}$« -/
theorem dokaz_hitrosti (A B C : ℝ → ℂ) (vA vB vC : ℂ) (t : ℝ) (hA : HasDerivAt A vA t) (hB : HasDerivAt B vB t) (hC : HasDerivAt C vC t) (K1 : ∀ s, ‖B s - A s‖ = ‖B t - A t‖) (K2 : ∀ s, ‖C s - A s‖ = ‖C t - A t‖)
    (K3 : ∀ s, ‖C s - B s‖ = ‖C t - B t‖) (h1 : B t ≠ A t) (h2 : C t ≠ A t) : 2 * sk (B t - A t) (vB - vA) = 0 ∧ ∃! w : ℝ, vB - vA = kr w (B t - A t) ∧ vC - vA = kr w (C t - A t) := by
  have b := konst (hB.sub hA) K1
  have c := konst (hC.sub hA) K2
  simp only [Pi.sub_apply] at b c
  refine ⟨b, ?_⟩
  obtain ⟨w₁, e1, u1⟩ := obst (sub_ne_zero.2 h1) (by linarith)
  obtain ⟨w₂, e2, u2⟩ := obst (sub_ne_zero.2 h2) (by linarith)
  have hb := (hB.sub hA).congr_deriv e1
  have hc := (hC.sub hA).congr_deriv e2
  have k := enaka hb hc K1 K2 (fun s => by simp only [Pi.sub_apply, sub_sub_sub_cancel_right]; exact K3 s) (sub_ne_zero.2 h1)
  exact ⟨w₁, ⟨e1, by rw [e2]; exact k⟩, fun y hy => u1 y hy.1⟩

/-- pomozno -/
theorem zgT (b : ℂ) : HasDerivAt (T (fun _ => 0) (fun t => 5 * t) b) (0 + kr 5 (T (fun _ => 0) (fun t => 5 * t) b 0 - 0)) 0 := dT (hasDerivAt_const _ _) (by simpa using (hasDerivAt_id (0 : ℝ)).const_mul 5) b

example := dokaz_hitrosti _ _ _ _ _ _ 0 (zgT 0) (zgT 1) (zgT 2) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (by simp [T]) (by simp [T])

/-- pomozno -/
theorem proj {vA vB r : ℂ} {w : ℝ} (h : vB = V vA w r) : sk vA (r / ‖r‖) = sk vB (r / ‖r‖) := by
  have e : ∀ v : ℂ, sk v (r / ‖r‖) = sk v r / ‖r‖ := fun v => by rw [sk, sk, Complex.div_ofReal_re, Complex.div_ofReal_im]; ring
  rw [e, e, h]; congr 1; simp only [sk, V_re, V_im]; ring

/-- Projekciji hitrosti dveh točk telesa na zveznico, e = r_AB/|r_AB|.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#projekcije
besedilo: »$$\vec{v}_A \cdot \vec{e}_{AB} = \vec{v}_B \cdot \vec{e}_{AB}.$$« -/
theorem projekcije (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (a b e : ℂ) (t : ℝ) (he : e = (T A f b t - T A f a t) / ‖T A f b t - T A f a t‖) : sk (deriv (T A f a) t) e = sk (deriv (T A f b) t) e := by
  rw [he]; exact proj (hitrosti0 hA hf a b t)

example := projekcije (fun _ => 1) (fun t => 5 * t) (differentiable_const _) (differentiable_id.const_mul 5) 0 2 _ 3 rfl

/-! ## Razlaga: trenutni pol -/

/-- Kolo se kotali v desno (ω v smeri urinega kazalca, tu −ω z ω > 0): relativna hitrost točke z lego r glede na os; vrh je v (0, R), stična točka v (0, −R).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#kolo-vrh
besedilo: »Relativna hitrost vrtenja je pravokotna na $SB$ in ima velikost $\omega R$; na vrhu kaže naprej, enako kot $\vec{v}_S$. Pri kotaljenju brez spodrsavanja je $\omega R = v_S$, zato ima vrh hitrost $2v_S$. Ob tleh kaže relativna hitrost nazaj in se z $v_S$ odšteje na nič.« -/
theorem kolo_vrh (v w R : ℝ) (hw : 0 < w) (hR : 0 < R) : (∀ r : ℂ, ‖r‖ = R → sk (kr (-w) r) r = 0 ∧ ‖kr (-w) r‖ = w * R) ∧ kr (-w) ⟨0, R⟩ = ⟨w * R, 0⟩ ∧ 0 < w * R ∧ (V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0 ↔ w * R = v) ∧
    (w * R = v → V ⟨v, 0⟩ (-w) ⟨0, R⟩ = ⟨2 * v, 0⟩ ∧ kr (-w) ⟨0, -R⟩ = ⟨-v, 0⟩) := by
  refine ⟨fun r hr => ⟨prv _ _, by rw [nkr, abs_neg, abs_of_pos hw, hr]⟩, by apply Complex.ext <;> simp [kr], by positivity, ?_, fun h => ⟨?_, ?_⟩⟩
  · rw [Complex.ext_iff, V_re, V_im]; simp [sub_eq_zero, eq_comm]
  · apply Complex.ext <;> simp [V_re, V_im, h]; ring
  · apply Complex.ext <;> simp [kr, h]

example := (kolo_vrh 5 10 0.5 (by norm_num) (by norm_num)).2.2.2.2 (by norm_num)
example := (kolo_vrh 5 10 1 (by norm_num) (by norm_num)).1 1 (by simp)

/-- pomozno -/
theorem pol {w : ℝ} (hw : w ≠ 0) (vA p : ℂ) : V vA w p = 0 ↔ p = kr w vA / ((w ^ 2 : ℝ) : ℂ) := by
  have h : (w : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hw
  rw [V, kr_eq, kr_eq]; push_cast
  constructor <;> intro e
  · rw [eq_div_iff (pow_ne_zero 2 h)]; linear_combination -(w : ℂ) * Complex.I * e + (w : ℂ) ^ 2 * p * Complex.I_sq
  · rw [e]; field_simp; linear_combination vA * Complex.I_sq
/-- pomozno -/
theorem okoli {w : ℝ} {vA p : ℂ} (h : V vA w p = 0) (r : ℂ) : V vA w r = kr w (r - p) ∧ ‖V vA w r‖ = |w| * ‖r - p‖ ∧ sk (V vA w r) (r - p) = 0 := by
  have e : V vA w r = kr w (r - p) := by rw [V, kr_eq] at *; rw [kr_eq]; linear_combination h
  exact ⟨e, by rw [e, nkr], by rw [e, prv]⟩
/-- pomozno -/
theorem poldol {w : ℝ} (hw : w ≠ 0) {vA p : ℂ} (h : V vA w p = 0) : ‖p‖ = ‖vA‖ / |w| ∧ sk p vA = 0 ∧ vA = kr w (0 - p) := by
  have a := okoli h 0
  have z : V vA w 0 = vA := by simp [V, kr_eq]
  rw [z] at a
  refine ⟨?_, ?_, a.1⟩
  · rw [a.2.1, zero_sub, norm_neg]; field_simp
  · have := a.2.2; simp only [sk, zero_sub, Complex.neg_re, Complex.neg_im] at *; linarith

/-- Obstoj in enoličnost pola; pol je na premici skozi A, pravokotni na v_A.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pol-obstoj
besedilo: »**Izrek.** Če je $\omega \ne 0$, trenutni pol obstaja in je en sam. Leži na premici skozi $A$, pravokotni na $\vec{v}_A$, na razdalji« -/
theorem pol_obstoj (vA : ℂ) (w : ℝ) (hw : w ≠ 0) : (∃! p, V vA w p = 0) ∧ ∀ p, V vA w p = 0 → sk p vA = 0 ∧ ‖p‖ = ‖vA‖ / |w| :=
  ⟨⟨_, (pol hw vA _).2 rfl, fun _ h => (pol hw vA _).1 h⟩, fun _ h => ⟨(poldol hw h).2.1, (poldol hw h).1⟩⟩

/-- pomozno -/
theorem zgp : V ⟨-2, 0⟩ 4 ⟨0, -0.5⟩ = 0 := by apply Complex.ext <;> norm_num [V_re, V_im]

example := pol_obstoj 5 2 two_ne_zero
example := (pol_obstoj ⟨-2, 0⟩ 4 (by norm_num)).2 _ zgp

/-- Razdalja pola od A (ω tu pomeni velikost |ω|).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pol-razdalja
besedilo: »$$r_{AP} = \frac{v_A}{\omega},$$« -/
theorem pol_razdalja (vA p : ℂ) (w : ℝ) (hw : w ≠ 0) (h : V vA w p = 0) : ‖p‖ = ‖vA‖ / |w| := (poldol hw h).1

example := pol_razdalja _ _ 4 (by norm_num) zgp

/-- A se okoli P vrti v smeri ω: v_A = ω k × r_PA; za vsako točko B velja v_B = ω k × r_PB.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pol-hitrost
besedilo: »na tisti strani, da se $A$ okoli $P$ vrti v smeri $\omega$. Hitrost vsake točke $B$ je tedaj $v_B = \omega\,r_{PB}$ in je pravokotna na $PB$.« -/
theorem pol_hitrost (vA p r : ℂ) (w : ℝ) (hw : w ≠ 0) (h : V vA w p = 0) : vA = kr w (0 - p) ∧ V vA w r = kr w (r - p) ∧ ‖V vA w r‖ = |w| * ‖r - p‖ ∧ sk (V vA w r) (r - p) = 0 := ⟨(poldol hw h).2.2, okoli h r⟩

example := pol_hitrost _ _ 3 4 (by norm_num) zgp

/-- Koraki dokaza.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pol-dokaz
besedilo: »Iščemo $P$ z $\vec{v}_P = \vec{v}_A + \vec{\omega} \times \vec{r}_{AP} = 0$. Pomnožimo vektorsko z $\vec{\omega}$ z leve: $\vec{\omega} \times \vec{v}_A + \vec{\omega} \times (\vec{\omega} \times \vec{r}_{AP}) = 0$. Ker je $\vec{r}_{AP}$ v ravnini, je $\vec{\omega} \times (\vec{\omega} \times \vec{r}_{AP}) = -\omega^2\vec{r}_{AP}$, zato $\vec{r}_{AP} = \dfrac{\vec{\omega} \times \vec{v}_A}{\omega^2}$. Rešitev je ena sama in ima velikost $v_A/\omega$.« -/
theorem pol_dokaz (vA p : ℂ) (w : ℝ) (hw : w ≠ 0) (h : vA + kr w p = 0) : kr w vA + kr w (kr w p) = 0 ∧ kr w (kr w p) = -((w ^ 2 : ℝ) : ℂ) * p ∧ p = kr w vA / ((w ^ 2 : ℝ) : ℂ) ∧ ‖p‖ = ‖vA‖ / |w| := by
  refine ⟨?_, krkr w p, (pol hw vA p).1 h, (poldol hw h).1⟩
  have : kr w vA + kr w (kr w p) = kr w (vA + kr w p) := by simp only [kr_eq]; ring
  rw [this, h, kr_eq, mul_zero]

example := pol_dokaz _ _ 4 (by norm_num) zgp

/-- pomozno -/
theorem vzp {vA r : ℂ} {w k : ℝ} (h : V vA w r = k * vA) (n : sk r vA ≠ 0) : k = 1 ∧ w = 0 := by
  have a := congrArg Complex.re h; have b := congrArg Complex.im h
  rw [V_re, Complex.re_ofReal_mul] at a; rw [V_im, Complex.im_ofReal_mul] at b
  have q : (k - 1) * sk r vA = 0 := by rw [sk]; linear_combination -r.re * a - r.im * b
  have k1 : k = 1 := by have := (mul_eq_zero.1 q).resolve_right n; linarith
  refine ⟨k1, ?_⟩
  rw [k1] at a b
  by_contra hw
  have r1 : r.im = 0 := (mul_eq_zero.1 (show w * r.im = 0 by linarith)).resolve_left hw
  have r2 : r.re = 0 := (mul_eq_zero.1 (show w * r.re = 0 by linarith)).resolve_left hw
  exact n (by rw [sk, r1, r2]; ring)

/-- Vzporedni hitrosti (v_B = k v_A), ki nista pravokotni na zveznico: ω = 0, v_B = v_A in točke s hitrostjo nič ni.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#vzporedni
besedilo: »pravokotnici sta vzporedni (hitrosti vzporedni, $A$ in $B$ ne na skupni pravokotnici): $P$ je »v neskončnosti«, $\omega = 0$, telo se ta trenutek giblje translatorno in $\vec{v}_A = \vec{v}_B$;« -/
theorem vzporedni (vA r : ℂ) (w k : ℝ) (h : V vA w r = k * vA) (n : sk r vA ≠ 0) : w = 0 ∧ V vA w r = vA ∧ ¬ ∃ p, V vA w p = 0 := by
  obtain ⟨h1, h2⟩ := vzp h n
  refine ⟨h2, by rw [h, h1]; simp, fun ⟨p, hp⟩ => n ?_⟩
  have : vA = 0 := by rw [h2, V, kr_eq] at hp; simpa using hp
  rw [this]; simp [sk]

example := vzporedni 1 1 0 1 (by simp [V, kr_eq]) (by simp [sk])

/-- Kotaljenje z ω ≠ 0: hitrost stične točke (0, −R) je nič, zato je pol v njej in nikjer drugje; to je natanko v_S = ωR.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#kotaljenje-pol
besedilo: »Pri kotaljenju brez spodrsavanja je pol v stični točki, zato $v_S = \omega R$.« -/
theorem kotaljenje_pol (v w R : ℝ) (hw : w ≠ 0) : (V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0 ↔ v = w * R) ∧ (V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0 → ∀ p, V ⟨v, 0⟩ (-w) p = 0 → p = ⟨0, -R⟩) := by
  refine ⟨?_, fun h p hp => by rw [(pol (neg_ne_zero.2 hw) _ _).1 hp, ← (pol (neg_ne_zero.2 hw) _ _).1 h]⟩
  rw [Complex.ext_iff, V_re, V_im]; simp [sub_eq_zero]

/-- pomozno -/
theorem zgk {v w R : ℝ} (h : v = w * R) : V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0 := by rw [h]; apply Complex.ext <;> simp [V_re, V_im]

example := (kotaljenje_pol 5 10 0.5 (by norm_num)).2 (zgk (by norm_num)) ⟨0, -0.5⟩ (zgk (by norm_num))

/-! ## Razlaga: pospeški -/

/-- Izrek o pospeških: pospeška sta druga odvoda leg, α je drugi odvod zasuka.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pospeski
besedilo: »$$\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}.$$« -/
theorem pospeski (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (hA' : Differentiable ℝ (deriv A)) (hf' : Differentiable ℝ (deriv f)) (a b : ℂ) (t : ℝ) :
    deriv (deriv (T A f b)) t = deriv (deriv (T A f a)) t + kr (deriv (deriv f) t) (T A f b t - T A f a t) - ((deriv f t ^ 2 : ℝ) : ℂ) * (T A f b t - T A f a t) := pospeski0 hA hf hA' hf' a b t

/-- pomozno -/
theorem zg5 : Differentiable ℝ (fun t : ℝ => 5 * t) ∧ Differentiable ℝ (deriv fun t : ℝ => 5 * t) := by
  refine ⟨differentiable_id.const_mul 5, ?_⟩
  have : (deriv fun t : ℝ => 5 * t) = fun _ => 5 := funext fun t => by simp
  rw [this]; exact differentiable_const _

example := pospeski (fun _ => 1) (fun t => 5 * t) (differentiable_const _) zg5.1 (by simp) zg5.2 0 2 3

/-- Koraka izpeljave: odvod vektorja r_AB in dvojni vektorski produkt.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pospeski-izpeljava
besedilo: »Odvajamo izrek o hitrostih: $\dot{\vec{\omega}} = \vec{\alpha}$ in $\dot{\vec{r}}_{AB} = \vec{\omega} \times \vec{r}_{AB}$, torej $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} + \vec{\omega} \times (\vec{\omega} \times \vec{r}_{AB})$; zadnji člen je v ravnini enak $-\omega^2\vec{r}_{AB}$.« -/
theorem pospeski_izpeljava (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (hA' : Differentiable ℝ (deriv A)) (hf' : Differentiable ℝ (deriv f)) (a b : ℂ) (t w : ℝ) (r : ℂ) (hw : w = deriv f t)
    (hr : r = T A f b t - T A f a t) : deriv (fun s => T A f b s - T A f a s) t = kr w r ∧ deriv (deriv (T A f b)) t = deriv (deriv (T A f a)) t + kr (deriv (deriv f) t) r + kr w (kr w r) ∧ kr w (kr w r) = -((w ^ 2 : ℝ) : ℂ) * r := by
  refine ⟨?_, ?_, krkr w r⟩
  · have d := (dT (hA t).hasDerivAt (hf t).hasDerivAt b).sub (dT (hA t).hasDerivAt (hf t).hasDerivAt a)
    refine (d.congr_deriv ?_).deriv
    rw [hw, hr, kr_eq, kr_eq, kr_eq]; ring
  · rw [krkr, pospeski0 hA hf hA' hf' a b, hw, hr]; ring

example := pospeski_izpeljava (fun _ => 1) (fun t => 5 * t) (differentiable_const _) zg5.1 (by simp) zg5.2 0 2 3 _ _ rfl rfl

/-! ## Primer 1: kolo -/

/-- Kotaljenje brez spodrsavanja: ω iz pogoja, da stična točka miruje, in hitrost točke z lego r glede na os.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer1-obrazca
besedilo: »$\omega = \dfrac{v_S}{R}$, $v_B = \omega\,r_{PB}$ (pol $P$ v stični točki)« -/
theorem primer1_obrazca (v w R : ℝ) (hw : 0 < w) (hR : 0 < R) (h : V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0) (r : ℂ) : w = v / R ∧ ‖V ⟨v, 0⟩ (-w) r‖ = w * ‖r - ⟨0, -R⟩‖ := by
  have := (kotaljenje_pol v w R hw.ne').1.1 h
  refine ⟨by rw [this]; field_simp, ?_⟩
  rw [(okoli h r).2.1, abs_neg, abs_of_pos hw]

example := primer1_obrazca 5 10 0.5 (by norm_num) (by norm_num) (zgk (by norm_num)) 1

/-- Kotna hitrost: pri v = 5 in R = 0,35 stična točka miruje natanko pri tem ω.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer1-kotna
besedilo: »Stična točka ne drsi, zato je pol: $\omega = 5{,}0/0{,}35\,\mathrm{s^{-1}} \approx 14{,}3\,\mathrm{s^{-1}}$.« -/
theorem primer1_kotna : (∀ w : ℝ, V ⟨5.0, 0⟩ (-w) ⟨0, -0.35⟩ = 0 ↔ w = 5.0 / 0.35) ∧ |(5.0 / 0.35 : ℝ) - 14.3| < 0.05 := by
  refine ⟨fun w => ?_, by norm_num [abs_lt]⟩
  rw [Complex.ext_iff, V_re, V_im, eq_div_iff (by norm_num)]; simp only [Complex.zero_re, Complex.zero_im, mul_zero, add_zero, and_true]; constructor <;> intro h <;> linarith

/-- Vrh (0, R).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer1-vrh
besedilo: »Vrh je od pola oddaljen $2R$: $v_{vrh} = \omega \cdot 2R = 2v_S = 10\,\mathrm{m/s}$, vodoravno naprej.« -/
theorem primer1_vrh (v w R : ℝ) (hR : 0 < R) (h : V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0) : ‖(⟨0, R⟩ : ℂ) - ⟨0, -R⟩‖ = 2 * R ∧ V ⟨v, 0⟩ (-w) ⟨0, R⟩ = ⟨w * (2 * R), 0⟩ ∧ w * (2 * R) = 2 * v ∧ (2 * 5.0 : ℝ) = 10 := by
  have e : v = w * R := by have := congrArg Complex.re h; rw [V_re] at this; simp at this; linarith
  refine ⟨?_, by rw [e]; apply Complex.ext <;> simp [V_re, V_im]; ring, by rw [e]; ring, by norm_num⟩
  rw [dol]; simp only [Complex.sub_re, Complex.sub_im]
  rw [show (0 - 0 : ℝ) ^ 2 + (R - -R) ^ 2 = (2 * R) ^ 2 by ring, Real.sqrt_sq (by positivity)]

example := primer1_vrh 5 (5 / 0.35) 0.35 (by norm_num) (zgk (by norm_num))

/-- Ob tleh je točka v polu.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer1-tla
besedilo: »Ob tleh je lučka v polu: $v_{tla} = 0$.« -/
theorem primer1_tla (v w R : ℝ) (h : v = w * R) : ‖V ⟨v, 0⟩ (-w) ⟨0, -R⟩‖ = 0 := by rw [zgk h, norm_zero]

example := primer1_tla 5 10 0.5 (by norm_num)

/-- pomozno -/
theorem spredaj {v w R : ℝ} (hv : 0 ≤ v) (hR : 0 < R) (h : v = w * R) : ‖(⟨R, 0⟩ : ℂ) - ⟨0, -R⟩‖ = R * √2 ∧ V ⟨v, 0⟩ (-w) ⟨R, 0⟩ = ⟨v, -v⟩ ∧ ‖V ⟨v, 0⟩ (-w) ⟨R, 0⟩‖ = v * √2 := by
  have e : V ⟨v, 0⟩ (-w) ⟨R, 0⟩ = ⟨v, -v⟩ := by apply Complex.ext <;> simp [V_re, V_im, h]
  refine ⟨?_, e, ?_⟩
  · rw [dol]; simp only [Complex.sub_re, Complex.sub_im]
    rw [show (R - 0) ^ 2 + (0 - -R) ^ 2 = R ^ 2 * 2 by ring, Real.sqrt_mul (sq_nonneg R), Real.sqrt_sq hR.le]
  · rw [e, dol, show v ^ 2 + (-v) ^ 2 = v ^ 2 * 2 by ring, Real.sqrt_mul (sq_nonneg v), Real.sqrt_sq hv]
/-- pomozno -/
theorem r2 : 1.41421 < √2 ∧ √2 < 1.41422 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Točka (R, 0) spredaj v višini osi: hitrost (v, −v) kaže naprej in navzdol, enako v obe smeri (kot −45°), in je pravokotna na zveznico s polom.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer1-spredaj
besedilo: »Točka v višini osi spredaj je od pola oddaljena $R\sqrt{2}$: $v_{spredaj} = v_S\sqrt{2} \approx 7{,}07\,\mathrm{m/s}$, pod $45^\circ$ navzdol naprej (pravokotno na zveznico s polom).« -/
theorem primer1_spredaj (v w R : ℝ) (hv : 0 < v) (hR : 0 < R) (h : v = w * R) : ‖(⟨R, 0⟩ : ℂ) - ⟨0, -R⟩‖ = R * √2 ∧ ‖V ⟨v, 0⟩ (-w) ⟨R, 0⟩‖ = v * √2 ∧ Complex.arg (V ⟨v, 0⟩ (-w) ⟨R, 0⟩) = -(π / 4) ∧
    sk (V ⟨v, 0⟩ (-w) ⟨R, 0⟩) (⟨R, 0⟩ - ⟨0, -R⟩) = 0 ∧ |5.0 * √2 - 7.07| < 0.005 := by
  obtain ⟨a, b, c⟩ := spredaj hv.le hR h
  refine ⟨a, c, ?_, (okoli (zgk h) _).2.2, by rw [abs_lt]; constructor <;> linarith [r2.1, r2.2]⟩
  have s : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have e : (⟨v, -v⟩ : ℂ) = ((v * √2 : ℝ) : ℂ) * (Complex.cos ((-(π / 4) : ℝ) : ℂ) + Complex.sin ((-(π / 4) : ℝ) : ℂ) * Complex.I) := by
    rw [← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_neg, Real.sin_neg, Real.cos_pi_div_four, Real.sin_pi_div_four]
    apply Complex.ext <;> simp <;> linear_combination -(v / 2) * s
  have := pi_pos
  rw [b, e, Complex.arg_mul_cos_add_sin_mul_I (by positivity) ⟨by linarith, by linarith⟩]

example := primer1_spredaj 5 (5 / 0.35) 0.35 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2: lestev -/

/-- pomozno -/
theorem s40 : (0.766044 < cos (st 40) ∧ cos (st 40) < 0.766045) ∧ (0.642787 < sin (st 40) ∧ sin (st 40) < 0.642788) := by
  have p := pi_pos
  have h3 : 4 * cos (st 40) ^ 3 - 3 * cos (st 40) = -(1 / 2) := by
    rw [← Real.cos_three_mul, show 3 * st 40 = π - π / 3 by rw [st]; ring, Real.cos_pi_sub, Real.cos_pi_div_three]
  have h5 : 1 / 2 < cos (st 40) := by
    rw [← Real.cos_pi_div_three]; exact Real.cos_lt_cos_of_nonneg_of_le_pi (by rw [st]; positivity) (by linarith) (by rw [st]; linarith)
  have hs : 0 < sin (st 40) := sin_pos_of_pos_of_lt_pi (by rw [st]; positivity) (by rw [st]; linarith)
  have hq := sin_sq_add_cos_sq (st 40)
  generalize cos (st 40) = c at *; generalize sin (st 40) = s at *
  have m : ∀ a : ℝ, 1 / 2 < a → 0 < 4 * (c ^ 2 + c * a + a ^ 2) - 3 := fun a ha => by nlinarith
  have c1 : 0.766044 < c := by
    by_contra h; push Not at h
    have := mul_nonneg (sub_nonneg.2 h) (m 0.766044 (by norm_num)).le
    nlinarith
  have c2 : c < 0.766045 := by
    by_contra h; push Not at h
    have := mul_nonneg (sub_nonneg.2 h) (m 0.766045 (by norm_num)).le
    nlinarith
  exact ⟨⟨c1, c2⟩, by by_contra h; push Not at h; nlinarith, by by_contra h; push Not at h; nlinarith⟩
/-- pomozno -/
theorem lestev {L u w s c : ℝ} (hL : 0 < L) (hs : 0 < s) (h : (V ⟨u, 0⟩ w ⟨-(L * c), L * s⟩).re = 0) : w = u / (L * s) ∧ V ⟨u, 0⟩ w ⟨0, L * s⟩ = 0 := by
  rw [V_re] at h; simp only at h
  refine ⟨by rw [eq_div_iff (by positivity)]; linarith, ?_⟩
  apply Complex.ext <;> simp [V_re, V_im]; linarith

/-- Lestev dolžine L pod kotom φ: A = (L cos φ, 0) s hitrostjo (v_A, 0), B = (0, L sin φ) z navpično hitrostjo. Točka P = (L cos φ, L sin φ) nad A in v višini B je pol.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-obrazci
besedilo: »$P$ = presečišče navpičnice skozi $A$ in vodoravnice skozi $B$; $\omega = \dfrac{v_A}{r_{PA}}$, $v = \omega\,r_P$« -/
theorem primer2_obrazci (L u w f : ℝ) (A B P : ℂ) (hL : 0 < L) (hf : 0 < sin f) (hw : 0 < w) (eA : A = ⟨L * cos f, 0⟩) (eB : B = ⟨0, L * sin f⟩) (eP : P = ⟨A.re, B.im⟩) (h : (V ⟨u, 0⟩ w (B - A)).re = 0) :
    V ⟨u, 0⟩ w (P - A) = 0 ∧ w = u / ‖A - P‖ ∧ ∀ X, ‖V ⟨u, 0⟩ w (X - A)‖ = w * ‖X - P‖ := by
  have e1 : B - A = ⟨-(L * cos f), L * sin f⟩ := by rw [eA, eB]; apply Complex.ext <;> simp
  have e2 : P - A = ⟨0, L * sin f⟩ := by rw [eP, eA, eB]; apply Complex.ext <;> simp
  rw [e1] at h
  obtain ⟨h1, h2⟩ := lestev hL hf h
  have e3 : ‖A - P‖ = L * sin f := by rw [← norm_neg, neg_sub, e2, dol]; simp; rw [Real.sqrt_sq (by positivity)]
  refine ⟨by rw [e2]; exact h2, by rw [e3]; exact h1, fun X => ?_⟩
  rw [← e2] at h2
  rw [(okoli h2 (X - A)).2.1, abs_of_pos hw, sub_sub_sub_cancel_right]

example := primer2_obrazci 2 1 0.5 (π / 2) _ _ _ two_pos (by simp) (by norm_num) rfl rfl rfl (by simp [V_re]; norm_num)

/-- Razdalji do pola P = (L cos φ, L sin φ); 5,0 · 0,643 = 3,215 je računano z zaokroženim sinusom, natančno 3,2139.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-razdalji
besedilo: »$r_{PA} = L\sin\varphi = 5{,}0 \cdot 0{,}643\,\mathrm{m} \approx 3{,}21\,\mathrm{m}$, $r_{PB} = L\cos\varphi \approx 3{,}83\,\mathrm{m}$.« -/
theorem primer2_razdalji : |sin (st 40) - 0.643| < 0.0005 ∧ |5 * sin (st 40) - 3.21| < 0.005 ∧ |(5.0 * 0.643 : ℝ) - 3.21| ≤ 0.005 ∧ |5 * cos (st 40) - 3.83| < 0.005 ∧
    ‖(⟨5 * cos (st 40), 0⟩ : ℂ) - ⟨5 * cos (st 40), 5 * sin (st 40)⟩‖ = 5 * sin (st 40) ∧ ‖(⟨0, 5 * sin (st 40)⟩ : ℂ) - ⟨5 * cos (st 40), 5 * sin (st 40)⟩‖ = 5 * cos (st 40) := by
  have h := s40
  refine ⟨by rw [abs_lt]; constructor <;> linarith [h.2.1, h.2.2], by rw [abs_lt]; constructor <;> linarith [h.2.1, h.2.2], by norm_num [abs_le], by rw [abs_lt]; constructor <;> linarith [h.1.1, h.1.2], ?_, ?_⟩
  · rw [dol]; simp only [Complex.sub_re, Complex.sub_im]
    rw [sub_self, zero_sub, neg_sq, zero_pow two_ne_zero, zero_add, Real.sqrt_sq (by linarith [h.2.1])]
  · rw [dol]; simp only [Complex.sub_re, Complex.sub_im]
    rw [sub_self, zero_sub, neg_sq, zero_pow two_ne_zero, add_zero, Real.sqrt_sq (by linarith [h.1.1])]

/-- pomozno -/
theorem w40 : |1.2 / (5 * sin (st 40)) - 0.3734| < 0.0001 := by
  have h := s40
  have p : 0 < 5 * sin (st 40) := by linarith [h.2.1]
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [h.2.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [h.2.1]

/-- Kotna hitrost z nezaokroženo razdaljo 5 sin 40° (z zaokroženo 3,21 bi bil količnik 0,3738).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-kotna
besedilo: »\omega = v_A/r_{PA}« -/
theorem primer2_kotna (w : ℝ) (h : (V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩).re = 0) : w = 1.2 / (5 * sin (st 40)) ∧ |5 * sin (st 40) - 3.21| < 0.005 ∧ |w - 0.373| < 0.0005 := by
  have k := (lestev (by norm_num) (by linarith [s40.2.1]) h).1
  have q := abs_lt.1 w40
  exact ⟨k, primer2_razdalji.2.1, by rw [k, abs_lt]; constructor <;> linarith [q.1, q.2]⟩

/-- pomozno -/
theorem zgl : (V ⟨1.2, 0⟩ (1.2 / (5 * sin (st 40))) ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩).re = 0 := by
  have : 0 < 5 * sin (st 40) := by linarith [s40.2.1]
  rw [V_re]; simp only; rw [div_mul_cancel₀ _ this.ne', sub_self]

example := primer2_kotna _ zgl

/-- Hitrost zgornjega konca, tudi kot v_A cot φ.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-vb
besedilo: »$v_B = \omega\,r_{PB} = 0{,}373 \cdot 3{,}83\,\mathrm{m/s} \approx 1{,}43\,\mathrm{m/s}$, navzdol. Isto da $v_A\cot\varphi = 1{,}2 \cdot 1{,}192\,\mathrm{m/s}$.« -/
theorem primer2_vb (w : ℝ) (h : (V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩).re = 0) : V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩ = ⟨0, -(w * (5 * cos (st 40)))⟩ ∧ |w * (5 * cos (st 40)) - 1.43| < 0.005 ∧
    w * (5 * cos (st 40)) = 1.2 * (cos (st 40) / sin (st 40)) ∧ |cos (st 40) / sin (st 40) - 1.192| < 0.0005 ∧ |(1.2 * 1.192 : ℝ) - 1.43| < 0.005 ∧ |(0.373 * 3.83 : ℝ) - 1.43| < 0.005 := by
  have k := (lestev (by norm_num) (by linarith [s40.2.1]) h).1
  have q := s40
  have p : 0 < sin (st 40) := by linarith [q.2.1]
  have e : w * (5 * cos (st 40)) = 1.2 * (cos (st 40) / sin (st 40)) := by rw [k]; field_simp
  have b : |cos (st 40) / sin (st 40) - 1.192| < 0.0005 := by
    rw [abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [q.2.2, q.1.1]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [q.2.1, q.1.2]
  have b' := abs_lt.1 b
  refine ⟨?_, by rw [e, abs_lt]; constructor <;> linarith [b'.1, b'.2], e, b, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  apply Complex.ext
  · exact h
  · rw [V_im]; simp only; ring

example := primer2_vb _ zgl

/-- Sredina lestve: oddaljenost od pola je L/2 pri vsakem kotu.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-sredina
besedilo: »Sredina $M$ je od pola oddaljena za polovico diagonale pravokotnika, torej $L/2$: $v_M = 0{,}373 \cdot 2{,}5\,\mathrm{m/s} \approx 0{,}93\,\mathrm{m/s}$.« -/
theorem primer2_sredina : (∀ L f : ℝ, 0 < L → ‖(⟨L * cos f / 2, L * sin f / 2⟩ : ℂ) - ⟨L * cos f, L * sin f⟩‖ = L / 2) ∧ |(0.373 * 2.5 : ℝ) - 0.93| < 0.005 ∧
    ∀ w : ℝ, (V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩).re = 0 → ‖V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40) / 2), 5 * sin (st 40) / 2⟩‖ = w * 2.5 ∧ |w * 2.5 - 0.93| < 0.005 := by
  have g : ∀ L f : ℝ, 0 < L → √((L * cos f / 2) ^ 2 + (L * sin f / 2) ^ 2) = L / 2 := fun L f h => by
    rw [show (L * cos f / 2) ^ 2 + (L * sin f / 2) ^ 2 = (L / 2) ^ 2 by linear_combination (L ^ 2 / 4) * sin_sq_add_cos_sq f, Real.sqrt_sq (by positivity)]
  refine ⟨fun L f h => ?_, by norm_num [abs_lt], fun w h => ?_⟩
  · rw [dol, ← g L f h]; congr 1; simp only [Complex.sub_re, Complex.sub_im]; ring
  · obtain ⟨k, z⟩ := lestev (by norm_num) (by linarith [s40.2.1]) h
    have q := abs_lt.1 w40
    rw [← k] at q
    refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [q.1, q.2]⟩
    rw [(okoli z _).2.1, abs_of_pos (by linarith [q.1]), dol, show (2.5 : ℝ) = 5 / 2 by norm_num, ← g 5 (st 40) (by norm_num)]
    congr 2; simp only [Complex.sub_re, Complex.sub_im]; ring

example := primer2_sredina.2.2 _ zgl
example := primer2_sredina.1 2 1 two_pos

/-- Projekciji na lestev (enotski vektor (−cos φ, sin φ)) sta po velikosti v_A cos φ in v_B sin φ in sta enaki.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer2-preizkus
besedilo: »Preizkus s projekcijami na $AB$: $v_A\cos\varphi = 1{,}2 \cdot 0{,}766 \approx 0{,}919\,\mathrm{m/s}$ in $v_B\sin\varphi = 1{,}43 \cdot 0{,}643 \approx 0{,}919\,\mathrm{m/s}$. ✓« -/
theorem primer2_preizkus (w : ℝ) (h : (V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩).re = 0) : 1.2 * cos (st 40) = w * (5 * cos (st 40)) * sin (st 40) ∧ |1.2 * cos (st 40) - 0.919| < 0.0005 ∧ |(1.2 * 0.766 : ℝ) - 0.919| < 0.0005 ∧
    |(1.43 * 0.643 : ℝ) - 0.919| < 0.0005 := by
  have q := s40
  have p : 0 < sin (st 40) := by linarith [q.2.1]
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [q.1.1, q.1.2], by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [(lestev (by norm_num) p h).1]; field_simp

example := primer2_preizkus _ zgl

/-! ## Primer 3: ročični mehanizem -/

/-- pomozno -/
theorem k3 : (1.732050 < √3 ∧ √3 < 1.732051) ∧ √3 ^ 2 = 3 := ⟨⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩, Real.sq_sqrt (by norm_num)⟩
/-- pomozno -/
theorem k61 : (7.810249 < √61 ∧ √61 < 7.81025) ∧ √61 ^ 2 = 61 := ⟨⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩, Real.sq_sqrt (by norm_num)⟩
/-- Lega A. -/
noncomputable def A3 : ℂ := ⟨1 / 20, √3 / 20⟩
/-- Vektor od A do B. -/
noncomputable def r3 : ℂ := ⟨√61 / 20, -(√3 / 20)⟩
/-- Hitrost A. -/
noncomputable def v3 : ℂ := V 0 20 A3
/-- Pospešek A pri enakomernem vrtenju ročice. -/
noncomputable def a3 : ℂ := Ac 0 0 20 A3
/-- Lega pola ojnice. -/
noncomputable def P3 : ℂ := ⟨1 / 20 + √61 / 20, √3 * (1 / 20 + √61 / 20)⟩
/-- pomozno -/
theorem v3c : v3 = ⟨-√3, 1⟩ := by apply Complex.ext <;> simp [v3, V_re, V_im, A3] <;> ring
/-- pomozno -/
theorem a3c : a3 = ⟨-20, -(20 * √3)⟩ := by apply Complex.ext <;> simp [a3, Ac_re, Ac_im, A3] <;> ring
/-- pomozno -/
theorem rv (w u : ℝ) : V v3 w r3 = ⟨u, 0⟩ ↔ w = -(20 / √61) ∧ u = -(√3 + √3 / √61) := by
  have p : 0 < √61 := by linarith [k61.1.1]
  rw [v3c, Complex.ext_iff, V_re, V_im, r3]; simp only
  constructor
  · rintro ⟨h1, h2⟩
    have hw : w = -(20 / √61) := by field_simp; linarith
    refine ⟨hw, ?_⟩
    rw [← h1, hw]; field_simp; ring
  · rintro ⟨rfl, rfl⟩
    constructor
    · field_simp; ring
    · field_simp; ring
/-- pomozno -/
theorem ra (al a : ℝ) : Ac a3 al (-(20 / √61)) r3 = ⟨a, 0⟩ ↔ al = 24000 / 3721 * (√3 * √61) ∧ a = -20 + √3 / 20 * al - 400 / 61 * (√61 / 20) := by
  have p : 0 < √61 := by linarith [k61.1.1]
  have e : (-(20 / √61)) ^ 2 = 400 / 61 := by rw [neg_sq, div_pow, k61.2]; norm_num
  have s := k61.2
  rw [a3c, Complex.ext_iff, Ac_re, Ac_im, e, r3]; simp only
  constructor
  · rintro ⟨h1, h2⟩
    have : al = 24000 / 3721 * (√3 * √61) := by linear_combination (20 * √61 / 61) * h2 - al / 61 * s
    exact ⟨this, by linarith⟩
  · rintro ⟨h1, h2⟩
    refine ⟨by linarith, ?_⟩
    rw [h1]; linear_combination (1200 / 3721 * √3) * s
/-- pomozno -/
theorem k361 : 13.5277 < √3 * √61 ∧ √3 * √61 < 13.5278 := by
  have a := k3.1; have b := k61.1
  constructor
  · nlinarith [mul_lt_mul'' a.1 b.1 (by norm_num) (by norm_num)]
  · nlinarith [mul_lt_mul'' a.2 b.2 (by positivity) (by positivity)]
/-- pomozno -/
theorem w3 : |20 / √61 - 2.5607| < 0.0001 := by
  have h := k61.1
  have p : 0 < √61 := by linarith
  rw [abs_lt]
  exact ⟨by rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith, by rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith⟩
/-- pomozno -/
theorem u3 : |√3 + √3 / √61 - 1.9538| < 0.0001 := by
  have h := k61; have a := k3.1; have k := k361
  have p : 0 < √61 := by linarith [h.1.1]
  rw [show √3 / √61 = √3 * √61 / 61 by field_simp; rw [h.2], abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem d61 : √0.1525 = √61 / 20 := by rw [show (0.1525 : ℝ) = 61 / 20 ^ 2 by norm_num, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]

/-- pomozno -/
theorem kot3 : |arcsin (√3 / 8) - st 12.5| < st 0.05 := by
  have p := pi_gt_d6; have p' := pi_lt_d6
  have q : 0.216 < √3 / 8 ∧ √3 / 8 < 0.217 := by constructor <;> linarith [k3.1.1, k3.1.2]
  have x1 : 0.217 < st 12.45 ∧ st 12.45 < 0.2174 := by rw [st]; constructor <;> linarith
  have y1 : 0.219 < st 12.55 ∧ st 12.55 < 0.2191 := by rw [st]; constructor <;> linarith
  have b1 := (abs_le.1 (Real.sin_bound (x := st 12.45) (by rw [abs_of_pos (by linarith only [x1.1])]; linarith only [x1.2]))).2
  have b2 := (abs_le.1 (Real.sin_bound (x := st 12.55) (by rw [abs_of_pos (by linarith only [y1.1])]; linarith only [y1.2]))).1
  rw [abs_of_pos (by linarith only [x1.1])] at b1; rw [abs_of_pos (by linarith only [y1.1])] at b2
  have x3 : 0.0102 ≤ st 12.45 ^ 3 := le_trans (by norm_num) (pow_le_pow_left₀ (by norm_num) x1.1.le 3)
  have x5 : st 12.45 ^ 5 ≤ 0.001 := le_trans (pow_le_pow_left₀ (by linarith only [x1.1]) x1.2.le 5) (by norm_num)
  have y3 : st 12.55 ^ 3 ≤ 0.0106 := le_trans (pow_le_pow_left₀ (by linarith only [y1.1]) y1.2.le 3) (by norm_num)
  have y5 : st 12.55 ^ 5 ≤ 0.001 := le_trans (pow_le_pow_left₀ (by linarith only [y1.1]) y1.2.le 5) (by norm_num)
  have g1 := (Real.lt_arcsin_iff_sin_lt ⟨by linarith only [x1.1, p], by linarith only [x1.2, p]⟩ ⟨by linarith only [q.1], by linarith only [q.2]⟩).2 (show sin (st 12.45) < √3 / 8 by linarith only [b1, x3, x5, x1.2, q.1])
  have g2 := (Real.arcsin_lt_iff_lt_sin ⟨by linarith only [q.1], by linarith only [q.2]⟩ ⟨by linarith only [y1.1, p], by linarith only [y1.2, p]⟩).2 (show √3 / 8 < sin (st 12.55) by linarith only [b2, y3, y5, y1.1, q.2])
  rw [st] at g1 g2; rw [st, st, abs_lt]; constructor <;> linarith only [g1, g2]

/-- Lega: A = r(cos 60°, sin 60°); B je na osi x desno od A (x ≥ 0,050) v razdalji 0,40.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-lega
besedilo: »**Lega.** Izhodišče v $O$, os $x$ vzdolž premice drsnika. $A = (0{,}050;\ 0{,}0866)\,\mathrm{m}$. Za $B$ velja $(x_B - 0{,}050)^2 + 0{,}0866^2 = 0{,}40^2$, zato $x_B = 0{,}050 + \sqrt{0{,}1525}\,\mathrm{m} \approx 0{,}4405\,\mathrm{m}$. Ojnica je nagnjena za $\arcsin(0{,}0866/0{,}40) \approx 12{,}5^\circ$; $\vec{r}_{AB} = (0{,}3905;\ -0{,}0866)\,\mathrm{m}$.« -/
theorem primer3_lega : A3 = ⟨0.10 * cos (π / 3), 0.10 * sin (π / 3)⟩ ∧ (0.10 * cos (π / 3) = 0.050 ∧ |0.10 * sin (π / 3) - 0.0866| < 0.00005) ∧ (∀ x : ℝ, 0.050 ≤ x → ((x - 0.050) ^ 2 + (0.10 * sin (π / 3)) ^ 2 = 0.40 ^ 2 ↔ x = 0.050 + √0.1525)) ∧
    |0.050 + √0.1525 - 0.4405| < 0.00005 ∧ |arcsin (0.10 * sin (π / 3) / 0.40) - st 12.5| < st 0.05 ∧ ⟨0.050 + √0.1525, 0⟩ - A3 = r3 ∧ (|r3.re - 0.3905| < 0.00005 ∧ |r3.im - -0.0866| < 0.00005) := by
  have h := k3; have k := k61
  rw [d61, Real.cos_pi_div_three, Real.sin_pi_div_three]
  refine ⟨by apply Complex.ext <;> simp only [A3] <;> ring, ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [h.1.1, h.1.2]⟩, fun x hx => ?_, by rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], ?_, ?_, ?_⟩
  · have e : (x - 0.050) ^ 2 + (0.10 * (√3 / 2)) ^ 2 = 0.40 ^ 2 ↔ (x - 0.050) ^ 2 = (√61 / 20) ^ 2 := by
      rw [mul_pow, div_pow, div_pow, h.2, k.2]; constructor <;> intro q <;> norm_num at q ⊢ <;> linarith
    rw [e, pow_left_inj₀ (by linarith) (by positivity) two_ne_zero]; constructor <;> intro q <;> linarith
  · have t : 0.10 * (√3 / 2) / 0.40 = √3 / 8 := by rw [div_eq_iff (by norm_num)]; ring
    rw [t]; exact kot3
  · apply Complex.ext <;> simp [A3, r3] <;> norm_num
  · simp only [r3]
    exact ⟨by rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], by rw [abs_lt]; constructor <;> linarith [h.1.1, h.1.2]⟩

example := primer3_lega.2.2.1 1 (by norm_num)

/-- pomozno -/
theorem p3n : ‖P3‖ = 2 * (1 / 20 + √61 / 20) ∧ ‖A3 - P3‖ = √61 / 10 ∧ ‖A3 + r3 - P3‖ = √3 * (1 / 20 + √61 / 20) := by
  have h := k3.2; have p := k61.1.1; have q := k3.1.1
  refine ⟨?_, ?_, ?_⟩ <;> rw [dol] <;> simp only [P3, A3, r3, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im]
  · rw [show ∀ x : ℝ, x ^ 2 + (√3 * x) ^ 2 = (2 * x) ^ 2 from fun x => by linear_combination x ^ 2 * h, Real.sqrt_sq (by positivity)]
  · rw [show (1 / 20 - (1 / 20 + √61 / 20)) ^ 2 + (√3 / 20 - √3 * (1 / 20 + √61 / 20)) ^ 2 = (√61 / 10) ^ 2 by linear_combination (√61 / 20) ^ 2 * h, Real.sqrt_sq (by positivity)]
  · rw [show (1 / 20 + √61 / 20 - (1 / 20 + √61 / 20)) ^ 2 + (√3 / 20 + -(√3 / 20) - √3 * (1 / 20 + √61 / 20)) ^ 2 = (√3 * (1 / 20 + √61 / 20)) ^ 2 by ring, Real.sqrt_sq (by positivity)]

/-- Točka P, ki je na pravokotnici na v_A skozi A (premica OA) in na navpičnici skozi B, je ena sama; je pol ojnice pri kotni hitrosti, pri kateri je v_B vodoravna.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-pol
besedilo: »**Pol ojnice.** $\vec{v}_A$ je pravokotna na $OA$, zato pol leži na premici $OA$; $\vec{v}_B$ je vodoravna, zato pol leži na navpičnici skozi $B$. Na premici $OA$ je $x = x_B$ pri razdalji $x_B/\cos 60^\circ \approx 0{,}881\,\mathrm{m}$ od $O$, zato $P = (0{,}4405;\ 0{,}7630)\,\mathrm{m}$, $r_{PA} \approx 0{,}881 - 0{,}100 = 0{,}781\,\mathrm{m}$, $r_{PB} \approx 0{,}763\,\mathrm{m}$.« -/
theorem primer3_pol : (∀ X : ℂ, sk (X - A3) v3 = 0 ∧ X.re = (A3 + r3).re ↔ X = P3) ∧ (∃ q : ℝ, P3 = q * A3) ∧ (∀ w u, V v3 w r3 = ⟨u, 0⟩ → V v3 w (P3 - A3) = 0) ∧ ‖P3‖ = P3.re / cos (π / 3) ∧ |‖P3‖ - 0.881| < 0.0005 ∧
    (|P3.re - 0.4405| < 0.00005 ∧ |P3.im - 0.7630| < 0.00005) ∧ ‖A3 - P3‖ = ‖P3‖ - 0.100 ∧ |‖A3 - P3‖ - 0.781| < 0.0005 ∧ |‖A3 + r3 - P3‖ - 0.763| < 0.0005 := by
  have h := k3; have k := k61; have m := k361; have n := p3n
  have p : 0 < √61 := by linarith [k.1.1]
  have o : |√3 * (1 / 20 + √61 / 20) - 0.7630| < 0.00005 := by rw [show √3 * (1 / 20 + √61 / 20) = √3 / 20 + √3 * √61 / 20 by ring, abs_lt]; constructor <;> linarith [h.1.1, h.1.2]
  have o' := abs_lt.1 o
  rw [n.1, n.2.1, n.2.2, v3c, Real.cos_pi_div_three]
  refine ⟨fun X => ?_, ⟨1 + √61, ?_⟩, fun w u e => ?_, by simp only [P3]; ring, by rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], ⟨by simp only [P3]; rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], o⟩, by ring,
    by rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], by rw [abs_lt]; constructor <;> linarith [o'.1, o'.2]⟩
  · rw [Complex.ext_iff, sk]; simp only [P3, A3, r3, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im]
    constructor
    · rintro ⟨a, b⟩; refine ⟨b, ?_⟩; rw [b] at a; linear_combination a
    · rintro ⟨a, b⟩; refine ⟨?_, a⟩; rw [a, b]; ring
  · apply Complex.ext
    · rw [Complex.re_ofReal_mul]; simp only [P3, A3]; ring
    · rw [Complex.im_ofReal_mul]; simp only [P3, A3]; ring
  · rw [← v3c, rv] at e
    rw [e.1]
    apply Complex.ext <;> simp only [V_re, V_im, P3, A3, Complex.sub_re, Complex.sub_im, Complex.zero_re, Complex.zero_im] <;> field_simp <;> ring

/-- pomozno -/
theorem zg3 : V v3 (-(20 / √61)) r3 = ⟨-(√3 + √3 / √61), 0⟩ := (rv _ _).2 ⟨rfl, rfl⟩

example := primer3_pol.2.2.1 _ _ zg3

/-- Obrazci: velikost hitrosti A pri vrtenju ročice okoli O ter kotna hitrost člena in hitrost točke iz pola p (lege merimo od A); enačba pospeškov je izrek `pospeski`.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-obrazci
besedilo: »$v_A = \omega_1 r$, $\omega_2 = \dfrac{v_A}{r_{PA}}$, $v_B = \omega_2 r_{PB}$« -/
theorem primer3_obrazci (w₁ w₂ : ℝ) (OA p r : ℂ) (hp : p ≠ 0) (h : V (V 0 w₁ OA) w₂ p = 0) : ‖V 0 w₁ OA‖ = |w₁| * ‖OA‖ ∧ |w₂| = ‖V 0 w₁ OA‖ / ‖0 - p‖ ∧ ‖V (V 0 w₁ OA) w₂ r‖ = |w₂| * ‖r - p‖ := by
  refine ⟨by rw [V, zero_add, nkr], ?_, (okoli h r).2.1⟩
  have := (okoli h 0).2.1
  rw [show V (V 0 w₁ OA) w₂ 0 = V 0 w₁ OA by simp [V, kr_eq]] at this
  rw [this, zero_sub, norm_neg]; field_simp

example := primer3_obrazci 20 _ A3 _ 1 (fun h => by have := p3n.2.1; rw [← norm_neg, neg_sub, h, norm_zero] at this; linarith [k61.1.1]) (primer3_pol.2.2.1 _ _ zg3)

/-- Hitrosti: če je hitrost bata (u, 0), je kotna hitrost ojnice negativna (v smeri urinega kazalca), u pa negativen (proti O).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-hitrosti
besedilo: »**Hitrosti.** $v_A = 20 \cdot 0{,}10\,\mathrm{m/s} = 2{,}0\,\mathrm{m/s}$. $\omega_2 = 2{,}0/0{,}781\,\mathrm{s^{-1}} \approx 2{,}56\,\mathrm{s^{-1}}$ v smeri urinega kazalca (A leži med $O$ in $P$, $\vec{v}_A$ kaže levo navzgor). $v_B = 2{,}56 \cdot 0{,}763\,\mathrm{m/s} \approx 1{,}95\,\mathrm{m/s}$, proti $O$.« -/
theorem primer3_hitrosti (w u : ℝ) (h : V v3 w r3 = ⟨u, 0⟩) : ‖v3‖ = 20 * 0.10 ∧ (20 * 0.10 : ℝ) = 2.0 ∧ w = -(2.0 / ‖A3 - P3‖) ∧ |-w - 2.56| < 0.005 ∧ -u = -w * ‖A3 + r3 - P3‖ ∧ |-u - 1.95| < 0.005 ∧ |(2.0 / 0.781 : ℝ) - 2.56| < 0.005 ∧
    |(2.56 * 0.763 : ℝ) - 1.95| < 0.005 := by
  obtain ⟨h1, h2⟩ := (rv w u).1 h
  have a := abs_lt.1 w3; have b := abs_lt.1 u3; have p : 0 < √61 := by linarith [k61.1.1]
  refine ⟨?_, by norm_num, ?_, by rw [h1, abs_lt]; constructor <;> linarith [a.1, a.2], ?_, by rw [h2, abs_lt]; constructor <;> linarith [b.1, b.2], by norm_num [abs_lt], by norm_num [abs_lt]⟩
  · rw [v3c, dol]; simp only; rw [neg_sq, k3.2, show (3 : ℝ) + 1 ^ 2 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  · rw [p3n.2.1, h1]; field_simp; norm_num
  · rw [p3n.2.2, h1, h2]; field_simp; ring

example := primer3_hitrosti _ _ zg3

/-- Projekciji na AB (enotski vektor r_AB/0,40) sta enaki.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-preizkus
besedilo: »**Preizkus s projekcijami** na $AB$ ($\vec{e}_{AB} \approx (0{,}976;\ -0{,}217)$): $\vec{v}_A = (-1{,}732;\ 1{,}0)\,\mathrm{m/s}$ da $-1{,}69 - 0{,}22 \approx -1{,}91\,\mathrm{m/s}$; $\vec{v}_B = (-1{,}954;\ 0)$ da $-1{,}954 \cdot 0{,}976 \approx -1{,}91\,\mathrm{m/s}$. ✓« -/
theorem primer3_preizkus (w u : ℝ) (h : V v3 w r3 = ⟨u, 0⟩) : ‖r3‖ = 0.40 ∧ (|(r3 / ‖r3‖).re - 0.976| < 0.0005 ∧ |(r3 / ‖r3‖).im - -0.217| < 0.0005) ∧ (|v3.re - -1.732| < 0.0005 ∧ v3.im = 1.0) ∧ |u - -1.954| < 0.0005 ∧
    sk v3 (r3 / ‖r3‖) = sk ⟨u, 0⟩ (r3 / ‖r3‖) ∧ |sk v3 (r3 / ‖r3‖) - -1.91| < 0.005 ∧ (-1.69 - 0.22 : ℝ) = -1.91 ∧ |(-1.954 * 0.976 : ℝ) - -1.91| < 0.005 := by
  have h3 := k3; have k := k61; have m := k361; have b := abs_lt.1 u3
  have n : ‖r3‖ = 0.40 := by rw [dol, r3]; simp only; rw [show (√61 / 20) ^ 2 + (-(√3 / 20)) ^ 2 = 0.40 ^ 2 by linear_combination (1 / 400) * k.2 + (1 / 400) * h3.2, Real.sqrt_sq (by norm_num)]
  have e1 : (r3 / ((0.40 : ℝ) : ℂ)).re = √61 / 8 := by rw [Complex.div_ofReal_re, r3]; ring
  have e2 : (r3 / ((0.40 : ℝ) : ℂ)).im = -(√3 / 8) := by rw [Complex.div_ofReal_im, r3]; ring
  refine ⟨n, ?_, ?_, by rw [((rv w u).1 h).2, abs_lt]; constructor <;> linarith [b.1, b.2], proj h.symm, ?_, by norm_num, by norm_num [abs_lt]⟩
  · rw [n, e1, e2]; constructor <;> rw [abs_lt] <;> constructor <;> linarith [h3.1.1, h3.1.2, k.1.1, k.1.2]
  · rw [v3c]; exact ⟨by rw [abs_lt]; constructor <;> linarith [h3.1.1, h3.1.2], by norm_num⟩
  · rw [n, sk, e1, e2, v3c]; simp only
    rw [show -√3 * (√61 / 8) + 1 * -(√3 / 8) = -(√3 * √61) / 8 - √3 / 8 by ring, abs_lt]; constructor <;> linarith [h3.1.1, h3.1.2]

example := primer3_preizkus _ _ zg3

/-- Pospešek A pri stalni kotni hitrosti ročice: nasprotno usmerjen od OA.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-pospesek-a
besedilo: »**Pospešek $A$.** Ročica se vrti enakomerno, zato ima $A$ le centripetalni pospešek proti $O$: $\omega_1^2 r = 400 \cdot 0{,}10\,\mathrm{m/s^2} = 40\,\mathrm{m/s^2}$, $\vec{a}_A = (-20;\ -34{,}64)\,\mathrm{m/s^2}$.« -/
theorem primer3_pospesek_a : a3 = -((20 ^ 2 : ℝ) : ℂ) * A3 ∧ ‖a3‖ = 20 ^ 2 * 0.10 ∧ (400 * 0.10 : ℝ) = 40 ∧ a3.re = -20 ∧ |a3.im - -34.64| < 0.005 := by
  have h := k3
  refine ⟨by rw [a3, Ac, kr_eq]; push_cast; ring, ?_, by norm_num, by rw [a3c], by rw [a3c, abs_lt]; constructor <;> linarith [h.1.1, h.1.2]⟩
  rw [a3c, dol]; simp only; rw [show (-20 : ℝ) ^ 2 + (-(20 * √3)) ^ 2 = 40 ^ 2 by linear_combination 400 * h.2, Real.sqrt_sq (by norm_num)]; norm_num

/-- Členi enačbe pospeškov pri kotni hitrosti ojnice iz pogoja za hitrost bata.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-cleni
besedilo: »**Enačba pospeškov.** Z $\vec{\alpha}_2 = \alpha_2\vec{k}$ je $\vec{\alpha}_2 \times \vec{r}_{AB} = (0{,}0866\,\alpha_2;\ 0{,}3905\,\alpha_2)$, $\omega_2^2 \approx 6{,}557\,\mathrm{s^{-2}}$ in $\omega_2^2\vec{r}_{AB} \approx (2{,}561;\ -0{,}568)\,\mathrm{m/s^2}$. Pospešek bata je vodoraven, $\vec{a}_B = (a_B;\ 0)$.« -/
theorem primer3_cleni (w u : ℝ) (h : V v3 w r3 = ⟨u, 0⟩) : (∀ al, kr al r3 = ⟨√3 / 20 * al, √61 / 20 * al⟩) ∧ (|√3 / 20 - 0.0866| < 0.00005 ∧ |√61 / 20 - 0.3905| < 0.00005) ∧ |w ^ 2 - 6.557| < 0.0005 ∧
    (|(((w ^ 2 : ℝ) : ℂ) * r3).re - 2.561| < 0.0005 ∧ |(((w ^ 2 : ℝ) : ℂ) * r3).im - -0.568| < 0.0005) ∧ ∀ al a, Ac a3 al w r3 = ⟨a, 0⟩ ↔ a3 + kr al r3 - ((w ^ 2 : ℝ) : ℂ) * r3 = ⟨a, 0⟩ := by
  have h3 := k3.1; have k := k61.1
  have e : w ^ 2 = 400 / 61 := by rw [((rv w u).1 h).1, neg_sq, div_pow, k61.2]; norm_num
  rw [e]
  refine ⟨fun al => by apply Complex.ext <;> simp only [kr, r3] <;> ring, ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩, by norm_num [abs_lt], ?_, fun al a => by rw [Ac, e]⟩
  rw [Complex.re_ofReal_mul, Complex.im_ofReal_mul, r3]; simp only
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩

example := primer3_cleni _ _ zg3

/-- pomozno -/
theorem al3 : |24000 / 3721 * (√3 * √61) - 87.252| < 0.001 := by
  have a := k3.1; have b := k61.1
  have h1 := mul_lt_mul'' a.1 b.1 (by norm_num) (by norm_num)
  have h2 := mul_lt_mul'' a.2 b.2 (by positivity) (by positivity)
  rw [abs_lt]; constructor <;> linarith

/-- Kotni pospešek ojnice iz komponente y; natančno 87,25 (z zaokroženima členoma je količnik 34,07/0,3905 = 87,247).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-kotni-pospesek
besedilo: »Komponenta $y$: $0 = -34{,}64 + 0{,}3905\,\alpha_2 + 0{,}568$« -/
theorem primer3_kotni_pospesek (w u al a : ℝ) (h : V v3 w r3 = ⟨u, 0⟩) (ha : Ac a3 al w r3 = ⟨a, 0⟩) : 0 = -(20 * √3) + √61 / 20 * al + w ^ 2 * (√3 / 20) ∧ |20 * √3 - 34.64| < 0.005 ∧ |w ^ 2 * (√3 / 20) - 0.568| < 0.0005 ∧
    al = (20 * √3 - w ^ 2 * (√3 / 20)) / (√61 / 20) ∧ |20 * √3 - w ^ 2 * (√3 / 20) - 34.07| < 0.005 ∧ |al - 87.3| < 0.05 ∧ 0 < al := by
  have h3 := k3.1; have k := k61.1
  have hw := ((rv w u).1 h).1
  have e : w ^ 2 = 400 / 61 := by rw [hw, neg_sq, div_pow, k61.2]; norm_num
  have y := congrArg Complex.im ha
  rw [Ac_im, a3c, r3] at y; simp only at y
  rw [hw, ra] at ha
  have q := abs_lt.1 al3; rw [← ha.1] at q
  have p : 0 < √61 / 20 := by linarith
  refine ⟨by linarith, by rw [abs_lt]; constructor <;> linarith, by rw [e, abs_lt]; constructor <;> linarith, by rw [eq_div_iff p.ne']; linarith, by rw [e, abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith [q.1, q.2], by linarith [q.1]⟩

/-- pomozno -/
theorem zg3a : Ac a3 (24000 / 3721 * (√3 * √61)) (-(20 / √61)) r3 = ⟨-20 + √3 / 20 * (24000 / 3721 * (√3 * √61)) - 400 / 61 * (√61 / 20), 0⟩ := (ra _ _).2 ⟨rfl, rfl⟩

example := primer3_kotni_pospesek _ _ _ _ zg3 zg3a

/-- Pospešek bata iz komponente x.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer3-pospesek-bata
besedilo: »Komponenta $x$: $a_B = -20 + 0{,}0866 \cdot 87{,}25 - 2{,}561\,\mathrm{m/s^2} \approx -20 + 7{,}56 - 2{,}56 = -15{,}0\,\mathrm{m/s^2}$.« -/
theorem primer3_pospesek_bata (w u al a : ℝ) (h : V v3 w r3 = ⟨u, 0⟩) (ha : Ac a3 al w r3 = ⟨a, 0⟩) : a = -20 + √3 / 20 * al - w ^ 2 * (√61 / 20) ∧ |√3 / 20 * al - 7.56| < 0.005 ∧ |w ^ 2 * (√61 / 20) - 2.56| < 0.005 ∧ |a - -15.0| < 0.05 ∧
    |(0.0866 * 87.25 : ℝ) - 7.56| < 0.005 ∧ (-20 + 7.56 - 2.56 : ℝ) = -15.0 := by
  have h3 := k3.1; have k := k61.1
  have hw := ((rv w u).1 h).1
  have e : w ^ 2 = 400 / 61 := by rw [hw, neg_sq, div_pow, k61.2]; norm_num
  have y := congrArg Complex.re ha
  rw [Ac_re, a3c, r3] at y; simp only at y
  rw [hw, ra] at ha
  have t : √3 / 20 * al = 3600 / 3721 * √61 := by rw [ha.1]; linear_combination (1200 / 3721 * √61) * k3.2
  refine ⟨by linarith, by rw [t, abs_lt]; constructor <;> linarith, by rw [e, abs_lt]; constructor <;> linarith, ?_, by norm_num [abs_lt], by norm_num⟩
  rw [ha.2, t, abs_lt]; constructor <;> linarith

example := primer3_pospesek_bata _ _ _ _ zg3 zg3a

/-! ## Primer 4: valj med deskama -/

/-- Valj s stičnima točkama spodaj (izhodišče) in zgoraj (0, 2R): hitrosti (a, 0) in (−b, 0) sta pravokotni na premer; pol je na premeru v višini a/ω.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer4-obrazec
besedilo: »Hitrosti stičnih točk sta vzporedni in pravokotni na premer: $\omega = \dfrac{v_{sp} + v_{zg}}{2R}$; pol je tam, kjer je hitrost nič.« -/
theorem primer4_obrazec (a b R w : ℝ) (hR : 0 < R) (hw : w ≠ 0) : (V ⟨a, 0⟩ w ⟨0, 2 * R⟩ = ⟨-b, 0⟩ ↔ w = (a + b) / (2 * R)) ∧ sk ⟨a, 0⟩ ⟨0, 2 * R⟩ = 0 ∧ sk ⟨-b, 0⟩ ⟨0, 2 * R⟩ = 0 ∧ ∀ p, V ⟨a, 0⟩ w p = 0 ↔ p = ⟨0, a / w⟩ := by
  refine ⟨?_, by simp [sk], by simp [sk], fun p => ?_⟩
  · rw [Complex.ext_iff, V_re, V_im, eq_div_iff (by positivity)]; simp only [mul_zero, add_zero, and_true]; constructor <;> intro h <;> linarith
  · rw [Complex.ext_iff, Complex.ext_iff, V_re, V_im]; simp only [Complex.zero_re, Complex.zero_im, zero_add, mul_eq_zero, hw, false_or]
    rw [eq_div_iff hw, and_comm]; constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

example := primer4_obrazec 3 1 0.2 10 (by norm_num) (by norm_num)

/-- Hitrost na premeru v višini y je 3 − ωy (linearna), pri y = 0,40 je −1 natanko za ω = 10.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer4-kotna
besedilo: »Hitrost se vzdolž premera spreminja linearno, od $+3{,}0$ do $-1{,}0\,\mathrm{m/s}$ na razdalji $2R = 0{,}40\,\mathrm{m}$: $\omega = 4{,}0/0{,}40\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$.« -/
theorem primer4_kotna : (∀ w y : ℝ, V ⟨3.0, 0⟩ w ⟨0, y⟩ = ⟨3.0 - w * y, 0⟩) ∧ (2 * 0.20 : ℝ) = 0.40 ∧ (∀ w : ℝ, V ⟨3.0, 0⟩ w ⟨0, 0.40⟩ = ⟨-1.0, 0⟩ ↔ w = 10) ∧ (4.0 / 0.40 : ℝ) = 10 ∧ (3.0 - -1.0 : ℝ) = 4.0 := by
  have e : ∀ w y : ℝ, V ⟨3.0, 0⟩ w ⟨0, y⟩ = ⟨3.0 - w * y, 0⟩ := fun w y => by apply Complex.ext <;> simp [V_re, V_im]
  refine ⟨e, by norm_num, fun w => ?_, by norm_num, by norm_num⟩
  rw [e, Complex.ext_iff]; simp only [and_true]; constructor <;> intro h <;> linarith

/-- Pol in hitrost osi (os v višini 0,20).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#primer4-pol
besedilo: »Pol je na razdalji $v_{sp}/\omega = 3{,}0/10\,\mathrm{m} = 0{,}30\,\mathrm{m}$ nad spodnjo desko, torej $0{,}10\,\mathrm{m}$ nad osjo in $0{,}10\,\mathrm{m}$ pod zgornjo desko. Os je od pola oddaljena $0{,}10\,\mathrm{m}$ in je pod njim, zato se giblje v desno z $v_S = 10 \cdot 0{,}10\,\mathrm{m/s} = 1{,}0\,\mathrm{m/s}$. Preizkus: povprečje hitrosti desk je $(3{,}0 - 1{,}0)/2 = 1{,}0\,\mathrm{m/s}$. ✓« -/
theorem primer4_pol : (∀ p, V ⟨3.0, 0⟩ 10 p = 0 ↔ p = ⟨0, 3.0 / 10⟩) ∧ (3.0 / 10 : ℝ) = 0.30 ∧ (0.30 - 0.20 : ℝ) = 0.10 ∧ (0.40 - 0.30 : ℝ) = 0.10 ∧ V ⟨3.0, 0⟩ 10 ⟨0, 0.20⟩ = ⟨10 * 0.10, 0⟩ ∧ (10 * 0.10 : ℝ) = 1.0 ∧ ((3.0 - 1.0) / 2 : ℝ) = 1.0 :=
  ⟨(primer4_obrazec 3.0 1 1 10 one_pos (by norm_num)).2.2.2, by norm_num, by norm_num, by norm_num, by rw [primer4_kotna.1]; norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake in povzetek -/

/-- Zadnji člen pri α = 0 ni nič (ω ≠ 0, r ≠ 0). V Primeru 3 bi brez njega komponenti dali pospešek bata −12,3 namesto −15,0.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#centripetalni
besedilo: »V $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}$ zadnji člen ni nič, kadar je $\alpha = 0$. Pri ročičnem mehanizmu brez njega dobiš napačen pospešek bata.« -/
theorem centripetalni : (∀ (aA r : ℂ) (w : ℝ), w ≠ 0 → r ≠ 0 → Ac aA 0 w r = aA - ((w ^ 2 : ℝ) : ℂ) * r ∧ ((w ^ 2 : ℝ) : ℂ) * r ≠ 0) ∧ (∀ al a : ℝ, a3 + kr al r3 = ⟨a, 0⟩ → |a - -12.3| < 0.05) ∧ ∀ al a, Ac a3 al (-(20 / √61)) r3 = ⟨a, 0⟩ → |a - -15.0| < 0.05 := by
  refine ⟨fun aA r w h1 h2 => ⟨by simp [Ac, kr_eq], mul_ne_zero (Complex.ofReal_ne_zero.2 (pow_ne_zero 2 h1)) h2⟩, fun al a h => ?_, fun al a h => (primer3_pospesek_bata _ _ _ _ zg3 h).2.2.2.1⟩
  rw [a3c, kr, r3, Complex.ext_iff] at h; simp only [Complex.add_re, Complex.add_im] at h
  have k := k61; have q := k3
  have e : al = 400 / 61 * (√3 * √61) := by linear_combination (20 * √61 / 61) * h.2 - al / 61 * k.2
  have e2 : a = -20 + 60 / 61 * √61 := by rw [← h.1, e]; linear_combination (20 / 61 * √61) * q.2
  rw [e2, abs_lt]; constructor <;> linarith [k.1.1, k.1.2]

example := centripetalni.1 0 1 2 two_ne_zero one_ne_zero
example := centripetalni.2.1 (400 / 61 * (√3 * √61)) (-20 + 60 / 61 * √61) (by rw [a3c, kr, r3, Complex.ext_iff]; simp only [Complex.add_re, Complex.add_im]; exact ⟨by linear_combination (20 / 61 * √61) * k3.2, by linear_combination (20 / 61 * √3) * k61.2⟩)
example := centripetalni.2.2 _ _ zg3a

/-- Izrek o hitrostih in projekcijah za odvoda leg dveh točk telesa.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#povzetek-hitrosti
besedilo: »Hitrosti: $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$; projekciji hitrosti na $AB$ sta enaki.« -/
theorem povzetek_hitrosti (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (a b : ℂ) (t : ℝ) (r : ℂ) (hr : r = T A f b t - T A f a t) :
    deriv (T A f b) t = deriv (T A f a) t + kr (deriv f t) r ∧ sk (deriv (T A f a) t) (r / ‖r‖) = sk (deriv (T A f b) t) (r / ‖r‖) := by
  have h := hitrosti0 hA hf a b t
  rw [← hr] at h; exact ⟨h, proj h⟩

example := povzetek_hitrosti (fun _ => 1) (fun t => 5 * t) (differentiable_const _) (differentiable_id.const_mul 5) 0 2 3 _ rfl

/-- Presečišče pravokotnic: x leži na pravokotnici na v_A skozi A (izhodišče) in na pravokotnici na v_B skozi B (lega r); hitrosti nista vzporedni.
pomozno -/
theorem presek {vA r x : ℂ} {w : ℝ} (n : vA.re * (V vA w r).im - vA.im * (V vA w r).re ≠ 0) : (sk x vA = 0 ∧ sk (x - r) (V vA w r) = 0) ↔ V vA w x = 0 := by
  have hw : w ≠ 0 := fun h => n (by rw [h, V_re, V_im]; ring)
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨p, hp⟩ : ∃ p, V vA w p = 0 := ⟨_, (pol hw vA _).2 rfl⟩
    have q1 := (poldol hw hp).2.1
    have q2 := (okoli hp r).2.2
    simp only [sk, Complex.sub_re, Complex.sub_im] at h1 h2 q1 q2
    generalize (V vA w r).re = a at *; generalize (V vA w r).im = b at *
    have e1 : (x.re - p.re) * (vA.re * b - vA.im * a) = 0 := by linear_combination b * h1 - b * q1 - vA.im * h2 - vA.im * q2
    have e2 : (x.im - p.im) * (vA.re * b - vA.im * a) = 0 := by linear_combination -a * h1 + a * q1 + vA.re * h2 + vA.re * q2
    have : x = p := Complex.ext (by linarith [(mul_eq_zero.1 e1).resolve_right n]) (by linarith [(mul_eq_zero.1 e2).resolve_right n])
    rw [this, hp]
  · intro h
    refine ⟨(poldol hw h).2.1, ?_⟩
    have := (okoli h r).2.2
    simp only [sk, Complex.sub_re, Complex.sub_im] at *; linarith
/-- pomozno -/
theorem zgn : (1 : ℂ).re * (V 1 2 1).im - (1 : ℂ).im * (V 1 2 1).re ≠ 0 := by simp [V_re, V_im]

/-- Pol p (|ω| je velikost); pravokotnici na nevzporedni hitrosti točk A in B se sekata natanko v polu.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#povzetek-pol
besedilo: »Trenutni pol $P$: $\vec{v}_P = 0$, $r_{AP} = v_A/\omega$; leži na presečišču pravokotnic na hitrosti; $v_B = \omega\,r_{PB}$, pravokotno na $PB$.« -/
theorem povzetek_pol (vA p r : ℂ) (w : ℝ) (hw : w ≠ 0) (h : V vA w p = 0) : ‖p‖ = ‖vA‖ / |w| ∧ ‖V vA w r‖ = |w| * ‖r - p‖ ∧ sk (V vA w r) (r - p) = 0 ∧
    (vA.re * (V vA w r).im - vA.im * (V vA w r).re ≠ 0 → ∀ x, (sk x vA = 0 ∧ sk (x - r) (V vA w r) = 0) ↔ x = p) := by
  refine ⟨(poldol hw h).1, (okoli h r).2.1, (okoli h r).2.2, fun n x => ?_⟩
  rw [presek n, pol hw, (pol hw vA p).1 h]

example := (povzetek_pol 1 _ 1 2 two_ne_zero ((pol two_ne_zero 1 _).2 rfl)).2.2.2 zgn 0

/-- Vzporedni hitrosti in kotaljenje (ω v smeri urinega kazalca).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#povzetek-posebna
besedilo: »Vzporedni hitrosti, ki nista pravokotni na $AB$: trenutna translacija, $\omega = 0$. Kotaljenje: pol v stični točki, $v_S = \omega R$.« -/
theorem povzetek_posebna : (∀ (vA r : ℂ) (w k : ℝ), V vA w r = k * vA → sk r vA ≠ 0 → w = 0 ∧ V vA w r = vA) ∧ ∀ v w R : ℝ, w ≠ 0 → (V ⟨v, 0⟩ (-w) ⟨0, -R⟩ = 0 ↔ v = w * R) ∧ (v = w * R → ∀ p, V ⟨v, 0⟩ (-w) p = 0 → p = ⟨0, -R⟩) :=
  ⟨fun vA r w k h n => ⟨(vzporedni vA r w k h n).1, (vzporedni vA r w k h n).2.1⟩, fun v w R hw => ⟨(kotaljenje_pol v w R hw).1, fun h => (kotaljenje_pol v w R hw).2 (zgk h)⟩⟩

example := povzetek_posebna.1 1 1 0 1 (by simp [V, kr_eq]) (by simp [sk])
example := (povzetek_posebna.2 5 10 0.5 (by norm_num)).2 (by norm_num) ⟨0, -0.5⟩ (zgk (by norm_num))

/-- pomozno -/
theorem kolpos (a al w R : ℝ) (h : a = al * R) : Ac ⟨a, 0⟩ (-al) (-w) ⟨0, -R⟩ = ⟨0, w ^ 2 * R⟩ ∧ Ac ⟨a, 0⟩ (-al) (-w) ⟨0, R⟩ = ⟨2 * a, -(w ^ 2 * R)⟩ := by
  constructor <;> apply Complex.ext <;> simp [Ac_re, Ac_im, h]; ring

/-- Izrek o pospeških; pol kotalečega se kolesa ima pospešek ω²R navzgor, ki ni nič.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#povzetek-pospeski
besedilo: »Pospeški: $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}$; pol ima v splošnem pospešek, ki ni nič.« -/
theorem povzetek_pospeski (A : ℝ → ℂ) (f : ℝ → ℝ) (hA : Differentiable ℝ A) (hf : Differentiable ℝ f) (hA' : Differentiable ℝ (deriv A)) (hf' : Differentiable ℝ (deriv f)) (a b : ℂ) (t : ℝ) :
    deriv (deriv (T A f b)) t = Ac (deriv (deriv (T A f a)) t) (deriv (deriv f) t) (deriv f t) (T A f b t - T A f a t) ∧
      ∀ w R : ℝ, 0 < w → 0 < R → V ⟨w * R, 0⟩ (-w) ⟨0, -R⟩ = 0 ∧ Ac ⟨0, 0⟩ (-0) (-w) ⟨0, -R⟩ = ⟨0, w ^ 2 * R⟩ ∧ (⟨0, w ^ 2 * R⟩ : ℂ) ≠ 0 :=
  ⟨pospeski0 hA hf hA' hf' a b t, fun w R h1 h2 => ⟨zgk rfl, (kolpos 0 0 w R (by ring)).1, fun e => (by positivity : 0 < w ^ 2 * R).ne' (congrArg Complex.im e)⟩⟩

example := (povzetek_pospeski (fun _ => 1) (fun t => 5 * t) (differentiable_const _) zg5.1 (by simp) zg5.2 0 2 3).2 4 0.5 (by norm_num) (by norm_num)

/-! ## Za izpit -/

/-- Iz stalnih razdalj med tremi točkami dobimo skupen ω, iz njega izrek o hitrostih in projekcijah.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#izpit-togost
besedilo: »izrek $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$ z dokazom iz togosti in izrek o projekcijah hitrosti;« -/
theorem izpit_togost (A B C : ℝ → ℂ) (vA vB vC : ℂ) (t : ℝ) (hA : HasDerivAt A vA t) (hB : HasDerivAt B vB t) (hC : HasDerivAt C vC t) (K1 : ∀ s, ‖B s - A s‖ = ‖B t - A t‖) (K2 : ∀ s, ‖C s - A s‖ = ‖C t - A t‖)
    (K3 : ∀ s, ‖C s - B s‖ = ‖C t - B t‖) (h1 : B t ≠ A t) (h2 : C t ≠ A t) :
    ∃ w : ℝ, vB = vA + kr w (B t - A t) ∧ vC = vA + kr w (C t - A t) ∧ sk vA ((B t - A t) / ‖B t - A t‖) = sk vB ((B t - A t) / ‖B t - A t‖) := by
  obtain ⟨w, ⟨e1, e2⟩, -⟩ := (dokaz_hitrosti A B C vA vB vC t hA hB hC K1 K2 K3 h1 h2).2
  have e : vB = vA + kr w (B t - A t) := by rw [← e1]; ring
  exact ⟨w, e, by rw [← e2]; ring, proj e⟩

example := izpit_togost _ _ _ _ _ _ 0 (zgT 0) (zgT 1) (zgT 2) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (by simp [T]) (by simp [T])

/-- pomozno -/
theorem pravok {vA r : ℂ} (hr : r ≠ 0) (h : sk r vA = 0) : (∀ k : ℝ, ∃ w, V vA w r = k * vA) ∧ ∀ w, sk r (V vA w r) = 0 ∧ ‖V vA w r - vA‖ = |w| * ‖r‖ ∧ (w ≠ 0 → ∃ s : ℝ, V vA w (s * r) = 0 ∧ vA + s * (V vA w r - vA) = 0) := by
  obtain ⟨m, hm, -⟩ := obst hr h
  refine ⟨fun k => ⟨(k - 1) * m, ?_⟩, fun w => ⟨?_, by rw [V, add_sub_cancel_left, nkr], fun hw => ⟨-(m / w), ?_, ?_⟩⟩⟩
  · rw [V, kr_eq, hm, kr_eq]; push_cast; ring
  · simp only [sk, V_re, V_im] at *; linear_combination h
  · have := Complex.ofReal_ne_zero.2 hw
    rw [V, hm, kr_eq, kr_eq]; push_cast; field_simp; ring
  · have := Complex.ofReal_ne_zero.2 hw
    rw [V, hm, kr_eq, kr_eq]; push_cast; field_simp; ring

/-- Obstoj in enoličnost pola, presečišče pravokotnic pri nevzporednih hitrostih ter posebna primera: hitrosti, pravokotni na AB (pol na premici AB, kjer jo seka premica skozi konca vektorjev), in vzporedni, ki nista pravokotni na AB.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#izpit-pol
besedilo: »dokaz obstoja in enoličnosti za $\omega \ne 0$ in konstrukcijo iz dveh smeri hitrosti (s posebnimi primeri);« -/
theorem izpit_pol (vA r : ℂ) (w : ℝ) : (w ≠ 0 → ∃! p, V vA w p = 0) ∧ (vA.re * (V vA w r).im - vA.im * (V vA w r).re ≠ 0 → ∀ x, (sk x vA = 0 ∧ sk (x - r) (V vA w r) = 0) ↔ V vA w x = 0) ∧
    (r ≠ 0 → sk r vA = 0 → w ≠ 0 → ∃ s : ℝ, V vA w (s * r) = 0 ∧ vA + s * (V vA w r - vA) = 0) ∧ ∀ k : ℝ, V vA w r = k * vA → sk r vA ≠ 0 → w = 0 ∧ V vA w r = vA :=
  ⟨fun hw => (pol_obstoj vA w hw).1, fun n _ => presek n, fun h1 h2 h3 => ((pravok h1 h2).2 w).2.2 h3, fun k h n => povzetek_posebna.1 vA r w k h n⟩

example := (izpit_pol 1 1 2).1 two_ne_zero
example := (izpit_pol 1 1 2).2.1 zgn 0
example := (izpit_pol 1 Complex.I 2).2.2.1 Complex.I_ne_zero (by simp [sk]) two_ne_zero
example := (izpit_pol 1 1 0).2.2.2 1 (by simp [V, kr_eq]) (by simp [sk])

/-- Pri kotaljenju kolesa ima pol pospešek ω²R ≠ 0; pospešek je nič v drugi točki.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#izpit-pospesek-pola
besedilo: »pol v splošnem ni točka z ničelnim pospeškom.« -/
theorem izpit_pospesek_pola (w R : ℝ) (hw : 0 < w) (hR : 0 < R) : V ⟨w * R, 0⟩ (-w) ⟨0, -R⟩ = 0 ∧ Ac 0 0 (-w) ⟨0, -R⟩ = ⟨0, w ^ 2 * R⟩ ∧ Ac 0 0 (-w) ⟨0, -R⟩ ≠ 0 ∧ Ac 0 0 (-w) 0 = 0 := by
  have e : Ac 0 0 (-w) ⟨0, -R⟩ = ⟨0, w ^ 2 * R⟩ := by apply Complex.ext <;> simp [Ac_re, Ac_im]
  exact ⟨zgk rfl, e, by rw [e]; exact fun h => (by positivity : 0 < w ^ 2 * R).ne' (congrArg Complex.im h), by simp [Ac, kr_eq]⟩

example := izpit_pospesek_pola 4 0.5 (by norm_num) (by norm_num)

/-! ### Naloga 1: štirizgibni mehanizem -/

/-- pomozno -/
theorem n3 {x y z : ℝ} (hz : 0 ≤ z) (h : x ^ 2 + y ^ 2 = z ^ 2) : ‖(⟨x, y⟩ : ℂ)‖ = z := by rw [dol, h, Real.sqrt_sq hz]
/-- pomozno -/
theorem hn (w₂ w₃ : ℝ) : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩ ↔ w₂ = -(10 / 3) ∧ w₃ = 10 / 3 := by
  rw [Complex.ext_iff, V_re, V_re, V_im, V_im]; simp only [Complex.zero_re, Complex.zero_im]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
/-- pomozno -/
theorem an (a₂ a₃ : ℝ) : Ac ⟨0, -20⟩ a₂ (-(10 / 3)) ⟨0.40, 0.30⟩ = Ac 0 a₃ (10 / 3) ⟨-0.40, 0.30⟩ ↔ a₂ = 275 / 27 ∧ a₃ = 1075 / 27 := by
  rw [Complex.ext_iff, Ac_re, Ac_re, Ac_im, Ac_im]; simp only [Complex.zero_re, Complex.zero_im]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Lega: razdalji in vektorja iz koordinat A = (0; 0,20), B = (0,40; 0,50), O₂ = (0,80; 0,20).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-lega
besedilo: »Preizkus lege: $|AB| = \sqrt{0{,}40^2 + 0{,}30^2} = 0{,}50\,\mathrm{m}$, $|O_2B| = \sqrt{0{,}40^2 + 0{,}30^2} = 0{,}50\,\mathrm{m}$. ✓ $\vec{r}_{AB} = (0{,}40;\ 0{,}30)$, $\vec{r}_{O_2B} = (-0{,}40;\ 0{,}30)$.« -/
theorem n1_lega : (⟨0.40, 0.50⟩ : ℂ) - ⟨0, 0.20⟩ = ⟨0.40, 0.30⟩ ∧ (⟨0.40, 0.50⟩ : ℂ) - ⟨0.80, 0.20⟩ = ⟨-0.40, 0.30⟩ ∧ ‖(⟨0.40, 0.30⟩ : ℂ)‖ = √(0.40 ^ 2 + 0.30 ^ 2) ∧ ‖(⟨-0.40, 0.30⟩ : ℂ)‖ = √(0.40 ^ 2 + 0.30 ^ 2) ∧ √(0.40 ^ 2 + 0.30 ^ 2) = (0.50 : ℝ) := by
  refine ⟨by apply Complex.ext <;> norm_num, by apply Complex.ext <;> norm_num, dol _, by rw [dol, neg_sq], ?_⟩
  rw [show (0.40 ^ 2 + 0.30 ^ 2 : ℝ) = 0.50 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Hitrost A in presečišče osi y s premico O₂B.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-pol
besedilo: »$v_A = 10 \cdot 0{,}20\,\mathrm{m/s} = 2{,}0\,\mathrm{m/s}$, vodoravno v levo. Pol ojnice je presečišče premic $O_1A$ (os $y$) in $O_2B$: $O_2 + t(-0{,}40;\ 0{,}30)$ ima $x = 0$ pri $t = 2$, zato $P = (0;\ 0{,}80)\,\mathrm{m}$.« -/
theorem n1_pol : (10 * 0.20 : ℝ) = 2.0 ∧ V 0 10 ⟨0, 0.20⟩ = ⟨-2.0, 0⟩ ∧ (∀ t : ℝ, (0.80 + t * -0.40 = 0 ↔ t = 2)) ∧ (⟨0.80 + 2 * -0.40, 0.20 + 2 * 0.30⟩ : ℂ) = ⟨0, 0.80⟩ ∧ ∀ w₂ w₃, V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩ → V ⟨-2.0, 0⟩ w₂ (⟨0, 0.80⟩ - ⟨0, 0.20⟩) = 0 := by
  refine ⟨by norm_num, by apply Complex.ext <;> norm_num [V_re, V_im], fun t => by constructor <;> intro h <;> linarith, by apply Complex.ext <;> norm_num, fun w₂ w₃ h => ?_⟩
  rw [((hn _ _).1 h).1]; apply Complex.ext <;> norm_num [V_re, V_im]

/-- pomozno -/
theorem zgn1 : V ⟨-2.0, 0⟩ (-(10 / 3)) ⟨0.40, 0.30⟩ = V 0 (10 / 3) ⟨-0.40, 0.30⟩ := (hn _ _).2 ⟨rfl, rfl⟩

example := n1_pol.2.2.2.2 _ _ zgn1

/-- Kotna hitrost ojnice: negativna, torej v smeri urinega kazalca.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-ojnica
besedilo: »$r_{PA} = 0{,}60\,\mathrm{m}$, zato $\omega_2 = 2{,}0/0{,}60\,\mathrm{s^{-1}} \approx 3{,}33\,\mathrm{s^{-1}}$; $A$ je pod polom in se giblje v levo, zato se ojnica vrti v smeri urinega kazalca.« -/
theorem n1_ojnica (w₂ w₃ : ℝ) (h : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩) : ‖(⟨0, 0.20⟩ : ℂ) - ⟨0, 0.80⟩‖ = 0.60 ∧ w₂ = -(2.0 / 0.60) ∧ |(2.0 / 0.60 : ℝ) - 3.33| < 0.005 := by
  refine ⟨?_, by rw [((hn _ _).1 h).1]; norm_num, by norm_num [abs_lt]⟩
  rw [show (⟨0, 0.20⟩ : ℂ) - ⟨0, 0.80⟩ = ⟨0, -0.60⟩ by apply Complex.ext <;> norm_num]; exact n3 (by norm_num) (by norm_num)

example := n1_ojnica _ _ zgn1

/-- Hitrost B in kotna hitrost nihalke.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-nihalka
besedilo: »$r_{PB} = \sqrt{0{,}40^2 + 0{,}30^2} = 0{,}50\,\mathrm{m}$, $v_B = 3{,}33 \cdot 0{,}50\,\mathrm{m/s} \approx 1{,}67\,\mathrm{m/s}$; nihalka: $\omega_3 = v_B/|O_2B| \approx 3{,}33\,\mathrm{s^{-1}}$ v pozitivni smeri. Vektorsko $\vec{v}_B = (-1{,}0;\ -1{,}33)\,\mathrm{m/s}$.« -/
theorem n1_nihalka (w₂ w₃ : ℝ) (h : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩) : ‖(⟨0.40, 0.50⟩ : ℂ) - ⟨0, 0.80⟩‖ = 0.50 ∧ ‖V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩‖ = 10 / 3 * 0.50 ∧ |(10 / 3 * 0.50 : ℝ) - 1.67| < 0.005 ∧ |(3.33 * 0.50 : ℝ) - 1.67| ≤ 0.005 ∧
    w₃ = ‖V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩‖ / 0.50 ∧ |w₃ - 3.33| < 0.005 ∧ (V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩).re = -1.0 ∧ |(V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩).im - -1.33| < 0.005 := by
  obtain ⟨h1, h2⟩ := (hn _ _).1 h
  have e : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = ⟨-1, -(4 / 3)⟩ := by rw [h1]; apply Complex.ext <;> norm_num [V_re, V_im]
  have n : ‖V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩‖ = 10 / 3 * 0.50 := by rw [e]; exact n3 (by norm_num) (by norm_num)
  refine ⟨?_, n, by norm_num [abs_lt], by norm_num [abs_le], by rw [n, h2]; norm_num, by rw [h2]; norm_num [abs_lt], by rw [e]; norm_num, by rw [e]; norm_num [abs_lt]⟩
  rw [show (⟨0.40, 0.50⟩ : ℂ) - ⟨0, 0.80⟩ = ⟨0.40, -0.30⟩ by apply Complex.ext <;> norm_num]; exact n3 (by norm_num) (by norm_num)

example := n1_nihalka _ _ zgn1

/-- Sredina ojnice (njena lega glede na A je polovica r_AB).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-sredina
besedilo: »Sredina $M = (0{,}20;\ 0{,}35)\,\mathrm{m}$: $r_{PM} = \sqrt{0{,}20^2 + 0{,}45^2} \approx 0{,}492\,\mathrm{m}$, $v_M \approx 3{,}33 \cdot 0{,}492\,\mathrm{m/s} \approx 1{,}64\,\mathrm{m/s}$.« -/
theorem n1_sredina (w₂ w₃ : ℝ) (h : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩) : ((⟨0, 0.20⟩ : ℂ) + ⟨0.40, 0.50⟩) / 2 = ⟨0.20, 0.35⟩ ∧ ‖(⟨0.20, 0.35⟩ : ℂ) - ⟨0, 0.80⟩‖ = √(0.20 ^ 2 + 0.45 ^ 2) ∧ |√(0.20 ^ 2 + 0.45 ^ 2) - 0.492| < 0.0005 ∧
    ‖V ⟨-2.0, 0⟩ w₂ (⟨0.20, 0.35⟩ - ⟨0, 0.20⟩)‖ = 10 / 3 * √(0.20 ^ 2 + 0.45 ^ 2) ∧ |10 / 3 * √(0.20 ^ 2 + 0.45 ^ 2) - 1.64| < 0.005 ∧ |(3.33 * 0.492 : ℝ) - 1.64| < 0.005 := by
  have k := kor (0.20 ^ 2 + 0.45 ^ 2) 0.4924 0.00009 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k' := abs_lt.1 k
  have e : (⟨0.20, 0.35⟩ : ℂ) - ⟨0, 0.80⟩ = ⟨0.20, -0.45⟩ := by apply Complex.ext <;> norm_num
  have n : ‖(⟨0.20, 0.35⟩ : ℂ) - ⟨0, 0.80⟩‖ = √(0.20 ^ 2 + 0.45 ^ 2) := by rw [e, dol, neg_sq]
  refine ⟨?_, n, by rw [abs_lt]; constructor <;> linarith [k'.1, k'.2], ?_, by rw [abs_lt]; constructor <;> linarith [k'.1, k'.2], by norm_num [abs_lt]⟩
  · rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num]; apply Complex.ext <;> simp only [Complex.div_ofReal_re, Complex.div_ofReal_im, Complex.add_re, Complex.add_im] <;> norm_num
  · rw [(okoli (n1_pol.2.2.2.2 w₂ w₃ h) _).2.1, sub_sub_sub_cancel_right, n, ((hn _ _).1 h).1, abs_neg, abs_of_pos (by norm_num)]

example := n1_sredina _ _ zgn1

/-- Pospešek A in centripetalna člena.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-cleni
besedilo: »Pospeški: $\vec{a}_A = (0;\ -20)\,\mathrm{m/s^2}$ (enakomerna ročica); $\omega_2^2 = \omega_3^2 \approx 11{,}11\,\mathrm{s^{-2}}$, zato $\omega_2^2\vec{r}_{AB} = (4{,}44;\ 3{,}33)$ in $\omega_3^2\vec{r}_{O_2B} = (-4{,}44;\ 3{,}33)\,\mathrm{m/s^2}$.« -/
theorem n1_cleni (w₂ w₃ : ℝ) (h : V ⟨-2.0, 0⟩ w₂ ⟨0.40, 0.30⟩ = V 0 w₃ ⟨-0.40, 0.30⟩) : Ac 0 0 10 ⟨0, 0.20⟩ = ⟨0, -20⟩ ∧ w₂ ^ 2 = w₃ ^ 2 ∧ |w₂ ^ 2 - 11.11| < 0.005 ∧ ((w₂ ^ 2 : ℝ) : ℂ) * ⟨0.40, 0.30⟩ = ⟨40 / 9, 10 / 3⟩ ∧
    ((w₃ ^ 2 : ℝ) : ℂ) * ⟨-0.40, 0.30⟩ = ⟨-(40 / 9), 10 / 3⟩ ∧ |(40 / 9 : ℝ) - 4.44| < 0.005 ∧ |(10 / 3 : ℝ) - 3.33| < 0.005 := by
  obtain ⟨h1, h2⟩ := (hn _ _).1 h
  rw [h1, h2]
  refine ⟨by apply Complex.ext <;> norm_num [Ac_re, Ac_im], by norm_num, by norm_num [abs_lt], ?_, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩ <;> apply Complex.ext <;> first | (rw [Complex.re_ofReal_mul]; norm_num) | (rw [Complex.im_ofReal_mul]; norm_num)

example := n1_cleni _ _ zgn1

/-- B je točka ojnice in nihalke: pospešek po izreku o pospeških za oba člena.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-enacba
besedilo: »Pospešek $B$ izrazimo dvakrat: $\vec{a}_A + \alpha_2\vec{k} \times \vec{r}_{AB} - \omega_2^2\vec{r}_{AB} = \alpha_3\vec{k} \times \vec{r}_{O_2B} - \omega_3^2\vec{r}_{O_2B}$, z $\vec{k} \times \vec{r}_{AB} = (-0{,}30;\ 0{,}40)$ in $\vec{k} \times \vec{r}_{O_2B} = (-0{,}30;\ -0{,}40)$.« -/
theorem n1_enacba (a₂ a₃ w₂ w₃ : ℝ) (aB : ℂ) (h1 : aB = Ac ⟨0, -20⟩ a₂ w₂ ⟨0.40, 0.30⟩) (h2 : aB = Ac 0 a₃ w₃ ⟨-0.40, 0.30⟩) :
    ⟨0, -20⟩ + kr a₂ ⟨0.40, 0.30⟩ - ((w₂ ^ 2 : ℝ) : ℂ) * ⟨0.40, 0.30⟩ = kr a₃ ⟨-0.40, 0.30⟩ - ((w₃ ^ 2 : ℝ) : ℂ) * ⟨-0.40, 0.30⟩ ∧ kr 1 ⟨0.40, 0.30⟩ = ⟨-0.30, 0.40⟩ ∧ kr 1 ⟨-0.40, 0.30⟩ = ⟨-0.30, -0.40⟩ := by
  refine ⟨?_, by simp [kr], by simp [kr]⟩
  have := h1.symm.trans h2
  rwa [Ac, Ac, zero_add] at this

/-- pomozno -/
theorem zgn2 : Ac ⟨0, -20⟩ (275 / 27) (-(10 / 3)) ⟨0.40, 0.30⟩ = Ac 0 (1075 / 27) (10 / 3) ⟨-0.40, 0.30⟩ := (an _ _).2 ⟨rfl, rfl⟩

example := n1_enacba _ _ _ _ _ rfl zgn2

/-- Komponenti enačbe (40/9 ≈ 4,44, 10/3 ≈ 3,33).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-komponenti
besedilo: »Komponenta $x$: $-0{,}30\,\alpha_2 - 4{,}44 = -0{,}30\,\alpha_3 + 4{,}44$, torej $\alpha_3 - \alpha_2 \approx 29{,}6\,\mathrm{s^{-2}}$. Komponenta $y$: $-20 + 0{,}40\,\alpha_2 - 3{,}33 = -0{,}40\,\alpha_3 - 3{,}33$, torej $\alpha_2 + \alpha_3 = 50\,\mathrm{s^{-2}}$.« -/
theorem n1_komponenti (a₂ a₃ : ℝ) (h : Ac ⟨0, -20⟩ a₂ (-(10 / 3)) ⟨0.40, 0.30⟩ = Ac 0 a₃ (10 / 3) ⟨-0.40, 0.30⟩) : -0.30 * a₂ - 40 / 9 = -0.30 * a₃ + 40 / 9 ∧ |a₃ - a₂ - 29.6| < 0.05 ∧ -20 + 0.40 * a₂ - 10 / 3 = -0.40 * a₃ - 10 / 3 ∧ a₂ + a₃ = 50 := by
  obtain ⟨h1, h2⟩ := (an _ _).1 h
  rw [h1, h2]; norm_num [abs_lt]

example := n1_komponenti _ _ zgn2

/-- Kotna pospeška in preizkus z obeh strani.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n1-pospeska
besedilo: »$\alpha_3 \approx 39{,}8\,\mathrm{s^{-2}}$, $\alpha_2 \approx 10{,}2\,\mathrm{s^{-2}}$, oba v pozitivni smeri. Za preizkus $\vec{a}_B = (-0{,}30 \cdot 39{,}8 + 4{,}44;\ -0{,}40 \cdot 39{,}8 - 3{,}33) \approx (-7{,}50;\ -19{,}3)\,\mathrm{m/s^2}$ iz obeh strani.« -/
theorem n1_pospeska (a₂ a₃ : ℝ) (h : Ac ⟨0, -20⟩ a₂ (-(10 / 3)) ⟨0.40, 0.30⟩ = Ac 0 a₃ (10 / 3) ⟨-0.40, 0.30⟩) : |a₃ - 39.8| < 0.05 ∧ |a₂ - 10.2| < 0.05 ∧ 0 < a₂ ∧ 0 < a₃ ∧ (|(Ac 0 a₃ (10 / 3) ⟨-0.40, 0.30⟩).re - -7.50| < 0.005 ∧ |(Ac 0 a₃ (10 / 3) ⟨-0.40, 0.30⟩).im - -19.3| < 0.05) ∧
    (|(Ac ⟨0, -20⟩ a₂ (-(10 / 3)) ⟨0.40, 0.30⟩).re - -7.50| < 0.005 ∧ |(Ac ⟨0, -20⟩ a₂ (-(10 / 3)) ⟨0.40, 0.30⟩).im - -19.3| < 0.05) ∧ |(-0.30 * 39.8 + 4.44 : ℝ) - -7.50| ≤ 0.005 ∧ |(-0.40 * 39.8 - 3.33 : ℝ) - -19.3| ≤ 0.05 := by
  obtain ⟨h1, h2⟩ := (an _ _).1 h
  rw [h, h1, h2, Ac_re, Ac_im]; norm_num [abs_lt, abs_le]

example := n1_pospeska _ _ zgn2

/-! ### Naloga 2 -/

/-- Izrek in dokaz iz stalnih razdalj; ω je en sam in enak za para AB in AC.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n2-izrek
besedilo: »iz $|\vec{r}_{AB}| = \text{konst.}$ sledi $\vec{r}_{AB} \cdot (\vec{v}_B - \vec{v}_A) = 0$, zato je $\vec{v}_B - \vec{v}_A = \omega\vec{k} \times \vec{r}_{AB}$, z enakim $\omega$ za vse pare« -/
theorem n2_izrek (A B C : ℝ → ℂ) (vA vB vC : ℂ) (t : ℝ) (hA : HasDerivAt A vA t) (hB : HasDerivAt B vB t) (hC : HasDerivAt C vC t) (K1 : ∀ s, ‖B s - A s‖ = ‖B t - A t‖) (K2 : ∀ s, ‖C s - A s‖ = ‖C t - A t‖)
    (K3 : ∀ s, ‖C s - B s‖ = ‖C t - B t‖) (h1 : B t ≠ A t) (h2 : C t ≠ A t) : sk (B t - A t) (vB - vA) = 0 ∧ ∃! w : ℝ, vB - vA = kr w (B t - A t) ∧ vC - vA = kr w (C t - A t) := by
  have := dokaz_hitrosti A B C vA vB vC t hA hB hC K1 K2 K3 h1 h2
  exact ⟨by linarith [this.1], this.2⟩

example := n2_izrek _ _ _ _ _ _ 0 (zgT 0) (zgT 1) (zgT 2) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (fun s => by rw [togo_telo, togo_telo]) (by simp [T]) (by simp [T])

/-- Projekciji hitrosti, e = r/|r|.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n2-projekcije
besedilo: »Projekcije: pomnožimo izrek skalarno z $\vec{e}_{AB}$; ker je $\vec{\omega} \times \vec{r}_{AB} \perp \vec{e}_{AB}$, dobimo $\vec{v}_B \cdot \vec{e}_{AB} = \vec{v}_A \cdot \vec{e}_{AB}$.« -/
theorem n2_projekcije (vA r e : ℂ) (w : ℝ) (he : e = r / ‖r‖) : sk (kr w r) e = 0 ∧ sk (V vA w r) e = sk vA e := by
  refine ⟨?_, by rw [he]; exact (proj rfl).symm⟩
  rw [he, sk, Complex.div_ofReal_re, Complex.div_ofReal_im]; simp only [kr]; ring

example := n2_projekcije 1 2 _ 3 rfl

/-- Edina rešitev enačbe za pol.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n2-pol
besedilo: »Pol: iz $\vec{v}_A + \vec{\omega} \times \vec{r}_{AP} = 0$ z vektorskim množenjem z $\vec{\omega}$ sledi edina rešitev $\vec{r}_{AP} = \vec{\omega} \times \vec{v}_A/\omega^2$.« -/
theorem n2_pol (vA p : ℂ) (w : ℝ) (hw : w ≠ 0) : vA + kr w p = 0 ↔ p = kr w vA / ((w ^ 2 : ℝ) : ℂ) := pol hw vA p

example := n2_pol 1 1 2 two_ne_zero

/-- Hitrost v_A pravokotna na zveznico r ≠ 0: tudi razlika hitrosti in v_B sta pravokotni na r, v_B = k v_A je mogoče pri vsakem k; pri ω ≠ 0 je pol na premici AB.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n2-pravokotna
besedilo: »je vzporedna s hitrostma, zato sta lahko različno veliki; $\omega = |v_B - v_A|/|AB|$, pol leži na premici $AB$ (kot pri valju med deskama).« -/
theorem n2_pravokotna (vA r : ℂ) (hr : r ≠ 0) (h : sk r vA = 0) : (∀ w, ∃ m m' : ℝ, V vA w r - vA = kr w r ∧ vA = kr m r ∧ V vA w r = kr m' r) ∧ (∀ k : ℝ, ∃ w, V vA w r = k * vA) ∧ ∀ w : ℝ, |w| = ‖V vA w r - vA‖ / ‖r‖ ∧ (w ≠ 0 → ∃ s : ℝ, V vA w (s * r) = 0) := by
  have n := norm_pos_iff.2 hr
  have q := pravok hr h
  obtain ⟨m, hm, -⟩ := obst hr h
  refine ⟨fun w => ⟨m, m + w, by rw [V]; ring, hm, by rw [V, hm]; simp only [kr_eq]; push_cast; ring⟩, q.1, fun w => ⟨by rw [(q.2 w).2.1]; field_simp, fun hw => ?_⟩⟩
  obtain ⟨s, hs, -⟩ := (q.2 w).2.2 hw
  exact ⟨s, hs⟩

example := (n2_pravokotna 1 Complex.I Complex.I_ne_zero (by simp [sk])).2.2 2

/-- Vzporedni hitrosti v_A = a e, v_B = b e (e enotski vektor, β kot med e in zveznico, cos β = e · r/|r|), zveznica ni pravokotna nanju.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n2-nepravokotna
besedilo: »Če zveznica ni pravokotna na vzporedni hitrosti, izrek o projekcijah zahteva $v_A\cos\beta = v_B\cos\beta$ s $\cos\beta \ne 0$, torej $v_A = v_B$. Hitrosti morata biti enaki: to je trenutna translacija, $\omega = 0$.« -/
theorem n2_nepravokotna (a b w : ℝ) (e r : ℂ) (hr : r ≠ 0) (h : V (a * e) w r = b * e) (hc : sk e (r / ‖r‖) ≠ 0) : a * sk e (r / ‖r‖) = b * sk e (r / ‖r‖) ∧ a = b ∧ w = 0 := by
  have m : ∀ x : ℝ, sk (x * e) (r / ‖r‖) = x * sk e (r / ‖r‖) := fun x => by simp only [sk, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring
  have p := proj h.symm
  rw [m, m] at p
  have ab := mul_right_cancel₀ hc p
  refine ⟨p, ab, ?_⟩
  have : ‖kr w r‖ = 0 := by rw [norm_eq_zero]; rw [V, ab] at h; simpa using h
  rw [nkr] at this
  exact abs_eq_zero.1 ((mul_eq_zero.1 this).resolve_right (norm_ne_zero_iff.2 hr))

example := n2_nepravokotna 1 1 0 1 1 one_ne_zero (by simp [V, kr_eq]) (by simp [sk])

/-! ### Naloga 3 -/

/-- Kotna hitrost in kotni pospešek; v_S(t) = ω(t) R velja ves čas (ω, α merjena v smeri urinega kazalca).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n3-kotna
besedilo: »$\omega = v_S/R = 4{,}0\,\mathrm{s^{-1}}$ v smeri urinega kazalca; ker velja $v_S = \omega R$ ves čas, je $\alpha = a_S/R = 2{,}0\,\mathrm{s^{-2}}$, prav tako v smeri urinega kazalca.« -/
theorem n3_kotna (v W : ℝ → ℝ) (a al t : ℝ) (h : ∀ s, v s = W s * 0.50) (hv : HasDerivAt v a t) (hW : HasDerivAt W al t) (h1 : v t = 2.0) (h2 : a = 1.0) : W t = 2.0 / 0.50 ∧ (2.0 / 0.50 : ℝ) = 4.0 ∧ al = a / 0.50 ∧ al = 2.0 := by
  have e : v = fun s => W s * 0.50 := funext h
  rw [e] at hv
  have u := hv.unique (hW.mul_const 0.50)
  have := h t
  exact ⟨by rw [eq_div_iff (by norm_num)]; linarith, by norm_num, by rw [u]; norm_num, by linarith⟩

example := n3_kotna (fun s => (4 + 2 * s) * 0.50) (fun s => 4 + 2 * s) 1.0 2 0 (fun _ => rfl) (by simpa using ((((hasDerivAt_id (0 : ℝ)).const_mul 2).const_add 4).mul_const (0.50 : ℝ)).congr_deriv (by norm_num)) (by simpa using ((hasDerivAt_id (0 : ℝ)).const_mul 2).const_add 4) (by norm_num) rfl

/-- Stična točka: členi in vsota.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n3-sticna
besedilo: »Stična točka, $\vec{r}_{SB} = (0;\ -0{,}50)$: tangentni člen $\alpha R = 1{,}0\,\mathrm{m/s^2}$ kaže v levo in izniči $a_S$; centripetalni člen $\omega^2R = 16 \cdot 0{,}50\,\mathrm{m/s^2} = 8{,}0\,\mathrm{m/s^2}$ kaže proti osi, navzgor. Skupaj $\vec{a} = (0;\ 8{,}0)\,\mathrm{m/s^2}$.« -/
theorem n3_sticna : kr (-2.0) ⟨0, -0.50⟩ = ⟨-1.0, 0⟩ ∧ (2.0 * 0.50 : ℝ) = 1.0 ∧ -(((-4.0) ^ 2 : ℝ) : ℂ) * ⟨0, -0.50⟩ = ⟨0, 8.0⟩ ∧ (4.0 ^ 2 * 0.50 : ℝ) = 16 * 0.50 ∧ (16 * 0.50 : ℝ) = 8.0 ∧ Ac ⟨1.0, 0⟩ (-2.0) (-4.0) ⟨0, -0.50⟩ = ⟨0, 8.0⟩ := by
  refine ⟨by apply Complex.ext <;> norm_num [kr], by norm_num, ?_, by norm_num, by norm_num, by apply Complex.ext <;> norm_num [Ac_re, Ac_im]⟩
  rw [← Complex.ofReal_neg]; apply Complex.ext
  · rw [Complex.re_ofReal_mul]; norm_num
  · rw [Complex.im_ofReal_mul]; norm_num

/-- Vrh: členi, vsota in velikost.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#n3-vrh
besedilo: »Vrh, $\vec{r}_{SB} = (0;\ 0{,}50)$: tangentni člen $1{,}0\,\mathrm{m/s^2}$ v desno, centripetalni $8{,}0\,\mathrm{m/s^2}$ navzdol: $\vec{a} = (2{,}0;\ -8{,}0)\,\mathrm{m/s^2}$, velikost $\sqrt{4 + 64} \approx 8{,}25\,\mathrm{m/s^2}$.« -/
theorem n3_vrh : kr (-2.0) ⟨0, 0.50⟩ = ⟨1.0, 0⟩ ∧ -(((-4.0) ^ 2 : ℝ) : ℂ) * ⟨0, 0.50⟩ = ⟨0, -8.0⟩ ∧ Ac ⟨1.0, 0⟩ (-2.0) (-4.0) ⟨0, 0.50⟩ = ⟨2.0, -8.0⟩ ∧ ‖(⟨2.0, -8.0⟩ : ℂ)‖ = √(4 + 64) ∧ |√(4 + 64) - 8.25| < 0.005 := by
  refine ⟨by apply Complex.ext <;> norm_num [kr], ?_, by apply Complex.ext <;> norm_num [Ac_re, Ac_im], by rw [dol]; norm_num, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [← Complex.ofReal_neg]; apply Complex.ext
  · rw [Complex.re_ofReal_mul]; norm_num
  · rw [Complex.im_ofReal_mul]; norm_num

/-! ## Drugače: vektorska enačba in pospešni pol -/

/-- Lega koncev lestve z dolžino 5 pod kotom 40° na dve decimalki (hitrost B je navpična: glej naslednje izreke).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#lestev-lega
besedilo: »Izhodišče v vogalu, $A = (3{,}83;\ 0)$, $B = (0;\ 3{,}21)$ (v metrih)« -/
theorem lestev_lega : |5 * cos (st 40) - 3.83| < 0.005 ∧ |5 * sin (st 40) - 3.21| < 0.005 := ⟨primer2_razdalji.2.2.2.1, primer2_razdalji.2.1⟩

/-- Vektor od A do B.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#lestev-vektor
besedilo: »$\vec{r}_{AB} = (-3{,}83;\ 3{,}21)\,\mathrm{m}$.« -/
theorem lestev_vektor : (⟨0, 3.21⟩ : ℂ) - ⟨3.83, 0⟩ = ⟨-3.83, 3.21⟩ := by apply Complex.ext <;> norm_num

/-- Vektorski produkt.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#lestev-produkt
besedilo: »$\vec{\omega} \times \vec{r}_{AB} = (-3{,}21\,\omega;\ -3{,}83\,\omega)$.« -/
theorem lestev_produkt (w : ℝ) : kr w ⟨-3.83, 3.21⟩ = ⟨-3.21 * w, -3.83 * w⟩ := by apply Complex.ext <;> simp only [kr] <;> ring

/-- Komponenta x: enačba z zaokroženo razdaljo; vrednost 0,373 da natančna razdalja 5 sin 40° (z zaokroženo 3,21 je ω = 0,3738).
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#lestev-x
besedilo: »Komponenta $x$ enačbe $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$: $0 = 1{,}2 - 3{,}214\,\omega$« -/
theorem lestev_x : (∀ w v : ℝ, V ⟨1.2, 0⟩ w ⟨-3.83, 3.21⟩ = ⟨0, v⟩ → 0 = 1.2 - 3.21 * w ∧ |w - 0.3738| < 0.0001) ∧ ∀ w v : ℝ, V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩ = ⟨0, v⟩ → |w - 0.373| < 0.0005 ∧ 0 < w := by
  refine ⟨fun w v h => ?_, fun w v h => ?_⟩
  · have := congrArg Complex.re h; rw [V_re] at this; simp only at this
    exact ⟨by linarith, by rw [abs_lt]; constructor <;> linarith⟩
  · have k := (primer2_kotna w (congrArg Complex.re h)).2.2
    exact ⟨k, by linarith [(abs_lt.1 k).1]⟩

example := lestev_x.1 (1.2 / 3.21) _ (by apply Complex.ext <;> [norm_num [V_re]; exact rfl])
example := lestev_x.2 _ _ (primer2_vb _ zgl).1

/-- Komponenta y.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#lestev-y
besedilo: »Komponenta $y$: $v_{By} = -3{,}83 \cdot 0{,}373\,\mathrm{m/s} \approx -1{,}43\,\mathrm{m/s}$, navzdol.« -/
theorem lestev_y (w v : ℝ) (h : V ⟨1.2, 0⟩ w ⟨-(5 * cos (st 40)), 5 * sin (st 40)⟩ = ⟨0, v⟩) : v = -(5 * cos (st 40)) * w ∧ |v - -1.43| < 0.005 ∧ v < 0 ∧ |(-3.83 * 0.373 : ℝ) - -1.43| < 0.005 := by
  have k := primer2_vb w (congrArg Complex.re h)
  have y := congrArg Complex.im h
  rw [k.1] at y; simp only at y
  have q := abs_lt.1 k.2.1
  exact ⟨by linarith, by rw [← y, abs_lt]; constructor <;> linarith [q.1, q.2], by linarith [q.1], by norm_num [abs_lt]⟩

example := lestev_y _ _ (primer2_vb _ zgl).1

/-- pomozno -/
theorem qpol {aA r : ℂ} {al w : ℝ} (hw : w ≠ 0) : Ac aA al w r = 0 ↔ r = ⟨(w ^ 2 * aA.re - al * aA.im) / (al ^ 2 + w ^ 4), (w ^ 2 * aA.im + al * aA.re) / (al ^ 2 + w ^ 4)⟩ := by
  have p : 0 < al ^ 2 + w ^ 4 := by positivity
  rw [Complex.ext_iff, Complex.ext_iff, Ac_re, Ac_im]; simp only [Complex.zero_re, Complex.zero_im]
  rw [eq_div_iff p.ne', eq_div_iff p.ne']
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination -(w ^ 2) * h1 + al * h2, by linear_combination -al * h1 - w ^ 2 * h2⟩
  · rintro ⟨h1, h2⟩
    refine ⟨mul_right_cancel₀ p.ne' ?_, mul_right_cancel₀ p.ne' ?_⟩
    · linear_combination -(w ^ 2) * h1 - al * h2
    · linear_combination al * h1 - w ^ 2 * h2
/-- pomozno -/
theorem qdol {aA r : ℂ} {al w : ℝ} (hw : w ≠ 0) (h : Ac aA al w r = 0) : ‖r‖ = ‖aA‖ / √(al ^ 2 + w ^ 4) := by
  have p : 0 < al ^ 2 + w ^ 4 := by positivity
  rw [(qpol hw).1 h, dol, dol, ← Real.sqrt_div (by positivity)]; congr 1; simp only; field_simp; ring

/-- Pospešni pol: pri ω ≠ 0 je en sam, na navedeni razdalji od A. Pri kolesu iz Naloge 3 (a_S = 1, α = −2, ω = −4) je od osi oddaljen 0,062, stična točka pa 0,50 in ima pospešek 8.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#pospesni-pol
besedilo: »**Pospešni pol.** Za $\omega \ne 0$ obstaja tudi točka $Q$ z ničelnim pospeškom, na razdalji $a_A/\sqrt{\alpha^2 + \omega^4}$ od $A$. Pri kolesu iz Naloge 3 je to $1{,}0/\sqrt{4 + 256}\,\mathrm{m} \approx 0{,}062\,\mathrm{m}$ od osi, ne v stični točki.« -/
theorem pospesni_pol : (∀ (aA : ℂ) (al w : ℝ), w ≠ 0 → (∃! q, Ac aA al w q = 0) ∧ ∀ q, Ac aA al w q = 0 → ‖q‖ = ‖aA‖ / √(al ^ 2 + w ^ 4)) ∧ (∀ q, Ac ⟨1.0, 0⟩ (-2.0) (-4.0) q = 0 → ‖q‖ = 1.0 / √(4 + 256) ∧ q ≠ ⟨0, -0.50⟩) ∧ |1.0 / √(4 + 256) - 0.062| < 0.0005 := by
  have s : 16.1245 < √(4 + 256 : ℝ) ∧ √(4 + 256 : ℝ) < 16.1246 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have p : 0 < √(4 + 256 : ℝ) := lt_trans (by norm_num) s.1
  refine ⟨fun aA al w hw => ⟨⟨_, (qpol hw).2 rfl, fun _ h => (qpol hw).1 h⟩, fun _ h => qdol hw h⟩, fun q h => ⟨?_, fun e => ?_⟩, ?_⟩
  · rw [qdol (by norm_num) h, show ‖(⟨1.0, 0⟩ : ℂ)‖ = 1.0 from n3 (by norm_num) (by norm_num)]; norm_num
  · rw [e, n3_sticna.2.2.2.2.2] at h; have := congrArg Complex.im h; norm_num at this
  · generalize √(4 + 256 : ℝ) = z at *
    rw [abs_lt]; exact ⟨by rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith, by rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith⟩

example := (pospesni_pol.1 1 2 3 (by norm_num)).2 _ ((qpol (by norm_num)).2 rfl)
example := pospesni_pol.2.1 _ ((qpol (by norm_num)).2 rfl)

/-! ## Preveri se -/

/-- Točka oboda v višini osi (R, 0) pri R = 0,30 in v = 6.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#kviz-visina
besedilo: »Pol je v stični točki, $\omega = 20\,\mathrm{s^{-1}}$, razdalja do pola je $0{,}30\sqrt{2}\,\mathrm{m}$, zato $v = 6{,}0\sqrt{2}\,\mathrm{m/s} \approx 8{,}5\,\mathrm{m/s}$.« -/
theorem kviz_visina (w : ℝ) (h : V ⟨6.0, 0⟩ (-w) ⟨0, -0.30⟩ = 0) : w = 20 ∧ ‖(⟨0.30, 0⟩ : ℂ) - ⟨0, -0.30⟩‖ = 0.30 * √2 ∧ ‖V ⟨6.0, 0⟩ (-w) ⟨0.30, 0⟩‖ = 6.0 * √2 ∧ |6.0 * √2 - 8.5| < 0.05 := by
  have e : w = 20 := by have := congrArg Complex.re h; rw [V_re] at this; simp only [Complex.zero_re] at this; linarith
  obtain ⟨a, -, c⟩ := spredaj (v := 6.0) (w := w) (R := 0.30) (by norm_num) (by norm_num) (by rw [e]; norm_num)
  exact ⟨e, a, c, by rw [abs_lt]; constructor <;> linarith [r2.1, r2.2]⟩

example := kviz_visina 20 (zgk (by norm_num))

/-- Hitrost točke B, izražena iz pola P s hitrostjo nič.
trditev: UNI-ULFS-STATKIN/kinematika-togega-telesa#kviz-pravokotnost
besedilo: »Izrek o hitrostih za točki $P$ in $B$: $\vec{v}_B = \vec{v}_P + \vec{\omega} \times \vec{r}_{PB} = \vec{\omega} \times \vec{r}_{PB}$; vektorski produkt z $\vec{\omega} \perp$ ravnine je pravokoten na $\vec{r}_{PB}$.« -/
theorem kviz_pravokotnost (vP r : ℂ) (w : ℝ) (h : vP = 0) : V vP w r = vP + kr w r ∧ V vP w r = kr w r ∧ sk (kr w r) r = 0 := ⟨rfl, by rw [h, V, zero_add], prv w r⟩

example := kviz_pravokotnost 0 1 2 rfl

end Evklid.Lekcije.UNI_ULFS_STATKIN.KinematikaTogegaTelesa
