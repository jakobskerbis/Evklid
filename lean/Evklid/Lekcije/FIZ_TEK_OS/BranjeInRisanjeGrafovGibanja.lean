/-
vir: content/lessons/FIZ-TEK-OS/branje-in-risanje-grafov-gibanja.md
sha256: 358075d40c6794a6eb653e110603144dce6eea4e63dba013ca4a6762bf25764a
Model: gibanje opišeta funkciji časa s (pot, lega) in v (hitrost); `Giblje s v` pove, da je v odvod s in da je v zvezna; pospešek je
odvod hitrosti (`Giblje v a`). Odsek grafa je premica skozi točki (t₁; y₁) in (t₂; y₂) (`premica`), njen naklon je `naklon` = Δy/Δt.
Ploščina pod grafom je integral. Pospeševanje iz mirovanja do V, stalna hitrost in zaviranje do 0 je `trapez t₁ t₂ t₃ V` (vrh med t₁
in t₂, konec ob t₃). Pri vrnitvi je pot integral velikosti |v|, sprememba lege pa integral v. Količine so realna števila v
enotah vrstice (m, s, m/s, m/s², cm); enote so izpuščene. Odčitki z risb so vzeti kot dane točke.
Ni v Leanu: risbe same in odčitavanje, zgodbe, navodila za risanje in reševanje, tangenta kot »premica, ki se krivulje le
dotakne« (uporabljen je odvod), simulacija kot orodje, razlage napak brez trditve o količinah (graf ni zemljevid).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.BranjeInRisanjeGrafovGibanja

/-- v je odvod s in je zvezna. -/
structure Giblje (s v : ℝ → ℝ) : Prop where
  odvod : ∀ t, HasDerivAt s (v t) t
  zvezna : Continuous v

/-- Naklon daljice med točkama (t₁; y₁) in (t₂; y₂). -/
noncomputable def naklon (t₁ y₁ t₂ y₂ : ℝ) : ℝ := (y₂ - y₁) / (t₂ - t₁)

/-- Premica skozi točki (t₁; y₁) in (t₂; y₂). -/
noncomputable def premica (t₁ y₁ t₂ y₂ t : ℝ) : ℝ :=
  y₁ + naklon t₁ y₁ t₂ y₂ * (t - t₁)

/-- Hitrost: od 0 do t₁ enakomerno raste do V, do t₂ je V, do t₃ enakomerno pada na 0. -/
noncomputable def trapez (t₁ t₂ t₃ V t : ℝ) : ℝ := min (V / t₁ * t) (min V (V / (t₃ - t₂) * (t₃ - t)))

/-- pomozno -/
theorem Giblje.pot {s v : ℝ → ℝ} (h : Giblje s v) (a b : ℝ) : ∫ t in a..b, v t = s b - s a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => h.odvod t) (h.zvezna.intervalIntegrable _ _)

/-- Za vsako zvezno hitrost obstaja gibanje (priča za primere).
pomozno -/
theorem prica (v : ℝ → ℝ) (hv : Continuous v) : Giblje (fun t => ∫ u in (0 : ℝ)..t, v u) v :=
  ⟨fun _ => intervalIntegral.integral_hasDerivAt_right (hv.intervalIntegrable _ _) (hv.stronglyMeasurableAtFilter _ _) hv.continuousAt, hv⟩

/-- pomozno -/
theorem lin (k n a b : ℝ) : ∫ t in a..b, (k * t + n) = k * (b ^ 2 - a ^ 2) / 2 + n * (b - a) := by
  rw [intervalIntegral.integral_add ((by fun_prop : Continuous fun t : ℝ => k * t).intervalIntegrable _ _)
    (continuous_const.intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_id, intervalIntegral.integral_const, smul_eq_mul]
  ring

/-- pomozno -/
theorem konst (c a b : ℝ) : ∫ _t in a..b, c = c * (b - a) := by
  rw [intervalIntegral.integral_const, smul_eq_mul, mul_comm]

/-- pomozno -/
theorem kt (k a b : ℝ) : ∫ t in a..b, k * t = k * (b ^ 2 - a ^ 2) / 2 := by
  have := lin k 0 a b
  simpa using this

/-- Gibanje s stalno hitrostjo.
pomozno -/
theorem Giblje.stalna {s : ℝ → ℝ} {c : ℝ} (h : Giblje s fun _ => c) (a b : ℝ) : s b - s a = c * (b - a) := by
  rw [← h.pot, konst]

/-- Gibanje iz mirovanja s hitrostjo k·t.
pomozno -/
theorem Giblje.raste {s : ℝ → ℝ} {k : ℝ} (h : Giblje s fun t => k * t) (a b : ℝ) : s b - s a = k * (b ^ 2 - a ^ 2) / 2 := by
  rw [← h.pot, kt]

/-- pomozno -/
theorem premica_odvod (t₁ y₁ t₂ y₂ t : ℝ) : HasDerivAt (premica t₁ y₁ t₂ y₂) (naklon t₁ y₁ t₂ y₂) t := by
  unfold premica
  simpa using (((hasDerivAt_id t).sub_const t₁).const_mul (naklon t₁ y₁ t₂ y₂)).const_add y₁

/-- pomozno -/
theorem premica_tocki {t₁ y₁ t₂ y₂ : ℝ} (h : t₁ ≠ t₂) : premica t₁ y₁ t₂ y₂ t₁ = y₁ ∧ premica t₁ y₁ t₂ y₂ t₂ = y₂ := by
  have : t₂ - t₁ ≠ 0 := sub_ne_zero.2 h.symm
  unfold premica naklon
  exact ⟨by simp, by field_simp; ring⟩

/-- pomozno -/
theorem trapez_zv (t₁ t₂ t₃ V : ℝ) : Continuous (trapez t₁ t₂ t₃ V) := by unfold trapez; fun_prop

/-- Oblika trapeza na treh odsekih.
pomozno -/
theorem trapez_deli {t₁ t₂ t₃ V : ℝ} (h₁ : 0 < t₁) (h₂ : t₁ ≤ t₂) (h₃ : t₂ < t₃) (hV : 0 ≤ V) (t : ℝ) :
    (t ≤ t₁ → trapez t₁ t₂ t₃ V t = V / t₁ * t) ∧ (t₁ ≤ t → t ≤ t₂ → trapez t₁ t₂ t₃ V t = V) ∧
    (t₂ ≤ t → trapez t₁ t₂ t₃ V t = V / (t₃ - t₂) * (t₃ - t)) := by
  have d : 0 < t₃ - t₂ := by linarith
  have k₁ : 0 ≤ V / t₁ := by positivity
  have k₂ : 0 ≤ V / (t₃ - t₂) := by positivity
  have e₁ : V / t₁ * t₁ = V := div_mul_cancel₀ _ h₁.ne'
  have e₂ : V / (t₃ - t₂) * (t₃ - t₂) = V := div_mul_cancel₀ _ d.ne'
  unfold trapez
  refine ⟨fun h => ?_, fun h h' => ?_, fun h => ?_⟩
  · have a := mul_le_mul_of_nonneg_left h k₁
    have b := mul_le_mul_of_nonneg_left (show t₃ - t₂ ≤ t₃ - t by linarith) k₂
    rw [min_eq_left (le_min (by linarith) (by linarith))]
  · have a := mul_le_mul_of_nonneg_left h k₁
    have b := mul_le_mul_of_nonneg_left (show t₃ - t₂ ≤ t₃ - t by linarith) k₂
    rw [min_eq_left (show V ≤ V / (t₃ - t₂) * (t₃ - t) by linarith), min_eq_right (by linarith)]
  · have a := mul_le_mul_of_nonneg_left (show t₁ ≤ t by linarith) k₁
    have b := mul_le_mul_of_nonneg_left (show t₃ - t ≤ t₃ - t₂ by linarith) k₂
    rw [min_eq_right (show V / (t₃ - t₂) * (t₃ - t) ≤ V by linarith), min_eq_right (by linarith)]

/-- Ploščine trikotnika, pravokotnika in trikotnika.
pomozno -/
theorem trapez_pl {t₁ t₂ t₃ V : ℝ} (h₁ : 0 < t₁) (h₂ : t₁ ≤ t₂) (h₃ : t₂ < t₃) (hV : 0 ≤ V) :
    ∫ t in (0 : ℝ)..t₁, trapez t₁ t₂ t₃ V t = t₁ * V / 2 ∧ ∫ t in t₁..t₂, trapez t₁ t₂ t₃ V t = (t₂ - t₁) * V ∧
    ∫ t in t₂..t₃, trapez t₁ t₂ t₃ V t = (t₃ - t₂) * V / 2 ∧
    ∫ t in (0 : ℝ)..t₃, trapez t₁ t₂ t₃ V t = V * ((t₃ + (t₂ - t₁)) / 2) := by
  have d : t₃ - t₂ ≠ 0 := by linarith
  have a : ∫ t in (0 : ℝ)..t₁, trapez t₁ t₂ t₃ V t = t₁ * V / 2 := by
    rw [intervalIntegral.integral_congr (g := fun t => V / t₁ * t) (fun t ht => ?_), kt]
    · field_simp; ring
    · rw [Set.uIcc_of_le h₁.le] at ht; exact (trapez_deli h₁ h₂ h₃ hV t).1 ht.2
  have b : ∫ t in t₁..t₂, trapez t₁ t₂ t₃ V t = (t₂ - t₁) * V := by
    rw [intervalIntegral.integral_congr (g := fun _ => V) (fun t ht => ?_), konst, mul_comm]
    rw [Set.uIcc_of_le h₂] at ht; exact (trapez_deli h₁ h₂ h₃ hV t).2.1 ht.1 ht.2
  have c : ∫ t in t₂..t₃, trapez t₁ t₂ t₃ V t = (t₃ - t₂) * V / 2 := by
    rw [intervalIntegral.integral_congr (g := fun t => -(V / (t₃ - t₂)) * t + V / (t₃ - t₂) * t₃) (fun t ht => ?_), lin]
    · field_simp; ring
    · rw [Set.uIcc_of_le h₃.le] at ht
      exact ((trapez_deli h₁ h₂ h₃ hV t).2.2 ht.1).trans (by ring)
  have z := trapez_zv t₁ t₂ t₃ V
  refine ⟨a, b, c, ?_⟩
  rw [← intervalIntegral.integral_add_adjacent_intervals (z.intervalIntegrable 0 t₂) (z.intervalIntegrable t₂ t₃),
    ← intervalIntegral.integral_add_adjacent_intervals (z.intervalIntegrable 0 t₁) (z.intervalIntegrable t₁ t₂), a, b, c]
  ring

/-! ## Graf poti -/

/-- Marko ob t = 2 na odseku A od (0; 0) do (4; 6): 3 m, na sredini odseka.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#marko-ob-2
besedilo: »točka leži na sredini odseka A.)*« -/
theorem marko_ob_2 : premica 0 0 4 6 2 = 3 ∧ (0 + 4 : ℝ) / 2 = 2 ∧ (0 + 6 : ℝ) / 2 = 3 := by norm_num [premica, naklon]

