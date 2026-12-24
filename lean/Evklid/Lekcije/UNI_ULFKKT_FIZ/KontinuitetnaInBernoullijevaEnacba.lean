/-
vir: content/lessons/UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba.md
sha256: 214108e91e3f00c7d741ae5e0ce3b5af549c239b187dce097f6ecc0d8904118d
Model: količine so realna števila v osnovnih enotah SI. Navpična os z kaže navzgor. Mirujoča tekočina (`Miruje`) je ravnovesje sil na vsak vodoraven sloj med z₁ in z₂ pod
gladino H (tlaka na spodnji in zgornji ploskvi, teža sloja kot integral gostote); hidrostatski tlak, Pascalov zakon in vzgon so iz njega izpeljani. Vzgon je
navpična rezultanta tlaka na spodnjo in zgornjo ploskev telesa, ki je navpično med ploskvama u in w nad osnovo A. Kontinuiteta je ohranitev mase med presekoma,
Bernoullijeva enačba (`Bern`) je izpeljana dvakrat: iz izreka o kinetični energiji za premaknjeno prostornino in iz Eulerjeve enačbe vzdolž gibanja delca. »≈« so meje na zapisana mesta,
tudi za račune z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: definiciji tlaka in gostote z enotami, vodoravna rezultanta tlaka na telo splošne oblike, da so tok, tekočina in rezervoar iz naloge res idealni in stacionarni
(predpostavke izrekov), splošna kontinuitetna enačba v diferencialni obliki, Reynoldsovo število, dinamični vzgon na krilu, merjenje pretoka v industriji, vodna črpalka, risba,
besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.KontinuitetnaInBernoullijevaEnacba

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith

/-- Funkcija z odvodom 0 je stalna.
pomozno -/
theorem stalna {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℝ → E} (h : ∀ t, HasDerivAt f 0 t) (t u : ℝ) : f t = f u :=
  is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => (h s).deriv) t u

/-- Prostor. -/
abbrev E := EuclideanSpace ℝ (Fin 3)

/-- Tekočina z gostoto ρ(z) miruje v homogenem težnem polju g pod gladino na višini H: za vsak vodoraven sloj med z₁ in z₂ s ploščino S je vsota navpičnih sil nič. -/
def Miruje (g : ℝ) (ρ p : ℝ → ℝ) (H : ℝ) : Prop :=
  ∀ S z₁ z₂ : ℝ, 0 < S → z₁ ≤ z₂ → z₂ ≤ H → p z₁ * S - p z₂ * S - g * S * ∫ z in z₁..z₂, ρ z = 0

/-- Stalna gostota: ravnovesje vseh slojev je enakovredno linearnemu tlaku.
pomozno -/
theorem hidro {g ρ H : ℝ} {p : ℝ → ℝ} : Miruje g (fun _ => ρ) p H ↔ ∀ h, 0 ≤ h → p (H - h) = p H + ρ * g * h := by
  constructor
  · intro m h hh
    have := m 1 (H - h) H one_pos (by linarith) le_rfl
    rw [intervalIntegral.integral_const, smul_eq_mul] at this
    linarith
  · intro m S a b hS ab bH
    have h1 := m (H - a) (by linarith)
    have h2 := m (H - b) (by linarith)
    rw [sub_sub_cancel] at h1 h2
    rw [intervalIntegral.integral_const, smul_eq_mul, h1, h2]; ring

/-- pomozno -/
theorem mirna (g ρ p₀ H : ℝ) : Miruje g (fun _ => ρ) (fun z => p₀ + ρ * g * (H - z)) H := hidro.2 fun h _ => by simp

/-- Spremenljiva gostota: iz ravnovesja slojev sledi dp/dz = −ρg.
pomozno -/
theorem sloj {g H : ℝ} {ρ p : ℝ → ℝ} (hρ : Continuous ρ) (m : Miruje g ρ p H) (z : ℝ) (hz : z < H) : HasDerivAt p (-(ρ z * g)) z := by
  have d := ((intervalIntegral.integral_hasDerivAt_right (hρ.intervalIntegrable H z) hρ.stronglyMeasurable.stronglyMeasurableAtFilter
    hρ.continuousAt).const_mul g).const_sub (p H)
  refine (d.congr_deriv (by ring)).congr_of_eventuallyEq ?_
  filter_upwards [Iio_mem_nhds hz] with y hy
  have := m 1 y H one_pos (le_of_lt hy) le_rfl
  rw [intervalIntegral.integral_symm y H]
  linarith

/-- Okrogel presek s premerom d. -/
noncomputable def presek (d : ℝ) : ℝ := π * d ^ 2 / 4

/-- Kontinuitetna enačba za nestisljivo tekočino v okrogli cevi. -/
def Kont (d₁ v₁ d₂ v₂ : ℝ) : Prop := presek d₁ * v₁ = presek d₂ * v₂

/-- pomozno -/
theorem kont {d₁ v₁ d₂ v₂ : ℝ} (h : d₂ ≠ 0) : Kont d₁ v₁ d₂ v₂ ↔ v₂ = v₁ * (d₁ / d₂) ^ 2 := by
  have hp := pi_pos.ne'
  rw [Kont, presek, presek]
  constructor
  · intro e; field_simp at e ⊢; linarith
  · rintro rfl; field_simp

/-- Bernoullijeva enačba med točkama 1 in 2. -/
def Bern (ρ g p₁ v₁ z₁ p₂ v₂ z₂ : ℝ) : Prop := p₁ + 1 / 2 * ρ * v₁ ^ 2 + ρ * g * z₁ = p₂ + 1 / 2 * ρ * v₂ ^ 2 + ρ * g * z₂

/-- Izrek o kinetični energiji za tekočino v tokovni cevi v času dt: skozi oba preseka se premakne prostornina dV = S₁v₁dt = S₂v₂dt > 0; W je (zaradi stacionarnosti nespremenjena)
kinetična energija tekočine med presekoma. Delo tlačnih sil in teže je sprememba kinetične energije. -/
structure Tok (ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W : ℝ) : Prop where
  pozitivna : 0 < dV
  prva : dV = S₁ * v₁ * dt
  druga : dV = S₂ * v₂ * dt
  energija : p₁ * S₁ * (v₁ * dt) - p₂ * S₂ * (v₂ * dt) - ρ * dV * g * (z₂ - z₁) = (W + 1 / 2 * (ρ * dV) * v₂ ^ 2) - (W + 1 / 2 * (ρ * dV) * v₁ ^ 2)

/-- pomozno -/
theorem tok_bern {ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W : ℝ} (h : Tok ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W) : Bern ρ g p₁ v₁ z₁ p₂ v₂ z₂ := by
  have e := h.energija
  have a : p₁ * S₁ * (v₁ * dt) = p₁ * dV := by rw [h.prva]; ring
  have b : p₂ * S₂ * (v₂ * dt) = p₂ * dV := by rw [h.druga]; ring
  rw [a, b] at e
  rw [Bern]
  refine mul_right_cancel₀ h.pozitivna.ne' ?_
  linear_combination e

/-- Zgled: zožitev na polovični presek 6 m više.
pomozno -/
theorem tok_zgled : Tok 1000 9.81 2 300000 1 0 1 (300000 - 1500 - 58860) 2 6 1 2 7 := by constructor <;> norm_num

/-- Torricellijeva hitrost iz Bernoullijeve enačbe z mirujočo gladino in nadtlakom D na gladini.
pomozno -/
theorem izteka {ρ g p₀ D h v : ℝ} (hρ : 0 < ρ) (hv : 0 ≤ v) (h0 : 0 ≤ 2 * g * h + 2 * D / ρ) : Bern ρ g (p₀ + D) 0 h p₀ v 0 ↔ v = √(2 * g * h + 2 * D / ρ) := by
  rw [eq_comm (a := v), Real.sqrt_eq_iff_eq_sq h0 hv, Bern]
  constructor
  · intro e; field_simp; linarith
  · intro e; field_simp at e; linarith

/-- pomozno -/
theorem torr {ρ g p₀ h v : ℝ} (hρ : 0 < ρ) (hv : 0 ≤ v) (h0 : 0 ≤ g * h) : Bern ρ g p₀ 0 h p₀ v 0 ↔ v = √(2 * g * h) := by
  have := izteka (g := g) (h := h) (p₀ := p₀) (D := 0) hρ hv (by rw [mul_zero, zero_div]; nlinarith)
  simpa using this

/-! ## Razlaga: tekočina v mirovanju -/

