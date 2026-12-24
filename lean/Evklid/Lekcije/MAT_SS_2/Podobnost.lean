/-
vir: content/lessons/MAT-SS-2/podobnost.md
sha256: a8239470f27ed3f3a976b3c469ee7ba4e1a42cc2ac02d122a7a749a608b447bf
Model: dolžine so brez enot (cm, km; v Primeru 2 sta enoti e in d izrecni, na zemljevidu je 1 km = 100 000 cm). Trikotniki so
trojke točk evklidskega prostora, koti `∠` v radianih (90° = π/2), podobnost je Mathlibov `Similar` (k > 0). Pravokotni trikotnik z
višino je `PravokotniVisina`: pravi kot pri C, D na premici AB in CD ⊥ AB; da D leži strogo med A in B, dokaže `nozisce_med`.
Ploščina: `ploscina` = ½·|AB|·|AC|·sin ∠BAC (= ½·stranica·višina, `ploscina_osn_vis`), v koordinatah `pl`, za poljuben lik
Lebesgueova mera (`razteg_ploscina`). Središčni razteg je Mathlibov `homothety`. »Drugi trikotnik je večji« pomeni daljše stranice,
»odseka 9 in 16« sta |DB| in |AD|. Koordinatni primeri so v ℝ × ℝ z razdaljo `razd`.
Ni v Leanu: risbi in simulacija kot sliki; preglednica skladnost/podobnost kot opis; da je trapez ABNM trikotnik ABC brez MNC
(dokazani so podobnost, k, ploščini 12 in 27 ter razlika 15); da kovanec Luno »natanko prekrije« (vzeto kot lega robov na istih
žarkih); definiciji oznak c_a in c_b; zgodbe (projektor, fotokopirni stroj, sence); Postopek in Pazi na (navodila), vprašanja,
točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.Podobnost

