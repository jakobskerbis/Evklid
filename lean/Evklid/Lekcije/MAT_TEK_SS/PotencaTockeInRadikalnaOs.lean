/-
vir: content/lessons/MAT-TEK-SS/potenca-tocke-in-radikalna-os.md
sha256: 12bdf67ba07ed2492d3b44a903c0c2cf79de1d62fa16df2f7d4ca297ed560933
Model: ravnina je ℂ (točka (x; y) je x + yi), razdalja je `dist`, krožnica je `Sphere ℂ` s središčem `s.center` in polmerom
`s.radius`. Potenca točke je Mathlibova `s.power P` = OP² − r². Sekanta skozi P s presečiščema A in B: A, B ∈ s in
P ∈ line[ℝ, A, B]; tangenta iz P z dotikališčem T: `s.IsTangentAt T line[ℝ, P, T]`. »P je zunaj« je r < OP, »v notranjosti«
OP < r. »P zunaj daljice AB« je P ∉ segment ℝ A B. »A je bližje P« je PA ≤ PB. Točka A med P in B: `Sbtw ℝ P A B`.
Enote (cm, m, km, €) so izpuščene, računa se s števili; pri obzorju so vse dolžine v metrih.
Ni v Leanu: zgodba in risbe; simulacija; besedila nalog (podatki in vprašanja); analogija s sadjem in trgovinami; napačni
korak 2 v kvizu in računa, ki sledita iz njega v besedilu vprašanja (dokazana sta v povratnih informacijah). Da je pogoj o
legi točke P pri obratih potreben, pokažeta `obrat_brez_pogoja` in `tangenta_protiprimer`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.PotencaTockeInRadikalnaOs

open Real EuclideanGeometry
open scoped Similar

/-! ## Orodja -/

/-- Kvadrat razdalje v koordinatah.
pomozno -/
theorem kv (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]

/-- Razdalja iz kvadrata razdalje.
pomozno -/
theorem razd {z w : ℂ} {d : ℝ} (h0 : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq h0]

/-- Točke premice AB so A + t(B − A).
pomozno -/
theorem premica {A B Q : ℂ} : Q ∈ line[ℝ, A, B] ↔ ∃ t : ℝ, Q = A + t • (B - A) := by
  have h : Q = (Q - A) +ᵥ A := by rw [vadd_eq_add, sub_add_cancel]
  rw [h, vadd_left_mem_affineSpan_pair, ← h]
  refine exists_congr fun t => ?_
  rw [vsub_eq_sub, eq_sub_iff_add_eq', eq_comm]

/-- Potenca točke A + t(B − A) na premici skozi točki A, B krožnice je t(t − 1)·AB².
pomozno -/
theorem potenca_t {s : Sphere ℂ} {A B : ℂ} (hA : A ∈ s) (hB : B ∈ s) (t : ℝ) :
    s.power (A + t • (B - A)) = t * (t - 1) * dist A B ^ 2 := by
  have h1 : dist A s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hA]
  have h2 : dist B s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hB]
  rw [kv] at h1 h2
  rw [Sphere.power, kv, kv]
  simp only [Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, Complex.sub_re, Complex.sub_im,
    smul_eq_mul]
  linear_combination (1 - t) * h1 + t * h2

/-- Razdalji od točke A + t(B − A) do A in B.
pomozno -/
theorem razdalji_t (A B : ℂ) (t : ℝ) : dist (A + t • (B - A)) A = |t| * dist A B ∧
    dist (A + t • (B - A)) B = |t - 1| * dist A B := by
  constructor
  · rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, dist_comm, dist_eq_norm]
  · rw [dist_eq_norm, show A + t • (B - A) - B = (t - 1) • (B - A) by module, norm_smul, Real.norm_eq_abs,
      dist_comm A B, dist_eq_norm B A]

/-- Zunanja točka P na sekanti: če je A bližje, je AB = PB − PA.
pomozno -/
theorem tetiva_zunaj {s : Sphere ℂ} {A B P : ℂ} (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hz : s.radius < dist P s.center) (h : dist P A ≤ dist P B) : dist A B = dist P B - dist P A := by
  obtain ⟨t, rfl⟩ := premica.1 hP
  have hp := (Sphere.power_pos_iff_radius_lt_dist_center (Sphere.radius_nonneg_of_mem hA)).2 hz
  rw [potenca_t hA hB] at hp
  obtain ⟨h1, h2⟩ := razdalji_t A B t
  rw [h1, h2] at h
  rw [h1, h2]
  have hd : 0 < dist A B := by
    rcases (dist_nonneg (x := A) (y := B)).lt_or_eq with h0 | h0
    · exact h0
    · rw [← h0] at hp; norm_num at hp
  have ht : 0 < t * (t - 1) := pos_of_mul_pos_left hp (by positivity)
  have hle : |t| ≤ |t - 1| := le_of_mul_le_mul_right h hd
  rw [← sq_le_sq] at hle
  have : t < 0 := by
    by_contra h0
    push Not at h0
    nlinarith
  rw [abs_of_neg this, abs_of_neg (by linarith)]
  ring

/-- Bližnje presečišče premice skozi P in središče: O + (r/OP)(P − O).
pomozno -/
noncomputable def blizu (s : Sphere ℂ) (P : ℂ) : ℂ := s.center + (s.radius / dist P s.center) • (P - s.center)

/-- Daljno presečišče premice skozi P in središče: O − (r/OP)(P − O).
pomozno -/
noncomputable def dalec (s : Sphere ℂ) (P : ℂ) : ℂ := s.center - (s.radius / dist P s.center) • (P - s.center)

