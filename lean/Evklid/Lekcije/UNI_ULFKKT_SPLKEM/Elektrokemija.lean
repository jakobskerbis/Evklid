/-
vir: content/lessons/UNI-ULFKKT-SPLKEM/elektrokemija.md
sha256: 6daa6c9c521d1fde91b35501d6e04f22912f73b9f783338b8ab6b7d335f8bee5
Model: količine so realna števila v enotah SI (koncentracije v mol/L, masa v g, tlaki v bar); aktivnosti so pozitivna števila. Naravni zakoni so predpostavke: napetost je razlika potencialov, največje
neprostorninsko delo je −ΔG in se pri reverzibilnem delovanju v celoti odda kot električno delo zF·E, dG/dT = −ΔS, ΔG = ΔG° + RT ln Q (`Gibbs`), prvi zakon termodinamike (električno delo + toplota = ΔH),
n(e⁻) = q/F. Zveza ΔG = −zFE, temperaturni koeficient, Nernstova enačba, zveza s K, koncentracijski člen in Faradayev zakon so izpeljani. `n25` je Nernstova enačba s faktorjem 0,0592 V.
»≈« in »=« pri zaokroženih izidih je meja pol enote zadnjega zapisanega mesta (kjer piše »okoli« ali »skoraj«, meja v izreku); kjer lekcija računa z zaokroženimi vmesnimi vrednostmi, je dokazan še
izid iz nezaokroženih podatkov.
Ni v Leanu: da zakoni veljajo za resnične celice, vrednosti standardnih potencialov, hitrost elektrodnih reakcij in velikost prenapetosti, potencial na stiku raztopin, aktivnostni koeficienti, kemijski opis
členov in solnega mostu, korozija pod vodno kapljo, izbira anode pri NaCl, eloksiranje, risbe, interaktivna skica, primerjave s črpalno elektrarno, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 3000

namespace Evklid.Lekcije.UNI_ULFKKT_SPLKEM.Elektrokemija

open Real

/-! ## Orodje -/