open Real EuclideanGeometry Set

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-! ## Podobni trikotniki -/
/-- Razlaga 1 (definicija): če je △A'B'C' ∼ △ABC, so ustrezni koti enaki in obstaja k > 0, da je a' = k·a, b' = k·b, c' =
k·c (a = |BC|, b = |CA|, c = |AB|); skladna trikotnika (k = 1) sta podobna.
trditev: MAT-SS-2/podobnost#definicija
besedilo: »Trikotnika sta **podobna**, če imata enake ustrezne kote in enaka razmerja ustreznih stranic.« -/
theorem definicija (A B C A' B' C' : P) :
    (Similar ![A', B', C'] ![A, B, C] →
      (∠ A' B' C' = ∠ A B C ∧ ∠ B' C' A' = ∠ B C A ∧ ∠ C' A' B' = ∠ C A B) ∧
      ∃ k : ℝ, 0 < k ∧ dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A ∧ dist A' B' = k * dist A B) ∧
    (Congruent ![A', B', C'] ![A, B, C] → Similar ![A', B', C'] ![A, B, C]) := by
  refine ⟨fun h => ⟨h.angle_eq_all, ?_⟩, fun h => h.similar⟩
  rw [similar_iff_exists_pos_dist_eq] at h
  obtain ⟨r, hr, h⟩ := h
  exact ⟨r, hr, by simpa using h 1 2, by simpa using h 2 0, by simpa using h 0 1⟩
/-- Pomožna trditev: podobnost da k > 0 z a' = ka, b' = kb, c' = kc.
pomozno -/
theorem stranice_k {A B C A' B' C' : P} (h : Similar ![A', B', C'] ![A, B, C]) :
    ∃ k : ℝ, 0 < k ∧ dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A ∧ dist A' B' = k * dist A B := by
  obtain ⟨k, hk, h⟩ := similar_iff_exists_pos_dist_eq.mp h
  exact ⟨k, hk, h 1 2, h 2 0, h 0 1⟩
example := ((definicija (1:ℂ) 0 Complex.I (1:ℂ) 0 Complex.I).1) (Similar.refl _)
/-- Razlaga 1: podobna trikotnika imata enake ustrezne kote α = α', β = β', γ = γ' (α pri A, β pri B, γ pri C).
trditev: MAT-SS-2/podobnost#podobna-koti
besedilo: »ustrezni koti so enaki: $\alpha = \alpha'$, $\beta = \beta'$, $\gamma = \gamma'$,« -/
theorem podobna_koti {A B C A' B' C' : P} (h : Similar ![A', B', C'] ![A, B, C]) :
    ∠ B A C = ∠ B' A' C' ∧ ∠ A B C = ∠ A' B' C' ∧ ∠ A C B = ∠ A' C' B' := by
  obtain ⟨h1, h2, h3⟩ := h.angle_eq_all
  exact ⟨by rw [angle_comm B A C, angle_comm B' A' C', h3], h1.symm, by
    rw [angle_comm A C B, angle_comm A' C' B', h2]⟩
example := podobna_koti (A := (1:ℂ)) (B := 0) (C := Complex.I) (h := Similar.refl _)
/-- Razlaga 1 (definicija, obe smeri): trikotnika s paroma različnimi oglišči sta podobna natanko tedaj, ko so ustrezni
koti enaki in obstaja k > 0, da je a'/a = b'/b = c'/c = k (a = |BC|, b = |CA|, c = |AB|).
trditev: MAT-SS-2/podobnost#podobna-razmerja
besedilo: »$$\frac{a'}{a} = \frac{b'}{b} = \frac{c'}{c} = k$$« -/
theorem podobna_razmerja {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) :
    Similar ![A', B', C'] ![A, B, C] ↔
      (∠ B A C = ∠ B' A' C' ∧ ∠ A B C = ∠ A' B' C' ∧ ∠ A C B = ∠ A' C' B') ∧
      ∃ k : ℝ, 0 < k ∧ dist B' C' / dist B C = k ∧ dist C' A' / dist C A = k ∧ dist A' B' / dist A B = k := by
  have h1 := dist_ne_zero.mpr hAB
  have h2 := dist_ne_zero.mpr hBC
  have h3 := dist_ne_zero.mpr hCA
  constructor
  · intro h
    obtain ⟨k, hk, e1, e2, e3⟩ := stranice_k h
    exact ⟨podobna_koti h, k, hk, by rw [e1]; field_simp, by rw [e2]; field_simp, by rw [e3]; field_simp⟩
  · rintro ⟨-, k, hk, e1, e2, e3⟩
    rw [div_eq_iff h2] at e1
    rw [div_eq_iff h3] at e2
    rw [div_eq_iff h1] at e3
    exact similar_of_dist_mul_eq_dist_mul_eq (by rw [e3]; positivity) h1 (by rw [e1, e3]; ring)
      (by rw [e2, e3]; ring)
example := (podobna_razmerja (A := (1:ℂ)) (B := 0) (C := Complex.I) (A' := (1:ℂ)) (B' := 0) (C' := Complex.I)
  one_ne_zero Complex.I_ne_zero.symm (by simp [Complex.ext_iff])).1 (Similar.refl _)
/-- Razlaga 1: naj bo a' = k·a, b' = k·b, c' = k·c. Pri k > 1 so vse stranice drugega trikotnika daljše, pri 0 < k < 1
krajše, pri k = 1 sta trikotnika skladna.
trditev: MAT-SS-2/podobnost#koeficient
besedilo: »Če je $k > 1$, je drugi trikotnik večji, če je $k < 1$, je manjši. Pri $k = 1$ sta trikotnika skladna.« -/
theorem koeficient {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) (k : ℝ)
    (e1 : dist B' C' = k * dist B C) (e2 : dist C' A' = k * dist C A) (e3 : dist A' B' = k * dist A B) :
    (1 < k → dist B C < dist B' C' ∧ dist C A < dist C' A' ∧ dist A B < dist A' B') ∧
    (k < 1 → dist B' C' < dist B C ∧ dist C' A' < dist C A ∧ dist A' B' < dist A B) ∧
    (k = 1 → Congruent ![A', B', C'] ![A, B, C]) := by
  have h1 := dist_pos.mpr hAB
  have h2 := dist_pos.mpr hBC
  have h3 := dist_pos.mpr hCA
  refine ⟨fun h => ⟨by nlinarith, by nlinarith, by nlinarith⟩,
    fun h => ⟨by nlinarith, by nlinarith, by nlinarith⟩, fun h => ?_⟩
  rw [h, one_mul] at e1 e2 e3
  rw [congruent_iff_dist_eq]
  intro i j
  fin_cases i <;> fin_cases j <;> simp [e1, e2, e3, dist_comm C' B', dist_comm A' C', dist_comm B' A',
    dist_comm C B, dist_comm A C, dist_comm B A]
example := (koeficient (A := (1:ℂ)) (B := 0) (C := Complex.I) (A' := (1:ℂ)) (B' := 0) (C' := Complex.I)
  one_ne_zero Complex.I_ne_zero.symm (by simp [Complex.ext_iff]) 1 (by simp) (by simp) (by simp)).2.2 rfl
/-- Razlaga 2: podobnost ohrani vrstni red stranic, zato najkrajša stranica (|BC| ≤ |CA|, |AB|) ustreza najkrajši stranici
drugega trikotnika.
trditev: MAT-SS-2/podobnost#najkrajsa
besedilo: »Najkrajša stranica prvega trikotnika ustreza najkrajši stranici drugega.« -/
theorem najkrajsa {A B C A' B' C' : P} (h : Similar ![A', B', C'] ![A, B, C]) :
    (dist B C ≤ dist C A ∧ dist B C ≤ dist A B) ↔ (dist B' C' ≤ dist C' A' ∧ dist B' C' ≤ dist A' B') := by
  obtain ⟨k, hk, e1, e2, e3⟩ := stranice_k h
  rw [e1, e2, e3, mul_le_mul_iff_right₀ hk, mul_le_mul_iff_right₀ hk]
example := najkrajsa (A := (1:ℂ)) (B := 0) (C := Complex.I) (h := Similar.refl _)
/-- Razlaga 3 in Ustno vprašanje 1: če se trikotnika ujemata v dveh kotih, se ujemata tudi v tretjem (vsota kotov je π =
180°).
trditev: MAT-SS-2/podobnost#tretji-kot
besedilo: »Dva kota zadoščata, ker je vsota notranjih kotov trikotnika $180^\circ$, zato sta enaka tudi tretja kota.« -/
theorem tretji_kot (A B C A' B' C' : P) (hAB : B ≠ A) (hAB' : B' ≠ A') (h₁ : ∠ A B C = ∠ A' B' C')
    (h₂ : ∠ B C A = ∠ B' C' A') : ∠ C A B = ∠ C' A' B' := by
  have s := angle_add_angle_add_angle_eq_pi C hAB
  have s' := angle_add_angle_add_angle_eq_pi C' hAB'
  linarith
/-- Pomožna trditev: trikotnik s pravim kotom pri b (in a ≠ b, c ≠ b) ni izrojen (točke niso kolinearne).
pomozno -/
theorem nekolinearne (a b c : P) (h : ∠ a b c = π / 2) (ha : a ≠ b) (hc : c ≠ b) : ¬ Collinear ℝ {a, b, c} := by
  intro hcol
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hcol with h1 | h1 | h1 | h1
  · exact ha h1
  · exact hc h1
  · rw [h] at h1; linarith [pi_pos]
  · rw [h] at h1; linarith [pi_pos]
/-- Zgled: v ravnini ℂ imajo točke 1, 0, i pravi kot pri 0.
pomozno -/
theorem primer_pravi_kot : ∠ (1:ℂ) 0 Complex.I = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]
/-- Razlaga 3 (izrek KK) in Povzetek: nekolinearna trikotnika, ki se ujemata v dveh kotih, sta podobna, ujemata pa se tudi
v tretjem kotu.
trditev: MAT-SS-2/podobnost#izrek-kk
besedilo: »Po izreku KK sta trikotnika podobna, če se ujemata v dveh kotih. Dva kota zadoščata, ker je vsota notranjih kotov trikotnika $180^\circ$, zato sta enaka tudi tretja kota.« -/
theorem izrek_KK {A B C A' B' C' : P} (h : ¬ Collinear ℝ {A, B, C}) (h₁ : ∠ A B C = ∠ A' B' C')
    (h₂ : ∠ B C A = ∠ B' C' A') : Similar ![A, B, C] ![A', B', C'] ∧ ∠ C A B = ∠ C' A' B' :=
  ⟨similar_of_angle_angle h h₁ h₂, (similar_of_angle_angle h h₁ h₂).angle_eq_all.2.2⟩
/-- Razlaga 3 (izrek SSS): če so razmerja vseh treh parov ustreznih stranic enaka, sta trikotnika podobna.
trditev: MAT-SS-2/podobnost#izrek-sss
besedilo: »Po izreku SSS sta trikotnika podobna, če so razmerja vseh treh parov ustreznih stranic enaka.« -/
theorem izrek_SSS {A B C A' B' C' : P} (h : dist A B ≠ 0) (h' : dist A' B' ≠ 0)
    (e1 : dist A B * dist B' C' = dist B C * dist A' B') (e2 : dist A B * dist C' A' = dist C A * dist A' B') :
    Similar ![A, B, C] ![A', B', C'] :=
  similar_of_dist_mul_eq_dist_mul_eq h h' e1 e2
/-- Razlaga 3 (izrek SKS): nekolinearna trikotnika z enakim razmerjem dveh parov stranic in enakim kotom med njima sta
podobna.
trditev: MAT-SS-2/podobnost#izrek-sks
besedilo: »Po izreku SKS sta podobna, če sta razmerji dveh parov ustreznih stranic enaki in sta enaka kota med tema stranicama.« -/
theorem izrek_SKS {A B C A' B' C' : P} (h : ¬ Collinear ℝ {A, B, C}) (h' : ¬ Collinear ℝ {A', B', C'})
    (hk : ∠ A B C = ∠ A' B' C') (hd : dist A B * dist B' C' = dist B C * dist A' B') :
    Similar ![A, B, C] ![A', B', C'] :=
  similar_of_side_angle_side h h' hk hd

/-! ## Ploščine -/
/-- Pomožna trditev (kosinusni izrek pri obeh trikotnikih): če je a > b ≥ 0 in c, d, k > 0, iz a² = b² + c² − 2bcm in
(ka)² = (kb)² + d² − 2(kb)dm sledi d = kc.
pomozno -/
theorem ssk_racun {a b c d k m : ℝ} (hb : 0 ≤ b) (hab : b < a) (hc : 0 < c) (hd : 0 < d) (hk : 0 < k)
    (h1 : a * a = b * b + c * c - 2 * b * c * m)
    (h2 : k * a * (k * a) = k * b * (k * b) + d * d - 2 * (k * b) * d * m) : d = k * c := by
  have h : (d - k * c) * (k * (a * a - b * b) + c * d) = 0 := by linear_combination k * d * h1 - c * h2
  have hp : 0 < k * (a * a - b * b) + c * d := by
    have : 0 < a * a - b * b := by nlinarith
    positivity
  rcases mul_eq_zero.mp h with h | h
  · linarith
  · exact absurd h hp.ne'
/-- Razlaga 3 (izrek SSK): naj bo a' = k·a, b' = k·b in a > b (a = |BC|, b = |CA|); če sta enaka kota pri A in A', ki
ležita nasproti daljše stranice a oziroma a', sta trikotnika podobna.
trditev: MAT-SS-2/podobnost#izrek-ssk
besedilo: »Po izreku SSK sta podobna, če sta razmerji dveh parov ustreznih stranic enaki in sta enaka kota, ki ležita nasproti daljše od teh dveh stranic.« -/
theorem izrek_SSK {A B C A' B' C' : P} (hAB : A ≠ B) (hAB' : A' ≠ B') (k : ℝ) (hk : 0 < k)
    (ha : dist B' C' = k * dist B C) (hb : dist C' A' = k * dist C A) (hd : dist C A < dist B C)
    (hkot : ∠ C A B = ∠ C' A' B') : Similar ![A', B', C'] ![A, B, C] := by
  have l1 := law_cos C A B
  have l2 := law_cos C' A' B'
  rw [dist_comm C B, dist_comm B A] at l1
  rw [dist_comm C' B', dist_comm B' A', ha, hb, ← hkot] at l2
  have hc := ssk_racun dist_nonneg hd (dist_pos.mpr hAB) (dist_pos.mpr hAB') hk l1 l2
  exact similar_of_dist_mul_eq_dist_mul_eq (dist_ne_zero.mpr hAB') (dist_ne_zero.mpr hAB)
    (by rw [hc, ha]; ring) (by rw [hc, hb]; ring)
example := izrek_SSK (A := (0:ℂ)) (B := Complex.I) (C := 1) (A' := (0:ℂ)) (B' := Complex.I) (C' := 1)
  (hAB := Complex.I_ne_zero.symm) (hAB' := Complex.I_ne_zero.symm) (k := 1) (hk := one_pos) (ha := (one_mul _).symm)
  (hb := (one_mul _).symm) (hd := by
    rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; exact Real.sqrt_lt_sqrt (by simp) (by norm_num)) (hkot := rfl)
/-- Razlaga 4, Drugače: Bolj natančno in Ustno vprašanje 3: ploščina ½·z·v trikotnika z osnovnico z in višino v se pri
k-krat daljših dolžinah pomnoži s k²: ½·(kz)·(kv) = k²·(½·z·v); Premisli 1: 3² = 9; simulacija: 2² = 4, 0,5² = 0,25.
trditev: MAT-SS-2/podobnost#ploscina-k2
besedilo: »Ploščina je zato $\dfrac{k z \cdot k v}{2} = k^2 \cdot \dfrac{z v}{2}$, torej $k^2$-krat večja.« -/
theorem ploscina_k2 :
    (∀ k z v : ℝ, (k * z) * (k * v) / 2 = k ^ 2 * (z * v / 2)) ∧ (3:ℝ) ^ 2 = 9 ∧ (2:ℝ) ^ 2 = 4 ∧
    (0.5:ℝ) ^ 2 = 0.25 :=
  ⟨fun k z v => by ring, by norm_num, by norm_num, by norm_num⟩
/-- Ploščina trikotnika ABC: ½·|AB|·|AC|·sin ∠BAC; `ploscina_osn_vis` pokaže, da je to polovica zmnožka stranice in višine
nanjo. -/
noncomputable def ploscina (A B C : P) : ℝ := dist A B * dist A C * Real.sin (∠ B A C) / 2
/-- D je nožišče višine iz C na premico AB: D leži na premici AB in je CD pravokotna na AB. -/
def Nozisce (A B C D : P) : Prop := D ∈ line[ℝ, A, B] ∧ inner ℝ (C -ᵥ D) (B -ᵥ A) = 0
/-- Pomožna trditev: za w ⊥ u je dolžina višine: ‖u‖·‖w + tu‖·sin∠(u, w + tu) = ‖u‖·‖w‖.
pomozno -/
theorem visina_vek (u w : V) (t : ℝ) (h : inner ℝ w u = 0) :
    Real.sin (InnerProductGeometry.angle u (w + t • u)) * (‖u‖ * ‖w + t • u‖) = ‖u‖ * ‖w‖ := by
  have h' : inner ℝ u w = 0 := by rw [real_inner_comm]; exact h
  rw [InnerProductGeometry.sin_angle_mul_norm_mul_norm]
  simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right, h, h', real_inner_self_eq_norm_sq,
    RCLike.conj_to_real]
  exact (Real.sqrt_eq_iff_eq_sq (by nlinarith [sq_nonneg (‖u‖ * ‖w‖)]) (by positivity)).mpr (by ring)
/-- Ustno vprašanje 3: ploščina trikotnika je polovica zmnožka stranice |AB| in višine |CD| nanjo.
trditev: MAT-SS-2/podobnost#ploscina-osnovnica-visina
besedilo: »Ploščina je polovica zmnožka stranice in višine« -/
theorem ploscina_osn_vis {A B C D : P} (hD : Nozisce A B C D) : ploscina A B C = dist A B * dist C D / 2 := by
  obtain ⟨h1, h2⟩ := hD
  obtain ⟨t, rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp h1
  have e : C -ᵥ A = (C -ᵥ AffineMap.lineMap A B t) + t • (B -ᵥ A) := by
    rw [← AffineMap.lineMap_vsub_left, vsub_add_vsub_cancel]
  have := visina_vek _ _ t h2
  rw [← e, ← dist_eq_norm_vsub', ← dist_eq_norm_vsub', ← dist_eq_norm_vsub] at this
  rw [ploscina, EuclideanGeometry.angle, ← this]; ring
example := ploscina_osn_vis (A := (0:ℂ)) (B := 2) (C := 1 + Complex.I) (D := 1)
  (hD := ⟨mem_affineSpan_pair_iff_exists_lineMap_eq.mpr ⟨1 / 2, by simp [AffineMap.lineMap_apply]⟩, by simp [Complex.inner]⟩)
/-- Razlaga 4: pri podobnih trikotnikih je razmerje ploščin enako kvadratu razmerja dolžin.
trditev: MAT-SS-2/podobnost#razmerje-ploscin
besedilo: »Če je razmerje dolžin $k$, je razmerje ploščin $k^2$.« -/
theorem razmerje_ploscin {A B C A' B' C' : P} (hAB : A ≠ B) (h : Similar ![A', B', C'] ![A, B, C]) (k : ℝ)
    (hk : dist A' B' / dist A B = k) : ploscina A' B' C' = k ^ 2 * ploscina A B C := by
  obtain ⟨r, -, -, e2, e3⟩ := stranice_k h
  have hr : r = k := by rw [← hk, e3]; field_simp [dist_ne_zero.mpr hAB]
  rw [ploscina, ploscina, ← (podobna_koti h).1, e3, dist_comm A' C', e2, dist_comm C A, hr]; ring
example := razmerje_ploscin (A := (1:ℂ)) (B := 0) (C := Complex.I) (hAB := one_ne_zero) (h := Similar.refl _) (k := 1)
  (hk := by simp)
/-- Premisli 1: ploščina kroga se pri 3-krat večjem polmeru (premeru) poveča 3² = 9-krat (mera krogle v ravnini in obrazec
πr²).
trditev: MAT-SS-2/podobnost#premisli1
besedilo: »Približno $9$-krat več. Krog se raztegne $3$-krat v širino in $3$-krat v višino, zato ploščina zraste za $k^2 = 3^2 = 9$.« -/
theorem premisli1 (x : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) :
    MeasureTheory.volume (Metric.closedBall x (3 * r)) = 9 * MeasureTheory.volume (Metric.closedBall x r) ∧
    π * (3 * r) ^ 2 = 3 ^ 2 * (π * r ^ 2) ∧ (3:ℝ) ^ 2 = 9 := by
  refine ⟨?_, by ring, by norm_num⟩
  rw [MeasureTheory.Measure.addHaar_closedBall_mul _ x (by norm_num) hr, finrank_euclideanSpace_fin,
    ← MeasureTheory.Measure.addHaar_closedBall_center MeasureTheory.volume x r]
  norm_num
example := premisli1 0 1 zero_le_one
/-- Ploščina trikotnika z oglišči A, B, C v koordinatah: ½·|(x_B − x_A)(y_C − y_A) − (x_C − x_A)(y_B − y_A)|. -/
noncomputable def pl (A B C : ℝ × ℝ) : ℝ :=
  |(B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)| / 2
/-- Razlaga 8, Primer 5 in Povzetek: središčni razteg s središčem S(x_S, y_S) in koeficientom k slika točko (x, y) v (x_S
+ k(x − x_S), y_S + k(y − y_S)); pri središču v izhodišču v (kx, ky).
trditev: MAT-SS-2/podobnost#razteg-koordinate
besedilo: »$$x' = x_S + k\,(x - x_S), \qquad y' = y_S + k\,(y - y_S)$$ Pri središču v izhodišču je preprosto $T'(kx, ky)$.« -/
theorem razteg_koordinate (xS yS k x y : ℝ) :
    AffineMap.homothety ((xS, yS) : ℝ × ℝ) k (x, y) = (xS + k * (x - xS), yS + k * (y - yS)) ∧
    AffineMap.homothety ((0, 0) : ℝ × ℝ) k (x, y) = (k * x, k * y) := by
  constructor
  · rw [AffineMap.homothety_apply]; ext <;> simp <;> ring
  · rw [AffineMap.homothety_apply]; ext <;> simp
/-- Razlaga 8 in Povzetek: pri središčnem raztegu s koeficientom k se ploščina trikotnika pomnoži s k² (tudi za negativen
k).
trditev: MAT-SS-2/podobnost#ploscina-trikotnika-razteg
besedilo: »ploščina pa se pomnoži s $k^2$.« -/
theorem ploscina_trikotnika_razteg (S A B C : ℝ × ℝ) (k : ℝ) :
    pl (AffineMap.homothety S k A) (AffineMap.homothety S k B) (AffineMap.homothety S k C) = k ^ 2 * pl A B C := by
  simp only [pl, AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
    Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
  rw [show (k * (B.1 - S.1) + S.1 - (k * (A.1 - S.1) + S.1)) * (k * (C.2 - S.2) + S.2 - (k * (A.2 - S.2) + S.2)) -
      (k * (C.1 - S.1) + S.1 - (k * (A.1 - S.1) + S.1)) * (k * (B.2 - S.2) + S.2 - (k * (A.2 - S.2) + S.2)) =
      k ^ 2 * ((B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)) by ring, abs_mul,
    abs_of_nonneg (sq_nonneg k)]
  ring
/-- Razlaga 4 in 8 (ploščina kot mera): pri središčnem raztegu ravnine s koeficientom k se ploščina (Lebesgueova mera)
vsakega lika pomnoži s k².
trditev: MAT-SS-2/podobnost#razteg-ploscina
besedilo: »Slika je podobna liku s koeficientom $|k|$; ploščina se pomnoži s $k^2$.« -/
theorem razteg_ploscina (S : EuclideanSpace ℝ (Fin 2)) (k : ℝ) (s : Set (EuclideanSpace ℝ (Fin 2))) :
    MeasureTheory.volume (AffineMap.homothety S k '' s) = ENNReal.ofReal (k ^ 2) * MeasureTheory.volume s := by
  rw [MeasureTheory.Measure.addHaar_image_homothety, finrank_euclideanSpace_fin, abs_of_nonneg (sq_nonneg k)]

/-! ## Evklidov in višinski izrek -/
/-- Razlaga 5–7, Drugače: Bolj natančno in Ustno vprašanje 2: v trikotniku ABC s pravim kotom pri C naj bo D nožišče
višine na hipotenuzo (D strogo med A in B, ∠ADC = 90°), c = |AB|, a = |BC|, b = |AC|, c_a = |DB|, c_b = |AD|, v_c = |CD|.
Tedaj velja Evklidov izrek a² = c·c_a, b² = c·c_b, višinski izrek v_c² = c_a·c_b, c = c_a + c_b in Pitagorov izrek kot
posledica a² + b² = c(c_a + c_b) = c².
trditev: MAT-SS-2/podobnost#evklid-visinski
besedilo: »$c = c_a + c_b$, višinski izrek $v_c^2 = c_a \cdot c_b$, Evklidov izrek $a^2 = c \cdot c_a$ in $b^2 = c \cdot c_b$« -/
theorem evklid_visinski {A B C D : P} (hD : Sbtw ℝ A D B) (hCD : ∠ A D C = π / 2) (hC : ∠ A C B = π / 2) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist A C ^ 2 = dist A B * dist A D ∧
    dist C D ^ 2 = dist D B * dist A D ∧ dist A B = dist D B + dist A D ∧
    dist B C ^ 2 + dist A C ^ 2 = dist A B * (dist D B + dist A D) ∧
    dist A B * (dist D B + dist A D) = dist A B ^ 2 := by
  have hBD : ∠ B D C = π / 2 := by
    have := angle_add_angle_eq_pi_of_angle_eq_pi C hD.angle₁₂₃_eq_pi
    rw [angle_comm C D A, hCD] at this; rw [angle_comm]; linarith
  have h1 := dist_sq_eq_dist_mul_dist_of_angle_eq_pi_div_two' hD hCD hC
  have h2 := dist_sq_eq_dist_mul_dist_of_angle_eq_pi_div_two' hD.symm hBD (by rw [angle_comm]; exact hC)
  have h3 := dist_sq_eq_dist_mul_dist_of_angle_eq_pi_div_two hD hCD hC
  have h4 := dist_eq_add_dist_of_angle_eq_pi hD.angle₁₂₃_eq_pi
  have e2 : dist B C ^ 2 = dist A B * dist D B := by rw [h2, dist_comm B A, dist_comm B D]
  have e4 : dist A B = dist D B + dist A D := by rw [h4, dist_comm B D]; ring
  refine ⟨e2, h1, by rw [h3, dist_comm B D]; ring, e4, by rw [e2, h1]; ring, by rw [← e4]; ring⟩
/-- Pogoji izreka `evklid_visinski` se dajo izpolniti: v ℂ so A = 0, B = 25, D = 16, C = 16 + 12i (trikotnik z risbe v
razlagi).
pomozno -/
theorem primer_risba :
    Sbtw ℝ (0:ℂ) 16 25 ∧ ∠ (0:ℂ) 16 (16 + 12 * Complex.I) = π / 2 ∧
    ∠ (0:ℂ) (16 + 12 * Complex.I) 25 = π / 2 := by
  refine ⟨⟨⟨16 / 25, ⟨by norm_num, by norm_num⟩, ?_⟩, by norm_num, by norm_num⟩, ?_, ?_⟩
  · rw [AffineMap.lineMap_apply]; apply Complex.ext <;> simp
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]; norm_num
/-- Pravokotni trikotnik ABC s pravim kotom pri C in nožiščem D višine iz C na hipotenuzo AB. -/
def PravokotniVisina (A B C D : P) : Prop := A ≠ C ∧ B ≠ C ∧ ∠ A C B = π / 2 ∧ Nozisce A B C D
/-- Razlaga 5: v pravokotnem trikotniku nožišče D višine iz C leži strogo med A in B, zato hipotenuzo razdeli na odseka
|DB| in |AD| z vsoto |AB|; višina CD je pravokotna na hipotenuzo.
trditev: MAT-SS-2/podobnost#nozisce
besedilo: »Višina iz $C$ seka hipotenuzo v točki $D$ in je dolga $v_c = |CD|$. Točka $D$ razdeli hipotenuzo na dva odseka:« -/
theorem nozisce_med {A B C D : P} (h : PravokotniVisina A B C D) :
    Sbtw ℝ A D B ∧ ∠ A D C = π / 2 ∧ dist A B = dist D B + dist A D := by
  obtain ⟨hA, hB, hC, h1, h2⟩ := h
  obtain ⟨t, rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp h1
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two] at hC
  have hu : 0 < ‖A -ᵥ C‖ ^ 2 := by have := norm_pos_iff.mpr (vsub_ne_zero.mpr hA); positivity
  have hv : 0 < ‖B -ᵥ C‖ ^ 2 := by have := norm_pos_iff.mpr (vsub_ne_zero.mpr hB); positivity
  have hC' : inner ℝ (B -ᵥ C) (A -ᵥ C) = 0 := by rw [real_inner_comm]; exact hC
  have e1 : B -ᵥ A = (B -ᵥ C) - (A -ᵥ C) := (vsub_sub_vsub_cancel_right _ _ _).symm
  have e2 : C -ᵥ AffineMap.lineMap A B t = -((A -ᵥ C) + t • ((B -ᵥ C) - (A -ᵥ C))) := by
    rw [← e1, ← AffineMap.lineMap_vsub_left, add_comm, vsub_add_vsub_cancel, neg_vsub_eq_vsub_rev]
  have ht : t * (‖A -ᵥ C‖ ^ 2 + ‖B -ᵥ C‖ ^ 2) = ‖A -ᵥ C‖ ^ 2 := by
    have h3 := h2
    rw [e2, e1] at h3
    simp only [inner_neg_left, inner_add_left, inner_sub_left, inner_sub_right, inner_smul_left, hC, hC',
      real_inner_self_eq_norm_sq, RCLike.conj_to_real] at h3
    linarith
  have hAB : A ≠ B := by
    rintro rfl
    rw [real_inner_self_eq_norm_sq] at hC; linarith
  have hs : Sbtw ℝ A (AffineMap.lineMap A B t) B := by
    rw [sbtw_lineMap_iff]
    exact ⟨hAB, by by_contra hh; nlinarith [not_lt.mp hh], by by_contra hh; nlinarith [not_lt.mp hh]⟩
  refine ⟨hs, ?_, ?_⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two,
      ← neg_vsub_eq_vsub_rev, AffineMap.lineMap_vsub_left, inner_neg_left, inner_smul_left, real_inner_comm, h2]
    simp
  · have := dist_eq_add_dist_of_angle_eq_pi hs.angle₁₂₃_eq_pi
    rw [this, dist_comm B]; ring
/-- Pravokotni trikotnik ABC (pravi kot pri C, D nožišče višine) z danimi dolžinami c_a = |DB|, c_b = |AD|, v = |CD|, a =
|BC|, b = |AC|, c = |AB|. -/
structure Dolzine (A B C D : P) (ca cb v a b c : ℝ) : Prop where
  tri : PravokotniVisina A B C D
  ca : dist D B = ca
  cb : dist A D = cb
  v : dist C D = v
  a : dist B C = a
  b : dist A C = b
  c : dist A B = c
/-- Pomožna trditev (zgled za izpolnitev predpostavk): v ℂ so A = −c_b, B = c_a, C = vi, D = 0, kjer je v² = c_a·c_b.
pomozno -/
theorem pv_prica (y x v a b c : ℝ) (hc : x + y = c) (hx : 0 < x) (hy : 0 < y) (hv : 0 < v) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : v ^ 2 = x * y) (h1 : a ^ 2 = y ^ 2 + v ^ 2) (h2 : b ^ 2 = x ^ 2 + v ^ 2) :
    Dolzine (⟨-x, 0⟩ : ℂ) ⟨y, 0⟩ ⟨0, v⟩ 0 y x v a b c := by
  subst hc
  refine ⟨⟨by simp [Complex.ext_iff, hx.ne'], by simp [Complex.ext_iff, hy.ne'], ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]; nlinarith
  · refine mem_affineSpan_pair_iff_exists_lineMap_eq.mpr ⟨x / (x + y), ?_⟩
    have : x + y ≠ 0 := by positivity
    rw [AffineMap.lineMap_apply]; apply Complex.ext
    · simp only [vsub_eq_sub, vadd_eq_add, Complex.add_re, Complex.smul_re, smul_eq_mul, Complex.sub_re, Complex.zero_re]
      field_simp; ring
    · simp only [vsub_eq_sub, vadd_eq_add, Complex.add_im, Complex.smul_im, smul_eq_mul, Complex.sub_im, Complex.zero_im]
      ring
  · simp [Complex.inner]
  all_goals
    rw [Complex.dist_eq_re_im]
    refine (Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)).mpr ?_
    first | (simp; done) | (simp; nlinarith)
/-- Trikotnik z odsekoma |DB| = 9, |AD| = 16.
pomozno -/
theorem prica9 : Dolzine (⟨-16, 0⟩ : ℂ) ⟨9, 0⟩ ⟨0, 12⟩ 0 9 16 12 15 20 25 := by apply pv_prica <;> norm_num
/-- Trikotnik s |BC| = 30, |AB| = 50.
pomozno -/
theorem prica30 : Dolzine (⟨-32, 0⟩ : ℂ) ⟨18, 0⟩ ⟨0, 24⟩ 0 18 32 24 30 40 50 := by apply pv_prica <;> norm_num
/-- Trikotnik s |BC| = 6, |AC| = 8.
pomozno -/
theorem prica68 : Dolzine (⟨-6.4, 0⟩ : ℂ) ⟨3.6, 0⟩ ⟨0, 4.8⟩ 0 3.6 6.4 4.8 6 8 10 := by apply pv_prica <;> norm_num
/-- Trikotnik s |CD| = 6, |DB| = 3.
pomozno -/
theorem prica63 : Dolzine (⟨-12, 0⟩ : ℂ) ⟨3, 0⟩ ⟨0, 6⟩ 0 3 12 6 √45 √180 15 := by apply pv_prica <;> norm_num
example := nozisce_med (h := prica9.tri)
/-- Pomožna trditev: nenegativni števili z enakima kvadratoma sta enaki.
pomozno -/
theorem iz_kvadratov {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x ^ 2 = y ^ 2) : x = y :=
  (pow_left_inj₀ hx hy two_ne_zero).mp h
/-- Razlaga 5 in Drugače: Bolj natančno, Na sliki: višina na hipotenuzo razdeli pravokotni trikotnik ABC na trikotnika, ki
sta podobna drug drugemu in velikemu: △ABC ∼ △CBD, △ABC ∼ △ACD in △ACD ∼ △CBD.
trditev: MAT-SS-2/podobnost#trije-podobni
besedilo: »Višina razdeli trikotnik na dva manjša pravokotna trikotnika, ki sta podobna drug drugemu in tudi velikemu trikotniku.« -/
theorem trije_podobni {A B C D : P} (hD : Sbtw ℝ A D B) (hCD : ∠ A D C = π / 2) (hC : ∠ A C B = π / 2) :
    Similar ![A, B, C] ![C, B, D] ∧ Similar ![A, B, C] ![A, C, D] ∧ Similar ![A, C, D] ![C, B, D] := by
  obtain ⟨ea, eb, ev, ec, -, -⟩ := evklid_visinski hD hCD hC
  have hca : 0 < dist D B := dist_pos.mpr hD.ne_right
  have hcb : 0 < dist A D := dist_pos.mpr hD.left_ne
  have hc : 0 < dist A B := by rw [ec]; linarith
  have ha : 0 < dist B C := by
    have : 0 < dist B C ^ 2 := by rw [ea]; positivity
    exact lt_of_le_of_ne dist_nonneg (fun h => by rw [← h] at this; norm_num at this)
  have hb : 0 < dist A C := by
    have : 0 < dist A C ^ 2 := by rw [eb]; positivity
    exact lt_of_le_of_ne dist_nonneg (fun h => by rw [← h] at this; norm_num at this)
  have hv := dist_nonneg (x := C) (y := D)
  -- c·v = a·b
  have k1 : dist A B * dist C D = dist B C * dist A C := iz_kvadratov (by positivity) (by positivity)
    (by rw [mul_pow, mul_pow, ev, ea, eb]; ring)
  -- b·c_a = v·a
  have k2 : dist A C * dist D B = dist C D * dist B C := iz_kvadratov (by positivity) (by positivity)
    (by rw [mul_pow, mul_pow, ev, ea, eb]; ring)
  -- b·v = c_b·a
  have k3 : dist A C * dist C D = dist A D * dist B C := iz_kvadratov (by positivity) (by positivity)
    (by rw [mul_pow, mul_pow, ev, ea, eb]; ring)
  refine ⟨?_, ?_, ?_⟩
  · refine similar_of_dist_mul_eq_dist_mul_eq hc.ne' (by rw [dist_comm]; exact ha.ne') ?_ ?_
    · rw [dist_comm C B, dist_comm B D]; nlinarith [ea]
    · rw [dist_comm D C, dist_comm C A, dist_comm C B]; linarith [k1]
  · refine similar_of_dist_mul_eq_dist_mul_eq hc.ne' hb.ne' ?_ ?_
    · linarith [k1]
    · rw [dist_comm D A, dist_comm C A]; nlinarith [eb]
  · refine similar_of_dist_mul_eq_dist_mul_eq hb.ne' (by rw [dist_comm]; exact ha.ne') ?_ ?_
    · rw [dist_comm C B, dist_comm B D]; linarith [k2]
    · rw [dist_comm D C, dist_comm D A, dist_comm C B]; linarith [k3]
/-- Predpostavke trditve `trije_podobni` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  trije_podobni (hD := primer_risba.1) (hCD := primer_risba.2.1) (hC := primer_risba.2.2)
/-- Zveze v pravokotnem trikotniku ABC z nožiščem D višine iz C: c = c_a + c_b, v_c² = c_a·c_b, a² = c·c_a, b² = c·c_b, a²
+ b² = c², podobnosti △ABC ∼ △CBD, △ABC ∼ △ACD, △ACD ∼ △CBD, prava kota pri D in pozitivne dolžine. -/
structure Zveze (A B C D : P) : Prop where
  c : dist A B = dist D B + dist A D
  v : dist C D ^ 2 = dist D B * dist A D
  a : dist B C ^ 2 = dist A B * dist D B
  b : dist A C ^ 2 = dist A B * dist A D
  pit : dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2
  sB : Similar ![A, B, C] ![C, B, D]
  sA : Similar ![A, B, C] ![A, C, D]
  sD : Similar ![A, C, D] ![C, B, D]
  kD : ∠ A D C = π / 2
  kD' : ∠ B D C = π / 2
  pca : 0 < dist D B
  pcb : 0 < dist A D
  pc : 0 < dist A B
  pa : 0 < dist B C
  pb : 0 < dist A C
  pv : 0 < dist C D
/-- Pomožna trditev: vse zveze veljajo v vsakem pravokotnem trikotniku z višino na hipotenuzo.
pomozno -/
theorem zveze {A B C D : P} (h : PravokotniVisina A B C D) : Zveze A B C D := by
  obtain ⟨hs, hD, hc⟩ := nozisce_med h
  obtain ⟨hA, hB, hC, -⟩ := h
  obtain ⟨ea, eb, ev, -, e1, e2⟩ := evklid_visinski hs hD hC
  obtain ⟨s1, s2, s3⟩ := trije_podobni hs hD hC
  have h1 : 0 < dist D B := dist_pos.mpr hs.ne_right
  have h2 : 0 < dist A D := dist_pos.mpr hs.left_ne
  have hv : 0 < dist C D := by
    refine lt_of_le_of_ne dist_nonneg fun hh => ?_
    rw [← hh] at ev; nlinarith [mul_pos h1 h2]
  refine ⟨hc, ev, ea, eb, e1.trans e2, s1, s2, s3, hD, ?_, h1, h2, by rw [hc]; positivity, dist_pos.mpr hB,
    dist_pos.mpr hA, hv⟩
  have := s1.angle_eq_all.2.1
  rw [← this, angle_comm, hC]
/-- Drugače: Na sliki: koti treh trikotnikov (α pri A, β pri B): α + β = 90°, v △ACD sta kota pri A in C enaka α in β, v
△CBD sta kota pri C in B enaka α in β; tretji kot je v vseh treh 90°.
trditev: MAT-SS-2/podobnost#koti-treh
besedilo: »Vsi trije imajo enake kote $\alpha$, $\beta$ in $90^\circ$« -/
theorem koti_treh {A B C D : P} (h : PravokotniVisina A B C D) :
    ∠ B A C + ∠ A B C = π / 2 ∧ ∠ D A C = ∠ B A C ∧ ∠ A C D = ∠ A B C ∧ ∠ D B C = ∠ A B C ∧ ∠ D C B = ∠ B A C ∧
    ∠ A C B = π / 2 ∧ ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 := by
  have z := zveze h
  obtain ⟨a1, -, a3⟩ := z.sA.angle_eq_all
  obtain ⟨b1, -, b3⟩ := z.sB.angle_eq_all
  have s := angle_add_angle_add_angle_eq_pi C (dist_pos.mp z.pc).symm
  rw [angle_comm B C A, h.2.2.1, angle_comm C A B] at s
  exact ⟨by linarith, by rw [← a3, angle_comm], a1.symm, by rw [angle_comm, ← b1], by rw [← b3, angle_comm], h.2.2.1,
    z.kD, z.kD'⟩
example := koti_treh (h := prica9.tri)
/-- Pomožna trditev: nenegativna dolžina x z x² = m = n² (n ≥ 0) je x = n = √m.
pomozno -/
theorem kvd {x n m : ℝ} (hx : 0 ≤ x) (hn : 0 ≤ n) (h : x ^ 2 = m) (e : m = n ^ 2) : x = √m ∧ x = n :=
  ⟨by rw [← h, Real.sqrt_sq hx], iz_kvadratov hx hn (h.trans e)⟩
/-- Razlaga 6 (Evklidov izrek): v pravokotnem trikotniku je a² = c·c_a in b² = c·c_b.
trditev: MAT-SS-2/podobnost#evklidov-izrek
besedilo: »$$a^2 = c \cdot c_a, \qquad b^2 = c \cdot c_b$$« -/
theorem evklidov_izrek {A B C D : P} (h : PravokotniVisina A B C D) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist A C ^ 2 = dist A B * dist A D := ⟨(zveze h).a, (zveze h).b⟩
example := evklidov_izrek (h := prica9.tri)
/-- Povzetek (Evklidov izrek): a² = c·c_a, b² = c·c_b, zato (koren) a = √(c·c_a) in b = √(c·c_b).
trditev: MAT-SS-2/podobnost#evklidov-izrek-povzetek
besedilo: »$$a^2 = c \cdot c_a, \quad b^2 = c \cdot c_b$$« -/
theorem evklidov_povzetek {A B C D : P} (h : PravokotniVisina A B C D) :
    (dist B C ^ 2 = dist A B * dist D B ∧ dist A C ^ 2 = dist A B * dist A D) ∧
    dist B C = √(dist A B * dist D B) ∧ dist A C = √(dist A B * dist A D) :=
  ⟨evklidov_izrek h, by rw [← (zveze h).a, Real.sqrt_sq dist_nonneg], by
    rw [← (zveze h).b, Real.sqrt_sq dist_nonneg]⟩
example := evklidov_povzetek (h := prica9.tri)
/-- Ponovitev (Evklidov izrek): a² = c·c_a in b² = c·c_b.
trditev: MAT-SS-2/podobnost#evklidov-izrek-ponovitev
besedilo: »$a^2 = c \cdot c_a$, $\;b^2 = c \cdot c_b$« -/
theorem evklidov_ponovitev {A B C D : P} (h : PravokotniVisina A B C D) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist A C ^ 2 = dist A B * dist A D := evklidov_izrek h
example := evklidov_ponovitev (h := prica9.tri)
/-- Razlaga 7 (višinski izrek), Povzetek in Ponovitev: kvadrat višine na hipotenuzo je zmnožek odsekov, v_c² = c_a·c_b.
trditev: MAT-SS-2/podobnost#visinski-izrek
besedilo: »$v_c^2 = c_a \cdot c_b$« -/
theorem visinski_izrek {A B C D : P} (h : PravokotniVisina A B C D) : dist C D ^ 2 = dist D B * dist A D :=
  (zveze h).v
example := visinski_izrek (h := prica9.tri)
/-- Razlaga 7 (risba) in Preveri se 1: 15² = 25·9, 20² = 25·16 in 12² = 9·16.
trditev: MAT-SS-2/podobnost#risba
besedilo: »Na risbi zgoraj: $15^2 = 25 \cdot 9$, $20^2 = 25 \cdot 16$ in $12^2 = 9 \cdot 16$.« -/
theorem risba : (15:ℝ) ^ 2 = 25 * 9 ∧ (20:ℝ) ^ 2 = 25 * 16 ∧ (12:ℝ) ^ 2 = 9 * 16 := by norm_num
/-- Razlaga 7, Premisli 2: če je c_a = c_b, je iz v_c² = c_a·c_b višina v_c = c_a, iz a² = c·c_a = b² pa a = b (enakokraki
pravokotni trikotnik).
trditev: MAT-SS-2/podobnost#premisli2
besedilo: »Iz $v_c^2 = c_a \cdot c_a = c_a^2$ sledi $v_c = c_a$: višina je enako dolga kot vsak odsek. Kateti sta enaki ($a^2 = c \cdot c_a = b^2$)« -/
theorem premisli2 (a b c ca cb v : ℝ) (hv : 0 ≤ v) (hca : 0 ≤ ca) (ha : 0 ≤ a) (hb : 0 ≤ b) (he : ca = cb)
    (h1 : v ^ 2 = ca * cb) (h2 : a ^ 2 = c * ca) (h3 : b ^ 2 = c * cb) : v = ca ∧ a = b :=
  ⟨iz_kvadratov hv hca (by rw [h1, he]; ring), iz_kvadratov ha hb (by rw [h2, h3, he])⟩
/-- Predpostavke trditve `premisli2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 1 / 2 ∧ (0:ℝ) ≤ 1 ∧ (1 / 2 : ℝ) = 1 / 2 ∧ (1 / 2 : ℝ) ^ 2 = 1 / 2 * (1 / 2) ∧ (1:ℝ) ^ 2 = 2 * (1 / 2) := by norm_num
  premisli2 1 1 2 (1 / 2) (1 / 2) (1 / 2) w.1 w.1 w.2.1 w.2.1 w.2.2.1 w.2.2.2.1 w.2.2.2.2 w.2.2.2.2
/-- Razlaga 7, Premisli 2: v enakokrakem pravokotnem trikotniku (|CA| = |CB|, pravi kot pri C) sta kota ob hipotenuzi
enaka (kota ob osnovnici enakokrakega trikotnika) in skupaj merita π − π/2, zato je vsak π/4 = 45°.
trditev: MAT-SS-2/podobnost#premisli2-koti
besedilo: »zato je trikotnik enakokrak pravokotni, kota ob hipotenuzi sta $45^\circ$.« -/
theorem premisli2_koti {A B C : P} (hA : A ≠ C) (hd : dist C A = dist C B) (hC : ∠ A C B = π / 2) :
    ∠ C A B = π / 4 ∧ ∠ C B A = π / 4 := by
  have he := angle_eq_angle_of_dist_eq hd
  have hs := angle_add_angle_add_angle_eq_pi B hA
  rw [angle_comm A B C, angle_comm B C A, hC, ← he] at hs
  exact ⟨by linarith, by rw [← he]; linarith⟩
/-- Predpostavke trditve `premisli2_koti` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℂ) ≠ 0 ∧ dist (0:ℂ) 1 = dist (0:ℂ) Complex.I ∧ ∠ (1:ℂ) 0 Complex.I = π / 2 :=
    ⟨one_ne_zero, by simp [dist_eq_norm], primer_pravi_kot⟩
  premisli2_koti (hA := w.1) (hd := w.2.1) (hC := w.2.2)

/-! ## Središčni razteg -/
/-- Pomožna trditev: v pravokotnem koordinatnem sistemu je razteg točke T točka S + k(T − S).
pomozno -/
theorem razteg_vek (S T : P) (k : ℝ) : AffineMap.homothety S k T = k • (T -ᵥ S) +ᵥ S := AffineMap.homothety_apply S k T
/-- Pomožna trditev: kv − v = (k − 1)v.
pomozno -/
theorem sub_smul_one (k : ℝ) (v : V) : (k - 1) • v = k • v - v := by rw [sub_smul, one_smul]
/-- Razlaga 8: slika T' točke T pri središčnem raztegu s središčem S leži na premici ST.
trditev: MAT-SS-2/podobnost#razteg-premica
besedilo: »**Središčni razteg** vsaki točki $T$ priredi točko $T'$ na premici $ST$« -/
theorem razteg_premica (S T : P) (k : ℝ) : AffineMap.homothety S k T ∈ line[ℝ, S, T] := by
  rw [AffineMap.homothety_eq_lineMap]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _
/-- Razlaga 8, Povzetek in Ponovitev: |ST'| = |k|·|ST|.
trditev: MAT-SS-2/podobnost#razteg-razdalja
besedilo: »$|ST'| = |k| \cdot |ST|$« -/
theorem razteg_razdalja (S T : P) (k : ℝ) : dist S (AffineMap.homothety S k T) = |k| * dist S T := by
  rw [dist_comm, dist_homothety_center, Real.norm_eq_abs]
/-- Razlaga 8: pri k > 0 leži T' na poltraku ST (vektorja ST in ST' imata isto smer), pri k < 0 (in T ≠ S) leži S strogo
med T in T'; S se preslika vase, pri k ≠ 1 pa se nobena druga točka ne preslika vase.
trditev: MAT-SS-2/podobnost#razteg-stran
besedilo: »Pri $k > 0$ leži $T'$ na isti strani središča kot $T$ (na poltraku $ST$), pri $k < 0$ na nasprotni strani. Središče $S$ se preslika samo vase.« -/
theorem razteg_stran (S T : P) (k : ℝ) :
    (0 < k → SameRay ℝ (T -ᵥ S) (AffineMap.homothety S k T -ᵥ S)) ∧
    (k < 0 → T ≠ S → Sbtw ℝ T S (AffineMap.homothety S k T)) ∧
    AffineMap.homothety S k S = S ∧ (k ≠ 1 → AffineMap.homothety S k T = T → T = S) := by
  refine ⟨fun hk => ?_, fun hk hT => ?_, AffineMap.homothety_apply_same S k, fun hk hT => ?_⟩
  · rw [razteg_vek, vadd_vsub]; exact SameRay.sameRay_pos_smul_right _ hk
  · have e : AffineMap.lineMap T (AffineMap.homothety S k T) (1 / (1 - k)) = S := by
      rw [AffineMap.lineMap_apply, razteg_vek, vadd_vsub_assoc, ← neg_vsub_eq_vsub_rev T S, ← sub_eq_add_neg,
        ← sub_smul_one, smul_smul, show 1 / (1 - k) * (k - 1) = -1 by
          have : 1 - k ≠ 0 := by linarith
          field_simp; ring, neg_one_smul, neg_vsub_eq_vsub_rev, vsub_vadd]
    have hne : T ≠ AffineMap.homothety S k T := by
      intro hh
      rw [← hh, AffineMap.lineMap_same_apply] at e; exact hT e
    have hs : Sbtw ℝ T (AffineMap.lineMap T (AffineMap.homothety S k T) (1 / (1 - k))) (AffineMap.homothety S k T) :=
      sbtw_lineMap_iff.mpr ⟨hne, by have : 0 < 1 - k := by linarith
                                    positivity, by rw [div_lt_one (by linarith)]; linarith⟩
    rwa [e] at hs
  · rw [razteg_vek, eq_comm, eq_vadd_iff_vsub_eq, eq_comm, ← sub_eq_zero, ← sub_smul_one] at hT
    exact vsub_eq_zero_iff_eq.mp ((smul_eq_zero.mp hT).resolve_left (sub_ne_zero.mpr hk))
example := ((razteg_stran (0:ℂ) 1 2).1) (by norm_num)
example := ((razteg_stran (0:ℂ) 1 (-1)).2.1) (by norm_num) one_ne_zero
/-- Povzetek: pri k < 0 (in T ≠ S) leži središče S strogo med T in T'.
trditev: MAT-SS-2/podobnost#razteg-negativen
besedilo: »Pri $k < 0$ je $T'$ na drugi strani $S$.« -/
theorem razteg_negativen {S T : P} {k : ℝ} (hk : k < 0) (hT : T ≠ S) : Sbtw ℝ T S (AffineMap.homothety S k T) :=
  (razteg_stran S T k).2.1 hk hT
example := razteg_negativen (S := (0:ℂ)) (T := 1) (k := -1) (hk := by norm_num) (hT := one_ne_zero)
/-- Razlaga 8: pri |k| > 1 se vsaka razdalja med različnima točkama poveča, pri |k| < 1 pomanjša, pri k = 1 ostane vse na
mestu, pri k = −1 je razteg zrcaljenje čez točko S.
trditev: MAT-SS-2/podobnost#razteg-velikost
besedilo: »Pri $|k| > 1$ se lik poveča, pri $|k| < 1$ se pomanjša. Pri $k = 1$ ostane vse na mestu, pri $k = -1$ je razteg zrcaljenje čez točko $S$.« -/
theorem razteg_velikost (S : P) (k : ℝ) :
    (1 < |k| → ∀ A B : P, A ≠ B → dist A B < dist (AffineMap.homothety S k A) (AffineMap.homothety S k B)) ∧
    (|k| < 1 → ∀ A B : P, A ≠ B → dist (AffineMap.homothety S k A) (AffineMap.homothety S k B) < dist A B) ∧
    (∀ T : P, AffineMap.homothety S (1:ℝ) T = T) ∧
    (∀ T : P, AffineMap.homothety S (-1:ℝ) T = Equiv.pointReflection S T) := by
  refine ⟨fun hk A B h => ?_, fun hk A B h => ?_, fun T => by simp, fun T => ?_⟩
  · rw [dist_homothety, Real.norm_eq_abs]; nlinarith [dist_pos.mpr h]
  · rw [dist_homothety, Real.norm_eq_abs]; nlinarith [dist_pos.mpr h]
  · rw [razteg_vek, Equiv.pointReflection_apply]; simp [neg_vsub_eq_vsub_rev]
example := ((razteg_velikost (0:ℂ) 2).1) (by norm_num) (0:ℂ) 1 zero_ne_one
example := ((razteg_velikost (0:ℂ) (1 / 2)).2.1) (by rw [abs_of_pos] <;> norm_num) (0:ℂ) 1 zero_ne_one
/-- Razlaga 8: koordinati slike točke T(x, y) pri središču S(x_S, y_S).
trditev: MAT-SS-2/podobnost#razteg-obrazec
besedilo: »$$x' = x_S + k\,(x - x_S), \qquad y' = y_S + k\,(y - y_S)$$« -/
theorem razteg_obrazec (S T : ℝ × ℝ) (k : ℝ) : (AffineMap.homothety S k T).1 = S.1 + k * (T.1 - S.1) ∧
    (AffineMap.homothety S k T).2 = S.2 + k * (T.2 - S.2) := by
  rw [(razteg_koordinate S.1 S.2 k T.1 T.2).1]; exact ⟨rfl, rfl⟩
/-- Razlaga 8 in Povzetek: središčni razteg s središčem S in koeficientom k: |ST'| = |k|·|ST|, daljica se preslika v
|k|-krat daljšo (|A'B'| = |k|·|AB|) in je z njo vzporedna (A'B'→ = k·AB→), S se preslika vase, ST'→ = k·ST→ (pri k > 0 na
poltraku ST, pri k < 0 na nasprotni strani), pri k = 1 ostane vse na mestu, pri k = −1 je razteg zrcaljenje čez točko S.
trditev: MAT-SS-2/podobnost#razteg
besedilo: »Daljica se preslika v vzporedno daljico, ki je $|k|$-krat daljša: $|A'B'| = |k| \cdot |AB|$.« -/
theorem razteg (S T A B : P) (k : ℝ) :
    dist (AffineMap.homothety S k T) S = |k| * dist S T ∧
    dist (AffineMap.homothety S k A) (AffineMap.homothety S k B) = |k| * dist A B ∧
    AffineMap.homothety S k B -ᵥ AffineMap.homothety S k A = k • (B -ᵥ A) ∧
    AffineMap.homothety S k S = S ∧ AffineMap.homothety S k T -ᵥ S = k • (T -ᵥ S) ∧
    AffineMap.homothety S (1:ℝ) T = T ∧ AffineMap.homothety S (-1:ℝ) T = Equiv.pointReflection S T := by
  refine ⟨by rw [dist_homothety_center, Real.norm_eq_abs], by rw [dist_homothety, Real.norm_eq_abs],
    by rw [AffineMap.homothety_apply, AffineMap.homothety_apply, vadd_vsub_vadd_cancel_right, ← smul_sub,
      vsub_sub_vsub_cancel_right],
    AffineMap.homothety_apply_same S k, by rw [AffineMap.homothety_apply, vadd_vsub], by simp, ?_⟩
  rw [AffineMap.homothety_apply, Equiv.pointReflection_apply]
  simp [neg_vsub_eq_vsub_rev]
/-- Razlaga 8 in Povzetek: za k ≠ 0 je slika trikotnika pri središčnem raztegu podobna trikotniku s koeficientom |k|, zato
se koti ohranijo.
trditev: MAT-SS-2/podobnost#razteg-podobnost
besedilo: »Zato je slika lika podobna liku s koeficientom podobnosti $|k|$« -/
theorem razteg_podobnost (S A B C : P) (k : ℝ) (hk : k ≠ 0) :
    Similar ![AffineMap.homothety S k A, AffineMap.homothety S k B, AffineMap.homothety S k C] ![A, B, C] ∧
    ∠ (AffineMap.homothety S k A) (AffineMap.homothety S k B) (AffineMap.homothety S k C) = ∠ A B C := by
  have hs : Similar ![AffineMap.homothety S k A, AffineMap.homothety S k B, AffineMap.homothety S k C]
      ![A, B, C] := by
    rw [similar_iff_exists_pos_dist_eq]
    refine ⟨|k|, abs_pos.mpr hk, fun i j => ?_⟩
    fin_cases i <;> fin_cases j <;> simp [dist_homothety, Real.norm_eq_abs]
  exact ⟨hs, hs.angle_eq⟩
/-- Predpostavke trditve `razteg_podobnost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  razteg_podobnost (0:ℂ) 0 0 0 2 (by norm_num)
/-- Razlaga 8 (slika): pri središču v izhodišču se A(2, 1), B(4, 1), C(3, 3) pri k = 2 preslikajo v (4, 2), (8, 2), (6,
6), pri k = −1/2 pa v (−1; −0,5), (−2; −0,5), (−1,5; −1,5).
trditev: MAT-SS-2/podobnost#slika-razteg
besedilo: »Na risbi je središče v izhodišču: večji trikotnik je slika trikotnika $ABC$ pri $k = 2$, manjši na drugi strani središča pri $k = -\frac{1}{2}$.« -/
theorem slika_razteg :
    ((2:ℝ) * 2, (2:ℝ) * 1) = (4, 2) ∧ ((2:ℝ) * 4, (2:ℝ) * 1) = (8, 2) ∧ ((2:ℝ) * 3, (2:ℝ) * 3) = (6, 6) ∧
    ((-1 / 2 : ℝ) * 2, (-1 / 2 : ℝ) * 1) = (-1, -0.5) ∧ ((-1 / 2 : ℝ) * 4, (-1 / 2 : ℝ) * 1) = (-2, -0.5) ∧
    ((-1 / 2 : ℝ) * 3, (-1 / 2 : ℝ) * 3) = (-1.5, -1.5) := by
  norm_num

/-! ## Rešeni primeri -/
/-- Primer 1 in Ponovitev: za trikotnik A'B'C', podoben trikotniku ABC s paroma različnimi oglišči, so razmerja ustreznih
stranic enaka: a'/a = b'/b = c'/c = k.
trditev: MAT-SS-2/podobnost#razmerje-k
besedilo: »$\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c} = k$« -/
theorem razmerje_k {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A)
    (h : Similar ![A', B', C'] ![A, B, C]) :
    ∃ k : ℝ, 0 < k ∧ dist B' C' / dist B C = k ∧ dist C' A' / dist C A = k ∧ dist A' B' / dist A B = k  := by
  obtain ⟨k, hk, e1, e2, e3⟩ := stranice_k h
  refine ⟨k, hk, ?_, ?_, ?_⟩
  · rw [e1, mul_div_assoc, div_self (dist_ne_zero.mpr hBC), mul_one]
  · rw [e2, mul_div_assoc, div_self (dist_ne_zero.mpr hCA), mul_one]
  · rw [e3, mul_div_assoc, div_self (dist_ne_zero.mpr hAB), mul_one]
example := razmerje_k (A := (1:ℂ)) (B := 0) (C := Complex.I) (hAB := one_ne_zero) (hBC := Complex.I_ne_zero.symm)
  (hCA := by simp [Complex.ext_iff]) (h := Similar.refl _)
/-- Primer 1 (obrazec): pri podobnih trikotnikih je s k = a'/a tudi b' = k·b in c' = k·c.
trditev: MAT-SS-2/podobnost#primer1-obrazec
besedilo: »$k = \dfrac{a'}{a}$, nato $b' = k \cdot b$ in $c' = k \cdot c$« -/
theorem primer1_obrazec {A B C A' B' C' : P} (hBC : B ≠ C) (h : Similar ![A', B', C'] ![A, B, C]) (k : ℝ)
    (hk : k = dist B' C' / dist B C) : dist C' A' = k * dist C A ∧ dist A' B' = k * dist A B := by
  obtain ⟨r, -, e1, e2, e3⟩ := stranice_k h
  have : k = r := by rw [hk, e1]; field_simp [dist_ne_zero.mpr hBC]
  rw [this]; exact ⟨e2, e3⟩
example := primer1_obrazec (A := (1:ℂ)) (B := 0) (C := Complex.I) (hBC := Complex.I_ne_zero.symm) (h := Similar.refl _)
  (k := 1) (hk := by simp)
/-- Podatki primera 1: podobna trikotnika, a = 4, b = 6, c = 8, a' = 10. -/
structure Podatki1 (A B C A' B' C' : P) : Prop where
  sim : Similar ![A', B', C'] ![A, B, C]
  a : dist B C = 4
  b : dist C A = 6
  c : dist A B = 8
  a' : dist B' C' = 10
/-- Pomožna trditev: tak par trikotnikov obstaja (v ℂ: C = 0, B = 4, A = −1,5 + √33,75·i, slika pri raztegu z 2,5).
pomozno -/
theorem podatki1_obstaja : Podatki1 (⟨-1.5, √33.75⟩ : ℂ) 4 0 (AffineMap.homothety (0:ℂ) (2.5:ℝ) (⟨-1.5, √33.75⟩ : ℂ))
    (AffineMap.homothety (0:ℂ) (2.5:ℝ) (4:ℂ)) (AffineMap.homothety (0:ℂ) (2.5:ℝ) (0:ℂ)) := by
  have hs : (√33.75) ^ 2 = (33.75:ℝ) := Real.sq_sqrt (by norm_num)
  refine ⟨(razteg_podobnost (0:ℂ) _ _ _ 2.5 (by norm_num)).1, by simp, ?_, ?_, ?_⟩
  · rw [Complex.dist_eq_re_im]
    refine (Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)).mpr ?_
    simp [hs]; norm_num
  · rw [Complex.dist_eq_re_im]
    refine (Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)).mpr ?_
    simp [hs]; norm_num
  · rw [dist_homothety, Real.norm_eq_abs, abs_of_pos (by norm_num)]; simp; norm_num
/-- Primer 1, korak 1: k = a'/a = 10/4 = 2,5.
trditev: MAT-SS-2/podobnost#primer1-k
besedilo: »je $k = \dfrac{a'}{a} = \dfrac{10}{4} = 2{,}5$« -/
theorem primer1_k {A B C A' B' C' : P} (h : Podatki1 A B C A' B' C') :
    dist B' C' / dist B C = 10 / 4 ∧ (10:ℝ) / 4 = 2.5 ∧ dist B' C' = 2.5 * dist B C := by
  rw [h.a, h.a']; norm_num
example := primer1_k (h := podatki1_obstaja)
/-- Primer 1, korak 2: b' = k·b = 2,5·6 = 15.
trditev: MAT-SS-2/podobnost#primer1-b
besedilo: »Vse stranice se povečajo z istim faktorjem: $b' = k \cdot b = 2{,}5 \cdot 6 = 15\,\text{cm}$.« -/
theorem primer1_b {A B C A' B' C' : P} (h : Podatki1 A B C A' B' C') :
    (∃ k : ℝ, dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A ∧ dist A' B' = k * dist A B) ∧
    dist C' A' = 2.5 * dist C A ∧ dist C' A' = 2.5 * 6 ∧ dist C' A' = 15 := by
  obtain ⟨k, -, e⟩ := stranice_k h.sim
  have hk : k = 2.5 := by have := e.1; rw [h.a, h.a'] at this; linarith
  refine ⟨⟨k, e⟩, ?_⟩
  rw [e.2.1, h.b, hk]; norm_num
example := primer1_b (h := podatki1_obstaja)
/-- Primer 1, korak 3: c' = 2,5·8 = 20.
trditev: MAT-SS-2/podobnost#primer1-c
besedilo: »Podobno $c' = 2{,}5 \cdot 8 = 20\,\text{cm}$.« -/
theorem primer1_c {A B C A' B' C' : P} (h : Podatki1 A B C A' B' C') :
    dist A' B' = 2.5 * dist A B ∧ dist A' B' = 2.5 * 8 ∧ dist A' B' = 20 := by
  obtain ⟨k, -, e⟩ := stranice_k h.sim
  have hk : k = 2.5 := by have := e.1; rw [h.a, h.a'] at this; linarith
  rw [e.2.2, h.c, hk]; norm_num
example := primer1_c (h := podatki1_obstaja)
/-- Primer 1, korak 4 (preizkus): b'/b = 15/6 = 2,5 in c'/c = 20/8 = 2,5.
trditev: MAT-SS-2/podobnost#primer1-preizkus
besedilo: »Preverimo: $\dfrac{15}{6} = 2{,}5$ in $\dfrac{20}{8} = 2{,}5$.« -/
theorem primer1_preizkus {A B C A' B' C' : P} (h : Podatki1 A B C A' B' C') :
    dist C' A' / dist C A = 15 / 6 ∧ (15:ℝ) / 6 = 2.5 ∧ dist A' B' / dist A B = 20 / 8 ∧ (20:ℝ) / 8 = 2.5 := by
  rw [(primer1_b h).2.2.2, (primer1_c h).2.2, h.b, h.c]; norm_num
example := primer1_preizkus (h := podatki1_obstaja)
/-- Primer 1: k = a'/a = 10/4 = 2,5, b' = 2,5·6 = 15 cm, c' = 2,5·8 = 20 cm; preizkus 15/6 = 20/8 = 2,5; iz b'/b = a'/a
sledi b' = 15 (enolično).
trditev: MAT-SS-2/podobnost#primer1
besedilo: »Odgovor: $b' = 15\,\text{cm}$ in $c' = 20\,\text{cm}$.« -/
theorem primer1 :
    (10:ℝ) / 4 = 2.5 ∧ (2.5:ℝ) * 6 = 15 ∧ (2.5:ℝ) * 8 = 20 ∧ (15:ℝ) / 6 = 2.5 ∧ (20:ℝ) / 8 = 2.5 ∧
    ∀ b' c' : ℝ, b' / 6 = 10 / 4 → c' / 8 = 10 / 4 → b' = 15 ∧ c' = 20 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun b' c' h1 h2 => ⟨?_, ?_⟩⟩
  · field_simp at h1; linarith
  · field_simp at h2; linarith
/-- Pomožna trditev (vzporednica v trikotniku): če K leži med O in K', L med O in L', točke O, K', L' niso na isti premici
in je KL ∥ K'L', sta K in L sliki točk K' in L' pri istem raztegu s središčem O.
pomozno -/
theorem vzporednica {O K L K' L' : P} (h : ¬ Collinear ℝ {O, K', L'}) (h1 : Sbtw ℝ O K K') (h2 : Sbtw ℝ O L L')
    (hp : (line[ℝ, K, L]).Parallel (line[ℝ, K', L'])) :
    ∃ r : ℝ, 0 < r ∧ K = AffineMap.homothety O r K' ∧ L = AffineMap.homothety O r L' := by
  have hL : L' -ᵥ O ≠ 0 := vsub_ne_zero.mpr h2.left_ne_right.symm
  have hO := h1.ne_left
  obtain ⟨⟨s, ⟨hs, -⟩, rfl⟩, -, -⟩ := h1
  obtain ⟨⟨t, -, rfl⟩, -, -⟩ := h2
  have hm := vsub_mem_vectorSpan_pair ℝ (AffineMap.lineMap O K' s) (AffineMap.lineMap O L' t)
  rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq] at hp
  rw [hp, mem_vectorSpan_pair] at hm
  obtain ⟨c, hc⟩ := hm
  have e : (c - s) • (K' -ᵥ O) = (c - t) • (L' -ᵥ O) := by
    rw [AffineMap.lineMap_apply, AffineMap.lineMap_apply, vadd_vsub_vadd_cancel_right,
      ← vsub_sub_vsub_cancel_right K' L' O, smul_sub, sub_eq_sub_iff_add_eq_add] at hc
    rw [sub_smul, sub_smul, sub_eq_sub_iff_add_eq_add, hc, add_comm]
  have e1 : c = s := by
    by_contra hh
    have hh := sub_ne_zero.mpr hh
    refine h ((collinear_iff_of_mem (p₀ := O) (by simp)).mpr ⟨L' -ᵥ O, ?_⟩)
    rintro p (rfl | rfl | rfl)
    · exact ⟨0, by simp⟩
    · exact ⟨(c - s)⁻¹ * (c - t), by rw [mul_smul, ← e, inv_smul_smul₀ hh, vsub_vadd]⟩
    · exact ⟨1, by simp⟩
  have e2 : c = t := by
    rw [e1, sub_self, zero_smul] at e
    rw [e1]; exact sub_eq_zero.mp ((smul_eq_zero.mp e.symm).resolve_right hL)
  subst e1; subst e2
  refine ⟨c, lt_of_le_of_ne hs fun h0 => hO (by rw [← h0]; simp), ?_, ?_⟩ <;> rw [AffineMap.homothety_eq_lineMap]
/-- Pomožna trditev: razteg s koeficientom 0 < s < 1 da točki, ki izpolnita predpostavke trditve `vzporednica`.
pomozno -/
theorem vzporednica_obstaja {O A B : P} {s : ℝ} (h0 : 0 < s) (h1 : s < 1) (hA : O ≠ A) (hB : O ≠ B) :
    Sbtw ℝ O (AffineMap.homothety O s A) A ∧ Sbtw ℝ O (AffineMap.homothety O s B) B ∧
    (line[ℝ, AffineMap.homothety O s A, AffineMap.homothety O s B]).Parallel (line[ℝ, A, B]) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [AffineMap.homothety_eq_lineMap]; exact sbtw_lineMap_iff.mpr ⟨hA, h0, h1⟩
  · rw [AffineMap.homothety_eq_lineMap]; exact sbtw_lineMap_iff.mpr ⟨hB, h0, h1⟩
  · rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_pair, vectorSpan_pair, razteg_vek, razteg_vek,
      vadd_vsub_vadd_cancel_right, ← smul_sub, vsub_sub_vsub_cancel_right]
    exact Submodule.span_singleton_smul_eq (IsUnit.mk0 s h0.ne') _
/-- Primer 2 (obrazec): oko O, rob kovanca K, L na žarkih proti robovoma Lune K', L', kovanec je vzporeden s premerom
Lune. Trikotnika OKL in OK'L' sta podobna, razmerje premera in razdalje (do razpolovišča) je enako: x/R = p/r.
trditev: MAT-SS-2/podobnost#primer2-obrazec
besedilo: »$\dfrac{x}{R} = \dfrac{p}{r}$ (podobna trikotnika z vrhom v očesu)« -/
theorem primer2_obrazec {O K L K' L' : P} (h : ¬ Collinear ℝ {O, K', L'}) (h1 : Sbtw ℝ O K K')
    (h2 : Sbtw ℝ O L L') (hp : (line[ℝ, K, L]).Parallel (line[ℝ, K', L'])) :
    Similar ![O, K, L] ![O, K', L'] ∧
    dist K' L' / dist O (midpoint ℝ K' L') = dist K L / dist O (midpoint ℝ K L) := by
  obtain ⟨r, hr, rfl, rfl⟩ := vzporednica h h1 h2 hp
  constructor
  · have := (razteg_podobnost O O K' L' r hr.ne').1
    rwa [AffineMap.homothety_apply_same] at this
  · rw [← AffineMap.map_midpoint, razteg_razdalja, dist_homothety, Real.norm_eq_abs,
      mul_div_mul_left _ _ (abs_pos.mpr hr.ne').ne']
/-- Pomožna trditev: v ℂ točke 0, x + yi in x' + y'i pri xy' ≠ x'y niso na isti premici.
pomozno -/
theorem nekol (x y x' y' : ℝ) (h : x * y' ≠ x' * y) : ¬ Collinear ℝ {(0:ℂ), ⟨x, y⟩, ⟨x', y'⟩} := by
  rw [collinear_iff_of_mem (p₀ := (0:ℂ)) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨a, ha⟩ := hv ⟨x, y⟩ (by simp)
  obtain ⟨b, hb⟩ := hv ⟨x', y'⟩ (by simp)
  simp only [Complex.ext_iff, vadd_eq_add, Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, sub_zero, add_zero] at ha hb
  exact h (by rw [ha.1, ha.2, hb.1, hb.2]; ring)
/-- Pomožna trditev (zgled): kovanec na pol poti do Lune z robovoma x ± yi, oko v 0.
pomozno -/
theorem prica_luna (x y : ℝ) (hx : x ≠ 0) :
    Sbtw ℝ (0:ℂ) (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, y⟩ : ℂ)) ⟨x, y⟩ ∧
    Sbtw ℝ (0:ℂ) (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, -y⟩ : ℂ)) ⟨x, -y⟩ ∧
    (line[ℝ, AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, y⟩ : ℂ), AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, -y⟩ : ℂ)]).Parallel
      (line[ℝ, (⟨x, y⟩ : ℂ), ⟨x, -y⟩]) :=
  vzporednica_obstaja (by norm_num) (by norm_num) (by simp [Complex.ext_iff, hx.symm]) (by simp [Complex.ext_iff, hx.symm])
example := primer2_obrazec (h := nekol 1 1 1 (-1) (by norm_num)) (h1 := (prica_luna 1 1 one_ne_zero).1)
  (h2 := (prica_luna 1 1 one_ne_zero).2.1) (hp := (prica_luna 1 1 one_ne_zero).2.2)
/-- Primer 2: x/384 000 = 2,5/275 ⟺ x = 2,5·384 000/275 ≈ 3491 km ≈ 3500 km (izmerjenih 3474 km se razlikuje za manj kot
0,5 %). Pogoste napake: obrnjeno razmerje x/384 000 = 275/2,5 bi dalo x = 42 240 000 km.
trditev: MAT-SS-2/podobnost#primer2
besedilo: »$x = \dfrac{2{,}5 \cdot 384\,000}{275} \approx 3491\,\text{km}$« -/
theorem primer2 :
    (∀ x : ℝ, x / 384000 = 2.5 / 275 ↔ x = 2.5 * 384000 / 275) ∧ |(2.5:ℝ) * 384000 / 275 - 3491| < 0.5 ∧
    |(2.5:ℝ) * 384000 / 275 - 3500| < 50 ∧ |(2.5:ℝ) * 384000 / 275 - 3474| / 3474 < 0.005 ∧
    (∀ x : ℝ, x / 384000 = 275 / 2.5 ↔ x = 42240000) := by
  refine ⟨fun x => ⟨fun h => ?_, fun h => ?_⟩, ?_, ?_, ?_, fun x => ⟨fun h => ?_, fun h => ?_⟩⟩
  · field_simp at h; linarith
  · rw [h]; norm_num
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_of_pos (by norm_num)]; norm_num
  · field_simp at h; linarith
  · rw [h]; norm_num
/-- Primer 2, korak 3: premer kovanca 2,5e in razdalja 275e (enota e = cm), razdalja Lune 384 000d (enota d = km), premer
Lune x·d. Tedaj je x/384 000 = 2,5/275 in x = 2,5·384 000/275; razmerje na desni ni odvisno od enote e.
trditev: MAT-SS-2/podobnost#primer2-sorazmerje
besedilo: »Premer ustreza premeru, razdalja razdalji, zato $\dfrac{x}{384\,000} = \dfrac{2{,}5}{275}$. Razmerje na desni je brez enote, ker sta obe dolžini v cm.« -/
theorem primer2_sorazmerje {O K L K' L' : P} (h : ¬ Collinear ℝ {O, K', L'}) (h1 : Sbtw ℝ O K K')
    (h2 : Sbtw ℝ O L L') (hp : (line[ℝ, K, L]).Parallel (line[ℝ, K', L'])) (d e x : ℝ) (hd : 0 < d) (he : 0 < e)
    (kp : dist K L = 2.5 * e) (kr : dist O (midpoint ℝ K L) = 275 * e)
    (lx : dist K' L' = x * d) (lR : dist O (midpoint ℝ K' L') = 384000 * d) :
    x / 384000 = 2.5 / 275 ∧ x = 2.5 * 384000 / 275 ∧ 2.5 * e / (275 * e) = 2.5 / 275 := by
  have q := (primer2_obrazec h h1 h2 hp).2
  have e1 : 2.5 * e / (275 * e) = 2.5 / 275 := mul_div_mul_right _ _ he.ne'
  rw [kp, kr, lx, lR, mul_div_mul_right _ _ hd.ne', e1] at q
  exact ⟨q, (primer2.1 x).1 q, e1⟩
/-- Pomožna trditev (zgled): Luna z robovoma x ± yi (x, y > 0) ima premer 2y in razdaljo razpolovišča x, kovanec na pol
poti polovico.
pomozno -/
theorem prica_mere (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    dist (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, y⟩ : ℂ)) (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, -y⟩ : ℂ)) = y ∧
    dist (0:ℂ) (midpoint ℝ (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, y⟩ : ℂ))
      (AffineMap.homothety (0:ℂ) (1 / 2 : ℝ) (⟨x, -y⟩ : ℂ))) = x / 2 ∧
    dist (⟨x, y⟩ : ℂ) ⟨x, -y⟩ = 2 * y ∧ dist (0:ℂ) (midpoint ℝ (⟨x, y⟩ : ℂ) ⟨x, -y⟩) = x := by
  have m : midpoint ℝ (⟨x, y⟩ : ℂ) ⟨x, -y⟩ = (x : ℂ) := by
    rw [midpoint_eq_smul_add]; apply Complex.ext <;> simp; ring
  have q : dist (⟨x, y⟩ : ℂ) ⟨x, -y⟩ = 2 * y := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)]; ring
  have r : dist (0:ℂ) (x : ℂ) = x := by simp [abs_of_pos hx]
  refine ⟨?_, ?_, q, by rw [m, r]⟩
  · rw [dist_homothety, q, Real.norm_eq_abs, abs_of_pos (by norm_num)]; ring
  · rw [← AffineMap.map_midpoint, razteg_razdalja, m, r, abs_of_pos (by norm_num)]; ring
example := have p := prica_luna 384000 (19200 / 11) (by norm_num)
  have m := prica_mere 384000 (19200 / 11) (by norm_num) (by norm_num)
  primer2_sorazmerje (h := nekol 384000 (19200 / 11) 384000 (-(19200 / 11)) (by norm_num)) (h1 := p.1) (h2 := p.2.1) (hp := p.2.2)
    (d := 1) (e := 384000 / 550) (x := 38400 / 11) (hd := one_pos) (he := by norm_num) (kp := by rw [m.1]; norm_num)
    (kr := by rw [m.2.1]; norm_num) (lx := by rw [m.2.2.1]; norm_num) (lR := by rw [m.2.2.2]; norm_num)
/-- Pomožna trditev: za x ≥ 0 je x² = n² (n ≥ 0) natanko pri x = n (na koncu še koreni).
pomozno -/
theorem koren {x n : ℝ} (hx : 0 ≤ x) (hn : 0 ≤ n) : x ^ 2 = n ^ 2 ↔ x = n :=
  ⟨iz_kvadratov hx hn, fun h => by rw [h]⟩
/-- Primer 3: c = 9 + 16 = 25; v_c² = 9·16 = 144, v_c = 12; a² = 25·9 = 225, a = 15; b² = 25·16 = 400, b = 20 (dolžine so
nenegativne); preizkus 15² + 20² = 225 + 400 = 625 = 25².
trditev: MAT-SS-2/podobnost#primer3
besedilo: »Odgovor: višina je $12\,\text{cm}$, kateti merita $15\,\text{cm}$ in $20\,\text{cm}$.« -/
theorem primer3 :
    (9:ℝ) + 16 = 25 ∧ (∀ v : ℝ, 0 ≤ v → (v ^ 2 = 9 * 16 ↔ v = 12)) ∧ (9:ℝ) * 16 = 144 ∧
    (∀ a : ℝ, 0 ≤ a → (a ^ 2 = 25 * 9 ↔ a = 15)) ∧ (∀ b : ℝ, 0 ≤ b → (b ^ 2 = 25 * 16 ↔ b = 20)) ∧
    (15:ℝ) ^ 2 + 20 ^ 2 = 225 + 400 ∧ (225:ℝ) + 400 = 625 ∧ (625:ℝ) = 25 ^ 2 := by
  refine ⟨by norm_num, fun v hv => ?_, by norm_num, fun a ha => ?_, fun b hb => ?_, by norm_num, by norm_num,
    by norm_num⟩
  · rw [show (9:ℝ) * 16 = 12 ^ 2 by norm_num]; exact koren hv (by norm_num)
  · rw [show (25:ℝ) * 9 = 15 ^ 2 by norm_num]; exact koren ha (by norm_num)
  · rw [show (25:ℝ) * 16 = 20 ^ 2 by norm_num]; exact koren hb (by norm_num)
/-- Primer 4: c_a = a²/c = 900/50 = 18; c_b = 50 − 18 = 32; v_c² = 18·32 = 576, v_c = 24; b² = 50·32 = 1600, b = 40;
preizkus 30·40 = 50·24.
trditev: MAT-SS-2/podobnost#primer4
besedilo: »$c_b = 50 - 18 = 32\,\text{cm}$ in $v_c^2 = 18 \cdot 32 = 576$, zato $v_c = 24\,\text{cm}$. Preizkus: $b^2 = 50 \cdot 32 = 1600$, $b = 40\,\text{cm}$, in $30 \cdot 40 = 50 \cdot 24$, ker sta to dvakratni ploščini.« -/
theorem primer4 :
    (30:ℝ) ^ 2 / 50 = 900 / 50 ∧ (900:ℝ) / 50 = 18 ∧ (50:ℝ) - 18 = 32 ∧ (18:ℝ) * 32 = 576 ∧
    (∀ v : ℝ, 0 ≤ v → (v ^ 2 = 576 ↔ v = 24)) ∧ (50:ℝ) * 32 = 1600 ∧ (∀ b : ℝ, 0 ≤ b → (b ^ 2 = 1600 ↔ b = 40)) ∧
    (30:ℝ) * 40 = 50 * 24 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun v hv => ?_, by norm_num, fun b hb => ?_,
    by norm_num⟩
  · rw [show (576:ℝ) = 24 ^ 2 by norm_num]; exact koren hv (by norm_num)
  · rw [show (1600:ℝ) = 40 ^ 2 by norm_num]; exact koren hb (by norm_num)
/-- Primer 5: s središčem S(1, 1) se A(2, 2), B(4, 2), C(2, 3) pri k = 2 preslikajo v A'(3, 3), B'(7, 3), C'(3, 5), pri k
= −1 v A''(0, 0), B''(−2, 0), C''(0, −1); ploščine so P = 1, P' = 4 = 2²·1, P'' = 1 = (−1)²·1; kateti |AB| = 2, |AC| = 1
in pri k = 2 kateti 4 in 2.
trditev: MAT-SS-2/podobnost#primer5
besedilo: »Odgovor: a) $A'(3, 3)$, $B'(7, 3)$, $C'(3, 5)$, ploščina je $4$-krat večja; b) $A''(0, 0)$, $B''(-2, 0)$, $C''(0, -1)$, trikotnik je skladen z $ABC$ (zrcaljen čez $S$), ploščina je enaka.« -/
theorem primer5 :
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (2, 2) = (3, 3) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (4, 2) = (7, 3) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (2, 3) = (3, 5) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (2, 2) = (0, 0) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (4, 2) = (-2, 0) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (2, 3) = (0, -1) ∧
    pl (2, 2) (4, 2) (2, 3) = 1 ∧ pl (3, 3) (7, 3) (3, 5) = 4 ∧ (4:ℝ) = 2 ^ 2 * 1 ∧
    pl (0, 0) (-2, 0) (0, -1) = 1 ∧ (1:ℝ) = (-1) ^ 2 * 1 ∧
    (4:ℝ) - 2 = 2 ∧ (3:ℝ) - 2 = 1 ∧ (7:ℝ) - 3 = 4 ∧ (5:ℝ) - 3 = 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩ <;>
  first
  | (rw [(razteg_koordinate _ _ _ _ _).1]; norm_num)
  | (simp only [pl]; norm_num)

/-! ## Pogoste napake -/
example := primer3.2.1 12 (by norm_num)
example := primer3.2.2.2.1 15 (by norm_num)
example := primer3.2.2.2.2.1 20 (by norm_num)
example := primer4.2.2.2.2.1 24 (by norm_num)
example := primer4.2.2.2.2.2.2.1 40 (by norm_num)
/-- Primer 3, korak 1: pri c_a = 9 in c_b = 16 je c = c_a + c_b = 9 + 16 = 25.
trditev: MAT-SS-2/podobnost#primer3-c
besedilo: »$c = c_a + c_b = 9 + 16 = 25\,\text{cm}$.« -/
theorem primer3_c {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist D B = 9) (h2 : dist A D = 16) :
    dist A B = dist D B + dist A D ∧ dist D B + dist A D = 9 + 16 ∧ dist A B = 25 := by
  rw [(zveze h).c, h1, h2]; norm_num
example := primer3_c (h := prica9.tri) (h1 := prica9.ca) (h2 := prica9.cb)
/-- Primer 3, korak 2: v_c² = c_a·c_b = 9·16 = 144, v_c = √144 = 12.
trditev: MAT-SS-2/podobnost#primer3-v
besedilo: »Uporabimo višinski izrek: $v_c^2 = c_a \cdot c_b = 9 \cdot 16 = 144$, zato $v_c = \sqrt{144} = 12\,\text{cm}$.« -/
theorem primer3_v {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist D B = 9) (h2 : dist A D = 16) :
    dist C D ^ 2 = dist D B * dist A D ∧ dist C D ^ 2 = 9 * 16 ∧ (9:ℝ) * 16 = 144 ∧ dist C D = √144 ∧ dist C D = 12 := by
  have e := (zveze h).v
  have e' : dist C D ^ 2 = 9 * 16 := by rw [e, h1, h2]
  exact ⟨e, e', by norm_num, kvd dist_nonneg (by norm_num) (e'.trans (by norm_num)) (by norm_num)⟩
example := primer3_v (h := prica9.tri) (h1 := prica9.ca) (h2 := prica9.cb)
/-- Primer 3, korak 3: a² = c·c_a = 25·9 = 225, a = 15.
trditev: MAT-SS-2/podobnost#primer3-a
besedilo: »Odsek $c_a$ leži ob kateti $a$, zato $a^2 = c \cdot c_a = 25 \cdot 9 = 225$ in $a = 15\,\text{cm}$.« -/
theorem primer3_a {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist D B = 9) (h2 : dist A D = 16) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist B C ^ 2 = 25 * 9 ∧ (25:ℝ) * 9 = 225 ∧ dist B C = 15 := by
  have e := (zveze h).a
  have e' : dist B C ^ 2 = 25 * 9 := by rw [e, (primer3_c h h1 h2).2.2, h1]
  exact ⟨e, e', by norm_num, (kvd dist_nonneg (by norm_num) e' (by norm_num)).2⟩
example := primer3_a (h := prica9.tri) (h1 := prica9.ca) (h2 := prica9.cb)
/-- Primer 3, korak 4: b² = c·c_b = 25·16 = 400, b = 20.
trditev: MAT-SS-2/podobnost#primer3-b
besedilo: »$b^2 = c \cdot c_b = 25 \cdot 16 = 400$ in $b = 20\,\text{cm}$.« -/
theorem primer3_b {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist D B = 9) (h2 : dist A D = 16) :
    dist A C ^ 2 = dist A B * dist A D ∧ dist A C ^ 2 = 25 * 16 ∧ (25:ℝ) * 16 = 400 ∧ dist A C = 20 := by
  have e := (zveze h).b
  have e' : dist A C ^ 2 = 25 * 16 := by rw [e, (primer3_c h h1 h2).2.2, h2]
  exact ⟨e, e', by norm_num, (kvd dist_nonneg (by norm_num) e' (by norm_num)).2⟩
example := primer3_b (h := prica9.tri) (h1 := prica9.ca) (h2 := prica9.cb)
/-- Primer 3, korak 5 (preizkus): a² + b² = 15² + 20² = 225 + 400 = 625 = 25² = c².
trditev: MAT-SS-2/podobnost#primer3-preizkus
besedilo: »$15^2 + 20^2 = 225 + 400 = 625 = 25^2$« -/
theorem primer3_preizkus {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist D B = 9) (h2 : dist A D = 16) :
    dist B C ^ 2 + dist A C ^ 2 = 15 ^ 2 + 20 ^ 2 ∧ (15:ℝ) ^ 2 + 20 ^ 2 = 225 + 400 ∧ (225:ℝ) + 400 = 625 ∧
    (625:ℝ) = 25 ^ 2 ∧ dist A B ^ 2 = 25 ^ 2 := by
  rw [(primer3_a h h1 h2).2.2.2, (primer3_b h h1 h2).2.2.2, (primer3_c h h1 h2).2.2]; norm_num
example := primer3_preizkus (h := prica9.tri) (h1 := prica9.ca) (h2 := prica9.cb)
/-- Primer 4 (obrazec): a² = c·c_a, c_b = c − c_a in v_c² = c_a·c_b.
trditev: MAT-SS-2/podobnost#primer4-obrazec
besedilo: »Evklidov izrek $a^2 = c \cdot c_a$, nato $c_b = c - c_a$ in višinski izrek $v_c^2 = c_a \cdot c_b$« -/
theorem primer4_obrazec {A B C D : P} (h : PravokotniVisina A B C D) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist A D = dist A B - dist D B ∧ dist C D ^ 2 = dist D B * dist A D :=
  ⟨(zveze h).a, by rw [(zveze h).c]; ring, (zveze h).v⟩
example := primer4_obrazec (h := prica30.tri)
/-- Primer 4, korak 1: pri c = 50 in a = 30 je c_a = a²/c = 900/50 = 18.
trditev: MAT-SS-2/podobnost#primer4-odsek
besedilo: »Iz Evklidovega izreka $c_a = \dfrac{a^2}{c} = \dfrac{900}{50} = 18\,\text{cm}$.« -/
theorem primer4_odsek {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist A B = 50) (h2 : dist B C = 30) :
    dist D B = dist B C ^ 2 / dist A B ∧ dist B C ^ 2 / dist A B = 900 / 50 ∧ (900:ℝ) / 50 = 18 ∧ dist D B = 18 := by
  have e := (zveze h).a
  rw [h1, h2] at *
  refine ⟨by linarith, by norm_num, by norm_num, by linarith⟩
example := primer4_odsek (h := prica30.tri) (h1 := prica30.c) (h2 := prica30.a)
/-- Razdalja točk v koordinatah: √((x_A − x_B)² + (y_A − y_B)²). -/
noncomputable def razd (A B : ℝ × ℝ) : ℝ := √((A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2)
/-- Pomožna trditev: razdalja iz kvadrata.
pomozno -/
theorem razd_eq {A B : ℝ × ℝ} {d : ℝ} (hd : 0 ≤ d) (h : (A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2 = d ^ 2) : razd A B = d := by
  rw [razd, h, Real.sqrt_sq hd]
/-- Primer 5 (obrazec): koordinati slike pri raztegu s središčem S in ploščina slike je k² krat ploščina trikotnika.
trditev: MAT-SS-2/podobnost#primer5-obrazec
besedilo: »$x' = x_S + k\,(x - x_S)$, $\;y' = y_S + k\,(y - y_S)$; ploščina slike je $k^2$-krat ploščina lika« -/
theorem primer5_obrazec (S : ℝ × ℝ) (k : ℝ) :
    (∀ T : ℝ × ℝ, (AffineMap.homothety S k T).1 = S.1 + k * (T.1 - S.1) ∧
      (AffineMap.homothety S k T).2 = S.2 + k * (T.2 - S.2)) ∧
    ∀ A B C : ℝ × ℝ, pl (AffineMap.homothety S k A) (AffineMap.homothety S k B) (AffineMap.homothety S k C) =
      k ^ 2 * pl A B C := ⟨fun T => razteg_obrazec S T k, fun A B C => ploscina_trikotnika_razteg S A B C k⟩
/-- Primer 5, korak 2: pri k = 2 so odmiki (1, 1), (3, 1), (1, 2) od S(1, 1) podvojeni: A'(3, 3), B'(7, 3), C'(3, 5).
trditev: MAT-SS-2/podobnost#primer5-k2
besedilo: »Pri $k = 2$ odmike podvojimo: $A'(1 + 2, 1 + 2) = A'(3, 3)$, $B'(1 + 6, 1 + 2) = B'(7, 3)$, $C'(1 + 2, 1 + 4) = C'(3, 5)$.« -/
theorem primer5_k2 :
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (2, 2) = (1 + 2, 1 + 2) ∧ ((1 + 2, 1 + 2) : ℝ × ℝ) = (3, 3) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (4, 2) = (1 + 6, 1 + 2) ∧ ((1 + 6, 1 + 2) : ℝ × ℝ) = (7, 3) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (2:ℝ) (2, 3) = (1 + 2, 1 + 4) ∧ ((1 + 2, 1 + 4) : ℝ × ℝ) = (3, 5) := by
  simp only [(razteg_koordinate _ _ _ _ _).1]; norm_num
/-- Primer 5, korak 3: pri k = −1 so odmiki obrnjeni: A''(0, 0), B''(−2, 0), C''(0, −1).
trditev: MAT-SS-2/podobnost#primer5-k-1
besedilo: »Pri $k = -1$ odmike obrnemo: $A''(1 - 1, 1 - 1) = A''(0, 0)$, $B''(1 - 3, 1 - 1) = B''(-2, 0)$, $C''(1 - 1, 1 - 2) = C''(0, -1)$.« -/
theorem primer5_kminus1 :
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (2, 2) = (1 - 1, 1 - 1) ∧ ((1 - 1, 1 - 1) : ℝ × ℝ) = (0, 0) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (4, 2) = (1 - 3, 1 - 1) ∧ ((1 - 3, 1 - 1) : ℝ × ℝ) = (-2, 0) ∧
    AffineMap.homothety ((1, 1) : ℝ × ℝ) (-1:ℝ) (2, 3) = (1 - 1, 1 - 2) ∧ ((1 - 1, 1 - 2) : ℝ × ℝ) = (0, -1) := by
  simp only [(razteg_koordinate _ _ _ _ _).1]; norm_num
/-- Primer 5, korak 4: vektorja AB in AC sta pravokotna (skalarni produkt 0), |AB| = 2, |AC| = 1, ploščina P = 2·1/2 = 1.
trditev: MAT-SS-2/podobnost#primer5-p
besedilo: »Trikotnik $ABC$ ima pravi kot pri $A$, kateti merita $|AB| = 2$ in $|AC| = 1$, zato je $P = \dfrac{2 \cdot 1}{2} = 1$.« -/
theorem primer5_p :
    ((4:ℝ) - 2) * (2 - 2) + (2 - 2) * (3 - 2) = 0 ∧ razd (2, 2) (4, 2) = 2 ∧ razd (2, 2) (2, 3) = 1 ∧
    pl (2, 2) (4, 2) (2, 3) = 2 * 1 / 2 ∧ (2:ℝ) * 1 / 2 = 1 := by
  refine ⟨by norm_num, razd_eq (by norm_num) (by norm_num), razd_eq (by norm_num) (by norm_num), ?_, by norm_num⟩
  simp only [pl]; norm_num
/-- Primer 5, korak 5: pri k = 2 ima slika kateti 4 in 2 ter ploščino 4·2/2 = 4 = 2²·1, pri k = −1 kateti 2 in 1 ter
ploščino 1 = (−1)²·1.
trditev: MAT-SS-2/podobnost#primer5-slike
besedilo: »Slika pri $k = 2$ ima kateti $4$ in $2$: $P' = \dfrac{4 \cdot 2}{2} = 4 = 2^2 \cdot 1$. Slika pri $k = -1$ ima kateti $2$ in $1$: $P'' = 1 = (-1)^2 \cdot 1$.« -/
theorem primer5_slike :
    razd (3, 3) (7, 3) = 4 ∧ razd (3, 3) (3, 5) = 2 ∧ pl (3, 3) (7, 3) (3, 5) = 4 * 2 / 2 ∧ (4:ℝ) * 2 / 2 = 4 ∧
    (4:ℝ) = 2 ^ 2 * 1 ∧ razd (0, 0) (-2, 0) = 2 ∧ razd (0, 0) (0, -1) = 1 ∧ pl (0, 0) (-2, 0) (0, -1) = 1 ∧
    (1:ℝ) = (-1) ^ 2 * 1 := by
  refine ⟨razd_eq (by norm_num) (by norm_num), razd_eq (by norm_num) (by norm_num), ?_, by norm_num, by norm_num,
    razd_eq (by norm_num) (by norm_num), razd_eq (by norm_num) (by norm_num), ?_, by norm_num⟩ <;>
  · simp only [pl]; norm_num
/-- Pogoste napake (obrnjeno razmerje): pri podatkih o kovancu (p/r = 2,5/275) za premer Lune x velja x/384 000 = p/r,
zapis x/384 000 = 275/2,5 (= r/p, razdalja s premerom) pa ne velja.
trditev: MAT-SS-2/podobnost#obrnjeno-razmerje
besedilo: »Pri Luni je zapis $\dfrac{x}{384\,000} = \dfrac{275}{2{,}5}$ napačen: na levi je premer deljen z razdaljo, na desni razdalja s premerom.« -/
theorem obrnjeno (x : ℝ) (h : x / 384000 = 2.5 / 275) :
    x / 384000 ≠ 275 / 2.5 ∧ (275 / 2.5 : ℝ) = (2.5 / 275 : ℝ)⁻¹ := by
  rw [h]; norm_num
example := obrnjeno (x := 2.5 * 384000 / 275) (h := by norm_num)
/-- Pogoste napake (pozabljen koren): pri odsekih 4 in 25 je v_c = √(4·25) = 10, zmnožek 100 pa bi bil daljši od
hipotenuze 4 + 25 = 29; dvakrat daljše dolžine dajo štirikrat večjo ploščino (2² = 4).
trditev: MAT-SS-2/podobnost#napake
besedilo: »Pozabljen koren.** Velja $v_c^2 = c_a \cdot c_b$ in $a^2 = c \cdot c_a$. Kdor zapiše zmnožek kot končni rezultat, dobi pri odsekih $4$ in $25$ višino $100$, kar je daljše od hipotenuze. Na koncu še koreni.« -/
theorem napake : √((4:ℝ) * 25) = 10 ∧ (4:ℝ) + 25 = 29 ∧ (29:ℝ) < 4 * 25 ∧ (2:ℝ) ^ 2 = 4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (4:ℝ) * 25 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Za maturo -/
/-- Naloga 1, korak 1: M na CA, N na CB in MN ∥ AB; kota pri M in A (ter N in B) sta enaka, kot pri C je skupen, zato sta
trikotnika ABC in MNC podobna.
trditev: MAT-SS-2/podobnost#naloga1-podobnost
besedilo: »Ker je $MN \parallel AB$, sta kota pri $M$ in $A$ istoležna kota ob vzporednicah, zato enaka; kot pri $C$ je skupen. Po izreku KK sta trikotnika $ABC$ in $MNC$ podobna.« -/
theorem naloga1_podobnost {A B C M N : P} (h : ¬ Collinear ℝ {C, A, B}) (hM : Sbtw ℝ C M A) (hN : Sbtw ℝ C N B)
    (hp : (line[ℝ, M, N]).Parallel (line[ℝ, A, B])) :
    ∠ C M N = ∠ C A B ∧ ∠ M C N = ∠ A C B ∧ Similar ![A, B, C] ![M, N, C] := by
  obtain ⟨r, hr, rfl, rfl⟩ := vzporednica h hM hN hp
  have h1 := (razteg_podobnost C C A B r hr.ne').2
  have h2 := (razteg_podobnost C A C B r hr.ne').2
  have h3 := (razteg_podobnost C A B C r hr.ne').1
  rw [AffineMap.homothety_apply_same] at h1 h2 h3
  exact ⟨h1, h2, h3.symm⟩
example := naloga1_podobnost (h := nekol 1 1 1 (-1) (by norm_num)) (hM := (prica_luna 1 1 one_ne_zero).1)
  (hN := (prica_luna 1 1 one_ne_zero).2.1) (hp := (prica_luna 1 1 one_ne_zero).2.2)
/-- Zgled za izpolnitev predpostavk: C = 0, A = 6, B = 6 + 9i, M = 4, N = 4 + 6i.
pomozno -/
theorem prica_trapez : Sbtw ℝ (0:ℂ) ⟨4, 0⟩ ⟨6, 0⟩ ∧ Sbtw ℝ (0:ℂ) ⟨4, 6⟩ ⟨6, 9⟩ ∧
    (line[ℝ, (⟨4, 0⟩ : ℂ), ⟨4, 6⟩]).Parallel (line[ℝ, (⟨6, 0⟩ : ℂ), ⟨6, 9⟩]) ∧ dist (0:ℂ) ⟨4, 0⟩ = 4 ∧
    dist (⟨4, 0⟩ : ℂ) ⟨6, 0⟩ = 2 ∧ ploscina (⟨4, 0⟩ : ℂ) ⟨4, 6⟩ 0 = 12 := by
  have w := vzporednica_obstaja (O := (0:ℂ)) (A := ⟨6, 0⟩) (B := ⟨6, 9⟩) (s := 2 / 3) (by norm_num) (by norm_num)
    (by simp [Complex.ext_iff]) (by simp [Complex.ext_iff])
  have e1 : AffineMap.homothety (0:ℂ) (2 / 3 : ℝ) (⟨6, 0⟩ : ℂ) = ⟨4, 0⟩ := by
    rw [razteg_vek]; apply Complex.ext <;> simp; norm_num
  have e2 : AffineMap.homothety (0:ℂ) (2 / 3 : ℝ) (⟨6, 9⟩ : ℂ) = ⟨4, 6⟩ := by
    rw [razteg_vek]; apply Complex.ext <;> simp <;> norm_num
  rw [e1, e2] at w
  have d1 : dist (⟨4, 0⟩ : ℂ) ⟨4, 6⟩ = 6 := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)]; norm_num
  have d2 : dist (0:ℂ) ⟨4, 0⟩ = 4 := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)]; norm_num
  have a : ∠ (⟨4, 6⟩ : ℂ) ⟨4, 0⟩ 0 = π / 2 := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; simp [Complex.inner]
  refine ⟨w.1, w.2.1, w.2.2, d2, ?_, ?_⟩
  · rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)]; norm_num
  · rw [ploscina, a, d1, dist_comm, d2, Real.sin_pi_div_two]; norm_num
/-- Naloga 1, korak 2: |CA| = |CM| + |MA| = 4 + 2 = 6, koeficient podobnosti k = |CA|/|CM| = 6/4 = 3/2 (tudi za drugi dve
stranici).
trditev: MAT-SS-2/podobnost#naloga1-k
besedilo: »Ustrezni stranici sta $|CA| = 4\,\text{cm} + 2\,\text{cm} = 6\,\text{cm}$ in $|CM| = 4\,\text{cm}$, zato je koeficient podobnosti $k = \dfrac{|CA|}{|CM|} = \dfrac{6}{4} = \dfrac{3}{2}$.« -/
theorem naloga1_k {A B C M N : P} (h : ¬ Collinear ℝ {C, A, B}) (hM : Sbtw ℝ C M A) (hN : Sbtw ℝ C N B)
    (hp : (line[ℝ, M, N]).Parallel (line[ℝ, A, B])) (h1 : dist C M = 4) (h2 : dist M A = 2) :
    dist C A = 4 + 2 ∧ (4:ℝ) + 2 = 6 ∧ dist C A / dist C M = 6 / 4 ∧ (6:ℝ) / 4 = 3 / 2 ∧
    dist C A = 3 / 2 * dist C M ∧ dist B C = 3 / 2 * dist N C ∧ dist A B = 3 / 2 * dist M N := by
  have e : dist C A = 4 + 2 := by rw [← h1, ← h2]; exact hM.wbtw.dist_add_dist.symm
  obtain ⟨r, -, a1, a2, a3⟩ := stranice_k (naloga1_podobnost h hM hN hp).2.2
  have hr : r = 3 / 2 := by rw [e, h1] at a2; linarith
  subst hr
  exact ⟨e, by norm_num, by rw [e, h1]; norm_num, by norm_num, a2, a1, a3⟩
example := naloga1_k (h := nekol 6 0 6 9 (by norm_num)) (hM := prica_trapez.1) (hN := prica_trapez.2.1)
  (hp := prica_trapez.2.2.1) (h1 := prica_trapez.2.2.2.1) (h2 := prica_trapez.2.2.2.2.1)
/-- Naloga 1, korak 3: razmerje ploščin je k² = 9/4, zato je ploščina trikotnika ABC enaka 9/4·12 = 27.
trditev: MAT-SS-2/podobnost#naloga1-ploscina
besedilo: »Razmerje ploščin je $k^2 = \dfrac{9}{4}$, zato je ploščina trikotnika $ABC$ enaka $\dfrac{9}{4} \cdot 12\,\text{cm}^2 = 27\,\text{cm}^2$.« -/
theorem naloga1_ploscina {A B C M N : P} (h : ¬ Collinear ℝ {C, A, B}) (hM : Sbtw ℝ C M A) (hN : Sbtw ℝ C N B)
    (hp : (line[ℝ, M, N]).Parallel (line[ℝ, A, B])) (h1 : dist C M = 4) (h2 : dist M A = 2) (h3 : ploscina M N C = 12) :
    ploscina A B C / ploscina M N C = (3 / 2) ^ 2 ∧ (3 / 2 : ℝ) ^ 2 = 9 / 4 ∧ ploscina A B C = 9 / 4 * 12 ∧
    ploscina A B C = 27 := by
  have hAB : A ≠ B := by rintro rfl; exact h (by simpa using collinear_pair ℝ C A)
  have e := (naloga1_k h hM hN hp h1 h2).2.2.2.2.2.2
  have hMN : dist M N ≠ 0 := fun h0 => dist_ne_zero.mpr hAB (by rw [e, h0, mul_zero])
  have q := razmerje_ploscin (dist_ne_zero.mp hMN) (naloga1_podobnost h hM hN hp).2.2 (3 / 2)
    (by rw [e, mul_div_assoc, div_self hMN, mul_one])
  rw [q, h3]; norm_num
example := naloga1_ploscina (h := nekol 6 0 6 9 (by norm_num)) (hM := prica_trapez.1) (hN := prica_trapez.2.1)
  (hp := prica_trapez.2.2.1) (h1 := prica_trapez.2.2.2.1) (h2 := prica_trapez.2.2.2.2.1) (h3 := prica_trapez.2.2.2.2.2)
/-- Naloga 1: |CA| = 4 + 2 = 6, k = 6/4 = 3/2, razmerje ploščin k² = 9/4, ploščina △ABC = 9/4·12 = 27 cm², trapez 27 − 12
= 15 cm²; ploščina se pri raztegu s središčem C in koeficientom 3/2 pomnoži z (3/2)² (`razteg_ploscina`).
trditev: MAT-SS-2/podobnost#naloga1
besedilo: »Trapez $ABNM$ je trikotnik $ABC$ brez trikotnika $MNC$: $27\,\text{cm}^2 - 12\,\text{cm}^2 = 15\,\text{cm}^2$.« -/
theorem naloga1 :
    (4:ℝ) + 2 = 6 ∧ (6:ℝ) / 4 = 3 / 2 ∧ (3 / 2 : ℝ) ^ 2 = 9 / 4 ∧ (9 / 4 : ℝ) * 12 = 27 ∧ (27:ℝ) - 12 = 15 ∧
    ∀ (C : EuclideanSpace ℝ (Fin 2)) (s : Set (EuclideanSpace ℝ (Fin 2))),
      MeasureTheory.volume (AffineMap.homothety C (3 / 2 : ℝ) '' s) =
        ENNReal.ofReal (9 / 4) * MeasureTheory.volume s := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun C s => ?_⟩
  rw [razteg_ploscina]; norm_num
/-- Naloga 2 a), b): c_b = v_c²/c_a = 36/3 = 12 cm, c = 3 + 12 = 15 cm; a² = 15·3 = 45, a = √45 = 3√5 cm; b² = 15·12 =
180, b = √180 = 6√5 cm; preizkus 45 + 180 = 225 = 15².
trditev: MAT-SS-2/podobnost#naloga2-ab
besedilo: »b) Prav tako $b^2 = c \cdot c_b = 15 \cdot 12 = 180$, zato $b = \sqrt{180} = 6\sqrt{5}\,\text{cm}$. Preverimo: $45 + 180 = 225 = 15^2$. ✓« -/
theorem naloga2_ab :
    (6:ℝ) ^ 2 / 3 = 12 ∧ (3:ℝ) + 12 = 15 ∧ (15:ℝ) * 3 = 45 ∧ √(45:ℝ) = 3 * √5 ∧ (15:ℝ) * 12 = 180 ∧
    √(180:ℝ) = 6 * √5 ∧ (45:ℝ) + 180 = 225 ∧ (225:ℝ) = 15 ^ 2 := by
  have h5 : (0:ℝ) ≤ √5 := Real.sqrt_nonneg 5
  have h55 : √5 ^ 2 = (5:ℝ) := Real.sq_sqrt (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, by norm_num, ?_, by norm_num, by norm_num⟩
  · rw [show (45:ℝ) = (3 * √5) ^ 2 by rw [mul_pow, h55]; norm_num, Real.sqrt_sq (by positivity)]
  · rw [show (180:ℝ) = (6 * √5) ^ 2 by rw [mul_pow, h55]; norm_num, Real.sqrt_sq (by positivity)]
/-- Naloga 2 a): pri v_c = 6 in c_a = 3 je po višinskem izreku c_b = v_c²/c_a = 36/3 = 12.
trditev: MAT-SS-2/podobnost#naloga2-odsek
besedilo: »Po višinskem izreku je $v_c^2 = c_a \cdot c_b$, torej $c_b = \dfrac{v_c^2}{c_a} = \dfrac{36}{3} = 12\,\text{cm}$.« -/
theorem naloga2_odsek {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist C D = 6) (h2 : dist D B = 3) :
    dist C D ^ 2 = dist D B * dist A D ∧ dist A D = dist C D ^ 2 / dist D B ∧ dist C D ^ 2 / dist D B = 36 / 3 ∧
    (36:ℝ) / 3 = 12 ∧ dist A D = 12 := by
  have e := (zveze h).v
  rw [h1, h2] at *
  exact ⟨e, by linarith, by norm_num, by norm_num, by linarith⟩
example := naloga2_odsek (h := prica63.tri) (h1 := prica63.v) (h2 := prica63.ca)
/-- Naloga 2 a): c = c_a + c_b = 3 + 12 = 15.
trditev: MAT-SS-2/podobnost#naloga2-c-dolzina
besedilo: »Hipotenuza: $c = c_a + c_b = 3 + 12 = 15\,\text{cm}$.« -/
theorem naloga2_hip {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist C D = 6) (h2 : dist D B = 3) :
    dist A B = dist D B + dist A D ∧ dist D B + dist A D = 3 + 12 ∧ dist A B = 15 := by
  rw [(zveze h).c, (naloga2_odsek h h1 h2).2.2.2.2, h2]; norm_num
example := naloga2_hip (h := prica63.tri) (h1 := prica63.v) (h2 := prica63.ca)
/-- Naloga 2 b): a² = c·c_a = 15·3 = 45, a = √45 = 3√5; enako b = √180 = 6√5.
trditev: MAT-SS-2/podobnost#naloga2-a
besedilo: »Po Evklidovem izreku je $a^2 = c \cdot c_a = 15 \cdot 3 = 45$, zato $a = \sqrt{45} = 3\sqrt{5}\,\text{cm}$.« -/
theorem naloga2_a {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist C D = 6) (h2 : dist D B = 3) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist B C ^ 2 = 15 * 3 ∧ (15:ℝ) * 3 = 45 ∧ dist B C = √45 ∧
    dist B C = 3 * √5 ∧ dist A C = 6 * √5 := by
  have e := (zveze h).a
  have f := (zveze h).b
  rw [(naloga2_hip h h1 h2).2.2, h2] at e
  rw [(naloga2_hip h h1 h2).2.2, (naloga2_odsek h h1 h2).2.2.2.2] at f
  have q : dist B C = √45 := by rw [← Real.sqrt_sq (dist_nonneg (x := B) (y := C)), e]; norm_num
  have r : dist A C = √180 := by rw [← Real.sqrt_sq (dist_nonneg (x := A) (y := C)), f]; norm_num
  exact ⟨(zveze h).a, e, by norm_num, q, q.trans naloga2_ab.2.2.2.1, r.trans naloga2_ab.2.2.2.2.2.1⟩
example := naloga2_a (h := prica63.tri) (h1 := prica63.v) (h2 := prica63.ca)
/-- Naloga 2 c): prava kota pri D, kot △ACD pri A je α, kot △CBD pri C je 90° − β = α, zato △ACD ∼ △CBD.
trditev: MAT-SS-2/podobnost#naloga2-podobnost
besedilo: »Oba trikotnika imata pravi kot pri $D$. Kot trikotnika $ACD$ pri $A$ je kot $\alpha$ trikotnika $ABC$. V trikotniku $CBD$ je kot pri $C$ enak $90^\circ - \beta = \alpha$. Trikotnika se ujemata v dveh kotih, zato sta po izreku KK podobna.« -/
theorem naloga2_podobnost {A B C D : P} (h : PravokotniVisina A B C D) :
    ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 ∧ ∠ D A C = ∠ B A C ∧ ∠ D C B = π / 2 - ∠ A B C ∧
    π / 2 - ∠ A B C = ∠ B A C ∧ Similar ![A, C, D] ![C, B, D] := by
  obtain ⟨k1, k2, -, -, k5, -, k7, k8⟩ := koti_treh h
  exact ⟨k7, k8, k2, by linarith, by linarith, (zveze h).sD⟩
example := naloga2_podobnost (h := prica63.tri)
/-- Naloga 2 c): k = |AC|/|CB| = 6√5/(3√5) = 2 in |AD|/|CD| = 12/6 = 2.
trditev: MAT-SS-2/podobnost#naloga2-k
besedilo: »Ustrezni stranici sta hipotenuzi obeh trikotnikov, $|AC|$ in $|CB|$: $k = \dfrac{6\sqrt{5}}{3\sqrt{5}} = 2$. Preverimo še z drugim parom ustreznih stranic: $\dfrac{|AD|}{|CD|} = \dfrac{12}{6} = 2$. ✓« -/
theorem naloga2_k {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist C D = 6) (h2 : dist D B = 3) :
    dist A C / dist C B = 6 * √5 / (3 * √5) ∧ 6 * √5 / (3 * √5) = (2:ℝ) ∧ dist A D / dist C D = 12 / 6 ∧
    (12:ℝ) / 6 = 2 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [dist_comm C B, (naloga2_a h h1 h2).2.2.2.2.1, (naloga2_a h h1 h2).2.2.2.2.2]
  · rw [mul_div_mul_right _ _ (by positivity)]; norm_num
  · rw [(naloga2_odsek h h1 h2).2.2.2.2, h1]
example := naloga2_k (h := prica63.tri) (h1 := prica63.v) (h2 := prica63.ca)
/-- Naloga 2, odgovor: |AD| = 12, |AB| = 15, a = 3√5, b = 6√5, △ACD ∼ △CBD s k = 2, ploščini (½·kateta·kateta, pravi kot
pri D) sta 36 in 9, torej v razmerju 4 : 1.
trditev: MAT-SS-2/podobnost#naloga2-odgovor
besedilo: »a) $|AD| = 12\,\text{cm}$, $|AB| = 15\,\text{cm}$; b) $a = 3\sqrt{5}\,\text{cm}$, $b = 6\sqrt{5}\,\text{cm}$; c) trikotnika sta podobna po izreku KK, $k = 2$, razmerje ploščin je $4 : 1$.« -/
theorem naloga2_odgovor {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist C D = 6) (h2 : dist D B = 3) :
    dist A D = 12 ∧ dist A B = 15 ∧ dist B C = 3 * √5 ∧ dist A C = 6 * √5 ∧ Similar ![A, C, D] ![C, B, D] ∧
    dist A C / dist C B = 2 ∧ ploscina D A C = 36 ∧ ploscina D B C = 9 ∧ ploscina D A C / ploscina D B C = 4 / 1 := by
  have p1 : ploscina D A C = 36 := by
    rw [ploscina, (zveze h).kD, dist_comm, (naloga2_odsek h h1 h2).2.2.2.2, dist_comm D C, h1, Real.sin_pi_div_two]
    norm_num
  have p2 : ploscina D B C = 9 := by
    rw [ploscina, (zveze h).kD', h2, dist_comm D C, h1, Real.sin_pi_div_two]; norm_num
  exact ⟨(naloga2_odsek h h1 h2).2.2.2.2, (naloga2_hip h h1 h2).2.2, (naloga2_a h h1 h2).2.2.2.2.1,
    (naloga2_a h h1 h2).2.2.2.2.2, (zveze h).sD, (naloga2_k h h1 h2).1.trans (naloga2_k h h1 h2).2.1, p1, p2, by
    rw [p1, p2]; norm_num⟩
example := naloga2_odgovor (h := prica63.tri) (h1 := prica63.v) (h2 := prica63.ca)
/-- Naloga 2 c): kot pri C v △CBD je 90° − β = α (vsota kotov); k = 6√5/(3√5) = 2 = 12/6; ploščini 12·6/2 = 36 in 3·6/2 =
9, razmerje 36 : 9 = 4 = k² (podobnost △ACD ∼ △CBD je izrek `trije_podobni`).
trditev: MAT-SS-2/podobnost#naloga2-c
besedilo: »c) Razmerje ploščin je $k^2 = 4$. Preverimo: ploščina trikotnika $ACD$ je $\dfrac{12 \cdot 6}{2} = 36\,\text{cm}^2$, ploščina trikotnika $CBD$ je $\dfrac{3 \cdot 6}{2} = 9\,\text{cm}^2$, in $36 : 9 = 4$. ✓« -/
theorem naloga2_c :
    (∀ α β : ℝ, α + β + π / 2 = π → π / 2 - β = α) ∧ 6 * √5 / (3 * √5) = (2:ℝ) ∧ (12:ℝ) / 6 = 2 ∧
    (12:ℝ) * 6 / 2 = 36 ∧ (3:ℝ) * 6 / 2 = 9 ∧ (36:ℝ) / 9 = 4 ∧ (2:ℝ) ^ 2 = 4 := by
  have h5 : (0:ℝ) < √5 := Real.sqrt_pos.mpr (by norm_num)
  refine ⟨fun α β h => by linarith, by field_simp; norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