/-- Naklon je hitrost: pri gibanju s stalno hitrostjo v je v = Δs/Δt za vsak par časov.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#naklon-je-hitrost
besedilo: »$$v = \frac{\Delta s}{\Delta t}$$« -/
theorem naklon_je_hitrost (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Giblje s fun _ => v) (ht : t₁ ≠ t₂) :
    v = (s t₂ - s t₁) / (t₂ - t₁) := by
  rw [h.stalna, mul_div_cancel_right₀ _ (sub_ne_zero.2 ht.symm)]

example := naklon_je_hitrost _ 1.5 0 4 (prica _ continuous_const) (by norm_num)

/-- Odseka A in C: hitrosti 1,5 in 0,5; naklon premice je njen odvod (hitrost), strmejši odsek je hitrejši.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#odseka-a-in-c
besedilo: »V odseku A: $v = \dfrac{6\,\mathrm{m}}{4\,\mathrm{s}} = 1{,}5\,\mathrm{m/s}$. V odseku C je $\Delta s = 9\,\mathrm{m} - 6\,\mathrm{m} = 3\,\mathrm{m}$ in $\Delta t = 16\,\mathrm{s} - 10\,\mathrm{s} = 6\,\mathrm{s}$, zato $v = \dfrac{3\,\mathrm{m}}{6\,\mathrm{s}} = 0{,}5\,\mathrm{m/s}$. Strmejši odsek pomeni hitrejšo hojo.« -/
theorem odseka_a_in_c : naklon 0 0 4 6 = 6 / 4 ∧ (6 / 4 : ℝ) = 1.5 ∧ (9 - 6 : ℝ) = 3 ∧ (16 - 10 : ℝ) = 6 ∧
    naklon 10 6 16 9 = 3 / 6 ∧ (3 / 6 : ℝ) = 0.5 ∧ (0.5 : ℝ) < 1.5 ∧
    ∀ t₁ y₁ t₂ y₂ t, HasDerivAt (premica t₁ y₁ t₂ y₂) (naklon t₁ y₁ t₂ y₂) t :=
  ⟨by norm_num [naklon], by norm_num, by norm_num, by norm_num, by norm_num [naklon], by norm_num, by norm_num, premica_odvod⟩

/-- Odsek B: ves čas 6 m, Δs = 0, v = 0; vodoraven del grafa s(t) je mirovanje.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#odsek-b
besedilo: »Odsek je vodoraven: čas teče, pot pa ostaja $6\,\mathrm{m}$, torej je $\Delta s = 0$ in $v = 0$. Na grafu $s(t)$ vodoraven del pomeni **mirovanje**.« -/
theorem odsek_b : (∀ t, premica 4 6 10 6 t = 6) ∧ (6 - 6 : ℝ) = 0 ∧ naklon 4 6 10 6 = 0 ∧
    ∀ s v : ℝ → ℝ, Giblje s v → ((∀ t, s t = s 0) ↔ ∀ t, v t = 0) := by
  refine ⟨fun t => by norm_num [premica, naklon], by norm_num, by norm_num [naklon], fun s v h => ⟨fun hs t => ?_, fun hv t => ?_⟩⟩
  · have h1 := h.odvod t
    rw [show s = fun _ => s 0 from funext hs] at h1
    exact h1.unique (hasDerivAt_const _ _)
  · have h1 := h.pot 0 t
    simp only [hv, intervalIntegral.integral_zero] at h1; linarith

example := odsek_b.2.2.2 _ _ (prica (fun _ => 0) continuous_const)

/-! ## Graf hitrosti -/

/-- Vodoravna črta v = 0,2: v enakih časih enake poti; stal bi le pri v = 0.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#luka
besedilo: »Vodoravna črta na grafu $v(t)$ pri $0{,}2\,\mathrm{m/s}$ pomeni, da se pladenj ves čas giblje z enako hitrostjo: **enakomerno gibanje**. Pladenj bi stal le, če bi črta ležala na časovni osi, pri $v = 0$.« -/
theorem luka : (∀ s : ℝ → ℝ, Giblje s (fun _ => 0.2) → ∀ t h, s (t + h) - s t = 0.2 * h) ∧
    ∀ (s : ℝ → ℝ) (c : ℝ), Giblje s (fun _ => c) → ((∀ t, s t = s 0) ↔ c = 0) := by
  refine ⟨fun s h t d => by rw [h.stalna]; ring, fun s c h => ?_⟩
  rw [odsek_b.2.2.2 s _ h]; simp

example := luka.1 _ (prica _ continuous_const) 0 30
example := luka.2 _ 0.2 (prica _ continuous_const)

/-- Kuhar, ki stoji, ima graf hitrosti v = 0.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#kuhar-stoji
besedilo: »vodoravna črta na osi $t$, pri $v = 0$.)*« -/
theorem kuhar_stoji (s v : ℝ → ℝ) (h : Giblje s v) (hs : ∀ t, s t = s 0) (t : ℝ) : v t = 0 :=
  (odsek_b.2.2.2 s v h).1 hs t

example := kuhar_stoji (fun _ => 3) (fun _ => 0) ⟨fun t => hasDerivAt_const t 3, continuous_const⟩ (fun _ => rfl) 5

