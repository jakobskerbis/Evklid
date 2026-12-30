/-
vir: content/lessons/FIZ-SS-1/delo-in-moc.md
sha256: 0ae1fc3da93ebab3439b92553c7e5e3dd6cff2e8c5580033ac6f63323d6ab631
Model: količine so realna števila v osnovnih enotah SI (N, m, J, s, W, kg); enote so izpuščene. Sila in premik sta
vektorja v ravnini: `vek r φ` ima velikost r in kot φ nad vodoravnico (`velikost_vek`), `delo F s` je skalarni produkt
(tako ga podaja »Bolj natančno«), obrazec A = F·s·cos α je iz njega izpeljan. `st x` je kot x° v radianih. Moč je
`moc A t` = A/t. Enakomerno dviganje: pospešek a = 0 in 2. Newtonov zakon F − m·g = m·a kot predpostavki, iz njiju sledi
F = m·g. »≈« je dokazan z mejami na zapisana mesta. Pretvorbe: kW = 1000 W, h = 3600 s, KM = 735,5 W (podatek naloge).
Ni v Leanu: zgodba o Wattu, občutek truda in utrujenost, analogiji s sodom in senco, risbe, navodila za aplikacijo in
simulacijo; da 2. Newtonov zakon velja za resnična telesa; dogovori o enotah (1 J = 1 N·m, 1 W = 1 J/s, 1 kW = 1000 W)
in izmerjeni vrednosti konjske moči (746 W, 736 W); da pozitivno delo »poganja«, negativno pa »zavira« (povezava s
kinetično energijo je v lekciji Energija); pretvorba dela v energijo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.DeloInMoc

open Real

/-- Ravnina, v kateri ležita sila in premik. -/
abbrev Ravnina := EuclideanSpace ℝ (Fin 2)

/-- Vektor velikosti r pod kotom φ nad vodoravnico. -/
noncomputable def vek (r φ : ℝ) : Ravnina := !₂[r * cos φ, r * sin φ]

/-- Delo stalne sile F na premiku s: skalarni produkt. -/
noncomputable def delo (F s : Ravnina) : ℝ := inner ℝ F s

/-- Moč: delo, deljeno s časom. -/
noncomputable def moc (A t : ℝ) : ℝ := A / t

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- pomozno -/
theorem st0 : st 0 = 0 := by simp [st]
/-- pomozno -/
theorem st60 : st 60 = π / 3 := by unfold st; ring
/-- pomozno -/
theorem st30 : st 30 = π / 6 := by unfold st; ring
/-- pomozno -/
theorem st90 : st 90 = π / 2 := by unfold st; ring
/-- pomozno -/
theorem st180 : st 180 = π := by unfold st; ring

/-- `vek r φ` ima res velikost r.
pomozno -/
theorem velikost_vek {r : ℝ} (hr : 0 ≤ r) (φ : ℝ) : ‖vek r φ‖ = r := by
  rw [EuclideanSpace.norm_eq]
  simp only [vek, Fin.sum_univ_two, Real.norm_eq_abs, sq_abs]
  have : (r * cos φ) ^ 2 + (r * sin φ) ^ 2 = r ^ 2 := by linear_combination r ^ 2 * sin_sq_add_cos_sq φ
  simp [this, Real.sqrt_sq hr]

/-- pomozno -/
theorem delo_koord (a b c d : ℝ) : delo !₂[a, b] !₂[c, d] = a * c + b * d := by
  simp [delo, PiLp.inner_apply, Fin.sum_univ_two]; ring

/-- Kot med silo pod kotom α in premikom pod kotom β je α − β.
pomozno -/
theorem delo_kota (F s α β : ℝ) : delo (vek F α) (vek s β) = F * s * cos (α - β) := by
  rw [vek, vek, delo_koord, cos_sub]; ring

/-- pomozno -/
theorem delo_smer (F s α : ℝ) : delo (vek F α) (vek s α) = F * s := by simp [delo_kota]

/-- pomozno -/
theorem delo_vod (F s α : ℝ) : delo (vek F α) (vek s 0) = F * s * cos α := by simp [delo_kota]

/-- pomozno -/
theorem delo_nasproti (F s : ℝ) : delo (vek F (st 180)) (vek s 0) = -(F * s) := by
  simp [delo_vod, st180]

/-- Enakomerno dviganje: a = 0 in 2. Newtonov zakon F − mg = ma data F = mg.
pomozno -/
theorem sila_dviganja {F m g a : ℝ} (ha : a = 0) (hN : F - m * g = m * a) : F = m * g := by
  rw [ha] at hN; linarith

/-! ## Kosinusi, ki niso kotnih funkcij znanih kotov -/

/-- cos 40° je ničla polinoma 4c³ − 3c + 1/2 med 1/2 in 1.
pomozno -/
theorem cos40 : 0.76604 < cos (st 40) ∧ cos (st 40) < 0.76605 := by
  have h3 : cos (3 * st 40) = -(1 / 2) := by
    rw [show 3 * st 40 = π - π / 3 by unfold st; ring, cos_pi_sub, cos_pi_div_three]
  rw [cos_three_mul] at h3
  have h1 : 1 / 2 < cos (st 40) := by
    rw [← cos_pi_div_three]
    apply cos_lt_cos_of_nonneg_of_le_pi <;> (try unfold st) <;> linarith [pi_pos]
  constructor <;> by_contra h <;> push Not at h <;>
    nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 h1), sq_nonneg (cos (st 40)), mul_nonneg (sub_nonneg.2 h) (sq_nonneg (cos (st 40))),
      mul_nonneg (sub_nonneg.2 h) (sub_pos.2 h1).le]

/-- cos 80° je ničla polinoma 4c³ − 3c + 1/2 med 0 in 1/2.
pomozno -/
theorem cos80 : 0.1736 < cos (st 80) ∧ cos (st 80) < 0.1737 := by
  have h2 : cos (st 80) = 2 * cos (st 40) ^ 2 - 1 := by
    rw [← cos_two_mul]; congr 1; unfold st; ring
  obtain ⟨h, h'⟩ := cos40
  rw [h2]
  constructor <;> nlinarith

/-- pomozno -/
theorem sin40 : 0.6427 < sin (st 40) ∧ sin (st 40) < 0.6429 := by
  have hp : 0 < sin (st 40) := by
    apply sin_pos_of_pos_of_lt_pi <;> unfold st <;> linarith [pi_pos]
  have h2 := sin_sq_add_cos_sq (st 40)
  obtain ⟨h, h'⟩ := cos40
  constructor <;> nlinarith

/-- Kosinus 40 radianov: cos 40 = −cos(13π − 40), kot 13π − 40 ≈ 0,84 pa trikrat razpolovimo.
pomozno -/
theorem cos40rad : -0.6720 < cos 40 ∧ cos 40 < -0.6650 := by
  have hx : cos (40 : ℝ) = -cos (13 * π - 40) := by
    have h1 : cos (13 * π - 40) = cos ((π - 40) + (6 : ℕ) * (2 * π)) := by congr 1; push_cast; ring
    rw [h1, cos_add_nat_mul_two_pi, cos_pi_sub, neg_neg]
  obtain ⟨z, hz⟩ : ∃ z, z = (13 * π - 40) / 8 := ⟨_, rfl⟩
  have hp := pi_gt_d6
  have hp' := pi_lt_d6
  have y1 : 0.105085 < z := by rw [hz]; linarith
  have y2 : z < 0.10509 := by rw [hz]; linarith
  have hb := abs_le.1 (cos_bound (x := z) (abs_le.2 ⟨by linarith, by linarith⟩))
  rw [abs_of_pos (by linarith : 0 < z)] at hb
  have q1 : 0.01104 < z ^ 2 := by nlinarith
  have q2 : z ^ 2 < 0.011045 := by nlinarith
  have q4 : z ^ 4 < 0.000123 := by nlinarith
  have c1 : 0.994470 < cos z := by linarith [hb.1]
  have c2 : cos z < 0.994487 := by linarith [hb.2]
  have d : cos (2 * z) = 2 * cos z ^ 2 - 1 := cos_two_mul z
  have d1 : 0.97794 < cos (2 * z) := by nlinarith
  have d2 : cos (2 * z) < 0.97801 := by nlinarith
  have e : cos (2 * (2 * z)) = 2 * cos (2 * z) ^ 2 - 1 := cos_two_mul _
  have e1 : 0.91273 < cos (2 * (2 * z)) := by nlinarith
  have e2 : cos (2 * (2 * z)) < 0.91301 := by nlinarith
  have f : cos (13 * π - 40) = 2 * cos (2 * (2 * z)) ^ 2 - 1 := by
    rw [← cos_two_mul]; congr 1; rw [hz]; ring
  rw [hx, f]
  constructor <;> nlinarith

/-! ## Razlaga 1: delo -/