example := naloga2_c.1 (π / 4) (π / 4) (by ring)
/-- Ustno vprašanje 2: △ABC in △CBD imata pravi kot in skupni kot pri B, zato sta podobna; c/a = a/c_a da a² = c·c_a,
enako b² = c·c_b; vsota a² + b² = c(c_a + c_b) = c².
trditev: MAT-SS-2/podobnost#ustno2
besedilo: »Trikotnika $ABC$ in $CBD$ imata pravi kot in skupni kot pri $B$, zato sta po izreku KK podobna. Iz razmerja ustreznih stranic $\dfrac{c}{a} = \dfrac{a}{c_a}$ sledi $a^2 = c \cdot c_a$, enako iz podobnosti trikotnikov $ABC$ in $ACD$ sledi $b^2 = c \cdot c_b$. Ko obe enakosti seštejemo, dobimo $a^2 + b^2 = c\,(c_a + c_b) = c^2$, kar je Pitagorov izrek.« -/
theorem ustno2 {A B C D : P} (h : PravokotniVisina A B C D) :
    (∠ A C B = π / 2 ∧ ∠ B D C = π / 2 ∧ ∠ D B C = ∠ A B C ∧ Similar ![A, B, C] ![C, B, D]) ∧
    dist A B / dist B C = dist B C / dist D B ∧ dist B C ^ 2 = dist A B * dist D B ∧
    Similar ![A, B, C] ![A, C, D] ∧ dist A C ^ 2 = dist A B * dist A D ∧
    dist B C ^ 2 + dist A C ^ 2 = dist A B * (dist D B + dist A D) ∧
    dist A B * (dist D B + dist A D) = dist A B ^ 2 := by
  have z := zveze h
  refine ⟨⟨h.2.2.1, z.kD', (koti_treh h).2.2.2.1, z.sB⟩, ?_, z.a, z.sA, z.b, by rw [z.a, z.b]; ring, by rw [← z.c]; ring⟩
  rw [div_eq_div_iff z.pa.ne' z.pca.ne']; linarith [z.a]
