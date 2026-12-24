/-
vir: content/lessons/MAT-OS-7/vrste-trikotnikov-in-notranji-koti.md
sha256: 00c274e2de1ff06de26eb6ed0b4caa5cf29b4414a8ca2f1d1288ca90f8f32d1c
Model: geometrijske trditve so v poljubnem evklidskem prostoru (točke A, B, C : P, kot ∠ A B C iz Mathliba v
radianih, pretvorjen v stopinje z `deg x = x·180/π`); notranji koti so α = ∠BAC, β = ∠ABC, γ = ∠ACB, zunanji
kot pri C je ∠ACD, kjer D leži na podaljšku BC čez C (∠BCD = π, tj. C leži med B in D). Mathlib za vsoto kotov
potrebuje le B ≠ A, za obrat izreka o enakokrakem trikotniku pa kot pri vrhu ≠ 180° (velja v vsakem pravem
trikotniku). Računske trditve so za kote v stopinjah kot realna števila: `Trikotnik α β γ` pomeni α, β, γ > 0 in
α + β + γ = 180 (vsota je dokazana zgoraj; pozitivnost je dogovor, da trikotnik ni izrojen); ostri kot < 90°,
pravi = 90°, topi > 90°. Primer 3 računa s stopinjami in minutami kot st s m = s + m/60; podatki
so v ℚ, koti pa pravi koti trikotnika (`primer3_beta`, `primer3_gama`). Primeri točk za
`example` so v ℂ kot evklidski ravnini.
Neizrojen trikotnik iz točk (nekolinearne A, B, C) zadošča `Trikotnik` (`koti_trikotnika`). Zgled s kotoma α° pri 0 in
β° pri 1 v ℂ ima tretje oglišče `vrhC α β`. V sliki z vzporednico je L = C + (A − B), R = C + (B − A).
Ni v Leanu: poskus s papirjem in škarjami ter tesarji in mizarji (opis); poimenovanje delov trikotnika (oglišča,
stranice, »stranica a leži nasproti oglišča A«, kraka, osnovnica, vrh) in razvrstitev po stranicah in kotih kot
definicije; »obhod okoli trikotnika je poln obrat« (opis; dokazana je vsota zunanjih kotov 360°); simulacija »Vrste
trikotnikov in vsota kotov« (opis); besedilo naloge v kvizu 4; »trikotnik je zelo ozek« (kviz 2, opis);
besedilo napačnih odgovorov kvizov (dokazano je, da napačne vrednosti niso pravilne).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.VrsteTrikotnikovInNotranjiKoti

open EuclideanGeometry Real

/-- Kot v radianih, pretvorjen v stopinje. -/
noncomputable def deg (x : ℝ) : ℝ := x * 180 / π

/-! ## Geometrija (Mathlib): vsota kotov, zunanji kot, enakokraki trikotnik -/

section Geometrija

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
  [NormedAddTorsor V P]