/-- Ploščini pravokotnikov: 6 m in 3 m, skupaj 9 m; pri stalni hitrosti je pot v·t.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#ploscina-je-pot
besedilo: »Pod odsekom A je pravokotnik s stranicama $4\,\mathrm{s}$ in $1{,}5\,\mathrm{m/s}$. Njegova ploščina je $4\,\mathrm{s} \cdot 1{,}5\,\mathrm{m/s} = 6\,\mathrm{m}$, kar je natanko pot v odseku A. To ni naključje: pri enakomernem gibanju je $s = v \cdot t$, to pa je ravno »višina krat širina«. Pod odsekom C je pravokotnik s ploščino $0{,}5\,\mathrm{m/s} \cdot 6\,\mathrm{s} = 3\,\mathrm{m}$. Skupaj $6\,\mathrm{m} + 3\,\mathrm{m} = 9\,\mathrm{m}$, enako kot na koncu grafa $s(t)$.« -/
theorem ploscina_je_pot : (∫ _t in (0 : ℝ)..4, (1.5 : ℝ)) = 4 * 1.5 ∧ (4 * 1.5 : ℝ) = 6 ∧ premica 0 0 4 6 4 - premica 0 0 4 6 0 = 6 ∧
    (∀ (s : ℝ → ℝ) (v t : ℝ), Giblje s (fun _ => v) → s t - s 0 = v * t ∧ ∫ _u in (0 : ℝ)..t, v = v * t) ∧
    (∫ _t in (10 : ℝ)..16, (0.5 : ℝ)) = 0.5 * 6 ∧ (0.5 * 6 : ℝ) = 3 ∧ (6 + 3 : ℝ) = 9 ∧ premica 10 6 16 9 16 = 9 := by
  simp only [konst]
  refine ⟨by norm_num, by norm_num, by norm_num [premica, naklon], fun s v t h => ⟨by rw [h.stalna]; ring, by ring⟩, by norm_num,
    by norm_num, by norm_num, by norm_num [premica, naklon]⟩

example := ploscina_je_pot.2.2.2.1 _ 1.5 4 (prica _ continuous_const)

/-- Pladenj v 30 s prepotuje 0,2·30 = 6.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#pladenj
besedilo: »Odgovor: $0{,}2\,\mathrm{m/s} \cdot 30\,\mathrm{s} = 6\,\mathrm{m}$, toliko pladenj prepotuje« -/
theorem pladenj (s : ℝ → ℝ) (h : Giblje s fun _ => 0.2) : ∫ _t in (0 : ℝ)..30, (0.2 : ℝ) = 0.2 * 30 ∧ (0.2 * 30 : ℝ) = 6 ∧ s 30 - s 0 = 6 := by
  rw [konst, h.stalna]; norm_num

example := pladenj _ (prica _ continuous_const)

/-- Naklon grafa hitrosti je pospešek (odvod hitrosti): a = Δv/Δt.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#pospesek
besedilo: »$$a = \frac{\Delta v}{\Delta t}$$« -/
theorem pospesek (v : ℝ → ℝ) (a t₁ t₂ : ℝ) (h : Giblje v fun _ => a) (ht : t₁ ≠ t₂) : a = (v t₂ - v t₁) / (t₂ - t₁) :=
  naklon_je_hitrost v a t₁ t₂ h ht

example := pospesek _ 0.5 0 4 (prica _ continuous_const) (by norm_num)

/-- Voziček: a = 0,5, trikotnik 4 m; ploščina je pot za vsako zvezno hitrost.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vozicek
besedilo: »Tu je $a = \dfrac{2\,\mathrm{m/s}}{4\,\mathrm{s}} = 0{,}5\,\mathrm{m/s^2}$. Ploščina pod grafom je zdaj trikotnik: $\dfrac{4\,\mathrm{s} \cdot 2\,\mathrm{m/s}}{2} = 4\,\mathrm{m}$. Pravilo »ploščina je pot« velja za vsako obliko grafa, ne le za pravokotnik.« -/
theorem vozicek : naklon 0 0 4 2 = 2 / 4 ∧ (2 / 4 : ℝ) = 0.5 ∧ (∫ t in (0 : ℝ)..4, 0.5 * t) = 4 * 2 / 2 ∧ (4 * 2 / 2 : ℝ) = 4 ∧
    ∀ s v : ℝ → ℝ, Giblje s v → ∀ a b, ∫ t in a..b, v t = s b - s a := by
  rw [kt]
  exact ⟨by norm_num [naklon], by norm_num, by norm_num, by norm_num, fun s v h => h.pot⟩

example := vozicek.2.2.2.2 _ _ (prica (fun t => 0.5 * t) (by fun_prop)) 0 4

/-- Hitrost vozička ves čas raste, v vsaki naslednji sekundi prevozi več; naklon grafa s(t) je hitrost.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vse-bolj-strma
besedilo: »Krivulja, ki je vse bolj strma. Naklon grafa $s(t)$ je hitrost, hitrost pa ves čas raste. V vsaki naslednji sekundi voziček prevozi več kot v prejšnji, zato se graf vse hitreje dviga.« -/
theorem vse_bolj_strma (s : ℝ → ℝ) (h : Giblje s fun t => 0.5 * t) : (∀ t, deriv s t = 0.5 * t) ∧
    (∀ t u : ℝ, t < u → 0.5 * t < 0.5 * u) ∧ ∀ t, s (t + 1) - s t < s (t + 2) - s (t + 1) := by
  refine ⟨fun t => (h.odvod t).deriv, fun t u htu => by linarith, fun t => ?_⟩
  rw [h.raste, h.raste]; nlinarith

example := vse_bolj_strma _ (prica _ (by fun_prop))
example := (vse_bolj_strma _ (prica _ (by fun_prop))).2.1 1 2 (by norm_num)

/-- Padajoča premica na grafu v(t): naklon in pospešek (odvod) sta negativna.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#zaviranje
besedilo: »telo enakomerno zavira; naklon in pospešek sta negativna.)*« -/
theorem zaviranje (t₁ v₁ t₂ v₂ : ℝ) (ht : t₁ < t₂) (hv : v₂ < v₁) (t : ℝ) :
    naklon t₁ v₁ t₂ v₂ < 0 ∧ deriv (premica t₁ v₁ t₂ v₂) t = naklon t₁ v₁ t₂ v₂ ∧ ∀ u, t < u → premica t₁ v₁ t₂ v₂ u < premica t₁ v₁ t₂ v₂ t := by
  have h : naklon t₁ v₁ t₂ v₂ < 0 := div_neg_of_neg_of_pos (by linarith) (by linarith)
  refine ⟨h, (premica_odvod ..).deriv, fun u hu => ?_⟩
  unfold premica; nlinarith

