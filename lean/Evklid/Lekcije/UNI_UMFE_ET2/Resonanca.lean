/-
vir: content/lessons/UNI-UMFE-ET2/resonanca.md
sha256: 74f49dfee0dacf57e9736c526d286f36bad088b81622fba2a3772e9d219d6b65
Model: veličine so realna števila v osnovnih enotah SI, enote so izpuščene; mH, µF, nF, pF, kHz, mA so faktorji potenc 10. Kazalci (kompleksne
amplitude) so kompleksna števila, j = `Complex.I`, amplituda je norma. Naravni zakoni so predpostavke: Kirchhoffova zakona in zakoni elementov
v kazalcih (U_R = RI, U_L = jωLI, I = jωCU_C) so polja struktur `Zaporedni` (zaporedni krog), `Vzporedni` (idealni vzporedni krog) in `Realni`
(tuljava z upornostjo vzporedno s kondenzatorjem); impedanca, admitanca, resonanca, mejni frekvenci in kvaliteta so iz njih izpeljane.
V času: C·u_C' = i, `Nihaj`. `w0` = 1/√(LC), `tok` = U/|Z(ω)|, `Mejna` = frekvenca, pri kateri je tok I₀/√2. »≈« je dokazan z mejo pol enote
zadnjega zapisanega mesta (pri 67 820 z mejo 5); kjer lekcija naprej računa z zaokroženo vrednostjo, je izid dokazan iz natančne.
Ni v Leanu: zgodba o hali in sončni elektrarni, risbi, odgovor o izbiri vezave za izločanje ali poudarjanje, gugalnica, uporaba v stroki
razen približka h = √(S_k/Q_C); da zakoni veljajo za resnične elemente; mejna vrednost standarda 6 % in dušilke; »pri velikem Q je razlika
zanemarljiva«; besedila nalog (podatki so v izrekih); izpitna vprašanja (izpeljave same so dokazane); povezava med padanjem napetosti in
Q-kratnikom pri realnem vzporednem krogu (kviz 1; dokazano je številčno v Primeru 3, natančno je kratnik √(1 + Q²)); da je impedanca realnega
vzporednega kroga pri ω₀ največja (velja le približno); fazni kot toka tuljave 73,6° v Nalogi 1.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_UMFE_ET2.Resonanca

open Real
/-- Zaporedni krog R, L, C pri krožni frekvenci ω: napetost vira U, skupni tok Ik in napetosti na elementih (kazalci). -/
structure Zaporedni (R L C ω : ℝ) (U Ik UR UL UC : ℂ) : Prop where
  zanka : U = UR + UL + UC
  upor : UR = R * Ik
  tuljava : UL = Complex.I * ω * L * Ik
  kond : Ik = Complex.I * ω * C * UC
/-- Idealni vzporedni krog: skupna napetost U, tok vira Ik in tokovi vej. -/
structure Vzporedni (R L C ω : ℝ) (U Ik IR IL IC : ℂ) : Prop where
  vozlisce : Ik = IR + IL + IC
  upor : U = R * IR
  tuljava : U = Complex.I * ω * L * IL
  kond : IC = Complex.I * ω * C * U
/-- Realni vzporedni krog: veja z R in L zaporedno, vzporedno pa C. -/
structure Realni (R L C ω : ℝ) (U Ik IL IC : ℂ) : Prop where
  vozlisce : Ik = IL + IC
  veja : U = R * IL + Complex.I * ω * L * IL
  kond : IC = Complex.I * ω * C * U
/-- Impedanca zaporednega kroga. -/
noncomputable def Zz (R L C ω : ℝ) : ℂ := R + Complex.I * ((ω * L - 1 / (ω * C) : ℝ) : ℂ)
/-- Admitanca idealnega vzporednega kroga. -/
noncomputable def Yv (R L C ω : ℝ) : ℂ := ((1 / R : ℝ) : ℂ) + Complex.I * ((ω * C - 1 / (ω * L) : ℝ) : ℂ)
/-- Admitanca realnega vzporednega kroga. -/
noncomputable def Yr (R L C ω : ℝ) : ℂ := 1 / (R + Complex.I * ω * L) + Complex.I * ω * C
/-- Idealna resonančna krožna frekvenca. -/
noncomputable def w0 (L C : ℝ) : ℝ := 1 / √(L * C)
/-- Resonančna krožna frekvenca realnega vzporednega kroga. -/
noncomputable def wr (R L C : ℝ) : ℝ := √(1 / (L * C) - R ^ 2 / L ^ 2)
/-- Amplituda toka zaporednega kroga pri amplitudi napetosti U. -/
noncomputable def tok (U R L C ω : ℝ) : ℝ := U / ‖Zz R L C ω‖
/-- Mejna frekvenca: tok je I₀/√2, I₀ = U/R. -/
def Mejna (U R L C ω : ℝ) : Prop := 0 < ω ∧ tok U R L C ω = U / R / √2
/-- Nihanje pri resonanci: tok Ip·sin ω₀t skozi kondenzator (C·u_C' = i), napetost u_C je sinusna (ustaljeno stanje). -/
structure Nihaj (L C Ip : ℝ) (i uC : ℝ → ℝ) : Prop where
  tok : ∀ t, i t = Ip * sin (w0 L C * t)
  kond : ∀ t, HasDerivAt uC (i t / C) t
  ustaljeno : ∃ A B, ∀ t, uC t = A * sin (w0 L C * t) + B * cos (w0 L C * t)

/-! ## Pomožno: meje -/

/-- pomozno -/
theorem norm_ab (a b : ℝ) : ‖(a : ℂ) + Complex.I * (b : ℂ)‖ = √(a ^ 2 + b ^ 2) := by
  rw [mul_comm, Complex.norm_add_mul_I]
/-- pomozno -/
theorem mmn {a b c d x y : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a * c ≤ x * y ∧ x * y ≤ b * d :=
  ⟨mul_le_mul hx.1 hy.1 hc (ha.trans hx.1), mul_le_mul hx.2 hy.2 (hc.trans hy.1) ((ha.trans hx.1).trans hx.2)⟩
/-- pomozno -/
theorem mdl {a b c d x y : ℝ} (ha : 0 ≤ a) (hc : 0 < c) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a / d ≤ x / y ∧ x / y ≤ b / c :=
  ⟨div_le_div₀ (ha.trans hx.1) hx.1 (hc.trans_le hy.1) hy.2, div_le_div₀ ((ha.trans hx.1).trans hx.2) hx.2 hc hy.1⟩
/-- pomozno -/
theorem mkr {a b x : ℝ} (p q : ℝ) (hx : a ≤ x ∧ x ≤ b) (hp : p ^ 2 ≤ a) (hq0 : 0 ≤ q) (hq : b ≤ q ^ 2) : p ≤ √x ∧ √x ≤ q :=
  ⟨Real.le_sqrt_of_sq_le (hp.trans hx.1), Real.sqrt_le_iff.2 ⟨hq0, hx.2.trans hq⟩⟩
/-- pomozno -/
theorem mpl {a b c d x y : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a + c ≤ x + y ∧ x + y ≤ b + d :=
  ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩
/-- pomozno -/
theorem mmi {a b c d x y : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a - d ≤ x - y ∧ x - y ≤ b - c :=
  ⟨sub_le_sub hx.1 hy.2, sub_le_sub hx.2 hy.1⟩
/-- pomozno -/
theorem mto (x : ℝ) : x ≤ x ∧ x ≤ x := ⟨le_rfl, le_rfl⟩
/-- pomozno -/
theorem mpi : 3.141592 ≤ π ∧ π ≤ 3.141593 := ⟨Real.pi_gt_d6.le, Real.pi_lt_d6.le⟩
/-- Iz mej l ≤ x ≤ u sledi |x − v| < e.
pomozno -/
theorem bl {x l u v e : ℝ} (h : l ≤ x ∧ x ≤ u) (h1 : v - e < l) (h2 : u < v + e) : |x - v| < e := by
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]
/-! ## Pomožno: ω₀ in krogi -/
/-- pomozno -/
theorem w0_poz {L C : ℝ} (hL : 0 < L) (hC : 0 < C) : 0 < w0 L C ∧ w0 L C ^ 2 * (L * C) = 1 ∧ w0 L C ^ 2 = 1 / (L * C) := by
  have h : 0 < L * C := mul_pos hL hC
  have k : w0 L C ^ 2 = 1 / (L * C) := by rw [w0, div_pow, Real.sq_sqrt h.le, one_pow]
  exact ⟨by unfold w0; positivity, by rw [k]; field_simp, k⟩
/-- pomozno -/
theorem w0_iff {L C w : ℝ} (hL : 0 < L) (hC : 0 < C) (hw : 0 < w) : w = w0 L C ↔ w ^ 2 * (L * C) = 1 := by
  have h := w0_poz hL hC
  constructor
  · intro e; rw [e]; exact h.2.1
  · intro e
    have : w ^ 2 = w0 L C ^ 2 := mul_right_cancel₀ (mul_pos hL hC).ne' (e.trans h.2.1.symm)
    exact (pow_left_inj₀ hw.le h.1.le two_ne_zero).1 this
/-- pomozno -/
theorem w0_C {L w : ℝ} (hL : 0 < L) (hw : 0 < w) : w0 L (1 / (w ^ 2 * L)) = w :=
  ((w0_iff hL (by positivity) hw).2 (by field_simp)).symm
/-- pomozno -/
theorem C_w0 {L C w : ℝ} (hL : 0 < L) (hC : 0 < C) (h : w0 L C = w) : C = 1 / (w ^ 2 * L) := by
  have k := w0_poz hL hC
  rw [h] at k
  rw [eq_div_iff (by have := k.1; positivity)]; linarith [k.2.1]
/-- pomozno -/
theorem X0 {L C : ℝ} (hL : 0 < L) (hC : 0 < C) : w0 L C * L = √(L / C) ∧ 1 / (w0 L C * C) = √(L / C) := by
  have h := w0_poz hL hC
  have p := h.1
  have a : w0 L C * L = √(L / C) := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    rw [show w0 L C * L * (w0 L C * L) = w0 L C ^ 2 * L ^ 2 by ring, h.2.2]; field_simp
  refine ⟨a, ?_⟩
  rw [← a, div_eq_iff (by positivity)]; linarith [h.2.1]
/-- pomozno -/
theorem Zz_w0 {R L C : ℝ} (hL : 0 < L) (hC : 0 < C) : Zz R L C (w0 L C) = R := by
  have h := X0 hL hC
  rw [Zz, h.1, h.2, sub_self]; simp
/-- pomozno -/
theorem Zz_norm (R L C ω : ℝ) : ‖Zz R L C ω‖ = √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) := norm_ab _ _
/-- pomozno -/
theorem Zz_poz {R : ℝ} (_hR : 0 < R) (L C ω : ℝ) : R ≤ ‖Zz R L C ω‖ := by
  rw [Zz_norm]; exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg (ω * L - 1 / (ω * C))])
/-- Jalovi del je pri ω > 0 nič natanko pri ω₀.
pomozno -/
theorem jal_nic {L C w : ℝ} (hL : 0 < L) (hC : 0 < C) (hw : 0 < w) : w * L - 1 / (w * C) = 0 ↔ w = w0 L C := by
  rw [w0_iff hL hC hw]
  have : w * L - 1 / (w * C) = (w ^ 2 * (L * C) - 1) / (w * C) := by field_simp
  rw [this, div_eq_zero_iff, sub_eq_zero]
  exact ⟨fun h => h.resolve_right (by positivity), Or.inl⟩
