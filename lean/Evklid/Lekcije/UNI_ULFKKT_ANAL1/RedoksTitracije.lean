/-
vir: content/lessons/UNI-ULFKKT-ANAL1/redoks-titracije.md
sha256: f8c231f9d8203c17af2239b51a12dccaee47a82c97f99a6ffd715ddf01deeb85
Model: potenciali so realna števila v V, koncentracije v mol/L, prostornine v mL, množine v mmol, mase v mg (mmol · g/mol), masne koncentracije v mg/L; enote so izpuščene. `lg` je log₁₀.
Predpostavke (zakoni in podatki lekcije): Nernstova enačba (`Ner E° z q = E° + 0,0592/z · log q` pri 25 °C; faktor 0,0592 je zaokrožen RT ln 10/F, dokazano z R = 8,314, F = 96 485, T = 298,15 K),
v ravnotežju sta potenciala obeh parov enaka, oddani elektroni so enaki sprejetim, reakcije potečejo popolnoma. Števila izmenjanih elektronov in koeficienti reakcij niso privzeti: sledijo iz ohranitve
atomov in naboja (`Urejena`). Aktivnosti so nadomeščene s koncentracijami. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta (pri 1,105 ≈ 1,11 natanko pol enote, zato ≤); »=« pri
zaokroženih vrednostih enako. Kjer lekcija računa z vmesnimi zaokroženimi vrednostmi, je izid dokazan iz podatkov naloge.
Ni v Leanu: definicija oksidanta in reducenta, katere reakcije potečejo (izkustvo), hitrost in avtokataliza, izbira kisline (HCl, HNO₃), indikatorji, škrob in barve, shranjevanje raztopin, vzorčenje
(mehurček zraka), oblika krivulje in velikost preskoka, vrednosti E° in topnost kisika, razlage o jezeru in algah, uporaba v stroki, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 1000

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL1.RedoksTitracije

local notation "lg" => Real.logb 10

/-- pomozno -/
theorem lg_deset {x : ℝ} (hx : 0 < x) (y : ℝ) : lg x = y ↔ x = (10 : ℝ) ^ y := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hx, eq_comm]

/-- pomozno -/
theorem lg_iz (y : ℝ) : lg ((10 : ℝ) ^ y) = y := (lg_deset (by positivity) y).2 rfl

/-! ## Ohranitev atomov in naboja -/

/-- Elementi lekcije in naboj q. -/
inductive El | H | O | C | S | I | Mn | Fe | Ca | q
  deriving DecidableEq

