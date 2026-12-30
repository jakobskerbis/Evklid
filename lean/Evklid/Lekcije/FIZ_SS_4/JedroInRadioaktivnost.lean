/-
vir: content/lessons/FIZ-SS-4/jedro-in-radioaktivnost.md
sha256: 6c06ba65d6f76b142996ce8b42a78c4cb71a2801bac3d69f2ed2e6dd86f6eb15
Model: jedro ali delec je par (A, Z) celih števil (masno, vrstno število; elektron (0, −1), nevtron (1, 0)); zapis razpada je `Ohrani levo desno`: enaki vsoti A in enaki vsoti Z
(ohranitvena zakona sta privzeta). Število jeder N in aktivnost sta zvezni realni količini; zakon radioaktivnega razpada je privzet v obliki N' = −λN (trenutna relativna
hitrost razpadanja je λ; delež v enoti časa je 1 − e^(−λ) ≈ λ pri majhnem λ), aktivnost je −N'. Tretji koren je potenca z eksponentom 1/3. `Nt N0 T t` = N0 · 2^(−t/T). Količine so realna števila v enotah, ki jih navaja vrstica
(fm, dnevi, leta, s, u, MeV). Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: zgodovina, doseg sevanj, antinevtrino, jedrska sila, stabilnost jeder, naključnost razpada posameznega jedra, izmerjeni razpolovni časi in vezavne energije (stolpci),
energija cepitve 200 MeV in primerjava s premogom, da so najtrdneje vezana jedra okoli železa (meritve), aktivnost žive kosti, raba izotopov, simulacija.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_4.JedroInRadioaktivnost

/-! ## Osnove -/

/-- Ohranitev števila nukleonov (A) in naboja (Z): vsoti na obeh straneh sta enaki. -/
def Ohrani (levo desno : List (ℤ × ℤ)) : Prop :=
  (levo.map Prod.fst).sum = (desno.map Prod.fst).sum ∧ (levo.map Prod.snd).sum = (desno.map Prod.snd).sum
/-- Količina, ki se v vsakem času T razpolovi: N0 · 2^(−t/T). -/
noncomputable def Nt (N0 T t : ℝ) : ℝ := N0 * (2 : ℝ) ^ (-t / T)
/-- Sekund v dnevu. -/
def dan : ℝ := 86400

/-- pomozno -/
theorem koren3 (r y : ℝ) (hr : 0 ≤ r) (hy : 0 ≤ y) : r = y ^ (1 / 3 : ℝ) ↔ r ^ 3 = y := by
  constructor
  · rintro rfl
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy]; norm_num
  · intro h
    rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hr]; norm_num

/-- pomozno -/
theorem dva_inj (x y : ℝ) : (2 : ℝ) ^ x = (2 : ℝ) ^ y ↔ x = y := Real.rpow_right_inj (by norm_num) (by norm_num)

/-- Po n razpolovnih časih ostane N0/2ⁿ.
pomozno -/
theorem Nt_n (N0 T : ℝ) (hT : T ≠ 0) (n : ℕ) : Nt N0 T (n * T) = N0 / 2 ^ n := by
  have : -((n : ℝ) * T) / T = -(n : ℝ) := by field_simp
  rw [Nt, this, Real.rpow_neg (by norm_num), Real.rpow_natCast]; rfl

/-- V vsakem času T se količina razpolovi.
pomozno -/
theorem Nt_pol (N0 T t : ℝ) (hT : T ≠ 0) : Nt N0 T (t + T) = Nt N0 T t / 2 := by
  have : -(t + T) / T = -t / T + -1 := by field_simp; ring
  rw [Nt, Nt, this, Real.rpow_add (by norm_num), Real.rpow_neg (by norm_num), Real.rpow_one]; ring

/-- Obliki z e in z 2 sta enaki, ko je λT = ln 2.
pomozno -/
theorem oblika (l T t : ℝ) (hT : T ≠ 0) (h : l * T = Real.log 2) : Real.exp (-l * t) = (2 : ℝ) ^ (-t / T) := by
  rw [Real.rpow_def_of_pos (by norm_num), ← h]; congr 1; field_simp

/-- Rešitev enačbe N' = −λN.
pomozno -/
theorem resitev (N : ℝ → ℝ) (l : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (t : ℝ) : N t = N 0 * Real.exp (-l * t) := by
  have g : ∀ s, HasDerivAt (fun s => N s * Real.exp (l * s)) 0 s := fun s => by
    have e : HasDerivAt (fun s => Real.exp (l * s)) (Real.exp (l * s) * (l * 1)) s := ((hasDerivAt_id s).const_mul l).exp
    have := (h s).mul e
    convert this using 1; ring
  have c := is_const_of_deriv_eq_zero (fun s => (g s).differentiableAt) (fun s => (g s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one] at c
  rw [← c, mul_assoc, ← Real.exp_add]; ring_nf; simp

/-- Priča za zakon razpada.
pomozno -/
theorem prica (l : ℝ) (t : ℝ) : HasDerivAt (fun t => Real.exp (-l * t)) (-(l * Real.exp (-l * t))) t := by
  have : HasDerivAt (fun t => Real.exp (-l * t)) (Real.exp (-l * t) * (-l * 1)) t := ((hasDerivAt_id t).const_mul (-l)).exp
  convert this using 1; ring

/-- Meje za 2^(−1,5) in 2^(−2,5).
pomozno -/
theorem meje_pol : (0.3535 < (2 : ℝ) ^ (-1.5 : ℝ) ∧ (2 : ℝ) ^ (-1.5 : ℝ) < 0.3536) ∧ (0.17675 < (2 : ℝ) ^ (-2.5 : ℝ) ∧ (2 : ℝ) ^ (-2.5 : ℝ) < 0.1768) := by
  have h : ((2 : ℝ) ^ (-1.5 : ℝ)) ^ 2 = 1 / 8 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), show (-1.5 : ℝ) * ((2 : ℕ) : ℝ) = -((3 : ℕ) : ℝ) by norm_num, Real.rpow_neg (by norm_num),
      Real.rpow_natCast]; norm_num
  have p : 0 < (2 : ℝ) ^ (-1.5 : ℝ) := by positivity
  have e : (2 : ℝ) ^ (-2.5 : ℝ) = (2 : ℝ) ^ (-1.5 : ℝ) / 2 := by
    rw [show (-2.5 : ℝ) = -1.5 + -1 by norm_num, Real.rpow_add (by norm_num), Real.rpow_neg_one]; ring
  have a : 0.3535 < (2 : ℝ) ^ (-1.5 : ℝ) := by nlinarith
  have b : (2 : ℝ) ^ (-1.5 : ℝ) < 0.3536 := by nlinarith
  exact ⟨⟨a, b⟩, by rw [e]; linarith, by rw [e]; linarith⟩

/-! ## Razlaga: jedro -/

/-- Razlaga: jedro z A = 14 in Z = 6 ima natanko 8 nevtronov (A je vsota protonov in nevtronov).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#ogljik-14
besedilo: »Ogljik-14 je ${}^{14}_{6}\mathrm{C}$: $6$ protonov in $8$ nevtronov.« -/
theorem ogljik_14 (n : ℕ) : 14 = 6 + n ↔ n = 8 := by omega

/-- Razlaga: če je prostornina krogle z radijem r sorazmerna z A (V = A·V₁), je r sorazmeren s tretjim korenom iz A.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#tretji-koren
besedilo: »zato je prostornina jedra sorazmerna z $A$, polmer pa s tretjim korenom iz $A$« -/
theorem tretji_koren (r V1 A : ℝ) (hr : 0 ≤ r) (hV : 0 < V1) (hA : 0 ≤ A) (h : 4 / 3 * Real.pi * r ^ 3 = A * V1) :
    r = (3 * V1 / (4 * Real.pi)) ^ (1 / 3 : ℝ) * A ^ (1 / 3 : ℝ) := by
  have := Real.pi_pos
  rw [← Real.mul_rpow (by positivity) hA, koren3 r _ hr (by positivity)]
  field_simp; linarith

example := tretji_koren 1 (4 / 3 * Real.pi) 1 (by norm_num) (by positivity) (by norm_num) (by ring)

/-- Razlaga: r = r₀ ∛A pomeni natanko r³ = r₀³ A (prostornina je sorazmerna z A).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#polmer
besedilo: »$$r = r_0 \sqrt[3]{A}$$« -/
theorem polmer (r r0 A : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ r0) (hA : 0 ≤ A) : r = r0 * A ^ (1 / 3 : ℝ) ↔ r ^ 3 = r0 ^ 3 * A := by
  have e : r0 * A ^ (1 / 3 : ℝ) = (r0 ^ 3 * A) ^ (1 / 3 : ℝ) := by
    rw [Real.mul_rpow (by positivity) hA, ← (koren3 r0 (r0 ^ 3) h0 (by positivity)).2 rfl]
  rw [e, koren3 r _ hr (by positivity)]

