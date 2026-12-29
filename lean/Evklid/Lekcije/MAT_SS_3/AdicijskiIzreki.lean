/-
vir: content/lessons/MAT-SS-3/adicijski-izreki.md
sha256: 2a29ebd3c4c97f52e76c8913a8d138b775535207abb6406faf2cf15be272a2b0
Ni v Leanu: uganka s pico in zgodba o torti kot besedilo (dokazani so njuni računi); simulacija »Adicijski
izreki«; geometrijska utemeljitev z zrcaljenjem čez os x (dokazani sta enakosti cos(−β) = cos β,
sin(−β) = −sin β); »graf sinusa, premaknjen za 90° v levo, je graf kosinusa« (dokazana je enakost
sin(90° + β) = cos β); napotki, kako si formulo zapomniti, »izbereš obliko, ki vsebuje znano funkcijo«, navodila v
Postopku; besedila nalog, vprašanja, ponujeni odgovori in točkovanje; navedbe »priloga / na pamet«;
»kosinus pada« v razlagi napake pri Preveri se 3 (dokazano
je le cos 75° < cos 60° = 0,5 z izračunanima vrednostma). Primer 3, korak 5: dokazano je, da je razdalja
točne lege natanko 12 cm in da je √(4,71² + 11,04²) med 11,95 in 12,05 (»≈ 12,0«).
Model: koti so v radianih (75° = 5π/12 ipd.). Tangens: v Leanu je x/0 = 0, zato tan x = 0, kjer je cos x = 0; izreki
za tangens imajo zato pogoje cos ≠ 0, ki jih lekcija ne zapiše, a jih potrebuje (sicer tangens ne obstaja).
»≈ a« na k decimalk je zapisano kot a − ½·10⁻ᵏ < vrednost < a + ½·10⁻ᵏ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.AdicijskiIzreki

open Real

/-! ## Pomožne ocene korenov -/

/-- Pomožna trditev: 1,4142 < √2 < 1,4143.
pomozno -/
theorem koren2 : (1.4142 : ℝ) < √2 ∧ √2 < 1.4143 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
/-- Pomožna trditev: 1,7320 < √3 < 1,7321.
pomozno -/
theorem koren3 : (1.7320 : ℝ) < √3 ∧ √3 < 1.7321 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
/-- Pomožna trditev: 2,4494 < √6 < 2,4495.
pomozno -/
theorem koren6 : (2.4494 : ℝ) < √6 ∧ √6 < 2.4495 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
/-- Pomožna trditev: √2 · √3 = √6.
pomozno -/
theorem koren2_3 : √2 * √3 = √6 := by
  rw [← Real.sqrt_mul (by norm_num)]; norm_num
/-- Pomožna trditev: (√2)² = 2.
pomozno -/
theorem kv2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
/-- Pomožna trditev: (√3)² = 3.
pomozno -/
theorem kv3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

/-! ## Razlaga -/

/-- Zakaj se tega učimo (uganka): sin 45° + sin 30° = √2/2 + 1/2 ≈ 1,207 in je večje od 1, zato ne more
biti sin 75° (sinus nikoli ne preseže 1).
trditev: MAT-SS-3/adicijski-izreki#uganka
besedilo: »Dobiš $\dfrac{\sqrt{2}}{2} + \dfrac{1}{2} \approx 1{,}207$. To ne more biti res, saj sinus nikoli ne preseže $1$. Sinus vsote torej **ni** vsota sinusov.« -/
theorem uganka : sin (π / 4) + sin (π / 6) = √2 / 2 + 1 / 2 ∧
    (1.2065 : ℝ) < √2 / 2 + 1 / 2 ∧ √2 / 2 + 1 / 2 < 1.2075 ∧
    1 < sin (π / 4) + sin (π / 6) ∧ sin (π / 4) + sin (π / 6) ≠ sin (π / 4 + π / 6) := by
  have h := koren2
  have hs : sin (π / 4) + sin (π / 6) = √2 / 2 + 1 / 2 := by rw [sin_pi_div_four, sin_pi_div_six]
  refine ⟨hs, by linarith, by linarith, by rw [hs]; linarith, ?_⟩
  intro he
  have := sin_le_one (π / 4 + π / 6)
  rw [← he, hs] at this; linarith
/-- Razlaga 1, tabela, stolpec »križni«: sin α cos β + cos α sin β za pare 30° + 60°, 30° + 30°, 60° + 90°,
45° + 30° je 1, √3/2 ≈ 0,866, 1/2 in (√6 + √2)/4 ≈ 0,966.
trditev: MAT-SS-3/adicijski-izreki#tabela-krizni
besedilo: »| $30^\circ + 60^\circ$ | $1$ | $1$ | | $30^\circ + 30^\circ$ | $0{,}866$ | $0{,}866$ | | $60^\circ + 90^\circ$ | $0{,}5$ | $0{,}5$ | | $45^\circ + 30^\circ$ | $0{,}966$ | $0{,}966$ |« -/
theorem tabela_krizni :
    sin (π / 6) * cos (π / 3) + cos (π / 6) * sin (π / 3) = 1 ∧
    sin (π / 6) * cos (π / 6) + cos (π / 6) * sin (π / 6) = √3 / 2 ∧
    sin (π / 3) * cos (π / 2) + cos (π / 3) * sin (π / 2) = 1 / 2 ∧
    sin (π / 4) * cos (π / 6) + cos (π / 4) * sin (π / 6) = (√6 + √2) / 4 ∧
    (0.8655 : ℝ) < √3 / 2 ∧ √3 / 2 < 0.8665 ∧
    (0.9655 : ℝ) < (√6 + √2) / 4 ∧ (√6 + √2) / 4 < 0.9665 := by
  have h2 := koren2; have h3 := koren3; have h6 := koren6
  simp only [sin_pi_div_six, cos_pi_div_six, sin_pi_div_three, cos_pi_div_three, sin_pi_div_two,
    cos_pi_div_two, sin_pi_div_four, cos_pi_div_four]
  refine ⟨?_, by ring, by ring, ?_, by linarith, by linarith, by linarith, by linarith⟩
  · nlinarith [kv3]
  · rw [← koren2_3]; ring
/-- Razlaga 1, tabela, stolpec sin(α + β): sin 90° = 1, sin 60° = √3/2, sin 150° = 1/2,
sin 75° = (√6 + √2)/4; križni izraz se ujema v vsaki vrstici.
trditev: MAT-SS-3/adicijski-izreki#tabela-vsota
besedilo: »| $30^\circ + 60^\circ$ | $1$ | $1$ | | $30^\circ + 30^\circ$ | $0{,}866$ | $0{,}866$ | | $60^\circ + 90^\circ$ | $0{,}5$ | $0{,}5$ | | $45^\circ + 30^\circ$ | $0{,}966$ | $0{,}966$ |« -/
theorem tabela_vsota :
    sin (π / 6 + π / 3) = 1 ∧ sin (π / 6 + π / 6) = √3 / 2 ∧ sin (π / 3 + π / 2) = 1 / 2 ∧
    sin (π / 4 + π / 6) = (√6 + √2) / 4 := by
  obtain ⟨a, b, c, d, -⟩ := tabela_krizni
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [sin_add] <;> assumption
/-- Razlaga 1: vsota sinusov se za iste pare ne ujema nikjer: dá (1 + √3)/2 ≈ 1,366; 1; (√3 + 2)/2 ≈ 1,866 in
(√2 + 1)/2 ≈ 1,207, kar je vsakič različno od sin(α + β).
trditev: MAT-SS-3/adicijski-izreki#tabela-naivno
besedilo: »Vsota sinusov se ne ujema nikjer: za iste pare kotov da $1{,}366$; $1$; $1{,}866$ in $1{,}207$.« -/
theorem tabela_naivno :
    sin (π / 6) + sin (π / 3) = (1 + √3) / 2 ∧ sin (π / 6) + sin (π / 6) = 1 ∧
    sin (π / 3) + sin (π / 2) = (√3 + 2) / 2 ∧ sin (π / 4) + sin (π / 6) = (√2 + 1) / 2 ∧
    (1.3655 : ℝ) < (1 + √3) / 2 ∧ (1 + √3) / 2 < 1.3665 ∧
    (1.8655 : ℝ) < (√3 + 2) / 2 ∧ (√3 + 2) / 2 < 1.8665 ∧
    (1.2065 : ℝ) < (√2 + 1) / 2 ∧ (√2 + 1) / 2 < 1.2075 ∧
    sin (π / 6) + sin (π / 3) ≠ sin (π / 6 + π / 3) ∧
    sin (π / 6) + sin (π / 6) ≠ sin (π / 6 + π / 6) ∧
    sin (π / 3) + sin (π / 2) ≠ sin (π / 3 + π / 2) ∧
    sin (π / 4) + sin (π / 6) ≠ sin (π / 4 + π / 6) := by
  obtain ⟨a, b, c, d⟩ := tabela_vsota
  have h2 := koren2; have h3 := koren3; have h6 := koren6
  simp only [a, b, c, d, sin_pi_div_six, sin_pi_div_three, sin_pi_div_two, sin_pi_div_four]
  refine ⟨by ring, by ring, by ring, by ring, by linarith, by linarith, by linarith, by linarith,
    by linarith, by linarith, by intro h; linarith, by intro h; linarith, by intro h; linarith,
    by intro h; linarith⟩
/-- Razlaga 2: adicijski izrek za sinus, sin(α + β) = sin α cos β + cos α sin β (za vse kote).
trditev: MAT-SS-3/adicijski-izreki#sinus-vsote
besedilo: »$$\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$$« -/
theorem sinus_vsote (α β : ℝ) : sin (α + β) = sin α * cos β + cos α * sin β := sin_add α β
/-- Razlaga 2, Premisli: sin(90° + β) = sin 90° cos β + cos 90° sin β = 1·cos β + 0·sin β = cos β.
trditev: MAT-SS-3/adicijski-izreki#sinus-90-plus
besedilo: »Graf sinusa, premaknjen za $90^\circ$ v levo, je ravno graf kosinusa.« -/
theorem sinus_90_plus (β : ℝ) : sin (π / 2 + β) = cos β := by
  calc sin (π / 2 + β) = sin (π / 2) * cos β + cos (π / 2) * sin β := sin_add _ _
    _ = 1 * cos β + 0 * sin β := by rw [sin_pi_div_two, cos_pi_div_two]
    _ = cos β := by ring
/-- Razlaga 3: adicijski izrek za kosinus, cos(α + β) = cos α cos β − sin α sin β.
trditev: MAT-SS-3/adicijski-izreki#kosinus-vsote
besedilo: »$$\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$$« -/
theorem kosinus_vsote (α β : ℝ) : cos (α + β) = cos α * cos β - sin α * sin β := cos_add α β
/-- Razlaga 3, preizkus: cos 30° cos 60° − sin 30° sin 60° = √3/4 − √3/4 = 0 = cos 90°; s plusom bi dobili
√3/2 ≈ 0,866 ≠ 0.
trditev: MAT-SS-3/adicijski-izreki#kosinus-preizkus
besedilo: »Preizkus z $\alpha = 30^\circ$, $\beta = 60^\circ$: $\cos 30^\circ \cos 60^\circ - \sin 30^\circ \sin 60^\circ = \dfrac{\sqrt{3}}{4} - \dfrac{\sqrt{3}}{4} = 0$, in res je $\cos 90^\circ = 0$. S plusom bi dobili $\dfrac{\sqrt{3}}{2} \approx 0{,}866$, kar je napačno.« -/
theorem kosinus_preizkus :
    cos (π / 6) * cos (π / 3) - sin (π / 6) * sin (π / 3) = √3 / 4 - √3 / 4 ∧
    √3 / 4 - √3 / 4 = cos (π / 2) ∧
    cos (π / 6) * cos (π / 3) + sin (π / 6) * sin (π / 3) = √3 / 2 ∧ √3 / 2 ≠ cos (π / 2) := by
  have h3 := koren3
  simp only [cos_pi_div_six, cos_pi_div_three, sin_pi_div_six, sin_pi_div_three, cos_pi_div_two]
  refine ⟨by ring, by ring, by ring, by intro h; linarith⟩
/-- Razlaga 4: cos(−β) = cos β in sin(−β) = −sin β.
trditev: MAT-SS-3/adicijski-izreki#nasprotni-kot
besedilo: »Zato je $\cos(-\beta) = \cos\beta$ in $\sin(-\beta) = -\sin\beta$.« -/
theorem nasprotni_kot (β : ℝ) : cos (-β) = cos β ∧ sin (-β) = -sin β := ⟨cos_neg β, sin_neg β⟩
/-- Razlaga 4 in Ustno vprašanje 1: izreka za razliko dobimo z vstavitvijo −β:
sin(α − β) = sin α cos β − cos α sin β.
trditev: MAT-SS-3/adicijski-izreki#sinus-razlike
besedilo: »$$\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta$$« -/
theorem sinus_razlike (α β : ℝ) : sin (α - β) = sin α * cos β - cos α * sin β := by
  calc sin (α - β) = sin (α + -β) := by rw [sub_eq_add_neg]
    _ = sin α * cos (-β) + cos α * sin (-β) := sin_add _ _
    _ = sin α * cos β - cos α * sin β := by rw [cos_neg, sin_neg]; ring
/-- Razlaga 4 in Ustno vprašanje 1: cos(α − β) = cos α cos β + sin α sin β.
trditev: MAT-SS-3/adicijski-izreki#kosinus-razlike
besedilo: »$$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$$« -/
theorem kosinus_razlike (α β : ℝ) : cos (α - β) = cos α * cos β + sin α * sin β := by
  calc cos (α - β) = cos (α + -β) := by rw [sub_eq_add_neg]
    _ = cos α * cos (-β) - sin α * sin (-β) := cos_add _ _
    _ = cos α * cos β + sin α * sin β := by rw [cos_neg, sin_neg]; ring
/-- Razlaga 4 in Povzetek: tan(α + β) = (tan α + tan β)/(1 − tan α tan β), kjer tangensi obstajajo
(cos α, cos β, cos(α + β) ≠ 0).
trditev: MAT-SS-3/adicijski-izreki#tangens-vsote
besedilo: »$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$« -/
theorem tangens_vsote (α β : ℝ) (ha : cos α ≠ 0) (hb : cos β ≠ 0) (h : cos (α + β) ≠ 0) :
    tan (α + β) = (tan α + tan β) / (1 - tan α * tan β) := by
  rw [cos_add] at h
  simp only [tan_eq_sin_div_cos, sin_add, cos_add]
  have h1 : 1 - sin α / cos α * (sin β / cos β) = (cos α * cos β - sin α * sin β) / (cos α * cos β) := by
    field_simp
  rw [h1]
  field_simp
/-- Razlaga 4 in Povzetek: tan(α − β) = (tan α − tan β)/(1 + tan α tan β), kjer tangensi obstajajo.
trditev: MAT-SS-3/adicijski-izreki#tangens-razlike
besedilo: »$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$« -/
theorem tangens_razlike (α β : ℝ) (ha : cos α ≠ 0) (hb : cos β ≠ 0) (h : cos (α - β) ≠ 0) :
    tan (α - β) = (tan α - tan β) / (1 + tan α * tan β) := by
  have hb' : cos (-β) ≠ 0 := by rwa [cos_neg]
  rw [sub_eq_add_neg] at h ⊢
  rw [tangens_vsote α (-β) ha hb' h, tan_neg]
  ring
/-- Predpostavke trditve `tangens_razlike` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  tangens_razlike 0 0 (by simp) (by simp) (by simp)
/-- Predpostavke trditve `tangens_vsote` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  tangens_vsote 0 0 (by simp) (by simp) (by simp)
/-- Razlaga 5 in Ustno vprašanje 2: sin 2α = sin α cos α + cos α sin α = 2 sin α cos α.
trditev: MAT-SS-3/adicijski-izreki#sinus-dvojnega
besedilo: »$\sin 2\alpha = \sin\alpha\cos\alpha + \cos\alpha\sin\alpha = 2\sin\alpha\cos\alpha$« -/
theorem sinus_dvojnega (α : ℝ) : sin (2 * α) = 2 * sin α * cos α := by
  calc sin (2 * α) = sin (α + α) := by rw [two_mul]
    _ = sin α * cos α + cos α * sin α := sin_add _ _
    _ = 2 * sin α * cos α := by ring
/-- Razlaga 5 in Ustno vprašanje 2: cos 2α = cos²α − sin²α = 1 − 2 sin²α = 2 cos²α − 1.
trditev: MAT-SS-3/adicijski-izreki#kosinus-dvojnega
besedilo: »$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$$ Z zvezo $\sin^2\alpha + \cos^2\alpha = 1$ ima kosinus dvojnega kota še dve obliki. Izbereš tisto, ki vsebuje funkcijo, ki jo poznaš: $$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$« -/
theorem kosinus_dvojnega (α : ℝ) : cos (2 * α) = cos α ^ 2 - sin α ^ 2 ∧
    cos α ^ 2 - sin α ^ 2 = 1 - 2 * sin α ^ 2 ∧ 1 - 2 * sin α ^ 2 = 2 * cos α ^ 2 - 1 := by
  have h := sin_sq_add_cos_sq α
  refine ⟨?_, by linarith, by linarith⟩
  calc cos (2 * α) = cos (α + α) := by rw [two_mul]
    _ = cos α * cos α - sin α * sin α := cos_add _ _
    _ = cos α ^ 2 - sin α ^ 2 := by ring
/-- Razlaga 5: tan 2α = 2 tan α/(1 − tan²α), kjer tangensa obstajata (cos α ≠ 0, cos 2α ≠ 0).
trditev: MAT-SS-3/adicijski-izreki#tangens-dvojnega
besedilo: »Za tangens velja $\tan 2\alpha = \dfrac{2\tan\alpha}{1 - \tan^2\alpha}$.« -/
theorem tangens_dvojnega (α : ℝ) (ha : cos α ≠ 0) (h : cos (2 * α) ≠ 0) :
    tan (2 * α) = 2 * tan α / (1 - tan α ^ 2) := by
  rw [two_mul] at h ⊢
  rw [tangens_vsote α α ha ha h]; ring
/-- Predpostavke trditve `tangens_dvojnega` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : cos (0:ℝ) ≠ 0 ∧ cos (2 * (0:ℝ)) ≠ 0 := (by simp); tangens_dvojnega (ha := w.1) (h := w.2)
/-- Razlaga 5, Premisli, Pogoste napake in Preveri se 4: za ostri kot (0 < α < 90°) je sin 2α < 2 sin α,
ker je 0 < cos α < 1.
trditev: MAT-SS-3/adicijski-izreki#dvojni-manjsi
besedilo: »Pravilno je $2\sin\alpha\cos\alpha$, kar je za ostre kote vedno manj kot $2\sin\alpha$.« -/
theorem dvojni_manjsi (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) : sin (2 * α) < 2 * sin α := by
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith [pi_pos])
  have hc : cos α < 1 := by
    have : cos α < cos 0 := cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h1.le h0
    rwa [cos_zero] at this
  rw [sinus_dvojnega]; nlinarith
