/-
vir: content/lessons/MAT-SS-3/mesane-naloge-3-letnika.md
sha256: 96399efe766468b38c4dde408c25a3491ec62c08191536917287074b6dd7793e
Model: ravnina je `EuclideanSpace ℝ (Fin 2)` (točka `P2 x y`), prostor `P3 x y z`, kot med vektorjema Mathlibov
  `InnerProductGeometry.angle`, očrtani krog `Affine.Simplex.circumradius`, ploščina trikotnika `Affine.Simplex.volume`
  (v `ploscina_sin` ½|ad − bc|). Prostornina je mera: pekač [x, 30 − x]² × [0, x]; `telo B v` je stožec ali piramida s konico
  v izhodišču in osnovno ploskvijo B v višini v (dokazano V = S·v/3); kozarec r, v in sok do višine h sta taki telesi (enote
  cm, cm³ izpuščene); piramida v nalogi 3 c) je obrnjena z vrhom navzdol. Premica se krožnice dotika, če ima z njo natanko
  eno skupno točko (premice y = kx + n; navpične x = c niso zajete). Hornerjeva vrsta je seznam delnih vsot s·a + c. Rešitve
  enačb in neenačb so ↔ (cela množica), zaokrožene vrednosti |x − vrednost| < pol enote zadnjega mesta (kot v stopinjah
  · 180/π; π med 3,141592 in 3,141593). »Top kot« je kot, večji od 90° (tudi 180° pri nasprotnih vektorjih).
Ni v Leanu: simulacija in graf (risba); uvod, navodila (postopek 1, 2, 4, 5, »reši sam«), besedila nalog, vprašanja, ponujeni
  odgovori in točkovanje; Primer 2 kot vprašanje in definicija polinoma p v nalogi 2 (podatek).
Lean: x/0 = 0 (zato ima neenačba (x + 6)/x > x pogoj x ≠ 0 vgrajen: pri x = 0 je leva stran 0 in 0 > 0 ne
velja), √ negativnega je 0, `rpow` za tretji koren pozitivnega števila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.MesaneNaloge3Letnika

open Real InnerProductGeometry EuclideanGeometry

/-! ## Numerično orodje: meje za sin in cos na [0, 1] -/

open Complex Finset in
/-- Taylorjev polinom za cos in sin do x⁸ z ostankom (iz `Complex.exp_bound`, n = 9).
pomozno -/
theorem sc_bound (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)| ≤ |x|^9 * (10 / (362880 * 9)) ∧
    |Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)| ≤ |x|^9 * (10 / (362880 * 9)) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * I) (n := 9) (by simpa using hx) (by norm_num)
  have hI3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  have hfac : ((Nat.succ 9 : ℕ) : ℝ) * ((Nat.factorial 9 : ℕ) * (9:ℕ) : ℝ)⁻¹ = 10 / (362880 * 9) := by
    norm_num [Nat.factorial]
  have hz : cexp ((x:ℂ) * I) - ∑ m ∈ range 9, ((x:ℂ) * I) ^ m / (m.factorial : ℂ) =
      (((Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)) : ℝ) : ℂ) +
      (((Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)) : ℝ) : ℂ) * I := by
    rw [exp_mul_I]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, mul_pow]
    push_cast; ring_nf; simp only [I_sq, hI3]; ring_nf
  rw [show ‖(x:ℂ) * I‖ = |x| by simp, hfac, hz] at hb
  have h1 := (Complex.abs_re_le_norm _).trans hb; have h2 := (Complex.abs_im_le_norm _).trans hb
  simp only [add_re, add_im, ofReal_re, mul_re, mul_im, I_re, I_im, ofReal_im, mul_zero, mul_one, sub_zero, zero_add,
    add_zero] at h1 h2
  exact ⟨h1, h2⟩