/-- Razlaga 4, Povzetek, Zakaj se tega učimo in Bolj natančno: vsota notranjih kotov trikotnika je
α + β + γ = 180° (B ≠ A).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#vsota-notranjih
besedilo: »Vsota notranjih kotov: $\alpha + \beta + \gamma = 180^\circ$.« -/
theorem vsota_notranjih (A B C : P) (h : B ≠ A) : deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = 180 := by
  have e := angle_add_angle_add_angle_eq_pi C h
  rw [angle_comm B C A, angle_comm C A B] at e
  have e' : ∠ B A C + ∠ A B C + ∠ A C B = π := by linarith
  calc deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = (∠ B A C + ∠ A B C + ∠ A C B) * 180 / π := by
        unfold deg; ring
    _ = 180 := by rw [e']; field_simp

/-- Razlaga 6, 7 in Povzetek: zunanji kot γ' = ∠ACD (D na podaljšku BC čez C) in notranji kot γ sta sokota
(γ + γ' = 180°), zunanji kot pa je vsota nesosednjih notranjih kotov: γ' = α + β (B ≠ A).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-kot
besedilo: »Zunanji kot je vsota nesosednjih notranjih kotov: $\gamma' = \alpha + \beta$.« -/
theorem zunanji_kot (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) :
    deg (∠ A C B) + deg (∠ A C D) = 180 ∧ deg (∠ A C D) = deg (∠ B A C) + deg (∠ A B C) := by
  have s := angle_add_angle_eq_pi_of_angle_eq_pi A hD
  have v := vsota_notranjih A B C h
  have s' : deg (∠ A C B) + deg (∠ A C D) = 180 := by
    calc deg (∠ A C B) + deg (∠ A C D) = (∠ A C B + ∠ A C D) * 180 / π := by unfold deg; ring
      _ = 180 := by rw [s]; field_simp
  exact ⟨s', by linarith⟩

/-- Razlaga 8, Povzetek in Bolj natančno: pri vsakem oglišču vzamemo en zunanji kot (E na podaljšku CA čez A,
F na podaljšku AB čez B, D na podaljšku BC čez C); vsota α' + β' + γ' = 3·180° − 180° = 360° (B ≠ A).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#vsota-zunanjih
besedilo: »Vsota zunanjih kotov (po eden pri vsakem oglišču) je $360^\circ$.« -/
theorem vsota_zunanjih (A B C D E F : P) (h : B ≠ A) (hE : ∠ C A E = π) (hF : ∠ A B F = π)
    (hD : ∠ B C D = π) : deg (∠ B A E) + deg (∠ C B F) + deg (∠ A C D) = 360 := by
  have sA := angle_add_angle_eq_pi_of_angle_eq_pi B hE
  have sB := angle_add_angle_eq_pi_of_angle_eq_pi C hF
  have sC := angle_add_angle_eq_pi_of_angle_eq_pi A hD
  have e := angle_add_angle_add_angle_eq_pi C h
  rw [angle_comm B C A, angle_comm C A B] at e
  rw [angle_comm C B A] at sB
  have t : ∠ B A E + ∠ C B F + ∠ A C D = 2 * π := by linarith
  calc deg (∠ B A E) + deg (∠ C B F) + deg (∠ A C D) = (∠ B A E + ∠ C B F + ∠ A C D) * 180 / π := by
        unfold deg; ring
    _ = 360 := by rw [t]; field_simp; ring

/-- Razlaga 2 in Povzetek: v enakokrakem trikotniku (kraka CA = CB) sta kota ob osnovnici enaka.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#enakokraki-koti
besedilo: »Kota ob osnovnici sta enaka.« -/
theorem enakokraki_koti (A B C : P) (h : dist C A = dist C B) : ∠ C A B = ∠ C B A :=
  angle_eq_angle_of_dist_eq h

/-- Razlaga 2 (obrat): če sta kota ob AB enaka in kot pri C ni 180°, je trikotnik enakokrak (CA = CB).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#enaka-kota-enaka-kraka
besedilo: »Velja tudi obratno: če sta v trikotniku dva kota enaka, je trikotnik enakokrak.« -/
theorem enaka_kota_enaka_kraka (A B C : P) (h : ∠ C A B = ∠ C B A) (hpi : ∠ A C B ≠ π) : dist C A = dist C B :=
  dist_eq_of_angle_eq_angle_of_angle_ne_pi h hpi

/-- Razlaga 2 (tabela): v raznostraničnem trikotniku (vse stranice različno dolge, noben kot 180°) so vsi koti
različni.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#raznostranicni-koti
besedilo: »| raznostranični | vse različno dolge | vsi različni |« -/
theorem raznostranicni_koti (A B C : P) (hab : dist A B ≠ dist A C) (hbc : dist B A ≠ dist B C)
    (hca : dist C A ≠ dist C B) (hA : ∠ B A C ≠ π) (hB : ∠ A B C ≠ π) (hC : ∠ A C B ≠ π) :
    ∠ B A C ≠ ∠ A B C ∧ ∠ A B C ≠ ∠ A C B ∧ ∠ A C B ≠ ∠ B A C := by
  refine ⟨fun e => hca ?_, fun e => hab ?_, fun e => hbc ?_⟩
  · apply enaka_kota_enaka_kraka A B C _ hC
    rw [angle_comm C A B, angle_comm C B A]; exact e
  · exact dist_eq_of_angle_eq_angle_of_angle_ne_pi e hA
  · apply dist_eq_of_angle_eq_angle_of_angle_ne_pi _ hB
    rw [angle_comm B C A]; exact e.symm

/-- Razlaga 5 in Povzetek: enakostranični trikotnik (AB = BC = CA, A ≠ B) ima vse kote po 60°; je tudi
enakokrak (CA = CB).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#enakostranicni
besedilo: »Enakostranični trikotnik ima vse kote po $60^\circ$.« -/
theorem enakostranicni (A B C : P) (h1 : dist A B = dist B C) (h2 : dist B C = dist C A) (h : B ≠ A) :
    deg (∠ B A C) = 60 ∧ deg (∠ A B C) = 60 ∧ deg (∠ A C B) = 60 ∧ dist C A = dist C B := by
  have hCAB : dist C A = dist C B := by rw [dist_comm C B]; exact h2.symm
  have hABC : dist A B = dist A C := by rw [dist_comm A C, ← h2, h1]
  have e1 := angle_eq_angle_of_dist_eq hCAB
  have e2 := angle_eq_angle_of_dist_eq hABC
  rw [angle_comm C A B, angle_comm C B A] at e1
  have v := vsota_notranjih A B C h
  have d1 : deg (∠ B A C) = deg (∠ A B C) := by rw [e1]
  have d2 : deg (∠ A B C) = deg (∠ A C B) := by rw [e2]
  refine ⟨by linarith, by linarith, by linarith, hCAB⟩

end Geometrija

/-- Pomožno (ℂ kot ravnina): če je r − q = −(p − q) in p ≠ q, je ∠ p q r = 180° (q leži med p in r).
pomozno -/
theorem kot_pi_C (p q r : ℂ) (h : r - q = -(p - q)) (hne : p ≠ q) : ∠ p q r = π := by
  unfold EuclideanGeometry.angle
  rw [vsub_eq_sub, vsub_eq_sub, h]
  exact InnerProductGeometry.angle_self_neg_of_ne_zero (sub_ne_zero.mpr hne)

/-- Pomožno (ℂ kot ravnina): če p, q, r niso na premici (vektorski produkt ≠ 0), ∠ p q r ni 180°.
pomozno -/
theorem kot_ne_pi_C (p q r : ℂ)
    (h : (p - q).re * (r - q).im - (p - q).im * (r - q).re ≠ 0) : ∠ p q r ≠ π := by
  intro e
  unfold EuclideanGeometry.angle at e
  rw [vsub_eq_sub, vsub_eq_sub] at e
  obtain ⟨-, t, -, ht⟩ := InnerProductGeometry.angle_eq_pi_iff.mp e
  apply h
  rw [ht]
  simp only [Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
  ring

example := vsota_notranjih Complex.I 0 1 (fun h => Complex.I_ne_zero h.symm)

example := zunanji_kot Complex.I 0 1 2 (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C 0 1 2 (by ring) (by norm_num))

example := vsota_zunanjih Complex.I 0 1 2 (2 * Complex.I - 1) (-Complex.I)
  (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C _ _ _ (by ring) (fun h => by have := congrArg Complex.im h; simp at this))
  (kot_pi_C _ _ _ (by ring) Complex.I_ne_zero) (kot_pi_C 0 1 2 (by ring) (by norm_num))

example := enakokraki_koti (-1 : ℂ) 1 Complex.I
  (by simp [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq])

example := enaka_kota_enaka_kraka (-1 : ℂ) 1 Complex.I
  (angle_eq_angle_of_dist_eq (by simp [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq]))
  (kot_ne_pi_C _ _ _ (by simp))

example := raznostranicni_koti (0 : ℂ) 2 Complex.I (by simp [Complex.dist_eq])
  (by
    have s5 : Real.sqrt 5 ≠ 2 := by
      intro h; have := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num); rw [h] at this; norm_num at this
    simp [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq]
    norm_num
    exact fun h => s5 h.symm)
  (by
    have s5' : Real.sqrt 5 ≠ 1 := by
      intro h; have := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num); rw [h] at this; norm_num at this
    simp [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq]
    norm_num
    exact fun h => s5' h.symm)
  (kot_ne_pi_C _ _ _ (by simp)) (kot_ne_pi_C _ _ _ (by simp)) (kot_ne_pi_C _ _ _ (by simp))

example := enakostranicni (0 : ℂ) 1 (1 / 2 + (Real.sqrt 3 / 2 : ℝ) * Complex.I)
  (by
    have h3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
      rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
    simp only [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq]
    simp
    rw [h3]; norm_num)
  (by
    have h3 : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
      rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
    simp only [Complex.dist_eq, Complex.norm_eq_sqrt_sq_add_sq]
    simp
    rw [h3]; norm_num)
  one_ne_zero

/-! ## Računanje s koti (stopinje) -/

/-- Trikotnik s koti α, β, γ (v stopinjah): vsi koti so pozitivni in α + β + γ = 180. -/
def Trikotnik (α β γ : ℝ) : Prop := 0 < α ∧ 0 < β ∧ 0 < γ ∧ α + β + γ = 180

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Tretje oglišče trikotnika 0, 1, C s kotoma α° pri 0 in β° pri 1 (sinusni izrek).
pomozno – konkretni trikotnik za izpolnljivost -/
noncomputable def vrhC (α β : ℝ) : ℂ :=
  (sin (β * π / 180) / sin ((α + β) * π / 180) : ℝ) * Complex.exp ((α * π / 180 : ℝ) * Complex.I)

/-- Kot med 1 in r·e^{ix} je x (r > 0, 0 < x < π).
pomozno – orodje za konkretni trikotnik -/
theorem kot_exp (r x : ℝ) (hr : 0 < r) (h0 : 0 < x) (h1 : x < π) :
    InnerProductGeometry.angle (1 : ℂ) ((r : ℂ) * Complex.exp ((x : ℝ) * Complex.I)) = x := by
  rw [← Complex.real_smul, InnerProductGeometry.angle_smul_right_of_pos _ _ hr, InnerProductGeometry.angle_comm,
    Complex.angle_exp_one, (toIocMod_eq_self _).mpr ⟨by linarith, by linarith⟩, abs_of_pos h0]

/-- Račun z realnim delom tretjega oglišča: D = sin(α + β) iz adicijskega izreka.
pomozno – algebra za konkretni trikotnik -/
theorem vrhC_racun (D sa ca sb cb : ℝ) (hD : D ≠ 0) (h : D = sa * cb + ca * sb) :
    sb / D * ca - 1 = -(sa / D * cb) := by
  field_simp; linarith

/-- Trikotnik 0, 1, `vrhC α β` ima pri 0 kot α°, pri 1 kot β°, pri tretjem oglišču pa 180° − α − β, in ni izrojen.
pomozno – konkretni trikotnik za izpolnljivost -/
theorem vrhC_koti (α β : ℝ) (ha : 0 < α) (hb : 0 < β) (hab : α + β < 180) :
    deg (∠ (1 : ℂ) 0 (vrhC α β)) = α ∧ deg (∠ (0 : ℂ) 1 (vrhC α β)) = β ∧
      deg (∠ (0 : ℂ) (vrhC α β) 1) = 180 - α - β ∧ ¬ Collinear ℝ ({0, 1, vrhC α β} : Set ℂ) := by
  have hp := pi_pos
  have p1 : 0 < α * π / 180 := by positivity
  have p2 : α * π / 180 < π := by nlinarith
  have q1 : 0 < β * π / 180 := by positivity
  have q2 : β * π / 180 < π := by nlinarith
  have s1 := sin_pos_of_pos_of_lt_pi p1 p2
  have s2 := sin_pos_of_pos_of_lt_pi q1 q2
  have s3 : 0 < sin ((α + β) * π / 180) :=
    sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)
  have a : ∠ (1 : ℂ) 0 (vrhC α β) = α * π / 180 := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
    exact kot_exp _ _ (div_pos s2 s3) p1 p2
  have e : (vrhC α β - 1) = -(((sin (α * π / 180) / sin ((α + β) * π / 180) : ℝ) : ℂ) *
      (starRingEnd ℂ) (Complex.exp ((β * π / 180 : ℝ) * Complex.I))) := by
    have s : sin ((α + β) * π / 180) = sin (α * π / 180) * cos (β * π / 180) +
        cos (α * π / 180) * sin (β * π / 180) := by rw [← sin_add]; congr 1; ring
    unfold vrhC
    apply Complex.ext
    · simp only [Complex.sub_re, Complex.neg_re, Complex.re_ofReal_mul, Complex.conj_re, Complex.one_re,
        Complex.exp_ofReal_mul_I_re]
      exact vrhC_racun _ _ _ _ _ s3.ne' s
    · simp only [Complex.sub_im, Complex.neg_im, Complex.im_ofReal_mul, Complex.conj_im, Complex.one_im,
        Complex.exp_ofReal_mul_I_im]
      field_simp; ring
  have b : ∠ (0 : ℂ) 1 (vrhC α β) = β * π / 180 := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, zero_sub]
    rw [e, InnerProductGeometry.angle_neg_neg, ← Complex.real_smul,
      InnerProductGeometry.angle_smul_right_of_pos _ _ (div_pos s1 s3)]
    have c := kot_exp 1 _ one_pos q1 q2
    rw [Complex.ofReal_one, one_mul] at c
    have i := (Complex.conjLIE).toLinearIsometry.angle_map (1 : ℂ) (Complex.exp ((β * π / 180 : ℝ) * Complex.I))
    simp only [LinearIsometryEquiv.coe_toLinearIsometry, Complex.conjLIE_apply, map_one] at i
    exact i.trans c
  have a' : deg (∠ (1 : ℂ) 0 (vrhC α β)) = α := by unfold deg; rw [a]; field_simp
  have b' : deg (∠ (0 : ℂ) 1 (vrhC α β)) = β := by unfold deg; rw [b]; field_simp
  have v := vsota_notranjih (0 : ℂ) 1 (vrhC α β) one_ne_zero
  refine ⟨a', b', by linarith, fun hc => ?_⟩
  have hc' : Collinear ℝ ({1, 0, vrhC α β} : Set ℂ) := by rwa [Set.insert_comm]
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hc' with h | h | h | h
  · exact one_ne_zero h
  · have z : (∠ (1 : ℂ) 0 (vrhC α β)) = π / 2 := by rw [h]; simp [EuclideanGeometry.angle]
    have z2 : (∠ (0 : ℂ) 1 (vrhC α β)) = 0 := by
      rw [h]; simp only [EuclideanGeometry.angle, vsub_eq_sub, zero_sub]
      exact InnerProductGeometry.angle_self (by norm_num)
    rw [b] at z2; linarith
  · rw [a] at h; linarith
  · rw [a] at h; linarith

