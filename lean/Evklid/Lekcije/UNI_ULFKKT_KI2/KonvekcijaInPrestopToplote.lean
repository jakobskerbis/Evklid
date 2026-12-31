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
    refine this.congr_deriv ?_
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
  have e : P = 230400 := by norm_num at h; linarith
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

/-- Izpeljava: Fourierov zakon v tekočini pri y = 0 in enačba prestopa opisujeta isti tok. Tekočina je le pri y ≥ 0, zato je (dT/dy) pri y = 0 desni odvod T'.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#prestopnost-strmina
besedilo: »$$\alpha = \frac{-\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}}{T_\mathrm{s} - T_\infty}.$$« -/
theorem prestopnost_strmina (T : ℝ → ℝ) (T' q α lam Ts Tn : ℝ) (hT : HasDerivWithinAt T T' (Set.Ici 0) 0) (hs : T 0 = Ts) (hne : Ts ≠ Tn) (hF : q = -(lam * T'))
    (hP : q = α * (Ts - Tn)) : α = -lam * derivWithin T (Set.Ici 0) 0 / (T 0 - Tn) ∧ α = -lam * T' / (Ts - Tn) := by
  have : Ts - Tn ≠ 0 := sub_ne_zero.2 hne
  have e : α = -lam * T' / (Ts - Tn) := by rw [eq_div_iff this]; linarith
  exact ⟨by rw [hs, hT.derivWithin (uniqueDiffOn_Ici 0 0 Set.self_mem_Ici)]; exact e, e⟩

example := prestopnost_strmina (fun y => 1 - y) (-1) 1 1 1 1 0 (((hasDerivAt_id' 0).const_sub 1).hasDerivWithinAt) (by norm_num) one_ne_zero (by norm_num) (by norm_num)

/-- Nadomestni film: strmina ob steni (desni odvod T') (T_s − T_∞)/δ (padec, torej z minusom) da α = λ/δ; mirujoča plast debeline δ z istima
temperaturama prevaja enak tok in ima enak upor 1/α.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#nadomestni-film
besedilo: »Če strmino ob steni zapišemo kot $(T_\mathrm{s} - T_\infty)/\delta$, sledi $\alpha = \lambda/\delta$. Dolžina $\delta$ je debelina **nadomestnega filma**: mirujoče plasti, ki bi dala enak upor.« -/
theorem nadomestni_film (T : ℝ → ℝ) (T' q α lam δ Ts Tn : ℝ) (hT : HasDerivWithinAt T T' (Set.Ici 0) 0) (hl : 0 < lam) (hδ : 0 < δ) (hne : Ts ≠ Tn) (hs : T 0 = Ts)
    (hF : q = -(lam * T')) (hP : q = α * (Ts - Tn)) (hd : T' = -((Ts - Tn) / δ)) :
    α = lam / δ ∧ 1 / α = δ / lam ∧ ∀ (F F' : ℝ → ℝ) (q' : ℝ), (∀ x ∈ Set.Icc 0 δ, HasDerivAt F (F' x) x) →
      (∀ x ∈ Set.Icc 0 δ, q' = -(lam * F' x)) → F 0 = Ts → F δ = Tn → q' = q := by
  have n : Ts - Tn ≠ 0 := sub_ne_zero.2 hne
  have e : α = lam / δ := by
    rw [(prestopnost_strmina T T' q α lam Ts Tn hT hs hne hF hP).2, hd]; field_simp
  refine ⟨e, by rw [e, one_div_div], fun F F' q' hT hF' h0 h1 => ?_⟩
  have p := padec_stene F F' q' δ lam hδ.le hl hT hF'
  rw [h0, h1] at p
  rw [hP, e, p]; field_simp

example := nadomestni_film (fun y => 1 - y) (-1) 1 1 1 1 1 0 (((hasDerivAt_id' 0).const_sub 1).hasDerivWithinAt) one_pos one_pos one_ne_zero (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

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
    refine this.congr_deriv ?_
    rw [hF r hr]; field_simp; ring
  have L : Real.log (d₂ / d₁) = Real.log (d₂ / 2) - Real.log (d₁ / 2) := by
    rw [← Real.log_div (by positivity) (by positivity)]; congr 1; field_simp
  have b : T (d₁ / 2) - T (d₂ / 2) = P * (Real.log (d₂ / d₁) / (2 * Real.pi * lam * l)) := by
    rw [L]; linear_combination -h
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
  have u : Tendsto (fun a : ℝ => 1 / (1 / a + 0 + 1 / α₂)) atTop (𝓝 (1 / (0 + 0 + 1 / α₂))) :=
    tendsto_const_nhds.div t (by simpa using h₂.ne')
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
    exact congrFun (LinearMap.mem_ker.1 (b a).2) j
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
    rw [e]; simp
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
  rw [← eq_div_iff hL.ne'] at e
  rw [e]; ring

example := potenca_hitrosti (fun v => 0.023 * v ^ (0.8 : ℝ)) 1 1 1 1 1 0 one_pos one_pos one_pos one_pos one_pos
  (fun v _ => by simp [Nu, Re])

/-- Desna stran Dittus–Boelterjeve korelacije. -/
noncomputable def DB (R P n : ℝ) : ℝ := 0.023 * R ^ (0.8 : ℝ) * P ^ n
/-- Upor prestopa na valjasti površini premera d in dolžine l. -/
noncomputable def Rp (α d l : ℝ) : ℝ := 1 / (α * (Real.pi * d * l))
/-- Upor valjaste stene (izpeljan v `upori_cevi`). -/
noncomputable def Rc (d₁ d₂ lam l : ℝ) : ℝ := Real.log (d₂ / d₁) / (2 * Real.pi * lam * l)

/-- Matrika dimenzij (vrstice masa, dolžina, čas, temperatura; stolpci v, L, ρ, η, λ, c_p, α): štiri vrstice so neodvisne in že L, ρ, η, λ
vsebujejo vse štiri dimenzije na neodvisne načine, zato Buckinghamov izrek da 7 − 4 = 3 neodvisna brezdimenzijska števila.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#dimenzije-kolicin
besedilo: »**Uporaba.** Količin je $n = 7$ (šest naštetih in $\alpha$), dimenzije so $k = 4$: masa, dolžina, čas, temperatura. Ostanejo tri števila:« -/
theorem dimenzije_kolicin (S : Set (Fin 7 → ℝ)) (D : Matrix (Fin 4) (Fin 7) ℝ)
    (hD : D = !![0, 0, 1, 1, 1, 0, 1; 1, 1, -3, -1, 1, 2, 0; -1, 0, 0, -1, -3, -2, -3; 0, 0, 0, 0, -1, -1, -1])
    (hS : ∀ q : Fin 7 → ℝ, (∀ i, 0 < q i) → ∀ s : Fin 4 → ℝ, (∀ j, 0 < s j) →
      (q ∈ S ↔ (fun i => q i * ∏ j, s j ^ D j i) ∈ S)) :
    LinearIndependent ℝ D.row ∧ LinearIndependent ℝ (fun i : Fin 4 => D.col (![1, 2, 3, 4] i)) ∧
      ∃ B : Fin 3 → Fin 7 → ℝ, LinearIndependent ℝ B ∧ (∀ a j, ∑ i, D j i * B a i = 0) ∧
        ∃ S' : Set (Fin 3 → ℝ), ∀ q : Fin 7 → ℝ, (∀ i, 0 < q i) → (q ∈ S ↔ (fun a => ∏ i, q i ^ B a i) ∈ S') := by
  have h : LinearIndependent ℝ D.row := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    have e1 := congrFun hg 1
    have e2 := congrFun hg 2
    have e3 := congrFun hg 3
    have e4 := congrFun hg 4
    simp [hD, Fin.sum_univ_four] at e1 e2 e3 e4
    intro i
    fin_cases i <;> simp <;> linarith
  refine ⟨h, ?_, buckingham D h S hS⟩
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have e1 := congrFun hg 0
  have e2 := congrFun hg 1
  have e3 := congrFun hg 2
  have e4 := congrFun hg 3
  simp [hD, Fin.sum_univ_four] at e1 e2 e3 e4
  intro i
  fin_cases i <;> simp <;> linarith

example := dimenzije_kolicin Set.univ _ rfl (fun _ _ _ _ => by simp)

/-! ## Rešeni primeri -/

/-- Primer 1: prestopnost med delovanjem ventilatorja in temperatura površine po okvari pri istem toku.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-1
besedilo: »Odgovor: prestopnost z ventilatorjem je $12{,}5\,\mathrm{W/(m^2\,K)}$; brez njega se površina segreje na $25\,^\circ\mathrm{C} + 75\,\mathrm{K} = 100\,^\circ\mathrm{C}$.« -/
theorem primer_1 (α₁ T₂ : ℝ) (h₁ : 45 = α₁ * 0.12 * (55 - 25)) (h₂ : 45 = 5.0 * 0.12 * (T₂ - 25)) :
    α₁ = 45 / (0.12 * 30) ∧ α₁ = 12.5 ∧ T₂ - 25 = 45 / (5.0 * 0.12) ∧ T₂ - 25 = 75 ∧ T₂ = 100 := by
  norm_num at h₁ h₂
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num <;> linarith

example := primer_1 12.5 100 (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot_mleko : 3892.92 ≤ (30750 : ℝ) ^ (0.8 : ℝ) ∧ (30750 : ℝ) ^ (0.8 : ℝ) ≤ 3892.93 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot_mleko_Pr : 2.15812 ≤ (0.0010 * 3900 / 0.57 : ℝ) ^ (0.4 : ℝ) ∧ (0.0010 * 3900 / 0.57 : ℝ) ^ (0.4 : ℝ) ≤ 2.15813 :=
  iv_pot 2 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2: iz korelacije (predpostavka) za segrevano mleko sledijo Re, Pr v območju veljavnosti, Nu (na 0,5), α (na 50) in δ = λ/α
(na 0,05·10⁻⁴ m).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-2
besedilo: »Film: $\delta = \lambda/\alpha = 0{,}57/4400\,\mathrm{m} \approx 1{,}3 \cdot 10^{-4}\,\mathrm{m}$.« -/
theorem primer_2 (R P α δ : ℝ) (hR : R = Re 1025 1.2 0.025 0.0010) (hP : P = Pr 0.0010 3900 0.57)
    (hN : Nu α 0.025 0.57 = DB R P 0.4) (hδ : δ = 0.57 / α) :
    R = 30750 ∧ 10 ^ 4 < R ∧ |P - 6.84| ≤ 0.005 ∧ 0.6 < P ∧ P < 160 ∧ |DB R P 0.4 - 193| ≤ 0.5 ∧ |α - 4400| ≤ 50 ∧
      |δ - 1.3e-4| ≤ 0.05e-4 := by
  have r : R = 30750 := by rw [hR]; norm_num [Re]
  have n : 193.23 ≤ DB R P 0.4 ∧ DB R P 0.4 ≤ 193.24 := by
    rw [r, hP]
    exact iv_w (iv_mul (iv_mul (iv_c 0.023) pot_mleko (by norm_num) (by norm_num)) pot_mleko_Pr (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)
  have a : α = DB R P 0.4 * (0.57 / 0.025) := by rw [← hN, Nu]; ring
  have k : 4405 ≤ α ∧ α ≤ 4406 := by
    rw [a]; exact iv_w (iv_mul n (iv_c _) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  refine ⟨r, by rw [r]; norm_num, by rw [hP]; norm_num [Pr, abs_le], by rw [hP]; norm_num [Pr], by rw [hP]; norm_num [Pr],
    iv_abs n (by norm_num) (by norm_num), iv_abs k (by norm_num) (by norm_num), ?_⟩
  rw [hδ]
  exact iv_abs (iv_div (iv_c 0.57) k (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

example := primer_2 _ _ (DB (Re 1025 1.2 0.025 0.0010) (Pr 0.0010 3900 0.57) 0.4 * 0.57 / 0.025) _ rfl rfl (by unfold Nu; field_simp) rfl

/-- pomozno -/
theorem pot_voda : 7289.69 ≤ (Re 983 0.80 0.040 4.67e-4) ^ (0.8 : ℝ) ∧ (Re 983 0.80 0.040 4.67e-4) ^ (0.8 : ℝ) ≤ 7289.70 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num [Re]) (by norm_num) (by norm_num [Re]) (by norm_num [Re])

/-- pomozno -/
theorem pot_voda_Pr : 1.38899 ≤ (2.99 : ℝ) ^ (0.3 : ℝ) ∧ (2.99 : ℝ) ^ (0.3 : ℝ) ≤ 1.38900 :=
  iv_pot 3 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot2 : 1.74110 ≤ (2 : ℝ) ^ (0.8 : ℝ) ∧ (2 : ℝ) ^ (0.8 : ℝ) ≤ 1.74111 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meje za Nu in α₁ v toplovodu.
pomozno -/
theorem iv_voda {α₁ : ℝ} (h : Nu α₁ 0.040 0.651 = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3) :
    (232.88 ≤ DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 ∧ DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 ≤ 232.89) ∧
      3790 ≤ α₁ ∧ α₁ ≤ 3790.4 := by
  have n : 232.88 ≤ DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 ∧ DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 ≤ 232.89 :=
    iv_w (iv_mul (iv_mul (iv_c 0.023) pot_voda (by norm_num) (by norm_num)) pot_voda_Pr (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)
  have a : α₁ = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * (0.651 / 0.040) := by rw [← h, Nu]; ring
  refine ⟨n, ?_⟩
  rw [a]
  exact iv_w (iv_mul n (iv_c _) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_Rp {α a b : ℝ} (d : ℝ) (hd : 0 < d) (ha : 0 < a) (h : a ≤ α ∧ α ≤ b) :
    1 / (b * (3.141593 * d * 1)) ≤ Rp α d 1 ∧ Rp α d 1 ≤ 1 / (a * (3.141592 * d * 1)) :=
  iv_div (iv_c 1) (iv_mul h (iv_mul (iv_mul iv_pi (iv_c d) (by norm_num) hd.le) (iv_c 1) (by positivity) zero_le_one) ha.le (by positivity))
    zero_le_one (by positivity)

/-- pomozno -/
theorem iv_jeklo : 0.00064483 ≤ Rc 0.040 0.048 45 1 ∧ Rc 0.040 0.048 45 1 ≤ 0.00064484 := by
  have l : 0.1823215 ≤ Real.log (0.048 / 0.040) ∧ Real.log (0.048 / 0.040) ≤ 0.1823216 :=
    iv_ln (z := 1.2) 0 4 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  exact iv_w (iv_div l (iv_mul (iv_mul (iv_mul (iv_c 2) iv_pi (by norm_num) (by norm_num)) (iv_c 45) (by norm_num) (by norm_num)) (iv_c 1)
    (by norm_num) (by norm_num)) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_izolacija : 3.22658 ≤ Rc 0.048 0.108 0.040 1 ∧ Rc 0.048 0.108 0.040 1 ≤ 3.22660 := by
  have l : 0.8109301 ≤ Real.log (0.108 / 0.048) ∧ Real.log (0.108 / 0.048) ≤ 0.8109303 :=
    iv_ln (z := 1.125) 1 4 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  exact iv_w (iv_div l (iv_mul (iv_mul (iv_mul (iv_c 2) iv_pi (by norm_num) (by norm_num)) (iv_c 0.040) (by norm_num) (by norm_num)) (iv_c 1)
    (by norm_num) (by norm_num)) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Primer 3 a: Re (na 5), Nu (na 0,5) in prestopnost (na 5) na strani vode iz korelacije za ohlajanje (predpostavka).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-3a
besedilo: »$\alpha_1 = 233 \cdot 0{,}651/0{,}040\,\mathrm{W/(m^2\,K)} \approx 3790\,\mathrm{W/(m^2\,K)}$.« -/
theorem primer_3a (α₁ : ℝ) (h : Nu α₁ 0.040 0.651 = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3) :
    |Re 983 0.80 0.040 4.67e-4 - 67360| ≤ 5 ∧ |DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 - 233| ≤ 0.5 ∧ |α₁ - 3790| ≤ 5 := by
  have k := iv_voda h
  exact ⟨by norm_num [Re, abs_le], iv_abs k.1 (by norm_num) (by norm_num), iv_abs k.2 (by norm_num) (by norm_num)⟩

example := primer_3a (DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * 0.651 / 0.040) (by unfold Nu; field_simp)

/-- Primer 3 b: upori na meter, izguba, prehodnost glede na zunanjo ploščino, temperatura površine in delež upora zraka (vse na
zadnje navedeno mesto; izguba je količnik iz `upori_cevi`).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-3b
besedilo: »Vsota je $0{,}4448\,\mathrm{K/W}$, zato $\Phi = 40/0{,}4448\,\mathrm{W} \approx 89{,}9\,\mathrm{W}$ na meter.« -/
theorem primer_3b (α₁ P U Ts : ℝ) (h : Nu α₁ 0.040 0.651 = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3)
    (hP : P = (60 - 20) / (Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rp 15 0.048 1)) (hU : P = U * (Real.pi * 0.048 * 1) * (60 - 20))
    (hs : P = 15 * (Real.pi * 0.048 * 1) * (Ts - 20)) :
    |Rp α₁ 0.040 1 - 0.00210| ≤ 0.000005 ∧ |Rc 0.040 0.048 45 1 - 0.00064| ≤ 0.000005 ∧ |Rp 15 0.048 1 - 0.4421| ≤ 0.00005 ∧
      |Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rp 15 0.048 1 - 0.4448| ≤ 0.00005 ∧ |P - 89.9| ≤ 0.05 ∧ |U - 14.9| ≤ 0.05 ∧ U < 15 ∧
      |Ts - 59.8| ≤ 0.05 ∧ |Rp 15 0.048 1 / (Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rp 15 0.048 1) - 0.99| ≤ 0.005 := by
  have k1 := iv_w (c := 0.0020994) (d := 0.0020997) (iv_Rp 0.040 (by norm_num) (by norm_num) (iv_voda h).2) (by norm_num) (by norm_num)
  have k2 := iv_w (c := 0.442096) (d := 0.442098) (iv_Rp 0.048 (by norm_num) (by norm_num) (iv_c 15)) (by norm_num) (by norm_num)
  have k3 := iv_w (c := 0.444840) (d := 0.444843) (iv_add (iv_add k1 iv_jeklo) k2) (by norm_num) (by norm_num)
  have p : 89.919 ≤ P ∧ P ≤ 89.921 := by
    rw [hP]; exact iv_w (iv_div (iv_c _) k3 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have π0 := Real.pi_pos
  have a := iv_mul (iv_mul iv_pi (iv_c 0.048) (by norm_num) (by norm_num)) (iv_c 1) (by norm_num) (by norm_num)
  have u : 14.907 ≤ U ∧ U ≤ 14.908 := by
    have : U = P / (Real.pi * 0.048 * 1 * (60 - 20)) := by rw [hU]; field_simp
    rw [this]
    exact iv_w (iv_div p (iv_mul a (iv_c _) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have t : 39.752 ≤ Ts - 20 ∧ Ts - 20 ≤ 39.755 := by
    have : Ts - 20 = P / (15 * (Real.pi * 0.048 * 1)) := by rw [hs]; field_simp
    rw [this]
    exact iv_w (iv_div p (iv_mul (iv_c 15) a (by norm_num) (by norm_num)) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  exact ⟨iv_abs k1 (by norm_num) (by norm_num), iv_abs iv_jeklo (by norm_num) (by norm_num), iv_abs k2 (by norm_num) (by norm_num),
    iv_abs k3 (by norm_num) (by norm_num), iv_abs p (by norm_num) (by norm_num), iv_abs u (by norm_num) (by norm_num), by linarith [u.2],
    abs_le.2 ⟨by linarith [t.1], by linarith [t.2]⟩, iv_abs (iv_div k2 k3 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := primer_3b (DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * 0.651 / 0.040) _ _ _ (by unfold Nu; field_simp) rfl
  ((div_eq_iff (by norm_num)).1 ((div_eq_iff (by have := Real.pi_pos; positivity)).1 rfl))
  (by rw [add_sub_cancel_left (20 : ℝ)]; exact (mul_div_cancel₀ _ (by have := Real.pi_pos; positivity)).symm)

/-- Primer 3 c: dvakratna hitrost (α' iz iste korelacije) poveča α₁ za 2^0,8, izguba naraste na 90,1 W; dvakratna zunanja prestopnost
prepolovi največji upor in da 178,7 W.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-3c
besedilo: »c) Dvakratna hitrost poveča $\alpha_1$ za $2^{0{,}8} \approx 1{,}74$. Upor vode pade na $0{,}00121\,\mathrm{K/W}$, izguba naraste le na $90{,}1\,\mathrm{W}$. Dvakratna $\alpha_2$ prepolovi največji upor in da $178{,}7\,\mathrm{W}$.« -/
theorem primer_3c (α₁ α' : ℝ) (h : Nu α₁ 0.040 0.651 = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3)
    (h' : Nu α' 0.040 0.651 = DB (Re 983 (2 * 0.80) 0.040 4.67e-4) 2.99 0.3) :
    α' = 2 ^ (0.8 : ℝ) * α₁ ∧ |(2 : ℝ) ^ (0.8 : ℝ) - 1.74| ≤ 0.005 ∧ |Rp α' 0.040 1 - 0.00121| ≤ 0.000005 ∧
      |(60 - 20) / (Rp α' 0.040 1 + Rc 0.040 0.048 45 1 + Rp 15 0.048 1) - 90.1| ≤ 0.05 ∧
      Rp (2 * 15) 0.048 1 = Rp 15 0.048 1 / 2 ∧
      |(60 - 20) / (Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rp (2 * 15) 0.048 1) - 178.7| ≤ 0.05 := by
  have e : α' = 2 ^ (0.8 : ℝ) * α₁ := by
    have r : Re 983 (2 * 0.80) 0.040 4.67e-4 = 2 * Re 983 0.80 0.040 4.67e-4 := by unfold Re; ring
    have a : α₁ = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * (0.651 / 0.040) := by rw [← h, Nu]; ring
    have b : α' = DB (Re 983 (2 * 0.80) 0.040 4.67e-4) 2.99 0.3 * (0.651 / 0.040) := by rw [← h', Nu]; ring
    rw [a, b, r, DB, DB, Real.mul_rpow (by norm_num) (by norm_num [Re])]; ring
  have a' : 6598 ≤ α' ∧ α' ≤ 6600 := by
    rw [e]; exact iv_w (iv_mul pot2 (iv_voda h).2 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have k0 := iv_w (c := 0.0012056) (d := 0.0012061) (iv_Rp 0.040 (by norm_num) (by norm_num) a') (by norm_num) (by norm_num)
  have k1 := iv_w (c := 0.0020994) (d := 0.0020997) (iv_Rp 0.040 (by norm_num) (by norm_num) (iv_voda h).2) (by norm_num) (by norm_num)
  have k2 := iv_w (c := 0.442096) (d := 0.442098) (iv_Rp 0.048 (by norm_num) (by norm_num) (iv_c 15)) (by norm_num) (by norm_num)
  have k3 := iv_w (c := 0.221048) (d := 0.221049) (iv_Rp 0.048 (by norm_num) (by norm_num) (iv_c (2 * 15))) (by norm_num) (by norm_num)
  exact ⟨e, iv_abs pot2 (by norm_num) (by norm_num), iv_abs k0 (by norm_num) (by norm_num),
    iv_abs (iv_div (iv_c _) (iv_add (iv_add k0 iv_jeklo) k2) (by norm_num) (by norm_num)) (by norm_num) (by norm_num),
    by unfold Rp; field_simp,
    iv_abs (iv_div (iv_c _) (iv_add (iv_add k1 iv_jeklo) k3) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := primer_3c (DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * 0.651 / 0.040) (DB (Re 983 (2 * 0.80) 0.040 4.67e-4) 2.99 0.3 * 0.651 / 0.040)
  (by unfold Nu; field_simp) (by unfold Nu; field_simp)

/-- Primer 3 d: upori z izolacijo in izguba (na zadnje navedeno mesto); izguba je približno osmina prejšnje (na 0,005).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-3d
besedilo: »Skupaj s prvima uporoma $3{,}524\,\mathrm{K/W}$, zato $\Phi = 40/3{,}524\,\mathrm{W} \approx 11{,}4\,\mathrm{W}$ na meter.« -/
theorem primer_3d (α₁ P P' : ℝ) (h : Nu α₁ 0.040 0.651 = DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3)
    (hP : P = (60 - 20) / (Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rp 15 0.048 1))
    (hP' : P' = (60 - 20) / (Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rc 0.048 0.108 0.040 1 + Rp 10 0.108 1)) :
    (0.048 + 2 * 0.030 : ℝ) = 0.108 ∧ |Rc 0.048 0.108 0.040 1 - 3.227| ≤ 0.0005 ∧ |Rp 10 0.108 1 - 0.295| ≤ 0.0005 ∧
      |Rp α₁ 0.040 1 + Rc 0.040 0.048 45 1 + Rc 0.048 0.108 0.040 1 + Rp 10 0.108 1 - 3.524| ≤ 0.0005 ∧ |P' - 11.4| ≤ 0.05 ∧
      |P' / P - 1 / 8| ≤ 0.005 := by
  have k1 := iv_w (c := 0.0020994) (d := 0.0020997) (iv_Rp 0.040 (by norm_num) (by norm_num) (iv_voda h).2) (by norm_num) (by norm_num)
  have k2 := iv_w (c := 0.442096) (d := 0.442098) (iv_Rp 0.048 (by norm_num) (by norm_num) (iv_c 15)) (by norm_num) (by norm_num)
  have k3 := iv_w (c := 0.294731) (d := 0.294732) (iv_Rp 0.108 (by norm_num) (by norm_num) (iv_c 10)) (by norm_num) (by norm_num)
  have k4 := iv_add (iv_add (iv_add k1 iv_jeklo) iv_izolacija) k3
  have p := iv_div (iv_c (60 - 20)) (iv_add (iv_add k1 iv_jeklo) k2) (by norm_num) (by norm_num)
  have p' := iv_div (iv_c (60 - 20)) k4 (by norm_num) (by norm_num)
  rw [← hP] at p
  rw [← hP'] at p'
  exact ⟨by norm_num, iv_abs iv_izolacija (by norm_num) (by norm_num), iv_abs k3 (by norm_num) (by norm_num),
    iv_abs k4 (by norm_num) (by norm_num), iv_abs p' (by norm_num) (by norm_num),
    iv_abs (iv_div p' p (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := primer_3d (DB (Re 983 0.80 0.040 4.67e-4) 2.99 0.3 * 0.651 / 0.040) _ _ (by unfold Nu; field_simp) rfl rfl

/-- pomozno -/
theorem pot_deska : 182.574 ≤ (3.0 * 0.20 / 1.8e-5 : ℝ) ^ (1 / 2 : ℝ) ∧
    (3.0 * 0.20 / 1.8e-5 : ℝ) ^ (1 / 2 : ℝ) ≤ 182.575 :=
  iv_pot 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot_deska_Pr : 0.892112 ≤ (0.71 : ℝ) ^ (1 / 3 : ℝ) ∧ (0.71 : ℝ) ^ (1 / 3 : ℝ) ≤ 0.892113 :=
  iv_pot 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: Re (na 50, pod mejo laminarnega toka), Nu (na 0,5), α (na 0,05), q (na 1, ker lekcija sproti zaokrožuje) in masa vode na
kvadratni meter in uro (na 0,005) iz korelacije za laminarni tok ob plošči (predpostavka); vsa dovedena toplota izhlapeva vodo.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#primer-4
besedilo: »$\alpha = 108 \cdot 0{,}028/0{,}20 \approx 15{,}1\,\mathrm{W/(m^2\,K)}$, $q = 15{,}1 \cdot 25 \approx 378\,\mathrm{W/m^2}$, $j = 378 \cdot 3600/(2{,}42 \cdot 10^6) \approx 0{,}56\,\mathrm{kg}$ na kvadratni meter in uro.« -/
theorem primer_4 (R α q j : ℝ) (hR : R = 3.0 * 0.20 / 1.8e-5) (hN : Nu α 0.20 0.028 = 0.664 * R ^ (1 / 2 : ℝ) * 0.71 ^ (1 / 3 : ℝ))
    (hq : q = α * (60 - 35)) (hj : q * 3600 = 2.42e6 * j) :
    |R - 33300| ≤ 50 ∧ R < 5e5 ∧ |Nu α 0.20 0.028 - 108| ≤ 0.5 ∧ |α - 15.1| ≤ 0.05 ∧ |q - 378| ≤ 1 ∧ |j - 0.56| ≤ 0.005 := by
  have n : 108.14 ≤ Nu α 0.20 0.028 ∧ Nu α 0.20 0.028 ≤ 108.16 := by
    have p := pot_deska
    rw [← hR] at p
    rw [hN]
    exact iv_w (iv_mul (iv_mul (iv_c 0.664) p (by norm_num) (by norm_num)) pot_deska_Pr (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have e : Nu α 0.20 0.028 * 0.14 = α := by rw [Nu]; ring
  have q1 : q = 25 * α := by rw [hq]; ring
  subst hR
  refine ⟨by norm_num [abs_le], by norm_num, iv_abs n (by norm_num) (by norm_num), abs_le.2 ⟨?_, ?_⟩, abs_le.2 ⟨?_, ?_⟩, abs_le.2 ⟨?_, ?_⟩⟩ <;>
    linarith [n.1, n.2]

example := primer_4 _ (0.664 * (3.0 * 0.20 / 1.8e-5) ^ (1 / 2 : ℝ) * 0.71 ^ (1 / 3 : ℝ) * 0.028 / 0.20) _ _ rfl
  (by unfold Nu; field_simp) rfl (mul_div_cancel₀ _ (by norm_num)).symm

/-- Pri laminarnem toku ob plošči (korelacija kot predpostavka) je α sorazmerna z v^(1/2); dvakratna hitrost jo poveča √2 ≈ 1,41-krat,
torej ne podvoji.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#dvojna-hitrost-zraka
besedilo: »Dvakratna hitrost ga ne podvoji: pri laminarnem toku je $\alpha \propto v^{1/2}$, zato se poveča le za faktor $1{,}41$.« -/
theorem dvojna_hitrost_zraka (α : ℝ → ℝ) (L lam ν P : ℝ) (hL : 0 < L) (hl : 0 < lam) (hν : 0 < ν)
    (h : ∀ v, 0 < v → Nu (α v) L lam = 0.664 * (v * L / ν) ^ (1 / 2 : ℝ) * P ^ (1 / 3 : ℝ)) :
    (∃ c, ∀ v, 0 < v → α v = c * v ^ (1 / 2 : ℝ)) ∧ (∀ v, 0 < v → α (2 * v) = √2 * α v) ∧ |√2 - 1.41| ≤ 0.005 ∧ √2 < 2 := by
  have c : ∀ v, 0 < v → α v = 0.664 * (L / ν) ^ (1 / 2 : ℝ) * P ^ (1 / 3 : ℝ) * lam / L * v ^ (1 / 2 : ℝ) := by
    intro v hv
    have e := h v hv
    rw [show v * L / ν = L / ν * v by ring, Real.mul_rpow (by positivity) hv.le, Nu, div_eq_iff hl.ne', ← eq_div_iff hL.ne'] at e
    rw [e]; ring
  refine ⟨⟨_, c⟩, fun v hv => ?_, ?_, ?_⟩
  · rw [c v hv, c _ (by positivity), Real.mul_rpow (by norm_num) hv.le, Real.sqrt_eq_rpow]; ring
  · rw [abs_le]
    have a := Real.le_sqrt' (x := 1.41) (y := 2) (by norm_num)
    constructor
    · linarith [a.2 (by norm_num)]
    · linarith [(Real.sqrt_le_left (x := 2) (y := 1.415) (by norm_num)).2 (by norm_num)]
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

example := dvojna_hitrost_zraka (fun v => 0.664 * v ^ (1 / 2 : ℝ)) 1 1 1 1 one_pos one_pos one_pos (fun v _ => by simp [Nu])

/-- Jeklo (45) namesto vode (0,651) v Nu pri istem Nu in L: α je 69-krat prevelika, torej manj kot sedemdesetkrat.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#napaka-jeklo
besedilo: »Kdor v Primeru 3 vstavi jeklo, dobi skoraj sedemdesetkrat preveliko $\alpha$.« -/
theorem napaka_jeklo (α α' : ℝ) (hα : 0 < α) (h : Nu α 0.040 0.651 = Nu α' 0.040 45) : 69 < α' / α ∧ α' / α < 70 := by
  have e : α' = 45 / 0.651 * α := by
    unfold Nu at h; rw [div_eq_div_iff (by norm_num) (by norm_num)] at h; linarith
  rw [e, mul_div_cancel_right₀ _ hα.ne']; norm_num

example := napaka_jeklo 1 (45 / 0.651) one_pos (by unfold Nu; norm_num)

/-! ## Naloga 1: kondenzator (Wilsonov diagram) -/

/-- Naloga 1 a, korak 1: α = α₀v^0,8 in stalna upora pare (1/α_p) ter stene r dasta premico v spremenljivki v^(−0,8).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-1-premica
besedilo: »Zato je $1/U = R_0 + v^{-0{,}8}/\alpha_0$: premica z naklonom $1/\alpha_0$ in odsekom $R_0$.« -/
theorem naloga_1_premica (αp r α₀ R₀ v : ℝ) (hv : 0 < v) (hR : R₀ = 1 / αp + r) :
    1 / prehod αp r (α₀ * v ^ (0.8 : ℝ)) = R₀ + v ^ (-0.8 : ℝ) / α₀ := by
  rw [prehod, one_div_one_div, hR, Real.rpow_neg hv.le]; ring

example := naloga_1_premica 1 1 1 2 1 one_pos (by norm_num)

/-- pomozno -/
theorem pot_05 : 1.74110 ≤ (0.50 : ℝ) ^ (-0.8 : ℝ) ∧ (0.50 : ℝ) ^ (-0.8 : ℝ) ≤ 1.74111 := by
  have := pot2
  rwa [show (0.50 : ℝ) = 2⁻¹ by norm_num, Real.rpow_neg (by norm_num), Real.inv_rpow (by norm_num), inv_inv]

/-- pomozno -/
theorem pot_3 : 0.415242 ≤ (3.0 : ℝ) ^ (-0.8 : ℝ) ∧ (3.0 : ℝ) ^ (-0.8 : ℝ) ≤ 0.415245 := by
  have h : 2.40822 ≤ (3.0 : ℝ) ^ (0.8 : ℝ) ∧ (3.0 : ℝ) ^ (0.8 : ℝ) ≤ 2.40823 :=
    iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [Real.rpow_neg (by norm_num), ← one_div]
  exact iv_w (iv_div (iv_c 1) h (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot_20 : 0.574346 ≤ (2.0 : ℝ) ^ (-0.8 : ℝ) ∧ (2.0 : ℝ) ^ (-0.8 : ℝ) ≤ 0.5743496 := by
  rw [Real.rpow_neg (by norm_num), ← one_div, show (2.0 : ℝ) = 2 by norm_num]
  exact iv_w (iv_div (iv_c 1) pot2 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Meje za naklon b = 1/α₀ in odsek R₀ iz skrajnih meritev.
pomozno -/
theorem iv_wilson {U : ℝ → ℝ} {R₀ α₀ : ℝ} (h : ∀ v, 0 < v → 1 / U v = R₀ + v ^ (-0.8 : ℝ) / α₀) (h₁ : U 0.50 = 1672) (h₂ : U 3.0 = 3003) :
    (1.9993e-4 ≤ 1 / α₀ ∧ 1 / α₀ ≤ 1.9994e-4) ∧ 2.4996e-4 ≤ R₀ ∧ R₀ ≤ 2.4999e-4 := by
  have e₁ := h 0.50 (by norm_num)
  have e₂ := h 3.0 (by norm_num)
  rw [h₁] at e₁
  rw [h₂] at e₂
  have d := iv_sub pot_05 pot_3
  have b : 1 / α₀ = (1 / 1672 - 1 / 3003) / ((0.50 : ℝ) ^ (-0.8 : ℝ) - (3.0 : ℝ) ^ (-0.8 : ℝ)) := by
    rw [eq_div_iff (by have := d.1; norm_num at this; linarith), e₁, e₂]; ring
  have k : 1.9993e-4 ≤ 1 / α₀ ∧ 1 / α₀ ≤ 1.9994e-4 := by
    rw [b]; exact iv_w (iv_div (iv_c _) d (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  refine ⟨k, ?_⟩
  have : R₀ = 1 / 1672 - (0.50 : ℝ) ^ (-0.8 : ℝ) * (1 / α₀) := by rw [e₁]; ring
  rw [this]
  exact iv_w (iv_sub (iv_c _) (iv_mul pot_05 k (by norm_num) (by norm_num))) (by norm_num) (by norm_num)

/-- Naloga 1 a: iz meritev pri 0,50 in 3,0 m/s sledijo naklon, α₀ (na 50) in R₀; drugi dve meritvi se ujemata (na 1). Zadnji člen: obratni vrednosti iz koraka 3.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-1a
besedilo: »Odgovor: $R_0 \approx 2{,}5 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$, $\alpha_0 \approx 5{,}0\,\mathrm{kW/(m^2\,K)}$« -/
theorem naloga_1a (U : ℝ → ℝ) (R₀ α₀ : ℝ) (h : ∀ v, 0 < v → 1 / U v = R₀ + v ^ (-0.8 : ℝ) / α₀) (h₁ : U 0.50 = 1672) (h₂ : U 3.0 = 3003) :
    |(0.50 : ℝ) ^ (-0.8 : ℝ) - 1.7411| ≤ 0.00005 ∧ |(3.0 : ℝ) ^ (-0.8 : ℝ) - 0.4152| ≤ 0.00005 ∧ |(2.0 : ℝ) ^ (-0.8 : ℝ) - 0.5743| ≤ 0.00005 ∧
      |1 / α₀ - 2.00e-4| ≤ 0.005e-4 ∧ |α₀ - 5000| ≤ 50 ∧ |R₀ - 2.50e-4| ≤ 0.005e-4 ∧ |U 1.0 - 2222| ≤ 1 ∧ |U 2.0 - 2741| ≤ 1 ∧
      |(1 / 1672 : ℝ) - 5.981e-4| ≤ 0.0005e-4 ∧ |(1 / 3003 : ℝ) - 3.330e-4| ≤ 0.0005e-4 := by
  obtain ⟨b, r⟩ := iv_wilson h h₁ h₂
  have a : α₀ = 1 / (1 / α₀) := (one_div_one_div _).symm
  have u : ∀ v, U v = 1 / (1 / U v) := fun v => (one_div_one_div _).symm
  have o : (1.0 : ℝ) ^ (-0.8 : ℝ) = 1 := by rw [show (1.0 : ℝ) = 1 by norm_num, Real.one_rpow]
  refine ⟨iv_abs pot_05 (by norm_num) (by norm_num), iv_abs pot_3 (by norm_num) (by norm_num), iv_abs pot_20 (by norm_num) (by norm_num),
    iv_abs b (by norm_num) (by norm_num), ?_, iv_abs r (by norm_num) (by norm_num), ?_, ?_, by norm_num [abs_le], by norm_num [abs_le]⟩
  · rw [a]; exact iv_abs (iv_div (iv_c 1) b (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  · rw [u, h _ (by norm_num), o]
    exact iv_abs (iv_div (iv_c 1) (iv_add r b) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  · rw [u, h _ (by norm_num), div_eq_mul_one_div (_ ^ _)]
    exact iv_abs (iv_div (iv_c 1) (iv_add r (iv_mul pot_20 b (by norm_num) (by norm_num))) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Zveza 1/U = R₀ + v^(−0,8)/α₀ skozi obe skrajni meritvi obstaja, zato predpostavke izrekov niso protislovne.
pomozno -/
theorem wilson_obstaja : ∃ (U : ℝ → ℝ) (R₀ α₀ : ℝ), (∀ v, 0 < v → 1 / U v = R₀ + v ^ (-0.8 : ℝ) / α₀) ∧ U 0.50 = 1672 ∧ U 3.0 = 3003 := by
  have d := (iv_sub pot_05 pot_3).1
  have d0 : (0.50 : ℝ) ^ (-0.8 : ℝ) - (3.0 : ℝ) ^ (-0.8 : ℝ) ≠ 0 := by norm_num at d ⊢; linarith
  obtain ⟨b, hb⟩ : ∃ b : ℝ, b * ((0.50 : ℝ) ^ (-0.8 : ℝ) - (3.0 : ℝ) ^ (-0.8 : ℝ)) = 1 / 1672 - 1 / 3003 := ⟨_, div_mul_cancel₀ _ d0⟩
  refine ⟨fun v => 1 / (1 / 1672 - (0.50 : ℝ) ^ (-0.8 : ℝ) * b + v ^ (-0.8 : ℝ) * b), 1 / 1672 - (0.50 : ℝ) ^ (-0.8 : ℝ) * b, 1 / b,
    fun v _ => ?_, ?_, ?_⟩
  · simp only [one_div_one_div]; rw [div_div_eq_mul_div, div_one]
  · simp only []; rw [sub_add_cancel, one_div_one_div]
  · simp only []
    rw [show 1 / 1672 - (0.50 : ℝ) ^ (-0.8 : ℝ) * b + (3.0 : ℝ) ^ (-0.8 : ℝ) * b = 1 / 3003 by linear_combination -hb, one_div_one_div]

example : ∃ (U : ℝ → ℝ) (α₀ : ℝ), |U 1.0 - 2222| ≤ 1 ∧ |α₀ - 5000| ≤ 50 :=
  let ⟨U, R₀, α₀, h, h₁, h₂⟩ := wilson_obstaja
  have k := naloga_1a U R₀ α₀ h h₁ h₂
  ⟨U, α₀, k.2.2.2.2.2.2.1, k.2.2.2.2.1⟩

/-- pomozno -/
theorem pot_kond : 3855.69 ≤ (Re 992 1.0 0.020 6.53e-4) ^ (0.8 : ℝ) ∧ (Re 992 1.0 0.020 6.53e-4) ^ (0.8 : ℝ) ≤ 3855.70 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num [Re]) (by norm_num) (by norm_num [Re]) (by norm_num [Re])

/-- pomozno -/
theorem pot_kond_Pr : 1.79553 ≤ (4.32 : ℝ) ^ (0.4 : ℝ) ∧ (4.32 : ℝ) ^ (0.4 : ℝ) ≤ 1.79554 :=
  iv_pot 2 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1 b: Re (na 5), Nu (na 0,5) in α (na 5) iz korelacije za segrevanje; od α₀ iz meritev se razlikuje za manj kot odstotek.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-1b
besedilo: »$\alpha = 159 \cdot 0{,}631/0{,}020 \approx 5020\,\mathrm{W/(m^2\,K)}$. Razlika je pod odstotkom« -/
theorem naloga_1b (α : ℝ) (h : Nu α 0.020 0.631 = DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4) :
    |Re 992 1.0 0.020 6.53e-4 - 30380| ≤ 5 ∧ |DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 - 159| ≤ 0.5 ∧ |α - 5020| ≤ 5 ∧
      ∀ (U : ℝ → ℝ) (R₀ α₀ : ℝ), (∀ v, 0 < v → 1 / U v = R₀ + v ^ (-0.8 : ℝ) / α₀) → U 0.50 = 1672 → U 3.0 = 3003 →
        |α - α₀| / α₀ < 0.01 := by
  have n : 159.229 ≤ DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 ∧ DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 ≤ 159.231 :=
    iv_w (iv_mul (iv_mul (iv_c 0.023) pot_kond (by norm_num) (by norm_num)) pot_kond_Pr (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)
  have a : α = DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 * (0.631 / 0.020) := by rw [← h, Nu]; ring
  have k : 5023.6 ≤ α ∧ α ≤ 5023.8 := by
    rw [a]; exact iv_w (iv_mul n (iv_c _) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  refine ⟨by norm_num [Re, abs_le], iv_abs n (by norm_num) (by norm_num), iv_abs k (by norm_num) (by norm_num), fun U R₀ α₀ hU h₁ h₂ => ?_⟩
  have b : 5001 ≤ α₀ ∧ α₀ ≤ 5002 := by
    rw [← one_div_one_div α₀]
    exact iv_w (iv_div (iv_c 1) (iv_wilson hU h₁ h₂).1 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  rw [div_lt_iff₀ (by linarith [b.1]), abs_lt]
  constructor <;> linarith [b.1, b.2, k.1, k.2]

example : ∃ α₀ : ℝ, |DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 * 0.631 / 0.020 - α₀| / α₀ < 0.01 :=
  let ⟨U, R₀, α₀, h, h₁, h₂⟩ := wilson_obstaja
  ⟨α₀, (naloga_1b (DB (Re 992 1.0 0.020 6.53e-4) 4.32 0.4 * 0.631 / 0.020) (by unfold Nu; field_simp)).2.2.2 U R₀ α₀ h h₁ h₂⟩

/-- Naloga 1 c: ko v raste čez vse meje, gre v^(−0,8) proti 0 in U proti 1/R₀; meje U nikoli ne doseže. Za R₀ = 2,50·10⁻⁴ je meja 4000.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-1c
besedilo: »c) Ko $v$ raste, gre $v^{-0{,}8}$ proti $0$, zato gre $U$ proti $1/R_0 = 4000\,\mathrm{W/(m^2\,K)}$. Te meje ne preseže nobena črpalka.« -/
theorem naloga_1c (U : ℝ → ℝ) (R₀ α₀ : ℝ) (hR : 0 < R₀) (hα : 0 < α₀) (h : ∀ v, 0 < v → 1 / U v = R₀ + v ^ (-0.8 : ℝ) / α₀) :
    Tendsto (fun v : ℝ => v ^ (-0.8 : ℝ)) atTop (𝓝 0) ∧ Tendsto U atTop (𝓝 (1 / R₀)) ∧ (∀ v, 0 < v → U v < 1 / R₀) ∧
      (1 / 2.50e-4 : ℝ) = 4000 := by
  have t : Tendsto (fun v : ℝ => v ^ (-0.8 : ℝ)) atTop (𝓝 0) := tendsto_rpow_neg_atTop (by norm_num)
  have u : ∀ v, 0 < v → U v = 1 / (R₀ + v ^ (-0.8 : ℝ) / α₀) := fun v hv => by rw [← h v hv, one_div_one_div]
  refine ⟨t, ?_, fun v hv => ?_, by norm_num⟩
  · have a : Tendsto (fun v : ℝ => 1 / (R₀ + v ^ (-0.8 : ℝ) / α₀)) atTop (𝓝 (1 / (R₀ + 0 / α₀))) :=
      tendsto_const_nhds.div (tendsto_const_nhds.add (t.div_const α₀)) (by simpa using hR.ne')
    rw [zero_div, add_zero] at a
    exact a.congr' ((eventually_gt_atTop 0).mono fun v hv => (u v hv).symm)
  · rw [u v hv]
    have : 0 < v ^ (-0.8 : ℝ) / α₀ := div_pos (Real.rpow_pos_of_pos hv _) hα
    exact one_div_lt_one_div_of_lt hR (by linarith)

example := naloga_1c (fun v => 1 / (1 + v ^ (-0.8 : ℝ) / 1)) 1 1 one_pos one_pos (fun _ _ => one_div_one_div _)

/-- Naloga 1 d: dodaten zaporedni upor obloge R_f je razlika obratnih prehodnosti (na 0,005·10⁻⁴).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-1d
besedilo: »d) Obloga je dodaten zaporeden upor: $1/1600 - 1/2222 \approx 1{,}75 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.« -/
theorem naloga_1d (α₁ r α₂ Rf : ℝ) (h₁ : prehod α₁ r α₂ = 2222) (h₂ : prehod α₁ (r + Rf) α₂ = 1600) :
    Rf = 1 / 1600 - 1 / 2222 ∧ |Rf - 1.75e-4| ≤ 0.005e-4 := by
  have e : Rf = 1 / 1600 - 1 / 2222 := by
    rw [← h₁, ← h₂, prehod, prehod, one_div_one_div, one_div_one_div]; ring
  exact ⟨e, by rw [e]; norm_num [abs_le]⟩

example := naloga_1d 4444 0 4444 (1 / 1600 - 1 / 2222) (by norm_num [prehod]) (by norm_num [prehod])

/-! ## Naloga 2: model in mirujoča plast -/

/-- Naloga 2 a: ista tekočina, model 1 : 4, štirikratna hitrost in ista zveza Nu = f(Re, Pr): enaka sta Re in Nu, prestopnost je štirikrat
večja, torej ne enaka.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-2a
besedilo: »Prestopnost $\alpha = \mathrm{Nu}\,\lambda/L$ pa je na modelu **štirikrat večja**, ker je $L$ štirikrat manjši. Enaka so števila, ne prestopnosti.« -/
theorem naloga_2a (f : ℝ → ℝ → ℝ) (ρ η lam cp v L α α' : ℝ) (hL : 0 < L) (hl : 0 < lam) (hα : 0 < α)
    (h : Nu α L lam = f (Re ρ v L η) (Pr η cp lam)) (h' : Nu α' (L / 4) lam = f (Re ρ (4 * v) (L / 4) η) (Pr η cp lam)) :
    Re ρ (4 * v) (L / 4) η = Re ρ v L η ∧ Nu α' (L / 4) lam = Nu α L lam ∧ α' = 4 * α ∧ α' ≠ α := by
  have r : Re ρ (4 * v) (L / 4) η = Re ρ v L η := by unfold Re; ring
  have n : Nu α' (L / 4) lam = Nu α L lam := by rw [h, h', r]
  have e : α' = 4 * α := by
    unfold Nu at n
    rw [div_left_inj₀ hl.ne'] at n
    exact mul_right_cancel₀ hL.ne' (by linarith)
  exact ⟨r, n, e, by rw [e]; linarith⟩

example := naloga_2a (fun _ _ => 1) 1 1 1 1 1 1 1 4 one_pos one_pos one_pos (by norm_num [Nu]) (by norm_num [Nu])

/-- Naloga 2 b: čisti prevod skozi mirujočo plast debeline L (Fourierov zakon) in q = αΔT dasta α = λ/L in Nu = 1.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-2b
besedilo: »b) Drži. Skozi mirujočo plast gre čisti prevod: $q = \lambda\Delta T/L$. Iz $q = \alpha\Delta T$ sledi $\alpha = \lambda/L$ in $\mathrm{Nu} = 1$.« -/
theorem naloga_2b (T T' : ℝ → ℝ) (q α L lam : ℝ) (hL : 0 < L) (hl : 0 < lam) (hne : T 0 ≠ T L)
    (hT : ∀ x ∈ Set.Icc 0 L, HasDerivAt T (T' x) x) (hF : ∀ x ∈ Set.Icc 0 L, q = -(lam * T' x)) (hα : q = α * (T 0 - T L)) :
    q = lam * (T 0 - T L) / L ∧ α = lam / L ∧ Nu α L lam = 1 := by
  have p := padec_stene T T' q L lam hL.le hl hT hF
  have n : T 0 - T L ≠ 0 := sub_ne_zero.2 hne
  have e : q = lam * (T 0 - T L) / L := by rw [p]; field_simp
  have a : α = lam / L := by
    refine mul_right_cancel₀ n ?_
    rw [← hα, e]; ring
  exact ⟨e, a, by rw [a, Nu]; field_simp⟩

example := naloga_2b (fun x => 2 - x) (fun _ => -1) 1 1 1 1 one_pos one_pos (by norm_num)
  (fun x _ => by simpa using (hasDerivAt_id x).const_sub 2) (fun _ _ => by norm_num) (by norm_num)

/-! ## Naloga 3: naravna konvekcija -/

/-- pomozno -/
theorem pot_Ra1 : 145.147 ≤ (Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705) ^ (1 / 4 : ℝ) ∧
    (Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705) ^ (1 / 4 : ℝ) ≤ 145.148 :=
  iv_pot 1 4 (by norm_num) (by norm_num) (by norm_num [Ra, Gr]) (by norm_num) (by norm_num [Ra, Gr]) (by norm_num [Ra, Gr])

/-- pomozno -/
theorem pot_Ra2 : 2288.40 ≤ (Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705) ^ (1 / 3 : ℝ) ∧
    (Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705) ^ (1 / 3 : ℝ) ≤ 2288.41 :=
  iv_pot 1 3 (by norm_num) (by norm_num) (by norm_num [Ra, Gr]) (by norm_num) (by norm_num [Ra, Gr]) (by norm_num [Ra, Gr])

/-- Naloga 3 a: Gr, Ra (v območju potence 1/4), Nu, α in Φ iz korelacije (predpostavka) in enačbe prestopa. Φ je na 0,1 W, ker lekcija
računa z zaokroženo α.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-3a
besedilo: »$\Phi = 4{,}73 \cdot 0{,}50 \cdot 0{,}80 \cdot 50\,\mathrm{W} \approx 94{,}6\,\mathrm{W}$.« -/
theorem naloga_3a (α P : ℝ) (h : Nu α 0.50 0.0276 = 0.59 * (Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705) ^ (1 / 4 : ℝ))
    (hP : P = α * (0.50 * 0.80) * (70 - 20)) :
    ((70 + 20) / 2 : ℝ) = 45 ∧ |Gr 9.81 (1 / 318) 50 0.50 1.75e-5 - 6.30e8| ≤ 0.005e8 ∧ |Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705 - 4.44e8| ≤ 0.005e8 ∧
      10 ^ 4 < Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705 ∧ Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705 < 10 ^ 9 ∧
      |Nu α 0.50 0.0276 - 85.6| ≤ 0.05 ∧ |α - 4.73| ≤ 0.005 ∧ |P - 94.6| ≤ 0.1 := by
  have n : 85.636 ≤ Nu α 0.50 0.0276 ∧ Nu α 0.50 0.0276 ≤ 85.638 := by
    rw [h]; exact iv_w (iv_mul (iv_c 0.59) pot_Ra1 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have e : Nu α 0.50 0.0276 * 0.0552 = α := by rw [Nu]; ring
  have p : P = 20 * α := by rw [hP]; ring
  refine ⟨by norm_num, by norm_num [Gr, abs_le], by norm_num [Ra, Gr, abs_le], by norm_num [Ra, Gr], by norm_num [Ra, Gr],
    iv_abs n (by norm_num) (by norm_num), abs_le.2 ⟨?_, ?_⟩, abs_le.2 ⟨?_, ?_⟩⟩ <;> linarith [n.1, n.2]

example := naloga_3a (0.59 * (Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705) ^ (1 / 4 : ℝ) * 0.0276 / 0.50) _ (by unfold Nu; field_simp) rfl

/-- Naloga 3 b: trikratna višina poveča Ra 27-krat, tok je turbulenten; Nu (na 0,5) in α (na 0,005) iz korelacije s potenco 1/3.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-3b
besedilo: »$\mathrm{Nu} = 0{,}10 \cdot (1{,}20 \cdot 10^{10})^{1/3} \approx 229$ in $\alpha = 229 \cdot 0{,}0276/1{,}50 \approx 4{,}21\,\mathrm{W/(m^2\,K)}$.« -/
theorem naloga_3b (α : ℝ) (h : Nu α 1.50 0.0276 = 0.10 * (Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705) ^ (1 / 3 : ℝ)) :
    Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705 = 27 * Ra 9.81 (1 / 318) 50 0.50 1.75e-5 0.705 ∧
      |Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705 - 1.20e10| ≤ 0.005e10 ∧ 10 ^ 9 < Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705 ∧
      Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705 < 10 ^ 13 ∧ |Nu α 1.50 0.0276 - 229| ≤ 0.5 ∧ |α - 4.21| ≤ 0.005 := by
  have n : 228.84 ≤ Nu α 1.50 0.0276 ∧ Nu α 1.50 0.0276 ≤ 228.841 := by
    rw [h]; exact iv_w (iv_mul (iv_c 0.10) pot_Ra2 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  have e : Nu α 1.50 0.0276 * 0.0184 = α := by rw [Nu]; ring
  refine ⟨by norm_num [Ra, Gr], by norm_num [Ra, Gr, abs_le], by norm_num [Ra, Gr], by norm_num [Ra, Gr],
    iv_abs n (by norm_num) (by norm_num), abs_le.2 ⟨?_, ?_⟩⟩ <;> linarith [n.1, n.2]

example := naloga_3b (0.10 * (Ra 9.81 (1 / 318) 50 1.50 1.75e-5 0.705) ^ (1 / 3 : ℝ) * 0.0276 / 1.50) (by unfold Nu; field_simp)

/-- Naloga 3 c: iz Nu = 0,10·Ra^(1/3) (predpostavka) sledi α brez višine L; pri istih drugih podatkih imata zato steni katerih koli višin
enako prestopnost.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#naloga-3c
besedilo: »Tretji koren iz $L^3$ je $L$ in se krajša z imenovalcem, zato ostane $\alpha = 0{,}10\,\lambda\left(\dfrac{g\beta\Delta T\,\mathrm{Pr}}{\nu^2}\right)^{1/3}$, neodvisno od $L$.« -/
theorem naloga_3c (g β dT L ν P lam α : ℝ) (hg : 0 < g) (hβ : 0 < β) (hd : 0 < dT) (hL : 0 < L) (hν : 0 < ν) (hP : 0 < P) (hl : 0 < lam)
    (h : Nu α L lam = 0.10 * (Ra g β dT L ν P) ^ (1 / 3 : ℝ)) :
    α = lam / L * (0.10 * (g * β * dT * L ^ 3 * P / ν ^ 2) ^ (1 / 3 : ℝ)) ∧ (L ^ 3) ^ (1 / 3 : ℝ) = L ∧
      α = 0.10 * lam * (g * β * dT * P / ν ^ 2) ^ (1 / 3 : ℝ) := by
  have r : Ra g β dT L ν P = g * β * dT * L ^ 3 * P / ν ^ 2 := by unfold Ra Gr; ring
  have k : (L ^ 3) ^ (1 / 3 : ℝ) = L := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hL.le]; norm_num
  have a : α = lam / L * (0.10 * (g * β * dT * L ^ 3 * P / ν ^ 2) ^ (1 / 3 : ℝ)) := by
    rw [← r, ← h, Nu]; field_simp
  refine ⟨a, k, ?_⟩
  rw [a, show g * β * dT * L ^ 3 * P / ν ^ 2 = g * β * dT * P / ν ^ 2 * L ^ 3 by ring, Real.mul_rpow (by positivity) (by positivity), k]
  field_simp

example := naloga_3c 1 1 1 1 1 1 1 0.10 one_pos one_pos one_pos one_pos one_pos one_pos one_pos (by norm_num [Nu, Ra, Gr])

/-! ## Uporaba v stroki, tri tekočine in kviz -/

/-- Valjasta posoda premera d in višine h, obe meri desetkrat večji: prostornina je tisočkratna, celotna površina stokratna.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#povecanje-posode
besedilo: »Pri desetkrat večjem premeru posode se prostornina poveča za tisočkrat, površina za stokrat.« -/
theorem povecanje_posode (d h : ℝ) :
    Real.pi * (10 * d) ^ 2 / 4 * (10 * h) = 1000 * (Real.pi * d ^ 2 / 4 * h) ∧
      Real.pi * (10 * d) * (10 * h) + 2 * (Real.pi * (10 * d) ^ 2 / 4) = 100 * (Real.pi * d * h + 2 * (Real.pi * d ^ 2 / 4)) := by
  constructor <;> ring

/-- pomozno -/
theorem pot_zrak : 2264.93 ≤ (15625 : ℝ) ^ (0.8 : ℝ) ∧ (15625 : ℝ) ^ (0.8 : ℝ) ≤ 2264.94 :=
  iv_pot 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pot_zrak_Pr : 0.871973 ≤ (0.71 : ℝ) ^ (0.4 : ℝ) ∧ (0.71 : ℝ) ^ (0.4 : ℝ) ≤ 0.871974 :=
  iv_pot 2 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zrak v isti cevi: Re, Nu (na 0,05) in α (na 0,5) iz korelacije za segrevanje.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#zrak-v-cevi
besedilo: »$\mathrm{Nu} = 0{,}023 \cdot 15\,625^{0{,}8} \cdot 0{,}71^{0{,}4} \approx 45{,}4$ in $\alpha = 45{,}4 \cdot 0{,}026/0{,}025 \approx 47\,\mathrm{W/(m^2\,K)}$.« -/
theorem zrak_v_cevi (R α : ℝ) (hR : R = 10 * 0.025 / 1.6e-5) (h : Nu α 0.025 0.026 = DB R 0.71 0.4) :
    R = 15625 ∧ 10 ^ 4 < R ∧ |DB R 0.71 0.4 - 45.4| ≤ 0.05 ∧ |α - 47| ≤ 0.5 := by
  have r : R = 15625 := by rw [hR]; norm_num
  have n : 45.42 ≤ DB R 0.71 0.4 ∧ DB R 0.71 0.4 ≤ 45.43 := by
    rw [r]
    exact iv_w (iv_mul (iv_mul (iv_c 0.023) pot_zrak (by norm_num) (by norm_num)) pot_zrak_Pr (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)
  have e : DB R 0.71 0.4 * 1.04 = α := by rw [← h, Nu]; ring
  refine ⟨r, by rw [r]; norm_num, iv_abs n (by norm_num) (by norm_num), abs_le.2 ⟨?_, ?_⟩⟩ <;> linarith [n.1, n.2]

example := zrak_v_cevi _ (DB (10 * 0.025 / 1.6e-5) 0.71 0.4 * 0.026 / 0.025) rfl (by unfold Nu; field_simp)

/-- Olje v isti cevi: Re = 522 je pod 2300 (laminarno); iz Nu = 3,66 (razvit tok, predpostavka) sledi α (na 0,5).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#olje-v-cevi
besedilo: »Za razvit tok pri stalni temperaturi stene je $\mathrm{Nu} = 3{,}66$ in $\alpha = 3{,}66 \cdot 0{,}14/0{,}025 \approx 20\,\mathrm{W/(m^2\,K)}$.« -/
theorem olje_v_cevi (α : ℝ) (h : Nu α 0.025 0.14 = 3.66) :
    Re 870 1.2 0.025 0.050 = 522 ∧ Re 870 1.2 0.025 0.050 < 2300 ∧ |α - 20| ≤ 0.5 := by
  have e : Nu α 0.025 0.14 * 5.6 = α := by rw [Nu]; ring
  rw [h] at e
  exact ⟨by norm_num [Re], by norm_num [Re], by rw [← e]; norm_num [abs_le]⟩

example := olje_v_cevi (3.66 * 0.14 / 0.025) (by norm_num [Nu])

/-- Primerjava mleka in zraka v isti cevi (obe α iz korelacije): razmerje je med 90 in 100; zrak teče nekaj več kot osemkrat hitreje.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#mleko-in-zrak
besedilo: »Mleko ima skoraj stokrat večjo $\alpha$ kot zrak, čeprav teče osemkrat počasneje.« -/
theorem mleko_in_zrak (αm αz : ℝ) (hm : Nu αm 0.025 0.57 = DB (Re 1025 1.2 0.025 0.0010) (Pr 0.0010 3900 0.57) 0.4)
    (hz : Nu αz 0.025 0.026 = DB (10 * 0.025 / 1.6e-5) 0.71 0.4) : 90 < αm / αz ∧ αm / αz < 100 ∧ |(10 / 1.2 : ℝ) - 8| ≤ 0.5 := by
  have a := abs_le.1 (primer_2 _ _ αm _ rfl rfl hm rfl).2.2.2.2.2.2.1
  have b := abs_le.1 (zrak_v_cevi _ αz rfl hz).2.2.2
  have k := iv_div (x := αm) (y := αz) (a := 4350) (b := 4450) (c := 46.5) (d := 47.5) ⟨by linarith [a.1], by linarith [a.2]⟩
    ⟨by linarith [b.1], by linarith [b.2]⟩ (by norm_num) (by norm_num)
  exact ⟨lt_of_lt_of_le (by norm_num) k.1, lt_of_le_of_lt k.2 (by norm_num), by norm_num [abs_le]⟩

example := mleko_in_zrak (DB (Re 1025 1.2 0.025 0.0010) (Pr 0.0010 3900 0.57) 0.4 * 0.57 / 0.025)
  (DB (10 * 0.025 / 1.6e-5) 0.71 0.4 * 0.026 / 0.025) (by unfold Nu; field_simp) (by unfold Nu; field_simp)

/-- Kviz 1: med Nu, Re, Gr in Pr se ob spremembi velikosti, hitrosti, prestopnosti ali temperaturne razlike ne spremeni le Pr (v njem teh
količin ni); za vsako drugo število obstajata razmeri, pri katerih se vrednosti razlikujeta.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#kviz-vsiljivec
besedilo: »$\mathrm{Pr} = \eta c_p/\lambda$ je sestavljen iz samih snovnih lastnosti.« -/
theorem kviz_vsiljivec (ρ η lam cp g β α v L dT : ℝ) (hρ : 0 < ρ) (hη : 0 < η) (hl : 0 < lam) (hg : 0 < g) (hβ : 0 < β) (hα : 0 < α)
    (hv : 0 < v) (hL : 0 < L) (hd : 0 < dT) :
    Pr η cp lam = η * cp / lam ∧ Nu α (2 * L) lam ≠ Nu α L lam ∧ Re ρ (2 * v) L η ≠ Re ρ v L η ∧ Re ρ v (2 * L) η ≠ Re ρ v L η ∧
      Gr g β dT (2 * L) (η / ρ) ≠ Gr g β dT L (η / ρ) := by
  have a : 0 < Nu α L lam := by unfold Nu; positivity
  have b : 0 < Re ρ v L η := by unfold Re; positivity
  have c : 0 < Gr g β dT L (η / ρ) := by unfold Gr; positivity
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩
  · rw [show Nu α (2 * L) lam = 2 * Nu α L lam by unfold Nu; ring]; linarith
  · rw [show Re ρ (2 * v) L η = 2 * Re ρ v L η by unfold Re; ring]; linarith
  · rw [show Re ρ v (2 * L) η = 2 * Re ρ v L η by unfold Re; ring]; linarith
  · rw [show Gr g β dT (2 * L) (η / ρ) = 8 * Gr g β dT L (η / ρ) by unfold Gr; ring]; linarith

example := kviz_vsiljivec 1 1 1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos one_pos one_pos one_pos

/-- Kviz 2: isti q skozi oba filma; padca 10 K (levo, α₁ = 800) in 75 − 25 = 50 K (desno).
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#kviz-graf
besedilo: »Na desni je padec $75 - 25 = 50\,\mathrm{K}$, zato $\alpha_2 = 8000/50 = 160\,\mathrm{W/(m^2\,K)}$.« -/
theorem kviz_graf (q α₂ : ℝ) (h₁ : q = 800 * 10) (h₂ : q = α₂ * (75 - 25)) : q = 8000 ∧ (75 - 25 : ℝ) = 50 ∧ α₂ = 160 := by
  refine ⟨by linarith, by norm_num, by linarith⟩

example := kviz_graf 8000 160 (by norm_num) (by norm_num)

/-- Kviz 3: rebra s k-kratno ploščino na strani zraka zmanjšajo prav ta upor na k-ti del; ko je drugi upor R zanemarljiv, se tok poveča
k-krat (limita R → 0), sicer manj.
trditev: UNI-ULFKKT-KI2/konvekcija-in-prestop-toplote#kviz-rebra
besedilo: »Posledica: ukrep, ki zmanjša prav ta upor, skoraj sorazmerno poveča celotni tok.« -/
theorem kviz_rebra (α A k dT : ℝ) (hα : 0 < α) (hA : 0 < A) (hk : 1 < k) (hd : 0 < dT) :
    1 / (α * (k * A)) = 1 / (α * A) / k ∧
      Tendsto (fun R => dT / (R + 1 / (α * (k * A))) / (dT / (R + 1 / (α * A)))) (𝓝 0) (𝓝 k) ∧
      ∀ R, 0 < R → dT / (R + 1 / (α * A)) < dT / (R + 1 / (α * (k * A))) ∧ dT / (R + 1 / (α * (k * A))) < k * (dT / (R + 1 / (α * A))) := by
  have k0 : 0 < k := by linarith
  have e : 1 / (α * (k * A)) = 1 / (α * A) / k := by field_simp
  have s : 0 < 1 / (α * A) := by positivity
  rw [e]
  set r := 1 / (α * A)
  have rk : r / k < r := div_lt_self s hk
  refine ⟨rfl, ?_, fun R hR => ⟨div_lt_div_of_pos_left hd (by positivity) (by linarith), ?_⟩⟩
  · have c : ContinuousAt (fun R => dT / (R + r / k) / (dT / (R + r))) 0 := by
      have h1 : (0 : ℝ) + r / k ≠ 0 := by positivity
      have h2 : (0 : ℝ) + r ≠ 0 := by positivity
      have h3 : dT / ((0 : ℝ) + r) ≠ 0 := by positivity
      fun_prop (disch := assumption)
    have v : dT / ((0 : ℝ) + r / k) / (dT / (0 + r)) = k := by field_simp; simp
    have := c.tendsto
    rwa [v] at this
  · rw [← mul_div_assoc, div_lt_div_iff₀ (by positivity) (by positivity)]
    have : k * dT * (R + r / k) = dT * (k * R + r) := by field_simp
    rw [this]
    have : R < k * R := by nlinarith
    exact mul_lt_mul_of_pos_left (by linarith) hd

example := kviz_rebra 1 1 2 1 one_pos one_pos one_lt_two one_pos

end Evklid.Lekcije.UNI_ULFKKT_KI2.KonvekcijaInPrestopToplote