example := polmer 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: polmer urana-238 je 7,4 fm (na desetinko); 10⁻¹⁰ m je 100 000 fm.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#uran-polmer
besedilo: »Jedro urana-238 ima polmer okoli $1{,}2\,\mathrm{fm} \cdot \sqrt[3]{238} \approx 7{,}4\,\mathrm{fm}$. Atom meri okoli $10^{-10}\,\mathrm{m} = 100\,000\,\mathrm{fm}$.« -/
theorem uran_polmer : |1.2 * (238 : ℝ) ^ (1 / 3 : ℝ) - 7.4| < 0.05 ∧ (10 ^ (-10 : ℤ) : ℝ) = 100000 * 10 ^ (-15 : ℤ) := by
  refine ⟨?_, by norm_num⟩
  have p : 0 ≤ (238 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  have h := (koren3 _ 238 p (by norm_num)).1 rfl
  generalize (238 : ℝ) ^ (1 / 3 : ℝ) = x at *
  have a : 6.19 < x := lt_of_pow_lt_pow_left₀ 3 p (by rw [h]; norm_num)
  have b : x < 6.2 := lt_of_pow_lt_pow_left₀ 3 (by norm_num) (by rw [h]; norm_num)
  rw [abs_lt]; constructor <;> linarith

/-! ## Razlaga: razpadi -/

/-- Tabela: razpad α (odleti (4, 2)) zmanjša A za 4 in Z za 2.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#razpad-alfa
besedilo: »helijevo jedro ${}^{4}_{2}\mathrm{He}$ | masno število $-4$, $Z - 2$« -/
theorem razpad_alfa (A Z A' Z' : ℤ) : Ohrani [(A, Z)] [(A', Z'), (4, 2)] ↔ A' = A - 4 ∧ Z' = Z - 2 := by
  simp [Ohrani]; omega

/-- Tabela: razpad β⁻ (odleti elektron (0, −1)) pusti A enak in poveča Z za 1.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#razpad-beta
besedilo: »elektron | masno število enako, $Z + 1$« -/
theorem razpad_beta (A Z A' Z' : ℤ) : Ohrani [(A, Z)] [(A', Z'), (0, -1)] ↔ A' = A ∧ Z' = Z + 1 := by
  simp [Ohrani]; omega

/-- Tabela: foton (0, 0) ne spremeni ne A ne Z.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#razpad-gama
besedilo: »foton z energijo okoli MeV | masno in vrstno število enako« -/
theorem razpad_gama (A Z A' Z' : ℤ) : Ohrani [(A, Z)] [(A', Z'), (0, 0)] ↔ A' = A ∧ Z' = Z := by
  simp [Ohrani]; omega

/-- Razlaga: pri n → p + e⁻ v jedru z Z protoni in n nevtroni (n > 0) ostane vsota nukleonov enaka, protonov je eden več.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#beta-nukleoni
besedilo: »Zato ostane število nukleonov enako, protonov pa je eden več.« -/
theorem beta_nukleoni (Z n : ℕ) (hn : 0 < n) : (Z + 1) + (n - 1) = Z + n ∧ Ohrani [(1, 0)] [(1, 1), (0, -1)] := ⟨by omega, by simp [Ohrani]⟩

example := beta_nukleoni 6 8 (by norm_num)

/-- Razlaga: razpad α urana-238 ohrani A in Z.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#uran-alfa
besedilo: »$${}^{238}_{92}\mathrm{U} \rightarrow {}^{234}_{90}\mathrm{Th} + {}^{4}_{2}\mathrm{He}$$« -/
theorem uran_alfa : Ohrani [(238, 92)] [(234, 90), (4, 2)] := by simp [Ohrani]

/-- Razlaga: vsoti za uran-238.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#uran-vsoti
besedilo: »Zgoraj: $238 = 234 + 4$. Spodaj: $92 = 90 + 2$.« -/
theorem uran_vsoti (A Z : ℤ) : (238 : ℤ) = 234 + 4 ∧ (92 : ℤ) = 90 + 2 ∧ (Ohrani [(238, 92)] [(A, Z), (4, 2)] ↔ A = 234 ∧ Z = 90) := by
  simp [Ohrani]; omega

/-- Razlaga: razpad β⁻ ogljika-14 ohrani A in Z.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#ogljik-beta
besedilo: »$${}^{14}_{6}\mathrm{C} \rightarrow {}^{14}_{7}\mathrm{N} + {}^{0}_{-1}\mathrm{e}$$« -/
theorem ogljik_beta : Ohrani [(14, 6)] [(14, 7), (0, -1)] := by simp [Ohrani]

/-- Razlaga (premisli): novo jedro radija-226 je natanko (222, 86).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#radij
besedilo: »Masno število $226 - 4 = 222$, vrstno število $88 - 2 = 86$« -/
theorem radij (A Z : ℤ) : (226 - 4 : ℤ) = 222 ∧ (88 - 2 : ℤ) = 86 ∧ (Ohrani [(226, 88)] [(A, Z), (4, 2)] ↔ A = 222 ∧ Z = 86) := by
  simp [Ohrani]; omega

/-! ## Razlaga: razpolovni čas -/

/-- Razlaga: delež jeder, ki ostane po času s, je pri zakonu N' = −λN vedno enak, ne glede na začetek opazovanja t.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#enak-delez
besedilo: »v vsakem enako dolgem času razpade enak *delež* jeder.« -/
theorem enak_delez (N : ℝ → ℝ) (l : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (s t : ℝ) :
    N (t + s) / N t = N s / N 0 ∧ (N t - N (t + s)) / N t = (N 0 - N s) / N 0 := by
  have p : ∀ t, 0 < N t := fun t => by rw [resitev N l h t]; positivity
  have a : N (t + s) / N t = N s / N 0 := by
    rw [div_eq_div_iff (p t).ne' h0.ne', resitev N l h (t + s), resitev N l h t, resitev N l h s, mul_add, Real.exp_add]; ring
  refine ⟨a, ?_⟩
  rw [sub_div, sub_div, div_self (p t).ne', div_self h0.ne', a]

example := enak_delez (fun t => Real.exp (-1 * t)) 1 (prica 1) (by positivity) 1 2

/-- Tabela: po enem razpolovnem času ostane polovica.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/jedro-in-radioaktivnost#tabela-en
besedilo: »| $t_{1/2}$ | $1/2$ |« -/
theorem tabela_en (N0 T : ℝ) (hT : 0 < T) (h0 : 0 < N0) : Nt N0 T T / N0 = 1 / 2 := by
  have := Nt_n N0 T hT.ne' 1
  rw [Nat.cast_one, one_mul] at this
  rw [this]; field_simp

example := tabela_en 1 1 one_pos one_pos

/-- Tabela: po dveh razpolovnih časih ostane četrtina.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/jedro-in-radioaktivnost#tabela-dva
besedilo: »| $2\,t_{1/2}$ | $1/4$ |« -/
theorem tabela_dva (N0 T : ℝ) (hT : 0 < T) (h0 : 0 < N0) : Nt N0 T (2 * T) / N0 = 1 / 4 := by
  have := Nt_n N0 T hT.ne' 2
  rw [Nat.cast_ofNat] at this
  rw [this]; field_simp; norm_num

example := tabela_dva 1 1 one_pos one_pos

/-- Tabela: po treh razpolovnih časih ostane osmina.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/jedro-in-radioaktivnost#tabela-tri
besedilo: »| $3\,t_{1/2}$ | $1/8$ |« -/
theorem tabela_tri (N0 T : ℝ) (hT : 0 < T) (h0 : 0 < N0) : Nt N0 T (3 * T) / N0 = 1 / 8 := by
  have := Nt_n N0 T hT.ne' 3
  rw [Nat.cast_ofNat] at this
  rw [this]; field_simp; norm_num

example := tabela_tri 1 1 one_pos one_pos

/-- Razlaga (premisli): v drugih 8 dneh razpade polovica preostalih (četrtina začetnih); po 16 dneh ostane četrtina, po 24 osmina; ob vsakem času t razpade v naslednjih 8 dneh
enak delež, polovica.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#brez-spomina
besedilo: »V drugih $8$ dneh razpade polovica *preostalih* jeder, ne polovica začetnih. Po $16$ dneh ostane četrtina, po $24$ dneh osmina. Vsako jedro »ne ve«, koliko časa že obstaja, zato je delež, ki razpade v naslednjih $8$ dneh, vedno enak.« -/
theorem brez_spomina (N0 : ℝ) (h0 : 0 < N0) : Nt N0 8 8 - Nt N0 8 16 = Nt N0 8 8 / 2 ∧ Nt N0 8 8 - Nt N0 8 16 ≠ N0 / 2 ∧ Nt N0 8 16 = N0 / 4 ∧
    Nt N0 8 24 = N0 / 8 ∧ ∀ t, (Nt N0 8 t - Nt N0 8 (t + 8)) / Nt N0 8 t = 1 / 2 := by
  have a := Nt_n N0 8 (by norm_num) 1
  have b := Nt_n N0 8 (by norm_num) 2
  have c := Nt_n N0 8 (by norm_num) 3
  norm_num at a b c
  refine ⟨by rw [a, b]; ring, by rw [a, b]; intro h; linarith, b, c, fun t => ?_⟩
  have p : 0 < Nt N0 8 t := by unfold Nt; positivity
  rw [Nt_pol N0 8 t (by norm_num)]; field_simp; norm_num

example := brez_spomina 1 one_pos

/-- Razlaga: iz zakona N' = −λN in razpolovnega časa T (N(T) je polovica N₀) sledi N = N₀ · 2^(−t/T).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#zakon-razpada
besedilo: »$$N = N_0 \cdot 2^{-t/t_{1/2}}$$« -/
theorem zakon_razpada (N : ℝ → ℝ) (l T : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hT : 0 < T) (hpol : N T = N 0 / 2) (t : ℝ) :
    N t = N 0 * (2 : ℝ) ^ (-t / T) := by
  have a := resitev N l h T
  have b : Real.exp (-l * T) = 1 / 2 := by
    rw [hpol] at a
    have : N 0 * Real.exp (-l * T) = N 0 * (1 / 2) := by linarith
    exact mul_left_cancel₀ h0.ne' this
  have c : l * T = Real.log 2 := by
    have := congrArg Real.log b
    rw [Real.log_exp, one_div, Real.log_inv] at this; linarith
  rw [resitev N l h t, oblika l T t hT.ne' c]

/-- Priča za razpolovni čas ln 2 pri λ = 1.
pomozno -/
theorem prica_pol : Real.exp (-1 * Real.log 2) = Real.exp (-1 * 0) / 2 := by
  rw [neg_one_mul, Real.exp_neg, Real.exp_log (by norm_num)]; norm_num

example := zakon_razpada (fun t => Real.exp (-1 * t)) 1 (Real.log 2) (prica 1) (by positivity) (Real.log_pos (by norm_num)) prica_pol 1

/-- Razlaga: aktivnost A = −N' je sorazmerna s številom jeder in pada po istem pravilu.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#aktivnost-pada
besedilo: »Aktivnost je sorazmerna s številom jeder, zato pada po istem pravilu:« -/
theorem aktivnost_pada (N : ℝ → ℝ) (l T : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hT : 0 < T) (hpol : N T = N 0 / 2) (t : ℝ) :
    -deriv N t = l * N t ∧ -deriv N t = -deriv N 0 * (2 : ℝ) ^ (-t / T) := by
  have e : ∀ t, -deriv N t = l * N t := fun t => by rw [(h t).deriv, neg_neg]
  refine ⟨e t, ?_⟩
  rw [e, e, zakon_razpada N l T h h0 hT hpol t]; ring

example := aktivnost_pada (fun t => Real.exp (-1 * t)) 1 (Real.log 2) (prica 1) (by positivity) (Real.log_pos (by norm_num)) prica_pol 1

/-- Razlaga: aktivnost A = λN pri N = N₀ 2^(−t/T).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#aktivnost
besedilo: »$$A = A_0 \cdot 2^{-t/t_{1/2}}$$« -/
theorem aktivnost (N A : ℝ → ℝ) (l T : ℝ) (hN : ∀ t, N t = N 0 * (2 : ℝ) ^ (-t / T)) (hA : ∀ t, A t = l * N t) (t : ℝ) :
    A t = A 0 * (2 : ℝ) ^ (-t / T) := by
  rw [hA, hA, hN t]; ring

example := aktivnost (fun t => (2 : ℝ) ^ (-t / 1)) (fun t => 1 * (2 : ℝ) ^ (-t / 1)) 1 1 (fun t => by norm_num) (fun t => rfl) 1

/-- Razlaga: če števec zazna stalen del p razpadov, število klikov pada enako kot aktivnost.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kliki
besedilo: »Geigerjev števec zazna le del razpadov, a stalen del. Zato tudi število klikov na minuto pada natanko tako kot aktivnost.« -/
theorem kliki (A K : ℝ → ℝ) (p T : ℝ) (hA : ∀ t, A t = A 0 * (2 : ℝ) ^ (-t / T)) (hK : ∀ t, K t = p * A t) (t : ℝ) :
    K t = K 0 * (2 : ℝ) ^ (-t / T) := by
  rw [hK, hK, hA t]; ring

example := kliki (fun t => (2 : ℝ) ^ (-t / 1)) (fun t => 1 * (2 : ℝ) ^ (-t / 1)) 1 1 (fun t => by norm_num) (fun t => rfl) 1

/-- Razlaga: enačbo N' = −λN reši natanko N = N₀ e^(−λt).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#eksponentni-zakon
besedilo: »$$N = N_0 e^{-\lambda t}$$« -/
theorem eksponentni_zakon (N : ℝ → ℝ) (l : ℝ) : (∀ t, HasDerivAt N (-(l * N t)) t) ↔ ∀ t, N t = N 0 * Real.exp (-l * t) := by
  refine ⟨fun h t => resitev N l h t, fun h t => ?_⟩
  have := (prica l t).const_mul (N 0)
  have e : N = fun t => N 0 * Real.exp (-l * t) := funext h
  rw [h t]
  convert this using 1; ring

/-- Razlaga: relativna hitrost upadanja −N'/N je λ; v enoti časa razpade delež 1 − e^(−λ), ki se pri λ ≤ 1 od λ razlikuje za največ λ²; pri večji λ je razpolovni čas ln 2/λ krajši.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#pomen-lambde
besedilo: »Ko je majhna, približno pove, kolikšen delež jeder razpade v sekundi; večja ko je, krajši je razpolovni čas« -/
theorem pomen_lambde (N : ℝ → ℝ) (l l' : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hl : 0 < l) (hl' : l < l') (t : ℝ) :
    -deriv N t / N t = l ∧ 1 - N (t + 1) / N t = 1 - Real.exp (-l) ∧ (l ≤ 1 → |(1 - N (t + 1) / N t) - l| ≤ l ^ 2) ∧
      Real.log 2 / l' < Real.log 2 / l := by
  have p : 0 < N t := by rw [resitev N l h t]; positivity
  have q : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have r : N (t + 1) / N t = Real.exp (-l) := by
    rw [div_eq_iff p.ne', resitev N l h (t + 1), resitev N l h t, mul_left_comm, ← Real.exp_add]
    congr 2; ring
  refine ⟨by rw [(h t).deriv]; field_simp, by rw [r], fun h1 => ?_, by gcongr⟩
  have := Real.abs_exp_sub_one_sub_id_le (x := -l) (by rwa [abs_neg, abs_of_pos hl])
  rw [r, abs_sub_comm]
  rw [neg_sq] at this
  convert this using 2; ring

example := pomen_lambde (fun t => Real.exp (-1 * t)) 1 2 (prica 1) (by positivity) one_pos (by norm_num) 1

/-- Razlaga: N₀e^(−λT) je polovica N₀ natanko tedaj, ko je λ = ln 2/T.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#razpadna-konstanta
besedilo: »$$\lambda = \frac{\ln 2}{t_{1/2}}$$« -/
theorem razpadna_konstanta (N0 l T : ℝ) (h0 : 0 < N0) (hT : 0 < T) : N0 * Real.exp (-l * T) = N0 / 2 ↔ l = Real.log 2 / T := by
  have a : N0 * Real.exp (-l * T) = N0 / 2 ↔ Real.exp (-l * T) = Real.exp (-Real.log 2) := by
    rw [Real.exp_neg (Real.log 2), Real.exp_log (by norm_num), div_eq_mul_inv]
    exact mul_right_inj' h0.ne'
  rw [a, Real.exp_eq_exp, eq_div_iff hT.ne']
  constructor <;> intro h <;> linarith

example := razpadna_konstanta 1 1 1 one_pos one_pos

/-- Razlaga: obliki zakona sta enaki ob vsakem času; pri t = T je λt = ln 2 in e^(−ln 2) = 1/2.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#obliki
besedilo: »Obliki sta enaki: pri $t = t_{1/2}$ je $\lambda t = \ln 2$ in $e^{-\ln 2} = \tfrac12$« -/
theorem obliki (N0 l T t : ℝ) (hT : 0 < T) (hl : l = Real.log 2 / T) :
    N0 * Real.exp (-l * t) = N0 * (2 : ℝ) ^ (-t / T) ∧ l * T = Real.log 2 ∧ Real.exp (-Real.log 2) = 1 / 2 := by
  have e : l * T = Real.log 2 := by rw [hl]; field_simp
  exact ⟨by rw [oblika l T t hT.ne' e], e, by rw [Real.exp_neg, Real.exp_log (by norm_num), one_div]⟩

example := obliki 1 (Real.log 2 / 1) 1 1 one_pos rfl

/-- Razlaga: število razpadov v sekundi −N' je pri N = N₀e^(−λt) enako λN.
besedilo-kratko: enačba je v lekciji zapisana samostojno
trditev: FIZ-SS-4/jedro-in-radioaktivnost#aktivnost-lambda
besedilo: »$$A = \lambda N$$« -/
theorem aktivnost_lambda (N0 l t : ℝ) : -deriv (fun t => N0 * Real.exp (-l * t)) t = l * (N0 * Real.exp (-l * t)) := by
  rw [((prica l t).const_mul N0).deriv]; ring

/-- Razlaga: iz A = λN dobiš N = A/λ.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#stevilo-iz-aktivnosti
besedilo: »Z $A = \lambda N$ iz aktivnosti izračunaš, koliko jeder je v vzorcu.« -/
theorem stevilo_iz_aktivnosti (A l N : ℝ) (hl : 0 < l) : A = l * N ↔ N = A / l := by
  rw [eq_div_iff hl.ne', mul_comm N l]; exact eq_comm

example := stevilo_iz_aktivnosti 1 1 1 one_pos

/-- Razlaga: energija, ki jo moraš dodati, da jedro razbiješ na nukleone (mirovna energija jedra + W = mirovna energija nukleonov), je Δm c².
trditev: FIZ-SS-4/jedro-in-radioaktivnost#vezavna-energija
besedilo: »$$W_v = \Delta m \, c^2$$« -/
theorem vezavna_energija (mj mnuk c W : ℝ) : mj * c ^ 2 + W = mnuk * c ^ 2 ↔ W = (mnuk - mj) * c ^ 2 := by
  constructor <;> intro h <;> linarith

/-- Razlaga: A nukleonov s skupno maso M (brez vezave) preide iz jeder z vezavno energijo na nukleon b v jedra z b'; mirovna energija se zmanjša za A(b' − b) in energija se
sprosti natanko tedaj, ko so nova jedra bolj zvezana.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#bolj-zvezana
besedilo: »Energija se sprosti, kadar jedra preidejo v bolj zvezana, torej k višjim stolpcem.« -/
theorem bolj_zvezana (M c A b b' : ℝ) (hA : 0 < A) : (M * c ^ 2 - A * b) - (M * c ^ 2 - A * b') = A * (b' - b) ∧
    (0 < (M * c ^ 2 - A * b) - (M * c ^ 2 - A * b') ↔ b < b') := by
  have : (M * c ^ 2 - A * b) - (M * c ^ 2 - A * b') = A * (b' - b) := by ring
  rw [this]
  exact ⟨rfl, by rw [mul_pos_iff_of_pos_left hA, sub_pos]⟩

example := bolj_zvezana 1 1 1 1 2 one_pos

/-! ## Primer 1: polonij -/

/-- Primer 1: razpad α zmanjša A za 4 in Z za 2.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-pravilo
besedilo: »Pri razpadu $\alpha$ odleti ${}^{4}_{2}\mathrm{He}$: masno število se zmanjša za $4$, vrstno število za $2$.« -/
theorem primer1_pravilo (A Z A' Z' : ℤ) : Ohrani [(A, Z)] [(A', Z'), (4, 2)] ↔ A' = A - 4 ∧ Z' = Z - 2 := razpad_alfa A Z A' Z'

/-- Primer 1, korak 1: masno število novega jedra.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-masno
besedilo: »Masno število: $210 - 4 = 206$, ker delec $\alpha$ odnese $4$ nukleone.« -/
theorem primer1_masno (A Z : ℤ) (h : Ohrani [(210, 84)] [(A, Z), (4, 2)]) : A = 210 - 4 ∧ A = 206 := by
  simp [Ohrani] at h; omega

example := primer1_masno 206 82 (by simp [Ohrani])

/-- Primer 1, korak 2: vrstno število novega jedra.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-vrstno
besedilo: »Vrstno število: $84 - 2 = 82$, ker odnese $2$ protona.« -/
theorem primer1_vrstno (A Z : ℤ) (h : Ohrani [(210, 84)] [(A, Z), (4, 2)]) : Z = 84 - 2 ∧ Z = 82 := by
  simp [Ohrani] at h; omega

example := primer1_vrstno 206 82 (by simp [Ohrani])

/-- Primer 1, korak 3: novo jedro je natanko (206, 82).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-svinec
besedilo: »$Z = 82$ ima svinec, zato nastane ${}^{206}_{82}\mathrm{Pb}$.« -/
theorem primer1_svinec (A Z : ℤ) : Ohrani [(210, 84)] [(A, Z), (4, 2)] ↔ (A, Z) = (206, 82) := by simp [Ohrani]; omega

/-- Primer 1, korak 4: preverjanje ohranitve.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-preverimo
besedilo: »Preverimo ohranitev: $210 = 206 + 4$ in $84 = 82 + 2$.« -/
theorem primer1_preverimo : Ohrani [(210, 84)] [(206, 82), (4, 2)] ∧ (210 : ℤ) = 206 + 4 ∧ (84 : ℤ) = 82 + 2 := by simp [Ohrani]

/-- Primer 1, odgovor: zapis ohrani A in Z.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer1-odgovor
besedilo: »${}^{210}_{84}\mathrm{Po} \rightarrow {}^{206}_{82}\mathrm{Pb} + {}^{4}_{2}\mathrm{He}$« -/
theorem primer1_odgovor : Ohrani [(210, 84)] [(206, 82), (4, 2)] := by simp [Ohrani]

/-! ## Primer 2: klikanje -/

/-- Primer 2: količina, ki se začne z A₀, po obrazcu v času T vsakič pade na polovico.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer2-obrazec
besedilo: »$A = A_0 \cdot 2^{-t/t_{1/2}}$« -/
theorem primer2_obrazec (A0 T t : ℝ) (hT : T ≠ 0) : A0 * (2 : ℝ) ^ (-0 / T) = A0 ∧
    A0 * (2 : ℝ) ^ (-(t + T) / T) = A0 * (2 : ℝ) ^ (-t / T) / 2 := ⟨by simp, Nt_pol A0 T t hT⟩

example := primer2_obrazec 1 1 1 one_ne_zero

/-- Primer 2, korak 1: trije razpolovni časi.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer2-casi
besedilo: »Koliko razpolovnih časov je minilo: $\dfrac{t}{t_{1/2}} = \dfrac{24\,\mathrm{dni}}{8\,\mathrm{dni}} = 3$.« -/
theorem primer2_casi (t T : ℝ) (ht : t = 24) (hT : T = 8) : t / T = 24 / 8 ∧ t / T = 3 := by rw [ht, hT]; norm_num

example := primer2_casi 24 8 rfl rfl

/-- Primer 2, korak 2: ostane osmina, ker se trikrat razpolovi.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer2-osmina
besedilo: »Po treh razpolovnih časih ostane $2^{-3} = \dfrac{1}{8}$ aktivnosti, ker se vsakič razpolovi.« -/
theorem primer2_osmina (A0 : ℝ) : (2 : ℝ) ^ (-3 : ℤ) = 1 / 8 ∧ Nt A0 8 24 = A0 * (1 / 8) ∧ Nt A0 8 24 = A0 / 2 / 2 / 2 := by
  have c := Nt_n A0 8 (by norm_num) 3
  norm_num at c
  exact ⟨by norm_num, by rw [c]; ring, by rw [c]; ring⟩

/-- Primer 2, korak 3: čez 24 dni 40 klikov na minuto.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer2-kliki
besedilo: »$A = \dfrac{320}{8} = 40$ klikov na minuto.« -/
theorem primer2_kliki : Nt 320 8 24 = 320 / 8 ∧ Nt 320 8 24 = 40 := by
  have c := Nt_n 320 8 (by norm_num) 3
  norm_num at c
  exact ⟨by rw [c]; norm_num, c⟩

/-- Primer 2, odgovor: 40 klikov, osemkrat manj kot 320.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer2-odgovor
besedilo: »slišali bomo $40$ klikov na minuto, osemkrat redkeje kot na začetku.« -/
theorem primer2_odgovor : Nt 320 8 24 = 40 ∧ (320 : ℝ) = 8 * Nt 320 8 24 := by rw [primer2_kliki.2]; norm_num

/-! ## Primer 3: piščal -/

/-- Primer 3: obrazec za aktivnost je enakovreden A₀/A = 2^(t/T).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer3-obrazec
besedilo: »$A = A_0 \cdot 2^{-t/t_{1/2}}$, zato $\dfrac{A_0}{A} = 2^{t/t_{1/2}}$« -/
theorem primer3_obrazec (A A0 T t : ℝ) (hA : 0 < A) : A = A0 * (2 : ℝ) ^ (-t / T) ↔ A0 / A = (2 : ℝ) ^ (t / T) := by
  have p : 0 < (2 : ℝ) ^ (t / T) := by positivity
  rw [neg_div, Real.rpow_neg (by norm_num), div_eq_iff hA.ne', ← div_eq_mul_inv, eq_div_iff p.ne', mul_comm A]; exact eq_comm

example := primer3_obrazec 1 1 1 1 one_pos

/-- Primer 3, korak 2: aktivnost je padla na osmino.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer3-razmerje
besedilo: »Kolikokrat se je aktivnost zmanjšala: $\dfrac{A_0}{A} = \dfrac{16}{2} = 8$.« -/
theorem primer3_razmerje (A A0 : ℝ) (hA : A = 2) (h0 : A0 = 16) : A0 / A = 16 / 2 ∧ A0 / A = 8 := by rw [hA, h0]; norm_num

example := primer3_razmerje 2 16 rfl rfl

/-- Primer 3, korak 3: iz 2^(t/T) = 8 = 2³ sledi natanko t/T = 3.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer3-trije
besedilo: »$8 = 2^3$, torej so minili trije razpolovni časi: $\dfrac{t}{t_{1/2}} = 3$.« -/
theorem primer3_trije (t T : ℝ) : (8 : ℝ) = 2 ^ 3 ∧ ((8 : ℝ) = (2 : ℝ) ^ (t / T) ↔ t / T = 3) := by
  refine ⟨by norm_num, ?_⟩
  rw [show (8 : ℝ) = (2 : ℝ) ^ (3 : ℝ) by norm_num, dva_inj]; exact eq_comm

/-- Aktivnost pade z A₀ na A₀/2ⁿ natanko po n razpolovnih časih.
pomozno -/
theorem starost (A0 T t : ℝ) (n : ℕ) (h0 : 0 < A0) (hT : 0 < T) : Nt A0 T t = A0 / 2 ^ n ↔ t = n * T := by
  rw [← Nt_n A0 T hT.ne' n, Nt, Nt, mul_right_inj' h0.ne', dva_inj, div_left_inj₀ hT.ne', neg_inj]

/-- Primer 3, korak 4: iz podatkov naloge (16 → 2, T = 5730 let) sledi natanko t = 17190 let.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer3-starost
besedilo: »$t = 3 \cdot 5730 = 17190$ let.« -/
theorem primer3_starost (t : ℝ) : (Nt 16 5730 t = 2 ↔ t = 3 * 5730) ∧ (Nt 16 5730 t = 2 ↔ t = 17190) := by
  have := starost 16 5730 t 3 (by norm_num) (by norm_num)
  norm_num at this
  exact ⟨by rw [this]; norm_num, this⟩

/-- Primer 3, odgovor: 17 000 let (na tisočice).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer3-odgovor
besedilo: »piščal je stara približno $17\,000$ let.« -/
theorem primer3_odgovor (t : ℝ) (h : Nt 16 5730 t = 2) : |t - 17000| < 500 := by
  rw [(primer3_starost t).2.1 h, abs_lt]; norm_num

example := primer3_odgovor 17190 ((primer3_starost 17190).2.2 rfl)

/-! ## Primer 4: jod v bolnišnici -/

/-- Primer 4: iz zakona N' = −λN z razpolovnim časom T slede vsi trije obrazci.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-obrazci
besedilo: »$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $\quad A = \lambda N$, $\quad N = N_0 e^{-\lambda t}$« -/
theorem primer4_obrazci (N : ℝ → ℝ) (l T : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hT : 0 < T) (hpol : N T = N 0 / 2) (t : ℝ) :
    l = Real.log 2 / T ∧ -deriv N t = l * N t ∧ N t = N 0 * Real.exp (-l * t) :=
  ⟨(razpadna_konstanta (N 0) l T h0 hT).1 (by rw [← resitev N l h T, hpol]), by rw [(h t).deriv, neg_neg], resitev N l h t⟩

example := primer4_obrazci (fun t => Real.exp (-1 * t)) 1 (Real.log 2) (prica 1) (by positivity) (Real.log_pos (by norm_num)) prica_pol 1

/-- Primer 4, korak 1: osem dni v sekundah (na tri mesta).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-sekunde
besedilo: »$t_{1/2} = 8{,}0 \cdot 86\,400\,\mathrm{s} \approx 6{,}91\cdot10^{5}\,\mathrm{s}$.« -/
theorem primer4_sekunde : 8.0 * dan = 691200 ∧ |8.0 * dan - 6.91 * 10 ^ 5| < 0.005 * 10 ^ 5 := by rw [abs_lt]; unfold dan; norm_num

/-- Primer 4, korak 2: razpadna konstanta (na tri mesta), iz zaokroženih vrednosti in iz ln 2/T.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-lambda
besedilo: »Razpadna konstanta: $\lambda = \dfrac{0{,}693}{6{,}91\cdot10^{5}\,\mathrm{s}} \approx 1{,}00\cdot10^{-6}\,\mathrm{s^{-1}}$.« -/
theorem primer4_lambda : |0.693 / (6.91 * 10 ^ 5) - 1.00 * 10 ^ (-6 : ℤ)| < (0.005 * 10 ^ (-6 : ℤ) : ℝ) ∧
    |Real.log 2 / (8.0 * dan) - 1.00 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [primer4_sekunde.1, abs_lt]
  constructor <;> [rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]] <;> norm_num <;> linarith

/-- Primer 4, korak 3: število jeder; z zaokroženo λ natanko 4,0·10¹⁴, brez zaokroževanja enako na dve mesti.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-stevilo
besedilo: »$N_0 = \dfrac{A}{\lambda} = \dfrac{4{,}00\cdot10^{8}\,\mathrm{s^{-1}}}{1{,}00\cdot10^{-6}\,\mathrm{s^{-1}}} = 4{,}0\cdot10^{14}$.« -/
theorem primer4_stevilo : (4.00 * 10 ^ 8 / (1.00 * 10 ^ (-6 : ℤ)) : ℝ) = 4.0 * 10 ^ 14 ∧
    |4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan)) - 4.0 * 10 ^ 14| < 0.05 * 10 ^ 14 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have p : 0 < Real.log 2 := by linarith
  refine ⟨by norm_num, ?_⟩
  rw [primer4_sekunde.1, div_div_eq_mul_div, abs_lt]
  constructor <;> [rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; rw [sub_lt_iff_lt_add, div_lt_iff₀ p]] <;> norm_num <;> linarith

/-- Meje za e^(−1,04).
pomozno -/
theorem meja_e : 0.353 < Real.exp (-1.04) ∧ Real.exp (-1.04) < 0.3536 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have e : (2 : ℝ) ^ (-1.5 : ℝ) = Real.exp (Real.log 2 * -1.5) := Real.rpow_def_of_pos (by norm_num) _
  obtain ⟨⟨c, d⟩, -⟩ := meje_pol
  constructor
  · have h : Real.exp (-1.04) = (2 : ℝ) ^ (-1.5 : ℝ) * Real.exp (-1.04 + 1.5 * Real.log 2) := by rw [e, ← Real.exp_add]; congr 1; ring
    have k := Real.add_one_le_exp (-1.04 + 1.5 * Real.log 2)
    have k2 : 0.9997 ≤ Real.exp (-1.04 + 1.5 * Real.log 2) := by linarith
    rw [h]; nlinarith
  · refine lt_of_le_of_lt ?_ d
    rw [e, Real.exp_le_exp]; linarith

/-- Primer 4, korak 4: 12 dni je 1,04·10⁶ s (na tri mesta), eksponent 1,04 in e^(−1,04) ≈ 0,35 (na stotinko).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-eksponent
besedilo: »Eksponent čez $12$ dni: $\lambda t = 1{,}00\cdot10^{-6}\,\mathrm{s^{-1}} \cdot 1{,}04\cdot10^{6}\,\mathrm{s} = 1{,}04$, zato $e^{-1{,}04} \approx 0{,}35$.« -/
theorem primer4_eksponent : |12 * dan - 1.04 * 10 ^ 6| < 0.005 * 10 ^ 6 ∧ (1.00 * 10 ^ (-6 : ℤ) * (1.04 * 10 ^ 6) : ℝ) = 1.04 ∧
    |Real.exp (-1.04) - 0.35| < 0.005 := by
  refine ⟨by rw [abs_lt]; unfold dan; norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [meja_e.1, meja_e.2]

/-- Primer 4, korak 5: 4,0·10¹⁴ · 0,35 je natanko 1,4·10¹⁴; brez zaokroževanja je število jeder čez 12 dni na dve mesti enako.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-ostane
besedilo: »$N = 4{,}0\cdot10^{14} \cdot 0{,}35 = 1{,}4\cdot10^{14}$.« -/
theorem primer4_ostane : (4.0 * 10 ^ 14 * 0.35 : ℝ) = 1.4 * 10 ^ 14 ∧
    |Nt (4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan))) 8 12 - 1.4 * 10 ^ 14| < 0.05 * 10 ^ 14 := by
  refine ⟨by norm_num, ?_⟩
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have p : 0 < Real.log 2 := by linarith
  obtain ⟨⟨c, d⟩, -⟩ := meje_pol
  have n1 : 3.98 * 10 ^ 14 < 4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan)) := by
    rw [primer4_sekunde.1, div_div_eq_mul_div, lt_div_iff₀ p]; norm_num; linarith
  have n2 : 4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan)) < 3.99 * 10 ^ 14 := by
    rw [primer4_sekunde.1, div_div_eq_mul_div, div_lt_iff₀ p]; norm_num; linarith
  rw [Nt, show (-12 / 8 : ℝ) = -1.5 by norm_num]
  generalize 4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan)) = x at *
  generalize (2 : ℝ) ^ (-1.5 : ℝ) = y at *
  rw [abs_lt]; constructor <;> nlinarith

