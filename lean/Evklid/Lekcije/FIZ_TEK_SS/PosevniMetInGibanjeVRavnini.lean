/-
vir: content/lessons/FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini.md
sha256: d6816df1bdad6e32cfa6add6904e5ab967f66d035f850273fc53829fc6b20b53
Model: količine so realna števila v osnovnih enotah SI (m, s, m/s, m/s²); koti v radianih, stopinje `st x` = x·π/180.
`Met u w g x y vx vy`: gibanje v ravnini brez zračnega upora: hitrost je odvod lege, vodoravni pospešek 0, navpični −g (os y
navzgor), začetna hitrost (u, w), začetna lega (0, 0). Obrazci za x, y, v so iz tega izpeljani. `MetKot v α g …` je tak met z začetno
hitrostjo v pod kotom α. Višina H je največja vrednost y, čas leta čas t > 0 s pristankom na dani višini. Zaokrožene vrednosti so dokazane z mejami
na zapisana mesta.
Ni v Leanu: da je najugodnejši kot pri metu z višine manjši od 45° (samo zapisano v kvizu), zračni upor, primerjava z opazovalcem na
peronu, cev in košarka, odčitavanje z grafov, napotki, risbe in simulacija.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_TEK_SS.PosevniMetInGibanjeVRavnini

open Real