/-- pomozno -/
theorem zap_vse {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (h : Zaporedni R L C ω U Ik UR UL UC) :
    U = Zz R L C ω * Ik ∧ ‖Ik‖ = tok ‖U‖ R L C ω ∧ ‖UR‖ = R * ‖Ik‖ ∧ ‖UL‖ = ω * L * ‖Ik‖ ∧ ‖UC‖ = 1 / (ω * C) * ‖Ik‖ := by
  obtain ⟨hc, hw⟩ : (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hC.ne' hω.ne'
  have uc : UC = -Complex.I * (1 / (ω * C)) * Ik := by
    rw [h.kond]; field_simp; linear_combination UC * Complex.I_sq
  have z : U = Zz R L C ω * Ik := by
    rw [h.zanka, h.upor, h.tuljava, uc, Zz]; push_cast; ring
  have p := hR.trans_le (Zz_poz hR L C ω)
  refine ⟨z, ?_, ?_, ?_, ?_⟩
  · rw [tok, eq_div_iff p.ne', z, norm_mul, mul_comm]
  · rw [h.upor, norm_mul, Complex.norm_real, Real.norm_of_nonneg hR.le]
  · rw [h.tuljava]; simp [abs_of_pos hω, abs_of_pos hL]
  · rw [uc]; simp [abs_of_pos hω, abs_of_pos hC]
/-- Zaporedni krog s tokom Ik obstaja.
pomozno -/
theorem zap_je {R L C ω : ℝ} (hC : 0 < C) (hω : 0 < ω) (U : ℂ) (hZ : 0 < R) :
    Zaporedni R L C ω U (U / Zz R L C ω) (R * (U / Zz R L C ω)) (Complex.I * ω * L * (U / Zz R L C ω)) (-Complex.I * (1 / (ω * C)) * (U / Zz R L C ω)) := by
  obtain ⟨hc, hw⟩ : (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hC.ne' hω.ne'
  have hz : Zz R L C ω ≠ 0 := norm_pos_iff.1 (hZ.trans_le (Zz_poz hZ L C ω))
  refine ⟨?_, rfl, rfl, ?_⟩
  · have : U = Zz R L C ω * (U / Zz R L C ω) := by field_simp
    generalize U / Zz R L C ω = x at this
    rw [this, Zz]; push_cast; ring
  · generalize U / Zz R L C ω = x
    field_simp; linear_combination x * Complex.I_sq
/-- pomozno -/
theorem zap_w0 {R L C : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) :
    U = R * Ik ∧ ‖Ik‖ = ‖U‖ / R ∧ ‖UL‖ = √(L / C) * ‖Ik‖ ∧ ‖UC‖ = √(L / C) * ‖Ik‖ ∧ ‖UR‖ = ‖U‖ := by
  have k := zap_vse hR hL hC (w0_poz hL hC).1 h
  have x := X0 hL hC
  rw [Zz_w0 hL hC, x.1, x.2, tok, Zz_w0 hL hC, Complex.norm_real, Real.norm_of_nonneg hR.le] at k
  exact ⟨k.1, k.2.1, k.2.2.2.1, k.2.2.2.2, by rw [k.2.2.1, k.2.1]; field_simp⟩
/-- pomozno -/
theorem d_inj {u a b : ℝ} (hu : u ≠ 0) (ha : 0 < a) (hb : 0 < b) : u / a = u / b ↔ a = b := by
  rw [div_eq_div_iff ha.ne' hb.ne']; exact ⟨fun h => (mul_left_cancel₀ hu h).symm, fun h => by rw [h]⟩
/-- pomozno -/
theorem im_ab (a b : ℝ) : ((a : ℂ) + Complex.I * (b : ℂ)).im = b := by simp
/-- pomozno -/
theorem re_ab (a b : ℝ) : ((a : ℂ) + Complex.I * (b : ℂ)).re = a := by simp
/-- pomozno -/
theorem tok_iff {U R L C ω : ℝ} (hU : 0 < U) (hR : 0 < R) : tok U R L C ω = U / R / √2 ↔ (ω * L - 1 / (ω * C)) ^ 2 = R ^ 2 := by
  have p := hR.trans_le (Zz_poz hR L C ω)
  have s : (0 : ℝ) < √2 := by positivity
  rw [tok, div_div, d_inj hU.ne' p (by positivity), Zz_norm, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
  have : R * √2 * (R * √2) = 2 * R ^ 2 := by
    rw [show R * √2 * (R * √2) = R ^ 2 * (√2 * √2) by ring, Real.mul_self_sqrt (by norm_num)]; ring
  rw [this]; constructor <;> intro h <;> linarith
/-- pomozno -/
theorem kvadr {a s w : ℝ} (hw : 0 < w) (hs : a < s) : w ^ 2 - 2 * a * w - (s ^ 2 - a ^ 2) = 0 ↔ w = a + s := by
  rw [show w ^ 2 - 2 * a * w - (s ^ 2 - a ^ 2) = (w - (a + s)) * (w + (s - a)) by ring, mul_eq_zero, sub_eq_zero]
  exact ⟨fun h => h.resolve_right (by linarith), Or.inl⟩
/-- pomozno -/
theorem kvadr' {a s w : ℝ} (hw : 0 < w) (ha : 0 < a) (hs : a < s) : w ^ 2 + 2 * a * w - (s ^ 2 - a ^ 2) = 0 ↔ w = -a + s := by
  rw [show w ^ 2 + 2 * a * w - (s ^ 2 - a ^ 2) = (w - (-a + s)) * (w + (s + a)) by ring, mul_eq_zero, sub_eq_zero]
  exact ⟨fun h => h.resolve_right (by linarith), Or.inl⟩
/-- pomozno -/
theorem krat_w {R L C w : ℝ} (hL : 0 < L) (hC : 0 < C) (hw : 0 < w) (r : ℝ) :
    w * L - 1 / (w * C) = r * R ↔ w ^ 2 - r * (R / L) * w - w0 L C ^ 2 = 0 := by
  rw [(w0_poz hL hC).2.2, ← sub_eq_zero]
  have : w ^ 2 - r * (R / L) * w - 1 / (L * C) = (w * L - 1 / (w * C) - r * R) * (w / L) := by field_simp; ring
  rw [this, mul_eq_zero]
  exact ⟨Or.inl, fun h => h.resolve_right (by positivity)⟩
/-- Koren s iz izreka o pasovni širini.
pomozno -/
theorem s_vec {R L C : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) : R / (2 * L) < √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) ∧
    √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) ^ 2 - (R / (2 * L)) ^ 2 = w0 L C ^ 2 := by
  have p := (w0_poz hL hC).1
  have e : (R / (2 * L)) ^ 2 = R ^ 2 / (4 * L ^ 2) := by rw [div_pow]; ring
  refine ⟨Real.lt_sqrt_of_sq_lt (by rw [e]; nlinarith [pow_pos p 2]), ?_⟩
  rw [Real.sq_sqrt (by positivity), e]; ring
/-- pomozno -/
theorem mejna_iff {U R L C : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (ω : ℝ) : Mejna U R L C ω ↔
    ω = -(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) ∨ ω = R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) := by
  have s := s_vec hR hL hC
  have a : 0 < R / (2 * L) := by positivity
  have key : 0 < ω → (tok U R L C ω = U / R / √2 ↔
    ω = -(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) ∨ ω = R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) := fun hw => by
    have e : 2 * (R / (2 * L)) = R / L := by field_simp
    rw [tok_iff hU hR, sq_eq_sq_iff_eq_or_eq_neg, ← kvadr hw s.1, ← kvadr' hw a s.1, s.2, e]
    have k1 := krat_w (R := R) hL hC hw 1
    have k2 := krat_w (R := R) hL hC hw (-1)
    rw [one_mul, one_mul] at k1
    rw [show (-1 : ℝ) * R = -R by ring, show ω ^ 2 - -1 * (R / L) * ω = ω ^ 2 + R / L * ω by ring] at k2
    rw [k1, k2, or_comm]
  constructor
  · intro h; exact (key h.1).1 h.2
  · intro h
    have hw : 0 < ω := by rcases h with h | h <;> rw [h] <;> linarith [s.1]
    exact ⟨hw, (key hw).2 h⟩
/-- pomozno -/
theorem vzp_vse {R L C ω : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hω : 0 < ω) (h : Vzporedni R L C ω U Ik IR IL IC) :
    Ik = Yv R L C ω * U := by
  obtain ⟨hr, hl, hw⟩ : (R : ℂ) ≠ 0 ∧ (L : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hR.ne' (And.intro hL.ne' hω.ne')
  have r : IR = U / R := by rw [h.upor]; field_simp
  have l : IL = -Complex.I * (1 / (ω * L)) * U := by
    rw [h.tuljava]; field_simp; linear_combination IL * Complex.I_sq
  rw [h.vozlisce, r, l, h.kond, Yv]; push_cast; ring
/-- pomozno -/
theorem Yv_w0 {R L C : ℝ} (hL : 0 < L) (hC : 0 < C) : Yv R L C (w0 L C) = ((1 / R : ℝ) : ℂ) := by
  have h := X0 hC hL
  have e : w0 C L = w0 L C := by unfold w0; rw [mul_comm]
  rw [e] at h
  rw [Yv, h.1, h.2, sub_self]; simp
/-- pomozno -/
theorem vzp_je {R L C ω : ℝ} (hR : 0 < R) (hL : 0 < L) (hω : 0 < ω) (U : ℂ) :
    Vzporedni R L C ω U (U / R + -Complex.I * (1 / (ω * L)) * U + Complex.I * ω * C * U) (U / R) (-Complex.I * (1 / (ω * L)) * U) (Complex.I * ω * C * U) := by
  obtain ⟨hr, hl, hw⟩ : (R : ℂ) ≠ 0 ∧ (L : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hR.ne' (And.intro hL.ne' hω.ne')
  exact ⟨rfl, by field_simp, by field_simp; linear_combination U * Complex.I_sq, rfl⟩
/-- Pri resonanci: U = RI, I_L in I_C sta Q-krat večja od I.
pomozno -/
theorem vzp_w0 {R L C : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (h : Vzporedni R L C (w0 L C) U Ik IR IL IC) :
    U = R * Ik ∧ ‖IL‖ = R / (w0 L C * L) * ‖Ik‖ ∧ ‖IC‖ = R / (w0 L C * L) * ‖Ik‖ ∧ R / (w0 L C * L) = w0 L C * R * C := by
  have p := w0_poz hL hC
  have hr : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have u : U = R * Ik := by
    rw [vzp_vse hR hL p.1 h, Yv_w0 hL hC]; push_cast; field_simp
  have q : R / (w0 L C * L) = w0 L C * R * C := by
    have := p.1
    rw [div_eq_iff (by positivity)]; linear_combination (-R) * p.2.1
  have nu : ‖U‖ = R * ‖Ik‖ := by rw [u, norm_mul, Complex.norm_real, Real.norm_of_nonneg hR.le]
  refine ⟨u, ?_, ?_, q⟩
  · have : ‖U‖ = w0 L C * L * ‖IL‖ := by
      conv_lhs => rw [h.tuljava]
      simp [abs_of_pos p.1, abs_of_pos hL]
    have w := p.1
    rw [div_mul_eq_mul_div, eq_div_iff (by positivity), ← nu, this]; ring
  · rw [h.kond, q, norm_mul, nu]; simp [abs_of_pos p.1, abs_of_pos hC]; ring
/-- pomozno -/
theorem imen {R L ω : ℝ} (hR : 0 < R) : (R : ℂ) + Complex.I * ω * L ≠ 0 := fun h => by
  have := congrArg Complex.re h
  simp at this; exact hR.ne' this
/-- Admitanca realnega vzporednega kroga, razstavljena.
pomozno -/
theorem Yr_raz {R L C ω : ℝ} (hR : 0 < R) : Yr R L C ω = ((R / (R ^ 2 + ω ^ 2 * L ^ 2) : ℝ) : ℂ) +
    Complex.I * ((ω * C - ω * L / (R ^ 2 + ω ^ 2 * L ^ 2) : ℝ) : ℂ) := by
  have h1 := imen (L := L) (ω := ω) hR
  have h2 : ((R : ℂ) ^ 2 + ω ^ 2 * L ^ 2) ≠ 0 := by
    have : 0 < R ^ 2 + ω ^ 2 * L ^ 2 := by positivity
    exact_mod_cast this.ne'
  rw [Yr]; push_cast; field_simp
  linear_combination ((ω : ℂ) ^ 2 * L ^ 2) * Complex.I_sq
/-- pomozno -/
theorem Yr_jal {R L C ω : ℝ} (hR : 0 < R) (hL : 0 < L) (_hC : 0 < C) (hω : 0 < ω) : ω * C - ω * L / (R ^ 2 + ω ^ 2 * L ^ 2) = 0 ↔
    C * (R ^ 2 + ω ^ 2 * L ^ 2) = L := by
  have d : 0 < R ^ 2 + ω ^ 2 * L ^ 2 := by positivity
  rw [show ω * C - ω * L / (R ^ 2 + ω ^ 2 * L ^ 2) = ω * (C * (R ^ 2 + ω ^ 2 * L ^ 2) - L) / (R ^ 2 + ω ^ 2 * L ^ 2) by field_simp,
    div_eq_zero_iff, mul_eq_zero, sub_eq_zero]
  exact ⟨fun h => (h.resolve_right d.ne').resolve_left hω.ne', fun h => Or.inl (Or.inr h)⟩
/-- pomozno -/
theorem wr_iff {R L C ω : ℝ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) : C * (R ^ 2 + ω ^ 2 * L ^ 2) = L ↔ ω = wr R L C := by
  have e : C * (R ^ 2 + ω ^ 2 * L ^ 2) = L ↔ ω ^ 2 = 1 / (L * C) - R ^ 2 / L ^ 2 := by
    rw [show 1 / (L * C) - R ^ 2 / L ^ 2 = (L - R ^ 2 * C) / (C * L ^ 2) by field_simp, eq_div_iff (by positivity)]
    constructor <;> intro h <;> linarith
  rw [e, wr, eq_comm (a := ω), Real.sqrt_eq_iff_mul_self_eq_of_pos hω, ← sq]
/-- pomozno -/
theorem wr_poz {R L C : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) : 0 < wr R L C ↔ R < √(L / C) := by
  rw [wr, Real.sqrt_pos, Real.lt_sqrt hR.le, sub_pos, lt_div_iff₀ hC, div_lt_div_iff₀ (by positivity) (by positivity)]
  constructor <;> intro h
  · have : L * (R ^ 2 * C) < L * L := by linarith
    exact lt_of_mul_lt_mul_left this hL.le
  · nlinarith
/-- pomozno -/
theorem real_vse {R L C ω : ℝ} {U Ik IL IC : ℂ} (hR : 0 < R) (h : Realni R L C ω U Ik IL IC) : Ik = Yr R L C ω * U := by
  have h1 := imen (L := L) (ω := ω) hR
  have : IL = U / (R + Complex.I * ω * L) := by rw [h.veja]; field_simp
  rw [h.vozlisce, this, h.kond, Yr]; ring
/-- pomozno -/
theorem real_je {R L C ω : ℝ} (hR : 0 < R) (U : ℂ) :
    Realni R L C ω U (U / (R + Complex.I * ω * L) + Complex.I * ω * C * U) (U / (R + Complex.I * ω * L)) (Complex.I * ω * C * U) := by
  have h1 := imen (L := L) (ω := ω) hR
  refine ⟨rfl, ?_, rfl⟩
  rw [← add_mul]; field_simp
/-- Realni krog pri svoji resonanci: U = L/(RC)·I, amplitudi tokov vej.
pomozno -/
theorem real_wr {R L C : ℝ} {U Ik IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hr : R < √(L / C)) (h : Realni R L C (wr R L C) U Ik IL IC) :
    U = ((L / (R * C) : ℝ) : ℂ) * Ik ∧ R ^ 2 + wr R L C ^ 2 * L ^ 2 = L / C ∧ ‖IL‖ = ‖U‖ / √(R ^ 2 + (wr R L C * L) ^ 2) ∧ ‖IC‖ = ‖U‖ * wr R L C * C := by
  have p := (wr_poz hR hL hC).2 hr
  have e := (wr_iff hL hC p).2 rfl
  have n : ‖(R : ℂ) + Complex.I * (wr R L C : ℝ) * L‖ = √(R ^ 2 + (wr R L C * L) ^ 2) := by
    rw [← norm_ab]; push_cast; rw [mul_assoc]
  have q : 0 < √(R ^ 2 + (wr R L C * L) ^ 2) := by positivity
  have s : R ^ 2 + wr R L C ^ 2 * L ^ 2 = L / C := by rw [eq_div_iff hC.ne']; linarith
  refine ⟨?_, s, ?_, ?_⟩
  · have hr' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
    have hl : (L : ℂ) ≠ 0 := by exact_mod_cast hL.ne'
    have hc : (C : ℂ) ≠ 0 := by exact_mod_cast hC.ne'
    rw [real_vse hR h, Yr_raz hR, (Yr_jal hR hL hC p).2 e, s]; push_cast; field_simp; simp [mul_assoc]
  · rw [eq_div_iff q.ne', ← n]
    conv_rhs => rw [h.veja, ← add_mul, norm_mul]
    ring
  · rw [h.kond]; simp [abs_of_pos p, abs_of_pos hC]; ring
/-- pomozno -/
theorem nihaj_uC {L C Ip : ℝ} {i uC : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : Nihaj L C Ip i uC) (t : ℝ) :
    uC t = -√(L / C) * Ip * cos (w0 L C * t) := by
  obtain ⟨A, B, hu⟩ := h.ustaljeno
  have p := (w0_poz hL hC).1
  have e : ∀ t, i t / C = A * (cos (w0 L C * t) * w0 L C) + B * (-sin (w0 L C * t) * w0 L C) := fun t => by
    have a : HasDerivAt (fun t => w0 L C * t) (w0 L C) t := by simpa using (hasDerivAt_id t).const_mul (w0 L C)
    have d := (a.sin.const_mul A).add (a.cos.const_mul B)
    have k := h.kond t
    rw [show uC = fun t => A * sin (w0 L C * t) + B * cos (w0 L C * t) from funext hu] at k
    exact k.unique d
  have a0 : A = 0 := by
    have := e 0
    rw [h.tok] at this; simp at this
    exact this.resolve_right p.ne'
  have b0 : Ip / C = -(B * w0 L C) := by
    have := e (π / 2 / w0 L C)
    rw [h.tok, show w0 L C * (π / 2 / w0 L C) = π / 2 by field_simp, sin_pi_div_two, cos_pi_div_two, a0, mul_one] at this
    rw [this]; ring
  have b1 : B = -√(L / C) * Ip := by
    have : √(L / C) = 1 / (w0 L C * C) := (X0 hL hC).2.symm
    rw [this]; field_simp at b0 ⊢; linarith
  rw [hu, a0, b1]; ring
/-- pomozno -/
theorem nihaj_je {L C : ℝ} (hL : 0 < L) (hC : 0 < C) (Ip : ℝ) : Nihaj L C Ip (fun t => Ip * sin (w0 L C * t)) (fun t => -√(L / C) * Ip * cos (w0 L C * t)) := by
  refine ⟨fun _ => rfl, fun t => ?_, 0, -√(L / C) * Ip, fun t => by ring⟩
  have a : HasDerivAt (fun t => w0 L C * t) (w0 L C) t := by simpa using (hasDerivAt_id t).const_mul (w0 L C)
  refine (a.cos.const_mul (-√(L / C) * Ip)).congr_deriv ?_
  have p := (w0_poz hL hC).1
  rw [← (X0 hL hC).2]; field_simp
/-- pomozno -/
theorem nihaj_W {L C Ip : ℝ} {i uC : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : Nihaj L C Ip i uC) (t : ℝ) :
    1 / 2 * L * i t ^ 2 + 1 / 2 * C * uC t ^ 2 = 1 / 2 * L * Ip ^ 2 := by
  have q : √(L / C) ^ 2 * C = L := by rw [Real.sq_sqrt (by positivity)]; field_simp
  rw [nihaj_uC hL hC h, h.tok]
  linear_combination (1 / 2 * Ip ^ 2 * cos (w0 L C * t) ^ 2) * q + (1 / 2 * L * Ip ^ 2) * Real.sin_sq_add_cos_sq (w0 L C * t)
/-- Izgube na uporu v eni periodi.
pomozno -/
theorem izgube (R Ip : ℝ) {w : ℝ} (hw : 0 < w) : ∫ t in (0 : ℝ)..2 * π / w, R * (Ip * sin (w * t)) ^ 2 = π * R * Ip ^ 2 / w := by
  have : ∀ t, R * (Ip * sin (w * t)) ^ 2 = R * Ip ^ 2 * (fun x => sin x ^ 2) (w * t) := fun t => by ring
  simp only [this]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_mul_left (fun x => sin x ^ 2) hw.ne', integral_sin_sq,
    show w * (2 * π / w) = 2 * π by field_simp]
  simp; field_simp
/-- pomozno -/
theorem mejni_red {R L x : ℝ} (hR : 0 < R) (hL : 0 < L) : -(R / (2 * L)) + x < R / (2 * L) + x := by
  have : 0 < R / (2 * L) := by positivity
  linarith
/-! ## Zaporedni krog -/
/-- Uvodna meritev: krog R = 10, L = 10 mH, C = 1 µF, U = 5 V pri f = 1592 Hz.
trditev: UNI-UMFE-ET2/resonanca#meritev
besedilo: »Izmerimo pri $f = 1592\,\mathrm{Hz}$: na kondenzatorju je $50\,\mathrm{V}$ amplitude, na tuljavi prav tako $50\,\mathrm{V}$, na uporniku $5\,\mathrm{V}$.« -/
theorem meritev {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 5) (h : Zaporedni 10 0.01 (10 ^ (-6 : ℤ)) (2 * π * 1592) U Ik UR UL UC) :
    |‖UC‖ - 50| < 0.5 ∧ |‖UL‖ - 50| < 0.5 ∧ |‖UR‖ - 5| < 0.5 := by
  have hp := mpi
  have w : 10002.8 ≤ 2 * π * 1592 ∧ 2 * π * 1592 ≤ 10002.9 := by constructor <;> linarith [hp.1, hp.2]
  have k := zap_vse (by norm_num) (by norm_num) (by norm_num) (by linarith [w.1]) h
  have xl := mmn (by norm_num) (by norm_num) w (mto (0.01 : ℝ))
  have xc := mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) w (mto ((10 : ℝ) ^ (-6 : ℤ))))
  have x := mmi xl xc
  have z : 10 ≤ ‖Zz 10 0.01 (10 ^ (-6 : ℤ)) (2 * π * 1592)‖ ∧ ‖Zz 10 0.01 (10 ^ (-6 : ℤ)) (2 * π * 1592)‖ ≤ 10.01 := by
    rw [Zz_norm]
    generalize 2 * π * 1592 * 0.01 - 1 / (2 * π * 1592 * 10 ^ (-6 : ℤ)) = X at x
    norm_num at x
    have x2 : X ^ 2 ≤ 0.1 := by nlinarith [x.1, x.2]
    exact ⟨Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg X]), Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num; linarith⟩⟩
  have i : 0.499 ≤ ‖Ik‖ ∧ ‖Ik‖ ≤ 0.5 := by
    rw [k.2.1, tok, hU]
    have := mdl (by norm_num) (by norm_num) (mto (5 : ℝ)) z
    constructor
    · exact le_trans (by norm_num) this.1
    · exact this.2.trans (by norm_num)
  rw [k.2.2.1, k.2.2.2.1, k.2.2.2.2]
  exact ⟨bl (mmn (by norm_num) (by norm_num) xc i) (by norm_num) (by norm_num), bl (mmn (by norm_num) (by norm_num) xl i) (by norm_num) (by norm_num),
    bl (mmn (by norm_num) (by norm_num) (mto (10 : ℝ)) i) (by norm_num) (by norm_num)⟩
example := meritev (U := 5) (by simp) (zap_je (by norm_num) (by positivity) _ (by norm_num))
/-- Kazalca napetosti: U_L je pravokoten na tok (+90°), U_C (−90°), kazalca sta nasprotna: vsota je razlika velikosti v isti smeri jI.
trditev: UNI-UMFE-ET2/resonanca#kazalca
besedilo: »Napetost tuljave prehiteva tok za $90^\circ$, napetost kondenzatorja zaostaja za $90^\circ$. Kazalca sta nasprotna« -/
theorem kazalca {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hI : Ik ≠ 0) (h : Zaporedni R L C ω U Ik UR UL UC) :
    Complex.arg (UL / Ik) = π / 2 ∧ Complex.arg (UC / Ik) = -(π / 2) ∧ UL = -((ω ^ 2 * (L * C) : ℝ) : ℂ) * UC := by
  obtain ⟨hc, hw⟩ : (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hC.ne' hω.ne'
  have uc : UC = ((1 / (ω * C) : ℝ) : ℂ) * -Complex.I * Ik := by
    push_cast; rw [h.kond]; field_simp; linear_combination UC * Complex.I_sq
  have a : UL / Ik = ((ω * L : ℝ) : ℂ) * Complex.I := by rw [h.tuljava]; push_cast; field_simp
  have b : UC / Ik = ((1 / (ω * C) : ℝ) : ℂ) * -Complex.I := by rw [uc]; field_simp
  refine ⟨?_, ?_, ?_⟩
  · rw [a, Complex.arg_real_mul _ (by positivity), Complex.arg_I]
  · rw [b, Complex.arg_real_mul _ (by positivity), Complex.arg_neg_I]
  · rw [h.tuljava, h.kond]; push_cast; linear_combination (ω ^ 2 * L * C * UC) * Complex.I_sq
example := kazalca (L := 1) (C := 1) (ω := 1) one_pos one_pos one_pos (div_ne_zero one_ne_zero (norm_pos_iff.1 (one_pos.trans_le (Zz_poz one_pos 1 1 1))))
  (zap_je one_pos one_pos 1 one_pos)
/-- Impedanca zaporedne vezave iz zančnega zakona in zakonov elementov.
trditev: UNI-UMFE-ET2/resonanca#impedanca
besedilo: »$$Z = R + \mathrm{j}\left(\omega L - \frac{1}{\omega C}\right).$$« -/
theorem impedanca {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (h : Zaporedni R L C ω U Ik UR UL UC) :
    U = (R + Complex.I * ((ω * L - 1 / (ω * C) : ℝ) : ℂ)) * Ik := (zap_vse hR hL hC hω h).1
example := impedanca one_pos one_pos one_pos two_pos (zap_je (L := 1) one_pos two_pos 1 one_pos)
/-- Jalovi del impedance je nič natanko tedaj, ko je ωL = 1/(ωC).
trditev: UNI-UMFE-ET2/resonanca#resonanca-pogoj
besedilo: »jalovi del impedance nič, $\omega_0 L = 1/(\omega_0 C)$:« -/
theorem resonanca_pogoj (R L C ω : ℝ) : (Zz R L C ω).im = 0 ↔ ω * L = 1 / (ω * C) := by
  rw [← sub_eq_zero (a := ω * L)]; simp [Zz]
/-- Pri ω > 0 je jalovi del impedance nič natanko pri ω = 1/√(LC).
trditev: UNI-UMFE-ET2/resonanca#omega0
besedilo: »$$\omega_0 = \frac{1}{\sqrt{LC}}.$$« -/
theorem omega0 (R : ℝ) {L C ω : ℝ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) : (Zz R L C ω).im = 0 ↔ ω = 1 / √(L * C) := by
  rw [resonanca_pogoj, ← sub_eq_zero]; exact jal_nic hL hC hω
example := omega0 1 (L := 1) (C := 4) one_pos (by norm_num) (ω := 1 / 2) (by norm_num)
/-- Resonanca zaporednega kroga: Z = R, pri vsaki drugi frekvenci je |Z| večja in tok manjši; U = R·I z R > 0 (ista faza); reaktanci sta √(L/C).
trditev: UNI-UMFE-ET2/resonanca#pri-resonanci
besedilo: »Pri resonanci je $Z = R$: impedanca je najmanjša in čisto delovna, tok je največji, $I_0 = U/R$, in v fazi z napetostjo. Reaktanci tuljave in kondenzatorja sta enaki, $X_0 = \omega_0 L = \sqrt{L/C}$ (**karakteristična upornost**).« -/
theorem pri_resonanci {R L C : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) :
    Zz R L C (w0 L C) = R ∧ (∀ ω, 0 < ω → ω ≠ w0 L C → R < ‖Zz R L C ω‖ ∧ tok ‖U‖ R L C ω < ‖Ik‖) ∧ ‖Ik‖ = ‖U‖ / R ∧
      Complex.arg U = Complex.arg Ik ∧ w0 L C * L = 1 / (w0 L C * C) ∧ w0 L C * L = √(L / C) := by
  have k := zap_w0 hR hL hC h
  have x := X0 hL hC
  refine ⟨Zz_w0 hL hC, fun ω hω hn => ?_, k.2.1, ?_, x.1.trans x.2.symm, x.1⟩
  · have j : ω * L - 1 / (ω * C) ≠ 0 := fun e => hn ((jal_nic hL hC hω).1 e)
    have z : R < ‖Zz R L C ω‖ := by
      rw [Zz_norm]; exact Real.lt_sqrt_of_sq_lt (by have := sq_pos_of_ne_zero j; linarith)
    exact ⟨z, by rw [k.2.1, tok]; exact div_lt_div_of_pos_left (norm_pos_iff.2 hU) hR z⟩
  · rw [k.1, Complex.arg_real_mul _ hR]
example := pri_resonanci (L := 1) (C := 1) (U := 1) one_pos one_pos one_pos one_ne_zero (zap_je one_pos (w0_poz one_pos one_pos).1 _ one_pos)
/-- Kvaliteta iz energije: shranjena energija je ob vsakem času ista, izgube so integral R·i² čez periodo; Q = (1/R)√(L/C).
trditev: UNI-UMFE-ET2/resonanca#kvaliteta-energija
besedilo: »$$Q = 2\pi\,\frac{W}{W_{izg}},$$« -/
theorem kvaliteta_energija {R L C Ip Q W Wi : ℝ} {i uC : ℝ → ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hI : Ip ≠ 0) (h : Nihaj L C Ip i uC) (t : ℝ)
    (hW : W = 1 / 2 * L * i t ^ 2 + 1 / 2 * C * uC t ^ 2) (hWi : Wi = ∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2) (hQ : Q = 2 * π * (W / Wi)) :
    Q = 1 / R * √(L / C) := by
  have p := (w0_poz hL hC).1
  simp only [h.tok] at hWi
  rw [izgube R Ip p] at hWi
  rw [nihaj_W hL hC h] at hW
  rw [hQ, hW, hWi, ← (X0 hL hC).1]
  have := Real.pi_pos
  field_simp
example := kvaliteta_energija (R := 1) one_pos one_pos one_pos one_ne_zero (nihaj_je (L := 1) (C := 1) one_pos one_pos 1) 0 rfl rfl rfl
/-- Izpeljava: energija je stalna in enaka ½LIp²; ko je |i| = Ip, je na kondenzatorju ni; povprečna moč ½RIp², izgube v periodi πRIp²/ω₀.
trditev: UNI-UMFE-ET2/resonanca#izpeljava-energije
besedilo: »*Izpeljava za zaporedni krog.* Pri resonanci je tok $i = I_p\sin\omega_0 t$. Energija prehaja med tuljavo in kondenzatorjem, vsota pa je stalna: ko je tok največji, je vsa v tuljavi, $W = \tfrac{1}{2}LI_p^2$. Povprečna moč na uporu je $\tfrac{1}{2}RI_p^2$, v periodi $T = 2\pi/\omega_0$ se porabi $W_{izg} = \pi RI_p^2/\omega_0$. Torej« -/
theorem izpeljava_energije {L C Ip : ℝ} {i uC : ℝ → ℝ} (R : ℝ) (hL : 0 < L) (hC : 0 < C) (h : Nihaj L C Ip i uC) :
    (∀ t, 1 / 2 * L * i t ^ 2 + 1 / 2 * C * uC t ^ 2 = 1 / 2 * L * Ip ^ 2) ∧ (∀ t, |i t| = |Ip| → uC t = 0) ∧
      1 / (2 * π / w0 L C) * (∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2) = 1 / 2 * R * Ip ^ 2 ∧
      ∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2 = π * R * Ip ^ 2 / w0 L C := by
  have p := (w0_poz hL hC).1
  have w : ∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2 = π * R * Ip ^ 2 / w0 L C := by simp only [h.tok]; exact izgube R Ip p
  refine ⟨nihaj_W hL hC h, fun t e => ?_, ?_, w⟩
  · have k := nihaj_W hL hC h t
    rw [(sq_eq_sq_iff_abs_eq_abs _ _).2 e] at k
    have : C * uC t ^ 2 = 0 := by linarith
    simpa [hC.ne'] using this
  · rw [w]; have := Real.pi_pos; field_simp
example := izpeljava_energije 1 one_pos one_pos (nihaj_je (L := 1) (C := 1) one_pos one_pos 1)
example := (izpeljava_energije 1 one_pos one_pos (nihaj_je (L := 1) (C := 1) one_pos one_pos 1)).2.1 (π / 2 / w0 1 1) (by simp [w0])
/-- Trije zapisi kvalitete zaporednega kroga.
trditev: UNI-UMFE-ET2/resonanca#kvaliteta
besedilo: »$$Q = \frac{\omega_0 L}{R} = \frac{1}{\omega_0 CR} = \frac{1}{R}\sqrt{\frac{L}{C}}.$$« -/
theorem kvaliteta {R L C : ℝ} (hL : 0 < L) (hC : 0 < C) : w0 L C * L / R = 1 / (w0 L C * C * R) ∧ 1 / (w0 L C * C * R) = 1 / R * √(L / C) := by
  have x := X0 hL hC
  have b : 1 / (w0 L C * C * R) = 1 / R * √(L / C) := by rw [← x.2, one_div_mul_one_div, mul_comm R]
  exact ⟨by rw [b, x.1]; ring, b⟩
example := kvaliteta (R := 1) (L := 1) (C := 1) one_pos one_pos
/-- Napetosti pri resonanci; za uvodni krog je Q = 10, zato 50 V pri viru 5 V.
trditev: UNI-UMFE-ET2/resonanca#napetosti-qu
besedilo: »Napetosti na reaktivnih elementih pri resonanci sta $U_L = U_C = X_0 I_0 = (X_0/R)\,U = QU$. To je odgovor na uvodno uganko: $Q = 10$ in $10 \cdot 5\,\mathrm{V} = 50\,\mathrm{V}$.« -/
theorem napetosti_qu {R L C : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) :
    ‖UL‖ = ‖UC‖ ∧ ‖UC‖ = w0 L C * L * ‖Ik‖ ∧ ‖UC‖ = w0 L C * L / R * ‖U‖ ∧
      (R = 10 → L = 0.01 → C = 10 ^ (-6 : ℤ) → ‖U‖ = 5 → w0 L C * L / R = 10 ∧ ‖UC‖ = 50) := by
  have k := zap_w0 hR hL hC h
  have x := X0 hL hC
  have q : ‖UC‖ = w0 L C * L / R * ‖U‖ := by rw [k.2.2.2.1, k.2.1, x.1]; ring
  refine ⟨k.2.2.1.trans k.2.2.2.1.symm, by rw [x.1]; exact k.2.2.2.1, q, fun r l c u => ?_⟩
  have w : w0 L C = 10000 := ((w0_iff hL hC (by norm_num)).2 (by rw [l, c]; norm_num)).symm
  have : w0 L C * L / R = 10 := by rw [w, l, r]; norm_num
  exact ⟨this, by rw [q, this, u]; norm_num⟩
example := napetosti_qu one_pos one_pos one_pos (zap_je (R := 1) (L := 1) (C := 1) one_pos (w0_poz one_pos one_pos).1 1 one_pos)
example := (napetosti_qu (by norm_num) (by norm_num) (by norm_num) (zap_je (R := 10) (L := 0.01) (C := 10 ^ (-6 : ℤ)) (by norm_num) (w0_poz (by norm_num)
  (by norm_num)).1 5 (by norm_num))).2.2.2 rfl rfl rfl (by simp)
/-- Podvojena upornost: ω₀ je v definiciji odvisna le od L in C, reaktanci se pri njej izničita pri obeh R; tok in U_C se razpolovita, razlika mejnih frekvenc
R/L se podvoji.
trditev: UNI-UMFE-ET2/resonanca#podvojen-r
besedilo: »Resonančna frekvenca ostane enaka, ker je odvisna le od $L$ in $C$. Tok pri resonanci se razpolovi, zato se razpolovi tudi $U_C = QU$. Pasovna širina $R/L$ se podvoji« -/
theorem podvojen_r {R L C : ℝ} {U Ik UR UL UC Ik' UR' UL' UC' : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0)
    (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) (h' : Zaporedni (2 * R) L C (w0 L C) U Ik' UR' UL' UC') :
    (∀ ω, 0 < ω → (((Zz R L C ω).im = 0 ↔ ω = w0 L C) ∧ ((Zz (2 * R) L C ω).im = 0 ↔ ω = w0 L C))) ∧ ‖Ik'‖ = ‖Ik‖ / 2 ∧ ‖UC'‖ = ‖UC‖ / 2 ∧
      ∀ a b c d, a < b → c < d → Mejna ‖U‖ R L C a → Mejna ‖U‖ R L C b → Mejna ‖U‖ (2 * R) L C c → Mejna ‖U‖ (2 * R) L C d →
        b - a = R / L ∧ d - c = 2 * (b - a) := by
  have k := zap_w0 hR hL hC h
  have k' := zap_w0 (by linarith) hL hC h'
  have i : ‖Ik'‖ = ‖Ik‖ / 2 := by rw [k'.2.1, k.2.1]; field_simp
  have raz : ∀ {R : ℝ}, 0 < R → ∀ a b, a < b → Mejna ‖U‖ R L C a → Mejna ‖U‖ R L C b → b - a = R / L := fun {R} hR a b hab ha hb => by
    have e : R / L = 2 * (R / (2 * L)) := by field_simp
    have := s_vec hR hL hC
    have q : 0 < R / (2 * L) := by positivity
    rcases (mejna_iff (norm_pos_iff.2 hU) hR hL hC a).1 ha with a' | a' <;> rcases (mejna_iff (norm_pos_iff.2 hU) hR hL hC b).1 hb with b' | b' <;> linarith
  refine ⟨fun ω hω => ⟨omega0 R hL hC hω, omega0 (2 * R) hL hC hω⟩, i, by rw [k'.2.2.2.1, k.2.2.2.1, i]; ring, fun a b c d ab cd ha hb hc hd => ?_⟩
  have e := raz hR a b ab ha hb
  exact ⟨e, by rw [e, raz (by linarith) c d cd hc hd]; ring⟩
example := (podvojen_r (L := 1) (C := 1) (U := 1) one_pos one_pos one_pos one_ne_zero (zap_je one_pos (w0_poz one_pos one_pos).1 _ one_pos)
  (zap_je one_pos (w0_poz one_pos one_pos).1 _ (by norm_num))).1 1 one_pos
example := (podvojen_r (L := 1) (C := 1) (U := 1) one_pos one_pos one_pos one_ne_zero (zap_je one_pos (w0_poz one_pos one_pos).1 _ one_pos)
  (zap_je one_pos (w0_poz one_pos one_pos).1 _ (by norm_num))).2.2.2 _ _ _ _ (mejni_red one_pos one_pos) (mejni_red (by norm_num) one_pos)
  ((mejna_iff (by simp) one_pos one_pos one_pos _).2 (Or.inl rfl)) ((mejna_iff (by simp) one_pos one_pos one_pos _).2 (Or.inr rfl))
  ((mejna_iff (by simp) (by norm_num) one_pos one_pos _).2 (Or.inl rfl)) ((mejna_iff (by simp) (by norm_num) one_pos one_pos _).2 (Or.inr rfl))
/-! ## Krivulja in pasovna širina -/
/-- pomozno -/
theorem razmerje_pom {U R L C ω : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) :
    tok U R L C ω / (U / R) = 1 / √(1 + (w0 L C * L / R) ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) := by
  have p := w0_poz hL hC
  have x := X0 hL hC
  have h0 := p.1
  have e : ω * L - 1 / (ω * C) = w0 L C * L * (ω / w0 L C - w0 L C / ω) := by
    have : 1 / (ω * C) = w0 L C * L * (w0 L C / ω) := by field_simp; linarith [p.2.1]
    rw [this]; field_simp
  have z : ‖Zz R L C ω‖ = R * √(1 + (w0 L C * L / R) ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) := by
    rw [Zz_norm, e, show R * √(1 + (w0 L C * L / R) ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) = √(R ^ 2) * √(1 + (w0 L C * L / R) ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) by
      rw [Real.sqrt_sq hR.le], ← Real.sqrt_mul (by positivity)]
    congr 1; field_simp
  rw [tok, z]; field_simp
/-- Razmerje toka pri ω in toka pri resonanci I₀ = U/R, Q = ω₀L/R.
trditev: UNI-UMFE-ET2/resonanca#razmerje
besedilo: »$$\frac{I}{I_0} = \frac{1}{\sqrt{1 + Q^2\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)^2}}.$$« -/
theorem razmerje {U R L C ω I₀ Q : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hI : I₀ = tok U R L C (w0 L C)) (hQ : Q = w0 L C * L / R) :
    tok U R L C ω / I₀ = 1 / √(1 + Q ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) := by
  have : I₀ = U / R := by rw [hI, tok, Zz_w0 hL hC, Complex.norm_real, Real.norm_of_nonneg hR.le]
  rw [this, hQ]; exact razmerje_pom hU hR hL hC hω
example := razmerje one_pos one_pos one_pos one_pos two_pos rfl rfl
/-- Polovica moči na uporu pomeni tok I₀/√2 (amplitudi, I₀ > 0).
trditev: UNI-UMFE-ET2/resonanca#polovica-moci
besedilo: »moč na uporu pade na polovico največje, tok pa na $I_0/\sqrt{2}$« -/
theorem polovica_moci {R Ia I₀ : ℝ} (hR : 0 < R) (hI : 0 ≤ Ia) (h0 : 0 < I₀) : 1 / 2 * R * Ia ^ 2 = 1 / 2 * (1 / 2 * R * I₀ ^ 2) ↔ Ia = I₀ / √2 := by
  have e : (I₀ / √2) ^ 2 = I₀ ^ 2 / 2 := by rw [div_pow, Real.sq_sqrt (by norm_num)]
  rw [← pow_left_inj₀ hI (by positivity) two_ne_zero, e]
  constructor <;> intro h
  · field_simp at h ⊢; linarith
  · rw [h]; ring
example := polovica_moci (R := 1) (Ia := 1) (I₀ := 2) one_pos zero_le_one two_pos
/-- pomozno -/
theorem pas {U R L C a b : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hab : a < b) (ha : Mejna U R L C a) (hb : Mejna U R L C b) :
    b - a = R / L ∧ a * b = w0 L C ^ 2 ∧ a < w0 L C ∧ w0 L C < b := by
  have s := s_vec hR hL hC
  have q : 0 < R / (2 * L) := by positivity
  have e : R / L = 2 * (R / (2 * L)) := by field_simp
  have p := (w0_poz hL hC).1
  have h1 : a = -(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) := by
    rcases (mejna_iff hU hR hL hC a).1 ha with a' | a' <;> rcases (mejna_iff hU hR hL hC b).1 hb with b' | b' <;> linarith
  have h2 : b = R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) := by
    rcases (mejna_iff hU hR hL hC a).1 ha with a' | a' <;> rcases (mejna_iff hU hR hL hC b).1 hb with b' | b' <;> linarith
  have m : a * b = w0 L C ^ 2 := by rw [h1, h2]; linear_combination s.2
  refine ⟨by rw [h1, h2, e]; ring, m, ?_, ?_⟩
  · nlinarith [ha.1, hb.1]
  · nlinarith [ha.1, hb.1]
/-- pomozno -/
theorem mejni_je {U R L C : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) : ∃ a b, a < b ∧ Mejna U R L C a ∧ Mejna U R L C b :=
  ⟨_, _, mejni_red hR hL, (mejna_iff hU hR hL hC _).2 (Or.inl rfl), (mejna_iff hU hR hL hC _).2 (Or.inr rfl)⟩
/-- Izrek o pasovni širini: mejni frekvenci obstajata, sta natanko dve, ω₁ < ω₀ < ω₂, razlika je R/L = ω₀/Q, produkt ω₀².
trditev: UNI-UMFE-ET2/resonanca#pasovna-sirina
besedilo: »$$B = \frac{R}{L} = \frac{\omega_0}{Q}, \qquad \omega_1\omega_2 = \omega_0^2.$$« -/
theorem pasovna_sirina {U R L C Q : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hQ : Q = w0 L C * L / R) :
    ∃ ω₁ ω₂, (∀ ω, Mejna U R L C ω ↔ ω = ω₁ ∨ ω = ω₂) ∧ ω₁ < w0 L C ∧ w0 L C < ω₂ ∧ ω₂ - ω₁ = R / L ∧ R / L = w0 L C / Q ∧ ω₁ * ω₂ = w0 L C ^ 2 := by
  have p := pas hU hR hL hC (mejni_red hR hL) ((mejna_iff hU hR hL hC _).2 (Or.inl rfl)) ((mejna_iff hU hR hL hC _).2 (Or.inr rfl))
  have w := (w0_poz hL hC).1
  exact ⟨_, _, mejna_iff hU hR hL hC, p.2.2.1, p.2.2.2, p.1, by rw [hQ]; field_simp, p.2.1⟩
example := pasovna_sirina one_pos one_pos one_pos one_pos rfl
/-- Dokaz izreka po korakih: tok I₀/√2 ⇔ |Z| = √2·R ⇔ jalovi del ±R ⇔ kvadratni enačbi; pozitivni rešitvi s korenom s; razlika in produkt.
trditev: UNI-UMFE-ET2/resonanca#dokaz-pasu
besedilo: »*Dokaz.* Tok pade na $I_0/\sqrt{2}$, ko je $|Z| = \sqrt{2}R$, torej ko je jalovi del enak $\pm R$: $\omega L - 1/(\omega C) = \pm R$. Pomnožimo z $\omega/L$: $\omega^2 \mp (R/L)\omega - \omega_0^2 = 0$. Pozitivni rešitvi sta $\omega_{1,2} = \mp\frac{R}{2L} + \sqrt{\frac{R^2}{4L^2} + \omega_0^2}$. Njuna razlika je $R/L$, produkt pa $\omega_0^2$ (vstavimo in uporabimo $(s - a)(s + a) = s^2 - a^2$).« -/
theorem dokaz_pasu {U R L C ω : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) :
    (tok U R L C ω = U / R / √2 ↔ ‖Zz R L C ω‖ = √2 * R) ∧ (tok U R L C ω = U / R / √2 ↔ ω * L - 1 / (ω * C) = R ∨ ω * L - 1 / (ω * C) = -R) ∧
      (ω * L - 1 / (ω * C) = R ↔ ω ^ 2 - R / L * ω - w0 L C ^ 2 = 0) ∧ (ω * L - 1 / (ω * C) = -R ↔ ω ^ 2 + R / L * ω - w0 L C ^ 2 = 0) ∧
      (ω ^ 2 + R / L * ω - w0 L C ^ 2 = 0 ↔ ω = -(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) ∧
      (ω ^ 2 - R / L * ω - w0 L C ^ 2 = 0 ↔ ω = R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) ∧
      R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) - (-(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) = R / L ∧
      (√(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) - R / (2 * L)) * (√(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) + R / (2 * L)) = w0 L C ^ 2 := by
  have s := s_vec hR hL hC
  have a : 0 < R / (2 * L) := by positivity
  have e : 2 * (R / (2 * L)) = R / L := by field_simp
  have z := hR.trans_le (Zz_poz hR L C ω)
  have k1 := krat_w (R := R) hL hC hω 1
  have k2 := krat_w (R := R) hL hC hω (-1)
  rw [one_mul, one_mul] at k1
  rw [show (-1 : ℝ) * R = -R by ring, show ω ^ 2 - -1 * (R / L) * ω = ω ^ 2 + R / L * ω by ring] at k2
  have q1 := kvadr hω s.1
  have q2 := kvadr' hω a s.1
  rw [s.2, e] at q1 q2
  refine ⟨?_, by rw [tok_iff hU hR, sq_eq_sq_iff_eq_or_eq_neg], k1, k2, q2, q1, by linarith, by linear_combination s.2⟩
  rw [tok, div_div, d_inj hU.ne' z (by positivity), mul_comm]
example := dokaz_pasu one_pos one_pos one_pos one_pos two_pos
/-- Resonančna frekvenca je geometrijska sredina mejnih in je manjša od aritmetične.
trditev: UNI-UMFE-ET2/resonanca#geometrijska-sredina
besedilo: »Resonančna frekvenca je torej **geometrijska** sredina mejnih, ne aritmetična« -/
theorem geometrijska_sredina {U R L C a b : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hab : a < b) (ha : Mejna U R L C a) (hb : Mejna U R L C b) :
    w0 L C = √(a * b) ∧ w0 L C < (a + b) / 2 := by
  have p := pas hU hR hL hC hab ha hb
  have w := (w0_poz hL hC).1
  refine ⟨by rw [p.2.1, Real.sqrt_sq w.le], ?_⟩
  nlinarith [sq_pos_of_pos (sub_pos.2 hab), ha.1, hb.1]
example : ∃ a b, w0 1 1 = √(a * b) ∧ w0 1 1 < (a + b) / 2 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 1) one_pos one_pos one_pos one_pos
  exact ⟨a, b, geometrijska_sredina one_pos one_pos one_pos one_pos h1 h2 h3⟩
/-! ## Vzporedni nihajni krog -/
/-- Admitanca vzporedne vezave iz vozliščnega zakona in zakonov elementov.
trditev: UNI-UMFE-ET2/resonanca#admitanca
besedilo: »$$Y = \frac{1}{R} + \mathrm{j}\left(\omega C - \frac{1}{\omega L}\right).$$« -/
theorem admitanca {R L C ω : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hω : 0 < ω) (h : Vzporedni R L C ω U Ik IR IL IC) :
    Ik = (((1 / R : ℝ) : ℂ) + Complex.I * ((ω * C - 1 / (ω * L) : ℝ) : ℂ)) * U := vzp_vse hR hL hω h
example := admitanca (C := 1) one_pos one_pos one_pos (vzp_je (R := 1) (L := 1) one_pos one_pos one_pos 1)
/-- pomozno -/
theorem vzp_min {R L C ω : ℝ} (_hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hn : ω ≠ w0 L C) : 1 / R < ‖Yv R L C ω‖ := by
  have e : w0 C L = w0 L C := by unfold w0; rw [mul_comm]
  have j : ω * C - 1 / (ω * L) ≠ 0 := fun h => hn (e ▸ (jal_nic hC hL hω).1 h)
  rw [Yv, norm_ab]; exact Real.lt_sqrt_of_sq_lt (by have := sq_pos_of_ne_zero j; linarith)
/-- Vzporedni krog je dual zaporednega (R ↔ 1/R, L ↔ C); zato je pas izpeljan iz istega izreka.
pomozno -/
theorem dual (R L C ω : ℝ) : Yv R L C ω = Zz (1 / R) C L ω := by unfold Yv Zz; rfl
/-- Resonanca vzporednega kroga: jalovi del admitance je nič pri ω₀, drugje je |Y| večja (|Z| manjša, tok vira večji); Z = R; kvaliteta; frekvenci, pri katerih
je napetost pri danem toku I₀/√2-kratna (|Y| = √2/R), sta 1/(RC) narazen; tokova vej sta Q-krat večja od toka vira.
trditev: UNI-UMFE-ET2/resonanca#vzporedna-resonanca
besedilo: »Resonanca je spet pri $\omega_0 = 1/\sqrt{LC}$, a tu je pri resonanci **admitanca** najmanjša, **impedanca** največja ($Z = R$) in tok iz vira najmanjši. Kvaliteta je $Q = R/(\omega_0 L) = \omega_0 RC$, pasovna širina $B = 1/(RC)$. Tokova skozi tuljavo in kondenzator sta pri resonanci $Q$-krat večja od toka vira« -/
theorem vzporedna_resonanca {R L C : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (h : Vzporedni R L C (w0 L C) U Ik IR IL IC) :
    (∀ ω, 0 < ω → ((Yv R L C ω).im = 0 ↔ ω = 1 / √(L * C))) ∧
      (∀ ω, 0 < ω → ω ≠ w0 L C → ‖Yv R L C (w0 L C)‖ < ‖Yv R L C ω‖ ∧ 1 / ‖Yv R L C ω‖ < 1 / ‖Yv R L C (w0 L C)‖) ∧ U = R * Ik ∧
      R / (w0 L C * L) = w0 L C * R * C ∧ (∃ a b, a < b ∧ (∀ ω, 0 < ω → (1 / ‖Yv R L C ω‖ = R / √2 ↔ ω = a ∨ ω = b)) ∧ b - a = 1 / (R * C)) ∧
      ‖IL‖ = R / (w0 L C * L) * ‖Ik‖ ∧ ‖IC‖ = R / (w0 L C * L) * ‖Ik‖ := by
  have k := vzp_w0 hR hL hC h
  have e : w0 C L = w0 L C := by unfold w0; rw [mul_comm]
  have n0 : ‖Yv R L C (w0 L C)‖ = 1 / R := by rw [Yv_w0 hL hC, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  refine ⟨fun ω hω => ?_, fun ω hω hn => ?_, k.1, k.2.2.2, ?_, k.2.1, k.2.2.1⟩
  · rw [dual, omega0 (1 / R) hC hL hω, mul_comm C L]
  · have m := vzp_min hR hL hC hω hn
    rw [n0]
    exact ⟨m, one_div_lt_one_div_of_lt (by positivity) m⟩
  · have r : 0 < 1 / R := by positivity
    refine ⟨_, _, mejni_red (x := √((1 / R) ^ 2 / (4 * C ^ 2) + w0 C L ^ 2)) r hC, fun ω hω => ?_, ?_⟩
    · rw [← mejna_iff one_pos r hC hL, Mejna, tok, ← dual]
      simp only [hω, true_and, one_div_one_div]
    · have : 0 < R / (2 * C) := by positivity
      field_simp; ring
example := vzporedna_resonanca one_pos one_pos one_pos (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)
example := (vzporedna_resonanca one_pos one_pos one_pos (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)).1 1 one_pos
example := (vzporedna_resonanca one_pos one_pos one_pos (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)).2.1 2 two_pos
  (by simp [w0])
/-- Realni vzporedni krog: jalovi del admitance je nič natanko pri ω₀ = √(1/(LC) − R²/L²); tam je U = L/(RC)·I.
trditev: UNI-UMFE-ET2/resonanca#realni-resonanca
besedilo: »$$\omega_0 = \sqrt{\frac{1}{LC} - \frac{R^2}{L^2}}, \qquad Z_0 = \frac{L}{RC}.$$« -/
theorem realni_resonanca {R L C : ℝ} {U Ik IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hr : R < √(L / C)) (h : Realni R L C (wr R L C) U Ik IL IC) :
    (∀ ω, 0 < ω → ((Yr R L C ω).im = 0 ↔ ω = √(1 / (L * C) - R ^ 2 / L ^ 2))) ∧ 0 < √(1 / (L * C) - R ^ 2 / L ^ 2) ∧ U = ((L / (R * C) : ℝ) : ℂ) * Ik := by
  refine ⟨fun ω hω => ?_, (wr_poz hR hL hC).2 hr, (real_wr hR hL hC hr h).1⟩
  have : (Yr R L C ω).im = ω * C - ω * L / (R ^ 2 + ω ^ 2 * L ^ 2) := by rw [Yr_raz hR, im_ab]
  rw [this, Yr_jal hR hL hC hω, wr_iff hL hC hω, wr]
/-- pomozno -/
theorem r_ena : (1 : ℝ) < √(4 / 1) := Real.lt_sqrt_of_sq_lt (by norm_num)
example := realni_resonanca one_pos (by norm_num) one_pos r_ena (real_je (R := 1) (L := 4) (C := 1) one_pos 1)
example := (realni_resonanca one_pos (by norm_num) one_pos r_ena (real_je (R := 1) (L := 4) (C := 1) one_pos 1)).1 1 one_pos
/-- Izpeljava: razstavljena admitanca, pogoj za ničlo jalovega dela, R² + ω₀²L² = L/C, delovni del RC/L; pozitivna resonanca obstaja natanko pri R < √(L/C).
trditev: UNI-UMFE-ET2/resonanca#izpeljava-realni
besedilo: »*Izpeljava.* $Y = \frac{R - \mathrm{j}\omega L}{R^2 + \omega^2L^2} + \mathrm{j}\omega C$. Jalovi del je nič, ko je $C(R^2 + \omega^2L^2) = L$, od koder sledi $\omega_0$. Tedaj je $R^2 + \omega_0^2L^2 = L/C$, delovni del admitance pa $R/(L/C) = RC/L$, torej $Z_0 = L/(RC)$. Resonanca obstaja le, če je $R < \sqrt{L/C}$.« -/
theorem izpeljava_realni {R L C : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) :
    (∀ ω : ℝ, Yr R L C ω = (R - Complex.I * ω * L) / (R ^ 2 + ω ^ 2 * L ^ 2) + Complex.I * ω * C) ∧
      (∀ ω, 0 < ω → ((Yr R L C ω).im = 0 ↔ C * (R ^ 2 + ω ^ 2 * L ^ 2) = L)) ∧
      (∀ ω, 0 < ω → (Yr R L C ω).im = 0 → R ^ 2 + ω ^ 2 * L ^ 2 = L / C ∧ (Yr R L C ω).re = R / (L / C) ∧ R / (L / C) = R * C / L ∧ 1 / Yr R L C ω = L / (R * C)) ∧
      ((∃ ω, 0 < ω ∧ (Yr R L C ω).im = 0) ↔ R < √(L / C)) := by
  have im : ∀ ω, (Yr R L C ω).im = ω * C - ω * L / (R ^ 2 + ω ^ 2 * L ^ 2) := fun ω => by rw [Yr_raz hR, im_ab]
  have re : ∀ ω, (Yr R L C ω).re = R / (R ^ 2 + ω ^ 2 * L ^ 2) := fun ω => by rw [Yr_raz hR, re_ab]
  refine ⟨fun ω => ?_, fun ω hω => by rw [im]; exact Yr_jal hR hL hC hω, fun ω hω h => ?_, ?_⟩
  · rw [Yr_raz hR]; push_cast; ring
  · have h' := h
    rw [im, Yr_jal hR hL hC hω] at h
    have s : R ^ 2 + ω ^ 2 * L ^ 2 = L / C := by rw [eq_div_iff hC.ne']; linarith
    refine ⟨s, by rw [re, s], by field_simp, ?_⟩
    have y : Yr R L C ω = ((R * C / L : ℝ) : ℂ) := by
      apply Complex.ext
      · rw [re, s, Complex.ofReal_re]; field_simp
      · rw [h', Complex.ofReal_im]
    rw [y]; push_cast; rw [one_div_div]
  · rw [← wr_poz hR hL hC]
    constructor
    · rintro ⟨ω, hω, h⟩
      rw [im, Yr_jal hR hL hC hω, wr_iff hL hC hω] at h
      rwa [← h]
    · intro h
      exact ⟨_, h, by rw [im, Yr_jal hR hL hC h, wr_iff hL hC h]⟩
example := izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos
example := (izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos).2.1 1 one_pos
example := (izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos).2.2.1 (wr 1 4 1) ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)
  (((izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos).2.1 _ ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2
    ((wr_iff (by norm_num) one_pos ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2 rfl))
/-! ## Primer 1 -/
/-- pomozno -/
theorem w1 : w0 0.010 (10 ^ (-6 : ℤ)) = 10000 := ((w0_iff (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)).symm
/-- Korak 1: resonančna frekvenca.
trditev: UNI-UMFE-ET2/resonanca#p1-frekvenca
besedilo: »$\omega_0 = 1/\sqrt{0{,}010 \cdot 10^{-6}}\,\mathrm{s^{-1}} = 10\,000\,\mathrm{s^{-1}}$, torej $f_0 = \omega_0/(2\pi) \approx 1592\,\mathrm{Hz}$.« -/
theorem p1_frekvenca : w0 0.010 (10 ^ (-6 : ℤ)) = 10000 ∧ |w0 0.010 (10 ^ (-6 : ℤ)) / (2 * π) - 1592| < 0.5 := by
  refine ⟨w1, ?_⟩
  rw [w1]
  exact bl (mdl (by norm_num) (by norm_num) (mto (10000 : ℝ)) (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi)) (by norm_num) (by norm_num)
/-- Korak 2: tok pri resonanci iz kroga s podatki naloge.
trditev: UNI-UMFE-ET2/resonanca#p1-tok
besedilo: »Pri resonanci je $Z = R$: $I_0 = 5{,}0/10\,\mathrm{A} = 0{,}50\,\mathrm{A}$.« -/
theorem p1_tok {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 5) (h : Zaporedni 10 0.010 (10 ^ (-6 : ℤ)) (w0 0.010 (10 ^ (-6 : ℤ))) U Ik UR UL UC) :
    Zz 10 0.010 (10 ^ (-6 : ℤ)) (w0 0.010 (10 ^ (-6 : ℤ))) = (10 : ℝ) ∧ ‖Ik‖ = 0.5 := by
  refine ⟨Zz_w0 (by norm_num) (by norm_num), ?_⟩
  rw [(zap_w0 (by norm_num) (by norm_num) (by norm_num) h).2.1, hU]; norm_num
example := p1_tok (U := 5) (by simp) (zap_je (by norm_num) (w0_poz (by norm_num) (by norm_num)).1 _ (by norm_num))
/-- Korak 3: karakteristična upornost in kvaliteta (√(L/C) da isto).
trditev: UNI-UMFE-ET2/resonanca#p1-kvaliteta
besedilo: »Karakteristična upornost $X_0 = 10\,000 \cdot 0{,}010\,\Omega = 100\,\Omega$, zato $Q = 100/10 = 10$.« -/
theorem p1_kvaliteta : w0 0.010 (10 ^ (-6 : ℤ)) * 0.010 = 100 ∧ √(0.010 / 10 ^ (-6 : ℤ)) = 100 ∧ w0 0.010 (10 ^ (-6 : ℤ)) * 0.010 / 10 = 10 := by
  have x := (X0 (L := 0.010) (C := 10 ^ (-6 : ℤ)) (by norm_num) (by norm_num)).1
  rw [← x, w1]; norm_num
/-- Korak 4: napetost na kondenzatorju.
trditev: UNI-UMFE-ET2/resonanca#p1-napetost
besedilo: »$U_C = QU = 10 \cdot 5{,}0\,\mathrm{V} = 50\,\mathrm{V}$.« -/
theorem p1_napetost {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 5) (h : Zaporedni 10 0.010 (10 ^ (-6 : ℤ)) (w0 0.010 (10 ^ (-6 : ℤ))) U Ik UR UL UC) :
    ‖UC‖ = w0 0.010 (10 ^ (-6 : ℤ)) * 0.010 / 10 * 5 ∧ ‖UC‖ = 50 := by
  have k := (napetosti_qu (by norm_num) (by norm_num) (by norm_num) h).2.2.1
  rw [hU] at k
  exact ⟨k, by rw [k, w1]; norm_num⟩
example := p1_napetost (U := 5) (by simp) (zap_je (by norm_num) (w0_poz (by norm_num) (by norm_num)).1 _ (by norm_num))
/-- Korak 5: pasovna širina kot razlika mejnih frekvenc kroga.
trditev: UNI-UMFE-ET2/resonanca#p1-pas
besedilo: »$B = R/L = 10/0{,}010\,\mathrm{s^{-1}} = 1000\,\mathrm{s^{-1}}$, v hercih $\Delta f = 1000/(2\pi)\,\mathrm{Hz} \approx 159\,\mathrm{Hz}$.« -/
theorem p1_pas {a b : ℝ} (hab : a < b) (ha : Mejna 5 10 0.010 (10 ^ (-6 : ℤ)) a) (hb : Mejna 5 10 0.010 (10 ^ (-6 : ℤ)) b) :
    b - a = 1000 ∧ |b / (2 * π) - a / (2 * π) - 159| < 0.5 := by
  have e : b - a = 1000 := by rw [(pas (by norm_num) (by norm_num) (by norm_num) (by norm_num) hab ha hb).1]; norm_num
  refine ⟨e, ?_⟩
  rw [← sub_div, e]
  exact bl (mdl (by norm_num) (by norm_num) (mto (1000 : ℝ)) (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi)) (by norm_num) (by norm_num)
example : ∃ a b : ℝ, b - a = 1000 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 5) (R := 10) (L := 0.010) (C := 10 ^ (-6 : ℤ)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨a, b, (p1_pas h1 h2 h3).1⟩
/-- Odgovor: vse vrednosti iz kroga s podatki naloge, napetost na kondenzatorju je desetkratnik napetosti vira.
trditev: UNI-UMFE-ET2/resonanca#p1-odgovor
besedilo: »Odgovor: $f_0 \approx 1{,}59\,\mathrm{kHz}$, $I_0 = 0{,}50\,\mathrm{A}$, $Q = 10$, na kondenzatorju je $50\,\mathrm{V}$, pas je širok okoli $159\,\mathrm{Hz}$. Kondenzator mora biti narejen za desetkratno napetost vira.« -/
theorem p1_odgovor {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 5) (h : Zaporedni 10 0.010 (10 ^ (-6 : ℤ)) (w0 0.010 (10 ^ (-6 : ℤ))) U Ik UR UL UC) {a b : ℝ}
    (hab : a < b) (ha : Mejna 5 10 0.010 (10 ^ (-6 : ℤ)) a) (hb : Mejna 5 10 0.010 (10 ^ (-6 : ℤ)) b) :
    |w0 0.010 (10 ^ (-6 : ℤ)) / (2 * π) / 1000 - 1.59| < 0.005 ∧ ‖Ik‖ = 0.5 ∧ w0 0.010 (10 ^ (-6 : ℤ)) * 0.010 / 10 = 10 ∧ ‖UC‖ = 50 ∧ ‖UC‖ = 10 * ‖U‖ ∧
      |b / (2 * π) - a / (2 * π) - 159| < 0.5 := by
  have f := p1_frekvenca.2
  rw [abs_lt] at f
  have u := (p1_napetost hU h).2
  exact ⟨by rw [abs_lt]; constructor <;> linarith [f.1, f.2], (p1_tok hU h).2, p1_kvaliteta.2.2, u, by rw [u, hU]; norm_num, (p1_pas hab ha hb).2⟩
example : ∃ a b : ℝ, |b / (2 * π) - a / (2 * π) - 159| < 0.5 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 5) (R := 10) (L := 0.010) (C := 10 ^ (-6 : ℤ)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨a, b, (p1_odgovor (U := 5) (by simp) (zap_je (by norm_num) (w0_poz (by norm_num) (by norm_num)).1 _ (by norm_num)) h1 h2 h3).2.2.2.2.2⟩
/-! ## Primer 2: ultrazvočni pretvornik -/
/-- Obrazci: C iz resonančne frekvence, mejni frekvenci, razmerje toka.
trditev: UNI-UMFE-ET2/resonanca#obrazci-pretvornik
besedilo: »$C = \dfrac{1}{\omega_0^2 L}$, $Q = \dfrac{\omega_0 L}{R}$, $\omega_{1,2} = \mp\dfrac{R}{2L} + \sqrt{\dfrac{R^2}{4L^2} + \omega_0^2}$, $\dfrac{I}{I_0} = \dfrac{1}{\sqrt{1 + Q^2\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)^2}}$« -/
theorem obrazci_pretvornik {U R L C ω Q : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hQ : Q = w0 L C * L / R) :
    C = 1 / (w0 L C ^ 2 * L) ∧ (Mejna U R L C ω ↔ ω = -(R / (2 * L)) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2) ∨ ω = R / (2 * L) + √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) ∧
      tok U R L C ω / (U / R) = 1 / √(1 + Q ^ 2 * (ω / w0 L C - w0 L C / ω) ^ 2) :=
  ⟨C_w0 hL hC rfl, mejna_iff hU hR hL hC ω, by rw [hQ]; exact razmerje_pom hU hR hL hC hω⟩
example := obrazci_pretvornik one_pos one_pos one_pos one_pos two_pos rfl
/-- pomozno -/
theorem wp2 : 251327.3 ≤ 2 * π * 40000 ∧ 2 * π * 40000 ≤ 251327.5 := by constructor <;> linarith [mpi.1, mpi.2]
/-- pomozno -/
theorem p2_je : 0 < 1 / ((2 * π * 40000) ^ 2 * 0.040) ∧ w0 0.040 (1 / ((2 * π * 40000) ^ 2 * 0.040)) = 2 * π * 40000 := by
  have p := Real.pi_pos
  exact ⟨by positivity, w0_C (by norm_num) (by positivity)⟩
/-- Korak 1: kapacitivnost, pri kateri je resonanca pri 40 kHz.
trditev: UNI-UMFE-ET2/resonanca#p2-kapacitivnost
besedilo: »$\omega_0 = 2\pi \cdot 40\,000\,\mathrm{s^{-1}} \approx 2{,}513 \cdot 10^5\,\mathrm{s^{-1}}$; $C = 1/(\omega_0^2 L) \approx 396\,\mathrm{pF}$.« -/
theorem p2_kapacitivnost {C : ℝ} (hC : 0 < C) (h : w0 0.040 C = 2 * π * 40000) : |w0 0.040 C - 2.513 * 10 ^ 5| < 0.0005 * 10 ^ 5 ∧ C = 1 / (w0 0.040 C ^ 2 * 0.040) ∧
    |C - 396 * 10 ^ (-12 : ℤ)| < 0.5 * 10 ^ (-12 : ℤ) := by
  have c := C_w0 (by norm_num) hC h
  refine ⟨by rw [h]; exact bl wp2 (by norm_num) (by norm_num), by rw [h]; exact c, ?_⟩
  rw [c, sq]
  exact bl (mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) wp2 wp2) (mto (0.040 : ℝ))))
    (by norm_num) (by norm_num)
example := p2_kapacitivnost p2_je.1 p2_je.2
/-- Korak 2: kvaliteta (natančna in iz zaokrožene vrednosti).
trditev: UNI-UMFE-ET2/resonanca#p2-kvaliteta
besedilo: »$Q = 2{,}513 \cdot 10^5 \cdot 0{,}040/500 \approx 20{,}1$.« -/
theorem p2_kvaliteta {C : ℝ} (h : w0 0.040 C = 2 * π * 40000) : |w0 0.040 C * 0.040 / 500 - 20.1| < 0.05 ∧ |2.513 * 10 ^ 5 * 0.040 / 500 - (20.1 : ℝ)| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [h]
  exact bl (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) wp2 (mto (0.040 : ℝ))) (mto (500 : ℝ))) (by norm_num) (by norm_num)
example := p2_kvaliteta p2_je.2
/-- pomozno -/
theorem p2_s : 251405 ≤ √(500 ^ 2 / (4 * 0.040 ^ 2) + (2 * π * 40000) ^ 2) ∧ √(500 ^ 2 / (4 * 0.040 ^ 2) + (2 * π * 40000) ^ 2) ≤ 251405.3 := by
  rw [sq (2 * π * 40000)]
  exact mkr _ _ (mpl (mto _) (mmn (by norm_num) (by norm_num) wp2 wp2)) (by norm_num) (by norm_num) (by norm_num)
/-- Korak 3: R/(2L) in koren.
trditev: UNI-UMFE-ET2/resonanca#p2-koren
besedilo: »$R/(2L) = 6250\,\mathrm{s^{-1}}$; koren $\sqrt{6250^2 + \omega_0^2} \approx 2{,}514 \cdot 10^5\,\mathrm{s^{-1}}$.« -/
theorem p2_koren {C : ℝ} (h : w0 0.040 C = 2 * π * 40000) : (500 : ℝ) / (2 * 0.040) = 6250 ∧ |√(6250 ^ 2 + w0 0.040 C ^ 2) - 2.514 * 10 ^ 5| < 0.0005 * 10 ^ 5 := by
  refine ⟨by norm_num, ?_⟩
  have := p2_s
  rw [show (500 : ℝ) ^ 2 / (4 * 0.040 ^ 2) = 6250 ^ 2 by norm_num] at this
  rw [h]; exact bl this (by norm_num) (by norm_num)
example := p2_koren p2_je.2
/-- Korak 4: mejni frekvenci kroga v hercih in njuna razlika R/(2πL).
trditev: UNI-UMFE-ET2/resonanca#p2-mejni
besedilo: »Mejni frekvenci: $f_1 \approx 39\,018\,\mathrm{Hz}$ in $f_2 \approx 41\,007\,\mathrm{Hz}$. Razlika je $1989\,\mathrm{Hz} = R/(2\pi L)$, kot napove izrek.« -/
theorem p2_mejni {U C a b : ℝ} (hU : 0 < U) (hC : 0 < C) (h : w0 0.040 C = 2 * π * 40000) (hab : a < b) (ha : Mejna U 500 0.040 C a) (hb : Mejna U 500 0.040 C b) :
    |a / (2 * π) - 39018| < 0.5 ∧ |b / (2 * π) - 41007| < 0.5 ∧ b / (2 * π) - a / (2 * π) = 500 / (2 * π * 0.040) ∧ |b / (2 * π) - a / (2 * π) - 1989| < 0.5 := by
  have s := p2_s
  have q := pas hU (by norm_num) (by norm_num) hC hab ha hb
  have h1 := (mejna_iff hU (by norm_num) (by norm_num) hC a).1 ha
  have h2 := (mejna_iff hU (by norm_num) (by norm_num) hC b).1 hb
  rw [h, show (500 : ℝ) / (2 * 0.040) = 6250 by norm_num] at h1 h2
  have a1 : a = -6250 + √(500 ^ 2 / (4 * 0.040 ^ 2) + (2 * π * 40000) ^ 2) := by rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> linarith
  have b1 : b = 6250 + √(500 ^ 2 / (4 * 0.040 ^ 2) + (2 * π * 40000) ^ 2) := by rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> linarith
  have pp := mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi
  have d : b / (2 * π) - a / (2 * π) = 500 / (2 * π * 0.040) := by
    have := Real.pi_pos
    rw [← sub_div, q.1]; field_simp
  refine ⟨?_, ?_, d, ?_⟩
  · have m : 245155 ≤ a ∧ a ≤ 245155.3 := by rw [a1]; constructor <;> linarith [s.1, s.2]
    exact bl (mdl (by norm_num) (by norm_num) m pp) (by norm_num) (by norm_num)
  · have m : 257655 ≤ b ∧ b ≤ 257655.3 := by rw [b1]; constructor <;> linarith [s.1, s.2]
    exact bl (mdl (by norm_num) (by norm_num) m pp) (by norm_num) (by norm_num)
  · rw [d]
    exact bl (mdl (by norm_num) (by norm_num) (mto (500 : ℝ)) (mmn (by norm_num) (by norm_num) pp (mto (0.040 : ℝ)))) (by norm_num) (by norm_num)
example : ∃ a b : ℝ, |a / (2 * π) - 39018| < 0.5 ∧ |b / (2 * π) - 41007| < 0.5 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 1) (R := 500) (L := 0.040) one_pos (by norm_num) (by norm_num) p2_je.1
  have := p2_mejni one_pos p2_je.1 p2_je.2 h1 h2 h3
  exact ⟨a, b, this.1, this.2.1⟩
/-- Korak 6: razmerje tokov pri 41 kHz iz resonančne krivulje.
trditev: UNI-UMFE-ET2/resonanca#p2-razmerje
besedilo: »Pri $41\,\mathrm{kHz}$: $x = 41/40 = 1{,}025$, $x - 1/x \approx 0{,}0494$, $Q(x - 1/x) \approx 0{,}993$, zato $I/I_0 \approx 1/\sqrt{1 + 0{,}986} \approx 0{,}71$.« -/
theorem p2_razmerje {U C : ℝ} (hU : 0 < U) (hC : 0 < C) (h : w0 0.040 C = 2 * π * 40000) : 2 * π * 41000 / w0 0.040 C = 1.025 ∧ |1.025 - 1 / 1.025 - (0.0494 : ℝ)| < 0.00005 ∧
    |w0 0.040 C * 0.040 / 500 * (1.025 - 1 / 1.025) - 0.993| < 0.0005 ∧ |tok U 500 0.040 C (2 * π * 41000) / (U / 500) - 0.71| < 0.005 ∧
      |1 / √(1 + 0.986) - 0.71| < 0.005 := by
  have p := Real.pi_pos
  have x : 2 * π * 41000 / w0 0.040 C = 1.025 := by rw [h, div_eq_iff (by positivity)]; linarith
  have q : 0.9926 ≤ w0 0.040 C * 0.040 / 500 * (1.025 - 1 / 1.025) ∧ w0 0.040 C * 0.040 / 500 * (1.025 - 1 / 1.025) ≤ 0.9932 := by
    rw [h]
    have := mmn (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) wp2 (mto (0.040 : ℝ))) (mto (500 : ℝ)))
      (mto (1.025 - 1 / 1.025 : ℝ))
    exact ⟨le_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
  refine ⟨x, by norm_num [abs_lt], bl q (by norm_num) (by norm_num), ?_, ?_⟩
  · rw [razmerje_pom hU (by norm_num) (by norm_num) hC (by positivity), x, show w0 0.040 C / (2 * π * 41000) = 1 / 1.025 by rw [← x, one_div_div], ← mul_pow, sq]
    exact bl (mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mkr 1.408 1.41 (mpl (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) q q)) (by norm_num) (by norm_num)
      (by norm_num))) (by norm_num) (by norm_num)
  · exact bl (mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mkr 1.409 1.41 (mto _) (by norm_num) (by norm_num) (by norm_num))) (by norm_num) (by norm_num)
example := p2_razmerje one_pos p2_je.1 p2_je.2
/-! ## Primer 3: omrežje in kondenzatorska baterija -/
/-- Obrazci za realni vzporedni krog; |Z_L| je velikost impedance veje s tuljavo.
trditev: UNI-UMFE-ET2/resonanca#obrazci-omrezje
besedilo: »$\omega_0 = \sqrt{\dfrac{1}{LC} - \dfrac{R^2}{L^2}}$, $Z_0 = \dfrac{L}{RC}$, $Q = \dfrac{\omega_0 L}{R}$, $Z_L = \sqrt{R^2 + \omega^2 L^2}$« -/
theorem obrazci_omrezje {R L C : ℝ} {U Ik IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hr : R < √(L / C)) (h : Realni R L C (wr R L C) U Ik IL IC) (ω : ℝ) :
    wr R L C = √(1 / (L * C) - R ^ 2 / L ^ 2) ∧ 0 < wr R L C ∧ (Yr R L C (wr R L C)).im = 0 ∧ ‖U‖ = L / (R * C) * ‖Ik‖ ∧
      ‖(R : ℂ) + Complex.I * ω * L‖ = √(R ^ 2 + ω ^ 2 * L ^ 2) := by
  have p := (wr_poz hR hL hC).2 hr
  refine ⟨rfl, p, ((realni_resonanca hR hL hC hr h).1 _ p).2 rfl, ?_, ?_⟩
  · rw [(real_wr hR hL hC hr h).1, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  · rw [← mul_pow, ← norm_ab]; push_cast; rw [mul_assoc]
example := obrazci_omrezje one_pos (by norm_num) one_pos r_ena (real_je (R := 1) (L := 4) (C := 1) one_pos 1) 1
/-- pomozno -/
theorem p3_r : (0.020 : ℝ) < √(0.0005 / 0.00081) := Real.lt_sqrt_of_sq_lt (by norm_num)
/-- pomozno -/
theorem p3_w : 1570.8 ≤ wr 0.020 0.0005 0.00081 ∧ wr 0.020 0.0005 0.00081 ≤ 1570.9 :=
  mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- Korak 2: resonanca je pri 250 Hz, peti harmonski komponenti 50 Hz.
trditev: UNI-UMFE-ET2/resonanca#p3-frekvenca
besedilo: »$1/(LC) \approx 2{,}47 \cdot 10^6\,\mathrm{s^{-2}}$, $R^2/L^2 = 1600\,\mathrm{s^{-2}}$; drugi člen je zanemarljiv. $\omega_0 \approx 1571\,\mathrm{s^{-1}}$, $f_0 \approx 250\,\mathrm{Hz}$: resonanca je točno na peti harmonski komponenti.« -/
theorem p3_frekvenca : |1 / (0.0005 * 0.00081) - 2.47 * 10 ^ 6| < 0.005 * (10 : ℝ) ^ 6 ∧ (0.020 : ℝ) ^ 2 / 0.0005 ^ 2 = 1600 ∧
    |wr 0.020 0.0005 0.00081 - 1571| < 0.5 ∧ |wr 0.020 0.0005 0.00081 / (2 * π) - 250| < 0.5 ∧ (250 : ℝ) = 5 * 50 := by
  refine ⟨by norm_num [abs_lt], by norm_num, bl p3_w (by norm_num) (by norm_num), ?_, by norm_num⟩
  exact bl (mdl (by norm_num) (by norm_num) p3_w (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi)) (by norm_num) (by norm_num)
/-- Korak 3: impedanca pri resonanci kot razmerje U/I realnega vzporednega kroga.
trditev: UNI-UMFE-ET2/resonanca#p3-impedanca
besedilo: »Impedanca pri resonanci: $Z_0 = 5{,}0 \cdot 10^{-4}/(0{,}020 \cdot 8{,}1 \cdot 10^{-4})\,\Omega \approx 30{,}9\,\Omega$.« -/
theorem p3_impedanca {U Ik IL IC : ℂ} (hI : Ik ≠ 0) (h : Realni 0.020 0.0005 0.00081 (wr 0.020 0.0005 0.00081) U Ik IL IC) :
    U / Ik = ((0.0005 / (0.020 * 0.00081) : ℝ) : ℂ) ∧ |0.0005 / (0.020 * 0.00081) - (30.9 : ℝ)| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [(real_wr (by norm_num) (by norm_num) (by norm_num) p3_r h).1]; field_simp
/-- Realni krog z danim tokom vira pri resonanci.
pomozno -/
theorem p3_je (I₀ : ℂ) : ∃ U IL IC, Realni 0.020 0.0005 0.00081 (wr 0.020 0.0005 0.00081) U I₀ IL IC := by
  have a := real_je (R := 0.020) (L := 0.0005) (C := 0.00081) (ω := wr 0.020 0.0005 0.00081) (by norm_num) (((0.0005 / (0.020 * 0.00081) : ℝ) : ℂ) * I₀)
  have b := (real_wr (by norm_num) (by norm_num) (by norm_num) p3_r a).1
  have c := mul_left_cancel₀ (by exact_mod_cast (by norm_num : (0.0005 / (0.020 * 0.00081) : ℝ) ≠ 0)) b
  exact ⟨_, _, _, by rw [← c] at a; exact a⟩
example : ∃ U : ℂ, U / 2 = ((0.0005 / (0.020 * 0.00081) : ℝ) : ℂ) := by
  obtain ⟨U, _, _, h⟩ := p3_je 2
  exact ⟨U, (p3_impedanca two_ne_zero h).1⟩
/-- Korak 4: harmonska napetost z baterijo pri toku 2,0 A in njen delež fazne napetosti.
trditev: UNI-UMFE-ET2/resonanca#p3-z-baterijo
besedilo: »Harmonska napetost z baterijo: $U_5 = 2{,}0 \cdot 30{,}9\,\mathrm{V} \approx 62\,\mathrm{V}$, to je $62/230 \approx 27\,\%$ fazne napetosti.« -/
theorem p3_z_baterijo {U Ik IL IC : ℂ} (hI : ‖Ik‖ = 2) (h : Realni 0.020 0.0005 0.00081 (wr 0.020 0.0005 0.00081) U Ik IL IC) :
    |‖U‖ - 62| < 0.5 ∧ |2.0 * 30.9 - (62 : ℝ)| < 0.5 ∧ |‖U‖ / 230 * 100 - 27| < 0.5 ∧ |62 / 230 * 100 - (27 : ℝ)| < 0.5 := by
  have u : ‖U‖ = 0.0005 / (0.020 * 0.00081) * 2 := by
    rw [(obrazci_omrezje (by norm_num) (by norm_num) (by norm_num) p3_r h 1).2.2.2.1, hI]
  rw [u]; norm_num [abs_lt]
example : ∃ U : ℂ, |‖U‖ - 62| < 0.5 := by
  obtain ⟨U, _, _, h⟩ := p3_je 2
  exact ⟨U, (p3_z_baterijo (by simp) h).1⟩
/-- pomozno -/
theorem p3_X : 0.78539 ≤ 2 * π * 250 * 0.0005 ∧ 2 * π * 250 * 0.0005 ≤ 0.7854 := by constructor <;> linarith [mpi.1, mpi.2]
/-- pomozno -/
theorem p3_Z : 0.7856 ≤ √(0.020 ^ 2 + (2 * π * 250) ^ 2 * 0.0005 ^ 2) ∧ √(0.020 ^ 2 + (2 * π * 250) ^ 2 * 0.0005 ^ 2) ≤ 0.7857 := by
  rw [← mul_pow, sq (2 * π * 250 * 0.0005)]
  exact mkr _ _ (mpl (mto _) (mmn (by norm_num) (by norm_num) p3_X p3_X)) (by norm_num) (by norm_num) (by norm_num)
/-- Korak 5: brez baterije teče ves harmonski tok (2,0 A pri 250 Hz) skozi vejo omrežja.
trditev: UNI-UMFE-ET2/resonanca#p3-brez-baterije
besedilo: »Brez baterije teče harmonski tok le skozi omrežje: reaktanca $\omega L = 1571 \cdot 5{,}0 \cdot 10^{-4}\,\Omega \approx 0{,}785\,\Omega$ in $Z_L = \sqrt{0{,}020^2 + 0{,}785^2}\,\Omega \approx 0{,}786\,\Omega$, zato $U_5 \approx 1{,}57\,\mathrm{V}$, okoli $0{,}7\,\%$.« -/
theorem p3_brez_baterije {U Ik : ℂ} (hI : ‖Ik‖ = 2) (h : U = (0.020 : ℝ) * Ik + Complex.I * (2 * π * 250 : ℝ) * (0.0005 : ℝ) * Ik) :
    |2 * π * 250 * 0.0005 - 0.785| < 0.0005 ∧ |1571 * 0.0005 - (0.785 : ℝ)| ≤ 0.0005 ∧ |√(0.020 ^ 2 + (2 * π * 250) ^ 2 * 0.0005 ^ 2) - 0.786| < 0.0005 ∧
      |‖U‖ - 1.57| < 0.005 ∧ |‖U‖ / 230 * 100 - 0.7| < 0.05 := by
  have n : ‖U‖ = √(0.020 ^ 2 + (2 * π * 250) ^ 2 * 0.0005 ^ 2) * 2 := by
    rw [h, ← add_mul, norm_mul, hI, ← mul_pow, ← norm_ab]; push_cast; rw [mul_assoc]
  have z := p3_Z
  have u : 1.5712 ≤ ‖U‖ ∧ ‖U‖ ≤ 1.5714 := by rw [n]; constructor <;> linarith [z.1, z.2]
  exact ⟨bl p3_X (by norm_num) (by norm_num), by norm_num [abs_le], bl z (by norm_num) (by norm_num), bl u (by norm_num) (by norm_num),
    by rw [abs_lt]; constructor <;> linarith [u.1, u.2]⟩
example := p3_brez_baterije (Ik := 2) (by simp) rfl
/-- Korak 6: kvaliteta in razmerje napetosti z baterijo in brez nje; razmerje Z₀/|Z_L| je natanko √(1 + Q²), torej skoraj Q.
trditev: UNI-UMFE-ET2/resonanca#p3-kvaliteta
besedilo: »Kvaliteta: $Q = 1571 \cdot 5{,}0 \cdot 10^{-4}/0{,}020 \approx 39$« -/
theorem p3_kvaliteta : |wr 0.020 0.0005 0.00081 * 0.0005 / 0.020 - 39| < 0.5 ∧ |1571 * 0.0005 / 0.020 - (39 : ℝ)| < 0.5 ∧ |62 / 1.57 - (39 : ℝ)| < 0.5 ∧
    0.0005 / (0.020 * 0.00081) / √(0.020 ^ 2 + (wr 0.020 0.0005 0.00081 * 0.0005) ^ 2) = √(1 + (wr 0.020 0.0005 0.00081 * 0.0005 / 0.020) ^ 2) := by
  refine ⟨bl (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) p3_w (mto (0.0005 : ℝ))) (mto (0.020 : ℝ))) (by norm_num) (by norm_num),
    by norm_num [abs_lt], by norm_num [abs_lt], ?_⟩
  have s := (wr_iff (R := 0.020) (L := 0.0005) (C := 0.00081) (by norm_num) (by norm_num) ((wr_poz (by norm_num) (by norm_num) (by norm_num)).2 p3_r)).2 rfl
  generalize wr 0.020 0.0005 0.00081 = w at s
  have a : 0.020 ^ 2 + (w * 0.0005) ^ 2 = 0.0005 / 0.00081 := by rw [eq_div_iff (by norm_num)]; linarith
  have b : 1 + (w * 0.0005 / 0.020) ^ 2 = (0.0005 / 0.00081) / 0.020 ^ 2 := by rw [← a]; field_simp
  rw [a, b, Real.sqrt_div' (0.0005 / 0.00081) (by norm_num : (0 : ℝ) ≤ 0.020 ^ 2), Real.sqrt_sq (by norm_num), div_eq_div_iff (by positivity) (by norm_num), Real.mul_self_sqrt (by norm_num)]; norm_num
/-! ## Primer 4: sprejemnik strel -/
/-- Obrazci za idealni vzporedni krog; Δf = f₀/Q = 1/(2πRC).
trditev: UNI-UMFE-ET2/resonanca#obrazci-sprejemnik
besedilo: »$C = \dfrac{1}{\omega_0^2 L}$, $Q = \dfrac{R}{\omega_0 L}$, $\Delta f = \dfrac{f_0}{Q} = \dfrac{1}{2\pi RC}$« -/
theorem obrazci_sprejemnik {R L C Q f₀ : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hQ : Q = R / (w0 L C * L)) (hf : f₀ = w0 L C / (2 * π)) :
    C = 1 / (w0 L C ^ 2 * L) ∧ Q = w0 L C * R * C ∧ f₀ / Q = 1 / (2 * π * R * C) := by
  have p := w0_poz hL hC
  have q : R / (w0 L C * L) = w0 L C * R * C := by
    have := p.1
    rw [div_eq_iff (by positivity)]; linear_combination (-R) * p.2.1
  have := p.1
  have := Real.pi_pos
  exact ⟨C_w0 hL hC rfl, hQ.trans q, by rw [hf, hQ, q]; field_simp⟩
example := obrazci_sprejemnik (R := 1) (L := 1) (C := 1) one_pos one_pos one_pos rfl rfl
/-- pomozno -/
theorem wp4 : 62831.8 ≤ 2 * π * 10000 ∧ 2 * π * 10000 ≤ 62831.9 := by constructor <;> linarith [mpi.1, mpi.2]
/-- pomozno -/
theorem p4_je : 0 < 1 / ((2 * π * 10000) ^ 2 * 0.010) ∧ w0 0.010 (1 / ((2 * π * 10000) ^ 2 * 0.010)) = 2 * π * 10000 := by
  have p := Real.pi_pos
  exact ⟨by positivity, w0_C (by norm_num) (by positivity)⟩
/-- Korak 1: kapacitivnost kroga, uglašenega na 10 kHz.
trditev: UNI-UMFE-ET2/resonanca#p4-kapacitivnost
besedilo: »$\omega_0 = 2\pi \cdot 10^4\,\mathrm{s^{-1}} \approx 62\,832\,\mathrm{s^{-1}}$, $C = 1/(\omega_0^2 L) \approx 25{,}3\,\mathrm{nF}$.« -/
theorem p4_kapacitivnost {C : ℝ} (hC : 0 < C) (h : w0 0.010 C = 2 * π * 10000) : |w0 0.010 C - 62832| < 0.5 ∧ C = 1 / (w0 0.010 C ^ 2 * 0.010) ∧
    |C - 25.3 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) := by
  have c := C_w0 (by norm_num) hC h
  refine ⟨by rw [h]; exact bl wp4 (by norm_num) (by norm_num), by rw [h]; exact c, ?_⟩
  rw [c, sq]
  exact bl (mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) wp4 wp4) (mto (0.010 : ℝ))))
    (by norm_num) (by norm_num)
