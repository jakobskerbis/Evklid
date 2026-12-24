/-
vir: content/lessons/UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije.md
sha256: c17bc80a8c033632a77d2f81d06c656b4c661f34c0673078f88b00d3a7ed900f
Model: koncentracije so realna števila v mol/L, prostornine v mL, množine v mmol (mol/L · mL), če ni navedeno drugače; enote so izpuščene. `pX x = −log₁₀ x` je pH, pOH ali pK.
`zmes c V V'` je koncentracija po mešanju: snov iz V mL raztopine s koncentracijo c je v V + V' mL. Natančni model titracije: ionski produkt vode h·oh = Kw (1,0·10⁻¹⁴ pri 25 °C),
elektronevtralnost (Na⁺ iz titranta) in pri šibki kislini še izraz za Kₐ ter ohranitev HA + A⁻ (`Sibka`); močna kislina je popolnoma disociirana (`Mocna`). To so predpostavke (naravni zakoni),
vsi pH v tabelah in nalogah so iz njih izpeljani brez približkov √(Kₐc) in Henderson-Hasselbalch; za te približke je dokazana tudi napaka. pKₐ ocetne kisline iz tabel je Kₐ = 1,75·10⁻⁵ (podatek
primera 3), kot računa lekcija. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih enako. Enačbe reakcij: ohranjeni so atomi vsakega elementa in naboj.
Ni v Leanu: poskus z rdečim zeljem, barve in območja indikatorjev (izkustvo), katere kisline so močne, vrednosti Kₐ in Kw, aktivnosti, končna točka kot opažanje, prevoj krivulje kot največji
odvod, poraba titranta zaradi indikatorja, uporaba v stroki (standardizacija, Kjeldahl, kislinsko število), zgodba, prepoznava benzojske in mravljinčne kisline;
da je pogoj »obe koncentraciji mnogo večji od c(H₃O⁺) in c(OH⁻)« za Henderson-Hasselbalchovo enačbo tudi potreben (merodajna je razlika h − oh; dokazano je, da zadošča).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 1000

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL1.KislinskoBazneTitracije

open Filter Topology Set

/-- −log₁₀ x: pH (x = [H₃O⁺]), pOH (x = [OH⁻]), pK (x = K) ali pM (x = [M]). -/
noncomputable def pX (x : ℝ) : ℝ := -Real.logb 10 x

/-- pomozno -/
theorem lg_pot (n : ℤ) : Real.logb 10 ((10 : ℝ) ^ n) = n := by
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- Meji za log₁₀ x iz celih potenc: `10^a < lo^q` in `hi^q' < 10^b`.
pomozno -/
theorem lgint {x t e : ℝ} (lo hi : ℝ) (q q' : ℕ) (a b : ℤ) (h0 : 0 < lo) (hq : 0 < q) (hq' : 0 < q') (A : (10 : ℝ) ^ a < lo ^ q) (B : hi ^ q' < (10 : ℝ) ^ b)
    (T1 : t - e ≤ (a : ℝ) / q) (T2 : (b : ℝ) / q' ≤ t + e) (h1 : lo ≤ x) (h2 : x ≤ hi) : |Real.logb 10 x - t| < e := by
  have hx : 0 < x := h0.trans_le h1
  have k1 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (zpow_pos (by norm_num) a) (pow_pos hx q)).2 (A.trans_le (pow_le_pow_left₀ h0.le h1 q))
  have k2 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (pow_pos hx q') (zpow_pos (by norm_num) b)).2 ((pow_le_pow_left₀ hx.le h2 q').trans_lt B)
  rw [lg_pot, Real.logb_pow] at k1 k2
  have m1 : (a : ℝ) / q < Real.logb 10 x := by rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith
  have m2 : Real.logb 10 x < (b : ℝ) / q' := by rw [lt_div_iff₀ (by exact_mod_cast hq')]; linarith
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem pX_iz {x t e : ℝ} (h : |Real.logb 10 x - -t| < e) : |pX x - t| < e := by
  unfold pX; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem pX_pot (n : ℤ) : pX ((10 : ℝ) ^ n) = -n := by unfold pX; rw [lg_pot]

/-- pomozno -/
theorem pX_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pX h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pX
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pX_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a * b) = pX a + pX b := by
  unfold pX; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a / b) = pX a - pX b := by
  unfold pX; rw [Real.logb_div ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a < pX b ↔ b < a := by
  unfold pX; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pX_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a = pX b ↔ a = b := by
  refine ⟨fun h => le_antisymm (not_lt.1 fun k => ?_) (not_lt.1 fun k => ?_), fun h => by rw [h]⟩
  · exact (h ▸ (pX_lt ha hb).2 k).false
  · exact (h ▸ (pX_lt hb ha).2 k).false

/-- pomozno -/
theorem pX_koren {a : ℝ} (ha : 0 < a) : pX √a = 1 / 2 * pX a := by
  have := pX_mul (Real.sqrt_pos.2 ha) (Real.sqrt_pos.2 ha)
  rw [Real.mul_self_sqrt ha.le] at this; linarith

/-- Meji za `10^(−p/q)` iz celih potenc.
pomozno -/
theorem pot (l u : ℝ) (p : ℤ) (q : ℕ) (hq : 0 < q) (hu : 0 ≤ u) (h1 : l ^ q < (10 : ℝ) ^ (-p)) (h2 : (10 : ℝ) ^ (-p) < u ^ q) :
    l < (10 : ℝ) ^ (-((p : ℝ) / q)) ∧ (10 : ℝ) ^ (-((p : ℝ) / q)) < u := by
  have q0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have e : ((10 : ℝ) ^ (-((p : ℝ) / q))) ^ q = (10 : ℝ) ^ (-p) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), show -((p : ℝ) / q) * q = ((-p : ℤ) : ℝ) by push_cast; field_simp, Real.rpow_intCast]
  have y0 : 0 ≤ (10 : ℝ) ^ (-((p : ℝ) / q)) := Real.rpow_nonneg (by norm_num) _
  exact ⟨lt_of_pow_lt_pow_left₀ q y0 (e ▸ h1), lt_of_pow_lt_pow_left₀ q hu (e ▸ h2)⟩

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- Ionski produkt vode pri 25 °C (podatek lekcije). -/
noncomputable def Kw : ℝ := 1.0e-14

/-- pomozno -/
theorem Kw_poz : 0 < Kw := by unfold Kw; norm_num

