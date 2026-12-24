/-
vir: content/lessons/UNI-ULBF-CPEDO/voda-v-tleh.md
sha256: 0cabe31f9031935c6546d6c312ba6548a688425e2ba50877ff459bbac1f6992e
Model: vodni potenciali so realna števila v Pa (1 kPa = 1000 Pa), deleži so števila med 0 in 1 (kjer piše %, stotine), debeline plasti v mm (kjer piše m, v metrih), volumske gostote v
g/cm³, koncentracije v mol/m³. Zakoni modela so: višina vodnega stolpca iz |Ψ| = ρgh z ρ = 1000 kg/m³ in g = 9,81 m/s², van 't Hoffova enačba Ψ_o = −icRT z R = 8,314 J/(mol K) in i = 2
za NaCl, skupni potencial kot vsota delov, voda teče od višjega k nižjemu skupnemu potencialu (`Tece`). Zaloga vode v plasti je prostornina vode na površino. »≈« so meje na pol
enote zadnjega zapisanega mesta; vrednosti pF so računane z g = 9,81.
Ni v Leanu: definicija vodnega potenciala in njegovih delov, izmerjene vrednosti PK in TV, velikosti por, obnašanje korenin in celic, tok tla–rastlina–zrak, laboratorijski
postopek, namakanje in izpiranje nitrata, zasoljenost v praksi, analogija z gobo, brodolomec, besedila nalog, opisna vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULBF_CPEDO.VodaVTleh

/-! ## Orodje -/

/-- pomozno -/
theorem lg_pot (n : ℤ) : Real.logb 10 ((10 : ℝ) ^ n) = n := by
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- Meji za log₁₀ x iz celih potenc.
pomozno -/
theorem lgt {x t e : ℝ} (q q' : ℕ) (a b : ℤ)
    (h : 0 < x ∧ 0 < q ∧ 0 < q' ∧ (10 : ℝ) ^ a < x ^ q ∧ x ^ q' < (10 : ℝ) ^ b ∧ t - e ≤ (a : ℝ) / q ∧ (b : ℝ) / q' ≤ t + e) : |Real.logb 10 x - t| < e := by
  obtain ⟨hx, hq, hq', A, B, T1, T2⟩ := h
  have k1 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (zpow_pos (by norm_num) a) (pow_pos hx q)).2 A
  have k2 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (pow_pos hx q') (zpow_pos (by norm_num) b)).2 B
  rw [lg_pot, Real.logb_pow] at k1 k2
  have m1 : (a : ℝ) / q < Real.logb 10 x := by rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith
  have m2 : Real.logb 10 x < (b : ℝ) / q' := by rw [lt_div_iff₀ (by exact_mod_cast hq')]; linarith
  rw [abs_lt]; constructor <;> linarith

