/-
vir: content/lessons/UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote.md
sha256: 95762358fe880d3bdf53f9798a99fb317c1e3f8bde2d0391b3a97dcd39040192
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene; temperature so v °C, ker nastopajo le razlike.
Naravni zakoni in korelacije so predpostavke izrekov: enačba prestopa Φ = α A (T_s − T_∞), Fourierov zakon q = −λ T'(x), enak tok skozi
vse zaporedne plasti (stacionarno, brez virov), neodvisnost zveze od izbire enot, korelacije Nu(Re, Pr) in Nu(Ra), α ∝ v^0,8 v reaktorju.
»≈« je dokazan z mejo napake (za nezaokroženo verigo računa).
Ni v Leanu: korelacije in njihova območja veljavnosti (meritve), dolžina termično razvitega toka, tabela tipičnih prestopnosti, snovne lastnosti,
pomen števil Re, Pr in Gr z besedami, savna, sevanje, uporaba v stroki (razen merila posode), postopek, risbe in interaktivna skica.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_KI2.KonvekcijaInPrestopToplote

open Filter Topology MeasureTheory

/-- Nusseltovo število. -/
noncomputable def Nu (α L lam : ℝ) : ℝ := α * L / lam
/-- Reynoldsovo število. -/
noncomputable def Re (ρ v L η : ℝ) : ℝ := ρ * v * L / η
/-- Prandtlovo število. -/
noncomputable def Pr (η cp lam : ℝ) : ℝ := η * cp / lam
/-- Grashofovo število. -/
noncomputable def Gr (g β dT L ν : ℝ) : ℝ := g * β * dT * L ^ 3 / ν ^ 2
/-- Rayleighovo število. -/
noncomputable def Ra (g β dT L ν P : ℝ) : ℝ := Gr g β dT L ν * P
/-- Prehodnost iz prestopnosti α₁, α₂ in upora stene r = d/λ_s na enoto ploščine; da je to res U iz Φ = UA(T₁ − T₂), dokaže
`toplotna_prehodnost`. -/
noncomputable def prehod (α₁ r α₂ : ℝ) : ℝ := 1 / (1 / α₁ + r + 1 / α₂)

/-! ## Orodje: računanje z mejami -/

/-- pomozno -/
theorem iv_abs {x a b c e : ℝ} (h : a ≤ x ∧ x ≤ b) (h₁ : c - e ≤ a) (h₂ : b ≤ c + e) : |x - c| ≤ e :=
  abs_le.2 ⟨by linarith [h.1], by linarith [h.2]⟩

/-- pomozno -/
theorem iv_c (c : ℝ) : c ≤ c ∧ c ≤ c := ⟨le_rfl, le_rfl⟩