/-- Primer 4, korak 6: 12/8 = 1,5 in 2^(−1,5) ≈ 0,35 (na stotinko).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-preizkus
besedilo: »Preizkus: $\dfrac{t}{t_{1/2}} = 1{,}5$ in $2^{-1{,}5} \approx 0{,}35$.« -/
theorem primer4_preizkus : (12 / 8.0 : ℝ) = 1.5 ∧ |(2 : ℝ) ^ (-1.5 : ℝ) - 0.35| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  obtain ⟨⟨c, d⟩, -⟩ := meje_pol
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4, odgovor: obe števili brez vmesnega zaokroževanja (na dve mesti).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer4-odgovor
besedilo: »v vzorcu je $4{,}0\cdot10^{14}$ jeder, čez $12$ dni jih ostane $1{,}4\cdot10^{14}$.« -/
theorem primer4_odgovor : |4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan)) - 4.0 * 10 ^ 14| < 0.05 * 10 ^ 14 ∧
    |Nt (4.00 * 10 ^ 8 / (Real.log 2 / (8.0 * dan))) 8 12 - 1.4 * 10 ^ 14| < 0.05 * 10 ^ 14 := ⟨primer4_stevilo.2, primer4_ostane.2⟩

/-! ## Primer 5: helij -/

/-- Primer 5: energija, potrebna za razbitje helijevega jedra na 2 protona in 2 nevtrona, je Δm c² z Δm = 2m_p + 2m_n − m_He.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer5-obrazec
besedilo: »$\Delta m = 2m_p + 2m_n - m_\mathrm{He}$, nato $W_v = \Delta m \, c^2$« -/
theorem primer5_obrazec (mp mn mHe c W : ℝ) (h : mHe * c ^ 2 + W = 2 * (mp * c ^ 2) + 2 * (mn * c ^ 2)) : W = (2 * mp + 2 * mn - mHe) * c ^ 2 := by
  linarith