/-- Višina vodnega stolpca v metrih za (negativni) potencial Ψ v Pa: |Ψ| = ρ g h. -/
noncomputable def stolpec (Ψ : ℝ) : ℝ := |Ψ| / (1000 * 9.81)
/-- pF = log₁₀ h, h v centimetrih. -/
noncomputable def pF (Ψ : ℝ) : ℝ := Real.logb 10 (100 * stolpec Ψ)
/-- Osmotski potencial Ψ_o = −i c R T (van 't Hoff). -/
def osm (i c T : ℝ) : ℝ := -(i * c * 8.314 * T)
/-- Rastlinam dostopna voda v plasti debeline z. -/
def rdv (pk tv z : ℝ) : ℝ := (pk - tv) * z
/-- Volumski delež iz masnega (ρ_v v g/cm³, ρ_voda = 1 g/cm³). -/
noncomputable def teta (w ρv : ℝ) : ℝ := w * (ρv / 1)
/-- Voda teče od točke s skupnim potencialom A k točki s potencialom B. -/
def Tece (A B : ℝ) : Prop := B < A

/-- pomozno -/
theorem st {x : ℝ} (h : 0 ≤ x) : stolpec (-x) = x / 9810 := by unfold stolpec; rw [abs_neg, abs_of_nonneg h]; norm_num

/-- pomozno -/
theorem pF33 : |pF (-33000) - 2.5| < 0.05 := by unfold pF; rw [st (by norm_num)]; exact lgt 2 11 5 28 (by norm_num)
/-- pomozno -/
theorem pF1500 : |pF (-1500000) - 4.2| < 0.05 := by unfold pF; rw [st (by norm_num)]; exact lgt 6 4 25 17 (by norm_num)
/-- pomozno -/
theorem pF10 : |pF (-10000) - 2| < 0.05 := by unfold pF; rw [st (by norm_num)]; exact lgt 1 45 2 91 (by norm_num)

/-- pF narašča z močjo sesanja.
pomozno -/
theorem pF_raste {x y : ℝ} (hx : 0 < x) (h : x < y) : pF (-x) < pF (-y) := by
  unfold pF; rw [st hx.le, st (hx.trans h).le, Real.logb_lt_logb_iff (by norm_num) (by positivity) (by have := hx.trans h; positivity)]; linarith

/-! ## Razlaga -/

/-- Preglednica: −33 kPa ustreza pF 2,5.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tabela-pk
besedilo: »| $-33$ | $2{,}5$ | poljska kapaciteta |« -/
theorem tabela_pk : |pF (-33 * 1000) - 2.5| < 0.05 := by have := pF33; norm_num at this ⊢; exact this

/-- Preglednica: −1500 kPa ustreza pF 4,2.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tabela-tv
besedilo: »| $-1500$ | $4{,}2$ | točka venenja |« -/
theorem tabela_tv : |pF (-1500 * 1000) - 4.2| < 0.05 := by have := pF1500; norm_num at this ⊢; exact this

/-- Preglednica: −10⁵ kPa ustreza pF približno 6.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tabela-suha
besedilo: »| $-10^5$ | $\approx 6$ | zračno suha tla |« -/
theorem tabela_suha : |pF (-(10 ^ 5 * 1000)) - 6| < 0.05 := by unfold pF; rw [st (by norm_num)]; exact lgt 1 21 6 127 (by norm_num)

/-- Preglednica tekstur, pesek (v % vode).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tekstura-pesek
besedilo: »| pesek | $12\,\%$ | $5\,\%$ | $7\,\%$ |« -/
theorem tekstura_pesek : rdv 12 5 1 = 7 := by norm_num [rdv]
/-- Preglednica tekstur, ilovica (v % vode).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tekstura-ilovica
besedilo: »| ilovica | $32\,\%$ | $14\,\%$ | $18\,\%$ |« -/
theorem tekstura_ilovica : rdv 32 14 1 = 18 := by norm_num [rdv]
/-- Preglednica tekstur, glina (v % vode).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#tekstura-glina
besedilo: »| glina | $44\,\%$ | $28\,\%$ | $16\,\%$ |« -/
theorem tekstura_glina : rdv 44 28 1 = 16 := by norm_num [rdv]

/-- Seznam (PK, TV) v % za pesek, ilovico in glino. -/
def tla : List (ℕ × ℕ) := [(12, 5), (32, 14), (44, 28)]

/-- Ilovica ima med tremi tlemi največjo razliko PK − TV (18), glina največjo PK (44); vrstni red po PK torej ne da vrstnega reda po RDV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#najdlje-zdrzi
besedilo: »Na ilovici, ker ima največjo RDV ($18\,\%$). Glina ima sicer največ vode, a ko vsebnost pade na $28\,\%$, je preostanek nedostopen. Odloča razlika PK − TV, ne PK.« -/
theorem najdlje_zdrzi : (∀ t ∈ tla, t.2 ≤ t.1 ∧ t.1 - t.2 ≤ 32 - 14 ∧ (t.1 - t.2 = 18 → t = (32, 14))) ∧ (32 - 14 = 18) ∧ ∀ t ∈ tla, t.1 ≤ 44 := by decide
example := najdlje_zdrzi.1 (12, 5) (by decide)

/-- Vodni stolpec in pF: 10 cm vode je približno 1 kPa; za −33 kPa in −1500 kPa sta višini 336 cm in 15 300 cm (na tri veljavna mesta).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#stolpec-in-pf
besedilo: »Sesanje pogosto podajamo kot višino vodnega stolpca $h$ v centimetrih ($10\,\mathrm{cm} \approx 1\,\mathrm{kPa}$) in njen logaritem $\mathrm{pF} = \log_{10} h$. Za $-33\,\mathrm{kPa}$ je $h \approx 336\,\mathrm{cm}$ in $\mathrm{pF} \approx 2{,}5$; za $-1500\,\mathrm{kPa}$ je $h \approx 15\,300\,\mathrm{cm}$ in $\mathrm{pF} \approx 4{,}2$.« -/
theorem stolpec_in_pf : (∀ Ψ, pF Ψ = Real.logb 10 (100 * stolpec Ψ)) ∧ |1000 * 9.81 * 0.10 / 1000 - 1| < (0.05 : ℝ) ∧
    |100 * stolpec (-33000) - 336| < 0.5 ∧ |pF (-33000) - 2.5| < 0.05 ∧ |100 * stolpec (-1500000) - 15300| < 50 ∧ |pF (-1500000) - 4.2| < 0.05 := by
  refine ⟨fun _ => rfl, by norm_num [abs_lt], ?_, pF33, ?_, pF1500⟩ <;> rw [st (by norm_num)] <;> norm_num [abs_lt]

/-- Volumski delež iz masnega: w = m_v/m_s, ρ_v = m_s/V, ρ_voda = m_v/V_v dajo V_v/V = w·ρ_v/ρ_voda.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#volumski-delez
besedilo: »Volumski delež vode $\theta$ dobiš iz masnega $w$ z volumsko gostoto tal $\rho_v$ (masa suhih tal na prostornino, pore vštete): $\theta = w \cdot \rho_v/\rho_{\text{voda}}$« -/
theorem volumski_delez (mv ms V Vv w ρv ρ : ℝ) (h1 : 0 < mv) (h2 : 0 < ms) (h3 : 0 < V) (h4 : 0 < Vv) (hw : w = mv / ms) (hv : ρv = ms / V) (hρ : ρ = mv / Vv) :
    Vv / V = w * ρv / ρ := by rw [hw, hv, hρ]; field_simp
example := volumski_delez 250 1000 700 250 0.25 (10 / 7) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zaloga dostopne vode: plast s površino A in debelino z ima pri PK prostornino vode θ_PK·A·z, pri TV θ_TV·A·z; razlika na enoto površine je (θ_PK − θ_TV)·z.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#zaloga-vode
besedilo: »$$\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z.$$« -/
theorem zaloga_vode (A z pk tv Vpk Vtv : ℝ) (hA : 0 < A) (h1 : Vpk = pk * (A * z)) (h2 : Vtv = tv * (A * z)) : (Vpk - Vtv) / A = rdv pk tv z := by
  unfold rdv; rw [h1, h2]; field_simp
example := zaloga_vode 2 0.6 0.32 0.14 0.384 0.168 (by norm_num) (by norm_num) (by norm_num)

/-- Plast vode debeline d mm na A m² ima d·A litrov (1 mm = 10⁻³ m, 1 L = 10⁻³ m³); 1 mm je 1 L na m².
trditev: UNI-ULBF-CPEDO/voda-v-tleh#milimeter-liter
besedilo: »Če $z$ vstaviš v milimetrih, dobiš milimetre vode; $1\,\mathrm{mm}$ je $1\,\mathrm{L}$ na $\mathrm{m^2}$.« -/
theorem milimeter_liter (d A : ℝ) : (d * 10 ^ (-3 : ℤ) * A) / 10 ^ (-3 : ℤ) = d * A ∧ ((1 : ℝ) * 10 ^ (-3 : ℤ) * 1) / 10 ^ (-3 : ℤ) = 1 := by
  constructor
  · field_simp
  · norm_num

/-! ## Rešeni primeri -/

/-- Dostopna voda v plasti je razlika zalog pri PK in TV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer1-obrazec
besedilo: »$\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$« -/
theorem primer1_obrazec (pk tv z : ℝ) : rdv pk tv z = pk * z - tv * z := by unfold rdv; ring

/-- Primer 1, korak 1.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer1-razlika
besedilo: »Razlika deležev: $0{,}32 - 0{,}14 = 0{,}18$.« -/
theorem primer1_razlika : (0.32 - 0.14 : ℝ) = 0.18 ∧ (∀ z, rdv 0.32 0.14 z = 0.18 * z) := by
  refine ⟨by norm_num, fun z => ?_⟩
  unfold rdv; norm_num

/-- Primer 1, korak 2: korenine do 60 cm = 600 mm.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer1-izid
besedilo: »Pomnožimo z debelino v mm, da dobimo višino vode: $0{,}18 \cdot 600\,\mathrm{mm} = 108\,\mathrm{mm}$.« -/
theorem primer1_izid : (60 * 10 : ℝ) = 600 ∧ rdv 0.32 0.14 600 = 0.18 * 600 ∧ rdv 0.32 0.14 600 = 108 := by norm_num [rdv]

/-- Primer 1, odgovor: 108 mm na 1 m² je 108 L.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer1-odgovor
besedilo: »v koreninskem sloju je $108\,\mathrm{mm}$ dostopne vode, to je $108\,\mathrm{L}$ na vsak kvadratni meter.« -/
theorem primer1_odgovor : rdv 0.32 0.14 600 = 108 ∧ (rdv 0.32 0.14 600 * 10 ^ (-3 : ℤ) * 1) / 10 ^ (-3 : ℤ) = 108 := by norm_num [rdv]

/-- Primer 2, obrazci skupaj: iz masnih deležev do časa t, v katerem se pri stalni porabi p > 0 porabi natanko RDV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-obrazci
besedilo: »$\theta = w \cdot \dfrac{\rho_v}{\rho_{\text{voda}}}$, $\quad \mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$, $\quad t = \dfrac{\mathrm{RDV}}{\text{poraba}}$« -/
theorem primer2_obrazci (wpk wtv ρv z p t : ℝ) (hp : 0 < p) : (p * t = rdv (teta wpk ρv) (teta wtv ρv) z ↔ t = rdv (teta wpk ρv) (teta wtv ρv) z / p) ∧
    rdv (teta wpk ρv) (teta wtv ρv) z = (wpk - wtv) * (ρv / 1) * z := by
  refine ⟨by rw [eq_div_iff hp.ne', mul_comm], by unfold rdv teta; ring⟩
example := primer2_obrazci 0.25 0.11 1.4 400 4 19.6 (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-pk
besedilo: »Masni delež pretvorimo v volumskega, ker zalogo merimo v prostornini: $\theta_{PK} = 0{,}25 \cdot 1{,}4 = 0{,}35$.« -/
theorem primer2_pk : teta 0.25 1.4 = 0.25 * 1.4 ∧ teta 0.25 1.4 = 0.35 := by norm_num [teta]
/-- Primer 2, korak 2.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-tv
besedilo: »$\theta_{TV} = 0{,}11 \cdot 1{,}4 = 0{,}154$.« -/
theorem primer2_tv : teta 0.11 1.4 = 0.11 * 1.4 ∧ teta 0.11 1.4 = 0.154 := by norm_num [teta]
/-- Primer 2, korak 3.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-razlika
besedilo: »Razlika: $0{,}35 - 0{,}154 = 0{,}196$.« -/
theorem primer2_razlika : teta 0.25 1.4 - teta 0.11 1.4 = 0.35 - 0.154 ∧ teta 0.25 1.4 - teta 0.11 1.4 = 0.196 := by norm_num [teta]
/-- Primer 2, korak 4 (40 cm = 400 mm).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-rdv
besedilo: »$\mathrm{RDV} = 0{,}196 \cdot 400\,\mathrm{mm} = 78{,}4\,\mathrm{mm}$.« -/
theorem primer2_rdv : rdv (teta 0.25 1.4) (teta 0.11 1.4) 400 = 0.196 * 400 ∧ rdv (teta 0.25 1.4) (teta 0.11 1.4) 400 = 78.4 := by norm_num [rdv, teta]
/-- Primer 2, korak 5: čas, v katerem se pri porabi 4 mm na dan porabi RDV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-cas
besedilo: »Čas: $78{,}4/4 = 19{,}6$ dneva.« -/
theorem primer2_cas (t : ℝ) : 4 * t = rdv (teta 0.25 1.4) (teta 0.11 1.4) 400 ↔ t = 78.4 / 4 ∧ t = 19.6 := by
  rw [primer2_rdv.2]
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]
/-- Primer 2, odgovor: zaloga zadošča za cel 19. dan, ne pa za celih 20 dni.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer2-odgovor
besedilo: »v plasti je $78{,}4\,\mathrm{mm}$ dostopne vode, kar brez dežja zadošča za slabih $20$ dni.« -/
theorem primer2_odgovor (t : ℝ) (h : 4 * t = rdv (teta 0.25 1.4) (teta 0.11 1.4) 400) : rdv (teta 0.25 1.4) (teta 0.11 1.4) 400 = 78.4 ∧ 19 < t ∧ t < 20 := by
  rw [((primer2_cas t).1 h).2]; exact ⟨primer2_rdv.2, by norm_num, by norm_num⟩
example := primer2_odgovor 19.6 ((primer2_cas _).2 (by norm_num))

/-- Primer 3, obrazca: skupni potencial je zaradi soli (i, c, T > 0) nižji od matričnega, za icRT.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer3-obrazca
besedilo: »$\Psi_o = -i\,c\,R\,T$, $\quad \Psi = \Psi_m + \Psi_o$« -/
theorem primer3_obrazca (m i c T : ℝ) (hi : 0 < i) (hc : 0 < c) (hT : 0 < T) : osm i c T = -(i * c * 8.314 * T) ∧ m + osm i c T < m := by
  refine ⟨rfl, ?_⟩
  have : 0 < i * c * 8.314 * T := by positivity
  unfold osm; linarith
example := primer3_obrazca (-33000) 2 154 293 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 0,154 mol/L = 154 mol/m³ (1 L = 10⁻³ m³), dva iona na NaCl.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer3-delci
besedilo: »Koncentracija delcev: $2 \cdot 154 = 308\,\mathrm{mol/m^3}$, ker ima vsak NaCl dva iona.« -/
theorem primer3_delci : (0.154 / 10 ^ (-3 : ℤ) : ℝ) = 154 ∧ (2 * 154 : ℝ) = 308 := by norm_num

/-- Primer 3, korak 2 (v Pa in v kPa).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer3-osmotski
besedilo: »$\Psi_o = -308 \cdot 8{,}314 \cdot 293\,\mathrm{Pa} \approx -750\,000\,\mathrm{Pa} = -750\,\mathrm{kPa}$.« -/
theorem primer3_osmotski : osm 2 154 293 = -308 * 8.314 * 293 ∧ |osm 2 154 293 - -750000| < 500 ∧ |osm 2 154 293 / 1000 - -750| < 0.5 := by norm_num [osm, abs_lt]

/-- Primer 3, korak 3 (v kPa).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer3-skupaj
besedilo: »Skupaj: $\Psi \approx -33 - 750 = -783\,\mathrm{kPa}$.« -/
theorem primer3_skupaj : (-33 - 750 : ℝ) = -783 ∧ |(-33000 + osm 2 154 293) / 1000 - -783| < 0.5 := by norm_num [osm, abs_lt]

/-- Primer 3, korak 4: na PK je skupni potencial že več kot na polovici med 0 in točko venenja (−1500 kPa).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer3-primerjava
besedilo: »$783/1500 \approx 0{,}52$, torej je voda že pri polni poljski kapaciteti več kot pol poti do točke venenja.« -/
theorem primer3_primerjava : |783 / 1500 - 0.52| < (0.005 : ℝ) ∧ |(-33000 + osm 2 154 293) / (-1500000) - 0.52| < 0.005 ∧ 1 / 2 < (-33000 + osm 2 154 293) / (-1500000) := by
  norm_num [osm, abs_lt]

/-- Primer 4: voda, ki dvigne delež z θ_zdaj na θ_PK v plasti s površino A in debelino z, na enoto površine.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer4-obrazec
besedilo: »$\text{potrebna voda} = (\theta_{PK} - \theta_{\text{zdaj}}) \cdot z$« -/
theorem primer4_obrazec (A z pk zdaj V : ℝ) (hA : 0 < A) : zdaj * (A * z) + V = pk * (A * z) ↔ V / A = (pk - zdaj) * z := by
  rw [div_eq_iff hA.ne']; constructor <;> intro h <;> linarith
example := primer4_obrazec 1 300 0.32 0.20 36 (by norm_num)

/-- Primer 4, korak 1.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer4-manjka
besedilo: »Do PK manjka $0{,}32 - 0{,}20 = 0{,}12$ prostornine.« -/
theorem primer4_manjka (x : ℝ) : 0.20 + x = 0.32 ↔ x = 0.32 - 0.20 ∧ x = 0.12 := by
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]

/-- Primer 4, izid: na 1 m² plasti 300 mm (prostornina 300 L) je treba doliti natanko 36 L; z več vode bi bil delež nad PK.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#primer4-izid
besedilo: »$0{,}12 \cdot 300\,\mathrm{mm} = 36\,\mathrm{mm}$, kar je $36\,\mathrm{L/m^2}$« -/
theorem primer4_izid (V : ℝ) : (0.12 * 300 : ℝ) = 36 ∧ (0.20 * (1 * 300) + V = 0.32 * (1 * 300) ↔ V = 36) ∧ (36 < V → 0.32 < (0.20 * (1 * 300) + V) / (1 * 300)) := by
  refine ⟨by norm_num, ?_, fun h => ?_⟩
  · constructor <;> intro h <;> linarith
  · rw [lt_div_iff₀ (by norm_num)]; linarith
example := (primer4_izid 40).2.2 (by norm_num)

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Masni delež v obrazcu za RDV da premalo vode natanko tedaj, ko je volumska gostota tal večja od gostote vode (v lekciji 1,35–1,5 g/cm³); pri podatkih primera 2 je 56 mm namesto 78,4 mm.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#napaka-masni-delez
besedilo: »Če vstaviš $w = 25\,\%$ neposredno v formulo za RDV, dobiš pri tleh z volumsko gostoto nad $1\,\mathrm{g/cm^3}$ premalo vode. Najprej pomnoži z volumsko gostoto tal.« -/
theorem napaka_masni_delez (wpk wtv ρv z : ℝ) (hw : wtv < wpk) (hz : 0 < z) : (rdv wpk wtv z < rdv (teta wpk ρv) (teta wtv ρv) z ↔ 1 < ρv) ∧
    rdv 0.25 0.11 400 = 56 ∧ rdv 0.25 0.11 400 < rdv (teta 0.25 1.4) (teta 0.11 1.4) 400 := by
  refine ⟨?_, by norm_num [rdv], by norm_num [rdv, teta]⟩
  have p : 0 < (wpk - wtv) * z := mul_pos (by linarith) hz
  have e : rdv (teta wpk ρv) (teta wtv ρv) z = (wpk - wtv) * z * ρv := by unfold rdv teta; ring
  rw [e, rdv]; constructor <;> intro h <;> nlinarith
example := napaka_masni_delez 0.25 0.11 1.4 400 (by norm_num) (by norm_num)

/-- Račun θ_PK·z preceni zalogo natanko za vodo pod točko venenja in s tem pri stalni porabi p tudi čas.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#napaka-vsa-voda
besedilo: »Kdor zalogo računa kot $\theta_{PK} \cdot z$, pozabi odšteti vodo pod točko venenja in precenjuje, koliko časa bo rastlina zdržala.« -/
theorem napaka_vsa_voda (pk tv z p : ℝ) (ht : 0 < tv) (hz : 0 < z) (hp : 0 < p) : pk * z - rdv pk tv z = tv * z ∧ rdv pk tv z < pk * z ∧ rdv pk tv z / p < pk * z / p := by
  have a : rdv pk tv z < pk * z := by unfold rdv; nlinarith [mul_pos ht hz]
  exact ⟨by unfold rdv; ring, a, div_lt_div_of_pos_right a hp⟩
example := napaka_vsa_voda 0.32 0.14 600 4 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pF v razponu poljske kapacitete.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#povzetek-pk
besedilo: »$-10$ do $-33\,\mathrm{kPa}$ (pF $\approx 2$–$2{,}5$).« -/
theorem povzetek_pk : |pF (-10000) - 2| < 0.05 ∧ |pF (-33000) - 2.5| < 0.05 ∧ ∀ x, 10000 < x → x < 33000 → pF (-10000) < pF (-x) ∧ pF (-x) < pF (-33000) :=
  ⟨pF10, pF33, fun _ h1 h2 => ⟨pF_raste (by norm_num) h1, pF_raste (by linarith) h2⟩⟩
example := povzetek_pk.2.2 20000 (by norm_num) (by norm_num)

/-- Povzetek: točka venenja v pF.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#povzetek-tv
besedilo: »$-1500\,\mathrm{kPa}$ (pF $\approx 4{,}2$)« -/
theorem povzetek_tv : |pF (-1500000) - 4.2| < 0.05 ∧ ∀ x, 0 < x → x < 1500000 → pF (-x) < pF (-1500000) := ⟨pF1500, fun _ h1 h2 => pF_raste h1 h2⟩
example := povzetek_tv.2 33000 (by norm_num) (by norm_num)

/-- Povzetek: RDV iz masnih deležev in gostote; 1 mm na 1 m² je 1 L.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#povzetek-rdv
besedilo: »$\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$; $1\,\mathrm{mm} = 1\,\mathrm{L/m^2}$. Masni delež pretvori s $\theta = w\,\rho_v/\rho_{\text{voda}}$.« -/
theorem povzetek_rdv (mv ms V Vv w ρv ρ pk tv z : ℝ) (h1 : 0 < mv) (h2 : 0 < ms) (h3 : 0 < V) (h4 : 0 < Vv) (hw : w = mv / ms) (hv : ρv = ms / V) (hρ : ρ = mv / Vv) :
    rdv pk tv z = pk * z - tv * z ∧ ((1 : ℝ) * 10 ^ (-3 : ℤ) * 1) / 10 ^ (-3 : ℤ) = 1 ∧ Vv / V = w * ρv / ρ :=
  ⟨primer1_obrazec pk tv z, by norm_num, volumski_delez mv ms V Vv w ρv ρ h1 h2 h3 h4 hw hv hρ⟩
example := povzetek_rdv 250 1000 700 250 0.25 (10 / 7) 1 0.32 0.14 600 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Za izpit: za Ψ < 0 je pF = x natanko tedaj, ko je stolpec visok 10ˣ cm, to je Ψ = −ρ g h.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#izpit-pf
besedilo: »zvezo med potencialom, višino vodnega stolpca in pF: $\mathrm{pF} = \log_{10} h$, $h$ v cm;« -/
theorem izpit_pf (Ψ x : ℝ) (h : Ψ < 0) : (pF Ψ = x ↔ 100 * stolpec Ψ = (10 : ℝ) ^ x) ∧ Ψ = -(1000 * 9.81 * stolpec Ψ) := by
  have p : 0 < stolpec Ψ := div_pos (abs_pos.2 h.ne) (by norm_num)
  refine ⟨?_, ?_⟩
  · unfold pF; rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by positivity), eq_comm]
  · unfold stolpec; rw [abs_of_neg h]; field_simp