/-- Spodnja meja za sin. -/
@[expose] noncomputable def sSp (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 - x^9/326592
/-- Zgornja meja za sin. -/
@[expose] noncomputable def sZg (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 + x^9/326592
/-- Spodnja meja za cos. -/
@[expose] noncomputable def cSp (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 - x^9/326592
/-- Zgornja meja za cos. -/
@[expose] noncomputable def cZg (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 + x^9/326592
/-- Meje sSp ≤ sin ≤ sZg, cSp ≤ cos ≤ cZg na [0, 1].
pomozno -/
theorem meje (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    sSp x ≤ sin x ∧ sin x ≤ sZg x ∧ cSp x ≤ cos x ∧ cos x ≤ cZg x := by
  have hx : |x| = x := abs_of_nonneg h0; obtain ⟨hc, hs⟩ := sc_bound x (by rw [hx]; exact h1)
  rw [hx, abs_le] at hc hs; unfold sSp sZg cSp cZg; refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [hc.1, hc.2, hs.1, hs.2]
/-- Kot v stopinjah iz arcsin: če je y₁ ≤ y ≤ y₂ in sZg a ≤ y₁, y₂ < sSp b za točki a, b tik ob
(D ∓ e)·π/180, je |arcsin y · 180/π − D| < e.
pomozno -/
theorem arcsin_stopinje {y D e y₁ y₂ : ℝ} (a b : ℝ) (hDe : 0 < D - e)
    (ha : (D - e) * 3.141593 / 180 ≤ a) (hb : b ≤ (D + e) * 3.141592 / 180) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) (hy1 : y ≤ 1)
    (hna : sZg a ≤ y₁) (hnb : y₂ < sSp b) : |arcsin y * 180 / π - D| < e := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have ha0 : 0 ≤ a := by nlinarith
  have hma := meje a ha0 ha1; have hmb := meje b hb0 hb1; have hya : sin a ≤ y := by linarith [hma.2.1]
  have hyb : y < sin b := by linarith [hmb.1]
  have hym : -1 ≤ y := le_trans (neg_one_le_sin a) hya
  have h1 : a ≤ arcsin y := (le_arcsin_iff_sin_le ⟨by linarith, by linarith⟩ ⟨hym, hy1⟩).2 hya
  have h2 : arcsin y < b := (arcsin_lt_iff_lt_sin ⟨hym, hy1⟩ ⟨by linarith, by linarith⟩).2 hyb
  have hpi : 0 < π := pi_pos; rw [abs_sub_lt_iff]; constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · rw [sub_lt_comm, lt_div_iff₀ hpi]; nlinarith

/-- Predpostavke orodij `sc_bound` in `meje` se dajo izpolniti (x = 1/2). Predpostavke `arcsin_stopinje` so
izpolnjene ob vsaki uporabi spodaj (npr. pri kotu 35,26°). -/
example : |(1 / 2 : ℝ)| ≤ 1 ∧ (0 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ 1 := by norm_num [abs_of_pos]
/-- Meje za √2.
pomozno -/
theorem sqrt2_meje : (1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za √3.
pomozno -/
theorem sqrt3_meje : (1.73205080 : ℝ) < √3 ∧ √3 < 1.73205081 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Produkt (x − a)(x − b) je 0 natanko pri x = a ali x = b.
pomozno -/
theorem nic_produkt (x a b : ℝ) : (x - a) * (x - b) = 0 ↔ x = a ∨ x = b := by rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-! ## Model ravnine -/

/-- Ravnina ℝ². -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-- Točka (vektor) s koordinatama (x, y). -/
@[expose] noncomputable def P2 (x y : ℝ) : R2 := !₂[x, y]
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
@[simp] theorem P2_0 (x y : ℝ) : P2 x y 0 = x := rfl
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
@[simp] theorem P2_1 (x y : ℝ) : P2 x y 1 = y := rfl
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem inner_P2 (a b c d : ℝ) : inner ℝ (P2 a b) (P2 c d) = a * c + b * d := by
  simp [P2, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]; ring
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem norm_P2 (a b : ℝ) : ‖P2 a b‖ = √(a ^ 2 + b ^ 2) := by rw [EuclideanSpace.norm_eq]; simp [P2, Fin.sum_univ_two]
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem P2_sub (a b c d : ℝ) : P2 a b - P2 c d = P2 (a - c) (b - d) := by ext i; fin_cases i <;> simp [P2]
/-- Vektor (x, y) ni ničelni, če je katera od koordinat neničelna.
pomozno -/
theorem P2_ne {x y : ℝ} (h : x ≠ 0 ∨ y ≠ 0) : P2 x y ≠ 0 := by
  intro e; have e0 := congrFun (congrArg (⇑) e) 0; have e1 := congrFun (congrArg (⇑) e) 1; simp at e0 e1; tauto
/-- Točka (x, y) leži na krožnici s središčem (p, q) in polmerom r ≥ 0 natanko pri (x − p)² + (y − q)² = r².
pomozno -/
theorem na_kroznici (x y p q r : ℝ) (hr : 0 ≤ r) :
    P2 x y ∈ Metric.sphere (P2 p q) r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 := by
  rw [Metric.mem_sphere, dist_eq_norm, P2_sub, norm_P2, Real.sqrt_eq_iff_mul_self_eq (by positivity) hr]
  constructor <;> intro h <;> linarith

/-! ## Telesa: prizma, valj, piramida, stožec kot množice v ℝ × F -/

/-- Telo s konico v izhodišču in osnovno ploskvijo B v višini v (stožec, piramida): točka (z, p) z višino
0 < z ≤ v, katere žarek iz konice zadene osnovno ploskev, (v/z)·p ∈ B. -/
@[expose] def telo {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (B : Set F) (v : ℝ) : Set (ℝ × F) :=
  {q | q.1 ∈ Set.Ioc 0 v ∧ (v / q.1) • q.2 ∈ B}

open MeasureTheory Set in
/-- Prostornina stožca ali piramide je S·v/3 (S ploščina osnovne ploskve, v višina): seštejemo ploščine presekov.
pomozno -/
theorem prostornina_telesa {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [MeasureSpace F] [BorelSpace F] [(volume : Measure F).IsAddHaarMeasure] (hF : Module.finrank ℝ F = 2)
    (B : Set F) (hB : MeasurableSet B) (v : ℝ) (hv : 0 < v) :
    volume (telo B v) = volume B * ENNReal.ofReal (v / 3) := by
  have hK : MeasurableSet (telo B v) := by
    refine (measurable_fst measurableSet_Ioc).inter (hB.preimage ?_)
    exact (measurable_const.div measurable_fst).smul measurable_snd
  rw [Measure.volume_eq_prod, Measure.prod_apply hK]
  have hs : ∀ z : ℝ, volume (Prod.mk z ⁻¹' telo B v) =
      (Ioc 0 v).indicator (fun z => ENNReal.ofReal ((z / v) ^ 2) * volume B) z := by
    intro z
    by_cases hz : z ∈ Ioc 0 v
    · have : Prod.mk z ⁻¹' telo B v = ((v / z) • ·) ⁻¹' B := by ext p; simp [telo, hz.1, hz.2]
      rw [indicator_of_mem hz, this, Measure.addHaar_preimage_smul _ (div_pos hv hz.1).ne', hF,
        abs_of_nonneg (by have := hz.1; positivity), ← inv_pow, inv_div]
    · rw [indicator_of_notMem hz]
      have : Prod.mk z ⁻¹' telo B v = ∅ := by
        ext p; simp only [telo, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]; exact fun h => hz h.1
      rw [this, measure_empty]
  simp_rw [hs]
  rw [lintegral_indicator measurableSet_Ioc, lintegral_mul_const _ (by fun_prop), mul_comm]
  congr 1; rw [← ofReal_integral_eq_lintegral_ofReal]
  · rw [← intervalIntegral.integral_of_le hv.le]
    have : ∫ z in (0:ℝ)..v, (z / v) ^ 2 = v / 3 := by
      simp only [div_pow, intervalIntegral.integral_div, integral_pow]; field_simp; ring
    rw [this]
  · exact (by fun_prop : Continuous fun z : ℝ => (z / v) ^ 2).integrableOn_Icc.mono_set Ioc_subset_Icc_self
  · exact Filter.Eventually.of_forall fun z => sq_nonneg _

/-- Stožec s konico v izhodišču, polmerom roba r in višino v (kozarec); vodoravna ravnina je ℂ. -/
@[expose] noncomputable def kozarec (r v : ℝ) : Set (ℝ × ℂ) := telo (Metric.closedBall 0 r) v

/-- Sok v kozarcu (r, v), natočen do višine h nad konico. -/
@[expose] noncomputable def sok (r v h : ℝ) : Set (ℝ × ℂ) := {q | q ∈ kozarec r v ∧ q.1 ≤ h}

/-- Prostornina telesa. -/
@[expose] noncomputable def prost (K : Set (ℝ × ℂ)) : ℝ := (MeasureTheory.volume K).toReal
/-- Prostornina stožca πr²v/3.
pomozno -/
theorem prost_kozarca (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) : prost (kozarec r v) = π * r ^ 2 * v / 3 := by
  rw [prost, kozarec, prostornina_telesa Complex.finrank_real_complex _ measurableSet_closedBall v hv,
    Complex.volume_closedBall, ENNReal.toReal_mul, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]
  simp; ring
/-- Sok v stožcu je manjši stožec s polmerom gladine (r/v)·h.
pomozno -/
theorem sok_stozec (r v h : ℝ) (h0 : 0 < h) (hv : h ≤ v) : sok r v h = kozarec (r / v * h) h := by
  have hv0 : 0 < v := h0.trans_le hv; ext ⟨z, p⟩
  simp only [sok, kozarec, telo, Set.mem_ofPred_eq, Set.mem_Ioc, mem_closedBall_zero_iff, norm_smul, norm_div,
    Real.norm_eq_abs]
  constructor
  · rintro ⟨⟨⟨hz, -⟩, hp⟩, hh⟩; refine ⟨⟨hz, hh⟩, ?_⟩
    rw [abs_of_pos hv0, abs_of_pos hz, div_mul_eq_mul_div, div_le_iff₀ hz] at hp
    rw [abs_of_pos h0, abs_of_pos hz, div_mul_eq_mul_div, div_le_iff₀ hz, show r / v * h * z = r * z * h / v by ring,
      le_div_iff₀ hv0]
    nlinarith
  · rintro ⟨⟨hz, hh⟩, hp⟩; refine ⟨⟨⟨hz, hh.trans hv⟩, ?_⟩, hh⟩
    rw [abs_of_pos h0, abs_of_pos hz, div_mul_eq_mul_div, div_le_iff₀ hz, show r / v * h * z = r * z / v * h by ring,
      mul_comm h] at hp
    have := le_of_mul_le_mul_right hp h0; rw [le_div_iff₀ hv0] at this
    rw [abs_of_pos hv0, abs_of_pos hz, div_mul_eq_mul_div, div_le_iff₀ hz]; linarith
/-- Prostornina soka v kozarcu r = 4, v = 12 do višine h je πh³/27.
pomozno -/
theorem prost_soka (h : ℝ) (h0 : 0 < h) (h12 : h ≤ 12) : prost (sok 4 12 h) = π * h ^ 3 / 27 := by
  rw [sok_stozec 4 12 h h0 h12, prost_kozarca _ _ (by positivity) h0]; ring

/-! ## Razlaga: pekač -/

/-- Prostornina pekača V(x) = x(30 − 2x)². -/
@[expose] def V (x : ℝ) : ℝ := x * (30 - 2 * x) ^ 2

/-- Razlaga, tabela: a = 30 − 2x in V(1) = 784, V(2) = 1352, V(5) = 2000, V(10) = 1000, V(14) = 56.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tabela
besedilo: »| $1$ | $28$ | $784$ | | $2$ | $26$ | $1352$ | | $5$ | $20$ | $2000$ | | $10$ | $10$ | $1000$ | | $14$ | $2$ | $56$ |« -/
theorem tabela :
    (30 : ℝ) - 2 * 1 = 28 ∧ V 1 = 784 ∧ (30 : ℝ) - 2 * 2 = 26 ∧ V 2 = 1352 ∧ (30 : ℝ) - 2 * 5 = 20 ∧
    V 5 = 2000 ∧ (30 : ℝ) - 2 * 10 = 10 ∧ V 10 = 1000 ∧ (30 : ℝ) - 2 * 14 = 2 ∧ V 14 = 56 := by
  norm_num [V]

/-- Razlaga (poskusi): po izrezu kvadratkov s stranico x ostane od roba pločevine [0, 30] odsek [x, 30 − x], dno je
kvadrat s stranico 30 − 2x (dolžina in ploščina kot meri).
trditev: MAT-SS-3/mesane-naloge-3-letnika#dno-pekaca
besedilo: »Pekač ima višino $x$, dno pa je kvadrat s stranico $a = 30 - 2x$ (z vsake strani odrežeš $x$).« -/
theorem dno_pekaca (x : ℝ) (_h0 : 0 < x) (h15 : x < 15) :
    (MeasureTheory.volume (Set.Icc x (30 - x))).toReal = 30 - 2 * x ∧
    (MeasureTheory.volume (Set.Icc x (30 - x) ×ˢ Set.Icc x (30 - x))).toReal = (30 - 2 * x) ^ 2 := by
  have h : (MeasureTheory.volume (Set.Icc x (30 - x))).toReal = 30 - 2 * x := by
    rw [Real.volume_Icc, ENNReal.toReal_ofReal (by linarith)]; ring
  exact ⟨h, by rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul, h]; ring⟩
/-- Predpostavki trditve `dno_pekaca` se dasta izpolniti (x = 2). -/
example := dno_pekaca 2 (by norm_num) (by norm_num)

/-- Pekač kot telo: dno [x, 30 − x]², višina x. -/
@[expose] def pekacTelo (x : ℝ) : Set (Fin 3 → ℝ) := Set.Icc ![x, x, 0] ![30 - x, 30 - x, x]

/-- Razlaga (premisli), Preveri se (3): pri x = 15 je stranica dna 0, pri x > 15 negativna; dno je dolžina
(30 − 2x > 0) in x > 0 natanko pri 0 < x < 15.
trditev: MAT-SS-3/mesane-naloge-3-letnika#omejitev
besedilo: »Pri $x = 15$ je stranica dna $30 - 30 = 0$, pri večjem $x$ bi bila negativna. Zato pride v poštev le $0 < x < 15$.« -/
theorem omejitev (x : ℝ) : (30 : ℝ) - 2 * 15 = 0 ∧ (15 < x → 30 - 2 * x < 0) ∧
    (0 < x ∧ 0 < 30 - 2 * x ↔ 0 < x ∧ x < 15) := by
  refine ⟨by norm_num, fun h => by linarith, ⟨fun ⟨h1, h2⟩ => ⟨h1, by linarith⟩, fun ⟨h1, h2⟩ => ⟨h1, by linarith⟩⟩⟩
/-- Predpostavka trditve `omejitev` se da izpolniti (x = 18,66). -/
example := (omejitev 18.66).2.1 (by norm_num)

/-- Razlaga: prostornina na (0, 15) najprej raste (na (0, 5]), nato pada (na [5, 15)).
trditev: MAT-SS-3/mesane-naloge-3-letnika#raste-pada
besedilo: »Prostornina najprej raste, nato pada.« -/
theorem raste_pada : StrictMonoOn V (Set.Ioc 0 5) ∧ StrictAntiOn V (Set.Ico 5 15) := by
  constructor <;> rintro x ⟨hx1, hx2⟩ y ⟨hy1, hy2⟩ hxy <;> simp only [V]
  · have : 0 < 4 * (x ^ 2 + x * y + y ^ 2) - 120 * (x + y) + 900 := by
      nlinarith [mul_pos (sub_pos.2 hxy) (sub_pos.2 hxy), mul_nonneg (sub_nonneg.2 hx2) (sub_nonneg.2 hy2)]
    nlinarith [mul_pos (sub_pos.2 hxy) this]
  · have : 0 < -(4 * (x ^ 2 + x * y + y ^ 2) - 120 * (x + y) + 900) := by
      nlinarith [mul_pos (sub_pos.2 hxy) (sub_pos.2 hxy), mul_nonneg (sub_nonneg.2 hx1) (sub_nonneg.2 hy1),
        mul_pos (sub_pos.2 hx2) (sub_pos.2 hy2)]
    nlinarith [mul_pos (sub_pos.2 hxy) this]

/-- Razlaga: V(x) = 1000 ⇔ 4x³ − 120x² + 900x − 1000 = 0 ⇔ x³ − 30x² + 225x − 250 = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#enacba-pekaca
besedilo: »Pogoj $V(x) = 1000$ je enačba tretje stopnje. Ko izraz zmnožimo in vse prenesemo na levo, dobimo $4x^3 - 120x^2 + 900x - 1000 = 0$. Delimo s $4$ in dobimo $$x^3 - 30x^2 + 225x - 250 = 0$$« -/
theorem enacba_pekaca (x : ℝ) :
    (V x = 1000 ↔ 4 * x ^ 3 - 120 * x ^ 2 + 900 * x - 1000 = 0) ∧
    (4 * x ^ 3 - 120 * x ^ 2 + 900 * x - 1000 = 0 ↔ x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = 0) := by
  simp only [V]
  constructor <;> constructor <;> intro h <;> linarith

/-- Razlaga: prostornina pekača (mera telesa) je V(x) = x(30 − 2x)² za 0 < x < 15; V(x) = 1000 ⇔
4x³ − 120x² + 900x − 1000 = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#prostornina-pekaca
besedilo: »Splošno je prostornina $V(x) = x(30 - 2x)^2$ za $0 < x < 15$. Pogoj $V(x) = 1000$ je enačba tretje stopnje. Ko izraz zmnožimo in vse prenesemo na levo, dobimo $4x^3 - 120x^2 + 900x - 1000 = 0$« -/
theorem prostornina_pekaca (x : ℝ) (h0 : 0 < x) (h15 : x < 15) :
    (MeasureTheory.volume (pekacTelo x)).toReal = V x ∧ V x = x * (30 - 2 * x) ^ 2 ∧
    (V x = 1000 ↔ 4 * x ^ 3 - 120 * x ^ 2 + 900 * x - 1000 = 0) := by
  refine ⟨?_, rfl, (enacba_pekaca x).1⟩; rw [pekacTelo, Real.volume_Icc_pi_toReal]
  · simp [Fin.prod_univ_three, V]; ring
  · intro i; fin_cases i <;> simp <;> linarith
/-- Predpostavki trditve `prostornina_pekaca` se dasta izpolniti (x = 2). -/
example := prostornina_pekaca 2 (by norm_num) (by norm_num)

/-- Razlaga: pekač s stranico kvadratka x (0 < x < 15) drži 1000 cm³ natanko pri x³ − 30x² + 225x − 250 = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#enacba-tretje-stopnje
besedilo: »$$x^3 - 30x^2 + 225x - 250 = 0$$« -/
theorem enacba_tretje_stopnje (x : ℝ) (h0 : 0 < x) (h15 : x < 15) :
    (MeasureTheory.volume (pekacTelo x)).toReal = 1000 ↔ x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = 0 := by
  rw [(prostornina_pekaca x h0 h15).1, (enacba_pekaca x).1, (enacba_pekaca x).2]
/-- Predpostavki trditve `enacba_tretje_stopnje` se dasta izpolniti (x = 10). -/
example := enacba_tretje_stopnje 10 (by norm_num) (by norm_num)

/-- Razlaga: V(10) = 1000, deljenje polinoma z x − 10 ima ostanek 0 in kvadratni količnik x² − 20x + 25.
trditev: MAT-SS-3/mesane-naloge-3-letnika#deljenje-z-x-10
besedilo: »Rešitev $x = 10$ že poznamo iz tabele, zato polinom delimo z $x - 10$ (Hornerjev algoritem) in dobimo kvadratni faktor.« -/
theorem deljenje_z_x_10 :
    V 10 = 1000 ∧ (Polynomial.X ^ 3 - 30 * Polynomial.X ^ 2 + 225 * Polynomial.X - 250 : Polynomial ℝ) /ₘ
      (Polynomial.X - Polynomial.C 10) = Polynomial.X ^ 2 - 20 * Polynomial.X + 25 ∧
    (Polynomial.X ^ 3 - 30 * Polynomial.X ^ 2 + 225 * Polynomial.X - 250 : Polynomial ℝ) %ₘ
      (Polynomial.X - Polynomial.C 10) = 0 := by
  refine ⟨by norm_num [V], Polynomial.div_modByMonic_unique _ _ (Polynomial.monic_X_sub_C 10) ⟨?_, ?_⟩⟩
  · rw [show (Polynomial.C (10:ℝ)) = 10 from map_ofNat _ 10]; ring
  · rw [Polynomial.degree_X_sub_C, Polynomial.degree_zero]; exact WithBot.bot_lt_coe _

/-- Vrsta Hornerjevega algoritma pri x = a: prepiši vodilni koeficient, nato množi z a in prištej naslednjega. -/
@[expose] def hornerVrsta (a : ℤ) (l : List ℤ) : List ℤ := (l.scanl (fun s c => s * a + c) 0).tail

/-- Primer 4 (1): Hornerjeva vrsta za 1, −30, 225, −250 pri x = 10 je 1, −20, 25 in ostanek 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#hornerjeva-vrsta
besedilo: »Hornerjev algoritem s koeficienti $1$, $-30$, $225$, $-250$ pri $x = 10$ da $1$, $-20$, $25$ in ostanek $0$.« -/
theorem hornerjeva_vrsta : hornerVrsta 10 [1, -30, 225, -250] = [1, -20, 25, 0] := by simp [hornerVrsta]

/-- Primer 4 (2): razcep velja za vsak x.
trditev: MAT-SS-3/mesane-naloge-3-letnika#razcep-pekaca
besedilo: »Zato je $x^3 - 30x^2 + 225x - 250 = (x - 10)(x^2 - 20x + 25)$.« -/
theorem razcep_pekaca (x : ℝ) : x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = (x - 10) * (x ^ 2 - 20 * x + 25) := by ring

/-- Primer 4 (obrazec): pri a ≠ 0 in b² − 4ac ≥ 0 sta (edini) rešitvi enačbe ax² + bx + c = 0 x₁,₂ = (−b ± √(b² − 4ac))/(2a).
trditev: MAT-SS-3/mesane-naloge-3-letnika#kvadratna-formula
besedilo: »$\;x_{1,2} = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$« -/
theorem kvadratna_formula (a b c x : ℝ) (ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) :
    a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) := by
  rw [← quadratic_eq_zero_iff ha (s := √(b ^ 2 - 4 * a * c)) (Real.mul_self_sqrt hD).symm x]; ring_nf
/-- Predpostavki trditve `kvadratna_formula` se dasta izpolniti (x² − 20x + 25). -/
example := kvadratna_formula 1 (-20) 25 (10 + 5 * √3) (by norm_num) (by norm_num)

/-- Primer 4: Horner s koeficienti 1, −30, 225, −250 pri x = 10 da 1, −20, 25 in ostanek 0, torej
x³ − 30x² + 225x − 250 = (x − 10)(x² − 20x + 25).
trditev: MAT-SS-3/mesane-naloge-3-letnika#horner
besedilo: »Hornerjev algoritem s koeficienti $1$, $-30$, $225$, $-250$ pri $x = 10$ da $1$, $-20$, $25$ in ostanek $0$. 2. Zato je $x^3 - 30x^2 + 225x - 250 = (x - 10)(x^2 - 20x + 25)$.« -/
theorem horner (x : ℝ) :
    (1 : ℝ) * 10 - 30 = -20 ∧ (-20 : ℝ) * 10 + 225 = 25 ∧ (25 : ℝ) * 10 - 250 = 0 ∧
    x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = (x - 10) * (x ^ 2 - 20 * x + 25) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by ring⟩

/-- Primer 4 (premisli), RAČUN: x² − 20x + 25 = 0 ⇔ x = (20 ± √(400 − 100))/2 = 10 ± 5√3.
trditev: MAT-SS-3/mesane-naloge-3-letnika#kvadratni-faktor
besedilo: »$x = \frac{20 \pm \sqrt{400 - 100}}{2} = 10 \pm 5\sqrt{3}$« -/
theorem kvadratni_faktor (x : ℝ) :
    √(400 - 100 : ℝ) = 10 * √3 ∧ (20 + 10 * √3) / 2 = 10 + 5 * √3 ∧
    (x ^ 2 - 20 * x + 25 = 0 ↔ x = 10 - 5 * √3 ∨ x = 10 + 5 * √3) := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, by ring, ?_⟩
  · rw [show (400 - 100 : ℝ) = 10 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rw [show x ^ 2 - 20 * x + 25 = (x - (10 - 5 * √3)) * (x - (10 + 5 * √3)) by ring_nf; rw [h3]; ring, nic_produkt]

/-- RAČUN, Primer 4: vse rešitve x³ − 30x² + 225x − 250 = 0 (in x(30 − 2x)² = 1000) so 10, 10 − 5√3,
10 + 5√3; 10 − 5√3 ≈ 1,34 ≈ 1,3, 10 + 5√3 ≈ 18,66 > 15 (odpade, 30 − 2x ≈ −7,3 < 0). Pri pogoju
0 < x < 15 sta rešitvi natanko 10 in 10 − 5√3, slednja med 1 in 2 (tabela: V(1) < 1000 < V(2)).
trditev: MAT-SS-3/mesane-naloge-3-letnika#pekac
besedilo: »torej $x \approx 1{,}34\,\mathrm{cm}$ ali $x \approx 18{,}66\,\mathrm{cm}$. Druga je večja od $15$, zato odpade. Odgovor: izrežeš kvadratke s stranico $10\,\mathrm{cm}$ (globok pekač) ali približno $1{,}3\,\mathrm{cm}$ (plitev pekač).« -/
theorem pekac (x : ℝ) :
    (x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = 0 ↔ x = 10 ∨ x = 10 - 5 * √3 ∨ x = 10 + 5 * √3) ∧
    (V x = 1000 ↔ x = 10 ∨ x = 10 - 5 * √3 ∨ x = 10 + 5 * √3) ∧
    ((V x = 1000 ∧ 0 < x ∧ x < 15) ↔ x = 10 ∨ x = 10 - 5 * √3) ∧
    |10 - 5 * √3 - 1.34| < 0.005 ∧ |10 - 5 * √3 - 1.3| < 0.05 ∧ |10 + 5 * √3 - 18.66| < 0.005 ∧
    15 < 10 + 5 * √3 ∧ |30 - 2 * (10 + 5 * √3) - (-7.3)| < 0.05 ∧ 1 < 10 - 5 * √3 ∧ 10 - 5 * √3 < 2 := by
  obtain ⟨t1, t2⟩ := sqrt3_meje
  have hc : x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = 0 ↔ x = 10 ∨ x = 10 - 5 * √3 ∨ x = 10 + 5 * √3 := by
    rw [(horner x).2.2.2, mul_eq_zero, sub_eq_zero, (kvadratni_faktor x).2.2]
  have hv := (enacba_pekaca x).1.trans ((enacba_pekaca x).2.trans hc)
  refine ⟨hc, hv, ?_, ?_, ?_, ?_, by linarith, ?_, by linarith, by linarith⟩
  · rw [hv]
    constructor
    · rintro ⟨h | h | h, h0, h15⟩ <;> first | simp [h]; done | linarith
    · rintro (rfl | rfl) <;> exact ⟨by simp, by linarith, by linarith⟩
  all_goals rw [abs_lt]; constructor <;> linarith

/-- Drugače (zgodba): ker je 10 že rešitev, za x ≠ 10 ostane kvadratna enačba; njeni rešitvi sta ≈ 1,34 in ≈ 18,66.
trditev: MAT-SS-3/mesane-naloge-3-letnika#zgodba-kvadratna
besedilo: »Sede in zapiše $x(30 - 2x)^2 = 1000$. Brat se spomni Hornerja: ker je $10$ že rešitev, ostane kvadratna enačba. Dobita še $1{,}34$ in $18{,}66$.« -/
theorem zgodba_kvadratna (x : ℝ) (hx : x ≠ 10) :
    (x * (30 - 2 * x) ^ 2 = 1000 ↔ x ^ 2 - 20 * x + 25 = 0) ∧ (10 : ℝ) * (30 - 2 * 10) ^ 2 = 1000 ∧
    (x ^ 2 - 20 * x + 25 = 0 ↔ x = 10 - 5 * √3 ∨ x = 10 + 5 * √3) ∧
    |10 - 5 * √3 - 1.34| < 0.005 ∧ |10 + 5 * √3 - 18.66| < 0.005 := by
  refine ⟨?_, by norm_num, (kvadratni_faktor x).2.2, (pekac 0).2.2.2.1, (pekac 0).2.2.2.2.2.1⟩
  rw [show x * (30 - 2 * x) ^ 2 = 1000 ↔ _ from (enacba_pekaca x).1, (enacba_pekaca x).2, razcep_pekaca, mul_eq_zero,
    sub_eq_zero]
  tauto
/-- Predpostavka trditve `zgodba_kvadratna` se da izpolniti (x = 1). -/
example := zgodba_kvadratna 1 (by norm_num)

/-- Preveri se (3): x = 10 + 5√3 ≈ 18,66 reši x(30 − 2x)² = 1000 in (30 − 2x)² > 0, a 30 − 2x ≈ −7,3 < 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#zavrzena-resitev
besedilo: »Enačba $x(30 - 2x)^2 = 1000$ ne ve, da gre za pekač. Pri $x = 18{,}66$ je $(30 - 2x)^2$ sicer pozitiven, a stranica dna $30 - 2x \approx -7{,}3$ ni dolžina. Geometrijska omejitev to rešitev izloči.« -/
theorem zavrzena_resitev (x : ℝ) (hx : x = 10 + 5 * √3) :
    |x - 18.66| < 0.005 ∧ x * (30 - 2 * x) ^ 2 = 1000 ∧ 0 < (30 - 2 * x) ^ 2 ∧ |30 - 2 * x - (-7.3)| < 0.05 ∧
    30 - 2 * x < 0 ∧ ¬ (0 < x ∧ x < 15) := by
  obtain ⟨t1, t2⟩ := sqrt3_meje; have hn : 30 - 2 * x < 0 := by rw [hx]; linarith
  exact ⟨hx ▸ (pekac 0).2.2.2.2.2.1, (pekac x).2.1.2 (Or.inr (Or.inr hx)), sq_pos_iff.2 hn.ne, hx ▸ (pekac 0).2.2.2.2.2.2.2.1,
    hn, fun h => by linarith [h.2]⟩
/-- Predpostavka trditve `zavrzena_resitev` se da izpolniti. -/
example := zavrzena_resitev _ rfl

/-! ## Razlaga: premica in krožnica -/

/-- Razlaga (drugi poskus): x² + (x + n)² = 8 ⇔ 2x² + 2nx + n² − 8 = 0; D = 4n² − 8(n² − 8) = 64 − 4n².
trditev: MAT-SS-3/mesane-naloge-3-letnika#premica-kroznica
besedilo: »Vstavimo $y$ v enačbo krožnice, $x^2 + (x + n)^2 = 8$, in uredimo: $$2x^2 + 2nx + n^2 - 8 = 0$$ Diskriminanta je $D = 4n^2 - 8(n^2 - 8) = 64 - 4n^2$.« -/
theorem premica_kroznica (x n : ℝ) :
    (x ^ 2 + (x + n) ^ 2 = 8 ↔ 2 * x ^ 2 + 2 * n * x + n ^ 2 - 8 = 0) ∧
    discrim 2 (2 * n) (n ^ 2 - 8) = 4 * n ^ 2 - 8 * (n ^ 2 - 8) ∧ 4 * n ^ 2 - 8 * (n ^ 2 - 8) = 64 - 4 * n ^ 2 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by unfold discrim; ring, by ring⟩

/-- Razlaga (drugi poskus): x² + y² = 8 je krožnica s središčem v izhodišču in polmerom 2√2.
trditev: MAT-SS-3/mesane-naloge-3-letnika#kroznica-8
besedilo: »Krožnica $x^2 + y^2 = 8$ ima središče v izhodišču in polmer $2\sqrt{2}$.« -/
theorem kroznica_8 (x y : ℝ) : x ^ 2 + y ^ 2 = 8 ↔ P2 x y ∈ Metric.sphere (P2 0 0) (2 * √2) := by
  rw [na_kroznici _ _ _ _ _ (by positivity), mul_pow, Real.sq_sqrt (by norm_num)]; norm_num

/-- Razlaga: točka (x, x + n) premice y = x + n leži na krožnici natanko pri 2x² + 2nx + n² − 8 = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#presecisce-enacba
besedilo: »$$2x^2 + 2nx + n^2 - 8 = 0$$« -/
theorem presecisce_enacba (x n : ℝ) :
    P2 x (x + n) ∈ Metric.sphere (P2 0 0) (2 * √2) ↔ 2 * x ^ 2 + 2 * n * x + n ^ 2 - 8 = 0 := by
  rw [← kroznica_8, (premica_kroznica x n).1]

/-- Razlaga: D = 4n² − 8(n² − 8) = 64 − 4n²; D > 0 pri −4 < n < 4, D = 0 pri n = ±4.
trditev: MAT-SS-3/mesane-naloge-3-letnika#diskriminanta-n
besedilo: »Diskriminanta je $D = 4n^2 - 8(n^2 - 8) = 64 - 4n^2$.« -/
theorem diskriminanta_n (n : ℝ) :
    discrim 2 (2 * n) (n ^ 2 - 8) = 4 * n ^ 2 - 8 * (n ^ 2 - 8) ∧ 4 * n ^ 2 - 8 * (n ^ 2 - 8) = 64 - 4 * n ^ 2 ∧
    (0 < 64 - 4 * n ^ 2 ↔ -4 < n ∧ n < 4) ∧ (64 - 4 * n ^ 2 = 0 ↔ n = 4 ∨ n = -4) := by
  refine ⟨(premica_kroznica 0 n).2.1, by ring, ⟨fun h => ⟨by nlinarith, by nlinarith⟩, fun h => by nlinarith⟩, ?_⟩
  rw [show 64 - 4 * n ^ 2 = -4 * ((n - 4) * (n + 4)) by ring]
  simp [sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Razlaga (premisli): pri n = 4 je diskriminanta 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#n-4
besedilo: »Pri $n = 4$ je $D = 0$.« -/
theorem n_4 : discrim 2 (2 * 4) ((4 : ℝ) ^ 2 - 8) = 0 := by norm_num [discrim]

/-- Razlaga (pravilo): pri a ≠ 0 diskriminanta D = b² − 4ac pove število rešitev ax² + bx + c = 0:
D > 0 dve različni, D = 0 ena (x = −b/(2a)), D < 0 nobene.
trditev: MAT-SS-3/mesane-naloge-3-letnika#diskriminanta
besedilo: »Pri kvadratni enačbi število rešitev pove diskriminanta: $D > 0$ dve presečišči, $D = 0$ dotikališče (premica je tangenta), $D < 0$ nobene skupne točke.« -/
theorem diskriminanta (a b c : ℝ) (ha : a ≠ 0) :
    (0 < discrim a b c → ∀ x, a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + √(discrim a b c)) / (2 * a) ∨ x = (-b - √(discrim a b c)) / (2 * a)) ∧
    (0 < discrim a b c → (-b + √(discrim a b c)) / (2 * a) ≠ (-b - √(discrim a b c)) / (2 * a)) ∧
    (discrim a b c = 0 → ∀ x, a * x ^ 2 + b * x + c = 0 ↔ x = -b / (2 * a)) ∧
    (discrim a b c < 0 → ∀ x, a * x ^ 2 + b * x + c ≠ 0) := by
  refine ⟨fun hD x => ?_, fun hD h => ?_, fun hD x => ?_, fun hD x => ?_⟩
  · rw [← quadratic_eq_zero_iff ha (s := √(discrim a b c)) (Real.mul_self_sqrt hD.le).symm x]; ring_nf
  · have h2 : (2 * a) ≠ 0 := by positivity
    rw [div_left_inj₀ h2] at h; have : √(discrim a b c) = 0 := by linarith
    rw [Real.sqrt_eq_zero hD.le] at this; linarith
  · rw [← quadratic_eq_zero_iff_of_discrim_eq_zero ha hD x]; ring_nf
  · have := quadratic_ne_zero_of_discrim_ne_sq (a := a) (b := b) (c := c)
      (fun s hs => by nlinarith [sq_nonneg s]) x
    intro h; apply this; linarith [h]
/-- Predpostavke trditve `diskriminanta` se dajo izpolniti (2x² + 8x + 8, D = 0). -/
example := (diskriminanta 2 8 8 (by norm_num)).2.2.1 (by norm_num [discrim])
/-- Kvadratna enačba (a ≠ 0) ima natanko eno rešitev ⇔ D = 0.
pomozno -/
theorem en_koren (a b c : ℝ) (ha : a ≠ 0) : (∃! x, a * x ^ 2 + b * x + c = 0) ↔ discrim a b c = 0 := by
  obtain ⟨h1, h2, h3, h4⟩ := diskriminanta a b c ha; constructor
  · rintro ⟨x, hx, hu⟩; rcases lt_trichotomy (discrim a b c) 0 with h | h | h
    · exact absurd hx (h4 h x)
    · exact h
    · exact absurd ((hu _ ((h1 h _).2 (Or.inl rfl))).trans (hu _ ((h1 h _).2 (Or.inr rfl))).symm) (h2 h)
  · exact fun h => ⟨-b / (2 * a), (h3 h _).2 rfl, fun y hy => (h3 h y).1 hy⟩

/-- Seznam orodij: premica y = kx + n in krožnica s središčem (p, q) in polmerom r imata natanko eno skupno točko
(se dotikata) ⇔ D = 0 za kvadratno enačbo (1 + k²)x² + 2(k(n − q) − p)x + p² + (n − q)² − r² = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#dotika-se
besedilo: »»se dotika«, »tangenta« → diskriminanta, pogoj $D = 0$« -/
theorem dotika_se (k n p q r : ℝ) (hr : 0 ≤ r) :
    (∃! x, P2 x (k * x + n) ∈ Metric.sphere (P2 p q) r) ↔
      discrim (1 + k ^ 2) (2 * (k * (n - q) - p)) (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0 := by
  rw [← en_koren _ _ _ (by positivity)]
  refine existsUnique_congr fun x => ?_
  rw [na_kroznici _ _ _ _ _ hr]; constructor <;> intro h <;> linarith
/-- Predpostavka trditve `dotika_se` se da izpolniti (y = x + 4, r² = 8). -/
example := dotika_se 1 4 0 0 (2 * √2) (by positivity)

/-- Povzetek: število rešitev kvadratne enačbe je 2, 1 ali 0 pri D > 0, D = 0, D < 0; D = 0 ⇔ premica y = kx + n se
krožnice dotika (ena skupna točka).
trditev: MAT-SS-3/mesane-naloge-3-letnika#stevilo-resitev
besedilo: »Pri kvadratni enačbi ga pove diskriminanta; $D = 0$ pomeni tangento.« -/
theorem stevilo_resitev (a b c : ℝ) (ha : a ≠ 0) (k n p q r : ℝ) (hr : 0 ≤ r) :
    (0 < discrim a b c → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 2) ∧
    (discrim a b c = 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 1) ∧
    (discrim a b c < 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 0) ∧
    (discrim (1 + k ^ 2) (2 * (k * (n - q) - p)) (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0 ↔
      ∃! x, P2 x (k * x + n) ∈ Metric.sphere (P2 p q) r) := by
  obtain ⟨h1, h2, h3, h4⟩ := diskriminanta a b c ha
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, (dotika_se k n p q r hr).symm⟩
  · simp only [h1 h]; exact Set.ncard_pair (h2 h)
  · simp only [h3 h]; exact Set.ncard_singleton _
  · simp [h4 h]
/-- Predpostavke trditve `stevilo_resitev` se dajo izpolniti (n = 2, 4, 6 iz tabele). -/
example := (stevilo_resitev 2 4 (-4) (by norm_num) 1 2 0 0 1 zero_le_one).1 (by norm_num [discrim])
example := (stevilo_resitev 2 8 8 (by norm_num) 1 4 0 0 1 zero_le_one).2.1 (by norm_num [discrim])
example := (stevilo_resitev 2 12 28 (by norm_num) 1 6 0 0 1 zero_le_one).2.2.1 (by norm_num [discrim])

/-- Razlaga, tabela: n = 2: D = 48, dve rešitvi x = −1 ± √3 (seka); n = 4: D = 0, ena rešitev x = −2
(dotika se, točka (−2, 2)); n = 6: D = −80, nobene (mimo). RAČUN: 4·4² − 8(4² − 8) = 0, 64 − 4·2² = 48,
64 − 4·6² = −80, 2x² + 8x + 8 = 0 ⇔ x = −2.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tabela-n
besedilo: »| $2$ | $48$ | dve | seka | | $4$ | $0$ | ena | dotika se | | $6$ | $-80$ | nobene | mimo |« -/
theorem tabela_n (x : ℝ) :
    (64 : ℝ) - 4 * 2 ^ 2 = 48 ∧ (x ^ 2 + (x + 2) ^ 2 = 8 ↔ x = -1 + √3 ∨ x = -1 - √3) ∧
    (4 : ℝ) * 4 ^ 2 - 8 * (4 ^ 2 - 8) = 0 ∧ (x ^ 2 + (x + 4) ^ 2 = 8 ↔ x = -2) ∧
    (2 * x ^ 2 + 8 * x + 8 = 0 ↔ x = -2) ∧ (-2 : ℝ) + 4 = 2 ∧
    (64 : ℝ) - 4 * 6 ^ 2 = -80 ∧ x ^ 2 + (x + 6) ^ 2 ≠ 8 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e : 2 * x ^ 2 + 8 * x + 8 = 0 ↔ x = -2 := by
    rw [show 2 * x ^ 2 + 8 * x + 8 = 2 * (x + 2) ^ 2 by ring]; simp [add_eq_zero_iff_eq_neg]
  refine ⟨by norm_num, ?_, by norm_num, ?_, e, by norm_num, by norm_num, fun h => by nlinarith [sq_nonneg (x + 3)]⟩
  · rw [← nic_produkt]; constructor <;> intro h <;> nlinarith
  · rw [← e]; constructor <;> intro h <;> linarith

/-- Razlaga (premisli): polmer v dotikališču leži na y = −x, ta je pravokotna na y = x + 4 (smeri (1, −1)
in (1, 1)); −x = x + 4 da x = −2, y = 2; tudi −2n/4 = −2 pri n = 4.
trditev: MAT-SS-3/mesane-naloge-3-letnika#dotikalisce
besedilo: »Tangenta je pravokotna na polmer v dotikališču. Polmer leži na premici $y = -x$ skozi središče, ki je pravokotna na $y = x + 4$. Iz $-x = x + 4$ dobiš $x = -2$ in $y = 2$, točka $(-2, 2)$. Račun potrdi: pri $D = 0$ je $x = -\frac{2n}{4} = -2$.« -/
theorem dotikalisce (x : ℝ) :
    inner ℝ (P2 1 (-1)) (P2 1 1) = 0 ∧ (-x = x + 4 ↔ x = -2) ∧ -(-2 : ℝ) = 2 ∧ -(2 * 4) / 4 = (-2 : ℝ) := by
  refine ⟨by simp [inner_P2], ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-! ## Orodja: skalarni produkt, kot, tangenta -/

/-- Seznam orodij, Povzetek, Ustno vprašanje 1: cos φ = ⟪a, b⟫/(|a||b|); ⟪a, b⟫ = |a||b| cos φ;
neničelna vektorja sta pravokotna ⇔ ⟪a, b⟫ = 0 (φ = 90°); negativen skalarni produkt ⇔ top kot;
kosinus je vedno med −1 in 1 (Pogoste napake).
trditev: MAT-SS-3/mesane-naloge-3-letnika#kot-vektorjev
besedilo: »Neničelna vektorja sta pravokotna natanko tedaj, ko je skalarni produkt $0$. Kot dobiš iz $\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$; negativen skalarni produkt pomeni kot, večji od $90^\circ$.« -/
theorem kot_vektorjev {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (a b : E)
    (_ha : a ≠ 0) (_hb : b ≠ 0) :
    cos (InnerProductGeometry.angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧ inner ℝ a b = ‖a‖ * ‖b‖ * cos (InnerProductGeometry.angle a b) ∧
    (inner ℝ a b = 0 ↔ InnerProductGeometry.angle a b = π / 2) ∧ (inner ℝ a b < 0 ↔ π / 2 < InnerProductGeometry.angle a b) ∧
    -1 ≤ inner ℝ a b / (‖a‖ * ‖b‖) ∧ inner ℝ a b / (‖a‖ * ‖b‖) ≤ 1 := by
  refine ⟨cos_angle a b, by rw [← cos_angle_mul_norm_mul_norm]; ring, inner_eq_zero_iff_angle_eq_pi_div_two a b,
    inner_neg_iff_pi_div_two_lt_angle, (abs_le.1 (abs_real_inner_div_norm_mul_norm_le_one a b)).1,
    (abs_le.1 (abs_real_inner_div_norm_mul_norm_le_one a b)).2⟩
/-- Predpostavke trditve `kot_vektorjev` se dajo izpolniti (a = (4, 0), b = (2, 2)). -/
example := kot_vektorjev (P2 4 0) (P2 2 2) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))

/-- Seznam orodij: kosinus kota med neničelnima vektorjema.
trditev: MAT-SS-3/mesane-naloge-3-letnika#orodje-kot
besedilo: »»kot med vektorjema« → skalarni produkt, $\cos\varphi = \frac{\vec a \cdot \vec b}{\lvert\vec a\rvert\,\lvert\vec b\rvert}$« -/
theorem orodje_kot {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (a b : E) (ha : a ≠ 0) (hb : b ≠ 0) :
    cos (InnerProductGeometry.angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) := (kot_vektorjev a b ha hb).1

/-- Povzetek in Ponovitev: φ = arccos(⟪a, b⟫/(|a||b|)) ∈ [0, π] za neničelna vektorja, torej cos φ = ⟪a, b⟫/(|a||b|).
trditev: MAT-SS-3/mesane-naloge-3-letnika#formula-kot
besedilo: »$\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$« -/
theorem formula_kot {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (a b : E) (ha : a ≠ 0) (hb : b ≠ 0) :
    cos (InnerProductGeometry.angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧
    InnerProductGeometry.angle a b ∈ Set.Icc 0 π :=
  ⟨(kot_vektorjev a b ha hb).1, angle_nonneg a b, angle_le_pi a b⟩

/-- Seznam orodij: neničelna vektorja sta pravokotna (φ = 90°) ⇔ ⟪a, b⟫ = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#orodje-pravokotna
besedilo: »»pravokotna« → skalarni produkt $\vec a \cdot \vec b = 0$« -/
theorem orodje_pravokotna {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (a b : E) (ha : a ≠ 0)
    (hb : b ≠ 0) : InnerProductGeometry.angle a b = π / 2 ↔ inner ℝ a b = 0 := (kot_vektorjev a b ha hb).2.2.1.symm

/-- Povzetek in Ponovitev, po koordinatah v ravnini: neničelna (a, b) in (c, d) sta pravokotna ⇔ ac + bd = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#pravokotnost
besedilo: »$\vec a \cdot \vec b = 0$« -/
theorem pravokotnost (a b c d : ℝ) (h1 : P2 a b ≠ 0) (h2 : P2 c d ≠ 0) :
    InnerProductGeometry.angle (P2 a b) (P2 c d) = π / 2 ↔ a * c + b * d = 0 := by
  rw [orodje_pravokotna _ _ h1 h2, inner_P2]

/-- Postopek (3): »pravokotna« ⇔ skalarni produkt 0, »tangenta« (ena skupna točka s krožnico) ⇔ D = 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#izberi-orodje
besedilo: »»pravokotna« da skalarni produkt, »tangenta« $D = 0$.« -/
theorem izberi_orodje (a b : R2) (ha : a ≠ 0) (hb : b ≠ 0) (k n p q r : ℝ) (hr : 0 ≤ r) :
    (InnerProductGeometry.angle a b = π / 2 ↔ inner ℝ a b = 0) ∧ ((∃! x, P2 x (k * x + n) ∈ Metric.sphere (P2 p q) r) ↔
      discrim (1 + k ^ 2) (2 * (k * (n - q) - p)) (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0) :=
  ⟨orodje_pravokotna a b ha hb, dotika_se k n p q r hr⟩

/-- Ponovitev: D = 0 ⇔ razdalja |kp − q + n|/√(1 + k²) središča (p, q) od premice y = kx + n je enaka polmeru.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tangenta-d-0
besedilo: »Tangenta: diskriminanta $D = 0$ (na pamet)« -/
theorem tangenta_d_0 (k n p q r : ℝ) (hr : 0 ≤ r) :
    discrim (1 + k ^ 2) (2 * (k * (n - q) - p)) (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0 ↔
      |k * p - q + n| / √(1 + k ^ 2) = r := by
  have h1 : |k * p - q + n| / √(1 + k ^ 2) = r ↔ |k * p - q + n| ^ 2 = (r * √(1 + k ^ 2)) ^ 2 := by
    rw [div_eq_iff (by positivity), pow_left_inj₀ (abs_nonneg _) (by positivity) two_ne_zero]
  rw [h1, sq_abs, mul_pow, Real.sq_sqrt (by positivity), discrim]; constructor <;> intro h <;> linarith

/-- Predpostavke trditev `orodje_kot`, `formula_kot`, `orodje_pravokotna`, `pravokotnost`, `izberi_orodje` in
`tangenta_d_0` se dajo izpolniti: vektorja (1, 2), (2, −1); premica y = x + 4. -/
example := orodje_kot (P2 1 2) (P2 2 (-1)) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))
example := formula_kot (P2 1 2) (P2 2 (-1)) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))
example := orodje_pravokotna (P2 1 2) (P2 2 (-1)) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))
example := pravokotnost 1 2 2 (-1) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))
example := izberi_orodje (P2 1 2) (P2 2 (-1)) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))
  1 4 0 0 (2 * √2) (by positivity)
example := tangenta_d_0 1 4 0 0 (2 * √2) (by positivity)

/-- Seznam orodij: presečišča grafov y = f(x) in y = g(x) so natanko točke (x, f(x)) z f(x) = g(x).
trditev: MAT-SS-3/mesane-naloge-3-letnika#presecisca-krivulj
besedilo: »»presečišča krivulj« → sistem, nato enačba $f(x) = g(x)$« -/
theorem presecisca_krivulj (f g : ℝ → ℝ) :
    {p : ℝ × ℝ | p.2 = f p.1 ∧ p.2 = g p.1} = (fun x => (x, f x)) '' {x | f x = g x} := by
  ext ⟨x, y⟩; simp only [Set.mem_ofPred_eq, Set.mem_image, Prod.mk.injEq]; constructor
  · rintro ⟨h1, h2⟩; exact ⟨x, h1.symm.trans h2, rfl, h1.symm⟩
  · rintro ⟨_, h, rfl, rfl⟩; exact ⟨rfl, h⟩

/-- Seznam orodij: pokončno telo (prizma, valj) nad osnovno ploskvijo B ima prostornino S·v, telo s konico (piramida,
stožec) S·v/3, kjer je S ploščina B in v > 0 višina.
trditev: MAT-SS-3/mesane-naloge-3-letnika#koliko-gre-noter
besedilo: »»koliko gre noter« → prostornina, $V = S v$ ali $\frac{S v}{3}$« -/
theorem koliko_gre_noter (B : Set ℂ) (hB : MeasurableSet B) (v : ℝ) (hv : 0 < v) :
    prost (Set.Icc 0 v ×ˢ B) = (MeasureTheory.volume B).toReal * v ∧
    prost (telo B v) = (MeasureTheory.volume B).toReal * v / 3 := by
  refine ⟨?_, ?_⟩
  · rw [prost, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul, Real.volume_Icc,
      ENNReal.toReal_ofReal (by linarith)]; ring
  · rw [prost, prostornina_telesa Complex.finrank_real_complex B hB v hv, ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (by positivity)]; ring
/-- Predpostavki trditve `koliko_gre_noter` se dasta izpolniti (krog s polmerom 4, višina 12). -/
example := koliko_gre_noter (Metric.closedBall 0 4) measurableSet_closedBall 12 (by norm_num)

/-- Seznam orodij (ploščina): za trikotnik s stranicama u = (a, b), v = (c, d) iz istega oglišča je
½|u||v| sin γ = ½|ad − bc| (ploščina z determinanto).
trditev: MAT-SS-3/mesane-naloge-3-letnika#ploscina-sin
besedilo: »$S = \frac{1}{2}ab\sin\gamma$« -/
theorem ploscina_sin (a b c d : ℝ) :
    1 / 2 * ‖P2 a b‖ * ‖P2 c d‖ * sin (InnerProductGeometry.angle (P2 a b) (P2 c d)) =
      1 / 2 * |a * d - b * c| := by
  have h := sin_angle_mul_norm_mul_norm (P2 a b) (P2 c d)
  rw [inner_P2, inner_P2, inner_P2,
    show (a * a + b * b) * (c * c + d * d) - (a * c + b * d) * (a * c + b * d) = (a * d - b * c) ^ 2 by ring,
    Real.sqrt_sq_eq_abs] at h
  rw [← h]; ring
/-- Tri točke z neničelno determinanto stranic so afino neodvisne.
pomozno -/
theorem neodvisne {a b c d e f : ℝ} (h : (c - a) * (f - b) - (d - b) * (e - a) ≠ 0) :
    AffineIndependent ℝ ![P2 a b, P2 c d, P2 e f] := by
  rw [affineIndependent_iff_not_collinear_set, collinear_iff_of_mem (p₀ := P2 a b) (by simp)]
  rintro ⟨v, hv⟩; obtain ⟨r, hr⟩ := hv (P2 c d) (by simp)
  obtain ⟨s, hs⟩ := hv (P2 e f) (by simp)
  have r0 := congrFun (congrArg (⇑) hr) 0; have r1 := congrFun (congrArg (⇑) hr) 1
  have s0 := congrFun (congrArg (⇑) hs) 0; have s1 := congrFun (congrArg (⇑) hs) 1; simp at r0 r1 s0 s1
  apply h; rw [r0, r1, s0, s1]; ring
/-- Kot med točkami iz vektorjev.
pomozno -/
theorem kot_P2 (a b c d e f : ℝ) :
    ∠ (P2 a b) (P2 c d) (P2 e f) = InnerProductGeometry.angle (P2 (a - c) (b - d)) (P2 (e - c) (f - d)) := by
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, P2_sub, P2_sub]

/-- Trikotnik A(0, 0), B(4, 0), C(2, 2) iz Primera 1. -/
@[expose] noncomputable def tABC : Affine.Triangle ℝ R2 := ⟨![P2 0 0, P2 4 0, P2 2 2], neodvisne (by norm_num)⟩

/-- Trikotnik S(3, 2), A(1, 1), B(4, 4) iz Naloge 4. -/
@[expose] noncomputable def tSAB : Affine.Triangle ℝ R2 := ⟨![P2 3 2, P2 1 1, P2 4 4], neodvisne (by norm_num)⟩

/-- Pravokotni trikotnik (0, 6), (6√3, 0), (0, 0) s stranico 6 nasproti kota 30°. -/
@[expose] noncomputable def t30 : Affine.Triangle ℝ R2 :=
  ⟨![P2 0 6, P2 (6 * √3) 0, P2 0 0], neodvisne (by have : 0 < √3 := by positivity
                                                   intro h; linarith)⟩
/-- Trikotnik `t30` ima stranico 6 nasproti kota 30°.
pomozno -/
theorem t30_podatki : dist (t30.points 0) (t30.points 2) = 6 ∧
    ∠ (t30.points 0) (t30.points 1) (t30.points 2) = 30 * π / 180 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨by simp only [t30, Matrix.cons_val]; rw [dist_eq_norm, P2_sub, norm_P2]; norm_num, ?_⟩
  simp only [t30, Matrix.cons_val]
  rw [kot_P2, InnerProductGeometry.angle, inner_P2, norm_P2, norm_P2,
    show (0 - 6 * √3) ^ 2 + (6 - 0) ^ 2 = 12 ^ 2 by ring_nf; rw [h3]; norm_num, show (0 - 6 * √3) ^ 2 + (0 - 0) ^ 2 =
    (6 * √3) ^ 2 by ring, Real.sqrt_sq (by norm_num), Real.sqrt_sq (by positivity), show (30 : ℝ) * π / 180 = π / 6 by ring,
    ← arccos_cos (show 0 ≤ π / 6 by positivity) (by linarith [pi_pos]), cos_pi_div_six]
  congr 1; field_simp; nlinarith

/-- Seznam orodij: sinusni izrek z očrtanim krogom, a/sin α = 2R (kot α leži nasproti stranice a).
trditev: MAT-SS-3/mesane-naloge-3-letnika#ocrtani-krog
besedilo: »»očrtani krog« → sinusni izrek, $\frac{a}{\sin\alpha} = 2R$« -/
theorem ocrtani_krog (t : Affine.Triangle ℝ R2) :
    dist (t.points 0) (t.points 2) / sin (∠ (t.points 0) (t.points 1) (t.points 2)) = 2 * t.circumradius :=
  t.dist_div_sin_angle_eq_two_mul_circumradius (by decide) (by decide) (by decide)
/-- Predpostavka trditve `ocrtani_krog` se da izpolniti (trikotnik iz Primera 1). -/
example := ocrtani_krog tABC

/-- Ustno vprašanje 3: celoštevilska ničla a polinoma s celimi koeficienti deli prosti člen.
trditev: MAT-SS-3/mesane-naloge-3-letnika#celostevilske-nicle
besedilo: »Celoštevilske ničle polinoma s celimi koeficienti so delitelji prostega člena.« -/
theorem celostevilske_nicle (p : Polynomial ℤ) (a : ℤ) (h : p.IsRoot a) : a ∣ p.coeff 0 := by
  obtain ⟨q, hq⟩ := Polynomial.dvd_iff_isRoot.2 h; rw [hq, Polynomial.mul_coeff_zero]; simp
/-- Predpostavka trditve `celostevilske_nicle` se da izpolniti (p = x − 2, a = 2). -/
example := celostevilske_nicle (Polynomial.X - Polynomial.C (2 : ℤ)) 2 (by simp)

/-- Ustno vprašanje 2 (višja raven): premica y = kx + n in krožnica x² + y² = r² (r ≥ 0): enačba
(1 + k²)x² + 2knx + n² − r² = 0 ima diskriminanto 4(r²(1 + k²) − n²), zato je D = 0 (tangenta) natanko
tedaj, ko je razdalja |n|/√(1 + k²) središča od premice enaka polmeru r.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tangenta
besedilo: »Prvi način: enačbo premice vstaviš v enačbo krožnice in dobiš kvadratno enačbo; premica je tangenta, ko je diskriminanta $0$. Drugi način: razdalja od središča krožnice do premice je enaka polmeru.« -/
theorem tangenta (k n r : ℝ) (hr : 0 ≤ r) :
    discrim (1 + k ^ 2) (2 * k * n) (n ^ 2 - r ^ 2) = 4 * (r ^ 2 * (1 + k ^ 2) - n ^ 2) ∧
    (discrim (1 + k ^ 2) (2 * k * n) (n ^ 2 - r ^ 2) = 0 ↔ |n| / √(1 + k ^ 2) = r) := by
  exact ⟨by unfold discrim; ring, by simpa [mul_assoc] using tangenta_d_0 k n 0 0 r hr⟩
/-- Predpostavka trditve `tangenta` se da izpolniti (r = 1). -/
example := tangenta 1 1 1 zero_le_one

/-- Ustno vprašanje 3: a je ničla polinoma p natanko tedaj, ko je p = (x − a)·q, kjer je q količnik
deljenja z x − a (izrek o ničli, Mathlib).
trditev: MAT-SS-3/mesane-naloge-3-letnika#izrek-o-nicli
besedilo: »Po izreku o ničli je tedaj $p(x) = (x - a)\,q(x)$, torej je $x - a$ delitelj polinoma.« -/
theorem izrek_o_nicli (p : Polynomial ℝ) (a : ℝ) :
    (Polynomial.X - Polynomial.C a) * (p /ₘ (Polynomial.X - Polynomial.C a)) = p ↔ p.IsRoot a :=
  Polynomial.mul_divByMonic_eq_iff_isRoot

/-! ## Primer 1: kot in ploščina iz koordinat -/

/-- Primer 1 (obrazec): v trikotniku ABC je cos α = ⟪AB, AC⟫/(|AB||AC|) in ploščina S = ½|AB||AC| sin α.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-obrazec
besedilo: »$\cos\alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}|\,|\vec{AC}|}$, $\;S = \dfrac{1}{2}\,|\vec{AB}|\,|\vec{AC}|\sin\alpha$« -/
theorem primer1_obrazec (t : Affine.Triangle ℝ R2) :
    cos (∠ (t.points 1) (t.points 0) (t.points 2)) = inner ℝ (t.points 1 - t.points 0) (t.points 2 - t.points 0) /
      (‖t.points 1 - t.points 0‖ * ‖t.points 2 - t.points 0‖) ∧
    t.volume = 1 / 2 * ‖t.points 1 - t.points 0‖ * ‖t.points 2 - t.points 0‖ *
      sin (∠ (t.points 1) (t.points 0) (t.points 2)) := by
  refine ⟨cos_angle _ _, ?_⟩
  rw [t.volume_eq_mul_sin (show (1 : Fin 3) ≠ 0 by decide) (show (1 : Fin 3) ≠ 2 by decide) (by decide), dist_eq_norm,
    dist_comm, dist_eq_norm, one_div]
/-- Predpostavka trditve `primer1_obrazec` se da izpolniti (trikotnik iz Primera 1). -/
example := primer1_obrazec tABC

/-- Primer 1: AB = (4, 0), AC = (2, 2), ⟪AB, AC⟫ = 4·2 + 0·2 = 8, |AB| = 4, |AC| = √8 = 2√2,
cos α = 8/(4·2√2) = √2/2, α = 45°; S = ½·4·2√2·√2/2 = 4 = 4·2/2. RAČUN: arccos(8/(4·2√2))·180/π = 45.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1
besedilo: »Odgovor: kot pri $A$ meri $45^\circ$, ploščina trikotnika je $4$ kvadratne enote.« -/
theorem primer1 :
    P2 4 0 - P2 0 0 = P2 4 0 ∧ P2 2 2 - P2 0 0 = P2 2 2 ∧ inner ℝ (P2 4 0) (P2 2 2) = 4 * 2 + 0 * 2 ∧
    (4 : ℝ) * 2 + 0 * 2 = 8 ∧ ‖P2 4 0‖ = 4 ∧ ‖P2 2 2‖ = √8 ∧ √8 = 2 * √2 ∧
    cos (InnerProductGeometry.angle (P2 4 0) (P2 2 2)) = 8 / (4 * (2 * √2)) ∧ 8 / (4 * (2 * √2)) = √2 / 2 ∧
    InnerProductGeometry.angle (P2 4 0) (P2 2 2) = π / 4 ∧ InnerProductGeometry.angle (P2 4 0) (P2 2 2) * 180 / π = 45 ∧
    1 / 2 * 4 * (2 * √2) * (√2 / 2) = 4 ∧ (4 : ℝ) * 2 / 2 = 4 := by
  have h2 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have n1 : ‖P2 4 0‖ = 4 := by rw [norm_P2]; simp
  have n2 : ‖P2 2 2‖ = √8 := by rw [norm_P2]; norm_num
  have h8 : √8 = 2 * √2 := by
    rw [show (8 : ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have hc : cos (InnerProductGeometry.angle (P2 4 0) (P2 2 2)) = 8 / (4 * (2 * √2)) := by
    rw [cos_angle, inner_P2, n1, n2, h8]; norm_num
  have hv : 8 / (4 * (2 * √2)) = √2 / 2 := by field_simp; nlinarith
  have ha : InnerProductGeometry.angle (P2 4 0) (P2 2 2) = π / 4 := by
    rw [← arccos_cos (angle_nonneg _ _) (angle_le_pi _ _), hc, hv, ← cos_pi_div_four,
      arccos_cos (by linarith [pi_pos]) (by linarith [pi_pos])]
  exact ⟨by simp [P2_sub], by simp [P2_sub], inner_P2 _ _ _ _, by norm_num, n1, n2, h8, hc, hv, ha,
    by rw [ha]; field_simp; ring, by linarith, by norm_num⟩

/-- Primer 1 (1): vektorja iz oglišča A(0, 0) do B(4, 0) in C(2, 2).
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-vektorja
besedilo: »Vektorja iz oglišča $A$: $\vec{AB} = (4, 0)$, $\vec{AC} = (2, 2)$.« -/
theorem primer1_vektorja : P2 4 0 - P2 0 0 = P2 4 0 ∧ P2 2 2 - P2 0 0 = P2 2 2 := ⟨primer1.1, primer1.2.1⟩

/-- Primer 1 (2): ⟪AB, AC⟫ = 4·2 + 0·2 = 8.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-skalarni
besedilo: »Skalarni produkt: $4 \cdot 2 + 0 \cdot 2 = 8$.« -/
theorem primer1_skalarni : inner ℝ (P2 4 0 - P2 0 0) (P2 2 2 - P2 0 0) = 4 * 2 + 0 * 2 ∧ (4 : ℝ) * 2 + 0 * 2 = 8 := by
  rw [primer1.1, primer1.2.1]; exact ⟨primer1.2.2.1, by norm_num⟩

/-- Primer 1 (3): |AB| = 4, |AC| = √8 = 2√2 (razdalji oglišč).
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-dolzini
besedilo: »Dolžini: $|\vec{AB}| = 4$, $|\vec{AC}| = \sqrt{8} = 2\sqrt{2}$.« -/
theorem primer1_dolzini : dist (P2 0 0) (P2 4 0) = 4 ∧ dist (P2 0 0) (P2 2 2) = √8 ∧ √8 = 2 * √2 := by
  rw [dist_comm, dist_comm (P2 0 0), dist_eq_norm, dist_eq_norm, primer1.1, primer1.2.1]
  exact ⟨primer1.2.2.2.2.1, primer1.2.2.2.2.2.1, primer1.2.2.2.2.2.2.1⟩

/-- Primer 1 (4): cos α = 8/(4·2√2) = √2/2, zato je α = ∠BAC = 45°.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-kot
besedilo: »$\cos\alpha = \frac{8}{4 \cdot 2\sqrt{2}} = \frac{\sqrt{2}}{2}$, zato $\alpha = 45^\circ$ (poseben kot, računalo ni potrebno).« -/
theorem primer1_kot : cos (∠ (P2 4 0) (P2 0 0) (P2 2 2)) = 8 / (4 * (2 * √2)) ∧ 8 / (4 * (2 * √2)) = √2 / 2 ∧
    ∠ (P2 4 0) (P2 0 0) (P2 2 2) = 45 * (π / 180) := by
  obtain ⟨-, -, -, -, -, -, -, h1, h2, h3, -⟩ := primer1
  simp only [kot_P2, sub_zero]; exact ⟨h1, h2, by rw [h3]; ring⟩

/-- Primer 1 (5): ploščina trikotnika ABC je ½·4·2√2·√2/2 = 4.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-ploscina
besedilo: »Ploščina: $S = \frac{1}{2} \cdot 4 \cdot 2\sqrt{2} \cdot \frac{\sqrt{2}}{2} = 4$.« -/
theorem primer1_ploscina : tABC.volume = 1 / 2 * 4 * (2 * √2) * (√2 / 2) ∧ 1 / 2 * 4 * (2 * √2) * (√2 / 2) = 4 := by
  have h2 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  refine ⟨?_, by linarith⟩
  have := (primer1_obrazec tABC).2; simp only [tABC, Matrix.cons_val, kot_P2, sub_zero, P2_sub] at this ⊢
  obtain ⟨-, -, -, -, n1, n2, n3, -, -, h3, -⟩ := primer1; rw [this, n1, n2, n3, h3, sin_pi_div_four]

/-- Primer 1 (6): osnovnica AB meri 4, višina iz C (razdalja C od premice AB, tj. od osi x) je 2, ploščina 4·2/2 = 4.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer1-smisel
besedilo: »Smisel: osnovnica $AB$ meri $4$, višina iz $C$ je $2$, in $\frac{4 \cdot 2}{2} = 4$.« -/
theorem primer1_smisel : dist (P2 0 0) (P2 4 0) = 4 ∧ Metric.infDist (P2 2 2) {X : R2 | X 1 = 0} = 2 ∧
    tABC.volume = 4 * 2 / 2 ∧ (4 : ℝ) * 2 / 2 = 4 := by
  refine ⟨primer1_dolzini.1, le_antisymm ?_ ?_, ?_, by norm_num⟩
  · refine (Metric.infDist_le_dist_of_mem (show P2 2 0 ∈ {X : R2 | X 1 = 0} by simp)).trans (le_of_eq ?_)
    rw [dist_eq_norm, P2_sub, norm_P2]; norm_num
  · rw [Metric.le_infDist ⟨P2 0 0, by simp⟩]
    intro Y hY; rw [EuclideanSpace.dist_eq]; apply Real.le_sqrt_of_sq_le; simp only [Set.mem_ofPred_eq] at hY
    simp [Fin.sum_univ_two, Real.dist_eq, hY]; positivity
  · rw [primer1_ploscina.1, primer1_ploscina.2]; norm_num

/-- Pogoste napake (1): v Primeru 1 je ⟪AB, AC⟫ = 8, kar ni kosinus; kosinus kota je vedno med −1 in 1 in je za
neničelna vektorja skalarni produkt, deljen s produktom dolžin.
trditev: MAT-SS-3/mesane-naloge-3-letnika#kosinus-brez-dolzin
besedilo: »**Kosinus brez dolžin.** Nekdo zapiše $\cos\alpha = \vec a \cdot \vec b$ in dobi »kosinus« $8$. Skalarni produkt moraš deliti s produktom dolžin; kosinus je vedno med $-1$ in $1$.« -/
theorem kosinus_brez_dolzin (a b : R2) (ha : a ≠ 0) (hb : b ≠ 0) :
    inner ℝ (P2 4 0) (P2 2 2) = (8 : ℝ) ∧ cos (InnerProductGeometry.angle (P2 4 0) (P2 2 2)) ≠ 8 ∧
    cos (InnerProductGeometry.angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧
    -1 ≤ cos (InnerProductGeometry.angle a b) ∧ cos (InnerProductGeometry.angle a b) ≤ 1 :=
  ⟨by rw [inner_P2]; norm_num, fun h => by linarith [cos_le_one (InnerProductGeometry.angle (P2 4 0) (P2 2 2))],
    orodje_kot a b ha hb, neg_one_le_cos _, cos_le_one _⟩
/-- Predpostavki trditve `kosinus_brez_dolzin` se dasta izpolniti. -/
example := kosinus_brez_dolzin (P2 4 0) (P2 2 2) (P2_ne (Or.inl (by norm_num))) (P2_ne (Or.inl (by norm_num)))

/-! ## Primer 2: racionalna neenačba -/

/-- Primer 2 (višja raven), RAČUN: (x + 6)/x > x ⇔ x ∈ (−∞, −2) ∪ (0, 3) (pri x = 0 Lean da (x+6)/x = 0,
zato 0 ni rešitev, kot v lekciji). Koraki: (x + 6)/x − x = (x + 6 − x²)/x, −x² + x + 6 = −(x − 3)(x + 2).
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2
besedilo: »Odgovor: graf je nad premico za $x \in (-\infty, -2) \cup (0, 3)$.« -/
theorem primer2 (x : ℝ) :
    ((x + 6) / x > x ↔ x < -2 ∨ (0 < x ∧ x < 3)) ∧
    (x ≠ 0 → (x + 6) / x - x = (x + 6 - x ^ 2) / x) ∧ -x ^ 2 + x + 6 = -((x - 3) * (x + 2)) := by
  refine ⟨?_, fun hx => by field_simp, by ring⟩
  rcases lt_trichotomy x 0 with h | rfl | h
  · rw [gt_iff_lt, lt_div_iff_of_neg h]
    exact ⟨fun h1 => Or.inl (by nlinarith), by rintro (h1 | ⟨h1, -⟩) <;> nlinarith⟩
  · simp
  · rw [gt_iff_lt, lt_div_iff₀ h]; exact ⟨fun h1 => Or.inr ⟨h, by nlinarith⟩, by rintro (h1 | ⟨-, h1⟩) <;> nlinarith⟩
/-- Predpostavka trditve `primer2` se da izpolniti (x = 4). -/
example := (primer2 4).2.1 (by norm_num)

/-- Primer 2 (obrazec): za x ≠ 0 je graf nad premico, (x + 6)/x > x, natanko pri (x + 6)/x − x > 0; ničli števca po
skupnem imenovalcu sta −2 in 3, pol je 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2-obrazec
besedilo: »neenačba $\dfrac{x + 6}{x} - x > 0$, skupni imenovalec, ničle in poli« -/
theorem primer2_obrazec (x : ℝ) (hx : x ≠ 0) :
    ((x + 6) / x > x ↔ (x + 6) / x - x > 0) ∧ (x + 6) / x - x = (x + 6 - x ^ 2) / x ∧
    ((x + 6) / x - x = 0 ↔ x = -2 ∨ x = 3) := by
  refine ⟨sub_pos.symm, (primer2 x).2.1 hx, ?_⟩
  rw [(primer2 x).2.1 hx, div_eq_zero_iff, show x + 6 - x ^ 2 = -((x - 3) * (x + 2)) by ring]
  simp [hx, sub_eq_zero, add_eq_zero_iff_eq_neg, or_comm]

/-- Primer 2 (1): za x ≠ 0 je (x + 6)/x > x ⇔ (x + 6 − x²)/x > 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2-prenos
besedilo: »Vse prenesemo na levo, da je na desni $0$: $\frac{x + 6 - x^2}{x} > 0$.« -/
theorem primer2_prenos (x : ℝ) (hx : x ≠ 0) : (x + 6) / x > x ↔ (x + 6 - x ^ 2) / x > 0 := by
  rw [(primer2_obrazec x hx).1, (primer2_obrazec x hx).2.1]
/-- Predpostavka trditve `primer2_obrazec` se da izpolniti. -/
example := primer2_obrazec 1 one_ne_zero
example := primer2_prenos 1 one_ne_zero

open Filter Topology in
/-- Primer 2 (2): −x² + x + 6 = −(x − 3)(x + 2), ničli sta natanko −2 in 3; pri 0 je pol (|izraz| → ∞).
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2-nicli-pol
besedilo: »Števec razstavimo: $-x^2 + x + 6 = -(x - 3)(x + 2)$. Ničli sta $-2$ in $3$, pol je $0$.« -/
theorem primer2_nicli_pol : (∀ x : ℝ, -x ^ 2 + x + 6 = -((x - 3) * (x + 2))) ∧
    {x : ℝ | -x ^ 2 + x + 6 = 0} = {-2, 3} ∧ Tendsto (fun x : ℝ => |(x + 6 - x ^ 2) / x|) (𝓝[≠] 0) atTop := by
  refine ⟨fun x => by ring, ?_, ?_⟩
  · ext x; rw [Set.mem_ofPred_eq, (primer2 x).2.2]; simp [sub_eq_zero, add_eq_zero_iff_eq_neg, or_comm]
  · have h1 : Tendsto (fun x : ℝ => |x + 6 - x ^ 2|) (𝓝[≠] 0) (𝓝 6) := by
      have : ContinuousAt (fun x : ℝ => |x + 6 - x ^ 2|) 0 := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    simpa [abs_div, div_eq_mul_inv] using h1.pos_mul_atTop (by norm_num) (tendsto_norm_inv_nhdsNE_zero_atTop (α := ℝ))

/-- Primer 2 (4): −2 in 3 nista rešitvi stroge neenačbe; graf in premica se sekata natanko v (−2, −2) in (3, 3).
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2-stroga
besedilo: »Ničli $-2$ in $3$ nista rešitvi, ker je neenačba stroga (»$>$«, ne »$\ge$«); tam se graf in premica sekata v $(-2, -2)$ in $(3, 3)$.« -/
theorem primer2_stroga : ¬ ((-2 + 6) / (-2 : ℝ) > -2) ∧ ¬ ((3 + 6) / (3 : ℝ) > 3) ∧
    {p : ℝ × ℝ | p.1 ≠ 0 ∧ p.2 = (p.1 + 6) / p.1 ∧ p.2 = p.1} = {(-2, -2), (3, 3)} := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext ⟨x, y⟩; simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]; constructor
  · rintro ⟨h0, h1, rfl⟩; rcases (primer2_obrazec y h0).2.2.1 (by rw [← h1, sub_self]) with h | h <;> simp [h]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Primer 2 (koraka 3, 4): poskusne točke (x + 6 − x²)/x: pri −3 je 2, pri −1 je −4, pri 1 je 6,
pri 4 je −1,5; v ničlah −2 in 3 se graf in premica sekata: f(−2) = −2, f(3) = 3.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer2-tocke
besedilo: »Predznak preverimo na vsakem intervalu s poskusno točko. Pri $x = -3$ je izraz $2 > 0$, pri $x = -1$ je $-4 < 0$, pri $x = 1$ je $6 > 0$, pri $x = 4$ je $-1{,}5 < 0$.« -/
theorem primer2_tocke :
    ((-3 : ℝ) + 6 - (-3) ^ 2) / (-3) = 2 ∧ ((-1 : ℝ) + 6 - (-1) ^ 2) / (-1) = -4 ∧
    ((1 : ℝ) + 6 - 1 ^ 2) / 1 = 6 ∧ ((4 : ℝ) + 6 - 4 ^ 2) / 4 = -1.5 ∧
    ((-2 : ℝ) + 6) / (-2) = -2 ∧ ((3 : ℝ) + 6) / 3 = 3 := by norm_num

/-- Pogoste napake (4): z množenjem z x dobiš x + 6 > x² ⇔ −2 < x < 3, kar ni prava množica rešitev:
izgubiš (−∞, −2) (npr. −3) in dodaš (−2, 0) (npr. −1).
trditev: MAT-SS-3/mesane-naloge-3-letnika#mnozenje-z-imenovalcem
besedilo: »Dobiš $(-2, 3)$: izgubiš interval $(-\infty, -2)$ in po pomoti dodaš $(-2, 0)$.« -/
theorem mnozenje_z_imenovalcem (x : ℝ) :
    (x + 6 > x ^ 2 ↔ -2 < x ∧ x < 3) ∧ ((-3 + 6) / (-3 : ℝ) > -3) ∧ ¬ ((-1 + 6) / (-1 : ℝ) > -1) := by
  refine ⟨⟨fun h => ⟨by nlinarith, by nlinarith⟩, fun ⟨h1, h2⟩ => by nlinarith⟩, by norm_num, by norm_num⟩

/-! ## Primer 3: kozarec za koktajl -/

/-- Primer 3: V = π·16·12/3 = 64π ≈ 201,1, polovica 32π; ρ = 4h/12 = h/3, V_s = π/3·h²/9·h = πh³/27;
πh³/27 = 32π ⇔ h³ = 864 ⇔ h = ∛864 ≈ 9,52 ≈ 9,5 (za realni h), kar je več kot 6.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3
besedilo: »Odgovor: sok natočiš do višine približno $9{,}5\,\mathrm{cm}$ nad konico.« -/
theorem primer3 (h : ℝ) :
    π * 16 * 12 / 3 = 64 * π ∧ |64 * π - 201.1| < 0.05 ∧ 64 * π / 2 = 32 * π ∧ 4 / 12 * h = h / 3 ∧
    π / 3 * (h ^ 2 / 9) * h = π * h ^ 3 / 27 ∧ (π * h ^ 3 / 27 = 32 * π ↔ h ^ 3 = 864) ∧
    (h ^ 3 = 864 ↔ h = (864 : ℝ) ^ ((1 : ℝ) / 3)) ∧ |(864 : ℝ) ^ ((1 : ℝ) / 3) - 9.52| < 0.005 ∧
    |(864 : ℝ) ^ ((1 : ℝ) / 3) - 9.5| < 0.05 ∧ 6 < (864 : ℝ) ^ ((1 : ℝ) / 3) := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; set c := (864 : ℝ) ^ ((1 : ℝ) / 3) with hcdef
  have hc : c ^ 3 = 864 := by rw [hcdef, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have hc0 : 0 < c := by positivity
  have c1 : (9.524 : ℝ) < c := lt_of_pow_lt_pow_left₀ 3 hc0.le (by rw [hc]; norm_num)
  have c2 : c < (9.525 : ℝ) := lt_of_pow_lt_pow_left₀ 3 (by norm_num) (by rw [hc]; norm_num)
  refine ⟨by ring, by rw [abs_lt]; constructor <;> linarith, by ring, by ring, by ring, ?_, ⟨fun hh => ?_, ?_⟩,
    by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by linarith⟩
  · exact ⟨fun hh => by nlinarith, fun hh => by rw [hh]; ring⟩
  · have hh0 : 0 < h := by nlinarith [sq_nonneg h, sq_nonneg (h + 1)]
    exact (pow_left_inj₀ hh0.le hc0.le (by norm_num)).1 (hh.trans hc.symm)
  · rintro rfl; exact hc

/-- Primer 3 (obrazec): stožec ima prostornino πr²v/3; sok do višine h ≤ v je podoben stožec s polmerom ρ, kjer je
ρ/h = r/v.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-obrazec
besedilo: »$V = \dfrac{\pi r^2 v}{3}$; sok tvori podoben stožec s polmerom gladine $\rho$: $\dfrac{\rho}{h} = \dfrac{r}{v}$« -/
theorem primer3_obrazec (r v h : ℝ) (hr : 0 < r) (h0 : 0 < h) (hv : h ≤ v) :
    prost (kozarec r v) = π * r ^ 2 * v / 3 ∧ ∃ ρ, sok r v h = kozarec ρ h ∧ ρ / h = r / v :=
  ⟨prost_kozarca r v hr.le (h0.trans_le hv), r / v * h, sok_stozec r v h h0 hv, by field_simp⟩
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti. -/
example := primer3_obrazec 4 12 6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3 (1): prostornina kozarca r = 4, v = 12 je π·16·12/3 = 64π ≈ 201,1, polovica 32π.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-kozarec
besedilo: »Prostornina kozarca: $V = \frac{\pi \cdot 16 \cdot 12}{3} = 64\pi \approx 201{,}1\,\mathrm{cm^3}$. Polovica je $32\pi\,\mathrm{cm^3}$.« -/
theorem primer3_kozarec : prost (kozarec 4 12) = π * 16 * 12 / 3 ∧ π * 16 * 12 / 3 = 64 * π ∧
    |64 * π - 201.1| < 0.05 ∧ prost (kozarec 4 12) / 2 = 32 * π := by
  rw [prost_kozarca 4 12 (by norm_num) (by norm_num)]
  exact ⟨by ring, by ring, (primer3 0).2.1, by ring⟩

/-- Primer 3 (2): sok do višine h je stožec s polmerom gladine ρ = 4/12·h = h/3.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-gladina
besedilo: »Sok v kozarcu je manjši stožec, podoben celemu. Polmer gladine $\rho$ je zato v istem razmerju: $\rho = \frac{4}{12}h = \frac{h}{3}$.« -/
theorem primer3_gladina (h : ℝ) (h0 : 0 < h) (h12 : h ≤ 12) : sok 4 12 h = kozarec (4 / 12 * h) h ∧ 4 / 12 * h = h / 3 :=
  ⟨sok_stozec 4 12 h h0 h12, by ring⟩

/-- Primer 3 (3): prostornina soka je π/3·h²/9·h = πh³/27.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-sok
besedilo: »Prostornina soka: $V_s = \frac{\pi}{3} \cdot \frac{h^2}{9} \cdot h = \frac{\pi h^3}{27}$.« -/
theorem primer3_sok (h : ℝ) (h0 : 0 < h) (h12 : h ≤ 12) :
    prost (sok 4 12 h) = π / 3 * (h ^ 2 / 9) * h ∧ π / 3 * (h ^ 2 / 9) * h = π * h ^ 3 / 27 :=
  ⟨by rw [prost_soka h h0 h12]; ring, by ring⟩

/-- Primer 3 (4): sok zavzame polovico kozarca ⇔ πh³/27 = 32π ⇔ h³ = 864.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-enacba
besedilo: »Enačba $\frac{\pi h^3}{27} = 32\pi$ da $h^3 = 864$.« -/
theorem primer3_enacba (h : ℝ) (h0 : 0 < h) (h12 : h ≤ 12) :
    (prost (sok 4 12 h) = prost (kozarec 4 12) / 2 ↔ π * h ^ 3 / 27 = 32 * π) ∧
    (π * h ^ 3 / 27 = 32 * π ↔ h ^ 3 = 864) := by
  rw [prost_soka h h0 h12, primer3_kozarec.2.2.2]; exact ⟨Iff.rfl, (primer3 h).2.2.2.2.2.1⟩

/-- Primer 3 (5): kozarec je do polovice poln natanko pri h = ∛864 ≈ 9,52.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-visina
besedilo: »$h = \sqrt[3]{864} \approx 9{,}52\,\mathrm{cm}$.« -/
theorem primer3_visina (h : ℝ) (h0 : 0 < h) (h12 : h ≤ 12) :
    (prost (sok 4 12 h) = prost (kozarec 4 12) / 2 ↔ h = (864 : ℝ) ^ ((1 : ℝ) / 3)) ∧
    |(864 : ℝ) ^ ((1 : ℝ) / 3) - 9.52| < 0.005 := by
  rw [(primer3_enacba h h0 h12).1, (primer3_enacba h h0 h12).2]
  exact ⟨(primer3 h).2.2.2.2.2.2.1, (primer3 h).2.2.2.2.2.2.2.1⟩

/-- Primer 3 (6): gladina na k-kratniku višine (0 < k ≤ 1) da k³ prostornine, polovica višine (6 cm) torej (1/2)³ = 1/8;
polovica prostornine zahteva več kot 6 cm.
trditev: MAT-SS-3/mesane-naloge-3-letnika#primer3-smisel
besedilo: »Smisel: polovica višine bi dala le $\left(\frac{1}{2}\right)^3 = \frac{1}{8}$ prostornine, ker se pri podobnih telesih prostornina spremeni s kubom koeficienta. Zato mora biti gladina precej više od $6\,\mathrm{cm}$.« -/
theorem primer3_smisel (k : ℝ) (h0 : 0 < k) (h1 : k ≤ 1) :
    prost (sok 4 12 (k * 12)) = k ^ 3 * prost (kozarec 4 12) ∧
    prost (sok 4 12 6) = (1 / 2) ^ 3 * prost (kozarec 4 12) ∧ ((1 : ℝ) / 2) ^ 3 = 1 / 8 ∧
    ∀ h, 0 < h → h ≤ 12 → prost (sok 4 12 h) = prost (kozarec 4 12) / 2 → 6 < h := by
  rw [prost_soka _ (by positivity) (by linarith), prost_soka 6 (by norm_num) (by norm_num), primer3_kozarec.1]
  refine ⟨by ring, by ring, by norm_num, fun h h2 h3 h4 => ?_⟩
  rw [← primer3_kozarec.1] at h4; rw [((primer3_visina h h2 h3).1.1 h4)]; exact (primer3 h).2.2.2.2.2.2.2.2.2
/-- Predpostavke trditve `primer3_gladina` se dajo izpolniti (h = 9). -/
example := primer3_gladina 9 (by norm_num) (by norm_num)
example := primer3_sok 9 (by norm_num) (by norm_num)
example := primer3_enacba 9 (by norm_num) (by norm_num)
/-- Meji h = ∛864: 0 < h ≤ 12.
pomozno -/
theorem koren864 : 0 < (864 : ℝ) ^ ((1 : ℝ) / 3) ∧ (864 : ℝ) ^ ((1 : ℝ) / 3) ≤ 12 := by
  have h := abs_lt.1 (primer3 0).2.2.2.2.2.2.2.1; constructor <;> linarith [h.1, h.2]
/-- Predpostavke trditve `primer3_visina` se dajo izpolniti (h = ∛864, sok res zavzame polovico). -/
example := (primer3_visina _ koren864.1 koren864.2).1.2 rfl
example := (primer3_smisel (3 / 4) (by norm_num) (by norm_num)).2.2.2 _ koren864.1 koren864.2
  ((primer3_visina _ koren864.1 koren864.2).1.2 rfl)

/-- Primer 3 (korak 6), Pogoste napake, Pazi na: polovica višine da (1/2)³ = 1/8 prostornine; pri podobnih
telesih s koeficientom k se ploščine pomnožijo s k², prostornine s k³.
trditev: MAT-SS-3/mesane-naloge-3-letnika#podobna-telesa
besedilo: »Pri podobnih telesih se dolžine pomnožijo s $k$, ploščine s $k^2$, prostornine s $k^3$. Stožec, napolnjen do polovice višine, je poln le do osmine.« -/
theorem podobna_telesa (k r v : ℝ) :
    ((1 : ℝ) / 2) ^ 3 = 1 / 8 ∧ π * (k * r) ^ 2 * (k * v) / 3 = k ^ 3 * (π * r ^ 2 * v / 3) ∧
    π * (k * r) ^ 2 = k ^ 2 * (π * r ^ 2) := ⟨by norm_num, by ring, by ring⟩

/-- Korak za korakom (1): kozarec r = 4, v = 12 ima prostornino 64π ≈ 201,1.
trditev: MAT-SS-3/mesane-naloge-3-letnika#stevila-1
besedilo: »Cel kozarec: $r = 4$, $v = 12$, prostornina $64\pi \approx 201{,}1\,\mathrm{cm^3}$.« -/
theorem stevila_1 : prost (kozarec 4 12) = 64 * π ∧ |64 * π - 201.1| < 0.05 :=
  ⟨primer3_kozarec.1.trans primer3_kozarec.2.1, primer3_kozarec.2.2.1⟩

/-- Korak za korakom (2): do višine 6 ima sok polmer gladine 2 in prostornino π·4·6/3 = 8π ≈ 25,1, osmino (ne polovico).
trditev: MAT-SS-3/mesane-naloge-3-letnika#stevila-2
besedilo: »Do višine $6$ (polovica): polmer gladine $2$, prostornina $\frac{\pi \cdot 4 \cdot 6}{3} = 8\pi \approx 25{,}1\,\mathrm{cm^3}$. To je osmina, ne polovica.« -/
theorem stevila_2 : sok 4 12 6 = kozarec 2 6 ∧ prost (sok 4 12 6) = π * 4 * 6 / 3 ∧ π * 4 * 6 / 3 = 8 * π ∧
    |8 * π - 25.1| < 0.05 ∧ prost (sok 4 12 6) = prost (kozarec 4 12) / 8 ∧
    prost (sok 4 12 6) ≠ prost (kozarec 4 12) / 2 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by rw [sok_stozec 4 12 6 (by norm_num) (by norm_num)]; norm_num, ?_⟩
  rw [prost_soka 6 (by norm_num) (by norm_num), stevila_1.1]
  exact ⟨by ring, by ring, by rw [abs_lt]; constructor <;> linarith, by ring, fun h => by linarith⟩

/-- Korak za korakom (3): do višine 9 je polmer 3, prostornina π·9·9/3 = 27π ≈ 84,8 < 32π ≈ 100,5.
trditev: MAT-SS-3/mesane-naloge-3-letnika#stevila-3
besedilo: »Do višine $9$: polmer $3$, prostornina $\frac{\pi \cdot 9 \cdot 9}{3} = 27\pi \approx 84{,}8\,\mathrm{cm^3}$. Še vedno manj kot $32\pi \approx 100{,}5\,\mathrm{cm^3}$.« -/
theorem stevila_3 : sok 4 12 9 = kozarec 3 9 ∧ prost (sok 4 12 9) = π * 9 * 9 / 3 ∧ π * 9 * 9 / 3 = 27 * π ∧
    |27 * π - 84.8| < 0.05 ∧ prost (sok 4 12 9) < 32 * π ∧ |32 * π - 100.5| < 0.05 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by rw [sok_stozec 4 12 9 (by norm_num) (by norm_num)]; norm_num, ?_⟩
  rw [prost_soka 9 (by norm_num) (by norm_num)]
  exact ⟨by ring, by ring, by rw [abs_lt]; constructor <;> linarith, by linarith, by rw [abs_lt]; constructor <;> linarith⟩

/-- Drugače (korak za korakom): h = 6: polmer 2, π·4·6/3 = 8π ≈ 25,1 = 64π/8; h = 9: polmer 3, π·9·9/3 = 27π
≈ 84,8 < 32π ≈ 100,5; h = 10: polmer 10/3, 1000π/27 ≈ 116,4 > 32π; gladina je med 9 in 10.
trditev: MAT-SS-3/mesane-naloge-3-letnika#kozarec-stevila
besedilo: »Gladina je torej med $9$ in $10\,\mathrm{cm}$; natančen račun da $9{,}52\,\mathrm{cm}$.« -/
theorem kozarec_stevila :
    π * 4 * 6 / 3 = 8 * π ∧ 8 * π = 64 * π / 8 ∧ |8 * π - 25.1| < 0.05 ∧ π * 9 * 9 / 3 = 27 * π ∧
    |27 * π - 84.8| < 0.05 ∧ |32 * π - 100.5| < 0.05 ∧ 27 * π < 32 * π ∧
    π * (10 / 3) ^ 2 * 10 / 3 = 1000 * π / 27 ∧ |1000 * π / 27 - 116.4| < 0.05 ∧ 32 * π < 1000 * π / 27 ∧
    (9 : ℝ) < (864 : ℝ) ^ ((1 : ℝ) / 3) ∧ (864 : ℝ) ^ ((1 : ℝ) / 3) < 10 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; have h := primer3 0
  refine ⟨by ring, by ring, ?_, by ring, ?_, ?_, by linarith, by ring, ?_, by linarith, ?_, ?_⟩
  all_goals first
    | (rw [abs_lt]; constructor <;> linarith)
    | (have := h.2.2.2.2.2.2.2.1; rw [abs_lt] at this; linarith [this.1, this.2])

/-! ## Za maturo -/

/-- Naloga 1 (sinusni izrek z očrtanim krogom, Mathlib): v trikotniku s stranico a = 6 nasproti kota 30°
je 2R = a/sin α = 6/(1/2) = 12, R = 6, ploščina kroga πR² = 36π.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga1
besedilo: »Odgovor: polmer očrtanega kroga je $6\,\mathrm{cm}$, ploščina kroga je $36\pi\,\mathrm{cm^2}$.« -/
theorem naloga1 (t : Affine.Triangle ℝ R2) (ha : dist (t.points 0) (t.points 2) = 6)
    (hα : ∠ (t.points 0) (t.points 1) (t.points 2) = 30 * π / 180) :
    (6 : ℝ) / (1 / 2) = 12 ∧ t.circumradius = 6 ∧ π * t.circumradius ^ 2 = 36 * π := by
  have h := ocrtani_krog t; rw [ha, hα, show (30 : ℝ) * π / 180 = π / 6 by ring, sin_pi_div_six] at h
  have hR : t.circumradius = 6 := by linarith
  exact ⟨by norm_num, hR, by rw [hR]; ring⟩
/-- Predpostavke trditve `naloga1` se dajo izpolniti (trikotnik `t30`). -/
example := naloga1 t30 t30_podatki.1 t30_podatki.2

/-- Naloga 1 (1): v trikotniku z a = 6 nasproti kota 30° je a/sin α = 2R in 2R = 6/(1/2) = 12.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga1-izrek
besedilo: »Po sinusnem izreku je $\frac{a}{\sin\alpha} = 2R$, torej $2R = \frac{6}{1/2} = 12\,\mathrm{cm}$.« -/
theorem naloga1_izrek (t : Affine.Triangle ℝ R2) (ha : dist (t.points 0) (t.points 2) = 6)
    (hα : ∠ (t.points 0) (t.points 1) (t.points 2) = 30 * π / 180) :
    dist (t.points 0) (t.points 2) / sin (∠ (t.points 0) (t.points 1) (t.points 2)) = 2 * t.circumradius ∧
    2 * t.circumradius = 6 / (1 / 2) ∧ (6 : ℝ) / (1 / 2) = 12 :=
  ⟨ocrtani_krog t, by rw [(naloga1 t ha hα).2.1]; norm_num, by norm_num⟩

/-- Naloga 1 (2): polmer očrtanega kroga je 6.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga1-polmer
besedilo: »$R = 6\,\mathrm{cm}$.« -/
theorem naloga1_polmer (t : Affine.Triangle ℝ R2) (ha : dist (t.points 0) (t.points 2) = 6)
    (hα : ∠ (t.points 0) (t.points 1) (t.points 2) = 30 * π / 180) : t.circumradius = 6 := (naloga1 t ha hα).2.1

/-- Naloga 1 (3): ploščina (mera) očrtanega kroga je πR² = 36π.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga1-ploscina
besedilo: »Ploščina kroga: $\pi R^2 = 36\pi\,\mathrm{cm^2}$.« -/
theorem naloga1_ploscina (t : Affine.Triangle ℝ R2) (ha : dist (t.points 0) (t.points 2) = 6)
    (hα : ∠ (t.points 0) (t.points 1) (t.points 2) = 30 * π / 180) :
    (MeasureTheory.volume (Metric.closedBall t.circumcenter t.circumradius)).toReal = π * t.circumradius ^ 2 ∧
    π * t.circumradius ^ 2 = 36 * π := by
  refine ⟨?_, (naloga1 t ha hα).2.2⟩
  rw [EuclideanSpace.volume_closedBall_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal t.circumradius_nonneg]
  simp [mul_comm, pi_pos.le]
/-- Predpostavke trditve `naloga1_izrek` se dajo izpolniti (trikotnik `t30`). -/
example := naloga1_izrek t30 t30_podatki.1 t30_podatki.2
example := naloga1_polmer t30 t30_podatki.1 t30_podatki.2
example := naloga1_ploscina t30 t30_podatki.1 t30_podatki.2

/-- Naloga 2 a), RAČUN: p(x) = 2x³ − x² − 2x + 1 = x²(2x − 1) − (2x − 1) = (2x − 1)(x² − 1)
= (2x − 1)(x − 1)(x + 1); ničle so natanko −1, 1/2, 1.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga2a
besedilo: »$x^2(2x - 1) - (2x - 1) = (2x - 1)(x^2 - 1) = (2x - 1)(x - 1)(x + 1)$. 2. a) Ničle so $-1$, $\frac{1}{2}$ in $1$, vse enostavne.« -/
theorem naloga2a (x : ℝ) :
    2 * x ^ 3 - x ^ 2 - 2 * x + 1 = x ^ 2 * (2 * x - 1) - (2 * x - 1) ∧
    x ^ 2 * (2 * x - 1) - (2 * x - 1) = (2 * x - 1) * (x ^ 2 - 1) ∧
    (2 * x - 1) * (x ^ 2 - 1) = (2 * x - 1) * (x - 1) * (x + 1) ∧
    (2 * x ^ 3 - x ^ 2 - 2 * x + 1 = 0 ↔ x = -1 ∨ x = 1 / 2 ∨ x = 1) := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  rw [show 2 * x ^ 3 - x ^ 2 - 2 * x + 1 = 2 * ((x + 1) * ((x - 1 / 2) * (x - 1))) by ring]
  simp [sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Naloga 2 a): razcep p(x) z združevanjem členov.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga2a-razcep
besedilo: »a) Združimo člene: $x^2(2x - 1) - (2x - 1) = (2x - 1)(x^2 - 1) = (2x - 1)(x - 1)(x + 1)$.« -/
theorem naloga2a_razcep (x : ℝ) : 2 * x ^ 3 - x ^ 2 - 2 * x + 1 = x ^ 2 * (2 * x - 1) - (2 * x - 1) ∧
    x ^ 2 * (2 * x - 1) - (2 * x - 1) = (2 * x - 1) * (x ^ 2 - 1) ∧
    (2 * x - 1) * (x ^ 2 - 1) = (2 * x - 1) * (x - 1) * (x + 1) := ⟨by ring, by ring, by ring⟩

/-- Naloga 2 b), RAČUN: p(x) < 0 ⇔ x ∈ (−∞, −1) ∪ (1/2, 1); predznaki: pozitiven nad 1, negativen na
(1/2, 1), pozitiven na (−1, 1/2), negativen pod −1.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga2b
besedilo: »b) $p(x) < 0$ za $x \in (-\infty, -1) \cup \left(\frac{1}{2}, 1\right)$.« -/
theorem naloga2b (x : ℝ) : 2 * x ^ 3 - x ^ 2 - 2 * x + 1 < 0 ↔ x < -1 ∨ (1 / 2 < x ∧ x < 1) := by
  rw [show 2 * x ^ 3 - x ^ 2 - 2 * x + 1 = (2 * x - 1) * (x - 1) * (x + 1) by ring]; constructor
  · intro h; by_contra hc; push Not at hc; rcases le_or_gt x (1 / 2) with hx | hx
    · nlinarith [mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 1 - 2 * x) (by linarith : (0:ℝ) ≤ 1 - x))
        (by linarith : (0:ℝ) ≤ x + 1)]
    · nlinarith [mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 2 * x - 1) (sub_nonneg.2 (hc.2 hx)))
        (by linarith : (0:ℝ) ≤ x + 1)]
  · rintro (h | ⟨h1, h2⟩)
    · exact mul_neg_of_pos_of_neg (by nlinarith) (by linarith)
    · exact mul_neg_of_neg_of_pos (by nlinarith) (by linarith)

