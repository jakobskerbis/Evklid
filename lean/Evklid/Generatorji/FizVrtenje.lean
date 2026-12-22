/-
Obrazci generatorjev FIZ: kroženje, gravitacija in tiri, nihanje, vztrajnostni moment in vrtenje, navor in enostavna orodja,
tlak, vzgon in tekočine, natezni poskus, dimenzijska analiza.

Kako brati izreke: predpostavke so Newtonovi zakoni, gravitacijski in Hookov zakon, 3. Keplerjev zakon, ohranitev energije
in vrtilne količine, ravnovesje sil in navorov, definicije količin; obrazec iz njih sledi. Radialni pospešek in enačbi
nihanja sta izpeljana z odvodom, vztrajnostni momenti teles z integralom. Količine so realna števila brez enot.
Pri nitnem nihalu je enačba nihanja približek za majhne odmike (sin φ ≈ φ); ti obrazci imajo vrstico `pogoj:`.
Ni v Leanu: da naravni zakoni za resnična telesa veljajo (izkustvo), vrednosti konstant, zaokrožanje.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.FizVrtenje

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

private theorem kot_s : Real.sin (Real.arcsin (3 / 5)) = 3 / 5 :=
  Real.sin_arcsin (by norm_num) (by norm_num)

private theorem kot_c : Real.cos (Real.arcsin (3 / 5)) = 4 / 5 := by
  rw [Real.cos_arcsin, show (1 : ℝ) - (3 / 5) ^ 2 = (4 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Kroženje -/

/-- Točka kroži enakomerno s kotno hitrostjo ω po krožnici s polmerom r: x = r·cos ωt, y = r·sin ωt. Hitrost je odvod lege,
pospešek odvod hitrosti; velikosti obeh sta v = ωr in a_r = ω²r = v²/r.
obrazec: »a_r = \dfrac{v^2}{r}«
obrazec: »a_c = \dfrac{v^2}{r}«
obrazec: »a_r = \omega^2 r« -/
theorem radialni_pospesek (r ω v a : ℝ) (x y vx vy ax ay : ℝ → ℝ) (hr : 0 < r) (hω : 0 < ω)
    (hx : ∀ t, x t = r * Real.cos (ω * t)) (hy : ∀ t, y t = r * Real.sin (ω * t))
    (hvx : ∀ t, HasDerivAt x (vx t) t) (hvy : ∀ t, HasDerivAt y (vy t) t)
    (hax : ∀ t, HasDerivAt vx (ax t) t) (hay : ∀ t, HasDerivAt vy (ay t) t)
    (hv : ∀ t, v = √(vx t ^ 2 + vy t ^ 2)) (ha : ∀ t, a = √(ax t ^ 2 + ay t ^ 2)) :
    v = ω * r ∧ a = ω ^ 2 * r ∧ a = v ^ 2 / r := by
  obtain rfl : x = fun t => r * Real.cos (ω * t) := funext hx
  obtain rfl : y = fun t => r * Real.sin (ω * t) := funext hy
  have hl : ∀ t : ℝ, HasDerivAt (fun t => ω * t) ω t := fun t => by simpa using (hasDerivAt_id t).const_mul ω
  have e₁ : vx = fun t => r * (-Real.sin (ω * t) * ω) := funext fun t => (hvx t).unique ((hl t).cos.const_mul r)
  have e₂ : vy = fun t => r * (Real.cos (ω * t) * ω) := funext fun t => (hvy t).unique ((hl t).sin.const_mul r)
  subst e₁ e₂
  have e₃ := (hax 0).unique ((((hl 0).sin.neg).mul_const ω).const_mul r)
  have e₄ := (hay 0).unique (((hl 0).cos.mul_const ω).const_mul r)
  have h₁ : v = ω * r := by
    rw [hv 0]
    simp only [mul_zero, Real.sin_zero, Real.cos_zero]
    exact (koren (by positivity) (by ring)).symm
  have h₂ : a = ω ^ 2 * r := by
    rw [ha 0, e₃, e₄]
    simp only [mul_zero, Real.sin_zero, Real.cos_zero]
    exact (koren (by positivity) (by ring)).symm
  exact ⟨h₁, h₂, by rw [h₁, h₂]; field_simp⟩

private theorem kroz_x (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * Real.cos (1 * t)) (-Real.sin t) t := by
  simpa using Real.hasDerivAt_cos t

private theorem kroz_y (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * Real.sin (1 * t)) (Real.cos t) t := by
  simpa using Real.hasDerivAt_sin t

example := radialni_pospesek 1 1 1 1 (fun t => 1 * Real.cos (1 * t)) (fun t => 1 * Real.sin (1 * t))
  (fun t => -Real.sin t) (fun t => Real.cos t) (fun t => -Real.cos t) (fun t => -Real.sin t) (by norm_num)
  (by norm_num) (fun _ => rfl) (fun _ => rfl) kroz_x kroz_y (fun t => (Real.hasDerivAt_sin t).neg)
  (fun t => Real.hasDerivAt_cos t) (fun t => by simp) (fun t => by simp)

/-- Hitrost je v = ωr (`radialni_pospesek`), v enem obhodu (čas t₀) se točka zavrti za 2π; o je obseg, frekvenca je
ν = 1/t₀.
obrazec: »v = \dfrac{2\pi r}{t_0}«
obrazec: »v = \dfrac{2\pi r}{T}«
obrazec: »v = 2\pi r \nu«
obrazec: »t_0 = \dfrac{2\pi r}{v}«
obrazec: »T = \dfrac{2\pi r}{v}«
obrazec: »\nu = \dfrac{v}{2\pi r}«
obrazec: »v = \dfrac{o}{t_0}« -/
theorem obodna_hitrost (r t₀ v ν o ω : ℝ) (hr : 0 < r) (ht₀ : 0 < t₀) (ho : o = 2 * Real.pi * r)
    (hω : ω = 2 * Real.pi / t₀) (hv : v = ω * r) (hν : ν = 1 / t₀) :
    v = 2 * Real.pi * r / t₀ ∧ v = 2 * Real.pi * r * ν ∧ t₀ = 2 * Real.pi * r / v ∧
    ν = v / (2 * Real.pi * r) ∧ v = o / t₀ := by
  have := Real.pi_pos
  subst ho hω hv hν
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> field_simp

example := obodna_hitrost 1 2 Real.pi 0.5 (2 * Real.pi) Real.pi (by norm_num) (by norm_num) (by ring)
  (by ring) (by ring) (by norm_num)

/-- Kotna hitrost je stalna: ω = φ/t, za polni kot 360° v času T, v radianih 2π v času t₀.
obrazec: »\varphi = \omega \cdot t«
obrazec: »\varphi = \dfrac{t}{T} \cdot 360^\circ«
obrazec: »\omega = \dfrac{2\pi}{t_0}« -/
theorem kot_vrtenja (φ ω t T φr ωr t₀ : ℝ) (ht : 0 < t) (h₁ : ω = φ / t) (h₂ : ω = 360 / T)
    (h₃ : ωr = φr / t₀) (h₄ : φr = 2 * Real.pi) : φ = ω * t ∧ φ = t / T * 360 ∧ ωr = 2 * Real.pi / t₀ := by
  have h : φ = ω * t := by rw [h₁]; field_simp
  exact ⟨h, by rw [h, h₂]; ring, by rw [h₃, h₄]⟩

example := kot_vrtenja 180 15 12 24 (2 * Real.pi) Real.pi 2 (by norm_num) (by norm_num) (by norm_num)
  (by ring) rfl

/-- Pri nihanju je t₀ najmanjša perioda funkcije sin ωt; ω je krožna frekvenca.
obrazec: »\omega = \dfrac{2\pi}{t_0}« -/
theorem krozna_frekvenca (ω t₀ : ℝ) (hω : 0 < ω)
    (h : IsLeast {T : ℝ | 0 < T ∧ Function.Periodic (fun t => Real.sin (ω * t)) T} t₀) : ω = 2 * Real.pi / t₀ := by
  have hπ := Real.pi_pos
  have e : t₀ = 2 * Real.pi / ω := by
    refine h.unique ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
    · have : ω * (t + 2 * Real.pi / ω) = ω * t + 2 * Real.pi := by field_simp
      simp only [this, Real.sin_add_two_pi]
    · rintro T ⟨hT, hp⟩
      have h₁ := hp (Real.pi / 2 / ω)
      have a : ω * (Real.pi / 2 / ω) = Real.pi / 2 := by field_simp
      simp only [mul_add, a, add_comm (Real.pi / 2), Real.sin_add_pi_div_two, Real.sin_pi_div_two] at h₁
      obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp h₁
      have h₂ : (0 : ℝ) < n * (2 * Real.pi) := by rw [hn]; positivity
      have h₃ : (0 : ℤ) < n := by exact_mod_cast (pos_iff_pos_of_mul_pos h₂).mpr (by positivity)
      have h₄ : (1 : ℝ) ≤ n := by exact_mod_cast h₃
      rw [div_le_iff₀ hω]
      nlinarith
  rw [e]
  field_simp

example := krozna_frekvenca 1 (2 * Real.pi) (by norm_num)
  ⟨⟨by positivity, fun t => by simp⟩, fun T ⟨hT, hp⟩ => by
    have h := hp (Real.pi / 2)
    simp only [one_mul, add_comm (Real.pi / 2), Real.sin_add_pi_div_two, Real.sin_pi_div_two] at h
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp h
    have hπ := Real.pi_pos
    have h₂ : (0 : ℝ) < n * (2 * Real.pi) := by rw [hn]; exact hT
    have h₃ : (0 : ℤ) < n := by exact_mod_cast (pos_iff_pos_of_mul_pos h₂).mpr (by positivity)
    have h₄ : (1 : ℝ) ≤ n := by exact_mod_cast h₃
    nlinarith⟩

/-- Zemlja se zavrti za 360° v 24 · 60 minutah; razlika sončnega časa krajev z razliko dolžin Δλ je t.
obrazec: »\Delta t = 4\ \mathrm{min} \cdot \Delta\lambda« -/
theorem razlika_poldneva (dl t : ℝ) (h : dl / 360 = t / (24 * 60)) : t = 4 * dl := by
  linarith

example := razlika_poldneva 15 60 (by norm_num)

/-- Rezultanta sil daje radialni pospešek: F = m·a_r, a_r = v²/r (`radialni_pospesek`), v = 2πr/t₀
(`obodna_hitrost`).
obrazec: »F = \dfrac{m v^2}{r}«
obrazec: »F_r = \dfrac{m v^2}{r}«
obrazec: »a_r = \dfrac{4\pi^2 r}{t_0^2}«
obrazec: »\dfrac{a_2}{a_1} = \left(\dfrac{v_2}{v_1}\right)^2« -/
theorem sila_pri_krozenju (m v r t₀ a F v₂ a₂ : ℝ) (hr : 0 < r) (ht₀ : 0 < t₀) (hv : 0 < v)
    (ha : a = v ^ 2 / r) (hF : F = m * a) (hvo : v = 2 * Real.pi * r / t₀) (ha₂ : a₂ = v₂ ^ 2 / r) :
    F = m * v ^ 2 / r ∧ a = 4 * Real.pi ^ 2 * r / t₀ ^ 2 ∧ a₂ / a = (v₂ / v) ^ 2 := by
  refine ⟨by rw [hF, ha]; ring, by rw [ha, hvo]; field_simp; ring, by rw [ha, ha₂]; field_simp⟩

example := sila_pri_krozenju 2 Real.pi 1 2 (Real.pi ^ 2) (2 * Real.pi ^ 2) (2 * Real.pi) (4 * Real.pi ^ 2)
  (by norm_num) (by norm_num) Real.pi_pos (by ring) rfl (by ring) (by ring)

/-- Na vodoravnem ovinku radialni pospešek daje lepenje, največ k_l·m·g (podlaga nosi težo: N = mg).
obrazec: »\dfrac{m v^2}{r} = k_l\, m g«
obrazec: »\mu m g = \dfrac{m v^2}{r}«
obrazec: »v = \sqrt{k_l\, g\, r}«
obrazec: »v_{\max} = \sqrt{\mu g r}« -/
theorem najvecja_hitrost_v_ovinku (m v r k g N : ℝ) (hm : 0 < m) (hr : 0 < r) (hv : 0 ≤ v)
    (hN : N - m * g = m * 0) (h : k * N = m * (v ^ 2 / r)) : m * v ^ 2 / r = k * m * g ∧ v = √(k * g * r) := by
  obtain rfl : N = m * g := by linarith
  refine ⟨by rw [mul_div_assoc, ← h]; ring, koren hv ?_⟩
  have : m * (v ^ 2 / r) = m * (k * g) := by rw [← h]; ring
  have := mul_left_cancel₀ hm.ne' this
  field_simp at this
  linarith

example := najvecja_hitrost_v_ovinku 1 10 20 0.5 10 10 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Brez trenja: navpično N·cos θ = mg, vodoravno N·sin θ = m·a_r. Enako za verigo vrtiljaka s silo N pod kotom θ
glede na navpičnico.
obrazec: »\tan\theta = \dfrac{v^2}{r g}«
obrazec: »\tan\alpha = \dfrac{a_r}{g}« -/
theorem nagnjena_cesta (m g N θ v r a : ℝ) (hm : 0 < m) (hg : 0 < g) (h₁ : N * Real.cos θ - m * g = 0)
    (h₂ : N * Real.sin θ = m * a) (ha : a = v ^ 2 / r) : Real.tan θ = v ^ 2 / (r * g) ∧ Real.tan θ = a / g := by
  have hc : N * Real.cos θ ≠ 0 := by rw [show N * Real.cos θ = m * g by linarith]; positivity
  have h : Real.tan θ = a / g := by
    rw [Real.tan_eq_sin_div_cos, ← mul_div_mul_left _ _ (left_ne_zero_of_mul hc), h₂,
      show N * Real.cos θ = m * g by linarith]
    field_simp
  exact ⟨by rw [h, ha, div_div], h⟩

example := nagnjena_cesta 1 10 (10 * √2) (Real.pi / 4) 10 10 10 (by norm_num) (by norm_num)
  (by rw [Real.cos_pi_div_four]; nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)])
  (by rw [Real.sin_pi_div_four]; nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)])
  (by norm_num)