example := izpit_pf (-98100) 3 (by norm_num)

/-- Za izpit: več soli (večji c) pri istih i, T > 0 pomeni nižji osmotski potencial.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#izpit-soli
besedilo: »vpliv soli prek $\Psi_o = -i\,c\,R\,T$.« -/
theorem izpit_soli (i T : ℝ) (hi : 0 < i) (hT : 0 < T) : (∀ c, osm i c T = -(i * c * 8.314 * T)) ∧ StrictAnti fun c => osm i c T := by
  refine ⟨fun _ => rfl, fun a b h => ?_⟩
  have : 0 < i * 8.314 * T := by positivity
  show osm i b T < osm i a T
  unfold osm; nlinarith
example := (izpit_soli 2 293 (by norm_num) (by norm_num)).2 (show (0 : ℝ) < 1 by norm_num)
example := izpit_soli 2 293 (by norm_num) (by norm_num)

/-! ## Naloga 1 -/

/-- Naloga 1, korak 1.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-zgornja
besedilo: »Zgornja plast: $\theta_{PK} = 0{,}24 \cdot 1{,}35 = 0{,}324$ in $\theta_{TV} = 0{,}10 \cdot 1{,}35 = 0{,}135$.« -/
theorem naloga1_zgornja : teta 0.24 1.35 = 0.324 ∧ teta 0.10 1.35 = 0.135 := by norm_num [teta]
/-- RDV zgornje plasti (0–30 cm). -/
noncomputable def zg : ℝ := rdv (teta 0.24 1.35) (teta 0.10 1.35) ((30 - 0) * 10)
/-- RDV spodnje plasti (30–70 cm). -/
noncomputable def sp : ℝ := rdv (teta 0.28 1.5) (teta 0.17 1.5) ((70 - 30) * 10)
/-- Naloga 1, korak 2.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-zgornja-rdv
besedilo: »RDV zgornje plasti: $(0{,}324 - 0{,}135) \cdot 300 = 56{,}7$ mm.« -/
theorem naloga1_zgornja_rdv : zg = (0.324 - 0.135) * 300 ∧ zg = 56.7 := by norm_num [zg, rdv, teta]
/-- Naloga 1, korak 3.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-spodnja
besedilo: »Spodnja plast: $\theta_{PK} = 0{,}28 \cdot 1{,}5 = 0{,}42$ in $\theta_{TV} = 0{,}17 \cdot 1{,}5 = 0{,}255$.« -/
theorem naloga1_spodnja : teta 0.28 1.5 = 0.42 ∧ teta 0.17 1.5 = 0.255 := by norm_num [teta]
/-- Naloga 1, korak 4.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-spodnja-rdv
besedilo: »RDV spodnje plasti: $(0{,}42 - 0{,}255) \cdot 400 = 66$ mm.« -/
theorem naloga1_spodnja_rdv : sp = (0.42 - 0.255) * 400 ∧ sp = 66 := by norm_num [sp, rdv, teta]
/-- Naloga 1, korak 5.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-skupaj
besedilo: »(a) Skupaj: $56{,}7 + 66 = 122{,}7$ mm.« -/
theorem naloga1_skupaj : zg + sp = 56.7 + 66 ∧ zg + sp = 122.7 := by rw [naloga1_zgornja_rdv.2, naloga1_spodnja_rdv.2]; norm_num

