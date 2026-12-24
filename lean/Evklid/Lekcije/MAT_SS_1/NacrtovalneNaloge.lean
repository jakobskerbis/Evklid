/-
vir: content/lessons/MAT-SS-1/nacrtovalne-naloge.md
sha256: 71d5e0aea8448673edc364cf958774c060357af8ee06be8b53327e0f2df1d0b9
Model: ravnina je ℂ, A = 0, B = c > 0 na realni osi (kjer izrek ne potrebuje koordinat, so točke v poljubnem evklidskem
prostoru P). Krak kota α z vrhom A je {t·(cos α + i·sin α) | t > 0} (`naKraku α t`, t = |AC|); t = 0 (točka A) ni trikotnik.
`Lege c α a` je množica točk C na kraku z |BC| = a, število rešitev je njena moč (`ncard`). Trikotnik gledamo nad AB (Im C > 0),
zrcalni pod AB je skladen. Krožnici k(A, b), k(B, a) sta sferi, vzporednica na razdalji v_c je Im z = v_c. Naloga 2: A = −3,
B = 3, M = 0. Koti `∠` so v radianih (θ° = θ·π/180), enote so izpuščene. »≈ a« je |vrednost − a| < ½·10⁻ᵏ.
Ni v Leanu: zgodbe, risbe, simulacija, besedila nalog in ponujeni odgovori; štirje deli rešitve, opisi z ravnilom in šestilom kot
postopki (dokazano je, da dobljene točke ustrezajo podatkom in koliko jih je); dinamična geometrija (Naloga 3 a) in e), kviz 3,
Ustno vprašanje 3); lega C na krožnici s polmerom R (dokazano je le, da je središče na simetrali AB); vsebina Timove diskusije v
tabeli kviza 4 (dokazan je njen popravek, `kviz4_pogoj`, `kviz4_ena`); Postopek, točkovanje, simboli, razvrščanje korakov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.NacrtovalneNaloge

open Real EuclideanGeometry
open scoped Congruent

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
/-- Pomožno: kvadrat razdalje v ℂ iz koordinat.
pomozno – orodje: kvadrat razdalje v ℂ -/
theorem dist_c_sq (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]
/-- Pomožno: razdalja v ℂ iz koordinat.
pomozno – orodje: razdalja v ℂ -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) :
    dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]
/-- Predpostavke trditve `dist_c` se dajo izpolniti (z = 3, w = 0, d = 3). -/
example : (0 : ℝ) ≤ 3 ∧ ((3 : ℂ).re - (0 : ℂ).re) ^ 2 + ((3 : ℂ).im - (0 : ℂ).im) ^ 2 = 3 ^ 2 := by
  constructor <;> simp
/-- Pomožno: √(k²) = k za k ≥ 0.
pomozno – orodje: √(k²) = k -/
theorem sqrt_kv {k : ℝ} (hk : 0 ≤ k) : √(k ^ 2) = k := Real.sqrt_sq hk
example := sqrt_kv (k := 3) (by norm_num)

/-! ## 3. Osnovne konstrukcije kotov -/
/-- Razlaga 3, Naloga 1, Ustno vprašanje 2: kot enakostraničnega trikotnika VPQ (|VP| = |VQ| = |PQ|) meri π/3 (60°).
trditev: MAT-SS-1/nacrtovalne-naloge#kot60
besedilo: »Trikotnik $VPQ$ je enakostraničen, zato $\angle PVQ = 60^\circ$.« -/
theorem kot60 {Vv Pp Q : P} (hP : Pp ≠ Vv) (h1 : dist Vv Pp = dist Vv Q) (h2 : dist Pp Q = dist Pp Vv) :
    ∠ Pp Vv Q = π / 3 := by
  have e1 := EuclideanGeometry.angle_eq_angle_of_dist_eq h1
  have e2 := EuclideanGeometry.angle_eq_angle_of_dist_eq h2
  have hs := EuclideanGeometry.angle_add_angle_add_angle_eq_pi Q hP
  rw [EuclideanGeometry.angle_comm Pp Q Vv] at e2
  linarith [EuclideanGeometry.angle_comm Vv Q Pp, EuclideanGeometry.angle_comm Q Pp Vv,
    EuclideanGeometry.angle_comm Pp Vv Q, EuclideanGeometry.angle_comm Q Vv Pp]
/-- Pomožno: V = 0, P = 2, Q = 1 + √3·i je enakostranični trikotnik.
pomozno – orodje za primer izpolnljivosti -/
theorem kot60_podatki : (2 : ℂ) ≠ 0 ∧ dist (0 : ℂ) 2 = dist (0 : ℂ) ⟨1, √3⟩ ∧ dist (2 : ℂ) ⟨1, √3⟩ = dist (2 : ℂ) 0 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e1 : dist (0 : ℂ) 2 = 2 := dist_c (by norm_num) (by simp)
  have e2 : dist (0 : ℂ) ⟨1, √3⟩ = 2 := dist_c (by norm_num) (by simp; norm_num)
  have e3 : dist (2 : ℂ) ⟨1, √3⟩ = 2 := dist_c (by norm_num) (by simp; norm_num)
  have e4 : dist (2 : ℂ) 0 = 2 := dist_c (by norm_num) (by simp)
  exact ⟨two_ne_zero, e1.trans e2.symm, e3.trans e4.symm⟩
example := kot60 kot60_podatki.1 kot60_podatki.2.1 kot60_podatki.2.2
/-- Razlaga 3, Ustno vprašanje 2 (simetrala kota): če je |VP| = |VQ| in |PT| = |QT|, sta trikotnika VPT in VQT
skladna (SSS), zato ∠PVT = ∠QVT; če VT leži v kotu (∠PVQ = ∠PVT + ∠TVQ), je ∠PVT = ∠PVQ/2.
trditev: MAT-SS-1/nacrtovalne-naloge#simetrala-kota
besedilo: »Trikotnika $VPT$ in $VQT$ sta skladna po izreku SSS, zato poltrak $VT$ razpolovi kot« -/
theorem simetrala_kota {Vv Pp Q T : P} (h1 : dist Vv Pp = dist Vv Q) (h2 : dist Pp T = dist Q T)
    (h : ∠ Pp Vv Q = ∠ Pp Vv T + ∠ T Vv Q) : ∠ Pp Vv T = ∠ Q Vv T ∧ ∠ Pp Vv T = ∠ Pp Vv Q / 2 := by
  have hc := side_side_side h1 h2 (rfl : dist T Vv = dist T Vv)
  have e : ∠ Pp Vv T = ∠ Q Vv T := by simpa using angle_eq_of_congruent hc 1 0 2
  refine ⟨e, ?_⟩
  rw [h, EuclideanGeometry.angle_comm T Vv Q, ← e]; ring
/-- Pomožno: kota med 1 in 1 + i ter med 1 + i in i v ℂ sta π/4.
pomozno – orodje: kota π/4 v ℂ -/
theorem kota_pi4 : InnerProductGeometry.angle (1 : ℂ) (1 + Complex.I) = π / 4 ∧
    InnerProductGeometry.angle (1 + Complex.I) Complex.I = π / 4 := by
  have hn1 : ‖(1 : ℂ) + Complex.I‖ = √2 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; norm_num
  have hc : (√2 : ℝ)⁻¹ = Real.cos (π / 4) := by
    rw [Real.cos_pi_div_four]; field_simp; rw [Real.sq_sqrt (by norm_num)]
  unfold InnerProductGeometry.angle
  rw [hn1]
  constructor <;> simp [Complex.inner] <;> rw [hc, Real.arccos_cos (by positivity) (by linarith [pi_pos])]
/-- Pomožno: V = 0, P = 1, Q = i, T = 1 + i (90° = 45° + 45°).
pomozno – orodje za primer izpolnljivosti -/
theorem simetrala_kota_podatki : dist (0 : ℂ) 1 = dist (0 : ℂ) Complex.I ∧ dist (1 : ℂ) (1 + Complex.I) = dist Complex.I (1 + Complex.I) ∧
    ∠ (1 : ℂ) 0 Complex.I = ∠ (1 : ℂ) 0 (1 + Complex.I) + ∠ (1 + Complex.I) 0 Complex.I := by
  refine ⟨by simp, ?_, ?_⟩
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
  · simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
    rw [(InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp (by simp [Complex.inner]),
      kota_pi4.1, kota_pi4.2]
    ring
example := simetrala_kota simetrala_kota_podatki.1 simetrala_kota_podatki.2.1 simetrala_kota_podatki.2.2
/-- Razlaga 3, premisli 1, Naloga 1 in `RACUN`: 60/2 = 30, 30/2 = 15, 90/2 = 45, 60 + 60 = 120;
75 = 60 + 15 = 45 + 30 = 90 − 15; 105 = 60 + 45 = 90 + 15 = 120 − 15.
trditev: MAT-SS-1/nacrtovalne-naloge#koti
besedilo: »Na primer $75^\circ = 60^\circ + 15^\circ$: načrtaj $60^\circ$, ob njegovem kraku pa še $15^\circ$ (polovica od $30^\circ$). Gre tudi $45^\circ + 30^\circ$ ali $90^\circ - 15^\circ$.« -/
theorem koti : (60 : ℝ) / 2 = 30 ∧ (30 : ℝ) / 2 = 15 ∧ (90 : ℝ) / 2 = 45 ∧ (60 : ℝ) + 60 = 120 ∧
    (75 : ℝ) = 60 + 15 ∧ (75 : ℝ) = 45 + 30 ∧ (75 : ℝ) = 90 - 15 ∧ (60 : ℝ) + 45 = 105 ∧ (105 : ℝ) = 90 + 15 ∧
    (105 : ℝ) = 120 - 15 := by norm_num

/-! ## 4., 5. Lega oglišča in diskusija -/
/-- Razlaga 4: središče očrtane krožnice (enako oddaljeno od A in B) leži na simetrali AB.
trditev: MAT-SS-1/nacrtovalne-naloge#sredisce-na-simetrali
besedilo: »ki ima središče na simetrali $AB$« -/
theorem sredisce_na_simetrali {A B O : P} (h : dist O A = dist O B) : O ∈ AffineSubspace.perpBisector A B :=
  AffineSubspace.mem_perpBisector_iff_dist_eq.mpr h
example := sredisce_na_simetrali (O := (0 : ℂ)) (A := 1) (B := -1) (by simp)
/-- Pomožno: kvadrat razdalje točke t(k + si) na kraku od B = c je (t − ck)² + (cs)² (pri k² + s² = 1).
pomozno – orodje: razdalja točke na kraku od B -/
theorem krak_razdalja (c k s t : ℝ) (h : k ^ 2 + s ^ 2 = 1) :
    dist ((t : ℂ) * ⟨k, s⟩) c ^ 2 = (t - c * k) ^ 2 + (c * s) ^ 2 := by
  rw [dist_c_sq]; simp; linear_combination (t ^ 2 - c ^ 2) * h
/-- Razlaga 5: nožišče pravokotnice iz B na krak je D = ck(k + si), |BD| = d = cs in BD ⊥ AD; pri α = 30°
(s = 1/2) je d = c/2.
pomozno – orodje za diskusijo (splošni d = c·sin α); lekcija pove le primer 30° z d = c/2 = 3 cm -/
theorem nozisce (c k s : ℝ) (hc : 0 < c) (hs : 0 < s) (h : k ^ 2 + s ^ 2 = 1) :
    dist (((c * k : ℝ) : ℂ) * ⟨k, s⟩) c = c * s ∧
      inner ℝ ((((c * k : ℝ) : ℂ) * ⟨k, s⟩) - 0) ((c : ℂ) - ((c * k : ℝ) : ℂ) * ⟨k, s⟩) = 0 := by
  constructor
  · have := krak_razdalja c k s (c * k) h
    rw [sub_self, zero_pow two_ne_zero, zero_add] at this
    exact (sq_eq_sq₀ dist_nonneg (by positivity)).mp this
  · simp [Complex.inner]; linear_combination (-(c ^ 2 * k ^ 2)) * h
/-- Predpostavke trditev o kraku se dajo izpolniti: 30° (k = √3/2, s = 1/2) in 45° (k = s = √2/2).
pomozno – orodje: vrednosti sin/cos za 30° in 45° (priča izpolnljivosti) -/
theorem kot30_45 : (√3 / 2 : ℝ) ^ 2 + (1 / 2) ^ 2 = 1 ∧ (√2 / 2 : ℝ) ^ 2 + (√2 / 2) ^ 2 = 1 ∧
    Real.cos (π / 6) = √3 / 2 ∧ Real.sin (π / 6) = 1 / 2 ∧ Real.cos (π / 4) = √2 / 2 ∧ Real.sin (π / 4) = √2 / 2 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, ?_, Real.cos_pi_div_six, Real.sin_pi_div_six, Real.cos_pi_div_four, Real.sin_pi_div_four⟩
  · rw [div_pow, h3]; norm_num
  · rw [div_pow, h2]; norm_num
/-- Predpostavke trditev `krak_razdalja`, `nozisce` in `dotik_pravi_kot` se dajo izpolniti (c = 6, 30°). -/
example : (0 : ℝ) < 6 ∧ (0 : ℝ) < 1 / 2 ∧ (√3 / 2 : ℝ) ^ 2 + (1 / 2) ^ 2 = 1 :=
  ⟨by norm_num, by norm_num, kot30_45.1⟩
/-- Razlaga 5 in Povzetek (diskusija za dve stranici in kot, ki ni med njima): legi C na kraku (t = |AC| > 0) z
|BC| = a. Za d = cs: a < d — ni rešitve; a = d — ena (t = ck, C = D); d < a < c — dve različni,
t = ck ∓ √(a² − d²); a ≥ c — ena, t = ck + √(a² − d²) (druga »rešitev« ni na kraku, pri a = c je točka A).
trditev: MAT-SS-1/nacrtovalne-naloge#diskusija
besedilo: »Dve stranici in kot nasproti krajše dasta $0$, $1$ ali $2$ rešitvi.« -/
theorem diskusija (c k s a : ℝ) (hc : 0 < c) (hk : 0 < k) (hs : 0 < s) (h : k ^ 2 + s ^ 2 = 1) (ha : 0 < a) :
    let S := {t : ℝ | 0 < t ∧ dist ((t : ℂ) * ⟨k, s⟩) c = a}
    (a < c * s → S = ∅) ∧ (a = c * s → S = {c * k}) ∧
      (c * s < a → a < c → S = {c * k - √(a ^ 2 - (c * s) ^ 2), c * k + √(a ^ 2 - (c * s) ^ 2)} ∧
        c * k - √(a ^ 2 - (c * s) ^ 2) ≠ c * k + √(a ^ 2 - (c * s) ^ 2)) ∧
      (c ≤ a → S = {c * k + √(a ^ 2 - (c * s) ^ 2)}) := by
  intro S
  have key : ∀ t : ℝ, t ∈ S ↔ 0 < t ∧ (t - c * k) ^ 2 = a ^ 2 - (c * s) ^ 2 := by
    intro t
    simp only [S, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨ht, hd⟩
      refine ⟨ht, ?_⟩
      have := krak_razdalja c k s t h
      rw [hd] at this; linarith
    · rintro ⟨ht, hd⟩
      refine ⟨ht, ?_⟩
      have := krak_razdalja c k s t h
      exact (sq_eq_sq₀ dist_nonneg ha.le).mp (by rw [this]; linarith)
  have hcs : (c * s) ^ 2 + (c * k) ^ 2 = c ^ 2 := by linear_combination c ^ 2 * h
  have hck : 0 < c * k := mul_pos hc hk
  refine ⟨fun h1 => ?_, fun h2 => ?_, fun h3 h4 => ?_, fun h5 => ?_⟩
  · ext t
    simp only [key, Set.mem_empty_iff_false, iff_false, not_and]
    intro _ e
    have : a ^ 2 < (c * s) ^ 2 := by nlinarith
    nlinarith [sq_nonneg (t - c * k)]
  · ext t
    rw [key, Set.mem_singleton_iff, h2, sub_self]
    constructor
    · rintro ⟨_, e⟩
      have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp e
      linarith
    · rintro rfl; exact ⟨by positivity, by ring⟩
  · set r := √(a ^ 2 - (c * s) ^ 2) with hr
    have hD : 0 < a ^ 2 - (c * s) ^ 2 := by
      have := mul_pos (sub_pos.mpr h3) (by positivity : 0 < a + c * s); nlinarith
    have hr0 : 0 < r := Real.sqrt_pos.mpr hD
    have hr2 : r ^ 2 = a ^ 2 - (c * s) ^ 2 := Real.sq_sqrt hD.le
    have hrk : r < c * k := by
      have : r ^ 2 < (c * k) ^ 2 := by
        rw [hr2]; nlinarith [mul_pos (sub_pos.mpr h4) (by positivity : 0 < c + a)]
      nlinarith [add_pos hr0 hck]
    refine ⟨?_, by linarith⟩
    ext t
    rw [key, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨_, e⟩
      have : (t - (c * k - r)) * (t - (c * k + r)) = 0 := by linear_combination e - hr2
      rcases mul_eq_zero.mp this with h0 | h0
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl)
      · exact ⟨by linarith, by rw [← hr2]; ring⟩
      · exact ⟨by nlinarith [mul_pos hc hk], by rw [← hr2]; ring⟩
  · set r := √(a ^ 2 - (c * s) ^ 2) with hr
    have hca : c ^ 2 ≤ a ^ 2 := by nlinarith
    have hD : 0 ≤ a ^ 2 - (c * s) ^ 2 := by nlinarith [sq_nonneg (c * k)]
    have hr0 : 0 ≤ r := Real.sqrt_nonneg _
    have hr2 : r ^ 2 = a ^ 2 - (c * s) ^ 2 := Real.sq_sqrt hD
    have hrk : c * k ≤ r := by
      have : (c * k) ^ 2 ≤ r ^ 2 := by rw [hr2]; linarith
      nlinarith [add_pos_of_pos_of_nonneg hck hr0]
    ext t
    rw [key, Set.mem_singleton_iff]
    constructor
    · rintro ⟨ht, e⟩
      have : (t - (c * k - r)) * (t - (c * k + r)) = 0 := by linear_combination e - hr2
      rcases mul_eq_zero.mp this with h0 | h0
      · linarith
      · linarith
    · rintro rfl; exact ⟨by nlinarith [mul_pos hc hk], by rw [← hr2]; ring⟩
example := (diskusija 6 (√3 / 2) (1 / 2) 4 (by norm_num) (by positivity) (by norm_num) kot30_45.1 (by norm_num)).2.2.1
  (by norm_num) (by norm_num)
/-- Premisli 3: pri a = d je C = D in kot pri C je pravi (⟪A − C, B − C⟫ = 0).
trditev: MAT-SS-1/nacrtovalne-naloge#dotik-pravi-kot
besedilo: »Zato je $C = D$ in kot pri $C$ je pravi« -/
theorem dotik_pravi_kot (c k s : ℝ) (h : k ^ 2 + s ^ 2 = 1) :
    inner ℝ (0 - ((c * k : ℝ) : ℂ) * ⟨k, s⟩) ((c : ℂ) - ((c * k : ℝ) : ℂ) * ⟨k, s⟩) = 0 := by
  simp [Complex.inner]; linear_combination (c ^ 2 * k ^ 2) * h
example := dotik_pravi_kot 6 (√3 / 2) (1 / 2) kot30_45.1
/-- Točka na kraku kota θ z vrhom A = 0, oddaljena t od A. -/
noncomputable def naKraku (θ t : ℝ) : ℂ := t * ⟨Real.cos θ, Real.sin θ⟩
/-- Mogoče lege oglišča C: točke na kraku kota θ (brez A = 0), ki so od B = c oddaljene a. -/
def Lege (c θ a : ℝ) : Set ℂ := {C | (∃ t, 0 < t ∧ C = naKraku θ t) ∧ dist C c = a}
/-- Pomožno: |AC| = t za točko na kraku.
pomozno – orodje (oddaljenost točke na kraku od vrha) -/
theorem na_kraku_dist (θ : ℝ) {t : ℝ} (ht : 0 ≤ t) : dist 0 (naKraku θ t) = t := by
  refine dist_c ht ?_
  simp [naKraku]; linear_combination t ^ 2 * Real.cos_sq_add_sin_sq θ
/-- Pomožno: diskusija za točke na kraku ostrega kota θ (iz `diskusija`): nič, ena, dve ali ena lega.
pomozno – orodje (diskusija s točkami namesto razdalj) -/
theorem lege {c θ a : ℝ} (hc : 0 < c) (h0 : 0 < θ) (h1 : θ < π / 2) (ha : 0 < a) :
    (a < c * Real.sin θ → Lege c θ a = ∅) ∧
    (a = c * Real.sin θ → Lege c θ a = {naKraku θ (c * Real.cos θ)}) ∧
    (c * Real.sin θ < a → a < c → 0 < c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2) ∧
      Lege c θ a = {naKraku θ (c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2)),
        naKraku θ (c * Real.cos θ + √(a ^ 2 - (c * Real.sin θ) ^ 2))} ∧ (Lege c θ a).ncard = 2) ∧
    (c ≤ a → Lege c θ a = {naKraku θ (c * Real.cos θ + √(a ^ 2 - (c * Real.sin θ) ^ 2))}) := by
  have hk : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  obtain ⟨d1, d2, d3, d4⟩ := diskusija c _ _ a hc hk hs (Real.cos_sq_add_sin_sq θ) ha
  have e : Lege c θ a = naKraku θ '' {t : ℝ | 0 < t ∧ dist ((t : ℂ) * ⟨Real.cos θ, Real.sin θ⟩) c = a} := by
    ext C; constructor
    · rintro ⟨⟨t, ht, rfl⟩, h⟩; exact ⟨t, ⟨ht, h⟩, rfl⟩
    · rintro ⟨t, ⟨ht, h⟩, rfl⟩; exact ⟨⟨t, ht, rfl⟩, h⟩
  refine ⟨fun h => by rw [e, d1 h, Set.image_empty], fun h => by rw [e, d2 h, Set.image_singleton], fun h h' => ?_,
    fun h => by rw [e, d4 h, Set.image_singleton]⟩
  obtain ⟨s, hne⟩ := d3 h h'
  have p : 0 < c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2) := by
    have : c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2) ∈
        {t : ℝ | 0 < t ∧ dist ((t : ℂ) * ⟨Real.cos θ, Real.sin θ⟩) c = a} := by rw [s]; exact Or.inl rfl
    exact this.1
  have q := Real.sqrt_nonneg (a ^ 2 - (c * Real.sin θ) ^ 2)
  have hl : Lege c θ a = {naKraku θ (c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2)),
      naKraku θ (c * Real.cos θ + √(a ^ 2 - (c * Real.sin θ) ^ 2))} := by rw [e, s, Set.image_pair]
  refine ⟨p, hl, ?_⟩
  rw [hl, Set.ncard_pair]
  intro h
  have := congrArg (dist 0) h
  rw [na_kraku_dist θ p.le, na_kraku_dist θ (by linarith)] at this
  exact hne this