/-- Trikotnik s kotoma 55° in 70° (tretji 55°).
pomozno – priča za izpolnljivost -/
theorem t55 : deg (∠ (1 : ℂ) 0 (vrhC 55 70)) = 55 ∧ deg (∠ (0 : ℂ) 1 (vrhC 55 70)) = 70 ∧
    deg (∠ (0 : ℂ) (vrhC 55 70) 1) = 55 ∧ ¬ Collinear ℝ ({0, 1, vrhC 55 70} : Set ℂ) := by
  have h := vrhC_koti 55 70 (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h.1, h.2.1, by rw [h.2.2.1]; norm_num, h.2.2.2⟩

/-- Trikotnik s kotoma 37° in 53° (tretji 90°).
pomozno – priča za izpolnljivost -/
theorem t37 : deg (∠ (1 : ℂ) 0 (vrhC 37 53)) = 37 ∧ deg (∠ (0 : ℂ) 1 (vrhC 37 53)) = 53 ∧
    deg (∠ (0 : ℂ) (vrhC 37 53) 1) = 90 ∧ ¬ Collinear ℝ ({0, 1, vrhC 37 53} : Set ℂ) := by
  have h := vrhC_koti 37 53 (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h.1, h.2.1, by rw [h.2.2.1]; norm_num, h.2.2.2⟩

/-- Točka na podaljšku stranice AB (0, 1) čez A = 0.
pomozno – priča za izpolnljivost -/
theorem podaljsek : ∠ (1 : ℂ) 0 (-1) = π := kot_pi_C 1 0 (-1) (by ring) one_ne_zero

/-- Enakokraki trikotnik s kotoma x° ob osnovnici 0, 1 (0 < x < 90): kraka sta enaka, kot ob vrhu je 180° − 2x.
pomozno – priča za izpolnljivost -/
theorem enakokrak (x : ℝ) (h0 : 0 < x) (h1 : x < 90) :
    dist (vrhC x x) 0 = dist (vrhC x x) 1 ∧ deg (∠ (0 : ℂ) (vrhC x x) 1) = 180 - x - x := by
  have h := vrhC_koti x x h0 h0 (by linarith)
  have hp := pi_ne_zero
  refine ⟨enaka_kota_enaka_kraka 0 1 _ ?_ ?_, h.2.2.1⟩
  · rw [angle_comm _ (0 : ℂ), angle_comm _ (1 : ℂ)]
    have e := h.1.trans h.2.1.symm
    unfold deg at e; field_simp at e; exact e
  · intro e; have := h.2.2.1; rw [e] at this; unfold deg at this
    rw [show π * 180 / π = 180 by field_simp] at this; linarith

/-- Kraka in kot 100° ob vrhu za kota 40° ob osnovnici.
pomozno – priča za izpolnljivost -/
theorem e40 : dist (vrhC 40 40) 0 = dist (vrhC 40 40) 1 ∧ deg (∠ (0 : ℂ) (vrhC 40 40) 1) = 100 := by
  have h := enakokrak 40 (by norm_num) (by norm_num); exact ⟨h.1, by rw [h.2]; norm_num⟩

/-- Kraka in kot 110° ob vrhu za kota 35° ob osnovnici.
pomozno – priča za izpolnljivost -/
theorem e35 : dist (vrhC 35 35) 0 = dist (vrhC 35 35) 1 ∧ deg (∠ (0 : ℂ) (vrhC 35 35) 1) = 110 := by
  have h := enakokrak 35 (by norm_num) (by norm_num); exact ⟨h.1, by rw [h.2]; norm_num⟩

/-- Razlaga 4: vsak trikotnik (nekolinearne točke A, B, C) ima vse tri notranje kote večje od 0° in
α + β + γ = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#koti-trikotnika
besedilo: »$$\alpha + \beta + \gamma = 180^\circ$$« -/
theorem koti_trikotnika (A B C : P) (h : ¬ Collinear ℝ ({A, B, C} : Set P)) :
    Trikotnik (deg (∠ B A C)) (deg (∠ A B C)) (deg (∠ A C B)) := by
  have hp := pi_pos
  have hba : B ≠ A := by rintro rfl; exact h (by simp [collinear_pair])
  have poz : ∀ X Y Z : P, ¬ Collinear ℝ ({X, Y, Z} : Set P) → 0 < deg (∠ X Y Z) := fun X Y Z hc => by
    have := lt_of_le_of_ne (EuclideanGeometry.angle_nonneg X Y Z) (Ne.symm fun e => hc
      (collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mpr (Or.inr (Or.inr (Or.inl e)))))
    unfold deg; positivity
  refine ⟨poz _ _ _ ?_, poz _ _ _ h, poz _ _ _ ?_, vsota_notranjih A B C hba⟩
  · rwa [Set.insert_comm]
  · rwa [Set.pair_comm]

example := koti_trikotnika 0 1 (vrhC 55 70) (t55.2.2.2)

/-- Razlaga 4: tretji kot dobiš z odštevanjem: α + β + γ = 180° ⇔ γ = 180° − α − β.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#tretji-kot
besedilo: »Iz dveh znanih kotov tretjega dobiš z odštevanjem: $\gamma = 180^\circ - \alpha - \beta$.« -/
theorem tretji_kot (α β γ : ℝ) : α + β + γ = 180 ↔ γ = 180 - α - β := by
  constructor <;> intro h <;> linarith

/-- Razlaga 4 (premisli), Povzetek in kviz 3: trikotnik ima največ en pravi ali topi kot (dva kota ≥ 90° bi skupaj
merila vsaj 180°, za tretjega ne bi ostalo nič).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#najvec-en-neostri
besedilo: »Trikotnik ima največ en pravi ali topi kot.« -/
theorem najvec_en_neostri (α β γ : ℝ) (t : Trikotnik α β γ) :
    ¬ (90 ≤ α ∧ 90 ≤ β) ∧ ¬ (90 ≤ β ∧ 90 ≤ γ) ∧ ¬ (90 ≤ α ∧ 90 ≤ γ) := by
  obtain ⟨ha, hb, hc, s⟩ := t
  refine ⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩ <;> linarith

example := najvec_en_neostri 55 70 55 (by unfold Trikotnik; norm_num)

/-- Razlaga 3: trikotnik s koti 30°, 60°, 90° je pravokotni (en pravi kot, ostala ostra).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#preveri-30-60-90
besedilo: »(Pravokotni.)«
besedilo-kratko: odgovor na »Preveri v eni vrstici« je ena beseda -/
theorem preveri_30_60_90 : Trikotnik 30 60 90 ∧ (90 : ℝ) = 90 ∧ (30 : ℝ) < 90 ∧ (60 : ℝ) < 90 := by
  unfold Trikotnik; norm_num

/-- Razlaga 5 in Povzetek: enakostranični trikotnik (trije enaki koti) ima vse kote 180° : 3 = 60°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#enakostranicni-60
besedilo: »Enakostranični: trije enaki koti dajo $180^\circ$, zato vsak meri $180^\circ : 3 = 60^\circ$.« -/
theorem enakostranicni_60 (α : ℝ) : α + α + α = 180 ↔ α = 60 := by
  constructor <;> intro h <;> linarith

/-- Razlaga 5, Povzetek in Primer 2: v enakokrakem trikotniku (α = β) sta kota ob osnovnici (180° − γ) : 2.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#enakokraki-osnovnica
besedilo: »Enakokraki: če poznaš kot ob vrhu $\gamma$, sta kota ob osnovnici $(180^\circ - \gamma) : 2$.« -/
theorem enakokraki_osnovnica (α β γ : ℝ) (hab : α = β) (s : α + β + γ = 180) : α = (180 - γ) / 2 := by
  subst hab; linarith

example := enakokraki_osnovnica 40 40 100 (by norm_num) (by norm_num)

/-- Razlaga 5 in Povzetek: v pravokotnem trikotniku (γ = 90°) sta ostra kota komplementarna: α + β = 90°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#pravokotni-komplementarna
besedilo: »Pravokotni: ostra kota skupaj merita $180^\circ - 90^\circ = 90^\circ$. Sta torej komplementarna.« -/
theorem pravokotni_komplementarna (α β γ : ℝ) (hg : γ = 90) (s : α + β + γ = 180) : α + β = 90 := by
  linarith

example := pravokotni_komplementarna 37 53 90 (by norm_num) (by norm_num)

/-- Razlaga 5 (preveri) in kviz 1: v pravokotnem trikotniku z ostrim kotom 45° je drugi 45° (trikotnik je
enakokrak); 90°, 45°, 45° je trikotnik.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#preveri-45
besedilo: »($45^\circ$, trikotnik je enakokrak.)« -/
theorem preveri_45 (β : ℝ) : 45 + β + 90 = 180 ↔ β = 45 := by
  constructor <;> intro h <;> linarith

/-- Razlaga 6: E je na podaljšku stranice čez oglišče A; notranji kot α = ∠ B A C in zunanji kot α' = ∠ B A E (E na
podaljšku CA) sta sokota: α + α' = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-sokot
besedilo: »$$\alpha + \alpha' = 180^\circ$$« -/
theorem zunanji_sokot (A B C E : P) (hE : ∠ C A E = π) : deg (∠ B A C) + deg (∠ B A E) = 180 := by
  have s := angle_add_angle_eq_pi_of_angle_eq_pi B hE
  have hp := pi_ne_zero
  unfold deg; rw [← add_div, ← add_mul, s]; field_simp

example := zunanji_sokot (0 : ℂ) (vrhC 55 70) 1 (-1) podaljsek

/-- Razlaga 6 in Povzetek: zunanji kot α' = 180° − α; pri α = 70° je α' = 110°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-70
besedilo: »($110^\circ$.)«
besedilo-kratko: odgovor na »Preveri v eni vrstici« je eno število -/
theorem zunanji_70 : (180 : ℝ) - 70 = 110 := by norm_num

/-- Razlaga 7: pri C je γ' = 180° − γ (sokota, D na podaljšku BC čez C), iz vsote kotov α + β = 180° − γ; desni
strani sta enaki.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-izpeljava
besedilo: »Pri oglišču $C$ velja $\gamma' = 180^\circ - \gamma$. Iz vsote kotov pa vemo, da je tudi $\alpha + \beta = 180^\circ - \gamma$. Desni strani sta enaki« -/
theorem zunanji_izpeljava (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) :
    deg (∠ A C D) = 180 - deg (∠ A C B) ∧ deg (∠ B A C) + deg (∠ A B C) = 180 - deg (∠ A C B) := by
  have v := vsota_notranjih A B C h
  have z := (zunanji_kot A B C D h hD).1
  exact ⟨by linarith, by linarith⟩

example := zunanji_izpeljava Complex.I 0 1 2 (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C 0 1 2 (by ring) (by norm_num))

/-- Razlaga 7 (izrek o zunanjem kotu) za trikotnik A, B, C in D na podaljšku BC čez C: γ' = α + β.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#izrek-zunanji
besedilo: »$$\gamma' = \alpha + \beta$$« -/
theorem izrek_zunanji (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) :
    deg (∠ A C D) = deg (∠ B A C) + deg (∠ A B C) := (zunanji_kot A B C D h hD).2

example := izrek_zunanji Complex.I 0 1 2 (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C 0 1 2 (by ring) (by norm_num))

/-- Razlaga 7 (izrek o zunanjem kotu, računsko): iz γ' = 180° − γ in α + β + γ = 180° sledi γ' = α + β.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-racun
besedilo: »Zunanji kot je enak vsoti tistih dveh notranjih kotov, ki **nista** pri istem oglišču.« -/
theorem zunanji_racun (α β γ γ' : ℝ) (h : γ' = 180 - γ) (s : α + β + γ = 180) : γ' = α + β := by linarith

example := zunanji_racun 40 60 80 100 (by norm_num) (by norm_num)

/-- Razlaga 7 (premisli): zunanji kot je večji od vsakega od nesosednjih notranjih kotov (oba > 0°); pri
α = 40°, β = 60° je γ' = 100°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-vecji
besedilo: »Ker je njuna vsota, oba pa sta večja od $0^\circ$.« -/
theorem zunanji_vecji (α β : ℝ) (ha : 0 < α) (hb : 0 < β) : α < α + β ∧ β < α + β := by
  constructor <;> linarith

example := zunanji_vecji 40 60 (by norm_num) (by norm_num)

/-- Bolj natančno: skozi C potegnemo vzporednico k AB; na njej sta L = C + (A − B) in R = C + (B − A) na nasprotnih
straneh C (∠ L C R = 180°). Kota ∠ L C A in ∠ R C B imata kraka vzporedna, a nasprotno obrnjena s krakoma kotov α in β,
zato sta jima enaka; skupaj z γ sestavijo iztegnjeni kot, zato α + β + γ = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#dokaz-vsote
besedilo: »**Zakaj je vsota $180^\circ$.** Skozi $C$ potegnemo premico $p$, vzporedno s stranico $AB$. Kot ob $C$ med premico $p$ in stranico $CA$ ima kraka vzporedna s krakoma kota $\alpha$, a oba obrnjena v nasprotno smer. Taka kota sta enaka. Enako velja za kot ob $C$ med $p$ in $CB$ ter kot $\beta$. Ta dva kota in $\gamma$ skupaj tvorijo iztegnjeni kot, zato je $\alpha + \beta + \gamma = 180^\circ$.« -/
theorem dokaz_vsote (A B C : P) (h : B ≠ A) :
    ∠ ((A -ᵥ B) +ᵥ C) C A = ∠ B A C ∧ ∠ ((B -ᵥ A) +ᵥ C) C B = ∠ A B C ∧
      ∠ ((A -ᵥ B) +ᵥ C) C ((B -ᵥ A) +ᵥ C) = π ∧
      ∠ ((A -ᵥ B) +ᵥ C) C A + ∠ A C B + ∠ ((B -ᵥ A) +ᵥ C) C B = ∠ ((A -ᵥ B) +ᵥ C) C ((B -ᵥ A) +ᵥ C) ∧
      deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = 180 := by
  have a : ∠ ((A -ᵥ B) +ᵥ C) C A = ∠ B A C := by
    unfold EuclideanGeometry.angle
    rw [vadd_vsub, ← InnerProductGeometry.angle_neg_neg, neg_vsub_eq_vsub_rev, neg_vsub_eq_vsub_rev]
  have b : ∠ ((B -ᵥ A) +ᵥ C) C B = ∠ A B C := by
    unfold EuclideanGeometry.angle
    rw [vadd_vsub, ← InnerProductGeometry.angle_neg_neg, neg_vsub_eq_vsub_rev, neg_vsub_eq_vsub_rev]
  have c : ∠ ((A -ᵥ B) +ᵥ C) C ((B -ᵥ A) +ᵥ C) = π := by
    unfold EuclideanGeometry.angle
    rw [vadd_vsub, vadd_vsub, ← neg_vsub_eq_vsub_rev A B]
    exact InnerProductGeometry.angle_self_neg_of_ne_zero (vsub_ne_zero.mpr h.symm)
  have e := angle_add_angle_add_angle_eq_pi C h
  rw [angle_comm B C A, angle_comm C A B] at e
  exact ⟨a, b, c, by rw [a, b, c]; linarith, vsota_notranjih A B C h⟩

example := dokaz_vsote (0 : ℂ) 1 (vrhC 55 70) one_ne_zero

/-- Bolj natančno: vsak zunanji kot je sokot notranjega (E, F, D na podaljških CA, AB, BC), zato je
α' + β' + γ' = (180° − α) + (180° − β) + (180° − γ).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-iz-notranjih
besedilo: »$$\alpha' + \beta' + \gamma' = (180^\circ - \alpha) + (180^\circ - \beta) + (180^\circ - \gamma)$$« -/
theorem zunanji_iz_notranjih (A B C D E F : P) (hE : ∠ C A E = π) (hF : ∠ A B F = π) (hD : ∠ B C D = π) :
    deg (∠ B A E) + deg (∠ C B F) + deg (∠ A C D) =
      (180 - deg (∠ B A C)) + (180 - deg (∠ A B C)) + (180 - deg (∠ A C B)) := by
  have a := zunanji_sokot A B C E hE
  have b := zunanji_sokot B C A F hF
  have c := zunanji_sokot C A B D hD
  rw [angle_comm C B A] at b
  linarith

example := zunanji_iz_notranjih Complex.I 0 1 2 (2 * Complex.I - 1) (-Complex.I)
  (kot_pi_C _ _ _ (by ring) (fun h => by have := congrArg Complex.im h; simp at this))
  (kot_pi_C _ _ _ (by ring) Complex.I_ne_zero) (kot_pi_C 0 1 2 (by ring) (by norm_num))

/-- Povzetek: tudi zunanji kot α' = ∠ B A E in notranji α = ∠ B A C sta sokota; na obeh podaljških (E na CA, F na BA
čez A) je zunanji kot enako velik.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#povzetek-zunanji
besedilo: »Zunanji in notranji kot pri istem oglišču sta sokota: $\alpha + \alpha' = 180^\circ$.« -/
theorem povzetek_zunanji (A B C E F : P) (hE : ∠ C A E = π) (hF : ∠ B A F = π) :
    deg (∠ B A C) + deg (∠ B A E) = 180 ∧ deg (∠ C A F) = deg (∠ B A E) := by
  have a := zunanji_sokot A B C E hE
  have b := zunanji_sokot A C B F hF
  rw [angle_comm C A B] at b
  exact ⟨a, by linarith⟩