/-- Naloga 2 c): p(cos x) = 0 ⇔ cos x je ničla polinoma: −1, 1/2 ali 1 (za vsak x).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga2c-nicle
besedilo: »c) Za $t = \cos x$ mora biti $t$ ničla polinoma: $\cos x = -1$, $\cos x = \frac{1}{2}$ ali $\cos x = 1$.« -/
theorem naloga2c_nicle (x : ℝ) : 2 * cos x ^ 3 - cos x ^ 2 - 2 * cos x + 1 = 0 ↔
    cos x = -1 ∨ cos x = 1 / 2 ∨ cos x = 1 := (naloga2a (cos x)).2.2.2
/-- Na [0, 2π) velja cos x = cos y (y ∈ [0, π]) natanko za x = y ali x = 2π − y.
pomozno -/
theorem cos_eq_na_intervalu {x y : ℝ} (hx0 : 0 ≤ x) (hx : x < 2 * π) (hy0 : 0 ≤ y) (hy : y ≤ π) :
    cos x = cos y ↔ x = y ∨ x = 2 * π - y := by
  constructor
  · intro h; rcases le_total x π with hp | hp
    · exact Or.inl (injOn_cos ⟨hx0, hp⟩ ⟨hy0, hy⟩ h)
    · have := injOn_cos (x₁ := 2 * π - x) ⟨by linarith, by linarith⟩ ⟨hy0, hy⟩ (by rw [cos_two_pi_sub]; exact h)
      right; linarith
  · rintro (rfl | rfl)
    · rfl
    · rw [cos_two_pi_sub]