example := p4_kapacitivnost p4_je.1 p4_je.2
/-- Kvaliteta in pasovna širina sprejemnika; pri idealnem vzporednem krogu Q raste z R; tok tuljave in kondenzatorja je okoli 32-krat večji od toka vira.
trditev: UNI-UMFE-ET2/resonanca#p4-kvaliteta
besedilo: »$Q = 20\,000/628 \approx 31{,}8$ (pri vzporednem krogu je $Q$ večja, če je $R$ **večja**). $\Delta f = 10\,000/31{,}8\,\mathrm{Hz} \approx 314\,\mathrm{Hz}$; enako da $1/(2\pi RC)$. Tok skozi tuljavo in kondenzator je pri resonanci okoli $32$-krat večji od toka, ki pride iz antene.« -/
theorem p4_kvaliteta {C : ℝ} {U Ik IR IL IC : ℂ} (hC : 0 < C) (h : w0 0.010 C = 2 * π * 10000) (k : Vzporedni 20000 0.010 C (w0 0.010 C) U Ik IR IL IC) (hI : Ik ≠ 0) :
    |20000 / (w0 0.010 C * 0.010) - 31.8| < 0.05 ∧ (∀ R R' : ℝ, R < R' → R / (w0 0.010 C * 0.010) < R' / (w0 0.010 C * 0.010)) ∧
      |10000 / (20000 / (w0 0.010 C * 0.010)) - 314| < 0.5 ∧ |10000 / 31.8 - (314 : ℝ)| < 0.5 ∧
      10000 / (20000 / (w0 0.010 C * 0.010)) = 1 / (2 * π * 20000 * C) ∧ |‖IL‖ / ‖Ik‖ - 32| < 0.5 ∧ |‖IC‖ / ‖Ik‖ - 32| < 0.5 := by
  have v := vzp_w0 (by norm_num) (by norm_num) hC k
  have n := norm_ne_zero_iff.2 hI
  have q : 31.8 < 20000 / (w0 0.010 C * 0.010) ∧ 20000 / (w0 0.010 C * 0.010) < 31.84 := by
    rw [h]
    have := mdl (by norm_num) (by norm_num) (mto (20000 : ℝ)) (mmn (by norm_num) (by norm_num) wp4 (mto (0.010 : ℝ)))
    exact ⟨lt_of_lt_of_le (by norm_num) this.1, this.2.trans_lt (by norm_num)⟩
  have o := obrazci_sprejemnik (R := 20000) (L := 0.010) (C := C) (f₀ := 10000) (by norm_num) (by norm_num) hC rfl (by rw [h]; have := Real.pi_pos; field_simp)
  refine ⟨by rw [abs_lt]; constructor <;> linarith [q.1, q.2], fun R R' hr => ?_, ?_, by norm_num [abs_lt], o.2.2, ?_, ?_⟩
  · rw [h]; have := Real.pi_pos
    exact div_lt_div_of_pos_right hr (by positivity)
  · exact bl (mdl (by norm_num) (by norm_num) (mto (10000 : ℝ)) ⟨q.1.le, q.2.le⟩) (by norm_num) (by norm_num)
  · rw [v.2.1, mul_div_cancel_right₀ _ n, abs_lt]; constructor <;> linarith [q.1, q.2]
  · rw [v.2.2.1, mul_div_cancel_right₀ _ n, abs_lt]; constructor <;> linarith [q.1, q.2]
/-- Vzporedni krog pri resonanci z danim U ≠ 0 ima neničelni tok vira.
pomozno -/
theorem vzp_I {R L C : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (h : Vzporedni R L C (w0 L C) U Ik IR IL IC) : Ik ≠ 0 :=
  fun e => hU (by rw [(vzp_w0 hR hL hC h).1, e, mul_zero])
example := p4_kvaliteta p4_je.1 p4_je.2 (vzp_je (by norm_num) (by norm_num) (w0_poz (by norm_num) p4_je.1).1 1)
  (vzp_I (by norm_num) (by norm_num) p4_je.1 one_ne_zero (vzp_je (by norm_num) (by norm_num) (w0_poz (by norm_num) p4_je.1).1 1))
/-! ## Pogoste napake -/
/-- Napaka: pri resonanci je U_L = −U_C (vsota nič), vsaka pa je Q-krat U; pri Q > 1 torej presega napetost vira.
trditev: UNI-UMFE-ET2/resonanca#napaka-napetost
besedilo: »Kirchhoffov zakon velja za kazalce. Pri resonanci se $U_L$ in $U_C$ odštejeta, vsaka pa je $Q$-krat večja od napetosti vira.« -/
theorem napaka_napetost {R L C : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) :
    UL + UC = 0 ∧ ‖UL‖ = w0 L C * L / R * ‖U‖ ∧ ‖UC‖ = w0 L C * L / R * ‖U‖ ∧ (1 < w0 L C * L / R → ‖U‖ < ‖UC‖) := by
  have q := napetosti_qu hR hL hC h
  refine ⟨?_, q.1.trans q.2.2.1, q.2.2.1, fun g => ?_⟩
  · have a := h.zanka
    rw [(zap_w0 hR hL hC h).1, h.upor] at a
    linear_combination -a
  · rw [q.2.2.1]; nlinarith [norm_pos_iff.2 hU]
example := napaka_napetost (L := 4) (C := 1) (U := 1) one_pos (by norm_num) one_pos one_ne_zero (zap_je one_pos (w0_poz (by norm_num) one_pos).1 _ one_pos)
example := (napaka_napetost (L := 4) (C := 1) (U := 1) one_pos (by norm_num) one_pos one_ne_zero (zap_je one_pos (w0_poz (by norm_num) one_pos).1 _ one_pos)).2.2.2
  (by rw [(X0 (by norm_num) one_pos).1, div_one]; exact r_ena)
/-- Napaka: pri vzporednem krogu je tok vira pri resonanci (dano U) najmanjši, impedanca največja; tokova L in C se pri tem izničita.
trditev: UNI-UMFE-ET2/resonanca#napaka-tok
besedilo: »To velja za zaporedni krog. Pri vzporednem je tok iz vira **najmanjši**, impedanca največja; velik tok kroži le med $L$ in $C$.« -/
theorem napaka_tok {R L C : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (h : Vzporedni R L C (w0 L C) U Ik IR IL IC) :
    (∀ ω, 0 < ω → ω ≠ w0 L C → ‖Zz R L C (w0 L C)‖ < ‖Zz R L C ω‖) ∧
      (∀ ω Ik' IR' IL' IC', 0 < ω → ω ≠ w0 L C → Vzporedni R L C ω U Ik' IR' IL' IC' → ‖Ik‖ < ‖Ik'‖ ∧ ‖U‖ / ‖Ik'‖ < ‖U‖ / ‖Ik‖) ∧ IL + IC = 0 := by
  have nu := norm_pos_iff.2 hU
  refine ⟨fun ω hω hn => ?_, fun ω Ik' IR' IL' IC' hω hn h' => ?_, ?_⟩
  · have j : ω * L - 1 / (ω * C) ≠ 0 := fun e => hn ((jal_nic hL hC hω).1 e)
    rw [Zz_w0 hL hC, Zz_norm, Complex.norm_real, Real.norm_of_nonneg hR.le]
    exact Real.lt_sqrt_of_sq_lt (by have := sq_pos_of_ne_zero j; linarith)
  · have a : ‖Ik‖ = 1 / R * ‖U‖ := by
      rw [vzp_vse hR hL (w0_poz hL hC).1 h, Yv_w0 hL hC, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    have b : ‖Ik'‖ = ‖Yv R L C ω‖ * ‖U‖ := by rw [vzp_vse hR hL hω h', norm_mul]
    have l : ‖Ik‖ < ‖Ik'‖ := by rw [a, b]; exact mul_lt_mul_of_pos_right (vzp_min hR hL hC hω hn) nu
    exact ⟨l, div_lt_div_of_pos_left nu (by rw [a]; positivity) l⟩
  · have hr : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
    have a := (vzp_w0 hR hL hC h).1
    rw [h.upor] at a
    have e := mul_left_cancel₀ hr a
    have v := h.vozlisce
    rw [e] at v; linear_combination -v
example := napaka_tok (U := 1) one_pos one_pos one_pos one_ne_zero (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)
example := (napaka_tok (U := 1) one_pos one_pos one_pos one_ne_zero (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)).1 2 two_pos
  (by simp [w0])
example := (napaka_tok (U := 1) one_pos one_pos one_pos one_ne_zero (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)).2.1 2 _ _ _ _
  two_pos (by simp [w0]) (vzp_je one_pos one_pos two_pos 1)
/-- Napaka: Q zaporednega kroga (razmerje U_C/U) z R pada, Q idealnega vzporednega (razmerje I_L/I) z R raste.
trditev: UNI-UMFE-ET2/resonanca#napaka-kvaliteta
besedilo: »Pri zaporednem krogu je $Q = \omega_0 L/R$ (večji $R$ pomeni slabšo kvaliteto), pri idealnem vzporednem $Q = R/(\omega_0 L)$ (večji $R$ pomeni boljšo)« -/
theorem napaka_kvaliteta {L C R R' : ℝ} (hL : 0 < L) (hC : 0 < C) (hR : 0 < R) (hr : R < R') :
    w0 L C * L / R' < w0 L C * L / R ∧ R / (w0 L C * L) < R' / (w0 L C * L) := by
  have p := (w0_poz hL hC).1
  exact ⟨div_lt_div_of_pos_left (by positivity) hR hr, div_lt_div_of_pos_right hr (by positivity)⟩
example := napaka_kvaliteta (L := 1) (C := 1) one_pos one_pos one_pos one_lt_two
/-- Napaka: z upornostjo tuljave je resonančna frekvenca realnega vzporednega kroga manjša od 1/√(LC).
trditev: UNI-UMFE-ET2/resonanca#napaka-realni
besedilo: »Z upornostjo tuljave je $\omega_0 = \sqrt{1/(LC) - R^2/L^2}$« -/
theorem napaka_realni {R L C ω : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (h : (Yr R L C ω).im = 0) :
    ω = √(1 / (L * C) - R ^ 2 / L ^ 2) ∧ ω < 1 / √(L * C) := by
  have k : ω = wr R L C := (wr_iff hL hC hω).1 (((izpeljava_realni hR hL hC).2.1 ω hω).1 h)
  refine ⟨k, ?_⟩
  rw [k, wr, ← Real.sqrt_one, ← Real.sqrt_div zero_le_one]
  have : 0 < R ^ 2 / L ^ 2 := by positivity
  exact (Real.sqrt_lt_sqrt_iff_of_pos (by positivity)).2 (by linarith)
example := napaka_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)
  (((izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos).2.1 _ ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2
    ((wr_iff (by norm_num) one_pos ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2 rfl))
/-! ## Povzetek -/
/-- Resonanca obeh idealnih krogov: ista frekvenca 1/√(LC).
trditev: UNI-UMFE-ET2/resonanca#povzetek-resonanca
besedilo: »Resonanca: jalovi del impedance (zaporedno) ali admitance (vzporedno) je nič; idealno $\omega_0 = 1/\sqrt{LC}$.« -/
theorem povzetek_resonanca (R : ℝ) {L C ω : ℝ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) :
    ((Zz R L C ω).im = 0 ↔ ω = 1 / √(L * C)) ∧ ((Yv R L C ω).im = 0 ↔ ω = 1 / √(L * C)) :=
  ⟨omega0 R hL hC hω, by rw [dual, omega0 (1 / R) hC hL hω, mul_comm C L]⟩
example := povzetek_resonanca 1 one_pos one_pos one_pos
/-- Zaporedni krog pri resonanci.
trditev: UNI-UMFE-ET2/resonanca#povzetek-zaporedni
besedilo: »Zaporedni krog: pri $\omega_0$ je $Z = R$ najmanjša, tok največji, $U_L = U_C = QU$; $Q = \omega_0 L/R = \tfrac{1}{R}\sqrt{L/C}$.« -/
theorem povzetek_zaporedni {R L C Q : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (hQ : Q = w0 L C * L / R)
    (h : Zaporedni R L C (w0 L C) U Ik UR UL UC) : U = R * Ik ∧ (∀ ω, 0 < ω → ω ≠ w0 L C → R < ‖Zz R L C ω‖ ∧ tok ‖U‖ R L C ω < ‖Ik‖) ∧
      ‖UL‖ = Q * ‖U‖ ∧ ‖UC‖ = Q * ‖U‖ ∧ Q = 1 / R * √(L / C) := by
  have q := napaka_napetost hR hL hC hU h
  have k := kvaliteta (R := R) hL hC
  exact ⟨(zap_w0 hR hL hC h).1, (pri_resonanci hR hL hC hU h).2.1, by rw [hQ]; exact q.2.1, by rw [hQ]; exact q.2.2.1, by rw [hQ, k.1, k.2]⟩
example := povzetek_zaporedni (L := 1) (C := 1) (U := 1) one_pos one_pos one_pos one_ne_zero rfl (zap_je one_pos (w0_poz one_pos one_pos).1 _ one_pos)
/-- Kvaliteta iz energije da ω₀L/R; W je največja energija tuljave ½LIp².
trditev: UNI-UMFE-ET2/resonanca#povzetek-kvaliteta
besedilo: »Kvaliteta iz energije: $Q = 2\pi W/W_{izg}$.« -/
theorem povzetek_kvaliteta {R L C Ip W Wi : ℝ} {i uC : ℝ → ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hI : Ip ≠ 0) (h : Nihaj L C Ip i uC)
    (hW : W = 1 / 2 * L * Ip ^ 2) (hWi : Wi = ∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2) : w0 L C * L / R = 2 * π * W / Wi := by
  have q := kvaliteta_energija hR hL hC hI h 0 (hW.trans (nihaj_W hL hC h 0).symm) hWi rfl
  have k := kvaliteta (R := R) hL hC
  rw [k.1, k.2, ← q, mul_div_assoc]
example := povzetek_kvaliteta (R := 1) one_pos one_pos one_pos one_ne_zero (nihaj_je (L := 1) (C := 1) one_pos one_pos 1) rfl rfl
/-- Pasovna širina iz padca moči na polovico.
trditev: UNI-UMFE-ET2/resonanca#povzetek-pas
besedilo: »Pasovna širina (padec moči na polovico): $B = \omega_2 - \omega_1 = \omega_0/Q$, zaporedno $R/L$; $\omega_1\omega_2 = \omega_0^2$.« -/
theorem povzetek_pas {U R L C a b : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (h0 : 0 < a) (hab : a < b)
    (ha : 1 / 2 * R * tok U R L C a ^ 2 = 1 / 2 * (1 / 2 * R * (U / R) ^ 2)) (hb : 1 / 2 * R * tok U R L C b ^ 2 = 1 / 2 * (1 / 2 * R * (U / R) ^ 2)) :
    b - a = w0 L C / (w0 L C * L / R) ∧ b - a = R / L ∧ a * b = w0 L C ^ 2 := by
  have t : ∀ w, 0 ≤ tok U R L C w := fun w => by unfold tok; positivity
  have p := pas hU hR hL hC hab ⟨h0, (polovica_moci hR (t a) (by positivity)).1 ha⟩ ⟨h0.trans hab, (polovica_moci hR (t b) (by positivity)).1 hb⟩
  have w := (w0_poz hL hC).1
  exact ⟨by rw [p.1]; field_simp, p.1, p.2.1⟩
example : ∃ a b, b - a = (1 : ℝ) / 1 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 1) (R := 1) (L := 1) (C := 1) one_pos one_pos one_pos one_pos
  have t : ∀ w, 0 ≤ tok 1 1 1 1 w := fun w => by unfold tok; positivity
  exact ⟨a, b, (povzetek_pas one_pos one_pos one_pos one_pos h2.1 h1 ((polovica_moci one_pos (t a) (by norm_num)).2 h2.2)
    ((polovica_moci one_pos (t b) (by norm_num)).2 h3.2)).2.1⟩
/-- Idealni vzporedni krog pri resonanci.
trditev: UNI-UMFE-ET2/resonanca#povzetek-vzporedni
besedilo: »Idealni vzporedni krog: pri $\omega_0$ je $Z = R$ največja, tok vira najmanjši, $I_L = I_C = QI$; $Q = R/(\omega_0 L)$, $B = 1/(RC)$.« -/
theorem povzetek_vzporedni {R L C Q : ℝ} {U Ik IR IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hU : U ≠ 0) (hQ : Q = R / (w0 L C * L))
    (h : Vzporedni R L C (w0 L C) U Ik IR IL IC) : U = R * Ik ∧
      (∀ ω Ik' IR' IL' IC', 0 < ω → ω ≠ w0 L C → Vzporedni R L C ω U Ik' IR' IL' IC' → ‖Ik‖ < ‖Ik'‖ ∧ ‖U‖ / ‖Ik'‖ < ‖U‖ / ‖Ik‖) ∧
      ‖IL‖ = Q * ‖Ik‖ ∧ ‖IC‖ = Q * ‖Ik‖ ∧ (∃ a b, a < b ∧ (∀ ω, 0 < ω → (1 / ‖Yv R L C ω‖ = R / √2 ↔ ω = a ∨ ω = b)) ∧ b - a = 1 / (R * C)) := by
  have k := vzporedna_resonanca hR hL hC h
  rw [hQ]
  exact ⟨k.2.2.1, (napaka_tok hR hL hC hU h).2.1, k.2.2.2.2.2.1, k.2.2.2.2.2.2, k.2.2.2.2.1⟩
example := povzetek_vzporedni (U := 1) one_pos one_pos one_pos one_ne_zero rfl (vzp_je (R := 1) (L := 1) (C := 1) one_pos one_pos (w0_poz one_pos one_pos).1 1)
/-- Realni vzporedni krog pri resonanci: tok vira je v fazi z napetostjo, Z₀ = L/(RC).
trditev: UNI-UMFE-ET2/resonanca#povzetek-realni
besedilo: »Realni vzporedni krog (upornost v tuljavi): $\omega_0 = \sqrt{1/(LC) - R^2/L^2}$, $Z_0 = L/(RC)$.« -/
theorem povzetek_realni {R L C ω : ℝ} {U Ik IL IC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (h0 : (Yr R L C ω).im = 0) (h : Realni R L C ω U Ik IL IC) :
    ω = √(1 / (L * C) - R ^ 2 / L ^ 2) ∧ U = ((L / (R * C) : ℝ) : ℂ) * Ik := by
  have k := (napaka_realni hR hL hC hω h0).1
  have hr : R < √(L / C) := ((izpeljava_realni hR hL hC).2.2.2).1 ⟨ω, hω, h0⟩
  have e : ω = wr R L C := k
  rw [e] at h
  exact ⟨k, (real_wr hR hL hC hr h).1⟩
example := povzetek_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)
  (((izpeljava_realni (R := 1) (L := 4) (C := 1) one_pos (by norm_num) one_pos).2.1 _ ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2
    ((wr_iff (by norm_num) one_pos ((wr_poz one_pos (by norm_num) one_pos).2 r_ena)).2 rfl)) (real_je one_pos 1)
/-! ## Naloga 1 -/
/-- pomozno -/
theorem n1_r : (40 : ℝ) < √(0.002 / 10 ^ (-7 : ℤ)) := Real.lt_sqrt_of_sq_lt (by norm_num)
/-- pomozno -/
theorem n1_w : 67823 ≤ wr 40 0.002 (10 ^ (-7 : ℤ)) ∧ wr 40 0.002 (10 ^ (-7 : ℤ)) ≤ 67823.4 :=
  mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- Korak 1: oba člena pod korenom.
trditev: UNI-UMFE-ET2/resonanca#n1-clena
besedilo: »a) $1/(LC) = 1/(2 \cdot 10^{-3} \cdot 10^{-7})\,\mathrm{s^{-2}} = 5{,}0 \cdot 10^9\,\mathrm{s^{-2}}$, $R^2/L^2 = (40/0{,}002)^2\,\mathrm{s^{-2}} = 4{,}0 \cdot 10^8\,\mathrm{s^{-2}}$.« -/
theorem n1_clena : 1 / (2 * 10 ^ (-3 : ℤ) * 10 ^ (-7 : ℤ)) = 5.0 * (10 : ℝ) ^ 9 ∧ (40 : ℝ) ^ 2 / 0.002 ^ 2 = (40 / 0.002) ^ 2 ∧ (40 / 0.002) ^ 2 = 4.0 * (10 : ℝ) ^ 8 := by
  norm_num
/-- Korak 2: resonančna frekvenca realnega kroga.
trditev: UNI-UMFE-ET2/resonanca#n1-frekvenca
besedilo: »$\omega_0 = \sqrt{5{,}0 \cdot 10^9 - 4{,}0 \cdot 10^8}\,\mathrm{s^{-1}} \approx 67\,820\,\mathrm{s^{-1}}$, $f_0 \approx 10{,}79\,\mathrm{kHz}$.« -/
theorem n1_frekvenca : wr 40 0.002 (10 ^ (-7 : ℤ)) = √(5.0 * 10 ^ 9 - 4.0 * 10 ^ 8) ∧ |wr 40 0.002 (10 ^ (-7 : ℤ)) - 67820| < 5 ∧
    |wr 40 0.002 (10 ^ (-7 : ℤ)) / (2 * π) / 1000 - 10.79| < 0.005 := by
  refine ⟨by unfold wr; congr 1; norm_num, bl n1_w (by norm_num) (by norm_num), ?_⟩
  exact bl (mdl (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) n1_w (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi)) (mto (1000 : ℝ)))
    (by norm_num) (by norm_num)
/-- Korak 3: idealna vrednost in razlika okoli 4 %.
trditev: UNI-UMFE-ET2/resonanca#n1-idealna
besedilo: »Idealna vrednost: $1/\sqrt{LC} \approx 70\,711\,\mathrm{s^{-1}}$, $11{,}25\,\mathrm{kHz}$; razlika je okoli $4\,\%$« -/
theorem n1_idealna : |w0 0.002 (10 ^ (-7 : ℤ)) - 70711| < 0.5 ∧ |w0 0.002 (10 ^ (-7 : ℤ)) / (2 * π) / 1000 - 11.25| < 0.005 ∧
    |(w0 0.002 (10 ^ (-7 : ℤ)) / wr 40 0.002 (10 ^ (-7 : ℤ)) - 1) * 100 - 4| < 0.5 := by
  have w : 70710.6 ≤ w0 0.002 (10 ^ (-7 : ℤ)) ∧ w0 0.002 (10 ^ (-7 : ℤ)) ≤ 70710.8 := by
    have e : w0 0.002 (10 ^ (-7 : ℤ)) = √(5 * 10 ^ 9) := by
      rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (w0_poz (by norm_num) (by norm_num)).1.le, ← sq, (w0_poz (by norm_num) (by norm_num)).2.2]; norm_num
    rw [e]; exact mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨bl w (by norm_num) (by norm_num), ?_, ?_⟩
  · exact bl (mdl (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) w (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi)) (mto (1000 : ℝ)))
      (by norm_num) (by norm_num)
  · have q := mdl (by norm_num) (by norm_num) w n1_w
    norm_num at q
    rw [abs_lt]; constructor <;> linarith [q.1, q.2]
/-- Korak 4: impedanca pri resonanci in tok vira, v fazi z napetostjo.
trditev: UNI-UMFE-ET2/resonanca#n1-impedanca
besedilo: »b) $Z_0 = L/(RC) = 0{,}002/(40 \cdot 10^{-7})\,\Omega = 500\,\Omega$; tok vira $10/500\,\mathrm{A} = 20\,\mathrm{mA}$, v fazi z napetostjo.« -/
theorem n1_impedanca {U Ik IL IC : ℂ} (hU : ‖U‖ = 10) (h : Realni 40 0.002 (10 ^ (-7 : ℤ)) (wr 40 0.002 (10 ^ (-7 : ℤ))) U Ik IL IC) :
    U = (500 : ℝ) * Ik ∧ 0.002 / (40 * 10 ^ (-7 : ℤ)) = (500 : ℝ) ∧ ‖Ik‖ = 10 / 500 ∧ ‖Ik‖ = 20 * 10 ^ (-3 : ℤ) ∧ Complex.arg U = Complex.arg Ik := by
  have k := (real_wr (by norm_num) (by norm_num) (by norm_num) n1_r h).1
  rw [show (0.002 / (40 * 10 ^ (-7 : ℤ)) : ℝ) = 500 by norm_num] at k
  have n : ‖Ik‖ = 10 / 500 := by
    have := congrArg norm k
    rw [norm_mul, hU, Complex.norm_real] at this; norm_num at this ⊢; linarith
  exact ⟨k, by norm_num, n, by rw [n]; norm_num, by rw [k, Complex.arg_real_mul _ (by norm_num)]⟩
example := n1_impedanca (U := 10) (by simp) (real_je (by norm_num) 10)
/-- Korak 5: tok veje s kondenzatorjem.
trditev: UNI-UMFE-ET2/resonanca#n1-kondenzator
besedilo: »c) Veja s kondenzatorjem: $I_C = U\omega_0 C = 10 \cdot 67\,820 \cdot 10^{-7}\,\mathrm{A} \approx 67{,}8\,\mathrm{mA}$.« -/
theorem n1_kondenzator {U Ik IL IC : ℂ} (hU : ‖U‖ = 10) (h : Realni 40 0.002 (10 ^ (-7 : ℤ)) (wr 40 0.002 (10 ^ (-7 : ℤ))) U Ik IL IC) :
    ‖IC‖ = ‖U‖ * wr 40 0.002 (10 ^ (-7 : ℤ)) * 10 ^ (-7 : ℤ) ∧ |‖IC‖ * 1000 - 67.8| < 0.05 ∧ |10 * 67820 * 10 ^ (-7 : ℤ) * 1000 - (67.8 : ℝ)| < 0.05 := by
  have k := (real_wr (by norm_num) (by norm_num) (by norm_num) n1_r h).2.2.2
  refine ⟨k, ?_, by norm_num [abs_lt]⟩
  have w := n1_w
  rw [k, hU, abs_lt]; norm_num; norm_num at w; constructor <;> linarith [w.1, w.2]
example := n1_kondenzator (U := 10) (by simp) (real_je (by norm_num) 10)
/-- Korak 6: impedanca in tok veje s tuljavo.
trditev: UNI-UMFE-ET2/resonanca#n1-tuljava
besedilo: »Veja s tuljavo: $Z_L = \sqrt{40^2 + (67\,820 \cdot 0{,}002)^2}\,\Omega \approx 141{,}4\,\Omega$, zato $I_L \approx 10/141{,}4\,\mathrm{A} \approx 70{,}7\,\mathrm{mA}$.« -/
theorem n1_tuljava {U Ik IL IC : ℂ} (hU : ‖U‖ = 10) (h : Realni 40 0.002 (10 ^ (-7 : ℤ)) (wr 40 0.002 (10 ^ (-7 : ℤ))) U Ik IL IC) :
    ‖IL‖ = 10 / √(40 ^ 2 + (wr 40 0.002 (10 ^ (-7 : ℤ)) * 0.002) ^ 2) ∧ |√(40 ^ 2 + (wr 40 0.002 (10 ^ (-7 : ℤ)) * 0.002) ^ 2) - 141.4| < 0.05 ∧
      |√(40 ^ 2 + (67820 * 0.002) ^ 2) - 141.4| < 0.05 ∧ |‖IL‖ * 1000 - 70.7| < 0.05 := by
  have k := (real_wr (by norm_num) (by norm_num) (by norm_num) n1_r h).2.2.1
  have s := (real_wr (by norm_num) (by norm_num) (by norm_num) n1_r h).2.1
  rw [hU] at k
  have z : 141.42 ≤ √(40 ^ 2 + (wr 40 0.002 (10 ^ (-7 : ℤ)) * 0.002) ^ 2) ∧ √(40 ^ 2 + (wr 40 0.002 (10 ^ (-7 : ℤ)) * 0.002) ^ 2) ≤ 141.43 := by
    rw [mul_pow, s]; exact mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨k, bl z (by norm_num) (by norm_num), bl (mkr 141.4 141.43 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), ?_⟩
  rw [k]
  exact bl (mmn (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) (mto (10 : ℝ)) z) (mto (1000 : ℝ))) (by norm_num) (by norm_num)
