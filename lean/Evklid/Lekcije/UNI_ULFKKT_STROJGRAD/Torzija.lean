/-
vir: content/lessons/UNI-ULFKKT-STROJGRAD/torzija.md
sha256: e3611c1682b632caacc2bf0c2d6d1ec614ecc484edaee709c2eabecabad19604
Model: sile v N, dolžine v mm, moduli in napetosti v MPa = N/mm², navori v N mm (kjer je drugače, je povedano), koti v radianih (`st` jih pretvori v stopinje). Prerez je podmnožica
ravnine (`kolobar d D`, pri d = 0 poln krog), os gredi gre skozi izhodišče. Gred (`Gred`): prerezi se zasučejo kot toge plošče (γL = ρφ), Hookov zakon za strig τ = Gγ in
ravnovesje navora T = ∫ τρ dA po prerezu; te tri predpostavke so model, obrazca τ = Tρ/J in φ = TL/(GJ) ter vsi izidi so izpeljani. J je ploskovni integral ∫ ρ² dA (izračunan za krog
in kolobar), I = ∫ y² dA. Obojestransko vpeta gred (`Vpeta`) sta dva dela s skupnim zasukom in vsoto reakcij T. »≈« so meje na zapisana mesta, tudi za račun z zaokroženimi
vmesnimi vrednostmi, kjer ga lekcija zapiše. Moduli in dovoljene napetosti so podatki lekcije.
Ni v Leanu: Hookov zakon in ravnost prerezov kot izkustveni dejstvi, zvijanje neokroglih prerezov, porušitev krhkih in žilavih snovi (dokazani sta le glavni napetosti pod 45°), lokalno
izbočenje, utrujanje in koncentracije napetosti, popravni faktor vzmeti, merilni lističi, zgodba o roverju, mreža kvadratkov (risba), besedila nalog, ponujeni odgovori, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.Torzija

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith
/-- Približek količnika.
pomozno -/
theorem ulo {x p q a e : ℝ} (h : x = p / q) (hq : 0 < q) (h1 : (a - e) * q < p) (h2 : p < (a + e) * q) : |x - a| < e := by
  rw [h, abs_lt]
  constructor
  · linarith [(lt_div_iff₀ hq).2 h1]
  · linarith [(div_lt_iff₀ hq).2 h2]
/-- Približek večkratnika π.
pomozno -/
theorem kpi {x k a e : ℝ} (h : x = k * π) (b : 0 ≤ k ∧ a - e < k * 3.141592 ∧ k * 3.141593 < a + e) : |x - a| < e := by
  have := mul_le_mul_of_nonneg_left pi_meji.1.le b.1
  have := mul_le_mul_of_nonneg_left pi_meji.2.le b.1
  rw [h, abs_lt]; constructor <;> linarith [b.2.1, b.2.2]
/-- Približek količnika k/π.
pomozno -/
theorem dpi {x k a e : ℝ} (h : x = k / π) (b : 0 ≤ a - e ∧ 0 ≤ a + e ∧ (a - e) * 3.141593 < k ∧ k < (a + e) * 3.141592) : |x - a| < e :=
  ulo h pi_pos (by nlinarith [pi_meji.2]) (by nlinarith [pi_meji.1])
/-- Približek n-tega korena.
pomozno -/
theorem kor {x a e : ℝ} (n : ℕ) (hx : 0 ≤ x) (b : 0 ≤ a + e) (h1 : (a - e) ^ n < x ^ n) (h2 : x ^ n < (a + e) ^ n) : |x - a| < e := by
  rw [abs_lt]
  constructor
  · linarith [lt_of_pow_lt_pow_left₀ n hx h1]
  · linarith [lt_of_pow_lt_pow_left₀ n b h2]
/-- Najmanjša pozitivna rešitev neenačbe q ≤ dⁿ.
pomozno -/
theorem najm (n : ℕ) (hn : n ≠ 0) {q : ℝ} (hq : 0 < q) : ∃ m, 0 < m ∧ m ^ n = q ∧ ∀ d, 0 < d → (q ≤ d ^ n ↔ m ≤ d) := by
  have e : (q ^ (1 / n : ℝ)) ^ n = q := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq.le, one_div_mul_cancel (by exact_mod_cast hn), Real.rpow_one]
  refine ⟨q ^ (1 / n : ℝ), by positivity, e, fun d hd => ?_⟩
  nth_rw 1 [← e]
  exact pow_le_pow_iff_left₀ (by positivity) hd.le hn

/-- Ravnina prereza; os gredi gre skozi izhodišče, ‖q‖ je razdalja ρ od osi. -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)
/-- Prerez cevi z notranjim premerom d in zunanjim D (d = 0: poln krog). -/
def kolobar (d D : ℝ) : Set R2 := {q | d / 2 ≤ ‖q‖ ∧ ‖q‖ ≤ D / 2}
/-- pomozno -/
theorem kol_mer (d D : ℝ) : MeasurableSet (kolobar d D) := by
  have : kolobar d D = (fun q : R2 => ‖q‖) ⁻¹' Icc (d / 2) (D / 2) := by ext; rfl
  rw [this]; exact measurable_norm measurableSet_Icc
/-- Integral po krožno simetričnem prerezu v kolobarjih dA = 2πρ dρ.
pomozno -/
theorem radial {d D : ℝ} (f : ℝ → ℝ) (h0 : 0 ≤ d) (h : d ≤ D) : ∫ q in kolobar d D, f ‖q‖ = ∫ ρ in d / 2..D / 2, 2 * π * ρ * f ρ := by
  have a := integral_fun_norm_addHaar (volume : Measure R2) (fun r => (Icc (d / 2) (D / 2)).indicator f r)
  have e : (fun q : R2 => (Icc (d / 2) (D / 2)).indicator f ‖q‖) = (kolobar d D).indicator fun q => f ‖q‖ := by
    funext q; simp only [indicator]; rfl
  rw [e, integral_indicator (kol_mer d D)] at a
  have v : volume.real (Metric.ball (0 : R2) 1) = π := by simp [Measure.real, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_ofReal pi_pos.le]
  rw [a, v, intervalIntegral.integral_of_le (by linarith), ← integral_Icc_eq_integral_Ioc, ← integral_Ici_eq_integral_Ioi]
  have g : (fun y : ℝ => y ^ (Module.finrank ℝ R2 - 1) • (Icc (d / 2) (D / 2)).indicator f y) = (Icc (d / 2) (D / 2)).indicator fun y => y * f y := by
    funext y; by_cases hy : y ∈ Icc (d / 2) (D / 2) <;> simp [indicator, hy]
  have i : Ici (0 : ℝ) ∩ Icc (d / 2) (D / 2) = Icc (d / 2) (D / 2) :=
    inter_eq_self_of_subset_right fun x (hx : x ∈ Icc (d / 2) (D / 2)) => le_trans (by linarith) hx.1
  rw [g, setIntegral_indicator measurableSet_Icc, i]
  simp only [mul_assoc, integral_const_mul]
  simp