/-- Krogla na vrvi ali vagonček v zanki kroži navpično. Na vrhu (hitrost v_t) sila vrvi (tira) T in teža kažeta k
središču, spodaj (v_b) kaže T_b k središču, teža stran. Najmanjša hitrost na vrhu je pri T = 0. Energija se
ohrani, višinska razlika je 2r.
obrazec: »mg = \dfrac{m v_t^2}{r}«
obrazec: »m g = \dfrac{m v^2}{r}«
obrazec: »v_{min} = \sqrt{g r}«
obrazec: »v_b^2 = v_t^2 + 2g(2r)«
obrazec: »T_b - mg = \dfrac{m v_b^2}{r}«
obrazec: »T + mg = \dfrac{m v^2}{r}«
obrazec: »F - m g = \dfrac{m v^2}{l}«
obrazec: »F = m\left(g + \dfrac{v^2}{l}\right)« -/
theorem navpicna_zanka (m g r T Tb vt vb v₀ : ℝ) (hm : 0 < m) (hr : 0 < r) (hv₀ : 0 ≤ v₀)
    (h₀ : 0 + m * g = m * (v₀ ^ 2 / r)) (h₁ : T + m * g = m * (vt ^ 2 / r))
    (h₂ : Tb - m * g = m * (vb ^ 2 / r)) (hE : m * vt ^ 2 / 2 + m * g * (2 * r) = m * vb ^ 2 / 2) :
    m * g = m * v₀ ^ 2 / r ∧ v₀ = √(g * r) ∧ vb ^ 2 = vt ^ 2 + 2 * g * (2 * r) ∧ Tb - m * g = m * vb ^ 2 / r ∧
    T + m * g = m * vt ^ 2 / r ∧ Tb = m * (g + vb ^ 2 / r) := by
  refine ⟨by rw [mul_div_assoc, ← h₀, zero_add], koren hv₀ ?_, mul_left_cancel₀ hm.ne' (by linarith), by rw [mul_div_assoc, h₂], by rw [mul_div_assoc, h₁], by linarith⟩
  have := mul_left_cancel₀ hm.ne' (show m * g = m * (v₀ ^ 2 / r) by linarith)
  rw [this]
  field_simp

example := navpicna_zanka 1 10 2.5 0 60 5 (√125) 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-! ## Gravitacija in tiri -/

/-- Težni pospešek na razdalji r od središča telesa z maso M: sila G·m·M/r² je teža m·g_r. Na površju (polmer R) je g₀.
obrazec: »g = \dfrac{G M}{R^2}«
obrazec: »g(h) = \dfrac{G M_Z}{(R_Z + h)^2}«
obrazec: »g(r) = g_0 \left(\dfrac{R}{r}\right)^2«
obrazec: »GM = g_0 R^2«
obrazec: »GM = g R^2« -/
theorem tezni_pospesek (G M m R h g₀ gh : ℝ) (hm : 0 < m) (hR : 0 < R) (hh : 0 ≤ h) (h₁ : G * m * M / R ^ 2 = m * g₀)
    (h₂ : G * m * M / (R + h) ^ 2 = m * gh) :
    g₀ = G * M / R ^ 2 ∧ gh = G * M / (R + h) ^ 2 ∧ gh = g₀ * (R / (R + h)) ^ 2 ∧ G * M = g₀ * R ^ 2 := by
  have hr : 0 < R + h := by positivity
  have e₁ : g₀ = G * M / R ^ 2 := mul_left_cancel₀ hm.ne' (by rw [← h₁]; ring)
  have e₂ : gh = G * M / (R + h) ^ 2 := mul_left_cancel₀ hm.ne' (by rw [← h₂]; ring)
  exact ⟨e₁, e₂, by rw [e₂, e₁]; field_simp, by rw [e₁]; field_simp⟩

example := tezni_pospesek 1 40 3 2 2 10 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Satelit z maso m kroži na razdalji r = R + h od središča; gravitacijska sila daje radialni pospešek.
obrazec: »\dfrac{GMm}{r^2} = \dfrac{m v^2}{r}«
obrazec: »v = \sqrt{\dfrac{G M_Z}{R_Z + h}}«
obrazec: »v = \sqrt{\dfrac{G\,M_{\text{Z}}}{R_{\text{Z}} + h}}«
obrazec: »v = \sqrt{\dfrac{G M_Z}{r}}«
obrazec: »h = r - R_Z«
obrazec: »h = r - R_{\text{Z}}« -/
theorem hitrost_satelita (G M m r R h v : ℝ) (hm : 0 < m) (hr : 0 < r) (hv : 0 ≤ v) (hrh : r = R + h)
    (hF : G * m * M / r ^ 2 = m * (v ^ 2 / r)) :
    G * M * m / r ^ 2 = m * v ^ 2 / r ∧ v = √(G * M / (R + h)) ∧ v = √(G * M / r) ∧ h = r - R := by
  have h₁ : v ^ 2 = G * M / r := by field_simp at hF; field_simp; linarith
  refine ⟨by rw [mul_div_assoc m, ← hF]; ring, by rw [← hrh]; exact koren hv h₁, koren hv h₁, by linarith⟩

example := hitrost_satelita 1 36 2 4 3 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Za krožni tir: G·M/r² = a_r = 4π²r/t₀² (`sila_pri_krozenju`); GM = gR² je iz `tezni_pospesek`.
obrazec: »G\dfrac{M_Z}{r^2} = \dfrac{4\pi^2 r}{t_0^2}«
obrazec: »r = \sqrt[3]{\dfrac{G M_Z t_0^2}{4\pi^2}}«
obrazec: »r^3 = \dfrac{G\,M_{\text{Z}}\,t_0^2}{4\pi^2}«
obrazec: »t_0 = 2\pi\sqrt{\dfrac{r^3}{G\,M_{\text{Z}}}}«
obrazec: »T = 2\pi \sqrt{\dfrac{r^3}{g R^2}}, \; r = R + h«
obrazec: »M_{\text{J}} = \dfrac{4\pi^2 r^3}{G\,t_0^2}« -/
theorem obhodni_cas (G M m r t₀ a g R h : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r)
    (ht₀ : 0 < t₀) (ha : a = 4 * Real.pi ^ 2 * r / t₀ ^ 2) (hF : G * m * M / r ^ 2 = m * a)
    (hg : G * M = g * R ^ 2) (hh : r = R + h) :
    G * (M / r ^ 2) = 4 * Real.pi ^ 2 * r / t₀ ^ 2 ∧ r = (G * M * t₀ ^ 2 / (4 * Real.pi ^ 2)) ^ (1 / 3 : ℝ) ∧
    r ^ 3 = G * M * t₀ ^ 2 / (4 * Real.pi ^ 2) ∧ t₀ = 2 * Real.pi * √(r ^ 3 / (G * M)) ∧
    t₀ = 2 * Real.pi * √((R + h) ^ 3 / (g * R ^ 2)) ∧ M = 4 * Real.pi ^ 2 * r ^ 3 / (G * t₀ ^ 2) := by
  have hπ := Real.pi_pos
  have h₁ : G * (M / r ^ 2) = 4 * Real.pi ^ 2 * r / t₀ ^ 2 := by
    rw [← ha]; exact mul_left_cancel₀ hm.ne' (by rw [← hF]; ring)
  have h₂ : r ^ 3 = G * M * t₀ ^ 2 / (4 * Real.pi ^ 2) := by field_simp at h₁; field_simp; linarith
  have h₃ : t₀ = 2 * Real.pi * √(r ^ 3 / (G * M)) := by
    have : t₀ / (2 * Real.pi) = √(r ^ 3 / (G * M)) := koren (by positivity) (by rw [h₂]; field_simp; ring)
    rw [← this]; field_simp
  refine ⟨h₁, ?_, h₂, h₃, by rw [← hh, ← hg]; exact h₃, by rw [h₂]; field_simp⟩
  rw [← h₂, ← Real.rpow_natCast, ← Real.rpow_mul hr.le]
  norm_num

example := obhodni_cas 1 (4 * Real.pi ^ 2) 1 1 1 (4 * Real.pi ^ 2) (4 * Real.pi ^ 2) 1 0 (by norm_num)
  (by positivity) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring) (by ring) (by norm_num)

/-- 3. Keplerjev zakon: t² = C·a³ z isto konstanto C za vsa telesa, ki krožijo okoli iste zvezde (planeta).
obrazec: »\dfrac{r^3}{t_0^2} = \dfrac{r_Z^3}{t_Z^2}«
obrazec: »\dfrac{t_0^2}{r^3} = \dfrac{t_Z^2}{r_Z^3}«
obrazec: »t_0 = t_Z \left(\dfrac{r}{r_Z}\right)^{3/2}«
obrazec: »\dfrac{T_2^2}{T_1^2} = \dfrac{r_2^3}{r_1^3}«
obrazec: »\dfrac{T_1^2}{a_1^3} = \dfrac{T_2^2}{a_2^3}«
obrazec: »\dfrac{t_0^2}{a^3} = \text{konst.}« -/
theorem kepler (C t a t₁ a₁ : ℝ) (hC : 0 < C) (ht : 0 < t) (ha : 0 < a) (ht₁ : 0 < t₁) (ha₁ : 0 < a₁)
    (h : t ^ 2 = C * a ^ 3) (h₁ : t₁ ^ 2 = C * a₁ ^ 3) :
    a ^ 3 / t ^ 2 = a₁ ^ 3 / t₁ ^ 2 ∧ t ^ 2 / a ^ 3 = t₁ ^ 2 / a₁ ^ 3 ∧ t = t₁ * (a / a₁) ^ (3 / 2 : ℝ) ∧
    t₁ ^ 2 / t ^ 2 = a₁ ^ 3 / a ^ 3 ∧ t ^ 2 / a ^ 3 = C := by
  refine ⟨by rw [h, h₁]; field_simp, by rw [h, h₁]; field_simp, ?_, by rw [h, h₁]; field_simp, by rw [h]; field_simp⟩
  have e : ((a / a₁) ^ (3 / 2 : ℝ)) ^ 2 = (a / a₁) ^ 3 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity), ← Real.rpow_natCast]
    norm_num
  refine (pow_left_inj₀ ht.le (by positivity) two_ne_zero).mp ?_
  rw [mul_pow, e, h, h₁]
  field_simp