/-- Pomožno: 30° in 45° sta ostra kota.
pomozno – orodje (pogoji za `lege`) -/
theorem ostra : 0 < π / 6 ∧ π / 6 < π / 2 ∧ 0 < π / 4 ∧ π / 4 < π / 2 := by
  have := pi_pos
  refine ⟨by positivity, by linarith, by positivity, by linarith⟩
/-- Razlaga 1: pri istih c = 6 in α = 30° da stranica a nasproti kota nobene lege (a = 2), eno (a = 3) ali dve (a = 4); če je
kot nasproti daljše ali enake stranice (a ≥ c, SsK), je lega vedno ena.
trditev: MAT-SS-1/nacrtovalne-naloge#nic-ena-dve
besedilo: »SsK zahteva kot nasproti daljše, zato sta lahko dve rešitvi, ena ali nobena.« -/
theorem nic_ena_dve : Lege 6 (π / 6) 2 = ∅ ∧ (Lege 6 (π / 6) 3).ncard = 1 ∧ (Lege 6 (π / 6) 4).ncard = 2 ∧
    ∀ a : ℝ, 6 ≤ a → (Lege 6 (π / 6) a).ncard = 1 := by
  have k := fun (a : ℝ) (ha : 0 < a) => lege (c := 6) (a := a) (by norm_num) ostra.1 ostra.2.1 ha
  rw [Real.sin_pi_div_six] at k
  refine ⟨?_, ?_, ((k 4 (by norm_num)).2.2.1 (by norm_num) (by norm_num)).2.2, fun a ha => ?_⟩
  · exact (k 2 (by norm_num)).1 (by norm_num)
  · rw [(k 3 (by norm_num)).2.1 (by norm_num), Set.ncard_singleton]
  · rw [(k a (by linarith)).2.2.2 ha, Set.ncard_singleton]
example := nic_ena_dve.2.2.2 7 (by norm_num)
/-- Razlaga 4: točke C z |BC| = a (a ≥ 0) so natanko točke krožnice k(B, a), tj. B + a·e^{iφ}.
trditev: MAT-SS-1/nacrtovalne-naloge#mnozica-a
besedilo: »stranica $a = \lvert BC \rvert$: $C$ leži na krožnici $k(B, a)$;« -/
theorem mnozica_a (B : ℂ) {a : ℝ} (ha : 0 ≤ a) : {C : ℂ | dist B C = a} = Metric.sphere B a ∧
    {C : ℂ | dist B C = a} = Set.range (circleMap B a) := by
  have e : {C : ℂ | dist B C = a} = Metric.sphere B a := by ext C; rw [Metric.mem_sphere, dist_comm]; rfl
  exact ⟨e, by rw [e, range_circleMap, abs_of_nonneg ha]⟩
example := mnozica_a 6 (a := 4) (by norm_num)
/-- Razlaga 4: točke C z |AC| = b (b ≥ 0) so natanko točke krožnice k(A, b), tj. A + b·e^{iφ}.
trditev: MAT-SS-1/nacrtovalne-naloge#mnozica-b
besedilo: »stranica $b = \lvert AC \rvert$: $C$ leži na krožnici $k(A, b)$;« -/
theorem mnozica_b (A : ℂ) {b : ℝ} (hb : 0 ≤ b) : {C : ℂ | dist A C = b} = Metric.sphere A b ∧
    {C : ℂ | dist A C = b} = Set.range (circleMap A b) := mnozica_a A hb