/-- Predpostavke trditve `dvojni_manjsi` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) < π / 6 ∧ π / 6 < π / 2 := ⟨by positivity, by linarith [pi_pos]⟩; dvojni_manjsi (h0 := w.1) (h1 := w.2)
/-- Razlaga 5, Premisli: sin 2α = 2 sin α velja natanko tedaj, ko je sin α = 0 ali cos α = 1
(iz 2 sin α cos α = 2 sin α sledi sin α (cos α − 1) = 0).
trditev: MAT-SS-3/adicijski-izreki#dvojni-enak
besedilo: »Enakost bi veljala le pri $\cos\alpha = 1$ ali $\sin\alpha = 0$.« -/
theorem dvojni_enak (α : ℝ) : sin (2 * α) = 2 * sin α ↔ (sin α = 0 ∨ cos α = 1) := by
  rw [sinus_dvojnega]
  constructor
  · intro h
    have : sin α * (cos α - 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · exact Or.inl h0
    · exact Or.inr (by linarith)
  · rintro (h | h) <;> rw [h] <;> ring
/-- Razlaga 5, Premisli: za α = 60° je 2 sin α = √3 ≈ 1,732, sin 120° = √3/2 ≈ 0,866.
trditev: MAT-SS-3/adicijski-izreki#premisli-60
besedilo: »Za $\alpha = 60^\circ$ je $2\sin\alpha \approx 1{,}732$, $\sin 120^\circ$ pa le $0{,}866$.« -/
theorem premisli_60 : 2 * sin (π / 3) = √3 ∧ sin (2 * (π / 3)) = √3 / 2 ∧
    (1.7315 : ℝ) < √3 ∧ √3 < 1.7325 ∧ (0.8655 : ℝ) < √3 / 2 ∧ √3 / 2 < 0.8665 := by
  have h3 := koren3
  refine ⟨by rw [sin_pi_div_three]; ring, ?_, by linarith, by linarith, by linarith, by linarith⟩
  rw [sinus_dvojnega, sin_pi_div_three, cos_pi_div_three]; ring
/-- Razlaga 6: izraza 2 sin x cos x in cos²x − sin²x zapišemo krajše kot sin 2x in cos 2x.
trditev: MAT-SS-3/adicijski-izreki#preoblikovanje
besedilo: »Izraz $2\sin x\cos x$ lahko zapišeš krajše kot $\sin 2x$, izraz $\cos^2 x - \sin^2 x$ pa kot $\cos 2x$.« -/
theorem preoblikovanje (x : ℝ) : 2 * sin x * cos x = sin (2 * x) ∧ cos x ^ 2 - sin x ^ 2 = cos (2 * x) :=
  ⟨(sinus_dvojnega x).symm, (kosinus_dvojnega x).1.symm⟩
/-- Razlaga 7 in Povzetek (polovični kot): sin²(α/2) = (1 − cos α)/2 in cos²(α/2) = (1 + cos α)/2; izpeljava iz
cos α = 1 − 2 sin²(α/2) = 2 cos²(α/2) − 1.
trditev: MAT-SS-3/adicijski-izreki#polovicni
besedilo: »$\cos\alpha = 1 - 2\sin^2\frac{\alpha}{2} = 2\cos^2\frac{\alpha}{2} - 1$. Izrazimo kvadrata: $$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$ $$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$« -/
theorem polovicni (α : ℝ) : cos α = 1 - 2 * sin (α / 2) ^ 2 ∧ cos α = 2 * cos (α / 2) ^ 2 - 1 ∧
    sin (α / 2) ^ 2 = (1 - cos α) / 2 ∧ cos (α / 2) ^ 2 = (1 + cos α) / 2 := by
  obtain ⟨h1, h2, h3⟩ := kosinus_dvojnega (α / 2)
  have e : 2 * (α / 2) = α := by ring
  rw [e] at h1
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩
/-- Razlaga 8 in Ustno vprašanje 3: sin(u + v) + sin(u − v) = 2 sin u cos v.
trditev: MAT-SS-3/adicijski-izreki#vsota-sinusov-uv
besedilo: »$\sin(u + v) + \sin(u - v) = 2\sin u\cos v$« -/
theorem vsota_sinusov_uv (u v : ℝ) : sin (u + v) + sin (u - v) = 2 * sin u * cos v := by
  rw [sin_add, sinus_razlike]; ring
/-- Razlaga 8, Povzetek in Ustno vprašanje 3: sin α + sin β = 2 sin((α + β)/2) cos((α − β)/2)
(z u = (α + β)/2, v = (α − β)/2).
trditev: MAT-SS-3/adicijski-izreki#sin-plus-sin
besedilo: »$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$« -/
theorem sin_plus_sin (α β : ℝ) : sin α + sin β = 2 * sin ((α + β) / 2) * cos ((α - β) / 2) := by
  have := vsota_sinusov_uv ((α + β) / 2) ((α - β) / 2)
  rwa [show (α + β) / 2 + (α - β) / 2 = α by ring, show (α + β) / 2 - (α - β) / 2 = β by ring] at this
/-- Razlaga 8: sin α − sin β = 2 cos((α + β)/2) sin((α − β)/2).
trditev: MAT-SS-3/adicijski-izreki#sin-minus-sin
besedilo: »$$\sin\alpha - \sin\beta = 2\cos\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$« -/
theorem sin_minus_sin (α β : ℝ) : sin α - sin β = 2 * cos ((α + β) / 2) * sin ((α - β) / 2) := by
  rw [sin_sub_sin]; ring
/-- Razlaga 8: cos α + cos β = 2 cos((α + β)/2) cos((α − β)/2).
trditev: MAT-SS-3/adicijski-izreki#cos-plus-cos
besedilo: »$$\cos\alpha + \cos\beta = 2\cos\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$« -/
theorem cos_plus_cos (α β : ℝ) : cos α + cos β = 2 * cos ((α + β) / 2) * cos ((α - β) / 2) :=
  cos_add_cos α β
/-- Razlaga 8: cos α − cos β = −2 sin((α + β)/2) sin((α − β)/2).
trditev: MAT-SS-3/adicijski-izreki#cos-minus-cos
besedilo: »$$\cos\alpha - \cos\beta = -2\sin\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$« -/
theorem cos_minus_cos (α β : ℝ) : cos α - cos β = -2 * sin ((α + β) / 2) * sin ((α - β) / 2) :=
  cos_sub_cos α β
/-- Razlaga 4, izpeljava: tan = sin/cos; števec in imenovalec ulomka sin(α ± β)/cos(α ± β), deljena s cos α cos β
(cos α, cos β ≠ 0), sta tan α ± tan β in 1 ∓ tan α tan β.
trditev: MAT-SS-3/adicijski-izreki#tangens-izpeljava
besedilo: »Iz $\tan = \dfrac{\sin}{\cos}$ sledi še izrek za tangens. V ulomku $\dfrac{\sin(\alpha \pm \beta)}{\cos(\alpha \pm \beta)}$ razpišemo števec in imenovalec ter oba delimo s $\cos\alpha\cos\beta$:« -/
theorem tangens_izpeljava (α β : ℝ) (ha : cos α ≠ 0) (hb : cos β ≠ 0) : (∀ x : ℝ, tan x = sin x / cos x) ∧
    (sin α * cos β + cos α * sin β) / (cos α * cos β) = tan α + tan β ∧
    (cos α * cos β - sin α * sin β) / (cos α * cos β) = 1 - tan α * tan β ∧
    (sin α * cos β - cos α * sin β) / (cos α * cos β) = tan α - tan β ∧
    (cos α * cos β + sin α * sin β) / (cos α * cos β) = 1 + tan α * tan β ∧
    tan (α + β) = ((sin α * cos β + cos α * sin β) / (cos α * cos β)) / ((cos α * cos β - sin α * sin β) / (cos α * cos β)) ∧
    tan (α - β) = ((sin α * cos β - cos α * sin β) / (cos α * cos β)) / ((cos α * cos β + sin α * sin β) / (cos α * cos β)) := by
  have hab := mul_ne_zero ha hb
  refine ⟨tan_eq_sin_div_cos, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [tan_eq_sin_div_cos]; field_simp
  · simp only [tan_eq_sin_div_cos]; field_simp
  · simp only [tan_eq_sin_div_cos]; field_simp
  · simp only [tan_eq_sin_div_cos]; field_simp
  · rw [div_div_div_cancel_right₀ hab, tan_eq_sin_div_cos, sin_add, cos_add]
  · rw [div_div_div_cancel_right₀ hab, tan_eq_sin_div_cos, sinus_razlike, kosinus_razlike]
/-- Predpostavki trditve `tangens_izpeljava` se dasta izpolniti (45° in 30°). -/
example := tangens_izpeljava (π / 4) (π / 6) (by rw [cos_pi_div_four]; positivity) (by rw [cos_pi_div_six]; positivity)
/-- Razlaga 5: za β = α iz izrekov za vsoto dobimo sinus in kosinus kota 2α = α + α.
trditev: MAT-SS-3/adicijski-izreki#dvojni-iz-vsote
besedilo: »Če je $\beta = \alpha$, iz vsote dobimo **dvojni kot** $2\alpha$:« -/
theorem dvojni_iz_vsote (α : ℝ) : α + α = 2 * α ∧ sin (2 * α) = sin α * cos α + cos α * sin α ∧
    cos (2 * α) = cos α * cos α - sin α * sin α := by
  rw [two_mul]; exact ⟨rfl, sin_add α α, cos_add α α⟩
/-- Razlaga 5, Povzetek in Ponovitev: sin 2α = 2 sin α cos α za vsak α.
trditev: MAT-SS-3/adicijski-izreki#sinus-dvojnega-obrazec
besedilo: »$\sin 2\alpha = 2\sin\alpha\cos\alpha$« -/
theorem sinus_dvojnega_obrazec : ∀ α : ℝ, sin (2 * α) = 2 * sin α * cos α := sinus_dvojnega
/-- Razlaga 5, Povzetek in Ponovitev: cos 2α = cos²α − sin²α za vsak α.
trditev: MAT-SS-3/adicijski-izreki#kosinus-dvojnega-obrazec
besedilo: »$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$« -/
theorem kosinus_dvojnega_obrazec (α : ℝ) : cos (2 * α) = cos α ^ 2 - sin α ^ 2 := (kosinus_dvojnega α).1
/-- Razlaga 5: iz sin²α + cos²α = 1 dobi izraz cos 2α = cos²α − sin²α še dve obliki, eno samo s sinusom in eno samo s
kosinusom.
trditev: MAT-SS-3/adicijski-izreki#kosinus-dvojnega-obliki
besedilo: »Z zvezo $\sin^2\alpha + \cos^2\alpha = 1$ ima kosinus dvojnega kota še dve obliki.« -/
theorem kosinus_dvojnega_obliki (α : ℝ) : sin α ^ 2 + cos α ^ 2 = 1 ∧
    cos (2 * α) = (1 - sin α ^ 2) - sin α ^ 2 ∧ cos (2 * α) = cos α ^ 2 - (1 - cos α ^ 2) := by
  have h := sin_sq_add_cos_sq α
  rw [(kosinus_dvojnega α).1]; exact ⟨h, by linarith, by linarith⟩
/-- Razlaga 5 in Povzetek: cos 2α = 1 − 2 sin²α = 2 cos²α − 1 za vsak α.
trditev: MAT-SS-3/adicijski-izreki#kosinus-dvojnega-tri
besedilo: »$$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$« -/
theorem kosinus_dvojnega_tri (α : ℝ) : cos (2 * α) = 1 - 2 * sin α ^ 2 ∧ 1 - 2 * sin α ^ 2 = 2 * cos α ^ 2 - 1 :=
  ⟨(kosinus_dvojnega α).1.trans (kosinus_dvojnega α).2.1, (kosinus_dvojnega α).2.2⟩
/-- Razlaga 7: α = 2·(α/2), zato cos α = 1 − 2 sin²(α/2) = 2 cos²(α/2) − 1.
trditev: MAT-SS-3/adicijski-izreki#polovicni-izpeljava
besedilo: »Ker je $\alpha$ dvojni kot kota $\frac{\alpha}{2}$, iz točke 5 sledi $\cos\alpha = 1 - 2\sin^2\frac{\alpha}{2} = 2\cos^2\frac{\alpha}{2} - 1$« -/
theorem polovicni_izpeljava (α : ℝ) : α = 2 * (α / 2) ∧ cos α = 1 - 2 * sin (α / 2) ^ 2 ∧
    1 - 2 * sin (α / 2) ^ 2 = 2 * cos (α / 2) ^ 2 - 1 :=
  ⟨by ring, (polovicni α).1, (polovicni α).1.symm.trans (polovicni α).2.1⟩
/-- Razlaga 7 in Povzetek: sin²(α/2) = (1 − cos α)/2 za vsak α.
trditev: MAT-SS-3/adicijski-izreki#polovicni-sinus
besedilo: »$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$« -/
theorem polovicni_sinus (α : ℝ) : sin (α / 2) ^ 2 = (1 - cos α) / 2 := (polovicni α).2.2.1
/-- Razlaga 7 in Povzetek: cos²(α/2) = (1 + cos α)/2 za vsak α.
trditev: MAT-SS-3/adicijski-izreki#polovicni-kosinus
besedilo: »$$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$« -/
theorem polovicni_kosinus (α : ℝ) : cos (α / 2) ^ 2 = (1 + cos α) / 2 := (polovicni α).2.2.2
/-- Razlaga 8, preizkus: sin 75° + sin 15° = 2 sin 45° cos 30° = √6/2 ≈ 1,225.
trditev: MAT-SS-3/adicijski-izreki#preizkus-75-15
besedilo: »Preizkus: $\sin 75^\circ + \sin 15^\circ = 2\sin 45^\circ\cos 30^\circ = \frac{\sqrt{6}}{2} \approx 1{,}225$.« -/
theorem preizkus_75_15 : sin (5 * π / 12) + sin (π / 12) = 2 * sin (π / 4) * cos (π / 6) ∧
    2 * sin (π / 4) * cos (π / 6) = √6 / 2 ∧ (1.2245 : ℝ) < √6 / 2 ∧ √6 / 2 < 1.2255 := by
  have h6 := koren6
  refine ⟨?_, ?_, by linarith, by linarith⟩
  · rw [sin_plus_sin, show (5 * π / 12 + π / 12) / 2 = π / 4 by ring,
      show (5 * π / 12 - π / 12) / 2 = π / 6 by ring]
  · rw [sin_pi_div_four, cos_pi_div_six, ← koren2_3]; ring

/-! ## Rešeni primeri -/

/-- Pomožna trditev: sin 15° = (√6 − √2)/4 in cos 75° = (√6 − √2)/4 (razlika oz. vsota kotov iz tabele).
pomozno -/
theorem sin15 : sin (π / 12) = (√6 - √2) / 4 ∧ cos (π / 4 + π / 6) = (√6 - √2) / 4 := by
  constructor
  · rw [show π / 12 = π / 4 - π / 6 by ring, sinus_razlike, sin_pi_div_four, cos_pi_div_four,
      sin_pi_div_six, cos_pi_div_six, ← koren2_3]; ring
  · rw [cos_add, sin_pi_div_four, cos_pi_div_four, sin_pi_div_six, cos_pi_div_six, ← koren2_3]; ring
/-- Pomožna trditev: kot π − arcsin(3/5) je v drugem kvadrantu in ima sinus 3/5.
pomozno -/
theorem kot2 : sin (π - arcsin (3 / 5)) = 3 / 5 ∧ π / 2 < π - arcsin (3 / 5) ∧ π - arcsin (3 / 5) < π := by
  have h1 : 0 < arcsin (3 / 5 : ℝ) := arcsin_pos.mpr (by norm_num)
  have h2 : arcsin (3 / 5 : ℝ) < π / 2 := arcsin_lt_pi_div_two.mpr (by norm_num)
  exact ⟨by rw [sin_pi_sub, sin_arcsin (by norm_num) (by norm_num)], by linarith, by linarith⟩
/-- Pomožna trditev: kot arcsin 0,6 ima sinus 0,6 in kosinus 0,8.
pomozno -/
theorem kot3 : sin (arcsin (0.6 : ℝ)) = 0.6 ∧ cos (arcsin (0.6 : ℝ)) = 0.8 := by
  rw [cos_arcsin, sin_arcsin (by norm_num) (by norm_num),
    show (1 - 0.6 ^ 2 : ℝ) = 0.8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  norm_num
/-- Pomožna trditev: kot π + arccos(7/25) je v tretjem kvadrantu in ima kosinus −7/25.
pomozno -/
theorem kot5 : cos (π + arccos (7 / 25)) = -(7 / 25) ∧ π < π + arccos (7 / 25) ∧ π + arccos (7 / 25) < 3 * π / 2 := by
  have h1 : 0 < arccos (7 / 25 : ℝ) := arccos_pos.mpr (by norm_num)
  have h2 : arccos (7 / 25 : ℝ) < π / 2 := arccos_lt_pi_div_two.mpr (by norm_num)
  refine ⟨?_, by linarith, by linarith⟩
  rw [cos_add, cos_pi, sin_pi, cos_arccos (by norm_num) (by norm_num)]; ring
/-- Primer 1: cos 15° = cos(45° − 30°) = √2/2·√3/2 + √2/2·1/2 = √6/4 + √2/4 = (√6 + √2)/4 ≈ 0,966, kar je
enako sin 75° (cos x = sin(90° − x)).
trditev: MAT-SS-3/adicijski-izreki#primer1
besedilo: »Odgovor: $\cos 15^\circ = \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$. Je enak $\sin 75^\circ$ iz uganke, saj se kota dopolnjujeta do $90^\circ$ in velja $\cos x = \sin(90^\circ - x)$.« -/
theorem primer1 : cos (π / 12) = (√6 + √2) / 4 ∧ (0.9655 : ℝ) < (√6 + √2) / 4 ∧ (√6 + √2) / 4 < 0.9665 ∧
    cos (π / 12) = sin (π / 2 - π / 12) ∧ π / 2 - π / 12 = 5 * π / 12 := by
  have h2 := koren2; have h6 := koren6
  refine ⟨?_, by linarith, by linarith, (sin_pi_div_two_sub _).symm, by ring⟩
  calc cos (π / 12) = cos (π / 4 - π / 6) := by congr 1; ring
    _ = cos (π / 4) * cos (π / 6) + sin (π / 4) * sin (π / 6) := kosinus_razlike _ _
    _ = √2 / 2 * (√3 / 2) + √2 / 2 * (1 / 2) := by
        rw [cos_pi_div_four, cos_pi_div_six, sin_pi_div_four, sin_pi_div_six]
    _ = √6 / 4 + √2 / 4 := by rw [← koren2_3]; ring
    _ = (√6 + √2) / 4 := by ring
/-- Primer 1, obrazec: cos(α − β) = cos α cos β + sin α sin β za vsaka α, β.
trditev: MAT-SS-3/adicijski-izreki#primer1-obrazec
besedilo: »$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$« -/
theorem primer1_obrazec : ∀ α β : ℝ, cos (α - β) = cos α * cos β + sin α * sin β := kosinus_razlike
/-- Primer 1, korak 1: 15° = 45° − 30°, v radianih π/12 = π/4 − π/6.
trditev: MAT-SS-3/adicijski-izreki#primer1-razstavitev
besedilo: »$15^\circ = 45^\circ - 30^\circ$.« -/
theorem primer1_razstavitev : (15 : ℝ) = 45 - 30 ∧ 15 * π / 180 = π / 12 ∧ π / 12 = π / 4 - π / 6 :=
  ⟨by norm_num, by ring, by ring⟩
/-- Primer 1, korak 2: cos 15° = √2/2·√3/2 + √2/2·1/2.
trditev: MAT-SS-3/adicijski-izreki#primer1-vstavimo
besedilo: »$\cos 15^\circ = \dfrac{\sqrt{2}}{2} \cdot \dfrac{\sqrt{3}}{2} + \dfrac{\sqrt{2}}{2} \cdot \dfrac{1}{2}$« -/
theorem primer1_vstavimo : cos (π / 12) = √2 / 2 * (√3 / 2) + √2 / 2 * (1 / 2) := by
  rw [primer1_razstavitev.2.2, kosinus_razlike, cos_pi_div_four, cos_pi_div_six, sin_pi_div_four, sin_pi_div_six]
/-- Primer 1, korak 3: cos 15° = √6/4 + √2/4 = (√6 + √2)/4.
trditev: MAT-SS-3/adicijski-izreki#primer1-zmnozimo
besedilo: »$\cos 15^\circ = \dfrac{\sqrt{6}}{4} + \dfrac{\sqrt{2}}{4} = \dfrac{\sqrt{6} + \sqrt{2}}{4}$.« -/
theorem primer1_zmnozimo : cos (π / 12) = √6 / 4 + √2 / 4 ∧ √6 / 4 + √2 / 4 = (√6 + √2) / 4 :=
  ⟨by rw [primer1_vstavimo, ← koren2_3]; ring, by ring⟩
/-- Primer 2: iz sin α = 3/5 in 90° < α < 180° sledi cos²α = 1 − 9/25 = 16/25, |cos α| = 4/5, cos α = −4/5,
sin 2α = 2·3/5·(−4/5) = −24/25, cos 2α = 1 − 2·9/25 = 7/25, preverba 576/625 + 49/625 = 1 in
270° < 2α < 360° (četrti kvadrant).
trditev: MAT-SS-3/adicijski-izreki#primer2
besedilo: »Odgovor: $\sin 2\alpha = -0{,}96$ in $\cos 2\alpha = 0{,}28$. Kot $2\alpha$ leži v četrtem kvadrantu.« -/
theorem primer2 (α : ℝ) (hs : sin α = 3 / 5) (h1 : π / 2 < α) (h2 : α < π) :
    cos α ^ 2 = 1 - 9 / 25 ∧ (1 : ℝ) - 9 / 25 = 16 / 25 ∧ |cos α| = 4 / 5 ∧ cos α = -4 / 5 ∧
    sin (2 * α) = -24 / 25 ∧ cos (2 * α) = 7 / 25 ∧
    sin (2 * α) ^ 2 + cos (2 * α) ^ 2 = 576 / 625 + 49 / 625 ∧ (576 : ℝ) / 625 + 49 / 625 = 1 ∧
    3 * π / 2 < 2 * α ∧ 2 * α < 2 * π := by
  have hp := pi_pos
  have hk : cos α ^ 2 = 1 - 9 / 25 := by have := sin_sq_add_cos_sq α; rw [hs] at this; linarith
  have hn : cos α < 0 := cos_neg_of_pi_div_two_lt_of_lt h1 (by linarith)
  have hc : cos α = -4 / 5 := by nlinarith
  have hs2 : sin (2 * α) = -24 / 25 := by
    calc sin (2 * α) = 2 * sin α * cos α := sinus_dvojnega α
      _ = 2 * (3 / 5) * (-4 / 5) := by rw [hs, hc]
      _ = -24 / 25 := by norm_num
  have hc2 : cos (2 * α) = 7 / 25 := by
    calc cos (2 * α) = 1 - 2 * sin α ^ 2 := by rw [(kosinus_dvojnega α).1, (kosinus_dvojnega α).2.1]
      _ = 1 - 2 * (9 / 25) := by rw [hs]; norm_num
      _ = 7 / 25 := by norm_num
  refine ⟨hk, by norm_num, by rw [hc]; norm_num, hc, hs2, hc2, by rw [hs2, hc2]; norm_num, by norm_num,
    ?_, by linarith⟩
  by_contra h
  push Not at h
  have := cos_nonpos_of_pi_div_two_le_of_le (x := 2 * α) (by linarith) (by linarith)
  linarith
/-- Predpostavke trditve `primer2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer2 _ kot2.1 kot2.2.1 kot2.2.2
/-- Primer 2, obrazci: sin 2α = 2 sin α cos α, cos 2α = 1 − 2 sin²α, cos α = ±√(1 − sin²α).
trditev: MAT-SS-3/adicijski-izreki#primer2-obrazci
besedilo: »$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 1 - 2\sin^2\alpha$, $\quad \cos\alpha = \pm\sqrt{1 - \sin^2\alpha}$« -/
theorem primer2_obrazci (α : ℝ) : sin (2 * α) = 2 * sin α * cos α ∧ cos (2 * α) = 1 - 2 * sin α ^ 2 ∧
    (cos α = √(1 - sin α ^ 2) ∨ cos α = -√(1 - sin α ^ 2)) := by
  refine ⟨sinus_dvojnega α, (kosinus_dvojnega_tri α).1, ?_⟩
  rw [show 1 - sin α ^ 2 = cos α ^ 2 by linarith [sin_sq_add_cos_sq α], Real.sqrt_sq_eq_abs]
  rcases abs_choice (cos α) with h | h
  · left; exact h.symm
  · right; rw [h, neg_neg]
/-- Primer 2, korak 1: iz sin α = 3/5 sledi cos²α = 1 − 9/25 = 16/25 in |cos α| = 4/5.
trditev: MAT-SS-3/adicijski-izreki#primer2-kosinus
besedilo: »$\cos^2\alpha = 1 - \dfrac{9}{25} = \dfrac{16}{25}$, torej $|\cos\alpha| = \dfrac{4}{5}$.« -/
theorem primer2_kosinus (α : ℝ) (hs : sin α = 3 / 5) :
    cos α ^ 2 = 1 - 9 / 25 ∧ (1 : ℝ) - 9 / 25 = 16 / 25 ∧ |cos α| = 4 / 5 := by
  have h : cos α ^ 2 = 1 - 9 / 25 := by have := sin_sq_add_cos_sq α; rw [hs] at this; linarith
  refine ⟨h, by norm_num, ?_⟩
  rw [← Real.sqrt_sq_eq_abs, h, show (1 - 9 / 25 : ℝ) = (4 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Predpostavka trditve `primer2_kosinus` se da izpolniti. -/
example := primer2_kosinus _ kot2.1
/-- Primer 2, korak 2: v drugem kvadrantu je kosinus negativen, zato cos α = −4/5.
trditev: MAT-SS-3/adicijski-izreki#primer2-predznak
besedilo: »V drugem kvadrantu je kosinus negativen, zato $\cos\alpha = -\dfrac{4}{5}$.« -/
theorem primer2_predznak (α : ℝ) (hs : sin α = 3 / 5) (h1 : π / 2 < α) (h2 : α < π) : cos α < 0 ∧ cos α = -(4 / 5) := by
  have h := (primer2 α hs h1 h2).2.2.2.1
  rw [h]; norm_num
/-- Predpostavke trditve `primer2_predznak` se dajo izpolniti. -/
example := primer2_predznak _ kot2.1 kot2.2.1 kot2.2.2
/-- Primer 2, korak 3: sin 2α = 2·3/5·(−4/5) = −24/25 = −0,96.
trditev: MAT-SS-3/adicijski-izreki#primer2-sinus
besedilo: »$\sin 2\alpha = 2 \cdot \dfrac{3}{5} \cdot \left(-\dfrac{4}{5}\right) = -\dfrac{24}{25} = -0{,}96$.« -/
theorem primer2_sinus (α : ℝ) (hs : sin α = 3 / 5) (h1 : π / 2 < α) (h2 : α < π) :
    sin (2 * α) = 2 * (3 / 5) * (-(4 / 5)) ∧ (2 : ℝ) * (3 / 5) * (-(4 / 5)) = -(24 / 25) ∧ -(24 / 25 : ℝ) = -0.96 :=
  ⟨by rw [sinus_dvojnega, hs, (primer2_predznak α hs h1 h2).2], by norm_num, by norm_num⟩
/-- Predpostavke trditve `primer2_sinus` se dajo izpolniti. -/
example := primer2_sinus _ kot2.1 kot2.2.1 kot2.2.2
/-- Primer 2, korak 4: cos 2α = 1 − 2·9/25 = 7/25 = 0,28 (dovolj je sin α = 3/5).
trditev: MAT-SS-3/adicijski-izreki#primer2-dvojni-kosinus
besedilo: »Za $\cos 2\alpha$ vzamemo obliko s sinusom, ker je sinus dan: $\cos 2\alpha = 1 - 2 \cdot \dfrac{9}{25} = \dfrac{7}{25} = 0{,}28$.« -/
theorem primer2_dvojni_kosinus (α : ℝ) (hs : sin α = 3 / 5) :
    cos (2 * α) = 1 - 2 * (9 / 25) ∧ (1 : ℝ) - 2 * (9 / 25) = 7 / 25 ∧ (7 / 25 : ℝ) = 0.28 :=
  ⟨by rw [(kosinus_dvojnega_tri α).1, hs]; norm_num, by norm_num, by norm_num⟩
/-- Predpostavka trditve `primer2_dvojni_kosinus` se da izpolniti. -/
example := primer2_dvojni_kosinus _ kot2.1
/-- Primer 2, korak 5: sin²2α + cos²2α = 576/625 + 49/625 = 1.
trditev: MAT-SS-3/adicijski-izreki#primer2-preverba
besedilo: »$\sin^2 2\alpha + \cos^2 2\alpha = \dfrac{576}{625} + \dfrac{49}{625} = 1$« -/
theorem primer2_preverba (α : ℝ) (hs : sin α = 3 / 5) (h1 : π / 2 < α) (h2 : α < π) :
    sin (2 * α) ^ 2 = 576 / 625 ∧ cos (2 * α) ^ 2 = 49 / 625 ∧ (576 : ℝ) / 625 + 49 / 625 = 1 := by
  obtain ⟨-, -, -, -, s, c, -⟩ := primer2 α hs h1 h2
  rw [s, c]; norm_num
/-- Predpostavke trditve `primer2_preverba` se dajo izpolniti. -/
example := primer2_preverba _ kot2.1 kot2.2.1 kot2.2.2
/-- Pogoste napake (predznak pri korenjenju) k Primeru 2: s cos α = +4/5 bi dobili 2·3/5·4/5 = 24/25 = 0,96,
kar ni pravi sin 2α = −0,96.
trditev: MAT-SS-3/adicijski-izreki#primer2-napaka
besedilo: »Predznak pozabljen pri korenjenju.** Iz $\sin\alpha$ dobiš $|\cos\alpha|$, predznak pa določi kvadrant. V Primeru 2 bi s $\cos\alpha = +\frac{4}{5}$ dobil $\sin 2\alpha = +0{,}96$, kar je napačno.« -/
theorem primer2_napaka : (2 : ℝ) * (3 / 5) * (4 / 5) = 0.96 ∧ (0.96 : ℝ) ≠ -24 / 25 := by norm_num
/-- Primer 3: skodelica 12 cm od središča v (9,6; 7,2) se zavrti za 30°: cos α = 9,6/12 = 0,8,
sin α = 7,2/12 = 0,6; cos(α + 30°) = 0,8·√3/2 − 0,6·1/2 (0,8·√3/2 ≈ 0,6928), sin(α + 30°) = 0,6·√3/2 + 0,8·1/2
(0,6·√3/2 ≈ 0,5196; cos(α + 30°) ≈ 0,3928, sin(α + 30°) ≈ 0,9196); x = 12 cos(α + 30°) ≈ 4,71 cm, y = 12 sin(α + 30°) ≈ 11,04 cm; razdalja točne lege od
središča je natanko 12 cm, √(4,71² + 11,04²) ≈ 12,0.
trditev: MAT-SS-3/adicijski-izreki#primer3
besedilo: »Odgovor: skodelica je po zasuku v točki približno $(4{,}71\,\text{cm};\ 11{,}04\,\text{cm})$.« -/
theorem primer3 (α : ℝ) (hc : 12 * cos α = 9.6) (hs : 12 * sin α = 7.2) :
    cos α = 9.6 / 12 ∧ (9.6 : ℝ) / 12 = 0.8 ∧ sin α = 7.2 / 12 ∧ (7.2 : ℝ) / 12 = 0.6 ∧
    12 * cos (α + π / 6) = 12 * (cos α * cos (π / 6) - sin α * sin (π / 6)) ∧
    12 * sin (α + π / 6) = 12 * (sin α * cos (π / 6) + cos α * sin (π / 6)) ∧
    cos (α + π / 6) = 0.8 * (√3 / 2) - 0.6 * (1 / 2) ∧ sin (α + π / 6) = 0.6 * (√3 / 2) + 0.8 * (1 / 2) ∧
    (0.39275 : ℝ) < cos (α + π / 6) ∧ cos (α + π / 6) < 0.39285 ∧
    (0.91955 : ℝ) < sin (α + π / 6) ∧ sin (α + π / 6) < 0.91965 ∧
    (0.69275 : ℝ) < 0.8 * (√3 / 2) ∧ 0.8 * (√3 / 2) < (0.69285 : ℝ) ∧
    (0.51955 : ℝ) < 0.6 * (√3 / 2) ∧ 0.6 * (√3 / 2) < (0.51965 : ℝ) ∧
    (4.705 : ℝ) < 12 * cos (α + π / 6) ∧ 12 * cos (α + π / 6) < 4.715 ∧
    (11.035 : ℝ) < 12 * sin (α + π / 6) ∧ 12 * sin (α + π / 6) < 11.045 ∧
    (12 * cos (α + π / 6)) ^ 2 + (12 * sin (α + π / 6)) ^ 2 = 12 ^ 2 ∧
    (11.95 : ℝ) < √(4.71 ^ 2 + 11.04 ^ 2) ∧ √(4.71 ^ 2 + 11.04 ^ 2) < (12.05 : ℝ) := by
  have h3 := koren3
  have hc' : cos α = 0.8 := by linarith
  have hs' : sin α = 0.6 := by linarith
  have ex : cos (α + π / 6) = 0.8 * (√3 / 2) - 0.6 * (1 / 2) := by
    rw [cos_add, hc', hs', cos_pi_div_six, sin_pi_div_six]
  have ey : sin (α + π / 6) = 0.6 * (√3 / 2) + 0.8 * (1 / 2) := by
    rw [sin_add, hc', hs', cos_pi_div_six, sin_pi_div_six]
  refine ⟨by linarith, by norm_num, by linarith, by norm_num, by rw [cos_add], by rw [sin_add], ex, ey,
    by rw [ex]; linarith, by rw [ex]; linarith, by rw [ey]; linarith, by rw [ey]; linarith,
    by linarith, by linarith, by linarith, by linarith, by rw [ex]; linarith, by rw [ex]; linarith,
    by rw [ey]; linarith, by rw [ey]; linarith, ?_, ?_, ?_⟩
  · have := sin_sq_add_cos_sq (α + π / 6); nlinarith
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
/-- Predpostavke trditve `primer3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer3 (arcsin 0.6) (by rw [kot3.2]; norm_num) (by rw [kot3.1]; norm_num)
/-- Primer 3, obrazec za x: po zasuku za β je prva koordinata r cos(α + β) = r(cos α cos β − sin α sin β).
trditev: MAT-SS-3/adicijski-izreki#primer3-obrazec-x
besedilo: »$x = r(\cos\alpha\cos\beta - \sin\alpha\sin\beta)$« -/
theorem primer3_obrazec_x (r α β : ℝ) : r * cos (α + β) = r * (cos α * cos β - sin α * sin β) := by rw [cos_add]
/-- Primer 3, obrazec za y: po zasuku za β je druga koordinata r sin(α + β) = r(sin α cos β + cos α sin β).
trditev: MAT-SS-3/adicijski-izreki#primer3-obrazec-y
besedilo: »$y = r(\sin\alpha\cos\beta + \cos\alpha\sin\beta)$« -/
theorem primer3_obrazec_y (r α β : ℝ) : r * sin (α + β) = r * (sin α * cos β + cos α * sin β) := by rw [sin_add]
/-- Primer 3, korak 1: točka (12 cos α, 12 sin α) je (9,6; 7,2) natanko tedaj, ko je cos α = 9,6/12 = 0,8 in
sin α = 7,2/12 = 0,6.
trditev: MAT-SS-3/adicijski-izreki#primer3-deljenje
besedilo: »Koordinati delimo s polmerom: $\cos\alpha = \dfrac{9{,}6}{12} = 0{,}8$, $\sin\alpha = \dfrac{7{,}2}{12} = 0{,}6$.« -/
theorem primer3_deljenje (α : ℝ) : (12 * cos α = 9.6 ↔ cos α = 9.6 / 12) ∧ (9.6 / 12 : ℝ) = 0.8 ∧
    (12 * sin α = 7.2 ↔ sin α = 7.2 / 12) ∧ (7.2 / 12 : ℝ) = 0.6 := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, by norm_num, ⟨fun h => ?_, fun h => ?_⟩, by norm_num⟩ <;> linarith
/-- Primer 3, korak 2: cos(α + 30°) = 0,8·√3/2 − 0,6·1/2 ≈ 0,6928 − 0,3 = 0,3928.
trditev: MAT-SS-3/adicijski-izreki#primer3-kosinus
besedilo: »Kosinus vsote: $\cos(\alpha + 30^\circ) = 0{,}8 \cdot \dfrac{\sqrt{3}}{2} - 0{,}6 \cdot \dfrac{1}{2} \approx 0{,}6928 - 0{,}3 = 0{,}3928$.« -/
theorem primer3_kosinus (α : ℝ) (hs : sin α = 0.6) (hc : cos α = 0.8) :
    cos (α + π / 6) = 0.8 * (√3 / 2) - 0.6 * (1 / 2) ∧ |0.8 * (√3 / 2) - 0.6928| < 0.00005 ∧
    (0.6 : ℝ) * (1 / 2) = 0.3 ∧ (0.6928 : ℝ) - 0.3 = 0.3928 ∧ |cos (α + π / 6) - 0.3928| < 0.00005 := by
  have h3 := koren3
  have e : cos (α + π / 6) = 0.8 * (√3 / 2) - 0.6 * (1 / 2) := by
    rw [cos_add, hc, hs, cos_pi_div_six, sin_pi_div_six]
  exact ⟨e, by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num,
    by rw [e, abs_lt]; constructor <;> linarith⟩
/-- Predpostavki trditve `primer3_kosinus` se dasta izpolniti. -/
example := primer3_kosinus _ kot3.1 kot3.2
/-- Primer 3, korak 3: sin(α + 30°) = 0,6·√3/2 + 0,8·1/2 ≈ 0,5196 + 0,4 = 0,9196.
trditev: MAT-SS-3/adicijski-izreki#primer3-sinus
besedilo: »Sinus vsote: $\sin(\alpha + 30^\circ) = 0{,}6 \cdot \dfrac{\sqrt{3}}{2} + 0{,}8 \cdot \dfrac{1}{2} \approx 0{,}5196 + 0{,}4 = 0{,}9196$.« -/
theorem primer3_sinus (α : ℝ) (hs : sin α = 0.6) (hc : cos α = 0.8) :
    sin (α + π / 6) = 0.6 * (√3 / 2) + 0.8 * (1 / 2) ∧ |0.6 * (√3 / 2) - 0.5196| < 0.00005 ∧
    (0.8 : ℝ) * (1 / 2) = 0.4 ∧ (0.5196 : ℝ) + 0.4 = 0.9196 ∧ |sin (α + π / 6) - 0.9196| < 0.00005 := by
  have h3 := koren3
  have e : sin (α + π / 6) = 0.6 * (√3 / 2) + 0.8 * (1 / 2) := by
    rw [sin_add, hc, hs, cos_pi_div_six, sin_pi_div_six]
  exact ⟨e, by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num,
    by rw [e, abs_lt]; constructor <;> linarith⟩
/-- Predpostavki trditve `primer3_sinus` se dasta izpolniti. -/
example := primer3_sinus _ kot3.1 kot3.2
/-- Primer 4, obrazca: sin 2α = 2 sin α cos α in cos 2α = 2 cos²α − 1.
trditev: MAT-SS-3/adicijski-izreki#primer4-obrazca
besedilo: »$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 2\cos^2\alpha - 1$« -/
theorem primer4_obrazca (α : ℝ) : sin (2 * α) = 2 * sin α * cos α ∧ cos (2 * α) = 2 * cos α ^ 2 - 1 :=
  ⟨sinus_dvojnega α, (kosinus_dvojnega_tri α).1.trans (kosinus_dvojnega_tri α).2⟩
/-- Primer 4, korak 1: 1 + cos 2α = 1 + 2 cos²α − 1 = 2 cos²α.
trditev: MAT-SS-3/adicijski-izreki#primer4-imenovalec
besedilo: »V imenovalcu izberemo obliko $2\cos^2\alpha - 1$, da se enici izničita: $1 + \cos 2\alpha = 1 + 2\cos^2\alpha - 1 = 2\cos^2\alpha$.« -/
theorem primer4_imenovalec (α : ℝ) : 1 + cos (2 * α) = 1 + 2 * cos α ^ 2 - 1 ∧
    1 + 2 * cos α ^ 2 - 1 = 2 * cos α ^ 2 := ⟨by rw [(primer4_obrazca α).2]; ring, by ring⟩
/-- Primer 4: za 1 + cos 2α ≠ 0 je sin 2α/(1 + cos 2α) = 2 sin α cos α/(2 cos²α) = sin α/cos α = tan α
(v imenovalcu 1 + cos 2α = 1 + 2cos²α − 1 = 2cos²α).
trditev: MAT-SS-3/adicijski-izreki#primer4
besedilo: »Krajšamo $2\cos\alpha$ in ostane $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$.« -/
theorem primer4 (α : ℝ) (h : 1 + cos (2 * α) ≠ 0) : sin (2 * α) / (1 + cos (2 * α)) = tan α := by
  have hi : 1 + cos (2 * α) = 2 * cos α ^ 2 := by
    calc 1 + cos (2 * α) = 1 + (2 * cos α ^ 2 - 1) := by
          rw [(kosinus_dvojnega α).1, (kosinus_dvojnega α).2.1, (kosinus_dvojnega α).2.2]
      _ = 2 * cos α ^ 2 := by ring
  have hc : cos α ≠ 0 := by intro h0; apply h; rw [hi, h0]; ring
  calc sin (2 * α) / (1 + cos (2 * α)) = 2 * sin α * cos α / (2 * cos α ^ 2) := by
        rw [hi, sinus_dvojnega]
    _ = sin α / cos α := by field_simp
    _ = tan α := (tan_eq_sin_div_cos α).symm
/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : 1 + cos (2 * (0:ℝ)) ≠ 0 := (by norm_num); primer4 (h := w)
/-- Primer 4, preizkus z α = 30°: sin 60°/(1 + cos 60°) = (√3/2)/(3/2) = √3/3 = tan 30° ≈ 0,577; tudi
0,866/1,5 ≈ 0,577.
trditev: MAT-SS-3/adicijski-izreki#primer4-preizkus
besedilo: »Preizkus z $\alpha = 30^\circ$: $\dfrac{\sin 60^\circ}{1 + \cos 60^\circ} \approx \dfrac{0{,}866}{1{,}5} \approx 0{,}577 \approx \tan 30^\circ$.« -/
theorem primer4_preizkus : sin (π / 3) / (1 + cos (π / 3)) = √3 / 3 ∧ tan (π / 6) = √3 / 3 ∧
    (0.5765 : ℝ) < √3 / 3 ∧ √3 / 3 < 0.5775 ∧ (0.5765 : ℝ) < 0.866 / 1.5 ∧ (0.866 : ℝ) / 1.5 < 0.5775 := by
  have h3 := koren3
  have hp : 0 < √3 := by positivity
  refine ⟨by rw [sin_pi_div_three, cos_pi_div_three]; ring, ?_, by linarith, by linarith, by norm_num,
    by norm_num⟩
  rw [tan_pi_div_six]; field_simp; rw [kv3]
/-- Primer 5: iz cos α = −7/25 in 180° < α < 270° sledi 90° < α/2 < 135°, sin²(α/2) = (1 + 7/25)/2 = 16/25,
sin(α/2) = 4/5, cos²(α/2) = (1 − 7/25)/2 = 9/25, cos(α/2) = −3/5; preverba 9/25 − 16/25 = −7/25.
trditev: MAT-SS-3/adicijski-izreki#primer5
besedilo: »Odgovor: $\sin\dfrac{\alpha}{2} = 0{,}8$ in $\cos\dfrac{\alpha}{2} = -0{,}6$.« -/
theorem primer5 (α : ℝ) (hc : cos α = -7 / 25) (h1 : π < α) (h2 : α < 3 * π / 2) :
    π / 2 < α / 2 ∧ α / 2 < 3 * π / 4 ∧
    sin (α / 2) ^ 2 = (1 + 7 / 25) / 2 ∧ ((1 : ℝ) + 7 / 25) / 2 = 16 / 25 ∧ sin (α / 2) = 4 / 5 ∧
    cos (α / 2) ^ 2 = (1 - 7 / 25) / 2 ∧ ((1 : ℝ) - 7 / 25) / 2 = 9 / 25 ∧ cos (α / 2) = -3 / 5 ∧
    cos (α / 2) ^ 2 - sin (α / 2) ^ 2 = 9 / 25 - 16 / 25 ∧ (9 : ℝ) / 25 - 16 / 25 = -7 / 25 := by
  have hp := pi_pos
  obtain ⟨-, -, hs, hk⟩ := polovicni α
  rw [hc] at hs hk
  have hs' : sin (α / 2) ^ 2 = (1 + 7 / 25) / 2 := by rw [hs]; ring
  have hsp : 0 < sin (α / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hcn : cos (α / 2) < 0 := cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith)
  have e1 : sin (α / 2) = 4 / 5 := by nlinarith
  have e2 : cos (α / 2) = -3 / 5 := by nlinarith
  refine ⟨by linarith, by linarith, hs', by norm_num, e1, by rw [hk]; ring, by norm_num, e2,
    by rw [e1, e2]; norm_num, by norm_num⟩
/-- Predpostavke trditve `primer5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer5 (π + arccos (7 / 25)) (by rw [kot5.1]; norm_num) kot5.2.1 kot5.2.2
/-- Primer 5, obrazca: sin²(α/2) = (1 − cos α)/2, cos²(α/2) = (1 + cos α)/2.
trditev: MAT-SS-3/adicijski-izreki#primer5-obrazca
besedilo: »$\sin^2\dfrac{\alpha}{2} = \dfrac{1 - \cos\alpha}{2}$, $\quad \cos^2\dfrac{\alpha}{2} = \dfrac{1 + \cos\alpha}{2}$« -/
theorem primer5_obrazca (α : ℝ) : sin (α / 2) ^ 2 = (1 - cos α) / 2 ∧ cos (α / 2) ^ 2 = (1 + cos α) / 2 :=
  (polovicni α).2.2
/-- Primer 5, korak 1: 180° < α < 270° ⇔ 90° < α/2 < 135°; v drugem kvadrantu je sinus pozitiven, kosinus negativen.
trditev: MAT-SS-3/adicijski-izreki#primer5-kvadrant
besedilo: »Iz $180^\circ < \alpha < 270^\circ$ sledi $90^\circ < \dfrac{\alpha}{2} < 135^\circ$. V drugem kvadrantu je sinus pozitiven, kosinus negativen.« -/
theorem primer5_kvadrant : (∀ α : ℝ, (π < α ∧ α < 3 * π / 2) ↔ (π / 2 < α / 2 ∧ α / 2 < 3 * π / 4)) ∧
    ∀ x : ℝ, π / 2 < x → x < π → 0 < sin x ∧ cos x < 0 := by
  refine ⟨fun α => ⟨fun h => ⟨by linarith [h.1], by linarith [h.2]⟩, fun h => ⟨by linarith [h.1], by linarith [h.2]⟩⟩,
    fun x h1 h2 => ⟨sin_pos_of_pos_of_lt_pi (by linarith [pi_pos]) h2, cos_neg_of_pi_div_two_lt_of_lt h1 (by linarith [pi_pos])⟩⟩
/-- Predpostavke trditve `primer5_kvadrant` se dajo izpolniti (120°). -/
example := primer5_kvadrant.2 (2 * π / 3) (by linarith [pi_pos]) (by linarith [pi_pos])
/-- Primer 5, korak 2: sin²(α/2) = (1 + 7/25)/2 = 16/25, zato sin(α/2) = 4/5.
trditev: MAT-SS-3/adicijski-izreki#primer5-sinus
besedilo: »$\sin^2\dfrac{\alpha}{2} = \dfrac{1 + \frac{7}{25}}{2} = \dfrac{16}{25}$, zato $\sin\dfrac{\alpha}{2} = \dfrac{4}{5}$.« -/
theorem primer5_sinus (α : ℝ) (hc : cos α = -(7 / 25)) (h1 : π < α) (h2 : α < 3 * π / 2) :
    sin (α / 2) ^ 2 = (1 + 7 / 25) / 2 ∧ ((1 : ℝ) + 7 / 25) / 2 = 16 / 25 ∧ sin (α / 2) = 4 / 5 := by
  obtain ⟨-, -, a, b, c, -⟩ := primer5 α (by rw [hc]; norm_num) h1 h2
  exact ⟨a, b, c⟩
/-- Predpostavke trditve `primer5_sinus` se dajo izpolniti. -/
example := primer5_sinus _ kot5.1 kot5.2.1 kot5.2.2
/-- Primer 5, korak 3: cos²(α/2) = (1 − 7/25)/2 = 9/25, zato cos(α/2) = −3/5.
trditev: MAT-SS-3/adicijski-izreki#primer5-kosinus
besedilo: »$\cos^2\dfrac{\alpha}{2} = \dfrac{1 - \frac{7}{25}}{2} = \dfrac{9}{25}$, zato $\cos\dfrac{\alpha}{2} = -\dfrac{3}{5}$.« -/
theorem primer5_kosinus (α : ℝ) (hc : cos α = -(7 / 25)) (h1 : π < α) (h2 : α < 3 * π / 2) :
    cos (α / 2) ^ 2 = (1 - 7 / 25) / 2 ∧ ((1 : ℝ) - 7 / 25) / 2 = 9 / 25 ∧ cos (α / 2) = -(3 / 5) := by
  obtain ⟨-, -, -, -, -, a, b, c, -⟩ := primer5 α (by rw [hc]; norm_num) h1 h2
  exact ⟨a, b, by rw [c]; norm_num⟩
/-- Predpostavke trditve `primer5_kosinus` se dajo izpolniti. -/
example := primer5_kosinus _ kot5.1 kot5.2.1 kot5.2.2
/-- Primer 5, korak 4: cos²(α/2) − sin²(α/2) = 9/25 − 16/25 = −7/25, kar je res cos α.
trditev: MAT-SS-3/adicijski-izreki#primer5-preverba
besedilo: »$\cos^2\dfrac{\alpha}{2} - \sin^2\dfrac{\alpha}{2} = \dfrac{9}{25} - \dfrac{16}{25} = -\dfrac{7}{25}$.« -/
theorem primer5_preverba (α : ℝ) (hc : cos α = -(7 / 25)) :
    cos (α / 2) ^ 2 - sin (α / 2) ^ 2 = 9 / 25 - 16 / 25 ∧ (9 : ℝ) / 25 - 16 / 25 = -(7 / 25) ∧
    cos (α / 2) ^ 2 - sin (α / 2) ^ 2 = cos α := by
  rw [(primer5_obrazca α).1, (primer5_obrazca α).2, hc]; norm_num
/-- Predpostavka trditve `primer5_preverba` se da izpolniti. -/
example := primer5_preverba _ kot5.1
/-- Blok RACUN (k Primeru 5): sin(π − arctan(4/3)) = 0,8, cos(π − arctan(4/3)) = −0,6 in
cos(2(π − arctan(4/3))) = −0,28.
trditev: MAT-SS-3/adicijski-izreki#racun-primer5
besedilo: »$\sin\dfrac{\alpha}{2} = 0{,}8$ in $\cos\dfrac{\alpha}{2} = -0{,}6$.« -/
theorem racun_primer5 : sin (π - arctan (4 / 3)) = 0.8 ∧ cos (π - arctan (4 / 3)) = -0.6 ∧
    cos (2 * (π - arctan (4 / 3))) = -0.28 := by
  have hq : √(1 + (4 / 3 : ℝ) ^ 2) = 5 / 3 := by
    rw [show (1 + (4 / 3 : ℝ) ^ 2) = (5 / 3) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hs : sin (π - arctan (4 / 3)) = 0.8 := by rw [sin_pi_sub, sin_arctan, hq]; norm_num
  have hc : cos (π - arctan (4 / 3)) = -0.6 := by rw [cos_pi_sub, cos_arctan, hq]; norm_num
  refine ⟨hs, hc, ?_⟩
  rw [(kosinus_dvojnega _).1, hs, hc]; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: sin(α + β) = sin α + sin β ne velja za vse kote (že 45° + 30° jo ovrže),
sin 2α = 2 sin α ne velja za vse kote (α = 90°: sin 180° = 0 ≠ 2), cos²α + sin²α je vedno 1, zato ne more biti
cos 2α (pri α = 90° je cos 180° = −1).
trditev: MAT-SS-3/adicijski-izreki#pogoste-napake
besedilo: »**$\sin 2\alpha = 2\sin\alpha$.** Dvojka pred kotom ni dvojka pred funkcijo.« -/
theorem pogoste_napake :
    sin (π / 4 + π / 6) ≠ sin (π / 4) + sin (π / 6) ∧ sin (2 * (π / 2)) ≠ 2 * sin (π / 2) ∧
    (∀ α : ℝ, cos α ^ 2 + sin α ^ 2 = 1) ∧ cos (2 * (π / 2)) ≠ cos (π / 2) ^ 2 + sin (π / 2) ^ 2 := by
  refine ⟨fun h => (tabela_naivno.2.2.2.2.2.2.2.2.2.2.2.2.2) h.symm, ?_, fun α => by
    rw [add_comm]; exact sin_sq_add_cos_sq α, ?_⟩
  · rw [show 2 * (π / 2) = π by ring, sin_pi, sin_pi_div_two]; norm_num
  · rw [show 2 * (π / 2) = π by ring, cos_pi, cos_pi_div_two, sin_pi_div_two]; norm_num
/-- Pogoste napake 1: sinus ni množenje s številom (ni c, da bi bilo sin x = c·x za vsak x), sin(α + β) = sin α + sin β ne
velja za vse kote: sin 45° + sin 30° > 1, sinus vsote pa ne preseže 1; pravilen je križni izraz.
trditev: MAT-SS-3/adicijski-izreki#napaka-vsota
besedilo: »**»Sinus vsote je vsota sinusov.«** Zapis $\sin(\alpha + \beta) = \sin\alpha + \sin\beta$ je videti kot razčlenjevanje oklepaja. Sinus pa ni množenje s številom, zato oklepaja ne smeš »razčleniti«. Že $\sin 45^\circ + \sin 30^\circ > 1$ pokaže, da je to nemogoče. Uporabi križni izraz.« -/
theorem napaka_vsota : (¬ ∃ c : ℝ, ∀ x, sin x = c * x) ∧ (¬ ∀ α β : ℝ, sin (α + β) = sin α + sin β) ∧
    1 < sin (π / 4) + sin (π / 6) ∧ sin (π / 4 + π / 6) ≤ 1 ∧ ∀ α β : ℝ, sin (α + β) = sin α * cos β + cos α * sin β := by
  refine ⟨fun ⟨c, h⟩ => ?_, fun h => pogoste_napake.1 (h _ _), uganka.2.2.2.1, sin_le_one _, sinus_vsote⟩
  have h1 := h π; have h2 := h (π / 2)
  rw [sin_pi] at h1; rw [sin_pi_div_two] at h2; linarith
/-- Pogoste napake 2: pri kosinusu je pri vsoti minus, pri razliki plus; cos(30° + 60°) = 0, s plusom pa bi dobili √3/2 ≠ 0.
trditev: MAT-SS-3/adicijski-izreki#napaka-kosinus
besedilo: »Pri kosinusu je predznak ravno obrnjen: pri vsoti minus, pri razliki plus. Preveri s $\cos(30^\circ + 60^\circ) = 0$.« -/
theorem napaka_kosinus : (∀ α β : ℝ, cos (α + β) = cos α * cos β - sin α * sin β) ∧
    (∀ α β : ℝ, cos (α - β) = cos α * cos β + sin α * sin β) ∧ cos (π / 6 + π / 3) = 0 ∧
    cos (π / 6) * cos (π / 3) + sin (π / 6) * sin (π / 3) = √3 / 2 ∧ √3 / 2 ≠ 0 :=
  ⟨kosinus_vsote, kosinus_razlike, by rw [show π / 6 + π / 3 = π / 2 by ring, cos_pi_div_two], kosinus_preizkus.2.2.1, by positivity⟩
/-- Pogoste napake 4: cos²α + sin²α je vedno 1, cos 2α = cos²α − sin²α pa ne (cos 180° = −1).
trditev: MAT-SS-3/adicijski-izreki#napaka-dvojni-kosinus
besedilo: »**$\cos 2\alpha = \cos^2\alpha + \sin^2\alpha$.** Ta izraz je vedno $1$, zato ne more biti $\cos 2\alpha$. Med kvadratoma je minus.« -/
theorem napaka_dvojni_kosinus : (∀ α : ℝ, cos α ^ 2 + sin α ^ 2 = 1) ∧ (¬ ∀ α : ℝ, cos (2 * α) = cos α ^ 2 + sin α ^ 2) ∧
    ∀ α : ℝ, cos (2 * α) = cos α ^ 2 - sin α ^ 2 :=
  ⟨pogoste_napake.2.2.1, fun h => pogoste_napake.2.2.2 (h _), kosinus_dvojnega_obrazec⟩

/-! ## Povzetek in Ponovitev -/

/-- Povzetek in Ponovitev: sin(α ± β) = sin α cos β ± cos α sin β.
trditev: MAT-SS-3/adicijski-izreki#sinus-pm
besedilo: »$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$« -/
theorem sinus_pm (α β : ℝ) : sin (α + β) = sin α * cos β + cos α * sin β ∧
    sin (α - β) = sin α * cos β - cos α * sin β := ⟨sinus_vsote α β, sinus_razlike α β⟩
/-- Povzetek in Ponovitev: cos(α ± β) = cos α cos β ∓ sin α sin β.
trditev: MAT-SS-3/adicijski-izreki#kosinus-pm
besedilo: »$\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$« -/
theorem kosinus_pm (α β : ℝ) : cos (α + β) = cos α * cos β - sin α * sin β ∧
    cos (α - β) = cos α * cos β + sin α * sin β := ⟨kosinus_vsote α β, kosinus_razlike α β⟩
/-- Povzetek: tan(α ± β) = (tan α ± tan β)/(1 ∓ tan α tan β), kjer tangensi obstajajo.
trditev: MAT-SS-3/adicijski-izreki#tangens-pm
besedilo: »$$\tan(\alpha \pm \beta) = \dfrac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$« -/
theorem tangens_pm (α β : ℝ) (ha : cos α ≠ 0) (hb : cos β ≠ 0) :
    (cos (α + β) ≠ 0 → tan (α + β) = (tan α + tan β) / (1 - tan α * tan β)) ∧
    (cos (α - β) ≠ 0 → tan (α - β) = (tan α - tan β) / (1 + tan α * tan β)) :=
  ⟨tangens_vsote α β ha hb, tangens_razlike α β ha hb⟩
/-- Pomožna trditev: kota 45° in 30° izpolnita pogoje izrekov za tangens.
pomozno -/
theorem kota_tan : cos (π / 4) ≠ 0 ∧ cos (π / 6) ≠ 0 ∧ cos (π / 4 + π / 6) ≠ 0 ∧ cos (π / 4 - π / 6) ≠ 0 := by
  have h2 := koren2; have h6 := koren6
  refine ⟨by rw [cos_pi_div_four]; positivity, by rw [cos_pi_div_six]; positivity, by rw [sin15.2]; intro h; linarith, ?_⟩
  rw [← primer1_razstavitev.2.2, primer1.1]; positivity
/-- Predpostavke trditve `tangens_pm` se dajo izpolniti (45° in 30°). -/
example := And.intro ((tangens_pm (π / 4) (π / 6) kota_tan.1 kota_tan.2.1).1 kota_tan.2.2.1)
  ((tangens_pm (π / 4) (π / 6) kota_tan.1 kota_tan.2.1).2 kota_tan.2.2.2)
/-- Ponovitev: tan(α ± β) = (tan α ± tan β)/(1 ∓ tan α tan β); kjer tangensi obstajajo, imenovalec ni 0.
trditev: MAT-SS-3/adicijski-izreki#tangens-pm-ponovitev
besedilo: »$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$« -/
theorem tangens_pm_ponovitev (α β : ℝ) (ha : cos α ≠ 0) (hb : cos β ≠ 0) :
    (cos (α + β) ≠ 0 → 1 - tan α * tan β ≠ 0 ∧ tan (α + β) = (tan α + tan β) / (1 - tan α * tan β)) ∧
    (cos (α - β) ≠ 0 → 1 + tan α * tan β ≠ 0 ∧ tan (α - β) = (tan α - tan β) / (1 + tan α * tan β)) := by
  obtain ⟨-, -, e1, -, e2, -⟩ := tangens_izpeljava α β ha hb
  have hab := mul_ne_zero ha hb
  refine ⟨fun h => ⟨?_, tangens_vsote α β ha hb h⟩, fun h => ⟨?_, tangens_razlike α β ha hb h⟩⟩
  · rw [← e1, ← kosinus_vsote]; exact div_ne_zero h hab
  · rw [← e2, ← kosinus_razlike]; exact div_ne_zero h hab
/-- Predpostavke trditve `tangens_pm_ponovitev` se dajo izpolniti (45° in 30°). -/
example := And.intro ((tangens_pm_ponovitev (π / 4) (π / 6) kota_tan.1 kota_tan.2.1).1 kota_tan.2.2.1)
  ((tangens_pm_ponovitev (π / 4) (π / 6) kota_tan.1 kota_tan.2.1).2 kota_tan.2.2.2)
/-- Povzetek, Pazi: enakosti sin(α + β) = sin α + sin β in sin 2α = 2 sin α ne veljata za vse kote.
trditev: MAT-SS-3/adicijski-izreki#povzetek-pazi
besedilo: »$\sin(\alpha + \beta) \neq \sin\alpha + \sin\beta$ in $\sin 2\alpha \neq 2\sin\alpha$.« -/
theorem povzetek_pazi : (∃ α β : ℝ, sin (α + β) ≠ sin α + sin β) ∧ ∃ α : ℝ, sin (2 * α) ≠ 2 * sin α :=
  ⟨⟨_, _, pogoste_napake.1⟩, ⟨_, pogoste_napake.2.1⟩⟩
/-- Ponovitev, polovični kot: sin²(α/2) = (1 − cos α)/2 in cos²(α/2) = (1 + cos α)/2.
trditev: MAT-SS-3/adicijski-izreki#ponovitev-polovicni
besedilo: »$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$, $\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$« -/
theorem ponovitev_polovicni : ∀ α : ℝ, sin (α / 2) ^ 2 = (1 - cos α) / 2 ∧ cos (α / 2) ^ 2 = (1 + cos α) / 2 :=
  primer5_obrazca
/-- Ponovitev, Postopek 1: 75° = 45° + 30°, v radianih 5π/12 = π/4 + π/6.
trditev: MAT-SS-3/adicijski-izreki#postopek-razstavitev
besedilo: »$75^\circ = 45^\circ + 30^\circ$.« -/
theorem postopek_razstavitev : (75 : ℝ) = 45 + 30 ∧ 75 * π / 180 = 5 * π / 12 ∧ 5 * π / 12 = π / 4 + π / 6 :=
  ⟨by norm_num, by ring, by ring⟩
/-- Ponovitev, Postopek 2: iz sin²α + cos²α = 1 dobimo |cos α| = √(1 − sin²α) in |sin α| = √(1 − cos²α).
trditev: MAT-SS-3/adicijski-izreki#postopek-manjkajoca
besedilo: »Manjkajočo funkcijo izračunaj iz $\sin^2\alpha + \cos^2\alpha = 1$.« -/
theorem postopek_manjkajoca (α : ℝ) : sin α ^ 2 + cos α ^ 2 = 1 ∧ |cos α| = √(1 - sin α ^ 2) ∧
    |sin α| = √(1 - cos α ^ 2) := by
  have h := sin_sq_add_cos_sq α
  exact ⟨h, by rw [← Real.sqrt_sq_eq_abs, ← h, add_sub_cancel_left], by rw [← Real.sqrt_sq_eq_abs, ← h, add_sub_cancel_right]⟩
/-- Ponovitev, Pazi na: sin(α + β) v splošnem ni sin α + sin β, enak je križnemu izrazu.
trditev: MAT-SS-3/adicijski-izreki#pazi-vsota
besedilo: »$\sin(\alpha + \beta) \ne \sin\alpha + \sin\beta$: uporabi križni izraz.« -/
theorem pazi_vsota : (∃ α β : ℝ, sin (α + β) ≠ sin α + sin β) ∧
    ∀ α β : ℝ, sin (α + β) = sin α * cos β + cos α * sin β := ⟨povzetek_pazi.1, sinus_vsote⟩
/-- Ponovitev, Pazi na: sin 2α = 2 sin α cos α za vsak α; enakost sin 2α = 2 sin α ne velja za vse kote.
trditev: MAT-SS-3/adicijski-izreki#pazi-dvojni
besedilo: »$\sin 2\alpha = 2\sin\alpha\cos\alpha$, ne $2\sin\alpha$.« -/
theorem pazi_dvojni : (∀ α : ℝ, sin (2 * α) = 2 * sin α * cos α) ∧ ¬ ∀ α : ℝ, sin (2 * α) = 2 * sin α :=
  ⟨sinus_dvojnega, fun h => pogoste_napake.2.1 (h _)⟩

/-! ## Za maturo -/

/-- Naloga 1: tan 75° = tan(45° + 30°) = (1 + √3/3)/(1 − 1·√3/3) = (3 + √3)/(3 − √3)
= (3 + √3)²/((3 − √3)(3 + √3)) = (9 + 6√3 + 3)/(9 − 3) = (12 + 6√3)/6 = 2 + √3.
trditev: MAT-SS-3/adicijski-izreki#matura1
besedilo: »$\dfrac{(3 + \sqrt3)^2}{(3 - \sqrt3)(3 + \sqrt3)} = \dfrac{9 + 6\sqrt3 + 3}{9 - 3} = \dfrac{12 + 6\sqrt3}{6} = 2 + \sqrt3$« -/
theorem matura1 : tan (5 * π / 12) = 2 + √3 := by
  have h3 := koren3; have h2 := koren2; have h6 := koren6
  have k := kv3
  have t6 : tan (π / 6) = √3 / 3 := primer4_preizkus.2.1
  have c1 : cos (π / 4) ≠ 0 := by rw [cos_pi_div_four]; positivity
  have c2 : cos (π / 6) ≠ 0 := by rw [cos_pi_div_six]; positivity
  have c3 : cos (π / 4 + π / 6) ≠ 0 := by rw [sin15.2]; intro h; linarith
  have d1 : (3 - √3) ≠ 0 := by intro h; linarith
  have d2 : (1 - 1 * (√3 / 3)) ≠ 0 := by intro h; linarith
  calc tan (5 * π / 12) = tan (π / 4 + π / 6) := by congr 1; ring
    _ = (tan (π / 4) + tan (π / 6)) / (1 - tan (π / 4) * tan (π / 6)) := tangens_vsote _ _ c1 c2 c3
    _ = (1 + √3 / 3) / (1 - 1 * (√3 / 3)) := by rw [tan_pi_div_four, t6]
    _ = (3 + √3) / (3 - √3) := by field_simp
    _ = (3 + √3) ^ 2 / ((3 - √3) * (3 + √3)) := by
        have : (3 + √3) ≠ 0 := by positivity
        field_simp
    _ = (9 + 6 * √3 + 3) / (9 - 3) := by congr 1 <;> nlinarith
    _ = (12 + 6 * √3) / 6 := by ring
    _ = 2 + √3 := by ring
/-- Naloga 1, korak 1: 75° = 45° + 30° (5π/12 = π/4 + π/6), tan 45° = 1, tan 30° = √3/3.
trditev: MAT-SS-3/adicijski-izreki#matura1-razstavitev
besedilo: »Kot razstavimo na kota iz tabele: $75^\circ = 45^\circ + 30^\circ$, kjer je $\tan 45^\circ = 1$ in $\tan 30^\circ = \frac{\sqrt3}{3}$.« -/
theorem matura1_razstavitev : (75 : ℝ) = 45 + 30 ∧ 5 * π / 12 = π / 4 + π / 6 ∧ tan (π / 4) = 1 ∧ tan (π / 6) = √3 / 3 :=
  ⟨by norm_num, by ring, tan_pi_div_four, primer4_preizkus.2.1⟩
/-- Naloga 1, korak 2: tan 75° = (1 + √3/3)/(1 − 1·√3/3) = (3 + √3)/(3 − √3), ko števec in imenovalec pomnožimo s 3.
trditev: MAT-SS-3/adicijski-izreki#matura1-vstavimo
besedilo: »Adicijski izrek za tangens: $\tan 75^\circ = \dfrac{1 + \frac{\sqrt3}{3}}{1 - 1 \cdot \frac{\sqrt3}{3}} = \dfrac{3 + \sqrt3}{3 - \sqrt3}$, ko števec in imenovalec pomnožimo s $3$.« -/
theorem matura1_vstavimo : tan (5 * π / 12) = (1 + √3 / 3) / (1 - 1 * (√3 / 3)) ∧
    (1 + √3 / 3) / (1 - 1 * (√3 / 3)) = ((1 + √3 / 3) * 3) / ((1 - 1 * (√3 / 3)) * 3) ∧
    ((1 + √3 / 3) * 3) / ((1 - 1 * (√3 / 3)) * 3) = (3 + √3) / (3 - √3) := by
  refine ⟨?_, (mul_div_mul_right _ _ three_ne_zero).symm, by congr 1 <;> ring⟩
  rw [postopek_razstavitev.2.2, tangens_vsote _ _ kota_tan.1 kota_tan.2.1 kota_tan.2.2.1, tan_pi_div_four, primer4_preizkus.2.1]
/-- Naloga 1, odgovor: tan 75° = 2 + √3.
trditev: MAT-SS-3/adicijski-izreki#matura1-odgovor
besedilo: »Odgovor: $\tan 75^\circ = 2 + \sqrt3$.« -/
theorem matura1_odgovor : tan (75 * π / 180) = 2 + √3 := by rw [postopek_razstavitev.2.1, matura1]
/-- Preveri se 3 (Nina): pravilno je cos 75° = (√6 − √2)/4 ≈ 0,259, kar je manj od cos 60° = 0,5;
Ninin izraz s plusom (korak 2) dá (√6 + √2)/4 ≈ 0,966, ki ni cos 75°, zato je napaka v koraku 2.
trditev: MAT-SS-3/adicijski-izreki#nina
besedilo: »Kosinus pada, zato mora biti $\cos 75^\circ$ manjši od $\cos 60^\circ = 0{,}5$. Rezultat $0{,}966$ je prevelik.« -/
theorem nina : cos (5 * π / 12) = (√6 - √2) / 4 ∧ (0.2585 : ℝ) < (√6 - √2) / 4 ∧ (√6 - √2) / 4 < 0.2595 ∧
    cos (5 * π / 12) < cos (π / 3) ∧
    cos (π / 4) * cos (π / 6) + sin (π / 4) * sin (π / 6) = (√6 + √2) / 4 ∧
    cos (π / 4) * cos (π / 6) + sin (π / 4) * sin (π / 6) ≠ cos (5 * π / 12) := by
  have h2 := koren2; have h6 := koren6
  have e : cos (5 * π / 12) = (√6 - √2) / 4 := by rw [← sin15.2]; congr 1; ring
  have e2 : cos (π / 4) * cos (π / 6) + sin (π / 4) * sin (π / 6) = (√6 + √2) / 4 := by
    rw [← kosinus_razlike, ← primer1.1]; congr 1; ring
  refine ⟨e, by linarith, by linarith, by rw [e, cos_pi_div_three]; linarith, e2, ?_⟩
  rw [e, e2]; intro h; linarith [Real.sqrt_pos.mpr (show (0:ℝ) < 2 by norm_num)]
/-- Naloga 2: ostra α, β s cos α = 7/25 in tan β = 4/3. a) sin²α = 1 − 49/625 = 576/625, sin α = 24/25;
sin β = 4/3·cos β, 25/9·cos²β = 1, cos²β = 9/25, cos β = 3/5, sin β = 4/5. b) sin(α + β) = (72 + 28)/125 = 4/5,
cos(α + β) = (21 − 96)/125 = −3/5. c) α + β je top (90° < α + β < 180°). d) sin 2β = 24/25,
cos 2β = 9/25 − 16/25 = −7/25, cos(α + 2β) = −(49 + 576)/625 = −1 in α + 2β = 180°.
trditev: MAT-SS-3/adicijski-izreki#matura2
besedilo: »Odgovor: a) $\sin\alpha = \frac{24}{25}$, $\sin\beta = \frac45$, $\cos\beta = \frac35$; b) $\sin(\alpha + \beta) = \frac45$, $\cos(\alpha + \beta) = -\frac35$; c) kot $\alpha + \beta$ je top; d) $\sin 2\beta = \frac{24}{25}$, $\cos 2\beta = -\frac{7}{25}$ in $\alpha + 2\beta = 180^\circ$.« -/
theorem matura2 (α β : ℝ) (ha0 : 0 < α) (ha1 : α < π / 2) (hb0 : 0 < β) (hb1 : β < π / 2)
    (hc : cos α = 7 / 25) (ht : tan β = 4 / 3) :
    sin α ^ 2 = 1 - 49 / 625 ∧ (1 : ℝ) - 49 / 625 = 576 / 625 ∧ sin α = 24 / 25 ∧
    sin β = 4 / 3 * cos β ∧ 16 / 9 * cos β ^ 2 + cos β ^ 2 = 1 ∧ 25 / 9 * cos β ^ 2 = 1 ∧
    cos β ^ 2 = 9 / 25 ∧ cos β = 3 / 5 ∧ sin β = 4 / 5 ∧
    sin (α + β) = 24 / 25 * (3 / 5) + 7 / 25 * (4 / 5) ∧
    (24 : ℝ) / 25 * (3 / 5) + 7 / 25 * (4 / 5) = (72 + 28) / 125 ∧ ((72 : ℝ) + 28) / 125 = 100 / 125 ∧
    (100 : ℝ) / 125 = 4 / 5 ∧
    cos (α + β) = 7 / 25 * (3 / 5) - 24 / 25 * (4 / 5) ∧
    (7 : ℝ) / 25 * (3 / 5) - 24 / 25 * (4 / 5) = (21 - 96) / 125 ∧ ((21 : ℝ) - 96) / 125 = -75 / 125 ∧
    (-75 : ℝ) / 125 = -3 / 5 ∧
    π / 2 < α + β ∧ α + β < π ∧
    sin (2 * β) = 2 * (4 / 5) * (3 / 5) ∧ (2 : ℝ) * (4 / 5) * (3 / 5) = 24 / 25 ∧
    cos (2 * β) = 9 / 25 - 16 / 25 ∧ (9 : ℝ) / 25 - 16 / 25 = -7 / 25 ∧
    cos (α + 2 * β) = 7 / 25 * (-7 / 25) - 24 / 25 * (24 / 25) ∧
    (7 : ℝ) / 25 * (-7 / 25) - 24 / 25 * (24 / 25) = -(49 + 576) / 625 ∧ -((49 : ℝ) + 576) / 625 = -1 ∧
    0 < α + 2 * β ∧ α + 2 * β < 3 * π / 2 ∧ α + 2 * β = π := by
  have hp := pi_pos
  have hsa2 : sin α ^ 2 = 1 - 49 / 625 := by have := sin_sq_add_cos_sq α; rw [hc] at this; linarith
  have hsa : sin α = 24 / 25 := by
    have : 0 < sin α := sin_pos_of_pos_of_lt_pi ha0 (by linarith)
    nlinarith
  have hcb : 0 < cos β := cos_pos_of_mem_Ioo ⟨by linarith, hb1⟩
  have hsb : sin β = 4 / 3 * cos β := by
    rw [tan_eq_sin_div_cos, div_eq_iff hcb.ne'] at ht; exact ht
  have p1 : 16 / 9 * cos β ^ 2 + cos β ^ 2 = 1 := by
    have := sin_sq_add_cos_sq β; rw [hsb] at this; linarith
  have hcb2 : cos β ^ 2 = 9 / 25 := by linarith
  have hcb' : cos β = 3 / 5 := by nlinarith
  have hsb' : sin β = 4 / 5 := by rw [hsb, hcb']; norm_num
  have hs1 : sin (α + β) = 24 / 25 * (3 / 5) + 7 / 25 * (4 / 5) := by rw [sin_add, hsa, hc, hsb', hcb']
  have hc1 : cos (α + β) = 7 / 25 * (3 / 5) - 24 / 25 * (4 / 5) := by rw [cos_add, hsa, hc, hsb', hcb']
  have hs2 : sin (2 * β) = 2 * (4 / 5) * (3 / 5) := by rw [sinus_dvojnega, hsb', hcb']
  have hc2 : cos (2 * β) = 9 / 25 - 16 / 25 := by rw [(kosinus_dvojnega β).1, hsb', hcb']; norm_num
  have hc3 : cos (α + 2 * β) = 7 / 25 * (-7 / 25) - 24 / 25 * (24 / 25) := by
    rw [cos_add, hc, hsa, hc2, hs2]; norm_num
  have tup : π / 2 < α + β := by
    by_contra h; push Not at h
    have := cos_nonneg_of_neg_pi_div_two_le_of_le (x := α + β) (by linarith) h
    rw [hc1] at this; norm_num at this
  have e : α + 2 * β = π := by
    have hm : cos (α + 2 * β) = -1 := by rw [hc3]; norm_num
    obtain ⟨k, hk⟩ := cos_eq_neg_one_iff.mp hm
    have k1 : (k : ℝ) < 1 / 2 := by nlinarith
    have k2 : (-1 / 2 : ℝ) < k := by nlinarith
    have : k = 0 := by
      have a : k < 1 := by exact_mod_cast (show (k : ℝ) < 1 by linarith)
      have b : -1 < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith)
      omega
    rw [← hk, this]; simp
  exact ⟨hsa2, by norm_num, hsa, hsb, p1, by linarith, hcb2, hcb', hsb', hs1, by norm_num, by norm_num,
    by norm_num, hc1, by norm_num, by norm_num, by norm_num, tup, by linarith, hs2, by norm_num, hc2,
    by norm_num, hc3, by norm_num, by norm_num, by linarith, by linarith, e⟩
/-- Predpostavke trditve `matura2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 0 < arccos (7 / 25 : ℝ) ∧ arccos (7 / 25 : ℝ) < π / 2 ∧ 0 < arctan (4 / 3 : ℝ) ∧ arctan (4 / 3 : ℝ) < π / 2 ∧ cos (arccos (7 / 25 : ℝ)) = 7 / 25 ∧ tan (arctan (4 / 3 : ℝ)) = 4 / 3 :=
    ⟨arccos_pos.mpr (by norm_num), arccos_lt_pi_div_two.mpr (by norm_num), arctan_pos.mpr (by norm_num),
      arctan_lt_pi_div_two _, cos_arccos (by norm_num) (by norm_num), tan_arctan _⟩
  matura2 (ha0 := w.1) (ha1 := w.2.1) (hb0 := w.2.2.1) (hb1 := w.2.2.2.1) (hc := w.2.2.2.2.1) (ht := w.2.2.2.2.2)
/-- Pomožna trditev: kota arccos(7/25) in arctan(4/3) sta ostra, prvi ima kosinus 7/25, drugi tangens 4/3.
pomozno -/
theorem kota_matura2 : (0 < arccos (7 / 25 : ℝ) ∧ arccos (7 / 25 : ℝ) < π / 2 ∧ cos (arccos (7 / 25 : ℝ)) = 7 / 25) ∧
    0 < arctan (4 / 3 : ℝ) ∧ arctan (4 / 3 : ℝ) < π / 2 ∧ tan (arctan (4 / 3 : ℝ)) = 4 / 3 :=
  ⟨⟨arccos_pos.mpr (by norm_num), arccos_lt_pi_div_two.mpr (by norm_num), cos_arccos (by norm_num) (by norm_num)⟩,
    arctan_pos.mpr (by norm_num), arctan_lt_pi_div_two _, tan_arctan _⟩
/-- Naloga 2, korak 1: sin²α = 1 − 49/625 = 576/625; α je oster, zato sin α = 24/25.
trditev: MAT-SS-3/adicijski-izreki#matura2-sinus-alfa
besedilo: »$\sin^2\alpha = 1 - \frac{49}{625} = \frac{576}{625}$. Kot $\alpha$ je oster, zato je $\sin\alpha = \frac{24}{25}$.« -/
theorem matura2_sinus_alfa (α : ℝ) (h : 0 < α ∧ α < π / 2 ∧ cos α = 7 / 25) :
    sin α ^ 2 = 1 - 49 / 625 ∧ (1 : ℝ) - 49 / 625 = 576 / 625 ∧ sin α = 24 / 25 := by
  obtain ⟨-, b0, b1, b2⟩ := kota_matura2
  have m := matura2 α _ h.1 h.2.1 b0 b1 h.2.2 b2
  exact ⟨m.1, m.2.1, m.2.2.1⟩
/-- Predpostavke trditve `matura2_sinus_alfa` se dajo izpolniti. -/
example := matura2_sinus_alfa _ kota_matura2.1
/-- Naloga 2, korak 2: iz tan β = 4/3 sledi sin β = 4/3·cos β, 16/9·cos²β + cos²β = 25/9·cos²β = 1, cos²β = 9/25 in (β je
oster) cos β = 3/5, sin β = 4/3·3/5 = 4/5.
trditev: MAT-SS-3/adicijski-izreki#matura2-beta
besedilo: »Iz pogoja $\tan\beta = \frac43$ dobimo enačbo $\sin\beta = \frac43\cos\beta$. Vstavimo v $\sin^2\beta + \cos^2\beta = 1$: $\frac{16}{9}\cos^2\beta + \cos^2\beta = \frac{25}{9}\cos^2\beta = 1$, torej $\cos^2\beta = \frac{9}{25}$. Kot $\beta$ je oster, zato je $\cos\beta = \frac35$ in $\sin\beta = \frac43 \cdot \frac35 = \frac45$.« -/
theorem matura2_beta (β : ℝ) (h : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    sin β = 4 / 3 * cos β ∧ sin β ^ 2 + cos β ^ 2 = 16 / 9 * cos β ^ 2 + cos β ^ 2 ∧
    16 / 9 * cos β ^ 2 + cos β ^ 2 = 25 / 9 * cos β ^ 2 ∧ 25 / 9 * cos β ^ 2 = 1 ∧ cos β ^ 2 = 9 / 25 ∧
    cos β = 3 / 5 ∧ sin β = 4 / 3 * (3 / 5) ∧ (4 / 3 * (3 / 5) : ℝ) = 4 / 5 := by
  obtain ⟨a0, a1, a2⟩ := kota_matura2.1
  obtain ⟨-, -, -, s, -, e, q, c, -⟩ := matura2 _ β a0 a1 h.1 h.2.1 a2 h.2.2
  exact ⟨s, by rw [s]; ring, by ring, e, q, c, by rw [s, c], by norm_num⟩
/-- Predpostavke trditve `matura2_beta` se dajo izpolniti. -/
example := matura2_beta _ kota_matura2.2
/-- Naloga 2, korak 3: sin(α + β) = 24/25·3/5 + 7/25·4/5 = (72 + 28)/125 = 100/125 = 4/5.
trditev: MAT-SS-3/adicijski-izreki#matura2-sinus-vsote
besedilo: »$\sin(\alpha + \beta) = \frac{24}{25} \cdot \frac35 + \frac{7}{25} \cdot \frac45 = \frac{72 + 28}{125} = \frac{100}{125} = \frac45$.« -/
theorem matura2_sinus_vsote (α β : ℝ) (ha : 0 < α ∧ α < π / 2 ∧ cos α = 7 / 25) (hb : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    sin (α + β) = 24 / 25 * (3 / 5) + 7 / 25 * (4 / 5) ∧ (24 / 25 * (3 / 5) + 7 / 25 * (4 / 5) : ℝ) = (72 + 28) / 125 ∧
    ((72 + 28) / 125 : ℝ) = 100 / 125 ∧ (100 / 125 : ℝ) = 4 / 5 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, h1, h2, h3, h4, -⟩ := matura2 α β ha.1 ha.2.1 hb.1 hb.2.1 ha.2.2 hb.2.2
  exact ⟨h1, h2, h3, h4⟩
/-- Predpostavke trditve `matura2_sinus_vsote` se dajo izpolniti. -/
example := matura2_sinus_vsote _ _ kota_matura2.1 kota_matura2.2
/-- Naloga 2, korak 4: cos(α + β) = 7/25·3/5 − 24/25·4/5 = (21 − 96)/125 = −75/125 = −3/5.
trditev: MAT-SS-3/adicijski-izreki#matura2-kosinus-vsote
besedilo: »$\cos(\alpha + \beta) = \frac{7}{25} \cdot \frac35 - \frac{24}{25} \cdot \frac45 = \frac{21 - 96}{125} = -\frac{75}{125} = -\frac35$.« -/
theorem matura2_kosinus_vsote (α β : ℝ) (ha : 0 < α ∧ α < π / 2 ∧ cos α = 7 / 25) (hb : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    cos (α + β) = 7 / 25 * (3 / 5) - 24 / 25 * (4 / 5) ∧ (7 / 25 * (3 / 5) - 24 / 25 * (4 / 5) : ℝ) = (21 - 96) / 125 ∧
    ((21 - 96) / 125 : ℝ) = -(75 / 125) ∧ -(75 / 125 : ℝ) = -(3 / 5) := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, h1, -⟩ := matura2 α β ha.1 ha.2.1 hb.1 hb.2.1 ha.2.2 hb.2.2
  exact ⟨h1, by norm_num, by norm_num, by norm_num⟩
/-- Predpostavke trditve `matura2_kosinus_vsote` se dajo izpolniti. -/
example := matura2_kosinus_vsote _ _ kota_matura2.1 kota_matura2.2
/-- Naloga 2, korak 6: sin 2β = 2·4/5·3/5 = 24/25, cos 2β = cos²β − sin²β = 9/25 − 16/25 = −7/25.
trditev: MAT-SS-3/adicijski-izreki#matura2-dvojni
besedilo: »$\sin 2\beta = 2 \cdot \frac45 \cdot \frac35 = \frac{24}{25}$ in $\cos 2\beta = \cos^2\beta - \sin^2\beta = \frac{9}{25} - \frac{16}{25} = -\frac{7}{25}$.« -/
theorem matura2_dvojni (β : ℝ) (h : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    sin (2 * β) = 2 * (4 / 5) * (3 / 5) ∧ (2 * (4 / 5) * (3 / 5) : ℝ) = 24 / 25 ∧
    cos (2 * β) = cos β ^ 2 - sin β ^ 2 ∧ cos β ^ 2 - sin β ^ 2 = 9 / 25 - 16 / 25 ∧ (9 / 25 - 16 / 25 : ℝ) = -(7 / 25) := by
  obtain ⟨-, -, -, -, -, c, s, e⟩ := matura2_beta β h
  rw [e] at s
  exact ⟨by rw [sinus_dvojnega, s, c], by norm_num, (kosinus_dvojnega β).1, by rw [s, c]; norm_num, by norm_num⟩
/-- Predpostavke trditve `matura2_dvojni` se dajo izpolniti. -/
example := matura2_dvojni _ kota_matura2.2
/-- Naloga 2, korak 7: cos(α + 2β) = cos α cos 2β − sin α sin 2β = 7/25·(−7/25) − 24/25·24/25 = −(49 + 576)/625 = −1.
trditev: MAT-SS-3/adicijski-izreki#matura2-kosinus-trojni
besedilo: »$\cos(\alpha + 2\beta) = \cos\alpha\cos 2\beta - \sin\alpha\sin 2\beta = \frac{7}{25} \cdot \left(-\frac{7}{25}\right) - \frac{24}{25} \cdot \frac{24}{25} = -\frac{49 + 576}{625} = -1$.« -/
theorem matura2_kosinus_trojni (α β : ℝ) (ha : 0 < α ∧ α < π / 2 ∧ cos α = 7 / 25)
    (hb : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    cos (α + 2 * β) = cos α * cos (2 * β) - sin α * sin (2 * β) ∧
    cos α * cos (2 * β) - sin α * sin (2 * β) = 7 / 25 * (-(7 / 25)) - 24 / 25 * (24 / 25) ∧
    (7 / 25 * (-(7 / 25)) - 24 / 25 * (24 / 25) : ℝ) = -((49 + 576) / 625) ∧ -((49 + 576) / 625 : ℝ) = -1 := by
  obtain ⟨s, s', c, c', c''⟩ := matura2_dvojni β hb
  refine ⟨cos_add _ _, ?_, by norm_num, by norm_num⟩
  rw [s, s', c, c', c'', ha.2.2, (matura2_sinus_alfa α ha).2.2]
/-- Predpostavke trditve `matura2_kosinus_trojni` se dajo izpolniti. -/
example := matura2_kosinus_trojni _ _ kota_matura2.1 kota_matura2.2
/-- Naloga 2, korak 8: 0° < 2β < 180° in 0° < α + 2β < 270°; na (0°, 270°) je kosinus −1 samo pri 180°, zato α + 2β = 180°.
trditev: MAT-SS-3/adicijski-izreki#matura2-vsota-180
besedilo: »Ker je $0^\circ < \alpha < 90^\circ$ in $0^\circ < 2\beta < 180^\circ$, je $0^\circ < \alpha + 2\beta < 270^\circ$. Na tem intervalu ima kosinus vrednost $-1$ samo pri $180^\circ$, zato je $\alpha + 2\beta = 180^\circ$.« -/
theorem matura2_vsota_180 (α β : ℝ) (ha : 0 < α ∧ α < π / 2 ∧ cos α = 7 / 25) (hb : 0 < β ∧ β < π / 2 ∧ tan β = 4 / 3) :
    (0 < 2 * β ∧ 2 * β < π) ∧ (0 < α + 2 * β ∧ α + 2 * β < 3 * π / 2) ∧
    {x ∈ Set.Ioo 0 (3 * π / 2) | cos x = -1} = {π} ∧ α + 2 * β = π := by
  have hp := pi_pos
  obtain ⟨a0, a1, -⟩ := id ha
  obtain ⟨b0, b1, -⟩ := id hb
  have r : 0 < α + 2 * β ∧ α + 2 * β < 3 * π / 2 := ⟨by linarith, by linarith⟩
  have s : {x ∈ Set.Ioo 0 (3 * π / 2) | cos x = -1} = {π} := by
    ext x; constructor
    · rintro ⟨⟨h0, h1⟩, hx⟩
      obtain ⟨k, hk⟩ := cos_eq_neg_one_iff.mp hx
      have k1 : (k : ℝ) < 1 := by by_contra h; push Not at h; nlinarith
      have k2 : (-1 : ℝ) < k := by by_contra h; push Not at h; nlinarith
      have k3 : k < 1 := by exact_mod_cast k1
      have k4 : -1 < k := by exact_mod_cast k2
      rw [show k = 0 by omega] at hk
      show x = π; simpa using hk.symm
    · rintro rfl; exact ⟨⟨hp, by linarith⟩, cos_pi⟩
  refine ⟨⟨by linarith, by linarith⟩, r, s, ?_⟩
  have t := matura2_kosinus_trojni α β ha hb
  have : α + 2 * β ∈ {x ∈ Set.Ioo 0 (3 * π / 2) | cos x = -1} := ⟨r, by rw [t.1, t.2.1]; norm_num⟩
  rw [s] at this; exact this
/-- Predpostavke trditve `matura2_vsota_180` se dajo izpolniti. -/
example := matura2_vsota_180 _ _ kota_matura2.1 kota_matura2.2
/-- Blok RACUN k Nalogi 2: sin(arccos(7/25)) = 24/25, cos(arctan(4/3)) = 3/5, sin(arctan(4/3)) = 4/5,
sin(arccos(7/25) + arctan(4/3)) = 4/5, cos(…) = −3/5, sin(2 arctan(4/3)) = 24/25, cos(2 arctan(4/3)) = −7/25
in (arccos(7/25) + 2 arctan(4/3))·180/π = 180.
trditev: MAT-SS-3/adicijski-izreki#racun-matura2
besedilo: »Odgovor: a) $\sin\alpha = \frac{24}{25}$, $\sin\beta = \frac45$, $\cos\beta = \frac35$; b) $\sin(\alpha + \beta) = \frac45$, $\cos(\alpha + \beta) = -\frac35$; c) kot $\alpha + \beta$ je top; d) $\sin 2\beta = \frac{24}{25}$, $\cos 2\beta = -\frac{7}{25}$ in $\alpha + 2\beta = 180^\circ$.« -/
theorem racun_matura2 :
    sin (arccos (7 / 25 : ℝ)) = 24 / 25 ∧ cos (arctan (4 / 3 : ℝ)) = 3 / 5 ∧
    sin (arctan (4 / 3 : ℝ)) = 4 / 5 ∧ sin (arccos (7 / 25) + arctan (4 / 3 : ℝ)) = 4 / 5 ∧
    cos (arccos (7 / 25) + arctan (4 / 3 : ℝ)) = -3 / 5 ∧ sin (2 * arctan (4 / 3 : ℝ)) = 24 / 25 ∧
    cos (2 * arctan (4 / 3 : ℝ)) = -7 / 25 ∧ (arccos (7 / 25) + 2 * arctan (4 / 3 : ℝ)) * 180 / π = 180 := by
  have h := matura2 (arccos (7 / 25)) (arctan (4 / 3)) (arccos_pos.mpr (by norm_num))
    (arccos_lt_pi_div_two.mpr (by norm_num)) (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _)
    (cos_arccos (by norm_num) (by norm_num)) (tan_arctan _)
  obtain ⟨-, -, a, -, -, -, -, b, c, d, -, -, -, e, -, -, -, -, -, f, -, g, -, -, -, -, -, -, k⟩ := h
  refine ⟨a, b, c, by rw [d]; norm_num, by rw [e]; norm_num, by rw [f]; norm_num, by rw [g]; norm_num, ?_⟩
  rw [k]; field_simp [pi_pos.ne']
/-- Naloga 3 a): E(α) = sin 3α − sin α = 2 cos((3α + α)/2) sin((3α − α)/2) = 2 cos 2α sin α.
trditev: MAT-SS-3/adicijski-izreki#matura3a
besedilo: »$\sin 3\alpha - \sin\alpha = 2\cos\frac{3\alpha + \alpha}{2}\sin\frac{3\alpha - \alpha}{2}$. 2. a) Torej je $E(\alpha) = 2\cos 2\alpha\sin\alpha$.« -/
theorem matura3a (α : ℝ) : sin (3 * α) - sin α = 2 * cos (2 * α) * sin α := by
  calc sin (3 * α) - sin α = 2 * cos ((3 * α + α) / 2) * sin ((3 * α - α) / 2) := sin_minus_sin _ _
    _ = 2 * cos (2 * α) * sin α := by
        rw [show (3 * α + α) / 2 = 2 * α by ring, show (3 * α - α) / 2 = α by ring]
/-- Naloga 3 b): za α ∈ [0°, 180°] je E(α) = 0 natanko pri α ∈ {0°, 45°, 135°, 180°} (sin α = 0 ali
cos 2α = 0); to pokrije tudi vrstici RACUN sin(3·45°) − sin 45° = 0 in sin(3·135°) − sin 135° = 0.
trditev: MAT-SS-3/adicijski-izreki#matura3b
besedilo: »b) $\alpha \in \{0^\circ, 45^\circ, 135^\circ, 180^\circ\}$« -/
theorem matura3b (α : ℝ) (h0 : 0 ≤ α) (h1 : α ≤ π) :
    sin (3 * α) - sin α = 0 ↔ α = 0 ∨ α = π / 4 ∨ α = 3 * π / 4 ∨ α = π := by
  have hp := pi_pos
  rw [matura3a]
  constructor
  · intro h
    have h' : cos (2 * α) = 0 ∨ sin α = 0 := by
      rcases mul_eq_zero.mp h with h2 | h2
      · left; simpa using h2
      · right; exact h2
    rcases h' with hc | hs
    · obtain ⟨k, hk⟩ := cos_eq_zero_iff.mp hc
      have a : (-1 : ℝ) < k := by
        by_contra hc'; push Not at hc'
        have : (2 * (k : ℝ) + 1) * π ≤ -π := by nlinarith
        linarith
      have b : (k : ℝ) < 2 := by
        by_contra hc'; push Not at hc'
        have : 5 * π ≤ (2 * (k : ℝ) + 1) * π := by nlinarith
        linarith
      have a' : -1 < k := by exact_mod_cast a
      have b' : k < 2 := by exact_mod_cast b
      have : k = 0 ∨ k = 1 := by omega
      rcases this with rfl | rfl
      · right; left; push_cast at hk; linarith
      · right; right; left; push_cast at hk; linarith
    · obtain ⟨n, hn⟩ := sin_eq_zero_iff.mp hs
      have a : (-1 : ℝ) < n := by
        by_contra hc'; push Not at hc'
        have : (n : ℝ) * π ≤ -π := by nlinarith
        linarith
      have b : (n : ℝ) < 2 := by
        by_contra hc'; push Not at hc'
        have : 2 * π ≤ (n : ℝ) * π := by nlinarith
        linarith
      have a' : -1 < n := by exact_mod_cast a
      have b' : n < 2 := by exact_mod_cast b
      have : n = 0 ∨ n = 1 := by omega
      rcases this with rfl | rfl
      · left; simp at hn; linarith
      · right; right; right; simp at hn; linarith
  · rintro (rfl | rfl | rfl | rfl)
    · simp
    · rw [show 2 * (π / 4) = π / 2 by ring, cos_pi_div_two]; ring
    · rw [cos_eq_zero_iff.mpr ⟨1, by push_cast; ring⟩]; ring
    · simp