/-- Spodnja meja za ln c iz celih potenc števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Desetiški logaritem med −b/q in −a/q.
pomozno -/
theorem log_meji {A : ℝ} {q a b : ℕ} (hA : 0 < A) (hq : 0 < q) (h1 : A ^ q * 10 ^ a < 1) (h2 : 1 < A ^ q * 10 ^ b) : -(b / q : ℝ) < logb 10 A ∧ logb 10 A < -(a / q : ℝ) := by
  have k : ∀ n : ℕ, logb 10 (A ^ q * 10 ^ n) = q * logb 10 A + n := fun n => by
    rw [logb_mul (by positivity) (by positivity), logb_pow, logb_pow, logb_self_eq_one (by norm_num), mul_one]
  have x := logb_neg (b := 10) (by norm_num) (by positivity) h1
  have y := logb_pos (b := 10) (by norm_num) h2
  rw [k] at x y
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  constructor
  · rw [← neg_div, div_lt_iff₀ hq']; linarith
  · rw [← neg_div, lt_div_iff₀ hq']; linarith

/-- Potenca števila 10 z ulomkom: meji iz celih potenc.
pomozno -/
theorem des {x l u s : ℝ} {p q : ℕ} (hq : 0 < q) (hs : s = -(p / q : ℝ)) (hx : x = (10 : ℝ) ^ s) (hu : 0 < u) (h1 : l ^ q * 10 ^ p < 1) (h2 : 1 < u ^ q * 10 ^ p) : l < x ∧ x < u := by
  have x0 : 0 < x := by rw [hx]; positivity
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have k : x ^ q * 10 ^ p = 1 := by
    rw [hx, hs, ← rpow_natCast, ← rpow_mul (by norm_num), ← rpow_natCast, ← rpow_add (by norm_num), neg_mul, div_mul_cancel₀ _ hq', neg_add_cancel, rpow_zero]
  have t : (0 : ℝ) < 10 ^ p := by positivity
  exact ⟨lt_of_pow_lt_pow_left₀ q x0.le (lt_of_mul_lt_mul_right (h1.trans_eq k.symm) t.le), lt_of_pow_lt_pow_left₀ q hu.le (lt_of_mul_lt_mul_right (k.trans_lt h2) t.le)⟩

/-- pomozno -/
theorem ln10 : 2.3025 < Real.log 10 ∧ Real.log 10 < 2.305 := by
  have a := ln_sp 10 119 274 (by norm_num) (by norm_num); have b := ln_zg 10 23 53 (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) a, b.trans (by norm_num)⟩

/-- Nernstova enačba. -/
noncomputable def nernst (E0 R T z F Q : ℝ) : ℝ := E0 - R * T / (z * F) * Real.log Q
/-- Nernstova enačba pri 25 °C z zaokroženim faktorjem. -/
noncomputable def n25 (E0 z Q : ℝ) : ℝ := E0 - 0.0592 / z * logb 10 Q
/-- Potencial kovinske elektrode v raztopini njenih ionov: redukcija z reakcijskim kvocientom 1/c. -/
noncomputable def kov (E0 z c : ℝ) : ℝ := n25 E0 z (1 / c)
/-- Gibbsova energija reakcije in napetost: G = G° + RT ln Q ter G = −zFE, G° = −zFE°. -/
structure Gibbs (z F R T Q G G0 E E0 : ℝ) : Prop where
  sestava : G = G0 + R * T * Real.log Q
  napetost : G = -(z * F * E)
  standardna : G0 = -(z * F * E0)

/-- pomozno -/
theorem ner {z F R T Q G G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (h : Gibbs z F R T Q G G0 E E0) : E = nernst E0 R T z F Q := by
  have a := h.sestava; rw [h.napetost, h.standardna] at a
  unfold nernst; field_simp; linarith
/-- pomozno -/
theorem kov_eq (E0 z c : ℝ) : kov E0 z c = E0 + 0.0592 / z * logb 10 c := by unfold kov n25; rw [one_div, logb_inv]; ring
/-- pomozno -/
theorem koncen (E0 z : ℝ) {c₁ c₂ : ℝ} (h1 : 0 < c₁) (h2 : 0 < c₂) : kov E0 z c₂ - kov E0 z c₁ = 0.0592 / z * logb 10 (c₂ / c₁) := by
  rw [kov_eq, kov_eq, logb_div h2.ne' h1.ne']; ring
/-- pomozno -/
theorem logb_poz {x : ℝ} (hx : 0 < x) : 0 < logb 10 x ↔ 1 < x := logb_pos_iff (by norm_num) hx
/-- pomozno -/
theorem zgled : Gibbs 2 96485 8.314 298.15 1 (-192970) (-192970) 1 1 := ⟨by simp, by norm_num, by norm_num⟩

/-! ## Uvod in lestvica potencialov -/

/-- Pri 1,40 V je razmerje 106 %; toplota Q, ki jo celica prejme, je po prvem zakonu ΔH − zFU in je pozitivna natanko pod termonevtralno napetostjo ΔH/(zF).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#uvod
besedilo: »Elektrolizer, ki dela pri napetosti $1{,}40\,\mathrm{V}$, bi za vodik porabil manj električne energije, kot je ta vodik ob zgorevanju odda kot toploto. Razmerje je kar $1{,}48/1{,}40 = 106\,\%$. Pa vendar ni to noben perpetuum mobile: manjkajoči del energije bi celica vzela iz okolice kot toploto in se pri tem ohlajala« -/
theorem uvod : |1.48 / 1.40 - (1.06 : ℝ)| < 0.005 ∧ (∀ z F H U Q : ℝ, 0 < z → 0 < F → z * F * U + Q = H → (0 < Q ↔ U < H / (z * F)) ∧ (z * F * U < H ↔ 0 < Q)) ∧ (1.40 : ℝ) < 285800 / (2 * 96485) := by
  refine ⟨by norm_num [abs_lt], fun z F H U Q hz hF h => ⟨?_, ?_⟩, by norm_num⟩
  · rw [lt_div_iff₀ (by positivity)]; constructor <;> intro k <;> linarith
  · constructor <;> intro k <;> linarith
example := uvod.2.1 2 96485 285800 1.4 15642 (by norm_num) (by norm_num) (by norm_num)

/-- Potenciala φ posameznih elektrod nista merljiva; E° para je napetost proti standardni vodikovi elektrodi φH. Napetost člena je razlika teh standardnih potencialov, ne glede na izbiro ničle.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#standardna-napetost
besedilo: »$$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$$« -/
theorem standardna_napetost (φk φa φH Ek Ea E : ℝ) (hk : Ek = φk - φH) (ha : Ea = φa - φH) (h : E = φk - φa) : E = Ek - Ea := by linarith
example := standardna_napetost 5 3.9 4.66 0.34 (-0.76) 1.1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Napetost je energija na naboj -/

/-- Reverzibilno električno delo w = (zF)·E je enako −ΔG.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#gibbs-napetost
besedilo: »$$\Delta_\mathrm{r}G = -zFE$$« -/
theorem gibbs_napetost (z F E G w : ℝ) (h1 : w = z * F * E) (h2 : w = -G) : G = -z * F * E := by linarith
example := gibbs_napetost 2 96485 1 (-192970) 192970 (by norm_num) (by norm_num)

/-- Napetost je enolično določena z ΔG.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#gibbs-pomen
besedilo: »kjer je $\Delta_\mathrm{r}G$ sprememba Gibbsove energije na mol zapisane reakcije, $F = 96\,485\,\mathrm{C/mol}$ Faradayeva konstanta, $E$ pa napetost člena, skozi katerega tok (skoraj) ne teče.« -/
theorem gibbs_pomen (z E G : ℝ) (hz : 0 < z) : G = -(z * 96485 * E) ↔ E = -G / (z * 96485) := by
  rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := gibbs_pomen 2 1 (-192970) (by norm_num)

/-- Med vsemi deli w ≤ −ΔG je največje −ΔG; če ga celica doseže kot zFE, velja zveza.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#gibbs-izpeljava
besedilo: »V členu je to električno delo: naboj $zF$ steče skozi razliko potencialov $E$, torej $zFE = -\Delta_\mathrm{r}G$.« -/
theorem gibbs_izpeljava (z F E G : ℝ) (h : IsGreatest {w | w ≤ -G} (z * F * E)) : z * F * E = -G := h.unique ⟨le_refl (-G), fun _ hw => hw⟩
example := gibbs_izpeljava 2 96485 1 (-192970) ⟨by norm_num, fun w hw => by norm_num at hw ⊢; exact hw⟩

/-- Predznaka E in ΔG sta nasprotna.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#spontanost
besedilo: »Sklep: če je $E > 0$, je $\Delta_\mathrm{r}G < 0$ in reakcija v zapisani smeri lahko poteče spontano. Kako hitro, iz tega ne izvemo.« -/
theorem spontanost (z F E G : ℝ) (hz : 0 < z) (hF : 0 < F) (h : G = -(z * F * E)) : 0 < E ↔ G < 0 := by
  have := mul_pos hz hF
  rw [h, neg_lt_zero, mul_pos_iff_of_pos_left this]
example := spontanost 2 96485 1 (-192970) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem temp {z F S T : ℝ} {G E : ℝ → ℝ} (hz : 0 < z) (hF : 0 < F) (h : ∀ t, G t = -(z * F * E t)) (hG : HasDerivAt G (-S) T) : HasDerivAt E (S / (z * F)) T := by
  have : E = fun t => -(1 / (z * F)) * G t := by funext t; rw [h t]; field_simp
  rw [this]; exact (hG.const_mul _).congr_deriv (by ring)

/-- Iz (∂ΔG/∂T)ₚ = −ΔS (stalen tlak) sledi, da E raste natanko pri ΔS > 0.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#temperatura-predpostavka
besedilo: »**Temperatura.** Ker je pri stalnem tlaku $(\partial \Delta_\mathrm{r}G/\partial T)_p = -\Delta_\mathrm{r}S$, sledi« -/
theorem temperatura_predpostavka {z F S T : ℝ} {G E : ℝ → ℝ} (hz : 0 < z) (hF : 0 < F) (h : ∀ t, G t = -(z * F * E t)) (hG : HasDerivAt G (-S) T) : HasDerivAt E (S / (z * F)) T ∧ (0 < S / (z * F) ↔ 0 < S) :=
  ⟨temp hz hF h hG, div_pos_iff_of_pos_right (mul_pos hz hF)⟩

/-- Zgled: ΔG(t) = −6t, zF = 2.
pomozno -/
theorem temp_zgled : (∀ t : ℝ, -(6 * t) = -(2 * 1 * (3 * t))) ∧ HasDerivAt (fun t : ℝ => -(6 * t)) (-6) 300 := ⟨fun t => by ring, by simpa [neg_mul] using (hasDerivAt_id' (300 : ℝ)).const_mul (-6 : ℝ)⟩
example := temperatura_predpostavka (z := 2) (F := 1) (S := 6) (T := 300) (by norm_num) (by norm_num) temp_zgled.1 temp_zgled.2

/-- Temperaturni koeficient napetosti.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#temperaturni-koeficient
besedilo: »$$\left(\frac{\partial E}{\partial T}\right)_p = \frac{\Delta_\mathrm{r}S}{zF}$$« -/
theorem temperaturni_koeficient {z F S T : ℝ} {G E : ℝ → ℝ} (hz : 0 < z) (hF : 0 < F) (h : ∀ t, G t = -(z * F * E t)) (hG : HasDerivAt G (-S) T) : deriv E T = S / (z * F) := (temp hz hF h hG).deriv
example := temperaturni_koeficient (z := 2) (F := 1) (S := 6) (T := 300) (by norm_num) (by norm_num) temp_zgled.1 temp_zgled.2

/-- Razlika ΔG° − ΔH° je −TΔS°: iz podatkov dobimo ΔS° ≈ −163 J/(mol K), kar se ujema z Nalogo 1; razcep je v standardnem stanju nespontan.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#voda-podatki
besedilo: »Zdaj lahko razložimo števili iz uvoda. Za $\mathrm{H_2 + \tfrac12\,O_2 \to H_2O(l)}$ pri $25\,^\circ\mathrm{C}$ je $\Delta_\mathrm{r}G^\circ = -237{,}1$ in $\Delta_\mathrm{r}H^\circ = -285{,}8\,\mathrm{kJ/mol}$, $z = 2$:« -/
theorem voda_podatki (S : ℝ) (h : (-237100 : ℝ) = -285800 - 298.15 * S) : |S - (-163.34)| < 0.005 * 163.34 ∧ (0 : ℝ) < -(-237100) := by
  have : S = -48700 / 298.15 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [this]; norm_num [abs_lt]
example := voda_podatki (-48700 / 298.15) (by norm_num)

/-- Reverzibilna napetost v voltih.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#reverzibilna
besedilo: »$$\frac{237\,100}{2 \cdot 96\,485} = 1{,}23$$« -/
theorem reverzibilna : |237100 / (2 * 96485) - (1.23 : ℝ)| < 0.005 := by norm_num [abs_lt]

/-- Termonevtralna napetost v voltih.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#termonevtralna
besedilo: »$$\frac{285\,800}{2 \cdot 96\,485} = 1{,}48$$« -/
theorem termonevtralna : |285800 / (2 * 96485) - (1.48 : ℝ)| < 0.005 := by norm_num [abs_lt]

/-- Toplota Q, ki jo elektrolizer prejme pri napetosti U, je ΔH − zFU: med obema napetostma pozitivna, nad termonevtralno negativna; pri reverzibilni napetosti je enaka TΔS = ΔH − ΔG.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#hlajenje
besedilo: »Med obema napetostma se elektrolizer hladi, nad $1{,}48\,\mathrm{V}$ se greje.« -/
theorem hlajenje (z F H G U Q : ℝ) (hz : 0 < z) (hF : 0 < F) (h : z * F * U + Q = H) : (U < H / (z * F) → 0 < Q) ∧ (H / (z * F) < U → Q < 0) ∧ (U = H / (z * F) → Q = 0) ∧ (U = G / (z * F) → Q = H - G) := by
  have c := mul_pos hz hF
  refine ⟨fun k => ?_, fun k => ?_, fun k => ?_, fun k => ?_⟩
  · rw [lt_div_iff₀ c] at k; linarith
  · rw [div_lt_iff₀ c] at k; linarith
  · rw [k, mul_div_cancel₀ _ c.ne'] at h; linarith
  · rw [k, mul_div_cancel₀ _ c.ne'] at h; linarith
example := hlajenje 2 96485 285800 237100 1.4 15642 (by norm_num) (by norm_num) (by norm_num)

/-- Plina je pred reakcijo 1,5 mol, po njej nič; z ΔS° = −163,34 J/(mol K) (Naloga 1) je koeficient −0,85 mV/K in standardna napetost pada, dokler se ΔS° ne spremeni.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#napetost-pada
besedilo: »Plina ($1{,}5\,\mathrm{mol}$) izgineta v tekočino, zato je $\Delta_\mathrm{r}S^\circ < 0$ in $E^\circ$ s temperaturo pada, za okoli $0{,}85\,\mathrm{mV}$ na kelvin« -/
theorem napetost_pada {E : ℝ → ℝ} (h : ∀ t, HasDerivAt E (-163.34 / (2 * 96485)) t) : (1 + 1 / 2 : ℝ) = 1.5 ∧ |-163.34 / (2 * 96485) * 1000 - (-0.85 : ℝ)| < 0.005 ∧ StrictAnti E :=
  ⟨by norm_num, by norm_num [abs_lt], strictAnti_of_deriv_neg fun t => by rw [(h t).deriv]; norm_num⟩
example := napetost_pada (E := fun t => -163.34 / (2 * 96485) * t) fun t => by simpa using (hasDerivAt_id' t).const_mul (-163.34 / (2 * 96485) : ℝ)

/-! ## Nernstova enačba -/

/-- Izrek (Nernstova enačba).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#nernst
besedilo: »$$E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$$« -/
theorem nernst_izrek {z F R T Q G G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (h : Gibbs z F R T Q G G0 E E0) : E = E0 - R * T / (z * F) * Real.log Q := ner hz hF h
example := nernst_izrek (by norm_num) (by norm_num) zgled

/-- Vstavljanje je obrnljivo: enačbi za Gibbsovo energijo in napetost sta enakovredni.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#nernst-izpeljava
besedilo: »V $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q_\mathrm{r}$ vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$ ter delimo z $-zF$« -/
theorem nernst_izpeljava (z F R T Q E E0 : ℝ) (hz : 0 < z) (hF : 0 < F) : -(z * F * E) = -(z * F * E0) + R * T * Real.log Q ↔ E = nernst E0 R T z F Q := by
  unfold nernst
  constructor
  · intro h; field_simp; linarith
  · rintro rfl; field_simp; ring
example := nernst_izpeljava 2 96485 8.314 298 3 1 1 (by norm_num) (by norm_num)

/-- pomozno -/
theorem faktor : |8.314 * 298.15 * Real.log 10 / 96485 - 0.0592| < 0.00005 := by
  have := ln10; rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Faktor pri 298,15 K.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#faktor-25
besedilo: »Pri $25\,^\circ\mathrm{C}$ je $RT\ln 10/F = 0{,}0592\,\mathrm{V}$, zato« -/
theorem faktor_25 : |8.314 * (273.15 + 25) * Real.log 10 / 96485 - 0.0592| < 0.00005 := by
  have := faktor; norm_num at this ⊢; exact this

/-- pomozno -/
theorem n25_tocno (E0 z Q : ℝ) : nernst E0 8.314 298.15 z 96485 Q = E0 - 8.314 * 298.15 * Real.log 10 / 96485 / z * logb 10 Q := by
  have : Real.log 10 ≠ 0 := by have := ln10.1; positivity
  have e : Real.log Q = Real.log 10 * logb 10 Q := by unfold logb; field_simp
  unfold nernst; rw [e, div_div, mul_comm (96485 : ℝ) z]; ring

/-- Nernstova enačba z desetiškim logaritmom: natančni faktor RT ln 10/F se od 0,0592 V razlikuje za manj kot 0,00005 V.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#nernst-25
besedilo: »$$E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$« -/
theorem nernst_25 (E0 z Q : ℝ) (hz : 0 < z) : (∃ k, |k - 0.0592| < 0.00005 ∧ nernst E0 8.314 298.15 z 96485 Q = E0 - k / z * logb 10 Q) ∧ |nernst E0 8.314 298.15 z 96485 Q - n25 E0 z Q| ≤ 0.00005 / z * |logb 10 Q| := by
  refine ⟨⟨_, faktor, n25_tocno E0 z Q⟩, ?_⟩
  have : nernst E0 8.314 298.15 z 96485 Q - n25 E0 z Q = -(8.314 * 298.15 * Real.log 10 / 96485 - 0.0592) / z * logb 10 Q := by rw [n25_tocno]; unfold n25; ring
  rw [this, abs_mul, abs_div, abs_neg, abs_of_pos hz]
  have := faktor.le; gcongr
example := nernst_25 1.1 2 10 (by norm_num)

/-- Konstanta ravnotežja je določena z ΔG° = −RT ln K; napetost je nič natanko tedaj, ko je Q = K.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#ravnotezje
besedilo: »**Ravnotežje.** Ko je $E = 0$, je $Q_\mathrm{r} = K$ in« -/
theorem ravnotezje {z F R T Q K G G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (h : Gibbs z F R T Q G G0 E E0) (k : G0 = -(R * T * Real.log K)) : E = 0 ↔ Q = K := by
  have a := h.sestava; rw [h.napetost, k] at a
  have c := mul_pos hz hF; have d := mul_pos hR hT
  have e : z * F * E = R * T * (Real.log K - Real.log Q) := by linarith
  constructor
  · rintro rfl
    rw [mul_zero, eq_comm, mul_eq_zero] at e
    exact (log_injOn_pos hQ hK (by linarith [e.resolve_left d.ne']))
  · rintro rfl
    rw [sub_self, mul_zero, mul_eq_zero] at e; exact e.resolve_left c.ne'
/-- Zgled: K = e, Q = 1.
pomozno -/
theorem zgled2 : Gibbs 1 1 1 1 1 (-1) (-1) 1 1 ∧ (-1 : ℝ) = -(1 * 1 * Real.log (Real.exp 1)) := ⟨⟨by simp, by norm_num, by norm_num⟩, by simp⟩
example := ravnotezje (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos 1) zgled2.1 zgled2.2

/-- pomozno -/
theorem rav25 {E0 z K : ℝ} (hz : 0 < z) : n25 E0 z K = 0 ↔ logb 10 K = z * E0 / 0.0592 := by
  unfold n25
  rw [eq_div_iff (by norm_num), sub_eq_zero, div_mul_eq_mul_div, eq_div_iff hz.ne']
  constructor <;> intro h <;> linarith

/-- Konstanta ravnotežja iz standardne napetosti: Nernstova enačba s faktorjem 0,0592 V in E = 0.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#konstanta-ravnotezja
besedilo: »$$\log K = \frac{zE^\circ}{0{,}0592\,\mathrm{V}}$$« -/
theorem konstanta_ravnotezja {E0 z K : ℝ} (hz : 0 < z) (h : n25 E0 z K = 0) : logb 10 K = z * E0 / 0.0592 := (rav25 hz).1 h
example := konstanta_ravnotezja (E0 := 0.0592) (z := 1) (K := 10) (by norm_num) (by rw [n25, logb_self_eq_one (by norm_num)]; norm_num)

/-- E° ni odvisen od sestave Q: iz E = 0 pri Q = K ne sledi E° = 0; E° je nič le pri K = 1.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#prazen-clen
besedilo: »Člen, ki se je izpraznil do ravnotežja, ima $E = 0$; njegov $E^\circ$ se ni spremenil.« -/
theorem prazen_clen {E0 z K : ℝ} (hz : 0 < z) (hK : 0 < K) (h : n25 E0 z K = 0) : (∀ Q, n25 E0 z Q + 0.0592 / z * logb 10 Q = E0) ∧ (E0 = 0 ↔ K = 1) := by
  refine ⟨fun Q => by unfold n25; ring, ?_⟩
  have a := (rav25 hz).1 h
  constructor
  · rintro rfl
    rw [mul_zero, zero_div, logb_eq_zero] at a
    rcases a with a | a | a | a | a | a <;> first | exact a | (norm_num at a; done) | linarith
  · rintro rfl
    rw [logb_one, eq_comm, div_eq_zero_iff] at a
    exact (mul_eq_zero.1 (a.resolve_right (by norm_num))).resolve_left hz.ne'
example := prazen_clen (E0 := 0.0592) (z := 1) (K := 10) (by norm_num) (by norm_num) (by rw [n25, logb_self_eq_one (by norm_num)]; norm_num)

/-- Enaki elektrodi: E° člena je E° − E° = 0; pri enakih koncentracijah napetosti ni, pri različnih je.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#koncentracijski-clen
besedilo: »Elektrodi sta enaki, raztopini pa ne. Tedaj je $E^\circ = 0$ in napetost prihaja samo iz razlike koncentracij« -/
theorem koncentracijski_clen (E0 c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : E0 - E0 = 0 ∧ (kov E0 2 c₂ - kov E0 2 c₁ = 0 ↔ c₁ = c₂) := by
  refine ⟨by ring, ?_⟩
  rw [koncen E0 2 h1 h2, mul_eq_zero, or_iff_right (by norm_num), logb_div h2.ne' h1.ne', sub_eq_zero]
  exact ⟨fun h => (logb_injOn_pos (by norm_num) h2 h1 h).symm, fun h => by rw [h]⟩
example := koncentracijski_clen 0.34 0.01 0.1 (by norm_num) (by norm_num)

/-- Napetost koncentracijskega člena iz potencialov obeh bakrovih elektrod (leva c₁, desna c₂).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#koncentracijska-napetost
besedilo: »$$E = \frac{0{,}0592\,\mathrm{V}}{2}\log\frac{c_2}{c_1}$$« -/
theorem koncentracijska_napetost (E0 c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : kov E0 2 c₂ - kov E0 2 c₁ = 0.0592 / 2 * logb 10 (c₂ / c₁) := koncen E0 2 h1 h2
example := koncentracijska_napetost 0.34 0.01 0.1 (by norm_num) (by norm_num)

/-- pomozno -/
theorem konc_poz (E0 z : ℝ) {c₁ c₂ : ℝ} (hz : 0 < z) (h1 : 0 < c₁) (h2 : 0 < c₂) : 0 < kov E0 z c₂ - kov E0 z c₁ ↔ c₁ < c₂ := by
  rw [koncen E0 z h1 h2, mul_pos_iff_of_pos_left (by positivity), logb_poz (by positivity), one_lt_div h1]

/-- Leva elektroda je anoda (napetost E > 0 za reakcijo M²⁺(c₂) → M²⁺(c₁)) natanko tedaj, ko je levo bolj razredčena raztopina; ta reakcija koncentraciji približuje.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#anoda-razredcena
besedilo: »Anoda je v bolj razredčeni raztopini: tam se baker raztaplja, v bolj koncentrirani se izloča, koncentraciji se izenačujeta« -/
theorem anoda_razredcena (E0 c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : (0 < kov E0 2 c₂ - kov E0 2 c₁ ↔ c₁ < c₂) ∧ ∀ x, 0 < x → x < c₂ - c₁ → |(c₂ - x) - (c₁ + x)| < |c₂ - c₁| := by
  refine ⟨konc_poz E0 2 (by norm_num) h1 h2, fun x hx h => ?_⟩
  rw [abs_of_pos (by linarith : 0 < c₂ - c₁), abs_lt]; constructor <;> linarith
example := anoda_razredcena 0.34 0.01 0.1 (by norm_num) (by norm_num)

/-- Desetkratna (in vsaka enaka) razredčitev obeh raztopin napetosti ne spremeni.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#razredcitev
besedilo: »Nič. Odvisna je od razmerja $c_2/c_1$, ki ostane enako« -/
theorem razredcitev (E0 c₁ c₂ k : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (hk : 0 < k) : c₂ / k / (c₁ / k) = c₂ / c₁ ∧ kov E0 2 (c₂ / k) - kov E0 2 (c₁ / k) = kov E0 2 c₂ - kov E0 2 c₁ := by
  have e : c₂ / k / (c₁ / k) = c₂ / c₁ := by field_simp
  exact ⟨e, by rw [koncen E0 2 (by positivity) (by positivity), koncen E0 2 h1 h2, e]⟩
example := razredcitev 0.34 0.01 0.1 10 (by norm_num) (by norm_num) (by norm_num)

/-! ## Elektroliza in Faradayev zakon -/

/-- Pri toku je potencial anode višji za ηa, potencial katode nižji za ηk, vir pa pokrije še padec IR. Pri členu iste izgube napetost zmanjšajo.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#napetost-elektrolize
besedilo: »$$U = E_{\mathrm{rev}} + \eta_\mathrm{a} + \eta_\mathrm{k} + IR_\Omega$$« -/
theorem napetost_elektrolize (Ea Ek Erev ηa ηk I R U : ℝ) (h : U = (Ea + ηa) - (Ek - ηk) + I * R) (hr : Erev = Ea - Ek) (ha : 0 ≤ ηa) (hk : 0 ≤ ηk) (hI : 0 ≤ I) (hR : 0 ≤ R) :
    U = Erev + ηa + ηk + I * R ∧ Erev ≤ U ∧ Erev - ηa - ηk - I * R ≤ Erev := by
  have := mul_nonneg hI hR; exact ⟨by linarith, by linarith, by linarith⟩
example := napetost_elektrolize 1.23 0 1.23 0.3 0.05 100 0.001 1.68 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pretok naboja: stalen tok I v času t, elektroni n(e⁻) = q/F, produktu pripade delež ε, za mol produkta je potrebnih z molov elektronov. -/
structure Faraday (I t F z ε M q ne n m : ℝ) : Prop where
  naboj : q = I * t
  elektroni : ne = q / F
  produkt : z * n = ε * ne
  masa : m = n * M

/-- pomozno -/
theorem far {I t F z ε M q ne n m : ℝ} (hz : 0 < z) (h : Faraday I t F z ε M q ne n m) : n = ε * (I * t / F) / z ∧ m = ε * (I * t * M / (z * F)) := by
  have a : n = ε * (I * t / F) / z := by rw [eq_div_iff hz.ne', ← h.naboj, ← h.elektroni, ← h.produkt]; ring
  exact ⟨a, by rw [h.masa, a]; field_simp⟩
/-- pomozno -/
theorem far_zgled : Faraday 10 20 100 2 0.5 60 200 2 0.5 30 := by constructor <;> norm_num

/-- Pri stalnem toku je preneseni naboj It (integral toka po času).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naboj
besedilo: »Skozi elektrodo teče stalen tok, preneseni naboj je $q = It$« -/
theorem naboj (I t : ℝ) : ∫ _ in (0 : ℝ)..t, I = I * t := by simp [mul_comm]

/-- Izrek (Faradayev zakon).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#faraday
besedilo: »$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$« -/
theorem faraday {I t F z ε M q ne n m : ℝ} (hz : 0 < z) (h : Faraday I t F z ε M q ne n m) : m = ε * (I * t * M / (z * F)) := (far hz h).2
example := faraday (by norm_num) far_zgled

/-- Koraki izpeljave.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#faraday-izpeljava
besedilo: »Množina elektronov je $n(\mathrm{e^-}) = It/F$, produktu pripade $\varepsilon\,n(\mathrm{e^-})$, na en mol produkta gre $z$ molov elektronov, masa je $m = nM$« -/
theorem faraday_izpeljava {I t F z ε M q ne n m : ℝ} (hz : 0 < z) (h : Faraday I t F z ε M q ne n m) : ne = I * t / F ∧ n = ε * ne / z ∧ m = n * M :=
  ⟨by rw [h.elektroni, h.naboj], by rw [eq_div_iff hz.ne', ← h.produkt]; ring, h.masa⟩
example := faraday_izpeljava (by norm_num) far_zgled

/-- Naboj q se razdeli na želeno reakcijo (ε q) in stranske (qs ≥ 0): ε < 1 natanko tedaj, ko stranska reakcija porabi del naboja. Napetost v maso pri danem naboju ne vstopa, energija Uq pa z njo raste.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#tokovni-izkoristek
besedilo: »Delež $\varepsilon$ je **tokovni izkoristek**. Manjši od $1$ je, kadar del naboja porabi stranska reakcija, denimo razvijanje vodika. Napetost v zakonu ne nastopa: vpliva na porabljeno **energijo** $W = Uq$, ne na maso pri danem naboju.« -/
theorem tokovni_izkoristek (ε q qs : ℝ) (hq : 0 < q) (h : ε * q + qs = q) : (ε < 1 ↔ 0 < qs) ∧ ∀ U U', U < U' → U * q < U' * q := by
  refine ⟨⟨fun k => by nlinarith, fun k => ?_⟩, fun U U' k => by gcongr⟩
  by_contra c; nlinarith [mul_le_mul_of_nonneg_right (not_lt.1 c) hq.le]
example := tokovni_izkoristek 0.85 100 15 (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Obrazec z redukcijskima potencialoma; pri zamenjavi vlog elektrod se napetosti spremeni predznak.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-napetost
besedilo: »$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$« -/
theorem primer_1_napetost (φk φa φH : ℝ) : φk - φa = (φk - φH) - (φa - φH) ∧ φa - φk = -((φk - φH) - (φa - φH)) := by constructor <;> ring

/-- Standardno stanje: Q = 1, zato je E = E° in ΔG° = −zFE°.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-gibbs
besedilo: »$\Delta_\mathrm{r}G^\circ = -zFE^\circ$« -/
theorem primer_1_gibbs {z F R T G G0 E E0 : ℝ} (h : Gibbs z F R T 1 G G0 E E0) : G = G0 ∧ G0 = -z * F * E0 := ⟨by rw [h.sestava]; simp, by rw [h.standardna]; ring⟩
example := primer_1_gibbs zgled

/-- Obrazec za K, tudi kot K = 10^(zE°/0,0592).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-konstanta
besedilo: »$\log K = \dfrac{zE^\circ}{0{,}0592\,\mathrm{V}}$« -/
theorem primer_1_konstanta {E0 z K : ℝ} (hz : 0 < z) (hK : 0 < K) : n25 E0 z K = 0 ↔ K = (10 : ℝ) ^ (z * E0 / 0.0592) := by
  rw [rav25 hz, logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hK, eq_comm]
example := primer_1_konstanta (E0 := 0.32) (z := 2) (K := 10) (by norm_num) (by norm_num)

/-- pomozno -/
theorem stand (E0 z : ℝ) : n25 E0 z 1 = E0 := by unfold n25; simp

/-- Napetost med elektrodama je pozitivna natanko tedaj, ko je anoda para z nižjim potencialom; elektronska bilanca da z = 2.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-anoda
besedilo: »Cink ima nižji potencial, zato je anoda: $\mathrm{Zn\,|\,Zn^{2+}\,||\,Fe^{2+}\,|\,Fe}$, reakcija $\mathrm{Zn + Fe^{2+} \to Zn^{2+} + Fe}$, $z = 2$.« -/
theorem primer_1_anoda : (∀ Ek Ea : ℝ, 0 < Ek - Ea ↔ Ea < Ek) ∧ (-0.76 : ℝ) < -0.44 ∧ (0 : ℤ) + 2 = 2 + 0 ∧ (2 : ℤ) - 0 = 2 := ⟨fun _ _ => sub_pos, by norm_num, by norm_num, by norm_num⟩

/-- Standardna napetost para Zn/Fe.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-e
besedilo: »$E^\circ = -0{,}44 - (-0{,}76) = 0{,}32\,\mathrm{V}$« -/
theorem primer_1_e : -0.44 - (-0.76) = (0.32 : ℝ) := by norm_num

/-- Gibbsova energija.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-g
besedilo: »$\Delta_\mathrm{r}G^\circ = -2 \cdot 96\,485 \cdot 0{,}32 = -61\,750\,\mathrm{J/mol}$, torej okoli $-62\,\mathrm{kJ/mol}$« -/
theorem primer_1_g {R T G E : ℝ} (h : Gibbs 2 96485 R T 1 G G E 0.32) : G = -2 * 96485 * 0.32 ∧ |G - (-61750)| < 0.5 ∧ |G / 1000 - (-62)| < 0.5 := by
  have : G = -2 * 96485 * 0.32 := by rw [h.standardna]; ring
  refine ⟨this, ?_, ?_⟩ <;> rw [this] <;> norm_num [abs_lt]
example := primer_1_g (R := 8.314) (T := 298) (G := -61750.4) (E := 0.32) ⟨by simp, by norm_num, by norm_num⟩

/-- Konstanta ravnotežja; K leži med 5,5·10¹⁰ in 6,5·10¹⁰.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-k
besedilo: »$\log K = \dfrac{2 \cdot 0{,}32}{0{,}0592} = 10{,}8$, zato je $K \approx 6 \cdot 10^{10}$.« -/
theorem primer_1_k {K : ℝ} (hK : 0 < K) (h : n25 0.32 2 K = 0) : logb 10 K = 2 * 0.32 / 0.0592 ∧ |2 * 0.32 / 0.0592 - (10.8 : ℝ)| < 0.05 ∧ |K - 6 * 10 ^ 10| < 0.5 * 10 ^ 10 := by
  refine ⟨(rav25 (by norm_num)).1 h, by norm_num [abs_lt], ?_⟩
  have e := (primer_1_konstanta (by norm_num) hK).1 h
  have i : K⁻¹ = (10 : ℝ) ^ (-(400 / 37 : ℝ)) := by rw [e, ← rpow_neg (by norm_num)]; norm_num
  have d := des (x := K⁻¹) (l := 1 / 65000000000) (u := 1 / 55000000000) (s := -(400 / 37 : ℝ)) (p := 400) (q := 37) (by norm_num) (by norm_num) i (by norm_num) (by norm_num) (by norm_num)
  have a : K < 65000000000 := by have := d.1; rw [one_div, inv_lt_inv₀ (by norm_num) hK] at this; exact this
  have b : 55000000000 < K := by have := d.2; rw [one_div, inv_lt_inv₀ hK (by norm_num)] at this; exact this
  rw [abs_lt]; constructor <;> norm_num <;> linarith
example := primer_1_k (K := (10 : ℝ) ^ (2 * 0.32 / 0.0592 : ℝ)) (by positivity) ((primer_1_konstanta (by norm_num) (by positivity)).2 rfl)

/-- V paru Fe/Sn je anoda železo.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-kositer
besedilo: »b) Kositer ima višji potencial od železa, zato v paru $\mathrm{Fe/Sn}$ železo postane anoda, $E^\circ = -0{,}14 - (-0{,}44) = 0{,}30\,\mathrm{V}$.« -/
theorem primer_1_kositer : (-0.44 : ℝ) < -0.14 ∧ -0.14 - (-0.44) = (0.30 : ℝ) ∧ (0 : ℝ) < -0.14 - (-0.44) := by norm_num

/-- Vlogi jekla v standardnem modelu: ob cinku (−0,76) katoda, ob kositru (−0,14) anoda.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-1-odgovor
besedilo: »ob cinku je jeklo katoda in ostane zaščiteno, dokler je cinka dovolj in je z jeklom električno povezan. Ob kositru se na poškodovanem mestu raztaplja jeklo. V morju je katodna reakcija običajno redukcija kisika, potenciali pa niso standardni, zato model pove smer, ne dejanske napetosti.« -/
theorem primer_1_odgovor : 0 < (-0.44 : ℝ) - (-0.76) ∧ (-0.44 : ℝ) - (-0.14) < 0 := by norm_num

/-! ## Primer 2 -/

/-- Množina in masa bakra.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-obrazec
besedilo: »$n(\mathrm{Cu}) = \varepsilon\,\dfrac{I\,t}{z\,F}, \qquad m = nM$« -/
theorem primer_2_obrazec {I t F z ε M q ne n m : ℝ} (hz : 0 < z) (h : Faraday I t F z ε M q ne n m) : n = ε * (I * t / (z * F)) ∧ m = n * M := ⟨by rw [(far hz h).1]; field_simp, h.masa⟩
example := primer_2_obrazec (by norm_num) far_zgled

/-- Ohranitev naboja: +2 − z = 0.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-elektroni
besedilo: »$\mathrm{Cu^{2+} + 2\,e^- \to Cu}$, torej $z = 2$.« -/
theorem primer_2_elektroni (z : ℤ) : 2 + z * (-1) = 0 ↔ z = 2 := by constructor <;> intro h <;> linarith

/-- Naboj.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-naboj
besedilo: »Naboj, s časom v sekundah: $q = 150 \cdot 4{,}00 \cdot 3600 = 2{,}16 \cdot 10^6\,\mathrm{C}$.« -/
theorem primer_2_naboj : 150 * 4.00 * 3600 = (2.16 * 10 ^ 6 : ℝ) := by norm_num

/-- Izid za množino in maso bakra iz podatkov.
pomozno -/
theorem p2 {q ne n m : ℝ} (h : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 q ne n m) : ne = 2160000 / 96485 ∧ n = 918000 / 96485 ∧ m = 918000 / 96485 * 63.55 := by
  have a := (far (by norm_num) h).1
  have b : n = 918000 / 96485 := by rw [a]; norm_num
  exact ⟨by rw [h.elektroni, h.naboj]; norm_num, b, by rw [h.masa, b]⟩
/-- pomozno -/
theorem p2_zgled : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 2160000 (2160000 / 96485) (918000 / 96485) (918000 / 96485 * 63.55) := by constructor <;> norm_num

/-- Elektroni in delež za baker.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-delez
besedilo: »Vsi elektroni: $n(\mathrm{e^-}) = \dfrac{2{,}16 \cdot 10^6}{96\,485} = 22{,}39\,\mathrm{mol}$. Bakru jih pripade $0{,}850 \cdot 22{,}39 = 19{,}03\,\mathrm{mol}$.« -/
theorem primer_2_delez {q ne n m : ℝ} (h : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 q ne n m) : |ne - 22.39| < 0.005 ∧ |0.850 * 22.39 - (19.03 : ℝ)| < 0.005 ∧ |0.850 * ne - 19.03| < 0.005 := by
  rw [(p2 h).1]; norm_num [abs_lt]
example := primer_2_delez p2_zgled

/-- Množina bakra je manjša od začetne.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-mnozina
besedilo: »$n(\mathrm{Cu}) = 19{,}03/2 = 9{,}51\,\mathrm{mol}$. V vodi ga je bilo $500 \cdot 0{,}0200 = 10{,}0\,\mathrm{mol}$, zato je rezultat mogoč.« -/
theorem primer_2_mnozina {q ne n m : ℝ} (h : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 q ne n m) : |19.03 / 2 - (9.51 : ℝ)| ≤ 0.005 ∧ |n - 9.51| < 0.005 ∧ 500 * 0.0200 = (10.0 : ℝ) ∧ n < 500 * 0.0200 := by
  rw [(p2 h).2.1]; norm_num [abs_lt, abs_le]
example := primer_2_mnozina p2_zgled

/-- Masa.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-masa
besedilo: »$m = 9{,}514 \cdot 63{,}55 = 605\,\mathrm{g}$.« -/
theorem primer_2_masa {q ne n m : ℝ} (h : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 q ne n m) : |9.514 * 63.55 - (605 : ℝ)| < 0.5 ∧ |n - 9.514| < 0.0005 ∧ |m - 605| < 0.5 := by
  rw [(p2 h).2.1, (p2 h).2.2]; norm_num [abs_lt]
example := primer_2_masa p2_zgled

/-- Preostanek; koncentracija v mol/L in mg/L (masa v mg na 500 L).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-2-ostanek
besedilo: »Ostane $10{,}0 - 9{,}514 = 0{,}486\,\mathrm{mol}$, to je $0{,}486/500 = 9{,}7 \cdot 10^{-4}\,\mathrm{mol/L}$ oziroma okoli $62\,\mathrm{mg/L}$.« -/
theorem primer_2_ostanek {q ne n m : ℝ} (h : Faraday 150 (4.00 * 3600) 96485 2 0.850 63.55 q ne n m) : 10.0 - 9.514 = (0.486 : ℝ) ∧ |0.486 / 500 - (9.7 * 10⁻¹ ^ 4 : ℝ)| < 0.05 * 10⁻¹ ^ 4 ∧ |(10.0 - n) / 500 - 9.7 * 10⁻¹ ^ 4| < 0.05 * 10⁻¹ ^ 4 ∧
    |(10.0 - n) * 63.55 * 1000 / 500 - 62| < 0.5 := by
  rw [(p2 h).2.1]; norm_num [abs_lt]
example := primer_2_ostanek p2_zgled

/-! ## Primer 3 -/

/-- Koncentracijski člen s srebrom: leva koncentracija Ag⁺ je l, desna d.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-napetost
besedilo: »$E = 0{,}0592\,\mathrm{V} \cdot \log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}}$« -/
theorem primer_3_napetost (E0 d l : ℝ) (hd : 0 < d) (hl : 0 < l) : kov E0 1 d - kov E0 1 l = 0.0592 * logb 10 (d / l) := by rw [koncen E0 1 hl hd]; ring
example := primer_3_napetost 0.8 0.01 0.001 (by norm_num) (by norm_num)

/-- Topnostni produkt je za AgCl ⇌ Ag⁺ + Cl⁻ vrednost Q = a(Ag⁺)·a(Cl⁻)/1 v ravnotežju; iz njega je koncentracija Ag⁺ enolična.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-ksp
besedilo: »$K_\mathrm{sp} = [\mathrm{Ag^+}]_\mathrm{L}\,[\mathrm{Cl^-}]$« -/
theorem primer_3_ksp (K a c : ℝ) (hc : 0 < c) : a * c / 1 = K ↔ a = K / c := by rw [div_one, eq_div_iff hc.ne']
example := primer_3_ksp 1 2 0.5 (by norm_num)

/-- pomozno -/
theorem ag {l : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) : logb 10 (0.0100 / l) = 0.399 / 0.0592 ∧ l = 0.0100 * (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ) := by
  rw [primer_3_napetost _ _ _ (by norm_num) hl] at h
  have a : logb 10 (0.0100 / l) = 0.399 / 0.0592 := by rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨a, ?_⟩
  have b := (logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by positivity)).1 a
  rw [rpow_neg (by norm_num), b]; field_simp
/-- pomozno -/
theorem ag_m : 1.8155 * 10⁻¹ ^ 7 < (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ) ∧ (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ) < 1.8245 * 10⁻¹ ^ 7 :=
  des (p := 1995) (q := 296) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem ag_zgled : 0 < 0.0100 * (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ) ∧ kov 0.80 1 0.0100 - kov 0.80 1 (0.0100 * (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ)) = 0.399 := by
  have p : 0 < 0.0100 * (10 : ℝ) ^ (-(0.399 / 0.0592) : ℝ) := by positivity
  refine ⟨p, ?_⟩
  rw [primer_3_napetost _ _ _ (by norm_num) p, div_mul_cancel_left₀ (by norm_num), ← rpow_neg (by norm_num), neg_neg, logb_rpow (by norm_num) (by norm_num)]; norm_num

/-- Srebrovi elektrodi imata enak E°, zato je E° člena 0; izmerjena pozitivna napetost pove, da je levo Ag⁺ manj kot desno.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-koncentracijski
besedilo: »Obe elektrodi sta srebro v ravnotežju z ioni $\mathrm{Ag^+}$, zato gre za koncentracijski člen z $E^\circ = 0$ in $z = 1$. Levo je $\mathrm{Ag^+}$ zelo malo, kolikor ga dopušča obarjanje.« -/
theorem primer_3_koncentracijski {l : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) : (0.80 : ℝ) - 0.80 = 0 ∧ l < 0.0100 :=
  ⟨by norm_num, (konc_poz 0.80 1 (by norm_num) hl (by norm_num)).1 (by rw [h]; norm_num)⟩
example := primer_3_koncentracijski ag_zgled.1 ag_zgled.2

/-- Logaritem razmerja.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-logaritem
besedilo: »$\log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}} = \dfrac{0{,}399}{0{,}0592} = 6{,}74$.« -/
theorem primer_3_logaritem {l : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) : logb 10 (0.0100 / l) = 0.399 / 0.0592 ∧ |0.399 / 0.0592 - (6.74 : ℝ)| < 0.005 := ⟨(ag hl h).1, by norm_num [abs_lt]⟩
example := primer_3_logaritem ag_zgled.1 ag_zgled.2

/-- Koncentracija Ag⁺ na levi (z zaokroženim eksponentom in natančno).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-srebro
besedilo: »$[\mathrm{Ag^+}]_\mathrm{L} = 0{,}0100 \cdot 10^{-6{,}74} = 1{,}82 \cdot 10^{-9}\,\mathrm{mol/L}$.« -/
theorem primer_3_srebro {l : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) :
    |0.0100 * (10 : ℝ) ^ (-6.74 : ℝ) - 1.82 * 10⁻¹ ^ 9| < 0.005 * 10⁻¹ ^ 9 ∧ |l - 1.82 * 10⁻¹ ^ 9| < 0.005 * 10⁻¹ ^ 9 := by
  have a := des (x := (10 : ℝ) ^ (-6.74 : ℝ)) (l := 1.8155 * 10⁻¹ ^ 7) (u := 1.8245 * 10⁻¹ ^ 7) (s := -6.74) (p := 337) (q := 50) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num) (by norm_num)
  have b := ag_m; have e := (ag hl h).2
  constructor
  · rw [abs_lt]; constructor <;> norm_num at a ⊢ <;> linarith
  · rw [e, abs_lt]; constructor <;> norm_num at b ⊢ <;> linarith
example := primer_3_srebro ag_zgled.1 ag_zgled.2

/-- Topnostni produkt.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-produkt
besedilo: »$K_\mathrm{sp} = 1{,}82 \cdot 10^{-9} \cdot 0{,}100 = 1{,}8 \cdot 10^{-10}$ (ravnotežje ob trdnem $\mathrm{AgCl}$).« -/
theorem primer_3_produkt {l K : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) (hK : K = l * 0.100) : |1.82 * 10⁻¹ ^ 9 * 0.100 - (1.8 * 10⁻¹ ^ 10 : ℝ)| < 0.05 * 10⁻¹ ^ 10 ∧ |K - 1.8 * 10⁻¹ ^ 10| < 0.05 * 10⁻¹ ^ 10 := by
  have b := abs_lt.1 (primer_3_srebro hl h).2
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [hK, abs_lt]; constructor <;> norm_num at b ⊢ <;> linarith
example := primer_3_produkt ag_zgled.1 ag_zgled.2 rfl

/-- Potencial srebra ob trdnem AgCl, zapisan z [Cl⁻], ima obliko Nernstove enačbe za AgCl + e⁻ → Ag + Cl⁻ (Q = [Cl⁻]); pri [Cl⁻] = 1 je [Ag⁺] = Ksp, potencial pa je E°(AgCl/Ag).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-par
besedilo: »Potencial para $\mathrm{AgCl/Ag}$ je potencial srebra, ko je $[\mathrm{Cl^-}] = 1\,\mathrm{mol/L}$. Tedaj je $[\mathrm{Ag^+}] = K_\mathrm{sp}$ in« -/
theorem primer_3_par (E0 K : ℝ) (hK : 0 < K) : (∀ a, a * 1 = K → a = K) ∧ ∀ a c, 0 < c → a * c = K → kov E0 1 a = n25 (kov E0 1 K) 1 c ∧ n25 (kov E0 1 K) 1 1 = kov E0 1 K := by
  refine ⟨fun a h => by linarith, fun a c hc h => ⟨?_, stand _ _⟩⟩
  have : a = K / c := (eq_div_iff hc.ne').2 h
  rw [this, kov_eq, kov_eq, n25, logb_div hK.ne' hc.ne']; ring
example := (primer_3_par 0.8 0.1 (by norm_num)).2 0.2 0.5 (by norm_num) (by norm_num)

/-- pomozno -/
theorem agcl {l K : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) (hK : K = l * 0.100) : kov 0.80 1 K = 0.2234 := by
  have e : kov 0.80 1 l = kov 0.80 1 0.0100 - 0.399 := by linarith
  have t : logb 10 (0.1 : ℝ) = -1 := by rw [show (0.1 : ℝ) = 10⁻¹ by norm_num, logb_inv, logb_self_eq_one (by norm_num)]
  have t2 : logb 10 (0.0100 : ℝ) = -2 := by rw [show (0.0100 : ℝ) = 0.1 * 0.1 by norm_num, logb_mul (by norm_num) (by norm_num), t]; norm_num
  rw [kov_eq, kov_eq, t2] at e
  rw [hK, kov_eq, show (0.100 : ℝ) = 0.1 by norm_num, logb_mul hl.ne' (by norm_num), t]; norm_num at e ⊢; linarith

/-- Standardni potencial para AgCl/Ag (z zaokroženim Ksp in natančno).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-standardni
besedilo: »$E^\circ(\mathrm{AgCl/Ag}) = 0{,}80 + 0{,}0592 \cdot \log(1{,}8 \cdot 10^{-10}) = 0{,}22\,\mathrm{V}$.« -/
theorem primer_3_standardni {l K : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) (hK : K = l * 0.100) : |0.80 + 0.0592 * logb 10 (1.8 * 10⁻¹ ^ 10) - 0.22| < 0.005 ∧ |kov 0.80 1 K - 0.22| < 0.005 := by
  have a := log_meji (A := 1.8 * 10⁻¹ ^ 10) (q := 50) (a := 487) (b := 488) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  constructor
  · rw [abs_lt]; constructor <;> norm_num at a ⊢ <;> linarith
  · rw [agcl hl h hK]; norm_num [abs_lt]
example := primer_3_standardni ag_zgled.1 ag_zgled.2 rfl

/-- Oba izida.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-3-odgovor
besedilo: »$K_\mathrm{sp} \approx 1{,}8 \cdot 10^{-10}$ in $E^\circ(\mathrm{AgCl/Ag}) \approx +0{,}22\,\mathrm{V}$« -/
theorem primer_3_odgovor {l K : ℝ} (hl : 0 < l) (h : kov 0.80 1 0.0100 - kov 0.80 1 l = 0.399) (hK : K = l * 0.100) : |K - 1.8 * 10⁻¹ ^ 10| < 0.05 * 10⁻¹ ^ 10 ∧ |kov 0.80 1 K - 0.22| < 0.005 :=
  ⟨(primer_3_produkt hl h hK).2, (primer_3_standardni hl h hK).2⟩
example := primer_3_odgovor ag_zgled.1 ag_zgled.2 rfl

/-! ## Primer 4 -/

/-- Potrebni naboj iz mase pri ε = 1 in energija pri stalni napetosti U (∫ U·I dt = U·q).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-obrazec
besedilo: »$q = zF\,\dfrac{m}{M}, \qquad W = Uq$« -/
theorem primer_4_obrazec {I t F z M q ne n m : ℝ} (hF : 0 < F) (hM : 0 < M) (h : Faraday I t F z 1 M q ne n m) : q = z * F * (m / M) ∧ ∀ U, ∫ _ in (0 : ℝ)..t, U * I = U * q := by
  constructor
  · have a := h.elektroni; rw [eq_div_iff hF.ne'] at a
    rw [h.masa, mul_div_cancel_right₀ _ hM.ne', ← a, ← one_mul ne, ← h.produkt]; ring
  · intro U; rw [h.naboj, intervalIntegral.integral_const]; simp only [sub_zero, smul_eq_mul]; ring
example := primer_4_obrazec (I := 10) (t := 20) (F := 100) (z := 2) (M := 60) (q := 200) (ne := 2) (n := 1) (m := 60) (by norm_num) (by norm_num) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Množina vodika in elektronska bilanca 2 H⁺ + z e⁻ → H₂.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-mnozina
besedilo: »$n(\mathrm{H_2}) = 1000/2{,}016 = 496{,}0\,\mathrm{mol}$; za vsako molekulo gresta $2$ elektrona.« -/
theorem primer_4_mnozina : |1000 / 2.016 - (496.0 : ℝ)| < 0.05 ∧ ∀ z : ℤ, 2 - z = 0 ↔ z = 2 := ⟨by norm_num [abs_lt], fun z => by constructor <;> intro h <;> linarith⟩

/-- Naboj.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-naboj
besedilo: »$q = 2 \cdot 96\,485 \cdot 496{,}0 = 9{,}57 \cdot 10^7\,\mathrm{C}$.« -/
theorem primer_4_naboj : |2 * 96485 * 496.0 - (9.57 * 10 ^ 7 : ℝ)| < 0.005 * 10 ^ 7 ∧ |2 * 96485 * (1000 / 2.016) - (9.57 * 10 ^ 7 : ℝ)| < 0.005 * 10 ^ 7 := by norm_num [abs_lt]

/-- Kilovatna ura je 1000 W skozi 3600 s.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-kwh
besedilo: »$1\,\mathrm{kWh} = 3{,}6 \cdot 10^6\,\mathrm{J}$« -/
theorem primer_4_kwh : 1000 * 3600 = (3.6 * 10 ^ 6 : ℝ) := by norm_num

/-- Energija za kilogram vodika.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-energija
besedilo: »$W = 1{,}85 \cdot 9{,}57 \cdot 10^7 = 1{,}77 \cdot 10^8\,\mathrm{J}$, to je približno $49\,\mathrm{kWh}$.« -/
theorem primer_4_energija : |1.85 * (9.57 * 10 ^ 7) - (1.77 * 10 ^ 8 : ℝ)| < 0.005 * 10 ^ 8 ∧ |1.85 * (2 * 96485 * (1000 / 2.016)) / (3.6 * 10 ^ 6) - (49 : ℝ)| < 0.5 := by norm_num [abs_lt]

/-- Pri istem naboju je razmerje energij razmerje napetosti; presežek nad termonevtralno napetostjo je 20 % energije.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#primer-4-izkoristek
besedilo: »Naboj je v obeh primerih enak, zato je izkoristek kar razmerje napetosti: $1{,}48/1{,}85 = 0{,}80$, torej $80\,\%$. Preostalih $20\,\%$ se sprosti kot toplota v celici« -/
theorem primer_4_izkoristek (q : ℝ) (hq : 0 < q) : 1.48 * q / (1.85 * q) = 1.48 / 1.85 ∧ 1.48 / 1.85 = (0.80 : ℝ) ∧ (1.85 * q - 1.48 * q) / (1.85 * q) = 0.20 := by
  refine ⟨by field_simp, by norm_num, by field_simp; norm_num⟩
example := primer_4_izkoristek 1 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Dvakratna sprememba predznaka da napačno vrednost.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#dvojni-predznak
besedilo: »Kdor potencial anode najprej obrne in ga nato še odšteje, za $\mathrm{Zn/Fe}$ dobi $-0{,}44 - 0{,}76 = -1{,}20\,\mathrm{V}$. Uporabi redukcijska potenciala in odštej enkrat.« -/
theorem dvojni_predznak : -0.44 - 0.76 = (-1.20 : ℝ) ∧ (-0.44 - 0.76 : ℝ) ≠ -0.44 - (-0.76) ∧ -0.44 - (-0.76) = (0.32 : ℝ) := by norm_num

/-- Pri podvojeni polreakciji se podvojita ΔG° in z, potencial ostane enak.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#podvojena-reakcija
besedilo: »Pri $\mathrm{2\,Ag^+ + 2\,e^- \to 2\,Ag}$ se podvojita $\Delta_\mathrm{r}G^\circ$ in $z$, njuno razmerje pa ostane enako, zato je $E^\circ$ še vedno $0{,}80\,\mathrm{V}$.« -/
theorem podvojena_reakcija (F G : ℝ) (hF : 0 < F) (h : -G / (1 * F) = 0.80) : -(2 * G) / (2 * 1 * F) = 0.80 := by rw [← h]; field_simp
example := podvojena_reakcija 100 (-80) (by norm_num) (by norm_num)

/-- V ravnotežju je E = 0, E° pa je RT ln K/(zF).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#ravnotezje-napaka
besedilo: »Nič je $E$. Standardna napetost je pri dani temperaturi konstanta reakcije in je povezana s $K$.« -/
theorem ravnotezje_napaka {z F R T Q K G G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (h : Gibbs z F R T Q G G0 E E0) (k : G0 = -(R * T * Real.log K)) :
    (Q = K → E = 0) ∧ E0 = R * T / (z * F) * Real.log K := by
  refine ⟨fun e => (ravnotezje hz hF hR hT (e ▸ hK) hK h k).2 e, ?_⟩
  have := h.standardna; rw [k] at this; field_simp; linarith
example := ravnotezje_napaka (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos 1) zgled2.1 zgled2.2

/-- Dva poskusa z istim nabojem, M, z in ε dasta isto maso ne glede na napetosti; energiji sta v razmerju napetosti.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#masa-naboj
besedilo: »Maso določa naboj. Napetost odloča, ali reakcija steče in koliko energije plačamo« -/
theorem masa_naboj {I t I' t' F z ε M q ne n m ne' n' m' U U' : ℝ} (hz : 0 < z) (hq : 0 < q) (hU : 0 < U') (h : Faraday I t F z ε M q ne n m) (h' : Faraday I' t' F z ε M q ne' n' m') : m = m' ∧ U * q / (U' * q) = U / U' := by
  refine ⟨?_, by field_simp⟩
  rw [(far hz h).2, (far hz h').2, ← h.naboj, ← h'.naboj]
example := masa_naboj (U := 3) (U' := 2) (by norm_num) (by norm_num) (by norm_num) far_zgled far_zgled

/-- Isti zapis; napetost je pozitivna natanko pri višjem potencialu katode.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-napetost
besedilo: »$$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$$« -/
theorem povzetek_napetost (φk φa φH Ek Ea E : ℝ) (hk : Ek = φk - φH) (ha : Ea = φa - φH) (h : E = φk - φa) : E = Ek - Ea ∧ (0 < E ↔ Ea < Ek) := by
  have : E = Ek - Ea := by linarith
  exact ⟨this, by rw [this, sub_pos]⟩
example := povzetek_napetost 5 3.9 4.66 0.34 (-0.76) 1.1 (by norm_num) (by norm_num) (by norm_num)

/-- Energija in spontanost (ΔG < 0).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-energija
besedilo: »**Energija:** $\Delta_\mathrm{r}G = -zFE$; pri $E > 0$ je reakcija spontana.« -/
theorem povzetek_energija (z F E G w : ℝ) (hz : 0 < z) (hF : 0 < F) (h1 : w = z * F * E) (h2 : w = -G) : G = -z * F * E ∧ (0 < E → G < 0) :=
  ⟨by linarith, (spontanost z F E G hz hF (by linarith)).1⟩
example := povzetek_energija 2 96485 1 (-192970) 192970 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- V standardnem stanju je E = E°; desetkratno povečanje Q zniža napetost za 0,0592 V/z.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-nernst
besedilo: »$$E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$« -/
theorem povzetek_nernst (E0 z Q : ℝ) (hQ : 0 < Q) : n25 E0 z Q = E0 - 0.0592 / z * logb 10 Q ∧ n25 E0 z 1 = E0 ∧ n25 E0 z (10 * Q) = n25 E0 z Q - 0.0592 / z := by
  refine ⟨rfl, stand _ _, ?_⟩
  unfold n25; rw [logb_mul (by norm_num) hQ.ne', logb_self_eq_one (by norm_num)]; ring
example := povzetek_nernst 1.1 2 5 (by norm_num)

/-- Pogoj ravnotežja in vrednost log K sta enakovredna.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-ravnotezje
besedilo: »**Ravnotežje:** $E = 0$ in $\log K = zE^\circ/0{,}0592\,\mathrm{V}$.« -/
theorem povzetek_ravnotezje (E0 z K : ℝ) (hz : 0 < z) : n25 E0 z K = 0 ↔ logb 10 K = z * E0 / 0.0592 := rav25 hz
example := povzetek_ravnotezje 1.1 2 5 (by norm_num)

/-- Kovinski elektrodi v raztopinah istih ionov.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-koncentracijski
besedilo: »**Koncentracijski člen** ima $E^\circ = 0$; pri kovini v raztopini njenih ionov je anoda v bolj razredčeni raztopini.« -/
theorem povzetek_koncentracijski (E0 z c₁ c₂ : ℝ) (hz : 0 < z) (h1 : 0 < c₁) (h2 : 0 < c₂) : E0 - E0 = 0 ∧ (0 < kov E0 z c₂ - kov E0 z c₁ ↔ c₁ < c₂) := ⟨by ring, konc_poz E0 z hz h1 h2⟩
example := povzetek_koncentracijski 0.34 2 0.01 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Masa je sorazmerna s tokom, časom in tokovnim izkoristkom.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#povzetek-faraday
besedilo: »$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$« -/
theorem povzetek_faraday {I t F z ε M q ne n m q' ne' n' m' k : ℝ} (hz : 0 < z) (h : Faraday I t F z ε M q ne n m) (h' : Faraday (k * I) t F z ε M q' ne' n' m') : m = ε * (I * t * M / (z * F)) ∧ m' = k * m := by
  refine ⟨(far hz h).2, ?_⟩; rw [(far hz h).2, (far hz h').2]; ring
example := povzetek_faraday (k := 2) (q' := 400) (ne' := 4) (n' := 1) (m' := 60) (by norm_num) far_zgled ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Obe izpeljavi skupaj.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#izpit-izpeljavi
besedilo: »izpeljavo $\Delta_\mathrm{r}G = -zFE$ in temperaturne odvisnosti napetosti;« -/
theorem izpit_izpeljavi {z F S T : ℝ} {G E w : ℝ → ℝ} (hz : 0 < z) (hF : 0 < F) (h1 : ∀ t, w t = z * F * E t) (h2 : ∀ t, w t = -G t) (hG : HasDerivAt G (-S) T) : (∀ t, G t = -z * F * E t) ∧ HasDerivAt E (S / (z * F)) T :=
  ⟨fun t => by linarith [h1 t, h2 t], temp hz hF (fun t => by linarith [h1 t, h2 t]) hG⟩
example := izpit_izpeljavi (z := 2) (F := 1) (S := 6) (T := 300) (w := fun t => 6 * t) (E := fun t => 3 * t) (by norm_num) (by norm_num) (fun t => by ring) (fun t => by ring) temp_zgled.2

/-- Pri E° = 0 je napetost samo popravek, ki je pri Q < 1 pozitiven.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#izpit-koncentracijski
besedilo: »zakaj ima koncentracijski člen napetost, čeprav je $E^\circ = 0$;« -/
theorem izpit_koncentracijski (z Q : ℝ) (hz : 0 < z) (hQ : 0 < Q) : n25 0 z Q = 0.0592 / z * logb 10 (1 / Q) ∧ (0 < n25 0 z Q ↔ Q < 1) := by
  have e : n25 0 z Q = 0.0592 / z * logb 10 (1 / Q) := by unfold n25; rw [one_div, logb_inv]; ring
  exact ⟨e, by rw [e, mul_pos_iff_of_pos_left (by positivity), logb_poz (by positivity), one_lt_div hQ]⟩
example := izpit_koncentracijski 2 0.1 (by norm_num) (by norm_num)

/-! ## Naloga 1: gorivna celica -/

/-- Standardna Gibbsova energija pri temperaturi T (ΔH°, ΔS° stalni). -/
noncomputable def G1 (T : ℝ) : ℝ := -285830 - T * (-163.34)
/-- Standardna napetost pri temperaturi T. -/
noncomputable def E1 (T : ℝ) : ℝ := -G1 T / (2 * 96485)
/-- Reakcijski kvocient. -/
noncomputable def Q1 : ℝ := 1 / (2.00 * √0.42)

/-- ΔG° pri 25 °C.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-g25
besedilo: »a) Pri $298{,}15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 298{,}15 \cdot 163{,}34 = -237\,130\,\mathrm{J/mol}$, $z = 2$.« -/
theorem naloga_1_g25 : G1 298.15 = -285830 + 298.15 * 163.34 ∧ |G1 298.15 - (-237130)| < 0.5 := by norm_num [G1, abs_lt]
/-- E° pri 25 °C.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-e25
besedilo: »$E^\circ = \dfrac{237\,130}{2 \cdot 96\,485} = 1{,}229\,\mathrm{V}$.« -/
theorem naloga_1_e25 : |237130 / (2 * 96485) - (1.229 : ℝ)| < 0.0005 ∧ |E1 298.15 - 1.229| < 0.0005 := by norm_num [E1, G1, abs_lt]
/-- ΔG° pri 80 °C.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-g80
besedilo: »Pri $353{,}15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 353{,}15 \cdot 163{,}34 = -228\,146\,\mathrm{J/mol}$.« -/
theorem naloga_1_g80 : G1 353.15 = -285830 + 353.15 * 163.34 ∧ |G1 353.15 - (-228146)| < 0.5 := by norm_num [G1, abs_lt]
/-- E° pri 80 °C.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-e80
besedilo: »$E^\circ = \dfrac{228\,146}{2 \cdot 96\,485} = 1{,}182\,\mathrm{V}$.« -/
theorem naloga_1_e80 : |228146 / (2 * 96485) - (1.182 : ℝ)| < 0.0005 ∧ |E1 353.15 - 1.182| < 0.0005 := by norm_num [E1, G1, abs_lt]

/-- Reakcijski kvocient a(H₂O)/(p(H₂)·p(O₂)^(1/2)) z a(H₂O) = 1.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-q
besedilo: »Tekoča voda šteje $1$, zato je $Q_\mathrm{r} = \dfrac{1}{2{,}00 \cdot \sqrt{0{,}42}} = 0{,}7715$. Faktor $0{,}0592$ pri $80\,^\circ\mathrm{C}$ ne velja, računamo z $RT/(zF)$:« -/
theorem naloga_1_q : 1 / (2.00 * (0.42 : ℝ) ^ (1 / 2 : ℝ)) = Q1 ∧ |Q1 - 0.7715| < 0.00005 := by
  refine ⟨by rw [Q1, sqrt_eq_rpow], ?_⟩
  have a : 0.64807 < √0.42 := lt_sqrt_of_sq_lt (by norm_num)
  have b : √0.42 < 0.64808 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  have c : 0.7715 < Q1 := by unfold Q1; generalize √0.42 = w at a b; rw [lt_div_iff₀ (by linarith)]; norm_num at b ⊢; linarith
  have d : Q1 < 0.77153 := by unfold Q1; generalize √0.42 = w at a b; rw [div_lt_iff₀ (by linarith)]; norm_num at a ⊢; linarith
  rw [abs_lt]; constructor <;> linarith

/-- Faktor RT/(zF) pri 80 °C; pri tej temperaturi RT ln 10/F ni 0,0592 V.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-faktor
besedilo: »$\dfrac{RT}{zF} = \dfrac{8{,}314 \cdot 353{,}15}{2 \cdot 96\,485} = 0{,}01522\,\mathrm{V}$.« -/
theorem naloga_1_faktor : |8.314 * 353.15 / (2 * 96485) - (0.01522 : ℝ)| < 0.000005 ∧ 0.07 < 8.314 * 353.15 * Real.log 10 / 96485 := by
  have := ln10.1; exact ⟨by norm_num [abs_lt], by norm_num at this ⊢; linarith⟩

/-- pomozno -/
theorem lnq : 0.25 < -Real.log Q1 ∧ -Real.log Q1 < 0.2728 := by
  have q : -Real.log Q1 = Real.log 1.68 / 2 := by
    have s : √0.42 ^ 2 = 0.42 := sq_sqrt (by norm_num)
    have p : 0 < √0.42 := sqrt_pos.2 (by norm_num)
    have : Q1⁻¹ ^ 2 = 1.68 := by unfold Q1; rw [one_div, inv_inv, mul_pow, s]; norm_num
    rw [← this, Real.log_pow, Real.log_inv]; push_cast; ring
  have a := ln_sp 1.68 2 1 (by norm_num) (by norm_num); have b := ln_zg 1.68 11 6 (by norm_num) (by norm_num) (by norm_num)
  rw [q]; constructor <;> norm_num at a b ⊢ <;> linarith

/-- Napetost brez toka pri 80 °C (z zaokroženimi vrednostmi in natančno) in prispevek tlaka v mV.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-napetost
besedilo: »$E = 1{,}182 - 0{,}01522 \cdot \ln 0{,}7715 = 1{,}186\,\mathrm{V}$. Tlak napetost dvigne le za okoli $4\,\mathrm{mV}$.« -/
theorem naloga_1_napetost : |1.182 - 0.01522 * Real.log 0.7715 - 1.186| < 0.0005 ∧ |nernst (E1 353.15) 8.314 353.15 2 96485 Q1 - 1.186| < 0.0005 ∧ |(nernst (E1 353.15) 8.314 353.15 2 96485 Q1 - E1 353.15) * 1000 - 4| < 0.5 := by
  have a := lnq
  have b := ln_sp (0.7715⁻¹) 4 1 (by norm_num) (by norm_num); have c := ln_zg (0.7715⁻¹) 7 2 (by norm_num) (by norm_num) (by norm_num)
  rw [Real.log_inv] at b c
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [nernst, E1, G1] at a b c ⊢ <;> linarith

/-- Poraba vodika na uro.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-vodik
besedilo: »c) $n(\mathrm{H_2}) = \dfrac{100 \cdot 3600}{2 \cdot 96\,485} = 1{,}866\,\mathrm{mol}$ na uro, to je $1{,}866 \cdot 2{,}016 = 3{,}76\,\mathrm{g}$ na uro.« -/
theorem naloga_1_vodik {q ne n m : ℝ} (h : Faraday 100 3600 96485 2 1 2.016 q ne n m) : |n - 1.866| < 0.0005 ∧ |1.866 * 2.016 - (3.76 : ℝ)| < 0.005 ∧ |m - 3.76| < 0.005 := by
  rw [(far (by norm_num) h).1, (far (by norm_num) h).2]; norm_num [abs_lt]
/-- pomozno -/
theorem n1_zgled : Faraday 100 3600 96485 2 1 2.016 360000 (360000 / 96485) (180000 / 96485) (180000 / 96485 * 2.016) := by constructor <;> norm_num
example := naloga_1_vodik n1_zgled

/-- Moč in toplota: sproščena entalpija na sekundo je vsota električne moči in toplote.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-toplota
besedilo: »Električna moč: $0{,}70 \cdot 100 = 70\,\mathrm{W}$. Vsa sproščena entalpija na sekundo: $\dfrac{1{,}866 \cdot 285\,830}{3600} = 148\,\mathrm{W}$. Toplota: $148 - 70 = 78\,\mathrm{W}$.« -/
theorem naloga_1_toplota {H Pe Qt : ℝ} (h1 : H = 180000 / 96485 * 285830 / 3600) (h2 : Pe = 0.70 * 100) (h : H = Pe + Qt) : Pe = 70 ∧ |1.866 * 285830 / 3600 - (148 : ℝ)| < 0.5 ∧ |H - 148| < 0.5 ∧ 148 - 70 = (78 : ℝ) ∧ |Qt - 78| < 0.5 := by
  have e : Qt = 180000 / 96485 * 285830 / 3600 - 0.70 * 100 := by linarith
  rw [e, h1, h2]; norm_num [abs_lt]
example := naloga_1_toplota (H := 180000 / 96485 * 285830 / 3600) (Pe := 0.70 * 100) (Qt := 180000 / 96485 * 285830 / 3600 - 0.70 * 100) rfl rfl (by ring)

/-- Zbrani izidi.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-1-odgovor
besedilo: »$E^\circ$ je $1{,}229$ oziroma $1{,}182\,\mathrm{V}$, napetost brez toka $1{,}186\,\mathrm{V}$; celica porabi $3{,}76\,\mathrm{g}$ vodika na uro, odda $70\,\mathrm{W}$ elektrike in okoli $78\,\mathrm{W}$ toplote« -/
theorem naloga_1_odgovor : |E1 298.15 - 1.229| < 0.0005 ∧ |E1 353.15 - 1.182| < 0.0005 ∧ |nernst (E1 353.15) 8.314 353.15 2 96485 Q1 - 1.186| < 0.0005 ∧ |180000 / 96485 * 2.016 - (3.76 : ℝ)| < 0.005 ∧
    |180000 / 96485 * 285830 / 3600 - 0.70 * 100 - (78 : ℝ)| < 0.5 := ⟨naloga_1_e25.2, naloga_1_e80.2, naloga_1_napetost.2.1, by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-! ## Naloga 2 -/

/-- Nernstova enačba po korakih naloge.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-nernst
besedilo: »a) Vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$: $-zFE = -zFE^\circ + RT\ln Q_\mathrm{r}$. Delimo z $-zF$ in dobimo $E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$.« -/
theorem naloga_2_nernst {z F R T Q G G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (h : Gibbs z F R T Q G G0 E E0) : -(z * F * E) = -(z * F * E0) + R * T * Real.log Q ∧ E = E0 - R * T / (z * F) * Real.log Q :=
  ⟨by rw [← h.napetost, ← h.standardna]; exact h.sestava, ner hz hF h⟩
example := naloga_2_nernst (by norm_num) (by norm_num) zgled

/-- Reakcijski kvocient: aktivnosti a i s stehiometrijskimi koeficienti ν i (za reaktante negativni). -/
noncomputable def kvocient {n : ℕ} (a ν : Fin n → ℝ) : ℝ := ∏ i, a i ^ ν i

/-- Koeficienti, pomnoženi s k: kvocient je Q^k, standardna napetost enaka.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-kvocient
besedilo: »b) Vsi koeficienti so $k$-krat večji, zato je novi kvocient $Q_\mathrm{r}^k$, število elektronov $kz$, standardna napetost pa enaka, ker je $E^\circ = -k\Delta_\mathrm{r}G^\circ/(kzF)$.« -/
theorem naloga_2_kvocient {n : ℕ} (a ν : Fin n → ℝ) (k z F G0 : ℝ) (ha : ∀ i, 0 < a i) (hk : 0 < k) : kvocient a (fun i => k * ν i) = kvocient a ν ^ k ∧ -(k * G0) / (k * z * F) = -G0 / (z * F) := by
  constructor
  · unfold kvocient
    rw [← Real.finsetProd_rpow _ _ fun i _ => rpow_nonneg (ha i).le _]
    exact Finset.prod_congr rfl fun i _ => by rw [← rpow_mul (ha i).le, mul_comm]
  · rw [← mul_neg, mul_assoc, mul_div_mul_left _ _ hk.ne']
example := naloga_2_kvocient (![2, 3]) (![1, -1]) 2 2 96485 (-1000) (by intro i; fin_cases i <;> norm_num) (by norm_num)

/-- Popravek in napetost ostaneta enaka.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-popravek
besedilo: »Popravek je $\dfrac{RT}{kzF}\ln Q_\mathrm{r}^k = \dfrac{RT}{kzF} \cdot k\ln Q_\mathrm{r} = \dfrac{RT}{zF}\ln Q_\mathrm{r}$. Oba člena sta nespremenjena, torej tudi $E$.« -/
theorem naloga_2_popravek (E0 R T z F Q k : ℝ) (hQ : 0 < Q) (hk : 0 < k) : R * T / (k * z * F) * Real.log (Q ^ k) = R * T / (z * F) * Real.log Q ∧ nernst E0 R T (k * z) F (Q ^ k) = nernst E0 R T z F Q := by
  have e : R * T / (k * z * F) * Real.log (Q ^ k) = R * T / (z * F) * Real.log Q := by
    rw [Real.log_rpow hQ, mul_assoc k z F, mul_comm k (z * F), ← div_div]; field_simp
  exact ⟨e, by unfold nernst; rw [e]⟩
example := naloga_2_popravek 1 8.314 298 2 96485 3 2 (by norm_num) (by norm_num)

/-- Napetost člena M|M(c₁)||M(c₂)|M: potencial katode minus potencial anode, vsak po Nernstovi enačbi za redukcijo (Q = 1/c), je Nernstova enačba celotne reakcije s Q = c₁/c₂.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-clen
besedilo: »c) Anoda levo: $\mathrm{M \to M}^{z+}(c_1) + z\,\mathrm{e^-}$, katoda desno: $\mathrm{M}^{z+}(c_2) + z\,\mathrm{e^-} \to \mathrm{M}$. Skupaj $\mathrm{M}^{z+}(c_2) \to \mathrm{M}^{z+}(c_1)$, $Q_\mathrm{r} = c_1/c_2$.« -/
theorem naloga_2_clen (E0 R T z F c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : nernst E0 R T z F (1 / c₂) - nernst E0 R T z F (1 / c₁) = nernst 0 R T z F (c₁ / c₂) := by
  unfold nernst; rw [one_div, one_div, Real.log_inv, Real.log_inv, Real.log_div h1.ne' h2.ne']; ring
example := naloga_2_clen 0.34 8.314 298 2 96485 0.01 0.1 (by norm_num) (by norm_num)

/-- Leva elektroda je anoda natanko pri c₁ < c₂.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-anoda
besedilo: »Elektrodi sta enaki, zato je $E^\circ = 0$ in $E = \dfrac{RT}{zF}\ln\dfrac{c_2}{c_1}$. Reakcija spontano teče v zapisani smeri, ko je $E > 0$, torej ko je $c_1 < c_2$: anoda je v bolj razredčeni raztopini.« -/
theorem naloga_2_anoda (R T z F c₁ c₂ : ℝ) (hR : 0 < R) (hT : 0 < T) (hz : 0 < z) (hF : 0 < F) (h1 : 0 < c₁) (h2 : 0 < c₂) : nernst 0 R T z F (c₁ / c₂) = R * T / (z * F) * Real.log (c₂ / c₁) ∧ (0 < nernst 0 R T z F (c₁ / c₂) ↔ c₁ < c₂) := by
  have e : nernst 0 R T z F (c₁ / c₂) = R * T / (z * F) * Real.log (c₂ / c₁) := by unfold nernst; rw [Real.log_div h1.ne' h2.ne', Real.log_div h2.ne' h1.ne']; ring
  refine ⟨e, ?_⟩
  rw [e, mul_pos_iff_of_pos_left (by positivity), Real.log_pos_iff (by positivity), one_lt_div h1]
example := naloga_2_anoda 8.314 298 2 96485 0.01 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- V ravnotežju (ΔG = 0) je E = 0 in E° = RT ln K/(zF), kar je nič natanko pri K = 1.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-2-odgovor
besedilo: »d) Ne drži. V ravnotežju je $\Delta_\mathrm{r}G = 0$, zato je $E = 0$ in $Q_\mathrm{r} = K$. Iz tega sledi $E^\circ = \frac{RT}{zF}\ln K$, kar je nič le v posebnem primeru $K = 1$.« -/
theorem naloga_2_odgovor {z F R T K G0 E E0 : ℝ} (hz : 0 < z) (hF : 0 < F) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (h : Gibbs z F R T K 0 G0 E E0) : E = 0 ∧ E0 = R * T / (z * F) * Real.log K ∧ (E0 = 0 ↔ K = 1) := by
  have c := mul_pos hz hF
  have a : E = 0 := by
    have := h.napetost
    exact (mul_eq_zero.1 (by linarith : z * F * E = 0)).resolve_left c.ne'
  have b : E0 = R * T / (z * F) * Real.log K := by
    have := h.sestava; rw [h.standardna] at this; field_simp; linarith
  refine ⟨a, b, ?_⟩
  rw [b, mul_eq_zero, or_iff_right (by positivity)]
  exact ⟨fun e => Real.eq_one_of_pos_of_log_eq_zero hK e, fun e => by rw [e, Real.log_one]⟩
example := naloga_2_odgovor (z := 1) (F := 1) (R := 1) (T := 1) (K := Real.exp 1) (G0 := -1) (E := 0) (E0 := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos 1) ⟨by simp, by norm_num, by norm_num⟩

/-! ## Naloga 3 -/

/-- pomozno -/
theorem log05 : -1.3108 < logb 10 0.050 ∧ logb 10 0.050 < -1.3009 := by
  have a := log_meji (A := 0.050) (q := 103) (a := 134) (b := 135) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) a.1, a.2.trans (by norm_num)⟩
/-- pomozno -/
theorem log056 : logb 10 (5.0 * 10⁻¹ ^ 6) = logb 10 0.050 - 4 := by
  have t : logb 10 ((10 : ℝ) ^ 4) = 4 := by rw [logb_pow, logb_self_eq_one (by norm_num)]; norm_num
  rw [show (5.0 * 10⁻¹ ^ 6 : ℝ) = 0.050 / 10 ^ 4 by norm_num, logb_div (by norm_num) (by norm_num), t]

/-- Potencial bakra na začetku.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-baker
besedilo: »a) Katoda na začetku: $E(\mathrm{Cu}) = 0{,}34 + \dfrac{0{,}0592}{2}\log 0{,}050 = 0{,}301\,\mathrm{V}$.« -/
theorem naloga_3_baker : kov 0.34 2 0.050 = 0.34 + 0.0592 / 2 * logb 10 0.050 ∧ |kov 0.34 2 0.050 - 0.301| < 0.0005 := by
  have := log05; refine ⟨kov_eq _ _ _, ?_⟩
  rw [kov_eq, abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Potencial kisikove elektrode: z = 4, Q = 1/[H⁺]⁴, pH = −log[H⁺].
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-kisik
besedilo: »Anoda: za $\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightleftharpoons 2\,H_2O}$ je $z = 4$ in $Q_\mathrm{r} = 1/[\mathrm{H^+}]^4$, zato je $E = 1{,}23 - 0{,}0592 \cdot \mathrm{pH} = 1{,}171\,\mathrm{V}$.« -/
theorem naloga_3_kisik (h : ℝ) : n25 1.23 4 (1 / h ^ 4) = 1.23 - 0.0592 * (-logb 10 h) ∧ (-logb 10 h = 1.00 → |n25 1.23 4 (1 / h ^ 4) - 1.171| < 0.0005) := by
  have e : n25 1.23 4 (1 / h ^ 4) = 1.23 - 0.0592 * (-logb 10 h) := by unfold n25; rw [one_div, logb_inv, logb_pow]; push_cast; ring
  exact ⟨e, fun k => by rw [e, k]; norm_num [abs_lt]⟩
/-- pomozno -/
theorem ph1 : -logb 10 (0.1 : ℝ) = 1.00 := by rw [show (0.1 : ℝ) = 10⁻¹ by norm_num, logb_inv, logb_self_eq_one (by norm_num)]; norm_num
example := (naloga_3_kisik 0.1).2 ph1

/-- Najmanjša napetost iz zaokroženih in natančnih potencialov; prenapetosti in upornost jo povečajo.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-napetost
besedilo: »Najmanjša napetost: $1{,}171 - 0{,}301 = 0{,}87\,\mathrm{V}$. Dejanska je večja zaradi prenapetosti in upornosti.« -/
theorem naloga_3_napetost : 1.171 - 0.301 = (0.87 : ℝ) ∧ |1.23 - 0.0592 * 1.00 - kov 0.34 2 0.050 - 0.87| < 0.005 ∧ ∀ E ηa ηk IR : ℝ, 0 < ηa → 0 ≤ ηk → 0 ≤ IR → E < E + ηa + ηk + IR := by
  have := log05; refine ⟨by norm_num, ?_, fun _ _ _ _ a b c => by linarith⟩
  rw [kov_eq, abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith
example := naloga_3_napetost.2.2 0.87 0.3 0.1 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Potencial bakra po izločitvi 99,99 %.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-ostanek
besedilo: »b) Ostane $0{,}050 \cdot 10^{-4} = 5{,}0 \cdot 10^{-6}\,\mathrm{mol/L}$: $E(\mathrm{Cu}) = 0{,}34 + \dfrac{0{,}0592}{2}\log(5{,}0 \cdot 10^{-6}) = 0{,}183\,\mathrm{V}$.« -/
theorem naloga_3_ostanek : 0.050 * (1 - 99.99 / 100) = (0.050 * 10⁻¹ ^ 4 : ℝ) ∧ 0.050 * 10⁻¹ ^ 4 = (5.0 * 10⁻¹ ^ 6 : ℝ) ∧ |kov 0.34 2 (5.0 * 10⁻¹ ^ 6) - 0.183| < 0.0005 := by
  have := log05; refine ⟨by norm_num, by norm_num, ?_⟩
  rw [kov_eq, log056, abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Potencial niklja; katoda je za več kot 0,48 V višje. Kovina se izloča, ko je potencial katode pod ravnotežnim: med obema vrednostma se izloča samo baker.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-nikelj
besedilo: »Nikelj: $E(\mathrm{Ni}) = -0{,}26 + \dfrac{0{,}0592}{2}\log 0{,}050 = -0{,}299\,\mathrm{V}$. Katoda pri $0{,}18\,\mathrm{V}$ je skoraj $0{,}5\,\mathrm{V}$ višje, zato se nikelj ne izloča. Ločitev je mogoča, če potencial katode nadzorujemo med tema vrednostma.« -/
theorem naloga_3_nikelj : |kov (-0.26) 2 0.050 - (-0.299)| < 0.0005 ∧ 0.48 < kov 0.34 2 (5.0 * 10⁻¹ ^ 6) - kov (-0.26) 2 0.050 ∧ kov 0.34 2 (5.0 * 10⁻¹ ^ 6) - kov (-0.26) 2 0.050 < 0.5 ∧
    ∃ φ, φ < kov 0.34 2 (5.0 * 10⁻¹ ^ 6) ∧ kov (-0.26) 2 0.050 < φ := by
  have := log05
  refine ⟨?_, ?_, ?_, 0, ?_, ?_⟩ <;> simp only [kov_eq, log056, abs_lt] <;> try constructor
  all_goals norm_num at this ⊢; linarith

/-- Potencial vodika: 2 H⁺ + 2 e⁻ → H₂ pri 1 bar, Q = 1/[H⁺]²; pri pH 1 je nad potencialom niklja, z višjim pH pada.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-vodik
besedilo: »c) Vodik: $E(\mathrm{H^+/H_2}) = -0{,}0592 \cdot 1{,}00 = -0{,}059\,\mathrm{V}$. To je višje od $-0{,}299\,\mathrm{V}$, zato je pri potencialu za nikelj razvijanje vodika že termodinamsko mogoče. V kolikšni meri res poteka, določa prenapetost; z višjim pH se potencial vodika zniža.« -/
theorem naloga_3_vodik : (∀ h : ℝ, 0 < h → n25 0 2 (1 / h ^ 2) = -0.0592 * (-logb 10 h)) ∧ |-0.0592 * 1.00 - (-0.059 : ℝ)| < 0.0005 ∧ kov (-0.26) 2 0.050 < -0.0592 * 1.00 ∧ ∀ a b : ℝ, a < b → -0.0592 * b < -0.0592 * a := by
  have := log05
  refine ⟨fun h _ => by unfold n25; rw [one_div, logb_inv, logb_pow]; push_cast; ring, by norm_num [abs_lt], ?_, fun a b k => by linarith⟩
  rw [kov_eq]; norm_num at this ⊢; linarith
example := naloga_3_vodik.1 0.1 (by norm_num)

/-- Množina bakra; razlika do 99,99 % je 0,001 mol.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-mnozina
besedilo: »d) $n(\mathrm{Cu}) = 200 \cdot 0{,}050 = 10{,}0\,\mathrm{mol}$ (razlika do $99{,}99\,\%$ je zanemarljiva).« -/
theorem naloga_3_mnozina : 200 * 0.050 = (10.0 : ℝ) ∧ |200 * 0.050 - 200 * 0.050 * (99.99 / 100) - (0.001 : ℝ)| < 0.0001 := by norm_num [abs_lt]

/-- Čas izločanja iz Faradayevega zakona.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-cas
besedilo: »$t = \dfrac{2 \cdot 96\,485 \cdot 10{,}0}{0{,}90 \cdot 200} = 10\,721\,\mathrm{s}$, kar je približno $2{,}98\,\mathrm{h}$.« -/
theorem naloga_3_cas {t q ne m : ℝ} (h : Faraday 200 t 96485 2 0.90 63.55 q ne 10.0 m) : t = 2 * 96485 * 10.0 / (0.90 * 200) ∧ |t - 10721| < 0.5 ∧ |t / 3600 - 2.98| < 0.005 := by
  have a := (far (by norm_num) h).1
  have e : t = 2 * 96485 * 10.0 / (0.90 * 200) := by norm_num at a ⊢; linarith
  refine ⟨e, ?_, ?_⟩ <;> rw [e] <;> norm_num [abs_lt]
example := naloga_3_cas (t := 1929700 / 180) (q := 200 * (1929700 / 180)) (ne := 200 * (1929700 / 180) / 96485) (m := 635.5) ⟨rfl, rfl, by norm_num, by norm_num⟩

/-- Zbrani izidi: napetost, vrstni red izločanja, vodik in čas.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#naloga-3-odgovor
besedilo: »potrebujemo vsaj $0{,}87\,\mathrm{V}$; baker se skoraj ves izloči pred nikljem; pri $\mathrm{pH} = 1$ nikelj spremlja možnost razvijanja vodika; izločanje bakra traja okoli $3$ ure« -/
theorem naloga_3_odgovor : |1.23 - 0.0592 * 1.00 - kov 0.34 2 0.050 - 0.87| < 0.005 ∧ kov (-0.26) 2 0.050 < kov 0.34 2 (5.0 * 10⁻¹ ^ 6) ∧ kov (-0.26) 2 0.050 < -0.0592 * 1.00 ∧ |2 * 96485 * 10.0 / (0.90 * 200) / 3600 - (3 : ℝ)| < 0.03 :=
  ⟨naloga_3_napetost.2.1, by linarith [naloga_3_nikelj.2.1], naloga_3_vodik.2.2.1, by norm_num [abs_lt]⟩

/-! ## Uporaba in Preveri se -/

/-- Napetost in naboj baterije: pri k-krat večjih količinah z istimi koncentracijami je napetost enaka, naboj in energija pa k-krat večja.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#velika-baterija
besedilo: »Energija je višina krat količina vode, tako kot je $W = Uq$. Večje jezero ne pomeni večje višine, zato velika baterija iste vrste nima večje napetosti.« -/
theorem velika_baterija (E0 n₁ n₂ V k q : ℝ) (hk : 0 < k) : kov E0 2 (k * n₂ / (k * V)) - kov E0 2 (k * n₁ / (k * V)) = kov E0 2 (n₂ / V) - kov E0 2 (n₁ / V) ∧ ∀ U, U * (k * q) = k * (U * q) := by
  rw [mul_div_mul_left _ _ hk.ne', mul_div_mul_left _ _ hk.ne']; exact ⟨rfl, fun U => by ring⟩
example := velika_baterija 0.34 1 2 1 3 100 (by norm_num)

/-- Desetinka volta pri naboju za kilogram vodika.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#desetinka-volta
besedilo: »vsaka desetinka volta pomeni okoli $2{,}7\,\mathrm{kWh}$ več za kilogram vodika« -/
theorem desetinka_volta : |0.1 * (2 * 96485 * (1000 / 2.016)) / (3.6 * 10 ^ 6) - (2.7 : ℝ)| < 0.05 := by norm_num [abs_lt]

/-- Enačba je urejena (Na, Cl, H, O); naboj za kilogram klora in energija pri 3 V.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#klor
besedilo: »**Kemijsko inženirstvo.** Kloralkalna elektroliza $\mathrm{2\,NaCl + 2\,H_2O \to Cl_2 + H_2 + 2\,NaOH}$ potrebuje za kilogram klora $2F \cdot 1000/70{,}90 = 2{,}72 \cdot 10^6\,\mathrm{C}$. Pri približno $3\,\mathrm{V}$ je to okoli $2{,}3\,\mathrm{kWh}$.« -/
theorem klor : (2 * ![1, 1, 0, 0] + 2 * ![0, 0, 2, 1] : Fin 4 → ℤ) = ![0, 2, 0, 0] + ![0, 0, 2, 0] + 2 * ![1, 0, 1, 1] ∧ |2 * 96485 * 1000 / 70.90 - (2.72 * 10 ^ 6 : ℝ)| < 0.005 * 10 ^ 6 ∧
    |3 * (2 * 96485 * 1000 / 70.90) / (3.6 * 10 ^ 6) - (2.3 : ℝ)| < 0.05 := by
  refine ⟨by decide, by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Naboj za 1 nmol glukoze (dva elektrona) in masa litija za 1 Ah (z = 1).
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#biomedicina
besedilo: »**Laboratorijska biomedicina in farmacija.** V merilniku glukoze encim iz molekule glukoze prenese dva elektrona na elektrodo, iz naboja ali toka pa naprava določi koncentracijo: $1\,\mathrm{nmol}$ glukoze ustreza $2 \cdot 10^{-9} \cdot 96\,485 = 1{,}93 \cdot 10^{-4}\,\mathrm{C}$. Srčne spodbujevalnike pogosto napaja litijeva baterija; za zmogljivost $1\,\mathrm{Ah}$ po Faradayevem zakonu zadošča $3600 \cdot 6{,}94/96\,485 = 0{,}26\,\mathrm{g}$ litija.« -/
theorem biomedicina : |2 * 10⁻¹ ^ 9 * 96485 - (1.93 * 10⁻¹ ^ 4 : ℝ)| < 0.005 * 10⁻¹ ^ 4 ∧ |3600 * 6.94 / 96485 - (0.26 : ℝ)| < 0.005 := by norm_num [abs_lt]

/-- Naboj in atomi na obeh straneh; elektroni so na desni, torej gre za oksidacijo.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-kisik
besedilo: »$\mathrm{2\,H_2O \to O_2 + 4\,H^+ + 4\,e^-}$ je oksidacija, torej anoda. Elektroni odtekajo proti pozitivnemu polu vira.« -/
theorem kviz_kisik : (2 * (0 : ℤ) = 0 + 4 * 1 + 4 * (-1)) ∧ (2 * 2 : ℤ) = 4 ∧ (2 * 1 : ℤ) = 2 := by norm_num

/-- Potenciali po vrsti Zn, Fe, Ni, Cu, Ag strogo naraščajo; reducent z nižjim potencialom da proti višjemu pozitivno napetost.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-vrsta
besedilo: »Nižji redukcijski potencial pomeni, da kovina laže odda elektrone: $-0{,}76$; $-0{,}44$; $-0{,}26$; $+0{,}34$; $+0{,}80\,\mathrm{V}$.« -/
theorem kviz_vrsta : StrictMono (![-0.76, -0.44, -0.26, 0.34, 0.80] : Fin 5 → ℚ) ∧ ∀ Ek Ea : ℝ, Ea < Ek → 0 < Ek - Ea := by
  refine ⟨Fin.strictMono_iff_lt_succ.2 fun i => by fin_cases i <;> simp <;> norm_num, fun _ _ h => sub_pos.2 h⟩
example := kviz_vrsta.2 0.34 (-0.76) (by norm_num)

/-- Napetost je odvisna od koncentracij: pri 0,010 in 0,10 mol/L je 0,0296 V, čeprav je E° = 0.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-enaka
besedilo: »$E^\circ$ res ostane nič, dejanska napetost pa je $E = \frac{0{,}0592}{2}\log(c_2/c_1)$ in je odvisna od koncentracij.« -/
theorem kviz_enaka (E0 : ℝ) : E0 - E0 = 0 ∧ kov E0 2 0.10 - kov E0 2 0.010 = 0.0592 / 2 * logb 10 (0.10 / 0.010) ∧ kov E0 2 0.10 - kov E0 2 0.010 = 0.0296 := by
  have e := koncen E0 2 (c₁ := 0.010) (c₂ := 0.10) (by norm_num) (by norm_num)
  refine ⟨by ring, e, ?_⟩
  rw [e, show (0.10 / 0.010 : ℝ) = 10 by norm_num, logb_self_eq_one (by norm_num)]; norm_num

/-- Manjša koncentracija prostih ionov na levi poveča napetost.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-kompleks
besedilo: »Prostih ionov $\mathrm{Cu^{2+}}$ je levo manj, $c_2/c_1$ naraste in z njim $E$. Baker na levi se še laže raztaplja.« -/
theorem kviz_kompleks (E0 c₁ c₁' c₂ : ℝ) (h : 0 < c₁') (h1 : c₁' < c₁) (h2 : 0 < c₂) : c₂ / c₁ < c₂ / c₁' ∧ kov E0 2 c₂ - kov E0 2 c₁ < kov E0 2 c₂ - kov E0 2 c₁' := by
  refine ⟨by gcongr, ?_⟩
  have := (konc_poz E0 2 (by norm_num) h (h.trans h1)).2 h1; linarith
example := kviz_kompleks 0.34 0.01 0.001 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Naklon pri z = 2 je dvakrat bolj strm.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-naklon-2
besedilo: »Naklon je $-0{,}0148\,\mathrm{V}$; pri $z = 2$ bi bil dvakrat bolj strm, $-0{,}0296\,\mathrm{V}$.« -/
theorem kviz_naklon_2 : -0.0592 / 2 = (-0.0296 : ℝ) ∧ (-0.0296 : ℝ) = 2 * (-0.0148) := by norm_num

/-- Padec na dekado pri z = 1 in na grafu.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-naklon-1
besedilo: »Pri $z = 1$ bi napetost na dekado padla za $0{,}0592\,\mathrm{V}$. Izračunaj, za koliko pade tu.« -/
theorem kviz_naklon_1 (E0 Q : ℝ) (hQ : 0 < Q) : n25 E0 1 Q - n25 E0 1 (10 * Q) = 0.0592 ∧ (0.60 - 0.304) / 20 = (0.0148 : ℝ) := by
  rw [(povzetek_nernst E0 1 Q hQ).2.2]; constructor <;> norm_num
example := kviz_naklon_1 0.6 1 (by norm_num)

/-- Premica skozi (0; 0,60) in (20; 0,304) da natanko z = 4.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-naklon
besedilo: »Naklon je $(0{,}304 - 0{,}60)/20 = -0{,}0148\,\mathrm{V}$. Ker je enak $-0{,}0592\,\mathrm{V}/z$, je $z = 0{,}0592/0{,}0148 = 4$.« -/
theorem kviz_naklon (E0 z : ℝ) (hz : 0 < z) (h0 : E0 - 0.0592 / z * 0 = 0.60) (h1 : E0 - 0.0592 / z * 20 = 0.304) : (0.304 - 0.60) / 20 = (-0.0148 : ℝ) ∧ -0.0592 / z = -0.0148 ∧ z = 4 := by
  have a : 0.0592 / z = 0.0148 := by linarith
  refine ⟨by norm_num, by rw [neg_div, a], ?_⟩
  rw [div_eq_iff hz.ne'] at a; norm_num at a; linarith
example := kviz_naklon 0.60 4 (by norm_num) (by norm_num) (by norm_num)

/-- Masa brez deljenja z z = 2.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-878
besedilo: »Pozabil si deliti z $z = 2$: vsak atom cinka odda dva elektrona.« -/
theorem kviz_878 : |0.50 * 30 * 86400 / 96485 * 65.38 - (878 : ℝ)| < 0.5 ∧ |0.50 * 30 * 86400 / 96485 / 2 * 65.38 - (439 : ℝ)| < 0.5 := by norm_num [abs_lt]

/-- Masa, če dan šteje le eno uro.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-183
besedilo: »Dneve si pretvoril v sekunde, kot da bi imeli po eno uro. Dan ima $24 \cdot 3600\,\mathrm{s}$.« -/
theorem kviz_183 : |0.50 * 30 * 3600 / 96485 / 2 * 65.38 - (18.3 : ℝ)| < 0.05 ∧ 24 * 3600 = (86400 : ℝ) := by norm_num [abs_lt]

/-- Pravi izid po korakih.
trditev: UNI-ULFKKT-SPLKEM/elektrokemija#kviz-cink
besedilo: »$q = 0{,}50 \cdot 30 \cdot 86\,400 = 1{,}296 \cdot 10^6\,\mathrm{C}$, $n(\mathrm{e^-}) = 13{,}43\,\mathrm{mol}$, $n(\mathrm{Zn}) = 6{,}716\,\mathrm{mol}$, $m = 439\,\mathrm{g}$.« -/
theorem kviz_cink {q ne n m : ℝ} (h : Faraday 0.50 (30 * 86400) 96485 2 1 65.38 q ne n m) : q = 1.296 * 10 ^ 6 ∧ |ne - 13.43| < 0.005 ∧ |n - 6.716| < 0.0005 ∧ |m - 439| < 0.5 := by
  have a := h.naboj; have f := far (by norm_num) h
  refine ⟨by rw [a]; norm_num, ?_, ?_, ?_⟩
  · rw [h.elektroni, a]; norm_num [abs_lt]
  · rw [f.1]; norm_num [abs_lt]
  · rw [f.2]; norm_num [abs_lt]
example := kviz_cink (q := 1296000) (ne := 1296000 / 96485) (n := 648000 / 96485) (m := 648000 / 96485 * 65.38) ⟨by norm_num, rfl, by norm_num, rfl⟩

end Evklid.Lekcije.UNI_ULFKKT_SPLKEM.Elektrokemija