example := ustno2 (h := prica9.tri)

/-! ## Drugače -/
/-- Zemljevid 1 : 50 000: razdalja d v naravi (v cm) da na zemljevidu d/50 000 = 6 cm natanko pri d = 6·50 000 = 300 000
cm, to je 3 km (1 km = 100 000 cm); zemljevid je razteg s k = 1/50 000, ki razdalje množi s k in ohrani kote.
trditev: MAT-SS-2/podobnost#zemljevid
besedilo: »V naravi je to $6 \cdot 50\,000 = 300\,000\,\text{cm} = 3\,\text{km}$. Zemljevid je podoben terenu s koeficientom $k = \dfrac{1}{50\,000}$. Kotov med potmi zemljevid ne spremeni.« -/
theorem zemljevid :
    (∀ d : ℝ, d / 50000 = 6 ↔ d = 6 * 50000) ∧ (6:ℝ) * 50000 = 300000 ∧ (300000:ℝ) = 3 * 100000 ∧
    ∀ S X Y Z : EuclideanSpace ℝ (Fin 2),
      dist (AffineMap.homothety S (1 / 50000 : ℝ) X) (AffineMap.homothety S (1 / 50000 : ℝ) Y) = 1 / 50000 * dist X Y ∧
      ∠ (AffineMap.homothety S (1 / 50000 : ℝ) X) (AffineMap.homothety S (1 / 50000 : ℝ) Y)
        (AffineMap.homothety S (1 / 50000 : ℝ) Z) = ∠ X Y Z := by
  refine ⟨fun d => div_eq_iff (by norm_num), by norm_num, by norm_num, fun S X Y Z => ⟨?_, ?_⟩⟩
  · rw [dist_homothety, Real.norm_eq_abs, abs_of_pos (by norm_num)]
  · exact (razteg_podobnost S X Y Z _ (by norm_num)).2
