/-
vir: content/lessons/MAT-OS-8/krozni-lok-in-krozni-izsek.md
sha256: 43662eda0f1cb67c60cc0f067b37d2d1e33905f4f576f275f992330c5f6ef9a5
Model: kot α je v stopinjah (realno število), obrazca sta funkciji na ℝ: `o r = 2πr`, `p r = πr²`,
`l α r = α/360 · 2πr`, `pi α r = α/360 · πr²`. Geometrijsko je lok pot po krožnici v ℂ od polarnega kota φ do φ + α, njegova
dolžina (`dolzinaLoka`) je ∫‖γ′(t)‖ dt; izsek (`Izsek`) je množica točk kroga, katerih polarni kot je po absolutni vrednosti
manjši od α/2 (simetričen glede na realno os), njegova ploščina (`ploscinaIzseka`) je Lebesgueova mera. Dokazano je, da sta
enaki `l α r` in `pi α r` (izsek pri 0 ≤ α ≤ 360). Količine so brez enot (cm, km, m² so le v docstringih);
decimalna števila so točni ulomki v ℝ. Kjer lekcija računa s π ≈ 3,14, je račun dokazan s številom 3,14 (kot
ga zapiše lekcija), »≈ a« na k decimalk pa je |x − a| < ½·10⁻ᵏ (»približno 7100« na stotice |x − 7100| < 50,
»okroglo 800 000« |x − 800 000| < 50 000); meje za π sta `Real.pi_gt_d6` in `Real.pi_lt_d6`. Pri iskanju kota
je pogoj r > 0 (Lean deli z 0 kot x/0 = 0).
Ni v Leanu: pojmi (lok, središčni kot, izsek, kos torte, polni in iztegnjeni kot) kot definicije; simulacija in
risbe; enote (»lok v cm, izsek v cm²«); podatki o ISS in Luni (polmer Zemlje, čas obhoda) kot podatki iz
zgodbe; »lok je črta, izsek ploskev« in analogija s ploščino trikotnika (dokazana je le enakost p_i = l·r/2);
»račun je krajši, manj možnosti za napako« (nasvet); Preveri se 3: razlogi v besedah (dokazano je
pi α (2r) = 4·pi α r pri istem kotu in da je izsek pri r in 2r isti delež α/360 kroga).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.KrozniLokInKrozniIzsek

open Real

/-- Obseg kroga o = 2πr. -/
noncomputable def o (r : ℝ) : ℝ := 2 * π * r

/-- Ploščina kroga p = πr². -/
noncomputable def p (r : ℝ) : ℝ := π * r ^ 2

/-- Razlaga (Pravilo): dolžina loka l = α/360° · 2πr. -/
noncomputable def l (α r : ℝ) : ℝ := α / 360 * (2 * π * r)

/-- Razlaga (Pravilo): ploščina izseka p_i = α/360° · πr². -/
noncomputable def pi (α r : ℝ) : ℝ := α / 360 * (π * r ^ 2)

/-- Pomožno: |k·π − c| < e iz mej 3,141592 < π < 3,141593 (k ≥ 0).
pomozno – orodje za ocene s π -/
theorem blizu (k c e : ℝ) (hk : 0 ≤ k) (h1 : c - e < k * 3.141592) (h2 : k * 3.141593 < c + e) :
    |k * π - c| < e := by
  have l1 := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  rw [abs_lt]
  constructor <;> nlinarith

/-- Predpostavke `blizu` se dajo izpolniti (2π ≈ 6,3). -/
example : (0 : ℝ) ≤ 2 ∧ (6.3 : ℝ) - 0.05 < 2 * 3.141592 ∧ (2 : ℝ) * 3.141593 < 6.3 + 0.05 := by norm_num

/-! ## Geometrija: dolžina loka in ploščina izseka -/

open MeasureTheory

/-- Krožni izsek s polmerom r in središčnim kotom θ (simetričen glede na realno os). -/
def Izsek (r θ : ℝ) : Set ℂ := {z | ‖z‖ < r ∧ |z.arg| < θ / 2}