example := kepler 1 8 4 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Kot `kepler`; Zemlja ima t = 1 leto in a = 1 a. e.
obrazec: »\dfrac{t_0^2}{a^3} = \dfrac{(1\ \text{leto})^2}{(1\ \text{a. e.})^3}«
obrazec: »a^3 = t_0^2« -/
theorem kepler_za_zemljo (C t a : ℝ) (ha : 0 < a) (h : t ^ 2 = C * a ^ 3) (h₁ : (1 : ℝ) ^ 2 = C * 1 ^ 3) :
    t ^ 2 / a ^ 3 = 1 ^ 2 / 1 ^ 3 ∧ a ^ 3 = t ^ 2 := by
  obtain rfl : C = 1 := by linarith
  exact ⟨by rw [h]; field_simp, by linarith⟩

example := kepler_za_zemljo 1 8 4 (by norm_num) (by norm_num) (by norm_num)

/-- Energija (kinetična in potencialna −G·m·M/R) je na ubežni meji nič: telo pride poljubno daleč in se tam ustavi.
obrazec: »v_e = \sqrt{\dfrac{2GM}{R}}« -/
theorem ubezna_hitrost (G M m R v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hE : m * v ^ 2 / 2 + -(G * m * M / R) = 0) :
    v = √(2 * G * M / R) := by
  refine koren hv ?_
  have : m * (v ^ 2 - 2 * G * M / R) = 0 := by linear_combination 2 * hE
  linarith [(mul_eq_zero.mp this).resolve_left hm.ne']

example := ubezna_hitrost 1 8 3 1 4 (by norm_num) (by norm_num) (by norm_num)

/-- Vrtilna količina m·r·v·sin θ glede na Sonce se ohrani; v periheliju in afeliju je hitrost pravokotna na
zveznico.
obrazec: »r_{\text{p}}\,v_{\text{p}} = r_{\text{a}}\,v_{\text{a}}« -/
theorem perihelij_afelij (m rp vp ra va θp θa : ℝ) (hm : 0 < m) (h₁ : θp = Real.pi / 2)
    (h₂ : θa = Real.pi / 2) (h : m * rp * vp * Real.sin θp = m * ra * va * Real.sin θa) :
    rp * vp = ra * va := by
  rw [h₁, h₂, Real.sin_pi_div_two] at h
  exact mul_left_cancel₀ hm.ne' (by linarith)

example := perihelij_afelij 1 1 40 40 1 (Real.pi / 2) (Real.pi / 2) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Nihanje -/

/-- Harmonično nihanje x(t) = x₀·sin ωt: hitrost in pospešek sta odvoda. Hitrost je po velikosti največ ωx₀ (v ravnovesni
legi), pospešek največ ω²x₀ (v skrajni legi), a = −ω²x in v² = ω²(x₀² − x²).
obrazec: »v_0 = \omega x_0«
obrazec: »v_{max} = A\omega«
obrazec: »a_0 = \omega^2 x_0«
obrazec: »a_{max} = A\omega^2« -/
theorem harmonicno (x₀ ω : ℝ) (x v a : ℝ → ℝ) (hx₀ : 0 ≤ x₀) (hω : 0 < ω) (hx : ∀ t, x t = x₀ * Real.sin (ω * t))
    (hv : ∀ t, HasDerivAt x (v t) t) (ha : ∀ t, HasDerivAt v (a t) t) :
    IsGreatest (Set.range fun t => |v t|) (ω * x₀) ∧ IsGreatest (Set.range fun t => |a t|) (ω ^ 2 * x₀) ∧
      ∀ t, a t = -ω ^ 2 * x t ∧ v t ^ 2 = ω ^ 2 * (x₀ ^ 2 - x t ^ 2) := by
  obtain rfl : x = fun t => x₀ * Real.sin (ω * t) := funext hx
  have hl : ∀ t : ℝ, HasDerivAt (fun t => ω * t) ω t := fun t => by simpa using (hasDerivAt_id t).const_mul ω
  obtain rfl : v = fun t => x₀ * (Real.cos (ω * t) * ω) := funext fun t => (hv t).unique ((hl t).sin.const_mul x₀)
  have e : ∀ t, a t = x₀ * (-Real.sin (ω * t) * ω * ω) := fun t =>
    (ha t).unique (((hl t).cos.mul_const ω).const_mul x₀)
  refine ⟨⟨⟨0, by simp [abs_of_nonneg (mul_nonneg hx₀ hω.le), mul_comm]⟩, ?_⟩, ⟨⟨Real.pi / 2 / ω, ?_⟩, ?_⟩,
    fun t => ⟨by rw [e]; ring, by linear_combination x₀ ^ 2 * ω ^ 2 * Real.sin_sq_add_cos_sq (ω * t)⟩⟩
  · rintro _ ⟨t, rfl⟩
    have := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one (ω * t)) (mul_nonneg hω.le hx₀)
    simp only [abs_mul, abs_of_nonneg hx₀, abs_of_pos hω]
    linarith
  · have h : ω * (Real.pi / 2 / ω) = Real.pi / 2 := by field_simp
    simp only [e, h, Real.sin_pi_div_two]
    rw [show x₀ * (-1 * ω * ω) = -(ω ^ 2 * x₀) by ring, abs_neg, abs_of_nonneg (by positivity)]
  · rintro _ ⟨t, rfl⟩
    have := mul_le_mul_of_nonneg_left (Real.abs_sin_le_one (ω * t)) (mul_nonneg (sq_nonneg ω) hx₀)
    simp only [e, abs_mul, abs_neg, abs_of_nonneg hx₀, abs_of_pos hω]
    nlinarith

private theorem nihaj_x (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * Real.sin (1 * t)) (Real.cos t) t := by
  simpa using Real.hasDerivAt_sin t

example := harmonicno 1 1 (fun t => 1 * Real.sin (1 * t)) Real.cos (fun t => -Real.sin t) (by norm_num) (by norm_num)
  (fun _ => rfl) nihaj_x Real.hasDerivAt_cos

/-- Utež na vzmeti: m·a = −k·x (drugi Newtonov in Hookov zakon). Če harmonično nihanje tej enačbi zadošča, je mω² = k.
obrazec: »k = m\omega^2« -/
theorem enacba_nihanja (m k x₀ ω : ℝ) (x v a : ℝ → ℝ) (hx₀ : 0 < x₀) (hω : 0 < ω)
    (hx : ∀ t, x t = x₀ * Real.sin (ω * t)) (hv : ∀ t, HasDerivAt x (v t) t) (ha : ∀ t, HasDerivAt v (a t) t)
    (hF : ∀ t, m * a t = -(k * x t)) : k = m * ω ^ 2 := by
  have h := hF (Real.pi / 2 / ω)
  rw [((harmonicno x₀ ω x v a hx₀.le hω hx hv ha).2.2 _).1, hx, show ω * (Real.pi / 2 / ω) = Real.pi / 2 by field_simp,
    Real.sin_pi_div_two] at h
  exact mul_right_cancel₀ hx₀.ne' (by linarith)

/-- Nitno nihalo za majhne odmike: tangentna sila je −mg·sin φ ≈ −mg·φ, zato m·l·φ'' = −m·g·φ; enako kot pri vzmeti. -/
theorem enacba_nihala (m g l φ₀ ω : ℝ) (φ v a : ℝ → ℝ) (hφ₀ : 0 < φ₀) (hω : 0 < ω)
    (hφ : ∀ t, φ t = φ₀ * Real.sin (ω * t)) (hv : ∀ t, HasDerivAt φ (v t) t) (ha : ∀ t, HasDerivAt v (a t) t)
    (hF : ∀ t, m * l * a t = -(m * g * φ t)) : m * g = m * l * ω ^ 2 :=
  enacba_nihanja (m * l) (m * g) φ₀ ω φ v a hφ₀ hω hφ hv ha hF

example := enacba_nihala 1 2 2 1 1 (fun t => 1 * Real.sin (1 * t)) Real.cos (fun t => -Real.sin t) (by norm_num)
  (by norm_num) (fun _ => rfl) nihaj_x Real.hasDerivAt_cos (fun t => by simp)

example := enacba_nihanja 2 2 1 1 (fun t => 1 * Real.sin (1 * t)) Real.cos (fun t => -Real.sin t) (by norm_num)
  (by norm_num) (fun _ => rfl) nihaj_x Real.hasDerivAt_cos (fun t => by simp)

/-- Lastno nihanje: k = mω² (`enacba_nihanja`), t₀ je perioda (`krozna_frekvenca`).
obrazec: »t_0 = 2\pi\sqrt{\dfrac{m}{k}}«
pogoj: »brez dušenja (pri šibkem dušenju približno)« -/
theorem nihajni_cas_vzmeti (m k ω t₀ : ℝ) (hm : 0 < m) (hω : 0 < ω) (h : k = m * ω ^ 2)
    (ht : t₀ = 2 * Real.pi / ω) : t₀ = 2 * Real.pi * √(m / k) := by
  rw [← koren (show 0 ≤ 1 / ω by positivity) (show (1 / ω) ^ 2 = m / k by rw [h]; field_simp), ht]
  ring

example := nihajni_cas_vzmeti 2 18 3 (2 * Real.pi / 3) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Iz k = mω² (`enacba_nihanja`), ω = 2π/t₀ (`krozna_frekvenca`) in ν = 1/t₀.
obrazec: »T = 2\pi\sqrt{\dfrac{m}{k}}«
obrazec: »\omega = \sqrt{\dfrac{k}{m}}«
obrazec: »\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}«
obrazec: »\nu_0' = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m'}}«
obrazec: »k = \dfrac{4\pi^2 m}{t_0^2}«
obrazec: »t_0 = 2\pi\sqrt{\dfrac{m}{k}} = \dfrac{1}{\nu}«
obrazec: »m = \dfrac{k}{4\pi^2 \nu^2}«
obrazec: »T^2 = \dfrac{4\pi^2}{k}\, m« -/
theorem nihaj_na_vzmeti (m k ω t₀ ν : ℝ) (hm : 0 < m) (hω : 0 < ω) (h : k = m * ω ^ 2)
    (ht : t₀ = 2 * Real.pi / ω) (hν : ν = 1 / t₀) :
    t₀ = 2 * Real.pi * √(m / k) ∧ ω = √(k / m) ∧ ν = 1 / (2 * Real.pi) * √(k / m) ∧
    k = 4 * Real.pi ^ 2 * m / t₀ ^ 2 ∧ t₀ = 1 / ν ∧ m = k / (4 * Real.pi ^ 2 * ν ^ 2) ∧
    t₀ ^ 2 = 4 * Real.pi ^ 2 / k * m := by
  have hπ := Real.pi_pos
  have h₁ : ω = √(k / m) := koren hω.le (by rw [h]; field_simp)
  have h₂ : 1 / ω = √(m / k) := koren (by positivity) (by rw [h]; field_simp)
  refine ⟨by rw [← h₂, ht]; ring, h₁, by rw [← h₁, hν, ht]; field_simp, ?_, by rw [hν]; simp, ?_, ?_⟩
  · rw [ht, h]; field_simp; ring
  · rw [hν, ht, h]; field_simp; ring
  · rw [ht, h]; field_simp; ring

example := nihaj_na_vzmeti 2 2 1 (2 * Real.pi) (1 / (2 * Real.pi)) (by norm_num) (by norm_num) (by norm_num)
  (by ring) (by ring)

/-- V resonanci je frekvenca vsiljevanja ν enaka lastni frekvenci ν₀; za to je k = m·(2πν₀)² (`enacba_nihanja`).
obrazec: »\nu = \nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}« -/
theorem resonanca_stroja (m k ν ν₀ : ℝ) (hm : 0 < m) (hν₀ : 0 < ν₀) (hr : ν = ν₀)
    (h : k = m * (2 * Real.pi * ν₀) ^ 2) : ν = ν₀ ∧ ν₀ = 1 / (2 * Real.pi) * √(k / m) := by
  have hπ := Real.pi_pos
  have e : 2 * Real.pi * ν₀ = √(k / m) := koren (by positivity) (by rw [h]; field_simp)
  refine ⟨hr, ?_⟩
  rw [← e]
  field_simp

