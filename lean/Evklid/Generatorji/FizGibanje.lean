/-
Obrazci generatorjev FIZ: gibanje (premo enakomerno, enakomerno pospešeno, prosti pad, met, sestavljanje hitrosti).

Kako brati izreke: predpostavke so definicije (hitrost je odvod lege, pospešek je odvod hitrosti, povprečna hitrost je pot
skozi čas) in to, kar pove naloga (stalen pospešek, brez zračnega upora); obrazec iz njih sledi. Osnovna izreka
`hitrost_pri_stalnem_pospesku` in `lega_pri_stalnem_pospesku` sta izpeljana z odvodom, drugi izreki uporabijo zvezi
v = v₀ + a·t in s = v₀·t + a·t²/2 iz njiju. Količine so realna števila brez enot; `t`, `s` … so velikosti v isti enoti.
Ni v Leanu: da naravni zakoni za resnična telesa veljajo (izkustvo), vrednosti konstant, zaokrožanje.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.FizGibanje

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

/-! ## Stalen pospešek -/

/-- Odvod razlike je nič, zato je funkcija z odvodom f' natanko do začetne vrednosti določena. -/
private theorem dolocena {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t)
    (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  linarith

/-- Pospešek je odvod hitrosti; če je stalen (a), hitrost raste linearno.
obrazec: »v = v_0 + a \cdot t«
obrazec: »v = u + at« -/
theorem hitrost_pri_stalnem_pospesku (v : ℝ → ℝ) (a v₀ : ℝ) (hv : ∀ t, HasDerivAt v a t) (h₀ : v 0 = v₀) (t : ℝ) :
    v t = v₀ + a * t := by
  refine dolocena (f' := fun _ => a) (g := fun t => v₀ + a * t) hv (fun t => ?_) (by simp [h₀]) t
  simpa using ((hasDerivAt_id t).const_mul a).const_add v₀

example := hitrost_pri_stalnem_pospesku (fun t => 3 + 2 * t) 2 3
  (fun t => by simpa using ((hasDerivAt_id t).const_mul (2 : ℝ)).const_add 3) (by norm_num) 5

/-- Hitrost je odvod lege; pri stalnem pospešku je opravljena pot s = v₀t + at²/2. -/
theorem lega_pri_stalnem_pospesku (x v : ℝ → ℝ) (a v₀ : ℝ) (hv : ∀ t, HasDerivAt v a t) (h₀ : v 0 = v₀)
    (hx : ∀ t, HasDerivAt x (v t) t) (t : ℝ) : x t - x 0 = v₀ * t + a * t ^ 2 / 2 := by
  have h : x t = x 0 + v₀ * t + a * t ^ 2 / 2 := by
    refine dolocena hx (g := fun t => x 0 + v₀ * t + a * t ^ 2 / 2) (fun t => ?_) (by simp) t
    rw [hitrost_pri_stalnem_pospesku v a v₀ hv h₀ t]
    have h1 := ((hasDerivAt_id t).const_mul v₀).const_add (x 0)
    have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
    have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
    rw [h3]
    exact (h1.add h2).congr_deriv rfl
  linarith

example := lega_pri_stalnem_pospesku (fun t => 3 * t + t ^ 2) (fun t => 3 + 2 * t) 2 3
  (fun t => by simpa using ((hasDerivAt_id t).const_mul (2 : ℝ)).const_add 3) (by norm_num)
  (fun t => (((hasDerivAt_id t).const_mul (3 : ℝ)).add (hasDerivAt_pow 2 t)).congr_deriv (by norm_num)) 5

/-- Telo začne iz mirovanja (v₀ = 0): v = v₀ + at, s = v₀t + at²/2.
obrazec: »v = a \cdot t \quad (v_0 = 0)«
obrazec: »v = a \cdot t«
obrazec: »s = \dfrac{a \cdot t^2}{2} \quad (v_0 = 0)«
obrazec: »s = \dfrac{a t^2}{2}«
obrazec: »a = \dfrac{v}{t}«
obrazec: »t = \dfrac{v}{a}«
obrazec: »v = \sqrt{2 \cdot a \cdot s}« -/
theorem iz_mirovanja (v₀ v a t s : ℝ) (ha : 0 < a) (ht : 0 < t) (h₀ : v₀ = 0) (hv : v = v₀ + a * t)
    (hs : s = v₀ * t + a * t ^ 2 / 2) :
    v = a * t ∧ s = a * t ^ 2 / 2 ∧ a = v / t ∧ t = v / a ∧ v = √(2 * a * s) := by
  subst h₀ hv hs
  refine ⟨by ring, by ring, by field_simp; ring, by field_simp; ring, koren (by positivity) (by ring)⟩

example := iz_mirovanja 0 6 2 3 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- v₂ = v₁ + at in s = v₁t + at²/2; povprečna hitrost v̄ = s/t.
obrazec: »\bar v = \dfrac{v_1 + v_2}{2}«
obrazec: »s = \bar v \cdot t«
obrazec: »s = \dfrac{v_1 + v_2}{2} \cdot t« -/
theorem povprecna_pri_stalnem_pospesku (v₁ v₂ a t s vp : ℝ) (ht : 0 < t) (hv : v₂ = v₁ + a * t)
    (hs : s = v₁ * t + a * t ^ 2 / 2) (hp : vp = s / t) :
    vp = (v₁ + v₂) / 2 ∧ s = vp * t ∧ s = (v₁ + v₂) / 2 * t := by
  subst hv hs hp
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

example := povprecna_pri_stalnem_pospesku 6 12 1 6 54 9 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Kot `povprecna_pri_stalnem_pospesku`, razrešeno na čas.
obrazec: »t = \dfrac{2 s}{v_1 + v_2}« -/
theorem cas_iz_poti_in_hitrosti (v₁ v₂ a t s : ℝ) (hn : 0 < v₁ + v₂) (hv : v₂ = v₁ + a * t)
    (hs : s = v₁ * t + a * t ^ 2 / 2) : t = 2 * s / (v₁ + v₂) := by
  rw [eq_div_iff hn.ne', hs, hv]
  ring

example := cas_iz_poti_in_hitrosti 6 12 1 6 54 (by norm_num) (by norm_num) (by norm_num)

/-- v = v₀ + at, s = v₀t + at²/2; čas izločimo.
obrazec: »v^2 = u^2 + 2as«
obrazec: »v_2^2 = v_1^2 + 2 a s«
obrazec: »a = \dfrac{v_2^2 - v_1^2}{2 s}« -/
theorem hitrost_brez_casa (v₀ v a t s : ℝ) (hs₀ : 0 < s) (hv₀ : 0 ≤ v) (hv : v = v₀ + a * t)
    (hs : s = v₀ * t + a * t ^ 2 / 2) :
    v ^ 2 = v₀ ^ 2 + 2 * a * s ∧ a = (v ^ 2 - v₀ ^ 2) / (2 * s) ∧ v = √(v₀ ^ 2 + 2 * a * s) := by
  have h : v ^ 2 = v₀ ^ 2 + 2 * a * s := by rw [hv, hs]; ring
  refine ⟨h, ?_, koren hv₀ h⟩
  rw [h]
  field_simp
  ring

example := hitrost_brez_casa 6 12 1 6 54 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zaviranje s pojemkom velikosti a: v = v₀ − at, s = v₀t − at²/2. Do ustavitve iz hitrosti v₀ mine t₀ in telo
opravi s₀.
obrazec: »v^2 = v_0^2 - 2 a s«
obrazec: »a = \dfrac{v_0^2}{2 s} \quad (v = 0)«
obrazec: »a = \dfrac{v_0^2}{2 s}«
obrazec: »s = \dfrac{v_0^2}{2 a} \quad (v = 0)«
obrazec: »s = \dfrac{v_0^2}{2 \cdot a}«
obrazec: »s_z = \dfrac{v_0^2}{2 a}«
obrazec: »s = \dfrac{v^2}{2a}«
obrazec: »t = \dfrac{v_0}{a}«
obrazec: »a = \dfrac{v}{t}« -/
theorem zaviranje (v₀ v a t s t₀ s₀ : ℝ) (ha : 0 < a) (hv₀ : 0 < v₀) (hv : v = v₀ - a * t)
    (hs : s = v₀ * t - a * t ^ 2 / 2) (ht₀ : 0 = v₀ - a * t₀) (hs₀ : s₀ = v₀ * t₀ - a * t₀ ^ 2 / 2) :
    v ^ 2 = v₀ ^ 2 - 2 * a * s ∧ a = v₀ ^ 2 / (2 * s₀) ∧ s₀ = v₀ ^ 2 / (2 * a) ∧ t₀ = v₀ / a ∧ a = v₀ / t₀ := by
  have h : t₀ = v₀ / a := by field_simp; linarith
  have h' : s₀ = v₀ ^ 2 / (2 * a) := by rw [hs₀, h]; field_simp; ring
  refine ⟨by rw [hv, hs]; ring, by rw [h']; field_simp, h', h, by rw [h]; field_simp⟩

example := zaviranje 30 10 5 4 80 6 90 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- V reakcijskem času t_r je hitrost stalna v = s_r/t_r (od x₀ do x₁), nato avto zavira s pojemkom a do ustavitve v
x₂ na poti v²/(2a) (`zaviranje`). Ustavitvena pot je razdalja od x₀ do x₂.
obrazec: »s_r = v_0 \cdot t_r«
obrazec: »s = s_r + s_z«
obrazec: »v \cdot t_r + \dfrac{v^2}{2 a} = d«
obrazec: »v = -a t_r + \sqrt{(a t_r)^2 + 2 a d}« -/
theorem reakcijski_cas (v a tr sr sz s x₀ x₁ x₂ : ℝ) (ha : 0 < a) (htr : 0 < tr) (hv₀ : 0 ≤ v)
    (hv : v = sr / tr) (hz : sz = v ^ 2 / (2 * a)) (h₁ : sr = x₁ - x₀) (h₂ : sz = x₂ - x₁)
    (h₃ : s = x₂ - x₀) :
    sr = v * tr ∧ s = sr + sz ∧ v * tr + v ^ 2 / (2 * a) = s ∧ v = -(a * tr) + √((a * tr) ^ 2 + 2 * a * s) := by
  have e₁ : sr = v * tr := by rw [hv]; field_simp
  have e₂ : s = sr + sz := by linarith
  have e₃ : v * tr + v ^ 2 / (2 * a) = s := by rw [e₂, e₁, hz]
  refine ⟨e₁, e₂, e₃, ?_⟩
  have h : v + a * tr = √((a * tr) ^ 2 + 2 * a * s) := koren (by positivity) (by rw [← e₃]; field_simp; ring)
  linarith

example := reakcijski_cas 20 5 1 20 40 60 0 20 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Premo enakomerno gibanje in povprečna hitrost -/

/-- Hitrost je stalna (odvod lege je ves čas v); pot v času t je s = x(t) − x(0). Isto velja za svetlobo in zvok (hitrost c)
ter za razliko dveh razdalj ob razliki časov Δt.
obrazec: »t = \dfrac{s}{c}«
obrazec: »s = c\,t«
obrazec: »s = c \cdot t«
obrazec: »s = c\,t«
obrazec: »s = c \cdot t«
obrazec: »t = \dfrac{d}{c}«
obrazec: »t = \dfrac{d}{v}«
obrazec: »x = v_0 t«
obrazec: »D = v_0 \cdot t«
obrazec: »v_0 = \dfrac{D}{t}«
obrazec: »d_0 = v_1 \cdot \Delta t«
obrazec: »x_A = v_1 \cdot t«
obrazec: »x = v_1 t«
obrazec: »\Delta s = c\,\Delta t« -/
theorem enakomerno (x : ℝ → ℝ) (s v t : ℝ) (hv : 0 < v) (ht : 0 < t) (hx : ∀ u, HasDerivAt x v u) (hs : s = x t - x 0) :
    s = v * t ∧ t = s / v ∧ v = s / t := by
  have h : s = v * t := by
    rw [hs, lega_pri_stalnem_pospesku x (fun _ => v) 0 v (fun u => hasDerivAt_const u v) rfl hx t]
    ring
  exact ⟨h, by rw [h]; field_simp, by rw [h]; field_simp⟩

example := enakomerno (fun u => 30 * u) 150 30 5 (by norm_num) (by norm_num)
  (fun u => by simpa using (hasDerivAt_id u).const_mul (30 : ℝ)) (by norm_num)

/-- Hitrost je premik v času t: v = (x − x₀)/t.
obrazec: »x = x_0 + v \cdot t« -/
theorem lega (x₀ x v t : ℝ) (ht : 0 < t) (h : v = (x - x₀) / t) : x = x₀ + v * t := by
  subst h
  field_simp
  ring

example := lega 8 58 5 10 (by norm_num) (by norm_num)

/-- Signal gre do cilja na razdalji d in nazaj: v času t prepotuje 2d s hitrostjo c.
obrazec: »d = \dfrac{c\,t}{2}« -/
theorem pot_tja_in_nazaj (c t d : ℝ) (ht : 0 < t) (h : c = 2 * d / t) : d = c * t / 2 := by
  subst h
  field_simp

example := pot_tja_in_nazaj 300000 2.54 381000 (by norm_num) (by norm_num)

/-- Povprečna hitrost je vsa pot skozi ves čas.
obrazec: »\bar v = \dfrac{s_1 + s_2}{t_1 + t_2}«
obrazec: »\bar{v} = \dfrac{s_1 + s_2}{t_1 + t_2}« -/
theorem povprecna_hitrost (s₁ s₂ t₁ t₂ s t vp : ℝ) (hs : s = s₁ + s₂) (ht : t = t₁ + t₂) (h : vp = s / t) :
    vp = (s₁ + s₂) / (t₁ + t₂) := by
  rw [h, hs, ht]

example := povprecna_hitrost 30 60 1 2 90 3 30 (by norm_num) (by norm_num) (by norm_num)

/-- Prva in druga polovica poti: v₁ = (s/2)/t₁, v₂ = (s/2)/t₂; povprečna hitrost je s skozi ves čas.
obrazec: »t_1 = \dfrac{s/2}{v_1},\quad t_2 = \dfrac{s/2}{v_2}«
obrazec: »t_1 = \dfrac{s/2}{v_1}«
obrazec: »t_2 = \dfrac{s/2}{v_2}«
obrazec: »\bar v = \dfrac{s}{t_1 + t_2}«
obrazec: »v_p = \dfrac{s}{t_1 + t_2}« -/
theorem polovici_poti (s t₁ t₂ v₁ v₂ t vp : ℝ) (hs : 0 < s) (ht₁ : 0 < t₁) (ht₂ : 0 < t₂)
    (h₁ : v₁ = s / 2 / t₁) (h₂ : v₂ = s / 2 / t₂) (ht : t = t₁ + t₂) (h : vp = s / t) :
    t₁ = s / 2 / v₁ ∧ t₂ = s / 2 / v₂ ∧ vp = s / (t₁ + t₂) := by
  subst h₁ h₂ ht h
  refine ⟨?_, ?_, rfl⟩ <;> field_simp

example := polovici_poti 240 2 1.5 60 80 3.5 (480 / 7) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prvi ima prednost d₀ in hitrost v₁, drugi ga dohiti s hitrostjo v₂ > v₁: v času t je v₂t = d₀ + v₁t (v drugem
obrazcu ima zadnji hitrost v₁).
obrazec: »t = \dfrac{d_0}{v_2 - v_1}«
obrazec: »t = \dfrac{d}{v_1 - v_2}« -/
theorem dohitevanje (d₀ v₁ v₂ t : ℝ) (hv : v₁ < v₂) (h : v₂ * t = d₀ + v₁ * t) : t = d₀ / (v₂ - v₁) := by
  rw [eq_div_iff (by linarith)]
  linarith

example := dohitevanje 5 60 65 1 (by norm_num) (by norm_num)

/-- Telesi vozita drugo proti drugemu; do srečanja skupaj prevozita razdaljo d (drugo lahko odpelje Δt pozneje).
obrazec: »t = \dfrac{d}{v_1 + v_2}«
obrazec: »v_1 t + v_2 (t - \Delta t) = d« -/
theorem srecanje (d v₁ v₂ t dt T x₁ x₂ : ℝ) (hv₁ : 0 < v₁) (hv₂ : 0 < v₂) (h₁ : v₁ * t + v₂ * t = d)
    (hx₁ : x₁ = v₁ * T) (hx₂ : x₂ = v₂ * (T - dt)) (h₂ : x₁ + x₂ = d) :
    t = d / (v₁ + v₂) ∧ v₁ * T + v₂ * (T - dt) = d := by
  refine ⟨?_, by rw [← hx₁, ← hx₂, h₂]⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := srecanje 120 40 20 2 3 3 120 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Čoln ima glede na vodo hitrost v_c, reka v_r; po toku je hitrost glede na breg v_c + v_r, proti toku v_c − v_r.
obrazec: »v_c + v_r = \dfrac{d}{t_1}«
obrazec: »t_2 = \dfrac{d}{v_c - v_r}« -/
theorem reka (d vc vr t₁ t₂ : ℝ) (ht₁ : 0 < t₁) (hv : vr < vc) (h₁ : d = (vc + vr) * t₁)
    (h₂ : d = (vc - vr) * t₂) : vc + vr = d / t₁ ∧ t₂ = d / (vc - vr) := by
  constructor
  · rw [h₁]; field_simp
  · rw [eq_div_iff (by linarith)]; linarith

example := reka 30 8 2 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Sestavljanje hitrosti -/

/-- Hitrost glede na tla je vsota hitrosti s predznakom: v isti smeri v₁ + v₂, v nasprotni v₁ − v₂ (velikost je
absolutna vrednost).
obrazec: »v = v_1 + v_2«
obrazec: »v = |v_1 - v_2|« -/
theorem vzporedni_hitrosti (v₁ v₂ u₁ u₂ v w : ℝ) (h₁ : u₁ = v₂) (h₂ : u₂ = -v₂) (hv : v = v₁ + u₁)
    (hw : w = |v₁ + u₂|) : v = v₁ + v₂ ∧ w = |v₁ - v₂| := by
  subst h₁ h₂ hv hw
  exact ⟨rfl, by ring_nf⟩

example := vzporedni_hitrosti 0.5 1.4 1.4 (-1.4) 1.9 0.9 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [abs_of_neg])

/-- Pravokotni komponenti v₁ in v₂ vektorja v v ravnini; velikost je evklidska norma.
obrazec: »v = \sqrt{v_1^2 + v_2^2}«
obrazec: »v = \sqrt{v_0^2 + v_y^2}« -/
theorem pravokotni_hitrosti (v₁ v₂ v : ℝ) (w : EuclideanSpace ℝ (Fin 2)) (h₁ : w 0 = v₁) (h₂ : w 1 = v₂)
    (hv : v = ‖w‖) : v = √(v₁ ^ 2 + v₂ ^ 2) := by
  rw [hv, EuclideanSpace.norm_eq, ← h₁, ← h₂]
  simp [Fin.sum_univ_two]

example := pravokotni_hitrosti 3 4 (√25) (WithLp.toLp 2 fun i => 3 + (i : ℝ)) (by norm_num) (by norm_num)
  (by norm_num [EuclideanSpace.norm_eq, Fin.sum_univ_two])

/-- Čoln vozi pravokotno na breg s hitrostjo v_c, reka ga nosi s hitrostjo v_r: d = v_c·t, x = v_r·t.
obrazec: »t = \dfrac{d}{v_c}«
obrazec: »x = v_r \cdot t« -/
theorem precenje_reke (d vc vr t x : ℝ) (hvc : 0 < vc) (ht : 0 < t) (hd : vc = d / t) (hx : vr = x / t) :
    t = d / vc ∧ x = vr * t := by
  subst hd hx
  have : 0 < d := by have := mul_pos hvc ht; rwa [div_mul_cancel₀ _ ht.ne'] at this
  constructor <;> field_simp

example := precenje_reke 197 4.925 1.1 40 44 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Čoln obrnemo proti toku za kot α, da se komponenta v smeri toka izniči: v_c·sin α = v_r; pravokotno ostane
v_c·cos α.
obrazec: »\sin\alpha = \dfrac{v_r}{v_c}«
obrazec: »v_\perp = \sqrt{v_c^2 - v_r^2}«
obrazec: »t = \dfrac{d}{v_\perp}« -/
theorem naravnost_cez_reko (vc vr vp α d t : ℝ) (hvc : 0 < vc) (hvp : 0 < vp) (h₁ : vc * Real.sin α = vr)
    (h₂ : vp = vc * Real.cos α) (h₃ : d = vp * t) :
    Real.sin α = vr / vc ∧ vp = √(vc ^ 2 - vr ^ 2) ∧ t = d / vp := by
  refine ⟨by rw [← h₁]; field_simp, koren hvp.le ?_, by rw [h₃]; field_simp⟩
  rw [h₂, ← h₁]
  linear_combination vc ^ 2 * Real.sin_sq_add_cos_sq α

example := naravnost_cez_reko 2 1 (√3) (Real.pi / 6) (2 * √3) 2 (by norm_num) (by norm_num)
  (by rw [Real.sin_pi_div_six]; norm_num) (by rw [Real.cos_pi_div_six]; ring) (by ring)

/-- Kot med hitrostjo z navpično komponento v_k (kaplje) in vodoravno v_a (avto) ter navpičnico: tan φ je nasprotna
skozi priležno. Hitrost ima velikost w, navpična komponenta je w·cos φ, vodoravna w·sin φ. Pri kotu glede na
vodoravnico (vodoravni met) sta vlogi zamenjani: tan φ je navpična skozi vodoravno.
obrazec: »\tan\varphi = \dfrac{v_a}{v_k}«
obrazec: »\tan\varphi = \dfrac{v_y}{v_0}« -/
theorem kot_sledi (w φ va vk : ℝ) (hw : 0 < w) (hvk : 0 < vk) (h₁ : va = w * Real.sin φ)
    (h₂ : vk = w * Real.cos φ) : Real.tan φ = va / vk := by
  have : Real.cos φ ≠ 0 := by rintro h; rw [h, mul_zero] at h₂; exact hvk.ne' h₂
  rw [Real.tan_eq_sin_div_cos, h₁, h₂]
  field_simp

example := kot_sledi 2 (Real.pi / 3) (√3) 1 (by norm_num) (by norm_num)
  (by rw [Real.sin_pi_div_three]; ring) (by rw [Real.cos_pi_div_three]; norm_num)

/-! ## Prosti pad in met -/

/-- Pospešek je g, začetna hitrost nič: v = gt, h = gt²/2 (`hitrost_pri_stalnem_pospesku`,
`lega_pri_stalnem_pospesku`).
obrazec: »h(t) = \dfrac{g t^2}{2}«
obrazec: »v_y = \sqrt{2 g h}«
obrazec: »v = \sqrt{2 \cdot g \cdot h}«
obrazec: »v = \sqrt{2 g h}« -/
theorem prosti_pad (v₀ v g t h : ℝ) (hg : 0 < g) (ht : 0 ≤ t) (h₀ : v₀ = 0) (hv : v = v₀ + g * t)
    (hh : h = v₀ * t + g * t ^ 2 / 2) : h = g * t ^ 2 / 2 ∧ t = √(2 * h / g) ∧ v = √(2 * g * h) := by
  subst h₀ hv hh
  refine ⟨by ring, koren ht (by field_simp; ring), koren (by positivity) (by ring)⟩

example := prosti_pad 0 20 10 2 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pot med časoma t₁ in t₂ je razlika prepotovanih poti; h t je pot v času t.
obrazec: »\Delta h = h(t_2) - h(t_1)« -/
theorem pot_v_eni_sekundi (g t₁ t₂ dh : ℝ) (h : ℝ → ℝ) (hh : ∀ t, h t = g * t ^ 2 / 2)
    (hd : h t₂ = h t₁ + dh) : dh = h t₂ - h t₁ ∧ dh = g * (t₂ ^ 2 - t₁ ^ 2) / 2 := by
  have : dh = h t₂ - h t₁ := by linarith
  exact ⟨this, by rw [this, hh, hh]; ring⟩

example := pot_v_eni_sekundi 10 5 6 55 (fun t => 10 * t ^ 2 / 2) (fun _ => rfl) (by norm_num)

/-- Met navpično navzgor: pospešek −g, v = v₀ − gt, h = v₀t − gt²/2 (tudi med padanjem; koren velja med dviganjem).
V najvišji točki je v = 0 (čas t₁, višina h₁).
obrazec: »v = v_0 - g t«
obrazec: »v^2 = v_0^2 - 2 g h«
obrazec: »v = \sqrt{v_0^2 - 2 g h}«
obrazec: »h = v_0 t - \dfrac{g t^2}{2}«
obrazec: »h_{\max} = \dfrac{v_0^2}{2 g}«
obrazec: »t = \dfrac{v_0}{g} \quad (v = 0)«
obrazec: »h = \dfrac{u^2}{2g}«
obrazec: »h_{\max} = \dfrac{g\, t_{\text{vzpon}}^2}{2}« -/
theorem met_navzgor (v₀ a v g t h t₁ h₁ : ℝ) (hg : 0 < g) (ha : a = -g) (hv : v = v₀ + a * t)
    (hh : h = v₀ * t + a * t ^ 2 / 2) (ht₁ : 0 = v₀ + a * t₁) (hh₁ : h₁ = v₀ * t₁ + a * t₁ ^ 2 / 2) :
    v = v₀ - g * t ∧ v ^ 2 = v₀ ^ 2 - 2 * g * h ∧ (0 ≤ v → v = √(v₀ ^ 2 - 2 * g * h)) ∧
    h = v₀ * t - g * t ^ 2 / 2 ∧ h₁ = v₀ ^ 2 / (2 * g) ∧ t₁ = v₀ / g ∧ h₁ = g * t₁ ^ 2 / 2 := by
  subst ha
  have h₂ : v₀ = g * t₁ := by linarith
  have h₃ : v ^ 2 = v₀ ^ 2 - 2 * g * h := by rw [hv, hh]; ring
  refine ⟨by linarith, h₃, fun hv₀ => koren hv₀ h₃, by linarith, ?_, ?_, ?_⟩
  · rw [hh₁, h₂]; field_simp; ring
  · rw [h₂]; field_simp
  · rw [hh₁, h₂]; ring

example := met_navzgor 30 (-10) 10 10 2 40 3 45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Žogo ujamemo na višini meta: h = 0 pri t > 0. Vzpon traja t_v = v₀/g (`met_navzgor`), kar je polovica.
obrazec: »t_{\text{vzpon}} = \dfrac{t}{2}« -/
theorem cas_vzpona (v₀ g t tv : ℝ) (hg : 0 < g) (ht : 0 < t) (h : 0 = v₀ * t - g * t ^ 2 / 2)
    (hv : tv = v₀ / g) : tv = t / 2 := by
  have : v₀ = g * t / 2 := by
    have : t * (v₀ - g * t / 2) = 0 := by linarith
    have := (mul_eq_zero.mp this).resolve_left ht.ne'
    linarith
  rw [hv, this]
  field_simp

example := cas_vzpona 30 10 6 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Met navpično navzdol z višine h₀: v = v₀ + gt, višina y = h₀ − v₀t − gt²/2; na tleh je y = 0.
obrazec: »v^2 = v_0^2 + 2 g h«
obrazec: »y = h_0 - v_0 t - \dfrac{g t^2}{2} = 0«
obrazec: »t = \dfrac{-v_0 + \sqrt{v_0^2 + 2 g h_0}}{g}« -/
theorem met_navzdol (v₀ v g t h₀ y s : ℝ) (hg : 0 < g) (hv₀ : 0 ≤ v₀) (ht : 0 ≤ t) (hv : v = v₀ + g * t)
    (hs : s = v₀ * t + g * t ^ 2 / 2) (hy : y = h₀ - s) (h₁ : y = 0) :
    v ^ 2 = v₀ ^ 2 + 2 * g * h₀ ∧ v = √(v₀ ^ 2 + 2 * g * h₀) ∧ h₀ - v₀ * t - g * t ^ 2 / 2 = 0 ∧
    t = (-v₀ + √(v₀ ^ 2 + 2 * g * h₀)) / g := by
  have h : h₀ = v₀ * t + g * t ^ 2 / 2 := by linarith
  have h₂ : v ^ 2 = v₀ ^ 2 + 2 * g * h₀ := by rw [hv, h]; ring
  have h₃ : v = √(v₀ ^ 2 + 2 * g * h₀) := koren (by rw [hv]; positivity) h₂
  refine ⟨h₂, h₃, by linarith, ?_⟩
  rw [← h₃, hv]
  field_simp
  ring

example := met_navzdol 5 25 10 2 30 0 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Met navpično navzgor z višine h₀: y = h₀ + v₀t − gt²/2; na tleh je y = 0 (pozitivna rešitev).
obrazec: »y = h_0 + v_0 t - \dfrac{g t^2}{2} = 0«
obrazec: »t = \dfrac{v_0 + \sqrt{v_0^2 + 2 g h_0}}{g}« -/
theorem met_navzgor_z_visine (v₀ g t h₀ y s : ℝ) (hg : 0 < g) (ht : 0 < t) (hh₀ : 0 < h₀)
    (hs : s = v₀ * t - g * t ^ 2 / 2) (hy : y = h₀ + s) (h₁ : y = 0) :
    h₀ + v₀ * t - g * t ^ 2 / 2 = 0 ∧ t = (v₀ + √(v₀ ^ 2 + 2 * g * h₀)) / g := by
  have h : h₀ = g * t ^ 2 / 2 - v₀ * t := by linarith
  have hp : 0 ≤ g * t - v₀ := by nlinarith
  have h₂ : g * t - v₀ = √(v₀ ^ 2 + 2 * g * h₀) := koren hp (by rw [h]; ring)
  refine ⟨by linarith, ?_⟩
  rw [← h₂]
  field_simp
  ring

example := met_navzgor_z_visine 5 10 2 10 0 (-10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Kamen pada t₁ = √(2h/g) (`prosti_pad`), zvok potuje nazaj t₂ = h/c; slišimo ga po t = t₁ + t₂. S spremenljivko u
= √h je to kvadratna enačba.
obrazec: »t = \sqrt{\dfrac{2 h}{g}} + \dfrac{h}{c}«
obrazec: »u = \sqrt{h}:\quad \dfrac{1}{c} u^2 + \sqrt{\dfrac{2}{g}}\, u - t = 0« -/
theorem kamen_v_vodnjak (g h c t₁ t₂ t u : ℝ) (hg : 0 < g) (hh : 0 < h) (h₁ : t₁ = √(2 * h / g))
    (h₂ : t₂ = h / c) (ht : t = t₁ + t₂) (hu : u = √h) :
    t = √(2 * h / g) + h / c ∧ 1 / c * u ^ 2 + √(2 / g) * u - t = 0 := by
  subst h₁ h₂ ht hu
  refine ⟨rfl, ?_⟩
  rw [Real.sq_sqrt hh.le, mul_div_right_comm, Real.sqrt_mul (by positivity)]
  ring

example := kamen_v_vodnjak 2 4 10 2 0.4 2.4 2 (by norm_num) (by norm_num)
  (koren (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (koren (by norm_num) (by norm_num))

/-- Začetna hitrost v₀ pod kotom α ima vodoravno komponento v₀·cos α (stalna) in navpično v₀·sin α (pospešek −g). Na
tleh (t > 0) je višina 0; najvišja točka je pri navpični hitrosti 0 (čas t₁).
obrazec: »D = \dfrac{v_0^2 \sin 2\alpha}{g}«
obrazec: »R = \dfrac{u^2 \sin 2\theta}{g}«
obrazec: »h_{\max} = \dfrac{(v_0 \sin\alpha)^2}{2g}«
obrazec: »H = \dfrac{u^2 \sin^2\theta}{2g}« -/
theorem komponenti_meta (v₀ α g t D t₁ H vx vy : ℝ) (hg : 0 < g) (ht : 0 < t) (hx : vx = v₀ * Real.cos α)
    (hy : vy = v₀ * Real.sin α) (hD : D = vx * t) (h₀ : 0 = vy * t - g * t ^ 2 / 2) (ht₁ : 0 = vy - g * t₁)
    (hH : H = vy * t₁ - g * t₁ ^ 2 / 2) :
    D = v₀ ^ 2 * Real.sin (2 * α) / g ∧ H = (v₀ * Real.sin α) ^ 2 / (2 * g) := by
  have h : vy = g * t / 2 := by
    have : t * (vy - g * t / 2) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left ht.ne']
  have h₁ : t = 2 * vy / g := by rw [h]; field_simp
  have h₂ : t₁ = vy / g := by field_simp; linarith
  constructor
  · rw [hD, h₁, hx, hy, Real.sin_two_mul]; ring
  · rw [hH, h₂, ← hy]; field_simp; ring

example := komponenti_meta 20 (Real.pi / 6) 10 2 (20 * √3) 1 5 (10 * √3) 10 (by norm_num) (by norm_num)
  (by rw [Real.cos_pi_div_six]; ring) (by rw [Real.sin_pi_div_six]; norm_num) (by ring) (by norm_num)
  (by norm_num) (by norm_num)

/-- Met z višine h pod kotom α navzgor: na tleh je višina 0, vodoravno preleti D.
obrazec: »0 = h + v_0 \sin\alpha \, t - \tfrac{1}{2} g t^2«
obrazec: »D = v_0 \cos\alpha \, t« -/
theorem met_s_stolpa (v₀ α g t h y D vx vy : ℝ) (hx : vx = v₀ * Real.cos α) (hy : vy = v₀ * Real.sin α)
    (hD : D = vx * t) (h₁ : y = h + (vy * t - g * t ^ 2 / 2)) (h₀ : y = 0) :
    0 = h + v₀ * Real.sin α * t - 1 / 2 * g * t ^ 2 ∧ D = v₀ * Real.cos α * t := by
  rw [← hx, ← hy]
  exact ⟨by linarith, hD⟩

example := met_s_stolpa 20 (Real.pi / 6) 10 3 15 0 (30 * √3) (10 * √3) 10
  (by rw [Real.cos_pi_div_six]; ring) (by rw [Real.sin_pi_div_six]; norm_num) (by ring) (by norm_num) rfl

/-! ## Graf hitrosti -/

/-- Opravljena pot je ploščina pod grafom v(t) (v ≥ 0): hitrost je odvod poti, zato je razlika leg integral hitrosti.
obrazec: »s = \text{ploščina pod grafom } v(t)«
obrazec: »s = \text{ploščina pod grafom}« -/
theorem pot_je_ploscina (x v : ℝ → ℝ) (T : ℝ) (hx : ∀ t, HasDerivAt x (v t) t) (hv : Continuous v) :
    x T - x 0 = ∫ t in (0 : ℝ)..T, v t :=
  (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hx t) (hv.intervalIntegrable 0 T)).symm

example := pot_je_ploscina (fun t => t ^ 2) (fun t => 2 * t) 3 (fun t => by simpa using hasDerivAt_pow 2 t)
  (by fun_prop)

/-- Na odseku iz mirovanja je v₀ = 0 in pospešek a, na odseku s stalno hitrostjo je a = 0: obakrat s = v₀t + at²/2.
obrazec: »s = \tfrac{1}{2} a t^2 \text{ oz. } s = v t« -/
theorem pot_po_odsekih (a v t s₁ s₂ : ℝ) (h₁ : s₁ = 0 * t + a * t ^ 2 / 2) (h₂ : s₂ = v * t + 0 * t ^ 2 / 2) :
    s₁ = 1 / 2 * a * t ^ 2 ∧ s₂ = v * t := by
  constructor <;> linarith

example := pot_po_odsekih 2 5 3 9 15 (by norm_num) (by norm_num)

end Evklid.Generatorji.FizGibanje