/-- Naloga 1, korak 6: čas t, v katerem se pri porabi 5 mm na dan porabi polovica RDV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-cas
besedilo: »(b) Polovica: $122{,}7 / 2 = 61{,}35$ mm. Čas: $61{,}35 / 5 = 12{,}27$ dneva, torej po dobrih $12$ dneh.« -/
theorem naloga1_cas (t : ℝ) : (zg + sp) / 2 = 61.35 ∧ (5 * t = (zg + sp) / 2 ↔ t = 61.35 / 5 ∧ t = 12.27) := by
  rw [naloga1_skupaj.2]
  refine ⟨by norm_num, ?_⟩
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]

/-- Naloga 1, korak 7: 1 mm na hektar (10⁴ m²) je 10 m³.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-obrok
besedilo: »Namakalni obrok: $1\,\mathrm{mm}$ je $1\,\mathrm{L/m^2}$, to je $10\,\mathrm{m^3/ha}$. Potrebnih je $61{,}35 \cdot 10 = 613{,}5\,\mathrm{m^3/ha}$.« -/
theorem naloga1_obrok : ((1 : ℝ) * 10 ^ (-3 : ℤ) * 1) / 10 ^ (-3 : ℤ) = 1 ∧ (1 * 10 ^ (-3 : ℤ) * 10 ^ 4 : ℝ) = 10 ∧
    (zg + sp) / 2 * 10 ^ (-3 : ℤ) * 10 ^ 4 = 61.35 * 10 ∧ (zg + sp) / 2 * 10 ^ (-3 : ℤ) * 10 ^ 4 = 613.5 := by
  rw [naloga1_skupaj.2]; norm_num