/-- Zamenjava osi y in z.
pomozno -/
theorem zamenjava (P : Set R2) (hP : ∀ q : R2, (!₂[q 1, q 0] ∈ P ↔ q ∈ P)) : ∫ q in P, (q 0) ^ 2 = ∫ q in P, (q 1) ^ 2 := by
  let e : R2 ≃ₗᵢ[ℝ] R2 := LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (Equiv.swap 0 1)
  have h : ∀ q, e q = !₂[q 1, q 0] := fun q => by ext i; fin_cases i <;> simp [e, LinearIsometryEquiv.piLpCongrLeft_apply, Equiv.piCongrLeft'_apply]
  have := e.measurePreserving.setIntegral_preimage_emb e.toHomeomorph.measurableEmbedding (fun q => (q 1) ^ 2) P
  rw [← this]
  have k : e ⁻¹' P = P := by ext q; rw [mem_preimage, h, hP]
  rw [k]; simp [h]

/-- Polarni vztrajnostni moment prereza: ∫ ρ² dA. -/
noncomputable def Jp (P : Set R2) : ℝ := ∫ q in P, ‖q‖ ^ 2
/-- Upogibni vztrajnostni moment prereza okoli osi z: ∫ y² dA. -/
noncomputable def Iz (P : Set R2) : ℝ := ∫ q in P, (q 0) ^ 2
/-- Upogibni vztrajnostni moment prereza okoli osi y: ∫ z² dA. -/
noncomputable def Iy (P : Set R2) : ℝ := ∫ q in P, (q 1) ^ 2
/-- Radiani v stopinje. -/
noncomputable def st (x : ℝ) : ℝ := x * 180 / π

/-- pomozno -/
theorem kocka (a b : ℝ) : ∫ ρ in a..b, 2 * π * ρ * ρ ^ 2 = π / 2 * (b ^ 4 - a ^ 4) := by
  have e : (fun ρ : ℝ => 2 * π * ρ * ρ ^ 2) = fun ρ => 2 * π * ρ ^ 3 := by funext ρ; ring
  rw [e, intervalIntegral.integral_const_mul, integral_pow]; norm_num; ring
/-- pomozno -/
theorem jkol {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : Jp (kolobar d D) = π * (D ^ 4 - d ^ 4) / 32 := by
  rw [Jp, radial (fun ρ => ρ ^ 2) h.1 h.2, kocka]; ring
/-- pomozno -/
theorem jkrog {d : ℝ} (h : 0 ≤ d) : Jp (kolobar 0 d) = π * d ^ 4 / 32 := by rw [jkol ⟨le_rfl, h⟩]; ring
/-- pomozno -/
theorem jpoz {d D : ℝ} (h : 0 ≤ d ∧ d < D) : 0 < Jp (kolobar d D) := by
  rw [jkol ⟨h.1, h.2.le⟩]
  have := pow_lt_pow_left₀ h.2 h.1 four_ne_zero
  have : 0 < D ^ 4 - d ^ 4 := by linarith
  have := pi_pos
  positivity
/-- Ploščina kolobarja.
pomozno -/
theorem ploscina {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : volume.real (kolobar d D) = π * (D ^ 2 - d ^ 2) / 4 := by
  have := radial (fun _ => 1) h.1 h.2
  rw [setIntegral_const, smul_eq_mul, mul_one] at this
  rw [this]
  simp only [mul_one]
  rw [intervalIntegral.integral_const_mul, integral_id]; ring
/-- pomozno -/
theorem kol_omejen (d D : ℝ) : IsCompact (kolobar d D) := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ((Metric.isBounded_closedBall (x := (0 : R2)) (r := D / 2)).subset fun q hq => by simpa using hq.2)
  exact (isClosed_Icc (a := d / 2) (b := D / 2)).preimage continuous_norm
/-- J = I_y + I_z, za kolobar sta oba enaka.
pomozno -/
theorem dvai (d D : ℝ) : Jp (kolobar d D) = Iy (kolobar d D) + Iz (kolobar d D) ∧ Iy (kolobar d D) = Iz (kolobar d D) := by
  constructor
  · rw [Jp, Iy, Iz, ← integral_add]
    · refine integral_congr_ae (Filter.Eventually.of_forall fun q => ?_)
      simp [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]; ring
    · exact ((by fun_prop : Continuous fun q : R2 => (q 1) ^ 2).continuousOn).integrableOn_compact (kol_omejen d D)
    · exact ((by fun_prop : Continuous fun q : R2 => (q 0) ^ 2).continuousOn).integrableOn_compact (kol_omejen d D)
  · refine (zamenjava _ fun q => ?_).symm
    simp [kolobar, EuclideanSpace.norm_eq, Fin.sum_univ_two, add_comm]
/-- pomozno -/
theorem ikrog {d : ℝ} (h : 0 ≤ d) : Iz (kolobar 0 d) = π * d ^ 4 / 64 := by
  have a := dvai 0 d
  rw [jkrog h] at a
  linarith [a.1, a.2]

/-- Gred dolžine L s prerezom P prenaša navor T; konec se zasuče za φ; γ(ρ), τ(ρ) sta strižna deformacija in napetost na razdalji ρ od osi. -/
structure Gred (P : Set R2) (T L G φ : ℝ) (γ τ : ℝ → ℝ) : Prop where
  zasuk : ∀ ρ, 0 ≤ ρ → γ ρ * L = ρ * φ
  hooke : ∀ ρ, 0 ≤ ρ → τ ρ = G * γ ρ
  ravnovesje : T = ∫ q in P, τ ‖q‖ * ‖q‖

/-- pomozno -/
theorem gred {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    (∀ ρ, 0 ≤ ρ → γ ρ = ρ * φ / L ∧ τ ρ = G * (ρ * φ / L) ∧ τ ρ = T * ρ / Jp P) ∧ T = G * φ / L * Jp P ∧ φ = T * L / (G * Jp P) := by
  have a : ∀ ρ, 0 ≤ ρ → γ ρ = ρ * φ / L := fun ρ hρ => by rw [← h.zasuk ρ hρ]; field_simp
  have b : ∀ ρ, 0 ≤ ρ → τ ρ = G * (ρ * φ / L) := fun ρ hρ => by rw [h.hooke ρ hρ, a ρ hρ]
  have t : T = G * φ / L * Jp P := by
    rw [h.ravnovesje, Jp, ← integral_const_mul]
    refine integral_congr_ae (Filter.Eventually.of_forall fun q => ?_)
    dsimp only
    rw [b _ (norm_nonneg q)]; ring
  have p : φ = T * L / (G * Jp P) := by rw [t]; field_simp
  exact ⟨fun ρ hρ => ⟨a ρ hρ, b ρ hρ, by rw [b ρ hρ, t]; field_simp⟩, t, p⟩
/-- pomozno -/
theorem zg {P : Set R2} {T L G : ℝ} (_hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) : Gred P T L G (T * L / (G * Jp P)) (fun ρ => T * ρ / (G * Jp P)) (fun ρ => T * ρ / Jp P) := by
  refine ⟨fun ρ _ => by ring, fun ρ _ => by field_simp, ?_⟩
  have e : (fun q : R2 => T * ‖q‖ / Jp P * ‖q‖) = fun q => T / Jp P * ‖q‖ ^ 2 := by funext q; ring
  rw [e, integral_const_mul]
  change T = T / Jp P * Jp P
  field_simp
/-- pomozno -/
theorem zgk {d D T L G : ℝ} (h : 0 ≤ d ∧ d < D ∧ 0 < L ∧ 0 < G) : Gred (kolobar d D) T L G (T * L / (G * Jp (kolobar d D))) (fun ρ => T * ρ / (G * Jp (kolobar d D)))
    (fun ρ => T * ρ / Jp (kolobar d D)) := zg h.2.2.1 h.2.2.2 (jpoz ⟨h.1, h.2.1⟩)
/-- Polna gred s premerom d.
pomozno -/
theorem polna {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    (∀ ρ, 0 ≤ ρ → τ ρ = 32 * T * ρ / (π * d ^ 4)) ∧ τ (d / 2) = 16 * T / (π * d ^ 3) ∧ φ = 32 * T * L / (G * (π * d ^ 4)) := by
  obtain ⟨hd, hL, hG⟩ := b
  have := pi_pos
  obtain ⟨a, -, c⟩ := gred hL hG (jpoz ⟨le_rfl, hd⟩) h
  have k : ∀ ρ, 0 ≤ ρ → τ ρ = 32 * T * ρ / (π * d ^ 4) := fun ρ hρ => by rw [(a ρ hρ).2.2, jkrog hd.le]; field_simp
  refine ⟨k, ?_, by rw [c, jkrog hd.le]; field_simp⟩
  rw [k _ (by linarith)]; field_simp; ring
/-- Cev z notranjim premerom kD.
pomozno -/
theorem cev {D k T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < D ∧ 0 < L ∧ 0 < G) (hk : 0 ≤ k ∧ k < 1) (h : Gred (kolobar (k * D) D) T L G φ γ τ) :
    τ (D / 2) = T * (D / 2) / Jp (kolobar (k * D) D) ∧ τ (D / 2) = 16 * T / (π * D ^ 3 * (1 - k ^ 4)) := by
  obtain ⟨hD, hL, hG⟩ := b
  have := pi_pos
  have hkD : k * D < D := by nlinarith
  have q : 0 < 1 - k ^ 4 := by have := pow_lt_one₀ hk.1 hk.2 four_ne_zero; linarith
  have e := (((gred hL hG (jpoz ⟨mul_nonneg hk.1 hD.le, hkD⟩) h).1) (D / 2) (by linarith)).2.2
  refine ⟨e, ?_⟩
  rw [e, jkol ⟨mul_nonneg hk.1 hD.le, hkD.le⟩, show D ^ 4 - (k * D) ^ 4 = D ^ 4 * (1 - k ^ 4) by ring]
  field_simp; ring
/-- Trdnostni pogoj, izražen s premerom.
pomozno -/
theorem trd {T s d : ℝ} (hs : 0 < s) (hd : 0 < d) : 16 * T / (π * d ^ 3) ≤ s ↔ 16 * T / (π * s) ≤ d ^ 3 := by
  have := pi_pos
  rw [div_le_iff₀ (by positivity), div_le_iff₀ (by positivity)]
  constructor <;> intro h <;> nlinarith

/-! ## Uvod in razlaga -/

/-- Sila 600 N pravokotno na ročico 17 cm = 0,17 m (ravninski navor r_x F_y − r_y F_x v N m).
trditev: UNI-ULFKKT-STROJGRAD/torzija#navor-kolesarja
besedilo: »Ročica je dolga $17\,\mathrm{cm}$, zato os pedalov dobi navor $600\,\mathrm{N} \cdot 0{,}17\,\mathrm{m} = 102\,\mathrm{N\,m}$.« -/
theorem navor_kolesarja (r F : ℝ × ℝ) (hr : r = (17 / 100, 0)) (hF : F = (0, 600)) : r.1 * F.2 - r.2 * F.1 = 600 * 0.17 ∧ r.1 * F.2 - r.2 * F.1 = 102 := by
  subst hr hF; norm_num

example := navor_kolesarja _ _ rfl rfl

/-- Čisti strig: tenzorja napetosti in deformacije imata zunaj diagonale τ in γ/2, τ = Gγ. Za izotropen material velja Hookov zakon ε_n = (σ_n − νσ_m)/E v vsakem paru pravokotnih smeri; od tod zveza.
trditev: UNI-ULFKKT-STROJGRAD/torzija#strizni-modul
besedilo: »za izotropen material je $G = \frac{E}{2(1 + \nu)}$, kjer je $\nu$ Poissonovo število.« -/
theorem strizni_modul {E ν G τ γ : ℝ} (hν : 1 + ν ≠ 0) (hγ : γ ≠ 0) (hG : τ = G * γ) (hE : E ≠ 0)
    (h : ∀ n m : Fin 2 → ℝ, n ⬝ᵥ n = 1 → m ⬝ᵥ m = 1 → n ⬝ᵥ m = 0 →
      n ⬝ᵥ Matrix.mulVec !![0, γ / 2; γ / 2, 0] n = (n ⬝ᵥ Matrix.mulVec !![0, τ; τ, 0] n - ν * (m ⬝ᵥ Matrix.mulVec !![0, τ; τ, 0] m)) / E) : G = E / (2 * (1 + ν)) := by
  have := h ![3 / 5, 4 / 5] ![-(4 / 5), 3 / 5] (by simp [dotProduct, Fin.sum_univ_two]; norm_num) (by simp [dotProduct, Fin.sum_univ_two]; norm_num)
    (by simp [dotProduct, Fin.sum_univ_two]; norm_num)
  simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two] at this
  rw [eq_div_iff hE, hG] at this
  rw [eq_div_iff (mul_ne_zero two_ne_zero hν)]
  refine mul_right_cancel₀ hγ ?_
  linear_combination (-25 / 12 : ℝ) * this

/-- Zakon za izotropen material pri čistem strigu res velja v vseh smereh (G = 1, E = 2,5, ν = 1/4).
pomozno -/
theorem strig_zgled (n m : Fin 2 → ℝ) (h1 : n ⬝ᵥ n = 1) (h2 : m ⬝ᵥ m = 1) (h3 : n ⬝ᵥ m = 0) : n ⬝ᵥ Matrix.mulVec !![0, 1 / 2; 1 / 2, 0] n =
    (n ⬝ᵥ Matrix.mulVec !![0, 1; 1, 0] n - 1 / 4 * (m ⬝ᵥ Matrix.mulVec !![0, 1; 1, 0] m)) / (5 / 2) := by
  simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val'] at *
  have : m 0 * m 1 = -(n 0 * n 1) := by linear_combination (n 0 * m 1 + n 1 * m 0) * h3 - (m 0 * m 1) * h1 - (n 0 * n 1) * h2
  linear_combination (1 / 5) * this

example := strizni_modul (E := 5 / 2) (ν := 1 / 4) (G := 1) (τ := 1) (γ := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) strig_zgled

/-- Dolžina loka, ki ga točka na razdalji ρ opiše med zasukom od 0 do φ (integral hitrosti po krožnici), je ρφ; na osi je 0.
trditev: UNI-ULFKKT-STROJGRAD/torzija#lok-in-nagib
besedilo: »Če se konec gredi zasuče za kot $\varphi$, se točka na razdalji $\rho$ od osi premakne po loku $\rho\varphi$. Točka na osi se sploh ne premakne.« -/
theorem lok_in_nagib (ρ φ : ℝ) (hρ : 0 ≤ ρ) : ∫ θ in (0 : ℝ)..φ, ‖deriv (circleMap 0 ρ) θ‖ = ρ * φ ∧ ∀ θ, circleMap 0 0 θ = circleMap 0 0 0 := by
  constructor
  · simp [deriv_circleMap, abs_of_nonneg hρ]; ring
  · simp [circleMap]

example := lok_in_nagib 10 0.1 (by norm_num)

/-- Zasuk prereza x je φx/L; črta na površini na razdalji ρ je vijačnica s krožnim premikom ρ e^{iφx/L}. Njen nagib proti osi (velikost odvoda po x) je ρ|φ|/L, enako da model gredi, napetost pa po Hookovem zakonu.
trditev: UNI-ULFKKT-STROJGRAD/torzija#nagib-in-napetost
besedilo: »$$\gamma = \frac{\rho\,\varphi}{L}, \qquad \tau = G\,\frac{\rho\,\varphi}{L}$$« -/
theorem nagib_in_napetost {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) (ρ : ℝ) (hρ : 0 ≤ ρ) :
    (γ ρ = ρ * φ / L ∧ τ ρ = G * (ρ * φ / L)) ∧ ∀ x, ‖deriv (fun x => circleMap 0 ρ (φ * x / L)) x‖ = ρ * |φ| / L := by
  obtain ⟨a, b, -⟩ := (gred hL hG hJ h).1 ρ hρ
  refine ⟨⟨a, b⟩, fun x => ?_⟩
  have k : HasDerivAt (fun x => φ * x / L) (φ / L) x := by simpa using ((hasDerivAt_id' x).const_mul φ).div_const L
  have := (hasDerivAt_circleMap 0 ρ (φ * x / L)).scomp x k
  have e : deriv (fun x => circleMap 0 ρ (φ * x / L)) x = _ := this.deriv
  rw [e, norm_smul, norm_mul, norm_circleMap_zero, Complex.norm_I, Real.norm_eq_abs, abs_div, abs_of_nonneg hρ, abs_of_pos hL]; ring

example := nagib_in_napetost (by norm_num) (by norm_num) (jpoz (by norm_num)) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num)) 5 (by norm_num)

/-- Na osi je napetost nič, z ρ raste linearno (sorazmerno), pri T > 0 je po polnem prerezu največja na površini.
trditev: UNI-ULFKKT-STROJGRAD/torzija#linearna-razporeditev
besedilo: »Napetost raste **linearno od nič na osi do največje vrednosti na površini**.« -/
theorem linearna_razporeditev {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hT : 0 < T) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ 0 = 0 ∧ (∀ k ρ, 0 ≤ k → 0 ≤ ρ → τ (k * ρ) = k * τ ρ) ∧ IsGreatest (τ '' Icc 0 (d / 2)) (τ (d / 2)) := by
  have p := (polna b h).1
  have := pi_pos; have hd := b.1
  refine ⟨by rw [p 0 le_rfl]; simp, fun k ρ hk hρ => by rw [p _ (mul_nonneg hk hρ), p ρ hρ]; ring, ⟨d / 2, ⟨by linarith, le_rfl⟩, rfl⟩, ?_⟩
  rintro _ ⟨ρ, hρ, rfl⟩
  rw [p ρ hρ.1, p _ (by linarith)]
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hρ.2 (by positivity)) (by positivity)

example := (linearna_razporeditev (by norm_num) (by norm_num) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num))).2.1 2 3 (by norm_num) (by norm_num)

/-- Izrek za poljuben prerez P s pozitivnim J = ∫ ρ² dA, ki zadošča predpostavkam modela.
trditev: UNI-ULFKKT-STROJGRAD/torzija#izrek-o-torziji
besedilo: »potem je $\tau(\rho) = \frac{T\rho}{J}$ in $\varphi = \frac{TL}{GJ}$, kjer je $J = \int_A \rho^2\,\mathrm{d}A$ polarni« -/
theorem izrek_o_torziji {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    (∀ ρ, 0 ≤ ρ → τ ρ = T * ρ / Jp P) ∧ φ = T * L / (G * Jp P) ∧ Jp P = ∫ q in P, ‖q‖ ^ 2 :=
  have k := gred hL hG hJ h
  ⟨fun ρ hρ => (k.1 ρ hρ).2.2, k.2.2, rfl⟩

example := izrek_o_torziji (by norm_num) (by norm_num) (jpoz (by norm_num)) (zgk (d := 18) (D := 24) (T := 150000) (L := 300) (G := 80000) (by norm_num))

/-- Koraki dokaza: navor napetosti τ = Gρφ/L po prerezu je (Gφ/L)J; od tod φ in po vstavitvi τ.
trditev: UNI-ULFKKT-STROJGRAD/torzija#dokaz-izreka
besedilo: »Ravnovesje dela gredi: $T = \int_A \tau\rho\,\mathrm{d}A = \frac{G\varphi}{L}\int_A \rho^2\,\mathrm{d}A = \frac{G\varphi}{L} J$. Od tod $\varphi = \frac{TL}{GJ}$; vstavimo v $\tau = G\rho\varphi/L$ in dobimo $\tau = \frac{T\rho}{J}$. $\square$« -/
theorem dokaz_izreka {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    T = ∫ q in P, τ ‖q‖ * ‖q‖ ∧ T = G * φ / L * ∫ q in P, ‖q‖ ^ 2 ∧ T = G * φ / L * Jp P ∧ φ = T * L / (G * Jp P) ∧
      ∀ ρ, 0 ≤ ρ → τ ρ = G * ρ * φ / L ∧ G * ρ * (T * L / (G * Jp P)) / L = T * ρ / Jp P ∧ τ ρ = T * ρ / Jp P := by
  have k := gred hL hG hJ h
  exact ⟨h.ravnovesje, k.2.1, k.2.1, k.2.2, fun ρ hρ => ⟨by rw [(k.1 ρ hρ).2.1]; ring, by field_simp, (k.1 ρ hρ).2.2⟩⟩

example := (dokaz_izreka (by norm_num) (by norm_num) (jpoz (by norm_num)) (zgk (d := 18) (D := 24) (T := 150000) (L := 300) (G := 80000) (by norm_num))).2.2.2.2 9 (by norm_num)

/-- Polna gred polmera 10 mm z 90 MPa na površini: v sredici do 5 mm je napetost največ 45 MPa (dosežena pri ρ = 5 mm).
trditev: UNI-ULFKKT-STROJGRAD/torzija#izvrtana-sredica
besedilo: »$45\,\mathrm{MPa}$, ker je $\tau$ sorazmerna z $\rho$, $5\,\mathrm{mm}$ pa je pol polmera.« -/
theorem izvrtana_sredica {T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 20) T L G φ γ τ) (h90 : τ 10 = 90) :
    τ 5 = 45 ∧ (∀ ρ, 0 ≤ ρ → τ ρ = 9 * ρ) ∧ IsGreatest (τ '' Icc 0 5) 45 ∧ (5 : ℝ) = 10 / 2 := by
  have p := (polna ⟨by norm_num, b⟩ h).1
  have k : ∀ ρ, 0 ≤ ρ → τ ρ = 9 * ρ := fun ρ hρ => by
    have e := p 10 (by norm_num)
    rw [h90] at e
    rw [p ρ hρ]
    linear_combination (-ρ / 10) * e
  refine ⟨by rw [k 5 (by norm_num)]; norm_num, k, ⟨⟨5, by norm_num, by rw [k 5 (by norm_num)]; norm_num⟩, ?_⟩, by norm_num⟩
  rintro _ ⟨ρ, hρ, rfl⟩
  rw [k ρ hρ.1]; linarith [hρ.2]

example := izvrtana_sredica (T := 9 * Jp (kolobar 0 20)) (L := 1) (G := 1) (by norm_num) (zgk (by norm_num)) (by have := jpoz (d := 0) (D := 20) (by norm_num); field_simp; norm_num)

/-- Ploskovni integral ∫ ρ² dA po polnem krogu premera d in po kolobarju med premeroma d < D.
trditev: UNI-ULFKKT-STROJGRAD/torzija#polarni-moment
besedilo: »$$J = \frac{\pi d^4}{32}, \qquad J_{\text{cev}} = \frac{\pi (D^4 - d^4)}{32}$$« -/
theorem polarni_moment {d D : ℝ} (hd : 0 ≤ d) (hD : d ≤ D) : Jp (kolobar 0 d) = π * d ^ 4 / 32 ∧ Jp (kolobar d D) = π * (D ^ 4 - d ^ 4) / 32 := ⟨jkrog hd, jkol ⟨hd, hD⟩⟩

example := polarni_moment (d := 18) (D := 24) (by norm_num) (by norm_num)

/-- Ploskovni integral je integral po kolobarjih dA = 2πρ dρ: za krog polmera r = d/2 od 0 do r, za cev od d/2 do D/2.
trditev: UNI-ULFKKT-STROJGRAD/torzija#izpeljava-momenta
besedilo: »zato je za poln krog s polmerom $r = d/2$: $J = \int_0^{r} 2\pi\rho^3\,\mathrm{d}\rho = \frac{\pi r^4}{2} = \frac{\pi d^4}{32}$. Za cev integriramo od $d/2$ do $D/2$.« -/
theorem izpeljava_momenta {d D r : ℝ} (hd : 0 ≤ d) (hr : r = d / 2) (hD : d ≤ D) : Jp (kolobar 0 d) = ∫ ρ in (0 : ℝ)..r, 2 * π * ρ ^ 3 ∧
    ∫ ρ in (0 : ℝ)..r, 2 * π * ρ ^ 3 = π * r ^ 4 / 2 ∧ π * r ^ 4 / 2 = π * d ^ 4 / 32 ∧ Jp (kolobar d D) = ∫ ρ in d / 2..D / 2, 2 * π * ρ ^ 3 := by
  have e : ∀ a b : ℝ, ∫ ρ in a..b, 2 * π * ρ ^ 3 = π / 2 * (b ^ 4 - a ^ 4) := fun a b => by
    rw [← kocka]; congr 1; funext ρ; ring
  subst hr
  rw [e, e, jkrog hd, jkol ⟨hd, hD⟩]
  exact ⟨by ring, by ring, by ring, by ring⟩

example := izpeljava_momenta (d := 18) (D := 24) (by norm_num) rfl (by norm_num)

/-- I = ∫ y² dA za krog premera d je πd⁴/64; ker je ρ² = y² + z², je J vsota obeh, ki sta zaradi simetrije enaka.
trditev: UNI-ULFKKT-STROJGRAD/torzija#j-je-dva-i
besedilo: »Iz upogiba poznaš $I = \pi d^4/64$. Za krog je $J = 2I$, ker je $\rho^2 = y^2 + z^2$ in zato $J = I_y + I_z$.« -/
theorem j_je_dva_i {d : ℝ} (hd : 0 ≤ d) : Iz (kolobar 0 d) = π * d ^ 4 / 64 ∧ (∀ q : R2, ‖q‖ ^ 2 = q 0 ^ 2 + q 1 ^ 2) ∧ Jp (kolobar 0 d) = Iy (kolobar 0 d) + Iz (kolobar 0 d) ∧
    Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) := by
  have a := dvai 0 d
  exact ⟨ikrog hd, fun q => by simp [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two], a.1, by linarith [a.1, a.2]⟩

example := j_je_dva_i (d := 20) (by norm_num)

/-- Linearnost: τ = Tρ/J, prirastek napetosti je sorazmeren prirastku razdalje od osi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#tabela-napetost
besedilo: »$\tau = T\rho/J$, linearna |« -/
theorem tabela_napetost {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) (ρ : ℝ) (hρ : 0 ≤ ρ) :
    τ ρ = T * ρ / Jp P ∧ ∀ s, 0 ≤ s → τ s - τ ρ = T / Jp P * (s - ρ) := by
  have k := (gred hL hG hJ h).1
  exact ⟨(k ρ hρ).2.2, fun s hs => by rw [(k ρ hρ).2.2, (k s hs).2.2]; ring⟩

example := (tabela_napetost (by norm_num) (by norm_num) (jpoz (by norm_num)) (zgk (d := 18) (D := 24) (T := 150000) (L := 300) (G := 80000) (by norm_num)) 9 (by norm_num)).2 12 (by norm_num)

/-- Zasuk v obliki obrazca za osno obremenitev z GJ namesto EA.
trditev: UNI-ULFKKT-STROJGRAD/torzija#tabela-oblika
besedilo: »$\varphi = \dfrac{TL}{GJ}$ |« -/
theorem tabela_oblika {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    φ = T * L / (G * Jp P) ∧ ∀ k > 0, k * T * L / (G * Jp P) = k * φ ∧ T * (k * L) / (G * Jp P) = k * φ ∧ T * L / (k * (G * Jp P)) = φ / k := by
  have e := (gred hL hG hJ h).2.2
  exact ⟨e, fun k hk => by rw [e]; exact ⟨by ring, by ring, by field_simp⟩⟩

example := (tabela_oblika (by norm_num) (by norm_num) (jpoz (by norm_num)) (zgk (d := 18) (D := 24) (T := 150000) (L := 300) (G := 80000) (by norm_num))).2 2 (by norm_num)

/-- Med vsemi točkami polnega prereza je napetost največja (T > 0) natanko v točkah z ρ = d/2.
trditev: UNI-ULFKKT-STROJGRAD/torzija#najvecja-na-povrsini
besedilo: »Največja napetost je na površini ($\rho = d/2$)« -/
theorem najvecja_na_povrsini {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hT : 0 < T) (h : Gred (kolobar 0 d) T L G φ γ τ) (q : R2) (hq : q ∈ kolobar 0 d) :
    (∀ p ∈ kolobar 0 d, τ ‖p‖ ≤ τ ‖q‖) ↔ ‖q‖ = d / 2 := by
  have p := (polna b h).1
  have := pi_pos; have hd := b.1
  have c : 0 < 32 * T / (π * d ^ 4) := by positivity
  have k : ∀ ρ, 0 ≤ ρ → τ ρ = 32 * T / (π * d ^ 4) * ρ := fun ρ hρ => by rw [p ρ hρ]; ring
  constructor
  · intro m
    have n : ‖(EuclideanSpace.single 0 (d / 2) : R2)‖ = d / 2 := by simp [abs_of_pos hd]
    have := m (EuclideanSpace.single 0 (d / 2)) (by constructor <;> rw [n] <;> linarith)
    rw [n, k _ (by linarith), k _ (norm_nonneg q)] at this
    exact le_antisymm hq.2 (le_of_mul_le_mul_left this c)
  · intro e r hr
    rw [e, k _ (norm_nonneg r), k _ (by linarith)]
    exact mul_le_mul_of_nonneg_left hr.2 c.le

example := najvecja_na_povrsini (by norm_num) (by norm_num) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num)) (EuclideanSpace.single 0 10)
  (by constructor <;> simp <;> norm_num)