/-- Predpostavke trditve `matura3b` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ π := ⟨le_rfl, pi_pos.le⟩; matura3b (h0 := w.1) (h1 := w.2)
/-- Naloga 3, korak 1: sin 3α − sin α = 2 cos((3α + α)/2) sin((3α − α)/2).
trditev: MAT-SS-3/adicijski-izreki#matura3-razlika
besedilo: »$\sin 3\alpha - \sin\alpha = 2\cos\frac{3\alpha + \alpha}{2}\sin\frac{3\alpha - \alpha}{2}$.« -/
theorem matura3_razlika (α : ℝ) : sin (3 * α) - sin α = 2 * cos ((3 * α + α) / 2) * sin ((3 * α - α) / 2) :=
  sin_minus_sin _ _
/-- Naloga 3, korak 2: (3α + α)/2 = 2α, (3α − α)/2 = α, zato E(α) = 2 cos 2α sin α.
trditev: MAT-SS-3/adicijski-izreki#matura3-produkt
besedilo: »$E(\alpha) = 2\cos 2\alpha\sin\alpha$.« -/
theorem matura3_produkt (α : ℝ) : (3 * α + α) / 2 = 2 * α ∧ (3 * α - α) / 2 = α ∧
    sin (3 * α) - sin α = 2 * cos (2 * α) * sin α := ⟨by ring, by ring, matura3a α⟩
