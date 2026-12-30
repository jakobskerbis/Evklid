/-
vir: content/lessons/UNI-UMFS-MAT1/strjevanje-kovin.md
sha256: be2167a231d1c573c99596ecfc8d08ec415e582bf61f3734bc5cae4984ef9e25
Model: vse količine so v osnovnih enotah SI (J, m, K), pri Hall-Petchu in metodi presečišč v mm in MPa. Kal je krogla z radijem r: njena prostornina je Lebesguova mera krogle, ploščina
meje je integral po rotacijski ploskvi (`kapica`); ΔG(r) je −V·ΔG_v + A·γ. Gonilna sila je ΔG_v = ΔH_f − T·ΔS_f s stalnima ΔH_f in ΔS_f (predpostavka lekcije), ki je pri tališču nič. Kapica na podlagi ima
močitveni kot θ, ki ustreza Youngovi enačbi (predpostavka). Hall-Petcheva zveza je predpostavka modela. N presečišč štejemo kot N odsekov
(dogovor metode; N presečišč črto sicer razdeli na N + 1 kosov, krajna sta delna). »Skupek raste« pomeni, da se ΔG z večanjem r zmanjšuje. »≈« so meje na pol enote zadnjega
zapisanega mesta, za natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: snovni podatki (γ, T_m, ΔH_f, σ₀, k) in privzetek d ≈ l̄ iz nalog, zakaj se kal po naključju prebije čez vrh, sorazmernost hitrosti nukleacije z Boltzmannovim faktorjem, število atomov v kali (780),
izpeljava Youngove enačbe iz ravnovesja napetosti, rast, dendriti, izcejanje, cone ingota, vpliv ohlajanja in cepiv na velikost zrn, izpeljava Hall-Petcheve zveze iz dislokacij, risba, analogija, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFS_MAT1.StrjevanjeKovin

open Real MeasureTheory Set Filter Topology

/-! ## Orodje -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- pomozno -/
theorem kor {x a e : ℝ} (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- Ploščina krogelne kapice z višino h na krogli s premerom D: rotacijska ploskev, ki jo opiše lok s polmerom √(z(D − z)) na globini z, 0 < z < h. -/
noncomputable def kapica (D h : ℝ) : ℝ := ∫ z in (0 : ℝ)..h, 2 * π * √(z * (D - z)) * √(1 + deriv (fun y => √(y * (D - y))) z ^ 2)

/-- pomozno -/
theorem kapica_eq {D h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ D) : kapica D h = π * D * h := by
  have e : ∀ z ∈ Set.Ioo 0 h, 2 * π * √(z * (D - z)) * √(1 + deriv (fun y => √(y * (D - y))) z ^ 2) = π * D := by
    rintro z ⟨a, b⟩
    have p : 0 < z * (D - z) := mul_pos a (by linarith)
    have d : HasDerivAt (fun y => √(y * (D - y))) ((1 * (D - z) + z * (-1)) / (2 * √(z * (D - z)))) z :=
      HasDerivAt.sqrt ((hasDerivAt_id' z).mul ((hasDerivAt_id' z).const_sub D)) p.ne'
    have q := Real.sqrt_pos.2 p
    rw [d.deriv, mul_assoc, ← Real.sqrt_mul p.le]
    have : z * (D - z) * (1 + ((1 * (D - z) + z * (-1)) / (2 * √(z * (D - z)))) ^ 2) = (D / 2) ^ 2 := by
      rw [div_pow, mul_pow, Real.sq_sqrt p.le]
      have p1 : z ≠ 0 := a.ne'
      have p2 : D - z ≠ 0 := by linarith
      field_simp
      ring
    rw [this, Real.sqrt_sq (by linarith)]
    ring
  rw [kapica, intervalIntegral.integral_of_le h0, MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.setIntegral_congr_fun measurableSet_Ioo e]
  simp [MeasureTheory.setIntegral_const, h0]
  ring

/-- Prostornina krogle z radijem r. -/
noncomputable def prostornina (r : ℝ) : ℝ := volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r)

/-- pomozno -/
theorem prostornina_eq {r : ℝ} (hr : 0 ≤ r) : prostornina r = 4 / 3 * π * r ^ 3 := by
  rw [prostornina, Measure.real, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr,
    ENNReal.toReal_ofReal (by have := pi_pos; positivity)]
  ring

/-- Površina krogle z radijem r: kapica z višino celega premera. -/
noncomputable def povrsina (r : ℝ) : ℝ := kapica (2 * r) (2 * r)

/-- pomozno -/
theorem povrsina_eq {r : ℝ} (hr : 0 ≤ r) : povrsina r = 4 * π * r ^ 2 := by
  rw [povrsina, kapica_eq (by linarith) le_rfl]; ring

/-- Sprememba proste energije kroglaste kali (obrazec lekcije). -/
noncomputable def dG (Gv γ r : ℝ) : ℝ := -(4 / 3) * π * r ^ 3 * Gv + 4 * π * r ^ 2 * γ

/-- Gonilna sila pri podhladitvi ΔT. -/
noncomputable def gv (Hf Tm dT : ℝ) : ℝ := Hf * dT / Tm

/-- Višina energijske ovire (obrazec lekcije). -/
noncomputable def ovira (γ Gv : ℝ) : ℝ := 16 * π * γ ^ 3 / (3 * Gv ^ 2)

/-- Faktor oblike kapice. -/
noncomputable def oblika (θ : ℝ) : ℝ := (2 + cos θ) * (1 - cos θ) ^ 2 / 4

/-- pomozno -/
theorem dG_odvod (Gv γ r : ℝ) : HasDerivAt (dG Gv γ) (-4 * π * r ^ 2 * Gv + 8 * π * r * γ) r := by
  have a := ((hasDerivAt_pow 3 r).const_mul (-(4 / 3) * π)).mul_const Gv
  have b := ((hasDerivAt_pow 2 r).const_mul (4 * π)).mul_const γ
  exact (a.add b).congr_deriv (by norm_num; ring)

/-- pomozno -/
theorem dG_zvezna (Gv γ : ℝ) (s : Set ℝ) : ContinuousOn (dG Gv γ) s := fun x _ => (dG_odvod Gv γ x).continuousAt.continuousWithinAt

