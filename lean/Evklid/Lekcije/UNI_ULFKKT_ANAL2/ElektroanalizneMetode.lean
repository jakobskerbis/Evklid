/-
vir: content/lessons/UNI-ULFKKT-ANAL2/elektroanalizne-metode.md
sha256: 88039688e1cd4815906ec30a1d89d9e1f631cc8a660de98283331b75a678f7b5
Model: količine so realna števila v enotah, ki jih navaja lekcija (V ali mV, mol/L ali mmol/L, mL); `lg` je desetiški logaritem, aktivnosti in koncentracije so pozitivne. Ohmov zakon, enakost elektrokemijskih potencialov v ravnotežju,
kemijski potencial μ° + RT ln a, topnostni produkt, Faradayev in Nikolski-Eisenmanov zakon so predpostavke; delilnik napetosti, Nernstova enačba, membranski potencial, naklon, napake in obrazci za umerjanje so izpeljani.
R = 8,314 J/(mol K), F = 96 485 C/mol. »≈« in zaokroženi »=« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: razvrstitev metod in elektrod, tabela membran, vrednosti referenčnih potencialov, da zakoni veljajo za resnične elektrode, difuzijski potencial, sestava in vloga TISAB, dvojni stik, vpliv temperature na pH vzorca,
pomen za bolnika, odstopanje 1,5 % od deklaracije (1472,5/1450 da 1,6 %), Güntelbergova enačba (vzeta kot dana), alkalna napaka, uporaba v stroki, risbe, skica, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 3000

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL2.ElektroanalizneMetode

open Real Set

/-! ## Orodje -/

/-- Desetiški logaritem. -/
noncomputable def lg (x : ℝ) : ℝ := Real.logb 10 x
/-- Splošna plinska konstanta. -/
noncomputable def Rp : ℝ := 8.314
/-- Faradayeva konstanta. -/
noncomputable def Fa : ℝ := 96485

/-- pomozno -/
theorem lg_sp {x : ℝ} (p : ℤ) (q : ℕ) (hx : 0 < x) (hq : 0 < q) (h : (10 : ℝ) ^ p < x ^ q) : (p : ℝ) / q < lg x := by
  have q0 : (0 : ℝ) < q := by exact_mod_cast hq
  rw [div_lt_iff₀ q0, lg, mul_comm, ← Real.logb_pow, Real.lt_logb_iff_rpow_lt (by norm_num) (by positivity), Real.rpow_intCast]; exact h
/-- pomozno -/
theorem lg_zg {x : ℝ} (p : ℤ) (q : ℕ) (hx : 0 < x) (hq : 0 < q) (h : x ^ q < (10 : ℝ) ^ p) : lg x < (p : ℝ) / q := by
  have q0 : (0 : ℝ) < q := by exact_mod_cast hq
  rw [lt_div_iff₀ q0, lg, mul_comm, ← Real.logb_pow, Real.logb_lt_iff_lt_rpow (by norm_num) (by positivity), Real.rpow_intCast]; exact h
/-- pomozno -/
theorem pot_sp {x y : ℝ} (hx : 0 < x) (h : lg x < y) : x < 10 ^ y := (Real.logb_lt_iff_lt_rpow (by norm_num) hx).1 h
/-- pomozno -/
theorem pot_zg {x y : ℝ} (hx : 0 < x) (h : y < lg x) : (10 : ℝ) ^ y < x := (Real.lt_logb_iff_rpow_lt (by norm_num) hx).1 h
/-- pomozno -/
theorem lg_pot (y : ℝ) : lg (10 ^ y) = y := Real.logb_rpow (by norm_num) (by norm_num)
/-- pomozno -/
theorem pot_lg {x : ℝ} (hx : 0 < x) : (10 : ℝ) ^ lg x = x := Real.rpow_logb (by norm_num) (by norm_num) hx
/-- pomozno -/
theorem lg_iff {x y : ℝ} (hx : 0 < x) : lg x = y ↔ x = 10 ^ y := ⟨fun h => by rw [← h, pot_lg hx], fun h => by rw [h, lg_pot]⟩
/-- pomozno -/
theorem lg_mul {x y : ℝ} (hx : 0 < x) (hy : 0 < y) : lg (x * y) = lg x + lg y := Real.logb_mul hx.ne' hy.ne'
/-- pomozno -/
theorem lg_div {x y : ℝ} (hx : 0 < x) (hy : 0 < y) : lg (x / y) = lg x - lg y := Real.logb_div hx.ne' hy.ne'
/-- pomozno -/
theorem lg_int (n : ℤ) : lg ((10 : ℝ) ^ n) = n := by rw [← Real.rpow_intCast, lg_pot]
/-- pomozno -/
theorem lg_lt {x y : ℝ} (hx : 0 < x) (hxy : x < y) : lg x < lg y := Real.logb_lt_logb (by norm_num) hx hxy
/-- pomozno -/
theorem ln_lg (x : ℝ) : log x = log 10 * lg x := by
  have : log 10 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  rw [lg, Real.logb]; field_simp

/-- pomozno -/
theorem ln10 : 2.30257 < log 10 ∧ log 10 < 2.30266 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have h1 : (485 : ℕ) * log 2 < (146 : ℕ) * log 10 := by rw [← Real.log_pow, ← Real.log_pow]; exact Real.log_lt_log (by norm_num) (by norm_num)
  have h2 : (59 : ℕ) * log 10 < (196 : ℕ) * log 2 := by rw [← Real.log_pow, ← Real.log_pow]; exact Real.log_lt_log (by norm_num) (by norm_num)
  push_cast at h1 h2
  constructor <;> norm_num at * <;> linarith

/-- Naklon elektrode RT ln 10/(zF) v voltih. -/
noncomputable def naklon (T z : ℝ) : ℝ := Rp * T * log 10 / (z * Fa)

/-- Naklon pri 25 °C, v milivoltih in v voltih, za z = 1.
pomozno -/
theorem naklon25 : 59.15 < naklon 298.15 1 * 1000 ∧ naklon 298.15 1 * 1000 < 59.165 := by
  obtain ⟨a, b⟩ := ln10
  have e : naklon 298.15 1 * 1000 = Rp * 298.15 / Fa * 1000 * log 10 := by unfold naklon; ring
  rw [e]; unfold Rp Fa
  constructor <;> norm_num at * <;> linarith

/-- pomozno -/
theorem naklon_z (T z : ℝ) : naklon T z = naklon T 1 / z := by unfold naklon Fa; rw [div_div]; ring_nf

/-! ## Blok 1: merjenje brez toka -/

/-- Delilnik napetosti: isti tok I teče skozi membrano in voltmeter (Ohmov zakon za vsakega), voltmeter pokaže padec na svojem uporu.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#delilnik
besedilo: »$$U = E\,\frac{R_\mathrm{v}}{R_\mathrm{v} + R_\mathrm{m}}$$« -/
theorem delilnik (E I Rm Rv U : ℝ) (hm : 0 < Rm) (hv : 0 < Rv) (h : E = I * Rm + I * Rv) (hU : U = I * Rv) : U = E * (Rv / (Rv + Rm)) := by
  have : 0 < Rv + Rm := by linarith
  rw [hU, h]; field_simp; ring
example := delilnik 21 1 1 20 20 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Uganka: 177 mV, 10 MΩ voltmetra in 200 MΩ membrane; multimeter zaokroži na 8 mV, izgubljenih je dobrih 95 %.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#uganka
besedilo: »z notranjo upornostjo $10\,\mathrm{M\Omega}$ in odčitamo $8\,\mathrm{mV}$« -/
theorem uganka (I U : ℝ) (h : 177 = I * 200 + I * 10) (hU : U = I * 10) : |U - 8| < 0.5 ∧ |(177 - U) / 177 * 100 - 95| < 0.5 := by
  rw [delilnik 177 I 200 10 U (by norm_num) (by norm_num) h hU, abs_lt, abs_lt]; norm_num
example := uganka (177 / 210) (1770 / 210) (by norm_num) (by norm_num)