/-- Izrek o hidrostatskem tlaku iz ravnovesja slojev.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#hidrostatski-tlak
besedilo: »Naj bo tekočina nestisljiva (gostota $\rho$ povsod enaka) in naj miruje v homogenem težnem polju $g$. Potem je tlak na globini $h$ pod gladino, na kateri je tlak $p_0$,  $$p(h) = p_0 + \rho g h.$$« -/
theorem hidrostatski_tlak {g ρ H p₀ : ℝ} {p : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (h0 : p H = p₀) (h : ℝ) (hh : 0 ≤ h) : p (H - h) = p₀ + ρ * g * h := by
  rw [hidro.1 m h hh, h0]

example := hidrostatski_tlak (mirna 9.81 1000 100000 5) rfl 3 (by norm_num)

/-- Izrek, zapisan na gladini z = H s tlakom p₀; velja tudi obrat: linearni tlak uravnoteži vse sloje.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#hidrostatski-obrazec
besedilo: »$$p(h) = p_0 + \rho g h.$$« -/
theorem hidrostatski_obrazec {g ρ H p₀ : ℝ} {p : ℝ → ℝ} (h0 : p H = p₀) :
    Miruje g (fun _ => ρ) p H ↔ ∀ h, 0 ≤ h → p (H - h) = p₀ + ρ * g * h := by rw [hidro, h0]

example := hidrostatski_obrazec (g := 9.81) (ρ := 1000) (H := 5) (p := fun z => 100000 + 1000 * 9.81 * (5 - z)) rfl

/-- Izpeljava: ravnovesje sloja, odvod tlaka, razlika tlakov ter odvisnost le od globine (dve posodi z različnima gladinama).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#hidrostatska-izpeljava
besedilo: »tanek vodoraven sloj s ploščino $S$ in debelino $\mathrm{d}z$ ($z$ narašča navzgor) miruje, zato je vsota navpičnih sil nič: $p(z)S - p(z + \mathrm{d}z)S - \rho g S\,\mathrm{d}z = 0$, torej $\mathrm{d}p/\mathrm{d}z = -\rho g$. Ker je $\rho$ stalna, integracija od gladine do globine $h$ da $p - p_0 = \rho g h$. Tlak je odvisen le od globine, ne od oblike posode« -/
theorem hidrostatska_izpeljava {g ρ H K : ℝ} {p q : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (n : Miruje g (fun _ => ρ) q K) (h0 : p H = q K) :
    (∀ S z d : ℝ, 0 < S → 0 ≤ d → z + d ≤ H → p z * S - p (z + d) * S - ρ * g * S * d = 0) ∧ (∀ z < H, HasDerivAt p (-ρ * g) z) ∧
      ∀ h, 0 ≤ h → p (H - h) - p H = ρ * g * h ∧ p (H - h) = q (K - h) := by
  refine ⟨fun S z d hS hd hz => ?_, fun z hz => (sloj continuous_const m z hz).congr_deriv (by ring), fun h hh => ?_⟩
  · have := m S z (z + d) hS (by linarith) hz
    rw [intervalIntegral.integral_const, smul_eq_mul] at this
    linarith
  · rw [hidro.1 m h hh, hidro.1 n h hh, h0]; exact ⟨by ring, rfl⟩

example := hidrostatska_izpeljava (mirna 9.81 1000 100000 5) (mirna 9.81 1000 100000 12) (by norm_num)

/-- Pascalov zakon: p in p' sta tlaka v isti tekočini pred spremembo in po njej; v točki a se je povečal za D. Bata sta na poljubnih višinah z₁, z₂,
sili F₁, F₂ sta povečanji sil na bata.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#pascalov-zakon
besedilo: »Naj nestisljiva tekočina v zaprti posodi miruje. Če tlak na enem mestu povečamo za $\Delta p$, se za enak $\Delta p$ poveča tlak v vsaki točki tekočine in na stenah posode. To sledi iz izreka 2: razlika tlakov med točkama je $\rho g$ krat višinska razlika in se ne spremeni, ko spremenimo $p_0$. Na tem temeljijo hidravlične stiskalnice in zavore: pri ploščinah batov $S_1$ in $S_2$ je $F_2 = F_1 S_2/S_1$« -/
theorem pascalov_zakon {g ρ H D a : ℝ} {p p' : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (m' : Miruje g (fun _ => ρ) p' H) (ha : a ≤ H) (hD : p' a = p a + D) :
    (∀ z ≤ H, p' z = p z + D) ∧ (∀ z₁ ≤ H, ∀ z₂ ≤ H, p z₁ - p z₂ = ρ * g * (z₂ - z₁)) ∧
      ∀ z₁ ≤ H, ∀ z₂ ≤ H, ∀ S₁ S₂ F₁ F₂ : ℝ, 0 < S₁ → F₁ = (p' z₁ - p z₁) * S₁ → F₂ = (p' z₂ - p z₂) * S₂ → F₂ = F₁ * S₂ / S₁ := by
  have k : ∀ q : ℝ → ℝ, Miruje g (fun _ => ρ) q H → ∀ z ≤ H, q z = q H + ρ * g * (H - z) := fun q hq z hz => by
    have := hidro.1 hq (H - z) (by linarith); rwa [sub_sub_cancel] at this
  have e : ∀ z ≤ H, p' z = p z + D := fun z hz => by
    have h1 := k p m z hz; have h2 := k p' m' z hz; have h3 := k p m a ha; have h4 := k p' m' a ha
    linarith
  refine ⟨e, fun z₁ h1 z₂ h2 => by rw [k p m z₁ h1, k p m z₂ h2]; ring, ?_⟩
  rintro z₁ h1 z₂ h2 S₁ S₂ F₁ F₂ hS rfl rfl
  rw [e z₁ h1, e z₂ h2]; field_simp; ring

example := pascalov_zakon (D := 50) (a := 2) (mirna 9.81 1000 100000 5) (mirna 9.81 1000 100050 5) (by norm_num) (by norm_num)

/-- Hidravlična stiskalnica s 50-krat večjo ploščino.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#stiskalnica
besedilo: »veliki bat ima $50$-krat večjo ploščino od malega, na malega pritisneš s $100\,\mathrm{N}$. Kolikšna je sila velikega bata? *($5000\,\mathrm{N}$.)*« -/
theorem stiskalnica {g ρ H D a : ℝ} {p p' : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (m' : Miruje g (fun _ => ρ) p' H) (ha : a ≤ H) (hD : p' a = p a + D)
    (S : ℝ) (hS : 0 < S) (z₁ z₂ : ℝ) (h1 : z₁ ≤ H) (h2 : z₂ ≤ H) (hF : 100 = (p' z₁ - p z₁) * S) : (p' z₂ - p z₂) * (50 * S) = 5000 := by
  rw [(pascalov_zakon m m' ha hD).2.2 z₁ h1 z₂ h2 S (50 * S) 100 _ hS hF rfl]; field_simp; norm_num

example := stiskalnica (D := 50) (a := 2) (mirna 9.81 1000 100000 5) (mirna 9.81 1000 100050 5) (by norm_num) (by norm_num) 2 (by norm_num) 1 3 (by norm_num)
  (by norm_num) (by norm_num)

/-- Arhimedov zakon za telo med ploskvama u ≤ w nad (merljivo, omejeno veliko) osnovo A. Tlak je do gladine H hidrostatski, nad njo p₀.
Navpična rezultanta tlačnih sil (tlak na spodnjo minus tlak na zgornjo ploskev) je ρ g krat prostornina dela telesa pod gladino.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#arhimedov-zakon
besedilo: »$$F_{vz} = \rho_{\text{tek}}\,g\,V_{\text{pot}}.$$« -/
theorem arhimedov_zakon {g ρ H p₀ : ℝ} {p : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (hz : ∀ z, H ≤ z → p z = p₀) (A : Set (ℝ × ℝ)) (hA : MeasurableSet A)
    (hA' : volume A ≠ ⊤) (u w : ℝ × ℝ → ℝ) (hu : IntegrableOn u A) (hw : IntegrableOn w A) (huw : ∀ q ∈ A, u q ≤ w q) :
    ∫ q in A, (p (u q) - p (w q)) = ρ * g * (volume (regionBetween u w A ∩ {x | x.2 < H})).toReal := by
  have e : regionBetween u w A ∩ {x | x.2 < H} = regionBetween (fun q => min (u q) H) (fun q => min (w q) H) A := by
    ext ⟨q, z⟩
    simp only [regionBetween, mem_inter_iff, Set.mem_ofPred_eq, mem_Ioo, lt_min_iff, min_lt_iff]
    constructor
    · rintro ⟨⟨a, b, c⟩, d⟩; exact ⟨a, Or.inl b, c, d⟩
    · rintro ⟨a, b, c, d⟩; exact ⟨⟨a, b.resolve_right (by linarith), c⟩, d⟩
  have hc : IntegrableOn (fun _ : ℝ × ℝ => H) A := integrableOn_const hA'
  have hu' : IntegrableOn (fun q => min (u q) H) A := hu.inf hc
  have hw' : IntegrableOn (fun q => min (w q) H) A := hw.inf hc
  have hle : ∀ q ∈ A, min (u q) H ≤ min (w q) H := fun q hq => min_le_min_right _ (huw q hq)
  have hp : ∀ z, p z = p₀ + ρ * g * (H - min z H) := fun z => by
    rcases le_total z H with h | h
    · have := hidro.1 m (H - z) (by linarith)
      rw [sub_sub_cancel, hz H le_rfl] at this
      rw [min_eq_left h, this]
    · rw [min_eq_right h, hz z h]; ring
  have kv : volume (regionBetween (fun q => min (u q) H) (fun q => min (w q) H) A) = _ := volume_regionBetween_eq_integral hu' hw' hA hle
  have h0 : 0 ≤ ∫ q in A, ((fun q => min (w q) H) - fun q => min (u q) H) q := setIntegral_nonneg hA fun q hq => sub_nonneg.2 (hle q hq)
  rw [e, kv, ENNReal.toReal_ofReal h0, ← integral_const_mul]
  refine setIntegral_congr_fun hA fun q _ => ?_
  simp only [hp, Pi.sub_apply]; ring

/-- Tlak v vodi z gladino 1/2, nad njo zrak.
pomozno -/
theorem zrak : Miruje 9.81 (fun _ => 1000) (fun z => 100000 + 1000 * 9.81 * (1 / 2 - min z (1 / 2))) (1 / 2) :=
  hidro.2 fun h hh => by simp only [min_self]; rw [min_eq_left (by linarith)]; ring

/-- Zgled: kocka z robom 1, dno na višini 0, gladina na 1/2.
pomozno -/
theorem arhimedov_zakon_izpolnljivo : ∫ _ in Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, ((100000 + 1000 * 9.81 * (1 / 2 - min 0 (1 / 2)) : ℝ) - (100000 + 1000 * 9.81 * (1 / 2 - min 1 (1 / 2)))) =
    1000 * 9.81 * (volume (regionBetween (fun _ => 0) (fun _ => 1) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ∩ {x | x.2 < 1 / 2})).toReal :=
  arhimedov_zakon zrak (p₀ := 100000) (fun z hz => by rw [min_eq_right hz]; ring) (Icc 0 1 ×ˢ Icc 0 1) (measurableSet_Icc.prod measurableSet_Icc)
      ((isCompact_Icc.prod isCompact_Icc).measure_lt_top.ne) (fun _ => 0) (fun _ => 1)
      (integrableOn_const (isCompact_Icc.prod isCompact_Icc).measure_lt_top.ne) (integrableOn_const (isCompact_Icc.prod isCompact_Icc).measure_lt_top.ne) (by simp)

/-- Valj med z in z + a pod gladino ter plavanje: ravnovesje vzgona in teže s potopljeno prostornino med 0 in V obstaja (pri manjši gostoti telesa) natanko pri deležu ρₜ/ρ,
telo večje gostote pa je tudi povsem potopljeno težje od vzgona.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#valj-in-plavanje
besedilo: »Za navpičen valj s presekom $S$ in višino $a$: $F_{vz} = (p_{\text{spodaj}} - p_{\text{zgoraj}})S = \rho_{\text{tek}} g a S$. Telo plava, če je njegova povprečna gostota manjša od gostote tekočine; takrat je potopljeni delež prostornine enak $\rho_{\text{telo}}/\rho_{\text{tek}}$.« -/
theorem valj_in_plavanje {g ρ H : ℝ} {p : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (hg : 0 < g) (hρ : 0 < ρ) :
    (∀ S z a, 0 ≤ a → z + a ≤ H → (p z - p (z + a)) * S = ρ * g * a * S) ∧
      ∀ ρt V, 0 < ρt → 0 < V → (ρt < ρ → ∀ Vp, (0 < Vp ∧ Vp < V ∧ ρ * g * Vp = ρt * V * g ↔ Vp / V = ρt / ρ)) ∧
        (ρ < ρt → ∀ Vp, Vp ≤ V → ρ * g * Vp < ρt * V * g) := by
  have k : ∀ z ≤ H, p z = p H + ρ * g * (H - z) := fun z hz => by
    have := hidro.1 m (H - z) (by linarith); rwa [sub_sub_cancel] at this
  refine ⟨fun S z a ha hz => by rw [k z (by linarith), k (z + a) hz]; ring, fun ρt V ht hV => ⟨fun hlt Vp => ?_, fun hlt Vp hVp => ?_⟩⟩
  · rw [div_eq_div_iff hV.ne' hρ.ne']
    constructor
    · rintro ⟨-, -, e⟩; exact mul_right_cancel₀ hg.ne' (by linarith)
    · intro e
      refine ⟨by_contra fun h => ?_, by_contra fun h => ?_, by linear_combination g * e⟩
      · nlinarith [mul_pos ht hV]
      · nlinarith
  · have : ρ * Vp < ρt * V := by nlinarith
    nlinarith

example := valj_in_plavanje (mirna 9.81 1000 100000 5) (by norm_num) (by norm_num)

/-! ## Razlaga: tekočina v toku -/

/-- Skozi presek S se v času potisne prostornina S x(t), kjer je x pot tekočine s hitrostjo v.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#pretok
besedilo: »**Prostorninski pretok** je prostornina, ki v enoti časa steče skozi presek: $\Phi_V = \mathrm{d}V/\mathrm{d}t = Sv$ (enota $\mathrm{m^3/s}$), masni pretok pa $\Phi_m = \rho S v$« -/
theorem pretok (S ρ v t : ℝ) (x : ℝ → ℝ) (h : HasDerivAt x v t) : deriv (fun s => S * x s) t = S * v ∧ deriv (fun s => ρ * (S * x s)) t = ρ * S * v :=
  ⟨(h.const_mul S).deriv, by rw [((h.const_mul S).const_mul ρ).deriv]; ring⟩

example := pretok 2 1000 3 1 (fun t => 3 * t) (by simpa using (hasDerivAt_id' (1 : ℝ)).const_mul 3)

/-- Kontinuitetna enačba: masa M(t) med presekoma se spreminja le zaradi vtoka skozi presek 1 in iztoka skozi presek 2 (ohranitev mase); tok je stacionaren natanko tedaj,
ko sta masna pretoka enaka.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kontinuiteta
besedilo: »Naj bo tok stacionaren. Potem je masni pretok skozi vsak presek tokovne cevi enak:  $$\rho_1 S_1 v_1 = \rho_2 S_2 v_2, \qquad \text{za nestisljivo tekočino } S_1v_1 = S_2v_2.$$« -/
theorem kontinuiteta (ρ₁ S₁ v₁ ρ₂ S₂ v₂ : ℝ) (M : ℝ → ℝ) (h : ∀ t, HasDerivAt M (ρ₁ * S₁ * v₁ - ρ₂ * S₂ * v₂) t) :
    ((∀ t, M t = M 0) ↔ ρ₁ * S₁ * v₁ = ρ₂ * S₂ * v₂) ∧ ((∀ t, M t = M 0) → ρ₁ = ρ₂ → ρ₁ ≠ 0 → S₁ * v₁ = S₂ * v₂) := by
  have a : (∀ t, M t = M 0) ↔ ρ₁ * S₁ * v₁ = ρ₂ * S₂ * v₂ := by
    constructor
    · intro c
      have hc : M = fun _ => M 0 := funext c
      have := (h 0).unique (by rw [hc]; exact hasDerivAt_const 0 _)
      linarith
    · intro e t
      exact stalna (fun s => by have := h s; rwa [e, sub_self] at this) t 0
  refine ⟨a, fun c e h0 => ?_⟩
  have := a.1 c
  subst e
  exact mul_left_cancel₀ h0 (by linarith)

example := kontinuiteta 1000 2 3 1000 1 6 (fun _ => 7) (fun t => by norm_num; exact hasDerivAt_const t _)

/-- Kontinuitetni enačbi (masna oblika in oblika za nestisljivo tekočino) v času dt: masi, ki vstopita in izstopita, sta enaki.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kontinuitetna-enacba
besedilo: »$$\rho_1 S_1 v_1 = \rho_2 S_2 v_2, \qquad \text{za nestisljivo tekočino } S_1v_1 = S_2v_2.$$« -/
theorem kontinuitetna_enacba (ρ₁ S₁ v₁ ρ₂ S₂ v₂ dt : ℝ) (hdt : dt ≠ 0) (h : ρ₁ * S₁ * (v₁ * dt) = ρ₂ * S₂ * (v₂ * dt)) :
    ρ₁ * S₁ * v₁ = ρ₂ * S₂ * v₂ ∧ (ρ₁ = ρ₂ → ρ₁ ≠ 0 → S₁ * v₁ = S₂ * v₂) := by
  have a : ρ₁ * S₁ * v₁ = ρ₂ * S₂ * v₂ := mul_right_cancel₀ hdt (by linarith)
  exact ⟨a, fun e h0 => by subst e; exact mul_left_cancel₀ h0 (by linarith)⟩

example := kontinuitetna_enacba 1000 2 3 1000 1 6 0.1 (by norm_num) (by norm_num)

/-- Zožitev pospeši tok, hitrost gre z obratnim kvadratom premera; razvejanje: ob stalni masi v razvejišču je pretok v glavni cevi vsota pretokov v vejah.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#zozitev
besedilo: »Kjer se cev zoži, se tok pospeši. Pri okroglem preseku je $S = \pi d^2/4$, zato je hitrost obratno sorazmerna s **kvadratom** premera. Če se cev razveja, je pretok v glavni cevi enak vsoti pretokov v vejah.« -/
theorem zozitev (d₁ v₁ d₂ v₂ : ℝ) (h1 : 0 < d₁) (h2 : 0 < d₂) (hv : 0 < v₁) (h : Kont d₁ v₁ d₂ v₂) :
    (presek d₂ < presek d₁ → v₁ < v₂) ∧ v₁ * d₁ ^ 2 = v₂ * d₂ ^ 2 ∧
      ∀ (n : ℕ) (Φ ρ : ℝ) (F : Fin n → ℝ) (M : ℝ → ℝ), 0 < ρ → (∀ t, HasDerivAt M (ρ * Φ - ∑ i, ρ * F i) t) → (∀ t, M t = M 0) → Φ = ∑ i, F i := by
  have hp := pi_pos
  refine ⟨fun hS => ?_, ?_, fun n Φ ρ F M hρ hM c => ?_⟩
  · rw [Kont] at h
    have : 0 < presek d₂ := by unfold presek; positivity
    by_contra hc
    nlinarith
  · rw [(kont h2.ne').1 h]; field_simp
  · have hc : M = fun _ => M 0 := funext c
    have := (hM 0).unique (by rw [hc]; exact hasDerivAt_const 0 _)
    rw [← Finset.mul_sum] at this
    exact mul_left_cancel₀ hρ.ne' (by linarith)

example := zozitev 2 1.5 1 6 (by norm_num) (by norm_num) (by norm_num) ((kont (by norm_num)).2 (by norm_num))

/-! ## Bernoullijeva enačba -/

/-- Delec tekočine z lego x, hitrostjo v in pospeškom a: ρa = −∇p − ρg e_z (Eulerjeva enačba za delec) da stalno vsoto vzdolž njegovega tira.
pomozno -/
theorem delec {ρ g : ℝ} {p : E → ℝ} {G : E → E} (hp : ∀ y, HasGradientAt p (G y) y) {x v a : ℝ → E} (hx : ∀ t, HasDerivAt x (v t) t)
    (hv : ∀ t, HasDerivAt v (a t) t) (h : ∀ t, ρ • a t = -G (x t) + ρ • -(g • EuclideanSpace.single 2 (1 : ℝ))) (t : ℝ) :
    p (x t) + 1 / 2 * ρ * ‖v t‖ ^ 2 + ρ * g * x t 2 = p (x 0) + 1 / 2 * ρ * ‖v 0‖ ^ 2 + ρ * g * x 0 2 := by
  refine stalna (f := fun t => p (x t) + 1 / 2 * ρ * ‖v t‖ ^ 2 + ρ * g * x t 2) (fun s => ?_) t 0
  have d1 := (hp (x s)).hasFDerivAt.comp_hasDerivAt s (hx s)
  have d2 := (hv s).norm_sq
  have d3 := (EuclideanSpace.proj 2 : E →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt s (hx s)
  refine ((d1.add (d2.const_mul (1 / 2 * ρ))).add (d3.const_mul (ρ * g))).congr_deriv ?_
  have q := congrArg (fun w => inner ℝ w (v s)) (h s)
  simp only [inner_add_left, inner_neg_left, real_inner_smul_left, EuclideanSpace.inner_single_left, map_one, one_mul] at q
  rw [InnerProductSpace.toDual_apply_apply, show (EuclideanSpace.proj 2 : E →L[ℝ] ℝ) (v s) = v s 2 from rfl]
  rw [real_inner_comm (v s) (a s)] at q
  linear_combination q

/-- Hidrostatski tlak kot polje v prostoru.
pomozno -/
theorem polje (P c : ℝ) (y : E) : HasGradientAt (fun y : E => P - c * y 2) (-(c • EuclideanSpace.single 2 (1 : ℝ))) y := by
  rw [hasGradientAt_iff_hasFDerivAt]
  refine (((EuclideanSpace.proj 2 : E →L[ℝ] ℝ).hasFDerivAt.const_mul c).const_sub P).congr_fderiv ?_
  ext w
  simp [InnerProductSpace.toDual_apply_apply, inner_neg_left, real_inner_smul_left, EuclideanSpace.inner_single_left]

/-- Bernoullijeva enačba iz Eulerjeve: hitrostno polje u(t, y) je stacionarno, v vsaki točki velja Eulerjeva enačba s tlakom p in težo, x je tokovnica (x' = u). Vsota je
vzdolž nje stalna.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#euler
besedilo: »Bernoullijeva enačba sledi iz Eulerjeve enačbe $\rho\left(\frac{\partial\vec{v}}{\partial t} + (\vec{v}\cdot\nabla)\vec{v}\right) = -\nabla p + \rho\vec{g}$ za stacionaren tok, integrirane vzdolž tokovnice.« -/
theorem euler (ρ g : ℝ) (p : E → ℝ) (G : E → E) (hp : ∀ y, HasGradientAt p (G y) y) (u : ℝ → E → E) (hu : ∀ t y, DifferentiableAt ℝ (u t) y)
    (hs : ∀ t y, u t y = u 0 y) (h : ∀ t y, ρ • (deriv (fun s => u s y) t + fderiv ℝ (u t) y (u t y)) = -G y + ρ • -(g • EuclideanSpace.single 2 (1 : ℝ)))
    (x : ℝ → E) (hx : ∀ t, HasDerivAt x (u t (x t)) t) : ∃ K, ∀ t, p (x t) + 1 / 2 * ρ * ‖u t (x t)‖ ^ 2 + ρ * g * x t 2 = K := by
  refine ⟨_, delec (v := fun t => u t (x t)) (a := fun t => fderiv ℝ (u t) (x t) (u t (x t))) hp hx (fun t => ?_) (fun t => ?_)⟩
  · have e : u t = u 0 := funext (hs t)
    have := (hu 0 (x t)).hasFDerivAt.comp_hasDerivAt t (hx t)
    simp only [e] at this ⊢
    refine this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => hs s (x s))
  · have := h t (x t)
    rwa [show (fun s => u s (x t)) = fun _ => u 0 (x t) from funext fun s => hs s _, deriv_const, zero_add] at this

example := euler 1000 9.81 (fun y => 100000 - 1000 * 9.81 * y 2) _ (polje 100000 (1000 * 9.81)) (fun _ _ => EuclideanSpace.single 0 1)
  (fun _ _ => differentiableAt_const _) (fun _ _ => rfl) (fun t y => by simp [smul_smul]) (fun t => t • EuclideanSpace.single 0 1)
  (fun t => by simpa using (hasDerivAt_id' t).smul_const (EuclideanSpace.single (0 : Fin 3) (1 : ℝ)))

/-- Bernoullijeva enačba vzdolž tokovne cevi (presek pri parametru a: S a, p a, v a, z a), izpeljana iz izreka o kinetični energiji za vsak par presekov.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#bernoulli
besedilo: »Naj bo tok stacionaren, tekočina idealna (nestisljiva in neviskozna), edina prostorninska sila (sila na vso prostornino tekočine, ne le na njeno mejo) pa teža. Potem je vzdolž vsake tokovnice  $$p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{konst.},$$« -/
theorem bernoulli {ρ g dt dV : ℝ} {S p v z : ℝ → ℝ} {W : ℝ → ℝ → ℝ} (h : ∀ a b, Tok ρ g (S a) (p a) (v a) (z a) (S b) (p b) (v b) (z b) dt dV (W a b)) :
    ∃ K, ∀ a, p a + 1 / 2 * ρ * v a ^ 2 + ρ * g * z a = K := ⟨_, fun a => tok_bern (h a 0)⟩

/-- Navpična cev s stalnim presekom.
pomozno -/
theorem cev_zgled : ∀ a b : ℝ, Tok 1000 9.81 1 (300000 - 1000 * 9.81 * a) 2 a 1 (300000 - 1000 * 9.81 * b) 2 b 1 2 0 := fun a b =>
  ⟨by norm_num, by norm_num, by norm_num, by ring⟩

example := bernoulli (S := fun _ => 1) (p := fun a => 300000 - 1000 * 9.81 * a) (v := fun _ => 2) (z := fun a => a) (W := fun _ _ => 0) cev_zgled

/-- Stalna vsota je enakovredna enakosti med vsakima presekoma cevi.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#bernoulli-obrazec
besedilo: »$$p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{konst.},$$« -/
theorem bernoulli_obrazec {ρ g dt dV : ℝ} {S p v z : ℝ → ℝ} {W : ℝ → ℝ → ℝ} (h : ∀ a b, Tok ρ g (S a) (p a) (v a) (z a) (S b) (p b) (v b) (z b) dt dV (W a b)) :
    (∀ a b, Bern ρ g (p a) (v a) (z a) (p b) (v b) (z b)) ∧ ∃ K, ∀ a, p a + 1 / 2 * ρ * v a ^ 2 + ρ * g * z a = K :=
  ⟨fun a b => tok_bern (h a b), bernoulli h⟩

example := bernoulli_obrazec (S := fun _ => 1) (p := fun a => 300000 - 1000 * 9.81 * a) (v := fun _ => 2) (z := fun a => a) (W := fun _ _ => 0) cev_zgled

/-- Izpeljava: delo tlačnih sil, delo teže (integral sile −ρ dV g po višini), sprememba kinetične energije, Bernoullijeva enačba.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#bernoulli-izpeljava
besedilo: »V času $\mathrm{d}t$ se zadnja meja premakne za $v_1\,\mathrm{d}t$, prednja za $v_2\,\mathrm{d}t$; zaradi kontinuitete je premaknjena prostornina na obeh koncih enaka, $\mathrm{d}V = S_1v_1\,\mathrm{d}t = S_2v_2\,\mathrm{d}t$. Tlačne sile na presekih opravijo delo $p_1S_1v_1\,\mathrm{d}t - p_2S_2v_2\,\mathrm{d}t = (p_1 - p_2)\,\mathrm{d}V$; na plašču so pravokotne na hitrost, trenja ni. Teža opravi delo $-\rho\,\mathrm{d}V\,g(z_2 - z_1)$. Ker je tok stacionaren, je, kot da bi se $\mathrm{d}V$ prenesla s preseka 1 na presek 2, zato je sprememba kinetične energije $\tfrac{1}{2}\rho\,\mathrm{d}V(v_2^2 - v_1^2)$. Izrek o kinetični energiji (delo vseh sil je enako spremembi kinetične energije) po deljenju z $\mathrm{d}V$ da $p_1 + \tfrac{1}{2}\rho v_1^2 + \rho g z_1 = p_2 + \tfrac{1}{2}\rho v_2^2 + \rho g z_2$.« -/
theorem bernoulli_izpeljava {ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W : ℝ} (h : Tok ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W) :
    dV = S₁ * v₁ * dt ∧ dV = S₂ * v₂ * dt ∧ p₁ * S₁ * (v₁ * dt) - p₂ * S₂ * (v₂ * dt) = (p₁ - p₂) * dV ∧
      ∫ _ in z₁..z₂, -(ρ * dV * g) = -(ρ * dV * g * (z₂ - z₁)) ∧
      (p₁ - p₂) * dV - ρ * dV * g * (z₂ - z₁) = 1 / 2 * ρ * dV * (v₂ ^ 2 - v₁ ^ 2) ∧
      p₁ + 1 / 2 * ρ * v₁ ^ 2 + ρ * g * z₁ = p₂ + 1 / 2 * ρ * v₂ ^ 2 + ρ * g * z₂ := by
  have a : p₁ * S₁ * (v₁ * dt) - p₂ * S₂ * (v₂ * dt) = (p₁ - p₂) * dV := by linear_combination -p₁ * h.prva + p₂ * h.druga
  refine ⟨h.prva, h.druga, a, by rw [intervalIntegral.integral_const, smul_eq_mul]; ring, ?_, tok_bern h⟩
  have := h.energija
  rw [a] at this
  linear_combination this

example := bernoulli_izpeljava tok_zgled

/-- Na isti višini je tlak manjši, kjer je hitrost večja; pri mirovanju ostane hidrostatska enačba.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#hitrost-in-tlak
besedilo: »Kjer je hitrost večja, je tlak manjši (na isti višini). Pri $v = 0$ se enačba prevede na hidrostatsko $p + \rho g z = \text{konst.}$« -/
theorem hitrost_in_tlak (ρ g p₁ v₁ z₁ p₂ v₂ z₂ : ℝ) (hρ : 0 < ρ) (h1 : 0 ≤ v₁) (h2 : 0 ≤ v₂) (h : Bern ρ g p₁ v₁ z₁ p₂ v₂ z₂) :
    (z₁ = z₂ → (v₁ < v₂ ↔ p₂ < p₁)) ∧ (v₁ = 0 → v₂ = 0 → p₁ + ρ * g * z₁ = p₂ + ρ * g * z₂) := by
  rw [Bern] at h
  refine ⟨?_, ?_⟩
  · rintro rfl
    rw [← sq_lt_sq₀ h1 h2, ← mul_lt_mul_iff_right₀ (show 0 < 1 / 2 * ρ by positivity)]
    constructor <;> intro <;> linarith
  · rintro rfl rfl; linarith

example := hitrost_in_tlak 1000 9.81 300000 1 0 (300000 - 1500 - 58860) 2 6 (by norm_num) (by norm_num) (by norm_num) (tok_bern tok_zgled)

/-- Torricellijev izrek iz Bernoullijeve enačbe (gladina miruje) in primerjava s prostim padom: s pot, w hitrost, pospešek g, začetek iz mirovanja.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#torricelli
besedilo: »$v = \sqrt{2gh}$, enako kot pri prostem padu z višine $h$. Pogoja: tlak je na gladini in ob curku enak $p_0$, odprtina pa je majhna glede na gladino, zato je po kontinuiteti hitrost gladine zanemarljiva. *Izpeljava:* Bernoulli med gladino ($p_0$, $v \approx 0$, $z = h$) in curkom tik za odprtino ($p_0$, $v$, $z = 0$) da $p_0 + \rho g h = p_0 + \tfrac{1}{2}\rho v^2$.« -/
theorem torricelli (ρ g p₀ h v : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hh : 0 ≤ h) (hv : 0 ≤ v) :
    (Bern ρ g p₀ 0 h p₀ v 0 ↔ p₀ + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2) ∧ (p₀ + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2 ↔ v = √(2 * g * h)) ∧
      ∀ s w : ℝ → ℝ, s 0 = 0 → w 0 = 0 → (∀ t, HasDerivAt s (w t) t) → (∀ t, HasDerivAt w g t) → ∀ t, 0 ≤ t → s t = h → w t = √(2 * g * h) := by
  have a : Bern ρ g p₀ 0 h p₀ v 0 ↔ p₀ + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2 := by rw [Bern]; constructor <;> intro e <;> linarith
  refine ⟨a, a.symm.trans (torr hρ hv (by positivity)), fun s w s0 w0 hs hw t ht hst => ?_⟩
  have e1 := stalna (f := fun t => w t - g * t) (fun t => ((hw t).sub ((hasDerivAt_id' t).const_mul g)).congr_deriv (by ring)) t 0
  have e2 := stalna (f := fun t => w t ^ 2 - 2 * g * s t) (fun t => (((hw t).pow 2).sub ((hs t).const_mul (2 * g))).congr_deriv (by push_cast; ring)) t 0
  simp only [s0, w0] at e1 e2
  have : 0 ≤ w t := by have := mul_nonneg hg.le ht; linarith
  rw [eq_comm, Real.sqrt_eq_iff_eq_sq (by positivity) this, ← hst]; linarith

example := torricelli 1000 9.81 100000 20 19.8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Venturijev merilnik: razlika tlakov in pretok, izračunan iz nje s kontinuitetno enačbo.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#venturi
besedilo: »**Venturijev merilnik:** v vodoravni zoženi cevi izmerimo razliko tlakov $\Delta p = p_1 - p_2 = \tfrac{1}{2}\rho(v_2^2 - v_1^2)$ in s kontinuitetno enačbo izračunamo pretok.« -/
theorem venturi (ρ g p₁ v₁ z p₂ v₂ S₁ S₂ : ℝ) (hρ : 0 < ρ) (h2 : 0 < S₂) (h21 : S₂ < S₁) (hv : 0 ≤ v₁) (hb : Bern ρ g p₁ v₁ z p₂ v₂ z) (hc : S₁ * v₁ = S₂ * v₂) :
    p₁ - p₂ = 1 / 2 * ρ * (v₂ ^ 2 - v₁ ^ 2) ∧ S₁ * v₁ = S₁ * √(2 * (p₁ - p₂) / (ρ * ((S₁ / S₂) ^ 2 - 1))) := by
  have a : p₁ - p₂ = 1 / 2 * ρ * (v₂ ^ 2 - v₁ ^ 2) := by rw [Bern] at hb; linarith
  refine ⟨a, ?_⟩
  have e : v₂ = S₁ / S₂ * v₁ := by field_simp; linarith
  have k : 1 < S₁ / S₂ := (one_lt_div h2).2 h21
  have k' : 0 < (S₁ / S₂) ^ 2 - 1 := by nlinarith
  rw [a, e, show 2 * (1 / 2 * ρ * ((S₁ / S₂ * v₁) ^ 2 - v₁ ^ 2)) / (ρ * ((S₁ / S₂) ^ 2 - 1)) = v₁ ^ 2 by
    generalize S₁ / S₂ = q at *; field_simp, Real.sqrt_sq hv]

example := venturi 1000 9.81 300000 1 0 (300000 - 1500) 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Bern]) (by norm_num)

/-- Curek 20 m pod gladino.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#torricelli-20
besedilo: »s kolikšno hitrostjo izteka voda iz odprtine $20\,\mathrm{m}$ pod gladino? *(Okoli $19{,}8\,\mathrm{m/s}$, kot kamen po padcu z $20\,\mathrm{m}$.)*« -/
theorem torricelli_20 (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 9.81 p₀ 0 20 p₀ v 0) : v = √(2 * 9.81 * 20) ∧ |v - 19.8| < 0.05 := by
  have e := (torr hρ hv (by norm_num)).1 h
  exact ⟨e, by rw [e]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := torricelli_20 1000 100000 (√(2 * 9.81 * 20)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)

/-! ## Primer 1: potapljač -/

/-- Zaporedje za poljubno mirujočo morsko vodo s tlakom p₀ na gladini.
pomozno -/
theorem morje {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1025) p H) : p (H - 15) = p H + 150828.75 := by rw [hidro.1 m 15 (by norm_num)]; norm_num

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer1-nadtlak
besedilo: »$\rho g h = 1025\,\mathrm{kg/m^3} \cdot 9{,}81\,\mathrm{m/s^2} \cdot 15\,\mathrm{m} \approx 1{,}508 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem primer1_nadtlak {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1025) p H) :
    p (H - 15) - p H = 1025 * 9.81 * 15 ∧ |(1025 * 9.81 * 15 : ℝ) - 1.508 * 10 ^ 5| < 0.0005 * 10 ^ 5 := by
  rw [morje m]; constructor
  · norm_num
  · rw [abs_lt]; norm_num

example := primer1_nadtlak (mirna 9.81 1025 101300 0)

/-- Primer 1, korak 2 (natančno in z zaokroženim nadtlakom).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer1-tlak
besedilo: »$p = 1{,}013 \cdot 10^5\,\mathrm{Pa} + 1{,}508 \cdot 10^5\,\mathrm{Pa} \approx 2{,}52 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem primer1_tlak {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1025) p H) (h0 : p H = 1.013 * 10 ^ 5) :
    |(1.013 * 10 ^ 5 + 1.508 * 10 ^ 5 : ℝ) - 2.52 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ |p (H - 15) - 2.52 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  rw [morje m, h0]; constructor <;> rw [abs_lt] <;> norm_num

example := primer1_tlak (mirna 9.81 1025 (1.013 * 10 ^ 5) 0) (by norm_num)

/-- Primer 1, odgovor; razmerje tlakov je 2,49.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer1-odgovor
besedilo: »nadtlak je približno $1{,}51 \cdot 10^5\,\mathrm{Pa}$ (okoli $1{,}5\,\mathrm{bar}$), absolutni tlak pa približno $2{,}52 \cdot 10^5\,\mathrm{Pa}$, kar je dvainpolkrat več kot na gladini.« -/
theorem primer1_odgovor {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1025) p H) (h0 : p H = 1.013 * 10 ^ 5) :
    |p (H - 15) - p H - 1.51 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ |(p (H - 15) - p H) / 10 ^ 5 - 1.5| < 0.05 ∧ |p (H - 15) - 2.52 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧
      |p (H - 15) / p H - 2.5| < 0.05 := by
  rw [morje m, h0]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

example := primer1_odgovor (mirna 9.81 1025 (1.013 * 10 ^ 5) 0) (by norm_num)

/-! ## Primer 2: šoba -/

/-- Obrazci: ploščina kroga s premerom d je πd²/4 (mera), kontinuiteta da kvadrat razmerja premerov.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#obrazci-cev
besedilo: »$S = \dfrac{\pi d^2}{4}$, $S_1v_1 = S_2v_2 \Rightarrow v_2 = v_1\left(\dfrac{d_1}{d_2}\right)^2$« -/
theorem obrazci_cev (d₁ v₁ d₂ v₂ : ℝ) (h1 : 0 ≤ d₁) (h2 : 0 < d₂) : (volume (Metric.ball (0 : ℂ) (d₁ / 2))).toReal = presek d₁ ∧
    presek d₁ = π * d₁ ^ 2 / 4 ∧ (presek d₁ * v₁ = presek d₂ * v₂ ↔ v₂ = v₁ * (d₁ / d₂) ^ 2) := by
  refine ⟨?_, rfl, kont h2.ne'⟩
  rw [Complex.volume_ball]
  simp only [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal (show 0 ≤ d₁ / 2 by positivity), ENNReal.coe_toReal, NNReal.coe_real_pi]
  rw [presek]; ring

example := obrazci_cev 2 1.5 1 6 (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer2-presek
besedilo: »$S_1 = \pi (0{,}020\,\mathrm{m})^2/4 \approx 3{,}14 \cdot 10^{-4}\,\mathrm{m^2}$.« -/
theorem primer2_presek : presek 0.02 = π * 0.02 ^ 2 / 4 ∧ |presek 0.02 - 3.14 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) := by
  have := pi_meji
  refine ⟨rfl, ?_⟩
  rw [presek, abs_lt]; constructor <;> norm_num <;> linarith

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer2-pretok
besedilo: »Pretok: $\Phi_V = 3{,}14 \cdot 10^{-4}\,\mathrm{m^2} \cdot 1{,}5\,\mathrm{m/s} \approx 4{,}71 \cdot 10^{-4}\,\mathrm{m^3/s} = 0{,}471\,\mathrm{L/s}$.« -/
theorem primer2_pretok : (3.14 * 10 ^ (-4 : ℤ) * 1.5 : ℝ) = 4.71 * 10 ^ (-4 : ℤ) ∧ |presek 0.02 * 1.5 - 4.71 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧
    (4.71 * 10 ^ (-4 : ℤ) : ℝ) = 0.471 * (1 / 1000) := by
  have := pi_meji
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [presek, abs_lt]; constructor <;> norm_num <;> linarith

/-- Primer 2, korak 3: v₂ je edina hitrost, ki zadošča kontinuitetni enačbi.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer2-hitrost
besedilo: »Razmerje premerov je $2$, razmerje presekov $4$, zato $v_2 = 4 \cdot 1{,}5\,\mathrm{m/s} = 6{,}0\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (v₂ : ℝ) : (0.02 / 0.01 : ℝ) = 2 ∧ presek 0.02 / presek 0.01 = 4 ∧ (Kont 0.02 1.5 0.01 v₂ ↔ v₂ = 4 * 1.5) ∧ (4 * 1.5 : ℝ) = 6 := by
  have := pi_pos.ne'
  refine ⟨by norm_num, by rw [presek, presek]; field_simp; norm_num, ?_, by norm_num⟩
  rw [kont (by norm_num)]; norm_num

/-! ## Primer 3: vodovod -/

/-- Obrazci primera 3: iz kontinuitete še premer pri dani hitrosti.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#obrazci-vodovod
besedilo: »$v_2 = v_1\left(\dfrac{d_1}{d_2}\right)^2$; $p_1 + \tfrac{1}{2}\rho v_1^2 + \rho g z_1 = p_2 + \tfrac{1}{2}\rho v_2^2 + \rho g z_2$; $d = d_1\sqrt{v_1/v_2}$« -/
theorem obrazci_vodovod {ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W d₁ d₂ : ℝ} (h : Tok ρ g S₁ p₁ v₁ z₁ S₂ p₂ v₂ z₂ dt dV W) (hc : Kont d₁ v₁ d₂ v₂) (h1 : 0 < d₁) (h2 : 0 < d₂)
    (hv : 0 < v₂) : v₂ = v₁ * (d₁ / d₂) ^ 2 ∧ p₁ + 1 / 2 * ρ * v₁ ^ 2 + ρ * g * z₁ = p₂ + 1 / 2 * ρ * v₂ ^ 2 + ρ * g * z₂ ∧ d₂ = d₁ * √(v₁ / v₂) := by
  have e := (kont h2.ne').1 hc
  refine ⟨e, tok_bern h, ?_⟩
  have k : v₁ / v₂ = (d₂ / d₁) ^ 2 := by
    rw [div_eq_iff hv.ne', e]; field_simp
  rw [k, Real.sqrt_sq (by positivity)]; field_simp

example := obrazci_vodovod (d₁ := √2) (d₂ := 1) tok_zgled (by rw [Kont, presek, presek, Real.sq_sqrt (by norm_num)]; ring) (by positivity) (by norm_num) (by norm_num)

/-- Primer 3, korak 1.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-hitrost
besedilo: »$v_2 = 0{,}80\,\mathrm{m/s} \cdot (3{,}0/1{,}5)^2 = 3{,}2\,\mathrm{m/s}$.« -/
theorem primer3_hitrost (v₂ : ℝ) : (Kont 0.03 0.8 0.015 v₂ ↔ v₂ = 0.8 * (3 / 1.5) ^ 2) ∧ (0.8 * (3 / 1.5) ^ 2 : ℝ) = 3.2 := by
  constructor
  · rw [kont (by norm_num)]; norm_num
  · norm_num

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-obrazec
besedilo: »Iz Bernoullijeve enačbe: $p_2 = p_1 + \tfrac{1}{2}\rho(v_1^2 - v_2^2) - \rho g(z_2 - z_1)$.« -/
theorem primer3_obrazec (ρ g p₁ v₁ z₁ p₂ v₂ z₂ : ℝ) :
    Bern ρ g p₁ v₁ z₁ p₂ v₂ z₂ ↔ p₂ = p₁ + 1 / 2 * ρ * (v₁ ^ 2 - v₂ ^ 2) - ρ * g * (z₂ - z₁) := by rw [Bern]; constructor <;> intro <;> linarith

/-- Primer 3, korak 3: člen je negativen natanko tedaj, ko voda zgoraj teče hitreje.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-kineticni
besedilo: »Kinetični člen je negativen, ker voda zgoraj teče hitreje: $\tfrac{1}{2} \cdot 1000 \cdot (0{,}64 - 10{,}24)\,\mathrm{Pa} = -4800\,\mathrm{Pa}$.« -/
theorem primer3_kineticni : (∀ a b : ℝ, 0 ≤ a → 0 ≤ b → (1 / 2 * 1000 * (a ^ 2 - b ^ 2) < 0 ↔ a < b)) ∧
    (1 / 2 * 1000 * (0.8 ^ 2 - 3.2 ^ 2) : ℝ) = 1 / 2 * 1000 * (0.64 - 10.24) ∧ (1 / 2 * 1000 * (0.64 - 10.24) : ℝ) = -4800 := by
  refine ⟨fun a b ha hb => ?_, by norm_num, by norm_num⟩
  rw [← sq_lt_sq₀ ha hb]; constructor <;> intro <;> linarith

example := primer3_kineticni.1 0.8 3.2 (by norm_num) (by norm_num)

/-- Primer 3, korak 4 (delo teže na prostornino dV je ρ dV g Δz).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-visinski
besedilo: »Višinski člen (delo za dvig vode za $6{,}0\,\mathrm{m}$ na enoto prostornine): $1000 \cdot 9{,}81 \cdot 6{,}0\,\mathrm{Pa} = 58\,860\,\mathrm{Pa}$.« -/
theorem primer3_visinski : (∀ dV : ℝ, dV ≠ 0 → (∫ _ in (0 : ℝ)..6.0, 1000 * dV * 9.81) / dV = 1000 * 9.81 * 6) ∧ (1000 * 9.81 * 6 : ℝ) = 58860 := by
  refine ⟨fun dV h => ?_, by norm_num⟩
  rw [intervalIntegral.integral_const, smul_eq_mul]; field_simp; norm_num

example := primer3_visinski.1 2 (by norm_num)

/-- Primer 3, korak 5: tlak je določen s podatki.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-tlak
besedilo: »$p_2 = 300\,000\,\mathrm{Pa} - 4800\,\mathrm{Pa} - 58\,860\,\mathrm{Pa} \approx 2{,}36 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem primer3_tlak (v₂ p₂ z : ℝ) (hc : Kont 0.03 0.8 0.015 v₂) (h : Bern 1000 9.81 300000 0.8 z p₂ v₂ (z + 6)) :
    p₂ = 300000 - 4800 - 58860 ∧ |p₂ - 2.36 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  have e : p₂ = 300000 - 4800 - 58860 := by
    rw [(primer3_obrazec _ _ _ _ _ _ _ _).1 h, (primer3_hitrost v₂).1.1 hc]; ring
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; norm_num

example := primer3_tlak 3.2 236340 0 ((primer3_hitrost _).1.2 (by norm_num)) (by norm_num [Bern])

/-- Primer 3, korak 6: večja hitrost pomeni nižji tlak; mejni primer za kinetični člen.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-meja
besedilo: »Obratno vprašanje: ožja cev pomeni večjo $v_2$ in zato nižji $p_2$. Mejni primer je $p_2 = p_{\min}$; Bernoullijevo enačbo rešimo za kinetični člen (pri tem je $\tfrac{1}{2}\rho v_1^2 = 320\,\mathrm{Pa}$): $\tfrac{1}{2}\rho v_2^2 = p_1 - p_{\min} + \tfrac{1}{2}\rho v_1^2 - \rho g(z_2 - z_1) = (300\,000 - 200\,000 + 320 - 58\,860)\,\mathrm{Pa} = 41\,460\,\mathrm{Pa}$.« -/
theorem primer3_meja (z : ℝ) : (∀ v w p q : ℝ, 0 ≤ v → 0 ≤ w → Bern 1000 9.81 300000 0.8 z p v (z + 6) → Bern 1000 9.81 300000 0.8 z q w (z + 6) → (v < w ↔ q < p)) ∧
    (1 / 2 * 1000 * 0.8 ^ 2 : ℝ) = 320 ∧
    (∀ ρ g p₁ v₁ z₁ pm v₂ z₂ : ℝ, Bern ρ g p₁ v₁ z₁ pm v₂ z₂ ↔ 1 / 2 * ρ * v₂ ^ 2 = p₁ - pm + 1 / 2 * ρ * v₁ ^ 2 - ρ * g * (z₂ - z₁)) ∧
    (∀ v₂, Bern 1000 9.81 300000 0.8 z 200000 v₂ (z + 6) ↔ 1 / 2 * 1000 * v₂ ^ 2 = 300000 - 200000 + 320 - 58860) ∧ (300000 - 200000 + 320 - 58860 : ℝ) = 41460 := by
  refine ⟨fun v w p q hv hw h1 h2 => ?_, by norm_num, fun ρ g p₁ v₁ z₁ pm v₂ z₂ => ?_, fun v₂ => ?_, by norm_num⟩
  · rw [Bern] at h1 h2
    rw [← sq_lt_sq₀ hv hw]; constructor <;> intro <;> linarith
  · rw [Bern]; constructor <;> intro <;> linarith
  · rw [Bern]; constructor <;> intro <;> linarith

example := (primer3_meja 0).1 0 3.2 (300000 + 320 - 58860) 236340 (by norm_num) (by norm_num) (by norm_num [Bern]) (by norm_num [Bern])

/-- pomozno -/
theorem v_meja (z v₂ p₂ : ℝ) (hv : 0 ≤ v₂) (h : Bern 1000 9.81 300000 0.8 z p₂ v₂ (z + 6)) : 200000 ≤ p₂ ↔ v₂ ≤ √(2 * 41460 / 1000) := by
  rw [Real.le_sqrt hv (by norm_num)]
  rw [Bern] at h
  constructor <;> intro <;> linarith

/-- Primer 3, korak 7: tlak ne pade pod mejo natanko pri hitrostih do te vrednosti.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-najvecja-hitrost
besedilo: »Največja dopustna hitrost: $v_{2,\max} = \sqrt{2 \cdot 41\,460/1000}\,\mathrm{m/s} \approx 9{,}11\,\mathrm{m/s}$.« -/
theorem primer3_najvecja_hitrost (z v₂ p₂ : ℝ) (hv : 0 ≤ v₂) (h : Bern 1000 9.81 300000 0.8 z p₂ v₂ (z + 6)) :
    (200000 ≤ p₂ ↔ v₂ ≤ √(2 * 41460 / 1000)) ∧ |√(2 * 41460 / 1000) - 9.11| < 0.005 :=
  ⟨v_meja z v₂ p₂ hv h, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := primer3_najvecja_hitrost 0 3.2 236340 (by norm_num) (by norm_num [Bern])

/-- Primer 3, korak 8 (premeri v centimetrih): tlak v zgornji cevi s premerom d je vsaj 2,0 · 10⁵ Pa natanko tedaj, ko d ≥ d_min; d_min z natančno in z zaokroženo hitrostjo.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer3-premer
besedilo: »Iz kontinuitete $d_1^2v_1 = d^2v_2$: $d_{\min} = 3{,}0\,\mathrm{cm} \cdot \sqrt{0{,}80/9{,}11} \approx 0{,}89\,\mathrm{cm}$.« -/
theorem primer3_premer (z d v₂ p₂ : ℝ) (hd : 0 < d) (hc : Kont 3 0.8 d v₂) (h : Bern 1000 9.81 300000 0.8 z p₂ v₂ (z + 6)) :
    3 ^ 2 * 0.8 = d ^ 2 * v₂ ∧ (200000 ≤ p₂ ↔ 3 * √(0.8 / √(2 * 41460 / 1000)) ≤ d) ∧
      |3 * √(0.8 / √(2 * 41460 / 1000)) - 0.89| < 0.005 ∧ |3 * √(0.8 / 9.11) - 0.89| < 0.005 := by
  have e : v₂ = 0.8 * (3 / d) ^ 2 := (kont hd.ne').1 hc
  have hv : 0 ≤ v₂ := by rw [e]; positivity
  have k := abs_lt.1 (kor (2 * 41460 / 1000) 9.11 0.005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  refine ⟨by rw [e]; field_simp, ?_, ?_, ?_⟩
  · rw [v_meja z v₂ p₂ hv h]
    generalize √(2 * 41460 / 1000) = V at *
    have hV : 0 < V := by linarith
    have r : 3 * √(0.8 / V) ≤ d ↔ 0.8 / V ≤ (d / 3) ^ 2 := by
      rw [← Real.sqrt_le_left (by positivity), le_div_iff₀ (by norm_num), mul_comm]
    rw [e, r, div_le_iff₀ hV, div_pow, div_pow, mul_div_assoc', div_le_iff₀ (by positivity)]
    constructor <;> intro <;> norm_num at * <;> linarith
  · generalize √(2 * 41460 / 1000) = V at *
    have hV : 0 < V := by linarith
    have := abs_lt.1 (kor (0.8 / V) (0.89 / 3) (0.004 / 3) (by norm_num) (by norm_num) (by rw [lt_div_iff₀ hV]; norm_num; linarith) (by rw [div_lt_iff₀ hV]; norm_num; linarith))
    rw [abs_lt]; constructor <;> linarith
  · have := abs_lt.1 (kor (0.8 / 9.11) (0.89 / 3) (0.004 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    rw [abs_lt]; constructor <;> linarith

example := primer3_premer 0 1.5 3.2 236340 (by norm_num) ((kont (by norm_num)).2 (by norm_num)) (by norm_num [Bern])

/-! ## Primer 4: Mars -/

/-- Obrazci za iztekanje: hitrost sledi iz Bernoullijeve enačbe, pretok je prostornina na čas.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#obrazci-mars
besedilo: »$v = \sqrt{2g_Mh}$, $S = \dfrac{\pi d^2}{4}$, $\Phi_V = Sv$« -/
theorem obrazci_mars (ρ g p₀ h v d : ℝ) (hρ : 0 < ρ) (hg : 0 ≤ g) (hh : 0 ≤ h) (hv : 0 ≤ v) (hb : Bern ρ g p₀ 0 h p₀ v 0) (x : ℝ → ℝ) (t : ℝ) (hx : HasDerivAt x v t) :
    v = √(2 * g * h) ∧ presek d = π * d ^ 2 / 4 ∧ deriv (fun s => presek d * x s) t = presek d * v :=
  ⟨(torr hρ hv (by positivity)).1 hb, rfl, (hx.const_mul _).deriv⟩

example := obrazci_mars 1000 2 100000 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Bern]) (fun t => 2 * t) 0
  (by simpa using (hasDerivAt_id' (0 : ℝ)).const_mul 2)

/-- pomozno -/
theorem kor_mars : |√(2 * 3.71 * 1.8) - 3.6546| < 0.0001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer4-hitrost
besedilo: »Hitrost: $v = \sqrt{2 \cdot 3{,}71\,\mathrm{m/s^2} \cdot 1{,}8\,\mathrm{m}} \approx 3{,}65\,\mathrm{m/s}$.« -/
theorem primer4_hitrost (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 3.71 p₀ 0 1.8 p₀ v 0) : v = √(2 * 3.71 * 1.8) ∧ |v - 3.65| < 0.005 := by
  have e := (torr hρ hv (by norm_num)).1 h
  have := abs_lt.1 kor_mars
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer4_hitrost 1000 100000 (√(2 * 3.71 * 1.8)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)

/-- Primer 4, korak 3.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer4-presek
besedilo: »Presek odprtine (premer v metrih): $S = \pi(0{,}010\,\mathrm{m})^2/4 \approx 7{,}85 \cdot 10^{-5}\,\mathrm{m^2}$.« -/
theorem primer4_presek : presek 0.01 = π * 0.01 ^ 2 / 4 ∧ |presek 0.01 - 7.85 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) := by
  have := pi_meji
  refine ⟨rfl, ?_⟩
  rw [presek, abs_lt]; constructor <;> norm_num <;> linarith

/-- Primer 4, pretok (z zaokroženima faktorjema in natančno) ter primerjava z Zemljo.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#primer4-pretok
besedilo: »$\Phi_V = 7{,}85 \cdot 10^{-5}\,\mathrm{m^2} \cdot 3{,}65\,\mathrm{m/s} \approx 2{,}87 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 0{,}29\,\mathrm{L/s}$. Ker je $v \propto \sqrt{g}$, bi bila hitrost na Zemlji $\sqrt{9{,}81/3{,}71} \approx 1{,}63$-krat večja, okoli $5{,}9\,\mathrm{m/s}$.« -/
theorem primer4_pretok : |(7.85 * 10 ^ (-5 : ℤ) * 3.65 : ℝ) - 2.87 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧
    |presek 0.01 * √(2 * 3.71 * 1.8) - 2.87 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ |presek 0.01 * √(2 * 3.71 * 1.8) / (1 / 1000) - 0.29| < 0.005 ∧
    (∀ g h : ℝ, 0 < g → 0 < h → √(2 * 9.81 * h) / √(2 * g * h) = √(9.81 / g)) ∧ |√(9.81 / 3.71) - 1.63| < 0.005 ∧ |√(2 * 9.81 * 1.8) - 5.9| < 0.05 := by
  have p := pi_meji
  have k := abs_lt.1 kor_mars
  have hk : 2.8695 * 10 ^ (-4 : ℤ) < presek 0.01 * √(2 * 3.71 * 1.8) ∧ presek 0.01 * √(2 * 3.71 * 1.8) < 2.871 * 10 ^ (-4 : ℤ) := by
    rw [presek]
    generalize √(2 * 3.71 * 1.8) = V at *
    constructor <;> norm_num <;> nlinarith
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, fun g h hg hh => ?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  · generalize presek 0.01 * √(2 * 3.71 * 1.8) = V at *
    rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · generalize presek 0.01 * √(2 * 3.71 * 1.8) = V at *
    rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [← Real.sqrt_div (by positivity)]; congr 1; field_simp

example := primer4_pretok.2.2.2.1 3.71 1.8 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Polovični premer: četrtinski presek, štirikratna (in ne dvakratna) hitrost; kvadratni centimeter.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#napaka-premer
besedilo: »Pri zožitvi na polovico premera se presek zmanjša na četrtino, hitrost pa se **početveri**, ne podvoji. Premere pred računanjem ploščin pretvori v metre ($1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$).« -/
theorem napaka_premer (d v w : ℝ) (hd : 0 < d) (hv : 0 < v) (h : Kont d v (d / 2) w) :
    presek (d / 2) = presek d / 4 ∧ w = 4 * v ∧ w ≠ 2 * v ∧ (0.01 ^ 2 : ℝ) = 10 ^ (-4 : ℤ) := by
  have e : w = 4 * v := by rw [(kont (by positivity)).1 h]; field_simp; norm_num
  refine ⟨by unfold presek; ring, e, ?_, by norm_num⟩
  rw [e]; intro c; linarith

example := napaka_premer 2 1.5 6 (by norm_num) (by norm_num) ((kont (by norm_num)).2 (by norm_num))

/-- Povzetek hidrostatike: tlak, prenos spremembe tlaka D in vzgon na valj s ploščino S in višino a pod gladino (splošna oblika telesa je pri izreku o vzgonu).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#povzetek-hidrostatika
besedilo: »Hidrostatika: $p = p_0 + \rho g h$; Pascalov zakon; vzgon $F_{vz} = \rho_{\text{tek}} g V_{\text{pot}}$.« -/
theorem povzetek_hidrostatika {g ρ H D p₀ : ℝ} {p p' : ℝ → ℝ} (m : Miruje g (fun _ => ρ) p H) (m' : Miruje g (fun _ => ρ) p' H) (h0 : p H = p₀) (hD : p' H = p H + D) :
    (∀ h, 0 ≤ h → p (H - h) = p₀ + ρ * g * h) ∧ (∀ h, 0 ≤ h → p' (H - h) = p (H - h) + D) ∧
      ∀ S h a, 0 ≤ a → a ≤ h → p (H - h) * S - p (H - (h - a)) * S = ρ * g * (S * a) := by
  refine ⟨hidrostatski_tlak m h0, fun h hh => ?_, fun S h a ha hh => ?_⟩
  · rw [hidro.1 m h hh, hidro.1 m' h hh, hD]; ring
  · rw [hidro.1 m h (by linarith), hidro.1 m (h - a) (by linarith)]; ring

example := povzetek_hidrostatika (D := 50) (mirna 9.81 1000 100000 5) (mirna 9.81 1000 100050 5) rfl (by norm_num)

/-- Prostorninski in masni pretok pri stalni hitrosti v (pot v času t je v t).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#povzetek-pretok
besedilo: »Pretok: $\Phi_V = Sv$, $\Phi_m = \rho S v$.« -/
theorem povzetek_pretok (S ρ v t : ℝ) (ht : t ≠ 0) : S * (v * t) / t = S * v ∧ ρ * (S * (v * t)) / t = ρ * S * v := by constructor <;> field_simp

example := povzetek_pretok 2 1000 3 5 (by norm_num)

/-- Kontinuiteta za več presekov iste cevi: v d² je stalna.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#povzetek-kontinuiteta
besedilo: »Kontinuitetna enačba (ohranitev mase): $S_1v_1 = S_2v_2$ za nestisljivo tekočino; $v \propto 1/d^2$.« -/
theorem povzetek_kontinuiteta (d v : ℝ → ℝ) (ρ dt : ℝ) (hρ : ρ ≠ 0) (hdt : dt ≠ 0) (hd : ∀ a, 0 < d a)
    (h : ∀ a b, ρ * presek (d a) * (v a * dt) = ρ * presek (d b) * (v b * dt)) :
    (∀ a b, presek (d a) * v a = presek (d b) * v b) ∧ ∃ K, ∀ a, v a = K * (1 / d a ^ 2) := by
  have k : ∀ a b, presek (d a) * v a = presek (d b) * v b := fun a b => (kontinuitetna_enacba ρ _ _ ρ _ _ dt hdt (h a b)).2 rfl hρ
  refine ⟨k, v 0 * d 0 ^ 2, fun a => ?_⟩
  have := (kont (hd a).ne').1 (k 0 a)
  rw [this]; field_simp

example := povzetek_kontinuiteta (fun _ => 1) (fun _ => 2) 1000 1 (by norm_num) (by norm_num) (fun _ => by norm_num) (fun _ _ => rfl)

/-- Bernoullijeva enačba za poljubna preseka tokovne cevi.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#povzetek-bernoulli
besedilo: »Bernoullijeva enačba (ohranitev energije, idealna tekočina, stacionaren tok, vzdolž tokovnice): $p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{konst.}$« -/
theorem povzetek_bernoulli {ρ g dt dV : ℝ} {S p v z : ℝ → ℝ} {W : ℝ → ℝ → ℝ} (h : ∀ a b, Tok ρ g (S a) (p a) (v a) (z a) (S b) (p b) (v b) (z b) dt dV (W a b)) :
    ∃ K, ∀ a, p a + 1 / 2 * ρ * v a ^ 2 + ρ * g * z a = K := bernoulli h

example := povzetek_bernoulli (S := fun _ => 1) (p := fun a => 300000 - 1000 * 9.81 * a) (v := fun _ => 2) (z := fun a => a) (W := fun _ _ => 0) cev_zgled

/-- Torricelli in Venturi: v ožjem preseku vodoravne cevi je hitrost večja in tlak manjši.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#povzetek-posledice
besedilo: »Posledice: Torricelli $v = \sqrt{2gh}$; v zožitvi večja hitrost in manjši tlak (Venturi).« -/
theorem povzetek_posledice (ρ g p₀ h v p₁ v₁ z p₂ v₂ S₁ S₂ : ℝ) (hρ : 0 < ρ) (hg : 0 ≤ g) (hh : 0 ≤ h) (hv : 0 ≤ v) (hb : Bern ρ g p₀ 0 h p₀ v 0) (h2 : 0 < S₂)
    (h21 : S₂ < S₁) (h1 : 0 < v₁) (hc : S₁ * v₁ = S₂ * v₂) (hb' : Bern ρ g p₁ v₁ z p₂ v₂ z) : v = √(2 * g * h) ∧ v₁ < v₂ ∧ p₂ < p₁ := by
  have a : v₁ < v₂ := by by_contra; nlinarith
  exact ⟨(torr hρ hv (by positivity)).1 hb, a, ((hitrost_in_tlak ρ g p₁ v₁ z p₂ v₂ z hρ h1.le (by linarith) hb').1 rfl).1 a⟩

example := povzetek_posledice 1000 2 100000 1 2 300000 1 0 (300000 - 1500) 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Bern])
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Bern])

/-! ## Za izpit -/

/-- Izrek o hidrostatskem tlaku z izpeljavo iz ravnovesja slojev: dp/dz = −ρg pod gladino in p = p₀ + ρgh.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#izpit-hidrostatika
besedilo: »izrek o hidrostatskem tlaku $p = p_0 + \rho g h$ s pogoji (nestisljiva tekočina miruje v homogenem težnem polju) in izpeljavo iz ravnovesja tankega sloja;« -/
theorem izpit_hidrostatika {g ρ H p₀ : ℝ} {p : ℝ → ℝ} (h0 : p H = p₀) (m : Miruje g (fun _ => ρ) p H) :
    (∀ z < H, HasDerivAt p (-(ρ * g)) z) ∧ ∀ h, 0 ≤ h → p (H - h) = p₀ + ρ * g * h :=
  ⟨fun z hz => sloj continuous_const m z hz, hidrostatski_tlak m h0⟩

example := izpit_hidrostatika rfl (mirna 9.81 1000 100000 5)

/-! ### Naloga 1: praznjenje rezervoarja -/

/-- Višina gladine h(t) v rezervoarju s presekom S in odprtino s na dnu do časa T: začetna višina H, do T pozitivna, S h' = −s √(2gh). -/
structure Izteka (S s g H T : ℝ) (h : ℝ → ℝ) : Prop where
  zacetek : h 0 = H
  zvezna : ContinuousOn h (Icc 0 T)
  poz : ∀ t ∈ Ico 0 T, 0 < h t
  odv : ∀ t ∈ Ico 0 T, DifferentiableAt ℝ h t
  enacba : ∀ t ∈ Ico 0 T, S * deriv h t = -(s * √(2 * g * h t))

/-- pomozno -/
theorem iztek {S s g H T : ℝ} {h : ℝ → ℝ} (hS : 0 < S) (hs : 0 < s) (hg : 0 < g) (i : Izteka S s g H T h) (t : ℝ) (ht : t ∈ Icc 0 T) :
    2 * (√H - √(h t)) = s / S * √(2 * g) * t ∧ t = S / s * √(2 / g) * (√H - √(h t)) := by
  have a : 2 * (√H - √(h t)) = s / S * √(2 * g) * t := by
    have k := constant_of_has_deriv_right_zero (f := fun t => 2 * √(h t) + s / S * √(2 * g) * t) (a := 0) (b := T)
      ((i.zvezna.sqrt.const_mul 2).add (by fun_prop)) (fun x hx => by
        have hp := i.poz x hx
        have d := (((i.odv x hx).hasDerivAt.sqrt hp.ne').const_mul 2).add ((hasDerivAt_id' x).const_mul (s / S * √(2 * g)))
        refine (d.congr_deriv ?_).hasDerivWithinAt
        have e : deriv h x = -(s / S * (√(2 * g) * √(h x))) := by
          rw [← Real.sqrt_mul (by positivity)]
          have := i.enacba x hx
          field_simp; linarith
        have q : 0 < √(h x) := Real.sqrt_pos.2 hp
        rw [e]; field_simp; ring) t ht
    simp only [i.zacetek] at k
    linarith
  refine ⟨a, ?_⟩
  have hq : √(2 / g) * √(2 * g) = 2 := by
    rw [← Real.sqrt_mul (by positivity), show 2 / g * (2 * g) = 2 ^ 2 by field_simp, Real.sqrt_sq (by norm_num)]
  have : √H - √(h t) = s / S * √(2 * g) * t / 2 := by linarith
  rw [this]
  have r : S / s * √(2 / g) * (s / S * √(2 * g) * t / 2) = (√(2 / g) * √(2 * g)) * t / 2 := by field_simp
  rw [r, hq]; ring

/-- Rešitev obstaja: h(t) = (√H − c t)² do izpraznitve √H/c, c = (s/S) √(2g)/2.
pomozno -/
theorem iztek_obstaja {S s g H : ℝ} (hS : 0 < S) (hs : 0 < s) (hg : 0 < g) (hH : 0 < H) :
    Izteka S s g H (√H / (s / S * √(2 * g) / 2)) (fun t => (√H - s / S * √(2 * g) / 2 * t) ^ 2) := by
  have hc : 0 < s / S * √(2 * g) / 2 := by positivity
  have hp : ∀ t ∈ Ico 0 (√H / (s / S * √(2 * g) / 2)), 0 < √H - s / S * √(2 * g) / 2 * t := fun t ht => by
    have := (lt_div_iff₀ hc).1 ht.2; linarith
  have hd : ∀ t, HasDerivAt (fun t => (√H - s / S * √(2 * g) / 2 * t) ^ 2) (-(s / S * √(2 * g) * (√H - s / S * √(2 * g) / 2 * t))) t := fun t =>
    ((((hasDerivAt_id' t).const_mul (s / S * √(2 * g) / 2)).const_sub (√H)).pow 2).congr_deriv (by push_cast; ring)
  refine ⟨by simp [Real.sq_sqrt hH.le], by fun_prop, fun t ht => pow_pos (hp t ht) 2, fun t _ => (hd t).differentiableAt, fun t ht => ?_⟩
  rw [(hd t).deriv, Real.sqrt_mul (by positivity) (_ ^ 2), Real.sqrt_sq (hp t ht).le]; field_simp

/-- Naloga 1, korak 1.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-razmerje
besedilo: »Razmerje presekov rezervoarja in odprtine: $S/s = (D/d)^2 = (1{,}20/0{,}020)^2 = 3600$.« -/
theorem naloga1_razmerje : (∀ D d : ℝ, 0 < d → presek D / presek d = (D / d) ^ 2) ∧ presek 1.2 / presek 0.02 = (1.2 / 0.02) ^ 2 ∧ (1.2 / 0.02 : ℝ) ^ 2 = 3600 := by
  have a : ∀ D d : ℝ, 0 < d → presek D / presek d = (D / d) ^ 2 := fun D d hd => by
    have := pi_pos; unfold presek; field_simp
  exact ⟨a, a _ _ (by norm_num), by norm_num⟩

example := naloga1_razmerje.1 1.2 0.02 (by norm_num)

/-- Naloga 1, korak 2: gladina se spušča s hitrostjo V. Iz kontinuitete je V = v/3600, iz Bernoullijeve enačbe z upoštevanim V pa se v od √(2gh)
razlikuje za manj kot desetmilijoninko.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-gladina
besedilo: »Po kontinuiteti je hitrost gladine $3600$-krat manjša od hitrosti curka, zato je njen kinetični člen zanemarljiv, tok pa se spreminja zelo počasi (skoraj stacionarno). Torricellijev izrek zato velja v vsakem trenutku s trenutno višino $h$: $v = \sqrt{2gh}$.« -/
theorem naloga1_gladina (ρ g p₀ h V v : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hh : 0 < h) (hv : 0 < v) (hc : Kont 1.2 V 0.02 v) (hb : Bern ρ g p₀ V h p₀ v 0) :
    V = v / 3600 ∧ √(2 * g * h) < v ∧ v < (1 + 1 / 10 ^ 7) * √(2 * g * h) := by
  have e : V = v / 3600 := by rw [(kont (by norm_num)).1 hc]; norm_num
  have k : v ^ 2 * (1 - 1 / 3600 ^ 2) = 2 * g * h := by
    rw [Bern, e] at hb
    refine mul_left_cancel₀ hρ.ne' ?_
    linarith
  have h0 : 0 < 2 * g * h := by positivity
  have hv2 : 0 < v ^ 2 := by positivity
  refine ⟨e, (Real.sqrt_lt' hv).2 (by linarith), ?_⟩
  rw [← div_lt_iff₀' (by norm_num)]
  apply Real.lt_sqrt_of_sq_lt
  rw [div_pow, ← k, div_lt_iff₀ (by norm_num)]
  norm_num; linarith

example := naloga1_gladina 1000 ((3600 ^ 2 - 1) / 2) 100000 1 1 3600 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [Kont, presek, presek]; ring) (by norm_num [Bern])

/-- pomozno -/
theorem kor_v0 : |√(2 * 9.81 * 2) - 6.26418| < 0.00001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1, korak 3.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-hitrost
besedilo: »Začetna hitrost: $v_0 = \sqrt{2 \cdot 9{,}81 \cdot 2{,}00}\,\mathrm{m/s} \approx 6{,}26\,\mathrm{m/s}$.« -/
theorem naloga1_hitrost (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 9.81 p₀ 0 2 p₀ v 0) : v = √(2 * 9.81 * 2) ∧ |v - 6.26| < 0.005 := by
  have e := (torr hρ hv (by norm_num)).1 h
  have := abs_lt.1 kor_v0
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := naloga1_hitrost 1000 100000 (√(2 * 9.81 * 2)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)

/-- Naloga 1, korak 4.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-pretok
besedilo: »Presek odprtine $s = \pi(0{,}020\,\mathrm{m})^2/4 \approx 3{,}14 \cdot 10^{-4}\,\mathrm{m^2}$, začetni pretok $\Phi_V = s v_0 \approx 3{,}14 \cdot 10^{-4} \cdot 6{,}26\,\mathrm{m^3/s} \approx 1{,}97 \cdot 10^{-3}\,\mathrm{m^3/s} = 1{,}97\,\mathrm{L/s}$.« -/
theorem naloga1_pretok : presek 0.02 = π * 0.02 ^ 2 / 4 ∧ |presek 0.02 - 3.14 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧
    |(3.14 * 10 ^ (-4 : ℤ) * 6.26 : ℝ) - 1.97 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧ |presek 0.02 * √(2 * 9.81 * 2) - 1.97 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧
    (1.97 * 10 ^ (-3 : ℤ) : ℝ) = 1.97 * (1 / 1000) := by
  have p := pi_meji
  have k := abs_lt.1 kor_v0
  refine ⟨rfl, primer2_presek.2, by rw [abs_lt]; norm_num, ?_, by norm_num⟩
  rw [presek, abs_lt]
  generalize √(2 * 9.81 * 2) = V at *
  constructor <;> norm_num at * <;> nlinarith

/-- Naloga 1, korak 5: prostornina S h(t) se zmanjšuje za pretok s v s Torricellijevo hitrostjo v.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-enacba
besedilo: »Prostornina v rezervoarju se zmanjšuje za iztekajoči pretok: $S\,\dfrac{\mathrm{d}h}{\mathrm{d}t} = -s\sqrt{2gh}$.« -/
theorem naloga1_enacba (S s g t v ρ p₀ : ℝ) (h : ℝ → ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (hg : 0 ≤ g) (hh : 0 ≤ h t) (hd : DifferentiableAt ℝ h t) (hb : Bern ρ g p₀ 0 (h t) p₀ v 0)
    (hV : HasDerivAt (fun x => S * h x) (-(s * v)) t) : S * deriv h t = -(s * √(2 * g * h t)) := by
  rw [← (torr hρ hv (by positivity)).1 hb]
  exact (hd.hasDerivAt.const_mul S).unique hV

example := naloga1_enacba 1 1 2 0 2 1000 100000 (fun t => 1 - 2 * t) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by fun_prop) (by norm_num [Bern])
  (by simpa using ((hasDerivAt_id' (0 : ℝ)).const_mul 2).const_sub 1)

/-- Naloga 1, korak 6: ločitev spremenljivk in integracija za vsako rešitev enačbe.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-resitev
besedilo: »Ločimo spremenljivki, $\dfrac{\mathrm{d}h}{\sqrt{h}} = -\dfrac{s}{S}\sqrt{2g}\,\mathrm{d}t$, in integriramo od $H$ do $h$: $2(\sqrt{H} - \sqrt{h}) = \dfrac{s}{S}\sqrt{2g}\,t$, torej $t = \dfrac{S}{s}\sqrt{\dfrac{2}{g}}\,(\sqrt{H} - \sqrt{h})$.« -/
theorem naloga1_resitev {S s g H T : ℝ} {h : ℝ → ℝ} (hS : 0 < S) (hs : 0 < s) (hg : 0 < g) (i : Izteka S s g H T h) :
    (∀ t ∈ Ico 0 T, deriv h t / √(h t) = -(s / S) * √(2 * g)) ∧
      ∀ t ∈ Icc 0 T, 2 * (√H - √(h t)) = s / S * √(2 * g) * t ∧ t = S / s * √(2 / g) * (√H - √(h t)) := by
  refine ⟨fun t ht => ?_, iztek hS hs hg i⟩
  have q : 0 < √(h t) := Real.sqrt_pos.2 (i.poz t ht)
  have := i.enacba t ht
  rw [Real.sqrt_mul (by positivity)] at this
  field_simp; linarith

example := naloga1_resitev (by norm_num) (by norm_num) (by norm_num) (iztek_obstaja (S := 3600) (s := 1) (g := 9.81) (H := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem kor_2g : |√(2 / 9.81) - 0.451524| < 0.000001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem kor_2 : |√2 - 1.414214| < 0.000001 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Čas praznjenja rezervoarja s podatki lekcije.
pomozno -/
theorem cas {T t : ℝ} {h : ℝ → ℝ} (i : Izteka (presek 1.2) (presek 0.02) 9.81 2 T h) (ht : t ∈ Icc 0 T) :
    t = 3600 * √(2 / 9.81) * (√2 - √(h t)) := by
  have p : ∀ d : ℝ, 0 < d → 0 < presek d := fun d hd => by have := pi_pos; unfold presek; positivity
  have := (iztek (p _ (by norm_num)) (p _ (by norm_num)) (by norm_num) i t ht).2
  rwa [naloga1_razmerje.2.1, naloga1_razmerje.2.2] at this

/-- Naloga 1, korak 7: čas, ko je gladina na 1,00 m (natančno in z zaokroženim korenom).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-polovica
besedilo: »$\sqrt{2/g} = \sqrt{2/9{,}81}\,\mathrm{s/\sqrt{m}} \approx 0{,}4515\,\mathrm{s/\sqrt{m}}$. Do polovice višine: $t_{1/2} = 3600 \cdot 0{,}4515 \cdot (\sqrt{2{,}00} - \sqrt{1{,}00})\,\mathrm{s} \approx 673\,\mathrm{s} \approx 11{,}2\,\mathrm{min}$.« -/
theorem naloga1_polovica {T t : ℝ} {h : ℝ → ℝ} (i : Izteka (presek 1.2) (presek 0.02) 9.81 2 T h) (ht : t ∈ Icc 0 T) (hp : h t = 1) :
    |√(2 / 9.81) - 0.4515| < 0.00005 ∧ |3600 * 0.4515 * (√2 - √1) - 673| < 0.5 ∧ |t - 673| < 0.5 ∧ |t / 60 - 11.2| < 0.05 ∧ |(673 : ℝ) / 60 - 11.2| < 0.05 := by
  have a := abs_lt.1 kor_2g
  have b := abs_lt.1 kor_2
  have e : (√1 : ℝ) = 1 := by norm_num
  have c := cas i ht
  rw [hp, e] at c
  rw [e]
  generalize √(2 / 9.81) = x at *
  generalize √2 = y at *
  have t1 : 673 < t := by rw [c]; norm_num at *; nlinarith
  have t2 : t < 673.4 := by rw [c]; norm_num at *; nlinarith
  refine ⟨?_, ?_, ?_, ?_, by rw [abs_lt]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1, korak 8: čas izpraznitve.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-izpraznitev
besedilo: »Do izpraznitve ($h = 0$): $t = 3600 \cdot 0{,}4515 \cdot \sqrt{2{,}00}\,\mathrm{s} \approx 2299\,\mathrm{s} \approx 38{,}3\,\mathrm{min}$.« -/
theorem naloga1_izpraznitev {T t : ℝ} {h : ℝ → ℝ} (i : Izteka (presek 1.2) (presek 0.02) 9.81 2 T h) (ht : t ∈ Icc 0 T) (hp : h t = 0) :
    |3600 * 0.4515 * √2 - 2299| < 0.5 ∧ |t - 2299| < 0.5 ∧ |t / 60 - 38.3| < 0.05 ∧ |(2299 : ℝ) / 60 - 38.3| < 0.05 := by
  have a := abs_lt.1 kor_2g
  have b := abs_lt.1 kor_2
  have c := cas i ht
  rw [hp, Real.sqrt_zero, sub_zero] at c
  generalize √(2 / 9.81) = x at *
  generalize √2 = y at *
  have t1 : 2298.7 < t := by rw [c]; norm_num at *; nlinarith
  have t2 : t < 2298.9 := by rw [c]; norm_num at *; nlinarith
  refine ⟨?_, ?_, ?_, by rw [abs_lt]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1, odgovor: polovica višine izteče v manj kot tretjini časa praznjenja, za vsak rezervoar.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga1-tretjina
besedilo: »Prva polovica višine izteče v manj kot tretjini celotnega časa, ker je pri višji gladini hitrost iztekanja večja.« -/
theorem naloga1_tretjina {S s g H T t u : ℝ} {h : ℝ → ℝ} (hS : 0 < S) (hs : 0 < s) (hg : 0 < g) (hH : 0 < H) (i : Izteka S s g H T h) (ht : t ∈ Icc 0 T) (hu : u ∈ Icc 0 T)
    (h1 : h t = H / 2) (h2 : h u = 0) : t < u / 3 := by
  rw [(iztek hS hs hg i t ht).2, (iztek hS hs hg i u hu).2, h1, h2, Real.sqrt_zero, sub_zero]
  have c : 0 < S / s * √(2 / g) := by positivity
  have k : 2 / 3 * √H < √(H / 2) := by
    apply Real.lt_sqrt_of_sq_lt
    rw [mul_pow, Real.sq_sqrt hH.le]; linarith
  nlinarith

/-- Rešitev v trenutkih, ko je gladina na višini y² (0 ≤ y ≤ √H).
pomozno -/
theorem iztek_trenutek {S s g H : ℝ} (hS : 0 < S) (hs : 0 < s) (hg : 0 < g) (y : ℝ) (hy : 0 ≤ y) (hyH : y ≤ √H) :
    (√H - y) / (s / S * √(2 * g) / 2) ∈ Icc 0 (√H / (s / S * √(2 * g) / 2)) ∧
      (fun t => (√H - s / S * √(2 * g) / 2 * t) ^ 2) ((√H - y) / (s / S * √(2 * g) / 2)) = y ^ 2 := by
  have hc : 0 < s / S * √(2 * g) / 2 := by positivity
  generalize s / S * √(2 * g) / 2 = c at *
  refine ⟨⟨div_nonneg (by linarith) hc.le, (div_le_div_iff_of_pos_right hc).2 (by linarith)⟩, ?_⟩
  simp only; rw [mul_div_cancel₀ _ hc.ne']; ring

/-- pomozno -/
theorem pr (d : ℝ) (h : 0 < d) : 0 < presek d := by have := pi_pos; unfold presek; positivity

example := naloga1_polovica (iztek_obstaja (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) (by norm_num))
  ((iztek_trenutek (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) 1 (by norm_num) (by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num)).1)
  ((iztek_trenutek (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) 1 (by norm_num) (by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num)).2.trans (by norm_num))

example := naloga1_izpraznitev (iztek_obstaja (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) (by norm_num))
  ((iztek_trenutek (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) 0 (by norm_num) (by positivity)).1)
  ((iztek_trenutek (pr 1.2 (by norm_num)) (pr 0.02 (by norm_num)) (by norm_num) 0 (by norm_num) (by positivity)).2.trans (by norm_num))

example := naloga1_tretjina (S := 3600) (s := 1) (g := 9.81) (H := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (iztek_obstaja (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  ((iztek_trenutek (by norm_num) (by norm_num) (by norm_num) 1 (by norm_num) (by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num)).1)
  ((iztek_trenutek (by norm_num) (by norm_num) (by norm_num) 0 (by norm_num) (by positivity)).1)
  ((iztek_trenutek (by norm_num) (by norm_num) (by norm_num) 1 (by norm_num) (by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num)).2.trans (by norm_num))
  ((iztek_trenutek (by norm_num) (by norm_num) (by norm_num) 0 (by norm_num) (by positivity)).2.trans (by norm_num))

/-! ### Naloga 2: Bernoullijeva enačba in zaprt rezervoar -/

/-- Naloga 2, izrek.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-izrek
besedilo: »Izrek: naj bo tok stacionaren, tekočina nestisljiva in neviskozna, edina prostorninska sila pa teža. Potem je vzdolž tokovnice $p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{konst.}$« -/
theorem naloga2_izrek {ρ g dt dV : ℝ} {S p v z : ℝ → ℝ} {W : ℝ → ℝ → ℝ} (h : ∀ a b, Tok ρ g (S a) (p a) (v a) (z a) (S b) (p b) (v b) (z b) dt dV (W a b)) :
    ∃ K, ∀ a, p a + 1 / 2 * ρ * v a ^ 2 + ρ * g * z a = K := bernoulli h

example := naloga2_izrek (S := fun _ => 1) (p := fun a => 300000 - 1000 * 9.81 * a) (v := fun _ => 2) (z := fun a => a) (W := fun _ _ => 0) cev_zgled

/-- Naloga 2, korak 2: iz ohranitve mase in enake gostote sta premaknjeni prostornini v času dt enaki.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-prostornina
besedilo: »V času $\mathrm{d}t$ se na obeh koncih premakne prostornina $\mathrm{d}V = S_1v_1\,\mathrm{d}t = S_2v_2\,\mathrm{d}t$ (nestisljivost in kontinuiteta).« -/
theorem naloga2_prostornina (ρ S₁ v₁ S₂ v₂ dt : ℝ) (hρ : ρ ≠ 0) (h : ρ * (S₁ * (v₁ * dt)) = ρ * (S₂ * (v₂ * dt))) : S₁ * v₁ * dt = S₂ * v₂ * dt := by
  have := mul_left_cancel₀ hρ h; linarith

example := naloga2_prostornina 1000 1 2 2 1 0.1 (by norm_num) (by norm_num)

/-- Naloga 2, korak 3: delo tlačnih sil in delo teže (integral sile po višini).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-delo
besedilo: »Delo tlačnih sil je $p_1S_1v_1\,\mathrm{d}t - p_2S_2v_2\,\mathrm{d}t = (p_1 - p_2)\,\mathrm{d}V$; sile na plašču so pravokotne na hitrost, viskoznih sil ni. Delo teže je $-\rho\,\mathrm{d}V\,g(z_2 - z_1)$.« -/
theorem naloga2_delo (ρ g p₁ S₁ v₁ z₁ p₂ S₂ v₂ z₂ dt dV : ℝ) (h1 : dV = S₁ * v₁ * dt) (h2 : dV = S₂ * v₂ * dt) :
    p₁ * S₁ * v₁ * dt - p₂ * S₂ * v₂ * dt = (p₁ - p₂) * dV ∧ ∫ _ in z₁..z₂, -(ρ * dV * g) = -(ρ * dV * g * (z₂ - z₁)) :=
  ⟨by linear_combination -p₁ * h1 + p₂ * h2, by rw [intervalIntegral.integral_const, smul_eq_mul]; ring⟩

example := naloga2_delo 1000 9.81 300000 1 2 0 200000 2 1 6 0.1 0.2 (by norm_num) (by norm_num)

/-- Naloga 2, korak 5: energijska enačba je po deljenju z dV enakovredna Bernoullijevi.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-energija
besedilo: »Izrek o kinetični energiji: $(p_1 - p_2)\,\mathrm{d}V - \rho\,\mathrm{d}V\,g(z_2 - z_1) = \tfrac{1}{2}\rho\,\mathrm{d}V(v_2^2 - v_1^2)$. Delimo z $\mathrm{d}V$ in preuredimo, pa dobimo Bernoullijevo enačbo.« -/
theorem naloga2_energija (ρ g p₁ v₁ z₁ p₂ v₂ z₂ dV : ℝ) (h : dV ≠ 0) :
    (p₁ - p₂) * dV - ρ * dV * g * (z₂ - z₁) = 1 / 2 * ρ * dV * (v₂ ^ 2 - v₁ ^ 2) ↔
      p₁ + 1 / 2 * ρ * v₁ ^ 2 + ρ * g * z₁ = p₂ + 1 / 2 * ρ * v₂ ^ 2 + ρ * g * z₂ := by
  constructor
  · intro e; refine mul_right_cancel₀ h ?_; linear_combination e
  · intro e; linear_combination dV * e

example := naloga2_energija 1000 9.81 300000 1 0 (300000 - 1500 - 58860) 2 6 0.1 (by norm_num)

/-- Naloga 2, korak 6: zaprt rezervoar z nadtlakom D (v₁ = 0).
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-zaprt
besedilo: »Zaprt rezervoar: točka 1 na gladini ($p_0 + \Delta p$, $v_1 \approx 0$, ker je rezervoar velik, $z_1 = h$), točka 2 v curku ($p_0$, $v$, $z_2 = 0$): $p_0 + \Delta p + \rho g h = p_0 + \tfrac{1}{2}\rho v^2$, torej $v = \sqrt{2gh + 2\Delta p/\rho}$.« -/
theorem naloga2_zaprt (ρ g p₀ D h v : ℝ) (hρ : 0 < ρ) (hg : 0 ≤ g) (hh : 0 ≤ h) (hD : 0 ≤ D) (hv : 0 ≤ v) :
    (Bern ρ g (p₀ + D) 0 h p₀ v 0 ↔ p₀ + D + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2) ∧ (p₀ + D + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2 ↔ v = √(2 * g * h + 2 * D / ρ)) := by
  have a : Bern ρ g (p₀ + D) 0 h p₀ v 0 ↔ p₀ + D + ρ * g * h = p₀ + 1 / 2 * ρ * v ^ 2 := by rw [Bern]; constructor <;> intro <;> linarith
  exact ⟨a, a.symm.trans (izteka hρ hv (by positivity))⟩

example := naloga2_zaprt 1000 9.81 100000 50000 1 10.9 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 7: pri D = 0 dobimo Torricellijev izrek; D > 0 hitrost poveča, D < 0 zmanjša, pri D < −ρgh pa Bernoullijevi enačbi ne zadošča nobena hitrost.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-torricelli
besedilo: »Torricellijev izrek $v = \sqrt{2gh}$ je poseben primer za $\Delta p = 0$, ko je tlak na gladini enak tlaku ob curku. Tu ne velja: nadtlak hitrost poveča, podtlak jo zmanjša (pri $\Delta p < -\rho g h$ voda sploh ne izteka).« -/
theorem naloga2_torricelli (ρ g p₀ h : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hh : 0 < h) :
    (∀ v, 0 ≤ v → (Bern ρ g (p₀ + 0) 0 h p₀ v 0 ↔ v = √(2 * g * h))) ∧
      (∀ D v, 0 ≤ v → Bern ρ g (p₀ + D) 0 h p₀ v 0 → ((√(2 * g * h) < v ↔ 0 < D) ∧ (v < √(2 * g * h) ↔ D < 0))) ∧
      ∀ D, D < -(ρ * g * h) → ∀ v, ¬Bern ρ g (p₀ + D) 0 h p₀ v 0 := by
  refine ⟨fun v hv => by rw [add_zero]; exact torr hρ hv (by positivity), fun D v hv hb => ?_, fun D hD v hb => ?_⟩
  · have e : ρ * (v ^ 2 - 2 * g * h) = 2 * D := by rw [Bern] at hb; linarith
    rw [Real.sqrt_lt (by positivity) hv, Real.lt_sqrt hv]
    refine ⟨⟨fun a => by nlinarith, fun a => ?_⟩, ⟨fun a => by nlinarith, fun a => ?_⟩⟩
    · by_contra c; nlinarith
    · by_contra c; nlinarith
  · rw [Bern] at hb
    have : 0 ≤ ρ * v ^ 2 := by positivity
    linarith

example := naloga2_torricelli 1000 9.81 100000 1 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 8.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-stevilke
besedilo: »Številke: $2gh = 2 \cdot 9{,}81 \cdot 1{,}0\,\mathrm{m^2/s^2} = 19{,}62\,\mathrm{m^2/s^2}$; $2\Delta p/\rho = 2 \cdot 0{,}50 \cdot 10^5/1000\,\mathrm{m^2/s^2} = 100\,\mathrm{m^2/s^2}$; $v = \sqrt{119{,}62}\,\mathrm{m/s} \approx 10{,}9\,\mathrm{m/s}$.« -/
theorem naloga2_stevilke (p₀ v : ℝ) (hv : 0 ≤ v) (h : Bern 1000 9.81 (p₀ + 0.5 * 10 ^ 5) 0 1 p₀ v 0) :
    (2 * 9.81 * 1 : ℝ) = 19.62 ∧ (2 * (0.5 * 10 ^ 5) / 1000 : ℝ) = 100 ∧ v = √119.62 ∧ |v - 10.9| < 0.05 := by
  have e : v = √119.62 := by rw [(izteka (by norm_num) hv (by norm_num)).1 h]; norm_num
  refine ⟨by norm_num, by norm_num, e, ?_⟩
  rw [e]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := naloga2_stevilke 100000 (√(2 * 9.81 * 1 + 2 * (0.5 * 10 ^ 5) / 1000)) (by positivity) ((izteka (by norm_num) (by positivity) (by norm_num)).2 rfl)

/-- Naloga 2, odgovor: razmerje hitrosti je med 2,45 in 2,5; Torricellijeva vrednost je prava natanko pri D = 0.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#naloga2-odgovor
besedilo: »Odgovor: $v = \sqrt{2gh + 2\Delta p/\rho} \approx 10{,}9\,\mathrm{m/s}$, skoraj $2{,}5$-krat več kot po Torricelliju ($\sqrt{19{,}62} \approx 4{,}43\,\mathrm{m/s}$); Torricellijev izrek velja le, če je tlak nad gladino enak zunanjemu.« -/
theorem naloga2_odgovor : |√(2 * 9.81 * 1 + 2 * (0.5 * 10 ^ 5) / 1000) - 10.9| < 0.05 ∧ |√19.62 - 4.43| < 0.005 ∧
    2.45 * √19.62 < √119.62 ∧ √119.62 < 2.5 * √19.62 ∧
    ∀ ρ g p₀ D h : ℝ, 0 < ρ → 0 < g → 0 < h → (Bern ρ g (p₀ + D) 0 h p₀ (√(2 * g * h)) 0 ↔ p₀ + D = p₀) := by
  have b := abs_lt.1 (kor 119.62 10.937 0.001 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have c := abs_lt.1 (kor 19.62 4.4294 0.0001 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith, fun ρ g p₀ D h hρ hg hh => ?_⟩
  · rw [show (2 * 9.81 * 1 + 2 * (0.5 * 10 ^ 5) / 1000 : ℝ) = 119.62 by norm_num, abs_lt]; constructor <;> linarith
  · rw [Bern, Real.sq_sqrt (by positivity)]; constructor <;> intro <;> linarith

example := naloga2_odgovor.2.2.2.2 1000 9.81 100000 50000 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Pitotova cev: v točki zastoja je hitrost 0, tlak pa za ½ρv² večji.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#pitot
besedilo: »razlika zastojnega in statičnega tlaka je $\tfrac{1}{2}\rho v^2$, zato $240\,\mathrm{Pa}$ v zraku ($1{,}2\,\mathrm{kg/m^3}$) pomeni $20\,\mathrm{m/s}$.« -/
theorem pitot (ρ g z ps p v : ℝ) (hv : 0 ≤ v) (h : Bern ρ g p v z ps 0 z) : ps - p = 1 / 2 * ρ * v ^ 2 ∧ (ρ = 1.2 → ps - p = 240 → v = 20) := by
  rw [Bern] at h
  refine ⟨by linarith, fun h1 h2 => ?_⟩
  subst h1
  exact (sq_eq_sq₀ hv (by norm_num)).1 (by linarith)

example := pitot 1.2 9.81 0 100240 100000 20 (by norm_num) (by norm_num [Bern])

/-- Višina gladine iz nadtlaka na dnu; hidrostatska tehtnica (mase v gramih, prostornina v cm³, gostota vode 1 g/cm³): tehtnica v vodi kaže m' z m'g = mg − ρgV.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#nivo-in-gostota
besedilo: »$h = \Delta p/(\rho g)$: $14{,}7\,\mathrm{kPa}$ nad vodo pomeni $1{,}50\,\mathrm{m}$. S hidrostatsko tehtnico iz vzgona dobimo prostornino vzorca: $50{,}0\,\mathrm{g}$ na zraku in $31{,}5\,\mathrm{g}$ v vodi da $18{,}5\,\mathrm{cm^3}$ in gostoto $2{,}70\,\mathrm{g/cm^3}$ (aluminij)« -/
theorem nivo_in_gostota : (∀ (g ρ H h D : ℝ) (p : ℝ → ℝ), 0 < g → 0 < ρ → 0 ≤ h → Miruje g (fun _ => ρ) p H → p (H - h) - p H = D → h = D / (ρ * g)) ∧
    |(14700 : ℝ) / (1000 * 9.81) - 1.5| < 0.005 ∧
    ∀ g V : ℝ, 0 < g → 31.5 * g = 50 * g - 1 * g * V → V = 18.5 ∧ |50 / V - 2.7| < 0.005 := by
  refine ⟨fun g ρ H h D p hg hρ hh m e => ?_, by rw [abs_lt]; norm_num, fun g V hg e => ?_⟩
  · rw [hidro.1 m h hh] at e
    rw [eq_div_iff (by positivity)]; linarith
  · have : V = 18.5 := mul_left_cancel₀ hg.ne' (by linarith)
    refine ⟨this, ?_⟩
    rw [this, abs_lt]; norm_num

example := nivo_in_gostota.1 9.81 1000 5 3 _ _ (by norm_num) (by norm_num) (by norm_num) (mirna 9.81 1000 100000 5) rfl
example := nivo_in_gostota.2.2 9.81 18.5 (by norm_num) (by norm_num)

/-- Stisljiva tekočina: ravnovesje slojev z zvezno gostoto da dp/dz = −ρ(z)g, pri idealnem plinu s stalno temperaturo pa barometrsko enačbo.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#barometrska
besedilo: »Enačba $\mathrm{d}p/\mathrm{d}z = -\rho g$ iz Razlage velja tudi, ko $\rho$ ni stalna. Za idealni plin pri stalni temperaturi je $\rho = pM/(RT)$ in rešitev je barometrska enačba $p(z) = p_0\,e^{-Mgz/(RT)}$.« -/
theorem barometrska (g : ℝ) (ρ p : ℝ → ℝ) (hρ : Continuous ρ) (m : ∀ H, Miruje g ρ p H) :
    (∀ z, HasDerivAt p (-(ρ z * g)) z) ∧ ∀ M R T p₀ : ℝ, (∀ z, ρ z = p z * M / (R * T)) → p 0 = p₀ → ∀ z, p z = p₀ * exp (-(M * g * z) / (R * T)) := by
  have d : ∀ z, HasDerivAt p (-(ρ z * g)) z := fun z => sloj hρ (m (z + 1)) z (by linarith)
  refine ⟨d, fun M R T p₀ h h0 z => ?_⟩
  have e : ∀ z, HasDerivAt (fun z => exp (M * g * z / (R * T))) (exp (M * g * z / (R * T)) * (M * g / (R * T))) z := fun z =>
    ((((hasDerivAt_id' z).const_mul (M * g)).div_const (R * T)).exp).congr_deriv (by rw [mul_one])
  have k := stalna (f := fun z => p z * exp (M * g * z / (R * T))) (fun z => ((d z).mul (e z)).congr_deriv (by rw [h z]; ring)) z 0
  simp only [mul_zero, zero_div, exp_zero, mul_one, h0] at k
  rw [← k, mul_assoc, ← exp_add, neg_div, add_neg_cancel, exp_zero, mul_one]

/-- Zgled barometrske enačbe: p(z) = e^(−z).
pomozno -/
theorem barometer_zgled (H : ℝ) : Miruje 1 (fun z => exp (-z)) (fun z => exp (-z)) H := fun S a b _ _ _ => by
  have : ∫ z in a..b, exp (-z) = exp (-a) - exp (-b) := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun z => -exp (-z)) (fun x _ => ((hasDerivAt_neg' x).exp.neg).congr_deriv (by ring))
      ((by fun_prop : Continuous fun z : ℝ => exp (-z)).intervalIntegrable _ _)]; ring
  rw [this]; ring

example := (barometrska 1 (fun z => exp (-z)) (fun z => exp (-z)) (by fun_prop) barometer_zgled).2 1 1 1 1 (fun z => by simp) (by simp)

/-- Poiseuillov zakon: na valj tekočine s polmerom r deluje razlika tlakov D na čelni ploskvi πr² in viskozna sila η v'(r) na plašču 2πrl; ob steni hitrost 0. Od tod parabolični profil,
pretok je njegov integral po kolobarjih.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#poiseuille
besedilo: »V tanki cevi s polmerom $r$ in dolžino $l$ je pri laminarnem toku pretok $\Phi_V = \frac{\pi r^4\Delta p}{8\eta l}$« -/
theorem poiseuille (η l D R : ℝ) (v : ℝ → ℝ) (hη : 0 < η) (hl : 0 < l) (hR : 0 < R) (hc : ContinuousOn v (Icc 0 R)) (h0 : v R = 0)
    (hd : ∀ r ∈ Ioo 0 R, DifferentiableAt ℝ v r) (hs : ∀ r ∈ Ioo 0 R, D * (π * r ^ 2) + η * deriv v r * (2 * π * r * l) = 0) :
    ∫ r in (0 : ℝ)..R, 2 * π * r * v r = π * R ^ 4 * D / (8 * η * l) := by
  have hp := pi_pos
  have k : ∀ r ∈ Icc 0 R, v r = D * (R ^ 2 - r ^ 2) / (4 * η * l) := fun r hr => by
    have hc' : ContinuousOn (fun r => v r + D * r ^ 2 / (4 * η * l)) (Icc 0 R) := hc.add (by fun_prop)
    have q : ∀ x ∈ Ioo 0 R, HasDerivAt (fun r => v r + D * r ^ 2 / (4 * η * l)) 0 x := fun x hx => by
      have hx0 := hx.1
      refine ((hd x hx).hasDerivAt.add (((hasDerivAt_pow 2 x).const_mul D).div_const (4 * η * l))).congr_deriv ?_
      have := hs x hx
      have e : deriv v x = -(D * x / (2 * η * l)) := by
        have : π * x * (D * x + 2 * η * deriv v x * l) = 0 := by linear_combination this
        have := (mul_eq_zero.1 this).resolve_left (by positivity)
        field_simp; linarith
      rw [e]; push_cast; field_simp; ring
    rcases hr.2.eq_or_lt with rfl | hlt
    · rw [h0]; simp
    · obtain ⟨y, hy, e⟩ := exists_hasDerivAt_eq_slope (fun r => v r + D * r ^ 2 / (4 * η * l)) (fun _ => 0) hlt (hc'.mono (Icc_subset_Icc_left hr.1))
        (fun x hx => q x ⟨hr.1.trans_lt hx.1, hx.2⟩)
      rw [eq_comm, div_eq_zero_iff] at e
      have := e.resolve_right (by linarith)
      simp only [h0] at this
      field_simp at this ⊢; linarith
  rw [intervalIntegral.integral_congr (g := fun r => D * π / (2 * η * l) * (R ^ 2 * r - r ^ 3)) (fun r hr => by
    rw [uIcc_of_le hR.le] at hr
    simp only; rw [k r hr]; field_simp; norm_num; ring)]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, integral_id, integral_pow]
  field_simp; norm_num; ring

example := poiseuille 1 1 4 1 (fun r => 1 - r ^ 2) (by norm_num) (by norm_num) (by norm_num) (by fun_prop) (by norm_num) (fun r _ => by fun_prop)
  (fun r _ => by rw [(((hasDerivAt_pow 2 r).const_sub 1)).deriv]; push_cast; ring)

/-! ## Preveri se -/

/-- Napačna izbira je nadtlak na globini 1 m, pravi je desetkrat večji.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz1-kpa
besedilo: »Za faktor $10$ premalo: to je nadtlak na globini $1\,\mathrm{m}$. Preveri, ali si globino res vstavil v metrih.« -/
theorem kviz1_kpa {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1000) p H) :
    p (H - 1) - p H = 9.81 * 1000 ∧ p (H - 10) - p H = 10 * (p (H - 1) - p H) ∧ p (H - 1) - p H ≠ p (H - 10) - p H := by
  rw [hidro.1 m 1 (by norm_num), hidro.1 m 10 (by norm_num)]
  refine ⟨by ring, by ring, fun h => ?_⟩
  norm_num at h

example := kviz1_kpa (mirna 9.81 1000 101300 0)

/-- Napačna izbira 199 kPa je absolutni tlak pri zračnem tlaku 101,3 kPa, ne nadtlak.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz1-absolutni
besedilo: »To je absolutni tlak: nadtlaku si prištel še zračni tlak $p_0$, vprašanje pa sprašuje le po $\rho g h$.« -/
theorem kviz1_absolutni {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1000) p H) (h0 : p H = 1.013 * 10 ^ 5) :
    |p (H - 10) - 199 * 1000| < 500 ∧ p (H - 10) - p H = 1000 * 9.81 * 10 ∧ p (H - 10) - p H ≠ p (H - 10) := by
  rw [hidro.1 m 10 (by norm_num), h0]
  exact ⟨by rw [abs_lt]; norm_num, by ring, by norm_num⟩

example := kviz1_absolutni (mirna 9.81 1000 (1.013 * 10 ^ 5) 0) (by norm_num)

/-- trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz1
besedilo: »$\rho g h = 1000 \cdot 9{,}81 \cdot 10\,\mathrm{Pa} = 98{,}1\,\mathrm{kPa}$.« -/
theorem kviz1 {H : ℝ} {p : ℝ → ℝ} (m : Miruje 9.81 (fun _ => 1000) p H) : p (H - 10) - p H = 1000 * 9.81 * 10 ∧ (1000 * 9.81 * 10 : ℝ) = 98.1 * 1000 := by
  rw [hidro.1 m 10 (by norm_num)]; constructor <;> ring

example := kviz1 (mirna 9.81 1000 101300 0)

/-- trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz2
besedilo: »Iz $S_1v_1 = S_2v_2$ in $S \propto d^2$ sledi $v_2/v_1 = (d_1/d_2)^2 = 4$.« -/
theorem kviz2 (d v₁ v₂ : ℝ) (hd : 0 < d) (hv : 0 < v₁) (h : Kont d v₁ (d / 2) v₂) : v₂ / v₁ = (d / (d / 2)) ^ 2 ∧ (d / (d / 2)) ^ 2 = 4 := by
  rw [(kont (by positivity)).1 h]; constructor <;> field_simp; norm_num

example := kviz2 2 1.5 6 (by norm_num) (by norm_num) ((kont (by norm_num)).2 (by norm_num))

/-- Delež nad gladino je 40 %, potopljen pa 60 %.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz3-nad-gladino
besedilo: »To je delež nad gladino, $1 - 0{,}60$; vprašanje sprašuje po potopljenem delu.« -/
theorem kviz3_nad_gladino (g V Vp : ℝ) (hg : 0 < g) (hV : 0 < V) (h : 1000 * g * Vp = 600 * g * V) :
    (V - Vp) / V = 1 - 0.6 ∧ (1 - 0.6 : ℝ) = 0.4 ∧ Vp / V ≠ 0.4 := by
  have e : Vp = 0.6 * V := mul_left_cancel₀ hg.ne' (by linarith)
  have k : Vp / V = 0.6 := by rw [e]; field_simp
  rw [sub_div, div_self hV.ne', k]; norm_num

example := kviz3_nad_gladino 9.81 1 0.6 (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz3
besedilo: »V ravnovesju je vzgon enak teži: $\rho_v g V_{\text{pot}} = \rho_l g V$, torej $V_{\text{pot}}/V = 600/1000 = 0{,}60$.« -/
theorem kviz3 (g V Vp : ℝ) (hg : 0 < g) (hV : 0 < V) : (1000 * g * Vp = 600 * g * V ↔ Vp / V = 600 / 1000) ∧ (600 / 1000 : ℝ) = 0.6 := by
  refine ⟨?_, by norm_num⟩
  rw [div_eq_div_iff hV.ne' (by norm_num)]
  constructor
  · intro h; exact mul_left_cancel₀ hg.ne' (by linarith)
  · intro h; linear_combination g * h

example := kviz3 9.81 1 0.6 (by norm_num) (by norm_num)

/-- pomozno -/
theorem kor_5 : |√(2 * 9.81 * 5) - 9.9| < 0.05 := kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napačna izbira brez korena in faktorja 2.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz4-brez-korena
besedilo: »Izračunal si $gh \approx 49\,\mathrm{m^2/s^2}$ in pozabil faktor $2$ ter koren« -/
theorem kviz4_brez_korena (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 9.81 p₀ 0 5 p₀ v 0) :
    |(9.81 * 5 : ℝ) - 49| < 0.5 ∧ v = √(2 * (9.81 * 5)) ∧ v ≠ 9.81 * 5 := by
  have e := (torr hρ hv (by norm_num)).1 h
  have := abs_lt.1 kor_5
  refine ⟨by rw [abs_lt]; norm_num, by rw [e, mul_assoc], fun c => ?_⟩
  rw [e] at c; rw [c] at this; norm_num at this

/-- Napačna izbira brez faktorja 2; prava hitrost zadošča v² = 2gh.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz4-brez-dvojke
besedilo: »Izpustil si faktor $2$ pod korenom: $\sqrt{gh} \approx 7{,}0\,\mathrm{m/s}$. Hitrost je enaka kot pri prostem padu, $v^2 = 2gh$.« -/
theorem kviz4_brez_dvojke (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 9.81 p₀ 0 5 p₀ v 0) :
    |√(9.81 * 5) - 7| < 0.05 ∧ v ^ 2 = 2 * 9.81 * 5 ∧ v ≠ √(9.81 * 5) := by
  have e := (torr hρ hv (by norm_num)).1 h
  have a := kor (9.81 * 5) 7 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have := abs_lt.1 kor_5
  have b := abs_lt.1 a
  refine ⟨a, by rw [e, Real.sq_sqrt (by norm_num)], fun c => ?_⟩
  rw [e] at c; rw [c] at this; linarith

/-- trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz4
besedilo: »Po Torricelliju je $v = \sqrt{2gh} = \sqrt{2 \cdot 9{,}81 \cdot 5{,}0}\,\mathrm{m/s} \approx 9{,}9\,\mathrm{m/s}$.« -/
theorem kviz4 (ρ p₀ v : ℝ) (hρ : 0 < ρ) (hv : 0 ≤ v) (h : Bern ρ 9.81 p₀ 0 5 p₀ v 0) : v = √(2 * 9.81 * 5) ∧ |v - 9.9| < 0.05 := by
  have e := (torr hρ hv (by norm_num)).1 h
  exact ⟨e, by rw [e]; exact kor_5⟩

example := kviz4 1000 100000 (√(2 * 9.81 * 5)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)
example := kviz4_brez_dvojke 1000 100000 (√(2 * 9.81 * 5)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)
example := kviz4_brez_korena 1000 100000 (√(2 * 9.81 * 5)) (by norm_num) (by positivity) ((torr (by norm_num) (by positivity) (by norm_num)).2 rfl)

/-- Široko (1), ozko (2), enako široko (3) na isti višini.
trditev: UNI-ULFKKT-FIZ/kontinuitetna-in-bernoullijeva-enacba#kviz5
besedilo: »Iz $S_1v_1 = S_2v_2$ je hitrost v ozkem delu največja, iz Bernoullijeve enačbe na isti višini pa je tam tlak najmanjši.« -/
theorem kviz5 (ρ g z S s p₁ v₁ p₂ v₂ p₃ v₃ : ℝ) (hρ : 0 < ρ) (hs : 0 < s) (hS : s < S) (hv : 0 < v₁) (c12 : S * v₁ = s * v₂) (c23 : s * v₂ = S * v₃)
    (b12 : Bern ρ g p₁ v₁ z p₂ v₂ z) (b23 : Bern ρ g p₂ v₂ z p₃ v₃ z) : (v₁ < v₂ ∧ v₃ < v₂ ∧ v₁ = v₃) ∧ (p₂ < p₁ ∧ p₂ < p₃ ∧ p₁ = p₃) := by
  have e : v₁ = v₃ := mul_left_cancel₀ (by linarith : S ≠ 0) (by linarith)
  have a : v₁ < v₂ := by by_contra; nlinarith
  subst e
  have q := ((hitrost_in_tlak ρ g p₁ v₁ z p₂ v₂ z hρ hv.le (by linarith) b12).1 rfl).1 a
  rw [Bern] at b12 b23
  exact ⟨⟨a, a, rfl⟩, q, by linarith, by linarith⟩

example := kviz5 1000 9.81 0 2 1 300000 1 (300000 - 1500) 2 300000 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Bern]) (by norm_num [Bern])

end Evklid.Lekcije.UNI_ULFKKT_FIZ.KontinuitetnaInBernoullijevaEnacba