example := (zaviranje 7 1.2 8 0 (by norm_num) (by norm_num) 7).2.2 7.5 (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, obrazec: naklon grafa poti pri stalni hitrosti.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-obrazec
besedilo: »Hitrost je naklon grafa $s(t)$: $v = \dfrac{\Delta s}{\Delta t}$« -/
theorem primer1_obrazec (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Giblje s fun _ => v) (ht : t₁ ≠ t₂) :
    naklon t₁ (s t₁) t₂ (s t₂) = v ∧ v = (s t₂ - s t₁) / (t₂ - t₁) :=
  ⟨(naklon_je_hitrost s v t₁ t₂ h ht).symm, naklon_je_hitrost s v t₁ t₂ h ht⟩

example := primer1_obrazec _ 0.3 0 20 (prica _ continuous_const) (by norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-prvi
besedilo: »Prvi odsek: $v_1 = \dfrac{6\,\mathrm{m}}{20\,\mathrm{s}} = 0{,}3\,\mathrm{m/s}$.« -/
theorem primer1_prvi : naklon 0 0 20 6 = 6 / 20 ∧ (6 / 20 : ℝ) = 0.3 := by norm_num [naklon]

/-- Primer 1, korak 2: med 20 in 30 je pot stalna, to traja 10.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-stoji
besedilo: »Vodoraven del traja od $20$ do $30\,\mathrm{s}$, torej sesalnik stoji $10\,\mathrm{s}$« -/
theorem primer1_stoji : (∀ t, premica 20 6 30 6 t = 6) ∧ naklon 20 6 30 6 = 0 ∧ (30 - 20 : ℝ) = 10 :=
  ⟨fun t => by norm_num [premica, naklon], by norm_num [naklon], by norm_num⟩

/-- Primer 1, korak 3; 40 leži med 30 in 50.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-tretji
besedilo: »Tretji odsek ima naklon $v_3 = \dfrac{10\,\mathrm{m} - 6\,\mathrm{m}}{50\,\mathrm{s} - 30\,\mathrm{s}} = 0{,}2\,\mathrm{m/s}$; potrebujemo ga, ker $t = 40\,\mathrm{s}$ leži v tem odseku.« -/
theorem primer1_tretji : naklon 30 6 50 10 = (10 - 6) / (50 - 30) ∧ ((10 - 6) / (50 - 30) : ℝ) = 0.2 ∧ (30 : ℝ) ≤ 40 ∧ (40 : ℝ) ≤ 50 := by
  norm_num [naklon]

/-- Primer 1, korak 4.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-pot
besedilo: »Od $30$ do $40\,\mathrm{s}$ prevozi še $0{,}2\,\mathrm{m/s} \cdot 10\,\mathrm{s} = 2\,\mathrm{m}$, skupaj $6\,\mathrm{m} + 2\,\mathrm{m} = 8\,\mathrm{m}$.« -/
theorem primer1_pot : premica 30 6 50 10 40 - 6 = 0.2 * 10 ∧ (0.2 * 10 : ℝ) = 2 ∧ (6 + 2 : ℝ) = 8 ∧ premica 30 6 50 10 40 = 8 := by
  norm_num [premica, naklon]

/-- Primer 1, odgovor.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer1-odgovor
besedilo: »v prvih $20\,\mathrm{s}$ vozi s hitrostjo $0{,}3\,\mathrm{m/s}$, stoji $10\,\mathrm{s}$, do $t = 40\,\mathrm{s}$ pa prevozi $8\,\mathrm{m}$.« -/
theorem primer1_odgovor : naklon 0 0 20 6 = 0.3 ∧ (30 - 20 : ℝ) = 10 ∧ premica 30 6 50 10 40 = 8 := by norm_num [premica, naklon]

/-! ## Primer 2 -/

/-- Primer 2, obrazec: pospešek pri stalnem naraščanju, pot je ploščina treh likov.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-obrazec
besedilo: »$a = \dfrac{\Delta v}{\Delta t}$; pot je ploščina pod grafom $v(t)$ (trikotnik, pravokotnik, trikotnik)« -/
theorem primer2_obrazec (s : ℝ → ℝ) (t₁ t₂ t₃ V : ℝ) (h₁ : 0 < t₁) (h₂ : t₁ ≤ t₂) (h₃ : t₂ < t₃) (hV : 0 ≤ V) (h : Giblje s (trapez t₁ t₂ t₃ V)) :
    (∀ t ≤ t₁, trapez t₁ t₂ t₃ V t = (V - 0) / (t₁ - 0) * t) ∧
    s t₃ - s 0 = t₁ * V / 2 + (t₂ - t₁) * V + (t₃ - t₂) * V / 2 := by
  refine ⟨fun t ht => by rw [(trapez_deli h₁ h₂ h₃ hV t).1 ht]; ring_nf, ?_⟩
  rw [← h.pot, (trapez_pl h₁ h₂ h₃ hV).2.2.2]; ring

example := primer2_obrazec _ 2 7 8 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prica _ (trapez_zv ..))
example := (primer2_obrazec _ 2 7 8 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prica _ (trapez_zv ..))).1 1 (by norm_num)

