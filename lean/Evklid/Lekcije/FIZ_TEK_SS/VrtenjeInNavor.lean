/-
vir: content/lessons/FIZ-TEK-SS/vrtenje-in-navor.md
sha256: dbe6658e1ce1c9fb6981f2f1e7d3f44e5bacc02f2a6a9a720cb7511f4be9e7e9
Model: količine so realna števila v osnovnih enotah SI (m, kg, s, N, N·m, kg·m²); cm je faktor `cm`, stopinje `st x` = x·π/180.
Vrtenje v ravnini: os O in prijemališče P sta točki, sila vektor; navor `nav O P F` = (P − O) × F, pozitiven v nasprotni smeri
urnega kazalca. Ročica (`Rocica P F d`) je najmanjša razdalja od osi (izhodišča) do točke na nosilki P + tF. Togo telo je v ravnovesju, ko
sta vsoti sil in navorov nič (to je predpostavka); `Drog`, `Vzvod`, `Kontrabas` so ti pogoji za naloge. Vztrajnostni moment je vsota m r²
oziroma integral po masi homogenega telesa (`Jobroc`, `Jdisk`, `Jkrogla`, `Jpalica`). M = Jα sledi iz 2. Newtonovega zakona za koščke.
`Kotali`: 2. Newtonov zakon za kotaljenje brez spodrsavanja po klancu. Lepenje: F_l ≤ k_l N_t. Zaokrožene vrednosti so meje na
zapisana mesta.
Ni v Leanu: da pogoja ravnovesja res zadoščata za mirovanje telesa, enota in dogovor o predznaku, opisi (klavir, ključ, mobil
v vetru), izkušnje s tamburinom, risbe, simulaciji, navodila za reševanje.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_TEK_SS.VrtenjeInNavor

open Real

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Navor sile F v prijemališču P okoli osi O. -/
def nav (O P F : ℝ × ℝ) : ℝ := (P.1 - O.1) * F.2 - (P.2 - O.2) * F.1
/-- d je ročica: najmanjša razdalja od osi v izhodišču do točk nosilke P + tF. -/
def Rocica (P F : ℝ × ℝ) (d : ℝ) : Prop :=
  IsLeast {x | ∃ t : ℝ, x = √((P.1 + t * F.1) ^ 2 + (P.2 + t * F.2) ^ 2)} d
/-- Sila z velikostjo F pod kotom p glede na krilce (krilce leži na osi x). -/
noncomputable def sila (F p : ℝ) : ℝ × ℝ := (F * cos p, F * sin p)

/-- pomozno -/
theorem sin30 : sin (st 30) = 1 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]
/-- pomozno -/
theorem sin90 : sin (st 90) = 1 := by rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]

/-- Ročica in navor poševne sile.
pomozno -/
theorem rocica (r F p : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) : Rocica (r, 0) (sila F p) (r * sin p) := by
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 h1
  have hq := sin_sq_add_cos_sq p
  have e : ∀ t : ℝ, (r + t * (F * cos p)) ^ 2 + (0 + t * (F * sin p)) ^ 2 = (r * sin p) ^ 2 + (t * F + r * cos p) ^ 2 := fun t => by
    linear_combination (t ^ 2 * F ^ 2 - r ^ 2) * hq
  constructor
  · refine ⟨-(r * cos p) / F, ?_⟩
    simp only [sila]
    rw [e, div_mul_cancel₀ _ hF.ne', neg_add_cancel, zero_pow two_ne_zero, add_zero, Real.sqrt_sq (by positivity)]
  · rintro _ ⟨t, rfl⟩
    simp only [sila]
    rw [e]
    exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg (t * F + r * cos p)])

/-- Ročica vodoravne sile je navpična razdalja.
pomozno -/
theorem rocica_vod (x y f : ℝ) (hf : f ≠ 0) (hy : 0 ≤ y) : Rocica (x, y) (f, 0) y := by
  constructor
  · refine ⟨-x / f, ?_⟩
    simp only []
    rw [div_mul_cancel₀ _ hf, add_neg_cancel, mul_zero, add_zero, zero_pow two_ne_zero, zero_add, Real.sqrt_sq hy]
  · rintro _ ⟨t, rfl⟩
    exact Real.le_sqrt_of_sq_le (by simp only [mul_zero, add_zero]; nlinarith [sq_nonneg (x + t * f)])

/-- Ročica navpične sile je vodoravna razdalja.
pomozno -/
theorem rocica_navp (x y f : ℝ) (hf : f ≠ 0) (hx : 0 ≤ x) : Rocica (x, y) (0, f) x := by
  constructor
  · refine ⟨-y / f, ?_⟩
    simp only []
    rw [div_mul_cancel₀ _ hf, add_neg_cancel, mul_zero, add_zero, zero_pow two_ne_zero, add_zero, Real.sqrt_sq hx]
  · rintro _ ⟨t, rfl⟩
    exact Real.le_sqrt_of_sq_le (by simp only [mul_zero, add_zero]; nlinarith [sq_nonneg (y + t * f)])

/-- pomozno -/
theorem nav_sila (r F p : ℝ) : nav (0, 0) (r, 0) (sila F p) = r * F * sin p := by simp only [nav, sila]; ring

/-! ## Razlaga 1 in 2: navor in ročica -/

/-- Razlaga 1: sila F pravokotno na palico na razdalji d; d je tudi ročica.
trditev: FIZ-TEK-SS/vrtenje-in-navor#navor
besedilo: »$$M = d \cdot F$$« -/
theorem navor (d F : ℝ) (hd : 0 ≤ d) (hF : F ≠ 0) : nav (0, 0) (d, 0) (0, F) = d * F ∧ Rocica (d, 0) (0, F) d :=
  ⟨by simp only [nav]; ring, rocica_navp d 0 F hF hd⟩

example := navor 2 3 (by norm_num) (by norm_num)

/-- Razlaga 2: ročica sile pod kotom φ (0 ≤ φ ≤ π) je najmanjša razdalja od osi do nosilke, r sin φ.
trditev: FIZ-TEK-SS/vrtenje-in-navor#rocica-sin
besedilo: »Iz pravokotnega trikotnika na risbi odčitaš $d = r \sin\varphi$. Tu je $r$ razdalja od osi do prijemališča, $\varphi$ pa kot med krilcem in silo.« -/
theorem rocica_sin (r F p : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) :
    Rocica (r, 0) (sila F p) (r * sin p) := rocica r F p hr hF h0 h1

example := rocica_sin 1 2 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Razlaga 2: navor poševne sile; enak je ročica krat sila.
trditev: FIZ-TEK-SS/vrtenje-in-navor#navor-sin
besedilo: »$$M = r F \sin\varphi$$« -/
theorem navor_sin (r F p : ℝ) : nav (0, 0) (r, 0) (sila F p) = r * F * sin p := nav_sila r F p

/-- Razlaga 2: pri 90° je ročica r, pri 30° polovica in navor polovica navora pri 90°.
trditev: FIZ-TEK-SS/vrtenje-in-navor#pravi-kot
besedilo: »Pri $\varphi = 90^\circ$ je ročica kar $r$. Pri $\varphi = 30^\circ$ je ročica pol manjša in navor tudi.« -/
theorem pravi_kot (r F : ℝ) (hr : 0 ≤ r) (hF : 0 < F) : Rocica (r, 0) (sila F (st 90)) r ∧
    Rocica (r, 0) (sila F (st 30)) (r / 2) ∧ nav (0, 0) (r, 0) (sila F (st 30)) = nav (0, 0) (r, 0) (sila F (st 90)) / 2 := by
  have hp := pi_pos
  have a := rocica r F (st 90) hr hF (by unfold st; positivity) (by unfold st; linarith)
  have b := rocica r F (st 30) hr hF (by unfold st; positivity) (by unfold st; linarith)
  rw [sin90, mul_one] at a
  rw [sin30, mul_one_div] at b
  exact ⟨a, b, by rw [nav_sila, nav_sila, sin30, sin90]; ring⟩

example := pravi_kot 1 2 (by norm_num) (by norm_num)

/-- Premisli po razlagi 2: sila proti osi (−F, 0) v točki (r, 0): ročica 0 in navor 0.
trditev: FIZ-TEK-SS/vrtenje-in-navor#proti-osi
besedilo: »Nosilka sile gre skozi os, zato je ročica $d = 0$ (tudi $\sin 0^\circ = 0$)« -/
theorem proti_osi (r F : ℝ) (hF : 0 < F) : (∃ t : ℝ, (r + t * -F, 0 + t * 0) = ((0, 0) : ℝ × ℝ)) ∧
    Rocica (r, 0) (-F, 0) 0 ∧ nav (0, 0) (r, 0) (-F, 0) = 0 ∧ sin (st 0) = 0 := by
  refine ⟨⟨r / F, ?_⟩, rocica_vod r 0 (-F) (by linarith) le_rfl, by simp [nav], by simp [st]⟩
  rw [Prod.mk.injEq]; constructor
  · field_simp; ring
  · ring

example := proti_osi 1 2 (by norm_num)

/-! ## Razlaga 3: par sil in ravnovesje -/

/-- Razlaga 3: sili F v P in −F v Q imata vsoto nič; navor para je okoli vsake osi O isti, neničeln natanko tedaj, ko nosilki nista
isti (Q − P ni vzporeden s F).
trditev: FIZ-TEK-SS/vrtenje-in-navor#par-sil
besedilo: »Vsota sil je nič, ključ se pa vseeno zavrti. Dve enako veliki nasprotni sili na različnih nosilkah imenujemo **par sil**. Par sil telesa ne premakne, a ga zavrti.« -/
theorem par_sil (P Q F : ℝ × ℝ) (h : (P.1 - Q.1) * F.2 - (P.2 - Q.2) * F.1 ≠ 0) : F + -F = 0 ∧
    ∀ O, nav O P F + nav O Q (-F) = (P.1 - Q.1) * F.2 - (P.2 - Q.2) * F.1 ∧ nav O P F + nav O Q (-F) ≠ 0 := by
  have e : ∀ O, nav O P F + nav O Q (-F) = (P.1 - Q.1) * F.2 - (P.2 - Q.2) * F.1 := fun O => by
    simp only [nav, Prod.fst_neg, Prod.snd_neg]; ring
  exact ⟨add_neg_cancel F, fun O => ⟨e O, by rw [e]; exact h⟩⟩

example := par_sil (1, 0) (-1, 0) (0, 5) (by norm_num)

/-- Navor okoli druge osi pri vsoti sil nič.
pomozno -/
theorem druga_os {ι : Type} (s : Finset ι) (P F : ι → ℝ × ℝ) (h1 : ∑ i ∈ s, (F i).1 = 0) (h2 : ∑ i ∈ s, (F i).2 = 0)
    (O O' : ℝ × ℝ) : ∑ i ∈ s, nav O (P i) (F i) = ∑ i ∈ s, nav O' (P i) (F i) := by
  rw [← sub_eq_zero, ← Finset.sum_sub_distrib]
  calc _ = ∑ i ∈ s, ((O'.1 - O.1) * (F i).2 - (O'.2 - O.2) * (F i).1) :=
        Finset.sum_congr rfl fun i _ => by simp only [nav]; ring
    _ = 0 := by rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, h1, h2]; ring

/-- Razlaga 3: če je vsota sil nič, je vsota navorov nič okoli ene osi natanko tedaj, ko je nič okoli katerekoli.
trditev: FIZ-TEK-SS/vrtenje-in-navor#katerakoli-os
besedilo: »vsota vseh navorov okoli katerekoli osi je nič (telo se ne zavrti).« -/
theorem katerakoli_os {ι : Type} (s : Finset ι) (P F : ι → ℝ × ℝ) (h1 : ∑ i ∈ s, (F i).1 = 0)
    (h2 : ∑ i ∈ s, (F i).2 = 0) (O : ℝ × ℝ) : ∑ i ∈ s, nav O (P i) (F i) = 0 ↔ ∀ O', ∑ i ∈ s, nav O' (P i) (F i) = 0 :=
  ⟨fun h O' => by rw [druga_os s P F h1 h2 O' O, h], fun h => h O⟩

