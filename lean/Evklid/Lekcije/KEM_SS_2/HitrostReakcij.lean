/-
vir: content/lessons/KEM-SS-2/hitrost-reakcij.md
sha256: abb7951d80b84618a50a1f2e007914e672a7ea8af66c95cccd6fe776ea266080
Model: koncentracije (mol/L), časi (s), prostornine (mL), energije (kJ/mol), temperature (°C, v porazdelitvi K) so realna
števila; enote so izpuščene. Povprečna hitrost je `hitrost c₀ c₁ Δt` = |c₁ − c₀|/Δt. Pravilo 10 °C je predpostavka: hitrost
pri T je `prav v₀ T₀ T` = v₀·2^((T − T₀)/10), čas pa je obratno sorazmeren s hitrostjo (v·t je stalen). Krivulja koncentracije
s slike je c(t) = 0,75 + 0,75·0,6^(t/120) (to je zapis iz risbe). Porazdelitev energije je sorazmerna √E·e^(−E/(RT)).
»Približno« je dokazano z mejami, ki ustrezajo zapisanim mestom.
Lean: x/0 = 0, zato imajo izreki s količniki pogoje > 0.
Ni v Leanu: teorija trkov (energija, usmerjenost), dejavniki hitrosti in delovanje katalizatorjev ter encimov (izkustvo);
hitrosti molekul 470 in 1760 m/s; deleži repov 4,19 %, 9,18 %, 17,75 % in 0,09 % (integral porazdelitve, v računih so podatki)
in podvojitev repa pri 50 kJ/mol; gole definicije hitrosti v = |Δc|/Δt in v = V/t (dokazane so posledice); da pravilo 10 °C
drži; vrstni red poskusov v kvizu; simulacija, risbe, analogija s klavirjem, vprašanja nalog, razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.HitrostReakcij

open Real

/-- Povprečna hitrost: velikost spremembe koncentracije, deljena s časom. -/
noncomputable def hitrost (c₀ c₁ dt : ℝ) : ℝ := |c₁ - c₀| / dt

/-- Hitrost po pravilu 10 °C: na vsakih 10 °C se podvoji. -/
noncomputable def prav (v₀ T₀ T : ℝ) : ℝ := v₀ * 2 ^ ((T - T₀) / 10)

/-- Elementi iz lekcije. -/
inductive El | H | O | Mg | Cl
  deriving DecidableEq

/-- Število atomov elementa e na eni strani enačbe: seznam (koeficient, formula). -/
def atomi (stran : List (ℕ × List (El × ℕ))) (e : El) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-! ## Energijski hrib -/

/-- 2 H₂O₂ → 2 H₂O + O₂: na obeh straneh je enako atomov vsakega elementa.
trditev: KEM-SS-2/hitrost-reakcij#h2o2-enacba
besedilo: »razkroj vodikovega peroksida, $\mathrm{2\,H_2O_2 \rightarrow 2\,H_2O + O_2}$« -/
theorem h2o2_enacba : ∀ e, atomi [(2, [(.H, 2), (.O, 2)])] e = atomi [(2, [(.H, 2), (.O, 1)]), (1, [(.O, 2)])] e := by
  intro e; cases e <;> decide

/-- Hrib z ravnjo reaktantov r, produktov p in vrhom h: če je vrh 75 nad reaktanti in so produkti 98 pod njimi, je
aktivacijska energija 75, sprememba energije −98, z obratne strani pa je hrib visok 75 + 98 = 173.
trditev: KEM-SS-2/hitrost-reakcij#hrib
besedilo: »Produkti so $98\,\mathrm{kJ/mol}$ pod reaktanti, toliko energije se sprosti (reakcijska entalpija $\Delta H = -98\,\mathrm{kJ/mol}$)« -/
theorem hrib (r p h : ℝ) (h1 : h - r = 75) (h2 : r - p = 98) : p - r = -98 ∧ p < r ∧ h - p = 173 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := hrib 0 (-98) 75 (by norm_num) (by norm_num)

/-! ## Razdrobljenost -/

/-- Kocka z robom a: površina 6a²; razrez na n³ kock z robom a/n ohrani prostornino, površina se poveča n-krat.
pomozno -/
theorem razrez (a n : ℝ) (hn : 0 < n) : n ^ 3 * (a / n) ^ 3 = a ^ 3 ∧ n ^ 3 * (6 * (a / n) ^ 2) = n * (6 * a ^ 2) := by
  constructor <;> field_simp

/-- Kocka z robom 2: površina 24; 8 kock z robom 1 ima enako prostornino in površino 48.
trditev: KEM-SS-2/hitrost-reakcij#kocka
besedilo: »Njena površina je $6 \cdot 4 = 24$, torej $24\,\mathrm{cm^2}$. Razrežemo jo na $8$ kock z robom $1\,\mathrm{cm}$: snovi je enako, površina pa je $8 \cdot 6 = 48$, torej $48\,\mathrm{cm^2}$.« -/
theorem kocka : (6 * 2 ^ 2 : ℝ) = 6 * 4 ∧ (6 * 4 : ℝ) = 24 ∧ (8 * 1 ^ 3 : ℝ) = 2 ^ 3 ∧ (8 * (6 * 1 ^ 2) : ℝ) = 8 * 6 ∧
    (8 * 6 : ℝ) = 48 := by norm_num