example := mnozica_b 0 (b := 5) (by norm_num)
/-- Pomožno: trikotnik ABD s kotoma 30° pri A in 90° pri D je polovica enakostraničnega: B′ (zrcalna slika B čez D) da
|AB′| = |BB′| = |AB|, zato |BD| = |AB|/2.
pomozno – orodje (polovica enakostraničnega trikotnika) -/
theorem polovica {A B D : P} (hA : ∠ D A B = π / 6) (hD : ∠ B D A = π / 2) :
    (∃ B', D = midpoint ℝ B B' ∧ dist A B' = dist B A ∧ dist B B' = dist B A) ∧ dist B D = dist B A / 2 := by
  have k := sin_angle_mul_dist_of_angle_eq_pi_div_two hD
  rw [hA, Real.sin_pi_div_six] at k
  have e : D = midpoint ℝ B (AffineEquiv.pointReflection ℝ D B) := by simp
  refine ⟨⟨AffineEquiv.pointReflection ℝ D B, e, ?_, ?_⟩, by linarith⟩
  · have h : inner ℝ (B -ᵥ D) (A -ᵥ D) = 0 := (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mpr hD
    refine (sq_eq_sq₀ dist_nonneg dist_nonneg).mp ?_
    rw [dist_eq_norm_vsub V, dist_eq_norm_vsub V, AffineEquiv.pointReflection_apply, vsub_vadd_eq_vsub_sub,
      ← vsub_sub_vsub_cancel_right B A D, norm_sub_sq_real, norm_sub_sq_real, ← neg_vsub_eq_vsub_rev B D, inner_neg_right,
      real_inner_comm, h, norm_neg]; ring
  · have := dist_left_midpoint (𝕜 := ℝ) B (AffineEquiv.pointReflection ℝ D B)
    rw [← e, Real.norm_two] at this; linarith
/-- Razlaga 5: trikotnik ABD s kotom 30° pri A, pravim kotom pri D in |AB| = 6 je polovica enakostraničnega; |BD| = c/2 = 3.
trditev: MAT-SS-1/nacrtovalne-naloge#razdalja-d
besedilo: »Trikotnik $ABD$ (kota $30^\circ$ in $90^\circ$) je polovica enakostraničnega trikotnika s stranico $c$, zato je razdalja $d = |BD| = \frac{c}{2} = 3\,\mathrm{cm}$.« -/
theorem razdalja_d {A B D : P} (hA : ∠ D A B = 30 * π / 180) (hD : ∠ B D A = 90 * π / 180) (hc : dist B A = 6) :
    (∃ B', D = midpoint ℝ B B' ∧ dist A B' = dist B A ∧ dist B B' = dist B A) ∧ dist B D = dist B A / 2 ∧
      dist B D = 3 := by
  obtain ⟨k, k'⟩ := polovica (by rw [hA]; ring) (by rw [hD]; ring)
  exact ⟨k, k', by linarith⟩
/-- Pomožno: kot med 1 in točko na kraku kota θ je θ; nožišče na kraku 30° ima pravi kot.
pomozno – orodje (koti v koordinatnem modelu) -/
theorem kot_krak {c θ t : ℝ} (hc : 0 < c) (ht : 0 < t) (h0 : 0 ≤ θ) (h1 : θ ≤ π) : ∠ (naKraku θ t) 0 (c : ℂ) = θ := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
  unfold InnerProductGeometry.angle
  have n1 : ‖naKraku θ t‖ = t := by have := na_kraku_dist θ ht.le; rwa [dist_zero_left] at this
  rw [n1, Complex.norm_real, Real.norm_of_nonneg hc.le,
    show inner ℝ (naKraku θ t) (c : ℂ) = t * c * Real.cos θ by simp [Complex.inner, naKraku]; ring,
    mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos h0 h1]
/-- Pomožno: nožišče D = c·cos θ na kraku ima ∠BDA = 90° in |BD| = c·sin θ.
pomozno – orodje (nožišče pravokotnice iz B) -/
theorem nozisce_krak {c θ : ℝ} (hc : 0 < c) (h0 : 0 < Real.sin θ) : ∠ (c : ℂ) (naKraku θ (c * Real.cos θ)) 0 = π / 2 ∧
    dist (naKraku θ (c * Real.cos θ)) c = c * Real.sin θ := by
  refine ⟨(InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp ?_,
    (nozisce c _ _ hc h0 (Real.cos_sq_add_sin_sq θ)).1⟩
  rw [real_inner_comm]; exact dotik_pravi_kot c _ _ (Real.cos_sq_add_sin_sq θ)
example := razdalja_d (A := (0 : ℂ)) (B := (6 : ℝ)) (D := naKraku (π / 6) (6 * Real.cos (π / 6)))
  (by rw [kot_krak (by norm_num) (by rw [Real.cos_pi_div_six]; positivity) (by positivity) (by linarith [pi_pos])]; ring)
  (by rw [(nozisce_krak (by norm_num) (by rw [Real.sin_pi_div_six]; norm_num)).1]; ring)
  (dist_c (by norm_num) (by simp))
/-- Razlaga 5 (c = 6, 30°): pri 0 < a < 3 krožnica k(B, a) kraka ne doseže.
trditev: MAT-SS-1/nacrtovalne-naloge#a-pod-3
besedilo: »$a < 3\,\mathrm{cm}$: krožnica kraka ne doseže, rešitve ni;« -/
theorem a_pod_3 {a : ℝ} (ha : 0 < a) (h : a < 3) : Lege 6 (π / 6) a = ∅ :=
  (lege (by norm_num) ostra.1 ostra.2.1 ha).1 (by rw [Real.sin_pi_div_six]; linarith)
example := a_pod_3 (a := 2) (by norm_num) (by norm_num)
/-- Razlaga 5 (c = 6, 30°): pri a = 3 je lega ena sama, nožišče D (|AD| = 3√3).
trditev: MAT-SS-1/nacrtovalne-naloge#a-3
besedilo: »$a = 3\,\mathrm{cm}$: ena rešitev;« -/
theorem a_3 : Lege 6 (π / 6) 3 = {naKraku (π / 6) (6 * (√3 / 2))} := by
  have := (lege (c := 6) (a := 3) (by norm_num) ostra.1 ostra.2.1 (by norm_num)).2.1 (by rw [Real.sin_pi_div_six]; norm_num)
  rwa [Real.cos_pi_div_six] at this
/-- Razlaga 5 (c = 6, 30°): pri 3 < a < 6 sta legi dve (Nika: a = 4).
trditev: MAT-SS-1/nacrtovalne-naloge#a-med
besedilo: »$3\,\mathrm{cm} < a < 6\,\mathrm{cm}$: dve rešitvi (Nikin primer);« -/
theorem a_med {a : ℝ} (h : 3 < a) (h' : a < 6) : (Lege 6 (π / 6) a).ncard = 2 ∧ (3 : ℝ) < 4 ∧ (4 : ℝ) < 6 :=
  ⟨((lege (by norm_num) ostra.1 ostra.2.1 (by linarith)).2.2.1 (by rw [Real.sin_pi_div_six]; linarith) h').2.2,
    by norm_num, by norm_num⟩
example := a_med (a := 4) (by norm_num) (by norm_num)
/-- Pomožno: premica kraka seka krožnico pri t = c·cos θ ∓ √(a² − (c·sin θ)²); pri a ≥ c je manjši t ≤ 0 (ni na kraku), 0
(točka A) natanko pri a = c.
pomozno – orodje (drugo presečišče premice s krožnico) -/
theorem drugo_presecisce {c θ a : ℝ} (hc : 0 < c) (hk : 0 ≤ Real.cos θ) (h : c ≤ a) :
    let t := c * Real.cos θ - √(a ^ 2 - (c * Real.sin θ) ^ 2)
    dist (naKraku θ t) c = a ∧ t ≤ 0 ∧ (t = 0 ↔ a = c) := by
  intro t
  have hcs := Real.cos_sq_add_sin_sq θ
  have hca : c ^ 2 ≤ a ^ 2 := by nlinarith
  have hD : (c * Real.cos θ) ^ 2 ≤ a ^ 2 - (c * Real.sin θ) ^ 2 := by nlinarith
  have hr := Real.sq_sqrt ((sq_nonneg _).trans hD)
  refine ⟨?_, sub_nonpos.2 (Real.le_sqrt_of_sq_le hD), fun h0 => ?_, ?_⟩
  · refine (sq_eq_sq₀ dist_nonneg (hc.le.trans h)).mp ?_
    have := krak_razdalja c _ _ t hcs
    rw [naKraku, this]; simp only [t]; linear_combination hr
  · rw [← sub_eq_zero.1 h0] at hr
    have : a ^ 2 = c ^ 2 := by linear_combination (-1) * hr + c ^ 2 * hcs
    exact (sq_eq_sq₀ (hc.le.trans h) hc.le).mp this
  · rintro rfl
    simp only [t]
    rw [show a ^ 2 - (a * Real.sin θ) ^ 2 = (a * Real.cos θ) ^ 2 by linear_combination (-a ^ 2) * hcs,
      sqrt_kv (by positivity), sub_self]
/-- Razlaga 5 (c = 6, 30°): pri a ≥ 6 je lega ena; drugo presečišče premice s krožnico ima t ≤ 0 (ni na kraku), pri a = 6 je
to točka A (t = 0).
trditev: MAT-SS-1/nacrtovalne-naloge#a-nad-6
besedilo: »$a \ge 6\,\mathrm{cm}$: ena rešitev, saj drugo presečišče ni več na kraku (pri $a = 6\,\mathrm{cm}$ je to točka $A$).« -/
theorem a_nad_6 {a : ℝ} (h : 6 ≤ a) : (Lege 6 (π / 6) a).ncard = 1 ∧ ∃ t ≤ 0, dist (naKraku (π / 6) t) (6 : ℝ) = a ∧
    (t = 0 ↔ a = 6) := by
  have k := drugo_presecisce (c := 6) (θ := π / 6) (by norm_num) (by rw [Real.cos_pi_div_six]; positivity) h
  exact ⟨nic_ena_dve.2.2.2 a h, _, k.2.1, k.1, k.2.2⟩
example := a_nad_6 (a := 6) le_rfl
/-- Razlaga 5: krožnici k(A, 3) in k(B, 3) pri |AB| = 7 nimata skupne točke, ker je 3 + 3 < 7.
trditev: MAT-SS-1/nacrtovalne-naloge#sss-ni
besedilo: »Opazi, da se loka ne sekata, ker je $3 + 3 < 7$.« -/
theorem sss_ni {A B : P} (h : dist A B = 7) : Metric.sphere A 3 ∩ Metric.sphere B 3 = ∅ ∧ (3 : ℝ) + 3 < 7 := by
  refine ⟨?_, by norm_num⟩
  ext C; simp only [Set.mem_inter_iff, Metric.mem_sphere, Set.mem_empty_iff_false, iff_false, not_and]
  intro h1 h2; rw [dist_comm] at h1; linarith [dist_triangle A C B]
example := sss_ni (A := (0 : ℂ)) (B := 7) (dist_c (by norm_num) (by norm_num))
/-- Razlaga 5 in Povzetek (SSS, Kot zgodba): krožnici k(A, b) in k(B, a) (A = 0, B = c > 0) se sekata v točkah z
Re z = x = (b² + c² − a²)/(2c) in (Im z)² = b² − x²; pri tem 4c²(b² − x²) = (a² − (b − c)²)((b + c)² − a²), zato sta
presečišči dve natanko pri |a − b| < c < a + b (pozitivni faktorji), eno pri enakosti, nobenega sicer. Dokazana sta
ta ↔ in razcep (`krozjici_faktor`); štetje presečišč sta `presecisce_kroznic` in `sss`.
pomozno – koordinatna oblika presečišč; lekcijska trditev o številu presečišč (SSS) je v presecisce_kroznic in sss -/
theorem krozjici (a b c : ℝ) (hc : 0 < c) (z : ℂ) :
    (dist z 0 = b ∧ dist z c = a ∧ 0 ≤ a ∧ 0 ≤ b) ↔
      (z.re = (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) ∧ z.im ^ 2 = b ^ 2 - ((b ^ 2 + c ^ 2 - a ^ 2) / (2 * c)) ^ 2 ∧
        0 ≤ a ∧ 0 ≤ b) := by
  have e1 := dist_c_sq z 0
  have e2 := dist_c_sq z c
  simp only [Complex.zero_re, Complex.zero_im, sub_zero, Complex.ofReal_re, Complex.ofReal_im] at e1 e2
  constructor
  · rintro ⟨h1, h2, ha, hb⟩
    rw [h1] at e1; rw [h2] at e2
    have hre : z.re = (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) := by
      field_simp; nlinarith
    exact ⟨hre, by rw [← hre]; linarith, ha, hb⟩
  · rintro ⟨hre, him, ha, hb⟩
    refine ⟨?_, ?_, ha, hb⟩
    · exact (sq_eq_sq₀ dist_nonneg hb).mp (by rw [e1, him, hre]; ring)
    · refine (sq_eq_sq₀ dist_nonneg ha).mp ?_
      rw [e2, show (z.re - c) ^ 2 + z.im ^ 2 = z.re ^ 2 + z.im ^ 2 - 2 * c * z.re + c ^ 2 by ring, him, hre]
      field_simp; ring
/-- Pomožno k `krozjici`: 4c²(b² − x²) = (a² − (b − c)²)((b + c)² − a²) za x = (b² + c² − a²)/(2c).
pomozno – orodje k krozjici (razcep) -/
theorem krozjici_faktor (a b c : ℝ) (hc : 0 < c) :
    4 * c ^ 2 * (b ^ 2 - ((b ^ 2 + c ^ 2 - a ^ 2) / (2 * c)) ^ 2) = (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) := by
  field_simp; ring
/-- Predpostavka trditev `krozjici` se da izpolniti (c = 70, Kot zgodba). -/
example : (0 : ℝ) < 70 := by norm_num
/-- Razlaga 4: pri SSS leži C na krožnicah k(B, a) in k(A, b); presečišči krožnic (|a − b| < c < a + b) sta dve, zrcalni
glede na AB (konjugirani), ena nad in ena pod AB.
trditev: MAT-SS-1/nacrtovalne-naloge#presecisce-kroznic
besedilo: »Oglišče $C$ je nato presečišče dveh množic točk, ki ustrezata danima podatkoma:« -/
theorem presecisce_kroznic {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : |a - b| < c) (h2 : c < a + b) :
    ∃ C : ℂ, 0 < C.im ∧ Metric.sphere (c : ℂ) a ∩ Metric.sphere (0 : ℂ) b = {C, ⟨C.re, -C.im⟩} := by
  have f := krozjici_faktor a b c hc
  obtain ⟨h3, h4⟩ := abs_lt.1 h1
  have pos : 0 < b ^ 2 - ((b ^ 2 + c ^ 2 - a ^ 2) / (2 * c)) ^ 2 := by
    have p : 0 < (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) := by
      rw [show (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) =
        ((a - b + c) * (a + b - c)) * ((b + c - a) * (b + c + a)) by ring]
      have := sub_pos.2 h2
      exact mul_pos (mul_pos (by linarith) (by linarith)) (mul_pos (by linarith) (by linarith))
    rw [← f] at p; exact pos_of_mul_pos_right p (by positivity)
  refine ⟨⟨(b ^ 2 + c ^ 2 - a ^ 2) / (2 * c), √(b ^ 2 - ((b ^ 2 + c ^ 2 - a ^ 2) / (2 * c)) ^ 2)⟩, Real.sqrt_pos.2 pos, ?_⟩
  ext z
  have k := krozjici a b c hc z
  simp only [Set.mem_inter_iff, Metric.mem_sphere, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨h, h'⟩
    obtain ⟨e1, e2, -⟩ := k.1 ⟨h', h, ha.le, hb.le⟩
    rw [← Real.sq_sqrt pos.le] at e2
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 e2 with e | e
    · left; exact Complex.ext e1 e
    · right; exact Complex.ext e1 e
  · intro h
    have : dist z 0 = b ∧ dist z c = a ∧ 0 ≤ a ∧ 0 ≤ b := k.2 (by
      rcases h with rfl | rfl
      · exact ⟨rfl, Real.sq_sqrt pos.le, ha.le, hb.le⟩
      · exact ⟨rfl, by rw [neg_sq]; exact Real.sq_sqrt pos.le, ha.le, hb.le⟩)
    exact ⟨this.2.1, this.1⟩
example := presecisce_kroznic (a := 3) (b := 5) (c := 7) (by norm_num) (by norm_num) (by norm_num) (by norm_num [abs_lt])
  (by norm_num)
/-- Razlaga 5 in Povzetek (KSK): kraka kotov α pri A = 0 in β pri B = c (0 < α, β < π) se nad AB sekata
(t, u > 0 s t·e^{iα} = c + u·e^{i(π − β)}) natanko tedaj, ko je α + β < π (180°).
trditev: MAT-SS-1/nacrtovalne-naloge#ksk-pogoj
besedilo: »Pri KSK mora biti $\alpha + \beta < 180^\circ$.« -/
theorem ksk_pogoj (c α β : ℝ) (hc : 0 < c) (hα : 0 < α) (hα' : α < π) (hβ : 0 < β) (hβ' : β < π) :
    (∃ t u : ℝ, 0 < t ∧ 0 < u ∧ t * Real.sin α = u * Real.sin β ∧ t * Real.cos α + u * Real.cos β = c) ↔
      α + β < π := by
  have sa := Real.sin_pos_of_pos_of_lt_pi hα hα'
  have sb := Real.sin_pos_of_pos_of_lt_pi hβ hβ'
  constructor
  · rintro ⟨t, u, ht, hu, h1, h2⟩
    have key : t * Real.sin (α + β) = c * Real.sin β := by
      rw [Real.sin_add]; linear_combination Real.sin β * h2 + Real.cos β * h1
    have hpos : 0 < Real.sin (α + β) := by
      have : 0 < t * Real.sin (α + β) := by rw [key]; positivity
      exact pos_of_mul_pos_right this ht.le
    by_contra hge
    push Not at hge
    have h' : Real.sin (α + β) = -Real.sin (α + β - π) := by rw [Real.sin_sub_pi]; ring
    have : 0 ≤ Real.sin (α + β - π) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    linarith
  · intro hs
    have hsab := Real.sin_pos_of_pos_of_lt_pi (by linarith) hs
    refine ⟨c * Real.sin β / Real.sin (α + β), c * Real.sin α / Real.sin (α + β), by positivity, by positivity,
      ?_, ?_⟩
    · field_simp
    · have hne := hsab.ne'
      field_simp
      rw [Real.sin_add]; ring
example := ksk_pogoj 5 (40 * π / 180) (70 * π / 180) (by norm_num) (by positivity) (by linarith [pi_pos]) (by positivity)
  (by linarith [pi_pos])
/-- Pomožno (SSS): nad AB (A = 0, B = c) je natanko ena točka C z |BC| = a in |AC| = b natanko tedaj, ko je
|a − b| < c < a + b; že obstoj takega C (pravega trikotnika) zahteva ta pogoj.
pomozno – orodje (SSS kot ↔) -/
theorem sss {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    ((∃! C : ℂ, 0 < C.im ∧ dist C c = a ∧ dist C 0 = b) ↔ |a - b| < c ∧ c < a + b) ∧
      ((∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b) → |a - b| < c ∧ c < a + b) := by
  have k : (∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b) → |a - b| < c ∧ c < a + b := by
    rintro ⟨C, hC, h1, h2⟩
    obtain ⟨-, e, -⟩ := (krozjici a b c hc C).1 ⟨h2, h1, ha.le, hb.le⟩
    have p : 0 < (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) := by
      rw [← krozjici_faktor a b c hc, ← e]; positivity
    have t1 := dist_triangle C (0 : ℂ) c
    have t2 := dist_triangle C (c : ℂ) 0
    have t3 := dist_triangle_left (0 : ℂ) (c : ℂ) C
    have d : dist (0 : ℂ) c = c := dist_c hc.le (by simp)
    rw [dist_comm (c : ℂ) 0, d, h1, h2] at t2; rw [d, h1, h2] at t1 t3
    rw [abs_lt]
    refine ⟨⟨lt_of_le_of_ne (by linarith) fun q => ?_, lt_of_le_of_ne (by linarith) fun q => ?_⟩,
      lt_of_le_of_ne (by linarith) fun q => ?_⟩
    · rw [show b = a + c by linarith] at p; ring_nf at p; exact lt_irrefl _ p
    · rw [show a = b + c by linarith] at p; ring_nf at p; exact lt_irrefl _ p
    · rw [q] at p; ring_nf at p; exact lt_irrefl _ p
  refine ⟨⟨fun ⟨C, h, _⟩ => k ⟨C, h.1.ne', h.2⟩, fun ⟨h1, h2⟩ => ?_⟩, k⟩
  obtain ⟨C, hC, e⟩ := presecisce_kroznic ha hb hc h1 h2
  have m : ∀ z : ℂ, dist z c = a ∧ dist z 0 = b ↔ z = C ∨ z = ⟨C.re, -C.im⟩ := fun z => by
    have := Set.ext_iff.1 e z
    simpa only [Set.mem_inter_iff, Metric.mem_sphere, Set.mem_insert_iff, Set.mem_singleton_iff] using this
  refine ⟨C, ⟨hC, (m C).2 (Or.inl rfl)⟩, fun z ⟨hz, h⟩ => ?_⟩
  rcases (m z).1 h with h | h
  · exact h
  · rw [h] at hz; simp only at hz; linarith
/-- Pomožno (KSK): kraka kotov α pri A = 0 in β pri B = c se nad AB sekata v natanko eni točki natanko tedaj, ko je
α + β < π.
pomozno – orodje (KSK z enoličnostjo) -/
theorem ksk {c α β : ℝ} (hc : 0 < c) (hα : 0 < α) (hα' : α < π) (hβ : 0 < β) (hβ' : β < π) :
    (∃! C : ℂ, ∃ t u : ℝ, 0 < t ∧ 0 < u ∧ C = naKraku α t ∧ C = c + u * ⟨-Real.cos β, Real.sin β⟩) ↔ α + β < π := by
  have k := ksk_pogoj c α β hc hα hα' hβ hβ'
  have e : ∀ t u : ℝ, naKraku α t = c + u * ⟨-Real.cos β, Real.sin β⟩ ↔
      t * Real.sin α = u * Real.sin β ∧ t * Real.cos α + u * Real.cos β = c := fun t u => by
    rw [Complex.ext_iff]; simp [naKraku]
    exact ⟨fun h => ⟨h.2, by linarith [h.1]⟩, fun h => ⟨by linarith [h.2], h.1⟩⟩
  constructor
  · rintro ⟨C, ⟨t, u, ht, hu, h1, h2⟩, -⟩
    exact k.1 ⟨t, u, ht, hu, (e t u).1 (h1 ▸ h2)⟩
  · intro h
    obtain ⟨t, u, ht, hu, h'⟩ := k.2 h
    refine ⟨naKraku α t, ⟨t, u, ht, hu, rfl, (e t u).2 h'⟩, ?_⟩
    rintro D ⟨t₁, u₁, -, -, rfl, h₂⟩
    have h₃ := (e t₁ u₁).1 h₂
    have p := Real.sin_pos_of_pos_of_lt_pi (by linarith : 0 < α + β) h
    have q : t₁ * Real.sin (α + β) = t * Real.sin (α + β) := by
      rw [Real.sin_add]
      linear_combination Real.sin β * (h₃.2 - h'.2) + Real.cos β * (h₃.1 - h'.1)
    rw [mul_right_cancel₀ p.ne' q]
/-- Razlaga 5 (SKS ima natanko eno rešitev): obstoj (C = 0, B = a, A = b·e^{iγ} v ℂ ima |CB| = a, |CA| = b; da je
kot pri C res γ za 0 ≤ γ ≤ π, je `sks_kot`), enoličnost do skladnosti (dva trikotnika z istima stranicama in kotom
med njima sta skladna).
pomozno – izrek dokaže enoličnost (skladnost) in razdalji v modelu, kot γ pa sks_kot; stavek »natanko eno rešitev« trdi oboje -/
theorem sks (a b γ : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) {A B C A₁ B₁ C₁ : P} (h : ∠ A C B = ∠ A₁ C₁ B₁)
    (h1 : dist A C = dist A₁ C₁) (h2 : dist C B = dist C₁ B₁) :
    (dist (0 : ℂ) a = a ∧ dist (0 : ℂ) (b * Complex.exp (γ * Complex.I)) = b) ∧ (![A, C, B] ≅ ![A₁, C₁, B₁]) := by
  refine ⟨⟨?_, ?_⟩, side_angle_side h h1 h2⟩
  · rw [Complex.dist_eq, zero_sub, norm_neg, Complex.norm_real, Real.norm_of_nonneg ha]
  · rw [Complex.dist_eq, zero_sub, norm_neg, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
      Real.norm_of_nonneg hb]
/-- Predpostavke trditve `sks` se dajo izpolniti (a = 5, b = 4, Primer 1). -/
example : (0 : ℝ) ≤ 5 ∧ (0 : ℝ) ≤ 4 := by norm_num
/-- Razlaga 5 (SKS, obstoj s kotom): za a, b > 0 in 0 ≤ γ ≤ π (0° do 180°) ima trikotnik C = 0, B = a,
A = b·e^{iγ} pri C res kot ∠BCA = γ (stranici |CB| = a, |CA| = b sta v `sks`).
pomozno – dopolnilo k sks: v koordinatnem modelu je kot pri C res γ -/
theorem sks_kot (a b γ : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 ≤ γ) (hπ : γ ≤ π) :
    ∠ (a : ℂ) 0 (b * Complex.exp (γ * Complex.I)) = γ := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
  unfold InnerProductGeometry.angle
  have n1 : ‖(a : ℂ)‖ = a := by rw [Complex.norm_real, Real.norm_of_nonneg ha.le]
  have n2 : ‖(b : ℂ) * Complex.exp (γ * Complex.I)‖ = b := by
    rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hb.le]
  have hi : inner ℝ (a : ℂ) ((b : ℂ) * Complex.exp (γ * Complex.I)) = a * (b * Real.cos γ) := by
    rw [Complex.inner, Complex.exp_mul_I]
    simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]; ring
  rw [n1, n2, hi, show a * (b * Real.cos γ) / (a * b) = Real.cos γ by field_simp, Real.arccos_cos h0 hπ]
/-- Predpostavke trditve `sks_kot` se dajo izpolniti (a = 5, b = 4, γ = π/3, Primer 1). -/
example : (0 : ℝ) < 5 ∧ (0 : ℝ) < 4 ∧ (0 : ℝ) ≤ π / 3 ∧ π / 3 ≤ π :=
  ⟨by norm_num, by norm_num, by positivity, by linarith [pi_pos]⟩

/-! ## Rešeni primeri -/
/-- Pomožno: kot med točkama na krakih s smerema x in y (x ≤ y ≤ x + π) je y − x.
pomozno – orodje (kot med krakoma) -/
theorem kot_kraka {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h0 : x ≤ y) (h1 : y ≤ x + π) :
    ∠ (naKraku x a) 0 (naKraku y b) = y - x := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
  unfold InnerProductGeometry.angle
  have n : ∀ θ t : ℝ, 0 ≤ t → ‖naKraku θ t‖ = t := fun θ t ht => by
    have := na_kraku_dist θ ht; rwa [dist_zero_left] at this
  rw [n x a ha.le, n y b hb.le, show inner ℝ (naKraku x a) (naKraku y b) = a * b * Real.cos (y - x) by
    rw [Real.cos_sub]; simp [Complex.inner, naKraku]; ring, mul_div_cancel_left₀ _ (by positivity),
    Real.arccos_cos (by linarith) (by linarith)]
/-- Pomožno: razdalja dveh točk na istem kraku.
pomozno – orodje (razdalja na kraku) -/
theorem kraka_razdalja (θ s t : ℝ) : dist (naKraku θ s) (naKraku θ t) = |s - t| := by
  refine dist_c (abs_nonneg _) ?_
  rw [sq_abs]; simp [naKraku]; linear_combination (s - t) ^ 2 * Real.cos_sq_add_sin_sq θ
/-- Povzetek (SSS): natanko en trikotnik nad AB (C z |BC| = a, |AC| = b) ⇔ |a − b| < c < a + b.
trditev: MAT-SS-1/nacrtovalne-naloge#sss-povzetek
besedilo: »$$|a - b| < c < a + b$$« -/
theorem sss_povzetek {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (∃! C : ℂ, 0 < C.im ∧ dist C c = a ∧ dist C 0 = b) ↔ |a - b| < c ∧ c < a + b := (sss ha hb hc).1
example := sss_povzetek (a := 3) (b := 4) (c := 5) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek (KSK): kraka se nad AB sekata v natanko eni točki ⇔ α + β < π.
trditev: MAT-SS-1/nacrtovalne-naloge#ksk-povzetek
besedilo: »**KSK** zahteva $\alpha + \beta < 180^\circ$.« -/
theorem ksk_povzetek {c α β : ℝ} (hc : 0 < c) (hα : 0 < α) (hα' : α < π) (hβ : 0 < β) (hβ' : β < π) :
    (∃! C : ℂ, ∃ t u : ℝ, 0 < t ∧ 0 < u ∧ C = naKraku α t ∧ C = c + u * ⟨-Real.cos β, Real.sin β⟩) ↔ α + β < π :=
  ksk hc hα hα' hβ hβ'
example := ksk_povzetek (c := 5) (α := π / 4) (β := π / 6) (by norm_num) (by positivity) (by linarith [pi_pos])
  (by positivity) (by linarith [pi_pos])
/-- Ponovitev (SSS): pravi trikotnik (C ni na premici AB) s stranicami a, b, c obstaja natanko pri |a − b| < c < a + b.
trditev: MAT-SS-1/nacrtovalne-naloge#sss-ponovitev
besedilo: »SSS: $|a - b| < c < a + b$ (na pamet)« -/
theorem sss_ponovitev {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b) ↔ |a - b| < c ∧ c < a + b :=
  ⟨(sss ha hb hc).2, fun h => ((sss ha hb hc).1.2 h).imp fun _ k => ⟨k.1.1.ne', k.1.2⟩⟩
example := sss_ponovitev (a := 3) (b := 4) (c := 5) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev (KSK): v trikotniku (C ni na AB) je α + β < 180°, ker je vsota vseh treh kotov 180° in γ > 0.
trditev: MAT-SS-1/nacrtovalne-naloge#ksk-ponovitev
besedilo: »KSK: $\alpha + \beta < 180^\circ$ (na pamet)« -/
theorem ksk_ponovitev {A B C : P} (hAC : A ≠ C) (hC : 0 < ∠ B C A) : ∠ C A B + ∠ A B C < π := by
  have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi B hAC.symm
  linarith [EuclideanGeometry.angle_comm C A B, EuclideanGeometry.angle_comm A B C, EuclideanGeometry.angle_comm B C A]
example := ksk_ponovitev (A := naKraku 0 1) (B := naKraku (π / 6) 1) (C := (0 : ℂ))
  (fun h => by have := na_kraku_dist 0 (t := 1) (by norm_num); rw [h, dist_self] at this; norm_num at this)
  (by rw [EuclideanGeometry.angle_comm, kot_kraka one_pos one_pos ostra.1.le (by linarith [pi_pos])]; linarith [pi_pos])
/-- Pogoste napake: pri a + b = c imata krožnici eno samo skupno točko, ki leži na daljici AB (C = b, »trikotnik« je ravna
črta); trikotnika ni, neenakost je stroga.
trditev: MAT-SS-1/nacrtovalne-naloge#napaka-enacaj
besedilo: »Pri $a + b = c$ se loka dotakneta na daljici $AB$ in »trikotnik« je ravna črta. Neenakost $|a - b| < c < a + b$ je stroga.« -/
theorem napaka_enacaj {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a + b = c) :
    Metric.sphere (c : ℂ) a ∩ Metric.sphere (0 : ℂ) b = {(b : ℂ)} ∧ Wbtw ℝ (0 : ℂ) b c ∧
      ((∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b) ↔ |a - b| < c ∧ c < a + b) ∧
      ¬ ∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b := by
  have hc : 0 < c := by linarith
  refine ⟨?_, ?_, sss_ponovitev ha hb hc, fun hn => ?_⟩
  · ext z
    have k := krozjici a b c hc z
    have e : (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) = b := by rw [← h]; field_simp; ring
    rw [e, sub_self] at k
    simp only [Set.mem_inter_iff, Metric.mem_sphere, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have := k.1 ⟨h2, h1, ha.le, hb.le⟩
      exact Complex.ext this.1 (by simpa using this.2.1)
    · rintro rfl
      have := k.2 ⟨by simp, by simp, ha.le, hb.le⟩
      exact ⟨this.2.1, this.1⟩
  · rw [← dist_add_dist_eq_iff, dist_c (d := b) hb.le (by simp), dist_c (d := a) ha.le (by simp; rw [← h]; ring),
      dist_c (d := c) hc.le (by simp)]; linarith
  · exact absurd ((sss ha hb hc).2 hn).2 (by linarith)
example := napaka_enacaj (a := 4) (b := 9) (c := 13) (by norm_num) (by norm_num) (by norm_num)
/-- Pazi na: pri a + b = c ni točke C zunaj premice AB z |BC| = a in |AC| = b.
trditev: MAT-SS-1/nacrtovalne-naloge#pazi-stroga
besedilo: »Trikotniška neenakost je stroga: pri $a + b = c$ trikotnika ni.« -/
theorem pazi_stroga {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a + b = c) :
    ¬ ∃ C : ℂ, C.im ≠ 0 ∧ dist C c = a ∧ dist C 0 = b := (napaka_enacaj ha hb h).2.2.2
example := pazi_stroga (a := 4) (b := 9) (c := 13) (by norm_num) (by norm_num) (by norm_num)
/-- Uvod in `RACUN` (Nika: c = 6, 30°, a = 4): d = 3 < 4 < 6, dve legi |AC| = √27 ∓ √7 ≈ 2,55 in 7,84
(≈ 2,6 km in 7,8 km); √27 = 6·√3/2, √7 = √(4² − 3²).
trditev: MAT-SS-1/nacrtovalne-naloge#nika
besedilo: »Koča je lahko približno 2,6 km ali 7,8 km od vasi.« -/
theorem nika : 6 * (1 / 2 : ℝ) = 3 ∧ (6 : ℝ) * (√3 / 2) = √27 ∧ √((4 : ℝ) ^ 2 - (6 * (1 / 2)) ^ 2) = √7 ∧
    |√27 - √7 - 255 / 100| < 5 / 1000 ∧ |√27 - √7 - 26 / 10| < 5 / 100 ∧ |√27 + √7 - 784 / 100| < 5 / 1000 ∧
    |√27 + √7 - 78 / 10| < 5 / 100 := by
  have l27 : (5196 / 1000 : ℝ) < √27 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u27 : √(27 : ℝ) < 5197 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l7 : (2645 / 1000 : ℝ) < √7 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u7 : √(7 : ℝ) < 2646 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, ?_, by norm_num, ?_, ?_, ?_, ?_⟩
  · rw [show (27 : ℝ) = 3 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), sqrt_kv (by norm_num)]; ring
  all_goals rw [abs_lt]; constructor <;> linarith
/-- Primer 1, korak 1: v merilu 1 : 100 000 je 5 km (500 000 cm) 5 cm, 4 km pa 4 cm.
trditev: MAT-SS-1/nacrtovalne-naloge#primer1-merilo
besedilo: »Na zemljevidu je $a = 5\,\mathrm{cm}$, $b = 4\,\mathrm{cm}$.« -/
theorem primer1_merilo : (5 * 1000 * 100 : ℝ) / 100000 = 5 ∧ (4 * 1000 * 100 : ℝ) / 100000 = 4 := by norm_num
/-- Primer 1, korak 2: na krakih kota 60° z vrhom C = 0 je na prvem ena sama točka z |CB| = 5, na drugem ena sama z
|CA| = 4; to sta B = 5 in A = 2 + 2√3·i.
trditev: MAT-SS-1/nacrtovalne-naloge#primer1-opis
besedilo: »Opis: kot $\gamma = 60^\circ$ z vrhom $C$; $k(C, 5\,\mathrm{cm})$ seka prvi krak v $B$; $k(C, 4\,\mathrm{cm})$ seka drugi krak v $A$; nariši $AB$.« -/
theorem primer1_opis : ∠ (naKraku 0 5) 0 (naKraku (π / 3) 4) = π / 3 ∧
    {B : ℂ | (∃ t, 0 < t ∧ B = naKraku 0 t) ∧ dist 0 B = 5} = {5} ∧
    {A : ℂ | (∃ t, 0 < t ∧ A = naKraku (π / 3) t) ∧ dist 0 A = 4} = {⟨2, 2 * √3⟩} := by
  have k : ∀ θ d : ℝ, 0 < d → {B : ℂ | (∃ t, 0 < t ∧ B = naKraku θ t) ∧ dist 0 B = d} = {naKraku θ d} := by
    intro θ d hd; ext B; constructor
    · rintro ⟨⟨t, ht, rfl⟩, h⟩; rw [na_kraku_dist θ ht.le] at h; rw [h]; rfl
    · rintro rfl; exact ⟨⟨d, hd, rfl⟩, na_kraku_dist θ hd.le⟩
  refine ⟨?_, ?_, ?_⟩
  · rw [kot_kraka (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])]; ring
  · rw [k 0 5 (by norm_num)]; congr 1; apply Complex.ext <;> simp [naKraku]
  · rw [k _ 4 (by norm_num)]; congr 1; apply Complex.ext <;> simp [naKraku] <;> ring
/-- Primer 1 (SKS, C = 0, B = 5, A = 4·(1/2 + (√3/2)i) = 2 + 2√3·i): višina 4√3/2 = 2√3 ≈ 3,46, 5 − 2 = 3,
c = √(3² + (2√3)²) = √21 ≈ 4,58 ≈ 4,6.
trditev: MAT-SS-1/nacrtovalne-naloge#primer1
besedilo: »Nožišče je 2 cm od $C$, višina je $\frac{4\sqrt{3}}{2} = 2\sqrt{3} \approx 3{,}46\,\mathrm{cm}$. Do $B$ ostane $5 - 2 = 3\,\mathrm{cm}$, zato je $c = \sqrt{3^2 + (2\sqrt{3})^2} = \sqrt{21} \approx 4{,}58\,\mathrm{cm}$.« -/
theorem primer1 : dist (⟨2, 2 * √3⟩ : ℂ) 5 = √21 ∧ dist (0 : ℂ) ⟨2, 2 * √3⟩ = 4 ∧ 4 * √3 / 2 = 2 * √3 ∧
    |2 * √3 - 346 / 100| < 5 / 1000 ∧ (5 : ℝ) - 2 = 3 ∧ √((3 : ℝ) ^ 2 + (2 * √3) ^ 2) = √21 ∧
    |√(21 : ℝ) - 458 / 100| < 5 / 1000 ∧ |√(21 : ℝ) - 46 / 10| < 5 / 100 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have l3 : (17320 / 10000 : ℝ) < √3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u3 : √(3 : ℝ) < 17321 / 10000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l21 : (4582 / 1000 : ℝ) < √21 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u21 : √(21 : ℝ) < 4583 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨?_, ?_, by ring, ?_, by norm_num, ?_, ?_, ?_⟩
  · rw [Complex.dist_eq_re_im]; congr 1; simp; nlinarith [h3]
  · exact dist_c (by norm_num) (by simp; nlinarith [h3])
  · rw [abs_lt]; constructor <;> linarith
  · congr 1; nlinarith [h3]
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Primer 1 (kot pri C je 60°): ∠BCA za B = 5, A = 2 + 2√3·i je π/3.
pomozno – preverja, da ima koordinatni model Primera 1 pri C kot 60° (podatek naloge) -/
theorem primer1_kot : ∠ (5 : ℂ) 0 ⟨2, 2 * √3⟩ = π / 3 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
  unfold InnerProductGeometry.angle
  have n1 : ‖(5 : ℂ)‖ = 5 := by simp
  have n2 : ‖(⟨2, 2 * √3⟩ : ℂ)‖ = 4 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; simp
    rw [show (2 : ℝ) ^ 2 + (2 * √3) ^ 2 = 4 ^ 2 by nlinarith [h3], sqrt_kv (by norm_num)]
  rw [n1, n2]
  simp [Complex.inner]
  rw [show (2 : ℝ) * 5 / (5 * 4) = Real.cos (π / 3) by rw [Real.cos_pi_div_three]; norm_num,
    Real.arccos_cos (by positivity) (by linarith [pi_pos])]
/-- Primer 2: c = 7, v_c = 4, α = 45°: krak {t(1 + i), t > 0} seka vzporednico Im z = 4 v eni sami točki C(4, 4).
trditev: MAT-SS-1/nacrtovalne-naloge#primer2
besedilo: »Diskusija: krak kota $45^\circ$ ni vzporeden s $p$, zato ga seka v eni točki.« -/
theorem primer2 (z : ℂ) : (z.im = 4 ∧ ∃ t : ℝ, 0 < t ∧ z = t * (1 + Complex.I)) ↔ z = ⟨4, 4⟩ := by
  constructor
  · rintro ⟨h1, t, ht, rfl⟩
    simp at h1
    rw [h1]; apply Complex.ext <;> simp
  · rintro rfl
    exact ⟨rfl, 4, by norm_num, by apply Complex.ext <;> simp⟩
/-- Primer 2, korak 2: točka na simetrali pravega kota pri A (med AB in pravokotnico) je na kraku kota 45°; ta seka
vzporednico na višini 4 v točki C = 4 + 4i.
trditev: MAT-SS-1/nacrtovalne-naloge#primer2-opis
besedilo: »v $A$ pravokotnica na $AB$, simetrala tega pravega kota je krak kota $45^\circ$; na pravokotnico od $A$ naneseš 4 cm in skozi to točko narišeš $p \parallel AB$; $C$ je presečišče kraka in $p$« -/
theorem primer2_opis : ∠ (7 : ℂ) 0 (4 * Complex.I) = π / 2 ∧ ∠ (7 : ℂ) 0 (naKraku (π / 4) 1) = π / 2 / 2 ∧
    ∠ (naKraku (π / 4) 1) 0 (4 * Complex.I) = π / 2 / 2 ∧
    ∀ C : ℂ, (C.im = (4 * Complex.I).im ∧ ∃ t : ℝ, 0 < t ∧ C = naKraku (π / 4) t) ↔ C = ⟨4, 4⟩ := by
  have e0 : (7 : ℂ) = naKraku 0 7 := by apply Complex.ext <;> simp [naKraku]
  have e1 : (4 * Complex.I : ℂ) = naKraku (π / 2) 4 := by apply Complex.ext <;> simp [naKraku]
  have h2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hp : 0 < √(2 : ℝ) := by positivity
  refine ⟨?_, ?_, ?_, fun C => ⟨?_, ?_⟩⟩
  · rw [e0, e1, kot_kraka (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])]; ring
  · rw [e0, kot_kraka (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])]; ring
  · rw [e1, kot_kraka (by norm_num) (by norm_num) (by linarith [pi_pos]) (by linarith [pi_pos])]; ring
  · rintro ⟨h, t, ht, rfl⟩
    simp [naKraku] at h
    apply Complex.ext <;> simp [naKraku] <;> linarith
  · rintro rfl
    refine ⟨by simp, 4 * √2, by positivity, ?_⟩
    apply Complex.ext <;> simp [naKraku] <;> nlinarith
/-- Primer 2, korak 3: za točko C na kraku 45° z višino 4 sta kateti |AN| in |CN| enaki, N = (4, 0) je 4 cm od A.
trditev: MAT-SS-1/nacrtovalne-naloge#primer2-nozisce
besedilo: »Pri $\alpha = 45^\circ$ sta kateti enaki, zato je nožišče višine 4 cm od $A$.« -/
theorem primer2_nozisce {t : ℝ} (ht : 0 < t) (h : (naKraku (π / 4) t).im = 4) :
    dist (0 : ℂ) ⟨(naKraku (π / 4) t).re, 0⟩ = dist (naKraku (π / 4) t) ⟨(naKraku (π / 4) t).re, 0⟩ ∧
      dist (0 : ℂ) ⟨(naKraku (π / 4) t).re, 0⟩ = 4 := by
  rw [(primer2_opis.2.2.2 _).1 ⟨by rw [h]; simp, t, ht, rfl⟩]
  rw [dist_c (d := 4) (z := (0 : ℂ)) (by norm_num) (by norm_num), dist_c (d := 4) (by norm_num) (by norm_num)]
  exact ⟨rfl, rfl⟩
example := primer2_nozisce (t := 4 * √2) (by positivity)
  (by have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num); simp [naKraku]; nlinarith)
/-- Primer 3 (formule): pri 30° je |BD| = c/2; za vsako lego C na kraku z |BC| = a velja Pitagorov izrek v ABD in BDC.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-formule
besedilo: »$C = $ presečišče kraka in $k(B, a)$; $d = \dfrac{c}{2}$; Pitagorov izrek v trikotnikih $ABD$ in $BDC$« -/
theorem primer3_formule {c a : ℝ} (hc : 0 < c) {C : ℂ} (hC : C ∈ Lege c (π / 6) a) :
    let D := naKraku (π / 6) (c * Real.cos (π / 6))
    (∃ t, 0 < t ∧ C = naKraku (π / 6) t) ∧ C ∈ Metric.sphere (c : ℂ) a ∧ dist D c = c / 2 ∧
      dist 0 D ^ 2 + dist D c ^ 2 = dist (0 : ℂ) c ^ 2 ∧ dist D C ^ 2 + dist D c ^ 2 = dist C c ^ 2 := by
  intro D
  have d1 : dist D c = c / 2 := by
    rw [(nozisce_krak hc (by rw [Real.sin_pi_div_six]; norm_num)).2, Real.sin_pi_div_six]; ring
  have hk : 0 ≤ c * Real.cos (π / 6) := by rw [Real.cos_pi_div_six]; positivity
  have hs := Real.cos_sq_add_sin_sq (π / 6)
  obtain ⟨⟨t, ht, rfl⟩, h⟩ := hC
  refine ⟨⟨t, ht, rfl⟩, h, d1, ?_, ?_⟩
  · rw [d1, na_kraku_dist _ hk, dist_c (d := c) hc.le (by simp), Real.cos_pi_div_six]
    have := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num); linear_combination (c ^ 2 / 4) * this
  · have k := krak_razdalja c _ _ t hs
    rw [d1, kraka_razdalja, sq_abs, naKraku, k, Real.sin_pi_div_six]; ring
example := primer3_formule (c := 6) (a := 6) (by norm_num) (C := naKraku (π / 6) (2 * (6 * Real.cos (π / 6)))) (by
  have hs := Real.cos_sq_add_sin_sq (π / 6)
  refine ⟨⟨_, by rw [Real.cos_pi_div_six]; positivity, rfl⟩, (sq_eq_sq₀ dist_nonneg (by norm_num)).mp ?_⟩
  rw [naKraku, krak_razdalja _ _ _ _ hs]; linear_combination 36 * hs)
/-- Primer 3 in `RACUN`: c = 10, 30°, a = 8: d = 10/2 = 5 < 8 < 10 (dve rešitvi); |AD| = √(10² − 5²) = √75 ≈ 8,66,
|DC| = √(8² − 5²) = √39 ≈ 6,24, |AC₁| = √75 − √39 ≈ 2,42 (≈ 2,4), |AC₂| = √75 + √39 ≈ 14,91 (≈ 14,9),
|C₁C₂| = 2√39 ≈ 12,49 (≈ 12,5); dotik pri a = d = 5; ck = 10·√3/2 = √75.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3
besedilo: »Račun za preizkus: $|AD| = \sqrt{10^2 - 5^2} = \sqrt{75} \approx 8{,}66\,\mathrm{km}$ in $|DC_1| = |DC_2| = \sqrt{8^2 - 5^2} = \sqrt{39} \approx 6{,}24\,\mathrm{km}$. 5. Od pristanišča: $|AC_1| = \sqrt{75} - \sqrt{39} \approx 2{,}42\,\mathrm{km}$ in $|AC_2| = \sqrt{75} + \sqrt{39} \approx 14{,}91\,\mathrm{km}$. V dosegu je pot $|C_1C_2| = 2\sqrt{39} \approx 12{,}49\,\mathrm{km}$.« -/
theorem primer3 : (10 : ℝ) / 2 = 5 ∧ (10 : ℝ) * (1 / 2) = 5 ∧ (5 : ℝ) < 8 ∧ (8 : ℝ) < 10 ∧
    √((10 : ℝ) ^ 2 - 5 ^ 2) = √75 ∧ (10 : ℝ) * (√3 / 2) = √75 ∧ √((8 : ℝ) ^ 2 - 5 ^ 2) = √39 ∧
    |√(75 : ℝ) - 866 / 100| < 5 / 1000 ∧ |√(39 : ℝ) - 624 / 100| < 5 / 1000 ∧
    |√75 - √39 - 242 / 100| < 5 / 1000 ∧ |√75 + √39 - 1491 / 100| < 5 / 1000 ∧
    √75 + √39 - (√75 - √39) = 2 * √39 ∧ |2 * √(39 : ℝ) - 1249 / 100| < 5 / 1000 ∧
    |√75 - √39 - 24 / 10| < 5 / 100 ∧ |√75 + √39 - 149 / 10| < 5 / 100 ∧ |2 * √(39 : ℝ) - 125 / 10| < 5 / 100 := by
  have l75 : (86602 / 10000 : ℝ) < √75 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u75 : √(75 : ℝ) < 86603 / 10000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l39 : (62449 / 10000 : ℝ) < √39 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u39 : √(39 : ℝ) < 62450 / 10000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num, ?_, ?_, ?_, ?_,
    by ring, ?_, ?_, ?_, ?_⟩
  · rw [show (75 : ℝ) = 5 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num), sqrt_kv (by norm_num)]; ring
  all_goals rw [abs_lt]; constructor <;> linarith