/-- Naloga 1, korak 8: 0,02 mol/L = 20 mol/m³.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-osmotski-pk
besedilo: »(c) Pri PK: $c = 20\,\mathrm{mol/m^3}$, $\Psi_o = -2 \cdot 20 \cdot 8{,}314 \cdot 293\,\mathrm{Pa} \approx -97\,400\,\mathrm{Pa} \approx -97\,\mathrm{kPa}$.« -/
theorem naloga1_osmotski_pk : (0.02 / 10 ^ (-3 : ℤ) : ℝ) = 20 ∧ osm 2 20 293 = -2 * 20 * 8.314 * 293 ∧ |osm 2 20 293 - -97400| < 50 ∧ |osm 2 20 293 / 1000 - -97| < 0.5 := by
  norm_num [osm, abs_lt]

/-- Naloga 1, korak 9: delež vode, ko je porabljena polovica razlike med PK in TV.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-pol-rdv
besedilo: »Ko plast izgubi polovico RDV, je $\theta = 0{,}324 - \dfrac{0{,}324 - 0{,}135}{2} = 0{,}2295$.« -/
theorem naloga1_pol_rdv (θ : ℝ) : rdv θ 0.135 300 = zg / 2 ↔ θ = 0.324 - (0.324 - 0.135) / 2 ∧ θ = 0.2295 := by
  rw [naloga1_zgornja_rdv.2]; unfold rdv
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]