/-- V istem prostoru V je pri dvakratni koncentraciji (c = n/V) dvakrat več delcev.
trditev: KEM-SS-2/hitrost-reakcij#dvakrat-delcev
besedilo: »V istem prostoru je dvakrat več delcev kisline« -/
theorem dvakrat_delcev (n₁ n₂ V : ℝ) (hV : 0 < V) (h1 : n₁ / V = 1) (h2 : n₂ / V = 2) : n₂ = 2 * n₁ := by
  rw [div_eq_iff hV.ne'] at h1 h2
  linarith

example := dvakrat_delcev 1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Temperatura -/

/-- Povprečna hitrost delcev je sorazmerna √T (T v K): z 20 °C na 30 °C se poveča za približno 2 %.
trditev: KEM-SS-2/hitrost-reakcij#dva-odstotka
besedilo: »Pri segrevanju z $20\,^\circ\mathrm{C}$ na $30\,^\circ\mathrm{C}$ se delci gibljejo le približno $2\,\%$ hitreje.« -/
theorem dva_odstotka (k : ℝ) (hk : 0 < k) : |k * √(30 + 273.15) / (k * √(20 + 273.15)) - 1.02| < 0.005 := by
  rw [mul_div_mul_left _ _ hk.ne', ← Real.sqrt_div (by norm_num)]
  have h1 : 1.016 < √((30 + 273.15) / (20 + 273.15) : ℝ) := by
    apply Real.lt_sqrt_of_sq_lt; norm_num
  have h2 : √((30 + 273.15) / (20 + 273.15) : ℝ) < 1.018 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

example := dva_odstotka 1 (by norm_num)

/-- Vrh porazdelitve √E·e^(−E/a), a = RT, je pri E = a/2.
pomozno -/
theorem vrh_splosno (a E : ℝ) (ha : 0 < a) (hE : 0 ≤ E) : √E * exp (-E / a) ≤ √(a / 2) * exp (-(a / 2) / a) := by
  have key : E * exp (-(2 * E) / a) ≤ a / 2 * exp (-1) := by
    have h := Real.add_one_le_exp (2 * E / a - 1)
    have h1 : 2 * E / a ≤ exp (2 * E / a - 1) := by linarith
    have h2 : 2 * E / a * exp (-(2 * E / a)) ≤ exp (2 * E / a - 1) * exp (-(2 * E / a)) :=
      mul_le_mul_of_nonneg_right h1 (exp_pos _).le
    rw [← Real.exp_add, show 2 * E / a - 1 + -(2 * E / a) = -1 by ring] at h2
    have h3 := mul_le_mul_of_nonneg_left h2 (show 0 ≤ a / 2 by positivity)
    rw [show -(2 * E) / a = -(2 * E / a) by ring]
    calc E * exp (-(2 * E / a)) = a / 2 * (2 * E / a * exp (-(2 * E / a))) := by field_simp
      _ ≤ _ := h3
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, mul_pow, Real.sq_sqrt hE, Real.sq_sqrt (by positivity), ← Real.exp_nat_mul, ← Real.exp_nat_mul]
  rw [show ((2 : ℕ) : ℝ) * (-E / a) = -(2 * E) / a by push_cast; ring,
    show ((2 : ℕ) : ℝ) * (-(a / 2) / a) = -1 by push_cast; field_simp]
  exact key
where
  le_of_sq_le_sq {x y : ℝ} (h : x ^ 2 ≤ y ^ 2) (hy : 0 ≤ y) : x ≤ y := by
    by_contra hc
    push Not at hc
    nlinarith

/-- Vrh porazdelitve energije pri 20 °C (R = 0,008314 kJ/(mol·K)) je pri RT/2 ≈ 1,2 kJ/mol.
trditev: KEM-SS-2/hitrost-reakcij#vrh-porazdelitve
besedilo: »vrh krivulje je pri približno $1{,}2\,\mathrm{kJ/mol}$« -/
theorem vrh_porazdelitve : ∃ E₀ : ℝ, |E₀ - 1.2| < 0.05 ∧ ∀ E : ℝ, 0 ≤ E →
    √E * exp (-E / (0.008314 * (20 + 273.15))) ≤ √E₀ * exp (-E₀ / (0.008314 * (20 + 273.15))) := by
  refine ⟨0.008314 * (20 + 273.15) / 2, by norm_num [abs_lt], ?_⟩
  intro E hE
  exact vrh_splosno _ E (by norm_num) hE

/-- Rep zraste s 4,19 % na 9,18 %: več kot dvakrat.
trditev: KEM-SS-2/hitrost-reakcij#rep-dvakrat
besedilo: »rep pa zraste na $9{,}18\,\%$, več kot dvakrat« -/
theorem rep_dvakrat : 2 * 4.19 < (9.18 : ℝ) := by norm_num

/-! ## Povprečna hitrost -/

/-- Reaktant (c₁ < c₀): Δc je negativna, hitrost z absolutno vrednostjo je pozitivna in enaka (c₀ − c₁)/Δt.
trditev: KEM-SS-2/hitrost-reakcij#predznak
besedilo: »Ker se koncentracija reaktanta zmanjšuje, je $\Delta c$ negativna; absolutno vrednost pišemo, da je hitrost pozitivna.« -/
theorem predznak (c₀ c₁ dt : ℝ) (h : c₁ < c₀) (ht : 0 < dt) :
    c₁ - c₀ < 0 ∧ 0 < hitrost c₀ c₁ dt ∧ hitrost c₀ c₁ dt = (c₀ - c₁) / dt := by
  have h1 : c₁ - c₀ < 0 := by linarith
  have h2 : hitrost c₀ c₁ dt = (c₀ - c₁) / dt := by rw [hitrost, abs_of_neg h1]; ring
  exact ⟨h1, by rw [h2]; exact div_pos (by linarith) ht, h2⟩

example := predznak 1.5 1.2 120 (by norm_num) (by norm_num)

/-- Mg + 2 HCl → MgCl₂ + H₂: porabljeni HCl (x) in nastali H₂ (y) v času dt; iz ohranitve vodika 1·x = 2·y je
hitrost porabe kisline dvakratna hitrost nastajanja vodika.
trditev: KEM-SS-2/hitrost-reakcij#dvakrat-hitreje
besedilo: »pri $\mathrm{Mg + 2\,HCl \rightarrow MgCl_2 + H_2}$ se kislina porablja dvakrat hitreje (v molih), kot nastaja vodik.« -/
theorem dvakrat_hitreje (x y dt : ℝ) (hH : 1 * x = 2 * y) :
    x / dt = 2 * (y / dt) ∧
    ∀ e, atomi [(1, [(.Mg, 1)]), (2, [(.H, 1), (.Cl, 1)])] e = atomi [(1, [(.Mg, 1), (.Cl, 2)]), (1, [(.H, 2)])] e := by
  constructor
  · rw [← mul_div_assoc, ← hH, one_mul]
  · intro e; cases e <;> decide

example := dvakrat_hitreje 2 1 1 (by norm_num)

/-- Krivulja koncentracije kisline s slike. -/
noncomputable def c (t : ℝ) : ℝ := 0.75 + 0.75 * 0.6 ^ (t / 120)

/-- Krivulja gre skozi meritve 1,50, 1,20, 1,02, v vsakem naslednjem enako dolgem intervalu pade za manj in se bliža 0,75 (limita).
trditev: KEM-SS-2/hitrost-reakcij#graf-meritve
besedilo: »koncentracija kisline pada vedno počasneje in se približuje $0{,}75\,\mathrm{mol/L}$« -/
theorem graf_meritve : c 0 = 1.50 ∧ c 120 = 1.20 ∧ c 240 = 1.02 ∧ StrictAnti c ∧
    c 120 - c 240 < c 0 - c 120 ∧ (∀ t d, 0 < d → c (t + d) - c (t + 2 * d) < c t - c (t + d)) ∧ Filter.Tendsto c Filter.atTop (nhds 0.75) := by
  have h0 : c 0 = 1.50 := by norm_num [c]
  have h1 : c 120 = 1.20 := by norm_num [c]
  have h2 : c 240 = 1.02 := by
    unfold c; rw [show (240 : ℝ) / 120 = (2 : ℕ) by norm_num, Real.rpow_natCast]; norm_num
  refine ⟨h0, h1, h2, ?_, by rw [h0, h1, h2]; norm_num, ?_, ?_⟩
  · intro x y hxy
    have : (0.6 : ℝ) ^ (y / 120) < 0.6 ^ (x / 120) :=
      Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) (by linarith)
    unfold c; linarith
  · intro t d hd
    have r1 : (0.6 : ℝ) ^ (d / 120) < 1 := Real.rpow_lt_one (by norm_num) (by norm_num) (by linarith)
    have a0 : 0 < (0.6 : ℝ) ^ (t / 120) := Real.rpow_pos_of_pos (by norm_num) _
    have e1 : (0.6 : ℝ) ^ ((t + d) / 120) = 0.6 ^ (t / 120) * 0.6 ^ (d / 120) := by
      rw [← Real.rpow_add (by norm_num)]; congr 1; ring
    have e2 : (0.6 : ℝ) ^ ((t + 2 * d) / 120) = 0.6 ^ (t / 120) * 0.6 ^ (d / 120) * 0.6 ^ (d / 120) := by
      rw [← Real.rpow_add (by norm_num), ← Real.rpow_add (by norm_num)]; congr 1; ring
    unfold c
    rw [e1, e2]
    nlinarith [mul_pos a0 (mul_pos (sub_pos.2 r1) (sub_pos.2 r1))]
  · have h : Filter.Tendsto (fun t : ℝ => (0.6 : ℝ) ^ (t / 120)) Filter.atTop (nhds 0) :=
      (tendsto_rpow_atTop_of_base_lt_one 0.6 (by norm_num) (by norm_num)).comp
        (Filter.tendsto_id.atTop_div_const (by norm_num))
    have := (h.const_mul 0.75).const_add 0.75
    rw [mul_zero, add_zero] at this
    exact this