/-- Pomožno: c = 10, 30°, a = 8: legi sta na razdaljah √75 ∓ √39 od A.
pomozno – orodje (legi ladje) -/
theorem ladja : Lege 10 (π / 6) 8 = {naKraku (π / 6) (√75 - √39), naKraku (π / 6) (√75 + √39)} ∧
    (Lege 10 (π / 6) 8).ncard = 2 ∧ 0 < √75 - √39 ∧ 10 * Real.cos (π / 6) = √75 := by
  have h := (lege (c := 10) (a := 8) (by norm_num) ostra.1 ostra.2.1 (by norm_num)).2.2.1
    (by rw [Real.sin_pi_div_six]; norm_num) (by norm_num)
  rw [Real.sin_pi_div_six, Real.cos_pi_div_six, primer3.2.2.2.2.2.1,
    show (8 : ℝ) ^ 2 - (10 * (1 / 2)) ^ 2 = 39 by norm_num] at h
  exact ⟨h.2.1, h.2.2, h.1, by rw [Real.cos_pi_div_six, primer3.2.2.2.2.2.1]⟩
/-- Primer 3, korak 1: 8 < 10, kot 30° je nasproti krajše stranice; na kraku sta točki, oddaljeni 8 od B, res dve.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-analiza
besedilo: »iščemo točke na kraku, 8 km od $B$. Kot ne leži med stranicama in $a < c$: morda sta rešitvi dve.« -/
theorem primer3_analiza : (8 : ℝ) < 10 ∧ (Lege 10 (π / 6) 8).ncard = 2 := ⟨by norm_num, ladja.2.1⟩
/-- Primer 3, korak 2: krak kota 30° razpolavlja kot 60°, krožnica k(B, 8) ga seka v C₁ in C₂.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-opis
besedilo: »kot $30^\circ$ v $A$ (simetrala kota $60^\circ$); $k(B, 8\,\mathrm{cm})$ seka krak v $C_1$ in $C_2$.« -/
theorem primer3_opis : ∠ (naKraku 0 1) 0 (naKraku (π / 6) 1) = 30 * π / 180 ∧
    ∠ (naKraku 0 1) 0 (naKraku (π / 6) 1) = ∠ (naKraku 0 1) 0 (naKraku (π / 3) 1) / 2 ∧
    Lege 10 (π / 6) 8 = {naKraku (π / 6) (√75 - √39), naKraku (π / 6) (√75 + √39)} := by
  have hp := pi_pos
  rw [kot_kraka one_pos one_pos (by positivity) (by linarith), kot_kraka one_pos one_pos (by positivity) (by linarith)]
  exact ⟨by ring, by ring, ladja.1⟩
