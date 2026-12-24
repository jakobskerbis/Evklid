/-
vir: content/lessons/UNI-ULFKKT-MATINZ/polimeri.md
sha256: 6de28b9e70cbad70a085ef7204c3c763223b398dacf0b1e3ee4e3a436e106312
Model: vzorec polimera je končna množica razredov verig; N i > 0 je število (ali množina) verig, M i > 0 njihova molska masa (`Vzorec`); deleža x, w in povprečji Mn, Mw so definirani kot v
lekciji. Molske mase so vsote po atomih enote (g/mol). Kristaliničnost izhaja iz seštevanja prostornin obeh faz. Guma: prosta energija idealnega zamreženega elastomera na enoto prostornine
(`energija`) je −T-krat entropija verig, −R/2·(tr FᵀF − 3) na mol verig, ρ/M_c molov verig na prostornino; napetosti sta odvoda te energije po strigu in raztezku. Stena cevi je kolobar
(Lebesguova mera v ravnini) krat dolžina. Sile so v N, dolžine v m, napetosti v Pa, temperature v K, gostote v g/cm³ ali kg/m³. »≈« so meje na pol enote zadnjega zapisanega mesta, za
natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija. Carothersova enačba: enaki množini obeh vrst skupin, vsaka nova vez združi dve molekuli v eno.
Ni v Leanu: značilne vrednosti modulov, gostot, T_g, T_m in PDI (podatki), oblike verig in taktičnost, lamele in sferoliti, steklasti prehod, delitev na termoplaste, duromere in elastomere,
viskoelastičnost, izpeljava entropije ene verige (statistična fizika), Flory-Foxova zveza (tu predpostavka), primerjava kristaliničnosti in uporabe PE-HD in PE-LD, PDI mešanice,
uporaba v stroki, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_MATINZ.Polimeri

open Real MeasureTheory Set

/-! ## Orodje: vzorec verig -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

section
variable {ι : Type*} [Fintype ι]

/-- Številski delež verig razreda i v vzorcu z N i verigami razreda i. -/
noncomputable def x (N : ι → ℝ) (i : ι) : ℝ := N i / ∑ j, N j
/-- Masni delež razreda i: masa vseh verig razreda, deljena z maso vzorca. -/
noncomputable def w (N M : ι → ℝ) (i : ι) : ℝ := N i * M i / ∑ j, N j * M j
/-- Številsko povprečje molske mase. -/
noncomputable def Mn (N M : ι → ℝ) : ℝ := ∑ i, x N i * M i
/-- Masno povprečje molske mase. -/
noncomputable def Mw (N M : ι → ℝ) : ℝ := ∑ i, w N M i * M i
/-- Vzorec: razredov je vsaj en, vsak ima pozitivno število verig in pozitivno molsko maso. -/
def Vzorec (N M : ι → ℝ) : Prop := Nonempty ι ∧ ∀ i, 0 < N i ∧ 0 < M i

/-- pomozno -/
theorem vsoti {N M : ι → ℝ} (h : Vzorec N M) : 0 < ∑ j, N j ∧ 0 < ∑ j, N j * M j := by
  have := h.1
  exact ⟨Finset.sum_pos (fun i _ => (h.2 i).1) Finset.univ_nonempty, Finset.sum_pos (fun i _ => mul_pos (h.2 i).1 (h.2 i).2) Finset.univ_nonempty⟩