example := povzetek_zunanji (0 : ℂ) 1 Complex.I (-Complex.I) (-1)
  (kot_pi_C _ _ _ (by ring) Complex.I_ne_zero) podaljsek

/-- Bolj natančno (računsko): α' + β' + γ' = (180° − α) + (180° − β) + (180° − γ) = 540° − 180° = 360°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-vsota-racun
besedilo: »To je $3 \cdot 180^\circ - (\alpha + \beta + \gamma) = 540^\circ - 180^\circ = 360^\circ$.« -/
theorem zunanji_vsota_racun (α β γ : ℝ) (s : α + β + γ = 180) :
    (180 - α) + (180 - β) + (180 - γ) = 3 * 180 - (α + β + γ) ∧ 3 * 180 - (α + β + γ) = 540 - 180 ∧
      (540 : ℝ) - 180 = 360 := by
  refine ⟨by ring, by rw [s]; norm_num, by norm_num⟩

example := zunanji_vsota_racun 55 70 55 (by norm_num)

/-- Pogoste napake 3: 180° − (α + β) je notranji kot γ; enak zunanjemu γ' = α + β je le pri γ = 90°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#napaka-napacna-kota
besedilo: »Kdor $\alpha + \beta$ odšteje od $180^\circ$, dobi notranji kot $\gamma$, ne zunanjega.« -/
theorem napaka_napacna_kota (α β γ : ℝ) (h : α + β + γ = 180) :
    180 - (α + β) = γ ∧ (180 - (α + β) = α + β ↔ γ = 90) := by
  refine ⟨by linarith, ⟨fun e => by linarith, fun e => by linarith⟩⟩