/-- Drugače: Iz vsakdanjega življenja: 6 cm pri merilu 1 : 50 000 je 300 000 cm = 3 km; pri 1 : 100 je 5 cm v naravi 500
cm = 5 m, 1 cm² pa 100² = 10 000 cm² = 1 m².
trditev: MAT-SS-2/podobnost#vsakdan
besedilo: »Načrt hiše.** Arhitekt nariše načrt v merilu $1 : 100$. Dolžina $5\,\text{cm}$ na načrtu je $5\,\text{m}$ v resnici, ploščina $1\,\text{cm}^2$ na načrtu pa je $10\,000\,\text{cm}^2 = 1\,\text{m}^2$ v resnici. Ploščine se torej množijo s $k^2$, dolžine s $k$.« -/
theorem vsakdan : (6:ℝ) * 50000 = 300000 ∧ (300000:ℝ) / 100000 = 3 ∧ (5:ℝ) * 100 = 500 ∧ (100:ℝ) ^ 2 = 10000 :=
  by norm_num
/-- Korak za korakom: pravokotni trikotnik s katetama 6 in 8 ima hipotenuzo 10, saj 36 + 64 = 100.
trditev: MAT-SS-2/podobnost#stevilke-c
besedilo: »Vzemimo pravokotni trikotnik s katetama $a = 6\,\text{cm}$ in $b = 8\,\text{cm}$. Hipotenuza je $c = 10\,\text{cm}$, saj $36 + 64 = 100$.« -/
theorem stevilke_c {A B C : P} (h : ∠ A C B = π / 2) (h1 : dist B C = 6) (h2 : dist A C = 8) :
    dist A B ^ 2 = 36 + 64 ∧ (36:ℝ) + 64 = 100 ∧ dist A B = 10 := by
  have e := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A C B).2 h
  rw [h1, h2] at e
  exact ⟨by linarith, by norm_num, (kvd dist_nonneg (by norm_num) (m := 100) (by linarith) (by norm_num)).2⟩