/-- Naloga 1, korak 10: množina soli v plasti (c·θ·V) ostane enaka.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-koncentracija
besedilo: »Ista množina soli je v manj vode: $c = 20 \cdot \dfrac{0{,}324}{0{,}2295} \approx 28{,}24\,\mathrm{mol/m^3}$.« -/
theorem naloga1_koncentracija (c V : ℝ) (hV : 0 < V) (h : c * (0.2295 * V) = 20 * (0.324 * V)) : c = 20 * (0.324 / 0.2295) ∧ |c - 28.24| < 0.005 := by
  have e : c = 20 * (0.324 / 0.2295) := by
    have : V * (c * 0.2295 - 20 * 0.324) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left hV.ne'
    linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩
example := naloga1_koncentracija (20 * (0.324 / 0.2295)) 3 (by norm_num) (by norm_num)

/-- Naloga 1, korak 11: z zaokroženo in s točno koncentracijo.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-osmotski-suha
besedilo: »$\Psi_o = -2 \cdot 28{,}24 \cdot 8{,}314 \cdot 293\,\mathrm{Pa} \approx -137\,600\,\mathrm{Pa} \approx -138\,\mathrm{kPa}$.« -/
theorem naloga1_osmotski_suha : |osm 2 28.24 293 - -137600| < 50 ∧ |osm 2 28.24 293 / 1000 - -138| < 0.5 ∧ |osm 2 (20 * (0.324 / 0.2295)) 293 - -137600| < 50 := by
  norm_num [osm, abs_lt]

/-- Naloga 1, odgovor: izidi iz podatkov (613,5 je na polovici med 613 in 614); ko matrični potencial pade z m na m', pade skupni za več kot matrični, ker se sol koncentrira.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga1-odgovor
besedilo: »RDV je $122{,}7\,\mathrm{mm}$; namakamo po dobrih $12$ dneh z okrog $614\,\mathrm{m^3/ha}$. Osmotski potencial pade z okrog $-97$ na okrog $-138\,\mathrm{kPa}$: ko se tla sušijo, se soli koncentrirajo, zato skupni potencial pada hitreje kot matrični.« -/
theorem naloga1_odgovor (t c V : ℝ) (ht : 5 * t = (zg + sp) / 2) (hV : 0 < V) (hc : c * (0.2295 * V) = 20 * (0.324 * V)) :
    zg + sp = 122.7 ∧ 12 < t ∧ t < 12.5 ∧ |(zg + sp) / 2 * 10 ^ (-3 : ℤ) * 10 ^ 4 - 614| ≤ 0.5 ∧ |osm 2 20 293 / 1000 - -97| < 0.5 ∧ |osm 2 c 293 / 1000 - -138| < 0.5 ∧
    ∀ m m', (m' + osm 2 c 293) - (m + osm 2 20 293) < m' - m := by
  rw [((naloga1_cas t).2.1 ht).2, (naloga1_koncentracija c V hV hc).1, naloga1_skupaj.2]
  refine ⟨rfl, by norm_num, by norm_num, by norm_num [abs_le], by norm_num [osm, abs_lt], by norm_num [osm, abs_lt], fun m m' => ?_⟩
  have : osm 2 (20 * (0.324 / 0.2295)) 293 < osm 2 20 293 := by norm_num [osm]
  linarith
example := naloga1_odgovor 12.27 (20 * (0.324 / 0.2295)) 3 ((naloga1_cas _).2.2 (by norm_num)) (by norm_num) (by norm_num)

/-! ## Naloga 2 -/

/-- pomozno -/
theorem pFA : |pF (-60000) - 2.79| < 0.005 := by unfold pF; rw [st (by norm_num)]; exact lgt 14 19 39 53 (by norm_num)
/-- pomozno -/
theorem pFB : |pF (-56000) - 2.76| < 0.005 := by unfold pF; rw [st (by norm_num)]; exact lgt 41 17 113 47 (by norm_num)

/-- Naloga 2, korak 1: stolpec v točki A v metrih in centimetrih ter pF, iz točne in iz zaokrožene višine.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-tocka-a
besedilo: »Točka A: $h = \dfrac{60\,000}{1000 \cdot 9{,}81} \approx 6{,}12\,\mathrm{m} = 612\,\mathrm{cm}$, $\mathrm{pF} = \log_{10} 612 \approx 2{,}79$.« -/
theorem naloga2_tocka_a : stolpec (-60000) = 60000 / (1000 * 9.81) ∧ |stolpec (-60000) - 6.12| < 0.005 ∧ |100 * stolpec (-60000) - 612| < 0.5 ∧ |pF (-60000) - 2.79| < 0.005 ∧
    |Real.logb 10 612 - 2.79| < 0.005 := by
  refine ⟨?_, ?_, ?_, pFA, lgt 14 19 39 53 (by norm_num)⟩ <;> rw [st (by norm_num)] <;> norm_num [abs_lt]

/-- Naloga 2, korak 2: točka B.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-tocka-b
besedilo: »Točka B: $h = \dfrac{56\,000}{1000 \cdot 9{,}81} \approx 5{,}71\,\mathrm{m} = 571\,\mathrm{cm}$, $\mathrm{pF} = \log_{10} 571 \approx 2{,}76$.« -/
theorem naloga2_tocka_b : stolpec (-56000) = 56000 / (1000 * 9.81) ∧ |stolpec (-56000) - 5.71| < 0.005 ∧ |100 * stolpec (-56000) - 571| < 0.5 ∧ |pF (-56000) - 2.76| < 0.005 ∧
    |Real.logb 10 571 - 2.76| < 0.005 := by
  refine ⟨?_, ?_, ?_, pFB, lgt 41 17 113 47 (by norm_num)⟩ <;> rw [st (by norm_num)] <;> norm_num [abs_lt]

/-- Gravitacijski potencial točke v globini d (m) glede na točko v globini 0,8 m (višja točka ima večjega). -/
noncomputable def grav (d : ℝ) : ℝ := 1000 * 9.81 * (0.8 - d)