/-- Primer 3, korak 3: ABD ima pri D pravi kot in je polovica enakostraničnega (z B′), |BD| = 5 = 10/2; ker je 5 < 8 < 10, sta rešitvi dve.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-diskusija
besedilo: »$D$ je nožišče pravokotnice iz $B$ na pot. Trikotnik $ABD$ je polovica enakostraničnega s stranico 10 km, zato $d = |BD| = 5\,\mathrm{km}$. Ker je $5 < 8 < 10$, sta rešitvi dve.« -/
theorem primer3_diskusija : let D := naKraku (π / 6) √75
    ∠ ((10 : ℝ) : ℂ) D 0 = π / 2 ∧ dist D (10 : ℝ) = 10 / 2 ∧ (10 : ℝ) / 2 = 5 ∧ ((5 : ℝ) < 8 ∧ (8 : ℝ) < 10) ∧
      (Lege 10 (π / 6) 8).ncard = 2 ∧
      ∃ B', D = midpoint ℝ ((10 : ℝ) : ℂ) B' ∧ dist 0 B' = dist ((10 : ℝ) : ℂ) 0 ∧
        dist ((10 : ℝ) : ℂ) B' = dist ((10 : ℝ) : ℂ) 0 := by
  intro D
  have k := nozisce_krak (c := 10) (θ := π / 6) (by norm_num) (by rw [Real.sin_pi_div_six]; norm_num)
  rw [ladja.2.2.2, Real.sin_pi_div_six] at k
  exact ⟨k.1, by rw [k.2]; ring, by norm_num, by norm_num, ladja.2.1,
    (polovica (kot_krak (by norm_num) (by positivity) ostra.1.le (by linarith [pi_pos])) k.1).1⟩
/-- Primer 3, korak 4: |AD| = √(10² − 5²) = √75 ≈ 8,66 in |DC₁| = |DC₂| = √(8² − 5²) = √39 ≈ 6,24.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-korak4
besedilo: »Račun za preizkus: $|AD| = \sqrt{10^2 - 5^2} = \sqrt{75} \approx 8{,}66\,\mathrm{km}$ in $|DC_1| = |DC_2| = \sqrt{8^2 - 5^2} = \sqrt{39} \approx 6{,}24\,\mathrm{km}$.« -/
theorem primer3_korak4 : let D := naKraku (π / 6) √75
    dist 0 D = √75 ∧ √((10 : ℝ) ^ 2 - 5 ^ 2) = √75 ∧ |√(75 : ℝ) - 866 / 100| < 5 / 1000 ∧
      dist D (naKraku (π / 6) (√75 - √39)) = √39 ∧ dist D (naKraku (π / 6) (√75 + √39)) = √39 ∧
      √((8 : ℝ) ^ 2 - 5 ^ 2) = √39 ∧ |√(39 : ℝ) - 624 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, -, h1, -, h2, h3, h4, -⟩ := primer3
  have p := Real.sqrt_nonneg 39
  refine ⟨na_kraku_dist _ (Real.sqrt_nonneg _), h1, h3, ?_, ?_, h2, h4⟩
  · rw [kraka_razdalja, sub_sub_cancel, abs_of_nonneg p]
  · rw [kraka_razdalja, sub_add_cancel_left, abs_neg, abs_of_nonneg p]
/-- Primer 3, korak 5: |AC₁| = √75 − √39 ≈ 2,42, |AC₂| = √75 + √39 ≈ 14,91, |C₁C₂| = 2√39 ≈ 12,49.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-korak5
besedilo: »Od pristanišča: $|AC_1| = \sqrt{75} - \sqrt{39} \approx 2{,}42\,\mathrm{km}$ in $|AC_2| = \sqrt{75} + \sqrt{39} \approx 14{,}91\,\mathrm{km}$. V dosegu je pot $|C_1C_2| = 2\sqrt{39} \approx 12{,}49\,\mathrm{km}$.« -/
theorem primer3_korak5 : let C₁ := naKraku (π / 6) (√75 - √39); let C₂ := naKraku (π / 6) (√75 + √39)
    dist 0 C₁ = √75 - √39 ∧ |√75 - √39 - 242 / 100| < 5 / 1000 ∧ dist 0 C₂ = √75 + √39 ∧
      |√75 + √39 - 1491 / 100| < 5 / 1000 ∧ dist C₁ C₂ = 2 * √39 ∧ |2 * √(39 : ℝ) - 1249 / 100| < 5 / 1000 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, h1, h2, -, h3, -⟩ := primer3
  have p := Real.sqrt_nonneg 39
  refine ⟨na_kraku_dist _ ladja.2.2.1.le, h1, na_kraku_dist _ (by positivity), h2, ?_, h3⟩
  rw [kraka_razdalja, abs_sub_comm, abs_of_nonneg (by linarith)]; ring
/-- Primer 3, korak 6: krožnica se kraka le dotakne pri a = |BD| = 5 (skupna točka je nožišče D); med vsemi a < 10 je skupna
točka ena sama natanko pri a = 5.
trditev: MAT-SS-1/nacrtovalne-naloge#primer3-dotik
besedilo: »Dotik: krožnica se kraka le dotakne, ko je $a = d = 5\,\mathrm{km}$.« -/
theorem primer3_dotik {a : ℝ} (ha : 0 < a) (h : a < 10) : dist (naKraku (π / 6) √75) (10 : ℝ) = 5 ∧
    Lege 10 (π / 6) 5 = {naKraku (π / 6) √75} ∧
    ((Lege 10 (π / 6) a).ncard = 1 ↔ a = 5) := by
  have k := lege (c := 10) (a := a) (by norm_num) ostra.1 ostra.2.1 ha
  have k5 := (lege (c := 10) (a := 5) (by norm_num) ostra.1 ostra.2.1 (by norm_num)).2.1
    (by rw [Real.sin_pi_div_six]; norm_num)
  rw [ladja.2.2.2] at k5
  rw [Real.sin_pi_div_six, show (10 : ℝ) * (1 / 2) = 5 by norm_num] at k
  refine ⟨by rw [primer3_diskusija.2.1]; norm_num, k5, fun h1 => ?_, ?_⟩
  · rcases lt_trichotomy a 5 with q | q | q
    · rw [k.1 q, Set.ncard_empty] at h1; norm_num at h1
    · exact q
    · rw [(k.2.2.1 q h).2.2] at h1; norm_num at h1
  · rintro rfl; rw [k5, Set.ncard_singleton]
example := primer3_dotik (a := 5) (by norm_num) (by norm_num)
/-- Primer 4, korak 2: AB = 5; krožnici k(A, 7) in k(B, 3) se sekata v C = 6,5 + (3√3/2)i (in v zrcalni točki pod AB).
trditev: MAT-SS-1/nacrtovalne-naloge#primer4-opis
besedilo: »Opis: $AB = 5\,\mathrm{cm}$; $k(A, 7\,\mathrm{cm})$ in $k(B, 3\,\mathrm{cm})$ se sekata v $C$.« -/
theorem primer4_opis : dist (0 : ℂ) (5 : ℝ) = 5 ∧ Metric.sphere (0 : ℂ) 7 ∩ Metric.sphere ((5 : ℝ) : ℂ) 3 =
    {⟨13 / 2, 3 * √3 / 2⟩, ⟨13 / 2, -(3 * √3 / 2)⟩} := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨dist_c (by norm_num) (by simp), ?_⟩
  ext z
  have k := krozjici 3 7 5 (by norm_num) z
  rw [show ((7 : ℝ) ^ 2 + 5 ^ 2 - 3 ^ 2) / (2 * 5) = 13 / 2 by norm_num,
    show (7 : ℝ) ^ 2 - (13 / 2) ^ 2 = (3 * √3 / 2) ^ 2 by linear_combination (-9 / 4) * h3] at k
  simp only [Set.mem_inter_iff, Metric.mem_sphere, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨e1, e2, -⟩ := k.1 ⟨h1, h2, by norm_num, by norm_num⟩
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 e2 with e | e
    · left; exact Complex.ext e1 e
    · right; exact Complex.ext e1 e
  · intro h
    have := k.2 (by rcases h with rfl | rfl <;> refine ⟨rfl, ?_, by norm_num, by norm_num⟩ <;> simp)
    exact ⟨this.1, this.2.1⟩
/-- Primer 4 (premisli) in `RACUN`: trikotnik ABC s stranicami 5, 3, 7 obstaja (5 − 3 < 7 < 5 + 3);
cos β = (5² + 3² − 7²)/(2·5·3) = −0,5, zato β = 120° (2π/3) in α = 180° − β = 60° (sosednja kota paralelograma).
trditev: MAT-SS-1/nacrtovalne-naloge#primer4
besedilo: »Če izmeriš, dobiš $\alpha = 60^\circ$ in $\beta = 120^\circ$.« -/
theorem primer4 {A B C : P} (h1 : dist A B = 5) (h2 : dist B C = 3) (h3 : dist A C = 7) :
    ((5 : ℝ) - 3 < 7 ∧ (7 : ℝ) < 5 + 3) ∧ ((5 : ℝ) ^ 2 + 3 ^ 2 - 7 ^ 2) / (2 * 5 * 3) = -1 / 2 ∧
      ∠ A B C = 2 * π / 3 ∧ π - ∠ A B C = π / 3 := by
  have l := EuclideanGeometry.law_cos A B C
  rw [dist_comm C B, h1, h2, h3] at l
  have hcos : Real.cos (∠ A B C) = Real.cos (2 * π / 3) := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; linarith
  have hang : ∠ A B C = 2 * π / 3 :=
    Real.injOn_cos ⟨EuclideanGeometry.angle_nonneg _ _ _, EuclideanGeometry.angle_le_pi _ _ _⟩
      ⟨by positivity, by linarith [pi_pos]⟩ hcos
  refine ⟨by norm_num, by norm_num, hang, by rw [hang]; ring⟩
/-- Pomožno: A = 0, B = 5, C = 6,5 + (3√3/2)i.
pomozno – orodje za primer izpolnljivosti -/
theorem primer4_podatki : dist (0 : ℂ) 5 = 5 ∧ dist (5 : ℂ) ⟨13 / 2, 3 * √3 / 2⟩ = 3 ∧ dist (0 : ℂ) ⟨13 / 2, 3 * √3 / 2⟩ = 7 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨dist_c (by norm_num) (by simp), dist_c (by norm_num) (by simp; nlinarith [h3]),
    dist_c (by norm_num) (by simp; nlinarith [h3])⟩
example := primer4 primer4_podatki.1 primer4_podatki.2.1 primer4_podatki.2.2

/-! ## Za maturo -/
/-- Naloga 1, korak 1: 105° = 60° + 45°, pri čemer je 60° tretjina od 180° in 45° polovica od 90°.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga1-razstavitev
besedilo: »$105^\circ = 60^\circ + 45^\circ$.« -/
theorem naloga1_razstavitev : (105 : ℝ) = 60 + 45 ∧ (60 : ℝ) = 180 / 3 ∧ (45 : ℝ) = 90 / 2 := by norm_num
/-- Naloga 1, korak 4: poltraki VP, VQ, VT s smermi 0°, 60°, 60° + 45° ležijo drug ob drugem: ∠PVQ = 60°, ∠QVT = 45°,
∠PVT = 60° + 45° = 105°.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga1-korak4
besedilo: »Kota ležita drug ob drugem, zato $\angle PVT = 60^\circ + 45^\circ = 105^\circ$.« -/
theorem naloga1_korak4 : let Vv : ℂ := 0; let Pp := naKraku 0 1; let Q := naKraku (60 * π / 180) 1
    let T := naKraku (60 * π / 180 + 45 * π / 180) 1
    ∠ Pp Vv Q = 60 * π / 180 ∧ ∠ Q Vv T = 45 * π / 180 ∧ ∠ Pp Vv T = ∠ Pp Vv Q + ∠ Q Vv T ∧
      ∠ Pp Vv T = 105 * π / 180 ∧ (60 : ℝ) + 45 = 105 := by
  intro Vv Pp Q T
  have hp := pi_pos
  have h1 : ∠ Pp Vv Q = 60 * π / 180 := by
    rw [kot_kraka one_pos one_pos (by positivity) (by linarith)]; ring
  have h2 : ∠ Q Vv T = 45 * π / 180 := by
    rw [kot_kraka one_pos one_pos (by linarith) (by linarith)]; ring
  have h3 : ∠ Pp Vv T = 105 * π / 180 := by
    rw [kot_kraka one_pos one_pos (by positivity) (by linarith)]; ring
  exact ⟨h1, h2, by rw [h1, h2, h3]; ring, h3, by norm_num⟩
/-- Naloga 2 a), c) (diskusija v modelu A = −3, B = 3, M = 0): točke z Im z = v (vzporednica) in |z| = t (krožnica
k(M, t)) za t, v > 0: pri t > v sta dve, z = ±√(t² − v²) + vi; pri t = v ena (z = vi, enakokraki); pri t < v nobene. Tu je dokazan ↔; štetje je `naloga2_stevilo`.
pomozno – koordinatna oblika presečišč; štetje (trditev lekcije) navaja naloga2-stevilo -/
theorem naloga2_diskusija (t v : ℝ) (ht : 0 < t) (z : ℂ) :
    (z.im = v ∧ ‖z‖ = t) ↔ (z.im = v ∧ z.re ^ 2 = t ^ 2 - v ^ 2) := by
  have hn : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by rw [Complex.sq_norm, Complex.normSq_apply]; ring
  constructor
  · rintro ⟨h1, h2⟩; refine ⟨h1, ?_⟩; rw [h2, h1] at hn; linarith
  · rintro ⟨h1, h2⟩
    refine ⟨h1, (sq_eq_sq₀ (norm_nonneg _) ht.le).mp ?_⟩
    rw [hn, h2, h1]; ring
