/-
vir: content/lessons/FIZ-SS-1/prosti-pad-in-navpicni-met.md
sha256: 820f3aad572b3beb351e473c834737d2e4596f8f1859ddea8b1c7a4d2d3e2c2b
Model: gibanje po navpični osi opišeta funkciji časa y (lega) in v (hitrost). `Giblje y v a v₀ y₀` pove natanko definicije: v je
odvod y, pospešek (odvod v) je ves čas a, v(0) = v₀, y(0) = y₀. Prosti pad: os navzdol, a = g, v₀ = 0, y₀ = 0 (y je globina h); met
navzgor: os navzgor, a = −g; met navzdol: os navzdol, a = g. Da telo pada s stalnim pospeškom g, je predpostavka (zračni upor
zanemarimo). Vse enačbe so izpeljane z odvodom (`v_t`, `y_t`). Ploščina pod grafom v(t) je integral. Količine so realna števila v m,
s, m/s, m/s², kg, N; enote so izpuščene. »≈« je dokazan z mejami (napaka največ pol zadnjega zapisanega mesta).
Ni v Leanu: izmerjene lege in vrednosti g (vhodni podatki), da resnična telesa padajo tako (poskusi, Luna, Galilei), meje modela in
hitrost padalca kot podatek, reakcijski čas in pasti pri zaznavanju, risbe, simulacije, navodila, postopek reševanja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.ProstiPadInNavpicniMet

/-- Gibanje po navpični osi s stalnim pospeškom a, začetno hitrostjo v₀ in začetno lego y₀. -/
structure Giblje (y v : ℝ → ℝ) (a v₀ y₀ : ℝ) : Prop where
  hitrost : ∀ t, HasDerivAt y (v t) t
  pospesek : ∀ t, HasDerivAt v a t
  zacetna_v : v 0 = v₀
  zacetna_y : y 0 = y₀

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
theorem odvod_y (c a v₀ t : ℝ) : HasDerivAt (fun t => c + v₀ * t + a * t ^ 2 / 2) (v₀ + a * t) t := by
  have h1 := ((hasDerivAt_id t).const_mul v₀).const_add c
  have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
  have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
  rw [h3]
  exact (h1.add h2).congr_deriv rfl

/-- Tako gibanje obstaja za vse a, v₀, y₀ (za dokaz izpolnljivosti predpostavk).
pomozno -/
theorem vzorec (a v₀ y₀ : ℝ) : Giblje (fun t => y₀ + v₀ * t + a * t ^ 2 / 2) (fun t => v₀ + a * t) a v₀ y₀ :=
  ⟨odvod_y y₀ a v₀, odvod_v a v₀, by simp, by simp⟩

/-- pomozno -/
theorem Giblje.v_t {y v : ℝ → ℝ} {a v₀ y₀ : ℝ} (h : Giblje y v a v₀ y₀) (t : ℝ) : v t = v₀ + a * t :=
  dolocena (f' := fun _ => a) h.pospesek (odvod_v a v₀) (by simp [h.zacetna_v]) t

/-- pomozno -/
theorem Giblje.y_t {y v : ℝ → ℝ} {a v₀ y₀ : ℝ} (h : Giblje y v a v₀ y₀) (t : ℝ) : y t = y₀ + v₀ * t + a * t ^ 2 / 2 :=
  dolocena (g := fun t => y₀ + v₀ * t + a * t ^ 2 / 2) h.hitrost
    (fun t => by rw [h.v_t t]; exact odvod_y _ a v₀ t) (by simp [h.zacetna_y]) t

/-- Ploščina pod v(t) od p do q je y(q) − y(p).
pomozno -/
theorem Giblje.ploscina {y v : ℝ → ℝ} {a v₀ y₀ : ℝ} (h : Giblje y v a v₀ y₀) (p q : ℝ) :
    ∫ u in p..q, v u = y q - y p :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h.hitrost u)
    ((continuous_iff_continuousAt.2 fun t => (h.pospesek t).continuousAt).intervalIntegrable _ _)

/-- pomozno -/
theorem koren {x b d : ℝ} (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) : |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith)).2 h2
  rw [abs_lt]; constructor <;> linarith