example := napaka_napacna_kota 55 70 55 (by norm_num)

/-- Pogoste napake 4: kot ob vrhu je lahko drugačen od kotov ob osnovnici (40°, 40°, 100° iz Primera 2).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#napaka-kot-ob-vrhu
besedilo: »Kot ob vrhu je lahko drugačen.« -/
theorem napaka_kot_ob_vrhu : Trikotnik 40 40 100 ∧ (100 : ℝ) ≠ 40 := by unfold Trikotnik; norm_num

/-- Pogoste napake 2: zunanji in notranji kot pri istem oglišču sta enaka le pri pravem kotu.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#zunanji-enak-notranjemu
besedilo: »Enaka sta le pri pravem kotu.« -/
theorem zunanji_enak_notranjemu (α : ℝ) : 180 - α = α ↔ α = 90 := by
  constructor <;> intro h <;> linarith

/-! ## Rešeni primeri -/

/-- Primer 1, formula: v trikotniku A, B, C je γ = 180° − α − β.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-1-formula
besedilo: »$\gamma = 180^\circ - \alpha - \beta$« -/
theorem primer1_formula (A B C : P) (h : B ≠ A) :
    deg (∠ A C B) = 180 - deg (∠ B A C) - deg (∠ A B C) := by linarith [vsota_notranjih A B C h]