/-- Pomožno: ploščina izseka s kotom θ v radianih je r²θ/2.
pomozno – mera izseka v polarnih koordinatah -/
theorem izsek_ploscina {r θ : ℝ} (hr : 0 ≤ r) (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * π) :
    (volume (Izsek r θ)).toReal = r ^ 2 * θ / 2 := by
  have hm : MeasurableSet (Izsek r θ) := by
    have e : Izsek r θ = {z : ℂ | ‖z‖ < r} ∩ {z : ℂ | |z.arg| < θ / 2} := rfl; rw [e]
    exact (measurableSet_lt continuous_norm.measurable measurable_const).inter
      (measurableSet_lt (by fun_prop) measurable_const)
  have k := Complex.lintegral_comp_polarCoord_symm ((Izsek r θ).indicator 1); rw [lintegral_indicator_one hm] at k
  have k2 : ∫⁻ p in polarCoord.target, ENNReal.ofReal p.1 • (Izsek r θ).indicator (1 : ℂ → ENNReal) (Complex.polarCoord.symm p)
      = ∫⁻ p in Set.Ioo 0 r ×ˢ Set.Ioo (-(θ / 2)) (θ / 2), ENNReal.ofReal p.1 := by
    rw [← lintegral_indicator (measurableSet_Ioo.prod measurableSet_Ioo),
      ← lintegral_indicator polarCoord.open_target.measurableSet]
    congr 1; ext p
    by_cases hp : p ∈ polarCoord.target
    · rw [Set.indicator_of_mem hp]; have hp' : 0 < p.1 ∧ -π < p.2 ∧ p.2 < π := by simpa [polarCoord] using hp
      have ha : (Complex.polarCoord.symm p).arg = p.2 := by
        rw [Complex.polarCoord_symm_apply]; have := Complex.arg_mul_cos_add_sin_mul_I hp'.1 ⟨hp'.2.1, hp'.2.2.le⟩
        simpa using this
      have hn : ‖Complex.polarCoord.symm p‖ = p.1 := by simp [abs_of_pos hp'.1]
      by_cases hq : p ∈ Set.Ioo 0 r ×ˢ Set.Ioo (-(θ / 2)) (θ / 2)
      · rw [Set.indicator_of_mem hq, Set.indicator_of_mem, Pi.one_apply, smul_eq_mul, mul_one]
        exact ⟨by rw [hn]; exact hq.1.2, by rw [ha]; exact abs_lt.2 hq.2⟩
      · rw [Set.indicator_of_notMem hq, Set.indicator_of_notMem, smul_zero]; rintro ⟨q1, q2⟩
        rw [hn] at q1; rw [ha] at q2; exact hq ⟨⟨hp'.1, q1⟩, abs_lt.1 q2⟩
    · rw [Set.indicator_of_notMem hp, Set.indicator_of_notMem]; rintro ⟨q1, q2⟩; apply hp; simp only [polarCoord]
      exact ⟨q1.1, by have := q2.1; linarith, by have := q2.2; linarith⟩
  rw [k2] at k; rw [← k, Measure.volume_eq_prod, ← Measure.prod_restrict, lintegral_prod _ (by fun_prop)]
  simp only [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioo]
  rw [lintegral_mul_const _ (by fun_prop), ← ofReal_integral_eq_lintegral_ofReal, ENNReal.toReal_mul,
    ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hr]
  · rw [ENNReal.toReal_ofReal (by simp; positivity), ENNReal.toReal_ofReal (by linarith)]; simp; ring
  · exact (continuous_id.integrableOn_Icc).mono_set Set.Ioo_subset_Icc_self
  · exact (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall fun x hx => hx.1.le)

/-- Dolžina krožnega loka na krožnici s središčem S in polmerom r, ki se začne pri polarnem kotu φ (v radianih) in ima središčni
kot α (v stopinjah): dolžina poti ∫ ‖γ′(t)‖ dt po loku za α ≥ 0; pri α < 0 je integral predznačen (negativen). -/
noncomputable def dolzinaLoka (S : ℂ) (r φ α : ℝ) : ℝ := ∫ t in φ..φ + α * π / 180, ‖deriv (circleMap S r) t‖

/-- Ploščina krožnega izseka s polmerom r in središčnim kotom α v stopinjah: mera množice `Izsek`. -/
noncomputable def ploscinaIzseka (r α : ℝ) : ℝ := (volume (Izsek r (α * π / 180))).toReal

/-- Razlaga (Pravilo): lok s središčnim kotom α v krogu s polmerom r ≥ 0 ima dolžino l = α/360 · 2πr, cela krožnica (α = 360)
pa 2πr; delež obsega je torej α/360.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#dolzina-loka
besedilo: »$$l = \frac{\alpha}{360^\circ} \cdot 2\pi r$$« -/
theorem dolzina_loka (S : ℂ) (r φ α : ℝ) (hr : 0 ≤ r) :
    dolzinaLoka S r φ α = α / 360 * (2 * π * r) ∧ dolzinaLoka S r φ α = l α r ∧
      dolzinaLoka S r φ α = α / 360 * dolzinaLoka S r φ 360 := by
  have e : ∀ β, dolzinaLoka S r φ β = β / 360 * (2 * π * r) := fun β => by
    simp only [dolzinaLoka, deriv_circleMap, norm_mul, norm_circleMap_zero, Complex.norm_I, mul_one, abs_of_nonneg hr,
      intervalIntegral.integral_const, smul_eq_mul]
    ring
  exact ⟨e α, e α, by rw [e α, e 360]; ring⟩

/-- Predpostavka `dolzina_loka` se da izpolniti. -/
example := dolzina_loka 0 6 0 60 (by norm_num)

/-- Razlaga (Pravilo): izsek s središčnim kotom 0 ≤ α ≤ 360 v krogu s polmerom r ≥ 0 ima ploščino (mero) p_i = α/360 · πr²; to je
delež α/360 ploščine celega kroga.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#ploscina-izseka
besedilo: »$$p_i = \frac{\alpha}{360^\circ} \cdot \pi r^2$$« -/
theorem ploscina_izseka (r α : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) :
    ploscinaIzseka r α = α / 360 * (π * r ^ 2) ∧ ploscinaIzseka r α = pi α r ∧
      ploscinaIzseka r α = α / 360 * (volume (Metric.ball (0 : ℂ) r)).toReal := by
  have hp := Real.pi_pos
  have e : ploscinaIzseka r α = α / 360 * (π * r ^ 2) := by
    rw [ploscinaIzseka, izsek_ploscina hr (by positivity) (by nlinarith)]; ring
  refine ⟨e, e, ?_⟩
  rw [e, Complex.volume_ball]
  simp [ENNReal.toReal_mul, ENNReal.toReal_ofReal hr, mul_comm]

/-- Predpostavke `ploscina_izseka` se dajo izpolniti. -/
example := ploscina_izseka 1.2 150 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga -/

/-- Razlaga, »Najprej nekaj primerov«: krog s polmerom 6 cm ima obseg 2π·6 = 12π cm in ploščino
π·6² = 36π cm².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#krog-6
besedilo: »Njegov obseg je $o = 2\pi \cdot 6\,\text{cm} = 12\pi\,\text{cm}$, ploščina pa $p = \pi \cdot 6^2\,\text{cm}^2 = 36\pi\,\text{cm}^2$.« -/
theorem krog_6 : o 6 = 2 * π * 6 ∧ 2 * π * 6 = 12 * π ∧ p 6 = π * 6 ^ 2 ∧ π * 6 ^ 2 = 36 * π := by
  refine ⟨rfl, by ring, rfl, by ring⟩

/-- Razlaga, tabela: koti 180°, 90°, 60°, 30° so deleži 1/2, 1/4, 1/6, 1/12 polnega kota; pri r = 6 so
loki 6π, 3π, 2π, π cm in izseki 18π, 9π, 6π, 3π cm².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#tabela
besedilo: »| $180^\circ$ | $\frac{1}{2}$ | $6\pi\,\text{cm}$ | $18\pi\,\text{cm}^2$ | | $90^\circ$ | $\frac{1}{4}$ | $3\pi\,\text{cm}$ | $9\pi\,\text{cm}^2$ | | $60^\circ$ | $\frac{1}{6}$ | $2\pi\,\text{cm}$ | $6\pi\,\text{cm}^2$ | | $30^\circ$ | $\frac{1}{12}$ | $\pi\,\text{cm}$ | $3\pi\,\text{cm}^2$ |« -/
theorem tabela :
    ((180 : ℝ) / 360 = 1 / 2 ∧ l 180 6 = 6 * π ∧ pi 180 6 = 18 * π) ∧
    ((90 : ℝ) / 360 = 1 / 4 ∧ l 90 6 = 3 * π ∧ pi 90 6 = 9 * π) ∧
    ((60 : ℝ) / 360 = 1 / 6 ∧ l 60 6 = 2 * π ∧ pi 60 6 = 6 * π) ∧
    ((30 : ℝ) / 360 = 1 / 12 ∧ l 30 6 = π ∧ pi 30 6 = 3 * π) := by
  unfold l pi
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> ring

/-- Razlaga, tabela: »kolikšen del polnega kota zajame kos, tolikšen del obsega in ploščine dobi«:
l = (α/360)·o in p_i = (α/360)·p.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#delez
besedilo: »kolikšen del polnega kota zajame kos, tolikšen del obsega in ploščine dobi.« -/
theorem delez (α r : ℝ) : l α r = α / 360 * o r ∧ pi α r = α / 360 * p r := ⟨rfl, rfl⟩

/-- Razlaga, prvi »Premisli«: kot 120° je tretjina od 360°; lok je 12π/3 = 4π cm, ploščina 36π/3 = 12π cm²,
natanko dvakrat toliko kot pri 60°.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#premisli-120
besedilo: »Rob je tretjina obsega, $\dfrac{12\pi}{3} = 4\pi\,\text{cm}$, ploščina pa $\dfrac{36\pi}{3} = 12\pi\,\text{cm}^2$. To je natanko dvakrat toliko kot pri $60^\circ$« -/
theorem premisli_120 :
    (120 : ℝ) / 360 = 1 / 3 ∧ l 120 6 = 12 * π / 3 ∧ 12 * π / 3 = 4 * π ∧ pi 120 6 = 36 * π / 3 ∧
      36 * π / 3 = 12 * π ∧ l 120 6 = 2 * l 60 6 ∧ pi 120 6 = 2 * pi 60 6 := by
  unfold l pi
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Razlaga, »Polmer in kot« in drugi »Premisli«; Pogoste napake 4; Povzetek 5: pri istem kotu da dvakrat večji
polmer dvakrat daljši lok in štirikrat večji izsek (2·2 = 4).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#dvakrat-polmer
besedilo: »Pri istem kotu da dvakrat večji polmer dvakrat daljši lok in štirikrat večji izsek.« -/
theorem dvakrat_polmer (α r : ℝ) : l α (2 * r) = 2 * l α r ∧ pi α (2 * r) = 4 * pi α r := by
  unfold l pi
  constructor <;> ring

/-- Razlaga, drugi »Premisli«: pri 90° in r = 5 je izsek 25π/4 ≈ 19,6 cm², pri r = 10 pa 25π ≈ 78,5 cm².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#premisli-5-10
besedilo: »Pri $90^\circ$ in $r = 5\,\text{cm}$ je izsek $\dfrac{25\pi}{4}\,\text{cm}^2 \approx 19{,}6\,\text{cm}^2$, pri $r = 10\,\text{cm}$ pa $25\pi\,\text{cm}^2 \approx 78{,}5\,\text{cm}^2$.« -/
theorem premisli_5_10 :
    pi 90 5 = 25 * π / 4 ∧ |25 / 4 * π - 19.6| < 0.05 ∧ pi 90 10 = 25 * π ∧ |25 * π - 78.5| < 0.05 := by
  refine ⟨by unfold pi; ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), by unfold pi; ring,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Razlaga (Postopek) in Povzetek 6: kot iz dolžine loka. Pri r > 0 ima enačba l = α/360 · 2πr natanko eno