/-- Odvod je pozitiven levo od 2γ/ΔG_v in negativen desno.
pomozno -/
theorem predznak {Gv γ r : ℝ} (hG : 0 < Gv) (hr : 0 < r) :
    (0 < deriv (dG Gv γ) r ↔ r < 2 * γ / Gv) ∧ (deriv (dG Gv γ) r < 0 ↔ 2 * γ / Gv < r) ∧ (deriv (dG Gv γ) r = 0 ↔ r = 2 * γ / Gv) := by
  have p : 0 < 4 * π * r := by have := pi_pos; positivity
  have e : -4 * π * r ^ 2 * Gv + 8 * π * r * γ = 4 * π * r * (2 * γ - r * Gv) := by ring
  rw [(dG_odvod Gv γ r).deriv, e, lt_div_iff₀ hG, div_lt_iff₀ hG, eq_div_iff hG.ne']
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_pos_iff_of_pos_left p, sub_pos]
  · rw [mul_neg_iff]
    constructor
    · rintro (h | h)
      · linarith [h.2]
      · linarith [h.1]
    · intro h; exact Or.inl ⟨p, by linarith⟩
  · rw [mul_eq_zero, or_iff_right p.ne', sub_eq_zero]; exact eq_comm

/-- pomozno -/
theorem narasca {Gv γ : ℝ} (hG : 0 < Gv) : StrictMonoOn (dG Gv γ) (Icc 0 (2 * γ / Gv)) := by
  refine strictMonoOn_of_deriv_pos (convex_Icc _ _) (dG_zvezna _ _ _) fun x hx => ?_
  rw [interior_Icc] at hx
  exact (predznak hG hx.1).1.2 hx.2

/-- pomozno -/
theorem pada {Gv γ : ℝ} (hG : 0 < Gv) (hγ : 0 < γ) : StrictAntiOn (dG Gv γ) (Ici (2 * γ / Gv)) := by
  refine strictAntiOn_of_deriv_neg (convex_Ici _) (dG_zvezna _ _ _) fun x hx => ?_
  rw [interior_Ici] at hx
  have : 0 < 2 * γ / Gv := by positivity
  exact (predznak hG (this.trans hx)).2.1.2 hx

/-- pomozno -/
theorem vrh {Gv : ℝ} (γ : ℝ) (hG : 0 < Gv) : dG Gv γ (2 * γ / Gv) = ovira γ Gv := by
  rw [dG, ovira]; field_simp; ring

/-- pomozno -/
theorem najvecja {Gv γ : ℝ} (hG : 0 < Gv) (hγ : 0 < γ) : ∀ r, 0 ≤ r → r ≠ 2 * γ / Gv → dG Gv γ r < dG Gv γ (2 * γ / Gv) := by
  intro r hr hn
  have p : 0 < 2 * γ / Gv := by positivity
  rcases lt_or_gt_of_ne hn with h | h
  · exact narasca hG ⟨hr, h.le⟩ ⟨p.le, le_rfl⟩ h
  · exact pada hG hγ self_mem_Ici h.le h

/-- pomozno -/
theorem gv_poz {Hf Tm dT : ℝ} (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) : 0 < gv Hf Tm dT := by rw [gv]; positivity

/-- Hall-Petcheva zveza. -/
noncomputable def hp (σ₀ k d : ℝ) : ℝ := σ₀ + k * d ^ (-(1 / 2) : ℝ)

/-- pomozno -/
theorem potenca {d : ℝ} (hd : 0 ≤ d) : d ^ (-(1 / 2) : ℝ) = (√d)⁻¹ := by rw [Real.rpow_neg hd, Real.sqrt_eq_rpow]

/-- Kot 40°: iz cos 120° = 4c³ − 3c.
pomozno -/
theorem cos40 : |cos (40 * π / 180) - 0.766044| < 0.000005 := by
  have q := pi_pos
  have h : cos (3 * (40 * π / 180)) = -(1 / 2) := by
    rw [show 3 * (40 * π / 180) = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]
  rw [cos_three_mul] at h
  have l : 1 / 2 ≤ cos (40 * π / 180) := by
    rw [← cos_pi_div_three]; exact cos_le_cos_of_nonneg_of_le_pi (by positivity) (by linarith) (by linarith)
  generalize cos (40 * π / 180) = c at h l
  have f : ∀ a : ℝ, 0.7 ≤ a → 0 < 4 * (c ^ 2 + c * a + a ^ 2) - 3 := fun a ha => by nlinarith
  rw [abs_lt]
  constructor
  · by_contra hc
    nlinarith [mul_nonneg (show 0 ≤ 0.766039 - c by linarith) (f 0.766039 (by norm_num)).le]
  · by_contra hc
    nlinarith [mul_nonneg (show 0 ≤ c - 0.766049 by linarith) (f 0.766049 (by norm_num)).le]

/-- pomozno -/
theorem cos15 : |cos (15 * π / 180) - 0.965926| < 0.000001 := by
  have q := pi_pos
  have h : cos (2 * (15 * π / 180)) = √3 / 2 := by rw [show 2 * (15 * π / 180) = π / 6 by ring, cos_pi_div_six]
  rw [cos_two_mul] at h
  have l : 0 ≤ cos (15 * π / 180) := cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
  have s := abs_lt.1 (kor (x := 3) (a := 1.7320508) (e := 0.0000001) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  generalize cos (15 * π / 180) = c at h l
  rw [abs_lt]
  constructor <;> nlinarith [s.1, s.2]

/-! ## Razlaga -/

/-- Iz ΔG_v = ΔH_f − TΔS_f, ki je pri tališču nič; T = T_m − ΔT. Drugi del je vrednost za baker pri ΔT = 236 K.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#gonilna-sila
besedilo: »$\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$. Za baker je $\Delta H_f = 1{,}77 \cdot 10^{9}\,\mathrm{J/m^3}$, torej $\Delta G_v \approx 3{,}08 \cdot 10^{8}\,\mathrm{J/m^3}$.« -/
theorem gonilna_sila (Hf Sf Tm dT : ℝ) (hT : 0 < Tm) (h : Hf - Tm * Sf = 0) :
    Hf - (Tm - dT) * Sf = gv Hf Tm dT ∧ |gv 1.77e9 1358 236 - 3.08e8| < 0.005e8 := by
  refine ⟨?_, by norm_num [gv, abs_lt]⟩
  rw [gv, eq_div_iff hT.ne']; linear_combination (Tm - dT) * h

example := gonilna_sila 1.77e9 (1.77e9 / 1358) 1358 236 (by norm_num) (by norm_num)

/-- Vrstica tabele: prostorninski člen, površinski člen in vsota v 10⁻¹⁹ J za baker pri radiju r (v nm). -/
def Vrstica (r a b c : ℝ) : Prop :=
  |-(prostornina (r * 1e-9) * gv 1.77e9 1358 236) / 1e-19 - a| < 0.05 ∧ |povrsina (r * 1e-9) * 0.200 / 1e-19 - b| < 0.05 ∧
    |(-(prostornina (r * 1e-9) * gv 1.77e9 1358 236) + povrsina (r * 1e-9) * 0.200) / 1e-19 - c| < 0.05

/-- pomozno -/
theorem vrstica {r a b c : ℝ} (hr : 0 ≤ r) (h1 : |-(4 / 3 * π * r ^ 3 * (1.77 * 236 / 1358) * 10) - a| < 0.05) (h2 : |4 * π * r ^ 2 * 2 - b| < 0.05)
    (h3 : |-(4 / 3 * π * r ^ 3 * (1.77 * 236 / 1358) * 10) + 4 * π * r ^ 2 * 2 - c| < 0.05) : Vrstica r a b c := by
  have p : 0 ≤ r * 1e-9 := by positivity
  have e1 : -(prostornina (r * 1e-9) * gv 1.77e9 1358 236) / 1e-19 = -(4 / 3 * π * r ^ 3 * (1.77 * 236 / 1358) * 10) := by
    rw [prostornina_eq p, gv]; ring
  have e2 : povrsina (r * 1e-9) * 0.200 / 1e-19 = 4 * π * r ^ 2 * 2 := by rw [povrsina_eq p]; ring
  exact ⟨by rwa [e1], by rwa [e2], by rwa [add_div, e1, e2]⟩

/-- r = 0,5 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tabela-05
besedilo: »| 0,5 | −1,6 | +6,3 | +4,7 |« -/
theorem tabela_05 : Vrstica 0.5 (-1.6) 6.3 4.7 := by
  have := pi_meji
  refine vrstica (by norm_num) ?_ ?_ ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- r = 1,0 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tabela-10
besedilo: »| 1,0 | −12,9 | +25,1 | +12,2 |« -/
theorem tabela_10 : Vrstica 1.0 (-12.9) 25.1 12.2 := by
  have := pi_meji
  refine vrstica (by norm_num) ?_ ?_ ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- r = 1,3 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tabela-13
besedilo: »| 1,3 | −28,3 | +42,5 | +14,2 |« -/
theorem tabela_13 : Vrstica 1.3 (-28.3) 42.5 14.2 := by
  have := pi_meji
  refine vrstica (by norm_num) ?_ ?_ ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- r = 2,0 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tabela-20
besedilo: »| 2,0 | −103,1 | +100,5 | −2,5 |« -/
theorem tabela_20 : Vrstica 2.0 (-103.1) 100.5 (-2.5) := by
  have := pi_meji
  refine vrstica (by norm_num) ?_ ?_ ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- r = 3,0 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tabela-30
besedilo: »| 3,0 | −347,9 | +226,2 | −121,7 |« -/
theorem tabela_30 : Vrstica 3.0 (-347.9) 226.2 (-121.7) := by
  have := pi_meji
  refine vrstica (by norm_num) ?_ ?_ ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Prihranek prostornine krogle in cena njene površine.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#prosta-energija
besedilo: »$$\Delta G = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$$« -/
theorem prosta_energija (Gv γ r : ℝ) (hr : 0 ≤ r) : -(prostornina r * Gv) + povrsina r * γ = -(4 / 3) * π * r ^ 3 * Gv + 4 * π * r ^ 2 * γ := by
  rw [prostornina_eq hr, povrsina_eq hr]; ring

example := prosta_energija 3.08e8 0.2 1e-9 (by norm_num)

/-- Vrh krivulje je natanko pri enem radiju r ≥ 0; drugi izraz sledi z gonilno silo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kriticni-radij
besedilo: »$$r_{kr} = \frac{2\gamma}{\Delta G_v} = \frac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$$« -/
theorem kriticni_radij (γ Hf Tm dT : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) :
    (∀ r, 0 ≤ r → ((∀ s, 0 ≤ s → dG (gv Hf Tm dT) γ s ≤ dG (gv Hf Tm dT) γ r) ↔ r = 2 * γ / gv Hf Tm dT)) ∧
      2 * γ / gv Hf Tm dT = 2 * γ * Tm / (Hf * dT) := by
  have g := gv_poz hH hT hd
  refine ⟨fun r hr => ⟨fun h => ?_, ?_⟩, by rw [gv]; field_simp⟩
  · by_contra hn
    exact absurd (h _ (by positivity)) (not_le.2 (najvecja g hγ r hr hn))
  · rintro rfl s hs
    rcases eq_or_ne s (2 * γ / gv Hf Tm dT) with e | hn
    · rw [e]
    · exact (najvecja g hγ s hs hn).le

example := kriticni_radij 0.2 1.77e9 1358 236 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Višina vrha je največja vrednost ΔG(r) za r ≥ 0.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#energijska-ovira
besedilo: »$$\Delta G_{kr} = \frac{16\pi\gamma^3}{3\,\Delta G_v^2}$$« -/
theorem energijska_ovira (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) : IsGreatest (dG Gv γ '' Ici 0) (16 * π * γ ^ 3 / (3 * Gv ^ 2)) := by
  have v := vrh γ hG
  rw [ovira] at v
  refine ⟨⟨2 * γ / Gv, mem_Ici.2 (by positivity), v⟩, ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  rw [← v]
  rcases eq_or_ne s (2 * γ / Gv) with e | hn
  · rw [e]
  · exact (najvecja hG hγ s hs hn).le

example := energijska_ovira 3.08e8 0.2 (by norm_num) (by norm_num)

/-- Baker pri ΔT = 236 K: ovira, ob njej še kritični radij 1,30 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#baker-ovira
besedilo: »$\Delta G_{kr} \approx 1{,}42 \cdot 10^{-18}\,\mathrm{J}$« -/
theorem baker_ovira : |ovira 0.2 (gv 1.77e9 1358 236) - 1.42e-18| < 0.005e-18 ∧ |2 * 0.2 / gv 1.77e9 1358 236 - 1.30e-9| < 0.005e-9 := by
  have := pi_meji
  exact ⟨delj (by norm_num [gv]) (by norm_num [gv]; linarith) (by norm_num [gv]; linarith), by norm_num [gv, abs_lt]⟩

/-- Kritični radij s podhladitvijo strogo pada, ovira je K/ΔT² s K neodvisnim od ΔT, ko gre ΔT proti 0, pa radij preseže vsako mejo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#vpliv-podhladitve
besedilo: »Večja podhladitev pomeni manjši $r_{kr}$, ovira pa pada celo s kvadratom, $\Delta G_{kr} \propto 1/\Delta T^2$. Pri $\Delta T = 0$ je $r_{kr}$ neskončen« -/
theorem vpliv_podhladitve (γ Hf Tm : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) :
    StrictAntiOn (fun dT => 2 * γ / gv Hf Tm dT) (Ioi 0) ∧ (∃ K > 0, ∀ dT > 0, ovira γ (gv Hf Tm dT) = K / dT ^ 2) ∧
      Tendsto (fun dT => 2 * γ / gv Hf Tm dT) (𝓝[>] 0) atTop := by
  have q := pi_pos
  have e : (fun dT => 2 * γ / gv Hf Tm dT) = fun dT => 2 * γ * Tm / Hf * dT⁻¹ := by
    funext dT; rw [gv]; field_simp
  refine ⟨?_, ⟨16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2), by positivity, fun dT hd => ?_⟩, ?_⟩
  · intro a ha b hb ab
    exact div_lt_div_of_pos_left (by positivity) (gv_poz hH hT ha) (by rw [gv, gv]; gcongr)
  · have : dT ≠ 0 := ne_of_gt hd
    rw [ovira, gv]; field_simp
  · rw [e]; exact tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)

example := vpliv_podhladitve 0.2 1.77e9 1358 (by norm_num) (by norm_num) (by norm_num)

/-! ## Kapica na podlagi -/

/-- Prostornina kapice z višino h na krogli z radijem r: integral ploščin krogov s polmerom √(z(2r − z)). -/
noncomputable def kapV (r h : ℝ) : ℝ := ∫ z in (0 : ℝ)..h, π * √(z * (2 * r - z)) ^ 2

/-- pomozno -/
theorem kapV_eq {r h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ 2 * r) : kapV r h = π * (r * h ^ 2 - h ^ 3 / 3) := by
  have e : ∀ z ∈ uIcc 0 h, π * √(z * (2 * r - z)) ^ 2 = π * (2 * r * z - z ^ 2) := fun z hz => by
    rw [uIcc_of_le h0] at hz
    rw [Real.sq_sqrt (mul_nonneg hz.1 (by linarith [hz.2]))]; ring
  rw [kapV, intervalIntegral.integral_congr e, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, integral_id, integral_pow]
  norm_num; ring

/-- Kapica z močitvenim kotom θ na krogli z radijem r ima višino r(1 − cos θ).
pomozno -/
theorem visina {r : ℝ} (θ : ℝ) (hr : 0 ≤ r) : 0 ≤ r * (1 - cos θ) ∧ r * (1 - cos θ) ≤ 2 * r :=
  ⟨mul_nonneg hr (by linarith [cos_le_one θ]), by nlinarith [neg_one_le_cos θ]⟩

/-- Prosta energija kapice: prihranek prostornine, meja kal–talina (γ), pod kapico pa meja forma–kal (a) namesto meje forma–talina (b) na krogu s polmerom r sin θ. -/
noncomputable def dGhet (Gv γ a b θ r : ℝ) : ℝ := -(kapV r (r * (1 - cos θ)) * Gv) + kapica (2 * r) (r * (1 - cos θ)) * γ + π * (r * sin θ) ^ 2 * (a - b)

/-- pomozno -/
theorem dGhet_eq {Gv γ a b θ r : ℝ} (hr : 0 ≤ r) (young : b = a + γ * cos θ) : dGhet Gv γ a b θ r = oblika θ * dG Gv γ r := by
  have v := visina θ hr
  rw [dGhet, kapV_eq v.1 v.2, kapica_eq v.1 v.2, young, oblika, dG]
  linear_combination (-(π * r ^ 2 * γ * cos θ)) * sin_sq θ

/-- pomozno -/
theorem oblika_poz {θ : ℝ} (h0 : 0 < θ) (h1 : θ ≤ π) : 0 < oblika θ := by
  have : cos θ < 1 := by rw [← cos_zero]; exact cos_lt_cos_of_nonneg_of_le_pi le_rfl h1 h0
  have := neg_one_le_cos θ
  have : 0 < 1 - cos θ := by linarith
  rw [oblika]; have : 0 < 2 + cos θ := by linarith
  positivity

/-- Delež prostornine: kapica z močitvenim kotom θ zavzame S(θ) prostornine krogle z istim radijem.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#faktor-oblike
besedilo: »$$S = \frac{(2+\cos\theta)(1-\cos\theta)^2}{4}$$« -/
theorem faktor_oblike (r θ : ℝ) (hr : 0 < r) : kapV r (r * (1 - cos θ)) / prostornina r = (2 + cos θ) * (1 - cos θ) ^ 2 / 4 := by
  have v := visina θ hr.le
  have q := pi_pos
  rw [kapV_eq v.1 v.2, prostornina_eq hr.le]; field_simp; ring

example := faktor_oblike 1e-9 1 (by norm_num)

/-- S je za kote od 0 do 180° med 0 in 1 in s kotom strogo narašča.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#faktor-med-0-in-1
besedilo: »Faktor $S$ je med $0$ in $1$. Bolj ko kal »moči« podlago (manjši $\theta$), manjši je.« -/
theorem faktor_med_0_in_1 : (∀ θ ∈ Icc 0 π, oblika θ ∈ Icc 0 1) ∧ StrictMonoOn oblika (Icc 0 π) := by
  have m : ∀ x y : ℝ, -1 ≤ y → y < x → x ≤ 1 → (2 + x) * (1 - x) ^ 2 / 4 < (2 + y) * (1 - y) ^ 2 / 4 := fun x y h1 h2 h3 => by
    have : 0 < (x - y) * (3 - x ^ 2 - x * y - y ^ 2) := mul_pos (by linarith) (by nlinarith [mul_nonneg (sub_nonneg.2 h3) (sub_nonneg.2 h2.le)])
    nlinarith
  refine ⟨fun θ _ => ?_, fun a ha b hb ab => m _ _ (neg_one_le_cos b) (cos_lt_cos_of_nonneg_of_le_pi ha.1 hb.2 ab) (cos_le_one a)⟩
  have h1 := neg_one_le_cos θ
  have h2 := cos_le_one θ
  rw [oblika]
  constructor
  · have : 0 ≤ 2 + cos θ := by linarith
    positivity
  · nlinarith [mul_nonneg (sub_nonneg.2 h2) (show 0 ≤ 1 + cos θ by linarith), mul_nonneg (mul_nonneg (sub_nonneg.2 h2) (show 0 ≤ 1 + cos θ by linarith)) (show 0 ≤ 1 + cos θ by linarith)]

example := faktor_med_0_in_1.1 1 ⟨by norm_num, by linarith [pi_gt_three]⟩

/-- Ob Youngovi enačbi b = a + γ cos θ je prosta energija kapice pri vsakem radiju r delež S(θ) proste energije cele krogle, zato je pri kritičnem radiju enaka S·ΔG_kr.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#heterogeni-delez
besedilo: »$$\Delta G_{het} = S\,\Delta G_{kr}$$« -/
theorem heterogeni_delez (Gv γ a b θ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) (young : b = a + γ * cos θ) :
    (∀ r, 0 ≤ r → dGhet Gv γ a b θ r = oblika θ * dG Gv γ r) ∧ dGhet Gv γ a b θ (2 * γ / Gv) = oblika θ * ovira γ Gv :=
  ⟨fun _ hr => dGhet_eq hr young, by rw [dGhet_eq (by positivity) young, vrh γ hG]⟩

example := heterogeni_delez 3.01e8 0.204 1 _ 1 (by norm_num) (by norm_num) rfl

/-- Največja prosta energija kapice (ob Youngovi enačbi b = a + γ cos θ) je S(θ)·ΔG_kr, dosežena pri istem kritičnem radiju kot pri prosti kali.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#heterogena-ovira
besedilo: »$\Delta G_{het} = S\,\Delta G_{kr}$, $S = \dfrac{(2+\cos\theta)(1-\cos\theta)^2}{4}$« -/
theorem heterogena_ovira (Gv γ a b θ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) (young : b = a + γ * cos θ) (h0 : 0 < θ) (h1 : θ ≤ π) :
    IsGreatest (dGhet Gv γ a b θ '' Ici 0) ((2 + cos θ) * (1 - cos θ) ^ 2 / 4 * ovira γ Gv) ∧
      ∀ r, 0 ≤ r → r ≠ 2 * γ / Gv → dGhet Gv γ a b θ r < dGhet Gv γ a b θ (2 * γ / Gv) := by
  have p : 0 ≤ 2 * γ / Gv := by positivity
  have s := oblika_poz h0 h1
  have k : ∀ r, 0 ≤ r → r ≠ 2 * γ / Gv → dGhet Gv γ a b θ r < dGhet Gv γ a b θ (2 * γ / Gv) := fun r hr hn => by
    rw [dGhet_eq hr young, dGhet_eq p young]; exact mul_lt_mul_of_pos_left (najvecja hG hγ r hr hn) s
  have e : dGhet Gv γ a b θ (2 * γ / Gv) = (2 + cos θ) * (1 - cos θ) ^ 2 / 4 * ovira γ Gv := by rw [dGhet_eq p young, vrh γ hG, oblika]
  refine ⟨⟨⟨_, p, e⟩, ?_⟩, k⟩
  rintro _ ⟨r, hr, rfl⟩
  rw [← e]
  rcases eq_or_ne r (2 * γ / Gv) with h | hn
  · rw [h]
  · exact (k r hr hn).le

example := heterogena_ovira 3.01e8 0.204 1 _ 1 (by norm_num) (by norm_num) rfl (by norm_num) (by linarith [pi_gt_three])

/-! ## Hall-Petch in presečišča -/

/-- Zveza (predpostavka modela) pove, da je manjši premer zrn d večja meja tečenja; enakovreden zapis s korenom.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#hall-petch
besedilo: »$$\sigma_y = \sigma_0 + k\,d^{-1/2}$$« -/
theorem hall_petch (σ₀ k : ℝ) (hk : 0 < k) : StrictAntiOn (hp σ₀ k) (Ioi 0) ∧ ∀ d > 0, hp σ₀ k d = σ₀ + k / √d := by
  have e : ∀ d > 0, hp σ₀ k d = σ₀ + k / √d := fun d hd => by rw [hp, potenca (le_of_lt hd), div_eq_mul_inv]
  refine ⟨fun a ha b hb ab => ?_, e⟩
  rw [e a ha, e b hb]
  have := Real.sqrt_lt_sqrt (le_of_lt ha) ab
  have := Real.sqrt_pos.2 ha
  gcongr

example := hall_petch 25 12.5 (by norm_num)

/-- Črta dolžine L na sliki s povečavo M je v resnici dolga L/M; meje zrn jo razdelijo na N odsekov z dolžinami l i. Njihovo povprečje je L/(NM).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#linijska-presecisca
besedilo: »$$\bar{l} = \frac{L}{N\,M}$$« -/
theorem linijska_presecisca (L M : ℝ) (N : ℕ) (l : Fin N → ℝ) (h : ∑ i, l i = L / M) : (∑ i, l i) / N = L / (N * M) := by
  rw [h, div_div, mul_comm M]

example := linijska_presecisca 100 200 4 (![0.1, 0.2, 0.15, 0.05]) (by simp [Fin.sum_univ_succ]; norm_num)

/-! ## Primeri -/

/-- Kritični radij je edini r > 0, kjer je odvod ΔG(r) nič; za nikelj meri 1,09 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-1-obrazec
besedilo: »$r_{kr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$« -/
theorem primer_1_obrazec (γ Hf Tm dT r : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) (hr : 0 < r) :
    (deriv (dG (gv Hf Tm dT) γ) r = 0 ↔ r = 2 * γ * Tm / (Hf * dT)) ∧ |(2 : ℝ) * 0.255 * 1728 / (2.53e9 * 319) - 1.09e-9| < 0.005e-9 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [(predznak (gv_poz hH hT hd) hr).2.2, show 2 * γ / gv Hf Tm dT = 2 * γ * Tm / (Hf * dT) by rw [gv]; field_simp]

example := primer_1_obrazec 0.255 2.53e9 1728 319 1e-9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Števec.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-1-stevec
besedilo: »$2 \cdot 0{,}255 \cdot 1728 = 881{,}28$« -/
theorem primer_1_stevec : (2 : ℝ) * 0.255 * 1728 = 881.28 := by norm_num

/-- Imenovalec.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-1-imenovalec
besedilo: »$2{,}53 \cdot 10^{9} \cdot 319 = 8{,}0707 \cdot 10^{11}$« -/
theorem primer_1_imenovalec : (2.53e9 : ℝ) * 319 = 8.0707e11 := by norm_num

/-- Obrazca za gonilno silo in oviro: največja vrednost ΔG(r) pri temperaturi T_m − ΔT, izračunana iz ΔH_f in ΔS_f.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-obrazca
besedilo: »$\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$, $\Delta G_{kr} = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2}$« -/
theorem primer_2_obrazca (Hf Sf Tm dT γ : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) (hγ : 0 < γ) (h : Hf - Tm * Sf = 0) :
    Hf - (Tm - dT) * Sf = Hf * dT / Tm ∧ IsGreatest (dG (Hf - (Tm - dT) * Sf) γ '' Ici 0) (16 * π * γ ^ 3 / (3 * (Hf * dT / Tm) ^ 2)) := by
  have e := (gonilna_sila Hf Sf Tm dT hT h).1
  rw [e]
  exact ⟨rfl, energijska_ovira _ γ (gv_poz hH hT hd) hγ⟩

example := primer_2_obrazca 1.85e9 (1.85e9 / 1811) 1811 295 0.204 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Gonilna sila za železo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-gonilna-sila
besedilo: »$\Delta G_v = \dfrac{1{,}85 \cdot 10^{9} \cdot 295}{1811} \approx 3{,}01 \cdot 10^{8}\,\mathrm{J/m^3}$.« -/
theorem primer_2_gonilna_sila : gv 1.85e9 1811 295 = 1.85e9 * 295 / 1811 ∧ |gv 1.85e9 1811 295 - 3.01e8| < 0.005e8 := by norm_num [gv, abs_lt]

/-- Homogena ovira, z natančno in z zaokroženo gonilno silo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-homogena
besedilo: »$\Delta G_{kr} = \dfrac{16\pi \cdot 0{,}204^3}{3 \cdot (3{,}01 \cdot 10^{8})^2} \approx 1{,}57 \cdot 10^{-18}\,\mathrm{J}$.« -/
theorem primer_2_homogena : |ovira 0.204 (gv 1.85e9 1811 295) - 1.57e-18| < 0.005e-18 ∧ |ovira 0.204 3.01e8 - 1.57e-18| < 0.005e-18 := by
  have := pi_meji
  constructor <;> refine delj (by norm_num [gv]) ?_ ?_ <;> norm_num [gv] <;> linarith

/-- Kosinus kota 40° in faktor oblike; z zaokroženim kosinusom 0,0379, z natančnim se od 0,0379 razlikuje za manj kot 0,00006.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-faktor
besedilo: »$\cos 40^\circ \approx 0{,}766$, zato $S = \dfrac{2{,}766 \cdot 0{,}234^2}{4} \approx 0{,}0379$.« -/
theorem primer_2_faktor : |cos (40 * π / 180) - 0.766| < 0.0005 ∧ |(2.766 : ℝ) * 0.234 ^ 2 / 4 - 0.0379| < 0.00005 ∧ |oblika (40 * π / 180) - 0.0379| < 0.00006 := by
  have c := abs_lt.1 cos40
  refine ⟨by rw [abs_lt]; constructor <;> linarith [c.1, c.2], by norm_num [abs_lt], ?_⟩
  have a : (0.23395 : ℝ) ≤ 1 - cos (40 * π / 180) := by linarith [c.2]
  have b : 1 - cos (40 * π / 180) ≤ 0.233962 := by linarith [c.1]
  have a2 : (0.23395 : ℝ) ^ 2 ≤ (1 - cos (40 * π / 180)) ^ 2 := by gcongr
  have b2 : (1 - cos (40 * π / 180)) ^ 2 ≤ 0.233962 ^ 2 := by gcongr
  rw [oblika, abs_lt]
  constructor <;> nlinarith [c.1, c.2]

/-- Ovira na steni: z natančnim faktorjem in natančno homogeno oviro 5,9·10⁻²⁰ (na pol enote zadnjega mesta); produkt zaokroženih vrednosti je 5,95·10⁻²⁰, od 5,9·10⁻²⁰ oddaljen manj kot 0,1·10⁻²⁰.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-heterogena
besedilo: »$\Delta G_{het} \approx 0{,}0379 \cdot 1{,}57 \cdot 10^{-18}\,\mathrm{J} \approx 5{,}9 \cdot 10^{-20}\,\mathrm{J}$.« -/
theorem primer_2_heterogena : |oblika (40 * π / 180) * ovira 0.204 (gv 1.85e9 1811 295) - 5.9e-20| < 0.05e-20 ∧ |(0.0379 : ℝ) * 1.57e-18 - 5.9e-20| < 0.1e-20 := by
  have s := abs_lt.1 primer_2_faktor.2.2
  have o := abs_lt.1 (show |ovira 0.204 (gv 1.85e9 1811 295) - 1.5664e-18| < 0.0002e-18 by
    have := pi_meji
    refine delj (by norm_num [gv]) ?_ ?_ <;> norm_num [gv] <;> linarith)
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]
  constructor <;> nlinarith [s.1, s.2, o.1, o.2]