example := primer1_formula (0 : ℂ) 1 (vrhC 55 70) one_ne_zero

/-- Primer 1, 3. korak: v trikotniku s kotoma 55° in 70° so vsi trije koti manjši od 90° (ostrokotni).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-1-ostrokotni
besedilo: »Vsi trije koti so manjši od $90^\circ$, zato je trikotnik ostrokotni.« -/
theorem primer1_ostrokotni (A B C : P) (h : B ≠ A) (hα : deg (∠ B A C) = 55) (hβ : deg (∠ A B C) = 70) :
    deg (∠ B A C) < 90 ∧ deg (∠ A B C) < 90 ∧ deg (∠ A C B) < 90 := by
  have := vsota_notranjih A B C h
  exact ⟨by linarith, by linarith, by linarith⟩

example := primer1_ostrokotni 0 1 (vrhC 55 70) one_ne_zero (t55.1) (t55.2.1)

/-- Primer 1, 4. korak: α = γ = 55°, zato je opora A, B, C enakokraka s krakoma BA = BC (vrh B).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-1-enakokrak
besedilo: »Kota $\alpha$ in $\gamma$ sta enaka, zato je trikotnik enakokrak.« -/
theorem primer1_enakokrak (A B C : P) (h : B ≠ A) (hα : deg (∠ B A C) = 55) (hβ : deg (∠ A B C) = 70) :
    deg (∠ B A C) = deg (∠ A C B) ∧ dist B A = dist B C := by
  have hp := pi_ne_zero
  have v := vsota_notranjih A B C h
  have e : deg (∠ B A C) = deg (∠ A C B) := by linarith
  refine ⟨e, dist_eq_of_angle_eq_angle_of_angle_ne_pi ?_ fun k => ?_⟩
  · rw [angle_comm B C A]; unfold deg at e; field_simp at e; exact e
  · rw [k] at hβ; unfold deg at hβ; rw [show π * 180 / π = 180 by field_simp] at hβ; norm_num at hβ

example := primer1_enakokrak 0 1 (vrhC 55 70) one_ne_zero (t55.1) (t55.2.1)

/-- Primer 1, 5. korak: v trikotniku A, B, C z α = 55° in β = 70° je γ = 55°, vsota njegovih kotov pa 55° + 70° + 55° = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-1-preizkus
besedilo: »Preverimo: $55^\circ + 70^\circ + 55^\circ = 180^\circ$.« -/
theorem primer1_preizkus (A B C : P) (h : B ≠ A) (hα : deg (∠ B A C) = 55) (hβ : deg (∠ A B C) = 70) :
    deg (∠ A C B) = 55 ∧ deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = 55 + 70 + 55 ∧
      (55 : ℝ) + 70 + 55 = 180 := by
  have v := vsota_notranjih A B C h
  exact ⟨by linarith, by linarith, by norm_num⟩

example := primer1_preizkus 0 1 (vrhC 55 70) one_ne_zero t55.1 t55.2.1

/-- Primer 1: γ = 180° − 55° − 70° = 55° (edina rešitev: Trikotnik 55 70 γ ⇔ γ = 55, torej γ = α); vsi koti
< 90° (ostrokotni); preverimo 55° + 70° + 55° = 180°. Da iz α = γ sledi enakokrak, je splošni
`enaka_kota_enaka_kraka`.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-1
besedilo: »$\gamma = 180^\circ - 55^\circ - 70^\circ = 55^\circ$.« -/
theorem primer1 :
    (∀ γ : ℝ, Trikotnik 55 70 γ ↔ γ = 55) ∧ (180 : ℝ) - 55 - 70 = 55 ∧ (55 : ℝ) < 90 ∧ (70 : ℝ) < 90 ∧
      (55 : ℝ) + 70 + 55 = 180 := by
  refine ⟨fun γ => ⟨fun h => by unfold Trikotnik at h; linarith, fun h => by
    unfold Trikotnik; subst h; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 2, formula: v trikotniku s krakoma CA = CB je α + β + γ = 180°, α = β in zato α = (180° − γ) : 2.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-2-formula
besedilo: »$\alpha + \beta + \gamma = 180^\circ$ in $\alpha = \beta$, torej $\alpha = (180^\circ - \gamma) : 2$« -/
theorem primer2_formula (A B C : P) (h : B ≠ A) (hk : dist C A = dist C B) :
    deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = 180 ∧ deg (∠ B A C) = deg (∠ A B C) ∧
      deg (∠ B A C) = (180 - deg (∠ A C B)) / 2 := by
  have v := vsota_notranjih A B C h
  have e := enakokraki_koti A B C hk
  rw [angle_comm C A B, angle_comm C B A] at e
  have e' : deg (∠ B A C) = deg (∠ A B C) := by rw [e]
  exact ⟨v, e', by linarith⟩

example := primer2_formula 0 1 (vrhC 40 40) one_ne_zero (e40.1)

/-- Primer 2, 1. korak: pri krakih CA = CB in kotu ob slemenu 100° sta kota ob osnovnici enaka in skupaj merita
180° − 100° = 80°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-2-osnovnica
besedilo: »Kota ob osnovnici sta enaka, skupaj merita $180^\circ - 100^\circ = 80^\circ$.« -/
theorem primer2_osnovnica (A B C : P) (h : B ≠ A) (hk : dist C A = dist C B) (hγ : deg (∠ A C B) = 100) :
    deg (∠ B A C) = deg (∠ A B C) ∧ deg (∠ B A C) + deg (∠ A B C) = 180 - 100 ∧ (180 : ℝ) - 100 = 80 := by
  obtain ⟨v, e, -⟩ := primer2_formula A B C h hk
  exact ⟨e, by linarith, by norm_num⟩

example := primer2_osnovnica 0 1 (vrhC 40 40) one_ne_zero (e40.1) (e40.2)

/-- Primer 2, 3. korak: v trikotniku A, B, C s krakoma CA = CB in kotom 100° ob vrhu C sta kota ob osnovnici 40°, vsota
njegovih kotov pa je 40° + 40° + 100° = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-2-preizkus
besedilo: »Preverimo: $40^\circ + 40^\circ + 100^\circ = 180^\circ$.« -/
theorem primer2_preizkus (A B C : P) (h : B ≠ A) (hk : dist C A = dist C B) (hγ : deg (∠ A C B) = 100) :
    (deg (∠ B A C) = 40 ∧ deg (∠ A B C) = 40) ∧
      deg (∠ B A C) + deg (∠ A B C) + deg (∠ A C B) = 40 + 40 + 100 ∧ (40 : ℝ) + 40 + 100 = 180 := by
  obtain ⟨v, e, -⟩ := primer2_formula A B C h hk
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by norm_num⟩

example := primer2_preizkus 0 1 (vrhC 40 40) one_ne_zero e40.1 e40.2