rešitev α = 360·l/(2πr).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kot-iz-loka
besedilo: »Če poznaš lok ali izsek, dobiš kot iz deleža ali z enačbo.« -/
theorem kot_iz_loka (α r L : ℝ) (hr : 0 < r) : l α r = L ↔ α = 360 * L / (2 * π * r) := by
  unfold l
  have : 0 < 2 * π * r := by positivity
  constructor
  · intro h; rw [← h]; field_simp
  · intro h; rw [h]; field_simp

/-- Predpostavka `kot_iz_loka` se da izpolniti (r = 9 > 0). -/
example := kot_iz_loka 120 9 (6 * π) (by norm_num)

/-- Povzetek 6: kot iz ploščine izseka. Pri r > 0 ima enačba p_i = α/360 · πr² natanko eno rešitev
α = 360·P/(πr²).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kot-iz-izseka
besedilo: »Če poznaš lok ali izsek, dobiš kot iz deleža ali z enačbo.« -/
theorem kot_iz_izseka (α r P : ℝ) (hr : 0 < r) : pi α r = P ↔ α = 360 * P / (π * r ^ 2) := by
  unfold pi
  have : 0 < π * r ^ 2 := by positivity
  constructor
  · intro h; rw [← h]; field_simp
  · intro h; rw [h]; field_simp

/-- Predpostavka `kot_iz_izseka` se da izpolniti (r = 1 > 0). -/
example := kot_iz_izseka 90 10 78.5 (by norm_num)

/-! ## Rešeni primeri -/

/-- Primeri 1, 3, 4 (obrazec): dolžina loka s središčnim kotom α na krožnici s polmerom r ≥ 0.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#obrazec-lok
besedilo: »$l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$« -/
theorem obrazec_lok (S : ℂ) (r φ α L : ℝ) (hr : 0 ≤ r) (hL : dolzinaLoka S r φ α = L) : L = α / 360 * (2 * π * r) := by
  rw [← hL]; exact (dolzina_loka S r φ α hr).1

/-- Predpostavki `obrazec_lok` se dasta izpolniti. -/
example := obrazec_lok 0 6 0 60 _ (by norm_num) rfl

/-- Primer 1, korak 1: delež kroga je 60/360 = 1/6, ker gre 60° v polni kot šestkrat: šest zaporednih lokov s kotom 60° da celo
krožnico.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer1-delez
besedilo: »Delež kroga: $\dfrac{60^\circ}{360^\circ} = \dfrac{1}{6}$, ker gre $60^\circ$ v polni kot šestkrat.« -/
theorem primer1_delez (S : ℂ) (r φ : ℝ) (hr : 0 ≤ r) :
    (60 : ℝ) / 360 = 1 / 6 ∧ 6 * (60 : ℝ) = 360 ∧ 6 * dolzinaLoka S r φ 60 = dolzinaLoka S r φ 360 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [(dolzina_loka S r φ 60 hr).1, (dolzina_loka S r φ 360 hr).1]; ring

/-- Predpostavka `primer1_delez` se da izpolniti. -/
example := primer1_delez 0 6 0 (by norm_num)

/-- Primer 1, korak 2: obseg kroga s polmerom 6 (dolžina cele krožnice) je o = 2π · 6 = 12π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer1-obseg
besedilo: »Obseg celega kroga: $o = 2\pi \cdot 6\,\text{cm} = 12\pi\,\text{cm}$.« -/
theorem primer1_obseg (S : ℂ) : dolzinaLoka S 6 0 360 = 2 * π * 6 ∧ o 6 = 2 * π * 6 ∧ 2 * π * 6 = 12 * π := by
  refine ⟨?_, rfl, by ring⟩
  rw [(dolzina_loka S 6 0 360 (by norm_num)).1]; ring

/-- Primer 1: r = 6 cm, α = 60°: delež 60/360 = 1/6, obseg 2π·6 = 12π, lok 1/6·12π = 2π cm.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer1
besedilo: »Dolžina loka: $l = \dfrac{1}{6} \cdot 12\pi\,\text{cm} = 2\pi\,\text{cm}$.« -/
theorem primer1 : l 60 6 = 2 * π := by
  calc l 60 6 = 60 / 360 * (2 * π * 6) := rfl
    _ = 1 / 6 * (2 * π * 6) := by norm_num
    _ = 1 / 6 * (12 * π) := by ring
    _ = 2 * π := by ring

/-- Primer 1, korak 4: 2 · 3,14 = 6,28; dolžina loka s kotom 60° in polmerom 6 je na eno decimalko 6,3.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer1-priblizek
besedilo: »Približek: $2 \cdot 3{,}14 = 6{,}28$, torej $l \approx 6{,}3\,\text{cm}$.« -/
theorem primer1_priblizek (S : ℂ) : (2 : ℝ) * 3.14 = 6.28 ∧ |(6.28 : ℝ) - 6.3| < 0.05 ∧ |dolzinaLoka S 6 0 60 - 6.3| < 0.05 := by
  refine ⟨by norm_num, by norm_num [abs_lt], ?_⟩
  rw [(dolzina_loka S 6 0 60 (by norm_num)).2.1, primer1]
  exact blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, koraki 1, 4, 5: 60° gre v polni kot šestkrat; 2·3,14 = 6,28 ≈ 6,3; tudi točni 2π ≈ 6,3; lok je
krajši od obsega 12π ≈ 37,7.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer1-priblizki
besedilo: »Približek: $2 \cdot 3{,}14 = 6{,}28$, torej $l \approx 6{,}3\,\text{cm}$. 5. Smiselnost: lok je krajši od celega obsega, $12\pi\,\text{cm} \approx 37{,}7\,\text{cm}$, kot mora biti.« -/
theorem primer1_priblizki :
    6 * (60 : ℝ) = 360 ∧ (2 : ℝ) * 3.14 = 6.28 ∧ |(6.28 : ℝ) - 6.3| < 0.05 ∧ |2 * π - 6.3| < 0.05 ∧
      2 * π < 12 * π ∧ |12 * π - 37.7| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num),
    by linarith [Real.pi_pos], blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primera 2 in 4 (obrazec): ploščina izseka s središčnim kotom 0 ≤ α ≤ 360 in polmerom r ≥ 0.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#obrazec-izsek
besedilo: »$p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$« -/
theorem obrazec_izsek (r α Q : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) (hQ : ploscinaIzseka r α = Q) :
    Q = α / 360 * (π * r ^ 2) := by rw [← hQ]; exact (ploscina_izseka r α hr h0 h1).1

/-- Predpostavke `obrazec_izsek` se dajo izpolniti. -/
example := obrazec_izsek 1.2 150 _ (by norm_num) (by norm_num) (by norm_num) rfl

/-- Primer 2, korak 1: delež je 150/360 = 5/12 (150 = 5 · 30, 360 = 12 · 30); izsek s kotom 150° je 5/12 celega kroga.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer2-delez
besedilo: »Delež: $\dfrac{150}{360} = \dfrac{5}{12}$, ker števec in imenovalec delimo s $30$.« -/
theorem primer2_delez (r : ℝ) (hr : 0 ≤ r) :
    (150 : ℝ) / 360 = 5 / 12 ∧ (150 : ℝ) = 5 * 30 ∧ (360 : ℝ) = 12 * 30 ∧ ploscinaIzseka r 150 = 5 / 12 * ploscinaIzseka r 360 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [(ploscina_izseka r 150 hr (by norm_num) (by norm_num)).1, (ploscina_izseka r 360 hr (by norm_num) (by norm_num)).1]; ring

