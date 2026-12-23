/-
vir: content/lessons/FIZ-TEK-SS/elektrostatika.md
sha256: d06e68d0bce834bbf243a6baa09f9050beb3bbec17d2f17a0a71395147af298d
Model: količine so realna števila v osnovnih enotah SI (C, N, V, m, F, J), enote so izpuščene; μ = 10⁻⁶, n = 10⁻⁹, k = 10³. Coulombov
zakon je definicija `Coul` (velikost s predznakom: pozitivna = odboj) in vektorsko `Fv` v poljubnem evklidskem prostoru; polje `Ev` je sila
na enoto naboja, potencial `Vt` = kQ/r je izpeljan kot limita dela polja na enoto naboja do zelo oddaljene točke. Ploščati kondenzator
je struktura `Plosci`: polje Q/(ε_r ε₀ S), U = E·d, C = Q/U. Energija kondenzatorja je integral napetosti q/C po naboju. »≈« in
zaokrožene vrednosti so dokazani z mejami na zapisana mesta. Teža iona Na⁺: masa 23·1,66·10⁻²⁷ kg, g = 9,81 m/s²; pri primerjavi z gravitacijo
G = 6,67·10⁻¹¹ in masa protona 1,67·10⁻²⁷ kg (teh dveh podatkov lekcija ne navaja).
Ni v Leanu: polje ene velike plošče Q/(2ε₀S) (Gaussov zakon; v izreku o kondenzatorju je predpostavka), da resnični naboji ubogajo zakone (izkustvo), definicije enot in 1 F = 1 C/V, silnice in ekvipotencialne ploskve kot risba,
probojna trdnost zraka, prevodnik v ravnovesju in potencial kovinske krogle, izguba polovice energije v žicah, zgodbe o iskri, živcu in EKG,
simulacije, analogija s kamnom in plastnicami.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.FIZ_TEK_SS.Elektrostatika

open Real Filter Topology

/-- Konstanta v Coulombovem zakonu, zaokrožena kot v lekciji. -/
noncomputable def k9 : ℝ := 9.0 * 10 ^ 9
/-- Influenčna konstanta. -/
noncomputable def eps0 : ℝ := 8.85 * 10 ^ (-12 : ℤ)
/-- Osnovni naboj. -/
noncomputable def e0 : ℝ := 1.6 * 10 ^ (-19 : ℤ)
/-- Masa protona. -/
noncomputable def mp : ℝ := 1.67 * 10 ^ (-27 : ℤ)
/-- Coulombova sila s predznakom (pozitivna je odbojna). -/
noncomputable def Coul (k q₁ q₂ r : ℝ) : ℝ := k * (q₁ * q₂) / r ^ 2
/-- Jakost polja točkastega naboja. -/
noncomputable def Et (k Q r : ℝ) : ℝ := k * Q / r ^ 2
/-- Potencial točkastega naboja. -/
noncomputable def Vt (k Q r : ℝ) : ℝ := k * Q / r
/-- Vektor polja naboja Q v točki A, merjen v točki P. -/
noncomputable def Ev {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q : ℝ) (A P : V) : V :=
  (k * Q / ‖P - A‖ ^ 3) • (P - A)
/-- Vektor sile naboja q₁ v točki A na naboj q₂ v točki B. -/
noncomputable def Fv {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k q₁ q₂ : ℝ) (A B : V) : V :=
  q₂ • Ev k q₁ A B
/-- Delo polja točkastega naboja na enoto naboja od razdalje a do razdalje b. -/
noncomputable def delo1 (k Q a b : ℝ) : ℝ := ∫ x in a..b, Et k Q x
/-- Energija kondenzatorja: delo, ko naboj po delih nosimo čez trenutno napetost q/C. -/
noncomputable def Wk (C Q : ℝ) : ℝ := ∫ q in (0 : ℝ)..Q, q / C

/-- Ploščati kondenzator z nabojem Q in napetostjo U ≠ 0. -/
structure Plosci (εr ε S d Q E U C : ℝ) : Prop where
  polje : E = Q / (εr * ε * S)
  napetost : U = E * d
  kapaciteta : C = Q / U

/-! ## Pomožno -/

/-- pomozno -/
theorem neg_iff_desno {a c : ℝ} (hc : 0 < c) : a * c < 0 ↔ a < 0 :=
  ⟨fun h => by by_contra hh; exact absurd (mul_nonneg (not_lt.1 hh) hc.le) (not_le.2 h), fun h => mul_neg_of_neg_of_pos h hc⟩

/-- pomozno -/
theorem preuredi (a k b c : ℝ) : a * (k * b / c) = k * (b * a / c) := by ring

/-- pomozno -/
theorem Coul_Et (k Q q r : ℝ) : Coul k Q q r = q * Et k Q r := by unfold Coul Et; ring

/-- pomozno -/
theorem Ev_norm {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q : ℝ) (hk : 0 ≤ k) (A P : V) (h : P ≠ A) :
    ‖Ev k Q A P‖ = k * |Q| / ‖P - A‖ ^ 2 := by
  have : 0 < ‖P - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  unfold Ev
  rw [norm_smul, Real.norm_eq_abs, abs_div, abs_mul, abs_of_nonneg hk, abs_of_pos (pow_pos this 3)]
  field_simp

/-- pomozno -/
theorem Ev_smer {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q : ℝ) (A P : V) (h : P ≠ A) :
    inner ℝ (Ev k Q A P) (P - A) = Q * (k / ‖P - A‖) := by
  have : 0 < ‖P - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  unfold Ev
  rw [real_inner_smul_left, real_inner_self_eq_norm_sq]
  field_simp

/-- pomozno -/
theorem delo1_V (k Q a b : ℝ) (ha : 0 < a) (hb : 0 < b) : delo1 k Q a b = Vt k Q a - Vt k Q b := by
  unfold delo1 Et Vt
  have hd : ∀ x ∈ Set.uIcc a b, HasDerivAt (fun x => -(k * Q / x)) (k * Q / x ^ 2) x := by
    intro x hx
    have hx0 : x ≠ 0 := by
      have := (Set.mem_uIcc.1 hx); rcases this with h | h <;> linarith [h.1] |> ne_of_gt
    exact (((hasDerivAt_inv hx0).const_mul (-(k * Q))).congr_deriv (by ring)).congr_of_eventuallyEq
      (Eventually.of_forall fun y => by simp only [div_eq_mul_inv]; ring)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · ring
  · apply ContinuousOn.intervalIntegrable
    intro x hx
    have hx0 : x ≠ 0 := by
      have := (Set.mem_uIcc.1 hx); rcases this with h | h <;> linarith [h.1] |> ne_of_gt
    exact ContinuousAt.continuousWithinAt (by fun_prop (disch := positivity))

/-- pomozno -/
theorem Wk_eq (C Q : ℝ) : Wk C Q = Q ^ 2 / (2 * C) := by
  unfold Wk
  rw [intervalIntegral.integral_div, integral_id]; ring

/-- pomozno -/
theorem Wk_QU {C Q U : ℝ} (hU : U ≠ 0) (hQ : Q ≠ 0) (h : C = Q / U) : Wk C Q = 1 / 2 * Q * U := by
  rw [Wk_eq, h]; field_simp

/-- pomozno -/
theorem Plosci.C_eq {εr ε S d Q E U C : ℝ} (h : Plosci εr ε S d Q E U C) (hU : U ≠ 0) : C = εr * ε * S / d := by
  obtain ⟨a, b, c⟩ := h
  have hE : E ≠ 0 := by rintro rfl; exact hU (by rw [b]; ring)
  have hd : d ≠ 0 := by rintro rfl; exact hU (by rw [b]; ring)
  have hQ : Q ≠ 0 := by rintro rfl; exact hE (by rw [a]; ring)
  have hn : εr * ε * S ≠ 0 := by intro h0; exact hE (by rw [a, h0]; ring)
  rw [c, b, a]; field_simp

/-- pomozno -/
theorem Plosci.obstaja {εr ε S d Q : ℝ} (h : 0 < εr * ε * S) (hd : 0 < d) (hQ : 0 < Q) :
    Plosci εr ε S d Q (Q / (εr * ε * S)) (Q / (εr * ε * S) * d) (Q / (Q / (εr * ε * S) * d)) ∧ Q / (εr * ε * S) * d ≠ 0 :=
  ⟨⟨rfl, rfl, rfl⟩, by positivity⟩

/-! ## Coulombov zakon -/

/-- Razlaga: a-krat večji prvi in b-krat večji drugi naboj dasta ab-krat večjo silo, c-kratna razdalja c²-krat manjšo.
trditev: FIZ-TEK-SS/elektrostatika#sorazmerja
besedilo: »sila med njima sorazmerna z obema nabojema in obratno sorazmerna s kvadratom razdalje« -/
theorem sorazmerja (k q₁ q₂ r a b c : ℝ) :
    Coul k (a * q₁) q₂ r = a * Coul k q₁ q₂ r ∧ Coul k q₁ (b * q₂) r = b * Coul k q₁ q₂ r ∧
      Coul k q₁ q₂ (c * r) = Coul k q₁ q₂ r / c ^ 2 := by
  unfold Coul; refine ⟨by ring, by ring, ?_⟩
  rw [mul_pow, div_div, mul_comm (r ^ 2)]

/-- Razlaga: 50 nC in 50 nC na razdalji 3 cm.
trditev: FIZ-TEK-SS/elektrostatika#prvi-racun
besedilo: »$$F = 9{,}0 \cdot 10^{9} \cdot \frac{(50 \cdot 10^{-9})^2}{0{,}03^2}\,\mathrm{N} = 0{,}025\,\mathrm{N}$$« -/
theorem prvi_racun : Coul 9.0e9 (50 * 10 ^ (-9 : ℤ)) (50 * 10 ^ (-9 : ℤ)) 0.03 = 0.025 ∧
    Coul 9.0e9 (50 * 10 ^ (-9 : ℤ)) (50 * 10 ^ (-9 : ℤ)) 0.03 = 9.0 * 10 ^ 9 * ((50 * 10 ^ (-9 : ℤ)) ^ 2 / 0.03 ^ 2) := by
  unfold Coul; norm_num