/-- Primer 2: kota ob osnovnici skupaj merita 180° − 100° = 80°, vsak 80° : 2 = 40°; preverimo
40° + 40° + 100° = 180°. Rešitev je ena sama: α = β in α + β + 100° = 180° ⇔ α = β = 40°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-2
besedilo: »Odgovor: špirovec se stika s stropnim tramom pod kotom $40^\circ$.« -/
theorem primer2 (α β : ℝ) : (α = β ∧ α + β + 100 = 180) ↔ (α = 40 ∧ β = 40) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 2 (koraki): 180 − 100 = 80, 80 : 2 = 40, 40 + 40 + 100 = 180.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-2-koraki
besedilo: »Vsak kot je polovica: $80^\circ : 2 = 40^\circ$.« -/
theorem primer2_koraki : (180 : ℝ) - 100 = 80 ∧ (80 : ℝ) / 2 = 40 ∧ (40 : ℝ) + 40 + 100 = 180 := by norm_num

/-- Kot s° m' v stopinjah: s + m/60. -/
def st (s m : ℚ) : ℚ := s + m / 60

/-- Primer 3, formula: za D na podaljšku BC čez C je γ' = α + β, torej β = γ' − α, in γ = 180° − γ'.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-formula
besedilo: »$\gamma' = \alpha + \beta$, torej $\beta = \gamma' - \alpha$; $\gamma = 180^\circ - \gamma'$« -/
theorem primer3_formula (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) :
    deg (∠ A C D) = deg (∠ B A C) + deg (∠ A B C) ∧ deg (∠ A B C) = deg (∠ A C D) - deg (∠ B A C) ∧
      deg (∠ A C B) = 180 - deg (∠ A C D) := by
  obtain ⟨a, b⟩ := zunanji_kot A B C D h hD
  exact ⟨b, by linarith, by linarith⟩

example := primer3_formula Complex.I 0 1 2 (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C 0 1 2 (by ring) (by norm_num))

/-- Primer 3, 1. korak: zunanji kot pri C je vsota notranjih kotov pri A in B, zato je β = γ' − α.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-korak1
besedilo: »Zunanji kot pri $C$ je vsota notranjih kotov pri $A$ in $B$, zato $\beta = \gamma' - \alpha$.« -/
theorem primer3_korak1 (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) :
    deg (∠ A C D) = deg (∠ B A C) + deg (∠ A B C) ∧ deg (∠ A B C) = deg (∠ A C D) - deg (∠ B A C) :=
  ⟨(primer3_formula A B C D h hD).1, (primer3_formula A B C D h hD).2.1⟩

example := primer3_korak1 Complex.I 0 1 2 (fun h => Complex.I_ne_zero h.symm)
  (kot_pi_C 0 1 2 (by ring) (by norm_num))

/-- Primer 3, 2. korak: 15 < 25, zato 1° = 60' in 116°15' = 115°75' (15 + 60 = 75 ≥ 25).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-izposoja
besedilo: »Minut je pri $\gamma'$ premalo, zato $1^\circ$ zamenjamo s $60'$: $116^\circ 15' = 115^\circ 75'$.« -/
theorem primer3_izposoja : 15 < 25 ∧ st 1 0 = st 0 60 ∧ st 116 15 = st 115 75 ∧ 25 ≤ 75 := by
  unfold st; norm_num

/-- Trikotnik za `primer3_beta` in `primer3_gama`: A = 0, B = 1, pri A kot 48°25', pri B kot 67°50', D na
podaljšku BC čez C; zunanji kot pri C je 116°15'.
pomozno – priča za izpolnljivost -/
theorem primer3_prica : ∠ (1 : ℂ) (vrhC (st 48 25 : ℚ) (st 67 50 : ℚ)) (2 * vrhC (st 48 25 : ℚ) (st 67 50 : ℚ) - 1) = π ∧
    deg (∠ (0 : ℂ) (vrhC (st 48 25 : ℚ) (st 67 50 : ℚ)) (2 * vrhC (st 48 25 : ℚ) (st 67 50 : ℚ) - 1)) = (st 116 15 : ℚ) ∧
    deg (∠ (1 : ℂ) 0 (vrhC (st 48 25 : ℚ) (st 67 50 : ℚ))) = (st 48 25 : ℚ) := by
  have t := vrhC_koti (st 48 25 : ℚ) (st 67 50 : ℚ) (by unfold st; norm_num) (by unfold st; norm_num)
    (by unfold st; norm_num)
  set C := vrhC (st 48 25 : ℚ) (st 67 50 : ℚ)
  have hC : (1 : ℂ) ≠ C := fun h => t.2.2.2 (by rw [← h]; simp [collinear_pair])
  have p : ∠ (1 : ℂ) C (2 * C - 1) = π := kot_pi_C _ _ _ (by ring) hC
  refine ⟨p, ?_, t.1⟩
  have z := (zunanji_izpeljava (0 : ℂ) 1 C (2 * C - 1) one_ne_zero p).1
  rw [z, t.2.2.1]; unfold st; norm_num

/-- Primer 3, 3. korak: v trikotniku A, B, C z zunanjim kotom γ' = 116°15' pri C in α = 48°25' je
β = 115°75' − 48°25' = 67°50'.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-beta
besedilo: »$\beta = 115^\circ 75' - 48^\circ 25' = 67^\circ 50'$.« -/
theorem primer3_beta (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) (hg : deg (∠ A C D) = (st 116 15 : ℚ))
    (ha : deg (∠ B A C) = (st 48 25 : ℚ)) :
    deg (∠ A B C) = (st 115 75 - st 48 25 : ℚ) ∧ st 115 75 - st 48 25 = st 67 50 := by
  have e := (primer3_korak1 A B C D h hD).2
  refine ⟨?_, by unfold st; norm_num⟩
  rw [e, hg, ha]; unfold st; norm_num

/-- Predpostavke `primer3_beta` se dajo izpolniti (`primer3_prica`). -/
example := primer3_beta (0 : ℂ) 1 _ _ one_ne_zero primer3_prica.1 primer3_prica.2.1 primer3_prica.2.2

/-- Primer 3, 4. korak: v trikotniku A, B, C z zunanjim kotom γ' = 116°15' pri C sta γ in γ' sokota (γ + γ' = 180°), zato je
γ = 180° − 116°15' = 179°60' − 116°15' = 63°45'.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-gama
besedilo: »Notranji in zunanji kot pri $C$ sta sokota: $\gamma = 180^\circ - 116^\circ 15' = 179^\circ 60' - 116^\circ 15' = 63^\circ 45'$.« -/
theorem primer3_gama (A B C D : P) (h : B ≠ A) (hD : ∠ B C D = π) (hg : deg (∠ A C D) = (st 116 15 : ℚ)) :
    deg (∠ A C B) + deg (∠ A C D) = 180 ∧ deg (∠ A C B) = (180 - st 116 15 : ℚ) ∧
      180 - st 116 15 = st 179 60 - st 116 15 ∧ st 179 60 - st 116 15 = st 63 45 := by
  have e := (primer3_formula A B C D h hD).2.2
  refine ⟨by linarith, ?_, by unfold st; norm_num, by unfold st; norm_num⟩
  rw [e, hg]; push_cast; ring

/-- Predpostavke `primer3_gama` se dajo izpolniti (`primer3_prica`). -/
example := primer3_gama (0 : ℂ) 1 _ _ one_ne_zero primer3_prica.1 primer3_prica.2.1

/-- Primer 3: γ' = 116°15' = 115°75', β = γ' − α = 115°75' − 48°25' = 67°50'; γ = 180° − 116°15' = 179°60' − 116°15'
= 63°45'; preverimo 48°25' + 67°50' + 63°45' = 178°120' = 180°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3
besedilo: »Preverimo vsoto: $48^\circ 25' + 67^\circ 50' + 63^\circ 45' = 178^\circ 120' = 180^\circ$.« -/
theorem primer3 :
    st 116 15 = st 115 75 ∧ st 115 75 - st 48 25 = st 67 50 ∧ 180 - st 116 15 = st 179 60 - st 116 15 ∧
      st 179 60 - st 116 15 = st 63 45 ∧ st 48 25 + st 67 50 + st 63 45 = st 178 120 ∧ st 178 120 = 180 := by
  unfold st; norm_num