/-- Naloga 2 c), RAČUN: p(cos x) = 0 na [0, 2π) ⇔ cos x ∈ {−1, 1/2, 1} ⇔ x ∈ {0, π/3, π, 5π/3}.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga2c
besedilo: »c) Na $[0, 2\pi)$: $\cos x = 1$ da $x = 0$; $\cos x = -1$ da $x = \pi$; $\cos x = \frac{1}{2}$ da $x = \frac{\pi}{3}$ in $x = \frac{5\pi}{3}$.« -/
theorem naloga2c (x : ℝ) (hx0 : 0 ≤ x) (hx : x < 2 * π) :
    (2 * cos x ^ 3 - cos x ^ 2 - 2 * cos x + 1 = 0 ↔ cos x = -1 ∨ cos x = 1 / 2 ∨ cos x = 1) ∧
    (2 * cos x ^ 3 - cos x ^ 2 - 2 * cos x + 1 = 0 ↔ x = 0 ∨ x = π / 3 ∨ x = π ∨ x = 5 * π / 3) := by
  have hp := pi_pos
  have e1 : cos x = 1 ↔ x = 0 := by
    rw [← cos_zero, cos_eq_na_intervalu hx0 hx le_rfl hp.le]; exact ⟨fun h => h.elim id fun h => by linarith, Or.inl⟩
  have e2 : cos x = -1 ↔ x = π := by
    rw [← cos_pi, cos_eq_na_intervalu hx0 hx hp.le le_rfl]; exact ⟨fun h => h.elim id fun h => by linarith, Or.inl⟩
  have e3 : cos x = 1 / 2 ↔ x = π / 3 ∨ x = 5 * π / 3 := by
    rw [← cos_pi_div_three, cos_eq_na_intervalu hx0 hx (by positivity) (by linarith),
      show 2 * π - π / 3 = 5 * π / 3 by ring]
  refine ⟨(naloga2a (cos x)).2.2.2, ?_⟩; rw [(naloga2a (cos x)).2.2.2, e1, e2, e3]; tauto