/-- `blizu` in `dalec` sta res na krožnici in na premici skozi P in O; PA = OP − r, PB = OP + r za zunanjo točko P.
pomozno -/
theorem skozi_sredisce (s : Sphere ℂ) (P : ℂ) (hr : 0 ≤ s.radius) (hz : s.radius < dist P s.center) :
    blizu s P ∈ s ∧ dalec s P ∈ s ∧ blizu s P ∈ line[ℝ, s.center, P] ∧ dalec s P ∈ line[ℝ, s.center, P] ∧
      dist P (blizu s P) = dist P s.center - s.radius ∧ dist P (dalec s P) = dist P s.center + s.radius := by
  have hd : 0 < dist P s.center := lt_of_le_of_lt hr hz
  have hn : ‖P - s.center‖ = dist P s.center := (dist_eq_norm _ _).symm
  have h1 : s.radius / dist P s.center ≤ 1 := (div_le_one hd).2 hz.le
  have h0 : 0 ≤ s.radius / dist P s.center := by positivity
  refine ⟨?_, ?_, premica.2 ⟨_, rfl⟩, premica.2 ⟨-(s.radius / dist P s.center), ?_⟩, ?_, ?_⟩
  · rw [mem_sphere, blizu, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg h0, hn,
      div_mul_cancel₀ _ hd.ne']
  · rw [mem_sphere, dalec, dist_eq_norm, sub_sub_cancel_left, norm_neg, norm_smul, Real.norm_of_nonneg h0, hn,
      div_mul_cancel₀ _ hd.ne']
  · rw [dalec, neg_smul, sub_eq_add_neg]
  · rw [blizu, dist_eq_norm, show P - (s.center + (s.radius / dist P s.center) • (P - s.center)) =
      (1 - s.radius / dist P s.center) • (P - s.center) by module, norm_smul, Real.norm_of_nonneg (by linarith), hn,
      sub_mul, div_mul_cancel₀ _ hd.ne', one_mul]
  · rw [dalec, dist_eq_norm, show P - (s.center - (s.radius / dist P s.center) • (P - s.center)) =
      (1 + s.radius / dist P s.center) • (P - s.center) by module, norm_smul, Real.norm_of_nonneg (by linarith), hn,
      add_mul, div_mul_cancel₀ _ hd.ne', one_mul]

/-- Tri točke so na premici natanko tedaj, ko je ploščinska determinanta 0.
pomozno -/
theorem kolin_iff (A B C : ℂ) : Collinear ℝ {A, B, C} ↔
    (B - A).re * (C - A).im - (B - A).im * (C - A).re = 0 := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp)]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨b, hb⟩ := hv B (by simp)
    obtain ⟨c, hc⟩ := hv C (by simp)
    rw [hb, hc]
    simp only [vadd_eq_add, add_sub_cancel_right, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    ring
  · intro h
    by_cases hBA : B - A = 0
    · refine ⟨C - A, fun p hp => ?_⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨0, by simp⟩
      · exact ⟨0, by simpa using sub_eq_zero.1 hBA⟩
      · exact ⟨1, by simp⟩
    · have hn : (B - A).re ^ 2 + (B - A).im ^ 2 ≠ 0 := by
        intro h0
        apply hBA
        apply Complex.ext
        · rw [Complex.zero_re]; nlinarith [sq_nonneg (B - A).re, sq_nonneg (B - A).im]
        · rw [Complex.zero_im]; nlinarith [sq_nonneg (B - A).re, sq_nonneg (B - A).im]
      refine ⟨B - A, fun p hp => ?_⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨0, by simp⟩
      · exact ⟨1, by simp⟩
      · refine ⟨((B - A).re * (p - A).re + (B - A).im * (p - A).im) / ((B - A).re ^ 2 + (B - A).im ^ 2), ?_⟩
        rw [vadd_eq_add, ← sub_eq_iff_eq_add]
        generalize p - A = c at *
        generalize B - A = b at *
        apply Complex.ext
        · rw [Complex.smul_re, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hn]
          linear_combination (-b.im) * h
        · rw [Complex.smul_im, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hn]
          linear_combination b.re * h

/-! ## Krožnica z risbe (O = 0, r = 3, P = 5) -/

/-- Krožnica z risbe: središče 0, polmer 3.
pomozno -/
noncomputable def k₀ : Sphere ℂ := ⟨0, 3⟩

/-- Točke z risbe ležijo na krožnici.
pomozno -/
theorem k₀_tocke : (3 : ℂ) ∈ k₀ ∧ (-3 : ℂ) ∈ k₀ ∧ (⟨2.4, -1.8⟩ : ℂ) ∈ k₀ ∧ (⟨0.84, -2.88⟩ : ℂ) ∈ k₀ ∧
    (⟨1.8, 2.4⟩ : ℂ) ∈ k₀ := by
  simp only [mem_sphere, k₀]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> exact razd (by norm_num) (by norm_num)

/-- P = 5 leži na sekantah AB in CD, 0 pa na premeru AB.
pomozno -/
theorem k₀_premice : (5 : ℂ) ∈ line[ℝ, (3 : ℂ), -3] ∧ (5 : ℂ) ∈ line[ℝ, (⟨2.4, -1.8⟩ : ℂ), ⟨0.84, -2.88⟩] ∧
    (0 : ℂ) ∈ line[ℝ, (3 : ℂ), -3] := by
  refine ⟨premica.2 ⟨-1 / 3, ?_⟩, premica.2 ⟨-5 / 3, ?_⟩, premica.2 ⟨1 / 2, ?_⟩⟩ <;> apply Complex.ext <;> norm_num

/-- OP = 5, r = 3.
pomozno -/
theorem k₀_op : dist (5 : ℂ) k₀.center = 5 ∧ k₀.radius = 3 := ⟨razd (by norm_num) (by norm_num [k₀]), rfl⟩

/-- PT je tangenta.
pomozno -/
theorem k₀_tangenta : k₀.IsTangentAt ⟨1.8, 2.4⟩ line[ℝ, (5 : ℂ), ⟨1.8, 2.4⟩] := by
  rw [Sphere.isTangentAt_iff_dist_sq_eq_power k₀_tocke.2.2.2.2, Sphere.power, kv, kv]
  norm_num [k₀]

/-- Tabela, 1. vrstica: P(5; 0), A(3; 0), B(−3; 0) na krožnici s polmerom 3.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#tabela-sredisce
besedilo: »| skozi središče | $PA = 2$ | $PB = 8$ | $16$ |« -/
theorem tabela_sredisce : (3 : ℂ) ∈ k₀ ∧ (-3 : ℂ) ∈ k₀ ∧ (5 : ℂ) ∈ line[ℝ, (3 : ℂ), -3] ∧
    dist (5 : ℂ) 3 = 2 ∧ dist (5 : ℂ) (-3) = 8 ∧ dist (5 : ℂ) 3 * dist (5 : ℂ) (-3) = 16 := by
  have h1 : dist (5 : ℂ) 3 = 2 := razd (by norm_num) (by norm_num)
  have h2 : dist (5 : ℂ) (-3) = 8 := razd (by norm_num) (by norm_num)
  exact ⟨k₀_tocke.1, k₀_tocke.2.1, k₀_premice.1, h1, h2, by rw [h1, h2]; norm_num⟩

/-- Tabela, 2. vrstica: C(2,4; −1,8) in D(0,84; −2,88); približka sta na dve decimalki, produkt je natančno 16.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#tabela-posevna
besedilo: »| poševna | $PC \approx 3{,}16$ | $PD \approx 5{,}06$ | $16$ |« -/
theorem tabela_posevna : (⟨2.4, -1.8⟩ : ℂ) ∈ k₀ ∧ (⟨0.84, -2.88⟩ : ℂ) ∈ k₀ ∧
    (5 : ℂ) ∈ line[ℝ, (⟨2.4, -1.8⟩ : ℂ), ⟨0.84, -2.88⟩] ∧
    |dist (5 : ℂ) ⟨2.4, -1.8⟩ - 3.16| < 0.005 ∧ |dist (5 : ℂ) ⟨0.84, -2.88⟩ - 5.06| < 0.005 ∧
    dist (5 : ℂ) ⟨2.4, -1.8⟩ * dist (5 : ℂ) ⟨0.84, -2.88⟩ = 16 := by
  refine ⟨k₀_tocke.2.2.1, k₀_tocke.2.2.2.1, k₀_premice.2.1, ?_, ?_, ?_⟩
  · have h : dist (5 : ℂ) ⟨2.4, -1.8⟩ ^ 2 = 10 := by rw [kv]; norm_num
    have h0 : 0 ≤ dist (5 : ℂ) ⟨2.4, -1.8⟩ := dist_nonneg
    generalize dist (5 : ℂ) _ = q at h h0 ⊢
    norm_num
    rw [abs_lt]; constructor <;> nlinarith
  · have h : dist (5 : ℂ) ⟨0.84, -2.88⟩ ^ 2 = 128 / 5 := by rw [kv]; norm_num
    have h0 : 0 ≤ dist (5 : ℂ) ⟨0.84, -2.88⟩ := dist_nonneg
    generalize dist (5 : ℂ) _ = q at h h0 ⊢
    norm_num
    rw [abs_lt]; constructor <;> nlinarith
  · rw [Sphere.mul_dist_eq_abs_power k₀_premice.2.1 k₀_tocke.2.2.1 k₀_tocke.2.2.2.1, Sphere.power, k₀_op.1, k₀_op.2]
    norm_num

/-- Tabela, 3. vrstica: T(1,8; 2,4) je dotikališče tangente iz P.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#tabela-tangenta
besedilo: »| tangenta | $PT = 4$ | $PT = 4$ | $16$ |« -/
theorem tabela_tangenta : k₀.IsTangentAt ⟨1.8, 2.4⟩ line[ℝ, (5 : ℂ), ⟨1.8, 2.4⟩] ∧ dist (5 : ℂ) ⟨1.8, 2.4⟩ = 4 ∧
    dist (5 : ℂ) ⟨1.8, 2.4⟩ * dist (5 : ℂ) ⟨1.8, 2.4⟩ = 16 := by
  have h1 : dist (5 : ℂ) ⟨1.8, 2.4⟩ = 4 := razd (by norm_num) (by norm_num)
  exact ⟨k₀_tangenta, h1, by rw [h1]; norm_num⟩

/-- Premisli 1: za vsako sekanto AB skozi P(5; 0) krožnice s polmerom 3 je PA·PB = 16; če je PA = 2,5, je PB = 6,4.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#cetrta-sekanta
besedilo: »Na razdalji $6{,}4$. Produkt je za vsako premico skozi $P$ enak $16$, in $\frac{16}{2{,}5} = 6{,}4$.« -/
theorem cetrta_sekanta (A B : ℂ) (hA : A ∈ k₀) (hB : B ∈ k₀) (hP : (5 : ℂ) ∈ line[ℝ, A, B]) :
    dist (5 : ℂ) A * dist (5 : ℂ) B = 16 ∧ (16 : ℝ) / 2.5 = 6.4 ∧
      (dist (5 : ℂ) A = 2.5 → dist (5 : ℂ) B = 6.4) := by
  have h : dist (5 : ℂ) A * dist (5 : ℂ) B = 16 := by
    rw [Sphere.mul_dist_eq_abs_power hP hA hB, Sphere.power, k₀_op.1, k₀_op.2]; norm_num
  refine ⟨h, by norm_num, fun h1 => ?_⟩
  rw [h1] at h
  norm_num at h ⊢
  linarith

example := cetrta_sekanta 3 (-3) k₀_tocke.1 k₀_tocke.2.1 k₀_premice.1

/-! ## Zakaj je produkt stalen, potenca točke -/

/-- Razlaga: A in B sta presečišči premice OP s krožnico, T dotikališče tangente iz zunanje točke P.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#zakaj-stalen
besedilo: »Na premici skozi središče je $PA = OP - r$ in $PB = OP + r$, zato je $PA \cdot PB = OP^2 - r^2$, če je $P$ zunaj. Pri tangenti je polmer $OT$ pravokoten na $PT$, in Pitagorov izrek da isto: $PT^2 = OP^2 - r^2$, če je $P$ zunaj.« -/
theorem zakaj_stalen (s : Sphere ℂ) (P T : ℂ) (hr : 0 ≤ s.radius) (hz : s.radius < dist P s.center)
    (hT : s.IsTangentAt T line[ℝ, P, T]) :
    (blizu s P ∈ s ∧ dalec s P ∈ s ∧ blizu s P ∈ line[ℝ, s.center, P] ∧ dalec s P ∈ line[ℝ, s.center, P]) ∧
    dist P (blizu s P) = dist P s.center - s.radius ∧ dist P (dalec s P) = dist P s.center + s.radius ∧
    dist P (blizu s P) * dist P (dalec s P) = dist P s.center ^ 2 - s.radius ^ 2 ∧
    ∠ P T s.center = π / 2 ∧ dist P T ^ 2 = dist P s.center ^ 2 - s.radius ^ 2 := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := skozi_sredisce s P hr hz
  refine ⟨⟨h1, h2, h3, h4⟩, h5, h6, by rw [h5, h6]; ring, ?_, ?_⟩
  · exact hT.angle_eq_pi_div_two (left_mem_affineSpan_pair ℝ P T)
  · rw [← hT.power_eq_dist_sq, Sphere.power]

example := zakaj_stalen k₀ 5 ⟨1.8, 2.4⟩ (by rw [k₀_op.2]; norm_num) (by rw [k₀_op.1, k₀_op.2]; norm_num) k₀_tangenta

/-- Poševni sekanti PAB in PCD (A med P in B, C med P in D, P, A, C niso na isti premici): trikotnika PAC in PDB sta podobna.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#podobna-trikotnika
besedilo: »Kot pri $P$ imata skupen. Štirikotnik $ABDC$ je tetiven, zato je njegov zunanji kot $\angle PAC$ enak nasprotnemu notranjemu kotu $\angle BDC$. Trikotnika sta torej podobna in $\frac{PA}{PD} = \frac{PC}{PB}$, kar da $PA \cdot PB = PC \cdot PD$.« -/
theorem podobna_trikotnika (s : Sphere ℂ) (P A B C D : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (hAB : Sbtw ℝ P A B) (hCD : Sbtw ℝ P C D) (hn : ¬ Collinear ℝ {P, A, C}) :
    ∠ A P C = ∠ D P B ∧ ∠ P A C = ∠ B D C ∧ (![P, A, C] ∼ ![P, D, B]) ∧
      dist P A / dist P D = dist P C / dist P B ∧ dist P A * dist P B = dist P C * dist P D := by
  obtain ⟨⟨t, ⟨ht0, -⟩, rfl⟩, hAP, hAB'⟩ := hAB
  obtain ⟨⟨u, ⟨hu0, hu1⟩, rfl⟩, hCP, hCD'⟩ := hCD
  have ht : 0 < t := lt_of_le_of_ne ht0 (by rintro rfl; exact hAP (by simp))
  have hu : 0 < u := lt_of_le_of_ne hu0 (by rintro rfl; exact hCP (by simp))
  have hu' : u < 1 := lt_of_le_of_ne hu1 (by rintro rfl; exact hCD' (by simp))
  have eA : AffineMap.lineMap P B t = P + t • (B - P) := by
    rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  have eC : AffineMap.lineMap P D u = P + u • (D - P) := by
    rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  rw [eA] at hA hAP hAB' hn ⊢
  rw [eC] at hC hCP hCD' hn ⊢
  have hBP : B ≠ P := by rintro rfl; simp at hAP
  have hDP : D ≠ P := by rintro rfl; simp at hCP
  have hl1 : P ∈ line[ℝ, P + t • (B - P), B] := by
    have h1t : t ≠ 1 := by rintro rfl; exact hAB' (by simp)
    refine premica.2 ⟨-t / (1 - t), ?_⟩
    have : (1 - t) ≠ 0 := sub_ne_zero.2 h1t.symm
    rw [show B - (P + t • (B - P)) = (1 - t) • (B - P) by module, smul_smul, div_mul_cancel₀ _ this]
    module
  have hl2 : P ∈ line[ℝ, P + u • (D - P), D] := by
    refine premica.2 ⟨-u / (1 - u), ?_⟩
    have : (1 - u) ≠ 0 := by linarith
    rw [show D - (P + u • (D - P)) = (1 - u) • (D - P) by module, smul_smul, div_mul_cancel₀ _ this]
    module
  have hprod : dist P (P + t • (B - P)) * dist P B = dist P (P + u • (D - P)) * dist P D := by
    rw [Sphere.mul_dist_eq_abs_power hl1 hA hB, Sphere.mul_dist_eq_abs_power hl2 hC hD]
  have hkot : ∠ (P + t • (B - P)) P (P + u • (D - P)) = ∠ D P B := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]
    rw [InnerProductGeometry.angle_smul_left_of_pos _ _ ht, InnerProductGeometry.angle_smul_right_of_pos _ _ hu,
      InnerProductGeometry.angle_comm]
  have hn1 : ¬ Collinear ℝ {P + t • (B - P), P, P + u • (D - P)} := by rwa [Set.insert_comm]
  have hn2 : ¬ Collinear ℝ {D, P, B} := by
    rw [Set.insert_comm, kolin_iff]
    rw [kolin_iff] at hn
    simp only [add_sub_cancel_left, Complex.smul_re, Complex.smul_im, smul_eq_mul] at hn
    intro h
    exact hn (by linear_combination (-(t * u)) * h)
  have hs := similar_of_side_angle_side hn1 hn2 hkot (by
    rw [dist_comm _ P, dist_comm D P]; exact hprod)
  have hall := hs.angle_eq_all
  have hPB : 0 < dist P B := dist_pos.2 hBP.symm
  have hPD : 0 < dist P D := dist_pos.2 hDP.symm
  refine ⟨hkot, ?_, hs.comm_left, ?_, hprod⟩
  · rw [EuclideanGeometry.angle_comm P, hall.2.2]
    simp only [EuclideanGeometry.angle, vsub_eq_sub]
    rw [show P + u • (D - P) - D = (1 - u) • (P - D) by module,
      InnerProductGeometry.angle_smul_right_of_pos _ _ (by linarith)]
  · rw [div_eq_div_iff hPD.ne' hPB.ne', hprod]

/-- A = 3 je med P = 5 in B = −3, C med P in D na poševni sekanti z risbe; P, A, C niso na premici.
pomozno -/
theorem k₀_vmes : Sbtw ℝ (5 : ℂ) 3 (-3) ∧ Sbtw ℝ (5 : ℂ) ⟨2.4, -1.8⟩ ⟨0.84, -2.88⟩ ∧
    ¬ Collinear ℝ {(5 : ℂ), 3, ⟨2.4, -1.8⟩} := by
  refine ⟨⟨⟨1 / 4, by norm_num, ?_⟩, ?_, ?_⟩, ⟨⟨5 / 8, by norm_num, ?_⟩, ?_, ?_⟩, ?_⟩
  · rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num
  · norm_num
  · norm_num
  · rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num
  · intro h; have := congrArg Complex.re h; norm_num at this
  · intro h; have := congrArg Complex.re h; norm_num at this
  · rw [kolin_iff]; norm_num

example := podobna_trikotnika k₀ 5 3 (-3) ⟨2.4, -1.8⟩ ⟨0.84, -2.88⟩ k₀_tocke.1 k₀_tocke.2.1 k₀_tocke.2.2.1
  k₀_tocke.2.2.2.1 k₀_vmes.1 k₀_vmes.2.1 k₀_vmes.2.2

/-- Potenca točke: p(P) = OP² − r² je za zunanjo točko isto število kot produkt PA·PB na vsaki sekanti skozi P.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#potenca
besedilo: »$$p(P) = OP^2 - r^2$$« -/
theorem potenca (s : Sphere ℂ) (P A B : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hz : s.radius < dist P s.center) :
    s.power P = dist P s.center ^ 2 - s.radius ^ 2 ∧ dist P A * dist P B = s.power P :=
  ⟨rfl, Sphere.mul_dist_eq_power_of_radius_le_dist_center (Sphere.radius_nonneg_of_mem hA) hP hA hB hz.le⟩

example := potenca k₀ 5 3 (-3) k₀_tocke.1 k₀_tocke.2.1 k₀_premice.1 (by rw [k₀_op.1, k₀_op.2]; norm_num)

/-- Razlaga, predznak potence: zunaj pozitivna in enaka PA·PB (sekanta) ter PT² (tangenta), na krožnici 0, v notranjosti
negativna, tam je PA·PB = r² − OP². (Točki A, B ∈ s z P ∈ AB opišeta vsako sekanto oziroma tetivo skozi P.)
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#predznak
besedilo: »Zunaj krožnice je pozitivna in enaka $PA \cdot PB$ za vsako sekanto ter $PT^2$ za tangento. Na krožnici je $0$. V notranjosti je negativna. Tam se tetive skozi $P$ sekajo in za vsako velja $PA \cdot PB = r^2 - OP^2$, če je $P$ v notranjosti (izrek o sekajočih se tetivah).« -/
theorem predznak (s : Sphere ℂ) (hr : 0 ≤ s.radius) :
    (∀ P, s.radius < dist P s.center → 0 < s.power P ∧
      (∀ A ∈ s, ∀ B ∈ s, P ∈ line[ℝ, A, B] → dist P A * dist P B = s.power P) ∧
      ∀ T, s.IsTangentAt T line[ℝ, P, T] → dist P T ^ 2 = s.power P) ∧
    (∀ P ∈ s, s.power P = 0) ∧
    (∀ P, dist P s.center < s.radius → s.power P < 0 ∧
      ∀ A ∈ s, ∀ B ∈ s, P ∈ line[ℝ, A, B] → dist P A * dist P B = s.radius ^ 2 - dist P s.center ^ 2) := by
  refine ⟨fun P h => ⟨(Sphere.power_pos_iff_radius_lt_dist_center hr).2 h, fun A hA B hB hP =>
    Sphere.mul_dist_eq_power_of_radius_le_dist_center hr hP hA hB h.le, fun T hT => hT.power_eq_dist_sq.symm⟩,
    fun P hP => (Sphere.power_eq_zero_iff_mem_sphere hr).2 hP,
    fun P h => ⟨(Sphere.power_neg_iff_dist_center_lt_radius hr).2 h, fun A hA B hB hP => ?_⟩⟩
  rw [Sphere.mul_dist_eq_neg_power_of_dist_center_le_radius hr hP hA hB h.le, Sphere.power]
  ring

example := predznak k₀ (by rw [k₀_op.2]; norm_num)

/-! ## Obrat -/

/-- P na premici AB, A ≠ P: B − P = k(A − P); zunaj daljice je k > 0, na daljici k ≤ 0.
pomozno -/
theorem lega {A B P : ℂ} (hP : P ∈ line[ℝ, A, B]) (hA : A ≠ P) :
    ∃ k : ℝ, B - P = k • (A - P) ∧ (P ∉ segment ℝ A B → 0 < k) ∧ (P ∈ segment ℝ A B → k ≤ 0) := by
  obtain ⟨t, rfl⟩ := premica.1 hP
  have ht : t ≠ 0 := by rintro rfl; simp at hA
  have hBA : B - A ≠ 0 := by intro h; rw [h] at hA; simp at hA
  refine ⟨(t - 1) / t, ?_, ?_, ?_⟩
  · rw [show A - (A + t • (B - A)) = (-t) • (B - A) by module, smul_smul,
      show (t - 1) / t * -t = 1 - t by field_simp; ring]
    module
  · intro h
    rw [segment_eq_image'] at h
    have h' : ¬ (0 ≤ t ∧ t ≤ 1) := fun h0 => h ⟨t, h0, rfl⟩
    rcases lt_or_ge t 0 with h0 | h0
    · exact div_pos_of_neg_of_neg (by linarith) h0
    · have : 1 < t := by
        by_contra h1
        exact h' ⟨h0, not_lt.1 h1⟩
      exact div_pos (by linarith) (by linarith)
  · intro h
    rw [segment_eq_image'] at h
    obtain ⟨u, ⟨hu0, hu1⟩, hu⟩ := h
    have : u = t := by
      have h2 : (u - t) • (B - A) = 0 := by
        have h3 : A + u • (B - A) = A + t • (B - A) := hu
        rw [sub_smul, sub_eq_zero]; exact add_left_cancel h3
      rcases smul_eq_zero.1 h2 with h3 | h3
      · linarith
      · exact absurd h3 hBA
    subst this
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) hu0

/-- Sistem dveh linearnih enačb za središče ima pri neničelni determinanti rešitev.
pomozno -/
theorem sredisce_obrat (a₁ a₂ c₁ c₂ α β : ℝ) (h : a₁ * c₂ - a₂ * c₁ ≠ 0) :
    ∃ o₁ o₂ : ℝ, 2 * (a₁ * o₁ + a₂ * o₂) = α ∧ 2 * (c₁ * o₁ + c₂ * o₂) = β := by
  generalize hd : a₁ * c₂ - a₂ * c₁ = d at h
  refine ⟨(α * c₂ - β * a₂) / (2 * d), (β * a₁ - α * c₁) / (2 * d), ?_, ?_⟩ <;> field_simp <;> rw [← hd] <;> ring

example := sredisce_obrat 1 2 3 4 5 6 (by norm_num)

/-- Obrat izreka: premici AB in CD se sekata v P (različni premici: P, A, C niso kolinearne), P je zunaj obeh daljic ali na
obeh; iz PA·PB = PC·PD sledi, da so A, B, C, D na isti krožnici.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#obrat
besedilo: »Premici $AB$ in $CD$ naj se sekata v $P$, ki leži bodisi zunaj obeh daljic $AB$ in $CD$ bodisi znotraj obeh. Če je $PA \cdot PB = PC \cdot PD$, točke $A$, $B$, $C$, $D$ ležijo na isti krožnici.« -/
theorem obrat (A B C D P : ℂ) (hAB : P ∈ line[ℝ, A, B]) (hCD : P ∈ line[ℝ, C, D]) (hn : ¬ Collinear ℝ {P, A, C})
    (hl : (P ∉ segment ℝ A B ∧ P ∉ segment ℝ C D) ∨ (P ∈ segment ℝ A B ∧ P ∈ segment ℝ C D))
    (h : dist P A * dist P B = dist P C * dist P D) : Cospherical ({A, B, C, D} : Set ℂ) := by
  rw [kolin_iff] at hn
  have hA : A ≠ P := by rintro rfl; simp at hn
  have hC : C ≠ P := by rintro rfl; simp at hn
  obtain ⟨k, hk, hk1, hk2⟩ := lega hAB hA
  obtain ⟨m, hm, hm1, hm2⟩ := lega hCD hC
  have dB : dist P B = |k| * dist P A := by
    rw [dist_comm P B, dist_eq_norm, hk, norm_smul, Real.norm_eq_abs, dist_comm P A, dist_eq_norm A P]
  have dD : dist P D = |m| * dist P C := by
    rw [dist_comm P D, dist_eq_norm, hm, norm_smul, Real.norm_eq_abs, dist_comm P C, dist_eq_norm C P]
  have key : k * dist P A ^ 2 = m * dist P C ^ 2 := by
    rw [dB, dD] at h
    rcases hl with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [abs_of_pos (hk1 h1), abs_of_pos (hm1 h2)] at h
      linear_combination h
    · rw [abs_of_nonpos (hk2 h1), abs_of_nonpos (hm2 h2)] at h
      linear_combination -h
  rw [dist_comm, dist_comm P C, kv, kv] at key
  have eB : B = P + k • (A - P) := by rw [← hk]; ring
  have eD : D = P + m • (C - P) := by rw [← hm]; ring
  rw [eB, eD]
  simp only [Complex.sub_re, Complex.sub_im] at hn
  obtain ⟨o₁, o₂, e1, e2⟩ := sredisce_obrat (A.re - P.re) (A.im - P.im) (C.re - P.re) (C.im - P.im)
    ((1 + k) * ((A.re - P.re) ^ 2 + (A.im - P.im) ^ 2)) ((1 + m) * ((C.re - P.re) ^ 2 + (C.im - P.im) ^ 2))
    (fun h0 => hn (by linear_combination h0))
  refine ⟨⟨P.re + o₁, P.im + o₂⟩, √(o₁ ^ 2 + o₂ ^ 2 - k * ((A.re - P.re) ^ 2 + (A.im - P.im) ^ 2)), fun p hp => ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> rw [Complex.dist_eq_re_im] <;> congr 1 <;>
    simp only [Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, Complex.sub_re, Complex.sub_im,
      smul_eq_mul]
  · linear_combination -e1
  · linear_combination (-k) * e1
  · linear_combination key - e2
  · linear_combination (-m) * e2 + key

example := obrat 3 (-3) ⟨2.4, -1.8⟩ ⟨0.84, -2.88⟩ 5 k₀_premice.1 k₀_premice.2.1 k₀_vmes.2.2
  (Or.inl ⟨by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.re h; norm_num at this; linarith, by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.re h; norm_num at this; linarith⟩)
  (by rw [tabela_sredisce.2.2.2.2.2, tabela_posevna.2.2.2.2.2])

/-- Povzetek obrata: premici AB in CD se sekata v P (različni premici), P je zunaj obeh daljic ali na obeh; iz PA·PB = PC·PD sledi, da
so A, B, C, D na isti krožnici.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#povzetek-obrat
besedilo: »- Obrat: če se premici $AB$ in $CD$ sekata v $P$ (zunaj obeh daljic ali znotraj obeh), iz $PA \cdot PB = PC \cdot PD$ sledi, da $A$, $B$, $C$, $D$ ležijo na krožnici.« -/
theorem povzetek_obrat (A B C D P : ℂ) (hAB : P ∈ line[ℝ, A, B]) (hCD : P ∈ line[ℝ, C, D]) (hn : ¬ Collinear ℝ {P, A, C})
    (hl : (P ∉ segment ℝ A B ∧ P ∉ segment ℝ C D) ∨ (P ∈ segment ℝ A B ∧ P ∈ segment ℝ C D))
    (h : dist P A * dist P B = dist P C * dist P D) : Cospherical ({A, B, C, D} : Set ℂ) := obrat A B C D P hAB hCD hn hl h

example := povzetek_obrat 3 (-3) ⟨2.4, -1.8⟩ ⟨0.84, -2.88⟩ 5 k₀_premice.1 k₀_premice.2.1 k₀_vmes.2.2
  (Or.inl ⟨by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.re h; norm_num at this; linarith, by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.re h; norm_num at this; linarith⟩)
  (by rw [tabela_sredisce.2.2.2.2.2, tabela_posevna.2.2.2.2.2])

/-- Obrat za tangento: A, B, T so na krožnici s, P na premici AB zunaj daljice AB in PT² = PA·PB; tedaj se s dotika premice PT v T.
Pogoj, da T ni na premici AB, v lekciji zagotovi, da krožnica skozi A, B in T obstaja; tu je s dana.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#obrat-tangenta
besedilo: »Podobno: če $P$ leži na premici $AB$ zunaj daljice $AB$, $T$ ni na tej premici in je $PT^2 = PA \cdot PB$, se krožnica skozi $A$, $B$ in $T$ dotika premice $PT$.« -/
theorem obrat_tangenta (s : Sphere ℂ) (A B T P : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hT : T ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hz : P ∉ segment ℝ A B) (h : dist P T ^ 2 = dist P A * dist P B) : s.IsTangentAt T line[ℝ, P, T] := by
  rw [Sphere.isTangentAt_iff_dist_sq_eq_power hT, h, Sphere.mul_dist_eq_abs_power hP hA hB]
  apply abs_of_nonneg
  obtain ⟨t, rfl⟩ := premica.1 hP
  rw [segment_eq_image'] at hz
  have h' : ¬ (0 ≤ t ∧ t ≤ 1) := fun h0 => hz ⟨t, h0, rfl⟩
  rw [potenca_t hA hB]
  have : 0 ≤ t * (t - 1) := by
    rcases lt_or_ge t 0 with h0 | h0
    · nlinarith
    · have : 1 < t := by
        by_contra h1
        exact h' ⟨h0, not_lt.1 h1⟩
      nlinarith
  positivity

example := obrat_tangenta k₀ 3 (-3) ⟨1.8, 2.4⟩ 5 k₀_tocke.1 k₀_tocke.2.1 k₀_tocke.2.2.2.2 k₀_premice.1 (by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.re h; norm_num at this; linarith)
  (by rw [tabela_sredisce.2.2.2.2.2, tabela_tangenta.2.1]; norm_num)

/-- Brez pogoja o legi obrat ne velja: P = 0, A = 1, B = 4 (P zunaj daljice AB), C = i, D = −4i (P na daljici CD);
PA·PB = 4 = PC·PD, a A, B, C, D niso na isti krožnici.
pomozno -/
theorem obrat_brez_pogoja : dist (0 : ℂ) 1 * dist (0 : ℂ) 4 = dist (0 : ℂ) ⟨0, 1⟩ * dist (0 : ℂ) ⟨0, -4⟩ ∧
    ¬ Cospherical ({1, 4, ⟨0, 1⟩, ⟨0, -4⟩} : Set ℂ) := by
  have h1 : dist (0 : ℂ) 1 = 1 := razd (by norm_num) (by norm_num)
  have h2 : dist (0 : ℂ) 4 = 4 := razd (by norm_num) (by norm_num)
  have h3 : dist (0 : ℂ) ⟨0, 1⟩ = 1 := razd (by norm_num) (by norm_num)
  have h4 : dist (0 : ℂ) ⟨0, -4⟩ = 4 := razd (by norm_num) (by norm_num)
  refine ⟨by rw [h1, h2, h3, h4], ?_⟩
  rintro ⟨c, r, h⟩
  have e1 := kv 1 c
  have e2 := kv 4 c
  have e3 := kv ⟨0, 1⟩ c
  have e4 := kv ⟨0, -4⟩ c
  rw [h _ (by simp)] at e1 e2 e3 e4
  norm_num at e1 e2 e3 e4
  nlinarith

/-- Brez pogoja o legi obrat za tangento ne velja: P = 0 med A = 1 in B = −4, T = 2i; PT² = 4 = PA·PB, a nobena krožnica skozi
A in B se premice PT ne dotika v T.
pomozno -/
theorem tangenta_protiprimer : dist (0:ℂ) ⟨0,2⟩ ^ 2 = dist (0:ℂ) 1 * dist (0:ℂ) (-4) ∧
    ∀ s : Sphere ℂ, (1:ℂ) ∈ s → (-4:ℂ) ∈ s → ¬ s.IsTangentAt ⟨0,2⟩ line[ℝ, (0:ℂ), ⟨0,2⟩] := by
  have h1 : dist (0:ℂ) 1 = 1 := razd (by norm_num) (by norm_num)
  have h2 : dist (0:ℂ) (-4) = 4 := razd (by norm_num) (by norm_num)
  have h3 : dist (0:ℂ) ⟨0,2⟩ = 2 := razd (by norm_num) (by norm_num)
  refine ⟨by rw [h1,h2,h3]; norm_num, fun s ha hb ht => ?_⟩
  have h := ht.power_eq_dist_sq
  have hl : (0:ℂ) ∈ line[ℝ, (1:ℂ), -4] := premica.2 ⟨1/5, by apply Complex.ext <;> norm_num⟩
  obtain ⟨t, ht'⟩ : ∃ t : ℝ, t = 1/5 := ⟨_, rfl⟩
  have e : (0:ℂ) = 1 + (1/5:ℝ) • ((-4:ℂ) - 1) := by apply Complex.ext <;> norm_num
  have h4 := potenca_t ha hb (1/5)
  rw [← e, h] at h4
  have : 0 ≤ dist (0:ℂ) ⟨0,2⟩ ^ 2 := by positivity
  rw [h3] at h4
  nlinarith [sq_nonneg (dist (1:ℂ) (-4))]

/-! ## Radikalna os -/

/-- Krožnici skozi A in B: A in B imata na obe potenco 0, vsaka točka M premice AB zunaj daljice pa na obe potenco MA·MB.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#os-skozi-presecisci
besedilo: »Če se krožnici sekata v $A$ in $B$, sta to gotovo $A$ in $B$, saj imata na obe potenco $0$. Tudi vsaka točka $M$ na premici $AB$ zunaj daljice ustreza: na obe krožnici ima potenco $MA \cdot MB$.« -/
theorem os_skozi_presecisci (s₁ s₂ : Sphere ℂ) (A B M : ℂ) (hA₁ : A ∈ s₁) (hA₂ : A ∈ s₂) (hB₁ : B ∈ s₁) (hB₂ : B ∈ s₂)
    (hM : M ∈ line[ℝ, A, B]) (hz : M ∉ segment ℝ A B) :
    (s₁.power A = 0 ∧ s₂.power A = 0 ∧ s₁.power B = 0 ∧ s₂.power B = 0) ∧
      s₁.power M = dist M A * dist M B ∧ s₂.power M = dist M A * dist M B := by
  have hn : ∀ s : Sphere ℂ, ∀ X ∈ s, s.power X = 0 := fun s X hX =>
    (Sphere.power_eq_zero_iff_mem_sphere (Sphere.radius_nonneg_of_mem hX)).2 hX
  refine ⟨⟨hn _ _ hA₁, hn _ _ hA₂, hn _ _ hB₁, hn _ _ hB₂⟩, ?_⟩
  obtain ⟨t, rfl⟩ := premica.1 hM
  rw [segment_eq_image'] at hz
  have h' : ¬ (0 ≤ t ∧ t ≤ 1) := fun h0 => hz ⟨t, h0, rfl⟩
  have ht : 0 ≤ t * (t - 1) := by
    rcases lt_or_ge t 0 with h0 | h0
    · nlinarith
    · have : 1 < t := by
        by_contra h1
        exact h' ⟨h0, not_lt.1 h1⟩
      nlinarith
  rw [potenca_t hA₁ hB₁, potenca_t hA₂ hB₂, (razdalji_t A B t).1, (razdalji_t A B t).2,
    show |t| * dist A B * (|t - 1| * dist A B) = |t| * |t - 1| * dist A B ^ 2 by ring, ← abs_mul, abs_of_nonneg ht]
  exact ⟨rfl, rfl⟩

/-- Krožnici s polmerom 7,25 in središčema (∓5; 7,25) se sekata v 2i in 12,5i.
pomozno -/
theorem par : (⟨0, 2⟩ : ℂ) ∈ (⟨⟨-5, 7.25⟩, 7.25⟩ : Sphere ℂ) ∧ (⟨0, 12.5⟩ : ℂ) ∈ (⟨⟨-5, 7.25⟩, 7.25⟩ : Sphere ℂ) ∧
    (⟨0, 2⟩ : ℂ) ∈ (⟨⟨5, 7.25⟩, 7.25⟩ : Sphere ℂ) ∧ (⟨0, 12.5⟩ : ℂ) ∈ (⟨⟨5, 7.25⟩, 7.25⟩ : Sphere ℂ) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> exact razd (by norm_num) (by norm_num)

example := os_skozi_presecisci ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨⟨5, 7.25⟩, 7.25⟩ ⟨0, 2⟩ ⟨0, 12.5⟩ 0 par.1
  par.2.2.1 par.2.1 par.2.2.2
  (premica.2 ⟨-4 / 21, by apply Complex.ext <;> norm_num⟩) (by
    rw [segment_eq_image']; rintro ⟨t, ⟨h0, h1⟩, h⟩
    have := congrArg Complex.im h; norm_num at this; linarith)

/-- Potenca točke (x; y) na krožnico s središčem (a; b) in polmerom r.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#potenca-koordinate
besedilo: »Potenca točke $(x; y)$ na krožnico s središčem $(a; b)$ in polmerom $r$: $(x - a)^2 + (y - b)^2 - r^2$« -/
theorem potenca_koordinate (x y a b r : ℝ) :
    (⟨⟨a, b⟩, r⟩ : Sphere ℂ).power ⟨x, y⟩ = (x - a) ^ 2 + (y - b) ^ 2 - r ^ 2 := by
  rw [Sphere.power, kv]

/-- Enaka potenca na krožnici s središčema (0; 0) in (d; 0) ↔ zapisana enačba ↔ 2dx = d² + r₁² − r₂².
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#enacba-osi
besedilo: »Točka $(x; y)$ ima enako potenco, če velja enačba $x^2 + y^2 - r_1^2 = (x - d)^2 + y^2 - r_2^2$. Člena $x^2$ in $y^2$ se odštejeta, ostane $2dx = d^2 + r_1^2 - r_2^2$« -/
theorem enacba_osi (x y d r₁ r₂ : ℝ) :
    ((⟨⟨0, 0⟩, r₁⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨d, 0⟩, r₂⟩ : Sphere ℂ).power ⟨x, y⟩ ↔
      x ^ 2 + y ^ 2 - r₁ ^ 2 = (x - d) ^ 2 + y ^ 2 - r₂ ^ 2) ∧
    (x ^ 2 + y ^ 2 - r₁ ^ 2 = (x - d) ^ 2 + y ^ 2 - r₂ ^ 2 ↔ 2 * d * x = d ^ 2 + r₁ ^ 2 - r₂ ^ 2) := by
  rw [potenca_koordinate, potenca_koordinate, sub_zero, sub_zero]
  exact ⟨Iff.rfl, by constructor <;> intro h <;> linarith⟩

/-- Radikalna os krožnic s središčema (0; 0) in (d; 0), d ≠ 0.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#os
besedilo: »$$x = \frac{d^2 + r_1^2 - r_2^2}{2d}$$« -/
theorem os (x y d r₁ r₂ : ℝ) (hd : d ≠ 0) :
    (⟨⟨0, 0⟩, r₁⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨d, 0⟩, r₂⟩ : Sphere ℂ).power ⟨x, y⟩ ↔
      x = (d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) := by
  rw [(enacba_osi x y d r₁ r₂).1, (enacba_osi x y d r₁ r₂).2, eq_div_iff (by simpa using hd), mul_comm]

example := os 7 0 12 5 1 (by norm_num)

/-- Krožnici z različnima središčema, ki se sekata v A ≠ B: točke z enako potenco so natanko točke premice AB.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#os-je-premica-ab
besedilo: »1. Premica $AB$ je radikalna os obeh krožnic, ker gre skozi presečišči.« -/
theorem os_je_premica_AB (s₁ s₂ : Sphere ℂ) (A B Q : ℂ) (h : s₁.center ≠ s₂.center) (hAB : A ≠ B)
    (hA₁ : A ∈ s₁) (hA₂ : A ∈ s₂) (hB₁ : B ∈ s₁) (hB₂ : B ∈ s₂) :
    s₁.power Q = s₂.power Q ↔ Q ∈ line[ℝ, A, B] := by
  constructor
  · intro hQ
    have hz : ∀ s : Sphere ℂ, ∀ X ∈ s, s.power X = 0 := fun s X hX =>
      (Sphere.power_eq_zero_iff_mem_sphere (Sphere.radius_nonneg_of_mem hX)).2 hX
    have a := hz _ _ hA₁
    have a' := hz _ _ hA₂
    have b := hz _ _ hB₁
    have b' := hz _ _ hB₂
    have hc : Collinear ℝ {A, B, Q} := by
      rw [kolin_iff]
      simp only [Sphere.power, kv] at a a' b b' hQ
      set u := s₂.center.re - s₁.center.re with hu
      set v := s₂.center.im - s₁.center.im with hv
      have k1 : (B - A).re * u + (B - A).im * v = 0 := by
        rw [hu, hv, Complex.sub_re, Complex.sub_im]; linear_combination (1/2) * (b - b' - a + a')
      have k2 : (Q - A).re * u + (Q - A).im * v = 0 := by
        rw [hu, hv, Complex.sub_re, Complex.sub_im]; linear_combination (1/2) * (hQ - a + a')
      have hN : u ≠ 0 ∨ v ≠ 0 := by
        by_contra h0
        push Not at h0
        exact h (Complex.ext (by linarith [h0.1]) (by linarith [h0.2]))
      rcases hN with h0 | h0
      · apply mul_left_cancel₀ h0; linear_combination (Q - A).im * k1 - (B - A).im * k2
      · apply mul_left_cancel₀ h0; linear_combination (B - A).re * k2 - (Q - A).re * k1
    exact hc.mem_affineSpan_of_mem_of_ne (by simp) (by simp) (by simp) hAB
  · intro hQ
    obtain ⟨t, rfl⟩ := premica.1 hQ
    rw [potenca_t hA₁ hB₁, potenca_t hA₂ hB₂]

example := os_je_premica_AB ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨⟨5, 7.25⟩, 7.25⟩ ⟨0, 2⟩ ⟨0, 12.5⟩ 0
  (by intro h; have := congrArg Complex.re h; norm_num at this) (by intro h; have := congrArg Complex.im h; norm_num at this)
  par.1 par.2.2.1 par.2.1 par.2.2.2

/-- Za poljubni krožnici z različnima središčema: množica točk z enako potenco je premica, pravokotna na O₁O₂ (skozi neko točko
premice O₁O₂); tangenti iz iste točke osi sta enako dolgi.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#os-pravokotna
besedilo: »To je premica, pravokotna na $O_1O_2$. Imenujemo jo **radikalna os** krožnic. Iz vsake njene točke zunaj krožnic sta tangenti na obe krožnici enako dolgi.« -/
theorem os_pravokotna (s₁ s₂ : Sphere ℂ) (h : s₁.center ≠ s₂.center) :
    (∃ Q₀ ∈ line[ℝ, s₁.center, s₂.center], ∀ Q : ℂ, s₁.power Q = s₂.power Q ↔
      inner ℝ (Q - Q₀) (s₂.center - s₁.center) = 0) ∧
    ∀ Q T₁ T₂ : ℂ, s₁.power Q = s₂.power Q → s₁.IsTangentAt T₁ line[ℝ, Q, T₁] → s₂.IsTangentAt T₂ line[ℝ, Q, T₂] →
      dist Q T₁ = dist Q T₂ := by
  constructor
  · set w := s₂.center - s₁.center with hw
    have hN : w.re ^ 2 + w.im ^ 2 ≠ 0 := by
      intro h0
      apply h
      have h1 : w = 0 := by
        apply Complex.ext
        · rw [Complex.zero_re]; nlinarith [sq_nonneg w.re, sq_nonneg w.im]
        · rw [Complex.zero_im]; nlinarith [sq_nonneg w.re, sq_nonneg w.im]
      exact (sub_eq_zero.1 h1).symm
    have hc : s₂.center = s₁.center + w := by rw [hw]; ring
    set τ := (w.re ^ 2 + w.im ^ 2 + s₁.radius ^ 2 - s₂.radius ^ 2) / (2 * (w.re ^ 2 + w.im ^ 2)) with hτ
    have hτ' : 2 * τ * (w.re ^ 2 + w.im ^ 2) = w.re ^ 2 + w.im ^ 2 + s₁.radius ^ 2 - s₂.radius ^ 2 := by
      rw [hτ]; field_simp
    refine ⟨s₁.center + τ • w, premica.2 ⟨τ, rfl⟩, fun Q => ?_⟩
    rw [Sphere.power, Sphere.power, kv, kv, hc, Complex.inner]
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.add_re, Complex.add_im, Complex.smul_re,
      Complex.smul_im, Complex.sub_re, Complex.sub_im, smul_eq_mul]
    constructor <;> intro h1
    · linear_combination (1 / 2) * h1 - (1 / 2) * hτ'
    · linear_combination 2 * h1 + hτ'
  · intro Q T₁ T₂ hQ h₁ h₂
    rw [h₁.power_eq_dist_sq, h₂.power_eq_dist_sq] at hQ
    exact (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 hQ

example := os_pravokotna ⟨0, 5⟩ ⟨12, 1⟩ (by norm_num)

/-- Premisli 2: os je od razpolovišča d/2 premaknjena za (r₁² − r₂²)/(2d); premik je pozitiven (proti O₂, os bližje O₂ kot O₁)
natanko pri r₁ > r₂, simetrala pa je natanko pri enakih polmerih.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#premik-osi
besedilo: »Bližje manjši. Razpolovišče je pri $\frac{d}{2}$, os pa je od njega premaknjena za $\frac{r_1^2 - r_2^2}{2d}$. Pri $r_1 > r_2$ je ta premik pozitiven, torej proti $O_2$. Simetrala $O_1O_2$ je le pri enakih polmerih.« -/
theorem premik_osi (d r₁ r₂ : ℝ) (hd : 0 < d) (h₁ : 0 ≤ r₁) (h₂ : 0 ≤ r₂) :
    (d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) = d / 2 + (r₁ ^ 2 - r₂ ^ 2) / (2 * d) ∧
    (0 < (r₁ ^ 2 - r₂ ^ 2) / (2 * d) ↔ r₂ < r₁) ∧
    (|(d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) - d| < |(d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) - 0| ↔ r₂ < r₁) ∧
    ((d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) = d / 2 ↔ r₁ = r₂) := by
  have e : (d ^ 2 + r₁ ^ 2 - r₂ ^ 2) / (2 * d) = d / 2 + (r₁ ^ 2 - r₂ ^ 2) / (2 * d) := by field_simp; ring
  have e2 : 0 < (r₁ ^ 2 - r₂ ^ 2) / (2 * d) ↔ r₂ < r₁ := by
    rw [div_pos_iff_of_pos_right (by positivity), sub_pos, pow_lt_pow_iff_left₀ h₂ h₁ two_ne_zero]
  refine ⟨e, e2, ?_, ?_⟩
  · rw [← e2, e, ← sq_lt_sq]
    generalize (r₁ ^ 2 - r₂ ^ 2) / (2 * d) = q
    constructor <;> intro h <;> nlinarith
  · rw [e, add_eq_left, div_eq_zero_iff, sub_eq_zero, pow_left_inj₀ h₁ h₂ two_ne_zero]
    simp [hd.ne']

example := premik_osi 12 5 1 (by norm_num) (by norm_num) (by norm_num)

/-- Radikalno središče: za tri krožnice s središči, ki niso na isti premici, imata osi (1, 2) in (1, 3) natanko eno skupno točko;
vsaka točka obeh osi leži tudi na osi (2, 3).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#radikalno-sredisce
besedilo: »Točka, ki leži na osi prve in druge ter na osi prve in tretje krožnice, ima enako potenco na vse tri. Zato leži tudi na osi druge in tretje. Vse tri osi se torej sekajo v eni točki, **radikalnem središču**.« -/
theorem radikalno_sredisce (s₁ s₂ s₃ : Sphere ℂ) (hn : ¬ Collinear ℝ {s₁.center, s₂.center, s₃.center}) :
    (∀ Q : ℂ, s₁.power Q = s₂.power Q → s₁.power Q = s₃.power Q → s₂.power Q = s₃.power Q) ∧
    ∃! Q : ℂ, s₁.power Q = s₂.power Q ∧ s₁.power Q = s₃.power Q ∧ s₂.power Q = s₃.power Q := by
  refine ⟨fun Q h1 h2 => h1.symm.trans h2, ?_⟩
  rw [kolin_iff] at hn
  simp only [Sphere.power, kv]
  simp only [Complex.sub_re, Complex.sub_im] at hn
  generalize s₁.center = o at *
  generalize s₂.center = b at *
  generalize s₃.center = c at *
  generalize s₁.radius = r₁
  generalize s₂.radius = r₂
  generalize s₃.radius = r₃
  set Δ := (b.re - o.re) * (c.im - o.im) - (b.im - o.im) * (c.re - o.re) with hΔ
  set α := b.re ^ 2 + b.im ^ 2 - o.re ^ 2 - o.im ^ 2 + r₁ ^ 2 - r₂ ^ 2 with hα
  set β := c.re ^ 2 + c.im ^ 2 - o.re ^ 2 - o.im ^ 2 + r₁ ^ 2 - r₃ ^ 2 with hβ
  set x := (α * (c.im - o.im) - β * (b.im - o.im)) / (2 * Δ) with hx
  set y := (β * (b.re - o.re) - α * (c.re - o.re)) / (2 * Δ) with hy
  have e1 : 2 * ((b.re - o.re) * x + (b.im - o.im) * y) = α := by rw [hx, hy]; field_simp; rw [hΔ]; ring
  have e2 : 2 * ((c.re - o.re) * x + (c.im - o.im) * y) = β := by rw [hx, hy]; field_simp; rw [hΔ]; ring
  refine ⟨⟨x, y⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · linear_combination e1
  · linear_combination e2
  · linear_combination e2 - e1
  · rintro Q ⟨h1, h2, -⟩
    have f1 : 2 * ((b.re - o.re) * Q.re + (b.im - o.im) * Q.im) = α := by linear_combination h1
    have f2 : 2 * ((c.re - o.re) * Q.re + (c.im - o.im) * Q.im) = β := by linear_combination h2
    apply Complex.ext
    · refine mul_left_cancel₀ hn ?_
      linear_combination (1 / 2) * ((c.im - o.im) * (f1 - e1) - (b.im - o.im) * (f2 - e2))
    · refine mul_left_cancel₀ hn ?_
      linear_combination (1 / 2) * ((b.re - o.re) * (f2 - e2) - (c.re - o.re) * (f1 - e1))

example := radikalno_sredisce ⟨⟨0, 0⟩, 5⟩ ⟨⟨12, 0⟩, 1⟩ ⟨⟨2, 6⟩, 5⟩ (by rw [kolin_iff]; norm_num)

/-- Iz točke P zunaj krožnice obstaja tangenta z dotikališčem T.
pomozno -/
theorem tangenta_obstaja (s : Sphere ℂ) (P : ℂ) (hr : 0 ≤ s.radius) (hz : s.radius < dist P s.center) :
    ∃ T, s.IsTangentAt T line[ℝ, P, T] := by
  have hd := kv P s.center
  set x := P.re - s.center.re with hx
  set y := P.im - s.center.im with hy
  have h1 : s.radius ^ 2 < x ^ 2 + y ^ 2 := by rw [← hd]; exact pow_lt_pow_left₀ hz hr two_ne_zero
  have hD : x ^ 2 + y ^ 2 ≠ 0 := by nlinarith [sq_nonneg s.radius]
  have hq : √(x ^ 2 + y ^ 2 - s.radius ^ 2) ^ 2 = x ^ 2 + y ^ 2 - s.radius ^ 2 := Real.sq_sqrt (by linarith)
  obtain ⟨k, hk⟩ : ∃ k, k * (x ^ 2 + y ^ 2) = s.radius ^ 2 := ⟨s.radius ^ 2 / (x ^ 2 + y ^ 2), div_mul_cancel₀ _ hD⟩
  obtain ⟨m, hm⟩ : ∃ m, m * (x ^ 2 + y ^ 2) = s.radius * √(x ^ 2 + y ^ 2 - s.radius ^ 2) :=
    ⟨s.radius * √(x ^ 2 + y ^ 2 - s.radius ^ 2) / (x ^ 2 + y ^ 2), div_mul_cancel₀ _ hD⟩
  have hkm : (k ^ 2 + m ^ 2) * (x ^ 2 + y ^ 2) = s.radius ^ 2 := by
    apply mul_right_cancel₀ hD
    calc (k ^ 2 + m ^ 2) * (x ^ 2 + y ^ 2) * (x ^ 2 + y ^ 2)
        = (k * (x ^ 2 + y ^ 2)) ^ 2 + (m * (x ^ 2 + y ^ 2)) ^ 2 := by ring
      _ = _ := by rw [hk, hm, mul_pow, hq]; ring
  have hT : (⟨s.center.re + (k * x - m * y), s.center.im + (k * y + m * x)⟩ : ℂ) ∈ s := by
    refine mem_sphere.2 (razd hr ?_)
    simp only [add_sub_cancel_left]
    linear_combination hkm
  refine ⟨_, (Sphere.isTangentAt_iff_dist_sq_eq_power hT).2 ?_⟩
  rw [Sphere.power, hd, kv]
  simp only
  rw [show P.re - (s.center.re + (k * x - m * y)) = x - (k * x - m * y) by rw [hx]; ring,
    show P.im - (s.center.im + (k * y + m * x)) = y - (k * y + m * x) by rw [hy]; ring]
  linear_combination hkm - 2 * hk

/-- Povzetek: radikalne osi treh krožnic (središča niso na isti premici) imajo natanko eno skupno točko Q; tangente iz nje na vse tri
krožnice so enako dolge. Če Q leži zunaj ene krožnice, leži zunaj vseh treh in take tangente res obstajajo.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#tangente-iz-sredisca
besedilo: »- Radikalne osi treh krožnic (središča niso na isti premici) se sekajo v radikalnem središču. Če je radikalno središče zunaj krožnic, so iz njega tangente na vse tri enako dolge.« -/
theorem tangente_iz_sredisca (s₁ s₂ s₃ : Sphere ℂ) (hn : ¬ Collinear ℝ {s₁.center, s₂.center, s₃.center}) :
    ∃! Q : ℂ, (s₁.power Q = s₂.power Q ∧ s₁.power Q = s₃.power Q ∧ s₂.power Q = s₃.power Q) ∧
      (∀ T₁ T₂ T₃ : ℂ, s₁.IsTangentAt T₁ line[ℝ, Q, T₁] → s₂.IsTangentAt T₂ line[ℝ, Q, T₂] →
        s₃.IsTangentAt T₃ line[ℝ, Q, T₃] → dist Q T₁ = dist Q T₂ ∧ dist Q T₂ = dist Q T₃) ∧
      (0 ≤ s₁.radius → 0 ≤ s₂.radius → 0 ≤ s₃.radius → s₁.radius < dist Q s₁.center →
        s₂.radius < dist Q s₂.center ∧ s₃.radius < dist Q s₃.center ∧
        ∃ T₁ T₂ T₃ : ℂ, s₁.IsTangentAt T₁ line[ℝ, Q, T₁] ∧ s₂.IsTangentAt T₂ line[ℝ, Q, T₂] ∧
          s₃.IsTangentAt T₃ line[ℝ, Q, T₃]) := by
  obtain ⟨Q, hQ, hu⟩ := (radikalno_sredisce s₁ s₂ s₃ hn).2
  refine ⟨Q, ⟨hQ, fun T₁ T₂ T₃ h₁ h₂ h₃ => ?_, fun r₁ r₂ r₃ hz => ?_⟩, fun R hR => hu R hR.1⟩
  · obtain ⟨e1, -, e2⟩ := hQ
    rw [h₁.power_eq_dist_sq, h₂.power_eq_dist_sq] at e1
    rw [h₂.power_eq_dist_sq, h₃.power_eq_dist_sq] at e2
    exact ⟨(pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 e1,
      (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 e2⟩
  · have h1 := (Sphere.power_pos_iff_radius_lt_dist_center r₁).2 hz
    have h2 := (Sphere.power_pos_iff_radius_lt_dist_center r₂).1 (hQ.1 ▸ h1)
    have h3 := (Sphere.power_pos_iff_radius_lt_dist_center r₃).1 (hQ.2.1 ▸ h1)
    obtain ⟨T₁, t1⟩ := tangenta_obstaja s₁ Q r₁ hz
    obtain ⟨T₂, t2⟩ := tangenta_obstaja s₂ Q r₂ h2
    obtain ⟨T₃, t3⟩ := tangenta_obstaja s₃ Q r₃ h3
    exact ⟨h2, h3, T₁, T₂, T₃, t1, t2, t3⟩

example := tangente_iz_sredisca ⟨⟨0, 0⟩, 5⟩ ⟨⟨12, 0⟩, 1⟩ ⟨⟨2, 6⟩, 5⟩ (by rw [kolin_iff]; norm_num)

/-! ## Primer 1: Nikina plošča -/

/-- Izrek o sekajočih se tetivah AB in CD skozi M.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#sekajoci-tetivi
besedilo: »Sekajoči se tetivi: $MA \cdot MB = MC \cdot MD$« -/
theorem sekajoci_tetivi (s : Sphere ℂ) (A B C D M : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (h₁ : M ∈ line[ℝ, A, B]) (h₂ : M ∈ line[ℝ, C, D]) : dist M A * dist M B = dist M C * dist M D := by
  rw [Sphere.mul_dist_eq_abs_power h₁ hA hB, Sphere.mul_dist_eq_abs_power h₂ hC hD]

example := sekajoci_tetivi k₀ 3 (-3) ⟨2.4, -1.8⟩ ⟨0.84, -2.88⟩ 5 k₀_tocke.1 k₀_tocke.2.1 k₀_tocke.2.2.1
  k₀_tocke.2.2.2.1 k₀_premice.1 k₀_premice.2.1

/-- Korak 1: M je razpolovišče tetive AB, C in D na krožnici, CM ⊥ AB, MC = 10, M med C in D. Tedaj je središče na premici CM,
CD je premer (CD = 2r) in MD = 2r − 10.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#premer
besedilo: »1. Pravokotnica na tetivo skozi njeno razpolovišče gre skozi središče. Podaljšamo jo čez $M$ do nasprotnega roba, do točke $D$. Zato je $CD$ premer in $MD = 2r - 10$.« -/
theorem premer (s : Sphere ℂ) (A B C D M : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s) (hAB : A ≠ B)
    (hM : M = midpoint ℝ A B) (hp : inner ℝ (C - M) (B - A) = 0) (hMC : dist M C = 10) (hCD : Sbtw ℝ C M D) :
    s.center ∈ line[ℝ, M, C] ∧ dist C D = 2 * s.radius ∧ dist M D = 2 * s.radius - 10 := by
  have hr := Sphere.radius_nonneg_of_mem hA
  have mre : M.re = (A.re + B.re) / 2 := by
    rw [hM, midpoint_eq_smul_add]; simp; ring
  have mim : M.im = (A.im + B.im) / 2 := by
    rw [hM, midpoint_eq_smul_add]; simp; ring
  have a1 : dist A s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hA]
  have b1 : dist B s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hB]
  have c1 : dist C s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hC]
  have d1 : dist D s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hD]
  have m1 : dist M C ^ 2 = 10 ^ 2 := by rw [hMC]
  obtain ⟨⟨u, ⟨hu0, hu1⟩, hu⟩, hMC', hMD⟩ := hCD
  have hu : M = C + u • (D - C) := by
    rw [← hu, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  have hu0' : 0 < u := lt_of_le_of_ne hu0 (by rintro rfl; exact hMC' (by rw [hu]; simp))
  have hu1' : u < 1 := lt_of_le_of_ne hu1 (by rintro rfl; exact hMD (by rw [hu]; simp))
  obtain ⟨q, hq0, hq⟩ : ∃ q : ℝ, 0 < q ∧ D = M - q • (C - M) := by
    refine ⟨(1 - u) / u, div_pos (by linarith) hu0', ?_⟩
    have h1 : C - M = (-u) • (D - C) := by rw [hu]; module
    rw [h1, smul_smul, show (1 - u) / u * -u = -(1 - u) by field_simp, hu]
    module
  rw [kv] at a1 b1 c1 m1
  have w0 : (B.re - A.re) ^ 2 + (B.im - A.im) ^ 2 ≠ 0 := by
    rw [← kv]; exact pow_ne_zero 2 (dist_ne_zero.2 hAB.symm)
  have hp' : (C.re - M.re) * (B.re - A.re) + (C.im - M.im) * (B.im - A.im) = 0 := by
    rw [Complex.inner] at hp
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.sub_re, Complex.sub_im] at hp
    linear_combination hp
  have ho : (s.center.re - M.re) * (B.re - A.re) + (s.center.im - M.im) * (B.im - A.im) = 0 := by
    rw [mre, mim]; linear_combination (1 / 2) * (a1 - b1)
  have hdet : (s.center.re - M.re) * (C.im - M.im) = (s.center.im - M.im) * (C.re - M.re) := by
    apply mul_left_cancel₀ w0
    linear_combination ((C.im - M.im) * (B.re - A.re) - (C.re - M.re) * (B.im - A.im)) * ho +
      ((s.center.im - M.im) * (B.re - A.re) - (s.center.re - M.re) * (B.im - A.im)) * (-hp')
  set t := ((s.center.re - M.re) * (C.re - M.re) + (s.center.im - M.im) * (C.im - M.im)) / 100 with ht
  have o1 : s.center.re = M.re + t * (C.re - M.re) := by
    rw [ht]; linear_combination (-(s.center.re - M.re) / 100) * m1 + (-(C.im - M.im) / 100) * (-hdet)
  have o2 : s.center.im = M.im + t * (C.im - M.im) := by
    rw [ht]; linear_combination (-(s.center.im - M.im) / 100) * m1 + (-(C.re - M.re) / 100) * hdet
  rw [kv, hq] at d1
  simp only [Complex.smul_re, Complex.smul_im, Complex.sub_re, Complex.sub_im, smul_eq_mul] at d1
  rw [o1, o2] at c1 d1
  have c2 : (1 - t) ^ 2 * 100 = s.radius ^ 2 := by linear_combination c1 - (1 - t) ^ 2 * m1
  have d2 : (q + t) ^ 2 * 100 = s.radius ^ 2 := by linear_combination d1 - (q + t) ^ 2 * m1
  have h3 : (1 - q - 2 * t) * (1 + q) = 0 := by linear_combination (c2 - d2) / 100
  have h4 : 1 - q - 2 * t = 0 := by
    rcases mul_eq_zero.1 h3 with h | h
    · exact h
    · linarith
  have h5 : s.radius = 5 * (1 + q) := by
    refine (pow_left_inj₀ hr (by linarith) two_ne_zero).1 ?_
    rw [← c2]
    have : t = (1 - q) / 2 := by linarith
    rw [this]; ring
  have hn : ‖C - M‖ = 10 := by rw [← dist_eq_norm, dist_comm, hMC]
  refine ⟨premica.2 ⟨t, Complex.ext ?_ ?_⟩, ?_, ?_⟩
  · simpa using o1
  · simpa using o2
  · rw [dist_eq_norm, hq, show C - (M - q • (C - M)) = (1 + q) • (C - M) by module, norm_smul, hn,
      Real.norm_of_nonneg (by linarith), h5]
    ring
  · rw [dist_eq_norm, hq, sub_sub_cancel, norm_smul, hn, Real.norm_of_nonneg hq0.le, h5]
    ring

example := premer ⟨0, 85⟩ ⟨-40, 75⟩ ⟨40, 75⟩ ⟨0, 85⟩ ⟨0, -85⟩ ⟨0, 75⟩ (razd (by norm_num) (by norm_num))
  (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num))
  (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num) (by rw [Complex.inner]; norm_num)
  (razd (by norm_num) (by norm_num))
  ⟨⟨1 / 17, by norm_num, by rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num⟩,
    by intro h; have := congrArg Complex.im h; norm_num at this,
    by intro h; have := congrArg Complex.im h; norm_num at this⟩

/-- Korak 2: enačba ima edino rešitev r = 85.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#nikin-polmer
besedilo: »2. Enačba $40 \cdot 40 = 10 \cdot (2r - 10)$ da $2r - 10 = 160$, torej $r = 85\,\mathrm{cm}$.« -/
theorem nikin_polmer (r : ℝ) : ((40 : ℝ) * 40 = 10 * (2 * r - 10) ↔ 2 * r - 10 = 160) ∧
    ((40 : ℝ) * 40 = 10 * (2 * r - 10) ↔ r = 85) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Korak 3: 85 cm = 0,85 m; ploščina na štiri decimalke.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#nikina-ploscina
besedilo: »3. Ploščina: $S = \pi \cdot (0{,}85\,\mathrm{m})^2 \approx 2{,}2698\,\mathrm{m}^2$.« -/
theorem nikina_ploscina : (85 : ℝ) / 100 = 0.85 ∧ |π * 0.85 ^ 2 - 2.2698| < 0.00005 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Premer 170 cm, cena na cent natančno (tudi iz nezaokrožene ploščine).
pomozno -/
theorem nikina_racun : (2 : ℝ) * 85 = 170 ∧ (2.2698 : ℝ) * 50 = 113.49 ∧ |π * 0.85 ^ 2 * 50 - 113.49| < 0.005 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Koraka 4 in 5 iz podatkov: krožnica s tetivo |AB| = 80, M razpolovišče AB, MC ⊥ AB, |MC| = 10, D nasprotni rob; tedaj je
r = 85 cm, premer 170 cm, cena (50 € za m²) pa na cent 113,49 €.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#nikina-cena
besedilo: »5. Odgovor: premer plošče je $170\,\mathrm{cm}$, nova plošča stane približno $113{,}49$ €.« -/
theorem nikina_cena (s : Sphere ℂ) (A B C D M : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD : D ∈ s)
    (hM : M = midpoint ℝ A B) (hAB : dist A B = 80) (hp : inner ℝ (C - M) (B - A) = 0) (hMC : dist M C = 10)
    (hCD : Sbtw ℝ C M D) :
    s.radius = 85 ∧ 2 * s.radius = 170 ∧ |π * (s.radius / 100) ^ 2 * 50 - 113.49| < 0.005 := by
  have hne : A ≠ B := by rintro rfl; rw [dist_self] at hAB; norm_num at hAB
  have h1 := (premer s A B C D M hA hB hC hD hne hM hp hMC hCD).2.2
  have h2 := sekajoci_tetivi s A B C D M hA hB hC hD
    (by rw [hM]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _) hCD.wbtw.mem_affineSpan
  have e1 : dist M A = 40 := by rw [hM, dist_midpoint_left, hAB]; norm_num
  have e2 : dist M B = 40 := by rw [hM, dist_midpoint_right, hAB]; norm_num
  rw [e1, e2, hMC, h1] at h2
  have h3 : s.radius = 85 := (nikin_polmer _).2.1 h2
  refine ⟨h3, by rw [h3]; norm_num, ?_⟩
  rw [h3, nikina_ploscina.1]; exact nikina_racun.2.2

example := nikina_cena ⟨0, 85⟩ ⟨-40, 75⟩ ⟨40, 75⟩ ⟨0, 85⟩ ⟨0, -85⟩ ⟨0, 75⟩ (razd (by norm_num) (by norm_num))
  (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num))
  (by rw [midpoint_eq_smul_add]; apply Complex.ext <;> norm_num) (razd (by norm_num) (by norm_num))
  (by rw [Complex.inner]; norm_num) (razd (by norm_num) (by norm_num))
  ⟨⟨1 / 17, by norm_num, by rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num⟩,
    by intro h; have := congrArg Complex.im h; norm_num at this,
    by intro h; have := congrArg Complex.im h; norm_num at this⟩

/-! ## Primer 2: sekanta in tangenta -/

/-- Izrek o sekanti in tangenti s potenco (P je zunaj krožnice, ker iz nje obstaja tangenta).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#sekanta-tangenta
besedilo: »$PA \cdot PB = PT^2 = OP^2 - r^2$« -/
theorem sekanta_tangenta (s : Sphere ℂ) (P A B T : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hT : s.IsTangentAt T line[ℝ, P, T]) :
    dist P A * dist P B = dist P T ^ 2 ∧ dist P T ^ 2 = dist P s.center ^ 2 - s.radius ^ 2 :=
  ⟨(Sphere.dist_sq_eq_mul_dist_of_tangent_and_secant hA hB hP hT).symm, by
    rw [← hT.power_eq_dist_sq, Sphere.power]⟩

example := sekanta_tangenta k₀ 5 3 (-3) ⟨1.8, 2.4⟩ k₀_tocke.1 k₀_tocke.2.1 k₀_premice.1 k₀_tangenta

/-- Korak 1: r = 5, OP = 13.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-potenca
besedilo: »1. Potenca: $p(P) = 13^2 - 5^2 = 144$.« -/
theorem primer2_potenca (s : Sphere ℂ) (P : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13) :
    s.power P = 13 ^ 2 - 5 ^ 2 ∧ (13 : ℝ) ^ 2 - 5 ^ 2 = 144 := by
  rw [Sphere.power, hr, hO]; norm_num

/-- Krožnica s središčem 0 in polmerom 5: središče 0, polmer 5, P = 13; OP = 13.
pomozno -/
theorem k₂_op : dist (13 : ℂ) (⟨0, 5⟩ : Sphere ℂ).center = 13 := razd (by norm_num) (by norm_num)

example := primer2_potenca ⟨0, 5⟩ 13 rfl k₂_op

/-- Korak 2: iz PA = 9 sledi PB = 16.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-pb
besedilo: »2. Ker je $PA \cdot PB = 144$, je $PB = \frac{144}{9} = 16$.« -/
theorem primer2_pb (s : Sphere ℂ) (P A B : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13) (hA : A ∈ s) (hB : B ∈ s)
    (hP : P ∈ line[ℝ, A, B]) (h9 : dist P A = 9) :
    dist P A * dist P B = 144 ∧ dist P B = 144 / 9 ∧ dist P B = 16 := by
  have h : dist P A * dist P B = 144 := by
    rw [Sphere.mul_dist_eq_abs_power hP hA hB, Sphere.power, hr, hO]; norm_num
  refine ⟨h, ?_, ?_⟩ <;> rw [h9] at h <;> linarith

/-- Točki A, B na krožnici s polmerom 5, P na premici AB, PA = 9, PT je tangenta.
pomozno -/
theorem k₂_tocke : (⟨113 / 26, 9 * √51 / 26⟩ : ℂ) ∈ (⟨0, 5⟩ : Sphere ℂ) ∧
    (⟨-31 / 13, 8 * √51 / 13⟩ : ℂ) ∈ (⟨0, 5⟩ : Sphere ℂ) ∧
    (13 : ℂ) ∈ line[ℝ, (⟨113 / 26, 9 * √51 / 26⟩ : ℂ), ⟨-31 / 13, 8 * √51 / 13⟩] ∧
    dist (13 : ℂ) ⟨113 / 26, 9 * √51 / 26⟩ = 9 ∧
    (⟨0, 5⟩ : Sphere ℂ).IsTangentAt ⟨25 / 13, 60 / 13⟩ line[ℝ, (13 : ℂ), ⟨25 / 13, 60 / 13⟩] := by
  have h : √51 ^ 2 = 51 := Real.sq_sqrt (by norm_num)
  refine ⟨razd (by norm_num) ?_, razd (by norm_num) ?_, premica.2 ⟨-9 / 7, Complex.ext ?_ ?_⟩, razd (by norm_num) ?_, ?_⟩
  · simp only [Complex.zero_re, Complex.zero_im]; linear_combination (81 / 676) * h
  · simp only [Complex.zero_re, Complex.zero_im]; linear_combination (64 / 169) * h
  · norm_num
  · simp; ring
  · simp only [Complex.re_ofNat, Complex.im_ofNat]; linear_combination (81 / 676) * h
  · rw [Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by norm_num)), Sphere.power, kv, kv]
    norm_num

example := primer2_pb ⟨0, 5⟩ 13 ⟨113 / 26, 9 * √51 / 26⟩ ⟨-31 / 13, 8 * √51 / 13⟩ rfl k₂_op k₂_tocke.1 k₂_tocke.2.1
  k₂_tocke.2.2.1 k₂_tocke.2.2.2.1

/-- Korak 3: A je bližje presečišče (9 < 16), zato je tetiva AB = 16 − 9 = 7.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-ab
besedilo: »3. $A$ je bližje presečišče, zato $AB = 16 - 9 = 7$.« -/
theorem primer2_ab (s : Sphere ℂ) (P A B : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13) (hA : A ∈ s) (hB : B ∈ s)
    (hP : P ∈ line[ℝ, A, B]) (h9 : dist P A = 9) :
    dist P A < dist P B ∧ dist A B = 16 - 9 ∧ dist A B = 7 := by
  have hb := (primer2_pb s P A B hr hO hA hB hP h9).2.2
  have h := tetiva_zunaj hA hB hP (by rw [hr, hO]; norm_num) (by rw [h9, hb]; norm_num)
  rw [h, h9, hb]; norm_num

example := primer2_ab ⟨0, 5⟩ 13 ⟨113 / 26, 9 * √51 / 26⟩ ⟨-31 / 13, 8 * √51 / 13⟩ rfl k₂_op k₂_tocke.1 k₂_tocke.2.1
  k₂_tocke.2.2.1 k₂_tocke.2.2.2.1

/-- Korak 4: dolžina tangente.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-tangenta
besedilo: »4. Tangenta: $PT = \sqrt{144} = 12$.« -/
theorem primer2_tangenta (s : Sphere ℂ) (P T : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13)
    (hT : s.IsTangentAt T line[ℝ, P, T]) : dist P T = √144 ∧ √(144 : ℝ) = 12 := by
  have h := hT.power_eq_dist_sq
  rw [(primer2_potenca s P hr hO).1, (primer2_potenca s P hr hO).2] at h
  refine ⟨by rw [h, Real.sqrt_sq dist_nonneg], ?_⟩
  rw [show (144 : ℝ) = 12 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := primer2_tangenta ⟨0, 5⟩ 13 ⟨25 / 13, 60 / 13⟩ rfl k₂_op k₂_tocke.2.2.2.2

/-- Korak 5: bližje presečišče A vsake sekante skozi P je oddaljeno od 8 do 12; 8 doseže premica skozi središče, 12 tangenta; 8 < 9 < 12.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-preizkus
besedilo: »bližje presečišče je najbližje pri premici skozi središče ($OP - r = 8$) in najdlje pri tangenti ($PT = 12$). Število $9$ leži vmes.« -/
theorem primer2_preizkus (s : Sphere ℂ) (P A B T : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13) (hA : A ∈ s)
    (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B]) (hAB : dist P A ≤ dist P B) (hT : s.IsTangentAt T line[ℝ, P, T]) :
    (dist P s.center - s.radius = 8 ∧ dist P (blizu s P) = 8 ∧ dist P T = 12) ∧
      (8 ≤ dist P A ∧ dist P A ≤ 12) ∧ (8 : ℝ) < 9 ∧ (9 : ℝ) < 12 := by
  have h8 := (skozi_sredisce s P (by rw [hr]; norm_num) (by rw [hr, hO]; norm_num)).2.2.2.2.1
  have hT' := primer2_tangenta s P T hr hO hT
  have hm : dist P A * dist P B = 144 := by
    rw [Sphere.mul_dist_eq_abs_power hP hA hB, Sphere.power, hr, hO]; norm_num
  have h3 := dist_triangle P A s.center
  rw [mem_sphere.1 hA, hr, hO] at h3
  refine ⟨⟨by rw [hr, hO]; norm_num, by rw [h8, hr, hO]; norm_num, hT'.1.trans hT'.2⟩, ⟨by linarith, ?_⟩, by norm_num,
    by norm_num⟩
  have h0 := dist_nonneg (x := P) (y := A)
  nlinarith

example := primer2_preizkus ⟨0, 5⟩ 13 ⟨113 / 26, 9 * √51 / 26⟩ ⟨-31 / 13, 8 * √51 / 13⟩ ⟨25 / 13, 60 / 13⟩ rfl k₂_op
  k₂_tocke.1 k₂_tocke.2.1 k₂_tocke.2.2.1 (by
    rw [(primer2_pb ⟨0, 5⟩ 13 ⟨113 / 26, 9 * √51 / 26⟩ ⟨-31 / 13, 8 * √51 / 13⟩ rfl k₂_op k₂_tocke.1 k₂_tocke.2.1
      k₂_tocke.2.2.1 k₂_tocke.2.2.2.1).2.2, k₂_tocke.2.2.2.1]; norm_num) k₂_tocke.2.2.2.2

/-- Odgovor primera 2.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer2-odgovor
besedilo: »6. Odgovor: $PB = 16$, $AB = 7$, $PT = 12$.« -/
theorem primer2_odgovor (s : Sphere ℂ) (P A B T : ℂ) (hr : s.radius = 5) (hO : dist P s.center = 13) (hA : A ∈ s)
    (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B]) (h9 : dist P A = 9) (hT : s.IsTangentAt T line[ℝ, P, T]) :
    dist P B = 16 ∧ dist A B = 7 ∧ dist P T = 12 :=
  ⟨(primer2_pb s P A B hr hO hA hB hP h9).2.2, (primer2_ab s P A B hr hO hA hB hP h9).2.2,
    (primer2_tangenta s P T hr hO hT).1.trans (primer2_tangenta s P T hr hO hT).2⟩

example := primer2_odgovor ⟨0, 5⟩ 13 ⟨113 / 26, 9 * √51 / 26⟩ ⟨-31 / 13, 8 * √51 / 13⟩ ⟨25 / 13, 60 / 13⟩ rfl k₂_op
  k₂_tocke.1 k₂_tocke.2.1 k₂_tocke.2.2.1 k₂_tocke.2.2.2.1 k₂_tocke.2.2.2.2

/-! ## Primer 3: skupna tangenta -/

/-- Skupna tangenta T₁T₂ dveh krožnic skozi A in B; M je presečišče premic AB in T₁T₂.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#skupna-tangenta
besedilo: »$MT_1^2 = MA \cdot MB = MT_2^2$« -/
theorem skupna_tangenta (s₁ s₂ : Sphere ℂ) (A B T₁ T₂ M : ℂ) (hA₁ : A ∈ s₁) (hB₁ : B ∈ s₁) (hA₂ : A ∈ s₂) (hB₂ : B ∈ s₂)
    (h₁ : s₁.IsTangentAt T₁ line[ℝ, T₁, T₂]) (h₂ : s₂.IsTangentAt T₂ line[ℝ, T₁, T₂]) (hM : M ∈ line[ℝ, A, B])
    (hM' : M ∈ line[ℝ, T₁, T₂]) :
    dist M T₁ ^ 2 = dist M A * dist M B ∧ dist M A * dist M B = dist M T₂ ^ 2 := by
  have p₁ : s₁.power M = dist M T₁ ^ 2 := by rw [Sphere.power, h₁.dist_sq_eq_of_mem hM']; ring
  have p₂ : s₂.power M = dist M T₂ ^ 2 := by rw [Sphere.power, h₂.dist_sq_eq_of_mem hM']; ring
  constructor
  · rw [Sphere.mul_dist_eq_abs_power hM hA₁ hB₁, p₁, abs_of_nonneg (by positivity)]
  · rw [Sphere.mul_dist_eq_abs_power hM hA₂ hB₂, p₂, abs_of_nonneg (by positivity)]

/-- Skupna tangenta krožnic `par`: T₁ = −5, T₂ = 5, M = 0, A = 2i, B = 12,5i, središči (∓5; 7,25), polmera 7,25.
pomozno -/
theorem par_tangenta : (⟨⟨-5, 7.25⟩, 7.25⟩ : Sphere ℂ).IsTangentAt (-5) line[ℝ, (-5 : ℂ), 5] ∧
    (⟨⟨5, 7.25⟩, 7.25⟩ : Sphere ℂ).IsTangentAt 5 line[ℝ, (-5 : ℂ), 5] ∧ (0 : ℂ) ∈ line[ℝ, (⟨0, 2⟩ : ℂ), ⟨0, 12.5⟩] ∧
    (0 : ℂ) ∈ line[ℝ, (-5 : ℂ), 5] := by
  refine ⟨?_, ?_, premica.2 ⟨-4 / 21, by apply Complex.ext <;> norm_num⟩,
    premica.2 ⟨1 / 2, by apply Complex.ext <;> norm_num⟩⟩
  · rw [Set.pair_comm, Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by norm_num)), Sphere.power, kv, kv]
    norm_num
  · rw [Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by norm_num)), Sphere.power, kv, kv]
    norm_num

example := skupna_tangenta ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨⟨5, 7.25⟩, 7.25⟩ ⟨0, 2⟩ ⟨0, 12.5⟩ (-5) 5 0 par.1
  par.2.1 par.2.2.1 par.2.2.2 par_tangenta.1 par_tangenta.2.1
  par_tangenta.2.2.1 par_tangenta.2.2.2

/-- Korak 3: T₁T₂ = 10, zato MT₁ = MT₂ = 5 in M je razpolovišče T₁T₂.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#razpolovisce
besedilo: »3. Torej $MT_1 = MT_2 = 5$; $M$ je razpolovišče $T_1T_2$.« -/
theorem razpolovisce (s₁ s₂ : Sphere ℂ) (A B T₁ T₂ M : ℂ) (hA₁ : A ∈ s₁) (hB₁ : B ∈ s₁) (hA₂ : A ∈ s₂) (hB₂ : B ∈ s₂)
    (h₁ : s₁.IsTangentAt T₁ line[ℝ, T₁, T₂]) (h₂ : s₂.IsTangentAt T₂ line[ℝ, T₁, T₂]) (hM : M ∈ line[ℝ, A, B])
    (hM' : M ∈ line[ℝ, T₁, T₂]) (h10 : dist T₁ T₂ = 10) :
    dist M T₁ = 5 ∧ dist M T₂ = 5 ∧ M = midpoint ℝ T₁ T₂ := by
  obtain ⟨e1, e2⟩ := skupna_tangenta s₁ s₂ A B T₁ T₂ M hA₁ hB₁ hA₂ hB₂ h₁ h₂ hM hM'
  have e : dist M T₁ = dist M T₂ := (pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero).1 (e1.trans e2)
  obtain ⟨t, rfl⟩ := premica.1 hM'
  obtain ⟨r1, r2⟩ := razdalji_t T₁ T₂ t
  rw [r1, r2, h10] at e
  have ht : t = 1 / 2 := by
    have h : |t| = |t - 1| := by linarith
    rcases abs_eq_abs.1 h with h | h <;> linarith
  rw [r1, r2, h10, ht]
  refine ⟨by norm_num, by norm_num [abs_div], ?_⟩
  rw [midpoint_eq_smul_add, invOf_eq_inv]
  module

example := razpolovisce ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨⟨5, 7.25⟩, 7.25⟩ ⟨0, 2⟩ ⟨0, 12.5⟩ (-5) 5 0 par.1
  par.2.1 par.2.2.1 par.2.2.2 par_tangenta.1 par_tangenta.2.1
  par_tangenta.2.2.1 par_tangenta.2.2.2 (razd (by norm_num) (by norm_num))

/-- Korak 4: MT₁ = 5 in MA = 2, zato MA·MB = 25 in MB = 12,5.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer3-mb
besedilo: »4. Na prvi krožnici velja $MA \cdot MB = 25$, zato $MB = \frac{25}{2} = 12{,}5$.« -/
theorem primer3_mb (s : Sphere ℂ) (A B T M : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hT : s.IsTangentAt T line[ℝ, M, T])
    (hM : M ∈ line[ℝ, A, B]) (h5 : dist M T = 5) (h2 : dist M A = 2) :
    dist M A * dist M B = 25 ∧ dist M B = 25 / 2 ∧ (25 : ℝ) / 2 = 12.5 := by
  have h := Sphere.dist_sq_eq_mul_dist_of_tangent_and_secant hA hB hM hT
  rw [h5] at h
  refine ⟨by rw [← h]; norm_num, ?_, by norm_num⟩
  rw [h2] at h; linarith

/-- Tangenta iz M = 0 na prvo krožnico `par`.
pomozno -/
theorem par_tangenta' : (⟨⟨-5, 7.25⟩, 7.25⟩ : Sphere ℂ).IsTangentAt (-5) line[ℝ, (0 : ℂ), -5] := by
  rw [Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by norm_num)), Sphere.power, kv, kv]
  norm_num