/-- Naloga 3, korak 3: produkt 2 cos 2α sin α = E(α) je 0 natanko tedaj, ko je sin α = 0 ali cos 2α = 0.
trditev: MAT-SS-3/adicijski-izreki#matura3-nic
besedilo: »b) Produkt je enak $0$, kadar je $\sin\alpha = 0$ ali $\cos 2\alpha = 0$.« -/
theorem matura3_nic (α : ℝ) : (2 * cos (2 * α) * sin α = 0 ↔ sin α = 0 ∨ cos (2 * α) = 0) ∧
    (sin (3 * α) - sin α = 0 ↔ sin α = 0 ∨ cos (2 * α) = 0) := by
  have h : 2 * cos (2 * α) * sin α = 0 ↔ sin α = 0 ∨ cos (2 * α) = 0 := by
    rw [mul_eq_zero, mul_eq_zero, or_comm]; simp
  exact ⟨h, by rw [matura3a, h]⟩
/-- Naloga 3, korak 4: na [0°, 180°] je sin α = 0 natanko pri 0° in 180°.
trditev: MAT-SS-3/adicijski-izreki#matura3-sinus-nic
besedilo: »b) Na intervalu $[0^\circ, 180^\circ]$ je $\sin\alpha = 0$ pri $\alpha = 0^\circ$ in $\alpha = 180^\circ$.« -/
theorem matura3_sinus_nic : {α ∈ Set.Icc 0 π | sin α = 0} = {0, π} := by
  have hp := pi_pos
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    rcases h0.eq_or_lt with h | h
    · exact Or.inl h.symm
    · rcases h1.eq_or_lt with h' | h'
      · exact Or.inr h'
      · exact absurd hx (sin_pos_of_pos_of_lt_pi h h').ne'
  · rintro (rfl | rfl)
    exacts [⟨⟨le_rfl, hp.le⟩, sin_zero⟩, ⟨⟨hp.le, le_rfl⟩, sin_pi⟩]
/-- Naloga 3, korak 5: α ∈ [0°, 180°] ⇔ 2α ∈ [0°, 360°]; tam je kosinus 0 natanko pri 90° in 270°, zato cos 2α = 0
natanko pri α = 45° in α = 135°.
trditev: MAT-SS-3/adicijski-izreki#matura3-kosinus-nic
besedilo: »Za $\alpha \in [0^\circ, 180^\circ]$ je $2\alpha \in [0^\circ, 360^\circ]$. Kosinus je tam enak $0$ pri $2\alpha = 90^\circ$ in $2\alpha = 270^\circ$, torej pri $\alpha = 45^\circ$ in $\alpha = 135^\circ$.« -/
theorem matura3_kosinus_nic : (∀ α, α ∈ Set.Icc 0 π ↔ 2 * α ∈ Set.Icc 0 (2 * π)) ∧
    {y ∈ Set.Icc 0 (2 * π) | cos y = 0} = {π / 2, 3 * π / 2} ∧
    {α ∈ Set.Icc 0 π | cos (2 * α) = 0} = {π / 4, 3 * π / 4} := by
  have hp := pi_pos
  have i : ∀ α, α ∈ Set.Icc 0 π ↔ 2 * α ∈ Set.Icc 0 (2 * π) := fun α =>
    ⟨fun h => ⟨by linarith [h.1], by linarith [h.2]⟩, fun h => ⟨by linarith [h.1], by linarith [h.2]⟩⟩
  have c : ∀ y, y ∈ Set.Icc 0 (2 * π) ∧ cos y = 0 ↔ y = π / 2 ∨ y = 3 * π / 2 := by
    intro y; constructor
    · rintro ⟨⟨h0, h1⟩, hy⟩
      obtain ⟨k, hk⟩ := cos_eq_zero_iff.mp hy
      have k1 : (k : ℝ) < 2 := by by_contra h; push Not at h; nlinarith
      have k2 : (-1 : ℝ) < k := by by_contra h; push Not at h; nlinarith
      have k3 : k < 2 := by exact_mod_cast k1
      have k4 : -1 < k := by exact_mod_cast k2
      rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> push_cast at hk
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl)
      · exact ⟨⟨by linarith, by linarith⟩, cos_pi_div_two⟩
      · exact ⟨⟨by linarith, by linarith⟩, cos_eq_zero_iff.mpr ⟨1, by push_cast; ring⟩⟩
  refine ⟨i, Set.ext c, Set.ext fun α => ?_⟩
  refine ((and_congr_left' (i α)).trans (c (2 * α))).trans (or_congr ?_ ?_) <;>
    constructor <;> intro h
  · show α = π / 4; linarith
  · have h : α = π / 4 := h
    linarith
  · show α = 3 * π / 4; linarith
  · have h : α = 3 * π / 4 := h
    linarith
/-- Naloga 3 c): sin²22,5° = (1 − cos 45°)/2 = (1 − √2/2)/2 = (2 − √2)/4, sin 22,5° = √(2 − √2)/2 (prvi
kvadrant), E(22,5°) = 2 cos 45° sin 22,5° = 2·√2/2·√(2 − √2)/2 = √(2(2 − √2))/2 = √(4 − 2√2)/2.
trditev: MAT-SS-3/adicijski-izreki#matura3c
besedilo: »Ker je $22{,}5^\circ = \frac{45^\circ}{2}$, velja $\sin^2 22{,}5^\circ = \dfrac{1 - \cos 45^\circ}{2} = \dfrac{1 - \frac{\sqrt2}{2}}{2} = \dfrac{2 - \sqrt2}{4}$. 7. c) Kot $22{,}5^\circ$ leži v I. kvadrantu, zato je sinus pozitiven: $\sin 22{,}5^\circ = \dfrac{\sqrt{2 - \sqrt2}}{2}$. 8. c) Iz zapisa v a): $E(22{,}5^\circ) = 2\cos 45^\circ \sin 22{,}5^\circ = 2 \cdot \dfrac{\sqrt2}{2} \cdot \dfrac{\sqrt{2 - \sqrt2}}{2} = \dfrac{\sqrt{2(2 - \sqrt2)}}{2} = \dfrac{\sqrt{4 - 2\sqrt2}}{2}$.« -/
theorem matura3c : sin (π / 8) ^ 2 = (1 - cos (π / 4)) / 2 ∧ (1 - cos (π / 4)) / 2 = (1 - √2 / 2) / 2 ∧
    (1 - √2 / 2) / 2 = (2 - √2) / 4 ∧ sin (π / 8) = √(2 - √2) / 2 ∧
    sin (3 * (π / 8)) - sin (π / 8) = 2 * cos (π / 4) * sin (π / 8) ∧
    2 * cos (π / 4) * sin (π / 8) = 2 * (√2 / 2) * (√(2 - √2) / 2) ∧
    2 * (√2 / 2) * (√(2 - √2) / 2) = √(2 * (2 - √2)) / 2 ∧ √(2 * (2 - √2)) / 2 = √(4 - 2 * √2) / 2 := by
  have h2 := koren2
  have hp := pi_pos
  have hq : sin (π / 8) ^ 2 = (1 - cos (π / 4)) / 2 := by
    have := (polovicni (π / 4)).2.2.1; rwa [show π / 4 / 2 = π / 8 by ring] at this
  have hpos : 0 < sin (π / 8) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have hv : sin (π / 8) = √(2 - √2) / 2 := by
    have e : sin (π / 8) ^ 2 = (2 - √2) / 4 := by rw [hq, cos_pi_div_four]; ring
    calc sin (π / 8) = √(sin (π / 8) ^ 2) := (Real.sqrt_sq hpos.le).symm
      _ = √((2 - √2) / 4) := by rw [e]
      _ = √(2 - √2) / 2 := by
          rw [Real.sqrt_div (by linarith), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have he : sin (3 * (π / 8)) - sin (π / 8) = 2 * cos (π / 4) * sin (π / 8) := by
    rw [matura3a, show 2 * (π / 8) = π / 4 by ring]
  refine ⟨hq, by rw [cos_pi_div_four], by ring, hv, he, by rw [cos_pi_div_four, hv], ?_, ?_⟩
  · rw [Real.sqrt_mul (by norm_num)]; ring
  · congr 2; ring
/-- Naloga 3 d): E(α) = 2 sin α (1 − 2 sin²α) = 2 sin α − 4 sin³α za vsak kot α.
trditev: MAT-SS-3/adicijski-izreki#matura3d
besedilo: »$E(\alpha) = 2\sin\alpha\,(1 - 2\sin^2\alpha) = 2\sin\alpha - 4\sin^3\alpha$« -/
theorem matura3d (α : ℝ) : sin (3 * α) - sin α = 2 * sin α * (1 - 2 * sin α ^ 2) ∧
    2 * sin α * (1 - 2 * sin α ^ 2) = 2 * sin α - 4 * sin α ^ 3 := by
  refine ⟨?_, by ring⟩
  rw [matura3a, (kosinus_dvojnega α).1, (kosinus_dvojnega α).2.1]; ring