/-- Predpostavka trditve `naloga2_diskusija` se da izpolniti (t = 5). -/
example : (0 : ℝ) < 5 := by norm_num
/-- Naloga 2 c) (štetje): pri t > v sta točki dve (±√(t² − v²) + vi, različni), pri t = v je ena (vi, in trikotnik
ABC z A = −3, B = 3, C = vi je enakokrak, |CA| = |CB|), pri t < v ni nobene (v > 0).
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-stevilo
besedilo: »pri $t_c = v_c$ se krožnica premice $p$ dotakne nad točko $M$, trikotnik je enakokrak (ena rešitev); pri $t_c < v_c$ krožnica premice $p$ ne doseže in rešitve ni.« -/
theorem naloga2_stevilo (t v : ℝ) (ht : 0 < t) (hv : 0 < v) :
    (v < t → {z : ℂ | z.im = v ∧ ‖z‖ = t} = {⟨√(t ^ 2 - v ^ 2), v⟩, ⟨-√(t ^ 2 - v ^ 2), v⟩} ∧
      (⟨√(t ^ 2 - v ^ 2), v⟩ : ℂ) ≠ ⟨-√(t ^ 2 - v ^ 2), v⟩) ∧
    (t = v → {z : ℂ | z.im = v ∧ ‖z‖ = t} = {⟨0, v⟩} ∧ dist (⟨0, v⟩ : ℂ) (-3) = dist (⟨0, v⟩ : ℂ) 3) ∧
    (t < v → {z : ℂ | z.im = v ∧ ‖z‖ = t} = ∅) := by
  have key := fun z => naloga2_diskusija t v ht z
  refine ⟨fun hlt => ?_, fun heq => ?_, fun hlt => ?_⟩
  · have hd : 0 < t ^ 2 - v ^ 2 := by nlinarith
    have hs : √(t ^ 2 - v ^ 2) ^ 2 = t ^ 2 - v ^ 2 := Real.sq_sqrt hd.le
    have hp : 0 < √(t ^ 2 - v ^ 2) := Real.sqrt_pos.mpr hd
    refine ⟨?_, ?_⟩
    · ext z
      simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, key]
      constructor
      · rintro ⟨h1, h2⟩
        rw [← hs] at h2
        rcases sq_eq_sq_iff_eq_or_eq_neg.mp h2 with h | h
        · left; exact Complex.ext h h1
        · right; exact Complex.ext h h1
      · rintro (rfl | rfl) <;> exact ⟨rfl, by simp [hs]⟩
    · intro h
      have := congrArg Complex.re h
      simp at this; linarith
  · subst heq
    refine ⟨?_, ?_⟩
    · ext z
      simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, key, sub_self]
      constructor
      · rintro ⟨h1, h2⟩; exact Complex.ext (pow_eq_zero_iff two_ne_zero |>.mp h2) h1
      · rintro rfl; exact ⟨rfl, by simp⟩
    · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
  · ext z
    simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, key, not_and]
    intro _ h2
    nlinarith [sq_nonneg z.re]
example := (naloga2_stevilo 5 3 (by norm_num) (by norm_num)).1 (by norm_num)
/-- Naloga 2 c), d) in `RACUN`: t = 5, v = 3: C₁,₂ = ±4 + 3i (|MN| = √(5² − 3²) = 4); trikotnika ABC₁ in ABC₂ sta
skladna (zrcaljenje čez simetralo AB, SSS); za C = 4 + 3i (bliže B): |BN| = 4 − 3 = 1, |AN| = 3 + 4 = 7,
a = √(1² + 3²) = √10, b = √(7² + 3²) = √58.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2
besedilo: »c) naloga ima eno rešitev (trikotnika $ABC_1$ in $ABC_2$ sta skladna); d) $a = \sqrt{10}\,\mathrm{cm}$, $b = \sqrt{58}\,\mathrm{cm}$.« -/
theorem naloga2 :
    ((⟨4, 3⟩ : ℂ).im = 3 ∧ ‖(⟨4, 3⟩ : ℂ)‖ = 5) ∧ ((⟨-4, 3⟩ : ℂ).im = 3 ∧ ‖(⟨-4, 3⟩ : ℂ)‖ = 5) ∧
    √((5 : ℝ) ^ 2 - 3 ^ 2) = 4 ∧ (![(-3 : ℂ), 3, ⟨4, 3⟩] ≅ ![(3 : ℂ), -3, ⟨-4, 3⟩]) ∧ (4 : ℝ) - 3 = 1 ∧
    (3 : ℝ) + 4 = 7 ∧ dist (3 : ℂ) ⟨4, 3⟩ = √(1 ^ 2 + 3 ^ 2) ∧ √((1 : ℝ) ^ 2 + 3 ^ 2) = √10 ∧
    dist (-3 : ℂ) ⟨4, 3⟩ = √(7 ^ 2 + 3 ^ 2) ∧ √((7 : ℝ) ^ 2 + 3 ^ 2) = √58 ∧ dist (3 : ℂ) ⟨4, 3⟩ < dist (-3 : ℂ) ⟨4, 3⟩ := by
  have n1 : ‖(⟨4, 3⟩ : ℂ)‖ = 5 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; simp
    rw [show (4 : ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  have n2 : ‖(⟨-4, 3⟩ : ℂ)‖ = 5 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]; simp
    rw [show (4 : ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  have d1 : dist (3 : ℂ) ⟨4, 3⟩ = √(1 ^ 2 + 3 ^ 2) := by rw [Complex.dist_eq_re_im]; norm_num
  have d2 : dist (-3 : ℂ) ⟨4, 3⟩ = √(7 ^ 2 + 3 ^ 2) := by rw [Complex.dist_eq_re_im]; norm_num
  refine ⟨⟨rfl, n1⟩, ⟨rfl, n2⟩, ?_, ?_, by norm_num, by norm_num, d1, by norm_num, d2, by norm_num, ?_⟩
  · rw [show (5 : ℝ) ^ 2 - 3 ^ 2 = 4 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  · apply side_side_side
    · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
    · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
    · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
  · rw [d1, d2]; exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
/-- Naloga 2 b): razpolovišče daljice od −3 do 3 je M = 0; krožnica k(M, 5) seka vzporednico Im z = 3 v točkah
C₁ = 4 + 3i in C₂ = −4 + 3i.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-opis
besedilo: »$k(M, 5\,\mathrm{cm})$ seka $p$ v $C_1$ in $C_2$« -/
theorem naloga2_opis : midpoint ℝ (-3 : ℂ) 3 = 0 ∧ {z : ℂ | z.im = 3 ∧ dist z 0 = 5} = {⟨4, 3⟩, ⟨-4, 3⟩} := by
  have k := ((naloga2_stevilo 5 3 (by norm_num) (by norm_num)).1 (by norm_num)).1
  rw [naloga2.2.2.1] at k
  exact ⟨by rw [midpoint_eq_smul_add]; simp, by simpa only [dist_zero_right] using k⟩
/-- Naloga 2 c): 3 < 5, zato sta presečišči z vzporednico dve, simetrični glede na simetralo AB (z ↦ −z̄); vsaka dva
trikotnika ABC s podatki naloge (C na katerikoli od obeh vzporednic Im z = ±3) sta skladna: ena rešitev.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-skladnost
besedilo: »c) Razdalja točke $M$ od premice $p$ je $3\,\mathrm{cm} < 5\,\mathrm{cm}$, zato krožnica seka $p$ v dveh točkah $C_1$ in $C_2$, ki sta simetrični glede na simetralo daljice $AB$. Trikotnika $ABC_1$ in $ABC_2$ sta zrcalni sliki, torej skladna: naloga ima (do skladnosti natančno) eno rešitev. Enako velja za vzporednico na drugi strani $AB$.« -/
theorem naloga2_skladnost : (3 : ℝ) < 5 ∧ {z : ℂ | z.im = 3 ∧ dist z 0 = 5}.ncard = 2 ∧
    (-3 : ℂ) ≠ 3 ∧ (∀ z : ℂ, z.im = 3 ∧ dist z 0 = 5 → (⟨-z.re, z.im⟩ : ℂ).im = 3 ∧ dist (⟨-z.re, z.im⟩ : ℂ) 0 = 5) ∧
    ∀ C C' : ℂ, (|C.im| = 3 ∧ dist C 0 = 5) → (|C'.im| = 3 ∧ dist C' 0 = 5) →
      (![(-3 : ℂ), 3, C] ≅ ![(-3 : ℂ), 3, C']) ∨ (![(-3 : ℂ), 3, C] ≅ ![(3 : ℂ), -3, C']) := by
  have q : ∀ z : ℂ, dist z 0 ^ 2 = z.re ^ 2 + z.im ^ 2 := fun z => by rw [dist_c_sq]; simp
  refine ⟨by norm_num, ?_, by norm_num, fun z ⟨h1, h2⟩ => ⟨h1, ?_⟩, fun C C' ⟨h1, h2⟩ ⟨h3, h4⟩ => ?_⟩
  · rw [naloga2_opis.2, Set.ncard_pair]
    intro h; have := congrArg Complex.re h; norm_num at this
  · rw [← h2]; refine dist_c dist_nonneg ?_
    rw [q]; simp
  · have a1 := q C; have a2 := q C'
    rw [h2, ← sq_abs C.im, h1] at a1; rw [h4, ← sq_abs C'.im, h3] at a2
    have s1 : C.im ^ 2 = 9 := by rw [← sq_abs, h1]; norm_num
    have s2 : C'.im ^ 2 = 9 := by rw [← sq_abs, h3]; norm_num
    have e : C.re ^ 2 = C'.re ^ 2 := by linarith
    have d : ∀ x y z w : ℂ, (x.re - y.re) ^ 2 + (x.im - y.im) ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 →
        dist x y = dist z w := fun x y z w h => by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im, h]
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 e with r | r
    · left; exact side_side_side rfl (d _ _ _ _ (by simp [r]; linarith)) (d _ _ _ _ (by simp [r]; linarith))
    · right
      exact side_side_side (dist_comm _ _) (d _ _ _ _ (by simp [r]; linarith)) (d _ _ _ _ (by simp [r]; linarith))
example := naloga2_skladnost.2.2.2.1 ⟨4, 3⟩ ⟨rfl, dist_c (by norm_num) (by norm_num)⟩
example := naloga2_skladnost.2.2.2.2 ⟨4, 3⟩ ⟨-4, -3⟩ ⟨by norm_num, dist_c (by norm_num) (by norm_num)⟩
  ⟨by norm_num [abs_of_neg], dist_c (by norm_num) (by norm_num)⟩
/-- Pomožno: točka z Im C = 3 in |C| = 5, ki je bliže B = 3 kot A = −3, je C = 4 + 3i.
pomozno – orodje (izbrana lega iz podatkov) -/
theorem blize_b {C : ℂ} (h1 : C.im = 3) (h2 : dist C 0 = 5) (h3 : dist C 3 < dist C (-3)) : C = ⟨4, 3⟩ := by
  have : C ∈ ({⟨4, 3⟩, ⟨-4, 3⟩} : Set ℂ) := naloga2_opis.2 ▸ ⟨h1, h2⟩
  rcases this with h | h
  · exact h
  · exfalso
    rw [Set.mem_singleton_iff.1 h] at h3
    have a : dist (⟨-4, 3⟩ : ℂ) 3 ^ 2 = 58 := by rw [dist_c_sq]; norm_num
    have b : dist (⟨-4, 3⟩ : ℂ) (-3) ^ 2 = 10 := by rw [dist_c_sq]; norm_num
    nlinarith [dist_nonneg (x := (⟨-4, 3⟩ : ℂ)) (y := 3), dist_nonneg (x := (⟨-4, 3⟩ : ℂ)) (y := -3)]
/-- Pomožno: C = 4 + 3i izpolnjuje pogoje trditve `blize_b`.
pomozno – orodje za primere izpolnljivosti -/
theorem blize_b_podatki : dist (⟨4, 3⟩ : ℂ) 0 = 5 ∧ dist (⟨4, 3⟩ : ℂ) 3 < dist (⟨4, 3⟩ : ℂ) (-3) := by
  refine ⟨dist_c (by norm_num) (by norm_num), ?_⟩
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; exact Real.sqrt_lt_sqrt (by positivity) (by norm_num)
/-- Naloga 2 d), korak 6: N je nožišče višine; trikotnik MNC je pravokoten pri N, |MC| = 5, |NC| = 3, |MN| = √(5² − 3²) = 4.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-mn
besedilo: »d) Naj bo $N$ nožišče višine iz $C$. Trikotnik $MNC$ je pravokoten s hipotenuzo $|MC| = 5\,\mathrm{cm}$ in kateto $|NC| = 3\,\mathrm{cm}$, zato $|MN| = \sqrt{5^2 - 3^2}\,\mathrm{cm} = 4\,\mathrm{cm}$.« -/
theorem naloga2_mn {C : ℂ} (h1 : C.im = 3) (h2 : dist C 0 = 5) (h3 : dist C 3 < dist C (-3)) : let N : ℂ := ⟨C.re, 0⟩
    ∠ 0 N C = π / 2 ∧ dist 0 C = 5 ∧ dist N C = 3 ∧ dist 0 N = √(5 ^ 2 - 3 ^ 2) ∧ √((5 : ℝ) ^ 2 - 3 ^ 2) = 4 := by
  rw [blize_b h1 h2 h3, naloga2.2.2.1]
  refine ⟨(InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp (by simp [Complex.inner]),
    dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num), rfl⟩
example := naloga2_mn (C := ⟨4, 3⟩) rfl blize_b_podatki.1 blize_b_podatki.2
/-- Naloga 2 d), korak 7: N leži čez B (B strogo med M in N), |BN| = 4 − 3 = 1, |AN| = 3 + 4 = 7.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-bn
besedilo: »d) Ker je $C$ bliže točki $B$, leži $N$ od $M$ proti $B$ in še čez $B$: $|BN| = 4\,\mathrm{cm} - 3\,\mathrm{cm} = 1\,\mathrm{cm}$ in $|AN| = 3\,\mathrm{cm} + 4\,\mathrm{cm} = 7\,\mathrm{cm}$.« -/
theorem naloga2_bn {C : ℂ} (h1 : C.im = 3) (h2 : dist C 0 = 5) (h3 : dist C 3 < dist C (-3)) : let N : ℂ := ⟨C.re, 0⟩
    Sbtw ℝ 0 3 N ∧ dist 3 N = 4 - 3 ∧ (4 : ℝ) - 3 = 1 ∧ dist (-3) N = 3 + 4 ∧ (3 : ℝ) + 4 = 7 := by
  rw [blize_b h1 h2 h3]
  refine ⟨⟨⟨3 / 4, ⟨by norm_num, by norm_num⟩, ?_⟩, by norm_num, fun h => ?_⟩, dist_c (by norm_num) (by norm_num),
    by norm_num, dist_c (by norm_num) (by norm_num), by norm_num⟩
  · rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num
  · have := congrArg Complex.re h; norm_num at this
example := naloga2_bn (C := ⟨4, 3⟩) rfl blize_b_podatki.1 blize_b_podatki.2
/-- Naloga 2 d), korak 8: a = |BC| = √(1² + 3²) = √10 in b = |AC| = √(7² + 3²) = √58.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga2-ab
besedilo: »d) Po Pitagorovem izreku: $a = \sqrt{1^2 + 3^2}\,\mathrm{cm} = \sqrt{10}\,\mathrm{cm}$ in $b = \sqrt{7^2 + 3^2}\,\mathrm{cm} = \sqrt{58}\,\mathrm{cm}$.« -/
theorem naloga2_ab {C : ℂ} (h1 : C.im = 3) (h2 : dist C 0 = 5) (h3 : dist C 3 < dist C (-3)) :
    dist 3 C = √(1 ^ 2 + 3 ^ 2) ∧ √((1 : ℝ) ^ 2 + 3 ^ 2) = √10 ∧ dist (-3) C = √(7 ^ 2 + 3 ^ 2) ∧
      √((7 : ℝ) ^ 2 + 3 ^ 2) = √58 := by
  rw [blize_b h1 h2 h3]
  obtain ⟨-, -, -, -, -, -, k1, k2, k3, k4, -⟩ := naloga2
  exact ⟨k1, k2, k3, k4⟩
example := naloga2_ab (C := ⟨4, 3⟩) rfl blize_b_podatki.1 blize_b_podatki.2
/-- Naloga 3 b), c), d) in `RACUN`: c = 8, 45°: d = 8·√2/2 = 4√2 = √(8²/2) = √32; 2d² = 64; diskusija: a < 4√2
nič, a = 4√2 ena, 4√2 < a < 8 dve, a ≥ 8 ena (`diskusija`); a = 2√10: √32 < √40 < 8, |DC| = √(40 − 32) = √8 =
2√2, |AC₁| = 4√2 − 2√2 = 2√2, |AC₂| = 4√2 + 2√2 = 6√2; preizkus C₁ = (2, 2): √((8 − 2)² + 2²) = 2√10.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3
besedilo: »Velja $4\sqrt{2} = \sqrt{32} < 2\sqrt{10} = \sqrt{40} < \sqrt{64} = 8$, zato sta legi dve. V pravokotnem trikotniku $BDC$ je $|DC| = \sqrt{a^2 - d^2} = \sqrt{40 - 32}\,\mathrm{cm} = \sqrt{8}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$. 8. d) Točki ležita na kraku na obeh straneh točke $D$, $|AD| = 4\sqrt{2}\,\mathrm{cm}$: $|AC_1| = 4\sqrt{2}\,\mathrm{cm} - 2\sqrt{2}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$ in $|AC_2| = 4\sqrt{2}\,\mathrm{cm} + 2\sqrt{2}\,\mathrm{cm} = 6\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3 : (8 : ℝ) * (√2 / 2) = 4 * √2 ∧ √((8 : ℝ) ^ 2 / 2) = 4 * √2 ∧ 2 * (4 * √2) ^ 2 = (8 : ℝ) ^ 2 ∧
    (4 * √2 : ℝ) = √32 ∧ (2 * √10 : ℝ) = √40 ∧ √(32 : ℝ) < √40 ∧ √(40 : ℝ) < 8 ∧
    √((2 * √10) ^ 2 - 32) = 2 * √2 ∧ 4 * √2 - 2 * √2 = 2 * √2 ∧ 4 * √2 + 2 * √2 = 6 * √2 ∧
    √(((8 : ℝ) - 2) ^ 2 + 2 ^ 2) = 2 * √10 ∧ (2 * √2 : ℝ) * (√2 / 2) = 2 := by
  have h2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h10 : (√10 : ℝ) ^ 2 = 10 := Real.sq_sqrt (by norm_num)
  have s32 : √(32 : ℝ) = 4 * √2 := by
    rw [show (32 : ℝ) = 4 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), sqrt_kv (by norm_num)]
  have s40 : √(40 : ℝ) = 2 * √10 := by
    rw [show (40 : ℝ) = 2 ^ 2 * 10 by norm_num, Real.sqrt_mul (by norm_num), sqrt_kv (by norm_num)]
  refine ⟨by ring, ?_, by nlinarith [h2], s32.symm, s40.symm, Real.sqrt_lt_sqrt (by norm_num) (by norm_num), ?_, ?_,
    by ring, by ring, ?_, by nlinarith [h2]⟩
  · rw [show (8 : ℝ) ^ 2 / 2 = 32 by norm_num, s32]
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · rw [show (2 * √10 : ℝ) ^ 2 - 32 = 2 ^ 2 * 2 by nlinarith [h10], Real.sqrt_mul (by norm_num),
      sqrt_kv (by norm_num)]
  · rw [show ((8 : ℝ) - 2) ^ 2 + 2 ^ 2 = 40 by norm_num, s40]