/-- Razmerje homogene in heterogene ovire.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-2-odgovor
besedilo: »na steni je ovira približno $26$-krat manjša kot sredi taline« -/
theorem primer_2_odgovor (γ Gv : ℝ) (hγ : 0 < γ) (hG : 0 < Gv) : |ovira γ Gv / (oblika (40 * π / 180) * ovira γ Gv) - 26| < 0.5 := by
  have s := abs_lt.1 primer_2_faktor.2.2
  have p : 0 < ovira γ Gv := by rw [ovira]; have := pi_pos; positivity
  rw [div_mul_cancel_right₀ p.ne', ← one_div]
  exact delj (by linarith) (by linarith) (by linarith)

example := primer_2_odgovor 0.204 3.01e8 (by norm_num) (by norm_num)

/-- Povprečje N odsekov črte in meja tečenja pri d = l̄: število presečišč in povečava v imenovalcu, zato drobnejši odseki pomenijo večjo mejo tečenja.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-obrazca
besedilo: »$\bar{l} = \dfrac{L}{N\,M}$, nato $\sigma_y = \sigma_0 + k\,d^{-1/2}$« -/
theorem primer_3_obrazca (L M σ₀ k : ℝ) (N : ℕ) (l : Fin N → ℝ) (hN : 0 < N) (hL : 0 < L) (hM : 0 < M) (h : ∑ i, l i = L / M) :
    (∑ i, l i) / N = L / (N * M) ∧ hp σ₀ k ((∑ i, l i) / N) = σ₀ + k * √(N * M / L) := by
  have e := linijska_presecisca L M N l h
  have : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨e, ?_⟩
  rw [e, hp, potenca (by positivity), ← Real.sqrt_inv, inv_div]

example := primer_3_obrazca 100 200 25 12.5 4 (![0.1, 0.2, 0.15, 0.05]) (by norm_num) (by norm_num) (by norm_num) (by simp [Fin.sum_univ_succ]; norm_num)

/-- Vzorec A; 1 mm = 1000 μm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-odsek-a
besedilo: »$\bar{l}_A = \dfrac{100\,\mathrm{mm}}{40 \cdot 200} = 0{,}0125\,\mathrm{mm}$, to je $12{,}5\,\mu\mathrm{m}$.« -/
theorem primer_3_odsek_a : (100 : ℝ) / (40 * 200) = 0.0125 ∧ (0.0125 : ℝ) * 1000 = 12.5 := by norm_num

/-- Vzorec B.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-odsek-b
besedilo: »$\bar{l}_B = \dfrac{100\,\mathrm{mm}}{25 \cdot 50} = 0{,}08\,\mathrm{mm}$, to je $80\,\mu\mathrm{m}$« -/
theorem primer_3_odsek_b : (100 : ℝ) / (25 * 50) = 0.08 ∧ (0.08 : ℝ) * 1000 = 80 := by norm_num

/-- pomozno -/
theorem meja_a : hp 25 12.5 0.0125 = 25 + 12.5 / √0.0125 ∧ |12.5 / √0.0125 - 111.8| < 0.005 := by
  have k := abs_lt.1 (kor (x := 0.0125) (a := 0.1118034) (e := 0.000001) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  exact ⟨(hall_petch 25 12.5 (by norm_num)).2 _ (by norm_num), delj (by linarith [k.1]) (by linarith [k.2]) (by linarith [k.1])⟩

/-- pomozno -/
theorem meja_b : hp 25 12.5 0.08 = 25 + 12.5 / √0.08 ∧ |12.5 / √0.08 - 44.2| < 0.02 := by
  have k := abs_lt.1 (kor (x := 0.08) (a := 0.2828427) (e := 0.000001) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  exact ⟨(hall_petch 25 12.5 (by norm_num)).2 _ (by norm_num), delj (by linarith [k.1]) (by linarith [k.2]) (by linarith [k.1])⟩

/-- Meja tečenja A.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-meja-a
besedilo: »$\sigma_{y,A} = 25 + \dfrac{12{,}5}{\sqrt{0{,}0125}} \approx 25 + 111{,}8 = 136{,}8\,\mathrm{MPa}$.« -/
theorem primer_3_meja_a : hp 25 12.5 0.0125 = 25 + 12.5 / √0.0125 ∧ |12.5 / √0.0125 - 111.8| < 0.05 ∧ (25 : ℝ) + 111.8 = 136.8 ∧ |hp 25 12.5 0.0125 - 136.8| < 0.05 := by
  have a := abs_lt.1 meja_a.2
  refine ⟨meja_a.1, ?_, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [meja_a.1, abs_lt]; constructor <;> linarith [a.1, a.2]

/-- Meja tečenja B.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-meja-b
besedilo: »$\sigma_{y,B} = 25 + \dfrac{12{,}5}{\sqrt{0{,}08}} \approx 25 + 44{,}2 = 69{,}2\,\mathrm{MPa}$.« -/
theorem primer_3_meja_b : hp 25 12.5 0.08 = 25 + 12.5 / √0.08 ∧ |12.5 / √0.08 - 44.2| < 0.05 ∧ (25 : ℝ) + 44.2 = 69.2 ∧ |hp 25 12.5 0.08 - 69.2| < 0.05 := by
  have a := abs_lt.1 meja_b.2
  refine ⟨meja_b.1, ?_, by norm_num, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [meja_b.1, abs_lt]; constructor <;> linarith [a.1, a.2]

/-- Razmerje mej tečenja.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-3-razmerje
besedilo: »Razmerje: $\dfrac{136{,}8}{69{,}2} \approx 1{,}98$.« -/
theorem primer_3_razmerje : |(136.8 : ℝ) / 69.2 - 1.98| < 0.005 ∧ |hp 25 12.5 0.0125 / hp 25 12.5 0.08 - 1.98| < 0.005 := by
  have a := abs_lt.1 meja_a.2
  have b := abs_lt.1 meja_b.2
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [meja_a.1, meja_b.1]
  exact delj (by linarith [b.1]) (by linarith [a.1, b.2]) (by linarith [a.2, b.1])

/-- Podhladitev, pri kateri je kritični radij r.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-4-obrazec
besedilo: »$\Delta T = \dfrac{2\gamma\,T_m}{\Delta H_f\,r_{kr}}$« -/
theorem primer_4_obrazec (γ Hf Tm dT r : ℝ) (hH : 0 < Hf) (hd : 0 < dT) (hr : 0 < r) :
    r = 2 * γ * Tm / (Hf * dT) ↔ dT = 2 * γ * Tm / (Hf * r) := by
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := primer_4_obrazec 0.2 1.77e9 1358 153 2e-9 (by norm_num) (by norm_num) (by norm_num)

/-- Števec.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-4-stevec
besedilo: »Števec: $2 \cdot 0{,}200 \cdot 1358 = 543{,}2$.« -/
theorem primer_4_stevec : (2 : ℝ) * 0.200 * 1358 = 543.2 := by norm_num

/-- Podhladitev ΔT, pri kateri je kritični radij 2,0 nm; manjša je od 236 K, kjer je radij 1,30 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#primer-4-odgovor
besedilo: »Imenovalec je $3{,}54$, zato $\Delta T = \dfrac{543{,}2}{3{,}54} \approx 153\,\mathrm{K}$. Večji $r_{kr}$ kot pri $236\,\mathrm{K}$ ($1{,}30\,\mathrm{nm}$) pomeni manjšo podhladitev, kot pričakujemo.« -/
theorem primer_4_odgovor (dT : ℝ) (hd : 0 < dT) (h : 2.0e-9 = 2 * 0.200 / gv 1.77e9 1358 dT) :
    (1.77e9 : ℝ) * 2.0e-9 = 3.54 ∧ dT = 543.2 / 3.54 ∧ |dT - 153| < 0.5 ∧ |2 * 0.200 / gv 1.77e9 1358 236 - 1.30e-9| < 0.005e-9 ∧ dT < 236 := by
  have e : dT = 543.2 / 3.54 := by
    rw [gv, eq_div_iff (by positivity)] at h; linarith
  refine ⟨by norm_num, e, by rw [e]; norm_num [abs_lt], by norm_num [gv, abs_lt], by rw [e]; norm_num⟩

example := primer_4_odgovor (543.2 / 3.54) (by norm_num) (by norm_num [gv])

/-! ## Pogoste napake in povzetek -/

/-- Pri tališču je gonilna sila 0; kritični radij gre ob ΔT → 0 čez vse meje; ΔG(r) potem z r samo narašča, zato noben skupek z rastjo ne zmanjša energije.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#tocno-pri-talisu
besedilo: »Pri $T_m$ je $\Delta G_v = 0$ in $r_{kr}$ neskončen, zato ni stabilne kali.« -/
theorem tocno_pri_talisu (γ Hf Tm : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) :
    gv Hf Tm 0 = 0 ∧ Tendsto (fun dT => 2 * γ / gv Hf Tm dT) (𝓝[>] 0) atTop ∧ ∀ r s, 0 ≤ r → r < s → dG (gv Hf Tm 0) γ r < dG (gv Hf Tm 0) γ s := by
  have z : gv Hf Tm 0 = 0 := by simp [gv]
  refine ⟨z, (vpliv_podhladitve γ Hf Tm hγ hH hT).2.2, fun r s hr hs => ?_⟩
  have q := pi_pos
  rw [z, dG, dG]
  have : r ^ 2 < s ^ 2 := by gcongr
  have : 4 * π * r ^ 2 * γ < 4 * π * s ^ 2 * γ := by gcongr
  linarith

example := tocno_pri_talisu 0.2 1.77e9 1358 (by norm_num) (by norm_num) (by norm_num)

/-- Pod kritičnim radijem vsako povečanje (do r_kr) zviša ΔG, nad njim jo vsako povečanje zniža; meja je natanko r_kr.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#pod-kriticnim
besedilo: »Skupki z $r < r_{kr}$ se raztopijo, ker bi rast povečala $\Delta G$. Zrno zraste le iz kali, ki preseže $r_{kr}$.« -/
theorem pod_kriticnim (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) :
    StrictMonoOn (dG Gv γ) (Icc 0 (2 * γ / Gv)) ∧ StrictAntiOn (dG Gv γ) (Ici (2 * γ / Gv)) ∧ ∀ r > 0, (deriv (dG Gv γ) r < 0 ↔ 2 * γ / Gv < r) :=
  ⟨narasca hG, pada hG hγ, fun _ hr => (predznak hG hr).2.1⟩

example := pod_kriticnim 3.08e8 0.2 (by norm_num) (by norm_num)

/-- Kal je stabilna, ko vsako povečanje zniža ΔG; to velja natanko od r_kr naprej (v samem r_kr je vrh).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#stabilna-kal
besedilo: »stabilna je kal z $r > r_{kr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$.« -/
theorem stabilna_kal (γ Hf Tm dT r : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) (hr : 0 < r) :
    (deriv (dG (gv Hf Tm dT) γ) r < 0 ↔ 2 * γ * Tm / (Hf * dT) < r) ∧ (2 * γ * Tm / (Hf * dT) < r → ∀ s, r < s → dG (gv Hf Tm dT) γ s < dG (gv Hf Tm dT) γ r) := by
  have e : 2 * γ / gv Hf Tm dT = 2 * γ * Tm / (Hf * dT) := by rw [gv]; field_simp
  have g := gv_poz hH hT hd
  rw [← e]
  exact ⟨(predznak g hr).2.1, fun h s hs => pada g hγ (mem_Ici.2 h.le) (mem_Ici.2 (h.le.trans hs.le)) hs⟩

example := (stabilna_kal 0.2 1.77e9 1358 236 2e-9 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num) 3e-9 (by norm_num)

/-- Ob stalnih ΔH_f in ΔS_f (gonilna sila ΔH_f − TΔS_f, pri tališču nič) sta produkta r_kr·ΔT in ΔG_kr·ΔT² neodvisna od podhladitve.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#gonilna-sila-odvisnosti
besedilo: »gonilno silo $\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$ s predpostavko, pod katero velja, ter odvisnosti $r_{kr} \propto 1/\Delta T$ in $\Delta G_{kr} \propto 1/\Delta T^2$;« -/
theorem gonilna_sila_odvisnosti (γ Hf Sf Tm : ℝ) (hT : 0 < Tm) (hH : 0 < Hf) (h : Hf - Tm * Sf = 0) (dT : ℝ) (hd : 0 < dT) :
    Hf - (Tm - dT) * Sf = Hf * dT / Tm ∧ 2 * γ / (Hf - (Tm - dT) * Sf) = 2 * γ * Tm / Hf * (1 / dT) ∧
      ovira γ (Hf - (Tm - dT) * Sf) = 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2) * (1 / dT ^ 2) := by
  have e := (gonilna_sila Hf Sf Tm dT hT h).1
  rw [e, gv, ovira]
  refine ⟨rfl, by field_simp, by field_simp⟩

example := gonilna_sila_odvisnosti 0.2 1.77e9 (1.77e9 / 1358) 1358 (by norm_num) (by norm_num) (by norm_num) 236 (by norm_num)

/-- Manjši povprečni odsek l̄ (izmerjen kot L/(NM) za obe zrnatosti) pomeni večjo mejo tečenja.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#drobna-zrna
besedilo: »povečajo mejo tečenja: $\sigma_y = \sigma_0 + k\,d^{-1/2}$; velikost merimo z $\bar{l} = L/(N\,M)$.« -/
theorem drobna_zrna (σ₀ k L M : ℝ) (N P : ℕ) (l : Fin N → ℝ) (m : Fin P → ℝ) (hk : 0 < k) (hL : 0 < L) (hM : 0 < M) (hN : 0 < N) (hNP : N < P)
    (h1 : ∑ i, l i = L / M) (h2 : ∑ i, m i = L / M) :
    (∑ i, l i) / N = L / (N * M) ∧ (∑ i, m i) / P < (∑ i, l i) / N ∧ hp σ₀ k ((∑ i, l i) / N) < hp σ₀ k ((∑ i, m i) / P) := by
  have n0 : (0 : ℝ) < N := by exact_mod_cast hN
  have np : (N : ℝ) < P := by exact_mod_cast hNP
  have p0 : (0 : ℝ) < P := n0.trans np
  have a : (∑ i, m i) / P < (∑ i, l i) / N := by rw [h1, h2]; exact div_lt_div_of_pos_left (by positivity) n0 np
  exact ⟨linijska_presecisca L M N l h1, a, (hall_petch σ₀ k hk).1 (mem_Ioi.2 (by rw [h2]; positivity)) (mem_Ioi.2 (by rw [h1]; positivity)) a⟩

example := drobna_zrna 25 12.5 100 200 1 2 (fun _ => 0.5) (fun _ => 0.25) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- ΔG kroglaste kali iz prostornine in površine; vrh ima pri 2γ/ΔG_v višino 16πγ³/(3ΔG_v²).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#izraz-in-izpeljava
besedilo: »izraz $\Delta G(r) = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$ s pomenom obeh členov in izpeljavo $r_{kr}$ in $\Delta G_{kr}$ iz njega;« -/
theorem izraz_in_izpeljava (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) :
    (∀ r, 0 ≤ r → -(prostornina r * Gv) + povrsina r * γ = dG Gv γ r) ∧ (∀ r > 0, deriv (dG Gv γ) r = 0 ↔ r = 2 * γ / Gv) ∧
      dG Gv γ (2 * γ / Gv) = 16 * π * γ ^ 3 / (3 * Gv ^ 2) ∧ IsGreatest (dG Gv γ '' Ici 0) (dG Gv γ (2 * γ / Gv)) := by
  have v := vrh γ hG
  rw [ovira] at v
  exact ⟨fun r hr => prosta_energija Gv γ r hr, fun r hr => (predznak hG hr).2.2, v, v ▸ energijska_ovira Gv γ hG hγ⟩

example := izraz_in_izpeljava 3.08e8 0.2 (by norm_num) (by norm_num)

/-! ## Naloga 1 -/

/-- Gonilna sila za aluminij.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-gonilna-sila
besedilo: »$\Delta G_v = \dfrac{1{,}07 \cdot 10^{9} \cdot 130}{933} \approx 1{,}491 \cdot 10^{8}\,\mathrm{J/m^3}$.« -/
theorem naloga_1_gonilna_sila : gv 1.07e9 933 130 = 1.07e9 * 130 / 933 ∧ |gv 1.07e9 933 130 - 1.491e8| < 0.0005e8 := by norm_num [gv, abs_lt]

/-- Kritični radij, z natančno in z zaokroženo gonilno silo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-radij
besedilo: »$r_{kr} = \dfrac{2 \cdot 0{,}093}{1{,}491 \cdot 10^{8}} \approx 1{,}25 \cdot 10^{-9}\,\mathrm{m}$, to je $1{,}25\,\mathrm{nm}$.« -/
theorem naloga_1_radij : |2 * 0.093 / gv 1.07e9 933 130 - 1.25e-9| < 0.005e-9 ∧ |(2 : ℝ) * 0.093 / 1.491e8 - 1.25e-9| < 0.005e-9 := by norm_num [gv, abs_lt]

/-- Homogena ovira.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-ovira
besedilo: »$\Delta G_{kr} = \dfrac{16\pi \cdot 0{,}093^3}{3 \cdot (1{,}491 \cdot 10^{8})^2} \approx 6{,}06 \cdot 10^{-19}\,\mathrm{J}$.« -/
theorem naloga_1_ovira : |ovira 0.093 (gv 1.07e9 933 130) - 6.06e-19| < 0.005e-19 ∧ |ovira 0.093 1.491e8 - 6.06e-19| < 0.005e-19 := by
  have := pi_meji
  constructor <;> refine delj (by norm_num [gv]) ?_ ?_ <;> norm_num [gv] <;> linarith

/-- pomozno -/
theorem oblika15 : -0.001e-4 < oblika (15 * π / 180) - 8.609e-4 ∧ oblika (15 * π / 180) - 8.609e-4 < 0.001e-4 := by
  have c := abs_lt.1 cos15
  have a : (0.034073 : ℝ) ≤ 1 - cos (15 * π / 180) := by linarith [c.2]
  have b : 1 - cos (15 * π / 180) ≤ 0.034075 := by linarith [c.1]
  have a2 : (0.034073 : ℝ) ^ 2 ≤ (1 - cos (15 * π / 180)) ^ 2 := by gcongr
  have b2 : (1 - cos (15 * π / 180)) ^ 2 ≤ 0.034075 ^ 2 := by gcongr
  rw [oblika]
  constructor <;> nlinarith [c.1, c.2]

/-- Kosinus kota 15° in faktor oblike.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-faktor
besedilo: »$\cos 15^\circ \approx 0{,}96593$, zato $S = \dfrac{2{,}96593 \cdot 0{,}03407^2}{4} \approx 8{,}61 \cdot 10^{-4}$.« -/
theorem naloga_1_faktor : |cos (15 * π / 180) - 0.96593| < 0.000005 ∧ |(2.96593 : ℝ) * 0.03407 ^ 2 / 4 - 8.61e-4| < 0.005e-4 ∧ |oblika (15 * π / 180) - 8.61e-4| < 0.005e-4 := by
  have c := abs_lt.1 cos15
  refine ⟨by rw [abs_lt]; constructor <;> linarith [c.1, c.2], by norm_num [abs_lt], ?_⟩
  have o := oblika15
  rw [abs_lt]; constructor <;> linarith [o.1, o.2]

/-- Ovira kot K/ΔT² in pogoj enakih ovir za cepivo.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-cepivo
besedilo: »Ovira je sorazmerna z $1/\Delta T^2$. Zapišimo $\Delta G_{kr} = \dfrac{K}{\Delta T^2}$, kjer je $K = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2}$. Pogoj za cepivo je $S\,\dfrac{K}{\Delta T_{het}^2} = \dfrac{K}{\Delta T_{hom}^2}$, od koder sledi $\Delta T_{het} = \Delta T_{hom}\sqrt{S}$.« -/
theorem naloga_1_cepivo (γ Hf Tm S To Th : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) (hS : 0 < S) (ho : 0 < To) (hh : 0 < Th) :
    (∀ dT > 0, ovira γ (gv Hf Tm dT) = 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2) / dT ^ 2) ∧
      (S * ovira γ (gv Hf Tm Th) = ovira γ (gv Hf Tm To) ↔ Th = To * √S) := by
  have q := pi_pos
  have k : ∀ dT > 0, ovira γ (gv Hf Tm dT) = 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2) / dT ^ 2 := fun dT hd => by
    have : dT ≠ 0 := ne_of_gt hd
    rw [ovira, gv]; field_simp
  refine ⟨k, ?_⟩
  obtain ⟨K, hK, e⟩ : ∃ K, 0 < K ∧ 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2) = K := ⟨_, by positivity, rfl⟩
  rw [k _ hh, k _ ho, e]
  have h1 : S * (K / Th ^ 2) = K / To ^ 2 ↔ Th ^ 2 = (To * √S) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt hS.le]
    constructor
    · intro h; field_simp at h; linarith
    · intro h; rw [h]; field_simp
  rw [h1]
  exact pow_left_inj₀ hh.le (by positivity) two_ne_zero