/-- Razlaga 1: enakomerno dviganje zvočnika 20 kg pri g = 10.
trditev: FIZ-SS-1/delo-in-moc#miha-sila
besedilo: »Ker se zvočnik giblje enakomerno, je rezultanta sil nič: Miha ga drži s silo, enako teži, $F = m g = 200\,\text{N}$, usmerjeno navzgor.« -/
theorem miha_sila (F a : ℝ) (ha : a = 0) (hN : F - 20 * 10 = 20 * a) : F = 20 * 10 ∧ F = 200 := by
  have := sila_dviganja ha hN
  exact ⟨this, by rw [this]; norm_num⟩

example := miha_sila 200 0 (by norm_num) (by norm_num)

/-- Razlaga 1: c-kratna sila ali c-kratna pot (v isti smeri) da c-kratno delo.
trditev: FIZ-SS-1/delo-in-moc#sorazmernost
besedilo: »Kar sila opravi, torej raste sorazmerno s silo **in** sorazmerno s potjo.« -/
theorem sorazmernost (F s : Ravnina) (c : ℝ) :
    delo (c • F) s = c * delo F s ∧ delo F (c • s) = c * delo F s := by
  simp [delo, inner_smul_left, inner_smul_right]

/-- Razlaga 1: sila velikosti F in premik dolžine s v isti (poljubni) smeri α.
trditev: FIZ-SS-1/delo-in-moc#delo-v-smeri
besedilo: »$$A = F \cdot s$$« -/
theorem delo_v_smeri (F s α : ℝ) : delo (vek F α) (vek s α) = F * s := delo_smer F s α

/-- Razlaga 1: Mihin zvočnik, sila in premik navpično navzgor.
trditev: FIZ-SS-1/delo-in-moc#miha-delo
besedilo: »$$A = 200\,\text{N} \cdot 1{,}5\,\text{m} = 300\,\text{J}$$« -/
theorem miha_delo : delo (vek 200 (st 90)) (vek 1.5 (st 90)) = 200 * 1.5 ∧ (200 : ℝ) * 1.5 = 300 :=
  ⟨delo_smer _ _ _, by norm_num⟩

/-- Razlaga 1: Anin dvig.
trditev: FIZ-SS-1/delo-in-moc#ana-delo
besedilo: »Ana je zvočnik prav tako dvignila za $1{,}5\,\text{m}$ s silo $200\,\text{N}$, zato je tudi ona opravila $300\,\text{J}$.« -/
theorem ana_delo : delo (vek 200 (st 90)) (vek 1.5 (st 90)) = 300 := by rw [delo_smer]; norm_num

/-- Razlaga 1: ploščina pod vodoravno črto F na poti od 0 do s je delo sile.
trditev: FIZ-SS-1/delo-in-moc#ploscina
besedilo: »Pravokotnik pod njo ima stranici $F$ in $s$, zato je njegova ploščina ravno delo.« -/
theorem ploscina (F s α : ℝ) : ∫ _x in (0 : ℝ)..s, F = delo (vek F α) (vek s α) := by
  rw [delo_smer]; simp [mul_comm]

/-- Razlaga 1: dvakratna sila (400 N) ali dvakratna pot (3 m) podvoji 300 J.
trditev: FIZ-SS-1/delo-in-moc#podvojitev
besedilo: »obakrat se pravokotnik podvoji in delo naraste na $600\,\text{J}$.« -/
theorem podvojitev (α : ℝ) : delo (vek 400 α) (vek 1.5 α) = 2 * delo (vek 200 α) (vek 1.5 α) ∧
    delo (vek 200 α) (vek 3 α) = 2 * delo (vek 200 α) (vek 1.5 α) ∧
    delo (vek 400 α) (vek 1.5 α) = 600 ∧ delo (vek 200 α) (vek 3 α) = 600 := by
  simp only [delo_smer]; norm_num

/-! ## Razlaga 2: sila pod kotom -/

/-- Razlaga 2: sila je vsota vodoravne komponente (F cos α, 0) in navpične (0, F sin α); navpična na vodoravnem premiku ne
opravi dela, vse delo opravi vodoravna.
trditev: FIZ-SS-1/delo-in-moc#navpicna-komponenta
besedilo: »v njeni smeri se kovček ne premakne, zato ne prispeva k delu.« -/
theorem navpicna_komponenta (F α s : ℝ) :
    vek F α = !₂[F * cos α, 0] + !₂[0, F * sin α] ∧ delo !₂[0, F * sin α] (vek s 0) = 0 ∧
      delo (vek F α) (vek s 0) = delo !₂[F * cos α, 0] (vek s 0) := by
  refine ⟨?_, ?_, ?_⟩
  · ext i; fin_cases i <;> simp [vek]
  · simp [vek, delo_koord]
  · simp [vek, delo_koord]

/-- Razlaga 2: za poljubna vektorja sile in premika (α je kot med njima) in v zapisu s kotom nad vodoravnico.
trditev: FIZ-SS-1/delo-in-moc#delo-pod-kotom
besedilo: »$$A = F \cdot s \cdot \cos\alpha$$« -/
theorem delo_pod_kotom : (∀ F s : Ravnina, delo F s = ‖F‖ * ‖s‖ * cos (InnerProductGeometry.angle F s)) ∧
    ∀ F s α : ℝ, delo (vek F α) (vek s 0) = F * s * cos α := by
  refine ⟨fun F s => ?_, delo_vod⟩
  rw [delo, ← InnerProductGeometry.cos_angle_mul_norm_mul_norm]; ring

/-- Razlaga 2: sila 50 N pod 60°, pot 8 m; vodoravno bi bilo 400 J.
trditev: FIZ-SS-1/delo-in-moc#slika-60
besedilo: »Slika kaže $\alpha = 60^\circ$: od sile $50\,\text{N}$ vleče naprej le $25\,\text{N}$, zato je na poti $8\,\text{m}$ delo $200\,\text{J}$ namesto $400\,\text{J}$.« -/
theorem slika_60 : 50 * cos (st 60) = 25 ∧ delo (vek 50 (st 60)) (vek 8 0) = 200 ∧
    delo (vek 50 0) (vek 8 0) = 400 := by
  simp only [delo_vod, st60, cos_pi_div_three, cos_zero]; norm_num

/-- Razlaga 2: vodoravna komponenta pada z večanjem kota od 0° do 90°; vrednosti pri 80° in 90°.
trditev: FIZ-SS-1/delo-in-moc#slika-80
besedilo: »puščica $F\cos\alpha$ se krajša; pri $80^\circ$ vleče naprej le še $8{,}7\,\text{N}$ in delo pade na $69\,\text{J}$. Pri $90^\circ$ bi bilo delo nič.« -/
theorem slika_80 : (∀ x y : ℝ, 0 ≤ x → x < y → y ≤ 90 → 50 * cos (st y) < 50 * cos (st x)) ∧
    |50 * cos (st 80) - 8.7| < 0.05 ∧ |delo (vek 50 (st 80)) (vek 8 0) - 69| < 0.5 ∧
    delo (vek 50 (st 90)) (vek 8 0) = 0 := by
  obtain ⟨h, h'⟩ := cos80
  refine ⟨fun x y hx hxy hy => ?_, ?_, ?_, ?_⟩
  · have := cos_lt_cos_of_nonneg_of_le_pi (x := st x) (y := st y) (by unfold st; positivity)
      (by unfold st; nlinarith [pi_pos]) (by unfold st; nlinarith [pi_pos])
    linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [delo_vod, abs_lt]; constructor <;> linarith
  · simp [delo_vod, st90]

example := slika_80.1 30 60 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 2, prvi posebni primer.
trditev: FIZ-SS-1/delo-in-moc#kot-0
besedilo: »$\alpha = 0^\circ$: $\cos\alpha = 1$, $A = F s$ (sila v smeri gibanja).« -/
theorem kot_0 (F s : ℝ) : cos (st 0) = 1 ∧ delo (vek F (st 0)) (vek s 0) = F * s := by
  simp [delo_vod, st0]

/-- Razlaga 2, drugi posebni primer.
trditev: FIZ-SS-1/delo-in-moc#kot-90
besedilo: »$\alpha = 90^\circ$: $\cos\alpha = 0$, $A = 0$ (sila pravokotno na gibanje ne opravlja dela).« -/
theorem kot_90 (F s : ℝ) : cos (st 90) = 0 ∧ delo (vek F (st 90)) (vek s 0) = 0 := by
  simp [delo_vod, st90]

/-- Razlaga 2, tretji posebni primer.
trditev: FIZ-SS-1/delo-in-moc#kot-180
besedilo: »Sila kaže ravno nasprotno gibanju (npr. trenje): $A = -F s$. Kot je tedaj $180^\circ$; formula s kosinusom da isto, ker je $\cos 180^\circ = -1$.« -/
theorem kot_180 (F s : ℝ) : cos (st 180) = -1 ∧ delo (vek F (st 180)) (vek s 0) = -(F * s) ∧
    F * s * cos (st 180) = -(F * s) := by
  refine ⟨by rw [st180, cos_pi], delo_nasproti F s, by rw [st180, cos_pi]; ring⟩