example := n1_tuljava (U := 10) (by simp) (real_je (by norm_num) 10)
/-- Korak 7: razmerje I_L/U ima negativen jalovi in pozitiven delovni del (zaostaja za manj kot 90°), I_C prehiteva za 90°; jalova dela se izničita, delovni del
I_L je tok vira.
trditev: UNI-UMFE-ET2/resonanca#n1-nista-nasprotna
besedilo: »Jalovi komponenti se odštejeta, delovna komponenta $I_L$ ostane in je enaka toku vira« -/
theorem n1_nista {U Ik IL IC : ℂ} (hU : U ≠ 0) (h : Realni 40 0.002 (10 ^ (-7 : ℤ)) (wr 40 0.002 (10 ^ (-7 : ℤ))) U Ik IL IC) :
    Complex.arg (IC / U) = π / 2 ∧ 0 < (IL / U).re ∧ (IL / U).im < 0 ∧ (IL / U).im + (IC / U).im = 0 ∧ Ik / U = (IL / U).re := by
  have p : 0 < wr 40 0.002 (10 ^ (-7 : ℤ)) := by linarith [n1_w.1]
  have c : IC / U = ((wr 40 0.002 (10 ^ (-7 : ℤ)) * 10 ^ (-7 : ℤ) : ℝ) : ℂ) * Complex.I := by rw [h.kond]; push_cast; field_simp
  have q : 0 < wr 40 0.002 (10 ^ (-7 : ℤ)) * 10 ^ (-7 : ℤ) := by positivity
  generalize wr 40 0.002 (10 ^ (-7 : ℤ)) * 10 ^ (-7 : ℤ) = g at c q
  have k := (real_wr (by norm_num) (by norm_num) (by norm_num) n1_r h).1
  rw [show (0.002 / (40 * 10 ^ (-7 : ℤ)) : ℝ) = 500 by norm_num] at k
  have ik : Ik / U = ((1 / 500 : ℝ) : ℂ) := by
    rw [div_eq_iff hU, k]; push_cast; ring
  have v : IL / U = Ik / U - IC / U := by rw [h.vozlisce]; ring
  have a : (IL / U).re = 1 / 500 := by rw [v, ik, c]; simp
  have b : (IL / U).im = -g := by rw [v, ik, c]; simp
  have d : (IC / U).im = g := by rw [c]; simp
  refine ⟨by rw [c, Complex.arg_real_mul _ q, Complex.arg_I], by rw [a]; norm_num, by rw [b]; linarith, by rw [b, d]; ring, by rw [ik, a]⟩