example := naloga_1_cepivo 0.093 1.07e9 933 8.61e-4 130 3.81 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren_faktorja : |√(oblika (15 * π / 180)) - 0.029341| < 0.000005 := by
  have s := oblika15
  exact kor (by norm_num) (by norm_num) (by linarith [s.1]) (by linarith [s.2])

/-- Podhladitev na cepivu, natančno (iz enakosti ovir) in z zaokroženima vrednostma.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-podhladitev
besedilo: »$\sqrt{8{,}61 \cdot 10^{-4}} \approx 0{,}02934$, zato $\Delta T_{het} \approx 130\,\mathrm{K} \cdot 0{,}02934 \approx 3{,}81\,\mathrm{K}$.« -/
theorem naloga_1_podhladitev (Th : ℝ) (hh : 0 < Th) (h : oblika (15 * π / 180) * ovira 0.093 (gv 1.07e9 933 Th) = ovira 0.093 (gv 1.07e9 933 130)) :
    |√8.61e-4 - 0.02934| < 0.000005 ∧ |(130 : ℝ) * 0.02934 - 3.81| < 0.005 ∧ |Th - 3.81| < 0.005 := by
  have s := abs_lt.1 naloga_1_faktor.2.2
  have k := abs_lt.1 koren_faktorja
  rw [(naloga_1_cepivo 0.093 1.07e9 933 _ 130 Th (by norm_num) (by norm_num) (by norm_num) (by linarith [s.1]) (by norm_num) hh).2] at h
  refine ⟨kor (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt], ?_⟩
  rw [h, abs_lt]; constructor <;> linarith [k.1, k.2]