/-- Naloga 3, korak 6: 22,5° = 45°/2 (π/8 = (π/4)/2) in sin²22,5° = (1 − cos 45°)/2 = (1 − √2/2)/2 = (2 − √2)/4.
trditev: MAT-SS-3/adicijski-izreki#matura3-kvadrat
besedilo: »Ker je $22{,}5^\circ = \frac{45^\circ}{2}$, velja $\sin^2 22{,}5^\circ = \dfrac{1 - \cos 45^\circ}{2} = \dfrac{1 - \frac{\sqrt2}{2}}{2} = \dfrac{2 - \sqrt2}{4}$.« -/
theorem matura3_kvadrat : (22.5 : ℝ) = 45 / 2 ∧ π / 8 = π / 4 / 2 ∧ sin (π / 8) ^ 2 = (1 - cos (π / 4)) / 2 ∧
    (1 - cos (π / 4)) / 2 = (1 - √2 / 2) / 2 ∧ (1 - √2 / 2) / 2 = (2 - √2) / 4 :=
  ⟨by norm_num, by ring, matura3c.1, matura3c.2.1, matura3c.2.2.1⟩
/-- Naloga 3, korak 7: 22,5° leži med 0° in 90°, zato je sinus pozitiven: sin 22,5° = √(2 − √2)/2.
trditev: MAT-SS-3/adicijski-izreki#matura3-sinus-pol
besedilo: »Kot $22{,}5^\circ$ leži v I. kvadrantu, zato je sinus pozitiven: $\sin 22{,}5^\circ = \dfrac{\sqrt{2 - \sqrt2}}{2}$.« -/
theorem matura3_sinus_pol : (0 < π / 8 ∧ π / 8 < π / 2) ∧ 0 < sin (π / 8) ∧ sin (π / 8) = √(2 - √2) / 2 := by
  have hp := pi_pos
  exact ⟨⟨by linarith, by linarith⟩, sin_pos_of_pos_of_lt_pi (by linarith) (by linarith), matura3c.2.2.2.1⟩
