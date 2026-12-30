/-
vir: content/lessons/UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh.md
sha256: ef8eb4551d497bf87f8a6c85468a9bfb2cec32752bb1a011d8712a7eea960f18
Model: količine so realna števila v osnovnih enotah SI. Naravni zakoni so predpostavke: ravnovesje tlačne sile na presek in strižne sile na plašč v polno razvitem toku (`Razvit`), Hagen-Poiseuillov zakon za
laminarni tok (`HP`, izpeljan v lekciji o viskoznosti), kontinuiteta, izrek o gibalni količini za nenadno razširitev (`Razsiritev`) in ohranitev mehanske energije na kilogram z izgubo, črpalko in turbino
(`Energija`). Darcyjev koeficient `fD` je definiran s strižno napetostjo; Darcy-Weisbachova enačba, f = 64/Re, Borda-Carnotova izguba in posplošena Bernoullijeva enačba z višinami so izpeljani.
Colebrookova enačba in Swamee-Jainov približek (`sj`) sta izkustveni formuli, uporabljeni kot definiciji. Primeri računajo z nezaokroženimi vmesnimi vrednostmi iz podatkov; kjer lekcija zapiše račun z
zaokroženimi vrednostmi, ga izrek navede posebej. »≈« je meja pol enote zadnjega zapisanega mesta (kjer piše »okoli«, »približno« ali »skoraj«, meja v izreku).
Ni v Leanu: da resnični tokovi izpolnjujejo Colebrookovo, Swamee-Jainovo in Blasiusovo formulo in v katerem območju, natančnost Swamee-Jainovega približka glede na Colebrooka, vrednosti K in hrapavosti v tabelah,
meji 2100 in 4000, konvergenca ponavljanja v Nalogi 1, turbulentni α, vstopna dolžina, stisljivi plini, gospodarni premer, izmerjena tabela na začetku, risbe, interaktivna skica, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 2000

namespace Evklid.Lekcije.UNI_ULFKKT_KI1.TlacneIzgubeVCeveh

open Real Set

/-! ## Orodje -/

/-- Funkcija z odvodom 0 je stalna.
pomozno -/
theorem stalna {f : ℝ → ℝ} (h : ∀ t, HasDerivAt f 0 t) (t u : ℝ) : f t = f u :=
  is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => (h s).deriv) t u

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- Meji za c/π.
pomozno -/
theorem cpi {c : ℝ} (hc : 0 < c) : c / 3.141593 < c / π ∧ c / π < c / 3.141592 :=
  ⟨div_lt_div_of_pos_left hc pi_pos pi_meji.2, div_lt_div_of_pos_left hc (by norm_num) pi_meji.1⟩

/-- Meji zmnožka.
pomozno -/
theorem pr {a b c d x y : ℝ} (ha : 0 < a) (h1 : a < x) (h2 : x < b) (hc : 0 < c) (h3 : c < y) (h4 : y < d) : a * c < x * y ∧ x * y < b * d :=
  ⟨mul_lt_mul'' h1 h3 ha.le hc.le, mul_lt_mul'' h2 h4 (ha.trans h1).le (hc.trans h3).le⟩

/-- pomozno -/
theorem kv {a b x : ℝ} (ha : 0 < a) (h1 : a < x) (h2 : x < b) : a ^ 2 < x ^ 2 ∧ x ^ 2 < b ^ 2 := ⟨by gcongr, by have := ha.trans h1; gcongr⟩

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem p09 {R : ℝ} (hR : 0 < R) : (R ^ (0.9 : ℝ)) ^ 10 = R ^ 9 := by
  rw [← rpow_natCast, ← rpow_mul hR.le, ← rpow_natCast]; norm_num
/-- pomozno -/
theorem p09_ge {P R : ℝ} (hR : 0 < R) (h : P ^ 10 ≤ R ^ 9) : P ≤ R ^ (0.9 : ℝ) := by
  by_contra c
  have := pow_lt_pow_left₀ (not_le.1 c) (rpow_nonneg hR.le _) (show 10 ≠ 0 by norm_num)
  rw [p09 hR] at this; linarith
/-- pomozno -/
theorem p09_le {P R : ℝ} (hP : 0 ≤ P) (hR : 0 < R) (h : R ^ 9 ≤ P ^ 10) : R ^ (0.9 : ℝ) ≤ P := by
  by_contra c
  have := pow_lt_pow_left₀ (not_le.1 c) hP (show 10 ≠ 0 by norm_num)
  rw [p09 hR] at this; linarith

/-- Desetiški logaritem med −b/q in −a/q iz celih potenc.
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

/-- pomozno -/
theorem f_meji {l s t : ℝ} (hs : 0 < s) (h1 : -t < l) (h2 : l < -s) : 0.25 / t ^ 2 < 0.25 / l ^ 2 ∧ 0.25 / l ^ 2 < 0.25 / s ^ 2 := by
  have a : s ^ 2 < l ^ 2 := by nlinarith
  have b : l ^ 2 < t ^ 2 := by nlinarith
  exact ⟨div_lt_div_of_pos_left (by norm_num) ((pow_pos hs 2).trans a) b, div_lt_div_of_pos_left (by norm_num) (pow_pos hs 2) a⟩

/-- Izguba tlaka zaradi trenja po Darcy-Weisbachu. -/
noncomputable def dw (f L D ρ v : ℝ) : ℝ := f * (L / D) * (ρ * v ^ 2 / 2)
/-- Darcyjev koeficient trenja iz strižne napetosti na steni. -/
noncomputable def fD (ρ v τ : ℝ) : ℝ := 8 * τ / (ρ * v ^ 2)
/-- Reynoldsovo število. -/
noncomputable def Re (ρ v D μ : ℝ) : ℝ := ρ * v * D / μ
/-- Hagen-Poiseuillov zakon s povprečno hitrostjo v. -/
def HP (μ L v D p : ℝ) : Prop := p = 32 * μ * L * v / D ^ 2
/-- Povprečna hitrost pri pretoku Q v okrogli cevi s premerom D. -/
noncomputable def hitr (Q D : ℝ) : ℝ := 4 * Q / (π * D ^ 2)
/-- Koeficient trenja po Swamee-Jainu; r je relativna hrapavost. -/
noncomputable def sj (r R : ℝ) : ℝ := 0.25 / logb 10 (r / 3.7 + 5.74 / R ^ (0.9 : ℝ)) ^ 2

/-- Polno razvit stacionaren tok v ravni okrogli cevi: tlačna sila na presek uravnoteži strižno silo na plašč. -/
structure Razvit (ρ v D L τ p : ℝ) : Prop where
  gostota : 0 < ρ
  hitrost : 0 < v
  premer : 0 < D
  dolzina : 0 < L
  ravnovesje : p * (π * D ^ 2 / 4) = τ * (π * D * L)

/-- pomozno -/
theorem darcy {ρ v D L τ p : ℝ} (h : Razvit ρ v D L τ p) : p = 4 * τ * L / D ∧ τ = fD ρ v τ * ρ * v ^ 2 / 8 ∧ p = dw (fD ρ v τ) L D ρ v := by
  have := h.premer.ne'; have := h.gostota.ne'; have := h.hitrost.ne'; have hp := pi_pos.ne'
  have a : p = 4 * τ * L / D := by have := h.ravnovesje; field_simp at this ⊢; linarith
  exact ⟨a, by unfold fD; field_simp, by rw [a]; unfold dw fD; field_simp; ring⟩

/-- pomozno -/
theorem lam {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : fD ρ v τ = 64 / Re ρ v D μ := by
  have h1 := h.premer.ne'; have h2 := h.gostota.ne'; have h3 := h.hitrost.ne'; have h4 := h.dolzina.ne'; have h5 := hm.ne'
  have a := (darcy h).2.2
  rw [HP] at l; rw [l] at a
  unfold dw at a; unfold Re
  field_simp at a ⊢; linarith

/-- Zgled: laminaren tok z Re = 500.
pomozno -/
theorem razvit_zgled : Razvit 1000 1 2 10 16 320 ∧ HP 4 10 1 2 320 := ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring⟩, by norm_num [HP]⟩

/-- Meji Swamee-Jainovega koeficienta za Re med R₁ in R₂.
pomozno -/
theorem sj_meji {r R R₁ R₂ P₁ P₂ : ℝ} {q a b : ℕ} (hr : 0 ≤ r) (h0 : 0 < R₁) (h1 : R₁ ≤ R) (h2 : R ≤ R₂) (hP : 0 < P₁) (e1 : P₁ ^ 10 ≤ R₁ ^ 9) (e2 : R₂ ^ 9 ≤ P₂ ^ 10) (hP2 : 0 < P₂) (hq : 0 < q) (ha : 0 < a)
    (k1 : (r / 3.7 + 5.74 / P₁) ^ q * 10 ^ a < 1) (k2 : 1 < (r / 3.7 + 5.74 / P₂) ^ q * 10 ^ b) : 0.25 / (b / q : ℝ) ^ 2 < sj r R ∧ sj r R < 0.25 / (a / q : ℝ) ^ 2 := by
  have hR := h0.trans_le h1
  have x := p09_ge hR (e1.trans (pow_le_pow_left₀ h0.le h1 9))
  have y := p09_le hP2.le hR ((pow_le_pow_left₀ hR.le h2 9).trans e2)
  have p := rpow_pos_of_pos hR (0.9 : ℝ)
  have u : r / 3.7 + 5.74 / R ^ (0.9 : ℝ) ≤ r / 3.7 + 5.74 / P₁ := by gcongr
  have w : r / 3.7 + 5.74 / P₂ ≤ r / 3.7 + 5.74 / R ^ (0.9 : ℝ) := by gcongr
  have A : 0 < r / 3.7 + 5.74 / R ^ (0.9 : ℝ) := by positivity
  have := log_meji (q := q) (a := a) (b := b) A hq (lt_of_le_of_lt (by gcongr) k1) (k2.trans_le (by gcongr))
  exact f_meji (by positivity) this.1 this.2

/-! ## Uvod in Darcy-Weisbachova enačba -/

/-- Bernoullijeva enačba brez trenja v vodoravni cevi s stalnim presekom (enaka hitrost in višina): tlak je povsod enak.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#brez-trenja
besedilo: »Po njej bi bil v vodoravni cevi s stalnim presekom tlak povsod enak« -/
theorem brez_trenja (ρ g v z p₁ p₂ : ℝ) (h : p₁ + ρ * v ^ 2 / 2 + ρ * g * z = p₂ + ρ * v ^ 2 / 2 + ρ * g * z) : p₁ = p₂ := by linarith
example := brez_trenja 1000 9.81 2 0 5 5 rfl

/-- Pri istem koeficientu trenja, hitrosti in premeru je izguba sorazmerna z dolžino; vsak meter vzame enako.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#dvojna-dolzina
besedilo: »izguba je **natanko dvakratna**. Vsak meter cevi vzame enako.« -/
theorem dvojna_dolzina (f L D ρ v : ℝ) : dw f (2 * L) D ρ v = 2 * dw f L D ρ v ∧ dw f L D ρ v = L * dw f 1 D ρ v := by unfold dw; constructor <;> ring

/-- Razmerje izgub vrstic C in A tabele.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#dvojna-hitrost
besedilo: »izguba je $3{,}7$-kratna, torej **skoraj** $2^2 = 4$.« -/
theorem dvojna_hitrost : |8.92 / 2.41 - (3.7 : ℝ)| < 0.05 ∧ (8.92 / 2.41 : ℝ) < 2 ^ 2 ∧ (2 ^ 2 : ℝ) = 4 := by norm_num [abs_lt]

/-- Razmerje izgub vrstic A in D tabele.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#dvojni-premer-tabela
besedilo: »izguba je $2{,}4$-krat manjša, torej **malo več** kot dvakrat.« -/
theorem dvojni_premer_tabela : |2.41 / 1.02 - (2.4 : ℝ)| < 0.05 ∧ (2 : ℝ) < 2.41 / 1.02 := by norm_num [abs_lt]

/-- Koeficient je natanko tisti f, pri katerem je napetost na steni f/4 dinamičnega tlaka ρv²/2.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#koeficient
besedilo: »$$f = \frac{8\tau_\mathrm{s}}{\rho v^2}$$« -/
theorem koeficient (ρ v τ f : ℝ) (hρ : 0 < ρ) (hv : 0 < v) : f = 8 * τ / (ρ * v ^ 2) ↔ τ = f / 4 * (ρ * v ^ 2 / 2) := by
  rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := koeficient 1000 1 16 0.128 (by norm_num) (by norm_num)

/-- Izrek (Darcy-Weisbach), iz ravnovesja sil in definicije koeficienta; režim toka ne nastopa.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#darcy-weisbach
besedilo: »$$\Delta p_\mathrm{tr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2}$$« -/
theorem darcy_weisbach {ρ v D L τ p : ℝ} (h : Razvit ρ v D L τ p) : p = fD ρ v τ * (L / D) * (ρ * v ^ 2 / 2) := (darcy h).2.2
example := darcy_weisbach razvit_zgled.1

/-- Ravnovesje sil: valj z osnovo πD²/4 in plaščem πDL; brez pospeška je vsota sil nič.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#ravnovesje-sil
besedilo: »$$\Delta p_\mathrm{tr}\,\frac{\pi D^2}{4} = \tau_\mathrm{s}\,\pi D L$$« -/
theorem ravnovesje_sil (p₁ p₂ τ D L F : ℝ) (h : F = p₁ * (π * (D / 2) ^ 2) - p₂ * (π * (D / 2) ^ 2) - τ * (2 * π * (D / 2) * L)) : F = 0 ↔ (p₁ - p₂) * (π * D ^ 2 / 4) = τ * (π * D * L) := by
  rw [h]; constructor <;> intro k <;> linarith
example := ravnovesje_sil 330 10 16 2 10 0 (by ring)

/-- Oba koraka izpeljave.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#darcy-izpeljava
besedilo: »Od tod je $\Delta p_\mathrm{tr} = \dfrac{4\tau_\mathrm{s}L}{D}$. Iz definicije vstavimo $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ in dobimo izrek« -/
theorem darcy_izpeljava {ρ v D L τ p : ℝ} (h : Razvit ρ v D L τ p) : p = 4 * τ * L / D ∧ τ = fD ρ v τ * ρ * v ^ 2 / 8 ∧ p = dw (fD ρ v τ) L D ρ v := darcy h
example := darcy_izpeljava razvit_zgled.1

/-- Izguba višine.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#izguba-visine
besedilo: »$$h_\mathrm{tr} = \frac{\Delta p_\mathrm{tr}}{\rho g} = f\,\frac{L}{D}\,\frac{v^2}{2g}$$« -/
theorem izguba_visine {ρ v D L τ p g : ℝ} (h : Razvit ρ v D L τ p) (hg : 0 < g) : p / (ρ * g) = fD ρ v τ * (L / D) * (v ^ 2 / (2 * g)) := by
  rw [(darcy h).2.2]; have := h.gostota.ne'; unfold dw; field_simp
example := izguba_visine (g := 9.81) razvit_zgled.1 (by norm_num)

/-! ## Laminarni tok -/

/-- Dva laminarna toka z enakim Reynoldsovim številom imata enak koeficient, ne glede na tekočino, cev in hitrost.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarni-izrek
besedilo: »je $f$ odvisen samo od Reynoldsovega števila« -/
theorem laminarni_izrek {ρ v D L τ p μ ρ' v' D' L' τ' p' μ' : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) (h' : Razvit ρ' v' D' L' τ' p') (hm' : 0 < μ') (l' : HP μ' L' v' D' p')
    (e : Re ρ v D μ = Re ρ' v' D' μ') : fD ρ v τ = fD ρ' v' τ' := by rw [lam h hm l, lam h' hm' l', e]
