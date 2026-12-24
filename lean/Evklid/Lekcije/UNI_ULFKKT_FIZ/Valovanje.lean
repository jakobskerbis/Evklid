/-
vir: content/lessons/UNI-ULFKKT-FIZ/valovanje.md
sha256: ad5227f93a4b8fe0f22c4a62647bdf320b5ef6752dd31eb703fe94c93900a03f
Model: količine so realna števila v osnovnih enotah SI. Valovanje je odmik s(x, t); sinusno valovanje `val s₀ k w x t` = s₀ sin(kx − wt).
Valovna dolžina oziroma nihajni čas je najmanjša pozitivna perioda (`Perioda`) v x oziroma t, frekvenca je 1/t₀. Struna (`Struna μ F`):
za vsak odsek [a, b] velja 2. Newtonov zakon ∫ μ s_tt dx = F (s_x(b) − s_x(a)) s prečno komponento sile F·s_x (majhni odmiki); valovna
enačba in hitrost √(F/μ) sta izpeljani. Lastna frekvenca (`Vpeta`, `Odprta`, `Zaprta`): obstaja neničelno nihanje X(x) cos(2πνt), ki
reši valovno enačbo in ima na krajiščih vozel (X = 0) oziroma hrbet (X' = 0); »osnovna« je najmanjša, »druga« najmanjša od preostalih.
Zvok v plinu: c = √(K/ρ) s K = −V dp/dV ob pV^κ = konst. in ρ = pM/(RT). Raven jakosti `raven j` = 10·log₁₀(j/j₀) v dB. Dopplerjev pojav
(`Doppler`): izvir odda fronte v časih n/ν, fronta potuje s hitrostjo c glede na zrak, ν' je obratna vrednost časa med zaporednima
srečanjema front z opazovalcem. Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: da ti zakoni veljajo za resnične strune, zrak in tkivo (tudi hitrost zvoka v vodi, v tkivu in v jeklu so podatki), odboj na
koncih strune, meje slišnosti, udarni val, Doppler za svetlobo, barva zvoka, predpisi o hrupu, besedila nalog, risbe in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.Valovanje

open Real Filter Topology

set_option linter.unusedSimpArgs false

/-! ## Osnove -/

/-- T je najmanjša pozitivna perioda funkcije f. -/
def Perioda (f : ℝ → ℝ) (T : ℝ) : Prop := IsLeast {T | 0 < T ∧ ∀ x, f (x + T) = f x} T
/-- Sinusno valovanje v smeri +x. -/
noncomputable def val (s₀ k w x t : ℝ) : ℝ := s₀ * sin (k * x - w * t)
/-- Odvodi odmika po času in po legi (prvi in drugi). -/
structure Odvodi (s st stt sx sxx : ℝ → ℝ → ℝ) : Prop where
  ht : ∀ x t, HasDerivAt (fun t => s x t) (st x t) t
  htt : ∀ x t, HasDerivAt (fun t => st x t) (stt x t) t
  hx : ∀ x t, HasDerivAt (fun x => s x t) (sx x t) x
  hxx : ∀ x t, HasDerivAt (fun x => sx x t) (sxx x t) x
/-- Napeta struna: za vsak odsek velja 2. Newtonov zakon s prečnima silama F·s_x na krajiščih. -/
structure Struna (μ F : ℝ) (s st stt sx sxx : ℝ → ℝ → ℝ) : Prop extends Odvodi s st stt sx sxx where
  zv : ∀ t, Continuous fun x => stt x t
  N : ∀ t a b, ∫ x in a..b, μ * stt x t = F * (sx b t - sx a t)
/-- Nihanje oblike X(x) cos(2πνt), ki reši valovno enačbo s hitrostjo c. -/
structure Nacin (c ν : ℝ) (X X₁ X₂ : ℝ → ℝ) : Prop where
  hν : 0 < ν
  h1 : ∀ x, HasDerivAt X (X₁ x) x
  h2 : ∀ x, HasDerivAt X₁ (X₂ x) x
  en : ∀ x t, -(2 * π * ν) ^ 2 * X x * cos (2 * π * ν * t) = c ^ 2 * (X₂ x * cos (2 * π * ν * t))
  ne : ∃ x, X x ≠ 0
/-- Lastna frekvenca strune, vpete na obeh koncih (vozla). -/
def Vpeta (c l ν : ℝ) : Prop := ∃ X X₁ X₂, Nacin c ν X X₁ X₂ ∧ X 0 = 0 ∧ X l = 0
/-- Lastna frekvenca piščali, odprte na obeh koncih (hrbta). -/
def Odprta (c l ν : ℝ) : Prop := ∃ X X₁ X₂, Nacin c ν X X₁ X₂ ∧ X₁ 0 = 0 ∧ X₁ l = 0
/-- Lastna frekvenca piščali, zaprte na enem koncu (vozel na zaprtem, hrbet na odprtem). -/
def Zaprta (c l ν : ℝ) : Prop := ∃ X X₁ X₂, Nacin c ν X X₁ X₂ ∧ X 0 = 0 ∧ X₁ l = 0
/-- Osnovna frekvenca je najmanjša lastna. -/
def Osnovna (P : ℝ → Prop) (ν : ℝ) : Prop := IsLeast {ν | P ν} ν
/-- Druga lastna frekvenca je najmanjša od tistih nad osnovno. -/
def Druga (P : ℝ → Prop) (ν : ℝ) : Prop := ∃ ν₁, Osnovna P ν₁ ∧ IsLeast {ν | P ν ∧ ν₁ < ν} ν
/-- Hitrost zvoka v plinu. -/
noncomputable def zvok (κ R T M : ℝ) : ℝ := √(κ * R * T / M)
/-- Prag slišnosti v W/m². -/
noncomputable def j0 : ℝ := 10 ^ (-12 : ℤ)
/-- Raven jakosti zvoka v dB. -/
noncomputable def raven (j : ℝ) : ℝ := 10 * logb 10 (j / j0)
/-- Jakost na razdalji r od točkastega izvira, če gre skozi sfero vsa moč. -/
structure Izvir (P : ℝ) (j : ℝ → ℝ) : Prop where
  hj : ∀ r, 0 < r → j r * (4 * π * r ^ 2) = P
/-- Dopplerjev pojav: fronta n je oddana ob času n/ν v legi vᵢ·n/ν, opazovalca v legi L − vₒ·t sreča ob času t n; ν' je frekvenca srečanj. -/
def Doppler (c ν vo vi ν' : ℝ) : Prop := ∃ L, ∃ t : ℕ → ℝ, (∀ n : ℕ, vi * (n / ν) + c * (t n - n / ν) = L - vo * t n) ∧
  ∀ n, 0 < t (n + 1) - t n ∧ ν' = 1 / (t (n + 1) - t n)

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
/-- pomozno -/
theorem koren_med {u lo hi : ℝ} (hhi : 0 < hi) (h1 : lo ^ 2 < u) (h2 : u < hi ^ 2) : lo < √u ∧ √u < hi :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hhi).2 h2⟩
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem med_del {p d c e : ℝ} (hd : 0 < d) (h1 : (c - e) * d < p) (h2 : p < (c + e) * d) : |p / d - c| < e :=
  med ((lt_div_iff₀ hd).2 h1) ((div_lt_iff₀ hd).2 h2)
/-- pomozno -/
theorem konst (f : ℝ → ℝ) (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s
/-- pomozno -/
theorem lin (p q x : ℝ) : HasDerivAt (fun x => p * x + q) p x := by simpa using ((hasDerivAt_id' x).const_mul p).add_const q
/-- pomozno -/
theorem ods (A p q x : ℝ) : HasDerivAt (fun x => A * sin (p * x + q)) (A * p * cos (p * x + q)) x :=
  ((lin p q x).sin.const_mul A).congr_deriv (by ring)
/-- pomozno -/
theorem odk (A p q x : ℝ) : HasDerivAt (fun x => A * cos (p * x + q)) (-(A * p) * sin (p * x + q)) x :=
  ((lin p q x).cos.const_mul A).congr_deriv (by ring)
/-- Najmanjša perioda sinusa z valovnim številom p > 0 je 2π/p.
pomozno -/
theorem per_sin {A p : ℝ} (q : ℝ) (hA : A ≠ 0) (hp : 0 < p) : Perioda (fun x => A * sin (p * x + q)) (2 * π / p) := by
  have h0 := pi_pos
  refine ⟨⟨by positivity, fun x => ?_⟩, ?_⟩
  · simp only
    rw [show p * (x + 2 * π / p) + q = p * x + q + 2 * π by field_simp; ring, sin_add_two_pi]
  · rintro T ⟨hT, h⟩
    have k := h ((π / 2 - q) / p)
    simp only at k
    rw [show p * ((π / 2 - q) / p + T) + q = p * T + π / 2 by field_simp; ring, show p * ((π / 2 - q) / p) + q = π / 2 by field_simp; ring,
      sin_add_pi_div_two, sin_pi_div_two] at k
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (mul_left_cancel₀ hA k)
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 (pos_of_mul_pos_left hpos (by positivity))
    rw [div_le_iff₀ hp]; nlinarith
/-- pomozno -/
theorem per_en {f : ℝ → ℝ} {T T' : ℝ} (h : Perioda f T) (h' : Perioda f T') : T = T' := h.unique h'
/-- pomozno -/
theorem val_x (s₀ k w t : ℝ) : (fun x => val s₀ k w x t) = fun x => s₀ * sin (k * x + -(w * t)) := by funext x; rw [val, sub_eq_add_neg]
/-- pomozno -/
theorem val_t (s₀ k w x : ℝ) : (fun t => val s₀ k w x t) = fun t => -s₀ * sin (w * t + -(k * x)) := by
  funext t; rw [val, show w * t + -(k * x) = -(k * x - w * t) by ring, sin_neg]; ring
/-- pomozno -/
theorem val_per {s₀ k w : ℝ} (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (x t : ℝ) :
    Perioda (fun x => val s₀ k w x t) (2 * π / k) ∧ Perioda (fun t => val s₀ k w x t) (2 * π / w) := by
  rw [val_x, val_t]; exact ⟨per_sin _ hs hk, per_sin _ (neg_ne_zero.2 hs) hw⟩
/-- Odvodi sinusnega valovanja.
pomozno -/
theorem val_odv (s₀ k w : ℝ) : Odvodi (val s₀ k w) (fun x t => -(w * s₀) * cos (k * x - w * t)) (fun x t => -w ^ 2 * val s₀ k w x t)
    (fun x t => s₀ * k * cos (k * x - w * t)) (fun x t => -k ^ 2 * val s₀ k w x t) where
  ht x t := by
    rw [show (fun t => val s₀ k w x t) = _ from val_t s₀ k w x]
    exact (ods _ _ _ _).congr_deriv (by rw [show w * t + -(k * x) = -(k * x - w * t) by ring, cos_neg]; ring)
  htt x t := by
    have : (fun t => -(w * s₀) * cos (k * x - w * t)) = fun t => -(w * s₀) * cos (-w * t + k * x) := by funext t; ring_nf
    rw [this]; exact (odk _ _ _ _).congr_deriv (by rw [val]; ring_nf)
  hx x t := by
    rw [show (fun x => val s₀ k w x t) = _ from val_x s₀ k w t]; exact (ods _ _ _ _).congr_deriv (by rw [← sub_eq_add_neg])
  hxx x t := by
    have : (fun x => s₀ * k * cos (k * x - w * t)) = fun x => s₀ * k * cos (k * x + -(w * t)) := by funext x; rw [← sub_eq_add_neg]
    rw [this]; exact (odk _ _ _ _).congr_deriv (by rw [val, ← sub_eq_add_neg]; ring)

/-! ## Sinusno valovanje -/

/-- Valovanje, ki ima ob t = 0 obliko s₀ sin(kx) in potuje nespremenjeno s hitrostjo c v smer +x, je s₀ sin(kx − ωt) z ω = kc.
trditev: UNI-ULFKKT-FIZ/valovanje#sinusno-valovanje
besedilo: »$$s(x, t) = s_0\sin(kx - \omega t).$$« -/
theorem sinusno_valovanje (s : ℝ → ℝ → ℝ) (s₀ k c w : ℝ) (h0 : ∀ x, s x 0 = s₀ * sin (k * x)) (h : ∀ x t, s (x + c * t) t = s x 0) (hw : w = k * c)
    (x t : ℝ) : s x t = s₀ * sin (k * x - w * t) := by
  have := h (x - c * t) t
  rw [sub_add_cancel, h0] at this
  rw [this, hw]; congr 2; ring
example := sinusno_valovanje (val 2 3 12) 2 3 4 12 (fun x => by simp [val]) (fun x t => by simp only [val]; congr 2; ring) (by norm_num) 5 6

/-- Iz valovne dolžine λ (najmanjša perioda v x) in frekvence ν = 1/t₀ (t₀ najmanjša perioda v t) sledi k = 2π/λ, ω = 2πν; s₀ je največji odmik.
trditev: UNI-ULFKKT-FIZ/valovanje#valovno-stevilo
besedilo: »Pri tem je $s_0$ amplituda, $\omega = 2\pi\nu$ krožna frekvenca, $k = 2\pi/\lambda$ **valovno število**, $\lambda$ **valovna dolžina**. Točka z enako fazo (npr. vrh vala) se premika s **hitrostjo valovanja** (fazno hitrostjo): iz $kx - \omega t = \text{konst.}$ sledi $k\,\mathrm{d}x = \omega\,\mathrm{d}t$, torej« -/
theorem valovno_stevilo (s₀ k w lam t₀ ν x t : ℝ) (hs : 0 < s₀) (hk : 0 < k) (hw : 0 < w) (hl : Perioda (fun x => val s₀ k w x t) lam)
    (ht : Perioda (fun t => val s₀ k w x t) t₀) (hν : ν = 1 / t₀) :
    w = 2 * π * ν ∧ k = 2 * π / lam ∧ IsGreatest (Set.range fun x => |val s₀ k w x t|) s₀ := by
  have hp := pi_pos
  obtain ⟨h1, h2⟩ := val_per hs.ne' hk hw x t
  refine ⟨by rw [hν, per_en ht h2]; field_simp, by rw [per_en hl h1]; field_simp, ⟨(π / 2 + w * t) / k, ?_⟩, ?_⟩
  · simp only [val]
    rw [show k * ((π / 2 + w * t) / k) - w * t = π / 2 by field_simp; ring, sin_pi_div_two, mul_one, abs_of_pos hs]
  · rintro _ ⟨x, rfl⟩
    simp only [val]; rw [abs_mul, abs_of_pos hs]
    nlinarith [abs_sin_le_one (k * x - w * t)]
example := valovno_stevilo 1 2 3 _ _ _ 4 5 (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 4 5).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 4 5).2) rfl

/-- Točka s stalno fazo kx − ωt se giblje s hitrostjo c = dx/dt = ω/k = λν.
trditev: UNI-ULFKKT-FIZ/valovanje#fazna-hitrost
besedilo: »$$c = \frac{\mathrm{d}x}{\mathrm{d}t} = \frac{\omega}{k} = \lambda\nu.$$« -/
theorem fazna_hitrost (s₀ k w lam t₀ ν x₀ φ : ℝ) (X : ℝ → ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hX : ∀ t, k * X t - w * t = φ)
    (hl : Perioda (fun x => val s₀ k w x 0) lam) (ht : Perioda (fun t => val s₀ k w x₀ t) t₀) (hν : ν = 1 / t₀) (t : ℝ) :
    HasDerivAt X (w / k) t ∧ w / k = lam * ν := by
  have hp := pi_pos
  obtain ⟨h1, h2⟩ := val_per hs hk hw x₀ 0
  have e : X = fun t => w / k * t + φ / k := funext fun t => by field_simp; linarith [hX t]
  exact ⟨by rw [e]; exact lin _ _ _, by rw [hν, per_en ht h2, per_en hl h1]; field_simp⟩
example := fazna_hitrost 1 2 3 _ _ _ 4 5 (fun t => (5 + 3 * t) / 2) (by norm_num) (by norm_num) (by norm_num) (fun t => by ring)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 4 0).1) ((val_per (by norm_num) (by norm_num) (by norm_num) 4 0).2) rfl 6

/-! ## Valovna enačba -/

/-- Newtonov zakon za poljuben odsek da μ s_tt = F s_xx v vsaki točki.
pomozno -/
theorem str_en {μ F : ℝ} {s st stt sx sxx : ℝ → ℝ → ℝ} (h : Struna μ F s st stt sx sxx) (x t : ℝ) : μ * stt x t = F * sxx x t := by
  have hc : Continuous fun x => μ * stt x t := (h.zv t).const_mul μ
  have k1 := intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable 0 x) (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  have k2 : HasDerivAt (fun u => ∫ x in (0 : ℝ)..u, μ * stt x t) (F * sxx x t) x := by
    rw [show (fun u => ∫ x in (0 : ℝ)..u, μ * stt x t) = fun u => F * (sx u t - sx 0 t) from funext fun u => h.N t 0 u]
    exact ((h.hxx x t).sub_const _).const_mul F
  exact k1.unique k2
/-- pomozno -/
theorem str_c {μ F : ℝ} (hμ : 0 < μ) (hF : 0 < F) : √(F / μ) ^ 2 = F / μ := Real.sq_sqrt (by positivity)
/-- Vsako sinusno valovanje s pravim razmerjem ω/k zadošča Newtonovemu zakonu za struno.
pomozno -/
theorem str_prica (s₀ μ F k w : ℝ) (h : μ * w ^ 2 = F * k ^ 2) : Struna μ F (val s₀ k w) (fun x t => -(w * s₀) * cos (k * x - w * t))
    (fun x t => -w ^ 2 * val s₀ k w x t) (fun x t => s₀ * k * cos (k * x - w * t)) (fun x t => -k ^ 2 * val s₀ k w x t) := by
  have hc : ∀ t, Continuous fun x => val s₀ k w x t := fun t => by unfold val; fun_prop
  refine ⟨val_odv s₀ k w, fun t => (hc t).const_mul _, fun t a b => ?_⟩
  rw [mul_sub]
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => F * (s₀ * k * cos (k * x - w * t))) (fun x _ => ?_)
    ((((hc t).const_mul _).const_mul μ).intervalIntegrable a b)
  exact (((val_odv s₀ k w).hxx x t).const_mul F).congr_deriv (by linear_combination val s₀ k w x t * h)

/-- Valovna enačba strune: s_tt = c² s_xx s c = √(F/μ), izpeljana iz Newtonovega zakona za odseke.
trditev: UNI-ULFKKT-FIZ/valovanje#valovna-enacba
besedilo: »**3. Valovna enačba.** Naj bo struna homogena z dolžinsko gostoto $\mu = m/l$, napeta s silo $F$, odmiki pa majhni ($|\partial s/\partial x| \ll 1$, sila v struni se zato ne spremeni); težo in dušenje zanemarimo. Potem prečni odmik zadošča« -/
theorem valovna_enacba (μ F : ℝ) (s st stt sx sxx : ℝ → ℝ → ℝ) (hμ : 0 < μ) (hF : 0 < F) (h : Struna μ F s st stt sx sxx) (x t : ℝ) :
    stt x t = √(F / μ) ^ 2 * sxx x t := by
  rw [str_c hμ hF]; have := str_en h x t; field_simp; linarith
example := valovna_enacba 1 4 _ _ _ _ _ (by norm_num) (by norm_num) (str_prica 3 1 4 1 2 (by norm_num)) 5 6

/-- pomozno -/
theorem pot_c {μ F c : ℝ} {f f' f'' : ℝ → ℝ} (hμ : 0 < μ) (hc : 0 < c) (h1 : ∀ u, HasDerivAt f (f' u) u) (h2 : ∀ u, HasDerivAt f' (f'' u) u)
    {st stt sx sxx : ℝ → ℝ → ℝ} (h : Struna μ F (fun x t => f (x - c * t)) st stt sx sxx) {u : ℝ} (hu : f'' u ≠ 0) : c = √(F / μ) := by
  have d1 : ∀ x t : ℝ, HasDerivAt (fun t => x - c * t) (-c) t := fun x t => by simpa using ((hasDerivAt_id' t).const_mul c).const_sub x
  have e1 : ∀ x t, st x t = f' (x - c * t) * -c := fun x t => (h.ht x t).unique ((h1 _).comp t (d1 x t))
  have e2 : ∀ x t, stt x t = f'' (x - c * t) * -c * -c := fun x t => (h.htt x t).unique (by
    rw [show (fun t => st x t) = fun t => f' (x - c * t) * -c from funext fun t => e1 x t]
    exact ((h2 _).comp t (d1 x t)).mul_const (-c))
  have e3 : ∀ x t, sx x t = f' (x - c * t) := fun x t => (h.hx x t).unique ((h1 _).comp_sub_const x (c * t))
  have e4 : ∀ x t, sxx x t = f'' (x - c * t) := fun x t => (h.hxx x t).unique (by
    rw [show (fun x => sx x t) = fun x => f' (x - c * t) from funext fun x => e3 x t]
    exact (h2 _).comp_sub_const x (c * t))
  have k := str_en h u 0
  rw [e2, e4, mul_zero, sub_zero] at k
  have : c ^ 2 = F / μ := by
    rw [eq_div_iff hμ.ne']; exact mul_right_cancel₀ hu (by linarith)
  exact (koren_je hc.le this).symm

/-- Val poljubne (ukrivljene) oblike f(x − ct) lahko po struni potuje le s hitrostjo c = √(F/μ) in zadošča enačbi s_tt = c² s_xx.
trditev: UNI-ULFKKT-FIZ/valovanje#hitrost-na-struni
besedilo: »$$\frac{\partial^2 s}{\partial t^2} = c^2\,\frac{\partial^2 s}{\partial x^2}, \qquad c = \sqrt{\frac{F}{\mu}}.$$« -/
theorem hitrost_na_struni (μ F c u : ℝ) (f f' f'' : ℝ → ℝ) (st stt sx sxx : ℝ → ℝ → ℝ) (hμ : 0 < μ) (hF : 0 < F) (hc : 0 < c)
    (h1 : ∀ u, HasDerivAt f (f' u) u) (h2 : ∀ u, HasDerivAt f' (f'' u) u) (h : Struna μ F (fun x t => f (x - c * t)) st stt sx sxx) (hu : f'' u ≠ 0) :
    c = √(F / μ) ∧ ∀ x t, stt x t = c ^ 2 * sxx x t := by
  have e := pot_c hμ hc h1 h2 h hu
  exact ⟨e, fun x t => by rw [e]; exact valovna_enacba μ F _ _ _ _ _ hμ hF h x t⟩
/-- pomozno -/
theorem str_prica' : Struna 1 4 (fun x t => (fun u => 1 * sin (1 * u + 0)) (x - 2 * t)) (fun x t => -(2 * 1) * cos (1 * x - 2 * t))
    (fun x t => -2 ^ 2 * val 1 1 2 x t) (fun x t => 1 * 1 * cos (1 * x - 2 * t)) (fun x t => -1 ^ 2 * val 1 1 2 x t) := by
  have := str_prica 1 1 4 1 2 (by norm_num)
  have e : val 1 1 2 = fun x t => (fun u => 1 * sin (1 * u + 0)) (x - 2 * t) := by funext x t; simp [val]
  rw [e] at this ⊢; exact this
example := hitrost_na_struni 1 4 2 (π / 2) _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (ods 1 1 0) (odk (1 * 1) 1 0) str_prica' (by simp)

/-- Izpeljava: sila na kos [x, x + dx], deljena z dx, gre proti F s_xx, masa krat pospešek na dolžino pa proti μ s_tt; zato sta enaka.
trditev: UNI-ULFKKT-FIZ/valovanje#izpeljava-strune
besedilo: »*Izpeljava:* na kos med $x$ in $x + \mathrm{d}x$ z maso $\mu\,\mathrm{d}x$ deluje prečna sila $F\left[\frac{\partial s}{\partial x}(x + \mathrm{d}x) - \frac{\partial s}{\partial x}(x)\right] = F\frac{\partial^2 s}{\partial x^2}\mathrm{d}x$, drugi Newtonov zakon pa da $\mu\,\mathrm{d}x\,\frac{\partial^2 s}{\partial t^2} = F\frac{\partial^2 s}{\partial x^2}\mathrm{d}x$.« -/
theorem izpeljava_strune (μ F : ℝ) (s st stt sx sxx : ℝ → ℝ → ℝ) (h : Struna μ F s st stt sx sxx) (x t : ℝ) :
    Tendsto (fun d => d⁻¹ * (F * (sx (x + d) t - sx x t))) (𝓝[≠] 0) (𝓝 (F * sxx x t)) ∧
      Tendsto (fun d => d⁻¹ * ∫ y in x..x + d, μ * stt y t) (𝓝[≠] 0) (𝓝 (μ * stt x t)) ∧ μ * stt x t = F * sxx x t := by
  have k : Tendsto (fun d => d⁻¹ * (F * (sx (x + d) t - sx x t))) (𝓝[≠] 0) (𝓝 (F * sxx x t)) := by
    have := (hasDerivAt_iff_tendsto_slope_zero.1 (h.hxx x t)).const_mul F
    refine this.congr fun d => ?_
    rw [smul_eq_mul]; ring
  refine ⟨k, ?_, str_en h x t⟩
  rw [str_en h x t]
  exact k.congr fun d => by rw [h.N]
example := izpeljava_strune 1 4 _ _ _ _ _ (str_prica 3 1 4 1 2 (by norm_num)) 5 6

/-- pomozno -/
theorem dal_odv {f f' f'' g g' g'' : ℝ → ℝ} (c : ℝ) (h1 : ∀ u, HasDerivAt f (f' u) u) (h2 : ∀ u, HasDerivAt f' (f'' u) u)
    (g1 : ∀ u, HasDerivAt g (g' u) u) (g2 : ∀ u, HasDerivAt g' (g'' u) u) :
    Odvodi (fun x t => f (x - c * t) + g (x + c * t)) (fun x t => f' (x - c * t) * -c + g' (x + c * t) * c)
      (fun x t => f'' (x - c * t) * -c * -c + g'' (x + c * t) * c * c) (fun x t => f' (x - c * t) + g' (x + c * t))
      (fun x t => f'' (x - c * t) + g'' (x + c * t)) := by
  have d1 : ∀ x t : ℝ, HasDerivAt (fun t => x - c * t) (-c) t := fun x t => by simpa using ((hasDerivAt_id' t).const_mul c).const_sub x
  have d2 : ∀ x t : ℝ, HasDerivAt (fun t => x + c * t) c t := fun x t => by simpa using ((hasDerivAt_id' t).const_mul c).const_add x
  exact ⟨fun x t => ((h1 _).comp t (d1 x t)).add ((g1 _).comp t (d2 x t)),
    fun x t => (((h2 _).comp t (d1 x t)).mul_const (-c)).add (((g2 _).comp t (d2 x t)).mul_const c),
    fun x t => ((h1 _).comp_sub_const x _).add ((g1 _).comp_add_const x _), fun x t => ((h2 _).comp_sub_const x _).add ((g2 _).comp_add_const x _)⟩

/-- Vsaka dvakrat odvedljiva funkcija f(x − ct) + g(x + ct) reši valovno enačbo; oblika f potuje nespremenjena s hitrostjo c.
trditev: UNI-ULFKKT-FIZ/valovanje#dalembert
besedilo: »To je **valovna enačba**. Rešitev je vsaka dvakrat odvedljiva funkcija oblike $s = f(x - ct) + g(x + ct)$; za $s = f(x - ct)$ je namreč $\partial^2 s/\partial t^2 = c^2f''$ in $\partial^2 s/\partial x^2 = f''$. Motnja« -/
theorem dalembert (f f' f'' g g' g'' : ℝ → ℝ) (c : ℝ) (h1 : ∀ u, HasDerivAt f (f' u) u) (h2 : ∀ u, HasDerivAt f' (f'' u) u)
    (g1 : ∀ u, HasDerivAt g (g' u) u) (g2 : ∀ u, HasDerivAt g' (g'' u) u) :
    ∃ st stt sx sxx, Odvodi (fun x t => f (x - c * t) + g (x + c * t)) st stt sx sxx ∧ (∀ x t, stt x t = c ^ 2 * sxx x t) ∧
      ∀ x t d, f (x + c * d - c * (t + d)) = f (x - c * t) := by
  refine ⟨_, _, _, _, dal_odv c h1 h2 g1 g2, fun x t => by ring, fun x t d => by congr 1; ring⟩
example := dalembert _ _ _ _ _ _ 3 (ods 1 1 0) (odk (1 * 1) 1 0) (ods 2 5 0) (odk (2 * 5) 5 0)

/-! ### Zvok v plinu -/

/-- Adiabata pV^κ = konst.: dp/dV = −κp/V, zato je stisljivostni modul −V dp/dV = κp.
pomozno -/
theorem adiabata {p : ℝ → ℝ} {κ C : ℝ} (h : ∀ V, 0 < V → p V * V ^ κ = C) {V : ℝ} (hV : 0 < V) :
    HasDerivAt p (-κ * p V / V) V ∧ -V * deriv p V = κ * p V := by
  have e : p =ᶠ[𝓝 V] fun V => C * V ^ (-κ) := by
    filter_upwards [lt_mem_nhds hV] with V hV
    rw [← h V hV, mul_assoc, ← rpow_add hV, add_neg_cancel, rpow_zero, mul_one]
  have d : HasDerivAt p (-κ * p V / V) V := by
    refine HasDerivAt.congr_of_eventuallyEq ?_ e
    refine ((hasDerivAt_rpow_const (p := -κ) (Or.inl hV.ne')).const_mul C).congr_deriv ?_
    rw [e.eq_of_nhds, rpow_sub hV, rpow_one]; ring
  exact ⟨d, by rw [d.deriv]; field_simp⟩
/-- pomozno -/
theorem adiabata_prica : ∀ V : ℝ, 0 < V → (fun V : ℝ => 5 * V ^ (-1.4 : ℝ)) V * V ^ (1.4 : ℝ) = 5 := fun V hV => by
  simp only; rw [mul_assoc, ← rpow_add hV, neg_add_cancel, rpow_zero, mul_one]

/-- Hitrost zvoka c = √(K/ρ) z adiabatnim K = −V dp/dV in ρ = pM/(RT) je √(κRT/M).
trditev: UNI-ULFKKT-FIZ/valovanje#hitrost-zvoka
besedilo: »$$c = \sqrt{\frac{\kappa RT}{M}},$$« -/
theorem hitrost_zvoka (p : ℝ → ℝ) (κ C V R T M ρ : ℝ) (h : ∀ V, 0 < V → p V * V ^ κ = C) (hV : 0 < V) (hp : 0 < p V) (hρ : ρ = p V * M / (R * T)) :
    √(-V * deriv p V / ρ) = √(κ * R * T / M) := by
  rw [(adiabata h hV).2, hρ]; congr 1
  rw [div_div_eq_mul_div, mul_comm (p V) M, show κ * p V * (R * T) = (κ * R * T) * p V by ring, mul_div_mul_right _ _ hp.ne']
example := hitrost_zvoka _ 1.4 5 1 8.314 300 0.029 _ adiabata_prica (by norm_num) (by simp) rfl

/-- pomozno -/
theorem zvok20 : 343.016 < zvok 1.4 8.314 293.15 0.029 ∧ zvok 1.4 8.314 293.15 0.029 < 343.017 :=
  koren_med (by norm_num) (by norm_num) (by norm_num)

/-- Laplaceova izpeljava: dp/dV = −κp/V, K = κp, c = √(κp/ρ) = √(κRT/M); za zrak (κ = 1,4) je to pri 20 °C okoli 343 m/s.
trditev: UNI-ULFKKT-FIZ/valovanje#laplace
besedilo: »kjer je $\kappa = c_p/c_V$ razmerje specifičnih toplot (za zrak $1{,}4$), $T$ absolutna temperatura in $M$ molska masa. *Izpeljava (Laplace):* v snovi je $c = \sqrt{K/\rho}$ s stisljivostnim modulom $K = -V\,\mathrm{d}p/\mathrm{d}V$. Stiskanja v zvočnem valu so hitra, zato adiabatna: iz $pV^\kappa = \text{konst.}$ je $\mathrm{d}p/\mathrm{d}V = -\kappa p/V$ in $K = \kappa p$. Za idealni plin je $\rho = pM/(RT)$, zato $c = \sqrt{\kappa p/\rho} = \sqrt{\kappa RT/M}$. Ista formula $c = \sqrt{K/\rho}$ velja v tekočini; v vodi je zvok okoli $1500\,\mathrm{m/s}$, v zraku pri $20\,^\circ\mathrm{C}$ pa okoli $343\,\mathrm{m/s}$.« -/
theorem laplace (p : ℝ → ℝ) (κ C V R T M ρ : ℝ) (h : ∀ V, 0 < V → p V * V ^ κ = C) (hV : 0 < V) (hp : 0 < p V) (hρ : ρ = p V * M / (R * T)) :
    deriv p V = -κ * p V / V ∧ -V * deriv p V = κ * p V ∧ √(κ * p V / ρ) = zvok κ R T M ∧ |zvok 1.4 8.314 293.15 0.029 - 343| < 0.5 := by
  refine ⟨(adiabata h hV).1.deriv, (adiabata h hV).2, by rw [zvok, ← hitrost_zvoka p κ C V R T M ρ h hV hp hρ, (adiabata h hV).2], ?_⟩
  exact med (by linarith [zvok20.1]) (by linarith [zvok20.2])
example := laplace _ 1.4 5 1 8.314 300 0.029 _ adiabata_prica (by norm_num) (by simp) rfl

/-- Sinusno valovanje na struni: ω/k = λν = √(F/μ).
pomozno -/
theorem sin_struna {μ F s₀ k w lam t₀ : ℝ} {st stt sx sxx : ℝ → ℝ → ℝ} (hμ : 0 < μ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w)
    (h : Struna μ F (val s₀ k w) st stt sx sxx) (hl : Perioda (fun x => val s₀ k w x 0) lam) (ht : Perioda (fun t => val s₀ k w 0 t) t₀) :
    lam * (1 / t₀) = √(F / μ) ∧ 0 < lam ∧ 0 < t₀ := by
  have hp := pi_pos
  obtain ⟨h1, h2⟩ := val_per hs hk hw 0 0
  have e : lam * (1 / t₀) = w / k := by rw [per_en ht h2, per_en hl h1]; field_simp
  refine ⟨?_, hl.1.1, ht.1.1⟩
  rw [e]
  have h' : Struna μ F (fun x t => (fun u => s₀ * sin (k * u + 0)) (x - w / k * t)) st stt sx sxx := by
    have e : val s₀ k w = fun x t => (fun u => s₀ * sin (k * u + 0)) (x - w / k * t) := by
      funext x t; simp only [val]; congr 2; field_simp; ring
    rw [e] at h; exact h
  refine pot_c (u := π / 2 / k) hμ (by positivity) (ods s₀ k 0) (odk (s₀ * k) k 0) h' ?_
  rw [show k * (π / 2 / k) + 0 = π / 2 by field_simp; ring, sin_pi_div_two]
  simp [hs, hk.ne']

/-- Ista struna, višja frekvenca (krajši nihajni čas): hitrost λ/t₀ je v obeh primerih √(F/μ), valovna dolžina λ = c/ν pa je krajša.
trditev: UNI-ULFKKT-FIZ/valovanje#hitreje-tresemo
besedilo: »Ne. Hitrost določata le sila v vrvi in njena dolžinska gostota, $c = \sqrt{F/\mu}$. Večja frekvenca da pri isti hitrosti« -/
theorem hitreje_tresemo (μ F s₀ k w lam t₀ s₀' k' w' lam' t₀' : ℝ) (st stt sx sxx st' stt' sx' sxx' : ℝ → ℝ → ℝ) (hμ : 0 < μ)
    (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hs' : s₀' ≠ 0) (hk' : 0 < k') (hw' : 0 < w') (h : Struna μ F (val s₀ k w) st stt sx sxx)
    (h' : Struna μ F (val s₀' k' w') st' stt' sx' sxx') (hl : Perioda (fun x => val s₀ k w x 0) lam) (ht : Perioda (fun t => val s₀ k w 0 t) t₀)
    (hl' : Perioda (fun x => val s₀' k' w' x 0) lam') (ht' : Perioda (fun t => val s₀' k' w' 0 t) t₀') (hν : 1 / t₀ < 1 / t₀') :
    lam * (1 / t₀) = √(F / μ) ∧ lam' * (1 / t₀') = √(F / μ) ∧ lam' < lam ∧ lam' = √(F / μ) / (1 / t₀') := by
  obtain ⟨e, l0, p0⟩ := sin_struna hμ hs hk hw h hl ht
  obtain ⟨e', l0', p0'⟩ := sin_struna hμ hs' hk' hw' h' hl' ht'
  refine ⟨e, e', ?_, by rw [← e']; field_simp⟩
  by_contra hh; push Not at hh
  have := mul_lt_mul_of_le_of_lt_of_pos_of_nonneg hh hν l0 (by positivity)
  linarith
example := hitreje_tresemo 1 4 3 1 2 _ _ 3 2 4 _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (str_prica 3 1 4 1 2 (by norm_num)) (str_prica 3 1 4 2 4 (by norm_num)) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).2) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).2) (by rw [one_div_div, one_div_div]; gcongr; norm_num)

/-! ## Energija in zvok -/

/-- Gostota energije sinusnega valovanja (kinetična + prožna, c = ω/k) je v povprečju čez nihajni čas ½ρω²s₀²; jakost je c-kratnik te gostote,
j = ½ρcω²s₀², torej sorazmerna s s₀² in ω²; jakost je moč na površino.
trditev: UNI-ULFKKT-FIZ/valovanje#jakost
besedilo: »**Gostota energijskega toka** (jakost) $j$ je moč, ki preteče skozi enoto površine pravokotno na smer širjenja, $j = P/S$, enota $\mathrm{W/m^2}$. Za sinusno valovanje je $j \propto s_0^2\omega^2$; za zvok v snovi z gostoto $\rho$ je $j = \tfrac12\rho c\,\omega^2s_0^2$. Naj točkast« -/
theorem jakost (ρ s₀ k w x j P S : ℝ) (hk : 0 < k) (hw : 0 < w) (st sx : ℝ → ℝ) (hst : ∀ t, HasDerivAt (fun t => val s₀ k w x t) (st t) t)
    (hsx : ∀ t, HasDerivAt (fun x => val s₀ k w x t) (sx t) x) (hj : j = w / k * ((1 / (2 * π / w)) * ∫ t in (0 : ℝ)..2 * π / w, 1 / 2 * ρ * st t ^ 2 + 1 / 2 * (ρ * (w / k) ^ 2) * sx t ^ 2))
    (hS : S ≠ 0) (hP : P = j * S) : j = 1 / 2 * ρ * (w / k) * w ^ 2 * s₀ ^ 2 ∧ j = P / S := by
  have hp := pi_pos
  refine ⟨?_, by rw [hP]; field_simp⟩
  have e : (fun t => 1 / 2 * ρ * st t ^ 2 + 1 / 2 * (ρ * (w / k) ^ 2) * sx t ^ 2) = fun t => ρ * w ^ 2 * s₀ ^ 2 * cos (w * t + -(k * x)) ^ 2 := by
    funext t
    rw [(hst t).unique ((val_odv s₀ k w).ht x t), (hsx t).unique ((val_odv s₀ k w).hx x t), show w * t + -(k * x) = -(k * x - w * t) by ring, cos_neg]
    field_simp; ring
  have h2 : (fun t => cos (w * t + -(k * x)) ^ 2) = fun t => 1 / 2 + 1 / 2 * cos (2 * w * t + -(2 * k * x)) := by
    funext t; rw [cos_sq, show 2 * (w * t + -(k * x)) = 2 * w * t + -(2 * k * x) by ring]; ring
  have I : ∫ t in (0 : ℝ)..2 * π / w, cos (w * t + -(k * x)) ^ 2 = π / w := by
    rw [h2]
    have d : ∀ t ∈ Set.uIcc 0 (2 * π / w), HasDerivAt (fun t => 1 / 2 * t + 1 / (4 * w) * sin (2 * w * t + -(2 * k * x))) (1 / 2 + 1 / 2 * cos (2 * w * t + -(2 * k * x))) t :=
      fun t _ => (((hasDerivAt_id' t).const_mul (1 / 2)).add (ods (1 / (4 * w)) (2 * w) _ t)).congr_deriv (by field_simp; ring)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (by apply Continuous.intervalIntegrable; fun_prop)]
    rw [show 2 * w * (2 * π / w) + -(2 * k * x) = -(2 * k * x) + 2 * π + 2 * π by field_simp; ring, sin_add_two_pi, sin_add_two_pi, mul_zero, zero_add]
    field_simp; ring
  rw [hj, e, intervalIntegral.integral_const_mul, I]; field_simp
example := jakost 1.2 1 2 3 4 _ _ 5 (by norm_num) (by norm_num) _ _ (fun t => (val_odv 1 2 3).ht 4 t) (fun t => (val_odv 1 2 3).hx 4 t) rfl (by norm_num) rfl

/-- Točkast izvir: ker gre skozi vsako sfero vsa moč, je j = P/(4πr²); na dvojni razdalji je jakost četrtina.
trditev: UNI-ULFKKT-FIZ/valovanje#tockast-izvir
besedilo: »$$j = \frac{P}{4\pi r^2}.$$« -/
theorem tockast_izvir (P : ℝ) (j : ℝ → ℝ) (h : Izvir P j) (r : ℝ) (hr : 0 < r) : j r = P / (4 * π * r ^ 2) ∧ j (2 * r) = j r / 4 := by
  have hp := pi_pos
  have e : ∀ r, 0 < r → j r = P / (4 * π * r ^ 2) := fun r hr => by rw [← h.hj r hr]; field_simp
  exact ⟨e r hr, by rw [e r hr, e _ (by positivity)]; field_simp; ring⟩
/-- pomozno -/
theorem izvir_prica (P : ℝ) : Izvir P (fun r => P / (4 * π * r ^ 2)) := ⟨fun r hr => by have := pi_pos; field_simp⟩
example := tockast_izvir 0.1 _ (izvir_prica 0.1) 5 (by norm_num)

/-- pomozno -/
theorem j0_poz : 0 < j0 := by unfold j0; positivity
/-- Raven a-krat večje jakosti je za 10·log₁₀ a večja.
pomozno -/
theorem raven_krat {a j : ℝ} (ha : 0 < a) (hj : 0 < j) : raven (a * j) = raven j + 10 * logb 10 a := by
  have := j0_poz
  rw [raven, raven, mul_div_assoc, logb_mul ha.ne' (by positivity)]; ring
/-- pomozno -/
theorem log_sp {x : ℝ} {n a : ℕ} (h : (10 : ℝ) ^ a < x ^ n) : (a : ℝ) < n * logb 10 x := by
  have := logb_lt_logb (b := 10) (by norm_num) (by positivity) h
  rw [logb_pow, logb_pow, logb_self_eq_one (by norm_num), mul_one] at this; exact this
/-- pomozno -/
theorem log_zg {x : ℝ} {n a : ℕ} (hx : 0 < x) (h : x ^ n < (10 : ℝ) ^ a) : n * logb 10 x < (a : ℝ) := by
  have := logb_lt_logb (b := 10) (by norm_num) (by positivity) h
  rw [logb_pow, logb_pow, logb_self_eq_one (by norm_num), mul_one] at this; exact this
/-- pomozno -/
theorem log2 : 0.3009 < logb 10 2 ∧ logb 10 2 < 0.3011 := by
  have h1 := log_sp (x := 2) (n := 103) (a := 31) (by norm_num)
  have h2 := log_zg (x := 2) (n := 93) (a := 28) (by norm_num) (by norm_num)
  push_cast at h1 h2
  constructor <;> linarith
/-- pomozno -/
theorem log4 : logb 10 4 = 2 * logb 10 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, logb_pow]; norm_num

/-- Prag slišnosti 10⁻¹² W/m² ima raven 0 dB, prag bolečine 1 W/m² raven 120 dB; vmes je razmerje jakosti 10¹².
trditev: UNI-ULFKKT-FIZ/valovanje#zvok-razpon
besedilo: »**5. Zvok in decibeli.** Uho zazna jakosti od približno $j_0 = 10^{-12}\,\mathrm{W/m^2}$ (prag slišnosti pri $1\,\mathrm{kHz}$) do približno $1\,\mathrm{W/m^2}$ (prag bolečine). Ker je razpon tako velik, uporabljamo logaritemsko **raven jakosti zvoka**« -/
theorem zvok_razpon : raven j0 = 0 ∧ raven 1 = 120 ∧ 1 / j0 = 10 ^ 12 := by
  have h := j0_poz
  have e : 1 / j0 = 10 ^ 12 := by norm_num [j0]
  refine ⟨by rw [raven, div_self h.ne', logb_one, mul_zero], ?_, e⟩
  rw [raven, e, logb_pow, logb_self_eq_one (by norm_num)]; norm_num

/-- Raven L = 10·log₁₀(j/j₀) določa jakost, j = j₀·10^(L/10); desetkratna jakost je +10 dB, dvakratna okoli +3 dB.
trditev: UNI-ULFKKT-FIZ/valovanje#raven-jakosti
besedilo: »$$L = 10\,\mathrm{dB} \cdot \log_{10}\frac{j}{j_0}.$$« -/
theorem raven_jakosti (j L : ℝ) (hj : 0 < j) : (L = raven j ↔ j = j0 * 10 ^ (L / 10)) ∧ raven (10 * j) = raven j + 10 ∧ |raven (2 * j) - raven j - 3| < 0.05 := by
  have h := j0_poz
  refine ⟨?_, by rw [raven_krat (by norm_num) hj, logb_self_eq_one (by norm_num)]; ring, ?_⟩
  · rw [raven, show (L = 10 * logb 10 (j / j0)) ↔ (logb 10 (j / j0) = L / 10) by constructor <;> intro h <;> linarith, logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by positivity), eq_div_iff h.ne', eq_comm, mul_comm]
  · obtain ⟨h1, h2⟩ := log2
    rw [raven_krat (by norm_num) hj]; exact med (by linarith) (by linarith)
example := raven_jakosti 1 2 (by norm_num)

/-! ## Stoječe valovanje -/

/-- Seštevanje enakih valovanj v nasprotnih smereh z obrazcem za vsoto sinusov.
trditev: UNI-ULFKKT-FIZ/valovanje#vsota-sinusov
besedilo: »(z $\sin a + \sin b = 2\sin\frac{a+b}{2}\cos\frac{a-b}{2}$):« -/
theorem vsota_sinusov (a b s₀ k w x t : ℝ) : sin a + sin b = 2 * sin ((a + b) / 2) * cos ((a - b) / 2) ∧
    s₀ * sin (k * x - w * t) + s₀ * sin (k * x + w * t) = s₀ * (2 * sin ((k * x - w * t + (k * x + w * t)) / 2) * cos ((k * x - w * t - (k * x + w * t)) / 2)) := by
  have h : ∀ a b, sin a + sin b = 2 * sin ((a + b) / 2) * cos ((a - b) / 2) := fun a b => by
    have e1 := sin_add ((a + b) / 2) ((a - b) / 2); have e2 := sin_sub ((a + b) / 2) ((a - b) / 2)
    rw [show (a + b) / 2 + (a - b) / 2 = a by ring] at e1; rw [show (a + b) / 2 - (a - b) / 2 = b by ring] at e2
    rw [e1, e2]; ring
  exact ⟨h a b, by rw [← mul_add, h]⟩

/-- Vsota valovanj v smereh +x in −x je stoječe valovanje 2s₀ sin(kx) cos(ωt).
trditev: UNI-ULFKKT-FIZ/valovanje#stojece-valovanje
besedilo: »$$s = s_0\sin(kx - \omega t) + s_0\sin(kx + \omega t) = 2s_0\sin(kx)\cos(\omega t).$$« -/
theorem stojece_valovanje (s₀ k w x t : ℝ) : val s₀ k w x t = s₀ * sin (k * x - w * t) ∧ val s₀ k (-w) x t = s₀ * sin (k * x + w * t) ∧
    val s₀ k w x t + val s₀ k (-w) x t = 2 * s₀ * sin (k * x) * cos (w * t) := by
  refine ⟨rfl, by rw [val]; ring_nf, ?_⟩
  rw [val, val, show k * x - -w * t = k * x + w * t by ring, sin_sub, sin_add]; ring

/-- pomozno -/
theorem vozel {k lam : ℝ} (hk : 0 < k) (hl : lam = 2 * π / k) (x : ℝ) : sin (k * x) = 0 ↔ ∃ n : ℤ, x = n * (lam / 2) := by
  rw [sin_eq_zero_iff]
  refine exists_congr fun n => ?_
  rw [hl]
  constructor <;> intro h
  · field_simp; linarith
  · rw [h]; field_simp
/-- pomozno -/
theorem amp_t (A w : ℝ) : IsGreatest (Set.range fun t => |A * cos (w * t)|) |A| := by
  refine ⟨⟨0, by simp⟩, ?_⟩
  rintro _ ⟨t, rfl⟩
  simp only; rw [abs_mul]
  nlinarith [abs_cos_le_one (w * t), abs_nonneg A]

/-- Delec v legi x niha z amplitudo 2s₀|sin kx|; miruje natanko v vozlih x = nλ/2 (sosednja sta λ/2 narazen), med njima je hrbet z amplitudo 2s₀.
trditev: UNI-ULFKKT-FIZ/valovanje#vozli-in-hrbti
besedilo: »To ni več potujoče valovanje: vsak delec niha z amplitudo $2s_0|\sin kx|$. V **vozlih** ($\sin kx = 0$, vsako polovico valovne dolžine) delci mirujejo, v **hrbtih** pa nihajo z največjo amplitudo. Razdalja med sosednjima vozloma je $\lambda/2$.« -/
theorem vozli_in_hrbti (s₀ k w lam : ℝ) (hs : 0 < s₀) (hk : 0 < k) (hw : 0 < w) (hl : Perioda (fun x => val s₀ k w x 0) lam) :
    (∀ x, IsGreatest (Set.range fun t => |val s₀ k w x t + val s₀ k (-w) x t|) (2 * s₀ * |sin (k * x)|)) ∧
      (∀ x, (∀ t, val s₀ k w x t + val s₀ k (-w) x t = 0) ↔ ∃ n : ℤ, x = n * (lam / 2)) ∧
      (∀ n : ℤ, ((n + 1 : ℤ) : ℝ) * (lam / 2) - n * (lam / 2) = lam / 2) ∧ (∀ n : ℤ, 2 * s₀ * |sin (k * (n * (lam / 2) + lam / 4))| = 2 * s₀) ∧
      ∀ x, 2 * s₀ * |sin (k * x)| ≤ 2 * s₀ := by
  have e := fun x t => (stojece_valovanje s₀ k w x t).2.2
  have el := per_en hl (val_per hs.ne' hk hw 0 0).1
  refine ⟨fun x => ?_, fun x => ?_, fun n => by push_cast; ring, fun n => ?_, fun x => by nlinarith [abs_sin_le_one (k * x)]⟩
  · simp only [e]
    have := amp_t (2 * s₀ * sin (k * x)) w
    rwa [abs_mul, abs_of_pos (by positivity : 0 < 2 * s₀)] at this
  · rw [← vozel hk el]; simp only [e]
    constructor
    · intro h; have := h 0; simpa [hs.ne'] using this
    · intro h t; rw [h]; ring
  · rw [el, show k * (n * (2 * π / k / 2) + 2 * π / k / 4) = π / 2 + n * π by field_simp; ring, sin_add_int_mul_pi, sin_pi_div_two, mul_one, abs_zpow, abs_neg, abs_one,
      one_zpow, mul_one]
example := vozli_in_hrbti 1 2 3 _ (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)

/-- Vpeta struna: prvi pogoj je izpolnjen sam po sebi, drugi zahteva sin kl = 0, to je kl = nπ, l = nλ/2.
trditev: UNI-ULFKKT-FIZ/valovanje#robna-pogoja
besedilo: »**8. Lastna nihanja.** Naj bo struna z dolžino $l$ vpeta na obeh koncih: $s(0, t) = s(l, t) = 0$ za vsak $t$. Stoječe valovanje $2s_0\sin(kx)\cos(\omega t)$ izpolni prvi pogoj samo po sebi, drugi pa zahteva $\sin kl = 0$, torej $kl = n\pi$. Na dolžino gre celo število polovic valovne dolžine, $l = n\lambda_n/2$, zato so **lastne« -/
theorem robna_pogoja (s₀ k w l lam : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hL : 0 < l) (hl : Perioda (fun x => val s₀ k w x 0) lam) :
    (∀ t, val s₀ k w 0 t + val s₀ k (-w) 0 t = 0) ∧ ((∀ t, val s₀ k w l t + val s₀ k (-w) l t = 0) ↔ sin (k * l) = 0) ∧
      (sin (k * l) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k * l = n * π) ∧ ∀ n : ℕ, k * l = n * π ↔ l = n * lam / 2 := by
  have hp := pi_pos
  have e := fun x t => (stojece_valovanje s₀ k w x t).2.2
  have el := per_en hl (val_per hs hk hw 0 0).1
  refine ⟨fun t => by rw [e]; simp, ?_, ?_, fun n => ?_⟩
  · simp only [e]
    constructor
    · intro h; have := h 0; simpa [hs] using this
    · intro h t; rw [h]; ring
  · rw [sin_eq_zero_iff]
    constructor
    · rintro ⟨n, hn⟩
      have h1 : 0 < n := by
        have : 0 < (n : ℝ) * π := by rw [hn]; positivity
        exact_mod_cast pos_of_mul_pos_left this hp.le
      refine ⟨n.toNat, by omega, ?_⟩
      rw [← hn, ← Int.cast_natCast (R := ℝ) n.toNat, Int.toNat_of_nonneg h1.le]
    · rintro ⟨n, -, hn⟩; exact ⟨n, by rw [hn]; push_cast; ring⟩
  · rw [el]
    constructor <;> intro h
    · field_simp; linarith
    · rw [h]; field_simp
example := robna_pogoja 1 2 3 4 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)

/-- Nihanje oblike X(x) cos(2πνt): X je sinusna funkcija z valovnim številom κ = 2πν/c.
pomozno -/
theorem nacin_res {c ν : ℝ} {X X₁ X₂ : ℝ → ℝ} (hc : 0 < c) (h : Nacin c ν X X₁ X₂) (x : ℝ) :
    X x = X 0 * cos (2 * π * ν / c * x) + X₁ 0 / (2 * π * ν / c) * sin (2 * π * ν / c * x) ∧
      X₁ x = -(2 * π * ν / c) * X 0 * sin (2 * π * ν / c * x) + X₁ 0 * cos (2 * π * ν / c * x) := by
  have hν := h.hν
  have hp := pi_pos
  have e : ∀ x, X₂ x = -(2 * π * ν / c) ^ 2 * X x := fun x => by
    have := h.en x 0
    rw [mul_zero, cos_zero, mul_one, mul_one] at this
    field_simp; linarith
  have hκ : 0 < 2 * π * ν / c := by positivity
  generalize 2 * π * ν / c = κ at *
  have h2 := h.h2
  have cs : ∀ x, HasDerivAt (fun x => cos (κ * x)) (-κ * sin (κ * x)) x := fun x => by simpa using odk 1 κ 0 x
  have sn : ∀ x, HasDerivAt (fun x => sin (κ * x)) (κ * cos (κ * x)) x := fun x => by simpa using ods 1 κ 0 x
  have P := konst (fun x => X x * cos (κ * x) - X₁ x / κ * sin (κ * x)) (fun x =>
    (((h.h1 x).mul (cs x)).sub (((h2 x).div_const κ).mul (sn x))).congr_deriv (by rw [e]; field_simp; ring)) x 0
  have Q := konst (fun x => X x * sin (κ * x) + X₁ x / κ * cos (κ * x)) (fun x =>
    (((h.h1 x).mul (sn x)).add (((h2 x).div_const κ).mul (cs x))).congr_deriv (by rw [e]; field_simp; ring)) x 0
  simp only [mul_zero, cos_zero, sin_zero, mul_one, sub_zero, zero_add] at P Q
  have t := sin_sq_add_cos_sq (κ * x)
  constructor
  · rw [← P, ← Q]; linear_combination -(X x) * t
  · have k : X₁ x / κ = -X 0 * sin (κ * x) + X₁ 0 / κ * cos (κ * x) := by rw [← P, ← Q]; linear_combination -(X₁ x / κ) * t
    rw [div_eq_iff hκ.ne'] at k; rw [k]; field_simp
/-- Obratno: sinusna funkcija z valovnim številom 2πν/c da nihanje.
pomozno -/
theorem nacin_je {c ν : ℝ} (hc : 0 < c) (hν : 0 < ν) (A : ℝ) (q : ℝ) (hA : A ≠ 0) (hq : sin q ≠ 0 ∨ cos q ≠ 0) :
    Nacin c ν (fun x => A * sin (2 * π * ν / c * x + q)) (fun x => A * (2 * π * ν / c) * cos (2 * π * ν / c * x + q))
      (fun x => -(A * (2 * π * ν / c) * (2 * π * ν / c)) * sin (2 * π * ν / c * x + q)) where
  hν := hν
  h1 := ods _ _ _
  h2 := odk _ _ _
  en x t := by field_simp
  ne := by
    have hp := pi_pos
    rcases hq with hq | hq
    · exact ⟨0, by simpa [hA] using hq⟩
    · refine ⟨π / 2 / (2 * π * ν / c), ?_⟩
      rw [mul_div_cancel₀ _ (by positivity), add_comm, sin_add_pi_div_two]; exact mul_ne_zero hA hq
/-- Takšno nihanje je res rešitev valovne enačbe za odmik s(x, t).
pomozno -/
theorem nacin_val {c ν : ℝ} {X X₁ X₂ : ℝ → ℝ} (h : Nacin c ν X X₁ X₂) :
    ∃ st stt sx sxx, Odvodi (fun x t => X x * cos (2 * π * ν * t)) st stt sx sxx ∧ ∀ x t, stt x t = c ^ 2 * sxx x t := by
  refine ⟨fun x t => X x * (-(2 * π * ν) * sin (2 * π * ν * t)), fun x t => -(2 * π * ν) ^ 2 * X x * cos (2 * π * ν * t), fun x t => X₁ x * cos (2 * π * ν * t),
    fun x t => X₂ x * cos (2 * π * ν * t), ⟨fun x t => ?_, fun x t => ?_, fun x t => (h.h1 x).mul_const _, fun x t => (h.h2 x).mul_const _⟩, h.en⟩
  · exact HasDerivAt.const_mul (X x) (by simpa using odk 1 (2 * π * ν) 0 t)
  · exact ((by simpa using ods (-(2 * π * ν)) (2 * π * ν) 0 t : HasDerivAt (fun t => -(2 * π * ν) * sin (2 * π * ν * t))
      (-(2 * π * ν * (2 * π * ν)) * cos (2 * π * ν * t)) t).const_mul (X x)).congr_deriv (by ring)

/-- pomozno -/
theorem poln {y : ℝ} (hy : 0 < y) : sin y = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ y = n * π := by
  have hp := pi_pos
  rw [sin_eq_zero_iff]
  constructor
  · rintro ⟨n, hn⟩
    have h1 : 0 < n := by
      have : 0 < (n : ℝ) * π := by rw [hn]; exact hy
      exact_mod_cast pos_of_mul_pos_left this hp.le
    refine ⟨n.toNat, by omega, ?_⟩
    rw [← hn, ← Int.cast_natCast (R := ℝ) n.toNat, Int.toNat_of_nonneg h1.le]
  · rintro ⟨n, -, hn⟩; exact ⟨n, by rw [hn]; push_cast; ring⟩
/-- pomozno -/
theorem polov {y : ℝ} (hy : 0 < y) : cos y = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ y = (2 * n - 1) * π / 2 := by
  have hp := pi_pos
  rw [cos_eq_zero_iff]
  constructor
  · rintro ⟨n, hn⟩
    have h1 : 0 < 2 * n + 1 := by
      have : 0 < (2 * (n : ℝ) + 1) * π := by linarith
      exact_mod_cast pos_of_mul_pos_left this hp.le
    refine ⟨(n + 1).toNat, by omega, ?_⟩
    rw [hn, ← Int.cast_natCast (R := ℝ) (n + 1).toNat, Int.toNat_of_nonneg (by omega)]; push_cast; ring
  · rintro ⟨n, -, hn⟩; exact ⟨n - 1, by rw [hn]; push_cast; ring⟩
/-- pomozno -/
theorem vpeta {c l : ℝ} (hc : 0 < c) (hl : 0 < l) (ν : ℝ) : Vpeta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l)) := by
  have hp := pi_pos
  constructor
  · rintro ⟨X, X₁, X₂, h, h0, h1⟩
    have hν := h.hν
    have hκ : 0 < 2 * π * ν / c * l := by positivity
    have r := fun x => (nacin_res hc h x).1
    simp only [h0, zero_mul, zero_add] at r
    have hB : X₁ 0 / (2 * π * ν / c) ≠ 0 := by
      intro hB; obtain ⟨x, hx⟩ := h.ne; exact hx (by rw [r, hB, zero_mul])
    obtain ⟨n, hn, e⟩ := (poln hκ).1 ((mul_eq_zero.1 ((r l).symm.trans h1)).resolve_left hB)
    refine ⟨n, hn, ?_⟩
    have e' : 2 * π * ν * l = n * π * c := by rw [← e]; field_simp
    have : 2 * ν * l = n * c := mul_left_cancel₀ hp.ne' (by linarith)
    field_simp; linarith
  · rintro ⟨n, hn, rfl⟩
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    refine ⟨_, _, _, nacin_je hc (by positivity) 1 0 one_ne_zero (Or.inr (by simp)), by simp, ?_⟩
    simp only [one_mul, add_zero]
    exact (poln (by positivity)).2 ⟨n, hn, by field_simp⟩
/-- pomozno -/
theorem odprta {c l : ℝ} (hc : 0 < c) (hl : 0 < l) (ν : ℝ) : Odprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l)) := by
  have hp := pi_pos
  constructor
  · rintro ⟨X, X₁, X₂, h, h0, h1⟩
    have hν := h.hν
    have hk0 : 0 < 2 * π * ν / c := by positivity
    have hκ : 0 < 2 * π * ν / c * l := by positivity
    have r := fun x => (nacin_res hc h x).1
    have r1 := (nacin_res hc h l).2
    simp only [h0, zero_mul, zero_div, add_zero] at r r1
    have hB : -(2 * π * ν / c) * X 0 ≠ 0 := by
      refine mul_ne_zero (neg_ne_zero.2 hk0.ne') ?_
      intro hB; obtain ⟨x, hx⟩ := h.ne; exact hx (by rw [r, hB, zero_mul])
    obtain ⟨n, hn, e⟩ := (poln hκ).1 ((mul_eq_zero.1 (r1.symm.trans h1)).resolve_left hB)
    refine ⟨n, hn, ?_⟩
    have e' : 2 * π * ν * l = n * π * c := by rw [← e]; field_simp
    have : 2 * ν * l = n * c := mul_left_cancel₀ hp.ne' (by linarith)
    field_simp; linarith
  · rintro ⟨n, hn, rfl⟩
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    refine ⟨_, _, _, nacin_je hc (by positivity) 1 (π / 2) one_ne_zero (Or.inl (by simp)), by simp, ?_⟩
    rw [cos_add_pi_div_two, (poln (by positivity)).2 ⟨n, hn, by field_simp⟩]; simp
/-- pomozno -/
theorem zaprta {c l : ℝ} (hc : 0 < c) (hl : 0 < l) (ν : ℝ) : Zaprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = (2 * n - 1) * (c / (4 * l)) := by
  have hp := pi_pos
  constructor
  · rintro ⟨X, X₁, X₂, h, h0, h1⟩
    have hν := h.hν
    have hκ : 0 < 2 * π * ν / c * l := by positivity
    have r := fun x => (nacin_res hc h x).1
    have r1 := (nacin_res hc h l).2
    simp only [h0, zero_mul, zero_add, mul_zero] at r r1
    have hB : X₁ 0 ≠ 0 := by
      intro hB; obtain ⟨x, hx⟩ := h.ne; exact hx (by rw [r, hB, zero_div, zero_mul])
    obtain ⟨n, hn, e⟩ := (polov hκ).1 ((mul_eq_zero.1 (r1.symm.trans h1)).resolve_left hB)
    refine ⟨n, hn, ?_⟩
    have e' : 2 * π * ν * l = (2 * n - 1) * π / 2 * c := by rw [← e]; field_simp
    have : 4 * ν * l = (2 * n - 1) * c := mul_left_cancel₀ hp.ne' (by linarith)
    field_simp; linarith
  · rintro ⟨n, hn, rfl⟩
    have hn' : (0 : ℝ) < 2 * n - 1 := by have : (1 : ℝ) ≤ n := by exact_mod_cast hn
                                         linarith
    refine ⟨_, _, _, nacin_je hc (by positivity) 1 0 one_ne_zero (Or.inr (by simp)), by simp, ?_⟩
    rw [add_zero, (polov (by positivity)).2 ⟨n, hn, by field_simp; ring⟩, mul_zero]
/-- Zaporedje lastnih frekvenc: prva je osnovna, za njo pride druga.
pomozno -/
theorem prvi_drugi {P : ℝ → Prop} {g : ℕ → ℝ} (h : ∀ ν, P ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = g n) (hg : StrictMono g) : Osnovna P (g 1) ∧ Druga P (g 2) := by
  have h1 : Osnovna P (g 1) := ⟨(h _).2 ⟨1, le_rfl, rfl⟩, by rintro ν hν; obtain ⟨n, hn, rfl⟩ := (h _).1 hν; exact hg.monotone hn⟩
  refine ⟨h1, g 1, h1, ⟨(h _).2 ⟨2, by norm_num, rfl⟩, hg (by norm_num)⟩, ?_⟩
  rintro ν ⟨hν, hl⟩; obtain ⟨n, hn, rfl⟩ := (h _).1 hν
  exact hg.monotone (hg.lt_iff_lt.1 hl)
/-- pomozno -/
theorem druga_en {P : ℝ → Prop} {ν ν' : ℝ} (h : Druga P ν) (h' : Druga P ν') : ν = ν' := by
  obtain ⟨a, ha, hν⟩ := h; obtain ⟨b, hb, hν'⟩ := h'
  rw [show a = b from ha.unique hb] at hν; exact hν.unique hν'
/-- pomozno -/
theorem mono_c {a b d : ℝ} (ha : 0 < a) (hd : 0 < d) : StrictMono fun n : ℕ => (a * n + b) * d := fun m n h => by
  have : (m : ℝ) < n := by exact_mod_cast h
  simp only; nlinarith [mul_pos ha hd, mul_pos (mul_pos ha hd) (sub_pos.2 this)]
/-- pomozno -/
theorem vpeta12 {c l : ℝ} (hc : 0 < c) (hl : 0 < l) : Osnovna (Vpeta c l) (c / (2 * l)) ∧ Druga (Vpeta c l) (2 * (c / (2 * l))) := by
  have := prvi_drugi (P := Vpeta c l) (g := fun n : ℕ => (1 * n + 0) * (c / (2 * l))) (fun ν => by rw [vpeta hc hl]; simp only [one_mul, add_zero]) (mono_c one_pos (by positivity))
  simpa using this
/-- pomozno -/
theorem odprta12 {c l : ℝ} (hc : 0 < c) (hl : 0 < l) : Osnovna (Odprta c l) (c / (2 * l)) ∧ Druga (Odprta c l) (2 * (c / (2 * l))) := by
  have := prvi_drugi (P := Odprta c l) (g := fun n : ℕ => (1 * n + 0) * (c / (2 * l))) (fun ν => by rw [odprta hc hl]; simp only [one_mul, add_zero]) (mono_c one_pos (by positivity))
  simpa using this
/-- pomozno -/
theorem zaprta12 {c l : ℝ} (hc : 0 < c) (hl : 0 < l) : Osnovna (Zaprta c l) (c / (4 * l)) ∧ Druga (Zaprta c l) (3 * (c / (4 * l))) := by
  have := prvi_drugi (P := Zaprta c l) (g := fun n : ℕ => (2 * n + -1) * (c / (4 * l))) (fun ν => by rw [zaprta hc hl]; simp only [sub_eq_add_neg]) (mono_c two_pos (by positivity))
  norm_num at this ⊢; exact this

/-- Lastne frekvence strune, vpete na obeh koncih, so natanko νₙ = n·c/(2l), n = 1, 2, 3, …; osnovna je c/(2l).
trditev: UNI-ULFKKT-FIZ/valovanje#lastne-frekvence-strune
besedilo: »$$\nu_n = n\,\frac{c}{2l}, \qquad n = 1, 2, 3, \dots$$« -/
theorem lastne_frekvence_strune (c l : ℝ) (hc : 0 < c) (hl : 0 < l) :
    (∀ ν, Vpeta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l))) ∧ Osnovna (Vpeta c l) (c / (2 * l)) := ⟨vpeta hc hl, (vpeta12 hc hl).1⟩
example := lastne_frekvence_strune 340 0.5 (by norm_num) (by norm_num)

/-- Piščal, odprta na obeh koncih (hrbta), ima enake lastne frekvence kot struna; pri zaprti je l = (2n − 1)λ/4 z λ = c/ν.
trditev: UNI-ULFKKT-FIZ/valovanje#odprta-piscal
besedilo: »Enako velja za piščal, odprto na obeh koncih (na odprtih koncih so hrbti). Piščal, zaprta na enem koncu, ima na zaprtem koncu vozel, na odprtem hrbet, zato je $l = (2n - 1)\lambda/4$ in« -/
theorem odprta_piscal (c l : ℝ) (hc : 0 < c) (hl : 0 < l) :
    (∀ ν, Odprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l))) ∧ (∀ ν, Odprta c l ν ↔ Vpeta c l ν) ∧
      ∀ ν, 0 < ν → (Zaprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ l = (2 * n - 1) * (c / ν) / 4) := by
  refine ⟨odprta hc hl, fun ν => by rw [odprta hc hl, vpeta hc hl], fun ν hν => ?_⟩
  rw [zaprta hc hl]
  refine exists_congr fun n => and_congr_right fun _ => ?_
  constructor <;> intro h
  · field_simp at h ⊢; linarith
  · field_simp at h ⊢; linarith
example := odprta_piscal 340 0.5 (by norm_num) (by norm_num)

/-- Lastne frekvence piščali, zaprte na enem koncu, so natanko (2n − 1)·c/(4l), to je lihi večkratniki osnovne c/(4l).
trditev: UNI-ULFKKT-FIZ/valovanje#zaprta-piscal
besedilo: »$$\nu_n = (2n - 1)\,\frac{c}{4l},$$« -/
theorem zaprta_piscal (c l : ℝ) (hc : 0 < c) (hl : 0 < l) :
    (∀ ν, Zaprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = (2 * n - 1) * (c / (4 * l))) ∧ Osnovna (Zaprta c l) (c / (4 * l)) ∧
      ∀ m : ℕ, Zaprta c l (m * (c / (4 * l))) ↔ Odd m := by
  refine ⟨zaprta hc hl, (zaprta12 hc hl).1, fun m => ?_⟩
  rw [zaprta hc hl]
  have hd : c / (4 * l) ≠ 0 := by positivity
  constructor
  · rintro ⟨n, hn, h⟩
    have h := mul_right_cancel₀ hd h
    have : m + 1 = 2 * n := by exact_mod_cast (by linarith : (m : ℝ) + 1 = 2 * n)
    exact ⟨n - 1, by omega⟩
  · rintro ⟨k, rfl⟩; exact ⟨k + 1, by omega, by push_cast; ring⟩
example := zaprta_piscal 340 0.5 (by norm_num) (by norm_num)

/-- Osnovni ton: v zaprti piščali je λ₁ = 4l, v enako dolgi odprti 2l, zato ima zaprta pol nižjo osnovno frekvenco.
trditev: UNI-ULFKKT-FIZ/valovanje#zaprta-nizji-ton
besedilo: »V zaprti piščali je pri osnovnem nihanju na dolžini le četrtina valovne dolžine ($\lambda_1 = 4l$), v odprti pa polovica ($\lambda_1 = 2l$). Pri enaki hitrosti zvoka ima zaprta piščal dvakrat daljšo valovno dolžino, zato pol nižjo frekvenco (oktavo nižje).« -/
theorem zaprta_nizji_ton (c l νz νo : ℝ) (hc : 0 < c) (hl : 0 < l) (hz : Osnovna (Zaprta c l) νz) (ho : Osnovna (Odprta c l) νo) :
    c / νz = 4 * l ∧ c / νo = 2 * l ∧ c / νz = 2 * (c / νo) ∧ νz = νo / 2 := by
  rw [hz.unique (zaprta12 hc hl).1, ho.unique (odprta12 hc hl).1]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp <;> norm_num
example := zaprta_nizji_ton 340 0.5 _ _ (by norm_num) (by norm_num) ((zaprta12 (by norm_num) (by norm_num)).1) ((odprta12 (by norm_num) (by norm_num)).1)

/-! ## Dopplerjev pojav -/

/-- pomozno -/
theorem dop {c ν vo vi ν' : ℝ} (hν : 0 < ν) (h1 : 0 < c + vo) (h2 : vi < c) : Doppler c ν vo vi ν' ↔ ν' = ν * ((c + vo) / (c - vi)) := by
  have h3 : 0 < c - vi := by linarith
  constructor
  · rintro ⟨L, t, ht, h⟩
    obtain ⟨p, e⟩ := h 0
    have k0 := ht 0; have k1 := ht 1
    push_cast at k0 k1
    have : t (0 + 1) - t 0 = (c - vi) / (ν * (c + vo)) := by
      rw [zero_add, eq_div_iff (by positivity)]
      have : (c + vo) * (t 1 - t 0) = (c - vi) * (1 / ν) := by linear_combination k1 - k0
      calc (t 1 - t 0) * (ν * (c + vo)) = ν * ((c + vo) * (t 1 - t 0)) := by ring
        _ = c - vi := by rw [this]; field_simp
    rw [e, this]; field_simp
  · rintro rfl
    refine ⟨0, fun n => (c - vi) * (n / ν) / (c + vo), fun n => by field_simp; ring, fun n => ?_⟩
    have : (c - vi) * ((n + 1 : ℕ) / ν) / (c + vo) - (c - vi) * (n / ν) / (c + vo) = (c - vi) / (ν * (c + vo)) := by push_cast; field_simp; ring
    simp only; rw [this]
    exact ⟨by positivity, by field_simp⟩
/-- pomozno -/
theorem dop_prica {c ν vo vi : ℝ} (hν : 0 < ν) (h1 : 0 < c + vo) (h2 : vi < c) : Doppler c ν vo vi (ν * ((c + vo) / (c - vi))) := (dop hν h1 h2).2 rfl

/-- Dopplerjev pojav: pri približevanju (hitrosti pozitivni) je frekvenca višja od oddane, pri oddaljevanju nižja; razdalja (L) ni pomembna.
trditev: UNI-ULFKKT-FIZ/valovanje#dopplerjev-pojav
besedilo: »**9. Dopplerjev pojav.** Naj izvir oddaja zvok s frekvenco $\nu$, hitrost zvoka glede na mirujoči zrak naj bo $c$. Če se opazovalec giblje proti izviru s hitrostjo $v_o$, izvir pa proti opazovalcu s hitrostjo $v_i < c$ (obe glede na zrak in vzdolž njune zveznice), opazovalec sliši frekvenco« -/
theorem dopplerjev_pojav (c ν vo vi ν' : ℝ) (hν : 0 < ν) (h1 : 0 < c + vo) (h2 : vi < c) (h : Doppler c ν vo vi ν') :
    0 < ν' ∧ (0 ≤ vo → 0 ≤ vi → 0 < vo + vi → ν < ν') ∧ (vo ≤ 0 → vi ≤ 0 → vo + vi < 0 → ν' < ν) := by
  have h3 : 0 < c - vi := by linarith
  rw [(dop hν h1 h2).1 h]
  refine ⟨by positivity, fun a b d => ?_, fun a b d => ?_⟩
  · have : 1 < (c + vo) / (c - vi) := by rw [one_lt_div h3]; linarith
    nlinarith
  · have : (c + vo) / (c - vi) < 1 := by rw [div_lt_one h3]; linarith
    nlinarith
example := dopplerjev_pojav 340 700 5 20 _ (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Iz srečevanja opazovalca s frontami sledi ν' = ν(c + vₒ)/(c − vᵢ).
trditev: UNI-ULFKKT-FIZ/valovanje#doppler-formula
besedilo: »$$\nu' = \nu\,\frac{c + v_o}{c - v_i}.$$« -/
theorem doppler_formula (c ν vo vi ν' : ℝ) (hν : 0 < ν) (h1 : 0 < c + vo) (h2 : vi < c) (h : Doppler c ν vo vi ν') :
    ν' = ν * ((c + vo) / (c - vi)) := (dop hν h1 h2).1 h
example := doppler_formula 340 700 5 20 _ (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Izpeljava: zaporedni fronti pred izvirom sta (legi ob istem času t) narazen λ' = (c − vᵢ)/ν; z relativno hitrostjo c + vₒ je ν' = (c + vₒ)/λ'.
Gibanje izvira spremeni λ', gibanje opazovalca ne; pri mirujočem izviru je λ' = c/ν.
trditev: UNI-ULFKKT-FIZ/valovanje#doppler-izpeljava
besedilo: »*Izpeljava:* izvir odda fronto vsako periodo $1/\nu$ in se medtem premakne za $v_i/\nu$, zato je razmik front pred njim $\lambda' = (c - v_i)/\nu$. Opazovalec jih srečuje z relativno hitrostjo $c + v_o$, torej s frekvenco $\nu' = (c + v_o)/\lambda'$. Pri oddaljevanju vstavimo negativni hitrosti (opazovalec se mora oddaljevati počasneje od zvoka, sicer ga fronte ne dohitijo). Gibanje izvira zgosti ali razredči valovne fronte (spremeni valovno dolžino), gibanje opazovalca pa spremeni, kako pogosto fronte srečuje. Ko je hitrost« -/
theorem doppler_izpeljava (c ν vo vi ν' lam' t : ℝ) (n : ℕ) (hν : 0 < ν) (h1 : 0 < c + vo) (h2 : vi < c) (h : Doppler c ν vo vi ν')
    (hl : lam' = (vi * (n / ν) + c * (t - n / ν)) - (vi * ((n + 1) / ν) + c * (t - (n + 1) / ν))) :
    lam' = (c - vi) / ν ∧ ν' = (c + vo) / lam' ∧ (vi = 0 → lam' = c / ν) := by
  have h3 : 0 < c - vi := by linarith
  have e : lam' = (c - vi) / ν := by rw [hl]; field_simp; ring
  exact ⟨e, by rw [e, (dop hν h1 h2).1 h]; field_simp, fun h => by rw [e, h, sub_zero]⟩
example := doppler_izpeljava 340 700 5 20 _ _ 9 3 (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num)) rfl

/-! ## Primer 1: kitarska struna -/

/-- Stoječe valovanje X(x) cos(2πνt), ki zadošča Newtonovemu zakonu za struno, je nihanje s hitrostjo √(F/μ).
pomozno -/
theorem str_nacin {μ F ν : ℝ} {X : ℝ → ℝ} {st stt sx sxx : ℝ → ℝ → ℝ} (hμ : 0 < μ) (hF : 0 < F) (hν : 0 < ν) (hX : ∃ x, X x ≠ 0)
    (h : Struna μ F (fun x t => X x * cos (2 * π * ν * t)) st stt sx sxx) : Nacin (√(F / μ)) ν X (fun x => sx x 0) (fun x => sxx x 0) := by
  have h1 : ∀ x, HasDerivAt X (sx x 0) x := fun x => by simpa using h.hx x 0
  have e1 : ∀ x t, sx x t = sx x 0 * cos (2 * π * ν * t) := fun x t => (h.hx x t).unique ((h1 x).mul_const _)
  have e2 : ∀ x t, sxx x t = sxx x 0 * cos (2 * π * ν * t) := fun x t => (h.hxx x t).unique (by
    rw [show (fun x => sx x t) = fun x => sx x 0 * cos (2 * π * ν * t) from funext fun x => e1 x t]; exact (h.hxx x 0).mul_const _)
  have e3 : ∀ x t, st x t = X x * (-(2 * π * ν) * sin (2 * π * ν * t)) := fun x t => (h.ht x t).unique
    (HasDerivAt.const_mul (X x) (by simpa using odk 1 (2 * π * ν) 0 t))
  have e4 : ∀ x t, stt x t = -(2 * π * ν) ^ 2 * X x * cos (2 * π * ν * t) := fun x t => (h.htt x t).unique (by
    rw [show (fun t => st x t) = fun t => X x * (-(2 * π * ν) * sin (2 * π * ν * t)) from funext fun t => e3 x t]
    exact ((by simpa using ods (-(2 * π * ν)) (2 * π * ν) 0 t : HasDerivAt (fun t => -(2 * π * ν) * sin (2 * π * ν * t))
      (-(2 * π * ν * (2 * π * ν)) * cos (2 * π * ν * t)) t).const_mul (X x)).congr_deriv (by ring))
  exact ⟨hν, h1, fun x => h.hxx x 0, fun x t => by rw [← e4, ← e2]; exact valovna_enacba μ F _ _ _ _ _ hμ hF h x t, hX⟩
/-- pomozno -/
theorem str_nacin_prica : Struna 1 4 (fun x t => 1 * sin (1 * x + 0) * cos (2 * π * (1 / π) * t)) (fun x t => sin x * (-2 * sin (2 * t)))
    (fun x t => sin x * (-4 * cos (2 * t))) (fun x t => cos x * cos (2 * t)) (fun x t => -sin x * cos (2 * t)) := by
  have hp := pi_pos.ne'
  have e : (fun x t => 1 * sin (1 * x + 0) * cos (2 * π * (1 / π) * t)) = fun x t => sin x * cos (2 * t) := by
    funext x t; rw [show 2 * π * (1 / π) = 2 by field_simp]; simp
  rw [e]
  refine ⟨⟨fun x t => ?_, fun x t => ?_, fun x t => (hasDerivAt_sin x).mul_const _, fun x t => (hasDerivAt_cos x).mul_const _⟩, fun t => by fun_prop, fun t a b => ?_⟩
  · exact HasDerivAt.const_mul (sin x) (by simpa using odk 1 2 0 t)
  · exact ((by simpa using ods (-2) 2 0 t : HasDerivAt (fun t => -2 * sin (2 * t)) (-(2 * 2) * cos (2 * t)) t).const_mul (sin x)).congr_deriv (by ring)
  · rw [mul_sub]
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => 4 * (cos x * cos (2 * t))) (fun x _ => ?_) (by apply Continuous.intervalIntegrable; fun_prop)
    exact (((hasDerivAt_cos x).mul_const (cos (2 * t))).const_mul 4).congr_deriv (by ring)

/-- Struna, vpeta na obeh koncih, ki niha kot X(x) cos(2πνt) po Newtonovem zakonu, ima c = √(F/μ) in ν = n·c/(2l).
trditev: UNI-ULFKKT-FIZ/valovanje#struna-obrazca
besedilo: »$c = \sqrt{F/\mu}$, $\nu_n = n\,\dfrac{c}{2l}$« -/
theorem struna_obrazca (μ F l ν : ℝ) (X : ℝ → ℝ) (st stt sx sxx : ℝ → ℝ → ℝ) (hμ : 0 < μ) (hF : 0 < F) (hl : 0 < l) (hν : 0 < ν) (hX : ∃ x, X x ≠ 0)
    (h : Struna μ F (fun x t => X x * cos (2 * π * ν * t)) st stt sx sxx) (h0 : X 0 = 0) (h1 : X l = 0) : ∃ n : ℕ, 1 ≤ n ∧ ν = n * (√(F / μ) / (2 * l)) :=
  (vpeta (Real.sqrt_pos.2 (by positivity)) hl ν).1 ⟨X, _, _, str_nacin hμ hF hν hX h, h0, h1⟩
example := struna_obrazca 1 4 π (1 / π) _ _ _ _ _ (by norm_num) (by norm_num) (by positivity) (by positivity) ⟨π / 2, by simp⟩ str_nacin_prica (by simp) (by simp)

/-- pomozno -/
theorem k1 {c : ℝ} (hc : c = √(120 / 4.0e-3)) : 173.205 < c ∧ c < 173.206 := by
  rw [hc]; exact koren_med (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: c = √(120/(4,0·10⁻³)) = √30 000 ≈ 173 m/s.
trditev: UNI-ULFKKT-FIZ/valovanje#kitara-hitrost
besedilo: »Hitrost določata sila in dolžinska gostota strune: $c = \sqrt{120\,\mathrm{N}/4{,}0 \cdot 10^{-3}\,\mathrm{kg/m}} = \sqrt{30\,000}\,\mathrm{m/s} \approx 173\,\mathrm{m/s}$.« -/
theorem kitara_hitrost (c μ F : ℝ) (hμ : μ = 4.0 * 1e-3) (hF : F = 120) (hc : c = √(F / μ)) : c = √30000 ∧ |c - 173| < 0.5 := by
  have e : c = √(120 / 4.0e-3) := by rw [hc, hF, hμ]; norm_num
  obtain ⟨h1, h2⟩ := k1 e
  exact ⟨by rw [e]; norm_num, med (by linarith) (by linarith)⟩
example := kitara_hitrost _ _ _ rfl rfl rfl

/-- Primer 1, korak 2: osnovna frekvenca c/(2·0,65) ≈ 133 Hz, valovna dolžina 1,30 m; vozla sta le na koncih.
trditev: UNI-ULFKKT-FIZ/valovanje#kitara-osnovna
besedilo: »Pri osnovnem nihanju sta vozla le na koncih: $\nu_1 = 173{,}2\,\mathrm{m/s}/(2 \cdot 0{,}65\,\mathrm{m}) \approx 133\,\mathrm{Hz}$; valovna dolžina je $\lambda_1 = 2l = 1{,}30\,\mathrm{m}$.« -/
theorem kitara_osnovna (c ν₁ : ℝ) (hc : c = √(120 / 4.0e-3)) (h : Osnovna (Vpeta c 0.65) ν₁) :
    ν₁ = c / (2 * 0.65) ∧ |ν₁ - 133| < 0.5 ∧ c / ν₁ = 1.30 := by
  obtain ⟨h1, h2⟩ := k1 hc
  have c0 : 0 < c := by linarith
  have e := h.unique (vpeta12 c0 (by norm_num : (0 : ℝ) < 0.65)).1
  refine ⟨e, by rw [e]; exact med_del (by norm_num) (by linarith) (by linarith), by rw [e]; field_simp; norm_num⟩
/-- pomozno -/
theorem c_poz : (0 : ℝ) < √(120 / 4.0e-3) := by have := (k1 rfl).1; linarith
example := kitara_osnovna _ _ rfl ((vpeta12 c_poz (by norm_num)).1)

/-- Primer 1, korak 3: ν₂ = 2ν₁ ≈ 266 Hz; pri vsakem nihanju s to frekvenco je vozel tudi na sredini strune.
trditev: UNI-ULFKKT-FIZ/valovanje#kitara-druga
besedilo: »$\nu_2 = 2\nu_1 \approx 266\,\mathrm{Hz}$; struna ima takrat vozel tudi na sredini.« -/
theorem kitara_druga (c ν₁ ν₂ : ℝ) (hc : c = √(120 / 4.0e-3)) (h : Osnovna (Vpeta c 0.65) ν₁) (h' : Druga (Vpeta c 0.65) ν₂) :
    ν₂ = 2 * ν₁ ∧ |ν₂ - 266| < 0.5 ∧ ∀ X X₁ X₂, Nacin c ν₂ X X₁ X₂ → X 0 = 0 → X (0.65 / 2) = 0 := by
  obtain ⟨h1, h2⟩ := k1 hc
  have c0 : 0 < c := by linarith
  have e := h.unique (vpeta12 c0 (by norm_num : (0 : ℝ) < 0.65)).1
  have e' := druga_en h' (vpeta12 c0 (by norm_num : (0 : ℝ) < 0.65)).2
  refine ⟨by rw [e, e'], by rw [e', ← mul_div_assoc]; exact med_del (by norm_num) (by linarith) (by linarith), fun X X₁ X₂ hX h0 => ?_⟩
  rw [(nacin_res c0 hX _).1, h0, e', show 2 * π * (2 * (c / (2 * 0.65))) / c * (0.65 / 2) = π by field_simp, sin_pi]; ring
example := kitara_druga _ _ _ rfl ((vpeta12 c_poz (by norm_num)).1) ((vpeta12 c_poz (by norm_num)).2)

/-! ## Primer 2: zaprta piščal -/

/-- Hitrost zvoka iz adiabatnega stiskanja in lastne frekvence zaprte piščali: ν = (2n − 1)·√(κRT/M)/(4l).
trditev: UNI-ULFKKT-FIZ/valovanje#piscal-obrazca
besedilo: »$c = \sqrt{\kappa RT/M}$, zaprta piščal: $\nu_n = (2n - 1)\,\dfrac{c}{4l}$« -/
theorem piscal_obrazca (p : ℝ → ℝ) (κ C V R T M ρ c l ν : ℝ) (h : ∀ V, 0 < V → p V * V ^ κ = C) (hV : 0 < V) (hp : 0 < p V) (hρ : ρ = p V * M / (R * T))
    (hc : c = √(-V * deriv p V / ρ)) (c0 : 0 < c) (hl : 0 < l) :
    c = √(κ * R * T / M) ∧ (Zaprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = (2 * n - 1) * (√(κ * R * T / M) / (4 * l))) := by
  have e : c = √(κ * R * T / M) := hc.trans (hitrost_zvoka p κ C V R T M ρ h hV hp hρ)
  exact ⟨e, by rw [← e]; exact zaprta c0 hl ν⟩
example := piscal_obrazca _ 1.4 5 1 8.314 300 0.029 _ _ 0.5 172 adiabata_prica (by norm_num) (by simp) rfl rfl
  (by rw [hitrost_zvoka _ 1.4 5 1 8.314 300 0.029 _ adiabata_prica (by norm_num) (by simp) rfl]; positivity) (by norm_num)

/-- Primer 2, korak 1: pri 20 °C = 293,15 K je hitrost zvoka v zraku okoli 343 m/s.
trditev: UNI-ULFKKT-FIZ/valovanje#piscal-hitrost
besedilo: »Zvok v zraku je adiabaten, temperatura je v kelvinih: $c = \sqrt{1{,}4 \cdot 8{,}314 \cdot 293{,}15/0{,}029}\,\mathrm{m/s} \approx 343\,\mathrm{m/s}$.« -/
theorem piscal_hitrost (c T : ℝ) (hT : T = 20 + 273.15) (hc : c = zvok 1.4 8.314 T 0.029) : c = √(1.4 * 8.314 * 293.15 / 0.029) ∧ |c - 343| < 0.5 := by
  have e : c = zvok 1.4 8.314 293.15 0.029 := by rw [hc, hT]; norm_num
  exact ⟨e, by rw [e]; exact med (by linarith [zvok20.1]) (by linarith [zvok20.2])⟩
example := piscal_hitrost _ _ rfl rfl

/-- pomozno -/
theorem zv0 : 0 < zvok 1.4 8.314 293.15 0.029 := by linarith [zvok20.1]

/-- Primer 2, korak 2: osnovno nihanje ima λ₁ = 4l = 2,0 m in frekvenco okoli 172 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#piscal-osnovna
besedilo: »Osnovno nihanje: na dolžino gre četrtina valovne dolžine, $\lambda_1 = 4l = 2{,}0\,\mathrm{m}$, zato $\nu_1 = 343\,\mathrm{m/s}/2{,}0\,\mathrm{m} \approx 172\,\mathrm{Hz}$.« -/
theorem piscal_osnovna (c ν₁ : ℝ) (hc : c = zvok 1.4 8.314 293.15 0.029) (h : Osnovna (Zaprta c 0.50) ν₁) :
    c / ν₁ = 4 * 0.50 ∧ c / ν₁ = 2.0 ∧ ν₁ = c / 2.0 ∧ |ν₁ - 172| < 0.5 := by
  obtain ⟨h1, h2⟩ := zvok20
  rw [← hc] at h1 h2
  have c0 : 0 < c := by linarith
  have e := h.unique (zaprta12 c0 (by norm_num : (0 : ℝ) < 0.50)).1
  have e2 : ν₁ = c / 2.0 := by rw [e]; norm_num
  exact ⟨by rw [e]; field_simp, by rw [e2]; field_simp, e2, by rw [e2]; exact med_del (by norm_num) (by linarith) (by linarith)⟩
example := piscal_osnovna _ _ rfl ((zaprta12 zv0 (by norm_num)).1)

/-- Primer 2, korak 3: druga lastna frekvenca ima l = 3λ/4, je 3ν₁ ≈ 515 Hz; 2ν₁ ni lastna frekvenca zaprte piščali.
trditev: UNI-ULFKKT-FIZ/valovanje#piscal-druga
besedilo: »Naslednje lastno nihanje ima $l = 3\lambda/4$, torej $\nu_2 = 3\nu_1 \approx 515\,\mathrm{Hz}$. Frekvence $2\nu_1$ zaprta piščal nima.« -/
theorem piscal_druga (c ν₁ ν₂ : ℝ) (hc : c = zvok 1.4 8.314 293.15 0.029) (h : Osnovna (Zaprta c 0.50) ν₁) (h' : Druga (Zaprta c 0.50) ν₂) :
    0.50 = 3 * (c / ν₂) / 4 ∧ ν₂ = 3 * ν₁ ∧ |ν₂ - 515| < 0.5 ∧ ¬Zaprta c 0.50 (2 * ν₁) := by
  obtain ⟨h1, h2⟩ := zvok20
  rw [← hc] at h1 h2
  have c0 : 0 < c := by linarith
  have l0 : (0 : ℝ) < 0.50 := by norm_num
  have e := h.unique (zaprta12 c0 l0).1
  have e' := druga_en h' (zaprta12 c0 l0).2
  refine ⟨by rw [e']; field_simp, by rw [e, e'], by rw [e', ← mul_div_assoc]; exact med_del (by norm_num) (by linarith) (by linarith), fun hh => ?_⟩
  rw [e] at hh
  have := ((zaprta_piscal c 0.50 c0 l0).2.2 2).1 (by exact_mod_cast hh)
  exact absurd this (by decide)
example := piscal_druga _ _ _ rfl ((zaprta12 zv0 (by norm_num)).1) ((zaprta12 zv0 (by norm_num)).2)

/-! ## Primer 3: rešilni avto -/

/-- Mirujoč opazovalec: pri približevanju je ν·c/(c − vᵢ), pri oddaljevanju ν·c/(c + vᵢ); splošno ν(c + vₒ)/(c − vᵢ) = (c + vₒ)/λ'.
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-obrazci
besedilo: »Mirujoč opazovalec: $\nu_\mathrm{p} = \nu\,\dfrac{c}{c - v_i}$, $\nu_\mathrm{o} = \nu\,\dfrac{c}{c + v_i}$; splošno $\nu' = \nu\,\dfrac{c + v_o}{c - v_i}$, $\lambda' =« -/
theorem resilec_obrazci (c ν v vo νp νo νk : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < c) (h2 : 0 < c + vo) (hp : Doppler c ν 0 v νp) (ho : Doppler c ν 0 (-v) νo)
    (hk : Doppler c ν vo v νk) : νp = ν * (c / (c - v)) ∧ νo = ν * (c / (c + v)) ∧ νk = ν * ((c + vo) / (c - v)) ∧ νk = (c + vo) / ((c - v) / ν) := by
  have k := (dop hν h2 h1).1 hk
  have h3 : 0 < c - v := by linarith
  refine ⟨by rw [(dop hν (by linarith) h1).1 hp, add_zero], ?_, k, by rw [k]; field_simp⟩
  rw [(dop hν (by linarith) (by linarith)).1 ho, add_zero, sub_neg_eq_add]
example := resilec_obrazci 340 700 20 6 _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))
  (dop_prica (by norm_num) (by norm_num) (by norm_num)) (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Iz slišanih 760 Hz in 650 Hz sledita hitrost avtomobila in frekvenca sirene.
pomozno -/
theorem p3 {ν v : ℝ} (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < 340) (hp : Doppler 340 ν 0 v 760) (ho : Doppler 340 ν 0 (-v) 650) :
    v = 340 * (110 / 1410) ∧ ν = 760 * (340 - v) / 340 ∧ ν = 650 * (340 + v) / 340 := by
  have a := (dop hν (by norm_num) h1).1 hp
  have b := (dop hν (by norm_num) (by linarith)).1 ho
  rw [add_zero] at a b; rw [sub_neg_eq_add] at b
  have h3 : 0 < 340 - v := by linarith
  have h4 : 0 < 340 + v := by linarith
  have a' : 760 * (340 - v) = ν * 340 := by rw [a]; field_simp
  have b' : 650 * (340 + v) = ν * 340 := by rw [b]; field_simp
  exact ⟨by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem p3_prica : Doppler 340 (760 * (340 - 340 * (110 / 1410)) / 340) 0 (340 * (110 / 1410)) 760 ∧
    Doppler 340 (760 * (340 - 340 * (110 / 1410)) / 340) 0 (-(340 * (110 / 1410))) 650 :=
  ⟨(dop (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num), (dop (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)⟩

/-- Primer 3, korak 1: v razmerju frekvenc neznana ν odpade, ν_p/ν_o = (c + vᵢ)/(c − vᵢ).
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-razmerje
besedilo: »Delimo enačbi, da se znebimo neznane $\nu$: $\dfrac{\nu_\mathrm{p}}{\nu_\mathrm{o}} = \dfrac{c + v_i}{c - v_i}$.« -/
theorem resilec_razmerje (c ν v νp νo : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < c) (hp : Doppler c ν 0 v νp) (ho : Doppler c ν 0 (-v) νo) :
    νp / νo = (c + v) / (c - v) := by
  have h3 : 0 < c - v := by linarith
  have h4 : 0 < c + v := by linarith
  have h5 : 0 < c := by linarith
  rw [(dop hν (by linarith) h1).1 hp, (dop hν (by linarith) (by linarith)).1 ho, add_zero, sub_neg_eq_add]
  field_simp
example := resilec_razmerje 340 700 20 _ _ (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))
  (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Primer 3, korak 2: vᵢ = c(ν_p − ν_o)/(ν_p + ν_o) = 340·110/1410 ≈ 26,5 m/s (okoli 95 km/h).
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-hitrost
besedilo: »Rešimo za $v_i$: $\nu_\mathrm{p}(c - v_i) = \nu_\mathrm{o}(c + v_i)$, torej $v_i = c\,\dfrac{\nu_\mathrm{p} - \nu_\mathrm{o}}{\nu_\mathrm{p} + \nu_\mathrm{o}} = 340\,\mathrm{m/s} \cdot \dfrac{110}{1410} \approx 26{,}5\,\mathrm{m/s}$.« -/
theorem resilec_hitrost (ν v : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < 340) (hp : Doppler 340 ν 0 v 760) (ho : Doppler 340 ν 0 (-v) 650) :
    760 * (340 - v) = 650 * (340 + v) ∧ v = 340 * ((760 - 650) / (760 + 650)) ∧ v = 340 * (110 / 1410) ∧ |v - 26.5| < 0.05 ∧ |v * 3.6 - 95| < 0.5 := by
  have e := (p3 hν hv h1 hp ho).1
  exact ⟨by rw [e]; norm_num, by rw [e]; norm_num, e, by rw [e, abs_lt]; norm_num, by rw [e, abs_lt]; norm_num⟩
example := resilec_hitrost _ _ (by norm_num) (by norm_num) (by norm_num) p3_prica.1 p3_prica.2

/-- Primer 3, korak 3: frekvenca sirene ν = ν_p(c − vᵢ)/c ≈ 701 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-sirena
besedilo: »Frekvenca sirene: $\nu = \nu_\mathrm{p}\,(c - v_i)/c = 760\,\mathrm{Hz} \cdot 313{,}5/340 \approx 701\,\mathrm{Hz}$.« -/
theorem resilec_sirena (ν v : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < 340) (hp : Doppler 340 ν 0 v 760) (ho : Doppler 340 ν 0 (-v) 650) :
    ν = 760 * (340 - v) / 340 ∧ |340 - v - 313.5| < 0.05 ∧ |ν - 701| < 0.5 := by
  obtain ⟨e, e1, -⟩ := p3 hν hv h1 hp ho
  exact ⟨e1, by rw [e, abs_lt]; norm_num, by rw [e1, e, abs_lt]; norm_num⟩
example := resilec_sirena _ _ (by norm_num) (by norm_num) (by norm_num) p3_prica.1 p3_prica.2

/-- Primer 3, korak 4: druga enačba da isto frekvenco, ν_o(c + vᵢ)/c ≈ 701 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-preizkus
besedilo: »Preizkus z drugo enačbo: $\nu = \nu_\mathrm{o}\,(c + v_i)/c = 650\,\mathrm{Hz} \cdot 366{,}5/340 \approx 701\,\mathrm{Hz}$ ✓.« -/
theorem resilec_preizkus (ν v : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < 340) (hp : Doppler 340 ν 0 v 760) (ho : Doppler 340 ν 0 (-v) 650) :
    ν = 650 * (340 + v) / 340 ∧ |340 + v - 366.5| < 0.05 ∧ |650 * (340 + v) / 340 - 701| < 0.5 := by
  obtain ⟨e, -, e1⟩ := p3 hν hv h1 hp ho
  exact ⟨e1, by rw [e, abs_lt]; norm_num, by rw [e, abs_lt]; norm_num⟩
example := resilec_preizkus _ _ (by norm_num) (by norm_num) (by norm_num) p3_prica.1 p3_prica.2

/-- Primer 3, korak 5: kolesar srečuje fronte z razmikom λ' = 340/760 m ≈ 0,447 m z relativno hitrostjo 346 m/s, zato sliši okoli 773 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#resilec-kolesar
besedilo: »Kolesar je pred avtom, kjer je valovna dolžina skrajšana: $\lambda' = (c - v_i)/\nu = c/\nu_\mathrm{p} = 340/760\,\mathrm{m} \approx 0{,}447\,\mathrm{m}$. Fronte srečuje z relativno hitrostjo $c + v_o = 346\,\mathrm{m/s}$, zato $\nu_\mathrm{k} = (c + v_o)/\lambda' = 346 \cdot 760/340\,\mathrm{Hz} \approx 773\,\mathrm{Hz}$.« -/
theorem resilec_kolesar (ν v νk : ℝ) (hν : 0 < ν) (hv : 0 ≤ v) (h1 : v < 340) (hp : Doppler 340 ν 0 v 760) (ho : Doppler 340 ν 0 (-v) 650)
    (hk : Doppler 340 ν 6.0 v νk) : (340 - v) / ν = 340 / 760 ∧ |(340 / 760 : ℝ) - 0.447| < 0.0005 ∧ νk = (340 + 6.0) / ((340 - v) / ν) ∧
      νk = 346 * 760 / 340 ∧ |νk - 773| < 0.5 := by
  obtain ⟨e, e1, -⟩ := p3 hν hv h1 hp ho
  have h3 : 0 < 340 - v := by linarith
  have l : (340 - v) / ν = 340 / 760 := by rw [e1]; field_simp
  have k : νk = (340 + 6.0) / ((340 - v) / ν) := by rw [(dop hν (by norm_num) h1).1 hk]; field_simp
  have k' : νk = 346 * 760 / 340 := by rw [k, l]; norm_num
  exact ⟨l, by rw [abs_lt]; norm_num, k, k', by rw [k', abs_lt]; norm_num⟩
example := resilec_kolesar _ _ _ (by norm_num) (by norm_num) (by norm_num) p3_prica.1 p3_prica.2 (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-! ## Primer 4: ukulele -/

/-- pomozno -/
theorem str_F {F μ c : ℝ} (hμ : 0 < μ) (hF : 0 ≤ F) (h : c = √(F / μ)) : F = μ * c ^ 2 := by
  rw [h, Real.sq_sqrt (by positivity)]; field_simp

/-- Osnovna frekvenca strune je c/(2l), sila F = μc²; pri isti struni je zato F' : F = (ν₁' : ν₁)².
trditev: UNI-ULFKKT-FIZ/valovanje#ukulele-obrazci
besedilo: »$\nu_1 = \dfrac{c}{2l}$, $c = \sqrt{F/\mu}$, torej $F = \mu c^2$ in $F \propto \nu_1^2$« -/
theorem ukulele_obrazci (F F' μ c c' l ν ν' : ℝ) (hμ : 0 < μ) (hF : 0 < F) (hF' : 0 < F') (hl : 0 < l) (hc : c = √(F / μ)) (hc' : c' = √(F' / μ))
    (h : Osnovna (Vpeta c l) ν) (h' : Osnovna (Vpeta c' l) ν') : ν = c / (2 * l) ∧ F = μ * c ^ 2 ∧ F = 4 * μ * l ^ 2 * ν ^ 2 ∧ F' / F = (ν' / ν) ^ 2 := by
  have c0 : 0 < c := by rw [hc]; positivity
  have c0' : 0 < c' := by rw [hc']; positivity
  have e := h.unique (vpeta12 c0 hl).1; have e' := h'.unique (vpeta12 c0' hl).1
  have f := str_F hμ hF.le hc; have f' := str_F hμ hF'.le hc'
  refine ⟨e, f, by rw [f, e]; field_simp; norm_num, by rw [e, e', f, f']; field_simp⟩
example := ukulele_obrazci 4 9 1 _ _ 1 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl ((vpeta12 (by positivity) (by norm_num)).1)
  ((vpeta12 (by positivity) (by norm_num)).1)

/-- pomozno -/
theorem p4 {c : ℝ} (hc : 0 < c) (h : Osnovna (Vpeta c 0.35) 440) : c = 308 := by
  have e := h.unique (vpeta12 hc (by norm_num)).1
  field_simp at e; norm_num at e; linarith
/-- pomozno -/
theorem p4_prica : Osnovna (Vpeta 308 0.35) 440 := by
  have := (vpeta12 (c := 308) (l := 0.35) (by norm_num) (by norm_num)).1; norm_num at this ⊢; exact this

/-- Primer 4, korak 1: pri osnovnem nihanju je λ₁ = c/ν₁ = 2l = 0,70 m.
trditev: UNI-ULFKKT-FIZ/valovanje#ukulele-valovna
besedilo: »Struna je vpeta na obeh koncih, zato je pri osnovnem nihanju na njej pol valovne dolžine: $\lambda_1 = 2l = 0{,}70\,\mathrm{m}$.« -/
theorem ukulele_valovna (c ν₁ : ℝ) (hc : 0 < c) (h : Osnovna (Vpeta c 0.35) ν₁) : 0.35 = 1 / 2 * (c / ν₁) ∧ c / ν₁ = 2 * 0.35 ∧ c / ν₁ = 0.70 := by
  have e : c / ν₁ = 2 * 0.35 := by rw [h.unique (vpeta12 hc (by norm_num)).1]; field_simp
  exact ⟨by rw [e]; norm_num, e, by rw [e]; norm_num⟩
example := ukulele_valovna 308 440 (by norm_num) p4_prica

/-- Primer 4, korak 2: c = λ₁ν₁ = 0,70·440 m/s = 308 m/s.
trditev: UNI-ULFKKT-FIZ/valovanje#ukulele-hitrost
besedilo: »Hitrost valovanja dobimo iz frekvence in valovne dolžine: $c = \lambda_1\nu_1 = 0{,}70 \cdot 440\,\mathrm{m/s} = 308\,\mathrm{m/s}$.« -/
theorem ukulele_hitrost (c : ℝ) (hc : 0 < c) (h : Osnovna (Vpeta c 0.35) 440) : c = 0.70 * 440 ∧ c = 308 := by
  have e := p4 hc h
  exact ⟨by rw [e]; norm_num, e⟩
example := ukulele_hitrost 308 (by norm_num) p4_prica

/-- Primer 4, korak 3: iz c = √(F/μ) sledi F = μc², tu μ·308².
trditev: UNI-ULFKKT-FIZ/valovanje#ukulele-sila
besedilo: »Zdaj ti: iz $c = \sqrt{F/\mu}$ izrazi in izračunaj silo $F$.« -/
theorem ukulele_sila (c F μ : ℝ) (hμ : 0 < μ) (hF : 0 < F) (hc : c = √(F / μ)) (h : Osnovna (Vpeta c 0.35) 440) : F = μ * c ^ 2 ∧ F = μ * 308 ^ 2 := by
  have f := str_F hμ hF.le hc
  exact ⟨f, by rw [← p4 (by rw [hc]; positivity) h]; exact f⟩
/-- pomozno -/
theorem p4c {μ : ℝ} (hμ : 0 < μ) : √(μ * 308 ^ 2 / μ) = 308 := koren_je (by norm_num) (by field_simp)
example := ukulele_sila 308 (4.0e-4 * 308 ^ 2) 4.0e-4 (by norm_num) (by norm_num) ((p4c (by norm_num)).symm) p4_prica

/-- Primer 4, rešitev: F ≈ 37,9 N; za 1,059-krat višjo frekvenco je F' = 1,059²·F ≈ 42,6 N, to je približno 12 % več.
trditev: UNI-ULFKKT-FIZ/valovanje#ukulele-odgovor
besedilo: »$F = \mu c^2 = 4{,}0 \cdot 10^{-4}\,\mathrm{kg/m} \cdot (308\,\mathrm{m/s})^2 \approx 37{,}9\,\mathrm{N}$. Ker je $\nu_1 \propto \sqrt{F}$, je $F \propto \nu_1^2$: $1{,}059^2 \approx 1{,}12$, zato mora silo povečati za približno $12\,\%$ (na okoli $42{,}6\,\mathrm{N}$).« -/
theorem ukulele_odgovor (c c' F F' : ℝ) (hF : 0 < F) (hF' : 0 < F') (hc : c = √(F / 4.0e-4)) (hc' : c' = √(F' / 4.0e-4))
    (h : Osnovna (Vpeta c 0.35) 440) (h' : Osnovna (Vpeta c' 0.35) (1.059 * 440)) :
    F = 4.0e-4 * 308 ^ 2 ∧ |F - 37.9| < 0.05 ∧ F' / F = 1.059 ^ 2 ∧ |(1.059 : ℝ) ^ 2 - 1.12| < 0.005 ∧ |(F' - F) / F * 100 - 12| < 0.5 ∧ |F' - 42.6| < 0.05 := by
  have f := (ukulele_sila c F 4.0e-4 (by norm_num) hF hc h).2
  have g := (ukulele_obrazci F F' 4.0e-4 c c' 0.35 _ _ (by norm_num) hF hF' (by norm_num) hc hc' h h').2.2.2
  have g' : F' / F = 1.059 ^ 2 := by rw [g]; norm_num
  have g2 : F' = 1.059 ^ 2 * F := by rw [← g']; field_simp
  refine ⟨f, by rw [f, abs_lt]; norm_num, g', by rw [abs_lt]; norm_num, ?_, by rw [g2, f, abs_lt]; norm_num⟩
  rw [sub_div, g', div_self hF.ne', abs_lt]; norm_num
example := ukulele_odgovor 308 (1.059 * 308) (4.0e-4 * 308 ^ 2) (4.0e-4 * (1.059 * 308) ^ 2) (by norm_num) (by norm_num) ((p4c (by norm_num)).symm)
  ((koren_je (by norm_num) (by norm_num)).symm) p4_prica (by
    rw [show (1.059 * 440 : ℝ) = 1.059 * 308 / (2 * 0.35) by norm_num]; exact (vpeta12 (by norm_num) (by norm_num)).1)

/-! ## Pogoste napake in povzetek -/

/-- Hitrost širjenja λν = ω/k ni hitrost delca: ta niha med −ωs₀ in ωs₀, delec pa ostane na razdalji največ s₀ od svoje lege in se po t₀ vrne;
pri dovolj majhni amplitudi (ks₀ < 1) je največja hitrost delca manjša od c.
trditev: UNI-ULFKKT-FIZ/valovanje#napaka-hitrost
besedilo: »**Hitrost valovanja in hitrost delcev.** $c = \lambda\nu$ je hitrost širjenja motnje; delci le nihajo okoli svojih leg. Pri zvoku zrak ne »potuje« od izvira do ušesa.« -/
theorem napaka_hitrost (s₀ k w lam t₀ x : ℝ) (v : ℝ → ℝ) (hs : 0 < s₀) (hk : 0 < k) (hw : 0 < w) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w x t) t₀) (hv : ∀ t, HasDerivAt (fun t => val s₀ k w x t) (v t) t) :
    lam * (1 / t₀) = w / k ∧ IsGreatest (Set.range fun t => |v t|) (w * s₀) ∧ (∀ t, |val s₀ k w x t| ≤ s₀ ∧ val s₀ k w x (t + t₀) = val s₀ k w x t) ∧
      (k * s₀ < 1 → w * s₀ < lam * (1 / t₀)) := by
  have hp := pi_pos
  have e : lam * (1 / t₀) = w / k := by
    rw [per_en ht (val_per hs.ne' hk hw x 0).2, per_en hl (val_per hs.ne' hk hw x 0).1]; field_simp
  have ev : v = fun t => -(w * s₀) * cos (k * x - w * t) := funext fun t => (hv t).unique ((val_odv s₀ k w).ht x t)
  refine ⟨e, ⟨⟨k * x / w, ?_⟩, ?_⟩, fun t => ⟨?_, ht.1.2 t⟩, fun h => ?_⟩
  · simp only [ev]
    rw [show k * x - w * (k * x / w) = 0 by field_simp; ring, cos_zero, mul_one, abs_neg, abs_of_pos (by positivity)]
  · rintro _ ⟨t, rfl⟩
    simp only [ev]; rw [abs_mul, abs_neg, abs_of_pos (by positivity : 0 < w * s₀)]
    nlinarith [abs_cos_le_one (k * x - w * t), mul_pos hw hs]
  · rw [val, abs_mul, abs_of_pos hs]; nlinarith [abs_sin_le_one (k * x - w * t)]
  · rw [e, lt_div_iff₀ hk]; nlinarith
example := napaka_hitrost 1 2 3 _ _ 0 _ (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).2) (fun t => (val_odv 1 2 3).ht 0 t)

/-- Povzetek: k = 2π/λ, ω = 2πν in c = λν = ω/k za s₀ sin(kx − ωt).
trditev: UNI-ULFKKT-FIZ/valovanje#povzetek-sinusno
besedilo: »Sinusno valovanje: $s = s_0\sin(kx - \omega t)$, $k = 2\pi/\lambda$, $\omega = 2\pi\nu$, $c = \lambda\nu = \omega/k$.« -/
theorem povzetek_sinusno (s₀ k w lam t₀ ν : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : ν = 1 / t₀) :
    k = 2 * π / lam ∧ w = 2 * π * ν ∧ lam * ν = w / k ∧ ∀ x t d, val s₀ k w (x + lam * ν * d) (t + d) = val s₀ k w x t := by
  have hp := pi_pos
  have e1 := per_en hl (val_per hs hk hw 0 0).1
  have e2 := per_en ht (val_per hs hk hw 0 0).2
  have e : lam * ν = w / k := by rw [hν, e1, e2]; field_simp
  refine ⟨by rw [e1]; field_simp, by rw [hν, e2]; field_simp, e, fun x t d => ?_⟩
  rw [val, val, e, show k * (x + w / k * d) - w * (t + d) = k * x - w * t by field_simp; ring]
example := povzetek_sinusno 1 2 3 _ _ _ (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).2) rfl

/-- Povzetek: struna zadošča valovni enačbi s c = √(F/μ), zvok v plinu ima c = √(κRT/M).
trditev: UNI-ULFKKT-FIZ/valovanje#povzetek-valovna-enacba
besedilo: »Valovna enačba $\partial^2s/\partial t^2 = c^2\,\partial^2s/\partial x^2$; struna $c = \sqrt{F/\mu}$, plin $c = \sqrt{\kappa RT/M}$.« -/
theorem povzetek_valovna_enacba (μ F : ℝ) (s st stt sx sxx : ℝ → ℝ → ℝ) (hμ : 0 < μ) (hF : 0 < F) (h : Struna μ F s st stt sx sxx)
    (p : ℝ → ℝ) (κ C V R T M ρ : ℝ) (hp : ∀ V, 0 < V → p V * V ^ κ = C) (hV : 0 < V) (h0 : 0 < p V) (hρ : ρ = p V * M / (R * T)) :
    (∀ x t, stt x t = √(F / μ) ^ 2 * sxx x t) ∧ √(-V * deriv p V / ρ) = √(κ * R * T / M) :=
  ⟨valovna_enacba μ F s st stt sx sxx hμ hF h, hitrost_zvoka p κ C V R T M ρ hp hV h0 hρ⟩
example := povzetek_valovna_enacba 1 4 _ _ _ _ _ (by norm_num) (by norm_num) (str_prica 3 1 4 1 2 (by norm_num)) _ 1.4 5 1 8.314 300 0.029 _ adiabata_prica
  (by norm_num) (by simp) rfl

/-- Povzetek: j = P/S, za točkast izvir P/(4πr²); L = 10·log₁₀(j/j₀) z j₀ = 10⁻¹² W/m², zato je na 10-krat večji razdalji raven 20 dB nižja.
trditev: UNI-ULFKKT-FIZ/valovanje#povzetek-jakost
besedilo: »Jakost $j = P/S$, točkast izvir $j = P/(4\pi r^2)$; raven $L = 10\,\mathrm{dB}\log_{10}(j/j_0)$, $j_0 = 10^{-12}\,\mathrm{W/m^2}$.« -/
theorem povzetek_jakost (P r : ℝ) (j : ℝ → ℝ) (hP : 0 < P) (hr : 0 < r) (h : Izvir P j) :
    j r = P / (4 * π * r ^ 2) ∧ raven (j r) = 10 * logb 10 (j r / 10 ^ (-12 : ℤ)) ∧ raven (j (10 * r)) = raven (j r) - 20 := by
  have hp := pi_pos
  have e := (tockast_izvir P j h r hr).1
  refine ⟨e, rfl, ?_⟩
  have h1 : 0 < j r := by rw [e]; positivity
  have h2 : j (10 * r) = 10⁻¹ ^ 2 * j r := by rw [e, (tockast_izvir P j h _ (by positivity)).1]; field_simp
  rw [h2, raven_krat (by norm_num) h1, logb_pow, logb_inv, logb_self_eq_one (by norm_num)]; norm_num; ring
example := povzetek_jakost 0.1 5 _ (by norm_num) (by norm_num) (izvir_prica 0.1)

/-- Povzetek: vozli stoječega valovanja so na razmiku λ/2; lastne frekvence strune in odprte piščali so nc/(2l), zaprte (2n − 1)c/(4l).
trditev: UNI-ULFKKT-FIZ/valovanje#povzetek-stojece
besedilo: »Stoječe valovanje $2s_0\sin kx\cos\omega t$: vozli na razmiku $\lambda/2$; struna in odprta piščal $\nu_n = nc/(2l)$, zaprta piščal $\nu_n = (2n - 1)c/(4l)$.« -/
theorem povzetek_stojece (s₀ k w lam c l : ℝ) (hs : 0 < s₀) (hk : 0 < k) (hw : 0 < w) (h : Perioda (fun x => val s₀ k w x 0) lam) (hc : 0 < c) (hl : 0 < l) :
    (∀ x, (∀ t, 2 * s₀ * sin (k * x) * cos (w * t) = 0) ↔ ∃ n : ℤ, x = n * (lam / 2)) ∧ (∀ ν, Vpeta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l))) ∧
      (∀ ν, Odprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = n * (c / (2 * l))) ∧ ∀ ν, Zaprta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = (2 * n - 1) * (c / (4 * l)) := by
  refine ⟨fun x => ?_, vpeta hc hl, odprta hc hl, zaprta hc hl⟩
  rw [← (vozli_in_hrbti s₀ k w lam hs hk hw h).2.1 x]; simp only [(stojece_valovanje s₀ k w x _).2.2]
example := povzetek_stojece 1 2 3 _ 340 0.5 (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  (by norm_num) (by norm_num)

/-- Povzetek: ν' = ν(c + vₒ)/(c − vᵢ), hitrosti pozitivne pri približevanju; pri oddaljevanju (−vₒ, −vᵢ) je ν(c − vₒ)/(c + vᵢ).
trditev: UNI-ULFKKT-FIZ/valovanje#povzetek-doppler
besedilo: »Dopplerjev pojav: $\nu' = \nu(c + v_o)/(c - v_i)$, hitrosti pozitivne pri približevanju.« -/
theorem povzetek_doppler (c ν vo vi ν' ν'' : ℝ) (hν : 0 < ν) (ho : 0 ≤ vo) (hi : 0 ≤ vi) (h1 : vo < c) (h2 : vi < c) (h : Doppler c ν vo vi ν')
    (h' : Doppler c ν (-vo) (-vi) ν'') : ν' = ν * ((c + vo) / (c - vi)) ∧ ν'' = ν * ((c - vo) / (c + vi)) ∧ ν'' ≤ ν ∧ ν ≤ ν' := by
  have e1 := (dop hν (by linarith) h2).1 h
  have e2 := (dop hν (by linarith) (by linarith)).1 h'
  rw [← sub_eq_add_neg, sub_neg_eq_add] at e2
  refine ⟨e1, e2, ?_, ?_⟩
  · have : (c - vo) / (c + vi) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    rw [e2]; nlinarith
  · have : 1 ≤ (c + vo) / (c - vi) := by rw [one_le_div (by linarith)]; linarith
    rw [e1]; nlinarith
example := povzetek_doppler 340 700 5 20 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (dop_prica (by norm_num) (by norm_num) (by norm_num)) (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Za izpit: iz stalne faze kx − ωt sledi, da se vsaka točka z isto fazo giblje s hitrostjo ω/k, ki je enaka λν.
trditev: UNI-ULFKKT-FIZ/valovanje#izpit-definicije
besedilo: »definicije valovne dolžine, valovnega števila, krožne frekvence in fazne hitrosti ter izpeljavo $c = \omega/k = \lambda\nu$;« -/
theorem izpit_definicije (s₀ k w lam t₀ : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (x t x' t' : ℝ) (htt : t ≠ t') (hf : k * x - w * t = k * x' - w * t') :
    (x - x') / (t - t') = w / k ∧ w / k = lam * (1 / t₀) := by
  have h0 := sub_ne_zero.2 htt
  refine ⟨by rw [div_eq_div_iff h0 hk.ne']; linarith, ?_⟩
  rw [(povzetek_sinusno s₀ k w lam t₀ _ hs hk hw hl ht rfl).2.2.1]
example := izpit_definicije 1 2 3 _ _ (by norm_num) (by norm_num) (by norm_num) ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).1)
  ((val_per (by norm_num) (by norm_num) (by norm_num) 0 0).2) 3 2 0 0 (by norm_num) (by norm_num)

/-- Za izpit: adiabatno stiskanje da √(κRT/M), izotermno (pV = konst.) pa le √(RT/M), kar je pri κ > 1 premalo.
trditev: UNI-ULFKKT-FIZ/valovanje#izpit-zvok
besedilo: »izpeljavo hitrosti zvoka v plinu $c = \sqrt{\kappa RT/M}$ in zakaj je stiskanje adiabatno;« -/
theorem izpit_zvok (p q : ℝ → ℝ) (κ C D V R T M ρ : ℝ) (h : ∀ V, 0 < V → p V * V ^ κ = C) (h' : ∀ V, 0 < V → q V * V ^ (1 : ℝ) = D) (hV : 0 < V)
    (hq : q V = p V) (hp : 0 < p V) (hρ : ρ = p V * M / (R * T)) (hR : 0 < R) (hT : 0 < T) (hM : 0 < M) (hκ : 1 < κ) :
    √(-V * deriv p V / ρ) = √(κ * R * T / M) ∧ √(-V * deriv q V / ρ) = √(R * T / M) ∧ √(R * T / M) < √(κ * R * T / M) := by
  refine ⟨hitrost_zvoka p κ C V R T M ρ h hV hp hρ, ?_, Real.sqrt_lt_sqrt (by positivity) ?_⟩
  · have := hitrost_zvoka q 1 D V R T M ρ h' hV (by rw [hq]; exact hp) (by rw [hq]; exact hρ)
    rwa [one_mul] at this
  · have : 0 < R * T := by positivity
    gcongr; nlinarith
example := izpit_zvok _ (fun V => 5 / V) 1.4 5 5 1 8.314 300 0.029 _ adiabata_prica (fun V hV => by simp only [rpow_one]; field_simp) (by norm_num) (by norm_num) (by simp) rfl
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: struna in piščal -/

/-- Naloga 1, korak 1: osnovni ton zaprte piščali je 343/(4·0,25) = 343 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-piscal
besedilo: »Osnovni ton zaprte piščali: $\nu_1 = c/(4l) = 343/(4 \cdot 0{,}25)\,\mathrm{Hz} = 343\,\mathrm{Hz}$.« -/
theorem naloga1_piscal (ν₁ : ℝ) (h : Osnovna (Zaprta 343 0.25) ν₁) : ν₁ = 343 / (4 * 0.25) ∧ ν₁ = 343 := by
  have e := h.unique (zaprta12 (by norm_num) (by norm_num)).1
  exact ⟨e, by rw [e]; norm_num⟩
example := naloga1_piscal _ ((zaprta12 (by norm_num) (by norm_num)).1)

/-- Naloga 1, korak 2: drugi ton strune je c_s/l_s; iz 343 Hz sledi c_s = 343·0,60 = 205,8 m/s.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-hitrost
besedilo: »Drugi ton strune je $\nu_2 = 2c_s/(2l_s) = c_s/l_s$; enačimo s $343\,\mathrm{Hz}$: $c_s = 343\,\mathrm{Hz} \cdot 0{,}60\,\mathrm{m} = 205{,}8\,\mathrm{m/s}$.« -/
theorem naloga1_hitrost (cs ν₂ : ℝ) (hc : 0 < cs) (h : Druga (Vpeta cs 0.60) ν₂) (h2 : ν₂ = 343) :
    ν₂ = 2 * cs / (2 * 0.60) ∧ ν₂ = cs / 0.60 ∧ cs = 343 * 0.60 ∧ cs = 205.8 := by
  have e := druga_en h (vpeta12 hc (by norm_num)).2
  have e2 : ν₂ = cs / 0.60 := by rw [e]; field_simp
  have e3 : cs = 343 * 0.60 := by rw [← h2, e2]; field_simp
  exact ⟨by rw [e2]; field_simp, e2, e3, by rw [e3]; norm_num⟩
/-- pomozno -/
theorem n1_prica : Druga (Vpeta 205.8 0.60) 343 := by
  have := (vpeta12 (c := 205.8) (l := 0.60) (by norm_num) (by norm_num)).2; norm_num at this ⊢; exact this
example := naloga1_hitrost 205.8 343 (by norm_num) n1_prica rfl

/-- Naloga 1, korak 3: dolžinska gostota μ = m/l = 5,0·10⁻³ kg/m (masa 3,0 g).
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-gostota
besedilo: »Dolžinska gostota: $\mu = 3{,}0 \cdot 10^{-3}\,\mathrm{kg}/0{,}60\,\mathrm{m} = 5{,}0 \cdot 10^{-3}\,\mathrm{kg/m}$.« -/
theorem naloga1_gostota (m l μ : ℝ) (hm : m = 3.0 / 1000) (hl : l = 0.60) (h : μ = m / l) : μ = 3.0e-3 / 0.60 ∧ μ = 5.0e-3 := by
  rw [h, hm, hl]; norm_num
example := naloga1_gostota _ _ _ rfl rfl rfl

/-- Naloga 1, korak 4: sila v struni je μ c_s² = 5,0·10⁻³·205,8² ≈ 212 N.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-sila
besedilo: »Sila iz $c_s = \sqrt{F/\mu}$: $F = \mu c_s^2 = 5{,}0 \cdot 10^{-3} \cdot 205{,}8^2\,\mathrm{N} \approx 212\,\mathrm{N}$.« -/
theorem naloga1_sila (F cs : ℝ) (hF : 0 < F) (hc : cs = √(F / 5.0e-3)) (h : Druga (Vpeta cs 0.60) 343) :
    F = 5.0e-3 * cs ^ 2 ∧ F = 5.0e-3 * 205.8 ^ 2 ∧ |F - 212| < 0.5 := by
  have f := str_F (by norm_num) hF.le hc
  have e := (naloga1_hitrost cs 343 (by rw [hc]; positivity) h rfl).2.2.2
  have f2 : F = 5.0e-3 * 205.8 ^ 2 := by rw [f, e]
  exact ⟨f, f2, by rw [f2, abs_lt]; norm_num⟩
example := naloga1_sila (5.0e-3 * 205.8 ^ 2) 205.8 (by norm_num) ((koren_je (by norm_num) (by norm_num)).symm) n1_prica

/-- pomozno -/
theorem segreta {κ R M : ℝ} (h : zvok κ R 293.15 M = 343) : zvok κ R 303.15 M = 343 * √(303.15 / 293.15) := by
  rw [← h, zvok, zvok, ← Real.sqrt_mul' _ (by norm_num)]; congr 1; field_simp
/-- pomozno -/
theorem k348 : 348.80 < 343 * √(303.15 / 293.15 : ℝ) ∧ 343 * √(303.15 / 293.15 : ℝ) < 348.81 := by
  obtain ⟨h1, h2⟩ := koren_med (u := 303.15 / 293.15) (lo := 1.01691) (hi := 1.01692) (by norm_num) (by norm_num) (by norm_num)
  constructor <;> linarith
/-- pomozno -/
theorem zvok343 : zvok (343 ^ 2 / 293.15) 1 293.15 1 = 343 := koren_je (by norm_num) (by norm_num)

/-- Naloga 1, korak 5: c ∝ √T (isti plin), zato je pri 30 °C c' = 343·√(303,15/293,15) ≈ 348,8 m/s in osnovni ton piščali ≈ 348,8 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-segreto
besedilo: »Hitrost zvoka je sorazmerna s $\sqrt{T}$: $c' = 343\,\mathrm{m/s} \cdot \sqrt{303{,}15/293{,}15} \approx 348{,}8\,\mathrm{m/s}$, zato ima piščal ($4l = 1{,}0\,\mathrm{m}$) $\nu_1' = 348{,}8/1{,}0\,\mathrm{Hz} \approx 348{,}8\,\mathrm{Hz}$.« -/
theorem naloga1_segreto (κ R M c' ν : ℝ) (h : zvok κ R 293.15 M = 343) (hc : c' = zvok κ R 303.15 M) (hν : Osnovna (Zaprta c' 0.25) ν) :
    c' = 343 * √(303.15 / 293.15) ∧ |c' - 348.8| < 0.05 ∧ ν = c' / 1.0 ∧ |ν - 348.8| < 0.05 := by
  have e : c' = 343 * √(303.15 / 293.15) := hc.trans (segreta h)
  obtain ⟨h1, h2⟩ := k348
  rw [← e] at h1 h2
  have e2 : ν = c' / 1.0 := by rw [hν.unique (zaprta12 (by linarith) (by norm_num)).1]; norm_num
  have e3 : ν = c' := by rw [e2]; norm_num
  exact ⟨e, med (by linarith) (by linarith), e2, by rw [e3]; exact med (by linarith) (by linarith)⟩
example := naloga1_segreto (343 ^ 2 / 293.15) 1 1 _ _ zvok343 rfl ((zaprta12 (by rw [segreta zvok343]; linarith [k348.1]) (by norm_num)).1)

/-- Ovojnica |2cos(pt)| ima najmanjšo periodo π/p.
pomozno -/
theorem per_ovoj {p : ℝ} (hp : 0 < p) : Perioda (fun t => |2 * cos (p * t)|) (π / p) := by
  have h0 := pi_pos
  refine ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
  · simp only
    rw [show p * (t + π / p) = p * t + π by field_simp, cos_add_pi, mul_neg, abs_neg]
  · rintro T ⟨hT, h⟩
    have k := h 0
    simp only [mul_zero, cos_zero, mul_one, zero_add] at k
    have k2 : cos (p * T) ^ 2 = 1 := by
      have := congrArg (· ^ 2) k; simp only [sq_abs] at this; nlinarith
    have k3 : sin (p * T) = 0 := by
      have := sin_sq_add_cos_sq (p * T); exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    obtain ⟨n, hn, e⟩ := (poln (by positivity)).1 k3
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    rw [div_le_iff₀ hp, mul_comm, e]; nlinarith
/-- Vsota tonov s frekvencama ν₁ in ν₂ ima ovojnico s frekvenco |ν₁ − ν₂| (utripanje).
pomozno -/
theorem utrip {ν₁ ν₂ : ℝ} (h : ν₁ ≠ ν₂) : (∀ t, sin (2 * π * ν₁ * t) + sin (2 * π * ν₂ * t) = 2 * cos (π * (ν₁ - ν₂) * t) * sin (π * (ν₁ + ν₂) * t)) ∧
    Perioda (fun t => |2 * cos (π * (ν₁ - ν₂) * t)|) (1 / |ν₁ - ν₂|) := by
  have hp := pi_pos
  have hd : 0 < |ν₁ - ν₂| := abs_pos.2 (sub_ne_zero.2 h)
  constructor
  · intro t
    rw [(vsota_sinusov (2 * π * ν₁ * t) (2 * π * ν₂ * t) 0 0 0 0 0).1, show (2 * π * ν₁ * t + 2 * π * ν₂ * t) / 2 = π * (ν₁ + ν₂) * t by ring,
      show (2 * π * ν₁ * t - 2 * π * ν₂ * t) / 2 = π * (ν₁ - ν₂) * t by ring]; ring
  · have e : (fun t => |2 * cos (π * (ν₁ - ν₂) * t)|) = fun t => |2 * cos (π * |ν₁ - ν₂| * t)| := by
      funext t
      rcases abs_choice (ν₁ - ν₂) with h | h
      · rw [h]
      · rw [h, show π * -(ν₁ - ν₂) * t = -(π * (ν₁ - ν₂) * t) by ring, cos_neg]
    rw [e]
    have := per_ovoj (p := π * |ν₁ - ν₂|) (by positivity)
    rwa [show π / (π * |ν₁ - ν₂|) = 1 / |ν₁ - ν₂| by field_simp] at this

/-- Naloga 1, korak 6: struna obdrži 343 Hz, piščal ima ≈ 348,8 Hz; glasnost niha s frekvenco |razlike| ≈ 5,8 Hz.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga1-utripanje
besedilo: »Frekvenca strune je odvisna le od $F$, $\mu$ in $l_s$, zato ostane $343\,\mathrm{Hz}$. Frekvenca utripanja je razlika frekvenc: $348{,}8 - 343 \approx 5{,}8\,\mathrm{Hz}$.« -/
theorem naloga1_utripanje (κ R M c' ν T : ℝ) (h : zvok κ R 293.15 M = 343) (hc : c' = zvok κ R 303.15 M) (hν : Osnovna (Zaprta c' 0.25) ν)
    (hT : Perioda (fun t => |2 * cos (π * (ν - 343) * t)|) T) :
    (∀ t, sin (2 * π * ν * t) + sin (2 * π * 343 * t) = 2 * cos (π * (ν - 343) * t) * sin (π * (ν + 343) * t)) ∧ 1 / T = ν - 343 ∧ |1 / T - 5.8| < 0.05 := by
  obtain ⟨e, h1, e2, h2⟩ := naloga1_segreto κ R M c' ν h hc hν
  obtain ⟨k1, k2⟩ := k348
  have e3 : ν = 343 * √(303.15 / 293.15) := by rw [e2, e]; norm_num
  rw [← e3] at k1 k2
  have hne : ν ≠ 343 := by intro h; linarith
  have eT : 1 / T = ν - 343 := by rw [per_en hT (utrip hne).2, one_div_one_div, abs_of_pos (by linarith)]
  exact ⟨(utrip hne).1, eT, by rw [eT]; exact med (by linarith) (by linarith)⟩
/-- pomozno -/
theorem n1_utrip : (343 * √(303.15 / 293.15) : ℝ) ≠ 343 := by intro h; linarith [k348.1]
/-- pomozno -/
theorem n1_nu : Osnovna (Zaprta (zvok (343 ^ 2 / 293.15) 1 303.15 1) 0.25) (343 * √(303.15 / 293.15)) := by
  have := (zaprta12 (c := zvok (343 ^ 2 / 293.15) 1 303.15 1) (l := 0.25) (by rw [segreta zvok343]; linarith [k348.1]) (by norm_num)).1
  have e : zvok (343 ^ 2 / 293.15) 1 303.15 1 / (4 * 0.25) = 343 * √(303.15 / 293.15) := by rw [segreta zvok343]; norm_num
  rwa [e] at this
example := naloga1_utripanje (343 ^ 2 / 293.15) 1 1 _ _ _ zvok343 rfl n1_nu ((utrip n1_utrip).2)

/-! ## Naloga 2: valovna enačba strune -/

/-- Predpostavka majhnih odmikov: za kot ϑ tangente (tan ϑ = s_x) se sin ϑ od s_x razlikuje največ za |s_x|³/2, sila vzdolž x pa od F največ za F·s_x²/2.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-predpostavke
besedilo: »Predpostavke: homogena struna z dolžinsko gostoto $\mu$, sila $F$ povsod enaka, majhni prečni odmiki ($|\partial s/\partial x| \ll 1$, zato $\sin\vartheta \approx \tan\vartheta = \partial s/\partial x$), teže in dušenja ni.« -/
theorem naloga2_predpostavke (F ϑ p : ℝ) (hF : 0 ≤ F) (h1 : -(π / 2) < ϑ) (h2 : ϑ < π / 2) (h : tan ϑ = p) :
    |sin ϑ - p| ≤ |p| ^ 3 / 2 ∧ |F * cos ϑ - F| ≤ F * p ^ 2 / 2 := by
  have hc : 0 < cos ϑ := cos_pos_of_mem_Ioo ⟨h1, h2⟩
  have hs : sin ϑ = p * cos ϑ := by rw [← h, tan_mul_cos hc.ne']
  have k := sin_sq_add_cos_sq ϑ
  rw [hs] at k
  have c1 := cos_le_one ϑ
  have a : 1 - cos ϑ ≤ p ^ 2 / 2 := by
    have : (1 - cos ϑ) * (1 + cos ϑ) = p ^ 2 * cos ϑ ^ 2 := by linarith
    have hx : p ^ 2 * cos ϑ ^ 2 ≤ p ^ 2 * cos ϑ := by have := sq_nonneg p; have : cos ϑ ^ 2 ≤ cos ϑ := by nlinarith
                                                      gcongr
    by_contra hh; push Not at hh
    have : p ^ 2 / 2 * (1 + cos ϑ) < (1 - cos ϑ) * (1 + cos ϑ) := by gcongr
    nlinarith [sq_nonneg p, mul_nonneg (sq_nonneg p) (sub_nonneg.2 c1)]
  constructor
  · rw [hs, show p * cos ϑ - p = -(p * (1 - cos ϑ)) by ring, abs_neg, abs_mul, abs_of_nonneg (sub_nonneg.2 c1)]
    calc |p| * (1 - cos ϑ) ≤ |p| * (p ^ 2 / 2) := by gcongr
      _ = |p| ^ 3 / 2 := by rw [← sq_abs p]; ring
  · rw [show F * cos ϑ - F = -(F * (1 - cos ϑ)) by ring, abs_neg, abs_mul, abs_of_nonneg hF, abs_of_nonneg (sub_nonneg.2 c1)]
    calc F * (1 - cos ϑ) ≤ F * (p ^ 2 / 2) := by gcongr
      _ = F * p ^ 2 / 2 := by ring
example := naloga2_predpostavke 5 0 0 (by norm_num) (by linarith [pi_pos]) (by linarith [pi_pos]) tan_zero

/-- Vsota prečnih sil F s_x(b) in −F s_x(a) na odsek je enaka ∫ F s_xx; Newtonov zakon da s_tt = (F/μ) s_xx.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-newton
besedilo: »Rezultanta je $F\,\frac{\partial^2s}{\partial x^2}\mathrm{d}x$, masa $\mu\,\mathrm{d}x$; Newtonov zakon da $\frac{\partial^2s}{\partial t^2} = \frac{F}{\mu}\frac{\partial^2s}{\partial x^2}$, torej $c = \sqrt{F/\mu}$.« -/
theorem naloga2_newton (μ F : ℝ) (s st stt sx sxx : ℝ → ℝ → ℝ) (hμ : 0 < μ) (hF : 0 < F) (h : Struna μ F s st stt sx sxx) (t a b : ℝ) :
    F * sx b t + -(F * sx a t) = ∫ x in a..b, F * sxx x t ∧ (∀ x, stt x t = F / μ * sxx x t) ∧ F / μ = √(F / μ) ^ 2 := by
  refine ⟨?_, fun x => by rw [valovna_enacba μ F s st stt sx sxx hμ hF h, str_c hμ hF], (str_c hμ hF).symm⟩
  rw [← sub_eq_add_neg, ← mul_sub, ← h.N t a b]
  exact intervalIntegral.integral_congr fun x _ => str_en h x t
example := naloga2_newton 1 4 _ _ _ _ _ (by norm_num) (by norm_num) (str_prica 3 1 4 1 2 (by norm_num)) 5 6 7

/-- Za s = f(x − ct) so odvodi s_x = f', s_xx = f'', s_t = −cf', s_tt = c²f''; valovna enačba je izpolnjena za vsako dvakrat odvedljivo f.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-odvodi
besedilo: »Za $s = f(u)$, $u = x - ct$, je $\partial s/\partial x = f'$, $\partial^2s/\partial x^2 = f''$, $\partial s/\partial t = -cf'$, $\partial^2s/\partial t^2 = c^2f''$; enačba je izpolnjena za vsako dvakrat odvedljivo $f$.« -/
theorem naloga2_odvodi (f f' f'' : ℝ → ℝ) (c : ℝ) (h1 : ∀ u, HasDerivAt f (f' u) u) (h2 : ∀ u, HasDerivAt f' (f'' u) u) :
    Odvodi (fun x t => f (x - c * t)) (fun x t => -c * f' (x - c * t)) (fun x t => c ^ 2 * f'' (x - c * t)) (fun x t => f' (x - c * t))
      (fun x t => f'' (x - c * t)) := by
  have k := dal_odv c h1 h2 (g := fun _ => 0) (g' := fun _ => 0) (g'' := fun _ => 0) (fun u => hasDerivAt_const u 0) (fun u => hasDerivAt_const u 0)
  simp only [add_zero, zero_mul] at k
  refine ⟨fun x t => (k.ht x t).congr_deriv (by ring), fun x t => ?_, k.hx, k.hxx⟩
  rw [show (fun t => -c * f' (x - c * t)) = fun t => f' (x - c * t) * -c from funext fun t => mul_comm _ _]
  exact (k.htt x t).congr_deriv (by ring)
example := naloga2_odvodi _ _ _ 3 (ods 1 1 0) (odk (1 * 1) 1 0)

/-- Nastavek X(x) cos ωt v valovni enačbi da X'' + k²X = 0 s k = ω/c in X = A sin kx + B cos kx.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-nastavek
besedilo: »Nastavek $s = X(x)\cos\omega t$ da $X'' + k^2X = 0$ s $k = \omega/c$, torej $X = A\sin kx + B\cos kx$.« -/
theorem naloga2_nastavek (c ω : ℝ) (X X₁ X₂ : ℝ → ℝ) (hc : 0 < c) (h : Nacin c (ω / (2 * π)) X X₁ X₂) :
    (∀ x, X₂ x + (ω / c) ^ 2 * X x = 0) ∧ ∃ A B, ∀ x, X x = A * sin (ω / c * x) + B * cos (ω / c * x) := by
  have hp := pi_pos
  have e : 2 * π * (ω / (2 * π)) = ω := by field_simp
  refine ⟨fun x => ?_, X₁ 0 / (ω / c), X 0, fun x => ?_⟩
  · have := h.en x 0
    rw [mul_zero, cos_zero, mul_one, mul_one, e] at this
    field_simp; linarith
  · have := (nacin_res hc h x).1
    rw [e] at this; rw [this]; ring
example := naloga2_nastavek 3 2 _ _ _ (by norm_num) (nacin_je (by norm_num : (0 : ℝ) < 3) (div_pos two_pos (by linarith [pi_pos])) 1 0 one_ne_zero (Or.inr (by simp)))

/-- Robna pogoja: X(0) = 0 da B = 0; X(l) = 0 pri A ≠ 0 zahteva sin kl = 0, to je k = nπ/l, n = 1, 2, …
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-robna
besedilo: »$X(0) = 0$ da $B = 0$; $X(l) = 0$ pri $A \neq 0$ zahteva $\sin kl = 0$, torej $k_n = n\pi/l$, $n = 1, 2, \dots$« -/
theorem naloga2_robna (A B k l : ℝ) (X : ℝ → ℝ) (hk : 0 < k) (hl : 0 < l) (hX : ∀ x, X x = A * sin (k * x) + B * cos (k * x)) (h0 : X 0 = 0) (hA : A ≠ 0) :
    B = 0 ∧ (X l = 0 ↔ sin (k * l) = 0) ∧ (X l = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ k = n * π / l) := by
  have hB : B = 0 := by simpa [hX] using h0
  have e : X l = 0 ↔ sin (k * l) = 0 := by rw [hX, hB, zero_mul, add_zero, mul_eq_zero]; simp [hA]
  refine ⟨hB, e, ?_⟩
  rw [e, poln (by positivity)]
  exact exists_congr fun n => and_congr_right fun _ => (eq_div_iff hl.ne').symm
example := naloga2_robna 1 0 2 3 _ (by norm_num) (by norm_num) (fun _ => rfl) (by simp) one_ne_zero

/-- Odgovor: lastne frekvence so νₙ = ωₙ/(2π) = c kₙ/(2π) = n·c/(2l) s kₙ = nπ/l.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga2-odgovor
besedilo: »Odgovor: $\nu_n = \dfrac{\omega_n}{2\pi} = \dfrac{ck_n}{2\pi} = n\,\dfrac{c}{2l}$.« -/
theorem naloga2_odgovor (c l ν : ℝ) (hc : 0 < c) (hl : 0 < l) :
    (Vpeta c l ν ↔ ∃ n : ℕ, 1 ≤ n ∧ ν = c * (n * π / l) / (2 * π)) ∧ ∀ n : ℕ, c * (n * π / l) / (2 * π) = n * (c / (2 * l)) := by
  have hp := pi_pos
  have e : ∀ n : ℕ, c * (n * π / l) / (2 * π) = n * (c / (2 * l)) := fun n => by field_simp
  exact ⟨by rw [vpeta hc hl]; simp only [e], e⟩
example := naloga2_odgovor 340 0.5 340 (by norm_num) (by norm_num)

/-! ## Naloga 3: gibanje izvira ali opazovalca -/

/-- Naloga 3, korak 1: gibajoč se izvir da ν'/ν = c/(c − v), gibajoč se opazovalec (c + v)/c.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga3-razmerji
besedilo: »Gibajoč se izvir: $\nu'/\nu = c/(c - v)$; gibajoč se opazovalec: $\nu'/\nu = (c + v)/c$.« -/
theorem naloga3_razmerji (c ν v νi νo : ℝ) (hν : 0 < ν) (hv : 0 < v) (hc : v < c) (hi : Doppler c ν 0 v νi) (ho : Doppler c ν v 0 νo) :
    νi / ν = c / (c - v) ∧ νo / ν = (c + v) / c := by
  rw [(dop hν (by linarith) hc).1 hi, (dop hν (by linarith) (by linarith)).1 ho, add_zero, sub_zero]
  exact ⟨by field_simp, by field_simp⟩
example := naloga3_razmerji 340 700 34 _ _ (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))
  (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Naloga 3, korak 2: razlika razmerij je v²/(c(c − v)) > 0, zato gibanje izvira da višjo frekvenco.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga3-razlika
besedilo: »Razlika: $\dfrac{c}{c - v} - \dfrac{c + v}{c} = \dfrac{c^2 - (c^2 - v^2)}{c(c - v)} = \dfrac{v^2}{c(c - v)} > 0$.« -/
theorem naloga3_razlika (c ν v νi νo : ℝ) (hν : 0 < ν) (hv : 0 < v) (hc : v < c) (hi : Doppler c ν 0 v νi) (ho : Doppler c ν v 0 νo) :
    νi / ν - νo / ν = (c ^ 2 - (c ^ 2 - v ^ 2)) / (c * (c - v)) ∧ νi / ν - νo / ν = v ^ 2 / (c * (c - v)) ∧ 0 < v ^ 2 / (c * (c - v)) ∧ νo < νi := by
  obtain ⟨e1, e2⟩ := naloga3_razmerji c ν v νi νo hν hv hc hi ho
  have h1 : 0 < c - v := by linarith
  have h2 : 0 < c := by linarith
  have k : νi / ν - νo / ν = v ^ 2 / (c * (c - v)) := by rw [e1, e2]; field_simp; ring
  have p : 0 < v ^ 2 / (c * (c - v)) := by positivity
  refine ⟨by rw [k]; congr 1; ring, k, p, ?_⟩
  exact (div_lt_div_iff_of_pos_right hν).1 (by linarith)
example := naloga3_razlika 340 700 34 _ _ (by norm_num) (by norm_num) (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num))
  (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Naloga 3, korak 3: za v = 34 m/s in c = 340 m/s sta razmerji ≈ 1,111 in 1,100, razlika ≈ 0,011.
trditev: UNI-ULFKKT-FIZ/valovanje#naloga3-izracun
besedilo: »Izračun: $340/306 \approx 1{,}111$ in $374/340 = 1{,}100$; razlika je $34^2/(340 \cdot 306) \approx 0{,}011$.« -/
theorem naloga3_izracun (ν νi νo : ℝ) (hν : 0 < ν) (hi : Doppler 340 ν 0 34 νi) (ho : Doppler 340 ν 34 0 νo) :
    νi / ν = 340 / 306 ∧ |νi / ν - 1.111| < 0.0005 ∧ νo / ν = 374 / 340 ∧ νo / ν = 1.100 ∧ νi / ν - νo / ν = 34 ^ 2 / (340 * 306) ∧
      |νi / ν - νo / ν - 0.011| < 0.0005 := by
  obtain ⟨e1, e2⟩ := naloga3_razmerji 340 ν 34 νi νo hν (by norm_num) (by norm_num) hi ho
  rw [e1, e2]
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩
example := naloga3_izracun 700 _ _ (by norm_num) (dop_prica (by norm_num) (by norm_num) (by norm_num)) (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-! ## Uporaba v stroki -/

/-- Dopplerjev ultrazvok: krvnička je opazovalec (sliši ν₁), nato izvir; premik ν₂ − ν = 2νv/(c − v) ≈ 2νv/c ≈ 1,9 kHz.
trditev: UNI-ULFKKT-FIZ/valovanje#doppler-ultrazvok
besedilo: »**Dopplerjev ultrazvok v medicini.** Ultrazvok s frekvenco $5\,\mathrm{MHz}$ se odbije od rdečih krvničk, ki se gibljejo s hitrostjo $0{,}30\,\mathrm{m/s}$ proti sondi; v mehkem tkivu je hitrost zvoka okoli $1540\,\mathrm{m/s}$. Krvničke so najprej gibajoči se opazovalec, nato gibajoč se izvir, zato je frekvenčni premik dvojni: $\Delta\nu \approx 2\nu v/c = 2 \cdot 5 \cdot 10^6\,\mathrm{Hz} \cdot 0{,}30/1540 \approx 1{,}9\,\mathrm{kHz}$, kar aparat predvaja kot zvok.« -/
theorem doppler_ultrazvok (ν v c ν₁ ν₂ : ℝ) (hν : ν = 5 * 10 ^ 6) (hv : v = 0.30) (hc : c = 1540) (h1 : Doppler c ν v 0 ν₁) (h2 : Doppler c ν₁ 0 v ν₂) :
    ν₂ - ν = 2 * ν * v / (c - v) ∧ |ν₂ - ν - 2 * ν * v / c| < 1 ∧ |2 * ν * v / c - 1.9e3| < 0.05e3 ∧ |ν₂ - ν - 1.9e3| < 0.05e3 := by
  subst hν hv hc
  have e1 := (dop (by norm_num) (by norm_num) (by norm_num)).1 h1
  have p : 0 < ν₁ := by rw [e1]; norm_num
  have e2 := (dop p (by norm_num) (by norm_num)).1 h2
  have e : ν₂ - 5 * 10 ^ 6 = 2 * (5 * 10 ^ 6) * 0.30 / (1540 - 0.30) := by rw [e2, e1]; norm_num
  exact ⟨e, by rw [e, abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [e, abs_lt]; norm_num⟩
example := doppler_ultrazvok _ _ _ (5 * 10 ^ 6 * ((1540 + 0.30) / (1540 - 0))) _ rfl rfl rfl (dop_prica (by norm_num) (by norm_num) (by norm_num))
  (dop_prica (by norm_num) (by norm_num) (by norm_num))

/-- Defektoskop: v času 10 µs preteče sunek pot 2d, zato d = ct/2 ≈ 3 cm; valovna dolžina pri 5 MHz je ≈ 1,2 mm.
trditev: UNI-ULFKKT-FIZ/valovanje#defektoskop
besedilo: »**Neporušne preiskave.** Ultrazvočni defektoskop pošlje v jekleni ulitek sunek s frekvenco $5\,\mathrm{MHz}$; v jeklu je hitrost longitudinalnega valovanja okoli $5900\,\mathrm{m/s}$. Odmev od razpoke, ki pride po $10\,\mathrm{\mu s}$, pomeni globino $d = ct/2 \approx 3\,\mathrm{cm}$. Valovna dolžina $\lambda \approx 1{,}2\,\mathrm{mm}$ omejuje, kako majhno napako še zaznamo.« -/
theorem defektoskop (c t d s₀ k w lam t₀ : ℝ) (hc : c = 5900) (ht : t = 10e-6) (hd : 2 * d = c * t) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hcw : w / k = c)
    (hl : Perioda (fun x => val s₀ k w x 0) lam) (h0 : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : 1 / t₀ = 5 * 10 ^ 6) :
    d = c * t / 2 ∧ |d - 0.03| < 0.005 ∧ lam = c / (5 * 10 ^ 6) ∧ |lam - 1.2e-3| < 0.05e-3 := by
  have e : lam * (1 / t₀) = c := by rw [← hcw]; exact (povzetek_sinusno s₀ k w lam t₀ _ hs hk hw hl h0 rfl).2.2.1
  rw [hν, hc] at e
  rw [hc, ht] at hd
  have e2 : lam = 5900 / (5 * 10 ^ 6) := by rw [← e]; field_simp
  have e3 : d = 5900 * 10e-6 / 2 := by linarith
  exact ⟨by rw [e3, hc, ht], by rw [e3, abs_lt]; norm_num, by rw [e2, hc], by rw [e2, abs_lt]; norm_num⟩
/-- pomozno -/
theorem def_prica : 0 < 2 * π * (5 * 10 ^ 6) / 5900 ∧ 0 < 2 * π * (5 * 10 ^ 6) := by have := pi_pos; constructor <;> positivity
example := defektoskop _ _ (5900 * 10e-6 / 2) 1 (2 * π * (5 * 10 ^ 6) / 5900) (2 * π * (5 * 10 ^ 6)) _ _ rfl rfl (by ring) one_ne_zero def_prica.1 def_prica.2
  (by have := pi_pos; field_simp) ((val_per one_ne_zero def_prica.1 def_prica.2 0 0).1) ((val_per one_ne_zero def_prica.1 def_prica.2 0 0).2)
  (by have := pi_pos; field_simp)

/-- Kundtova cev: iz razmika vozlov d = λ/2 pri frekvenci ν je c = λν = 2dν in κ = Mc²/(RT); enoatomni (5/3) in dvoatomni plin (7/5) dasta različen d.
trditev: UNI-ULFKKT-FIZ/valovanje#kundtova-cev
besedilo: »**Merjenje $\kappa$ plina.** V resonančni (Kundtovi) cevi izmerimo razmik med vozloma $d = \lambda/2$ pri znani frekvenci, izračunamo $c = 2d\nu$ in $\kappa = Mc^2/(RT)$. Tako ločimo enoatomne pline ($\kappa = 5/3$) od dvoatomnih ($7/5$).« -/
theorem kundtova_cev (κ R T M lam ν d : ℝ) (hκ : 0 < κ) (hR : 0 < R) (hT : 0 < T) (hM : 0 < M) (hν : 0 < ν) (hl : lam * ν = zvok κ R T M) (hd : d = lam / 2) :
    zvok κ R T M = 2 * d * ν ∧ κ = M * (2 * d * ν) ^ 2 / (R * T) ∧ zvok (7 / 5) R T M / (2 * ν) < zvok (5 / 3) R T M / (2 * ν) := by
  have e : zvok κ R T M = 2 * d * ν := by rw [hd, ← hl]; ring
  refine ⟨e, ?_, ?_⟩
  · rw [← e, zvok, Real.sq_sqrt (by positivity)]; field_simp
  · refine div_lt_div_of_pos_right (Real.sqrt_lt_sqrt (by positivity) ?_) (by positivity)
    have h0 : 0 < R * T / M := by positivity
    calc 7 / 5 * R * T / M = 7 / 5 * (R * T / M) := by ring
      _ < 5 / 3 * (R * T / M) := by linarith
      _ = 5 / 3 * R * T / M := by ring
example := kundtova_cev 1.4 8.314 300 0.029 (zvok 1.4 8.314 300 0.029 / 1000) 1000 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring) rfl

/-- Jakosti (ne ravni) se seštevajo: dva stroja po 83 dB dasta skupaj okoli 86 dB, ne 166 dB.
trditev: UNI-ULFKKT-FIZ/valovanje#hrup
besedilo: »dva stroja po $83\,\mathrm{dB}$ skupaj dasta okoli $86\,\mathrm{dB}$.« -/
theorem hrup (j₁ j₂ : ℝ) (h1 : 0 < j₁) (h2 : 0 < j₂) (e1 : raven j₁ = 83) (e2 : raven j₂ = 83) : j₁ = j₂ ∧ |raven (j₁ + j₂) - 86| < 0.05 := by
  have e : j₁ = j₂ := by
    rw [((raven_jakosti j₁ 83 h1).1).1 e1.symm]; exact (((raven_jakosti j₂ 83 h2).1).1 e2.symm).symm
  obtain ⟨a, b⟩ := log2
  refine ⟨e, ?_⟩
  rw [← e, ← two_mul, raven_krat (by norm_num) h1, e1]; exact med (by linarith) (by linarith)
/-- pomozno -/
theorem hrup_prica : 0 < j0 * 10 ^ (83 / 10 : ℝ) ∧ raven (j0 * 10 ^ (83 / 10 : ℝ)) = 83 := by
  have h : 0 < j0 * 10 ^ (83 / 10 : ℝ) := mul_pos j0_poz (by positivity)
  exact ⟨h, ((raven_jakosti _ 83 h).1.2 rfl).symm⟩
example := hrup _ _ hrup_prica.1 hrup_prica.1 hrup_prica.2 hrup_prica.2

/-! ## Korak za korakom: zvočnik -/

/-- pomozno -/
theorem zv5 {j : ℝ → ℝ} (h : Izvir 0.10 j) : j 5.0 = 0.10 / (4 * π * 5.0 ^ 2) ∧ 3.18e-4 < j 5.0 ∧ j 5.0 < 3.19e-4 ∧ j 5.0 / j0 = 10 ^ 9 / π := by
  obtain ⟨p1, p2⟩ := pim
  have hp := pi_pos
  have e := (tockast_izvir _ j h 5.0 (by norm_num)).1
  refine ⟨e, by rw [e, lt_div_iff₀ (by positivity)]; linarith, by rw [e, div_lt_iff₀ (by positivity)]; linarith, ?_⟩
  rw [e, j0]; norm_num; field_simp; norm_num
/-- pomozno -/
theorem lgpi : 0.45 < logb 10 π ∧ logb 10 π < 0.5 := by
  obtain ⟨p1, p2⟩ := pim
  have h1 := log_sp (x := π) (n := 20) (a := 9) ((by norm_num : (10 : ℝ) ^ 9 < 3.141592 ^ 20).trans (by gcongr))
  have h2 := log_zg (x := π) (n := 2) (a := 1) pi_pos (by nlinarith)
  push_cast at h1 h2
  constructor <;> linarith
/-- pomozno -/
theorem zv5r {j : ℝ → ℝ} (h : Izvir 0.10 j) : 85 < raven (j 5.0) ∧ raven (j 5.0) < 85.5 := by
  obtain ⟨h1, h2⟩ := lgpi
  have e : raven (j 5.0) = 90 - 10 * logb 10 π := by
    rw [raven, (zv5 h).2.2.2, logb_div (by norm_num) pi_ne_zero, logb_pow, logb_self_eq_one (by norm_num)]; norm_num; ring
  rw [e]; constructor <;> linarith

/-- Korak 1: površina krogle s polmerom 5,0 m je 4π·25 ≈ 314 m².
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-povrsina
besedilo: »**Površina krogle** na $5{,}0\,\mathrm{m}$: $4\pi r^2 = 4\pi \cdot 25\,\mathrm{m^2} \approx 314\,\mathrm{m^2}$.« -/
theorem zvocnik_povrsina (r : ℝ) (hr : r = 5.0) : 4 * π * r ^ 2 = 4 * π * 25 ∧ |4 * π * r ^ 2 - 314| < 0.5 := by
  obtain ⟨p1, p2⟩ := pim
  have e : 4 * π * r ^ 2 = 4 * π * 25 := by rw [hr]; norm_num
  exact ⟨e, by rw [e]; exact med (by linarith) (by linarith)⟩
example := zvocnik_povrsina _ rfl

/-- Korak 2: jakost na 5,0 m je 0,10 W/(4πr²) ≈ 3,2·10⁻⁴ W/m².
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-jakost
besedilo: »**Jakost:** $j = 0{,}10\,\mathrm{W}/314\,\mathrm{m^2} \approx 3{,}2 \cdot 10^{-4}\,\mathrm{W/m^2}$.« -/
theorem zvocnik_jakost (j : ℝ → ℝ) (h : Izvir 0.10 j) : j 5.0 = 0.10 / (4 * π * 5.0 ^ 2) ∧ |j 5.0 - 3.2e-4| < 0.05e-4 := by
  obtain ⟨e, h1, h2, -⟩ := zv5 h
  exact ⟨e, med (by linarith) (by linarith)⟩
example := zvocnik_jakost _ (izvir_prica 0.10)

/-- Korak 3: razmerje s pragom slišnosti je ≈ 3,2·10⁸.
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-razmerje
besedilo: »**Razmerje s pragom:** $j/j_0 = 3{,}2 \cdot 10^{-4}/10^{-12} = 3{,}2 \cdot 10^{8}$.« -/
theorem zvocnik_razmerje (j : ℝ → ℝ) (h : Izvir 0.10 j) : |j 5.0 / j0 - 3.2 * 10 ^ 8| < 0.05 * 10 ^ 8 ∧ (3.2e-4 : ℝ) / 10 ^ (-12 : ℤ) = 3.2 * 10 ^ 8 := by
  obtain ⟨p1, p2⟩ := pim
  refine ⟨?_, by norm_num⟩
  rw [(zv5 h).2.2.2]; exact med_del pi_pos (by linarith) (by linarith)
example := zvocnik_razmerje _ (izvir_prica 0.10)

/-- pomozno -/
theorem lg32 : 8.504 < logb 10 (3.2 * 10 ^ 8) ∧ logb 10 (3.2 * 10 ^ 8) < 8.506 := by
  obtain ⟨h1, h2⟩ := log2
  have e : logb 10 (3.2 * 10 ^ 8) = 5 * logb 10 2 + 7 := by
    rw [show (3.2 * 10 ^ 8 : ℝ) = 2 ^ 5 * 10 ^ 7 by norm_num, logb_mul (by norm_num) (by norm_num), logb_pow, logb_pow, logb_self_eq_one (by norm_num)]; norm_num
  rw [e]; constructor <;> linarith

/-- Korak 4: raven na 5,0 m je ≈ 85 dB; log₁₀(3,2·10⁸) ≈ 8,50 (natančneje 8,505).
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-raven
besedilo: »**Raven:** $L = 10\,\mathrm{dB} \cdot \log_{10}(3{,}2 \cdot 10^8) \approx 10\,\mathrm{dB} \cdot 8{,}505 \approx 85\,\mathrm{dB}$.« -/
theorem zvocnik_raven (j : ℝ → ℝ) (h : Izvir 0.10 j) : raven (j 5.0) = 10 * logb 10 (j 5.0 / j0) ∧ |raven (j 5.0) - 85| < 0.5 ∧
    |logb 10 (3.2 * 10 ^ 8) - 8.50| < 0.01 ∧ |10 * logb 10 (3.2 * 10 ^ 8) - 85| < 0.5 := by
  obtain ⟨h1, h2⟩ := zv5r h
  obtain ⟨k1, k2⟩ := lg32
  exact ⟨rfl, med (by linarith) (by linarith), med (by linarith) (by linarith), med (by linarith) (by linarith)⟩
example := zvocnik_raven _ (izvir_prica 0.10)

/-- Korak 5: na 10 m je jakost četrtina, ≈ 8,0·10⁻⁵ W/m², raven pa ≈ 79 dB.
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-dvojna
besedilo: »**Na dvojni razdalji** je jakost štirikrat manjša, $j \approx 8{,}0 \cdot 10^{-5}\,\mathrm{W/m^2}$, raven pa $L \approx 79\,\mathrm{dB}$.« -/
theorem zvocnik_dvojna (j : ℝ → ℝ) (h : Izvir 0.10 j) : j 10 = j 5.0 / 4 ∧ |j 10 - 8.0e-5| < 0.05e-5 ∧ |raven (j 10) - 79| < 0.5 := by
  obtain ⟨h1, h2⟩ := zv5r h
  obtain ⟨-, k1, k2, -⟩ := zv5 h
  obtain ⟨l1, l2⟩ := log2
  have e : j 10 = j 5.0 / 4 := by rw [← (tockast_izvir _ j h 5.0 (by norm_num)).2]; norm_num
  refine ⟨e, by rw [e]; exact med (by linarith) (by linarith), ?_⟩
  have e2 : raven (j 5.0) = raven (j 10) + 10 * (2 * logb 10 2) := by
    rw [← log4, ← raven_krat (by norm_num) (by rw [e]; linarith), e]; congr 1; ring
  exact med (by linarith) (by linarith)
example := zvocnik_dvojna _ (izvir_prica 0.10)

/-- Korak 6: pri vsakem točkastem izviru dvojna razdalja zmanjša raven za 10·log₁₀ 4 ≈ 6 dB.
trditev: UNI-ULFKKT-FIZ/valovanje#zvocnik-pravilo
besedilo: »**Pravilo:** dvojna razdalja zmanjša raven za $10\,\mathrm{dB} \cdot \log_{10}4 \approx 6\,\mathrm{dB}$.« -/
theorem zvocnik_pravilo (P r : ℝ) (j : ℝ → ℝ) (hP : 0 < P) (hr : 0 < r) (h : Izvir P j) :
    raven (j r) - raven (j (2 * r)) = 10 * logb 10 4 ∧ |10 * logb 10 4 - 6| < 0.05 := by
  have hp := pi_pos
  obtain ⟨l1, l2⟩ := log2
  obtain ⟨e, e2⟩ := tockast_izvir P j h r hr
  have h0 : 0 < j r := by rw [e]; positivity
  refine ⟨?_, by rw [log4]; exact med (by linarith) (by linarith)⟩
  have : raven (j r) = raven (j (2 * r)) + 10 * logb 10 4 := by
    rw [← raven_krat (by norm_num) (by rw [e2]; positivity), e2]; congr 1; ring
  linarith
example := zvocnik_pravilo 0.1 5 _ (by norm_num) (by norm_num) (izvir_prica 0.1)

/-! ## Bolj natančno -/

/-- pomozno -/
theorem parc {s : ℝ × ℝ → ℝ} (hs : ContDiff ℝ 2 s) (v : ℝ × ℝ) {γ : ℝ → ℝ × ℝ} {τ : ℝ} (hγ : HasDerivAt γ v τ) (u : ℝ × ℝ) :
    HasDerivAt (fun τ => s (γ τ)) (fderiv ℝ s (γ τ) v) τ ∧ HasDerivAt (fun τ => fderiv ℝ s (γ τ) u) (fderiv ℝ (fderiv ℝ s) (γ τ) v u) τ := by
  have h1 : Differentiable ℝ s := hs.differentiable (by norm_num)
  have h2 : Differentiable ℝ (fderiv ℝ s) := (hs.fderiv_right (m := 1) (by norm_num)).differentiable (by norm_num)
  refine ⟨(h1 _).hasFDerivAt.comp_hasDerivAt τ hγ, ?_⟩
  have := ((h2 (γ τ)).hasFDerivAt.comp_hasDerivAt τ hγ).clm_apply (hasDerivAt_const τ u)
  simpa using this

/-- D'Alembertova rešitev je splošna: s spremenljivkama ξ = x − ct, η = x + ct je mešani odvod nič, zato je vsaka dvakrat zvezno odvedljiva
rešitev valovne enačbe oblike f(x − ct) + g(x + ct); in vsaka takšna vsota je rešitev.
trditev: UNI-ULFKKT-FIZ/valovanje#dalembertova-resitev
besedilo: »Z novima spremenljivkama $\xi = x - ct$ in $\eta = x + ct$ se valovna enačba prevede v $\partial^2s/\partial\xi\,\partial\eta = 0$, katere splošna rešitev je $s = f(\xi) + g(\eta)$. Funkciji« -/
theorem dalembertova_resitev (s : ℝ × ℝ → ℝ) (st stt sx sxx : ℝ → ℝ → ℝ) (c : ℝ) (hc : c ≠ 0) (hs : ContDiff ℝ 2 s) (h : Odvodi (fun x t => s (x, t)) st stt sx sxx) :
    (∀ x t, stt x t = c ^ 2 * sxx x t) ↔ ∃ f g : ℝ → ℝ, ContDiff ℝ 2 f ∧ ContDiff ℝ 2 g ∧ ∀ x t, s (x, t) = f (x - c * t) + g (x + c * t) := by
  constructor
  · intro e
    have gx : ∀ x t : ℝ, HasDerivAt (fun x : ℝ => (x, t)) ((1 : ℝ), (0 : ℝ)) x := fun x t => (hasDerivAt_id' x).prodMk (hasDerivAt_const x t)
    have gt : ∀ x t : ℝ, HasDerivAt (fun t : ℝ => (x, t)) ((0 : ℝ), (1 : ℝ)) t := fun x t => (hasDerivAt_const t x).prodMk (hasDerivAt_id' t)
    have e1 : ∀ x t, sx x t = fderiv ℝ s (x, t) (1, 0) := fun x t => (h.hx x t).unique (parc hs _ (gx x t) 0).1
    have e2 : ∀ x t, st x t = fderiv ℝ s (x, t) (0, 1) := fun x t => (h.ht x t).unique (parc hs _ (gt x t) 0).1
    have e3 : ∀ x t, sxx x t = fderiv ℝ (fderiv ℝ s) (x, t) (1, 0) (1, 0) := fun x t => (h.hxx x t).unique (by
      rw [show (fun x => sx x t) = fun x => fderiv ℝ s (x, t) (1, 0) from funext fun x => e1 x t]; exact (parc hs _ (gx x t) _).2)
    have e4 : ∀ x t, stt x t = fderiv ℝ (fderiv ℝ s) (x, t) (0, 1) (0, 1) := fun x t => (h.htt x t).unique (by
      rw [show (fun t => st x t) = fun t => fderiv ℝ s (x, t) (0, 1) from funext fun t => e2 x t]; exact (parc hs _ (gt x t) _).2)
    have d1 : Differentiable ℝ s := hs.differentiable (by norm_num)
    have d2 : Differentiable ℝ (fderiv ℝ s) := (hs.fderiv_right (m := 1) (by norm_num)).differentiable (by norm_num)
    have sim : ∀ p u v, fderiv ℝ (fderiv ℝ s) p u v = fderiv ℝ (fderiv ℝ s) p v u := fun p u v =>
      second_derivative_symmetric (fun y => (d1 y).hasFDerivAt) (d2 p).hasFDerivAt u v
    let q : ℝ → ℝ → ℝ × ℝ := fun ξ η => ((ξ + η) / 2, (η - ξ) / (2 * c))
    let a : ℝ × ℝ := (1 / 2, -1 / (2 * c))
    let b : ℝ × ℝ := (1 / 2, 1 / (2 * c))
    have ha : ∀ ξ η, HasDerivAt (fun ξ => q ξ η) a ξ := fun ξ η =>
      ((((hasDerivAt_id' ξ).add_const η).div_const 2)).prodMk (((hasDerivAt_id' ξ).const_sub η).div_const (2 * c))
    have hb : ∀ ξ η, HasDerivAt (fun η => q ξ η) b η := fun ξ η =>
      ((((hasDerivAt_id' η).const_add ξ).div_const 2)).prodMk (((hasDerivAt_id' η).sub_const ξ).div_const (2 * c))
    have mes : ∀ p, fderiv ℝ (fderiv ℝ s) p a b = 0 := fun p => by
      have k := e p.1 p.2
      rw [e3, e4] at k
      have ea : a = (1 / 2 : ℝ) • ((1 : ℝ), (0 : ℝ)) + (-1 / (2 * c)) • ((0 : ℝ), (1 : ℝ)) := by simp [a]
      have eb : b = (1 / 2 : ℝ) • ((1 : ℝ), (0 : ℝ)) + (1 / (2 * c)) • ((0 : ℝ), (1 : ℝ)) := by simp [b]
      rw [ea, eb]
      simp only [map_add, map_smul, add_apply, smul_apply, smul_eq_mul]
      rw [sim p (0, 1) (1, 0), k]; field_simp; ring
    have Q : ∀ ξ η, fderiv ℝ s (q ξ η) b = fderiv ℝ s (q 0 η) b := fun ξ η =>
      konst (fun ξ => fderiv ℝ s (q ξ η) b) (fun ξ => (parc hs _ (ha ξ η) b).2.congr_deriv (mes _)) ξ 0
    have P : ∀ ξ η, s (q ξ η) - s (q 0 η) = s (q ξ 0) - s (q 0 0) := fun ξ η =>
      konst (fun η => s (q ξ η) - s (q 0 η)) (fun η => ((parc hs _ (hb ξ η) 0).1.sub (parc hs _ (hb 0 η) 0).1).congr_deriv (by rw [Q, sub_self])) η 0
    refine ⟨fun ξ => s (q ξ 0), fun η => s (q 0 η) - s (q 0 0), hs.comp (by unfold q; fun_prop), (hs.comp (by unfold q; fun_prop)).sub contDiff_const, fun x t => ?_⟩
    have k := P (x - c * t) (x + c * t)
    have eq : q (x - c * t) (x + c * t) = (x, t) := by simp only [q]; ext <;> simp only <;> field_simp <;> ring
    rw [eq] at k
    simp only; linarith
  · rintro ⟨f, g, hf, hg, e⟩ x t
    have r : ∀ f : ℝ → ℝ, ContDiff ℝ 2 f → (∀ u, HasDerivAt f (deriv f u) u) ∧ ∀ u, HasDerivAt (deriv f) (deriv (deriv f) u) u := fun f hf =>
      ⟨fun u => (hf.differentiable (by norm_num) u).hasDerivAt, fun u => ((hf.deriv' (n := 1)).differentiable (by norm_num) u).hasDerivAt⟩
    have k := dal_odv c (r f hf).1 (r f hf).2 (r g hg).1 (r g hg).2
    have es : (fun x t => s (x, t)) = fun x t => f (x - c * t) + g (x + c * t) := by funext x t; exact e x t
    rw [es] at h
    have h1 : st = _ := funext fun x => funext fun t => (h.ht x t).unique (k.ht x t)
    have h2 : sx = _ := funext fun x => funext fun t => (h.hx x t).unique (k.hx x t)
    subst h1 h2
    rw [(h.htt x t).unique (k.htt x t), (h.hxx x t).unique (k.hxx x t)]; ring
example := (dalembertova_resitev (fun p => val 1 2 6 p.1 p.2) _ _ _ _ 3 (by norm_num) (by unfold val; fun_prop) (val_odv 1 2 6)).1 (fun x t => by ring)

/-- Newton je vzel izotermni modul K = p namesto κp: dobil je √1,4 ≈ 1,18-krat, to je približno 15 % premajhno hitrost.
trditev: UNI-ULFKKT-FIZ/valovanje#newtonova-napaka
besedilo: »**Newtonova napaka.** Newton je za zrak vzel izotermni stisljivostni modul $K = p$ namesto adiabatnega $K = \kappa p$ in dobil $\sqrt{1{,}4} \approx 1{,}18$-krat, torej približno $15\,\%$ premajhno hitrost.« -/
theorem newtonova_napaka (p ρ cN cL : ℝ) (hp : 0 < p) (hρ : 0 < ρ) (hN : cN = √(p / ρ)) (hL : cL = √(1.4 * p / ρ)) :
    cL / cN = √1.4 ∧ |√1.4 - 1.18| < 0.005 ∧ |(cL - cN) / cL * 100 - 15| < 0.5 := by
  obtain ⟨h1, h2⟩ := koren_med (u := 1.4) (lo := 1.1832) (hi := 1.1833) (by norm_num) (by norm_num) (by norm_num)
  have n0 : 0 < cN := by rw [hN]; positivity
  have e : cL = √1.4 * cN := by rw [hL, hN, mul_div_assoc, Real.sqrt_mul (by norm_num)]
  refine ⟨by rw [e]; field_simp, med (by linarith) (by linarith), ?_⟩
  rw [e, show (√1.4 * cN - cN) / (√1.4 * cN) * 100 = (√1.4 - 1) * 100 / √1.4 by field_simp]
  exact med_del (by linarith) (by linarith) (by linarith)
example := newtonova_napaka 1 1 _ _ one_pos one_pos rfl rfl

/-! ## Preveri se -/

/-- Zvok 680 Hz pri 340 m/s: sinusno valovanje s ω/k = 340 in 1/t₀ = 680 ima λ = 340/680.
pomozno -/
theorem kv1 {s₀ k w lam t₀ : ℝ} (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hc : w / k = 340) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : 1 / t₀ = 680) : lam = 340 / 680 := by
  have e := (povzetek_sinusno s₀ k w lam t₀ _ hs hk hw hl ht rfl).2.2.1
  rw [hc, hν] at e; rw [← e]; field_simp
/-- pomozno -/
theorem kv_prica : 0 < 2 * π * 680 / 340 ∧ 0 < 2 * π * 680 ∧ 2 * π * 680 / (2 * π * 680 / 340) = 340 ∧ 1 / (2 * π / (2 * π * 680)) = 680 := by
  have := pi_pos; refine ⟨by positivity, by positivity, by field_simp, by field_simp⟩

/-- Napačen odgovor 2,0: to je obrnjeno razmerje ν/c = 680/340, ne valovna dolžina c/ν.
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-obrnjeno
besedilo: »Razmerje je obrnjeno: $\lambda = c/\nu$, ne $\nu/c$. Preveri enote: $\mathrm{Hz}/(\mathrm{m/s})$ ni meter.« -/
theorem kviz_obrnjeno (s₀ k w lam t₀ : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hc : w / k = 340) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : 1 / t₀ = 680) : lam = w / k / (1 / t₀) ∧ (680 / 340 : ℝ) = 2.0 ∧ lam ≠ 680 / 340 := by
  rw [kv1 hs hk hw hc hl ht hν, hc, hν]; norm_num
example := kviz_obrnjeno 1 _ _ _ _ one_ne_zero kv_prica.1 kv_prica.2.1 kv_prica.2.2.1 ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).1)
  ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).2) kv_prica.2.2.2

/-- Napačen odgovor 0,25: c/ν je deljeno še z 2; to bi bila dolžina strune l pri osnovnem nihanju (λ = 2l), ne valovna dolžina.
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-polovica
besedilo: »Delil si še z 2, kot da bi računal valovno dolžino na struni ($\lambda = 2l$). Za potujoče valovanje velja kar $\lambda = c/\nu$.« -/
theorem kviz_polovica (s₀ k w lam t₀ : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hc : w / k = 340) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : 1 / t₀ = 680) :
    lam / 2 = 0.25 ∧ lam ≠ 0.25 ∧ Osnovna (Vpeta 340 0.25) 680 ∧ lam = 2 * 0.25 := by
  have := (vpeta12 (c := 340) (l := 0.25) (by norm_num) (by norm_num)).1
  rw [kv1 hs hk hw hc hl ht hν]
  norm_num at this ⊢; exact this
example := kviz_polovica 1 _ _ _ _ one_ne_zero kv_prica.1 kv_prica.2.1 kv_prica.2.2.1 ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).1)
  ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).2) kv_prica.2.2.2

/-- Rešitev: λ = c/ν = 340/680 m = 0,50 m; 2,0 je obrnjeno razmerje.
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-valovna-dolzina
besedilo: »$\lambda = c/\nu = 340/680\,\mathrm{m} = 0{,}50\,\mathrm{m}$. $2{,}0\,\mathrm{m}$ je obrnjeno razmerje.« -/
theorem kviz_valovna_dolzina (s₀ k w lam t₀ : ℝ) (hs : s₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (hc : w / k = 340) (hl : Perioda (fun x => val s₀ k w x 0) lam)
    (ht : Perioda (fun t => val s₀ k w 0 t) t₀) (hν : 1 / t₀ = 680) : lam = 340 / 680 ∧ lam = 0.50 ∧ (680 / 340 : ℝ) = 2.0 ∧ (0.50 : ℝ) ≠ 2.0 := by
  rw [kv1 hs hk hw hc hl ht hν]; norm_num
example := kviz_valovna_dolzina 1 _ _ _ _ one_ne_zero kv_prica.1 kv_prica.2.1 kv_prica.2.2.1 ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).1)
  ((val_per one_ne_zero kv_prica.1 kv_prica.2.1 0 0).2) kv_prica.2.2.2

/-- Štirikratna sila na isti struni da dvakratno osnovno frekvenco (ne štirikratne in ne enake).
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-stirikratna-sila
besedilo: »$\nu_1 = c/(2l)$ in $c = \sqrt{F/\mu}$, zato je $\nu_1 \propto \sqrt{F}$; $\sqrt{4} = 2$.« -/
theorem kviz_stirikratna_sila (F μ l ν ν' : ℝ) (hF : 0 < F) (hμ : 0 < μ) (hl : 0 < l) (h : Osnovna (Vpeta (√(F / μ)) l) ν)
    (h' : Osnovna (Vpeta (√(4 * F / μ)) l) ν') : ν = √(F / μ) / (2 * l) ∧ √4 = (2 : ℝ) ∧ ν' = 2 * ν ∧ ν' ≠ 4 * ν ∧ ν' ≠ ν := by
  have e := h.unique (vpeta12 (Real.sqrt_pos.2 (by positivity)) hl).1
  have e' := h'.unique (vpeta12 (Real.sqrt_pos.2 (by positivity)) hl).1
  have s4 : √4 = (2 : ℝ) := koren_je (by norm_num) (by norm_num)
  have p : 0 < ν := by rw [e]; positivity
  have k : ν' = 2 * ν := by rw [e', e, mul_div_assoc, Real.sqrt_mul (by norm_num), s4]; ring
  exact ⟨e, s4, k, by rw [k]; intro h; linarith, by rw [k]; intro h; linarith⟩
example := kviz_stirikratna_sila 1 1 1 _ _ one_pos one_pos one_pos ((vpeta12 (by positivity) one_pos).1) ((vpeta12 (by positivity) one_pos).1)

/-- Naslednja lastna frekvenca zaprte piščali je 3ν₁; 2ν₁ in 4ν₁ (soda večkratnika) nista lastni.
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-zaprta
besedilo: »možni le lihi večkratniki: $\nu_1$, $3\nu_1$, $5\nu_1$ …« -/
theorem kviz_zaprta (c l ν₁ ν₂ : ℝ) (hc : 0 < c) (hl : 0 < l) (h : Osnovna (Zaprta c l) ν₁) (h' : Druga (Zaprta c l) ν₂) :
    ν₂ = 3 * ν₁ ∧ ¬Zaprta c l (2 * ν₁) ∧ ¬Zaprta c l (4 * ν₁) ∧ Zaprta c l (5 * ν₁) := by
  have e := h.unique (zaprta12 hc hl).1
  have k := (zaprta_piscal c l hc hl).2.2
  refine ⟨by rw [druga_en h' (zaprta12 hc hl).2, e], ?_, ?_, ?_⟩ <;> rw [e]
  · intro hh; exact absurd ((k 2).1 (by exact_mod_cast hh)) (by decide)
  · intro hh; exact absurd ((k 4).1 (by exact_mod_cast hh)) (by decide)
  · exact_mod_cast (k 5).2 (by decide)
example := kviz_zaprta 340 1 _ _ (by norm_num) (by norm_num) ((zaprta12 (by norm_num) (by norm_num)).1) ((zaprta12 (by norm_num) (by norm_num)).2)

/-- Desetkratna jakost: raven zraste za 10·log₁₀ 10 = 10 dB, ne za 1 dB; raven se ne pomnoži z 10 (razen če je 10/9 dB).
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-desetkrat
besedilo: »$\Delta L = 10\,\mathrm{dB} \cdot \log_{10}10 = 10\,\mathrm{dB}$. Raven je logaritemska, zato se ne pomnoži z istim faktorom kot jakost.« -/
theorem kviz_desetkrat (j : ℝ) (hj : 0 < j) : raven (10 * j) - raven j = 10 * logb 10 10 ∧ raven (10 * j) - raven j = 10 ∧
    (raven (10 * j) = 10 * raven j ↔ raven j = 10 / 9) := by
  have e := raven_krat (a := 10) (by norm_num) hj
  have l : logb 10 (10 : ℝ) = 1 := logb_self_eq_one (by norm_num)
  refine ⟨by rw [e]; ring, by rw [e, l]; ring, ?_⟩
  rw [e, l]; constructor <;> intro h <;> linarith
example := kviz_desetkrat 1 one_pos

/-- Dvakratna moč da na istem mestu dvakratno jakost in 10·log₁₀ 2 ≈ 3 dB več; 6 dB je štirikratna, 10 dB desetkratna jakost.
trditev: UNI-ULFKKT-FIZ/valovanje#kviz-sosed
besedilo: »Jakost je na istem mestu sorazmerna z močjo, zato je $\Delta L = 10\,\mathrm{dB} \cdot \log_{10}2 \approx 3\,\mathrm{dB}$. Za občutek »dvakrat glasneje« je potrebnih okoli $10\,\mathrm{dB}$.« -/
theorem kviz_sosed (P r : ℝ) (j j' : ℝ → ℝ) (hP : 0 < P) (hr : 0 < r) (h : Izvir P j) (h' : Izvir (2 * P) j') :
    j' r = 2 * j r ∧ raven (j' r) - raven (j r) = 10 * logb 10 2 ∧ |raven (j' r) - raven (j r) - 3| < 0.05 ∧
      |raven (4 * j r) - raven (j r) - 6| < 0.05 ∧ raven (10 * j r) - raven (j r) = 10 := by
  have hp := pi_pos
  obtain ⟨l1, l2⟩ := log2
  have e := (tockast_izvir _ j h r hr).1
  have e' : j' r = 2 * j r := by rw [e, (tockast_izvir _ j' h' r hr).1]; ring
  have h0 : 0 < j r := by rw [e]; positivity
  have k : raven (j' r) - raven (j r) = 10 * logb 10 2 := by rw [e', raven_krat (by norm_num) h0]; ring
  refine ⟨e', k, by rw [k]; exact med (by linarith) (by linarith), ?_, (kviz_desetkrat _ h0).2.1⟩
  rw [raven_krat (by norm_num) h0, log4]; exact med (by linarith) (by linarith)
example := kviz_sosed 1 2 _ _ one_pos (by norm_num) (izvir_prica 1) (izvir_prica (2 * 1))

end Evklid.Lekcije.UNI_ULFKKT_FIZ.Valovanje