/-- Predpostavke trditve `naloga2c` se dajo izpolniti (x = π). -/
example := naloga2c π pi_pos.le (by linarith [pi_pos])

/-- Naloga 3 (a = 6, s = 8): polovica diagonale 6√2/2 = 3√2 ≈ 4,24; v = √(64 − 18) = √46 ≈ 6,78;
V = 36√46/3 = 12√46 ≈ 81,39. (Kot φ = arccos(3√2/8) je v `naloga3b`.)
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3
besedilo: »$V = \frac{a^2 v}{3} = \frac{36\sqrt{46}}{3} = 12\sqrt{46} \approx 81{,}39\,\mathrm{cm^3}$« -/
theorem naloga3 :
    6 * √2 / 2 = 3 * √2 ∧ |3 * √2 - 4.24| < 0.005 ∧ (8 : ℝ) ^ 2 - (3 * √2) ^ 2 = 64 - 18 ∧
    (64 : ℝ) - 18 = 46 ∧ |√46 - 6.78| < 0.005 ∧ (6 : ℝ) ^ 2 * √46 / 3 = 36 * √46 / 3 ∧
    36 * √46 / 3 = 12 * √46 ∧ |12 * √46 - 81.39| < 0.005 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje; have h2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have a1 : (6.78232 : ℝ) < √46 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : √46 < (6.78233 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by ring, by rw [abs_lt]; constructor <;> linarith, by rw [mul_pow, h2]; norm_num, by norm_num,
    by rw [abs_lt]; constructor <;> linarith, by norm_num, by ring, by rw [abs_lt]; constructor <;> linarith⟩

/-- Naloga 3 b), RAČUN: φ = arccos(3√2/8) ≈ 57,97° (= 90° − arcsin(3√2/8)).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3b
besedilo: »b) Kot $\varphi$ med robom in osnovno ploskvijo je kot med robom in njegovo projekcijo: $\cos\varphi = \frac{3\sqrt{2}}{8}$, zato $\varphi \approx 57{,}97^\circ$.« -/
theorem naloga3b : |arccos (3 * √2 / 8) * 180 / π - 57.97| < 0.005 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje
  have h := arcsin_stopinje (y := 3 * √2 / 8) (D := 32.03) (e := 0.005) (y₁ := 3 * 1.41421356 / 8)
    (y₂ := 3 * 1.41421357 / 8) ((32.03 - 0.005) * 3.141593 / 180) ((32.03 + 0.005) * 3.141592 / 180)
    (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
    (by linarith) (by norm_num [sZg]) (by norm_num [sSp])
  have hpi : arccos (3 * √2 / 8) * 180 / π = 90 - arcsin (3 * √2 / 8) * 180 / π := by
    rw [arccos_eq_pi_div_two_sub_arcsin]; field_simp; ring
  rw [hpi]; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- Točka prostora (x, y, z); osnovna ploskev piramide je kvadrat (0,0,0), (6,0,0), (6,6,0), (0,6,0) v ravnini z = 0. -/
@[expose] noncomputable def P3 (x y z : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[x, y, z]
/-- Skalarni produkt in razdalja po koordinatah.
pomozno -/
theorem P3_racun (a b c d e f : ℝ) : inner ℝ (P3 a b c) (P3 d e f) = a * d + b * e + c * f ∧
    dist (P3 a b c) (P3 d e f) = √((a - d) ^ 2 + (b - e) ^ 2 + (c - f) ^ 2) ∧
    P3 a b c - P3 d e f = P3 (a - d) (b - e) (c - f) := by
  refine ⟨?_, ?_, by ext i; fin_cases i <;> simp [P3]⟩
  · simp [P3, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_three, dotProduct]; ring
  · rw [EuclideanSpace.dist_eq]; simp [P3, Fin.sum_univ_three, Real.dist_eq, sq_abs]

/-- Naloga 3 a), 1. korak: vrh (3, 3, v) se pravokotno projicira v središče kvadrata (3, 3, 0), zato je projekcija
stranskega roba polovica diagonale, 6√2/2 = 3√2 ≈ 4,24.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3-projekcija
besedilo: »a) Projekcija stranskega roba na osnovno ploskev je polovica diagonale kvadrata: $\frac{a\sqrt{2}}{2} = 3\sqrt{2} \approx 4{,}24\,\mathrm{cm}$.« -/
theorem naloga3_projekcija (v : ℝ) : (∀ x y, inner ℝ (P3 3 3 v - P3 3 3 0) (P3 x y 0 - P3 3 3 0) = 0) ∧
    dist (P3 0 0 0) (P3 3 3 0) = dist (P3 0 0 0) (P3 6 6 0) / 2 ∧ dist (P3 0 0 0) (P3 3 3 0) = 6 * √2 / 2 ∧
    6 * √2 / 2 = 3 * √2 ∧ |3 * √2 - 4.24| < 0.005 := by
  have d (a : ℝ) (ha : 0 ≤ a) : dist (P3 0 0 0) (P3 a a 0) = a * √2 := by
    rw [(P3_racun ..).2.1, show (0 - a) ^ 2 + (0 - a) ^ 2 + (0 - 0) ^ 2 = a ^ 2 * 2 by ring, Real.sqrt_mul (sq_nonneg a),
      Real.sqrt_sq ha]
  refine ⟨fun x y => ?_, ?_, ?_, by ring, naloga3.2.1⟩
  · rw [(P3_racun ..).2.2, (P3_racun ..).2.2, (P3_racun ..).1]; ring
  · rw [d 3 (by norm_num), d 6 (by norm_num)]; ring
  · rw [d 3 (by norm_num)]; ring