/-- Čas padca z višine h (g > 0, h ≥ 0, t ≥ 0).
pomozno -/
theorem cas_padca {g h t : ℝ} (hg : 0 < g) (hh : 0 ≤ h) (ht : 0 ≤ t) : h = g * t ^ 2 / 2 ↔ t = √(2 * h / g) := by
  rw [eq_comm (a := t), Real.sqrt_eq_iff_eq_sq (by positivity) ht, div_eq_iff hg.ne']
  constructor <;> intro H <;> linarith

local macro "ocena" : tactic => `(tactic| (rw [abs_lt]; constructor <;> norm_num))
local macro "kor" : tactic => `(tactic| exact koren (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-! ## Prosti pad -/

/-- Enačbi, ki ju uvod prikliče: veljata za vsako gibanje s stalnim pospeškom a (s je premik).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#ponovitev
besedilo: »Gre za enakomerno pospešeno gibanje, ki ga že poznaš ($v = v_0 + at$, $s = v_0 t + \dfrac{at^2}{2}$)« -/
theorem ponovitev (y v : ℝ → ℝ) (a v₀ y₀ t : ℝ) (h : Giblje y v a v₀ y₀) :
    v t = v₀ + a * t ∧ y t - y 0 = v₀ * t + a * t ^ 2 / 2 := by
  rw [h.v_t, h.y_t, h.zacetna_y]; exact ⟨rfl, by ring⟩

example := ponovitev _ _ 2 3 1 4 (vzorec 2 3 1)

/-- Razmiki med sosednjimi legami (v metrih). -/
noncomputable def razmik : Fin 4 → ℝ := ![0.049, 0.147, 0.245, 0.343]

/-- Razmiki, njihovo razmerje, razlike in povprečne hitrosti v desetinkah sekunde.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#razmiki
besedilo: »Razmiki med legami so $4{,}9$; $14{,}7$; $24{,}5$ in $34{,}3\,\text{cm}$, v razmerju $1 : 3 : 5 : 7$. Vsak je za $9{,}8\,\text{cm}$ daljši od prejšnjega. Povprečne hitrosti v zaporednih desetinkah so zato $0{,}49$; $1{,}47$; $2{,}45$ in $3{,}43\,\mathrm{m/s}$: vsaka je za $0{,}98\,\mathrm{m/s}$ večja od prejšnje.« -/
theorem razmiki : (∀ i : Fin 4, razmik i = (2 * (i : ℕ) + 1) * razmik 0) ∧
    (∀ i : Fin 3, razmik i.succ - razmik i.castSucc = 0.098) ∧
    (razmik 0 / 0.1 = 0.49 ∧ razmik 1 / 0.1 = 1.47 ∧ razmik 2 / 0.1 = 2.45 ∧ razmik 3 / 0.1 = 3.43) ∧
    ∀ i : Fin 3, razmik i.succ / 0.1 - razmik i.castSucc / 0.1 = 0.98 := by
  refine ⟨fun i => ?_, fun i => ?_, ?_, fun i => ?_⟩
  · fin_cases i <;> norm_num [razmik]
  · fin_cases i <;> norm_num [razmik]
  · norm_num [razmik]
  · fin_cases i <;> norm_num [razmik]

/-- Pospešek iz povprečnih hitrosti v katerih koli zaporednih desetinkah.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#pospesek-iz-posnetka
besedilo: »$$a = \frac{0{,}98\,\mathrm{m/s}}{0{,}1\,\text{s}} = 9{,}8\,\mathrm{\frac{m}{s^2}}$$« -/
theorem pospesek_iz_posnetka (i : Fin 3) :
    (razmik i.succ / 0.1 - razmik i.castSucc / 0.1) / 0.1 = 0.98 / 0.1 ∧ (0.98 / 0.1 : ℝ) = 9.8 := by
  rw [razmiki.2.2.2 i]; norm_num

/-- Hitrosti po 1, 2 in 3 s; prirastek v vsaki sekundi.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#vsako-sekundo
besedilo: »Hitrost padajočega telesa se torej vsako sekundo poveča za $9{,}81\,\mathrm{m/s}$: po $1\,\text{s}$ je $9{,}81\,\mathrm{m/s}$, po $2\,\text{s}$ $19{,}62\,\mathrm{m/s}$, po $3\,\text{s}$ $29{,}43\,\mathrm{m/s}$.« -/
theorem vsako_sekundo (y v : ℝ → ℝ) (h : Giblje y v 9.81 0 0) :
    (∀ t, v (t + 1) - v t = 9.81) ∧ v 1 = 9.81 ∧ v 2 = 19.62 ∧ v 3 = 29.43 := by
  simp only [h.v_t]
  exact ⟨fun t => by ring, by norm_num, by norm_num, by norm_num⟩

example := vsako_sekundo _ _ (vzorec 9.81 0 0)

/-- Natanko ti dve enačbi opisujeta gibanje z v₀ = 0 in a = g iz izhodišča.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#enacbe-pada
besedilo: »Iz enačb za enakomerno pospešeno gibanje z $v_0 = 0$ in $a = g$ dobimo:« -/
theorem enacbe_pada (h v : ℝ → ℝ) (g : ℝ) :
    Giblje h v g 0 0 ↔ (∀ t, v t = g * t) ∧ ∀ t, h t = g * t ^ 2 / 2 := by
  constructor
  · intro H
    exact ⟨fun t => by rw [H.v_t]; ring, fun t => by rw [H.y_t]; ring⟩
  · rintro ⟨h1, h2⟩
    have H := vzorec g 0 0
    have e1 : v = fun t => 0 + g * t := funext fun t => by rw [h1]; ring
    have e2 : h = fun t => 0 + 0 * t + g * t ^ 2 / 2 := funext fun t => by rw [h2]; ring
    rw [e1, e2]; exact H

/-- Hitrost in globina pri prostem padu.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#hitrost-in-globina
besedilo: »$$v = g\,t \qquad h = \frac{g\,t^2}{2}$$« -/
theorem hitrost_in_globina (h v : ℝ → ℝ) (g t : ℝ) (H : Giblje h v g 0 0) : v t = g * t ∧ h t = g * t ^ 2 / 2 :=
  ⟨((enacbe_pada h v g).1 H).1 t, ((enacbe_pada h v g).1 H).2 t⟩

example := hitrost_in_globina _ _ 9.81 2 (vzorec 9.81 0 0)

/-- Enačba brez časa.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#brez-casa
besedilo: »$$v^2 = 2\,g\,h$$« -/
theorem brez_casa (h v : ℝ → ℝ) (g t : ℝ) (H : Giblje h v g 0 0) : v t ^ 2 = 2 * g * h t := by
  rw [H.v_t, H.y_t]; ring

example := brez_casa _ _ 9.81 2 (vzorec 9.81 0 0)

/-- Globina je ploščina trikotnika pod grafom hitrosti z osnovnico t in višino v(t) = g·t.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#trikotnik
besedilo: »$$h = \frac{1}{2} \cdot t \cdot g\,t = \frac{g\,t^2}{2}$$« -/
theorem trikotnik (h v : ℝ → ℝ) (g t : ℝ) (H : Giblje h v g 0 0) :
    h t = ∫ u in (0 : ℝ)..t, v u ∧ ∫ u in (0 : ℝ)..t, v u = 1 / 2 * t * (g * t) ∧ 1 / 2 * t * (g * t) = g * t ^ 2 / 2 := by
  rw [H.ploscina, H.y_t, H.y_t]
  exact ⟨by ring, by ring, by ring⟩

example := trikotnik _ _ 9.81 2 (vzorec 9.81 0 0)

/-- Vrednosti s slike pri 3 s in 1,5 s; splošno: pol manjši čas da pol manjšo hitrost in četrtino poti. 44,145 in 14,715 sta
natanko na polovici zadnjega mesta, zato je meja z ≤.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#slika-tri-sekunde
besedilo: »Slika kaže $t = 3\,\text{s}$: hitrost je $29{,}43\,\mathrm{m/s}$, ploščina trikotnika pa $\dfrac{1}{2} \cdot 3 \cdot 29{,}43 \approx 44{,}15\,\text{m}$. V aplikaciji premakni drsnik s $3\,\text{s}$ na $1{,}5\,\text{s}$. Opazi: hitrost se razpolovi (na $14{,}72\,\mathrm{m/s}$), pot pa pade na četrtino (na $11{,}04\,\text{m}$), ker se trikotniku skrajšata osnovnica in višina.« -/
theorem slika_tri_sekunde (h v : ℝ → ℝ) (H : Giblje h v 9.81 0 0) :
    v 3 = 29.43 ∧ ∫ u in (0 : ℝ)..3, v u = 1 / 2 * 3 * 29.43 ∧ |(1 / 2 * 3 * 29.43 : ℝ) - 44.15| ≤ 0.005 ∧
      (∀ t, v (t / 2) = v t / 2 ∧ h (t / 2) = h t / 4) ∧ |v 1.5 - 14.72| ≤ 0.005 ∧ |h 1.5 - 11.04| < 0.005 := by
  rw [H.ploscina]
  simp only [H.v_t, H.y_t]
  refine ⟨by norm_num, by norm_num, ?_, fun t => ⟨by ring, by ring⟩, ?_, by ocena⟩ <;>
    (rw [abs_le]; constructor <;> norm_num)

example := slika_tri_sekunde _ _ (vzorec 9.81 0 0)

/-- Ravnilo pade 0,20 m: čas t ≥ 0 je √(0,40/9,81) ≈ 0,20 s, bližje 0,2 s kot 0,02 s ali 2 s; po 0,2 s je globina 19,6 cm.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#ravnilo
besedilo: »Bližje $0{,}2\,\text{s}$. Iz $h = \dfrac{g t^2}{2}$ sledi $t = \sqrt{\dfrac{2h}{g}} = \sqrt{\dfrac{0{,}40}{9{,}81}} \approx 0{,}20\,\text{s}$. Višino smo prej pretvorili v metre. Na sliki leg žogice to vidiš: po $0{,}2\,\text{s}$ je žogica $19{,}6\,\text{cm}$ niže.« -/
theorem ravnilo (h v : ℝ → ℝ) (H : Giblje h v 9.81 0 0) (t : ℝ) (ht : 0 ≤ t) (h20 : h t = 0.20) :
    t = √(2 * 0.20 / 9.81) ∧ t = √(0.40 / 9.81) ∧ |t - 0.20| < 0.005 ∧ |t - 0.2| < |t - 0.02| ∧ |t - 0.2| < |t - 2| ∧
      |100 * h 0.2 - 19.6| < 0.05 := by
  have h1 : t = √(2 * 0.20 / 9.81) := (cas_padca (by norm_num) (by norm_num) ht).1 (by rw [← h20, H.y_t]; ring)
  have h2 : t = √(0.40 / 9.81) := by rw [h1]; norm_num
  have h3 : |t - 0.20| < 0.005 := by rw [h2]; kor
  have h5 : |t - 0.2| < 0.005 := by convert h3 using 3; norm_num
  have h4 := abs_lt.1 h3
  norm_num at h4
  refine ⟨h1, h2, h3, ?_, ?_, by rw [H.y_t]; ocena⟩
  · rw [abs_of_pos (a := t - 0.02) (by norm_num; linarith)]; exact h5.trans (by norm_num; linarith)
  · rw [abs_of_neg (a := t - 2) (by linarith)]; exact h5.trans (by norm_num; linarith)

example := ravnilo _ _ (vzorec 9.81 0 0) (√(2 * 0.20 / 9.81)) (Real.sqrt_nonneg _)
  (by have := (cas_padca (g := 9.81) (h := 0.20) (t := √(2 * 0.20 / 9.81)) (by norm_num) (by norm_num) (Real.sqrt_nonneg _)).2 rfl
      linarith)

/-! ## Navpični met navzgor -/

/-- Isto gibanje, opisano z osjo navzgor namesto navzdol: predznak zamenjajo lega, hitrost in pospešek.
pomozno -/
theorem obrat {y v : ℝ → ℝ} {a v₀ y₀ : ℝ} (h : Giblje y v a v₀ y₀) :
    Giblje (fun t => -y t) (fun t => -v t) (-a) (-v₀) (-y₀) :=
  ⟨fun t => (h.hitrost t).neg, fun t => (h.pospesek t).neg, by simp [h.zacetna_v], by simp [h.zacetna_y]⟩

/-- Pospešek kaže navzdol z velikostjo g > 0: na osi navzdol je g; na osi navzgor (lega −y) je a = −g, torej negativen.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#pospesek-minus-g
besedilo: »Os $y$ zdaj usmerimo **navzgor**. Pospešek kaže navzdol, zato je $a = -g$:« -/
theorem pospesek_minus_g (y v : ℝ → ℝ) (g v₀ y₀ a : ℝ) (hg : 0 < g) (h : Giblje y v g v₀ y₀)
    (ha : ∀ t, HasDerivAt (fun t => -v t) a t) : a = -g ∧ a < 0 := by
  have := (ha 0).unique ((h.pospesek 0).neg)
  exact ⟨this, by linarith⟩

example := pospesek_minus_g _ _ 9.81 0 0 (-9.81) (by norm_num) (vzorec 9.81 0 0) (obrat (vzorec 9.81 0 0)).pospesek

/-- Hitrost pri metu navzgor.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#met-hitrost
besedilo: »$$v = v_0 - g\,t$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem met_hitrost (y v : ℝ → ℝ) (g v₀ t : ℝ) (h : Giblje y v (-g) v₀ 0) : v t = v₀ - g * t := by
  rw [h.v_t]; ring

example := met_hitrost _ _ 9.81 14 1 (vzorec (-9.81) 14 0)

/-- Lega pri metu navzgor.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#met-lega
besedilo: »$$y = v_0\,t - \frac{g\,t^2}{2}$$« -/
theorem met_lega (y v : ℝ → ℝ) (g v₀ t : ℝ) (h : Giblje y v (-g) v₀ 0) : y t = v₀ * t - g * t ^ 2 / 2 := by
  rw [h.y_t]; ring

example := met_lega _ _ 9.81 14 1 (vzorec (-9.81) 14 0)

/-- Lega izražena z oddaljenostjo od časa vzpona.
pomozno -/
theorem teme {y v : ℝ → ℝ} {g v₀ y₀ : ℝ} (hg : 0 < g) (h : Giblje y v (-g) v₀ y₀) (t : ℝ) :
    y t = y₀ + v₀ ^ 2 / (2 * g) - g / 2 * (t - v₀ / g) ^ 2 := by
  rw [h.y_t]; field_simp; ring

/-- Hitrost ves čas pada, je nič natanko v času v₀/g (tam je lega največja), potem pa je negativna in telo se spušča.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#potek-meta
besedilo: »Hitrost se najprej zmanjšuje, v vrhu postane $0$, nato pa telo pada nazaj (hitrost je negativna).« -/
theorem potek_meta (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    StrictAnti v ∧ v (v₀ / g) = 0 ∧ (∀ t, y t ≤ y (v₀ / g)) ∧
      ∀ t s, v₀ / g < t → t < s → v t < 0 ∧ y s < y t := by
  refine ⟨fun a b hab => ?_, ?_, fun t => ?_, fun t s h1 h2 => ⟨?_, ?_⟩⟩
  · rw [h.v_t, h.v_t]; nlinarith
  · rw [h.v_t]; field_simp; ring
  · rw [teme hg h, teme hg h (v₀ / g)]; nlinarith [sq_nonneg (t - v₀ / g)]
  · rw [div_lt_iff₀ hg] at h1; rw [h.v_t]; linarith
  · rw [teme hg h, teme hg h t]
    nlinarith [mul_pos hg (mul_pos (sub_pos.2 h2) (by linarith : 0 < s - v₀ / g + (t - v₀ / g)))]

example := potek_meta _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)
example := (potek_meta _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)).2.2.2 2 3 (by norm_num) (by norm_num)

/-- Naklon grafa v(t) je povsod −9,81; v vsaki sekundi se hitrost zmanjša za 9,81, tudi ko je negativna.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#naklon
besedilo: »Naklon premice je povsod enak, $-g$: hitrost se vsako sekundo zmanjša za $9{,}81\,\mathrm{m/s}$, tudi ko je že negativna.« -/
theorem naklon (y v : ℝ → ℝ) (v₀ : ℝ) (h : Giblje y v (-9.81) v₀ 0) :
    (∀ t, deriv v t = -9.81) ∧ ∀ t, v (t + 1) = v t - 9.81 :=
  ⟨fun t => (h.pospesek t).deriv, fun t => by rw [h.v_t, h.v_t]; ring⟩

example := naklon _ _ 14 (vzorec (-9.81) 14 0)

/-- Hitrost je nič natanko v času vzpona.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#cas-vzpona-pogoj
besedilo: »**5. Najvišja točka.** V vrhu je $v = 0$. Iz $0 = v_0 - g\,t$ dobimo čas vzpona:« -/
theorem cas_vzpona_pogoj (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : g ≠ 0) (h : Giblje y v (-g) v₀ 0) :
    (v t = 0 ↔ 0 = v₀ - g * t) ∧ (0 = v₀ - g * t ↔ t = v₀ / g) := by
  rw [h.v_t, eq_div_iff hg]
  exact ⟨by constructor <;> intro H <;> linarith, by constructor <;> intro H <;> linarith⟩

example := cas_vzpona_pogoj _ _ 9.81 14 1 (by norm_num) (vzorec (-9.81) 14 0)

/-- Lega je največja natanko v času v₀/g.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#cas-vzpona
besedilo: »$$t_\text{vrh} = \frac{v_0}{g}$$« -/
theorem cas_vzpona (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    (∀ s, y s ≤ y t) ↔ t = v₀ / g := by
  constructor
  · intro H
    have := H (v₀ / g)
    rw [teme hg h, teme hg h t] at this
    have h1 : (t - v₀ / g) ^ 2 ≤ 0 := by
      by_contra hc
      nlinarith [mul_pos hg (not_le.1 hc)]
    linarith [pow_eq_zero_iff (two_ne_zero) |>.1 (le_antisymm h1 (sq_nonneg _))]
  · rintro rfl
    exact (potek_meta y v g v₀ hg h).2.2.1

example := cas_vzpona _ _ 9.81 14 1 (by norm_num) (vzorec (-9.81) 14 0)

/-- Čas vzpona, vstavljen v enačbo za y.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#najvecja-visina-vstavljeno
besedilo: »$$h_\text{max} = v_0 \cdot \frac{v_0}{g} - \frac{g}{2} \cdot \frac{v_0^2}{g^2}$$« -/
theorem najvecja_visina_vstavljeno (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : g ≠ 0) (h : Giblje y v (-g) v₀ 0) :
    y (v₀ / g) = v₀ * (v₀ / g) - g / 2 * (v₀ ^ 2 / g ^ 2) := by
  rw [h.y_t]; field_simp; ring

example := najvecja_visina_vstavljeno _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)

/-- Okrajšava; to je res največja lega.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#najvecja-visina
besedilo: »$$h_\text{max} = \frac{v_0^2}{g} - \frac{v_0^2}{2g} = \frac{v_0^2}{2g}$$« -/
theorem najvecja_visina (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    IsGreatest (Set.range y) (v₀ ^ 2 / g - v₀ ^ 2 / (2 * g)) ∧ v₀ ^ 2 / g - v₀ ^ 2 / (2 * g) = v₀ ^ 2 / (2 * g) := by
  have e : v₀ ^ 2 / g - v₀ ^ 2 / (2 * g) = v₀ ^ 2 / (2 * g) := by field_simp; ring
  refine ⟨⟨⟨v₀ / g, ?_⟩, ?_⟩, e⟩
  · rw [teme hg h, e]; ring
  · rintro _ ⟨t, rfl⟩
    rw [teme hg h, e]; nlinarith [mul_nonneg hg.le (sq_nonneg (t - v₀ / g))]

example := najvecja_visina _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)

/-- Met s 14 m/s: ploščini nad osjo in pod osjo sta nasprotno enaki, premik je 0, vsota velikosti (pot) je 20 m.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#ploscini-meta
besedilo: »Isto pove graf $v(t)$ zgoraj: višina je ploščina trikotnika nad osjo $t$, $\dfrac{1}{2} \cdot 1{,}43 \cdot 14 \approx 10\,\text{m}$. Trikotnik pod osjo je enako velik: žoga se za $10\,\text{m}$ spusti. Premik je zato $0$, prepotovana pot pa $20\,\text{m}$.« -/
theorem ploscini_meta (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 14 0) :
    |(1 / 2 * 1.43 * 14 : ℝ) - 10| < 0.05 ∧ |(∫ u in (0 : ℝ)..14 / 9.81, v u) - 10| < 0.05 ∧
      ∫ u in (14 / 9.81 : ℝ)..2 * 14 / 9.81, v u = -∫ u in (0 : ℝ)..14 / 9.81, v u ∧ y (2 * 14 / 9.81) - y 0 = 0 ∧
      |(|∫ u in (0 : ℝ)..14 / 9.81, v u| + |∫ u in (14 / 9.81 : ℝ)..2 * 14 / 9.81, v u|) - 20| < 0.05 := by
  have e : ∫ u in (14 / 9.81 : ℝ)..2 * 14 / 9.81, v u = -∫ u in (0 : ℝ)..14 / 9.81, v u := by
    rw [h.ploscina, h.ploscina]; simp only [h.y_t]; norm_num
  refine ⟨by ocena, ?_, e, ?_, ?_⟩
  · rw [h.ploscina]; simp only [h.y_t]; ocena
  · simp only [h.y_t]; norm_num
  · rw [e, abs_neg, h.ploscina]; simp only [h.y_t]
    rw [abs_of_pos (a := (0 + 14 * (14 / 9.81) + -9.81 * (14 / 9.81) ^ 2 / 2 - (0 + 14 * 0 + -9.81 * 0 ^ 2 / 2) : ℝ)) (by norm_num)]
    ocena

example := ploscini_meta _ _ (vzorec (-9.81) 14 0)

/-- Vrh pri v₀ = 14 (največja lega).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#vrh-na-grafu
besedilo: »Pri $v_0 = 14\,\mathrm{m/s}$ je vrh po $1{,}43\,\text{s}$ na višini $9{,}99\,\text{m}$« -/
theorem vrh_na_grafu (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 14 0) (t : ℝ) (ht : ∀ s, y s ≤ y t) :
    |t - 1.43| < 0.005 ∧ |y t - 9.99| < 0.005 := by
  rw [(cas_vzpona y v 9.81 14 t (by norm_num) h).1 ht, h.y_t]
  exact ⟨by ocena, by ocena⟩

example := vrh_na_grafu _ _ (vzorec (-9.81) 14 0) (14 / 9.81)
  ((cas_vzpona _ _ 9.81 14 _ (by norm_num) (vzorec (-9.81) 14 0)).2 rfl)

/-- Dvakratna začetna hitrost: dvakraten čas vzpona, štirikratna višina, splošno in za 10 in 20 m/s.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#dvakratna-hitrost
besedilo: »pri dvakratni začetni hitrosti pride vrh dvakrat pozneje (po $1{,}02\,\text{s}$ in po $2{,}04\,\text{s}$), višina pa je štirikrat večja ($5{,}10\,\text{m}$ in $20{,}39\,\text{m}$), ker je v enačbi $v_0^2$.« -/
theorem dvakratna_hitrost (y₁ v₁ y₂ v₂ : ℝ → ℝ) (g v₀ : ℝ) (hg : g ≠ 0) (h₁ : Giblje y₁ v₁ (-g) v₀ 0)
    (h₂ : Giblje y₂ v₂ (-g) (2 * v₀) 0) :
    2 * v₀ / g = 2 * (v₀ / g) ∧ y₂ (2 * v₀ / g) = 4 * y₁ (v₀ / g) ∧
      |(10 / 9.81 : ℝ) - 1.02| < 0.005 ∧ |(20 / 9.81 : ℝ) - 2.04| < 0.005 ∧
      |(10 ^ 2 / (2 * 9.81) : ℝ) - 5.10| < 0.005 ∧ |(20 ^ 2 / (2 * 9.81) : ℝ) - 20.39| < 0.005 := by
  refine ⟨by ring, ?_, by ocena, by ocena, by ocena, by ocena⟩
  rw [h₁.y_t, h₂.y_t]; field_simp; ring

example := dvakratna_hitrost _ _ _ _ 9.81 10 (by norm_num) (vzorec (-9.81) 10 0) (vzorec (-9.81) (2 * 10) 0)

/-- Simetrija: enaka lega s sekund pred vrhom in po njem; na izhodišču je telo natanko ob 0 in 2v₀/g; tam je hitrost −v₀.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#simetrija
besedilo: »Parabola je simetrična. Čas vzpona je enak času padanja nazaj na isto višino. Celoten let do vrnitve na izhodišče traja $\dfrac{2v_0}{g}$. Ob vrnitvi je hitrost po velikosti enaka $v_0$, usmerjena navzdol.« -/
theorem simetrija (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (hv : 0 < v₀) (h : Giblje y v (-g) v₀ 0) :
    (∀ s, y (v₀ / g - s) = y (v₀ / g + s)) ∧ (∀ t, y t = 0 ↔ t = 0 ∨ t = 2 * v₀ / g) ∧
      2 * v₀ / g - v₀ / g = v₀ / g ∧ v (2 * v₀ / g) = -v₀ ∧ |v (2 * v₀ / g)| = v₀ := by
  have e : v (2 * v₀ / g) = -v₀ := by rw [h.v_t]; field_simp; ring
  refine ⟨fun s => ?_, fun t => ?_, by ring, e, by rw [e, abs_neg, abs_of_pos hv]⟩
  · rw [teme hg h, teme hg h (v₀ / g + s)]; ring
  · rw [h.y_t, eq_div_iff hg.ne']
    constructor
    · intro H
      have : t * (t * g - 2 * v₀) = 0 := by linarith
      rcases mul_eq_zero.1 this with h1 | h1
      · exact .inl h1
      · exact .inr (by linarith)
    · rintro (rfl | H)
      · ring
      · linear_combination -(t / 2) * H

example := simetrija _ _ 9.81 14 (by norm_num) (by norm_num) (vzorec (-9.81) 14 0)

/-- V vrhu (največja lega) je hitrost nič, pospešek pa −g ≠ 0.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#pospesek-v-vrhu
besedilo: »V vrhu ima telo hitrost nič, pospešek pa ne.« -/
theorem pospesek_v_vrhu (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) (ht : ∀ s, y s ≤ y t) :
    v t = 0 ∧ deriv v t = -g ∧ deriv v t ≠ 0 := by
  rw [(cas_vzpona y v g v₀ t hg h).1 ht, (h.pospesek _).deriv]
  exact ⟨(potek_meta y v g v₀ hg h).2.1, rfl, neg_ne_zero.2 hg.ne'⟩

example := pospesek_v_vrhu _ _ 9.81 14 (14 / 9.81) (by norm_num) (vzorec (-9.81) 14 0)
  ((cas_vzpona _ _ 9.81 14 _ (by norm_num) (vzorec (-9.81) 14 0)).2 rfl)

/-- Tabela predznakov: y, v z osjo navzgor, −y, −v z osjo navzdol, met navzgor z v₀ > 0. Pospešek ∓g; pri dviganju (pred vrhom)
v > 0, −v < 0; pri padanju obratno; pod izhodiščem y < 0, −y > 0.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#tabela-predznakov
besedilo: »| pospešek | $-g$ | $+g$ | | hitrost pri dviganju | pozitivna | negativna | | hitrost pri padanju | negativna | pozitivna | | lega pod izhodiščem | negativna | pozitivna |« -/
theorem tabela_predznakov (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    (∀ t, deriv v t = -g ∧ deriv (fun s => -v s) t = g) ∧ (∀ t < v₀ / g, 0 < v t ∧ -v t < 0) ∧
      (∀ t > v₀ / g, v t < 0 ∧ 0 < -v t) ∧ ∀ t, y t < y 0 → y t < 0 ∧ 0 < -y t := by
  refine ⟨fun t => ⟨(h.pospesek t).deriv, by simpa using ((h.pospesek t).neg).deriv⟩, fun t ht => ?_, fun t ht => ?_,
    fun t ht => ?_⟩
  · rw [lt_div_iff₀ hg] at ht; rw [h.v_t]; constructor <;> linarith
  · rw [gt_iff_lt, div_lt_iff₀ hg] at ht; rw [h.v_t]; constructor <;> linarith
  · rw [h.zacetna_y] at ht; exact ⟨ht, by linarith⟩

example := tabela_predznakov _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)
example := (tabela_predznakov _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)).2.1 1 (by norm_num)
example := (tabela_predznakov _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)).2.2.2 3 (by norm_num)

/-- Met navzdol, os navzdol.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#met-navzdol
besedilo: »Če telo vržemo navzdol z začetno hitrostjo $v_0$ (navpični met navzdol), os usmerimo navzdol in oba člena seštevamo: $v = v_0 + g\,t$, $h = v_0\,t + \dfrac{g\,t^2}{2}$.« -/
theorem met_navzdol (h v : ℝ → ℝ) (g v₀ t : ℝ) (H : Giblje h v g v₀ 0) :
    v t = v₀ + g * t ∧ h t = v₀ * t + g * t ^ 2 / 2 := by
  rw [H.v_t, H.y_t]; exact ⟨rfl, by ring⟩

example := met_navzdol _ _ 9.81 5 2 (vzorec 9.81 5 0)

/-- Kamen z mostu; brez v₀ bi dobil 19,62 m.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#kamen-z-mostu
besedilo: »($v = 5 + 9{,}81 \cdot 2 = 24{,}62\,\mathrm{m/s}$, $h = 5 \cdot 2 + 4{,}905 \cdot 2^2 = 29{,}62\,\text{m}$. Kdor pozabi $v_0$, dobi le $19{,}62\,\text{m}$.)« -/
theorem kamen_z_mostu (h v h' v' : ℝ → ℝ) (H : Giblje h v 9.81 5 0) (H' : Giblje h' v' 9.81 0 0) :
    v 2 = 5 + 9.81 * 2 ∧ v 2 = 24.62 ∧ h 2 = 5 * 2 + 4.905 * 2 ^ 2 ∧ h 2 = 29.62 ∧ h' 2 = 19.62 := by
  simp only [H.v_t, H.y_t, H'.y_t]; norm_num

example := kamen_z_mostu _ _ _ _ (vzorec 9.81 5 0) (vzorec 9.81 0 0)

/-! ## Rešeni primeri -/

/-- Obrazec Primera 1 (g > 0, h ≥ 0, t ≥ 0): telo je na globini h natanko po √(2h/g); takrat velja v² = 2gh.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#obrazec-stolp
besedilo: »Prosti pad: iz $h = \dfrac{g t^2}{2}$ sledi $t = \sqrt{\dfrac{2h}{g}}$; nato $v = g\,t$ (preverjanje: $v^2 = 2\,g\,h$)« -/
theorem obrazec_stolp (y v : ℝ → ℝ) (g h t : ℝ) (hg : 0 < g) (hh : 0 ≤ h) (ht : 0 ≤ t) (H : Giblje y v g 0 0) :
    (h = g * t ^ 2 / 2 ↔ t = √(2 * h / g)) ∧ (y t = h ↔ t = √(2 * h / g)) ∧ v t = g * t ∧ (y t = h → v t ^ 2 = 2 * g * h) := by
  refine ⟨cas_padca hg hh ht, ?_, by rw [H.v_t]; ring, ?_⟩
  · rw [← cas_padca hg hh ht, H.y_t]; constructor <;> intro e <;> linarith
  · rintro rfl; exact brez_casa y v g t H

example := obrazec_stolp _ _ 9.81 10 1 (by norm_num) (by norm_num) (by norm_num) (vzorec 9.81 0 0)
example := (obrazec_stolp _ _ 2 1 1 (by norm_num) (by norm_num) (by norm_num) (vzorec 2 0 0)).2.2.2 (by norm_num)

/-- Primer 1, 1. korak: iz znane višine izrazimo čas.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stolp-izrazimo
besedilo: »zato iz $h = \dfrac{g t^2}{2}$ izrazimo čas.« -/
theorem stolp_izrazimo (g h t : ℝ) (hg : 0 < g) (hh : 0 ≤ h) (ht : 0 ≤ t) :
    (h = g * t ^ 2 / 2 ↔ t ^ 2 = 2 * h / g) ∧ (t ^ 2 = 2 * h / g ↔ t = √(2 * h / g)) := by
  have h1 : h = g * t ^ 2 / 2 ↔ t ^ 2 = 2 * h / g := by
    rw [eq_div_iff hg.ne']; constructor <;> intro e <;> linarith
  exact ⟨h1, h1.symm.trans (cas_padca hg hh ht)⟩

example := stolp_izrazimo 9.81 10 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stolp-cas
besedilo: »Vstavimo: $t = \sqrt{\dfrac{2 \cdot 10}{9{,}81}} \approx \sqrt{2{,}039} \approx 1{,}43\,\text{s}$.« -/
theorem stolp_cas (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v 9.81 0 0) (h10 : y t = 10) :
    t = √(2 * 10 / 9.81) ∧ |(2 * 10 / 9.81 : ℝ) - 2.039| < 0.0005 ∧ |√2.039 - 1.43| < 0.005 ∧ |t - 1.43| < 0.005 := by
  have e := ((obrazec_stolp y v 9.81 10 t (by norm_num) (by norm_num) ht H).2.1).1 h10
  exact ⟨e, by ocena, by kor, by rw [e]; kor⟩

/-- Skakalka pride na globino 10 m (priča za izpolnljivost).
pomozno -/
theorem prica_stolp : (fun t : ℝ => 0 + 0 * t + 9.81 * t ^ 2 / 2) (√(2 * 10 / 9.81)) = 10 :=
  (obrazec_stolp _ _ 9.81 10 _ (by norm_num) (by norm_num) (Real.sqrt_nonneg _) (vzorec 9.81 0 0)).2.1.2 rfl

example := stolp_cas _ _ _ (Real.sqrt_nonneg _) (vzorec 9.81 0 0) prica_stolp

/-- Primer 1, 3. korak: hitrost z zaokroženim časom in z natančnim.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stolp-hitrost
besedilo: »Hitrost raste enakomerno, zato $v = g\,t = 9{,}81 \cdot 1{,}43 \approx 14{,}0\,\mathrm{m/s}$.« -/
theorem stolp_hitrost (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v 9.81 0 0) (h10 : y t = 10) :
    v t = 9.81 * t ∧ |(9.81 * 1.43 : ℝ) - 14.0| < 0.05 ∧ |v t - 14.0| < 0.05 := by
  have e := (stolp_cas y v t ht H h10).1
  have h1 : v t = 9.81 * t := by rw [H.v_t]; ring
  have h2 : |t - 1.428| < 0.0005 := by rw [e]; kor
  have h3 := abs_lt.1 h2
  norm_num at h3
  refine ⟨h1, by ocena, ?_⟩
  rw [h1, abs_lt]; constructor <;> norm_num <;> linarith

example := stolp_hitrost _ _ _ (Real.sqrt_nonneg _) (vzorec 9.81 0 0) prica_stolp

/-- Primer 1, 4. korak: preizkus brez časa.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stolp-preizkus
besedilo: »Preverimo brez časa: $v^2 = 2 \cdot 9{,}81 \cdot 10 = 196{,}2$, $\sqrt{196{,}2} \approx 14{,}0\,\mathrm{m/s}$.« -/
theorem stolp_preizkus (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v 9.81 0 0) (h10 : y t = 10) :
    v t ^ 2 = 2 * 9.81 * 10 ∧ (2 * 9.81 * 10 : ℝ) = 196.2 ∧ v t = √196.2 ∧ |√196.2 - 14.0| < 0.05 := by
  have h1 := brez_casa y v 9.81 t H
  rw [h10] at h1
  refine ⟨h1, by norm_num, ?_, by kor⟩
  rw [eq_comm, Real.sqrt_eq_iff_eq_sq (by norm_num) (by rw [H.v_t]; positivity), h1]; norm_num

example := stolp_preizkus _ _ _ (Real.sqrt_nonneg _) (vzorec 9.81 0 0) prica_stolp

/-- Primer 1, odgovor; hitrost v km/h je 3,6-kratnik hitrosti v m/s.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stolp-odgovor
besedilo: »skakalka pada približno $1{,}4\,\text{s}$ in prileti v vodo s hitrostjo približno $14\,\mathrm{m/s}$, to je okoli $50\,\mathrm{km/h}$.« -/
theorem stolp_odgovor (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v 9.81 0 0) (h10 : y t = 10) :
    |t - 1.4| < 0.05 ∧ |v t - 14| < 0.05 ∧ |3.6 * v t - 50| < 0.5 := by
  have h1 := abs_lt.1 (stolp_cas y v t ht H h10).2.2.2
  have h2 : |v t - 14.01| < 0.01 := by
    rw [(stolp_preizkus y v t ht H h10).2.2.1]; kor
  have h3 := abs_lt.1 h2
  norm_num at h1 h3
  refine ⟨?_, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num <;> linarith)

example := stolp_odgovor _ _ _ (Real.sqrt_nonneg _) (vzorec 9.81 0 0) prica_stolp

/-- Obrazec Primera 2: čas vzpona, največja višina, celoten let.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#obrazec-zoga
besedilo: »$t_\text{vrh} = \dfrac{v_0}{g}$, $h_\text{max} = \dfrac{v_0^2}{2g}$, celoten let traja $2\,t_\text{vrh}$ (preverjanje: $y = v_0\,t - \dfrac{g t^2}{2}$)« -/
theorem obrazec_zoga (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    (∀ t, v t = 0 ↔ t = v₀ / g) ∧ IsGreatest (Set.range y) (v₀ ^ 2 / (2 * g)) ∧ y (2 * (v₀ / g)) = 0 ∧
      ∀ t, y t = v₀ * t - g * t ^ 2 / 2 := by
  refine ⟨fun t => ?_, ?_, ?_, fun t => met_lega y v g v₀ t h⟩
  · have := cas_vzpona_pogoj y v g v₀ t hg.ne' h
    exact this.1.trans this.2
  · have := najvecja_visina y v g v₀ hg h
    rw [← this.2]; exact this.1
  · rw [h.y_t]; field_simp; ring

example := obrazec_zoga _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)

/-- Primer 2, 1. korak.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#zoga-cas
besedilo: »V vrhu je $v = 0$. Čas vzpona: $t_\text{vrh} = \dfrac{v_0}{g} = \dfrac{14{,}0}{9{,}81} \approx 1{,}43\,\text{s}$.« -/
theorem zoga_cas (y v : ℝ → ℝ) (t : ℝ) (h : Giblje y v (-9.81) 14.0 0) (ht : v t = 0) :
    t = 14.0 / 9.81 ∧ |t - 1.43| < 0.005 := by
  have e := ((obrazec_zoga y v 9.81 14.0 (by norm_num) h).1 t).1 ht
  exact ⟨e, by rw [e]; ocena⟩

example := zoga_cas _ _ (14.0 / 9.81) (vzorec (-9.81) 14.0 0) (by norm_num)

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#zoga-visina
besedilo: »Višina: $h_\text{max} = \dfrac{v_0^2}{2g} = \dfrac{14{,}0^2}{2 \cdot 9{,}81} = \dfrac{196}{19{,}62} \approx 9{,}99\,\text{m}$.« -/
theorem zoga_visina (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 14.0 0) :
    IsGreatest (Set.range y) (14.0 ^ 2 / (2 * 9.81)) ∧ (14.0 ^ 2 / (2 * 9.81) : ℝ) = 196 / 19.62 ∧
      |(196 / 19.62 : ℝ) - 9.99| < 0.005 :=
  ⟨(obrazec_zoga y v 9.81 14.0 (by norm_num) h).2.1, by norm_num, by ocena⟩

example := zoga_visina _ _ (vzorec (-9.81) 14.0 0)

/-- Primer 2, 3. korak: od vrha do vrnitve preteče enak čas kot do vrha.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#zoga-vrnitev
besedilo: »Čas padanja nazaj je enak času vzpona, zato je skupni čas $\dfrac{2 v_0}{g} = \dfrac{28{,}0}{9{,}81} \approx 2{,}85\,\text{s}$ (računamo z nezaokroženim časom vzpona).« -/
theorem zoga_vrnitev (y v : ℝ → ℝ) (t : ℝ) (h : Giblje y v (-9.81) 14.0 0) (ht : t ≠ 0) (h0 : y t = 0) :
    t - 14.0 / 9.81 = 14.0 / 9.81 ∧ t = 2 * 14.0 / 9.81 ∧ (2 * 14.0 / 9.81 : ℝ) = 28.0 / 9.81 ∧ |t - 2.85| < 0.005 := by
  have e := (((simetrija y v 9.81 14.0 (by norm_num) (by norm_num) h).2.1 t).1 h0).resolve_left ht
  refine ⟨by rw [e]; norm_num, e, by norm_num, by rw [e]; ocena⟩

example := zoga_vrnitev _ _ (2 * 14.0 / 9.81) (vzorec (-9.81) 14.0 0) (by norm_num) (by norm_num)

/-- Primer 2, 4. korak: 39,8409 ≈ 39,84, razlika 0,0591 ≈ 0,06; odstopanje od 0 je manjše od 0,1 m.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#zoga-preizkus
besedilo: »Preverimo z enačbo za višino ob $t = 2{,}85\,\text{s}$: $14{,}0 \cdot 2{,}85 - 4{,}905 \cdot 2{,}85^2 \approx 39{,}90 - 39{,}84 = 0{,}06\,\text{m} \approx 0$.« -/
theorem zoga_preizkus (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 14.0 0) :
    y 2.85 = 14.0 * 2.85 - 4.905 * 2.85 ^ 2 ∧ (14.0 * 2.85 : ℝ) = 39.90 ∧ |(4.905 * 2.85 ^ 2 : ℝ) - 39.84| < 0.005 ∧
      (39.90 - 39.84 : ℝ) = 0.06 ∧ |y 2.85 - 0.06| < 0.005 ∧ |y 2.85 - 0| < 0.1 := by
  rw [h.y_t]
  exact ⟨by norm_num, by norm_num, by ocena, by norm_num, by ocena, by ocena⟩

example := zoga_preizkus _ _ (vzorec (-9.81) 14.0 0)

/-- Primer 2, odgovor.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#zoga-odgovor
besedilo: »žoga poleti približno $10{,}0\,\text{m}$ visoko, vrh doseže po $1{,}43\,\text{s}$ in se vrne po $2{,}85\,\text{s}$.« -/
theorem zoga_odgovor (y v : ℝ → ℝ) (t₁ t₂ : ℝ) (h : Giblje y v (-9.81) 14.0 0) (h1 : v t₁ = 0) (h2 : t₂ ≠ 0)
    (h3 : y t₂ = 0) : (∀ t, y t ≤ y t₁) ∧ |y t₁ - 10.0| < 0.05 ∧ |t₁ - 1.43| < 0.005 ∧ |t₂ - 2.85| < 0.005 := by
  have e := zoga_cas y v t₁ h h1
  refine ⟨(cas_vzpona y v 9.81 14.0 t₁ (by norm_num) h).2 e.1, ?_, e.2, (zoga_vrnitev y v t₂ h h2 h3).2.2.2⟩
  rw [e.1, h.y_t]; ocena

example := zoga_odgovor _ _ (14.0 / 9.81) (2 * 14.0 / 9.81) (vzorec (-9.81) 14.0 0) (by norm_num) (by norm_num) (by norm_num)

/-- Vzpon je padanje, gledano nazaj v času: met z v₀ ≥ 0 doseže višino h natanko tedaj, ko padec s h da hitrost v₀; za
14 m/s in 10 m se števili ujemata na zapisana mesta.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#vzpon-in-padec
besedilo: »Žoga, vržena s $14\,\mathrm{m/s}$, se dvigne $10\,\text{m}$; telo, ki pade $10\,\text{m}$, doseže $14\,\mathrm{m/s}$. Vzpon je padanje, gledano nazaj v času.« -/
theorem vzpon_in_padec (g v₀ h : ℝ) (hg : 0 < g) (hv : 0 ≤ v₀) (hh : 0 ≤ h) :
    (v₀ ^ 2 / (2 * g) = h ↔ √(2 * g * h) = v₀) ∧ |(14 ^ 2 / (2 * 9.81) : ℝ) - 10| < 0.05 ∧ |√(2 * 9.81 * 10) - 14| < 0.05 ∧
      ∀ y v : ℝ → ℝ, Giblje y v (-g) v₀ 0 → ∀ s, y (v₀ / g - s) = v₀ ^ 2 / (2 * g) - g * s ^ 2 / 2 := by
  refine ⟨?_, by ocena, by kor, fun y v H s => by rw [teme hg H]; ring⟩
  rw [Real.sqrt_eq_iff_eq_sq (by positivity) hv, div_eq_iff (by positivity)]
  constructor <;> intro e <;> linarith

example := vzpon_in_padec 9.81 14 10 (by norm_num) (by norm_num) (by norm_num)
example := (vzpon_in_padec 9.81 14 10 (by norm_num) (by norm_num) (by norm_num)).2.2.2 _ _ (vzorec (-9.81) 14 0)

/-- Met z višine y₀ > 0 navzgor (v₀ ≥ 0): na tleh je po t ≥ 0 natanko tedaj, ko je t = t₁ + t₂.
pomozno -/
theorem met_z_roba {y v : ℝ → ℝ} {g v₀ y₀ t : ℝ} (hg : 0 < g) (hv : 0 ≤ v₀) (hy : 0 < y₀) (ht : 0 ≤ t)
    (H : Giblje y v (-g) v₀ y₀) : y t = 0 ↔ t = v₀ / g + √(2 * (y₀ + v₀ ^ 2 / (2 * g)) / g) := by
  have hs : √(2 * (y₀ + v₀ ^ 2 / (2 * g)) / g) ^ 2 = 2 * (y₀ + v₀ ^ 2 / (2 * g)) / g := Real.sq_sqrt (by positivity)
  have hlt : v₀ / g < √(2 * (y₀ + v₀ ^ 2 / (2 * g)) / g) := by
    rw [Real.lt_sqrt (by positivity)]
    have : 2 * (y₀ + v₀ ^ 2 / (2 * g)) / g = (v₀ / g) ^ 2 + 2 * y₀ / g := by field_simp; ring
    rw [this]; linarith [(by positivity : 0 < 2 * y₀ / g)]
  generalize √(2 * (y₀ + v₀ ^ 2 / (2 * g)) / g) = s at hs hlt ⊢
  have hs' : y₀ + v₀ ^ 2 / (2 * g) = g / 2 * s ^ 2 := by rw [hs]; field_simp
  rw [teme hg H, hs']
  constructor
  · intro e
    have : (t - v₀ / g - s) * (t - v₀ / g + s) = 0 := by
      have h2 : g * ((t - v₀ / g - s) * (t - v₀ / g + s)) = 0 := by linarith
      exact (mul_eq_zero.1 h2).resolve_left hg.ne'
    rcases mul_eq_zero.1 this with h1 | h1 <;> linarith
  · rintro rfl; ring

/-- Obrazec Primera 3 (y₀ > 0, v₀ ≥ 0, t ≥ 0): čas do tal je čas vzpona + čas padca z višine h = y₀ + dvig; hitrost ob tleh je −g·t₂;
preizkus brez časa velja ves čas (s = y(t) − y₀).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#obrazec-rob
besedilo: »Vzpon: $t_1 = \dfrac{v_0}{g}$, dvig $\dfrac{v_0^2}{2g}$. Prosti pad z vrha: $t_2 = \sqrt{\dfrac{2h}{g}}$, $v = g\,t_2$. Skupaj: $t = t_1 + t_2$ (preverjanje: $v^2 = v_0^2 + 2as$)« -/
theorem obrazec_rob (y v : ℝ → ℝ) (g v₀ y₀ t : ℝ) (hg : 0 < g) (hv : 0 ≤ v₀) (hy : 0 < y₀) (ht : 0 ≤ t)
    (H : Giblje y v (-g) v₀ y₀) (h0 : y t = 0) :
    v (v₀ / g) = 0 ∧ y (v₀ / g) = y₀ + v₀ ^ 2 / (2 * g) ∧ t = v₀ / g + √(2 * (y (v₀ / g)) / g) ∧
      v t = -(g * √(2 * (y (v₀ / g)) / g)) ∧ ∀ s, v s ^ 2 = v₀ ^ 2 + 2 * (-g) * (y s - y₀) := by
  have e2 : y (v₀ / g) = y₀ + v₀ ^ 2 / (2 * g) := by rw [teme hg H]; ring
  have e3 := (met_z_roba hg hv hy ht H).1 h0
  rw [e2]
  refine ⟨by rw [H.v_t]; field_simp; ring, rfl, e3, ?_, fun s => by rw [H.v_t, H.y_t]; ring⟩
  rw [H.v_t]; generalize √(2 * (y₀ + v₀ ^ 2 / (2 * g)) / g) = s at e3 ⊢
  rw [e3]; field_simp; ring

/-- Kamen s 25 m pade na tla (priča za izpolnljivost).
pomozno -/
theorem prica_rob : (fun t : ℝ => 25 + 10 * t + -9.81 * t ^ 2 / 2)
    (10 / 9.81 + √(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81)) = 0 :=
  (met_z_roba (by norm_num) (by norm_num) (by norm_num) (by positivity) (vzorec (-9.81) 10 25)).2 rfl

example := obrazec_rob _ _ 9.81 10 25 _ (by norm_num) (by norm_num) (by norm_num) (by positivity) (vzorec (-9.81) 10 25) prica_rob

/-- Primer 3, vzpon: čas do vrha in dvig nad rob.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-vzpon
besedilo: »**Vzpon.** Čas: $t_1 = \dfrac{10}{9{,}81} \approx 1{,}02\,\text{s}$. Dvig nad rob: $\dfrac{10^2}{2 \cdot 9{,}81} \approx 5{,}10\,\text{m}$.« -/
theorem rob_vzpon (y v : ℝ → ℝ) (t₁ : ℝ) (H : Giblje y v (-9.81) 10 25) (h1 : v t₁ = 0) :
    t₁ = 10 / 9.81 ∧ |t₁ - 1.02| < 0.005 ∧ y t₁ - y 0 = 10 ^ 2 / (2 * 9.81) ∧ |y t₁ - y 0 - 5.10| < 0.005 := by
  have e : t₁ = 10 / 9.81 := by rw [H.v_t] at h1; rw [eq_div_iff (by norm_num)]; linarith
  rw [e, H.y_t, H.y_t]
  exact ⟨rfl, by ocena, by norm_num, by ocena⟩

example := rob_vzpon _ _ (10 / 9.81) (vzorec (-9.81) 10 25) (by norm_num)

/-- Primer 3, višina vrha: z zaokroženim dvigom in natančno.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-visina-vrha
besedilo: »**Višina vrha nad tlemi.** $h \approx 25 + 5{,}10 = 30{,}10\,\text{m}$. Toliko kamen pade z vrha do tal.« -/
theorem rob_visina_vrha (y v : ℝ → ℝ) (t₁ : ℝ) (H : Giblje y v (-9.81) 10 25) (h1 : v t₁ = 0) :
    (25 + 5.10 : ℝ) = 30.10 ∧ |y t₁ - 30.10| < 0.005 ∧ ∀ t, y t ≤ y t₁ := by
  have e := (rob_vzpon y v t₁ H h1).1
  refine ⟨by norm_num, by rw [e, H.y_t]; ocena, fun t => ?_⟩
  rw [teme (by norm_num) H, teme (by norm_num) H t₁, e]; nlinarith [sq_nonneg (t - 10 / 9.81)]

example := rob_visina_vrha _ _ (10 / 9.81) (vzorec (-9.81) 10 25) (by norm_num)

/-- Primer 3, padec z vrha, visokega h ≈ 30,1 m: h = g·t₂²/2.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-padec
besedilo: »**Prosti pad z vrha.** V vrhu je hitrost $0$, zato $t_2 = \sqrt{\dfrac{2 \cdot 30{,}1}{9{,}81}} \approx \sqrt{6{,}137} \approx 2{,}48\,\text{s}$.« -/
theorem rob_padec (y v : ℝ → ℝ) (t₂ : ℝ) (ht : 0 ≤ t₂) (H : Giblje y v 9.81 0 0) (h1 : y t₂ = 30.1) :
    t₂ = √(2 * 30.1 / 9.81) ∧ |(2 * 30.1 / 9.81 : ℝ) - 6.137| < 0.0005 ∧ |√6.137 - 2.48| < 0.005 ∧ |t₂ - 2.48| < 0.005 := by
  have e := ((obrazec_stolp y v 9.81 30.1 t₂ (by norm_num) (by norm_num) ht H).2.1).1 h1
  exact ⟨e, by ocena, by kor, by rw [e]; kor⟩

example := rob_padec _ _ (√(2 * 30.1 / 9.81)) (Real.sqrt_nonneg _) (vzorec 9.81 0 0)
  ((obrazec_stolp _ _ 9.81 30.1 _ (by norm_num) (by norm_num) (Real.sqrt_nonneg _) (vzorec 9.81 0 0)).2.1.2 rfl)

/-- Natančna časa in hitrost ob tleh za kamen s 25 m, meje.
pomozno -/
theorem rob_natancno {y v : ℝ → ℝ} {t : ℝ} (ht : 0 ≤ t) (H : Giblje y v (-9.81) 10 25) (h0 : y t = 0) :
    |t - 3.4965| < 0.0001 ∧ v t = -√590.5 := by
  have e := (met_z_roba (by norm_num) (by norm_num) (by norm_num) ht H).1 h0
  have h1 : |√(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) - 2.4771| < 0.00005 := by kor
  have h2 := abs_lt.1 h1
  have e2 : √590.5 = 9.81 * √(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) := by
    rw [Real.sqrt_eq_iff_eq_sq (by norm_num) (by positivity), mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [e2, H.v_t]
  generalize √(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) = s at e h2 ⊢
  norm_num at h2
  refine ⟨?_, by rw [e]; norm_num; ring⟩
  rw [e, abs_lt]; constructor <;> norm_num <;> linarith

/-- Primer 3, skupni čas: vsota zaokroženih in natančni čas.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-skupni-cas
besedilo: »**Skupni čas.** $t \approx 1{,}02 + 2{,}48 = 3{,}50\,\text{s}$.« -/
theorem rob_skupni_cas (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v (-9.81) 10 25) (h0 : y t = 0) :
    (1.02 + 2.48 : ℝ) = 3.50 ∧ |t - 3.50| < 0.005 := by
  have h1 := abs_lt.1 (rob_natancno ht H h0).1
  norm_num at h1
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num <;> linarith⟩

example := rob_skupni_cas _ _ _ (by positivity) (vzorec (-9.81) 10 25) prica_rob

/-- Primer 3, hitrost ob tleh: velikost ≈ 24,3 m/s, predznak negativen (navzdol).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-hitrost
besedilo: »**Hitrost ob tleh.** $v = g\,t_2 = 9{,}81 \cdot 2{,}48 \approx 24{,}3\,\mathrm{m/s}$, usmerjena navzdol.« -/
theorem rob_hitrost (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v (-9.81) 10 25) (h0 : y t = 0) :
    |(9.81 * 2.48 : ℝ) - 24.3| < 0.05 ∧ |(|v t|) - 24.3| < 0.05 ∧ v t < 0 := by
  rw [(rob_natancno ht H h0).2, abs_neg, abs_of_nonneg (Real.sqrt_nonneg _)]
  exact ⟨by ocena, by kor, neg_lt_zero.2 (Real.sqrt_pos.2 (by norm_num))⟩

example := rob_hitrost _ _ _ (by positivity) (vzorec (-9.81) 10 25) prica_rob

/-- Primer 3, preizkus brez časa s premikom −25 m.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-preizkus
besedilo: »Dobimo $10^2 + 2 \cdot (-9{,}81) \cdot (-25) = 590{,}5$, $\sqrt{590{,}5} \approx 24{,}3\,\mathrm{m/s}$.« -/
theorem rob_preizkus (y v : ℝ → ℝ) (t : ℝ) (H : Giblje y v (-9.81) 10 25) (h0 : y t = 0) :
    y t - y 0 = -25 ∧ v t ^ 2 = 10 ^ 2 + 2 * (-9.81) * (-25) ∧ (10 ^ 2 + 2 * (-9.81) * (-25) : ℝ) = 590.5 ∧ |v t| = √590.5 ∧
      |√590.5 - 24.3| < 0.05 := by
  have h1 : v t ^ 2 = 10 ^ 2 + 2 * (-9.81) * (y t - 25) := by rw [H.v_t, H.y_t]; ring
  rw [h0] at h1
  refine ⟨by rw [h0, H.zacetna_y]; norm_num, by rw [h1]; norm_num, by norm_num, ?_, by kor⟩
  rw [← Real.sqrt_sq_eq_abs, h1]; norm_num

example := rob_preizkus _ _ _ (vzorec (-9.81) 10 25) prica_rob

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#rob-odgovor
besedilo: »kamen pade na tla po približno $3{,}5\,\text{s}$ s hitrostjo približno $24\,\mathrm{m/s}$.« -/
theorem rob_odgovor (y v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje y v (-9.81) 10 25) (h0 : y t = 0) :
    |t - 3.5| < 0.05 ∧ |(|v t|) - 24| < 0.5 := by
  have h1 := abs_lt.1 (rob_skupni_cas y v t ht H h0).2
  have h2 := abs_lt.1 (rob_hitrost y v t ht H h0).2.1
  norm_num at h1 h2
  constructor <;> (rw [abs_lt]; constructor <;> norm_num <;> linarith)

example := rob_odgovor _ _ _ (by positivity) (vzorec (-9.81) 10 25) prica_rob

/-- Druga pot: enačba lege, njeni edini ničli sta ≈ 3,50 in ≈ −1,46.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#druga-pot
besedilo: »Z osjo navzgor in izhodiščem na tleh velja enačba $y = 25 + 10\,t - 4{,}905\,t^2$. Ob tleh je $y = 0$. Pozitivna rešitev te kvadratne enačbe je $t \approx 3{,}50\,\text{s}$; negativna, $-1{,}46\,\text{s}$« -/
theorem druga_pot (y v : ℝ → ℝ) (H : Giblje y v (-9.81) 10 25) :
    (∀ t, y t = 25 + 10 * t - 4.905 * t ^ 2) ∧
      ∃ a b : ℝ, (∀ t, y t = 0 ↔ t = a ∨ t = b) ∧ 0 < a ∧ |a - 3.50| < 0.005 ∧ b < 0 ∧ |b - (-1.46)| < 0.005 := by
  refine ⟨fun t => by rw [H.y_t]; ring, ?_⟩
  have h1 : |√(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) - 2.4771| < 0.00005 := by kor
  have h2 := abs_lt.1 h1
  have hs : √(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) ^ 2 = 2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81 := Real.sq_sqrt (by norm_num)
  generalize √(2 * (25 + 10 ^ 2 / (2 * 9.81)) / 9.81) = s at h2 hs
  norm_num at h2
  refine ⟨10 / 9.81 + s, 10 / 9.81 - s, fun t => ?_, ?_, ?_, ?_, ?_⟩
  · have e : y t = -(9.81 / 2) * ((t - (10 / 9.81 + s)) * (t - (10 / 9.81 - s))) := by
      have : (t - (10 / 9.81 + s)) * (t - (10 / 9.81 - s)) = (t - 10 / 9.81) ^ 2 - s ^ 2 := by ring
      rw [this, hs, teme (by norm_num) H]; ring
    rw [e, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
    exact or_iff_right (by norm_num)
  · norm_num; linarith
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · norm_num; linarith
  · rw [abs_lt]; constructor <;> norm_num <;> linarith

example := druga_pot _ _ (vzorec (-9.81) 10 25)

/-- Kamen: vrh ≈ 30,1 m, ob robu je spet natanko ob ≈ 2,04 s, potem je pod robom in pada.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#spet-ob-robu
besedilo: »Kamen se najprej dvigne do $30{,}1\,\text{m}$, po $2{,}04\,\text{s}$ je spet ob robu strehe in šele nato pada proti tlom:« -/
theorem spet_ob_robu (y v : ℝ → ℝ) (H : Giblje y v (-9.81) 10 25) :
    IsGreatest (Set.range y) (y (10 / 9.81)) ∧ |y (10 / 9.81) - 30.1| < 0.05 ∧ (∀ t, y t = 25 ↔ t = 0 ∨ t = 20 / 9.81) ∧
      |(20 / 9.81 : ℝ) - 2.04| < 0.005 ∧ ∀ t > 20 / 9.81, y t < 25 ∧ v t < 0 := by
  refine ⟨⟨⟨_, rfl⟩, ?_⟩, by rw [H.y_t]; ocena, fun t => ?_, by ocena, fun t ht => ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact (rob_visina_vrha y v _ H (by rw [H.v_t]; norm_num)).2.2 t
  · rw [H.y_t, eq_div_iff (by norm_num)]
    constructor
    · intro e
      have : t * (t * 9.81 - 20) = 0 := by linarith
      rcases mul_eq_zero.1 this with h1 | h1
      · exact .inl h1
      · exact .inr (by linarith)
    · rintro (rfl | e)
      · norm_num
      · linear_combination -(t / 2) * e
  · rw [gt_iff_lt, div_lt_iff₀ (by norm_num)] at ht
    have h0 : 0 < t := by nlinarith
    rw [H.y_t, H.v_t]
    constructor <;> nlinarith [mul_pos h0 (sub_pos.2 ht)]

example := spet_ob_robu _ _ (vzorec (-9.81) 10 25)
example := (spet_ob_robu _ _ (vzorec (-9.81) 10 25)).2.2.2.2 3 (by norm_num)

/-- Obrazec Primera 4: n sličic pri 240 na sekundo traja n/240 s (toliko časa da natanko n sličic); iz padca g (t ≠ 0).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#obrazec-slicice
besedilo: »Čas iz sličic: $t = \dfrac{\text{število sličic}}{240\,\text{sličic/s}}$; iz $h = \dfrac{g t^2}{2}$ sledi $g = \dfrac{2h}{t^2}$« -/
theorem obrazec_slicice (n t g h : ℝ) (ht : t ≠ 0) :
    (240 * t = n ↔ t = n / 240) ∧ (h = g * t ^ 2 / 2 ↔ g = 2 * h / t ^ 2) := by
  rw [eq_div_iff (by norm_num), eq_div_iff (pow_ne_zero 2 ht)]
  constructor <;> constructor <;> intro e <;> linarith

example := obrazec_slicice 108 0.45 9.81 1 (by norm_num)

/-- Primer 4, 1. korak: čas 108 sličic.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#slicice-cas
besedilo: »Najprej čas, ker ga enačba potrebuje v sekundah: $t = \dfrac{108}{240}\,\text{s} = 0{,}45\,\text{s}$.« -/
theorem slicice_cas (t : ℝ) : 240 * t = 108 ↔ t = 108 / 240 ∧ t = 0.45 := by
  constructor
  · intro e; constructor <;> norm_num <;> linarith
  · rintro ⟨-, rfl⟩; norm_num

/-- Primer 4, 2. korak: množenje z 2 in deljenje s t² (t ≠ 0).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#slicice-izrazimo
besedilo: »Žogo smo spustili, zato velja $h = \dfrac{g t^2}{2}$. Neznanka je tokrat $g$: enačbo pomnožimo z $2$ in delimo s $t^2$.« -/
theorem slicice_izrazimo (y v : ℝ → ℝ) (g h t : ℝ) (ht : t ≠ 0) (H : Giblje y v g 0 0) :
    (y t = h ↔ h = g * t ^ 2 / 2) ∧ (h = g * t ^ 2 / 2 ↔ 2 * h = g * t ^ 2) ∧ (2 * h = g * t ^ 2 ↔ 2 * h / t ^ 2 = g) := by
  rw [H.y_t, div_eq_iff (pow_ne_zero 2 ht)]
  refine ⟨?_, ?_, Iff.rfl⟩ <;> constructor <;> intro e <;> linarith

example := slicice_izrazimo _ _ 9.81 1 0.45 (by norm_num) (vzorec 9.81 0 0)

/-- Primer 4, 3. korak: padec 1,00 m v 0,45 s določi g.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#slicice-vstavi
besedilo: »$g = \dfrac{2h}{t^2}$« -/
theorem slicice_vstavi (y v : ℝ → ℝ) (g : ℝ) (H : Giblje y v g 0 0) : y 0.45 = 1.00 ↔ g = 2 * 1.00 / 0.45 ^ 2 := by
  have := slicice_izrazimo y v g 1.00 0.45 (by norm_num) H
  rw [this.1, this.2.1, this.2.2, eq_comm]

example := slicice_vstavi _ _ 9.81 (vzorec 9.81 0 0)

/-- Primer 4, rezultat in občutljivost za eno sličico: 9,88 ≈ 9,9, sličica več ali manj spremeni g za približno 0,2.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#slicice-rezultat
besedilo: »$g = \dfrac{2 \cdot 1{,}00}{0{,}45^2} = \dfrac{2{,}00}{0{,}2025} \approx 9{,}88\,\mathrm{m/s^2}$. Od $9{,}81\,\mathrm{m/s^2}$ se razlikuje za manj kot $1\,\%$. Ena sličica več ($109$) bi dala $9{,}70\,\mathrm{m/s^2}$, ena manj ($107$) pa $10{,}06\,\mathrm{m/s^2}$. Meritev torej zapišemo kot $g = (9{,}9 \pm 0{,}2)\,\mathrm{m/s^2}$; znana vrednost leži znotraj merske napake.« -/
theorem slicice_rezultat : (2 * 1.00 / 0.45 ^ 2 : ℝ) = 2.00 / 0.2025 ∧ |(2.00 / 0.2025 : ℝ) - 9.88| < 0.005 ∧
    |(2.00 / 0.2025 : ℝ) - 9.81| / 9.81 < 0.01 ∧ |(2 * 1.00 / (109 / 240) ^ 2 : ℝ) - 9.70| < 0.005 ∧
    |(2 * 1.00 / (107 / 240) ^ 2 : ℝ) - 10.06| < 0.005 ∧ |(2.00 / 0.2025 : ℝ) - 9.9| < 0.05 ∧
    |(2.00 / 0.2025 - 2 * 1.00 / (109 / 240) ^ 2 : ℝ) - 0.2| < 0.05 ∧
    |(2 * 1.00 / (107 / 240) ^ 2 - 2.00 / 0.2025 : ℝ) - 0.2| < 0.05 ∧ (9.81 : ℝ) ∈ Set.Icc (9.9 - 0.2) (9.9 + 0.2) := by
  refine ⟨by norm_num, by ocena, ?_, by ocena, by ocena, by ocena, by ocena, by ocena, by norm_num⟩
  rw [abs_of_pos (by norm_num)]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Brez pospeška telo, ki v trenutku t₀ miruje, miruje ves čas: obvisi na isti višini.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#obviselo
besedilo: »Če bi bil v vrhu nič, bi telo obviselo v zraku.« -/
theorem obviselo (y v : ℝ → ℝ) (v₀ y₀ t₀ : ℝ) (h : Giblje y v 0 v₀ y₀) (h0 : v t₀ = 0) (t : ℝ) : v t = 0 ∧ y t = y t₀ := by
  have e : v₀ = 0 := by rw [h.v_t] at h0; linarith
  rw [h.v_t, h.y_t, h.y_t, e]; constructor <;> ring

example := obviselo _ _ 0 10 1 (vzorec 0 0 10) (by norm_num) 5

/-- Napačen predznak (v = v₀ + g·t) da ves čas naraščajočo hitrost, pravilni pa padajočo.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#napacen-predznak
besedilo: »Dijak piše $v = v_0 + g t$ tudi pri metu navzgor in dobi hitrost, ki ves čas raste.« -/
theorem napacen_predznak (g v₀ : ℝ) (hg : 0 < g) :
    StrictMono (fun t => v₀ + g * t) ∧ StrictAnti (fun t => v₀ - g * t) :=
  ⟨fun a b hab => by beta_reduce; nlinarith, fun a b hab => by beta_reduce; nlinarith⟩

example := napacen_predznak 9.81 14 (by norm_num)

/-- Povprečna hitrost h/t je polovica končne, zato h = gt²/2; g·t² je dvakrat preveč.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povprecna-hitrost
besedilo: »Hitrost pa med padanjem raste od $0$, zato je povprečna le polovica končne. Pravilno je $h = \dfrac{g t^2}{2}$ in $h_\text{max} = \dfrac{v_0^2}{2g}$.« -/
theorem povprecna_hitrost (h v y w : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (ht : 0 < t) (H : Giblje h v g 0 0)
    (K : Giblje y w (-g) v₀ 0) :
    v 0 = 0 ∧ h t / t = v t / 2 ∧ h t = g * t ^ 2 / 2 ∧ g * t ^ 2 ≠ h t ∧ IsGreatest (Set.range y) (v₀ ^ 2 / (2 * g)) := by
  have e : h t = g * t ^ 2 / 2 := by rw [H.y_t]; ring
  refine ⟨H.zacetna_v, ?_, e, ?_, (obrazec_zoga y w g v₀ hg K).2.1⟩
  · rw [e, H.v_t]; field_simp; ring
  · rw [e]; have : 0 < g * t ^ 2 := by positivity
    intro e2; linarith

example := povprecna_hitrost _ _ _ _ 9.81 14 1 (by norm_num) (by norm_num) (vzorec 9.81 0 0) (vzorec (-9.81) 14 0)

/-- Globina je sorazmerna s t²; pri dvakratni višini je čas √2-krat daljši.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#dvakrat-visje
besedilo: »Čas ni sorazmeren z višino, ker je $h$ sorazmerna s $t^2$. Pri dvakratni višini je čas $\sqrt{2} \approx 1{,}41$-krat daljši. Pravilno: $t = \sqrt{\dfrac{2h}{g}}$.« -/
theorem dvakrat_visje (g h t : ℝ) (hg : 0 < g) (hh : 0 ≤ h) (ht : 0 ≤ t) :
    √(2 * (2 * h) / g) = √2 * √(2 * h / g) ∧ |√2 - 1.41| < 0.005 ∧ (h = g * t ^ 2 / 2 ↔ t = √(2 * h / g)) := by
  refine ⟨?_, by kor, cas_padca hg hh ht⟩
  rw [← Real.sqrt_mul (by norm_num)]; congr 1; ring

example := dvakrat_visje 9.81 10 1 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: prosti pad.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povzetek-pad
besedilo: »Enačbe: $v = g t$, $h = \dfrac{g t^2}{2}$, $v^2 = 2 g h$.« -/
theorem povzetek_pad (h v : ℝ → ℝ) (g : ℝ) (H : Giblje h v g 0 0) (t : ℝ) :
    v t = g * t ∧ h t = g * t ^ 2 / 2 ∧ v t ^ 2 = 2 * g * h t :=
  ⟨(hitrost_in_globina h v g t H).1, (hitrost_in_globina h v g t H).2, brez_casa h v g t H⟩

example := povzetek_pad _ _ 9.81 (vzorec 9.81 0 0) 2

/-- Povzetek: met navzgor.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povzetek-met
besedilo: »Navpični met navzgor (os navzgor): $v = v_0 - g t$, $y = v_0 t - \dfrac{g t^2}{2}$.« -/
theorem povzetek_met (y v : ℝ → ℝ) (g v₀ : ℝ) (h : Giblje y v (-g) v₀ 0) (t : ℝ) :
    v t = v₀ - g * t ∧ y t = v₀ * t - g * t ^ 2 / 2 := ⟨met_hitrost y v g v₀ t h, met_lega y v g v₀ t h⟩

example := povzetek_met _ _ 9.81 14 (vzorec (-9.81) 14 0) 1

/-- Povzetek: met navzdol.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povzetek-navzdol
besedilo: »Navpični met navzdol (os navzdol): $v = v_0 + g t$, $h = v_0 t + \dfrac{g t^2}{2}$.« -/
theorem povzetek_navzdol (h v : ℝ → ℝ) (g v₀ : ℝ) (H : Giblje h v g v₀ 0) (t : ℝ) :
    v t = v₀ + g * t ∧ h t = v₀ * t + g * t ^ 2 / 2 := met_navzdol h v g v₀ t H

example := povzetek_navzdol _ _ 9.81 5 (vzorec 9.81 5 0) 2

/-- Povzetek: vrh.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povzetek-vrh
besedilo: »Vrh: $v = 0$, $t_\text{vrh} = \dfrac{v_0}{g}$, $h_\text{max} = \dfrac{v_0^2}{2g}$.« -/
theorem povzetek_vrh (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) (ht : ∀ s, y s ≤ y t) :
    v t = 0 ∧ t = v₀ / g ∧ y t = v₀ ^ 2 / (2 * g) := by
  have e := (cas_vzpona y v g v₀ t hg h).1 ht
  refine ⟨(pospesek_v_vrhu y v g v₀ t hg h ht).1, e, ?_⟩
  rw [e, teme hg h]; ring

example := povzetek_vrh _ _ 9.81 14 (14 / 9.81) (by norm_num) (vzorec (-9.81) 14 0)
  ((cas_vzpona _ _ 9.81 14 _ (by norm_num) (vzorec (-9.81) 14 0)).2 rfl)

/-- Povzetek: simetrija. Vrnitev je edini kasnejši čas, ko je y = 0.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#povzetek-simetrija
besedilo: »Čas vzpona je enak času padanja nazaj na isto višino, hitrost ob vrnitvi pa je po velikosti enaka začetni.« -/
theorem povzetek_simetrija (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (hv : 0 < v₀) (h : Giblje y v (-g) v₀ 0) (ht : 0 < t)
    (h0 : y t = 0) : t - v₀ / g = v₀ / g ∧ |v t| = v₀ := by
  have H := simetrija y v g v₀ hg hv h
  have e := ((H.2.1 t).1 h0).resolve_left ht.ne'
  rw [e]; exact ⟨H.2.2.1, H.2.2.2.2⟩

example := povzetek_simetrija _ _ 2 1 1 (by norm_num) (by norm_num) (vzorec (-2) 1 0) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Z iste višine h > 0 je čas padca krajši tam, kjer je g večji: Jupiter, Zemlja, Mars, Luna.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#nebesna-telesa
besedilo: »Med Zemljo ($g \approx 9{,}81\,\mathrm{m/s^2}$), Marsom ($3{,}71\,\mathrm{m/s^2}$) in Luno ($1{,}62\,\mathrm{m/s^2}$) telo najhitreje pade na Zemlji, najpočasneje na Luni. Na Jupitru ($24{,}8\,\mathrm{m/s^2}$) bi padlo še hitreje.« -/
theorem nebesna_telesa (h : ℝ) (hh : 0 < h) :
    (∀ g₁ g₂ : ℝ, 0 < g₁ → g₁ < g₂ → √(2 * h / g₂) < √(2 * h / g₁)) ∧
      √(2 * h / 24.8) < √(2 * h / 9.81) ∧ √(2 * h / 9.81) < √(2 * h / 3.71) ∧ √(2 * h / 3.71) < √(2 * h / 1.62) := by
  have H : ∀ g₁ g₂ : ℝ, 0 < g₁ → g₁ < g₂ → √(2 * h / g₂) < √(2 * h / g₁) := fun g₁ g₂ h1 h2 =>
    Real.sqrt_lt_sqrt (div_nonneg (by linarith) (by linarith)) (div_lt_div_of_pos_left (by linarith) h1 h2)
  exact ⟨H, H _ _ (by norm_num) (by norm_num), H _ _ (by norm_num) (by norm_num), H _ _ (by norm_num) (by norm_num)⟩

example := nebesna_telesa 10 (by norm_num)
example := (nebesna_telesa 10 (by norm_num)).1 1 2 (by norm_num) (by norm_num)

/-- Časi padca z 10 m na Zemlji, Marsu in Luni.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#deset-metrov
besedilo: »Črtkana črta je pri $10\,\text{m}$: Zemljina krivulja jo doseže po $1{,}43\,\text{s}$, Marsova po $2{,}32\,\text{s}$, Lunina po $3{,}51\,\text{s}$.« -/
theorem deset_metrov : |√(2 * 10 / 9.81) - 1.43| < 0.005 ∧ |√(2 * 10 / 3.71) - 2.32| < 0.005 ∧
    |√(2 * 10 / 1.62) - 3.51| < 0.005 := ⟨by kor, by kor, by kor⟩

/-- Luna in Zemlja: razmerje g, razmerje časov (za vsako višino h > 0) je koren razmerja g.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#luna-zemlja
besedilo: »Na Luni je $g$ približno šestkrat manjši kot na Zemlji, čas padanja pa je le približno $2{,}5$-krat daljši ($3{,}51 : 1{,}43 \approx 2{,}45$). Razlog je koren v $t = \sqrt{\dfrac{2h}{g}}$.« -/
theorem luna_zemlja (h : ℝ) (hh : 0 < h) :
    |(9.81 / 1.62 : ℝ) - 6| < 0.5 ∧ √(2 * h / 1.62) / √(2 * h / 9.81) = √(9.81 / 1.62) ∧ |√(9.81 / 1.62) - 2.5| < 0.05 ∧
      |(3.51 / 1.43 : ℝ) - 2.45| < 0.005 := by
  refine ⟨by ocena, ?_, by kor, by ocena⟩
  rw [← Real.sqrt_div (by positivity)]; congr 1; field_simp

example := luna_zemlja 10 (by norm_num)

/-- Izpeljava: iz v = g·t je t = v/g, vstavimo v h (g ≠ 0).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#izpeljava-vstavi
besedilo: »Če iz $v = g t$ izraziš $t = v/g$ in vstaviš v izraz za $h$, dobiš« -/
theorem izpeljava_vstavi (g t v : ℝ) (hg : g ≠ 0) :
    (v = g * t ↔ t = v / g) ∧ (t = v / g → g * t ^ 2 / 2 = g / 2 * (v ^ 2 / g ^ 2)) := by
  refine ⟨by rw [eq_div_iff hg, eq_comm, mul_comm], ?_⟩
  rintro rfl; rw [div_pow]; ring

example := izpeljava_vstavi 9.81 1 9.81 (by norm_num)
example := (izpeljava_vstavi 9.81 1 9.81 (by norm_num)).2 (by norm_num)

/-- Izpeljava enačbe brez časa (g ≠ 0).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#izpeljava-brez-casa
besedilo: »$$h = \frac{g}{2}\cdot\frac{v^2}{g^2} = \frac{v^2}{2g} \quad\Rightarrow\quad v^2 = 2 g h.$$« -/
theorem izpeljava_brez_casa (g v h : ℝ) (hg : g ≠ 0) :
    g / 2 * (v ^ 2 / g ^ 2) = v ^ 2 / (2 * g) ∧ (h = v ^ 2 / (2 * g) ↔ v ^ 2 = 2 * g * h) := by
  refine ⟨by field_simp, ?_⟩
  rw [eq_div_iff (mul_ne_zero two_ne_zero hg)]; constructor <;> intro e <;> linarith

example := izpeljava_brez_casa 9.81 14 10 (by norm_num)

/-- Čas vzpona = čas padanja z največje višine (g > 0, v₀ ≥ 0, t ≥ 0).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#vzpon-enak-padanju
besedilo: »Pri metu navzgor je $v = v_0 - g t$. V vrhu je $v = 0$, zato je $t_\text{vrh} = v_0/g$. Pri padanju iz vrha pa velja $h_\text{max} = \dfrac{g t^2}{2}$, torej $t = \sqrt{\dfrac{2 h_\text{max}}{g}}$. Vstavimo $h_\text{max} = \dfrac{v_0^2}{2g}$ in dobimo $t = \dfrac{v_0}{g}$. Časa sta enaka, gibanje je simetrično.« -/
theorem vzpon_enak_padanju (y v : ℝ → ℝ) (g v₀ t : ℝ) (hg : 0 < g) (hv : 0 ≤ v₀) (ht : 0 ≤ t) (h : Giblje y v (-g) v₀ 0) :
    (∀ s, v s = 0 ↔ s = v₀ / g) ∧ y (v₀ / g) = v₀ ^ 2 / (2 * g) ∧
      (y (v₀ / g) = g * t ^ 2 / 2 ↔ t = √(2 * y (v₀ / g) / g)) ∧ √(2 * y (v₀ / g) / g) = v₀ / g ∧
      ∀ s, y (v₀ / g - s) = y (v₀ / g + s) := by
  have e : y (v₀ / g) = v₀ ^ 2 / (2 * g) := by rw [teme hg h]; ring
  refine ⟨(obrazec_zoga y v g v₀ hg h).1, e, cas_padca hg (by rw [e]; positivity) ht, ?_, fun s => ?_⟩
  · rw [e, show 2 * (v₀ ^ 2 / (2 * g)) / g = (v₀ / g) ^ 2 by field_simp, Real.sqrt_sq (by positivity)]
  · rw [teme hg h, teme hg h (v₀ / g + s)]; ring

example := vzpon_enak_padanju _ _ 9.81 14 1 (by norm_num) (by norm_num) (by norm_num) (vzorec (-9.81) 14 0)

/-- 2. Newtonov zakon F = m·a in edina sila F = m·g (m ≠ 0) dasta a = g.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#masa-se-pokrajsa
besedilo: »Po drugem Newtonovem zakonu je $F = m a$. Sila teže je $F_g = m g$, zato je $a = \dfrac{m g}{m} = g$. Masa se pokrajša.« -/
theorem masa_se_pokrajsa (m g a F : ℝ) (hm : m ≠ 0) (hN : F = m * a) (hF : F = m * g) : a = m * g / m ∧ a = g := by
  have e : a = g := mul_left_cancel₀ hm (by rw [← hN, hF])
  exact ⟨by rw [e, mul_div_cancel_left₀ _ hm], e⟩

example := masa_se_pokrajsa 2 9.81 9.81 19.62 (by norm_num) (by norm_num) (by norm_num)

/-- 54 m/s v km/h: 194,4 ≈ 194.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#padalec-pretvorba
besedilo: »približno $54\,\mathrm{m/s}$ (okoli $194\,\mathrm{km/h}$)« -/
theorem padalec_pretvorba : |(54 * 3.6 : ℝ) - 194| < 0.5 := by ocena

/-! ## Preveri se -/

/-- Kroglici: katerikoli masi, 2. Newtonov zakon z edino silo težo; z iste višine h > 0 padata enako dolgo.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#kroglici
besedilo: »Brez zračnega upora imajo vsa telesa enak pospešek $g$, zato z iste višine padajo enako dolgo.« -/
theorem kroglici (y₁ v₁ y₂ v₂ : ℝ → ℝ) (m₁ m₂ a₁ a₂ g h t₁ t₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hg : 0 < g) (hh : 0 < h)
    (H₁ : Giblje y₁ v₁ a₁ 0 0) (H₂ : Giblje y₂ v₂ a₂ 0 0) (N₁ : m₁ * a₁ = m₁ * g) (N₂ : m₂ * a₂ = m₂ * g)
    (ht₁ : 0 ≤ t₁) (ht₂ : 0 ≤ t₂) (e₁ : y₁ t₁ = h) (e₂ : y₂ t₂ = h) : a₁ = g ∧ a₂ = g ∧ t₁ = t₂ := by
  obtain rfl := mul_left_cancel₀ hm₁.ne' N₁
  obtain rfl := mul_left_cancel₀ hm₂.ne' N₂
  refine ⟨rfl, rfl, ?_⟩
  rw [((obrazec_stolp _ _ _ h t₁ hg hh.le ht₁ H₁).2.1).1 e₁, ((obrazec_stolp _ _ _ h t₂ hg hh.le ht₂ H₂).2.1).1 e₂]

example := kroglici _ _ _ _ 0.1 1 2 2 2 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (vzorec 2 0 0)
  (vzorec 2 0 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napačen odgovor 40 je ploščina pravokotnika; trikotnik (višina) je njegova polovica.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#pravokotnik-napaka
besedilo: »To je ploščina pravokotnika $20 \cdot 2$. Hitrost med vzponom pada proti $0$, zato je višina ploščina trikotnika, polovica tega.« -/
theorem pravokotnik_napaka (y v : ℝ → ℝ) (a : ℝ) (h : Giblje y v a 20 0) (h2 : v 2 = 0) :
    (20 * 2 : ℝ) = 40 ∧ ∫ u in (0 : ℝ)..2, v u = 20 * 2 / 2 := by
  have e : a = -10 := by rw [h.v_t] at h2; linarith
  rw [h.ploscina, h.y_t, h.y_t, e]; norm_num

example := pravokotnik_napaka _ _ (-10) (vzorec (-10) 20 0) (by norm_num)

/-- Višina z odčitanima v₀ = 20 in časom vrha 2 s.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#visina-z-grafa
besedilo: »Začetna hitrost je približno $20\,\mathrm{m/s}$, premica seka os $t$ pri $2\,\text{s}$ (vrh). Višina je ploščina trikotnika nad osjo: $\dfrac{1}{2} \cdot 2 \cdot 20 = 20\,\text{m}$.« -/
theorem visina_z_grafa (y v : ℝ → ℝ) (a : ℝ) (h : Giblje y v a 20 0) (h2 : v 2 = 0) :
    ∫ u in (0 : ℝ)..2, v u = 1 / 2 * 2 * 20 ∧ (1 / 2 * 2 * 20 : ℝ) = 20 ∧ y 2 = 20 ∧ ∀ t, y t ≤ y 2 := by
  have e : a = -10 := by rw [h.v_t] at h2; linarith
  subst e
  rw [h.ploscina]; simp only [h.y_t]
  exact ⟨by norm_num, by norm_num, by norm_num, fun t => by nlinarith [sq_nonneg (t - 2)]⟩

example := visina_z_grafa _ _ (-10) (vzorec (-10) 20 0) (by norm_num)

/-- Naklon grafa v(t) je −g tudi v vrhu, kjer je hitrost nič.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#naklon-v-vrhu
besedilo: »Vrednost na grafu je hitrost, v vrhu je nič. Naklon je pospešek in je povsod $-g$, tudi v vrhu« -/
theorem naklon_v_vrhu (y v : ℝ → ℝ) (g v₀ : ℝ) (hg : 0 < g) (h : Giblje y v (-g) v₀ 0) :
    (∀ t, deriv v t = -g) ∧ ∀ t, (∀ s, y s ≤ y t) → v t = 0 ∧ deriv v t = -g :=
  ⟨fun t => (h.pospesek t).deriv, fun t ht => ⟨(pospesek_v_vrhu y v g v₀ t hg h ht).1, (h.pospesek t).deriv⟩⟩

example := naklon_v_vrhu _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)
example := (naklon_v_vrhu _ _ 9.81 14 (by norm_num) (vzorec (-9.81) 14 0)).2 (14 / 9.81)
  ((cas_vzpona _ _ 9.81 14 _ (by norm_num) (vzorec (-9.81) 14 0)).2 rfl)

/-- Napačen odgovor 1,5: v metre nepretvorjena višina 11; 11 stotink metra je 0,11 m; pravi čas je 0,15.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#centimetri-napaka
besedilo: »Centimetrov nisi pretvoril v metre: $h = 0{,}11\,\text{m}$.« -/
theorem centimetri_napaka : |√(2 * 11 / 9.81) - 1.5| < 0.05 ∧ (11 * (1 / 100) : ℝ) = 0.11 ∧
    √(2 * 11 / 9.81) = 10 * √(2 * 0.11 / 9.81) := by
  refine ⟨by kor, by norm_num, ?_⟩
  rw [show (2 * 11 / 9.81 : ℝ) = 10 ^ 2 * (2 * 0.11 / 9.81) by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]

/-- Napačen odgovor 0,022: 2h/g je t², čas je njegov koren (in ni enak 0,022).
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#koren-napaka
besedilo: »To je $\dfrac{2h}{g}$, torej $t^2$. Čas je koren tega števila.« -/
theorem koren_napaka (t : ℝ) (ht : 0 ≤ t) (h : (0.11 : ℝ) = 9.81 * t ^ 2 / 2) :
    |(2 * 0.11 / 9.81 : ℝ) - 0.022| < 0.0005 ∧ 2 * 0.11 / 9.81 = t ^ 2 ∧ t = √(2 * 0.11 / 9.81) ∧ t ≠ 2 * 0.11 / 9.81 := by
  have e := (cas_padca (by norm_num) (by norm_num) ht).1 h
  have h1 : |t - 0.15| < 0.005 := by rw [e]; kor
  have h2 := abs_lt.1 h1
  norm_num at h2
  refine ⟨by ocena, ?_, e, ?_⟩
  · rw [div_eq_iff (by norm_num)]; linarith
  · intro h3; rw [h3] at h2; norm_num at h2

example := koren_napaka (√(2 * 0.11 / 9.81)) (Real.sqrt_nonneg _)
  ((cas_padca (by norm_num) (by norm_num) (Real.sqrt_nonneg _)).2 rfl)

/-- Reakcijski čas pri 11 cm.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#reakcijski-cas
besedilo: »$t = \sqrt{\dfrac{2h}{g}} = \sqrt{\dfrac{2 \cdot 0{,}11}{9{,}81}} \approx 0{,}15\,\text{s}$.« -/
theorem reakcijski_cas (h v : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (H : Giblje h v 9.81 0 0) (h11 : h t = 0.11) :
    t = √(2 * 0.11 / 9.81) ∧ |t - 0.15| < 0.005 := by
  have e := ((obrazec_stolp h v 9.81 0.11 t (by norm_num) (by norm_num) ht H).2.1).1 h11
  exact ⟨e, by rw [e]; kor⟩

example := reakcijski_cas _ _ (√(2 * 0.11 / 9.81)) (Real.sqrt_nonneg _) (vzorec 9.81 0 0)
  ((obrazec_stolp _ _ 9.81 0.11 _ (by norm_num) (by norm_num) (Real.sqrt_nonneg _) (vzorec 9.81 0 0)).2.1.2 rfl)

/-- Štirje padci: časi, vrstni red in √2-kratni čas pri dvakratni višini.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#stirje-padci
besedilo: »Po $t = \sqrt{\dfrac{2h}{g}}$ so časi $0{,}40$; $0{,}57$; $0{,}66$ in $0{,}99\,\text{s}$. Dvakrat večja višina čas podaljša le $\sqrt{2} \approx 1{,}41$-krat, zato padec z $1{,}6\,\text{m}$ na Zemlji traja manj kot padec z $0{,}8\,\text{m}$ na Marsu.« -/
theorem stirje_padci : |√(2 * 0.8 / 9.81) - 0.40| < 0.005 ∧ |√(2 * 1.6 / 9.81) - 0.57| < 0.005 ∧
    |√(2 * 0.8 / 3.71) - 0.66| < 0.005 ∧ |√(2 * 0.8 / 1.62) - 0.99| < 0.005 ∧
    √(2 * 1.6 / 9.81) = √2 * √(2 * 0.8 / 9.81) ∧ |√2 - 1.41| < 0.005 ∧ √(2 * 0.8 / 9.81) < √(2 * 1.6 / 9.81) ∧
    √(2 * 1.6 / 9.81) < √(2 * 0.8 / 3.71) ∧ √(2 * 0.8 / 3.71) < √(2 * 0.8 / 1.62) := by
  refine ⟨by kor, by kor, by kor, by kor, ?_, by kor, ?_, ?_, ?_⟩
  · rw [← Real.sqrt_mul (by norm_num)]; norm_num
  all_goals exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- Napačen odgovor 14,1: kamen je po 3 s pod robom, lega je negativna.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#predznak-lege
besedilo: »Velikost je prava, predznak ne. Os kaže navzgor, kamen pa je že pod robom, zato je lega negativna.« -/
theorem predznak_lege (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 10 0) : |(|y 3|) - 14.1| < 0.05 ∧ y 3 < 0 := by
  have e : y 3 = -14.145 := by rw [h.y_t]; norm_num
  rw [e, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 14.145)]; exact ⟨by ocena, by norm_num⟩

example := predznak_lege _ _ (vzorec (-9.81) 10 0)

/-- Napačen odgovor 74,1: prišteti člen z g; pravilna enačba ga odšteje.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#pristeti-clen
besedilo: »Člen z $g$ si prištel. Pri osi navzgor je $a = -g$: $y = v_0 t - \dfrac{g t^2}{2}$.« -/
theorem pristeti_clen (y v : ℝ → ℝ) (g v₀ t : ℝ) (h : Giblje y v (-g) v₀ 0) :
    y t = v₀ * t - g * t ^ 2 / 2 ∧ |(10 * 3 + 9.81 * 3 ^ 2 / 2 : ℝ) - 74.1| < 0.05 :=
  ⟨met_lega y v g v₀ t h, by ocena⟩

example := pristeti_clen _ _ 9.81 10 3 (vzorec (-9.81) 10 0)

/-- Lega po 3 s; 4,905·9 = 44,145 ≈ 44,1.
trditev: FIZ-SS-1/prosti-pad-in-navpicni-met#lega-po-treh
besedilo: »$y = 10 \cdot 3 - 4{,}905 \cdot 3^2 \approx 30 - 44{,}1 = -14{,}1\,\text{m}$. Kamen je že $14{,}1\,\text{m}$ pod robom.« -/
theorem lega_po_treh (y v : ℝ → ℝ) (h : Giblje y v (-9.81) 10 0) :
    y 3 = 10 * 3 - 4.905 * 3 ^ 2 ∧ (10 * 3 : ℝ) = 30 ∧ |(4.905 * 3 ^ 2 : ℝ) - 44.1| < 0.05 ∧ (30 - 44.1 : ℝ) = -14.1 ∧
      |y 3 - (-14.1)| < 0.05 := by
  rw [h.y_t]; exact ⟨by norm_num, by norm_num, by ocena, by norm_num, by ocena⟩

example := lega_po_treh _ _ (vzorec (-9.81) 10 0)

end Evklid.Lekcije.FIZ_SS_1.ProstiPadInNavpicniMet