example := graf_meritve.2.2.2.2.2.1 120 120 (by norm_num)

/-- Prvi interval: padec 0,30, hitrost 0,0025.
trditev: KEM-SS-2/hitrost-reakcij#graf-prvi
besedilo: »V prvem intervalu je padec $0{,}30\,\mathrm{mol/L}$, hitrost pa $0{,}0025\,\mathrm{mol/(L \cdot s)}$.« -/
theorem graf_prvi : c 0 - c 120 = 0.30 ∧ hitrost (c 0) (c 120) 120 = 0.0025 := by
  obtain ⟨h0, h1, -⟩ := graf_meritve
  rw [h0, h1]; norm_num [hitrost, abs_of_neg]

/-- Interval od 480 s do 600 s: hitrost je na štiri decimalke 0,0003.
trditev: KEM-SS-2/hitrost-reakcij#graf-zadnji
besedilo: »tam je hitrost le še $0{,}0003\,\mathrm{mol/(L \cdot s)}$.« -/
theorem graf_zadnji : |hitrost (c 480) (c 600) 120 - 0.0003| < 0.00005 := by
  have h1 : c 480 = 0.75 + 0.75 * 0.6 ^ 4 := by
    unfold c; rw [show (480 : ℝ) / 120 = (4 : ℕ) by norm_num, Real.rpow_natCast]
  have h2 : c 600 = 0.75 + 0.75 * 0.6 ^ 5 := by
    unfold c; rw [show (600 : ℝ) / 120 = (5 : ℕ) by norm_num, Real.rpow_natCast]
  rw [h1, h2, (predznak _ _ 120 (by norm_num) (by norm_num)).2.2, abs_lt]
  norm_num