example := n1_nista (U := 10) (by norm_num) (real_je (by norm_num) 10)
/-- Odgovor Naloge 1.
trditev: UNI-UMFE-ET2/resonanca#n1-odgovor
besedilo: »$f_0 \approx 10{,}8\,\mathrm{kHz}$ (idealna formula da $11{,}25\,\mathrm{kHz}$); $Z_0 = 500\,\Omega$, tok vira $20\,\mathrm{mA}$; v vejah krožita okoli $68\,\mathrm{mA}$ in $71\,\mathrm{mA}$. Kvaliteta tuljave je le $\omega_0 L/R \approx 3{,}4$« -/
theorem n1_odgovor {U Ik IL IC : ℂ} (hU : ‖U‖ = 10) (h : Realni 40 0.002 (10 ^ (-7 : ℤ)) (wr 40 0.002 (10 ^ (-7 : ℤ))) U Ik IL IC) :
    |wr 40 0.002 (10 ^ (-7 : ℤ)) / (2 * π) / 1000 - 10.8| < 0.05 ∧ |w0 0.002 (10 ^ (-7 : ℤ)) / (2 * π) / 1000 - 11.25| < 0.005 ∧ U = (500 : ℝ) * Ik ∧
      ‖Ik‖ = 20 * 10 ^ (-3 : ℤ) ∧ |‖IC‖ * 1000 - 68| < 0.5 ∧ |‖IL‖ * 1000 - 71| < 0.5 ∧ |wr 40 0.002 (10 ^ (-7 : ℤ)) * 0.002 / 40 - 3.4| < 0.05 := by
  have a := abs_lt.1 n1_frekvenca.2.2
  have b := abs_lt.1 (n1_kondenzator hU h).2.1
  have c := abs_lt.1 (n1_tuljava hU h).2.2.2
  refine ⟨by rw [abs_lt]; constructor <;> linarith [a.1, a.2], n1_idealna.2.1, (n1_impedanca hU h).1, (n1_impedanca hU h).2.2.2.1,
    by rw [abs_lt]; constructor <;> linarith [b.1, b.2], by rw [abs_lt]; constructor <;> linarith [c.1, c.2], ?_⟩
  exact bl (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) n1_w (mto (0.002 : ℝ))) (mto (40 : ℝ))) (by norm_num) (by norm_num)