/-- Predpostavka `primer2_delez` se da izpolniti. -/
example := primer2_delez 1.2 (by norm_num)

/-- Primer 2, korak 2: ploščina celega kroga s polmerom 1,2 je π · 1,2² = 1,44π; kvadriramo le polmer: (π · 1,2)² ni isto.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer2-krog
besedilo: »Ploščina celega kroga: $p = \pi \cdot (1{,}2\,\text{m})^2 = 1{,}44\pi\,\text{m}^2$. Kvadriramo le polmer, ne $\pi$.« -/
theorem primer2_krog : (volume (Metric.ball (0 : ℂ) 1.2)).toReal = π * 1.2 ^ 2 ∧ p 1.2 = π * 1.2 ^ 2 ∧
    π * 1.2 ^ 2 = 1.44 * π ∧ π * 1.2 ^ 2 ≠ (π * 1.2) ^ 2 := by
  have h := ploscina_izseka 1.2 360 (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, rfl, by ring, fun e => ?_⟩
  · have := h.2.2; rw [h.1] at this; linarith
  · have : π * (π - 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k <;> linarith [Real.pi_gt_three]

/-- Primer 2: r = 1,2 m, α = 150°: delež 150/360 = 5/12 (delimo s 30), ploščina kroga π·1,2² = 1,44π,
izsek 5/12 · 1,44π = 0,6π m².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer2
besedilo: »Ploščina izseka: $p_i = \dfrac{5}{12} \cdot 1{,}44\pi\,\text{m}^2 = 0{,}6\pi\,\text{m}^2$« -/
theorem primer2 : pi 150 1.2 = 0.6 * π := by
  calc pi 150 1.2 = 150 / 360 * (π * 1.2 ^ 2) := rfl
    _ = 5 / 12 * (π * 1.2 ^ 2) := by norm_num
    _ = 5 / 12 * (1.44 * π) := by ring
    _ = 0.6 * π := by ring

/-- Primer 2, koraki 1, 3, 4: 150 : 30 = 5, 360 : 30 = 12; 1,44 : 12 = 0,12; 5·0,12 = 0,6;
0,6·3,14 = 1,884 ≈ 1,88; tudi točni 0,6π ≈ 1,88 m².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer2-koraki
besedilo: »Približek: $0{,}6 \cdot 3{,}14 = 1{,}884$, torej $p_i \approx 1{,}88\,\text{m}^2$.« -/
theorem primer2_koraki :
    (150 : ℝ) / 30 = 5 ∧ (360 : ℝ) / 30 = 12 ∧ (1.44 : ℝ) / 12 = 0.12 ∧ (5 : ℝ) * 0.12 = 0.6 ∧
      (0.6 : ℝ) * 3.14 = 1.884 ∧ |(1.884 : ℝ) - 1.88| < 0.005 ∧ |0.6 * π - 1.88| < 0.005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 3 (obrazec): točka T, ki je na poltraku iz središča Zemlje S za h nad površjem (nad točko U na površju, SU = R), je od
središča oddaljena r = R + h.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-polmer-tirnice
besedilo: »$r = R + h$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem primer3_polmer_tirnice (S U T : ℂ) (R h : ℝ) (hw : Wbtw ℝ S U T) (hR : dist S U = R) (hh : dist U T = h) :
    dist S T = R + h := by rw [← hw.dist_add_dist, hR, hh]

/-- Pomožno: središče 0, površje pri 6400 in postaja pri 6800 na realni osi.
pomozno – orodje za izpolnljivost predpostavk -/
theorem postaja : Wbtw ℝ (0 : ℂ) (6400 : ℝ) (6800 : ℝ) ∧ dist (0 : ℂ) (6400 : ℝ) = 6400 ∧
    dist ((6400 : ℝ) : ℂ) (6800 : ℝ) = 400 := by
  refine ⟨⟨6400 / 6800, by norm_num, by simp [AffineMap.lineMap_apply]⟩, ?_, ?_⟩
  · rw [dist_eq_norm, zero_sub, norm_neg, Complex.norm_real]; norm_num
  · rw [dist_eq_norm, ← Complex.ofReal_sub, Complex.norm_real]; norm_num

/-- Predpostavke `primer3_polmer_tirnice` se dajo izpolniti. -/
example := primer3_polmer_tirnice 0 (6400 : ℝ) (6800 : ℝ) 6400 400 postaja.1 postaja.2.1 postaja.2.2

/-- Primer 3 (obrazec): postaja se giblje enakomerno (kot po t minutah je ω · t) in v 90 minutah opravi 360°, zato v 15 minutah
opravi središčni kot α = 15/90 · 360°.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-kot
besedilo: »$\alpha = \dfrac{15\,\text{min}}{90\,\text{min}} \cdot 360^\circ$« -/
theorem primer3_kot (kot : ℝ → ℝ) (ω : ℝ) (hk : ∀ t, kot t = ω * t) (h : kot 90 = 360) : kot 15 = 15 / 90 * 360 := by
  rw [hk] at h ⊢; linarith

/-- Predpostavki `primer3_kot` se dasta izpolniti (ω = 4° na minuto). -/
example := primer3_kot (fun t => 4 * t) 4 (fun _ => rfl) (by norm_num)

/-- Primer 3, korak 1: postaja 400 km nad površjem Zemlje s polmerom 6400 km je od središča oddaljena 6400 + 400 = 6800 km.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-r
besedilo: »Polmer tirnice merimo od središča Zemlje, ne od površja: $r = 6400\,\text{km} + 400\,\text{km} = 6800\,\text{km}$.« -/
theorem primer3_r (S U T : ℂ) (hw : Wbtw ℝ S U T) (hR : dist S U = 6400) (hh : dist U T = 400) :
    dist S T = 6400 + 400 ∧ (6400 : ℝ) + 400 = 6800 := ⟨primer3_polmer_tirnice S U T _ _ hw hR hh, by norm_num⟩

/-- Predpostavke `primer3_r` se dajo izpolniti. -/
example := primer3_r 0 (6400 : ℝ) (6800 : ℝ) postaja.1 postaja.2.1 postaja.2.2

/-- Primer 3, korak 2: pri enakomernem gibanju z obhodom v 90 minutah je v 15 minutah opravljena 15/90 = 1/6 obhoda, kot je
1/6 · 360° = 60°.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-sestina
besedilo: »V $15$ minutah postaja naredi $\dfrac{15}{90} = \dfrac{1}{6}$ obhoda, zato je središčni kot $\dfrac{1}{6} \cdot 360^\circ = 60^\circ$.« -/
theorem primer3_sestina (kot : ℝ → ℝ) (ω : ℝ) (hk : ∀ t, kot t = ω * t) (h : kot 90 = 360) :
    kot 15 / kot 90 = 15 / 90 ∧ (15 : ℝ) / 90 = 1 / 6 ∧ kot 15 = 1 / 6 * 360 ∧ (1 / 6 : ℝ) * 360 = 60 := by
  have e := primer3_kot kot ω hk h
  exact ⟨by rw [e, h]; norm_num, by norm_num, by rw [e]; norm_num, by norm_num⟩

/-- Predpostavki `primer3_sestina` se dasta izpolniti. -/
example := primer3_sestina (fun t => 4 * t) 4 (fun _ => rfl) (by norm_num)

/-- Primer 3, korak 3: obseg tirnice s polmerom 6800 s približkom π ≈ 3,14 je 2 · 3,14 · 6800 = 42 704; točna dolžina krožnice
se od tega razlikuje za manj kot 22 km.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-obseg
besedilo: »Obseg tirnice: $o = 2 \cdot 3{,}14 \cdot 6800\,\text{km} = 42\,704\,\text{km}$.« -/
theorem primer3_obseg (S : ℂ) : (2 : ℝ) * 3.14 * 6800 = 42704 ∧ dolzinaLoka S 6800 0 360 = 2 * π * 6800 ∧
    |dolzinaLoka S 6800 0 360 - 42704| < 22 := by
  have e : dolzinaLoka S 6800 0 360 = 2 * π * 6800 := by rw [(dolzina_loka S 6800 0 360 (by norm_num)).1]; ring
  refine ⟨by norm_num, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-- Primer 3: r = 6400 + 400 = 6800 km; 15/90 = 1/6 obhoda, kot 1/6·360° = 60°; obseg (π ≈ 3,14)
2·3,14·6800 = 42 704 km; lok 42 704 : 6 ≈ 7117 km, približno 7100 km; to je skoraj 8 km v sekundi
(15 min = 900 s, 7,9 < 42 704/6/900 < 8).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3
besedilo: »Odgovor: v $15$ minutah postaja preleti približno $7100\,\text{km}$. To je skoraj $8\,\text{km}$ v vsaki sekundi.« -/
theorem primer3 :
    (6400 : ℝ) + 400 = 6800 ∧ (15 : ℝ) / 90 = 1 / 6 ∧ (1 / 6 : ℝ) * 360 = 60 ∧
      (2 : ℝ) * 3.14 * 6800 = 42704 ∧ |(42704 : ℝ) / 6 - 7117| < 0.5 ∧ |(42704 : ℝ) / 6 - 7100| < 50 ∧
      (7.9 : ℝ) < 42704 / 6 / (15 * 60) ∧ (42704 : ℝ) / 6 / (15 * 60) < 8 := by
  norm_num [abs_lt]

/-- Primer 3, s točnim π: lok l(60°, 6800) = 6800π/3 ≈ 7100 km (na stotice) je 1/6 obsega.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer3-tocno
besedilo: »Lok je šestina obsega« -/
theorem primer3_tocno : l (15 / 90 * 360) (6400 + 400) = 1 / 6 * o 6800 ∧ 1 / 6 * o 6800 = 6800 / 3 * π ∧
    |6800 / 3 * π - 7100| < 50 := by
  refine ⟨by unfold l o; norm_num, by unfold o; ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 4, korak 1 (π ≈ 3,14): obseg kroga s polmerom 10 je 2 · 3,14 · 10 = 62,8; točna dolžina krožnice je na eno decimalko
prav tako 62,8.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer4-obseg
besedilo: »Obseg kroga: $o = 2 \cdot 3{,}14 \cdot 10\,\text{cm} = 62{,}8\,\text{cm}$.« -/
theorem primer4_obseg (S : ℂ) : (2 : ℝ) * 3.14 * 10 = 62.8 ∧ |dolzinaLoka S 10 0 360 - 62.8| < 0.05 := by
  refine ⟨by norm_num, ?_⟩
  rw [(dolzina_loka S 10 0 360 (by norm_num)).1, abs_lt]; constructor <;> linarith [Real.pi_gt_d6, Real.pi_lt_d6]

/-- Primer 4, korak 2: lok dolžine 15,7 je delež 15,7/62,8 = 1/4 obsega 62,8, ker je 4 · 15,7 = 62,8 (d je edini tak delež).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer4-delez
besedilo: »Delež: lok je del obsega, $\dfrac{15{,}7}{62{,}8} = \dfrac{1}{4}$, saj je $4 \cdot 15{,}7 = 62{,}8$.« -/
theorem primer4_delez (d : ℝ) : (d * 62.8 = 15.7 ↔ d = 15.7 / 62.8) ∧ (15.7 : ℝ) / 62.8 = 1 / 4 ∧ (4 : ℝ) * 15.7 = 62.8 :=
  ⟨by rw [eq_div_iff (by norm_num)], by norm_num, by norm_num⟩

/-- Primer 4 (π ≈ 3,14): obseg 2·3,14·10 = 62,8; delež 15,7/62,8 = 1/4, ker 4·15,7 = 62,8; kot
α = 1/4·360° = 90° je edina rešitev α/360·62,8 = 15,7; ploščina kroga 3,14·10² = 314, izsek 314 : 4 = 78,5.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#primer4
besedilo: »$\alpha = \dfrac{1}{4} \cdot 360^\circ = 90^\circ$. Ploščina kroga je $3{,}14 \cdot 10^2\,\text{cm}^2 = 314\,\text{cm}^2$, izsek je njena četrtina: $p_i = 314\,\text{cm}^2 : 4 = 78{,}5\,\text{cm}^2$.« -/
theorem primer4 :
    (2 : ℝ) * 3.14 * 10 = 62.8 ∧ (15.7 : ℝ) / 62.8 = 1 / 4 ∧ (4 : ℝ) * 15.7 = 62.8 ∧ (1 / 4 : ℝ) * 360 = 90 ∧
      (∀ α : ℝ, α / 360 * 62.8 = 15.7 ↔ α = 90) ∧ (3.14 : ℝ) * 10 ^ 2 = 314 ∧ (314 : ℝ) / 4 = 78.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun α => ?_, by norm_num, by norm_num⟩
  constructor
  · intro h; linarith
  · rintro rfl; norm_num

/-- Primer 4 s točnim π: l = 15,7, r = 10 da α = 282,6/π ≈ 90° (na desetinke), izsek pa je točno 78,5 cm²
(p_i = l·r/2 ne vsebuje π).
pomozno – preverba Primera 4 s točnim π; lekcija računa s π ≈ 3,14 (trditev je primer4) -/
theorem primer4_tocno (α : ℝ) (h : l α 10 = 15.7) : α = 282.6 / π ∧ |α - 90| < 0.05 ∧ pi α 10 = 78.5 := by
  have hα : α = 282.6 / π := by
    rw [kot_iz_loka α 10 15.7 (by norm_num)] at h; rw [h]; field_simp; norm_num
  have hp := Real.pi_pos
  have l1 := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  refine ⟨hα, ?_, ?_⟩
  · rw [hα, abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; nlinarith
  · unfold l at h; unfold pi
    have : α / 360 * (π * 10 ^ 2) = 10 / 2 * (α / 360 * (2 * π * 10)) := by ring
    rw [this, h]; norm_num

/-- Predpostavka `primer4_tocno` se da izpolniti: α = 282,6/π. -/
example : l (282.6 / π) 10 = 15.7 := by
  unfold l; field_simp; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: brez deljenja s 360° (l = 60·2πr) dobimo lok, daljši od cele krožnice (pri r > 0);
pravi lok pri 0 ≤ α ≤ 360 ni daljši od krožnice.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#napaka-brez-360
besedilo: »Tako dobi lok, daljši od cele krožnice, kar ni mogoče.« -/
theorem napaka_brez_360 (r : ℝ) (hr : 0 < r) : 60 * (2 * π * r) > 2 * π * r ∧
    ∀ α, 0 ≤ α → α ≤ 360 → l α r ≤ o r := by
  have : 0 < 2 * π * r := by positivity
  refine ⟨by linarith, fun α h0 h1 => ?_⟩
  unfold l o
  have : α / 360 ≤ 1 := by rw [div_le_one (by norm_num)]; exact h1
  nlinarith

/-- Predpostavka `napaka_brez_360` se da izpolniti (r = 6). -/
example := (napaka_brez_360 6 (by norm_num)).2 60 (by norm_num) (by norm_num)

/-- Pogoste napake 3: premer d namesto polmera r = d : 2 da dvakrat daljši lok in štirikrat večji izsek.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#napaka-premer
besedilo: »Če naloga da premer $d$ in ga učenec vstavi kot $r$, dobi dvakrat daljši lok in štirikrat večji izsek.« -/
theorem napaka_premer (α d : ℝ) : l α d = 2 * l α (d / 2) ∧ pi α d = 4 * pi α (d / 2) := by
  unfold l pi; constructor <;> ring

/-- Pogoste napake 5: deljenje s 180° da dvakrat predolg lok; pri iskanju kota (r > 0) da polovico pravega
kota: če je α'/180·2πr = α/360·2πr, je α' = α/2.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#napaka-180
besedilo: »Kdor deli s $180^\circ$, dobi dvakrat predolg lok, pri iskanju kota pa polovico pravilnega kota.« -/
theorem napaka_180 (α r : ℝ) (hr : 0 < r) : α / 180 * (2 * π * r) = 2 * l α r ∧
    ∀ α', α' / 180 * (2 * π * r) = l α r → α' = α / 2 := by
  have : 0 < 2 * π * r := by positivity
  refine ⟨by unfold l; ring, fun α' h => ?_⟩
  unfold l at h
  have h2 : (α' / 180 - α / 360) * (2 * π * r) = 0 := by linarith
  rcases mul_eq_zero.mp h2 with h3 | h3
  · linarith
  · linarith

/-- Predpostavka `napaka_180` se da izpolniti (r = 6). -/
example := (napaka_180 60 6 (by norm_num)).2 30 (by unfold l; ring)

/-! ## Drugače: Korak za korakom, Kot zgodba, Bolj natančno -/

/-- Korak za korakom, 3. vrstica: obseg kroga s polmerom 12 je 2π · 12 = 24π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#korak3
besedilo: »Obseg kroga | $2\pi \cdot 12 = 24\pi$ |« -/
theorem korak3 (S : ℂ) : dolzinaLoka S 12 0 360 = 2 * π * 12 ∧ 2 * π * 12 = 24 * π := by
  rw [(dolzina_loka S 12 0 360 (by norm_num)).1]; exact ⟨by ring, by ring⟩

/-- Korak za korakom, 4. vrstica: lok s kotom 150° v krogu s polmerom 12 meri 5/12 · 24π = 10π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#korak4
besedilo: »Dolžina loka | $\frac{5}{12} \cdot 24\pi = 10\pi\,\text{cm}$ |« -/
theorem korak4 (S : ℂ) (φ : ℝ) : dolzinaLoka S 12 φ 150 = 5 / 12 * (24 * π) ∧ 5 / 12 * (24 * π) = 10 * π := by
  rw [(dolzina_loka S 12 φ 150 (by norm_num)).1]; exact ⟨by ring, by ring⟩

/-- Korak za korakom, 5. vrstica: ploščina kroga s polmerom 12 je π · 12² = 144π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#korak5
besedilo: »Ploščina kroga | $\pi \cdot 12^2 = 144\pi$ |« -/
theorem korak5 : (volume (Metric.ball (0 : ℂ) 12)).toReal = π * 12 ^ 2 ∧ π * 12 ^ 2 = 144 * π := by
  have h := ploscina_izseka 12 360 (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, by ring⟩
  have := h.2.2; rw [h.1] at this; linarith

/-- Korak za korakom, 6. vrstica: izsek s kotom 150° v krogu s polmerom 12 ima ploščino 5/12 · 144π = 60π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#korak6
besedilo: »Ploščina izseka | $\frac{5}{12} \cdot 144\pi = 60\pi\,\text{cm}^2$ |« -/
theorem korak6 : ploscinaIzseka 12 150 = 5 / 12 * (144 * π) ∧ 5 / 12 * (144 * π) = 60 * π := by
  rw [(ploscina_izseka 12 150 (by norm_num) (by norm_num) (by norm_num)).1]; exact ⟨by ring, by ring⟩

/-- Korak za korakom, nasvet: 5/12 · 24π = 5 · (24 : 12)π; najprej 24 : 12 = 2, nato 2 · 5 = 10; enako 10π kot v 4. vrstici.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#nasvet
besedilo: »Pri koraku 4 na primer najprej deliš $24 : 12 = 2$ in šele nato množiš $2 \cdot 5 = 10$.« -/
theorem nasvet (S : ℂ) : (24 : ℝ) / 12 = 2 ∧ (2 : ℝ) * 5 = 10 ∧ 5 / 12 * (24 * π) = 24 / 12 * 5 * π ∧
    dolzinaLoka S 12 0 150 = 2 * 5 * π := by
  refine ⟨by norm_num, by norm_num, by ring, ?_⟩
  rw [(korak4 S 0).1]; ring

/-- Korak za korakom: r = 12 cm, α = 150°: 150/360 = 5/12; obseg 2π·12 = 24π; lok 5/12·24π = 10π cm (24 : 12 = 2,
2·5 = 10); ploščina π·12² = 144π; izsek 5/12·144π = 60π cm²; π ≈ 3,14: l ≈ 31,4, p_i ≈ 188,4.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#korak-za-korakom
besedilo: »| 1 | Zapišemo delež | $\frac{150}{360}$ | | 2 | Okrajšamo (delimo s $30$) | $\frac{5}{12}$ | | 3 | Obseg kroga | $2\pi \cdot 12 = 24\pi$ | | 4 | Dolžina loka | $\frac{5}{12} \cdot 24\pi = 10\pi\,\text{cm}$ | | 5 | Ploščina kroga | $\pi \cdot 12^2 = 144\pi$ | | 6 | Ploščina izseka | $\frac{5}{12} \cdot 144\pi = 60\pi\,\text{cm}^2$ | | 7 | Približek ($\pi \approx 3{,}14$) | $l \approx 31{,}4\,\text{cm}$, $p_i \approx 188{,}4\,\text{cm}^2$ |« -/
theorem korak_za_korakom :
    (150 : ℝ) / 360 = 5 / 12 ∧ o 12 = 24 * π ∧ l 150 12 = 5 / 12 * (24 * π) ∧ 5 / 12 * (24 * π) = 10 * π ∧
      (24 : ℝ) / 12 = 2 ∧ (2 : ℝ) * 5 = 10 ∧ p 12 = 144 * π ∧ pi 150 12 = 5 / 12 * (144 * π) ∧
      5 / 12 * (144 * π) = 60 * π ∧ (10 : ℝ) * 3.14 = 31.4 ∧ (60 : ℝ) * 3.14 = 188.4 := by
  unfold o l p pi
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Kot zgodba: pri enakomernem kroženju z obhodom v 27 dneh se kazalec v 9 dneh zavrti za 9/27 = 1/3 kroga, torej za 120°; lok
Lune je tretjina obsega tirnice s poljubnim polmerom r ≥ 0.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#zgodba-tretjina
besedilo: »Po $9$ dneh se je zavrtel za $\dfrac{9}{27} = \dfrac{1}{3}$ kroga, torej za $120^\circ$. »Luna je opravila tretjino poti okoli Zemlje,« pomisli Nika. »Njen lok je torej tretjina obsega tirnice.«« -/
theorem zgodba_tretjina (kot : ℝ → ℝ) (ω : ℝ) (hk : ∀ t, kot t = ω * t) (h : kot 27 = 360) (S : ℂ) (r φ : ℝ) (hr : 0 ≤ r) :
    kot 9 / kot 27 = 9 / 27 ∧ (9 : ℝ) / 27 = 1 / 3 ∧ kot 9 = 120 ∧
      dolzinaLoka S r φ (kot 9) = 1 / 3 * dolzinaLoka S r φ 360 := by
  have e : kot 9 = 120 := by rw [hk] at h ⊢; linarith
  refine ⟨by rw [e, h]; norm_num, by norm_num, e, ?_⟩
  rw [e, (dolzina_loka S r φ 120 hr).2.2]; norm_num

/-- Predpostavke `zgodba_tretjina` se dajo izpolniti (ω = 360/27). -/
example := zgodba_tretjina (fun t => 360 / 27 * t) (360 / 27) (fun _ => rfl) (by norm_num) 0 384000 0 (by norm_num)

/-- Kot zgodba (Luna): 9/27 = 1/3 kroga, 1/3·360° = 120°; 1/3·2·3,14·384 000 = 803 840 km, okroglo 800 000 km;
izsek s kotom 120° je tretjina kroga (isti delež kot lok).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#zgodba
besedilo: »$\dfrac{1}{3} \cdot 2 \cdot 3{,}14 \cdot 384\,000\,\text{km} = 803\,840\,\text{km}$, okroglo $800\,000\,\text{km}$.« -/
theorem zgodba :
    (9 : ℝ) / 27 = 1 / 3 ∧ (1 / 3 : ℝ) * 360 = 120 ∧ (1 / 3 : ℝ) * 2 * 3.14 * 384000 = 803840 ∧
      |(803840 : ℝ) - 800000| < 50000 ∧ ∀ r, pi 120 r = 1 / 3 * p r ∧ l 120 r = 1 / 3 * o r := by
  unfold pi p l o
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [abs_lt], fun r => ⟨?_, ?_⟩⟩ <;> ring

/-- Bolj natančno: lok je premo sorazmeren s kotom (k-krat večji kot da k-krat daljši lok), za polni kot 360° je
lok cela krožnica 2πr; enako za izsek (polni kot da cel krog).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#premo-sorazmerno
besedilo: »Dolžina loka je **premo sorazmerna** s središčnim kotom: če kot podvojimo, se podvoji tudi lok, če ga potrojimo, se potroji. Za polni kot $360^\circ$ je lok cela krožnica z dolžino $2\pi r$.« -/
theorem premo_sorazmerno (k α r : ℝ) :
    l (k * α) r = k * l α r ∧ l 360 r = 2 * π * r ∧ pi (k * α) r = k * pi α r ∧ pi 360 r = π * r ^ 2 := by
  unfold l pi; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Bolj natančno: sorazmerji l : 2πr = α : 360° in p_i : πr² = α : 360° (pri r ≠ 0).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#sorazmerje
besedilo: »$$l : 2\pi r = \alpha : 360^\circ$$« -/
theorem sorazmerje (α r : ℝ) (hr : r ≠ 0) : l α r / (2 * π * r) = α / 360 ∧ pi α r / (π * r ^ 2) = α / 360 := by
  unfold l pi
  have : π ≠ 0 := Real.pi_ne_zero
  constructor <;> field_simp

/-- Predpostavka `sorazmerje` se da izpolniti (r = 6). -/
example := sorazmerje 60 6 (by norm_num)

/-- Bolj natančno: iz sorazmerja L : 2πr = α : 360 (r > 0) sledi natanko L = α/360 · 2πr.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#iz-sorazmerja-lok
besedilo: »in od tod $l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$.« -/
theorem iz_sorazmerja_lok (L α r : ℝ) (hr : 0 < r) : L / (2 * π * r) = α / 360 ↔ L = α / 360 * (2 * π * r) :=
  div_eq_iff (by positivity)

/-- Predpostavka `iz_sorazmerja_lok` se da izpolniti. -/
example := iz_sorazmerja_lok (2 * π) 60 6 (by norm_num)

/-- Bolj natančno: ploščina izseka je premo sorazmerna s kotom, zato velja sorazmerje p_i : πr² = α : 360 (r > 0, 0 ≤ α ≤ 360).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#sorazmerje-izsek
besedilo: »$$p_i : \pi r^2 = \alpha : 360^\circ$$« -/
theorem sorazmerje_izsek (r α : ℝ) (hr : 0 < r) (h0 : 0 ≤ α) (h1 : α ≤ 360) :
    ploscinaIzseka r α / (π * r ^ 2) = α / 360 ∧ ploscinaIzseka r 360 = π * r ^ 2 := by
  have hp : π * r ^ 2 ≠ 0 := by positivity
  rw [(ploscina_izseka r α hr.le h0 h1).1, (ploscina_izseka r 360 hr.le (by norm_num) le_rfl).1]
  exact ⟨mul_div_cancel_right₀ _ hp, by ring⟩

/-- Predpostavke `sorazmerje_izsek` se dajo izpolniti. -/
example := sorazmerje_izsek 6 60 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: iz sorazmerja Q : πr² = α : 360 (r > 0) sledi natanko Q = α/360 · πr².
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#iz-sorazmerja-izsek
besedilo: »Od tod $p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$.« -/
theorem iz_sorazmerja_izsek (Q α r : ℝ) (hr : 0 < r) : Q / (π * r ^ 2) = α / 360 ↔ Q = α / 360 * (π * r ^ 2) :=
  div_eq_iff (by positivity)

/-- Predpostavka `iz_sorazmerja_izsek` se da izpolniti. -/
example := iz_sorazmerja_izsek (6 * π) 60 6 (by norm_num)

/-- Bolj natančno: ploščina izseka je p_i = α/360 · πr² = (α/360 · 2πr) · r/2 = l · r/2, kjer je l dolžina njegovega loka.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#izsek-veriga
besedilo: »$$p_i = \frac{\alpha}{360^\circ} \cdot \pi r^2 = \left(\frac{\alpha}{360^\circ} \cdot 2\pi r\right) \cdot \frac{r}{2} = l \cdot \frac{r}{2}$$« -/
theorem izsek_veriga (S : ℂ) (r φ α : ℝ) (hr : 0 ≤ r) (h0 : 0 ≤ α) (h1 : α ≤ 360) :
    ploscinaIzseka r α = α / 360 * (π * r ^ 2) ∧ α / 360 * (π * r ^ 2) = (α / 360 * (2 * π * r)) * (r / 2) ∧
      ploscinaIzseka r α = dolzinaLoka S r φ α * (r / 2) := by
  have e := (ploscina_izseka r α hr h0 h1).1
  exact ⟨e, by ring, by rw [e, (dolzina_loka S r φ α hr).1]; ring⟩

/-- Predpostavke `izsek_veriga` se dajo izpolniti. -/
example := izsek_veriga 0 6 0 60 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: p_i = α/360·πr² = (α/360·2πr)·r/2 = l·r/2.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#izsek-iz-loka
besedilo: »Obe formuli povezuje zveza $p_i = \dfrac{l \cdot r}{2}$« -/
theorem izsek_iz_loka (α r : ℝ) : pi α r = l α r * r / 2 := by
  calc pi α r = α / 360 * (π * r ^ 2) := rfl
    _ = (α / 360 * (2 * π * r)) * (r / 2) := by ring
    _ = l α r * r / 2 := by unfold l; ring

/-! ## Preveri se -/

/-- Preveri se 1: 12π in 36π sta obseg in ploščina celega kroga s polmerom 6; za kot 90° ju je treba množiti z deležem
90/360 = 1/4, zato lok ni 12π in izsek ni 36π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz1-cel-krog
besedilo: »To sta obseg in ploščina celega kroga. Manjka množenje z deležem $\dfrac{90}{360} = \dfrac{1}{4}$.« -/
theorem kviz1_cel_krog (S : ℂ) :
    dolzinaLoka S 6 0 360 = 12 * π ∧ ploscinaIzseka 6 360 = 36 * π ∧ (90 : ℝ) / 360 = 1 / 4 ∧
      dolzinaLoka S 6 0 90 = 1 / 4 * (12 * π) ∧ ploscinaIzseka 6 90 = 1 / 4 * (36 * π) ∧
      dolzinaLoka S 6 0 90 ≠ 12 * π ∧ ploscinaIzseka 6 90 ≠ 36 * π := by
  have hp := Real.pi_pos
  rw [(dolzina_loka S 6 0 360 (by norm_num)).1, (dolzina_loka S 6 0 90 (by norm_num)).1,
    (ploscina_izseka 6 360 (by norm_num) (by norm_num) le_rfl).1, (ploscina_izseka 6 90 (by norm_num) (by norm_num) (by norm_num)).1]
  exact ⟨by ring, by ring, by norm_num, by ring, by ring, by intro h; linarith, by intro h; linarith⟩

/-- Preveri se 1: pri 90° in r = 6 je delež 1/4, lok 1/4·12π = 3π cm, izsek 1/4·36π = 9π cm²
(ne obratno: 9π ≠ 3π).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz1
besedilo: »Delež je $\dfrac{1}{4}$. Lok: $\dfrac{1}{4} \cdot 12\pi = 3\pi\,\text{cm}$, izsek: $\dfrac{1}{4} \cdot 36\pi = 9\pi\,\text{cm}^2$.« -/
theorem kviz1 : (90 : ℝ) / 360 = 1 / 4 ∧ l 90 6 = 1 / 4 * (12 * π) ∧ 1 / 4 * (12 * π) = 3 * π ∧
    pi 90 6 = 1 / 4 * (36 * π) ∧ 1 / 4 * (36 * π) = 9 * π ∧ 3 * π ≠ 9 * π := by
  have := Real.pi_pos
  unfold l pi
  refine ⟨by norm_num, by ring, by ring, by ring, by ring, by intro h; linarith⟩

/-- Preveri se 2: krog s ploščino 200 cm², kot 89°: izsek 89/360·200 ≈ 49,4 cm², malo manj od četrtine 50 cm².
Napačni odgovori: polovica 100 cm² je izsek s kotom 180°, osmina 25 cm² izsek s kotom 45°, 89° pa je skoraj
dvakrat 45° (|89 − 2·45| = 1).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz2
besedilo: »Četrtina od $200\,\text{cm}^2$ je $50\,\text{cm}^2$; izsek je malo manjši, približno $49{,}4\,\text{cm}^2$.« -/
theorem kviz2 : (89 : ℝ) / 360 * 200 < 200 / 4 ∧ (200 : ℝ) / 4 = 50 ∧ |(89 : ℝ) / 360 * 200 - 49.4| < 0.05 ∧
    |(89 : ℝ) / 360 * 200 - 50| < 1 ∧ (180 : ℝ) / 360 * 200 = 100 ∧ (180 : ℝ) / 360 = 1 / 2 ∧
    (45 : ℝ) / 360 * 200 = 25 ∧ (45 : ℝ) / 360 = 1 / 8 ∧ |(89 : ℝ) - 2 * 45| = 1 := by
  norm_num [abs_lt]

/-- Preveri se 3: pri istem kotu je delež enak (izsek s polmerom r in 2r je oba krat isti delež α/360 kroga),
ploščina pa 2r·2r = 4·r·r, torej štirikrat večja.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz3
besedilo: »Delež ostane enak, namesto $r \cdot r$ pa dobimo $2r \cdot 2r = 4 \cdot r \cdot r$.« -/
theorem kviz3 (α r : ℝ) : pi α r = α / 360 * p r ∧ pi α (2 * r) = α / 360 * p (2 * r) ∧
    (2 * r) * (2 * r) = 4 * (r * r) ∧ pi α (2 * r) = 4 * pi α r :=
  ⟨rfl, rfl, by ring, (dvakrat_polmer α r).2⟩

/-- Preveri se 4: lok 6π v krogu s polmerom 9: obseg 2π·9 = 18π, delež 6π/18π = 1/3, kot 120° (edina rešitev).
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz4
besedilo: »zato je $\alpha = \dfrac{1}{3} \cdot 360^\circ = 120^\circ$« -/
theorem kviz4 (α : ℝ) : l α 9 = 6 * π ↔ α = 120 := by
  have hp := Real.pi_ne_zero
  rw [kot_iz_loka α 9 _ (by norm_num)]
  have : 360 * (6 * π) / (2 * π * 9) = 120 := by field_simp; norm_num
  rw [this]

/-- Preveri se 4, koraki odgovora: 2π·9 = 18π, 6π/18π = 1/3, 1/3·360° = 120°. Napačni odgovori: s polnim kotom
180° dobiš 1/3·180° = 60°; z obsegom 9π (9 kot premer) delež 6π/9π = 2/3 in 2/3·360° = 240°; 360° : 9 = 40°.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz4-koraki
besedilo: »Obseg je $2\pi \cdot 9 = 18\pi\,\text{cm}$. Delež: $\dfrac{6\pi}{18\pi} = \dfrac{1}{3}$, zato je $\alpha = \dfrac{1}{3} \cdot 360^\circ = 120^\circ$.« -/
theorem kviz4_koraki : o 9 = 18 * π ∧ 6 * π / (18 * π) = 1 / 3 ∧ (1 / 3 : ℝ) * 360 = 120 ∧
    (1 / 3 : ℝ) * 180 = 60 ∧ 6 * π / (9 * π) = 2 / 3 ∧ (2 / 3 : ℝ) * 360 = 240 ∧ (360 : ℝ) / 9 = 40 := by
  have hp := Real.pi_ne_zero
  unfold o
  refine ⟨by ring, by field_simp; norm_num, by norm_num, by norm_num, by field_simp; norm_num, by norm_num,
    by norm_num⟩

/-- Preveri se 5: v 20 minutah minutni kazalec opravi 20/60 = 1/3 kroga, 120°; pot konice
l = 1/3·2π·12 = 8π ≈ 25,1 cm (tudi s π ≈ 3,14: 8·3,14 = 25,12). Napačni odgovori: cel obseg 24·3,14 ≈ 75,4
in ploščina izseka 1/3·π·12² = 48π, 48·3,14 ≈ 150,7; z 20° namesto 120° pa lok 20/360·2π·12 = 4π/3 ≈ 4,2 cm.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz5
besedilo: »$l = \dfrac{1}{3} \cdot 2\pi \cdot 12\,\text{cm} = 8\pi\,\text{cm} \approx 25{,}1\,\text{cm}$« -/
theorem kviz5 :
    (20 : ℝ) / 60 * 360 = 120 ∧ l 120 12 = 1 / 3 * (2 * π * 12) ∧ 1 / 3 * (2 * π * 12) = 8 * π ∧
      |8 * π - 25.1| < 0.05 ∧ (8 : ℝ) * 3.14 = 25.12 ∧ |(24 : ℝ) * 3.14 - 75.4| < 0.05 ∧
      pi 120 12 = 48 * π ∧ |(48 : ℝ) * 3.14 - 150.7| < 0.05 ∧ l 20 12 = 4 / 3 * π ∧
      |4 / 3 * π - 4.2| < 0.05 := by
  unfold l pi
  refine ⟨by norm_num, by norm_num, by ring, blizu _ _ _ (by norm_num) (by norm_num) (by norm_num), by norm_num,
    by norm_num [abs_lt], by ring, by norm_num [abs_lt], by ring,
    blizu _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Preveri se 5: 48π = 1/3 · π · 12² je ploščina izseka s kotom 120° in polmerom 12; pot konice kazalca je lok, dolg 8π ≠ 48π.
trditev: MAT-OS-8/krozni-lok-in-krozni-izsek#kviz5-izsek
besedilo: »To je $\dfrac{1}{3} \cdot \pi \cdot 12^2 = 48\pi$, ploščina izseka v $\text{cm}^2$. Pot konice je lok.« -/
theorem kviz5_izsek (S : ℂ) (φ : ℝ) :
    ploscinaIzseka 12 120 = 1 / 3 * π * 12 ^ 2 ∧ 1 / 3 * π * 12 ^ 2 = 48 * π ∧ dolzinaLoka S 12 φ 120 = 8 * π ∧
      8 * π ≠ 48 * π := by
  rw [(dolzina_loka S 12 φ 120 (by norm_num)).1, (ploscina_izseka 12 120 (by norm_num) (by norm_num) (by norm_num)).1]
  exact ⟨by ring, by ring, by ring, by intro h; linarith [Real.pi_pos]⟩

end Evklid.Lekcije.MAT_OS_8.KrozniLokInKrozniIzsek