/-- Naloga 3 a), 2. korak: stranski rob meri 8 natanko pri višini v = √(64 − 18) = √46 ≈ 6,78 (v > 0); rob, višina in
polovica diagonale tvorijo pravokotni trikotnik, v² + (3√2)² = 8².
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3-visina
besedilo: »a) Stranski rob, višina in polovica diagonale tvorijo pravokotni trikotnik: $v = \sqrt{64 - 18} = \sqrt{46} \approx 6{,}78\,\mathrm{cm}$.« -/
theorem naloga3_visina (v : ℝ) (hv : 0 < v) :
    (dist (P3 0 0 0) (P3 3 3 v) = 8 ↔ v ^ 2 + (3 * √2) ^ 2 = 8 ^ 2) ∧
    (dist (P3 0 0 0) (P3 3 3 v) = 8 ↔ v = √(64 - 18)) ∧ √(64 - 18 : ℝ) = √46 ∧ |√46 - 6.78| < 0.005 := by
  have h2 : (3 * √2) ^ 2 = 18 := by rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have h : dist (P3 0 0 0) (P3 3 3 v) = 8 ↔ v ^ 2 + (3 * √2) ^ 2 = 8 ^ 2 := by
    rw [(P3_racun ..).2.1, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num), h2]
    constructor <;> intro h <;> linarith
  refine ⟨h, ?_, by norm_num, naloga3.2.2.2.2.1⟩
  rw [h, h2, eq_comm (a := v), Real.sqrt_eq_iff_mul_self_eq (by norm_num) hv.le]
  constructor <;> intro h <;> linarith