example := katerakoli_os (Finset.univ : Finset (Fin 2)) (fun _ => (1, 2)) (fun i => if i = 0 then (1, 1) else (-1, -1))
  (by simp) (by simp) (0, 0)

/-- Razlaga 3: sila v osi nima navora.
trditev: FIZ-TEK-SS/vrtenje-in-navor#os-skozi-silo
besedilo: »Izberi jo skozi prijemališče sile, ki je ne poznaš in je tudi ne iščeš: ta sila potem nima navora in izpade iz enačbe« -/
theorem os_skozi_silo (O F : ℝ × ℝ) : nav O O F = 0 := by simp [nav]

/-- Vzvod: na lahki palici na razdaljah a levo in b desno od osi visita masi m₁ in m₂; vsota navorov je nič. -/
def Vzvod (g m₁ a m₂ b : ℝ) : Prop := nav (0, 0) (-a, 0) (0, -(m₁ * g)) + nav (0, 0) (b, 0) (0, -(m₂ * g)) = 0

/-- pomozno -/
theorem vzvod (g m₁ a m₂ b : ℝ) (hg : 0 < g) : Vzvod g m₁ a m₂ b ↔ m₁ * a = m₂ * b := by
  rw [Vzvod, show nav (0, 0) (-a, 0) (0, -(m₁ * g)) + nav (0, 0) (b, 0) (0, -(m₂ * g)) = (m₁ * a - m₂ * b) * g by
    simp only [nav]; ring, mul_eq_zero, sub_eq_zero]
  simp [hg.ne']

/-- Razlaga 3 (simulacija): ravnovesje natanko tedaj, ko sta F₁r₁ in F₂r₂ enaka; 4 kg na razdalji 2 uravnovesi 2 kg na razdalji 4.
trditev: FIZ-TEK-SS/vrtenje-in-navor#vzvod-simulacija
besedilo: »v ravnovesju sta produkta $F_1 r_1$ in $F_2 r_2$ enaka.« -/
theorem vzvod_simulacija (g m₁ r₁ m₂ r₂ : ℝ) (hg : 0 < g) : (Vzvod g m₁ r₁ m₂ r₂ ↔ m₁ * g * r₁ = m₂ * g * r₂) ∧
    ∀ r, Vzvod g 4 2 2 r ↔ r = 4 := by
  refine ⟨?_, fun r => ?_⟩
  · rw [vzvod _ _ _ _ _ hg, mul_right_comm, mul_right_comm m₂, mul_left_inj' hg.ne']
  · rw [vzvod _ _ _ _ _ hg]; constructor <;> intro h <;> linarith

example := vzvod_simulacija 10 1 2 2 1 (by norm_num)

/-! ## Razlaga 4: vztrajnostni moment -/

/-- Navor na koščke: vsak košček m i na razdalji r i ima pospešek r i · α, silo m i r i α in navor r i krat to.
pomozno -/
theorem mja {ι : Type} (s : Finset ι) (m r F : ι → ℝ) (al M : ℝ) (hN : ∀ i ∈ s, F i = m i * (r i * al))
    (hM : M = ∑ i ∈ s, r i * F i) : M = (∑ i ∈ s, m i * r i ^ 2) * al := by
  rw [hM, Finset.sum_mul]; exact Finset.sum_congr rfl fun i hi => by rw [hN i hi]; ring

/-- pomozno -/
theorem wvrt {ι : Type} (s : Finset ι) (m r v : ι → ℝ) (w : ℝ) (hv : ∀ i ∈ s, v i = w * r i) :
    ∑ i ∈ s, 1 / 2 * m i * v i ^ 2 = 1 / 2 * (∑ i ∈ s, m i * r i ^ 2) * w ^ 2 := by
  rw [Finset.mul_sum, Finset.sum_mul]; exact Finset.sum_congr rfl fun i hi => by rw [hv i hi]; ring

/-- pomozno -/
theorem j_enolicen {ι : Type} (s : Finset ι) (m r : ι → ℝ) (J : ℝ) :
    (∀ al : ℝ, ∑ i ∈ s, r i * (m i * (r i * al)) = J * al) ↔ J = ∑ i ∈ s, m i * r i ^ 2 := by
  have e : ∀ al : ℝ, ∑ i ∈ s, r i * (m i * (r i * al)) = (∑ i ∈ s, m i * r i ^ 2) * al := fun al =>
    mja s m r _ al _ (fun _ _ => rfl) rfl
  constructor
  · intro h; have := h 1; rw [e, mul_one, mul_one] at this; exact this.symm
  · rintro rfl al; exact e al

/-- Razlaga 4: edini J, pri katerem je navor sil na koščke (2. Newtonov zakon, pospešek koščka r_i α) za vsak α enak Jα, je Σ m_i r_i².
trditev: FIZ-TEK-SS/vrtenje-in-navor#vztrajnostni-moment
besedilo: »$$J = \sum m_i r_i^2$$« -/
theorem vztrajnostni_moment {ι : Type} (s : Finset ι) (m r : ι → ℝ) (J : ℝ) :
    (∀ al : ℝ, ∑ i ∈ s, r i * (m i * (r i * al)) = J * al) ↔ J = ∑ i ∈ s, m i * r i ^ 2 := j_enolicen s m r J

/-- Obroč: masa m enakomerno po kotu, vsa na razdalji r. -/
noncomputable def Jobroc (m r : ℝ) : ℝ := ∫ _φ in (0 : ℝ)..2 * π, m / (2 * π) * r ^ 2
/-- Poln valj ali disk: kolobar s polmerom x in površino 2πx dx. -/
noncomputable def Jdisk (m r : ℝ) : ℝ := ∫ x in (0 : ℝ)..r, m / (π * r ^ 2) * (2 * π * x) * x ^ 2
/-- Polna krogla: rezina na višini z je disk s kvadratom polmera r² − z². -/
noncomputable def Jkrogla (m r : ℝ) : ℝ :=
  ∫ z in -r..r, m / (4 / 3 * π * r ^ 3) * (π * (r ^ 2 - z ^ 2)) * (r ^ 2 - z ^ 2) / 2
/-- Tanka palica dolžine L okoli sredine. -/
noncomputable def Jpalica (m L : ℝ) : ℝ := ∫ x in -(L / 2)..L / 2, m / L * x ^ 2

/-- pomozno -/
theorem jobroc (m r : ℝ) : Jobroc m r = m * r ^ 2 := by
  have hp := pi_pos
  rw [Jobroc, intervalIntegral.integral_const]
  simp only [sub_zero, smul_eq_mul]
  field_simp

/-- pomozno -/
theorem jdisk (m r : ℝ) (hr : 0 < r) : Jdisk m r = 1 / 2 * m * r ^ 2 := by
  have hp := pi_pos
  have e : (fun x : ℝ => m / (π * r ^ 2) * (2 * π * x) * x ^ 2) = fun x => 2 * m / r ^ 2 * x ^ 3 := by
    funext x; field_simp
  rw [Jdisk, e, intervalIntegral.integral_const_mul, integral_pow]
  norm_num
  field_simp
  ring

/-- pomozno -/
theorem jkrogla (m r : ℝ) (hr : 0 < r) : Jkrogla m r = 2 / 5 * m * r ^ 2 := by
  have hp := pi_pos
  have e : (fun z : ℝ => m / (4 / 3 * π * r ^ 3) * (π * (r ^ 2 - z ^ 2)) * (r ^ 2 - z ^ 2) / 2) =
      fun z => 3 * m / (8 * r ^ 3) * (r ^ 4 - 2 * r ^ 2 * z ^ 2 + z ^ 4) := by
    funext z; field_simp; ring
  rw [Jkrogla, e, intervalIntegral.integral_const_mul, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_pow, integral_pow]
  simp only [smul_eq_mul]
  norm_num
  field_simp
  ring

/-- pomozno -/
theorem jpalica (m L : ℝ) (hL : 0 < L) : Jpalica m L = 1 / 12 * m * L ^ 2 := by
  rw [Jpalica, intervalIntegral.integral_const_mul, integral_pow]
  norm_num
  field_simp
  ring

/-- Razlaga 4, preglednica: obroč.
trditev: FIZ-TEK-SS/vrtenje-in-navor#j-obroc
besedilo: »| tanek obroč | $m r^2$ |« -/
theorem j_obroc (m r : ℝ) : Jobroc m r = m * r ^ 2 := jobroc m r

/-- Razlaga 4, preglednica: poln valj ali disk (integral po kolobarjih).
trditev: FIZ-TEK-SS/vrtenje-in-navor#j-disk
besedilo: »| poln valj ali disk | $\frac{1}{2} m r^2$ |« -/
theorem j_disk (m r : ℝ) (hr : 0 < r) : Jdisk m r = 1 / 2 * m * r ^ 2 := jdisk m r hr

example := j_disk 2 1 (by norm_num)

/-- Razlaga 4, preglednica: polna krogla (integral po rezinah).
trditev: FIZ-TEK-SS/vrtenje-in-navor#j-krogla
besedilo: »| polna krogla | $\frac{2}{5} m r^2$ |« -/
theorem j_krogla (m r : ℝ) (hr : 0 < r) : Jkrogla m r = 2 / 5 * m * r ^ 2 := jkrogla m r hr

example := j_krogla 2 1 (by norm_num)

/-- Razlaga 4, preglednica: palica okoli sredine.
trditev: FIZ-TEK-SS/vrtenje-in-navor#j-palica
besedilo: »| tanka palica dolžine $L$ | $\frac{1}{12} m L^2$ |« -/
theorem j_palica (m L : ℝ) (hL : 0 < L) : Jpalica m L = 1 / 12 * m * L ^ 2 := jpalica m L hL

example := j_palica 2 1 (by norm_num)

/-- Razlaga 4, preglednica: iz F = ma za vsak košček (a = r α) sledi za celo telo M = Jα z J = Σ m r².
trditev: FIZ-TEK-SS/vrtenje-in-navor#premo-in-vrtenje
besedilo: »| $F = m a$ | $M = J \alpha$ |« -/
theorem premo_in_vrtenje {ι : Type} (s : Finset ι) (m r F a : ι → ℝ) (al M J : ℝ) (ha : ∀ i ∈ s, a i = r i * al)
    (hN : ∀ i ∈ s, F i = m i * a i) (hM : M = ∑ i ∈ s, r i * F i) (hJ : J = ∑ i ∈ s, m i * r i ^ 2) : M = J * al := by
  rw [hJ]; exact mja s m r F al M (fun i hi => by rw [hN i hi, ha i hi]) hM

example := premo_in_vrtenje {0} (fun _ : ℕ => 2) (fun _ => 3) (fun _ => 24) (fun _ => 12) 4 72 18 (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: 2. Newtonov zakon za vrtenje (koščki m i na razdaljah r i s skupnim kotnim pospeškom α).
trditev: FIZ-TEK-SS/vrtenje-in-navor#newton-vrtenje
besedilo: »$$M = J \alpha$$« -/
theorem newton_vrtenje {ι : Type} (s : Finset ι) (m r F : ι → ℝ) (al M J : ℝ) (hN : ∀ i ∈ s, F i = m i * (r i * al))
    (hM : M = ∑ i ∈ s, r i * F i) (hJ : J = ∑ i ∈ s, m i * r i ^ 2) : M = J * al := by rw [hJ]; exact mja s m r F al M hN hM

example := newton_vrtenje {0} (fun _ : ℕ => 2) (fun _ => 3) (fun _ => 24) 4 72 18 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: kinetična energija koščkov s hitrostmi ω r i.
trditev: FIZ-TEK-SS/vrtenje-in-navor#energija-vrtenja
besedilo: »$$W_{vrt} = \frac{1}{2} J \omega^2$$« -/
theorem energija_vrtenja {ι : Type} (s : Finset ι) (m r v : ι → ℝ) (w J : ℝ) (hv : ∀ i ∈ s, v i = w * r i)
    (hJ : J = ∑ i ∈ s, m i * r i ^ 2) : ∑ i ∈ s, 1 / 2 * m i * v i ^ 2 = 1 / 2 * J * w ^ 2 := by rw [hJ]; exact wvrt s m r v w hv

example := energija_vrtenja {0} (fun _ : ℕ => 2) (fun _ => 3) (fun _ => 12) 4 18 (by norm_num) (by norm_num)

/-- Razlaga 4: brez spodrsavanja je pot središča enaka odvitemu loku, x(t) = r·φ(t); odvod da v = ωr.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kotaljenje
besedilo: »Telo, ki se kotali brez spodrsavanja, se hkrati premika in vrti. Pri tem sta hitrost njegovega središča in kotna hitrost povezani: $v = \omega r$.« -/
theorem kotaljenje (r v w t : ℝ) (x p : ℝ → ℝ) (h : ∀ t, x t = r * p t) (hv : HasDerivAt x v t) (hw : HasDerivAt p w t) :
    v = w * r := by
  obtain rfl : x = fun t => r * p t := funext h
  rw [hv.unique (hw.const_mul r)]; ring

example := kotaljenje 2 6 3 0 (fun t => 2 * (3 * t)) (fun t => 3 * t) (fun _ => rfl)
  (((hasDerivAt_id' 0).const_mul 3).const_mul 2 |>.congr_deriv (by norm_num))
  ((hasDerivAt_id' 0).const_mul 3 |>.congr_deriv (by norm_num))

/-- Kotaljenje z višine h iz mirovanja: energija m g h = m v²/2 + J ω²/2, v = ωr.
pomozno -/
theorem hitrost_dno (m r J g h v w : ℝ) (hm : 0 < m) (hr : 0 < r) (hJ : 0 ≤ J) (hv : v = w * r)
    (E : m * g * h = 1 / 2 * m * v ^ 2 + 1 / 2 * J * w ^ 2) : v ^ 2 = 2 * g * h / (1 + J / (m * r ^ 2)) := by
  have : 0 < m * r ^ 2 := by positivity
  rw [eq_div_iff (by positivity), hv]
  field_simp
  rw [hv] at E; linarith

/-- Premisli po razlagi 4: obroč in krogla iste mase in polmera z iste višine: J/(m r²) je 1 proti 2/5; v vrtenje gre polovica
energije proti 2/7; hitrost obroča na dnu je manjša; hitrosti sta neodvisni od m in r.
trditev: FIZ-TEK-SS/vrtenje-in-navor#obroc-zadnji
besedilo: »Pri kotaljenju se potencialna energija razdeli na energijo premega gibanja in energijo vrtenja. Obroč ima vso maso na robu, zato je njegov $J$ glede na $m r^2$ največji ($1$ proti $\frac{2}{5}$ pri krogli). Večji del energije gre v vrtenje, za premo gibanje ostane manj in obroč je počasnejši. Masa in polmer se pri tem pokrajšata.« -/
theorem obroc_zadnji (m r g h v₁ w₁ v₂ w₂ : ℝ) (hm : 0 < m) (hr : 0 < r) (hg : 0 < g) (hh : 0 < h) (h1 : v₁ = w₁ * r)
    (h2 : v₂ = w₂ * r) (p2 : 0 < v₂) (E1 : m * g * h = 1 / 2 * m * v₁ ^ 2 + 1 / 2 * Jobroc m r * w₁ ^ 2)
    (E2 : m * g * h = 1 / 2 * m * v₂ ^ 2 + 1 / 2 * Jkrogla m r * w₂ ^ 2) :
    Jobroc m r / (m * r ^ 2) = 1 ∧ Jkrogla m r / (m * r ^ 2) = 2 / 5 ∧
      1 / 2 * Jobroc m r * w₁ ^ 2 = 1 / 2 * (m * g * h) ∧ 1 / 2 * Jkrogla m r * w₂ ^ 2 = 2 / 7 * (m * g * h) ∧
      v₁ < v₂ ∧ v₁ ^ 2 = g * h ∧ v₂ ^ 2 = 10 / 7 * (g * h) := by
  have e1 := hitrost_dno m r _ g h v₁ w₁ hm hr (by rw [jobroc]; positivity) h1 E1
  have e2 := hitrost_dno m r _ g h v₂ w₂ hm hr (by rw [jkrogla m r hr]; positivity) h2 E2
  have b1 : Jobroc m r / (m * r ^ 2) = 1 := by rw [jobroc]; field_simp
  have b2 : Jkrogla m r / (m * r ^ 2) = 2 / 5 := by rw [jkrogla m r hr]; field_simp
  rw [b1] at e1; rw [b2] at e2
  have f1 : v₁ ^ 2 = g * h := by rw [e1]; ring
  have f2 : v₂ ^ 2 = 10 / 7 * (g * h) := by rw [e2]; ring
  have hgh : 0 < g * h := by positivity
  refine ⟨b1, b2, ?_, ?_, ?_, f1, f2⟩
  · rw [f1] at E1; linarith
  · rw [f2] at E2; linarith
  · refine lt_of_pow_lt_pow_left₀ 2 p2.le ?_
    rw [f1, f2]; linarith

example := obroc_zadnji 1 1 10 0.7 (√7) (√7) (√10) (√10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring) (by ring)
  (by positivity) (by rw [jobroc, Real.sq_sqrt (by norm_num)]; norm_num)
  (by rw [jkrogla 1 1 one_pos, Real.sq_sqrt (by norm_num)]; norm_num)

/-! ## Primer 1 -/

/-- Primer 1, obrazec.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer1-obrazec
besedilo: »$M = r F \sin\varphi$« -/
theorem primer1_obrazec (r F p : ℝ) : nav (0, 0) (r, 0) (sila F p) = r * F * sin p := nav_sila r F p

/-- Primer 1, korak 1.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer1-metri
besedilo: »Pretvorimo v metre: $r = 0{,}030\,\mathrm{m}$.« -/
theorem primer1_metri : 3.0 * cm = 0.030 := by norm_num [cm]

/-- Primer 1, korak 2.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer1-pravi
besedilo: »Pri pravem kotu je $\sin 90^\circ = 1$, ročica je cel $r$: $M_1 = 0{,}030\,\mathrm{m} \cdot 12\,\mathrm{N} = 0{,}36\,\mathrm{N\,m}$.« -/
theorem primer1_pravi : sin (st 90) = 1 ∧ Rocica (3.0 * cm, 0) (sila 12 (st 90)) (3.0 * cm) ∧
    nav (0, 0) (3.0 * cm, 0) (sila 12 (st 90)) = 0.030 * 12 ∧ (0.030 * 12 : ℝ) = 0.36 := by
  refine ⟨sin90, (pravi_kot (3.0 * cm) 12 (by norm_num [cm]) (by norm_num)).1, ?_, by norm_num⟩
  rw [nav_sila, sin90, cm]; norm_num

/-- Primer 1, korak 3.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer1-posevno
besedilo: »Pri $30^\circ$ je $\sin 30^\circ = 0{,}5$, zato se ročica prepolovi: $M_2 = 0{,}36\,\mathrm{N\,m} \cdot 0{,}5 = 0{,}18\,\mathrm{N\,m}$.« -/
theorem primer1_posevno : sin (st 30) = 0.5 ∧ Rocica (3.0 * cm, 0) (sila 12 (st 30)) (3.0 * cm / 2) ∧
    nav (0, 0) (3.0 * cm, 0) (sila 12 (st 30)) = 0.36 * 0.5 ∧ (0.36 * 0.5 : ℝ) = 0.18 := by
  refine ⟨by rw [sin30]; norm_num, (pravi_kot (3.0 * cm) 12 (by norm_num [cm]) (by norm_num)).2.1, ?_, by norm_num⟩
  rw [nav_sila, sin30, cm]; norm_num

/-- Primer 1, odgovor.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer1-odgovor
besedilo: »pravokotni potisk da navor $0{,}36\,\mathrm{N\,m}$, poševni pod $30^\circ$ le $0{,}18\,\mathrm{N\,m}$.« -/
theorem primer1_odgovor : nav (0, 0) (3.0 * cm, 0) (sila 12 (st 90)) = 0.36 ∧
    nav (0, 0) (3.0 * cm, 0) (sila 12 (st 30)) = 0.18 := by
  rw [nav_sila, nav_sila, sin90, sin30, cm]; norm_num

/-! ## Primer 2: gong na drogu -/

/-- Drog dolžine L z maso m₂ na stojalih pri 0 in L, gong m₁ pri x₁: vsota sil in vsota navorov okoli levega krajišča sta nič. -/
structure Drog (m₁ m₂ L x₁ g FL FD : ℝ) : Prop where
  sile : FL + FD + -(m₁ * g) + -(m₂ * g) = 0
  navori : nav (0, 0) (0, 0) (0, FL) + nav (0, 0) (L, 0) (0, FD) + nav (0, 0) (x₁, 0) (0, -(m₁ * g)) +
    nav (0, 0) (L / 2, 0) (0, -(m₂ * g)) = 0

/-- pomozno -/
theorem drog (m₁ m₂ L x₁ g FL FD : ℝ) :
    Drog m₁ m₂ L x₁ g FL FD ↔ FD * L = m₁ * g * x₁ + m₂ * g * (L / 2) ∧ FL = (m₁ + m₂) * g - FD := by
  constructor
  · rintro ⟨h1, h2⟩
    simp only [nav] at h2
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    refine ⟨by rw [h2]; ring, ?_⟩
    simp only [nav]; linarith

/-- Navori okoli desnega krajišča.
pomozno -/
theorem drog_desno {m₁ m₂ L x₁ g FL FD : ℝ} (h : Drog m₁ m₂ L x₁ g FL FD) :
    FL * L = m₁ * g * (L - x₁) + m₂ * g * (L / 2) := by
  obtain ⟨h1, h2⟩ := (drog _ _ _ _ _ _ _).1 h
  rw [h2]; linarith

/-- Primer 2, obrazec iz vsote navorov okoli levega krajišča.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-navori
besedilo: »Navori okoli levega krajišča: $F_D L = m_1 g\,x_1 + m_2 g\,\dfrac{L}{2}$« -/
theorem primer2_navori (m₁ m₂ L x₁ g FL FD : ℝ) (h : Drog m₁ m₂ L x₁ g FL FD) :
    FD * L = m₁ * g * x₁ + m₂ * g * (L / 2) := ((drog _ _ _ _ _ _ _).1 h).1

example := primer2_navori 9.0 3.0 1.20 0.30 9.81 80.9325 36.7875 ((drog _ _ _ _ _ _ _).2 (by norm_num))

/-- Primer 2, obrazec iz vsote sil.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-sile
besedilo: »Sile: $F_L = (m_1 + m_2) g - F_D$« -/
theorem primer2_sile (m₁ m₂ L x₁ g FL FD : ℝ) (h : Drog m₁ m₂ L x₁ g FL FD) : FL = (m₁ + m₂) * g - FD :=
  ((drog _ _ _ _ _ _ _).1 h).2

example := primer2_sile 9.0 3.0 1.20 0.30 9.81 80.9325 36.7875 ((drog _ _ _ _ _ _ _).2 (by norm_num))

/-- Navor teže homogenega droga je enak navoru cele teže v sredini.
pomozno -/
theorem tezisce (m g L : ℝ) (hL : 0 < L) :
    ∫ x in (0 : ℝ)..L, nav (0, 0) (x, 0) (0, -(m / L * g)) = nav (0, 0) (L / 2, 0) (0, -(m * g)) := by
  have e : (fun x : ℝ => nav (0, 0) (x, 0) (0, -(m / L * g))) = fun x => -(m / L * g) * x := by
    funext x; simp only [nav]; ring
  rw [e, intervalIntegral.integral_const_mul, integral_id]
  simp only [nav]; field_simp; ring

/-- Primer 2, korak 1: teži; navor droga je tak, kot da vsa teža deluje na sredini, 0,60 m od levega krajišča.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-tezi
besedilo: »Teži: gong $m_1 g = 9{,}0 \cdot 9{,}81 = 88{,}29\,\mathrm{N}$, drog $m_2 g = 3{,}0 \cdot 9{,}81 = 29{,}43\,\mathrm{N}$ v težišču na sredini, $0{,}60\,\mathrm{m}$ od levega krajišča.« -/
theorem primer2_tezi : (9.0 * 9.81 : ℝ) = 88.29 ∧ (3.0 * 9.81 : ℝ) = 29.43 ∧ (1.20 / 2 : ℝ) = 0.60 ∧
    ∫ x in (0 : ℝ)..1.20, nav (0, 0) (x, 0) (0, -(3.0 / 1.20 * 9.81)) = nav (0, 0) (1.20 / 2, 0) (0, -(3.0 * 9.81)) :=
  ⟨by norm_num, by norm_num, by norm_num, tezisce 3.0 9.81 1.20 (by norm_num)⟩

/-- Primer 2, korak 3: velikosti navorov (na stotinko) in vsota.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-navora
besedilo: »Navora tež: $88{,}29 \cdot 0{,}30 \approx 26{,}49\,\mathrm{N\,m}$ in $29{,}43 \cdot 0{,}60 \approx 17{,}66\,\mathrm{N\,m}$, skupaj $26{,}49 + 17{,}66 = 44{,}15\,\mathrm{N\,m}$.« -/
theorem primer2_navora : nav (0, 0) (0.30, 0) (0, -88.29) = -(88.29 * 0.30) ∧ |(88.29 * 0.30 : ℝ) - 26.49| < 0.005 ∧
    nav (0, 0) (0.60, 0) (0, -29.43) = -(29.43 * 0.60) ∧ |(29.43 * 0.60 : ℝ) - 17.66| < 0.005 ∧
    (26.49 + 17.66 : ℝ) = 44.15 ∧ |(88.29 * 0.30 + 29.43 * 0.60 : ℝ) - 44.15| ≤ 0.005 := by
  simp only [nav, abs_lt, abs_le]; norm_num

/-- pomozno -/
theorem gong (FL FD : ℝ) : Drog 9.0 3.0 1.20 0.30 9.81 FL FD ↔ FL = 80.9325 ∧ FD = 36.7875 := by
  rw [drog]
  constructor
  · rintro ⟨h1, h2⟩
    have : FD = 36.7875 := by linarith
    exact ⟨by rw [h2, this]; norm_num, this⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 2, korak 4.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-desna
besedilo: »Navor $F_D$ mora biti enako velik: $F_D = \dfrac{44{,}15\,\mathrm{N\,m}}{1{,}20\,\mathrm{m}} \approx 36{,}8\,\mathrm{N}$.« -/
theorem primer2_desna (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.30 9.81 FL FD) :
    FD * 1.20 = 88.29 * 0.30 + 29.43 * 0.60 ∧ |(44.15 / 1.20 : ℝ) - 36.8| < 0.05 ∧ |FD - 36.8| < 0.05 := by
  rw [((gong FL FD).1 h).2]; simp only [abs_lt]; norm_num

example := primer2_desna _ _ ((gong _ _).2 ⟨rfl, rfl⟩)

/-- Primer 2, korak 5.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-leva
besedilo: »Vsota sil je nič: $F_L = 117{,}72\,\mathrm{N} - 36{,}79\,\mathrm{N} \approx 80{,}9\,\mathrm{N}$.« -/
theorem primer2_leva (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.30 9.81 FL FD) : FL = 117.72 - FD ∧ |FD - 36.79| < 0.005 ∧
    |(117.72 - 36.79 : ℝ) - 80.9| < 0.05 ∧ |FL - 80.9| < 0.05 := by
  rw [((gong FL FD).1 h).2, ((gong FL FD).1 h).1]; simp only [abs_lt]; norm_num

example := primer2_leva _ _ ((gong _ _).2 ⟨rfl, rfl⟩)

/-- Primer 2, korak 6: navori okoli desnega krajišča.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-preverba
besedilo: »Preverba z osjo v desnem krajišču: $F_L = \dfrac{88{,}29 \cdot 0{,}90 + 29{,}43 \cdot 0{,}60}{1{,}20} \approx 80{,}9\,\mathrm{N}$. Se ujema.« -/
theorem primer2_preverba (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.30 9.81 FL FD) :
    FL = (88.29 * 0.90 + 29.43 * 0.60) / 1.20 ∧ |FL - 80.9| < 0.05 := by
  have e := drog_desno h
  have e1 : FL = (88.29 * 0.90 + 29.43 * 0.60) / 1.20 := by rw [eq_div_iff (by norm_num)]; norm_num at e ⊢; linarith
  exact ⟨e1, by rw [e1, abs_lt]; norm_num⟩

example := primer2_preverba _ _ ((gong _ _).2 ⟨rfl, rfl⟩)

/-- Primer 2, odgovor: levo nosi več natanko tedaj, ko je gong bliže levemu stojalu (za vsak tak drog).
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer2-odgovor
besedilo: »Odgovor: levo stojalo nosi $80{,}9\,\mathrm{N}$, desno $36{,}8\,\mathrm{N}$. Levo nosi več, ker je gong bližje njemu.« -/
theorem primer2_odgovor (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.30 9.81 FL FD) : |FL - 80.9| < 0.05 ∧ |FD - 36.8| < 0.05 ∧ FD < FL ∧
    ∀ m₁ m₂ L x₁ g A B : ℝ, 0 < m₁ → 0 < g → 0 < L → Drog m₁ m₂ L x₁ g A B → (B < A ↔ x₁ < L - x₁) := by
  refine ⟨(primer2_leva FL FD h).2.2.2, (primer2_desna FL FD h).2.2, by rw [((gong FL FD).1 h).2, ((gong FL FD).1 h).1]; norm_num, ?_⟩
  intro m₁ m₂ L x₁ g A B hm hg hL hD
  have e1 := drog_desno hD
  have e2 := ((drog _ _ _ _ _ _ _).1 hD).1
  have e3 : (A - B) * L = m₁ * g * (L - x₁ - x₁) := by linarith
  have hmg : 0 < m₁ * g := by positivity
  constructor
  · intro hh
    have : 0 < m₁ * g * (L - x₁ - x₁) := by rw [← e3]; exact mul_pos (by linarith) hL
    linarith [pos_of_mul_pos_right this hmg.le]
  · intro hh
    have : 0 < (A - B) * L := by rw [e3]; exact mul_pos hmg (by linarith)
    linarith [pos_of_mul_pos_left this hL.le]

example := (primer2_odgovor _ _ ((gong _ _).2 ⟨rfl, rfl⟩)).2.2.2 9.0 3.0 1.20 0.30 9.81 _ _ (by norm_num) (by norm_num)
  (by norm_num) ((gong _ _).2 ⟨rfl, rfl⟩)

/-! ## Primer 3: kontrabas ob steni -/

/-- Homogena palica (m, L) pod kotom b naslonjena na gladko steno: vsoti sil in navorov okoli stika s tlemi (izhodišče) sta nič. -/
structure Kontrabas (m L g b Ns Nt Fl : ℝ) : Prop where
  vodoravno : Fl + -Ns = 0
  navpicno : Nt + -(m * g) = 0
  navori : nav (0, 0) (0, 0) (Fl, Nt) + nav (0, 0) (L / 2 * cos b, L / 2 * sin b) (0, -(m * g)) +
    nav (0, 0) (L * cos b, L * sin b) (-Ns, 0) = 0

/-- pomozno -/
theorem kb_navor {m L g b Ns Nt Fl : ℝ} (h : Kontrabas m L g b Ns Nt Fl) :
    Ns * L * sin b = m * g * (L / 2) * cos b ∧ Fl = Ns ∧ Nt = m * g := by
  have := h.navori
  simp only [nav] at this
  exact ⟨by linarith, by linarith [h.vodoravno], by linarith [h.navpicno]⟩

/-- pomozno -/
theorem kb_sila {m L g b Ns Nt Fl : ℝ} (hL : 0 < L) (h0 : 0 < b) (h1 : b < π / 2) (h : Kontrabas m L g b Ns Nt Fl) :
    Ns = m * g / (2 * tan b) := by
  have hs := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have e := (kb_navor h).1
  have e' : L * (2 * Ns * sin b) = L * (m * g * cos b) := by linarith
  have e2 := mul_left_cancel₀ hL.ne' e'
  rw [tan_eq_sin_div_cos, eq_div_iff (by positivity)]
  field_simp; linarith

/-- Taka palica obstaja (sile iz obrazcev).
pomozno -/
theorem kb_zgled (m L g b : ℝ) (h0 : 0 < b) (h1 : b < π / 2) :
    Kontrabas m L g b (m * g / (2 * tan b)) (m * g) (m * g / (2 * tan b)) := by
  have hs := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  refine ⟨by ring, by ring, ?_⟩
  simp only [nav, tan_eq_sin_div_cos]; field_simp; ring

/-- pomozno -/
theorem kot70 : 0 < st 70 ∧ st 70 < π / 2 := by have := pi_pos; unfold st; constructor <;> linarith

/-- Meje za tan 70°: cos 20° iz enačbe 4c³ − 3c = 1/2.
pomozno -/
theorem tan70 : 2.7473 < tan (st 70) ∧ tan (st 70) < 2.7475 := by
  have hp := pi_pos
  have h3 : cos (st 20) * (4 * cos (st 20) ^ 2 - 3) = 1 / 2 := by
    have := cos_three_mul (st 20)
    rw [show 3 * st 20 = π / 3 by unfold st; ring, cos_pi_div_three] at this
    linarith
  have hc : 1 / 2 < cos (st 20) := by
    rw [← cos_pi_div_three]
    have e : st 20 = π / 9 := by unfold st; ring
    rw [e]
    refine cos_lt_cos_of_nonneg_of_le_pi_div_two ?_ ?_ ?_ <;> linarith
  have hs : 0 < sin (st 20) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith)
  have hq := sin_sq_add_cos_sq (st 20)
  have e : st 70 = π / 2 - st 20 := by unfold st; ring
  rw [e, tan_pi_div_two_sub, tan_eq_sin_div_cos, inv_div]
  generalize cos (st 20) = c at *
  generalize sin (st 20) = s at *
  have c0 : 0.866 < c := by
    by_contra hh
    have : 4 * c ^ 2 - 3 ≤ 0 := by nlinarith
    nlinarith
  have c1 : 0.939692 < c := by
    by_contra hh
    have a1 : 4 * c ^ 2 - 3 ≤ 4 * 0.939692 ^ 2 - 3 := by nlinarith
    have a2 : 0 < 4 * c ^ 2 - 3 := by by_contra h'; nlinarith
    nlinarith
  have c2 : c < 0.939693 := by
    by_contra hh
    have a1 : 4 * 0.939693 ^ 2 - 3 ≤ 4 * c ^ 2 - 3 := by nlinarith
    nlinarith
  have s1 : 0.342019 < s := by nlinarith
  have s2 : s < 0.342022 := by nlinarith
  rw [lt_div_iff₀ hs, div_lt_iff₀ hs]
  constructor <;> linarith

/-- Primer 3, obrazec: vsota navorov okoli stika s tlemi.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-navori
besedilo: »Navori okoli stika s tlemi: $N_s L \sin\beta = m g\,\dfrac{L}{2} \cos\beta$« -/
theorem primer3_navori (m L g b Ns Nt Fl : ℝ) (h : Kontrabas m L g b Ns Nt Fl) :
    Ns * L * sin b = m * g * (L / 2) * cos b := (kb_navor h).1

example := primer3_navori _ _ _ _ _ _ _ (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3: vsota sil; pogoj lepenja F_l ≤ k N_t je k ≥ F_l/N_t.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-sile
besedilo: »Sile: $F_l = N_s$, $N_t = m g$, pogoj $k_l \ge \dfrac{F_l}{N_t}$« -/
theorem primer3_sile (m L g b Ns Nt Fl k : ℝ) (hm : 0 < m) (hg : 0 < g) (h : Kontrabas m L g b Ns Nt Fl) :
    Fl = Ns ∧ Nt = m * g ∧ (Fl ≤ k * Nt ↔ k ≥ Fl / Nt) := by
  obtain ⟨-, h2, h3⟩ := kb_navor h
  exact ⟨h2, h3, by rw [ge_iff_le, div_le_iff₀ (by rw [h3]; positivity)]⟩

example := primer3_sile _ _ _ _ _ _ _ 1 (by norm_num) (by norm_num) (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3, korak 1: teža 10 · 9,81 = 98,1; sila stene je vodoravna, tla nosijo vso težo, lepenje kaže proti steni (F_l > 0).
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-teza
besedilo: »teža $m g = 98{,}1\,\mathrm{N}$ v težišču, sila stene $N_s$ pravokotno na steno (vodoravno), tla navzgor ($N_t$) in sila lepenja $F_l$ vodoravno proti steni« -/
theorem primer3_teza (Ns Nt Fl : ℝ) (h : Kontrabas 10 1.8 9.81 (st 70) Ns Nt Fl) :
    (10 * 9.81 : ℝ) = 98.1 ∧ Nt = 98.1 ∧ 0 < Fl := by
  have t := tan70
  obtain ⟨-, h2, h3⟩ := kb_navor h
  have h4 := kb_sila (by norm_num) kot70.1 kot70.2 h
  refine ⟨by norm_num, by rw [h3]; norm_num, ?_⟩
  rw [h2, h4]; have : 0 < tan (st 70) := by linarith [t.1]
  positivity

example := primer3_teza _ _ _ (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3, korak 3: ročici sile stene in teže ter sila stene, neodvisna od L.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-rocici
besedilo: »Ročica sile stene je navpična razdalja $L \sin\beta$, ročica teže pa vodoravna razdalja $\frac{L}{2}\cos\beta$. Iz navorov sledi $N_s = \dfrac{m g}{2\tan\beta}$; dolžina $L$ se pokrajša.« -/
theorem primer3_rocici (m L g b Ns Nt Fl : ℝ) (hm : 0 < m) (hg : 0 < g) (hL : 0 < L) (h0 : 0 < b) (h1 : b < π / 2)
    (h : Kontrabas m L g b Ns Nt Fl) : Rocica (L * cos b, L * sin b) (-Ns, 0) (L * sin b) ∧
      Rocica (L / 2 * cos b, L / 2 * sin b) (0, -(m * g)) (L / 2 * cos b) ∧ Ns = m * g / (2 * tan b) := by
  have hs := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have e := kb_sila hL h0 h1 h
  have ht : 0 < tan b := tan_pos_of_pos_of_lt_pi_div_two h0 h1
  have hN : 0 < Ns := by rw [e]; positivity
  have hG : 0 < m * g := by positivity
  exact ⟨rocica_vod _ _ _ (by linarith) (by positivity), rocica_navp _ _ _ (by linarith) (by positivity), e⟩

example := primer3_rocici _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) kot70.1 kot70.2
  (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- pomozno -/
theorem kb_stevila {Ns Nt Fl : ℝ} (h : Kontrabas 10 1.8 9.81 (st 70) Ns Nt Fl) :
    17.85 < Ns ∧ Ns < 17.86 ∧ Fl = Ns ∧ Nt = 98.1 := by
  have t := tan70
  obtain ⟨-, h2, h3⟩ := kb_navor h
  have h4 := kb_sila (by norm_num) kot70.1 kot70.2 h
  have ht : 0 < 2 * tan (st 70) := by linarith [t.1]
  refine ⟨?_, ?_, h2, by rw [h3]; norm_num⟩
  · rw [h4, lt_div_iff₀ ht]; linarith [t.2]
  · rw [h4, div_lt_iff₀ ht]; linarith [t.1]

/-- Primer 3, korak 4: tan 70° na tisočinko, sila stene na desetinko.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-stena
besedilo: »S $\tan 70^\circ \approx 2{,}747$: $N_s = \dfrac{98{,}1\,\mathrm{N}}{5{,}494} \approx 17{,}9\,\mathrm{N}$.« -/
theorem primer3_stena (Ns Nt Fl : ℝ) (h : Kontrabas 10 1.8 9.81 (st 70) Ns Nt Fl) : |tan (st 70) - 2.747| < 0.0005 ∧
    (2 * 2.747 : ℝ) = 5.494 ∧ |(98.1 / 5.494 : ℝ) - 17.9| < 0.05 ∧ |Ns - 17.9| < 0.05 := by
  have t := tan70
  obtain ⟨h1, h2, -⟩ := kb_stevila h
  refine ⟨by rw [abs_lt]; constructor <;> linarith [t.1, t.2], by norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := primer3_stena _ _ _ (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3, korak 5.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-lepenje
besedilo: »Vodoravno: $F_l = N_s \approx 17{,}9\,\mathrm{N}$. Navpično: $N_t = m g = 98{,}1\,\mathrm{N}$.« -/
theorem primer3_lepenje (Ns Nt Fl : ℝ) (h : Kontrabas 10 1.8 9.81 (st 70) Ns Nt Fl) :
    Fl = Ns ∧ |Ns - 17.9| < 0.05 ∧ Nt = 10 * 9.81 ∧ Nt = 98.1 := by
  obtain ⟨h1, h2, h3, h4⟩ := kb_stevila h
  exact ⟨h3, by rw [abs_lt]; constructor <;> linarith, by rw [h4]; norm_num, h4⟩

example := primer3_lepenje _ _ _ (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3, korak 6: pogoj F_l ≤ k N_t je k ≥ F_l/N_t, kar je na stotinko 0,18.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-pogoj
besedilo: »Pogoj lepenja: $k_l \ge \dfrac{17{,}85}{98{,}1} \approx 0{,}18$.« -/
theorem primer3_pogoj (Ns Nt Fl k : ℝ) (h : Kontrabas 10 1.8 9.81 (st 70) Ns Nt Fl) :
    (Fl ≤ k * Nt ↔ Fl / Nt ≤ k) ∧ |Fl / Nt - 0.18| < 0.005 ∧ |(17.85 / 98.1 : ℝ) - 0.18| < 0.005 := by
  obtain ⟨h1, h2, h3, h4⟩ := kb_stevila h
  refine ⟨by rw [div_le_iff₀ (by rw [h4]; norm_num)], ?_, by rw [abs_lt]; norm_num⟩
  rw [h3, h4, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]
  constructor <;> linarith

example := primer3_pogoj _ _ _ 1 (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)

/-- Primer 3, odgovor: najmanjši koeficient je 1/(2 tan β) (pri 70° na stotinko 0,18, na tisočinko 0,182) za vsako dolžino L; večji β da manjšega.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer3-odgovor
besedilo: »Odgovor: koeficient lepenja mora biti vsaj približno $0{,}18$ (natančneje $0{,}182$). Dolžina kontrabasa ne vpliva. Bolj pokončen kontrabas (večji $\beta$) potrebuje še manj lepenja.« -/
theorem primer3_odgovor (m g : ℝ) (hm : 0 < m) (hg : 0 < g) :
    (∀ L b Ns Nt Fl : ℝ, 0 < L → 0 < b → b < π / 2 → Kontrabas m L g b Ns Nt Fl →
      IsLeast {k | Fl ≤ k * Nt} (1 / (2 * tan b))) ∧ |1 / (2 * tan (st 70)) - 0.18| < 0.005 ∧
      |1 / (2 * tan (st 70)) - 0.182| < 0.0005 ∧
      ∀ b b' : ℝ, 0 < b → b < b' → b' < π / 2 → 1 / (2 * tan b') < 1 / (2 * tan b) := by
  refine ⟨fun L b Ns Nt Fl hL h0 h1 h => ?_, ?_, ?_, fun b b' h0 h1 h2 => ?_⟩
  · obtain ⟨-, h2, h3⟩ := kb_navor h
    have h4 := kb_sila hL h0 h1 h
    have hG : 0 < m * g := by positivity
    have e : Fl = 1 / (2 * tan b) * Nt := by rw [h2, h3, h4]; ring
    refine ⟨e.le, fun k hk => ?_⟩
    rw [Set.mem_ofPred_eq, e, h3] at hk
    exact le_of_mul_le_mul_right hk hG
  · have t := tan70
    have ht : 0 < 2 * tan (st 70) := by linarith [t.1]
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ ht, div_lt_iff₀ ht]
    constructor <;> linarith [t.1, t.2]
  · have t := tan70
    have ht : 0 < 2 * tan (st 70) := by linarith [t.1]
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ ht, div_lt_iff₀ ht]
    constructor <;> linarith [t.1, t.2]
  · have h3 := tan_pos_of_pos_of_lt_pi_div_two h0 (h1.trans h2)
    have h4 := tan_lt_tan_of_lt_of_lt_pi_div_two (by linarith [pi_pos]) h2 h1
    gcongr

example := (primer3_odgovor 10 9.81 (by norm_num) (by norm_num)).1 1.8 _ _ _ _ (by norm_num) kot70.1 kot70.2
  (kb_zgled 10 1.8 9.81 (st 70) kot70.1 kot70.2)
example := (primer3_odgovor 10 9.81 (by norm_num) (by norm_num)).2.2.2 (π / 4) (π / 3) (by positivity)
  (by linarith [pi_pos]) (by linarith [pi_pos])

/-! ## Primer 4: gramofon -/

/-- Primer 4, obrazci: homogen disk; n obratov na sekundo je kot 2πn na sekundo; M = Jα; iz mirovanja ω = αt.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer4-obrazci
besedilo: »$J = \dfrac{1}{2} m r^2$, $\omega = 2\pi n$, $\alpha = \dfrac{M}{J}$, $t = \dfrac{\omega}{\alpha}$« -/
theorem primer4_obrazci (m r M J al w n t : ℝ) (hm : 0 < m) (hr : 0 < r) (hM : 0 < M) (hJ : J = Jdisk m r)
    (hw : w * 1 = n * (2 * π)) (hN : M = J * al) (ht : w = al * t) :
    J = 1 / 2 * m * r ^ 2 ∧ w = 2 * π * n ∧ al = M / J ∧ t = w / al := by
  have e : J = 1 / 2 * m * r ^ 2 := by rw [hJ, jdisk m r hr]
  have hJ' : 0 < J := by rw [e]; positivity
  have ha : al ≠ 0 := by rintro rfl; rw [mul_zero] at hN; exact hM.ne' hN
  exact ⟨e, by linarith, by rw [eq_div_iff hJ'.ne']; linarith, by rw [eq_div_iff ha]; linarith⟩

example := primer4_obrazci 2 1 3 1 3 (2 * π) 1 (2 * π / 3) (by norm_num) (by norm_num) (by norm_num)
  (by rw [jdisk 2 1 one_pos]; norm_num) (by ring) (by norm_num) (by ring)

/-- pomozno -/
theorem jplosce : Jdisk 1.5 0.15 = 0.016875 := by rw [jdisk 1.5 0.15 (by norm_num)]; norm_num

/-- Primer 4, korak 1.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer4-moment
besedilo: »Vztrajnostni moment diska: $J = 0{,}5 \cdot 1{,}5 \cdot 0{,}0225 = 0{,}016875\,\mathrm{kg\,m^2}$.« -/
theorem primer4_moment : Jdisk 1.5 0.15 = 0.5 * 1.5 * 0.0225 ∧ (0.5 * 1.5 * 0.0225 : ℝ) = 0.016875 := by
  rw [jplosce]; norm_num

/-- pomozno -/
theorem omega_plosce : 3.4905 < 2 * π * (100 / 3 / 60) ∧ 2 * π * (100 / 3 / 60) < 3.4907 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4; constructor <;> linarith

/-- Primer 4, korak 2: 33 1/3 = 100/3 obratov na minuto, na sekundo 100/3/60 (na štiri mesta 0,5556).
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer4-omega
besedilo: »Končna kotna hitrost: $n = \frac{100}{3}\,\mathrm{min^{-1}}$, kar je $0{,}5556$ obrata na sekundo, zato $\omega = 2\pi \cdot 0{,}5556\,\mathrm{s^{-1}} \approx 3{,}49\,\mathrm{rad/s}$.« -/
theorem primer4_omega : (33 + 1 / 3 : ℝ) = 100 / 3 ∧ |(100 / 3 / 60 : ℝ) - 0.5556| < 0.00005 ∧
    |2 * π * 0.5556 - 3.49| < 0.005 ∧ |2 * π * (100 / 3 / 60) - 3.49| < 0.005 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 4, odgovor: M = Jα, ω = αt z J krožnika in ω pri 100/3 obratih na minuto.
trditev: FIZ-TEK-SS/vrtenje-in-navor#primer4-odgovor
besedilo: »$\alpha = \dfrac{0{,}050}{0{,}016875} \approx 2{,}96\,\mathrm{rad/s^2}$, nato $t = \dfrac{3{,}49}{2{,}96} \approx 1{,}18\,\mathrm{s}$. Krožnik doseže pravo hitrost v dobri sekundi.« -/
theorem primer4_odgovor (al t : ℝ) (hN : 0.050 = Jdisk 1.5 0.15 * al) (ht : 2 * π * (100 / 3 / 60) = al * t) :
    al = 0.050 / 0.016875 ∧ |al - 2.96| < 0.005 ∧ |(3.49 / 2.96 : ℝ) - 1.18| < 0.005 ∧ |t - 1.18| < 0.005 ∧ 1 < t := by
  rw [jplosce] at hN
  have e : al = 0.050 / 0.016875 := by rw [eq_div_iff (by norm_num)]; linarith
  have o := omega_plosce
  have a1 : 2.962 < al := by rw [e]; norm_num
  have a2 : al < 2.963 := by rw [e]; norm_num
  have t1 : 1.178 < t := by
    by_contra hh
    have : al * t ≤ al * 1.178 := by gcongr; linarith
    linarith [o.1]
  have t2 : t < 1.179 := by
    by_contra hh
    have : al * 1.179 ≤ al * t := by gcongr; linarith
    linarith [o.2]
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith, by linarith⟩

example := primer4_odgovor (0.050 / 0.016875) (2 * π * (100 / 3 / 60) / (0.050 / 0.016875)) (by rw [jplosce]; norm_num)
  (by field_simp)

/-! ## Pogoste napake -/

/-- Pogosta napaka 1: za poljubno veliko silo F na ročici d in poljubno majhno silo f > 0 obstaja daljša ročica, pri kateri sta v ravnovesju.
trditev: FIZ-TEK-SS/vrtenje-in-navor#napaka-tezja
besedilo: »Majhna sila na dolgi ročici lahko uravnovesi veliko silo na kratki.« -/
theorem napaka_tezja (F f d : ℝ) (hf : 0 < f) (hF : f < F) (hd : 0 < d) :
    ∃ D > d, nav (0, 0) (-d, 0) (0, -F) + nav (0, 0) (D, 0) (0, -f) = 0 := by
  refine ⟨F * d / f, ?_, ?_⟩
  · rw [gt_iff_lt, lt_div_iff₀ hf]; nlinarith
  · simp only [nav]; field_simp; ring

example := napaka_tezja 10 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Pogosta napaka 2: ročica r sin φ je enaka r natanko pri φ = 90°; sila proti osi ima navor nič.
trditev: FIZ-TEK-SS/vrtenje-in-navor#napaka-rocica
besedilo: »To velja samo, če je sila pravokotna. Pri poševni sili je ročica $d = r \sin\varphi$, pravokotna razdalja do nosilke. Pri sili, usmerjeni proti osi, je navor nič.« -/
theorem napaka_rocica (r F p : ℝ) (hr : 0 < r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) :
    Rocica (r, 0) (sila F p) (r * sin p) ∧ (r * sin p = r ↔ p = π / 2) ∧ nav (0, 0) (r, 0) (-F, 0) = 0 := by
  refine ⟨rocica r F p hr.le hF h0 h1, ?_, by simp [nav]⟩
  rw [mul_eq_left₀ hr.ne']
  constructor
  · intro h
    have hc : cos p = 0 := by
      have := sin_sq_add_cos_sq p
      rw [h] at this; exact sq_eq_zero_iff.1 (by linarith)
    exact injOn_cos ⟨h0, h1⟩ ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ (by rw [hc, cos_pi_div_two])
  · rintro rfl; exact sin_pi_div_two

example := napaka_rocica 1 2 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Pogosta napaka 3: par sil na različnih nosilkah ima vsoto nič in neničeln navor okoli vsake osi.
trditev: FIZ-TEK-SS/vrtenje-in-navor#napaka-par
besedilo: »Par sil ima vsoto nič, pa telo vseeno zavrti.« -/
theorem napaka_par (P Q F : ℝ × ℝ) (h : (P.1 - Q.1) * F.2 - (P.2 - Q.2) * F.1 ≠ 0) :
    F + -F = 0 ∧ ∀ O, nav O P F + nav O Q (-F) ≠ 0 := ⟨(par_sil P Q F h).1, fun O => ((par_sil P Q F h).2 O).2⟩

example := napaka_par (1, 0) (-1, 0) (0, 5) (by norm_num)

/-- 2. Newtonov zakon za telo (m, r, J), ki se brez spodrsavanja kotali po klancu z naklonom p: lepenje T zavira premik in vrti telo. -/
structure Kotali (m r J g p a al T : ℝ) : Prop where
  premo : m * a = m * g * sin p - T
  vrtenje : T * r = J * al
  brez_spodrsavanja : a = al * r

/-- pomozno -/
theorem kotali_a {m r J g p a al T : ℝ} (hm : 0 < m) (hr : 0 < r) (hJ : 0 ≤ J) (h : Kotali m r J g p a al T) :
    a = g * sin p / (1 + J / (m * r ^ 2)) := by
  obtain ⟨h1, h2, h3⟩ := h
  have h4 : 0 < m * r ^ 2 := by positivity
  rw [eq_div_iff (by positivity)]
  have e : m * r ^ 2 * (a * (1 + J / (m * r ^ 2))) = m * r ^ 2 * (g * sin p) := by
    rw [show m * r ^ 2 * (a * (1 + J / (m * r ^ 2))) = m * a * r ^ 2 + a * J by field_simp, h1]
    linear_combination (-r) * h2 + J * h3
  exact mul_left_cancel₀ h4.ne' e

/-- pomozno -/
theorem kotali_zgled (m r J g p : ℝ) (hm : 0 < m) (hr : 0 < r) (hJ : 0 ≤ J) :
    Kotali m r J g p (m * r ^ 2 * g * sin p / (m * r ^ 2 + J)) (m * r * g * sin p / (m * r ^ 2 + J))
      (J * m * g * sin p / (m * r ^ 2 + J)) := by
  have : 0 < m * r ^ 2 + J := by positivity
  refine ⟨?_, ?_, ?_⟩ <;> field_simp
  ring

/-- Isto pot s = at²/2 opravi večji pospešek v krajšem času.
pomozno -/
theorem prej {a a' t t' s : ℝ} (ha' : 0 < a') (h : a' < a) (ht' : 0 < t') (h1 : s = a * t ^ 2 / 2)
    (h2 : s = a' * t' ^ 2 / 2) : t < t' := by
  by_contra hh
  have h3 : t' ^ 2 ≤ t ^ 2 := by gcongr; linarith
  have h4 : 0 < t' ^ 2 := by positivity
  nlinarith

/-- Pogosta napaka 4: obroč in krogla iste mase (in polmera) imata pri kotaljenju po istem klancu različna pospeška; J = Σ m_i r_i².
trditev: FIZ-TEK-SS/vrtenje-in-navor#napaka-masa
besedilo: »Enako težka obroč in krogla se ne kotalita enako hitro. Šteje, kako daleč od osi je masa: $J = \sum m_i r_i^2$.« -/
theorem napaka_masa {ι : Type} (s : Finset ι) (mi ri : ι → ℝ) (J : ℝ)
    (hJ : ∀ al : ℝ, ∑ i ∈ s, ri i * (mi i * (ri i * al)) = J * al) (m r g p a al T a' al' T' : ℝ) (hm : 0 < m) (hr : 0 < r)
    (hg : 0 < g) (hp : 0 < sin p) (h : Kotali m r (Jobroc m r) g p a al T) (h' : Kotali m r (Jkrogla m r) g p a' al' T') :
    J = ∑ i ∈ s, mi i * ri i ^ 2 ∧ a < a' := by
  refine ⟨(j_enolicen s mi ri J).1 hJ, ?_⟩
  rw [kotali_a hm hr (by rw [jobroc]; positivity) h, kotali_a hm hr (by rw [jkrogla m r hr]; positivity) h', jobroc,
    jkrogla m r hr, show m * r ^ 2 / (m * r ^ 2) = 1 by field_simp, show 2 / 5 * m * r ^ 2 / (m * r ^ 2) = 2 / 5 by field_simp]
  have : 0 < g * sin p := by positivity
  rw [div_lt_div_iff₀ (by norm_num) (by norm_num)]; linarith

example := napaka_masa {0} (fun _ : ℕ => 2) (fun _ => 3) 18 (fun al => by rw [Finset.sum_singleton]; ring) 1 1 10 (π / 6) _ _ _ _ _ _
  (by norm_num) (by norm_num) (by norm_num) (by rw [sin_pi_div_six]; norm_num)
  (kotali_zgled 1 1 (Jobroc 1 1) 10 (π / 6) one_pos one_pos (by rw [jobroc]; norm_num))
  (kotali_zgled 1 1 (Jkrogla 1 1) 10 (π / 6) one_pos one_pos (by rw [jkrogla 1 1 one_pos]; norm_num))

/-- Pogosta napaka 5: kroglici na krajiščih palice dolžine L (os v sredini) sta L/2 od osi: J = 2 m (L/2)², ne 2 m L².
trditev: FIZ-TEK-SS/vrtenje-in-navor#napaka-dolzina
besedilo: »Vstaviti moraš razdaljo od osi in jo kvadrirati. Pri kroglicah na krajiščih palice, ki se vrti okoli sredine, je to polovica dolžine palice.« -/
theorem napaka_dolzina (m L : ℝ) (hm : 0 < m) (hL : 0 < L) : ∑ i : Fin 2, m * |![-(L / 2), L / 2] i| ^ 2 = 2 * m * (L / 2) ^ 2 ∧
    |-(L / 2)| = L / 2 ∧ 2 * m * (L / 2) ^ 2 ≠ 2 * m * L ^ 2 := by
  refine ⟨by simp [Fin.sum_univ_two]; ring, by rw [abs_neg, abs_of_pos (by positivity)], fun h => ?_⟩
  have : 0 < m * L ^ 2 := by positivity
  nlinarith

example := napaka_dolzina 0.1 0.4 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek 1: navor r F sin φ = d F, kjer je d ročica (najmanjša razdalja od osi do nosilke).
trditev: FIZ-TEK-SS/vrtenje-in-navor#povzetek-navor
besedilo: »$M = r F \sin\varphi = d \cdot F$, ročica $d$ je pravokotna razdalja od osi do nosilke sile.« -/
theorem povzetek_navor (r F p d : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) (hd : Rocica (r, 0) (sila F p) d) :
    nav (0, 0) (r, 0) (sila F p) = r * F * sin p ∧ r * F * sin p = d * F := by
  refine ⟨nav_sila r F p, ?_⟩
  rw [hd.unique (rocica r F p hr hF h0 h1)]; ring

example := povzetek_navor 1 2 (π / 6) _ (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])
  (rocica 1 2 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos]))

/-- Povzetek 3: navor teže homogenega droga (integral po dolžini) je enak navoru cele teže na sredini, L/2.
trditev: FIZ-TEK-SS/vrtenje-in-navor#povzetek-tezisce
besedilo: »Teža deluje v težišču; pri homogenem drogu na sredini.« -/
theorem povzetek_tezisce (m g L : ℝ) (hL : 0 < L) :
    ∫ x in (0 : ℝ)..L, nav (0, 0) (x, 0) (0, -(m / L * g)) = nav (0, 0) (L / 2, 0) (0, -(m * g)) := tezisce m g L hL

example := povzetek_tezisce 1 10 2 (by norm_num)

/-- Povzetek 4: Σ m_i r_i² in trije vztrajnostni momenti (integrali po homogenem telesu).
trditev: FIZ-TEK-SS/vrtenje-in-navor#povzetek-moment
besedilo: »Vztrajnostni moment $J = \sum m_i r_i^2$ (obroč $m r^2$, valj $\frac{1}{2} m r^2$, krogla $\frac{2}{5} m r^2$).« -/
theorem povzetek_moment {ι : Type} (s : Finset ι) (mi ri : ι → ℝ) (J m r : ℝ) (hr : 0 < r)
    (hJ : ∀ al : ℝ, ∑ i ∈ s, ri i * (mi i * (ri i * al)) = J * al) : J = ∑ i ∈ s, mi i * ri i ^ 2 ∧
      Jobroc m r = m * r ^ 2 ∧ Jdisk m r = 1 / 2 * m * r ^ 2 ∧ Jkrogla m r = 2 / 5 * m * r ^ 2 :=
  ⟨(j_enolicen s mi ri J).1 hJ, jobroc m r, jdisk m r hr, jkrogla m r hr⟩

example := povzetek_moment {0} (fun _ : ℕ => 2) (fun _ => 3) 18 1 1 (by norm_num) (fun al => by rw [Finset.sum_singleton]; ring)

/-- pomozno -/
theorem kotali_prej {m r J m' r' J' g p a al T a' al' T' s t t' : ℝ} (hm : 0 < m) (hr : 0 < r) (hJ : 0 ≤ J) (hm' : 0 < m')
    (hr' : 0 < r') (hJ' : 0 ≤ J') (hg : 0 < g) (hp : 0 < sin p) (h : Kotali m r J g p a al T) (h' : Kotali m' r' J' g p a' al' T')
    (hb : J / (m * r ^ 2) < J' / (m' * r' ^ 2)) (ht' : 0 < t') (h1 : s = a * t ^ 2 / 2) (h2 : s = a' * t' ^ 2 / 2) :
    t < t' := by
  have e := kotali_a hm hr hJ h
  have e' := kotali_a hm' hr' hJ' h'
  have b0 : 0 ≤ J / (m * r ^ 2) := by positivity
  have b1 : 0 ≤ J' / (m' * r' ^ 2) := by positivity
  refine prej (a := a) (a' := a') (by rw [e']; positivity) ?_ ht' h1 h2
  rw [e, e']; gcongr

/-- Povzetek 5: M = Jα in energija vrtenja za telo iz koščkov; po istem klancu (pot s iz mirovanja) pride prej na dno telo z manjšim J/(m r²).
trditev: FIZ-TEK-SS/vrtenje-in-navor#povzetek-vrtenje
besedilo: »Za vrtenje velja $M = J \alpha$ in $W_{vrt} = \frac{1}{2} J \omega^2$. Pri kotaljenju prej pride na dno telo z manjšim $J/(m r^2)$.« -/
theorem povzetek_vrtenje {ι : Type} (S : Finset ι) (mi ri F v : ι → ℝ) (al₀ w M₀ m r J m' r' J' g p a al T a' al' T' s t t' : ℝ)
    (hN : ∀ i ∈ S, F i = mi i * (ri i * al₀)) (hM : M₀ = ∑ i ∈ S, ri i * F i) (hv : ∀ i ∈ S, v i = w * ri i)
    (hm : 0 < m) (hr : 0 < r) (hJ : 0 ≤ J) (hm' : 0 < m') (hr' : 0 < r') (hJ' : 0 ≤ J') (hg : 0 < g) (hp : 0 < sin p)
    (h : Kotali m r J g p a al T) (h' : Kotali m' r' J' g p a' al' T') (hb : J / (m * r ^ 2) < J' / (m' * r' ^ 2))
    (ht' : 0 < t') (h1 : s = a * t ^ 2 / 2) (h2 : s = a' * t' ^ 2 / 2) :
    M₀ = (∑ i ∈ S, mi i * ri i ^ 2) * al₀ ∧
      ∑ i ∈ S, 1 / 2 * mi i * v i ^ 2 = 1 / 2 * (∑ i ∈ S, mi i * ri i ^ 2) * w ^ 2 ∧ t < t' :=
  ⟨mja S mi ri F al₀ M₀ hN hM, wvrt S mi ri v w hv, kotali_prej hm hr hJ hm' hr' hJ' hg hp h h' hb ht' h1 h2⟩

example := povzetek_vrtenje {0} (fun _ : ℕ => 2) (fun _ => 3) (fun _ => 24) (fun _ => 12) 4 4 72 1 1 0 1 1 1 8 (π / 2)
  8 8 0 4 4 4 4 1 (√2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by rw [sin_pi_div_two]; norm_num)
  ⟨by rw [sin_pi_div_two]; norm_num, by norm_num, by norm_num⟩ ⟨by rw [sin_pi_div_two]; norm_num, by norm_num, by norm_num⟩
  (by norm_num) (by positivity) (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-! ## Drugače -/

/-- Kot zgodba: 60 g na 10 cm in 20 g na 30 cm: trikratna masa, tretjinska ročica, vsota navorov nič.
trditev: FIZ-TEK-SS/vrtenje-in-navor#zgodba-mobil
besedilo: »Težji zvonček je trikrat težji, a ima trikrat krajšo ročico. Produkta sta enaka: $60 \cdot 10 = 20 \cdot 30$. Navora na obeh straneh sta enako velika in nasprotna, zato se palica ne zavrti.« -/
theorem zgodba_mobil (g : ℝ) (hg : 0 < g) : (60 : ℝ) = 3 * 20 ∧ (10 : ℝ) = 30 / 3 ∧ (60 * 10 : ℝ) = 20 * 30 ∧
    nav (0, 0) (-(10 * cm), 0) (0, -(0.060 * g)) = -nav (0, 0) (30 * cm, 0) (0, -(0.020 * g)) ∧
    Vzvod g 0.060 (10 * cm) 0.020 (30 * cm) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by simp only [nav, cm]; ring, ?_⟩
  rw [vzvod _ _ _ _ _ hg, cm]; norm_num

example := zgodba_mobil 9.81 (by norm_num)

/-- pomozno -/
theorem gong2 (FL FD : ℝ) : Drog 9.0 3.0 1.20 0.80 9.81 FL FD ↔ FL = 44.145 ∧ FD = 73.575 := by
  rw [drog]
  constructor
  · rintro ⟨h1, h2⟩
    have : FD = 73.575 := by linarith
    exact ⟨by rw [h2, this]; norm_num, this⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Korak za korakom 4: gong pri 0,80 m; vmesna produkta sta zaokrožena na stotinko, vsota 88,29 je natančna.
trditev: FIZ-TEK-SS/vrtenje-in-navor#koraki-navori
besedilo: »**Vsota navorov je nič:** $F_D \cdot 1{,}20 = 88{,}29 \cdot 0{,}80 + 29{,}43 \cdot 0{,}60 = 70{,}63 + 17{,}66 = 88{,}29$, torej $F_D = \dfrac{88{,}29}{1{,}20} \approx 73{,}6\,\mathrm{N}$.« -/
theorem koraki_navori (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.80 9.81 FL FD) :
    FD * 1.20 = 88.29 * 0.80 + 29.43 * 0.60 ∧ |(88.29 * 0.80 : ℝ) - 70.63| < 0.005 ∧ |(29.43 * 0.60 : ℝ) - 17.66| < 0.005 ∧
      (70.63 + 17.66 : ℝ) = 88.29 ∧ (88.29 * 0.80 + 29.43 * 0.60 : ℝ) = 88.29 ∧ FD = 88.29 / 1.20 ∧ |FD - 73.6| < 0.05 := by
  rw [((gong2 FL FD).1 h).2]; simp only [abs_lt]; norm_num

example := koraki_navori _ _ ((gong2 _ _).2 ⟨rfl, rfl⟩)

/-- Korak za korakom 5.
trditev: FIZ-TEK-SS/vrtenje-in-navor#koraki-sile
besedilo: »**Vsota sil je nič:** $F_L = 117{,}72 - 73{,}58 \approx 44{,}1\,\mathrm{N}$.« -/
theorem koraki_sile (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.80 9.81 FL FD) : FL + FD - 117.72 = 0 ∧ |FD - 73.58| ≤ 0.005 ∧
    |(117.72 - 73.58 : ℝ) - 44.1| < 0.05 ∧ |FL - 44.1| < 0.05 := by
  rw [((gong2 FL FD).1 h).1, ((gong2 FL FD).1 h).2]; simp only [abs_lt, abs_le]; norm_num

example := koraki_sile _ _ ((gong2 _ _).2 ⟨rfl, rfl⟩)

/-- Korak za korakom 6: desno nosi več; vsota je enaka skupni teži (9,0 + 3,0)·9,81 = 117,72.
trditev: FIZ-TEK-SS/vrtenje-in-navor#koraki-smiselnost
besedilo: »desno nosi več. Vsota $73{,}6 + 44{,}1 \approx 117{,}7\,\mathrm{N}$ je enaka skupni teži.« -/
theorem koraki_smiselnost (FL FD : ℝ) (h : Drog 9.0 3.0 1.20 0.80 9.81 FL FD) : FL < FD ∧
    |(73.6 + 44.1 : ℝ) - 117.7| < 0.05 ∧ FL + FD = (9.0 + 3.0) * 9.81 ∧ |((9.0 + 3.0) * 9.81 : ℝ) - 117.7| < 0.05 := by
  rw [((gong2 FL FD).1 h).1, ((gong2 FL FD).1 h).2]; simp only [abs_lt]; norm_num

example := koraki_smiselnost _ _ ((gong2 _ _).2 ⟨rfl, rfl⟩)

/-! ## Preveri se -/

/-- Kviz o ročici: pri poševni sili (φ < 90°) je ročica krajša od razdalje do prijemališča.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-posevna
besedilo: »Pri poševni je ročica $r \sin\varphi$, krajša od razdalje do prsta.« -/
theorem kviz_posevna (r F p : ℝ) (hr : 0 < r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p < π / 2) :
    Rocica (r, 0) (sila F p) (r * sin p) ∧ r * sin p < r := by
  refine ⟨rocica r F p hr.le hF h0 (by linarith [pi_pos]), mul_lt_of_lt_one_right hr ?_⟩
  rw [← sin_pi_div_two]
  exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [pi_pos]) le_rfl h1

example := kviz_posevna 1 2 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Kviz o ročici, razlaga.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-rocica
besedilo: »Ročica je pravokotna razdalja od osi do nosilke sile, $d = r \sin\varphi$. Navor je $M = d \cdot F$.« -/
theorem kviz_rocica (r F p : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (h0 : 0 ≤ p) (h1 : p ≤ π) :
    Rocica (r, 0) (sila F p) (r * sin p) ∧ nav (0, 0) (r, 0) (sila F p) = r * sin p * F :=
  ⟨rocica r F p hr hF h0 h1, by rw [nav_sila]; ring⟩

example := kviz_rocica 1 2 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Vprašanje o klancu: kocka brez trenja ima pospešek g sin p in nobene energije vrtenja. Pri kotaljenju je delež energije vrtenja
β/(1 + β), β = J/(m r²), in raste z β; β je 2/5, 1/2 in 1. Časi na dnu (ista pot s, isti klanec, ista m in r) so v tem vrstnem redu.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-klanec
besedilo: »Kocka se ne vrti, zato gre vsa energija v premo gibanje. Pri kotaljenju gre del v vrtenje, tem večji, čim večji je $J/(m r^2)$: krogla $\frac{2}{5}$, valj $\frac{1}{2}$, obroč $1$.« -/
theorem kviz_klanec (m r g p s a₀ t₀ a₁ b₁ T₁ t₁ a₂ b₂ T₂ t₂ a₃ b₃ T₃ t₃ : ℝ) (hm : 0 < m) (hr : 0 < r) (hg : 0 < g) (hp : 0 < sin p)
    (h0 : m * a₀ = m * g * sin p) (h1 : Kotali m r (Jkrogla m r) g p a₁ b₁ T₁) (h2 : Kotali m r (Jdisk m r) g p a₂ b₂ T₂)
    (h3 : Kotali m r (Jobroc m r) g p a₃ b₃ T₃) (p1 : 0 < t₁) (p2 : 0 < t₂) (p3 : 0 < t₃)
    (s0 : s = a₀ * t₀ ^ 2 / 2) (s1 : s = a₁ * t₁ ^ 2 / 2) (s2 : s = a₂ * t₂ ^ 2 / 2) (s3 : s = a₃ * t₃ ^ 2 / 2) :
    (∀ J v w : ℝ, 0 ≤ J → v = w * r → w ≠ 0 →
      1 / 2 * J * w ^ 2 / (1 / 2 * m * v ^ 2 + 1 / 2 * J * w ^ 2) = J / (m * r ^ 2) / (1 + J / (m * r ^ 2))) ∧
      (∀ x y : ℝ, 0 ≤ x → x < y → x / (1 + x) < y / (1 + y)) ∧
      Jkrogla m r / (m * r ^ 2) = 2 / 5 ∧ Jdisk m r / (m * r ^ 2) = 1 / 2 ∧ Jobroc m r / (m * r ^ 2) = 1 ∧
      t₀ < t₁ ∧ t₁ < t₂ ∧ t₂ < t₃ := by
  have b1 : Jkrogla m r / (m * r ^ 2) = 2 / 5 := by rw [jkrogla m r hr]; field_simp
  have b2 : Jdisk m r / (m * r ^ 2) = 1 / 2 := by rw [jdisk m r hr]; field_simp
  have b3 : Jobroc m r / (m * r ^ 2) = 1 := by rw [jobroc]; field_simp
  have j1 : 0 ≤ Jkrogla m r := by rw [jkrogla m r hr]; positivity
  have j2 : 0 ≤ Jdisk m r := by rw [jdisk m r hr]; positivity
  have j3 : 0 ≤ Jobroc m r := by rw [jobroc]; positivity
  have k : 0 < g * sin p := by positivity
  have e0 : a₀ = g * sin p := mul_left_cancel₀ hm.ne' (by linarith)
  have e1 := kotali_a hm hr j1 h1
  rw [b1] at e1
  refine ⟨fun J v w hJ hv hw => ?_, fun x y hx hy => ?_, b1, b2, b3, prej (by rw [e1]; positivity) ?_ p1 s0 s1,
    kotali_prej hm hr j1 hm hr j2 hg hp h1 h2 (by rw [b1, b2]; norm_num) p2 s1 s2,
    kotali_prej hm hr j2 hm hr j3 hg hp h2 h3 (by rw [b2, b3]; norm_num) p3 s2 s3⟩
  · have : 0 < m * r ^ 2 + J := by positivity
    rw [hv]; field_simp
  · rw [div_lt_div_iff₀ (by linarith) (by linarith)]; linarith
  · rw [e0, e1, div_lt_iff₀ (by norm_num)]; linarith

example := kviz_klanec 1 1 7 (π / 2) 3.5 7 1 5 5 2 (√(7 / 5)) (14 / 3) (14 / 3) (7 / 3) (√(3 / 2)) 3.5 3.5 3.5 (√2)
  (by norm_num) (by norm_num) (by norm_num) (by rw [sin_pi_div_two]; norm_num) (by rw [sin_pi_div_two]; norm_num)
  ⟨by rw [sin_pi_div_two]; norm_num, by rw [jkrogla 1 1 one_pos]; norm_num, by norm_num⟩
  ⟨by rw [sin_pi_div_two]; norm_num, by rw [jdisk 1 1 one_pos]; norm_num, by norm_num⟩
  ⟨by rw [sin_pi_div_two]; norm_num, by rw [jobroc]; norm_num, by norm_num⟩ (by positivity) (by positivity)
  (by positivity) (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- pomozno -/
theorem premik_gonga {m₁ m₂ L x x' g FL FD FL' FD' : ℝ} (hm : 0 < m₁) (hg : 0 < g) (hL : 0 < L) (hx : x < x')
    (h : Drog m₁ m₂ L x g FL FD) (h' : Drog m₁ m₂ L x' g FL' FD') : FL' < FL ∧ FD < FD' ∧ m₁ * g * x < m₁ * g * x' := by
  have e := drog_desno h
  have e' := drog_desno h'
  have k : 0 < m₁ * g := by positivity
  have k2 : m₁ * g * x < m₁ * g * x' := by gcongr
  have d : FL' * L < FL * L := by linarith
  have f := h.sile
  have f' := h'.sile
  have d2 := lt_of_mul_lt_mul_right d hL.le
  exact ⟨d2, by linarith, k2⟩

/-- Vprašanje o premiku gonga: gong dlje od levega stojala: večji navor okoli levega krajišča, večja sila desnega, manjša levega stojala.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-gong-napaka
besedilo: »Daljša ročica glede na levo stojalo poveča navor gonga okoli levega krajišča, ki ga mora uravnovesiti **desno** stojalo. Levo zato nosi manj.« -/
theorem kviz_gong_napaka (m₁ m₂ L x x' g FL FD FL' FD' : ℝ) (hm : 0 < m₁) (hg : 0 < g) (hL : 0 < L) (hx : x < x')
    (h : Drog m₁ m₂ L x g FL FD) (h' : Drog m₁ m₂ L x' g FL' FD') : m₁ * g * x < m₁ * g * x' ∧ FD < FD' ∧ FL' < FL :=
  ⟨(premik_gonga hm hg hL hx h h').2.2, (premik_gonga hm hg hL hx h h').2.1, (premik_gonga hm hg hL hx h h').1⟩

example := kviz_gong_napaka _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((gong _ _).2 ⟨rfl, rfl⟩)
  ((gong2 _ _).2 ⟨rfl, rfl⟩)

/-- Vprašanje o premiku gonga, razlaga: navori okoli desnega krajišča; večji x₁ da manjšo F_L.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-gong
besedilo: »Z osjo v desnem krajišču: $F_L L = m_1 g\,(L - x_1) + m_2 g\,\frac{L}{2}$. Ko $x_1$ raste, se $F_L$ zmanjša.« -/
theorem kviz_gong (m₁ m₂ L x x' g FL FD FL' FD' : ℝ) (hm : 0 < m₁) (hg : 0 < g) (hL : 0 < L) (hx : x < x')
    (h : Drog m₁ m₂ L x g FL FD) (h' : Drog m₁ m₂ L x' g FL' FD') :
    FL * L = m₁ * g * (L - x) + m₂ * g * (L / 2) ∧ FL' < FL := ⟨drog_desno h, (premik_gonga hm hg hL hx h h').1⟩

example := kviz_gong _ _ _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((gong _ _).2 ⟨rfl, rfl⟩)
  ((gong2 _ _).2 ⟨rfl, rfl⟩)

/-- Vprašanje o mobilu: obrnjeno razmerje da 3,0·0,60/0,40 = 4,5 namesto 2,0; v ravnovesju je masa na daljši ročici manjša.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-mobil-obrnjen
besedilo: »Obrnil si razmerje ročic. Zvonec na daljši ročici mora biti lažji, ne težji.« -/
theorem kviz_mobil_obrnjen (g : ℝ) (hg : 0 < g) : (3.0 * 0.60 / 0.40 : ℝ) = 4.5 ∧ ¬ Vzvod g 3.0 0.40 4.5 0.60 ∧
    ∀ m₁ a m₂ b : ℝ, 0 < m₁ → 0 < a → a < b → Vzvod g m₁ a m₂ b → m₂ < m₁ := by
  refine ⟨by norm_num, by rw [vzvod _ _ _ _ _ hg]; norm_num, fun m₁ a m₂ b h1 ha hb h => ?_⟩
  rw [vzvod _ _ _ _ _ hg] at h
  by_contra hh
  nlinarith

example := (kviz_mobil_obrnjen 10 (by norm_num)).2.2 3 0.4 2 0.6 (by norm_num) (by norm_num) (by norm_num)
  ((vzvod _ _ _ _ _ (by norm_num)).2 (by norm_num))

/-- Vprašanje o mobilu: enaki masi sta v ravnovesju natanko pri enakih ročicah.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-mobil-enaki
besedilo: »Enaki masi bi bili v ravnovesju le pri enakih ročicah.« -/
theorem kviz_mobil_enaki (g m a b : ℝ) (hg : 0 < g) (hm : 0 < m) : Vzvod g m a m b ↔ a = b := by
  rw [vzvod _ _ _ _ _ hg, mul_right_inj' hm.ne']

example := kviz_mobil_enaki 10 3 1 1 (by norm_num) (by norm_num)

/-- Vprašanje o mobilu, odgovor.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-mobil
besedilo: »$3{,}0\,\mathrm{kg} \cdot g \cdot 0{,}40\,\mathrm{m} = m \cdot g \cdot 0{,}60\,\mathrm{m}$, zato $m = \dfrac{3{,}0 \cdot 0{,}40}{0{,}60} = 2{,}0\,\mathrm{kg}$.« -/
theorem kviz_mobil (g m : ℝ) (hg : 0 < g) : (Vzvod g 3.0 0.40 m 0.60 ↔ 3.0 * g * 0.40 = m * g * 0.60) ∧
    (Vzvod g 3.0 0.40 m 0.60 ↔ m = 3.0 * 0.40 / 0.60) ∧ (3.0 * 0.40 / 0.60 : ℝ) = 2.0 := by
  refine ⟨(vzvod_simulacija g _ _ _ _ hg).1, ?_, by norm_num⟩
  rw [vzvod _ _ _ _ _ hg, eq_div_iff (by norm_num)]
  exact eq_comm

example := kviz_mobil 10 2 (by norm_num)

/-- Vztrajnostni moment dveh kroglic po 0,10 kg na krajiščih palice 0,40 m (os v sredini). -/
noncomputable def Jbobnar : ℝ := ∑ i : Fin 2, 0.10 * (![-(0.40 / 2), 0.40 / 2] i) ^ 2

/-- pomozno -/
theorem jbobnar : Jbobnar = 0.008 := by simp [Jbobnar, Fin.sum_univ_two]; norm_num

/-- Kviz o bobnarju: z razdaljo 0,40 m namesto 0,20 m dobiš 0,032.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-bobnar-dolzina
besedilo: »Vstavil si dolžino palice $0{,}40\,\mathrm{m}$. Razdalja kroglice od osi je pol manjša, $0{,}20\,\mathrm{m}$.« -/
theorem kviz_bobnar_dolzina : (2 * 0.10 * 0.40 ^ 2 : ℝ) = 0.032 ∧ Jbobnar ≠ 0.032 ∧ (0.40 / 2 : ℝ) = 0.20 := by
  rw [jbobnar]; norm_num

/-- Kviz o bobnarju: brez kvadrata razdalje dobiš 0,04.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-bobnar-kvadrat
besedilo: »Pozabil si kvadrirati razdaljo: $J = \sum m_i r_i^2$, ne $\sum m_i r_i$.« -/
theorem kviz_bobnar_kvadrat : (2 * 0.10 * 0.20 : ℝ) = 0.04 ∧ Jbobnar ≠ 0.04 ∧ Jbobnar = 0.10 * 0.20 ^ 2 + 0.10 * 0.20 ^ 2 := by
  rw [jbobnar]; norm_num

/-- Kviz o bobnarju: ena sama kroglica da 0,004.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-bobnar-ena
besedilo: »Upošteval si le eno kroglico. Vsaka prispeva svoj $m r^2$.« -/
theorem kviz_bobnar_ena : (0.10 * 0.20 ^ 2 : ℝ) = 0.004 ∧ Jbobnar = 2 * (0.10 * 0.20 ^ 2) ∧ Jbobnar ≠ 0.004 := by
  rw [jbobnar]; norm_num

/-- Kviz o bobnarju, odgovor.
trditev: FIZ-TEK-SS/vrtenje-in-navor#kviz-bobnar
besedilo: »$J = 2 \cdot 0{,}10\,\mathrm{kg} \cdot (0{,}20\,\mathrm{m})^2 = 0{,}008\,\mathrm{kg\,m^2}$.« -/
theorem kviz_bobnar : Jbobnar = 2 * 0.10 * 0.20 ^ 2 ∧ (2 * 0.10 * 0.20 ^ 2 : ℝ) = 0.008 := by
  rw [jbobnar]; norm_num

end Evklid.Lekcije.FIZ_TEK_SS.VrtenjeInNavor