/-- Naloga 2, korak 3.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-gravitacijski
besedilo: »(b) Točka A leži $80 - 20 = 60\,\mathrm{cm}$ nad točko B. $\Psi_g = \rho g \,\Delta z = 1000 \cdot 9{,}81 \cdot 0{,}6\,\mathrm{Pa} = 5886\,\mathrm{Pa} \approx 5{,}9\,\mathrm{kPa}$; v točki B je $\Psi_g = 0$.« -/
theorem naloga2_gravitacijski : (80 - 20 : ℝ) = 60 ∧ grav 0.2 = 1000 * 9.81 * 0.6 ∧ grav 0.2 = 5886 ∧ |grav 0.2 / 1000 - 5.9| < 0.05 ∧ grav 0.8 = 0 := by norm_num [grav, abs_lt]

/-- Naloga 2, korak 4: o je (enaki) osmotski potencial v obeh točkah.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-skupni
besedilo: »(c) Osmotski del je v obeh točkah enak in se pri primerjavi odšteje. Skupni potencial: A $-60 + 5{,}9 = -54{,}1\,\mathrm{kPa}$, B $-56 + 0 = -56\,\mathrm{kPa}$.« -/
theorem naloga2_skupni (o : ℝ) : ((-60000 + o + grav 0.2) - (-56000 + o + grav 0.8) = (-60000 + grav 0.2) - (-56000 + grav 0.8)) ∧ (-60 + 5.9 : ℝ) = -54.1 ∧
    |(-60000 + grav 0.2) / 1000 - -54.1| < 0.05 ∧ (-56000 + grav 0.8) / 1000 = -56 := by
  refine ⟨by ring, ?_, ?_, ?_⟩ <;> norm_num [grav, abs_lt]

/-- Naloga 2, korak 5: primerjava skupnih potencialov pri enakem osmotskem delu o.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-visji
besedilo: »Ker je $-54{,}1 > -56$, ima točka A višji skupni potencial.« -/
theorem naloga2_visji (o : ℝ) : (-56 : ℝ) < -54.1 ∧ -56000 + o + grav 0.8 < -60000 + o + grav 0.2 := by
  refine ⟨by norm_num, ?_⟩
  have : grav 0.2 = 5886 := naloga2_gravitacijski.2.2.1
  have : grav 0.8 = 0 := naloga2_gravitacijski.2.2.2.2
  linarith

/-- Naloga 2, odgovor: pF obeh točk je med PK in TV; po skupnem potencialu teče voda od A k B, po samem matričnem bi sklepali na obratno smer (A ima nižji matrični potencial).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga2-odgovor
besedilo: »Odgovor: pF je $2{,}79$ v točki A in $2{,}76$ v točki B, obe sta med PK in TV. Voda teče navzdol, od A proti B, čeprav so tla v točki A bolj suha. Samo po matričnem potencialu bi sklepal na tok navzgor; odloča skupni potencial.« -/
theorem naloga2_odgovor (o : ℝ) : |pF (-60000) - 2.79| < 0.005 ∧ |pF (-56000) - 2.76| < 0.005 ∧ (∀ x ∈ ({60000, 56000} : Set ℝ), pF (-33000) < pF (-x) ∧ pF (-x) < pF (-1500000)) ∧
    Tece (-60000 + o + grav 0.2) (-56000 + o + grav 0.8) ∧ ¬ Tece (-56000 + o + grav 0.8) (-60000 + o + grav 0.2) ∧ Tece (-56000) (-60000) := by
  refine ⟨pFA, pFB, ?_, (naloga2_visji o).2, (naloga2_visji o).2.not_gt, by unfold Tece; norm_num⟩
  rintro x (rfl | rfl) <;> exact ⟨pF_raste (by norm_num) (by norm_num), pF_raste (by norm_num) (by norm_num)⟩
example := (naloga2_odgovor 0).2.2.1 60000 (by simp)

/-! ## Naloga 3, uporaba v stroki, Preveri se -/

/-- Naloga 3, korak 3: razlika prostornin vode pri PK in TV v plasti debeline z na enoto površine.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga3-rdv
besedilo: »Rastlinam dostopna voda je razlika med vsebnostjo pri PK in pri TV; v plasti debeline $z$ je $\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$.« -/
theorem naloga3_rdv (A z pk tv : ℝ) (hA : 0 < A) : (pk * (A * z) - tv * (A * z)) / A = rdv pk tv z ∧ rdv pk tv z = (pk - tv) * z :=
  ⟨zaloga_vode A z pk tv _ _ hA rfl rfl, rfl⟩
example := naloga3_rdv 2 0.6 0.32 0.14 (by norm_num)

/-- Naloga 3, pesek (v %).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga3-pesek
besedilo: »PK je nizka ($12\,\%$), TV tudi ($5\,\%$), RDV je le $12 - 5 = 7\,\%$.« -/
theorem naloga3_pesek : rdv 12 5 1 = 12 - 5 ∧ rdv 12 5 1 = 7 ∧ (12 : ℝ) < 32 ∧ (5 : ℝ) < 14 := by norm_num [rdv]
/-- Naloga 3, glina (v %): PK in TV sta višji kot pri pesku in ilovici.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga3-glina
besedilo: »PK je visoka ($44\,\%$), a tudi TV ($28\,\%$), RDV je $44 - 28 = 16\,\%$.« -/
theorem naloga3_glina : rdv 44 28 1 = 44 - 28 ∧ rdv 44 28 1 = 16 ∧ (32 : ℝ) < 44 ∧ (14 : ℝ) < 28 := by norm_num [rdv]
/-- Naloga 3, ilovica: delež srednjih por (po koraku 4 naloge je to razlika PK − TV) je 18 % in največji med tremi tlemi.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#naloga3-ilovica
besedilo: »Ilovica ima največji delež srednjih por: $32 - 14 = 18\,\%$.« -/
theorem naloga3_ilovica : rdv 32 14 1 = 32 - 14 ∧ rdv 32 14 1 = 18 ∧ rdv 12 5 1 < rdv 32 14 1 ∧ rdv 44 28 1 < rdv 32 14 1 := by norm_num [rdv]

/-- Vodenje namakanja: ilovica z RDV 18 % in koreninami do 40 cm; obrok je polovica zaloge.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#namakanje-ilovica
besedilo: »Na ilovici z RDV $18\,\%$ in s koreninami do $40\,\mathrm{cm}$ je zaloga $72\,\mathrm{mm}$, obrok pa $36\,\mathrm{mm}$, to je $360\,\mathrm{m^3}$ vode na hektar« -/
theorem namakanje_ilovica : rdv 0.32 0.14 (40 * 10) = 72 ∧ rdv 0.32 0.14 (40 * 10) / 2 = 36 ∧ rdv 0.32 0.14 (40 * 10) / 2 * 10 ^ (-3 : ℤ) * 10 ^ 4 = 360 := by norm_num [rdv]