/-! ## Drugače in Preveri se -/
/-- Naloga 3 b): trikotnik ABD s pravim kotom pri D, kotom 45° pri A in |AB| = 8 je enakokrak, 2d² = 8² = 64, d² = 32,
d = √32 = 4√2.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-d
besedilo: »b) Trikotnik $ABD$ je pravokoten s pravim kotom pri $D$ in kotom $45^\circ$ pri $A$, zato je enakokrak: $|AD| = |BD| = d$. Po Pitagorovem izreku je $2d^2 = 8^2 = 64$, torej $d^2 = 32$ in $d = \sqrt{32}\,\mathrm{cm} = 4\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3_d {A B D : P} (hD : ∠ B D A = 90 * π / 180) (hA : ∠ D A B = 45 * π / 180) (hc : dist B A = 8) :
    dist A D = dist B D ∧ 2 * dist B D ^ 2 = 8 ^ 2 ∧ (8 : ℝ) ^ 2 = 64 ∧ dist B D ^ 2 = 32 ∧ dist B D = √32 ∧
      √(32 : ℝ) = 4 * √2 := by
  have h : ∠ B D A = π / 2 := by rw [hD]; ring
  have k1 := sin_angle_mul_dist_of_angle_eq_pi_div_two h
  have k2 := cos_angle_mul_dist_of_angle_eq_pi_div_two h
  rw [hA, show 45 * π / 180 = π / 4 by ring, hc] at k1 k2
  rw [Real.sin_pi_div_four] at k1; rw [Real.cos_pi_div_four] at k2
  have h2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have e : dist B D ^ 2 = 32 := by rw [← k1]; linear_combination 16 * h2
  exact ⟨by rw [← k1, ← k2], by rw [e]; norm_num, by norm_num, e, by rw [← e, sqrt_kv dist_nonneg], naloga3.2.2.2.1.symm⟩
example := naloga3_d (A := (0 : ℂ)) (B := (8 : ℝ)) (D := naKraku (π / 4) (8 * Real.cos (π / 4)))
  (by rw [(nozisce_krak (by norm_num) (by rw [Real.sin_pi_div_four]; positivity)).1]; ring)
  (by rw [kot_krak (by norm_num) (by rw [Real.cos_pi_div_four]; positivity) (by positivity) (by linarith [pi_pos])]; ring)
  (dist_c (by norm_num) (by simp))
/-- Pomožno: `lege` za c = 8 in 45° (c·sin = c·cos = 4√2).
pomozno – orodje (diskusija za 45°) -/
theorem lege45 {a : ℝ} (ha : 0 < a) : (a < 4 * √2 → Lege 8 (π / 4) a = ∅) ∧
    (a = 4 * √2 → Lege 8 (π / 4) a = {naKraku (π / 4) (4 * √2)}) ∧
    (4 * √2 < a → a < 8 → 0 < 4 * √2 - √(a ^ 2 - (4 * √2) ^ 2) ∧ Lege 8 (π / 4) a =
      {naKraku (π / 4) (4 * √2 - √(a ^ 2 - (4 * √2) ^ 2)), naKraku (π / 4) (4 * √2 + √(a ^ 2 - (4 * √2) ^ 2))} ∧
      (Lege 8 (π / 4) a).ncard = 2) ∧
    (8 ≤ a → Lege 8 (π / 4) a = {naKraku (π / 4) (4 * √2 + √(a ^ 2 - (4 * √2) ^ 2))}) := by
  have k := lege (c := 8) (a := a) (by norm_num) ostra.2.2.1 ostra.2.2.2 ha
  rwa [Real.sin_pi_div_four, Real.cos_pi_div_four, naloga3.1] at k
/-- Naloga 3 c): pri 0 < a < 4√2 rešitve ni; pri a = 4√2 je ena, v nožišču D, s pravim kotom pri C = D.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-dotik
besedilo: »c) Pri $a < 4\sqrt{2}\,\mathrm{cm}$ krožnica $k(B, a)$ kraka ne doseže: rešitve ni. Pri $a = 4\sqrt{2}\,\mathrm{cm}$ se kraka dotakne v $D$: ena rešitev, trikotnik s pravim kotom pri $C$.« -/
theorem naloga3_dotik {a : ℝ} (ha : 0 < a) : (a < 4 * √2 → Lege 8 (π / 4) a = ∅) ∧
    (a = 4 * √2 → Lege 8 (π / 4) a = {naKraku (π / 4) (4 * √2)}) ∧
    ∠ ((8 : ℝ) : ℂ) (naKraku (π / 4) (4 * √2)) 0 = π / 2 := by
  have k := (nozisce_krak (c := 8) (θ := π / 4) (by norm_num) (by rw [Real.sin_pi_div_four]; positivity)).1
  rw [Real.cos_pi_div_four, naloga3.1] at k
  exact ⟨(lege45 ha).1, (lege45 ha).2.1, k⟩
example := (naloga3_dotik (a := 1) one_pos).1 (by
  have : 1 < √(2 : ℝ) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  linarith)
example := (naloga3_dotik (a := 4 * √2) (by positivity)).2.1 rfl
/-- Naloga 3 c): pri 4√2 < a < 8 sta legi dve; trikotnika ABC₁ in ABC₂ imata različni stranici |AC| (različna obsega ob
enakih |AB| = 8 in |BC| = a), zato nista skladna.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-dve
besedilo: »c) Pri $4\sqrt{2}\,\mathrm{cm} < a < 8\,\mathrm{cm}$ krožnica seka krak v dveh točkah: dva neskladna trikotnika.« -/
theorem naloga3_dve {a : ℝ} (h : 4 * √2 < a) (h' : a < 8) : ∃ C₁ C₂ : ℂ, Lege 8 (π / 4) a = {C₁, C₂} ∧
    (Lege 8 (π / 4) a).ncard = 2 ∧ dist 0 C₁ < dist 0 C₂ ∧
      8 + dist C₁ (8 : ℝ) + dist 0 C₁ ≠ 8 + dist C₂ (8 : ℝ) + dist 0 C₂ := by
  have p : 0 ≤ 4 * √(2 : ℝ) := by positivity
  obtain ⟨k1, k2, k3⟩ := (lege45 (p.trans_lt h)).2.2.1 h h'
  have q : 0 < √(a ^ 2 - (4 * √2) ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  have m : ∀ C ∈ Lege 8 (π / 4) a, dist C (8 : ℝ) = a := fun C hC => hC.2
  refine ⟨_, _, k2, k3, ?_, ?_⟩
  · rw [na_kraku_dist _ k1.le, na_kraku_dist _ (by positivity)]; linarith
  · rw [m _ (k2 ▸ Or.inl rfl), m _ (k2 ▸ Or.inr rfl), na_kraku_dist _ k1.le, na_kraku_dist _ (by positivity)]
    intro e; linarith
example := naloga3_dve (a := 7) (by nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num), Real.sqrt_nonneg 2]) (by norm_num)
/-- Naloga 3 c): pri a ≥ 8 je rešitev ena; drugo presečišče premice s krožnico ima t ≤ 0 (ni na kraku), pri a = 8 je to A.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-nad8
besedilo: »c) Pri $a \ge 8\,\mathrm{cm}$ je ena rešitev: drugo presečišče premice s krožnico ni več na kraku (pri $a = 8\,\mathrm{cm}$ je to točka $A$).« -/
theorem naloga3_nad8 {a : ℝ} (h : 8 ≤ a) : (Lege 8 (π / 4) a).ncard = 1 ∧
    ∃ t ≤ 0, dist (naKraku (π / 4) t) (8 : ℝ) = a ∧ (t = 0 ↔ a = 8) := by
  have k := drugo_presecisce (c := 8) (θ := π / 4) (by norm_num) (by rw [Real.cos_pi_div_four]; positivity) h
  exact ⟨by rw [(lege45 (by linarith)).2.2.2 h, Set.ncard_singleton], _, k.2.1, k.1, k.2.2⟩
example := naloga3_nad8 (a := 8) le_rfl
/-- Pomožno: legi pri a = 2√10 sta na razdaljah 4√2 ∓ 2√2 od A.
pomozno – orodje (legi za 2√10) -/
theorem legi_d : Lege 8 (π / 4) (2 * √10) = {naKraku (π / 4) (4 * √2 - 2 * √2), naKraku (π / 4) (4 * √2 + 2 * √2)} ∧
    (Lege 8 (π / 4) (2 * √10)).ncard = 2 := by
  obtain ⟨-, -, -, h1, h2, h3, h4, h5, -⟩ := naloga3
  have k := (lege45 (a := 2 * √10) (by positivity)).2.2.1 (by rw [h1, h2]; exact h3) (by rw [h2]; exact h4)
  have e : (4 * √2 : ℝ) ^ 2 = 32 := by rw [h1, Real.sq_sqrt (by norm_num)]
  rw [e, h5] at k
  exact ⟨k.2.1, k.2.2⟩
/-- Naloga 3 d): 4√2 = √32 < 2√10 = √40 < √64 = 8, zato sta legi dve; |DC| = √(40 − 32) = √8 = 2√2 za obe legi.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-dc
besedilo: »d) Velja $4\sqrt{2} = \sqrt{32} < 2\sqrt{10} = \sqrt{40} < \sqrt{64} = 8$, zato sta legi dve. V pravokotnem trikotniku $BDC$ je $|DC| = \sqrt{a^2 - d^2} = \sqrt{40 - 32}\,\mathrm{cm} = \sqrt{8}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3_dc : 4 * √2 = √(32 : ℝ) ∧ √(32 : ℝ) < 2 * √10 ∧ 2 * √10 = √(40 : ℝ) ∧ √(40 : ℝ) < √64 ∧ √(64 : ℝ) = 8 ∧
    (Lege 8 (π / 4) (2 * √10)).ncard = 2 ∧ (∀ C ∈ Lege 8 (π / 4) (2 * √10), dist (naKraku (π / 4) (4 * √2)) C =
      √((2 * √10) ^ 2 - (4 * √2) ^ 2)) ∧ √((2 * √10) ^ 2 - (4 * √2) ^ 2) = √(40 - 32) ∧ √((40 : ℝ) - 32) = √8 ∧
    √(8 : ℝ) = 2 * √2 := by
  obtain ⟨-, -, -, h1, h2, h3, h4, h5, -⟩ := naloga3
  have e : (4 * √2 : ℝ) ^ 2 = 32 := by rw [h1, Real.sq_sqrt (by norm_num)]
  have e' : (2 * √10 : ℝ) ^ 2 = 40 := by rw [h2, Real.sq_sqrt (by norm_num)]
  have e8 : √(64 : ℝ) = 8 := by rw [show (64 : ℝ) = 8 ^ 2 by norm_num, sqrt_kv (by norm_num)]
  have p : 0 ≤ 2 * √(2 : ℝ) := by positivity
  refine ⟨h1, by rw [h2]; exact h3, h2, by rw [e8]; exact h4, e8, legi_d.2, fun C hC => ?_, by rw [e, e'], by norm_num, ?_⟩
  · rw [e, h5]; rw [legi_d.1] at hC
    rcases hC with h | h
    · rw [h, kraka_razdalja, sub_sub_cancel, abs_of_nonneg p]
    · rw [Set.mem_singleton_iff.1 h, kraka_razdalja, sub_add_cancel_left, abs_neg, abs_of_nonneg p]
  · rw [← h5, e']; norm_num
example := naloga3_dc.2.2.2.2.2.2.1 (naKraku (π / 4) (4 * √2 - 2 * √2)) (by rw [legi_d.1]; exact Or.inl rfl)
/-- Naloga 3 d): |AD| = 4√2, |AC₁| = 4√2 − 2√2 = 2√2, |AC₂| = 4√2 + 2√2 = 6√2; C₁ in C₂ sta na različnih straneh D.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-ac
besedilo: »d) Točki ležita na kraku na obeh straneh točke $D$, $|AD| = 4\sqrt{2}\,\mathrm{cm}$: $|AC_1| = 4\sqrt{2}\,\mathrm{cm} - 2\sqrt{2}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$ in $|AC_2| = 4\sqrt{2}\,\mathrm{cm} + 2\sqrt{2}\,\mathrm{cm} = 6\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3_ac : let D := naKraku (π / 4) (4 * √2); let C₁ := naKraku (π / 4) (4 * √2 - 2 * √2)
    let C₂ := naKraku (π / 4) (4 * √2 + 2 * √2)
    Lege 8 (π / 4) (2 * √10) = {C₁, C₂} ∧ dist 0 C₁ < dist 0 D ∧ dist 0 D < dist 0 C₂ ∧ dist 0 D = 4 * √2 ∧
      dist 0 C₁ = 4 * √2 - 2 * √2 ∧ 4 * √2 - 2 * √2 = 2 * √2 ∧ dist 0 C₂ = 4 * √2 + 2 * √2 ∧
      4 * √2 + 2 * √2 = 6 * √2 := by
  intro D C₁ C₂
  have p : 0 < √(2 : ℝ) := by positivity
  have d0 : dist 0 D = 4 * √2 := na_kraku_dist _ (by positivity)
  have d1 : dist 0 C₁ = 4 * √2 - 2 * √2 := na_kraku_dist _ (by linarith)
  have d2 : dist 0 C₂ = 4 * √2 + 2 * √2 := na_kraku_dist _ (by positivity)
  exact ⟨legi_d.1, by rw [d0, d1]; linarith, by rw [d0, d2]; linarith, d0, d1, by ring, d2, by ring⟩