example := primer5_obrazec 1 1 3 1 1 (by norm_num)

/-- Primer 5, korak 1: vsota mas dveh protonov in dveh nevtronov.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer5-vsota
besedilo: »Helij-4 ima $2$ protona in $2$ nevtrona: $2 \cdot 1{,}00728 + 2 \cdot 1{,}00866 = 4{,}03188$ (v enotah u).« -/
theorem primer5_vsota (mp mn : ℝ) (hp : mp = 1.00728) (hn : mn = 1.00866) : 2 * mp + 2 * mn = 2 * 1.00728 + 2 * 1.00866 ∧ 2 * mp + 2 * mn = 4.03188 := by
  rw [hp, hn]; norm_num

example := primer5_vsota _ _ rfl rfl

/-- Primer 5, korak 2: masni primanjkljaj v u.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer5-primanjkljaj
besedilo: »Masni primanjkljaj: $4{,}03188 - 4{,}00151 = 0{,}03037$ (v enotah u).« -/
theorem primer5_primanjkljaj : (4.03188 - 4.00151 : ℝ) = 0.03037 ∧ (2 * 1.00728 + 2 * 1.00866 - 4.00151 : ℝ) = 0.03037 := by norm_num

/-- Primer 5, korak 3: masni primanjkljaj v kg (na tri mesta).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer5-kilogrami
besedilo: »V kilogramih: $\Delta m = 0{,}03037 \cdot 1{,}661\cdot10^{-27}\,\mathrm{kg} \approx 5{,}04\cdot10^{-29}\,\mathrm{kg}$.« -/
theorem primer5_kilogrami : |0.03037 * (1.661 * 10 ^ (-27 : ℤ)) - 5.04 * 10 ^ (-29 : ℤ)| < (0.005 * 10 ^ (-29 : ℤ) : ℝ) := by
  rw [abs_lt]; norm_num