/-- Naloga 3 b): kot med stranskim robom in njegovo projekcijo ima kosinus 3√2/8, torej je φ = arccos(3√2/8) ≈ 57,97°.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3-kot
besedilo: »$\cos\varphi = \frac{3\sqrt{2}}{8}$, zato $\varphi \approx 57{,}97^\circ$.« -/
theorem naloga3_kot (v : ℝ) (hs : dist (P3 0 0 0) (P3 3 3 v) = 8) :
    cos (∠ (P3 3 3 0) (P3 0 0 0) (P3 3 3 v)) = 3 * √2 / 8 ∧
    |∠ (P3 3 3 0) (P3 0 0 0) (P3 3 3 v) * 180 / π - 57.97| < 0.005 := by
  have h2 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have hc : inner ℝ (P3 3 3 0 -ᵥ P3 0 0 0) (P3 3 3 v -ᵥ P3 0 0 0) /
      (‖P3 3 3 0 -ᵥ P3 0 0 0‖ * ‖P3 3 3 v -ᵥ P3 0 0 0‖) = 3 * √2 / 8 := by
    rw [← dist_eq_norm_vsub, ← dist_eq_norm_vsub, dist_comm, dist_comm (P3 3 3 v), hs, (naloga3_projekcija v).2.2.1,
      vsub_eq_sub, vsub_eq_sub, (P3_racun ..).2.2, (P3_racun ..).2.2, (P3_racun ..).1]
    field_simp; nlinarith
  refine ⟨by rw [EuclideanGeometry.angle, cos_angle, hc], ?_⟩
  rw [EuclideanGeometry.angle, InnerProductGeometry.angle, hc]; exact naloga3b
/-- Predpostavka trditve `naloga3_visina` se da izpolniti (v = √46). -/
example := naloga3_visina (√46) (by positivity)
example := naloga3_kot (√(64 - 18)) (((naloga3_visina _ (Real.sqrt_pos.2 (by norm_num))).2.1).2 rfl)

/-- Naloga 3 c): piramida s kvadratom 6 × 6 (vrh v izhodišču, osnovna ploskev v višini √46; središče nad vrhom) ima
prostornino 36√46/3 = 12√46 ≈ 81,39.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga3-prostornina
besedilo: »c) $V = \frac{a^2 v}{3} = \frac{36\sqrt{46}}{3} = 12\sqrt{46} \approx 81{,}39\,\mathrm{cm^3}$.« -/
theorem naloga3_prostornina :
    (MeasureTheory.volume (telo (Set.Icc (-3 : ℝ) 3 ×ˢ Set.Icc (-3 : ℝ) 3) √46)).toReal = 6 ^ 2 * √46 / 3 ∧
    (6 : ℝ) ^ 2 * √46 / 3 = 36 * √46 / 3 ∧ 36 * √46 / 3 = 12 * √46 ∧ |12 * √46 - 81.39| < 0.005 := by
  refine ⟨?_, by norm_num, by ring, naloga3.2.2.2.2.2.2.2⟩
  rw [prostornina_telesa (by simp) _ (measurableSet_Icc.prod measurableSet_Icc) _ (by positivity),
    MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, ENNReal.toReal_mul,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal (by norm_num), ENNReal.toReal_ofReal (by positivity)]
  ring

/-- Naloga 4 a), b): x² + y² − 6x − 4y + 8 = 0 ⇔ (x − 3)² + (y − 2)² = 9 + 4 − 8 = 5 (S(3, 2), r = √5);
z y = x: 2x² − 10x + 8 = 0 ⇔ x² − 5x + 4 = 0 ⇔ x = 1 ∨ x = 4, presečišči A(1, 1), B(4, 4).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4ab
besedilo: »Dopolnimo do popolnih kvadratov: $(x - 3)^2 + (y - 2)^2 = 9 + 4 - 8 = 5$. Središče je $S(3, 2)$, polmer $r = \sqrt{5}$. 2. b) Vstavimo $y = x$: $2x^2 - 10x + 8 = 0$ oziroma $x^2 - 5x + 4 = 0$, torej $x = 1$ ali $x = 4$. Presečišči sta $A(1, 1)$ in $B(4, 4)$.« -/
theorem naloga4ab (x y : ℝ) :
    (x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ↔ (x - 3) ^ 2 + (y - 2) ^ 2 = 5) ∧ (9 : ℝ) + 4 - 8 = 5 ∧
    (x ^ 2 + x ^ 2 - 6 * x - 4 * x + 8 = 0 ↔ 2 * x ^ 2 - 10 * x + 8 = 0) ∧
    (2 * x ^ 2 - 10 * x + 8 = 0 ↔ x ^ 2 - 5 * x + 4 = 0) ∧ (x ^ 2 - 5 * x + 4 = 0 ↔ x = 1 ∨ x = 4) ∧
    ((x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ∧ y = x) ↔ (x = 1 ∧ y = 1) ∨ (x = 4 ∧ y = 4)) := by
  have hq : x ^ 2 - 5 * x + 4 = 0 ↔ x = 1 ∨ x = 4 := by rw [← nic_produkt]; ring_nf
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, hq, ?_⟩
  constructor
  · rintro ⟨h, rfl⟩; rcases hq.1 (by linarith) with rfl | rfl <;> simp
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Naloga 4 a): krivulja K je krožnica s središčem S(3, 2) in polmerom √5.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4a
besedilo: »a) Dopolnimo do popolnih kvadratov: $(x - 3)^2 + (y - 2)^2 = 9 + 4 - 8 = 5$. Središče je $S(3, 2)$, polmer $r = \sqrt{5}$.« -/
theorem naloga4a (x y : ℝ) : (x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ↔ (x - 3) ^ 2 + (y - 2) ^ 2 = 9 + 4 - 8) ∧
    (9 : ℝ) + 4 - 8 = 5 ∧ ((x - 3) ^ 2 + (y - 2) ^ 2 = 9 + 4 - 8 ↔ P2 x y ∈ Metric.sphere (P2 3 2) √5) := by
  rw [na_kroznici _ _ _ _ _ (by positivity), Real.sq_sqrt (by norm_num)]
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Naloga 4 b): y = x da 2x² − 10x + 8 = 0 ⇔ x² − 5x + 4 = 0 ⇔ x = 1 ali x = 4; skupni točki sta natanko A(1, 1), B(4, 4).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4b
besedilo: »b) Vstavimo $y = x$: $2x^2 - 10x + 8 = 0$ oziroma $x^2 - 5x + 4 = 0$, torej $x = 1$ ali $x = 4$. Presečišči sta $A(1, 1)$ in $B(4, 4)$.« -/
theorem naloga4b (x y : ℝ) : (P2 x x ∈ Metric.sphere (P2 3 2) √5 ↔ 2 * x ^ 2 - 10 * x + 8 = 0) ∧
    (2 * x ^ 2 - 10 * x + 8 = 0 ↔ x ^ 2 - 5 * x + 4 = 0) ∧ (x ^ 2 - 5 * x + 4 = 0 ↔ x = 1 ∨ x = 4) ∧
    ((P2 x y ∈ Metric.sphere (P2 3 2) √5 ∧ y = x) ↔ (x = 1 ∧ y = 1) ∨ (x = 4 ∧ y = 4)) := by
  obtain ⟨-, -, h1, h2, h3, h4⟩ := naloga4ab x y
  rw [← (naloga4a x x).2.2, ← (naloga4a x x).1, ← (naloga4a x y).2.2, ← (naloga4a x y).1]; exact ⟨h1, h2, h3, h4⟩

/-- Naloga 4 c), RAČUN: SA = (−2, −1), SB = (1, 2), ⟪SA, SB⟫ = −2 − 2 = −4, |SA| = |SB| = √5,
cos ∠ASB = −4/(√5·√5) = −4/5; kot je top (> 90°).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4c
besedilo: »c) $\cos\angle ASB = \frac{-4}{\sqrt{5} \cdot \sqrt{5}} = -\frac{4}{5}$; kot je top.« -/
theorem naloga4c :
    P2 1 1 - P2 3 2 = P2 (-2) (-1) ∧ P2 4 4 - P2 3 2 = P2 1 2 ∧ inner ℝ (P2 (-2) (-1)) (P2 1 2) = -2 - 2 ∧
    (-2 : ℝ) - 2 = -4 ∧ ‖P2 (-2) (-1)‖ = √5 ∧ ‖P2 1 2‖ = √5 ∧
    cos (InnerProductGeometry.angle (P2 (-2) (-1)) (P2 1 2)) = -4 / (√5 * √5) ∧ -4 / (√5 * √5) = (-4 : ℝ) / 5 ∧
    π / 2 < InnerProductGeometry.angle (P2 (-2) (-1)) (P2 1 2) ∧ ((-2) * 1 + (-1) * 2) / 5 = (-4 : ℝ) / 5 := by
  have n1 : ‖P2 (-2) (-1)‖ = √5 := by rw [norm_P2]; norm_num
  have n2 : ‖P2 1 2‖ = √5 := by rw [norm_P2]; norm_num
  have i1 : inner ℝ (P2 (-2) (-1)) (P2 1 2) = -2 - 2 := by rw [inner_P2]; norm_num
  have h5 : √5 * √5 = 5 := Real.mul_self_sqrt (by norm_num)
  refine ⟨by rw [P2_sub]; norm_num, by rw [P2_sub]; norm_num, i1, by norm_num, n1, n2,
    by rw [cos_angle, i1, n1, n2]; norm_num, by rw [h5], ?_, by norm_num⟩
  rw [← inner_neg_iff_pi_div_two_lt_angle, i1]; norm_num

/-- Naloga 4 c): vektorja iz S do A in B, ⟪SA, SB⟫ = −2 − 2 = −4, dolžini √5.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4c-vektorja
besedilo: »c) $\vec{SA} = (-2, -1)$, $\vec{SB} = (1, 2)$, skalarni produkt $-2 - 2 = -4$, dolžini sta $\sqrt{5}$.« -/
theorem naloga4c_vektorja : P2 1 1 - P2 3 2 = P2 (-2) (-1) ∧ P2 4 4 - P2 3 2 = P2 1 2 ∧
    inner ℝ (P2 1 1 - P2 3 2) (P2 4 4 - P2 3 2) = -2 - 2 ∧ (-2 : ℝ) - 2 = -4 ∧
    ‖P2 1 1 - P2 3 2‖ = √5 ∧ ‖P2 4 4 - P2 3 2‖ = √5 := by
  obtain ⟨h1, h2, h3, h4, h5, h6, -⟩ := naloga4c; rw [h1, h2]; exact ⟨rfl, rfl, h3, h4, h5, h6⟩

/-- Naloga 4 d): tangenta v A je pravokotna na SA = (−2, −1): −2(x − 1) − (y − 1) = 0 ⇔ y = −2x + 3; premica
ima s krožnico le točko A (dotik).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4d
besedilo: »d) Tangenta v $A$ je pravokotna na polmer $\vec{SA} = (-2, -1)$, ki je njen normalni vektor: $-2(x - 1) - (y - 1) = 0$, torej $y = -2x + 3$.« -/
theorem naloga4d (x y : ℝ) :
    (-2 * (x - 1) - (y - 1) = 0 ↔ y = -2 * x + 3) ∧
    ((x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ∧ y = -2 * x + 3) ↔ x = 1 ∧ y = 1) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩; constructor
  · rintro ⟨h, rfl⟩
    have hx : x = 1 := by nlinarith [pow_eq_zero_iff (n := 2) (a := x - 1) two_ne_zero |>.1 (by nlinarith)]
    exact ⟨hx, by rw [hx]; norm_num⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 4 e), RAČUN: sin ∠ASB = √(1 − 16/25) = 3/5 (kot je med 0° in 180°, sinus je pozitiven),
S = ½·√5·√5·3/5 = ½·5·3/5 = 3/2 (preizkus z determinanto: |(−2)·2 − (−1)·1|/2 = 3/2).
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4e
besedilo: »$\sin\angle ASB = \sqrt{1 - \frac{16}{25}} = \frac{3}{5}$. 7. e) $S_{ASB} = \frac{1}{2} \cdot \sqrt{5} \cdot \sqrt{5} \cdot \frac{3}{5} = \frac{3}{2}$.« -/
theorem naloga4e :
    sin (InnerProductGeometry.angle (P2 (-2) (-1)) (P2 1 2)) = √(1 - 16 / 25) ∧ √(1 - 16 / 25 : ℝ) = 3 / 5 ∧
    1 / 2 * √5 * √5 * (3 / 5) = (3 : ℝ) / 2 ∧ 1 / 2 * 5 * (3 / 5) = (3 : ℝ) / 2 ∧
    |(-2) * 2 - (-1) * 1| / 2 = (3 : ℝ) / 2 := by
  have hc := (naloga4c).2.2.2.2.2.2.1; have h5 : √5 * √5 = 5 := Real.mul_self_sqrt (by norm_num)
  refine ⟨?_, ?_, by nlinarith, by norm_num, by norm_num [abs_of_neg]⟩
  · rw [InnerProductGeometry.angle, sin_arccos, ← cos_angle, hc, h5]; norm_num
  · rw [show (1 - 16 / 25 : ℝ) = (3 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Naloga 4 e): kot ASB leži med 0° in 180°, njegov sinus je pozitiven in enak √(1 − 16/25) = 3/5.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4e-sinus
besedilo: »e) Kot trikotnika leži med $0^\circ$ in $180^\circ$, zato je njegov sinus pozitiven: $\sin\angle ASB = \sqrt{1 - \frac{16}{25}} = \frac{3}{5}$.« -/
theorem naloga4e_sinus : 0 < ∠ (P2 1 1) (P2 3 2) (P2 4 4) ∧ ∠ (P2 1 1) (P2 3 2) (P2 4 4) < π ∧
    0 < sin (∠ (P2 1 1) (P2 3 2) (P2 4 4)) ∧ sin (∠ (P2 1 1) (P2 3 2) (P2 4 4)) = √(1 - 16 / 25) ∧
    √(1 - 16 / 25 : ℝ) = 3 / 5 := by
  have e : ∠ (P2 1 1) (P2 3 2) (P2 4 4) = InnerProductGeometry.angle (P2 (-2) (-1)) (P2 1 2) := by
    rw [kot_P2]; norm_num
  have hs : 0 < sin (∠ (P2 1 1) (P2 3 2) (P2 4 4)) := by rw [e, naloga4e.1, naloga4e.2.1]; norm_num
  refine ⟨lt_of_le_of_ne (angle_nonneg _ _ _) fun h => ?_, lt_of_le_of_ne (angle_le_pi _ _ _) fun h => ?_, hs,
    e ▸ naloga4e.1, naloga4e.2.1⟩
  · rw [← h, sin_zero] at hs; exact lt_irrefl _ hs
  · rw [h, sin_pi] at hs; exact lt_irrefl _ hs