/-- Naloga 3, korak 8: E(22,5°) = 2 cos 45° sin 22,5° = 2·√2/2·√(2 − √2)/2 = √(2(2 − √2))/2 = √(4 − 2√2)/2.
trditev: MAT-SS-3/adicijski-izreki#matura3-vrednost
besedilo: »$E(22{,}5^\circ) = 2\cos 45^\circ \sin 22{,}5^\circ = 2 \cdot \dfrac{\sqrt2}{2} \cdot \dfrac{\sqrt{2 - \sqrt2}}{2} = \dfrac{\sqrt{2(2 - \sqrt2)}}{2} = \dfrac{\sqrt{4 - 2\sqrt2}}{2}$.« -/
theorem matura3_vrednost : sin (3 * (π / 8)) - sin (π / 8) = 2 * cos (π / 4) * sin (π / 8) ∧
    2 * cos (π / 4) * sin (π / 8) = 2 * (√2 / 2) * (√(2 - √2) / 2) ∧
    2 * (√2 / 2) * (√(2 - √2) / 2) = √(2 * (2 - √2)) / 2 ∧ √(2 * (2 - √2)) / 2 = √(4 - 2 * √2) / 2 := matura3c.2.2.2.2
/-- Naloga 3, odgovor: E(α) = 2 cos 2α sin α; na [0°, 180°] je E(α) = 0 natanko pri 0°, 45°, 135°, 180°;
sin 22,5° = √(2 − √2)/2, E(22,5°) = √(4 − 2√2)/2; E(α) = 2 sin α − 4 sin³α.
trditev: MAT-SS-3/adicijski-izreki#matura3-odgovor
besedilo: »a) $E(\alpha) = 2\cos 2\alpha\sin\alpha$; b) $\alpha \in \{0^\circ, 45^\circ, 135^\circ, 180^\circ\}$; c) $\sin 22{,}5^\circ = \frac{\sqrt{2 - \sqrt2}}{2}$, $E(22{,}5^\circ) = \frac{\sqrt{4 - 2\sqrt2}}{2}$; d) enakost velja.« -/
theorem matura3_odgovor : (∀ α : ℝ, sin (3 * α) - sin α = 2 * cos (2 * α) * sin α) ∧
    {α ∈ Set.Icc 0 π | sin (3 * α) - sin α = 0} = {0, π / 4, 3 * π / 4, π} ∧ sin (π / 8) = √(2 - √2) / 2 ∧
    sin (3 * (π / 8)) - sin (π / 8) = √(4 - 2 * √2) / 2 ∧ ∀ α : ℝ, sin (3 * α) - sin α = 2 * sin α - 4 * sin α ^ 3 := by
  have hp := pi_pos
  obtain ⟨a, b, c, d⟩ := matura3_vrednost
  refine ⟨matura3a, Set.ext fun α => ⟨fun h => (matura3b α h.1.1 h.1.2).mp h.2, fun h => ?_⟩, matura3c.2.2.2.1,
    a.trans (b.trans (c.trans d)), fun α => (matura3d α).1.trans (matura3d α).2⟩
  have hα : 0 ≤ α ∧ α ≤ π := by rcases h with rfl | rfl | rfl | rfl <;> constructor <;> linarith
  exact ⟨hα, (matura3b α hα.1 hα.2).mpr h⟩