/-- pomozno -/
theorem pKw : pX Kw = 14 := by
  rw [Kw, show (1.0e-14 : ℝ) = 10 ^ (-14 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem vsota14 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : 0 < oh ∧ pX h + pX oh = 14 := by
  have ho : 0 < oh := (pos_iff_pos_of_mul_pos (hK ▸ Kw_poz : 0 < h * oh)).1 hh
  exact ⟨ho, by rw [← pX_mul hh ho, hK, pKw]⟩

/-- pomozno -/
theorem ph7 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : (h = oh ↔ pX h = 7) ∧ (h < oh ↔ 7 < pX h) ∧ (oh < h ↔ pX h < 7) := by
  obtain ⟨ho, e⟩ := vsota14 hh hK
  rw [← pX_inj hh ho, ← pX_lt ho hh, ← pX_lt hh ho]
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro k <;> linarith

/-- Koncentracija snovi po mešanju V mL raztopine s koncentracijo c in V' mL druge raztopine. -/
noncomputable def zmes (c V V' : ℝ) : ℝ := c * V / (V + V')

/-- pomozno -/
theorem zmes_razlika (ck Vk cb Vb : ℝ) : zmes ck Vk Vb - zmes cb Vb Vk = (ck * Vk - cb * Vb) / (Vk + Vb) := by
  unfold zmes; rw [add_comm Vb Vk]; ring

/-! ## Reakcije: ohranitev atomov in naboja -/

/-- Elementi lekcije, ostanek kisline A in naboj q. -/
inductive El | H | O | C | Cl | S | Na | A | q
  deriving DecidableEq

/-- Delec (molekula, ion, formulska enota): seznam atomov s številom, naboj pa kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa oziroma skupni naboj (`q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Voda. -/
def H2O : Delec := [(.H, 2), (.O, 1)]
/-- Natrijev hidroksid. -/
def NaOH : Delec := [(.Na, 1), (.O, 1), (.H, 1)]
/-- Vodikov klorid. -/
def HCl : Delec := [(.H, 1), (.Cl, 1)]
/-- Natrijev klorid. -/
def NaCl : Delec := [(.Na, 1), (.Cl, 1)]
/-- Ocetna kislina CH₃COOH. -/
def HAc : Delec := [(.C, 2), (.H, 4), (.O, 2)]
/-- Natrijev acetat. -/
def NaAc : Delec := [(.C, 2), (.H, 3), (.O, 2), (.Na, 1)]
/-- Žveplova kislina. -/
def H2SO4 : Delec := [(.H, 2), (.S, 1), (.O, 4)]
/-- Natrijev sulfat. -/
def Na2SO4 : Delec := [(.Na, 2), (.S, 1), (.O, 4)]

/-- Ekvivalentna točka: reagenta sta v razmerju koeficientov enačbe, `n(T)/ν_T = n(A)/ν_A`. -/
def EP (νA νT : ℤ) (nA nT : ℝ) : Prop := nT / νT = nA / νA

/-- Koeficient NaOH pri HCl, ocetni in žveplovi kislini sledi iz ohranitve atomov.
pomozno -/
theorem koef (x y : ℤ) : (Urejena [(1, HCl), (x, NaOH)] [(x, NaCl), (y, H2O)] ↔ x = 1 ∧ y = 1) ∧
    (Urejena [(1, HAc), (x, NaOH)] [(x, NaAc), (y, H2O)] ↔ x = 1 ∧ y = 1) ∧
    (Urejena [(1, H2SO4), (x, NaOH)] [(1, Na2SO4), (y, H2O)] ↔ x = 2 ∧ y = 2) := by
  refine ⟨⟨fun h => ?_, ?_⟩, ⟨fun h => ?_, ?_⟩, ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Cl; have h2 := h .O; simp [skupaj, HCl, NaOH, NaCl, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl
  · have h1 := h .C; have h2 := h .O; simp [skupaj, HAc, NaOH, NaAc, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl
  · have h1 := h .Na; have h2 := h .O; simp [skupaj, H2SO4, NaOH, Na2SO4, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-! ## Močna kislina z močno bazo -/

/-- Raztopina močne kisline (koncentracija aniona C) in NaOH (koncentracija Na⁺ je N): ionski produkt vode in elektronevtralnost `h + [Na⁺] = oh + [Cl⁻]`. -/
structure Mocna (C N h oh : ℝ) : Prop where
  hh : 0 < h
  voda : h * oh = Kw
  naboj : h + N = oh + C

/-- pomozno -/
theorem Mocna.ohp {C N h oh : ℝ} (m : Mocna C N h oh) : 0 < oh := (vsota14 m.hh m.voda).1

/-- pomozno -/
theorem Mocna.meje {C N h oh lo hi : ℝ} (m : Mocna C N h oh) (l1 : 0 < hi) (a : lo + N - Kw / lo - C < 0) (b : 0 < hi + N - Kw / hi - C) :
    lo < h ∧ h < hi := by
  have e : oh = Kw / h := by rw [eq_div_iff m.hh.ne', mul_comm]; exact m.voda
  have e0 : h + N - Kw / h - C = 0 := by rw [← e]; linarith [m.naboj]
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · have := div_le_div_of_nonneg_left Kw_poz.le m.hh hn; linarith
  · have := div_le_div_of_nonneg_left Kw_poz.le l1 hn; linarith

/-- Rešitev modela obstaja za vsaki koncentraciji.
pomozno -/
theorem m0 (C N : ℝ) : Mocna C N ((C - N + √((C - N) ^ 2 + 4 * Kw)) / 2) (Kw / ((C - N + √((C - N) ^ 2 + 4 * Kw)) / 2)) := by
  have k := Kw_poz
  have p : |C - N| < √((C - N) ^ 2 + 4 * Kw) := by rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (sq_nonneg _) (by linarith)
  have q := Real.sq_sqrt (show 0 ≤ (C - N) ^ 2 + 4 * Kw by positivity)
  have hp : 0 < (C - N + √((C - N) ^ 2 + 4 * Kw)) / 2 := by linarith [neg_abs_le (C - N)]
  refine ⟨hp, mul_div_cancel₀ _ hp.ne', ?_⟩
  rw [← sub_eq_iff_eq_add, eq_div_iff hp.ne']; nlinarith

/-- pomozno -/
theorem presezek {D h oh : ℝ} (hh : 0 < h) (ho : 0 < oh) (hK : h * oh = Kw) (e : h = D + oh) (hD : 0 < D) : D < h ∧ h < D + Kw / D := by
  have e2 : oh = Kw / h := by rw [eq_div_iff hh.ne', mul_comm]; exact hK
  have := div_lt_div_of_pos_left Kw_poz hD (show D < h by linarith)
  exact ⟨by linarith, by linarith⟩

/-- Pred EP je c(H₃O⁺) presežek kisline, deljen s skupno prostornino, povečan le za prispevek vode (= [OH⁻]), ki je manjši od Kw/presežek.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#pred-ep
besedilo: »$$c(\mathrm{H_3O^+}) = \frac{c_\mathrm{k}V_\mathrm{k} - c_\mathrm{b}V_\mathrm{b}}{V_\mathrm{k} + V_\mathrm{b}},$$« -/
theorem pred_ep (ck Vk cb Vb h oh : ℝ) (hV : 0 < Vk) (hb : 0 ≤ Vb) (p : cb * Vb < ck * Vk) (m : Mocna (zmes ck Vk Vb) (zmes cb Vb Vk) h oh) :
    h = (ck * Vk - cb * Vb) / (Vk + Vb) + oh ∧ (ck * Vk - cb * Vb) / (Vk + Vb) < h ∧
      h < (ck * Vk - cb * Vb) / (Vk + Vb) + Kw / ((ck * Vk - cb * Vb) / (Vk + Vb)) := by
  have e : h = (ck * Vk - cb * Vb) / (Vk + Vb) + oh := by rw [← zmes_razlika]; linarith [m.naboj]
  exact ⟨e, presezek m.hh m.ohp m.voda e (div_pos (by linarith) (by linarith))⟩
example := pred_ep 0.1 25 0.1 20 _ _ (by norm_num) (by norm_num) (by norm_num) (m0 _ _)

/-- Po EP je c(OH⁻) presežek baze v skupni prostornini. Napaka zaradi vode je manjša od Kw/D; pri D ≥ 10⁻⁵ je to pod 0,01 %, pri D ≤ 10⁻⁷ pa je prava koncentracija že za več kot 60 % večja,
zato je tam treba upoštevati protolizo vode. V EP je pH = 7.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#po-ep
besedilo: »po EP pa $c(\mathrm{OH^-}) = \dfrac{c_\mathrm{b}V_\mathrm{b} - c_\mathrm{k}V_\mathrm{k}}{V_\mathrm{k} + V_\mathrm{b}}$. Obe formuli veljata, če je dobljena koncentracija mnogo večja od $10^{-7}\,\mathrm{mol/L}$; sicer moramo upoštevati še protolizo vode. Točno v EP $\mathrm{H_3O^+}$ in $\mathrm{OH^-}$ prispeva le voda, zato je tam $\mathrm{pH} = 7$ pri $25\,^\circ\mathrm{C}$.« -/
theorem po_ep (ck Vk cb Vb h oh : ℝ) (hV : 0 < Vk) (hb : 0 ≤ Vb) (m : Mocna (zmes ck Vk Vb) (zmes cb Vb Vk) h oh) :
    (ck * Vk < cb * Vb → (cb * Vb - ck * Vk) / (Vk + Vb) < oh ∧ oh < (cb * Vb - ck * Vk) / (Vk + Vb) + Kw / ((cb * Vb - ck * Vk) / (Vk + Vb))) ∧
    (∀ D > 0, (h = D + oh ∨ oh = D + h) → (1.0e-5 ≤ D → max h oh - D < 0.0001 * D) ∧ (D ≤ 1.0e-7 → 1.6 * D < max h oh)) ∧
    (ck * Vk = cb * Vb → h = oh ∧ pX h = 7) := by
  have ho := m.ohp
  have e : oh = (cb * Vb - ck * Vk) / (Vk + Vb) + h := by
    have := zmes_razlika ck Vk cb Vb
    have e2 : (cb * Vb - ck * Vk) / (Vk + Vb) = -((ck * Vk - cb * Vb) / (Vk + Vb)) := by ring
    rw [e2, ← this]; linarith [m.naboj]
  have hK := m.voda
  have key : ∀ D x y : ℝ, 0 < D → 0 < x → 0 < y → x * y = Kw → x = D + y → max x y = x ∧ (1.0e-5 ≤ D → x - D < 0.0001 * D) ∧ (D ≤ 1.0e-7 → 1.6 * D < x) := by
    intro D x y hD hx hy k ex
    refine ⟨max_eq_left (by linarith), fun h1 => ?_, fun h1 => ?_⟩
    · have a : y * D < Kw := by nlinarith
      have b : Kw ≤ 0.0001 * D * D := by unfold Kw; nlinarith
      have : y < 0.0001 * D := lt_of_mul_lt_mul_right (a.trans_le b) hD.le
      linarith
    · by_contra hn
      rw [not_lt] at hn
      have a : y ≤ 0.6 * D := by linarith
      have b : x * y ≤ 1.6 * D * (0.6 * D) := mul_le_mul hn a hy.le (by linarith)
      have c : D * D ≤ 1.0e-7 * 1.0e-7 := mul_le_mul h1 h1 hD.le (by norm_num)
      unfold Kw at k; nlinarith
  refine ⟨fun p => presezek ho m.hh (by rw [mul_comm]; exact hK) e (div_pos (by linarith) (by linarith)), ?_, fun p => ?_⟩
  · rintro D hD (h1 | h1)
    · obtain ⟨a, b, c⟩ := key D h oh hD m.hh ho hK h1; rw [a]; exact ⟨b, c⟩
    · obtain ⟨a, b, c⟩ := key D oh h hD ho m.hh (by rw [mul_comm]; exact hK) h1; rw [max_comm, a]; exact ⟨b, c⟩
  · have : h = oh := by rw [p, sub_self, zero_div, zero_add] at e; exact e.symm
    exact ⟨this, (ph7 m.hh hK).1.1 this⟩
example := (po_ep 0.1 25 0.1 30 _ _ (by norm_num) (by norm_num) (m0 _ _)).1 (by norm_num)
example := (po_ep 0.1 25 0.1 25 _ _ (by norm_num) (by norm_num) (m0 _ _)).2.2 (by norm_num)

/-- Za enoprotonski kislini (HCl, ocetna) da ohranitev atomov koeficient NaOH enak 1, zato je v EP množina kisline enaka množini NaOH.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#mnozini-ep
besedilo: »$$n(\text{kislina}) = n(\mathrm{NaOH})$$« -/
theorem mnozini_ep (x y : ℤ) (nA nT : ℝ) (u : Urejena [(1, HCl), (x, NaOH)] [(x, NaCl), (y, H2O)] ∨ Urejena [(1, HAc), (x, NaOH)] [(x, NaAc), (y, H2O)]) :
    EP 1 x nA nT ↔ nA = nT := by
  have hx : x = 1 := by rcases u with u | u; exacts [((koef x y).1.1 u).1, ((koef x y).2.1.1 u).1]
  subst hx; simp [EP, eq_comm]
example := mnozini_ep 1 1 2 2 (.inl ((koef 1 1).1.2 ⟨rfl, rfl⟩))

/-- V natančnem modelu močne kisline z NaOH je pH = 7 natanko tedaj, ko je `c_k V_k = c_b V_b`: to je EP.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#ep-koncentracije
besedilo: »$$c_\mathrm{k} \cdot V_\mathrm{k} = c_\mathrm{b} \cdot V_\mathrm{b,EP}$$« -/
theorem ep_koncentracije (ck Vk cb Vb h oh : ℝ) (hV : 0 < Vk) (hb : 0 ≤ Vb) (m : Mocna (zmes ck Vk Vb) (zmes cb Vb Vk) h oh) :
    ck * Vk = cb * Vb ↔ pX h = 7 := by
  rw [← (ph7 m.hh m.voda).1]
  have := zmes_razlika ck Vk cb Vb
  have e : (ck * Vk - cb * Vb) / (Vk + Vb) = h - oh := by rw [← this]; linarith [m.naboj]
  rw [div_eq_iff (by linarith)] at e
  constructor
  · intro p; rw [p, sub_self] at e
    rcases mul_eq_zero.1 e.symm with k | k <;> linarith
  · intro p; rw [p, sub_self, zero_mul] at e; linarith
example := ep_koncentracije 0.1 25 0.1 25 _ _ (by norm_num) (by norm_num) (m0 _ _)

/-- Pogoj `n(T)/ν_T = n(A)/ν_A` pomeni, da se oba reagenta porabita hkrati in v celoti (obseg reakcije ξ). Pri H₂SO₄ da ohranitev atomov koeficient NaOH 2, zato je n(NaOH) = 2 n(H₂SO₄).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#definicija-ep
besedilo: »Ekvivalentna točka je točka titracije, v kateri velja $\dfrac{n(\mathrm{T})}{\nu_\mathrm{T}} = \dfrac{n(\mathrm{A})}{\nu_\mathrm{A}}$. Za enoprotonsko kislino in NaOH je $\nu_\mathrm{A} = \nu_\mathrm{T} = 1$; za $\mathrm{H_2SO_4}$ z NaOH pa $n(\mathrm{NaOH}) = 2\,n(\mathrm{H_2SO_4})$« -/
theorem definicija_ep (νA νT x y : ℤ) (nA nT : ℝ) (hA : 0 < νA) (hT : 0 < νT) :
    (EP νA νT nA nT ↔ ∃ ξ : ℝ, nA = νA * ξ ∧ nT = νT * ξ) ∧ (EP 1 1 nA nT ↔ nT = nA) ∧
      (Urejena [(1, H2SO4), (x, NaOH)] [(1, Na2SO4), (y, H2O)] → (EP 1 x nA nT ↔ nT = 2 * nA)) := by
  have a : (νA : ℝ) ≠ 0 := by exact_mod_cast hA.ne'
  have b : (νT : ℝ) ≠ 0 := by exact_mod_cast hT.ne'
  refine ⟨⟨fun e => ⟨nA / νA, by field_simp, by rw [← (show nT / νT = nA / νA from e)]; field_simp⟩, ?_⟩, by simp [EP], fun u => ?_⟩
  · rintro ⟨ξ, rfl, rfl⟩; unfold EP; field_simp
  · have hx := ((koef x y).2.2.1 u).1
    subst hx; unfold EP; push_cast; constructor <;> intro k <;> linarith
example := (definicija_ep 1 2 2 2 3 6 (by norm_num) (by norm_num)).2.2 ((koef 2 2).2.2.2 ⟨rfl, rfl⟩)

/-! ## Šibka kislina: natančni model -/

/-- Raztopina šibke kisline HA (skupna koncentracija C) in NaOH (koncentracija Na⁺ je N): ionski produkt vode, izraz za Kₐ, ohranitev HA + A⁻ in elektronevtralnost. -/
structure Sibka (K C N h oh ha a : ℝ) : Prop where
  hh : 0 < h
  hha : 0 < ha
  hap : 0 < a
  voda : h * oh = Kw
  kons : K = h * a / ha
  masa : ha + a = C
  naboj : h + N = oh + a

/-- Bilanca naboja kot funkcija h (oh in a izražena s h). -/
noncomputable def bil (K C N h : ℝ) : ℝ := h + N - Kw / h - C * K / (K + h)

/-- pomozno -/
theorem Sibka.osnove {K C N h oh ha a : ℝ} (s : Sibka K C N h oh ha a) : 0 < K ∧ 0 < C ∧ 0 < oh ∧ K * ha = h * a ∧ a = C * K / (K + h) ∧ bil K C N h = 0 := by
  have hK : 0 < K := by rw [s.kons]; have := s.hh; have := s.hha; have := s.hap; positivity
  have e : K * ha = h * a := by rw [s.kons]; field_simp [s.hha.ne']
  have ea : a = C * K / (K + h) := by rw [eq_div_iff (by linarith [s.hh]), ← s.masa]; linarith
  have eo : oh = Kw / h := by rw [eq_div_iff s.hh.ne', mul_comm]; exact s.voda
  exact ⟨hK, by linarith [s.masa, s.hha, s.hap], (vsota14 s.hh s.voda).1, e, ea, by unfold bil; rw [← ea, ← eo]; linarith [s.naboj]⟩

/-- Bilanca strogo narašča s h.
pomozno -/
theorem bil_mono {K C N h h' : ℝ} (hK : 0 < K) (hC : 0 < C) (hh : 0 < h) (l : h ≤ h') : bil K C N h ≤ bil K C N h' := by
  have a := div_le_div_of_nonneg_left Kw_poz.le hh l
  have b := div_le_div_of_nonneg_left (mul_pos hC hK).le (show 0 < K + h by linarith) (show K + h ≤ K + h' by linarith)
  unfold bil; linarith

/-- pomozno -/
theorem Sibka.meje {K C N h oh ha a lo hi : ℝ} (s : Sibka K C N h oh ha a) (l1 : 0 < hi) (x : bil K C N lo < 0) (y : 0 < bil K C N hi) :
    lo < h ∧ h < hi := by
  obtain ⟨hK, hC, -, -, -, e⟩ := s.osnove
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · have := bil_mono (N := N) hK hC s.hh hn; linarith
  · have := bil_mono (N := N) hK hC l1 hn; linarith

/-- Rešitev modela (obstaja po izreku o vmesni vrednosti). -/
noncomputable def hS (K C N : ℝ) : ℝ := Classical.epsilon fun h => 0 < h ∧ bil K C N h = 0

/-- pomozno -/
theorem hS_spec {K C N : ℝ} (hK : 0 < K) (hC : 0 < C) (hN : 0 ≤ N) : 0 < hS K C N ∧ bil K C N (hS K C N) = 0 := by
  have w := Kw_poz
  have w1 : Kw < 1 := by unfold Kw; norm_num
  have l0 : 0 < Kw / (N + 1) := by positivity
  have l1 : Kw / (N + 1) ≤ Kw := div_le_self w.le (by linarith)
  have hc : ContinuousOn (bil K C N) (Icc (Kw / (N + 1)) (C + 1)) := by
    intro x hx
    have x0 : 0 < x := l0.trans_le hx.1
    have : ContinuousAt (bil K C N) x := by unfold bil; fun_prop (disch := positivity)
    exact this.continuousWithinAt
  have a : bil K C N (Kw / (N + 1)) ≤ 0 := by
    have : Kw / (Kw / (N + 1)) = N + 1 := by field_simp
    have : 0 < C * K / (K + Kw / (N + 1)) := by positivity
    unfold bil; linarith
  have b : 0 ≤ bil K C N (C + 1) := by
    have : Kw / (C + 1) ≤ Kw := div_le_self w.le (by linarith)
    have : C * K / (K + (C + 1)) ≤ C := by rw [div_le_iff₀ (by positivity)]; nlinarith
    unfold bil; linarith
  obtain ⟨x, hx, e⟩ := intermediate_value_Icc (by linarith) hc ⟨a, b⟩
  exact Classical.epsilon_spec (p := fun h => 0 < h ∧ bil K C N h = 0) ⟨x, l0.trans_le hx.1, e⟩

/-- Model je izpolnljiv za vsako šibko kislino in vsak dodatek baze.
pomozno -/
theorem s0 {K C N : ℝ} (hK : 0 < K) (hC : 0 < C) (hN : 0 ≤ N) :
    Sibka K C N (hS K C N) (Kw / hS K C N) (C * hS K C N / (K + hS K C N)) (C * K / (K + hS K C N)) := by
  obtain ⟨hh, e⟩ := hS_spec hK hC hN
  generalize hS K C N = h at *
  refine ⟨hh, by positivity, by positivity, by field_simp, by field_simp, by field_simp; ring, ?_⟩
  unfold bil at e; linarith

/-- pomozno -/
theorem s1 {K ck Vk cb V : ℝ} (hK : 0 < K) (h1 : 0 < ck) (h2 : 0 < Vk) (h3 : 0 < cb) (hV : 0 ≤ V) :
    0 < zmes ck Vk V ∧ 0 ≤ zmes cb V Vk ∧ Sibka K (zmes ck Vk V) (zmes cb V Vk) (hS K (zmes ck Vk V) (zmes cb V Vk)) (Kw / hS K (zmes ck Vk V) (zmes cb V Vk))
      (zmes ck Vk V * hS K (zmes ck Vk V) (zmes cb V Vk) / (K + hS K (zmes ck Vk V) (zmes cb V Vk))) (zmes ck Vk V * K / (K + hS K (zmes ck Vk V) (zmes cb V Vk))) := by
  have a : 0 < zmes ck Vk V := by unfold zmes; positivity
  have b : 0 ≤ zmes cb V Vk := by unfold zmes; positivity
  exact ⟨a, b, s0 hK a b⟩

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem pKa {x : ℝ} (h1 : (1.75e-5 : ℝ) ≤ x) (h2 : x ≤ (1.75e-5 : ℝ)) : |pX x - (4.76)| < 0.005 := pX_iz (lgint (1.75e-5) (1.75e-5) 17 37 (-81) (-176) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem l132 {x : ℝ} (h1 : (1.3228e-3 : ℝ) ≤ x) (h2 : x ≤ (1.3229e-3 : ℝ)) : |pX x - (2.88)| < 0.005 := pX_iz (lgint (1.3228e-3) (1.3229e-3) 17 8 (-49) (-23) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem lrazm {x : ℝ} (h1 : (0.98 : ℝ) ≤ x) (h2 : x ≤ (1.021 : ℝ)) : |Real.logb 10 x - (0)| < 0.01 := lgint (0.98) (1.021) 100 100 (-1) (1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l05 {x : ℝ} (h1 : (0.0500 : ℝ) ≤ x) (h2 : x ≤ (0.0500 : ℝ)) : |Real.logb 10 x - (-1.30)| < 0.005 := lgint (0.0500) (0.0500) 23 10 (-30) (-13) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem pKa' {x : ℝ} (h1 : (1.75e-5 : ℝ) ≤ x) (h2 : x ≤ (1.75e-5 : ℝ)) : |pX x - (4.757)| < 0.0005 := pX_iz (lgint (1.75e-5) (1.75e-5) 70 37 (-333) (-176) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l05' {x : ℝ} (h1 : (0.0500 : ℝ) ≤ x) (h2 : x ≤ (0.0500 : ℝ)) : |Real.logb 10 x - (-1.301)| < 0.0005 := lgint (0.0500) (0.0500) 73 103 (-95) (-134) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem loh' {x : ℝ} (h1 : (5.983e-6 : ℝ) ≤ x) (h2 : x ≤ (5.984e-6 : ℝ)) : |pX x - (5.22)| < 0.005 := pX_iz (lgint (5.983e-6) (5.984e-6) 40 9 (-209) (-47) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o0 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 0) (zmes 0.1000 0 25) h oh ha a) : (1.3141e-3 < h ∧ h < 1.3142e-3) ∧ |pX h - 2.88| < 0.005 := by
  have k := Sibka.meje s (lo := 1.3141e-3) (hi := 1.3142e-3) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.3141e-3) (1.3142e-3) 17 8 (-49) (-23) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o12 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 12.5) (zmes 0.1000 12.5 25) h oh ha a) : (1.7481e-5 < h ∧ h < 1.7482e-5) ∧ |pX h - 4.76| < 0.005 := by
  have k := Sibka.meje s (lo := 1.7481e-5) (hi := 1.7482e-5) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.7481e-5) (1.7482e-5) 17 37 (-81) (-176) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o20 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 20) (zmes 0.1000 20 25) h oh ha a) : (4.3728e-6 < h ∧ h < 4.3729e-6) ∧ |pX h - 5.36| < 0.005 := by
  have k := Sibka.meje s (lo := 4.3728e-6) (hi := 4.3729e-6) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (4.3728e-6) (4.3729e-6) 11 14 (-59) (-75) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o24 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 24) (zmes 0.1000 24 25) h oh ha a) : (7.2890e-7 < h ∧ h < 7.2891e-7) ∧ |pX h - 6.14| < 0.005 := by
  have k := Sibka.meje s (lo := 7.2890e-7) (hi := 7.2891e-7) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (7.2890e-7) (7.2891e-7) 7 22 (-43) (-135) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o25 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 25) (zmes 0.1000 25 25) h oh ha a) : (1.8706e-9 < h ∧ h < 1.8707e-9) ∧ |pX h - 8.73| < 0.005 := by
  have k := Sibka.meje s (lo := 1.8706e-9) (hi := 1.8707e-9) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.8706e-9) (1.8707e-9) 15 11 (-131) (-96) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem o26 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1000 25 26) (zmes 0.1000 26 25) h oh ha a) : (5.0999e-12 < h ∧ h < 5.1000e-12) ∧ |pX h - 11.29| < 0.005 := by
  have k := Sibka.meje s (lo := 5.0999e-12) (hi := 5.1000e-12) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (5.0999e-12) (5.1000e-12) 17 7 (-192) (-79) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m0' {h oh : ℝ} (s : Mocna (zmes 0.1000 25 0) (zmes 0.1000 0 25) h oh) : (1.0000e-1 < h ∧ h < 1.0001e-1) ∧ |pX h - 1.00| < 0.005 := by
  have k := Mocna.meje s (lo := 1.0000e-1) (hi := 1.0001e-1) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.0000e-1) (1.0001e-1) 200 200 (-201) (-199) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m12 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 12.5) (zmes 0.1000 12.5 25) h oh) : (3.3333e-2 < h ∧ h < 3.3334e-2) ∧ |pX h - 1.48| < 0.005 := by
  have k := Mocna.meje s (lo := 3.3333e-2) (hi := 3.3334e-2) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (3.3333e-2) (3.3334e-2) 23 21 (-34) (-31) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m20 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 20) (zmes 0.1000 20 25) h oh) : (1.1111e-2 < h ∧ h < 1.1112e-2) ∧ |pX h - 1.95| < 0.005 := by
  have k := Mocna.meje s (lo := 1.1111e-2) (hi := 1.1112e-2) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.1111e-2) (1.1112e-2) 22 19 (-43) (-37) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m24 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 24) (zmes 0.1000 24 25) h oh) : (2.0408e-3 < h ∧ h < 2.0409e-3) ∧ |pX h - 2.69| < 0.005 := by
  have k := Mocna.meje s (lo := 2.0408e-3) (hi := 2.0409e-3) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (2.0408e-3) (2.0409e-3) 13 16 (-35) (-43) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m249 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 24.9) (zmes 0.1000 24.9 25) h oh) : (2.0040e-4 < h ∧ h < 2.0041e-4) ∧ |pX h - 3.70| < 0.005 := by
  have k := Mocna.meje s (lo := 2.0040e-4) (hi := 2.0041e-4) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (2.0040e-4) (2.0041e-4) 10 23 (-37) (-85) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m251 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 25.1) (zmes 0.1000 25.1 25) h oh) : (5.0099e-11 < h ∧ h < 5.0100e-11) ∧ |pX h - 10.30| < 0.005 := by
  have k := Mocna.meje s (lo := 5.0099e-11) (hi := 5.0100e-11) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (5.0099e-11) (5.0100e-11) 23 10 (-237) (-103) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m26 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 26) (zmes 0.1000 26 25) h oh) : (5.0999e-12 < h ∧ h < 5.1000e-12) ∧ |pX h - 11.29| < 0.005 := by
  have k := Mocna.meje s (lo := 5.0999e-12) (hi := 5.1000e-12) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (5.0999e-12) (5.1000e-12) 17 7 (-192) (-79) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem m30 {h oh : ℝ} (s : Mocna (zmes 0.1000 25 30) (zmes 0.1000 30 25) h oh) : (1.0999e-12 < h ∧ h < 1.1000e-12) ∧ |pX h - 11.96| < 0.005 := by
  have k := Mocna.meje s (lo := 1.0999e-12) (hi := 1.1000e-12) (by norm_num) (by norm_num [zmes, Kw]) (by norm_num [zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.0999e-12) (1.1000e-12) 25 23 (-299) (-275) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Tabela HCl z NaOH: vseh osem pH iz natančnega modela (h V je [H₃O⁺] po dodatku V mL); med 24,90 in 25,10 mL zraste pH za 6,6.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#tabela-hcl
besedilo: »Okoli $25\,\mathrm{mL}$ pa $0{,}2\,\mathrm{mL}$ (približno štiri kaplje) dvigne pH s $3{,}7$ na $10{,}3$« -/
theorem tabela_hcl (h oh : ℝ → ℝ) (m : ∀ V ≥ 0, Mocna (zmes 0.1000 25 V) (zmes 0.1000 V 25) (h V) (oh V)) :
    |pX (h 0) - 1.00| < 0.005 ∧ |pX (h 20) - 1.95| < 0.005 ∧ |pX (h 24) - 2.69| < 0.005 ∧ |pX (h 24.9) - 3.70| < 0.005 ∧ pX (h 25) = 7 ∧
      |pX (h 25.1) - 10.30| < 0.005 ∧ |pX (h 26) - 11.29| < 0.005 ∧ |pX (h 30) - 11.96| < 0.005 ∧ |(pX (h 25.1) - pX (h 24.9)) - 6.6| < 0.01 := by
  have a := (m249 (m 24.9 (by norm_num))).2
  have b := (m251 (m 25.1 (by norm_num))).2
  refine ⟨(m0' (m 0 (by norm_num))).2, (m20 (m 20 (by norm_num))).2, (m24 (m 24 (by norm_num))).2, a,
    (ep_koncentracije 0.1000 25 0.1000 25 _ _ (by norm_num) (by norm_num) (m 25 (by norm_num))).1 rfl, b, (m26 (m 26 (by norm_num))).2, (m30 (m 30 (by norm_num))).2, ?_⟩
  rw [abs_lt] at *; constructor <;> linarith [a.1, a.2, b.1, b.2]
example := tabela_hcl _ _ (fun V _ => m0 (zmes 0.1000 25 V) (zmes 0.1000 V 25))

/-- Z dvakrat bolj koncentriranim NaOH je EP pri polovični prostornini, 12,50 mL.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#premisli-koncentriran
besedilo: »Pri $12{,}50\,\mathrm{mL}$. Vsak mililiter titranta zdaj prinese dvakrat več $\mathrm{OH^-}$, množina kisline pa je enaka, zato zadošča pol volumna« -/
theorem premisli_koncentriran (h oh V : ℝ) (hV : 0 ≤ V) (m : Mocna (zmes 0.1000 25 V) (zmes 0.2000 V 25) h oh) : pX h = 7 ↔ V = 12.50 := by
  rw [← ep_koncentracije 0.1000 25 0.2000 V h oh (by norm_num) hV m]; constructor <;> intro k <;> linarith
example := premisli_koncentriran _ _ 12.5 (by norm_num) (m0 _ _)

/-- Tabela ocetna kislina/NaOH: vseh pet pH iz natančnega modela s Kₐ = 1,75·10⁻⁵ (pKₐ ≈ 4,76); HCl (h') za primerjavo. V EP (25 mL) je n(kislina) = n(NaOH) pri obeh.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#tabela-ocetna
besedilo: »**Šibka kislina.** Ponovimo enako titracijo, le da je v čaši ocetna kislina ($0{,}1000\,\mathrm{mol/L}$, $\mathrm{p}K_\mathrm{a} = 4{,}76$):« -/
theorem tabela_ocetna (h oh ha a h' oh' : ℝ → ℝ) (s : ∀ V ≥ 0, Sibka 1.75e-5 (zmes 0.1000 25 V) (zmes 0.1000 V 25) (h V) (oh V) (ha V) (a V))
    (m : ∀ V ≥ 0, Mocna (zmes 0.1000 25 V) (zmes 0.1000 V 25) (h' V) (oh' V)) :
    (|pX (h 0) - 2.88| < 0.005 ∧ |pX (h 12.5) - 4.76| < 0.005 ∧ |pX (h 24) - 6.14| < 0.005 ∧ |pX (h 25) - 8.73| < 0.005 ∧ |pX (h 26) - 11.29| < 0.005) ∧
    (|pX (h' 0) - 1.00| < 0.005 ∧ |pX (h' 12.5) - 1.48| < 0.005 ∧ |pX (h' 24) - 2.69| < 0.005 ∧ pX (h' 25) = 7 ∧ |pX (h' 26) - 11.29| < 0.005) ∧
    |pX 1.75e-5 - 4.76| < 0.005 :=
  ⟨⟨(o0 (s 0 (by norm_num))).2, (o12 (s 12.5 (by norm_num))).2, (o24 (s 24 (by norm_num))).2, (o25 (s 25 (by norm_num))).2, (o26 (s 26 (by norm_num))).2⟩,
    ⟨(m0' (m 0 (by norm_num))).2, (m12 (m 12.5 (by norm_num))).2, (m24 (m 24 (by norm_num))).2,
      (ep_koncentracije 0.1000 25 0.1000 25 _ _ (by norm_num) (by norm_num) (m 25 (by norm_num))).1 rfl, (m26 (m 26 (by norm_num))).2⟩, pKa le_rfl le_rfl⟩
example := tabela_ocetna _ _ _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)
  (fun V _ => m0 (zmes 0.1000 25 V) (zmes 0.1000 V 25))

/-- pomozno -/
theorem koren_meje {K c x : ℝ} (hK : 0 < K) (hx : 0 < x) (r : 100 < c / K) (lo : K * c - K * x ≤ x ^ 2) (hi : x ^ 2 < 1.01 * (K * c)) :
    0.95 * √(K * c) < x ∧ x < 1.005 * √(K * c) := by
  rw [lt_div_iff₀ hK] at r
  have hc : 0 < c := by linarith
  have u0 : 0 < √(K * c) := Real.sqrt_pos.2 (mul_pos hK hc)
  have u2 : √(K * c) ^ 2 = K * c := Real.sq_sqrt (mul_pos hK hc).le
  generalize √(K * c) = u at *
  have k1 : K < u / 10 := lt_of_pow_lt_pow_left₀ 2 (by positivity) (by nlinarith)
  constructor
  · have : u ≤ x + K / 2 := le_of_sq_le_sq (by nlinarith) (by positivity)
    linarith
  · exact lt_of_pow_lt_pow_left₀ 2 (by positivity) (by nlinarith)
where
  le_of_sq_le_sq {a b : ℝ} (h : a ^ 2 ≤ b ^ 2) (hb : 0 ≤ b) : a ≤ b := le_of_not_gt fun k => by nlinarith

/-- Začetek titracije: iz `Kₐ = x²/(c − x)` pri c/Kₐ > 100 sledi x ≈ √(Kₐc) (5 % ali bolje). Tudi v natančnem modelu z vodo je h² = Kₐc(1 − a/c + Kw/(Kₐc)), zato ob obeh pogojih
(c/Kₐ > 100 in Kₐc > 100 Kw) h odstopa od √(Kₐc) za manj kot 5 %.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#zacetek
besedilo: »Iz $K_\mathrm{a} = \dfrac{x^2}{c - x}$ sledi: če je protolizirani delež majhen ($x \ll c$, v praksi $c/K_\mathrm{a} > 100$) in $K_\mathrm{a}c \gg K_\mathrm{w}$, potem $c(\mathrm{H_3O^+}) \approx \sqrt{K_\mathrm{a}c}$« -/
theorem zacetek (K c : ℝ) (hK : 0 < K) (r : 100 < c / K) :
    (∀ x, 0 < x → x < c → K = x ^ 2 / (c - x) → 0.95 * √(K * c) < x ∧ x < √(K * c)) ∧
    (∀ h oh ha a, Sibka K c 0 h oh ha a → h ^ 2 = K * c * (1 - a / c + Kw / (K * c)) ∧ (100 * Kw < K * c → |h / √(K * c) - 1| < 0.05)) := by
  have hc : 0 < c := by rw [lt_div_iff₀ hK] at r; linarith
  constructor
  · intro x hx hxc e
    have e2 : x ^ 2 = K * (c - x) := by rw [e]; field_simp [(sub_pos.2 hxc).ne']
    have p : 0 < K * c := mul_pos hK hc
    refine ⟨(koren_meje hK hx r (by linarith) (by nlinarith)).1, Real.lt_sqrt_of_sq_lt (by nlinarith)⟩
  · intro h oh ha a s
    obtain ⟨-, -, ho, e, -, -⟩ := s.osnove
    have p : 0 < K * c := mul_pos hK hc
    have q : h ^ 2 = Kw + K * c - K * a := by
      have h1 := s.naboj; have h2 := s.masa; have h3 := s.voda
      have : h = oh + a := by linarith
      calc h ^ 2 = h * oh + h * a := by rw [← mul_add, ← this]; ring
        _ = _ := by rw [h3, ← e, ← h2]; ring
    refine ⟨by rw [q]; field_simp; ring, fun w => ?_⟩
    have ah : a < h := by linarith [s.naboj]
    obtain ⟨l1, l2⟩ := koren_meje hK s.hh r (by nlinarith [Kw_poz]) (by nlinarith [s.hap])
    have u0 : 0 < √(K * c) := Real.sqrt_pos.2 p
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ u0, div_lt_iff₀ u0]; constructor <;> linarith
example := (zacetek 1.75e-5 0.1 (by norm_num) (by norm_num)).2 _ _ _ _ (s0 (by norm_num) (by norm_num) le_rfl)
example := (zacetek 1 101 (by norm_num) (by norm_num)).1 ((-1 + √405) / 2) (by nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 405 by norm_num), Real.sqrt_nonneg 405]) (by
  nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 405 by norm_num), Real.sqrt_nonneg 405]) (by
    have := Real.sq_sqrt (show (0:ℝ) ≤ 405 by norm_num)
    have k : √405 < 21 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [eq_div_iff (by linarith)]; nlinarith)

/-- pomozno -/
theorem k132 : 1.3228e-3 < √(1.75e-5 * 0.1000) ∧ √(1.75e-5 * 0.1000) < 1.3229e-3 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Ocetna kislina, 0,1000 mol/L: približek √(Kₐc) je 1,32·10⁻³ mol/L in pH ≈ 2,88; enak pH (na dve mesti) da natančni model.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#zacetek-ocetna
besedilo: »Za ocetno kislino: $\sqrt{1{,}75 \cdot 10^{-5} \cdot 0{,}1000} \approx 1{,}32 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} \approx 2{,}88$« -/
theorem zacetek_ocetna (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1000 25 0) (zmes 0.1000 0 25) h oh ha a) :
    |√(1.75e-5 * 0.1000) - 1.32e-3| < 0.005e-3 ∧ |pX √(1.75e-5 * 0.1000) - 2.88| < 0.005 ∧ |pX h - 2.88| < 0.005 := by
  obtain ⟨a1, a2⟩ := k132
  exact ⟨by rw [abs_lt]; constructor <;> linarith, l132 a1.le a2.le, (o0 s).2⟩
example := zacetek_ocetna _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- pomozno -/
theorem hh {K h a ha : ℝ} (hK : 0 < K) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) :
    0 < h ∧ h = K * (ha / a) ∧ -Real.logb 10 h = -Real.logb 10 K + Real.logb 10 (a / ha) ∧ pX h = pX K + Real.logb 10 (a / ha) := by
  have e2 : h = K * (ha / a) := by rw [e]; field_simp
  have k : -Real.logb 10 h = -Real.logb 10 K + Real.logb 10 (a / ha) := by
    rw [e2, Real.logb_mul hK.ne' (by positivity), ← inv_div a ha, Real.logb_inv]; ring
  exact ⟨by rw [e2]; positivity, e2, k, k⟩

/-- Henderson-Hasselbalchova enačba za ravnotežni koncentraciji, izpeljana iz izraza za Kₐ (h, a, ha > 0).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#hh-izpeljava
besedilo: »Zanj velja Henderson-Hasselbalchova enačba $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$. *Izpeljava:* $K_\mathrm{a} = \dfrac{c(\mathrm{H_3O^+})\,c(\mathrm{A^-})}{c(\mathrm{HA})}$ logaritmiramo in pomnožimo z $-1$: $-\log c(\mathrm{H_3O^+}) = -\log K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$. Pri tem« -/
theorem hh_izpeljava (K h a ha : ℝ) (hh' : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) :
    -Real.logb 10 h = -Real.logb 10 K + Real.logb 10 (a / ha) ∧ pX h = pX K + Real.logb 10 (a / ha) :=
  (hh (by rw [e]; positivity) h1 h2 e).2.2
example := hh_izpeljava 1 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem hh_kolicina {K h nA nHA V : ℝ} (hK : 0 < K) (h1 : 0 < nA) (h2 : 0 < nHA) (hV : 0 < V) (e : K = h * (nA / V) / (nHA / V)) :
    pX h = pX K + Real.logb 10 (nA / nHA) ∧ (nA = nHA ↔ pX h = pX K) := by
  have k : pX h = pX K + Real.logb 10 (nA / nHA) := by
    have := (hh hK (div_pos h1 hV) (div_pos h2 hV) e).2.2.2
    rwa [div_div_div_cancel_right₀ hV.ne'] at this
  refine ⟨k, ?_⟩
  rw [k, add_eq_left, Real.logb_eq_zero]
  constructor
  · rintro rfl; rw [div_self h1.ne']; norm_num
  · intro o
    have : 0 < nA / nHA := div_pos h1 h2
    rcases o with o | o | o | o | o | o <;> first | (exfalso; linarith) | (rwa [div_eq_one_iff_eq h2.ne'] at o)

/-- Pufrsko območje z analitskima koncentracijama (`e`: v izraz za Kₐ vstavimo n(A⁻) = c_b V_b in n(HA) = c_k V_k − c_b V_b, deljeni s skupno prostornino): prostornina se krajša, pri polovici EP
(in samo tam) je pH = pKₐ.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#hh-kolicine
besedilo: »Po dodatku $V_\mathrm{b}$ je $n(\mathrm{A^-}) = c_\mathrm{b}V_\mathrm{b}$ in $n(\mathrm{HA}) = c_\mathrm{k}V_\mathrm{k} - c_\mathrm{b}V_\mathrm{b}$; skupni volumen se v razmerju krajša. Pri polovici EP je pol kisline pretvorjene v acetat, $c(\mathrm{HA}) = c(\mathrm{A^-})$, logaritem je $0$ in $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$« -/
theorem hh_kolicine (K ck Vk cb Vb h : ℝ) (hK : 0 < K) (h1 : 0 < cb * Vb) (h2 : cb * Vb < ck * Vk) (hV : 0 < Vk + Vb)
    (e : K = h * (cb * Vb / (Vk + Vb)) / ((ck * Vk - cb * Vb) / (Vk + Vb))) :
    pX h = pX K + Real.logb 10 (cb * Vb / (ck * Vk - cb * Vb)) ∧ (cb * Vb = ck * Vk / 2 ↔ cb * Vb = ck * Vk - cb * Vb) ∧ (cb * Vb = ck * Vk / 2 ↔ pX h = pX K) := by
  obtain ⟨a, b⟩ := hh_kolicina hK h1 (sub_pos.2 h2) hV e
  have c : cb * Vb = ck * Vk / 2 ↔ cb * Vb = ck * Vk - cb * Vb := by constructor <;> intro k <;> linarith
  exact ⟨a, c, c.trans b⟩
example := hh_kolicine 1 0.1 25 0.1 12.5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zakaj sme HH uporabiti pripravljeni (analitski) koncentraciji N in C − N: ravnotežni se od njiju razlikujeta natanko za h − oh. Če je to največ 1 % obeh, je napaka pH pod 0,01.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#pogoj-hh
besedilo: »ravnotežne koncentracije zamenjamo z analitskima (koliko HA in A⁻ smo pripravili). To je dovoljeno le, če sta obe mnogo večji od $c(\mathrm{H_3O^+})$ in $c(\mathrm{OH^-})$« -/
theorem pogoj_hh (K C N h oh ha a : ℝ) (s : Sibka K C N h oh ha a) (hN : 0 < N) (hC : N < C) :
    a = N + (h - oh) ∧ ha = C - N - (h - oh) ∧ (|h - oh| ≤ 0.01 * N → |h - oh| ≤ 0.01 * (C - N) → |pX h - (pX K + Real.logb 10 (N / (C - N)))| < 0.01) := by
  have a1 : a = N + (h - oh) := by linarith [s.naboj]
  have a2 : ha = C - N - (h - oh) := by linarith [s.masa]
  refine ⟨a1, a2, fun b1 b2 => ?_⟩
  have p := sub_pos.2 hC
  rw [abs_le] at b1 b2
  have e := (hh s.osnove.1 s.hap s.hha s.kons).2.2.2
  have q : Real.logb 10 (a / ha) - Real.logb 10 (N / (C - N)) = Real.logb 10 ((a / N) * ((C - N) / ha)) := by
    have := s.hap; have := s.hha
    rw [← Real.logb_div (by positivity) (by positivity)]; congr 1; field_simp
  have r1 : 0.99 ≤ a / N ∧ a / N ≤ 1.01 := by rw [le_div_iff₀ hN, div_le_iff₀ hN]; constructor <;> linarith [b1.1, b1.2]
  have r2 : 0.99 ≤ (C - N) / ha ∧ (C - N) / ha ≤ 1.0102 := by rw [le_div_iff₀ s.hha, div_le_iff₀ s.hha]; constructor <;> linarith [b2.1, b2.2]
  have l := lrazm (x := (a / N) * ((C - N) / ha)) (by nlinarith [r1.1, r2.1]) (by nlinarith [r1.1, r1.2, r2.1, r2.2])
  rw [← q] at l; rw [e, abs_lt] at *; constructor <;> linarith [l.1, l.2]
example := (pogoj_hh _ _ _ _ _ _ _ (s0 (K := 1.75e-5) (C := 0.05) (N := 0.02) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)).1

/-- pomozno -/
theorem par {Ka Kb h oh a ha : ℝ} (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) : Ka * Kb = h * oh := by
  rw [e1, e2]; field_simp

/-- Konjugirani par: produkt izrazov za Kₐ in K_b je ionski produkt vode (koncentraciji HA in A⁻ nista 0).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#ka-kb
besedilo: »*Izrek:* za konjugirani par HA/A⁻ velja $K_\mathrm{a}K_\mathrm{b} = K_\mathrm{w}$. *Dokaz:* $K_\mathrm{a}K_\mathrm{b} = \dfrac{c(\mathrm{H_3O^+})\,c(\mathrm{A^-})}{c(\mathrm{HA})} \cdot \dfrac{c(\mathrm{HA})\,c(\mathrm{OH^-})}{c(\mathrm{A^-})} = c(\mathrm{H_3O^+})\,c(\mathrm{OH^-}) = K_\mathrm{w}$. Z enakim« -/
theorem ka_kb (Ka Kb h oh a ha : ℝ) (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : Ka = h * a / ha) (e2 : Kb = ha * oh / a) (hw : h * oh = Kw) :
    Ka * Kb = h * a / ha * (ha * oh / a) ∧ h * a / ha * (ha * oh / a) = h * oh ∧ Ka * Kb = Kw :=
  ⟨by rw [e1, e2], by rw [← e1, ← e2]; exact par ha0 hha e1 e2, (par ha0 hha e1 e2).trans hw⟩
example := ka_kb 1 Kw 1 Kw 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ep_formula {Ka c h : ℝ} (hK : 0 < Ka) (hc : 0 < c) (e : h * √(Kw / Ka * c) = Kw) : pX h = 7 + 1 / 2 * pX Ka + 1 / 2 * Real.logb 10 c := by
  have p : 0 < Kw / Ka * c := mul_pos (div_pos Kw_poz hK) hc
  have hh' : 0 < h := by
    have := Real.sqrt_pos.2 p; have w := Kw_poz; rw [← e] at w; exact (pos_iff_pos_of_mul_pos w).2 this
  have k := (vsota14 hh' e).2
  rw [pX_koren p, pX_mul (div_pos Kw_poz hK) hc, pX_div Kw_poz hK, pKw] at k
  unfold pX at *; linarith

/-- V EP (N = C): v natančnem modelu je oh² = K_b·c(A⁻) + Kw, torej je √(K_b c) vrednost brez prispevka vode; ta približek da obrazec za pH v EP.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#ep-sibke
besedilo: »Z enakim približkom kot na začetku je $c(\mathrm{OH^-}) = \sqrt{K_\mathrm{b}\,c(\mathrm{A^-})}$; logaritmiranje da $\mathrm{pH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c(\mathrm{A^-})$ (pri $25\,^\circ\mathrm{C}$)« -/
theorem ep_sibke (Ka C h oh ha a : ℝ) (s : Sibka Ka C C h oh ha a) (h' : ℝ) (e : h' * √(Kw / Ka * a) = Kw) :
    oh = √(Kw / Ka * a + Kw) ∧ √(Kw / Ka * a) < oh ∧ pX h' = 7 + 1 / 2 * pX Ka + 1 / 2 * Real.logb 10 a := by
  obtain ⟨hK, -, ho, e1, -, -⟩ := s.osnove
  have q : oh ^ 2 = Kw / Ka * a + Kw := by
    have h1 := s.naboj; have h2 := s.masa; have h3 := s.voda; have := s.hh; have := s.hap; have := s.hha
    have e3 : ha = oh - h := by linarith
    have e4 : Kw / Ka * a = ha * oh := by rw [← h3, div_mul_eq_mul_div, div_eq_iff hK.ne']; linear_combination (-oh) * e1
    rw [e4, e3, ← h3]; ring
  refine ⟨by rw [← q, Real.sqrt_sq ho.le], ?_, ep_formula hK s.hap e⟩
  rw [Real.sqrt_lt' ho, q]; linarith [Kw_poz]
example := ep_sibke _ _ _ _ _ _ (s0 (K := 1) (C := 1) (N := 1) (by norm_num) (by norm_num) (by norm_num)) (Kw / √(Kw / 1 * (1 * 1 / (1 + hS 1 1 1)))) (by
  have := (hS_spec (K := 1) (C := 1) (N := 1) (by norm_num) (by norm_num) (by norm_num)).1; have := Kw_poz
  exact div_mul_cancel₀ _ (Real.sqrt_pos.2 (by positivity)).ne')

/-- Natrijev acetat, 0,0500 mol/L: obrazec da 7 + 2,38 − 0,65 = 8,73 (vsak člen na dve mesti), natančni model v EP prav tako 8,73.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#ep-acetat
besedilo: »Za $c(\mathrm{A^-}) = 0{,}0500\,\mathrm{mol/L}$: $\mathrm{pH} = 7 + 2{,}38 - 0{,}65 = 8{,}73$« -/
theorem ep_acetat (h oh ha a h' : ℝ) (s : Sibka 1.75e-5 (zmes 0.1000 25 25) (zmes 0.1000 25 25) h oh ha a) (e : h' * √(Kw / 1.75e-5 * 0.0500) = Kw) :
    zmes 0.1000 25 25 = 0.0500 ∧ pX h' = 7 + 1 / 2 * pX 1.75e-5 + 1 / 2 * Real.logb 10 0.0500 ∧ |1 / 2 * pX 1.75e-5 - 2.38| < 0.005 ∧
      |1 / 2 * Real.logb 10 0.0500 - (-0.65)| < 0.005 ∧ (7 + 2.38 - 0.65 : ℝ) = 8.73 ∧ |pX h' - 8.73| < 0.005 ∧ |pX h - 8.73| < 0.005 := by
  have a1 := pKa' le_rfl le_rfl
  have a2 := l05' le_rfl le_rfl
  have a3 := ep_formula (by norm_num) (by norm_num) e
  rw [abs_lt] at a1 a2
  refine ⟨by norm_num [zmes], a3, ?_, ?_, by norm_num, ?_, (o25 s).2⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a1.1, a1.2, a2.1, a2.2]
example := ep_acetat _ _ _ _ (Kw / √(Kw / 1.75e-5 * 0.0500)) ((s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2)
  (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by have := Kw_poz; positivity)).ne')

/-! ## Pravilo, indikatorji -/

/-- Raztopina šibke baze B (skupna koncentracija C) in HCl (koncentracija Cl⁻ je X), K_b = [BH⁺][OH⁻]/[B]. -/
structure SibkaBaza (K C X h oh b bh : ℝ) : Prop where
  hh : 0 < h
  hb : 0 < b
  hbh : 0 < bh
  voda : h * oh = Kw
  kons : K = bh * oh / b
  masa : b + bh = C
  naboj : h + bh = oh + X

/-- pH v EP iz natančnih modelov za katerikoli koncentraciji in konstanti: močna/močna = 7, šibka kislina/močna baza > 7, šibka baza/močna kislina < 7.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#pravilo
besedilo: »Pri titraciji močne kisline z močno bazo je v EP $\mathrm{pH} = 7$. Pri šibki kislini z močno bazo je $\mathrm{pH} > 7$, pri šibki bazi z močno kislino $\mathrm{pH} < 7$« -/
theorem pravilo (C : ℝ) : (∀ h oh, Mocna C C h oh → pX h = 7) ∧ (∀ K h oh ha a, Sibka K C C h oh ha a → 7 < pX h) ∧
    (∀ K h oh b bh, SibkaBaza K C C h oh b bh → pX h < 7) := by
  refine ⟨fun h oh m => (ph7 m.hh m.voda).1.1 (by linarith [m.naboj]), fun K h oh ha a s => (ph7 s.hh s.voda).2.1.1 (by linarith [s.naboj, s.masa, s.hha]),
    fun K h oh b bh s => (ph7 s.hh s.voda).2.2.1 (by linarith [s.naboj, s.masa, s.hb])⟩
example := (pravilo 1).1 _ _ (m0 1 1)
example := (pravilo 1).2.1 _ _ _ _ _ (s0 (K := 1) (C := 1) (N := 1) (by norm_num) (by norm_num) (by norm_num))
example := (pravilo (1.0e-6 - 1.0e-8 + 1)).2.2 (1 * 1.0e-8 / (1.0e-6 - 1.0e-8)) 1.0e-6 1.0e-8 (1.0e-6 - 1.0e-8) 1
  ⟨by norm_num, by norm_num, by norm_num, by norm_num [Kw], by norm_num, by norm_num, by norm_num⟩

/-- Prostornina v EP je odvisna samo od množine analita (in titranta), ne od moči kisline: za ocetno in klorovodikovo kislino z enako množino je enaka.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#lega-ep
besedilo: »Lega EP (volumen) je odvisna samo od množine analita« -/
theorem lega_ep (n cb V V' : ℝ) (hc : 0 < cb) (e : EP 1 1 n (cb * V)) (e' : EP 1 1 n (cb * V')) : V = n / cb ∧ V' = V := by
  simp only [EP, Int.cast_one, div_one] at e e'
  have : V = n / cb := by rw [eq_div_iff hc.ne', mul_comm]; exact e
  exact ⟨this, mul_left_cancel₀ hc.ne' (e'.trans e.symm)⟩
example := lega_ep 2.5 0.1 25 25 (by norm_num) (by norm_num [EP]) (by norm_num [EP])

/-- Oblika In⁻ je vsaj desetkrat v prebitku natanko pri pH ≥ pKₐ + 1, HIn pa natanko pri pH ≤ pKₐ − 1; vmes je območje preskoka.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#indikator
besedilo: »po Henderson-Hasselbalchu je $\mathrm{pH} = \mathrm{p}K_\mathrm{a}(\mathrm{HIn}) + \log\dfrac{c(\mathrm{In^-})}{c(\mathrm{HIn})}$; oko vidi čisto barvo ene oblike, ko je ta vsaj desetkrat v prebitku, torej pri $\log\dfrac{c(\mathrm{In^-})}{c(\mathrm{HIn})} \leq -1$ oziroma $\geq 1$« -/
theorem indikator (K h i hi : ℝ) (hh' : 0 < h) (h1 : 0 < i) (h2 : 0 < hi) (e : K = h * i / hi) :
    pX h = pX K + Real.logb 10 (i / hi) ∧ (10 * i ≤ hi ↔ Real.logb 10 (i / hi) ≤ -1) ∧ (10 * hi ≤ i ↔ 1 ≤ Real.logb 10 (i / hi)) ∧
      (10 * i ≤ hi ↔ pX h ≤ pX K - 1) ∧ (10 * hi ≤ i ↔ pX K + 1 ≤ pX h) := by
  have a := (hh (by rw [e]; positivity) h1 h2 e).2.2.2
  have p : 0 < i / hi := div_pos h1 h2
  have b : 10 * i ≤ hi ↔ Real.logb 10 (i / hi) ≤ -1 := by
    rw [Real.logb_le_iff_le_rpow (by norm_num) p, div_le_iff₀ h2, Real.rpow_neg_one]; constructor <;> intro k <;> linarith
  have c : 10 * hi ≤ i ↔ 1 ≤ Real.logb 10 (i / hi) := by
    rw [Real.le_logb_iff_rpow_le (by norm_num) p, le_div_iff₀ h2, Real.rpow_one]
  refine ⟨a, b, c, b.trans ?_, c.trans ?_⟩ <;> rw [a] <;> constructor <;> intro k <;> linarith
example := indikator 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Območje barvne spremembe `pKₐ ± 1`: med mejama je razmerje oblik med 1 : 10 in 10 : 1.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#indikator-povzetek
besedilo: »zakaj indikator preskoči v območju $\mathrm{p}K_\mathrm{a}(\mathrm{HIn}) \pm 1$« -/
theorem indikator_povzetek (K h i hi : ℝ) (hh' : 0 < h) (h1 : 0 < i) (h2 : 0 < hi) (e : K = h * i / hi) :
    |pX h - pX K| < 1 ↔ hi < 10 * i ∧ i < 10 * hi := by
  obtain ⟨-, -, -, a, b⟩ := indikator K h i hi hh' h1 h2 e
  rw [abs_lt, ← not_le (a := 10 * i), ← not_le (a := 10 * hi), a, b, not_le, not_le]; constructor <;> rintro ⟨x, y⟩ <;> constructor <;> linarith
example := indikator_povzetek 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Metiloranž preskoči do pH 4,4. Kadar koli je pH ocetne kisline (0,1000 mol/L, 25 mL) največ 4,4, je dodano manj kot 12,5 mL NaOH, torej je nevtralizirane manj kot polovica; pri 12,5 mL je pH že 4,76.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#premisli-metiloranz
besedilo: »Premajhen. Metiloranž preskoči že pri $\mathrm{pH} \approx 4$, to je pred polovico EP ($\mathrm{pH} = 4{,}76$ pri $12{,}5\,\mathrm{mL}$). Titracijo bi končali, ko je nevtralizirane šele manj kot polovica kisline« -/
theorem premisli_metiloranz (V h oh ha a : ℝ) (hV : 0 ≤ V) (s : Sibka 1.75e-5 (zmes 0.1000 25 V) (zmes 0.1000 V 25) h oh ha a) :
    (pX h ≤ 4.4 → V < 12.5 ∧ 0.1000 * V < 1 / 2 * (0.1000 * 25)) ∧ (V = 12.5 → |pX h - 4.76| < 0.005) := by
  refine ⟨fun p => ?_, fun e => by subst e; exact (o12 s).2⟩
  have g : V < 12.5 := by
    obtain ⟨-, -, ho, e1, -, -⟩ := s.osnove
    have q := pKa le_rfl le_rfl
    rw [abs_lt] at q
    have k : (1.75e-5 : ℝ) < h := (pX_lt s.hh (by norm_num)).1 (by linarith [q.1])
    have k7 : oh < h := (ph7 s.hh s.voda).2.2.2 (by linarith)
    have hah : a < ha := by nlinarith [s.hap, s.hha]
    have n1 := s.naboj; have n2 := s.masa
    have : 2 * zmes 0.1000 V 25 < zmes 0.1000 25 V := by linarith
    unfold zmes at this
    rw [add_comm V 25, ← mul_div_assoc, div_lt_div_iff_of_pos_right (by linarith)] at this
    linarith
  exact ⟨g, by linarith⟩
example := (premisli_metiloranz 12.5 _ _ _ _ (by norm_num) (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2).2 rfl

/-! ## Primer 1 -/

/-- Mililiter v litrih. -/
noncomputable def mL : ℝ := 0.001

/-- Koncentracija HCl iz porabe NaOH v EP (razmerje 1 : 1).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p1-formula
besedilo: »$n(\mathrm{HCl}) = n(\mathrm{NaOH}) = c(\mathrm{NaOH}) \cdot V_\mathrm{EP}$, $\quad c(\mathrm{HCl}) = \dfrac{n(\mathrm{HCl})}{V(\mathrm{HCl})}$« -/
theorem p1_formula (nHCl nNaOH c V cx Vx : ℝ) (hV : Vx ≠ 0) (e : EP 1 1 nHCl nNaOH) (h1 : nNaOH = c * V) (h2 : nHCl = cx * Vx) :
    nHCl = c * V ∧ cx = nHCl / Vx := by
  simp only [EP, Int.cast_one, div_one] at e
  exact ⟨by rw [← e, h1], by rw [h2]; field_simp⟩
example := p1_formula 1 1 1 1 1 1 (by norm_num) (by norm_num [EP]) (by norm_num) (by norm_num)

/-- Pretvorba prostornin v litre.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p1-litri
besedilo: »Volumne pretvorimo v litre: $18{,}40\,\mathrm{mL} = 0{,}01840\,\mathrm{L}$; $20{,}00\,\mathrm{mL} = 0{,}02000\,\mathrm{L}$.« -/
theorem p1_litri : 18.40 * mL = 0.01840 ∧ 20.00 * mL = 0.02000 := by norm_num [mL]

/-- Množina NaOH v porabljeni prostornini in enaka množina HCl.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p1-mnozina
besedilo: »Množina NaOH: $0{,}1000 \cdot 0{,}01840 = 0{,}001840\,\mathrm{mol}$. Toliko je tudi HCl, ker reagirata v razmerju $1 : 1$.« -/
theorem p1_mnozina (nHCl nNaOH : ℝ) (e : EP 1 1 nHCl nNaOH) (h1 : nNaOH = 0.1000 * (18.40 * mL)) : nNaOH = 0.1000 * 0.01840 ∧ nNaOH = 0.001840 ∧ nHCl = 0.001840 := by
  have : nNaOH = 0.001840 := by rw [h1]; norm_num [mL]
  simp only [EP, Int.cast_one, div_one] at e
  exact ⟨by rw [this]; norm_num, this, by rw [← e, this]⟩
example := p1_mnozina 0.001840 0.001840 (by norm_num [EP]) (by norm_num [mL])

/-- Koncentracija HCl iz podatkov naloge.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p1-koncentracija
besedilo: »$c(\mathrm{HCl}) = 0{,}001840 / 0{,}02000 = 0{,}09200\,\mathrm{mol/L}$.« -/
theorem p1_koncentracija (nHCl nNaOH cx : ℝ) (e : EP 1 1 nHCl nNaOH) (h1 : nNaOH = 0.1000 * (18.40 * mL)) (h2 : nHCl = cx * (20.00 * mL)) :
    cx = 0.001840 / 0.02000 ∧ cx = 0.09200 := by
  have := (p1_mnozina _ _ e h1).2.2
  rw [this] at h2; unfold mL at h2; constructor <;> norm_num at h2 ⊢ <;> linarith
example := p1_koncentracija 0.001840 0.001840 0.092 (by norm_num [EP]) (by norm_num [mL]) (by norm_num [mL])

/-! ## Primer 2 -/

/-- pH pred EP iz razlike množin: vrednost brez vode je za manj kot Kw/c premajhna.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-formula
besedilo: »$c(\mathrm{H_3O^+}) = \dfrac{n(\mathrm{HCl}) - n(\mathrm{NaOH})}{V_\mathrm{skupaj}}$, $\quad \mathrm{pH} = -\log c(\mathrm{H_3O^+})$« -/
theorem p2_formula (nk nb V h oh : ℝ) (hV : 0 < V) (p : nb < nk) (m : Mocna (nk / V) (nb / V) h oh) :
    h - oh = (nk - nb) / V ∧ (nk - nb) / V < h ∧ h < (nk - nb) / V + Kw / ((nk - nb) / V) ∧ pX h = -Real.logb 10 h := by
  have e : h = (nk - nb) / V + oh := by rw [sub_div]; linarith [m.naboj]
  exact ⟨by linarith, (presezek m.hh m.ohp m.voda e (div_pos (by linarith) hV)).1, (presezek m.hh m.ohp m.voda e (div_pos (by linarith) hV)).2, rfl⟩
example := p2_formula 2.5 2 45 _ _ (by norm_num) (by norm_num) (m0 _ _)

/-- Množine v primeru 2 (mmol) in skupna prostornina: kislina 2,5, baza 2.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-kislina
besedilo: »Začetna množina kisline: $0{,}1000 \cdot 25{,}00 = 2{,}5\,\mathrm{mmol}$ (mol/L krat mL da mmol).« -/
theorem p2_kislina (c V n : ℝ) (hc : c = 0.1000) (hV : V = 25.00) (hn : n = c * V) : n = 2.5 ∧ (c * (V * mL)) = n * mL := by
  subst hc hV hn; norm_num [mL]

example := p2_kislina 0.1 25 2.5 (by norm_num) (by norm_num) (by norm_num)

/-- Dodana baza 2 mmol; toliko kisline se porabi (reakcija 1 : 1), ker je kisline več.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-baza
besedilo: »Dodana baza: $0{,}1000 \cdot 20{,}00 = 2\,\mathrm{mmol}$; toliko kisline se nevtralizira.« -/
theorem p2_baza (nk nb ξ : ℝ) (hk : nk = 0.1000 * 25.00) (hb : nb = 0.1000 * 20.00) (hξ : ξ = min nk nb) : nb = 2 ∧ ξ = 2 := by
  subst hk hb hξ; norm_num

example := p2_baza (0.1000 * 25.00) (0.1000 * 20.00) 2 rfl rfl (by norm_num)

/-- Ostanek kisline in skupna prostornina.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-ostanek
besedilo: »Ostane $2{,}5 - 2 = 0{,}5\,\mathrm{mmol}$ $\mathrm{H_3O^+}$ v $25{,}00 + 20{,}00 = 45\,\mathrm{mL}$.« -/
theorem p2_ostanek (nk nb ξ : ℝ) (hk : nk = 0.1000 * 25.00) (hb : nb = 0.1000 * 20.00) (hξ : ξ = min nk nb) :
    nk - ξ = 2.5 - 2 ∧ nk - ξ = 0.5 ∧ (25.00 + 20.00 : ℝ) = 45 := by
  subst hk hb hξ; norm_num

example := p2_ostanek (0.1000 * 25.00) (0.1000 * 20.00) 2 rfl rfl (by norm_num)

/-- Koncentracija H₃O⁺ v natančnem modelu je 0,5/45 (na štiri decimalke 0,0111).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-koncentracija
besedilo: »$c(\mathrm{H_3O^+}) = 0{,}5 / 45 \approx 0{,}0111\,\mathrm{mol/L}$.« -/
theorem p2_koncentracija (h oh : ℝ) (m : Mocna (zmes 0.1000 25 20) (zmes 0.1000 20 25) h oh) :
    |(0.5 / 45 : ℝ) - 0.0111| < 0.00005 ∧ |h - 0.5 / 45| < 1.0e-11 ∧ |h - 0.0111| < 0.00005 := by
  have k := pred_ep 0.1000 25 0.1000 20 h oh (by norm_num) (by norm_num) (by norm_num) m
  norm_num [Kw] at k
  refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith [k.2.1, k.2.2]

example := p2_koncentracija _ _ (m0 _ _)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem l0111 {x : ℝ} (h1 : (0.0111 : ℝ) ≤ x) (h2 : x ≤ (0.0111 : ℝ)) : |pX x - (1.95)| < 0.005 := pX_iz (lgint (0.0111) (0.0111) 111 19 (-217) (-37) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- pH zmesi: iz zaokroženega 0,0111 in iz natančnega modela 1,95.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p2-ph
besedilo: »$\mathrm{pH} = -\log 0{,}0111 \approx 1{,}95$.« -/
theorem p2_ph (h oh : ℝ) (m : Mocna (zmes 0.1000 25 20) (zmes 0.1000 20 25) h oh) : |pX 0.0111 - 1.95| < 0.005 ∧ |pX h - 1.95| < 0.005 :=
  ⟨l0111 le_rfl le_rfl, (m20 m).2⟩

example := p2_ph _ _ (m0 _ _)

/-! ## Primer 3 -/

/-- Obrazci primera 3: c_k iz EP; v EP je K_b = Kw/Kₐ in c(OH⁻) = √(K_b c(A⁻)), če zanemarimo prispevek vode (natančno je oh² = K_b c(A⁻) + Kw); pred EP HH z množinama;
po EP presežek, ki mu voda in acetat dodata natanko h oziroma ha.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-formula
besedilo: »$c_\mathrm{k} = \dfrac{c_\mathrm{b} V_\mathrm{EP}}{V_\mathrm{k}}$; v EP: $K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}}$, $c(\mathrm{OH^-}) = \sqrt{K_\mathrm{b} \cdot c(\mathrm{A^-})}$; pred EP: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$; po EP: $c(\mathrm{OH^-}) = \dfrac{n_\text{presežek}}{V_\mathrm{skupaj}}$« -/
theorem p3_formula (ck Vk cb VEP : ℝ) (hV : Vk ≠ 0) (e : EP 1 1 (ck * Vk) (cb * VEP)) :
    ck = cb * VEP / Vk ∧ (∀ Ka Kb h oh a ha, a ≠ 0 → ha ≠ 0 → 0 < Ka → Ka = h * a / ha → Kb = ha * oh / a → h * oh = Kw → Kb = Kw / Ka) ∧
    (∀ Ka C h oh ha a, Sibka Ka C C h oh ha a → oh ^ 2 = Kw / Ka * a + Kw) ∧
    (∀ K h nA nHA V, 0 < K → 0 < nA → 0 < nHA → 0 < V → K = h * (nA / V) / (nHA / V) → pX h = pX K + Real.logb 10 (nA / nHA)) ∧
    (∀ K nk nb V h oh ha a, 0 < V → Sibka K (nk / V) (nb / V) h oh ha a → oh = (nb - nk) / V + h + ha) := by
  simp only [EP, Int.cast_one, div_one] at e
  refine ⟨by rw [e]; field_simp, ?_, ?_, fun K h nA nHA V hK h1 h2 hV e => (hh_kolicina hK h1 h2 hV e).1, ?_⟩
  · intro Ka Kb h oh a ha h1 h2 hK e1 e2 hw
    rw [eq_div_iff hK.ne', mul_comm]; exact (par h1 h2 e1 e2).trans hw
  · intro Ka C h oh ha a s
    have p := s.osnove.1; have q := s.hap; have := Kw_poz
    have k := (ep_sibke Ka C h oh ha a s (Kw / √(Kw / Ka * a)) (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by positivity)).ne')).1
    rw [k]; exact Real.sq_sqrt (by positivity)
  · intro K nk nb V h oh ha a hV s; rw [sub_div]; linarith [s.naboj, s.masa]

example := (p3_formula 0.1 20 0.1 20 (by norm_num) (by norm_num [EP])).2.2.1 _ _ _ _ _ _ (s0 (K := 1) (C := 1) (N := 1) (by norm_num) (by norm_num) (by norm_num))

/-- Koncentracija ocetne kisline iz EP pri 16,80 mL.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-koncentracija
besedilo: »Množina kisline: $0{,}1000 \cdot 16{,}80 = 1{,}68\,\mathrm{mmol}$, zato $c = 1{,}68 / 10{,}00 = 0{,}1680\,\mathrm{mol/L}$.« -/
theorem p3_koncentracija (ck : ℝ) (e : EP 1 1 (ck * 10.00) (0.1000 * 16.80)) : ck * 10.00 = 1.68 ∧ ck = 1.68 / 10.00 ∧ ck = 0.1680 := by
  simp only [EP, Int.cast_one, div_one] at e
  exact ⟨by linarith, by linarith, by linarith⟩

example := p3_koncentracija 0.168 (by norm_num [EP])

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem k1680 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1680 10 16.80) (zmes 0.1000 16.80 10) h oh ha a) : (1.6706e-9 < h ∧ h < 1.6707e-9) ∧ |pX h - 8.78| < 0.005 := by
  have k := Sibka.meje s (lo := 1.6706e-9) (hi := 1.6707e-9) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.6706e-9) (1.6707e-9) 9 40 (-79) (-351) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem k1670 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1680 10 16.70) (zmes 0.1000 16.70 10) h oh ha a) : (1.0478e-7 < h ∧ h < 1.0479e-7) ∧ |pX h - 6.98| < 0.005 := by
  have k := Sibka.meje s (lo := 1.0478e-7) (hi := 1.0479e-7) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (1.0478e-7) (1.0479e-7) 50 40 (-349) (-279) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- Koncentracija H₃O⁺ in pH iz natančnega modela.
pomozno -/
theorem k1690 {h oh ha a : ℝ} (s : Sibka (1.75e-5) (zmes 0.1680 10 16.90) (zmes 0.1000 16.90 10) h oh ha a) : (2.6893e-11 < h ∧ h < 2.6894e-11) ∧ |pX h - 10.57| < 0.005 := by
  have k := Sibka.meje s (lo := 2.6893e-11) (hi := 2.6894e-11) (by norm_num) (by norm_num [bil, zmes, Kw]) (by norm_num [bil, zmes, Kw])
  exact ⟨k, pX_iz (lgint (2.6893e-11) (2.6894e-11) 7 23 (-74) (-243) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) k.1.le k.2.le)⟩

/-- pomozno -/
theorem s1680 {h oh ha a : ℝ} (s : Sibka 1.75e-5 (zmes 0.1680 10 16.80) (zmes 0.1000 16.80 10) h oh ha a) : 5.984e-6 < oh ∧ oh < 5.986e-6 ∧ ha < oh := by
  have k := (k1680 s).1
  have e : oh = Kw / h := by rw [eq_div_iff s.hh.ne', mul_comm]; exact s.voda
  refine ⟨?_, ?_, ?_⟩
  · rw [e, lt_div_iff₀ s.hh]; unfold Kw; linarith [k.2]
  · rw [e, div_lt_iff₀ s.hh]; unfold Kw; linarith [k.1]
  · have : zmes 0.1680 10 16.80 = zmes 0.1000 16.80 10 := by norm_num [zmes]
    linarith [s.naboj, s.masa, s.hh]

/-- V EP je praktično vsa kislina acetat (v natančnem modelu je HA manj kot 0,01 %): c(A⁻) = 1,68/26,8 ≈ 0,0627.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-acetat
besedilo: »V EP je vsa kislina pretvorjena v acetat: $1{,}68\,\mathrm{mmol}$ v $10{,}00 + 16{,}80 = 26{,}8\,\mathrm{mL}$, torej $c(\mathrm{A^-}) \approx 0{,}0627\,\mathrm{mol/L}$.« -/
theorem p3_acetat (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1680 10 16.80) (zmes 0.1000 16.80 10) h oh ha a) :
    (10.00 + 16.80 : ℝ) = 26.8 ∧ |(1.68 / 26.8 : ℝ) - 0.0627| < 0.00005 ∧ |a - 0.0627| < 0.00005 ∧ ha < 0.0001 * a := by
  have k := s1680 s
  have m := s.masa
  norm_num [zmes] at m
  refine ⟨by norm_num, by norm_num [abs_lt], ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [s.hha, k.2.1, k.2.2]
  · linarith [k.2.1, k.2.2]

example := p3_acetat _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- Konstanta acetata kot baze iz `Kₐ K_b = Kw`.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-kb
besedilo: »Acetat je šibka baza: $K_\mathrm{b} = 1{,}0 \cdot 10^{-14} / 1{,}75 \cdot 10^{-5} \approx 5{,}71 \cdot 10^{-10}$.« -/
theorem p3_kb (Kb h oh a ha : ℝ) (ha0 : a ≠ 0) (hha : ha ≠ 0) (e1 : 1.75e-5 = h * a / ha) (e2 : Kb = ha * oh / a) (hw : h * oh = Kw) :
    Kb = 1.0e-14 / 1.75e-5 ∧ |Kb - 5.71e-10| < 0.005e-10 := by
  have k := (par ha0 hha e1 e2).trans hw
  have : Kb = 1.0e-14 / 1.75e-5 := by rw [eq_div_iff (by norm_num), mul_comm]; exact k
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩

example := p3_kb (Kw / 1.75e-5) 1.75e-5 (Kw / 1.75e-5) 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by field_simp)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem loh {x : ℝ} (h1 : (5.984e-6 : ℝ) ≤ x) (h2 : x ≤ (5.986e-6 : ℝ)) : |pX x - (5.22)| < 0.005 := pX_iz (lgint (5.984e-6) (5.986e-6) 40 9 (-209) (-47) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- c(OH⁻) in pOH v EP: iz zaokroženih členov lekcije je c(OH⁻) = 5,98·10⁻⁶, natančni model da vrednost med 5,984·10⁻⁶ in 5,986·10⁻⁶; pOH je v obeh primerih 5,22.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-poh
besedilo: »$c(\mathrm{OH^-}) = \sqrt{5{,}71 \cdot 10^{-10} \cdot 0{,}0627} \approx 5{,}98 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5{,}22$.« -/
theorem p3_poh (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1680 10 16.80) (zmes 0.1000 16.80 10) h oh ha a) :
    |pX oh - 5.22| < 0.005 ∧ |pX √(5.71e-10 * 0.0627) - 5.22| < 0.005 ∧ |√(5.71e-10 * 0.0627) - 5.98e-6| < 0.005e-6 ∧ 5.984e-6 ≤ oh ∧ oh ≤ 5.986e-6 := by
  have k := s1680 s
  have r : 5.983e-6 < √(5.71e-10 * 0.0627) ∧ √(5.71e-10 * 0.0627) < 5.984e-6 := kor (by norm_num) (by norm_num) (by norm_num)
  exact ⟨loh k.1.le k.2.1.le, loh' r.1.le r.2.le, by rw [abs_lt]; constructor <;> linarith [r.1, r.2], k.1.le, k.2.1.le⟩

example := p3_poh _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- pH v EP: 14,00 − 5,22 in enaka vrednost iz natančnega modela.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-ph
besedilo: »$\mathrm{pH} = 14{,}00 - 5{,}22 = 8{,}78$.« -/
theorem p3_ph (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1680 10 16.80) (zmes 0.1000 16.80 10) h oh ha a) :
    pX h = 14 - pX oh ∧ (14.00 - 5.22 : ℝ) = 8.78 ∧ |pX h - 8.78| < 0.005 :=
  ⟨by linarith [(vsota14 s.hh s.voda).2], by norm_num, (k1680 s).2⟩

example := p3_ph _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l167 {x : ℝ} (h1 : (167 : ℝ) ≤ x) (h2 : x ≤ (167 : ℝ)) : |Real.logb 10 x - (2.22)| < 0.005 := lgint (167) (167) 9 40 (20) (89) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- pH pri 16,70 mL: množini 1,670 in 0,010 mmol, HH da 6,98; natančni model prav tako. Obe koncentraciji sta več kot tisočkrat večji od [H₃O⁺] in [OH⁻].
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-pred-ep
besedilo: »Pri $16{,}70\,\mathrm{mL}$ je dodano $1{,}670\,\mathrm{mmol}$ $\mathrm{OH^-}$: nastane $1{,}670\,\mathrm{mmol}$ $\mathrm{A^-}$, ostane $0{,}010\,\mathrm{mmol}$ HA. Obe množini sta še mnogo večji od $\mathrm{H_3O^+}$, zato velja Henderson-Hasselbalch: $\mathrm{p}K_\mathrm{a} = -\log(1{,}75 \cdot 10^{-5}) \approx 4{,}76$, $\mathrm{pH} = 4{,}76 + \log\dfrac{1{,}670}{0{,}010} \approx 4{,}76 + 2{,}22 = 6{,}98$.« -/
theorem p3_pred_ep (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1680 10 16.70) (zmes 0.1000 16.70 10) h oh ha a) :
    (0.1000 * 16.70 : ℝ) = 1.670 ∧ (1.68 - 1.670 : ℝ) = 0.010 ∧ (1000 * h < 0.010 / 26.70 ∧ 1000 * oh < 0.010 / 26.70) ∧ |pX 1.75e-5 - 4.76| < 0.005 ∧
      |Real.logb 10 (1.670 / 0.010) - 2.22| < 0.005 ∧ (4.76 + 2.22 : ℝ) = 6.98 ∧ |pX h - 6.98| < 0.005 := by
  have k := k1670 s
  have e : oh = Kw / h := by rw [eq_div_iff s.hh.ne', mul_comm]; exact s.voda
  refine ⟨by norm_num, by norm_num, ⟨by norm_num; linarith [k.1.2], ?_⟩, pKa le_rfl le_rfl, ?_, by norm_num, k.2⟩
  · rw [e, ← mul_div_assoc, div_lt_iff₀ s.hh]; norm_num [Kw]; linarith [k.1.1]
  · rw [show (1.670 / 0.010 : ℝ) = 167 by norm_num]; exact l167 le_rfl le_rfl

example := p3_pred_ep _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem l372 {x : ℝ} (h1 : (3.717e-4 : ℝ) ≤ x) (h2 : x ≤ (3.718e-4 : ℝ)) : |pX x - (3.43)| < 0.005 := pX_iz (lgint (3.717e-4) (3.718e-4) 23 7 (-79) (-24) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- pH pri 16,90 mL: presežek 0,010 mmol OH⁻ v 26,90 mL. Acetat in voda skupaj dodata manj kot 0,1 % tega.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-po-ep
besedilo: »Pri $16{,}90\,\mathrm{mL}$ je presežek $0{,}010\,\mathrm{mmol}$ $\mathrm{OH^-}$ v $26{,}90\,\mathrm{mL}$: $c(\mathrm{OH^-}) \approx 3{,}72 \cdot 10^{-4}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 3{,}43$, $\mathrm{pH} \approx 10{,}57$. Acetat ob tem prispeva zanemarljivo $\mathrm{OH^-}$ (glej korak 4).« -/
theorem p3_po_ep (h oh ha a : ℝ) (s : Sibka 1.75e-5 (zmes 0.1680 10 16.90) (zmes 0.1000 16.90 10) h oh ha a) :
    (0.1000 * 16.90 - 1.68 : ℝ) = 0.010 ∧ (10.00 + 16.90 : ℝ) = 26.90 ∧ |(0.010 / 26.90 : ℝ) - 3.72e-4| < 0.005e-4 ∧ |pX (0.010 / 26.90) - 3.43| < 0.005 ∧ |pX h - 10.57| < 0.005 ∧
      0 < oh - 0.010 / 26.90 ∧ oh - 0.010 / 26.90 < 0.001 * (0.010 / 26.90) := by
  have k := k1690 s
  have e : oh = Kw / h := by rw [eq_div_iff s.hh.ne', mul_comm]; exact s.voda
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt], l372 (by norm_num) (by norm_num), k.2, ?_, ?_⟩
  · have n1 := s.naboj; have n2 := s.masa
    norm_num [zmes] at n1 n2 ⊢; linarith [s.hh, s.hha]
  · rw [sub_lt_iff_lt_add, e, div_lt_iff₀ s.hh]; norm_num [Kw]; linarith [k.1.1]

example := p3_po_ep _ _ _ _ (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem l6 {x : ℝ} (h1 : (6.0e-7 : ℝ) ≤ x) (h2 : x ≤ (6.0e-7 : ℝ)) : |pX x - (6.22)| < 0.005 := pX_iz (lgint (6.0e-7) (6.0e-7) 9 23 (-56) (-143) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Skok od 6,98 do 10,57: območje fenolftaleina (8,2–10,0) je v njem, metilrdeče (do 6,2) pa preskoči že pred 16,70 mL.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p3-odgovor
besedilo: »skok pa sega od $6{,}98$ do $10{,}57$. Območje fenolftaleina ($8{,}2$–$10{,}0$) leži v skoku, zato izberemo fenolftalein. Metilrdeče bi preskočilo že pred $16{,}70\,\mathrm{mL}$« -/
theorem p3_odgovor (h oh ha a : ℝ → ℝ) (s : ∀ V ≥ 0, Sibka 1.75e-5 (zmes 0.1680 10 V) (zmes 0.1000 V 10) (h V) (oh V) (ha V) (a V)) :
    (pX (h 16.70) < 8.2 ∧ 10.0 < pX (h 16.90)) ∧ ∀ V ≥ 0, pX (h V) ≤ 6.2 → V < 16.70 := by
  have a1 := (k1670 (s 16.70 (by norm_num))).2
  have a2 := (k1690 (s 16.90 (by norm_num))).2
  rw [abs_lt] at a1 a2
  refine ⟨⟨by linarith [a1.2], by linarith [a2.1]⟩, fun V hV p => ?_⟩
  by_contra hn
  rw [not_lt] at hn
  have sV := s V hV
  have g : h V < 6.0e-7 := by
    refine (sV.meje (lo := 1.0e-15) (by norm_num) ?_ ?_).2
    · have w : 0 < zmes 0.1680 10 V * 1.75e-5 / (1.75e-5 + 1.0e-15) := by unfold zmes; positivity
      have w2 : zmes 0.1000 V 10 ≤ 0.1 := by unfold zmes; rw [div_le_iff₀ (by linarith)]; linarith
      unfold bil Kw; norm_num at w w2 ⊢; linarith
    · unfold bil zmes Kw
      rw [add_comm V 10, show (6.0e-7 + 0.1000 * V / (10 + V) - 1.0e-14 / 6.0e-7 - 0.1680 * 10 / (10 + V) * 1.75e-5 / (1.75e-5 + 6.0e-7) : ℝ)
        = (6.0e-7 - 1.0e-14 / 6.0e-7) + (0.1000 * V - 1.68 * (1.75e-5 / (1.75e-5 + 6.0e-7))) / (10 + V) by ring]
      have : (0 : ℝ) < (0.1000 * V - 1.68 * (1.75e-5 / (1.75e-5 + 6.0e-7))) / (10 + V) := div_pos (by norm_num at hn ⊢; linarith) (by linarith)
      norm_num at this ⊢; linarith
  have t := (pX_lt (show (0:ℝ) < 6.0e-7 by norm_num) sV.hh).2 g
  have u := l6 le_rfl le_rfl
  rw [abs_lt] at u
  linarith [u.1]

example := (p3_odgovor _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1680) (Vk := 10) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)).1

/-! ## Primer 4, napake, povzetek -/

/-- Pri polovici EP (dodana polovica množine baze, HH z množinama) je pH = pKₐ in Kₐ = 10^(−pKₐ).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p4-formula
besedilo: »pri polovici EP: $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, $\quad K_\mathrm{a} = 10^{-\mathrm{p}K_\mathrm{a}}$« -/
theorem p4_formula (K n h V : ℝ) (hK : 0 < K) (hn : 0 < n) (hV : 0 < V) (e : K = h * (n / 2 / V) / ((n - n / 2) / V)) : pX h = pX K ∧ K = (10 : ℝ) ^ (-pX K) :=
  ⟨(hh_kolicina hK (by linarith) (by linarith) hV e).2.1 (by ring), (pX_iff hK _).1 rfl⟩

example := p4_formula 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: 11,0 mL je polovica od 22,0 mL, zato c(HA) = c(A⁻) in pKₐ = 4,20.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p4-pka
besedilo: »Tam je $c(\mathrm{HA}) = c(\mathrm{A^-})$, zato $\mathrm{p}K_\mathrm{a} = 4{,}20$.« -/
theorem p4_pka (K cb h V nA nHA : ℝ) (hK : 0 < K) (hc : 0 < cb) (hV : 0 < V) (h1 : nA = cb * 11.0) (h2 : nHA = cb * 22.0 - nA) (e : K = h * (nA / V) / (nHA / V))
    (hp : pX h = 4.20) : nHA / V = nA / V ∧ pX K = 4.20 := by
  have q : nA = nHA := by rw [h2, h1]; linarith
  exact ⟨by rw [q], by rw [← (hh_kolicina hK (by rw [h1]; positivity) (by rw [← q, h1]; positivity) hV e).2.1 q, hp]⟩

example := p4_pka ((10 : ℝ) ^ (-(4.20 : ℝ))) 1 ((10 : ℝ) ^ (-(4.20 : ℝ))) 1 11 11 (by positivity) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by field_simp)
  ((pX_iff (by positivity) _).2 rfl)

/-- pomozno -/
theorem p42 : |(10 : ℝ) ^ (-(4.20 : ℝ)) - 6.3e-5| < 0.05e-5 := by
  have := pot 6.25e-5 6.35e-5 21 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Kₐ iz pKₐ = 4,20.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#p4-ka
besedilo: »$K_\mathrm{a} = 10^{-4{,}20} \approx 6{,}3 \cdot 10^{-5}$« -/
theorem p4_ka (K : ℝ) (hK : 0 < K) (hp : pX K = 4.20) : K = (10 : ℝ) ^ (-(4.20 : ℝ)) ∧ |K - 6.3e-5| < 0.05e-5 := by
  have := (pX_iff hK _).1 hp; exact ⟨this, this ▸ p42⟩

example := p4_ka ((10 : ℝ) ^ (-(4.20 : ℝ))) (by positivity) ((pX_iff (by positivity) _).2 rfl)

/-- pH v EP ni vedno 7: za vsako šibko kislino je nad 7.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#napaka-vedno7
besedilo: »To velja le za močno kislino z močno bazo. V EP je v čaši sol; če je njen anion šibka baza (acetat), je pH nad $7$« -/
theorem napaka_vedno7 (C h oh h' oh' K ha a : ℝ) (m : Mocna C C h oh) (s : Sibka K C C h' oh' ha a) : pX h = 7 ∧ 7 < pX h' ∧ pX h' ≠ 7 :=
  ⟨(pravilo C).1 _ _ m, (pravilo C).2.1 _ _ _ _ _ s, ((pravilo C).2.1 _ _ _ _ _ s).ne'⟩

example := napaka_vedno7 1 _ _ _ _ 1 _ _ (m0 1 1) (s0 (by norm_num) (by norm_num) (by norm_num))

/-- pH pri polovici EP je pKₐ in ni polovica pH v EP: pri ocetni kislini iz tabele je 4,76, polovica pH v EP pa pod 4,4.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#napaka-polovica
besedilo: »Pri polovici EP velja $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$; to ni povezano s pH v EP.« -/
theorem napaka_polovica (K n h V : ℝ) (hK : 0 < K) (hn : 0 < n) (hV : 0 < V) (e : K = h * (n / 2 / V) / ((n - n / 2) / V))
    (h1 oh1 ha1 a1 h2 oh2 ha2 a2 : ℝ) (s1 : Sibka 1.75e-5 (zmes 0.1000 25 12.5) (zmes 0.1000 12.5 25) h1 oh1 ha1 a1)
    (s2 : Sibka 1.75e-5 (zmes 0.1000 25 25) (zmes 0.1000 25 25) h2 oh2 ha2 a2) : pX h = pX K ∧ |pX h1 - 4.76| < 0.005 ∧ pX h2 / 2 < 4.4 ∧ pX h1 ≠ pX h2 / 2 := by
  have p := (o12 s1).2; have q := (o25 s2).2
  refine ⟨(p4_formula K n h V hK hn hV e).1, p, ?_, fun k => ?_⟩ <;> rw [abs_lt] at p q <;> linarith [p.1, q.2]

example := napaka_polovica 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) _ _ _ _ _ _ _ _
  (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- EP po enačbi 1 : 1.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#povzetek-ep
besedilo: »Ekvivalentna točka: $n(\text{kislina}) = n(\text{baza})$ po enačbi reakcije; za $1:1$ velja $c_\mathrm{k} V_\mathrm{k} = c_\mathrm{b} V_\mathrm{b,EP}$.« -/
theorem povzetek_ep (ck Vk cb V : ℝ) : EP 1 1 (ck * Vk) (cb * V) ↔ ck * Vk = cb * V := by simp [EP, eq_comm]

/-- pH v EP v vseh treh primerih, tokrat s koncentracijami iz titracije (`c_k V_k = c_b V_b`).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#povzetek-ph
besedilo: »pH v EP: močna–močna $= 7$; šibka kislina z močno bazo $> 7$; šibka baza z močno kislino $< 7$.« -/
theorem povzetek_ph (ck Vk cb Vb : ℝ) (e : ck * Vk = cb * Vb) :
    (∀ h oh, Mocna (zmes ck Vk Vb) (zmes cb Vb Vk) h oh → pX h = 7) ∧ (∀ K h oh ha a, Sibka K (zmes ck Vk Vb) (zmes cb Vb Vk) h oh ha a → 7 < pX h) ∧
    (∀ K h oh b bh, SibkaBaza K (zmes ck Vk Vb) (zmes cb Vb Vk) h oh b bh → pX h < 7) := by
  have : zmes cb Vb Vk = zmes ck Vk Vb := by unfold zmes; rw [e, add_comm]
  rw [this]; exact pravilo _

example := (povzetek_ph 0.1 25 0.1 25 (by norm_num)).2.1 _ _ _ _ _ (s1 (K := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2

/-- pH = pKₐ pri polovici EP: napaka zaradi vode in protolize je v natančnem modelu manjša od 0,01, če je |h − oh| pod 1 % koncentracije pufra.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#povzetek-polovica
besedilo: »Pri polovici EP šibke kisline je $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.« -/
theorem povzetek_polovica (K C h oh ha a : ℝ) (s : Sibka K C (C / 2) h oh ha a) (w : |h - oh| ≤ 0.01 * (C / 2)) : |pX h - pX K| < 0.01 := by
  have hC := s.osnove.2.1
  have k := (pogoj_hh K C (C / 2) h oh ha a s (by linarith) (by linarith)).2.2 w (by linarith)
  rwa [show C / 2 / (C - C / 2) = 1 by field_simp; ring, Real.logb_one, add_zero] at k

example := povzetek_polovica (Kw / 1.0e-7) 2 1.0e-7 1.0e-7 1 1 ⟨by norm_num, by norm_num, by norm_num, by norm_num [Kw], by norm_num [Kw], by norm_num, by norm_num⟩ (by norm_num)

/-- EP je natanko točka, v kateri se analit in titrant porabita hkrati v celoti.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#izpit-definicija
besedilo: »natančno definicijo ekvivalentne točke ($n(\mathrm{T})/\nu_\mathrm{T} = n(\mathrm{A})/\nu_\mathrm{A}$)« -/
theorem izpit_definicija (νA νT : ℤ) (nA nT : ℝ) (hA : 0 < νA) (hT : 0 < νT) : EP νA νT nA nT ↔ ∃ ξ : ℝ, nA - νA * ξ = 0 ∧ nT - νT * ξ = 0 := by
  rw [(definicija_ep νA νT 2 2 nA nT hA hT).1]; simp only [sub_eq_zero]

example := izpit_definicija 1 2 1 2 (by norm_num) (by norm_num)

/-- Približek √(Kₐc) s pogojema: relativni odmik h² od Kₐc je −a/c + Kw/(Kₐc), torej sta merodajna natanko x ≪ c in Kₐc ≫ Kw.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#izpit-zacetek
besedilo: »izpeljavo $c(\mathrm{H_3O^+}) \approx \sqrt{K_\mathrm{a}c}$ s pogoji ($x \ll c$, $K_\mathrm{a}c \gg K_\mathrm{w}$);« -/
theorem izpit_zacetek (K c h oh ha a : ℝ) (s : Sibka K c 0 h oh ha a) : h ^ 2 / (K * c) - 1 = -(a / c) + Kw / (K * c) := by
  obtain ⟨hK, hc, -, e, -, -⟩ := s.osnove
  have h1 := s.naboj; have h2 := s.masa; have h3 := s.voda
  have q : h ^ 2 = Kw + K * c - K * a := by
    have : h = oh + a := by linarith
    calc h ^ 2 = h * oh + h * a := by rw [← mul_add, ← this]; ring
      _ = _ := by rw [h3, ← e, ← h2]; ring
  rw [q]; field_simp; ring

example := izpit_zacetek _ _ _ _ _ _ (s0 (K := 1) (C := 1) (N := 0) (by norm_num) (by norm_num) le_rfl)

/-- HH in njena posledica: pri enakih koncentracijah (in samo tedaj) je pH = pKₐ.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#izpit-hh
besedilo: »izpeljavo Henderson-Hasselbalchove enačbe, kdaj velja, in dokaz, da je pri polovici EP $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$;« -/
theorem izpit_hh (K h a ha : ℝ) (hh' : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : pX h = pX K + Real.logb 10 (a / ha) ∧ (a = ha ↔ pX h = pX K) := by
  have hK : 0 < K := by rw [e]; positivity
  exact ⟨(hh hK h1 h2 e).2.2.2, (hh_kolicina hK h1 h2 one_pos (by rw [div_one, div_one]; exact e)).2⟩

example := izpit_hh 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- `KₐK_b = Kw` v natančnem modelu in pH v EP iz `oh = √(K_b c)`.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#izpit-kakb
besedilo: »dokaz $K_\mathrm{a}K_\mathrm{b} = K_\mathrm{w}$ in izpeljavo pH v EP šibke kisline z močno bazo;« -/
theorem izpit_kakb (Ka C N h oh ha a : ℝ) (s : Sibka Ka C N h oh ha a) (c h' : ℝ) (hc : 0 < c) (e : h' * √(ha * oh / a * c) = Kw) :
    Ka * (ha * oh / a) = Kw ∧ pX h' = 7 + 1 / 2 * pX Ka + 1 / 2 * Real.logb 10 c := by
  have k := (par s.hap.ne' s.hha.ne' s.kons rfl).trans s.voda
  have hK := s.osnove.1
  have : ha * oh / a = Kw / Ka := by rw [eq_div_iff hK.ne', mul_comm]; exact k
  rw [this] at e
  exact ⟨k, ep_formula hK hc e⟩

example := izpit_kakb (Kw / 1.0e-7) 2 1 1.0e-7 1.0e-7 1 1 ⟨by norm_num, by norm_num, by norm_num, by norm_num [Kw], by norm_num [Kw], by norm_num, by norm_num⟩ 1.0e-7 1.0e-7 (by norm_num)
  (by rw [show (1 * 1.0e-7 / 1 * 1.0e-7 : ℝ) = 1.0e-7 ^ 2 * 1 by norm_num, mul_one, Real.sqrt_sq (by norm_num)]; norm_num [Kw])

/-! ## Naloga 1 -/

/-- Množina kisline iz EP in molska masa.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-masa
besedilo: »Množina kisline: $n = 0{,}1000 \cdot 25{,}00 = 2{,}500\,\mathrm{mmol}$, zato $M = 305{,}0\,\mathrm{mg} / 2{,}500\,\mathrm{mmol} = 122{,}0\,\mathrm{g/mol}$.« -/
theorem n1_masa (n M : ℝ) (e : EP 1 1 n (0.1000 * 25.00)) (hm : 305.0 = n * M) : n = 2.500 ∧ M = 305.0 / 2.500 ∧ M = 122.0 := by
  simp only [EP, Int.cast_one, div_one] at e
  have : n = 2.500 := by rw [← e]; norm_num
  rw [this] at hm; refine ⟨this, ?_, ?_⟩ <;> norm_num at hm ⊢ <;> linarith

example := n1_masa 2.5 122 (by norm_num [EP]) (by norm_num)

/-- Množini po dodatku 10,00 mL (vsa dodana baza se porabi, ker je kisline več).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-mnozini
besedilo: »Pri $10{,}00\,\mathrm{mL}$: $n(\mathrm{A^-}) = 0{,}1000 \cdot 10{,}00 = 1{,}000\,\mathrm{mmol}$, $n(\mathrm{HA}) = 2{,}500 - 1{,}000 = 1{,}500\,\mathrm{mmol}$.« -/
theorem n1_mnozini (n0 nOH nA nHA : ℝ) (h0 : n0 = 0.1000 * 25.00) (h1 : nOH = 0.1000 * 10.00) (h2 : nA = min n0 nOH) (h3 : nHA + nA = n0) :
    nA = 1.000 ∧ nHA = 2.500 - 1.000 ∧ nHA = 1.500 := by
  have : nA = 1.000 := by rw [h2, h0, h1]; norm_num
  rw [this, h0] at h3; refine ⟨this, ?_, ?_⟩ <;> norm_num at h3 ⊢ <;> linarith

example := n1_mnozini (0.1000 * 25.00) (0.1000 * 10.00) 1 1.5 rfl rfl (by norm_num) (by norm_num)

/-- Pogoj za HH: c(HA) je več kot 200-krat večja od [H₃O⁺] = 10^(−4,02).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-pogoj
besedilo: »Pogoj za Henderson-Hasselbalcha: $c(\mathrm{HA}) = 1{,}500/60{,}00 = 0{,}0250\,\mathrm{mol/L}$, kar je mnogo več od $c(\mathrm{H_3O^+}) = 10^{-4{,}02} \approx 9{,}5 \cdot 10^{-5}\,\mathrm{mol/L}$, torej enačba velja.« -/
theorem n1_pogoj (h : ℝ) (hh' : 0 < h) (hp : pX h = 4.02) : (1.500 / 60.00 : ℝ) = 0.0250 ∧ h = (10 : ℝ) ^ (-(4.02 : ℝ)) ∧ |h - 9.5e-5| < 0.05e-5 ∧ 200 * h < 0.0250 := by
  have e := (pX_iff hh' _).1 hp
  have k := pot 9.549e-5 9.55e-5 201 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k2 : 9.549e-5 < h ∧ h < 9.55e-5 := by rw [e, show (4.02 : ℝ) = ((201 : ℤ) : ℝ) / ((50 : ℕ) : ℝ) by norm_num]; exact k
  refine ⟨by norm_num, e, ?_, by linarith [k2.2]⟩
  rw [abs_lt]; constructor <;> linarith [k2.1, k2.2]

example := n1_pogoj ((10 : ℝ) ^ (-(4.02 : ℝ))) (by positivity) ((pX_iff (by positivity) _).2 rfl)

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l23 {x : ℝ} (h1 : (0.6666 : ℝ) ≤ x) (h2 : x ≤ (0.6667 : ℝ)) : |Real.logb 10 x - (-0.176)| < 0.0005 := lgint (0.6666) (0.6667) 17 74 (-3) (-13) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- pKₐ iz HH z množinama 1,000 in 1,500 mmol ter pH = 4,02; Kₐ iz zaokroženega pKₐ = 4,20.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-pka
besedilo: »$\mathrm{p}K_\mathrm{a} = \mathrm{pH} - \log\dfrac{1{,}000}{1{,}500} = 4{,}02 + 0{,}18 = 4{,}20$, $K_\mathrm{a} = 10^{-4{,}20} \approx 6{,}3 \cdot 10^{-5}$.« -/
theorem n1_pka (K h : ℝ) (hK : 0 < K) (e : K = h * (1.000 / 60.00) / (1.500 / 60.00)) (hp : pX h = 4.02) :
    pX K = pX h - Real.logb 10 (1.000 / 1.500) ∧ |-Real.logb 10 (1.000 / 1.500) - 0.18| < 0.005 ∧ (4.02 + 0.18 : ℝ) = 4.20 ∧ |pX K - 4.20| < 0.005 ∧
      |(10 : ℝ) ^ (-(4.20 : ℝ)) - 6.3e-5| < 0.05e-5 := by
  have k := (hh_kolicina hK (by norm_num) (by norm_num) (by norm_num) e).1
  have l := l23 (x := 1.000 / 1.500) (by norm_num) (by norm_num)
  rw [hp] at k
  refine ⟨by rw [hp]; linarith, ?_, by norm_num, ?_, p42⟩ <;> rw [abs_lt] at * <;> constructor <;> linarith [l.1, l.2]

example := n1_pka ((10 : ℝ) ^ (-(4.02 : ℝ)) * (1.000 / 60.00) / (1.500 / 60.00)) ((10 : ℝ) ^ (-(4.02 : ℝ))) (by positivity) rfl ((pX_iff (by positivity) _).2 rfl)

/-- Koncentracija acetatnega (benzoatnega) iona v EP.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-ep
besedilo: »V EP je $2{,}500\,\mathrm{mmol}$ $\mathrm{A^-}$ v $50{,}00 + 25{,}00 = 75{,}00\,\mathrm{mL}$: $c(\mathrm{A^-}) = 0{,}03333\,\mathrm{mol/L}$.« -/
theorem n1_ep : (0.1000 * 25.00 : ℝ) = 2.500 ∧ (50.00 + 25.00 : ℝ) = 75.00 ∧ |(2.500 / 75.00 : ℝ) - 0.03333| < 0.000005 := by norm_num [abs_lt]

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l333 {x : ℝ} (h1 : (0.03333 : ℝ) ≤ x) (h2 : x ≤ (0.03334 : ℝ)) : |Real.logb 10 x - (-1.477)| < 0.0005 := lgint (0.03333) (0.03334) 44 65 (-65) (-96) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- pH v EP iz obrazca (izpeljanega iz oh = √(K_b c)) s pKₐ = 4,20 in c = 0,03333.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-ph
besedilo: »$\mathrm{pH} = 7 + \tfrac12 \cdot 4{,}20 + \tfrac12\log 0{,}03333 = 7 + 2{,}10 - 0{,}74 = 8{,}36$.« -/
theorem n1_ph (K h : ℝ) (hK : 0 < K) (hp : pX K = 4.20) (e : h * √(Kw / K * 0.03333) = Kw) :
    pX h = 7 + 1 / 2 * 4.20 + 1 / 2 * Real.logb 10 0.03333 ∧ |1 / 2 * Real.logb 10 0.03333 - (-0.74)| < 0.005 ∧ (7 + 2.10 - 0.74 : ℝ) = 8.36 ∧ |pX h - 8.36| < 0.005 := by
  have k := ep_formula hK (by norm_num) e
  have l := l333 (x := 0.03333) le_rfl (by norm_num)
  rw [hp] at k; rw [abs_lt] at l
  refine ⟨k, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [l.1, l.2]

example := n1_ph ((10 : ℝ) ^ (-(4.20 : ℝ))) (Kw / √(Kw / (10 : ℝ) ^ (-(4.20 : ℝ)) * 0.03333)) (by positivity) ((pX_iff (by positivity) _).2 rfl)
  (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by have := Kw_poz; positivity)).ne')

/-- Odgovor naloge 1 iz podatkov: M, Kₐ in pH v EP, ki leži v območju fenolftaleina (8,2–10,0).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n1-odgovor
besedilo: »$M = 122{,}0\,\mathrm{g/mol}$ (ustreza benzojski kislini), $K_\mathrm{a} \approx 6{,}3 \cdot 10^{-5}$, pH v EP je $8{,}36$« -/
theorem n1_odgovor (n M K h : ℝ) (e : EP 1 1 n (0.1000 * 25.00)) (hm : 305.0 = n * M) (hK : 0 < K) (hp : pX K = 4.20) (e2 : h * √(Kw / K * 0.03333) = Kw) :
    M = 122.0 ∧ |K - 6.3e-5| < 0.05e-5 ∧ |pX h - 8.36| < 0.005 ∧ 8.2 < pX h ∧ pX h < 10.0 := by
  have k := (n1_ph K h hK hp e2).2.2.2
  refine ⟨(n1_masa n M e hm).2.2, (p4_ka K hK hp).2, k, ?_, ?_⟩ <;> rw [abs_lt] at k <;> linarith [k.1, k.2]

example := n1_odgovor 2.5 122 ((10 : ℝ) ^ (-(4.20 : ℝ))) (Kw / √(Kw / (10 : ℝ) ^ (-(4.20 : ℝ)) * 0.03333)) (by norm_num [EP]) (by norm_num) (by positivity)
  ((pX_iff (by positivity) _).2 rfl) (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by have := Kw_poz; positivity)).ne')

/-! ## Naloga 2 -/

/-- Reakcija šibke kisline HA z vodo ohrani atome in naboj, obratna smer (A⁻ z vodo) prav tako.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-reakcija
besedilo: »$\mathrm{HA + H_2O \rightleftharpoons H_3O^+ + A^-}$« -/
theorem n2_reakcija : Urejena [(1, [(.H, 1), (.A, 1)]), (1, H2O)] [(1, [(.H, 3), (.O, 1), (.q, 1)]), (1, [(.A, 1), (.q, -1)])] := by intro e; cases e <;> rfl

/-- Korak 2: izrazimo h, logaritmiramo in množimo z −1.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-izpeljava
besedilo: »Izrazimo $c(\mathrm{H_3O^+}) = K_\mathrm{a}\dfrac{c(\mathrm{HA})}{c(\mathrm{A^-})}$, logaritmiramo in pomnožimo z $-1$: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$.« -/
theorem n2_izpeljava (K h a ha : ℝ) (hh' : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) : (K = h * a / ha ↔ h = K * (ha / a)) ∧ (K = h * a / ha → pX h = pX K + Real.logb 10 (a / ha)) :=
  ⟨by constructor <;> intro e <;> rw [e] <;> field_simp, fun e => (hh_izpeljava K h a ha hh' h1 h2 e).2⟩

example := (n2_izpeljava 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Korak 4: polovica EP.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-polovica
besedilo: »Polovica EP: dodali smo $n(\mathrm{OH^-}) = \tfrac12 n_0(\mathrm{HA})$, zato $n(\mathrm{A^-}) = n(\mathrm{HA}) = \tfrac12 n_0$. Razmerje je $1$, $\log 1 = 0$ in $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, če je izpolnjen pogoj iz koraka 3.« -/
theorem n2_polovica (K n0 nOH nA nHA h V : ℝ) (hK : 0 < K) (h0 : 0 < n0) (hV : 0 < V) (d : nOH = 1 / 2 * n0) (d1 : nA = nOH) (d2 : nHA = n0 - nOH)
    (e : K = h * (nA / V) / (nHA / V)) : nA = 1 / 2 * n0 ∧ nHA = 1 / 2 * n0 ∧ nA / nHA = 1 ∧ Real.logb 10 1 = 0 ∧ pX h = pX K := by
  have a : nA = 1 / 2 * n0 := by rw [d1, d]
  have b : nHA = 1 / 2 * n0 := by rw [d2, d]; ring
  refine ⟨a, b, by rw [a, b]; field_simp, Real.logb_one, (hh_kolicina hK (by rw [a]; positivity) (by rw [b]; positivity) hV e).2.1 (by rw [a, b])⟩

example := n2_polovica 1 2 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 5: reakcija A⁻ z vodo, K_b = Kw/Kₐ; iz K_b = y²/c (zanemarjena y proti c in voda) sledi y = √(Kw c/Kₐ). Natančno je oh² = K_b(c − ha) + Kw, zato sta potrebna oba pogoja.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-ep
besedilo: »EP: v čaši je le $\mathrm{A^-}$ s koncentracijo $c$. $\mathrm{A^- + H_2O \rightleftharpoons HA + OH^-}$, $K_\mathrm{b} = K_\mathrm{w}/K_\mathrm{a}$ (ker $K_\mathrm{a}K_\mathrm{b} = c(\mathrm{H_3O^+})\,c(\mathrm{OH^-})$). Nastane $c(\mathrm{HA}) \approx c(\mathrm{OH^-}) = y$, in če je $y \ll c$ ter $K_\mathrm{b}c \gg K_\mathrm{w}$ (da je $\mathrm{OH^-}$ iz vode zanemarljiv), je $K_\mathrm{b} \approx y^2/c$, torej $y = \sqrt{K_\mathrm{w}c/K_\mathrm{a}}$.« -/
theorem n2_ep (Ka c h oh ha a : ℝ) (s : Sibka Ka c c h oh ha a) : Urejena [(1, [(.A, 1), (.q, -1)]), (1, H2O)] [(1, [(.H, 1), (.A, 1)]), (1, [(.O, 1), (.H, 1), (.q, -1)])] ∧
    ha * oh / a = Kw / Ka ∧ ha = oh - h ∧ oh ^ 2 = Kw / Ka * (c - ha) + Kw ∧ (∀ y > 0, Kw / Ka = y ^ 2 / c → y = √(Kw * c / Ka)) := by
  have hK := s.osnove.1; have hc := s.osnove.2.1
  have k := (par s.hap.ne' s.hha.ne' s.kons rfl).trans s.voda
  refine ⟨by intro e; cases e <;> rfl, by rw [eq_div_iff hK.ne', mul_comm]; exact k, by linarith [s.naboj, s.masa], ?_, fun y hy e => ?_⟩
  · rw [show c - ha = a by linarith [s.masa]]
    exact (p3_formula 0.1 20 0.1 20 (by norm_num) (by norm_num [EP])).2.2.1 _ _ _ _ _ _ s
  · rw [show Kw * c / Ka = y ^ 2 by rw [mul_div_right_comm, e]; field_simp, Real.sqrt_sq hy.le]

example := n2_ep _ _ _ _ _ _ (s0 (K := 1) (C := 1) (N := 1) (by norm_num) (by norm_num) (by norm_num))

/-- Korak 6: pOH in pH iz `oh = √(Kw c/Kₐ)`.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-ph
besedilo: »$\mathrm{pOH} = \tfrac12(\mathrm{p}K_\mathrm{w} - \mathrm{p}K_\mathrm{a} - \log c) = 7 - \tfrac12\mathrm{p}K_\mathrm{a} - \tfrac12\log c$ pri $\mathrm{p}K_\mathrm{w} = 14$, zato $\mathrm{pH} = 14 - \mathrm{pOH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c$.« -/
theorem n2_ph (Ka c h : ℝ) (hK : 0 < Ka) (hc : 0 < c) (e : h * √(Kw * c / Ka) = Kw) :
    pX √(Kw * c / Ka) = 1 / 2 * (pX Kw - pX Ka - Real.logb 10 c) ∧ pX √(Kw * c / Ka) = 7 - 1 / 2 * pX Ka - 1 / 2 * Real.logb 10 c ∧ pX h = 14 - pX √(Kw * c / Ka) ∧
      pX h = 7 + 1 / 2 * pX Ka + 1 / 2 * Real.logb 10 c := by
  have w := Kw_poz
  have a : pX √(Kw * c / Ka) = 1 / 2 * (pX Kw - pX Ka - Real.logb 10 c) := by
    rw [pX_koren (by positivity), pX_div (by positivity) hK, pX_mul w hc]; unfold pX; ring
  have b := ep_formula hK hc (h := h) (by rw [div_mul_eq_mul_div]; exact e)
  rw [pKw] at a
  exact ⟨by rw [pKw]; exact a, by rw [a]; ring, by rw [a, b]; ring, b⟩

example := n2_ph 1 1 (Kw / √(Kw * 1 / 1)) (by norm_num) (by norm_num) (div_mul_cancel₀ _ (Real.sqrt_pos.2 (by have := Kw_poz; positivity)).ne')

/-- Logaritemski člen gre proti −∞, ko gre c(A⁻) proti 0, in proti +∞, ko gre c(HA) proti 0 (druga koncentracija je pozitivna).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-meji
besedilo: »Na začetku je $c(\mathrm{A^-}) = 0$ (logaritem gre proti $-\infty$), v EP je $c(\mathrm{HA}) = 0$ (proti $+\infty$)« -/
theorem n2_meji (c : ℝ) (hc : 0 < c) : Tendsto (fun a => Real.logb 10 (a / c)) (𝓝[>] 0) atBot ∧ Tendsto (fun ha => Real.logb 10 (c / ha)) (𝓝[>] 0) atTop := by
  have k : Tendsto (fun a => Real.logb 10 a) (𝓝[>] 0) atBot := by
    unfold Real.logb; exact Real.tendsto_log_nhdsGT_zero.atBot_div_const (Real.log_pos (by norm_num))
  constructor
  · refine (tendsto_atBot_add_const_right _ (-Real.logb 10 c) k).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with a (ha : 0 < a)
    rw [Real.logb_div ha.ne' hc.ne']; ring
  · refine (tendsto_atTop_add_const_right _ (Real.logb 10 c) (tendsto_neg_atBot_atTop.comp k)).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with a (ha : 0 < a)
    rw [Function.comp, Real.logb_div hc.ne' ha.ne']; ring

example := n2_meji 1 one_pos

/-- Na začetku √(Kₐc) (ob pogojih, 5 %), v EP obrazec 7 + ½pKₐ + ½log c.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#n2-odgovor
besedilo: »Na začetku računamo $\sqrt{K_\mathrm{a}c}$, v EP pa $\mathrm{pH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c(\mathrm{A^-})$.« -/
theorem n2_odgovor (K c : ℝ) (hK : 0 < K) (hc : 0 < c) : (100 < c / K → 100 * Kw < K * c → ∀ h oh ha a, Sibka K c 0 h oh ha a → |h / √(K * c) - 1| < 0.05) ∧
    (∀ h, h * √(Kw * c / K) = Kw → pX h = 7 + 1 / 2 * pX K + 1 / 2 * Real.logb 10 c) :=
  ⟨fun r w h oh ha a s => ((zacetek K c hK r).2 h oh ha a s).2 w, fun h e => (n2_ph K c h hK hc e).2.2.2⟩

example := (n2_odgovor 1.75e-5 0.1 (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num [Kw]) _ _ _ _ (s0 (by norm_num) (by norm_num) le_rfl)

/-! ## Korak za korakom, kviz -/

/-- pomozno -/
abbrev Krivulja (h oh ha a : ℝ → ℝ) : Prop := ∀ V ≥ 0, Sibka 1.75e-5 (zmes 0.1000 25.00 V) (zmes 0.1000 V 25.00) (h V) (oh V) (ha V) (a V)

/-- pomozno -/
theorem krivulja : ∃ h oh ha a, Krivulja h oh ha a :=
  ⟨_, _, _, _, fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2⟩

/-- pomozno -/
theorem kr {h oh ha a : ℝ → ℝ} (s : Krivulja h oh ha a) (V : ℝ) (hV : 0 ≤ V) : Sibka 1.75e-5 (zmes 0.1000 25 V) (zmes 0.1000 V 25) (h V) (oh V) (ha V) (a V) := by
  have := s V hV; norm_num at this ⊢; exact this

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l4 {x : ℝ} (h1 : (4 : ℝ) ≤ x) (h2 : x ≤ (4 : ℝ)) : |Real.logb 10 x - (0.60)| < 0.005 := lgint (4) (4) 5 43 (3) (26) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Začetek titracije ocetne kisline.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#drugace-zacetek
besedilo: »**Začetek** ($0\,\mathrm{mL}$): samo šibka kislina, $c(\mathrm{H_3O^+}) = \sqrt{K_\mathrm{a} c}$, $\mathrm{pH} \approx 2{,}88$.« -/
theorem drugace_zacetek (h oh ha a : ℝ → ℝ) (s : Krivulja h oh ha a) : |pX √(1.75e-5 * 0.1000) - 2.88| < 0.005 ∧ |pX (h 0) - 2.88| < 0.005 :=
  ⟨l132 k132.1.le k132.2.le, (o0 (kr s 0 le_rfl)).2⟩

example := drugace_zacetek _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)

/-- Pufer pri 20,00 mL: 2 mmol A⁻ in 0,5 mmol HA, pH = 5,36 (iz HH in iz natančnega modela).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#drugace-pufer
besedilo: »**Pred EP** (npr. $20{,}00\,\mathrm{mL}$): pufer HA/A⁻. Nastalo je $2\,\mathrm{mmol}$ A⁻, ostalo $0{,}5\,\mathrm{mmol}$ HA. $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{2}{0{,}5} \approx 4{,}76 + 0{,}60 = 5{,}36$.« -/
theorem drugace_pufer (h oh ha a : ℝ → ℝ) (s : Krivulja h oh ha a) : (0.1000 * 20.00 : ℝ) = 2 ∧ (0.1000 * 25.00 - 2 : ℝ) = 0.5 ∧ |Real.logb 10 (2 / 0.5) - 0.60| < 0.005 ∧
    (4.76 + 0.60 : ℝ) = 5.36 ∧ |pX (h 20) - 5.36| < 0.005 :=
  ⟨by norm_num, by norm_num, by rw [show (2 / 0.5 : ℝ) = 4 by norm_num]; exact l4 le_rfl le_rfl, by norm_num, (o20 (kr s 20 (by norm_num))).2⟩

example := drugace_pufer _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)

/-- Polovica EP pri 12,50 mL.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#drugace-polovica
besedilo: »**Polovica EP** ($12{,}50\,\mathrm{mL}$): razmerje $1$, $\log 1 = 0$, $\mathrm{pH} = 4{,}76$.« -/
theorem drugace_polovica (h oh ha a : ℝ → ℝ) (s : Krivulja h oh ha a) : (0.1000 * 12.50 : ℝ) / (0.1000 * 25.00 - 0.1000 * 12.50) = 1 ∧ Real.logb 10 1 = 0 ∧ |pX (h 12.5) - 4.76| < 0.005 :=
  ⟨by norm_num, Real.logb_one, (o12 (kr s 12.5 (by norm_num))).2⟩

example := drugace_polovica _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)

/-- EP: 0,05 mol/L acetata, pH ≈ 8,73.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#drugace-ep
besedilo: »**EP** ($25{,}00\,\mathrm{mL}$): samo A⁻ ($0{,}05\,\mathrm{mol/L}$), računaš kot šibko bazo, $\mathrm{pH} \approx 8{,}73$.« -/
theorem drugace_ep (h oh ha a : ℝ → ℝ) (s : Krivulja h oh ha a) : (0.1000 * 25.00 / (25.00 + 25.00) : ℝ) = 0.05 ∧ |pX (h 25) - 8.73| < 0.005 :=
  ⟨by norm_num, (o25 (kr s 25 (by norm_num))).2⟩

example := drugace_ep _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)

/-- Po EP: presežek 0,1 mmol v 51 mL, pH ≈ 11,29 pri ocetni in pri klorovodikovi kislini.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#drugace-po-ep
besedilo: »**Po EP** ($26{,}00\,\mathrm{mL}$): odloča presežek OH⁻, $0{,}1\,\mathrm{mmol}$ v $51\,\mathrm{mL}$, $\mathrm{pH} \approx 11{,}29$, enako kot pri HCl.« -/
theorem drugace_po_ep (h oh ha a : ℝ → ℝ) (s : Krivulja h oh ha a) (h' oh' : ℝ) (m : Mocna (zmes 0.1000 25 26) (zmes 0.1000 26 25) h' oh') :
    (0.1000 * 26.00 - 0.1000 * 25.00 : ℝ) = 0.1 ∧ (25.00 + 26.00 : ℝ) = 51 ∧ |pX (h 26) - 11.29| < 0.005 ∧ |pX h' - 11.29| < 0.005 :=
  ⟨by norm_num, by norm_num, (o26 (kr s 26 (by norm_num))).2, (m26 m).2⟩

example := drugace_po_ep _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)
  _ _ (m0 _ _)

/-- Šibka kislina ima pri enaki koncentraciji vedno višji začetni pH kot močna; pri ocetni je pri polovici EP pH 4,76, v EP nad 7, po EP je [OH⁻] presežek baze (napaka pod 0,1 %).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-krivulja
besedilo: »Šibka kislina začne višje (delna protoliza), pri polovici EP je $\mathrm{pH} = \mathrm{p}K_\mathrm{a} = 4{,}76$, v EP je pH nad $7$, po EP odloča presežek OH⁻.« -/
theorem kviz_krivulja : (∀ K C h oh ha a h' oh', Sibka K C 0 h oh ha a → Mocna C 0 h' oh' → pX h' < pX h) ∧
    (∀ h oh ha a, Krivulja h oh ha a → |pX (h 12.5) - 4.76| < 0.005 ∧ 7 < pX (h 25) ∧ |oh 26 - 0.1 / 51| < 0.001 * (0.1 / 51)) := by
  constructor
  · intro K C h oh ha a h' oh' s m
    rw [pX_lt m.hh s.hh]
    by_contra hn
    rw [not_lt] at hn
    have e1 : oh = Kw / h := by rw [eq_div_iff s.hh.ne', mul_comm]; exact s.voda
    have e2 : oh' = Kw / h' := by rw [eq_div_iff m.hh.ne', mul_comm]; exact m.voda
    have := div_le_div_of_nonneg_left Kw_poz.le m.hh hn
    linarith [s.naboj, s.masa, s.hha, m.naboj]
  · intro h oh ha a s
    have s26 := kr s 26 (by norm_num)
    have k := (o26 s26).1
    have e : oh 26 = Kw / h 26 := by rw [eq_div_iff s26.hh.ne', mul_comm]; exact s26.voda
    have q := (o25 (kr s 25 (by norm_num))).2
    rw [abs_lt] at q
    refine ⟨(o12 (kr s 12.5 (by norm_num))).2, by linarith [q.1], ?_⟩
    rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ s26.hh, div_lt_iff₀ s26.hh]
    norm_num [Kw]; constructor <;> linarith [k.1, k.2]

example := kviz_krivulja.1 1 1 _ _ _ _ _ _ (s0 (by norm_num) (by norm_num) le_rfl) (m0 _ _)
example := kviz_krivulja.2 _ _ _ _ (fun V hV => (s1 (V := V) (K := 1.75e-5) (ck := 0.1000) (Vk := 25.00) (cb := 0.1000) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hV).2.2)

/-- Napaka z obrnjenim razmerjem koncentracij da 2 mL, prava poraba je 50 mL.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-obrnjeno
besedilo: »Obrnil si razmerje koncentracij; titrant je bolj razredčen, zato ga potrebuješ več, ne manj.« -/
theorem kviz_obrnjeno (V : ℝ) (e : EP 1 1 (0.5 * 10) (0.1 * V)) : 10 * (0.1 / 0.5) = (2 : ℝ) ∧ V = 10 * (0.5 / 0.1) ∧ 2 < V := by
  simp only [EP, Int.cast_one, div_one] at e
  refine ⟨by norm_num, ?_, ?_⟩ <;> norm_num at e ⊢ <;> linarith

example := kviz_obrnjeno 50 (by norm_num [EP])

/-- Enaka prostornina v EP zahteva enaki koncentraciji (c_k, V > 0).
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-enak-volumen
besedilo: »Enak volumen velja le, če sta koncentraciji enaki.« -/
theorem kviz_enak_volumen (ck cb V : ℝ) (hV : 0 < V) : EP 1 1 (ck * V) (cb * V) ↔ ck = cb := by
  simp only [EP, Int.cast_one, div_one]; rw [mul_left_inj' hV.ne', eq_comm]

example := kviz_enak_volumen 1 1 1 one_pos

/-- Poraba titranta.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-poraba
besedilo: »$V_\mathrm{b} = c_\mathrm{k} V_\mathrm{k} / c_\mathrm{b} = 0{,}5 \cdot 10 / 0{,}1 = 50\,\mathrm{mL}$« -/
theorem kviz_poraba (ck Vk cb V : ℝ) (hc : cb ≠ 0) (e : EP 1 1 (ck * Vk) (cb * V)) : V = ck * Vk / cb ∧ (0.5 * 10 / 0.1 : ℝ) = 50 := by
  simp only [EP, Int.cast_one, div_one] at e
  exact ⟨by rw [← e]; field_simp, by norm_num⟩

example := kviz_poraba 0.5 10 0.1 50 (by norm_num) (by norm_num [EP])

/-- Pri polovici EP je pH = pKₐ = 3,75; s podvojenim pH bi dobil 10^(−7,5), kar je manj kot tisočinka prave vrednosti.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-podvojil
besedilo: »pH pri polovici EP si podvojil; pri polovici EP velja kar $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.« -/
theorem kviz_podvojil (K n h V : ℝ) (hK : 0 < K) (hn : 0 < n) (hV : 0 < V) (e : K = h * (n / 2 / V) / ((n - n / 2) / V)) (hp : pX h = 3.75) :
    pX h = pX K ∧ (10 : ℝ) ^ (-(2 * pX h)) = (10 : ℝ) ^ (-(7.5 : ℝ)) ∧ (10 : ℝ) ^ (-(7.5 : ℝ)) < 0.001 * K := by
  have a := (p4_formula K n h V hK hn hV e).1
  refine ⟨a, by rw [hp]; norm_num, ?_⟩
  have b := (pX_iff hK _).1 (a.symm.trans hp)
  rw [b, show (-(7.5 : ℝ)) = -3.75 + -3.75 by norm_num, Real.rpow_add (by norm_num)]
  refine mul_lt_mul_of_pos_right ?_ (by positivity)
  calc (10 : ℝ) ^ (-(3.75 : ℝ)) < (10 : ℝ) ^ (-(3 : ℝ)) := Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
    _ = 0.001 := by rw [Real.rpow_neg (by norm_num)]; norm_num

example := kviz_podvojil ((10 : ℝ) ^ (-(3.75 : ℝ))) 2 ((10 : ℝ) ^ (-(3.75 : ℝ))) 1 (by positivity) (by norm_num) (by norm_num) (by norm_num) ((pX_iff (by positivity) _).2 rfl)

/-- Kₐ iz pH = 3,75 pri polovici EP.
trditev: UNI-ULFKKT-ANAL1/kislinsko-bazne-titracije#kviz-ka
besedilo: »Pri polovici EP je $c(\mathrm{HA}) = c(\mathrm{A^-})$, zato $\mathrm{p}K_\mathrm{a} = 3{,}75$ in $K_\mathrm{a} = 10^{-3{,}75} \approx 1{,}8 \cdot 10^{-4}$« -/
theorem kviz_ka (K a ha h : ℝ) (h0 : 0 < h) (h1 : 0 < a) (e : ha = a) (hK : K = h * a / ha) (hp : pX h = 3.75) :
    pX K = 3.75 ∧ K = (10 : ℝ) ^ (-(3.75 : ℝ)) ∧ |K - 1.8e-4| < 0.05e-4 := by
  have q : K = h := by rw [hK, e]; field_simp
  have b := (pX_iff h0 _).1 hp
  refine ⟨by rw [q, hp], by rw [q, b], ?_⟩
  have := pot 1.75e-4 1.85e-4 15 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [q, b]; norm_num at this ⊢; rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := kviz_ka ((10 : ℝ) ^ (-(3.75 : ℝ))) 1 1 ((10 : ℝ) ^ (-(3.75 : ℝ))) (by positivity) one_pos rfl (by norm_num) ((pX_iff (by positivity) _).2 rfl)

end Evklid.Lekcije.UNI_ULFKKT_ANAL1.KislinskoBazneTitracije