/-- Delec (molekula, ion, elektron): seznam atomov s številom, naboj pa kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa oziroma skupni naboj (`q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Elektron. -/
def el : Delec := [(.q, -1)]
/-- Voda. -/
def H2O : Delec := [(.H, 2), (.O, 1)]
/-- Vodikov ion. -/
def Hp : Delec := [(.H, 1), (.q, 1)]
/-- Permanganatni ion. -/
def MnO4 : Delec := [(.Mn, 1), (.O, 4), (.q, -1)]
/-- Enoatomni ion elementa x z nabojem z. -/
def ion (x : El) (z : ℤ) : Delec := [(x, 1), (.q, z)]
/-- Oksalatni ion. -/
def C2O4 : Delec := [(.C, 2), (.O, 4), (.q, -2)]
/-- Ogljikov dioksid. -/
def CO2 : Delec := [(.C, 1), (.O, 2)]
/-- Jod. -/
def I2 : Delec := [(.I, 2)]
/-- Tiosulfatni ion. -/
def S2O3 : Delec := [(.S, 2), (.O, 3), (.q, -2)]
/-- Tetrationatni ion. -/
def S4O6 : Delec := [(.S, 4), (.O, 6), (.q, -2)]
/-- Jodatni ion. -/
def IO3 : Delec := [(.I, 1), (.O, 3), (.q, -1)]
/-- Kisik. -/
def O2 : Delec := [(.O, 2)]
/-- Manganov hidroksid Mn(OH)ₙ. -/
def MnOH (n : ℤ) : Delec := [(.Mn, 1), (.O, n), (.H, n)]
/-- Kalcijev oksalat. -/
def CaC2O4 : Delec := [(.Ca, 1), (.C, 2), (.O, 4)]
/-- Kalcijev karbonat. -/
def CaCO3 : Delec := [(.Ca, 1), (.C, 1), (.O, 3)]

/-- Polreakcija permanganata: iz ohranitve atomov in naboja sledijo koeficienti 8, 5 in 4.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#polreakcija-mn
besedilo: »$$\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$$« -/
theorem polreakcija_mn (a z b : ℤ) : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)] ↔ a = 8 ∧ z = 5 ∧ b = 4 := by
  constructor
  · intro h; have h1 := h .O; have h2 := h .H; have h3 := h .q
    simp [skupaj, MnO4, Hp, el, ion, H2O] at h1 h2 h3; omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- Polreakcija železa: en elektron.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#polreakcija-fe
besedilo: »$$\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$$« -/
theorem polreakcija_fe (z : ℤ) : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z, el)] ↔ z = 1 := by
  constructor
  · intro h; have h3 := h .q; simp [skupaj, el, ion] at h3; omega
  · rintro rfl e; cases e <;> rfl

/-- pomozno -/
theorem polreakcija_ox (x z : ℤ) : Urejena [(1, C2O4)] [(x, CO2), (z, el)] ↔ x = 2 ∧ z = 2 := by
  constructor
  · intro h; have h1 := h .C; have h3 := h .q; simp [skupaj, C2O4, CO2, el] at h1 h3; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Celotna reakcija permanganata z železom: pri enem MnO₄⁻ so koeficienti natanko 5, 8, 1, 5, 4.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#reakcija-fe
besedilo: »$$\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$$« -/
theorem reakcija_fe (a b c d f : ℤ) : Urejena [(1, MnO4), (a, ion .Fe 2), (b, Hp)] [(c, ion .Mn 2), (d, ion .Fe 3), (f, H2O)] ↔ a = 5 ∧ b = 8 ∧ c = 1 ∧ d = 5 ∧ f = 4 := by
  constructor
  · intro h; have h1 := h .O; have h2 := h .H; have h3 := h .q; have h4 := h .Mn; have h5 := h .Fe
    simp [skupaj, MnO4, Hp, ion, H2O] at h1 h2 h3 h4 h5; omega
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- Pravilo za ekvivalentno točko: a delcev reducenta (vsak odda z_red) in b delcev oksidanta (vsak sprejme z_ox) se pokrije natanko, ko je a z_red = b z_ox; množini aξ in bξ
zato ustrezata z_red n(red) = z_ox n(ox) in v ravno tem razmerju tudi reagirata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#pravilo-ep
besedilo: »$$z_\mathrm{red}\,n(\text{reducent}) = z_\mathrm{ox}\,n(\text{oksidant}).$$« -/
theorem pravilo_ep (zr zo a b nr no ξ : ℝ) (hr : 0 < zr) (hb : 0 < b) (hξ : 0 < ξ) (h1 : nr = a * ξ) (h2 : no = b * ξ) :
    (a * zr = b * zo ↔ zr * nr = zo * no) ∧ (zr * nr = zo * no ↔ nr / no = zo / zr) := by
  have hn : 0 < no := by rw [h2]; positivity
  constructor
  · rw [h1, h2]; constructor
    · intro h; linear_combination ξ * h
    · intro h; exact mul_right_cancel₀ hξ.ne' (by linear_combination h)
  · rw [div_eq_div_iff hn.ne' hr.ne', mul_comm nr zr]

example := pravilo_ep 1 5 5 1 10 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem fe_mn {a z b z' : ℤ} {nFe nMn : ℝ} (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)])
    (e : z' * nFe = z * nMn) : nFe = 5 * nMn := by
  have h := ((polreakcija_mn a z b).1 u).2.1; have h' := (polreakcija_fe z').1 u'
  rw [h, h'] at e; push_cast at e; linarith

/-- pomozno -/
theorem uMn : Urejena [(1, MnO4), (8, Hp), (5, el)] [(1, ion .Mn 2), (4, H2O)] := (polreakcija_mn 8 5 4).2 ⟨rfl, rfl, rfl⟩
/-- pomozno -/
theorem uFe : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (1, el)] := (polreakcija_fe 1).2 rfl

/-- Lukov račun z razmerjem 1 : 1 da natanko petino prave množine železa.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#luka
besedilo: »vsi njegovi rezultati za železo prišli petkrat premajhni« -/
theorem luka (nFe nMn nLuka : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * nMn) (h : nLuka = nMn) : nFe = 5 * nLuka := by rw [h]; exact fe_mn uMn uFe e

example := luka 5 1 1 (by norm_num) rfl

/-- Iz polreakcij in enakosti elektronov: n(Fe²⁺) = 5 n(MnO₄⁻).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#fe-pet-mn
besedilo: »$n(\mathrm{Fe^{2+}}) = 5\,n(\mathrm{MnO_4^-})$.« -/
theorem fe_pet_mn (a z b z' : ℤ) (nFe nMn : ℝ) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)])
    (e : z' * nFe = z * nMn) : nFe = 5 * nMn := fe_mn u u' e

example := fe_pet_mn 8 5 4 1 5 1 uMn uFe (by norm_num)

/-- Pravilo elektronov za železo in permanganat: števili elektronov sta 1 in 5.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#fe-elektroni
besedilo: »Za železo in permanganat: $1 \cdot n(\mathrm{Fe^{2+}}) = 5 \cdot n(\mathrm{MnO_4^-})$.« -/
theorem fe_elektroni (a z b z' : ℤ) (nFe nMn : ℝ) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)]) :
    (z' * nFe = z * nMn ↔ 1 * nFe = 5 * nMn) := by
  rw [((polreakcija_mn a z b).1 u).2.1, (polreakcija_fe z').1 u']; push_cast; rfl

example := fe_elektroni 8 5 4 1 5 1 uMn uFe

/-- Permanganat in oksalat reagirata 2 : 5: dva permanganata sprejmeta 10 elektronov, pet oksalatov jih odda 10; pri koeficientu 2 so vsi drugi koeficienti določeni.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#premisli-oksalat
besedilo: »$2 : 5$. Dva permanganata sprejmeta $10$ elektronov, pet oksalatov jih odda prav toliko: $\mathrm{2\,MnO_4^- + 5\,C_2O_4^{2-} + 16\,H^+ \rightarrow 2\,Mn^{2+} + 10\,CO_2 + 8\,H_2O}$.« -/
theorem premisli_oksalat (b c d f g : ℤ) : (∀ a x z x' z' : ℤ, Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (x, H2O)] → Urejena [(1, C2O4)] [(x', CO2), (z', el)] → 2 * z = 10 ∧ 5 * z' = 10) ∧
    (Urejena [(2, MnO4), (b, C2O4), (c, Hp)] [(d, ion .Mn 2), (f, CO2), (g, H2O)] ↔ b = 5 ∧ c = 16 ∧ d = 2 ∧ f = 10 ∧ g = 8) := by
  refine ⟨fun a x z x' z' u u' => ?_, fun h => ?_, ?_⟩
  · have := ((polreakcija_mn a z x).1 u).2.1; have := ((polreakcija_ox x' z').1 u').2; omega
  · have h1 := h .O; have h2 := h .H; have h3 := h .q; have h4 := h .Mn; have h5 := h .C
    simp [skupaj, MnO4, Hp, ion, H2O, C2O4, CO2] at h1 h2 h3 h4 h5; omega
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ e; cases e <;> rfl

example := (premisli_oksalat 5 16 2 10 8).1 8 4 5 2 2 uMn ((polreakcija_ox 2 2).2 ⟨rfl, rfl⟩)

/-! ## Nernstova enačba -/

/-- Henderson-Hasselbalchova enačba iz izraza Kₐ = [H⁺][A⁻]/[HA].
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#hh
besedilo: »$$\mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$$« -/
theorem hh (K h a ha : ℝ) (h0 : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : -lg h = -lg K + lg (a / ha) := by
  rw [e, mul_div_assoc, Real.logb_mul h0.ne' (by positivity)]; ring

example := hh 1 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- Nernstova enačba pri 25 °C za polreakcijo z z elektroni in reakcijskim količnikom q = [ox]/[red]. -/
noncomputable def Ner (E0 z q : ℝ) : ℝ := E0 + 0.0592 / z * lg q

/-- Nernstova enačba enolično poveže potencial in razmerje oblik: E = E° + 0,0592/n · log([ox]/[red]) natanko tedaj, ko je [ox]/[red] = 10^(n(E − E°)/0,0592).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#nernst
besedilo: »$$E = E^\circ + \frac{0{,}0592\ \mathrm{V}}{n}\log\frac{[\mathrm{ox}]}{[\mathrm{red}]}$$« -/
theorem nernst (E E0 n ox red : ℝ) (hn : 0 < n) (h1 : 0 < ox) (h2 : 0 < red) :
    E = E0 + 0.0592 / n * lg (ox / red) ↔ ox / red = (10 : ℝ) ^ (n * (E - E0) / 0.0592) := by
  rw [← lg_deset (div_pos h1 h2), eq_div_iff (by norm_num)]
  constructor <;> intro h
  · rw [h]; field_simp; ring
  · field_simp; linarith

example := nernst 1 1 1 1 1 one_pos one_pos one_pos

/-- Spodnja in zgornja meja za ln 10 iz celih potenc števila e.
pomozno -/
theorem ln10 : 2.3025 < Real.log 10 ∧ Real.log 10 < 2.3035 := by
  constructor
  · have k : Real.exp 1 ^ 274 < (10 : ℝ) ^ 119 :=
      lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le 274) (by rw [show 274 = 2 * 137 from rfl, pow_mul]; norm_num)
    have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) 274) k
    rw [Real.log_pow, Real.log_pow, Real.log_exp] at k2; norm_num at k2 ⊢; linarith
  · have k : (10 : ℝ) ^ 33 < Real.exp 1 ^ 76 := lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 76)
    have k2 := Real.log_lt_log (by positivity) k
    rw [Real.log_pow, Real.log_pow, Real.log_exp] at k2; norm_num at k2 ⊢; linarith

/-- Prehod z naravnega na desetiški logaritem (za vse pozitivne aktivnosti in vsak n ≠ 0) in vrednost RT ln 10/F pri 25 °C, zaokrožena 0,0592 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#nernst-faktor
besedilo: »Potem je $E = E^\circ + \dfrac{RT}{nF}\ln\dfrac{a_\mathrm{ox}}{a_\mathrm{red}}$; pri $25\,^\circ\mathrm{C}$ je $\dfrac{RT\ln 10}{F} = 0{,}0592\ \mathrm{V}$« -/
theorem nernst_faktor (E E0 R T n F ox red : ℝ) (e : E = E0 + R * T / (n * F) * Real.log (ox / red)) :
    E = E0 + R * T * Real.log 10 / F / n * lg (ox / red) ∧ |8.314 * 298.15 * Real.log 10 / 96485 - 0.0592| < 0.00005 := by
  have := ln10
  have l : Real.log 10 ≠ 0 := by linarith [this.1]
  constructor
  · rw [e, Real.logb]
    have : R * T / (n * F) = R * T / F / n := by rw [div_div, mul_comm F n]
    rw [this]
    have h : R * T * Real.log 10 / F / n * (Real.log (ox / red) / Real.log 10) = R * T / F / n * Real.log (ox / red) * (Real.log 10 / Real.log 10) := by ring
    rw [h, div_self l, mul_one]
  · rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := nernst_faktor 1 1 1 1 1 1 1 1 (by norm_num)

/-- Potencial permanganata: vsaka enota pH (−log[H⁺]) ga zniža za 8 · 0,0592/5 V, to je okoli 0,095 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#nernst-ph
besedilo: »npr. $E = E^\circ + \dfrac{0{,}0592\ \mathrm{V}}{5}\log\dfrac{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}{[\mathrm{Mn^{2+}}]}$. Potencial permanganata je zato močno odvisen od kislosti« -/
theorem nernst_ph (E0 mno4 mn h : ℝ) (h1 : 0 < mno4) (h2 : 0 < mn) (h3 : 0 < h) :
    Ner E0 5 (mno4 * h ^ 8 / mn) = Ner E0 5 (mno4 / mn) - 8 * 0.0592 / 5 * (-lg h) ∧ |(8 * 0.0592 / 5 : ℝ) - 0.095| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  unfold Ner
  rw [mul_div_right_comm, Real.logb_mul (by positivity) (by positivity), Real.logb_pow]; push_cast; ring

example := nernst_ph 1 1 1 1 one_pos one_pos one_pos

/-- Pri polovični titraciji kisline je pH = pKₐ, pri polovični oksidaciji železa (in samo tedaj) pa E = E° = 0,77 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#polovica
besedilo: »Pri polovični titraciji kisline velja $\mathrm{pH} = \mathrm{p}K_a$. Pri polovični oksidaciji železa je $[\mathrm{Fe^{3+}}] = [\mathrm{Fe^{2+}}]$, logaritem je $0$ in $E = E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = 0{,}77\ \mathrm{V}$« -/
theorem polovica (fe3 fe2 K h a : ℝ) (h1 : 0 < fe3) (h2 : 0 < fe2) (ha : 0 < a) (e : K = h * a / a) :
    -lg h = -lg K ∧ (fe3 = fe2 ↔ Ner 0.77 1 (fe3 / fe2) = 0.77) ∧ lg 1 = 0 := by
  refine ⟨by rw [e, mul_div_assoc, div_self ha.ne', mul_one], ?_, Real.logb_one⟩
  have p := div_pos h1 h2
  rw [Ner, add_eq_left, mul_eq_zero, or_iff_right (by norm_num), lg_deset p, Real.rpow_zero, div_eq_one_iff_eq h2.ne']

example := polovica 1 1 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- pomozno -/
theorem ep_splosno {E E1 E2 z1 z2 ox1 red1 ox2 red2 : ℝ} (hz1 : 0 < z1) (hz2 : 0 < z2) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2)
    (e1 : E = Ner E1 z1 (ox1 / red1)) (e2 : E = Ner E2 z2 (ox2 / red2)) (s1 : z1 * ox1 = z2 * red2) (s2 : z1 * red1 = z2 * ox2) : E = (z1 * E1 + z2 * E2) / (z1 + z2) := by
  have q : ox1 / red1 * (ox2 / red2) = 1 := by
    rw [div_mul_div_comm, div_eq_one_iff_eq (by positivity)]
    exact mul_left_cancel₀ (mul_pos hz1 hz2).ne' (by linear_combination z2 * ox2 * s1 - z2 * red2 * s2)
  have l : lg (ox1 / red1) + lg (ox2 / red2) = 0 := by rw [← Real.logb_mul (by positivity) (by positivity), q, Real.logb_one]
  have a1 : z1 * E = z1 * E1 + 0.0592 * lg (ox1 / red1) := by rw [e1, Ner]; field_simp
  have a2 : z2 * E = z2 * E2 + 0.0592 * lg (ox2 / red2) := by rw [e2, Ner]; field_simp
  rw [eq_div_iff (by positivity)]; linear_combination a1 + a2 + 0.0592 * l

/-- Potencial v EP pri [H⁺] = 1: skupno železa je petkrat toliko kot mangana (EP) in vsak Mn²⁺ je oksidiral pet Fe²⁺ (elektroni); iz enakih potencialov obeh parov sledi tehtano povprečje, okoli 1,39 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#potencial-ep
besedilo: »*Izrek:* pri titraciji $\mathrm{Fe^{2+}}$ s $\mathrm{MnO_4^-}$ pri $[\mathrm{H^+}] = 1\ \mathrm{mol/L}$ je $E_\mathrm{EP} = \dfrac{1 \cdot E^\circ_\mathrm{Fe} + 5 \cdot E^\circ_\mathrm{Mn}}{6}$. *Dokaz:* med titracijo sta oba para v ravnotežju, zato ima raztopina en sam potencial. Zapišemo $E = E^\circ_\mathrm{Fe} + 0{,}0592\log\dfrac{[\mathrm{Fe^{3+}}]}{[\mathrm{Fe^{2+}}]}$ in $5E = 5E^\circ_\mathrm{Mn} + 0{,}0592\log\dfrac{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}{[\mathrm{Mn^{2+}}]}$ ter enačbi seštejemo. V EP je po stehiometriji $[\mathrm{Fe^{3+}}] = 5[\mathrm{Mn^{2+}}]$ in $[\mathrm{Fe^{2+}}] = 5[\mathrm{MnO_4^-}]$, zato je argument skupnega logaritma $[\mathrm{H^+}]^8 = 1$ in $6E = E^\circ_\mathrm{Fe} + 5E^\circ_\mathrm{Mn}$. Številsko: $E_\mathrm{EP} = (0{,}77 + 5 \cdot 1{,}51)/6\ \mathrm{V} \approx 1{,}39\ \mathrm{V}$« -/
theorem potencial_ep (E EFe EMn fe3 fe2 mno4 mn h : ℝ) (h1 : 0 < fe3) (h2 : 0 < fe2) (h3 : 0 < mno4) (h4 : 0 < mn) (hh : h = 1)
    (e1 : E = EFe + 0.0592 * lg (fe3 / fe2)) (e2 : E = Ner EMn 5 (mno4 * h ^ 8 / mn)) (el : fe3 = 5 * mn) (ep : fe3 + fe2 = 5 * (mno4 + mn)) :
    fe2 = 5 * mno4 ∧ fe3 / fe2 * (mno4 * h ^ 8 / mn) = 1 ∧ 6 * E = EFe + 5 * EMn ∧ E = (1 * EFe + 5 * EMn) / 6 ∧ |((0.77 + 5 * 1.51) / 6 : ℝ) - 1.39| < 0.005 := by
  have s : fe2 = 5 * mno4 := by linarith
  have a1 : E = Ner EFe 1 (fe3 / fe2) := by rw [e1, Ner, div_one]
  have a2 : E = Ner EMn 5 (mno4 / mn) := by rw [e2, hh, one_pow, mul_one]
  have k := ep_splosno (z1 := 1) (z2 := 5) one_pos (by norm_num) h1 h2 h3 h4 a1 a2 (by rw [el]; ring) (by rw [s]; ring)
  refine ⟨s, by rw [s, el, hh]; field_simp, by rw [k]; ring, by rw [k]; ring, by norm_num [abs_lt]⟩

example := potencial_ep 1 1 1 5 5 1 1 1 (by norm_num) (by norm_num) one_pos one_pos rfl (by norm_num) (by norm_num [Ner]) (by norm_num) (by norm_num)

/-- Splošno: prvi par izmenja z₁, drugi z₂ elektronov (druge zvrsti pri 1 mol/L, enaka koeficienta ox in red); v EP je z₁[ox₁] = z₂[red₂] in z₁[red₁] = z₂[ox₂].
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#potencial-ep-splosno
besedilo: »če prvi par izmenja $z_1$, drugi $z_2$ elektronov, je $E_\mathrm{EP} = \dfrac{z_1E^\circ_1 + z_2E^\circ_2}{z_1 + z_2}$« -/
theorem potencial_ep_splosno (E E1 E2 z1 z2 ox1 red1 ox2 red2 : ℝ) (hz1 : 0 < z1) (hz2 : 0 < z2) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2)
    (e1 : E = Ner E1 z1 (ox1 / red1)) (e2 : E = Ner E2 z2 (ox2 / red2)) (s1 : z1 * ox1 = z2 * red2) (s2 : z1 * red1 = z2 * ox2) : E = (z1 * E1 + z2 * E2) / (z1 + z2) :=
  ep_splosno hz1 hz2 h1 h2 h3 h4 e1 e2 s1 s2

example := potencial_ep_splosno 1 1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos (by norm_num [Ner]) (by norm_num [Ner]) rfl rfl

/-- Ravnotežna konstanta reakcije MnO₄⁻ + 8 H⁺ + 5 Fe²⁺ → Mn²⁺ + 5 Fe³⁺ + 4 H₂O iz enakosti potencialov; log K = 5 · 0,74/0,0592 = 62,5, torej K > 10⁶².
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#ravnotezna-konstanta
besedilo: »**Ravnotežna konstanta.** Ko izenačimo potenciala obeh parov v ravnotežju in pomnožimo s $5$, dobimo $\dfrac{5(E^\circ_\mathrm{Mn} - E^\circ_\mathrm{Fe})}{0{,}0592\ \mathrm{V}} = \log\dfrac{[\mathrm{Mn^{2+}}][\mathrm{Fe^{3+}}]^5}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8[\mathrm{Fe^{2+}}]^5} = \log K$. V splošnem je $\log K = \dfrac{z\,\Delta E^\circ}{0{,}0592\ \mathrm{V}}$, kjer je $z$ skupno število izmenjanih elektronov. Za permanganat in železo je $\log K = 5 \cdot 0{,}74/0{,}0592 = 62{,}5$: reakcija poteče praktično do konca.« -/
theorem ravnotezna_konstanta (EFe EMn fe3 fe2 mno4 mn h : ℝ) (h1 : 0 < fe3) (h2 : 0 < fe2) (h3 : 0 < mno4) (h4 : 0 < mn) (h5 : 0 < h)
    (e : Ner EFe 1 (fe3 / fe2) = Ner EMn 5 (mno4 * h ^ 8 / mn)) :
    5 * (EMn - EFe) / 0.0592 = lg (mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) ∧
      (EFe = 0.77 → EMn = 1.51 → lg (mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) = 5 * 0.74 / 0.0592 ∧ (5 * 0.74 / 0.0592 : ℝ) = 62.5 ∧ (10 : ℝ) ^ (62 : ℝ) < mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) := by
  have p : 0 < mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5) := by positivity
  have q : lg (mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) = 5 * lg (fe3 / fe2) - lg (mno4 * h ^ 8 / mn) := by
    have : mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5) = (fe3 / fe2) ^ 5 / (mno4 * h ^ 8 / mn) := by field_simp
    rw [this, Real.logb_div (by positivity) (by positivity), Real.logb_pow]; push_cast; ring
  have a : 5 * (EMn - EFe) / 0.0592 = lg (mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) := by
    unfold Ner at e; rw [q, div_eq_iff (by norm_num)]; linarith
  refine ⟨a, fun i j => ?_⟩
  rw [i, j] at a
  have b : lg (mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)) = 62.5 := by rw [← a]; norm_num
  exact ⟨by rw [b]; norm_num, by norm_num, (Real.lt_logb_iff_rpow_lt (by norm_num) p).1 (by rw [b]; norm_num)⟩

example := ravnotezna_konstanta 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos (by norm_num [Ner])

/-! ## Jodometrija in Winkler -/

/-- pomozno -/
theorem tio (s t w : ℤ) : Urejena [(1, I2), (s, S2O3)] [(t, ion .I (-1)), (w, S4O6)] ↔ s = 2 ∧ t = 2 ∧ w = 1 := by
  constructor
  · intro h; have h1 := h .I; have h2 := h .S; have h3 := h .O; have h4 := h .q
    simp [skupaj, I2, S2O3, S4O6, ion] at h1 h2 h3 h4; omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- V premalo kislem nastane MnO₂: pri tem mangan sprejme natanko 3 elektrone namesto 5 (reakcija sama je izkustvo).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#mangan-dioksid
besedilo: »nastaja rjav $\mathrm{MnO_2}$ in elektronov je samo 3« -/
theorem mangan_dioksid (a z b : ℤ) : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, [(.Mn, 1), (.O, 2)]), (b, H2O)] ↔ a = 4 ∧ z = 3 ∧ b = 2 := by
  constructor
  · intro h; have h1 := h .O; have h2 := h .H; have h3 := h .q
    simp [skupaj, MnO4, Hp, el, H2O] at h1 h2 h3; omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- Reakcija joda s tiosulfatom: koeficienti so določeni.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#jod-tiosulfat
besedilo: »$$\mathrm{I_2 + 2\,S_2O_3^{2-} \rightarrow 2\,I^- + S_4O_6^{2-}}$$« -/
theorem jod_tiosulfat (s t w : ℤ) : Urejena [(1, I2), (s, S2O3)] [(t, ion .I (-1)), (w, S4O6)] ↔ s = 2 ∧ t = 2 ∧ w = 1 := tio s t w

/-- Jodat in jodid v kislem: pri enem IO₃⁻ nastanejo natanko trije I₂.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#jodat
besedilo: »$\mathrm{IO_3^- + 5\,I^- + 6\,H^+ \rightarrow 3\,I_2 + 3\,H_2O}$.« -/
theorem jodat (a b c d : ℤ) : Urejena [(1, IO3), (a, ion .I (-1)), (b, Hp)] [(c, I2), (d, H2O)] ↔ a = 5 ∧ b = 6 ∧ c = 3 ∧ d = 3 := by
  constructor
  · intro h; have h1 := h .I; have h2 := h .H; have h3 := h .O; have h4 := h .q
    simp [skupaj, IO3, Hp, I2, H2O, ion] at h1 h2 h3 h4; omega
  · rintro ⟨rfl, rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- pomozno -/
theorem w1 (a b c : ℤ) : Urejena [(a, MnOH 2), (1, O2), (b, H2O)] [(c, MnOH 3)] ↔ a = 4 ∧ b = 2 ∧ c = 4 := by
  constructor
  · intro h; have h1 := h .Mn; have h2 := h .H; have h3 := h .O
    simp [skupaj, MnOH, O2, H2O] at h1 h2 h3; omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- pomozno -/
theorem w2 (a b c d f : ℤ) : Urejena [(a, MnOH 3), (b, ion .I (-1)), (c, Hp)] [(d, ion .Mn 2), (1, I2), (f, H2O)] ↔ a = 2 ∧ b = 2 ∧ c = 6 ∧ d = 2 ∧ f = 6 := by
  constructor
  · intro h; have h1 := h .Mn; have h2 := h .H; have h3 := h .O; have h4 := h .I; have h5 := h .q
    simp [skupaj, MnOH, Hp, H2O, I2, ion] at h1 h2 h3 h4 h5; omega
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- Winklerjeva veriga z obsegi reakcij: O₂ oksidira Mn(OH)₂ (enačba lekcije, pomnožena z 2), ves Mn(OH)₃ sprosti jod, ves jod porabi tiosulfat. Koeficienti so spremenljivke, določene z ohranitvijo. -/
structure Winkler (nO nI nS : ℝ) : Prop where
  veriga : ∃ (a b c a' b' c' d' f' s t w : ℤ) (nMn : ℝ), Urejena [(a, MnOH 2), (1, O2), (b, H2O)] [(c, MnOH 3)] ∧
    Urejena [(a', MnOH 3), (b', ion .I (-1)), (c', Hp)] [(d', ion .Mn 2), (1, I2), (f', H2O)] ∧ Urejena [(1, I2), (s, S2O3)] [(t, ion .I (-1)), (w, S4O6)] ∧
    nMn = c * nO ∧ nMn = a' * nI ∧ nS = s * nI

/-- pomozno -/
theorem Winkler.stiri {nO nI nS : ℝ} (w : Winkler nO nI nS) : nI = 2 * nO ∧ nS = 2 * nI ∧ nS = 4 * nO := by
  obtain ⟨a, b, c, a', b', c', d', f', s, t, w', nMn, u1, u2, u3, e1, e2, e3⟩ := w.veriga
  have h1 := ((w1 a b c).1 u1).2.2; have h2 := ((w2 a' b' c' d' f').1 u2).1; have h3 := ((tio s t w').1 u3).1
  rw [h1] at e1; rw [h2] at e2; rw [h3] at e3; push_cast at e1 e2 e3
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- pomozno -/
theorem wPrica (n : ℝ) : Winkler n (2 * n) (4 * n) :=
  ⟨4, 2, 4, 2, 2, 6, 2, 6, 2, 2, 1, 4 * n, (w1 _ _ _).2 (by norm_num), (w2 _ _ _ _ _).2 (by norm_num), (tio _ _ _).2 (by norm_num), by push_cast; ring, by push_cast; ring, by push_cast; ring⟩

/-- Pol mola O₂ da 1 mol I₂ in ta porabi 2 mol tiosulfata; splošno n(S₂O₃²⁻) = 4 n(O₂).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#winkler
besedilo: »Pol mola $\mathrm{O_2}$ da en mol $\mathrm{I_2}$, ta pa porabi dva mola tiosulfata. Torej je $n(\mathrm{S_2O_3^{2-}}) = 4\,n(\mathrm{O_2})$.« -/
theorem winkler (nO nI nS : ℝ) (w : Winkler nO nI nS) : (nO = 1 / 2 → nI = 1 ∧ nS = 2) ∧ nS = 4 * nO := by
  obtain ⟨a, b, c⟩ := w.stiri
  exact ⟨fun h => ⟨by rw [a, h]; norm_num, by rw [c, h]; norm_num⟩, c⟩

example := (winkler _ _ _ (wPrica (1 / 2))).1 rfl

/-! ## Primer 1: železo v limonitu -/

/-- Obrazca za množino in masni delež železa.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-formula
besedilo: »$n(\mathrm{Fe^{2+}}) = 5\,c(\mathrm{KMnO_4})\,V$, $\quad w(\mathrm{Fe}) = \dfrac{n(\mathrm{Fe})\,M(\mathrm{Fe})}{m(\text{vzorec})}$« -/
theorem p1_formula (nFe c V w M m : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (c * V)) (hm : m ≠ 0) (h : w * m = nFe * M) : nFe = 5 * c * V ∧ w = nFe * M / m :=
  ⟨by rw [fe_mn uMn uFe e]; ring, by rw [eq_div_iff hm, h]⟩

example := p1_formula 5 1 1 5 1 1 (by norm_num) one_ne_zero (by norm_num)

/-- Množina permanganata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-permanganat
besedilo: »Permanganat: $0{,}02000 \cdot 22{,}40 = 0{,}4480$, torej $0{,}4480\ \mathrm{mmol}$.« -/
theorem p1_permanganat (n : ℝ) (h : n = 0.02000 * (22.40 * 0.001)) : (0.02000 * 22.40 : ℝ) = 0.4480 ∧ n * 1000 = 0.4480 := by subst h; norm_num

example := p1_permanganat _ rfl

/-- Množina železa: z polreakcij sledi faktor 5.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-zelezo
besedilo: »Vsak $\mathrm{MnO_4^-}$ sprejme pet elektronov, vsak $\mathrm{Fe^{2+}}$ odda enega: $5 \cdot 0{,}4480 = 2{,}240$, torej $2{,}240\ \mathrm{mmol}$ železa.« -/
theorem p1_zelezo (a z b z' : ℤ) (nFe : ℝ) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)])
    (e : z' * nFe = z * (0.02000 * 22.40)) : z = 5 ∧ z' = 1 ∧ nFe = 5 * 0.4480 ∧ nFe = 2.240 := by
  have k := fe_mn u u' e
  exact ⟨((polreakcija_mn a z b).1 u).2.1, (polreakcija_fe z').1 u', by rw [k]; norm_num, by rw [k]; norm_num⟩

example := p1_zelezo 8 5 4 1 2.24 uMn uFe (by norm_num)

/-- pomozno -/
theorem p1fe {nFe : ℝ} (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.02000 * 22.40)) : nFe = 2.240 := by rw [fe_mn uMn uFe e]; norm_num

/-- Masa železa v mg.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-masa
besedilo: »Masa železa: $2{,}240 \cdot 55{,}845 = 125{,}09$, torej $125{,}1\ \mathrm{mg}$.« -/
theorem p1_masa (nFe : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.02000 * 22.40)) : |nFe * 55.845 - 125.09| < 0.005 ∧ |nFe * 55.845 - 125.1| < 0.05 := by rw [p1fe e]; norm_num [abs_lt]

example := p1_masa 2.24 (by norm_num)

/-- Masni delež železa v odstotkih, iz zaokrožene in nezaokrožene mase 50,04.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-delez
besedilo: »Delež: $\dfrac{125{,}09}{250{,}0} \cdot 100 = 50{,}04$.« -/
theorem p1_delez (nFe : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.02000 * 22.40)) : |(125.09 / 250.0 * 100 : ℝ) - 50.04| < 0.005 ∧ |nFe * 55.845 / 250.0 * 100 - 50.04| < 0.005 := by
  rw [p1fe e]; norm_num [abs_lt]

example := p1_delez 2.24 (by norm_num)

/-- Odgovor in Lukova napaka: z razmerjem 1 : 1 bi dobili 10,01 %, petino prave vrednosti.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p1-odgovor
besedilo: »Odgovor: limonit vsebuje $50{,}04\ \%$ železa. Z Lukovim razmerjem 1 : 1 bi dobili le $10{,}01\ \%$.« -/
theorem p1_odgovor (nFe nLuka : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.02000 * 22.40)) (h : nLuka = 0.02000 * 22.40) :
    |nFe * 55.845 / 250.0 * 100 - 50.04| < 0.005 ∧ |nLuka * 55.845 / 250.0 * 100 - 10.01| < 0.005 ∧ nLuka * 55.845 / 250.0 * 100 ≠ nFe * 55.845 / 250.0 * 100 := by
  rw [p1fe e, h]; norm_num [abs_lt]

example := p1_odgovor 2.24 0.448 (by norm_num) (by norm_num)

/-! ## Primer 2: umerjanje tiosulfata -/

/-- Jodat, ki sprosti jod, in tiosulfat, ki ga porabi: množine iz koeficientov obeh reakcij. -/
structure Umer (nJ nI nS : ℝ) : Prop where
  veriga : ∃ a b c d s t w : ℤ, Urejena [(1, IO3), (a, ion .I (-1)), (b, Hp)] [(c, I2), (d, H2O)] ∧ Urejena [(1, I2), (s, S2O3)] [(t, ion .I (-1)), (w, S4O6)] ∧ nI = c * nJ ∧ nS = s * nI

/-- pomozno -/
theorem Umer.sest {nJ nI nS : ℝ} (u : Umer nJ nI nS) : nI = 3 * nJ ∧ nS = 2 * nI ∧ nS = 6 * nJ := by
  obtain ⟨a, b, c, d, s, t, w, u1, u2, e1, e2⟩ := u.veriga
  rw [((jodat a b c d).1 u1).2.2.1] at e1; rw [((tio s t w).1 u2).1] at e2; push_cast at e1 e2
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- pomozno -/
theorem uPrica (n : ℝ) : Umer n (3 * n) (6 * n) := ⟨5, 6, 3, 3, 2, 2, 1, (jodat _ _ _ _).2 (by norm_num), (tio _ _ _).2 (by norm_num), by push_cast; ring, by push_cast; ring⟩

/-- Razmerje 1 : 3 : 6 iz obeh reakcij in koncentracija tiosulfata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-formula
besedilo: »$1\ \mathrm{IO_3^-} \rightarrow 3\ \mathrm{I_2} \rightarrow 6\ \mathrm{S_2O_3^{2-}}$, $\quad c = \dfrac{n(\mathrm{S_2O_3^{2-}})}{V(\mathrm{S_2O_3^{2-}})}$« -/
theorem p2_formula (nJ nI nS c V : ℝ) (u : Umer nJ nI nS) (hV : V ≠ 0) (h : nS = c * V) : (nJ = 1 → nI = 3 ∧ nS = 6) ∧ c = nS / V := by
  obtain ⟨a, -, b⟩ := u.sest
  exact ⟨fun k => ⟨by rw [a, k]; norm_num, by rw [b, k]; norm_num⟩, by rw [h]; field_simp⟩

example := p2_formula _ _ _ 6 1 (uPrica 1) one_ne_zero (by norm_num)

/-- Množina jodata v bučki.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-jodat
besedilo: »Jodat v bučki: $\dfrac{0{,}1070}{214{,}00} = 0{,}0005000$, torej $0{,}5000\ \mathrm{mmol}$.« -/
theorem p2_jodat (n : ℝ) (h : 0.1070 = n * 214.00) : n = 0.1070 / 214.00 ∧ n = 0.0005000 ∧ n * 1000 = 0.5000 := by refine ⟨?_, ?_, ?_⟩ <;> norm_num at h ⊢ <;> linarith

example := p2_jodat 0.0005 (by norm_num)

/-- Alikvot 25,00 mL od 250,0 mL je desetina bučke.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-alikvot
besedilo: »V alikvotu je desetina: $0{,}05000\ \mathrm{mmol}$ $\mathrm{IO_3^-}$.« -/
theorem p2_alikvot (nJ : ℝ) (h : nJ = 0.1070 / 214.00 * 1000 * (25.00 / 250.0)) : (25.00 / 250.0 : ℝ) = 1 / 10 ∧ nJ = 0.05000 := by subst h; norm_num

example := p2_alikvot _ rfl

/-- pomozno -/
theorem p2n {nJ nI nS : ℝ} (u : Umer nJ nI nS) (h : nJ = 0.1070 / 214.00 * 1000 * (25.00 / 250.0)) : nI = 0.1500 ∧ nS = 0.3000 := by
  obtain ⟨a, -, b⟩ := u.sest
  rw [a, b, (p2_alikvot nJ h).2]; norm_num

/-- Sproščeni jod.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-jod
besedilo: »En jodat sprosti tri molekule joda: $3 \cdot 0{,}05000 = 0{,}1500$, torej $0{,}1500\ \mathrm{mmol}$ $\mathrm{I_2}$.« -/
theorem p2_jod (nJ nI nS : ℝ) (u : Umer nJ nI nS) (h : nJ = 0.1070 / 214.00 * 1000 * (25.00 / 250.0)) : nI = 3 * nJ ∧ nI = 3 * 0.05000 ∧ nI = 0.1500 :=
  ⟨u.sest.1, by rw [(p2n u h).1]; norm_num, (p2n u h).1⟩

example := p2_jod _ _ _ (uPrica _) rfl

/-- Porabljeni tiosulfat.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-tiosulfat
besedilo: »Vsak $\mathrm{I_2}$ porabi dva tiosulfata: $2 \cdot 0{,}1500 = 0{,}3000$, torej $0{,}3000\ \mathrm{mmol}$.« -/
theorem p2_tiosulfat (nJ nI nS : ℝ) (u : Umer nJ nI nS) (h : nJ = 0.1070 / 214.00 * 1000 * (25.00 / 250.0)) : nS = 2 * nI ∧ nS = 2 * 0.1500 ∧ nS = 0.3000 :=
  ⟨u.sest.2.1, by rw [(p2n u h).2]; norm_num, (p2n u h).2⟩

example := p2_tiosulfat _ _ _ (uPrica _) rfl

/-- Koncentracija tiosulfata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p2-koncentracija
besedilo: »Koncentracija: $\dfrac{0{,}3000}{29{,}85} = 0{,}01005$.« -/
theorem p2_koncentracija (nJ nI nS c : ℝ) (u : Umer nJ nI nS) (h : nJ = 0.1070 / 214.00 * 1000 * (25.00 / 250.0)) (hc : nS = c * 29.85) : c = 0.3000 / 29.85 ∧ |c - 0.01005| < 0.000005 := by
  have e : c = 0.3000 / 29.85 := by rw [eq_div_iff (by norm_num), ← hc, (p2n u h).2]
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := p2_koncentracija _ _ _ (6 * (0.1070 / 214.00 * 1000 * (25.00 / 250.0)) / 29.85) (uPrica _) rfl (by norm_num)

/-! ## Primer 3: kisik v jezeru -/

/-- Obrazci: množina in masna koncentracija kisika, nasičenost, prostornina tiosulfata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-formula
besedilo: »$n(\mathrm{O_2}) = \dfrac{n(\mathrm{S_2O_3^{2-}})}{4}$, $\quad \gamma(\mathrm{O_2}) = \dfrac{n(\mathrm{O_2})\,M(\mathrm{O_2})}{V(\text{vzorec})}$, $\quad \text{nasičenost} = \dfrac{\gamma(\mathrm{O_2})}{\gamma_{\text{nas}}} \cdot 100\ \%$, $\quad V = \dfrac{n(\mathrm{S_2O_3^{2-}})}{c(\mathrm{S_2O_3^{2-}})}$« -/
theorem p3_formula (nO nI nS M V γ γn p c Vt : ℝ) (w : Winkler nO nI nS) (hV : V ≠ 0) (hn : γn ≠ 0) (hc : c ≠ 0) (h1 : γ * V = nO * M) (h2 : γ = p / 100 * γn) (h3 : nS = c * Vt) :
    nO = nS / 4 ∧ γ = nO * M / V ∧ p = γ / γn * 100 ∧ Vt = nS / c :=
  ⟨by rw [w.stiri.2.2]; ring, by rw [eq_div_iff hV, h1], by rw [h2]; field_simp, by rw [h3]; field_simp⟩

example := p3_formula _ _ _ 1 1 1 1 100 1 4 (wPrica 1) one_ne_zero one_ne_zero one_ne_zero (by norm_num) (by norm_num) (by norm_num)

/-- Množina tiosulfata iz porabe 19,90 mL.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-tiosulfat
besedilo: »Tiosulfat: $0{,}01005 \cdot 19{,}90 \approx 0{,}2000$, torej $0{,}2000\ \mathrm{mmol}$.« -/
theorem p3_tiosulfat : |(0.01005 * 19.90 : ℝ) - 0.2000| < 0.00005 := by norm_num [abs_lt]

/-- Kisik: četrtina tiosulfata (iz podatkov 0,0499988 mmol, na štiri mesta 0,05000).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-kisik
besedilo: »En $\mathrm{O_2}$ prek dveh $\mathrm{I_2}$ porabi štiri tiosulfate: $\dfrac{0{,}2000}{4} = 0{,}05000$, torej $0{,}05000\ \mathrm{mmol}$ kisika.« -/
theorem p3_kisik (nO nI nS : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01005 * 19.90) : nI = 2 * nO ∧ nO = nS / 4 ∧ (0.2000 / 4 : ℝ) = 0.05000 ∧ |nO - 0.05000| < 0.000005 := by
  have k := w.stiri
  have e : nO = nS / 4 := by rw [k.2.2]; ring
  exact ⟨k.1, e, by norm_num, by rw [e, h]; norm_num [abs_lt]⟩

example := p3_kisik _ _ _ (wPrica (0.01005 * 19.90 / 4)) (by norm_num)

/-- Masa kisika v vzorcu (mg).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-masa
besedilo: »Masa kisika: $0{,}05000 \cdot 32{,}00 = 1{,}600$, torej $1{,}600\ \mathrm{mg}$ v $0{,}2000\ \mathrm{L}$.« -/
theorem p3_masa (nO nI nS : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01005 * 19.90) : (0.05000 * 32.00 : ℝ) = 1.600 ∧ |nO * 32.00 - 1.600| < 0.0005 ∧ (200.0 / 1000 : ℝ) = 0.2000 := by
  have e : nO = nS / 4 := by rw [w.stiri.2.2]; ring
  rw [e, h]; norm_num [abs_lt]

example := p3_masa _ _ _ (wPrica (0.01005 * 19.90 / 4)) (by norm_num)

/-- Masna koncentracija kisika 8,00 mg/L in nasičenost 97 %.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-nasicenost
besedilo: »$\gamma(\mathrm{O_2}) = 1{,}600\ \mathrm{mg} / 0{,}2000\ \mathrm{L} = 8{,}00\ \mathrm{mg/L}$, nasičenost $8{,}00 / 8{,}26 \cdot 100\ \% \approx 97\ \%$.« -/
theorem p3_nasicenost (nO nI nS γ : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01005 * 19.90) (hγ : γ * 0.2000 = nO * 32.00) :
    (1.600 / 0.2000 : ℝ) = 8.00 ∧ |γ - 8.00| < 0.005 ∧ |(8.00 / 8.26 * 100 : ℝ) - 97| < 0.5 ∧ |γ / 8.26 * 100 - 97| < 0.5 := by
  have e : nO = nS / 4 := by rw [w.stiri.2.2]; ring
  have k : γ = nO * 32.00 / 0.2000 := by rw [eq_div_iff (by norm_num), hγ]
  rw [k, e, h]; norm_num [abs_lt]

example := p3_nasicenost _ _ _ (0.01005 * 19.90 / 4 * 32.00 / 0.2000) (wPrica (0.01005 * 19.90 / 4)) (by norm_num) (by norm_num)

/-- Zjutraj, 40 % nasičenosti: masa in množina kisika v vzorcu.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-jutro
besedilo: »Jutro, obratna pot: $\gamma = 0{,}40 \cdot 8{,}26 = 3{,}304\ \mathrm{mg/L}$, v $0{,}2000\ \mathrm{L}$ je $0{,}6608\ \mathrm{mg}$ kisika, to je $0{,}6608 / 32{,}00 = 0{,}02065\ \mathrm{mmol}$.« -/
theorem p3_jutro (γ m nO : ℝ) (h1 : γ = 0.40 * 8.26) (h2 : m = γ * 0.2000) (h3 : m = nO * 32.00) : γ = 3.304 ∧ m = 0.6608 ∧ nO = 0.6608 / 32.00 ∧ nO = 0.02065 := by
  have a : γ = 3.304 := by rw [h1]; norm_num
  have b : m = 0.6608 := by rw [h2, a]; norm_num
  rw [b] at h3
  refine ⟨a, b, ?_, ?_⟩ <;> norm_num at h3 ⊢ <;> linarith

example := p3_jutro 3.304 0.6608 0.02065 (by norm_num) (by norm_num) (by norm_num)

/-- Jutranja poraba tiosulfata 8,22 mL.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-poraba
besedilo: »Tiosulfata je štirikrat več: $4 \cdot 0{,}02065 = 0{,}08260\ \mathrm{mmol}$, volumen $0{,}08260 / 0{,}01005 \approx 8{,}22\ \mathrm{mL}$.« -/
theorem p3_poraba (nO nI nS V : ℝ) (w : Winkler nO nI nS) (h1 : 0.40 * 8.26 * 0.2000 = nO * 32.00) (h2 : nS = 0.01005 * V) : nS = 4 * 0.02065 ∧ nS = 0.08260 ∧ V = 0.08260 / 0.01005 ∧ |V - 8.22| < 0.005 := by
  have a := (p3_jutro _ _ nO rfl rfl h1).2.2.2
  have b : nS = 0.08260 := by rw [w.stiri.2.2, a]; norm_num
  have c : V = 0.08260 / 0.01005 := by rw [eq_div_iff (by norm_num), ← b, h2]; ring
  exact ⟨by rw [b]; norm_num, b, c, by rw [c]; norm_num [abs_lt]⟩

example := p3_poraba _ _ _ (0.08260 / 0.01005) (wPrica 0.02065) (by norm_num) (by norm_num)

/-- Odgovor: poraba zjutraj je 8,22 mL namesto 19,90 mL, ker je kisika manj (poraba je sorazmerna z množino kisika).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#p3-odgovor
besedilo: »popoldne je v vodi $8{,}00\ \mathrm{mg/L}$ kisika ($97\ \%$ nasičenosti)« -/
theorem p3_odgovor (nO nI nS γ : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01005 * 19.90) (hγ : γ * 0.2000 = nO * 32.00) : |γ - 8.00| < 0.005 ∧ |γ / 8.26 * 100 - 97| < 0.5 :=
  ⟨(p3_nasicenost nO nI nS γ w h hγ).2.1, (p3_nasicenost nO nI nS γ w h hγ).2.2.2⟩

example := p3_odgovor _ _ _ (0.01005 * 19.90 / 4 * 32.00 / 0.2000) (wPrica (0.01005 * 19.90 / 4)) (by norm_num) (by norm_num)

/-! ## Napake in povzetek -/

/-- Napaka 1 : 2: n(S₂O₃²⁻)/2 je množina joda, dvakrat prevelika za kisik.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#napaka-winkler
besedilo: »**Winkler 1 : 2.** Ker $\mathrm{I_2}$ porabi dva tiosulfata, študenti pišejo $n(\mathrm{O_2}) = n(\mathrm{S_2O_3^{2-}})/2$. Pozabijo, da en $\mathrm{O_2}$ sprosti dva $\mathrm{I_2}$. Pravilno: $n(\mathrm{O_2}) = n(\mathrm{S_2O_3^{2-}})/4$.« -/
theorem napaka_winkler (nO nI nS : ℝ) (w : Winkler nO nI nS) (h : 0 < nO) : nI = nS / 2 ∧ nI = 2 * nO ∧ nO = nS / 4 ∧ nO ≠ nS / 2 := by
  obtain ⟨a, b, c⟩ := w.stiri
  exact ⟨by linarith, a, by linarith, fun k => by linarith⟩

example := napaka_winkler _ _ _ (wPrica 1) one_pos

/-- Razmerje je 1 : 5, ne 1 : 1, ker sprejme permanganat 5, železo pa odda 1 elektron.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#napaka-ena-ena
besedilo: »$\mathrm{MnO_4^-}$ sprejme 5, $\mathrm{Fe^{2+}}$ odda 1« -/
theorem napaka_ena_ena : (∀ a z b : ℤ, Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)] → z = 5) ∧ (∀ z : ℤ, Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z, el)] → z = 1) :=
  ⟨fun a z b u => ((polreakcija_mn a z b).1 u).2.1, fun z u => (polreakcija_fe z).1 u⟩

example := napaka_ena_ena.1 8 5 4 uMn

/-- Nernstova enačba in Henderson-Hasselbalchova sta isti obrazec: obe sta K + s·log(razmerje) (s = 0,0592/n oziroma 1).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#povzetek-nernst
besedilo: »Nernstova enačba $E = E^\circ + \dfrac{0{,}0592\ \mathrm{V}}{n}\log\dfrac{[\mathrm{ox}]}{[\mathrm{red}]}$ je redoks dvojček Henderson-Hasselbalchove« -/
theorem povzetek_nernst (E0 n ox red K h a ha : ℝ) (h0 : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) :
    ∃ f : ℝ → ℝ → ℝ → ℝ, (∀ p s q, f p s q = p + s * lg q) ∧ Ner E0 n (ox / red) = f E0 (0.0592 / n) (ox / red) ∧ -lg h = f (-lg K) 1 (a / ha) :=
  ⟨fun p s q => p + s * lg q, fun _ _ _ => rfl, rfl, by simp only [hh K h a ha h0 h1 h2 e, one_mul]⟩

example := povzetek_nernst 1 1 1 1 1 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- Manganometrija: n(Fe²⁺) = 5 n(MnO₄⁻), oksalat pa z permanganatom v razmerju 5 : 2.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#povzetek-manganometrija
besedilo: »$n(\mathrm{Fe^{2+}}) = 5\,n(\mathrm{MnO_4^-})$, umerjanje z oksalatom (2 : 5)« -/
theorem povzetek_manganometrija (a z b z' x z'' : ℤ) (nFe nMn nOx nMn' : ℝ) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)])
    (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)]) (u'' : Urejena [(1, C2O4)] [(x, CO2), (z'', el)]) (e : z' * nFe = z * nMn) (e' : z'' * nOx = z * nMn') :
    nFe = 5 * nMn ∧ nMn' / 2 = nOx / 5 := by
  refine ⟨fe_mn u u' e, ?_⟩
  rw [((polreakcija_mn a z b).1 u).2.1, ((polreakcija_ox x z'').1 u'').2] at e'; push_cast at e'; linarith

example := povzetek_manganometrija 8 5 4 1 2 2 5 1 5 2 uMn uFe ((polreakcija_ox 2 2).2 ⟨rfl, rfl⟩) (by norm_num) (by norm_num)

/-- Jodometrija: jod in tiosulfat 1 : 2, jodat in tiosulfat 1 : 6.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#povzetek-jodometrija
besedilo: »titracija s tiosulfatom ($\mathrm{I_2} : \mathrm{S_2O_3^{2-}} = 1 : 2$), škrob tik pred koncem; tiosulfat umerimo s $\mathrm{KIO_3}$ (1 : 6)« -/
theorem povzetek_jodometrija (nJ nI nS : ℝ) (u : Umer nJ nI nS) (h : 0 < nJ) : nS / nI = 2 ∧ nS / nJ = 6 := by
  obtain ⟨a, b, c⟩ := u.sest
  exact ⟨by rw [b]; have : 0 < nI := (by rw [a]; positivity); field_simp, by rw [c]; field_simp⟩

example := povzetek_jodometrija _ _ _ (uPrica 1) one_pos

/-- Winkler: tiosulfata je štirikrat toliko kot kisika.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#povzetek-winkler
besedilo: »Winkler: $n(\mathrm{S_2O_3^{2-}}) = 4\,n(\mathrm{O_2})$.« -/
theorem povzetek_winkler (nO nI nS : ℝ) (w : Winkler nO nI nS) (h : 0 < nO) : nS / nO = 4 := by rw [w.stiri.2.2]; field_simp

example := povzetek_winkler _ _ _ (wPrica 1) one_pos

/-- Pravilo elektronov v EP: za reakcijo, v kateri se a z_red in b z_ox elektronov izenači.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#izpit-pravilo
besedilo: »pravilo $z_\mathrm{red}\,n(\text{reducent}) = z_\mathrm{ox}\,n(\text{oksidant})$ v ekvivalentni točki« -/
theorem izpit_pravilo (zr zo a b nr no ξ : ℝ) (e : a * zr = b * zo) (h1 : nr = a * ξ) (h2 : no = b * ξ) : zr * nr = zo * no := by rw [h1, h2]; linear_combination ξ * e

example := izpit_pravilo 1 5 5 1 10 2 2 (by norm_num) (by norm_num) (by norm_num)

/-- Potencial v EP s pogojem: obe obliki vsakega para imata enak koeficient, druge zvrsti so pri 1 mol/L; pogoja za množine sledita iz enakosti elektronov in skupnih množin v EP.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#izpit-ep
besedilo: »izpeljavo potenciala v ekvivalentni točki $E_\mathrm{EP} = \dfrac{z_1E^\circ_1 + z_2E^\circ_2}{z_1 + z_2}$ in pogoj, pod katerim velja;« -/
theorem izpit_ep (E E1 E2 z1 z2 ox1 red1 ox2 red2 : ℝ) (hz1 : 0 < z1) (hz2 : 0 < z2) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2)
    (e1 : E = Ner E1 z1 (ox1 / red1)) (e2 : E = Ner E2 z2 (ox2 / red2)) (el : z1 * ox1 = z2 * red2) (ep : z1 * (ox1 + red1) = z2 * (ox2 + red2)) : E = (z1 * E1 + z2 * E2) / (z1 + z2) :=
  ep_splosno hz1 hz2 h1 h2 h3 h4 e1 e2 el (by linarith)

example := izpit_ep 1 1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos (by norm_num [Ner]) (by norm_num [Ner]) rfl rfl

/-! ## Naloga 1: apnenec -/

/-- Množina oksalata za umerjanje.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-oksalat
besedilo: »Oksalat za umerjanje: $0{,}1340 / 134{,}00 = 0{,}001000\ \mathrm{mol} = 1{,}000\ \mathrm{mmol}$.« -/
theorem n1_oksalat (n : ℝ) (h : 0.1340 = n * 134.00) : n = 0.1340 / 134.00 ∧ n = 0.001000 ∧ n * 1000 = 1.000 := by refine ⟨?_, ?_, ?_⟩ <;> norm_num at h ⊢ <;> linarith

example := n1_oksalat 0.001 (by norm_num)

/-- pomozno -/
theorem ox_mn {nMn nOx : ℝ} (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) : nMn = 2 / 5 * nOx ∧ nOx = 5 / 2 * nMn := by push_cast at e; constructor <;> linarith

/-- Permanganat iz enakosti elektronov (5 in 2 iz polreakcij).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-permanganat
besedilo: »Permanganat sprejme $5$ elektronov, oksalat odda $2$, zato $5\,n(\mathrm{MnO_4^-}) = 2\,n(\mathrm{C_2O_4^{2-}})$: $n(\mathrm{MnO_4^-}) = \tfrac25 \cdot 1{,}000 = 0{,}4000\ \mathrm{mmol}$.« -/
theorem n1_permanganat (a z b x z' : ℤ) (nMn nOx : ℝ) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, C2O4)] [(x, CO2), (z', el)])
    (e : z * nMn = z' * nOx) (h : nOx = 0.1340 / 134.00 * 1000) : z = 5 ∧ z' = 2 ∧ 5 * nMn = 2 * nOx ∧ nMn = 2 / 5 * 1.000 ∧ nMn = 0.4000 := by
  have h1 := ((polreakcija_mn a z b).1 u).2.1; have h2 := ((polreakcija_ox x z').1 u').2
  rw [h1, h2] at e
  have k := (ox_mn e).1
  rw [h] at k
  exact ⟨h1, h2, by push_cast at e; exact e, by rw [k]; norm_num, by rw [k]; norm_num⟩

example := n1_permanganat 8 5 4 2 2 0.4 (0.1340 / 134.00 * 1000) uMn ((polreakcija_ox 2 2).2 ⟨rfl, rfl⟩) (by norm_num) rfl

/-- pomozno -/
theorem n1c {nMn nOx c : ℝ} (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) : c = 0.4000 / 20.15 := by
  rw [eq_div_iff (by norm_num), ← hc, (ox_mn e).1, h]; norm_num

/-- Koncentracija permanganata.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-koncentracija
besedilo: »$c(\mathrm{KMnO_4}) = 0{,}4000 / 20{,}15 = 0{,}019851\ \mathrm{mol/L}$.« -/
theorem n1_koncentracija (nMn nOx c : ℝ) (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) : c = 0.4000 / 20.15 ∧ |c - 0.019851| < 0.0000005 := by
  have k := n1c e h hc
  exact ⟨k, by rw [k]; norm_num [abs_lt]⟩

example := n1_koncentracija 0.4 1 (0.4 / 20.15) (by norm_num) (by norm_num) (by norm_num)

/-- Permanganat pri analizi: iz zaokrožene koncentracije 0,62332 mmol; nezaokrožen račun da 0,623325 (dokazana razlika do 0,62332 je pod 0,00001).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-analiza
besedilo: »Pri analizi: $n(\mathrm{MnO_4^-}) = 0{,}019851 \cdot 31{,}40 = 0{,}62332\ \mathrm{mmol}$.« -/
theorem n1_analiza (nMn nOx c : ℝ) (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) :
    |(0.019851 * 31.40 : ℝ) - 0.62332| < 0.000005 ∧ |c * 31.40 - 0.62332| < 0.00001 := by rw [n1c e h hc]; norm_num [abs_lt]

example := n1_analiza 0.4 1 (0.4 / 20.15) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ca (x y : ℤ) : (Urejena [(1, CaC2O4)] [(x, ion .Ca 2), (y, C2O4)] ↔ x = 1 ∧ y = 1) ∧ skupaj [(1, CaCO3)] .Ca = 1 := by
  refine ⟨⟨fun h => ?_, ?_⟩, rfl⟩
  · have h1 := h .Ca; have h2 := h .C; simp [skupaj, CaC2O4, C2O4, ion] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Oksalat pri analizi in enaka množina Ca ter CaCO₃ (v CaC₂O₄ in CaCO₃ je po en Ca).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-kalcij
besedilo: »Oksalat: $n(\mathrm{C_2O_4^{2-}}) = \tfrac52 \cdot 0{,}62332 = 1{,}5583\ \mathrm{mmol}$. V $\mathrm{CaC_2O_4}$ je razmerje $1 : 1$, zato je toliko tudi Ca in $\mathrm{CaCO_3}$.« -/
theorem n1_kalcij (x y : ℤ) (nMn nOx nOx' nSol nCa nCO3 c : ℝ) (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) (e' : (5 : ℤ) * (c * 31.40) = (2 : ℤ) * nOx')
    (u : Urejena [(1, CaC2O4)] [(x, ion .Ca 2), (y, C2O4)]) (h1 : nCa = x * nSol) (h2 : nOx' = y * nSol) (h3 : nCa = skupaj [(1, CaCO3)] .Ca * nCO3) :
    nOx' = 5 / 2 * (c * 31.40) ∧ |(5 / 2 * 0.62332 : ℝ) - 1.5583| < 0.00005 ∧ |nOx' - 1.5583| < 0.00005 ∧ nCa = nOx' ∧ nCO3 = nOx' := by
  have k := (ox_mn e').2
  obtain ⟨p, q⟩ := ((ca x y).1.1 u)
  rw [p] at h1; rw [q] at h2; rw [(ca 1 1).2] at h3; push_cast at h1 h2 h3
  refine ⟨k, by norm_num [abs_lt], by rw [k, n1c e h hc]; norm_num [abs_lt], by linarith, by linarith⟩

example := n1_kalcij 1 1 0.4 1 (5 / 2 * (0.4 / 20.15 * 31.40)) (5 / 2 * (0.4 / 20.15 * 31.40)) (5 / 2 * (0.4 / 20.15 * 31.40)) (5 / 2 * (0.4 / 20.15 * 31.40)) (0.4 / 20.15) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) ((ca 1 1).1.2 ⟨rfl, rfl⟩) (by norm_num) (by norm_num) (by rw [(ca 1 1).2]; norm_num)

/-- pomozno -/
theorem n1n {nMn nOx nOx' c : ℝ} (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) (e' : (5 : ℤ) * (c * 31.40) = (2 : ℤ) * nOx') :
    nOx' = 5 / 2 * (0.4000 / 20.15 * 31.40) := by rw [(ox_mn e').2, n1c e h hc]

/-- Masa CaCO₃ (nOx' je množina oksalata pri analizi, enaka množini CaCO₃).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-masa
besedilo: »$m(\mathrm{CaCO_3}) = 1{,}5583 \cdot 100{,}09 = 155{,}97\ \mathrm{mg}$.« -/
theorem n1_masa (nMn nOx nOx' c : ℝ) (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) (e' : (5 : ℤ) * (c * 31.40) = (2 : ℤ) * nOx') :
    |(1.5583 * 100.09 : ℝ) - 155.97| < 0.005 ∧ |nOx' * 100.09 - 155.97| < 0.005 := by rw [n1n e h hc e']; norm_num [abs_lt]

example := n1_masa 0.4 1 (5 / 2 * (0.4 / 20.15 * 31.40)) (0.4 / 20.15) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Masni delež 77,99 % (iz zaokrožene mase je količnik natanko 77,985, nezaokrožen račun da 77,986).
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n1-delez
besedilo: »$w = 155{,}97 / 200{,}0 \cdot 100 = 77{,}99$.« -/
theorem n1_delez (nMn nOx nOx' c : ℝ) (e : (5 : ℤ) * nMn = (2 : ℤ) * nOx) (h : nOx = 0.1340 / 134.00 * 1000) (hc : nMn = c * 20.15) (e' : (5 : ℤ) * (c * 31.40) = (2 : ℤ) * nOx') :
    (155.97 / 200.0 * 100 : ℝ) = 77.985 ∧ |nOx' * 100.09 / 200.0 * 100 - 77.99| < 0.005 := by rw [n1n e h hc e']; norm_num [abs_lt]

example := n1_delez 0.4 1 (5 / 2 * (0.4 / 20.15 * 31.40)) (0.4 / 20.15) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 2: kdaj je reakcija kvantitativna -/

/-- Ravnotežni količnik reakcije ox₁ + red₂ → red₁ + ox₂ in enakost potencialov.
pomozno -/
theorem logK {E1 E2 z ox1 red1 ox2 red2 : ℝ} (hz : 0 < z) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2) :
    Ner E1 z (ox1 / red1) = Ner E2 z (ox2 / red2) ↔ lg (red1 * ox2 / (ox1 * red2)) = z * (E1 - E2) / 0.0592 := by
  have q : lg (red1 * ox2 / (ox1 * red2)) = lg (ox2 / red2) - lg (ox1 / red1) := by
    rw [← Real.logb_div (by positivity) (by positivity)]; congr 1; field_simp
  rw [q, eq_div_iff (by norm_num), Ner, Ner]
  constructor <;> intro h
  · field_simp at h; linarith
  · field_simp; linarith

/-- Iz enakih potencialov (in obratno) sledi log K = z ΔE°/0,0592.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-ravnotezje
besedilo: »V ravnotežju sta potenciala obeh parov enaka: $E^\circ_1 + \dfrac{0{,}0592}{z}\log\dfrac{[\mathrm{ox_1}]}{[\mathrm{red_1}]} = E^\circ_2 + \dfrac{0{,}0592}{z}\log\dfrac{[\mathrm{ox_2}]}{[\mathrm{red_2}]}$.« -/
theorem n2_ravnotezje (E1 E2 z ox1 red1 ox2 red2 : ℝ) (hz : 0 < z) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2) :
    E1 + 0.0592 / z * lg (ox1 / red1) = E2 + 0.0592 / z * lg (ox2 / red2) ↔ red1 * ox2 / (ox1 * red2) = (10 : ℝ) ^ (z * (E1 - E2) / 0.0592) := by
  rw [← lg_deset (by positivity)]; exact logK hz h1 h2 h3 h4

example := n2_ravnotezje 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos

/-- Preureditev v obliko log K = z(E°₁ − E°₂)/0,0592.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-logk
besedilo: »Preuredimo: $\log K = \log\dfrac{[\mathrm{red_1}][\mathrm{ox_2}]}{[\mathrm{ox_1}][\mathrm{red_2}]} = \dfrac{z(E^\circ_1 - E^\circ_2)}{0{,}0592\ \mathrm{V}}$.« -/
theorem n2_logk (E1 E2 z ox1 red1 ox2 red2 K : ℝ) (hz : 0 < z) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2) (hK : K = red1 * ox2 / (ox1 * red2))
    (e : Ner E1 z (ox1 / red1) = Ner E2 z (ox2 / red2)) : lg K = lg (red1 * ox2 / (ox1 * red2)) ∧ lg K = z * (E1 - E2) / 0.0592 := ⟨by rw [hK], by rw [hK]; exact (logK hz h1 h2 h3 h4).1 e⟩

example := n2_logk 1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos (by norm_num) rfl

/-- Kadar koli so vsi elektroni v izmenjavi z, je E°₁ > E°₂ natanko tedaj, ko je K > 1; log K raste sorazmerno z razliko potencialov.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#izpit-logk
besedilo: »izpeljavo $\log K = z\,\Delta E^\circ / 0{,}0592\ \mathrm{V}$« -/
theorem izpit_logk (E1 E2 z ox1 red1 ox2 red2 K : ℝ) (hz : 0 < z) (h1 : 0 < ox1) (h2 : 0 < red1) (h3 : 0 < ox2) (h4 : 0 < red2) (hK : K = red1 * ox2 / (ox1 * red2))
    (e : Ner E1 z (ox1 / red1) = Ner E2 z (ox2 / red2)) : lg K = z * (E1 - E2) / 0.0592 ∧ (1 < K ↔ E2 < E1) := by
  have k := (n2_logk E1 E2 z ox1 red1 ox2 red2 K hz h1 h2 h3 h4 hK e).2
  refine ⟨k, ?_⟩
  rw [← Real.logb_pos_iff (b := 10) (by norm_num) (by rw [hK]; positivity), k]
  constructor
  · intro h; by_contra hn; rw [not_lt] at hn
    have : z * (E1 - E2) / 0.0592 ≤ 0 := div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos hz.le (by linarith)) (by norm_num)
    linarith
  · intro h; exact div_pos (mul_pos hz (by linarith)) (by norm_num)

example := izpit_logk 1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos (by norm_num) rfl

/-- V EP sta začetni množini enaki (c); reakcija 1 : 1 z deležem x da vse štiri koncentracije, pri x = 99,9 % so to 0,999c in 0,001c.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-delezi
besedilo: »V ekvivalentni točki sta začetni množini enaki. Če zreagira $99{,}9\ \%$, je $[\mathrm{red_1}] = [\mathrm{ox_2}] = 0{,}999\,c$ in $[\mathrm{ox_1}] = [\mathrm{red_2}] = 0{,}001\,c$.« -/
theorem n2_delezi (c x ox1 red1 ox2 red2 : ℝ) (hx : x = 0.999) (h1 : red1 = x * c) (h2 : ox2 = x * c) (h3 : ox1 + red1 = c) (h4 : red2 + ox2 = c) :
    red1 = 0.999 * c ∧ ox2 = 0.999 * c ∧ ox1 = 0.001 * c ∧ red2 = 0.001 * c := by
  rw [hx] at h1 h2; refine ⟨h1, h2, ?_, ?_⟩ <;> norm_num at h1 h2 ⊢ <;> linarith

example := n2_delezi 1000 0.999 1 999 999 1 rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem kvant {x K : ℝ} (h0 : 0 < x) (h1 : x < 1) (e : K = (x / (1 - x)) ^ 2) : 0.999 ≤ x ↔ (0.999 / 0.001) ^ 2 ≤ K := by
  have p : 0 < x / (1 - x) := div_pos h0 (by linarith)
  rw [e, pow_le_pow_iff_left₀ (by norm_num) p.le (by norm_num), le_div_iff₀ (by linarith)]
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Reakcija poteče do deleža x; x ≥ 99,9 % natanko pri K ≥ (0,999/0,001)² = 998 001 ≈ 10⁶. Pogoj zΔE°/0,0592 ≥ 6 je enakovreden ΔE° ≥ 0,3552/z (≈ 0,36/z) in zadošča.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-pogoj
besedilo: »Zato mora biti $K \geq (0{,}999/0{,}001)^2 \approx 10^6$, torej $\dfrac{z\,\Delta E^\circ}{0{,}0592\ \mathrm{V}} \geq 6$ in $\Delta E^\circ \geq \dfrac{6 \cdot 0{,}0592}{z}\ \mathrm{V} \approx \dfrac{0{,}36}{z}\ \mathrm{V}$.« -/
theorem n2_pogoj (z D x K : ℝ) (hz : 0 < z) (h0 : 0 < x) (h1 : x < 1) (e : K = (x / (1 - x)) ^ 2) (eK : lg K = z * D / 0.0592) :
    (0.999 ≤ x ↔ (0.999 / 0.001) ^ 2 ≤ K) ∧ ((0.999 / 0.001) ^ 2 : ℝ) = 998001 ∧ |lg ((0.999 / 0.001) ^ 2) - 6| < 0.001 ∧ (6 ≤ z * D / 0.0592 ↔ 6 * 0.0592 / z ≤ D) ∧
      |(6 * 0.0592 : ℝ) - 0.36| < 0.005 ∧ (6 ≤ z * D / 0.0592 → 0.999 ≤ x) := by
  have p : 0 < K := by rw [e]; have := div_pos h0 (show 0 < 1 - x by linarith); positivity
  refine ⟨kvant h0 h1 e, by norm_num, ?_, ?_, by norm_num [abs_lt], fun h => ?_⟩
  · have a : lg ((0.999 / 0.001) ^ 2) < 6 := by
      rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num)]; norm_num
    have b : (5999 / 1000 : ℝ) < lg ((0.999 / 0.001) ^ 2) := by
      have k := Real.logb_lt_logb (b := 10) (by norm_num) (show (0 : ℝ) < 10⁻¹ by norm_num) (show (10 : ℝ)⁻¹ < 0.998001 ^ 1000 by norm_num)
      rw [Real.logb_pow, Real.logb_inv] at k
      have l1 : lg 10 = 1 := Real.logb_self_eq_one (by norm_num)
      rw [show ((0.999 / 0.001) ^ 2 : ℝ) = 0.998001 * 10 ^ (6 : ℕ) by norm_num, Real.logb_mul (by norm_num) (by norm_num), Real.logb_pow, l1]
      rw [l1] at k; push_cast at k ⊢; linarith
    rw [abs_lt]; constructor <;> linarith
  · rw [le_div_iff₀ (by norm_num), div_le_iff₀ hz, mul_comm D z]
  · rw [kvant h0 h1 e]
    rw [← eK, Real.le_logb_iff_rpow_le (by norm_num) p] at h
    norm_num at h ⊢; linarith

example := (n2_pogoj 1 (lg ((1000 / 1001 / (1 - 1000 / 1001)) ^ 2) * 0.0592) (1000 / 1001) ((1000 / 1001 / (1 - 1000 / 1001)) ^ 2) one_pos (by norm_num) (by norm_num) rfl (by field_simp)).2.2.2.2.2 (by
  rw [show (1000 / 1001 / (1 - 1000 / 1001) : ℝ) = 10 ^ 3 by norm_num, one_mul, mul_div_assoc, div_self (by norm_num), mul_one, ← pow_mul, Real.logb_pow, Real.logb_self_eq_one (by norm_num)]; norm_num)

/-- Cerij in železo: ΔE° = 0,67 V je nad 0,36 V, log K ≈ 11,3.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-cerij
besedilo: »Za $\mathrm{Ce^{4+}/Fe^{2+}}$ je $z = 1$ in $\Delta E^\circ = 1{,}44 - 0{,}77 = 0{,}67\ \mathrm{V}$, kar je več od $0{,}36\ \mathrm{V}$; $\log K = 0{,}67/0{,}0592 \approx 11{,}3$.« -/
theorem n2_cerij (E ce4 ce3 fe3 fe2 : ℝ) (h1 : 0 < ce4) (h2 : 0 < ce3) (h3 : 0 < fe3) (h4 : 0 < fe2) (e1 : E = Ner 1.44 1 (ce4 / ce3)) (e2 : E = Ner 0.77 1 (fe3 / fe2)) :
    (1.44 - 0.77 : ℝ) = 0.67 ∧ (0.36 : ℝ) < 0.67 ∧ lg (ce3 * fe3 / (ce4 * fe2)) = 0.67 / 0.0592 ∧ |(0.67 / 0.0592 : ℝ) - 11.3| < 0.05 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num [abs_lt]⟩
  rw [(logK one_pos h1 h2 h3 h4).1 (e1.symm.trans e2)]; norm_num

/-- pomozno -/
theorem cePrica : Ner 1.44 1 (1 / (10 : ℝ) ^ (0.67 / 0.0592 : ℝ)) = Ner 0.77 1 (1 / 1) := by
  rw [Ner, Ner, one_div, Real.logb_inv, lg_iz]; norm_num

example := n2_cerij _ 1 ((10 : ℝ) ^ (0.67 / 0.0592 : ℝ)) 1 1 one_pos (by positivity) one_pos one_pos rfl cePrica

/-- Potencial v EP: povprečje 1,105 V (zaokroženo 1,11 V), natanko na sredini med standardnima potencialoma, ker oba para izmenjata en elektron.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-ep
besedilo: »$E_\mathrm{EP} = \dfrac{0{,}77 + 1{,}44}{2}\ \mathrm{V} \approx 1{,}11\ \mathrm{V}$, na sredini skoka« -/
theorem n2_ep (E ce4 ce3 fe3 fe2 : ℝ) (h1 : 0 < ce4) (h2 : 0 < ce3) (h3 : 0 < fe3) (h4 : 0 < fe2) (e1 : E = Ner 1.44 1 (ce4 / ce3)) (e2 : E = Ner 0.77 1 (fe3 / fe2))
    (el : fe3 = ce3) (ep : fe3 + fe2 = ce3 + ce4) : E = (0.77 + 1.44) / 2 ∧ |E - 1.11| ≤ 0.005 ∧ E - 0.77 = 1.44 - E := by
  have k := izpit_ep E 0.77 1.44 1 1 fe3 fe2 ce4 ce3 one_pos one_pos h3 h4 h1 h2 e2 e1 (by rw [el]) (by linarith)
  have k2 : E = (0.77 + 1.44) / 2 := by rw [k]; norm_num
  exact ⟨k2, by rw [k2, abs_le]; constructor <;> norm_num, by rw [k2]; norm_num⟩

example := n2_ep _ 1 ((10 : ℝ) ^ (0.67 / 2 / 0.0592 : ℝ)) ((10 : ℝ) ^ (0.67 / 2 / 0.0592 : ℝ)) 1 one_pos (by positivity) (by positivity) one_pos rfl
  (by rw [Ner, Ner, one_div, Real.logb_inv, div_one, lg_iz]; norm_num) rfl rfl

/-- Odgovor: pogoj ΔE° ≥ 0,36/z zadošča za 99,9 %; za cerij in železo je K ≈ 10^11,3 in E v EP okoli 1,11 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#n2-odgovor
besedilo: »reakcija je kvantitativna, če je $\Delta E^\circ \geq 0{,}36\ \mathrm{V}/z$; cerimetrija železa ta pogoj izpolni ($0{,}67\ \mathrm{V}$, $K \approx 10^{11{,}3}$), potencial v ekvivalentni točki je okoli $1{,}11\ \mathrm{V}$« -/
theorem n2_odgovor : (∀ z D x K : ℝ, 0 < z → 0 < x → x < 1 → K = (x / (1 - x)) ^ 2 → lg K = z * D / 0.0592 → 0.36 / z ≤ D → 0.999 ≤ x) ∧
    (∀ K, 0 < K → lg K = 1 * (1.44 - 0.77) / 0.0592 → |lg K - 11.3| < 0.05) ∧ |((0.77 + 1.44) / 2 : ℝ) - 1.11| ≤ 0.005 := by
  refine ⟨fun z D x K hz h0 h1 e eK h => (n2_pogoj z D x K hz h0 h1 e eK).2.2.2.2.2 ?_, fun K _ h => by rw [h]; norm_num [abs_lt], by rw [abs_le]; constructor <;> norm_num⟩
  rw [div_le_iff₀ hz] at h
  rw [le_div_iff₀ (by norm_num)]; linarith

example := n2_odgovor.2.1 ((10 : ℝ) ^ (1 * (1.44 - 0.77) / 0.0592 : ℝ)) (by positivity) (lg_iz _)
example := n2_odgovor.1 1 (lg ((10000 / 10001 / (1 - 10000 / 10001)) ^ 2) * 0.0592) (10000 / 10001) ((10000 / 10001 / (1 - 10000 / 10001)) ^ 2) one_pos (by norm_num) (by norm_num) rfl (by field_simp) (by
  rw [show (10000 / 10001 / (1 - 10000 / 10001) : ℝ) = 10 ^ 4 by norm_num, ← pow_mul, Real.logb_pow, Real.logb_self_eq_one (by norm_num)]; norm_num)

/-! ## Na sliki in kviz -/

/-- Pri 50 % titracije je [Fe³⁺] = [Fe²⁺], zato E = 0,77 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#slika-petdeset
besedilo: »| 50 % | $0{,}77\ \mathrm{V}$ | par $\mathrm{Fe^{3+}/Fe^{2+}}$, enako zastopan |« -/
theorem slika_petdeset (fe3 fe2 : ℝ) (h : 0 < fe2) (e : fe3 = fe2) : Ner 0.77 1 (fe3 / fe2) = 0.77 := by rw [e, div_self h.ne', Ner, Real.logb_one]; norm_num

example := slika_petdeset 1 1 one_pos rfl

/-- Pri 200 % titracije je dodano dvakrat toliko permanganata, kot ga reagira, zato [MnO₄⁻] = [Mn²⁺] in pri [H⁺] = 1 E = 1,51 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#slika-dvesto
besedilo: »| 200 % | $\approx 1{,}51\ \mathrm{V}$« -/
theorem slika_dvesto (n mno4 mn V : ℝ) (hn : 0 < n) (hV : 0 < V) (h1 : mn = n / V) (h2 : mno4 = (2 * n - n) / V) : mno4 = mn ∧ Ner 1.51 5 (mno4 * 1 ^ 8 / mn) = 1.51 := by
  have e : mno4 = mn := by rw [h1, h2]; ring
  have p : 0 < mn := by rw [h1]; positivity
  exact ⟨e, by rw [e, one_pow, mul_one, div_self p.ne', Ner, Real.logb_one]; norm_num⟩

example := slika_dvesto 1 1 1 1 one_pos one_pos (by norm_num) (by norm_num)

/-- Potencial v EP je tehtano povprečje, bližje 1,51 V kot 0,77 V.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#slika-ep
besedilo: »Potencial v ekvivalentni točki je tehtano povprečje: $\dfrac{1 \cdot 0{,}77 + 5 \cdot 1{,}51}{6}\ \mathrm{V} \approx 1{,}39\ \mathrm{V}$. Ker permanganat izmenja več elektronov, točka ni na sredini skoka, ampak bližje $1{,}51\ \mathrm{V}$« -/
theorem slika_ep (E : ℝ) (e : E = (1 * 0.77 + 5 * 1.51) / 6) : |E - 1.39| < 0.005 ∧ 1.51 - E < E - 0.77 ∧ (E - 0.77) / (1.51 - E) = 5 := by
  have : E = 8.32 / 6 := by rw [e]; norm_num
  rw [this]; norm_num [abs_lt]

example := slika_ep _ rfl

/-- Oksidant z višjim E° oksidira reducent z nižjim (K > 1): jod (0,54) tiosulfat (0,08), permanganat (1,51) železo (0,77) in klorid (1,36). Reakcija para z z elektroni v ravnotežju.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#slika-lestvica
besedilo: »Vsak oksidant oksidira vse reducente, ki so na lestvici levo od njega. Zato jod oksidira tiosulfat, permanganat pa železo (in žal tudi klorid pri $1{,}36\ \mathrm{V}$).« -/
theorem slika_lestvica : (∀ E1 E2 z ox1 red1 ox2 red2 : ℝ, 0 < z → 0 < ox1 → 0 < red1 → 0 < ox2 → 0 < red2 → Ner E1 z (ox1 / red1) = Ner E2 z (ox2 / red2) →
    (1 < red1 * ox2 / (ox1 * red2) ↔ E2 < E1)) ∧ (0.08 : ℝ) < 0.54 ∧ (0.77 : ℝ) < 1.51 ∧ (1.36 : ℝ) < 1.51 :=
  ⟨fun E1 E2 z ox1 red1 ox2 red2 hz h1 h2 h3 h4 e => (izpit_logk E1 E2 z ox1 red1 ox2 red2 _ hz h1 h2 h3 h4 rfl e).2, by norm_num, by norm_num, by norm_num⟩

example := slika_lestvica.1 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos rfl

/-- pomozno -/
theorem kvFe {nFe c : ℝ} (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.01000 * 15.00)) (hc : nFe = c * 25.00) : nFe = 0.7500 ∧ c = 0.03000 := by
  have k := fe_mn uMn uFe e
  constructor <;> norm_num at * <;> linarith

/-- Razmerje 1 : 1 da 0,006000, petino prave koncentracije.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-ena-ena
besedilo: »To je razmerje 1 : 1. Permanganat sprejme pet elektronov, zato množino pomnožiš s 5.« -/
theorem kviz_ena_ena (nFe c c' : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.01000 * 15.00)) (hc : nFe = c * 25.00) (hc' : 0.01000 * 15.00 = c' * 25.00) : c' = 0.006000 ∧ c = 5 * c' := by
  have k := (kvFe e hc).2
  have q : c' = 0.006000 := by norm_num at hc' ⊢; linarith
  rw [k, q]; norm_num

example := kviz_ena_ena 0.75 0.03 0.006 (by norm_num) (by norm_num) (by norm_num)

/-- Deljenje s 5 namesto množenja da 0,001200, petindvajsetino prave koncentracije.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-deljeno
besedilo: »Delil si s 5. Petkrat več je železa, ne permanganata.« -/
theorem kviz_deljeno (nFe c c' : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.01000 * 15.00)) (hc : nFe = c * 25.00) (hc' : 0.01000 * 15.00 / 5 = c' * 25.00) :
    c' = 0.001200 ∧ c' ≠ c ∧ nFe = 5 * (0.01000 * 15.00) := by
  have k := (kvFe e hc).2
  have q : c' = 0.001200 := by norm_num at hc' ⊢; linarith
  exact ⟨q, by rw [k, q]; norm_num, fe_mn uMn uFe e⟩

example := kviz_deljeno 0.75 0.03 0.0012 (by norm_num) (by norm_num) (by norm_num)

/-- Koncentracija Fe²⁺.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-zelezo
besedilo: »$n(\mathrm{Fe^{2+}}) = 5 \cdot 0{,}01000 \cdot 15{,}00 = 0{,}7500\ \mathrm{mmol}$, $c = 0{,}7500\ \mathrm{mmol} / 25{,}00\ \mathrm{mL} = 0{,}03000\ \mathrm{mol/L}$.« -/
theorem kviz_zelezo (nFe c : ℝ) (e : (1 : ℤ) * nFe = (5 : ℤ) * (0.01000 * 15.00)) (hc : nFe = c * 25.00) : nFe = 0.7500 ∧ c = 0.7500 / 25.00 ∧ c = 0.03000 := by
  have k := kvFe e hc; exact ⟨k.1, by rw [k.2]; norm_num, k.2⟩

example := kviz_zelezo 0.75 0.03 (by norm_num) (by norm_num)

/-- Laborantkin izid 19,2 mg/L je dvakratnik pravega in presega celo nasičenost 10 mg/L.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-nemogoce
besedilo: »Pri sobni temperaturi voda raztopi le okoli $8$–$10\ \mathrm{mg/L}$ kisika, rezultat je nemogoč.« -/
theorem kviz_nemogoce (nO nI nS γ γ' : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01000 * 12.00) (hγ : γ * 0.1000 = nO * 32.00) (hγ' : γ' * 0.1000 = nS / 2 * 32.00) : γ' = 19.2 ∧ γ' = 2 * γ ∧ 10 < γ' ∧ γ < 10 := by
  have a := w.stiri.2.2
  rw [h] at a hγ'
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num at * <;> linarith

example := kviz_nemogoce _ _ _ 9.6 19.2 (wPrica 0.03) (by norm_num) (by norm_num) (by norm_num)

/-- Prava množina in masna koncentracija kisika.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-kisik
besedilo: »$n(\mathrm{O_2}) = 0{,}1200/4 = 0{,}03000\ \mathrm{mmol}$, $\gamma = 0{,}03000 \cdot 32{,}00\ \mathrm{mg} / 0{,}1000\ \mathrm{L} = 9{,}60\ \mathrm{mg/L}$.« -/
theorem kviz_kisik (nO nI nS γ : ℝ) (w : Winkler nO nI nS) (h : nS = 0.01000 * 12.00) (hγ : γ * 0.1000 = nO * 32.00) : nO = 0.1200 / 4 ∧ nO = 0.03000 ∧ γ = 0.03000 * 32.00 / 0.1000 ∧ γ = 9.60 := by
  have a := w.stiri.2.2
  rw [h] at a
  have b : nO = 0.03000 := by norm_num at a ⊢; linarith
  rw [b] at hγ
  have c : γ = 9.60 := by norm_num at hγ ⊢; linarith
  exact ⟨by rw [b]; norm_num, b, by rw [c]; norm_num, c⟩

example := kviz_kisik _ _ _ 9.6 (wPrica 0.03) (by norm_num) (by norm_num)

/-- Razmerje titranta in analita iz števila elektronov: 1 : 5.
trditev: UNI-ULFKKT-ANAL1/redoks-titracije#kviz-razmerje
besedilo: »Pri redoksu razmerje sledi iz števila elektronov, pri $\mathrm{MnO_4^-}$ in $\mathrm{Fe^{2+}}$ je 1 : 5.« -/
theorem kviz_razmerje (a z b z' : ℤ) (nFe nMn : ℝ) (hn : 0 < nMn) (u : Urejena [(1, MnO4), (a, Hp), (z, el)] [(1, ion .Mn 2), (b, H2O)]) (u' : Urejena [(1, ion .Fe 2)] [(1, ion .Fe 3), (z', el)])
    (e : z' * nFe = z * nMn) : nMn / nFe = 1 / 5 := by
  rw [fe_mn u u' e]; field_simp

example := kviz_razmerje 8 5 4 1 5 1 one_pos uMn uFe (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_ANAL1.RedoksTitracije