example := stevilke_c (h := prica68.tri.2.2.1) (h1 := prica68.a) (h2 := prica68.b)
/-- Korak za korakom (preglednica): a² = c·c_a da c_a = 36/10 = 3,6.
trditev: MAT-SS-2/podobnost#stevilke-ca
besedilo: »Odsek ob $a$ iz Evklida: $a^2 = c \cdot c_a$ | $c_a = \dfrac{36}{10}$ | $c_a = 3{,}6\,\text{cm}$« -/
theorem stevilke_ca {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist B C = 6) (h2 : dist A C = 8) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist D B = 36 / 10 ∧ dist D B = 3.6 := by
  have e := (zveze h).a
  rw [(stevilke_c h.2.2.1 h1 h2).2.2, h1] at *
  exact ⟨e, by linarith, by linarith⟩
example := stevilke_ca (h := prica68.tri) (h1 := prica68.a) (h2 := prica68.b)
/-- Korak za korakom (preglednica): b² = c·c_b da c_b = 64/10 = 6,4.
trditev: MAT-SS-2/podobnost#stevilke-cb
besedilo: »Odsek ob $b$ iz Evklida: $b^2 = c \cdot c_b$ | $c_b = \dfrac{64}{10}$ | $c_b = 6{,}4\,\text{cm}$« -/
theorem stevilke_cb {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist B C = 6) (h2 : dist A C = 8) :
    dist A C ^ 2 = dist A B * dist A D ∧ dist A D = 64 / 10 ∧ dist A D = 6.4 := by
  have e := (zveze h).b
  rw [(stevilke_c h.2.2.1 h1 h2).2.2, h2] at *
  exact ⟨e, by linarith, by linarith⟩