/-- Napetost na površini polne gredi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#najvecja-napetost
besedilo: »$$\tau_{\max} = \frac{T\,d/2}{J} = \frac{16\,T}{\pi d^3}$$« -/
theorem najvecja_napetost {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ (d / 2) = T * (d / 2) / Jp (kolobar 0 d) ∧ τ (d / 2) = 16 * T / (π * d ^ 3) :=
  ⟨((gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h).1 (d / 2) (by linarith [b.1])).2.2, (polna b h).2.1⟩

example := najvecja_napetost (by norm_num) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num))

/-- Odpornostni moment W = J/(polmer zunanje površine) za polno gred premera d₀ in cev z zunanjim premerom D: v obeh je največja napetost T/W.
trditev: UNI-ULFKKT-STROJGRAD/torzija#odpornostni-moment
besedilo: »Pri cevi je $\tau_{\max} = \frac{T\,D/2}{J_{\text{cev}}}$. Količnik med $J$ in polmerom zunanje površine imenujemo **polarni odpornostni moment**: $W_\mathrm{p} = J/(d/2)$ pri polni gredi in $W_\mathrm{p} = J_{\text{cev}}/(D/2)$ pri cevi. Tedaj je $\tau_{\max} = T/W_\mathrm{p}$.« -/
theorem odpornostni_moment {d D d₀ T L G φ φ' W W₀ : ℝ} {γ τ γ' τ' : ℝ → ℝ} (hd : 0 ≤ d ∧ d < D) (h0 : 0 < d₀) (hL : 0 < L) (hG : 0 < G) (h : Gred (kolobar d D) T L G φ γ τ)
    (h' : Gred (kolobar 0 d₀) T L G φ' γ' τ') (hW₀ : W₀ = Jp (kolobar 0 d₀) / (d₀ / 2)) (hW : W = Jp (kolobar d D) / (D / 2)) :
    τ (D / 2) = T * (D / 2) / Jp (kolobar d D) ∧ τ' (d₀ / 2) = T / W₀ ∧ τ (D / 2) = T / W := by
  have a := ((gred hL hG (jpoz hd) h).1 (D / 2) (by linarith [hd.1, hd.2])).2.2
  have b := ((gred hL hG (jpoz ⟨le_rfl, h0⟩) h').1 (d₀ / 2) (by linarith)).2.2
  exact ⟨a, by rw [b, hW₀, div_div_eq_mul_div], by rw [a, hW, div_div_eq_mul_div]⟩

example := odpornostni_moment (by norm_num) (by norm_num) (by norm_num) (by norm_num) (zgk (d := 18) (D := 24) (T := 150000) (L := 300) (G := 80000) (by norm_num))
  (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num)) rfl rfl

/-- Navor iz moči in vrtilne frekvence n > 0.
trditev: UNI-ULFKKT-STROJGRAD/torzija#navor-iz-moci
besedilo: »iz $P = T\omega$ in $\omega = 2\pi n$ sledi $T = \frac{P}{2\pi n}$.« -/
theorem navor_iz_moci {P T ω n : ℝ} (hn : 0 < n) (hω : ω = 2 * π * n) : P = T * ω ↔ T = P / (2 * π * n) := by
  have := pi_pos
  rw [hω, eq_div_iff (by positivity), eq_comm]

example := navor_iz_moci (P := 5500) (T := 350) (n := 2.5) (by norm_num) rfl

/-- Gred s prerezom P, vpeta na obeh koncih; navor T deluje na razdaljah a in b od vpetij, reakciji sta TA in TB. Oba dela imata pri mestu navora isti zasuk φ. -/
structure Vpeta (P : Set R2) (T a b G TA TB φ : ℝ) (γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ) : Prop where
  ravnovesje : TA + TB = T
  leva : Gred P TA a G φ γ₁ τ₁
  desna : Gred P TB b G φ γ₂ τ₂

/-- pomozno -/
theorem vpeta {P : Set R2} {T a b G TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (ha : 0 < a) (hb : 0 < b) (hG : 0 < G) (hJ : 0 < Jp P) (h : Vpeta P T a b G TA TB φ γ₁ τ₁ γ₂ τ₂) :
    TA * a / (G * Jp P) = TB * b / (G * Jp P) ∧ TA * a = TB * b ∧ TA = T * b / (a + b) ∧ TB = T * a / (a + b) := by
  have k := h.ravnovesje
  have p := (gred ha hG hJ h.leva).2.2
  have q := (gred hb hG hJ h.desna).2.2
  have e : TA * a / (G * Jp P) = TB * b / (G * Jp P) := by rw [← p, ← q]
  have f : TA * a = TB * b := by rwa [div_left_inj₀ (by positivity)] at e
  refine ⟨e, f, ?_, ?_⟩
  · rw [eq_div_iff (by positivity)]; linear_combination f + b * k
  · rw [eq_div_iff (by positivity)]; linear_combination -f + a * k
/-- pomozno -/
theorem vzg {P : Set R2} {T a b G : ℝ} (ha : 0 < a) (hb : 0 < b) (hG : 0 < G) (hJ : 0 < Jp P) : Vpeta P T a b G (T * b / (a + b)) (T * a / (a + b)) (T * b / (a + b) * a / (G * Jp P))
    (fun ρ => T * b / (a + b) * ρ / (G * Jp P)) (fun ρ => T * b / (a + b) * ρ / Jp P) (fun ρ => T * a / (a + b) * ρ / (G * Jp P)) (fun ρ => T * a / (a + b) * ρ / Jp P) := by
  refine ⟨by field_simp; ring, zg ha hG hJ, ?_⟩
  rw [show T * b / (a + b) * a / (G * Jp P) = T * a / (a + b) * b / (G * Jp P) by ring]
  exact zg hb hG hJ

/-- Ravnovesje samo dopušča vsako reakcijo TA; skladnost zasukov določi obe, vpetje na krajši razdalji prevzame več (T > 0).
trditev: UNI-ULFKKT-STROJGRAD/torzija#staticno-nedolocena-gred
besedilo: »ravnovesje da le $T_A + T_B = T$. Drugo enačbo da skladnost: prerez, kjer deluje $T$, ima en sam zasuk, zato $\frac{T_A a}{GJ} = \frac{T_B b}{GJ}$. Sledi $T_A = \frac{Tb}{a + b}$ in $T_B = \frac{Ta}{a + b}$: bližnje vpetje prevzame večji del.« -/
theorem staticno_nedolocena_gred {P : Set R2} {T a b G TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (ha : 0 < a) (hb : 0 < b) (hG : 0 < G) (hJ : 0 < Jp P) (hT : 0 < T)
    (h : Vpeta P T a b G TA TB φ γ₁ τ₁ γ₂ τ₂) : TA + TB = T ∧ (∀ X : ℝ, ∃ Y, X + Y = T) ∧ TA * a / (G * Jp P) = TB * b / (G * Jp P) ∧ TA = T * b / (a + b) ∧ TB = T * a / (a + b) ∧
      (a < b ↔ TB < TA) := by
  obtain ⟨e, -, x, y⟩ := vpeta ha hb hG hJ h
  refine ⟨h.ravnovesje, fun X => ⟨T - X, by ring⟩, e, x, y, ?_⟩
  rw [x, y, div_lt_div_iff_of_pos_right (by positivity), mul_lt_mul_iff_right₀ hT]

example := staticno_nedolocena_gred (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)) (by norm_num) (vzg (P := kolobar 0 40) (T := 1200000) (a := 400) (b := 800) (G := 80000)
  (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- Isti navor, dvojni premer: napetost na površini osminska, zasuk šestnajstinski; pri nategu sta napetost F/A in podaljšek FL/(EA) četrtinska.
trditev: UNI-ULFKKT-STROJGRAD/torzija#dvojni-premer
besedilo: »$\tau_{\max} \propto 1/d^3$ se zmanjša osemkrat, $\varphi \propto 1/d^4$ šestnajstkrat. Pri nategu se $\sigma$ in $\Delta L$ zmanjšata le štirikrat, ker je $A \propto d^2$.« -/
theorem dvojni_premer {d T L G φ φ' : ℝ} {γ τ γ' τ' : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) (h' : Gred (kolobar 0 (2 * d)) T L G φ' γ' τ') :
    τ' (2 * d / 2) = τ (d / 2) / 8 ∧ φ' = φ / 16 ∧ (∀ F, F / volume.real (kolobar 0 (2 * d)) = F / volume.real (kolobar 0 d) / 4) ∧
      ∀ F E, F * L / (E * volume.real (kolobar 0 (2 * d))) = F * L / (E * volume.real (kolobar 0 d)) / 4 := by
  have := pi_pos; have hd := b.1; have := b.2.1; have := b.2.2
  obtain ⟨-, x, y⟩ := polna b h
  obtain ⟨-, x', y'⟩ := polna ⟨by linarith, b.2⟩ h'
  have e : volume.real (kolobar 0 (2 * d)) = 4 * volume.real (kolobar 0 d) := by
    rw [ploscina ⟨le_rfl, by linarith⟩, ploscina ⟨le_rfl, hd.le⟩]; ring
  refine ⟨by rw [x, x']; field_simp; norm_num, by rw [y, y']; field_simp; norm_num, fun F => by rw [e]; ring, fun F E => by rw [e]; ring⟩

example := dvojni_premer (by norm_num) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num)) (zgk (d := 0) (D := 2 * 20) (T := 150000) (L := 300) (G := 80000) (by norm_num))

/-- Element pod čistim strigom τ (simetrični tenzor, tudi v vzdolžni ravnini τ). Normalna napetost v smeri kota θ proti osi je τ sin 2θ; pri 45° in −45° sta τ in −τ, tam ni striga (lastna vektorja), med vsemi smermi pa sta to skrajni vrednosti.
trditev: UNI-ULFKKT-STROJGRAD/torzija#glavni-napetosti
besedilo: »V smereh pod $45^\circ$ na os sta zato glavni napetosti $\sigma_{1,2} = \pm\tau$« -/
theorem glavni_napetosti (τ : ℝ) (hτ : 0 ≤ τ) (n : ℝ → Fin 2 → ℝ) (hn : ∀ θ, n θ = ![cos θ, sin θ]) :
    (∀ θ, n θ ⬝ᵥ Matrix.mulVec !![0, τ; τ, 0] (n θ) = τ * sin (2 * θ)) ∧ Matrix.mulVec !![0, τ; τ, 0] (n (π / 4)) = τ • n (π / 4) ∧
      Matrix.mulVec !![0, τ; τ, 0] (n (-(π / 4))) = (-τ) • n (-(π / 4)) ∧ ∀ θ, -τ ≤ τ * sin (2 * θ) ∧ τ * sin (2 * θ) ≤ τ := by
  refine ⟨fun θ => ?_, ?_, ?_, fun θ => ⟨by nlinarith [neg_one_le_sin (2 * θ)], by nlinarith [sin_le_one (2 * θ)]⟩⟩
  · rw [hn, sin_two_mul]; simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two]; ring
  · rw [hn, cos_pi_div_four, sin_pi_div_four]; ext i; fin_cases i <;> simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two]
  · rw [hn, cos_neg, sin_neg, cos_pi_div_four, sin_pi_div_four]; ext i; fin_cases i <;> simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two]

example := glavni_napetosti 5 (by norm_num) (fun θ => ![cos θ, sin θ]) (fun _ => rfl)

/-! ## Primera 1 in 2: gred kolesa roverja (d = 20 mm, T = 150 000 N mm, L = 300 mm, G = 80 000 MPa) -/

/-- Napetost na razdalji ρ, izražena z največjo.
trditev: UNI-ULFKKT-STROJGRAD/torzija#napetost-s-povrsino
besedilo: »$\tau_{\max} = \dfrac{16\,T}{\pi d^3}$, $\quad \tau(\rho) = \tau_{\max}\,\dfrac{\rho}{d/2}$« -/
theorem napetost_s_povrsino {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ (d / 2) = 16 * T / (π * d ^ 3) ∧ ∀ ρ, 0 ≤ ρ → τ ρ = τ (d / 2) * (ρ / (d / 2)) := by
  obtain ⟨p, q, -⟩ := polna b h
  have := pi_pos; have hd := b.1
  exact ⟨q, fun ρ hρ => by rw [q, p ρ hρ]; field_simp; ring⟩

example := (napetost_s_povrsino (by norm_num) (zgk (d := 0) (D := 20) (T := 150000) (L := 300) (G := 80000) (by norm_num))).2 5 (by norm_num)

/-- Z milimetrom 1/1000 m je 150 N m = 150 000 N mm; N/mm² je 10⁶ N/m², torej MPa.
trditev: UNI-ULFKKT-STROJGRAD/torzija#pretvorba-navora
besedilo: »Navor pretvorimo v $\mathrm{N\,mm}$, da dobimo napetost v $\mathrm{N/mm^2} = \mathrm{MPa}$.« -/
theorem pretvorba_navora (mm : ℝ) (h : mm = 1 / 1000) : (150 : ℝ) * 1 = 150000 * (1 * mm) ∧ 1 / mm ^ 2 = 10 ^ 6 := by subst h; norm_num

example := pretvorba_navora _ rfl

/-- pomozno -/
theorem rover_zg : Gred (kolobar 0 20) 150000 300 80000 (150000 * 300 / (80000 * Jp (kolobar 0 20))) (fun ρ => 150000 * ρ / (80000 * Jp (kolobar 0 20)))
    (fun ρ => 150000 * ρ / Jp (kolobar 0 20)) := zgk (by norm_num)
/-- pomozno -/
theorem rover {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : τ 10 = 300 / π ∧ τ 5 = 150 / π ∧ φ = 0.1125 / π := by
  have := pi_pos
  obtain ⟨p, q, r⟩ := polna (by norm_num) h
  exact ⟨by rw [p 10 (by norm_num)]; field_simp; norm_num, by rw [p 5 (by norm_num)]; field_simp; norm_num, by rw [r]; field_simp; norm_num⟩

/-- Največja napetost (na površini, ρ = 10 mm).
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-povrsina
besedilo: »$\tau_{\max} = \dfrac{16 \cdot 150\,000\,\mathrm{N\,mm}}{\pi \cdot (20\,\mathrm{mm})^3} \approx 95{,}5\,\mathrm{MPa}$.« -/
theorem rover_povrsina {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : τ 10 = 16 * 150000 / (π * 20 ^ 3) ∧ |τ 10 - 95.5| < 0.05 := by
  have := pi_pos
  rw [(rover h).1]; exact ⟨by field_simp; norm_num, dpi rfl (by norm_num)⟩

example := rover_povrsina rover_zg

/-- Na polovici polmera je polovica največje napetosti (95,5/2 = 47,75 je točno na polovici zadnjega mesta, natančna vrednost je 47,746).
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-polovica
besedilo: »Točka $5\,\mathrm{mm}$ od osi leži na polovici polmera, zato je $\tau \approx 95{,}5\,\mathrm{MPa} / 2 \approx 47{,}7\,\mathrm{MPa}$ (z nezaokroženo napetostjo).« -/
theorem rover_polovica {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : (5 : ℝ) = 10 / 2 ∧ τ 5 = τ 10 / 2 ∧ |(95.5 : ℝ) / 2 - 47.7| ≤ 0.05 ∧ |τ 5 - 47.7| < 0.05 := by
  obtain ⟨a, b, -⟩ := rover h
  exact ⟨by norm_num, by rw [a, b]; ring, by norm_num [abs_le], by rw [b]; exact dpi rfl (by norm_num)⟩

example := rover_polovica rover_zg

/-- Odgovor na primer 1.
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-odgovor
besedilo: »Odgovor: na površini je $\tau_{\max} \approx 95{,}5\,\mathrm{MPa}$, na polovici polmera pa okoli $47{,}7\,\mathrm{MPa}$.« -/
theorem rover_odgovor {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : |τ 10 - 95.5| < 0.05 ∧ |τ (10 / 2) - 47.7| < 0.05 := by
  rw [show (10 / 2 : ℝ) = 5 by norm_num]; exact ⟨(rover_povrsina h).2, (rover_polovica h).2.2.2⟩

example := rover_odgovor rover_zg

/-- J polnega kroga in zasuk polne gredi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#moment-in-zasuk
besedilo: »$J = \dfrac{\pi d^4}{32}$, $\quad \varphi = \dfrac{TL}{GJ}$« -/
theorem moment_in_zasuk {d T L G φ J : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hJ : J = Jp (kolobar 0 d)) (h : Gred (kolobar 0 d) T L G φ γ τ) : J = π * d ^ 4 / 32 ∧ φ = T * L / (G * J) := by
  subst hJ; exact ⟨jkrog b.1.le, (gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h).2.2⟩

example := moment_in_zasuk (by norm_num) rfl rover_zg

/-- Polarni vztrajnostni moment kroga premera 20 mm.
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-moment
besedilo: »$J = \dfrac{\pi \cdot (20\,\mathrm{mm})^4}{32} \approx 15\,708\,\mathrm{mm^4}$.« -/
theorem rover_moment : Jp (kolobar 0 20) = π * 20 ^ 4 / 32 ∧ |Jp (kolobar 0 20) - 15708| < 0.5 := by
  have := jkrog (d := 20) (by norm_num)
  exact ⟨this, kpi (k := 5000) (by rw [this]; ring) (by norm_num)⟩

/-- Torzijska togost GJ v 10⁹ N mm².
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-togost
besedilo: »Torzijska togost: $GJ \approx 80\,000\,\mathrm{MPa} \cdot 15\,708\,\mathrm{mm^4} \approx 1{,}257 \cdot 10^9\,\mathrm{N\,mm^2}$.« -/
theorem rover_togost : |(80000 * 15708 : ℝ) / 10 ^ 9 - 1.257| < 0.0005 ∧ |80000 * Jp (kolobar 0 20) / 10 ^ 9 - 1.257| < 0.0005 :=
  ⟨by norm_num [abs_lt], kpi (k := 0.4) (by rw [rover_moment.1]; norm_num; ring) (by norm_num)⟩

/-- Zasuk v radianih.
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-zasuk
besedilo: »$\varphi = \dfrac{150\,000\,\mathrm{N\,mm} \cdot 300\,\mathrm{mm}}{1{,}257 \cdot 10^9\,\mathrm{N\,mm^2}} \approx 0{,}0358\,\mathrm{rad}$.« -/
theorem rover_zasuk {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : |(150000 * 300 : ℝ) / (1.257 * 10 ^ 9) - 0.0358| < 0.00005 ∧ |φ - 0.0358| < 0.00005 := by
  rw [(rover h).2.2]; exact ⟨by norm_num [abs_lt], dpi rfl (by norm_num)⟩

example := rover_zasuk rover_zg

/-- Zasuk v stopinjah.
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-stopinje
besedilo: »V stopinjah: $0{,}0358 \cdot 180^\circ / \pi \approx 2{,}05^\circ$.« -/
theorem rover_stopinje {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : |(0.0358 : ℝ) * 180 / π - 2.05| < 0.005 ∧ |st φ - 2.05| < 0.005 := by
  have k := pi_kv; have := pi_pos
  refine ⟨dpi rfl (by norm_num), ulo (p := 20.25) (q := π ^ 2) ?_ (by positivity) (by linarith) (by linarith)⟩
  rw [(rover h).2.2, st]; field_simp; norm_num

example := rover_stopinje rover_zg

/-- Zasuk na celo stopinjo.
trditev: UNI-ULFKKT-STROJGRAD/torzija#rover-zaostanek
besedilo: »Odgovor: kolo zaostane za motorjem za približno $2^\circ$.« -/
theorem rover_zaostanek {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 0 20) 150000 300 80000 φ γ τ) : 0 < φ ∧ |st φ - 2| < 0.5 := by
  have k := abs_lt.1 (rover_stopinje h).2
  exact ⟨by rw [(rover h).2.2]; have := pi_pos; positivity, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := rover_zaostanek rover_zg

/-! ## Primer 3: votla gred -/

/-- Ploščina kolobarja (mera množice), J in največja napetost v cevi z d = kD.
trditev: UNI-ULFKKT-STROJGRAD/torzija#obrazci-za-cev
besedilo: »$A = \dfrac{\pi (D^2 - d^2)}{4}$, $\quad J = \dfrac{\pi (D^4 - d^4)}{32}$, $\quad \tau_{\max} = \dfrac{T\,D/2}{J} = \dfrac{16\,T}{\pi D^3 (1 - k^4)}$« -/
theorem obrazci_za_cev {D k T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < D ∧ 0 < L ∧ 0 < G) (hk : 0 ≤ k ∧ k < 1) (h : Gred (kolobar (k * D) D) T L G φ γ τ) :
    volume.real (kolobar (k * D) D) = π * (D ^ 2 - (k * D) ^ 2) / 4 ∧ Jp (kolobar (k * D) D) = π * (D ^ 4 - (k * D) ^ 4) / 32 ∧ τ (D / 2) = T * (D / 2) / Jp (kolobar (k * D) D) ∧
      τ (D / 2) = 16 * T / (π * D ^ 3 * (1 - k ^ 4)) := by
  have q : 0 ≤ k * D ∧ k * D ≤ D := ⟨mul_nonneg hk.1 b.1.le, by nlinarith [b.1]⟩
  exact ⟨ploscina q, jkol q, cev b hk h⟩

example := obrazci_za_cev (D := 24) (k := 0.75) (T := 150000) (L := 300) (G := 80000) (by norm_num) (by norm_num) (zgk (by norm_num))

/-- Pri enaki dolžini l in gostoti g je masa g · ploščina · l; razmerje mas cevi in polne gredi je razmerje ploščin.
trditev: UNI-ULFKKT-STROJGRAD/torzija#razmerje-mas
besedilo: »Masa je sorazmerna s ploščino preseka. Razmerje: $\dfrac{D^2 - d^2}{d_0^2} = \dfrac{576 - 324}{400} = 0{,}63$.« -/
theorem razmerje_mas (g l : ℝ) (hg : 0 < g) (hl : 0 < l) : g * volume.real (kolobar 18 24) * l / (g * volume.real (kolobar 0 20) * l) = (24 ^ 2 - 18 ^ 2) / 20 ^ 2 ∧
    ((24 : ℝ) ^ 2 - 18 ^ 2) / 20 ^ 2 = (576 - 324) / 400 ∧ ((576 : ℝ) - 324) / 400 = 0.63 := by
  have := pi_pos
  rw [ploscina (by norm_num), ploscina (by norm_num)]
  exact ⟨by field_simp; norm_num, by norm_num, by norm_num⟩

example := razmerje_mas 1 1 (by norm_num) (by norm_num)

/-- Cev ima 63 % ploščine (mase) polne gredi, prihranek je 37 %.
trditev: UNI-ULFKKT-STROJGRAD/torzija#lazja-cev
besedilo: »Cev ima torej le $63\,\%$ mase polne gredi, je za $37\,\%$ lažja.« -/
theorem lazja_cev : volume.real (kolobar 18 24) = 63 / 100 * volume.real (kolobar 0 20) ∧ 1 - volume.real (kolobar 18 24) / volume.real (kolobar 0 20) = 37 / 100 := by
  have := pi_pos
  rw [ploscina (by norm_num), ploscina (by norm_num)]
  exact ⟨by ring, by field_simp; norm_num⟩

/-- J cevi 24/18 mm je večji kot J polne gredi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#moment-cevi
besedilo: »$J = \dfrac{\pi \cdot (331\,776 - 104\,976)\,\mathrm{mm^4}}{32} \approx 22\,266\,\mathrm{mm^4}$, več kot pri polni gredi ($15\,708\,\mathrm{mm^4}$).« -/
theorem moment_cevi : Jp (kolobar 18 24) = π * (331776 - 104976) / 32 ∧ |Jp (kolobar 18 24) - 22266| < 0.5 ∧ Jp (kolobar 0 20) < Jp (kolobar 18 24) ∧ |Jp (kolobar 0 20) - 15708| < 0.5 := by
  have e := jkol (d := 18) (D := 24) (by norm_num)
  have := pi_pos
  exact ⟨by rw [e]; norm_num, kpi (k := 7087.5) (by rw [e]; norm_num; ring) (by norm_num), by rw [e, rover_moment.1]; nlinarith, rover_moment.2⟩

/-- pomozno -/
theorem cev24 {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 18 24) 150000 300 80000 φ γ τ) : τ 12 = 150000 * 12 / Jp (kolobar 18 24) ∧ |τ 12 - 80.84| < 0.005 := by
  have := pi_pos
  have e := ((gred (by norm_num) (by norm_num) (jpoz (by norm_num)) h).1 12 (by norm_num)).2.2
  refine ⟨e, dpi (k := 1800000 / 7087.5) ?_ (by norm_num)⟩
  rw [e, jkol (by norm_num)]; field_simp; norm_num
/-- pomozno -/
theorem cev24_zg : Gred (kolobar 18 24) 150000 300 80000 (150000 * 300 / (80000 * Jp (kolobar 18 24))) (fun ρ => 150000 * ρ / (80000 * Jp (kolobar 18 24)))
    (fun ρ => 150000 * ρ / Jp (kolobar 18 24)) := zgk (by norm_num)

/-- Napetost na zunanji površini cevi (ρ = 12 mm).
trditev: UNI-ULFKKT-STROJGRAD/torzija#napetost-cevi
besedilo: »Napetost na zunanji površini: $\tau_{\max} = \dfrac{150\,000\,\mathrm{N\,mm} \cdot 12\,\mathrm{mm}}{22\,266\,\mathrm{mm^4}} \approx 80{,}8\,\mathrm{MPa}$.« -/
theorem napetost_cevi {φ : ℝ} {γ τ : ℝ → ℝ} (h : Gred (kolobar 18 24) 150000 300 80000 φ γ τ) : |(150000 * 12 : ℝ) / 22266 - 80.8| < 0.05 ∧ |τ 12 - 80.8| < 0.05 := by
  have k := abs_lt.1 (cev24 h).2
  exact ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := napetost_cevi cev24_zg

/-- Cev z razmerjem 0,75, ki ima isto največjo napetost kot polna gred premera 20 mm.
pomozno -/
theorem enaka_trdnost {D : ℝ} (hD : 0 < D) (h : D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3) : |D - 22.703| < 0.001 := by
  have : D ^ 3 = 2048000 / 175 := by norm_num at h ⊢; linarith
  refine kor 3 hD.le (by norm_num) ?_ ?_ <;> rw [this] <;> norm_num

/-- Enaka največja napetost pri istem navoru je enakovredna enačbi D³(1 − k⁴) = d₀³ (in enakima W_p); pri k = 0,75 in d₀ = 20 mm je rešitev ena sama, zapisana zaokroženo.
trditev: UNI-ULFKKT-STROJGRAD/torzija#enako-trdna-cev
besedilo: »Obratno vprašanje: enaka $\tau_{\max}$ pri istem $T$ zahteva enak $W_\mathrm{p}$, torej $D^3(1 - k^4) = d_0^3$. Z $1 - 0{,}75^4 = 0{,}6836$ dobimo $D = 20\,\mathrm{mm}/\sqrt[3]{0{,}6836} \approx 22{,}7\,\mathrm{mm}$ in notranji premer $0{,}75 \cdot 22{,}7 \approx 17{,}0\,\mathrm{mm}$.« -/
theorem enako_trdna_cev {D T L G φ φ' : ℝ} {γ τ γ' τ' : ℝ → ℝ} (b : 0 < D ∧ 0 < L ∧ 0 < G) (hT : 0 < T) (h : Gred (kolobar (0.75 * D) D) T L G φ γ τ) (h' : Gred (kolobar 0 20) T L G φ' γ' τ') :
    (τ (D / 2) = τ' (20 / 2) ↔ D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3) ∧ |(1 : ℝ) - 0.75 ^ 4 - 0.6836| < 0.00005 ∧
      (D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3 → D = 20 / (1 - 0.75 ^ 4) ^ (1 / 3 : ℝ) ∧ |D - 22.7| < 0.05 ∧ |0.75 * D - 17.0| < 0.05) := by
  have := pi_pos; have hD := b.1
  refine ⟨?_, by norm_num [abs_lt], fun e => ?_⟩
  · rw [(cev b (by norm_num) h).2, (polna ⟨by norm_num, b.2⟩ h').2.1, div_eq_div_iff (by norm_num; positivity) (by positivity)]
    constructor
    · intro e
      refine mul_left_cancel₀ (show 16 * T * π ≠ 0 by positivity) ?_
      linear_combination -e
    · intro e; linear_combination (-(16 * T * π)) * e
  · have k := abs_lt.1 (enaka_trdnost hD e)
    refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
    have q : (0 : ℝ) < 1 - 0.75 ^ 4 := by norm_num
    generalize (1 : ℝ) - 0.75 ^ 4 = c at *
    have r : (c ^ (1 / 3 : ℝ)) ^ 3 = c := by rw [← Real.rpow_natCast, ← Real.rpow_mul q.le]; norm_num
    rw [eq_div_iff (by positivity)]
    refine (pow_left_inj₀ (by positivity) (by norm_num) three_ne_zero).1 ?_
    rw [mul_pow, r, e]

/-- pomozno -/
theorem cev_koren : ∃ D : ℝ, 0 < D ∧ D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3 := by
  obtain ⟨m, m0, hm, -⟩ := najm 3 three_ne_zero (q := 2048000 / 175) (by norm_num)
  exact ⟨m, m0, by rw [hm]; norm_num⟩

example := (enako_trdna_cev (D := cev_koren.choose) (T := 150000) (L := 300) (G := 80000) ⟨cev_koren.choose_spec.1, by norm_num, by norm_num⟩ (by norm_num)
  (zgk ⟨mul_nonneg (by norm_num) cev_koren.choose_spec.1.le, by linarith [cev_koren.choose_spec.1], by norm_num, by norm_num⟩) (zgk (by norm_num))).2.2 cev_koren.choose_spec.2

/-- Razmerje ploščin enako trdne cevi in polne gredi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#masa-enako-trdne
besedilo: »Razmerje mas: $\dfrac{D^2(1 - k^2)}{d_0^2} = \dfrac{22{,}7^2 \cdot 0{,}4375}{400} \approx 0{,}564$.« -/
theorem masa_enako_trdne {D : ℝ} (hD : 0 < D) (h : D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3) : volume.real (kolobar (0.75 * D) D) / volume.real (kolobar 0 20) = D ^ 2 * (1 - 0.75 ^ 2) / 20 ^ 2 ∧
    |(22.7 : ℝ) ^ 2 * 0.4375 / 400 - 0.564| < 0.0005 ∧ |D ^ 2 * (1 - 0.75 ^ 2) / 20 ^ 2 - 0.564| < 0.0005 := by
  have := pi_pos
  have k := abs_lt.1 (enaka_trdnost hD h)
  refine ⟨?_, by norm_num [abs_lt], ?_⟩
  · rw [ploscina ⟨by linarith, by linarith⟩, ploscina (by norm_num)]; field_simp; norm_num
  · rw [abs_lt]; constructor <;> norm_num <;> nlinarith [k.1, k.2]

example := masa_enako_trdne cev_koren.choose_spec.1 cev_koren.choose_spec.2

/-- Povzetek: prihranka mase obeh cevi in napetosti.
trditev: UNI-ULFKKT-STROJGRAD/torzija#odgovor-votla-gred
besedilo: »Odgovor: prva cev je za $37\,\%$ lažja, največja napetost pa se zniža s $95{,}5$ na približno $80{,}8\,\mathrm{MPa}$. Cev z $D \approx 22{,}7\,\mathrm{mm}$ in $d \approx 17{,}0\,\mathrm{mm}$ je enako trdna kot polna gred in za okoli $44\,\%$ lažja.« -/
theorem odgovor_votla_gred {φ φ' D : ℝ} {γ τ γ' τ' : ℝ → ℝ} (h : Gred (kolobar 18 24) 150000 300 80000 φ γ τ) (h' : Gred (kolobar 0 20) 150000 300 80000 φ' γ' τ') (hD : 0 < D)
    (e : D ^ 3 * (1 - 0.75 ^ 4) = 20 ^ 3) : 1 - volume.real (kolobar 18 24) / volume.real (kolobar 0 20) = 37 / 100 ∧ |τ' 10 - 95.5| < 0.05 ∧ |τ 12 - 80.8| < 0.05 ∧ |D - 22.7| < 0.05 ∧
      |0.75 * D - 17.0| < 0.05 ∧ |100 * (1 - volume.real (kolobar (0.75 * D) D) / volume.real (kolobar 0 20)) - 44| < 0.5 := by
  have k := abs_lt.1 (enaka_trdnost hD e)
  obtain ⟨a, -, b⟩ := masa_enako_trdne hD e
  have b := abs_lt.1 b
  refine ⟨lazja_cev.2, (rover_povrsina h').2, (napetost_cevi h).2, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [a, abs_lt]; constructor <;> linarith [b.1, b.2]

example := odgovor_votla_gred cev24_zg rover_zg cev_koren.choose_spec.1 cev_koren.choose_spec.2

/-! ## Primer 4: sveder (T = 40 000 N mm, dovoljeno 60 MPa) -/

/-- Trdnostni pogoj za polno gred je enakovreden spodnji meji premera.
trditev: UNI-ULFKKT-STROJGRAD/torzija#dimenzioniranje-gredi
besedilo: »$\tau_{\max} = \dfrac{16\,T}{\pi d^3} \le \tau_{\text{dop}}$ $\;\Rightarrow\;$ $d \ge \sqrt[3]{\dfrac{16\,T}{\pi\,\tau_{\text{dop}}}}$« -/
theorem dimenzioniranje_gredi {T s d L G φ : ℝ} {γ τ : ℝ → ℝ} (hT : 0 < T) (hs : 0 < s) (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ (d / 2) = 16 * T / (π * d ^ 3) ∧ (τ (d / 2) ≤ s ↔ (16 * T / (π * s)) ^ (1 / 3 : ℝ) ≤ d) := by
  have := pi_pos; have hd := b.1
  have q : 0 < 16 * T / (π * s) := by positivity
  refine ⟨(polna b h).2.1, ?_⟩
  rw [(polna b h).2.1, trd hs b.1]
  generalize 16 * T / (π * s) = c at *
  have r : (c ^ (1 / 3 : ℝ)) ^ 3 = c := by rw [← Real.rpow_natCast, ← Real.rpow_mul q.le]; norm_num
  nth_rw 1 [← r]
  exact pow_le_pow_iff_left₀ (by positivity) hd.le three_ne_zero

example := dimenzioniranje_gredi (d := 16) (T := 40000) (s := 60) (L := 100) (G := 44000) (by norm_num) (by norm_num) (by norm_num) (zgk (by norm_num))

/-- Napetost na površini je enaka dovoljeni natanko pri tem d³.
trditev: UNI-ULFKKT-STROJGRAD/torzija#obrat-za-premer
besedilo: »Neznanka je premer, zato enačbo za $\tau_{\max}$ obrnemo: $d^3 = \dfrac{16\,T}{\pi\,\tau_{\text{dop}}}$.« -/
theorem obrat_za_premer {T s d : ℝ} (hs : 0 < s) (hd : 0 < d) : 16 * T / (π * d ^ 3) = s ↔ d ^ 3 = 16 * T / (π * s) := by
  have := pi_pos
  rw [div_eq_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := obrat_za_premer (T := 40000) (s := 60) (d := 15) (by norm_num) (by norm_num)

/-- Enačba za premer svedra z vstavljenimi podatki.
trditev: UNI-ULFKKT-STROJGRAD/torzija#vstavljeni-sveder
besedilo: »Vstavi: $d^3 = \dfrac{16 \cdot 40\,000\,\mathrm{N\,mm}}{\pi \cdot 60\,\mathrm{N/mm^2}}$.« -/
theorem vstavljeni_sveder {d L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) 40000 L G φ γ τ) : τ (d / 2) = 60 ↔ d ^ 3 = 16 * 40000 / (π * 60) := by
  rw [(polna b h).2.1]; exact obrat_za_premer (by norm_num) b.1

example := vstavljeni_sveder (d := 15) (L := 100) (G := 44000) (by norm_num) (zgk (by norm_num))

/-- Mejni premer m (d³ in d zaokrožena); trdnostni pogoj izpolnijo natanko premeri od m naprej, G in L ne nastopata: 16 mm ga izpolni, pri 15 mm je napetost nad 60 MPa.
trditev: UNI-ULFKKT-STROJGRAD/torzija#premer-svedra
besedilo: »$d^3 \approx 3395\,\mathrm{mm^3}$, torej $d \ge \sqrt[3]{3395}\,\mathrm{mm} \approx 15{,}03\,\mathrm{mm}$; izberemo $16\,\mathrm{mm}$ ($15\,\mathrm{mm}$ bi bil malenkost premalo).« -/
theorem premer_svedra : ∃ m : ℝ, m ^ 3 = 16 * 40000 / (π * 60) ∧ |m ^ 3 - 3395| < 0.5 ∧ |m - 15.03| < 0.005 ∧
    ∀ (d L G φ : ℝ) (γ τ : ℝ → ℝ), 0 < d ∧ 0 < L ∧ 0 < G → Gred (kolobar 0 d) 40000 L G φ γ τ → (τ (d / 2) ≤ 60 ↔ m ≤ d) ∧ (d = 16 → τ (d / 2) ≤ 60) ∧ (d = 15 → 60 < τ (d / 2)) := by
  have := pi_pos
  obtain ⟨m, m0, hm, k⟩ := najm 3 three_ne_zero (q := 16 * 40000 / (π * 60)) (by positivity)
  have a : |m ^ 3 - 3395| < 0.5 := by rw [hm]; exact dpi (k := 32000 / 3) (by field_simp; norm_num) (by norm_num)
  have c := abs_lt.1 a
  have e : |m - 15.03| < 0.005 := kor 3 m0.le (by norm_num) (by norm_num; linarith [c.1]) (by norm_num; linarith [c.2])
  have e' := abs_lt.1 e
  refine ⟨m, hm, a, e, fun d L G φ γ τ b h => ?_⟩
  have g : τ (d / 2) ≤ 60 ↔ m ≤ d := by rw [(polna b h).2.1, trd (by norm_num) b.1, k d b.1]
  exact ⟨g, fun q => g.2 (by linarith [e'.2]), fun q => not_le.1 fun r => by linarith [g.1 r, e'.1]⟩

example := (premer_svedra.choose_spec.2.2.2 16 100 44000 _ _ _ (by norm_num) (zgk (by norm_num))).2.1 rfl
example := (premer_svedra.choose_spec.2.2.2 15 100 44000 _ _ _ (by norm_num) (zgk (by norm_num))).2.2 rfl

/-! ## Pogoste napake in povzetek -/

/-- Na osi je napetost nič, raste linearno; T/A (različen od 0) zato ne more biti napetost na osi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#napacna-enakomernost
besedilo: »Pri torziji je na osi nič in linearno raste do površine. Zato $\tau = T/A$ ne velja; prava formula je $\tau = T\rho/J$.« -/
theorem napacna_enakomernost {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hT : 0 < T) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ 0 = 0 ∧ (∀ ρ, 0 ≤ ρ → τ ρ = T * ρ / Jp (kolobar 0 d)) ∧ τ 0 ≠ T / volume.real (kolobar 0 d) := by
  have k := (gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h).1
  have z : τ 0 = 0 := by rw [(k 0 le_rfl).2.2]; simp
  have := pi_pos; have hd := b.1
  refine ⟨z, fun ρ hρ => (k ρ hρ).2.2, ?_⟩
  rw [z, ploscina ⟨le_rfl, hd.le⟩, show d ^ 2 - 0 ^ 2 = d ^ 2 by ring]
  have : 0 < T / (π * d ^ 2 / 4) := by positivity
  exact this.ne

example := (napacna_enakomernost (by norm_num) (by norm_num) rover_zg).2.1 5 (by norm_num)

/-- Z izmerjenim kotom s stopinj je φ = s π/180. Navor in γ dasta prave vrednosti; številska vrednost v stopinjah brez pretvorbe je 180/π-krat (več kot 57-krat) prevelika.
trditev: UNI-ULFKKT-STROJGRAD/torzija#kot-v-stopinjah
besedilo: »$\varphi = TL/(GJ)$ in $\gamma = \rho\varphi/L$ zahtevata radiane. Izmerjen kot v stopinjah najprej pomnoži s $\pi/180^\circ$.« -/
theorem kot_v_stopinjah {P : Set R2} {T L G φ s : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) (hs : φ = s * π / 180) :
    T = G * Jp P * (s * π / 180) / L ∧ (∀ ρ, 0 ≤ ρ → γ ρ = ρ * (s * π / 180) / L) ∧ s = φ * (180 / π) ∧ 57 < 180 / π := by
  have := pi_meji; have := pi_pos
  obtain ⟨a, b, -⟩ := gred hL hG hJ h
  refine ⟨by rw [b, hs]; ring, fun ρ hρ => by rw [(a ρ hρ).1, hs], by rw [hs]; field_simp, by rw [lt_div_iff₀ pi_pos]; linarith⟩

example := (kot_v_stopinjah (s := st (150000 * 300 / (80000 * Jp (kolobar 0 20)))) (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg
  (by have := pi_pos; unfold st; field_simp)).2.1 5 (by norm_num)

/-- Kdor v obrazca za τ in φ namesto J vstavi I = J/2, dobi dvakrat preveliki vrednosti.
trditev: UNI-ULFKKT-STROJGRAD/torzija#zamenjava-j-in-i
besedilo: »Pri torziji je potreben polarni $J = \pi d^4/32 = 2I$. Kdor vzame $I$, dobi dvakrat preveliko napetost in zasuk.« -/
theorem zamenjava_j_in_i {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    Jp (kolobar 0 d) = π * d ^ 4 / 32 ∧ Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) ∧ (∀ ρ, 0 ≤ ρ → T * ρ / Iz (kolobar 0 d) = 2 * τ ρ) ∧ T * L / (G * Iz (kolobar 0 d)) = 2 * φ := by
  have j := jpoz (d := 0) (D := d) ⟨le_rfl, b.1⟩
  have e := (j_je_dva_i b.1.le).2.2.2
  obtain ⟨a, -, c⟩ := gred b.2.1 b.2.2 j h
  have i : Iz (kolobar 0 d) = Jp (kolobar 0 d) / 2 := by linarith
  have := b.2.2
  exact ⟨jkrog b.1.le, e, fun ρ hρ => by rw [(a ρ hρ).2.2, i]; field_simp, by rw [c, i]; field_simp⟩

example := (zamenjava_j_in_i (by norm_num) rover_zg).2.2.1 5 (by norm_num)

/-- Vstavljen polmer namesto premera da osemkrat preveliko napetost; v Tρ/J je na površini ρ = d/2.
trditev: UNI-ULFKKT-STROJGRAD/torzija#polmer-namesto-premera
besedilo: »**Polmer namesto premera.** V $\tau_{\max} = 16T/(\pi d^3)$ je $d$ premer. Kdor vstavi polmer, dobi osemkrat preveliko napetost. V $\tau = T\rho/J$ pa je $\rho$ razdalja od osi, na površini $d/2$.« -/
theorem polmer_namesto_premera {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    τ (d / 2) = 16 * T / (π * d ^ 3) ∧ 16 * T / (π * (d / 2) ^ 3) = 8 * τ (d / 2) ∧ τ (d / 2) = T * (d / 2) / Jp (kolobar 0 d) := by
  have k := najvecja_napetost b h
  have := pi_pos; have := b.1
  exact ⟨k.2, by rw [k.2]; field_simp; norm_num, k.1⟩

example := polmer_namesto_premera (by norm_num) rover_zg

/-- Z E = 200 GPa namesto G = 80 GPa je izračunani zasuk 2,5-krat premajhen.
trditev: UNI-ULFKKT-STROJGRAD/torzija#e-namesto-g
besedilo: »Jeklo ima $E = 200\,\mathrm{GPa}$, a $G = 80\,\mathrm{GPa}$; z $E$ dobiš $2{,}5$-krat premajhen zasuk.« -/
theorem e_namesto_g {P : Set R2} {T L φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hJ : 0 < Jp P) (h : Gred P T L 80000 φ γ τ) : T * L / (200000 * Jp P) = φ / 2.5 := by
  rw [(gred hL (by norm_num) hJ h).2.2]; field_simp; norm_num; ring

example := e_namesto_g (by norm_num) (jpoz (by norm_num)) rover_zg

/-- Povzetek: linearno od 0 na osi do 16T/(πd³) na površini.
trditev: UNI-ULFKKT-STROJGRAD/torzija#povzetek-razporeditev
besedilo: »V okrogli gredi $\tau = T\rho/J$ raste linearno od $0$ na osi do $\tau_{\max} = \dfrac{16T}{\pi d^3}$ na površini.« -/
theorem povzetek_razporeditev {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    (∀ ρ, 0 ≤ ρ → τ ρ = T * ρ / Jp (kolobar 0 d)) ∧ τ 0 = 0 ∧ τ (d / 2) = 16 * T / (π * d ^ 3) ∧ ∀ t ∈ Icc (0 : ℝ) 1, τ (t * (d / 2)) = t * (16 * T / (π * d ^ 3)) := by
  have k := (gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h).1
  have n := najvecja_napetost b h
  have := b.1
  exact ⟨fun ρ hρ => (k ρ hρ).2.2, by rw [(k 0 le_rfl).2.2]; simp, n.2, fun t ht => by rw [← n.2, n.1, (k _ (mul_nonneg ht.1 (by linarith))).2.2]; ring⟩

example := (povzetek_razporeditev (by norm_num) rover_zg).2.2.2 0.5 (by norm_num)

/-- Integrali ρ² po krogu in kolobarju ter zveza z upogibnim momentom (tudi za kolobar).
trditev: UNI-ULFKKT-STROJGRAD/torzija#povzetek-momenti
besedilo: »Polarni vztrajnostni moment: $J = \pi d^4/32$ (poln krog), $J = \pi(D^4 - d^4)/32$ (cev); $J = 2I$.« -/
theorem povzetek_momenti {d D : ℝ} (hd : 0 ≤ d) (hD : d ≤ D) : Jp (kolobar 0 d) = π * d ^ 4 / 32 ∧ Jp (kolobar d D) = π * (D ^ 4 - d ^ 4) / 32 ∧ Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) ∧
    Jp (kolobar d D) = 2 * Iz (kolobar d D) := by
  have a := dvai 0 d; have b := dvai d D
  exact ⟨jkrog hd, jkol ⟨hd, hD⟩, by linarith [a.1, a.2], by linarith [b.1, b.2]⟩

example := povzetek_momenti (d := 18) (D := 24) (by norm_num) (by norm_num)

/-- Zasuk v radianih; obratno navor iz zasuka.
trditev: UNI-ULFKKT-STROJGRAD/torzija#povzetek-zasuk
besedilo: »Kot zasuka v radianih: $\varphi = \dfrac{TL}{GJ}$« -/
theorem povzetek_zasuk {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) : φ = T * L / (G * Jp P) ∧ T = G * Jp P * φ / L := by
  have k := (gred hL hG hJ h).2
  exact ⟨k.2, by rw [k.1]; ring⟩

example := povzetek_zasuk (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg

/-- Za k-kratni premer: napetost 1/k³, zasuk 1/k⁴. Votla gred (0 < k < 1) z enako ploščino (maso) ima pri istem navoru manjšo največjo napetost kot polna.
trditev: UNI-ULFKKT-STROJGRAD/torzija#povzetek-sorazmerja
besedilo: »$\tau_{\max} \propto 1/d^3$, $\varphi \propto 1/d^4$. Votla gred pri isti masi prenese več.« -/
theorem povzetek_sorazmerja : (∀ (d k T L G φ φ' : ℝ) (γ τ γ' τ' : ℝ → ℝ), 0 < d ∧ 0 < L ∧ 0 < G → 0 < k → Gred (kolobar 0 d) T L G φ γ τ → Gred (kolobar 0 (k * d)) T L G φ' γ' τ' →
      τ' (k * d / 2) = τ (d / 2) / k ^ 3 ∧ φ' = φ / k ^ 4) ∧
    ∀ (d D k T : ℝ), 0 < d → 0 < D → 0 < k → k < 1 → 0 < T → volume.real (kolobar (k * D) D) = volume.real (kolobar 0 d) →
      T * (D / 2) / Jp (kolobar (k * D) D) < T * (d / 2) / Jp (kolobar 0 d) := by
  have := pi_pos
  constructor
  · intro d k T L G φ φ' γ τ γ' τ' b hk h h'
    have hd := b.1; have := b.2.2
    obtain ⟨-, x, y⟩ := polna b h
    obtain ⟨-, x', y'⟩ := polna ⟨by positivity, b.2⟩ h'
    exact ⟨by rw [x, x']; field_simp, by rw [y, y']; field_simp⟩
  · intro d D k T hd hD hk hk1 hT e
    have kD : k * D < D := by nlinarith
    rw [ploscina ⟨by positivity, kD.le⟩, ploscina ⟨le_rfl, hd.le⟩] at e
    have e : D ^ 2 * (1 - k ^ 2) = d ^ 2 := by
      refine mul_left_cancel₀ this.ne' ?_; linear_combination 4 * e
    have dD : d < D := by
      refine lt_of_pow_lt_pow_left₀ 2 hD.le ?_
      rw [← e]; have : 0 < D ^ 2 * k ^ 2 := by positivity
      linarith
    have w := pow_lt_pow_left₀ kD (by positivity) four_ne_zero
    have w : 0 < D ^ 4 - (k * D) ^ 4 := by linarith
    rw [jkol ⟨by positivity, kD.le⟩, jkrog hd.le, div_lt_div_iff₀ (by positivity) (by positivity)]
    have f : D ^ 4 - (k * D) ^ 4 = d ^ 2 * (D ^ 2 * (1 + k ^ 2)) := by rw [← e]; ring
    rw [f]
    have g : D * d ^ 2 < d * (D ^ 2 * (1 + k ^ 2)) := by
      have h1 : D * d * d < D * d * D := mul_lt_mul_of_pos_left dD (by positivity)
      have h2 : 0 < d * D ^ 2 * k ^ 2 := by positivity
      nlinarith
    have := mul_lt_mul_of_pos_left g (show 0 < T * π * d ^ 2 / 64 by positivity)
    nlinarith

example := povzetek_sorazmerja.1 20 2 150000 300 80000 _ _ _ _ _ _ (by norm_num) (by norm_num) (zgk (by norm_num)) (zgk (by norm_num))
example := povzetek_sorazmerja.2 3 5 (4 / 5) 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [ploscina (by norm_num), ploscina (by norm_num)]; ring)

/-! ## Naloga 1: obojestransko vpeta gred (d = 40 mm, a = 400 mm, b = 800 mm, T = 1 200 000 N mm, G = 80 000 MPa) -/

/-- pomozno -/
theorem obe {d TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (hd : 0 < d) (h : Vpeta (kolobar 0 d) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) :
    TA = 800000 ∧ TB = 400000 ∧ τ₁ (d / 2) = 16 * 800000 / (π * d ^ 3) ∧ φ = 32 * 800000 * 400 / (80000 * (π * d ^ 4)) := by
  obtain ⟨-, -, a, b⟩ := vpeta (by norm_num) (by norm_num) (by norm_num) (jpoz ⟨le_rfl, hd⟩) h
  have a : TA = 800000 := by rw [a]; norm_num
  have p := polna ⟨hd, by norm_num, by norm_num⟩ h.leva
  rw [a] at p
  exact ⟨a, by rw [b]; norm_num, p.2.1, p.2.2⟩
/-- pomozno -/
theorem obe_zg {d : ℝ} (hd : 0 < d) : ∃ TA TB φ γ₁ τ₁ γ₂ τ₂, Vpeta (kolobar 0 d) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂ :=
  ⟨_, _, _, _, _, _, _, vzg (by norm_num) (by norm_num) (by norm_num) (jpoz ⟨le_rfl, hd⟩)⟩

/-- Enačba TA + TB = 1200 (N m) ima za vsako TA rešitev: sama reakcij ne določi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#ravnovesje-gredi
besedilo: »Ravnovesje: $T_A + T_B = T = 1200\,\mathrm{N\,m}$; ena enačba za dve neznanki« -/
theorem ravnovesje_gredi : {t : ℝ × ℝ | t.1 + t.2 = 1200}.Infinite := by
  refine infinite_of_injective_forall_mem (f := fun t : ℝ => (t, 1200 - t)) (fun a b h => (Prod.mk.inj h).1) fun t => ?_
  simp

/-- Enak zasuk prereza C z leve in desne (a = 400 mm, b = 1200 − 400 = 800 mm).
trditev: UNI-ULFKKT-STROJGRAD/torzija#skladnost-gredi
besedilo: »Skladnost: zasuk prereza C, izračunan z leve in z desne, je enak: $T_A a = T_B b$ z $b = 0{,}8\,\mathrm{m}$.« -/
theorem skladnost_gredi {d TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (hd : 0 < d) (h : Vpeta (kolobar 0 d) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) : TA * 400 = TB * 800 ∧ (1.2 : ℝ) - 0.4 = 0.8 :=
  ⟨(vpeta (by norm_num) (by norm_num) (by norm_num) (jpoz ⟨le_rfl, hd⟩) h).2.1, by norm_num⟩

example := skladnost_gredi (d := 40) (by norm_num) (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- Reakciji v N mm (800 in 400 N m).
trditev: UNI-ULFKKT-STROJGRAD/torzija#reakciji
besedilo: »$T_A = \frac{Tb}{L} = \frac{1200 \cdot 0{,}8}{1{,}2} = 800\,\mathrm{N\,m}$, $T_B = 400\,\mathrm{N\,m}$.« -/
theorem reakciji {d TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (hd : 0 < d) (h : Vpeta (kolobar 0 d) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) :
    TA = 1200 * 0.8 / 1.2 * 1000 ∧ TA = 800 * 1000 ∧ TB = 400 * 1000 := by
  obtain ⟨rfl, rfl, -⟩ := obe hd h; norm_num

example := reakciji (d := 40) (by norm_num) (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- Večji navor je v krajšem (levem) delu; pri d = 40 mm je napetost nad 60 MPa.
trditev: UNI-ULFKKT-STROJGRAD/torzija#trdnostni-pogoj-ni-izpolnjen
besedilo: »(b) Največji navor je v krajšem delu: $\tau_{\max} = \dfrac{16 \cdot 800\,000\,\mathrm{N\,mm}}{\pi \cdot (40\,\mathrm{mm})^3} \approx 63{,}7\,\mathrm{MPa} > 60\,\mathrm{MPa}$, pogoj ni izpolnjen.« -/
theorem trdnostni_pogoj_ni_izpolnjen {TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (h : Vpeta (kolobar 0 40) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) :
    TB < TA ∧ τ₁ (40 / 2) = 16 * 800000 / (π * 40 ^ 3) ∧ |τ₁ (40 / 2) - 63.7| < 0.05 ∧ 60 < τ₁ (40 / 2) := by
  have := pi_pos
  obtain ⟨rfl, rfl, c, -⟩ := obe (by norm_num) h
  have k : |τ₁ (40 / 2) - 63.7| < 0.05 := dpi (k := 200) (by rw [c]; field_simp; norm_num) (by norm_num)
  exact ⟨by norm_num, c, k, by linarith [(abs_lt.1 k).1]⟩

example := trdnostni_pogoj_ni_izpolnjen (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- Za vsak premer d sta reakciji enaki (GJ se pokrajša), zato pogoj 60 MPa izpolnijo natanko premeri od m ≈ 40,8 mm (m³ ≈ 67 906 mm³) naprej; najmanjše celo število je 41.
trditev: UNI-ULFKKT-STROJGRAD/torzija#najmanjsi-premer-gredi
besedilo: »Najmanjši premer: $d^3 \ge \dfrac{16 \cdot 800\,000}{\pi \cdot 60}\,\mathrm{mm^3} \approx 67\,906\,\mathrm{mm^3}$, $d \ge 40{,}8\,\mathrm{mm}$; izberemo $41\,\mathrm{mm}$ (sprememba $d$ reakcij ne spremeni, ker se $GJ$ pokrajša).« -/
theorem najmanjsi_premer_gredi : ∃ m : ℝ, |m ^ 3 - 67906| < 0.5 ∧ m ^ 3 = 16 * 800000 / (π * 60) ∧ |m - 40.8| < 0.05 ∧ (40 < m ∧ m ≤ 41) ∧
    ∀ (d TA TB φ : ℝ) (γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ), 0 < d → Vpeta (kolobar 0 d) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂ → TA = 800000 ∧ (τ₁ (d / 2) ≤ 60 ↔ m ≤ d) := by
  have := pi_pos
  obtain ⟨m, m0, hm, k⟩ := najm 3 three_ne_zero (q := 16 * 800000 / (π * 60)) (by positivity)
  have a : |m ^ 3 - 67906| < 0.5 := by rw [hm]; exact dpi (k := 640000 / 3) (by field_simp; norm_num) (by norm_num)
  have c := abs_lt.1 a
  have e : |m - 40.8| < 0.05 := kor 3 m0.le (by norm_num) (by norm_num; linarith [c.1]) (by norm_num; linarith [c.2])
  have f := abs_lt.1 e
  refine ⟨m, a, hm, e, ⟨by linarith [f.1], by linarith [f.2]⟩, fun d TA TB φ γ₁ τ₁ γ₂ τ₂ hd h => ?_⟩
  obtain ⟨x, -, y, -⟩ := obe hd h
  exact ⟨x, by rw [y, trd (by norm_num) hd, k d hd]⟩

example := najmanjsi_premer_gredi.choose_spec.2.2.2.2 41 _ _ _ _ _ _ _ (by norm_num) (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- J in GJ gredi premera 40 mm.
trditev: UNI-ULFKKT-STROJGRAD/torzija#togost-gredi-40
besedilo: »(c) $J = \dfrac{\pi \cdot 40^4}{32} \approx 251\,327\,\mathrm{mm^4}$, $GJ \approx 2{,}011 \cdot 10^{10}\,\mathrm{N\,mm^2}$.« -/
theorem togost_gredi_40 : Jp (kolobar 0 40) = π * 40 ^ 4 / 32 ∧ |Jp (kolobar 0 40) - 251327| < 0.5 ∧ |80000 * Jp (kolobar 0 40) / 10 ^ 10 - 2.011| < 0.0005 := by
  have e := jkrog (d := 40) (by norm_num)
  exact ⟨e, kpi (k := 80000) (by rw [e]; ring) (by norm_num), kpi (k := 0.64) (by rw [e]; norm_num; ring) (by norm_num)⟩

/-- Zasuk z leve in z desne, v radianih in stopinjah.
trditev: UNI-ULFKKT-STROJGRAD/torzija#zasuk-prereza-c
besedilo: »$\varphi_C = \dfrac{T_A a}{GJ} = \dfrac{800\,000 \cdot 400}{2{,}011 \cdot 10^{10}} \approx 0{,}0159\,\mathrm{rad} \approx 0{,}91^\circ$; kontrola z desne: $\frac{400\,000 \cdot 800}{2{,}011 \cdot 10^{10}}$ da isto.« -/
theorem zasuk_prereza_c {TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (h : Vpeta (kolobar 0 40) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) :
    φ = TA * 400 / (80000 * Jp (kolobar 0 40)) ∧ |(800000 * 400 : ℝ) / (2.011 * 10 ^ 10) - 0.0159| < 0.00005 ∧ |φ - 0.0159| < 0.00005 ∧ |st φ - 0.91| < 0.005 ∧
      φ = TB * 800 / (80000 * Jp (kolobar 0 40)) ∧ (400000 * 800 : ℝ) / (2.011 * 10 ^ 10) = 800000 * 400 / (2.011 * 10 ^ 10) := by
  have := pi_pos; have k := pi_kv
  have e := (obe (by norm_num) h).2.2.2
  have e : φ = 0.05 / π := by rw [e]; field_simp; norm_num
  have j := jpoz (d := 0) (D := 40) (by norm_num)
  refine ⟨(gred (by norm_num) (by norm_num) j h.leva).2.2, by norm_num [abs_lt], dpi e (by norm_num), ?_, (gred (by norm_num) (by norm_num) j h.desna).2.2, by norm_num⟩
  exact ulo (p := 9) (q := π ^ 2) (by rw [e, st]; field_simp; norm_num) (by positivity) (by linarith) (by linarith)

example := zasuk_prereza_c (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-- Povzetek izidov.
trditev: UNI-ULFKKT-STROJGRAD/torzija#odgovor-vpeta-gred
besedilo: »Odgovor: $T_A = 800\,\mathrm{N\,m}$, $T_B = 400\,\mathrm{N\,m}$; pri $40\,\mathrm{mm}$ je $\tau_{\max} \approx 63{,}7\,\mathrm{MPa}$, kar je preveč, potreben je premer vsaj $40{,}8\,\mathrm{mm}$; prerez C se zasuče za okoli $0{,}91^\circ$.« -/
theorem odgovor_vpeta_gred {TA TB φ : ℝ} {γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (h : Vpeta (kolobar 0 40) 1200000 400 800 80000 TA TB φ γ₁ τ₁ γ₂ τ₂) :
    TA = 800 * 1000 ∧ TB = 400 * 1000 ∧ |τ₁ (40 / 2) - 63.7| < 0.05 ∧ 60 < τ₁ (40 / 2) ∧ (∃ m : ℝ, |m - 40.8| < 0.05 ∧ ∀ d, 0 < d → (16 * 800000 / (π * d ^ 3) ≤ 60 ↔ m ≤ d)) ∧ |st φ - 0.91| < 0.005 := by
  have r := reakciji (by norm_num) h
  have t := trdnostni_pogoj_ni_izpolnjen h
  obtain ⟨m, -, -, e, -, k⟩ := najmanjsi_premer_gredi
  refine ⟨r.2.1, r.2.2, t.2.2.1, t.2.2.2, ⟨m, e, fun d hd => ?_⟩, (zasuk_prereza_c h).2.2.2.1⟩
  obtain ⟨TA, TB, φ, γ₁, τ₁, γ₂, τ₂, z⟩ := obe_zg hd
  rw [← (k d _ _ _ _ _ _ _ hd z).2, (obe hd z).2.2.1]

example := odgovor_vpeta_gred (vzg (by norm_num) (by norm_num) (by norm_num) (jpoz (by norm_num)))

/-! ## Naloga 2: izpeljava in votla gred enake mase -/

/-- Nagib in napetost v modelu gredi; na isti razdalji sta sorazmerna z zasukom.
trditev: UNI-ULFKKT-STROJGRAD/torzija#izpeljava-nagiba
besedilo: »$\gamma = \rho\varphi/L$, po Hookovem zakonu $\tau = G\rho\varphi/L$.« -/
theorem izpeljava_nagiba {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) (ρ : ℝ) (hρ : 0 ≤ ρ) : γ ρ = ρ * φ / L ∧ τ ρ = G * ρ * φ / L := by
  obtain ⟨a, b, -⟩ := (gred hL hG hJ h).1 ρ hρ
  exact ⟨a, by rw [b]; ring⟩

example := izpeljava_nagiba (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg 5 (by norm_num)

/-- Ravnovesje navorov po prerezu določi zasuk, ta pa napetost.
trditev: UNI-ULFKKT-STROJGRAD/torzija#izpeljava-ravnovesja
besedilo: »Ravnovesje: $T = \int_A \tau\rho\,\mathrm{d}A = \frac{G\varphi}{L} J$, torej $\varphi = \frac{TL}{GJ}$ in $\tau = \frac{T\rho}{J}$.« -/
theorem izpeljava_ravnovesja {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    ∫ q in P, τ ‖q‖ * ‖q‖ = G * φ / L * Jp P ∧ φ = T * L / (G * Jp P) ∧ ∀ ρ, 0 ≤ ρ → τ ρ = T * ρ / Jp P := by
  have k := gred hL hG hJ h
  exact ⟨by rw [← h.ravnovesje]; exact k.2.1, k.2.2, fun ρ hρ => (k.1 ρ hρ).2.2⟩

example := (izpeljava_ravnovesja (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg).2.2 5 (by norm_num)

/-- Integral po kolobarjih od d/2 do D/2.
trditev: UNI-ULFKKT-STROJGRAD/torzija#moment-cevi-izpeljava
besedilo: »Cev: $J = \int_{d/2}^{D/2} 2\pi\rho^3\,\mathrm{d}\rho = \frac{\pi}{2}\Big[\big(\tfrac{D}{2}\big)^4 - \big(\tfrac{d}{2}\big)^4\Big] = \frac{\pi (D^4 - d^4)}{32}$.« -/
theorem moment_cevi_izpeljava {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : Jp (kolobar d D) = ∫ ρ in d / 2..D / 2, 2 * π * ρ ^ 3 ∧
    ∫ ρ in d / 2..D / 2, 2 * π * ρ ^ 3 = π / 2 * ((D / 2) ^ 4 - (d / 2) ^ 4) ∧ π / 2 * ((D / 2) ^ 4 - (d / 2) ^ 4) = π * (D ^ 4 - d ^ 4) / 32 := by
  have e : ∫ ρ in d / 2..D / 2, 2 * π * ρ ^ 3 = π / 2 * ((D / 2) ^ 4 - (d / 2) ^ 4) := by rw [← kocka]; congr 1; funext ρ; ring
  exact ⟨by rw [e, jkol h]; ring, e, by ring⟩

example := moment_cevi_izpeljava (d := 18) (D := 24) (by norm_num)

/-- Cev z d = 0,8 D ima enako ploščino kot polna gred premera d₀ natanko pri D = d₀/0,6.
trditev: UNI-ULFKKT-STROJGRAD/torzija#enaka-masa
besedilo: »Enaka masa pomeni enako ploščino: $D^2(1 - 0{,}8^2) = d_0^2$, zato $D = d_0/0{,}6 \approx 1{,}667\,d_0$.« -/
theorem enaka_masa {D d₀ : ℝ} (hD : 0 < D) (h0 : 0 < d₀) : (volume.real (kolobar (0.8 * D) D) = volume.real (kolobar 0 d₀) ↔ D ^ 2 * (1 - 0.8 ^ 2) = d₀ ^ 2) ∧
    (D ^ 2 * (1 - 0.8 ^ 2) = d₀ ^ 2 ↔ D = d₀ / 0.6) ∧ |(1 : ℝ) / 0.6 - 1.667| < 0.0005 := by
  have := pi_pos
  refine ⟨?_, ?_, by norm_num [abs_lt]⟩
  · rw [ploscina ⟨by linarith, by linarith⟩, ploscina ⟨le_rfl, h0.le⟩]
    constructor
    · intro e; refine mul_left_cancel₀ this.ne' ?_; linear_combination 4 * e
    · intro e; linear_combination π / 4 * e
  · rw [eq_div_iff (by norm_num), show D ^ 2 * (1 - 0.8 ^ 2) = (D * 0.6) ^ 2 by norm_num; ring]
    exact pow_left_inj₀ (by linarith) h0.le two_ne_zero

example := enaka_masa (D := 5) (d₀ := 3) (by norm_num) (by norm_num)

/-- Navor, ki ga gred prenese pri dovoljeni napetosti s na površini, je sW; za cev z enako ploščino (D = d₀/0,6, k = 0,8) je razmerje navorov ≈ 2,73.
trditev: UNI-ULFKKT-STROJGRAD/torzija#razmerje-navorov
besedilo: »Prenesen navor pri $\tau_\mathrm{dop}$ je $T = \tau_\mathrm{dop} W_\mathrm{p}$, $W_\mathrm{p} = \frac{\pi D^3(1 - k^4)}{16}$ s $k = 0{,}8$, pri polni gredi $\frac{\pi d_0^3}{16}$. Razmerje: $\frac{D^3(1 - 0{,}8^4)}{d_0^3} = 4{,}630 \cdot 0{,}5904 \approx 2{,}73$.« -/
theorem razmerje_navorov {D d₀ s T T₀ L G φ φ' : ℝ} {γ τ γ' τ' : ℝ → ℝ} (hd : 0 < d₀) (hL : 0 < L) (hG : 0 < G) (hs : 0 < s) (hD : D = d₀ / 0.6)
    (h : Gred (kolobar (0.8 * D) D) T L G φ γ τ) (h' : Gred (kolobar 0 d₀) T₀ L G φ' γ' τ') (e : τ (D / 2) = s) (e' : τ' (d₀ / 2) = s) :
    T = s * (Jp (kolobar (0.8 * D) D) / (D / 2)) ∧ Jp (kolobar (0.8 * D) D) / (D / 2) = π * D ^ 3 * (1 - 0.8 ^ 4) / 16 ∧ T₀ = s * (π * d₀ ^ 3 / 16) ∧
      T / T₀ = D ^ 3 * (1 - 0.8 ^ 4) / d₀ ^ 3 ∧ |D ^ 3 / d₀ ^ 3 - 4.630| < 0.0005 ∧ (1 : ℝ) - 0.8 ^ 4 = 0.5904 ∧ |(4.630 : ℝ) * 0.5904 - 2.73| < 0.005 ∧ |T / T₀ - 2.73| < 0.005 := by
  have := pi_pos
  have D0 : 0 < D := by rw [hD]; positivity
  have w : Jp (kolobar (0.8 * D) D) / (D / 2) = π * D ^ 3 * (1 - 0.8 ^ 4) / 16 := by
    rw [jkol ⟨by linarith, by linarith⟩]; field_simp; norm_num
  have a := (cev ⟨D0, hL, hG⟩ (by norm_num) h).2
  have b := (polna ⟨hd, hL, hG⟩ h').2.1
  have j : (1 : ℝ) - 0.8 ^ 4 = 0.5904 := by norm_num
  rw [e, j, eq_div_iff (by positivity)] at a
  rw [e', eq_div_iff (by positivity)] at b
  have t : T = s * (π * D ^ 3 * 0.5904 / 16) := by linarith
  have t0 : T₀ = s * (π * d₀ ^ 3 / 16) := by linarith
  have r : T / T₀ = D ^ 3 * 0.5904 / d₀ ^ 3 := by rw [t, t0]; field_simp
  have c : D ^ 3 / d₀ ^ 3 = 125 / 27 := by rw [hD]; field_simp; norm_num
  have r' : T / T₀ = 125 / 27 * 0.5904 := by rw [r, ← c]; ring
  rw [w, j]
  exact ⟨t, rfl, t0, r, by rw [c]; norm_num [abs_lt], rfl, by norm_num [abs_lt], by rw [r']; norm_num [abs_lt]⟩

example := razmerje_navorov (D := 3 / 0.6) (d₀ := 3) (s := 1) (T := Jp (kolobar (0.8 * (3 / 0.6)) (3 / 0.6)) / (3 / 0.6 / 2)) (T₀ := Jp (kolobar 0 3) / (3 / 2)) (L := 1) (G := 1) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) rfl (zgk (by norm_num)) (zgk (by norm_num)) (by have := jpoz (d := 0.8 * (3 / 0.6)) (D := 3 / 0.6) (by norm_num); rw [div_mul_cancel₀ _ (by norm_num), div_self this.ne'])
  (by have := jpoz (d := 0) (D := 3) (by norm_num); field_simp)

/-- Razmerje odpornostnih momentov cevi k = 0,8 in polne gredi pri enaki ploščini.
trditev: UNI-ULFKKT-STROJGRAD/torzija#odgovor-votla-prenese
besedilo: »da, votla gred enake mase prenese okoli $2{,}7$-krat večji navor« -/
theorem odgovor_votla_prenese {D d₀ : ℝ} (hD : 0 < D) (h0 : 0 < d₀) (h : volume.real (kolobar (0.8 * D) D) = volume.real (kolobar 0 d₀)) :
    |Jp (kolobar (0.8 * D) D) / (D / 2) / (Jp (kolobar 0 d₀) / (d₀ / 2)) - 2.7| < 0.05 := by
  have := pi_pos
  have e := (enaka_masa hD h0).2.1.1 ((enaka_masa hD h0).1.1 h)
  have : Jp (kolobar (0.8 * D) D) / (D / 2) / (Jp (kolobar 0 d₀) / (d₀ / 2)) = 125 / 27 * 0.5904 := by
    rw [jkol ⟨by linarith, by linarith⟩, jkrog h0.le, e]; field_simp; norm_num
  rw [this]; norm_num [abs_lt]

example := odgovor_votla_prenese (D := 5) (d₀ := 3) (by norm_num) (by norm_num) (by rw [ploscina (by norm_num), ploscina (by norm_num)]; norm_num)

/-! ## Drugače -/

/-- Na polovici polmera r: lok rφ/2, nagib in napetost polovica največjih.
trditev: UNI-ULFKKT-STROJGRAD/torzija#tabela-polovica
besedilo: »| $r/2$ | $r\varphi/2$ | $\gamma_{\max}/2$ | $\tau_{\max}/2$ |« -/
theorem tabela_polovica {P : Set R2} {T L G φ r : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (hr : 0 ≤ r) (h : Gred P T L G φ γ τ) :
    ∫ θ in (0 : ℝ)..φ, ‖deriv (circleMap 0 (r / 2)) θ‖ = r * φ / 2 ∧ γ (r / 2) = γ r / 2 ∧ τ (r / 2) = τ r / 2 := by
  have k := (gred hL hG hJ h).1
  exact ⟨by rw [(lok_in_nagib (r / 2) φ (by linarith)).1]; ring, by rw [(k _ (by linarith)).1, (k r hr).1]; ring, by rw [(k _ (by linarith)).2.1, (k r hr).2.1]; ring⟩

example := tabela_polovica (r := 10) (by norm_num) (by norm_num) (jpoz (by norm_num)) (by norm_num) rover_zg

/-- Na površini (ρ = r): lok rφ, nagib in napetost sta največja med 0 ≤ ρ ≤ r (φ ≥ 0).
trditev: UNI-ULFKKT-STROJGRAD/torzija#tabela-povrsina
besedilo: »| $r$ (površina) | $r\varphi$ | $\gamma_{\max}$ | $\tau_{\max}$ |« -/
theorem tabela_povrsina {P : Set R2} {T L G φ r : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (hr : 0 ≤ r) (hφ : 0 ≤ φ) (h : Gred P T L G φ γ τ) :
    ∫ θ in (0 : ℝ)..φ, ‖deriv (circleMap 0 r) θ‖ = r * φ ∧ IsGreatest (γ '' Icc 0 r) (γ r) ∧ IsGreatest (τ '' Icc 0 r) (τ r) := by
  have k := (gred hL hG hJ h).1
  have m : ∀ ρ ∈ Icc 0 r, ρ * φ / L ≤ r * φ / L := fun ρ hρ => div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hρ.2 hφ) hL.le
  refine ⟨(lok_in_nagib r φ hr).1, ⟨⟨r, ⟨hr, le_rfl⟩, rfl⟩, ?_⟩, ⟨r, ⟨hr, le_rfl⟩, rfl⟩, ?_⟩
  · rintro _ ⟨ρ, hρ, rfl⟩; rw [(k ρ hρ.1).1, (k r hr).1]; exact m ρ hρ
  · rintro _ ⟨ρ, hρ, rfl⟩; rw [(k ρ hρ.1).2.1, (k r hr).2.1]; exact mul_le_mul_of_nonneg_left (m ρ hρ) hG.le

example := tabela_povrsina (r := 10) (by norm_num) (by norm_num) (jpoz (by norm_num)) (by norm_num) (by have := jpoz (d := 0) (D := 20) (by norm_num); positivity) rover_zg

/-- Ista gred pri istem navoru in dvojni dolžini.
trditev: UNI-ULFKKT-STROJGRAD/torzija#dvakrat-daljsa-gred
besedilo: »Pri dvakrat daljši gredi se ob istem navoru konec zasuče dvakrat bolj, nagib $\gamma$ pa ostane enak.« -/
theorem dvakrat_daljsa_gred {P : Set R2} {T L G φ φ' : ℝ} {γ τ γ' τ' : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) (h' : Gred P T (2 * L) G φ' γ' τ') :
    φ' = 2 * φ ∧ ∀ ρ, 0 ≤ ρ → γ' ρ = γ ρ := by
  obtain ⟨a, -, b⟩ := gred hL hG hJ h
  obtain ⟨a', -, b'⟩ := gred (by linarith) hG hJ h'
  have e : φ' = 2 * φ := by rw [b, b']; ring
  exact ⟨e, fun ρ hρ => by rw [(a ρ hρ).1, (a' ρ hρ).1, e]; field_simp⟩

example := (dvakrat_daljsa_gred (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg (zgk (by norm_num))).2 5 (by norm_num)

/-- Moč 5500 W pri 150 vrtljajih na minuto (n = 150/60 na sekundo), P = Tω, ω = 2πn; navor v N m.
trditev: UNI-ULFKKT-STROJGRAD/torzija#mesalo
besedilo: »Motor mešala v reaktorju z močjo $5{,}5\,\mathrm{kW}$ pri $150\,\mathrm{min^{-1}}$ obremenjuje gred s $T = P/(2\pi n) \approx 350\,\mathrm{N\,m}$« -/
theorem mesalo {T ω : ℝ} (hω : ω = 2 * π * (150 / 60)) (h : 5500 = T * ω) : T = 5500 / (2 * π * (150 / 60)) ∧ |T - 350| < 0.5 := by
  have := pi_pos
  have e := (navor_iz_moci (by norm_num) hω).1 h
  exact ⟨e, dpi (k := 1100) (by rw [e]; field_simp; norm_num) (by norm_num)⟩

example := mesalo (T := 1100 / π) rfl (by have := pi_pos; field_simp; norm_num)

/-- Čista torzija žice premera d z navorom sile F na ročici D_v/2 (brez strižnega dela in popravnega faktorja) da natanko ta obrazec.
trditev: UNI-ULFKKT-STROJGRAD/torzija#vijacna-vzmet
besedilo: »$\tau \approx \frac{8FD_\mathrm{v}}{\pi d^3}$« -/
theorem vijacna_vzmet {d Dv F L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) (F * (Dv / 2)) L G φ γ τ) : τ (d / 2) = 8 * F * Dv / (π * d ^ 3) := by
  rw [(polna b h).2.1]; ring

example := vijacna_vzmet (d := 5) (Dv := 40) (F := 100) (L := 1000) (G := 80000) (by norm_num) (zgk (by norm_num))

/-- Nagib in napetost za vsak ρ v prerezu.
trditev: UNI-ULFKKT-STROJGRAD/torzija#natancno-razporeditev
besedilo: »Tedaj je $\gamma(\rho) = \rho\,\varphi/L$ in $\tau(\rho) = G\rho\,\varphi/L$. Ravnovesje med zunanjim navorom in notranjimi napetostmi:« -/
theorem natancno_razporeditev {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    ∀ q ∈ P, γ ‖q‖ = ‖q‖ * φ / L ∧ τ ‖q‖ = G * ‖q‖ * φ / L := fun q _ => izpeljava_nagiba hL hG hJ h _ (norm_nonneg q)

example := natancno_razporeditev (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg 0 (by constructor <;> norm_num)

/-- Vsi trije koraki ravnovesja navorov.
trditev: UNI-ULFKKT-STROJGRAD/torzija#natancno-ravnovesje
besedilo: »$$T = \int_A \tau\,\rho\,\mathrm{d}A = \frac{G\varphi}{L}\int_A \rho^2\,\mathrm{d}A = \frac{G\varphi}{L}\,J$$« -/
theorem natancno_ravnovesje {P : Set R2} {T L G φ : ℝ} {γ τ : ℝ → ℝ} (hL : 0 < L) (hG : 0 < G) (hJ : 0 < Jp P) (h : Gred P T L G φ γ τ) :
    T = ∫ q in P, τ ‖q‖ * ‖q‖ ∧ ∫ q in P, τ ‖q‖ * ‖q‖ = G * φ / L * ∫ q in P, ‖q‖ ^ 2 ∧ G * φ / L * ∫ q in P, ‖q‖ ^ 2 = G * φ / L * Jp P :=
  ⟨h.ravnovesje, by rw [← h.ravnovesje]; exact (gred hL hG hJ h).2.1, rfl⟩

example := natancno_ravnovesje (by norm_num) (by norm_num) (jpoz (by norm_num)) rover_zg

/-- Zasuk in napetost iz ravnovesja, J kroga premera d = 2r z integralom po kolobarjih ter J = I_y + I_z = 2I.
trditev: UNI-ULFKKT-STROJGRAD/torzija#natancno-povzetek
besedilo: »Od tod $\varphi = TL/(GJ)$, z vstavitvijo v $\tau$ pa $\tau = T\rho/J$. Za krog z $\mathrm{d}A = 2\pi\rho\,\mathrm{d}\rho$ je $J = \int_0^{r} 2\pi\rho^3\,\mathrm{d}\rho = \pi r^4/2 = \pi d^4/32$. Ker je $\rho^2 = y^2 + z^2$, velja $J = I_y + I_z = 2I$.« -/
theorem natancno_povzetek {d r T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hr : r = d / 2) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    φ = T * L / (G * Jp (kolobar 0 d)) ∧ (∀ ρ, 0 ≤ ρ → τ ρ = T * ρ / Jp (kolobar 0 d)) ∧ Jp (kolobar 0 d) = ∫ ρ in (0 : ℝ)..r, 2 * π * ρ ^ 3 ∧ ∫ ρ in (0 : ℝ)..r, 2 * π * ρ ^ 3 = π * r ^ 4 / 2 ∧
      π * r ^ 4 / 2 = π * d ^ 4 / 32 ∧ (∀ q : R2, ‖q‖ ^ 2 = q 0 ^ 2 + q 1 ^ 2) ∧ Jp (kolobar 0 d) = Iy (kolobar 0 d) + Iz (kolobar 0 d) ∧ Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) := by
  have k := gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h
  have i := izpeljava_momenta b.1.le hr le_rfl
  have j := j_je_dva_i b.1.le
  exact ⟨k.2.2, fun ρ hρ => (k.1 ρ hρ).2.2, i.1, i.2.1, i.2.2.1, j.2.1, j.2.2.1, j.2.2.2⟩

example := natancno_povzetek (by norm_num) rfl rover_zg

/-- Gred iz n zaporednih delov z različnimi navori, dolžinami, moduli in prerezi: zasuk konca proti začetku je vsota zasukov delov (θ_i je zasuk prereza za i-tim delom).
trditev: UNI-ULFKKT-STROJGRAD/torzija#zasuk-po-delih
besedilo: »Zasuk po delih gredi s spremenljivim navorom ali premerom seštejemo: $\varphi = \sum_i T_i L_i/(G_i J_i)$.« -/
theorem zasuk_po_delih {n : ℕ} (P : ℕ → Set R2) (T L G φ θ : ℕ → ℝ) (γ τ : ℕ → ℝ → ℝ) (hL : ∀ i, 0 < L i) (hG : ∀ i, 0 < G i) (hJ : ∀ i, 0 < Jp (P i))
    (h : ∀ i, Gred (P i) (T i) (L i) (G i) (φ i) (γ i) (τ i)) (hθ : ∀ i, θ (i + 1) - θ i = φ i) : θ n - θ 0 = ∑ i ∈ Finset.range n, T i * L i / (G i * Jp (P i)) := by
  rw [← Finset.sum_range_sub]
  exact Finset.sum_congr rfl fun i _ => by rw [hθ, (gred (hL i) (hG i) (hJ i) (h i)).2.2]

example := zasuk_po_delih (n := 3) (fun _ => kolobar 0 20) (fun _ => 150000) (fun _ => 300) (fun _ => 80000) _ (fun i => i * (150000 * 300 / (80000 * Jp (kolobar 0 20)))) _ _ (fun _ => by norm_num)
  (fun _ => by norm_num) (fun _ => jpoz (by norm_num)) (fun _ => rover_zg) (fun i => by push_cast; ring)

/-! ## Preveri se -/

/-- V cevi pri T > 0 napetost strogo narašča z razdaljo od osi.
trditev: UNI-ULFKKT-STROJGRAD/torzija#cev-ni-enakomerna
besedilo: »Tudi v cevi napetost raste z $\rho$« -/
theorem cev_ni_enakomerna {d D T L G φ : ℝ} {γ τ : ℝ → ℝ} (hd : 0 ≤ d ∧ d < D) (hL : 0 < L) (hG : 0 < G) (hT : 0 < T) (h : Gred (kolobar d D) T L G φ γ τ) : StrictMonoOn τ (Icc (d / 2) (D / 2)) := by
  have j := jpoz hd
  have k := (gred hL hG j h).1
  intro x hx y hy hxy
  have x0 : 0 ≤ x := by linarith [hx.1, hd.1]
  rw [(k x x0).2.2, (k y (by linarith)).2.2]
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hxy hT) j

example := cev_ni_enakomerna (by norm_num) (by norm_num) (by norm_num) (by norm_num) cev24_zg

/-- Cev (0 < k < 1) z istim zunanjim premerom D kot polna gred ima manjši J in pri istem navoru večjo napetost; navor pri isti največji napetosti s je (1 − k⁴)-kratnik navora polne gredi, pri k = 0,75 za okoli 32 % manjši. Razmerje odpornostnega momenta in ploščine (mase) je večje: faktor 1 + k².
trditev: UNI-ULFKKT-STROJGRAD/torzija#enak-zunanji-premer
besedilo: »Pri enakem zunanjem premeru ima cev manjši $J$ in je šibkejša (pri $d/D = 0{,}75$ za okoli $32\,\%$). Prednost je v razmerju trdnosti in mase.« -/
theorem enak_zunanji_premer {D k T : ℝ} (hD : 0 < D) (hk : 0 < k ∧ k < 1) (hT : 0 < T) : Jp (kolobar (k * D) D) < Jp (kolobar 0 D) ∧ T * (D / 2) / Jp (kolobar 0 D) < T * (D / 2) / Jp (kolobar (k * D) D) ∧
    Jp (kolobar (k * D) D) / (D / 2) / volume.real (kolobar (k * D) D) = (1 + k ^ 2) * (Jp (kolobar 0 D) / (D / 2) / volume.real (kolobar 0 D)) ∧
    (∀ s T₀ T₁ : ℝ, T₀ * (D / 2) / Jp (kolobar 0 D) = s → T₁ * (D / 2) / Jp (kolobar (k * D) D) = s → T₁ = (1 - k ^ 4) * T₀) ∧ |(1 - (1 - 0.75 ^ 4)) * 100 - (32 : ℝ)| < 0.5 := by
  have := pi_pos; have k0 := hk.1
  have q : 0 ≤ k * D ∧ k * D < D := ⟨by positivity, by nlinarith [hk.2]⟩
  have j := jpoz q
  have a : Jp (kolobar (k * D) D) < Jp (kolobar 0 D) := by
    rw [jkol ⟨q.1, q.2.le⟩, jkrog hD.le]; have : 0 < π * (k * D) ^ 4 := by positivity
    linarith
  refine ⟨a, div_lt_div_of_pos_left (by positivity) j a, ?_, fun s T₀ T₁ h0 h1 => ?_, by norm_num [abs_lt]⟩
  swap
  · have j0 := jpoz ⟨le_rfl, hD⟩
    have i : Jp (kolobar (k * D) D) = (1 - k ^ 4) * Jp (kolobar 0 D) := by rw [jkol ⟨q.1, q.2.le⟩, jkrog hD.le]; ring
    rw [← h0, div_eq_div_iff j.ne' j0.ne', i] at h1
    exact mul_right_cancel₀ (mul_pos (half_pos hD) j0).ne' (by linear_combination h1)
  have r : 0 < 1 - k ^ 2 := by nlinarith [hk.2]
  rw [jkol ⟨q.1, q.2.le⟩, jkrog hD.le, ploscina ⟨q.1, q.2.le⟩, ploscina ⟨le_rfl, hD.le⟩, show D ^ 4 - (k * D) ^ 4 = D ^ 4 * ((1 - k ^ 2) * (1 + k ^ 2)) by ring,
    show D ^ 2 - (k * D) ^ 2 = D ^ 2 * (1 - k ^ 2) by ring, show D ^ 2 - 0 ^ 2 = D ^ 2 by ring]
  field_simp

example := enak_zunanji_premer (D := 24) (k := 0.75) (T := 150000) (by norm_num) (by norm_num) (by norm_num)

/-- Notranja polovica premera (sredica) prispeva le 1/16 k J, ima pa 1/4 ploščine in s tem mase.
trditev: UNI-ULFKKT-STROJGRAD/torzija#sredica-malo-nosi
besedilo: »Prispevek k $J$ je sorazmeren z $\rho^2$, zato sredica skoraj nič ne nosi, pa veliko tehta.« -/
theorem sredica_malo_nosi {d : ℝ} (hd : 0 < d) : Jp (kolobar 0 (d / 2)) = Jp (kolobar 0 d) / 16 ∧ volume.real (kolobar 0 (d / 2)) = volume.real (kolobar 0 d) / 4 := by
  rw [jkrog (by linarith), jkrog hd.le, ploscina ⟨le_rfl, by linarith⟩, ploscina ⟨le_rfl, hd.le⟩]
  constructor <;> ring

example := sredica_malo_nosi (d := 20) (by norm_num)

/-- Pri T > 0: na osi 0, na površini največ; pri 60 MPa na površini je na polovici polmera 30 MPa.
trditev: UNI-ULFKKT-STROJGRAD/torzija#na-osi-nic
besedilo: »$\tau = T\rho/J$ je sorazmerna z razdaljo od osi: na osi $0$, na površini največ.« -/
theorem na_osi_nic {d T L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (hT : 0 < T) (h : Gred (kolobar 0 d) T L G φ γ τ) :
    (∀ ρ, 0 ≤ ρ → τ ρ = T / Jp (kolobar 0 d) * ρ) ∧ τ 0 = 0 ∧ IsGreatest (τ '' Icc 0 (d / 2)) (τ (d / 2)) ∧ (τ (d / 2) = 60 → τ (d / 2 / 2) = 30) := by
  have k := (gred b.2.1 b.2.2 (jpoz ⟨le_rfl, b.1⟩) h).1
  have l := linearna_razporeditev b hT h
  have := b.1
  refine ⟨fun ρ hρ => by rw [(k ρ hρ).2.2]; ring, l.1, l.2.2, fun e => ?_⟩
  have := l.2.1 (1 / 2) (d / 2) (by norm_num) (by linarith)
  rw [show d / 2 / 2 = 1 / 2 * (d / 2) by ring, this, e]; norm_num

example := (na_osi_nic (T := 60 * Jp (kolobar 0 20) / 10) (by norm_num) (by have := jpoz (d := 0) (D := 20) (by norm_num); positivity) (zgk (d := 0) (D := 20) (L := 1) (G := 1) (by norm_num))).2.2.2
  (by have := jpoz (d := 0) (D := 20) (by norm_num); field_simp; norm_num)

/-- pomozno -/
theorem zasuk_razmerje {d T L G φ φ' a c : ℝ} {γ τ γ' τ' : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (ha : 0 < a) (hc : 0 < c) (h : Gred (kolobar 0 d) T L G φ γ τ)
    (h' : Gred (kolobar 0 (c * d)) T (a * L) G φ' γ' τ') : φ' = a / c ^ 4 * φ := by
  have := pi_pos; have := b.1; have := b.2.1; have := b.2.2
  rw [(polna b h).2.2, (polna ⟨by positivity, by positivity, by positivity⟩ h').2.2]; field_simp

/-- Za a-kratno dolžino in c-kratni premer je zasuk a/c⁴-kraten; pri podvojitvi obeh se ne ohrani (kot bi se pri L/d).
trditev: UNI-ULFKKT-STROJGRAD/torzija#sorazmerje-zasuka
besedilo: »Dolžina in premer ne vplivata enako močno: $\varphi \propto L/d^4$, ne $L/d$« -/
theorem sorazmerje_zasuka {d T L G φ φ' a c : ℝ} {γ τ γ' τ' : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (ha : 0 < a) (hc : 0 < c) (h : Gred (kolobar 0 d) T L G φ γ τ)
    (h' : Gred (kolobar 0 (c * d)) T (a * L) G φ' γ' τ') : φ' = a / c ^ 4 * φ ∧ (2 / 2 ^ 4 : ℝ) ≠ 2 / 2 := ⟨zasuk_razmerje b ha hc h h', by norm_num⟩

example := sorazmerje_zasuka (a := 2) (c := 2) (by norm_num) (by norm_num) (by norm_num) rover_zg (zgk (by norm_num))

/-- Šestnajstina velja pri sami podvojitvi premera; dvojna dolžina zasuk podvoji.
trditev: UNI-ULFKKT-STROJGRAD/torzija#le-vpliv-premera
besedilo: »To je le vpliv premera. Dvakrat daljša gred se pri istem navoru zasuče dvakrat bolj.« -/
theorem le_vpliv_premera {d T L G φ φ₁ φ₂ : ℝ} {γ τ γ₁ τ₁ γ₂ τ₂ : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) (h1 : Gred (kolobar 0 (2 * d)) T (1 * L) G φ₁ γ₁ τ₁)
    (h2 : Gred (kolobar 0 (1 * d)) T (2 * L) G φ₂ γ₂ τ₂) : φ₁ = φ / 16 ∧ φ₂ = 2 * φ := by
  rw [zasuk_razmerje b one_pos two_pos h h1, zasuk_razmerje b two_pos one_pos h h2]; constructor <;> ring

example := le_vpliv_premera (by norm_num) rover_zg (zgk (by norm_num)) (zgk (by norm_num))

/-- Napačna pot: L/d² (nateg, kjer je A ∝ d²) bi dala polovico; J ∝ d⁴ da osmino.
trditev: UNI-ULFKKT-STROJGRAD/torzija#kot-pri-nategu
besedilo: »To bi dobil s $\varphi \propto L/d^2$, kot pri $\Delta L = FL/(EA)$. Pri torziji šteje $J \propto d^4$.« -/
theorem kot_pri_nategu {d F L E : ℝ} (hd : 0 < d) (hE : 0 < E) : F * (2 * L) / (E * volume.real (kolobar 0 (2 * d))) = F * L / (E * volume.real (kolobar 0 d)) / 2 ∧
    Jp (kolobar 0 (2 * d)) = 2 ^ 4 * Jp (kolobar 0 d) ∧ (2 / 2 ^ 2 : ℝ) = 1 / 2 ∧ (1 / 2 : ℝ) ≠ 2 / 2 ^ 4 := by
  have := pi_pos
  rw [ploscina ⟨le_rfl, by linarith⟩, ploscina ⟨le_rfl, hd.le⟩, jkrog (by linarith), jkrog hd.le]
  refine ⟨?_, by ring, by norm_num, by norm_num⟩
  rw [show (2 * d) ^ 2 - 0 ^ 2 = 4 * d ^ 2 by ring, show d ^ 2 - 0 ^ 2 = d ^ 2 by ring]; field_simp; norm_num; ring

example := kot_pri_nategu (d := 20) (F := 100) (L := 300) (E := 200000) (by norm_num) (by norm_num)

/-- Podvojena dolžina in premer pri istem navoru: zasuk je osmina prejšnjega.
trditev: UNI-ULFKKT-STROJGRAD/torzija#osemkrat-manjsi
besedilo: »$\varphi = TL/(GJ) \propto L/d^4$: $2/2^4 = 1/8$.« -/
theorem osemkrat_manjsi {d T L G φ φ' : ℝ} {γ τ γ' τ' : ℝ → ℝ} (b : 0 < d ∧ 0 < L ∧ 0 < G) (h : Gred (kolobar 0 d) T L G φ γ τ) (h' : Gred (kolobar 0 (2 * d)) T (2 * L) G φ' γ' τ') :
    φ' = 2 / 2 ^ 4 * φ ∧ (2 / 2 ^ 4 : ℝ) = 1 / 8 := ⟨zasuk_razmerje b two_pos two_pos h h', by norm_num⟩

example := osemkrat_manjsi (by norm_num) rover_zg (zgk (by norm_num))

/-- Gred z J = 2,0 · 10⁻⁸ m⁴, G = 80 · 10⁹ Pa, L = 0,4 m, zasukana za 1,72° (osnovne enote SI).
pomozno -/
theorem navor_1600 {P : Set R2} {T φ : ℝ} {γ τ : ℝ → ℝ} (hJ : Jp P = 2.0 / 10 ^ 8) (hφ : φ = 1.72 * π / 180) (h : Gred P T 0.4 (80 * 10 ^ 9) φ γ τ) : T = 4000 * φ ∧ |T - 120.08| < 0.005 := by
  have e := (gred (by norm_num) (by norm_num) (by rw [hJ]; norm_num) h).2.1
  have e : T = 4000 * φ := by rw [e, hJ]; norm_num; ring
  exact ⟨e, kpi (k := 4000 * 1.72 / 180) (by rw [e, hφ]; norm_num; ring) (by norm_num)⟩
/-- pomozno -/
theorem navor_prerez : ∃ d : ℝ, 0 < d ∧ Jp (kolobar 0 d) = 2.0 / 10 ^ 8 := by
  have := pi_pos
  obtain ⟨m, m0, hm, -⟩ := najm 4 four_ne_zero (q := 32 * (2.0 / 10 ^ 8) / π) (by positivity)
  exact ⟨m, m0, by rw [jkrog m0.le, hm]; field_simp⟩
/-- pomozno -/
theorem navor_zg : Gred (kolobar 0 navor_prerez.choose) (4000 * (1.72 * π / 180)) 0.4 (80 * 10 ^ 9) (1.72 * π / 180) (fun ρ => ρ * (1.72 * π / 180) / 0.4)
    (fun ρ => 80 * 10 ^ 9 * (ρ * (1.72 * π / 180) / 0.4)) := by
  refine ⟨fun ρ _ => by ring, fun _ _ => rfl, ?_⟩
  have e : (fun q : R2 => 80 * 10 ^ 9 * (‖q‖ * (1.72 * π / 180) / 0.4) * ‖q‖) = fun q => 80 * 10 ^ 9 * (1.72 * π / 180) / 0.4 * ‖q‖ ^ 2 := by funext q; ring
  rw [e, integral_const_mul]
  change _ = _ * Jp (kolobar 0 navor_prerez.choose)
  rw [navor_prerez.choose_spec.2]; norm_num; ring

/-- Napačna pot: 1,72 brez pretvorbe da 6880 N m; pravi navor je za faktor 180/π manjši.
trditev: UNI-ULFKKT-STROJGRAD/torzija#stopinje-namesto-radianov
besedilo: »Tu je kot vstavljen v stopinjah. Formula zahteva radiane: $1{,}72^\circ \approx 0{,}030\,\mathrm{rad}$.« -/
theorem stopinje_namesto_radianov {P : Set R2} {T φ : ℝ} {γ τ : ℝ → ℝ} (hJ : Jp P = 2.0 / 10 ^ 8) (hφ : φ = 1.72 * π / 180) (h : Gred P T 0.4 (80 * 10 ^ 9) φ γ τ) :
    80 * 10 ^ 9 * Jp P * 1.72 / 0.4 = 6880 ∧ |1.72 * π / 180 - 0.030| < 0.0005 ∧ T ≠ 6880 := by
  refine ⟨by rw [hJ]; norm_num, kpi (k := 1.72 / 180) (by ring) (by norm_num), fun e => ?_⟩
  have := (navor_1600 hJ hφ h).2
  rw [e] at this; norm_num [abs_lt] at this

example := stopinje_namesto_radianov navor_prerez.choose_spec.2 rfl navor_zg

/-- Napačna pot: množenje z L namesto deljenja da okoli 19 N m; pravilno je T = GJφ/L, pri istem navoru je zasuk sorazmeren z L.
trditev: UNI-ULFKKT-STROJGRAD/torzija#pomnozena-dolzina
besedilo: »Tu je dolžina pomnožena, ne deljena. Daljša gred se pri istem navoru zasuče bolj, zato $T = GJ\varphi/L$.« -/
theorem pomnozena_dolzina {P : Set R2} {T φ : ℝ} {γ τ : ℝ → ℝ} (hJ : Jp P = 2.0 / 10 ^ 8) (hφ : φ = 1.72 * π / 180) (h : Gred P T 0.4 (80 * 10 ^ 9) φ γ τ) :
    |80 * 10 ^ 9 * Jp P * φ * 0.4 - 19| < 0.5 ∧ T = 80 * 10 ^ 9 * Jp P * φ / 0.4 ∧ ∀ L L' : ℝ, 0 < L → L < L' → 0 < T → T * L / (80 * 10 ^ 9 * Jp P) < T * L' / (80 * 10 ^ 9 * Jp P) := by
  refine ⟨kpi (k := 640 * 1.72 / 180) (by rw [hJ, hφ]; norm_num; ring) (by norm_num), ?_, fun L L' _ hLL hT => ?_⟩
  · rw [(gred (by norm_num) (by norm_num) (by rw [hJ]; norm_num) h).2.1]; ring
  · exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hLL hT) (by rw [hJ]; norm_num)

example := (pomnozena_dolzina navor_prerez.choose_spec.2 rfl navor_zg).2.2 1 2 (by norm_num) (by norm_num) (by have := pi_pos; positivity)

/-- Kot v radianih in navor (natančno in z zaokroženim kotom).
trditev: UNI-ULFKKT-STROJGRAD/torzija#navor-iz-zasuka
besedilo: »$\varphi = 1{,}72^\circ \cdot \pi/180^\circ \approx 0{,}030\,\mathrm{rad}$, $T = \dfrac{GJ\varphi}{L} = \dfrac{80 \cdot 10^9 \cdot 2{,}0 \cdot 10^{-8} \cdot 0{,}030}{0{,}4}\,\mathrm{N\,m} \approx 120\,\mathrm{N\,m}$.« -/
theorem navor_iz_zasuka {P : Set R2} {T φ : ℝ} {γ τ : ℝ → ℝ} (hJ : Jp P = 2.0 / 10 ^ 8) (hφ : φ = 1.72 * π / 180) (h : Gred P T 0.4 (80 * 10 ^ 9) φ γ τ) :
    |φ - 0.030| < 0.0005 ∧ T = 80 * 10 ^ 9 * Jp P * φ / 0.4 ∧ 80 * 10 ^ 9 * (2.0 / 10 ^ 8) * 0.030 / 0.4 = (120 : ℝ) ∧ |T - 120| < 0.5 := by
  have k := abs_lt.1 (navor_1600 hJ hφ h).2
  exact ⟨by rw [hφ]; exact (stopinje_namesto_radianov hJ hφ h).2.1, (pomnozena_dolzina hJ hφ h).2.1, by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := navor_iz_zasuka navor_prerez.choose_spec.2 rfl navor_zg

/-- pomozno -/
theorem vijak {L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 10) 20000 L G φ γ τ) : τ 5 = 320 / π := by
  have := pi_pos
  rw [(polna ⟨by norm_num, b⟩ h).1 5 (by norm_num)]; field_simp; norm_num

/-- Napačna pot: polmer 5 mm v obrazcu 16T/(πd³) da okoli 815 MPa, osemkrat preveč.
trditev: UNI-ULFKKT-STROJGRAD/torzija#polmer-pet
besedilo: »To dobiš, če v $16T/(\pi d^3)$ vstaviš polmer $5\,\mathrm{mm}$ namesto premera.« -/
theorem polmer_pet {L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 10) 20000 L G φ γ τ) : |16 * 20000 / (π * 5 ^ 3) - 815| < 0.5 ∧ 16 * 20000 / (π * 5 ^ 3) = 8 * τ 5 := by
  have := pi_pos
  exact ⟨dpi (k := 2560) (by field_simp; norm_num) (by norm_num), by rw [vijak b h]; field_simp; norm_num⟩

example := polmer_pet (L := 100) (G := 80000) (by norm_num) (zgk (by norm_num))

/-- Napačna pot: I namesto J da okoli 204 MPa, dvakrat preveč.
trditev: UNI-ULFKKT-STROJGRAD/torzija#i-namesto-j
besedilo: »Tu je uporabljen $I = \pi d^4/64$ iz upogiba namesto polarnega $J = \pi d^4/32$.« -/
theorem i_namesto_j {L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 10) 20000 L G φ γ τ) :
    Iz (kolobar 0 10) = π * 10 ^ 4 / 64 ∧ Jp (kolobar 0 10) = π * 10 ^ 4 / 32 ∧ |20000 * 5 / Iz (kolobar 0 10) - 204| < 0.5 ∧ 20000 * 5 / Iz (kolobar 0 10) = 2 * τ 5 := by
  have := pi_pos
  have e := ikrog (d := 10) (by norm_num)
  exact ⟨e, jkrog (by norm_num), dpi (k := 640) (by rw [e]; field_simp; norm_num) (by norm_num), by rw [vijak b h, e]; field_simp; norm_num⟩

example := i_namesto_j (L := 100) (G := 80000) (by norm_num) (zgk (by norm_num))

/-- Napačna pot: T/A v N m in m² (20 N m, premer 0,01 m) je okoli 0,25 · 10⁶, »0,25 MPa«, kar ni napetost na površini.
trditev: UNI-ULFKKT-STROJGRAD/torzija#navor-na-ploscino
besedilo: »To je $T/A$, kot pri nategu. Navor ni sila in napetost ni enakomerna.« -/
theorem navor_na_ploscino {L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 10) 20000 L G φ γ τ) :
    |20 / volume.real (kolobar 0 0.01) / 10 ^ 6 - 0.25| < 0.005 ∧ 20 / volume.real (kolobar 0 0.01) / 10 ^ 6 < τ 5 := by
  have := pi_pos
  have e : 20 / volume.real (kolobar 0 0.01) / 10 ^ 6 = 0.8 / π := by rw [ploscina (by norm_num)]; field_simp; norm_num
  exact ⟨dpi e (by norm_num), by rw [e, vijak b h]; exact div_lt_div_of_pos_right (by norm_num) this⟩

example := navor_na_ploscino (L := 100) (G := 80000) (by norm_num) (zgk (by norm_num))

/-- Navor 20 N m na steblu premera 10 mm.
trditev: UNI-ULFKKT-STROJGRAD/torzija#privijanje
besedilo: »$\tau_{\max} = \dfrac{16 \cdot 20\,000\,\mathrm{N\,mm}}{\pi \cdot (10\,\mathrm{mm})^3} \approx 102\,\mathrm{MPa}$« -/
theorem privijanje {L G φ : ℝ} {γ τ : ℝ → ℝ} (b : 0 < L ∧ 0 < G) (h : Gred (kolobar 0 10) 20000 L G φ γ τ) : τ 5 = 16 * 20000 / (π * 10 ^ 3) ∧ |τ 5 - 102| < 0.5 := by
  have := pi_pos
  rw [vijak b h]; exact ⟨by field_simp; norm_num, dpi rfl (by norm_num)⟩

example := privijanje (L := 100) (G := 80000) (by norm_num) (zgk (by norm_num))

end Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.Torzija