/-! ## Drugače -/

/-- Drugače, korak za korakom: sin 105° = sin(60° + 45°) = √3/2·√2/2 + 1/2·√2/2 = (√6 + √2)/4 ≈ 0,966, kar je
enako sin 75° (sin(180° − x) = sin x).
trditev: MAT-SS-3/adicijski-izreki#drugace-105
besedilo: »Vstavi: $\frac{\sqrt{3}}{2} \cdot \frac{\sqrt{2}}{2} + \frac{1}{2} \cdot \frac{\sqrt{2}}{2} = \frac{\sqrt{6} + \sqrt{2}}{4}$.« -/
theorem drugace_105 : sin (7 * π / 12) = (√6 + √2) / 4 ∧ sin (7 * π / 12) = sin (π - 7 * π / 12) ∧
    π - 7 * π / 12 = 5 * π / 12 := by
  refine ⟨?_, (sin_pi_sub _).symm, by ring⟩
  calc sin (7 * π / 12) = sin (π / 3 + π / 4) := by congr 1; ring
    _ = sin (π / 3) * cos (π / 4) + cos (π / 3) * sin (π / 4) := sin_add _ _
    _ = √3 / 2 * (√2 / 2) + 1 / 2 * (√2 / 2) := by
        rw [sin_pi_div_three, cos_pi_div_four, cos_pi_div_three, sin_pi_div_four]
    _ = (√6 + √2) / 4 := by rw [← koren2_3]; ring