/-- Primer 5 (premisli): vrednosti na zapisana mesta, iz zaokroženih korakov in brez vmesnega zaokroževanja; 28,4/4 je natanko 7,1.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#primer5-energija
besedilo: »$W_v = 5{,}04\cdot10^{-29}\,\mathrm{kg} \cdot (3{,}00\cdot10^{8}\,\mathrm{m/s})^2 \approx 4{,}54\cdot10^{-12}\,\mathrm{J}$. Delimo z $1{,}60\cdot10^{-19}\,\mathrm{J/eV}$ in dobimo $2{,}84\cdot10^{7}\,\mathrm{eV} \approx 28{,}4\,\mathrm{MeV}$. Na nukleon je to $28{,}4 / 4 = 7{,}1\,\mathrm{MeV}$, kar se ujema s stolpcem za He-4.« -/
theorem primer5_energija : |5.04 * 10 ^ (-29 : ℤ) * (3.00 * 10 ^ 8) ^ 2 - 4.54 * 10 ^ (-12 : ℤ)| < (0.005 * 10 ^ (-12 : ℤ) : ℝ) ∧
    |4.54 * 10 ^ (-12 : ℤ) / (1.60 * 10 ^ (-19 : ℤ)) - 2.84 * 10 ^ 7| < (0.005 * 10 ^ 7 : ℝ) ∧
    |(2 * 1.00728 + 2 * 1.00866 - 4.00151) * (1.661 * 10 ^ (-27 : ℤ)) * (3.00 * 10 ^ 8) ^ 2 / (1.60 * 10 ^ (-19 : ℤ)) / 10 ^ 6 - 28.4| < (0.05 : ℝ) ∧
    (28.4 / 4 : ℝ) = 7.1 := by
  simp only [abs_lt]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: po n razpolovnih časih ostane 1/2ⁿ (po dveh 1/4, ne 0) in ob nobenem času 0.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#napaka-nic-vec