/-- Naloga 3 (odgovor): b) |BD| = 4√2; c) rešitev je končno mnogo, njihovo število je 0 pri a < 4√2, 1 pri a = 4√2, 2 pri 4√2 < a < 8, 1 pri a ≥ 8;
d) razdalji leg od A pri a = 2√10 sta 2√2 in 6√2.
trditev: MAT-SS-1/nacrtovalne-naloge#naloga3-odgovor
besedilo: »b) $d = 4\sqrt{2}\,\mathrm{cm}$; c) brez rešitve pri $a < 4\sqrt{2}\,\mathrm{cm}$, ena pri $a = 4\sqrt{2}\,\mathrm{cm}$, dve pri $4\sqrt{2}\,\mathrm{cm} < a < 8\,\mathrm{cm}$ in ena pri $a \ge 8\,\mathrm{cm}$; d) $|AC_1| = 2\sqrt{2}\,\mathrm{cm}$ in $|AC_2| = 6\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3_odgovor {a : ℝ} (ha : 0 < a) : dist (naKraku (π / 4) (4 * √2)) (8 : ℝ) = 4 * √2 ∧
    (Lege 8 (π / 4) a).Finite ∧ (Lege 8 (π / 4) a).ncard = (if a < 4 * √2 then 0 else if a = 4 * √2 then 1 else if a < 8 then 2 else 1) ∧
    dist 0 '' Lege 8 (π / 4) (2 * √10) = {2 * √2, 6 * √2} := by
  obtain ⟨k1, k2, k3, k4⟩ := lege45 ha
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := (nozisce_krak (c := 8) (θ := π / 4) (by norm_num) (by rw [Real.sin_pi_div_four]; positivity)).2
    rwa [Real.cos_pi_div_four, Real.sin_pi_div_four, naloga3.1] at this
  · rcases lt_trichotomy a (4 * √2) with h | h | h
    · rw [k1 h]; exact Set.finite_empty
    · rw [k2 h]; exact Set.finite_singleton _
    · rcases lt_or_ge a 8 with h' | h'
      · exact Set.finite_of_ncard_ne_zero (by rw [(k3 h h').2.2]; norm_num)
      · rw [k4 h']; exact Set.finite_singleton _
  · split_ifs with h1 h2 h3
    · rw [k1 h1, Set.ncard_empty]
    · rw [k2 h2, Set.ncard_singleton]
    · exact (k3 (lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)) h3).2.2
    · rw [k4 (not_lt.1 h3), Set.ncard_singleton]
  · obtain ⟨e, -, -, -, d1, r1, d2, r2⟩ := naloga3_ac
    rw [e, Set.image_pair, d1, d2, r1, r2]
example := naloga3_odgovor (a := 7) (by norm_num)
/-- Kot zgodba (Tine): hrast in skala 70 korakov narazen, polmera 50 in 40: 50 − 40 < 70 < 50 + 40, faktorja
(a² − (b − c)²)((b + c)² − a²) > 0 (dve presečišči); pri 90 = 50 + 40 je faktor 0 (dotik), pri 100 negativen.
trditev: MAT-SS-1/nacrtovalne-naloge#zgodba
besedilo: »Ker je $50 - 40 < 70 < 50 + 40$« -/
theorem zgodba : ((50 : ℝ) - 40 < 70 ∧ (70 : ℝ) < 50 + 40) ∧
    0 < ((40 : ℝ) ^ 2 - (50 - 70) ^ 2) * ((50 + 70) ^ 2 - 40 ^ 2) ∧
    ((40 : ℝ) ^ 2 - (50 - 90) ^ 2) * ((50 + 90) ^ 2 - 40 ^ 2) = 0 ∧
    ((40 : ℝ) ^ 2 - (50 - 100) ^ 2) * ((50 + 100) ^ 2 - 40 ^ 2) < 0 := by norm_num
/-- Korak za korakom (trapez a = 9, c = 4, b = 4, d = 3): |AE| = 9 − 4 = 5; 4 − 3 < 5 < 4 + 3; 3² + 4² = 25 = 5²
(pravi kot pri D); ploščina 3·4/2 = 6, v = 2·6/5 = 2,4.
trditev: MAT-SS-1/nacrtovalne-naloge#korak-za-korakom
besedilo: »Iz ploščine: $\frac{3 \cdot 4}{2} = 6$ in $v = \frac{2 \cdot 6}{5} = 2{,}4\,\mathrm{cm}$.« -/
theorem korak_za_korakom : (9 : ℝ) - 4 = 5 ∧ ((4 : ℝ) - 3 < 5 ∧ (5 : ℝ) < 4 + 3) ∧ (3 : ℝ) ^ 2 + 4 ^ 2 = 25 ∧
    (25 : ℝ) = 5 ^ 2 ∧ (3 : ℝ) * 4 / 2 = 6 ∧ (2 : ℝ) * 6 / 5 = 24 / 10 := by norm_num
/-- Trapez ABCD z osnovnicama |AB| = 9, |CD| = 4 (C − D = (4/9)(B − A)) in krakoma |BC| = 4, |AD| = 3. -/
def TrapezK (A B C D : V) : Prop := C - D = (4 / 9 : ℝ) • (B - A) ∧ dist A B = 9 ∧ dist B C = 4 ∧ dist A D = 3
/-- Korak za korakom 1: premik kraka BC za CD (E = B + (D − C)) da ED ∥ BC in enako dolg; E je na AB, |EB| = 4 = |CD|.
trditev: MAT-SS-1/nacrtovalne-naloge#korak1-premik
besedilo: »Krak $BC$ vzporedno premakni za usmerjeno daljico $\overrightarrow{CD}$. Točka $B$ pride v $E$ na $AB$, kjer je $|EB| = c = 4\,\mathrm{cm}$.« -/
theorem korak1_premik {A B C D : V} (h : TrapezK A B C D) : let E := B + (D - C)
    D - E = C - B ∧ Wbtw ℝ A E B ∧ dist E B = dist C D ∧ dist E B = 4 := by
  obtain ⟨h1, h2, -, -⟩ := h
  have e : D - C = -((4 / 9 : ℝ) • (B - A)) := by rw [← h1]; abel
  have d : dist C D = 4 := by
    rw [dist_eq_norm, h1, norm_smul, ← dist_eq_norm, dist_comm, h2]; norm_num
  have d' : dist (B + (D - C)) B = dist C D := by rw [dist_eq_norm, add_sub_cancel_left, dist_comm, dist_eq_norm]
  refine ⟨by abel, ⟨5 / 9, ⟨by norm_num, by norm_num⟩, ?_⟩, d', by rw [d', d]⟩
  rw [e, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]; module
/-- Korak za korakom 2: trikotnik AED ima stranice |AE| = 9 − 4 = 5, |ED| = b = 4 in |AD| = 3.
trditev: MAT-SS-1/nacrtovalne-naloge#korak2-stranice
besedilo: »Nastane trikotnik $AED$ s stranicami $|AE| = 9 - 4 = 5\,\mathrm{cm}$, $|ED| = b = 4\,\mathrm{cm}$ in $|AD| = d = 3\,\mathrm{cm}$.« -/
theorem korak2_stranice {A B C D : V} (h : TrapezK A B C D) : let E := B + (D - C)
    dist A E = 9 - 4 ∧ (9 : ℝ) - 4 = 5 ∧ dist E D = dist B C ∧ dist E D = 4 ∧ dist A D = 3 := by
  obtain ⟨k1, k2, -, k3⟩ := korak1_premik h
  obtain ⟨-, h2, h3, h4⟩ := h
  have e : dist (B + (D - C)) D = dist B C := by rw [dist_comm, dist_eq_norm, k1, ← dist_eq_norm, dist_comm]
  exact ⟨by linarith [k2.dist_add_dist], by norm_num, e, by rw [e, h3], h4⟩
/-- Korak za korakom 3: 4 − 3 < 5 < 4 + 3 in 3² + 4² = 25 = 5², zato je v trikotniku AED pri D pravi kot.
trditev: MAT-SS-1/nacrtovalne-naloge#korak3-pravi-kot
besedilo: »Diskusija: trikotnik obstaja, ker je $4 - 3 < 5 < 4 + 3$. Ker je $3^2 + 4^2 = 25 = 5^2$, je pri $D$ celo pravi kot.« -/
theorem korak3_pravi_kot {A B C D : V} (h : TrapezK A B C D) : ((4 : ℝ) - 3 < 5 ∧ (5 : ℝ) < 4 + 3) ∧
    (3 : ℝ) ^ 2 + 4 ^ 2 = 25 ∧ (25 : ℝ) = 5 ^ 2 ∧ ∠ A D (B + (D - C)) = π / 2 := by
  obtain ⟨k1, -, -, k2, k3⟩ := korak2_stranice h
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  refine (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A D _).mp ?_
  rw [k1, k2, k3]; norm_num
/-- Korak za korakom 4: z A = 0, E = 5 je D = 1,8 + 2,4i edina točka nad AB na k(A, 3) in k(E, 4); z B = 9 in C = D + 4 je
ABCD zahtevani trapez.
trditev: MAT-SS-1/nacrtovalne-naloge#korak4-nacrt
besedilo: »Načrt: $AE = 5\,\mathrm{cm}$, $D$ iz $k(A, 3\,\mathrm{cm})$ in $k(E, 4\,\mathrm{cm})$; podaljšaj $AE$ do $B$ ($|AB| = 9\,\mathrm{cm}$); skozi $D$ vzporednica z $AB$ in na njej $|DC| = 4\,\mathrm{cm}$.« -/
theorem korak4_nacrt : {D : ℂ | 0 < D.im ∧ dist D 0 = 3 ∧ dist D (5 : ℝ) = 4} = {⟨18 / 10, 24 / 10⟩} ∧
    TrapezK (0 : ℂ) 9 (⟨18 / 10, 24 / 10⟩ + 4) ⟨18 / 10, 24 / 10⟩ := by
  refine ⟨?_, ?_, dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num)⟩
  · ext z
    have k := krozjici 4 3 5 (by norm_num) z
    norm_num at k
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h0, h1, h2⟩
      have := k.1 ⟨by simpa using h1, by simpa using h2⟩
      refine Complex.ext (by rw [this.1]; norm_num) ?_
      simp only; nlinarith [this.2]
    · rintro rfl
      exact ⟨by norm_num, dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num)⟩
  · apply Complex.ext <;> norm_num
example := korak1_premik korak4_nacrt.2
example := korak2_stranice korak4_nacrt.2
example := korak3_pravi_kot korak4_nacrt.2
/-- Preveri se 1 (3, 4, 5): 4 − 3 < 5 < 4 + 3, zato je nad AB natanko ena točka C z |BC| = 3, |AC| = 4.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz1-sss
besedilo: »To je SSS in velja $4 - 3 < 5 < 4 + 3$: krožnici se sekata, trikotnik je en sam.« -/
theorem kviz1_sss : ((4 : ℝ) - 3 < 5 ∧ (5 : ℝ) < 4 + 3) ∧
    ∃! C : ℂ, 0 < C.im ∧ dist C (5 : ℝ) = 3 ∧ dist C 0 = 4 :=
  ⟨by norm_num, (sss (by norm_num) (by norm_num) (by norm_num)).1.2 ⟨by norm_num [abs_lt], by norm_num⟩⟩
/-- Preveri se 1 (c = 5, 40°, 70°): 40 + 70 < 180, zato se kraka nad AB sekata v natanko eni točki.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz1-ksk
besedilo: »To je KSK in $40^\circ + 70^\circ < 180^\circ$: kraka se sekata v eni točki.« -/
theorem kviz1_ksk : (40 : ℝ) + 70 < 180 ∧ ∃! C : ℂ, ∃ t u : ℝ, 0 < t ∧ 0 < u ∧ C = naKraku (40 * π / 180) t ∧
    C = (5 : ℝ) + u * ⟨-Real.cos (70 * π / 180), Real.sin (70 * π / 180)⟩ := by
  have hp := pi_pos
  exact ⟨by norm_num, (ksk (by norm_num) (by positivity) (by linarith) (by positivity) (by linarith)).2 (by linarith)⟩
/-- Preveri se 1: c = 8, a = 6, 30°: d = 8/2 = 4 < 6 < 8, dve rešitvi; drugi nabori: 4 − 3 < 5 < 4 + 3,
40 + 70 < 180; nabor c = 6, v_c = 2, α = 60° je `kviz1_visina`.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz1
besedilo: »Razdalja $B$ od kraka je $4\,\mathrm{cm}$; ker je $4 < 6 < 8$, sta rešitvi dve.« -/
theorem kviz1 : (8 : ℝ) * (1 / 2) = 4 ∧ (4 : ℝ) < 6 ∧ (6 : ℝ) < 8 ∧ ((4 : ℝ) - 3 < 5 ∧ (5 : ℝ) < 4 + 3) ∧
    (40 : ℝ) + 70 < 180 := by norm_num
/-- Preveri se 1 (nabor c = 6, v_c = 2, α = 60°): krak {t(½ + (√3/2)i), t > 0} seka vzporednico Im z = 2 v eni sami
točki C = 2/√3 + 2i, zato je trikotnik en sam (na eni strani AB; zrcalni je skladen).
trditev: MAT-SS-1/nacrtovalne-naloge#kviz1-visina
besedilo: »Višina ni stranica, a vseeno zadošča: $C$ je presečišče kraka in vzporednice na razdalji $v_c$, torej ena točka.« -/
theorem kviz1_visina (z : ℂ) :
    (z.im = 2 ∧ ∃ t : ℝ, 0 < t ∧ z = t * ⟨1 / 2, √3 / 2⟩) ↔ z = ⟨2 / √3, 2⟩ := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hp : 0 < √(3 : ℝ) := by positivity
  constructor
  · rintro ⟨h1, t, ht, rfl⟩
    simp at h1
    apply Complex.ext <;> simp
    · field_simp; nlinarith [h1, h3]
    · linarith
  · rintro rfl
    refine ⟨rfl, 4 / √3, by positivity, ?_⟩
    apply Complex.ext <;> simp <;> field_simp <;> nlinarith [h3]
/-- Preveri se 2 in `RACUN`: 9 − 4 < c < 9 + 4, največje celo število je 12 = 9 + 4 − 1 (13 ne, enakost).
trditev: MAT-SS-1/nacrtovalne-naloge#kviz2
besedilo: »Veljati mora $9 - 4 < c < 9 + 4$, torej $5 < c < 13$. Največje celo število je $12$.« -/
theorem kviz2 : (9 - 4 < 12 ∧ 12 < 9 + 4) ∧ (∀ n : ℕ, 9 - 4 < n → n < 9 + 4 → n ≤ 12) ∧ 9 + 4 - 1 = 12 ∧
    ¬ (13 < 9 + 4) := by
  refine ⟨by norm_num, fun n _ h => by omega, by norm_num, by norm_num⟩
example := kviz2.2.1 12 (by norm_num) (by norm_num)
/-- Preveri se 2 (napačno 13): pri c = 4 + 9 = 13 se krožnici dotakneta v eni točki na daljici AB; trikotnika ni.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz2-13
besedilo: »Pri $c = 4 + 9 = 13$ se loka dotakneta na daljici: to ni trikotnik. Neenakost je stroga.« -/
theorem kviz2_13 : (4 : ℝ) + 9 = 13 ∧ Metric.sphere ((13 : ℝ) : ℂ) 4 ∩ Metric.sphere (0 : ℂ) 9 = {((9 : ℝ) : ℂ)} ∧
    Wbtw ℝ (0 : ℂ) (9 : ℝ) (13 : ℝ) ∧ ¬ ∃ C : ℂ, C.im ≠ 0 ∧ dist C (13 : ℝ) = 4 ∧ dist C 0 = 9 := by
  have k := napaka_enacaj (a := 4) (b := 9) (c := 13) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by norm_num, k.1, k.2.1, k.2.2.2⟩
/-- Preveri se 2 (napačno 6): med celimi c, za katere trikotnik s stranicama 4 in 9 obstaja (c > 9 − 4 = 5), je 6 najmanjši,
največji pa 12.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz2-6
besedilo: »To je najmanjša možna celoštevilska dolžina ($c > 9 - 4 = 5$), vprašanje pa sprašuje po največji.« -/
theorem kviz2_6 : let M := {n : ℕ | 0 < n ∧ ∃ C : ℂ, C.im ≠ 0 ∧ dist C (n : ℝ) = 4 ∧ dist C 0 = 9}
    (∀ n ∈ M, 9 - 4 < n) ∧ 9 - 4 = 5 ∧ IsLeast M 6 ∧ IsGreatest M 12 := by
  have m : ∀ n : ℕ, (0 < n ∧ ∃ C : ℂ, C.im ≠ 0 ∧ dist C (n : ℝ) = 4 ∧ dist C 0 = 9) ↔ 5 < n ∧ n < 13 := fun n => by
    constructor
    · rintro ⟨h0, h⟩
      have := (sss (by norm_num) (by norm_num) (by exact_mod_cast h0)).2 h
      rw [abs_lt] at this
      exact ⟨by exact_mod_cast (by linarith [this.1.1] : (5 : ℝ) < n), by exact_mod_cast (by linarith : (n : ℝ) < 13)⟩
    · rintro ⟨h1, h2⟩
      have h1' : (5 : ℝ) < n := by exact_mod_cast h1
      have h2' : (n : ℝ) < 13 := by exact_mod_cast h2
      refine ⟨by omega, (sss_ponovitev (by norm_num) (by norm_num) (by linarith)).2 ⟨?_, by linarith⟩⟩
      rw [abs_lt]; constructor <;> linarith
  refine ⟨fun n h => ((m n).1 h).1, by norm_num, ⟨(m 6).2 (by norm_num), fun n h => ((m n).1 h).1⟩,
    ⟨(m 12).2 (by norm_num), fun n h => Nat.lt_succ_iff.1 ((m n).1 h).2⟩⟩
example := kviz2_6.1 6 kviz2_6.2.2.1.1
/-- Pomožno: `lege` za c = 8 in 30° (c·sin = 4).
pomozno – orodje (diskusija za c = 8, 30°) -/
theorem lege8 {a : ℝ} (ha : 0 < a) : (Lege 8 (π / 6) a).ncard = (if a < 4 then 0 else if a = 4 then 1 else
    if a < 8 then 2 else 1) := by
  obtain ⟨k1, k2, k3, k4⟩ := lege (c := 8) (a := a) (by norm_num) ostra.1 ostra.2.1 ha
  rw [Real.sin_pi_div_six, show (8 : ℝ) * (1 / 2) = 4 by norm_num] at k1 k2 k3
  split_ifs with h1 h2 h3
  · rw [k1 h1, Set.ncard_empty]
  · rw [k2 h2, Set.ncard_singleton]
  · exact (k3 (lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)) h3).2.2
  · rw [k4 (not_lt.1 h3), Set.ncard_singleton]
/-- Preveri se 4 (napačno 2): 3 < 8, a rešitve ni (množica leg je prazna); pri a > 0 rešitev obstaja natanko pri a ≥ d = 4.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz4-pogoj
besedilo: »Pogoj $a < c$ ni dovolj: krožnica mora kraka sploh doseči, $a \ge d$.« -/
theorem kviz4_pogoj : ((3 : ℝ) < 8 ∧ Lege 8 (π / 6) 3 = ∅) ∧
    ∀ a : ℝ, 0 < a → ((Lege 8 (π / 6) a).Nonempty ↔ 4 ≤ a) := by
  have prazna : ∀ a : ℝ, 0 < a → a < 4 → Lege 8 (π / 6) a = ∅ := fun a ha h =>
    (lege (c := 8) (a := a) (by norm_num) ostra.1 ostra.2.1 ha).1 (by rw [Real.sin_pi_div_six]; linarith)
  refine ⟨⟨by norm_num, prazna 3 (by norm_num) (by norm_num)⟩, fun a ha => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra h1; rw [prazna a ha (not_le.1 h1)] at h; exact Set.not_nonempty_empty h
  · refine Set.nonempty_of_ncard_ne_zero ?_
    rw [lege8 ha, ite_eq_right (not_lt.2 h)]; split_ifs <;> norm_num
example := kviz4_pogoj.2 3 (by norm_num)
/-- Preveri se 4 (napačno 1): natanko ena rešitev je pri a = 4 ali a ≥ 8; tu je 3 < 4.
trditev: MAT-SS-1/nacrtovalne-naloge#kviz4-ena
besedilo: »Ena rešitev bi bila pri $a = d = 4\,\mathrm{cm}$ (dotik) ali pri $a \ge c$. Tu je $a = 3\,\mathrm{cm} < 4\,\mathrm{cm}$.« -/
theorem kviz4_ena : (∀ a : ℝ, 0 < a → ((Lege 8 (π / 6) a).ncard = 1 ↔ a = 4 ∨ 8 ≤ a)) ∧ (3 : ℝ) < 4 := by
  refine ⟨fun a ha => ?_, by norm_num⟩
  rw [lege8 ha]; split_ifs with h1 h2 h3
  · simp; exact ⟨h1.ne, by linarith⟩
  · simp [h2]
  · simp; exact ⟨h2, h3⟩
  · simp; right; exact not_lt.1 h3
example := kviz4_ena.1 4 (by norm_num)
/-- Preveri se 4: c = 8, 30°, a = 3: d = 4 > 3, krožnica kraka ne doseže, rešitev ni (`diskusija`, prvi primer).
trditev: MAT-SS-1/nacrtovalne-naloge#kviz4
besedilo: »Ker je $3 < 4$, krožnica kraka ne doseže, kot kaže risba. Rešitve ni.« -/
theorem kviz4 : {t : ℝ | 0 < t ∧ dist ((t : ℂ) * ⟨√3 / 2, 1 / 2⟩) (8 : ℝ) = 3} = ∅ :=
  ((diskusija 8 (√3 / 2) (1 / 2) 3 (by norm_num) (by positivity) (by norm_num) kot30_45.1 (by norm_num)).1
    (by norm_num))

end Evklid.Lekcije.MAT_SS_1.NacrtovalneNaloge