example := stevilke_cb (h := prica68.tri) (h1 := prica68.a) (h2 := prica68.b)
/-- Korak za korakom (preglednica): c_a + c_b = 3,6 + 6,4 = 10 = c.
trditev: MAT-SS-2/podobnost#stevilke-vsota
besedilo: »Preverimo vsoto | $3{,}6 + 6{,}4$ | $10 = c$« -/
theorem stevilke_vsota {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist B C = 6) (h2 : dist A C = 8) :
    dist D B + dist A D = 3.6 + 6.4 ∧ (3.6:ℝ) + 6.4 = 10 ∧ 10 = dist A B := by
  rw [(stevilke_ca h h1 h2).2.2, (stevilke_cb h h1 h2).2.2, (stevilke_c h.2.2.1 h1 h2).2.2]; norm_num
example := stevilke_vsota (h := prica68.tri) (h1 := prica68.a) (h2 := prica68.b)
/-- Korak za korakom (preglednica): v_c² = 3,6·6,4 = 23,04, v_c = 4,8.
trditev: MAT-SS-2/podobnost#stevilke-v
besedilo: »Višina iz višinskega izreka | $v_c^2 = 3{,}6 \cdot 6{,}4 = 23{,}04$ | $v_c = 4{,}8\,\text{cm}$« -/
theorem stevilke_v {A B C D : P} (h : PravokotniVisina A B C D) (h1 : dist B C = 6) (h2 : dist A C = 8) :
    dist C D ^ 2 = 3.6 * 6.4 ∧ (3.6:ℝ) * 6.4 = 23.04 ∧ dist C D = 4.8 := by
  have e := (zveze h).v
  rw [(stevilke_ca h h1 h2).2.2, (stevilke_cb h h1 h2).2.2] at e
  exact ⟨e, by norm_num, (kvd dist_nonneg (by norm_num) e (by norm_num)).2⟩
example := stevilke_v (h := prica68.tri) (h1 := prica68.a) (h2 := prica68.b)
/-- Drugače: Korak za korakom: a = 6, b = 8, c = 10 (36 + 64 = 100); c_a = 36/10 = 3,6, c_b = 64/10 = 6,4, 3,6 + 6,4 = 10;
v_c² = 3,6·6,4 = 23,04, v_c = 4,8; ploščina 6·8/2 = 24 = 10·4,8/2.
trditev: MAT-SS-2/podobnost#korak-za-korakom
besedilo: »Ploščina je $\dfrac{a \cdot b}{2} = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$ in tudi $\dfrac{c \cdot v_c}{2} = \dfrac{10 \cdot 4{,}8}{2} = 24\,\text{cm}^2$.« -/
theorem korak_za_korakom :
    (36:ℝ) + 64 = 100 ∧ (36:ℝ) / 10 = 3.6 ∧ (64:ℝ) / 10 = 6.4 ∧ (3.6:ℝ) + 6.4 = 10 ∧ (3.6:ℝ) * 6.4 = 23.04 ∧
    (∀ v : ℝ, 0 ≤ v → (v ^ 2 = 23.04 ↔ v = 4.8)) ∧ (6:ℝ) * 8 / 2 = 24 ∧ (10:ℝ) * 4.8 / 2 = 24 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun v hv => ?_, by norm_num, by norm_num⟩
  rw [show (23.04:ℝ) = 4.8 ^ 2 by norm_num]; exact koren hv (by norm_num)
example := korak_za_korakom.2.2.2.2.2.1 4.8 (by norm_num)
/-- Bolj natančno: ostra kota α in β pravokotnega trikotnika dasta skupaj 90°.
trditev: MAT-SS-2/podobnost#alfa-beta
besedilo: »Označimo kota $\alpha$ pri $A$ in $\beta$ pri $B$, pri čemer $\alpha + \beta = 90^\circ$.« -/
theorem alfa_beta {A B C D : P} (h : PravokotniVisina A B C D) : ∠ B A C + ∠ A B C = π / 2 := (koti_treh h).1
example := alfa_beta (h := prica9.tri)
/-- Bolj natančno: △ACD ima pri C kot 90° − α = β, △CBD pri C kot 90° − β = α, oba pri D pravi kot; podobna sta z
ujemanjem oglišč A ↔ C, C ↔ B, D ↔ D.
trditev: MAT-SS-2/podobnost#podobnost-malih
besedilo: »$\triangle ACD$ in $\triangle CBD$: v prvem je kot pri $C$ enak $90^\circ - \alpha = \beta$, v drugem je kot pri $C$ enak $90^\circ - \beta = \alpha$. Oba imata pravi kot pri $D$, zato sta po KK podobna. Ustrezna oglišča so $A \leftrightarrow C$, $C \leftrightarrow B$, $D \leftrightarrow D$.« -/
theorem podobnost_malih {A B C D : P} (h : PravokotniVisina A B C D) :
    ∠ A C D = π / 2 - ∠ B A C ∧ π / 2 - ∠ B A C = ∠ A B C ∧ ∠ D C B = π / 2 - ∠ A B C ∧ π / 2 - ∠ A B C = ∠ B A C ∧
    ∠ A D C = π / 2 ∧ ∠ B D C = π / 2 ∧ Similar ![A, C, D] ![C, B, D] := by
  obtain ⟨k1, -, k3, -, k5, -, k7, k8⟩ := koti_treh h
  exact ⟨by linarith, by linarith, by linarith, by linarith, k7, k8, (zveze h).sD⟩