/-- Primer 3: iz γ' = α + β in γ + γ' = 180° pri γ' = 116°15', α = 48°25' sledi natanko β = 67°50', γ = 63°45'.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-3-resitev
besedilo: »Odgovor: $\beta = 67^\circ 50'$ in $\gamma = 63^\circ 45'$.« -/
theorem primer3_resitev (β γ : ℚ) :
    (st 116 15 = st 48 25 + β ∧ γ + st 116 15 = 180) ↔ (β = st 67 50 ∧ γ = st 63 45) := by
  unfold st
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 4, formula: trikotnik s pravim kotom pri C, E na podaljšku tal CA čez vznožje A: α + β = 90°,
α' = 180° − α in α' = β + γ.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-4-formula
besedilo: »$\alpha + \beta = 90^\circ$; $\alpha' = 180^\circ - \alpha$ (ali $\alpha' = \beta + \gamma$)« -/
theorem primer4_formula (A B C E : P) (h : B ≠ A) (hγ : deg (∠ A C B) = 90) (hE : ∠ C A E = π) :
    deg (∠ B A C) + deg (∠ A B C) = 90 ∧ deg (∠ B A E) = 180 - deg (∠ B A C) ∧
      deg (∠ B A E) = deg (∠ A B C) + deg (∠ A C B) := by
  have v := vsota_notranjih A B C h
  have z := zunanji_sokot A B C E hE
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Točke klančine: tla od C = vrhC 37 53 do vznožja A = 0, podaljšek −C, stena od C do B = 1.
pomozno – priča za izpolnljivost -/
theorem rampa : ∠ (vrhC 37 53) 0 (-vrhC 37 53) = π :=
  kot_pi_C _ _ _ (by ring) fun h => t37.2.2.2 (by rw [h]; simp [collinear_pair])

example := primer4_formula 0 1 (vrhC 37 53) (-vrhC 37 53) one_ne_zero (t37.2.2.1) rampa

/-- Primer 4: β = 90° − 37° = 53°, α' = 180° − 37° = 143°; preverba z izrekom o zunanjem kotu 53° + 90° = 143°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#primer-4
besedilo: »$\beta = 90^\circ - 37^\circ = 53^\circ$ in $\alpha' = 180^\circ - 37^\circ = 143^\circ$.« -/
theorem primer4 : (90 : ℝ) - 37 = 53 ∧ (180 : ℝ) - 37 = 143 ∧ (53 : ℝ) + 90 = 143 := by norm_num

/-! ## Pogoste napake in Preveri se -/

/-- Pogoste napake 1 in kviz 2: pri kotih 89° in 88° je tretji 180° − 177° = 3° (ne 360° − 177° = 183°, ne
približno 90°).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#napaka-360
besedilo: »V trikotniku je vsota $180^\circ$, tretji kot meri le $3^\circ$.« -/
theorem napaka_360 (γ : ℝ) :
    (89 + 88 + γ = 180 ↔ γ = 3) ∧ (89 : ℝ) + 88 = 177 ∧ (360 : ℝ) - 177 = 183 ∧ (183 : ℝ) ≠ 3 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 2: v trikotniku A, B, C s kotoma 89° in 88° ostane za tretji kot 180° − 177° = 3°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#kviz-2
besedilo: »zato za tretjega ostane le $180^\circ - 177^\circ = 3^\circ$« -/
theorem kviz2 (A B C : P) (h : B ≠ A) (hα : deg (∠ B A C) = 89) (hβ : deg (∠ A B C) = 88) :
    deg (∠ A C B) = 180 - 177 ∧ (180 : ℝ) - 177 = 3 := by
  have v := vsota_notranjih A B C h
  exact ⟨by linarith, by norm_num⟩

example := kviz2 (0 : ℂ) 1 (vrhC 89 88) one_ne_zero
  ((vrhC_koti 89 88 (by norm_num) (by norm_num) (by norm_num)).1)
  ((vrhC_koti 89 88 (by norm_num) (by norm_num) (by norm_num)).2.1)

/-- Kviz 5: pri krakih CA = CB in kotu 110° ob slemenu merita kota ob osnovnici skupaj 180° − 110° = 70°, vsak
70° : 2 = 35°.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#kviz-5
besedilo: »Kota ob osnovnici skupaj merita $180^\circ - 110^\circ = 70^\circ$, vsak torej $70^\circ : 2 = 35^\circ$.« -/
theorem kviz5 (A B C : P) (h : B ≠ A) (hk : dist C A = dist C B) (hγ : deg (∠ A C B) = 110) :
    deg (∠ B A C) + deg (∠ A B C) = 180 - 110 ∧ (180 : ℝ) - 110 = 70 ∧ deg (∠ B A C) = 70 / 2 ∧
      deg (∠ A B C) = 70 / 2 ∧ (70 : ℝ) / 2 = 35 := by
  obtain ⟨v, e, -⟩ := primer2_formula A B C h hk
  refine ⟨by linarith, by norm_num, by linarith, by linarith, by norm_num⟩

example := kviz5 0 1 (vrhC 35 35) one_ne_zero (e35.1) (e35.2)

/-- Pogoste napake 5 in kviz 5: pri vrhu 110° ostane za osnovnico 180° − 110° = 70°, vsak kot 70° : 2 = 35°
(ne 70°, 110° ali (360° − 110°) : 2 = 125°).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#napaka-deljenje
besedilo: »To je vsota obeh kotov ob osnovnici, vsak meri $35^\circ$.« -/
theorem napaka_deljenje (α : ℝ) :
    (α + α + 110 = 180 ↔ α = 35) ∧ (180 : ℝ) - 110 = 70 ∧ (70 : ℝ) / 2 = 35 ∧ ((360 : ℝ) - 110) / 2 = 125 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 1: 90°, 45°, 45° je pravokoten in enakokrak trikotnik; 90°, 60°, 30° nima enakih kotov; 60°, 60°, 60°
nima pravega kota; 90°, 90°, 0° ni trikotnik (kot 0°).
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#kviz-1
besedilo: »Pravi kot je eden, ostala dva sta enaka in skupaj merita $90^\circ$, zato vsak $45^\circ$.« -/
theorem kviz1 :
    Trikotnik 90 45 45 ∧ ((90 : ℝ) ≠ 60 ∧ (60 : ℝ) ≠ 30 ∧ (90 : ℝ) ≠ 30) ∧ (60 : ℝ) ≠ 90 ∧ ¬ Trikotnik 90 90 0 := by
  unfold Trikotnik; norm_num

/-- Kviz 4: γ' = α + β, zato pri γ' = 130°, α = 50° velja natanko β = 80°; preverba γ = 180° − 130° = 50°,
50° + 80° + 50° = 180°; napačni 50°, 180°, 130° niso β.
trditev: MAT-OS-7/vrste-trikotnikov-in-notranji-koti#kviz-4
besedilo: »$\gamma' = \alpha + \beta$, zato $\beta = 130^\circ - 50^\circ = 80^\circ$.« -/
theorem kviz4 (β : ℝ) :
    (130 = 50 + β ↔ β = 80) ∧ (180 : ℝ) - 130 = 50 ∧ (50 : ℝ) + 80 + 50 = 180 ∧ (50 : ℝ) ≠ 80 ∧
      (180 : ℝ) ≠ 80 ∧ (130 : ℝ) ≠ 80 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_7.VrsteTrikotnikovInNotranjiKoti