/-- Preveri se 4: 84 mm je vsa voda pri PK, ne dostopna.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz4-vsa-voda
besedilo: »To je vsa voda pri PK ($0{,}28 \cdot 300$). Vode pod točko venenja rastlina ne doseže, zato jo odštej.« -/
theorem kviz4_vsa_voda : (0.28 * 300 : ℝ) = 84 ∧ rdv 0.28 0.12 300 = 0.28 * 300 - 0.12 * 300 ∧ rdv 0.28 0.12 300 ≠ 84 := by norm_num [rdv]
/-- Preveri se 4: z debelino 30 (cm) dobiš 4,8, desetkrat premalo.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz4-centimetri
besedilo: »Debelino si vstavil v centimetrih. Za milimetre vode jo vstavi v milimetrih: $300\,\mathrm{mm}$.« -/
theorem kviz4_centimetri : rdv 0.28 0.12 30 = 4.8 ∧ rdv 0.28 0.12 300 = 10 * rdv 0.28 0.12 30 ∧ (30 * 10 : ℝ) = 300 := by norm_num [rdv]
/-- Preveri se 4: 36 mm je voda pri točki venenja.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz4-nedostopni
besedilo: »To je voda pri točki venenja ($0{,}12 \cdot 300$), torej ravno nedostopni del.« -/
theorem kviz4_nedostopni : (0.12 * 300 : ℝ) = 36 ∧ 0.28 * 300 - rdv 0.28 0.12 300 = 36 ∧ rdv 0.28 0.12 300 ≠ 36 := by norm_num [rdv]
/-- Preveri se 4, izid (mm in L na 1 m²).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz4-izid
besedilo: »$\mathrm{RDV} = (0{,}28 - 0{,}12) \cdot 300\,\mathrm{mm} = 48\,\mathrm{mm}$, to je $48\,\mathrm{L/m^2}$.« -/
theorem kviz4_izid : rdv 0.28 0.12 300 = 48 ∧ (rdv 0.28 0.12 300 * 10 ^ (-3 : ℤ) * 1) / 10 ^ (-3 : ℤ) = 48 := by norm_num [rdv]

/-- Potencial iz pF.
pomozno -/
theorem iz_pF (Ψ : ℝ) (h : Ψ < 0) (n : ℕ) (k : pF Ψ = n) : 100 * stolpec Ψ = 10 ^ n ∧ Ψ = -(98.1 * 10 ^ n) := by
  obtain ⟨a, b⟩ := izpit_pf Ψ n h
  have e := a.1 k
  rw [Real.rpow_natCast] at e
  exact ⟨e, by linarith⟩

/-- pomozno -/
theorem pF_zgled (n : ℕ) : pF (-(98.1 * 10 ^ n)) = n := by
  refine (izpit_pf _ _ (neg_neg_of_pos (by positivity))).1.2 ?_
  rw [st (by positivity), Real.rpow_natCast]; ring

/-- Preveri se 5: −9,8 kPa ustreza pF 2, pri pF 3 je stolpec 1000 cm.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz5-pf2
besedilo: »To ustreza pF $2$ ($100\,\mathrm{cm}$). Pri pF $3$ je stolpec $1000\,\mathrm{cm}$.« -/
theorem kviz5_pf2 (Ψ Φ : ℝ) (h : Ψ < 0) (k : pF Ψ = 2) (h' : Φ < 0) (k' : pF Φ = 3) : 100 * stolpec Ψ = 100 ∧ |Ψ / 1000 - -9.8| < 0.05 ∧ 100 * stolpec Φ = 1000 := by
  have a := iz_pF Ψ h 2 (by rw [k]; norm_num)
  have b := iz_pF Φ h' 3 (by rw [k']; norm_num)
  refine ⟨by rw [a.1]; norm_num, by rw [a.2]; norm_num [abs_lt], by rw [b.1]; norm_num⟩
example := kviz5_pf2 (-(98.1 * 10 ^ 2)) (-(98.1 * 10 ^ 3)) (by norm_num) (by rw [pF_zgled 2]; norm_num) (by norm_num) (by rw [pF_zgled 3]; norm_num)

/-- Preveri se 5: −980 kPa ustreza stolpcu 10 000 cm in pF 4.
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz5-pf4
besedilo: »To bi bil stolpec $10\,000\,\mathrm{cm}$, torej pF $4$.« -/
theorem kviz5_pf4 (Ψ : ℝ) (h : Ψ < 0) (k : 100 * stolpec Ψ = 10000) : pF Ψ = 4 ∧ |Ψ / 1000 - -980| < 5 := by
  have e : pF Ψ = 4 := (izpit_pf Ψ 4 h).1.2 (by rw [k]; norm_num)
  have a := iz_pF Ψ h 4 (by rw [e]; norm_num)
  exact ⟨e, by rw [a.2]; norm_num [abs_lt]⟩
example := kviz5_pf4 (-(98.1 * 10 ^ 4)) (by norm_num) (by rw [st (by norm_num)]; norm_num)

/-- Preveri se 5, izid: pri pF 3 je stolpec 10 m, potencial −98,1 kPa, med PK (−33 kPa) in TV (−1500 kPa).
trditev: UNI-ULBF-CPEDO/voda-v-tleh#kviz5-izid
besedilo: »$h = 10^3\,\mathrm{cm} = 10\,\mathrm{m}$ vodnega stolpca, $\Psi = -\rho g h = -1000 \cdot 9{,}81 \cdot 10\,\mathrm{Pa} \approx -98\,\mathrm{kPa}$, kar je med PK in TV.« -/
theorem kviz5_izid (Ψ : ℝ) (h : Ψ < 0) (k : pF Ψ = 3) : 100 * stolpec Ψ = 10 ^ 3 ∧ stolpec Ψ = 10 ∧ Ψ = -(1000 * 9.81 * 10) ∧ |Ψ / 1000 - -98| < 0.5 ∧ -1500000 < Ψ ∧ Ψ < -33000 := by
  have a := iz_pF Ψ h 3 (by rw [k]; norm_num)
  refine ⟨a.1, by linarith [a.1], ?_, ?_, ?_, ?_⟩ <;> rw [a.2] <;> norm_num [abs_lt]
example := kviz5_izid (-(98.1 * 10 ^ 3)) (by norm_num) (by rw [pF_zgled 3]; norm_num)

end Evklid.Lekcije.UNI_ULBF_CPEDO.VodaVTleh