example := laminarni_izrek (ρ := 1000) (v := 1) (D := 2) (L := 10) (τ := 16) (p := 320) (μ := 4) (ρ' := 500) (v' := 2) (D' := 2) (L' := 5) (τ' := 32) (p' := 320) (μ' := 4) razvit_zgled.1 (by norm_num) razvit_zgled.2
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring⟩ (by norm_num) (by norm_num [HP]) (by norm_num [Re])

/-- Hagen-Poiseuillov zakon in definicija koeficienta dasta f = 64/Re.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarni
besedilo: »$$f = \frac{64}{\mathrm{Re}}$$« -/
theorem laminarni {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : fD ρ v τ = 64 / Re ρ v D μ := lam h hm l
example := laminarni razvit_zgled.1 (by norm_num) razvit_zgled.2

/-- Izenačitev Hagen-Poiseuillovega zakona z Darcy-Weisbachovo enačbo ima natanko eno rešitev za f.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarni-dokaz
besedilo: »$$f = \frac{32\mu L v}{D^2}\cdot\frac{D}{L}\cdot\frac{2}{\rho v^2} = \frac{64\mu}{\rho v D}$$« -/
theorem laminarni_dokaz (ρ v D L μ f : ℝ) (hρ : 0 < ρ) (hv : 0 < v) (hD : 0 < D) (hL : 0 < L) :
    (32 * μ * L * v / D ^ 2 = dw f L D ρ v ↔ f = 32 * μ * L * v / D ^ 2 * (D / L) * (2 / (ρ * v ^ 2))) ∧ 32 * μ * L * v / D ^ 2 * (D / L) * (2 / (ρ * v ^ 2)) = 64 * μ / (ρ * v * D) := by
  have e : 32 * μ * L * v / D ^ 2 * (D / L) * (2 / (ρ * v ^ 2)) = 64 * μ / (ρ * v * D) := by field_simp; ring
  refine ⟨?_, e⟩
  rw [e, dw, eq_div_iff (by positivity)]
  constructor
  · intro h; field_simp at h; linarith
  · intro h; field_simp; linarith
example := laminarni_dokaz 1000 1 2 10 4 0.128 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ulomek μ/(ρvD) je 1/Re; laminarna izguba je sorazmerna z v (k ne vsebuje hitrosti).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarna-sorazmernost
besedilo: »Ulomek $\dfrac{\mu}{\rho v D}$ je ravno $1/\mathrm{Re}$. Laminarna izguba je zato sorazmerna z $v$, ne z $v^2$: eno potenco hitrosti pokrajša $f$« -/
theorem laminarna_sorazmernost (ρ D L μ : ℝ) (hρ : 0 < ρ) (hD : 0 < D) (hm : 0 < μ) :
    (∀ v, μ / (ρ * v * D) = 1 / Re ρ v D μ) ∧ ∃ k, k = 32 * μ * L / D ^ 2 ∧ ∀ v, 0 < v → dw (64 / Re ρ v D μ) L D ρ v = k * v :=
  ⟨fun v => by rw [Re, one_div_div], _, rfl, fun v hv => by unfold dw Re; field_simp; ring⟩
example := laminarna_sorazmernost 1000 2 10 4 (by norm_num) (by norm_num) (by norm_num)

/-! ## Turbulentni tok -/

/-- Colebrookova enačba ima pri vsakem Re > 0 in relativni hrapavosti 0 ≤ r < 3,7 natanko eno pozitivno rešitev f, čeprav f nastopa na obeh straneh.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#colebrook
besedilo: »$$\frac{1}{\sqrt f} = -2\log_{10}\left(\frac{\varepsilon/D}{3{,}7} + \frac{2{,}51}{\mathrm{Re}\sqrt f}\right)$$« -/
theorem colebrook (r R : ℝ) (hr : 0 ≤ r) (hr1 : r < 3.7) (hR : 0 < R) : ∃! f : ℝ, 0 < f ∧ 1 / √f = -2 * logb 10 (r / 3.7 + 2.51 / (R * √f)) := by
  set a := r / 3.7 with ha
  have a0 : 0 ≤ a := by positivity
  have a1 : a < 1 := by rw [ha, div_lt_one (by norm_num)]; exact hr1
  set b := 2.51 / R with hb
  have b0 : 0 < b := by positivity
  have mono : StrictMonoOn (fun x : ℝ => x + 2 * logb 10 (a + b * x)) (Ioi 0) := fun x hx y hy l => by
    have hx : 0 < x := hx
    have := logb_lt_logb (b := 10) (by norm_num) (by positivity : 0 < a + b * x) (by nlinarith : a + b * x < a + b * y)
    simp only; linarith
  obtain ⟨x, hx, ex⟩ : ∃ x : ℝ, 0 < x ∧ x + 2 * logb 10 (a + b * x) = 0 := by
    set c := (a + 1) / 2 with hc
    have c0 : 0 < c := by positivity
    have lc : logb 10 c < 0 := logb_neg (by norm_num) c0 (by linarith)
    set x₁ := min ((1 - a) / (2 * b)) (-2 * logb 10 c) with h1
    have p1 : 0 < x₁ := lt_min (div_pos (by linarith) (by linarith)) (by linarith)
    have q1 : a + b * x₁ ≤ c := by
      have := mul_le_mul_of_nonneg_left (min_le_left ((1 - a) / (2 * b)) (-2 * logb 10 c)) b0.le
      have e : b * ((1 - a) / (2 * b)) = (1 - a) / 2 := by field_simp
      rw [e] at this; rw [hc]; linarith
    have low : x₁ + 2 * logb 10 (a + b * x₁) ≤ 0 := by
      have := logb_le_logb_of_le (b := 10) (by norm_num) (by positivity) q1
      have := min_le_right ((1 - a) / (2 * b)) (-2 * logb 10 c)
      linarith
    have hi : 0 ≤ 1 / b + 2 * logb 10 (a + b * (1 / b)) := by
      rw [mul_one_div_cancel b0.ne']
      have := logb_nonneg (b := 10) (by norm_num) (by linarith : (1 : ℝ) ≤ a + 1)
      have : 0 < 1 / b := by positivity
      linarith
    have le : x₁ ≤ 1 / b := (min_le_left _ _).trans (by rw [div_le_div_iff₀ (by positivity) b0]; nlinarith)
    have cont : ContinuousOn (fun x : ℝ => x + 2 * logb 10 (a + b * x)) (Icc x₁ (1 / b)) := by
      unfold logb
      refine continuousOn_id.add (continuousOn_const.mul ((ContinuousOn.log (by fun_prop) fun x hx => ?_).div_const _))
      have := p1.trans_le hx.1; positivity
    obtain ⟨x, hx, e⟩ := intermediate_value_Icc le cont ⟨low, hi⟩
    exact ⟨x, p1.trans_le hx.1, e⟩
  have key : ∀ f : ℝ, 0 < f → (1 / √f = -2 * logb 10 (a + 2.51 / (R * √f)) ↔ 1 / √f + 2 * logb 10 (a + b * (1 / √f)) = 0) := fun f hf => by
    have : 2.51 / (R * √f) = b * (1 / √f) := by rw [hb]; field_simp
    rw [this]; constructor <;> intro h <;> linarith
  have sx : √((1 / x) ^ 2) = 1 / x := sqrt_sq (by positivity)
  refine ⟨(1 / x) ^ 2, ⟨by positivity, (key _ (by positivity)).2 (by rw [sx, one_div_one_div]; exact ex)⟩, fun f ⟨hf, e⟩ => ?_⟩
  have s0 : 0 < √f := sqrt_pos.2 hf
  have := mono.injOn (show 1 / √f ∈ Ioi 0 by exact one_div_pos.2 s0) hx (((key f hf).1 e).trans ex.symm)
  rw [← this, one_div_one_div, sq_sqrt hf.le]
example := colebrook 0.001 100000 (by norm_num) (by norm_num) (by norm_num)

/-- Swamee-Jainov izraz je rešitev enačbe Colebrookove oblike, v kateri je člen z 2,51/(Re√f) nadomeščen s 5,74/Re^0,9 (za argument logaritma pod 1).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#swamee-jain
besedilo: »$$f = \frac{0{,}25}{\left[\log_{10}\left(\dfrac{\varepsilon/D}{3{,}7} + \dfrac{5{,}74}{\mathrm{Re}^{0{,}9}}\right)\right]^2}$$« -/
theorem swamee_jain (r R f : ℝ) (hr : 0 ≤ r) (hR : 0 < R) (h1 : r / 3.7 + 5.74 / R ^ (0.9 : ℝ) < 1) (hf : 0 < f) : 1 / √f = -2 * logb 10 (r / 3.7 + 5.74 / R ^ (0.9 : ℝ)) ↔ f = sj r R := by
  have p := rpow_pos_of_pos hR (0.9 : ℝ)
  have l := logb_neg (b := 10) (by norm_num) (by positivity) h1
  unfold sj
  set x := logb 10 (r / 3.7 + 5.74 / R ^ (0.9 : ℝ)) with hx
  have s0 := sqrt_pos.2 hf
  have s2 := sq_sqrt hf.le
  rw [eq_div_iff (by nlinarith), div_eq_iff s0.ne']
  constructor
  · intro h; rw [← s2]; nlinarith
  · intro h
    have : (2 * x * √f) ^ 2 = 1 := by rw [mul_pow, s2]; linarith
    have m := mul_pos (neg_pos.2 l) s0
    have : (2 * x * √f - 1) * (2 * x * √f + 1) = 0 := by linear_combination this
    rcases mul_eq_zero.1 this with k | k <;> nlinarith

/-- pomozno -/
theorem arg_lt {r R : ℝ} (h1 : r < 1) (hR : 4000 < R) : r / 3.7 + 5.74 / R ^ (0.9 : ℝ) < 1 := by
  have p := p09_ge (P := 100) (by linarith) ((by norm_num : (100 : ℝ) ^ 10 ≤ 4000 ^ 9).trans (pow_le_pow_left₀ (by norm_num) hR.le 9))
  have : 5.74 / R ^ (0.9 : ℝ) ≤ 5.74 / 100 := by gcongr
  have : r / 3.7 < 1 / 3.7 := by gcongr
  norm_num at *; linarith
example := swamee_jain 0.001 100000 1 (by norm_num) (by norm_num) (arg_lt (by norm_num) (by norm_num)) (by norm_num)

/-- pomozno -/
theorem sj_pada {r R R' : ℝ} (hr : 0 ≤ r) (h1 : r < 1) (hR : 4000 < R) (l : R < R') : sj r R' < sj r R ∧ 0 < sj r R' := by
  have p := rpow_pos_of_pos (by linarith : 0 < R) (0.9 : ℝ)
  have q := rpow_pos_of_pos (by linarith : 0 < R') (0.9 : ℝ)
  have m := rpow_lt_rpow (by linarith) l (by norm_num : (0 : ℝ) < 0.9)
  have a : r / 3.7 + 5.74 / R' ^ (0.9 : ℝ) < r / 3.7 + 5.74 / R ^ (0.9 : ℝ) := by gcongr
  have x := logb_lt_logb (b := 10) (by norm_num) (by positivity) a
  have y := logb_neg (b := 10) (by norm_num) (by positivity) (arg_lt h1 hR)
  unfold sj
  exact ⟨div_lt_div_of_pos_left (by norm_num) (by nlinarith) (by nlinarith), div_pos (by norm_num) (by nlinarith)⟩

/-- pomozno -/
theorem sj_limita {r : ℝ} (hr : 0 < r) (h1 : r < 1) : Filter.Tendsto (sj r) Filter.atTop (nhds (0.25 / logb 10 (r / 3.7) ^ 2)) := by
  have t : Filter.Tendsto (fun R : ℝ => r / 3.7 + 5.74 / R ^ (0.9 : ℝ)) Filter.atTop (nhds (r / 3.7)) := by
    simpa using ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 0.9)).const_div_atTop 5.74).const_add (r / 3.7)
  have l : logb 10 (r / 3.7) ≠ 0 := (logb_neg (by norm_num) (by positivity) (by rw [div_lt_one (by norm_num)]; linarith)).ne
  unfold sj
  exact tendsto_const_nhds.div (((t.log (div_pos hr (by norm_num)).ne').div_const (Real.log 10)).pow 2) (pow_ne_zero 2 l)

/-- V vmesnem območju je f po Swamee-Jainu odvisen od Re in od r (narašča s hrapavostjo) in s hitrostjo pada.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#vmesno-obmocje
besedilo: »vplivata Re in $\varepsilon/D$; $f$ s hitrostjo počasi pada« -/
theorem vmesno_obmocje {ρ D μ : ℝ} (hρ : 0 < ρ) (hD : 0 < D) (hm : 0 < μ) :
    (∀ r v v', 0 ≤ r → r < 1 → 4000 < Re ρ v D μ → v < v' → sj r (Re ρ v' D μ) < sj r (Re ρ v D μ)) ∧ ∀ r r' R, 0 ≤ r → r < r' → r' < 1 → 4000 < R → sj r R < sj r' R := by
  refine ⟨fun r v v' hr h1 h l => (sj_pada hr h1 h (by unfold Re; gcongr)).1, fun r r' R hr l h1 hR => ?_⟩
  have hr' := hr.trans_lt l
  have q := rpow_pos_of_pos (by linarith : 0 < R) (0.9 : ℝ)
  have a : r / 3.7 + 5.74 / R ^ (0.9 : ℝ) < r' / 3.7 + 5.74 / R ^ (0.9 : ℝ) := by gcongr
  have x := logb_lt_logb (b := 10) (by norm_num) (by positivity) a
  have y := logb_neg (b := 10) (by norm_num) (by positivity) (arg_lt h1 hR)
  unfold sj
  exact div_lt_div_of_pos_left (by norm_num) (by nlinarith) (by nlinarith)
example := And.intro ((vmesno_obmocje (ρ := 1000) (D := 0.05) (μ := 0.001) (by norm_num) (by norm_num) (by norm_num)).1 0.001 1 2 (by norm_num) (by norm_num) (by norm_num [Re]) (by norm_num))
  ((vmesno_obmocje (ρ := 1000) (D := 0.05) (μ := 0.001) (by norm_num) (by norm_num) (by norm_num)).2 0.001 0.002 5000 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Popolnoma hrapavo območje: pri velikem Re se f po Swamee-Jainu približuje vrednosti, odvisni le od r; s stalnim f je izguba natanko sorazmerna z v².
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#hrapavo-obmocje
besedilo: »krivulja je vodoravna, šteje le $\varepsilon/D$. Šele tu je $\Delta p_\mathrm{tr}$ natanko sorazmeren z $v^2$.« -/
theorem hrapavo_obmocje : (∀ r : ℝ, 0 < r → r < 1 → Filter.Tendsto (sj r) Filter.atTop (nhds (0.25 / logb 10 (r / 3.7) ^ 2))) ∧ ∀ f L D ρ v k : ℝ, dw f L D ρ (k * v) = k ^ 2 * dw f L D ρ v :=
  ⟨fun _ h h1 => sj_limita h h1, fun f L D ρ v k => by unfold dw; ring⟩
example := hrapavo_obmocje.1 0.001 (by norm_num) (by norm_num)

/-- V laminarnem toku je f = 64/Re za vsako steno; izguba pri danem pretoku Q je 128μLQ/(πD⁴) in se zmanjša s širšo cevjo ali manjšo viskoznostjo.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#sirup
besedilo: »V laminarnem toku je $f = 64/\mathrm{Re}$ in hrapavost v formuli ne nastopa: ob steni je počasna plast, ki izbokline prekrije. Pomagala bi širša cev ali segrevanje sirupa, ki zmanjša viskoznost.« -/
theorem sirup : (∀ ρ v D L τ p μ : ℝ, Razvit ρ v D L τ p → 0 < μ → HP μ L v D p → fD ρ v τ = 64 / Re ρ v D μ) ∧
    (∀ μ L Q D p : ℝ, 0 < D → HP μ L (hitr Q D) D p → p = 128 * μ * L * Q / (π * D ^ 4)) ∧
      ∀ μ μ' L Q D D' p p' : ℝ, 0 < L → 0 < Q → 0 < D → D ≤ D' → 0 < μ' → μ' ≤ μ → (D < D' ∨ μ' < μ) → HP μ L (hitr Q D) D p → HP μ' L (hitr Q D') D' p' → p' < p := by
  have k : ∀ μ L Q D p : ℝ, 0 < D → HP μ L (hitr Q D) D p → p = 128 * μ * L * Q / (π * D ^ 4) := fun μ L Q D p hD h => by
    rw [h, hitr]; have := pi_pos.ne'; field_simp; ring
  refine ⟨fun _ _ _ _ _ _ _ h hm l => lam h hm l, k, fun μ μ' L Q D D' p p' hL hQ hD hDD hm hmm o h h' => ?_⟩
  have hD' := hD.trans_le hDD
  have hp := pi_pos
  rw [k _ _ _ _ _ hD h, k _ _ _ _ _ hD' h', div_lt_div_iff₀ (by positivity) (by positivity)]
  have c : 0 < 128 * L * Q * π := by positivity
  have hmu := hm.trans_le hmm
  suffices μ' * D ^ 4 < μ * D' ^ 4 by nlinarith [mul_lt_mul_of_pos_left this c]
  rcases o with o | o
  · calc μ' * D ^ 4 ≤ μ * D ^ 4 := by gcongr
      _ < μ * D' ^ 4 := by gcongr
  · calc μ' * D ^ 4 < μ * D ^ 4 := by gcongr
      _ ≤ μ * D' ^ 4 := by gcongr
example := sirup.2.2 2 1 10 3 1 2 (32 * 2 * 10 * hitr 3 1 / 1 ^ 2) (32 * 1 * 10 * hitr 3 2 / 2 ^ 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Or.inl (by norm_num)) rfl rfl

/-! ## Lokalne izgube -/

/-- Koeficient lokalne izgube določa izgubo in je z njo določen; pri stalnem K dvojna hitrost izgubo početveri.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#lokalna
besedilo: »$$\Delta p_\mathrm{lok} = K\,\frac{\rho v^2}{2}$$« -/
theorem lokalna (ρ v p K : ℝ) (hρ : 0 < ρ) (hv : 0 < v) : (K = p / (ρ * v ^ 2 / 2) ↔ p = K * (ρ * v ^ 2 / 2)) ∧ K * (ρ * (2 * v) ^ 2 / 2) = 4 * (K * (ρ * v ^ 2 / 2)) :=
  ⟨by rw [eq_div_iff (by positivity), eq_comm], by ring⟩
example := lokalna 1000 2 1800 0.9 (by norm_num) (by norm_num)

/-- Ekvivalentna dolžina je tista dolžina ravne cevi, ki povzroči enako izgubo.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#ekvivalentna-dolzina
besedilo: »**ekvivalentno dolžino** $L_\mathrm{e} = KD/f$: toliko metrov ravne cevi povzroči enako izgubo.« -/
theorem ekvivalentna_dolzina (f K D ρ v Le : ℝ) (hf : 0 < f) (hD : 0 < D) (hρ : 0 < ρ) (hv : 0 < v) : dw f Le D ρ v = K * (ρ * v ^ 2 / 2) ↔ Le = K * D / f := by
  have c : 0 < ρ * v ^ 2 / 2 := by positivity
  rw [dw, mul_left_inj' c.ne', eq_div_iff hf.ne', ← mul_div_assoc, div_eq_iff hD.ne', mul_comm f]
example := ekvivalentna_dolzina 0.02 0.9 0.05 1000 2 2.25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nenadna razširitev s preseka A₁ na A₂: kontinuiteta in izrek o gibalni količini za tekočino med robom in presekom 2 (tlak p₁ deluje na ves presek A₂, trenja ni). -/
structure Razsiritev (ρ A₁ A₂ v₁ v₂ p₁ p₂ : ℝ) : Prop where
  presek : 0 < A₂
  kontinuiteta : A₁ * v₁ = A₂ * v₂
  gibalna : p₁ * A₂ - p₂ * A₂ = ρ * A₂ * v₂ * v₂ - ρ * A₁ * v₁ * v₁
/-- Izguba je razlika celotnih tlakov p + ρv²/2 v vodoravni cevi. -/
noncomputable def razlika (ρ v₁ v₂ p₁ p₂ : ℝ) : ℝ := (p₁ + ρ * v₁ ^ 2 / 2) - (p₂ + ρ * v₂ ^ 2 / 2)

/-- pomozno -/
theorem razs {ρ A₁ A₂ v₁ v₂ p₁ p₂ : ℝ} (h : Razsiritev ρ A₁ A₂ v₁ v₂ p₁ p₂) : (p₁ - p₂) * A₂ = ρ * A₂ * v₂ * (v₂ - v₁) ∧ p₁ - p₂ = ρ * v₂ ^ 2 - ρ * v₁ * v₂ := by
  have a : (p₁ - p₂) * A₂ = ρ * A₂ * v₂ * (v₂ - v₁) := by linear_combination h.gibalna - ρ * v₁ * h.kontinuiteta
  exact ⟨a, mul_right_cancel₀ h.presek.ne' (by rw [a]; ring)⟩

/-- pomozno -/
theorem razs_zgled : Razsiritev 1000 1 4 3 0.75 0 1687.5 := by constructor <;> norm_num

/-- Izrek (Borda-Carnot).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#borda-carnot
besedilo: »$$\Delta p_\mathrm{lok} = \frac{\rho(v_1 - v_2)^2}{2}$$« -/
theorem borda_carnot {ρ A₁ A₂ v₁ v₂ p₁ p₂ : ℝ} (h : Razsiritev ρ A₁ A₂ v₁ v₂ p₁ p₂) : razlika ρ v₁ v₂ p₁ p₂ = ρ * (v₁ - v₂) ^ 2 / 2 := by unfold razlika; linear_combination (razs h).2
example := borda_carnot razs_zgled

/-- Gibalna količina s kontinuiteto.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#borda-gibalna
besedilo: »$$(p_1 - p_2)A_2 = \rho A_2 v_2(v_2 - v_1)$$« -/
theorem borda_gibalna {ρ A₁ A₂ v₁ v₂ p₁ p₂ : ℝ} (h : Razsiritev ρ A₁ A₂ v₁ v₂ p₁ p₂) : (p₁ - p₂) * A₂ = ρ * A₂ * v₂ * (v₂ - v₁) := (razs h).1
example := borda_gibalna razs_zgled

/-- Koraki dokaza in poseben primer v₂ = 0 (izstop v veliko posodo).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#borda-dokaz
besedilo: »Izguba je razlika celotnih tlakov: $\Delta p_\mathrm{lok} = p_1 - p_2 + \dfrac{\rho(v_1^2 - v_2^2)}{2}$. Vstavimo $p_1 - p_2 = \rho v_2^2 - \rho v_1 v_2$ in dobimo $\dfrac{\rho}{2}(v_1^2 - 2v_1v_2 + v_2^2)$, kar je popolni kvadrat. Za izstop v veliko posodo je $v_2 = 0$ in $K = 1$: izgubi se vsa kinetična energija.« -/
theorem borda_dokaz {ρ A₁ A₂ v₁ v₂ p₁ p₂ : ℝ} (h : Razsiritev ρ A₁ A₂ v₁ v₂ p₁ p₂) : razlika ρ v₁ v₂ p₁ p₂ = p₁ - p₂ + ρ * (v₁ ^ 2 - v₂ ^ 2) / 2 ∧ p₁ - p₂ = ρ * v₂ ^ 2 - ρ * v₁ * v₂ ∧
    razlika ρ v₁ v₂ p₁ p₂ = ρ / 2 * (v₁ ^ 2 - 2 * v₁ * v₂ + v₂ ^ 2) ∧ v₁ ^ 2 - 2 * v₁ * v₂ + v₂ ^ 2 = (v₁ - v₂) ^ 2 ∧ ∀ ρ v₁ : ℝ, ρ * (v₁ - 0) ^ 2 / 2 = 1 * (ρ * v₁ ^ 2 / 2) :=
  ⟨by unfold razlika; ring, (razs h).2, by rw [borda_carnot h]; ring, by ring, fun _ _ => by ring⟩
example := borda_dokaz razs_zgled

/-! ## Posplošena Bernoullijeva enačba -/

/-- Celotna višina. -/
noncomputable def Hc (ρ g p v z : ℝ) : ℝ := p / (ρ * g) + v ^ 2 / (2 * g) + z
/-- Ohranitev mehanske energije na kilogram: na poti od točke 1 do 2 črpalka doda delo wc, turbina odvzame wt, e je izgubljena energija. -/
def Energija (ρ g p₁ v₁ z₁ p₂ v₂ z₂ wc wt e : ℝ) : Prop := p₁ / ρ + v₁ ^ 2 / 2 + g * z₁ + wc = p₂ / ρ + v₂ ^ 2 / 2 + g * z₂ + wt + e

/-- pomozno -/
theorem bern {ρ g p₁ v₁ z₁ p₂ v₂ z₂ wc wt e : ℝ} (hg : 0 < g) : Energija ρ g p₁ v₁ z₁ p₂ v₂ z₂ wc wt e ↔ Hc ρ g p₁ v₁ z₁ + wc / g = Hc ρ g p₂ v₂ z₂ + wt / g + e / g := by
  have k : ∀ p v z, Hc ρ g p v z = (p / ρ + v ^ 2 / 2 + g * z) / g := fun p v z => by rw [Hc, ← div_div]; field_simp
  rw [k, k, ← add_div, ← add_div, ← add_div, div_left_inj₀ hg.ne', Energija]

/-- Iste višine kot energije na težo: h_č = wc/g, h_t = wt/g, h_izg = e/g.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#posplosena-bernoullijeva
besedilo: »$$H_1 + h_\mathrm{č} = H_2 + h_\mathrm{t} + h_\mathrm{izg}$$« -/
theorem posplosena_bernoullijeva {ρ g p₁ v₁ z₁ p₂ v₂ z₂ hc ht hi : ℝ} (hg : 0 < g) : Energija ρ g p₁ v₁ z₁ p₂ v₂ z₂ (g * hc) (g * ht) (g * hi) ↔ Hc ρ g p₁ v₁ z₁ + hc = Hc ρ g p₂ v₂ z₂ + ht + hi := by
  rw [bern hg]; simp only [mul_div_cancel_left₀ _ hg.ne']
example := posplosena_bernoullijeva (ρ := 1000) (g := 10) (p₁ := 20000) (v₁ := 1) (z₁ := 0) (p₂ := 10000) (v₂ := 1) (z₂ := 5) (hc := 6) (ht := 1) (hi := 1) (by norm_num)

/-- Celotna višina je celotni tlak p + ρv²/2 + ρgz, deljen z ρg.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#celotna-visina
besedilo: »$$H = \frac{p}{\rho g} + \frac{v^2}{2g} + z$$« -/
theorem celotna_visina (ρ g p v z : ℝ) (hρ : 0 < ρ) (hg : 0 < g) : Hc ρ g p v z = p / (ρ * g) + v ^ 2 / (2 * g) + z ∧ Hc ρ g p v z = (p + ρ * v ^ 2 / 2 + ρ * g * z) / (ρ * g) :=
  ⟨rfl, by unfold Hc; field_simp⟩
example := celotna_visina 1000 10 20000 1 3 (by norm_num) (by norm_num)

/-- Skupna izguba višine: trenje na dolžini L in lokalne izgube elementov j s koeficienti K j v cevi s stalnim premerom, deljene z ρg.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#skupna-izguba
besedilo: »$$h_\mathrm{izg} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g}$$« -/
theorem skupna_izguba {n : ℕ} (K : Fin n → ℝ) (f L D ρ v g : ℝ) (hρ : 0 < ρ) (hg : 0 < g) : (dw f L D ρ v + ∑ j, K j * (ρ * v ^ 2 / 2)) / (ρ * g) = (f * (L / D) + ∑ j, K j) * (v ^ 2 / (2 * g)) := by
  rw [dw, ← Finset.sum_mul]; field_simp
example := skupna_izguba (![0.5, 0.9]) 0.02 10 0.05 1000 2 9.81 (by norm_num) (by norm_num)

/-- Masni tok ρQ prejme na kilogram g·h; izkoristek je razmerje med to močjo in močjo motorja P.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#moc-crpalke
besedilo: »$$P = \frac{\rho g Q h_\mathrm{č}}{\eta}$$« -/
theorem moc_crpalke (ρ g Q h η P : ℝ) (hP : P ≠ 0) (hη : η ≠ 0) (e : η = ρ * Q * (g * h) / P) : P = ρ * g * Q * h / η := by
  rw [eq_div_iff hP] at e; rw [eq_div_iff hη]; linarith
example := moc_crpalke 1000 10 0.01 6 0.5 1200 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razrešitev uganke -/

/-- Hitrost iz kontinuitetne enačbe.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#hitrost-iz-pretoka
besedilo: »Pretok je predpisan, hitrost ne. Iz kontinuitetne enačbe je $v = \dfrac{4Q}{\pi D^2}$, zato« -/
theorem hitrost_iz_pretoka (Q v D : ℝ) (hD : 0 < D) : Q = π * D ^ 2 / 4 * v ↔ v = 4 * Q / (π * D ^ 2) := by
  have := pi_pos
  rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example := hitrost_iz_pretoka 2 3 1 (by norm_num)

/-- pomozno -/
theorem dwQ (f L D ρ Q : ℝ) (hD : 0 < D) : dw f L D ρ (hitr Q D) = 8 * f * L * ρ * Q ^ 2 / (π ^ 2 * D ^ 5) := by
  have := pi_pos.ne'; unfold dw hitr; field_simp; ring

/-- Izguba pri predpisanem pretoku.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#izguba-pri-pretoku
besedilo: »$$\Delta p_\mathrm{tr} = \frac{8 f L \rho Q^2}{\pi^2 D^5}$$« -/
theorem izguba_pri_pretoku (f L D ρ Q : ℝ) (hD : 0 < D) : dw f L D ρ (hitr Q D) = 8 * f * L * ρ * Q ^ 2 / (π ^ 2 * D ^ 5) := dwQ f L D ρ Q hD
example := izguba_pri_pretoku 0.02 10 0.05 1000 0.01 (by norm_num)

/-- Pri istem f in pretoku: zmnožek izgube in D⁵ je stalen; pri istem f in hitrosti gre izguba z 1/D, kvadrat hitrosti pri istem pretoku pa z 1/D⁴; dvojni premer izgubo zmanjša 32-krat.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#peta-potenca
besedilo: »Pri približno stalnem $f$ je izguba **obratno sorazmerna s peto potenco premera**: ena potenca pride iz $L/D$, štiri iz $v^2$. Dvojni premer torej pomeni $2^5 = 32$-krat manjšo izgubo.« -/
theorem peta_potenca (f L ρ Q : ℝ) : (∀ D, 0 < D → dw f L D ρ (hitr Q D) * D ^ 5 = 8 * f * L * ρ * Q ^ 2 / π ^ 2) ∧ (∀ D, 0 < D → hitr Q D ^ 2 * D ^ 4 = (4 * Q / π) ^ 2) ∧
    (∀ D, 0 < D → dw f L D ρ (hitr Q D) = 2 ^ 5 * dw f L (2 * D) ρ (hitr Q (2 * D))) ∧ (2 ^ 5 : ℝ) = 32 := by
  have := pi_pos.ne'
  refine ⟨fun D hD => ?_, fun D hD => ?_, fun D hD => ?_, by norm_num⟩
  · rw [dwQ _ _ _ _ _ hD]; field_simp
  · unfold hitr; field_simp
  · rw [dwQ _ _ _ _ _ hD, dwQ _ _ _ _ _ (by positivity)]; field_simp
example := (peta_potenca 0.02 10 1000 0.01).2.2.1 0.05 (by norm_num)

/-- Laminarni tok pri stalnem Q: Re·D je stalen, f je sorazmeren z D, dvojni premer izgubo zmanjša 16-krat.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#cetrta-potenca
besedilo: »V laminarnem toku je $f = 64/\mathrm{Re}$ sorazmeren z $D$ (pri stalnem $Q$ je $\mathrm{Re} \propto 1/D$), zato od pete potence ostane četrta: olju dvojni premer zmanjša izgubo $2^4 = 16$-krat.« -/
theorem cetrta_potenca (ρ μ L Q : ℝ) (hρ : 0 < ρ) (hm : 0 < μ) (hQ : 0 < Q) : (∀ D, 0 < D → Re ρ (hitr Q D) D μ * D = 4 * ρ * Q / (π * μ)) ∧
    (∀ D, 0 < D → 64 / Re ρ (hitr Q D) D μ = 16 * π * μ / (ρ * Q) * D) ∧
      (∀ D, 0 < D → dw (64 / Re ρ (hitr Q D) D μ) L D ρ (hitr Q D) = 2 ^ 4 * dw (64 / Re ρ (hitr Q (2 * D)) (2 * D) μ) L (2 * D) ρ (hitr Q (2 * D))) ∧ (2 ^ 4 : ℝ) = 16 := by
  have := pi_pos
  have a : ∀ D, 0 < D → 64 / Re ρ (hitr Q D) D μ = 16 * π * μ / (ρ * Q) * D := fun D hD => by unfold Re hitr; field_simp; norm_num
  refine ⟨fun D hD => by unfold Re hitr; field_simp, a, fun D hD => ?_, by norm_num⟩
  rw [a D hD, a (2 * D) (by positivity), dwQ _ _ _ _ _ hD, dwQ _ _ _ _ _ (by positivity)]; field_simp
example := (cetrta_potenca 1000 0.06 10 0.01 (by norm_num) (by norm_num) (by norm_num)).2.2.1 0.05 (by norm_num)

/-- Dvojni pretok pri stalnem f in premeru: izguba tlaka štirikratna, moč QΔp osemkratna.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#dvojni-pretok
besedilo: »Izguba tlaka naraste s kvadratom pretoka, torej štirikrat. Moč je $P = Q\,\Delta p$, zato se zraven podvoji še $Q$: $2 \cdot 4 = 8$.« -/
theorem dvojni_pretok (f L D ρ Q : ℝ) (hD : 0 < D) : dw f L D ρ (hitr (2 * Q) D) = 4 * dw f L D ρ (hitr Q D) ∧ 2 * Q * dw f L D ρ (hitr (2 * Q) D) = 8 * (Q * dw f L D ρ (hitr Q D)) ∧ (2 * 4 : ℝ) = 8 := by
  have e : dw f L D ρ (hitr (2 * Q) D) = 4 * dw f L D ρ (hitr Q D) := by rw [dwQ _ _ _ _ _ hD, dwQ _ _ _ _ _ hD]; ring
  exact ⟨e, by rw [e]; ring, by norm_num⟩
example := dvojni_pretok 0.02 10 0.05 1000 0.01 (by norm_num)

/-! ## Primer 1 -/

/-- Obrazci primera iz ravnovesja sil in Hagen-Poiseuillovega zakona.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-obrazec
besedilo: »laminarno $f = \dfrac{64}{\mathrm{Re}}$, nato $\Delta p_\mathrm{tr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$« -/
theorem primer_1_obrazec {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : fD ρ v τ = 64 / Re ρ v D μ ∧ p = 64 / Re ρ v D μ * (L / D) * (ρ * v ^ 2 / 2) :=
  ⟨lam h hm l, by rw [← lam h hm l]; exact (darcy h).2.2⟩
example := primer_1_obrazec razvit_zgled.1 (by norm_num) razvit_zgled.2

/-- Reynoldsovo število olja; pod mejo 2100.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-re
besedilo: »$\mathrm{Re} = \dfrac{915 \cdot 0{,}80 \cdot 0{,}040}{0{,}060} = 488$. Tok je laminaren.« -/
theorem primer_1_re : Re 915 0.8 0.04 0.06 = 915 * 0.80 * 0.040 / 0.060 ∧ 915 * 0.80 * 0.040 / 0.060 = (488 : ℝ) ∧ Re 915 0.8 0.04 0.06 < 2100 := by norm_num [Re]

/-- Koeficient trenja olja v cevi iz naloge.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-koeficient
besedilo: »Koeficient trenja: $f = \dfrac{64}{488} \approx 0{,}1311$.« -/
theorem primer_1_koeficient {τ p : ℝ} (h : Razvit 915 0.8 0.04 15 τ p) (l : HP 0.06 15 0.8 0.04 p) : fD 915 0.8 τ = 64 / 488 ∧ |fD 915 0.8 τ - 0.1311| < 0.00005 := by
  have : fD 915 0.8 τ = 64 / 488 := by rw [lam h (by norm_num) l, primer_1_re.1, primer_1_re.2.1]
  rw [this]; norm_num [abs_lt]

/-- pomozno -/
theorem p1_zgled : Razvit 915 0.8 0.04 15 9.6 14400 ∧ HP 0.06 15 0.8 0.04 14400 := ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring⟩, by norm_num [HP]⟩
example := primer_1_koeficient p1_zgled.1 p1_zgled.2

/-- Dinamični tlak.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-dinamicni
besedilo: »$$\dfrac{\rho v^2}{2} = \dfrac{915 \cdot 0{,}80^2}{2}\,\mathrm{Pa} = 292{,}8\,\mathrm{Pa}$$« -/
theorem primer_1_dinamicni : 915 * 0.80 ^ 2 / 2 = (292.8 : ℝ) := by norm_num

/-- Izguba po Darcy-Weisbachu (natančno in z zaokroženim f).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-izguba
besedilo: »$$\begin{aligned}\Delta p_\mathrm{tr} &= 0{,}1311 \cdot \dfrac{15}{0{,}040} \cdot 292{,}8\,\mathrm{Pa} \\ &\approx 1{,}44 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$« -/
theorem primer_1_izguba {τ p : ℝ} (h : Razvit 915 0.8 0.04 15 τ p) (l : HP 0.06 15 0.8 0.04 p) : p = dw (fD 915 0.8 τ) 15 0.04 915 0.8 ∧ |p - 1.44 * 10 ^ 4| < 50 ∧ |0.1311 * (15 / 0.040) * 292.8 - (1.44 * 10 ^ 4 : ℝ)| < 50 := by
  refine ⟨(darcy h).2.2, ?_, by norm_num [abs_lt]⟩
  rw [l]; norm_num [abs_lt]
example := primer_1_izguba p1_zgled.1 p1_zgled.2

/-- Kontrola s Hagen-Poiseuillovim zakonom.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-1-kontrola
besedilo: »$$\begin{aligned}&\dfrac{32 \cdot 0{,}060 \cdot 15 \cdot 0{,}80}{0{,}040^2}\,\mathrm{Pa} \\ &\quad = 14\,400\,\mathrm{Pa}\end{aligned}$$« -/
theorem primer_1_kontrola {p : ℝ} (l : HP 0.06 15 0.8 0.04 p) : p = 32 * 0.060 * 15 * 0.80 / 0.040 ^ 2 ∧ 32 * 0.060 * 15 * 0.80 / 0.040 ^ 2 = (14400 : ℝ) := ⟨by rw [l]; norm_num, by norm_num⟩
example := primer_1_kontrola p1_zgled.2

/-! ## Primer 2: zaprt krog -/

/-- V zaprtem krogu se točka vrne sama vase: črpalka pokrije natanko izgube, ne glede na višino in tlak točke.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-krog
besedilo: »V zaprtem krogu se voda vrne na isto višino, zato se člena z višino izničita in podatek $12\,\mathrm{m}$ ne vpliva. Črpalka premaguje samo izgube.« -/
theorem primer_2_krog {ρ g p v z hc hi : ℝ} (hg : 0 < g) (h : Energija ρ g p v z p v z (g * hc) (g * 0) (g * hi)) : hc = hi := by
  have := (posplosena_bernoullijeva hg).1 h; linarith
example := primer_2_krog (ρ := 983) (g := 9.81) (p := 1000) (v := 1) (z := 12) (hc := 2) (hi := 2) (by norm_num) (by norm_num [Energija])

/-- Razlika tlakov črpalke Δp = ρ g h_č in moč P = QΔp/η v zaprtem krogu.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-obrazec
besedilo: »$\Delta p = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{\rho v^2}{2}$, $\quad P = \dfrac{Q\,\Delta p}{\eta}$« -/
theorem primer_2_obrazec {n : ℕ} (K : Fin n → ℝ) {ρ g p v z hc f L D Q η P : ℝ} (hρ : 0 < ρ) (hg : 0 < g) (hP : P ≠ 0) (hη : η ≠ 0)
    (h : Energija ρ g p v z p v z (g * hc) (g * 0) (g * ((dw f L D ρ v + ∑ j, K j * (ρ * v ^ 2 / 2)) / (ρ * g)))) (e : η = ρ * Q * (g * hc) / P) :
    ρ * g * hc = (f * (L / D) + ∑ j, K j) * (ρ * v ^ 2 / 2) ∧ P = Q * (ρ * g * hc) / η := by
  constructor
  · rw [primer_2_krog hg h, dw, ← Finset.sum_mul]; field_simp
  · rw [moc_crpalke ρ g Q hc η P hP hη e]; ring
example := primer_2_obrazec (ρ := 1000) (g := 10) (p := 0) (v := 2) (z := 0) (hc := 1) (f := 0.02) (L := 10) (D := 0.05) (Q := 0.01) (η := 0.5) (P := 200) (![0.5, 0.5]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Energija, dw, Fin.sum_univ_succ]) (by norm_num)

/-- Hitrost v ogrevalnem krogu. -/
noncomputable def v2 : ℝ := hitr (1.2 * 10⁻¹ ^ 3) 0.040
/-- Reynoldsovo število ogrevalnega kroga. -/
noncomputable def R2 : ℝ := Re 983 v2 0.040 (4.67 * 10⁻¹ ^ 4)
/-- Potrebna razlika tlakov. -/
noncomputable def dp2 : ℝ := (sj (0.05 / 40) R2 * (80 / 0.040) + (6 * 0.9 + 2 * 0.2 + 4.0)) * (983 * v2 ^ 2 / 2)

/-- pomozno -/
theorem v2_m : 0.954929 < v2 ∧ v2 < 0.954931 := by
  have e : v2 = 3 / π := by unfold v2 hitr; have := pi_pos.ne'; field_simp; norm_num
  rw [e]; have := cpi (c := 3) (by norm_num); constructor <;> [refine lt_trans ?_ this.1; refine lt_trans this.2 ?_] <;> norm_num
/-- pomozno -/
theorem R2_m : 80395 < R2 ∧ R2 < 80410 := by
  have := v2_m; unfold R2 Re; constructor <;> [rw [lt_div_iff₀ (by norm_num)]; rw [div_lt_iff₀ (by norm_num)]] <;> norm_num at this ⊢ <;> linarith
/-- pomozno -/
theorem f2_m {R : ℝ} (h1 : 80395 ≤ R) (h2 : R ≤ 80410) : 0.02361 < sj 0.00125 R ∧ sj 0.00125 R < 0.02364 := by
  have := sj_meji (r := 0.00125) (P₁ := 25980) (P₂ := 25990) (q := 496) (a := 1613) (b := 1614) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
/-- pomozno -/
theorem dp2_m : 25550 < dp2 ∧ dp2 < 25590 := by
  have f := f2_m R2_m.1.le R2_m.2.le
  have w := kv (by norm_num) v2_m.1 v2_m.2
  have := pr (a := 57.02) (b := 57.08) (c := 448.19) (d := 448.2) (x := sj 0.00125 R2 * 2000 + 9.8) (y := 983 * v2 ^ 2 / 2) (by norm_num) (by norm_num at f ⊢; linarith) (by norm_num at f ⊢; linarith) (by norm_num)
    (by norm_num at w ⊢; linarith) (by norm_num at w ⊢; linarith)
  have e : dp2 = (sj 0.00125 R2 * 2000 + 9.8) * (983 * v2 ^ 2 / 2) := by unfold dp2; norm_num
  rw [e]; constructor <;> [refine lt_trans ?_ this.1; refine lt_trans this.2 ?_] <;> norm_num

/-- Hitrost.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-hitrost
besedilo: »$$\begin{aligned}v &= \dfrac{4 \cdot 1{,}2 \cdot 10^{-3}}{\pi \cdot 0{,}040^2}\,\mathrm{m/s} \\ &\approx 0{,}955\,\mathrm{m/s}\end{aligned}$$« -/
theorem primer_2_hitrost : v2 = 4 * 1.2 * 10⁻¹ ^ 3 / (π * 0.040 ^ 2) ∧ |v2 - 0.955| < 0.0005 := by
  have := v2_m
  exact ⟨by unfold v2 hitr; ring, by rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith⟩

/-- Reynoldsovo število (natančno in z zaokroženo hitrostjo), nad 4000.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-re
besedilo: »$\mathrm{Re} = \dfrac{983 \cdot 0{,}955 \cdot 0{,}040}{4{,}67 \cdot 10^{-4}} \approx 8{,}04 \cdot 10^4$, turbulentno.« -/
theorem primer_2_re : |983 * 0.955 * 0.040 / (4.67 * 10⁻¹ ^ 4) - (8.04 * 10 ^ 4 : ℝ)| < 50 ∧ |R2 - 8.04 * 10 ^ 4| < 50 ∧ 4000 < R2 := by
  have := R2_m; refine ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith, by linarith⟩

/-- Relativna hrapavost v mm/mm.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-hrapavost
besedilo: »Relativna hrapavost je $\dfrac{\varepsilon}{D} = \dfrac{0{,}05}{40} = 0{,}00125$« -/
theorem primer_2_hrapavost : 0.05 / 40 = (0.00125 : ℝ) ∧ 0.05 * 10⁻¹ ^ 3 / 0.040 = (0.00125 : ℝ) := by norm_num

/-- Swamee-Jainov koeficient pri Re = 80 400 in pri nezaokroženem Re.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-koeficient
besedilo: »$$\begin{aligned}f &= \frac{0{,}25}{\left[\log_{10}\left(\dfrac{0{,}00125}{3{,}7} + \dfrac{5{,}74}{80\,400^{0{,}9}}\right)\right]^2} \\ &\approx 0{,}0236\end{aligned}$$« -/
theorem primer_2_koeficient : sj 0.00125 80400 = 0.25 / logb 10 (0.00125 / 3.7 + 5.74 / 80400 ^ (0.9 : ℝ)) ^ 2 ∧ |sj 0.00125 80400 - 0.0236| < 0.00005 ∧ |sj 0.00125 R2 - 0.0236| < 0.00005 := by
  have a := f2_m (R := 80400) (by norm_num) (by norm_num); have b := f2_m R2_m.1.le R2_m.2.le
  refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at a b ⊢ <;> linarith

/-- Delež trenja.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-trenje
besedilo: »$$f\,\dfrac{L}{D} = 0{,}02363 \cdot \dfrac{80}{0{,}040} \approx 47{,}3$$« -/
theorem primer_2_trenje : |0.02363 * (80 / 0.040) - (47.3 : ℝ)| < 0.05 ∧ |sj 0.00125 R2 * (80 / 0.040) - 47.3| < 0.1 := by
  have b := f2_m R2_m.1.le R2_m.2.le
  refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> norm_num at b ⊢ <;> linarith

/-- Vsota lokalnih koeficientov: 6 kolen, 2 ventila, regulacijski ventil.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-lokalno
besedilo: »$\sum K = 6 \cdot 0{,}9 + 2 \cdot 0{,}2 + 4{,}0 = 9{,}8$.« -/
theorem primer_2_lokalno : (List.replicate 6 (0.9 : ℚ) ++ List.replicate 2 0.2 ++ [4.0]).sum = 6 * 0.9 + 2 * 0.2 + 4.0 ∧ (6 * 0.9 + 2 * 0.2 + 4.0 : ℚ) = 9.8 := by norm_num [List.replicate]

/-- Dinamični tlak.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-dinamicni
besedilo: »$$\dfrac{983 \cdot 0{,}955^2}{2}\,\mathrm{Pa} \approx 448\,\mathrm{Pa}$$« -/
theorem primer_2_dinamicni : |983 * 0.955 ^ 2 / 2 - (448 : ℝ)| < 0.5 ∧ |983 * v2 ^ 2 / 2 - 448| < 0.5 := by
  have w := kv (by norm_num) v2_m.1 v2_m.2
  refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> norm_num at w ⊢ <;> linarith

/-- Potrebna razlika tlakov (z zaokroženimi vrednostmi in natančno).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-razlika
besedilo: »$$\begin{aligned}\Delta p &= (47{,}3 + 9{,}8) \cdot 448\,\mathrm{Pa} \\ &\approx 2{,}56 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$« -/
theorem primer_2_razlika : |(47.3 + 9.8) * 448 - (2.56 * 10 ^ 4 : ℝ)| < 50 ∧ |dp2 - 2.56 * 10 ^ 4| ≤ 50 := by
  have := dp2_m; refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_le]; constructor <;> linarith

/-- Moč.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-moc
besedilo: »$$\begin{aligned}P &= \dfrac{1{,}2 \cdot 10^{-3} \cdot 2{,}56 \cdot 10^4}{0{,}60}\,\mathrm{W} \\ &\approx 51\,\mathrm{W}\end{aligned}$$« -/
theorem primer_2_moc : |1.2 * 10⁻¹ ^ 3 * (2.56 * 10 ^ 4) / 0.60 - (51 : ℝ)| < 0.5 ∧ |1.2 * 10⁻¹ ^ 3 * dp2 / 0.60 - 51| < 0.5 := by
  have := dp2_m; refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- Odgovor; delež lokalnih izgub je med 0,17 in 0,2.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-2-odgovor
besedilo: »črpalka mora ustvariti približno $25{,}6\,\mathrm{kPa}$ in potrebuje okoli $51\,\mathrm{W}$; lokalne izgube prispevajo slabo petino.« -/
theorem primer_2_odgovor : |dp2 / 1000 - 25.6| ≤ 0.05 ∧ |1.2 * 10⁻¹ ^ 3 * dp2 / 0.60 - 51| < 0.5 ∧ 0.17 < 9.8 / (sj 0.00125 R2 * (80 / 0.040) + 9.8) ∧ 9.8 / (sj 0.00125 R2 * (80 / 0.040) + 9.8) < 1 / 5 := by
  have := dp2_m; have b := f2_m R2_m.1.le R2_m.2.le
  have c : 57 < sj 0.00125 R2 * (80 / 0.040) + 9.8 ∧ sj 0.00125 R2 * (80 / 0.040) + 9.8 < 57.1 := by norm_num at b ⊢; constructor <;> linarith
  refine ⟨by rw [abs_le]; constructor <;> norm_num <;> linarith, primer_2_moc.2, ?_, ?_⟩
  · rw [lt_div_iff₀ (by linarith)]; linarith
  · rw [div_lt_iff₀ (by linarith)]; linarith

/-! ## Primer 3: hidroelektrarna -/

/-- Med gladinama (enak tlak, hitrost 0) ostane neto padec; turbina odda delež η moči ρgQh_t.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-obrazec
besedilo: »$h_\mathrm{t} = z_1 - z_2 - h_\mathrm{izg}$, $\quad h_\mathrm{izg} = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, $\quad P = \eta\rho g Q h_\mathrm{t}$« -/
theorem primer_3_obrazec {n : ℕ} (K : Fin n → ℝ) {ρ g p z₁ z₂ ht hi f L D v Q η P : ℝ} (hρ : 0 < ρ) (hg : 0 < g) (h : Energija ρ g p 0 z₁ p 0 z₂ (g * 0) (g * ht) (g * hi))
    (hh : hi = (dw f L D ρ v + ∑ j, K j * (ρ * v ^ 2 / 2)) / (ρ * g)) (e : P = η * (ρ * Q * (g * ht))) : ht = z₁ - z₂ - hi ∧ hi = (f * (L / D) + ∑ j, K j) * (v ^ 2 / (2 * g)) ∧ P = η * ρ * g * Q * ht := by
  have := (posplosena_bernoullijeva hg).1 h
  simp only [Hc] at this
  exact ⟨by linarith, by rw [hh, skupna_izguba K f L D ρ v g hρ hg], by rw [e]; ring⟩
example := primer_3_obrazec (ρ := 1000) (g := 10) (p := 0) (z₁ := 60) (z₂ := 0) (ht := 59) (hi := 1) (f := 0.02) (L := 10) (D := 0.05) (v := 2) (Q := 0.01) (η := 0.5) (P := 2950) (![0.5, 0.5]) (by norm_num) (by norm_num)
  (by norm_num [Energija]) (by norm_num [dw, Fin.sum_univ_succ]) (by norm_num)

/-- Bernoullijeva enačba med gladinama.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-gladini
besedilo: »Točki izberemo na obeh gladinah: tam je tlak zračni, hitrost pa zanemarljiva. Od Bernoullijeve enačbe ostane $z_1 - z_2 = h_\mathrm{t} + h_\mathrm{izg}$.« -/
theorem primer_3_gladini {ρ g p z₁ z₂ ht hi : ℝ} (hg : 0 < g) : Energija ρ g p 0 z₁ p 0 z₂ (g * 0) (g * ht) (g * hi) ↔ z₁ - z₂ = ht + hi := by
  rw [posplosena_bernoullijeva hg, Hc, Hc]; constructor <;> intro h <;> linarith
example := primer_3_gladini (ρ := 1000) (g := 10) (p := 0) (z₁ := 60) (z₂ := 0) (ht := 59) (hi := 1) (by norm_num)

/-- Reynoldsovo število s kinematično viskoznostjo. -/
noncomputable def Rn (v D ν : ℝ) : ℝ := v * D / ν
/-- Izguba višine cevovoda s premerom D in relativno hrapavostjo r (L = 400 m, Q = 0,20 m³/s, vsota lokalnih koeficientov 2,3). -/
noncomputable def h3 (D r : ℝ) : ℝ := (sj r (Rn (hitr 0.20 D) D (1.31 * 10⁻¹ ^ 6)) * (400 / D) + (0.5 + 3 * 0.2 + 0.2 + 1.0)) * (hitr 0.20 D ^ 2 / (2 * 9.81))
/-- Električna moč pri izgubi h. -/
noncomputable def P3 (h : ℝ) : ℝ := 0.85 * 1000 * 9.81 * 0.20 * (60 - h)

/-- pomozno -/
theorem v3_m : (1.591549 < hitr 0.20 0.40 ∧ hitr 0.20 0.40 < 1.59155) ∧ 1.018591 < hitr 0.20 0.50 ∧ hitr 0.20 0.50 < 1.018593 := by
  have p := pi_pos.ne'
  have a : hitr 0.20 0.40 = 5 / π := by unfold hitr; field_simp; norm_num
  have b : hitr 0.20 0.50 = 3.2 / π := by unfold hitr; field_simp; norm_num
  rw [a, b]
  have x := cpi (c := 5) (by norm_num); have y := cpi (c := 3.2) (by norm_num)
  exact ⟨⟨lt_trans (by norm_num) x.1, x.2.trans (by norm_num)⟩, lt_trans (by norm_num) y.1, y.2.trans (by norm_num)⟩
/-- pomozno -/
theorem R3_m : (485900 < Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6) ∧ Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6) < 486000) ∧
    388700 < Rn (hitr 0.20 0.50) 0.50 (1.31 * 10⁻¹ ^ 6) ∧ Rn (hitr 0.20 0.50) 0.50 (1.31 * 10⁻¹ ^ 6) < 388800 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := v3_m
  unfold Rn
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> [rw [lt_div_iff₀ (by norm_num)]; rw [div_lt_iff₀ (by norm_num)]; rw [lt_div_iff₀ (by norm_num)]; rw [div_lt_iff₀ (by norm_num)]] <;> norm_num at * <;> linarith
/-- pomozno -/
theorem f3_m {R : ℝ} (h1 : 485900 ≤ R) (h2 : R ≤ 486200) : 0.01598 < sj 0.00025 R ∧ sj 0.00025 R < 0.01601 := by
  have := sj_meji (r := 0.00025) (P₁ := 131100) (P₂ := 131300) (q := 290) (a := 1146) (b := 1147) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
/-- pomozno -/
theorem f3c_m {R : ℝ} (h1 : 388700 ≤ R) (h2 : R ≤ 388800) : 0.01586 < sj 0.0002 R ∧ sj 0.0002 R < 0.01589 := by
  have := sj_meji (r := 0.0002) (P₁ := 107300) (P₂ := 107400) (q := 299) (a := 1186) (b := 1187) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
/-- pomozno -/
theorem hv3_m : (0.1291 < hitr 0.20 0.40 ^ 2 / (2 * 9.81) ∧ hitr 0.20 0.40 ^ 2 / (2 * 9.81) < 0.12911) ∧ 0.05288 < hitr 0.20 0.50 ^ 2 / (2 * 9.81) ∧ hitr 0.20 0.50 ^ 2 / (2 * 9.81) < 0.052882 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := v3_m
  have x := kv (by norm_num) a b; have y := kv (by norm_num) c d
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem h3_m : (2.359 < h3 0.40 0.00025 ∧ h3 0.40 0.00025 < 2.3645) ∧ 0.7925 < h3 0.50 0.0002 ∧ h3 0.50 0.0002 < 0.794 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := R3_m
  have f := f3_m a.le (by linarith); have k := f3c_m c.le d.le
  obtain ⟨⟨a, b⟩, c, d⟩ := hv3_m
  have x := pr (a := 18.28) (b := 18.31) (x := sj 0.00025 (Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6)) * (400 / 0.40) + (0.5 + 3 * 0.2 + 0.2 + 1.0)) (by norm_num) (by norm_num at f ⊢; linarith) (by norm_num at f ⊢; linarith)
    (by norm_num) a b
  have y := pr (a := 14.988) (b := 15.012) (x := sj 0.0002 (Rn (hitr 0.20 0.50) 0.50 (1.31 * 10⁻¹ ^ 6)) * (400 / 0.50) + (0.5 + 3 * 0.2 + 0.2 + 1.0)) (by norm_num) (by norm_num at k ⊢; linarith) (by norm_num at k ⊢; linarith)
    (by norm_num) c d
  unfold h3
  exact ⟨⟨lt_trans (by norm_num) x.1, x.2.trans (by norm_num)⟩, lt_trans (by norm_num) y.1, y.2.trans (by norm_num)⟩

/-- Hitrost.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-hitrost
besedilo: »$$v = \dfrac{4 \cdot 0{,}20}{\pi \cdot 0{,}40^2}\,\mathrm{m/s} \approx 1{,}592\,\mathrm{m/s}$$« -/
theorem primer_3_hitrost : hitr 0.20 0.40 = 4 * 0.20 / (π * 0.40 ^ 2) ∧ |hitr 0.20 0.40 - 1.592| < 0.0005 := by
  have := v3_m.1; refine ⟨rfl, ?_⟩; rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Re, relativna hrapavost in Swamee-Jainov koeficient.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-koeficient
besedilo: »$\mathrm{Re} = \dfrac{vD}{\nu} = \dfrac{1{,}592 \cdot 0{,}40}{1{,}31 \cdot 10^{-6}} \approx 4{,}86 \cdot 10^5$ in $\dfrac{\varepsilon}{D} = \dfrac{0{,}10}{400} = 0{,}00025$, zato po Swamee-Jainu $f \approx 0{,}0160$.« -/
theorem primer_3_koeficient : |1.592 * 0.40 / (1.31 * 10⁻¹ ^ 6) - (4.86 * 10 ^ 5 : ℝ)| < 500 ∧ |Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6) - 4.86 * 10 ^ 5| < 500 ∧ 0.10 / 400 = (0.00025 : ℝ) ∧
    |sj 0.00025 (Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6)) - 0.0160| < 0.00005 := by
  have a := R3_m.1; have f := f3_m a.1.le (by linarith)
  refine ⟨by norm_num [abs_lt], ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at f a ⊢ <;> linarith

/-- Vsota: trenje in lokalni koeficienti (vstop, tri kolena, loputa, izstop).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-vsota
besedilo: »$f\,\dfrac{L}{D} \approx 0{,}0160 \cdot 1000 = 16{,}0$ in $\sum K = 0{,}5 + 0{,}6 + 0{,}2 + 1{,}0 = 2{,}3$.« -/
theorem primer_3_vsota : 400 / 0.40 = (1000 : ℝ) ∧ 0.0160 * 1000 = (16.0 : ℝ) ∧ |sj 0.00025 (Rn (hitr 0.20 0.40) 0.40 (1.31 * 10⁻¹ ^ 6)) * (400 / 0.40) - 16.0| < 0.05 ∧ 0.5 + 3 * 0.2 + 0.2 + 1.0 = (0.5 + 0.6 + 0.2 + 1.0 : ℝ) ∧
    0.5 + 0.6 + 0.2 + 1.0 = (2.3 : ℝ) := by
  have a := R3_m.1; have f := f3_m a.1.le (by linarith)
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num at f ⊢ <;> linarith

/-- Hitrostna višina.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-hitrostna
besedilo: »$$\dfrac{v^2}{2g} = \dfrac{1{,}592^2}{2 \cdot 9{,}81}\,\mathrm{m} \approx 0{,}129\,\mathrm{m}$$« -/
theorem primer_3_hitrostna : |1.592 ^ 2 / (2 * 9.81) - (0.129 : ℝ)| < 0.0005 ∧ |hitr 0.20 0.40 ^ 2 / (2 * 9.81) - 0.129| < 0.0005 := by
  have := hv3_m.1; refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Izguba višine in njen delež.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-izguba
besedilo: »$h_\mathrm{izg} = (16{,}0 + 2{,}3) \cdot 0{,}129\,\mathrm{m} \approx 2{,}36\,\mathrm{m}$, kar je $3{,}9\,\%$ bruto padca.« -/
theorem primer_3_izguba : |(16.0 + 2.3) * 0.129 - (2.36 : ℝ)| < 0.005 ∧ |h3 0.40 0.00025 - 2.36| < 0.005 ∧ |h3 0.40 0.00025 / 60 - 3.9 / 100| < 0.0005 := by
  have := h3_m.1; refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at this ⊢ <;> linarith

/-- Neto padec in moč.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-moc
besedilo: »Neto padec je $h_\mathrm{t} = 60 - 2{,}36 = 57{,}64\,\mathrm{m}$. Moč: $P = 0{,}85 \cdot 1000 \cdot 9{,}81 \cdot 0{,}20 \cdot 57{,}64\,\mathrm{W} \approx 9{,}61 \cdot 10^4\,\mathrm{W}$.« -/
theorem primer_3_moc : 60 - 2.36 = (57.64 : ℝ) ∧ |60 - h3 0.40 0.00025 - 57.64| < 0.005 ∧ |0.85 * 1000 * 9.81 * 0.20 * 57.64 - (9.61 * 10 ^ 4 : ℝ)| < 50 ∧ |P3 (h3 0.40 0.00025) - 9.61 * 10 ^ 4| < 50 := by
  have := h3_m.1; unfold P3; refine ⟨by norm_num, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at this ⊢ <;> linarith

/-- Širša cev; relativna hrapavost je 0,10/500 = 0,0002.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-sirsa
besedilo: »Pri $D = 0{,}50\,\mathrm{m}$ je $v \approx 1{,}019\,\mathrm{m/s}$, $\mathrm{Re} \approx 3{,}89 \cdot 10^5$, $f \approx 0{,}0159$, zato $h_\mathrm{izg} = (12{,}7 + 2{,}3) \cdot 0{,}0529\,\mathrm{m} \approx 0{,}79\,\mathrm{m}$.« -/
theorem primer_3_sirsa : |hitr 0.20 0.50 - 1.019| < 0.0005 ∧ |Rn (hitr 0.20 0.50) 0.50 (1.31 * 10⁻¹ ^ 6) - 3.89 * 10 ^ 5| < 500 ∧ 0.10 / 500 = (0.0002 : ℝ) ∧
    |sj 0.0002 (Rn (hitr 0.20 0.50) 0.50 (1.31 * 10⁻¹ ^ 6)) - 0.0159| < 0.00005 ∧ |(12.7 + 2.3) * 0.0529 - (0.79 : ℝ)| < 0.005 ∧ |h3 0.50 0.0002 - 0.79| < 0.005 := by
  have a := R3_m.2; have f := f3c_m a.1.le a.2.le; have v := v3_m.2; have h := h3_m.2
  refine ⟨?_, ?_, by norm_num, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at a f v h ⊢ <;> linarith

/-- Nova moč.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-nova-moc
besedilo: »$P = 0{,}85 \cdot 1000 \cdot 9{,}81 \cdot 0{,}20 \cdot 59{,}21\,\mathrm{W} \approx 9{,}87 \cdot 10^4\,\mathrm{W}$.« -/
theorem primer_3_nova_moc : |0.85 * 1000 * 9.81 * 0.20 * 59.21 - (9.87 * 10 ^ 4 : ℝ)| < 50 ∧ |P3 (h3 0.50 0.0002) - 9.87 * 10 ^ 4| < 50 := by
  have := h3_m.2; unfold P3; refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Odgovor v kW.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-3-odgovor
besedilo: »izguba je $2{,}36\,\mathrm{m}$, moč $96{,}1\,\mathrm{kW}$. Širša cev bi dodala približno $2{,}6\,\mathrm{kW}$« -/
theorem primer_3_odgovor : |h3 0.40 0.00025 - 2.36| < 0.005 ∧ |P3 (h3 0.40 0.00025) / 1000 - 96.1| < 0.05 ∧ |(P3 (h3 0.50 0.0002) - P3 (h3 0.40 0.00025)) / 1000 - 2.6| < 0.05 := by
  have := h3_m; unfold P3; refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at this ⊢ <;> linarith

/-! ## Primer 4: hlajenje reaktorja -/

/-- Blasiusova formula. -/
noncomputable def blasius (R : ℝ) : ℝ := 0.316 / R ^ (0.25 : ℝ)

/-- pomozno -/
theorem bl_m {R a b : ℝ} (hR : 0 < R) (ha : 0 < a) (h1 : a ^ 4 < R) (hb : 0 < b) (h2 : R < b ^ 4) : 0.316 / b < blasius R ∧ blasius R < 0.316 / a := by
  have k : (R ^ (0.25 : ℝ)) ^ 4 = R := by rw [← rpow_natCast, ← rpow_mul hR.le]; norm_num
  have p := rpow_pos_of_pos hR (0.25 : ℝ)
  have x : a < R ^ (0.25 : ℝ) := lt_of_pow_lt_pow_left₀ 4 p.le (by rw [k]; exact h1)
  have y : R ^ (0.25 : ℝ) < b := lt_of_pow_lt_pow_left₀ 4 hb.le (by rw [k]; exact h2)
  unfold blasius
  exact ⟨div_lt_div_of_pos_left (by norm_num) p y, div_lt_div_of_pos_left (by norm_num) ha x⟩

/-- pomozno -/
theorem bl4 : 0.03334 < blasius 8064 ∧ blasius 8064 < 0.03335 := by
  have := bl_m (R := 8064) (a := 9.4762) (b := 9.4763) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩

/-- Re v območju Blasiusove formule.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-4-re
besedilo: »$\mathrm{Re} = \dfrac{1050 \cdot 1{,}2 \cdot 0{,}016}{2{,}5 \cdot 10^{-3}} = 8064$, torej turbulentno in v območju Blasiusove formule.« -/
theorem primer_4_re : 1050 * 1.2 * 0.016 / (2.5 * 10⁻¹ ^ 3) = (8064 : ℝ) ∧ Re 1050 1.2 0.016 (2.5 * 10⁻¹ ^ 3) = 8064 ∧ (4000 : ℝ) < 8064 ∧ (8064 : ℝ) < 10 ^ 5 := by norm_num [Re]

/-- Dinamični tlak.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-4-dinamicni
besedilo: »Dinamični tlak je $\dfrac{1050 \cdot 1{,}2^2}{2}\,\mathrm{Pa} = 756\,\mathrm{Pa}$.« -/
theorem primer_4_dinamicni : 1050 * 1.2 ^ 2 / 2 = (756 : ℝ) := by norm_num

/-- Koeficient in izguba (natančno in z zaokroženim f).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#primer-4-izguba
besedilo: »$f = \dfrac{0{,}316}{8064^{0{,}25}} \approx 0{,}0333$ in $\Delta p_\mathrm{tr} = 0{,}0333 \cdot \dfrac{8{,}0}{0{,}016} \cdot 756\,\mathrm{Pa} \approx 12{,}6\,\mathrm{kPa}$« -/
theorem primer_4_izguba : blasius 8064 = 0.316 / 8064 ^ (0.25 : ℝ) ∧ |blasius 8064 - 0.0333| < 0.00005 ∧ |0.0333 * (8.0 / 0.016) * 756 / 1000 - (12.6 : ℝ)| < 0.05 ∧ |dw (blasius 8064) 8.0 0.016 1050 1.2 / 1000 - 12.6| < 0.05 := by
  have := bl4
  refine ⟨rfl, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [dw] at this ⊢ <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- pomozno -/
theorem g6 : 0.0194 < sj 0 60000 ∧ sj 0 60000 < 0.0213 := by
  have := sj_meji (r := 0) (R := 60000) (R₁ := 60000) (R₂ := 60000) (P₁ := 19960) (P₂ := 19970) (q := 7) (a := 24) (b := 25) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩

/-- Laminarna formula pri Re = 60 000 da 0,001; prava vrednost za gladko cev (Swamee-Jain) je 18- do 20-krat večja.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarna-povsod
besedilo: »Pri $\mathrm{Re} = 60\,000$ bi dala $f \approx 0{,}001$, skoraj dvajsetkrat premalo« -/
theorem laminarna_povsod : |64 / 60000 - (0.001 : ℝ)| < 0.0005 ∧ 18 < sj 0 60000 / (64 / 60000) ∧ sj 0 60000 / (64 / 60000) < 20 := by
  have := g6; refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> norm_num at this ⊢ <;> linarith

/-- Fanningov koeficient je četrtina Darcyjevega: laminarno 16/Re, izguba z njim je štirikrat premajhna.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#fanning
besedilo: »Fanningov $f$ iz tuje tabele, vstavljen v Darcy-Weisbachovo enačbo, da štirikrat premajhno izgubo. Preveri laminarno formulo v viru: $64/\mathrm{Re}$ je Darcyjev, $16/\mathrm{Re}$ Fanningov.« -/
theorem fanning {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : fD ρ v τ = 64 / Re ρ v D μ ∧ fD ρ v τ / 4 = 16 / Re ρ v D μ ∧ dw (fD ρ v τ / 4) L D ρ v = p / 4 := by
  refine ⟨lam h hm l, by rw [lam h hm l]; ring, ?_⟩
  conv_rhs => rw [(darcy h).2.2]
  unfold dw; ring
example := fanning razvit_zgled.1 (by norm_num) razvit_zgled.2

/-- Vodoravna cev s stalnim premerom brez črpalke in turbine: p₁ − p₂ je izguba ρ g h; v cevi, ki se dviga, je razlika večja; v razširitvi iz Naloge 3 tlak kljub izgubi naraste.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#razlika-ni-izguba
besedilo: »To drži le v vodoravni cevi s stalnim premerom brez črpalke. V cevi, ki se dviga, tlak pada tudi zaradi višine, v razširitvi pa lahko kljub izgubi celo naraste (Naloga 3).« -/
theorem razlika_ni_izguba {ρ g p₁ p₂ v z₁ z₂ h : ℝ} (hρ : 0 < ρ) (hg : 0 < g) (e : Energija ρ g p₁ v z₁ p₂ v z₂ (g * 0) (g * 0) (g * h)) :
    p₁ - p₂ = ρ * g * h + ρ * g * (z₂ - z₁) ∧ (p₁ - p₂ = ρ * g * h ↔ z₁ = z₂) ∧ (z₁ < z₂ → ρ * g * h < p₁ - p₂) ∧ ∃ A₁ A₂ v₁ v₂ q₁ q₂ : ℝ, Razsiritev 1000 A₁ A₂ v₁ v₂ q₁ q₂ ∧ 0 < razlika 1000 v₁ v₂ q₁ q₂ ∧ q₁ < q₂ := by
  have k : p₁ - p₂ = ρ * g * h + ρ * g * (z₂ - z₁) := by unfold Energija at e; field_simp at e; linarith
  have c := mul_pos hρ hg
  refine ⟨k, ⟨fun a => ?_, fun a => by rw [k, a]; ring⟩, fun a => by rw [k]; nlinarith, 1, 4, 3, 0.75, 0, 1687.5, razs_zgled, by norm_num [razlika], by norm_num⟩
  have : ρ * g * (z₂ - z₁) = 0 := by linarith
  linarith [(mul_eq_zero.1 this).resolve_left c.ne']
example := razlika_ni_izguba (ρ := 1000) (g := 10) (p₁ := 30000) (p₂ := 0) (v := 1) (z₁ := 0) (z₂ := 1) (h := 2) (by norm_num) (by norm_num) (by norm_num [Energija])

/-- Laminarno: koeficient je 64/Re pri vsaki steni in izguba je s hitrostjo linearna.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#laminarno-povzetek
besedilo: »$f = 64/\mathrm{Re}$, hrapavost ne vpliva.« -/
theorem laminarno_povzetek {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : fD ρ v τ * Re ρ v D μ = 64 ∧ fD ρ v τ = 64 / Re ρ v D μ := by
  have a := lam h hm l
  have : Re ρ v D μ ≠ 0 := by unfold Re; have := h.gostota; have := h.hitrost; have := h.premer; positivity
  exact ⟨by rw [a, div_mul_cancel₀ _ this], a⟩
example := laminarno_povzetek razvit_zgled.1 (by norm_num) razvit_zgled.2

/-- Swamee-Jainov koeficient se razlikuje pri različnih Re in pri različnih hrapavostih; mejna vrednost pri velikem Re je odvisna le od ε/D.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#turbulentno-povzetek
besedilo: »$f$ je odvisen od Re in $\varepsilon/D$ (Colebrook, Swamee-Jain, Moodyjev diagram); v popolnoma hrapavem območju le od $\varepsilon/D$.« -/
theorem turbulentno_povzetek : (∀ r R R', 0 ≤ r → r < 1 → 4000 < R → R < R' → sj r R' ≠ sj r R) ∧ (∀ r r' R, 0 ≤ r → r < r' → r' < 1 → 4000 < R → sj r R ≠ sj r' R) ∧
    ∀ r : ℝ, 0 < r → r < 1 → Filter.Tendsto (sj r) Filter.atTop (nhds (0.25 / logb 10 (r / 3.7) ^ 2)) :=
  ⟨fun _ _ _ hr h1 hR l => (sj_pada hr h1 hR l).1.ne, fun r r' R hr l h1 hR => ((vmesno_obmocje one_pos one_pos one_pos).2 r r' R hr l h1 hR).ne, fun _ h h1 => sj_limita h h1⟩
example := And.intro (turbulentno_povzetek.1 0.001 5000 6000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (And.intro (turbulentno_povzetek.2.1 0.001 0.002 5000 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (turbulentno_povzetek.2.2 0.001 (by norm_num) (by norm_num)))

/-- Izgube zaporednih elementov z isto hitrostjo se seštejejo v (ΣK)ρv²/2.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#lokalna-povzetek
besedilo: »$\Delta p_\mathrm{lok} = K\rho v^2/2$.« -/
theorem lokalna_povzetek {n : ℕ} (K p : Fin n → ℝ) (ρ v : ℝ) (hρ : 0 < ρ) (hv : 0 < v) (h : ∀ j, K j = p j / (ρ * v ^ 2 / 2)) : (∀ j, p j = K j * ρ * v ^ 2 / 2) ∧ ∑ j, p j = (∑ j, K j) * ρ * v ^ 2 / 2 := by
  have k : ∀ j, p j = K j * ρ * v ^ 2 / 2 := fun j => by rw [h j]; field_simp
  exact ⟨k, by simp only [k, ← Finset.sum_div, ← Finset.sum_mul]⟩
example := lokalna_povzetek (![0.5, 0.9]) (![1000, 1800]) 1000 2 (by norm_num) (by norm_num) (by intro j; fin_cases j <;> norm_num)

/-- Sorazmernost s Q²/D⁵ (faktor ne vsebuje Q in D).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#sorazmernost-povzetek
besedilo: »Pri danem pretoku in stalnem $f$ je izguba zaradi trenja sorazmerna s $Q^2/D^5$.« -/
theorem sorazmernost_povzetek (f L ρ : ℝ) : ∃ k, k = 8 * f * L * ρ / π ^ 2 ∧ ∀ Q D, 0 < D → dw f L D ρ (hitr Q D) = k * (Q ^ 2 / D ^ 5) :=
  ⟨_, rfl, fun Q D hD => by rw [dwQ _ _ _ _ _ hD]; have := pi_pos.ne'; field_simp⟩
example := (sorazmernost_povzetek 0.02 10 1000).choose_spec.2 0.01 0.05 (by norm_num)

/-! ## Naloga 1: gasilski cevovod -/

/-- Prost iztok pod gladino na višini H: enak (zračni) tlak, mirujoča gladina, curek s hitrostjo v; enica je kinetična energija curka.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-enacba
besedilo: »Bernoullijeva enačba med gladino in curkom ($p_1 = p_2$, $v_1 \approx 0$): $H = \left(1 + f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, kjer je $H = 8{,}0\,\mathrm{m}$, enica pa je kinetična energija curka.« -/
theorem naloga_1_enacba {ρ g p v H z f L D K : ℝ} (hg : 0 < g) : Energija ρ g p 0 (z + H) p v z (g * 0) (g * 0) (g * ((f * (L / D) + K) * (v ^ 2 / (2 * g)))) ↔ H = (1 + f * (L / D) + K) * (v ^ 2 / (2 * g)) := by
  rw [posplosena_bernoullijeva hg, Hc, Hc]
  have e : (0 : ℝ) ^ 2 / (2 * g) = 0 := by simp
  rw [e]; constructor <;> intro h <;> linarith
example := naloga_1_enacba (ρ := 998) (g := 10) (p := 0) (v := 2) (H := 0.6) (z := 1) (f := 0.02) (L := 1) (D := 0.02) (K := 1) (by norm_num)

/-- Stalnice cevovoda.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-stalnice
besedilo: »$\dfrac{L}{D} = \dfrac{300}{0{,}150} = 2000$ in $1 + \sum K = 1 + 0{,}5 + 3{,}6 + 0{,}2 = 5{,}3$.« -/
theorem naloga_1_stalnice : 300 / 0.150 = (2000 : ℝ) ∧ 1 + (0.5 + 4 * 0.9 + 0.2) = (1 + 0.5 + 3.6 + 0.2 : ℝ) ∧ 1 + 0.5 + 3.6 + 0.2 = (5.3 : ℝ) := by norm_num

/-- Vrednost v popolnoma hrapavem območju, ki je tudi limita Swamee-Jainovega izraza za Re → ∞; ε/D = 0,15/150.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-zacetek
besedilo: »Začnemo v popolnoma hrapavem območju z $\varepsilon/D = 0{,}001$: $f_0 = \dfrac{0{,}25}{[\log_{10}(0{,}001/3{,}7)]^2} \approx 0{,}0196$.« -/
theorem naloga_1_zacetek : 0.15 / 150 = (0.001 : ℝ) ∧ |0.25 / logb 10 (0.001 / 3.7) ^ 2 - 0.0196| < 0.00005 ∧ Filter.Tendsto (sj 0.001) Filter.atTop (nhds (0.25 / logb 10 (0.001 / 3.7) ^ 2)) := by
  refine ⟨by norm_num, ?_, sj_limita (by norm_num) (by norm_num)⟩
  have l := log_meji (A := 0.001 / 3.7) (q := 127) (a := 453) (b := 454) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have := f_meji (by norm_num) l.1 l.2
  rw [abs_lt]; constructor
  · have := lt_trans (by norm_num : (0.01955 : ℝ) < _) this.1; linarith
  · have := this.2.trans (by norm_num : _ < (0.01965 : ℝ)); linarith

/-- pomozno -/
theorem fn_m {R : ℝ} : (281500 ≤ R → R ≤ 282500 → |sj 0.001 R - 0.0208| < 0.00005) ∧ (273500 ≤ R → R ≤ 274500 → |sj 0.001 R - 0.0208| < 0.00005) ∧ (547500 ≤ R → R ≤ 548500 → |sj 0.001 R - 0.0203| < 0.00005) := by
  refine ⟨fun h1 h2 => ?_, fun h1 h2 => ?_, fun h1 h2 => ?_⟩
  · have := sj_meji (r := 0.001) (P₁ := 80260) (P₂ := 80530) (q := 136) (a := 471) (b := 472) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor
    · have := lt_trans (by norm_num : (0.02075 : ℝ) < _) this.1; linarith
    · have := this.2.trans (by norm_num : _ < (0.02085 : ℝ)); linarith
  · have := sj_meji (r := 0.001) (P₁ := 78200) (P₂ := 78470) (q := 136) (a := 471) (b := 472) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor
    · have := lt_trans (by norm_num : (0.02075 : ℝ) < _) this.1; linarith
    · have := this.2.trans (by norm_num : _ < (0.02085 : ℝ)); linarith
  · have := sj_meji (r := 0.001) (P₁ := 146000) (P₂ := 146400) (q := 148) (a := 519) (b := 520) (by norm_num) (by norm_num) h1 h2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor
    · have := lt_trans (by norm_num : (0.02025 : ℝ) < _) this.1; linarith
    · have := this.2.trans (by norm_num : _ < (0.02035 : ℝ)); linarith

/-- Hitrost, ki pri danem f reši Bernoullijevo enačbo za H = 8 m. -/
noncomputable def vf (f : ℝ) : ℝ := √(2 * 9.81 * 8.0 / (f * 2000 + 5.3))
/-- pomozno -/
theorem vf_resi (f v : ℝ) (hf : 0 ≤ f) (hv : 0 ≤ v) : 8.0 = (1 + f * 2000 + 4.3) * (v ^ 2 / (2 * 9.81)) ↔ v = vf f := by
  have : 0 < f * 2000 + 5.3 := by positivity
  rw [vf, eq_comm (a := v), Real.sqrt_eq_iff_eq_sq (by positivity) hv, div_eq_iff this.ne']
  norm_num; constructor <;> intro h <;> linarith

/-- Prvi korak ponavljanja: hitrost je rešitev Bernoullijeve enačbe z f₀ = 0,0196, nato Re in nov f.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-prvi
besedilo: »Prvi približek: $v = \sqrt{\dfrac{2 \cdot 9{,}81 \cdot 8{,}0}{0{,}0196 \cdot 2000 + 5{,}3}}\,\mathrm{m/s} \approx 1{,}88\,\mathrm{m/s}$, $\mathrm{Re} \approx 2{,}82 \cdot 10^5$, nov $f \approx 0{,}0208$.« -/
theorem naloga_1_prvi : 8.0 = (1 + 0.0196 * 2000 + 4.3) * (vf 0.0196 ^ 2 / (2 * 9.81)) ∧ |vf 0.0196 - 1.88| < 0.005 ∧ |Rn (vf 0.0196) 0.150 (1.0 * 10⁻¹ ^ 6) - 2.82 * 10 ^ 5| < 500 ∧ |sj 0.001 (Rn (vf 0.0196) 0.150 (1.0 * 10⁻¹ ^ 6)) - 0.0208| < 0.00005 := by
  have k : |vf 0.0196 - 1.878| < 0.0005 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have j := abs_lt.1 k
  have r : 281600 < Rn (vf 0.0196) 0.150 (1.0 * 10⁻¹ ^ 6) ∧ Rn (vf 0.0196) 0.150 (1.0 * 10⁻¹ ^ 6) < 281800 := by unfold Rn; norm_num at j ⊢; constructor <;> linarith
  refine ⟨(vf_resi _ _ (by norm_num) (sqrt_nonneg _)).2 rfl, ?_, ?_, fn_m.1 (by linarith) (by linarith)⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Drugi korak: f se na štiri decimalke ne spremeni več.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-drugi
besedilo: »Drugi približek: $v = \sqrt{\dfrac{156{,}96}{0{,}0208 \cdot 2000 + 5{,}3}}\,\mathrm{m/s} \approx 1{,}83\,\mathrm{m/s}$, $\mathrm{Re} \approx 2{,}74 \cdot 10^5$, $f \approx 0{,}0208$. Vrednost se ne spremeni več.« -/
theorem naloga_1_drugi : 2 * 9.81 * 8.0 = (156.96 : ℝ) ∧ |vf 0.0208 - 1.83| < 0.005 ∧ |Rn (vf 0.0208) 0.150 (1.0 * 10⁻¹ ^ 6) - 2.74 * 10 ^ 5| < 500 ∧ |sj 0.001 (Rn (vf 0.0208) 0.150 (1.0 * 10⁻¹ ^ 6)) - 0.0208| < 0.00005 := by
  have k : |vf 0.0208 - 1.8294| < 0.0001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have j := abs_lt.1 k
  have r : 274380 < Rn (vf 0.0208) 0.150 (1.0 * 10⁻¹ ^ 6) ∧ Rn (vf 0.0208) 0.150 (1.0 * 10⁻¹ ^ 6) < 274430 := by unfold Rn; norm_num at j ⊢; constructor <;> linarith
  refine ⟨by norm_num, ?_, ?_, fn_m.2.1 (by linarith) (by linarith)⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Pretok pri hitrosti 1,828 m/s.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-pretok
besedilo: »$Q = \dfrac{\pi \cdot 0{,}150^2}{4} \cdot 1{,}828\,\mathrm{m^3/s} \approx 0{,}0323\,\mathrm{m^3/s}$, torej $32{,}3\,\mathrm{L/s}$.« -/
theorem naloga_1_pretok : |π * 0.150 ^ 2 / 4 * 1.828 - 0.0323| < 0.00005 ∧ |π * 0.150 ^ 2 / 4 * 1.828 * 1000 - 32.3| < 0.05 := by
  have := pi_meji; refine ⟨?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at this ⊢ <;> linarith

/-- Dvojni pretok pomeni dvojno hitrost.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-dvojni
besedilo: »Pri dvojnem pretoku je $v = 3{,}656\,\mathrm{m/s}$, $\mathrm{Re} \approx 5{,}48 \cdot 10^5$ in $f \approx 0{,}0203$.« -/
theorem naloga_1_dvojni : (∀ Q D : ℝ, hitr (2 * Q) D = 2 * hitr Q D) ∧ 2 * 1.828 = (3.656 : ℝ) ∧ |Rn 3.656 0.150 (1.0 * 10⁻¹ ^ 6) - 5.48 * 10 ^ 5| < 500 ∧ |sj 0.001 (Rn 3.656 0.150 (1.0 * 10⁻¹ ^ 6)) - 0.0203| < 0.00005 :=
  ⟨fun Q D => by unfold hitr; ring, by norm_num, by norm_num [Rn, abs_lt], fn_m.2.2 (by norm_num [Rn]) (by norm_num [Rn])⟩

/-- Potrebna višina.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-visina
besedilo: »$$\begin{aligned}&\left(0{,}0203 \cdot 2000 + 5{,}3\right) \cdot \dfrac{3{,}656^2}{2 \cdot 9{,}81}\,\mathrm{m} \\ &\quad \approx 31{,}3\,\mathrm{m}\end{aligned}$$« -/
theorem naloga_1_visina : |(0.0203 * 2000 + 5.3) * (3.656 ^ 2 / (2 * 9.81)) - (31.3 : ℝ)| < 0.05 := by norm_num [abs_lt]

/-- Črpalka doda, česar bazen ne: iz posplošene Bernoullijeve enačbe z H = 8 m.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-crpalka
besedilo: »Bazen prispeva $8{,}0\,\mathrm{m}$, črpalka preostanek: $h_\mathrm{č} \approx 23{,}3\,\mathrm{m}$.« -/
theorem naloga_1_crpalka {ρ g p v z h hc : ℝ} (hg : 0 < g) (e : Energija ρ g p 0 (z + 8.0) p v z (g * hc) (g * 0) (g * h)) (ht : |v ^ 2 / (2 * g) + h - 31.3| < 0.05) :
    hc = (v ^ 2 / (2 * g) + h) - 8.0 ∧ |hc - 23.3| < 0.05 := by
  have := (posplosena_bernoullijeva hg).1 e
  have s : (0 : ℝ) ^ 2 / (2 * g) = 0 := by simp
  rw [Hc, Hc, s] at this
  have k : hc = (v ^ 2 / (2 * g) + h) - 8.0 := by linarith
  refine ⟨k, ?_⟩
  rw [k, abs_lt] at *; constructor <;> norm_num at ht ⊢ <;> linarith
example := naloga_1_crpalka (ρ := 998) (g := 10) (p := 0) (v := 2) (z := 1) (h := 31.1) (hc := 23.3) (by norm_num) (by norm_num [Energija]) (by norm_num [abs_lt])

/-- Moč črpalke.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-1-moc
besedilo: »$$\begin{aligned}P &= \dfrac{998 \cdot 9{,}81 \cdot 0{,}0646 \cdot 23{,}3}{0{,}70}\,\mathrm{W} \\ &\approx 2{,}1 \cdot 10^4\,\mathrm{W}\end{aligned}$$« -/
theorem naloga_1_moc : |998 * 9.81 * 0.0646 * 23.3 / 0.70 - (2.1 * 10 ^ 4 : ℝ)| < 500 := by norm_num [abs_lt]

/-! ## Naloga 2 -/

/-- Trditev s koeficientom f = 8τ/(ρv²).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-trditev
besedilo: »$\Delta p_\mathrm{tr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$, kjer je $f = \dfrac{8\tau_\mathrm{s}}{\rho v^2}$.« -/
theorem naloga_2_trditev {ρ v D L τ p f : ℝ} (h : Razvit ρ v D L τ p) (hf : f = 8 * τ / (ρ * v ^ 2)) : p = f * (L / D) * (ρ * v ^ 2 / 2) := by rw [hf]; exact (darcy h).2.2
example := naloga_2_trditev razvit_zgled.1 rfl

/-- Iz ravnovesja sil.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-sile
besedilo: »vsota sil na vodoravni valj tekočine nič: $\Delta p_\mathrm{tr}\,\dfrac{\pi D^2}{4} = \tau_\mathrm{s}\pi D L$, torej $\Delta p_\mathrm{tr} = \dfrac{4\tau_\mathrm{s} L}{D}$.« -/
theorem naloga_2_sile (τ p D L : ℝ) (hD : 0 < D) : p * (π * D ^ 2 / 4) = τ * π * D * L ↔ p = 4 * τ * L / D := by
  have := pi_pos.ne'; have := hD.ne'
  constructor
  · intro h; field_simp at h ⊢; linarith
  · intro h; rw [h]; field_simp
example := naloga_2_sile 16 320 2 10 (by norm_num)

/-- Vstavljanje napetosti iz koeficienta.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-vstavimo
besedilo: »Vstavimo $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ in dobimo trditev.« -/
theorem naloga_2_vstavimo (ρ v D L τ p f : ℝ) (hp : p = 4 * τ * L / D) (ht : τ = f * ρ * v ^ 2 / 8) : p = f * (L / D) * (ρ * v ^ 2 / 2) := by rw [hp, ht]; ring
example := naloga_2_vstavimo 1000 1 2 10 16 320 0.128 (by norm_num) (by norm_num)

/-- Laminarni koeficient z obema zapisoma.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-laminarno
besedilo: »Laminarno velja še $\Delta p_\mathrm{tr} = \dfrac{32\mu L v}{D^2}$. Izenačimo in izrazimo: $f = \dfrac{64\mu}{\rho v D} = \dfrac{64}{\mathrm{Re}}$.« -/
theorem naloga_2_laminarno {ρ v D L τ p μ : ℝ} (h : Razvit ρ v D L τ p) (hm : 0 < μ) (l : HP μ L v D p) : p = 32 * μ * L * v / D ^ 2 ∧ fD ρ v τ = 64 * μ / (ρ * v * D) ∧ 64 * μ / (ρ * v * D) = 64 / Re ρ v D μ := by
  have e : 64 * μ / (ρ * v * D) = 64 / Re ρ v D μ := by unfold Re; rw [div_div_eq_mul_div]
  exact ⟨l, by rw [e]; exact lam h hm l, e⟩
example := naloga_2_laminarno razvit_zgled.1 (by norm_num) razvit_zgled.2

/-- Popolnoma hrapava cev: isti f, dvojni pretok, štirikratna izguba; sorazmerno s Q².
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-hrapava
besedilo: »$f$ je odvisen le od $\varepsilon/D$, ki se ne spremeni. Izguba je sorazmerna s $Q^2$ in se **početveri**.« -/
theorem naloga_2_hrapava (f L D ρ : ℝ) (hD : 0 < D) : (∀ Q k, dw f L D ρ (hitr (k * Q) D) = k ^ 2 * dw f L D ρ (hitr Q D)) ∧ ∀ Q, dw f L D ρ (hitr (2 * Q) D) = 4 * dw f L D ρ (hitr Q D) :=
  ⟨fun Q k => by rw [dwQ _ _ _ _ _ hD, dwQ _ _ _ _ _ hD]; ring, fun Q => by rw [dwQ _ _ _ _ _ hD, dwQ _ _ _ _ _ hD]; ring⟩
example := naloga_2_hrapava 0.02 10 0.05 1000 (by norm_num)

/-- Laminarna zmes: dvojni pretok, dvojna izguba, dokler velja Hagen-Poiseuillov zakon tudi pri novem pretoku; Re se podvoji.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-laminarna
besedilo: »$\Delta p_\mathrm{tr} \propto \mu L v/D^2$, torej se z dvojnim pretokom izguba **podvoji**, dokler je tudi pri novem pretoku $\mathrm{Re} < 2100$.« -/
theorem naloga_2_laminarna {ρ μ L D Q p p' : ℝ} (h : HP μ L (hitr Q D) D p) (h' : HP μ L (hitr (2 * Q) D) D p') :
    p' = 2 * p ∧ Re ρ (hitr (2 * Q) D) D μ = 2 * Re ρ (hitr Q D) D μ ∧ (Re ρ (hitr (2 * Q) D) D μ < 2100 ↔ Re ρ (hitr Q D) D μ < 1050) := by
  have r : Re ρ (hitr (2 * Q) D) D μ = 2 * Re ρ (hitr Q D) D μ := by unfold Re hitr; ring
  refine ⟨by rw [h, h']; unfold hitr; ring, r, ?_⟩
  rw [r]; constructor <;> intro k <;> linarith
example := naloga_2_laminarna (ρ := 1000) (μ := 4) (L := 10) (D := 2) (Q := 3) rfl rfl

/-- Trditev »vedno podvoji« ne velja: faktor je 2 v laminarnem toku, 4 pri stalnem f in manj kot 4 (a več kot 0) po Swamee-Jainu v vmesnem območju.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-2-odgovor
besedilo: »trditev v splošnem ne drži. Velja za laminarni tok, v hrapavi turbulentni cevi je faktor 4, v vmesnem turbulentnem območju pa nekaj manj kot 4.« -/
theorem naloga_2_odgovor {ρ μ L D Q : ℝ} (hρ : 0 < ρ) (hm : 0 < μ) (hL : 0 < L) (hD : 0 < D) (hQ : 0 < Q) :
    (dw (64 / Re ρ (hitr (2 * Q) D) D μ) L D ρ (hitr (2 * Q) D) = 2 * dw (64 / Re ρ (hitr Q D) D μ) L D ρ (hitr Q D)) ∧ (∀ f, dw f L D ρ (hitr (2 * Q) D) = 4 * dw f L D ρ (hitr Q D)) ∧
      ∀ r, 0 ≤ r → r < 1 → 4000 < Re ρ (hitr Q D) D μ → dw (sj r (Re ρ (hitr (2 * Q) D) D μ)) L D ρ (hitr (2 * Q) D) < 4 * dw (sj r (Re ρ (hitr Q D) D μ)) L D ρ (hitr Q D) := by
  have v0 : 0 < hitr Q D := by unfold hitr; have := pi_pos; positivity
  have r2 : Re ρ (hitr (2 * Q) D) D μ = 2 * Re ρ (hitr Q D) D μ := by unfold Re hitr; ring
  have r0 : 0 < Re ρ (hitr Q D) D μ := by unfold Re; positivity
  have q := fun f => (naloga_2_hrapava f L D ρ hD).2 Q
  refine ⟨?_, q, fun r hr h1 h => ?_⟩
  · rw [q, r2]; unfold dw; field_simp; norm_num
  · rw [q, r2]
    have := (sj_pada hr h1 h (by linarith : Re ρ (hitr Q D) D μ < 2 * Re ρ (hitr Q D) D μ)).1
    unfold dw; gcongr

/-- pomozno -/
theorem n2_re : 4000 < Re 1000 (hitr 0.005 0.05) 0.05 0.001 := by
  have := pi_meji
  have e : Re 1000 (hitr 0.005 0.05) 0.05 0.001 = 400000 / π := by unfold Re hitr; have := pi_pos.ne'; field_simp; norm_num
  rw [e, lt_div_iff₀ pi_pos]; linarith
example := (naloga_2_odgovor (ρ := 1000) (μ := 0.001) (L := 10) (D := 0.05) (Q := 0.005) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 0.001 (by norm_num) (by norm_num) n2_re

/-! ## Naloga 3 -/

/-- Kontinuiteta med presekoma s premeroma D₁ in D₂.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-kontinuiteta
besedilo: »$$\begin{aligned}v_2 &= v_1\left(\dfrac{D_1}{D_2}\right)^2 \\ &= 3{,}0 \cdot \left(\dfrac{50}{100}\right)^2\,\mathrm{m/s} \\ &= 0{,}75\,\mathrm{m/s}\end{aligned}$$« -/
theorem naloga_3_kontinuiteta : (∀ D₁ D₂ v₁ v₂ : ℝ, 0 < D₂ → (π * D₁ ^ 2 / 4 * v₁ = π * D₂ ^ 2 / 4 * v₂ ↔ v₂ = v₁ * (D₁ / D₂) ^ 2)) ∧ 3.0 * (50 / 100) ^ 2 = (0.75 : ℝ) := by
  refine ⟨fun D₁ D₂ v₁ v₂ h => ?_, by norm_num⟩
  have := pi_pos.ne'
  constructor
  · intro e; field_simp at e ⊢; linarith
  · rintro rfl; field_simp
example := naloga_3_kontinuiteta.1 50 100 3 0.75 (by norm_num)

/-- pomozno -/
theorem n3 {A₁ p₁ p₂ v₂ : ℝ} (h : Razsiritev 1000 A₁ (4 * A₁) 3.0 v₂ p₁ p₂) : v₂ = 0.75 := by
  have a := h.presek; have b := h.kontinuiteta
  exact mul_left_cancel₀ a.ne' (by rw [← b, show (3.0 : ℝ) = 4 * 0.75 by norm_num]; generalize (0.75 : ℝ) = w; ring)
/-- pomozno -/
theorem n3_zgled : Razsiritev 1000 1 (4 * 1) 3.0 0.75 0 1687.5 := by constructor <;> norm_num

/-- Izguba pri razširitvi na štirikratni presek (dvojni premer).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-izguba
besedilo: »$$\begin{aligned}\Delta p_\mathrm{lok} &= \dfrac{1000 \cdot (3{,}0 - 0{,}75)^2}{2}\,\mathrm{Pa} \\ &\approx 2531\,\mathrm{Pa}\end{aligned}$$« -/
theorem naloga_3_izguba {A₁ p₁ p₂ v₂ : ℝ} (h : Razsiritev 1000 A₁ (4 * A₁) 3.0 v₂ p₁ p₂) : razlika 1000 3.0 v₂ p₁ p₂ = 1000 * (3.0 - 0.75) ^ 2 / 2 ∧ |1000 * (3.0 - 0.75) ^ 2 / 2 - (2531 : ℝ)| < 0.5 := by
  rw [borda_carnot h, n3 h]; norm_num [abs_lt]
example := naloga_3_izguba n3_zgled

/-- Dvig tlaka brez izgube (Bernoullijeva enačba).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-brez
besedilo: »Brez izgube bi se tlak dvignil za $\dfrac{1000 \cdot (3{,}0^2 - 0{,}75^2)}{2}\,\mathrm{Pa} \approx 4219\,\mathrm{Pa}$, ker se tekočina upočasni.« -/
theorem naloga_3_brez {p₁ p₂ : ℝ} (h : razlika 1000 3.0 0.75 p₁ p₂ = 0) : p₂ - p₁ = 1000 * (3.0 ^ 2 - 0.75 ^ 2) / 2 ∧ |1000 * (3.0 ^ 2 - 0.75 ^ 2) / 2 - (4219 : ℝ)| < 0.5 := by
  refine ⟨by unfold razlika at h; linarith, by norm_num [abs_lt]⟩
example := naloga_3_brez (p₁ := 0) (p₂ := 4218.75) (by norm_num [razlika])

/-- Dejanski dvig tlaka z zaokroženima vrednostma in natančno 1687,5 Pa (zaokrožitev je na polovici, zato ≤).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-dvig
besedilo: »Dejanski dvig: $p_2 - p_1 = 4219 - 2531 = 1688\,\mathrm{Pa}$.« -/
theorem naloga_3_dvig {A₁ p₁ p₂ v₂ : ℝ} (h : Razsiritev 1000 A₁ (4 * A₁) 3.0 v₂ p₁ p₂) : p₂ - p₁ = 1000 * (3.0 ^ 2 - v₂ ^ 2) / 2 - razlika 1000 3.0 v₂ p₁ p₂ ∧ 4219 - 2531 = (1688 : ℝ) ∧ |p₂ - p₁ - 1688| ≤ 0.5 := by
  refine ⟨by unfold razlika; generalize (3.0 : ℝ) = w; ring, by norm_num, ?_⟩
  have := (razs h).2; rw [n3 h] at this
  have : p₂ - p₁ = 1687.5 := by norm_num at this ⊢; linarith
  rw [this]; norm_num [abs_le]
example := naloga_3_dvig n3_zgled

/-- Kontrola iz gibalne količine.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-kontrola
besedilo: »$$\begin{aligned}\rho v_2(v_1 - v_2) &= 1000 \cdot 0{,}75 \cdot 2{,}25\,\mathrm{Pa} \\ &= 1687{,}5\,\mathrm{Pa}\end{aligned}$$« -/
theorem naloga_3_kontrola {A₁ p₁ p₂ v₂ : ℝ} (h : Razsiritev 1000 A₁ (4 * A₁) 3.0 v₂ p₁ p₂) : p₂ - p₁ = 1000 * v₂ * (3.0 - v₂) ∧ 1000 * v₂ * (3.0 - v₂) = 1000 * 0.75 * 2.25 ∧ 1000 * 0.75 * 2.25 = (1687.5 : ℝ) := by
  refine ⟨by linarith [(razs h).2], by rw [n3 h]; norm_num, by norm_num⟩
example := naloga_3_kontrola n3_zgled

/-- Tlak naraste, celotni tlak p + ρv²/2 pa pade za izgubo.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#naloga-3-odgovor
besedilo: »tlak res naraste za okoli $1{,}69\,\mathrm{kPa}$, kljub temu se izgubi $2{,}53\,\mathrm{kPa}$. Sklep je napačen: izgubo kaže celotni tlak $p + \rho v^2/2$, ne statični tlak na manometru.« -/
theorem naloga_3_odgovor {A₁ p₁ p₂ v₂ : ℝ} (h : Razsiritev 1000 A₁ (4 * A₁) 3.0 v₂ p₁ p₂) : p₁ < p₂ ∧ |(p₂ - p₁) / 1000 - 1.69| < 0.005 ∧ |razlika 1000 3.0 v₂ p₁ p₂ / 1000 - 2.53| < 0.005 ∧
    p₂ + 1000 * v₂ ^ 2 / 2 < p₁ + 1000 * 3.0 ^ 2 / 2 := by
  have e : p₂ - p₁ = 1687.5 := by have := (naloga_3_kontrola h); linarith [this.1, this.2.1, this.2.2]
  have l := naloga_3_izguba h
  have k : razlika 1000 3.0 v₂ p₁ p₂ = 2531.25 := by rw [l.1]; norm_num
  refine ⟨by norm_num at e; linarith, by rw [e]; norm_num [abs_lt], by rw [k]; norm_num [abs_lt], ?_⟩
  unfold razlika at k; norm_num at k ⊢; linarith
example := naloga_3_odgovor n3_zgled

/-! ## Korak za korakom: uganka z začetka -/

/-- Hitrost pri 5 L/s in premeru D. -/
noncomputable def vU (D : ℝ) : ℝ := hitr 0.005 D
/-- Izguba tlaka v 100 m cevi s hrapavostjo 0,05 mm (r = relativna hrapavost) za vodo. -/
noncomputable def dU (D r : ℝ) : ℝ := dw (sj r (Re 998 (vU D) D 0.0010)) 100 D 998 (vU D)

/-- pomozno -/
theorem vU_m : (2.54647 < vU 0.050 ∧ vU 0.050 < 2.54648) ∧ 0.636619 < vU 0.100 ∧ vU 0.100 < 0.63662 := by
  have p := pi_pos.ne'
  have a : vU 0.050 = 8 / π := by unfold vU hitr; field_simp; norm_num
  have b : vU 0.100 = 2 / π := by unfold vU hitr; field_simp; norm_num
  rw [a, b]
  have x := cpi (c := 8) (by norm_num); have y := cpi (c := 2) (by norm_num)
  exact ⟨⟨lt_trans (by norm_num) x.1, x.2.trans (by norm_num)⟩, lt_trans (by norm_num) y.1, y.2.trans (by norm_num)⟩
/-- pomozno -/
theorem RU_m : (127040 < Re 998 (vU 0.050) 0.050 0.0010 ∧ Re 998 (vU 0.050) 0.050 0.0010 < 127080) ∧ 63500 < Re 998 (vU 0.100) 0.100 0.0010 ∧ Re 998 (vU 0.100) 0.100 0.0010 < 63560 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := vU_m
  unfold Re; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num at * <;> linarith
/-- pomozno -/
theorem fU_m : (0.021869 < sj 0.001 (Re 998 (vU 0.050) 0.050 0.0010) ∧ sj 0.001 (Re 998 (vU 0.050) 0.050 0.0010) < 0.021894) ∧
    0.02175 < sj 0.0005 (Re 998 (vU 0.100) 0.100 0.0010) ∧ sj 0.0005 (Re 998 (vU 0.100) 0.100 0.0010) < 0.02178 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := RU_m
  have x := sj_meji (r := 0.001) (P₁ := 39220) (P₂ := 39240) (q := 406) (a := 1372) (b := 1373) (by norm_num) (by norm_num) a.le b.le (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have z := sj_meji (r := 0.001) (P₁ := 39220) (P₂ := 39240) (q := 21) (a := 70) (b := 71) (by norm_num) (by norm_num) a.le b.le (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have y := sj_meji (r := 0.0005) (P₁ := 21010) (P₂ := 21040) (q := 433) (a := 1467) (b := 1468) (by norm_num) (by norm_num) c.le d.le (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨⟨lt_trans (by norm_num) z.1, x.2.trans (by norm_num)⟩, lt_trans (by norm_num) y.1, y.2.trans (by norm_num)⟩
/-- pomozno -/
theorem dU_m : (141510 < dU 0.050 0.001 ∧ dU 0.050 0.001 < 141700) ∧ 4398 < dU 0.100 0.0005 ∧ dU 0.100 0.0005 < 4405 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := fU_m
  have x := kv (by norm_num) vU_m.1.1 vU_m.1.2; have y := kv (by norm_num) vU_m.2.1 vU_m.2.2
  have p := pr (a := 43.738) (b := 43.788) (c := 3235.7) (d := 3235.8) (x := sj 0.001 (Re 998 (vU 0.050) 0.050 0.0010) * (100 / 0.050)) (y := 998 * vU 0.050 ^ 2 / 2) (by norm_num) (by norm_num at a ⊢; linarith) (by norm_num at b ⊢; linarith)
    (by norm_num) (by norm_num at x ⊢; linarith) (by norm_num at x ⊢; linarith)
  have q := pr (a := 21.75) (b := 21.78) (c := 202.23) (d := 202.24) (x := sj 0.0005 (Re 998 (vU 0.100) 0.100 0.0010) * (100 / 0.100)) (y := 998 * vU 0.100 ^ 2 / 2) (by norm_num) (by norm_num at c ⊢; linarith) (by norm_num at d ⊢; linarith)
    (by norm_num) (by norm_num at y ⊢; linarith) (by norm_num at y ⊢; linarith)
  unfold dU dw
  exact ⟨⟨lt_trans (by norm_num) p.1, p.2.trans (by norm_num)⟩, lt_trans (by norm_num) q.1, q.2.trans (by norm_num)⟩

/-- Moč trenja QΔp v obeh ceveh in njuno razmerje.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#uganka
besedilo: »v tanjši cevi gre za trenje okoli $708\,\mathrm{W}$, v debelejši okoli $22\,\mathrm{W}$. Razmerje je približno **32**.« -/
theorem uganka : |0.005 * dU 0.050 0.001 - 708| < 1 ∧ |0.005 * dU 0.100 0.0005 - 22| < 0.5 ∧ |dU 0.050 0.001 / dU 0.100 0.0005 - 32| < 0.5 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := dU_m
  refine ⟨?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · rw [abs_lt]; constructor
    · have : 31.5 < dU 0.050 0.001 / dU 0.100 0.0005 := by rw [lt_div_iff₀ (by linarith)]; norm_num; linarith
      linarith
    · have : dU 0.050 0.001 / dU 0.100 0.0005 < 32.5 := by rw [div_lt_iff₀ (by linarith)]; norm_num; linarith
      linarith

/-- Hitrost v tanjši cevi.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-hitrost
besedilo: »$$v = \dfrac{4 \cdot 0{,}005}{\pi \cdot 0{,}050^2}\,\mathrm{m/s} \approx 2{,}55\,\mathrm{m/s}$$« -/
theorem korak_hitrost : vU 0.050 = 4 * 0.005 / (π * 0.050 ^ 2) ∧ |vU 0.050 - 2.55| < 0.005 := by
  have := vU_m.1; refine ⟨rfl, ?_⟩; rw [abs_lt]; constructor <;> linarith

/-- Režim.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-rezim
besedilo: »$\mathrm{Re} = \dfrac{998 \cdot 2{,}546 \cdot 0{,}050}{0{,}0010} \approx 1{,}27 \cdot 10^5$, turbulentno.« -/
theorem korak_rezim : |998 * 2.546 * 0.050 / 0.0010 - (1.27 * 10 ^ 5 : ℝ)| < 500 ∧ |Re 998 (vU 0.050) 0.050 0.0010 - 1.27 * 10 ^ 5| < 500 ∧ 4000 < Re 998 (vU 0.050) 0.050 0.0010 := by
  have := RU_m.1; refine ⟨by norm_num [abs_lt], ?_, by linarith⟩; rw [abs_lt]; constructor <;> linarith

/-- Koeficient trenja.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-koeficient
besedilo: »$\varepsilon/D = 0{,}001$ in $f \approx 0{,}0219$.« -/
theorem korak_koeficient : 0.05 / 50 = (0.001 : ℝ) ∧ |sj 0.001 (Re 998 (vU 0.050) 0.050 0.0010) - 0.0219| < 0.00005 := by
  have := fU_m.1; refine ⟨by norm_num, ?_⟩; rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith

/-- Izguba tlaka.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-izguba
besedilo: »$$\Delta p_\mathrm{tr} = 0{,}0219 \cdot 2000 \cdot \dfrac{998 \cdot 2{,}546^2}{2}\,\mathrm{Pa} \approx 1{,}42 \cdot 10^5\,\mathrm{Pa}$$« -/
theorem korak_izguba : |0.0219 * 2000 * (998 * 2.546 ^ 2 / 2) - (1.42 * 10 ^ 5 : ℝ)| < 500 ∧ |dU 0.050 0.001 - 1.42 * 10 ^ 5| < 500 := by
  have := dU_m.1; refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> linarith

/-- Moč.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-moc
besedilo: »$$Q\,\Delta p_\mathrm{tr} = 0{,}005 \cdot 1{,}416 \cdot 10^5\,\mathrm{W} \approx 708\,\mathrm{W}$$« -/
theorem korak_moc : 0.005 * (1.416 * 10 ^ 5) = (708 : ℝ) ∧ |0.005 * dU 0.050 0.001 - 708| < 1 := by
  exact ⟨by norm_num, uganka.1⟩

/-- Debelejša cev.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#korak-debelejsa
besedilo: »hitrost je štirikrat manjša ($0{,}637\,\mathrm{m/s}$), Re dvakrat manjši, $f \approx 0{,}0218$ skoraj enak. Dobiš $\Delta p_\mathrm{tr} \approx 4{,}40\,\mathrm{kPa}$ in $22\,\mathrm{W}$« -/
theorem korak_debelejsa : vU 0.050 = 4 * vU 0.100 ∧ |vU 0.100 - 0.637| < 0.0005 ∧ Re 998 (vU 0.050) 0.050 0.0010 = 2 * Re 998 (vU 0.100) 0.100 0.0010 ∧ |sj 0.0005 (Re 998 (vU 0.100) 0.100 0.0010) - 0.0218| ≤ 0.00005 ∧
    |dU 0.100 0.0005 / 1000 - 4.40| ≤ 0.005 ∧ |0.005 * dU 0.100 0.0005 - 22| < 0.5 := by
  have e : vU 0.050 = 4 * vU 0.100 := by unfold vU hitr; have := pi_pos.ne'; field_simp; norm_num
  have v := vU_m.2; have f := fU_m.2; have d := dU_m.2
  refine ⟨e, ?_, by rw [e]; unfold Re; ring, ?_, ?_, uganka.2.1⟩
  · rw [abs_lt]; constructor <;> norm_num at v ⊢ <;> linarith
  · rw [abs_le]; constructor <;> norm_num at f ⊢ <;> linarith
  · rw [abs_le]; constructor <;> norm_num <;> linarith

/-! ## Bolj natančno -/

/-- Laminarni profil v okrogli cevi s povprečno hitrostjo v. -/
noncomputable def profil (v R r : ℝ) : ℝ := 2 * v * (1 - r ^ 2 / R ^ 2)

/-- Povprečje po preseku je v, povprečje kubov hitrosti pa 2v³ (α = 2), torej ni enako kubu povprečja.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kineticni-clen
besedilo: »v laminarnem toku v okrogli cevi je $\alpha = 2$.« -/
theorem kineticni_clen (v R : ℝ) (hv : 0 < v) (hR : 0 < R) : (∫ r in 0..R, profil v R r * (2 * π * r)) / (π * R ^ 2) = v ∧ (∫ r in 0..R, profil v R r ^ 3 * (2 * π * r)) / (π * R ^ 2) = 2 * v ^ 3 ∧ 2 * v ^ 3 ≠ v ^ 3 := by
  have hp := pi_pos.ne'; have h0 := hR.ne'
  have d : ∀ r, HasDerivAt (fun r : ℝ => 1 - r ^ 2 / R ^ 2) (-(2 * r / R ^ 2)) r := fun r => by
    simpa using ((hasDerivAt_pow 2 r).div_const (R ^ 2)).const_sub 1
  have a : ∫ r in 0..R, profil v R r * (2 * π * r) = π * R ^ 2 * v := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun r => -(π * R ^ 2 * v) * (1 - r ^ 2 / R ^ 2) ^ 2)
      (fun r _ => (((d r).pow 2).const_mul (-(π * R ^ 2 * v))).congr_deriv (by unfold profil; norm_num; field_simp)) (Continuous.intervalIntegrable (by unfold profil; fun_prop) _ _)]
    field_simp; ring
  have b : ∫ r in 0..R, profil v R r ^ 3 * (2 * π * r) = π * R ^ 2 * (2 * v ^ 3) := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun r => -(2 * π * R ^ 2 * v ^ 3) * (1 - r ^ 2 / R ^ 2) ^ 4)
      (fun r _ => (((d r).pow 4).const_mul (-(2 * π * R ^ 2 * v ^ 3))).congr_deriv (by unfold profil; norm_num; field_simp; ring)) (Continuous.intervalIntegrable (by unfold profil; fun_prop) _ _)]
    field_simp; ring
  exact ⟨by rw [a]; field_simp, by rw [b]; field_simp, by have := pow_pos hv 3; linarith⟩
example := kineticni_clen 1.5 0.02 (by norm_num) (by norm_num)

/-- Laminarni tok med širokima vzporednima ploščama z razmikom s: μu'' = −p/L in u = 0 na obeh ploščah. Hidravlični premer 4A/O pravokotnika b × s gre za b → ∞ proti 2s; z njim je koeficient f v
Darcy-Weisbachovi enačbi enak 96/Re.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#sirok-kanal
besedilo: »za širok raven kanal je na primer 96.« -/
theorem sirok_kanal {μ p L s ρ v f : ℝ} {u w : ℝ → ℝ} (hm : 0 < μ) (hp : 0 < p) (hL : 0 < L) (hs : 0 < s) (hρ : 0 < ρ) (hu : ∀ y, HasDerivAt u (w y) y) (hw : ∀ y, HasDerivAt w (-(p / L) / μ) y) (h0 : u 0 = 0) (h1 : u s = 0)
    (hv : v = (∫ y in 0..s, u y) / s) (hf : p = dw f L (2 * s) ρ v) : f = 96 / Re ρ v (2 * s) μ ∧ Filter.Tendsto (fun b : ℝ => 4 * (b * s) / (2 * (b + s))) Filter.atTop (nhds (2 * s)) := by
  constructor
  · have k1 : ∀ y, w y = w 0 - p / L / μ * y := fun y => by
      have := stalna (f := fun y => w y + p / L / μ * y) (fun t => ((hw t).add ((hasDerivAt_id' t).const_mul (p / L / μ))).congr_deriv (by ring)) y 0
      linarith
    have k2 : ∀ y, u y = w 0 * y - p / L / μ * y ^ 2 / 2 := fun y => by
      have := stalna (f := fun y => u y - (w 0 * y - p / L / μ / 2 * y ^ 2)) (fun t => ((hu t).sub (((hasDerivAt_id' t).const_mul (w 0)).sub ((hasDerivAt_pow 2 t).const_mul (p / L / μ / 2)))).congr_deriv (by rw [k1 t]; norm_num; ring)) y 0
      rw [h0] at this; linarith
    have k3 : w 0 = p / L / μ * s / 2 := by
      have := k2 s; rw [h1] at this
      exact mul_right_cancel₀ hs.ne' (by linarith)
    have k4 : ∫ y in 0..s, u y = p / L / μ * s ^ 3 / 12 := by
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun y => p / L / μ * s / 4 * y ^ 2 - p / L / μ / 6 * y ^ 3)
        (fun y _ => (((hasDerivAt_pow 2 y).const_mul (p / L / μ * s / 4)).sub ((hasDerivAt_pow 3 y).const_mul (p / L / μ / 6))).congr_deriv (by rw [k2 y, k3]; norm_num; ring))
        ((continuous_iff_continuousAt.2 fun y => (hu y).continuousAt).intervalIntegrable _ _)]
      ring
    have vv : v = p * s ^ 2 / (12 * μ * L) := by rw [hv, k4]; field_simp
    have v0 : 0 < v := by rw [vv]; positivity
    have pp : p = 12 * μ * L * v / s ^ 2 := by rw [vv]; field_simp
    have e : 12 * μ * L * v / s ^ 2 = dw f L (2 * s) ρ v := by rw [← pp]; exact hf
    unfold dw at e; unfold Re
    field_simp at e ⊢; linarith
  · have : Filter.Tendsto (fun b : ℝ => 2 * s - 2 * s ^ 2 / (b + s)) Filter.atTop (nhds (2 * s - 0)) :=
      tendsto_const_nhds.sub ((Filter.tendsto_atTop_add_const_right _ s Filter.tendsto_id).const_div_atTop (2 * s ^ 2))
    rw [sub_zero] at this
    refine this.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop 0] with b hb
    have : b + s ≠ 0 := by positivity
    field_simp; ring

/-- pomozno -/
theorem kanal_i : ∫ y in (0 : ℝ)..1, (6 * y - 6 * y ^ 2) = 1 := by
  rw [intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _)]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_id, integral_pow]; norm_num
example := sirok_kanal (μ := 1) (p := 12) (L := 1) (s := 1) (ρ := 1) (v := 1) (f := 48) (u := fun y => 6 * y - 6 * y ^ 2) (w := fun y => 6 - 12 * y) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (fun y => (((hasDerivAt_id' y).const_mul 6).sub ((hasDerivAt_pow 2 y).const_mul 6)).congr_deriv (by norm_num; ring)) (fun y => (((hasDerivAt_id' y).const_mul 12).const_sub 6).congr_deriv (by norm_num))
  (by norm_num) (by norm_num) (by rw [kanal_i]; norm_num) (by norm_num [dw])

/-! ## Preveri se -/

/-- V laminarni formuli hrapavosti ni: dve cevi z istim Re imata ob poljubnih stenah isti f.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-hrapavost
besedilo: »V laminarnem je $f = 64/\mathrm{Re}$, v tej formuli hrapavosti ni.« -/
theorem kviz_hrapavost {ρ v D L τ τ' p p' μ : ℝ} (hm : 0 < μ) (h : Razvit ρ v D L τ p) (l : HP μ L v D p) (h' : Razvit ρ v D L τ' p') (l' : HP μ L v D p') : fD ρ v τ = 64 / Re ρ v D μ ∧ fD ρ v τ' = fD ρ v τ :=
  ⟨lam h hm l, by rw [lam h hm l, lam h' hm l']⟩
example := kviz_hrapavost (by norm_num) razvit_zgled.1 razvit_zgled.2 razvit_zgled.1 razvit_zgled.2

/-- Enačba velja za vsak polno razvit tok (ravnovesje sil), tudi če Hagen-Poiseuillov zakon ne velja; če velja, je f = 64/Re.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-oba-rezima
besedilo: »Enačba sledi iz ravnovesja sil in velja za oba režima. V laminarnem toku je $f = 64/\mathrm{Re}$.« -/
theorem kviz_oba_rezima {ρ v D L τ p : ℝ} (h : Razvit ρ v D L τ p) : p = dw (fD ρ v τ) L D ρ v ∧ ∀ μ, 0 < μ → HP μ L v D p → fD ρ v τ = 64 / Re ρ v D μ := ⟨(darcy h).2.2, fun _ hm l => lam h hm l⟩
example := (kviz_oba_rezima razvit_zgled.1).2 4 (by norm_num) razvit_zgled.2

/-- Swamee-Jainov f s hitrostjo pada, a izguba (ki vsebuje v²) pri stalnem f raste.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-pada
besedilo: »Izguba raste zaradi $v^2$. Sam $f$ s hitrostjo pada ali v hrapavem območju ostane stalen.« -/
theorem kviz_pada {ρ D μ L : ℝ} (hρ : 0 < ρ) (hD : 0 < D) (hm : 0 < μ) (hL : 0 < L) : (∀ r v v', 0 ≤ r → r < 1 → 4000 < Re ρ v D μ → v < v' → sj r (Re ρ v' D μ) < sj r (Re ρ v D μ)) ∧
    ∀ f v v', 0 < f → 0 < v → v < v' → dw f L D ρ v < dw f L D ρ v' :=
  ⟨(vmesno_obmocje hρ hD hm).1, fun f v v' hf hv l => by unfold dw; gcongr⟩
example := And.intro ((kviz_pada (ρ := 1000) (D := 0.05) (μ := 0.001) (L := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 0.001 1 2 (by norm_num) (by norm_num) (by norm_num [Re]) (by norm_num))
  ((kviz_pada (ρ := 1000) (D := 0.05) (μ := 0.001) (L := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 0.02 1 2 (by norm_num) (by norm_num) (by norm_num))

/-- Brez polovice dobiš 112,5 kPa, dvakrat preveč.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-polovica
besedilo: »Pozabil si na polovico v dinamičnem tlaku $\rho v^2/2$.« -/
theorem kviz_polovica : 0.020 * (250 / 0.100) * (1000 * 1.5 ^ 2) / 1000 = (112.5 : ℝ) ∧ dw 0.020 250 0.100 1000 1.5 / 1000 = 56.25 := by norm_num [dw]

/-- S četrtino koeficienta dobiš 14,06 kPa.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-cetrtina
besedilo: »Računal si s četrtino, kot da bi bil podan Fanningov koeficient. V tej enačbi je $f$ Darcyjev.« -/
theorem kviz_cetrtina : |dw (0.020 / 4) 250 0.100 1000 1.5 / 1000 - 14.06| < 0.005 ∧ dw (0.020 / 4) 250 0.100 1000 1.5 = dw 0.020 250 0.100 1000 1.5 / 4 := by norm_num [dw, abs_lt]

/-- Brez kvadrata hitrosti dobiš 37,5 kPa.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kvadrat
besedilo: »Hitrosti nisi kvadriral.« -/
theorem kviz_kvadrat : 0.020 * (250 / 0.100) * (1000 * 1.5 / 2) / 1000 = (37.5 : ℝ) ∧ dw 0.020 250 0.100 1000 1.5 / 1000 ≠ 37.5 := by norm_num [dw]

/-- Pravi izid.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-izguba
besedilo: »$\Delta p_\mathrm{tr} = 0{,}020 \cdot \dfrac{250}{0{,}100} \cdot \dfrac{1000 \cdot 1{,}5^2}{2}\,\mathrm{Pa} = 56\,250\,\mathrm{Pa} \approx 56\,\mathrm{kPa}$.« -/
theorem kviz_izguba : dw 0.020 250 0.100 1000 1.5 = 0.020 * (250 / 0.100) * (1000 * 1.5 ^ 2 / 2) ∧ 0.020 * (250 / 0.100) * (1000 * 1.5 ^ 2 / 2) = (56250 : ℝ) ∧ |56250 / 1000 - (56 : ℝ)| < 0.5 := by norm_num [dw, abs_lt]

/-- Hitrost in Re iz študentovih korakov 1 in 2 (pretok 2,0 L/s, premer 40 mm).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-koraka
besedilo: »$\mathrm{Re} = vD/\nu$ je izračunan prav.« -/
theorem kviz_koraka : |hitr 0.0020 0.040 - 1.59| < 0.005 ∧ |Rn (hitr 0.0020 0.040) 0.040 (1.0 * 10⁻¹ ^ 6) - 63700| < 50 ∧ 4000 < Rn (hitr 0.0020 0.040) 0.040 (1.0 * 10⁻¹ ^ 6) := by
  have e : hitr 0.0020 0.040 = 5 / π := by unfold hitr; have := pi_pos.ne'; field_simp; norm_num
  have x := cpi (c := 5) (by norm_num)
  have a : 1.591549 < 5 / π := lt_trans (by norm_num) x.1
  have b : 5 / π < 1.59155 := x.2.trans (by norm_num)
  rw [e]; unfold Rn
  refine ⟨?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num at a b ⊢ <;> linarith
  · rw [abs_lt]; constructor <;> norm_num at a b ⊢ <;> linarith
  · norm_num at a b ⊢; linarith

/-- pomozno -/
theorem g7 : 0.0195 < sj 0 63700 ∧ sj 0 63700 < 0.0205 := by
  have := sj_meji (r := 0) (R := 63700) (R₁ := 63700) (R₂ := 63700) (P₁ := 21070) (P₂ := 21080) (q := 14) (a := 49) (b := 50) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨lt_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩

/-- Študentov f = 64/Re je 19- do 21-krat premajhen glede na Swamee-Jaina za gladko cev.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-premajhen
besedilo: »Dobljeni $f$ je skoraj dvajsetkrat premajhen« -/
theorem kviz_premajhen : |64 / 63700 - (0.0010 : ℝ)| < 0.00005 ∧ 19 < sj 0 63700 / (64 / 63700) ∧ sj 0 63700 / (64 / 63700) < 21 := by
  have := g7; refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> norm_num at this ⊢ <;> linarith

/-- Blasiusova in Swamee-Jainova vrednost pri Re = 63 700.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-gladka
besedilo: »Pri $\mathrm{Re} \approx 63\,700$ za gladko cev velja Blasius ali Swamee-Jain, ki da $f \approx 0{,}020$.« -/
theorem kviz_gladka : |blasius 63700 - 0.020| < 0.0005 ∧ |sj 0 63700 - 0.020| < 0.0005 := by
  have a := g7
  have b := bl_m (R := 63700) (a := 15.88) (b := 15.89) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b1 := lt_trans (by norm_num : (0.0198 : ℝ) < _) b.1; have b2 := b.2.trans (by norm_num : _ < (0.02 : ℝ))
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Premica A(Q) = 4Q (sorazmernost s pretokom, laminarno).
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-premica
besedilo: »A je premica, kar pomeni sorazmernost s $Q$, torej laminarni tok.« -/
theorem kviz_premica : (∀ k Q : ℝ, 4 * (k * Q) = k * (4 * Q)) ∧ ∀ μ L D : ℝ, 0 < D → ∃ c, ∀ Q p, HP μ L (hitr Q D) D p → p = c * Q := by
  refine ⟨fun _ _ => by ring, fun μ L D hD => ⟨32 * μ * L * (4 / (π * D ^ 2)) / D ^ 2, fun Q p h => by rw [h, hitr]; ring⟩⟩
example := (kviz_premica.2 4 10 2 (by norm_num)).choose_spec 3 _ rfl

/-- Vrednosti krivulje B(Q) = 2Q² na grafu.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-graf
besedilo: »Z grafa preberi $2\,\mathrm{kPa}$ pri $1\,\mathrm{L/s}$ in $18\,\mathrm{kPa}$ pri $3\,\mathrm{L/s}$; razmerje je 9.« -/
theorem kviz_graf (B : ℝ → ℝ) (h : ∀ Q, B Q = 2 * Q ^ 2) : B 1 = 2 ∧ B 3 = 18 ∧ B 3 / B 1 = 9 := by rw [h, h]; norm_num
example := kviz_graf (fun Q => 2 * Q ^ 2) (fun _ => rfl)

/-- Stalen f: izguba je sorazmerna s Q², pri trikratnem pretoku devetkratna.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kvadratna
besedilo: »V popolnoma hrapavem območju je $f$ stalen in $\Delta p \propto Q^2$: $18/2 = 9 = 3^2$. Premica A ustreza Hagen-Poiseuillovemu zakonu.« -/
theorem kviz_kvadratna (f L D ρ Q : ℝ) (hD : 0 < D) : dw f L D ρ (hitr (3 * Q) D) = 3 ^ 2 * dw f L D ρ (hitr Q D) ∧ (18 / 2 : ℝ) = 9 ∧ (9 : ℝ) = 3 ^ 2 :=
  ⟨(naloga_2_hrapava f L D ρ hD).1 Q 3, by norm_num, by norm_num⟩
example := kviz_kvadratna 0.02 10 0.05 1000 0.01 (by norm_num)

/-- pomozno -/
theorem kamen {f L ρ Q : ℝ} (hf : 0 < f) (hL : 0 < L) (hρ : 0 < ρ) (hQ : 0 < Q) : dw f L 0.016 ρ (hitr Q 0.016) / dw f L 0.020 ρ (hitr Q 0.020) = (20 / 16) ^ 5 := by
  rw [dwQ _ _ _ _ _ (by norm_num), dwQ _ _ _ _ _ (by norm_num)]; have := pi_pos.ne'; field_simp; norm_num

/-- Samo L/D: 1,25, premalo.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kamen-1
besedilo: »Upošteval si le $L/D$. Pri istem pretoku se poveča tudi hitrost.« -/
theorem kviz_kamen_1 (f L ρ v : ℝ) (hf : 0 < f) (hL : 0 < L) (hρ : 0 < ρ) (hv : 0 < v) : dw f L 0.016 ρ v / dw f L 0.020 ρ v = 1.25 ∧ ∀ Q, 0 < Q → hitr Q 0.020 < hitr Q 0.016 := by
  refine ⟨by unfold dw; field_simp; norm_num, fun Q hQ => ?_⟩
  have := pi_pos; unfold hitr; gcongr; norm_num
example := kviz_kamen_1 0.02 10 1000 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje hitrosti.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kamen-2
besedilo: »To je razmerje hitrosti. V izgubi je hitrost na kvadrat, zraven pride še $1/D$.« -/
theorem kviz_kamen_2 (Q : ℝ) (hQ : 0 < Q) : hitr Q 0.016 / hitr Q 0.020 = (20 / 16) ^ 2 ∧ |(20 / 16) ^ 2 - (1.56 : ℝ)| < 0.005 ∧ (20 / 16 : ℝ) ^ 5 = ((20 / 16) ^ 2) ^ 2 * (20 / 16) := by
  refine ⟨by unfold hitr; have := pi_pos.ne'; field_simp; norm_num, by norm_num [abs_lt], by norm_num⟩
example := kviz_kamen_2 0.001 (by norm_num)

/-- Razmerje kvadratov hitrosti.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kamen-3
besedilo: »To je razmerje kvadratov hitrosti; pozabil si še na $D$ v razmerju $L/D$.« -/
theorem kviz_kamen_3 (Q : ℝ) (hQ : 0 < Q) : hitr Q 0.016 ^ 2 / hitr Q 0.020 ^ 2 = (20 / 16) ^ 4 ∧ |(20 / 16) ^ 4 - (2.44 : ℝ)| < 0.005 ∧ (20 / 16 : ℝ) ^ 4 ≠ (20 / 16) ^ 5 := by
  refine ⟨by rw [← div_pow, (kviz_kamen_2 Q hQ).1]; norm_num, by norm_num [abs_lt], by norm_num⟩
example := kviz_kamen_3 0.001 (by norm_num)

/-- Razmerje izgub pri istem pretoku in f.
trditev: UNI-ULFKKT-KI1/tlacne-izgube-v-ceveh#kviz-kamen
besedilo: »$\Delta p_\mathrm{tr} \propto D^{-5}$, zato je razmerje $(20/16)^5 = 1{,}25^5 \approx 3{,}05$« -/
theorem kviz_kamen {f L ρ Q : ℝ} (hf : 0 < f) (hL : 0 < L) (hρ : 0 < ρ) (hQ : 0 < Q) : (∀ D, 0 < D → dw f L D ρ (hitr Q D) = 8 * f * L * ρ * Q ^ 2 / π ^ 2 * (1 / D ^ 5)) ∧
    dw f L 0.016 ρ (hitr Q 0.016) / dw f L 0.020 ρ (hitr Q 0.020) = (20 / 16) ^ 5 ∧ (20 / 16 : ℝ) ^ 5 = 1.25 ^ 5 ∧ |1.25 ^ 5 - (3.05 : ℝ)| < 0.005 := by
  refine ⟨fun D hD => ?_, kamen hf hL hρ hQ, by norm_num, by norm_num [abs_lt]⟩
  rw [dwQ _ _ _ _ _ hD]; have := pi_pos.ne'; field_simp
example := kviz_kamen (f := 0.02) (L := 10) (ρ := 1000) (Q := 0.001) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_KI1.TlacneIzgubeVCeveh