/-! ## Primer 1 -/

/-- Trak: 45/30 = 1,5.
trditev: KEM-SS-2/hitrost-reakcij#p1-trak
besedilo: »$v_\mathrm{trak} = \dfrac{45\,\mathrm{mL}}{30\,\mathrm{s}} = 1{,}5\,\mathrm{mL/s}$« -/
theorem p1_trak (v V t : ℝ) (hv : v * t = V) (hV : V = 45) (ht : t = 30) : v = 45 / 30 ∧ v = 1.5 := by
  subst hV ht; constructor <;> linarith

example := p1_trak 1.5 45 30 (by norm_num) rfl rfl

/-- Prah: 45/9 = 5; enaka prostornina v krajšem času pomeni večjo hitrost (splošno).
trditev: KEM-SS-2/hitrost-reakcij#p1-prah
besedilo: »$v_\mathrm{prah} = \dfrac{45\,\mathrm{mL}}{9\,\mathrm{s}} = 5\,\mathrm{mL/s}$; enaka prostornina v krajšem času pomeni večjo hitrost.« -/
theorem p1_prah : (45 / 9 : ℝ) = 5 ∧ ∀ V t₁ t₂ : ℝ, 0 < V → 0 < t₁ → t₁ < t₂ → V / t₂ < V / t₁ := by
  refine ⟨by norm_num, ?_⟩
  intro V t₁ t₂ hV h1 h2
  exact div_lt_div_of_pos_left hV h1 h2

