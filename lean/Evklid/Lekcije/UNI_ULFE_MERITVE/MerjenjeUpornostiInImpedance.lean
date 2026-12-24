/-
vir: content/lessons/UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance.md
sha256: 92a66d4f5158e6db0458ee438211e7781caca0676eeb6b721bf64289737bd79e
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (mA, kΩ, µF so faktorji potenc 10, odstotki so stotine). Ohmov in Kirchhoffova zakona so predpostavke:
`VezavaA` (voltmeter vzporedno merjencu, ampermeter meri vsoto tokov), `VezavaB` (ampermeter zaporedno z merjencem, voltmeter meri vsoto napetosti), `Most` (Wheatstonov most z
indikatorjem poljubne notranje upornosti R_G med srednjima točkama), `MostC` (isti most s kompleksnimi impedancami, V_L in V_D sta napetosti neobremenjenih delilnikov). Izmerjena
upornost je U/I, relativna napaka (R_m − R_x)/R_x. Tuljava: na navitju u = R·i + L·di/dt; njena kompleksna impedanca je R + j·2πfL, Z je absolutna vrednost, pri enosmernem toku je
f = 0. Negotovost: koren vsote kvadratov prispevkov (odvod po količini krat njena negotovost, nekorelirani viri). »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: zakoni sami (predpostavke); kako občutljiv je indikator in kako natančno nastavimo ravnovesje; lastnosti Pt100 (0,385 Ω na stopinjo je podatek); razred točnosti
instrumentov, štirižična vezava in Thomsonov most; zgodbe, slike, besedila nalog (podatki so v predpostavkah izrekov), navodila in opozorila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.UNI_ULFE_MERITVE.MerjenjeUpornostiInImpedance

/-- Voltmeter R_V neposredno na merjencu R_x, ampermeter kaže I = I_x + I_V. -/
structure VezavaA (Rx RV U I Ix IV : ℝ) : Prop where
  merjenec : U = Rx * Ix
  voltmeter : U = RV * IV
  kzt : I = Ix + IV
/-- Ampermeter R_A v veji merjenca, voltmeter kaže U = U_x + U_A. -/
structure VezavaB (Rx RA U I Ux UA : ℝ) : Prop where
  merjenec : Ux = Rx * I
  ampermeter : UA = RA * I
  kzn : U = Ux + UA
/-- Relativna napaka izmerjene upornosti. -/
noncomputable def napaka (Rm Rx : ℝ) : ℝ := (Rm - Rx) / Rx
/-- Wheatstonov most: levo R_x nad R₃, desno R₂ nad R₄, med srednjima točkama indikator z upornostjo R_G in tokom I_G. -/
structure Most (U₀ Rx R₂ R₃ R₄ RG VL VD IG : ℝ) : Prop where
  leva : (U₀ - VL) / Rx = VL / R₃ + IG
  desna : (U₀ - VD) / R₂ + IG = VD / R₄
  indikator : VL - VD = RG * IG
/-- Izmenični most: srednji točki neobremenjenih stranic s kompleksnimi impedancami. -/
structure MostC (U Zx Z₂ Z₃ Z₄ VL VD : ℂ) : Prop where
  leva : (U - VL) / Zx = VL / Z₃
  desna : (U - VD) / Z₂ = VD / Z₄
/-- Kompleksna impedanca tuljave z upornostjo navitja R in induktivnostjo L pri frekvenci f. -/
noncomputable def tul (R L f : ℝ) : ℂ := ⟨R, 2 * Real.pi * f * L⟩