example := resonanca_stroja 1 (4 * Real.pi ^ 2) 1 1 (by norm_num) (by norm_num) rfl (by ring)

/-- Nitno nihalo: za majhne kote je mg = ml·ω² (`enacba_nihala`), ω = 2π/t₀.
obrazec: »t_0 = 2\pi\sqrt{\dfrac{l}{g}}«
obrazec: »T = 2\pi\sqrt{\dfrac{L}{g}}«
obrazec: »l = \dfrac{g\, t_0^2}{4\pi^2}«
obrazec: »l = \dfrac{g t_0^2}{4\pi^2}«
obrazec: »L = g\left(\dfrac{T}{2\pi}\right)^2«
obrazec: »g = \dfrac{4\pi^2 l}{t_0^2}«
obrazec: »g = \dfrac{4\pi^2 l}{T^2}«
obrazec: »T^2 = \dfrac{4\pi^2}{g}\, l«
pogoj: »majhni odmiki (sin φ ≈ φ)« -/
theorem nitno_nihalo (m g l ω t₀ : ℝ) (hm : 0 < m) (hl : 0 < l) (hω : 0 < ω) (h : m * g = m * l * ω ^ 2)
    (ht : t₀ = 2 * Real.pi / ω) :
    t₀ = 2 * Real.pi * √(l / g) ∧ l = g * t₀ ^ 2 / (4 * Real.pi ^ 2) ∧ l = g * (t₀ / (2 * Real.pi)) ^ 2 ∧
    g = 4 * Real.pi ^ 2 * l / t₀ ^ 2 ∧ t₀ ^ 2 = 4 * Real.pi ^ 2 / g * l := by
  have hπ := Real.pi_pos
  have h₀ : g = l * ω ^ 2 := mul_left_cancel₀ hm.ne' (by linarith)
  have h₂ : 1 / ω = √(l / g) := koren (by positivity) (by rw [h₀]; field_simp)
  refine ⟨by rw [← h₂, ht]; ring, ?_, ?_, ?_, ?_⟩
  · rw [ht, h₀]; field_simp; ring
  · rw [ht, h₀]; field_simp
  · rw [ht, h₀]; field_simp; ring
  · rw [ht, h₀]; field_simp; ring

example := nitno_nihalo 3 10 2.5 2 Real.pi (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-- V dvigalu s pospeškom a navzdol (g₁) oziroma navzgor (g₂) je navidezna teža mirujočega telesa m·g ∓ m·a.
obrazec: »g_{eff} = g - a«
obrazec: »g_{eff} = g + a« -/
theorem navidezna_teza (m g a g₁ g₂ : ℝ) (hm : 0 < m) (h₁ : m * g₁ = m * g - m * a)
    (h₂ : m * g₂ = m * g + m * a) : g₁ = g - a ∧ g₂ = g + a := by
  exact ⟨mul_left_cancel₀ hm.ne' (by linarith), mul_left_cancel₀ hm.ne' (by linarith)⟩

example := navidezna_teza 1 10 4 6 14 (by norm_num) (by norm_num) (by norm_num)

/-- Na nihalo v dvigalu deluje navidezna teža m·g' (g' = g ± a, `navidezna_teza`). Nihajni čas je C·√(l/g), kjer je
C pri isti amplitudi isti (za majhne odmike 2π, `nitno_nihalo`).
obrazec: »T = T_0\sqrt{\dfrac{g}{g_{eff}}}« -/
theorem nihalo_v_dvigalu (C g ge l T₀ T : ℝ) (hg : 0 < g) (hge : 0 < ge) (hl : 0 < l)
    (hT₀ : T₀ = C * √(l / g)) (hT : T = C * √(l / ge)) : T = T₀ * √(g / ge) := by
  rw [hT, hT₀, mul_assoc C √(l / g), ← Real.sqrt_mul (show 0 ≤ l / g by positivity)]
  congr 2
  field_simp

example := nihalo_v_dvigalu 3 10 2.5 10 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [show √(10 / 2.5 : ℝ) = 2 from (koren (by norm_num) (by norm_num)).symm]; ring)

/-- N nihajev traja t: t = N·t₀.
obrazec: »t_0 = \dfrac{t}{N}« -/
theorem stetje_nihajev (t N t₀ : ℝ) (hN : 0 < N) (h : t = N * t₀) : t₀ = t / N := by
  subst h
  field_simp

example := stetje_nihajev 20 25 0.8 (by norm_num) (by norm_num)

/-- Nihanje na vzmeti: v skrajni legi je vsa energija prožnostna, v ravnovesni kinetična, vmes obojna; pri nitnem
nihalu namesto prožnostne potencialna. Pri navpični vzmeti x merimo od ravnovesne lege (teža je všteta). Tu je k
= mω² (`enacba_nihanja`).
obrazec: »\dfrac{k x_0^2}{2} = \dfrac{m v_0^2}{2}«
obrazec: »v_0 = x_0\sqrt{\dfrac{k}{m}}«
obrazec: »\dfrac{1}{2} k x_0^2 = \dfrac{1}{2} k x^2 + \dfrac{1}{2} m v^2«
obrazec: »v = \sqrt{\dfrac{k (x_0^2 - x^2)}{m}}«
obrazec: »v = \omega\sqrt{A^2 - x^2}« -/
theorem energija_nihanja (m k ω x₀ v₀ x v : ℝ) (hm : 0 < m) (hω : 0 < ω) (hx₀ : 0 ≤ x₀) (hv₀ : 0 ≤ v₀)
    (hv : 0 ≤ v) (hkω : k = m * ω ^ 2) (h₀ : k * x₀ ^ 2 / 2 + 0 = 0 + m * v₀ ^ 2 / 2)
    (h : k * x₀ ^ 2 / 2 + 0 = k * x ^ 2 / 2 + m * v ^ 2 / 2) :
    k * x₀ ^ 2 / 2 = m * v₀ ^ 2 / 2 ∧ v₀ = x₀ * √(k / m) ∧
    1 / 2 * k * x₀ ^ 2 = 1 / 2 * k * x ^ 2 + 1 / 2 * m * v ^ 2 ∧ v = √(k * (x₀ ^ 2 - x ^ 2) / m) ∧
    v = ω * √(x₀ ^ 2 - x ^ 2) := by
  have h₁ : v₀ ^ 2 = x₀ ^ 2 * (k / m) := by field_simp; linarith
  have h₂ : v ^ 2 = k * (x₀ ^ 2 - x ^ 2) / m := by field_simp; linarith
  have h₃ : (v / ω) ^ 2 = x₀ ^ 2 - x ^ 2 := by rw [div_pow, h₂, hkω]; field_simp
  refine ⟨by linarith, ?_, by linarith, koren hv h₂, ?_⟩
  · rw [koren hv₀ h₁, Real.sqrt_mul (sq_nonneg x₀), Real.sqrt_sq hx₀]
  · rw [← koren (by positivity) h₃]; field_simp

example := energija_nihanja 1 4 2 5 10 3 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Po `nihaj_na_vzmeti` je t² = 4π²m/k; vzmet je ista (k), masa se poveča za Δm.
obrazec: »\dfrac{m + \Delta m}{m} = \left(\dfrac{t_2}{t_1}\right)^2« -/
theorem dodana_masa (m dm k t₁ t₂ : ℝ) (hm : 0 < m) (hk : 0 < k) (hdm : 0 < dm)
    (h₁ : t₁ = 2 * Real.pi * √(m / k)) (h₂ : t₂ = 2 * Real.pi * √((m + dm) / k)) :
    (m + dm) / m = (t₂ / t₁) ^ 2 := by
  have hπ := Real.pi_pos
  rw [div_pow, h₁, h₂, mul_pow _ √((m + dm) / k), mul_pow _ √(m / k),
    Real.sq_sqrt (show 0 ≤ (m + dm) / k by positivity), Real.sq_sqrt (show 0 ≤ m / k by positivity)]
  field_simp

example := dodana_masa 1 3 1 (2 * Real.pi) (4 * Real.pi) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by rw [show √((1 + 3) / 1 : ℝ) = 2 from (koren (by norm_num) (by norm_num)).symm]; ring)

/-- Ista masa, vzmet zamenjamo: ν = √(k/m)/(2π) (`nihaj_na_vzmeti`).
obrazec: »\dfrac{k'}{k} = \left(\dfrac{\nu_0'}{\nu_0}\right)^2« -/
theorem trsa_brv (m k k₂ ν ν₂ : ℝ) (hm : 0 < m) (hk : 0 < k) (hk₂ : 0 < k₂)
    (h₁ : ν = 1 / (2 * Real.pi) * √(k / m)) (h₂ : ν₂ = 1 / (2 * Real.pi) * √(k₂ / m)) :
    k₂ / k = (ν₂ / ν) ^ 2 := by
  have hπ := Real.pi_pos
  rw [div_pow, h₁, h₂, mul_pow _ √(k₂ / m), mul_pow _ √(k / m), Real.sq_sqrt (show 0 ≤ k₂ / m by positivity),
    Real.sq_sqrt (show 0 ≤ k / m by positivity)]
  field_simp

example := trsa_brv 1 1 4 (1 / (2 * Real.pi)) (1 / Real.pi) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by rw [show √(4 / 1 : ℝ) = 2 from (koren (by norm_num) (by norm_num)).symm]; field_simp)

/-- Vsak korak dolžine s je en sunek: v času t je N korakov, frekvenca ν₀ = N/t, pot N·s.
obrazec: »v = \nu_0\, s« -/
theorem hoja_po_brvi (N t s ν v : ℝ) (hν : ν = N / t) (hv : v = N * s / t) : v = ν * s := by
  subst hν hv
  ring

example := hoja_po_brvi 20 10 0.7 2 1.4 (by norm_num) (by norm_num)