/-- Razlaga: teža kroglice z maso 2 g (g = 9,81 m/s²) je zaokroženo 0,020 N, manj od električne sile.
trditev: FIZ-TEK-SS/elektrostatika#teza-kroglice
besedilo: »Kroglica z maso $2\,\mathrm{g}$ ima težo le $0{,}020\,\mathrm{N}$. Električna sila med dvema drobcema naboja je torej večja od teže.« -/
theorem teza_kroglice : |(2 * 10 ^ (-3 : ℤ) * 9.81 : ℝ) - 0.020| < 0.0005 ∧
    2 * 10 ^ (-3 : ℤ) * 9.81 < Coul k9 (50 * 10 ^ (-9 : ℤ)) (50 * 10 ^ (-9 : ℤ)) 0.03 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by unfold Coul k9; norm_num⟩

/-- Coulombov zakon iz izmerjenih sorazmerij: če je sila sorazmerna z vsakim nabojem in obratno sorazmerna s kvadratom razdalje,
je F = k q₁q₂/r² z natanko eno konstanto k.
trditev: FIZ-TEK-SS/elektrostatika#coulomb
besedilo: »$$F = k\,\frac{q_1 q_2}{r^2}$$« -/
theorem coulomb (F : ℝ → ℝ → ℝ → ℝ) (h1 : ∀ a q₁ q₂ r, F (a * q₁) q₂ r = a * F q₁ q₂ r)
    (h2 : ∀ a q₁ q₂ r, F q₁ (a * q₂) r = a * F q₁ q₂ r) (h3 : ∀ c q₁ q₂ r, 0 < c → F q₁ q₂ (c * r) = F q₁ q₂ r / c ^ 2) :
    ∃! k : ℝ, ∀ q₁ q₂ r, 0 < r → F q₁ q₂ r = k * (q₁ * q₂ / r ^ 2) := by
  refine ⟨F 1 1 1, fun q₁ q₂ r hr => ?_, fun k hk => ?_⟩
  · have a := h1 q₁ 1 q₂ r
    have b := h2 q₂ 1 1 r
    have c := h3 r 1 1 1 hr
    rw [mul_one] at a b c
    rw [a, b, c]; ring
  · have := hk 1 1 1 one_pos
    rw [this]; ring

example := coulomb (Coul 5) (fun a q₁ q₂ r => (sorazmerja 5 q₁ q₂ r a 1 1).1) (fun a q₁ q₂ r => (sorazmerja 5 q₁ q₂ r 1 a 1).2.1)
  (fun c q₁ q₂ r _ => (sorazmerja 5 q₁ q₂ r 1 1 c).2.2)