example := n1_odgovor (U := 10) (by simp) (real_je (by norm_num) 10)
/-! ## Naloga 2 -/
/-- Korak 1: moč na uporu je pol največje natanko pri |Z| = √2·R oziroma (ωL − 1/(ωC))² = R².
trditev: UNI-UMFE-ET2/resonanca#n2-polovica
besedilo: »Moč na uporu je $\tfrac{1}{2}RI_p^2$, tok pa $I_p = U_p/|Z|$. Moč pade na polovico, ko je $|Z| = \sqrt{2}R$, torej ko je $(\omega L - 1/(\omega C))^2 = R^2$.« -/
theorem n2_polovica {U R L C ω : ℝ} (hU : 0 < U) (hR : 0 < R) :
    (1 / 2 * R * (U / ‖Zz R L C ω‖) ^ 2 = 1 / 2 * (1 / 2 * R * (U / R) ^ 2) ↔ ‖Zz R L C ω‖ = √2 * R) ∧
      (‖Zz R L C ω‖ = √2 * R ↔ (ω * L - 1 / (ω * C)) ^ 2 = R ^ 2) := by
  have z := hR.trans_le (Zz_poz hR L C ω)
  have a : tok U R L C ω = U / R / √2 ↔ ‖Zz R L C ω‖ = √2 * R := by rw [tok, div_div, d_inj hU.ne' z (by positivity), mul_comm]
  exact ⟨(polovica_moci hR (by positivity) (by positivity)).trans a, by rw [← a, tok_iff hU hR]⟩
example := n2_polovica (L := 1) (C := 1) (ω := 1) one_pos one_pos
/-- Korak 2: enačbi nad in pod resonanco ter ustrezni kvadratni enačbi.
trditev: UNI-UMFE-ET2/resonanca#n2-enacbi
besedilo: »Dve enačbi: $\omega L - 1/(\omega C) = +R$ (nad resonanco) in $= -R$ (pod njo). Pomnožimo z $\omega/L$: $\omega^2 \mp (R/L)\omega - \omega_0^2 = 0$.« -/
theorem n2_enacbi {R L C ω : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) :
    (ω * L - 1 / (ω * C) = R → w0 L C < ω) ∧ (ω * L - 1 / (ω * C) = -R → ω < w0 L C) ∧
      (ω * L - 1 / (ω * C) = R ↔ ω ^ 2 - R / L * ω - w0 L C ^ 2 = 0) ∧ (ω * L - 1 / (ω * C) = -R ↔ ω ^ 2 + R / L * ω - w0 L C ^ 2 = 0) := by
  have k := dokaz_pasu one_pos hR hL hC hω
  have p := (w0_poz hL hC).1
  have q : 0 < R / L * ω := by positivity
  refine ⟨fun h => ?_, fun h => ?_, k.2.2.1, k.2.2.2.1⟩
  · have := k.2.2.1.1 h; nlinarith
  · have := k.2.2.2.1.1 h; nlinarith
example := n2_enacbi one_pos one_pos one_pos one_pos
example := (n2_enacbi (R := 3 / 2) (L := 1) (C := 1) (ω := 2) (by norm_num) one_pos one_pos two_pos).1 (by norm_num)
example := (n2_enacbi (R := 3 / 2) (L := 1) (C := 1) (ω := 1 / 2) (by norm_num) one_pos one_pos (by norm_num)).2.1 (by norm_num)
/-- Korak 3: edini pozitivni rešitvi obeh kvadratnih enačb.
trditev: UNI-UMFE-ET2/resonanca#n2-resitvi
besedilo: »Pozitivni rešitvi: $\omega_2 = \frac{R}{2L} + s$ in $\omega_1 = -\frac{R}{2L} + s$, kjer je $s = \sqrt{R^2/(4L^2) + \omega_0^2}$.« -/
theorem n2_resitvi {R L C ω s : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hs : s = √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) :
    (0 < ω ∧ ω ^ 2 - R / L * ω - w0 L C ^ 2 = 0 ↔ ω = R / (2 * L) + s) ∧ (0 < ω ∧ ω ^ 2 + R / L * ω - w0 L C ^ 2 = 0 ↔ ω = -(R / (2 * L)) + s) := by
  have t := (s_vec hR hL hC).1
  rw [← hs] at t
  have q : 0 < R / (2 * L) := by positivity
  constructor <;> constructor
  · rintro ⟨h, e⟩; rw [hs]; exact ((dokaz_pasu one_pos hR hL hC h).2.2.2.2.2.1).1 e
  · intro e
    have h : 0 < ω := by rw [e]; linarith
    exact ⟨h, ((dokaz_pasu one_pos hR hL hC h).2.2.2.2.2.1).2 (by rw [e, hs])⟩
  · rintro ⟨h, e⟩; rw [hs]; exact ((dokaz_pasu one_pos hR hL hC h).2.2.2.2.1).1 e
  · intro e
    have h : 0 < ω := by rw [e]; linarith
    exact ⟨h, ((dokaz_pasu one_pos hR hL hC h).2.2.2.2.1).2 (by rw [e, hs])⟩
example := n2_resitvi (ω := 1) one_pos one_pos one_pos rfl
/-- Korak 4: razlika mejnih frekvenc.
trditev: UNI-UMFE-ET2/resonanca#n2-sirina
besedilo: »$B = \omega_2 - \omega_1 = R/L$; s $Q = \omega_0 L/R$ je $R/L = \omega_0/Q$.« -/
theorem n2_sirina {U R L C a b Q : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hab : a < b) (ha : Mejna U R L C a) (hb : Mejna U R L C b)
    (hQ : Q = w0 L C * L / R) : b - a = R / L ∧ R / L = w0 L C / Q := by
  have w := (w0_poz hL hC).1
  exact ⟨(pas hU hR hL hC hab ha hb).1, by rw [hQ]; field_simp⟩
example : ∃ a b, b - a = (1 : ℝ) / 1 := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 1) (R := 1) (L := 1) (C := 1) one_pos one_pos one_pos one_pos
  exact ⟨a, b, (n2_sirina one_pos one_pos one_pos one_pos h1 h2 h3 rfl).1⟩