/-- Amplituda pojema po x₀(t) = x₀(0)·e^(−t/τ); razpolovni čas t½ je čas, ko pade na polovico.
obrazec: »x_0(t) = x_0(0) \cdot \left(\dfrac{1}{2}\right)^{t/t_{1/2}}«
obrazec: »\dfrac{x_0(t)}{x_0(0)} = \left(\dfrac{1}{2}\right)^{t/t_{1/2}}«
obrazec: »\dfrac{x_0'}{x_0} = \left(\dfrac{1}{2}\right)^{t_0/t_{1/2}}«
obrazec: »t = \tau \ln\dfrac{x_0(0)}{x_0(t)}«
obrazec: »t_{1/2} = \dfrac{t \ln 2}{\ln\big(x_0(0)/x_0(t)\big)}« -/
theorem duseno_razpolovitev (A₀ A τ t th : ℝ) (hA₀ : 0 < A₀) (hτ : 0 < τ) (ht : 0 < t)
    (h : A = A₀ * Real.exp (-t / τ)) (hh : A₀ / 2 = A₀ * Real.exp (-th / τ)) :
    A = A₀ * (1 / 2) ^ (t / th) ∧ A / A₀ = (1 / 2) ^ (t / th) ∧ t = τ * Real.log (A₀ / A) ∧
    th = t * Real.log 2 / Real.log (A₀ / A) := by
  have hl := Real.log_pos one_lt_two
  have h₁ : th = τ * Real.log 2 := by
    have h₂ : Real.exp (-th / τ) = 1 / 2 := mul_left_cancel₀ hA₀.ne' (by linarith)
    have h₃ := congrArg Real.log h₂
    rw [Real.log_exp, one_div, Real.log_inv] at h₃
    field_simp at h₃
    linarith
  have h₄ : Real.exp (-t / τ) = (1 / 2) ^ (t / th) := by
    rw [Real.rpow_def_of_pos (by norm_num), one_div, Real.log_inv, h₁]
    congr 1
    field_simp
  have h₅ : Real.log (A₀ / A) = t / τ := by
    rw [h, ← div_div, div_self hA₀.ne', one_div, ← Real.exp_neg, Real.log_exp]
    ring
  refine ⟨by rw [h, h₄], by rw [h, h₄]; field_simp, by rw [h₅]; field_simp, ?_⟩
  rw [h₅, h₁]
  field_simp

example := duseno_razpolovitev 2 1 (1 / Real.log 2) 1 1 (by norm_num)
  (one_div_pos.mpr (Real.log_pos one_lt_two)) (by norm_num)
  (by rw [div_div_eq_mul_div, div_one, neg_one_mul, Real.exp_neg, Real.exp_log two_pos]; norm_num)
  (by rw [div_div_eq_mul_div, div_one, neg_one_mul, Real.exp_neg, Real.exp_log two_pos]; norm_num)

/-- V skrajni legi (v = 0) je vsa energija nihanja prožnostna, W = k·x₀²/2, zato je sorazmerna s kvadratom
amplitude; razlika gre v toploto.
obrazec: »W = \dfrac{1}{2} k x_0^2«
obrazec: »\dfrac{W'}{W} = \left(\dfrac{x_0'}{x_0}\right)^2«
obrazec: »\dfrac{W'}{W} = \left(\dfrac{x_0(t)}{x_0(0)}\right)^2«
obrazec: »Q = W - W'«
obrazec: »\dfrac{\Delta W}{W} = 1 - \dfrac{W'}{W}« -/
theorem energija_dusenega (k A A₁ W W₁ Q : ℝ) (hk : 0 < k) (hA : 0 < A) (h : W = k * A ^ 2 / 2)
    (h₁ : W₁ = k * A₁ ^ 2 / 2) (hQ : W = W₁ + Q) :
    W = 1 / 2 * k * A ^ 2 ∧ W₁ / W = (A₁ / A) ^ 2 ∧ Q = W - W₁ ∧ Q / W = 1 - W₁ / W := by
  have hW : W ≠ 0 := by rw [h]; positivity
  refine ⟨by linarith, by rw [h, h₁]; field_simp, by linarith, ?_⟩
  rw [show Q = W - W₁ by linarith]
  field_simp

example := energija_dusenega 100 0.2 0.1 2 0.5 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Vrtenje togih teles -/

/-- Vztrajnostni moment je vsota (integral) mase krat kvadrat razdalje od osi. Obroč: vsa masa na razdalji R. Valj ali
plošča: kolobar s polmerom r ima ploščino 2πr·dr. Polna krogla: vodoravna rezina na višini z je plošča s polmerom² R² − z²
in momentom dm·(R² − z²)/2. Tanka krogelna lupina: pas med z in z + dz ima ploščino 2πR·dz in je od osi oddaljen √(R² − z²).
obrazec: »I = MR^2«
obrazec: »I_{cm} = MR^2«
obrazec: »I = \tfrac{1}{2}MR^2«
obrazec: »I_{cm} = \tfrac{1}{2}MR^2«
obrazec: »I_{cm} = \tfrac{2}{5}MR^2«
obrazec: »I = \tfrac{2}{3}MR^2«
obrazec: »I_{cm} = \tfrac{2}{3}MR^2« -/
theorem vztrajnostni_momenti (M R Iobr Ival Ikro Ilup : ℝ) (hR : 0 < R)
    (h₁ : Iobr = ∫ _φ in (0 : ℝ)..2 * Real.pi, M / (2 * Real.pi) * R ^ 2)
    (h₂ : Ival = ∫ r in (0 : ℝ)..R, M / (Real.pi * R ^ 2) * (2 * Real.pi * r) * r ^ 2)
    (h₃ : Ikro = ∫ z in -R..R, M / (4 / 3 * Real.pi * R ^ 3) * (Real.pi * (R ^ 2 - z ^ 2)) * (R ^ 2 - z ^ 2) / 2)
    (h₄ : Ilup = ∫ z in -R..R, M / (4 * Real.pi * R ^ 2) * (2 * Real.pi * R) * (R ^ 2 - z ^ 2)) :
    Iobr = M * R ^ 2 ∧ Ival = 1 / 2 * M * R ^ 2 ∧ Ikro = 2 / 5 * M * R ^ 2 ∧ Ilup = 2 / 3 * M * R ^ 2 := by
  have hπ := Real.pi_pos
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h₁, intervalIntegral.integral_const]
    simp only [sub_zero, smul_eq_mul]
    field_simp
  · have e : (fun r : ℝ => M / (Real.pi * R ^ 2) * (2 * Real.pi * r) * r ^ 2) = fun r => 2 * M / R ^ 2 * r ^ 3 := by
      funext r; field_simp
    rw [h₂, e, intervalIntegral.integral_const_mul, integral_pow]
    norm_num
    field_simp
    ring
  · have e : (fun z : ℝ => M / (4 / 3 * Real.pi * R ^ 3) * (Real.pi * (R ^ 2 - z ^ 2)) * (R ^ 2 - z ^ 2) / 2) =
        fun z => 3 * M / (8 * R ^ 3) * (R ^ 4 - 2 * R ^ 2 * z ^ 2 + z ^ 4) := by
      funext z; field_simp; ring
    rw [h₃, e, intervalIntegral.integral_const_mul, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const,
      intervalIntegral.integral_const_mul, integral_pow, integral_pow]
    simp only [smul_eq_mul]
    norm_num
    field_simp
    ring
  · have e : (fun z : ℝ => M / (4 * Real.pi * R ^ 2) * (2 * Real.pi * R) * (R ^ 2 - z ^ 2)) =
        fun z => M / (2 * R) * (R ^ 2 - z ^ 2) := by
      funext z; field_simp; ring
    rw [h₄, e, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const, integral_pow]
    simp only [smul_eq_mul]
    norm_num
    field_simp
    ring

example := vztrajnostni_momenti 2 1 _ _ _ _ (by norm_num) rfl rfl rfl rfl

/-- Izrek o vzporednih oseh (Steinerjev izrek) za telo iz točk z masami m i in legami (x i, y i), izhodišče je v težišču; os
gre skozi točko (a, b) na razdalji d. Za zvezno telo velja isto v limiti drobnih delov.
obrazec: »I = I_{cm} + M d^2« -/
theorem steiner {ι : Type} (s : Finset ι) (m x y : ι → ℝ) (a b d M Icm I : ℝ) (hM : M = ∑ i ∈ s, m i)
    (hx : ∑ i ∈ s, m i * x i = 0) (hy : ∑ i ∈ s, m i * y i = 0) (hd : d ^ 2 = a ^ 2 + b ^ 2)
    (hcm : Icm = ∑ i ∈ s, m i * (x i ^ 2 + y i ^ 2)) (hI : I = ∑ i ∈ s, m i * ((x i - a) ^ 2 + (y i - b) ^ 2)) :
    I = Icm + M * d ^ 2 := by
  have e : ∀ i ∈ s, m i * ((x i - a) ^ 2 + (y i - b) ^ 2) =
      m i * (x i ^ 2 + y i ^ 2) - 2 * a * (m i * x i) - 2 * b * (m i * y i) + m i * d ^ 2 := fun i _ => by
    rw [hd]; ring
  rw [hI, Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, ← Finset.mul_sum, hx, hy, ← Finset.sum_mul, ← hcm, ← hM]
  ring

example := steiner (Finset.range 2) (fun _ => 1) (fun i => 2 * i - 1) (fun _ => 0) 3 4 5 2 2 52
  (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ]) (by norm_num) (by norm_num)
  (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- Kinetična energija vrtenja: točka z maso m i na razdalji r i od osi ima hitrost ω·r i; vztrajnostni moment je Σ m i·r i².
Navor je Σ m i·a i·r i (tangentne sile), tangentni pospešek a i = α·r i. Za zvezno telo velja isto v limiti drobnih delov.
obrazec: »K = \tfrac{1}{2} I \omega^2«
obrazec: »\tau = I \alpha« -/
theorem vrtenje_togega_telesa {ι : Type} (s : Finset ι) (m r : ι → ℝ) (ω α I K τ : ℝ)
    (hI : I = ∑ i ∈ s, m i * r i ^ 2)
    (hK : K = ∑ i ∈ s, m i * (ω * r i) ^ 2 / 2) (hτ : τ = ∑ i ∈ s, m i * (α * r i) * r i) :
    K = 1 / 2 * I * ω ^ 2 ∧ τ = I * α := by
  rw [hK, hτ, hI]
  refine ⟨?_, ?_⟩
  · rw [Finset.mul_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by ring
  · rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by ring

example := vrtenje_togega_telesa (Finset.range 2) (fun _ => 1) (fun i => 1 + i) 2 3 5 10 15
  (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- Vrv vleče tangentno na obodu: navor je τ = F·R; iz mirovanja kotna hitrost raste enakomerno (ω₀ = 0).
obrazec: »\tau = F R = I\alpha«
obrazec: »\omega = \alpha t« -/
theorem skripec_z_vrvjo (τ F R I α ω ω₀ t : ℝ) (h₁ : τ = F * R) (h₂ : τ = I * α) (h₀ : ω₀ = 0)
    (hω : ω = ω₀ + α * t) : τ = F * R ∧ F * R = I * α ∧ ω = α * t := by
  exact ⟨h₁, h₁ ▸ h₂, by rw [hω, h₀, zero_add]⟩

example := skripec_z_vrvjo 5 10 0.5 1.25 4 12 0 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zunanjih navorov ni, zato se vrtilna količina L = Iω ohrani. Plošči se po stiku vrtita skupaj; kepa se prilepi
na rob (R).
obrazec: »I_1 \omega_1 = I_2 \omega_2«
obrazec: »I_1\omega_1 + I_2\omega_2 = (I_1 + I_2)\omega«
obrazec: »I_2 = \tfrac{1}{2}MR^2 + mR^2« -/
theorem vrtilna_kolicina (I₁ I₂ ω₁ ω₂ L₁ L₂ J₁ J₂ u₁ u₂ u M m R Ip Ik Is : ℝ) (h₁ : L₁ = I₁ * ω₁)
    (h₂ : L₂ = I₂ * ω₂) (hL : L₁ = L₂) (hJ : J₁ * u₁ + J₂ * u₂ = J₁ * u + J₂ * u)
    (hp : Ip = 1 / 2 * M * R ^ 2) (hk : Ik = m * R ^ 2) (hs : Is = Ip + Ik) :
    I₁ * ω₁ = I₂ * ω₂ ∧ J₁ * u₁ + J₂ * u₂ = (J₁ + J₂) * u ∧ Is = 1 / 2 * M * R ^ 2 + m * R ^ 2 := by
  exact ⟨by rw [← h₁, ← h₂, hL], by rw [hJ]; ring, by rw [hs, hp, hk]⟩

example := vrtilna_kolicina 3.6 2.7 3 4 10.8 10.8 0.2 0.3 20 0 8 6 0.5 0.4 0.48 0.08 0.56 (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kotaljenje brez drsenja: ω = v/r; vrtilni del energije je K (`vrtenje_togega_telesa`). Višina h se porabi za
premikanje in vrtenje: mgh = mv²/2 + Iω²/2.
obrazec: »K_{rot} = \tfrac{1}{2}I\omega^2 = \tfrac{1}{2}mv^2 \cdot \dfrac{I}{mR^2}«
obrazec: »m g h = \tfrac{1}{2} m v^2 + \tfrac{1}{2} J \omega^2«
obrazec: »v = \sqrt{\dfrac{2gh}{1 + \dfrac{I}{mR^2}}}«
obrazec: »v = \sqrt{\dfrac{2 g h}{1 + J/(m r^2)}}« -/
theorem kotaljenje (m g h v I ω r K : ℝ) (hm : 0 < m) (hr : 0 < r) (hI : 0 ≤ I) (hv : 0 ≤ v)
    (hω : ω = v / r) (hK : K = 1 / 2 * I * ω ^ 2) (hE : m * g * h = m * v ^ 2 / 2 + K) :
    K = 1 / 2 * I * ω ^ 2 ∧ K = 1 / 2 * m * v ^ 2 * (I / (m * r ^ 2)) ∧
    m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * I * ω ^ 2 ∧ v = √(2 * g * h / (1 + I / (m * r ^ 2))) := by
  have h₁ : K = 1 / 2 * m * v ^ 2 * (I / (m * r ^ 2)) := by rw [hK, hω]; field_simp
  refine ⟨hK, h₁, by rw [← hK]; linarith, koren hv ?_⟩
  rw [eq_div_iff (by positivity)]
  rw [h₁] at hE
  refine mul_left_cancel₀ hm.ne' ?_
  linear_combination -2 * hE

example := kotaljenje 1 10 7.5 10 0.5 10 1 25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Ob klancu: mg·sin θ − F_l = m·a, navor lepenja F_l·R = I·α, brez drsenja α = a/R.
obrazec: »a = \dfrac{g \sin\theta}{1 + \dfrac{I}{mR^2}}« -/
theorem kotaljenje_po_klancu (m g θ F a I R α : ℝ) (hm : 0 < m) (hR : 0 < R) (hI : 0 ≤ I)
    (h₁ : m * g * Real.sin θ - F = m * a) (h₂ : F * R = I * α) (hα : α = a / R) :
    a = g * Real.sin θ / (1 + I / (m * R ^ 2)) := by
  have h₃ : F = I * a / R ^ 2 := by rw [hα] at h₂; field_simp at h₂ ⊢; linarith
  rw [eq_div_iff (by positivity)]
  rw [h₃] at h₁
  refine mul_left_cancel₀ hm.ne' ?_
  have : m * (a * (1 + I / (m * R ^ 2))) = m * a + I * a / R ^ 2 := by field_simp
  linarith

example := kotaljenje_po_klancu 2 15 (Real.pi / 2) 10 10 1 1 10 (by norm_num) (by norm_num) (by norm_num)
  (by rw [Real.sin_pi_div_two]; norm_num) (by norm_num) (by norm_num)

/-! ## Navor, vzvodi, enostavna orodja -/

/-- Navor sile, ki deluje pravokotno na ročico r (kot 90°): M = F·r·sin 90°.
obrazec: »M = F\,r \Rightarrow F = \dfrac{M}{r}«
obrazec: »M = F_g\,r« -/
theorem navor (M F r : ℝ) (hr : 0 < r) (h : M = F * r * Real.sin (Real.pi / 2)) :
    M = F * r ∧ (M = F * r → F = M / r) := by
  rw [Real.sin_pi_div_two, mul_one] at h
  exact ⟨h, fun h => by rw [h]; field_simp⟩

example := navor 20 50 0.4 (by norm_num) (by norm_num)

/-- Ravnovesje: navora sil na nasprotnih straneh osi sta enaka (vsota navorov s predznakom je nič).
obrazec: »m_1 r_1 = m_2 r_2«
obrazec: »W_1 d_1 = W_2 d_2«
obrazec: »m_1\,g\,d_1 = m_2\,g\,d_2«
obrazec: »F\,r_2 = m\,g\,r_1« -/
theorem gugalnica (m₁ m₂ g r₁ r₂ W₁ W₂ : ℝ) (hg : 0 < g) (h₁ : W₁ = m₁ * g) (h₂ : W₂ = m₂ * g)
    (h : W₁ * r₁ - W₂ * r₂ = 0) :
    W₁ * r₁ = W₂ * r₂ ∧ m₁ * r₁ = m₂ * r₂ ∧ m₁ * g * r₁ = m₂ * g * r₂ ∧ W₂ * r₂ = m₁ * g * r₁ := by
  have h' : W₁ * r₁ = W₂ * r₂ := by linarith
  refine ⟨h', mul_left_cancel₀ hg.ne' ?_, ?_, ?_⟩ <;> rw [h₁, h₂] at h' <;> first | linarith | (rw [h₂]; linarith)

example := gugalnica 30 40 10 2 1.5 300 400 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Navora na nasprotnih straneh osi imata nasprotna predznaka; velikost vsote je absolutna vrednost.
obrazec: »\tau_{net} = |W_1 d_1 - W_2 d_2|« -/
theorem rezultanta_navorov (W₁ W₂ d₁ d₂ τ₁ τ₂ τ : ℝ) (h₁ : τ₁ = W₁ * d₁) (h₂ : τ₂ = -(W₂ * d₂))
    (h : τ = |τ₁ + τ₂|) : τ = |W₁ * d₁ - W₂ * d₂| := by
  rw [h, h₁, h₂, sub_eq_add_neg]

example := rezultanta_navorov 30 30 20 30 600 (-900) 300 (by norm_num) (by norm_num)
  (by norm_num [abs_of_neg])

/-- Lahka palica dolžine L z utežema na krajiščih, podprta na razdalji x od prve: ravnovesje navorov glede na
podporo.
obrazec: »m_1\,g\,x = m_2\,g\,(L - x)«
obrazec: »x = \dfrac{m_2\,L}{m_1 + m_2}« -/
theorem podprta_palica (m₁ m₂ g L x r₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hg : 0 < g) (hr : L = x + r₂)
    (h : m₁ * g * x - m₂ * g * r₂ = 0) : m₁ * g * x = m₂ * g * (L - x) ∧ x = m₂ * L / (m₁ + m₂) := by
  obtain rfl : r₂ = L - x := by linarith
  refine ⟨by linarith, ?_⟩
  rw [eq_div_iff (by positivity)]
  exact mul_left_cancel₀ hg.ne' (by linarith)

example := podprta_palica 4 6 10 1 0.6 0.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Deska z maso M in oseba z maso m mirujeta: podpori skupaj nosita težo.
obrazec: »R_A + R_B = (M + m) g« -/
theorem deska_na_podporah (RA RB M m g : ℝ) (h : RA + RB - M * g - m * g = (M + m) * 0) :
    RA + RB = (M + m) * g := by
  linarith

example := deska_na_podporah 575 325 40 50 10 (by norm_num)

/-- Vzvod v ravnovesju: E·(ročica sile) = L·(ročica bremena). Mehanska prednost je MA = L/E.
obrazec: »E \cdot \text{effort arm} = L \cdot \text{load arm}«
obrazec: »MA = \dfrac{\text{effort arm}}{\text{load arm}}« -/
theorem vzvod (E L a b MA : ℝ) (hE : 0 < E) (hb : 0 < b) (h : E * a - L * b = 0) (hMA : MA = L / E) :
    E * a = L * b ∧ MA = a / b := by
  refine ⟨by linarith, ?_⟩
  rw [hMA, div_eq_div_iff hE.ne' hb.ne']
  linarith

example := vzvod 50 150 24 8 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- MA = L/E, VR = d_E/d_L; izkoristek je koristno delo L·d_L skozi vloženo E·d_E, v odstotkih krat 100 %.
obrazec: »\eta = \dfrac{MA}{VR} \times 100\,\%«
obrazec: »\eta = \dfrac{MA}{VR}«
obrazec: »MA = \eta \cdot VR«
obrazec: »E = \dfrac{L}{MA}«
obrazec: »W_{waste} = W_{in} - W_{out}« -/
theorem izkoristek_orodja (L E dE dL MA VR η Win Wout Ww : ℝ) (hL : 0 < L) (hE : 0 < E) (hdE : 0 < dE)
    (hdL : 0 < dL) (hMA : MA = L / E) (hVR : VR = dE / dL) (hin : Win = E * dE) (hout : Wout = L * dL)
    (hη : η = Wout / Win) (hw : Win = Wout + Ww) :
    η = MA / VR ∧ MA = η * VR ∧ E = L / MA ∧ Ww = Win - Wout := by
  have h : η = MA / VR := by rw [hη, hin, hout, hMA, hVR]; field_simp
  have hVR' : VR ≠ 0 := by rw [hVR]; positivity
  exact ⟨h, by rw [h]; field_simp, by rw [hMA]; field_simp, by linarith⟩

example := izkoristek_orodja 90 30 4 1 3 4 0.75 120 90 30 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Brez trenja in teže škripca je koristno delo enako vloženemu: L·d_L = E·d_E.
obrazec: »E = \dfrac{L}{MA},\quad MA = VR« -/
theorem idealno_orodje (L E dE dL MA VR : ℝ) (hL : 0 < L) (hE : 0 < E) (hdL : 0 < dL) (hMA : MA = L / E)
    (hVR : VR = dE / dL) (h : L * dL = E * dE) : E = L / MA ∧ MA = VR := by
  refine ⟨by rw [hMA]; field_simp, ?_⟩
  rw [hMA, hVR, div_eq_div_iff hE.ne' hdL.ne']
  linarith

example := idealno_orodje 150 150 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Škripčevje z n škripci ima n vrvi, ki nosijo breme (z izgubami ali brez): ko se breme dvigne za d, se vsaka skrajša za d,
roka izvleče n·d.
obrazec: »VR = n« -/
theorem prestava_skripcevja (n : ℕ) (d dE VR : ℝ) (hd : 0 < d) (hdE : dE = ∑ _i : Fin n, d) (hVR : VR = dE / d) :
    VR = n := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hdE
  rw [hVR, hdE]
  field_simp

example := prestava_skripcevja 5 2 10 5 (by norm_num) (by norm_num [Finset.sum_const]) (by norm_num)

/-- Škripčevje z n vrvmi, ki nosijo breme (n škripcev, `prestava_skripcevja`). V vsaki vrvi je sila E; brez trenja
nosijo breme L in premični blok s težo w. Koristno delo je L·d, vloženo E·n·d.
obrazec: »2E = L + w«
obrazec: »E = \dfrac{L + w}{n}«
obrazec: »\eta = \dfrac{MA}{VR} = \dfrac{L}{L + w}« -/
theorem skripcevje (d dE VR E L w MA η : ℝ) (n : ℕ) (hd : 0 < d) (hE : 0 < E) (hL : 0 < L) (hn : 0 < n)
    (hdE : dE = ∑ _i : Fin n, d) (hVR : VR = dE / d) (h : ∑ _i : Fin n, E - (L + w) = 0) (hMA : MA = L / E)
    (hη : η = L * d / (E * dE)) :
    (n = 2 → 2 * E = L + w) ∧ E = (L + w) / n ∧ η = MA / VR ∧ η = L / (L + w) := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hdE h
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h₁ : n * E = L + w := by linarith
  have h₂ : VR = n := by rw [hVR, hdE]; field_simp
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro rfl; simpa using h₁
  · rw [← h₁]; field_simp
  · rw [hη, hMA, h₂, hdE]; field_simp
  · rw [hη, hdE, ← h₁]; field_simp

example := skripcevje 1 2 2 225 400 50 (16 / 9) (8 / 9) 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [Finset.sum_const]) (by norm_num) (by norm_num [Finset.sum_const])
  (by norm_num) (by norm_num)

/-- Zaporedno vezani gibljivi škripci: vsak razpolovi silo, F i + 1 = F i / 2, F 0 = mg. Izkoristek η pomeni, da je potrebna
sila F = F n/η.
obrazec: »F = \dfrac{m g}{2^n \, \eta}« -/
theorem gibljivi_skripci (n : ℕ) (m g η F : ℝ) (S : ℕ → ℝ) (h₀ : S 0 = m * g) (hS : ∀ i, S (i + 1) = S i / 2)
    (hη : 0 < η) (h : η = S n / F) (hF : 0 < F) : F = m * g / (2 ^ n * η) := by
  have e : ∀ k, S k = m * g / 2 ^ k := fun k => by
    induction k with
    | zero => simpa using h₀
    | succ k ih => rw [hS, ih, pow_succ, div_div]
  rw [e n] at h
  rw [eq_div_iff (by positivity), h]
  field_simp

example := gibljivi_skripci 2 80 10 0.8 250 (fun i => 800 / 2 ^ i) (by norm_num) (fun i => by rw [pow_succ, div_div])
  (by norm_num) (by norm_num) (by norm_num)

/-! ## Tlak, vzgon, tekočine -/

/-- Stolpec tekočine s ploščino S in višino h ima maso ρSh; tlak je njegova teža skozi ploščino. Nad gladino je tlak
p₀. V živosrebrnem barometru je nad stolpcem vakuum (tlak 0), na dnu stolpca pa je tlak enak zračnemu.
obrazec: »p = \rho \cdot g \cdot h«
obrazec: »p = \rho g h«
obrazec: »p = h\rho g«
obrazec: »p = p_0 + h\rho g«
obrazec: »p_0 = h\rho g«
obrazec: »p_1 = p_0 + \rho g h« -/
theorem hidrostaticni_tlak (ρ g h S m p p₀ p₁ : ℝ) (hS : 0 < S) (hm : m = ρ * (S * h)) (hp : p = m * g / S)
    (hp₁ : p₁ = (p₀ * S + m * g) / S) : p = ρ * g * h ∧ p₁ = p₀ + ρ * g * h ∧ (p₀ = 0 → p₁ = h * ρ * g) := by
  subst hm hp hp₁
  refine ⟨by field_simp, by field_simp, fun h => ?_⟩
  rw [h]
  field_simp
  ring

example := hidrostaticni_tlak 1000 10 2 0.5 1000 20000 100000 120000 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

example := hidrostaticni_tlak 13600 10 0.76 1 10336 103360 0 103360 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- V isti višini mirujoče tekočine je tlak enak, zato stolpca (tudi zračni tlak in živo srebro, U-cev) uravnovesita
ρ₁gh₁ in ρ₂gh₂.
obrazec: »h\rho g = h_{Hg}\rho_{Hg} g«
obrazec: »h_w \rho_w g = \Delta h\,\rho_{Hg} g«
obrazec: »h_o \rho_o g = h_w \rho_w g« -/
theorem stolpca_v_ravnovesju (h₁ ρ₁ h₂ ρ₂ g p₀ p₁ p₂ : ℝ) (e₁ : p₁ = p₀ + ρ₁ * g * h₁)
    (e₂ : p₂ = p₀ + ρ₂ * g * h₂) (h : p₁ = p₂) : h₁ * ρ₁ * g = h₂ * ρ₂ * g := by
  linarith

example := stolpca_v_ravnovesju 20 800 16 1000 10 100000 260000 260000 (by norm_num) (by norm_num)
  (by norm_num)

/-- Tlak pod batoma je enak (Pascalov zakon), p = F/A; bata sta kroga s premeroma d₁ in d₂, breme na velikem ima
težo mg.
obrazec: »\dfrac{F_1}{A_1} = \dfrac{F_2}{A_2}«
obrazec: »F_1 = F_2\,\dfrac{A_1}{A_2} = mg\left(\dfrac{d_1}{d_2}\right)^2« -/
theorem hidravlicna_stiskalnica (F₁ F₂ A₁ A₂ p m g d₁ d₂ : ℝ) (hA₁ : 0 < A₁) (hd₂ : 0 < d₂)
    (h₁ : p = F₁ / A₁) (h₂ : p = F₂ / A₂) (hF₂ : F₂ = m * g) (e₁ : A₁ = Real.pi * (d₁ / 2) ^ 2)
    (e₂ : A₂ = Real.pi * (d₂ / 2) ^ 2) :
    F₁ / A₁ = F₂ / A₂ ∧ F₁ = F₂ * (A₁ / A₂) ∧ F₁ = m * g * (d₁ / d₂) ^ 2 := by
  have hπ := Real.pi_pos
  have h : F₁ = F₂ * (A₁ / A₂) := by
    have : F₁ = F₂ / A₂ * A₁ := by rw [← h₂, h₁]; field_simp
    rw [this]; ring
  refine ⟨by rw [← h₁, h₂], h, ?_⟩
  rw [h, hF₂, e₁, e₂]
  field_simp

example := hidravlicna_stiskalnica 100 400 Real.pi (4 * Real.pi) (100 / Real.pi) 40 10 2 4 Real.pi_pos
  (by norm_num) rfl (by have := Real.pi_pos; field_simp; norm_num) (by norm_num) (by ring) (by ring)

/-- Gostota je ρ = m/V; prostornina kocke z robom a je a³.
obrazec: »m = \rho \cdot V«
obrazec: »V = a^3«
obrazec: »m_v = \rho_v \cdot V«
obrazec: »m_s = \rho_l \cdot V« -/
theorem masa_iz_gostote (ρ m V a : ℝ) (hV : 0 < V) (h : ρ = m / V) (hVa : V = ∏ _i : Fin 3, a) :
    m = ρ * V ∧ V = a ^ 3 := by
  refine ⟨by rw [h]; field_simp, by rw [hVa]; simp⟩

example := masa_iz_gostote 2.7 21.6 8 2 (by norm_num) (by norm_num) (by norm_num)

/-- Prostornini in masi se seštejeta (naloga pove, da se tekočini povsem pomešata in se prostornini seštejeta).
obrazec: »\rho = \dfrac{\rho_1 V_1 + \rho_2 V_2}{V_1 + V_2}« -/
theorem gostota_mesanice (ρ ρ₁ ρ₂ m₁ m₂ V₁ V₂ : ℝ) (hV₁ : 0 < V₁) (hV₂ : 0 < V₂) (h₁ : ρ₁ = m₁ / V₁)
    (h₂ : ρ₂ = m₂ / V₂) (h : ρ = (m₁ + m₂) / (V₁ + V₂)) : ρ = (ρ₁ * V₁ + ρ₂ * V₂) / (V₁ + V₂) := by
  rw [h, h₁, h₂]
  field_simp

example := gostota_mesanice 1200 900 1500 1800 3000 2 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Enaki masi m: prostornini sta m/ρ₁ in m/ρ₂ in se seštejeta.
obrazec: »\rho = \dfrac{2m}{m/\rho_1 + m/\rho_2} = \dfrac{2\rho_1\rho_2}{\rho_1 + \rho_2}« -/
theorem gostota_enakih_mas (ρ ρ₁ ρ₂ m V₁ V₂ : ℝ) (hρ₁ : 0 < ρ₁) (hρ₂ : 0 < ρ₂) (hm : 0 < m) (hV₁ : 0 < V₁)
    (hV₂ : 0 < V₂) (h₁ : ρ₁ = m / V₁) (h₂ : ρ₂ = m / V₂) (h : ρ = (m + m) / (V₁ + V₂)) :
    ρ = 2 * m / (m / ρ₁ + m / ρ₂) ∧ ρ = 2 * ρ₁ * ρ₂ / (ρ₁ + ρ₂) := by
  subst h₁ h₂ h
  constructor <;> field_simp <;> ring

example := gostota_enakih_mas 1000 2000 (2000 / 3) 2000 1 3 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Potopljeno telo: teža je ρ_t·V·g, vzgon ρ_tek·V·g. Rezultanta navzgor F = vzgon − teža je pozitivna, nič ali
negativna.
obrazec: »\rho_t < \rho_{tek}: \text{plava}«
obrazec: »\rho_t = \rho_{tek}: \text{lebdi}«
obrazec: »\rho_t > \rho_{tek}: \text{potone}« -/
theorem plava_lebdi_potone (ρt ρ V g F : ℝ) (hV : 0 < V) (hg : 0 < g) (h : F = ρ * V * g - ρt * V * g) :
    (ρt < ρ → 0 < F) ∧ (ρt = ρ → F = 0) ∧ (ρ < ρt → F < 0) := by
  have e : F = (ρ - ρt) * (V * g) := by rw [h]; ring
  have hp : 0 < V * g := by positivity
  refine ⟨fun h₁ => ?_, fun h₁ => ?_, fun h₁ => ?_⟩ <;> rw [e]
  · exact mul_pos (by linarith) hp
  · rw [h₁]; ring
  · exact mul_neg_of_neg_of_pos (by linarith) hp

example := plava_lebdi_potone 850 1000 0.001 10 1.5 (by norm_num) (by norm_num) (by norm_num)

example := plava_lebdi_potone 1000 1000 0.001 10 0 (by norm_num) (by norm_num) (by norm_num)

example := plava_lebdi_potone 7800 1000 0.001 10 (-68) (by norm_num) (by norm_num) (by norm_num)

/-- Potopljeno telo visi na silomeru in miruje: F' + F_vzg = F_g; vzgon je teža izpodrinjene tekočine ρ_v·V·g
(Arhimed).
obrazec: »F_{vzg} = F_g - F'«
obrazec: »F_B = W_{air} - W_{water}«
obrazec: »V = \dfrac{F_{vzg}}{\rho_v \cdot g}«
obrazec: »\rho_t = \dfrac{m}{V} = \rho_v \cdot \dfrac{F_g}{F_{vzg}}«
obrazec: »F_{vzg} = F_z - F_v = \rho_v g V«
obrazec: »\rho = \rho_v \dfrac{F_z}{F_z - F_v}«
obrazec: »RD = \dfrac{W_{air}}{W_{air} - W_{water}}«
obrazec: »F_B = V\rho_w g« -/
theorem tehtanje_v_vodi (Fg F₁ Fv ρv ρ V m g : ℝ) (hρv : 0 < ρv) (hV : 0 < V) (hg : 0 < g) (hm : 0 < m)
    (hA : Fv = ρv * V * g) (hF : F₁ + Fv - Fg = 0) (hFg : Fg = m * g) (hρ : ρ = m / V) :
    Fv = Fg - F₁ ∧ V = Fv / (ρv * g) ∧ ρ = m / V ∧ m / V = ρv * (Fg / Fv) ∧ Fg - F₁ = ρv * g * V ∧
    ρ = ρv * (Fg / (Fg - F₁)) ∧ ρ / ρv = Fg / (Fg - F₁) := by
  have h₁ : Fg - F₁ = Fv := by linarith
  rw [h₁]
  refine ⟨rfl, ?_, hρ, ?_, ?_, ?_, ?_⟩ <;> rw [hA] <;> (try rw [hFg]) <;> (try rw [hρ]) <;> field_simp

example := tehtanje_v_vodi 20 15 5 1000 4000 0.0005 2 10 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Plavajoče telo je v ravnovesju: vzgon potopljenega dela ρ_tek·g·V_pod je enak teži ρ_t·g·V. Pokončna kocka ali
kvader s ploščino S: V = S·H, V_pod = S·h.
obrazec: »F_{vzg} = F_g«
obrazec: »\rho_{tek} \cdot g \cdot V_{pod} = \rho_t \cdot g \cdot V«
obrazec: »\dfrac{V_{pod}}{V} = \dfrac{\rho_t}{\rho_{tek}}«
obrazec: »\dfrac{V_{sub}}{V} = \dfrac{\rho_b}{\rho_w}«
obrazec: »\rho_v g V_{pot} = \rho_t g V«
obrazec: »\dfrac{h_{pot}}{a} = \dfrac{\rho_t}{\rho_v}«
obrazec: »A H \rho_b g = A h \rho_l g« -/
theorem plavanje (ρ ρt g V Vp Fv Fg S H h : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hS : 0 < S) (hH : 0 < H)
    (hv : Fv = ρ * g * Vp) (hFg : Fg = ρt * V * g) (hF : Fv - Fg = 0) (hV : V = S * H) (hVp : Vp = S * h) :
    Fv = Fg ∧ ρ * g * Vp = ρt * g * V ∧ Vp / V = ρt / ρ ∧ h / H = ρt / ρ ∧ S * H * ρt * g = S * h * ρ * g := by
  have h₁ : ρ * g * Vp = ρt * g * V := by linarith
  have h₂ : ρ * h = ρt * H := by
    rw [hV, hVp] at h₁
    exact mul_left_cancel₀ (show g * S ≠ 0 by positivity) (by linarith)
  have h₃ : h / H = ρt / ρ := by rw [div_eq_div_iff hH.ne' hρ.ne']; linarith
  refine ⟨by linarith, h₁, by rw [hV, hVp, mul_div_mul_left _ _ hS.ne', h₃], h₃, ?_⟩
  rw [mul_assoc S h, mul_comm h, h₂]
  ring

example := plavanje 1000 900 10 0.02 0.018 180 180 0.1 0.2 0.18 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Največji tovor: splav je ravno ves potopljen, vzgon ρ_w·V·g nosi težo lesa in tovora.
obrazec: »V\rho_w g = (V\rho_r + m)g« -/
theorem splav (V ρw ρr m g Fv Fg : ℝ) (hv : Fv = ρw * V * g) (hg : Fg = ρr * V * g + m * g)
    (h : Fv - Fg = 0) : V * ρw * g = (V * ρr + m) * g := by
  linarith

example := splav 1.5 1000 700 450 10 15000 15000 (by norm_num) (by norm_num) (by norm_num)

/-- Padanje v viskozni tekočini s stalno hitrostjo: teža kroglice (ρ), vzgon (σ) in Stokesov upor 6πηrv so v
ravnovesju.
obrazec: »v_t = \dfrac{2 r^2 (\rho - \sigma) g}{9\eta}« -/
theorem koncna_hitrost (r ρ σ g η v V : ℝ) (hr : 0 < r) (hη : 0 < η) (hV : V = 4 / 3 * Real.pi * r ^ 3)
    (h : ρ * V * g - σ * V * g - 6 * Real.pi * η * r * v = 0) : v = 2 * r ^ 2 * (ρ - σ) * g / (9 * η) := by
  have hπ := Real.pi_pos
  rw [eq_div_iff (by positivity)]
  rw [hV] at h
  refine mul_left_cancel₀ (show 2 / 3 * Real.pi * r ≠ 0 by positivity) ?_
  linear_combination -h

example := koncna_hitrost 3 2 1 1 1 2 (36 * Real.pi) (by norm_num) (by norm_num) (by ring) (by ring)

/-- Idealna tekočina (nestisljiva, brez trenja): v času t skozi oba prereza preteče enaka prostornina (A·v·t).
Tlačni sili opravita delo (p₁ − p₂)·V, ki poveča kinetično energijo mase ρV; cev je vodoravna.
obrazec: »A_1 v_1 = A_2 v_2«
obrazec: »p_1 - p_2 = \tfrac{1}{2}\rho (v_2^2 - v_1^2)« -/
theorem tok_v_cevi (A₁ v₁ A₂ v₂ t V p₁ p₂ ρ : ℝ) (ht : 0 < t) (hV : 0 < V) (h₁ : V = A₁ * (v₁ * t))
    (h₂ : V = A₂ * (v₂ * t)) (hE : p₁ * V - p₂ * V = ρ * V * v₂ ^ 2 / 2 - ρ * V * v₁ ^ 2 / 2) :
    A₁ * v₁ = A₂ * v₂ ∧ p₁ - p₂ = 1 / 2 * ρ * (v₂ ^ 2 - v₁ ^ 2) := by
  refine ⟨mul_right_cancel₀ ht.ne' (by linarith), mul_left_cancel₀ hV.ne' ?_⟩
  linear_combination hE

example := tok_v_cevi 4 0.5 1 2 1 2 2875 1000 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Iztekanje iz posode (Torricelli): Bernoullijeva enačba (tekočina brez trenja) med gladino (hitrost praktično
nič, široka posoda) in odprtino, ki je h niže; na obeh mestih je zračni tlak p₀.
obrazec: »v = \sqrt{2 \cdot g \cdot h}«
obrazec: »v = \sqrt{2 g h}« -/
theorem iztekanje (ρ g h v p₀ : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v)
    (hB : p₀ + ρ * 0 ^ 2 / 2 + ρ * g * h = p₀ + ρ * v ^ 2 / 2 + ρ * g * 0) : v = √(2 * g * h) := by
  exact koren hv (mul_left_cancel₀ hρ.ne' (by linarith))

example := iztekanje 1000 10 5 10 100000 (by norm_num) (by norm_num) (by norm_num)

/-- n enakih kapljic s polmerom r se združi v eno s polmerom R; prostornina se ohrani.
obrazec: »R = n^{1/3} r« -/
theorem zdruzene_kapljice (n r R : ℝ) (hn : 0 ≤ n) (hr : 0 ≤ r) (hR : 0 ≤ R)
    (h : 4 / 3 * Real.pi * R ^ 3 = n * (4 / 3 * Real.pi * r ^ 3)) : R = n ^ (1 / 3 : ℝ) * r := by
  have hπ := Real.pi_pos
  have h₁ : R ^ 3 = n * r ^ 3 := mul_left_cancel₀ (show 4 / 3 * Real.pi ≠ 0 by positivity) (by linarith)
  have h₂ : (n ^ (1 / 3 : ℝ)) ^ 3 = n := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hn]; norm_num
  refine (pow_left_inj₀ hR (by positivity) three_ne_zero).mp ?_
  rw [mul_pow, h₂, h₁]

example := zdruzene_kapljice 64 1 4 (by norm_num) (by norm_num) (by norm_num) (by ring)

/-! ## Natezni poskus -/

/-- Hookov zakon za žico: napetost σ = F/A je Y-kratnik relativnega raztezka ε = ΔL/L. Presek je krog s premerom d.
obrazec: »\Delta L = \dfrac{F L}{A Y}«
obrazec: »Y = \dfrac{F L}{A\,\Delta L}«
obrazec: »F = Y A \varepsilon«
obrazec: »\Delta L = \dfrac{4FL}{\pi d^2 Y}«
obrazec: »A = \dfrac{\pi d^2}{4}« -/
theorem natezni_poskus (F L A Y dL ε σ d : ℝ) (hL : 0 < L) (hY : 0 < Y) (hdL : 0 < dL) (hd : 0 < d)
    (hσ : σ = F / A) (hε : ε = dL / L) (h : σ = Y * ε) (hA : A = Real.pi * (d / 2) ^ 2) :
    dL = F * L / (A * Y) ∧ Y = F * L / (A * dL) ∧ F = Y * A * ε ∧ dL = 4 * F * L / (Real.pi * d ^ 2 * Y) ∧
    A = Real.pi * d ^ 2 / 4 := by
  have hπ := Real.pi_pos
  have hA' : A = Real.pi * d ^ 2 / 4 := by rw [hA]; ring
  have h₁ : F = Y * A * ε := by
    have : F = σ * A := by rw [hσ, hA']; field_simp
    rw [this, h]; ring
  refine ⟨?_, ?_, h₁, ?_, hA'⟩ <;> rw [h₁, hε, hA'] <;> field_simp

example := natezni_poskus (4 * Real.pi) 2 (4 * Real.pi) 10 0.2 0.1 1 4 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by have := Real.pi_pos; field_simp) (by norm_num) (by norm_num) (by ring)

/-- Prožnostna energija žice je delo, ko sila narašča sorazmerno z raztezkom od 0 do F.
obrazec: »U = \tfrac{1}{2}F\,\Delta L« -/
theorem energija_zice (F dL U : ℝ) (hd : 0 < dL) (h : U = ∫ x in (0 : ℝ)..dL, F * (x / dL)) : U = 1 / 2 * F * dL := by
  have e : (fun x : ℝ => F * (x / dL)) = fun x => F / dL * x := by funext x; ring
  rw [h, e, intervalIntegral.integral_const_mul, integral_id]
  field_simp
  ring

example := energija_zice 250 0.002 _ (by norm_num) rfl

/-! ## Dimenzijska analiza -/

private theorem potenca_razmerja {C x₁ x₂ y₁ y₂ p : ℝ} (hx₁ : 0 < x₁) (hx₂ : 0 < x₂) (h₁ : y₁ = C * x₁ ^ p)
    (h₂ : y₂ = C * x₂ ^ p) : y₂ = y₁ * (x₂ / x₁) ^ p := by
  rw [h₁, h₂, Real.div_rpow hx₂.le hx₁.le]
  have := (Real.rpow_pos_of_pos hx₁ p).ne'
  field_simp

/-- Zveze iz nalog: t = C√(l/g), F = Cρv²S, c = C√(F/μ), t = C√(m/k). Druge količine se ne spremenijo.
obrazec: »t_2 = t_1 \left(\dfrac{l_2}{l_1}\right)^{1/2}«
obrazec: »F_2 = F_1 \left(\dfrac{v_2}{v_1}\right)^{2}«
obrazec: »c_2 = c_1 \left(\dfrac{F_2}{F_1}\right)^{1/2}«
obrazec: »t_2 = t_1 \left(\dfrac{m_2}{m_1}\right)^{1/2}« -/
theorem razmerja_iz_dimenzij (C g ρ S x₁ x₂ t₁ t₂ F₁ F₂ : ℝ) (hx₁ : 0 < x₁) (hx₂ : 0 < x₂)
    (h₁ : t₁ = C * √(x₁ / g)) (h₂ : t₂ = C * √(x₂ / g)) (h₃ : F₁ = C * ρ * x₁ ^ 2 * S)
    (h₄ : F₂ = C * ρ * x₂ ^ 2 * S) : t₂ = t₁ * (x₂ / x₁) ^ (1 / 2 : ℝ) ∧ F₂ = F₁ * (x₂ / x₁) ^ 2 := by
  refine ⟨?_, by rw [h₃, h₄]; field_simp⟩
  have e : ∀ x : ℝ, 0 < x → C * √(x / g) = C / √g * x ^ (1 / 2 : ℝ) := fun x hx => by
    rw [Real.sqrt_div hx.le, Real.sqrt_eq_rpow x]; ring
  exact potenca_razmerja hx₁ hx₂ (h₁.trans (e _ hx₁)) (h₂.trans (e _ hx₂))

example := razmerja_iz_dimenzij 2 1 1 1 1 4 2 4 2 32 (by norm_num) (by norm_num) (by norm_num)
  (by rw [show √(4 / 1 : ℝ) = 2 from (koren (by norm_num) (by norm_num)).symm]; norm_num) (by norm_num)
  (by norm_num)

/-- Zveze iz nalog: ν = C√(σ/(ρr³)), R = C·E^(1/5)·ρ^(−1/5)·t^(2/5), T = C·r^(3/2)·(GM)^(−1/2).
obrazec: »\nu_2 = \nu_1 \left(\dfrac{r_2}{r_1}\right)^{-3/2}«
obrazec: »R_2 = R_1 \left(\dfrac{t_2}{t_1}\right)^{2/5}«
obrazec: »T_2 = T_1 \left(\dfrac{r_2}{r_1}\right)^{3/2}« -/
theorem kapljica_eksplozija_planet (C σ ρ E GM r₁ r₂ ν₁ ν₂ R₁ R₂ T₁ T₂ : ℝ) (hσ : 0 < σ) (hρ : 0 < ρ)
    (hr₁ : 0 < r₁) (hr₂ : 0 < r₂) (h₁ : ν₁ = C * √(σ / (ρ * r₁ ^ 3))) (h₂ : ν₂ = C * √(σ / (ρ * r₂ ^ 3)))
    (h₃ : R₁ = C * E ^ (1 / 5 : ℝ) * ρ ^ (-1 / 5 : ℝ) * r₁ ^ (2 / 5 : ℝ))
    (h₄ : R₂ = C * E ^ (1 / 5 : ℝ) * ρ ^ (-1 / 5 : ℝ) * r₂ ^ (2 / 5 : ℝ))
    (h₅ : T₁ = C * r₁ ^ (3 / 2 : ℝ) * GM ^ (-1 / 2 : ℝ))
    (h₆ : T₂ = C * r₂ ^ (3 / 2 : ℝ) * GM ^ (-1 / 2 : ℝ)) :
    ν₂ = ν₁ * (r₂ / r₁) ^ (-3 / 2 : ℝ) ∧ R₂ = R₁ * (r₂ / r₁) ^ (2 / 5 : ℝ) ∧ T₂ = T₁ * (r₂ / r₁) ^ (3 / 2 : ℝ) := by
  have e : ∀ x : ℝ, 0 < x → C * √(σ / (ρ * x ^ 3)) = C * √(σ / ρ) * x ^ (-3 / 2 : ℝ) := fun x hx => by
    rw [← div_div, Real.sqrt_div (by positivity), Real.sqrt_eq_rpow (x ^ 3), ← Real.rpow_natCast, ← Real.rpow_mul hx.le,
      show (-3 / 2 : ℝ) = -(((3 : ℕ) : ℝ) * (1 / 2)) by norm_num, Real.rpow_neg hx.le]
    ring
  refine ⟨potenca_razmerja hr₁ hr₂ (h₁.trans (e _ hr₁)) (h₂.trans (e _ hr₂)), potenca_razmerja hr₁ hr₂ h₃ h₄, ?_⟩
  exact potenca_razmerja (C := C * GM ^ (-1 / 2 : ℝ)) hr₁ hr₂ (by rw [h₅]; ring) (by rw [h₆]; ring)

example := kapljica_eksplozija_planet 1 1 1 1 1 1 1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Generatorji.FizVrtenje