/-- Odčitek multimetra in napaka delilnika pri pH-metru z vhodno upornostjo 10¹² Ω (membrana 2·10⁸ Ω).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#multimeter
besedilo: »Za multimeter: $177 \cdot 10/(10 + 200) = 8{,}4\,\mathrm{mV}$. Večina napetosti ostane na membrani. pH-meter ima zato vhodno upornost reda $10^{12}\,\Omega$ in napaka zaradi delilnika pade na okoli $0{,}02\,\%$« -/
theorem multimeter (I U I' U' E : ℝ) (hE : 0 < E) (h : 177 = I * 200 + I * 10) (hU : U = I * 10) (h' : E = I' * (200 * 10 ^ 6) + I' * 10 ^ 12) (hU' : U' = I' * 10 ^ 12) :
    U = 177 * 10 / (10 + 200) ∧ |U - 8.4| < 0.05 ∧ U < (177 - U) ∧ |(E - U') / E * 100 - 0.02| < 0.005 := by
  have a := delilnik 177 I 200 10 U (by norm_num) (by norm_num) h hU
  have b := delilnik E I' _ _ U' (by norm_num) (by norm_num) h' hU'
  have c : (E - U') / E = 1 - 10 ^ 12 / (10 ^ 12 + 200 * 10 ^ 6) := by rw [b]; field_simp
  rw [c, a, abs_lt, abs_lt]; norm_num
example := multimeter (177 / 210) (1770 / 210) 1 (10 ^ 12) (10 ^ 12 + 200 * 10 ^ 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Baterija 1,5 V z upornostjo pod 1 Ω: multimeter z 10 MΩ se zmoti za manj kot 0,2 μV.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#baterija
besedilo: »Da, saj je $R_\mathrm{v} \gg R_\mathrm{m}$.« -/
theorem baterija (I U Rm : ℝ) (hm : 0 < Rm) (hm1 : Rm < 1) (h : 1.5 = I * Rm + I * 10 ^ 7) (hU : U = I * 10 ^ 7) : |U - 1.5| < 2 * 10 ^ (-7 : ℤ) := by
  rw [delilnik 1.5 I Rm (10 ^ 7) U hm (by norm_num) h hU]
  have e : 1.5 * (10 ^ 7 / (10 ^ 7 + Rm)) - 1.5 = -(1.5 * Rm / (10 ^ 7 + Rm)) := by field_simp; ring
  rw [e, abs_neg, abs_of_pos (by positivity), div_lt_iff₀ (by positivity)]
  norm_num; linarith
example := baterija (1.5 / (10 ^ 7 + 0.5)) (1.5 / (10 ^ 7 + 0.5) * 10 ^ 7) 0.5 (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Bloka 2 in 3: Nernstova enačba -/

/-- Potencial elektrode druge vrste iz Nernstove enačbe za Ag⁺/Ag in topnostnega produkta a(Ag⁺)·a(Cl⁻) = K_sp; standardni potencial je E°(Ag) + s lg K_sp, naklon s je pri 25 °C 0,0592 V.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#referencna
besedilo: »$$E_{\mathrm{ref}} = E^\circ(\mathrm{AgCl/Ag}) - 0{,}0592\,\mathrm{V} \cdot \log a(\mathrm{Cl^-})$$« -/
theorem referencna (EAg s aAg aCl Ksp E : ℝ) (h1 : 0 < aAg) (h2 : 0 < aCl) (hK : aAg * aCl = Ksp) (hE : E = EAg + s * lg aAg) : E = (EAg + s * lg Ksp) - s * lg aCl ∧ |naklon 298.15 1 - 0.0592| < 0.00005 := by
  refine ⟨by rw [hE, ← hK, lg_mul h1 h2]; ring, ?_⟩
  have := naklon25
  rw [abs_lt]; constructor <;> norm_num at * <;> linarith
example := referencna 0.8 0.06 2 3 6 _ (by norm_num) (by norm_num) (by norm_num) rfl

/-- Elektroda druge vrste meri a(Cl⁻): pri stalnem K_sp aktivnost klorida natanko določa a(Ag⁺) in s tem potencial, večja aktivnost pomeni nižji potencial.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#druga-vrsta
besedilo: »**druga vrsta:** kovina s težko topno soljo, $\mathrm{Ag\,|\,AgCl}$, meri $a(\mathrm{Cl^-})$, ker klorid prek topnostnega produkta določa $a(\mathrm{Ag^+})$;« -/
theorem druga_vrsta (EAg s Ksp a b c d : ℝ) (hs : 0 < s) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (h1 : a * c = Ksp) (h2 : b * d = Ksp) : a = Ksp / c ∧ (c < d ↔ EAg + s * lg b < EAg + s * lg a) := by
  have e1 : a = Ksp / c := by rw [← h1]; field_simp
  refine ⟨e1, ?_⟩
  rw [(referencna EAg s a c Ksp _ ha hc h1 rfl).1, (referencna EAg s b d Ksp _ hb hd h2 rfl).1]
  have k : c < d ↔ lg c < lg d := (Real.logb_lt_logb_iff (by norm_num) hc hd).symm
  rw [k]
  constructor
  · intro q; nlinarith
  · intro q; by_contra r; push Not at r; nlinarith
example := druga_vrsta 0.8 0.06 6 3 2 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nernstova enačba: ravnotežje ox + z e⁻ ⇌ red z reakcijsko prosto energijo −zFE, standardna je −zFE°.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#nernst
besedilo: »$$E = E^\circ + \frac{RT}{zF}\ln\frac{a_\mathrm{ox}}{a_\mathrm{red}}$$« -/
theorem nernst (T z E E0 μo μr aox ared : ℝ) (hz : 0 < z) (ho : 0 < aox) (hr : 0 < ared) (h0 : μr - μo = -(z * Fa * E0))
    (h : (μr + Rp * T * log ared) - (μo + Rp * T * log aox) = -(z * Fa * E)) : E = E0 + Rp * T / (z * Fa) * log (aox / ared) := by
  have F0 : (0 : ℝ) < Fa := by unfold Fa; norm_num
  rw [Real.log_div ho.ne' hr.ne']
  have : z * Fa * E = z * Fa * E0 + Rp * T * (log aox - log ared) := by linarith
  have p : z * Fa ≠ 0 := by positivity
  apply mul_left_cancel₀ p
  rw [this]; field_simp
example := nernst 298 1 0 0 0 0 1 1 one_pos one_pos one_pos (by norm_num) (by norm_num)

/-- Pri enakem γ v vseh raztopinah elektroda sledi koncentraciji z istim naklonom; γ je le del konstante (c° = 1 mol/L).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#umeritev-c
besedilo: »Tedaj je $\gamma_i$ povsod približno enak, skrije se v konstanto in elektrodo smemo umeriti kar s koncentracijami.« -/
theorem umeritev_c (K S γ c : ℝ) (hγ : 0 < γ) (hc : 0 < c) : K + S * lg (γ * c / 1) = (K + S * lg γ) + S * lg c := by rw [div_one, lg_mul hγ hc]; ring
example := umeritev_c 100 59 0.75 0.01 (by norm_num) (by norm_num)

/-- Enaki aktivnosti Fe³⁺ in Fe²⁺.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#enaki-aktivnosti
besedilo: »Logaritem je $0$, torej $E^\circ = 0{,}77\,\mathrm{V}$.)« -/
theorem enaki_aktivnosti (T E E0 a b : ℝ) (hb : 0 < b) (hab : a = b) (h0 : E0 = 0.77) (h : E = E0 + Rp * T / (1 * Fa) * log (a / b)) : log (a / b) = 0 ∧ E = 0.77 := by
  have e : log (a / b) = 0 := by rw [hab, div_self hb.ne', Real.log_one]
  exact ⟨e, by rw [h, e, h0]; ring⟩
example := enaki_aktivnosti 298 _ _ 2 2 two_pos rfl rfl rfl

/-! ## Blok 4: ionoselektivna elektroda -/

/-- Na eni strani membrane: iz enakosti elektrokemijskih potencialov sledi razlika potencialov; konstanta (μ° − μₘ)/(z_i F) je za obe strani ista.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#stran-membrane
besedilo: »Od tod je $\varphi_\mathrm{m} - \varphi = \text{konst.} + \frac{RT}{z_iF}\ln a_i$« -/
theorem stran_membrane (T z μ0 μm φ φm a : ℝ) (hz : z ≠ 0) : μ0 + Rp * T * log a + z * Fa * φ = μm + z * Fa * φm ↔ φm - φ = (μ0 - μm) / (z * Fa) + Rp * T / (z * Fa) * log a := by
  have F0 : Fa ≠ 0 := by unfold Fa; norm_num
  constructor
  · intro h; field_simp; linarith
  · intro h
    have : z * Fa * (φm - φ) = (μ0 - μm) + Rp * T * log a := by rw [h]; field_simp
    linarith
example := stran_membrane 298 1 0 0 0 0 1 one_ne_zero

/-- Membranski potencial: enaka membrana (μₘ, φₘ) na obeh površinah, ravnotežje iona z nabojem z_i ≠ 0 na obeh.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#membranski
besedilo: »$$E_\mathrm{M} = \frac{RT}{z_iF}\ln\frac{a_i(\text{vzorec})}{a_i(\text{notri})}$$« -/
theorem membranski (T z μ0 μm φv φn φm av an EM : ℝ) (hz : z ≠ 0) (hv : 0 < av) (hn : 0 < an) (h1 : μ0 + Rp * T * log av + z * Fa * φv = μm + z * Fa * φm)
    (h2 : μ0 + Rp * T * log an + z * Fa * φn = μm + z * Fa * φm) (hE : EM = φn - φv) : EM = Rp * T / (z * Fa) * log (av / an) := by
  have e1 := (stran_membrane T z μ0 μm φv φm av hz).1 h1
  have e2 := (stran_membrane T z μ0 μm φn φm an hz).1 h2
  rw [hE, Real.log_div hv.ne' hn.ne']; linear_combination e1 - e2
/-- pomozno -/
theorem membrana_je (T z μ0 μm φm a : ℝ) (hz : z ≠ 0) : μ0 + Rp * T * log a + z * Fa * (φm - ((μ0 - μm) / (z * Fa) + Rp * T / (z * Fa) * log a)) = μm + z * Fa * φm :=
  (stran_membrane T z μ0 μm _ φm a hz).2 (by ring)
example := membranski 298 2 1 3 _ _ 5 2 3 _ two_ne_zero two_pos three_pos (membrana_je _ _ _ _ _ _ two_ne_zero) (membrana_je _ _ _ _ _ _ two_ne_zero) rfl

/-- Celotna napetost: membranski potencial in stalni prispevki E' (potencial referenčne in notranje elektrode); notranja aktivnost je stalna.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#odziv
besedilo: »$$E = K + S\log a_i$$« -/
theorem odziv (T z an E' : ℝ) (_hz : z ≠ 0) (hn : 0 < an) : ∃ K, ∀ a, 0 < a → E' + Rp * T / (z * Fa) * log (a / an) = K + naklon T z * lg a := by
  refine ⟨E' - naklon T z * lg an, fun a ha => ?_⟩
  rw [ln_lg, lg_div ha hn]; unfold naklon; ring
example := odziv 298 2 3 5 two_ne_zero three_pos

/-- Naklon je edini S, za katerega je RT/(z_i F)·ln a pri vseh aktivnostih enak S lg a (do konstante).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naklon-obrazec
besedilo: »$$S = \frac{RT\ln 10}{z_iF}$$« -/
theorem naklon_obrazec (T z S C : ℝ) (_hz : z ≠ 0) : (∀ a, 0 < a → Rp * T / (z * Fa) * log a = C + S * lg a) ↔ C = 0 ∧ S = Rp * T * log 10 / (z * Fa) := by
  constructor
  · intro h
    have h1 := h 1 one_pos
    have h2 := h 10 (by norm_num)
    have e : lg 10 = 1 := by have := lg_int 1; norm_num at this; exact this
    have e1 : lg 1 = 0 := by simp [lg]
    rw [e1, Real.log_one] at h1
    rw [e] at h2
    have c : C = 0 := by linarith
    exact ⟨c, by rw [c] at h2; linear_combination -h2⟩
  · rintro ⟨rfl, rfl⟩ a _
    rw [ln_lg]; ring
example := (naklon_obrazec 298 2 _ _ two_ne_zero).2 ⟨rfl, rfl⟩

/-- Nakloni pri 25 °C v mV; steklena elektroda (naboj 1, lg a(H⁺) = −pH).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naklon-25
besedilo: »**Naklon** $S$ je pri $25\,^\circ\mathrm{C}$ enak $59{,}2\,\mathrm{mV}/z_i$: za $\mathrm{Na^+}$ $+59{,}2$, za $\mathrm{Ca^{2+}}$ $+29{,}6$, za $\mathrm{F^-}$ $-59{,}2\,\mathrm{mV}$ na dekado aktivnosti. Za stekleno elektrodo je $\log a(\mathrm{H^+}) = -\mathrm{pH}$ in $E = K - 59{,}2\,\mathrm{mV} \cdot \mathrm{pH}$.« -/
theorem naklon_25 (K pH a : ℝ) (h : lg a = -pH) : |naklon 298.15 1 * 1000 - 59.2| < 0.05 ∧ (∀ z, naklon 298.15 z = naklon 298.15 1 / z) ∧ |naklon 298.15 2 * 1000 - 29.6| < 0.05 ∧ |naklon 298.15 (-1) * 1000 - (-59.2)| < 0.05 ∧
    K + naklon 298.15 1 * lg a = K - naklon 298.15 1 * pH := by
  have := naklon25
  refine ⟨?_, fun z => naklon_z _ z, ?_, ?_, by rw [h]; ring⟩
  · rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [naklon_z, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [naklon_z, abs_lt]; constructor <;> norm_num at * <;> linarith
example := naklon_25 400 4 (10 ^ (-4 : ℝ)) (lg_pot _)

/-- Fluorid v kislem: iz K_a = [H⁺][F⁻]/[HF] in ohranitve je pri pH = 2 prostega manj kot desetina, zato je pri negativnem naklonu napetost višja kot pri popolni disociaciji.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#fluorid-kislo
besedilo: »Pri $\mathrm{pH} = 2$ je večina fluorida v obliki $\mathrm{HF}$ ($\mathrm{p}K_\mathrm{a} \approx 3{,}2$), prostih ionov $\mathrm{F^-}$ je manj. Naklon je negativen, zato manjša aktivnost pomeni višjo napetost« -/
theorem fluorid_kislo (Ka H f hf c K S : ℝ) (h1 : 0 < f) (h2 : 0 < hf) (hc : f + hf = c) (hK : Ka * hf = H * f) (hKa : Ka = 10 ^ (-3.2 : ℝ)) (hH : H = 10 ^ (-2 : ℝ)) (hS : S < 0) : f < hf / 10 ∧ f < c ∧ K + S * lg c < K + S * lg f := by
  have e : H = 10 ^ (1.2 : ℝ) * Ka := by rw [hH, hKa, ← Real.rpow_add (by norm_num)]; norm_num
  have p : (10 : ℝ) < 10 ^ (1.2 : ℝ) := by
    have := Real.rpow_lt_rpow_of_exponent_lt (show (1 : ℝ) < 10 by norm_num) (show (1 : ℝ) < 1.2 by norm_num)
    rwa [Real.rpow_one] at this
  have Kp : 0 < Ka := by rw [hKa]; positivity
  have q : hf = 10 ^ (1.2 : ℝ) * f := by
    have : Ka * hf = Ka * (10 ^ (1.2 : ℝ) * f) := by rw [hK, e]; ring
    exact mul_left_cancel₀ Kp.ne' this
  have fc : f < c := by linarith
  refine ⟨by rw [q]; nlinarith, fc, ?_⟩
  have := lg_lt h1 fc
  nlinarith
example := fluorid_kislo (10 ^ (-3.2 : ℝ)) (10 ^ (-2 : ℝ)) 1 (10 ^ (1.2 : ℝ)) _ 0 (-59) one_pos (by positivity) rfl (by rw [mul_one, ← Real.rpow_add (by norm_num)]; norm_num) rfl rfl (by norm_num)

/-! ## Blok 5: selektivnost -/

/-- Enak prispevek motečega iona pri k = 10⁻³ zahteva natanko tisočkratno aktivnost.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#tisockrat
besedilo: »Za $k_{ij} = 10^{-3}$ je potrebna tisočkratna aktivnost motečega iona, da da enak prispevek kot analit.« -/
theorem tisockrat (k ai aj : ℝ) (hk : k = 10 ^ (-3 : ℤ)) : k * aj = ai ↔ aj = 1000 * ai := by
  rw [hk]; norm_num; constructor <;> intro h <;> linarith
example := tisockrat _ 1 1000 rfl

/-- Moteči ion napetost premakne enako kot povečanje aktivnosti analita za k·a_j.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#nikolski
besedilo: »$$E = K + S\log\left(a_i + k_{ij}a_j\right)$$« -/
theorem nikolski (K S ai aj k b : ℝ) (hS : S ≠ 0) (h1 : 0 < ai) (h2 : 0 < aj) (hk : 0 < k) (hb : 0 < b) : K + S * lg (ai + k * aj) = K + S * lg b ↔ b = ai + k * aj := by
  have p : 0 < ai + k * aj := by positivity
  constructor
  · intro h
    have : lg (ai + k * aj) = lg b := mul_left_cancel₀ hS (by linarith)
    rw [lg_iff p, pot_lg hb] at this; exact this.symm
  · rintro rfl; rfl
example := nikolski 0 59 1 2 0.5 2 (by norm_num) one_pos two_pos (by norm_num) two_pos

/-- Podaljška: poševni E = K + S lg a in vodoravni E = K + S lg(k a_j) se sekata natanko pri a = k a_j.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#meja-zaznave
besedilo: »**Meja zaznave** je aktivnost, pri kateri se sekata podaljška obeh ravnih delov krivulje.« -/
theorem meja_zaznave (K S a aj k : ℝ) (hS : S ≠ 0) (ha : 0 < a) (hj : 0 < aj) (hk : 0 < k) : K + S * lg a = K + S * lg (k * aj) ↔ a = k * aj := by
  have p : 0 < k * aj := by positivity
  constructor
  · intro h
    have : lg a = lg (k * aj) := mul_left_cancel₀ hS (by linarith)
    rwa [lg_iff ha, pot_lg p] at this
  · rintro rfl; rfl
example := meja_zaznave 400 59 1 2 0.5 (by norm_num) one_pos two_pos (by norm_num)

/-- Natrij v serumu: prispevek k·a_j in njegov delež (0,35 % je natančno).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#serum
besedilo: »Prispeva kot $0{,}014\,\mathrm{mmol/L}$ kalija, to je $0{,}35\,\%$« -/
theorem serum (k aK aNa : ℝ) (h1 : k = 10 ^ (-4 : ℤ)) (h2 : aK = 4) (h3 : aNa = 140) : k * aNa = 0.014 ∧ k * aNa / aK * 100 = 0.35 := by rw [h1, h2, h3]; norm_num
example := serum _ _ _ rfl rfl rfl

/-! ## Blok 6: napaka odčitka -/

/-- Aktivnost iz napetosti in njena občutljivost: relativna sprememba na enoto napetosti je ln 10/S pri vsaki aktivnosti.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#napaka-obrazec
besedilo: »$$\frac{\Delta a}{a} \approx \frac{\ln 10}{|S|}\,\Delta E$$« -/
theorem napaka_obrazec (K S E : ℝ) (hS : S ≠ 0) : (∀ a, 0 < a → (E = K + S * lg a ↔ a = 10 ^ ((E - K) / S))) ∧ HasDerivAt (fun E => (10 : ℝ) ^ ((E - K) / S)) (log 10 / S * 10 ^ ((E - K) / S)) E ∧
    |log 10 / S * 10 ^ ((E - K) / S)| / 10 ^ ((E - K) / S) = log 10 / |S| := by
  refine ⟨fun a ha => ?_, ?_, ?_⟩
  · rw [← lg_iff ha, eq_div_iff hS]; constructor <;> intro h <;> linarith
  · have := (((hasDerivAt_id' E).sub_const K).div_const S).const_rpow (a := 10) (by norm_num)
    exact this.congr_deriv (by ring)
  · have p : (0 : ℝ) < 10 ^ ((E - K) / S) := by positivity
    rw [abs_mul, abs_of_pos p, abs_div, abs_of_pos (Real.log_pos (by norm_num : (1 : ℝ) < 10))]; field_simp
example := napaka_obrazec 100 (-58) 120 (by norm_num)

/-- pomozno -/
theorem en_mv : |log 10 / 59.2 * 100 - 3.9| < 0.05 ∧ |log 10 / 29.6 * 100 - 7.8| < 0.05 := by
  obtain ⟨a, b⟩ := ln10
  rw [abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> norm_num at * <;> linarith

/-- Napaka 1 mV pri naklonih 59,2 in 29,6 mV; izraz ne vsebuje aktivnosti.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#napaka-1mv
besedilo: »Pri $1\,\mathrm{mV}$ je to približno $3{,}9\,\%$ za enovalentni in $7{,}8\,\%$ za dvovalentni ion. Napaka je **relativna**, enaka pri veliki in majhni aktivnosti, dokler smo na ravnem delu krivulje.« -/
theorem napaka_1mv : |log 10 / |(59.2 : ℝ)| * 1 * 100 - 3.9| < 0.05 ∧ |log 10 / |(29.6 : ℝ)| * 1 * 100 - 7.8| < 0.05 ∧
    ∀ K S E, S ≠ 0 → |deriv (fun E => (10 : ℝ) ^ ((E - K) / S)) E| / 10 ^ ((E - K) / S) = log 10 / |S| := by
  refine ⟨?_, ?_, fun K S E hS => ?_⟩
  · rw [mul_one, abs_of_pos (show (0 : ℝ) < 59.2 by norm_num)]; exact en_mv.1
  · rw [mul_one, abs_of_pos (show (0 : ℝ) < 29.6 by norm_num)]; exact en_mv.2
  · rw [(napaka_obrazec K S E hS).2.1.deriv]; exact (napaka_obrazec K S E hS).2.2
example := napaka_1mv.2.2 100 (-58) 120 (by norm_num)

/-- Povzetek na cele odstotke.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#povzetek-napaka
besedilo: »**Napaka** $1\,\mathrm{mV}$ pomeni približno $4\,\%$ pri enovalentnem in $8\,\%$ pri dvovalentnem ionu.« -/
theorem povzetek_napaka : |log 10 / 59.2 * 100 - 4| < 0.5 ∧ |log 10 / 29.6 * 100 - 8| < 0.5 := by
  obtain ⟨a, b⟩ := en_mv
  rw [abs_lt] at *; refine ⟨⟨?_, ?_⟩, ?_⟩
  · linarith
  · linarith
  · rw [abs_lt] at *; constructor <;> linarith

/-- Pri standardnem dodatku se K v razliki pokrajša: razlika je ista za vsak K.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#dodatek-brez-k
besedilo: »Pri standardnem dodatku iz razlike dveh napetosti $K$ odpade« -/
theorem dodatek_brez_k (S c c' : ℝ) (hc : 0 < c) (hc' : 0 < c') : ∀ K, (K + S * lg c') - (K + S * lg c) = S * lg (c' / c) := fun K => by rw [lg_div hc' hc]; ring
example := dodatek_brez_k (-58) 1 2 one_pos two_pos

/-! ## Primer 1 -/

/-- Dvotočkovna umeritev: naklon in pH iz premice skozi pufra 7,00 in 4,01.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer1-obrazca
besedilo: »$S_\mathrm{pH} = \dfrac{E_7 - E_4}{7{,}00 - 4{,}01}, \qquad \mathrm{pH}_x = 7{,}00 + \dfrac{E_x - E_7}{S_\mathrm{pH}}$« -/
theorem primer1_obrazca (K S E7 E4 Ex x : ℝ) (h7 : E7 = K + S * 7.00) (h4 : E4 = K + S * 4.01) (hx : Ex = K + S * x) (hS : S ≠ 0) : S = (E7 - E4) / (7.00 - 4.01) ∧ x = 7.00 + (Ex - E7) / S := by
  have p : (7.00 - 4.01 : ℝ) ≠ 0 := by norm_num
  generalize (7.00 : ℝ) = u at *
  generalize (4.01 : ℝ) = v at *
  refine ⟨by rw [h7, h4, eq_div_iff p]; ring, by rw [hx, h7]; field_simp; ring⟩
example := primer1_obrazca 400 (-59) _ _ _ 5 rfl rfl rfl (by norm_num)

/-- pomozno -/
theorem jogurt {K S : ℝ} (h7 : -1.5 = K + S * 7.00) (h4 : 171.5 = K + S * 4.01) : S = -173 / 2.99 := by norm_num at *; linarith
/-- Naklon.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer1-naklon
besedilo: »$S_\mathrm{pH} = \dfrac{-1{,}5 - 171{,}5}{2{,}99} = -57{,}86\,\mathrm{mV}$ na enoto pH.« -/
theorem primer1_naklon (K S : ℝ) (h7 : -1.5 = K + S * 7.00) (h4 : 171.5 = K + S * 4.01) : S = (-1.5 - 171.5) / 2.99 ∧ |S - (-57.86)| < 0.005 := by
  rw [jogurt h7 h4, abs_lt]; norm_num
example := primer1_naklon (-1.5 + 173 / 2.99 * 7) (-173 / 2.99) (by norm_num) (by norm_num)
/-- Delež teoretičnega naklona.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer1-delez
besedilo: »$57{,}86/59{,}2 = 0{,}977$, torej $97{,}7\,\%$« -/
theorem primer1_delez (K S : ℝ) (h7 : -1.5 = K + S * 7.00) (h4 : 171.5 = K + S * 4.01) : |57.86 / 59.2 - (0.977 : ℝ)| < 0.0005 ∧ |S / (-59.2) * 100 - 97.7| < 0.05 := by
  rw [jogurt h7 h4, abs_lt, abs_lt]; norm_num
example := primer1_delez (-1.5 + 173 / 2.99 * 7) (-173 / 2.99) (by norm_num) (by norm_num)
/-- pH jogurta z izmerjenim naklonom; leži med pufroma.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer1-ph
besedilo: »$\mathrm{pH}_x = 7{,}00 + \dfrac{143{,}0 + 1{,}5}{-57{,}86} = 4{,}50$« -/
theorem primer1_ph (K S x : ℝ) (h7 : -1.5 = K + S * 7.00) (h4 : 171.5 = K + S * 4.01) (hx : 143.0 = K + S * x) : |x - 4.50| < 0.005 ∧ |7.00 + (143.0 + 1.5) / (-57.86) - (4.50 : ℝ)| < 0.005 := by
  have s := jogurt h7 h4
  have e := (primer1_obrazca K S _ _ _ x h7 h4 hx (by rw [s]; norm_num)).2
  rw [e, s, abs_lt, abs_lt]; norm_num
example := primer1_ph (-1.5 + 173 / 2.99 * 7) (-173 / 2.99) (7 - 144.5 * 2.99 / 173) (by norm_num) (by norm_num) (by norm_num)
/-- Odgovor: vrednost je med pufroma.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer1-odgovor
besedilo: »jogurt ima $\mathrm{pH} = 4{,}50$. Vrednost leži med pufroma« -/
theorem primer1_odgovor (K S x : ℝ) (h7 : -1.5 = K + S * 7.00) (h4 : 171.5 = K + S * 4.01) (hx : 143.0 = K + S * x) : |x - 4.50| < 0.005 ∧ 4.01 < x ∧ x < 7.00 := by
  have := (primer1_ph K S x h7 h4 hx).1
  refine ⟨this, ?_, ?_⟩ <;> rw [abs_lt] at this <;> norm_num at * <;> linarith
example := primer1_odgovor (-1.5 + 173 / 2.99 * 7) (-173 / 2.99) (7 - 144.5 * 2.99 / 173) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Umeritvena premica E = K + S lg c skozi standarda.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-obrazca
besedilo: »$S = \dfrac{E_2 - E_1}{\log c_2 - \log c_1}, \qquad \log c_x = \log c_2 + \dfrac{E_x - E_2}{S}$« -/
theorem primer2_obrazca (K S E1 E2 Ex c1 c2 cx : ℝ) (h1 : E1 = K + S * lg c1) (h2 : E2 = K + S * lg c2) (hx : Ex = K + S * lg cx) (hS : S ≠ 0) (hc : lg c1 ≠ lg c2) : S = (E2 - E1) / (lg c2 - lg c1) ∧ lg cx = lg c2 + (Ex - E2) / S := by
  refine ⟨by rw [h1, h2, eq_div_iff (sub_ne_zero.2 hc.symm)]; ring, by rw [hx, h2]; field_simp; ring⟩
example := primer2_obrazca 100 (-58) _ _ _ (10 ^ (1 : ℝ)) (10 ^ (2 : ℝ)) 3 rfl rfl rfl (by norm_num) (by rw [lg_pot, lg_pot]; norm_num)

/-- pomozno -/
theorem fluorid {K S : ℝ} (h1 : 152.0 = K + S * lg (1.00 * 10 ^ (-5 : ℤ))) (h2 : 94.0 = K + S * lg (1.00 * 10 ^ (-4 : ℤ))) : S = -58 ∧ K = -138 := by
  have e1 : (1.00 : ℝ) * 10 ^ (-5 : ℤ) = 10 ^ (-5 : ℤ) := by norm_num
  have e2 : (1.00 : ℝ) * 10 ^ (-4 : ℤ) = 10 ^ (-4 : ℤ) := by norm_num
  rw [e1, lg_int] at h1; rw [e2, lg_int] at h2
  push_cast at h1 h2; norm_num at h1 h2
  constructor <;> linarith
/-- pomozno -/
theorem fluorid_je : (152.0 : ℝ) = -138 + (-58) * lg (1.00 * 10 ^ (-5 : ℤ)) ∧ (94.0 : ℝ) = -138 + (-58) * lg (1.00 * 10 ^ (-4 : ℤ)) := by
  have e1 : (1.00 : ℝ) * 10 ^ (-5 : ℤ) = 10 ^ (-5 : ℤ) := by norm_num
  have e2 : (1.00 : ℝ) * 10 ^ (-4 : ℤ) = 10 ^ (-4 : ℤ) := by norm_num
  rw [e1, e2, lg_int, lg_int]; push_cast; norm_num
/-- Naklon iz standardov, ki sta dekado narazen; predznak je negativen.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-naklon
besedilo: »Standarda sta natanko dekado narazen: $S = 94{,}0 - 152{,}0 = -58{,}0\,\mathrm{mV}$« -/
theorem primer2_naklon (K S : ℝ) (h1 : 152.0 = K + S * lg (1.00 * 10 ^ (-5 : ℤ))) (h2 : 94.0 = K + S * lg (1.00 * 10 ^ (-4 : ℤ))) : lg (1.00 * 10 ^ (-4 : ℤ)) - lg (1.00 * 10 ^ (-5 : ℤ)) = 1 ∧ S = 94.0 - 152.0 ∧ S = -58.0 ∧ S < 0 := by
  have a := (fluorid h1 h2).1
  have e1 : (1.00 : ℝ) * 10 ^ (-5 : ℤ) = 10 ^ (-5 : ℤ) := by norm_num
  have e2 : (1.00 : ℝ) * 10 ^ (-4 : ℤ) = 10 ^ (-4 : ℤ) := by norm_num
  rw [a, e1, e2, lg_int, lg_int]; push_cast; norm_num
example := primer2_naklon _ _ fluorid_je.1 fluorid_je.2
/-- Logaritem koncentracije vzorca.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-log
besedilo: »$\log c_x = -4 + \dfrac{117{,}5 - 94{,}0}{-58{,}0} = -4{,}405$.« -/
theorem primer2_log (K S c : ℝ) (h1 : 152.0 = K + S * lg (1.00 * 10 ^ (-5 : ℤ))) (h2 : 94.0 = K + S * lg (1.00 * 10 ^ (-4 : ℤ))) (hx : 117.5 = K + S * lg c) : lg c = -4 + (117.5 - 94.0) / (-58.0) ∧ |lg c - (-4.405)| < 0.0005 := by
  obtain ⟨a, b⟩ := fluorid h1 h2
  rw [a, b] at hx
  have e : lg c = -4 + (117.5 - 94.0) / (-58.0) := by norm_num at *; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
/-- pomozno -/
theorem vzorec_je : (117.5 : ℝ) = -138 + (-58) * lg (10 ^ (-(255.5 / 58) : ℝ)) := by rw [lg_pot]; norm_num
example := primer2_log _ _ _ fluorid_je.1 fluorid_je.2 vzorec_je

/-- Koncentracija iz zaokroženega logaritma −4,405.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-c
besedilo: »$c_x = 10^{-4{,}405} = 3{,}94 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem primer2_c (c : ℝ) (hc : 0 < c) (h : lg c = -4.405) : c = 10 ^ (-4.405 : ℝ) ∧ |c - 3.94 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) := by
  have e := (lg_iff hc).1 h
  have a := pot_sp (x := 3.935e-5) (y := -4.405) (by norm_num) ((lg_zg (-1229) 279 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num))
  have b := pot_zg (x := 3.945e-5) (y := -4.405) (by norm_num) (lt_trans (by norm_num) (lg_sp (-185) 42 (by norm_num) (by norm_num) (by norm_num)))
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer2_c _ (by positivity) (lg_pot _)
/-- Masna koncentracija in primerjava z mejo 1,5 mg/L, za vsak c z zaokroženo vrednostjo 3,94·10⁻⁵ mol/L.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-masna
besedilo: »$3{,}94 \cdot 10^{-5} \cdot 19{,}00 \cdot 1000 = 0{,}75\,\mathrm{mg/L}$.« -/
theorem primer2_masna (c γ : ℝ) (hc : |c - 3.94 * 10 ^ (-5 : ℤ)| < 0.01 * 10 ^ (-5 : ℤ)) (hγ : γ = c * 19.00 * 1000) : |3.94 * 10 ^ (-5 : ℤ) * 19.00 * 1000 - (0.75 : ℝ)| < 0.005 ∧ |γ - 0.75| < 0.005 ∧ γ < 1.5 := by
  rw [abs_lt] at hc
  rw [hγ, abs_lt, abs_lt]; norm_num at *; refine ⟨⟨?_, ?_⟩, ?_⟩ <;> linarith
example := primer2_masna (3.94 * 10 ^ (-5 : ℤ)) _ (by norm_num) rfl
/-- Odgovor iz izmerjenih napetosti (brez zaokroževanja vmes).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer2-odgovor
besedilo: »voda vsebuje približno $0{,}75\,\mathrm{mg/L}$ fluorida in ustreza meji.« -/
theorem primer2_odgovor (K S c : ℝ) (hc : 0 < c) (h1 : 152.0 = K + S * lg (1.00 * 10 ^ (-5 : ℤ))) (h2 : 94.0 = K + S * lg (1.00 * 10 ^ (-4 : ℤ))) (hx : 117.5 = K + S * lg c) : |c * 19.00 * 1000 - 0.75| < 0.005 ∧ c * 19.00 * 1000 < 1.5 := by
  have e := (primer2_log K S c h1 h2 hx).2
  rw [abs_lt] at e
  have a : 3.93e-5 < c := by
    by_contra q; push Not at q
    have w : lg (3.93e-5) < -4.4055 := (lg_zg (-630) 143 (by norm_num) (by norm_num) (by norm_num)).trans_le (by norm_num)
    have : lg c ≤ lg 3.93e-5 := by rcases q.eq_or_lt with r | r; exacts [by rw [r], (lg_lt hc r).le]
    linarith
  have b : c < 3.945e-5 := by
    by_contra q; push Not at q
    have w : -4.4045 < lg (3.945e-5) := lt_trans (by norm_num) (lg_sp (-207) 47 (by norm_num) (by norm_num) (by norm_num))
    have : lg 3.945e-5 ≤ lg c := by rcases q.eq_or_lt with r | r; exacts [by rw [r], (lg_lt (by norm_num) r).le]
    linarith
  rw [abs_lt]; norm_num at *; refine ⟨⟨?_, ?_⟩, ?_⟩ <;> linarith
example := primer2_odgovor _ _ _ (by positivity) fluorid_je.1 fluorid_je.2 vzorec_je

/-! ## Primer 3: standardni dodatek -/

/-- Napetosti pred dodatkom in po njem (prostornine se seštejejo, množina analita je vsota); K odpade.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-izpeljava
besedilo: »Pred dodatkom je $E_1 = K + S\log c_x$, po njem $E_2 = K + S\log\dfrac{c_xV_x + c_sV_s}{V_x + V_s}$. Pri odštevanju $K$ odpade« -/
theorem primer3_izpeljava (K S E1 E2 cx Vx cs Vs c2 : ℝ) (h1 : 0 < cx) (h2 : 0 < Vx) (h3 : 0 < cs) (h4 : 0 < Vs) (hc : c2 * (Vx + Vs) = cx * Vx + cs * Vs) (e1 : E1 = K + S * lg cx) (e2 : E2 = K + S * lg c2) :
    E2 = K + S * lg ((cx * Vx + cs * Vs) / (Vx + Vs)) ∧ E2 - E1 = S * lg ((cx * Vx + cs * Vs) / (cx * (Vx + Vs))) := by
  have p : c2 = (cx * Vx + cs * Vs) / (Vx + Vs) := by rw [← hc]; field_simp
  refine ⟨by rw [e2, p], ?_⟩
  rw [e2, e1, p, show (cx * Vx + cs * Vs) / (cx * (Vx + Vs)) = (cx * Vx + cs * Vs) / (Vx + Vs) / cx by field_simp, lg_div (by positivity) h1]; ring
example := primer3_izpeljava 100 (-58) _ _ 1 1 3 1 2 one_pos one_pos three_pos one_pos (by norm_num) rfl rfl

/-- Obrazec za standardni dodatek je enakovreden zvezi z r = 10^(ΔE/S).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-obrazec
besedilo: »$\Delta E = S\log\dfrac{c_xV_x + c_sV_s}{c_x(V_x + V_s)}$« -/
theorem primer3_obrazec (S dE cx Vx cs Vs : ℝ) (hS : S ≠ 0) (h1 : 0 < cx) (h2 : 0 < Vx) (h3 : 0 < cs) (h4 : 0 < Vs) : dE = S * lg ((cx * Vx + cs * Vs) / (cx * (Vx + Vs))) ↔ 10 ^ (dE / S) * cx * (Vx + Vs) = cx * Vx + cs * Vs := by
  have p : 0 < (cx * Vx + cs * Vs) / (cx * (Vx + Vs)) := by positivity
  have a : dE = S * lg ((cx * Vx + cs * Vs) / (cx * (Vx + Vs))) ↔ lg ((cx * Vx + cs * Vs) / (cx * (Vx + Vs))) = dE / S := by rw [eq_div_iff hS]; constructor <;> intro h <;> linarith
  rw [a, lg_iff p, div_eq_iff (by positivity)]; constructor <;> intro h <;> linarith
example := primer3_obrazec (-58) 0 1 1 1 1 (by norm_num) one_pos one_pos one_pos one_pos

/-- pomozno -/
theorem r_meje : 3.505 < (10 : ℝ) ^ (319 / 585 : ℝ) ∧ (10 : ℝ) ^ (319 / 585 : ℝ) < 3.515 := by
  constructor
  · exact pot_sp (by norm_num) ((lg_zg 67 123 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num))
  · exact pot_zg (by norm_num) (lt_trans (by norm_num) (lg_sp 6 11 (by norm_num) (by norm_num) (by norm_num)))
/-- Razmerje koncentracij.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-r
besedilo: »$r = 10^{31{,}9/58{,}5} = 3{,}51$.« -/
theorem primer3_r (dE S : ℝ) (h1 : dE = -31.9) (h2 : S = -58.5) : (10 : ℝ) ^ (dE / S) = 10 ^ (31.9 / 58.5 : ℝ) ∧ |(10 : ℝ) ^ (dE / S) - 3.51| < 0.005 := by
  have e : dE / S = 319 / 585 := by rw [h1, h2]; norm_num
  refine ⟨by rw [e]; norm_num, ?_⟩
  have := r_meje
  rw [e, abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer3_r _ _ rfl rfl

/-- Rešitev enačbe na c_x; imenovalec je pozitiven, ko je r > 1.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-cx
besedilo: »$$c_x = \frac{c_sV_s}{r(V_x + V_s) - V_x}$$« -/
theorem primer3_cx (r cx Vx cs Vs : ℝ) (hr : 1 ≤ r) (h2 : 0 < Vx) (h4 : 0 < Vs) : r * cx * (Vx + Vs) = cx * Vx + cs * Vs ↔ cx = cs * Vs / (r * (Vx + Vs) - Vx) := by
  have p : 0 < r * (Vx + Vs) - Vx := by nlinarith
  rw [eq_div_iff p.ne']; constructor <;> intro h <;> linarith
example := primer3_cx 2 1 1 3 1 (by norm_num) one_pos one_pos

/-- pomozno -/
theorem pasta {r cx : ℝ} (h1 : 1 ≤ r) (h : r * cx * (50.0 + 1.00) = cx * 50.0 + 0.0200 * 1.00) : cx = 0.0200 * 1.00 / (r * (50.0 + 1.00) - 50.0) :=
  (primer3_cx r cx 50.0 0.0200 1.00 h1 (by norm_num) (by norm_num)).1 h
/-- pomozno -/
theorem r_sp : 3.509 < (10 : ℝ) ^ (319 / 585 : ℝ) := pot_sp (by norm_num) ((lg_zg (187) 343 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num))
/-- Koncentracija v merjeni raztopini, z natančnim in zaokroženim r.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-stevilo
besedilo: »$c_x = \dfrac{0{,}0200 \cdot 1{,}00}{3{,}51 \cdot 51{,}0 - 50{,}0} = 1{,}55 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem primer3_stevilo (cx : ℝ) (h : 10 ^ (319 / 585 : ℝ) * cx * (50.0 + 1.00) = cx * 50.0 + 0.0200 * 1.00) :
    |cx - 1.55 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ |0.0200 * 1.00 / (3.51 * 51.0 - 50.0) - (1.55 * 10 ^ (-4 : ℤ) : ℝ)| < 0.005 * 10 ^ (-4 : ℤ) := by
  obtain ⟨a, b⟩ := r_meje
  refine ⟨?_, by rw [abs_lt]; norm_num⟩
  have a' := r_sp
  rw [pasta (by linarith) h, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num at *; linarith), div_lt_iff₀ (by norm_num at *; linarith)]
  constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem pasta_je {r : ℝ} (hr : 1 ≤ r) : r * (0.0200 * 1.00 / (r * (50.0 + 1.00) - 50.0)) * (50.0 + 1.00) = 0.0200 * 1.00 / (r * (50.0 + 1.00) - 50.0) * 50.0 + 0.0200 * 1.00 :=
  (primer3_cx r _ 50.0 0.0200 1.00 hr (by norm_num) (by norm_num)).2 rfl
example := primer3_stevilo _ (pasta_je (by linarith [r_meje.1]))
/-- Masa fluorida v bučki (račun z 1,55·10⁻⁴ je natančen).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-masa
besedilo: »$1{,}55 \cdot 10^{-4} \cdot 0{,}1000 \cdot 19{,}00 \cdot 1000 = 0{,}2945\,\mathrm{mg}$ fluorida.« -/
theorem primer3_masa (c V M m : ℝ) (h1 : c = 1.55 * 10 ^ (-4 : ℤ)) (h2 : V = 100.0 / 1000) (h3 : M = 19.00) (h : m = c * V * M * 1000) : m = 1.55 * 10 ^ (-4 : ℤ) * 0.1000 * 19.00 * 1000 ∧ m = 0.2945 := by
  rw [h, h1, h2, h3]; norm_num
example := primer3_masa _ _ _ _ rfl rfl rfl rfl
/-- Vsebnost v mg na kg paste.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-vsebnost
besedilo: »$0{,}2945/(0{,}2000 \cdot 10^{-3}) = 1{,}47 \cdot 10^3\,\mathrm{mg/kg}$.« -/
theorem primer3_vsebnost (w : ℝ) (h : w * (0.2000 * 10 ^ (-3 : ℤ)) = 0.2945) : w = 0.2945 / (0.2000 * 10 ^ (-3 : ℤ)) ∧ |w - 1.47 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) := by
  have e : w = 0.2945 / (0.2000 * 10 ^ (-3 : ℤ)) := by rw [← h]; field_simp
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := primer3_vsebnost 1472.5 (by norm_num)
/-- pomozno -/
theorem r_mv : 3.6 < (10 : ℝ) ^ (329 / 585 : ℝ) ∧ (10 : ℝ) ^ (309 / 585 : ℝ) < 3.4 :=
  ⟨pot_sp (by norm_num) ((lg_zg 14 25 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num)), pot_zg (by norm_num) (lt_trans (by norm_num) (lg_sp 9 17 (by norm_num) (by norm_num) (by norm_num)))⟩
/-- Sprememba ΔE za 1 mV v katerokoli smer (−32,9 oziroma −30,9 mV) spremeni rezultat za več kot 5 %.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer3-negotovost
besedilo: »Napaka $1\,\mathrm{mV}$ v $\Delta E$ bi rezultat spremenila za več kot $5\,\%$« -/
theorem primer3_negotovost (c c₁ c₂ : ℝ) (h : 10 ^ (319 / 585 : ℝ) * c * (50.0 + 1.00) = c * 50.0 + 0.0200 * 1.00) (h1 : 10 ^ (329 / 585 : ℝ) * c₁ * (50.0 + 1.00) = c₁ * 50.0 + 0.0200 * 1.00)
    (h2 : 10 ^ (309 / 585 : ℝ) * c₂ * (50.0 + 1.00) = c₂ * 50.0 + 0.0200 * 1.00) : c₁ < 0.95 * c ∧ 1.05 * c < c₂ := by
  obtain ⟨a, b⟩ := r_meje
  have a4 := r_sp
  have a1 : 3.65 < (10 : ℝ) ^ (329 / 585 : ℝ) := pot_sp (by norm_num) ((lg_zg (176) 313 (by norm_num) (by norm_num) (by norm_num)).trans_le (by norm_num))
  have a2 : (10 : ℝ) ^ (309 / 585 : ℝ) < 3.38 := pot_zg (by norm_num) (lt_trans (by norm_num) (lg_sp 37 70 (by norm_num) (by norm_num) (by norm_num)))
  have a3 : 1 ≤ (10 : ℝ) ^ (309 / 585 : ℝ) := Real.one_le_rpow (by norm_num) (by norm_num)
  have b3 : (10 : ℝ) ^ (319 / 585 : ℝ) < 3.512 := pot_zg (by norm_num) (lt_trans (by norm_num) (lg_sp 6 11 (by norm_num) (by norm_num) (by norm_num)))
  rw [pasta (by linarith) h, pasta (by linarith) h1, pasta a3 h2]
  have d0 : 0 < (10 : ℝ) ^ (309 / 585 : ℝ) * (50.0 + 1.00) - 50.0 := by norm_num at *; linarith
  have d1 : 0 < (10 : ℝ) ^ (319 / 585 : ℝ) * (50.0 + 1.00) - 50.0 := by norm_num at *; linarith
  have d2 : 0 < (10 : ℝ) ^ (329 / 585 : ℝ) * (50.0 + 1.00) - 50.0 := by norm_num at *; linarith
  constructor
  · rw [mul_div_assoc', div_lt_div_iff₀ d2 d1]; norm_num at *; linarith
  · rw [mul_div_assoc', div_lt_div_iff₀ d1 d0]; norm_num at *; linarith
example := primer3_negotovost _ _ _ (pasta_je (by linarith [r_meje.1])) (pasta_je (by linarith [r_mv.1])) (pasta_je (Real.one_le_rpow (by norm_num) (by norm_num)))

/-! ## Primer 4: natrij v kondenzatu -/

/-- Koncentracija natrija: 1,0 μg/L in 22,99 g/mol.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer4-c
besedilo: »$c(\mathrm{Na^+}) = 1{,}0 \cdot 10^{-6}/22{,}99 = 4{,}35 \cdot 10^{-8}\,\mathrm{mol/L}$.« -/
theorem primer4_c (c : ℝ) (h : c * 22.99 = 1.0 * 10 ^ (-6 : ℤ)) : c = 1.0 * 10 ^ (-6 : ℤ) / 22.99 ∧ |c - 4.35 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) := by
  have e : c = 1.0 * 10 ^ (-6 : ℤ) / 22.99 := by rw [← h]; field_simp
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := primer4_c (1.0 * 10 ^ (-6 : ℤ) / 22.99) (by norm_num)
/-- Prispevek H⁺ v oklepaju Nikolski-Eisenmanove enačbe je največ 5 % prispevka natrija natanko, ko je oklepaj največ 1,05-kratnik a(Na⁺).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer4-pogoj
besedilo: »$k_{\mathrm{Na,H}}\,a(\mathrm{H^+}) \le 0{,}05\,a(\mathrm{Na^+})$« -/
theorem primer4_pogoj (k H Na : ℝ) (hNa : 0 < Na) : k * H ≤ 0.05 * Na ↔ (k * H) / Na * 100 ≤ 5 ∧ Na + k * H ≤ 1.05 * Na := by
  rw [div_mul_eq_mul_div, div_le_iff₀ hNa]
  constructor
  · intro h; constructor <;> norm_num at * <;> linarith
  · rintro ⟨h, -⟩; norm_num at *; linarith
example := primer4_pogoj 20 1 1000 (by norm_num)
/-- Najmanjši pH z dovoljenim prispevkom je −lg 1,0875·10⁻¹⁰, torej 9,96.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#primer4-ph
besedilo: »$a(\mathrm{H^+}) \le \dfrac{0{,}05 \cdot 4{,}35 \cdot 10^{-8}}{20} = 1{,}09 \cdot 10^{-10}$, zato je $\mathrm{pH} \ge 9{,}96$, torej okoli $10$« -/
theorem primer4_ph (m : ℝ) (h : IsLeast {pH : ℝ | 20 * (10 : ℝ) ^ (-pH) ≤ 0.05 * (4.35 * (10 : ℝ) ^ (-8 : ℤ))} m) :
    (∀ H : ℝ, 20 * H ≤ 0.05 * (4.35 * 10 ^ (-8 : ℤ)) ↔ H ≤ 0.05 * (4.35 * 10 ^ (-8 : ℤ)) / 20) ∧ |0.05 * (4.35 * 10 ^ (-8 : ℤ)) / 20 - (1.09 * 10 ^ (-10 : ℤ) : ℝ)| < 0.005 * 10 ^ (-10 : ℤ) ∧ |m - 9.96| < 0.005 ∧ |m - 10| < 0.5 := by
  have s : {pH : ℝ | 20 * (10 : ℝ) ^ (-pH) ≤ 0.05 * (4.35 * (10 : ℝ) ^ (-8 : ℤ))} = Ici (-lg 1.0875e-10) := by
    ext x
    rw [Set.mem_ofPred_eq, mem_Ici]
    have : 20 * (10 : ℝ) ^ (-x) ≤ 0.05 * (4.35 * 10 ^ (-8 : ℤ)) ↔ (10 : ℝ) ^ (-x) ≤ 1.0875e-10 := by norm_num; constructor <;> intro h <;> linarith
    rw [this, ← Real.le_logb_iff_rpow_le (by norm_num) (by norm_num), lg]; constructor <;> intro h <;> linarith
  rw [s] at h
  have e : m = -lg 1.0875e-10 := h.unique isLeast_Ici
  have a := lg_sp (x := 1.0875e-10) (-279) 28 (by norm_num) (by norm_num) (by norm_num)
  have b := lg_zg (x := 1.0875e-10) (-229) 23 (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun H => by constructor <;> intro h <;> linarith, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [e, abs_lt] <;> constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem ph_je : IsLeast {pH : ℝ | 20 * (10 : ℝ) ^ (-pH) ≤ 0.05 * (4.35 * (10 : ℝ) ^ (-8 : ℤ))} (-lg 1.0875e-10) := by
  constructor
  · rw [Set.mem_ofPred_eq, neg_neg, pot_lg (by norm_num)]; norm_num
  · intro x hx
    rw [Set.mem_ofPred_eq] at hx
    have : (10 : ℝ) ^ (-x) ≤ 1.0875e-10 := by norm_num at hx ⊢; linarith
    rw [← Real.le_logb_iff_rpow_le (by norm_num) (by norm_num)] at this
    unfold lg; linarith
example := primer4_ph _ ph_je

/-! ## Pogoste napake -/

/-- Za katione (S > 0) višja napetost pomeni več analita, pri anionih (S < 0) manj.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#napaka-predznak
besedilo: »Drži za katione. Pri fluoridu, kloridu in nitratu je naklon negativen, zato višja napetost pomeni manj aniona« -/
theorem napaka_predznak (K S a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (0 < S → (K + S * lg a < K + S * lg b ↔ a < b)) ∧ (S < 0 → (K + S * lg a < K + S * lg b ↔ b < a)) := by
  have k : ∀ x y : ℝ, 0 < x → 0 < y → (x < y ↔ lg x < lg y) := fun x y hx hy => (Real.logb_lt_logb_iff (by norm_num) hx hy).symm
  constructor <;> intro hS
  · rw [k a b ha hb]; constructor
    · intro h; by_contra q; push Not at q; nlinarith
    · intro h; nlinarith
  · rw [k b a hb ha]; constructor
    · intro h; by_contra q; push Not at q; nlinarith
    · intro h; nlinarith
example := (napaka_predznak 0 59 1 2 one_pos two_pos).1 (by norm_num)
example := (napaka_predznak 0 (-59) 1 2 one_pos two_pos).2 (by norm_num)

/-- Dvakrat prevelik naklon da kvadratni koren pravega razmerja aktivnosti (59 je zaokroženo 2 · 29,6).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#napaka-koren
besedilo: »Kdor pri $\mathrm{Ca^{2+}}$ računa z $59$ namesto $29{,}6\,\mathrm{mV}$, dobi le koren pravega razmerja aktivnosti.« -/
theorem napaka_koren (S dE q q' : ℝ) (hS : S ≠ 0) (hq : 0 < q) (hq' : 0 < q') (h : dE = S * lg q) (h' : dE = (2 * S) * lg q') : q' = √q := by
  have e : lg q = lg q' + lg q' := mul_left_cancel₀ hS (by linarith)
  rw [← lg_mul hq' hq', lg_iff hq, pot_lg (by positivity)] at e
  rw [e, Real.sqrt_mul_self hq'.le]
example := napaka_koren 29.6 29.6 (10 ^ (1 : ℝ)) (10 ^ (1 / 2 : ℝ)) (by norm_num) (by positivity) (by positivity) (by rw [lg_pot]; ring) (by rw [lg_pot]; ring)

/-- Ena točka: za vsak naklon S obstaja natanko ena konstanta K, ki se ujema z meritvijo pufra.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#napaka-en-pufer
besedilo: »Ena točka popravi konstanto $K$, o naklonu ne pove ničesar« -/
theorem napaka_en_pufer (E x : ℝ) : ∀ S, ∃! K, E = K + S * x := fun S => ⟨E - S * x, by ring, fun K h => by linarith⟩

/-- Naklon v povzetku, predznak je predznak naboja.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#povzetek-naklon
besedilo: »**Naklon** pri $25\,^\circ\mathrm{C}$ je $S = 59{,}2\,\mathrm{mV}/z_i$, pri anionih negativen.« -/
theorem povzetek_naklon (z : ℝ) : naklon 298.15 z * 1000 = naklon 298.15 1 * 1000 / z ∧ |naklon 298.15 1 * 1000 - 59.2| < 0.05 ∧ (z < 0 → naklon 298.15 z < 0) := by
  have := naklon25
  refine ⟨by rw [naklon_z]; ring, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, fun h => ?_⟩
  rw [naklon_z]; exact div_neg_of_pos_of_neg (by linarith) h
example := (povzetek_naklon (-1)).2.2 (by norm_num)

/-! ## Naloga 1: natrij v plazmi -/

/-- pomozno -/
theorem lg16 : 0.20405 < lg 1.6 ∧ lg 1.6 < 0.20415 := ⟨lt_of_le_of_lt (by norm_num) (lg_sp 10 49 (by norm_num) (by norm_num) (by norm_num)), (lg_zg 69 338 (by norm_num) (by norm_num) (by norm_num)).trans_le (by norm_num)⟩
/-- Naklon iz dveh kalibratorjev.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-naklon
besedilo: »$S = \dfrac{31{,}8 - 20{,}0}{\log(160{,}0/100{,}0)} = \dfrac{11{,}8}{0{,}2041} = 57{,}8\,\mathrm{mV}$« -/
theorem naloga1_naklon (K S : ℝ) (h1 : 20.0 = K + S * lg 100.0) (h2 : 31.8 = K + S * lg 160.0) : S = (31.8 - 20.0) / lg (160.0 / 100.0) ∧ |lg (160.0 / 100.0) - 0.2041| < 0.00005 ∧ |11.8 / 0.2041 - (57.8 : ℝ)| < 0.05 ∧ |S - 57.8| < 0.05 := by
  have e : lg (160.0 / 100.0) = lg 1.6 := by norm_num
  have d := lg_div (x := 160.0) (y := 100.0) (by norm_num) (by norm_num)
  obtain ⟨a, b⟩ := lg16
  rw [e] at d ⊢
  have s : S * lg 1.6 = 31.8 - 20.0 := by rw [d]; linarith
  have p : 0 < lg 1.6 := by linarith
  have q : S = (31.8 - 20.0) / lg 1.6 := by rw [← s]; field_simp
  refine ⟨q, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, ?_⟩
  rw [q, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem plazma_je : (20.0 : ℝ) = (20 - 11.8 / lg 1.6 * lg 100.0) + 11.8 / lg 1.6 * lg 100.0 ∧ (31.8 : ℝ) = (20 - 11.8 / lg 1.6 * lg 100.0) + 11.8 / lg 1.6 * lg 160.0 := by
  have p : 0 < lg 1.6 := by linarith [lg16.1]
  have d := lg_div (x := 160.0) (y := 100.0) (by norm_num) (by norm_num)
  rw [show (160.0 / 100.0 : ℝ) = 1.6 by norm_num] at d
  refine ⟨by norm_num, ?_⟩
  have : lg 160.0 = lg 1.6 + lg 100.0 := by linarith
  rw [this]; field_simp; ring
example := naloga1_naklon _ _ plazma_je.1 plazma_je.2

/-- Koncentracija v vodi plazme z zaokroženima 57,8 in 0,178.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-voda
besedilo: »$\log\dfrac{c_x}{100{,}0} = \dfrac{30{,}3 - 20{,}0}{57{,}8} = 0{,}178$, zato je $c_x = 100{,}0 \cdot 10^{0{,}178} = 150{,}7\,\mathrm{mmol/L}$ vode« -/
theorem naloga1_voda (cx : ℝ) (hc : 0 < cx) (h : lg (cx / 100.0) = 0.178) : |(30.3 - 20.0) / 57.8 - (0.178 : ℝ)| < 0.0005 ∧ cx = 100.0 * 10 ^ (0.178 : ℝ) ∧ |cx - 150.7| < 0.05 := by
  have e : cx = 100.0 * 10 ^ (0.178 : ℝ) := by rw [← h, pot_lg (by positivity)]; field_simp
  have a := pot_sp (x := 1.5065) (y := 0.178) (by norm_num) ((lg_zg 55 309 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num))
  have b := pot_zg (x := 1.5075) (y := 0.178) (by norm_num) (lt_trans (by norm_num) (lg_sp 13 73 (by norm_num) (by norm_num) (by norm_num)))
  refine ⟨by rw [abs_lt]; norm_num, e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num at * <;> linarith
example := naloga1_voda (100.0 * 10 ^ (0.178 : ℝ)) (by positivity) (by rw [mul_div_cancel_left₀ _ (by norm_num), lg_pot])

/-- Ista koncentracija brez zaokroževanja: c_x = 100 · 1,6^(10,3/11,8).
pomozno -/
theorem voda_natancno {K S cx : ℝ} (hc : 0 < cx) (h1 : 20.0 = K + S * lg 100.0) (h2 : 31.8 = K + S * lg 160.0) (h3 : 30.3 = K + S * lg cx) : 150.65 < cx ∧ cx < 150.75 := by
  have d := lg_div (x := 160.0) (y := 100.0) (by norm_num) (by norm_num)
  rw [show (160.0 / 100.0 : ℝ) = 1.6 by norm_num] at d
  have s : S * lg 1.6 = 11.8 := by rw [d]; norm_num at *; linarith
  have t : S * lg (cx / 100) = 10.3 := by rw [lg_div hc (by norm_num), show (100 : ℝ) = 100.0 by norm_num]; norm_num at *; linarith
  have S0 : S ≠ 0 := by rintro rfl; norm_num at s
  have e : lg ((cx / 100) ^ 118) = lg (1.6 ^ 103) := by
    have : S * (118 * lg (cx / 100)) = S * (103 * lg 1.6) := by linear_combination 118 * t - 103 * s
    have := mul_left_cancel₀ S0 this
    unfold lg at *; rw [Real.logb_pow, Real.logb_pow]; push_cast; exact this
  rw [lg_iff (by positivity), pot_lg (by positivity)] at e
  constructor
  · have : (1.5065 : ℝ) ^ 118 < (cx / 100) ^ 118 := by rw [e]; norm_num
    have := lt_of_pow_lt_pow_left₀ 118 (by positivity) this
    norm_num at *; linarith
  · have : (cx / 100) ^ 118 < (1.5075 : ℝ) ^ 118 := by rw [e]; norm_num
    have := lt_of_pow_lt_pow_left₀ 118 (by norm_num) this
    norm_num at *; linarith
/-- pomozno -/
theorem plazma3_je : 0 < (10 : ℝ) ^ (lg 100.0 + 10.3 / 11.8 * lg 1.6) ∧ (30.3 : ℝ) = (20 - 11.8 / lg 1.6 * lg 100.0) + 11.8 / lg 1.6 * lg ((10 : ℝ) ^ (lg 100.0 + 10.3 / 11.8 * lg 1.6)) := by
  have p : 0 < lg 1.6 := by linarith [lg16.1]
  refine ⟨by positivity, ?_⟩
  rw [lg_pot]; field_simp; ring

/-- Preračun na liter normalne plazme (93 % vode).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-normalna
besedilo: »$0{,}93 \cdot 150{,}7 = 140\,\mathrm{mmol/L}$« -/
theorem naloga1_normalna (K S cx : ℝ) (hc : 0 < cx) (h1 : 20.0 = K + S * lg 100.0) (h2 : 31.8 = K + S * lg 160.0) (h3 : 30.3 = K + S * lg cx) : |0.93 * 150.7 - (140 : ℝ)| < 0.5 ∧ |0.93 * cx - 140| < 0.5 := by
  obtain ⟨a, b⟩ := voda_natancno hc h1 h2 h3
  rw [abs_lt, abs_lt]; norm_num at *; constructor <;> linarith
example := naloga1_normalna _ _ _ plazma3_je.1 plazma_je.1 plazma_je.2 plazma3_je.2
/-- Skupna koncentracija v plazmi z 80 % vode: množina v 0,80 L vode na 1 L plazme.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-mastna
besedilo: »Na liter mastne plazme je le $0{,}80\,\mathrm{L}$ vode, zato je skupna koncentracija $0{,}80 \cdot 150{,}7 = 121\,\mathrm{mmol/L}$.« -/
theorem naloga1_mastna (n V c : ℝ) (hV : 0 < V) (h : n = 150.7 * (0.80 * V)) (hc : c = n / V) : c = 0.80 * 150.7 ∧ |c - 121| < 0.5 := by
  have e : c = 0.80 * 150.7 := by rw [hc, h]; field_simp
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := naloga1_mastna _ 2 _ two_pos rfl rfl
/-- Napaka 0,2 mV pri naklonu 57,8 mV: razmerje odčitanih aktivnosti.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-napaka
besedilo: »Faktor napake: $10^{0{,}2/57{,}8} = 1{,}008$, torej $0{,}8\,\%$ oziroma okoli $1{,}1\,\mathrm{mmol/L}$.« -/
theorem naloga1_napaka (K E a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : E = K + 57.8 * lg a) (h2 : E + 0.2 = K + 57.8 * lg b) : b / a = 10 ^ (0.2 / 57.8 : ℝ) ∧ |b / a - 1.008| < 0.0005 ∧ |(b / a - 1) * 100 - 0.8| < 0.05 ∧ |140 * (b / a - 1) - 1.1| < 0.05 := by
  have e : b / a = 10 ^ (0.2 / 57.8 : ℝ) := by
    rw [← lg_iff (by positivity), lg_div hb ha, eq_div_iff (by norm_num)]; linarith
  have p := pot_sp (x := 1.0075) (y := 1 / 289) (by norm_num) ((lg_zg 1 289 (by norm_num) (by norm_num) (by norm_num)).trans_le (by norm_num))
  have q := pot_zg (x := 1.0082) (y := 1 / 289) (by norm_num) (lt_of_le_of_lt (by norm_num) (lg_sp 1 289 (by norm_num) (by norm_num) (by norm_num)))
  refine ⟨e, ?_⟩
  rw [e, show (0.2 / 57.8 : ℝ) = 1 / 289 by norm_num, abs_lt, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> norm_num at * <;> linarith
example := naloga1_napaka 0 0 (10 ^ (0 : ℝ)) (10 ^ (0.2 / 57.8 : ℝ)) (by positivity) (by positivity) (by rw [lg_pot]; norm_num) (by rw [lg_pot]; norm_num)
/-- Odgovor: obe metodi iz iste koncentracije v vodi.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga1-odgovor
besedilo: »neposredna metoda izpiše $140$, posredna $121\,\mathrm{mmol/L}$« -/
theorem naloga1_odgovor (K S cx : ℝ) (hc : 0 < cx) (h1 : 20.0 = K + S * lg 100.0) (h2 : 31.8 = K + S * lg 160.0) (h3 : 30.3 = K + S * lg cx) : |0.93 * cx - 140| < 0.5 ∧ |0.80 * cx - 121| < 0.5 := by
  obtain ⟨a, b⟩ := voda_natancno hc h1 h2 h3
  rw [abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> norm_num at * <;> linarith
example := naloga1_odgovor _ _ _ plazma3_je.1 plazma_je.1 plazma_je.2 plazma3_je.2

/-! ## Naloga 2 -/

/-- Zapis za vzorec in za notranjo raztopino z isto konstanto C.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-strani
besedilo: »Iz enakosti elektrokemijskih potencialov: $\varphi_\mathrm{m} - \varphi = \text{konst.} + \dfrac{RT}{z_iF}\ln a_i$ za vzorec in za notranjo raztopino.« -/
theorem naloga2_strani (T z μ0 μm φv φn φm av an : ℝ) (hz : z ≠ 0) (h1 : μ0 + Rp * T * log av + z * Fa * φv = μm + z * Fa * φm) (h2 : μ0 + Rp * T * log an + z * Fa * φn = μm + z * Fa * φm) :
    ∃ C, φm - φv = C + Rp * T / (z * Fa) * log av ∧ φm - φn = C + Rp * T / (z * Fa) * log an := ⟨_, (stran_membrane T z μ0 μm φv φm av hz).1 h1, (stran_membrane T z μ0 μm φn φm an hz).1 h2⟩
example := naloga2_strani 298 2 1 3 _ _ 5 2 3 two_ne_zero (membrana_je _ _ _ _ _ _ two_ne_zero) (membrana_je _ _ _ _ _ _ two_ne_zero)
/-- Odštevanje zapisov za obe strani.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-odstejemo
besedilo: »Odštejemo zapisa: $E_\mathrm{M} = \varphi_\text{notri} - \varphi_\text{vzorec} = \dfrac{RT}{z_iF}\ln\dfrac{a_i(\text{vzorec})}{a_i(\text{notri})}$.« -/
theorem naloga2_odstejemo (T z C φv φn φm av an : ℝ) (hv : 0 < av) (hn : 0 < an) (h1 : φm - φv = C + Rp * T / (z * Fa) * log av) (h2 : φm - φn = C + Rp * T / (z * Fa) * log an) : φn - φv = Rp * T / (z * Fa) * log (av / an) := by
  rw [Real.log_div hv.ne' hn.ne']; linear_combination h1 - h2
example := naloga2_odstejemo 298 2 1 (4 - Rp * 298 / (2 * Fa) * log 2) (4 - Rp * 298 / (2 * Fa) * log 3) 5 2 3 two_pos three_pos (by ring) (by ring)
/-- Prehod na desetiški logaritem pri stalni notranji aktivnosti.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-naklon
besedilo: »$\ln a = \ln 10 \cdot \log a$, zato je $S = \dfrac{RT\ln 10}{z_iF}$.« -/
theorem naloga2_naklon (T z a an : ℝ) (ha : 0 < a) (hn : 0 < an) : log a = log 10 * lg a ∧ Rp * T / (z * Fa) * log (a / an) = -(Rp * T / (z * Fa) * log an) + Rp * T * log 10 / (z * Fa) * lg a := by
  refine ⟨ln_lg a, ?_⟩
  rw [Real.log_div ha.ne' hn.ne', ln_lg a]; ring
example := naloga2_naklon 298 2 3 4 three_pos (by norm_num)
/-- Kalcij pri 37 °C.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-kalcij
besedilo: »$S = \dfrac{8{,}314 \cdot 310{,}15 \cdot 2{,}3026}{2 \cdot 96\,485} = 0{,}0308\,\mathrm{V}$, torej $30{,}8\,\mathrm{mV}$« -/
theorem naloga2_kalcij (T : ℝ) (hT : T = 37 + 273.15) : T = 310.15 ∧ |8.314 * 310.15 * 2.3026 / (2 * 96485) - (0.0308 : ℝ)| < 0.00005 ∧ |naklon T 2 - 0.0308| < 0.00005 ∧ |naklon T 2 * 1000 - 30.8| < 0.05 := by
  obtain ⟨a, b⟩ := ln10
  have t : T = 310.15 := by rw [hT]; norm_num
  have e : naklon T 2 = Rp * 310.15 / (2 * Fa) * log 10 := by rw [t]; unfold naklon; ring
  refine ⟨t, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [e, abs_lt] <;> unfold Rp Fa <;> constructor <;> norm_num at * <;> linarith
example := naloga2_kalcij _ rfl
/-- Odvod napetosti po aktivnosti.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-odvod
besedilo: »$E = K + \dfrac{S}{\ln 10}\ln a$ odvajamo: $\mathrm{d}E = \dfrac{S}{\ln 10} \cdot \dfrac{\mathrm{d}a}{a}$, torej $\dfrac{\Delta a}{a} \approx \dfrac{\ln 10}{|S|}\,\Delta E$.« -/
theorem naloga2_odvod (K S a : ℝ) (hS : S ≠ 0) (ha : 0 < a) : K + S * lg a = K + S / log 10 * log a ∧ HasDerivAt (fun a => K + S * lg a) (S / log 10 * (1 / a)) a ∧ ∀ dE da : ℝ, dE = S / log 10 * (da / a) → |da / a| = log 10 / |S| * |dE| := by
  have p := Real.log_pos (show (1 : ℝ) < 10 by norm_num)
  have e : ∀ a, K + S * lg a = K + S / log 10 * log a := fun a => by unfold lg Real.logb; ring
  refine ⟨e a, ?_, fun dE da h => ?_⟩
  · rw [show (fun a => K + S * lg a) = fun a => K + S / log 10 * log a from funext e, one_div]
    exact ((Real.hasDerivAt_log ha.ne').const_mul _).const_add K
  · rw [h, abs_mul, abs_div S, abs_of_pos p]
    have := abs_pos.2 hS
    field_simp
example := (naloga2_odvod 0 (-58) 2 (by norm_num) two_pos).2.2 _ 1 rfl
/-- Relativna napaka pri dani ΔE ni odvisna od aktivnosti, zato je razredčenje ne spremeni; blizu meje zaznave (moteči prispevek m = k a_j) ista ΔE pomeni večjo relativno napako, in to tem bolj, čim manjša je aktivnost.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga2-redcenje
besedilo: »V izrazu ni aktivnosti, zato je na linearnem delu napaka pri dani $\Delta E$ enaka pred razredčenjem in po njem. Preveliko razredčenje celo škodi: približamo se meji zaznave, kjer se krivulja izravna in ista $\Delta E$ pomeni večjo napako.« -/
theorem naloga2_redcenje (K S dE m : ℝ) (hS : S ≠ 0) (hm : 0 < m) : (∀ a b a' b', 0 < a → 0 < b → 0 < a' → 0 < b' → (K + S * lg a') - (K + S * lg a) = dE → (K + S * lg b') - (K + S * lg b) = dE → a' / a = b' / b) ∧
    (∀ a, 0 < a → HasDerivAt (fun a => K + S * lg (a + m)) (S / log 10 * (1 / (a + m))) a ∧ log 10 / |S| < 1 / a / |S / log 10 * (1 / (a + m))|) ∧ ∀ a b, 0 < b → b < a → 1 / a / |S / log 10 * (1 / (a + m))| < 1 / b / |S / log 10 * (1 / (b + m))| := by
  have p := Real.log_pos (show (1 : ℝ) < 10 by norm_num)
  have s := abs_pos.2 hS
  have f : ∀ a, 0 < a → 1 / a / |S / log 10 * (1 / (a + m))| = log 10 / |S| * (1 + m / a) := fun a ha => by
    rw [abs_mul, abs_div, abs_of_pos p, abs_of_pos (show 0 < 1 / (a + m) by positivity)]; field_simp
  refine ⟨fun a b a' b' ha hb ha' hb' h1 h2 => ?_, fun a ha => ⟨?_, ?_⟩, fun a b hb hab => ?_⟩
  · have e : lg (a' / a) = lg (b' / b) := by rw [lg_div ha' ha, lg_div hb' hb]; exact mul_left_cancel₀ hS (by linarith)
    rwa [lg_iff (by positivity), pot_lg (by positivity)] at e
  · have q := (naloga2_odvod K S (a + m) hS (by positivity)).2.1
    exact q.comp_add_const a m
  · rw [f a ha]; have : 0 < log 10 / |S| := by positivity
    have : 0 < m / a := by positivity
    nlinarith
  · rw [f a (hb.trans hab), f b hb]; gcongr
example := (naloga2_redcenje 0 59 0 1 (by norm_num) one_pos).1 1 2 1 2 one_pos two_pos one_pos two_pos (by ring) (by ring)
example := (naloga2_redcenje 0 59 0 1 (by norm_num) one_pos).2.1 1 one_pos
example := (naloga2_redcenje 0 59 0 1 (by norm_num) one_pos).2.2 2 1 one_pos (by norm_num)

/-! ## Naloga 3: titracija klorida -/

/-- Množina klorida je v ekvivalentni točki enaka množini dodanega srebra.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-mnozina
besedilo: »$n(\mathrm{Cl^-}) = 0{,}0200 \cdot 14{,}10 = 0{,}282\,\mathrm{mmol}$ (razmerje $1 : 1$).« -/
theorem naloga3_mnozina (nCl nAg : ℝ) (h : nCl = nAg) (hA : nAg = 0.0200 * 14.10) : nCl = 0.0200 * 14.10 ∧ nCl = 0.282 := by rw [h, hA]; norm_num
example := naloga3_mnozina _ _ rfl rfl
/-- Masna koncentracija v 100,0 mL vode.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-masna
besedilo: »$\gamma = \dfrac{0{,}282 \cdot 35{,}45}{0{,}1000} = 100\,\mathrm{mg/L}$.« -/
theorem naloga3_masna (γ n : ℝ) (hn : n = 0.0200 * 14.10) (h : γ * 0.1000 = n * 35.45) : γ = 0.282 * 35.45 / 0.1000 ∧ |γ - 100| < 0.5 := by
  have e : γ = 0.282 * 35.45 / 0.1000 := by rw [hn] at h; norm_num at *; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := naloga3_masna (0.282 * 35.45 / 0.1000) _ rfl (by norm_num)
/-- Napetost člena: srebrna elektroda minus referenčna.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-clen
besedilo: »$E = 0{,}799 + 0{,}0592\log[\mathrm{Ag^+}] - 0{,}197$ v voltih.« -/
theorem naloga3_clen (Em Er E Ag : ℝ) (h1 : Em = 0.799 + 0.0592 * lg Ag) (h2 : Er = 0.197) (h : E = Em - Er) : E = 0.799 + 0.0592 * lg Ag - 0.197 ∧ E = 0.602 + 0.0592 * lg Ag := by
  rw [h, h1, h2]; exact ⟨rfl, by ring⟩
example := naloga3_clen _ _ _ 1 rfl rfl rfl
/-- Klorid pri polovici titracije: ostanek množine v skupni prostornini (mmol/mL).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-polovica
besedilo: »ostane polovica klorida v $107{,}05\,\mathrm{mL}$: $[\mathrm{Cl^-}] = 0{,}141/107{,}05 = 1{,}317 \cdot 10^{-3}\,\mathrm{mol/L}$.« -/
theorem naloga3_polovica (V n c : ℝ) (hV : V = 7.05) (hn : n = 0.282 - 0.0200 * V) (hc : c * (100.0 + V) = n) : n = 0.282 / 2 ∧ 100.0 + V = 107.05 ∧ c = 0.141 / 107.05 ∧ |c - 1.317 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ) := by
  have e : c = 0.141 / 107.05 := by rw [hV] at hn hc; rw [hn] at hc; norm_num at *; linarith
  refine ⟨by rw [hn, hV]; norm_num, by rw [hV]; norm_num, e, by rw [e, abs_lt]; norm_num⟩
example := naloga3_polovica _ _ (0.141 / 107.05) rfl rfl (by norm_num)

/-- pomozno -/
theorem lgAg1 : -6.8645 < lg (1.8 * 10 ^ (-10 : ℤ) / (1.317 * 10 ^ (-3 : ℤ))) ∧ lg (1.8 * 10 ^ (-10 : ℤ) / (1.317 * 10 ^ (-3 : ℤ))) < -6.8635 :=
  ⟨lt_of_le_of_lt (by norm_num) (lg_sp (-405) 59 (by norm_num) (by norm_num) (by norm_num)), (lg_zg (-151) 22 (by norm_num) (by norm_num) (by norm_num)).trans_le (by norm_num)⟩
/-- Srebro iz topnostnega produkta in napetost.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-napetost1
besedilo: »$[\mathrm{Ag^+}] = \dfrac{1{,}8 \cdot 10^{-10}}{1{,}317 \cdot 10^{-3}} = 1{,}37 \cdot 10^{-7}\,\mathrm{mol/L}$, $E = 0{,}602 + 0{,}0592 \cdot (-6{,}864) = 0{,}196\,\mathrm{V}$.« -/
theorem naloga3_napetost1 (Ag E : ℝ) (h : Ag * (1.317 * 10 ^ (-3 : ℤ)) = 1.8 * 10 ^ (-10 : ℤ)) (hE : E = 0.602 + 0.0592 * lg Ag) :
    Ag = 1.8 * 10 ^ (-10 : ℤ) / (1.317 * 10 ^ (-3 : ℤ)) ∧ |Ag - 1.37 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧ |lg Ag - (-6.864)| < 0.0005 ∧ |0.602 + 0.0592 * (-6.864) - (0.196 : ℝ)| < 0.0005 ∧ |E - 0.196| < 0.0005 := by
  have e : Ag = 1.8 * 10 ^ (-10 : ℤ) / (1.317 * 10 ^ (-3 : ℤ)) := by rw [← h]; field_simp
  obtain ⟨a, b⟩ := lgAg1
  refine ⟨e, by rw [e, abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [hE, e, abs_lt]; constructor <;> linarith
example := naloga3_napetost1 (1.8 * 10 ^ (-10 : ℤ) / (1.317 * 10 ^ (-3 : ℤ))) _ (by norm_num) rfl
/-- Ekvivalentna točka: enaki koncentraciji, zmnožek je K_sp.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-ekvivalentna
besedilo: »je $[\mathrm{Ag^+}] = [\mathrm{Cl^-}] = \sqrt{1{,}8 \cdot 10^{-10}} = 1{,}34 \cdot 10^{-5}\,\mathrm{mol/L}$ in $E = 0{,}602 + 0{,}0592 \cdot (-4{,}872) = 0{,}314\,\mathrm{V}$.« -/
theorem naloga3_ekvivalentna (Ag Cl E : ℝ) (h0 : 0 < Ag) (h1 : Ag = Cl) (h2 : Ag * Cl = 1.8 * 10 ^ (-10 : ℤ)) (hE : E = 0.602 + 0.0592 * lg Ag) :
    Ag = √(1.8 * 10 ^ (-10 : ℤ)) ∧ |Ag - 1.34 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) ∧ |lg Ag - (-4.872)| < 0.0005 ∧ |0.602 + 0.0592 * (-4.872) - (0.314 : ℝ)| < 0.0005 ∧ |E - 0.314| < 0.0005 := by
  rw [← h1] at h2
  have l : lg Ag + lg Ag = lg (1.8 * 10 ^ (-10 : ℤ)) := by rw [← h2, lg_mul h0 h0]
  have a := lg_sp (x := 1.8 * 10 ^ (-10 : ℤ)) (-955) 98 (by norm_num) (by norm_num) (by norm_num)
  have b := lg_zg (x := 1.8 * 10 ^ (-10 : ℤ)) (-380) 39 (by norm_num) (by norm_num) (by norm_num)
  rw [← l] at a b
  refine ⟨by rw [← h2, Real.sqrt_mul_self h0.le], ?_, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [abs_lt]; constructor
    · by_contra q; push Not at q; norm_num at *; nlinarith
    · by_contra q; push Not at q; norm_num at *; nlinarith
  · rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [hE, abs_lt]; constructor <;> norm_num at * <;> linarith
example := naloga3_ekvivalentna (√(1.8 * 10 ^ (-10 : ℤ))) _ _ (by positivity) rfl (Real.mul_self_sqrt (by positivity)) rfl
/-- Prebitek srebra po ekvivalentni točki (raztapljanje AgCl je zanemarjeno).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#naloga3-prebitek
besedilo: »je v prebitku $0{,}0200 \cdot 1{,}00 = 0{,}0200\,\mathrm{mmol}$ $\mathrm{Ag^+}$ v $115{,}1\,\mathrm{mL}$: $[\mathrm{Ag^+}] = 1{,}74 \cdot 10^{-4}\,\mathrm{mol/L}$, $E = 0{,}602 + 0{,}0592 \cdot (-3{,}760) = 0{,}379\,\mathrm{V}$.« -/
theorem naloga3_prebitek (n Ag E : ℝ) (hn : n = 0.0200 * (15.10 - 14.10)) (h : Ag * (100.0 + 15.10) = n) (hE : E = 0.602 + 0.0592 * lg Ag) :
    n = 0.0200 ∧ |Ag - 1.74 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ |lg Ag - (-3.760)| < 0.0005 ∧ |0.602 + 0.0592 * (-3.760) - (0.379 : ℝ)| < 0.0005 ∧ |E - 0.379| < 0.0005 := by
  have e : Ag = 0.02 / 115.1 := by rw [hn] at h; norm_num at *; linarith
  have a := lg_sp (x := 0.02 / 115.1) (-361) 96 (by norm_num) (by norm_num) (by norm_num)
  have b := lg_zg (x := 0.02 / 115.1) (-94) 25 (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [hn]; norm_num, by rw [e, abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [e, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [hE, e, abs_lt]; constructor <;> norm_num at * <;> linarith
example := naloga3_prebitek _ (0.02 / 115.1) _ rfl (by norm_num) rfl

/-! ## Drugače -/

/-- En klin = ena dekada: napetost se spremeni za S, pri enovalentnem kationu za 59 mV, pri dvovalentnem za 30 mV, pri anionu pade.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#lestev
besedilo: »En klin je ena dekada aktivnosti: pri enovalentnem kationu se s vsakim klinom napetost dvigne za $59\,\mathrm{mV}$, pri dvovalentnem le za $30\,\mathrm{mV}$. Pri anionih se spuščaš.« -/
theorem lestev (K z a : ℝ) (ha : 0 < a) : (K + naklon 298.15 z * lg (10 * a)) - (K + naklon 298.15 z * lg a) = naklon 298.15 z ∧ |naklon 298.15 1 * 1000 - 59| < 0.5 ∧ |naklon 298.15 2 * 1000 - 30| < 0.5 ∧ (z < 0 → naklon 298.15 z < 0) := by
  have e : lg 10 = 1 := by have := lg_int 1; norm_num at this; exact this
  have := naklon25
  refine ⟨by rw [lg_mul (by norm_num) ha, e]; ring, ?_, ?_, fun h => ?_⟩
  · rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [naklon_z, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [naklon_z]; exact div_neg_of_pos_of_neg (by linarith) h
example := lestev 0 (-1) 2 two_pos
example := (lestev 0 (-1) 2 two_pos).2.2.2 (by norm_num)

/-- Karl Fischer: za vsak I₂ stečeta dva elektrona (q = 2F n), I₂ in voda reagirata 1 : 1. Naboj 0,932 C in M = 18,015 g/mol dasta 87,0 μg, v 4,35 g olja 20 mg/kg.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#karl-fischer
besedilo: »jod nastaja z elektrolizo in reagira z vodo v razmerju $1 : 1$, zato je $m(\mathrm{H_2O}) = qM/(2F)$. Naboj $0{,}932\,\mathrm{C}$ za $4{,}35\,\mathrm{g}$ olja pomeni $87{,}0\,\mathrm{\mu g}$ vode, to je $20\,\mathrm{mg/kg}$« -/
theorem karl_fischer (q M nI nW m : ℝ) (h1 : q = 2 * Fa * nI) (h2 : nW = nI) (h3 : m = nW * M) (hq : q = 0.932) (hM : M = 18.015) : m = q * M / (2 * Fa) ∧ |m * 10 ^ 6 - 87.0| < 0.05 ∧ |m * 1000 / (4.35 / 1000) - 20| < 0.5 := by
  have F0 : Fa ≠ 0 := by unfold Fa; norm_num
  have e : m = q * M / (2 * Fa) := by rw [h3, h2, h1]; field_simp
  refine ⟨e, ?_, ?_⟩ <;> rw [e, hq, hM, abs_lt] <;> unfold Fa <;> norm_num
example := karl_fischer _ _ (0.932 / (2 * Fa)) _ _ (by unfold Fa; norm_num) rfl rfl rfl rfl

/-- Güntelbergova enačba pri I = 0,10 in z = ±1; vzorec z γ = 1, umerjen s takimi standardi, kaže 1/γ-krat preveč (zgornja meja za γ ≤ 1).
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#guntelberg
besedilo: »Pri $I_\mathrm{c} = 0{,}10$ in $z_i = \pm 1$ dobimo $\gamma_i = 0{,}75$. Vzorec brez dodanega elektrolita, umerjen s standardi pri $I_\mathrm{c} = 0{,}10$, bi zato kazal do $33\,\%$ preveč.« -/
theorem guntelberg (z γ : ℝ) (hz : z = 1 ∨ z = -1) (hγ : 0 < γ) (h : lg γ = -0.51 * z ^ 2 * (√0.10 / (1 + √0.10))) : |γ - 0.75| < 0.005 ∧ |(1 / γ - 1) * 100 - 33| < 0.5 ∧
    ∀ g c c' K S : ℝ, S ≠ 0 → 0 < g → g ≤ 1 → 0 < c → 0 < c' → K + S * lg (g * c) = K + S * lg (γ * c') → c' = g / γ * c ∧ c' ≤ 1 / γ * c := by
  have z2 : z ^ 2 = 1 := by rcases hz with rfl | rfl <;> norm_num
  have s1 : 0.3162 < √0.10 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √0.10 < 0.3163 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have p : 0 < 1 + √0.10 := by linarith
  have y1 : 0.2402 < √0.10 / (1 + √0.10) := by rw [lt_div_iff₀ p]; linarith
  have y2 : √0.10 / (1 + √0.10) < 0.2404 := by rw [div_lt_iff₀ p]; linarith
  rw [z2] at h
  have e := (lg_iff hγ).1 h
  have a : 0.7515 < γ := by
    rw [e]; exact pot_sp (by norm_num) ((lg_zg (-31) 250 (by norm_num) (by norm_num) (by norm_num)).trans (by norm_num at *; linarith))
  have b : γ < 0.7547 := by
    rw [e]; exact pot_zg (by norm_num) (lt_trans (by norm_num at *; linarith) (lg_sp (-6) 49 (by norm_num) (by norm_num) (by norm_num)))
  refine ⟨by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, ?_, fun g c c' K S hS hg hg1 hc hc' q => ?_⟩
  · have r : (1 / γ - 1) * 100 = (100 - 100 * γ) / γ := by field_simp
    rw [r, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hγ, div_lt_iff₀ hγ]; constructor <;> norm_num at * <;> linarith
  · have l : lg (g * c) = lg (γ * c') := mul_left_cancel₀ hS (by linarith)
    rw [lg_iff (by positivity), pot_lg (by positivity)] at l
    have w : c' = g / γ * c := by field_simp; linarith
    exact ⟨w, by rw [w]; gcongr⟩
/-- pomozno -/
theorem gunt_je : lg ((10 : ℝ) ^ (-0.51 * (1 : ℝ) ^ 2 * (√0.10 / (1 + √0.10)))) = -0.51 * (1 : ℝ) ^ 2 * (√0.10 / (1 + √0.10)) := lg_pot _
example := (guntelberg 1 _ (Or.inl rfl) (by positivity) gunt_je).2.2 _ 2 2 0 1 one_ne_zero (by positivity) (Real.rpow_le_one_of_one_le_of_nonpos (by norm_num) (by rw [neg_mul, neg_mul, neg_nonpos]; positivity)) two_pos two_pos rfl

/-- Pri različnih nabojih: pri z_i = z_j nastane oblika za enaka naboja, brez analita pa je naklon elektrode naklon za moteči ion.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#razlicna-naboja
besedilo: »$E = K + S\log\left(a_i + k_{ij}a_j^{z_i/z_j}\right)$« -/
theorem razlicna_naboja (K T zi zj ai aj k : ℝ) (hi : zi ≠ 0) (hj : zj ≠ 0) (ha : 0 < aj) (hk : 0 < k) : (zi = zj → K + naklon T zi * lg (ai + k * aj ^ (zi / zj)) = K + naklon T zi * lg (ai + k * aj)) ∧
    K + naklon T zi * lg (0 + k * aj ^ (zi / zj)) = (K + naklon T zi * lg k) + naklon T zj * lg aj := by
  constructor
  · rintro rfl; rw [div_self hi, Real.rpow_one]
  · have F0 : Fa ≠ 0 := by unfold Fa; norm_num
    have e : lg (aj ^ (zi / zj)) = zi / zj * lg aj := Real.logb_rpow_eq_mul_logb_of_pos ha
    rw [zero_add, lg_mul hk (by positivity), e]; unfold naklon; field_simp; ring
example := razlicna_naboja 0 298 1 2 3 4 0.1 one_ne_zero two_ne_zero (by norm_num) (by norm_num)
example := (razlicna_naboja 0 298 2 2 3 4 0.1 two_ne_zero two_ne_zero (by norm_num) (by norm_num)).1 rfl

/-! ## Preveri se -/

/-- Zveza z lg c je linearna, ko je a = γc s stalnim γ.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-linearna
besedilo: »Pri stalni ionski moči je $a_i$ sorazmerna s $c_i$, zato je linearna tudi zveza z $\log c_i$« -/
theorem kviz_linearna (K S γ : ℝ) (hγ : 0 < γ) : ∃ K', ∀ c, 0 < c → K + S * lg (γ * c) = K' + S * lg c := ⟨K + S * lg γ, fun c hc => by rw [lg_mul hγ hc]; ring⟩
example := kviz_linearna 0 59 0.75 (by norm_num)

/-- Desetkrat večja koncentracija prišteje S; desetkratna napetost bi nastala le v posebnem primeru 9(K + S lg c) = S.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-desetkrat
besedilo: »Desetkrat večja koncentracija ne da desetkrat večje napetosti.« -/
theorem kviz_desetkrat (K S c : ℝ) (hc : 0 < c) : K + S * lg (10 * c) = (K + S * lg c) + S ∧ (K + S * lg (10 * c) = 10 * (K + S * lg c) ↔ 9 * (K + S * lg c) = S) := by
  have e : lg 10 = 1 := by have := lg_int 1; norm_num at this; exact this
  have q : K + S * lg (10 * c) = (K + S * lg c) + S := by rw [lg_mul (by norm_num) hc, e]; ring
  refine ⟨q, ?_⟩
  rw [q]; constructor <;> intro h <;> linarith
example := kviz_desetkrat 0 59 2 two_pos

/-- Klorid v 50,0 mL vode, ekvivalentna točka pri 12,0 mL.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-klorid
besedilo: »$n(\mathrm{Cl^-}) = 0{,}0200 \cdot 12{,}0 = 0{,}240\,\mathrm{mmol}$, $c = 0{,}240/50{,}0 = 0{,}0048\,\mathrm{mol/L}$.« -/
theorem kviz_klorid (n c : ℝ) (hn : n = 0.0200 * 12.0) (hc : c * 50.0 = n) : n = 0.240 ∧ c = 0.240 / 50.0 ∧ c = 0.0048 := by
  rw [hn] at hc; refine ⟨by rw [hn]; norm_num, ?_, ?_⟩ <;> norm_num at * <;> linarith
example := kviz_klorid _ 0.0048 rfl (by norm_num)
/-- Zamenjani prostornini.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-zamenjani
besedilo: »Zamenjal si prostornini: množino srebra $0{,}0200 \cdot 12{,}0$ deliš s prostornino vzorca, ne obratno.« -/
theorem kviz_zamenjani (c c' : ℝ) (hc : c * 50.0 = 0.0200 * 12.0) (hc' : c' * 12.0 = 0.0200 * 50.0) : c = 0.0200 * 12.0 / 50.0 ∧ |c' - 0.083| < 0.0005 ∧ c' ≠ c := by
  have a : c = 0.0048 := by norm_num at *; linarith
  have b : c' = 1 / 12 := by norm_num at *; linarith
  rw [a, b, abs_lt]; norm_num
example := kviz_zamenjani 0.0048 (1 / 12) (by norm_num) (by norm_num)

/-- Kalcij: 14,8 mV pri naklonu 29,6 mV; študentov rezultat z naklonom 59,2 mV je √10-krat proti 10^0,25, za 44 % premajhen.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-kalcij
besedilo: »$\log(c/c_s) = 14{,}8/29{,}6 = 0{,}50$, torej $c = 3{,}2 \cdot 10^{-3}\,\mathrm{mol/L}$. Študentov rezultat je skoraj pol premajhen.« -/
theorem kviz_kalcij (c c' : ℝ) (hc : 0 < c) (hc' : 0 < c') (h : 14.8 = 29.6 * lg (c / (1.0 * 10 ^ (-3 : ℤ)))) (h' : 14.8 = 59.2 * lg (c' / (1.0 * 10 ^ (-3 : ℤ)))) :
    lg (c / (1.0 * 10 ^ (-3 : ℤ))) = 14.8 / 29.6 ∧ lg (c / (1.0 * 10 ^ (-3 : ℤ))) = 0.50 ∧ |c - 3.2 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ 0.55 * c < c' ∧ c' < 0.57 * c := by
  have e : lg (c / (1.0 * 10 ^ (-3 : ℤ))) = 0.50 := by norm_num at *; linarith
  have e' : lg (c' / (1.0 * 10 ^ (-3 : ℤ))) = 0.25 := by norm_num at *; linarith
  have a := (lg_iff (by positivity)).1 e
  have a' := (lg_iff (by positivity)).1 e'
  have w : ((10 : ℝ) ^ (0.25 : ℝ)) * 10 ^ (0.25 : ℝ) = 10 ^ (0.50 : ℝ) := by rw [← Real.rpow_add (by norm_num)]; norm_num
  have w2 : ((10 : ℝ) ^ (0.50 : ℝ)) * 10 ^ (0.50 : ℝ) = 10 := by rw [← Real.rpow_add (by norm_num)]; norm_num
  have p : (0 : ℝ) < 10 ^ (0.25 : ℝ) := by positivity
  have p2 : (0 : ℝ) < 10 ^ (0.50 : ℝ) := by positivity
  rw [← a] at w w2 p2; rw [← a'] at w p
  have i : c / (1.0 * 10 ^ (-3 : ℤ)) = 1000 * c := by norm_num; ring
  have i' : c' / (1.0 * 10 ^ (-3 : ℤ)) = 1000 * c' := by norm_num; ring
  rw [i] at w w2 p2; rw [i'] at w p
  have b1 : 3.16 < 1000 * c := by nlinarith
  have b2 : 1000 * c < 3.17 := by nlinarith
  have d1 : 1.77 < 1000 * c' := by nlinarith
  have d2 : 1000 * c' < 1.79 := by nlinarith
  refine ⟨by rw [e]; norm_num, e, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, by norm_num at *; linarith, by norm_num at *; linarith⟩
/-- pomozno -/
theorem kalcij_je (y : ℝ) : lg ((1.0 * 10 ^ (-3 : ℤ) * (10 : ℝ) ^ y) / (1.0 * 10 ^ (-3 : ℤ))) = y := by rw [mul_div_cancel_left₀ _ (by norm_num), lg_pot]
example := kviz_kalcij (1.0 * 10 ^ (-3 : ℤ) * (10 : ℝ) ^ (0.5 : ℝ)) (1.0 * 10 ^ (-3 : ℤ) * (10 : ℝ) ^ (0.25 : ℝ)) (by positivity) (by positivity) (by rw [kalcij_je 0.5]; norm_num) (by rw [kalcij_je 0.25]; norm_num)

/-- Nakloni za naboje +1, +2, −2, −1 v milivoltih in njihov padajoči vrstni red.
trditev: UNI-ULFKKT-ANAL2/elektroanalizne-metode#kviz-nakloni
besedilo: »$S = 59{,}2\,\mathrm{mV}/z_i$: $+59{,}2$; $+29{,}6$; $-29{,}6$; $-59{,}2\,\mathrm{mV}$.« -/
theorem kviz_nakloni : (∀ z, naklon 298.15 z = naklon 298.15 1 / z) ∧ |naklon 298.15 1 * 1000 - 59.2| < 0.05 ∧ |naklon 298.15 2 * 1000 - 29.6| < 0.05 ∧ |naklon 298.15 (-2) * 1000 - (-29.6)| < 0.05 ∧ |naklon 298.15 (-1) * 1000 - (-59.2)| < 0.05 ∧
    naklon 298.15 (-1) < naklon 298.15 (-2) ∧ naklon 298.15 (-2) < naklon 298.15 2 ∧ naklon 298.15 2 < naklon 298.15 1 := by
  have := naklon25
  refine ⟨fun z => naklon_z _ z, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  all_goals first | rw [naklon_z _ 2, abs_lt] | rw [naklon_z _ (-2), abs_lt] | rw [naklon_z _ (-1), abs_lt] | rw [naklon_z _ (-1), naklon_z _ (-2)] | rw [naklon_z _ (-2), naklon_z _ 2] | rw [naklon_z _ 2]
  all_goals first | (constructor <;> norm_num at * <;> linarith) | (norm_num at *; linarith)

end Evklid.Lekcije.UNI_ULFKKT_ANAL2.ElektroanalizneMetode