/-- Naloga 4 e): ploščina trikotnika ASB je ½·√5·√5·3/5 = 3/2.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4e-ploscina
besedilo: »e) $S_{ASB} = \frac{1}{2} \cdot \sqrt{5} \cdot \sqrt{5} \cdot \frac{3}{5} = \frac{3}{2}$.« -/
theorem naloga4e_ploscina : tSAB.volume = 1 / 2 * √5 * √5 * (3 / 5) ∧ 1 / 2 * √5 * √5 * (3 / 5) = (3 : ℝ) / 2 := by
  refine ⟨?_, naloga4e.2.2.1⟩; have h := (primer1_obrazec tSAB).2; simp only [tSAB, Matrix.cons_val] at h ⊢
  rw [h, naloga4c_vektorja.2.2.2.2.1, naloga4c_vektorja.2.2.2.2.2, naloga4e_sinus.2.2.2.1, naloga4e.2.1]

/-- Naloga 4 (odgovor): K je krožnica S(3, 2), √5; presečišči s premico y = x sta (1, 1) in (4, 4); cos ∠ASB = −4/5; premica
y = −2x + 3 ima s K le točko A; ploščina trikotnika je 3/2.
trditev: MAT-SS-3/mesane-naloge-3-letnika#naloga4-odgovor
besedilo: »Odgovor: $S(3, 2)$, $r = \sqrt{5}$; $A(1, 1)$, $B(4, 4)$; $\cos\angle ASB = -\frac{4}{5}$; tangenta $y = -2x + 3$; ploščina $\frac{3}{2}$ kvadratne enote.« -/
theorem naloga4_odgovor : (∀ x y : ℝ, x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ↔ P2 x y ∈ Metric.sphere (P2 3 2) √5) ∧
    (∀ x y : ℝ, (P2 x y ∈ Metric.sphere (P2 3 2) √5 ∧ y = x) ↔ (x = 1 ∧ y = 1) ∨ (x = 4 ∧ y = 4)) ∧
    cos (∠ (P2 1 1) (P2 3 2) (P2 4 4)) = -(4 / 5) ∧
    (∀ x y : ℝ, (P2 x y ∈ Metric.sphere (P2 3 2) √5 ∧ y = -2 * x + 3) ↔ x = 1 ∧ y = 1) ∧ tSAB.volume = 3 / 2 := by
  have hk : ∀ x y : ℝ, x ^ 2 + y ^ 2 - 6 * x - 4 * y + 8 = 0 ↔ P2 x y ∈ Metric.sphere (P2 3 2) √5 :=
    fun x y => (naloga4a x y).1.trans (naloga4a x y).2.2
  refine ⟨hk, fun x y => (naloga4b x y).2.2.2, ?_, fun x y => by rw [← hk]; exact (naloga4d x y).2,
    naloga4e_ploscina.1.trans naloga4e_ploscina.2⟩
  obtain ⟨-, -, -, -, -, -, h1, h2, -⟩ := naloga4c; rw [kot_P2]; norm_num at h1 h2 ⊢; exact h1

/-! ## Preveri se -/

/-- Preveri se (1): p(x) = 0,5(x + 2)(x − 1)(x − 3) ima ničle −2, 1, 3 in p(0) = 3; (x + 2)(x − 1)(x − 3) ima
pri 0 vrednost 6; 0,5(x − 2)(x + 1)(x + 3) pri −2 ni 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#graf
besedilo: »Ničle $-2$, $1$, $3$ dajo faktorje $(x + 2)(x - 1)(x - 3)$, ki imajo pri $x = 0$ vrednost $6$. Z grafa je $p(0) = 3$, zato je vodilni koeficient $0{,}5$.« -/
theorem graf :
    (0.5 : ℝ) * (-2 + 2) * (-2 - 1) * (-2 - 3) = 0 ∧ (0.5 : ℝ) * (1 + 2) * (1 - 1) * (1 - 3) = 0 ∧
    (0.5 : ℝ) * (3 + 2) * (3 - 1) * (3 - 3) = 0 ∧ (0.5 : ℝ) * (0 + 2) * (0 - 1) * (0 - 3) = 3 ∧
    ((0 : ℝ) + 2) * (0 - 1) * (0 - 3) = 6 ∧ (0.5 : ℝ) * (-2 - 2) * (-2 + 1) * (-2 + 3) ≠ 0 := by norm_num

/-- Preveri se (1), napačni predpis 0,5(x − 2)(x + 1)(x + 3): faktor x + 2 je pri −2 enak 0, faktor x − 2 pa ne; predpis
pri −2 ni 0.
trditev: MAT-SS-3/mesane-naloge-3-letnika#graf-faktor
besedilo: »Ničla $-2$ da faktor $x + 2$, ne $x - 2$: pri $x = -2$ mora biti faktor enak $0$.« -/
theorem graf_faktor : (∀ x : ℝ, x + 2 = 0 ↔ x = -2) ∧ (-2 : ℝ) + 2 = 0 ∧ (-2 : ℝ) - 2 ≠ 0 ∧
    0.5 * ((-2 : ℝ) - 2) * (-2 + 1) * (-2 + 3) ≠ 0 :=
  ⟨fun _ => add_eq_zero_iff_eq_neg, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se (1), napačni predpis (x + 2)(x − 1)(x − 3): ničle so prave (−2, 1, 3), a p(0) = 6 ≠ 3; k(x + 2)(x − 1)(x − 3)
ima pri 0 vrednost 3 natanko za k = 0,5.
trditev: MAT-SS-3/mesane-naloge-3-letnika#graf-vodilni
besedilo: »Ničle so prave, a ta polinom ima $p(0) = 6$. Graf seka os $y$ pri $3$, zato je pred faktorji $0{,}5$.« -/
theorem graf_vodilni : (∀ x : ℝ, (x + 2) * (x - 1) * (x - 3) = 0 ↔ x = -2 ∨ x = 1 ∨ x = 3) ∧
    ((0 : ℝ) + 2) * (0 - 1) * (0 - 3) = 6 ∧ (6 : ℝ) ≠ 3 ∧ ∀ k : ℝ, k * (0 + 2) * (0 - 1) * (0 - 3) = 3 ↔ k = 0.5 := by
  refine ⟨fun x => by simp [sub_eq_zero, add_eq_zero_iff_eq_neg, or_assoc], by norm_num, by norm_num, fun k => ?_⟩
  constructor <;> intro h <;> linarith

/-- Preveri se (2), RAČUN: do treh četrtin višine je (3/4)³ = 27/64 ≈ 0,42, torej ≈ 42,2 % (42,19);
napačna: 75 % in (3/4)² = 56,25 % ≈ 56 %.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tri-cetrtine
besedilo: »$\left(\frac{3}{4}\right)^3 = \frac{27}{64} \approx 0{,}42$« -/
theorem tri_cetrtine :
    ((3 : ℝ) / 4) ^ 3 = 27 / 64 ∧ |(27 : ℝ) / 64 - 0.42| < 0.005 ∧ |((3 : ℝ) / 4) ^ 3 * 100 - 42.2| < 0.05 ∧
    |((3 : ℝ) / 4) ^ 3 * 100 - 42.19| < 0.005 ∧ ((3 : ℝ) / 4) ^ 2 * 100 = 56.25 := by
  norm_num [abs_lt]

/-- Preveri se (3): ničle polinoma pekača so natanko 10 − 5√3 ≈ 1,34, 10 in 10 + 5√3 ≈ 18,66; vse tri so pozitivne.
trditev: MAT-SS-3/mesane-naloge-3-letnika#tri-pozitivne
besedilo: »Polinom tretje stopnje ima lahko tri pozitivne ničle, ta jih tudi ima: $1{,}34$; $10$ in $18{,}66$.« -/
theorem tri_pozitivne : {x : ℝ | x ^ 3 - 30 * x ^ 2 + 225 * x - 250 = 0} = {10 - 5 * √3, 10, 10 + 5 * √3} ∧
    0 < 10 - 5 * √3 ∧ (0 : ℝ) < 10 ∧ 0 < 10 + 5 * √3 ∧ |10 - 5 * √3 - 1.34| < 0.005 ∧
    |10 + 5 * √3 - 18.66| < 0.005 := by
  obtain ⟨t1, t2⟩ := sqrt3_meje
  refine ⟨?_, by linarith, by norm_num, by positivity, (pekac 0).2.2.2.1, (pekac 0).2.2.2.2.2.1⟩
  ext x; simp only [Set.mem_ofPred_eq, (pekac x).1, Set.mem_insert_iff, Set.mem_singleton_iff]; tauto

/-- Preveri se (4), RAČUN: 2x² + 2nx + n² − 2 = 0 ima D = 4n² − 8(n² − 2) = 16 − 4n²; D = 0 ⇔ n² = 4; pozitivni
n = 2; pri n = 2: 2x² + 4x + 2 = 0 ⇔ x = −1; napačna 1,41 (√2) in 4 (= n²).
trditev: MAT-SS-3/mesane-naloge-3-letnika#tangenta-n
besedilo: »Vstavimo: $2x^2 + 2nx + n^2 - 2 = 0$. Diskriminanta $4n^2 - 8(n^2 - 2) = 16 - 4n^2 = 0$, zato $n^2 = 4$ in $n = 2$.« -/
theorem tangenta_n (n x : ℝ) :
    discrim 2 (2 * n) (n ^ 2 - 2) = 16 - 4 * n ^ 2 ∧ (16 - 4 * n ^ 2 = 0 ↔ n ^ 2 = 4) ∧
    ((n ^ 2 = 4 ∧ 0 < n) ↔ n = 2) ∧ (2 * x ^ 2 + 2 * 2 * x + 2 ^ 2 - 2 = 0 ↔ x = -1) ∧
    |√2 - 1.41| < 0.005 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje
  refine ⟨by unfold discrim; ring, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun ⟨h, h0⟩ => by nlinarith, ?_⟩,
    ⟨fun h => by nlinarith [sq_nonneg (x + 1)], ?_⟩, by rw [abs_lt]; constructor <;> linarith⟩ <;> rintro rfl <;> norm_num

/-- Preveri se (4), napačni odgovor 4: dotik (D = 0) pri n > 0 da n² = 4, torej n = √4 = 2; vrednost 4 je n², ne n (D ≠ 0).
trditev: MAT-SS-3/mesane-naloge-3-letnika#tangenta-n-4
besedilo: »To je $n^2$. Iz $n^2 = 4$ vzemi še koren.« -/
theorem tangenta_n_4 (n : ℝ) (hn : 0 < n) : (discrim 2 (2 * n) (n ^ 2 - 2) = 0 ↔ n ^ 2 = 4) ∧ (n ^ 2 = 4 ↔ n = √4) ∧
    √(4 : ℝ) = 2 ∧ discrim 2 (2 * 4) ((4 : ℝ) ^ 2 - 2) ≠ 0 := by
  have h4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by rw [(tangenta_n n 0).1, (tangenta_n n 0).2.1], ?_, h4, by norm_num [discrim]⟩
  rw [h4, ← (tangenta_n n 0).2.2.1]; exact ⟨fun h => ⟨h, hn⟩, fun h => h.1⟩
/-- Predpostavka trditve `tangenta_n_4` se da izpolniti (n = 2). -/
example := tangenta_n_4 2 (by norm_num)

/-- Preveri se (5), Pogoste napake (2), RAČUN: cos φ = ⟪(1,1,1), (1,0,0)⟫/(√3·1) = 1/√3, φ = arccos(1/√3)
≈ 54,74° ≈ 0,96 rad; φ in 35,26° (arcsin(1/√3)) se dopolnjujeta do 90°; 45° je kot ploskovne diagonale
(arccos(1/√2) = 45°). Kot med (1,1,1) in (1,0,0) v ℝ³ je res arccos(1/√3).
trditev: MAT-SS-3/mesane-naloge-3-letnika#kot-diagonale
besedilo: »V radianih da $\cos^{-1}\frac{1}{\sqrt{3}}$ vrednost $0{,}96$, v stopinjah $54{,}74^\circ$.« -/
theorem kot_diagonale :
    InnerProductGeometry.angle (!₂[1, 1, 1] : EuclideanSpace ℝ (Fin 3)) !₂[1, 0, 0] = arccos (1 / √3) ∧
    (1 * 1 + 1 * 0 + 1 * 0 : ℝ) / (√3 * 1) = 1 / √3 ∧ |arccos (1 / √3) * 180 / π - 54.74| < 0.005 ∧
    |arccos (1 / √3) - 0.96| < 0.005 ∧ arccos (1 / √3) + arcsin (1 / √3) = π / 2 ∧
    arccos (1 / √2) * 180 / π = 45 := by
  obtain ⟨t1, t2⟩ := sqrt3_meje; have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h := arcsin_stopinje (y := 1 / √3) (D := 35.26) (e := 0.005) (y₁ := 1 / 1.73205081)
    (y₂ := 1 / 1.73205080) ((35.26 - 0.005) * 3.141593 / 180) ((35.26 + 0.005) * 3.141592 / 180)
    (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
    (one_div_le_one_div_of_le (by positivity) t2.le) (one_div_le_one_div_of_le (by norm_num) t1.le)
    (by rw [div_le_one (by positivity)]; linarith) (by norm_num [sZg]) (by norm_num [sSp])
  have hac : arccos (1 / √3) = π / 2 - arcsin (1 / √3) := arccos_eq_pi_div_two_sub_arcsin _
  have hpi : arccos (1 / √3) * 180 / π = 90 - arcsin (1 / √3) * 180 / π := by rw [hac]; field_simp; ring
  have hs : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  rw [abs_lt] at h; have a1 := (lt_div_iff₀ pi_pos).1 (by linarith [h.1] : (35.255 : ℝ) < arcsin (1 / √3) * 180 / π)
  have a2 := (div_lt_iff₀ pi_pos).1 (by linarith [h.2] : arcsin (1 / √3) * 180 / π < 35.265)
  refine ⟨?_, by ring, by rw [hpi, abs_lt]; constructor <;> linarith [h.1, h.2], by rw [hac, abs_lt]; constructor <;> nlinarith,
    by rw [hac]; ring, ?_⟩
  · unfold InnerProductGeometry.angle; congr 1; rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
    simp [EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_three, dotProduct]; norm_num
  · rw [show 1 / √2 = √2 / 2 by field_simp; linarith, ← cos_pi_div_four, arccos_cos (by linarith) (by linarith)]
    field_simp; ring

/-- Preveri se (5): kot diagonale (1, 1, 1) z robom (1, 0, 0) ima cos φ = 1/(√3·1) = 1/√3, φ ≈ 54,74°; kot diagonale z njeno
projekcijo (1, 1, 0) na osnovno ploskev je ≈ 35,26°, vsota je 90°.
trditev: MAT-SS-3/mesane-naloge-3-letnika#diagonala-vsota
besedilo: »$\cos\varphi = \frac{(1, 1, 1) \cdot (1, 0, 0)}{\sqrt{3} \cdot 1} = \frac{1}{\sqrt{3}}$, zato $\varphi \approx 54{,}74^\circ$. Kota $54{,}74^\circ$ in $35{,}26^\circ$ se dopolnjujeta do $90^\circ$.« -/
theorem diagonala_vsota : inner ℝ (P3 1 1 1) (P3 1 0 0) / (‖P3 1 1 1‖ * ‖P3 1 0 0‖) = 1 / √3 ∧ ‖P3 1 1 1‖ = √3 ∧
    ‖P3 1 0 0‖ = 1 ∧ cos (InnerProductGeometry.angle (P3 1 1 1) (P3 1 0 0)) = 1 / √3 ∧
    |InnerProductGeometry.angle (P3 1 1 1) (P3 1 0 0) * 180 / π - 54.74| < 0.005 ∧
    |InnerProductGeometry.angle (P3 1 1 1) (P3 1 1 0) * 180 / π - 35.26| < 0.005 ∧
    InnerProductGeometry.angle (P3 1 1 1) (P3 1 0 0) + InnerProductGeometry.angle (P3 1 1 1) (P3 1 1 0) = π / 2 := by
  have n (a b c : ℝ) : ‖P3 a b c‖ = √(a ^ 2 + b ^ 2 + c ^ 2) := by
    rw [EuclideanSpace.norm_eq]; simp [P3, Fin.sum_univ_three]
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have n1 : ‖P3 1 1 1‖ = √3 := by rw [n]; norm_num
  have n2 : ‖P3 1 0 0‖ = 1 := by rw [n]; norm_num
  have n3 : ‖P3 1 1 0‖ = √2 := by rw [n]; norm_num
  have h : inner ℝ (P3 1 1 1) (P3 1 0 0) / (‖P3 1 1 1‖ * ‖P3 1 0 0‖) = 1 / √3 := by
    rw [n1, n2, (P3_racun ..).1]; norm_num
  have a1 : InnerProductGeometry.angle (P3 1 1 1) (P3 1 0 0) = arccos (1 / √3) := kot_diagonale.1
  have a2 : InnerProductGeometry.angle (P3 1 1 1) (P3 1 1 0) = π / 2 - arccos (1 / √3) := by
    rw [← arccos_cos (x := π / 2 - arccos (1 / √3)) (by linarith [arccos_le_pi_div_two.2 (by positivity : 0 ≤ 1 / √3)])
      (by linarith [arccos_nonneg (1 / √3), pi_pos]), cos_pi_div_two_sub, sin_arccos, InnerProductGeometry.angle, n1, n3,
      (P3_racun ..).1]
    congr 1; rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by rw [div_pow, h3]; norm_num) (by positivity)]
    field_simp; rw [h3, h2]; norm_num
  have h5 := kot_diagonale.2.2.1
  have hp : (π / 2 - arccos (1 / √3)) * 180 / π = 90 - arccos (1 / √3) * 180 / π := by field_simp; ring
  refine ⟨h, n1, n2, by rw [cos_angle, h], by rw [a1]; exact h5, ?_, by rw [a1, a2]; ring⟩
  rw [a2, hp, abs_lt]; rw [abs_lt] at h5; constructor <;> linarith [h5.1, h5.2]

/-- RAČUN: 6/(2 sin(30π/180)) = 6; π·1000/27 ≈ 116,4; ½·5·3/5 = 3/2.
trditev: MAT-SS-3/mesane-naloge-3-letnika#racun
besedilo: »prostornina $\frac{1000\pi}{27} \approx 116{,}4\,\mathrm{cm^3}$.« -/
theorem racun : 6 / (2 * sin (30 * π / 180)) = 6 ∧ |π * 1000 / 27 - 116.4| < 0.05 ∧ 1 / 2 * 5 * (3 / 5) = (3 : ℝ) / 2 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by norm_num⟩
  rw [show (30 : ℝ) * π / 180 = π / 6 by ring, sin_pi_div_six]; norm_num

end Evklid.Lekcije.MAT_SS_3.MesaneNaloge3Letnika