example := primer3_mb ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨0, 2⟩ ⟨0, 12.5⟩ (-5) 0 par.1 par.2.1
  par_tangenta' par_tangenta.2.2.1 (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num))

example := (os_pravokotna ⟨⟨-5, 7.25⟩, 7.25⟩ ⟨⟨5, 7.25⟩, 7.25⟩
    (by intro h; have := congrArg Complex.re h; norm_num at this)).2 0 (-5) 5
  (by rw [Sphere.power, Sphere.power, kv, kv]; norm_num) par_tangenta' (by
    rw [Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by norm_num)), Sphere.power, kv, kv]
    norm_num)

/-- Korak 5: A leži med M in B, zato je AB = MB − MA.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer3-ab
besedilo: »5. $AB = 12{,}5 - 2 = 10{,}5$.« -/
theorem primer3_ab (A B M : ℂ) (h : Sbtw ℝ M A B) (h2 : dist M A = 2) (hB : dist M B = 12.5) :
    dist A B = 12.5 - 2 ∧ (12.5 : ℝ) - 2 = 10.5 := by
  have := h.wbtw.dist_add_dist
  exact ⟨by linarith, by norm_num⟩

example := primer3_ab ⟨0, 2⟩ ⟨0, 12.5⟩ 0
  ⟨⟨4 / 25, by norm_num, by rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num⟩,
    by intro h; have := congrArg Complex.im h; norm_num at this,
    by intro h; have := congrArg Complex.im h; norm_num at this⟩
  (razd (by norm_num) (by norm_num)) (razd (by norm_num) (by norm_num))