/-- pomozno -/
theorem faktor15 : 0 < oblika (15 * π / 180) := by have s := abs_lt.1 naloga_1_faktor.2.2; linarith [s.1]

example := naloga_1_podhladitev (130 * √(oblika (15 * π / 180))) (mul_pos (by norm_num) (Real.sqrt_pos.2 faktor15))
  ((naloga_1_cepivo _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) faktor15 (by norm_num) (mul_pos (by norm_num) (Real.sqrt_pos.2 faktor15))).2.2 rfl)

/-- Kritični radij pri podhladitvi ΔT·√S.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-radij-het
besedilo: »Kritični radij je obratno sorazmeren s podhladitvijo: $r_{kr,het} = \dfrac{r_{kr}}{\sqrt{S}} \approx \dfrac{1{,}248\,\mathrm{nm}}{0{,}02934} \approx 42{,}5\,\mathrm{nm}$.« -/
theorem naloga_1_radij_het (γ Hf Tm S To : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hS : 0 < S) (ho : 0 < To) :
    2 * γ / gv Hf Tm (To * √S) = 2 * γ / gv Hf Tm To / √S ∧ |(1.248 : ℝ) / 0.02934 - 42.5| < 0.05 ∧
      |2 * 0.093 / gv 1.07e9 933 130 / √(oblika (15 * π / 180)) - 42.5e-9| < 0.05e-9 := by
  have s := Real.sqrt_pos.2 hS
  have k := abs_lt.1 koren_faktorja
  refine ⟨by rw [gv, gv]; field_simp, by norm_num [abs_lt], delj (Real.sqrt_pos.2 faktor15) ?_ ?_⟩ <;> norm_num [gv] at k ⊢ <;> linarith [k.1, k.2]