/-- Premisli: pri isti sili in poti je delo pri 30° večje kot pri 60°.
trditev: FIZ-SS-1/delo-in-moc#premisli-kot
besedilo: »Pod kotom $30^\circ$. Takrat je $\cos 30^\circ \approx 0{,}87$, pri $60^\circ$ pa le $0{,}5$: pri manjšem kotu kaže večji del sile v smer gibanja.« -/
theorem premisli_kot : |cos (st 30) - 0.87| < 0.005 ∧ cos (st 60) = 0.5 ∧
    ∀ s : ℝ, 0 < s → delo (vek 50 (st 60)) (vek s 0) < delo (vek 50 (st 30)) (vek s 0) := by
  have h1 : 1.73 < √3 := by rw [Real.lt_sqrt] <;> norm_num
  have h2 : √3 < 1.7321 := by rw [Real.sqrt_lt'] <;> norm_num
  refine ⟨?_, ?_, fun s hs => ?_⟩
  · rw [st30, cos_pi_div_six, abs_lt]; constructor <;> linarith
  · rw [st60, cos_pi_div_three]; norm_num
  · rw [delo_vod, delo_vod, st30, st60, cos_pi_div_six, cos_pi_div_three]; nlinarith

example := premisli_kot.2.2 8 (by norm_num)

/-! ## Razlagi 3 in 4: predznak, več sil -/

/-- Razlaga 3: brez premika je delo vsake sile nič.
trditev: FIZ-SS-1/delo-in-moc#brez-premika
besedilo: »Če se telo ne premakne ($s = 0$), je delo nič, pa naj bo sila še tako velika.« -/
theorem brez_premika (F : Ravnina) : delo F 0 = 0 := by simp [delo]

/-- Razlaga 3: trenje 15 N na poti 8 m.
trditev: FIZ-SS-1/delo-in-moc#trenje-kovcek
besedilo: »Na poti $8\,\text{m}$ opravi trenje $15\,\text{N}$ delo $A = -15\,\text{N} \cdot 8\,\text{m} = -120\,\text{J}$« -/
theorem trenje_kovcek : delo (vek 15 (st 180)) (vek 8 0) = -15 * 8 ∧ (-15 : ℝ) * 8 = -120 := by
  rw [delo_nasproti]; norm_num

/-- Razlaga 4: delo vsote sil je vsota del (za poljubni sili).
trditev: FIZ-SS-1/delo-in-moc#vsota-del
besedilo: »Skupno delo je vsota teh del, s predznaki.« -/
theorem vsota_del (F G s : Ravnina) : delo (F + G) s = delo F s + delo G s := by
  simp [delo, inner_add_left]

/-- Razlaga 4: Anina sila (50 N pod 60°) in trenje (15 N) na poti 8 m; vsota je delo obeh sil skupaj.
trditev: FIZ-SS-1/delo-in-moc#vec-sil
besedilo: »Ana na poti $8\,\text{m}$ vleče kovček pod kotom $60^\circ$ (druga slika): njena sila opravi $+200\,\text{J}$, trenje $-120\,\text{J}$. Skupno delo je $200\,\text{J} - 120\,\text{J} = 80\,\text{J}$.« -/
theorem vec_sil : delo (vek 50 (st 60)) (vek 8 0) = 200 ∧ delo (vek 15 (st 180)) (vek 8 0) = -120 ∧
    delo (vek 50 (st 60) + vek 15 (st 180)) (vek 8 0) = 80 := by
  rw [vsota_del, delo_nasproti, delo_vod, st60, cos_pi_div_three]; norm_num

/-- Premisli pri točki 4: trenje velikosti F > 0 na poti s > 0.
trditev: FIZ-SS-1/delo-in-moc#trenje-negativno
besedilo: »Negativen. Trenje kaže nasprotno smeri gibanja, zato gibanje zavira: $A = -F_\mathrm{tr}\,s$.« -/
theorem trenje_negativno (F s : ℝ) (hF : 0 < F) (hs : 0 < s) :
    delo (vek F (st 180)) (vek s 0) = -(F * s) ∧ delo (vek F (st 180)) (vek s 0) < 0 := by
  rw [delo_nasproti]; exact ⟨rfl, by linarith [mul_pos hF hs]⟩

example := trenje_negativno 15 8 (by norm_num) (by norm_num)

/-! ## Razlaga 5: moč -/

/-- Razlaga 5: delo narašča enakomerno, zato je delo ene sekunde 300/2 oziroma 300/4.
trditev: FIZ-SS-1/delo-in-moc#miha-ana-moc
besedilo: »Oba sta opravila $300\,\text{J}$, Miha v $2\,\text{s}$, Ana v $4\,\text{s}$. Miha je vsako sekundo opravil $150\,\text{J}$, Ana le $75\,\text{J}$.« -/
theorem miha_ana_moc : moc 300 2 = 150 ∧ moc 300 4 = 75 ∧ 2 * moc 300 2 = 300 ∧ 4 * moc 300 4 = 300 := by
  norm_num [moc]

/-- Razlaga 5: če sila ves čas opravlja P joulov na sekundo (odvod dela je P), je P opravljeno delo, deljeno s časom.
trditev: FIZ-SS-1/delo-in-moc#moc
besedilo: »$$P = \frac{A}{t}$$« -/
theorem moc_stalna (A : ℝ → ℝ) (P t : ℝ) (h0 : A 0 = 0) (hA : ∀ u, HasDerivAt A P u) (ht : 0 < t) :
    P = moc (A t) t := by
  have hd : ∀ u, HasDerivAt (fun u => A u - P * u) 0 u := fun u => by
    have h := (hA u).sub ((hasDerivAt_id u).const_mul P)
    rw [mul_one, sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun u => (hd u).differentiableAt) (fun u => (hd u).deriv) t 0
  simp only [h0, mul_zero, sub_zero] at this
  rw [moc, eq_div_iff ht.ne']; linarith

example := moc_stalna (fun u => 150 * u) 150 2 (by norm_num)
  (fun u => by simpa using (hasDerivAt_id u).const_mul (150 : ℝ)) (by norm_num)

/-- Razlaga 5: strmina premice od (0, 0) do (t, 300) je moč; pri 1 s je Anina strmejša od Mihine (2 s).
trditev: FIZ-SS-1/delo-in-moc#strmina
besedilo: »pri $1\,\text{s}$ je Anina črta strmejša in njena moč $300\,\text{W}$.« -/
theorem strmina : (∀ t : ℝ, (300 - 0) / (t - 0) = moc 300 t) ∧ moc 300 2 < moc 300 1 ∧ moc 300 1 = 300 := by
  norm_num [moc]

/-- Razlaga 5, simulacija: masa 60 kg, višina 10 m, g = 9,81; časa 20 s in 10 s.
trditev: FIZ-SS-1/delo-in-moc#simulacija
besedilo: »delo ostane $5886\,\text{J}$ (simulacija računa z $g = 9{,}81\,\text{m/s}^2$), moč pa se podvoji (z $294\,\text{W}$ na $589\,\text{W}$).« -/
theorem simulacija : delo (vek (60 * 9.81) (st 90)) (vek 10 (st 90)) = 5886 ∧ |moc 5886 20 - 294| < 0.5 ∧
    |moc 5886 10 - 589| < 0.5 ∧ moc 5886 10 = 2 * moc 5886 20 := by
  rw [delo_smer, abs_lt, abs_lt]; norm_num [moc]

/-! ## Razlagi 6 in 7 -/

/-- Razlaga 6: delo sile F v smeri gibanja na poti s = v·t v času t > 0.
trditev: FIZ-SS-1/delo-in-moc#moc-hitrost
besedilo: »$$P = F \cdot v$$« -/
theorem moc_hitrost (F v s t α : ℝ) (ht : 0 < t) (hs : s = v * t) : moc (delo (vek F α) (vek s α)) t = F * v := by
  rw [delo_smer, moc, hs]; field_simp

example := moc_hitrost 200 0.75 1.5 2 0 (by norm_num) (by norm_num)

/-- Razlaga 6: preizkus z Mihinim zvočnikom.
trditev: FIZ-SS-1/delo-in-moc#miha-preizkus
besedilo: »Preizkus z Mihinim zvočnikom: $1{,}5\,\text{m}$ v $2\,\text{s}$ je $v = 0{,}75\,\text{m/s}$, zato $P = 200\,\text{N} \cdot 0{,}75\,\text{m/s} = 150\,\text{W}$, enako kot v točki 5.« -/
theorem miha_preizkus : (1.5 : ℝ) / 2 = 0.75 ∧ moc (delo (vek 200 (st 90)) (vek 1.5 (st 90))) 2 = 200 * 0.75 ∧
    (200 : ℝ) * 0.75 = 150 ∧ moc 300 2 = 150 := by
  rw [delo_smer]; norm_num [moc]

/-- Razlaga 6: lega je x(u), hitrost v trenutku t je v (odvod lege), sila F je stalna; odvod opravljenega dela
F·(x(u) − x(0)) v trenutku t je F·v.
trditev: FIZ-SS-1/delo-in-moc#trenutna-moc
besedilo: »Če se hitrost spreminja (avto pospešuje), da $F v$ moč v tistem trenutku, **trenutno moč**.« -/
theorem trenutna_moc (x : ℝ → ℝ) (F v t : ℝ) (hx : HasDerivAt x v t) :
    HasDerivAt (fun u => delo (vek F 0) (vek (x u - x 0) 0)) (F * v) t := by
  simp only [delo_smer]
  exact (hx.sub_const (x 0)).const_mul F

example := trenutna_moc (fun u => 3 * u) 200 3 1 (by simpa using (hasDerivAt_id (1 : ℝ)).const_mul (3 : ℝ))

/-- Razlaga 7: obrat obrazca za moč (t ≠ 0) in kilovatna ura.
trditev: FIZ-SS-1/delo-in-moc#delo-iz-moci
besedilo: »Iz $P = A/t$ sledi $A = P \cdot t$.« -/
theorem delo_iz_moci (P A t : ℝ) (ht : 0 < t) : P = moc A t ↔ A = P * t := by
  rw [moc, eq_div_iff ht.ne', eq_comm]

example := delo_iz_moci 150 300 2 (by norm_num)

/-- Razlaga 7: moč 1000 W v času 3600 s opravi 3 600 000 J.
trditev: FIZ-SS-1/delo-in-moc#kilovatna-ura
besedilo: »$1\,\text{kWh} = 1000\,\text{W} \cdot 3600\,\text{s} = 3\,600\,000\,\text{J}$.« -/
theorem kilovatna_ura (A : ℝ) : moc A 3600 = 1000 ↔ A = 3600000 := by
  rw [moc, div_eq_iff (by norm_num)]; norm_num

/-! ## Primera 1 in 2 -/

/-- Primer 1: obrazec pri kotu 0°.
trditev: FIZ-SS-1/delo-in-moc#p1-obrazec
besedilo: »$A = F \cdot s$ (sila v smeri gibanja, $\alpha = 0^\circ$)« -/
theorem p1_obrazec (F s : ℝ) : delo (vek F (st 0)) (vek s (st 0)) = F * s := delo_smer _ _ _

/-- Primer 1, 1. korak: sila v smeri gibanja (kot 0° med njima) da F·s·cos 0° = F·s.
trditev: FIZ-SS-1/delo-in-moc#p1-1
besedilo: »Sila kaže v smer gibanja, zato je $\alpha = 0^\circ$ in velja $A = F s$.« -/
theorem p1_1 (F s : ℝ) : F * s * cos (st 0) = F * s ∧ delo (vek F (st 0)) (vek s 0) = F * s := by
  simp [delo_vod, st0]

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/delo-in-moc#p1-2
besedilo: »Vstavimo: $A = 80\,\text{N} \cdot 12\,\text{m} = 960\,\text{J}$.« -/
theorem p1_2 : delo (vek 80 0) (vek 12 0) = 80 * 12 ∧ (80 : ℝ) * 12 = 960 := by
  rw [delo_smer]; norm_num

/-- Primer 1, 3. korak: sila v smeri gibanja (F > 0, s > 0) opravi pozitivno delo.
trditev: FIZ-SS-1/delo-in-moc#p1-3
besedilo: »sila poganja gibanje, zato je delo pozitivno.« -/
theorem p1_3 (F s α : ℝ) (hF : 0 < F) (hs : 0 < s) : 0 < delo (vek F α) (vek s α) := by
  rw [delo_smer]; positivity

example := p1_3 80 12 0 (by norm_num) (by norm_num)

/-- Primer 1, odgovor.
trditev: FIZ-SS-1/delo-in-moc#p1-odgovor
besedilo: »bobnar opravi $960\,\text{J}$ dela.« -/
theorem p1_odgovor : delo (vek 80 0) (vek 12 0) = 960 := by rw [delo_smer]; norm_num

/-- Primer 2, obrazec: α je kot med vektorjema sile in premika.
trditev: FIZ-SS-1/delo-in-moc#p2-obrazec
besedilo: »$A = F \cdot s \cdot \cos\alpha$« -/
theorem p2_obrazec (F s : Ravnina) (α : ℝ) (hα : α = InnerProductGeometry.angle F s) :
    delo F s = ‖F‖ * ‖s‖ * cos α := by rw [hα]; exact delo_pod_kotom.1 F s

example := p2_obrazec (vek 50 (st 60)) (vek 8 0) _ rfl

/-- Primer 2, 1. korak: sila pod kotom α nad vodoravnim premikom.
trditev: FIZ-SS-1/delo-in-moc#p2-1
besedilo: »Sila ne kaže v smer gibanja, zato uporabimo $A = F s \cos\alpha$.« -/
theorem p2_1 (F s α : ℝ) : delo (vek F α) (vek s 0) = F * s * cos α := delo_vod F s α

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/delo-in-moc#p2-2
besedilo: »Kot med silo in premikom je $60^\circ$, zato je $\cos 60^\circ = 0{,}5$.« -/
theorem p2_2 : InnerProductGeometry.angle (vek 50 (st 60)) (vek 8 0) = st 60 ∧ cos (st 60) = 0.5 := by
  constructor
  · have h : inner ℝ (vek 50 (st 60)) (vek 8 0) = 50 * 8 * cos (st 60) := delo_vod _ _ _
    rw [InnerProductGeometry.angle, h, velikost_vek (by norm_num), velikost_vek (by norm_num),
      mul_div_cancel_left₀ _ (by norm_num)]
    apply arccos_cos <;> unfold st <;> linarith [pi_pos]
  · rw [st60, cos_pi_div_three]; norm_num

/-- Primer 2, 3. korak.
trditev: FIZ-SS-1/delo-in-moc#p2-3
besedilo: »Vstavimo: $A = 50\,\text{N} \cdot 8{,}0\,\text{m} \cdot 0{,}5 = 200\,\text{J}$.« -/
theorem p2_3 : delo (vek 50 (st 60)) (vek 8 0) = 50 * 8 * 0.5 ∧ (50 : ℝ) * 8 * 0.5 = 200 := by
  rw [delo_vod, st60, cos_pi_div_three]; norm_num

/-- Primer 2, 4. korak.
trditev: FIZ-SS-1/delo-in-moc#p2-4
besedilo: »pri vodoravnem vlečenju bi opravila $400\,\text{J}$.« -/
theorem p2_4 : delo (vek 50 0) (vek 8 0) = 400 ∧ delo (vek 50 (st 60)) (vek 8 0) < 400 := by
  rw [delo_smer, p2_3.1]; norm_num

/-- Primer 2, odgovor.
trditev: FIZ-SS-1/delo-in-moc#p2-odgovor
besedilo: »Anina sila opravi $200\,\text{J}$ dela.« -/
theorem p2_odgovor : delo (vek 50 (st 60)) (vek 8 0) = 200 := by rw [p2_3.1]; norm_num

/-! ## Primer 3: klavir -/

/-- Primer 3, obrazci: enakomerno dviganje (a = 0, 2. Newtonov zakon), delo in moč pri dvigu za s v času t.
trditev: FIZ-SS-1/delo-in-moc#p3-obrazec
besedilo: »Pri enakomernem dviganju je $F = m g$; delo $A = F \cdot s$, moč $P = \dfrac{A}{t}$« -/
theorem p3_obrazec (F m g a s t : ℝ) (ha : a = 0) (hN : F - m * g = m * a) :
    F = m * g ∧ delo (vek F (st 90)) (vek s (st 90)) = F * s ∧
      moc (delo (vek F (st 90)) (vek s (st 90))) t = m * g * s / t := by
  have h := sila_dviganja ha hN
  rw [delo_smer, moc, ← h]; exact ⟨rfl, rfl, rfl⟩

example := p3_obrazec 200 20 10 0 1.5 2 (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: sila odra (4710 je zaokroženo na tri mesta).
trditev: FIZ-SS-1/delo-in-moc#p3-1
besedilo: »Klavir se giblje enakomerno, zato je rezultanta nič in sila odra je enaka teži: $F = m g = 480\,\text{kg} \cdot 9{,}81\,\text{m/s}^2 = 4708{,}8\,\text{N} \approx 4710\,\text{N}$.« -/
theorem p3_1 (F a : ℝ) (ha : a = 0) (hN : F - 480 * 9.81 = 480 * a) :
    F = 480 * 9.81 ∧ F = 4708.8 ∧ |F - 4710| < 5 := by
  have h := sila_dviganja ha hN
  rw [h, abs_lt]; norm_num

example := p3_1 4708.8 0 (by norm_num) (by norm_num)

/-- Primer 3, 2. korak (na tri mesta).
trditev: FIZ-SS-1/delo-in-moc#p3-2
besedilo: »Sila in premik kažeta navzgor: $A = F s = 4708{,}8\,\text{N} \cdot 1{,}5\,\text{m} \approx 7060\,\text{J}$« -/
theorem p3_2 : delo (vek 4708.8 (st 90)) (vek 1.5 (st 90)) = 4708.8 * 1.5 ∧ |(4708.8 : ℝ) * 1.5 - 7060| < 5 := by
  rw [delo_smer, abs_lt]; norm_num

/-- Primer 3, 3. korak: z zaokroženim delom 7060 J in z natančnim; 353 W na tri, 350 W na dve mesti.
trditev: FIZ-SS-1/delo-in-moc#p3-3
besedilo: »**Moč.** Delo delimo s časom: $P \approx 7060\,\text{J} / 20\,\text{s} \approx 353\,\text{W} \approx 350\,\text{W}$.« -/
theorem p3_3 : moc 7060 20 = 353 ∧ |moc (4708.8 * 1.5) 20 - 353| < 0.5 ∧ |moc (4708.8 * 1.5) 20 - 350| < 5 := by
  rw [abs_lt, abs_lt]; norm_num [moc]

/-- Primer 3, 4. korak.
trditev: FIZ-SS-1/delo-in-moc#p3-4
besedilo: »**V konjskih močeh.** $353\,\text{W} / 735{,}5\,\text{W} \approx 0{,}48$, torej skoraj pol konjske moči.« -/
theorem p3_4 : |(353 : ℝ) / 735.5 - 0.48| < 0.005 ∧ (353 : ℝ) / 735.5 < 1 / 2 := by
  rw [abs_lt]; norm_num

/-- Primer 3, 5. korak: preizkus s P = Fv.
trditev: FIZ-SS-1/delo-in-moc#p3-5
besedilo: »**Preverimo s $P = F v$.** Hitrost je $v = 1{,}5\,\text{m} / 20\,\text{s} = 0{,}075\,\text{m/s}$, zato $P \approx 4710\,\text{N} \cdot 0{,}075\,\text{m/s} \approx 353\,\text{W}$. ✓« -/
theorem p3_5 : (1.5 : ℝ) / 20 = 0.075 ∧ |(4710 : ℝ) * 0.075 - 353| < 0.5 ∧
    moc (delo (vek 4710 (st 90)) (vek 1.5 (st 90))) 20 = 4710 * 0.075 := by
  rw [delo_smer, abs_lt]; norm_num [moc]

/-- Primer 3, odgovor: moč na dve mesti; delež konjske moči je med 0,475 in 0,5.
trditev: FIZ-SS-1/delo-in-moc#p3-odgovor
besedilo: »za dvig klavirja oder porabi približno $350\,\text{W}$, to je skoraj pol konjske moči.« -/
theorem p3_odgovor (F a : ℝ) (ha : a = 0) (hN : F - 480 * 9.81 = 480 * a) :
    |moc (delo (vek F (st 90)) (vek 1.5 (st 90))) 20 - 350| < 5 ∧
      0.475 < moc (delo (vek F (st 90)) (vek 1.5 (st 90))) 20 / 735.5 ∧
      moc (delo (vek F (st 90)) (vek 1.5 (st 90))) 20 / 735.5 < 0.5 := by
  rw [delo_smer, sila_dviganja ha hN, abs_lt]; norm_num [moc]

example := p3_odgovor 4708.8 0 (by norm_num) (by norm_num)

/-! ## Primer 4: vitel -/

/-- Primer 4, obrazci: iz F = mg (a = 0), P = Fv in v = s/t izrazimo hitrost in čas (m, g, v > 0).
trditev: FIZ-SS-1/delo-in-moc#p4-obrazec
besedilo: »Pri stalni hitrosti je $F = m g$; $P = F \cdot v$, zato $v = \dfrac{P}{F}$; $t = \dfrac{s}{v}$« -/
theorem p4_obrazec (F m g a P v s t : ℝ) (hm : 0 < m) (hg : 0 < g) (hv : 0 < v) (ht : 0 < t) (ha : a = 0)
    (hN : F - m * g = m * a) (hP : P = F * v) (hs : v = s / t) : F = m * g ∧ v = P / F ∧ t = s / v := by
  have h := sila_dviganja ha hN
  have hF : 0 < F := by rw [h]; positivity
  have hs' : s = v * t := by rw [hs]; field_simp
  exact ⟨h, by rw [hP]; field_simp, by rw [hs']; field_simp⟩

example := p4_obrazec 1200 120 10 0 300 0.25 6 24 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak.
trditev: FIZ-SS-1/delo-in-moc#p4-1
besedilo: »Hitrost je stalna, zato je rezultanta nič in sila vitla enaka teži: $F = 120\,\text{kg} \cdot 10\,\text{m/s}^2 = 1200\,\text{N}$.« -/
theorem p4_1 (F a : ℝ) (ha : a = 0) (hN : F - 120 * 10 = 120 * a) : F = 120 * 10 ∧ F = 1200 := by
  have h := sila_dviganja ha hN
  rw [h]; norm_num

example := p4_1 1200 0 (by norm_num) (by norm_num)

/-- Primer 4, 2. korak: obrat pri sili F > 0.
trditev: FIZ-SS-1/delo-in-moc#p4-2
besedilo: »Obrnemo $P = F v$, ker poznamo moč in silo, iščemo pa hitrost: $v = P/F$.« -/
theorem p4_2 (P F v : ℝ) (hF : 0 < F) : P = F * v ↔ v = P / F := by
  rw [eq_div_iff hF.ne', eq_comm, mul_comm]

example := p4_2 300 1200 0.25 (by norm_num)

/-- Primer 4: podatki naloge (P = 300 W, F = 1200 N iz 1. koraka, s = 6 m) natanko določijo hitrost in čas; preverba dela na
dva načina.
trditev: FIZ-SS-1/delo-in-moc#p4-3
besedilo: »$v = 300\,\text{W} / 1200\,\text{N} = 0{,}25\,\text{m/s}$ in $t = 6{,}0\,\text{m} / 0{,}25\,\text{m/s} = 24\,\text{s}$. Preverba: $A = F s = 1200\,\text{N} \cdot 6{,}0\,\text{m} = 7200\,\text{J}$ in $P t = 300\,\text{W} \cdot 24\,\text{s} = 7200\,\text{J}$.« -/
theorem p4_3 (v t : ℝ) (ht : t ≠ 0) : (300 = 1200 * v ∧ v = 6 / t ↔ v = 0.25 ∧ t = 24) ∧ (300 : ℝ) / 1200 = 0.25 ∧
    (6 : ℝ) / 0.25 = 24 ∧ delo (vek 1200 (st 90)) (vek 6 (st 90)) = 7200 ∧ (300 : ℝ) * 24 = 7200 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩, by norm_num, by norm_num, by rw [delo_smer]; norm_num, by norm_num⟩
  · have hv : v = 0.25 := by linarith
    rw [eq_div_iff ht, hv] at h2
    exact ⟨hv, by linarith⟩
  · rw [h1, h2]; norm_num

example := p4_3 0.25 24 (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: pravilna sila je teža; pri 20 kg in g = 10 je delo 300 J, ne 30.
trditev: FIZ-SS-1/delo-in-moc#n-masa
besedilo: »**Masa namesto sile.** »Delo je $20\,\text{kg} \cdot 1{,}5\,\text{m} = 30$.« Kilogram ni sila. Pri dviganju vstavi težo $F = m g$, rezultat je v joulih.« -/
theorem n_masa (F a : ℝ) (ha : a = 0) (hN : F - 20 * 10 = 20 * a) : (20 : ℝ) * 1.5 = 30 ∧ F = 20 * 10 ∧
    delo (vek F (st 90)) (vek 1.5 (st 90)) = 300 ∧ delo (vek F (st 90)) (vek 1.5 (st 90)) ≠ 30 := by
  rw [delo_smer, sila_dviganja ha hN]; norm_num

example := n_masa 200 0 (by norm_num) (by norm_num)

/-- Pogoste napake 2: premik 0 v poljubni smeri.
trditev: FIZ-SS-1/delo-in-moc#n-brez-poti
besedilo: »brez premika je $s = 0$ in $A = 0$.« -/
theorem n_brez_poti (F α β : ℝ) : delo (vek F α) (vek 0 β) = 0 := by simp [delo_kota]

/-- Pogoste napake 3: kosinus 40 radianov namesto 40°; pravi kosinus je pozitiven.
trditev: FIZ-SS-1/delo-in-moc#n-radiani
besedilo: »$\cos 40 \approx -0{,}67$.« -/
theorem n_radiani : |cos 40 - (-0.67)| < 0.005 ∧ cos 40 ≠ cos (st 40) := by
  obtain ⟨h, h'⟩ := cos40rad
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun e => ?_⟩
  linarith [cos40.1]

/-- Pogoste napake 4: trenje 20 N na poti 5 m.
trditev: FIZ-SS-1/delo-in-moc#n-predznak
besedilo: »**Pozabljen predznak.** »Trenje $20\,\text{N}$ na poti $5\,\text{m}$ opravi $100\,\text{J}$.« Trenje in zračni upor kažeta nasproti premiku, zato opravljata negativno delo: $-100\,\text{J}$.« -/
theorem n_predznak : delo (vek 20 (st 180)) (vek 5 0) = -100 ∧ delo (vek 20 (st 180)) (vek 5 0) ≠ 100 ∧
    ∀ F s : ℝ, 0 < F → 0 < s → delo (vek F (st 180)) (vek s 0) < 0 := by
  simp only [delo_nasproti]
  exact ⟨by norm_num, by norm_num, fun F s hF hs => by linarith [mul_pos hF hs]⟩

example := n_predznak.2.2 20 5 (by norm_num) (by norm_num)

/-- Pogoste napake 5: pri enakem delu A > 0 ima krajši čas večjo moč; A/t in A·t sta enaka le pri t = 1.
trditev: FIZ-SS-1/delo-in-moc#n-delo-moc
besedilo: »hitrejši ima pri enakem delu večjo moč. Pazi tudi pri obratu formule: $P = A/t$, ne $P = A \cdot t$.« -/
theorem n_delo_moc (A t₁ t₂ : ℝ) (hA : 0 < A) (h1 : 0 < t₁) (h2 : t₁ < t₂) :
    moc A t₂ < moc A t₁ ∧ (moc A t₁ = A * t₁ ↔ t₁ = 1) := by
  refine ⟨div_lt_div_of_pos_left hA h1 h2, ?_⟩
  rw [moc, div_eq_iff h1.ne']
  constructor
  · intro h
    have : A * ((t₁ - 1) * (t₁ + 1)) = 0 := by linarith
    rcases mul_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hA.ne') with h | h <;> linarith
  · rintro rfl; ring

example := n_delo_moc 300 2 4 (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek 1.
trditev: FIZ-SS-1/delo-in-moc#pov-delo
besedilo: »Delo stalne sile v smeri gibanja: $A = F s$; pod kotom: $A = F s \cos\alpha$.« -/
theorem pov_delo (F s α : ℝ) : delo (vek F α) (vek s α) = F * s ∧ delo (vek F α) (vek s 0) = F * s * cos α :=
  ⟨delo_smer F s α, delo_vod F s α⟩

/-- Povzetek 2: tudi za silo, ki se s potjo spreminja: odvod dela po poti je sila f(x) (delo kratkega premika je f·dx),
zato je delo na poti od 0 do s ploščina pod grafom (integral).
trditev: FIZ-SS-1/delo-in-moc#pov-ploscina
besedilo: »Delo je ploščina pod grafom sile v odvisnosti od poti.« -/
theorem pov_ploscina (A f : ℝ → ℝ) (s : ℝ) (h0 : A 0 = 0) (hf : Continuous f) (hA : ∀ x, HasDerivAt A (f x) x) :
    A s = ∫ x in (0 : ℝ)..s, f x := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hA x) (hf.intervalIntegrable _ _), h0, sub_zero]

example := pov_ploscina (fun x => 200 * x) (fun _ => 200) 1.5 (by norm_num) continuous_const
  (fun x => by simpa using (hasDerivAt_id x).const_mul (200 : ℝ))

/-- Povzetek 3: za poljubna vektorja: pravokotna sila, nasprotna sila (s = −c·F, c > 0) in premik nič.
trditev: FIZ-SS-1/delo-in-moc#pov-predznak
besedilo: »Sila, pravokotna na gibanje, ne opravlja dela; sila, ki gibanju nasprotuje, opravlja negativno delo. Brez premika ni dela.« -/
theorem pov_predznak (F s : Ravnina) : (InnerProductGeometry.angle F s = π / 2 → delo F s = 0) ∧
    (F ≠ 0 → ∀ c : ℝ, 0 < c → delo F (-(c • F)) < 0) ∧ delo F 0 = 0 := by
  refine ⟨fun h => InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two F s |>.2 h, fun hF c hc => ?_, brez_premika F⟩
  have : 0 < ‖F‖ := norm_pos_iff.2 hF
  rw [delo, inner_neg_right, inner_smul_right, real_inner_self_eq_norm_sq]
  have : 0 < c * ‖F‖ ^ 2 := by positivity
  linarith

example := (pov_predznak (vek 2 0) (vek 3 (st 90))).1
  ((InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).1 (by
    have := delo_kota 2 3 0 (st 90); simpa [delo, st90] using this))
example := (pov_predznak (vek 2 0) 0).2.1 (norm_pos_iff.1 (by rw [velikost_vek] <;> norm_num)) 3 (by norm_num)

/-- Povzetek 4: pri stalni moči P (odvod dela) je delo vsake enote časa enako A/t.
trditev: FIZ-SS-1/delo-in-moc#pov-moc
besedilo: »Moč je delo na enoto časa: $P = A/t$« -/
theorem pov_moc (A : ℝ → ℝ) (P t : ℝ) (h0 : A 0 = 0) (hA : ∀ u, HasDerivAt A P u) (ht : 0 < t) :
    P = moc (A t) t ∧ ∀ u, 0 < u → A (u + 1) - A u = moc (A t) t := by
  have h : ∀ u, 0 < u → A u = P * u := fun u hu => by
    have := moc_stalna A P u h0 hA hu
    rwa [moc, eq_div_iff hu.ne', eq_comm] at this
  have e := moc_stalna A P t h0 hA ht
  refine ⟨e, fun u hu => ?_⟩
  rw [← e, h _ (by linarith), h u hu]; ring

example := (pov_moc (fun u => 150 * u) 150 2 (by norm_num)
  (fun u => by simpa using (hasDerivAt_id u).const_mul (150 : ℝ)) (by norm_num)).2 1 (by norm_num)

/-- Povzetek 5: enakomerno gibanje s hitrostjo v = s/t.
trditev: FIZ-SS-1/delo-in-moc#pov-hitrost
besedilo: »Pri stalni hitrosti in sili v smeri gibanja: $P = F v$. Iz moči dobimo delo: $A = P t$.« -/
theorem pov_hitrost (F v s t A P : ℝ) (ht : 0 < t) (hv : v = s / t) (hA : A = delo (vek F 0) (vek s 0))
    (hP : P = moc A t) : P = F * v ∧ A = P * t := by
  rw [hP, hA, delo_smer, moc, hv]
  exact ⟨by ring, by field_simp⟩

example := pov_hitrost 200 0.75 1.5 2 300 150 (by norm_num) (by norm_num) (by rw [delo_smer]; norm_num)
  (by norm_num [moc])

/-! ## Drugače -/

/-- Z analogijo: enako delo 300 J, Mihova moč je dvakratnik Anine.
trditev: FIZ-SS-1/delo-in-moc#analogija
besedilo: »Tako sta Miha in Ana »natočila« enako dela, $300\,\text{J}$, Miha pa z dvakrat večjim »pretokom«, $150\,\text{J}$ vsako sekundo.« -/
theorem analogija : moc 300 2 = 2 * moc 300 4 ∧ moc 300 2 = 150 := by norm_num [moc]

/-- Bolj natančno: sila je vsota vzporedne komponente (F cos α)·e in pravokotne na premik v poljubni smeri β; pravokotna ne
opravi dela.
trditev: FIZ-SS-1/delo-in-moc#zakaj-kosinus
besedilo: »V smeri $F_\perp$ ni premika, zato ta komponenta dela ne opravi. Delo je torej $A = F_\parallel s = F s\cos\alpha$. Matematično je to skalarni produkt sile in premika, $A = \vec F \cdot \vec s$« -/
theorem zakaj_kosinus (F s α β : ℝ) :
    vek F (β + α) = vek (F * cos α) β + vek (F * sin α) (β + π / 2) ∧
    delo (vek (F * sin α) (β + π / 2)) (vek s β) = 0 ∧ delo (vek (F * cos α) β) (vek s β) = F * cos α * s ∧
    delo (vek F (β + α)) (vek s β) = F * s * cos α ∧
    delo (vek F (β + α)) (vek s β) = inner ℝ (vek F (β + α)) (vek s β) := by
  refine ⟨?_, by simp [delo_kota], delo_smer _ _ _, by simp [delo_kota], rfl⟩
  ext i
  fin_cases i <;> simp [vek, cos_add, sin_add] <;> ring

/-- Bolj natančno: veriga enakosti za P = Fv (t ≠ 0 pove, da čas res teče).
trditev: FIZ-SS-1/delo-in-moc#izpeljava-fv
besedilo: »$$P = \frac{F s}{t} = F \cdot \frac{s}{t} = F v$$« -/
theorem izpeljava_fv (F s t v α : ℝ) (ht : t ≠ 0) (hv : s = v * t) :
    moc (delo (vek F α) (vek s α)) t = F * s / t ∧ F * s / t = F * (s / t) ∧ F * (s / t) = F * v := by
  rw [delo_smer, moc, hv]
  exact ⟨rfl, by ring, by field_simp⟩

example := izpeljava_fv 200 1.5 2 0.75 0 (by norm_num) (by norm_num)

/-- Bolj natančno: sila na mestu x je F₀·x/s (enakomerno narašča od 0 do F₀); ploščina pod grafom.
trditev: FIZ-SS-1/delo-in-moc#spremenljiva
besedilo: »Pri sili, ki enakomerno narašča od $0$ do $F_0$ na poti $s$, je to trikotnik, zato je $A = \tfrac{1}{2} F_0 s$.« -/
theorem spremenljiva (F₀ s : ℝ) (hs : 0 < s) : F₀ * 0 / s = 0 ∧ F₀ * s / s = F₀ ∧
    ∫ x in (0 : ℝ)..s, F₀ * x / s = 1 / 2 * F₀ * s := by
  refine ⟨by simp, by field_simp, ?_⟩
  rw [intervalIntegral.integral_div, intervalIntegral.integral_const_mul, integral_id]
  field_simp; ring

example := spremenljiva 20 0.1 (by norm_num)

/-- Bolj natančno: povprečna moč v času od t do t + h gre proti trenutni moči (odvodu dela), ko gre h proti 0.
trditev: FIZ-SS-1/delo-in-moc#trenutna-limita
besedilo: »Če se moč spreminja, trenutno moč dobimo, ko vzamemo zelo kratek čas.« -/
theorem trenutna_limita (A : ℝ → ℝ) (P t : ℝ) (hA : HasDerivAt A P t) :
    Filter.Tendsto (fun h => moc (A (t + h) - A t) h) (nhdsWithin 0 {0}ᶜ) (nhds P) := by
  have := hasDerivAt_iff_tendsto_slope_zero.1 hA
  refine this.congr fun h => ?_
  rw [moc, smul_eq_mul]; ring

example := trenutna_limita (fun u => 3 * u) 3 1 (by simpa using (hasDerivAt_id (1 : ℝ)).const_mul (3 : ℝ))

/-! ## Preveri se -/

/-- Kviz 1: sila tal navpično navzgor (90°), premik vodoraven.
trditev: FIZ-SS-1/delo-in-moc#k1-tla
besedilo: »Tla podpirajo klavir navpično navzgor, premik je vodoraven: $\alpha = 90^\circ$, zato je delo nič.« -/
theorem k1_tla (F s : ℝ) : delo (vek F (st 90)) (vek s 0) = 0 := (kot_90 F s).2

/-- Kviz 1: teža kaže navzdol (−90°), kot s premikom je 90°.
trditev: FIZ-SS-1/delo-in-moc#k1-teza
besedilo: »Teža kaže navpično navzdol, premik je vodoraven: $\alpha = 90^\circ$, $\cos 90^\circ = 0$, zato je delo nič.« -/
theorem k1_teza (F s : ℝ) : cos (st 90) = 0 ∧ delo (vek F (-st 90)) (vek s 0) = 0 := by
  simp [delo_vod, st90]

/-- Kviz 1: sila poljubne velikosti brez premika.
trditev: FIZ-SS-1/delo-in-moc#k1-klavir
besedilo: »Sila je lahko velika, a brez premika ni dela.« -/
theorem k1_klavir (F α β : ℝ) : delo (vek F α) (vek 0 β) = 0 := n_brez_poti F α β

/-- Kviz 1, odgovor: dvig (F > 0, s > 0) da pozitivno delo, drugi trije primeri delo nič.
trditev: FIZ-SS-1/delo-in-moc#k1
besedilo: »Le pri dviganju stojala sta sila in premik v isti smeri ($\alpha = 0^\circ$), zato je $A = F s > 0$. Pri drugih treh premika ni ali pa je sila pravokotna nanj.« -/
theorem k1 (F s : ℝ) (hF : 0 < F) (hs : 0 < s) : delo (vek F (st 90)) (vek s (st 90)) = F * s ∧ 0 < F * s ∧
    delo (vek F (st 90)) (vek s 0) = 0 ∧ delo (vek F (-st 90)) (vek s 0) = 0 ∧ delo (vek F 0) (vek 0 0) = 0 :=
  ⟨delo_smer _ _ _, by positivity, k1_tla F s, (k1_teza F s).2, n_brez_poti F 0 0⟩

example := k1 50 1 (by norm_num) (by norm_num)

/-- Kviz 2: pozabljen predznak da 100, pravo delo je negativno.
trditev: FIZ-SS-1/delo-in-moc#k2-predznak
besedilo: »Pozabil si predznak. Trenje kaže nasproti premiku, zato je delo negativno.« -/
theorem k2_predznak : (20 : ℝ) * 5 = 100 ∧ delo (vek 20 (st 180)) (vek 5 0) < 0 ∧
    delo (vek 20 (st 180)) (vek 5 0) ≠ 100 := by
  rw [delo_nasproti]; norm_num

/-- Kviz 2: delo trenja ni 0.
trditev: FIZ-SS-1/delo-in-moc#k2-nic
besedilo: »Trenje ni pravokotno na premik, temveč mu nasprotuje, zato opravi delo.« -/
theorem k2_nic : delo (vek 20 (st 180)) (vek 5 0) ≠ 0 := by rw [delo_nasproti]; norm_num

/-- Kviz 2, odgovor.
trditev: FIZ-SS-1/delo-in-moc#k2
besedilo: »Sila trenja kaže nasproti premiku: $A = -F_\mathrm{tr}\,s = -20\,\text{N} \cdot 5\,\text{m} = -100\,\text{J}$.« -/
theorem k2 : (∀ F s : ℝ, delo (vek F (st 180)) (vek s 0) = -(F * s)) ∧
    delo (vek 20 (st 180)) (vek 5 0) = -20 * 5 ∧ (-20 : ℝ) * 5 = -100 := by
  simp only [delo_nasproti]; norm_num

/-- Kviz 3: prišteto delo trenja da 570, pravi seštevek je drug.
trditev: FIZ-SS-1/delo-in-moc#k3-prisel
besedilo: »Delo trenja si prištel. Trenje kaže nasproti premiku, zato je njegovo delo negativno: $-150\,\text{J}$.« -/
theorem k3_prisel : delo (vek 25 (st 180)) (vek 6 0) = -150 ∧ (420 : ℝ) + 150 = 570 ∧
    delo (vek 70 0 + vek 25 (st 180)) (vek 6 0) ≠ 570 := by
  rw [vsota_del, delo_nasproti, delo_smer]; norm_num

/-- Kviz 3: 420 J je delo tehnikove sile, ne skupno.
trditev: FIZ-SS-1/delo-in-moc#k3-tehnik
besedilo: »To je le delo tehnikove sile. Skupno delo je vsota del vseh sil.« -/
theorem k3_tehnik : delo (vek 70 0) (vek 6 0) = 420 ∧ delo (vek 70 0 + vek 25 (st 180)) (vek 6 0) =
    delo (vek 70 0) (vek 6 0) + delo (vek 25 (st 180)) (vek 6 0) ∧
    delo (vek 70 0 + vek 25 (st 180)) (vek 6 0) ≠ 420 := by
  rw [vsota_del, delo_nasproti, delo_smer]; norm_num

/-- Kviz 3, odgovor.
trditev: FIZ-SS-1/delo-in-moc#k3
besedilo: »Tehnik: $70\,\text{N} \cdot 6\,\text{m} = 420\,\text{J}$. Trenje: $-25\,\text{N} \cdot 6\,\text{m} = -150\,\text{J}$. Skupaj $420\,\text{J} - 150\,\text{J} = 270\,\text{J}$.« -/
theorem k3 : delo (vek 70 0) (vek 6 0) = 420 ∧ delo (vek 25 (st 180)) (vek 6 0) = -150 ∧
    delo (vek 70 0 + vek 25 (st 180)) (vek 6 0) = 420 - 150 ∧ (420 : ℝ) - 150 = 270 := by
  rw [vsota_del, delo_nasproti, delo_smer]; norm_num

/-- Kviz 4: 600 J velja za vodoravno silo; pri 40° je delo manjše.
trditev: FIZ-SS-1/delo-in-moc#k4-vodoravno
besedilo: »To bi veljalo za vodoravno silo. Pozabil si na $\cos 40^\circ$.« -/
theorem k4_vodoravno : delo (vek 60 0) (vek 10 0) = 600 ∧ delo (vek 60 (st 40)) (vek 10 0) < 600 := by
  rw [delo_smer, delo_vod]; exact ⟨by norm_num, by linarith [cos40.2]⟩

/-- Kviz 4: s sinusom dobimo 386, pravi izid je drug.
trditev: FIZ-SS-1/delo-in-moc#k4-sinus
besedilo: »Uporabil si $\sin 40^\circ$. Smer gibanja je vodoravna, zato šteje $F\cos\alpha$.« -/
theorem k4_sinus : |60 * 10 * sin (st 40) - 386| < 0.5 ∧ delo (vek 60 (st 40)) (vek 10 0) = 60 * cos (st 40) * 10 ∧
    60 * 10 * sin (st 40) < delo (vek 60 (st 40)) (vek 10 0) := by
  rw [delo_vod, abs_lt]
  exact ⟨⟨by linarith [sin40.1], by linarith [sin40.2]⟩, by ring, by linarith [sin40.2, cos40.1]⟩

/-- Kviz 4: v radianih dobimo približno −400; cos 40° ≈ 0,77.
trditev: FIZ-SS-1/delo-in-moc#k4-radiani
besedilo: »Kalkulator je bil v radianih. Preklopi na stopinje: $\cos 40^\circ \approx 0{,}77$.« -/
theorem k4_radiani : |60 * 10 * cos 40 - (-400)| < 5 ∧ |cos (st 40) - 0.77| < 0.005 := by
  obtain ⟨h, h'⟩ := cos40rad
  rw [abs_lt, abs_lt]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith [cos40.1], by linarith [cos40.2]⟩⟩

/-- Kviz 4, odgovor (na celo število).
trditev: FIZ-SS-1/delo-in-moc#k4
besedilo: »$A = F s \cos\alpha = 60\,\text{N} \cdot 10\,\text{m} \cdot \cos 40^\circ \approx 460\,\text{J}$.« -/
theorem k4 : delo (vek 60 (st 40)) (vek 10 0) = 60 * 10 * cos (st 40) ∧
    |delo (vek 60 (st 40)) (vek 10 0) - 460| < 0.5 := by
  rw [delo_vod, abs_lt]
  exact ⟨rfl, by linarith [cos40.1], by linarith [cos40.2]⟩

/-- Kviz 5: ista sila in pot, zato je delo enako; moč je odvisna od časa.
trditev: FIZ-SS-1/delo-in-moc#k5-delo
besedilo: »Sila in pot sta enaki, zato je delo enako. Čas vpliva le na moč.« -/
theorem k5_delo (F₁ F₂ s₁ s₂ t₁ t₂ α : ℝ) (hF : F₁ = F₂) (hs : s₁ = s₂) (hA : 0 < F₁ * s₁) (h1 : 0 < t₁) (h2 : t₁ < t₂) :
    delo (vek F₁ α) (vek s₁ α) = delo (vek F₂ α) (vek s₂ α) ∧
      moc (delo (vek F₂ α) (vek s₂ α)) t₂ < moc (delo (vek F₁ α) (vek s₁ α)) t₁ := by
  subst hF hs
  rw [delo_smer]
  exact ⟨rfl, div_lt_div_of_pos_left hA h1 h2⟩

example := k5_delo 200 200 1.5 1.5 2 4 0 rfl rfl (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: krajši čas pomeni večjo moč (A > 0).
trditev: FIZ-SS-1/delo-in-moc#k5-krajsi
besedilo: »Pri krajšem času je $P = A/t$ večja, ne manjša.« -/
theorem k5_krajsi (A t₁ t₂ : ℝ) (hA : 0 < A) (h1 : 0 < t₁) (h2 : t₁ < t₂) : moc A t₂ < moc A t₁ :=
  div_lt_div_of_pos_left hA h1 h2

example := k5_krajsi 300 2 4 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5, odgovor: polovičen čas da dvakratno moč; pri 4 s in 2 s.
trditev: FIZ-SS-1/delo-in-moc#k5
besedilo: »Pri polovičnem času je $P = A/t$ dvakrat večja.« -/
theorem k5 (A t : ℝ) : moc A (t / 2) = 2 * moc A t ∧ moc A 2 = 2 * moc A 4 := by
  rw [moc, moc, moc, moc]; constructor <;> ring

/-- Kviz 6: 1. korak je prav (500 kg, g = 10, enakomerno).
trditev: FIZ-SS-1/delo-in-moc#k6-1
besedilo: »Pri enakomernem dviganju je sila enaka teži $m g$, ne masi. $5000\,\text{N}$ je prav.« -/
theorem k6_1 (F a : ℝ) (ha : a = 0) (hN : F - 500 * 10 = 500 * a) : F = 500 * 10 ∧ F = 5000 := by
  rw [sila_dviganja ha hN]; norm_num

example := k6_1 5000 0 (by norm_num) (by norm_num)

/-- Kviz 6: 2. korak je prav.
trditev: FIZ-SS-1/delo-in-moc#k6-2
besedilo: »Sila in premik kažeta navpično navzgor, $\alpha = 0^\circ$, zato je $A = F s$ prav.« -/
theorem k6_2 : InnerProductGeometry.angle (vek 5000 (st 90)) (vek 1.5 (st 90)) = 0 ∧
    delo (vek 5000 (st 90)) (vek 1.5 (st 90)) = 5000 * 1.5 := by
  refine ⟨?_, delo_smer _ _ _⟩
  have h : inner ℝ (vek 5000 (st 90)) (vek 1.5 (st 90)) = 5000 * 1.5 := delo_smer _ _ _
  rw [InnerProductGeometry.angle, h, velikost_vek (by norm_num), velikost_vek (by norm_num), div_self (by norm_num),
    arccos_one]

/-- Kviz 6: napačni zmnožek A·t je 225 000 (225 kW), moč je A/t.
trditev: FIZ-SS-1/delo-in-moc#k6-3
besedilo: »Preveri formulo: moč je delo, deljeno s časom.« -/
theorem k6_3 : (7500 : ℝ) * 30 = 225000 ∧ moc 7500 30 = 7500 / 30 ∧ moc 7500 30 ≠ 225000 := by norm_num [moc]

/-- Kviz 6, odgovor.
trditev: FIZ-SS-1/delo-in-moc#k6
besedilo: »Moč je $P = A/t = 7500\,\text{J} / 30\,\text{s} = 250\,\text{W}$. Zmnožek moči in časa je delo, ne moč.« -/
theorem k6 : moc 7500 30 = 250 ∧ ∀ A t : ℝ, 0 < t → moc A t * t = A := by
  refine ⟨by norm_num [moc], fun A t ht => ?_⟩
  rw [moc]; field_simp

example := k6.2 7500 30 (by norm_num)

/-- Kviz 7: 750 W je moč vitla L (6000 J v 8 s), K doseže 6000 J v 4 s.
trditev: FIZ-SS-1/delo-in-moc#k7-l
besedilo: »To je moč vitla L. Vitel K doseže $6000\,\text{J}$ že v $4\,\text{s}$.« -/
theorem k7_l : moc 6000 8 = 750 ∧ moc 6000 4 ≠ 750 := by norm_num [moc]

/-- Kviz 7: zmnožek je 24 000, ne moč.
trditev: FIZ-SS-1/delo-in-moc#k7-zmnozek
besedilo: »Delo si pomnožil s časom. Moč je $A/t$.« -/
theorem k7_zmnozek : (6000 : ℝ) * 4 = 24000 ∧ moc 6000 4 ≠ 24000 := by norm_num [moc]

/-- Kviz 7, odgovor; strmina premice skozi (0, 0) in (t, A) je moč, strmejša je premica K.
trditev: FIZ-SS-1/delo-in-moc#k7
besedilo: »Vitel K opravi $6000\,\text{J}$ v $4\,\text{s}$: $P = 6000\,\text{J} / 4\,\text{s} = 1500\,\text{W}$. Strmejša črta pomeni večjo moč.« -/
theorem k7 : moc 6000 4 = 1500 ∧ (6000 - 0) / (4 - 0) = moc 6000 4 ∧ moc 6000 8 < moc 6000 4 := by norm_num [moc]

/-- Kviz 8: deljenje z maso da 4; sila je teža 3000 N.
trditev: FIZ-SS-1/delo-in-moc#k8-masa
besedilo: »Moč si delil z maso. Deliti moraš s silo, ki je enaka teži $m g = 3000\,\text{N}$.« -/
theorem k8_masa (F a : ℝ) (ha : a = 0) (hN : F - 300 * 10 = 300 * a) : (1200 : ℝ) / 300 = 4 ∧ F = 3000 ∧
    1200 / F ≠ 4 := by
  rw [sila_dviganja ha hN]; norm_num

example := k8_masa 3000 0 (by norm_num) (by norm_num)

/-- Kviz 8: obrnjeni ulomek da 2,5; iz P = Fv (F > 0) sledi v = P/F.
trditev: FIZ-SS-1/delo-in-moc#k8-obrat
besedilo: »Formulo si obrnil: $v = P/F$, ne $F/P$.« -/
theorem k8_obrat (v : ℝ) (h : 1200 = 3000 * v) : (3000 : ℝ) / 1200 = 2.5 ∧ v = 1200 / 3000 ∧ v ≠ 3000 / 1200 := by
  have : v = 1200 / 3000 := by linarith
  rw [this]; norm_num

example := k8_obrat 0.4 (by norm_num)

/-- Kviz 8: z 1,2 namesto 1200 dobimo 0,0004.
trditev: FIZ-SS-1/delo-in-moc#k8-kw
besedilo: »Kilovatov nisi pretvoril v vate: $1{,}2\,\text{kW} = 1200\,\text{W}$.« -/
theorem k8_kw : (1.2 : ℝ) / 3000 = 0.0004 ∧ (1.2 : ℝ) * 1000 = 1200 ∧ (1200 : ℝ) / 3000 ≠ 0.0004 := by norm_num

/-- Kviz 8, odgovor: podatki naloge (a = 0, 2. Newtonov zakon, P = Fv) natanko določijo hitrost.
trditev: FIZ-SS-1/delo-in-moc#k8
besedilo: »Pri stalni hitrosti je $F = m g = 3000\,\text{N}$. Iz $P = F v$ sledi $v = P/F = 1200\,\text{W} / 3000\,\text{N} = 0{,}4\,\text{m/s}$.« -/
theorem k8 (F a v : ℝ) (ha : a = 0) (hN : F - 300 * 10 = 300 * a) :
    F = 3000 ∧ (1200 = F * v ↔ v = 1200 / 3000) ∧ (1200 : ℝ) / 3000 = 0.4 := by
  have h := sila_dviganja ha hN
  refine ⟨by rw [h]; norm_num, ?_, by norm_num⟩
  rw [h]; constructor <;> intro h <;> linarith

example := k8 3000 0 0.4 (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.DeloInMoc