/-- pomozno -/
theorem mn_eq (N M : ι → ℝ) : Mn N M = (∑ j, N j * M j) / ∑ j, N j := by
  rw [Mn, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [x]; ring

/-- pomozno -/
theorem mw_eq (N M : ι → ℝ) : Mw N M = (∑ j, N j * M j ^ 2) / ∑ j, N j * M j := by
  rw [Mw, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [w]; ring

/-- pomozno -/
theorem mn_poz {N M : ι → ℝ} (h : Vzorec N M) : 0 < Mn N M := by rw [mn_eq]; exact div_pos (vsoti h).2 (vsoti h).1

/-- pomozno -/
theorem deleza {N M : ι → ℝ} (h : Vzorec N M) : ∑ i, x N i = 1 ∧ ∑ i, w N M i = 1 ∧ (∀ i, 0 < x N i) ∧ ∀ i, w N M i = x N i * M i / Mn N M := by
  have a := vsoti h
  refine ⟨?_, ?_, fun i => div_pos (h.2 i).1 a.1, fun i => ?_⟩
  · simp only [x]; rw [← Finset.sum_div, div_self a.1.ne']
  · simp only [w]; rw [← Finset.sum_div, div_self a.2.ne']
  · have := a.1; have := a.2
    rw [w, x, mn_eq]; field_simp

/-- pomozno -/
theorem mw_x {N M : ι → ℝ} (h : Vzorec N M) : Mw N M = (∑ i, x N i * M i ^ 2) / Mn N M := by
  rw [Mw, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [(deleza h).2.2.2 i]; ring

/-- Varianca porazdelitve števila verig. -/
noncomputable def s2 (N M : ι → ℝ) : ℝ := ∑ i, x N i * (M i - Mn N M) ^ 2

/-- pomozno -/
theorem varianca {N M : ι → ℝ} (h : Vzorec N M) : s2 N M = ∑ i, x N i * M i ^ 2 - 2 * Mn N M * ∑ i, x N i * M i + Mn N M ^ 2 * ∑ i, x N i ∧
    s2 N M = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 := by
  have a : s2 N M = ∑ i, x N i * M i ^ 2 - 2 * Mn N M * ∑ i, x N i * M i + Mn N M ^ 2 * ∑ i, x N i := by
    rw [s2, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  refine ⟨a, ?_⟩
  rw [a, (deleza h).1, show ∑ i, x N i * M i = Mn N M from rfl]; ring

/-- pomozno -/
theorem s2_nenegativna {N M : ι → ℝ} (h : Vzorec N M) : 0 ≤ s2 N M := Finset.sum_nonneg fun i _ => mul_nonneg ((deleza h).2.2.1 i).le (sq_nonneg _)

/-- pomozno -/
theorem s2_nic {N M : ι → ℝ} (h : Vzorec N M) : (s2 N M = 0 ↔ ∀ i, M i = Mn N M) ∧ ((∀ i, M i = Mn N M) ↔ ∀ i j, M i = M j) := by
  constructor
  · rw [s2, Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg ((deleza h).2.2.1 i).le (sq_nonneg _)]
    constructor
    · intro g i
      have := g i (Finset.mem_univ i)
      rcases mul_eq_zero.1 this with k | k
      · exact absurd k ((deleza h).2.2.1 i).ne'
      · exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k)
    · intro g i _; rw [g i]; simp
  · constructor
    · intro g i j; rw [g i, g j]
    · intro g i
      have : Mn N M = ∑ j, x N j * M i := Finset.sum_congr rfl fun j _ => by rw [g j i]
      rw [this, ← Finset.sum_mul, (deleza h).1, one_mul]

/-- pomozno -/
theorem razlika {N M : ι → ℝ} (h : Vzorec N M) : Mw N M * Mn N M = Mn N M ^ 2 + s2 N M ∧ Mw N M = Mn N M + s2 N M / Mn N M := by
  have p := mn_poz h
  have a : Mw N M * Mn N M = Mn N M ^ 2 + s2 N M := by rw [mw_x h, (varianca h).2]; field_simp; ring
  refine ⟨a, ?_⟩
  field_simp; linarith

/-- Masno povprečje ni manjše od številskega; enakost velja natanko pri enakih verigah.
pomozno -/
theorem neenakost {N M : ι → ℝ} (h : Vzorec N M) : Mn N M ≤ Mw N M ∧ (Mw N M = Mn N M ↔ ∀ i j, M i = M j) := by
  have p := mn_poz h
  have r := (razlika h).2
  refine ⟨by rw [r]; linarith [div_nonneg (s2_nenegativna h) p.le], ?_⟩
  rw [r, add_eq_left, div_eq_zero_iff, or_iff_left p.ne', (s2_nic h).1, (s2_nic h).2]

/-- Podane so mase razredov m (množina verig razreda je m/M).
pomozno -/
theorem iz_mas {N M m : ι → ℝ} (h : Vzorec N M) (hm : ∀ i, N i = m i / M i) :
    Mn N M = (∑ i, m i) / ∑ i, m i / M i ∧ Mw N M = (∑ i, m i * M i) / ∑ i, m i ∧ ∀ i, w N M i = m i / ∑ j, m j := by
  have e : ∀ i, N i * M i = m i := fun i => by rw [hm i, div_mul_cancel₀ _ (h.2 i).2.ne']
  have k : ∑ i, N i * M i = ∑ i, m i := Finset.sum_congr rfl fun i _ => e i
  refine ⟨by rw [mn_eq, k]; simp only [hm], ?_, fun i => by rw [w, k, e i]⟩
  rw [mw_eq, k]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by rw [sq, ← mul_assoc, e i]
end

/-- pomozno -/
theorem tri {a b c d e f : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e) (hf : 0 < f) : Vzorec ![a, b, c] ![d, e, f] :=
  ⟨⟨0⟩, fun i => by fin_cases i <;> simp [*]⟩

/-- pomozno -/
theorem dva {a b d e : ℝ} (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (he : 0 < e) : Vzorec ![a, b] ![d, e] :=
  ⟨⟨0⟩, fun i => by fin_cases i <;> simp [*]⟩

/-! ## Orodje: atomi -/

/-- Elementi v molekulah lekcije. -/
inductive El | C | H | O | N | Cl
  deriving DecidableEq

/-- Molekula ali ponavljajoča enota s c atomi C, h atomi H, o atomi O, n atomi N in k atomi Cl. -/
def mol (c h o n k : ℕ) : El → ℕ
  | .C => c | .H => h | .O => o | .N => n | .Cl => k

/-- Molske mase elementov v g/mol: C, H in Cl iz lekcije; O in N v tej lekciji nista uporabljena. -/
def A : El → ℝ
  | .C => 12.011 | .H => 1.008 | .O => 15.999 | .N => 14.007 | .Cl => 35.45

/-- Molska masa: vsota po atomih. -/
def molska (f : El → ℕ) : ℝ := f .C * A .C + f .H * A .H + f .O * A .O + f .N * A .N + f .Cl * A .Cl

/-- Skupina CH₂. -/
def CH2 : El → ℕ := mol 1 2 0 0 0

/-! ## Razlaga -/

/-- Verige razreda i imajo u i enot z molsko maso M₀: povprečno število enot na verigo je Mn/M₀.
trditev: UNI-ULFKKT-MATINZ/polimeri#stopnja-polimerizacije
besedilo: »$$n = \frac{M_n}{M_0},$$« -/
theorem stopnja_polimerizacije {ι : Type} [Fintype ι] (N u : ι → ℝ) (M₀ : ℝ) (h0 : 0 < M₀) : ∑ i, x N i * u i = Mn N (fun i => u i * M₀) / M₀ := by
  rw [Mn, Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by field_simp

example := stopnja_polimerizacije (![3, 5]) (![1000, 2000]) 28.054 (by norm_num)

/-- Masni delež: masa verig razreda (N i verig z maso M i/N_A), deljena z maso vseh verig; oba deleža se seštejeta v 1.
trditev: UNI-ULFKKT-MATINZ/polimeri#deleza
besedilo: »delež verig je $x_i = N_i/\sum N_j$, masni delež pa $w_i = N_iM_i/\sum N_jM_j$. **Številsko povprečje** in **masno povprečje** molske mase sta« -/
theorem deleza_verig {ι : Type} [Fintype ι] (N M : ι → ℝ) (NA : ℝ) (hA : 0 < NA) (h : Vzorec N M) :
    (∀ i, x N i = N i / ∑ j, N j) ∧ (∀ i, N i * (M i / NA) / ∑ j, N j * (M j / NA) = N i * M i / ∑ j, N j * M j) ∧ ∑ i, x N i = 1 ∧ ∑ i, w N M i = 1 := by
  refine ⟨fun _ => rfl, fun i => ?_, (deleza h).1, (deleza h).2.1⟩
  have : ∑ j, N j * (M j / NA) = (∑ j, N j * M j) / NA := by rw [Finset.sum_div]; exact Finset.sum_congr rfl fun j _ => by ring
  have := (vsoti h).2
  rw [‹∑ j, N j * (M j / NA) = _›]; field_simp

example := deleza_verig (![3, 5]) (![1000, 2000]) 6.022e23 (by norm_num) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Povprečji: Mn je masa vzorca, deljena s številom verig, Mw je ΣNM²/ΣNM.
trditev: UNI-ULFKKT-MATINZ/polimeri#povprecji
besedilo: »$$M_n = \sum_i x_iM_i, \qquad M_w = \sum_i w_iM_i.$$« -/
theorem povprecji {ι : Type} [Fintype ι] (N M : ι → ℝ) : Mn N M = ∑ i, x N i * M i ∧ Mn N M = (∑ i, N i * M i) / ∑ i, N i ∧ Mw N M = ∑ i, w N M i * M i ∧
    Mw N M = (∑ i, N i * M i ^ 2) / ∑ i, N i * M i := ⟨rfl, mn_eq N M, rfl, mw_eq N M⟩

/-- Neenakost povprečij s pogojem enakosti.
trditev: UNI-ULFKKT-MATINZ/polimeri#izrek
besedilo: »**Izrek.** Za vsak vzorec je $M_w \ge M_n$; enakost velja natanko tedaj, ko imajo vse verige enako molsko maso.« -/
theorem izrek {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mn N M ≤ Mw N M ∧ (Mw N M = Mn N M ↔ ∀ i j, M i = M j) := neenakost h

example := izrek (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Koraki dokaza; s2 je varianca porazdelitve števila verig.
trditev: UNI-ULFKKT-MATINZ/polimeri#dokaz
besedilo: »Iz definicij je $M_w = \dfrac{\sum N_iM_i^2}{\sum N_iM_i} = \dfrac{\sum x_iM_i^2}{M_n}$. Varianca porazdelitve števila verig je $s^2 = \sum x_i(M_i - M_n)^2 = \sum x_iM_i^2 - M_n^2 \ge 0$. Torej je $M_wM_n = M_n^2 + s^2 \ge M_n^2$ in $M_w = M_n + s^2/M_n \ge M_n$. Enakost velja le pri $s^2 = 0$, ko so vse $M_i$ enake.« -/
theorem dokaz {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M = (∑ i, N i * M i ^ 2) / ∑ i, N i * M i ∧ Mw N M = (∑ i, x N i * M i ^ 2) / Mn N M ∧
    s2 N M = ∑ i, x N i * (M i - Mn N M) ^ 2 ∧ s2 N M = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 ∧ 0 ≤ s2 N M ∧ Mw N M * Mn N M = Mn N M ^ 2 + s2 N M ∧ Mn N M ^ 2 + s2 N M ≥ Mn N M ^ 2 ∧
    Mw N M = Mn N M + s2 N M / Mn N M ∧ Mw N M ≥ Mn N M ∧ (Mw N M = Mn N M ↔ s2 N M = 0) ∧ (s2 N M = 0 ↔ ∀ i j, M i = M j) := by
  have p := s2_nenegativna h
  refine ⟨mw_eq N M, mw_x h, rfl, (varianca h).2, p, (razlika h).1, by linarith, (razlika h).2, (neenakost h).1, ?_, (s2_nic h).1.trans (s2_nic h).2⟩
  rw [(neenakost h).2, ← (s2_nic h).2, (s2_nic h).1]

example := dokaz (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem krist {c ρ a b m : ℝ} (hρ : 0 < ρ) (ha : 0 < a) (hab : a < b) (hm : 0 < m) : m / ρ = c * m / b + (1 - c) * m / a ↔ c = b * (ρ - a) / (ρ * (b - a)) := by
  have hb : 0 < b := ha.trans hab
  have hd : 0 < b - a := by linarith
  rw [eq_div_iff (by positivity)]
  field_simp
  constructor <;> intro h <;> linarith

/-- Kristaliničnost χ iz gostote vzorca ρ (ρ_c gostota kristalne, ρ_a amorfne faze): prostornini kristalnega in amorfnega dela sta skupaj prostornina vzorca z maso m.
trditev: UNI-ULFKKT-MATINZ/polimeri#kristalinicnost
besedilo: »$$\chi = \frac{\rho_c\,(\rho - \rho_a)}{\rho\,(\rho_c - \rho_a)}.$$« -/
theorem kristalinicnost (χ ρ ρa ρc m : ℝ) (hρ : 0 < ρ) (ha : 0 < ρa) (hc : ρa < ρc) (hm : 0 < m) : m / ρ = χ * m / ρc + (1 - χ) * m / ρa ↔ χ = ρc * (ρ - ρa) / (ρ * (ρc - ρa)) :=
  krist hρ ha hc hm

example := kristalinicnost 0.722 0.955 0.855 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava po korakih.
trditev: UNI-ULFKKT-MATINZ/polimeri#izpeljava-kristalinicnosti
besedilo: »Prostornini se seštejeta: $\dfrac{m}{\rho} = \dfrac{\chi m}{\rho_c} + \dfrac{(1-\chi)m}{\rho_a}$. Delimo z $m$ in izrazimo $\chi$: $\chi\left(\dfrac{1}{\rho_a} - \dfrac{1}{\rho_c}\right) = \dfrac{1}{\rho_a} - \dfrac{1}{\rho}$, kar po množenju z $\rho\rho_a\rho_c$ da zgornjo formulo.« -/
theorem izpeljava_kristalinicnosti (χ ρ ρa ρc m : ℝ) (hρ : 0 < ρ) (ha : 0 < ρa) (hc : ρa < ρc) (hm : 0 < m) (h : m / ρ = χ * m / ρc + (1 - χ) * m / ρa) :
    χ * (1 / ρa - 1 / ρc) = 1 / ρa - 1 / ρ ∧ χ * (1 / ρa - 1 / ρc) * (ρ * ρa * ρc) = χ * ρ * (ρc - ρa) ∧ (1 / ρa - 1 / ρ) * (ρ * ρa * ρc) = ρc * (ρ - ρa) ∧
      χ = ρc * (ρ - ρa) / (ρ * (ρc - ρa)) := by
  have hb : 0 < ρc := ha.trans hc
  refine ⟨?_, by field_simp, by field_simp, (krist hρ ha hc hm).1 h⟩
  have : m * (1 / ρ) = m * (χ / ρc + (1 - χ) / ρa) := by linear_combination h
  have := mul_left_cancel₀ hm.ne' this
  linear_combination this

example := izpeljava_kristalinicnosti _ 0.955 0.855 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((krist (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 rfl)

/-- Prosta energija idealne gume na enoto prostornine pri deformaciji F: ρ/M_c molov verig, entropija mola verig je −R/2·(tr FᵀF − 3). -/
noncomputable def energija (ρ R T Mc : ℝ) (F : Matrix (Fin 3) (Fin 3) ℝ) : ℝ := ρ / Mc * (-T * (-(R / 2) * ((F.transpose * F).trace - 3)))
/-- Strig za γ (prostornina se ohrani). -/
def strig (γ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, γ, 0; 0, 1, 0; 0, 0, 1]
/-- Enoosni nateg z razmerjem dolžin l in ohranjeno prostornino. -/
noncomputable def nateg (l : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![l, 0, 0; 0, 1 / √l, 0; 0, 0, 1 / √l]

/-- pomozno -/
theorem e_strig (ρ R T Mc γ : ℝ) : energija ρ R T Mc (strig γ) = ρ * R * T / Mc / 2 * γ ^ 2 := by
  simp [energija, strig, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- pomozno -/
theorem e_nateg (ρ R T Mc : ℝ) {l : ℝ} (hl : 0 < l) : energija ρ R T Mc (nateg l) = ρ * R * T / Mc / 2 * (l ^ 2 + 2 / l - 3) := by
  have : (√l)⁻¹ * (√l)⁻¹ = l⁻¹ := by rw [← mul_inv, Real.mul_self_sqrt hl.le]
  simp [energija, nateg, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_three, this]
  ring

/-- pomozno -/
theorem napetost (ρ R T Mc : ℝ) {l : ℝ} (hl : 0 < l) : HasDerivAt (fun l => energija ρ R T Mc (nateg l)) (ρ * R * T / Mc * (l - 1 / l ^ 2)) l := by
  have d : HasDerivAt (fun l : ℝ => ρ * R * T / Mc / 2 * (l ^ 2 + 2 * l⁻¹ - 3)) (ρ * R * T / Mc * (l - 1 / l ^ 2)) l :=
    ((((hasDerivAt_pow 2 l).add ((hasDerivAt_inv hl.ne').const_mul 2)).sub_const 3).const_mul _).congr_deriv (by field_simp; ring)
  refine d.congr_of_eventuallyEq ?_
  filter_upwards [lt_mem_nhds hl] with y hy
  rw [e_nateg _ _ _ _ hy]; ring

/-- Strižna napetost je odvod proste energije po strigu γ; sorazmerna je z γ, sorazmernostni faktor (strižni modul) je ρRT/M_c. Strig ohrani prostornino.
trditev: UNI-ULFKKT-MATINZ/polimeri#strizni-modul
besedilo: »$$G = \frac{\rho RT}{M_c},$$« -/
theorem strizni_modul (ρ R T Mc γ : ℝ) : HasDerivAt (fun γ => energija ρ R T Mc (strig γ)) (ρ * R * T / Mc * γ) γ ∧ (strig γ).det = 1 := by
  refine ⟨?_, by simp [strig, Matrix.det_fin_three]⟩
  simp only [e_strig]
  exact ((hasDerivAt_pow 2 γ).const_mul _).congr_deriv (by push_cast; ring)

/-- Napetost na začetni presek je odvod proste energije po λ pri ohranjeni prostornini; naklon krivulje σ(λ) pri λ = 1 (Youngov modul) je 3G.
trditev: UNI-ULFKKT-MATINZ/polimeri#gumijasta-napetost
besedilo: »pri majhnih deformacijah je $E = 3G$. Pri raztezku $\lambda = L/L_0$ je napetost glede na začetni presek $\sigma = G\,(\lambda - 1/\lambda^2)$.« -/
theorem gumijasta_napetost (ρ R T Mc G l : ℝ) (hG : G = ρ * R * T / Mc) (hl : 0 < l) : (nateg l).det = 1 ∧ HasDerivAt (fun l => energija ρ R T Mc (nateg l)) (G * (l - 1 / l ^ 2)) l ∧
    HasDerivAt (fun l => G * (l - 1 / l ^ 2)) (3 * G) 1 := by
  refine ⟨?_, hG ▸ napetost ρ R T Mc hl, ?_⟩
  · have : (√l)⁻¹ * (√l)⁻¹ = l⁻¹ := by rw [← mul_inv, Real.mul_self_sqrt hl.le]
    simp [nateg, Matrix.det_fin_three]
    rw [mul_assoc, this]; field_simp
  · have d : HasDerivAt (fun l : ℝ => G * (l - (l ^ 2)⁻¹)) (3 * G) 1 :=
      (((hasDerivAt_id' (1 : ℝ)).sub ((hasDerivAt_pow 2 (1 : ℝ)).inv (by norm_num))).const_mul G).congr_deriv (by norm_num; ring)
    simpa only [one_div] using d

example := gumijasta_napetost 920 8.314 293.15 5 _ 2 rfl (by norm_num)

/-- pomozno -/
theorem raste {a b : ℝ} (ha : 0 < a) (h : a ≤ b) : a - 1 / a ^ 2 ≤ b - 1 / b ^ 2 := by
  have : 1 / b ^ 2 ≤ 1 / a ^ 2 := by gcongr
  linarith

/-- Trak pod stalno napetostjo σ > 0 (utež) pri višji temperaturi: razmerje dolžin je manjše.
trditev: UNI-ULFKKT-MATINZ/polimeri#trak-se-skrci
besedilo: »$G$ je sorazmeren s temperaturo $T$. Ko trak segrejemo, se sila pri isti dolžini poveča; ker utež ostane enaka, se trak skrči, dokler se sila ne izenači s težo.« -/
theorem trak_se_skrci (ρ R Mc T U σ l k : ℝ) (hρ : 0 < ρ) (hR : 0 < R) (hM : 0 < Mc) (hT : 0 < T) (hU : T < U) (hσ : 0 < σ) (hl : 0 < l)
    (h1 : σ = ρ * R * T / Mc * (l - 1 / l ^ 2)) (h2 : σ = ρ * R * U / Mc * (k - 1 / k ^ 2)) :
    ρ * R * U / Mc / (ρ * R * T / Mc) = U / T ∧ ρ * R * T / Mc * (l - 1 / l ^ 2) < ρ * R * U / Mc * (l - 1 / l ^ 2) ∧ k < l := by
  have a : ρ * R * T / Mc < ρ * R * U / Mc := by gcongr
  have a0 : 0 < ρ * R * T / Mc := by positivity
  have p : 0 < l - 1 / l ^ 2 := by
    by_contra hn; push Not at hn
    have := mul_nonpos_of_nonneg_of_nonpos a0.le hn
    linarith
  have s := mul_lt_mul_of_pos_right a p
  refine ⟨by field_simp, s, ?_⟩
  by_contra hn; push Not at hn
  have q := mul_le_mul_of_nonneg_left (raste hl hn) (a0.trans a).le
  linarith

example := trak_se_skrci 920 8.314 5 300 (300 * 1.75 / (1.5 - 1 / 1.5 ^ 2)) _ 2 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rfl (by norm_num)

/-! ## Primeri -/

/-- Veriga iz n enot z molsko maso M₀ ima molsko maso nM₀; velja tudi za povprečji.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-1-obrazec
besedilo: »$n = \dfrac{M_n}{M_0}$« -/
theorem primer_1_obrazec {ι : Type} [Fintype ι] (N u : ι → ℝ) (M₀ n : ℝ) (h0 : 0 < M₀) (hn : n = ∑ i, x N i * u i) : n = Mn N (fun i => u i * M₀) / M₀ ∧ Mn N (fun i => u i * M₀) = n * M₀ := by
  have e := stopnja_polimerizacije N u M₀ h0
  refine ⟨hn.trans e, ?_⟩
  rw [hn, e, div_mul_cancel₀ _ h0.ne']

example := primer_1_obrazec (![3, 5]) (![1000, 2000]) 28.054 _ (by norm_num) rfl

/-- Enota PE iz dveh skupin CH₂.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-1-enota-pe
besedilo: »Ponavljajoča enota PE je $\mathrm{C_2H_4}$: $M_0 = 2 \cdot 12{,}011 + 4 \cdot 1{,}008 = 28{,}054\,\mathrm{g/mol}$.« -/
theorem primer_1_enota_pe : CH2 + CH2 = mol 2 4 0 0 0 ∧ molska (mol 2 4 0 0 0) = 2 * 12.011 + 4 * 1.008 ∧ molska (mol 2 4 0 0 0) = 28.054 := by
  refine ⟨by funext e; cases e <;> rfl, ?_, ?_⟩ <;> norm_num [molska, mol, A]

/-- Stopnja polimerizacije PE (na enoto natančno).
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-1-pe
besedilo: »$n_\mathrm{PE} = 140\,000/28{,}054 \approx 4990$.« -/
theorem primer_1_pe (n : ℝ) (h : 140000 = n * molska (mol 2 4 0 0 0)) : n = 140000 / 28.054 ∧ |n - 4990| < 0.5 := by
  rw [primer_1_enota_pe.2.2] at h
  have e : n = 140000 / 28.054 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := primer_1_pe (140000 / 28.054) (by rw [primer_1_enota_pe.2.2]; norm_num)

/-- Enota PVC iz CH₂ in CHCl.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-1-enota-pvc
besedilo: »Enota PVC je $\mathrm{C_2H_3Cl}$: $M_0 = 2 \cdot 12{,}011 + 3 \cdot 1{,}008 + 35{,}45 = 62{,}496\,\mathrm{g/mol}$.« -/
theorem primer_1_enota_pvc : CH2 + mol 1 1 0 0 1 = mol 2 3 0 0 1 ∧ molska (mol 2 3 0 0 1) = 2 * 12.011 + 3 * 1.008 + 35.45 ∧ molska (mol 2 3 0 0 1) = 62.496 := by
  refine ⟨by funext e; cases e <;> rfl, ?_, ?_⟩ <;> norm_num [molska, mol, A]

/-- Stopnja polimerizacije PVC.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-1-pvc
besedilo: »$n_\mathrm{PVC} = 100\,000/62{,}496 \approx 1600$.« -/
theorem primer_1_pvc (n : ℝ) (h : 100000 = n * molska (mol 2 3 0 0 1)) : n = 100000 / 62.496 ∧ |n - 1600| < 0.5 := by
  rw [primer_1_enota_pvc.2.2] at h
  have e : n = 100000 / 62.496 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := primer_1_pvc (100000 / 62.496) (by rw [primer_1_enota_pvc.2.2]; norm_num)

/-- Povprečji iz mas frakcij m i.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-obrazci
besedilo: »$n_i = \dfrac{m_i}{M_i}$, $M_n = \dfrac{\sum m_i}{\sum n_i}$, $M_w = \dfrac{\sum m_iM_i}{\sum m_i}$, $\mathrm{PDI} = \dfrac{M_w}{M_n}$« -/
theorem primer_2_obrazci {ι : Type} [Fintype ι] (n M m : ι → ℝ) (h : Vzorec n M) (hm : ∀ i, m i = n i * M i) :
    (∀ i, n i = m i / M i) ∧ Mn n M = (∑ i, m i) / ∑ i, n i ∧ Mw n M = (∑ i, m i * M i) / ∑ i, m i := by
  have a : ∀ i, n i = m i / M i := fun i => by rw [hm i, mul_div_cancel_right₀ _ (h.2 i).2.ne']
  exact ⟨a, by rw [mn_eq]; simp only [hm], (iz_mas h a).2.1⟩

example := primer_2_obrazci (![3, 5]) (![1000, 2000]) (![3000, 10000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by intro i; fin_cases i <;> norm_num)

/-- Molske mase frakcij v primeru 2. -/
def M2 : Fin 3 → ℝ := ![20000, 50000, 100000]
/-- Mase frakcij v gramih. -/
def m2 : Fin 3 → ℝ := ![30, 50, 20]

/-- Množine verig v frakcijah: edina rešitev enačb m = nM.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-mnozine
besedilo: »izračunamo množine verig: $n_1 = 30/20\,000\,\mathrm{mol} = 0{,}0015\,\mathrm{mol}$, $n_2 = 50/50\,000\,\mathrm{mol} = 0{,}0010\,\mathrm{mol}$, $n_3 = 20/100\,000\,\mathrm{mol} = 0{,}0002\,\mathrm{mol}$.« -/
theorem primer_2_mnozine (n : Fin 3 → ℝ) (h : ∀ i, m2 i = n i * M2 i) : n 0 = 30 / 20000 ∧ n 0 = 0.0015 ∧ n 1 = 50 / 50000 ∧ n 1 = 0.0010 ∧ n 2 = 20 / 100000 ∧ n 2 = 0.0002 := by
  have a := h 0
  have b := h 1
  have c := h 2
  simp [m2, M2] at a b c
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- Zgled za frakcije.
pomozno -/
theorem frakcije : (∀ i, m2 i = (![0.0015, 0.0010, 0.0002] : Fin 3 → ℝ) i * M2 i) ∧ Vzorec ![0.0015, 0.0010, 0.0002] M2 :=
  ⟨by intro i; fin_cases i <;> norm_num [m2, M2], tri (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := primer_2_mnozine _ frakcije.1

/-- pomozno -/
theorem p2 {n : Fin 3 → ℝ} (hn : Vzorec n M2) (h : ∀ i, m2 i = n i * M2 i) : ∑ i, n i = 0.0027 ∧ ∑ i, m2 i = 100 ∧ Mn n M2 = 100 / 0.0027 ∧ Mw n M2 = 51000 := by
  have a := primer_2_mnozine n h
  have s : ∑ i, n i = 0.0027 := by rw [Fin.sum_univ_three, a.2.1, a.2.2.2.1, a.2.2.2.2.2]; norm_num
  have t : ∑ i, m2 i = 100 := by simp [Fin.sum_univ_three, m2]; norm_num
  have b := primer_2_obrazci n M2 m2 hn h
  refine ⟨s, t, by rw [b.2.1, s, t], ?_⟩
  rw [b.2.2, t]; simp [Fin.sum_univ_three, m2, M2]; norm_num

/-- Številsko povprečje (na tisoč natančno).
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-stevilsko
besedilo: »Skupaj $0{,}0027\,\mathrm{mol}$ verig v $100\,\mathrm{g}$: $M_n = 100/0{,}0027\,\mathrm{g/mol} \approx 37\,000\,\mathrm{g/mol}$.« -/
theorem primer_2_stevilsko (n : Fin 3 → ℝ) (hn : Vzorec n M2) (h : ∀ i, m2 i = n i * M2 i) : ∑ i, n i = 0.0027 ∧ ∑ i, m2 i = 100 ∧ Mn n M2 = 100 / 0.0027 ∧ |Mn n M2 - 37000| < 500 := by
  have a := p2 hn h
  exact ⟨a.1, a.2.1, a.2.2.1, by rw [a.2.2.1]; norm_num [abs_lt]⟩

example := primer_2_stevilsko _ frakcije.2 frakcije.1

/-- Masni deleži in masno povprečje.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-masno
besedilo: »Masni deleži so $0{,}30$; $0{,}50$ in $0{,}20$: $M_w = 0{,}30 \cdot 20\,000 + 0{,}50 \cdot 50\,000 + 0{,}20 \cdot 100\,000 = 51\,000\,\mathrm{g/mol}$.« -/
theorem primer_2_masno (n : Fin 3 → ℝ) (hn : Vzorec n M2) (h : ∀ i, m2 i = n i * M2 i) : w n M2 0 = 0.30 ∧ w n M2 1 = 0.50 ∧ w n M2 2 = 0.20 ∧
    Mw n M2 = 0.30 * 20000 + 0.50 * 50000 + 0.20 * 100000 ∧ Mw n M2 = 51000 := by
  have a := p2 hn h
  have b := (iz_mas hn (primer_2_obrazci n M2 m2 hn h).1).2.2
  refine ⟨?_, ?_, ?_, by rw [a.2.2.2]; norm_num, a.2.2.2⟩ <;> rw [b, a.2.1] <;> norm_num [m2]

example := primer_2_masno _ frakcije.2 frakcije.1

/-- Indeks polidisperznosti, natančno in z zaokroženim Mn.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-pdi
besedilo: »$\mathrm{PDI} = 51\,000/37\,037 \approx 1{,}38$.« -/
theorem primer_2_pdi (n : Fin 3 → ℝ) (hn : Vzorec n M2) (h : ∀ i, m2 i = n i * M2 i) : |Mw n M2 / Mn n M2 - 1.38| < 0.005 ∧ |(51000 : ℝ) / 37037 - 1.38| < 0.005 := by
  have a := p2 hn h
  rw [a.2.2.1, a.2.2.2]; norm_num [abs_lt]

example := primer_2_pdi _ frakcije.2 frakcije.1

/-- Povprečji, indeks in številski delež prve (najkrajše) frakcije.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-2-odgovor
besedilo: »Odgovor: $M_n \approx 37\,000\,\mathrm{g/mol}$, $M_w = 51\,000\,\mathrm{g/mol}$, $\mathrm{PDI} \approx 1{,}38$. Številsko povprečje je nižje, ker je med verigami več kot polovica najkrajših (delež verig prve frakcije je $0{,}0015/0{,}0027 \approx 0{,}56$).« -/
theorem primer_2_odgovor (n : Fin 3 → ℝ) (hn : Vzorec n M2) (h : ∀ i, m2 i = n i * M2 i) : |Mn n M2 - 37000| < 500 ∧ Mw n M2 = 51000 ∧ |Mw n M2 / Mn n M2 - 1.38| < 0.005 ∧
    Mn n M2 < Mw n M2 ∧ x n 0 = 0.0015 / 0.0027 ∧ 1 / 2 < x n 0 ∧ |x n 0 - 0.56| < 0.005 ∧ ∀ i, M2 0 ≤ M2 i := by
  have a := p2 hn h
  have b : x n 0 = 0.0015 / 0.0027 := by rw [x, a.1, (primer_2_mnozine n h).2.1]
  refine ⟨(primer_2_stevilsko n hn h).2.2.2, a.2.2.2, (primer_2_pdi n hn h).1, by rw [a.2.2.1, a.2.2.2]; norm_num, b, by rw [b]; norm_num, by rw [b]; norm_num [abs_lt], ?_⟩
  intro i; fin_cases i <;> norm_num [M2]

example := primer_2_odgovor _ frakcije.2 frakcije.1

/-- Prerez stene cevi: kolobar med krogoma s premeroma D in d. -/
noncomputable def stena (D d : ℝ) : ℝ := volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (D / 2) \ Metric.ball 0 (d / 2))

/-- pomozno -/
theorem stena_eq {D d : ℝ} (hd : 0 ≤ d) (h : d ≤ D) : stena D d = π / 4 * (D ^ 2 - d ^ 2) := by
  have k : ∀ r : ℝ, 0 ≤ r → volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r) = π * r ^ 2 := fun r hr => by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal pi_pos.le]; ring
  rw [stena, measureReal_sdiff (Metric.ball_subset_ball (by linarith)) Metric.isOpen_ball.measurableSet, k _ (by linarith), k _ (by linarith)]; ring

/-- Kristaliničnost, prostornina stene cevi (kolobar krat dolžina), masa in masa kristalne faze (vzorec z maso m: kristalni del je χm).
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-obrazci
besedilo: »$\chi = \dfrac{\rho_c(\rho - \rho_a)}{\rho(\rho_c - \rho_a)}$, $V = \dfrac{\pi}{4}(D^2 - d^2)L$ z $d = D - 2t$, $m = \rho V$, $m_c = \chi m$« -/
theorem primer_3_obrazci (χ ρ ρa ρc D d t L : ℝ) (hρ : 0 < ρ) (ha : 0 < ρa) (hc : ρa < ρc) (ht : 0 < t) (hd : d = D - 2 * t) (h0 : 0 ≤ d) (hL : 0 < L)
    (h : ρ * (stena D d * L) / ρ = χ * (ρ * (stena D d * L)) / ρc + (1 - χ) * (ρ * (stena D d * L)) / ρa) :
    χ = ρc * (ρ - ρa) / (ρ * (ρc - ρa)) ∧ stena D d * L = π / 4 * (D ^ 2 - d ^ 2) * L ∧ χ * (ρ * (stena D d * L)) + (1 - χ) * (ρ * (stena D d * L)) = ρ * (stena D d * L) := by
  have e := stena_eq h0 (by linarith : d ≤ D)
  have p : 0 < stena D d := by rw [e]; exact mul_pos (by have := pi_pos; positivity) (by nlinarith)
  exact ⟨(krist hρ ha hc (by positivity)).1 h, by rw [e], by ring⟩

example := primer_3_obrazci (1 * (0.955 - 0.855) / (0.955 * (1 - 0.855))) 0.955 0.855 1 0.110 0.090 0.010 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) ((krist (by norm_num) (by norm_num) (by norm_num) (by rw [stena_eq (by norm_num) (by norm_num)]; have := pi_pos; positivity)).2 rfl)

/-- Kristaliničnost cevi, natančno in z zaokroženim imenovalcem.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-cev
besedilo: »a) $\chi = \dfrac{1{,}00 \cdot (0{,}955 - 0{,}855)}{0{,}955 \cdot (1{,}00 - 0{,}855)} = \dfrac{0{,}100}{0{,}1385} \approx 0{,}722$.« -/
theorem primer_3_cev (χ m : ℝ) (hm : 0 < m) (h : m / 0.955 = χ * m / 1.00 + (1 - χ) * m / 0.855) :
    χ = 1.00 * (0.955 - 0.855) / (0.955 * (1.00 - 0.855)) ∧ |χ - 0.722| < 0.0005 ∧ |(0.955 : ℝ) * (1.00 - 0.855) - 0.1385| < 0.00005 ∧ |(0.100 : ℝ) / 0.1385 - 0.722| < 0.0005 := by
  have e := (krist (by norm_num) (by norm_num) (by norm_num) hm).1 h
  exact ⟨e, by rw [e]; norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩

example := primer_3_cev _ 1 one_pos ((krist (by norm_num) (by norm_num) (by norm_num) one_pos).2 rfl)

/-- pomozno -/
theorem v_cev : stena 0.110 0.090 = π * 0.001 := by rw [stena_eq (by norm_num) (by norm_num)]; ring

/-- Notranji premer in prostornina stene na meter.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-prostornina
besedilo: »Notranji premer je $d = 0{,}110 - 2 \cdot 0{,}010 = 0{,}090\,\mathrm{m}$. Prostornina stene na meter: $V = \tfrac{\pi}{4}(0{,}110^2 - 0{,}090^2) \cdot 1{,}0\,\mathrm{m^3} \approx 3{,}14 \cdot 10^{-3}\,\mathrm{m^3}$.« -/
theorem primer_3_prostornina : (0.110 : ℝ) - 2 * 0.010 = 0.090 ∧ stena 0.110 0.090 * 1.0 = π / 4 * (0.110 ^ 2 - 0.090 ^ 2) * 1.0 ∧ |stena 0.110 0.090 * 1.0 - 3.14e-3| < 0.005e-3 := by
  have := pi_gt_d4
  have := pi_lt_d4
  refine ⟨by norm_num, by rw [stena_eq (by norm_num) (by norm_num)], ?_⟩
  rw [v_cev, abs_lt]; constructor <;> linarith

/-- Masa metra cevi in masa kristalne faze.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-masa
besedilo: »Masa: $m = 955\,\mathrm{kg/m^3} \cdot 3{,}14 \cdot 10^{-3}\,\mathrm{m^3} \approx 3{,}00\,\mathrm{kg}$; kristalna faza $m_c = 0{,}722 \cdot 3{,}00\,\mathrm{kg} \approx 2{,}17\,\mathrm{kg}$.« -/
theorem primer_3_masa (χ m : ℝ) (hm : m = 955 * (stena 0.110 0.090 * 1.0)) (h : m / 0.955 = χ * m / 1.00 + (1 - χ) * m / 0.855) :
    |m - 3.00| < 0.005 ∧ |(955 : ℝ) * 3.14e-3 - 3.00| < 0.005 ∧ |χ * m - 2.17| < 0.005 ∧ |(0.722 : ℝ) * 3.00 - 2.17| < 0.005 := by
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  rw [v_cev] at hm
  have m0 : 0 < m := by rw [hm]; positivity
  have e := (krist (by norm_num) (by norm_num) (by norm_num) m0).1 h
  refine ⟨?_, by norm_num [abs_lt], ?_, by norm_num [abs_lt]⟩
  · rw [hm, abs_lt]; constructor <;> linarith
  · rw [show χ * m = 100 / 145 * π by rw [e, hm]; norm_num; ring, abs_lt]; constructor <;> linarith

example := primer_3_masa _ _ rfl ((krist (by norm_num) (by norm_num) (by norm_num) (by rw [v_cev]; positivity)).2 rfl)

/-- Kristaliničnost po toplotni obdelavi; večja je kot prej.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-obdelava
besedilo: »$\chi' = \dfrac{1{,}00 \cdot (0{,}965 - 0{,}855)}{0{,}965 \cdot 0{,}145} = \dfrac{0{,}110}{0{,}1399} \approx 0{,}786$« -/
theorem primer_3_obdelava (χ m : ℝ) (hm : 0 < m) (h : m / 0.965 = χ * m / 1.00 + (1 - χ) * m / 0.855) :
    χ = 1.00 * (0.965 - 0.855) / (0.965 * 0.145) ∧ |χ - 0.786| < 0.0005 ∧ |(0.965 : ℝ) * 0.145 - 0.1399| < 0.00005 ∧ |(0.110 : ℝ) / 0.1399 - 0.786| < 0.0005 := by
  have e := (krist (by norm_num) (by norm_num) (by norm_num) hm).1 h
  exact ⟨by rw [e]; norm_num, by rw [e]; norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩

example := primer_3_obdelava _ 1 one_pos ((krist (by norm_num) (by norm_num) (by norm_num) one_pos).2 rfl)

/-- Kristaliničnost folije iz PE-LD.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-3-folija
besedilo: »c) $\chi_\mathrm{LD} = \dfrac{1{,}00 \cdot (0{,}920 - 0{,}855)}{0{,}920 \cdot 0{,}145} = \dfrac{0{,}065}{0{,}1334} \approx 0{,}487$.« -/
theorem primer_3_folija (χ m : ℝ) (hm : 0 < m) (h : m / 0.920 = χ * m / 1.00 + (1 - χ) * m / 0.855) :
    χ = 1.00 * (0.920 - 0.855) / (0.920 * 0.145) ∧ (0.920 : ℝ) * 0.145 = 0.1334 ∧ χ = 0.065 / 0.1334 ∧ |χ - 0.487| < 0.0005 := by
  have e := (krist (by norm_num) (by norm_num) (by norm_num) hm).1 h
  exact ⟨by rw [e]; norm_num, by norm_num, by rw [e]; norm_num, by rw [e]; norm_num [abs_lt]⟩

example := primer_3_folija _ 1 one_pos ((krist (by norm_num) (by norm_num) (by norm_num) one_pos).2 rfl)

/-- Natezni modul (naklon napetosti pri λ = 1) je 3ρRT/M_c; molska masa med vozliščema iz modula.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-4-obrazec
besedilo: »$E = 3G = \dfrac{3\rho RT}{M_c}$, torej $M_c = \dfrac{3\rho RT}{E}$« -/
theorem primer_4_obrazec (E ρ R T Mc : ℝ) (hE : 0 < E) (hM : 0 < Mc) (h : HasDerivAt (fun l => ρ * R * T / Mc * (l - 1 / l ^ 2)) E 1) :
    E = 3 * (ρ * R * T / Mc) ∧ E = 3 * ρ * R * T / Mc ∧ Mc = 3 * ρ * R * T / E := by
  have e := h.unique (gumijasta_napetost ρ R T Mc _ 1 rfl one_pos).2.2
  refine ⟨e, by rw [e]; ring, ?_⟩
  rw [eq_div_iff hE.ne', e]; field_simp

example := primer_4_obrazec _ 920 8.314 300 4.6 (by norm_num) (by norm_num) (gumijasta_napetost 920 8.314 300 4.6 _ 1 rfl one_pos).2.2

/-- Molska masa med vozliščema (v kg/mol, na stotinko), pretvorba v g/mol in število enot izoprena.
trditev: UNI-ULFKKT-MATINZ/polimeri#primer-4-odgovor
besedilo: »$M_c = 6{,}88 \cdot 10^6/1{,}5 \cdot 10^6\,\mathrm{kg/mol} \approx 4{,}59\,\mathrm{kg/mol} = 4590\,\mathrm{g/mol}$, kar je okoli $4590/68{,}1 \approx 67$« -/
theorem primer_4_odgovor (Mc : ℝ) (h : 0 < Mc) (hE : 1.5e6 = 3 * (920 * 8.314 * 300 / Mc)) : |Mc - 4.59| < 0.005 ∧ |(6.88e6 : ℝ) / 1.5e6 - 4.59| < 0.005 ∧ |(3 : ℝ) * 920 * 8.314 * 300 - 6.88e6| < 0.005e6 ∧
    (4.59 : ℝ) * 1000 = 4590 ∧ |(4590 : ℝ) / 68.1 - 67| < 0.5 := by
  have e : Mc = 3 * 920 * 8.314 * 300 / 1.5e6 := by rw [eq_div_iff (by norm_num), hE]; field_simp
  exact ⟨by rw [e]; norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by norm_num, by norm_num [abs_lt]⟩

example := primer_4_odgovor (3 * 920 * 8.314 * 300 / 1.5e6) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Indeks polidisperznosti ni nikoli pod 1.
trditev: UNI-ULFKKT-MATINZ/polimeri#pdi-ni-pod-ena
besedilo: »Vedno velja $M_w \ge M_n$; rezultat $\mathrm{PDI} < 1$ je napaka v računu.« -/
theorem pdi_ni_pod_ena {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mn N M ≤ Mw N M ∧ ¬ Mw N M / Mn N M < 1 := by
  refine ⟨(neenakost h).1, ?_⟩
  rw [not_lt, le_div_iff₀ (mn_poz h), one_mul]; exact (neenakost h).1

example := pdi_ni_pod_ena (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- V vzorcu z maso m in deležem χ kristalne faze je njen volumski delež (ρ − ρ_a)/(ρ_c − ρ_a); masni delež ima še faktor ρ_c/ρ.
trditev: UNI-ULFKKT-MATINZ/polimeri#volumski-delez
besedilo: »$(\rho - \rho_a)/(\rho_c - \rho_a)$ je volumski delež; masni delež ima še faktor $\rho_c/\rho$« -/
theorem volumski_delez (χ ρ ρa ρc m : ℝ) (hρ : 0 < ρ) (ha : 0 < ρa) (hc : ρa < ρc) (hm : 0 < m) (h : m / ρ = χ * m / ρc + (1 - χ) * m / ρa) :
    χ * m / ρc / (m / ρ) = (ρ - ρa) / (ρc - ρa) ∧ χ = (ρ - ρa) / (ρc - ρa) * (ρc / ρ) := by
  have e := (krist hρ ha hc hm).1 h
  have hb : 0 < ρc := ha.trans hc
  have hd : 0 < ρc - ρa := by linarith
  constructor <;> rw [e] <;> field_simp

example := volumski_delez _ 0.940 0.855 1 1 (by norm_num) (by norm_num) (by norm_num) one_pos ((krist (by norm_num) (by norm_num) (by norm_num) one_pos).2 rfl)

/-- Povzetek povprečij za verige iz u i enot.
trditev: UNI-ULFKKT-MATINZ/polimeri#povzetek-povprecij
besedilo: »$n = M_n/M_0$; $M_n = \sum x_iM_i$, $M_w = \sum w_iM_i$, $M_w \ge M_n$, $\mathrm{PDI} = M_w/M_n$.« -/
theorem povzetek_povprecij {ι : Type} [Fintype ι] (N u : ι → ℝ) (M₀ : ℝ) (h0 : 0 < M₀) (h : Vzorec N (fun i => u i * M₀)) : ∑ i, x N i * u i = Mn N (fun i => u i * M₀) / M₀ ∧
    Mn N (fun i => u i * M₀) = ∑ i, x N i * (u i * M₀) ∧ Mw N (fun i => u i * M₀) = ∑ i, w N (fun i => u i * M₀) i * (u i * M₀) ∧ Mn N (fun i => u i * M₀) ≤ Mw N (fun i => u i * M₀) ∧
    1 ≤ Mw N (fun i => u i * M₀) / Mn N (fun i => u i * M₀) :=
  ⟨stopnja_polimerizacije N u M₀ h0, rfl, rfl, (neenakost h).1, not_lt.1 (pdi_ni_pod_ena N _ h).2⟩

example := povzetek_povprecij (![3, 5]) (![1000, 2000]) 28 (by norm_num) ⟨⟨0⟩, fun i => by fin_cases i <;> norm_num⟩

/-- Kristaliničnost je masa kristalne faze m_k, deljena z maso vzorca m = m_k + m_a, pri čemer se prostornini obeh faz seštejeta.
trditev: UNI-ULFKKT-MATINZ/polimeri#povzetek-kristalinicnost
besedilo: »$\chi = \rho_c(\rho - \rho_a)/[\rho(\rho_c - \rho_a)]$.« -/
theorem povzetek_kristalinicnost (mk ma ρ ρa ρc : ℝ) (hk : 0 ≤ mk) (hma : 0 < ma) (hρ : 0 < ρ) (ha : 0 < ρa) (hc : ρa < ρc) (h : (mk + ma) / ρ = mk / ρc + ma / ρa) :
    mk / (mk + ma) = ρc * (ρ - ρa) / (ρ * (ρc - ρa)) := by
  have hm : 0 < mk + ma := by linarith
  refine (krist hρ ha hc hm).1 ?_
  rw [h, div_mul_cancel₀ _ hm.ne', show (1 - mk / (mk + ma)) * (mk + ma) = ma by field_simp; ring]

example := povzetek_kristalinicnost 1 0.855 (1.855 / 1.5) 0.855 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Entropijska elastičnost: napetost gume pri razmerju dolžin l je faktor ρRT/M_c krat (l − 1/l²), sorazmerna s T.
trditev: UNI-ULFKKT-MATINZ/polimeri#povzetek-guma
besedilo: »entropijska elastičnost gume $G = \rho RT/M_c$.« -/
theorem povzetek_guma (ρ R T Mc l : ℝ) (hl : 0 < l) : HasDerivAt (fun l => energija ρ R T Mc (nateg l)) (ρ * R * T / Mc * (l - 1 / l ^ 2)) l ∧
    ρ * R * T / Mc * (l - 1 / l ^ 2) = T * (ρ * R / Mc * (l - 1 / l ^ 2)) := ⟨napetost ρ R T Mc hl, by ring⟩

example := povzetek_guma 920 8.314 293.15 5 2 (by norm_num)

/-- Dokaz za izpit z varianco: razlika povprečij je s²/Mn.
trditev: UNI-ULFKKT-MATINZ/polimeri#za-izpit-dokaz
besedilo: »dokaz, da je $M_w \ge M_n$;« -/
theorem za_izpit_dokaz {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M - Mn N M = (∑ i, x N i * (M i - Mn N M) ^ 2) / Mn N M ∧ Mn N M ≤ Mw N M := by
  refine ⟨?_, (neenakost h).1⟩
  have := (razlika h).2
  rw [s2] at this; linarith

example := za_izpit_dokaz (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Zveza za strižni modul iz proste energije verig.
trditev: UNI-ULFKKT-MATINZ/polimeri#za-izpit-guma
besedilo: »entropijske elastičnosti ter zvezo $G = \rho RT/M_c$.« -/
theorem za_izpit_guma (ρ R T Mc G : ℝ) : (∀ γ, HasDerivAt (fun γ => energija ρ R T Mc (strig γ)) (G * γ) γ) ↔ G = ρ * R * T / Mc := by
  constructor
  · intro h
    have := (h 1).unique (strizni_modul ρ R T Mc 1).1
    linarith
  · rintro rfl γ; exact (strizni_modul ρ R T Mc γ).1

/-! ## Naloga 1 -/

/-- Strižni modul traku pri 20 °C. -/
noncomputable def G20 : ℝ := 920 * 8.314 * (20 + 273.15) / 5.0

/-- Strižni in natezni modul.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-1-modula
besedilo: »$T = 293{,}15\,\mathrm{K}$: $G = \rho RT/M_c = 920 \cdot 8{,}314 \cdot 293{,}15/5{,}0\,\mathrm{Pa} \approx 4{,}48 \cdot 10^5\,\mathrm{Pa}$; $E = 3G \approx 1{,}35\,\mathrm{MPa}$« -/
theorem naloga_1_modula : (20 : ℝ) + 273.15 = 293.15 ∧ G20 = 920 * 8.314 * 293.15 / 5.0 ∧ |G20 - 4.48e5| < 0.005e5 ∧ |3 * G20 - 1.35e6| < 0.005e6 := by norm_num [G20, abs_lt]

/-- Napetost pri dvakratni dolžini: z zaokroženim G = 4,48·10⁵ Pa je natanko 7,84·10⁵ Pa, z nezaokroženim G približno 7,85·10⁵ Pa.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-1-napetost
besedilo: »b) Pri $\lambda = 2{,}0$: $\lambda - 1/\lambda^2 = 2{,}0 - 0{,}25 = 1{,}75$; $\sigma = 4{,}48 \cdot 10^5 \cdot 1{,}75\,\mathrm{Pa} \approx 7{,}84 \cdot 10^5\,\mathrm{Pa}$ (z nezaokroženim $G$ dobimo $7{,}85 \cdot 10^5\,\mathrm{Pa}$).« -/
theorem naloga_1_napetost : (2.0 : ℝ) - 1 / 2.0 ^ 2 = 2.0 - 0.25 ∧ (2.0 : ℝ) - 0.25 = 1.75 ∧ |G20 * (2.0 - 1 / 2.0 ^ 2) - 7.85e5| < 0.005e5 ∧ (4.48e5 : ℝ) * 1.75 = 7.84e5 := by
  norm_num [G20, abs_lt]

/-- Sila iz napetosti in začetnega preseka 4,0 mm²; linearni zakon z raztezkom 1 bi dal večjo.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-1-sila
besedilo: »Napetost je glede na začetni presek, zato $F = \sigma S_0 = 7{,}85 \cdot 10^5\,\mathrm{Pa} \cdot 4{,}0 \cdot 10^{-6}\,\mathrm{m^2} \approx 3{,}14\,\mathrm{N}$. Linearni Hookov zakon ($E\varepsilon = 1{,}35\,\mathrm{MPa} \cdot 1{,}0$) bi dal napačno večjo silo, ker pri velikih raztezkih ne velja.« -/
theorem naloga_1_sila : |G20 * (2.0 - 1 / 2.0 ^ 2) * 4.0e-6 - 3.14| < 0.005 ∧ (7.85e5 : ℝ) * 4.0e-6 = 3.14 ∧ G20 * (2.0 - 1 / 2.0 ^ 2) * 4.0e-6 < 3 * G20 * (2.0 - 1) * 4.0e-6 ∧ (3.14 : ℝ) < 1.35e6 * 1.0 * 4.0e-6 := by
  norm_num [G20, abs_lt]

/-- Sila pri 60 °C in enaki dolžini; razmerje sil je razmerje temperatur za vsak ρ, M_c, l.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-1-sila-60
besedilo: »c) $G$ je sorazmeren s $T$: $F_{60} = 3{,}14\,\mathrm{N} \cdot 333{,}15/293{,}15 \approx 3{,}57\,\mathrm{N}$, okoli $14\,\%$ več.« -/
theorem naloga_1_sila_60 (ρ R Mc l S : ℝ) :
    ρ * R * 333.15 / Mc * (l - 1 / l ^ 2) * S = ρ * R * 293.15 / Mc * (l - 1 / l ^ 2) * S * 333.15 / 293.15 ∧
    |(920 : ℝ) * 8.314 * 333.15 / 5.0 * (2.0 - 1 / 2.0 ^ 2) * 4.0e-6 - 3.57| < 0.005 ∧ |(3.14 : ℝ) * 333.15 / 293.15 - 3.57| < 0.005 ∧
    |((333.15 : ℝ) / 293.15 - 1) * 100 - 14| < 0.5 := by
  exact ⟨by ring, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Podaljšek jeklene žice pri segretju z 20 °C na 60 °C.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-1-zica
besedilo: »d) $\Delta L = \alpha L\Delta T = 12 \cdot 10^{-6} \cdot 1{,}0 \cdot 40\,\mathrm{m} = 4{,}8 \cdot 10^{-4}\,\mathrm{m} = 0{,}48\,\mathrm{mm}$.« -/
theorem naloga_1_zica : (12e-6 : ℝ) * 1.0 * (60 - 20) = 12e-6 * 1.0 * 40 ∧ (12e-6 : ℝ) * 1.0 * 40 = 4.8e-4 ∧ (4.8e-4 : ℝ) = 0.48 * 1e-3 := by norm_num

/-! ## Naloga 2 -/

/-- Povprečji iz števila verig: skupna masa (N i verig z maso M i/N_A) na mol verig ter povprečje, uteženo z maso.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-2-definiciji
besedilo: »Za $N_i$ verig z molsko maso $M_i$: $M_n = \sum N_iM_i/\sum N_i$ (masa vzorca, deljena s številom verig), $M_w = \sum N_iM_i^2/\sum N_iM_i$ (povprečje, uteženo z maso).« -/
theorem naloga_2_definiciji {ι : Type} [Fintype ι] (N M : ι → ℝ) (NA : ℝ) (hA : 0 < NA) : Mn N M = (∑ i, N i * M i) / ∑ i, N i ∧ Mn N M = (∑ i, N i * (M i / NA)) / ((∑ i, N i) / NA) ∧
    Mw N M = (∑ i, N i * M i ^ 2) / ∑ i, N i * M i ∧ Mw N M = ∑ i, w N M i * M i := by
  refine ⟨mn_eq N M, ?_, mw_eq N M, rfl⟩
  have : ∑ i, N i * (M i / NA) = (∑ i, N i * M i) / NA := by rw [Finset.sum_div]; exact Finset.sum_congr rfl fun j _ => by ring
  rw [mn_eq, this, div_div_div_cancel_right₀ hA.ne']

example := naloga_2_definiciji (![3, 5]) (![1000, 2000]) 6.022e23 (by norm_num)

/-- Dokaz neenakosti z deleži.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-2-dokaz
besedilo: »Z deleži $x_i$ je $M_w = \sum x_iM_i^2/M_n$; varianca $s^2 = \sum x_iM_i^2 - M_n^2 \ge 0$, zato $M_w = M_n + s^2/M_n \ge M_n$.« -/
theorem naloga_2_dokaz {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M = (∑ i, x N i * M i ^ 2) / Mn N M ∧ s2 N M = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 ∧ 0 ≤ s2 N M ∧
    Mw N M = Mn N M + s2 N M / Mn N M ∧ Mn N M ≤ Mw N M := ⟨mw_x h, (varianca h).2, s2_nenegativna h, (razlika h).2, (neenakost h).1⟩

example := naloga_2_dokaz (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Pogoj enakosti.
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-2-enakost
besedilo: »Enakost velja natanko pri $s^2 = 0$, ko imajo vse verige isto molsko maso (monodisperzni vzorec).« -/
theorem naloga_2_enakost {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : (Mw N M = Mn N M ↔ s2 N M = 0) ∧ (s2 N M = 0 ↔ ∀ i j, M i = M j) :=
  ⟨(dokaz N M h).2.2.2.2.2.2.2.2.2.1, (dokaz N M h).2.2.2.2.2.2.2.2.2.2⟩

example := naloga_2_enakost (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Mešanica vzorcev N in K (razredi so skupni; razred, ki ga v enem vzorcu ni, ima tam 0 verig).
trditev: UNI-ULFKKT-MATINZ/polimeri#naloga-2-mesanica
besedilo: »Mešanica vzorcev z enakim $M_n$: skupna masa, deljena s skupnim številom verig, je spet $M_n$, ker je vsak vzorec prispeval maso $M_n$ na verigo. $M_n$ se ne spremeni.« -/
theorem naloga_2_mesanica {ι : Type} [Fintype ι] (N K M : ι → ℝ) (c : ℝ) (hN : 0 < ∑ i, N i) (hK : 0 < ∑ i, K i) (h1 : Mn N M = c) (h2 : Mn K M = c) : Mn (fun i => N i + K i) M = c := by
  rw [mn_eq, div_eq_iff (ne_of_gt ‹_›)] at h1 h2
  have a : ∑ i, (N i + K i) = ∑ i, N i + ∑ i, K i := Finset.sum_add_distrib
  have b : ∑ i, (N i + K i) * M i = ∑ i, N i * M i + ∑ i, K i * M i := by rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
  rw [mn_eq, a, b, h1, h2, div_eq_iff (by linarith)]; ring

example := naloga_2_mesanica (![0, 1, 0]) (![1, 0, 1]) (![1000, 2000, 3000]) 2000 (by simp [Fin.sum_univ_three]) (by simp [Fin.sum_univ_three]) (by rw [mn_eq]; simp [Fin.sum_univ_three])
  (by rw [mn_eq]; norm_num [Fin.sum_univ_three])

/-! ## Bolj natančno -/

/-- Iz Flory-Foxove zveze (predpostavka, K > 0): krajše verige imajo nižji T_g, ki je pod vrednostjo za neskončno dolge.
trditev: UNI-ULFKKT-MATINZ/polimeri#flory-fox
besedilo: »kratke verige znižujejo $T_g$: velja Flory-Foxova zveza $T_g = T_{g,\infty} - K/M_n$« -/
theorem flory_fox (T K : ℝ) (hK : 0 < K) (Tg : ℝ → ℝ) (h : ∀ M > 0, Tg M = T - K / M) : ∀ M L, 0 < M → M < L → Tg M < Tg L ∧ Tg L < T := by
  intro M L hM hL
  have hL0 := hM.trans hL
  rw [h M hM, h L hL0]
  have : K / L < K / M := by gcongr
  have : 0 < K / L := by positivity
  constructor <;> linarith

example := flory_fox 373 100000 (by norm_num) (fun M => 373 - 100000 / M) (fun _ _ => rfl) 10000 100000 (by norm_num) (by norm_num)

/-- N₀ bifunkcionalnih monomerov (skupin vsake vrste je N₀): pri pretvorbi p nastane pN₀ vezi, vsaka zmanjša število molekul za 1. Povprečna veriga ima N₀/N enot; 100 enot natanko pri p = 99 %.
trditev: UNI-ULFKKT-MATINZ/polimeri#carothers
besedilo: »$\bar{X}_n = 1/(1 - p)$. Za verige s povprečno $100$ enotami mora zreagirati $99\,\%$ skupin« -/
theorem carothers (N₀ N p : ℝ) (h0 : 0 < N₀) (hp : p < 1) (h : N = N₀ - p * N₀) : N₀ / N = 1 / (1 - p) ∧ (N₀ / N = 100 ↔ p = 99 / 100) := by
  have q : 0 < 1 - p := by linarith
  have e : N₀ / N = 1 / (1 - p) := by rw [h, show N₀ - p * N₀ = N₀ * (1 - p) by ring]; field_simp
  refine ⟨e, ?_⟩
  rw [e, div_eq_iff q.ne']
  constructor <;> intro h <;> linarith

example := carothers 1000 10 0.99 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Stopnja polimerizacije polipropilena; množenje da 8,8·10⁶, deljenje še z 2 okoli 2500.
trditev: UNI-ULFKKT-MATINZ/polimeri#kviz-pp
besedilo: »$n = M_n/M_0 = 210\,000/42{,}08 \approx 4990$, torej okoli $5000$ enot.« -/
theorem kviz_pp (n : ℝ) (h : 210000 = n * 42.08) : n = 210000 / 42.08 ∧ |n - 4990| < 0.5 ∧ |n - 5000| < 50 ∧ |(210000 : ℝ) * 42.08 - 8.8e6| < 0.05e6 ∧ |n / 2 - 2500| < 50 := by
  have e : n = 210000 / 42.08 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  rw [e]; norm_num [abs_lt]

example := kviz_pp (210000 / 42.08) (by norm_num)

/-- Prva razlika gostot.
trditev: UNI-ULFKKT-MATINZ/polimeri#kviz-korak-1
besedilo: »$0{,}940 - 0{,}855 = 0{,}085$ je pravilna.« -/
theorem kviz_korak_1 : (0.940 : ℝ) - 0.855 = 0.085 := by norm_num

/-- Druga razlika gostot.
trditev: UNI-ULFKKT-MATINZ/polimeri#kviz-korak-2
besedilo: »$1{,}00 - 0{,}855 = 0{,}145$ je pravilna.« -/
theorem kviz_korak_2 : (1.00 : ℝ) - 0.855 = 0.145 := by norm_num

/-- Razmerje razlik 0,586 je volumski delež; masni delež je 0,624.
trditev: UNI-ULFKKT-MATINZ/polimeri#kviz-kristalinicnost
besedilo: »Razmerje razlik je volumski delež. Masni delež ima še faktor $\rho_c/\rho$: $\chi = 1{,}00 \cdot 0{,}085/(0{,}940 \cdot 0{,}145) \approx 0{,}624$, torej $62{,}4\,\%$.« -/
theorem kviz_kristalinicnost (χ m : ℝ) (hm : 0 < m) (h : m / 0.940 = χ * m / 1.00 + (1 - χ) * m / 0.855) : χ * m / 1.00 / (m / 0.940) = 0.085 / 0.145 ∧ |(0.085 : ℝ) / 0.145 - 0.586| < 0.0005 ∧
    χ = 0.085 / 0.145 * (1.00 / 0.940) ∧ χ = 1.00 * 0.085 / (0.940 * 0.145) ∧ |χ - 0.624| < 0.0005 ∧ |χ * 100 - 62.4| < 0.05 := by
  have a := volumski_delez χ 0.940 0.855 1.00 m (by norm_num) (by norm_num) (by norm_num) hm h
  have e : χ = 1.00 * 0.085 / (0.940 * 0.145) := by rw [a.2]; norm_num
  exact ⟨by rw [a.1]; norm_num, by norm_num [abs_lt], by rw [a.2]; norm_num, e, by rw [e]; norm_num [abs_lt], by rw [e]; norm_num [abs_lt]⟩

example := kviz_kristalinicnost _ 1 one_pos ((krist (by norm_num) (by norm_num) (by norm_num) one_pos).2 rfl)

end Evklid.Lekcije.UNI_ULFKKT_MATINZ.Polimeri