example := p1_prah.2 45 9 30 (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje 5/1,5 ≈ 3,3; pri enaki prostornini je razmerje hitrosti obratno razmerje časov 30/9.
trditev: KEM-SS-2/hitrost-reakcij#p1-razmerje
besedilo: »Razmerje: $\dfrac{5}{1{,}5} \approx 3{,}3$« -/
theorem p1_razmerje : |(5 / 1.5 : ℝ) - 3.3| < 0.05 ∧ ∀ V : ℝ, 0 < V → V / 9 / (V / 30) = 30 / 9 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  intro V hV; field_simp

example := p1_razmerje.2 45 (by norm_num)

/-- Odgovor: 1,5 in 5 mL/s, prah približno 3,3-krat hitreje.
trditev: KEM-SS-2/hitrost-reakcij#p1-odgovor
besedilo: »Odgovor: trak daje $1{,}5\,\mathrm{mL/s}$, prah $5\,\mathrm{mL/s}$ vodika, torej je reakcija s prahom približno $3{,}3$-krat hitrejša.« -/
theorem p1_odgovor (vt vp : ℝ) (ht : vt * 30 = 45) (hp : vp * 9 = 45) : vt = 1.5 ∧ vp = 5 ∧ |vp / vt - 3.3| < 0.05 := by
  have h1 : vt = 1.5 := by linarith
  have h2 : vp = 5 := by linarith
  subst h1 h2
  exact ⟨rfl, rfl, by norm_num [abs_lt]⟩

example := p1_odgovor 1.5 5 (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Prvi interval: |1,20 − 1,50| = 0,30.
trditev: KEM-SS-2/hitrost-reakcij#p2-dc1
besedilo: »Prvi interval: $|\Delta c| = 1{,}50 - 1{,}20 = 0{,}30$, torej $0{,}30\,\mathrm{mol/L}$« -/
theorem p2_dc1 : |(1.20 - 1.50 : ℝ)| = 1.50 - 1.20 ∧ (1.50 - 1.20 : ℝ) = 0.30 := by
  rw [abs_of_neg (by norm_num)]; norm_num

/-- v₁ = 0,30/120 = 0,0025.
trditev: KEM-SS-2/hitrost-reakcij#p2-v1
besedilo: »$v_1 = \dfrac{0{,}30\,\mathrm{mol/L}}{120\,\mathrm{s}} = 0{,}0025\,\mathrm{mol/(L \cdot s)}$« -/
theorem p2_v1 : hitrost 1.50 1.20 120 = 0.30 / 120 ∧ hitrost 1.50 1.20 120 = 0.0025 := by
  rw [hitrost, p2_dc1.1]; norm_num

/-- Drugi interval: |1,02 − 1,20| = 0,18.
trditev: KEM-SS-2/hitrost-reakcij#p2-dc2
besedilo: »Drugi interval: $|\Delta c| = 1{,}20 - 1{,}02 = 0{,}18$, torej $0{,}18\,\mathrm{mol/L}$.« -/
theorem p2_dc2 : |(1.02 - 1.20 : ℝ)| = 1.20 - 1.02 ∧ (1.20 - 1.02 : ℝ) = 0.18 := by
  rw [abs_of_neg (by norm_num)]; norm_num

/-- v₂ = 0,18/120 = 0,0015.
trditev: KEM-SS-2/hitrost-reakcij#p2-v2
besedilo: »$v_2 = \dfrac{0{,}18\,\mathrm{mol/L}}{120\,\mathrm{s}} = 0{,}0015\,\mathrm{mol/(L \cdot s)}$.« -/
theorem p2_v2 : hitrost 1.20 1.02 120 = 0.18 / 120 ∧ hitrost 1.20 1.02 120 = 0.0015 := by
  rw [hitrost, p2_dc2.1]; norm_num

/-- Odgovor: 0,0025 v prvih dveh minutah, 0,0015 v naslednjih dveh (120 s = 2 min), hitrost se zmanjša.
trditev: KEM-SS-2/hitrost-reakcij#p2-odgovor
besedilo: »Odgovor: v prvih dveh minutah se kislina porablja s hitrostjo $0{,}0025\,\mathrm{mol/(L \cdot s)}$, v naslednjih dveh le $0{,}0015\,\mathrm{mol/(L \cdot s)}$.« -/
theorem p2_odgovor : (2 * 60 : ℝ) = 120 ∧ hitrost 1.50 1.20 (2 * 60) = 0.0025 ∧ hitrost 1.20 1.02 (2 * 60) = 0.0015 ∧
    hitrost 1.20 1.02 (2 * 60) < hitrost 1.50 1.20 (2 * 60) := by
  have e : (2 * 60 : ℝ) = 120 := by norm_num
  rw [e, p2_v1.2, p2_v2.2]; norm_num

/-! ## Primer 3: pravilo 10 °C -/

/-- Pravilo 10 °C za k korakov: hitrost se poveča 2ᵏ-krat, čas (v·t stalen) pa 2ᵏ-krat skrajša.
pomozno -/
theorem koraki (v₀ T₀ t₀ t : ℝ) (k : ℕ) (hv : 0 < v₀) (h : prav v₀ T₀ (T₀ + 10 * k) * t = v₀ * t₀) :
    prav v₀ T₀ (T₀ + 10 * k) = 2 ^ k * v₀ ∧ t = t₀ / 2 ^ k := by
  have e : prav v₀ T₀ (T₀ + 10 * k) = 2 ^ k * v₀ := by
    unfold prav
    rw [show (T₀ + 10 * k - T₀) / 10 = (k : ℝ) by ring, Real.rpow_natCast, mul_comm]
  refine ⟨e, ?_⟩
  rw [e] at h
  rw [eq_div_iff (by positivity)]
  have : v₀ * (t * 2 ^ k) = v₀ * t₀ := by linarith
  exact mul_left_cancel₀ hv.ne' this

/-- Na vsakih +10 °C se hitrost po pravilu podvoji, čas pa razpolovi.
trditev: KEM-SS-2/hitrost-reakcij#pravilo
besedilo: »Vsakih $+10\,^\circ\mathrm{C}$ se hitrost približno podvoji, zato se čas razpolovi.« -/
theorem pravilo (v₀ T₀ T t t' : ℝ) (hv : 0 < v₀) (h : prav v₀ T₀ (T + 10) * t' = prav v₀ T₀ T * t) :
    prav v₀ T₀ (T + 10) = 2 * prav v₀ T₀ T ∧ t' = t / 2 := by
  have e : prav v₀ T₀ (T + 10) = 2 * prav v₀ T₀ T := by
    unfold prav
    rw [show (T + 10 - T₀) / 10 = (T - T₀) / 10 + 1 by ring, Real.rpow_add (by norm_num), Real.rpow_one]; ring
  refine ⟨e, ?_⟩
  have hp : 0 < prav v₀ T₀ T := by unfold prav; positivity
  rw [e] at h
  have : prav v₀ T₀ T * (2 * t') = prav v₀ T₀ T * t := by linarith
  have := mul_left_cancel₀ hp.ne' this
  linarith

example := pravilo 1 20 20 80 40 (by norm_num) (by norm_num [prav])

/-- Z 20 °C na 40 °C sta dva koraka, hitrost je 4-kratna.
trditev: KEM-SS-2/hitrost-reakcij#p3-stirikrat
besedilo: »Z $20\,^\circ\mathrm{C}$ na $40\,^\circ\mathrm{C}$ sta dva koraka po $10\,^\circ\mathrm{C}$, hitrost se poveča $2 \cdot 2 = 4$-krat.« -/
theorem p3_stirikrat (v₀ : ℝ) : (40 - 20 : ℝ) = 2 * 10 ∧ prav v₀ 20 40 = 2 * 2 * v₀ ∧ (2 * 2 : ℝ) = 4 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  unfold prav
  rw [show ((40 : ℝ) - 20) / 10 = (2 : ℕ) by norm_num, Real.rpow_natCast]; ring

/-- Čas je obratno sorazmeren s hitrostjo: 80/4 = 20 s.
trditev: KEM-SS-2/hitrost-reakcij#p3-cas
besedilo: »Čas je obratno sorazmeren s hitrostjo: $t_2 = \dfrac{80\,\mathrm{s}}{4} = 20\,\mathrm{s}$.« -/
theorem p3_cas (v₀ t₂ : ℝ) (hv : 0 < v₀) (h : prav v₀ 20 40 * t₂ = v₀ * 80) : t₂ = 80 / 4 ∧ t₂ = 20 := by
  rw [(p3_stirikrat v₀).2.1] at h
  have : v₀ * (4 * t₂) = v₀ * 80 := by linarith
  have := mul_left_cancel₀ hv.ne' this
  constructor <;> linarith

example := p3_cas 1 20 (by norm_num) (by rw [(p3_stirikrat 1).2.1]; norm_num)

/-- (b): 80/10 = 8-krat krajši čas pomeni 8-krat večjo hitrost.
trditev: KEM-SS-2/hitrost-reakcij#p3-osemkrat
besedilo: »Za (b): čas se mora skrajšati $\dfrac{80\,\mathrm{s}}{10\,\mathrm{s}} = 8$-krat.« -/
theorem p3_osemkrat (v₀ v : ℝ) (h : v * 10 = v₀ * 80) : (80 / 10 : ℝ) = 8 ∧ v = 8 * v₀ := by
  constructor <;> linarith

example := p3_osemkrat 1 8 (by norm_num)

/-- Po pravilu je hitrost 8-kratna natanko pri 30 °C višji temperaturi (tri podvojitve).
trditev: KEM-SS-2/hitrost-reakcij#p3-tri-podvojitve
besedilo: »$8 = 2 \cdot 2 \cdot 2$, torej potrebujemo tri podvojitve, to je $3 \cdot 10\,^\circ\mathrm{C} = 30\,^\circ\mathrm{C}$ več.« -/
theorem p3_tri_podvojitve (v₀ dT : ℝ) (hv : 0 < v₀) : (8 : ℝ) = 2 * 2 * 2 ∧ (3 * 10 : ℝ) = 30 ∧
    (prav v₀ 20 (20 + dT) = 8 * v₀ ↔ dT = 30) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  unfold prav
  rw [show (20 + dT - 20) / 10 = dT / 10 by ring, mul_comm 8, mul_right_inj' hv.ne',
    show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, Real.rpow_right_inj (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

example := p3_tri_podvojitve 1 30 (by norm_num)

/-- (b), rezultat: čas 10 s dosežemo po pravilu natanko pri T₃ = 20 + 30 = 50 °C.
trditev: KEM-SS-2/hitrost-reakcij#p3-temperatura
besedilo: »$T_3 = 20\,^\circ\mathrm{C} + 30\,^\circ\mathrm{C} = 50\,^\circ\mathrm{C}$.« -/
theorem p3_temperatura (v₀ T : ℝ) (hv : 0 < v₀) : (20 + 30 : ℝ) = 50 ∧ (prav v₀ 20 T * 10 = v₀ * 80 ↔ T = 50) := by
  refine ⟨by norm_num, ?_⟩
  have h := (p3_tri_podvojitve v₀ (T - 20) hv).2.2
  rw [show 20 + (T - 20) = T by ring] at h
  constructor
  · intro h1
    have := h.1 (by linarith)
    linarith
  · intro h1
    have := h.2 (by linarith)
    linarith

example := p3_temperatura 1 50 (by norm_num)

/-- (c): pet korakov po 10 °C, hitrost 32-kratna.
trditev: KEM-SS-2/hitrost-reakcij#p3-petkrat
besedilo: »Za (c): razlika $50\,^\circ\mathrm{C}$ je pet korakov, pravilo bi napovedalo $2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$-krat hitrejše šumenje.« -/
theorem p3_petkrat (v₀ : ℝ) : (50 - 0 : ℝ) = 5 * 10 ∧ prav v₀ 0 50 = 2 * 2 * 2 * 2 * 2 * v₀ ∧ (2 * 2 * 2 * 2 * 2 : ℝ) = 32 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  unfold prav
  rw [show ((50 : ℝ) - 0) / 10 = (5 : ℕ) by norm_num, Real.rpow_natCast]; ring

/-- Poskus: sredini 150 s (2–3 min) in 25 s (20–30 s), 6-krat hitreje; faktor q na 10 °C (q⁵ = 6) je približno 1,4.
trditev: KEM-SS-2/hitrost-reakcij#p3-poskus
besedilo: »Poskus s srednjima vrednostma $150\,\mathrm{s}$ in $25\,\mathrm{s}$ da $\dfrac{150\,\mathrm{s}}{25\,\mathrm{s}} = 6$-krat hitreje, veliko manj kot $32$-krat: približno $1{,}4$-krat na vsakih $10\,^\circ\mathrm{C}$ namesto $2$-krat.« -/
theorem p3_poskus (q : ℝ) (hq : 0 < q) (h : q ^ 5 = 6) : ((2 * 60 + 3 * 60) / 2 : ℝ) = 150 ∧ ((20 + 30) / 2 : ℝ) = 25 ∧
    (150 / 25 : ℝ) = 6 ∧ (6 : ℝ) < 32 ∧ |q - 1.4| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]
  constructor
  · by_contra hc
    have : q ^ 5 ≤ 1.35 ^ 5 := pow_le_pow_left₀ hq.le (by linarith) 5
    norm_num [h] at this
  · by_contra hc
    have : (1.45 : ℝ) ^ 5 ≤ q ^ 5 := pow_le_pow_left₀ (by norm_num) (by linarith) 5
    norm_num [h] at this

example := p3_poskus (6 ^ (1 / 5 : ℝ)) (by positivity) (by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num)

/-- Odgovor: pri 40 °C 20 s, za 10 s 50 °C.
trditev: KEM-SS-2/hitrost-reakcij#p3-odgovor
besedilo: »po pravilu bi tableta pri $40\,^\circ\mathrm{C}$ šumela okoli $20\,\mathrm{s}$, za $10\,\mathrm{s}$ pa bi potrebovali približno $50\,^\circ\mathrm{C}$.« -/
theorem p3_odgovor (v₀ t₂ T₃ : ℝ) (hv : 0 < v₀) (h2 : prav v₀ 20 40 * t₂ = v₀ * 80) (h3 : prav v₀ 20 T₃ * 10 = v₀ * 80) :
    t₂ = 20 ∧ T₃ = 50 :=
  ⟨(p3_cas v₀ t₂ hv h2).2, (p3_temperatura v₀ T₃ hv).2.1 h3⟩

example := p3_odgovor 1 20 50 (by norm_num) (by rw [(p3_stirikrat 1).2.1]; norm_num)
  ((p3_temperatura 1 50 (by norm_num)).2.2 rfl)

/-! ## Primer 4 -/

/-- Reaktanti na r, produkti na p, vrhova h (brez) in k (s platino): hrib je nižji za 75 − 49 = 26, sproščena energija r − p je
v obeh primerih ista (98).
trditev: KEM-SS-2/hitrost-reakcij#p4-hrib
besedilo: »$75 - 49 = 26$: platina zniža hrib za $26\,\mathrm{kJ/mol}$. Sprosti se enako, $98\,\mathrm{kJ/mol}$, ker reaktanti in produkti ostanejo na istih višinah.« -/
theorem p4_hrib (r p h k : ℝ) (h1 : h - r = 75) (h2 : k - r = 49) (h3 : r - p = 98) :
    h - k = 75 - 49 ∧ h - k = 26 ∧ (h - p) - (h - r) = 98 ∧ (k - p) - (k - r) = 98 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := p4_hrib 0 (-98) 75 49 (by norm_num) (by norm_num) (by norm_num)

/-- Rep: 17,75/4,19 ≈ 4,2; hrib nižji za 10 − 6 = 4.
trditev: KEM-SS-2/hitrost-reakcij#p4-rep
besedilo: »rep zraste s $4{,}19\,\%$ na $17{,}75\,\%$, to je $\dfrac{17{,}75}{4{,}19} \approx 4{,}2$-krat, čeprav se hrib zniža le za $4\,\mathrm{kJ/mol}$.« -/
theorem p4_rep : |(17.75 / 4.19 : ℝ) - 4.2| < 0.05 ∧ (10 - 6 : ℝ) = 4 := by norm_num [abs_lt]

/-! ## Preveri se -/

/-- Kviz diagram: 60 je višina od ničle; od ravni reaktantov (20) je 40.
trditev: KEM-SS-2/hitrost-reakcij#kd-60
besedilo: »Aktivacijska energija se meri od ravni reaktantov, ki so pri $20\,\mathrm{kJ/mol}$.« -/
theorem kd_60 (vrh reaktanti : ℝ) (h1 : vrh = 60) (h2 : reaktanti = 20) : vrh - reaktanti = 40 ∧ vrh - reaktanti ≠ 60 := by
  subst h1 h2; norm_num

example := kd_60 60 20 rfl rfl

/-- Kviz diagram: brez katalizatorja je vrh pri 120, reaktanti pri 20: 100.
trditev: KEM-SS-2/hitrost-reakcij#kd-100
besedilo: »To je aktivacijska energija brez katalizatorja (polna krivulja).« -/
theorem kd_100 : (120 - 20 : ℝ) = 100 ∧ (100 : ℝ) ≠ 60 - 20 := by norm_num

/-- Kviz diagram: razlika med reaktanti (20) in produkti (−60) je 80, enaka po obeh poteh (vrhova 120 in 60).
trditev: KEM-SS-2/hitrost-reakcij#kd-80
besedilo: »To je sproščena energija, razlika med reaktanti in produkti. Katalizator je ne spremeni.« -/
theorem kd_80 : (20 - (-60) : ℝ) = 80 ∧ ((120 - (-60)) - (120 - 20) : ℝ) = 80 ∧ ((60 - (-60)) - (60 - 20) : ℝ) = 80 := by norm_num

/-- Kviz diagram: 60 − 20 = 40.
trditev: KEM-SS-2/hitrost-reakcij#kd-40
besedilo: »Črtkana krivulja ima vrh pri $60\,\mathrm{kJ/mol}$, reaktanti so pri $20\,\mathrm{kJ/mol}$: $60 - 20 = 40$, torej $40\,\mathrm{kJ/mol}$.« -/
theorem kd_40 (Ea : ℝ) (h : 20 + Ea = 60) : Ea = 60 - 20 ∧ Ea = 40 := by constructor <;> linarith

example := kd_40 40 (by norm_num)

/-- Kviz hitrost: v prvi minuti je 0,0050, v drugi drugačna.
trditev: KEM-SS-2/hitrost-reakcij#kh-prva
besedilo: »To je hitrost v prvi minuti. Hitrost ni ves čas enaka.« -/
theorem kh_prva : hitrost 0.80 0.50 60 = 0.0050 ∧ hitrost 0.50 0.32 60 ≠ hitrost 0.80 0.50 60 := by
  rw [hitrost, hitrost, abs_of_neg (by norm_num), abs_of_neg (by norm_num)]; norm_num

/-- Kviz hitrost: 0,18 je samo sprememba koncentracije.
trditev: KEM-SS-2/hitrost-reakcij#kh-sprememba
besedilo: »To je le sprememba koncentracije v drugi minuti. Hitrost je sprememba, deljena s časom.« -/
theorem kh_sprememba : |(0.32 - 0.50 : ℝ)| = 0.18 ∧ hitrost 0.50 0.32 60 ≠ 0.18 := by
  rw [hitrost, abs_of_neg (by norm_num)]; norm_num

/-- Kviz hitrost: povprečje čez obe minuti je 0,0040.
trditev: KEM-SS-2/hitrost-reakcij#kh-obe
besedilo: »To je povprečje čez obe minuti skupaj. Vprašanje sprašuje samo po drugi minuti.« -/
theorem kh_obe : hitrost 0.80 0.32 120 = 0.0040 ∧ hitrost 0.80 0.32 120 ≠ hitrost 0.50 0.32 60 := by
  rw [hitrost, hitrost, abs_of_neg (by norm_num), abs_of_neg (by norm_num)]; norm_num

/-- Kviz hitrost: 0,18/60 = 0,0030.
trditev: KEM-SS-2/hitrost-reakcij#kh
besedilo: »V drugi minuti je $|\Delta c| = 0{,}50 - 0{,}32 = 0{,}18$, torej $v = \dfrac{0{,}18\,\mathrm{mol/L}}{60\,\mathrm{s}} = 0{,}0030\,\mathrm{mol/(L \cdot s)}$.« -/
theorem kh : |(0.32 - 0.50 : ℝ)| = 0.50 - 0.32 ∧ (0.50 - 0.32 : ℝ) = 0.18 ∧ hitrost 0.50 0.32 60 = 0.18 / 60 ∧
    hitrost 0.50 0.32 60 = 0.0030 := by
  rw [hitrost, abs_of_neg (by norm_num)]; norm_num

/-- Kviz pravilo: trikrat hitreje bi dalo 40 s; prav je 2·2·2 = 8-krat.
trditev: KEM-SS-2/hitrost-reakcij#kp-40
besedilo: »Tri korake po $10\,^\circ\mathrm{C}$ si štel kot trikrat hitrejšo reakcijo. Vsak korak hitrost podvoji: $2 \cdot 2 \cdot 2 = 8$.« -/
theorem kp_40 : (120 / 3 : ℝ) = 40 ∧ (2 * 2 * 2 : ℝ) = 8 ∧ prav 1 20 50 = 8 ∧ (120 / 8 : ℝ) ≠ 40 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  unfold prav
  rw [show ((50 : ℝ) - 20) / 10 = (3 : ℕ) by norm_num, Real.rpow_natCast]; norm_num

/-- Kviz pravilo: dve podvojitvi dasta 30 s, z 20 na 50 °C pa so tri.
trditev: KEM-SS-2/hitrost-reakcij#kp-30
besedilo: »To sta le dve podvojitvi, potrebne so tri.« -/
theorem kp_30 : (120 / 2 ^ 2 : ℝ) = 30 ∧ (50 - 20 : ℝ) = 3 * 10 ∧ (120 / 2 ^ 3 : ℝ) ≠ 30 := by norm_num

/-- Kviz pravilo: pri višji temperaturi je čas po pravilu krajši.
trditev: KEM-SS-2/hitrost-reakcij#kp-360
besedilo: »Pri višji temperaturi je reakcija hitrejša, zato traja manj časa, ne več.« -/
theorem kp_360 (v₀ T₀ T T' t t' : ℝ) (hv : 0 < v₀) (hT : T < T') (ht : 0 < t)
    (h : prav v₀ T₀ T' * t' = prav v₀ T₀ T * t) : prav v₀ T₀ T < prav v₀ T₀ T' ∧ t' < t := by
  have hp : 0 < prav v₀ T₀ T := by unfold prav; positivity
  have h1 : prav v₀ T₀ T < prav v₀ T₀ T' := by
    unfold prav
    exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith)) hv
  refine ⟨h1, ?_⟩
  by_contra hc
  push Not at hc
  nlinarith

example := kp_360 1 20 20 30 80 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num [prav])

/-- Kviz pravilo: 8-krat večja hitrost, čas 120/8 = 15 s.
trditev: KEM-SS-2/hitrost-reakcij#kp
besedilo: »Trije koraki po $10\,^\circ\mathrm{C}$ pomenijo $8$-krat večjo hitrost, zato čas $\dfrac{120\,\mathrm{s}}{8} = 15\,\mathrm{s}$.« -/
theorem kp (v₀ t : ℝ) (hv : 0 < v₀) (h : prav v₀ 20 50 * t = v₀ * 120) : prav v₀ 20 50 = 8 * v₀ ∧ t = 120 / 8 ∧ t = 15 := by
  have := koraki v₀ 20 120 t 3 hv (by rw [show (20 : ℝ) + 10 * (3 : ℕ) = 50 by norm_num]; exact h)
  rw [show (20 : ℝ) + 10 * (3 : ℕ) = 50 by norm_num] at this
  refine ⟨by rw [this.1]; norm_num, by rw [this.2]; norm_num, by rw [this.2]; norm_num⟩

example := kp 1 15 (by norm_num) (by
  unfold prav; rw [show ((50 : ℝ) - 20) / 10 = (3 : ℕ) by norm_num, Real.rpow_natCast]; norm_num)

end Evklid.Lekcije.KEM_SS_2.HitrostReakcij