example := naloga_1_radij_het 0.093 1.07e9 933 8.61e-4 130 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Rob kapice je krog s polmerom √(h(2r − h)) pri višini h = r(1 − cos θ), torej s premerom 2r sin θ; pri r = 42,5 nm in θ = 15° je to približno 22 nm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-1-rob
besedilo: »Premer njenega roba na podlagi je $2\,r_{kr,het}\sin\theta \approx 22\,\mathrm{nm}$« -/
theorem naloga_1_rob (r θ : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ θ) (h1 : θ ≤ π) :
    2 * √(r * (1 - cos θ) * (2 * r - r * (1 - cos θ))) = 2 * r * sin θ ∧ |2 * 42.5 * sin (15 * π / 180) - 22| < 0.5 := by
  have q := pi_pos
  have s := sin_nonneg_of_nonneg_of_le_pi h0 h1
  refine ⟨?_, ?_⟩
  · rw [show r * (1 - cos θ) * (2 * r - r * (1 - cos θ)) = (r * sin θ) ^ 2 by linear_combination (-r ^ 2) * sin_sq θ, Real.sqrt_sq (mul_nonneg hr s)]; ring
  · have c := abs_lt.1 cos15
    have p : 0 ≤ sin (15 * π / 180) := sin_nonneg_of_nonneg_of_le_pi (by positivity) (by linarith)
    have e := sin_sq_add_cos_sq (15 * π / 180)
    rw [abs_lt]; constructor <;> nlinarith [c.1, c.2]

example := naloga_1_rob 42.5e-9 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-! ## Naloga 2 -/

/-- Prostorninski člen je negativen prihranek, površinski pozitivna cena; pod tališčem (T < T_m) je ΔG_v pozitivna.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-izhodisce
besedilo: »Izhodišče: $\Delta G(r) = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$. Prvi člen je prihranek zaradi prostornine trdne faze, drugi je cena nove meje trdno–talina. Pod tališčem je $\Delta G_v > 0$.« -/
theorem naloga_2_izhodisce (Hf Sf Tm T γ r : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (h : Hf - Tm * Sf = 0) (hr : 0 ≤ r) :
    -(prostornina r * (Hf - T * Sf)) + povrsina r * γ = -(4 / 3) * π * r ^ 3 * (Hf - T * Sf) + 4 * π * r ^ 2 * γ ∧ (0 < Hf - T * Sf ↔ T < Tm) := by
  refine ⟨prosta_energija _ γ r hr, ?_⟩
  have e : Hf = Tm * Sf := by linarith
  have s : 0 < Sf := by rw [e] at hH; exact (mul_pos_iff_of_pos_left hT).1 hH
  rw [e, ← sub_mul, mul_pos_iff_of_pos_right s, sub_pos]

example := naloga_2_izhodisce 1.77e9 (1.77e9 / 1358) 1358 1122 0.2 1e-9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Odvod in njegovi ničli za r ≥ 0.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-odvod
besedilo: »Odvod izenačimo z nič: $\dfrac{d\,\Delta G}{dr} = -4\pi r^2\,\Delta G_v + 8\pi r\,\gamma = 0$. Rešitev $r = 0$ ni zanimiva, druga je $r_{kr} = \dfrac{2\gamma}{\Delta G_v}$.« -/
theorem naloga_2_odvod (Gv γ r : ℝ) (hG : 0 < Gv) :
    HasDerivAt (dG Gv γ) (-4 * π * r ^ 2 * Gv + 8 * π * r * γ) r ∧ (-4 * π * r ^ 2 * Gv + 8 * π * r * γ = 0 ↔ r = 0 ∨ r = 2 * γ / Gv) := by
  refine ⟨dG_odvod Gv γ r, ?_⟩
  have q := pi_pos.ne'
  rw [show -4 * π * r ^ 2 * Gv + 8 * π * r * γ = 4 * π * (r * (2 * γ - r * Gv)) by ring, mul_eq_zero, or_iff_right (by positivity), mul_eq_zero, eq_div_iff hG.ne',
    sub_eq_zero, eq_comm (a := 2 * γ)]

example := naloga_2_odvod 3.08e8 0.2 1e-9 (by norm_num)

/-- Drugi odvod, njegova vrednost v r_kr, (strogi) maksimum in nestabilnost: levo ΔG narašča, desno pada.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-maksimum
besedilo: »Drugi odvod: $\dfrac{d^2\Delta G}{dr^2} = -8\pi r\,\Delta G_v + 8\pi\gamma$. Pri $r = r_{kr}$ je to $-16\pi\gamma + 8\pi\gamma = -8\pi\gamma < 0$, torej je tam maksimum. Ravnovesje je nestabilno: manjši skupek se raztopi, večji raste.« -/
theorem naloga_2_maksimum (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) :
    (∀ r, HasDerivAt (deriv (dG Gv γ)) (-8 * π * r * Gv + 8 * π * γ) r) ∧ -8 * π * (2 * γ / Gv) * Gv + 8 * π * γ = -16 * π * γ + 8 * π * γ ∧
      -16 * π * γ + 8 * π * γ = -8 * π * γ ∧ -8 * π * γ < 0 ∧ (∀ r, 0 ≤ r → r ≠ 2 * γ / Gv → dG Gv γ r < dG Gv γ (2 * γ / Gv)) ∧
      StrictMonoOn (dG Gv γ) (Icc 0 (2 * γ / Gv)) ∧ StrictAntiOn (dG Gv γ) (Ici (2 * γ / Gv)) := by
  refine ⟨fun r => ?_, by field_simp; ring, by ring, by have := mul_pos pi_pos hγ; linarith, najvecja hG hγ, narasca hG, pada hG hγ⟩
  rw [show deriv (dG Gv γ) = fun r => -4 * π * r ^ 2 * Gv + 8 * π * r * γ from funext fun r => (dG_odvod Gv γ r).deriv]
  have a := ((hasDerivAt_pow 2 r).const_mul (-4 * π)).mul_const Gv
  have b := ((hasDerivAt_id' r).const_mul (8 * π)).mul_const γ
  exact (a.add b).congr_deriv (by rw [show (2 : ℕ) - 1 = 1 from rfl]; push_cast; ring)

example := naloga_2_maksimum 3.08e8 0.2 (by norm_num) (by norm_num)

/-- Vrednost v kritičnem radiju po korakih.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-ovira
besedilo: »Vstavimo $r_{kr}$ v $\Delta G(r)$: $\Delta G_{kr} = -\tfrac{4}{3}\pi\,\dfrac{8\gamma^3}{\Delta G_v^3}\,\Delta G_v + 4\pi\,\dfrac{4\gamma^2}{\Delta G_v^2}\,\gamma = \dfrac{16\pi\gamma^3}{\Delta G_v^2}\left(1 - \dfrac{2}{3}\right) = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2}$.« -/
theorem naloga_2_ovira (Gv γ : ℝ) (hG : 0 < Gv) :
    dG Gv γ (2 * γ / Gv) = -(4 / 3) * π * (8 * γ ^ 3 / Gv ^ 3) * Gv + 4 * π * (4 * γ ^ 2 / Gv ^ 2) * γ ∧
      -(4 / 3) * π * (8 * γ ^ 3 / Gv ^ 3) * Gv + 4 * π * (4 * γ ^ 2 / Gv ^ 2) * γ = 16 * π * γ ^ 3 / Gv ^ 2 * (1 - 2 / 3) ∧
      16 * π * γ ^ 3 / Gv ^ 2 * (1 - 2 / 3) = 16 * π * γ ^ 3 / (3 * Gv ^ 2) := by
  refine ⟨by rw [dG]; ring, by field_simp; ring, by field_simp; ring⟩

example := naloga_2_ovira 3.08e8 0.2 (by norm_num)

/-- Tretjina površinske energije; prostorninski člen je dve tretjini cene površine.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-tretjina
besedilo: »Površinska energija kritične kali je $4\pi r_{kr}^2\,\gamma = \dfrac{16\pi\gamma^3}{\Delta G_v^2}$. Ovira je natanko tretjina te vrednosti: $\Delta G_{kr} = \tfrac{1}{3} \cdot 4\pi r_{kr}^2\,\gamma$. Prostorninski člen torej pri $r_{kr}$ pokrije dve tretjini cene površine.« -/
theorem naloga_2_tretjina (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) :
    povrsina (2 * γ / Gv) * γ = 4 * π * (2 * γ / Gv) ^ 2 * γ ∧ 4 * π * (2 * γ / Gv) ^ 2 * γ = 16 * π * γ ^ 3 / Gv ^ 2 ∧
      dG Gv γ (2 * γ / Gv) = 1 / 3 * (4 * π * (2 * γ / Gv) ^ 2 * γ) ∧ prostornina (2 * γ / Gv) * Gv = 2 / 3 * (povrsina (2 * γ / Gv) * γ) := by
  have p : 0 ≤ 2 * γ / Gv := by positivity
  rw [povrsina_eq p, prostornina_eq p, dG]
  refine ⟨rfl, by field_simp; ring, by field_simp; ring, by field_simp⟩

example := naloga_2_tretjina 3.08e8 0.2 (by norm_num) (by norm_num)

/-- Vstavljena gonilna sila; ΔH_f in ΔS_f sta stalni (enaki pri T_m in pri T_m − ΔT).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-vstavljeno
besedilo: »Z $\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$ dobimo $r_{kr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$ in $\Delta G_{kr} = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2\,\Delta T^2}$. Zveza za $\Delta G_v$ velja ob predpostavki, da sta talilna toplota in talilna entropija blizu tališča konstantni.« -/
theorem naloga_2_vstavljeno (γ Hf Sf Tm dT : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) (h : Hf - Tm * Sf = 0) :
    Hf - (Tm - dT) * Sf = Hf * dT / Tm ∧ 2 * γ / (Hf - (Tm - dT) * Sf) = 2 * γ * Tm / (Hf * dT) ∧
      ovira γ (Hf - (Tm - dT) * Sf) = 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2 * dT ^ 2) := by
  have e := (gonilna_sila Hf Sf Tm dT hT h).1
  rw [e, gv, ovira]
  refine ⟨rfl, by field_simp, by field_simp⟩

example := naloga_2_vstavljeno 0.2 1.77e9 (1.77e9 / 1358) 1358 236 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri ΔT = 0 je ΔG(r) = 4πr²γ, pozitivna in strogo naraščajoča; radij in ovira gresta ob ΔT → 0 v neskončnost.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-2-talisce
besedilo: »Pri tališču je $\Delta T = 0$, zato je $\Delta G_v = 0$. V $\Delta G(r)$ ostane le pozitivni površinski člen, ki z $r$ samo narašča. Radij $r_{kr}$ in ovira $\Delta G_{kr}$ sta neskončna, zato noben skupek ni stabilen.« -/
theorem naloga_2_talisce (γ Hf Tm : ℝ) (hγ : 0 < γ) (hH : 0 < Hf) (hT : 0 < Tm) :
    gv Hf Tm 0 = 0 ∧ (∀ r, dG (gv Hf Tm 0) γ r = 4 * π * r ^ 2 * γ) ∧ (∀ r > 0, 0 < dG (gv Hf Tm 0) γ r) ∧
      (∀ r s, 0 ≤ r → r < s → dG (gv Hf Tm 0) γ r < dG (gv Hf Tm 0) γ s) ∧
      Tendsto (fun dT => 2 * γ / gv Hf Tm dT) (𝓝[>] 0) atTop ∧ Tendsto (fun dT => ovira γ (gv Hf Tm dT)) (𝓝[>] 0) atTop := by
  have t := tocno_pri_talisu γ Hf Tm hγ hH hT
  have q := pi_pos
  have e : ∀ r, dG (gv Hf Tm 0) γ r = 4 * π * r ^ 2 * γ := fun r => by rw [t.1, dG]; ring
  refine ⟨t.1, e, fun r hr => by rw [e]; positivity, t.2.2, t.2.1, ?_⟩
  have f : (fun dT => ovira γ (gv Hf Tm dT)) = fun dT => 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2) * (dT⁻¹) ^ 2 := by
    funext dT; rw [ovira, gv]; field_simp
  rw [f]
  exact ((tendsto_pow_atTop two_ne_zero).comp tendsto_inv_nhdsGT_zero).const_mul_atTop (by positivity)