/-! ## Pomožno -/
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem med_del {p d c e : ℝ} (hd : 0 < d) (h1 : (c - e) * d < p) (h2 : p < (c + e) * d) : |p / d - c| < e := med ((lt_div_iff₀ hd).2 h1) ((div_lt_iff₀ hd).2 h2)
/-- pomozno -/
theorem koren_med {u lo hi : ℝ} (hhi : 0 < hi) (h1 : lo ^ 2 < u) (h2 : u < hi ^ 2) : lo < √u ∧ √u < hi := ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hhi).2 h2⟩
/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
/-- pomozno -/
theorem pim : 3.1415 < Real.pi ∧ Real.pi < 3.1416 := ⟨Real.pi_gt_d4, Real.pi_lt_d4⟩
/-- pomozno -/
theorem tul_abs (R L f : ℝ) : ‖tul R L f‖ = √(R ^ 2 + (2 * Real.pi * f * L) ^ 2) := by rw [Complex.norm_def, Complex.normSq_apply]; simp [tul, sq]
/-- pomozno -/
theorem va {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (h : VezavaA Rx RV U I Ix IV) : Ix = U / Rx ∧ IV = U / RV ∧ I = U * ((Rx + RV) / (Rx * RV)) := by
  obtain ⟨a, b, c⟩ := h
  have a' : Ix = U / Rx := by rw [a]; field_simp
  have b' : IV = U / RV := by rw [b]; field_simp
  exact ⟨a', b', by rw [c, a', b']; field_simp; ring⟩
/-- pomozno -/
theorem va_je {Rx RV : ℝ} (U : ℝ) (hx : 0 < Rx) (hv : 0 < RV) : VezavaA Rx RV U (U / Rx + U / RV) (U / Rx) (U / RV) := ⟨by field_simp, by field_simp, rfl⟩
/-- pomozno -/
theorem vb_je (Rx RA I : ℝ) : VezavaB Rx RA (Rx * I + RA * I) I (Rx * I) (RA * I) := ⟨rfl, rfl, rfl⟩
/-- pomozno -/
theorem rmA {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) : U / I = Rx * RV / (Rx + RV) := by
  rw [(va hx hv h).2.2]; field_simp
/-- pomozno -/
theorem rmB {Rx RA U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) : U / I = Rx + RA := by
  rw [h.kzn, h.merjenec, h.ampermeter]; field_simp
/-- pomozno -/
theorem napA {Rx RV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) : napaka (Rx * RV / (Rx + RV)) Rx = -(Rx / (Rx + RV)) := by unfold napaka; field_simp; ring
/-- pomozno -/
theorem napB {Rx RA : ℝ} : napaka (Rx + RA) Rx = RA / Rx := by unfold napaka; rw [add_sub_cancel_left]
/-- pomozno -/
theorem popA {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) : Rx = U / (I - U / RV) := by
  obtain ⟨a, b, -⟩ := va hx hv h
  rw [h.kzt, b, add_sub_cancel_right, a]; field_simp

/-! ## Vezavi A in B -/
/-- Izmerjena upornost je tisti R, ki po Ohmovem zakonu ustreza odčitkoma.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izmerjena-upornost
besedilo: »$$R_m = \frac{U}{I}$$« -/
theorem izmerjena {U I Rm : ℝ} (hI : I ≠ 0) (h : U = Rm * I) : Rm = U / I := by rw [h]; field_simp
example := izmerjena (U := 10.2) (I := 0.2) (Rm := 51) (by norm_num) (by norm_num)

/-- Z idealnima merilnikoma ni napake: pri R_A = 0 vezava B da R_x, pri R_V → ∞ se rezultat vezave A bliža R_x; z merilnikoma iz uganke napaki nista nič.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#idealna-merilnika
besedilo: »Idealni ampermeter bi imel $R_A = 0$, idealni voltmeter $R_V \to \infty$. V uganki je $R_A = 1\,\Omega$ in $R_V = 1\,\mathrm{k\Omega}$, kar je značilno za preprost analogni voltmeter na nizkem območju.« -/
theorem idealna {Rx : ℝ} (hx : 0 < Rx) : (∀ U I Ux UA : ℝ, I ≠ 0 → VezavaB Rx 0 U I Ux UA → U / I = Rx) ∧ Filter.Tendsto (fun RV => Rx * RV / (Rx + RV)) Filter.atTop (nhds Rx) ∧
    napaka (Rx + 1) Rx ≠ 0 ∧ napaka (Rx * 1e3 / (Rx + 1e3)) Rx ≠ 0 := by
  refine ⟨fun U I Ux UA hI h => by rw [rmB hI h, add_zero], ?_, by rw [napB]; positivity, by rw [napA hx (by norm_num)]; exact neg_ne_zero.2 (by positivity)⟩
  have t : Filter.Tendsto (fun RV => Rx - Rx ^ 2 / (Rx + RV)) Filter.atTop (nhds (Rx - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (Filter.tendsto_atTop_add_const_left _ _ Filter.tendsto_id))
  rw [sub_zero] at t
  refine t.congr' ?_
  filter_upwards [Filter.eventually_gt_atTop 0] with RV hv
  field_simp; ring
example := idealna (Rx := 50) (by norm_num)
example := (idealna (Rx := 50) (by norm_num)).1 _ _ _ _ one_ne_zero (vb_je 50 0 1)

/-- Tok skozi voltmeter.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#tok-voltmetra
besedilo: »$$I_V = \frac{U}{R_V}$$« -/
theorem tok_voltmetra {Rx RV U I Ix IV : ℝ} (hv : RV ≠ 0) (h : VezavaA Rx RV U I Ix IV) : IV = U / RV := by rw [h.voltmeter]; field_simp
example := tok_voltmetra (by norm_num) (va_je (Rx := 50) (RV := 1000) 10 (by norm_num) (by norm_num))

/-- Popravek vezave A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#popravek-a
besedilo: »$$R_x = \frac{U}{I - I_V}$$« -/
theorem popravek_a {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) : Rx = U / (I - IV) := by
  have := popA hx hv hU h; rwa [← (va hx hv h).2.1] at this
example := popravek_a (by norm_num) (by norm_num) (by norm_num) (va_je (Rx := 50) (RV := 1000) 10 (by norm_num) (by norm_num))

/-- Uganka, vezava A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#uganka-a
besedilo: »V uganki je $I_V = \dfrac{10{,}0}{1000} = 0{,}01$ ampera, skozi žico teče $0{,}210 - 0{,}010 = 0{,}200\,\mathrm{A}$, zato $R_x = 50{,}0\,\Omega$.« -/
theorem uganka_a {Rx Ix IV : ℝ} (hx : 0 < Rx) (h : VezavaA Rx 1000 10.0 0.210 Ix IV) : IV = 10.0 / 1000 ∧ IV = 0.01 ∧ Ix = 0.210 - 0.010 ∧ Ix = 0.200 ∧ Rx = 50 := by
  have b := (va hx (by norm_num) h).2.1
  have c := h.kzt
  have b' : IV = 0.01 := by rw [b]; norm_num
  have p := popravek_a hx (by norm_num) (by norm_num) h
  refine ⟨b, b', by linarith, by linarith, ?_⟩
  rw [p, b']; norm_num

/-- pomozno -/
theorem ug_a : VezavaA 50 1000 10.0 0.210 0.2 0.01 := by constructor <;> norm_num
example := uganka_a (by norm_num) ug_a

/-- Merjenec 10 kΩ pri voltmetru 1 kΩ: skozi voltmeter teče desetkrat več toka, R_m ≈ 909 Ω, napaka je po velikosti večja kot pri žici 50 Ω.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#velik-merjenec
besedilo: »Skozi voltmeter teče desetkrat več toka kot skozi upornik, zato ampermeter kaže skoraj samo tok voltmetra. Izmeriš vzporedno vezavo obeh: $R_m \approx 909\,\Omega$ namesto $10\,000\,\Omega$. Vezava A je dobra le, ko je $R_x$ veliko manjša od $R_V$.« -/
theorem velik_merjenec {U I Ix IV : ℝ} (hU : U ≠ 0) (h : VezavaA 10000 1000 U I Ix IV) : IV = 10 * Ix ∧ |U / I - 909| < 0.5 ∧ |napaka (50 * 1000 / (50 + 1000)) 50| < |napaka (U / I) 10000| := by
  have r := rmA (by norm_num) (by norm_num) hU h
  refine ⟨by linarith [h.merjenec, h.voltmeter], by rw [r]; apply med <;> norm_num, ?_⟩
  rw [r, napA (by norm_num) (by norm_num), napA (by norm_num) (by norm_num), abs_neg, abs_neg, abs_of_pos (by norm_num), abs_of_pos (by norm_num)]; norm_num
example := velik_merjenec one_ne_zero (va_je 1 (by norm_num) (by norm_num))

/-- Popravek vezave B.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#popravek-b
besedilo: »$$R_x = \frac{U}{I} - R_A$$« -/
theorem popravek_b {Rx RA U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) : Rx = U / I - RA := by rw [rmB hI h]; ring
example := popravek_b one_ne_zero (vb_je 50 1 1)

/-- Uganka, vezava B: 50 Ω, med rezultatoma obeh vezav.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#uganka-b
besedilo: »V uganki: $51{,}0\,\Omega - 1\,\Omega = 50{,}0\,\Omega$. Oba odčitka sta bila torej »napačna«, pravi rezultat je vmes.« -/
theorem uganka_b {Rx Ux UA : ℝ} (h : VezavaB Rx 1 10.2 0.200 Ux UA) : (10.2 / 0.200 : ℝ) = 51.0 ∧ Rx = 51.0 - 1 ∧ Rx = 50 ∧ 10.0 / 0.210 < Rx ∧ Rx < 10.2 / 0.200 := by
  have p := popravek_b (by norm_num) h
  have q : Rx = 50 := by rw [p]; norm_num
  rw [q]; norm_num

/-- pomozno -/
theorem ug_b : VezavaB 50 1 10.2 0.200 10 0.2 := by constructor <;> norm_num
example := uganka_b ug_b

/-- Vrstica tabele za vezavo A: vzporedna vezava, približek napake −R_x/R_V s popravkom, manjšim od (R_x/R_V)².
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#tabela-a
besedilo: »| A | napetost | $R_x \parallel R_V$ | $\approx -R_x/R_V$ |« -/
theorem tabela_a {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) :
    U = Rx * Ix ∧ U / I = 1 / (1 / Rx + 1 / RV) ∧ |napaka (U / I) Rx - -(Rx / RV)| < (Rx / RV) ^ 2 := by
  have r := rmA hx hv hU h
  refine ⟨h.merjenec, by rw [r]; field_simp; ring, ?_⟩
  have e : napaka (U / I) Rx - -(Rx / RV) = Rx ^ 2 / (RV * (Rx + RV)) := by rw [r, napA hx hv]; field_simp; ring
  rw [e, abs_of_pos (by positivity), div_pow]
  exact div_lt_div_of_pos_left (by positivity) (by positivity) (by nlinarith [mul_pos hx hv])
example := tabela_a (by norm_num) (by norm_num) (by norm_num) ug_a

/-- Vrstica tabele za vezavo B.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#tabela-b
besedilo: »| B | tok | $R_x + R_A$ | $+R_A/R_x$ |« -/
theorem tabela_b {Rx RA U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) : U / I = Rx + RA ∧ napaka (U / I) Rx = RA / Rx := by rw [rmB hI h]; exact ⟨rfl, napB⟩
example := tabela_b (by norm_num) ug_b

/-- pomozno -/
theorem meja {Rx RA RV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) : (Rx / RV = RA / Rx ↔ Rx = √(RA * RV)) ∧ (Rx / RV < RA / Rx ↔ Rx < √(RA * RV)) := by
  constructor
  · rw [div_eq_div_iff hv.ne' hx.ne', eq_comm (a := Rx) (b := √(RA * RV)), Real.sqrt_eq_iff_mul_self_eq_of_pos hx]
  · rw [div_lt_div_iff₀ hv hx, Real.lt_sqrt hx.le, sq]
/-- Mejna upornost: pri njej sta približni napaki enaki.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#mejna-upornost
besedilo: »Napaki sta enaki, ko je $R_x/R_V = R_A/R_x$. Mejna upornost je« -/
theorem mejna {Rx RA RV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (h : -(napaka (Rx + RA) Rx) = -(Rx / RV)) : Rx / RV = RA / Rx ∧ Rx = √(RA * RV) := by
  rw [napB] at h
  have : Rx / RV = RA / Rx := by linarith
  exact ⟨this, (meja hx hv).1.1 this⟩
example := mejna (Rx := 200) (RA := 2) (RV := 20000) (by norm_num) (by norm_num) (by rw [napB]; norm_num)

/-- Obrazec za mejo: edina pozitivna upornost z enakima približnima napakama.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#mejna-obrazec
besedilo: »$$R_g = \sqrt{R_A R_V}$$« -/
theorem mejna_obrazec {RA RV : ℝ} (ha : 0 < RA) (hv : 0 < RV) : ∃! Rg : ℝ, 0 < Rg ∧ Rg / RV = RA / Rg ∧ Rg = √(RA * RV) := by
  have p : 0 < √(RA * RV) := by positivity
  exact ⟨√(RA * RV), ⟨p, (meja p hv).1.2 rfl, rfl⟩, fun y h => h.2.2⟩
example := mejna_obrazec (RA := 1) (RV := 1000) one_pos (by norm_num)

/-- Pod mejo je manjša (približna) napaka vezave A, nad njo napaka vezave B; za žico R_g ≈ 31,6 Ω, napaki +2 % in −4,8 %.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izbira-vezave
besedilo: »Manjše upornosti od $R_g$ meri z vezavo A, večje z vezavo B. V uganki je $R_g \approx 31{,}6\,\Omega$, žica ima $50\,\Omega$, zato je boljša vezava B: napaka $+2\,\%$ namesto $-4{,}8\,\%$.« -/
theorem izbira {RA RV : ℝ} (hv : 0 < RV) : (∀ Rx, 0 < Rx → (Rx / RV < RA / Rx ↔ Rx < √(RA * RV)) ∧ (RA / Rx < Rx / RV ↔ √(RA * RV) < Rx)) ∧ |√(1 * 1000) - 31.6| < 0.05 ∧ √(1 * 1000) < 50 ∧
    napaka (50 + 1) 50 = 2 / 100 ∧ |napaka (50 * 1000 / (50 + 1000)) 50 - -(4.8 / 100)| < 0.05 / 100 := by
  have k := koren_med (u := 1 * 1000) (lo := 31.6) (hi := 31.63) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun Rx hx => ⟨(meja hx hv).2, ?_⟩, med (by linarith [k.1]) (by linarith [k.2]), k.2.trans (by norm_num), by rw [napB]; norm_num, ?_⟩
  · rw [← not_le, ← not_le, not_iff_not, le_iff_lt_or_eq, le_iff_lt_or_eq, (meja hx hv).1, (meja hx hv).2]
  · rw [napA (by norm_num) (by norm_num)]; apply med <;> norm_num
example := izbira (RA := 1) (RV := 1000) (by norm_num)
example := (izbira (RA := 1) (RV := 1000) (by norm_num)).1 50 (by norm_num)

/-- Digitalni voltmeter: R_g = 1 kΩ, za 100 Ω je manjša napaka vezave A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#digitalni-voltmeter
besedilo: »*Hitri preizkus:* digitalni voltmeter ima $R_V = 10\,\mathrm{M\Omega}$, ampermeter $R_A = 0{,}1\,\Omega$. Katera vezava za upornik $100\,\Omega$? (A, ker je $R_g = 1\,\mathrm{k\Omega}$.)« -/
theorem digitalni : √(0.1 * 10e6) = 1e3 ∧ (100 : ℝ) < 1e3 ∧ |napaka (100 * 10e6 / (100 + 10e6)) 100| < |napaka (100 + 0.1) 100| := by
  refine ⟨koren_je (by norm_num) (by norm_num), by norm_num, ?_⟩
  rw [napA (by norm_num) (by norm_num), napB, abs_neg, abs_of_pos (by norm_num), abs_of_pos (by norm_num)]; norm_num

/-! ## Wheatstonov most -/
/-- pomozno -/
theorem delilnik {K : Type} [Field K] {U V Za Zb : K} (ha : Za ≠ 0) (hb : Zb ≠ 0) (hs : Za + Zb ≠ 0) : (U - V) / Za = V / Zb ↔ V = U * (Zb / (Za + Zb)) := by
  rw [div_eq_div_iff ha hb, mul_div_assoc', eq_div_iff hs]
  constructor <;> intro h <;> linear_combination -h
/-- pomozno -/
theorem ravno {K : Type} [Field K] {U Zx Z₂ Z₃ Z₄ : K} (hU : U ≠ 0) (h1 : Zx + Z₃ ≠ 0) (h2 : Z₂ + Z₄ ≠ 0) : U * (Z₃ / (Zx + Z₃)) = U * (Z₄ / (Z₂ + Z₄)) ↔ Zx * Z₄ = Z₂ * Z₃ := by
  rw [mul_right_inj' hU, div_eq_div_iff h1 h2]
  constructor <;> intro h <;> linear_combination -h
/-- pomozno -/
theorem most {U₀ Rx R₂ R₃ R₄ RG VL VD IG : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG ↔
    VL = U₀ * (R₃ / (Rx + R₃)) - Rx * R₃ / (Rx + R₃) * IG ∧ VD = U₀ * (R₄ / (R₂ + R₄)) + R₂ * R₄ / (R₂ + R₄) * IG ∧ VL - VD = RG * IG := by
  constructor
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, c⟩
    · field_simp at a ⊢; linarith
    · field_simp at b ⊢; linarith
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, c⟩
    · rw [a]; field_simp; ring
    · rw [b]; field_simp; ring
/-- pomozno -/
theorem ravnovesje {U₀ Rx R₂ R₃ R₄ RG VL VD IG : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hG : 0 ≤ RG) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG) :
    IG = 0 ↔ Rx * R₄ = R₂ * R₃ := by
  obtain ⟨a, b, c⟩ := (most h1 h2 h3 h4).1 h
  have r := ravno (Zx := Rx) (Z₂ := R₂) (Z₃ := R₃) (Z₄ := R₄) hU (by positivity) (by positivity)
  constructor
  · rintro rfl
    exact r.1 (by linarith)
  · intro k
    have k' := r.2 k
    have : (RG + Rx * R₃ / (Rx + R₃) + R₂ * R₄ / (R₂ + R₄)) * IG = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left (by positivity)
/-- Uravnovešen most (indikator brez toka) obstaja za vsako trojico znanih upornikov.
pomozno -/
theorem mo_je (U₀ RG : ℝ) {R₂ R₃ R₄ : ℝ} (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : Most U₀ (R₂ * R₃ / R₄) R₂ R₃ R₄ RG (U₀ * (R₄ / (R₂ + R₄))) (U₀ * (R₄ / (R₂ + R₄))) 0 := by
  rw [most (by positivity) h2 h3 h4]
  refine ⟨?_, by ring, by ring⟩
  field_simp; ring
/-- Znani uporniki in pogoj, da indikator ne kaže toka (pri nekem viru in nekem indikatorju). -/
def Uravn (Rx R₂ R₃ R₄ : ℝ) : Prop := ∃ U₀ RG VL VD, U₀ ≠ 0 ∧ 0 ≤ RG ∧ Most U₀ Rx R₂ R₃ R₄ RG VL VD 0
/-- pomozno -/
theorem ura {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : Uravn Rx R₂ R₃ R₄ ↔ Rx = R₂ * R₃ / R₄ := by
  constructor
  · rintro ⟨U₀, RG, VL, VD, hU, hG, h⟩
    rw [eq_div_iff h4.ne']; exact (ravnovesje hU h1 h2 h3 h4 hG h).1 rfl
  · intro e
    subst e
    exact ⟨1, 0, _, _, one_ne_zero, le_rfl, mo_je 1 0 h2 h3 h4⟩

/-- Indikator ne kaže toka natanko tedaj, ko sta produkta nasprotnih vej enaka.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#pogoj-ravnovesja
besedilo: »$$R_x R_4 = R_2 R_3$$« -/
theorem pogoj {U₀ Rx R₂ R₃ R₄ RG VL VD IG : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hG : 0 ≤ RG) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG) :
    IG = 0 ↔ Rx * R₄ = R₂ * R₃ := ravnovesje hU h1 h2 h3 h4 hG h
example := pogoj one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num) zero_le_one (mo_je 1 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))

/-- Merjenec iz mostu v ravnovesju.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#merjenec-iz-mostu
besedilo: »$$R_x = \frac{R_2 R_3}{R_4}$$« -/
theorem merjenec {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Uravn Rx R₂ R₃ R₄) : Rx = R₂ * R₃ / R₄ := (ura h1 h2 h3 h4).1 h

/-- pomozno -/
theorem pt_je : Uravn 107.8 100 1078 1000 := (ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)
example := merjenec (by norm_num) (by norm_num) (by norm_num) (by norm_num) pt_je

/-- Enaka razmerna upornika.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#enaka-razmerna
besedilo: »*Hitri preizkus:* $R_2 = R_4$, ravnovesje pri $R_3 = 470\,\Omega$. Koliko je $R_x$? (Odgovor: $470\,\Omega$.)« -/
theorem enaka_razmerna {Rx R : ℝ} (h1 : 0 < Rx) (h2 : 0 < R) (h : Uravn Rx R 470 R) : Rx = 470 := by rw [(ura h1 h2 (by norm_num) h2).1 h]; field_simp
example := enaka_razmerna (Rx := 470) (R := 100) (by norm_num) (by norm_num) ((ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-- Podvojena napetost vira: tok indikatorja ostane nič, potenciala se podvojita in ostaneta enaka; pri neravnovesju se odklon in razlika podvojita.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#podvojena-napetost
besedilo: »Ne. Obe stranici sta delilnika z nespremenjenim razmerjem, zato se potenciala obeh srednjih točk podvojita in ostaneta enaka. Večja napetost le poveča občutljivost: pri majhnem neravnovesju je odklon večji in ravnovesje nastaviš natančneje.« -/
theorem podvojena {U₀ Rx R₂ R₃ R₄ RG VL VD IG VL' VD' IG' : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hG : 0 ≤ RG) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG)
    (h' : Most (2 * U₀) Rx R₂ R₃ R₄ RG VL' VD' IG') : (IG = 0 → IG' = 0 ∧ VL' = 2 * VL ∧ VD' = 2 * VD ∧ VL' = VD') ∧ IG' = 2 * IG ∧ VL' - VD' = 2 * (VL - VD) := by
  obtain ⟨a, b, c⟩ := (most h1 h2 h3 h4).1 h
  obtain ⟨a', b', c'⟩ := (most h1 h2 h3 h4).1 h'
  have : IG' = 2 * IG := by
    have : (RG + Rx * R₃ / (Rx + R₃) + R₂ * R₄ / (R₂ + R₄)) * (IG' - 2 * IG) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left (by positivity); linarith
  refine ⟨fun e => ?_, this, by rw [c, c', this]; ring⟩
  have i := (pogoj hU h1 h2 h3 h4 hG h).1 e
  have e' := (pogoj (mul_ne_zero two_ne_zero hU) h1 h2 h3 h4 hG h').2 i
  refine ⟨e', by rw [a, a', e, e']; ring, by rw [b, b', e, e']; ring, ?_⟩
  rw [e', mul_zero] at c'; linarith
example := podvojena one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num) zero_le_one (mo_je 1 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))
  (mo_je (2 * 1) 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))
example := (podvojena one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num) zero_le_one (mo_je 1 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))
  (mo_je (2 * 1) 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))).1 rfl

/-! ## Impedanca -/
/-- Fazor napetosti je impedanca krat fazor toka; razmerje efektivnih vrednosti je absolutna vrednost impedance.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#impedanca
besedilo: »$$Z = \frac{U}{I}$$« -/
theorem impedanca {z u i : ℂ} {Z U I : ℝ} (hi : i ≠ 0) (h : u = z * i) (hU : U = ‖u‖) (hI : I = ‖i‖) (hZ : Z = ‖z‖) : Z = U / I := by
  have : ‖i‖ ≠ 0 := norm_ne_zero_iff.2 hi
  rw [hU, hI, hZ, h, norm_mul]; field_simp
example := impedanca (z := tul 3 0 50) (i := 1) one_ne_zero rfl rfl rfl rfl

/-- Induktivna reaktanca: pri toku I_m·sin(2πft) je inducirana napetost L·di/dt enaka X_L·I_m·cos(2πft), X_L = 2πfL, in narašča s frekvenco.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#induktivna-reaktanca
besedilo: »$$X_L = 2\pi f L$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem reaktanca {L f : ℝ} (Im : ℝ) (hL : 0 < L) : (∀ t, L * deriv (fun t => Im * Real.sin (2 * Real.pi * f * t)) t = 2 * Real.pi * f * L * Im * Real.cos (2 * Real.pi * f * t)) ∧
    StrictMono fun f : ℝ => 2 * Real.pi * f * L := by
  refine ⟨fun t => ?_, fun a b h => ?_⟩
  · have h1 : HasDerivAt (fun t => 2 * Real.pi * f * t) (2 * Real.pi * f) t := by simpa using (hasDerivAt_id t).const_mul (2 * Real.pi * f)
    have h2 : HasDerivAt (fun t => Im * Real.sin (2 * Real.pi * f * t)) (Im * (Real.cos (2 * Real.pi * f * t) * (2 * Real.pi * f))) t := h1.sin.const_mul Im
    rw [h2.deriv]; ring
  · have := mul_lt_mul_of_pos_left h (mul_pos Real.two_pi_pos hL)
    simp only; linarith
example := reaktanca (L := 0.25) (f := 50) 1 (by norm_num)
example := (reaktanca (L := 0.25) (f := 50) 1 (by norm_num)).2 (show (1 : ℝ) < 2 by norm_num)

/-- Vsota padcev R·i in X·i' (za četrt nihaja zamaknjena) je sinus z amplitudo √(R² + X²)·I_m.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#trikotnik-impedance
besedilo: »$$Z = \sqrt{R^2 + X_L^2}$$« -/
theorem trikotnik {R X Z : ℝ} (hR : 0 < R) (hZ : Z = √(R ^ 2 + X ^ 2)) : ∃ φ : ℝ, R = Z * Real.cos φ ∧ X = Z * Real.sin φ ∧
    ∀ Im θ : ℝ, R * (Im * Real.sin θ) + X * (Im * Real.cos θ) = Z * Im * Real.sin (θ + φ) := by
  have z : Z = ‖(⟨R, X⟩ : ℂ)‖ := by rw [Complex.norm_def, Complex.normSq_apply, hZ]; simp [sq]
  have n : (⟨R, X⟩ : ℂ) ≠ 0 := fun e => hR.ne' (by simpa using congrArg Complex.re e)
  have hz : Z ≠ 0 := by rw [z]; exact norm_ne_zero_iff.2 n
  have c : R = Z * Real.cos (Complex.arg ⟨R, X⟩) := by rw [Complex.cos_arg n, z]; field_simp
  have s : X = Z * Real.sin (Complex.arg ⟨R, X⟩) := by rw [Complex.sin_arg, z]; field_simp
  refine ⟨Complex.arg ⟨R, X⟩, c, s, fun Im θ => ?_⟩
  rw [Real.sin_add]
  calc R * (Im * Real.sin θ) + X * (Im * Real.cos θ) = (Z * Real.cos (Complex.arg ⟨R, X⟩)) * (Im * Real.sin θ) + (Z * Real.sin (Complex.arg ⟨R, X⟩)) * (Im * Real.cos θ) := by rw [← c, ← s]
    _ = _ := by ring
example := trikotnik (R := 3) (X := 4) (by norm_num) rfl

/-- Pri enosmernem toku (f = 0) je impedanca tuljave R, pri 50 Hz je večja.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ohmmeter
besedilo: »*Hitri preizkus:* zakaj ohmmeter tuljave ne pokaže njene impedance pri $50\,\mathrm{Hz}$? (Ker meri z enosmernim tokom, kjer je $X_L = 0$.)« -/
theorem ohmmeter {R L : ℝ} (hR : 0 < R) (hL : 0 < L) : 2 * Real.pi * 0 * L = 0 ∧ ‖tul R L 0‖ = R ∧ R < ‖tul R L 50‖ := by
  refine ⟨by ring, by rw [tul_abs]; exact koren_je hR.le (by ring), ?_⟩
  rw [tul_abs]
  have : 0 < 2 * Real.pi * 50 * L := by positivity
  exact Real.lt_sqrt_of_sq_lt (by nlinarith)
example := ohmmeter (R := 15) (L := 0.25) (by norm_num) (by norm_num)

/-! ## Primer 1: senzor -/
/-- Obrazec primera.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#senzor-obrazec
besedilo: »Pogoj ravnovesja: $R_x R_4 = R_2 R_3$, torej $R_x = \dfrac{R_2 R_3}{R_4}$« -/
theorem senzor_obrazec {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Uravn Rx R₂ R₃ R₄) : Rx * R₄ = R₂ * R₃ ∧ Rx = R₂ * R₃ / R₄ := by
  have := (ura h1 h2 h3 h4).1 h; exact ⟨by rw [this]; field_simp, this⟩
example := senzor_obrazec (by norm_num) (by norm_num) (by norm_num) (by norm_num) pt_je

/-- Korak 1: razmerje 0,1; korak 1 Ω na R₃ pomeni korak 0,1 Ω pri R_x.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#senzor-1
besedilo: »Razmerje $R_2/R_4 = 0{,}1$: most deli vrednost nastavljivega upora z deset, zato štiri dekade $R_3$ dajo $R_x$ na $0{,}1\,\Omega$ natančno.« -/
theorem senzor_1 {R₃ Rx Rx' : ℝ} (h1 : 0 < Rx) (h2 : 0 < Rx') (h3 : 0 < R₃) (h : Uravn Rx 100 R₃ 1000) (h' : Uravn Rx' 100 (R₃ + 1) 1000) :
    (100 / 1000 : ℝ) = 0.1 ∧ Rx = R₃ / 10 ∧ Rx' - Rx = 0.1 := by
  have a := (ura h1 (by norm_num) h3 (by norm_num)).1 h
  have b := (ura h2 (by norm_num) (by linarith) (by norm_num)).1 h'
  exact ⟨by norm_num, by rw [a]; ring, by rw [a, b]; ring⟩
example := senzor_1 (by norm_num) (by norm_num) (by norm_num) pt_je (Rx' := 107.9) ((ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-- Korak 2.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#senzor-2
besedilo: »$R_x = \dfrac{100 \cdot 1078}{1000} = 107{,}8$ ohma.« -/
theorem senzor_2 {Rx : ℝ} (h1 : 0 < Rx) (h : Uravn Rx 100 1078 1000) : Rx = 100 * 1078 / 1000 ∧ Rx = 107.8 := by
  rw [(ura h1 (by norm_num) (by norm_num) (by norm_num)).1 h]; norm_num
example := senzor_2 (by norm_num) pt_je

/-- Korak 3: temperatura pri 0,385 Ω na stopinjo.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#senzor-3
besedilo: »Pt100 ima pri $0\,^\circ\mathrm{C}$ upornost $100\,\Omega$ in mu upornost raste za približno $0{,}385\,\Omega$ na stopinjo, zato to ustreza približno $20\,^\circ\mathrm{C}$.« -/
theorem senzor_3 {t : ℝ} (h : 107.8 = 100 + 0.385 * t) : |t - 20| < 0.5 := by apply med <;> linarith
example := senzor_3 (t := 7.8 / 0.385) (by norm_num)

/-- Odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#senzor-odgovor
besedilo: »Odgovor: senzor ima upornost $107{,}8\,\Omega$, estrih ima okoli $20\,^\circ\mathrm{C}$.« -/
theorem senzor_4 {Rx t : ℝ} (h1 : 0 < Rx) (h : Uravn Rx 100 1078 1000) (ht : Rx = 100 + 0.385 * t) : Rx = 107.8 ∧ |t - 20| < 0.5 := by
  have := (senzor_2 h1 h).2; exact ⟨this, senzor_3 (by rw [← this]; exact ht)⟩
example := senzor_4 (t := 7.8 / 0.385) (by norm_num) pt_je (by norm_num)

/-! ## Primer 2: popravek pri vezavi A -/
/-- Obrazci: odčitka U in I, tok voltmetra, merjenec.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-obrazci
besedilo: »$R_m = \dfrac{U}{I}$, $\quad I_V = \dfrac{U}{R_V}$, $\quad R_x = \dfrac{U}{I - I_V}$« -/
theorem zica_obrazci {Rx RV U I Ix IV Rm : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : 0 < U) (h : VezavaA Rx RV U I Ix IV) (hm : U = Rm * I) : Rm = U / I ∧ IV = U / RV ∧ Rx = U / (I - IV) := by
  have i : I ≠ 0 := by rintro rfl; rw [mul_zero] at hm; exact hU.ne' hm
  exact ⟨izmerjena i hm, (va hx hv h).2.1, popravek_a hx hv hU.ne' h⟩

/-- Primer 2. -/
abbrev Zica (Rx Ix IV : ℝ) : Prop := 0 < Rx ∧ VezavaA Rx 1000 4.80 0.200 Ix IV
/-- pomozno -/
theorem zi_je : Zica (4.80 / 0.1952) 0.1952 0.0048 := ⟨by norm_num, by constructor <;> norm_num⟩
example := zica_obrazci zi_je.1 (by norm_num) (by norm_num) zi_je.2 (Rm := 24) (by norm_num)

/-- Korak 1.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-1
besedilo: »Brez popravka: $R_m = \dfrac{4{,}80}{0{,}200} = 24{,}0$ ohma.« -/
theorem zica_1 : (4.80 / 0.200 : ℝ) = 24.0 := by norm_num

/-- Korak 2.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-2
besedilo: »Tok skozi voltmeter: $I_V = \dfrac{4{,}80}{1000} = 0{,}0048$ ampera, torej $4{,}8\,\mathrm{mA}$.« -/
theorem zica_2 {Rx Ix IV : ℝ} (h : Zica Rx Ix IV) : IV = 4.80 / 1000 ∧ IV = 0.0048 ∧ IV = 4.8e-3 := by rw [(va h.1 (by norm_num) h.2).2.1]; norm_num
example := zica_2 zi_je

/-- Korak 3.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-3
besedilo: »Skozi žico teče $0{,}200 - 0{,}0048 = 0{,}1952$ ampera, ker ampermeter šteje oba toka.« -/
theorem zica_3 {Rx Ix IV : ℝ} (h : Zica Rx Ix IV) : Ix = 0.200 - 0.0048 ∧ Ix = 0.1952 := by have := h.2.kzt; rw [(zica_2 h).2.1] at this; constructor <;> linarith
example := zica_3 zi_je

/-- Korak 4.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-4
besedilo: »$R_x = \dfrac{4{,}80}{0{,}1952} \approx 24{,}59$ ohma.« -/
theorem zica_4 {Rx Ix IV : ℝ} (h : Zica Rx Ix IV) : Rx = 4.80 / 0.1952 ∧ |Rx - 24.59| < 0.005 := by
  have : Rx = 4.80 / 0.1952 := by have := h.2.merjenec; rw [(zica_3 h).2] at this; rw [eq_div_iff (by norm_num)]; exact this.symm
  exact ⟨this, by rw [this]; apply med <;> norm_num⟩
example := zica_4 zi_je

/-- Korak 5: relativna napaka; vezava A da vedno premajhno upornost.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-5
besedilo: »Relativna napaka: $\dfrac{24{,}0 - 24{,}59}{24{,}59} \approx -0{,}024$, torej $-2{,}4\,\%$. Negativna je, ker vezava A vedno da premajhno upornost.« -/
theorem zica_5 {Rx Ix IV : ℝ} (h : Zica Rx Ix IV) : |(24.0 - 24.59) / 24.59 - (-0.024 : ℝ)| < 0.0005 ∧ napaka 24 Rx = -(2.4 / 100) ∧
    ∀ R RV : ℝ, 0 < R → 0 < RV → R * RV / (R + RV) < R ∧ napaka (R * RV / (R + RV)) R < 0 := by
  refine ⟨by apply med <;> norm_num, by rw [(zica_4 h).1, napaka]; norm_num, fun R RV a b => ⟨?_, by rw [napA a b]; exact neg_neg_of_pos (by positivity)⟩⟩
  rw [div_lt_iff₀ (by positivity)]; nlinarith [mul_pos a a]
example := zica_5 zi_je
example := (zica_5 zi_je).2.2 50 1000 (by norm_num) (by norm_num)

/-- Odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zica-odgovor
besedilo: »Odgovor: žica ima $24{,}6\,\Omega$; brez popravka bi upornost podcenil za $2{,}4\,\%$.« -/
theorem zica_6 {Rx Ix IV : ℝ} (h : Zica Rx Ix IV) : |Rx - 24.6| < 0.05 ∧ (Rx - 4.80 / 0.200) / Rx = 2.4 / 100 := by
  rw [(zica_4 h).1]; exact ⟨by apply med <;> norm_num, by norm_num⟩
example := zica_6 zi_je

/-! ## Primer 3: tuljava ventila -/
/-- Meritvi: enosmerna (f = 0) in izmenična; efektivna napetost je impedanca krat efektivni tok. -/
structure Ventil (R L f U₁ I₁ U₂ I₂ : ℝ) : Prop where
  R0 : 0 < R
  L0 : 0 < L
  enosmerno : U₁ = ‖tul R L 0‖ * I₁
  izmenicno : U₂ = ‖tul R L f‖ * I₂
/-- pomozno -/
theorem tul_0 {R L : ℝ} (hR : 0 ≤ R) : ‖tul R L 0‖ = R := by rw [tul_abs]; exact koren_je hR (by ring)
/-- pomozno -/
theorem reak {R L f : ℝ} (hL : 0 < L) (hf : 0 < f) : √(‖tul R L f‖ ^ 2 - R ^ 2) = 2 * Real.pi * f * L := by
  rw [tul_abs, Real.sq_sqrt (by positivity)]; exact koren_je (by positivity) (by ring)
/-- R, Z, X_L in L iz obeh meritev.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-obrazci
besedilo: »$R = \dfrac{U_1}{I_1}$, $\quad Z = \dfrac{U_2}{I_2}$, $\quad X_L = \sqrt{Z^2 - R^2}$, $\quad L = \dfrac{X_L}{2\pi f}$« -/
theorem ventil_obrazci {R L f U₁ I₁ U₂ I₂ Z XL : ℝ} (hf : 0 < f) (h1 : I₁ ≠ 0) (h2 : I₂ ≠ 0) (h : Ventil R L f U₁ I₁ U₂ I₂) (hZ : Z = ‖tul R L f‖) (hX : XL = 2 * Real.pi * f * L) :
    R = U₁ / I₁ ∧ Z = U₂ / I₂ ∧ XL = √(Z ^ 2 - R ^ 2) ∧ L = XL / (2 * Real.pi * f) := by
  have a := h.enosmerno; have b := h.izmenicno
  rw [tul_0 h.R0.le] at a; rw [← hZ] at b
  refine ⟨izmerjena h1 a, izmerjena h2 b, by rw [hZ, reak h.L0 hf, hX], ?_⟩
  rw [hX]; field_simp

/-- pomozno -/
theorem k6175 : 78.58 < √(6175 : ℝ) ∧ √(6175 : ℝ) < 78.582 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- Podatki primera 3. -/
abbrev Ven (R L : ℝ) : Prop := Ventil R L 50 6.0 0.40 24.0 0.30
/-- pomozno -/
theorem ven_je : Ven 15 (√6175 / (2 * Real.pi * 50)) := by
  have p := Real.pi_pos
  refine ⟨by norm_num, by positivity, by rw [tul_0 (by norm_num)]; norm_num, ?_⟩
  have : 2 * Real.pi * 50 * (√6175 / (2 * Real.pi * 50)) = √6175 := by field_simp
  rw [tul_abs, this, Real.sq_sqrt (by norm_num), koren_je (b := 80) (by norm_num) (by norm_num)]; norm_num
example := ventil_obrazci (by norm_num) (by norm_num) (by norm_num) ven_je rfl rfl

/-- Korak 1.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-1
besedilo: »Pri enosmernem toku je $X_L = 0$, zato meritev da samo upornost navitja: $R = \dfrac{6{,}0}{0{,}40} = 15$ ohmov.« -/
theorem ventil_1 {R L : ℝ} (h : Ven R L) : 2 * Real.pi * 0 * L = 0 ∧ R = 6.0 / 0.40 ∧ R = 15 := by
  rw [(ventil_obrazci (by norm_num) (by norm_num) (by norm_num) h rfl rfl).1]; norm_num
example := ventil_1 ven_je

/-- Korak 2.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-2
besedilo: »Pri $50\,\mathrm{Hz}$ dobiš impedanco: $Z = \dfrac{24{,}0}{0{,}30} = 80$ ohmov.« -/
theorem ventil_2 {R L : ℝ} (h : Ven R L) : ‖tul R L 50‖ = 24.0 / 0.30 ∧ ‖tul R L 50‖ = 80 := by
  rw [(ventil_obrazci (by norm_num) (by norm_num) (by norm_num) h rfl rfl).2.1]; norm_num
example := ventil_2 ven_je

/-- Korak 3: reaktanca, ne 80 − 15.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-3
besedilo: »Iz trikotnika impedance: $X_L = \sqrt{80^2 - 15^2} \approx 78{,}58$ ohma. Ne $80 - 15$, ker sta $R$ in $X_L$ pravokotni komponenti.« -/
theorem ventil_3 {R L : ℝ} (h : Ven R L) : 2 * Real.pi * 50 * L = √(80 ^ 2 - 15 ^ 2) ∧ |√(80 ^ 2 - 15 ^ 2) - 78.58| < 0.005 ∧ 2 * Real.pi * 50 * L ≠ 80 - 15 := by
  have e := (ventil_obrazci (by norm_num) (by norm_num) (by norm_num) h rfl rfl).2.2.1
  rw [(ventil_2 h).2, (ventil_1 h).2.2, show (80 : ℝ) ^ 2 - 15 ^ 2 = 6175 by norm_num] at e
  have k := k6175
  rw [e, show (80 : ℝ) ^ 2 - 15 ^ 2 = 6175 by norm_num]
  exact ⟨rfl, med (by linarith [k.1]) (by linarith [k.2]), fun q => by rw [q] at k; linarith [k.1]⟩
example := ventil_3 ven_je

/-- Korak 4: induktivnost.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-4
besedilo: »$2\pi f \approx 314{,}2$ na sekundo, zato $L = \dfrac{78{,}58}{314{,}2} \approx 0{,}250$ henryja.« -/
theorem ventil_4 {R L : ℝ} (h : Ven R L) : |2 * Real.pi * 50 - 314.2| < 0.05 ∧ |78.58 / 314.2 - (0.250 : ℝ)| < 0.0005 ∧ |L - 0.250| < 0.0005 := by
  obtain ⟨p1, p2⟩ := pim
  have e := (ventil_3 h).1
  rw [show (80 : ℝ) ^ 2 - 15 ^ 2 = 6175 by norm_num] at e
  have k := k6175
  have p := Real.pi_pos
  have L' : L = √6175 / (2 * Real.pi * 50) := by rw [← e]; field_simp
  refine ⟨med (by linarith) (by linarith), by apply med <;> norm_num, ?_⟩
  rw [L']; exact med_del (by positivity) (by linarith [k.1]) (by linarith [k.2])
example := ventil_4 ven_je

/-- Odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ventil-odgovor
besedilo: »Odgovor: tuljava ima induktivnost približno $0{,}25\,\mathrm{H}$.« -/
theorem ventil_5 {R L : ℝ} (h : Ven R L) : |L - 0.25| < 0.005 := by
  have := abs_lt.1 (ventil_4 h).2.2; exact med (by linarith [this.1]) (by linarith [this.2])
example := ventil_5 ven_je

/-! ## Primer 4: termostat -/
/-- Obrazca: mejna upornost in popravek vezave B.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#termostat-obrazca
besedilo: »$R_g = \sqrt{R_A R_V}$; pri vezavi B $R_x = \dfrac{U}{I} - R_A$« -/
theorem termostat_obrazca {Rx RA RV U I Ux UA Rg : ℝ} (hg : 0 < Rg) (hv : 0 < RV) (e : Rg / RV = RA / Rg) (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) : Rg = √(RA * RV) ∧ Rx = U / I - RA :=
  ⟨(meja hg hv).1.1 e, popravek_b hI h⟩

/-- Primer 4. -/
abbrev Term (Rx Ux UA : ℝ) : Prop := VezavaB Rx 5 10.05 0.005 Ux UA
/-- pomozno -/
theorem te_je : Term 2005 10.025 0.025 := by constructor <;> norm_num
example := termostat_obrazca (Rg := √(5 * 10000)) (RV := 10000) (by positivity) (by norm_num) ((meja (by positivity) (by norm_num)).1.2 rfl) (by norm_num) te_je

/-- Korak 1: okoli 2 kΩ je nad mejo, manjša je napaka vezave B.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#termostat-1
besedilo: »$R_g = \sqrt{5 \cdot 10\,000} \approx 223{,}6$ ohma. Termostat ima veliko več, zato izbereš vezavo B.« -/
theorem termostat_1 : |√(5 * 10000) - 223.6| < 0.05 ∧ √(5 * 10000) < 2e3 ∧ |napaka (2e3 + 5) 2e3| < |napaka (2e3 * 10000 / (2e3 + 10000)) 2e3| := by
  have k := koren_med (u := 5 * 10000) (lo := 223.6) (hi := 223.61) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨med (by linarith [k.1]) (by linarith [k.2]), k.2.trans (by norm_num), ?_⟩
  rw [napA (by norm_num) (by norm_num), napB, abs_neg, abs_of_pos (by norm_num), abs_of_pos (by norm_num)]; norm_num

/-- Korak 2: pretvorba.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#termostat-2
besedilo: »$I = 5{,}00\,\mathrm{mA} = 0{,}005\,\mathrm{A}$.« -/
theorem termostat_2 : (5.00e-3 : ℝ) = 0.005 := by norm_num

/-- Rezultat in napaka brez popravka.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#termostat-3
besedilo: »$R_m = \dfrac{10{,}05}{0{,}005} = 2010\,\Omega$, $R_x = 2010 - 5 = 2005\,\Omega$. Brez popravka bi bila napaka $\dfrac{5}{2005} \approx 0{,}25\,\%$.« -/
theorem termostat_3 {Rx Ux UA : ℝ} (h : Term Rx Ux UA) : (10.05 / 0.005 : ℝ) = 2010 ∧ Rx = 2010 - 5 ∧ Rx = 2005 ∧ napaka (10.05 / 0.005) Rx = 5 / 2005 ∧ |5 / 2005 - (0.25 / 100 : ℝ)| < 0.005 / 100 := by
  have : Rx = 2005 := by rw [popravek_b (by norm_num) h]; norm_num
  rw [this, napaka]; exact ⟨by norm_num, by norm_num, rfl, by norm_num, by apply med <;> norm_num⟩
example := termostat_3 te_je

/-! ## Pogoste napake in povzetek -/
/-- R_x < R_V ni dovolj: pri 100 Ω, R_A = 1 Ω in R_V = 1 kΩ je R_x manjša od R_V, a nad mejo √(R_A·R_V), in vezava B ima manjšo napako.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napacno-merilo
besedilo: »Primerjaj $R_x$ z mejno upornostjo $\sqrt{R_A R_V}$, ker štejeta oba merilnika.« -/
theorem napacno_merilo : (100 : ℝ) < 1000 ∧ √(1 * 1000) < 100 ∧ |napaka (100 + 1) 100| < |napaka (100 * 1000 / (100 + 1000)) 100| ∧ ∀ Rx RA RV : ℝ, 0 < Rx → 0 < RV → (RA / Rx < Rx / RV ↔ √(RA * RV) < Rx) := by
  have k := koren_med (u := 1 * 1000) (lo := 31.6) (hi := 31.63) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, k.2.trans (by norm_num), ?_, fun Rx RA RV hx hv => ((izbira hv).1 Rx hx).2⟩
  rw [napA (by norm_num) (by norm_num), napB, abs_neg, abs_of_pos (by norm_num), abs_of_pos (by norm_num)]; norm_num
example := napacno_merilo.2.2.2 50 1 1000 (by norm_num) (by norm_num)

/-- Obrazec z zamenjanima vejama se s pravim ujema le pri R₂ = R₄ (tam oba dasta R₃); pri R₂ = 10·R₄ je pravi R_x = 10·R₃.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#zamenjani-veji
besedilo: »Pravilo: produkt nasprotnih vej je enak, $R_x R_4 = R_2 R_3$. Preveri na skrajnem primeru $R_2 = R_4$: takrat mora biti $R_x = R_3$.« -/
theorem zamenjani {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Uravn Rx R₂ R₃ R₄) :
    Rx * R₄ = R₂ * R₃ ∧ (Rx = R₃ * R₄ / R₂ ↔ R₂ = R₄) ∧ (R₂ = R₄ → Rx = R₃) ∧ (R₂ = 10 * R₄ → Rx = 10 * R₃) := by
  have e := (ura h1 h2 h3 h4).1 h
  refine ⟨by rw [e]; field_simp, ?_, fun q => by rw [e, q]; field_simp, fun q => by rw [e, q]; field_simp⟩
  rw [e, div_eq_div_iff h4.ne' h2.ne']
  constructor
  · intro q
    have : R₃ * (R₂ ^ 2 - R₄ ^ 2) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left h3.ne'
    exact (sq_eq_sq₀ h2.le h4.le).1 (by linarith)
  · rintro rfl; ring
example := zamenjani (by norm_num) (by norm_num) (by norm_num) (by norm_num) pt_je
example := (zamenjani (Rx := 470) (R₂ := 100) (R₃ := 470) (R₄ := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))).2.2.1 rfl
example := (zamenjani (Rx := 4700) (R₂ := 1000) (R₃ := 470) (R₄ := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))).2.2.2 (by norm_num)

/-- Most, uravnovešen pri enem viru in indikatorju, je uravnovešen pri vsakem drugem; tok indikatorja je sorazmeren z napetostjo vira.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#ravnovesje-vir
besedilo: »Napetost vpliva samo na občutljivost, ne na pogoj ravnovesja.« -/
theorem ravnovesje_vir {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Uravn Rx R₂ R₃ R₄) {U₀ RG VL VD IG : ℝ} (hU : U₀ ≠ 0) (hG : 0 ≤ RG)
    (k : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG) : IG = 0 := (ravnovesje hU h1 h2 h3 h4 hG k).2 (by rw [(ura h1 h2 h3 h4).1 h]; field_simp)
example := ravnovesje_vir (Rx := 100 * 1078 / 1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨1, 0, _, _, one_ne_zero, le_rfl, mo_je 1 0 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num)⟩
  (U₀ := 9) (RG := 50) (by norm_num) (by norm_num) (mo_je 9 50 (by norm_num) (by norm_num) (by norm_num))

/-- Navadna vsota je vedno prevelika.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#impedanca-vsota
besedilo: »**Impedanca kot vsota.** $Z = R + X_L$ je napačno, saj sta komponenti pravokotni: $Z = \sqrt{R^2 + X_L^2}$. Napačno je tudi enačiti upornost, izmerjeno z ohmmetrom, z impedanco pri $50\,\mathrm{Hz}$.« -/
theorem impedanca_vsota {R L f : ℝ} (hR : 0 < R) (hL : 0 < L) (hf : 0 < f) : ‖tul R L f‖ = √(R ^ 2 + (2 * Real.pi * f * L) ^ 2) ∧ ‖tul R L f‖ < R + 2 * Real.pi * f * L ∧ ‖tul R L 0‖ < ‖tul R L f‖ := by
  have x : 0 < 2 * Real.pi * f * L := by positivity
  refine ⟨tul_abs R L f, ?_, ?_⟩
  · rw [tul_abs, Real.sqrt_lt' (by positivity)]; nlinarith [mul_pos hR x]
  · rw [tul_0 hR.le, tul_abs]; exact Real.lt_sqrt_of_sq_lt (by nlinarith)
example := impedanca_vsota (R := 15) (L := 0.25) (f := 50) (by norm_num) (by norm_num) (by norm_num)

/-- Izmerjena upornost pri realnih merilnikih se od prave razlikuje: A da manj, B več.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-ui
besedilo: »U-I metoda: $R_m = U/I$. Notranji upornosti merilnikov povzročita sistematično napako.« -/
theorem povzetek_ui {Rx RA RV U I Ix IV U' I' Ux UA : ℝ} (hx : 0 < Rx) (ha : 0 < RA) (hv : 0 < RV) (hU : U ≠ 0) (hI : I' ≠ 0) (h : VezavaA Rx RV U I Ix IV) (h' : VezavaB Rx RA U' I' Ux UA) :
    U / I < Rx ∧ Rx < U' / I' := by
  rw [rmA hx hv hU h, rmB hI h']; exact ⟨by rw [div_lt_iff₀ (by positivity)]; nlinarith [mul_pos hx hx], by linarith⟩
example := povzetek_ui (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num) ug_a ug_b

/-- Vezava A: premajhna, popravek; napaka je po velikosti manjša od R_x/R_V, torej majhna za majhne upornosti.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-a
besedilo: »Vezava A (voltmeter neposredno na merjencu): $R_m$ premajhna, popravek $R_x = U/(I - U/R_V)$. Za majhne upornosti.« -/
theorem povzetek_a {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) : U / I < Rx ∧ Rx = U / (I - U / RV) ∧ |napaka (U / I) Rx| < Rx / RV := by
  refine ⟨?_, popA hx hv hU h, ?_⟩ <;> rw [rmA hx hv hU h]
  · rw [div_lt_iff₀ (by positivity)]; nlinarith [mul_pos hx hx]
  · rw [napA hx hv, abs_neg, abs_of_pos (by positivity)]; exact div_lt_div_of_pos_left hx hv (by linarith)
example := povzetek_a (by norm_num) (by norm_num) (by norm_num) ug_a

/-- Vezava B: R_x + R_A; napaka pada z upornostjo merjenca.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-b
besedilo: »Vezava B (ampermeter neposredno v veji merjenca): $R_m = R_x + R_A$. Za velike upornosti.« -/
theorem povzetek_b {Rx RA U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) : U / I = Rx + RA ∧ ∀ R R', 0 < RA → 0 < R → R < R' → napaka (R' + RA) R' < napaka (R + RA) R :=
  ⟨rmB hI h, fun R R' a b c => by rw [napB, napB]; exact div_lt_div_of_pos_left a b c⟩
example := povzetek_b (by norm_num) ug_b
example := (povzetek_b (by norm_num) ug_b).2 50 100 one_pos (by norm_num) (by norm_num)

/-- Pod mejo je manjša približna napaka vezave A, nad njo napaka vezave B; natančno pravilo (R_x² proti R_A·(R_x + R_V)) da malo višjo mejo.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-meja
besedilo: »Mejna upornost $R_g = \sqrt{R_A R_V}$ loči področji obeh vezav.« -/
theorem povzetek_meja {RA RV Rx : ℝ} (hx : 0 < Rx) (ha : 0 < RA) (hv : 0 < RV) : (Rx < √(RA * RV) → Rx / RV < RA / Rx ∧ |napaka (Rx * RV / (Rx + RV)) Rx| < |napaka (Rx + RA) Rx|) ∧ (√(RA * RV) < Rx → RA / Rx < Rx / RV) := by
  refine ⟨fun h => ?_, ((izbira hv).1 Rx hx).2.2⟩
  have a := ((izbira hv).1 Rx hx).1.2 h
  refine ⟨a, ?_⟩
  rw [napA hx hv, napB, abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]
  exact (div_lt_div_of_pos_left hx hv (by linarith)).trans a
example := (povzetek_meja (Rx := 10) (RA := 0.2) (RV := 20000) (by norm_num) (by norm_num) (by norm_num)).1 (Real.lt_sqrt_of_sq_lt (by norm_num))
example := (povzetek_meja (Rx := 400) (RA := 2) (RV := 20000) (by norm_num) (by norm_num) (by norm_num)).2 ((Real.sqrt_lt' (by norm_num)).2 (by norm_num))

/-- Ničelna metoda: produkta v ravnovesju; isti merjenec pri vsakem viru in indikatorju.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-most
besedilo: »Wheatstonov most je ničelna metoda: v ravnovesju velja $R_x R_4 = R_2 R_3$, neodvisno od napetosti vira.« -/
theorem povzetek_most {Rx Rx' R₂ R₃ R₄ U₀ U₀' RG RG' VL VD VL' VD' : ℝ} (hU : U₀ ≠ 0) (hU' : U₀' ≠ 0) (h1 : 0 < Rx) (h1' : 0 < Rx') (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hG : 0 ≤ RG) (hG' : 0 ≤ RG')
    (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD 0) (h' : Most U₀' Rx' R₂ R₃ R₄ RG' VL' VD' 0) : Rx * R₄ = R₂ * R₃ ∧ Rx' = Rx := by
  have a := (ravnovesje hU h1 h2 h3 h4 hG h).1 rfl
  have b := (ravnovesje hU' h1' h2 h3 h4 hG' h').1 rfl
  exact ⟨a, mul_right_cancel₀ h4.ne' (b.trans a.symm)⟩
example := povzetek_most one_ne_zero (U₀' := 9) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zero_le_one le_rfl (mo_je 1 1 (R₂ := 100) (R₃ := 1078) (R₄ := 1000) (by norm_num) (by norm_num) (by norm_num))
  (mo_je 9 0 (by norm_num) (by norm_num) (by norm_num))

/-- Efektivni vrednosti pri tuljavi.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#povzetek-impedanca
besedilo: »Impedanca $Z = U/I$ (efektivni vrednosti); za tuljavo $Z = \sqrt{R^2 + X_L^2}$, $X_L = 2\pi f L$.« -/
theorem povzetek_impedanca {R L f U I XL : ℝ} (hI : I ≠ 0) (h : U = ‖tul R L f‖ * I) (hX : XL = 2 * Real.pi * f * L) : U / I = √(R ^ 2 + XL ^ 2) := by
  rw [h, hX, ← tul_abs]; field_simp
example := povzetek_impedanca (R := 15) (L := 0.25) (f := 50) one_ne_zero rfl rfl

/-- Pogoj meje: za R_x ≪ R_V sta napaki enaki pri √(R_A·R_V); točna napaka A se od približne razlikuje za manj kot (R_x/R_V)².
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpit-meja
besedilo: »izpeljavo mejne upornosti $R_g = \sqrt{R_A R_V}$ in pogoj, pri katerem velja ($R_x \ll R_V$);« -/
theorem izpit_meja {Rx RA RV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) : (Rx / RV = RA / Rx ↔ Rx = √(RA * RV)) ∧ Rx / RV - Rx / (Rx + RV) < (Rx / RV) ^ 2 := by
  refine ⟨(meja hx hv).1, ?_⟩
  have e : Rx / RV - Rx / (Rx + RV) = Rx ^ 2 / (RV * (Rx + RV)) := by field_simp; ring
  rw [e, div_pow]; exact div_lt_div_of_pos_left (by positivity) (by positivity) (by nlinarith [mul_pos hx hv])
example := izpit_meja (Rx := 200) (RA := 2) (RV := 20000) (by norm_num) (by norm_num)

/-- Izpeljava prek delilnikov: V_L = V_D natanko pri enakih produktih, pri vsaki napetosti vira.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpit-ravnovesje
besedilo: »izpeljavo pogoja ravnovesja Wheatstonovega mostu $R_x R_4 = R_2 R_3$ in zakaj ni odvisen od napetosti vira;« -/
theorem izpit_ravnovesje {Rx R₂ R₃ R₄ : ℝ} {VL VD : ℝ → ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hL : ∀ U, (U - VL U) / Rx = VL U / R₃) (hD : ∀ U, (U - VD U) / R₂ = VD U / R₄) :
    ∀ U ≠ 0, (VL U = VD U ↔ Rx * R₄ = R₂ * R₃) := by
  intro U hU
  rw [(delilnik h1.ne' h3.ne' (by positivity)).1 (hL U), (delilnik h2.ne' h4.ne' (by positivity)).1 (hD U)]
  exact ravno hU (by positivity) (by positivity)
example := izpit_ravnovesje (Rx := 1) (R₂ := 1) (R₃ := 1) (R₄ := 1) (VL := fun U => U / 2) (VD := fun U => U / 2) one_pos one_pos one_pos one_pos (fun _ => by ring) (fun _ => by ring) 5 (by norm_num)

/-! ## Izmenični most -/
/-- pomozno -/
theorem mostc {U Zx Z₂ Z₃ Z₄ VL VD : ℂ} (hU : U ≠ 0) (h1 : Zx ≠ 0) (h2 : Z₂ ≠ 0) (h3 : Z₃ ≠ 0) (h4 : Z₄ ≠ 0) (hl : Zx + Z₃ ≠ 0) (hd : Z₂ + Z₄ ≠ 0) (h : MostC U Zx Z₂ Z₃ Z₄ VL VD) :
    VL = VD ↔ Zx * Z₄ = Z₂ * Z₃ := by
  rw [(delilnik h1 h3 hl).1 h.leva, (delilnik h2 h4 hd).1 h.desna]; exact ravno hU hl hd
/-- Vzporedna vezava upora R₄ in kondenzatorja C₄ pri krožni frekvenci ω: obratna impedanca je vsota obratnih. -/
noncomputable def z4 (R₄ C₄ ω : ℝ) : ℂ := (((1 / R₄ : ℝ) : ℂ) + Complex.I * (ω * C₄ : ℝ))⁻¹
/-- Tuljava R_x, L_x pri krožni frekvenci ω. -/
noncomputable def zx (Rx Lx ω : ℝ) : ℂ := (Rx : ℂ) + Complex.I * (ω * Lx : ℝ)
/-- pomozno -/
theorem y_ne {a b : ℝ} (ha : 0 < a) : (a : ℂ) + Complex.I * (b : ℝ) ≠ 0 := fun h => ha.ne' (by simpa using congrArg Complex.re h)
/-- pomozno -/
theorem re_pos_ne {z : ℂ} (h : 0 < z.re) : z ≠ 0 := fun e => by rw [e] at h; simp at h
/-- pomozno -/
theorem z4_re {R₄ C₄ ω : ℝ} (h : 0 < R₄) : 0 < (z4 R₄ C₄ ω).re := by
  have p : 0 < 1 / R₄ := by positivity
  rw [z4, Complex.inv_re]
  exact div_pos (by simpa using h) (Complex.normSq_pos.2 (y_ne p))
/-- Maxwellov most v ravnovesju: srednji točki na istem potencialu pri viru U in krožni frekvenci ω. -/
def Maxwell (Rx Lx R₂ R₃ R₄ C₄ ω : ℝ) : Prop := ∃ U VL VD : ℂ, U ≠ 0 ∧ MostC U (zx Rx Lx ω) R₂ R₃ (z4 R₄ C₄ ω) VL VD ∧ VL = VD
/-- pomozno -/
theorem maxwell {Rx Lx R₂ R₃ R₄ C₄ ω : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hw : 0 < ω) : (Maxwell Rx Lx R₂ R₃ R₄ C₄ ω ↔ zx Rx Lx ω * z4 R₄ C₄ ω = R₂ * R₃) ∧
    (Maxwell Rx Lx R₂ R₃ R₄ C₄ ω ↔ zx Rx Lx ω = R₂ * R₃ * (((1 / R₄ : ℝ) : ℂ) + Complex.I * (ω * C₄ : ℝ))) ∧ (Maxwell Rx Lx R₂ R₃ R₄ C₄ ω ↔ Rx = R₂ * R₃ / R₄ ∧ Lx = R₂ * R₃ * C₄) := by
  have x0 : 0 < (zx Rx Lx ω).re := by simpa [zx] using h1
  have r4 := z4_re (C₄ := C₄) (ω := ω) h4
  have n2 : (R₂ : ℂ) ≠ 0 := by exact_mod_cast h2.ne'
  have n3 : (R₃ : ℂ) ≠ 0 := by exact_mod_cast h3.ne'
  have sl : zx Rx Lx ω + R₃ ≠ 0 := re_pos_ne (by simpa using add_pos x0 h3)
  have sd : (R₂ : ℂ) + z4 R₄ C₄ ω ≠ 0 := re_pos_ne (by simpa using add_pos h2 r4)
  have A : Maxwell Rx Lx R₂ R₃ R₄ C₄ ω ↔ zx Rx Lx ω * z4 R₄ C₄ ω = R₂ * R₃ := by
    constructor
    · rintro ⟨U, VL, VD, hU, m, e⟩
      exact (mostc hU (re_pos_ne x0) n2 n3 (re_pos_ne r4) sl sd m).1 e
    · intro e
      exact ⟨1, _, _, one_ne_zero, ⟨(delilnik (re_pos_ne x0) n3 sl).2 rfl, (delilnik n2 (re_pos_ne r4) sd).2 rfl⟩, (ravno one_ne_zero sl sd).2 e⟩
  have p : 0 < 1 / R₄ := by positivity
  have B : zx Rx Lx ω * z4 R₄ C₄ ω = R₂ * R₃ ↔ zx Rx Lx ω = R₂ * R₃ * (((1 / R₄ : ℝ) : ℂ) + Complex.I * (ω * C₄ : ℝ)) := by
    rw [z4, ← div_eq_mul_inv, div_eq_iff (y_ne p)]
  refine ⟨A, A.trans B, (A.trans B).trans ?_⟩
  rw [zx, Complex.ext_iff]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.add_im, Complex.mul_im]
  constructor
  · rintro ⟨a, b⟩
    exact ⟨by linear_combination a, mul_left_cancel₀ hw.ne' (by linear_combination b)⟩
  · rintro ⟨a, b⟩
    rw [a, b]; constructor <;> ring

/-- Pogoj ravnovesja za kompleksne impedance.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#pogoj-kompleksni
besedilo: »$$Z_x Z_4 = Z_2 Z_3$$« -/
theorem pogoj_kompleksni {U Zx Z₂ Z₃ Z₄ VL VD : ℂ} (hU : U ≠ 0) (h1 : Zx ≠ 0) (h2 : Z₂ ≠ 0) (h3 : Z₃ ≠ 0) (h4 : Z₄ ≠ 0) (hl : Zx + Z₃ ≠ 0) (hd : Z₂ + Z₄ ≠ 0) (h : MostC U Zx Z₂ Z₃ Z₄ VL VD) :
    VL = VD ↔ Zx * Z₄ = Z₂ * Z₃ := mostc hU h1 h2 h3 h4 hl hd h
example := pogoj_kompleksni (U := 2) (Zx := 1) (Z₂ := 1) (Z₃ := 1) (Z₄ := 1) (VL := 1) (VD := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨by norm_num, by norm_num⟩

/-- Kompleksna enačba za tuljavo je enaka paru realnih.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-kompleksno
besedilo: »Primer je Maxwellov most za tuljavo $Z_x = R_x + \mathrm{j}\omega L_x$: $R_2$ in $R_3$ sta upornika, $Z_4$ je vzporedna vezava $R_4$ in kondenzatorja $C_4$. Iz $Z_x = R_2 R_3 \left(\dfrac{1}{R_4} + \mathrm{j}\omega C_4\right)$ dobiš« -/
theorem maxwell_kompleksno {Rx Lx R₂ R₃ R₄ C₄ ω : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hw : 0 < ω) (h : Maxwell Rx Lx R₂ R₃ R₄ C₄ ω) :
    zx Rx Lx ω = R₂ * R₃ * (((1 / R₄ : ℝ) : ℂ) + Complex.I * (ω * C₄ : ℝ)) ∧ (zx Rx Lx ω).re = R₂ * R₃ / R₄ ∧ (zx Rx Lx ω).im = ω * (R₂ * R₃ * C₄) := by
  obtain ⟨a, b⟩ := (maxwell h1 h2 h3 h4 hw).2.2.1 h
  exact ⟨(maxwell h1 h2 h3 h4 hw).2.1.1 h, by rw [← a]; simp [zx], by rw [← b]; simp [zx]⟩

/-- pomozno -/
theorem mx_je {ω : ℝ} (hw : 0 < ω) : Maxwell 50 0.1175 1000 250 5000 (0.47e-6) ω := (maxwell (by norm_num) (by norm_num) (by norm_num) (by norm_num) hw).2.2.2 (by norm_num)
example := maxwell_kompleksno (by norm_num) (by norm_num) (by norm_num) (by norm_num) one_pos (mx_je one_pos)

/-- Enačbi Maxwellovega mostu.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-enacbi
besedilo: »$$R_x = \frac{R_2 R_3}{R_4}, \qquad L_x = R_2 R_3 C_4$$« -/
theorem maxwell_enacbi {Rx Lx R₂ R₃ R₄ C₄ ω : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hw : 0 < ω) (h : Maxwell Rx Lx R₂ R₃ R₄ C₄ ω) : Rx = R₂ * R₃ / R₄ ∧ Lx = R₂ * R₃ * C₄ :=
  (maxwell h1 h2 h3 h4 hw).2.2.1 h
example := maxwell_enacbi (by norm_num) (by norm_num) (by norm_num) (by norm_num) one_pos (mx_je one_pos)

/-- Ravnovesje pri eni frekvenci je ravnovesje pri vsaki.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-frekvenca
besedilo: »Rezultat ni odvisen od frekvence, zato je Maxwellov most uporaben tudi, če frekvenca vira ni natančno znana.« -/
theorem maxwell_frekvenca {Rx Lx R₂ R₃ R₄ C₄ ω ω' : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hw : 0 < ω) (hw' : 0 < ω') (h : Maxwell Rx Lx R₂ R₃ R₄ C₄ ω) : Maxwell Rx Lx R₂ R₃ R₄ C₄ ω' :=
  (maxwell h1 h2 h3 h4 hw').2.2.2 ((maxwell h1 h2 h3 h4 hw).2.2.1 h)
example := maxwell_frekvenca (by norm_num) (by norm_num) (by norm_num) (by norm_num) one_pos two_pos (mx_je one_pos)

/-- Pogoj in Maxwellovi enačbi: dva pogoja (za R in za L) – samo eden ne zadošča.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpit-maxwell
besedilo: »pogoj ravnovesja izmeničnega mostu $Z_x Z_4 = Z_2 Z_3$, zakaj nastavljaš dva elementa, in enačbi Maxwellovega mostu.« -/
theorem izpit_maxwell {Rx Lx R₂ R₃ R₄ C₄ ω : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hw : 0 < ω) : (zx Rx Lx ω * z4 R₄ C₄ ω = R₂ * R₃ ↔ Rx = R₂ * R₃ / R₄ ∧ Lx = R₂ * R₃ * C₄) ∧
    zx 50 1 1 * z4 5000 0 1 ≠ 1000 * 250 := by
  have m := maxwell (Lx := Lx) (C₄ := C₄) h1 h2 h3 h4 hw
  refine ⟨m.1.symm.trans m.2.2, fun e => ?_⟩
  have k := maxwell (Rx := 50) (Lx := 1) (R₂ := 1000) (R₃ := 250) (R₄ := 5000) (C₄ := 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) one_pos
  have := (k.2.2.1 (k.1.2 (by rw [e]; norm_num))).2
  norm_num at this
example := izpit_maxwell (Rx := 50) (Lx := 0.1175) (R₂ := 1000) (R₃ := 250) (R₄ := 5000) (C₄ := 0.47e-6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) one_pos

/-! ## Negotovost -/
/-- pomozno -/
theorem kor_del {s q : ℝ} (hq : 0 < q) : √s / q = √(s / q ^ 2) := by rw [Real.sqrt_div' _ (by positivity), Real.sqrt_sq hq.le]
/-- Relativna negotovost produkta in količnika: iz odvodov c po posameznih upornostih in standardnih negotovosti u.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#negotovost-mostu
besedilo: »Iz $R_x = R_2 R_3 / R_4$ in pravil za produkt in količnik se relativne negotovosti seštevajo kvadratno (pri nekoreliranih virih): $u_r(R_x) = \sqrt{u_r^2(R_2) + u_r^2(R_3) + u_r^2(R_4)}$. Pri upornikih s toleranco $0{,}01\,\%$ je most zato veliko točnejši od U-I metode z instrumenti razreda $0{,}5$. Dodati moraš še negotovost zaradi končne občutljivosti indikatorja.« -/
theorem negotovost {R₂ R₃ R₄ c₂ c₃ c₄ u₂ u₃ u₄ : ℝ} (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (d2 : HasDerivAt (fun x => x * R₃ / R₄) c₂ R₂) (d3 : HasDerivAt (fun x => R₂ * x / R₄) c₃ R₃)
    (d4 : HasDerivAt (fun x => R₂ * R₃ / x) c₄ R₄) : √((c₂ * u₂) ^ 2 + (c₃ * u₃) ^ 2 + (c₄ * u₄) ^ 2) / (R₂ * R₃ / R₄) = √((u₂ / R₂) ^ 2 + (u₃ / R₃) ^ 2 + (u₄ / R₄) ^ 2) := by
  have e2 : c₂ = R₃ / R₄ := d2.unique ((((hasDerivAt_id R₂).mul_const R₃).div_const R₄).congr_deriv (by ring))
  have e3 : c₃ = R₂ / R₄ := d3.unique ((((hasDerivAt_id R₃).const_mul R₂).div_const R₄).congr_deriv (by ring))
  have e4 : c₄ = -(R₂ * R₃ / R₄ ^ 2) := d4.unique (((hasDerivAt_inv h4.ne').const_mul (R₂ * R₃)).congr_deriv (by ring))
  rw [kor_del (by positivity), e2, e3, e4]
  congr 1; field_simp

/-- pomozno -/
theorem d2_je (a b c : ℝ) : HasDerivAt (fun x => x * b / c) (b / c) a := (((hasDerivAt_id a).mul_const b).div_const c).congr_deriv (by ring)
/-- pomozno -/
theorem d3_je (a b c : ℝ) : HasDerivAt (fun x => a * x / c) (a / c) b := (((hasDerivAt_id b).const_mul a).div_const c).congr_deriv (by ring)
/-- pomozno -/
theorem d4_je (a b : ℝ) {c : ℝ} (h : c ≠ 0) : HasDerivAt (fun x => a * b / x) (-(a * b / c ^ 2)) c := ((hasDerivAt_inv h).const_mul (a * b)).congr_deriv (by ring)
example := negotovost (u₂ := 1) (u₃ := 0.25) (u₄ := 5) (by norm_num) (by norm_num) (by norm_num) (d2_je 1000 250 5000) (d3_je 1000 250 5000) (d4_je 1000 250 (c := 5000) (by norm_num))

/-! ## Naloga 1: Maxwellov most -/
/-- Podatki naloge 1 (ω je katera koli krožna frekvenca mostu). -/
abbrev Nal1 (Rx Lx ω : ℝ) : Prop := 0 < Rx ∧ 0 < ω ∧ Maxwell Rx Lx 1000 250 5000 (0.47e-6) ω
/-- pomozno -/
theorem n1_je : Nal1 50 0.1175 1 := ⟨by norm_num, one_pos, mx_je one_pos⟩
/-- pomozno -/
theorem n1 {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : Rx = 1000 * 250 / 5000 ∧ Lx = 1000 * 250 * 0.47e-6 := maxwell_enacbi h.1 (by norm_num) (by norm_num) (by norm_num) h.2.1 h.2.2

/-- Korak 1.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-1
besedilo: »(a) Iz realnega dela pogoja ravnovesja: $R_x = \dfrac{R_2 R_3}{R_4} = \dfrac{1000 \cdot 250}{5000} = 50$ ohmov.« -/
theorem n1_1 {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : Rx = 1000 * 250 / 5000 ∧ Rx = 50 := ⟨(n1 h).1, by rw [(n1 h).1]; norm_num⟩
example := n1_1 n1_je

/-- Korak 2.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-2
besedilo: »Iz imaginarnega dela: $L_x = R_2 R_3 C_4 = 1000 \cdot 250 \cdot 0{,}47 \cdot 10^{-6} = 0{,}1175$ henryja.« -/
theorem n1_2 {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : Lx = 1000 * 250 * 0.47 * 10 ^ (-6 : ℤ) ∧ Lx = 0.1175 := by rw [(n1 h).2]; norm_num
example := n1_2 n1_je

/-- pomozno -/
theorem x_med : 36.912 < 2 * Real.pi * 50 * 0.1175 ∧ 2 * Real.pi * 50 * 0.1175 < 36.914 := ⟨by linarith [pim.1], by linarith [pim.2]⟩
/-- Korak 3.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-3
besedilo: »(b) Reaktanca pri $50\,\mathrm{Hz}$: $X_L = 2\pi f L_x = 2\pi \cdot 50 \cdot 0{,}1175 \approx 36{,}91$ ohma.« -/
theorem n1_3 {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : |2 * Real.pi * 50 * Lx - 36.91| < 0.005 := by
  rw [(n1_2 h).2]; exact med (by linarith [x_med.1]) (by linarith [x_med.2])
example := n1_3 n1_je

/-- pomozno -/
theorem z_med {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : 62.148 < ‖tul Rx Lx 50‖ ∧ ‖tul Rx Lx 50‖ < 62.151 := by
  obtain ⟨a, b⟩ := x_med
  rw [tul_abs, (n1_1 h).2, (n1_2 h).2]
  exact koren_med (by norm_num) (by nlinarith) (by nlinarith)
/-- Korak 4.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-4
besedilo: »Impedanca: $Z = \sqrt{R_x^2 + X_L^2} = \sqrt{50^2 + 36{,}91^2} \approx 62{,}15$ ohma.« -/
theorem n1_4 {Rx Lx ω : ℝ} (h : Nal1 Rx Lx ω) : ‖tul Rx Lx 50‖ = √(Rx ^ 2 + (2 * Real.pi * 50 * Lx) ^ 2) ∧ |√(50 ^ 2 + 36.91 ^ 2) - 62.15| < 0.005 ∧ |‖tul Rx Lx 50‖ - 62.15| < 0.005 := by
  have k := koren_med (u := 50 ^ 2 + 36.91 ^ 2) (lo := 62.146) (hi := 62.15) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨a, b⟩ := z_med h
  exact ⟨tul_abs _ _ _, med (by linarith [k.1]) (by linarith [k.2]), med (by linarith) (by linarith)⟩
example := n1_4 n1_je

/-- Korak 5: tok pri 24 V.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-5
besedilo: »Tok: $I = \dfrac{U}{Z} = \dfrac{24{,}0}{62{,}15} \approx 0{,}386$ ampera.« -/
theorem n1_5 {Rx Lx ω I : ℝ} (h : Nal1 Rx Lx ω) (hI : 24.0 = ‖tul Rx Lx 50‖ * I) : I = 24.0 / ‖tul Rx Lx 50‖ ∧ |24.0 / 62.15 - (0.386 : ℝ)| < 0.0005 ∧ |I - 0.386| < 0.0005 := by
  obtain ⟨a, b⟩ := z_med h
  have p : 0 < ‖tul Rx Lx 50‖ := by linarith
  have e : I = 24.0 / ‖tul Rx Lx 50‖ := by rw [hI]; field_simp
  exact ⟨e, by apply med <;> norm_num, by rw [e]; exact med_del p (by linarith) (by linarith)⟩

/-- pomozno -/
theorem tok_je : 24.0 = ‖tul 50 0.1175 50‖ * (24.0 / ‖tul 50 0.1175 50‖) := by have := (z_med n1_je).1; field_simp
example := n1_5 n1_je tok_je

/-- pomozno -/
theorem k3 : 0.173 < √(0.1 ^ 2 + 0.1 ^ 2 + 0.1 ^ 2 : ℝ) ∧ √(0.1 ^ 2 + 0.1 ^ 2 + 0.1 ^ 2 : ℝ) < 0.1733 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem k4 : 1.0099 < √(0.1 ^ 2 + 0.1 ^ 2 + 1 ^ 2 : ℝ) ∧ √(0.1 ^ 2 + 0.1 ^ 2 + 1 ^ 2 : ℝ) < 1.01 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem odst {a b c x y z : ℝ} (ha : a = x / 100) (hb : b = y / 100) (hc : c = z / 100) : √(a ^ 2 + b ^ 2 + c ^ 2) = √(x ^ 2 + y ^ 2 + z ^ 2) / 100 := by
  rw [ha, hb, hc, kor_del (by norm_num)]; congr 1; ring

/-- Korak 6: vsi trije uporniki 0,1 %.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-6
besedilo: »(c) $R_x$ je produkt in količnik treh upornosti: $u_r(R_x) = \sqrt{0{,}1^2 + 0{,}1^2 + 0{,}1^2} \approx 0{,}17$ odstotka.« -/
theorem n1_6 {c₂ c₃ c₄ u₂ u₃ u₄ : ℝ} (d2 : HasDerivAt (fun x => x * 250 / 5000) c₂ (1000 : ℝ)) (d3 : HasDerivAt (fun x => 1000 * x / 5000) c₃ (250 : ℝ)) (d4 : HasDerivAt (fun x => 1000 * 250 / x) c₄ (5000 : ℝ))
    (h2 : u₂ / 1000 = 0.1 / 100) (h3 : u₃ / 250 = 0.1 / 100) (h4 : u₄ / 5000 = 0.1 / 100) :
    √((c₂ * u₂) ^ 2 + (c₃ * u₃) ^ 2 + (c₄ * u₄) ^ 2) / (1000 * 250 / 5000) = √(0.1 ^ 2 + 0.1 ^ 2 + 0.1 ^ 2) / 100 ∧ |√(0.1 ^ 2 + 0.1 ^ 2 + 0.1 ^ 2) - 0.17| < 0.005 := by
  refine ⟨?_, med (by linarith [k3.1]) (by linarith [k3.2])⟩
  rw [negotovost (by norm_num) (by norm_num) (by norm_num) d2 d3 d4]; exact odst h2 h3 h4
example := n1_6 (u₂ := 1) (u₃ := 0.25) (u₄ := 5) (d2_je 1000 250 5000) (d3_je 1000 250 5000) (d4_je 1000 250 (c := 5000) (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 7: produkt treh količin R₂, R₃, C₄ (odvodi c po njih); dva deleža 0,1 % in eden 1 %.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-7
besedilo: »$L_x$ je produkt dveh upornosti in kapacitivnosti: $u_r(L_x) = \sqrt{0{,}1^2 + 0{,}1^2 + 1^2} \approx 1{,}01$ odstotka.« -/
theorem n1_7 {R₂ R₃ C₄ c₂ c₃ c₄ u₂ u₃ u₄ : ℝ} (p2 : 0 < R₂) (p3 : 0 < R₃) (p4 : 0 < C₄) (d2 : HasDerivAt (fun x => x * R₃ * C₄) c₂ R₂) (d3 : HasDerivAt (fun x => R₂ * x * C₄) c₃ R₃)
    (d4 : HasDerivAt (fun x => R₂ * R₃ * x) c₄ C₄) (h2 : u₂ / R₂ = 0.1 / 100) (h3 : u₃ / R₃ = 0.1 / 100) (h4 : u₄ / C₄ = 1 / 100) :
    √((c₂ * u₂) ^ 2 + (c₃ * u₃) ^ 2 + (c₄ * u₄) ^ 2) / (R₂ * R₃ * C₄) = √(0.1 ^ 2 + 0.1 ^ 2 + 1 ^ 2) / 100 ∧ |√(0.1 ^ 2 + 0.1 ^ 2 + 1 ^ 2) - 1.01| < 0.005 := by
  refine ⟨?_, med (by linarith [k4.1]) (by linarith [k4.2])⟩
  have e2 : c₂ = R₃ * C₄ := d2.unique ((((hasDerivAt_id R₂).mul_const R₃).mul_const C₄).congr_deriv (by ring))
  have e3 : c₃ = R₂ * C₄ := d3.unique ((((hasDerivAt_id R₃).const_mul R₂).mul_const C₄).congr_deriv (by ring))
  have e4 : c₄ = R₂ * R₃ := d4.unique (((hasDerivAt_id C₄).const_mul (R₂ * R₃)).congr_deriv (by ring))
  rw [← odst h2 h3 h4, kor_del (by positivity), e2, e3, e4]
  congr 1; field_simp
example := n1_7 (R₂ := 1) (R₃ := 1) (C₄ := 1) (c₂ := 1) (c₃ := 1) (c₄ := 1) (u₂ := 0.001) (u₃ := 0.001) (u₄ := 0.01) one_pos one_pos one_pos (by simpa using hasDerivAt_id' (1 : ℝ)) (by simpa using hasDerivAt_id' (1 : ℝ))
  (by simpa using hasDerivAt_id' (1 : ℝ)) (by norm_num) (by norm_num) (by norm_num)

/-- Odgovor; z natančnima upornikoma bi se negotovost L_x zmanjšala le z 1,01 % na 1,00 %, z natančnim kondenzatorjem pa na 0,14 %.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#maxwell-odgovor
besedilo: »Odgovor: $R_x = 50\,\Omega$, $L_x \approx 0{,}118\,\mathrm{H}$, tok pri $24\,\mathrm{V}$ in $50\,\mathrm{Hz}$ je okoli $0{,}39\,\mathrm{A}$. Negotovost $R_x$ je $0{,}17\,\%$, negotovost $L_x$ pa $1{,}0\,\%$ in jo skoraj v celoti določa kondenzator:« -/
theorem n1_8 {Rx Lx ω I : ℝ} (h : Nal1 Rx Lx ω) (hI : 24.0 = ‖tul Rx Lx 50‖ * I) : Rx = 50 ∧ |Lx - 0.118| ≤ 0.0005 ∧ |I - 0.39| < 0.005 ∧ |√(0.1 ^ 2 + 0.1 ^ 2 + 0.1 ^ 2) - 0.17| < 0.005 ∧
    |√(0.1 ^ 2 + 0.1 ^ 2 + 1 ^ 2) - 1.0| < 0.05 ∧ √(0 ^ 2 + 0 ^ 2 + 1 ^ 2 : ℝ) = 1 ∧ √(0.1 ^ 2 + 0.1 ^ 2 + 0 ^ 2 : ℝ) < 0.142 := by
  have a := abs_lt.1 (n1_5 h hI).2.2
  refine ⟨(n1_1 h).2, by rw [(n1_2 h).2]; norm_num [abs_le], med (by linarith [a.1]) (by linarith [a.2]), med (by linarith [k3.1]) (by linarith [k3.2]), med (by linarith [k4.1]) (by linarith [k4.2]), by norm_num, ?_⟩
  exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
example := n1_8 n1_je tok_je

/-! ## Naloga 2 -/
/-- Korak 1: vezava A pri 400 Ω.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-1
besedilo: »(a) Vezava A meri vzporedno vezavo: $e_A = -\dfrac{R_x}{R_x + R_V} = -\dfrac{400}{20\,400} \approx -0{,}0196$, torej $-1{,}96\,\%$.« -/
theorem n2_1 {U I Ix IV : ℝ} (hU : U ≠ 0) (h : VezavaA 400 20e3 U I Ix IV) : napaka (U / I) 400 = -(400 / (400 + 20e3)) ∧ (400 / (400 + 20e3) : ℝ) = 400 / 20400 ∧ |-(400 / 20400) - (-0.0196 : ℝ)| < 0.00005 ∧
    |napaka (U / I) 400 - -(1.96 / 100)| < 0.005 / 100 := by
  have e : napaka (U / I) 400 = -(400 / (400 + 20e3)) := by rw [rmA (by norm_num) (by norm_num) hU h, napA (by norm_num) (by norm_num)]
  exact ⟨e, by norm_num, by apply med <;> norm_num, by rw [e]; apply med <;> norm_num⟩
example := n2_1 one_ne_zero (va_je 1 (by norm_num) (by norm_num))

/-- Korak 2: vezava B pri 400 Ω.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-2
besedilo: »Vezava B meri zaporedno vezavo: $e_B = \dfrac{R_A}{R_x} = \dfrac{2}{400} = 0{,}005$, torej $+0{,}5\,\%$.« -/
theorem n2_2 {U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB 400 2 U I Ux UA) : napaka (U / I) 400 = 2 / 400 ∧ (2 / 400 : ℝ) = 0.005 ∧ (0.005 : ℝ) = 0.5 / 100 := by
  rw [rmB hI h, napB]; norm_num
example := n2_2 one_ne_zero (vb_je 400 2 1)

/-- Korak 3: razmerje napak in mejna upornost.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-3
besedilo: »Vezava B ima skoraj štirikrat manjšo napako. Enako pove mejna upornost: $R_g = \sqrt{2 \cdot 20\,000} = 200$ ohmov, upornik pa ima več.« -/
theorem n2_3 : (400 / 20400) / 0.005 < (4 : ℝ) ∧ (3.9 : ℝ) < (400 / 20400) / 0.005 ∧ √(2 * 20000) = 200 ∧ (200 : ℝ) < 400 := ⟨by norm_num, by norm_num, koren_je (by norm_num) (by norm_num), by norm_num⟩

/-- Podatki naloge 2 (b). -/
abbrev Nal2 (Rx Ux UA : ℝ) : Prop := VezavaB Rx 2 12.06 0.0300 Ux UA
/-- pomozno -/
theorem n2_je : Nal2 400 12 0.06 := by constructor <;> norm_num
/-- Korak 4: odčitka dasta R_x + R_A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-4
besedilo: »(b) $R_m = \dfrac{12{,}06}{0{,}0300} = 402$ ohma.« -/
theorem n2_4 {Rx Ux UA : ℝ} (h : Nal2 Rx Ux UA) : Rx + 2 = 12.06 / 0.0300 ∧ (12.06 / 0.0300 : ℝ) = 402 := ⟨(rmB (by norm_num) h).symm, by norm_num⟩
example := n2_4 n2_je

/-- Korak 5.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-5
besedilo: »Popravek vezave B: $R_x = R_m - R_A = 402 - 2 = 400$ ohmov.« -/
theorem n2_5 {Rx Ux UA : ℝ} (h : Nal2 Rx Ux UA) : Rx = 402 - 2 ∧ Rx = 400 := by have := n2_4 h; constructor <;> linarith
example := n2_5 n2_je

/-- Korak 6: pogoj enakih napak.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-6
besedilo: »(c) Pogoj $|e_A| = e_B$: $\dfrac{R_x}{R_x + R_V} = \dfrac{R_A}{R_x}$, torej $R_x^2 - R_A R_x - R_A R_V = 0$.« -/
theorem n2_6 {Rx RA RV : ℝ} (hx : 0 < Rx) (ha : 0 < RA) (hv : 0 < RV) : (|napaka (Rx * RV / (Rx + RV)) Rx| = napaka (Rx + RA) Rx ↔ Rx / (Rx + RV) = RA / Rx) ∧ (Rx / (Rx + RV) = RA / Rx ↔ Rx ^ 2 - RA * Rx - RA * RV = 0) := by
  constructor
  · rw [napA hx hv, napB, abs_neg, abs_of_pos (by positivity)]
  · rw [div_eq_div_iff (by positivity) hx.ne']; have := ha; constructor <;> intro h <;> linarith
example := n2_6 (Rx := 200) (RA := 2) (RV := 20000) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem meja_t {Rx RA RV : ℝ} (hx : 0 < Rx) (ha : 0 < RA) (hv : 0 < RV) : Rx ^ 2 - RA * Rx - RA * RV = 0 ↔ Rx = (RA + √(RA ^ 2 + 4 * RA * RV)) / 2 := by
  have s := Real.sq_sqrt (show 0 ≤ RA ^ 2 + 4 * RA * RV by positivity)
  have p : 0 < √(RA ^ 2 + 4 * RA * RV) := by positivity
  have q : RA < √(RA ^ 2 + 4 * RA * RV) := Real.lt_sqrt_of_sq_lt (by nlinarith [mul_pos ha hv])
  constructor
  · intro h
    have : (2 * Rx - RA - √(RA ^ 2 + 4 * RA * RV)) * (2 * Rx - RA + √(RA ^ 2 + 4 * RA * RV)) = 0 := by linear_combination 4 * h - s
    rcases mul_eq_zero.1 this with k | k <;> linarith
  · rintro e
    rw [e]; linear_combination s / 4
/-- pomozno -/
theorem k201 : 400.0049 < √(2 ^ 2 + 4 * 2 * 20000 : ℝ) ∧ √(2 ^ 2 + 4 * 2 * 20000 : ℝ) < 400.0051 := koren_med (by norm_num) (by norm_num) (by norm_num)
/-- Korak 7: pozitivna rešitev.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-7
besedilo: »Pozitivna rešitev: $R_x = \dfrac{R_A + \sqrt{R_A^2 + 4 R_A R_V}}{2} = \dfrac{2 + \sqrt{4 + 160\,000}}{2} \approx 201{,}0$ ohma.« -/
theorem n2_7 {Rx RA RV : ℝ} (hx : 0 < Rx) (ha : 0 < RA) (hv : 0 < RV) (h : Rx ^ 2 - RA * Rx - RA * RV = 0) : Rx = (RA + √(RA ^ 2 + 4 * RA * RV)) / 2 ∧ √(2 ^ 2 + 4 * 2 * 20000 : ℝ) = √(4 + 160000) ∧
    |(2 + √(4 + 160000)) / 2 - (201.0 : ℝ)| < 0.05 := by
  have k := k201
  have e : (2 ^ 2 + 4 * 2 * 20000 : ℝ) = 4 + 160000 := by norm_num
  rw [e] at k
  exact ⟨(meja_t hx ha hv).1 h, by rw [e], med (by linarith [k.1]) (by linarith [k.2])⟩
example := n2_7 (Rx := 2) (RA := 1) (RV := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Odgovor: točna meja R, približek 200 Ω in napaka obeh vezav pri R.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#napaka-odgovor
besedilo: »Točna meja je $201{,}0\,\Omega$, približek $R_g = 200\,\Omega$ se od nje razlikuje za $0{,}5\,\%$ (za približno $R_A/2$), ker je $R_g \ll R_V$. Pri obeh vezavah je tam napaka okoli $1\,\%$.« -/
theorem n2_8 {R : ℝ} (hR : 0 < R) (h : |napaka (R * 20000 / (R + 20000)) R| = napaka (R + 2) R) : |R - 201.0| < 0.05 ∧ √(2 * 20000) = 200 ∧ |(R - 200) / R - 0.5 / 100| < 0.05 / 100 ∧ |(R - 200) - 2 / 2| < 0.05 ∧
    |napaka (R + 2) R - 1 / 100| < 0.05 / 100 := by
  have e := (meja_t hR two_pos (by norm_num)).1 ((n2_6 hR two_pos (by norm_num)).2.1 ((n2_6 hR two_pos (by norm_num)).1.1 h))
  have k := k201
  have r1 : 201.0024 < R := by linarith [k.1]
  have r2 : R < 201.0026 := by linarith [k.2]
  refine ⟨med (by linarith) (by linarith), n2_3.2.2.1, med_del hR (by linarith) (by linarith), med (by linarith) (by linarith), ?_⟩
  rw [napB]; exact med_del hR (by linarith) (by linarith)

/-- pomozno -/
theorem n28_je : ∃ R : ℝ, 0 < R ∧ |napaka (R * 20000 / (R + 20000)) R| = napaka (R + 2) R := by
  have p : 0 < (2 + √(2 ^ 2 + 4 * 2 * 20000 : ℝ)) / 2 := by positivity
  exact ⟨_, p, (n2_6 p two_pos (by norm_num)).1.2 ((n2_6 p two_pos (by norm_num)).2.2 ((meja_t p two_pos (by norm_num)).2 rfl))⟩
example := n28_je.imp fun _ h => n2_8 h.1 h.2

/-! ## Naloga 3 in Bolj natančno -/
/-- Korak 2: potenciala srednjih točk, ko skozi indikator ne teče tok.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpeljava-2
besedilo: »Potencial leve srednje točke: $V_L = U_0 \dfrac{R_3}{R_x + R_3}$. Potencial desne: $V_D = U_0 \dfrac{R_4}{R_2 + R_4}$.« -/
theorem n3_2 {U₀ Rx R₂ R₃ R₄ RG VL VD : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD 0) : VL = U₀ * (R₃ / (Rx + R₃)) ∧ VD = U₀ * (R₄ / (R₂ + R₄)) := by
  obtain ⟨a, b, -⟩ := (most h1 h2 h3 h4).1 h; exact ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem m1_je : Most 9 (100 * 1078 / 1000) 100 1078 1000 50 (9 * (1000 / (100 + 1000))) (9 * (1000 / (100 + 1000))) 0 := mo_je 9 50 (by norm_num) (by norm_num) (by norm_num)
example := n3_2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) m1_je

/-- Korak 3: enaka potenciala dasta enaki delilni razmerji.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpeljava-3
besedilo: »Ravnovesje pomeni $V_L = V_D$: $\dfrac{R_3}{R_x + R_3} = \dfrac{R_4}{R_2 + R_4}$.« -/
theorem n3_3 {U₀ Rx R₂ R₃ R₄ RG VL VD : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD 0) : VL = VD ∧ R₃ / (Rx + R₃) = R₄ / (R₂ + R₄) := by
  have e : VL = VD := by have := h.indikator; linarith
  obtain ⟨a, b⟩ := n3_2 h1 h2 h3 h4 h
  exact ⟨e, mul_left_cancel₀ hU (by rw [← a, ← b, e])⟩
example := n3_3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) m1_je

/-- Korak 4: križno množenje.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpeljava-4
besedilo: »Križno množenje: $R_3 R_2 + R_3 R_4 = R_4 R_x + R_4 R_3$. Člen $R_3 R_4$ se odšteje in ostane $R_x R_4 = R_2 R_3$, torej $R_x = \dfrac{R_2 R_3}{R_4}$.« -/
theorem n3_4 {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : R₃ / (Rx + R₃) = R₄ / (R₂ + R₄)) : R₃ * R₂ + R₃ * R₄ = R₄ * Rx + R₄ * R₃ ∧ Rx * R₄ = R₂ * R₃ ∧ Rx = R₂ * R₃ / R₄ := by
  rw [div_eq_div_iff (by positivity) (by positivity)] at h
  exact ⟨by linarith, by linarith, by rw [eq_div_iff h4.ne']; linarith⟩
example := n3_4 (Rx := 1) (R₂ := 1) (R₃ := 1) (R₄ := 1) one_pos one_pos one_pos one_pos rfl

/-- Korak 5: U₀ se pokrajša; razlika potencialov neobremenjenih delilnikov je sorazmerna z U₀.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpeljava-5
besedilo: »$U_0$ nastopa na obeh straneh enačbe $V_L = V_D$ kot enak faktor in se pokrajša. Vpliva le na to, kako velika je razlika $V_L - V_D$ pri majhnem neravnovesju, torej na občutljivost.« -/
theorem n3_5 {Rx R₂ R₃ R₄ : ℝ} {VL VD : ℝ → ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hL : ∀ U, (U - VL U) / Rx = VL U / R₃) (hD : ∀ U, (U - VD U) / R₂ = VD U / R₄) :
    (∀ U U', U ≠ 0 → U' ≠ 0 → (VL U = VD U ↔ VL U' = VD U')) ∧ ∀ U, VL U - VD U = U * (R₃ / (Rx + R₃) - R₄ / (R₂ + R₄)) := by
  have i := izpit_ravnovesje h1 h2 h3 h4 hL hD
  refine ⟨fun U U' a b => (i U a).trans (i U' b).symm, fun U => ?_⟩
  rw [(delilnik h1.ne' h3.ne' (by positivity)).1 (hL U), (delilnik h2.ne' h4.ne' (by positivity)).1 (hD U)]; ring
example := n3_5 (Rx := 1) (R₂ := 1) (R₃ := 1) (R₄ := 1) (VL := fun U => U / 2) (VD := fun U => U / 2) one_pos one_pos one_pos one_pos (fun _ => by ring) (fun _ => by ring)
example := (n3_5 (Rx := 1) (R₂ := 1) (R₃ := 1) (R₄ := 1) (VL := fun U => U / 2) (VD := fun U => U / 2) one_pos one_pos one_pos one_pos (fun _ => by ring) (fun _ => by ring)).1 1 2 one_ne_zero two_ne_zero

/-- Korak 6: ničla indikatorja ni odvisna od njegove notranje upornosti.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#izpeljava-6
besedilo: »Indikator: v ravnovesju je napetost na njem nič in skozenj ne teče tok, zato mostu ne obremenjuje, ne glede na svojo notranjo upornost. Ta upornost vpliva samo na to, kako majhno neravnovesje še opaziš.« -/
theorem n3_6 {U₀ Rx R₂ R₃ R₄ RG RG' VL VD IG VL' VD' IG' : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hG : 0 ≤ RG) (hG' : 0 ≤ RG') (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG)
    (h' : Most U₀ Rx R₂ R₃ R₄ RG' VL' VD' IG') : (IG = 0 ↔ IG' = 0) ∧ (IG = 0 → VL - VD = 0) :=
  ⟨(ravnovesje hU h1 h2 h3 h4 hG h).trans (ravnovesje hU h1 h2 h3 h4 hG' h').symm, fun e => by rw [h.indikator, e, mul_zero]⟩
example := n3_6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num : (0 : ℝ) ≤ 7) m1_je (mo_je 9 7 (by norm_num) (by norm_num) (by norm_num))
example := (n3_6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num : (0 : ℝ) ≤ 7) m1_je (mo_je 9 7 (by norm_num) (by norm_num) (by norm_num))).2 rfl

/-- Prevelik R_x zniža levo srednjo točko pod desno (indikator brez obremenitve).
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#libela
besedilo: »Če je $R_x$ prevelika, leva prečka zdrsne niže kot desna in indikator se odkloni v eno smer. Ko nastaviš $R_3$ tako, da sta prečki na isti višini, je libela vodoravna: most je v ravnovesju.« -/
theorem libela {U Rx R₂ R₃ R₄ VL VD : ℝ} (hU : 0 < U) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hL : (U - VL) / Rx = VL / R₃) (hD : (U - VD) / R₂ = VD / R₄) (h : R₂ * R₃ / R₄ < Rx) : VL < VD := by
  rw [(delilnik h1.ne' h3.ne' (by positivity)).1 hL, (delilnik h2.ne' h4.ne' (by positivity)).1 hD]
  refine mul_lt_mul_of_pos_left ?_ hU
  rw [div_lt_iff₀ h4] at h
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]; linarith
example := libela (U := 3) (Rx := 2) (R₂ := 1) (R₃ := 1) (R₄ := 1) (VL := 1) (VD := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vezava A meri vzporedno vezavo.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#tocna-a
besedilo: »Izmeriš vzporedno vezavo: $R_m = \dfrac{R_x R_V}{R_x + R_V}$. Relativna napaka je« -/
theorem tocna_a {Rx RV U I Ix IV : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) : U / I = Rx * RV / (Rx + RV) ∧ U / I = 1 / (1 / Rx + 1 / RV) :=
  ⟨rmA hx hv hU h, (tabela_a hx hv hU h).2.1⟩
example := tocna_a (by norm_num) (by norm_num) (by norm_num) ug_a

/-- Točna relativna napaka vezave A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#tocna-napaka-a
besedilo: »$$e_A = -\frac{R_x}{R_x + R_V}$$« -/
theorem tocna_napaka {Rx RV U I Ix IV e : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hU : U ≠ 0) (h : VezavaA Rx RV U I Ix IV) (he : e = (U / I - Rx) / Rx) : e = -(Rx / (Rx + RV)) := by
  rw [he, rmA hx hv hU h]; exact napA hx hv
example := tocna_napaka (by norm_num) (by norm_num) (by norm_num) ug_a rfl

/-- Vezava B in mejna upornost iz približka.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#priblizna-meja
besedilo: »Pri vezavi B je $R_m = R_x + R_A$ in $e_B = R_A/R_x$. Iz $|e_A| = e_B$ in približka $R_x \ll R_V$ sledi $R_x^2 = R_A R_V$, torej $R_g = \sqrt{R_A R_V}$.« -/
theorem priblizna {Rx RA RV U I Ux UA : ℝ} (hx : 0 < Rx) (hv : 0 < RV) (hI : I ≠ 0) (h : VezavaB Rx RA U I Ux UA) :
    U / I = Rx + RA ∧ napaka (U / I) Rx = RA / Rx ∧ (Rx / RV = RA / Rx ↔ Rx ^ 2 = RA * RV) ∧ (Rx ^ 2 = RA * RV ↔ Rx = √(RA * RV)) := by
  have a : Rx / RV = RA / Rx ↔ Rx ^ 2 = RA * RV := by rw [div_eq_div_iff hv.ne' hx.ne', sq]
  exact ⟨rmB hI h, (tabela_b hI h).2, a, a.symm.trans (meja hx hv).1⟩
example := priblizna (RV := 1000) (by norm_num) (by norm_num) (by norm_num) ug_b

/-! ## Kviz -/
/-- V ravnovesju ni napetosti in ne toka skozi indikator.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-ni-toka
besedilo: »V ravnovesju sta srednji točki na istem potencialu, zato skozi indikator ne teče tok.« -/
theorem kviz_1 {U₀ Rx R₂ R₃ R₄ RG VL VD IG : ℝ} (hG : 0 < RG) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD IG) (e : VL = VD) : IG = 0 := by
  have := h.indikator; rw [e, sub_self] at this; exact (mul_eq_zero.1 this.symm).resolve_left hG.ne'
example := kviz_1 (by norm_num) m1_je rfl

/-- Pri drugi napetosti vira se oba potenciala spremenita v razmerju napetosti.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-vir
besedilo: »Obe stranici sta delilnika, zato se potenciala srednjih točk spremenita v enakem razmerju. Napetost vpliva le na občutljivost.« -/
theorem kviz_2 {U U' Rx R₂ R₃ R₄ RG VL VD VL' VD' : ℝ} (hU : U ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Most U Rx R₂ R₃ R₄ RG VL VD 0) (h' : Most U' Rx R₂ R₃ R₄ RG VL' VD' 0) :
    VL' = U' / U * VL ∧ VD' = U' / U * VD := by
  obtain ⟨a, b⟩ := n3_2 h1 h2 h3 h4 h
  obtain ⟨a', b'⟩ := n3_2 h1 h2 h3 h4 h'
  rw [a, b, a', b']; constructor <;> field_simp
example := kviz_2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) m1_je (mo_je 18 50 (by norm_num) (by norm_num) (by norm_num))

/-- Produkta sosednjih vej v ravnovesju nista enaka (senzor); enaka sta le pri R₂ = R₄.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-sosednji
besedilo: »To množi sosednji veji. Enaka sta produkta nasprotnih vej.« -/
theorem kviz_3 {Rx R₂ R₃ R₄ : ℝ} (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Uravn Rx R₂ R₃ R₄) : Rx * R₄ = R₂ * R₃ ∧ (Rx * R₂ = R₃ * R₄ ↔ R₂ = R₄) ∧ (107.8 * 100 : ℝ) ≠ 1078 * 1000 := by
  have z := zamenjani h1 h2 h3 h4 h
  exact ⟨z.1, by rw [← z.2.1, eq_div_iff h2.ne'], by norm_num⟩
example := kviz_3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) pt_je

/-- Pravilni odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-ravnovesje
besedilo: »V ravnovesju je razlika potencialov med srednjima točkama nič, zato je $R_x R_4 = R_2 R_3$ in $R_x = R_2 R_3 / R_4$.« -/
theorem kviz_4 {U₀ Rx R₂ R₃ R₄ RG VL VD : ℝ} (hU : U₀ ≠ 0) (h1 : 0 < Rx) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (h : Most U₀ Rx R₂ R₃ R₄ RG VL VD 0) : VL - VD = 0 ∧ Rx * R₄ = R₂ * R₃ ∧ Rx = R₂ * R₃ / R₄ := by
  have a := n3_3 hU h1 h2 h3 h4 h
  exact ⟨sub_eq_zero.2 a.1, (n3_4 h1 h2 h3 h4 a.2).2⟩
example := kviz_4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) m1_je

/-- Obrnjeno razmerje da 4,73 Ω namesto 473 Ω.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-obrnjeno
besedilo: »Razmerje si obrnil: $R_3 R_4 / R_2$. Pravilno je $R_x = R_2 R_3 / R_4$.« -/
theorem kviz_5 {Rx : ℝ} (h1 : 0 < Rx) (h : Uravn Rx 1000 47.3 100) : (47.3 * 100 / 1000 : ℝ) = 4.73 ∧ Rx = 1000 * 47.3 / 100 ∧ Rx ≠ 4.73 := by
  rw [(ura h1 (by norm_num) (by norm_num) (by norm_num)).1 h]; norm_num

/-- pomozno -/
theorem kv_je : Uravn 473 1000 47.3 100 := (ura (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)
example := kviz_5 (by norm_num) kv_je

/-- Upor R₃ v imenovalcu da 2114 Ω.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-imenovalec
besedilo: »To je $R_2 R_4 / R_3$: nastavljivi upor je pristal v imenovalcu. $R_3$ je v števcu, ker je nasproti $R_2$ v isti enačbi produktov.« -/
theorem kviz_6 : |1000 * 100 / 47.3 - (2114 : ℝ)| < 0.5 ∧ (1000 * 100 / 47.3 : ℝ) ≠ 473 := ⟨by apply med <;> norm_num, by norm_num⟩

/-- Pravilni odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-473
besedilo: »$R_x = \dfrac{R_2 R_3}{R_4} = \dfrac{1000 \cdot 47{,}3}{100}\,\Omega = 473\,\Omega$.« -/
theorem kviz_7 {Rx : ℝ} (h1 : 0 < Rx) (h : Uravn Rx 1000 47.3 100) : Rx = 1000 * 47.3 / 100 ∧ Rx = 473 := by rw [(ura h1 (by norm_num) (by norm_num) (by norm_num)).1 h]; norm_num
example := kviz_7 (by norm_num) kv_je

/-- Enosmerna meritev da ravno upornost navitja.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-enosmerno
besedilo: »Pove: pri enosmernem toku je $X_L = 0$, zato izmeriš ravno upornost navitja.« -/
theorem kviz_8 {R L U I : ℝ} (hR : 0 < R) (hI : I ≠ 0) (h : U = ‖tul R L 0‖ * I) : 2 * Real.pi * 0 * L = 0 ∧ U / I = R := by
  rw [tul_0 hR.le] at h; exact ⟨by ring, (izmerjena hI h).symm⟩
example := kviz_8 (R := 15) (L := 0.25) (by norm_num) one_ne_zero rfl

/-- Deljenje z 2πf je pravilno, deljenje z f da 2π-krat preveč.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-dva-pi
besedilo: »Reaktanca je $X_L = \omega L = 2\pi f L$, zato je deljenje z $2\pi f$ pravilno.« -/
theorem kviz_9 {L f ω XL : ℝ} (hL : 0 < L) (hf : 0 < f) (hw : ω = 2 * Real.pi * f) (hX : XL = ω * L) : XL = 2 * Real.pi * f * L ∧ L = XL / (2 * Real.pi * f) ∧ XL / f = 2 * Real.pi * L ∧ L < XL / f := by
  have p := pim.1
  have e : XL / f = 2 * Real.pi * L := by rw [hX, hw]; field_simp
  refine ⟨by rw [hX, hw], by rw [hX, hw]; field_simp, e, by rw [e]; nlinarith⟩
example := kviz_9 (L := 0.25) (f := 50) (by norm_num) (by norm_num) rfl rfl

/-- Pravilni odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-kateti
besedilo: »$X_L = \sqrt{80^2 - 15^2}\,\Omega \approx 78{,}6\,\Omega$ in ne $65\,\Omega$, saj sta $R$ in $X_L$ pravokotni komponenti impedance.« -/
theorem kviz_10 {R L f : ℝ} (hL : 0 < L) (hf : 0 < f) (hR : R = 15) (hZ : ‖tul R L f‖ = 80) : 2 * Real.pi * f * L = √(80 ^ 2 - 15 ^ 2) ∧ |√(80 ^ 2 - 15 ^ 2) - 78.6| < 0.05 ∧ (80 - 15 : ℝ) = 65 ∧ 2 * Real.pi * f * L ≠ 65 := by
  have e := reak (R := R) hL hf
  rw [hZ, hR] at e
  have k := k6175
  rw [← e, show (80 : ℝ) ^ 2 - 15 ^ 2 = 6175 by norm_num]
  exact ⟨rfl, med (by linarith [k.1]) (by linarith [k.2]), by norm_num, fun q => by rw [q] at k; linarith [k.1]⟩
example := kviz_10 ven_je.L0 (by norm_num) rfl (ventil_2 ven_je).2

/-- Padec na R_A je 2 % napetosti merjenca.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-padec
besedilo: »Pravi tok ni dovolj: pri $10\,\Omega$ je padec na $R_A$ kar $2\,\%$ napetosti. Odločata obe notranji upornosti.« -/
theorem kviz_11 {U I Ux UA : ℝ} (hI : I ≠ 0) (h : VezavaB 10 0.2 U I Ux UA) : UA / Ux = 2 / 100 := by
  rw [h.ampermeter, h.merjenec]; field_simp; norm_num
example := kviz_11 one_ne_zero (vb_je 10 0.2 1)

/-- Mejna upornost je okoli 63 Ω, pod njo je boljša vezava A.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-meja
besedilo: »Primerjaj z mejno upornostjo $\sqrt{R_A R_V} \approx 63\,\Omega$, ne samo z $R_V$. Pod njo je vezava A boljša.« -/
theorem kviz_12 : |√(0.2 * 20e3) - 63| < 0.5 ∧ (10 : ℝ) < √(0.2 * 20e3) ∧ ∀ Rx : ℝ, 0 < Rx → Rx < √(0.2 * 20e3) → |napaka (Rx * 20e3 / (Rx + 20e3)) Rx| < |napaka (Rx + 0.2) Rx| := by
  have k := koren_med (u := 0.2 * 20e3) (lo := 63.2) (hi := 63.3) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨med (by linarith [k.1]) (by linarith [k.2]), lt_trans (by norm_num) k.1, fun Rx hx h => ((povzetek_meja hx (by norm_num) (by norm_num)).1 h).2⟩
example := kviz_12.2.2 10 (by norm_num) kviz_12.2.1

/-- Pravilni odgovor.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-vezava-a
besedilo: »Vezava A: $|e_A| \approx R_x/R_V = 10/20\,000 = 0{,}05\,\%$. Vezava B: $e_B = R_A/R_x = 0{,}2/10 = 2\,\%$. Ker je $10\,\Omega < R_g \approx 63\,\Omega$, izbereš vezavo A.« -/
theorem kviz_13 : |(|napaka (10 * 20e3 / (10 + 20e3)) 10| - 10 / 20000)| < 0.001 / 100 ∧ (10 / 20000 : ℝ) = 0.05 / 100 ∧ napaka (10 + 0.2) 10 = 0.2 / 10 ∧ (0.2 / 10 : ℝ) = 2 / 100 ∧
    |napaka (10 * 20e3 / (10 + 20e3)) 10| < |napaka (10 + 0.2) 10| := by
  have a := kviz_12.2.2 10 (by norm_num) kviz_12.2.1
  refine ⟨?_, by norm_num, napB, by norm_num, a⟩
  rw [napA (by norm_num) (by norm_num), abs_neg, abs_of_pos (show (0 : ℝ) < 10 / (10 + 20e3) by norm_num)]; apply med <;> norm_num

/-- pomozno -/
theorem ko_je : ‖tul 120 (√832000 / (2 * Real.pi * 50)) 50‖ = 920 := by
  have p := Real.pi_pos
  have : 2 * Real.pi * 50 * (√832000 / (2 * Real.pi * 50)) = √832000 := by field_simp
  rw [tul_abs, this, Real.sq_sqrt (by norm_num)]; exact koren_je (by norm_num) (by norm_num)

/-- Pojasnilo: večino impedance prispeva reaktanca.
trditev: UNI-ULFE-MERITVE/merjenje-upornosti-in-impedance#kviz-reaktanca
besedilo: »Ohmmeter meri z enosmernim tokom in pokaže le $R$. Pri izmenični napetosti je $Z = U/I = 920\,\Omega$; večino tega prispeva reaktanca $X_L = \sqrt{920^2 - 120^2}\,\Omega \approx 912\,\Omega$.« -/
theorem kviz_15 {R L I : ℝ} (hL : 0 < L) (hI : I = 0.25) (hR : R = 120) (h : 230 = ‖tul R L 50‖ * I) : 230 / I = 920 ∧ ‖tul R L 50‖ = 920 ∧ 2 * Real.pi * 50 * L = √(920 ^ 2 - 120 ^ 2) ∧ |√(920 ^ 2 - 120 ^ 2) - 912| < 0.5 ∧
    120 < √(920 ^ 2 - 120 ^ 2) := by
  have z : ‖tul R L 50‖ = 920 := by rw [hI] at h; linarith
  have e := reak (R := R) hL (f := 50) (by norm_num)
  rw [z, hR] at e
  have k := koren_med (u := 920 ^ 2 - 120 ^ 2) (lo := 912) (hi := 912.2) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [hI]; norm_num, z, e.symm, med (lt_trans (by norm_num) k.1) (k.2.trans (by norm_num)), lt_trans (by norm_num) k.1⟩
example := kviz_15 (I := 0.25) (show 0 < √832000 / (2 * Real.pi * 50) by have := Real.pi_pos; positivity) rfl rfl (by rw [ko_je]; norm_num)

end Evklid.Lekcije.UNI_ULFE_MERITVE.MerjenjeUpornostiInImpedance