/-! ## Osnove -/

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- Met brez upora z začetno hitrostjo (u, w) iz točke (0, 0). -/
structure Met (u w g : ℝ) (x y vx vy : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (vx t) t
  hy : ∀ t, HasDerivAt y (vy t) t
  ax : ∀ t, HasDerivAt vx 0 t
  ay : ∀ t, HasDerivAt vy (-g) t
  x0 : x 0 = 0
  y0 : y 0 = 0
  u0 : vx 0 = u
  w0 : vy 0 = w

/-- Met z začetno hitrostjo v pod kotom a nad vodoravnico. -/
def MetKot (v a g : ℝ) (x y vx vy : ℝ → ℝ) : Prop := Met (v * cos a) (v * sin a) g x y vx vy

/-- pomozno -/
theorem dolocena {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t)
    (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  linarith

/-- pomozno -/
theorem odvod_v (a v₀ t : ℝ) : HasDerivAt (fun t => v₀ + a * t) a t := by
  simpa using ((hasDerivAt_id t).const_mul a).const_add v₀

/-- pomozno -/
theorem odvod_x (a v₀ t : ℝ) : HasDerivAt (fun t => v₀ * t + a * t ^ 2 / 2) (v₀ + a * t) t := by
  have h1 := (hasDerivAt_id t).const_mul v₀
  have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
  have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
  rw [h3]
  exact (h1.add h2).congr_deriv rfl

/-- Met obstaja za vsako začetno hitrost.
pomozno -/
theorem zgled (u w g : ℝ) : Met u w g (fun t => u * t + 0 * t ^ 2 / 2) (fun t => w * t + -g * t ^ 2 / 2) (fun t => u + 0 * t)
    (fun t => w + -g * t) :=
  ⟨odvod_x 0 u, odvod_x (-g) w, odvod_v 0 u, odvod_v (-g) w, by ring, by ring, by ring, by ring⟩

/-- pomozno -/
theorem resitev {u w g : ℝ} {x y vx vy : ℝ → ℝ} (h : Met u w g x y vx vy) (t : ℝ) :
    vx t = u ∧ vy t = w - g * t ∧ x t = u * t ∧ y t = w * t - g * t ^ 2 / 2 := by
  have e1 : ∀ t, vx t = u + 0 * t := dolocena (f' := fun _ => 0) (g := fun t => u + 0 * t) h.ax (odvod_v 0 u) (by rw [h.u0]; ring)
  have e2 : ∀ t, vy t = w + -g * t := dolocena (f' := fun _ => -g) (g := fun t => w + -g * t) h.ay (odvod_v (-g) w) (by rw [h.w0]; ring)
  have e3 : ∀ t, x t = u * t + 0 * t ^ 2 / 2 := dolocena (f' := vx) (g := fun t => u * t + 0 * t ^ 2 / 2) h.hx
    (fun t => by rw [e1]; exact odvod_x 0 u t) (by rw [h.x0]; ring)
  have e4 : ∀ t, y t = w * t + -g * t ^ 2 / 2 := dolocena (f' := vy) (g := fun t => w * t + -g * t ^ 2 / 2) h.hy
    (fun t => by rw [e2]; exact odvod_x (-g) w t) (by rw [h.y0]; ring)
  exact ⟨by rw [e1]; ring, by rw [e2]; ring, by rw [e3]; ring, by rw [e4]; ring⟩

/-- Najvišja točka: v_y = 0 natanko ob w/g; tam je y največji, w²/(2g).
pomozno -/
theorem vrh {u w g : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (h : Met u w g x y vx vy) :
    (∀ t, vy t = 0 ↔ t = w / g) ∧ y (w / g) = w ^ 2 / (2 * g) ∧ IsGreatest (Set.range y) (w ^ 2 / (2 * g)) := by
  have e : y (w / g) = w ^ 2 / (2 * g) := by rw [(resitev h _).2.2.2]; field_simp; ring
  refine ⟨fun t => ?_, e, ⟨_, e⟩, ?_⟩
  · rw [(resitev h t).2.1, eq_div_iff hg.ne']; constructor <;> intro h <;> linarith
  · rintro _ ⟨t, rfl⟩
    rw [(resitev h t).2.2.2, le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (w - g * t)]

/-- Pristanek na višini −h (h ≥ 0): edini čas t > 0 (oziroma t ≥ 0 pri h > 0).
pomozno -/
theorem pristanek {u w g h : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (hh : 0 < h) (H : Met u w g x y vx vy) (t : ℝ) (ht : 0 < t) :
    h + y t = 0 ↔ t = (w + √(w ^ 2 + 2 * g * h)) / g := by
  rw [(resitev H t).2.2.2, eq_div_iff hg.ne']
  have hs : 0 < √(w ^ 2 + 2 * g * h) := Real.sqrt_pos.2 (by positivity)
  have hq := Real.sq_sqrt (show 0 ≤ w ^ 2 + 2 * g * h by positivity)
  have hw : -w < √(w ^ 2 + 2 * g * h) := Real.lt_sqrt_of_sq_lt (by rw [neg_sq]; nlinarith [mul_pos hg hh])
  have hw' : w < √(w ^ 2 + 2 * g * h) := Real.lt_sqrt_of_sq_lt (by nlinarith [mul_pos hg hh])
  generalize √(w ^ 2 + 2 * g * h) = s at *
  constructor
  · intro e
    have : (t * g - (w + s)) * (t * g - (w - s)) = 0 := by linear_combination (-2 * g) * e - hq
    rcases mul_eq_zero.1 this with k | k
    · linarith
    · have : 0 < t * g := by positivity
      linarith
  · intro e
    have : g * (h + (w * t - g * t ^ 2 / 2)) = 0 := by
      linear_combination (w - (t * g + w + s) / 2) * e - (1 / 2) * hq
    rcases mul_eq_zero.1 this with k | k
    · linarith
    · exact k

/-- Pristanek na višini meta pri w > 0.
pomozno -/
theorem nivo {u w g : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (H : Met u w g x y vx vy) (t : ℝ) (ht : 0 < t) :
    y t = 0 ↔ t = 2 * w / g := by
  rw [(resitev H t).2.2.2, eq_div_iff hg.ne']
  constructor
  · intro e
    exact mul_left_cancel₀ ht.ne' (by linarith)
  · intro e; linear_combination (-t / 2) * e

/-- pomozno -/
theorem sin30 : sin (st 30) = 1 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]
/-- pomozno -/
theorem cos30 : cos (st 30) = √3 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]
/-- pomozno -/
theorem sin60 : sin (st 60) = √3 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three]
/-- pomozno -/
theorem cos60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/
theorem sin45 : sin (st 45) = √2 / 2 := by rw [show st 45 = π / 4 by unfold st; ring, sin_pi_div_four]
/-- pomozno -/
theorem cos45 : cos (st 45) = √2 / 2 := by rw [show st 45 = π / 4 by unfold st; ring, cos_pi_div_four]
/-- pomozno -/
theorem sin120 : sin (st 120) = √3 / 2 := by
  rw [show st 120 = π - π / 3 by unfold st; ring, sin_pi_sub, sin_pi_div_three]
/-- pomozno -/
theorem koren3 : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem koren2 : 1.414213 < √2 ∧ √2 < 1.414214 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem kor (x a b : ℝ) (_ha : 0 ≤ a) (hb : 0 < b) (h1 : a ^ 2 < x) (h2 : x < b ^ 2) : a < √x ∧ √x < b :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hb).2 h2⟩

/-- pomozno -/
theorem okoli (A b c d : ℝ) (hb : 0 < b) (h1 : (c - d) * b < A) (h2 : A < (c + d) * b) : |A / b - c| < d := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- Domet pri pristanku na višini meta.
pomozno -/
theorem domet {v a g : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (H : MetKot v a g x y vx vy) (t : ℝ) (ht : 0 < t) (h : y t = 0) :
    t = 2 * v * sin a / g ∧ x t = 2 * v ^ 2 * sin a * cos a / g ∧ x t = v ^ 2 * sin (2 * a) / g := by
  have e : t = 2 * v * sin a / g := by rw [(nivo hg H t ht).1 h]; ring
  have e2 : x t = 2 * v ^ 2 * sin a * cos a / g := by rw [(resitev H t).2.2.1, e]; ring
  exact ⟨e, e2, by rw [e2, sin_two_mul]; ring⟩

/-- Pristanek v točki 2v sin a/g pri zgledu.
pomozno -/
theorem zgled_nivo (v a g : ℝ) (hg : 0 < g) : (fun t => v * sin a * t + -g * t ^ 2 / 2) (2 * v * sin a / g) = 0 := by
  simp only []; field_simp; ring

/-! ## Uvod in navpični met -/

/-- pomozno -/
theorem pad_t (_u w g h : ℝ) (hg : 0 < g) (hh : 0 < h) : 0 < (w + √(w ^ 2 + 2 * g * h)) / g := by
  have hw : -w < √(w ^ 2 + 2 * g * h) := Real.lt_sqrt_of_sq_lt (by rw [neg_sq]; nlinarith [mul_pos hg hh])
  exact div_pos (by linarith) hg

/-- pomozno -/
theorem pad_y (u w g h : ℝ) (hg : 0 < g) (hh : 0 < h) :
    h + (fun t => w * t + -g * t ^ 2 / 2) ((w + √(w ^ 2 + 2 * g * h)) / g) = 0 :=
  (pristanek hg hh (zgled u w g) _ (pad_t u w g h hg hh)).2 rfl

/-- Najvišja točka zgleda.
pomozno -/
theorem vrh_z (v a g : ℝ) (hg : 0 < g) : IsGreatest (Set.range fun t => v * sin a * t + -g * t ^ 2 / 2) (v ^ 2 * sin a ^ 2 / (2 * g)) := by
  have := (vrh hg (zgled 0 (v * sin a) g)).2.2
  rwa [mul_pow] at this

/-- Ob času vrha je navpična hitrost zgleda nič.
pomozno -/
theorem vrh_t (w g : ℝ) (hg : 0 < g) : (fun t => w + -g * t) (w / g) = 0 := ((vrh hg (zgled 0 w g)).1 _).2 rfl

/-- Uvod: odrinjeno zrno (poljubna vodoravna hitrost u) in spuščeno zrno (u = 0) z mize 0,80 m padeta ob istem času √(2·0,80/9,81).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#uvod-hkrati
besedilo: »obe padeta po približno $0{,}40\,\mathrm{s}$« -/
theorem uvod_hkrati (u t s : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (h : Met u 0 9.81 x y vx vy) (h' : Met 0 0 9.81 x' y' vx' vy')
    (ht : 0 < t) (hs : 0 < s) (e : 0.80 + y t = 0) (e' : 0.80 + y' s = 0) :
    t = s ∧ |t - 0.40| < 0.005 ∧ ∀ r, y r = y' r := by
  have a := (pristanek (by norm_num) (by norm_num) h t ht).1 e
  have b := (pristanek (by norm_num) (by norm_num) h' s hs).1 e'
  refine ⟨by rw [a, b], ?_, fun r => by rw [(resitev h r).2.2.2, (resitev h' r).2.2.2]⟩
  obtain ⟨k1, k2⟩ := kor (0 ^ 2 + 2 * 9.81 * 0.80) 3.961 3.962 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [a, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]
  constructor <;> linarith

example := uvod_hkrati 1 _ _ _ _ _ _ _ _ _ _ (zgled 1 0 9.81) (zgled 0 0 9.81) (pad_t 1 0 9.81 0.80 (by norm_num) (by norm_num))
  (pad_t 0 0 9.81 0.80 (by norm_num) (by norm_num)) (pad_y 1 0 9.81 0.80 (by norm_num) (by norm_num))
  (pad_y 0 0 9.81 0.80 (by norm_num) (by norm_num))

/-- Razlaga 1: 2. Newtonov zakon (os navzgor) z edino silo −m g: pospešek je −g, za vsako maso m ≠ 0.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#samo-teza
besedilo: »Ker nanj deluje le teža (zračni upor zanemarimo), ima ves čas pospešek $g = 9{,}81\,\mathrm{m/s^2}$ navzdol.« -/
theorem samo_teza (m a : ℝ) (hm : m ≠ 0) : m * a = -(m * 9.81) ↔ a = -9.81 := by
  rw [← mul_neg, mul_right_inj' hm]

example := samo_teza 2 (-9.81) (by norm_num)

/-- Razlaga 1: hitrost pri navpičnem metu (u = 0, w = v₀) iz pospeška −g.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#navpicna-hitrost
besedilo: »$$v_y = v_0 - g t$$« -/
theorem navpicna_hitrost (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 0 v₀ g x y vx vy) (t : ℝ) : vy t = v₀ - g * t :=
  (resitev h t).2.1

example := navpicna_hitrost 1 10 _ _ _ _ (zgled 0 1 10) 0

/-- Razlaga 1: navpični met: hitrost je nič natanko ob v₀/g, tam je telo najvišje, v₀²/(2g).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#navpicni-vrh
besedilo: »V najvišji točki se telo za hip ustavi, zato tja pride po času $\dfrac{v_0}{g}$ in se dvigne do višine $\dfrac{v_0^2}{2g}$.« -/
theorem navpicni_vrh (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : Met 0 v₀ g x y vx vy) :
    (∀ t, vy t = 0 ↔ t = v₀ / g) ∧ y (v₀ / g) = v₀ ^ 2 / (2 * g) ∧ IsGreatest (Set.range y) (v₀ ^ 2 / (2 * g)) := vrh hg h

example := navpicni_vrh 1 10 _ _ _ _ (by norm_num) (zgled 0 1 10)

/-! ## Razlaga 2 in 3 -/

/-- Razlaga 2: brez vodoravne sile (m·a = 0) je odvod vodoravne hitrosti 0, zato je hitrost ob vseh časih enaka.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#vodoravno-stalna
besedilo: »V vodoravni smeri ni nobene sile, zato vodoravna hitrost ostane ves čas enaka.« -/
theorem vodoravno_stalna (m : ℝ) (v a : ℝ → ℝ) (hm : m ≠ 0) (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, m * a t = 0) (t s : ℝ) :
    v t = v s := by
  have ha : ∀ t, a t = 0 := fun t => (mul_eq_zero.1 (hN t)).resolve_left hm
  have hd : ∀ t, HasDerivAt v 0 t := fun t => by rw [← ha t]; exact hv t
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t s

example := vodoravno_stalna 1 (fun _ => 3) (fun _ => 0) (by norm_num) (fun t => hasDerivAt_const t 3) (fun _ => by norm_num) 0 1

/-- Razlaga 2, preglednica: hitrost.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#preglednica-hitrost
besedilo: »| hitrost | $v_{0x}$, stalna | $v_{0y} - g t$ |« -/
theorem preglednica_hitrost (u w g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met u w g x y vx vy) (t : ℝ) : vx t = u ∧ vy t = w - g * t :=
  ⟨(resitev h t).1, (resitev h t).2.1⟩

example := preglednica_hitrost 1 2 10 _ _ _ _ (zgled 1 2 10) 3

/-- Razlaga 2, preglednica: lega.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#preglednica-lega
besedilo: »| lega | $v_{0x} t$ | $v_{0y} t - \frac{g t^2}{2}$ |« -/
theorem preglednica_lega (u w g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met u w g x y vx vy) (t : ℝ) :
    x t = u * t ∧ y t = w * t - g * t ^ 2 / 2 := (resitev h t).2.2

example := preglednica_lega 1 2 10 _ _ _ _ (zgled 1 2 10) 3

/-- Razlaga 2: vodoravna lega.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#lega-x
besedilo: »$$x = v_{0x} t$$« -/
theorem lega_x (u w g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met u w g x y vx vy) (t : ℝ) : x t = u * t := (resitev h t).2.2.1

example := lega_x 1 2 10 _ _ _ _ (zgled 1 2 10) 3

/-- Razlaga 2: navpična lega.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#lega-y
besedilo: »$$y = v_{0y} t - \frac{g t^2}{2}$$« -/
theorem lega_y (u w g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met u w g x y vx vy) (t : ℝ) : y t = w * t - g * t ^ 2 / 2 :=
  (resitev h t).2.2.2

example := lega_y 1 2 10 _ _ _ _ (zgled 1 2 10) 3

/-- Vektor (a, b), b ≥ 0, z dolžino v > 0 in kotom p z vodoravnico (kot med vektorjema v evklidski ravnini).
pomozno -/
theorem komponenti (a b v p : ℝ) (hb : 0 ≤ b) (hv : 0 < v) (h : v = ‖(!₂[a, b] : EuclideanSpace ℝ (Fin 2))‖)
    (hp : p = InnerProductGeometry.angle (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0]) : a = v * cos p ∧ b = v * sin p := by
  have hq : v ^ 2 = a ^ 2 + b ^ 2 := by
    rw [h, EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two]
  have e := InnerProductGeometry.cos_angle (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0]
  have n1 : ‖(!₂[1, 0] : EuclideanSpace ℝ (Fin 2))‖ = 1 := by rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]
  have i1 : inner ℝ (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0] = a := by simp [PiLp.inner_apply, Fin.sum_univ_two]
  rw [← hp, n1, i1, ← h, mul_one] at e
  have ha : a = v * cos p := by rw [e]; field_simp
  refine ⟨ha, ?_⟩
  have hs : 0 ≤ sin p := by rw [hp]; exact InnerProductGeometry.sin_angle_nonneg _ _
  rw [← sq_eq_sq₀ hb (by positivity)]
  have := sin_sq_add_cos_sq p
  rw [ha] at hq
  linear_combination -hq - v ^ 2 * this

/-- pomozno -/
theorem zgled_kot (a b : ℝ) (h : a ≠ 0) : 0 < ‖(!₂[a, b] : EuclideanSpace ℝ (Fin 2))‖ := by
  rw [EuclideanSpace.norm_eq]; refine Real.sqrt_pos.2 ?_
  simp only [Fin.sum_univ_two, norm_eq_abs, sq_abs]
  have : 0 < a ^ 2 := by positivity
  simpa using by positivity

/-- Razlaga 3: vodoravna komponenta vektorja z dolžino v₀ in kotom α z vodoravnico.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#komponenta-x
besedilo: »$$v_{0x} = v_0 \cos\alpha$$« -/
theorem komponenta_x (a b v₀ p : ℝ) (hb : 0 ≤ b) (hv : 0 < v₀) (h : v₀ = ‖(!₂[a, b] : EuclideanSpace ℝ (Fin 2))‖)
    (hp : p = InnerProductGeometry.angle (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0]) : a = v₀ * cos p :=
  (komponenti a b v₀ p hb hv h hp).1

example := komponenta_x 3 4 _ _ (by norm_num) (zgled_kot 3 4 (by norm_num)) rfl rfl

/-- Razlaga 3: navpična komponenta (navzgor, b ≥ 0).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#komponenta-y
besedilo: »$$v_{0y} = v_0 \sin\alpha$$« -/
theorem komponenta_y (a b v₀ p : ℝ) (hb : 0 ≤ b) (hv : 0 < v₀) (h : v₀ = ‖(!₂[a, b] : EuclideanSpace ℝ (Fin 2))‖)
    (hp : p = InnerProductGeometry.angle (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0]) : b = v₀ * sin p :=
  (komponenti a b v₀ p hb hv h hp).2

example := komponenta_y 3 4 _ _ (by norm_num) (zgled_kot 3 4 (by norm_num)) rfl rfl

/-! ## Razlaga 4 do 7 -/

/-- Razlaga 4: navpična hitrost je nič natanko ob t_v.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#cas-do-vrha
besedilo: »$$t_v = \frac{v_0 \sin\alpha}{g}$$« -/
theorem cas_do_vrha (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy) (t : ℝ) :
    vy t = 0 ↔ t = v * sin a / g := (vrh hg h).1 t

example := cas_do_vrha 1 1 10 _ _ _ _ (by norm_num) (zgled _ _ 10) 1

/-- pomozno -/
theorem visina {v a g : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (h : MetKot v a g x y vx vy) :
    y (v * sin a / g) = v ^ 2 * sin a ^ 2 / (2 * g) ∧ IsGreatest (Set.range y) (v ^ 2 * sin a ^ 2 / (2 * g)) := by
  have := (vrh hg h).2
  rwa [mul_pow] at this

/-- Razlaga 4: največja višina.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#najvecja-visina
besedilo: »$$H = \frac{v_0^2 \sin^2\alpha}{2g}$$« -/
theorem najvecja_visina (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy) :
    IsGreatest (Set.range y) (v ^ 2 * sin a ^ 2 / (2 * g)) := (visina hg h).2

example := najvecja_visina 1 1 10 _ _ _ _ (by norm_num) (zgled _ _ 10)

/-- Hitrost telesa je najmanjša v vrhu.
pomozno -/
theorem hitrost_vrh {v a g : ℝ} {x y vx vy : ℝ → ℝ} (hv : 0 < v) (hg : 0 < g) (hc : 0 < cos a) (h : MetKot v a g x y vx vy) :
    vy (v * sin a / g) = 0 ∧ (∀ t, vx t = v * cos a) ∧
      √(vx (v * sin a / g) ^ 2 + vy (v * sin a / g) ^ 2) = v * cos a ∧ 0 < v * cos a ∧
      ∀ t, v * cos a ≤ √(vx t ^ 2 + vy t ^ 2) := by
  have k := ((vrh hg h).1 (v * sin a / g)).2 rfl
  have e : ∀ t, vx t = v * cos a := fun t => (resitev h t).1
  have p : 0 < v * cos a := by positivity
  refine ⟨k, e, by rw [k, e, zero_pow two_ne_zero, add_zero, Real.sqrt_sq p.le], p, fun t => ?_⟩
  rw [e]
  exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg (vy t)])

/-- Premisli po razlagi 4: v vrhu je v_y = 0, hitrost pa v₀ cos α > 0 (pri poševnem metu, cos α > 0); to je najmanjša hitrost med letom.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#hitrost-na-vrhu
besedilo: »Ni nič. Nič je samo navpična komponenta; vodoravna je še vedno $v_0 \cos\alpha$, saj se med letom ne spreminja. To je tudi najmanjša hitrost na vsem tiru.« -/
theorem hitrost_na_vrhu (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (hc : 0 < cos a) (h : MetKot v a g x y vx vy) :
    vy (v * sin a / g) = 0 ∧ (∀ t, vx t = v * cos a) ∧
      √(vx (v * sin a / g) ^ 2 + vy (v * sin a / g) ^ 2) = v * cos a ∧ 0 < v * cos a ∧
      ∀ t, v * cos a ≤ √(vx t ^ 2 + vy t ^ 2) := hitrost_vrh hv hg hc h

example := hitrost_na_vrhu 1 0 10 _ _ _ _ (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)

/-- Razlaga 5: višina je simetrična glede na čas do vrha; pot navzgor in navzdol (pristanek na višini meta) trajata enako.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#simetrija
besedilo: »Če telo pristane na isti višini, kot je bilo vrženo, je tir simetričen: pot navzdol traja toliko kot pot navzgor.« -/
theorem simetrija (u w g t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : Met u w g x y vx vy) (ht : 0 < t) (hy : y t = 0) :
    (∀ s, y (w / g + s) = y (w / g - s)) ∧ t - w / g = w / g := by
  refine ⟨fun s => ?_, by rw [(nivo hg h t ht).1 hy]; ring⟩
  rw [(resitev h _).2.2.2, (resitev h _).2.2.2]; field_simp; ring

example := simetrija 1 5 10 1 _ _ _ _ (by norm_num) (zgled 1 5 10) (by norm_num) (by norm_num)

/-- Razlaga 5: telo je po metu spet na višini meta natanko ob t_l.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#cas-leta
besedilo: »$$t_l = \frac{2 v_0 \sin\alpha}{g}$$« -/
theorem cas_leta (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy) (ht : 0 < t) :
    y t = 0 ↔ t = 2 * v * sin a / g := by
  rw [nivo hg h t ht]; constructor <;> intro e <;> rw [e] <;> ring

example := cas_leta 1 1 10 1 _ _ _ _ (by norm_num) (zgled _ _ 10) (by norm_num)

/-- Razlaga 5: domet je x ob času leta; oba zapisa.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#domet-izpeljava
besedilo: »se telo vodoravno premakne za **domet** $D = v_{0x} t_l$. Ko vstaviš obe komponenti, dobiš $D = \dfrac{2 v_0^2 \sin\alpha \cos\alpha}{g}$, kar s pravilom $2 \sin\alpha \cos\alpha = \sin 2\alpha$ krajše zapišeš:« -/
theorem domet_izpeljava (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy) (ht : 0 < t) (hy : y t = 0) :
    x t = v * cos a * t ∧ x t = 2 * v ^ 2 * sin a * cos a / g ∧ 2 * sin a * cos a = sin (2 * a) :=
  ⟨(resitev h t).2.2.1, (domet hg h t ht hy).2.1, (sin_two_mul a).symm⟩

/-- Met pod 90° − … z v = 1: čas leta je pozitiven, ko je sin a > 0.
pomozno -/
theorem zgled_t (v a g : ℝ) (hv : 0 < v) (hg : 0 < g) (ha : 0 < sin a) : 0 < 2 * v * sin a / g := by positivity

example := domet_izpeljava 1 1 10 _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled_t 1 1 10 one_pos (by norm_num) (sin_pos_of_pos_of_lt_pi one_pos (by linarith [pi_gt_three])))
  (zgled_nivo 1 1 10 (by norm_num))

/-- Razlaga 5: domet pri pristanku na višini meta.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#domet-formula
besedilo: »$$D = \frac{v_0^2 \sin 2\alpha}{g}$$« -/
theorem domet_formula (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy) (ht : 0 < t) (hy : y t = 0) :
    x t = v ^ 2 * sin (2 * a) / g := (domet hg h t ht hy).2.2

example := domet_formula 1 1 10 _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled_t 1 1 10 one_pos (by norm_num) (sin_pos_of_pos_of_lt_pi one_pos (by linarith [pi_gt_three])))
  (zgled_nivo 1 1 10 (by norm_num))

/-- pomozno -/
theorem najvec45 {v g a : ℝ} (hv : 0 < v) (hg : 0 < g) (h0 : 0 ≤ a) (h1 : a ≤ π / 2) :
    v ^ 2 * sin (2 * a) / g ≤ v ^ 2 / g ∧ (v ^ 2 * sin (2 * a) / g = v ^ 2 / g ↔ sin (2 * a) = 1) ∧ (sin (2 * a) = 1 ↔ a = st 45) := by
  have k : 0 < v ^ 2 / g := by positivity
  have e : v ^ 2 * sin (2 * a) / g = v ^ 2 / g * sin (2 * a) := by ring
  refine ⟨by rw [e]; exact mul_le_of_le_one_right k.le (sin_le_one _), by rw [e, mul_eq_left₀ k.ne'], ?_⟩
  constructor
  · intro h
    have h2 : cos (2 * a) = 0 := by
      have := sin_sq_add_cos_sq (2 * a)
      rw [h] at this; exact sq_eq_zero_iff.1 (by linarith)
    have h3 : 2 * a = π / 2 := injOn_cos ⟨by linarith, by linarith⟩ ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ (by rw [h2, cos_pi_div_two])
    unfold st; linarith
  · intro h; rw [h, show 2 * st 45 = π / 2 by unfold st; ring, sin_pi_div_two]

/-- Razlaga 5: domet v₀² sin 2α/g je za 0 ≤ α ≤ 90° največ v₀²/g, in to natanko pri sin 2α = 1, tj. α = 45°.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#najvecji-domet
besedilo: »Največji je pri $\sin 2\alpha = 1$, torej pri $\alpha = 45^\circ$, in tedaj je $D = \dfrac{v_0^2}{g}$.« -/
theorem najvecji_domet (v g a : ℝ) (hv : 0 < v) (hg : 0 < g) (h0 : 0 ≤ a) (h1 : a ≤ π / 2) :
    v ^ 2 * sin (2 * a) / g ≤ v ^ 2 / g ∧ (v ^ 2 * sin (2 * a) / g = v ^ 2 / g ↔ sin (2 * a) = 1) ∧ (sin (2 * a) = 1 ↔ a = st 45) :=
  najvec45 hv hg h0 h1

example := najvecji_domet 1 10 1 (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- pomozno -/
theorem dopolnilna (a b : ℝ) (h : a + b = st 90) : sin (2 * a) = sin (2 * b) := by
  rw [show 2 * a = π - 2 * b by unfold st at h; linarith, sin_pi_sub]

/-- Premisli po razlagi 5: enaka hitrost v pod 30° in 60° ter splošno pod kotoma z vsoto 90°: enak domet; 60° trikrat višje in dlje časa.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#dva-cmoka
besedilo: »Padeta enako daleč, ker je $\sin(2 \cdot 30^\circ) = \sin 60^\circ$ enako kot $\sin(2 \cdot 60^\circ) = \sin 120^\circ$. Kota, ki se seštejeta v $90^\circ$, dasta enak domet. Cmok pod $60^\circ$ pa leti višje (trikrat višje, ker je $\sin^2 60^\circ = 3 \sin^2 30^\circ$) in dlje časa, kar opaziš tudi v simulaciji.« -/
theorem dva_cmoka (v g t s : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (h : MetKot v (st 30) g x y vx vy)
    (h' : MetKot v (st 60) g x' y' vx' vy') (ht : 0 < t) (hs : 0 < s) (e : y t = 0) (e' : y' s = 0) :
    sin (2 * st 30) = sin (st 60) ∧ sin (2 * st 60) = sin (st 120) ∧ sin (st 60) = sin (st 120) ∧ x t = x' s ∧
      (∀ a b, a + b = st 90 → v ^ 2 * sin (2 * a) / g = v ^ 2 * sin (2 * b) / g) ∧ sin (st 60) ^ 2 = 3 * sin (st 30) ^ 2 ∧
      v ^ 2 * sin (st 60) ^ 2 / (2 * g) = 3 * (v ^ 2 * sin (st 30) ^ 2 / (2 * g)) ∧ t < s := by
  have q := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have a1 : sin (2 * st 30) = sin (st 60) := by congr 1; unfold st; ring
  have a2 : sin (2 * st 60) = sin (st 120) := by congr 1; unfold st; ring
  have a3 : sin (st 60) = sin (st 120) := by rw [sin60, sin120]
  have a4 : sin (st 60) ^ 2 = 3 * sin (st 30) ^ 2 := by rw [sin60, sin30, div_pow, q]; norm_num
  have d := domet hg h t ht e
  have d' := domet hg h' s hs e'
  refine ⟨a1, a2, a3, by rw [d.2.2, d'.2.2, a1, a2, a3], fun a b hab => by rw [dopolnilna a b hab], a4, by rw [a4]; ring, ?_⟩
  rw [d.1, d'.1, sin30, sin60]
  have := koren3.1
  gcongr; linarith

/-- pomozno -/
theorem s30 : 0 < sin (st 30) := by rw [sin30]; norm_num
/-- pomozno -/
theorem s60 : 0 < sin (st 60) := by rw [sin60]; positivity

example := dva_cmoka 1 10 _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (zgled _ _ 10) (zgled _ _ 10)
  (zgled_t 1 _ 10 one_pos (by norm_num) s30) (zgled_t 1 _ 10 one_pos (by norm_num) s60) (zgled_nivo 1 _ 10 (by norm_num))
  (zgled_nivo 1 _ 10 (by norm_num))
example := (dva_cmoka 1 10 _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (zgled _ _ 10) (zgled _ _ 10)
  (zgled_t 1 _ 10 one_pos (by norm_num) s30) (zgled_t 1 _ 10 one_pos (by norm_num) s60) (zgled_nivo 1 _ 10 (by norm_num))
  (zgled_nivo 1 _ 10 (by norm_num))).2.2.2.2.1 (st 30) (st 60) (by unfold st; ring)

/-- Met z višine h (u, w ≥ 0, w > 0 ali pa vodoravno) leti dlje, kot pove obrazec za domet 2uw/g.
pomozno -/
theorem dlje {u w g h t : ℝ} {x y vx vy : ℝ → ℝ} (hu : 0 < u) (hg : 0 < g) (hh : 0 < h) (H : Met u w g x y vx vy) (ht : 0 < t)
    (e : h + y t = 0) : 2 * u * w / g < x t := by
  have k := (pristanek hg hh H t ht).1 e
  have hs : w < √(w ^ 2 + 2 * g * h) := Real.lt_sqrt_of_sq_lt (by nlinarith [mul_pos hg hh])
  have : 2 * w / g < t := by rw [k]; gcongr; linarith
  rw [(resitev H t).2.2.1]
  calc 2 * u * w / g = u * (2 * w / g) := by ring
    _ < u * t := by gcongr

/-- Isto za met pod kotom a: pot je večja od v² sin 2a/g.
pomozno -/
theorem dlje_kot {v a g h t : ℝ} {x y vx vy : ℝ → ℝ} (hu : 0 < v * cos a) (hg : 0 < g) (hh : 0 < h) (H : MetKot v a g x y vx vy) (ht : 0 < t)
    (e : h + y t = 0) : v ^ 2 * sin (2 * a) / g < x t := by
  have := dlje hu hg hh H ht e
  rw [sin_two_mul]; convert this using 1; ring

/-- Razlaga 6: met s pulta višine h > 0: tla doseže natanko, ko je h + v₀y t − gt²/2 = 0, to je ob enem samem času; x = v₀x t je tedaj večji od
D (obrazec tu ne velja). Pri vodoravnem metu (w = 0) je čas √(2h/g), enak kot pri prostem padu.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#met-z-visine
besedilo: »Formula za $D$ velja samo za pristanek na višini meta. Če vržeš s pulta višine $h$ na tla, zapišeš višino nad tlemi, $h + v_{0y} t - \dfrac{g t^2}{2}$, jo izenačiš z nič in iz te enačbe dobiš čas leta; šele nato izračunaš $x = v_{0x} t$. Tak je tudi vodoravni met z višine $h$: tam je $v_{0y} = 0$ in čas padca je enak kot pri prostem padu.« -/
theorem met_z_visine (v a g h t : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (hh : 0 < h) (hc : 0 < cos a)
    (H : MetKot v a g x y vx vy) (ht : 0 < t) (e : h + y t = 0) :
    h + v * sin a * t - g * t ^ 2 / 2 = 0 ∧ t = (v * sin a + √((v * sin a) ^ 2 + 2 * g * h)) / g ∧ x t = v * cos a * t ∧
      v ^ 2 * sin (2 * a) / g < x t ∧
      ∀ (u r : ℝ) (x' y' vx' vy' : ℝ → ℝ), Met u 0 g x' y' vx' vy' → 0 < r → (h + y' r = 0 ↔ r = √(2 * h / g)) := by
  refine ⟨by rw [(resitev H t).2.2.2] at e; linarith, (pristanek hg hh H t ht).1 e, (resitev H t).2.2.1, ?_, ?_⟩
  · have := dlje (by positivity) hg hh H ht e
    rw [sin_two_mul]; convert this using 1; ring
  · intro u r x' y' vx' vy' H' hr
    rw [(resitev H' r).2.2.2, eq_comm (b := √(2 * h / g)), Real.sqrt_eq_iff_mul_self_eq (by positivity) hr.le, div_eq_iff hg.ne']
    constructor <;> intro k <;> linarith

example := met_z_visine 1 0 10 1 _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)
  (pad_t (1 * cos 0) (1 * sin 0) 10 1 (by norm_num) (by norm_num)) (pad_y (1 * cos 0) (1 * sin 0) 10 1 (by norm_num) (by norm_num))
example := (met_z_visine 1 0 10 1 _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)
  (pad_t (1 * cos 0) (1 * sin 0) 10 1 (by norm_num) (by norm_num))
  (pad_y (1 * cos 0) (1 * sin 0) 10 1 (by norm_num) (by norm_num))).2.2.2.2 1 1 _ _ _ _ (zgled 1 0 10) (by norm_num)

/-- Tir: y kot funkcija x (cos a ≠ 0, v ≠ 0).
pomozno -/
theorem tir {v a g : ℝ} {x y vx vy : ℝ → ℝ} (hv : v ≠ 0) (hc : cos a ≠ 0) (h : MetKot v a g x y vx vy) (t : ℝ) :
    t = x t / (v * cos a) ∧ y t = x t * tan a - g * x t ^ 2 / (2 * v ^ 2 * cos a ^ 2) := by
  obtain ⟨-, -, e1, e2⟩ := resitev h t
  refine ⟨by rw [e1]; field_simp, ?_⟩
  rw [e1, e2, tan_eq_sin_div_cos]; field_simp

/-- Razlaga 7: t = x/v₀x, vstavljen v y(t).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#tir-izpeljava
besedilo: »Če iz $x = v_{0x} t$ izraziš $t$ in ga vstaviš v $y$, dobiš enačbo tira:« -/
theorem tir_izpeljava (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : v ≠ 0) (hc : cos a ≠ 0) (h : MetKot v a g x y vx vy) (t : ℝ) :
    t = x t / (v * cos a) ∧ y t = v * sin a * (x t / (v * cos a)) - g * (x t / (v * cos a)) ^ 2 / 2 := by
  have k := (tir hv hc h t).1
  exact ⟨k, by rw [← k]; exact (resitev h t).2.2.2⟩

example := tir_izpeljava 1 0 10 _ _ _ _ (by norm_num) (by simp) (zgled _ _ 10) 1

/-- Razlaga 7: enačba tira.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#enacba-tira
besedilo: »$$y = x \tan\alpha - \frac{g x^2}{2 v_0^2 \cos^2\alpha}$$« -/
theorem enacba_tira (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : v ≠ 0) (hc : cos a ≠ 0) (h : MetKot v a g x y vx vy) (t : ℝ) :
    y t = x t * tan a - g * x t ^ 2 / (2 * v ^ 2 * cos a ^ 2) := (tir hv hc h t).2

example := enacba_tira 1 0 10 _ _ _ _ (by norm_num) (by simp) (zgled _ _ 10) 1

/-- Razlaga 7: tir je graf kvadratne funkcije z negativnim vodilnim koeficientom.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#parabola
besedilo: »To je parabola, odprta navzdol.« -/
theorem parabola (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : v ≠ 0) (hg : 0 < g) (hc : cos a ≠ 0) (h : MetKot v a g x y vx vy) :
    ∃ A B : ℝ, A < 0 ∧ ∀ t, y t = A * x t ^ 2 + B * x t := by
  refine ⟨-(g / (2 * v ^ 2 * cos a ^ 2)), tan a, ?_, fun t => by rw [(tir hv hc h t).2]; ring⟩
  have : 0 < g / (2 * v ^ 2 * cos a ^ 2) := by positivity
  linarith

example := parabola 1 0 10 _ _ _ _ (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)

/-! ## Primer 1 -/

/-- Vodoravni met z višine h.
pomozno -/
theorem vodoravni {u g h t : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (hh : 0 < h) (H : Met u 0 g x y vx vy) (ht : 0 < t) :
    h + y t = 0 ↔ t = √(2 * h / g) := by
  rw [(resitev H t).2.2.2, eq_comm (b := √(2 * h / g)), Real.sqrt_eq_iff_mul_self_eq (by positivity) ht.le, div_eq_iff hg.ne']
  constructor <;> intro k <;> linarith

/-- Primer 1, obrazca.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer1-obrazca
besedilo: »Navpično prosti pad: $t = \sqrt{\dfrac{2h}{g}}$; vodoravno enakomerno: $x = v_{0x} t$« -/
theorem primer1_obrazca (u g h t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (hh : 0 < h) (H : Met u 0 g x y vx vy) (ht : 0 < t)
    (e : h + y t = 0) : t = √(2 * h / g) ∧ x t = u * t := ⟨(vodoravni hg hh H ht).1 e, (resitev H t).2.2.1⟩

example := primer1_obrazca 1 10 1 _ _ _ _ _ (by norm_num) (by norm_num) (zgled 1 0 10) (pad_t 1 0 10 1 (by norm_num) (by norm_num))
  (pad_y 1 0 10 1 (by norm_num) (by norm_num))

/-- pomozno -/
theorem grah : 0.4038 < √(2 * 0.80 / 9.81) ∧ √(2 * 0.80 / 9.81) < 0.4039 :=
  kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: čas padanja je enak kot pri spuščenem zrnu (vsak u), na tisočinko 0,404 s.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer1-cas
besedilo: »$t = \sqrt{\dfrac{2 \cdot 0{,}80}{9{,}81}} \approx 0{,}404$, torej $0{,}404\,\mathrm{s}$.« -/
theorem primer1_cas (u t : ℝ) (x y vx vy : ℝ → ℝ) (H : Met u 0 9.81 x y vx vy) (ht : 0 < t) (e : 0.80 + y t = 0) :
    t = √(2 * 0.80 / 9.81) ∧ |t - 0.404| < 0.0005 := by
  have k := (vodoravni (by norm_num) (by norm_num) H ht).1 e
  exact ⟨k, by rw [k, abs_lt]; constructor <;> linarith [grah.1, grah.2]⟩

example := primer1_cas 1.5 _ _ _ _ _ (zgled 1.5 0 9.81) (pad_t 1.5 0 9.81 0.80 (by norm_num) (by norm_num))
  (pad_y 1.5 0 9.81 0.80 (by norm_num) (by norm_num))

/-- Primer 1, korak 2.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer1-pot
besedilo: »V tem času se vodoravno giblje enakomerno: $x = 1{,}5 \cdot 0{,}404 = 0{,}606$, torej približno $0{,}61\,\mathrm{m}$.« -/
theorem primer1_pot (t : ℝ) (x y vx vy : ℝ → ℝ) (H : Met 1.5 0 9.81 x y vx vy) (ht : 0 < t) (e : 0.80 + y t = 0) :
    x t = 1.5 * t ∧ (1.5 * 0.404 : ℝ) = 0.606 ∧ |x t - 0.606| < 0.0005 ∧ |x t - 0.61| < 0.005 := by
  have k := (vodoravni (by norm_num) (by norm_num) H ht).1 e
  have k2 := (resitev H t).2.2.1
  refine ⟨k2, by norm_num, ?_, ?_⟩ <;> rw [k2, k, abs_lt] <;> constructor <;> linarith [grah.1, grah.2]

example := primer1_pot _ _ _ _ _ (zgled 1.5 0 9.81) (pad_t 1.5 0 9.81 0.80 (by norm_num) (by norm_num))
  (pad_y 1.5 0 9.81 0.80 (by norm_num) (by norm_num))

/-- Primer 1, odgovor.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer1-odgovor
besedilo: »grah pada $0{,}40\,\mathrm{s}$ in pade $0{,}61\,\mathrm{m}$ od roba mize.« -/
theorem primer1_odgovor (t : ℝ) (x y vx vy : ℝ → ℝ) (H : Met 1.5 0 9.81 x y vx vy) (ht : 0 < t) (e : 0.80 + y t = 0) :
    |t - 0.40| < 0.005 ∧ |x t - 0.61| < 0.005 := by
  refine ⟨?_, (primer1_pot t x y vx vy H ht e).2.2.2⟩
  rw [(vodoravni (by norm_num) (by norm_num) H ht).1 e, abs_lt]; constructor <;> linarith [grah.1, grah.2]

example := primer1_odgovor _ _ _ _ _ (zgled 1.5 0 9.81) (pad_t 1.5 0 9.81 0.80 (by norm_num) (by norm_num))
  (pad_y 1.5 0 9.81 0.80 (by norm_num) (by norm_num))

/-! ## Primer 2 -/

/-- Primer 2, obrazci: začetni komponenti, največja višina v₀y²/(2g), domet pri pristanku na višini meta.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-obrazci
besedilo: »$v_{0x} = v_0 \cos\alpha$, $v_{0y} = v_0 \sin\alpha$, $H = \dfrac{v_{0y}^2}{2g}$, $D = \dfrac{v_0^2 \sin 2\alpha}{g}$« -/
theorem primer2_obrazci (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (H : MetKot v a g x y vx vy) (ht : 0 < t) (e : y t = 0) :
    vx 0 = v * cos a ∧ vy 0 = v * sin a ∧ IsGreatest (Set.range y) (vy 0 ^ 2 / (2 * g)) ∧ x t = v ^ 2 * sin (2 * a) / g := by
  refine ⟨H.u0, H.w0, ?_, (domet hg H t ht e).2.2⟩
  rw [H.w0]; exact (vrh hg H).2.2

example := primer2_obrazci 1 _ 10 _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled_t 1 _ 10 one_pos (by norm_num) s30)
  (zgled_nivo 1 _ 10 (by norm_num))

/-- Primer 2, korak 1: cos 60° natančno, sin 60° na tisočinko, v₀y na stotinko.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-komponenti
besedilo: »Ker je $\cos 60^\circ = 0{,}5$ in $\sin 60^\circ \approx 0{,}866$: $v_{0x} = 3{,}0 \cdot 0{,}5 = 1{,}5$ in $v_{0y} = 3{,}0 \cdot 0{,}866 \approx 2{,}60$ (v $\mathrm{m/s}$).« -/
theorem primer2_komponenti : cos (st 60) = 0.5 ∧ |sin (st 60) - 0.866| < 0.0005 ∧ 3.0 * cos (st 60) = 1.5 ∧
    |(3.0 * 0.866 : ℝ) - 2.60| < 0.005 ∧ |3.0 * sin (st 60) - 2.60| < 0.005 := by
  have k := koren3
  rw [cos60, sin60]
  refine ⟨by norm_num, ?_, by norm_num, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

/-- Primer 2, korak 2.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-cas
besedilo: »Navpično je to navpični met z $v_{0y}$: $t_v = \dfrac{2{,}60}{9{,}81} \approx 0{,}265$, torej $0{,}265\,\mathrm{s}$ do vrha.« -/
theorem primer2_cas (x y vx vy : ℝ → ℝ) (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (t : ℝ) (h : vy t = 0) :
    t = 3.0 * sin (st 60) / 9.81 ∧ |(2.60 / 9.81 : ℝ) - 0.265| < 0.0005 ∧ |t - 0.265| < 0.0005 := by
  have k := koren3
  have e := ((vrh (by norm_num) H).1 t).1 h
  refine ⟨e, by rw [abs_lt]; norm_num, ?_⟩
  rw [e, sin60]; exact okoli _ _ _ _ (by norm_num) (by linarith [k.1]) (by linarith [k.2])

example := primer2_cas _ _ _ _ (zgled _ _ 9.81) _ (vrh_t (3.0 * sin (st 60)) 9.81 (by norm_num))

/-- Največja višina pri 3,0 m/s in 60°.
pomozno -/
theorem p2_visina {x y vx vy : ℝ → ℝ} (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (h : ℝ) (hh : IsGreatest (Set.range y) h) : |h - 0.34| < 0.005 := by
  have q := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  rw [hh.unique (visina (by norm_num) H).2, sin60, div_pow, q, abs_lt]; norm_num

/-- Primer 2, korak 3: h je največja višina nad roko.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-visina
besedilo: »Višina: $H = \dfrac{2{,}60^2}{2 \cdot 9{,}81} \approx 0{,}34$, torej $0{,}34\,\mathrm{m}$ nad roko.« -/
theorem primer2_visina (x y vx vy : ℝ → ℝ) (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (h : ℝ) (hh : IsGreatest (Set.range y) h) :
    |(2.60 ^ 2 / (2 * 9.81) : ℝ) - 0.34| < 0.005 ∧ |h - 0.34| < 0.005 := ⟨by rw [abs_lt]; norm_num, p2_visina H h hh⟩

example := primer2_visina _ _ _ _ (zgled _ _ 9.81) _ (vrh_z 3.0 (st 60) 9.81 (by norm_num))

/-- Domet pri 3,0 m/s in 60°.
pomozno -/
theorem p2_domet {x y vx vy : ℝ → ℝ} (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (t : ℝ) (ht : 0 < t) (e : y t = 0) :
    x t = 3.0 ^ 2 * sin (st 120) / 9.81 ∧ |x t - 0.79| < 0.005 := by
  have k := koren3
  have d := (domet (by norm_num) H t ht e).2.2
  rw [show 2 * st 60 = st 120 by unfold st; ring] at d
  refine ⟨d, ?_⟩
  rw [d, sin120]; exact okoli _ _ _ _ (by norm_num) (by linarith [k.1]) (by linarith [k.2])

/-- Primer 2, korak 4.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-domet
besedilo: »je $\sin 2\alpha = \sin 120^\circ \approx 0{,}866$: $D = \dfrac{3{,}0^2 \cdot 0{,}866}{9{,}81} \approx 0{,}79$, torej $0{,}79\,\mathrm{m}$.« -/
theorem primer2_domet (x y vx vy : ℝ → ℝ) (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (t : ℝ) (ht : 0 < t) (e : y t = 0) :
    sin (2 * st 60) = sin (st 120) ∧ |sin (st 120) - 0.866| < 0.0005 ∧ x t = 3.0 ^ 2 * sin (st 120) / 9.81 ∧
      |(3.0 ^ 2 * 0.866 / 9.81 : ℝ) - 0.79| < 0.005 ∧ |x t - 0.79| < 0.005 := by
  have k := koren3
  have d := p2_domet H t ht e
  refine ⟨by congr 1; unfold st; ring, ?_, d.1, by rw [abs_lt]; norm_num, d.2⟩
  rw [sin120, abs_lt]; constructor <;> linarith [k.1, k.2]

example := primer2_domet _ _ _ _ (zgled _ _ 9.81) _ (zgled_t 3.0 _ 9.81 (by norm_num) (by norm_num) s60) (zgled_nivo 3.0 _ 9.81 (by norm_num))

/-- Primer 2, korak 5: hitrost v najvišji točki (v_y = 0).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-vrh
besedilo: »V najvišji točki ostane le vodoravna komponenta, $1{,}5\,\mathrm{m/s}$.« -/
theorem primer2_vrh (x y vx vy : ℝ → ℝ) (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (t : ℝ) (h : vy t = 0) :
    vx t = 1.5 ∧ √(vx t ^ 2 + vy t ^ 2) = 1.5 := by
  have e : vx t = 1.5 := by rw [(resitev H t).1, cos60]; norm_num
  exact ⟨e, by rw [e, h, zero_pow two_ne_zero, add_zero, Real.sqrt_sq (by norm_num)]⟩

example := primer2_vrh _ _ _ _ (zgled _ _ 9.81) _ (vrh_t (3.0 * sin (st 60)) 9.81 (by norm_num))

/-- Primer 2, odgovor: višina, domet in hitrost na vrhu.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer2-odgovor
besedilo: »kocka se dvigne $0{,}34\,\mathrm{m}$ nad roko, lonec je $0{,}79\,\mathrm{m}$ stran, na vrhu je hitra $1{,}5\,\mathrm{m/s}$.« -/
theorem primer2_odgovor (x y vx vy : ℝ → ℝ) (H : MetKot 3.0 (st 60) 9.81 x y vx vy) (h t s : ℝ) (hh : IsGreatest (Set.range y) h)
    (ht : 0 < t) (e : y t = 0) (hs : vy s = 0) : |h - 0.34| < 0.005 ∧ |x t - 0.79| < 0.005 ∧ √(vx s ^ 2 + vy s ^ 2) = 1.5 :=
  ⟨p2_visina H h hh, (p2_domet H t ht e).2, (primer2_vrh x y vx vy H s hs).2⟩

example := primer2_odgovor _ _ _ _ (zgled _ _ 9.81) _ _ _ (vrh_z 3.0 (st 60) 9.81 (by norm_num))
  (zgled_t 3.0 _ 9.81 (by norm_num) (by norm_num) s60) (zgled_nivo 3.0 _ 9.81 (by norm_num))
  (vrh_t (3.0 * sin (st 60)) 9.81 (by norm_num))

/-! ## Primer 3 -/

/-- Primer 3, obrazci.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer3-obrazci
besedilo: »$D = \dfrac{v_0^2 \sin 2\alpha}{g}$, od koder $\sin 2\alpha = \dfrac{D g}{v_0^2}$; $t_l = \dfrac{2 v_0 \sin\alpha}{g}$« -/
theorem primer3_obrazci (v a g t D : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (H : MetKot v a g x y vx vy) (ht : 0 < t) (e : y t = 0)
    (hD : x t = D) : D = v ^ 2 * sin (2 * a) / g ∧ sin (2 * a) = D * g / v ^ 2 ∧ t = 2 * v * sin a / g := by
  have d := domet hg H t ht e
  rw [hD] at d
  exact ⟨d.2.2, by rw [d.2.2]; field_simp, d.1⟩

example := primer3_obrazci 1 _ 10 _ _ _ _ _ _ (by norm_num) (by norm_num) (zgled _ _ 10) (zgled_t 1 _ 10 one_pos (by norm_num) s30)
  (zgled_nivo 1 _ 10 (by norm_num)) rfl

/-- pomozno -/
theorem p3_sin {a t : ℝ} {x y vx vy : ℝ → ℝ} (H : MetKot 5.0 a 9.81 x y vx vy) (ht : 0 < t) (e : y t = 0) (hD : x t = 2.0) :
    sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2 := by
  have d := (domet (by norm_num) H t ht e).2.2
  rw [hD, eq_div_iff (by norm_num)] at d
  rw [eq_div_iff (by norm_num)]; linarith

/-- Kot, pri katerem je sin 2α = 0,7848.
pomozno -/
theorem p3_zgled (a : ℝ) (h : sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2) :
    (fun t => 5.0 * cos a * t + 0 * t ^ 2 / 2) (2 * 5.0 * sin a / 9.81) = 2.0 := by
  rw [sin_two_mul, eq_div_iff (by norm_num)] at h
  simp only []; rw [zero_mul, zero_div, add_zero, mul_div_assoc', div_eq_iff (by norm_num)]; linarith

/-- Nizki kot obstaja.
pomozno -/
theorem p3_kot : ∃ a, 0 < a ∧ a < π / 4 ∧ sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2 := by
  refine ⟨arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2, ?_, ?_, ?_⟩
  · have := arcsin_pos.2 (show (0 : ℝ) < 2.0 * 9.81 / 5.0 ^ 2 by norm_num); linarith
  · have := arcsin_lt_pi_div_two.2 (show (2.0 * 9.81 / 5.0 ^ 2 : ℝ) < 1 by norm_num); linarith
  · rw [mul_div_cancel₀ _ (two_ne_zero' ℝ), sin_arcsin (by norm_num) (by norm_num)]

/-- Meje za cos in sin majhnega kota d.
pomozno -/
theorem majhen (d lo hi : ℝ) (h0 : 0 < lo) (h1 : lo < d) (h2 : d < hi) (h3 : hi ≤ 1) :
    1 - hi ^ 2 / 2 - hi ^ 4 * (5 / 96) ≤ cos d ∧ cos d ≤ 1 - lo ^ 2 / 2 + hi ^ 4 * (5 / 96) ∧
      lo - hi ^ 3 / 6 ≤ sin d ∧ sin d ≤ hi - lo ^ 3 / 6 + hi ^ 5 / 100 := by
  have hd : 0 < d := h0.trans h1
  have ha : |d| = d := abs_of_pos hd
  have b1 := abs_le.1 (cos_bound (x := d) (by rw [ha]; linarith))
  have b2 := abs_le.1 (sin_bound (x := d) (by rw [ha]; linarith))
  have b3 := sin_gt_sub_cube hd
  rw [ha] at b1 b2
  have q1 : lo ^ 2 ≤ d ^ 2 := by gcongr
  have q2 : d ^ 2 ≤ hi ^ 2 := by gcongr
  have q3 : lo ^ 3 ≤ d ^ 3 := by gcongr
  have q4 : d ^ 3 ≤ hi ^ 3 := by gcongr
  have q5 : d ^ 4 ≤ hi ^ 4 := by gcongr
  have q6 : d ^ 5 ≤ hi ^ 5 := by gcongr
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [b1.1, b1.2, b2.1, b2.2]

/-- Meje za sin 51,7° in sin 51,9°.
pomozno -/
theorem sin517 : sin (st 51.7) < 0.7848 ∧ 0.7848 < sin (st 51.75) := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have k := koren2
  obtain ⟨d, hd⟩ : ∃ d, d = 67 / 10 * π / 180 := ⟨_, rfl⟩
  obtain ⟨d', hd'⟩ : ∃ d, d = 27 / 4 * π / 180 := ⟨_, rfl⟩
  have m1 := majhen d 0.116937 0.116938 (by norm_num) (by linarith) (by linarith) (by norm_num)
  have m2 := majhen d' 0.117809 0.117811 (by norm_num) (by linarith) (by linarith) (by norm_num)
  norm_num at m1 m2
  rw [show st 51.7 = st 45 + d by rw [hd]; unfold st; norm_num; ring, show st 51.75 = st 45 + d' by rw [hd']; unfold st; norm_num; ring, sin_add, sin_add, sin45, cos45]
  have e : ∀ c s : ℝ, √2 / 2 * c + √2 / 2 * s = √2 / 2 * (c + s) := fun c s => by ring
  rw [e, e]
  constructor
  · have : cos d + sin d ≤ 1.10985 := by linarith [m1.2.1, m1.2.2.2]
    nlinarith [k.2]
  · have : 1.1105 ≤ cos d' + sin d' := by linarith [m2.1, m2.2.2.1]
    nlinarith [k.1]

/-- Nizki kot je med 25,85° in 25,875°.
pomozno -/
theorem p3_meje {a : ℝ} (h0 : 0 < a) (h1 : a < π / 4) (h : sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2) : st 25.85 < a ∧ a < st 25.875 := by
  have k := sin517
  have hp := pi_pos
  have e : sin (2 * a) = 0.7848 := by rw [h]; norm_num
  have m := strictMonoOn_sin.lt_iff_lt (a := st 51.7) (b := 2 * a) ⟨by unfold st; linarith, by unfold st; linarith⟩ ⟨by linarith, by linarith⟩
  have m' := strictMonoOn_sin.lt_iff_lt (a := 2 * a) (b := st 51.75) ⟨by linarith, by linarith⟩ ⟨by unfold st; linarith, by unfold st; linarith⟩
  have r1 := m.1 (by rw [e]; exact k.1)
  have r2 := m'.1 (by rw [e]; exact k.2)
  unfold st at *; constructor <;> linarith

/-- Rešitvi sin 2α = 0,7848 med 0 in 90°.
pomozno -/
theorem p3_dve {a b : ℝ} (ha0 : 0 < a) (ha1 : a < π / 4) (ha : sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2) (h0 : 0 < b) (h1 : b < π / 2) :
    sin (2 * b) = 2.0 * 9.81 / 5.0 ^ 2 ↔ b = a ∨ b = st 90 - a := by
  have hp := pi_pos
  have e90 : st 90 = π / 2 := by unfold st; ring
  rw [e90]
  constructor
  · intro h
    have e : sin (2 * b) = sin (2 * a) := by rw [h, ha]
    rcases le_total b (π / 4) with hb | hb
    · left
      have := strictMonoOn_sin.injOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ e
      linarith
    · right
      rw [← sin_pi_sub (2 * b)] at e
      have := strictMonoOn_sin.injOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ e
      linarith
  · rintro (rfl | rfl)
    · exact ha
    · rw [show 2 * (π / 2 - a) = π - 2 * a by ring, sin_pi_sub, ha]

/-- sin in cos nizkega kota.
pomozno -/
theorem p3_sc {a : ℝ} (h0 : 0 < a) (h1 : a < π / 4) (h : sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2) :
    0.4358 < sin a ∧ sin a < 0.43605 ∧ 0.8998 < cos a ∧ cos a < 0.90005 := by
  have hp := pi_pos
  have hs : 0 < sin a := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc : 0 < cos a := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hlt : sin a < cos a := by
    rw [← cos_pi_div_two_sub]
    exact cos_lt_cos_of_nonneg_of_le_pi_div_two h0.le (by linarith) (by linarith)
  have hq := sin_sq_add_cos_sq a
  rw [sin_two_mul] at h
  generalize sin a = s at *
  generalize cos a = c at *
  have e : s * c = 0.3924 := by norm_num at h; linarith
  have e2 : (c + s) ^ 2 = 1.7848 := by nlinarith
  have e3 : (c - s) ^ 2 = 0.2152 := by nlinarith
  have u1 : 1.3359 < c + s := by by_contra hh; nlinarith
  have u2 : c + s < 1.33597 := by by_contra hh; nlinarith
  have w1 : 0.46389 < c - s := by by_contra hh; nlinarith
  have w2 : c - s < 0.464 := by by_contra hh; nlinarith
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Primer 3, korak 1: met s 5,0 m/s, ki pristane 2,0 m stran na višini roke.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer3-sinus
besedilo: »Tokrat je neznanka kot, zato formulo za domet obrnemo: $\sin 2\alpha = \dfrac{2{,}0 \cdot 9{,}81}{5{,}0^2} \approx 0{,}785$.« -/
theorem primer3_sinus (a t : ℝ) (x y vx vy : ℝ → ℝ) (H : MetKot 5.0 a 9.81 x y vx vy) (ht : 0 < t) (e : y t = 0) (hD : x t = 2.0) :
    sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2 ∧ |sin (2 * a) - 0.785| < 0.0005 := by
  have k := p3_sin H ht e hD
  exact ⟨k, by rw [k, abs_lt]; norm_num⟩

/-- pomozno -/
theorem p3_obstaja : ∃ (a t : ℝ) (x y vx vy : ℝ → ℝ), 0 < a ∧ a < π / 4 ∧ MetKot 5.0 a 9.81 x y vx vy ∧ 0 < t ∧ y t = 0 ∧ x t = 2.0 := by
  obtain ⟨a, h0, h1, h⟩ := p3_kot
  have hs : 0 < sin a := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  exact ⟨a, _, _, _, _, _, h0, h1, zgled _ _ 9.81, zgled_t 5.0 a 9.81 (by norm_num) (by norm_num) hs, zgled_nivo 5.0 a 9.81 (by norm_num), p3_zgled a h⟩

example : True := by
  obtain ⟨a, t, x, y, vx, vy, -, -, H, ht, e, hD⟩ := p3_obstaja
  have := primer3_sinus a t x y vx vy H ht e hD
  trivial

/-- Primer 3, korak 2: ker je 0,785 < 1, kot obstaja; nizki kot (α₁ < 45°) je na desetinko stopinje 25,9°, dvojni 51,7°.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer3-nizki
besedilo: »Ker je $0{,}785 < 1$, je met mogoč. Računalo (nastavljeno na stopinje) da $2\alpha_1 \approx 51{,}7^\circ$, torej $\alpha_1 \approx 25{,}9^\circ$.« -/
theorem primer3_nizki : (2.0 * 9.81 / 5.0 ^ 2 : ℝ) < 1 ∧ (∃ a, 0 < a ∧ a < π / 4 ∧ sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2) ∧
    ∀ a, 0 < a → a < π / 4 → sin (2 * a) = 2.0 * 9.81 / 5.0 ^ 2 → |2 * a - st 51.7| < st 0.05 ∧ |a - st 25.9| ≤ st 0.05 := by
  refine ⟨by norm_num, p3_kot, fun a h0 h1 h => ?_⟩
  have m := p3_meje h0 h1 h
  have hp := pi_pos
  unfold st at *
  rw [abs_lt, abs_le]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [m.1, m.2]

/-- pomozno -/
theorem p3_arcsin : 0 < arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2 ∧ arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2 < π / 4 ∧
    sin (2 * (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2)) = 2.0 * 9.81 / 5.0 ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · have := arcsin_pos.2 (show (0 : ℝ) < 2.0 * 9.81 / 5.0 ^ 2 by norm_num); linarith
  · have := arcsin_lt_pi_div_two.2 (show (2.0 * 9.81 / 5.0 ^ 2 : ℝ) < 1 by norm_num); linarith
  · rw [mul_div_cancel₀ _ (two_ne_zero' ℝ), sin_arcsin (by norm_num) (by norm_num)]

example := primer3_nizki.2.2 (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) p3_arcsin.1 p3_arcsin.2.1 p3_arcsin.2.2

/-- pomozno -/
theorem kot259 : 0.4365 < sin (st 25.9) ∧ sin (st 25.9) < 0.4371 ∧ 0.89951 < cos (st 25.9) ∧ cos (st 25.9) < 0.8998 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have k := koren3
  obtain ⟨d, hd⟩ : ∃ d, d = 41 / 10 * π / 180 := ⟨_, rfl⟩
  have m := majhen d 0.071558 0.071559 (by norm_num) (by linarith) (by linarith) (by norm_num)
  norm_num at m
  rw [show st 25.9 = st 30 - d by rw [hd]; unfold st; norm_num; ring, sin_sub, cos_sub, sin30, cos30]
  generalize cos d = c at *
  generalize sin d = s at *
  obtain ⟨m1, m2, m3, m4⟩ := m
  have c1 : 0.99743 < c := by linarith
  have c2 : c < 0.997443 := by linarith
  have s1 : 0.07149 < s := by linarith
  have s2 : s < 0.0715 := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [k.1, k.2]

/-- Meje za sin 25,85°.
pomozno -/
theorem kot2585 : 0.4359 < sin (st 25.85) ∧ sin (st 25.85) < 0.4361 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have k := koren3
  obtain ⟨d, hd⟩ : ∃ d, d = 83 / 20 * π / 180 := ⟨_, rfl⟩
  have m := majhen d 0.07243 0.072432 (by norm_num) (by linarith) (by linarith) (by norm_num)
  norm_num at m
  rw [show st 25.85 = st 30 - d by rw [hd]; unfold st; norm_num; ring, sin_sub, sin30, cos30]
  generalize cos d = c at *
  generalize sin d = s at *
  obtain ⟨m1, m2, m3, m4⟩ := m
  have c1 : 0.99736 < c := by linarith
  have c2 : c < 0.99739 := by linarith
  have s1 : 0.07235 < s := by linarith
  have s2 : s < 0.07238 := by linarith
  constructor <;> nlinarith [k.1, k.2]

/-- Primer 3, korak 3: sin 25,85° na tisočinko; račun z zaokroženim sinusom in natančni čas nizkega meta sta oba 0,444 s na tisočinko.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer3-cas
besedilo: »Čas leta računamo z nezaokroženim kotom: $\sin 25{,}85^\circ \approx 0{,}436$, zato $t_1 = \dfrac{2 \cdot 5{,}0 \cdot 0{,}436}{9{,}81} \approx 0{,}444$, torej $0{,}444\,\mathrm{s}$.« -/
theorem primer3_cas : |sin (st 25.85) - 0.436| < 0.0005 ∧ |(2 * 5.0 * 0.436 / 9.81 : ℝ) - 0.444| < 0.0005 ∧
    ∀ (a t : ℝ) (x y vx vy : ℝ → ℝ), 0 < a → a < π / 4 → MetKot 5.0 a 9.81 x y vx vy → 0 < t → y t = 0 → x t = 2.0 →
      t = 2 * 5.0 * sin a / 9.81 ∧ |t - 0.444| < 0.0005 := by
  have k := kot2585
  refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by rw [abs_lt]; norm_num, fun a t x y vx vy h0 h1 H ht e hD => ?_⟩
  have m := p3_sc h0 h1 (p3_sin H ht e hD)
  have d := (domet (by norm_num) H t ht e).1
  refine ⟨d, ?_⟩
  rw [d]; exact okoli _ _ _ _ (by norm_num) (by linarith [m.1]) (by linarith [m.2.1])

example := primer3_cas.2.2 (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) (2 * 5.0 * sin (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) / 9.81) _ _ _ _ p3_arcsin.1 p3_arcsin.2.1
  (zgled _ _ 9.81) (zgled_t 5.0 _ 9.81 (by norm_num) (by norm_num) (sin_pos_of_pos_of_lt_pi p3_arcsin.1 (by linarith [p3_arcsin.2.1, pi_pos])))
  (zgled_nivo 5.0 _ 9.81 (by norm_num)) (p3_zgled _ p3_arcsin.2.2)

/-- Primer 3, drugi kot: b je druga rešitev (45° < b < 90°) za isti cilj; kota se seštejeta v 90°, visoki met traja približno dvakrat dlje in
se dvigne dober meter.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#primer3-visoki
besedilo: »$2\alpha_2 = 180^\circ - 51{,}7^\circ = 128{,}3^\circ$, torej $\alpha_2 \approx 64{,}1^\circ$; kota se res seštejeta v $90^\circ$. Ker je $\sin 64{,}1^\circ \approx 0{,}900$, je $t_2 = \dfrac{2 \cdot 5{,}0 \cdot 0{,}900}{9{,}81} \approx 0{,}917$, torej $0{,}917\,\mathrm{s}$, dvakrat dlje. Visok met bi se dvignil za $H = \dfrac{5{,}0^2 \cdot 0{,}900^2}{2 \cdot 9{,}81} \approx 1{,}03$, torej dober meter« -/
theorem primer3_visoki : (180 - 51.7 : ℝ) = 128.3 ∧ |sin (st 64.1) - 0.900| < 0.0005 ∧ |(2 * 5.0 * 0.900 / 9.81 : ℝ) - 0.917| < 0.0005 ∧
    |(5.0 ^ 2 * 0.900 ^ 2 / (2 * 9.81) : ℝ) - 1.03| < 0.005 ∧
    ∀ (a b t s h : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ), 0 < a → a < π / 4 → π / 4 < b → b < π / 2 → MetKot 5.0 a 9.81 x y vx vy →
      MetKot 5.0 b 9.81 x' y' vx' vy' → 0 < t → y t = 0 → x t = 2.0 → 0 < s → y' s = 0 → x' s = 2.0 → IsGreatest (Set.range y') h →
      a + b = st 90 ∧ |2 * b - st 128.3| < st 0.05 ∧ |b - st 64.1| ≤ st 0.05 ∧ |s - 0.917| < 0.0005 ∧ |s / t - 2| < 0.1 ∧ |h - 1.03| < 0.005 := by
  have k := kot259
  have hp := pi_pos
  refine ⟨by norm_num, ?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  · rw [show st 64.1 = π / 2 - st 25.9 by unfold st; ring, sin_pi_div_two_sub, abs_lt]; constructor <;> linarith [k.2.2.1, k.2.2.2]
  · intro a b t s h x y vx vy x' y' vx' vy' h0 h1 h2 h3 H H' ht e hD hs e' hD' hh
    have k1 := p3_sin H ht e hD
    have k2 := p3_sin H' hs e' hD'
    have hb : b = st 90 - a := by
      rcases (p3_dve h0 h1 k1 (by linarith) h3).1 k2 with r | r
      · linarith
      · exact r
    have m := p3_sc h0 h1 k1
    have mm := p3_meje h0 h1 k1
    have sb : sin b = cos a := by rw [hb, show st 90 - a = π / 2 - a by unfold st; ring, sin_pi_div_two_sub]
    have d := (domet (by norm_num) H t ht e).1
    have d' := (domet (by norm_num) H' s hs e').1
    rw [sb] at d'
    refine ⟨by rw [hb]; ring, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hb]; unfold st at *; rw [abs_lt]; constructor <;> linarith [mm.1, mm.2]
    · rw [hb]; unfold st at *; rw [abs_le]; constructor <;> linarith [mm.1, mm.2]
    · rw [d']; exact okoli _ _ _ _ (by norm_num) (by linarith [m.2.2.1]) (by linarith [m.2.2.2])
    · have t1 : 0.4442 < t := by rw [d, lt_div_iff₀ (by norm_num)]; linarith [m.1]
      have t2 : t < 0.4447 := by rw [d, div_lt_iff₀ (by norm_num)]; linarith [m.2.1]
      have s1 : 0.9172 < s := by rw [d', lt_div_iff₀ (by norm_num)]; linarith [m.2.2.1]
      have s2 : s < 0.9176 := by rw [d', div_lt_iff₀ (by norm_num)]; linarith [m.2.2.2]
      rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ ht, div_lt_iff₀ ht]
      constructor <;> linarith
    · rw [hh.unique (visina (by norm_num) H').2, sb]
      have q1 : 0.8998 ^ 2 < cos a ^ 2 := by gcongr; exact m.2.2.1
      have q2 : cos a ^ 2 < 0.90005 ^ 2 := by
        have : 0 < cos a := by linarith [m.2.2.1]
        gcongr; exact m.2.2.2
      norm_num at q1 q2
      exact okoli _ _ _ _ (by norm_num) (by linarith) (by linarith)

/-- pomozno -/
theorem p3_drugi : π / 4 < π / 2 - arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2 ∧ π / 2 - arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2 < π / 2 ∧
    sin (2 * (π / 2 - arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2)) = 2.0 * 9.81 / 5.0 ^ 2 :=
  ⟨by linarith [p3_arcsin.2.1], by linarith [p3_arcsin.1], by
    rw [show ∀ q : ℝ, 2 * (π / 2 - q) = π - 2 * q from fun q => by ring, sin_pi_sub, p3_arcsin.2.2]⟩

example := primer3_visoki.2.2.2.2 (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) (π / 2 - arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2)
  (2 * 5.0 * sin (arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) / 9.81) (2 * 5.0 * sin (π / 2 - arcsin (2.0 * 9.81 / 5.0 ^ 2) / 2) / 9.81) _ _ _ _ _ _ _ _ _
  p3_arcsin.1 p3_arcsin.2.1 p3_drugi.1 p3_drugi.2.1 (zgled _ _ 9.81) (zgled _ _ 9.81)
  (zgled_t 5.0 _ 9.81 (by norm_num) (by norm_num) (sin_pos_of_pos_of_lt_pi p3_arcsin.1 (by linarith [p3_arcsin.2.1, pi_pos])))
  (zgled_nivo 5.0 _ 9.81 (by norm_num)) (p3_zgled _ p3_arcsin.2.2)
  (zgled_t 5.0 _ 9.81 (by norm_num) (by norm_num) (sin_pos_of_pos_of_lt_pi (by linarith [p3_drugi.1, pi_pos]) (by linarith [p3_drugi.2.1, pi_pos])))
  (zgled_nivo 5.0 _ 9.81 (by norm_num)) (p3_zgled _ p3_drugi.2.2) (vrh_z 5.0 _ 9.81 (by norm_num))

/-! ## Pogoste napake -/

/-- Pogosta napaka 1: v vrhu je v_y = 0, hitrost v₀ cos α pa ni 0 (cos α > 0).
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#napaka-vrh
besedilo: »Pri poševnem je nič samo navpična komponenta; telo se še giblje z $v_0 \cos\alpha$.« -/
theorem napaka_vrh (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (hc : 0 < cos a) (h : MetKot v a g x y vx vy) :
    vy (v * sin a / g) = 0 ∧ vx (v * sin a / g) = v * cos a ∧ v * cos a ≠ 0 :=
  ⟨(hitrost_vrh hv hg hc h).1, (hitrost_vrh hv hg hc h).2.1 _, (hitrost_vrh hv hg hc h).2.2.2.1.ne'⟩

example := napaka_vrh 1 0 10 _ _ _ _ (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)

/-- Pogosta napaka 2: vodoravna hitrost je ves čas začetna, navpična pa se v času t spremeni za −g t.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#napaka-pojema
besedilo: »vodoravno ne deluje nobena sila (brez zračnega upora), zato $v_{0x}$ ostane enaka. Teža spreminja le navpično komponento.« -/
theorem napaka_pojema (u w g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met u w g x y vx vy) (t : ℝ) : vx t = u ∧ vy t - vy 0 = -(g * t) := by
  refine ⟨(resitev h t).1, ?_⟩
  rw [(resitev h t).2.1, (resitev h 0).2.1]; ring

example := napaka_pojema 1 2 10 _ _ _ _ (zgled 1 2 10) 3

/-- Pogosta napaka 3: pri pristanku na višini meta velja obrazec za D; pri metu z višine h > 0 na tla je pot x večja, čas pa je rešitev
h + v₀ sin α t − g t²/2 = 0.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#napaka-domet
besedilo: »$D = \dfrac{v_0^2 \sin 2\alpha}{g}$ velja samo, kadar telo pristane na višini meta. Pri metu s pulta na tla moraš najprej iz navpične enačbe izračunati čas leta.« -/
theorem napaka_domet (v a g h t s : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (hh : 0 < h) (hc : 0 < cos a)
    (H : MetKot v a g x y vx vy) (ht : 0 < t) (e : y t = 0) (hs' : 0 < s) (e' : h + y s = 0) :
    x t = v ^ 2 * sin (2 * a) / g ∧ x s ≠ v ^ 2 * sin (2 * a) / g ∧ s = (v * sin a + √((v * sin a) ^ 2 + 2 * g * h)) / g := by
  refine ⟨(domet hg H t ht e).2.2, ?_, (pristanek hg hh H s hs').1 e'⟩
  have := dlje (by positivity) hg hh H hs' e'
  rw [sin_two_mul]
  refine ne_of_gt ?_
  convert this using 1; ring

example := napaka_domet 1 (st 30) 10 1 _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by rw [cos30]; positivity) (zgled _ _ 10)
  (zgled_t 1 _ 10 one_pos (by norm_num) s30) (zgled_nivo 1 _ 10 (by norm_num))
  (pad_t (1 * cos (st 30)) (1 * sin (st 30)) 10 1 (by norm_num) (by norm_num))
  (pad_y (1 * cos (st 30)) (1 * sin (st 30)) 10 1 (by norm_num) (by norm_num))

/-- Pogosta napaka 4: sin(30 rad) na stotinko −0,99; sin 30° = 0,5.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#napaka-radiani
besedilo: »$\sin 30$ v radianih je $-0{,}99$, ne $0{,}5$.« -/
theorem napaka_radiani : |sin 30 - (-0.99)| < 0.005 ∧ sin (st 30) = 0.5 ∧ sin 30 ≠ sin (st 30) := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  have e : sin 30 = -cos (30 - 19 * (π / 2)) := by
    rw [show (30 : ℝ) - 19 * (π / 2) = 30 - π / 2 - ((-1 + 5 : ℤ) : ℝ) * (2 * π) - π by push_cast; ring, cos_sub_pi,
      cos_sub_int_mul_two_pi, cos_sub_pi_div_two, neg_neg]
  have m := majhen (30 - 19 * (π / 2)) 0.1548 0.1558 (by norm_num) (by linarith) (by linarith) (by norm_num)
  norm_num at m
  have a : |sin 30 - (-0.99)| < 0.005 := by rw [e, abs_lt]; constructor <;> linarith [m.1, m.2.1]
  refine ⟨a, by rw [sin30]; norm_num, ?_⟩
  rw [sin30]; rw [abs_lt] at a; intro h; linarith [a.2]

/-- Pogosta napaka 5: domet in največja višina sta sorazmerna z v₀²; dvakratna hitrost pri istem kotu da štirikratni domet in višino.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#napaka-dvakrat
besedilo: »Domet in višina sta sorazmerna s kvadratom hitrosti. Dvakrat večja hitrost pri istem kotu da štirikrat večji domet in štirikrat večjo višino.« -/
theorem napaka_dvakrat (v a g t s H H' : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy)
    (h' : MetKot (2 * v) a g x' y' vx' vy') (ht : 0 < t) (hs : 0 < s) (e : y t = 0) (e' : y' s = 0) (hH : IsGreatest (Set.range y) H)
    (hH' : IsGreatest (Set.range y') H') : x t = sin (2 * a) / g * v ^ 2 ∧ H = sin a ^ 2 / (2 * g) * v ^ 2 ∧ x' s = 4 * x t ∧ H' = 4 * H := by
  have a1 := (domet hg h t ht e).2.2
  have a2 := (domet hg h' s hs e').2.2
  have b1 := hH.unique (visina hg h).2
  have b2 := hH'.unique (visina hg h').2
  refine ⟨by rw [a1]; ring, by rw [b1]; ring, by rw [a1, a2]; ring, by rw [b1, b2]; ring⟩

example := napaka_dvakrat 1 (st 30) 10 _ _ _ _ _ _ _ _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled _ _ 10) (zgled_t 1 _ 10 one_pos (by norm_num) s30)
  (zgled_t (2 * 1) _ 10 (by norm_num) (by norm_num) s30) (zgled_nivo 1 _ 10 (by norm_num)) (zgled_nivo (2 * 1) _ 10 (by norm_num))
  (vrh_z 1 _ 10 (by norm_num)) (vrh_z (2 * 1) _ 10 (by norm_num))

/-! ## Povzetek -/

/-- Povzetek 2: komponenti ob času t.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#povzetek-komponenti
besedilo: »Komponenti: $v_{0x} = v_0 \cos\alpha$ (ves čas stalna), $v_{0y} = v_0 \sin\alpha$ (spreminja se kot pri navpičnem metu).« -/
theorem povzetek_komponenti (v a g : ℝ) (x y vx vy : ℝ → ℝ) (h : MetKot v a g x y vx vy) : vx 0 = v * cos a ∧ vy 0 = v * sin a ∧
    ∀ t, vx t = v * cos a ∧ vy t = v * sin a - g * t := ⟨h.u0, h.w0, fun t => ⟨(resitev h t).1, (resitev h t).2.1⟩⟩

example := povzetek_komponenti 1 1 10 _ _ _ _ (zgled _ _ 10)

/-- Povzetek 3: najvišja točka.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#povzetek-vrh
besedilo: »Najvišja točka: navpična hitrost je nič, $t_v = \dfrac{v_0 \sin\alpha}{g}$, $H = \dfrac{v_0^2 \sin^2\alpha}{2g}$; hitrost tam je $v_0 \cos\alpha$.« -/
theorem povzetek_vrh (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (hc : 0 < cos a) (h : MetKot v a g x y vx vy) :
    (∀ t, vy t = 0 ↔ t = v * sin a / g) ∧ IsGreatest (Set.range y) (v ^ 2 * sin a ^ 2 / (2 * g)) ∧
      √(vx (v * sin a / g) ^ 2 + vy (v * sin a / g) ^ 2) = v * cos a :=
  ⟨(vrh hg h).1, (visina hg h).2, (hitrost_vrh hv hg hc h).2.2.1⟩

example := povzetek_vrh 1 0 10 _ _ _ _ (by norm_num) (by norm_num) (by simp) (zgled _ _ 10)

/-- Povzetek 4: pristanek na višini meta.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#povzetek-domet
besedilo: »Pristanek na višini meta: $t_l = 2 t_v$, $D = \dfrac{v_0^2 \sin 2\alpha}{g}$; največji domet pri $45^\circ$, kota z vsoto $90^\circ$ dasta enak domet.« -/
theorem povzetek_domet (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v) (hg : 0 < g) (h0 : 0 ≤ a) (h1 : a ≤ π / 2) (h : MetKot v a g x y vx vy)
    (ht : 0 < t) (e : y t = 0) : t = 2 * (v * sin a / g) ∧ x t = v ^ 2 * sin (2 * a) / g ∧
      v ^ 2 * sin (2 * a) / g ≤ v ^ 2 * sin (2 * st 45) / g ∧
      ∀ b, a + b = st 90 → v ^ 2 * sin (2 * a) / g = v ^ 2 * sin (2 * b) / g := by
  have d := domet hg h t ht e
  refine ⟨by rw [d.1]; ring, d.2.2, ?_, fun b hb => by rw [dopolnilna a b hb]⟩
  rw [show 2 * st 45 = π / 2 by unfold st; ring, sin_pi_div_two, mul_one]
  exact (najvec45 hv hg h0 h1).1

example := (povzetek_domet 1 (st 30) 10 _ _ _ _ _ (by norm_num) (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos]) (zgled _ _ 10)
  (zgled_t 1 _ 10 one_pos (by norm_num) s30) (zgled_nivo 1 _ 10 (by norm_num))).2.2.2 (st 60) (by unfold st; ring)

/-- Povzetek 5: pristanek za h nižje: čas iz h + v₀y t − g t²/2 = 0, nato x = v₀x t.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#povzetek-drugje
besedilo: »Pristanek drugje: čas iz navpične enačbe, nato $x = v_{0x} t$.« -/
theorem povzetek_drugje (u w g h t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (hh : 0 < h) (H : Met u w g x y vx vy) (ht : 0 < t) :
    (h + y t = 0 ↔ h + (w * t - g * t ^ 2 / 2) = 0) ∧ (h + y t = 0 ↔ t = (w + √(w ^ 2 + 2 * g * h)) / g) ∧ x t = u * t :=
  ⟨by rw [(resitev H t).2.2.2], pristanek hg hh H t ht, (resitev H t).2.2.1⟩

example := povzetek_drugje 1 2 10 1 1 _ _ _ _ (by norm_num) (by norm_num) (zgled 1 2 10) (by norm_num)

/-- Povzetek 6: tir.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#povzetek-tir
besedilo: »Tir je parabola $y = x \tan\alpha - \dfrac{g x^2}{2 v_0^2 \cos^2\alpha}$.« -/
theorem povzetek_tir (v a g : ℝ) (x y vx vy : ℝ → ℝ) (hv : v ≠ 0) (hc : cos a ≠ 0) (h : MetKot v a g x y vx vy) (t : ℝ) :
    y t = x t * tan a - g * x t ^ 2 / (2 * v ^ 2 * cos a ^ 2) := (tir hv hc h t).2

example := povzetek_tir 1 0 10 _ _ _ _ (by norm_num) (by simp) (zgled _ _ 10) 1

/-! ## Drugače: Na sliki -/

/-- Na sliki: met s 4,0 m/s pod 45°: vsako desetinko sekunde premik 0,28 m vodoravno; navpični premiki (na stotinko) 0,23, 0,14, 0,04, −0,06, −0,16;
vsak je za natanko g·0,1² ≈ 0,1 m manjši od prejšnjega.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#bliskavica
besedilo: »vsakih $0{,}1\,\mathrm{s}$ se premaknejo za enakih $0{,}28\,\mathrm{m}$. To je enakomerno gibanje. Nato poglej višine: v zaporednih presledkih se kroglica dvigne za $0{,}23$; $0{,}14$; $0{,}04\,\mathrm{m}$, nato spusti za $0{,}06$ in $0{,}16\,\mathrm{m}$. Če spust šteješ kot negativen premik ($-0{,}06$ in $-0{,}16$), je vsak premik za približno $0{,}1\,\mathrm{m}$ manjši od prejšnjega« -/
theorem bliskavica (x y vx vy : ℝ → ℝ) (H : MetKot 4.0 (st 45) 9.81 x y vx vy) :
    (∀ t, |x (t + 0.1) - x t - 0.28| < 0.005) ∧ |y 0.1 - y 0 - 0.23| < 0.005 ∧ |y 0.2 - y 0.1 - 0.14| < 0.005 ∧
      |y 0.3 - y 0.2 - 0.04| < 0.005 ∧ |y 0.4 - y 0.3 - -0.06| < 0.005 ∧ |y 0.5 - y 0.4 - -0.16| < 0.005 ∧
      (∀ t, (y (t + 0.1) - y t) - (y (t + 0.2) - y (t + 0.1)) = 9.81 * 0.1 ^ 2) ∧ |(9.81 * 0.1 ^ 2 : ℝ) - 0.1| < 0.05 := by
  have k := koren2
  have e1 : ∀ t, x t = 4.0 * (√2 / 2) * t := fun t => by rw [(resitev H t).2.2.1, cos45]
  have e2 : ∀ t, y t = 4.0 * (√2 / 2) * t - 9.81 * t ^ 2 / 2 := fun t => by rw [(resitev H t).2.2.2, sin45]
  simp only [e1, e2]
  refine ⟨fun t => ?_, ?_, ?_, ?_, ?_, ?_, fun t => by
    rw [show (4.0 : ℝ) = 4 by norm_num, show (0.1 : ℝ) = 1 / 10 by norm_num, show (0.2 : ℝ) = 1 / 5 by norm_num, show (9.81 : ℝ) = 981 / 100 by norm_num]; ring,
    by rw [abs_lt]; norm_num⟩
  · rw [show 4.0 * (√2 / 2) * (t + 0.1) - 4.0 * (√2 / 2) * t = 1 / 5 * √2 by
      rw [show (4.0 : ℝ) = 4 by norm_num, show (0.1 : ℝ) = 1 / 10 by norm_num]; ring, abs_lt]
    constructor <;> linarith [k.1, k.2]
  all_goals rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := bliskavica _ _ _ _ (zgled _ _ 9.81)

/-! ## Preveri se -/

/-- Kviz o trditvah: v najvišji točki je nič le navpična komponenta.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-vrh
besedilo: »Nič je le navpična komponenta. Vodoravna, $v_0 \cos\alpha$, ostane.« -/
theorem kviz_vrh (v a g t : ℝ) (x y vx vy : ℝ → ℝ) (h : MetKot v a g x y vx vy) (ht : vy t = 0) : vy t = 0 ∧ vx t = v * cos a :=
  ⟨ht, (resitev h t).1⟩

example := kviz_vrh 1 0 10 0 _ _ _ _ (zgled _ _ 10) (by simp)

/-- Oliva: iz največje višine 0,45 m sledi čas do vrha √(2H/g).
pomozno -/
theorem oliva {u w T : ℝ} {x y vx vy : ℝ → ℝ} (hw : 0 < w) (h : Met u w 9.81 x y vx vy) (hH : IsGreatest (Set.range y) 0.45) (hT : vy T = 0) :
    T = √(2 * 0.45 / 9.81) ∧ 0.3028 < T ∧ T < 0.3029 := by
  have e1 := hH.unique (vrh (by norm_num) h).2.2
  have e2 := ((vrh (by norm_num) h).1 T).1 hT
  have e : T = √(2 * 0.45 / 9.81) := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by rw [e2]; positivity), e1, e2]; field_simp
  have k := kor (2 * 0.45 / 9.81) 0.3028 0.3029 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at k
  exact ⟨e, k⟩

/-- pomozno -/
theorem oliva_zgled : 0 < √(2 * 9.81 * 0.45) ∧ IsGreatest (Set.range fun t => √(2 * 9.81 * 0.45) * t + -9.81 * t ^ 2 / 2) 0.45 := by
  refine ⟨by positivity, ?_⟩
  have := (vrh (by norm_num) (zgled 1 (√(2 * 9.81 * 0.45)) 9.81)).2.2
  rw [Real.sq_sqrt (by norm_num), show (2 * 9.81 * 0.45 / (2 * 9.81) : ℝ) = 0.45 by norm_num] at this
  exact this

/-- Vprašanje o olivi: 0,30 s je čas T do vrha; pot navzdol traja enako, ves let 2T.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-oliva-pol
besedilo: »To je le čas do vrha. Pot navzdol traja enako dolgo, zato čas podvoji.« -/
theorem kviz_oliva_pol (u w T t : ℝ) (x y vx vy : ℝ → ℝ) (hw : 0 < w) (h : Met u w 9.81 x y vx vy) (hH : IsGreatest (Set.range y) 0.45)
    (hT : vy T = 0) (ht : 0 < t) (e : y t = 0) : |T - 0.30| < 0.005 ∧ t - T = T ∧ t = 2 * T := by
  have k := oliva hw h hH hT
  have e2 := ((vrh (by norm_num) h).1 T).1 hT
  have e3 := (nivo (by norm_num) h t ht).1 e
  refine ⟨by rw [abs_lt]; constructor <;> linarith [k.2.1, k.2.2], ?_, ?_⟩ <;> rw [e3, e2] <;> ring

example := kviz_oliva_pol 1 _ _ _ _ _ _ _ oliva_zgled.1 (zgled 1 _ 9.81) oliva_zgled.2 (((vrh (by norm_num) (zgled 1 _ 9.81)).1 _).2 rfl)
  (div_pos (mul_pos two_pos oliva_zgled.1) (by norm_num)) ((nivo (by norm_num) (zgled 1 _ 9.81) _ (div_pos (mul_pos two_pos oliva_zgled.1) (by norm_num))).2 rfl)

/-- Vprašanje o olivi: 0,09 je 2H/g brez korena in ni čas do vrha.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-oliva-koren
besedilo: »Pozabil si koren: čas do vrha je $\sqrt{\dfrac{2H}{g}}$.« -/
theorem kviz_oliva_koren (u w T : ℝ) (x y vx vy : ℝ → ℝ) (hw : 0 < w) (h : Met u w 9.81 x y vx vy) (hH : IsGreatest (Set.range y) 0.45)
    (hT : vy T = 0) : |(2 * 0.45 / 9.81 : ℝ) - 0.09| < 0.005 ∧ T = √(2 * 0.45 / 9.81) ∧ T ≠ 2 * 0.45 / 9.81 := by
  have k := oliva hw h hH hT
  refine ⟨by rw [abs_lt]; norm_num, k.1, fun e => ?_⟩
  have := k.2.1
  rw [e] at this; norm_num at this

example := kviz_oliva_koren 1 _ _ _ _ _ _ oliva_zgled.1 (zgled 1 _ 9.81) oliva_zgled.2 (((vrh (by norm_num) (zgled 1 _ 9.81)).1 _).2 rfl)

/-- Vprašanje o olivi, odgovor: T čas do vrha, t čas do pristanka na isti višini.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-oliva
besedilo: »Čas do vrha je $\sqrt{\dfrac{2 \cdot 0{,}45}{9{,}81}} \approx 0{,}303$, torej $0{,}30\,\mathrm{s}$, ves let pa dvakrat toliko, $0{,}61\,\mathrm{s}$.« -/
theorem kviz_oliva (u w T t : ℝ) (x y vx vy : ℝ → ℝ) (hw : 0 < w) (h : Met u w 9.81 x y vx vy) (hH : IsGreatest (Set.range y) 0.45)
    (hT : vy T = 0) (ht : 0 < t) (e : y t = 0) :
    T = √(2 * 0.45 / 9.81) ∧ |T - 0.303| < 0.0005 ∧ |T - 0.30| < 0.005 ∧ t = 2 * T ∧ |t - 0.61| < 0.005 := by
  have k := oliva hw h hH hT
  have p := (kviz_oliva_pol u w T t x y vx vy hw h hH hT ht e).2.2
  refine ⟨k.1, ?_, ?_, p, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.2.1, k.2.2]

example := kviz_oliva 1 _ _ _ _ _ _ _ oliva_zgled.1 (zgled 1 _ 9.81) oliva_zgled.2 (((vrh (by norm_num) (zgled 1 _ 9.81)).1 _).2 rfl)
  (div_pos (mul_pos two_pos oliva_zgled.1) (by norm_num)) ((nivo (by norm_num) (zgled 1 _ 9.81) _ (div_pos (mul_pos two_pos oliva_zgled.1) (by norm_num))).2 rfl)

/-- Vprašanje o sladkorju, korak 2.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-sladkor-sinus
besedilo: »$\sin 30^\circ = 0{,}5$, zato je $v_{0y} = 1{,}0\,\mathrm{m/s}$ pravilno.« -/
theorem kviz_sladkor_sinus : sin (st 30) = 0.5 ∧ 2.0 * sin (st 30) = 1.0 := by rw [sin30]; norm_num

/-- Vprašanje o sladkorju: pri pristanku 0,90 m niže je razdalja večja od vrednosti obrazca za domet.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-sladkor-dlje
besedilo: »Kocka pade $0{,}90\,\mathrm{m}$ niže, kot je bila vržena, zato leti dlje, kot pove formula za domet.« -/
theorem kviz_sladkor_dlje (x y vx vy : ℝ → ℝ) (t : ℝ) (H : MetKot 2.0 (st 30) 9.81 x y vx vy) (ht : 0 < t) (e : 0.90 + y t = 0) :
    2.0 ^ 2 * sin (2 * st 30) / 9.81 < x t :=
  dlje_kot (by rw [cos30]; positivity) (by norm_num) (by norm_num) H ht e

example := kviz_sladkor_dlje _ _ _ _ _ (zgled _ _ 9.81) (pad_t (2.0 * cos (st 30)) (2.0 * sin (st 30)) 9.81 0.90 (by norm_num) (by norm_num))
  (pad_y (2.0 * cos (st 30)) (2.0 * sin (st 30)) 9.81 0.90 (by norm_num) (by norm_num))

/-- Vprašanje o sladkorju, odgovor: čas je edina pozitivna rešitev enačbe; 0,35 m da obrazec za domet, ki tu ne velja.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-sladkor
besedilo: »Čas leta dobiš iz $0 = 0{,}90 + 1{,}0\,t - 4{,}905\,t^2$: $t \approx 0{,}542\,\mathrm{s}$. Nato $x = 1{,}73 \cdot 0{,}542 \approx 0{,}94$, torej kocka pade $0{,}94\,\mathrm{m}$ od pulta, ne $0{,}35\,\mathrm{m}$.« -/
theorem kviz_sladkor (x y vx vy : ℝ → ℝ) (t : ℝ) (H : MetKot 2.0 (st 30) 9.81 x y vx vy) (ht : 0 < t) :
    (0.90 + y t = 0 ↔ 0 = 0.90 + 1.0 * t - 4.905 * t ^ 2) ∧ (0.90 + y t = 0 → |t - 0.542| < 0.0005 ∧ |x t - 0.94| < 0.005 ∧ |x t - 0.35| > 0.5) ∧
      |(1.73 * 0.542 : ℝ) - 0.94| < 0.005 ∧ |2.0 ^ 2 * sin (st 60) / 9.81 - 0.35| < 0.005 := by
  have k := koren3
  refine ⟨?_, fun e => ?_, by rw [abs_lt]; norm_num, by rw [sin60]; exact okoli _ _ _ _ (by norm_num) (by linarith [k.1]) (by linarith [k.2])⟩
  · rw [(resitev H t).2.2.2, sin30]; constructor <;> intro h <;> linarith
  · have q := (pristanek (by norm_num) (by norm_num) H t ht).1 e
    rw [sin30] at q
    have r := kor ((2.0 * (1 / 2)) ^ 2 + 2 * 9.81 * 0.90) 4.319 4.32 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have t1 : 0.5421 < t := by rw [q, lt_div_iff₀ (by norm_num)]; linarith [r.1]
    have t2 : t < 0.5424 := by rw [q, div_lt_iff₀ (by norm_num)]; linarith [r.2]
    have hx : x t = √3 * t := by rw [(resitev H t).2.2.1, cos30, show (2.0 : ℝ) = 2 by norm_num]; ring
    have x1 : 0.9385 < x t := by rw [hx]; nlinarith [k.1]
    have x2 : x t < 0.9396 := by rw [hx]; nlinarith [k.2]
    refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
    rw [abs_of_pos (by linarith)]; linarith

example := (kviz_sladkor _ _ _ _ _ (zgled _ _ 9.81) (pad_t (2.0 * cos (st 30)) (2.0 * sin (st 30)) 9.81 0.90 (by norm_num) (by norm_num))).2.1
  (pad_y (2.0 * cos (st 30)) (2.0 * sin (st 30)) 9.81 0.90 (by norm_num) (by norm_num))

/-- Vprašanje o vrstnem redu: čas leta raste s kotom do 90°; 15° in 75° imata enak domet, razmerje časov pa je med 3,7 in 4.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-koti
besedilo: »Čas leta je $t_l = \dfrac{2 v_0 \sin\alpha}{g}$ in raste s $\sin\alpha$, torej s kotom (do $90^\circ$). Kroglici pod $15^\circ$ in $75^\circ$ padeta enako daleč, a druga je v zraku skoraj štirikrat dlje.« -/
theorem kviz_koti (v g : ℝ) (hv : 0 < v) (hg : 0 < g) : (∀ (a t : ℝ) (x y vx vy : ℝ → ℝ), MetKot v a g x y vx vy → 0 < t → y t = 0 → t = 2 * v * sin a / g) ∧
    (∀ a b, 0 ≤ a → a < b → b ≤ π / 2 → 2 * v * sin a / g < 2 * v * sin b / g) ∧
    v ^ 2 * sin (2 * st 15) / g = v ^ 2 * sin (2 * st 75) / g ∧ 3.7 < (2 * v * sin (st 75) / g) / (2 * v * sin (st 15) / g) ∧
    (2 * v * sin (st 75) / g) / (2 * v * sin (st 15) / g) < 4 := by
  have hp := pi_pos
  have k := koren3
  have hc : cos (st 15) ≠ 0 := (cos_pos_of_mem_Ioo ⟨by unfold st; linarith, by unfold st; linarith⟩).ne'
  have hs : 0 < sin (st 15) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith)
  have e1 : sin (st 75) = cos (st 15) := by rw [show st 75 = π / 2 - st 15 by unfold st; ring, sin_pi_div_two_sub]
  have e2 : 2 * sin (st 15) * cos (st 15) = 1 / 2 := by rw [← sin_two_mul, show 2 * st 15 = st 30 by unfold st; ring, sin30]
  have e3 : 2 * cos (st 15) ^ 2 - 1 = √3 / 2 := by rw [← cos_two_mul, show 2 * st 15 = st 30 by unfold st; ring, cos30]
  have e4 : (2 * v * sin (st 75) / g) / (2 * v * sin (st 15) / g) = 2 + √3 := by
    rw [e1, show 2 * v * cos (st 15) / g / (2 * v * sin (st 15) / g) = cos (st 15) / sin (st 15) by field_simp, div_eq_iff hs.ne']
    refine mul_right_cancel₀ hc ?_
    linear_combination (1 / 2) * e3 - (2 + √3) / 2 * e2
  refine ⟨fun a t x y vx vy H ht e => (domet hg H t ht e).1, fun a b h0 h1 h2 => ?_, by rw [dopolnilna (st 15) (st 75) (by unfold st; ring)], ?_, ?_⟩
  · have := sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) h2 h1
    gcongr
  · rw [e4]; linarith [k.1]
  · rw [e4]; linarith [k.2]

example := (kviz_koti 1 10 (by norm_num) (by norm_num)).1 (st 30) _ _ _ _ _ (zgled _ _ 10) (zgled_t 1 _ 10 one_pos (by norm_num) s30) (zgled_nivo 1 _ 10 (by norm_num))
example := (kviz_koti 1 10 (by norm_num) (by norm_num)).2.1 0 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- Višina pri c-kratni hitrosti in istem kotu.
pomozno -/
theorem visina_krat {v a g H H' c : ℝ} {x y vx vy x' y' vx' vy' : ℝ → ℝ} (hg : 0 < g) (h : MetKot v a g x y vx vy) (h' : MetKot (c * v) a g x' y' vx' vy')
    (hH : IsGreatest (Set.range y) H) (hH' : IsGreatest (Set.range y') H') : H' = c ^ 2 * H := by
  rw [hH.unique (visina hg h).2, hH'.unique (visina hg h').2]; ring

/-- Kviz o palačinki: višina je sorazmerna s kvadratom hitrosti, zato 20 cm (dvakratnik) ni prava; višine v centimetrih.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-palacinka-dvakrat
besedilo: »Višina ni sorazmerna s hitrostjo, ampak s kvadratom hitrosti: $H = \dfrac{v_0^2 \sin^2\alpha}{2g}$.« -/
theorem kviz_palacinka_dvakrat (v a g H H' : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy)
    (h' : MetKot (2 * v) a g x' y' vx' vy') (hH : IsGreatest (Set.range y) H) (hH' : IsGreatest (Set.range y') H') (h10 : H = 0.10) :
    H = v ^ 2 * sin a ^ 2 / (2 * g) ∧ H' = 2 ^ 2 * H ∧ H' ≠ 0.20 := by
  have e := visina_krat hg h h' hH hH'
  exact ⟨hH.unique (visina hg h).2, e, by rw [e, h10]; norm_num⟩

/-- Met navzgor, ki doseže 0,10 m.
pomozno -/
theorem palacinka (c : ℝ) : IsGreatest (Set.range fun t => c * √2 * sin (π / 2) * t + -10 * t ^ 2 / 2) (c ^ 2 * 0.10) := by
  have := (vrh (by norm_num) (zgled 0 (c * √2 * sin (π / 2)) 10)).2.2
  rw [sin_pi_div_two, mul_one, mul_pow, Real.sq_sqrt (by norm_num), show c ^ 2 * 2 / (2 * 10) = c ^ 2 * 0.10 by ring] at this
  rw [sin_pi_div_two, mul_one]
  exact this

example := kviz_palacinka_dvakrat (1 * √2) (π / 2) 10 (1 ^ 2 * 0.10) _ _ _ _ _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled _ _ 10) (palacinka 1)
  (by rw [← mul_assoc]; exact palacinka (2 * 1)) (by norm_num)

/-- Kviz o palačinki: 14 cm bi dala sorazmernost s korenom hitrosti (faktor √2), prava je s kvadratom.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-palacinka-koren
besedilo: »Tako bi bilo, če bi bila višina sorazmerna s korenom hitrosti. Je pa s kvadratom.« -/
theorem kviz_palacinka_koren (v a g : ℝ) : |10 * √2 - 14| < 0.5 ∧ (2 * v) ^ 2 * sin a ^ 2 / (2 * g) = 2 ^ 2 * (v ^ 2 * sin a ^ 2 / (2 * g)) ∧ √2 ≠ 2 ^ 2 := by
  have k := koren2
  exact ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by ring, fun h => by rw [h] at k; norm_num at k⟩

/-- Kviz o palačinki, odgovor: iz 10 cm nastane 40 cm.
trditev: FIZ-TEK-SS/posevni-met-in-gibanje-v-ravnini#kviz-palacinka
besedilo: »Dvakrat večja hitrost pomeni $2^2 = 4$-krat večjo višino: $4 \cdot 10\,\mathrm{cm} = 40\,\mathrm{cm}$.« -/
theorem kviz_palacinka (v a g H H' : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (hg : 0 < g) (h : MetKot v a g x y vx vy)
    (h' : MetKot (2 * v) a g x' y' vx' vy') (hH : IsGreatest (Set.range y) H) (hH' : IsGreatest (Set.range y') H') (h10 : H = 0.10) :
    H' = 2 ^ 2 * H ∧ (2 ^ 2 : ℝ) = 4 ∧ H' = 0.40 := by
  have e := visina_krat hg h h' hH hH'
  exact ⟨e, by norm_num, by rw [e, h10]; norm_num⟩

example := kviz_palacinka (1 * √2) (π / 2) 10 (1 ^ 2 * 0.10) _ _ _ _ _ _ _ _ _ (by norm_num) (zgled _ _ 10) (zgled _ _ 10) (palacinka 1)
  (by rw [← mul_assoc]; exact palacinka (2 * 1)) (by norm_num)

end Evklid.Lekcije.FIZ_TEK_SS.PosevniMetInGibanjeVRavnini