/-- Primer 2, korak 1: graf hitrosti gre skozi (0; 0), (2; 1,2), do 7 je vodoraven, do (8; 0) premica.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-graf
besedilo: »Graf $v(t)$: premica od $(0; 0)$ do $(2\,\mathrm{s}; 1{,}2\,\mathrm{m/s})$, vodoravna črta do $t = 7\,\mathrm{s}$, nato premica do $(8\,\mathrm{s}; 0)$« -/
theorem primer2_graf : trapez 2 7 8 1.2 0 = 0 ∧ trapez 2 7 8 1.2 2 = 1.2 ∧ trapez 2 7 8 1.2 8 = 0 ∧
    (∀ t ≤ 2, trapez 2 7 8 1.2 t = premica 0 0 2 1.2 t) ∧ (∀ t, 2 ≤ t → t ≤ 7 → trapez 2 7 8 1.2 t = 1.2) ∧
    ∀ t, 7 ≤ t → trapez 2 7 8 1.2 t = premica 7 1.2 8 0 t := by
  have h := trapez_deli (t₁ := 2) (t₂ := 7) (t₃ := 8) (V := 1.2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [(h 0).1 (by norm_num)]; norm_num, (h 2).2.1 (by norm_num) (by norm_num), by rw [(h 8).2.2 (by norm_num)]; norm_num,
    fun t ht => ?_, fun t => (h t).2.1, fun t ht => ?_⟩
  · rw [(h t).1 ht]; unfold premica naklon; ring
  · rw [(h t).2.2 ht]; unfold premica naklon; ring

example := primer2_graf.2.2.2.1 1 (by norm_num)
example := primer2_graf.2.2.2.2.1 5 (by norm_num) (by norm_num)
example := primer2_graf.2.2.2.2.2 7.5 (by norm_num)

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-pospesek
besedilo: »Pospešek: $a = \dfrac{1{,}2\,\mathrm{m/s}}{2\,\mathrm{s}} = 0{,}6\,\mathrm{m/s^2}$.« -/
theorem primer2_pospesek : naklon 0 0 2 1.2 = 1.2 / 2 ∧ (1.2 / 2 : ℝ) = 0.6 := by norm_num [naklon]

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-prvi-trikotnik
besedilo: »Prvi trikotnik: $s_1 = \dfrac{2\,\mathrm{s} \cdot 1{,}2\,\mathrm{m/s}}{2} = 1{,}2\,\mathrm{m}$.« -/
theorem primer2_prvi_trikotnik : (∫ t in (0 : ℝ)..2, trapez 2 7 8 1.2 t) = 2 * 1.2 / 2 ∧ (2 * 1.2 / 2 : ℝ) = 1.2 :=
  ⟨(trapez_pl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1, by norm_num⟩

/-- Primer 2, korak 4.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-pravokotnik
besedilo: »Pravokotnik: $s_2 = 5\,\mathrm{s} \cdot 1{,}2\,\mathrm{m/s} = 6\,\mathrm{m}$.« -/
theorem primer2_pravokotnik : (∫ t in (2 : ℝ)..7, trapez 2 7 8 1.2 t) = 5 * 1.2 ∧ (5 * 1.2 : ℝ) = 6 :=
  ⟨(trapez_pl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1.trans (by norm_num), by norm_num⟩

/-- Primer 2, korak 5.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-drugi-trikotnik
besedilo: »Drugi trikotnik: $s_3 = \dfrac{1\,\mathrm{s} \cdot 1{,}2\,\mathrm{m/s}}{2} = 0{,}6\,\mathrm{m}$.« -/
theorem primer2_drugi_trikotnik : (∫ t in (7 : ℝ)..8, trapez 2 7 8 1.2 t) = 1 * 1.2 / 2 ∧ (1 * 1.2 / 2 : ℝ) = 0.6 :=
  ⟨(trapez_pl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.1.trans (by norm_num), by norm_num⟩

/-- Primer 2, korak 6.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-skupaj
besedilo: »Seštejemo, ker se odseki nadaljujejo drug za drugim: $s = 1{,}2\,\mathrm{m} + 6\,\mathrm{m} + 0{,}6\,\mathrm{m} = 7{,}8\,\mathrm{m}$.« -/
theorem primer2_skupaj : (∫ t in (0 : ℝ)..8, trapez 2 7 8 1.2 t) = 1.2 + 6 + 0.6 ∧ (1.2 + 6 + 0.6 : ℝ) = 7.8 :=
  ⟨(trapez_pl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2.trans (by norm_num), by norm_num⟩

/-- Primer 2, odgovor za vsako gibanje s tem grafom hitrosti.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer2-odgovor
besedilo: »natakar pospešuje z $0{,}6\,\mathrm{m/s^2}$, miza je $7{,}8\,\mathrm{m}$ od kuhinje.« -/
theorem primer2_odgovor (s : ℝ → ℝ) (h : Giblje s (trapez 2 7 8 1.2)) :
    deriv (premica 0 0 2 1.2) 1 = 0.6 ∧ (∀ t ≤ 2, trapez 2 7 8 1.2 t = premica 0 0 2 1.2 t) ∧ s 8 - s 0 = 7.8 := by
  refine ⟨by rw [(premica_odvod ..).deriv]; norm_num [naklon], primer2_graf.2.2.2.1, ?_⟩
  rw [← h.pot, primer2_skupaj.1]; norm_num

example := primer2_odgovor _ (prica _ (trapez_zv ..))
example := (primer2_odgovor _ (prica _ (trapez_zv ..))).2.1 1 (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazec: pot je v_max·(t + t_e)/2, kjer je t_e = t₂ − t₁ čas s stalno hitrostjo; pospešek pri pospeševanju 2 s je v_max/2.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer3-obrazec
besedilo: »Ploščina trapeza pod grafom $v(t)$: $s = v_{\max} \cdot \dfrac{t + t_\mathrm{e}}{2}$, kjer je $t_\mathrm{e}$ čas vožnje s stalno hitrostjo; nato $a = \dfrac{v_{\max}}{2\,\mathrm{s}}$« -/
theorem primer3_obrazec (s : ℝ → ℝ) (t₂ t te V : ℝ) (h₂ : 2 ≤ t₂) (h₃ : t₂ < t) (hV : 0 ≤ V) (he : te = t₂ - 2) (h : Giblje s (trapez 2 t₂ t V)) :
    s t - s 0 = V * ((t + te) / 2) ∧ naklon 0 0 2 (trapez 2 t₂ t V 2) = V / 2 := by
  refine ⟨by rw [← h.pot, (trapez_pl (by norm_num) h₂ h₃ hV).2.2.2, he], ?_⟩
  rw [(trapez_deli (by norm_num) h₂ h₃ hV 2).2.1 le_rfl h₂]; norm_num [naklon]

example := primer3_obrazec _ 6 8 4 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prica _ (trapez_zv ..))

/-- Primer 3, korak 2.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer3-cas
besedilo: »Čas stalne hitrosti: $t_\mathrm{e} = 8\,\mathrm{s} - 2\,\mathrm{s} - 2\,\mathrm{s} = 4\,\mathrm{s}$.« -/
theorem primer3_cas : (8 - 2 - 2 : ℝ) = 4 ∧ (8 - 2 : ℝ) - 2 = 4 := by norm_num

/-- Primer 3, korak 3: pogoj, da je pot 6 m, je enačba za višino trapeza.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer3-enacba
besedilo: »Višina trapeza je neznana $v_{\max}$, ploščina pa mora biti pot $6\,\mathrm{m}$: $v_{\max} \cdot \dfrac{8\,\mathrm{s} + 4\,\mathrm{s}}{2} = 6\,\mathrm{m}$.« -/
theorem primer3_enacba (s : ℝ → ℝ) (V : ℝ) (hV : 0 ≤ V) (h : Giblje s (trapez 2 6 8 V)) : s 8 - s 0 = 6 ↔ V * ((8 + 4) / 2) = 6 := by
  rw [← h.pot, (trapez_pl (by norm_num) (by norm_num) (by norm_num) hV).2.2.2]; norm_num

example := primer3_enacba _ 1 (by norm_num) (prica _ (trapez_zv ..))

/-- Primer 3, rešitev: v_max = 1 in a = 0,5 sta edina.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#primer3-resitev
besedilo: »Iz $v_{\max} \cdot 6\,\mathrm{s} = 6\,\mathrm{m}$ sledi $v_{\max} = 1\,\mathrm{m/s}$. Pospešek: $a = \dfrac{1\,\mathrm{m/s}}{2\,\mathrm{s}} = 0{,}5\,\mathrm{m/s^2}$. Dvigalo vozi največ $1\,\mathrm{m/s}$ in na začetku pospešuje z $0{,}5\,\mathrm{m/s^2}$.« -/
theorem primer3_resitev : (∀ (s : ℝ → ℝ) (V a : ℝ), 0 ≤ V → Giblje s (trapez 2 6 8 V) →
      ((s 8 - s 0 = 6 ∧ a = V / 2) ↔ (V = 1 ∧ a = 0.5))) ∧ (∀ V : ℝ, V * 6 = 6 ↔ V = 1) ∧ (1 / 2 : ℝ) = 0.5 ∧ ∀ t, trapez 2 6 8 1 t ≤ 1 := by
  refine ⟨fun s V a hV h => ?_, fun V => by constructor <;> intro h <;> linarith, by norm_num,
    fun t => (min_le_right _ _).trans (min_le_left _ _)⟩
  rw [primer3_enacba s V hV h]
  constructor
  · rintro ⟨h1, h2⟩
    have : V = 1 := by linarith
    exact ⟨this, by rw [h2, this]; norm_num⟩
  · rintro ⟨rfl, rfl⟩; norm_num

example := primer3_resitev.1 _ 1 0.5 (by norm_num) (prica _ (trapez_zv ..))

/-! ## Pogoste napake -/

/-- Vodoraven s(t) je mirovanje, vodoraven v(t) enakomerno gibanje; na v(t) telo ob času t miruje natanko tam, kjer je v(t) = 0.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#napaka-vodoravno
besedilo: »Vodoravni del grafa $s(t)$ pomeni mirovanje, vodoravni del grafa $v(t)$ pa enakomerno gibanje. Telo na grafu $v(t)$ stoji samo, kjer je črta na osi $t$« -/
theorem napaka_vodoravno : (∀ s v : ℝ → ℝ, Giblje s v → ((∀ t, s t = s 0) ↔ ∀ t, v t = 0)) ∧
    (∀ (s : ℝ → ℝ) (c : ℝ), Giblje s (fun _ => c) → ∀ t h, s (t + h) - s t = c * h) ∧
    ∀ s v : ℝ → ℝ, Giblje s v → ∀ t, deriv s t = 0 ↔ v t = 0 :=
  ⟨odsek_b.2.2.2, fun s c h t d => by rw [h.stalna]; ring, fun s v h t => by rw [(h.odvod t).deriv]⟩

example := napaka_vodoravno.1 _ _ (prica (fun _ => 1) continuous_const)
example := napaka_vodoravno.2.1 _ 0.2 (prica _ continuous_const) 0 1
example := napaka_vodoravno.2.2 _ _ (prica (fun _ => 1) continuous_const) 0

/-- Količnik s/t na koncu odseka je naklon le, če gre premica odseka skozi izhodišče.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#napaka-ena-tocka
besedilo: »Pri odseku, ki se ne začne v izhodišču, učenec računa $v = \dfrac{s}{t}$ z vrednostmi na koncu odseka. Prav je razmerje **sprememb** $\dfrac{\Delta s}{\Delta t}$: od konca odseka odštej njegov začetek.« -/
theorem napaka_ena_tocka (t₁ s₁ t₂ s₂ : ℝ) (h : 0 < t₁) (ht : t₁ < t₂) : s₂ / t₂ = naklon t₁ s₁ t₂ s₂ ↔ premica t₁ s₁ t₂ s₂ 0 = 0 := by
  have h1 : t₂ ≠ 0 := by linarith
  have h2 : t₂ - t₁ ≠ 0 := by linarith
  have e : premica t₁ s₁ t₂ s₂ 0 = (s₁ * t₂ - s₂ * t₁) / (t₂ - t₁) := by unfold premica naklon; field_simp; ring
  rw [e, naklon, div_eq_div_iff h1 h2, div_eq_iff h2]
  constructor <;> intro h <;> linarith

example := napaka_ena_tocka 10 4 30 8 (by norm_num) (by norm_num)

/-- Pospeševanje iz mirovanja do v v času t: pot je polovica t·v; brez deljenja z 2 je dvakrat prevelika.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#napaka-trikotnik
besedilo: »Pri pospeševanju iz mirovanja je pot polovica produkta $t \cdot v$, ker je lik pod grafom trikotnik. Kdor pozabi deliti z $2$, dobi dvakrat preveliko pot.« -/
theorem napaka_trikotnik (t v : ℝ) (ht : 0 < t) : (∫ u in (0 : ℝ)..t, v / t * u) = t * v / 2 ∧ t * v = 2 * (t * v / 2) := by
  rw [kt]; exact ⟨by field_simp; ring, by ring⟩

example := napaka_trikotnik 4 2 (by norm_num)

/-- Enaka hitrost ob t ne pomeni enake lege; pri istem začetku je srečanje natanko tam, kjer sta ploščini enaki.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#napaka-presecisce
besedilo: »Če se grafa hitrosti dveh vozičkov sekata, imata takrat **enako hitrost**, ne pa nujno enake lege. Za srečanje potrebujeta enako lego: preberi jo z grafa $s(t)$ ali, če vozička začneta na istem mestu, primerjaj ploščini pod grafoma $v(t)$.« -/
theorem napaka_presecisce : (∃ s₁ v₁ s₂ v₂ : ℝ → ℝ, Giblje s₁ v₁ ∧ Giblje s₂ v₂ ∧ s₁ 0 = s₂ 0 ∧ v₁ 1 = v₂ 1 ∧ s₁ 1 ≠ s₂ 1) ∧
    ∀ s₁ v₁ s₂ v₂ : ℝ → ℝ, Giblje s₁ v₁ → Giblje s₂ v₂ → s₁ 0 = s₂ 0 →
      ∀ t, s₁ t = s₂ t ↔ ∫ u in (0 : ℝ)..t, v₁ u = ∫ u in (0 : ℝ)..t, v₂ u := by
  constructor
  · refine ⟨_, _, _, _, prica (fun _ => 1) continuous_const, prica (fun t => 1 * t) (by fun_prop), by simp, by norm_num, ?_⟩
    simp only [konst, kt]; norm_num
  · intro s₁ v₁ s₂ v₂ h₁ h₂ h0 t
    rw [h₁.pot, h₂.pot, h0]; exact sub_left_inj.symm

example := napaka_presecisce.2 _ _ _ _ (prica (fun _ => 1) continuous_const) (prica (fun t => 1 * t) (by fun_prop)) (by simp) 2

/-! ## Povzetek -/

/-- Povzetek, graf poti: naklon je hitrost, vodoraven del mirovanje, strmejši del večja hitrost.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#povzetek-poti
besedilo: »Graf $s(t)$: naklon $\dfrac{\Delta s}{\Delta t}$ je hitrost; vodoraven del pomeni mirovanje, strmejši del večjo hitrost.« -/
theorem povzetek_poti (s u : ℝ → ℝ) (v w t₁ t₂ : ℝ) (h : Giblje s fun _ => v) (h' : Giblje u fun _ => w) (ht : t₁ < t₂) :
    naklon t₁ (s t₁) t₂ (s t₂) = v ∧ (s t₁ = s t₂ ↔ v = 0) ∧
    (naklon t₁ (s t₁) t₂ (s t₂) < naklon t₁ (u t₁) t₂ (u t₂) ↔ v < w) := by
  have a := (naklon_je_hitrost s v t₁ t₂ h ht.ne).symm
  have b := (naklon_je_hitrost u w t₁ t₂ h' ht.ne).symm
  refine ⟨a, ?_, by unfold naklon; rw [a, b]⟩
  have := h.stalna t₁ t₂
  constructor
  · intro e
    rw [e, sub_self] at this
    rcases mul_eq_zero.1 this.symm with h | h
    · exact h
    · linarith
  · intro e; rw [e, zero_mul] at this; linarith

example := povzetek_poti _ _ 0.5 1.5 0 4 (prica _ continuous_const) (prica _ continuous_const) (by norm_num)

/-- Povzetek, graf hitrosti: vodoravna črta je enakomerno gibanje, na osi mirovanje, naklon je pospešek.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#povzetek-hitrosti
besedilo: »Graf $v(t)$: vodoravna črta je enakomerno gibanje, na osi $t$ pa mirovanje; naklon $\dfrac{\Delta v}{\Delta t}$ je pospešek.« -/
theorem povzetek_hitrosti : (∀ (s : ℝ → ℝ) (c : ℝ), Giblje s (fun _ => c) → (∀ t h, s (t + h) - s t = c * h) ∧ (c = 0 → ∀ t, s t = s 0)) ∧
    ∀ (v : ℝ → ℝ) (a t₁ t₂ : ℝ), Giblje v (fun _ => a) → t₁ ≠ t₂ → (v t₂ - v t₁) / (t₂ - t₁) = a :=
  ⟨fun s c h => ⟨fun t d => by rw [h.stalna]; ring, (luka.2 s c h).2⟩, fun v a t₁ t₂ h ht => (pospesek v a t₁ t₂ h ht).symm⟩

example := (povzetek_hitrosti.1 _ 0 (prica _ continuous_const)).2 rfl
example := povzetek_hitrosti.2 _ 0.5 0 4 (prica _ continuous_const) (by norm_num)

/-- Povzetek: ploščina pod v(t) je pot; pravokotnik, trikotnik (deljeno z 2), trapez.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#povzetek-ploscina
besedilo: »Ploščina pod grafom $v(t)$ je pot (pravokotnik, trikotnik, trapez); pri trikotniku ne pozabi deliti z $2$.« -/
theorem povzetek_ploscina (t V : ℝ) (ht : 0 < t) : (∀ s v : ℝ → ℝ, Giblje s v → ∫ u in (0 : ℝ)..t, v u = s t - s 0) ∧
    ∫ _u in (0 : ℝ)..t, V = t * V ∧ ∫ u in (0 : ℝ)..t, V / t * u = t * V / 2 ∧
    ∀ t₁ t₂ : ℝ, 0 < t₁ → t₁ ≤ t₂ → t₂ < t → 0 ≤ V → ∫ u in (0 : ℝ)..t, trapez t₁ t₂ t V u = V * ((t + (t₂ - t₁)) / 2) :=
  ⟨fun s v h => h.pot 0 t, by rw [konst]; ring, (napaka_trikotnik t V ht).1, fun t₁ t₂ h₁ h₂ h₃ hV => (trapez_pl h₁ h₂ h₃ hV).2.2.2⟩

example := (povzetek_ploscina 8 1.2 (by norm_num)).1 _ _ (prica _ (trapez_zv 2 7 8 1.2))
example := (povzetek_ploscina 8 1.2 (by norm_num)).2.2.2 2 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pri pospešku a > 0 iz mirovanja naklon grafa s(t) (odvod) ves čas raste.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#povzetek-krivulja
besedilo: »Pri pospešenem gibanju je graf $s(t)$ krivulja, ki postaja vse bolj strma.« -/
theorem povzetek_krivulja (s : ℝ → ℝ) (a : ℝ) (ha : 0 < a) (h : Giblje s fun t => a * t) :
    StrictMono (deriv s) ∧ ∀ t, 0 < t → naklon 0 (s 0) t (s t) < naklon t (s t) (2 * t) (s (2 * t)) := by
  have e : deriv s = fun t => a * t := funext fun t => (h.odvod t).deriv
  refine ⟨by rw [e]; exact fun x y hxy => mul_lt_mul_of_pos_left hxy ha, fun t ht => ?_⟩
  unfold naklon
  rw [h.raste, h.raste, show 2 * t - t = t by ring, sub_zero]
  refine div_lt_div_of_pos_right ?_ ht
  have : 0 < a * t ^ 2 := by positivity
  nlinarith

example := (povzetek_krivulja _ 0.5 (by norm_num) (prica _ (by fun_prop))).2 1 (by norm_num)

/-! ## Na sliki in bolj natančno -/

/-- Tabela gibanj: v = 0.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#tabela-mirovanje
besedilo: »| $v = 0$ | vodoravno | na osi |« -/
theorem tabela_mirovanje (s v : ℝ → ℝ) (h : Giblje s v) (hv : ∀ t, v t = 0) (t : ℝ) : s t = s 0 := (odsek_b.2.2.2 s v h).2 hv t

example := tabela_mirovanje _ _ (prica (fun _ => 0) continuous_const) (fun _ => rfl) 3

/-- Tabela gibanj: v stalna, s(t) je premica, v(t) vodoravna.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#tabela-stalna
besedilo: »| $v$ stalna | premica | vodoravno |« -/
theorem tabela_stalna (s : ℝ → ℝ) (c t : ℝ) (h : Giblje s fun _ => c) : s t = s 0 + c * t := by
  have := h.stalna 0 t
  linarith

example := tabela_stalna _ 2 3 (prica _ continuous_const)

/-- Tabela gibanj: pri enakomernem pospeševanju je v(t) premica, s(t) pa ni nobena premica.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#tabela-raste
besedilo: »| $v$ raste | krivulja | premica |« -/
theorem tabela_raste (s : ℝ → ℝ) (a : ℝ) (ha : 0 < a) (h : Giblje s fun t => a * t) : ¬ ∃ k n : ℝ, ∀ t, s t = k * t + n := by
  rintro ⟨k, n, e⟩
  have h1 := h.raste 0 1
  have h2 := h.raste 1 2
  rw [e, e] at h1 h2
  linarith

example := tabela_raste _ 0.5 (by norm_num) (prica _ (by fun_prop))

/-- Krivulja poti vozička je 0,25·t² in se ob 4 s konča pri 4 m, kolikor je ploščina trikotnika.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#krivulja-pri-4
besedilo: »trikotnik s ploščino $4\,\mathrm{m}$: krivulja se konča točno pri $4\,\mathrm{m}$.« -/
theorem krivulja_pri_4 (s : ℝ → ℝ) (h : Giblje s fun t => 0.5 * t) (h0 : s 0 = 0) :
    (∀ t, s t = 0.25 * t ^ 2) ∧ s 4 = 4 ∧ (∫ t in (0 : ℝ)..4, 0.5 * t) = 4 := by
  have e : ∀ t, s t = 0.25 * t ^ 2 := fun t => by have := h.raste 0 t; rw [h0] at this; linarith
  exact ⟨e, by rw [e]; norm_num, by rw [kt]; norm_num⟩

example := krivulja_pri_4 _ (prica _ (by fun_prop)) (by simp)

/-- Pri dvakrat večji hitrosti (4 in 8, splošno v in 2v) je premica poti dvakrat bolj strma.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#dvakrat-strmejsa
besedilo: »premica pri dvakrat večji hitrosti dvakrat bolj strma« -/
theorem dvakrat_strmejsa (s u : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Giblje s fun _ => v) (h' : Giblje u fun _ => 2 * v) (ht : t₁ ≠ t₂) :
    naklon t₁ (u t₁) t₂ (u t₂) = 2 * naklon t₁ (s t₁) t₂ (s t₂) ∧ (8 : ℝ) = 2 * 4 := by
  rw [(primer1_obrazec s v t₁ t₂ h ht).1, (primer1_obrazec u _ t₁ t₂ h' ht).1]; exact ⟨rfl, by norm_num⟩

example := dvakrat_strmejsa _ _ 4 0 1 (prica _ continuous_const) (prica _ continuous_const) (by norm_num)

/-- Vrnitev z 9 m na 0 v 6 s: naklon −1,5; pot nazaj je 9 m, tja in nazaj 18 m.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vrnitev
besedilo: »Če se Marko iz $9\,\mathrm{m}$ v $6\,\mathrm{s}$ vrne k štedilniku, graf $x(t)$ pade z $9\,\mathrm{m}$ na $0$. Naklon je negativen: $v = \dfrac{0 - 9\,\mathrm{m}}{6\,\mathrm{s}} = -1{,}5\,\mathrm{m/s}$. Minus pove smer, ne »manj kot nič hitrosti«. Prehojena pot pa se ne zmanjša: $9\,\mathrm{m}$ tja in $9\,\mathrm{m}$ nazaj je $18\,\mathrm{m}$.« -/
theorem vrnitev : premica 0 9 6 0 0 = 9 ∧ premica 0 9 6 0 6 = 0 ∧ naklon 0 9 6 0 = (0 - 9) / 6 ∧ ((0 - 9) / 6 : ℝ) = -1.5 ∧
    (∫ _t in (0 : ℝ)..6, |(-1.5 : ℝ)|) = 9 ∧ (9 + 9 : ℝ) = 18 := by
  rw [konst]; norm_num [premica, naklon, abs_of_neg]

/-- Kjer je hitrost negativna, se ploščina med grafom in osjo pri legi odšteje, pri poti (integral |v|) prišteje.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#ploscina-pod-osjo
besedilo: »**Ploščina pod osjo.** Ko se telo vrača, je njegova hitrost negativna, zato na grafu $v(t)$ ta del leži pod osjo $t$. Ta ploščina se pri **legi** odšteje, pri **poti** pa prišteje.« -/
theorem ploscina_pod_osjo (x v : ℝ → ℝ) (a b c : ℝ) (h : Giblje x v) (hab : a ≤ b) (hbc : b ≤ c) (hp : ∀ t ∈ Set.Icc a b, 0 ≤ v t) (hn : ∀ t ∈ Set.Icc b c, v t ≤ 0) :
    x c - x a = (∫ t in a..b, |v t|) - ∫ t in b..c, |v t| ∧
    ∫ t in a..c, |v t| = (∫ t in a..b, |v t|) + ∫ t in b..c, |v t| := by
  have e₁ : ∫ t in a..b, |v t| = ∫ t in a..b, v t := intervalIntegral.integral_congr fun t ht => by
    rw [Set.uIcc_of_le hab] at ht; exact abs_of_nonneg (hp t ht)
  have e₂ : ∫ t in b..c, |v t| = ∫ t in b..c, -v t := intervalIntegral.integral_congr fun t ht => by
    rw [Set.uIcc_of_le hbc] at ht; exact abs_of_nonpos (hn t ht)
  refine ⟨?_, (intervalIntegral.integral_add_adjacent_intervals (h.zvezna.abs.intervalIntegrable _ _) (h.zvezna.abs.intervalIntegrable _ _)).symm⟩
  rw [e₁, e₂, intervalIntegral.integral_neg, h.pot, h.pot]; ring

example := ploscina_pod_osjo _ (fun t => 1 - t) 0 1 2 (prica _ (by fun_prop)) (by norm_num) (by norm_num)
  (fun t ht => by have := ht.2; linarith) (fun t ht => by have := ht.1; linarith)

/-- En kvadratek mreže 2 s krat 0,5 m/s pomeni 1 m.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#kvadratek
besedilo: »na primer $0{,}5\,\mathrm{m/s} \cdot 2\,\mathrm{s} = 1\,\mathrm{m}$.« -/
theorem kvadratek : (∫ _t in (0 : ℝ)..2, (0.5 : ℝ)) = 0.5 * 2 ∧ (0.5 * 2 : ℝ) = 1 := by rw [konst]; norm_num

/-! ## Preveri se -/

/-- Vodoraven del s(t): pot se ne spreminja, telo miruje.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#kviz-vodoraven
besedilo: »Pri $s(t)$ vodoraven del pomeni, da se pot ne spreminja: telo miruje.« -/
theorem kviz_vodoraven (s v : ℝ → ℝ) (h : Giblje s v) (hs : ∀ t, s t = s 0) : (∀ t, v t = 0) ∧ ∀ t u, s u - s t = 0 :=
  ⟨kuhar_stoji s v h hs, fun t u => by rw [hs u, hs t, sub_self]⟩

example := kviz_vodoraven (fun _ => 3) (fun _ => 0) ⟨fun t => hasDerivAt_const t 3, continuous_const⟩ (fun _ => rfl)

/-- Pot je ploščina pod v(t), ne pod s(t): pri v = 1 v času 1 je pot 1, ploščina pod s(t) pa 1/2.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#kviz-ploscina
besedilo: »Pot je ploščina pod grafom $v(t)$« -/
theorem kviz_ploscina : (∀ s v : ℝ → ℝ, Giblje s v → ∀ a b, s b - s a = ∫ t in a..b, v t) ∧
    (∫ t in (0 : ℝ)..1, 1 * t) = 1 / 2 ∧ (∫ _t in (0 : ℝ)..1, (1 : ℝ)) = 1 := by
  rw [kt, konst]; exact ⟨fun s v h a b => (h.pot a b).symm, by norm_num, by norm_num⟩

example := kviz_ploscina.1 _ _ (prica (fun _ => 1) continuous_const) 0 1

/-- Naklon s(t) je hitrost, strmejši del pomeni večjo hitrost.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#kviz-naklon
besedilo: »Naklon grafa $s(t)$ je $\dfrac{\Delta s}{\Delta t}$, to je hitrost. Strmejši del pomeni večjo hitrost.« -/
theorem kviz_naklon (s u : ℝ → ℝ) (v w t₁ t₂ : ℝ) (h : Giblje s fun _ => v) (h' : Giblje u fun _ => w) (ht : t₁ < t₂) :
    (s t₂ - s t₁) / (t₂ - t₁) = v ∧ (naklon t₁ (s t₁) t₂ (s t₂) < naklon t₁ (u t₁) t₂ (u t₂) → v < w) :=
  ⟨(naklon_je_hitrost s v t₁ t₂ h ht.ne).symm, (povzetek_poti s u v w t₁ t₂ h h' ht).2.2.1⟩

example := (kviz_naklon _ _ 0.5 1.5 0 4 (prica _ continuous_const) (prica _ continuous_const) (by norm_num)).2
  (by simp only [konst]; norm_num [naklon])

/-- Mravlja: nakloni C 4, A 2, D 0,5, B 0, v tem vrstnem redu.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#mravlja
besedilo: »Nakloni: C $\dfrac{4\,\mathrm{cm}}{1\,\mathrm{s}} = 4\,\mathrm{cm/s}$, A $\dfrac{4\,\mathrm{cm}}{2\,\mathrm{s}} = 2\,\mathrm{cm/s}$, D $\dfrac{2\,\mathrm{cm}}{4\,\mathrm{s}} = 0{,}5\,\mathrm{cm/s}$, B je vodoraven, tam mravlja stoji.« -/
theorem mravlja : naklon 5 4 6 8 = 4 / 1 ∧ (4 / 1 : ℝ) = 4 ∧ naklon 0 0 2 4 = 4 / 2 ∧ (4 / 2 : ℝ) = 2 ∧ naklon 6 8 10 10 = 2 / 4 ∧ (2 / 4 : ℝ) = 0.5 ∧
    naklon 2 4 5 4 = 0 ∧ (2 : ℝ) < 4 ∧ (0.5 : ℝ) < 2 ∧ (0 : ℝ) < 0.5 := by norm_num [naklon]

/-- Napačnih 15 je pravokotnik čez ves čas; pot je manjša.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vozicek-15
besedilo: »Pomnožil si $1{,}5\,\mathrm{m/s}$ s celim časom $10\,\mathrm{s}$, kot da bi bil lik pravokotnik. Prvi in zadnji del sta trikotnika.« -/
theorem vozicek_15 : (1.5 * 10 : ℝ) = 15 ∧ (∫ t in (0 : ℝ)..10, trapez 3 7 10 1.5 t) ≠ 15 ∧
    (∀ t ≤ 3, trapez 3 7 10 1.5 t = premica 0 0 3 1.5 t) ∧ ∀ t, 7 ≤ t → trapez 3 7 10 1.5 t = premica 7 1.5 10 0 t := by
  have h := trapez_deli (t₁ := 3) (t₂ := 7) (t₃ := 10) (V := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by rw [(trapez_pl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2]; norm_num, fun t ht => ?_, fun t ht => ?_⟩
  · rw [(h t).1 ht]; unfold premica naklon; ring
  · rw [(h t).2.2 ht]; unfold premica naklon; ring

example := vozicek_15.2.2.1 1 (by norm_num)
example := vozicek_15.2.2.2 8 (by norm_num)

/-- Napačnih 6 je le srednji del; med pospeševanjem in zaviranjem je pot pozitivna.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vozicek-6
besedilo: »Upošteval si samo srednji del. Tudi med pospeševanjem in zaviranjem se voziček premika.« -/
theorem vozicek_6 : (∫ t in (3 : ℝ)..7, trapez 3 7 10 1.5 t) = 6 ∧ 0 < ∫ t in (0 : ℝ)..3, trapez 3 7 10 1.5 t ∧
    0 < ∫ t in (7 : ℝ)..10, trapez 3 7 10 1.5 t := by
  obtain ⟨a, b, c, -⟩ := trapez_pl (t₁ := 3) (t₂ := 7) (t₃ := 10) (V := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [a, b, c]; norm_num

/-- Voziček v 10 s: 2,25 + 6 + 2,25 = 10,5.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#vozicek-pot
besedilo: »Trikotnik $\dfrac{3 \cdot 1{,}5}{2} = 2{,}25\,\mathrm{m}$, pravokotnik $4 \cdot 1{,}5 = 6\,\mathrm{m}$, trikotnik $2{,}25\,\mathrm{m}$. Skupaj $10{,}5\,\mathrm{m}$.« -/
theorem vozicek_pot (s : ℝ → ℝ) (h : Giblje s (trapez 3 7 10 1.5)) : (∫ t in (0 : ℝ)..3, trapez 3 7 10 1.5 t) = 3 * 1.5 / 2 ∧ (3 * 1.5 / 2 : ℝ) = 2.25 ∧
    (∫ t in (3 : ℝ)..7, trapez 3 7 10 1.5 t) = 4 * 1.5 ∧ (4 * 1.5 : ℝ) = 6 ∧ (∫ t in (7 : ℝ)..10, trapez 3 7 10 1.5 t) = 2.25 ∧ s 10 - s 0 = 10.5 := by
  obtain ⟨a, b, c, d⟩ := trapez_pl (t₁ := 3) (t₂ := 7) (t₃ := 10) (V := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← h.pot, a, b, c, d]; norm_num

example := vozicek_pot _ (prica _ (trapez_zv ..))

/-- Pravi naklon odseka od (10; 4) do (30; 8); napačni količnik 8/30 ≈ 0,27 je drugačen.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#popravek
besedilo: »Hitrost je naklon odseka, torej $\dfrac{\Delta s}{\Delta t} = \dfrac{4\,\mathrm{m}}{20\,\mathrm{s}} = 0{,}2\,\mathrm{m/s}$.« -/
theorem popravek : naklon 10 4 30 8 = 4 / 20 ∧ (4 / 20 : ℝ) = 0.2 ∧ |(8 / 30 : ℝ) - 0.27| < 0.005 ∧ (8 / 30 : ℝ) ≠ 0.2 := by norm_num [naklon, abs_lt]

/-- Pri hoji naprej (v ≥ 0) se pot nikoli ne zmanjša.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#pot-se-ne-zmanjsa
besedilo: »Pot se med hojo naprej nikoli ne zmanjša.« -/
theorem pot_se_ne_zmanjsa (s v : ℝ → ℝ) (h : Giblje s v) (hv : ∀ t, 0 ≤ v t) : Monotone s :=
  monotone_of_hasDerivAt_nonneg h.odvod hv

example := pot_se_ne_zmanjsa _ _ (prica (fun _ => 1) continuous_const) (fun _ => by norm_num)

/-- Graf s(t) je premica natanko tedaj, ko je hitrost ves čas stalna.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#premica-stalna-hitrost
besedilo: »Premica pomeni stalno hitrost ves čas. Natakar pa na začetku pospešuje in na koncu zavira.« -/
theorem premica_stalna_hitrost (s v : ℝ → ℝ) (h : Giblje s v) : (∃ k n : ℝ, ∀ t, s t = k * t + n) ↔ ∃ c, ∀ t, v t = c := by
  constructor
  · rintro ⟨k, n, e⟩
    refine ⟨k, fun t => ?_⟩
    have h1 := h.odvod t
    rw [show s = fun t => k * t + n from funext e] at h1
    exact h1.unique (by simpa using ((hasDerivAt_id t).const_mul k).add_const n)
  · rintro ⟨c, e⟩
    refine ⟨c, s 0, fun t => ?_⟩
    have h1 := h.pot 0 t
    simp only [e, konst] at h1; linarith

example := premica_stalna_hitrost _ _ (prica (fun _ => 1) continuous_const)

/-- Naklon s(t) natakarja (odvod): do 2 raste, do 7 je stalen, nato pada do nič.
trditev: FIZ-TEK-OS/branje-in-risanje-grafov-gibanja#natakar-naklon
besedilo: »Naklon $s(t)$ je hitrost: raste (graf postaja strmejši), je stalen (premica), pada do nič (graf se položi in na koncu postane vodoraven).« -/
theorem natakar_naklon (s : ℝ → ℝ) (h : Giblje s (trapez 2 7 8 1.2)) :
    (∀ t u, t < u → u ≤ 2 → deriv s t < deriv s u) ∧ (∀ t, 2 ≤ t → t ≤ 7 → deriv s t = 1.2) ∧
    (∀ t u, 7 ≤ t → t < u → deriv s u < deriv s t) ∧ deriv s 8 = 0 := by
  have k := trapez_deli (t₁ := 2) (t₂ := 7) (t₃ := 8) (V := 1.2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  simp only [fun t => (h.odvod t).deriv]
  refine ⟨fun t u htu hu => ?_, fun t => (k t).2.1, fun t u ht htu => ?_, ?_⟩
  · rw [(k t).1 (by linarith), (k u).1 hu]; linarith
  · rw [(k t).2.2 ht, (k u).2.2 (by linarith)]; norm_num; linarith
  · rw [(k 8).2.2 (by norm_num)]; norm_num

example := (natakar_naklon _ (prica _ (trapez_zv ..))).1 0 1 (by norm_num) (by norm_num)
example := (natakar_naklon _ (prica _ (trapez_zv ..))).2.1 5 (by norm_num) (by norm_num)
example := (natakar_naklon _ (prica _ (trapez_zv ..))).2.2.1 7 7.5 (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_TEK_OS.BranjeInRisanjeGrafovGibanja