/-- pomozno -/
theorem iv_mul {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    a * c ≤ x * y ∧ x * y ≤ b * d :=
  ⟨mul_le_mul hx.1 hy.1 hc (ha.trans hx.1), mul_le_mul hx.2 hy.2 (hc.trans hy.1) (ha.trans (hx.1.trans hx.2))⟩

/-- pomozno -/
theorem iv_div {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) (ha : 0 ≤ a) (hc : 0 < c) :
    a / d ≤ x / y ∧ x / y ≤ b / c :=
  ⟨div_le_div₀ (ha.trans hx.1) hx.1 (hc.trans_le hy.1) hy.2, div_le_div₀ (ha.trans (hx.1.trans hx.2)) hx.2 hc hy.1⟩

/-- pomozno -/
theorem iv_add {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a + c ≤ x + y ∧ x + y ≤ b + d :=
  ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

/-- pomozno -/
theorem iv_sub {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a - d ≤ x - y ∧ x - y ≤ b - c :=
  ⟨sub_le_sub hx.1 hy.2, sub_le_sub hx.2 hy.1⟩

/-- Razširitev meja na krajši števili.
pomozno -/
theorem iv_w {x a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (h₁ : c ≤ a) (h₂ : b ≤ d) : c ≤ x ∧ x ≤ d :=
  ⟨h₁.trans hx.1, hx.2.trans h₂⟩

/-- pomozno -/
theorem iv_pi : 3.141592 ≤ Real.pi ∧ Real.pi ≤ 3.141593 := ⟨Real.pi_gt_d6.le, Real.pi_lt_d6.le⟩

/-- Meje za ln y, y = 2^k z, iz vrste za ln((1+x)/(1−x)).
pomozno -/
theorem iv_ln {y z a b : ℝ} (k n : ℕ) (e : y = 2 ^ k * z) (hz : 1 ≤ z)
    (ha : a ≤ k * 0.6931471803 + 2 * ∑ i ∈ Finset.range n, ((z - 1) / (z + 1)) ^ (2 * i + 1) / (2 * i + 1))
    (hb : k * 0.6931471808 + 2 * ((∑ i ∈ Finset.range n, ((z - 1) / (z + 1)) ^ (2 * i + 1) / (2 * i + 1)) +
      ((z - 1) / (z + 1)) ^ (2 * n + 1) / (1 - ((z - 1) / (z + 1)) ^ 2)) ≤ b) : a ≤ Real.log y ∧ Real.log y ≤ b := by
  have h0 : 0 ≤ (z - 1) / (z + 1) := div_nonneg (by linarith) (by linarith)
  have h1 : (z - 1) / (z + 1) < 1 := by rw [div_lt_one (by linarith)]; linarith
  have q : (1 + (z - 1) / (z + 1)) / (1 - (z - 1) / (z + 1)) = z := by
    have : z + 1 ≠ 0 := by linarith
    field_simp
    ring_nf
  have l := Real.sum_range_le_log_div h0 h1 n
  have u := Real.log_div_le_sum_range_add h0 h1 n
  rw [q] at l u
  have t1 := mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  have t2 := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  rw [e, Real.log_mul (by positivity) (by linarith), Real.log_pow]
  constructor <;> linarith

/-- Funkcija z odvodom 0 na [a, b] je tam stalna.
pomozno -/
theorem stalna {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (h : ∀ x ∈ Set.Icc a b, HasDerivAt f 0 x) : f b = f a :=
  constant_of_has_deriv_right_zero (fun x hx => (h x hx).continuousAt.continuousWithinAt)
    (fun x hx => (h x ⟨hx.1, hx.2.le⟩).hasDerivWithinAt) b ⟨hab, le_rfl⟩

/-- Meje za potenco z racionalnim eksponentom p = m/k.
pomozno -/
theorem iv_pot {x a b p : ℝ} (m k : ℕ) (hk : k ≠ 0) (hp : p = m / k) (hx : 0 ≤ x) (hb : 0 ≤ b)
    (h₁ : a ^ k ≤ x ^ m) (h₂ : x ^ m ≤ b ^ k) : a ≤ x ^ p ∧ x ^ p ≤ b := by
  have h0 : 0 ≤ x ^ p := by positivity
  have h : (x ^ p) ^ k = x ^ m := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx, hp, div_mul_cancel₀ _ (Nat.cast_ne_zero.2 hk), Real.rpow_natCast]
  exact ⟨le_of_pow_le_pow_left₀ hk h0 (by rw [h]; exact h₁), le_of_pow_le_pow_left₀ hk hb (by rw [h]; exact h₂)⟩

/-- Padec temperature v ravni steni iz Fourierovega zakona pri stalni gostoti toka.
pomozno -/
theorem padec_stene (T T' : ℝ → ℝ) (q d lam : ℝ) (hd : 0 ≤ d) (hl : 0 < lam) (hT : ∀ x ∈ Set.Icc 0 d, HasDerivAt T (T' x) x)
    (hF : ∀ x ∈ Set.Icc 0 d, q = -(lam * T' x)) : T 0 - T d = q * d / lam := by
  have h := stalna (f := fun x => T x + q / lam * x) hd fun x hx => by
    have := (hT x hx).add ((hasDerivAt_id x).const_mul (q / lam))
    convert this using 1
    rw [hF x hx]; field_simp; ring
  simp only [mul_zero, add_zero] at h
  rw [← h]; ring

/-! ## Uvod in mamljiva predpostavka -/

/-- Uvod: Fourierov zakon za ravno steno (predpostavka) s temperaturama tekočin na površinah.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#uvod-napoved
besedilo: »Tehnolog uporabi enačbo za ravno steno in napove hladilno moč $\Phi = 16 \cdot 1{,}2 \cdot 60/0{,}0050\,\mathrm{W} = 230\,400\,\mathrm{W}$, torej $230\,\mathrm{kW}$.« -/
theorem uvod_napoved (T T' : ℝ → ℝ) (P : ℝ) (hT : ∀ x ∈ Set.Icc 0 0.0050, HasDerivAt T (T' x) x)
    (hF : ∀ x ∈ Set.Icc (0 : ℝ) 0.0050, P / 1.2 = -(16 * T' x)) (h₀ : T 0 = 80) (h₁ : T 0.0050 = 20) :
    P = 16 * 1.2 * 60 / 0.0050 ∧ P = 230400 ∧ |P / 1000 - 230| ≤ 0.5 := by
  have h := padec_stene T T' (P / 1.2) 0.0050 16 (by norm_num) (by norm_num) hT hF
  rw [h₀, h₁] at h
  have e : P = 230400 := by linarith
  subst e; norm_num [abs_le]

example := uvod_napoved (fun x => 80 - 12000 * x) (fun _ => -12000) 230400
  (fun x _ => by simpa using ((hasDerivAt_id x).const_mul 12000).const_sub 80) (fun _ _ => by norm_num) (by norm_num) (by norm_num)

/-- Uvod: voda odnaša Φ = ṁ c ΔT, napoved je bila 12-krat (na 0,5) prevelika.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#uvod-meritev
besedilo: »Voda torej odnaša le $0{,}30 \cdot 4180 \cdot 15{,}0\,\mathrm{W} = 18\,810\,\mathrm{W}$. Napoved je bila dvanajstkrat prevelika.« -/
theorem uvod_meritev (P m c dT : ℝ) (h : P = m * c * dT) (hm : m = 0.30) (hc : c = 4180) (hd : dT = 15.0) :
    P = 18810 ∧ |230400 / P - 12| ≤ 0.5 := by
  subst hm hc hd h; norm_num [abs_le]

example := uvod_meritev _ _ _ _ rfl rfl rfl rfl

/-- Padec na jeklu iz Fourierovega zakona pri izmerjenem toku; preostanek od 60 K je 55 K (na 0,5 K).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#padec-na-jeklu
besedilo: »Na jeklu pade manj kot $5\,\mathrm{K}$ od $60\,\mathrm{K}$. Preostalih $55\,\mathrm{K}$ pade v tekočinah« -/
theorem padec_na_jeklu (T T' : ℝ → ℝ) (hT : ∀ x ∈ Set.Icc 0 0.0050, HasDerivAt T (T' x) x)
    (hF : ∀ x ∈ Set.Icc (0 : ℝ) 0.0050, 18810 / 1.2 = -(16 * T' x)) :
    |T 0 - T 0.0050 - 4.9| ≤ 0.05 ∧ T 0 - T 0.0050 < 5 ∧ |((80 - T 0) + (T 0.0050 - 20)) - 55| ≤ 0.5 := by
  have h := padec_stene T T' (18810 / 1.2) 0.0050 16 (by norm_num) (by norm_num) hT hF
  norm_num at h
  refine ⟨abs_le.2 ⟨?_, ?_⟩, ?_, abs_le.2 ⟨?_, ?_⟩⟩ <;> norm_num <;> linarith

example := padec_na_jeklu (fun x => 80 - 979.6875 * x) (fun _ => -979.6875)
  (fun x _ => by simpa using ((hasDerivAt_id x).const_mul 979.6875).const_sub 80) (fun _ _ => by norm_num)

/-- Vrstice tabele s termočleni: padci so razlike temperatur in dajo skupaj 60 K.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#tabela-padcev
besedilo: »| notranja površina | $53{,}9$ | $26{,}1$ | | zunanja površina | $49{,}0$ | $4{,}9$ | | voda, daleč od stene | $20{,}0$ | $29{,}0$ |« -/
theorem tabela_padcev : (80.0 - 53.9 : ℝ) = 26.1 ∧ (53.9 - 49.0 : ℝ) = 4.9 ∧ (49.0 - 20.0 : ℝ) = 29.0 ∧ (26.1 + 4.9 + 29.0 : ℝ) = 60 := by
  norm_num

/-- Enak upor na ploščino: d/16 = 0,001/0,6; debelina jekla je 27 mm (na 0,5 mm), torej malo manj kot 3 cm.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#milimeter-vode
besedilo: »Milimeter vode ovira toploto toliko kot skoraj trije centimetri nerjavnega jekla.« -/
theorem milimeter_vode (d : ℝ) (h : d / 16 = 0.001 / 0.6) : |d - 0.027| ≤ 0.0005 ∧ d < 0.03 := by
  have e : d = 16 * (0.001 / 0.6) := by linarith
  subst e; norm_num [abs_le]

example := milimeter_vode (16 * (0.001 / 0.6)) (by norm_num)

/-! ## Toplotna prestopnost in nadomestni film -/

/-- Iz enačbe prestopa: α je q/(T_s − T_∞), q = Φ/A.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#prestopnost-razmerje
besedilo: »**Toplotna prestopnost** $\alpha$ je razmerje med gostoto toplotnega toka na površini in razliko med temperaturama površine in tekočine, $\alpha = q/(T_\mathrm{s} - T_\infty)$.« -/
theorem prestopnost_razmerje (P α A Ts Tn : ℝ) (hA : 0 < A) (hT : Ts ≠ Tn) : P = α * A * (Ts - Tn) ↔ α = P / A / (Ts - Tn) := by
  have : Ts - Tn ≠ 0 := sub_ne_zero.2 hT
  constructor
  · rintro rfl; field_simp
  · rintro rfl; field_simp

example := prestopnost_razmerje 1 1 1 1 0 one_pos one_ne_zero

/-- Prestopnosti v reaktorju iz enačbe prestopa (na 0,5).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#prestopnosti-reaktorja
besedilo: »Na strani zmesi je $\alpha = 15\,675/26{,}1 \approx 601\,\mathrm{W/(m^2\,K)}$, na strani vode $\alpha = 15\,675/29{,}0 \approx 541\,\mathrm{W/(m^2\,K)}$.« -/
theorem prestopnosti_reaktorja (α₁ α₂ : ℝ) (h₁ : 18810 = α₁ * 1.2 * (80 - 53.9)) (h₂ : 18810 = α₂ * 1.2 * (49.0 - 20)) :
    (18810 / 1.2 : ℝ) = 15675 ∧ α₁ = 15675 / 26.1 ∧ |α₁ - 601| ≤ 0.5 ∧ α₂ = 15675 / 29.0 ∧ |α₂ - 541| ≤ 0.5 := by
  have e₁ : α₁ = 15675 / 26.1 := by norm_num at h₁ ⊢; linarith
  have e₂ : α₂ = 15675 / 29.0 := by norm_num at h₂ ⊢; linarith
  subst e₁ e₂; norm_num [abs_le]

example := prestopnosti_reaktorja (15675 / 26.1) (15675 / 29.0) (by norm_num) (by norm_num)

/-- Izpeljava: Fourierov zakon v tekočini pri y = 0 in enačba prestopa opisujeta isti tok.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#prestopnost-strmina
besedilo: »$$\alpha = \frac{-\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}}{T_\mathrm{s} - T_\infty}.$$« -/
theorem prestopnost_strmina (T : ℝ → ℝ) (q α lam Ts Tn : ℝ) (hs : T 0 = Ts) (hne : Ts ≠ Tn) (hF : q = -(lam * deriv T 0))
    (hP : q = α * (Ts - Tn)) : α = -lam * deriv T 0 / (T 0 - Tn) ∧ α = -lam * deriv T 0 / (Ts - Tn) := by
  have : Ts - Tn ≠ 0 := sub_ne_zero.2 hne
  have e : α = -lam * deriv T 0 / (Ts - Tn) := by rw [eq_div_iff this]; linarith
  exact ⟨by rw [hs]; exact e, e⟩

example := prestopnost_strmina (fun _ => 1) 0 0 1 1 0 rfl one_ne_zero (by simp) (by simp)

/-- Nadomestni film: strmina ob steni (T_s − T_∞)/δ (padec, torej z minusom) da α = λ/δ; mirujoča plast debeline δ z istima
temperaturama prevaja enak tok in ima enak upor 1/α.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#nadomestni-film
besedilo: »Če strmino ob steni zapišemo kot $(T_\mathrm{s} - T_\infty)/\delta$, sledi $\alpha = \lambda/\delta$. Dolžina $\delta$ je debelina **nadomestnega filma**: mirujoče plasti, ki bi dala enak upor.« -/
theorem nadomestni_film (T : ℝ → ℝ) (q α lam δ Ts Tn : ℝ) (hl : 0 < lam) (hδ : 0 < δ) (hne : Ts ≠ Tn) (hs : T 0 = Ts)
    (hF : q = -(lam * deriv T 0)) (hP : q = α * (Ts - Tn)) (hd : deriv T 0 = -((Ts - Tn) / δ)) :
    α = lam / δ ∧ 1 / α = δ / lam ∧ ∀ (F F' : ℝ → ℝ) (q' : ℝ), (∀ x ∈ Set.Icc 0 δ, HasDerivAt F (F' x) x) →
      (∀ x ∈ Set.Icc 0 δ, q' = -(lam * F' x)) → F 0 = Ts → F δ = Tn → q' = q := by
  have n : Ts - Tn ≠ 0 := sub_ne_zero.2 hne
  have e : α = lam / δ := by
    rw [(prestopnost_strmina T q α lam Ts Tn hs hne hF hP).2, hd]; field_simp
  refine ⟨e, by rw [e, one_div_div], fun F F' q' hT hF' h0 h1 => ?_⟩
  have p := padec_stene F F' q' δ lam hδ.le hl hT hF'
  rw [h0, h1] at p
  rw [hP, e, p]; field_simp

example := nadomestni_film (fun y => 1 - y) 1 1 1 1 1 0 one_pos one_pos one_ne_zero (by norm_num)
  (by rw [((hasDerivAt_id (0 : ℝ)).const_sub 1).deriv]; norm_num) (by norm_num)
  (by rw [((hasDerivAt_id (0 : ℝ)).const_sub 1).deriv]; norm_num)

/-- Film vode v plašču (na 0,05 mm).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#film-vode
besedilo: »Za vodo v plašču je $\delta = 0{,}60/541\,\mathrm{m} \approx 1{,}1\,\mathrm{mm}$.« -/
theorem film_vode (δ : ℝ) (hδ : 0 < δ) (h : 541 = 0.60 / δ) : δ = 0.60 / 541 ∧ |δ * 1000 - 1.1| ≤ 0.05 := by
  have e : δ = 0.60 / 541 := by rw [eq_div_iff hδ.ne'] at h; rw [eq_div_iff (by norm_num)]; linarith
  subst e; norm_num [abs_le]

example := film_vode (0.60 / 541) (by norm_num) (by norm_num)

/-- Tanjši film pomeni večjo prestopnost.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#tanjsi-film
besedilo: »Kar tok pospeši ali zmeša, film stanjša in $\alpha$ poveča.« -/
theorem tanjsi_film (lam δ₁ δ₂ : ℝ) (hl : 0 < lam) (h₂ : 0 < δ₂) (h : δ₂ < δ₁) : lam / δ₁ < lam / δ₂ :=
  div_lt_div_of_pos_left hl h₂ h

example := tanjsi_film 1 2 1 one_pos one_pos one_lt_two

/-! ## Upor prestopa in prehodnost -/

/-- Toplotni upor R = ΔT/Φ pri prestopu.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#upor-prestopa
besedilo: »Iz $\Phi = \alpha A\Delta T$ takoj sledi toplotni upor prestopa $R_\alpha = 1/(\alpha A)$.« -/
theorem upor_prestopa (P α A dT R : ℝ) (hd : dT ≠ 0) (hP : P = α * A * dT) (hR : R = dT / P) :
    R = 1 / (α * A) := by
  rw [hR, hP, div_mul_cancel_right₀ hd, one_div]

example := upor_prestopa 1 1 1 1 1 one_ne_zero (by norm_num) (by norm_num)

/-- Korak dokaza: padci v filmih in steni ter njihova vsota.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#padci
besedilo: »Padci so $q/\alpha_1$, $qd/\lambda_\mathrm{s}$ in $q/\alpha_2$. Njihova vsota je $T_1 - T_2 = q\,(1/\alpha_1 + d/\lambda_\mathrm{s} + 1/\alpha_2)$« -/
theorem padci (T T' : ℝ → ℝ) (q α₁ α₂ d lam T₁ T₂ : ℝ) (h₁ : 0 < α₁) (h₂ : 0 < α₂) (hd : 0 ≤ d) (hl : 0 < lam)
    (p₁ : q = α₁ * (T₁ - T 0)) (hT : ∀ x ∈ Set.Icc 0 d, HasDerivAt T (T' x) x) (hF : ∀ x ∈ Set.Icc 0 d, q = -(lam * T' x))
    (p₂ : q = α₂ * (T d - T₂)) :
    T₁ - T 0 = q / α₁ ∧ T 0 - T d = q * d / lam ∧ T d - T₂ = q / α₂ ∧ T₁ - T₂ = q * (1 / α₁ + d / lam + 1 / α₂) := by
  have a : T₁ - T 0 = q / α₁ := by rw [eq_div_iff h₁.ne']; linarith
  have b := padec_stene T T' q d lam hd hl hT hF
  have c : T d - T₂ = q / α₂ := by rw [eq_div_iff h₂.ne']; linarith
  refine ⟨a, b, c, ?_⟩
  linear_combination a + b + c

example := padci (fun x => 2 - x) (fun _ => -1) 1 1 1 1 1 3 0 one_pos one_pos zero_le_one one_pos (by norm_num)
  (fun x _ => by simpa using (hasDerivAt_id x).const_sub 2) (fun _ _ => by norm_num) (by norm_num)

/-- Izrek o toplotni prehodnosti: skozi oba filma in steno teče isti tok (stacionarno, brez virov); Φ = UA(T₁ − T₂) velja natanko za U z
1/U = 1/α₁ + d/λ_s + 1/α₂ (za T₁ ≠ T₂).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#toplotna-prehodnost
besedilo: »Potem je $\Phi = UA\,(T_{1} - T_{2})$, kjer za **toplotno prehodnost** $U$ velja $$\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}.$$« -/
theorem toplotna_prehodnost (T T' : ℝ → ℝ) (P A U α₁ α₂ d lam T₁ T₂ : ℝ) (hA : 0 < A) (h₁ : 0 < α₁) (h₂ : 0 < α₂) (hd : 0 ≤ d)
    (hl : 0 < lam) (p₁ : P = α₁ * A * (T₁ - T 0)) (hT : ∀ x ∈ Set.Icc 0 d, HasDerivAt T (T' x) x)
    (hF : ∀ x ∈ Set.Icc 0 d, P / A = -(lam * T' x)) (p₂ : P = α₂ * A * (T d - T₂)) :
    P = prehod α₁ (d / lam) α₂ * A * (T₁ - T₂) ∧
      (T₁ ≠ T₂ → (P = U * A * (T₁ - T₂) ↔ 1 / U = 1 / α₁ + d / lam + 1 / α₂)) := by
  have h := (padci T T' (P / A) α₁ α₂ d lam T₁ T₂ h₁ h₂ hd hl (by rw [p₁]; field_simp) hT hF (by rw [p₂]; field_simp)).2.2.2
  have s : 0 < 1 / α₁ + d / lam + 1 / α₂ := by positivity
  set S := 1 / α₁ + d / lam + 1 / α₂ with hS
  have e : P = 1 / S * A * (T₁ - T₂) := by rw [h]; field_simp
  refine ⟨e, fun n => ?_⟩
  have n' : T₁ - T₂ ≠ 0 := sub_ne_zero.2 n
  constructor
  · intro k
    have : U = 1 / S := by
      have : U * (A * (T₁ - T₂)) = 1 / S * (A * (T₁ - T₂)) := by linarith
      exact mul_right_cancel₀ (mul_ne_zero hA.ne' n') this
    rw [this, one_div_one_div]
  · intro k
    rw [e, ← k, one_div_one_div]

example := toplotna_prehodnost (fun x => 2 - x) (fun _ => -1) 1 1 (1 / 3) 1 1 1 1 3 0 one_pos one_pos one_pos zero_le_one one_pos
  (by norm_num) (fun x _ => by simpa using (hasDerivAt_id x).const_sub 2) (fun _ _ => by norm_num) (by norm_num)

/-- Cev: Fourierov zakon Φ = −λ·2πrl·T'(r) v steni in prestopa na notranji (πd₁l) in zunanji (πd₂l) ploščini; upori se seštejejo.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#upori-cevi
besedilo: »Pri cevi sta notranja in zunanja ploščina različni, zato seštevamo prave upore: $1/(\alpha_1A_1)$, upor valjaste stene in $1/(\alpha_2A_2)$.« -/
theorem upori_cevi (T T' : ℝ → ℝ) (P α₁ α₂ lam l d₁ d₂ T₁ T₂ : ℝ) (h₁ : 0 < α₁) (h₂ : 0 < α₂) (hl : 0 < lam) (hl' : 0 < l)
    (hd₁ : 0 < d₁) (hd : d₁ ≤ d₂) (p₁ : P = α₁ * (Real.pi * d₁ * l) * (T₁ - T (d₁ / 2)))
    (hT : ∀ r ∈ Set.Icc (d₁ / 2) (d₂ / 2), HasDerivAt T (T' r) r)
    (hF : ∀ r ∈ Set.Icc (d₁ / 2) (d₂ / 2), P = -(lam * (2 * Real.pi * r * l) * T' r))
    (p₂ : P = α₂ * (Real.pi * d₂ * l) * (T (d₂ / 2) - T₂)) :
    T (d₁ / 2) - T (d₂ / 2) = P * (Real.log (d₂ / d₁) / (2 * Real.pi * lam * l)) ∧
    P = (T₁ - T₂) / (1 / (α₁ * (Real.pi * d₁ * l)) + Real.log (d₂ / d₁) / (2 * Real.pi * lam * l) + 1 / (α₂ * (Real.pi * d₂ * l))) := by
  have hd₂ : 0 < d₂ := hd₁.trans_le hd
  have π0 := Real.pi_pos
  have h := stalna (f := fun r => T r + P / (2 * Real.pi * lam * l) * Real.log r) (by linarith : d₁ / 2 ≤ d₂ / 2) fun r hr => by
    have r0 : 0 < r := lt_of_lt_of_le (by positivity) hr.1
    have := (hT r hr).add ((Real.hasDerivAt_log r0.ne').const_mul (P / (2 * Real.pi * lam * l)))
    convert this using 1
    rw [hF r hr]; field_simp; ring
  have L : Real.log (d₂ / d₁) = Real.log (d₂ / 2) - Real.log (d₁ / 2) := by
    rw [← Real.log_div (by positivity) (by positivity)]; congr 1; field_simp
  have b : T (d₁ / 2) - T (d₂ / 2) = P * (Real.log (d₂ / d₁) / (2 * Real.pi * lam * l)) := by
    rw [L]; linear_combination h
  refine ⟨b, ?_⟩
  have a : T₁ - T (d₁ / 2) = P * (1 / (α₁ * (Real.pi * d₁ * l))) := by rw [p₁]; field_simp
  have c : T (d₂ / 2) - T₂ = P * (1 / (α₂ * (Real.pi * d₂ * l))) := by rw [p₂]; field_simp
  have g : 0 ≤ Real.log (d₂ / d₁) := Real.log_nonneg ((one_le_div hd₁).2 hd)
  rw [eq_div_iff (by positivity)]
  linear_combination -a - b - c

example := upori_cevi (fun r => -Real.log r) (fun r => -r⁻¹) (2 * Real.pi) 1 (1 / 2) 1 1 2 4 1 (-Real.log 2 - 1) one_pos (by norm_num)
  one_pos one_pos two_pos (by norm_num) (by norm_num; ring)
  (fun r hr => (Real.hasDerivAt_log (by have := hr.1; norm_num at this; linarith)).neg)
  (fun r hr => by have : r ≠ 0 := by have := hr.1; norm_num at this; linarith
                  field_simp) (by norm_num; ring)

/-- Prehodnost je manjša od obeh prestopnosti (r ≥ 0 je upor stene).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#manjsa-od-najmanjse
besedilo: »Prehodnost je manjša od **najmanjše** prestopnosti, saj so vsi členi vsote pozitivni.« -/
theorem manjsa_od_najmanjse (α₁ r α₂ : ℝ) (h₁ : 0 < α₁) (hr : 0 ≤ r) (h₂ : 0 < α₂) : prehod α₁ r α₂ < min α₁ α₂ := by
  have a : 0 < 1 / α₁ := by positivity
  have b : 0 < 1 / α₂ := by positivity
  rw [prehod, lt_min_iff]
  constructor
  · rw [one_div_lt (by positivity) h₁]; linarith
  · rw [one_div_lt (by positivity) h₂]; linarith

example := manjsa_od_najmanjse 1 0 1 one_pos le_rfl one_pos

/-- Največji upor m določa skupnega: m ≤ 1/U ≤ 3m; ko je upor prve strani in stene zanemarljiv, gre U proti α₂.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#najvecji-upor
besedilo: »Največji upor torej določa izid.« -/
theorem najvecji_upor (α₁ r α₂ : ℝ) (h₁ : 0 < α₁) (hr : 0 ≤ r) (h₂ : 0 < α₂) :
    max (max (1 / α₁) r) (1 / α₂) ≤ 1 / prehod α₁ r α₂ ∧ 1 / prehod α₁ r α₂ ≤ 3 * max (max (1 / α₁) r) (1 / α₂) ∧
    Tendsto (fun a => prehod a 0 α₂) atTop (𝓝 α₂) := by
  have a : 0 < 1 / α₁ := by positivity
  have b : 0 < 1 / α₂ := by positivity
  have m1 := le_max_left (max (1 / α₁) r) (1 / α₂)
  have m2 := le_max_right (max (1 / α₁) r) (1 / α₂)
  have m3 := le_max_left (1 / α₁) r
  have m4 := le_max_right (1 / α₁) r
  rw [prehod, one_div_one_div]
  refine ⟨max_le (max_le (by linarith) (by linarith)) (by linarith), by linarith, ?_⟩
  have t : Tendsto (fun a : ℝ => 1 / a + 0 + 1 / α₂) atTop (𝓝 (0 + 0 + 1 / α₂)) :=
    ((tendsto_const_nhds.div_atTop tendsto_id).add_const 0).add_const _
  have u := (tendsto_const_nhds (x := (1 : ℝ))).div t (by simpa using h₂.ne')
  simpa [prehod] using u

example := najvecji_upor 1 0 1 one_pos le_rfl one_pos

/-- Para in zrak ob tanki steni (upor stene 0): izida obeh ukrepov (na 0,05), drugi je skoraj podvojitev (1,99-krat).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#en-ukrep
besedilo: »Zdaj je $U \approx 39{,}8$. Dvojna $\alpha_1$ da $U \approx 39{,}9$, torej skoraj nič. Dvojna $\alpha_2$ da $U \approx 79{,}4$, skoraj dvakrat več.« -/
theorem en_ukrep : |prehod 10000 0 40 - 39.8| ≤ 0.05 ∧ |prehod (2 * 10000) 0 40 - 39.9| ≤ 0.05 ∧
    |prehod 10000 0 (2 * 40) - 79.4| ≤ 0.05 ∧ |prehod 10000 0 (2 * 40) / prehod 10000 0 40 - 2| ≤ 0.01 := by
  norm_num [prehod, abs_le]

/-- pomozno -/
theorem pot4 : 3.0314 ≤ (4 : ℝ) ^ (0.8 : ℝ) ∧ (4 : ℝ) ^ (0.8 : ℝ) ≤ 3.0315 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_prehod {x y a b c d : ℝ} (r : ℝ) (hr : 0 ≤ r) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) (ha : 0 < a) (hc : 0 < c) :
    prehod a r c ≤ prehod x r y ∧ prehod x r y ≤ prehod b r d := by
  have x0 := ha.trans_le hx.1
  have y0 := hc.trans_le hy.1
  have b0 := x0.trans_le hx.2
  have d0 := y0.trans_le hy.2
  unfold prehod
  constructor
  · have := one_div_le_one_div_of_le ha hx.1
    have := one_div_le_one_div_of_le hc hy.1
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  · have := one_div_le_one_div_of_le x0 hx.2
    have := one_div_le_one_div_of_le y0 hy.2
    exact one_div_le_one_div_of_le (by positivity) (by linarith)

/-- Reaktor z vodo v plašču: α na strani zmesi je sorazmerna z v^0,8 (predpostavka), pri v₀ je 15 675/26,1.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#hitrejse-mesalo
besedilo: »Upora obeh filmov sta tam podobna, zato štirikrat hitrejše mešalo dvigne $U$ z $261$ na $369\,\mathrm{W/(m^2\,K)}$, ne na štirikratno vrednost.« -/
theorem hitrejse_mesalo (α : ℝ → ℝ) (c v₀ : ℝ) (hv : 0 < v₀) (h : ∀ v, 0 < v → α v = c * v ^ (0.8 : ℝ)) (h₀ : α v₀ = 15675 / 26.1) :
    |prehod (α v₀) (0.0050 / 16) (15675 / 29.0) - 261| ≤ 0.5 ∧ |prehod (α (4 * v₀)) (0.0050 / 16) (15675 / 29.0) - 369| ≤ 0.5 ∧
    prehod (α (4 * v₀)) (0.0050 / 16) (15675 / 29.0) < 4 * prehod (α v₀) (0.0050 / 16) (15675 / 29.0) := by
  have e : α (4 * v₀) = 4 ^ (0.8 : ℝ) * (15675 / 26.1) := by
    rw [← h₀, h _ hv, h _ (by positivity), Real.mul_rpow (by norm_num) hv.le]; ring
  have k := iv_prehod (0.0050 / 16) (by norm_num) (iv_mul pot4 (iv_c (15675 / 26.1)) (by norm_num) (by norm_num))
    (iv_c (15675 / 29.0)) (by norm_num) (by norm_num)
  rw [e, h₀]
  refine ⟨by norm_num [prehod, abs_le], iv_abs k (by norm_num [prehod]) (by norm_num [prehod]), k.2.trans_lt (by norm_num [prehod])⟩

example := hitrejse_mesalo (fun v => 15675 / 26.1 * v ^ (0.8 : ℝ)) (15675 / 26.1) 1 one_pos (fun _ _ => rfl) (by norm_num)

/-- Reaktor z zrakom v plašču (α₂ = 40 kot v prejšnjem premisleku, sorazmerna z v^0,8; vrednosti na 0,05).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#plasc-z-zrakom
besedilo: »isti ukrep zdaj spremeni $U$ le s $37{,}1$ na $38{,}7\,\mathrm{W/(m^2\,K)}$, štirikrat hitrejši zrak pa bi jo sam dvignil na $97{,}8\,\mathrm{W/(m^2\,K)}$.« -/
theorem plasc_z_zrakom (α β : ℝ → ℝ) (c c' v₀ w₀ : ℝ) (hv : 0 < v₀) (hw : 0 < w₀) (h : ∀ v, 0 < v → α v = c * v ^ (0.8 : ℝ))
    (h' : ∀ v, 0 < v → β v = c' * v ^ (0.8 : ℝ)) (h₀ : α v₀ = 15675 / 26.1) (h₁ : β w₀ = 40) :
    |prehod (α v₀) (0.0050 / 16) (β w₀) - 37.1| ≤ 0.05 ∧ |prehod (α (4 * v₀)) (0.0050 / 16) (β w₀) - 38.7| ≤ 0.05 ∧
    |prehod (α v₀) (0.0050 / 16) (β (4 * w₀)) - 97.8| ≤ 0.05 := by
  have e : α (4 * v₀) = 4 ^ (0.8 : ℝ) * (15675 / 26.1) := by
    rw [← h₀, h _ hv, h _ (by positivity), Real.mul_rpow (by norm_num) hv.le]; ring
  have e' : β (4 * w₀) = 4 ^ (0.8 : ℝ) * 40 := by
    rw [← h₁, h' _ hw, h' _ (by positivity), Real.mul_rpow (by norm_num) hw.le]; ring
  rw [e, e', h₀, h₁]
  refine ⟨by norm_num [prehod, abs_le],
    iv_abs (iv_prehod (0.0050 / 16) (by norm_num) (iv_mul pot4 (iv_c (15675 / 26.1)) (by norm_num) (by norm_num)) (iv_c 40)
      (by norm_num) (by norm_num)) (by norm_num [prehod]) (by norm_num [prehod]),
    iv_abs (iv_prehod (0.0050 / 16) (by norm_num) (iv_c (15675 / 26.1)) (iv_mul pot4 (iv_c 40) (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)) (by norm_num [prehod]) (by norm_num [prehod])⟩

example := plasc_z_zrakom (fun v => 15675 / 26.1 * v ^ (0.8 : ℝ)) (fun v => 40 * v ^ (0.8 : ℝ)) (15675 / 26.1) 40 1 1 one_pos one_pos
  (fun _ _ => rfl) (fun _ _ => rfl) (by norm_num) (by norm_num)

/-! ## Brezdimenzijska števila -/

/-- Število poskusov, če vsako od šestih količin oziroma dveh števil preskusimo pri desetih vrednostih.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#milijon-meritev
besedilo: »Pri desetih vrednostih vsakega števila se milijon meritev skrči na sto« -/
theorem milijon_meritev : Fintype.card (Fin 6 → Fin 10) = 1000000 ∧ Fintype.card (Fin 2 → Fin 10) = 100 := by simp

/-- Buckinghamov izrek Π (pozitivne količine q₁ … q_n). D je matrika dimenzij: stolpec i so eksponenti osnovnih dimenzij količine i; k
dimenzij je neodvisnih, ko so vrstice linearno neodvisne. Zveza S med količinami je neodvisna od enot, ko se ne spremeni pri množenju q_i s
∏ s_j^(D j i). Tedaj obstaja n − k neodvisnih brezdimenzijskih zmnožkov potenc Π_a (eksponenti B a), s katerimi se zveza izrazi.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#buckingham
besedilo: »Če je zveza med $n$ količinami neodvisna od izbire enot in v njih nastopa $k$ neodvisnih osnovnih dimenzij, jo lahko zapišemo kot zvezo med $n - k$ neodvisnimi brezdimenzijskimi števili.« -/
theorem buckingham {n k : ℕ} (D : Matrix (Fin k) (Fin n) ℝ) (hD : LinearIndependent ℝ D.row) (S : Set (Fin n → ℝ))
    (hS : ∀ q : Fin n → ℝ, (∀ i, 0 < q i) → ∀ s : Fin k → ℝ, (∀ j, 0 < s j) →
      (q ∈ S ↔ (fun i => q i * ∏ j, s j ^ D j i) ∈ S)) :
    ∃ B : Fin (n - k) → Fin n → ℝ, LinearIndependent ℝ B ∧ (∀ a j, ∑ i, D j i * B a i = 0) ∧
      ∃ S' : Set (Fin (n - k) → ℝ), ∀ q : Fin n → ℝ, (∀ i, 0 < q i) → (q ∈ S ↔ (fun a => ∏ i, q i ^ B a i) ∈ S') := by
  have rk : Module.finrank ℝ (LinearMap.range D.mulVecLin) = k := by
    have := LinearIndependent.rank_matrix hD
    simpa [Matrix.rank] using this
  have fk : Module.finrank ℝ (LinearMap.ker D.mulVecLin) = n - k := by
    have := LinearMap.finrank_range_add_finrank_ker D.mulVecLin
    rw [rk] at this
    simp at this
    omega
  let b := Module.finBasisOfFinrankEq ℝ (LinearMap.ker D.mulVecLin) fk
  have lb : ∀ (q : Fin n → ℝ), (∀ i, 0 < q i) → ∀ a, Real.log (∏ i, q i ^ (b a : Fin n → ℝ) i) =
      ∑ i, (b a : Fin n → ℝ) i * Real.log (q i) := by
    intro q hq a
    rw [Real.log_prod (fun i _ => (Real.rpow_pos_of_pos (hq i) _).ne')]
    exact Finset.sum_congr rfl fun i _ => Real.log_rpow (hq i) _
  refine ⟨fun a => (b a : Fin n → ℝ), ?_, ?_, {p | ∃ q ∈ S, (∀ i, 0 < q i) ∧ p = fun a => ∏ i, q i ^ (b a : Fin n → ℝ) i}, ?_⟩
  · exact b.linearIndependent.map' (LinearMap.ker D.mulVecLin).subtype (Submodule.ker_subtype _)
  · intro a j
    have := congrFun (LinearMap.mem_ker.1 (b a).2) j
    simpa [Matrix.mulVec, dotProduct] using this
  · intro q hq
    refine ⟨fun h => ⟨q, h, hq, rfl⟩, ?_⟩
    rintro ⟨p, hp, hp0, e⟩
    let w : Fin n → ℝ := fun i => Real.log (q i) - Real.log (p i)
    let φ : Module.Dual ℝ (Fin n → ℝ) := ∑ i, w i • LinearMap.proj i
    have φv : ∀ x, φ x = ∑ i, w i * x i := by intro x; simp [φ]
    have hφ : φ ∈ (LinearMap.ker D.mulVecLin).dualAnnihilator := by
      rw [Submodule.mem_dualAnnihilator]
      intro x hx
      have z : φ ∘ₗ (LinearMap.ker D.mulVecLin).subtype = 0 := by
        refine b.ext fun a => ?_
        have l := congrArg Real.log (congrFun e a)
        simp only at l
        rw [lb q hq a, lb p hp0 a] at l
        simp only [LinearMap.comp_apply, Submodule.subtype_apply, LinearMap.zero_apply, φv]
        rw [← sub_eq_zero, ← Finset.sum_sub_distrib] at l
        rw [← l]
        exact Finset.sum_congr rfl fun i _ => by simp only [w]; ring
      simpa using LinearMap.congr_fun z ⟨x, hx⟩
    rw [← LinearMap.range_dualMap_eq_dualAnnihilator_ker] at hφ
    obtain ⟨ψ, hψ⟩ := hφ
    have wi : ∀ i, w i = ∑ j, D j i * ψ (Pi.single j 1) := by
      intro i
      have a1 : φ (Pi.single i 1) = w i := by rw [φv]; simp [Pi.single_apply]
      have a2 : D.mulVecLin (Pi.single i 1) = ∑ j, D j i • (Pi.single j (1 : ℝ) : Fin k → ℝ) := by
        ext m; simp [Pi.single_apply]
      rw [← a1, ← hψ, LinearMap.dualMap_apply, a2, map_sum]
      simp
    have := (hS p hp0 (fun j => Real.exp (ψ (Pi.single j 1))) (fun j => Real.exp_pos _)).1 hp
    convert this using 1
    ext i
    have : ∏ j, Real.exp (ψ (Pi.single j 1)) ^ D j i = Real.exp (w i) := by
      rw [wi, Real.exp_sum]
      exact Finset.prod_congr rfl fun j _ => by rw [← Real.exp_mul, mul_comm]
    rw [this, Real.exp_sub, Real.exp_log (hq i), Real.exp_log (hp0 i), mul_div_cancel₀ _ (hp0 i).ne']

example := buckingham (n := 1) (k := 0) (fun j => j.elim0) (linearIndependent_empty_type) Set.univ (fun _ _ _ _ => by simp)

/-- Uporaba izreka, neposredno: α je funkcija šestih pozitivnih količin (v, L, ρ, η, λ, c_p), zveza ni odvisna od enot. Zamenjava enot
mase, dolžine, časa in temperature pomnoži količine s faktorji m, x, t, k po njihovih dimenzijah. Sledi Nu = f(Re, Pr).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#nu-re-pr
besedilo: »Zato je $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$.« -/
theorem nu_re_pr (F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ)
    (h : ∀ v L ρ η lam cp m x t k : ℝ, 0 < v → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp → 0 < m → 0 < x → 0 < t → 0 < k →
      F (v * (x / t)) (L * x) (ρ * (m / x ^ 3)) (η * (m / (x * t))) (lam * (m * x / (t ^ 3 * k))) (cp * (x ^ 2 / (t ^ 2 * k))) =
        F v L ρ η lam cp * (m / (t ^ 3 * k))) :
    ∃ f : ℝ → ℝ → ℝ, ∀ v L ρ η lam cp : ℝ, 0 < v → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp →
      Nu (F v L ρ η lam cp) L lam = f (Re ρ v L η) (Pr η cp lam) := by
  refine ⟨fun r p => F r 1 1 1 1 p, fun v L ρ η lam cp hv hL hρ hη hl hc => ?_⟩
  have e := h v L ρ η lam cp (1 / (ρ * L ^ 3)) (1 / L) (η / (ρ * L ^ 2)) (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ)
    hv hL hρ hη hl hc (by positivity) (by positivity) (by positivity) (by positivity)
  have e1 : v * (1 / L / (η / (ρ * L ^ 2))) = Re ρ v L η := by unfold Re; field_simp
  have e2 : L * (1 / L) = 1 := by field_simp
  have e3 : ρ * (1 / (ρ * L ^ 3) / (1 / L) ^ 3) = 1 := by field_simp
  have e4 : η * (1 / (ρ * L ^ 3) / (1 / L * (η / (ρ * L ^ 2)))) = 1 := by field_simp
  have e5 : lam * (1 / (ρ * L ^ 3) * (1 / L) / ((η / (ρ * L ^ 2)) ^ 3 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ))) = 1 := by field_simp
  have e6 : cp * ((1 / L) ^ 2 / ((η / (ρ * L ^ 2)) ^ 2 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ))) = Pr η cp lam := by unfold Pr; field_simp
  have e7 : 1 / (ρ * L ^ 3) / ((η / (ρ * L ^ 2)) ^ 3 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ)) = L / lam := by field_simp
  rw [e1, e2, e3, e4, e5, e6, e7] at e
  simp only [e, Nu]; ring

example := nu_re_pr (fun _ L _ _ lam _ => lam / L) (fun v L ρ η lam cp m x t k _ _ _ _ _ _ _ _ _ _ => by field_simp)

/-- Naravna konvekcija: namesto hitrosti nastopa pospešek vzgona b = gβΔT (dimenzija dolžina/čas²); enako sledi Nu = f(Gr, Pr).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#nu-gr-pr
besedilo: »Prisilna konvekcija: $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$, naravna: $\mathrm{Nu} = f(\mathrm{Gr}, \mathrm{Pr})$.« -/
theorem nu_gr_pr (F G : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ)
    (h' : ∀ v L ρ η lam cp m x t k : ℝ, 0 < v → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp → 0 < m → 0 < x → 0 < t → 0 < k →
      G (v * (x / t)) (L * x) (ρ * (m / x ^ 3)) (η * (m / (x * t))) (lam * (m * x / (t ^ 3 * k))) (cp * (x ^ 2 / (t ^ 2 * k))) =
        G v L ρ η lam cp * (m / (t ^ 3 * k)))
    (h : ∀ b L ρ η lam cp m x t k : ℝ, 0 < b → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp → 0 < m → 0 < x → 0 < t → 0 < k →
      F (b * (x / t ^ 2)) (L * x) (ρ * (m / x ^ 3)) (η * (m / (x * t))) (lam * (m * x / (t ^ 3 * k))) (cp * (x ^ 2 / (t ^ 2 * k))) =
        F b L ρ η lam cp * (m / (t ^ 3 * k))) :
    (∃ f : ℝ → ℝ → ℝ, ∀ v L ρ η lam cp : ℝ, 0 < v → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp →
      Nu (G v L ρ η lam cp) L lam = f (Re ρ v L η) (Pr η cp lam)) ∧
    ∃ f : ℝ → ℝ → ℝ, ∀ g β dT L ρ η lam cp : ℝ, 0 < g → 0 < β → 0 < dT → 0 < L → 0 < ρ → 0 < η → 0 < lam → 0 < cp →
      Nu (F (g * β * dT) L ρ η lam cp) L lam = f (Gr g β dT L (η / ρ)) (Pr η cp lam) := by
  refine ⟨nu_re_pr G h', fun r p => F r 1 1 1 1 p, fun g β dT L ρ η lam cp hg hβ hdT hL hρ hη hl hc => ?_⟩
  have e := h (g * β * dT) L ρ η lam cp (1 / (ρ * L ^ 3)) (1 / L) (η / (ρ * L ^ 2)) (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ)
    (by positivity) hL hρ hη hl hc (by positivity) (by positivity) (by positivity) (by positivity)
  have e1 : g * β * dT * (1 / L / (η / (ρ * L ^ 2)) ^ 2) = Gr g β dT L (η / ρ) := by unfold Gr; field_simp
  have e2 : L * (1 / L) = 1 := by field_simp
  have e3 : ρ * (1 / (ρ * L ^ 3) / (1 / L) ^ 3) = 1 := by field_simp
  have e4 : η * (1 / (ρ * L ^ 3) / (1 / L * (η / (ρ * L ^ 2)))) = 1 := by field_simp
  have e5 : lam * (1 / (ρ * L ^ 3) * (1 / L) / ((η / (ρ * L ^ 2)) ^ 3 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ))) = 1 := by field_simp
  have e6 : cp * ((1 / L) ^ 2 / ((η / (ρ * L ^ 2)) ^ 2 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ))) = Pr η cp lam := by unfold Pr; field_simp
  have e7 : 1 / (ρ * L ^ 3) / ((η / (ρ * L ^ 2)) ^ 3 * (lam * ρ * L ^ 2 * (1 / η ^ 3) * ρ)) = L / lam := by field_simp
  rw [e1, e2, e3, e4, e5, e6, e7] at e
  simp only [e, Nu]; ring

example := nu_gr_pr (fun _ L _ _ lam _ => lam / L) (fun _ L _ _ lam _ => lam / L)
  (fun v L ρ η lam cp m x t k _ _ _ _ _ _ _ _ _ _ => by field_simp) (fun v L ρ η lam cp m x t k _ _ _ _ _ _ _ _ _ _ => by field_simp)

/-- Neodvisnost: pri danih L, ρ, η, λ z izbiro α, v in c_p dosežemo vsako trojico pozitivnih vrednosti Nu, Re, Pr; sprememba α ne spremeni
Re in Pr, sprememba v ne Nu in Pr, sprememba c_p ne Nu in Re (v njih ne nastopajo).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#neodvisna
besedilo: »Neodvisna so, ker $\alpha$ nastopa le v prvem, $v$ le v drugem in $c_p$ le v tretjem.« -/
theorem neodvisna (L ρ η lam a b c : ℝ) (hL : 0 < L) (hρ : 0 < ρ) (hη : 0 < η) (hl : 0 < lam) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    ∃! p : ℝ × ℝ × ℝ, Nu p.1 L lam = a ∧ Re ρ p.2.1 L η = b ∧ Pr η p.2.2 lam = c := by
  refine ⟨(a * lam / L, b * η / (ρ * L), c * lam / η), ⟨?_, ?_, ?_⟩, ?_⟩
  · unfold Nu; field_simp
  · unfold Re; field_simp
  · unfold Pr; field_simp
  · rintro ⟨x, y, z⟩ ⟨h1, h2, h3⟩
    simp only [Nu, Re, Pr] at h1 h2 h3
    subst h1 h2 h3
    ext <;> simp <;> field_simp

example := neodvisna 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos one_pos

/-- Nusseltovo število primerja velikost telesa z debelino filma δ = λ/α.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#nusselt-pomen
besedilo: »| Nusseltovo $\mathrm{Nu}$ | velikost telesa z debelino filma, $L/\delta$ |« -/
theorem nusselt_pomen (α L lam δ : ℝ) (hl : 0 < lam) (hδ : 0 < δ) (h : α = lam / δ) : Nu α L lam = L / δ := by
  rw [Nu, h]; field_simp

example := nusselt_pomen 1 1 1 1 one_pos one_pos (by norm_num)

/-- Koeficient raztezanja β = (1/V)(dV/dT) pri stalnem tlaku za idealni plin pV = nRT.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#raztezanje-plina
besedilo: »(za idealni plin $\beta = 1/T$, $T$ v kelvinih)« -/
theorem raztezanje_plina (V : ℝ → ℝ) (n R p T β : ℝ) (hn : 0 < n) (hR : 0 < R) (hp : 0 < p) (hT : 0 < T)
    (hV : ∀ x, p * V x = n * R * x) (hβ : β = 1 / V T * deriv V T) : β = 1 / T := by
  have e : V = fun x => n * R / p * x := by
    funext x; have := hV x; field_simp; linarith
  have d : deriv V T = n * R / p := by
    rw [e]; simpa using ((hasDerivAt_id T).const_mul (n * R / p)).deriv
  rw [hβ, d, e]; field_simp

example := raztezanje_plina (fun x => x) 1 1 1 1 1 one_pos one_pos one_pos one_pos (fun _ => by ring) (by simp)

/-- Iz Dittus–Boelterjeve korelacije (predpostavka) pri stalni snovi in cevi je α = c·v^0,8.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#potenca-hitrosti
besedilo: »Turbulentno v cevi je $\alpha \propto v^{0{,}8}$.« -/
theorem potenca_hitrosti (α : ℝ → ℝ) (ρ L η lam P n : ℝ) (hρ : 0 < ρ) (hL : 0 < L) (hη : 0 < η) (hl : 0 < lam) (hP : 0 < P)
    (h : ∀ v, 0 < v → Nu (α v) L lam = 0.023 * Re ρ v L η ^ (0.8 : ℝ) * P ^ n) :
    ∃ c > 0, ∀ v, 0 < v → α v = c * v ^ (0.8 : ℝ) := by
  refine ⟨lam / L * 0.023 * (ρ * L / η) ^ (0.8 : ℝ) * P ^ n, by positivity, fun v hv => ?_⟩
  have e := h v hv
  rw [show Re ρ v L η = ρ * L / η * v by unfold Re; ring, Real.mul_rpow (by positivity) hv.le, Nu, div_eq_iff hl.ne'] at e
  rw [mul_comm, ← div_eq_iff hL.ne'] at e
  rw [← e]
  field_simp

example := potenca_hitrosti (fun v => 0.023 * v ^ (0.8 : ℝ)) 1 1 1 1 1 0 one_pos one_pos one_pos one_pos one_pos
  (fun v _ => by simp [Nu, Re])

end Evklid.Lekcije.UNI_ULFKKT_KI2.KonvekcijaInPrestopToplote