/-- Vrednost k iz influenčne konstante, zaokrožena na zapisani mesti 9,0·10⁹.
trditev: FIZ-TEK-SS/elektrostatika#konstanta
besedilo: »Konstanto pišemo tudi kot $k = \frac{1}{4\pi\varepsilon_0}$, kjer je $\varepsilon_0 = 8{,}85 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$ influenčna konstanta.« -/
theorem konstanta : |1 / (4 * π * eps0) - 9.0 * 10 ^ 9| < 0.05 * 10 ^ 9 := by
  have h1 := Real.pi_gt_d4; have h2 := Real.pi_lt_d4
  have e : 1 / (4 * π * eps0) = 1000000000000 / (35.4 * π) := by unfold eps0; field_simp; norm_num
  have hp : 0 < 35.4 * π := by positivity
  rw [e, abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; norm_num at *; nlinarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; norm_num at *; nlinarith

/-- Sila leži na zveznici, ima velikost k|q₁q₂|/r² in kaže stran od prvega naboja natanko pri istoimenskih, proti njemu pa natanko pri
raznoimenskih nabojih.
trditev: FIZ-TEK-SS/elektrostatika#odboj
besedilo: »Istoimenska naboja se odbijata, raznoimenska privlačita. Sila leži na zveznici nabojev.« -/
theorem odboj {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q₁ q₂ : ℝ} (hk : 0 < k) {A B : V} (h : B ≠ A) :
    (0 < inner ℝ (Fv k q₁ q₂ A B) (B - A) ↔ 0 < q₁ * q₂) ∧ (inner ℝ (Fv k q₁ q₂ A B) (B - A) < 0 ↔ q₁ * q₂ < 0) ∧
      ∃ c : ℝ, Fv k q₁ q₂ A B = c • (B - A) := by
  have hn : 0 < ‖B - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  have e : inner ℝ (Fv k q₁ q₂ A B) (B - A) = q₁ * q₂ * (k / ‖B - A‖) := by
    unfold Fv; rw [real_inner_smul_left, Ev_smer _ _ _ _ h]; ring
  have hc : 0 < k / ‖B - A‖ := by positivity
  rw [e]
  exact ⟨mul_pos_iff_of_pos_right hc, neg_iff_desno hc, _, by unfold Fv Ev; rw [smul_smul]⟩

example := odboj (V := ℝ) (k := 1) (q₁ := 1) (q₂ := -1) one_pos (A := 0) (B := 1) one_ne_zero

/-- Povzetek: velikost vektorja sile je k q₁q₂/r², istoimenska naboja (q₁q₂ > 0) se odbijata.
trditev: FIZ-TEK-SS/elektrostatika#povzetek-coulomb
besedilo: »Coulombov zakon: $F = k\frac{q_1 q_2}{r^2}$, $k = 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/C^2}$; istoimenska naboja se odbijata.« -/
theorem povzetek_coulomb {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {q₁ q₂ : ℝ} (hq : 0 < q₁ * q₂) {A B : V}
    (h : B ≠ A) : ‖Fv (9.0 * 10 ^ 9) q₁ q₂ A B‖ = 9.0 * 10 ^ 9 * (q₁ * q₂ / ‖B - A‖ ^ 2) ∧
      0 < inner ℝ (Fv (9.0 * 10 ^ 9) q₁ q₂ A B) (B - A) := by
  refine ⟨?_, (odboj (by norm_num) h).1.2 hq⟩
  unfold Fv
  rw [norm_smul, Ev_norm _ _ (by norm_num) _ _ h, Real.norm_eq_abs, ← abs_of_pos hq, abs_mul]; exact preuredi _ _ _ _

example := povzetek_coulomb (V := ℝ) (q₁ := 1) (q₂ := 2) (by norm_num) (A := 0) (B := 1) one_ne_zero

/-- Premislek: med nabojema q in 4q na razdalji d je tretji naboj Q (poljubnega predznaka) v ravnovesju natanko pri x = d/3;
to je natanko pri d − x = 2x, torej bliže manjšemu naboju in dvakrat dlje od večjega.
trditev: FIZ-TEK-SS/elektrostatika#ravnovesje
besedilo: »Bliže manjšemu. Sili sta enako veliki, ko velja enačba $\frac{kq}{x^2} = \frac{4kq}{(d-x)^2}$, kjer je $x$ razdalja od $+q$. Iz nje sledi enačba $d - x = 2x$, torej $x = \frac{d}{3}$. Štirikrat večji naboj mora biti dvakrat dlje, ker sila pada s kvadratom razdalje. Predznak tretjega naboja ni pomemben.« -/
theorem ravnovesje {k q Q d x : ℝ} (hk : 0 < k) (hq : 0 < q) (hQ : Q ≠ 0) (h0 : 0 < x) (h1 : x < d) :
    (Coul k q Q x = Coul k (4 * q) Q (d - x) ↔ k * q / x ^ 2 = 4 * k * q / (d - x) ^ 2) ∧
    (k * q / x ^ 2 = 4 * k * q / (d - x) ^ 2 ↔ d - x = 2 * x) ∧ (d - x = 2 * x ↔ x = d / 3) ∧ (x = d / 3 → x < d - x) := by
  have h2 : 0 < d - x := by linarith
  have hkq : 0 < k * q := by positivity
  refine ⟨?_, ?_, ⟨fun h => by linarith, fun h => by linarith⟩, fun h => by linarith⟩
  · have e1 : Coul k q Q x = Q * (k * q / x ^ 2) := by unfold Coul; ring
    have e2 : Coul k (4 * q) Q (d - x) = Q * (4 * k * q / (d - x) ^ 2) := by unfold Coul; ring
    rw [e1, e2]; exact mul_right_inj' hQ
  · rw [div_eq_div_iff (by positivity) (by positivity)]
    constructor
    · intro h
      have h3 : (d - x) ^ 2 = (2 * x) ^ 2 := mul_left_cancel₀ hkq.ne' (by linarith)
      exact (pow_left_inj₀ h2.le (by linarith) two_ne_zero).1 h3
    · intro h; rw [h]; ring

example := ravnovesje (k := 1) (q := 1) (Q := -1) (d := 3) (x := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (ravnovesje (k := 1) (q := 1) (Q := -1) (d := 3) (x := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2.2.2 (by norm_num)

/-- Analogija: iz istih sorazmerij (z obema masama oziroma nabojema, obratno s kvadratom razdalje) sledita zakona enake oblike; med
silama je razmerje, ki od razdalje ni odvisno.
trditev: FIZ-TEK-SS/elektrostatika#tabela-sila
besedilo: »| $F = G\frac{m_1 m_2}{r^2}$ | $F = k\frac{q_1 q_2}{r^2}$ |« -/
theorem tabela_sila (Fg Fe : ℝ → ℝ → ℝ → ℝ) (g1 : ∀ a x y r, Fg (a * x) y r = a * Fg x y r)
    (g2 : ∀ a x y r, Fg x (a * y) r = a * Fg x y r) (g3 : ∀ c x y r, 0 < c → Fg x y (c * r) = Fg x y r / c ^ 2)
    (h1 : ∀ a x y r, Fe (a * x) y r = a * Fe x y r) (h2 : ∀ a x y r, Fe x (a * y) r = a * Fe x y r)
    (h3 : ∀ c x y r, 0 < c → Fe x y (c * r) = Fe x y r / c ^ 2) :
    (∃ G : ℝ, ∀ m₁ m₂ r, 0 < r → Fg m₁ m₂ r = G * (m₁ * m₂ / r ^ 2)) ∧
      ∃ k : ℝ, ∀ q₁ q₂ r, 0 < r → Fe q₁ q₂ r = k * (q₁ * q₂ / r ^ 2) :=
  ⟨(coulomb Fg g1 g2 g3).exists, (coulomb Fe h1 h2 h3).exists⟩

example := tabela_sila (Coul 5) (Coul 7) (fun a x y r => (sorazmerja 5 x y r a 1 1).1) (fun a x y r => (sorazmerja 5 x y r 1 a 1).2.1)
  (fun c x y r _ => (sorazmerja 5 x y r 1 1 c).2.2) (fun a x y r => (sorazmerja 7 x y r a 1 1).1) (fun a x y r => (sorazmerja 7 x y r 1 a 1).2.1)
  (fun c x y r _ => (sorazmerja 7 x y r 1 1 c).2.2)

/-- Električna sila med protonoma je pri vsaki razdalji okoli 10³⁶-krat večja od gravitacijske (G = 6,67·10⁻¹¹).
trditev: FIZ-TEK-SS/elektrostatika#protona
besedilo: »električna sila je ogromno močnejša: med dvema protonoma je okoli $10^{36}$-krat večja od gravitacijske.« -/
theorem protona {r : ℝ} (hr : 0 < r) : 10 ^ 36 < Coul k9 e0 e0 r / (6.67 * 10 ^ (-11 : ℤ) * (mp * mp) / r ^ 2) ∧
    Coul k9 e0 e0 r / (6.67 * 10 ^ (-11 : ℤ) * (mp * mp) / r ^ 2) < 1.3 * 10 ^ 36 := by
  have : Coul k9 e0 e0 r / (6.67 * 10 ^ (-11 : ℤ) * (mp * mp) / r ^ 2) = k9 * (e0 * e0) / (6.67 * 10 ^ (-11 : ℤ) * (mp * mp)) := by
    unfold Coul; field_simp
  rw [this]; unfold k9 e0 mp; constructor <;> norm_num

example := protona (r := 1) one_pos

/-! ## Polje -/

/-- Količnik sile in naboja je pri vsakem preizkusnem naboju enak; za kroglici je 5,0·10⁵ N/C.
trditev: FIZ-TEK-SS/elektrostatika#kolicnik
besedilo: »Vrni se h kroglicama in deli silo na drugo kroglico z njenim nabojem: $\frac{0{,}025\,\mathrm{N}}{50 \cdot 10^{-9}\,\mathrm{C}} = 5{,}0 \cdot 10^{5}\,\mathrm{N/C}$. Ta količnik ni odvisen od druge kroglice.« -/
theorem kolicnik {q : ℝ} (hq : q ≠ 0) : (0.025 / (50 * 10 ^ (-9 : ℤ)) : ℝ) = 5.0 * 10 ^ 5 ∧
    Coul k9 (50 * 10 ^ (-9 : ℤ)) q 0.03 / q = 5.0 * 10 ^ 5 := by
  refine ⟨by norm_num, ?_⟩
  rw [Coul_Et, mul_div_cancel_left₀ _ hq]; unfold Et k9; norm_num

example := kolicnik (q := 2) two_ne_zero

/-- E = F/q je natanko tista vrednost, za katero je sila F = qE.
trditev: FIZ-TEK-SS/elektrostatika#jakost
besedilo: »$$E = \frac{F}{q}$$« -/
theorem jakost {F q E : ℝ} (hq : q ≠ 0) : E = F / q ↔ F = q * E := by
  rw [eq_div_iff hq, mul_comm, eq_comm]

example := jakost (F := 1) (q := 2) (E := 1 / 2) two_ne_zero

/-- Polje točkastega naboja iz Coulombovega zakona in E = F/q.
trditev: FIZ-TEK-SS/elektrostatika#polje-tocke
besedilo: »$$E = k\,\frac{Q}{r^2}$$« -/
theorem polje_tocke {k Q q r F E : ℝ} (hq : q ≠ 0) (hF : F = k * (Q * q) / r ^ 2) (hE : E = F / q) : E = k * (Q / r ^ 2) := by
  rw [hE, hF]; field_simp

example := polje_tocke (k := 1) (Q := 1) (q := 2) (r := 1) two_ne_zero rfl rfl

/-- Smer polja: sila na pozitiven naboj ima smer polja; polje kaže stran od pozitivnega in proti negativnemu naboju.
trditev: FIZ-TEK-SS/elektrostatika#smer
besedilo: »Kaže v smeri sile na pozitiven naboj: stran od pozitivnega in proti negativnemu naboju.« -/
theorem smer {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k Q q : ℝ} (hk : 0 < k) (hq : 0 < q) {A P : V} (h : P ≠ A) :
    (Fv k Q q A P = q • Ev k Q A P) ∧ SameRay ℝ (Fv k Q q A P) (Ev k Q A P) ∧
      (0 < Q → 0 < inner ℝ (Ev k Q A P) (P - A)) ∧ (Q < 0 → inner ℝ (Ev k Q A P) (P - A) < 0) := by
  have hn : 0 < ‖P - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  have hc : 0 < k / ‖P - A‖ := by positivity
  refine ⟨rfl, SameRay.sameRay_pos_smul_left _ hq, fun hQ => ?_, fun hQ => ?_⟩ <;> rw [Ev_smer _ _ _ _ h]
  · positivity
  · exact mul_neg_of_neg_of_pos hQ hc

example := (smer (V := ℝ) (k := 1) (Q := 1) (q := 1) one_pos one_pos (A := 0) (P := 1) one_ne_zero).2.2.1 one_pos
example := (smer (V := ℝ) (k := 1) (Q := -1) (q := 1) one_pos one_pos (A := 0) (P := 1) one_ne_zero).2.2.2 (by norm_num)

/-- Povzetek: polje je sila na enoto naboja, pri točkastem naboju kQ/r²; sila dveh nabojev skupaj je q krat vektorska vsota polj.
trditev: FIZ-TEK-SS/elektrostatika#povzetek-polje
besedilo: »Jakost polja $E = \frac{F}{q}$, za točkasti naboj $E = k\frac{Q}{r^2}$. Polja seštevamo kot vektorje« -/
theorem povzetek_polje {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k Q q : ℝ} (hk : 0 < k) (hQ : 0 < Q) (hq : 0 < q)
    {A P : V} (h : P ≠ A) (Q' : ℝ) (B : V) :
    ‖Fv k Q q A P‖ / q = ‖Ev k Q A P‖ ∧ ‖Ev k Q A P‖ = k * (Q / ‖P - A‖ ^ 2) ∧
      Fv k Q q A P + Fv k Q' q B P = q • (Ev k Q A P + Ev k Q' B P) := by
  refine ⟨?_, ?_, (smul_add _ _ _).symm⟩
  · unfold Fv; rw [norm_smul, Real.norm_eq_abs, abs_of_pos hq]; field_simp
  · rw [Ev_norm _ _ hk.le _ _ h, abs_of_pos hQ]; ring

example := povzetek_polje (V := ℝ) (k := 1) (Q := 1) (q := 1) one_pos one_pos one_pos (A := 0) (P := 1) one_ne_zero 1 3

/-- Analogija: g = F/m in E = F/q določata silo kot F = mg oziroma F = qE.
trditev: FIZ-TEK-SS/elektrostatika#tabela-jakost
besedilo: »| $g = \frac{F}{m}$ | $E = \frac{F}{q}$ |« -/
theorem tabela_jakost {F m g F' q E : ℝ} (hm : m ≠ 0) (hq : q ≠ 0) : (g = F / m ↔ F = m * g) ∧ (E = F' / q ↔ F' = q * E) :=
  ⟨jakost hm, jakost hq⟩

example := tabela_jakost (F := 1) (m := 2) (g := 1 / 2) (F' := 1) (q := 2) (E := 1 / 2) two_ne_zero two_ne_zero

/-! ## Potencial in napetost -/

/-- Potencial kot delo na enoto naboja do zelo oddaljene točke; delo med točkama A in B je razlika potencialov.
trditev: FIZ-TEK-SS/elektrostatika#napetost
besedilo: »**potencial** $V$: delo na enoto naboja, ko polje naboj odnese iz te točke daleč stran, kjer je potencial nič. Napetost je razlika potencialov, $U = V_A - V_B$« -/
theorem napetost {k Q a b : ℝ} (ha : 0 < a) (hb : 0 < b) : Tendsto (fun R => delo1 k Q a R) atTop (𝓝 (Vt k Q a)) ∧
    Tendsto (fun R => Vt k Q R) atTop (𝓝 0) ∧ delo1 k Q a b = Vt k Q a - Vt k Q b := by
  have h0 : Tendsto (fun R => Vt k Q R) atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id
  refine ⟨?_, h0, delo1_V k Q a b ha hb⟩
  have h1 : Tendsto (fun R => Vt k Q a - Vt k Q R) atTop (𝓝 (Vt k Q a - 0)) := tendsto_const_nhds.sub h0
  rw [sub_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with R hR
  rw [delo1_V k Q a R ha hR]

example := napetost (k := 1) (Q := 1) (a := 1) (b := 2) one_pos two_pos

/-- Potencial točkastega naboja: limita dela polja kQ/x² od r do zelo oddaljene točke je kQ/r.
trditev: FIZ-TEK-SS/elektrostatika#potencial
besedilo: »$$V = k\,\frac{Q}{r}$$« -/
theorem potencial {k Q r : ℝ} (hr : 0 < r) : Tendsto (fun R => ∫ x in r..R, k * Q / x ^ 2) atTop (𝓝 (k * (Q / r))) := by
  have := (napetost (k := k) (Q := Q) hr hr).1
  rwa [show k * (Q / r) = Vt k Q r by unfold Vt; ring]

example := potencial (k := 1) (Q := 1) (r := 1) one_pos

/-- V homogenem polju je delo na enoto naboja na poti d enako E·d.
trditev: FIZ-TEK-SS/elektrostatika#homogeno
besedilo: »$$U = E\,d$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem homogeno (E d : ℝ) : (∫ _x in (0 : ℝ)..d, E) = E * d := by simp [mul_comm]

/-- Delo sile qE na poti d v homogenem polju je qU, kjer je U = Ed.
trditev: FIZ-TEK-SS/elektrostatika#delo-qu
besedilo: »Ko naboj $q$ preleti napetost $U$, polje opravi delo $qU$« -/
theorem delo_qU {q E d U : ℝ} (hU : U = ∫ _x in (0 : ℝ)..d, E) : (∫ _x in (0 : ℝ)..d, q * E) = q * U := by
  rw [hU, homogeno, homogeno]; ring

example := delo_qU (q := 1) (E := 1) (d := 1) rfl

/-- Povzetek: potencial ima predznak naboja, napetost je razlika potencialov, v homogenem polju je U = Ed.
trditev: FIZ-TEK-SS/elektrostatika#povzetek-potencial
besedilo: »Potencial točkastega naboja $V = k\frac{Q}{r}$ je število s predznakom; napetost je razlika potencialov. V homogenem polju $U = Ed$.« -/
theorem povzetek_potencial {k Q r s : ℝ} (hk : 0 < k) (hr : 0 < r) (hs : 0 < s) (E d : ℝ) :
    Vt k Q r = k * (Q / r) ∧ (0 < Vt k Q r ↔ 0 < Q) ∧ (Vt k Q r < 0 ↔ Q < 0) ∧ delo1 k Q r s = Vt k Q r - Vt k Q s ∧
      (∫ _x in (0 : ℝ)..d, E) = E * d := by
  have hc : 0 < k / r := by positivity
  have e : Vt k Q r = Q * (k / r) := by unfold Vt; ring
  exact ⟨by unfold Vt; ring, by rw [e]; exact mul_pos_iff_of_pos_right hc, by rw [e]; exact neg_iff_desno hc,
    delo1_V k Q r s hr hs, homogeno E d⟩

example := povzetek_potencial (k := 1) (Q := 1) (r := 1) (s := 1) one_pos one_pos one_pos 1 1

/-- Kviz: delo sile na naboj q med točkama na razdaljah a in b, deljeno s q, je razlika potencialov.
trditev: FIZ-TEK-SS/elektrostatika#kviz-napetost
besedilo: »Napetost je razlika potencialov, torej delo električne sile na enoto naboja: $U = \frac{W}{q}$.« -/
theorem kviz_napetost {k Q q a b W : ℝ} (hq : q ≠ 0) (ha : 0 < a) (hb : 0 < b) (hW : W = ∫ x in a..b, Coul k Q q x) :
    Vt k Q a - Vt k Q b = W / q := by
  have : W = q * delo1 k Q a b := by
    rw [hW]; unfold delo1; rw [← intervalIntegral.integral_const_mul]; simp only [Coul_Et]
  rw [this, delo1_V k Q a b ha hb, mul_div_cancel_left₀ _ hq]

example := kviz_napetost (k := 1) (Q := 1) (q := 1) (a := 1) (b := 2) one_ne_zero one_pos two_pos rfl

/-! ## Kondenzator -/

/-- C = Q/U pomeni isto kot Q = CU.
trditev: FIZ-TEK-SS/elektrostatika#kapaciteta
besedilo: »$$C = \frac{Q}{U}$$« -/
theorem kapaciteta {C Q U : ℝ} (hU : U ≠ 0) : C = Q / U ↔ Q = C * U := by rw [eq_div_iff hU, eq_comm]

example := kapaciteta (C := 1) (Q := 1) (U := 1) one_ne_zero

/-- Kviz: naboj, napetost in kapaciteta.
trditev: FIZ-TEK-SS/elektrostatika#kviz-kapaciteta
besedilo: »Naboj in napetost povezuje kapaciteta: $Q = CU$.« -/
theorem kviz_kapaciteta {C Q U : ℝ} (hU : U ≠ 0) (h : C = Q / U) : Q = C * U := (kapaciteta hU).1 h

example := kviz_kapaciteta (Q := 1) (U := 1) one_ne_zero rfl

/-- Kapaciteta ploščatega kondenzatorja iz polja Q/(ε_r ε₀ S) in U = Ed.
trditev: FIZ-TEK-SS/elektrostatika#ploscati
besedilo: »$$C = \frac{\varepsilon_r \varepsilon_0 S}{d}$$« -/
theorem ploscati {εr ε S d Q E U C : ℝ} (h : Plosci εr ε S d Q E U C) (hU : U ≠ 0) : C = εr * ε * S / d := h.C_eq hU

example := ploscati ((Plosci.obstaja (εr := 1) (ε := 1) (S := 1) (d := 1) (Q := 1) (by norm_num) one_pos one_pos).1)
  ((Plosci.obstaja (εr := 1) (ε := 1) (S := 1) (d := 1) (Q := 1) (by norm_num) one_pos one_pos).2)

/-- Membrana s ploščino 1 cm², debelino 7 nm in ε_r = 8 ima kapaciteto 1,0 μF (na dve mesti).
trditev: FIZ-TEK-SS/elektrostatika#membrana
besedilo: »Celična membrana s ploščino $1\,\mathrm{cm^2}$, debelino $7\,\mathrm{nm}$ in $\varepsilon_r \approx 8$ ima kapaciteto okoli $1\,\mu\mathrm{F}$.« -/
theorem membrana {Q E U C : ℝ} (h : Plosci 8 eps0 (10 ^ (-4 : ℤ)) (7 * 10 ^ (-9 : ℤ)) Q E U C) (hU : U ≠ 0) :
    |C - 1 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  rw [h.C_eq hU, abs_lt]; unfold eps0; constructor <;> norm_num

example := membrana ((Plosci.obstaja (εr := 8) (ε := eps0) (S := 10 ^ (-4 : ℤ)) (d := 7 * 10 ^ (-9 : ℤ)) (Q := 1) (by unfold eps0; positivity)
  (by positivity) one_pos).1)
  ((Plosci.obstaja (εr := 8) (ε := eps0) (S := 10 ^ (-4 : ℤ)) (d := 7 * 10 ^ (-9 : ℤ)) (Q := 1) (by unfold eps0; positivity)
  (by positivity) one_pos).2)

/-- Energija kondenzatorja kot integral trenutne napetosti q/C po naboju.
trditev: FIZ-TEK-SS/elektrostatika#energija
besedilo: »$$W = \frac{1}{2}\,Q U$$« -/
theorem energija {C Q U : ℝ} (hU : U ≠ 0) (hQ : Q ≠ 0) (h : C = Q / U) : (∫ q in (0 : ℝ)..Q, q / C) = 1 / 2 * Q * U :=
  Wk_QU hU hQ h

example := energija (Q := 1) (U := 1) one_ne_zero one_ne_zero rfl

/-- Napetost q/C raste od 0 do U, delo je kot pri stalni napetosti U/2; z Q = CU je to ½CU².
trditev: FIZ-TEK-SS/elektrostatika#polovica
besedilo: »Polovica pride od tod, ker napetost med polnjenjem raste od $0$ do $U$: povprečno nosimo naboj čez napetost $\frac{U}{2}$. Ker je $Q = CU$, lahko pišemo tudi $W = \frac{1}{2} C U^2$.« -/
theorem polovica {C Q U : ℝ} (hU : 0 < U) (hC : 0 < C) (h : Q = C * U) : StrictMono (fun q => q / C) ∧ 0 / C = 0 ∧ Q / C = U ∧
    Wk C Q = Q * (U / 2) ∧ Wk C Q = 1 / 2 * C * U ^ 2 := by
  refine ⟨fun a b hab => div_lt_div_of_pos_right hab hC, zero_div _, by rw [h]; field_simp, ?_, ?_⟩ <;>
  · rw [Wk_eq, h]; field_simp

example := polovica (C := 1) (Q := 1) (U := 1) one_pos one_pos (by norm_num)

/-- Povzetek: kapaciteta in obe obliki energije ploščatega kondenzatorja.
trditev: FIZ-TEK-SS/elektrostatika#povzetek-kondenzator
besedilo: »Kondenzator: $C = \frac{Q}{U}$, ploščati $C = \frac{\varepsilon_r \varepsilon_0 S}{d}$, energija $W = \frac{1}{2} Q U = \frac{1}{2} C U^2$.« -/
theorem povzetek_kondenzator {εr ε S d Q E U C : ℝ} (h : Plosci εr ε S d Q E U C) (hU : U ≠ 0) (hQ : Q ≠ 0) :
    C = Q / U ∧ C = εr * ε * S / d ∧ Wk C Q = 1 / 2 * Q * U ∧ 1 / 2 * Q * U = 1 / 2 * C * U ^ 2 := by
  refine ⟨h.kapaciteta, h.C_eq hU, Wk_QU hU hQ h.kapaciteta, ?_⟩
  rw [(kapaciteta hU).1 h.kapaciteta]; ring

example := povzetek_kondenzator ((Plosci.obstaja (εr := 1) (ε := 1) (S := 1) (d := 1) (Q := 1) (by norm_num) one_pos one_pos).1)
  ((Plosci.obstaja (εr := 1) (ε := 1) (S := 1) (d := 1) (Q := 1) (by norm_num) one_pos one_pos).2) one_ne_zero

/-- Odklopljen kondenzator (isti Q): z večjim razmikom se C zmanjša in U poveča.
trditev: FIZ-TEK-SS/elektrostatika#razmik
besedilo: »Odklopljen kondenzator ohrani naboj: če plošči razmakneš, se $C$ zmanjša in $U$ poveča.« -/
theorem razmik {εr ε S d d' Q E E' U U' C C' : ℝ} (hn : 0 < εr * ε * S) (hQ : 0 < Q) (hd : 0 < d) (hdd : d < d')
    (h : Plosci εr ε S d Q E U C) (h' : Plosci εr ε S d' Q E' U' C') : C' < C ∧ U < U' := by
  have hE : 0 < Q / (εr * ε * S) := by positivity
  have h1 : U = Q / (εr * ε * S) * d := by rw [h.napetost, h.polje]
  have h2 : U' = Q / (εr * ε * S) * d' := by rw [h'.napetost, h'.polje]
  have hU : 0 < U := by rw [h1]; positivity
  have hUU : U < U' := by rw [h1, h2]; exact mul_lt_mul_of_pos_left hdd hE
  exact ⟨by rw [h.kapaciteta, h'.kapaciteta]; exact div_lt_div_of_pos_left hQ hU hUU, hUU⟩

example := razmik (εr := 1) (ε := 1) (S := 1) (d := 1) (d' := 2) (Q := 1) (by norm_num) one_pos one_pos (by norm_num) ⟨rfl, rfl, rfl⟩
  ⟨rfl, rfl, rfl⟩

/-- Kviz: pri istem naboju manjša kapaciteta pomeni večjo napetost; polovična kapaciteta dvojno.
trditev: FIZ-TEK-SS/elektrostatika#kviz-razpolovi
besedilo: »Razpolovi se kapaciteta, ne napetost. Ker je $U = \frac{Q}{C}$, manjša kapaciteta pomeni večjo napetost.« -/
theorem kviz_razpolovi {Q C C' : ℝ} (hQ : 0 < Q) (hC : 0 < C') (h : C' < C) : Q / C < Q / C' ∧ Q / (C / 2) = 2 * (Q / C) :=
  ⟨div_lt_div_of_pos_left hQ hC h, by field_simp⟩

example := kviz_razpolovi (Q := 1) (C := 2) (C' := 1) one_pos one_pos (by norm_num)

/-- Kviz: dvojni razmik pri istem naboju razpolovi C, podvoji U = Q/C in pusti E = U/d enak.
trditev: FIZ-TEK-SS/elektrostatika#kviz-podvoji
besedilo: »Naboj ostane enak, $C = \frac{\varepsilon_0 S}{d}$ se razpolovi, zato se $U = \frac{Q}{C}$ podvoji. Polje $E = \frac{U}{d}$ ostane enako.« -/
theorem kviz_podvoji {ε S d Q : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) :
    ε * S / (2 * d) = ε * S / d / 2 ∧ Q / (ε * S / (2 * d)) = 2 * (Q / (ε * S / d)) ∧
      Q / (ε * S / (2 * d)) / (2 * d) = Q / (ε * S / d) / d := by
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

example := kviz_podvoji (ε := 1) (S := 1) (d := 1) (Q := 1) one_pos one_pos one_pos

/-- Polji velikih plošč pri 0 in d z nabojema Q in −Q (vsaka Q/(2ε₀S) stran od plošče): med ploščama Q/(ε₀S), zunaj nič; iz U = Ed
sledi C = ε₀S/d.
trditev: FIZ-TEK-SS/elektrostatika#velika-plosca
besedilo: »Med ploščama kondenzatorja se polji obeh plošč seštejeta v $\frac{Q}{\varepsilon_0 S}$, zunaj se odštejeta v nič. Iz $U = Ed$ potem sledi $C = \frac{\varepsilon_0 S}{d}$.« -/
theorem velika_plosca {ε S d Q x : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hQ : 0 < Q) :
    (0 < x ∧ x < d → Q / (2 * ε * S) * SignType.sign x + -Q / (2 * ε * S) * SignType.sign (x - d) = Q / (ε * S)) ∧
    (x < 0 ∨ d < x → Q / (2 * ε * S) * SignType.sign x + -Q / (2 * ε * S) * SignType.sign (x - d) = 0) ∧
    Q / (Q / (ε * S) * d) = ε * S / d := by
  refine ⟨fun h => ?_, fun h => ?_, by field_simp⟩
  · rw [sign_pos h.1, sign_neg (sub_neg.2 h.2)]; simp; field_simp; ring
  · rcases h with h | h
    · rw [sign_neg h, sign_neg (by linarith)]; simp; field_simp; ring
    · rw [sign_pos (by linarith), sign_pos (by linarith)]; simp; field_simp; ring

example := (velika_plosca (ε := 1) (S := 1) (d := 2) (Q := 1) (x := 1) one_pos one_pos two_pos one_pos).1 (by norm_num)
example := (velika_plosca (ε := 1) (S := 1) (d := 2) (Q := 1) (x := 3) one_pos one_pos two_pos one_pos).2.1 (by norm_num)

/-- Vzporedno: ista napetost, naboja se seštejeta; zaporedno: isti naboj, napetosti se seštejeta.
trditev: FIZ-TEK-SS/elektrostatika#vezave
besedilo: »**Vezave kondenzatorjev.** Pri vzporedni vezavi imajo kondenzatorji isto napetost, zato je skupna kapaciteta vsota $C_1 + C_2$. Pri zaporedni vezavi imajo isti naboj, napetosti se seštejejo, zato se seštejejo obratne vrednosti: $\frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2}$.« -/
theorem vezave {C₁ C₂ Q₁ Q₂ U Q U₁ U₂ : ℝ} (hU : U ≠ 0) (h1 : Q₁ = C₁ * U) (h2 : Q₂ = C₂ * U) (hQ : Q ≠ 0)
    (c1 : C₁ ≠ 0) (c2 : C₂ ≠ 0) (g1 : Q = C₁ * U₁) (g2 : Q = C₂ * U₂) :
    (Q₁ + Q₂) / U = C₁ + C₂ ∧ 1 / (Q / (U₁ + U₂)) = 1 / C₁ + 1 / C₂ := by
  have a1 : U₁ = Q / C₁ := by rw [g1]; field_simp
  have a2 : U₂ = Q / C₂ := by rw [g2]; field_simp
  refine ⟨by rw [h1, h2]; field_simp, ?_⟩
  rw [a1, a2, one_div_div]; field_simp

example := vezave (C₁ := 1) (C₂ := 1) (Q₁ := 1) (Q₂ := 1) (U := 1) (Q := 1) (U₁ := 1) (U₂ := 1) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1: membrana -/

/-- Obrazci za ion v homogenem polju: iz U = Ed, sile F = eE in dela W = F·d.
trditev: FIZ-TEK-SS/elektrostatika#p1-obrazci
besedilo: »$E = \dfrac{U}{d}$, $F = e E$, $W = e U$« -/
theorem p1_obrazci {U d E F W e : ℝ} (hd : d ≠ 0) (hU : U = E * d) (hF : F / e = E) (he : e ≠ 0) (hW : W = F * d) :
    E = U / d ∧ F = e * E ∧ W = e * U := by
  have : F = e * E := by rw [← hF]; field_simp
  exact ⟨by rw [hU]; field_simp, this, by rw [hW, this, hU]; ring⟩

example := p1_obrazci (U := 1) (d := 1) (E := 1) (F := 1) (W := 1) (e := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1: jakost polja iz U = Ed.
trditev: FIZ-TEK-SS/elektrostatika#p1-polje
besedilo: »$E = \dfrac{0{,}070\,\mathrm{V}}{7 \cdot 10^{-9}\,\mathrm{m}} = 1{,}0 \cdot 10^{7}\,\mathrm{V/m}$.« -/
theorem p1_polje {E : ℝ} (h : (0.070 : ℝ) = E * (7 * 10 ^ (-9 : ℤ))) : E = 0.070 / (7 * 10 ^ (-9 : ℤ)) ∧ E = 1.0 * 10 ^ 7 := by
  have : E = 0.070 / (7 * 10 ^ (-9 : ℤ)) := by rw [h]; field_simp
  exact ⟨this, by rw [this]; norm_num⟩

example := p1_polje (E := 10 ^ 7) (by norm_num)

/-- Primer 1: sila na ion, njegova masa (23 u) in razmerje sile do teže (g = 9,81 m/s²).
trditev: FIZ-TEK-SS/elektrostatika#p1-sila
besedilo: »Sila na ion: $F = 1{,}6 \cdot 10^{-19}\,\mathrm{C} \cdot 1{,}0 \cdot 10^{7}\,\mathrm{V/m} = 1{,}6 \cdot 10^{-12}\,\mathrm{N}$. Teža iona (masa je približno $3{,}8 \cdot 10^{-26}\,\mathrm{kg}$) je okoli $4 \cdot 10^{12}$-krat manjša, zato jo zanemarimo.« -/
theorem p1_sila : e0 * (1.0 * 10 ^ 7) = 1.6 * 10 ^ (-12 : ℤ) ∧
    |23 * (1.66 * 10 ^ (-27 : ℤ)) - 3.8 * 10 ^ (-26 : ℤ)| < (0.05 * 10 ^ (-26 : ℤ) : ℝ) ∧
    |1.6 * 10 ^ (-12 : ℤ) / (23 * (1.66 * 10 ^ (-27 : ℤ)) * 9.81) - 4 * 10 ^ 12| < (0.5 * 10 ^ 12 : ℝ) := by
  refine ⟨by unfold e0; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

/-- Primer 1: delo polja W = eU je pozitivno.
trditev: FIZ-TEK-SS/elektrostatika#p1-delo
besedilo: »Polje opravi pozitivno delo: $W = 1{,}6 \cdot 10^{-19}\,\mathrm{C} \cdot 0{,}070\,\mathrm{V} = 1{,}12 \cdot 10^{-20}\,\mathrm{J}$.« -/
theorem p1_delo : e0 * 0.070 = 1.12 * 10 ^ (-20 : ℤ) ∧ 0 < e0 * 0.070 := by unfold e0; norm_num

/-- Primer 1, odgovor: sila in delo, zaokroženo na zapisani mesti.
trditev: FIZ-TEK-SS/elektrostatika#p1-odgovor
besedilo: »Na ion deluje sila $1{,}6 \cdot 10^{-12}\,\mathrm{N}$, polje opravi delo $1{,}1 \cdot 10^{-20}\,\mathrm{J}$.« -/
theorem p1_odgovor : e0 * (0.070 / (7 * 10 ^ (-9 : ℤ))) = 1.6 * 10 ^ (-12 : ℤ) ∧ |e0 * 0.070 - 1.1 * 10 ^ (-20 : ℤ)| < 0.05 * 10 ^ (-20 : ℤ) := by
  refine ⟨by unfold e0; norm_num, ?_⟩
  unfold e0; rw [abs_lt]; constructor <;> norm_num

/-- Kviz: pri isti napetosti je sila F = eU/d in se spremeni z debelino in z nabojem iona.
trditev: FIZ-TEK-SS/elektrostatika#kviz-sila
besedilo: »Sila je odvisna še od debeline membrane in naboja iona ($F = eU/d$). Napetost sama ni sila.« -/
theorem kviz_sila {e U d : ℝ} (he : 0 < e) (hU : 0 < U) (hd : 0 < d) : e * (U / d) = e * U / d ∧
    (∀ d', 0 < d' → d' ≠ d → e * U / d' ≠ e * U / d) ∧ ∀ e', e' ≠ e → e' * U / d ≠ e * U / d := by
  refine ⟨by ring, fun d' h' hne h => hne ?_, fun e' hne h => hne ?_⟩
  · rw [div_eq_div_iff h'.ne' hd.ne'] at h
    exact (mul_left_cancel₀ (mul_pos he hU).ne' h).symm
  · rw [div_left_inj₀ hd.ne'] at h; exact mul_right_cancel₀ hU.ne' h

example := (kviz_sila (e := 1) (U := 1) (d := 1) one_pos one_pos one_pos).2.1 2 two_pos (by norm_num)
example := (kviz_sila (e := 1) (U := 1) (d := 1) one_pos one_pos one_pos).2.2 2 (by norm_num)

/-! ## Primer 2: defibrilator -/

/-- Energija in naboj iz C = Q/U.
trditev: FIZ-TEK-SS/elektrostatika#p2-obrazci
besedilo: »$W = \dfrac{1}{2} C U^2$, $Q = C U$« -/
theorem p2_obrazci {C Q U : ℝ} (hU : U ≠ 0) (hQ : Q ≠ 0) (h : C = Q / U) : Wk C Q = 1 / 2 * C * U ^ 2 ∧ Q = C * U := by
  have := (kapaciteta hU).1 h
  refine ⟨?_, this⟩
  rw [Wk_QU hU hQ h]; nth_rewrite 1 [this]; ring

example := p2_obrazci (Q := 1) (U := 1) one_ne_zero one_ne_zero rfl

/-- Primer 2: napetost iz energije.
trditev: FIZ-TEK-SS/elektrostatika#p2-napetost
besedilo: »Iz formule za energijo izrazimo napetost: $U = \sqrt{\dfrac{2W}{C}}$.« -/
theorem p2_napetost {W C U : ℝ} (hC : 0 < C) (hU : 0 ≤ U) (hW : 0 ≤ W) : W = 1 / 2 * C * U ^ 2 ↔ U = √(2 * W / C) := by
  have h : 0 ≤ 2 * W / C := by positivity
  rw [eq_comm (b := √_), sqrt_eq_iff_eq_sq h hU, div_eq_iff hC.ne']
  constructor <;> intro h <;> linarith

example := p2_napetost (W := 1) (C := 2) (U := 1) two_pos one_pos.le one_pos.le

/-- Primer 2: 300 J v 150 μF pomeni natanko 2000 V.
trditev: FIZ-TEK-SS/elektrostatika#p2-vstavimo
besedilo: »$$U = \sqrt{\frac{2 \cdot 300}{1{,}5 \cdot 10^{-4}}}\,\mathrm{V} = 2000\,\mathrm{V}$$« -/
theorem p2_vstavimo {U : ℝ} (hU : 0 ≤ U) : (300 = 1 / 2 * (1.5 * 10 ^ (-4 : ℤ)) * U ^ 2 ↔ U = √(2 * 300 / (1.5 * 10 ^ (-4 : ℤ)))) ∧
    √(2 * 300 / (1.5 * 10 ^ (-4 : ℤ))) = (2000 : ℝ) := by
  refine ⟨p2_napetost (by norm_num) hU (by norm_num), ?_⟩
  rw [show (2 * 300 / (1.5 * 10 ^ (-4 : ℤ)) : ℝ) = 2000 ^ 2 by norm_num, sqrt_sq (by norm_num)]

example := p2_vstavimo (U := 2000) (by norm_num)

/-- Primer 2: naboj Q = CU.
trditev: FIZ-TEK-SS/elektrostatika#p2-naboj
besedilo: »Naboj: $Q = 1{,}5 \cdot 10^{-4}\,\mathrm{F} \cdot 2000\,\mathrm{V} = 0{,}30\,\mathrm{C}$.« -/
theorem p2_naboj {Q : ℝ} (h : 1.5 * 10 ^ (-4 : ℤ) = Q / 2000) : Q = 1.5 * 10 ^ (-4 : ℤ) * 2000 ∧ Q = 0.30 := by
  have := (kapaciteta (by norm_num)).1 h
  exact ⟨this, by rw [this]; norm_num⟩

example := p2_naboj (Q := 0.3) (by norm_num)

/-- Primer 2: pri polovični napetosti je energija štirikrat manjša, 75 J.
trditev: FIZ-TEK-SS/elektrostatika#p2-polovica
besedilo: »Energija je sorazmerna s kvadratom napetosti, zato je pri polovični napetosti štirikrat manjša: $W' = \frac{1}{2} \cdot 1{,}5 \cdot 10^{-4} \cdot 1000^2\,\mathrm{J} = 75\,\mathrm{J}$.« -/
theorem p2_polovica (C U : ℝ) : 1 / 2 * C * (U / 2) ^ 2 = 1 / 2 * C * U ^ 2 / 4 ∧
    1 / 2 * (1.5 * 10 ^ (-4 : ℤ)) * 1000 ^ 2 = (75 : ℝ) ∧ (2000 / 2 : ℝ) = 1000 := by
  refine ⟨by ring, by norm_num, by norm_num⟩

/-! ## Primer 3: dva naboja in proton -/

/-- Polji enakih nabojev v točkah M − u in M + u, merjeni v M + w na simetrali: komponenti vzdolž u se izničita.
pomozno -/
theorem simetrala {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k q : ℝ) (M u w : V) (h : inner ℝ u w = 0) :
    ‖M + w - (M - u)‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) ∧ ‖M + w - (M + u)‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) ∧
    Ev k q (M - u) (M + w) + Ev k q (M + u) (M + w) = (2 * (k * q / √(‖u‖ ^ 2 + ‖w‖ ^ 2) ^ 3)) • w := by
  have e1 : M + w - (M - u) = u + w := by abel
  have e2 : M + w - (M + u) = w - u := by abel
  have n1 : ‖u + w‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) := by
    rw [← sqrt_sq (norm_nonneg (u + w)), norm_add_sq_real, h]; congr 1; ring
  have n2 : ‖w - u‖ = √(‖u‖ ^ 2 + ‖w‖ ^ 2) := by
    rw [← sqrt_sq (norm_nonneg (w - u)), norm_sub_sq_real, real_inner_comm, h]; congr 1; ring
  refine ⟨by rw [e1, n1], by rw [e2, n2], ?_⟩
  unfold Ev
  rw [e1, e2, n1, n2, ← smul_add, show u + w + (w - u) = (2 : ℝ) • w by rw [two_smul]; abel, smul_smul, mul_comm 2]

/-- pomozno -/
theorem koren5 : √((0.04 : ℝ) ^ 2 + 0.03 ^ 2) = 0.05 := by
  rw [show ((0.04 : ℝ) ^ 2 + 0.03 ^ 2) = 0.05 ^ 2 by norm_num, sqrt_sq (by norm_num)]

/-- Primer 3, obrazci: polje iz Coulombove sile na enoto naboja, potencial kot vsota obeh prispevkov, energija iz dela polja do zelo
oddaljene točke, če delec tam doseže hitrost v iz mirovanja.
trditev: FIZ-TEK-SS/elektrostatika#p3-obrazci
besedilo: »$E_1 = k\dfrac{q}{r^2}$, $V = k\dfrac{q}{r_A} + k\dfrac{q}{r_B}$, $e V = \dfrac{1}{2} m_p v^2$« -/
theorem p3_obrazci {k q q' r a b e m v W : ℝ} (hq : q' ≠ 0) (ha : 0 < a) (hb : 0 < b)
    (hW : Tendsto (fun R => e * (delo1 k q a R + delo1 k q b R)) atTop (𝓝 W)) (hv : W = 1 / 2 * m * v ^ 2 - 1 / 2 * m * 0 ^ 2) :
    Coul k q q' r / q' = k * (q / r ^ 2) ∧ Vt k q a + Vt k q b = k * (q / a) + k * (q / b) ∧
      e * (Vt k q a + Vt k q b) = 1 / 2 * m * v ^ 2 := by
  refine ⟨by unfold Coul; field_simp, by unfold Vt; ring, ?_⟩
  have h := ((napetost (k := k) (Q := q) ha ha).1.add (napetost (k := k) (Q := q) hb hb).1).const_mul e
  rw [tendsto_nhds_unique h hW, hv]; ring

example := p3_obrazci (k := 1) (q := 1) (q' := 1) (r := 1) (a := 1) (b := 1) (e := 1) (m := 4) (v := 1) (W := 2) one_ne_zero one_pos one_pos
  (by
    have h := ((napetost (k := 1) (Q := 1) one_pos one_pos).1.add (napetost (k := 1) (Q := 1) one_pos one_pos).1).const_mul 1
    rwa [show (1 : ℝ) * (Vt 1 1 1 + Vt 1 1 1) = 2 by norm_num [Vt]] at h) (by norm_num)

/-- Primer 3: razdalja od vsakega naboja do P (v metrih in v centimetrih).
trditev: FIZ-TEK-SS/elektrostatika#p3-razdalja
besedilo: »Razdalja od vsakega naboja do $P$ (Pitagorov izrek): $r = \sqrt{4^2 + 3^2}\,\mathrm{cm} = 5\,\mathrm{cm}$.« -/
theorem p3_razdalja {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (M u w : V) (h : inner ℝ u w = 0) (hu : ‖u‖ = 0.04)
    (hw : ‖w‖ = 0.03) : √(4 ^ 2 + 3 ^ 2) = (5 : ℝ) ∧ ‖M + w - (M - u)‖ = 0.05 ∧ ‖M + w - (M + u)‖ = 0.05 := by
  obtain ⟨a, b, _⟩ := simetrala 0 0 M u w h
  rw [hu, hw, koren5] at a b
  exact ⟨by rw [show ((4 : ℝ) ^ 2 + 3 ^ 2) = 5 ^ 2 by norm_num, sqrt_sq (by norm_num)], a, b⟩

/-- Vektorja 4 cm vodoravno in 3 cm navpično.
pomozno -/
theorem prica : inner ℝ (!₂[0.04, 0] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0.03] = 0 ∧ ‖(!₂[0.04, 0] : EuclideanSpace ℝ (Fin 2))‖ = 0.04 ∧
    ‖(!₂[0, 0.03] : EuclideanSpace ℝ (Fin 2))‖ = 0.03 := by
  refine ⟨by simp [PiLp.inner_apply, Fin.sum_univ_two], ?_, ?_⟩ <;> rw [EuclideanSpace.norm_eq] <;>
  simp [Fin.sum_univ_two] <;> exact sqrt_sq (by norm_num)

example := p3_razdalja (V := EuclideanSpace ℝ (Fin 2)) 0 (!₂[0.04, 0]) (!₂[0, 0.03]) prica.1 prica.2.1 prica.2.2

/-- Primer 3: polje enega naboja 2 nC na razdalji 5 cm.
trditev: FIZ-TEK-SS/elektrostatika#p3-polje1
besedilo: »$$E_1 = 9{,}0 \cdot 10^{9} \cdot \frac{2 \cdot 10^{-9}}{0{,}05^2}\,\mathrm{V/m} = 7{,}2 \cdot 10^{3}\,\mathrm{V/m}$$« -/
theorem p3_polje1 : Et k9 (2 * 10 ^ (-9 : ℤ)) 0.05 = 9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) ∧
    Et k9 (2 * 10 ^ (-9 : ℤ)) 0.05 = 7.2 * 10 ^ 3 := by unfold Et k9; constructor <;> norm_num

/-- Primer 3: skupno polje je natanko vzdolž simetrale stran od AB (pozitiven večkratnik w), njegova jakost je 2·E₁·3/5.
trditev: FIZ-TEK-SS/elektrostatika#p3-polje
besedilo: »Zaradi simetrije se vodoravni komponenti odštejeta, navpični se seštejeta. Navpični delež je $\frac{h}{r} = \frac{3}{5}$: $$E = 2 \cdot 7{,}2 \cdot 10^{3} \cdot \frac{3}{5}\,\mathrm{V/m} = 8{,}64 \cdot 10^{3}\,\mathrm{V/m}$$ Polje kaže po simetrali stran od daljice $AB$.« -/
theorem p3_polje {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (M u w : V) (h : inner ℝ u w = 0) (hu : ‖u‖ = 0.04)
    (hw : ‖w‖ = 0.03) :
    (∃ c : ℝ, 0 < c ∧ Ev k9 (2 * 10 ^ (-9 : ℤ)) (M - u) (M + w) + Ev k9 (2 * 10 ^ (-9 : ℤ)) (M + u) (M + w) = c • w) ∧
    ‖w‖ / 0.05 = 3 / 5 ∧
    ‖Ev k9 (2 * 10 ^ (-9 : ℤ)) (M - u) (M + w) + Ev k9 (2 * 10 ^ (-9 : ℤ)) (M + u) (M + w)‖ = 2 * (7.2 * 10 ^ 3) * (3 / 5) ∧
    (2 * (7.2 * 10 ^ 3) * (3 / 5) : ℝ) = 8.64 * 10 ^ 3 := by
  have e := (simetrala k9 (2 * 10 ^ (-9 : ℤ)) M u w h).2.2
  rw [hu, hw, koren5] at e
  refine ⟨⟨_, ?_, e⟩, by rw [hw]; norm_num, ?_, by norm_num⟩
  · unfold k9; positivity
  · rw [e, norm_smul, hw, Real.norm_eq_abs, abs_of_nonneg (by unfold k9; positivity)]; unfold k9; norm_num

example := p3_polje (V := EuclideanSpace ℝ (Fin 2)) 0 (!₂[0.04, 0]) (!₂[0, 0.03]) prica.1 prica.2.1 prica.2.2

/-- Primer 3: potencial je vsota potencialov obeh nabojev.
trditev: FIZ-TEK-SS/elektrostatika#p3-potencial
besedilo: »Potencial je število, zato ga seštejemo brez kotov: $$V = 2 \cdot 9{,}0 \cdot 10^{9} \cdot \frac{2 \cdot 10^{-9}}{0{,}05}\,\mathrm{V} = 720\,\mathrm{V}$$« -/
theorem p3_potencial : Vt k9 (2 * 10 ^ (-9 : ℤ)) 0.05 + Vt k9 (2 * 10 ^ (-9 : ℤ)) 0.05 =
    2 * (9.0 * 10 ^ 9) * (2 * 10 ^ (-9 : ℤ) / 0.05) ∧ Vt k9 (2 * 10 ^ (-9 : ℤ)) 0.05 + Vt k9 (2 * 10 ^ (-9 : ℤ)) 0.05 = 720 := by
  unfold Vt k9; constructor <;> norm_num

/-- Primer 3: energija protona e·720 V, zaokrožena na tri mesta.
trditev: FIZ-TEK-SS/elektrostatika#p3-energija
besedilo: »$W = 1{,}6 \cdot 10^{-19} \cdot 720\,\mathrm{J} \approx 1{,}15 \cdot 10^{-16}\,\mathrm{J}$.« -/
theorem p3_energija : |e0 * 720 - 1.15 * 10 ^ (-16 : ℤ)| < 0.005 * 10 ^ (-16 : ℤ) := by
  unfold e0; rw [abs_lt]; constructor <;> norm_num

/-- Primer 3: hitrost protona iz ½mv² = W; enako zaokrožena vrednost je tudi pri nezaokroženi energiji e·720 V.
trditev: FIZ-TEK-SS/elektrostatika#p3-hitrost
besedilo: »$v = \sqrt{\dfrac{2W}{m_p}} = \sqrt{\dfrac{2 \cdot 1{,}15 \cdot 10^{-16}}{1{,}67 \cdot 10^{-27}}}\,\mathrm{m/s} \approx 3{,}7 \cdot 10^{5}\,\mathrm{m/s}$.« -/
theorem p3_hitrost {W v : ℝ} (hW : 0 ≤ W) (hv : 0 ≤ v) : (1 / 2 * mp * v ^ 2 = W ↔ v = √(2 * W / mp)) ∧
    |√(2 * (1.15 * 10 ^ (-16 : ℤ)) / mp) - 3.7 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧ |√(2 * (e0 * 720) / mp) - 3.7 * 10 ^ 5| < 0.05 * 10 ^ 5 := by
  refine ⟨by rw [eq_comm]; exact p2_napetost (by unfold mp; positivity) hv hW, ?_, ?_⟩ <;>
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add]
    unfold mp
    try unfold e0
    exact ⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩

example := p3_hitrost (W := 1) (v := 1) one_pos.le one_pos.le

/-! ## Pogoste napake -/

/-- Pogosta napaka: vsota jakosti obeh polj ni jakost skupnega polja.
trditev: FIZ-TEK-SS/elektrostatika#napaka-vsota
besedilo: »V Primeru 3 bi tako dobil $1{,}44 \cdot 10^{4}\,\mathrm{V/m}$ namesto $8{,}64 \cdot 10^{3}\,\mathrm{V/m}$« -/
theorem napaka_vsota : Et k9 (2 * 10 ^ (-9 : ℤ)) 0.05 + Et k9 (2 * 10 ^ (-9 : ℤ)) 0.05 = 1.44 * 10 ^ 4 ∧
    (1.44 * 10 ^ 4 : ℝ) ≠ 8.64 * 10 ^ 3 := by unfold Et k9; constructor <;> norm_num

/-- Na sredini M med nabojema v M − u in M + u: pri +q in −q je potencial 0, polje pa kaže od +q proti −q (pozitiven večkratnik u);
pri dveh enakih nabojih je polje 0, potencial pa ne.
trditev: FIZ-TEK-SS/elektrostatika#sredina
besedilo: »Na sredini med $+q$ in $-q$ je $V = 0$, polje pa je usmerjeno proti $-q$ in ni nič. Na sredini med dvema enakima nabojema je obratno: $E = 0$, $V \neq 0$« -/
theorem sredina {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q : ℝ} (hk : 0 < k) (hq : 0 < q) (M : V) {u : V} (hu : u ≠ 0) :
    Vt k q ‖M - (M - u)‖ + Vt k (-q) ‖M - (M + u)‖ = 0 ∧
    (∃ c : ℝ, 0 < c ∧ Ev k q (M - u) M + Ev k (-q) (M + u) M = c • u) ∧ Ev k q (M - u) M + Ev k (-q) (M + u) M ≠ 0 ∧
    Ev k q (M - u) M + Ev k q (M + u) M = 0 ∧ Vt k q ‖M - (M - u)‖ + Vt k q ‖M - (M + u)‖ ≠ 0 := by
  have hn : 0 < ‖u‖ := norm_pos_iff.2 hu
  have e1 : M - (M - u) = u := by abel
  have e2 : M - (M + u) = -u := by abel
  have key : Ev k q (M - u) M + Ev k (-q) (M + u) M = (2 * (k * q / ‖u‖ ^ 3)) • u := by
    unfold Ev; rw [e1, e2, norm_neg, smul_neg, ← neg_smul, ← add_smul]; congr 1; ring
  have hc : 0 < 2 * (k * q / ‖u‖ ^ 3) := by positivity
  refine ⟨?_, ⟨_, hc, key⟩, by rw [key]; exact smul_ne_zero hc.ne' hu, ?_, ?_⟩
  · unfold Vt; rw [e1, e2, norm_neg]; ring
  · unfold Ev; rw [e1, e2, norm_neg, smul_neg, add_neg_cancel]
  · unfold Vt; rw [e1, e2, norm_neg]; positivity

example := sredina (V := ℝ) (k := 1) (q := 1) one_pos one_pos 0 (u := 1) one_ne_zero

/-- Enaki kroglici (polmer R) imata po dotiku isti potencial, vsota nabojev se ohrani: vsaka dobi polovico vsote s predznaki.
trditev: FIZ-TEK-SS/elektrostatika#delitev
besedilo: »Enaki kovinski kroglici si ob dotiku razdelita **vsoto** nabojev s predznaki: $+6\,\mathrm{nC}$ in $-2\,\mathrm{nC}$ dasta vsaki $+2\,\mathrm{nC}$, ne $+4\,\mathrm{nC}$.« -/
theorem delitev {k R Q₁ Q₂ : ℝ} (hk : k ≠ 0) (hR : R ≠ 0) : (Vt k Q₁ R = Vt k Q₂ R ∧ Q₁ + Q₂ = 6 + -2 ↔ Q₁ = 2 ∧ Q₂ = 2) ∧
    (2 : ℝ) ≠ 4 := by
  refine ⟨⟨fun ⟨h, s⟩ => ?_, fun ⟨a, b⟩ => ⟨by rw [a, b], by rw [a, b]; norm_num⟩⟩, by norm_num⟩
  unfold Vt at h
  have := mul_left_cancel₀ hk ((div_left_inj₀ hR).1 h)
  constructor <;> linarith

example := delitev (k := 1) (R := 1) (Q₁ := 2) (Q₂ := 2) one_ne_zero one_ne_zero

/-! ## Preveri se -/

/-- Kviz: točke C(−1, 0), A(2, 0), B(0, 3), D(3, 3) v cm; jakost pada z razdaljo, zato je vrstni red C, A, B, D.
trditev: FIZ-TEK-SS/elektrostatika#kviz-razvrsti
besedilo: »Polje pada s kvadratom razdalje, $E = k\frac{Q}{r^2}$. Razdalje so $1\,\mathrm{cm}$ (C), $2\,\mathrm{cm}$ (A), $3\,\mathrm{cm}$ (B) in $\sqrt{3^2 + 3^2} \approx 4{,}2\,\mathrm{cm}$ (D). Smer od naboja ni pomembna.« -/
theorem kviz_razvrsti {k Q : ℝ} (hk : 0 < k) (hQ : 0 < Q) : √((-1) ^ 2 + 0 ^ 2) = (1 : ℝ) ∧ √(2 ^ 2 + 0 ^ 2) = (2 : ℝ) ∧
    √(0 ^ 2 + 3 ^ 2) = (3 : ℝ) ∧ |√(3 ^ 2 + 3 ^ 2) - 4.2| < (0.05 : ℝ) ∧
    Et k Q (√(3 ^ 2 + 3 ^ 2) / 100) < Et k Q (3 / 100) ∧ Et k Q (3 / 100) < Et k Q (2 / 100) ∧ Et k Q (2 / 100) < Et k Q (1 / 100) := by
  have hkQ : 0 < k * Q := by positivity
  have m : ∀ a b : ℝ, 0 < a → a < b → Et k Q (b / 100) < Et k Q (a / 100) := fun a b ha hab => by
    unfold Et
    exact div_lt_div_of_pos_left hkQ (by positivity) (pow_lt_pow_left₀ (by linarith) (by positivity) two_ne_zero)
  have h1 : 4.2 < √((3 : ℝ) ^ 2 + 3 ^ 2) := lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √((3 : ℝ) ^ 2 + 3 ^ 2) < 4.25 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, ?_, ?_, by rw [abs_lt]; constructor <;> linarith, m _ _ (by norm_num) (lt_trans (by norm_num) h1), m _ _ (by norm_num) (by norm_num),
    m _ _ (by norm_num) (by norm_num)⟩
  · rw [show ((2 : ℝ) ^ 2 + 0 ^ 2) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  · rw [show ((0 : ℝ) ^ 2 + 3 ^ 2) = 3 ^ 2 by norm_num, sqrt_sq (by norm_num)]

example := kviz_razvrsti (k := 1) (Q := 1) one_pos one_pos

/-- Kviz: 120 μN je velikost sile pred dotikom, po dotiku je sila drugačna.
trditev: FIZ-TEK-SS/elektrostatika#kviz-120
besedilo: »To je sila pred dotikom: $k \cdot 6 \cdot 2 \cdot 10^{-18}/0{,}03^2$. Po dotiku sta naboja drugačna.« -/
theorem kviz_120 : 9.0 * 10 ^ 9 * 6 * 2 * 10 ^ (-18 : ℤ) / 0.03 ^ 2 = (120 * 10 ^ (-6 : ℤ) : ℝ) ∧
    |Coul k9 (6 * 10 ^ (-9 : ℤ)) (-2 * 10 ^ (-9 : ℤ)) 0.03| = 120 * 10 ^ (-6 : ℤ) ∧
    Coul k9 (2 * 10 ^ (-9 : ℤ)) (2 * 10 ^ (-9 : ℤ)) 0.03 ≠ 120 * 10 ^ (-6 : ℤ) := by
  unfold Coul k9; refine ⟨by norm_num, by norm_num [abs_of_neg, abs_of_pos], by norm_num⟩

/-- Kviz: naboj 4 nC na vsaki kroglici bi dal 160 μN, pravi naboj je 2 nC.
trditev: FIZ-TEK-SS/elektrostatika#kviz-160
besedilo: »Naboj si razdelita s predznaki: $(+6 - 2)/2 = +2\,\mathrm{nC}$, ne $(6 + 2)/2 = 4\,\mathrm{nC}$.« -/
theorem kviz_160 : ((6 - 2) / 2 : ℝ) = 2 ∧ ((6 + 2) / 2 : ℝ) = 4 ∧ (2 : ℝ) ≠ 4 ∧
    Coul k9 (4 * 10 ^ (-9 : ℤ)) (4 * 10 ^ (-9 : ℤ)) 0.03 = 160 * 10 ^ (-6 : ℤ) := by
  unfold Coul k9; refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz: po dotiku je sila odbojna (pozitivna) in velika 40 μN, prej je bila privlačna (negativna) in velika 120 μN.
trditev: FIZ-TEK-SS/elektrostatika#kviz-40
besedilo: »Vsaka ima $+2\,\mathrm{nC}$, zato se odbijata: $F = 9{,}0 \cdot 10^9 \cdot \frac{(2 \cdot 10^{-9})^2}{0{,}03^2}\,\mathrm{N} = 4{,}0 \cdot 10^{-5}\,\mathrm{N} = 40\,\mu\mathrm{N}$. Prej sta se privlačili s $120\,\mu\mathrm{N}$.« -/
theorem kviz_40 : Coul k9 (2 * 10 ^ (-9 : ℤ)) (2 * 10 ^ (-9 : ℤ)) 0.03 = 9.0 * 10 ^ 9 * ((2 * 10 ^ (-9 : ℤ)) ^ 2 / 0.03 ^ 2) ∧
    Coul k9 (2 * 10 ^ (-9 : ℤ)) (2 * 10 ^ (-9 : ℤ)) 0.03 = 4.0 * 10 ^ (-5 : ℤ) ∧ (4.0 * 10 ^ (-5 : ℤ) : ℝ) = 40 * 10 ^ (-6 : ℤ) ∧
    Coul k9 (6 * 10 ^ (-9 : ℤ)) (-2 * 10 ^ (-9 : ℤ)) 0.03 = -(120 * 10 ^ (-6 : ℤ)) := by
  unfold Coul k9; refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz: napetost 30 namesto 30 000 da 4,8·10⁻¹⁸ J, kar ni prava energija.
trditev: FIZ-TEK-SS/elektrostatika#kviz-kilovolti
besedilo: »Napetost si vstavil v kilovoltih. $30\,\mathrm{kV} = 30\,000\,\mathrm{V}$.« -/
theorem kviz_kilovolti : (30 * 10 ^ 3 : ℝ) = 30000 ∧ e0 * 30 = 4.8 * 10 ^ (-18 : ℤ) ∧ e0 * 30 ≠ e0 * 30000 := by
  unfold e0; refine ⟨by norm_num, by norm_num, by norm_num⟩

/-- Kviz: polovica velja pri kondenzatorju, kjer napetost raste; pri stalni napetosti U je delo celo eU, ne 2,4·10⁻¹⁵ J.
trditev: FIZ-TEK-SS/elektrostatika#kviz-polovica
besedilo: »Polovica velja za energijo kondenzatorja. Elektron preleti ves čas isto napetost, zato dobi celo $eU$.« -/
theorem kviz_polovica {C Q U : ℝ} (hU : U ≠ 0) (hQ : Q ≠ 0) (h : C = Q / U) : Wk C Q = 1 / 2 * Q * U ∧
    (∫ _q in (0 : ℝ)..e0, U) = e0 * U ∧ 1 / 2 * e0 * 30000 = 2.4 * 10 ^ (-15 : ℤ) ∧ 1 / 2 * e0 * 30000 ≠ e0 * 30000 := by
  refine ⟨Wk_QU hU hQ h, by simp, ?_, ?_⟩ <;> unfold e0 <;> norm_num

example := kviz_polovica (Q := 1) (U := 1) one_ne_zero one_ne_zero rfl

/-- Kviz: kinetična energija elektrona po napetosti 30 kV.
trditev: FIZ-TEK-SS/elektrostatika#kviz-rentgen
besedilo: »$W = eU = 1{,}6 \cdot 10^{-19}\,\mathrm{C} \cdot 30\,000\,\mathrm{V} = 4{,}8 \cdot 10^{-15}\,\mathrm{J}$.« -/
theorem kviz_rentgen : e0 * (30 * 10 ^ 3) = 1.6 * 10 ^ (-19 : ℤ) * 30000 ∧ e0 * (30 * 10 ^ 3) = 4.8 * 10 ^ (-15 : ℤ) := by
  unfold e0; constructor <;> norm_num

end Evklid.Lekcije.FIZ_TEK_SS.Elektrostatika