/-- Korak 5: produkt mejnih frekvenc.
trditev: UNI-UMFE-ET2/resonanca#n2-produkt
besedilo: »$\omega_1\omega_2 = s^2 - R^2/(4L^2) = \omega_0^2$, torej $\omega_0 = \sqrt{\omega_1\omega_2}$.« -/
theorem n2_produkt {U R L C a b s : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hab : a < b) (ha : Mejna U R L C a) (hb : Mejna U R L C b)
    (hs : s = √(R ^ 2 / (4 * L ^ 2) + w0 L C ^ 2)) : a * b = s ^ 2 - R ^ 2 / (4 * L ^ 2) ∧ s ^ 2 - R ^ 2 / (4 * L ^ 2) = w0 L C ^ 2 ∧ w0 L C = √(a * b) := by
  have e : s ^ 2 - R ^ 2 / (4 * L ^ 2) = w0 L C ^ 2 := by rw [hs, Real.sq_sqrt (by positivity)]; ring
  exact ⟨by rw [e, (pas hU hR hL hC hab ha hb).2.1], e, (geometrijska_sredina hU hR hL hC hab ha hb).1⟩
example : ∃ a b, w0 1 1 = √(a * b) := by
  obtain ⟨a, b, h1, h2, h3⟩ := mejni_je (U := 1) one_pos one_pos one_pos one_pos
  exact ⟨a, b, (n2_produkt one_pos one_pos one_pos one_pos h1 h2 h3 rfl).2.2⟩
/-- Korak 6: napetost na kondenzatorju je iz C·u_C' = i določena in zaostaja za četrt periode.
trditev: UNI-UMFE-ET2/resonanca#n2-napetost
besedilo: »Pri resonanci je $i = I_p\sin\omega_0 t$, napetost na kondenzatorju zaostaja za $90^\circ$: $u_C = -X_0I_p\cos\omega_0 t$ z $X_0 = \sqrt{L/C}$.« -/
theorem n2_napetost {L C Ip : ℝ} {i uC : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : Nihaj L C Ip i uC) (t : ℝ) :
    uC t = -√(L / C) * Ip * cos (w0 L C * t) ∧ uC t = √(L / C) * (Ip * sin (w0 L C * t - π / 2)) := by
  have k := nihaj_uC hL hC h t
  exact ⟨k, by rw [k, Real.sin_sub_pi_div_two]; ring⟩
example := n2_napetost one_pos one_pos (nihaj_je (L := 1) (C := 1) one_pos one_pos 1) 0
/-- Korak 7: energija ob času t.
trditev: UNI-UMFE-ET2/resonanca#n2-energija
besedilo: »Energija: $\tfrac{1}{2}Li^2 + \tfrac{1}{2}Cu_C^2 = \tfrac{1}{2}LI_p^2\sin^2\omega_0 t + \tfrac{1}{2}C\frac{L}{C}I_p^2\cos^2\omega_0 t = \tfrac{1}{2}LI_p^2$, neodvisno od časa.« -/
theorem n2_energija {L C Ip : ℝ} {i uC : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : Nihaj L C Ip i uC) (t : ℝ) :
    1 / 2 * L * i t ^ 2 + 1 / 2 * C * uC t ^ 2 = 1 / 2 * L * Ip ^ 2 * sin (w0 L C * t) ^ 2 + 1 / 2 * C * (L / C) * Ip ^ 2 * cos (w0 L C * t) ^ 2 ∧
      1 / 2 * L * i t ^ 2 + 1 / 2 * C * uC t ^ 2 = 1 / 2 * L * Ip ^ 2 := by
  refine ⟨?_, nihaj_W hL hC h t⟩
  rw [nihaj_uC hL hC h, h.tok, mul_pow, mul_pow, mul_pow, neg_sq, Real.sq_sqrt (by positivity)]; ring
example := n2_energija one_pos one_pos (nihaj_je (L := 1) (C := 1) one_pos one_pos 1) 0
/-- Korak 8: izgube v periodi in razmerje.
trditev: UNI-UMFE-ET2/resonanca#n2-razmerje
besedilo: »V periodi se porabi $\tfrac{1}{2}RI_p^2 \cdot 2\pi/\omega_0$; razmerje da $2\pi W/W_{izg} = \omega_0 L/R = Q$.« -/
theorem n2_razmerje {R L C Ip : ℝ} {i uC : ℝ → ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hI : Ip ≠ 0) (h : Nihaj L C Ip i uC) :
    ∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2 = 1 / 2 * R * Ip ^ 2 * (2 * π / w0 L C) ∧
      2 * π * (1 / 2 * L * Ip ^ 2) / (∫ t in (0 : ℝ)..2 * π / w0 L C, R * i t ^ 2) = w0 L C * L / R := by
  refine ⟨?_, (povzetek_kvaliteta hR hL hC hI h rfl rfl).symm⟩
  rw [(izpeljava_energije R hL hC h).2.2.2]; ring