/-- Drugače, korak za korakom: tri oblike cos 2α pri α = 30°: 0,75 − 0,25 = 0,5; 1 − 0,5 = 0,5;
1,5 − 1 = 0,5; res je cos 60° = 0,5.
trditev: MAT-SS-3/adicijski-izreki#drugace-trije
besedilo: »$\cos^2 30^\circ - \sin^2 30^\circ = 0{,}75 - 0{,}25 = 0{,}5$ - $1 - 2\sin^2 30^\circ = 1 - 0{,}5 = 0{,}5$ - $2\cos^2 30^\circ - 1 = 1{,}5 - 1 = 0{,}5$« -/
theorem drugace_trije :
    cos (π / 6) ^ 2 - sin (π / 6) ^ 2 = 0.75 - 0.25 ∧ (0.75 : ℝ) - 0.25 = 0.5 ∧
    1 - 2 * sin (π / 6) ^ 2 = 1 - 0.5 ∧ (1 : ℝ) - 0.5 = 0.5 ∧
    2 * cos (π / 6) ^ 2 - 1 = 1.5 - 1 ∧ (1.5 : ℝ) - 1 = 0.5 ∧ cos (2 * (π / 6)) = 0.5 := by
  have hc : cos (π / 6) ^ 2 = 0.75 := by rw [cos_pi_div_six, div_pow, kv3]; norm_num
  have hs : sin (π / 6) ^ 2 = 0.25 := by rw [sin_pi_div_six]; norm_num
  refine ⟨by rw [hc, hs], by norm_num, by rw [hs]; norm_num, by norm_num, by rw [hc]; norm_num, by norm_num,
    ?_⟩
  rw [show 2 * (π / 6) = π / 3 by ring, cos_pi_div_three]; norm_num
/-- Drugače, kot zgodba: Lukova »višina« sin 60° + sin 60° = √3 ≈ 1,73 je večja od 1 (jagoda bi zletela s
torte); pravilno sin 60° cos 60° + cos 60° sin 60° = 2·√3/2·1/2 = √3/2 ≈ 0,866 = sin 120°.
trditev: MAT-SS-3/adicijski-izreki#zgodba
besedilo: »Luka preveri z $\alpha = \beta = 60^\circ$: $2 \cdot \frac{\sqrt{3}}{2} \cdot \frac{1}{2} = \frac{\sqrt{3}}{2} = \sin 120^\circ \approx 0{,}866$. Jagoda ostane na torti.« -/
theorem zgodba : sin (π / 3) + sin (π / 3) = √3 ∧ (1.725 : ℝ) < √3 ∧ √3 < 1.735 ∧ 1 < √3 ∧
    sin (π / 3) * cos (π / 3) + cos (π / 3) * sin (π / 3) = 2 * (√3 / 2) * (1 / 2) ∧
    2 * (√3 / 2) * (1 / 2) = sin (2 * π / 3) ∧ (0.8655 : ℝ) < √3 / 2 ∧ √3 / 2 < 0.8665 := by
  have h3 := koren3
  have e : sin (2 * π / 3) = √3 / 2 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, sin_pi_sub, sin_pi_div_three]
  refine ⟨by rw [sin_pi_div_three]; ring, by linarith, by linarith, by linarith,
    by rw [sin_pi_div_three, cos_pi_div_three]; ring, by rw [e]; ring, by linarith, by linarith⟩
/-- Korak za korakom, korak 1: 105° = 60° + 45°, v radianih 7π/12 = π/3 + π/4.
trditev: MAT-SS-3/adicijski-izreki#korak-razstavitev
besedilo: »$105^\circ = 60^\circ + 45^\circ$.« -/
theorem korak_razstavitev : (105 : ℝ) = 60 + 45 ∧ 105 * π / 180 = 7 * π / 12 ∧ 7 * π / 12 = π / 3 + π / 4 :=
  ⟨by norm_num, by ring, by ring⟩
/-- Korak za korakom, korak 2: sin 60° = √3/2, cos 60° = 1/2, sin 45° = cos 45° = √2/2.
trditev: MAT-SS-3/adicijski-izreki#korak-vrednosti
besedilo: »$\sin 60^\circ = \frac{\sqrt{3}}{2}$, $\cos 60^\circ = \frac{1}{2}$, $\sin 45^\circ = \cos 45^\circ = \frac{\sqrt{2}}{2}$.« -/
theorem korak_vrednosti : sin (π / 3) = √3 / 2 ∧ cos (π / 3) = 1 / 2 ∧ sin (π / 4) = cos (π / 4) ∧ cos (π / 4) = √2 / 2 :=
  ⟨sin_pi_div_three, cos_pi_div_three, by rw [sin_pi_div_four, cos_pi_div_four], cos_pi_div_four⟩
/-- Korak za korakom, korak 5: sin 105° = (√6 + √2)/4 ≈ 0,966, enako kot sin 75°; sin(180° − x) = sin x za vsak x.
trditev: MAT-SS-3/adicijski-izreki#korak-smiselnost
besedilo: »Preveri smiselnost: $\frac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$. To je enako kot $\sin 75^\circ$, kar se ujema, saj je $\sin(180^\circ - x) = \sin x$.« -/
theorem korak_smiselnost : |(√6 + √2) / 4 - 0.966| < 0.0005 ∧ sin (7 * π / 12) = (√6 + √2) / 4 ∧
    sin (5 * π / 12) = (√6 + √2) / 4 ∧ (180 : ℝ) - 105 = 75 ∧ ∀ x : ℝ, sin (π - x) = sin x := by
  have h2 := koren2; have h6 := koren6
  exact ⟨by rw [abs_lt]; constructor <;> linarith, drugace_105.1,
    by rw [← drugace_105.2.2, ← drugace_105.2.1, drugace_105.1], by norm_num, sin_pi_sub⟩
/-- Preizkus treh oblik pri α = 30°: vse tri oblike cos 2α so enake cos 60° = 0,5.
trditev: MAT-SS-3/adicijski-izreki#preizkus-oblik
besedilo: »Še preizkus treh oblik za $\cos 2\alpha$ pri $\alpha = 30^\circ$, kjer mora priti $\cos 60^\circ = 0{,}5$:« -/
theorem preizkus_oblik : 2 * (π / 6) = π / 3 ∧ cos (π / 3) = 0.5 ∧ cos (π / 6) ^ 2 - sin (π / 6) ^ 2 = cos (π / 3) ∧
    1 - 2 * sin (π / 6) ^ 2 = cos (π / 3) ∧ 2 * cos (π / 6) ^ 2 - 1 = cos (π / 3) := by
  have e : 2 * (π / 6) = π / 3 := by ring
  obtain ⟨h1, h2, h3⟩ := kosinus_dvojnega (π / 6)
  rw [e] at h1
  exact ⟨e, by rw [cos_pi_div_three]; norm_num, h1.symm, by rw [h1, h2], by rw [h1, h2, h3]⟩
/-- Preizkus, prva oblika: cos²30° − sin²30° = 0,75 − 0,25 = 0,5.
trditev: MAT-SS-3/adicijski-izreki#preizkus-prva
besedilo: »$\cos^2 30^\circ - \sin^2 30^\circ = 0{,}75 - 0{,}25 = 0{,}5$« -/
theorem preizkus_prva : cos (π / 6) ^ 2 = 0.75 ∧ sin (π / 6) ^ 2 = 0.25 ∧ (0.75 : ℝ) - 0.25 = 0.5 := by
  rw [cos_pi_div_six, sin_pi_div_six, div_pow, kv3]; norm_num
/-- Preizkus, druga oblika: 1 − 2 sin²30° = 1 − 0,5 = 0,5.
trditev: MAT-SS-3/adicijski-izreki#preizkus-druga
besedilo: »$1 - 2\sin^2 30^\circ = 1 - 0{,}5 = 0{,}5$« -/
theorem preizkus_druga : 2 * sin (π / 6) ^ 2 = 0.5 ∧ 1 - 2 * sin (π / 6) ^ 2 = 1 - 0.5 ∧ (1 : ℝ) - 0.5 = 0.5 := by
  rw [preizkus_prva.2.1]; norm_num
/-- Preizkus, tretja oblika: 2 cos²30° − 1 = 1,5 − 1 = 0,5.
trditev: MAT-SS-3/adicijski-izreki#preizkus-tretja
besedilo: »$2\cos^2 30^\circ - 1 = 1{,}5 - 1 = 0{,}5$« -/
theorem preizkus_tretja : 2 * cos (π / 6) ^ 2 = 1.5 ∧ 2 * cos (π / 6) ^ 2 - 1 = 1.5 - 1 ∧ (1.5 : ℝ) - 1 = 0.5 := by
  rw [preizkus_prva.1]; norm_num
/-- Kot zgodba: višina jagode po zasukih za α in β na torti s polmerom 1, sin(α + β), je sin α cos β + cos α sin β; prispevka
sta sin α · cos β in cos α · sin β.
trditev: MAT-SS-3/adicijski-izreki#zgodba-visina
besedilo: »višina $= \sin\alpha\cos\beta + \cos\alpha\sin\beta$.« -/
theorem zgodba_visina : ∀ α β : ℝ, sin (α + β) = sin α * cos β + cos α * sin β := sinus_vsote

/-! ## Preveri se -/

/-- Preveri se 1: za vse kote velja le cos(α + β) = cos α cos β − sin α sin β; enakosti
sin(α + β) = sin α + sin β, cos(α − β) = cos α cos β − sin α sin β (protiprimer α = β = 90°: cos 0° = 1) in
sin 2α = 2 sin α ne veljajo za vse kote.
trditev: MAT-SS-3/adicijski-izreki#preveri1
besedilo: »$\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$« -/
theorem preveri1 : (∀ α β : ℝ, cos (α + β) = cos α * cos β - sin α * sin β) ∧
    ¬ (∀ α β : ℝ, sin (α + β) = sin α + sin β) ∧
    ¬ (∀ α β : ℝ, cos (α - β) = cos α * cos β - sin α * sin β) ∧
    ¬ (∀ α : ℝ, sin (2 * α) = 2 * sin α) := by
  refine ⟨kosinus_vsote, fun h => pogoste_napake.1 (h _ _), fun h => ?_, fun h => pogoste_napake.2.1 (h _)⟩
  have := h (π / 2) (π / 2)
  rw [sub_self, cos_zero, cos_pi_div_two, sin_pi_div_two] at this; norm_num at this
/-- Preveri se 2: iz sin α = 0,6 in cos α = 0,8 sledi sin 2α = 2·0,6·0,8 = 0,96; napačni odgovori so
2 sin α = 1,2, sin α cos α = 0,48 in cos 2α = 0,64 − 0,36 = 0,28.
trditev: MAT-SS-3/adicijski-izreki#preveri2
besedilo: »$\sin 2\alpha = 2 \cdot 0{,}6 \cdot 0{,}8 = 0{,}96$« -/
theorem preveri2 (α : ℝ) (hs : sin α = 0.6) (hc : cos α = 0.8) :
    sin (2 * α) = 2 * 0.6 * 0.8 ∧ (2 : ℝ) * 0.6 * 0.8 = 0.96 ∧ 2 * sin α = 1.2 ∧ sin α * cos α = 0.48 ∧
    cos (2 * α) = 0.64 - 0.36 ∧ (0.64 : ℝ) - 0.36 = 0.28 := by
  refine ⟨by rw [sinus_dvojnega, hs, hc], by norm_num, by rw [hs]; norm_num, by rw [hs, hc]; norm_num,
    by rw [(kosinus_dvojnega α).1, hs, hc]; norm_num, by norm_num⟩
/-- Predpostavke trditve `preveri2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := preveri2 _ kot3.1 kot3.2
/-- Preveri se 5: točka (10; 0) se zavrti za 45° in 30°, zato je y = 10 sin 75° = 10·(√6 + √2)/4 ≈ 9,66 cm;
napačna odgovora: 10(sin 45° + sin 30°) ≈ 12,07 > 10 (več od razdalje od središča) in
10 sin 15° ≈ 2,59.
trditev: MAT-SS-3/adicijski-izreki#preveri5
besedilo: »Skupni zasuk je $75^\circ$, zato $y = 10\,\text{cm} \cdot \sin 75^\circ = 10\,\text{cm} \cdot \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 9{,}66\,\text{cm}$.« -/
theorem preveri5 : 10 * sin (0 + π / 4 + π / 6) = 10 * ((√6 + √2) / 4) ∧
    (9.655 : ℝ) < 10 * ((√6 + √2) / 4) ∧ 10 * ((√6 + √2) / 4) < 9.665 ∧
    (12.065 : ℝ) < 10 * (sin (π / 4) + sin (π / 6)) ∧ 10 * (sin (π / 4) + sin (π / 6)) < 12.075 ∧
    (10 : ℝ) < 10 * (sin (π / 4) + sin (π / 6)) ∧
    (2.585 : ℝ) < 10 * sin (π / 12) ∧ 10 * sin (π / 12) < 2.595 := by
  have h2 := koren2; have h6 := koren6
  rw [zero_add, tabela_vsota.2.2.2, sin_pi_div_four, sin_pi_div_six, sin15.1]
  refine ⟨rfl, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
/-- Preveri se 1, napačna razlika: pri α = β mora biti cos 0° = 1; s plusom dobimo 1, z minusom ne vedno.
trditev: MAT-SS-3/adicijski-izreki#preveri1-razlika
besedilo: »Pri kosinusu se predznak obrne: pri razliki je plus. Preveri z $\alpha = \beta$: dobiti moraš $\cos 0^\circ = 1$.« -/
theorem preveri1_razlika : (∀ α : ℝ, cos (α - α) = 1 ∧ cos α * cos α + sin α * sin α = 1) ∧
    ∃ α : ℝ, cos α * cos α - sin α * sin α ≠ 1 := by
  refine ⟨fun α => ⟨by rw [sub_self, cos_zero], by rw [← kosinus_razlike, sub_self, cos_zero]⟩, π / 2, ?_⟩
  rw [cos_pi_div_two, sin_pi_div_two]; norm_num
/-- Preveri se 1, razlaga: cos(α + β) = cos α cos β − sin α sin β; cos(30° + 60°) = 0.
trditev: MAT-SS-3/adicijski-izreki#preveri1-razlaga
besedilo: »Pri kosinusu vsote ostaneta skupaj enaki funkciji, med členoma je minus. Preizkus: $\cos(30^\circ + 60^\circ) = 0$.« -/
theorem preveri1_razlaga : (∀ α β : ℝ, cos (α + β) = cos α * cos β - sin α * sin β) ∧ cos (π / 6 + π / 3) = 0 :=
  ⟨kosinus_vsote, napaka_kosinus.2.2.1⟩
/-- Preveri se 2, odgovor 0,28: iz sin α = 0,6 in cos α = 0,8 je to cos 2α = 0,64 − 0,36, sin 2α = 0,96 pa ni 0,28.
trditev: MAT-SS-3/adicijski-izreki#preveri2-kosinus
besedilo: »To je $\cos 2\alpha = 0{,}64 - 0{,}36$, ne sinus dvojnega kota.« -/
theorem preveri2_kosinus (α : ℝ) (hs : sin α = 0.6) (hc : cos α = 0.8) :
    cos (2 * α) = 0.64 - 0.36 ∧ (0.64 : ℝ) - 0.36 = 0.28 ∧ sin (2 * α) = 0.96 ∧ sin (2 * α) ≠ 0.28 := by
  obtain ⟨a, b, -, -, c, d⟩ := preveri2 α hs hc
  exact ⟨c, d, a.trans b, by rw [a]; norm_num⟩
/-- Predpostavki trditve `preveri2_kosinus` se dasta izpolniti. -/
example := preveri2_kosinus _ kot3.1 kot3.2
/-- Preveri se 3, razlaga: cos 75° = cos 45° cos 30° − sin 45° sin 30° = (√6 − √2)/4 ≈ 0,259.
trditev: MAT-SS-3/adicijski-izreki#nina-razlaga
besedilo: »Pri kosinusu vsote je minus: $\cos 75^\circ = \dfrac{\sqrt{6} - \sqrt{2}}{4} \approx 0{,}259$.« -/
theorem nina_razlaga : cos (5 * π / 12) = cos (π / 4) * cos (π / 6) - sin (π / 4) * sin (π / 6) ∧
    cos (5 * π / 12) = (√6 - √2) / 4 ∧ |(√6 - √2) / 4 - 0.259| < 0.0005 := by
  obtain ⟨a, b, c, -⟩ := nina
  exact ⟨by rw [postopek_razstavitev.2.2, cos_add], a, by rw [abs_lt]; constructor <;> linarith⟩
/-- Preveri se 4, »sta enaka«: enakost sin 2α = 2 sin α za ostre kote ne velja nikoli; pravilno je 2 sin α cos α.
trditev: MAT-SS-3/adicijski-izreki#preveri4-enaka
besedilo: »To bi veljalo, če bi bil $\sin 2\alpha = 2\sin\alpha$. Pravilno je $2\sin\alpha\cos\alpha$.« -/
theorem preveri4_enaka : {α ∈ Set.Ioo 0 (π / 2) | sin (2 * α) = 2 * sin α} = ∅ ∧
    ∀ α : ℝ, sin (2 * α) = 2 * sin α * cos α :=
  ⟨Set.eq_empty_of_forall_notMem fun α h => (dvojni_manjsi α h.1.1 h.1.2).ne h.2, sinus_dvojnega⟩
/-- Preveri se 4, »odvisno od kota«: za vsak ostri kot je 0 < cos α < 1 in vedno sin 2α < 2 sin α.
trditev: MAT-SS-3/adicijski-izreki#preveri4-odvisno
besedilo: »Za vse ostre kote velja $0 < \cos\alpha < 1$, zato je odnos vedno enak.« -/
theorem preveri4_odvisno (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) : 0 < cos α ∧ cos α < 1 ∧ sin (2 * α) < 2 * sin α := by
  have h := dvojni_manjsi α h0 h1
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith [pi_pos])
  refine ⟨cos_pos_of_mem_Ioo ⟨by linarith, h1⟩, ?_, h⟩
  rw [sinus_dvojnega] at h; nlinarith
/-- Predpostavki trditve `preveri4_odvisno` se dasta izpolniti (30°). -/
example := preveri4_odvisno (π / 6) (by positivity) (by linarith [pi_pos])
/-- Preveri se 4, razlaga: sin 2α = 2 sin α · cos α in 0 < cos α < 1, zato sin 2α < 2 sin α (ostri kot).
trditev: MAT-SS-3/adicijski-izreki#preveri4-razlaga
besedilo: »$\sin 2\alpha = 2\sin\alpha \cdot \cos\alpha$ in $0 < \cos\alpha < 1$, zato je $\sin 2\alpha < 2\sin\alpha$.« -/
theorem preveri4_razlaga (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) :
    sin (2 * α) = 2 * sin α * cos α ∧ (0 < cos α ∧ cos α < 1) ∧ sin (2 * α) < 2 * sin α :=
  ⟨sinus_dvojnega α, ⟨(preveri4_odvisno α h0 h1).1, (preveri4_odvisno α h0 h1).2.1⟩, (preveri4_odvisno α h0 h1).2.2⟩
/-- Predpostavki trditve `preveri4_razlaga` se dasta izpolniti (30°). -/
example := preveri4_razlaga (π / 6) (by positivity) (by linarith [pi_pos])

end Evklid.Lekcije.MAT_SS_3.AdicijskiIzreki