besedilo: »V resnici razpade polovica *preostalih* jeder, zato ostane $1/2$, $1/4$, $1/8$ in nikoli točno nič. Vsak razpolovni čas deli z $2$, ne odšteva.« -/
theorem napaka_nic_vec (N0 T : ℝ) (h0 : 0 < N0) (hT : 0 < T) : (∀ t, Nt N0 T t - Nt N0 T (t + T) = Nt N0 T t / 2) ∧ Nt N0 T (1 * T) = N0 * (1 / 2) ∧
    Nt N0 T (2 * T) = N0 * (1 / 4) ∧ Nt N0 T (3 * T) = N0 * (1 / 8) ∧ (∀ t, Nt N0 T t ≠ 0) ∧ ∀ t, Nt N0 T (t + T) = Nt N0 T t / 2 := by
  have a := Nt_n N0 T hT.ne' 1
  have b := Nt_n N0 T hT.ne' 2
  have c := Nt_n N0 T hT.ne' 3
  norm_num at a b c
  refine ⟨fun t => by rw [Nt_pol N0 T t hT.ne']; ring, by rw [one_mul, a]; ring, by rw [b]; ring, by rw [c]; ring, fun t => ?_, fun t => Nt_pol N0 T t hT.ne'⟩
  have : 0 < Nt N0 T t := by unfold Nt; positivity
  exact this.ne'

example := napaka_nic_vec 1 1 one_pos one_pos

/-- Pogosta napaka: četrtina ostane natanko po dveh razpolovnih časih, po štirih je le šestnajstina.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#napaka-cetrtina
besedilo: »Ostala četrtina ne pomeni štirih razpolovnih časov, ampak dva, ker je $\tfrac14 = \left(\tfrac12\right)^2$« -/
theorem napaka_cetrtina (N0 T t : ℝ) (h0 : 0 < N0) (hT : 0 < T) : (1 / 4 : ℝ) = (1 / 2) ^ 2 ∧ (Nt N0 T t = N0 * (1 / 4) ↔ t = 2 * T) ∧
    Nt N0 T (4 * T) = N0 * (1 / 16) := by
  have a := starost N0 T t 2 h0 hT
  have b := Nt_n N0 T hT.ne' 4
  norm_num at a b
  exact ⟨by norm_num, by rw [← a]; ring_nf, by rw [b]; ring⟩

example := napaka_cetrtina 1 1 1 one_pos one_pos

/-- Pogosta napaka: vrstno število se pri α zmanjša za 2 in masno za 4; z Z − 4 se naboj ne ohrani.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#napaka-alfa
besedilo: »Vrstno število se zmanjša za $2$, masno za $4$. Napaka »$Z - 4$« da napačen element.« -/
theorem napaka_alfa (A Z : ℤ) : Ohrani [(A, Z)] [(A - 4, Z - 2), (4, 2)] ∧ ¬ Ohrani [(A, Z)] [(A - 4, Z - 4), (4, 2)] := by
  simp [Ohrani]; omega

/-- Pogosta napaka: manjša skupna masa produktov (Δm > 0) pomeni sproščeno energijo Δm c².
trditev: FIZ-SS-4/jedro-in-radioaktivnost#napaka-gorivo
besedilo: »zato imajo malo manjšo skupno maso. Ta razlika $\Delta m$ se sprosti kot energija $\Delta m \, c^2$.« -/
theorem napaka_gorivo (mpred mpo c W : ℝ) (hc : 0 < c) (h : mpred * c ^ 2 = mpo * c ^ 2 + W) : W = (mpred - mpo) * c ^ 2 ∧ (mpo < mpred ↔ 0 < W) := by
  have e : W = (mpred - mpo) * c ^ 2 := by linarith
  exact ⟨e, by rw [e, mul_pos_iff_of_pos_right (by positivity), sub_pos]⟩

example := napaka_gorivo 2 1 1 1 one_pos (by norm_num)

/-- Povzetek: spremembe A in Z pri α, β⁻ in γ; nevtron → proton + elektron ohrani oboje.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#povzetek-razpadi
besedilo: »Razpad $\alpha$: odleti ${}^{4}_{2}\mathrm{He}$, masno število $-4$, $Z - 2$. Razpad $\beta^-$: nevtron $\rightarrow$ proton + elektron, $Z + 1$. Sevanje $\gamma$: foton, jedro ostane isti element.« -/
theorem povzetek_razpadi (A Z A' Z' : ℤ) : (Ohrani [(A, Z)] [(A', Z'), (4, 2)] ↔ A' = A - 4 ∧ Z' = Z - 2) ∧ Ohrani [(1, 0)] [(1, 1), (0, -1)] ∧
    (Ohrani [(A, Z)] [(A', Z'), (0, -1)] ↔ A' = A ∧ Z' = Z + 1) ∧ (Ohrani [(A, Z)] [(A', Z'), (0, 0)] ↔ A' = A ∧ Z' = Z) :=
  ⟨razpad_alfa A Z A' Z', by simp [Ohrani], razpad_beta A Z A' Z', razpad_gama A Z A' Z'⟩

/-- Povzetek: po T ostane polovica jeder; število jeder in aktivnost padata po istem pravilu.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#povzetek-razpolovni
besedilo: »Razpolovni čas $t_{1/2}$: v tem času razpade polovica jeder. $N = N_0 \cdot 2^{-t/t_{1/2}}$, enako za aktivnost $A$ (enota Bq).« -/
theorem povzetek_razpolovni (N : ℝ → ℝ) (l T : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hT : 0 < T) (hpol : N T = N 0 / 2) (t : ℝ) :
    N 0 - N T = N 0 / 2 ∧ N t = N 0 * (2 : ℝ) ^ (-t / T) ∧ -deriv N t = -deriv N 0 * (2 : ℝ) ^ (-t / T) :=
  ⟨by rw [hpol]; ring, zakon_razpada N l T h h0 hT hpol t, (aktivnost_pada N l T h h0 hT hpol t).2⟩

example := povzetek_razpolovni (fun t => Real.exp (-1 * t)) 1 (Real.log 2) (prica 1) (by positivity) (Real.log_pos (by norm_num)) prica_pol 1

/-- Povzetek: r = r₀ ∛A je enakovredno r³ = r₀³ A.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#povzetek-polmer
besedilo: »Polmer jedra: $r = r_0 \sqrt[3]{A}$« -/
theorem povzetek_polmer (r r0 A : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ r0) (hA : 0 ≤ A) : r = r0 * A ^ (1 / 3 : ℝ) ↔ r ^ 3 = r0 ^ 3 * A := polmer r r0 A hr h0 hA

example := povzetek_polmer 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: vsi trije obrazci iz zakona razpada.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#povzetek-konstanta
besedilo: »Razpadna konstanta: $N = N_0 e^{-\lambda t}$, $\lambda = \ln 2 / t_{1/2}$, aktivnost $A = \lambda N$.« -/
theorem povzetek_konstanta (N : ℝ → ℝ) (l T : ℝ) (h : ∀ t, HasDerivAt N (-(l * N t)) t) (h0 : 0 < N 0) (hT : 0 < T) (hpol : N T = N 0 / 2) (t : ℝ) :
    N t = N 0 * Real.exp (-l * t) ∧ l = Real.log 2 / T ∧ -deriv N t = l * N t := by
  obtain ⟨a, b, c⟩ := primer4_obrazci N l T h h0 hT hpol t
  exact ⟨c, a, b⟩

example := povzetek_konstanta (fun t => Real.exp (-1 * t)) 1 (Real.log 2) (prica 1) (by positivity) (Real.log_pos (by norm_num)) prica_pol 1

/-- Povzetek: vezavna energija je Δm c²; pozitivna je natanko, ko je jedro lažje od svojih nukleonov.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#povzetek-vezavna
besedilo: »Masni primanjkljaj $\Delta m$ in vezavna energija $W_v = \Delta m \, c^2$« -/
theorem povzetek_vezavna (mj mnuk c W : ℝ) (hc : 0 < c) (h : mj * c ^ 2 + W = mnuk * c ^ 2) : W = (mnuk - mj) * c ^ 2 ∧ (mj < mnuk ↔ 0 < W) := by
  have e := (vezavna_energija mj mnuk c W).1 h
  exact ⟨e, by rw [e, mul_pos_iff_of_pos_right (by positivity), sub_pos]⟩

example := povzetek_vezavna 1 2 1 1 one_pos (by norm_num)

/-- Z analogijo: pri 64 kovancih, kjer vsak met v povprečju preživi polovica, je pričakovano število po treh metih 32, 16, 8.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kovanci
besedilo: »Po prvem metu ti ostane okoli $32$ kovancev, po drugem okoli $16$, po tretjem okoli $8$.« -/
theorem kovanci (K : ℕ → ℝ) (h0 : K 0 = 64) (h : ∀ n, K (n + 1) = K n * (1 / 2)) : K 1 = 32 ∧ K 2 = 16 ∧ K 3 = 8 := by
  have a := h 0; have b := h 1; have c := h 2
  norm_num at a b c
  rw [h0] at a; rw [a] at b; rw [b] at c
  rw [a, b, c]; norm_num

example := kovanci (fun n => 64 * (1 / 2) ^ n) (by norm_num) (fun n => by ring)

/-! ## Preveri se -/

/-- Kviz 1: razpad α masno število zmanjša za 4.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-alfa-masno
besedilo: »To velja: delec $\alpha$ odnese štiri nukleone.« -/
theorem kviz_alfa_masno (A Z A' Z' : ℤ) (h : Ohrani [(A, Z)] [(A', Z'), (4, 2)]) : A' = A - 4 := ((razpad_alfa A Z A' Z').1 h).1

example := kviz_alfa_masno 210 84 206 82 (by simp [Ohrani])

/-- Kviz 1: Z naraste za 1 pri β⁻, pri α se zmanjša za 2.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-vrstno
besedilo: »Vrstno število se poveča za $1$ pri razpadu $\beta^-$. Pri razpadu $\alpha$ se zmanjša za $2$.« -/
theorem kviz_vrstno (A Z A' Z' : ℤ) : (Ohrani [(A, Z)] [(A', Z'), (0, -1)] → Z' = Z + 1) ∧ (Ohrani [(A, Z)] [(A', Z'), (4, 2)] → Z' = Z - 2) :=
  ⟨fun h => ((razpad_beta A Z A' Z').1 h).2, fun h => ((razpad_alfa A Z A' Z').1 h).2⟩

example := (kviz_vrstno 14 6 14 7).1 (by simp [Ohrani])
example := (kviz_vrstno 210 84 206 82).2 (by simp [Ohrani])

/-- Kviz 2: odvzemanje polovice začetne vrednosti bi dalo 0, pravilno je 160.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-radon-nic
besedilo: »To dobiš, če misliš, da vsak razpolovni čas odvzame polovico začetne vrednosti. Razpade polovica preostalih jeder.« -/
theorem kviz_radon_nic : (640 - 640 / 2 - 640 / 2 : ℝ) = 0 ∧ Nt 640 3.8 7.6 = 160 ∧ Nt 640 3.8 3.8 - Nt 640 3.8 7.6 = Nt 640 3.8 3.8 / 2 := by
  have a := Nt_n 640 3.8 (by norm_num) 1
  have b := Nt_n 640 3.8 (by norm_num) 2
  norm_num at a b
  norm_num [a, b]

/-- Kviz 2: 320 je vrednost po enem razpolovnem času, minila pa sta dva.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-radon-en
besedilo: »To je stanje po enem razpolovnem času. Minila sta dva: $7{,}6 / 3{,}8 = 2$.« -/
theorem kviz_radon_en : Nt 640 3.8 3.8 = 320 ∧ (7.6 / 3.8 : ℝ) = 2 ∧ Nt 640 3.8 7.6 ≠ 320 := by
  have a := Nt_n 640 3.8 (by norm_num) 1
  have b := Nt_n 640 3.8 (by norm_num) 2
  norm_num at a b
  norm_num [a, b]

/-- Kviz 2: 480 je del, ki je izginil (tri četrtine).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-radon-izginil
besedilo: »$480 = 640 - 160$ je del, ki je v tem času izginil (tri četrtine)« -/
theorem kviz_radon_izginil : (480 : ℝ) = 640 - 160 ∧ 640 - Nt 640 3.8 7.6 = 480 ∧ (480 : ℝ) = 3 / 4 * 640 := by
  rw [kviz_radon_nic.2.1]; norm_num

/-- Kviz 2: 640 → 320 → 160 po dveh razpolovnih časih.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-radon
besedilo: »$7{,}6\,\mathrm{dni}$ sta dva razpolovna časa: $640 \rightarrow 320 \rightarrow 160$ klikov na minuto.« -/
theorem kviz_radon : (7.6 : ℝ) = 2 * 3.8 ∧ Nt 640 3.8 0 = 640 ∧ Nt 640 3.8 3.8 = 320 ∧ Nt 640 3.8 7.6 = 160 :=
  ⟨by norm_num, by simp [Nt], kviz_radon_en.1, kviz_radon_nic.2.1⟩

/-- Kviz 3: nevtron → proton + elektron: Z eden več, A enak.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-beta
besedilo: »Pri $\beta^-$ velja nevtron $\rightarrow$ proton + elektron. Protonov je eden več, masno število ostane enako.« -/
theorem kviz_beta (A Z A' Z' : ℤ) (h : Ohrani [(A, Z)] [(A', Z'), (0, -1)]) : Ohrani [(1, 0)] [(1, 1), (0, -1)] ∧ Z' = Z + 1 ∧ A' = A :=
  ⟨by simp [Ohrani], ((razpad_beta A Z A' Z').1 h).2, ((razpad_beta A Z A' Z').1 h).1⟩

example := kviz_beta 14 6 14 7 (by simp [Ohrani])

/-- Kviz 4: 4 od 16 je četrtina.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-les-cetrtina
besedilo: »$4/16 = 1/4$, to je res četrtina.« -/
theorem kviz_les_cetrtina (A A0 : ℝ) (h : A = 4) (h0 : A0 = 16) : A / A0 = 4 / 16 ∧ A / A0 = 1 / 4 := by rw [h, h0]; norm_num

example := kviz_les_cetrtina 4 16 rfl rfl

/-- Kviz 4: produkt 4 · 5730 = 22920 je izračunan prav, a aktivnost pade s 16 na 4 natanko po 11460 letih, zato 22920 ni starost.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-les-mnozenje
besedilo: »Množenje je pravilno, a z napačnim številom razpolovnih časov iz prejšnjega koraka.« -/
theorem kviz_les_mnozenje : (4 * 5730 : ℝ) = 22920 ∧ Nt 16 5730 22920 ≠ 4 := by
  have := starost 16 5730 22920 2 (by norm_num) (by norm_num)
  norm_num at this
  exact ⟨by norm_num, this⟩

/-- Kviz 4: četrtina pomeni dva razpolovna časa, les je star 11460 let.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-les
besedilo: »$\tfrac14 = \left(\tfrac12\right)^2$, torej sta minila dva razpolovna časa. Les je star $2 \cdot 5730 = 11460$ let.« -/
theorem kviz_les (t : ℝ) : (1 / 4 : ℝ) = (1 / 2) ^ 2 ∧ (Nt 16 5730 t = 4 ↔ t = 2 * 5730) ∧ (2 * 5730 : ℝ) = 11460 := by
  have := starost 16 5730 t 2 (by norm_num) (by norm_num)
  norm_num at this
  exact ⟨by norm_num, by rw [this]; norm_num, by norm_num⟩

/-- Kviz 6: 160 dobiš z deljenjem 400/2,5; pravilna vrednost po obrazcu je 70,7 (na desetinko).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-jod-deljenje
besedilo: »Aktivnosti ne deliš s številom razpolovnih časov. Vsak razpolovni čas jo razpolovi: $A = A_0 \cdot 2^{-t/t_{1/2}}$.« -/
theorem kviz_jod_deljenje (A0 T t : ℝ) (hT : T ≠ 0) : (400 / 2.5 : ℝ) = 160 ∧ |Nt 400 8 20 - 70.7| < 0.05 ∧ Nt 400 8 20 ≠ 160 ∧
    Nt A0 T t = A0 * (2 : ℝ) ^ (-t / T) ∧ Nt A0 T (t + T) = Nt A0 T t / 2 := by
  obtain ⟨-, c, d⟩ := meje_pol
  have e : Nt 400 8 20 = 400 * (2 : ℝ) ^ (-2.5 : ℝ) := by rw [Nt]; norm_num
  refine ⟨by norm_num, ?_, ?_, rfl, Nt_pol A0 T t hT⟩
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [e]; intro h; linarith

example := kviz_jod_deljenje 1 1 1 one_ne_zero

/-- Kviz 6: 100 je vrednost po dveh celih razpolovnih časih.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-jod-dva
besedilo: »Upoštevati moraš vseh $2{,}5$ razpolovnega časa, ne le dveh celih.« -/
theorem kviz_jod_dva : (20 / 8 : ℝ) = 2.5 ∧ Nt 400 8 (2 * 8) = 100 ∧ Nt 400 8 20 < 100 := by
  have b := Nt_n 400 8 (by norm_num) 2
  norm_num at b
  have c := (abs_lt.1 (kviz_jod_deljenje 1 1 1 one_ne_zero).2.1).2
  exact ⟨by norm_num, by norm_num [b], by linarith⟩

/-- Kviz 6: 50 je vrednost po treh razpolovnih časih.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-jod-tri
besedilo: »Minilo je $2{,}5$ razpolovnega časa, ne $3$.« -/
theorem kviz_jod_tri : (20 / 8 : ℝ) = 2.5 ∧ Nt 400 8 (3 * 8) = 50 ∧ 50 < Nt 400 8 20 := by
  have b := Nt_n 400 8 (by norm_num) 3
  norm_num at b
  have c := (abs_lt.1 (kviz_jod_deljenje 1 1 1 one_ne_zero).2.1).1
  exact ⟨by norm_num, by norm_num [b], by linarith⟩

/-- Kviz 6: 70,7 MBq (na desetinko).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-jod
besedilo: »$\dfrac{t}{t_{1/2}} = \dfrac{20}{8} = 2{,}5$, $A = 400\,\mathrm{MBq} \cdot 2^{-2{,}5} \approx 70{,}7\,\mathrm{MBq}$.« -/
theorem kviz_jod : (20 / 8 : ℝ) = 2.5 ∧ Nt 400 8 20 = 400 * (2 : ℝ) ^ (-2.5 : ℝ) ∧ |Nt 400 8 20 - 70.7| < 0.05 :=
  ⟨by norm_num, by rw [Nt]; norm_num, (kviz_jod_deljenje 1 1 1 one_ne_zero).2.1⟩

/-- En korak verige: α (true) ali β⁻ (false). -/
def korak (j : ℤ × ℤ) (alfa : Bool) : ℤ × ℤ := if alfa then (j.1 - 4, j.2 - 2) else (j.1, j.2 + 1)

/-- Jedro po poljubnem zaporedju razpadov α in β⁻ je odvisno le od njunih števil.
pomozno -/
theorem veriga (l : List Bool) (A Z : ℤ) : l.foldl korak (A, Z) = (A - 4 * l.count true, Z - 2 * l.count true + l.count false) := by
  induction l generalizing A Z with
  | nil => simp
  | cons b l ih => cases b <;> simp [korak, ih] <;> (try constructor) <;> ring

/-- Kviz 7: vsaka veriga od torija-232 do svinca-208 ima natanko 6 razpadov α.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-torij-alfa
besedilo: »To je število razpadov $\alpha$: $\dfrac{232 - 208}{4} = 6$« -/
theorem kviz_torij_alfa (l : List Bool) (h : l.foldl korak (232, 90) = (208, 82)) : ((232 - 208) / 4 : ℚ) = 6 ∧ l.count true = 6 := by
  rw [veriga, Prod.mk.injEq] at h
  exact ⟨by norm_num, by omega⟩

example := kviz_torij_alfa [true, true, true, true, true, true, false, false, false, false] (by decide)

/-- Kviz 7: razlika Z je 8, šest razpadov α bi Z zmanjšalo za 12.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-torij-razlika
besedilo: »Razlika vrstnih števil je $8$, a šest razpadov $\alpha$ zmanjša $Z$ za $12$. Razpadi $\beta^-$ ga povečajo nazaj.« -/
theorem kviz_torij_razlika (l : List Bool) (h : l.foldl korak (232, 90) = (208, 82)) :
    (90 - 82 : ℤ) = 8 ∧ 2 * l.count true = 12 ∧ (90 - 12 + l.count false : ℤ) = 82 := by
  rw [veriga, Prod.mk.injEq] at h
  exact ⟨by norm_num, by omega, by omega⟩

example := kviz_torij_razlika [true, true, true, true, true, true, false, false, false, false] (by decide)

/-- Kviz 7: veriga (v poljubnem vrstnem redu) pripelje do svinca-208 natanko tedaj, ko ima 6 razpadov α in 4 razpade β⁻.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-torij
besedilo: »Masno število se spremeni le pri $\alpha$: $\dfrac{232 - 208}{4} = 6$ razpadov $\alpha$, ki zmanjšajo $Z$ na $90 - 12 = 78$. Do $82$ manjkajo $4$, vsak $\beta^-$ poveča $Z$ za $1$: $4$ razpadi $\beta^-$.« -/
theorem kviz_torij (l : List Bool) : ((232 - 208) / 4 : ℚ) = 6 ∧ (90 - 2 * 6 : ℤ) = 78 ∧ (82 - 78 : ℤ) = 4 ∧
    (l.foldl korak (232, 90) = (208, 82) ↔ l.count true = 6 ∧ l.count false = 4) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [veriga, Prod.mk.injEq]; omega

/-- ∛27 = 3.
pomozno -/
theorem koren27 : (27 : ℝ) ^ (1 / 3 : ℝ) = 3 := ((koren3 3 27 (by norm_num) (by norm_num)).2 (by norm_num)).symm

/-- Kviz 8: brez korena dobiš 32,4, pravilno je 3,6.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-aluminij-mnozenje
besedilo: »Masno število si pomnožil z $r_0$ brez korena. Polmer raste s tretjim korenom iz $A$: $r = r_0 \sqrt[3]{A}$.« -/
theorem kviz_aluminij_mnozenje (r r0 A : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ r0) (hA : 0 ≤ A) : (1.2 * 27 : ℝ) = 32.4 ∧ 1.2 * (27 : ℝ) ^ (1 / 3 : ℝ) ≠ 32.4 ∧
    (r = r0 * A ^ (1 / 3 : ℝ) ↔ r ^ 3 = r0 ^ 3 * A) := by
  rw [koren27]; exact ⟨by norm_num, by norm_num, polmer r r0 A hr h0 hA⟩

example := kviz_aluminij_mnozenje 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 8: z deljenjem 27/3 dobiš 10,8; tretji koren iz 27 je 3.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-aluminij-deljenje
besedilo: »Masno število si delil s $3$. Potrebuješ tretji koren: $\sqrt[3]{27} = 3$.« -/
theorem kviz_aluminij_deljenje : (1.2 * (27 / 3) : ℝ) = 10.8 ∧ (27 : ℝ) ^ (1 / 3 : ℝ) = 3 ∧ 1.2 * (27 : ℝ) ^ (1 / 3 : ℝ) ≠ 10.8 := by
  rw [koren27]; norm_num

/-- Kviz 8: polmer jedra aluminija-27 je natanko 3,6 fm.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-aluminij
besedilo: »$r = r_0 \sqrt[3]{A} = 1{,}2\,\mathrm{fm} \cdot \sqrt[3]{27} = 1{,}2\,\mathrm{fm} \cdot 3 = 3{,}6\,\mathrm{fm}$.« -/
theorem kviz_aluminij : 1.2 * (27 : ℝ) ^ (1 / 3 : ℝ) = 1.2 * 3 ∧ (1.2 * 3 : ℝ) = 3.6 := by rw [koren27]; norm_num

/-- Aktivnost radona v kletnem zraku brez zaokroževanja.
pomozno -/
theorem radon_meje : 42 < Real.log 2 / (3.8 * dan) * (2.0 * 10 ^ 7) ∧ Real.log 2 / (3.8 * dan) * (2.0 * 10 ^ 7) < 42.4 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  unfold dan; constructor <;> norm_num <;> linarith

/-- Kviz 9: brez ln 2 dobiš 61 (na celo), pravilno je 42 (na celo).
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-klet-ln
besedilo: »Pozabil si na $\ln 2$: $\lambda = \dfrac{\ln 2}{t_{1/2}}$, ne $\dfrac{1}{t_{1/2}}$.« -/
theorem kviz_klet_ln : |1 / (3.8 * dan) * (2.0 * 10 ^ 7) - 61| < 0.5 ∧ |Real.log 2 / (3.8 * dan) * (2.0 * 10 ^ 7) - 42| < 0.5 := by
  refine ⟨by rw [abs_lt]; unfold dan; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [radon_meje.1, radon_meje.2]

/-- Kviz 9: z razpolovnim časom v dneh dobiš 3,6·10⁶ (na dve mesti), kar je 86 400-kratnik prave vrednosti v Bq.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-klet-dnevi
besedilo: »Razpolovni čas si pustil v dneh. Bq je razpad na sekundo, zato dneve pretvori v sekunde.« -/
theorem kviz_klet_dnevi : |Real.log 2 / 3.8 * (2.0 * 10 ^ 7) - 3.6 * 10 ^ 6| < 0.05 * 10 ^ 6 ∧
    Real.log 2 / 3.8 * (2.0 * 10 ^ 7) = dan * (Real.log 2 / (3.8 * dan) * (2.0 * 10 ^ 7)) := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  refine ⟨?_, by unfold dan; field_simp⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- Kviz 9: vrednosti na tri mesta, aktivnost 42 Bq (na celo), z zaokroženimi vrednostmi in brez zaokroževanja.
trditev: FIZ-SS-4/jedro-in-radioaktivnost#kviz-klet
besedilo: »$t_{1/2} = 3{,}8 \cdot 86\,400\,\mathrm{s} \approx 3{,}28\cdot10^{5}\,\mathrm{s}$, $\lambda = \dfrac{0{,}693}{3{,}28\cdot10^{5}\,\mathrm{s}} \approx 2{,}11\cdot10^{-6}\,\mathrm{s^{-1}}$, $A = \lambda N = 2{,}11\cdot10^{-6}\,\mathrm{s^{-1}} \cdot 2{,}0\cdot10^{7} \approx 42\,\mathrm{Bq}$.« -/
theorem kviz_klet : |3.8 * dan - 3.28 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ |0.693 / (3.28 * 10 ^ 5) - 2.11 * 10 ^ (-6 : ℤ)| < (0.005 * 10 ^ (-6 : ℤ) : ℝ) ∧
    |2.11 * 10 ^ (-6 : ℤ) * (2.0 * 10 ^ 7) - 42| < (0.5 : ℝ) ∧ |Real.log 2 / (3.8 * dan) * (2.0 * 10 ^ 7) - 42| < 0.5 := by
  refine ⟨by rw [abs_lt]; unfold dan; norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, kviz_klet_ln.2⟩

end Evklid.Lekcije.FIZ_SS_4.JedroInRadioaktivnost