example := naloga_2_talisce 0.2 1.77e9 1358 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 3 -/

/-- Četrtinski premer podvoji d^(−1/2).
pomozno -/
theorem cetrtina {d : ℝ} (hd : 0 ≤ d) : (d / 4) ^ (-(1 / 2) : ℝ) = 2 * d ^ (-(1 / 2) : ℝ) := by
  rw [potenca (by positivity), potenca hd, Real.sqrt_div hd, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), inv_div, div_eq_mul_inv]

/-- pomozno -/
theorem koren01 : -0.00004 < (0.1 : ℝ) ^ (-(1 / 2) : ℝ) - 3.1623 ∧ (0.1 : ℝ) ^ (-(1 / 2) : ℝ) - 3.1623 < 0.00004 := by
  rw [potenca (by norm_num), ← Real.sqrt_inv]
  exact abs_lt.1 (kor (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Premera v mm in njuni potenci.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-premera
besedilo: »Premera v milimetrih: $d_1 = 0{,}1\,\mathrm{mm}$ in $d_2 = 0{,}025\,\mathrm{mm}$. Ker je $d_2 = d_1/4$, je $d_2^{-1/2} = 2\,d_1^{-1/2}$. Številsko: $d_1^{-1/2} \approx 3{,}162\,\mathrm{mm^{-1/2}}$ in $d_2^{-1/2} \approx 6{,}325\,\mathrm{mm^{-1/2}}$.« -/
theorem naloga_3_premera : (100 : ℝ) / 1000 = 0.1 ∧ (25 : ℝ) / 1000 = 0.025 ∧ (0.025 : ℝ) = 0.1 / 4 ∧ (0.025 : ℝ) ^ (-(1 / 2) : ℝ) = 2 * 0.1 ^ (-(1 / 2) : ℝ) ∧
    |(0.1 : ℝ) ^ (-(1 / 2) : ℝ) - 3.162| < 0.0005 ∧ |(0.025 : ℝ) ^ (-(1 / 2) : ℝ) - 6.325| < 0.0005 := by
  have c := koren01
  have e : (0.025 : ℝ) ^ (-(1 / 2) : ℝ) = 2 * 0.1 ^ (-(1 / 2) : ℝ) := by
    rw [← cetrtina (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, e, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [c.1, c.2]
  · rw [e, abs_lt]; constructor <;> linarith [c.1, c.2]

/-- Meritvi določata oba člena.
pomozno -/
theorem sistem {σ₀ k : ℝ} : (hp σ₀ k 0.1 = 60 ∧ hp σ₀ k 0.025 = 90) ↔ k * 0.1 ^ (-(1 / 2) : ℝ) = 30 ∧ σ₀ = 30 := by
  rw [hp, hp, naloga_3_premera.2.2.2.1]
  constructor
  · rintro ⟨a, b⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; constructor <;> linarith

/-- Enačbi iz obeh meritev in njuna razlika.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-enacbi
besedilo: »Zapišemo enačbi $60 = \sigma_0 + k\,d_1^{-1/2}$ in $90 = \sigma_0 + 2k\,d_1^{-1/2}$. Odštejemo: $k\,d_1^{-1/2} = 30\,\mathrm{MPa}$.« -/
theorem naloga_3_enacbi (σ₀ k : ℝ) (h1 : hp σ₀ k 0.1 = 60) (h2 : hp σ₀ k 0.025 = 90) :
    60 = σ₀ + k * 0.1 ^ (-(1 / 2) : ℝ) ∧ 90 = σ₀ + 2 * k * 0.1 ^ (-(1 / 2) : ℝ) ∧ k * 0.1 ^ (-(1 / 2) : ℝ) = 30 := by
  have a := (sistem.1 ⟨h1, h2⟩)
  refine ⟨by linarith [a.1, a.2], by linarith [a.1, a.2], a.1⟩

/-- pomozno -/
theorem resitev : hp 30 (30 / 0.1 ^ (-(1 / 2) : ℝ)) 0.1 = 60 ∧ hp 30 (30 / 0.1 ^ (-(1 / 2) : ℝ)) 0.025 = 90 := by
  have c := koren01
  exact sistem.2 ⟨div_mul_cancel₀ _ (by linarith [c.1]), rfl⟩

example := naloga_3_enacbi _ _ resitev.1 resitev.2

/-- Konstanta k, natančno iz enačb in z zaokroženo potenco.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-k
besedilo: »$k = \dfrac{30}{3{,}162} \approx 9{,}49\,\mathrm{MPa\,mm^{1/2}}$.« -/
theorem naloga_3_k (σ₀ k : ℝ) (h1 : hp σ₀ k 0.1 = 60) (h2 : hp σ₀ k 0.025 = 90) : |k - 9.49| < 0.005 ∧ |(30 : ℝ) / 3.162 - 9.49| < 0.005 := by
  have a := (sistem.1 ⟨h1, h2⟩).1
  have c := koren01
  have e : k = 30 / 0.1 ^ (-(1 / 2) : ℝ) := by rw [eq_div_iff (by linarith [c.1])]; exact a
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [e]; exact delj (by linarith [c.1]) (by linarith [c.2]) (by linarith [c.1])

example := naloga_3_k _ _ resitev.1 resitev.2

/-- Konstanta σ₀.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-sigma
besedilo: »$\sigma_0 = 60 - 30 = 30\,\mathrm{MPa}$.« -/
theorem naloga_3_sigma (σ₀ k : ℝ) (h1 : hp σ₀ k 0.1 = 60) (h2 : hp σ₀ k 0.025 = 90) : σ₀ = 60 - 30 ∧ σ₀ = 30 := by
  have a := (sistem.1 ⟨h1, h2⟩).2
  constructor <;> linarith

example := naloga_3_sigma _ _ resitev.1 resitev.2

/-- Meja tečenja 120 MPa je dosežena natanko pri d = 0,1/9 mm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-premer
besedilo: »Za $120\,\mathrm{MPa}$ mora biti $k\,d^{-1/2} = 120 - 30 = 90\,\mathrm{MPa}$, to je trikrat več kot pri $d_1$. Zato je $d^{-1/2} = 3\,d_1^{-1/2}$ in $d = \dfrac{d_1}{9} = \dfrac{0{,}1\,\mathrm{mm}}{9} \approx 0{,}0111\,\mathrm{mm}$, to je $11{,}1\,\mu\mathrm{m}$.« -/
theorem naloga_3_premer (σ₀ k d : ℝ) (h1 : hp σ₀ k 0.1 = 60) (h2 : hp σ₀ k 0.025 = 90) (hd : 0 < d) :
    (hp σ₀ k d = 120 ↔ k * d ^ (-(1 / 2) : ℝ) = 90) ∧ (hp σ₀ k d = 120 ↔ d ^ (-(1 / 2) : ℝ) = 3 * 0.1 ^ (-(1 / 2) : ℝ)) ∧ (hp σ₀ k d = 120 ↔ d = 0.1 / 9) ∧
      (90 : ℝ) = 120 - 30 ∧ (90 : ℝ) = 3 * 30 ∧ |(0.1 : ℝ) / 9 - 0.0111| < 0.00005 ∧ |(0.1 : ℝ) / 9 * 1000 - 11.1| < 0.05 := by
  obtain ⟨a, b⟩ := sistem.1 ⟨h1, h2⟩
  have k0 : k ≠ 0 := by rintro rfl; norm_num at a
  have A : hp σ₀ k d = 120 ↔ k * d ^ (-(1 / 2) : ℝ) = 90 := by
    rw [hp, b]; constructor <;> intro h <;> linarith
  have B : k * d ^ (-(1 / 2) : ℝ) = 90 ↔ d ^ (-(1 / 2) : ℝ) = 3 * 0.1 ^ (-(1 / 2) : ℝ) := by
    rw [show (90 : ℝ) = k * (3 * 0.1 ^ (-(1 / 2) : ℝ)) by linear_combination -3 * a]
    exact mul_right_inj' k0
  have C : d ^ (-(1 / 2) : ℝ) = 3 * 0.1 ^ (-(1 / 2) : ℝ) ↔ d = 0.1 / 9 := by
    have e : (3 : ℝ) * 0.1 ^ (-(1 / 2) : ℝ) = (0.1 / 9) ^ (-(1 / 2) : ℝ) := by
      rw [potenca (by norm_num), potenca (by norm_num), Real.sqrt_div (by norm_num), show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), inv_div, div_eq_mul_inv]
    rw [e, potenca hd.le, potenca (by norm_num), inv_inj, Real.sqrt_inj hd.le (by norm_num)]
  exact ⟨A, A.trans B, A.trans (B.trans C), by norm_num, by norm_num, by norm_num [abs_lt], by norm_num [abs_lt]⟩

example := naloga_3_premer _ _ 0.01 resitev.1 resitev.2 (by norm_num)

/-- Izraženo število presečišč in vrednost pri l̄ = 0,1/9 mm.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-presecisca
besedilo: »$\bar{l} = \dfrac{L}{N\,M}$ izrazimo $N = \dfrac{L}{\bar{l}\,M} = \dfrac{100\,\mathrm{mm} \cdot 9}{0{,}1\,\mathrm{mm} \cdot 500} = 18$« -/
theorem naloga_3_presecisca (l L N M : ℝ) (hl : 0 < l) (hN : 0 < N) (hM : 0 < M) :
    (l = L / (N * M) ↔ N = L / (l * M)) ∧ (100 : ℝ) / (0.1 / 9 * 500) = 100 * 9 / (0.1 * 500) ∧ (100 : ℝ) * 9 / (0.1 * 500) = 18 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := naloga_3_presecisca 0.0125 100 40 200 (by norm_num) (by norm_num) (by norm_num)

/-- Četrtinski premer: podvoji se člen kd^(−1/2), celotna meja tečenja pa le pri σ₀ = 0.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-podvojitev
besedilo: »Štirikrat manjši $d$ podvoji le člen $k\,d^{-1/2}$, stalni člen $\sigma_0$ ostane. Pri naših vzorcih meja tečenja zraste s $60$ na $90\,\mathrm{MPa}$, torej za polovico. Podvojila bi se samo pri $\sigma_0 = 0$.« -/
theorem naloga_3_podvojitev (σ₀ k d : ℝ) (hd : 0 < d) :
    k * (d / 4) ^ (-(1 / 2) : ℝ) = 2 * (k * d ^ (-(1 / 2) : ℝ)) ∧ hp σ₀ k (d / 4) = σ₀ + 2 * (k * d ^ (-(1 / 2) : ℝ)) ∧
      (hp σ₀ k (d / 4) = 2 * hp σ₀ k d ↔ σ₀ = 0) ∧ (90 : ℝ) = 60 + 60 / 2 := by
  have e : k * (d / 4) ^ (-(1 / 2) : ℝ) = 2 * (k * d ^ (-(1 / 2) : ℝ)) := by rw [cetrtina hd.le]; ring
  refine ⟨e, by rw [hp, e], ?_, by norm_num⟩
  rw [hp, hp, e]
  constructor <;> intro h <;> linarith

example := naloga_3_podvojitev 30 9.49 0.1 (by norm_num)

/-- Zbrani odgovori: enoličnost σ₀, k, premer za 120 MPa (v μm), število presečišč, meja tečenja pri četrtinskem premeru ni podvojena.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#naloga-3-odgovor
besedilo: »Odgovor: (a) $\sigma_0 = 30\,\mathrm{MPa}$ in $k \approx 9{,}49\,\mathrm{MPa\,mm^{1/2}}$. (b) Potreben premer zrn je približno $11\,\mu\mathrm{m}$. (c) Črta seka $18$ mej. (d) Ne, podvoji se le prispevek mej zrn, ne celotna meja tečenja.« -/
theorem naloga_3_odgovor (σ₀ k d : ℝ) (h1 : hp σ₀ k 0.1 = 60) (h2 : hp σ₀ k 0.025 = 90) (hd : 0 < d) (h3 : hp σ₀ k d = 120) :
    σ₀ = 30 ∧ |k - 9.49| < 0.005 ∧ |d * 1000 - 11| < 0.5 ∧ 100 / (d * 500) = 18 ∧ k * (0.1 / 4) ^ (-(1 / 2) : ℝ) = 2 * (k * 0.1 ^ (-(1 / 2) : ℝ)) ∧
      hp σ₀ k (0.1 / 4) ≠ 2 * hp σ₀ k 0.1 := by
  have a := (naloga_3_premer σ₀ k d h1 h2 hd).2.2.1.1 h3
  have b := (naloga_3_sigma σ₀ k h1 h2).2
  have c := naloga_3_podvojitev σ₀ k 0.1 (by norm_num)
  refine ⟨b, (naloga_3_k σ₀ k h1 h2).1, ?_, ?_, c.1, fun h => ?_⟩
  · rw [a]; norm_num [abs_lt]
  · rw [a]; norm_num
  · have := c.2.2.1.1 h; rw [b] at this; norm_num at this

example := naloga_3_odgovor _ _ (0.1 / 9) resitev.1 resitev.2 (by norm_num) ((naloga_3_premer _ _ _ resitev.1 resitev.2 (by norm_num)).2.2.1.2 rfl)

/-! ## Bolj natančno -/

/-- Gonilna sila g(T) = ΔH_f − TΔS_f s stalnima ΔH_f, ΔS_f in ničlo pri tališču.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#gonilna-sila-izpeljava
besedilo: »Pri tališču je $\Delta G_v = 0$, zato je $\Delta S_f = \Delta H_f / T_m$. Ob predpostavki, da sta $\Delta H_f$ in $\Delta S_f$ blizu tališča konstantna, sledi $\Delta G_v = \Delta H_f (T_m - T)/T_m = \Delta H_f\,\Delta T / T_m$.« -/
theorem gonilna_sila_izpeljava (Hf Sf Tm T : ℝ) (hT : 0 < Tm) :
    (Hf - Tm * Sf = 0 ↔ Sf = Hf / Tm) ∧ (Hf - Tm * Sf = 0 → Hf - T * Sf = Hf * (Tm - T) / Tm) := by
  refine ⟨?_, fun h => ?_⟩
  · rw [eq_div_iff hT.ne']; constructor <;> intro h <;> linarith
  · rw [eq_div_iff hT.ne']; linear_combination T * h

example := (gonilna_sila_izpeljava 1.77e9 (1.77e9 / 1358) 1358 1122 (by norm_num)).2 (by norm_num)

/-- Ničla odvoda za r > 0, višina vrha in vstavljena gonilna sila.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#vrh-krivulje
besedilo: »Iz $\dfrac{d\,\Delta G}{dr} = -4\pi r^2\,\Delta G_v + 8\pi r\,\gamma = 0$ sledi $r_{kr} = 2\gamma/\Delta G_v$. Ko ga vstavimo v $\Delta G(r)$, dobimo $\Delta G_{kr} = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2} = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2\,\Delta T^2}$.« -/
theorem vrh_krivulje (γ Hf Tm dT r : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) (hr : 0 < r) :
    HasDerivAt (dG (gv Hf Tm dT) γ) (-4 * π * r ^ 2 * gv Hf Tm dT + 8 * π * r * γ) r ∧
      (-4 * π * r ^ 2 * gv Hf Tm dT + 8 * π * r * γ = 0 ↔ r = 2 * γ / gv Hf Tm dT) ∧
      dG (gv Hf Tm dT) γ (2 * γ / gv Hf Tm dT) = 16 * π * γ ^ 3 / (3 * gv Hf Tm dT ^ 2) ∧
      16 * π * γ ^ 3 / (3 * gv Hf Tm dT ^ 2) = 16 * π * γ ^ 3 * Tm ^ 2 / (3 * Hf ^ 2 * dT ^ 2) := by
  have g := gv_poz hH hT hd
  refine ⟨dG_odvod _ γ r, ?_, vrh γ g, by rw [gv]; field_simp⟩
  rw [(naloga_2_odvod _ γ r g).2, or_iff_right hr.ne']

example := vrh_krivulje 0.2 1.77e9 1358 236 1e-9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Baker pri T = 1358 − 236 = 1122 K; Boltzmannova konstanta je 1,380649·10⁻²³ J/K (lekcija jo navede zaokroženo, 1,381·10⁻²³ J/K; meja velja za obe vrednosti).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#boltzmannov-eksponent
besedilo: »Za baker pri $\Delta T = 236\,\mathrm{K}$ je $\Delta G_{kr}/k_B T \approx 91$.« -/
theorem boltzmannov_eksponent : |ovira 0.2 (gv 1.77e9 1358 236) / (1.380649e-23 * (1358 - 236)) - 91| < 0.5 ∧ |ovira 0.2 (gv 1.77e9 1358 236) / (1.381e-23 * (1358 - 236)) - 91| < 0.5 := by
  have := pi_meji
  have o := abs_lt.1 (show |ovira 0.2 (gv 1.77e9 1358 236) - 1.4167e-18| < 0.0002e-18 by
    refine delj (by norm_num [gv]) ?_ ?_ <;> norm_num [gv] <;> linarith)
  constructor <;> exact delj (by norm_num) (by linarith [o.1]) (by linarith [o.2])

/-- Delež S(θ) za prostornino in (ob Youngovi enačbi) za oviro; S(180°) = 1 in S(θ) → 0, ko gre θ → 0.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kapica-delez
besedilo: »Prostornina kapice je le delež $S(\theta)$ prostornine krogle, enak delež velja za oviro. Mejna primera: pri $\theta = 180^\circ$ je $S = 1$ (podlaga ne pomaga), pri $\theta \to 0$ gre $S \to 0$« -/
theorem kapica_delez (Gv γ a b θ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) (young : b = a + γ * cos θ) (h0 : 0 < θ) (h1 : θ ≤ π) :
    (∀ r > 0, kapV r (r * (1 - cos θ)) = oblika θ * prostornina r) ∧ IsGreatest (dGhet Gv γ a b θ '' Ici 0) (oblika θ * ovira γ Gv) ∧
      oblika π = 1 ∧ Tendsto oblika (𝓝 0) (𝓝 0) := by
  refine ⟨fun r hr => ?_, (heterogena_ovira Gv γ a b θ hG hγ young h0 h1).1, by rw [oblika, cos_pi]; norm_num, ?_⟩
  · have p : prostornina r ≠ 0 := by rw [prostornina_eq (le_of_lt hr)]; have := pi_pos; have : r ≠ 0 := ne_of_gt hr; positivity
    exact (div_eq_iff p).1 (faktor_oblike r θ hr)
  · have c : Continuous oblika := by unfold oblika; fun_prop
    simpa [oblika] using c.tendsto 0

example := kapica_delez 3.01e8 0.204 1 _ 1 (by norm_num) (by norm_num) rfl (by norm_num) (by linarith [pi_gt_three])

/-! ## Preveri se -/

/-- Nad kritičnim radijem je odvod negativen, pod njim pozitiven.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kviz-nad-kriticnim
besedilo: »To velja za skupke z $r < r_{kr}$. Nad $r_{kr}$ rast zmanjšuje $\Delta G$.« -/
theorem kviz_nad_kriticnim (Gv γ r : ℝ) (hG : 0 < Gv) (hr : 0 < r) :
    (0 < deriv (dG Gv γ) r ↔ r < 2 * γ / Gv) ∧ (deriv (dG Gv γ) r < 0 ↔ 2 * γ / Gv < r) := ⟨(predznak hG hr).1, (predznak hG hr).2.1⟩

example := kviz_nad_kriticnim 1.491e8 0.093 2e-9 (by norm_num) (by norm_num)

/-- Desno od r_kr je ΔG(r) strogo padajoča.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kviz-pada
besedilo: »Za $r > r_{kr}$ krivulja $\Delta G(r)$ pada, zato je rast energijsko ugodna: skupek je stabilna kal.« -/
theorem kviz_pada (Gv γ : ℝ) (hG : 0 < Gv) (hγ : 0 < γ) : ∀ r s, 2 * γ / Gv < r → r < s → dG Gv γ s < dG Gv γ r :=
  fun _ _ h hs => pada hG hγ (mem_Ici.2 h.le) (mem_Ici.2 (h.le.trans hs.le)) hs

example := kviz_pada 1.491e8 0.093 (by norm_num) (by norm_num) 2e-9 3e-9 (by norm_num) (by norm_num)

/-- Dvakratna podhladitev prepolovi kritični radij; z 2 nm pri 100 K na 1 nm pri 200 K (za vsako kovino).
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kviz-dvakratna
besedilo: »$r_{kr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$ je obratno sorazmeren z $\Delta T$: dvakrat večja podhladitev da pol manjši radij.« -/
theorem kviz_dvakratna (γ Hf Tm dT : ℝ) (hH : 0 < Hf) (hT : 0 < Tm) (hd : 0 < dT) :
    2 * γ / gv Hf Tm dT = 2 * γ * Tm / (Hf * dT) ∧ 2 * γ / gv Hf Tm (2 * dT) = 2 * γ / gv Hf Tm dT / 2 ∧
      (2 * γ / gv Hf Tm 100 = 2 → 2 * γ / gv Hf Tm 200 = 1) := by
  have k : ∀ x > 0, 2 * γ / gv Hf Tm (2 * x) = 2 * γ / gv Hf Tm x / 2 := fun x hx => by
    have : x ≠ 0 := ne_of_gt hx
    rw [gv, gv]; field_simp
  refine ⟨by rw [gv]; field_simp, k dT hd, fun h => ?_⟩
  have := k 100 (by norm_num)
  rw [h] at this; norm_num at this ⊢; exact this

example := (kviz_dvakratna 100 1 1 5 (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num [gv])

/-- Povprečna dolžina 20 odsekov na črti 50 mm pri povečavi 100.
trditev: UNI-UMFS-MAT1/strjevanje-kovin#kviz-odsek
besedilo: »$\bar{l} = \dfrac{50\,\mathrm{mm}}{20 \cdot 100} = 0{,}025\,\mathrm{mm} = 25\,\mu\mathrm{m}$.« -/
theorem kviz_odsek (l : Fin 20 → ℝ) (h : ∑ i, l i = 50 / 100) : (∑ i, l i) / 20 = 50 / (20 * 100) ∧ (50 : ℝ) / (20 * 100) = 0.025 ∧ (0.025 : ℝ) * 1000 = 25 := by
  have := linijska_presecisca 50 100 20 l h
  exact ⟨by simpa using this, by norm_num, by norm_num⟩

example := kviz_odsek (fun _ => 0.025) (by simp; norm_num)

end Evklid.Lekcije.UNI_UMFS_MAT1.StrjevanjeKovin