example := n2_razmerje (R := 1) one_pos one_pos one_pos one_ne_zero (nihaj_je (L := 1) (C := 1) one_pos one_pos 1)
/-- Odgovor Naloge 2: pasovna širina, geometrijska sredina in Q iz energije (vir pokriva izgube, energija v krogu je stalna).
trditev: UNI-UMFE-ET2/resonanca#n2-odgovor
besedilo: »$B = R/L = \omega_0/Q$, $\omega_0 = \sqrt{\omega_1\omega_2}$« -/
theorem n2_odgovor {U R L C : ℝ} (hU : 0 < U) (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) : ∃ a b, a < b ∧ (∀ ω, Mejna U R L C ω ↔ ω = a ∨ ω = b) ∧
    b - a = R / L ∧ R / L = w0 L C / (w0 L C * L / R) ∧ w0 L C = √(a * b) := by
  obtain ⟨a, b, h, h1, h2, h3, h4, h5⟩ := pasovna_sirina hU hR hL hC rfl
  exact ⟨a, b, h1.trans h2, h, h3, h4, by rw [h5, Real.sqrt_sq (w0_poz hL hC).1.le]⟩
example := n2_odgovor one_pos one_pos one_pos one_pos
/-! ## Uporaba v stroki in koraki s številkami -/
/-- Red harmonske komponente, pri kateri je resonanca: h = ω₀/ω = √(S_k/Q_C) za trifazni moči S_k = 3U²/(ωL) in Q_C = 3ωCU² (R zanemarjen); podatki Primera 3
(230 V, 50 Hz).
trditev: UNI-UMFE-ET2/resonanca#red-harmonika
besedilo: »pogost približek je $h = \sqrt{S_k/Q_C}$ (razmerje kratkostične moči omrežja in moči baterije da red harmonske komponente). V Primeru 3 je $S_k \approx 1\,\mathrm{MVA}$, $Q_C \approx 40\,\mathrm{kvar}$, torej $h \approx 5$« -/
theorem red_harmonika {L C ω U Sk Qc : ℝ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hU : 0 < U) (hS : Sk = 3 * U ^ 2 / (ω * L)) (hQ : Qc = 3 * (ω * C) * U ^ 2) :
    w0 L C / ω = √(Sk / Qc) ∧ (L = 0.0005 → C = 0.00081 → ω = 2 * π * 50 → U = 230 →
      |Sk / 10 ^ 6 - 1| < 0.05 ∧ |Qc / 1000 - 40| < 0.5 ∧ |√(Sk / Qc) - 5| < 0.05) := by
  have e : Sk / Qc = 1 / (L * C) / ω ^ 2 := by rw [hS, hQ]; field_simp
  have k : w0 L C / ω = √(Sk / Qc) := by
    rw [e, ← (w0_poz hL hC).2.2, ← div_pow, Real.sqrt_sq (by have := (w0_poz hL hC).1; positivity)]
  refine ⟨k, fun l c w u => ?_⟩
  have wb : 314.159 ≤ ω ∧ ω ≤ 314.16 := by rw [w]; constructor <;> linarith [mpi.1, mpi.2]
  refine ⟨?_, ?_, ?_⟩
  · rw [hS, l, u]
    exact bl (mdl (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) (mto _) (mmn (by norm_num) (by norm_num) wb (mto (0.0005 : ℝ)))) (mto _))
      (by norm_num) (by norm_num)
  · rw [hQ, c, u]
    exact bl (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) (mto (3 : ℝ)) (mmn (by norm_num) (by norm_num) wb
      (mto (0.00081 : ℝ)))) (mto _)) (mto _)) (by norm_num) (by norm_num)
  · rw [e, l, c, sq]
    exact bl (mkr 4.99 5.01 (mdl (by norm_num) (by norm_num) (mto _) (mmn (by norm_num) (by norm_num) wb wb)) (by norm_num) (by norm_num) (by norm_num))
      (by norm_num) (by norm_num)
example := red_harmonika (L := 1) (C := 1) (ω := 1) (U := 1) one_pos one_pos one_pos one_pos rfl rfl
example := (red_harmonika (L := 0.0005) (C := 0.00081) (ω := 2 * π * 50) (U := 230) (by norm_num) (by norm_num) (by positivity) (by norm_num) rfl rfl).2 rfl rfl rfl rfl
/-- pomozno -/
theorem korak_z {ω X z₁ z₂ : ℝ} (hX : ω * 0.010 - 1 / (ω * 10 ^ (-6 : ℤ)) = X) (h1 : z₁ ^ 2 ≤ 10 ^ 2 + X ^ 2) (h2 : 10 ^ 2 + X ^ 2 ≤ z₂ ^ 2) (h0 : 0 ≤ z₂) :
    z₁ ≤ ‖Zz 10 0.010 (10 ^ (-6 : ℤ)) ω‖ ∧ ‖Zz 10 0.010 (10 ^ (-6 : ℤ)) ω‖ ≤ z₂ := by
  rw [Zz_norm, hX]; exact mkr _ _ (mto _) h1 h0 h2
/-- ω = 5000: reaktanci, |Z| = √(10² + 150²) in tok.
trditev: UNI-UMFE-ET2/resonanca#korak-5000
besedilo: »Pri $\omega = 5000\,\mathrm{s^{-1}}$: $X_L = 50\,\Omega$, $X_C = 200\,\Omega$, $X = -150\,\Omega$. $|Z| = \sqrt{10^2 + 150^2}\,\Omega \approx 150{,}3\,\Omega$, tok $I \approx 33\,\mathrm{mA}$.« -/
theorem korak_5000 : (5000 : ℝ) * 0.010 = 50 ∧ 1 / (5000 * 10 ^ (-6 : ℤ)) = (200 : ℝ) ∧ (50 : ℝ) - 200 = -150 ∧
    ‖Zz 10 0.010 (10 ^ (-6 : ℤ)) 5000‖ = √(10 ^ 2 + 150 ^ 2) ∧ |‖Zz 10 0.010 (10 ^ (-6 : ℤ)) 5000‖ - 150.3| < 0.05 ∧
      |tok 5 10 0.010 (10 ^ (-6 : ℤ)) 5000 * 1000 - 33| < 0.5 := by
  have x : (5000 : ℝ) * 0.010 - 1 / (5000 * 10 ^ (-6 : ℤ)) = -150 := by norm_num
  have z := korak_z (z₁ := 150.3) (z₂ := 150.34) x (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by rw [Zz_norm, x, neg_sq], bl z (by norm_num) (by norm_num), ?_⟩
  exact bl (mmn (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) (mto (5 : ℝ)) z) (mto (1000 : ℝ))) (by norm_num) (by norm_num)
/-- ω = 9500: tik nad spodnjo mejno frekvenco (tok 0,35 je pri mejni 0,5/√2 = 0,354).
trditev: UNI-UMFE-ET2/resonanca#korak-9500
besedilo: »Pri $\omega = 9500\,\mathrm{s^{-1}}$: $X_L = 95\,\Omega$, $X_C \approx 105{,}3\,\Omega$, $X \approx -10{,}3\,\Omega$. $|Z| \approx 14{,}3\,\Omega$, tok okoli $0{,}35\,\mathrm{A}$, skoraj mejna frekvenca.« -/
theorem korak_9500 : (9500 : ℝ) * 0.010 = 95 ∧ |1 / (9500 * 10 ^ (-6 : ℤ)) - (105.3 : ℝ)| < 0.05 ∧ |95 - 1 / (9500 * 10 ^ (-6 : ℤ)) - (-10.3 : ℝ)| < 0.05 ∧
    |‖Zz 10 0.010 (10 ^ (-6 : ℤ)) 9500‖ - 14.3| < 0.05 ∧ |tok 5 10 0.010 (10 ^ (-6 : ℤ)) 9500 - 0.35| < 0.005 ∧ |0.5 / √2 - (0.35 : ℝ)| < 0.005 := by
  have x : (9500 : ℝ) * 0.010 - 1 / (9500 * 10 ^ (-6 : ℤ)) = -195 / 19 := by norm_num
  have z := korak_z (z₁ := 14.31) (z₂ := 14.33) x (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], bl z (by norm_num) (by norm_num), ?_, ?_⟩
  · exact bl (mdl (by norm_num) (by norm_num) (mto (5 : ℝ)) z) (by norm_num) (by norm_num)
  · exact bl (mdl (by norm_num) (by norm_num) (mto (0.5 : ℝ)) (mkr 1.414 1.415 (mto _) (by norm_num) (by norm_num) (by norm_num))) (by norm_num) (by norm_num)
/-- ω = 10 000: resonanca.
trditev: UNI-UMFE-ET2/resonanca#korak-10000
besedilo: »Pri $\omega = 10\,000\,\mathrm{s^{-1}}$: $X = 0$, $|Z| = 10\,\Omega$, tok $0{,}50\,\mathrm{A}$.« -/
theorem korak_10000 : (10000 : ℝ) * 0.010 - 1 / (10000 * 10 ^ (-6 : ℤ)) = 0 ∧ ‖Zz 10 0.010 (10 ^ (-6 : ℤ)) 10000‖ = 10 ∧ tok 5 10 0.010 (10 ^ (-6 : ℤ)) 10000 = 0.5 := by
  have x : (10000 : ℝ) * 0.010 - 1 / (10000 * 10 ^ (-6 : ℤ)) = 0 := by norm_num
  have z : ‖Zz 10 0.010 (10 ^ (-6 : ℤ)) 10000‖ = 10 := by
    rw [Zz_norm, x, show (10 : ℝ) ^ 2 + 0 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨x, z, by rw [tok, z]; norm_num⟩
/-- ω = 20 000: reaktanci sta zamenjani, tok je enak kot pri 5000.
trditev: UNI-UMFE-ET2/resonanca#korak-20000
besedilo: »Pri $\omega = 20\,000\,\mathrm{s^{-1}}$: $X_L = 200\,\Omega$, $X_C = 50\,\Omega$, $X = 150\,\Omega$, spet $33\,\mathrm{mA}$.« -/
theorem korak_20000 : (20000 : ℝ) * 0.010 = 200 ∧ 1 / (20000 * 10 ^ (-6 : ℤ)) = (50 : ℝ) ∧ (200 : ℝ) - 50 = 150 ∧
    tok 5 10 0.010 (10 ^ (-6 : ℤ)) 20000 = tok 5 10 0.010 (10 ^ (-6 : ℤ)) 5000 ∧ |tok 5 10 0.010 (10 ^ (-6 : ℤ)) 20000 * 1000 - 33| < 0.5 := by
  have e : tok 5 10 0.010 (10 ^ (-6 : ℤ)) 20000 = tok 5 10 0.010 (10 ^ (-6 : ℤ)) 5000 := by
    rw [tok, tok, Zz_norm, Zz_norm]; norm_num
  exact ⟨by norm_num, by norm_num, by norm_num, e, by rw [e]; exact korak_5000.2.2.2.2.2⟩
/-- Simetrija v logaritemski skali: tok je enak pri k·ω₀ in ω₀/k za vsak k > 0, produkt frekvenc je ω₀².
trditev: UNI-UMFE-ET2/resonanca#simetrija
besedilo: »Opazi: pri $\omega_0/2$ in $2\omega_0$ je tok enak, ker je krivulja simetrična v logaritemski skali; to je druga oblika izreka $\omega_1\omega_2 = \omega_0^2$.« -/
theorem simetrija {L C k : ℝ} (U R : ℝ) (hL : 0 < L) (hC : 0 < C) (hk : 0 < k) : tok U R L C (w0 L C / 2) = tok U R L C (2 * w0 L C) ∧
    tok U R L C (w0 L C / k) = tok U R L C (k * w0 L C) ∧ w0 L C / k * (k * w0 L C) = w0 L C ^ 2 := by
  have p := w0_poz hL hC
  have x := X0 hL hC
  have g : ∀ k : ℝ, 0 < k → tok U R L C (w0 L C / k) = tok U R L C (k * w0 L C) := fun k hk => by
    have a : w0 L C / k * L - 1 / (w0 L C / k * C) = √(L / C) * (1 / k - k) := by
      rw [show w0 L C / k * L = w0 L C * L / k by ring, show 1 / (w0 L C / k * C) = k * (1 / (w0 L C * C)) by have := p.1; field_simp, x.1, x.2]; ring
    have b : k * w0 L C * L - 1 / (k * w0 L C * C) = -(√(L / C) * (1 / k - k)) := by
      rw [show k * w0 L C * L = k * (w0 L C * L) by ring, show 1 / (k * w0 L C * C) = 1 / (w0 L C * C) / k by have := p.1; field_simp, x.1, x.2]; ring
    rw [tok, tok, Zz_norm, Zz_norm, a, b, neg_sq]
  exact ⟨g 2 two_pos, g k hk, by field_simp⟩
example := simetrija 1 1 one_pos one_pos two_pos
/-! ## Preveri se -/
/-- Kviz: pri enakih ω₀ in R ima večja L večjo kvaliteto in ožji pas.
trditev: UNI-UMFE-ET2/resonanca#kviz-pas
besedilo: »Večja $L$ pri enaki $\omega_0$ pomeni večjo $Q = \omega_0 L/R$ in ožji pas $B = R/L$.« -/
theorem kviz_pas {R L L' C C' : ℝ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hw : w0 L C = w0 L' C') (hl : L < L') :
    w0 L C * L / R < w0 L' C' * L' / R ∧ R / L' < R / L := by
  have p := (w0_poz hL hC).1
  exact ⟨by rw [← hw]; exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hl p) hR, div_lt_div_of_pos_left hR hL hl⟩
example := kviz_pas (R := 1) (L := 1) (L' := 2) (C := 2) (C' := 1) one_pos one_pos two_pos (by unfold w0; norm_num) one_lt_two
/-- Kviz: mejni frekvenci treh krogov z enakima ω₀ in R; pas 1000·R, 100·R, 10·R pri 1, 10, 100 mH.
trditev: UNI-UMFE-ET2/resonanca#kviz-pas-odgovor
besedilo: »$B = R/L$: pri enakem $R$ ima največja $L$ najožji pas.« -/
theorem kviz_pas_odgovor {U R C₁ C₂ C₃ a₁ b₁ a₂ b₂ a₃ b₃ : ℝ} (hU : 0 < U) (hR : 0 < R) (h1 : 0 < C₁) (h2 : 0 < C₂) (h3 : 0 < C₃)
    (l1 : a₁ < b₁) (l2 : a₂ < b₂) (l3 : a₃ < b₃) (ha1 : Mejna U R 0.001 C₁ a₁) (hb1 : Mejna U R 0.001 C₁ b₁) (ha2 : Mejna U R 0.01 C₂ a₂) (hb2 : Mejna U R 0.01 C₂ b₂)
    (ha3 : Mejna U R 0.1 C₃ a₃) (hb3 : Mejna U R 0.1 C₃ b₃) : b₃ - a₃ = R / 0.1 ∧ b₃ - a₃ < b₂ - a₂ ∧ b₂ - a₂ < b₁ - a₁ := by
  rw [(pas hU hR (by norm_num) h1 l1 ha1 hb1).1, (pas hU hR (by norm_num) h2 l2 ha2 hb2).1, (pas hU hR (by norm_num) h3 l3 ha3 hb3).1]
  exact ⟨rfl, div_lt_div_of_pos_left hR (by norm_num) (by norm_num), div_lt_div_of_pos_left hR (by norm_num) (by norm_num)⟩
example : ∃ a b : ℝ, b - a = 1 / 0.1 := by
  obtain ⟨a₁, b₁, x1, x2, x3⟩ := mejni_je (U := 1) (R := 1) (L := 0.001) (C := 1) one_pos one_pos (by norm_num) one_pos
  obtain ⟨a₂, b₂, y1, y2, y3⟩ := mejni_je (U := 1) (R := 1) (L := 0.01) (C := 0.1) one_pos one_pos (by norm_num) (by norm_num)
  obtain ⟨a₃, b₃, z1, z2, z3⟩ := mejni_je (U := 1) (R := 1) (L := 0.1) (C := 0.01) one_pos one_pos (by norm_num) (by norm_num)
  exact ⟨a₃, b₃, (kviz_pas_odgovor one_pos one_pos one_pos (by norm_num) (by norm_num) x1 y1 z1 x2 x3 y2 y3 z2 z3).1⟩
/-- pomozno -/
theorem w0_k {L C : ℝ} (hL : 0 < L) (hC : 0 < C) {k : ℝ} (hk : 0 < k) : w0 L (k ^ 2 * C) = w0 L C / k := by
  unfold w0
  rw [show L * (k ^ 2 * C) = k ^ 2 * (L * C) by ring, Real.sqrt_mul (by positivity), Real.sqrt_sq hk.le]; field_simp
/-- Kviz: četrtina C da faktor √4 = 2, ne 4.
trditev: UNI-UMFE-ET2/resonanca#kviz-cetrtina
besedilo: »Odvisnost je s korenom: četrtina $C$ da $\sqrt{4} = 2$.« -/
theorem kviz_cetrtina {L C : ℝ} (hL : 0 < L) (hC : 0 < C) : w0 L (C / 4) / w0 L C = √4 ∧ √4 = (2 : ℝ) ∧ w0 L (C / 4) ≠ 4 * w0 L C := by
  have s : √4 = (2 : ℝ) := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have p := (w0_poz hL hC).1
  have e : w0 L (C / 4) = 2 * w0 L C := by
    rw [show C / 4 = (1 / 2) ^ 2 * C by ring, w0_k hL hC (by norm_num)]; ring
  exact ⟨by rw [e, s]; field_simp, s, fun h => by linarith⟩
example := kviz_cetrtina one_pos one_pos
/-- Kviz: odgovor, frekvenca se podvoji.
trditev: UNI-UMFE-ET2/resonanca#kviz-podvoji
besedilo: »$\omega_0 = 1/\sqrt{LC}$; $C \to C/4$ da $\omega_0 \to 2\omega_0$.« -/
theorem kviz_podvoji {L C : ℝ} (hL : 0 < L) (hC : 0 < C) : w0 L C = 1 / √(L * C) ∧ w0 L (C / 4) = 2 * w0 L C :=
  ⟨rfl, by rw [show C / 4 = (1 / 2) ^ 2 * C by ring, w0_k hL hC (by norm_num)]; ring⟩
example := kviz_podvoji one_pos one_pos
/-- pomozno -/
theorem k_X : 1581.1 ≤ √(0.05 / (2 * 10 ^ (-8 : ℤ))) ∧ √(0.05 / (2 * 10 ^ (-8 : ℤ))) ≤ 1581.2 := mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- Kviz: X₀ ≈ 1581 še ni kvaliteta, manjka deljenje z R.
trditev: UNI-UMFE-ET2/resonanca#kviz-pozabljen-r
besedilo: »Vzel si $X_0 = \sqrt{L/C} \approx 1581\,\Omega$, a pozabil deliti z $R$.« -/
theorem kviz_pozabljen : |√(0.05 / (2 * 10 ^ (-8 : ℤ))) - 1581| < 0.5 ∧ √(0.05 / (2 * 10 ^ (-8 : ℤ))) ≠ w0 0.05 (2 * 10 ^ (-8 : ℤ)) * 0.05 / 25 := by
  have x := k_X
  refine ⟨bl x (by norm_num) (by norm_num), ?_⟩
  rw [(X0 (by norm_num) (by norm_num)).1]; intro h; linarith [x.1]
/-- Kviz: kvaliteta kroga.
trditev: UNI-UMFE-ET2/resonanca#kviz-kvaliteta
besedilo: »$X_0 = \sqrt{0{,}05/(2 \cdot 10^{-8})}\,\Omega \approx 1581\,\Omega$, $Q = 1581/25 \approx 63$.« -/
theorem kviz_kvaliteta : |√(0.05 / (2 * 10 ^ (-8 : ℤ))) - 1581| < 0.5 ∧ |w0 0.05 (2 * 10 ^ (-8 : ℤ)) * 0.05 / 25 - 63| < 0.5 ∧ |1581 / 25 - (63 : ℝ)| < 0.5 := by
  refine ⟨kviz_pozabljen.1, ?_, by norm_num [abs_lt]⟩
  rw [(X0 (by norm_num) (by norm_num)).1]
  exact bl (mdl (by norm_num) (by norm_num) k_X (mto (25 : ℝ))) (by norm_num) (by norm_num)
/-- Kviz: napetost na kondenzatorju pri viru 2,0 V.
trditev: UNI-UMFE-ET2/resonanca#kviz-kondenzator
besedilo: »$U_C = QU \approx 63 \cdot 2{,}0\,\mathrm{V} \approx 126\,\mathrm{V}$.« -/
theorem kviz_kondenzator {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 2) (h : Zaporedni 25 0.05 (2 * 10 ^ (-8 : ℤ)) (w0 0.05 (2 * 10 ^ (-8 : ℤ))) U Ik UR UL UC) :
    ‖UC‖ = w0 0.05 (2 * 10 ^ (-8 : ℤ)) * 0.05 / 25 * ‖U‖ ∧ |‖UC‖ - 126| < 0.5 ∧ (63 : ℝ) * 2.0 = 126 := by
  have k := (napetosti_qu (by norm_num) (by norm_num) (by norm_num) h).2.2.1
  refine ⟨k, ?_, by norm_num⟩
  rw [k, hU, (X0 (by norm_num) (by norm_num)).1]
  exact bl (mmn (by norm_num) (by norm_num) (mdl (by norm_num) (by norm_num) k_X (mto (25 : ℝ))) (mto (2 : ℝ))) (by norm_num) (by norm_num)
example := kviz_kondenzator (U := 2) (by simp) (zap_je (by norm_num) (w0_poz (by norm_num) (by norm_num)).1 _ (by norm_num))

end Evklid.Lekcije.UNI_UMFE_ET2.Resonanca