example := podobnost_malih (h := prica9.tri)
/-- Bolj natančno: |AB|/|CB| = |CB|/|DB| (c/a = a/c_a), zato a² = c·c_a.
trditev: MAT-SS-2/podobnost#dokaz-a
besedilo: »$$\frac{|AB|}{|CB|} = \frac{|CB|}{|DB|} \;\Rightarrow\; \frac{c}{a} = \frac{a}{c_a} \;\Rightarrow\; a^2 = c \cdot c_a.$$« -/
theorem dokaz_a {A B C D : P} (h : PravokotniVisina A B C D) :
    dist A B / dist C B = dist C B / dist D B ∧ dist A B / dist B C = dist B C / dist D B ∧
    dist B C ^ 2 = dist A B * dist D B := by
  rw [dist_comm C B]; exact ⟨(ustno2 h).2.1, (ustno2 h).2.1, (zveze h).a⟩
example := dokaz_a (h := prica9.tri)
/-- Bolj natančno: iz △ABC ∼ △ACD je c/b = b/c_b, torej b² = c·c_b.
trditev: MAT-SS-2/podobnost#dokaz-b
besedilo: »Iz $\triangle ABC \sim \triangle ACD$ podobno sledi $\dfrac{c}{b} = \dfrac{b}{c_b}$, torej $b^2 = c \cdot c_b$.« -/
theorem dokaz_b {A B C D : P} (h : PravokotniVisina A B C D) :
    Similar ![A, B, C] ![A, C, D] ∧ dist A B / dist A C = dist A C / dist A D ∧ dist A C ^ 2 = dist A B * dist A D := by
  have z := zveze h
  exact ⟨z.sA, by rw [div_eq_div_iff z.pb.ne' z.pcb.ne']; linarith [z.b], z.b⟩
example := dokaz_b (h := prica9.tri)
/-- Bolj natančno: |AD|/|CD| = |CD|/|DB| (c_b/v_c = v_c/c_a), zato v_c² = c_a·c_b.
trditev: MAT-SS-2/podobnost#dokaz-v
besedilo: »$$\frac{|AD|}{|CD|} = \frac{|CD|}{|DB|} \;\Rightarrow\; \frac{c_b}{v_c} = \frac{v_c}{c_a} \;\Rightarrow\; v_c^2 = c_a \cdot c_b.$$« -/
theorem dokaz_v {A B C D : P} (h : PravokotniVisina A B C D) :
    dist A D / dist C D = dist C D / dist D B ∧ dist C D ^ 2 = dist D B * dist A D := by
  have z := zveze h
  exact ⟨by rw [div_eq_div_iff z.pv.ne' z.pca.ne']; linarith [z.v], z.v⟩
example := dokaz_v (h := prica9.tri)
/-- Bolj natančno (Pitagorov izrek): a² + b² = c·c_a + c·c_b = c(c_a + c_b) = c·c = c².
trditev: MAT-SS-2/podobnost#dokaz-pitagora
besedilo: »$$a^2 + b^2 = c \cdot c_a + c \cdot c_b = c\,(c_a + c_b) = c \cdot c = c^2.$$« -/
theorem dokaz_pitagora {A B C D : P} (h : PravokotniVisina A B C D) :
    dist B C ^ 2 + dist A C ^ 2 = dist A B * dist D B + dist A B * dist A D ∧
    dist A B * dist D B + dist A B * dist A D = dist A B * (dist D B + dist A D) ∧
    dist A B * (dist D B + dist A D) = dist A B * dist A B ∧ dist A B * dist A B = dist A B ^ 2 := by
  have z := zveze h
  exact ⟨by rw [z.a, z.b], by ring, by rw [← z.c], by ring⟩
example := dokaz_pitagora (h := prica9.tri)

/-! ## Preveri se -/
/-- Preveri se 1, napačna pot a² = c·c_b: c_b = |AD| leži ob kateti b (ob oglišču A). Velja a² = c·c_a, a² = c·c_b pa
samo, kadar je c_a = c_b (na risbi ne: 15² ≠ 25·16).
trditev: MAT-SS-2/podobnost#kviz1-napaka
besedilo: »$c_b$ leži ob kateti $b$ (med $A$ in $D$). Pri kateti $a$ vzameš odsek ob njej, $c_a = |DB|$.« -/
theorem kviz1_napaka {A B C D : P} (h : PravokotniVisina A B C D) :
    Sbtw ℝ A D B ∧ dist B C ^ 2 = dist A B * dist D B ∧
    (dist B C ^ 2 = dist A B * dist A D ↔ dist D B = dist A D) ∧ (15:ℝ) ^ 2 ≠ 25 * 16 := by
  have z := zveze h
  refine ⟨(nozisce_med h).1, z.a, ?_, by norm_num⟩
  rw [z.a]; exact mul_right_inj' z.pc.ne'
example := kviz1_napaka (h := prica9.tri)
/-- Preveri se 1: a² = c·c_a; v trikotniku z odsekoma 9 in 16 je a = 15, c = 25 in 15² = 25·9.
trditev: MAT-SS-2/podobnost#kviz1
besedilo: »Evklidov izrek: kvadrat katete je zmnožek hipotenuze in odseka ob tej kateti. Na risbi $15^2 = 25 \cdot 9$.« -/
theorem kviz1 {A B C D : P} (h : PravokotniVisina A B C D) :
    dist B C ^ 2 = dist A B * dist D B ∧ dist A C ^ 2 = dist A B * dist A D ∧
    (dist D B = 9 → dist A D = 16 → dist B C = 15 ∧ dist A B = 25) ∧ (15:ℝ) ^ 2 = 25 * 9 :=
  ⟨(zveze h).a, (zveze h).b, fun h1 h2 => ⟨(primer3_a h h1 h2).2.2.2, (primer3_c h h1 h2).2.2⟩, by norm_num⟩
example := ((kviz1 (h := prica9.tri)).2.2.1) prica9.ca prica9.cb
/-- Preveri se 3: razmerje ploščin k² = 9 da (za k > 0) k = 3; napačna odgovora 9 in 4,5 nista koeficient.
trditev: MAT-SS-2/podobnost#kviz3
besedilo: »Razmerje ploščin je $k^2 = 9$, zato $k = 3$.« -/
theorem kviz3 (k : ℝ) (hk : 0 < k) : k ^ 2 = 9 ↔ k = 3 := by
  rw [show (9:ℝ) = 3 ^ 2 by norm_num]; exact koren hk.le (by norm_num)
/-- Predpostavke trditve `kviz3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 3 := by norm_num
  kviz3 (hk := w)
/-- Preveri se 3, napačni odgovor 9: iz k² = 9 (k > 0) je k = √9 = 3; 9 je razmerje ploščin in ne koeficient (9² ≠ 9).
trditev: MAT-SS-2/podobnost#kviz3-napaka
besedilo: »To je razmerje ploščin, $k^2$. Dolžine se povečajo za $k = \sqrt{9}$.« -/
theorem kviz3_napaka (k : ℝ) (hk : 0 < k) (h : k ^ 2 = 9) : k = √9 ∧ √(9:ℝ) = 3 ∧ k ≠ 9 := by
  have e := kvd hk.le (by norm_num : (0:ℝ) ≤ 3) h (by norm_num)
  exact ⟨e.1, by rw [← e.1, e.2], by rw [e.2]; norm_num⟩
example := kviz3_napaka (k := 3) (hk := by norm_num) (h := by norm_num)
/-- Preveri se 4: 1 cm na sliki pomeni 3500/3,5 = 1000 km, krater 0,2·1000 = 200 km (napaka 0,2·3500 = 700).
trditev: MAT-SS-2/podobnost#kviz4
besedilo: »Krater in Luna sta na sliki pomanjšana z istim koeficientom: $1\,\text{cm}$ na sliki je $1000\,\text{km}$, zato $0{,}2\,\text{cm}$ pomeni $200\,\text{km}$.« -/
theorem kviz4 : (3500:ℝ) / 3.5 = 1000 ∧ (0.2:ℝ) * 1000 = 200 ∧ (0.2:ℝ) / 3.5 * 3500 = 200 ∧ (0.2:ℝ) * 3500 = 700 := by
  norm_num
/-- Preveri se 5: c = 4 + 21 = 25, a² = 25·4 = 100, a = 10 cm; √(4·21) = √84 je višina, √(25·21) = √525 uporabi napačen
odsek.
trditev: MAT-SS-2/podobnost#kviz5
besedilo: »Najprej hipotenuza $c = 4 + 21 = 25\,\text{cm}$, nato Evklidov izrek $a^2 = 25 \cdot 4 = 100$, torej $a = 10\,\text{cm}$.« -/
theorem kviz5 : (4:ℝ) + 21 = 25 ∧ (25:ℝ) * 4 = 100 ∧ (∀ a : ℝ, 0 ≤ a → (a ^ 2 = 100 ↔ a = 10)) ∧ (4:ℝ) * 21 = 84 ∧
    (25:ℝ) * 21 = 525 := by
  refine ⟨by norm_num, by norm_num, fun a ha => ?_, by norm_num, by norm_num⟩
  rw [show (100:ℝ) = 10 ^ 2 by norm_num]; exact koren ha (by norm_num)
example := kviz5.2.2.1 10 (by norm_num)
/-- Preveri se 6 (in blok RACUN): razteg s S(1, 2) in k = −2 preslika T(3, 5) v T'(−3, −4): x' = 1 + (−2)(3 − 1) = 1 − 4 =
−3, y' = 2 + (−2)(5 − 2) = −4; napake: 1 + 2·2 = 5, −2·3 = −6, −2·(3 − 1) = −4.
trditev: MAT-SS-2/podobnost#kviz6
besedilo: »$x' = 1 + (-2) \cdot (3 - 1) = 1 - 4 = -3$. (Druga koordinata: $y' = 2 + (-2) \cdot (5 - 2) = -4$, torej $T'(-3, -4)$.)« -/
theorem kviz6 :
    AffineMap.homothety ((1, 2) : ℝ × ℝ) (-2:ℝ) (3, 5) = (-3, -4) ∧ (1:ℝ) + (-2) * (3 - 1) = 1 - 4 ∧
    (1:ℝ) - 4 = -3 ∧ (2:ℝ) + (-2) * (5 - 2) = -4 ∧ (1:ℝ) + 2 * (3 - 1) = 5 ∧ (-2:ℝ) * 3 = -6 ∧
    (-2:ℝ) * (3 - 1) = -4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [(razteg_koordinate _ _ _ _ _).1]; norm_num
/-- Preveri se 6, napačni odgovor 5 (vzet k = 2): x' = 1 + 2·(3 − 1) = 5 namesto −3; pri k = −2 leži S strogo med T in T'.
trditev: MAT-SS-2/podobnost#kviz6-napaka-5
besedilo: »Vzel si $k = 2$. Pri negativnem $k$ leži $T'$ na drugi strani središča.« -/
theorem kviz6_napaka5 :
    (AffineMap.homothety ((1, 2) : ℝ × ℝ) (2:ℝ) (3, 5)).1 = 5 ∧
    (AffineMap.homothety ((1, 2) : ℝ × ℝ) (-2:ℝ) (3, 5)).1 = -3 ∧ (5:ℝ) ≠ -3 ∧
    (∀ (S T : P) (k : ℝ), k < 0 → T ≠ S → Sbtw ℝ T S (AffineMap.homothety S k T)) := by
  refine ⟨?_, ?_, by norm_num, fun S T k h1 h2 => razteg_negativen h1 h2⟩ <;> (rw [(razteg_koordinate _ _ _ _ _).1]; norm_num)
example := (kviz6_napaka5 (P := ℂ)).2.2.2 0 1 (-2) (by norm_num) one_ne_zero
/-- Preveri se 6, napačni odgovor −4: −2·(3 − 1) = −4 je le pomnoženi odmik, s prištetim x_S = 1 je x' = −3 ≠ −4; druga
koordinata je y' = −4.
trditev: MAT-SS-2/podobnost#kviz6-napaka-4
besedilo: »Če si izračunal $-2 \cdot (3 - 1)$, je to le pomnoženi odmik, prišteti mu moraš še $x_S = 1$. Če si izračunal drugo koordinato $y' = -4$: sprašujemo po prvi, $x'$.« -/
theorem kviz6_napaka4 :
    (-2:ℝ) * (3 - 1) = -4 ∧ (AffineMap.homothety ((1, 2) : ℝ × ℝ) (-2:ℝ) (3, 5)).1 = 1 + (-2) * (3 - 1) ∧
    (1:ℝ) + (-2) * (3 - 1) = -3 ∧ (-3:ℝ) ≠ -4 ∧ (AffineMap.homothety ((1, 2) : ℝ × ℝ) (-2:ℝ) (3, 5)).2 = -4 := by
  exact ⟨by norm_num, by rw [(razteg_koordinate _ _ _ _ _).1], by norm_num, by norm_num, by
    rw [(razteg_koordinate _ _ _ _ _).1]; norm_num⟩
/-- Preveri se 7, napačni odgovor −45: ploščina (mera) slike je (−3)² = 9-kratnik ploščine lika; za lik s ploščino 5 je 45
in ni negativna.
trditev: MAT-SS-2/podobnost#kviz7-napaka-45
besedilo: »Ploščina ni negativna. Razmerje ploščin je $k^2 = (-3)^2 = 9$.« -/
theorem kviz7_napaka45 (S : EuclideanSpace ℝ (Fin 2)) (s : Set (EuclideanSpace ℝ (Fin 2)))
    (h : MeasureTheory.volume s = 5) :
    (-3:ℝ) ^ 2 = 9 ∧ MeasureTheory.volume (AffineMap.homothety S (-3:ℝ) '' s) = 45 ∧ ¬ (0:ℝ) ≤ -45 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [razteg_ploscina, h, show ((-3:ℝ)) ^ 2 = (9:ℕ) by norm_num, ENNReal.ofReal_natCast]; norm_num
example := kviz7_napaka45 (S := 0) (s := Metric.closedBall 0 √(5 / π)) (h := by
  rw [EuclideanSpace.volume_closedBall_fin_two, ← ENNReal.ofReal_pow (by positivity), Real.sq_sqrt (by positivity),
    ← ENNReal.ofReal_mul (by positivity), div_mul_cancel₀ _ Real.pi_ne_zero]; norm_num)
/-- Preveri se 7, napačni odgovor 15: |k| = 3 množi dolžine, ploščino pa k² = 9; 3·5 = 15 ≠ 45 = 9·5.
trditev: MAT-SS-2/podobnost#kviz7-napaka-15
besedilo: »Dolžine se pomnožijo s $|k| = 3$, ploščina pa s $k^2 = 9$.« -/
theorem kviz7_napaka15 (S A B : P) :
    dist (AffineMap.homothety S (-3:ℝ) A) (AffineMap.homothety S (-3:ℝ) B) = |(-3:ℝ)| * dist A B ∧ |(-3:ℝ)| = 3 ∧
    (∀ S A B C : ℝ × ℝ, pl (AffineMap.homothety S (-3:ℝ) A) (AffineMap.homothety S (-3:ℝ) B)
      (AffineMap.homothety S (-3:ℝ) C) = 9 * pl A B C) ∧ (3:ℝ) * 5 = 15 ∧ (15:ℝ) ≠ 9 * 5 := by
  refine ⟨by rw [dist_homothety, Real.norm_eq_abs], by norm_num, fun S A B C => ?_, by norm_num, by norm_num⟩
  rw [ploscina_trikotnika_razteg]; norm_num
/-- Preveri se 7 (in blok RACUN): pri k = −3 se ploščina 5 cm² pomnoži s k² = 9: 9·5 = 45 cm² (ne −45, ne 15).
trditev: MAT-SS-2/podobnost#kviz7
besedilo: »Slika je podobna liku s koeficientom $|k| = 3$, zato je njena ploščina $9 \cdot 5\,\text{cm}^2 = 45\,\text{cm}^2$.« -/
theorem kviz7 : (-3:ℝ) ^ 2 = 9 ∧ (-3:ℝ) ^ 2 * 5 = 45 ∧ |(-3:ℝ)| = 3 ∧ (3:ℝ) * 5 = 15 := by norm_num

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `izrek_KK` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ¬ Collinear ℝ {(1:ℂ), 0, Complex.I} :=
    nekolinearne 1 0 Complex.I primer_pravi_kot one_ne_zero Complex.I_ne_zero
  izrek_KK (h := w) (h₁ := rfl) (h₂ := rfl)
/-- Predpostavke trditve `izrek_SSS` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : dist (1:ℂ) 0 ≠ 0 ∧ dist (1:ℂ) 0 * dist (0:ℂ) Complex.I = dist (0:ℂ) Complex.I * dist (1:ℂ) 0 ∧ dist (1:ℂ) 0 * dist Complex.I (1:ℂ) = dist Complex.I (1:ℂ) * dist (1:ℂ) 0 := by
    refine ⟨by simp, by ring, by ring⟩
  izrek_SSS (h := w.1) (h' := w.1) (e1 := w.2.1) (e2 := w.2.2)
/-- Predpostavke trditve `izrek_SKS` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ¬ Collinear ℝ {(1:ℂ), 0, Complex.I} ∧ dist (1:ℂ) 0 * dist (0:ℂ) Complex.I = dist (0:ℂ) Complex.I * dist (1:ℂ) 0 :=
    ⟨nekolinearne 1 0 Complex.I primer_pravi_kot one_ne_zero Complex.I_ne_zero, by ring⟩
  izrek_SKS (h := w.1) (h' := w.1) (hk := rfl) (hd := w.2)
/-- Predpostavke trditve `evklid_visinski` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  evklid_visinski (hD := primer_risba.1) (hCD := primer_risba.2.1) (hC := primer_risba.2.2)
/-- Predpostavke trditve `tretji_kot` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℂ) ≠ 1 ∧ ∠ (1:ℂ) 0 Complex.I = π / 2 ∧ (1:ℂ) ≠ 0 ∧ Complex.I ≠ 0 :=
    ⟨zero_ne_one, primer_pravi_kot, one_ne_zero, Complex.I_ne_zero⟩
  tretji_kot (1:ℂ) 0 Complex.I (1:ℂ) 0 Complex.I w.1 w.1 rfl rfl
/-- Predpostavke trditve `primer1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  primer1.2.2.2.2.2 15 20 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_SS_2.Podobnost