/-! ## Primer 4: radikalno središče -/

/-- Korak 1: os k₁ in k₂.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer4-os12
besedilo: »1. Os $k_1$ in $k_2$: enačba $x^2 + y^2 - 25 = (x - 12)^2 + y^2 - 1$ da $24x = 168$, torej $x = 7$.« -/
theorem primer4_os12 (x y : ℝ) :
    ((⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨12, 0⟩, 1⟩ : Sphere ℂ).power ⟨x, y⟩ ↔
      x ^ 2 + y ^ 2 - 25 = (x - 12) ^ 2 + y ^ 2 - 1) ∧
    (x ^ 2 + y ^ 2 - 25 = (x - 12) ^ 2 + y ^ 2 - 1 ↔ 24 * x = 168) ∧ (24 * x = 168 ↔ x = 7) := by
  rw [potenca_koordinate, potenca_koordinate]
  refine ⟨by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Korak 2: os k₁ in k₃.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer4-os13
besedilo: »2. Os $k_1$ in $k_3$: enačba $x^2 + y^2 - 25 = (x - 2)^2 + (y - 6)^2 - 25$ da $4x + 12y = 40$ oziroma $x + 3y = 10$.« -/
theorem primer4_os13 (x y : ℝ) :
    ((⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨2, 6⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ ↔
      x ^ 2 + y ^ 2 - 25 = (x - 2) ^ 2 + (y - 6) ^ 2 - 25) ∧
    (x ^ 2 + y ^ 2 - 25 = (x - 2) ^ 2 + (y - 6) ^ 2 - 25 ↔ 4 * x + 12 * y = 40) ∧
    (4 * x + 12 * y = 40 ↔ x + 3 * y = 10) := by
  rw [potenca_koordinate, potenca_koordinate]
  refine ⟨by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Rešitev primera 4: radikalno središče je natanko (7; 1), potenca na vse tri krožnice je 25, vsaka tangenta iz (7; 1) je dolga 5.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#primer4-resitev
besedilo: »Iz $7 + 3y = 10$ sledi $y = 1$, središče je $(7; 1)$. Potenca na $k_1$ je $49 + 1 - 25 = 25$, tangente so dolge $5$. Preizkus na $k_2$: $(7 - 12)^2 + 1 - 1 = 25$.« -/
theorem primer4_resitev :
    (∀ y : ℝ, 7 + 3 * y = 10 ↔ y = 1) ∧
    (∀ x y : ℝ, ((⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨12, 0⟩, 1⟩ : Sphere ℂ).power ⟨x, y⟩ ∧
      (⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨2, 6⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩) ↔ x = 7 ∧ y = 1) ∧
    ((⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨7, 1⟩ = 49 + 1 - 25 ∧ (49 : ℝ) + 1 - 25 = 25) ∧
    ((⟨⟨12, 0⟩, 1⟩ : Sphere ℂ).power ⟨7, 1⟩ = (7 - 12) ^ 2 + 1 - 1 ∧ ((7 : ℝ) - 12) ^ 2 + 1 - 1 = 25) ∧
    (⟨⟨2, 6⟩, 5⟩ : Sphere ℂ).power ⟨7, 1⟩ = 25 ∧
    ∀ s : Sphere ℂ, s.power ⟨7, 1⟩ = 25 → ∀ T, s.IsTangentAt T line[ℝ, (⟨7, 1⟩ : ℂ), T] → dist (⟨7, 1⟩ : ℂ) T = 5 := by
  refine ⟨fun y => by constructor <;> intro h <;> linarith, fun x y => ?_, ?_, ?_, ?_, fun s hs T hT => ?_⟩
  · rw [(primer4_os12 x y).1, (primer4_os12 x y).2.1, (primer4_os12 x y).2.2, (primer4_os13 x y).1,
      (primer4_os13 x y).2.1, (primer4_os13 x y).2.2]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩
    · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩
  · rw [potenca_koordinate]; norm_num
  · rw [potenca_koordinate]; norm_num
  · rw [potenca_koordinate]; norm_num
  · rw [hT.power_eq_dist_sq] at hs
    exact (pow_left_inj₀ dist_nonneg (by norm_num) two_ne_zero).1 (by rw [hs]; norm_num)

example := primer4_resitev.2.2.2.2.2 ⟨⟨12, 0⟩, 1⟩ (by rw [potenca_koordinate]; norm_num)

/-! ## Pogoste napake -/

/-- Prva napaka: pri zunanji točki P in bližjem presečišču A je PB = PA + AB, produkt PA·AB pa ni PA·PB.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#napaka-tetiva
besedilo: »Obe dolžini vedno meri od $P$: $PB = PA + AB$.« -/
theorem napaka_tetiva (s : Sphere ℂ) (P A B : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hz : s.radius < dist P s.center) (h : dist P A ≤ dist P B) :
    dist P B = dist P A + dist A B ∧ dist P A * dist A B ≠ dist P A * dist P B := by
  have h1 := tetiva_zunaj hA hB hP hz h
  have h2 : 0 < dist P A := by
    rw [dist_pos]; rintro rfl; rw [mem_sphere.1 hA] at hz; exact lt_irrefl _ hz
  refine ⟨by linarith, fun h3 => ?_⟩
  have := mul_left_cancel₀ h2.ne' h3
  linarith

example := napaka_tetiva k₀ 5 3 (-3) k₀_tocke.1 k₀_tocke.2.1 k₀_premice.1 (by rw [k₀_op.1, k₀_op.2]; norm_num)
  (by rw [tabela_sredisce.2.2.2.1, tabela_sredisce.2.2.2.2.1]; norm_num)

/-- Druga napaka: PT² = OP² − r²; zapisa OP² − r in OP − r nista enaka (že pri OP = 5, r = 3).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#napaka-polmer
besedilo: »Zapis $OP^2 - r$ ali $OP - r$ je napačen, ker potenca izhaja iz Pitagorovega izreka $PT^2 = OP^2 - r^2$.« -/
theorem napaka_polmer (s : Sphere ℂ) (P T : ℂ) (hT : s.IsTangentAt T line[ℝ, P, T]) :
    ∠ P T s.center = π / 2 ∧ dist P T ^ 2 = dist P s.center ^ 2 - s.radius ^ 2 ∧
    (dist (5 : ℂ) k₀.center ^ 2 - k₀.radius ≠ k₀.power 5 ∧ dist (5 : ℂ) k₀.center - k₀.radius ≠ k₀.power 5) := by
  refine ⟨hT.angle_eq_pi_div_two (left_mem_affineSpan_pair ℝ P T), by rw [← hT.power_eq_dist_sq, Sphere.power], ?_⟩
  rw [Sphere.power, k₀_op.1, k₀_op.2]; norm_num

example := napaka_polmer k₀ 5 ⟨1.8, 2.4⟩ k₀_tangenta

/-- Tretja napaka: v notranjosti je OP² − r² < 0, produkt dolžin pa je r² − OP² > 0.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#napaka-predznak
besedilo: »Za točko v krožnici je $OP^2 - r^2$ negativno, dolžine pa so pozitivne. Kdor tega ne opazi, dobi negativno dolžino. Tam velja $PA \cdot PB = r^2 - OP^2$, če je $P$ v notranjosti.« -/
theorem napaka_predznak (s : Sphere ℂ) (P A B : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hn : dist P s.center < s.radius) :
    dist P s.center ^ 2 - s.radius ^ 2 < 0 ∧ 0 < dist P A ∧ 0 < dist P B ∧
      dist P A * dist P B = s.radius ^ 2 - dist P s.center ^ 2 := by
  have hr := Sphere.radius_nonneg_of_mem hA
  have h := (predznak s hr).2.2 P hn
  refine ⟨h.1, ?_, ?_, h.2 A hA B hB hP⟩
  · rw [dist_pos]; rintro rfl; rw [mem_sphere.1 hA] at hn; exact lt_irrefl _ hn
  · rw [dist_pos]; rintro rfl; rw [mem_sphere.1 hB] at hn; exact lt_irrefl _ hn

example := napaka_predznak k₀ 0 3 (-3) k₀_tocke.1 k₀_tocke.2.1 k₀_premice.2.2
  (by rw [k₀_op.2]; simp [k₀])

/-! ## Povzetek -/

/-- Povzetek 1: potenca je OP² − r² in je ničelna natanko na krožnici.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#povzetek-potenca
besedilo: »- Potenca točke $P$ na krožnico s središčem $O$ in polmerom $r$: $p(P) = OP^2 - r^2$.« -/
theorem povzetek_potenca (O P : ℂ) (r : ℝ) (hr : 0 ≤ r) :
    (⟨O, r⟩ : Sphere ℂ).power P = dist P O ^ 2 - r ^ 2 ∧ (dist P O ^ 2 - r ^ 2 = 0 ↔ P ∈ (⟨O, r⟩ : Sphere ℂ)) :=
  ⟨rfl, Sphere.power_eq_zero_iff_mem_sphere (s := ⟨O, r⟩) hr⟩

example := povzetek_potenca 0 5 3 (by norm_num)

/-- Povzetek 2: sekanta (P kjerkoli) in tangenta.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#povzetek-produkt
besedilo: »- Za vsako premico skozi $P$, ki seka krožnico v $A$ in $B$, je $PA \cdot PB = |p(P)|$; za tangento iz zunanje točke $PT^2 = p(P)$.« -/
theorem povzetek_produkt (s : Sphere ℂ) (P : ℂ) :
    (∀ A ∈ s, ∀ B ∈ s, P ∈ line[ℝ, A, B] → dist P A * dist P B = |s.power P|) ∧
      ∀ T, s.IsTangentAt T line[ℝ, P, T] → dist P T ^ 2 = s.power P :=
  ⟨fun _ hA _ hB hP => Sphere.mul_dist_eq_abs_power hP hA hB, fun _ hT => hT.power_eq_dist_sq.symm⟩

example := (povzetek_produkt k₀ 5).1 3 k₀_tocke.1 (-3) k₀_tocke.2.1 k₀_premice.1
example := (povzetek_produkt k₀ 5).2 ⟨1.8, 2.4⟩ k₀_tangenta

/-! ## Obzorje -/

/-- Zemlja (polmer R), oko P na višini h > 0: bližje presečišče navpičnice je oddaljeno h, daljno h + 2R.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#obzorje-presecisci
besedilo: »Bližje presečišče je pod tvojimi nogami ($h$), daljno na drugi strani Zemlje ($h + 2R$).« -/
theorem obzorje_presecisci (s : Sphere ℂ) (P : ℂ) (h : ℝ) (hh : 0 < h) (hR : 0 < s.radius)
    (hP : dist P s.center = s.radius + h) : blizu s P ∈ s ∧ dalec s P ∈ s ∧
    dist P (blizu s P) = h ∧ dist P (dalec s P) = h + 2 * s.radius := by
  obtain ⟨h1, h2, -, -, h5, h6⟩ := skozi_sredisce s P hR.le (by rw [hP]; linarith)
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [h5, hP]; ring
  · rw [h6, hP]; ring

example := obzorje_presecisci k₀ 5 2 (by norm_num) (by rw [k₀_op.2]; norm_num) (by rw [k₀_op.1, k₀_op.2]; norm_num)

/-- Razdalja do obzorja d = PT (T dotikališče pogleda).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#obzorje
besedilo: »$$d = \sqrt{h(2R + h)}$$« -/
theorem obzorje (s : Sphere ℂ) (P T : ℂ) (h : ℝ) (hP : dist P s.center = s.radius + h)
    (hT : s.IsTangentAt T line[ℝ, P, T]) : dist P T = √(h * (2 * s.radius + h)) := by
  have h1 := hT.power_eq_dist_sq
  rw [Sphere.power, hP] at h1
  rw [show h * (2 * s.radius + h) = dist P T ^ 2 by rw [← h1]; ring, Real.sqrt_sq dist_nonneg]

example := obzorje k₀ 5 ⟨1.8, 2.4⟩ 2 (by rw [k₀_op.1, k₀_op.2]; norm_num) k₀_tangenta

/-- R = 6371 km = 6 371 000 m; d zaokroženo na metre 4654 (pod 5 km), s stolpa 35,7 km (na desetinko km).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#obzorje-vrednosti
besedilo: »Za $h = 1{,}7\,\mathrm{m}$ dobiš $d \approx 4654\,\mathrm{m}$, torej slabih $5\,\mathrm{km}$. S stolpa, visokega $100\,\mathrm{m}$, je obzorje oddaljeno približno $35{,}7\,\mathrm{km}$.« -/
theorem obzorje_vrednosti : |√(1.7 * (2 * 6371000 + 1.7)) - 4654| < 0.5 ∧ √(1.7 * (2 * 6371000 + 1.7)) < 5000 ∧
    |√(100 * (2 * 6371000 + 100)) / 1000 - 35.7| < 0.05 := by
  have a1 : 4653.5 < √(1.7 * (2 * 6371000 + 1.7)) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have a2 : √(1.7 * (2 * 6371000 + 1.7)) < 4654.5 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have b1 : 35650 < √(100 * (2 * 6371000 + 100)) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b2 : √(100 * (2 * 6371000 + 100)) < 35750 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, ?_⟩
  generalize √(100 * (2 * 6371000 + 100)) = q at b1 b2 ⊢
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith

/-! ## Preveri se -/

/-- Kviz 1, odgovor $OP^2 - r^2$: v pravokotnem trikotniku OTP (pravi kot pri T, |OT| = r) je PT² = OP² − r².
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-pitagora
besedilo: »~ To je definicija potence; Pitagorov izrek v trikotniku $OTP$ da $PT^2 = OP^2 - r^2$.« -/
theorem kviz_pitagora (s : Sphere ℂ) (P T : ℂ) (hT : T ∈ s) (h : ∠ P T s.center = π / 2) :
    dist P T ^ 2 = dist P s.center ^ 2 - s.radius ^ 2 ∧ s.power P = dist P s.center ^ 2 - s.radius ^ 2 := by
  have h1 := (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two P T s.center).2 h
  rw [dist_comm s.center T, mem_sphere.1 hT] at h1
  exact ⟨by linear_combination -h1, rfl⟩

example := kviz_pitagora k₀ 5 ⟨1.8, 2.4⟩ k₀_tocke.2.2.2.2
  (k₀_tangenta.angle_eq_pi_div_two (left_mem_affineSpan_pair ℝ _ _))

/-- Krožnica s središčem 6,5 in polmerom 2,5: A = 4, B = 9, P = 0, T = (72/13; 30/13).
pomozno -/
theorem krog_b : (4 : ℂ) ∈ (⟨6.5, 2.5⟩ : Sphere ℂ) ∧ (9 : ℂ) ∈ (⟨6.5, 2.5⟩ : Sphere ℂ) ∧
    (0 : ℂ) ∈ line[ℝ, (4 : ℂ), 9] ∧ dist (0 : ℂ) 4 = 4 ∧ dist (4 : ℂ) 9 = 5 ∧ dist (0 : ℂ) 9 = 9 ∧
    dist (0 : ℂ) (⟨6.5, 2.5⟩ : Sphere ℂ).center = 6.5 ∧
    (⟨6.5, 2.5⟩ : Sphere ℂ).IsTangentAt ⟨72 / 13, 30 / 13⟩ line[ℝ, (0 : ℂ), ⟨72 / 13, 30 / 13⟩] := by
  have hc : (6.5 : ℂ).re = 6.5 ∧ (6.5 : ℂ).im = 0 := by
    rw [show (6.5 : ℂ) = ((6.5 : ℝ) : ℂ) by push_cast; rfl]; exact ⟨Complex.ofReal_re _, Complex.ofReal_im _⟩
  refine ⟨razd (by norm_num) ?_, razd (by norm_num) ?_, premica.2 ⟨-4 / 5, by apply Complex.ext <;> norm_num⟩,
    razd (by norm_num) (by norm_num), razd (by norm_num) (by norm_num), razd (by norm_num) (by norm_num),
    razd (by norm_num) ?_, ?_⟩
  · rw [hc.1, hc.2]; norm_num
  · rw [hc.1, hc.2]; norm_num
  · simp only [hc.1, hc.2]; norm_num
  · rw [Sphere.isTangentAt_iff_dist_sq_eq_power (razd (by norm_num) (by rw [hc.1, hc.2]; norm_num)), Sphere.power, kv, kv,
      hc.1, hc.2]
    norm_num

/-- Kviz 2: PA = 4, AB = 5 (A bližje zunanji točki P): PB = 9, PT = 6.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-tangenta
besedilo: »> $PB = 4 + 5 = 9$, $PT^2 = PA \cdot PB = 36$, torej $PT = 6$.« -/
theorem kviz_tangenta (s : Sphere ℂ) (P A B T : ℂ) (hA : A ∈ s) (hB : B ∈ s) (hP : P ∈ line[ℝ, A, B])
    (hz : s.radius < dist P s.center) (h : dist P A ≤ dist P B) (hT : s.IsTangentAt T line[ℝ, P, T])
    (h4 : dist P A = 4) (h5 : dist A B = 5) :
    dist P B = 4 + 5 ∧ (4 : ℝ) + 5 = 9 ∧ dist P T ^ 2 = dist P A * dist P B ∧ dist P A * dist P B = 36 ∧ dist P T = 6 := by
  have h1 := tetiva_zunaj hA hB hP hz h
  have hb : dist P B = 9 := by linarith
  have h2 := Sphere.dist_sq_eq_mul_dist_of_tangent_and_secant hA hB hP hT
  refine ⟨by linarith, by norm_num, h2, by rw [h4, hb]; norm_num, ?_⟩
  exact (pow_left_inj₀ dist_nonneg (by norm_num) two_ne_zero).1 (by rw [h2, h4, hb]; norm_num)

example := kviz_tangenta ⟨6.5, 2.5⟩ 0 4 9 ⟨72 / 13, 30 / 13⟩ krog_b.1 krog_b.2.1 krog_b.2.2.1
  (by rw [krog_b.2.2.2.2.2.2.1]; norm_num) (by rw [krog_b.2.2.2.1, krog_b.2.2.2.2.2.1]; norm_num)
  krog_b.2.2.2.2.2.2.2 krog_b.2.2.2.1 krog_b.2.2.2.2.1

/-- Kviz 2, napačni odgovor 4,47 = √(PA·AB); prava razdalja PB = 9 (A med P in B).
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-tangenta-napaka
besedilo: »To je $\sqrt{PA \cdot AB} = \sqrt{20}$. Druga razdalja se meri od $P$: $PB = 4 + 5 = 9$.« -/
theorem kviz_tangenta_napaka (P A B : ℂ) (h : Wbtw ℝ P A B) (h4 : dist P A = 4) (h5 : dist A B = 5) :
    √(dist P A * dist A B) = √20 ∧ |√20 - 4.47| < 0.005 ∧ dist P B = 4 + 5 ∧ (4 : ℝ) + 5 = 9 := by
  have a1 : 4.465 < √20 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have a2 : √20 < 4.475 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [h4, h5]; norm_num, ?_, by rw [← h.dist_add_dist, h4, h5], by norm_num⟩
  rw [abs_lt]; constructor <;> linarith

example := kviz_tangenta_napaka 0 4 9
  ⟨4 / 9, by norm_num, by rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num⟩ krog_b.2.2.2.1
  krog_b.2.2.2.2.1

/-- Kviz 3, pravilni odgovor: produkt je za vse sekante skozi P enak; bližje središču je potenca manjša, zunaj je pozitivna in ko
gre P proti točki na krožnici, gre potenca proti 0.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-pada
besedilo: »Produkt je enak za vse premice skozi isto točko.« -/
theorem kviz_pada (s : Sphere ℂ) (hr : 0 ≤ s.radius) :
    (∀ P : ℂ, ∀ A ∈ s, ∀ B ∈ s, ∀ C ∈ s, ∀ D ∈ s, P ∈ line[ℝ, A, B] → P ∈ line[ℝ, C, D] →
      dist P A * dist P B = dist P C * dist P D) ∧
    (∀ P Q : ℂ, dist P s.center < dist Q s.center ↔ s.power P < s.power Q) ∧
    (∀ P : ℂ, s.radius < dist P s.center → 0 < s.power P) ∧
    ∀ X ∈ s, Filter.Tendsto s.power (nhds X) (nhds 0) := by
  refine ⟨fun P A hA B hB C hC D hD h1 h2 => ?_, fun P Q => ?_, fun P => (Sphere.power_pos_iff_radius_lt_dist_center hr).2,
    fun X hX => ?_⟩
  · rw [Sphere.mul_dist_eq_abs_power h1 hA hB, Sphere.mul_dist_eq_abs_power h2 hC hD]
  · rw [Sphere.power, Sphere.power, sub_lt_sub_iff_right, pow_lt_pow_iff_left₀ dist_nonneg dist_nonneg two_ne_zero]
  · rw [← (Sphere.power_eq_zero_iff_mem_sphere hr).2 hX]
    have hc : Continuous fun P : ℂ => dist P s.center ^ 2 - s.radius ^ 2 := by fun_prop
    exact hc.tendsto X

example := kviz_pada k₀ (by rw [k₀_op.2]; norm_num)
example := (kviz_pada k₀ (by rw [k₀_op.2]; norm_num)).1 5 3 k₀_tocke.1 (-3) k₀_tocke.2.1 ⟨2.4, -1.8⟩ k₀_tocke.2.2.1 ⟨0.84, -2.88⟩
  k₀_tocke.2.2.2.1 k₀_premice.1 k₀_premice.2.1

/-- Kviz 3: P na krožnici.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-na-kroznici
besedilo: »> Ko je $P$ na krožnici, je $OP = r$ in potenca $0$; tangenta ima takrat dolžino $0$.« -/
theorem kviz_na_kroznici (s : Sphere ℂ) (P T : ℂ) (hP : P ∈ s) (hT : s.IsTangentAt T line[ℝ, P, T]) :
    dist P s.center = s.radius ∧ s.power P = 0 ∧ dist P T = 0 := by
  have h0 := (Sphere.power_eq_zero_iff_mem_sphere (Sphere.radius_nonneg_of_mem hP)).2 hP
  refine ⟨hP, h0, ?_⟩
  rw [hT.power_eq_dist_sq] at h0
  exact pow_eq_zero_iff two_ne_zero |>.1 h0

example := kviz_na_kroznici k₀ 3 3 k₀_tocke.1
  ((Sphere.isTangentAt_iff_dist_sq_eq_power k₀_tocke.1).2 (by
    rw [(Sphere.power_eq_zero_iff_mem_sphere (Sphere.radius_nonneg_of_mem k₀_tocke.1)).2 k₀_tocke.1]; simp))

/-- Kviz 4, korak 3: iz (napačno) zapisane enačbe res sledi 12x = 38.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-korak3
besedilo: »~ Iz zapisane enačbe res sledi $12x = 38$; napaka je prej.« -/
theorem kviz_korak3 (x y : ℝ) : x ^ 2 + y ^ 2 - 5 = (x - 6) ^ 2 + y ^ 2 - 3 ↔ 12 * x = 38 := by
  constructor <;> intro h <;> linarith

/-- Kviz 4, korak 4.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-korak4
besedilo: »~ Iz $12x = 38$ res sledi $x = \frac{19}{6}$; napaka je prej.« -/
theorem kviz_korak4 (x : ℝ) : 12 * x = 38 ↔ x = 19 / 6 := by
  constructor <;> intro h <;> linarith

/-- Kviz 4, pravilna os krožnic s središčema (0; 0), (6; 0) in polmeroma 5, 3.
trditev: MAT-TEK-SS/potenca-tocke-in-radikalna-os#kviz-os
besedilo: »> V potenci nastopa kvadrat polmera: $x^2 + y^2 - 25 = (x - 6)^2 + y^2 - 9$. Od tod $12x = 52$ in os $x = \frac{13}{3}$.« -/
theorem kviz_os (x y : ℝ) :
    ((⟨⟨0, 0⟩, 5⟩ : Sphere ℂ).power ⟨x, y⟩ = (⟨⟨6, 0⟩, 3⟩ : Sphere ℂ).power ⟨x, y⟩ ↔
      x ^ 2 + y ^ 2 - 25 = (x - 6) ^ 2 + y ^ 2 - 9) ∧
    (x ^ 2 + y ^ 2 - 25 = (x - 6) ^ 2 + y ^ 2 - 9 ↔ 12 * x = 52) ∧ (12 * x = 52 ↔ x = 13 / 3) := by
  rw [potenca_koordinate, potenca_koordinate]
  refine ⟨by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

end Evklid.Lekcije.MAT_TEK_SS.PotencaTockeInRadikalnaOs
