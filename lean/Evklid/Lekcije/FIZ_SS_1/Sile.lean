/-
vir: content/lessons/FIZ-SS-1/sile.md
sha256: a5baa4e5dc22892993be7d568fe467e1a681de3fb6db870deb3c8162c0df3941
Model: sila je vektor v ravnini, par komponent (ℝ × ℝ; prva vodoravno ali proti vzhodu, druga navzgor ali proti severu). `vel` je velikost
√(x² + y²), `vek F α` sila velikosti F pod kotom α stopinj nad vodoravnico, rezultanta je vsota vektorjev, `R a b φ` velikost
rezultante sil a in b, ki oklepata kot φ stopinj. Ravnovesje: vsota vseh sil je (0, 0). Teža je m·g navzdol, g = 9,81; sila podlage P
navzgor. Količine so realna števila v N, kg, m/s²; enote so izpuščene, razen kjer je trditev o enotah (vektorji potenc kg, m, s).
»≈« in »okoli« sta dokazana z mejami (napaka največ pol zadnjega zapisanega mesta), koti v stopinjah.
Ni v Leanu: kaj je sila in katere vrste sil so (opisi, prijemališča), poskus z dinamometri, da se sile v naravi res seštevajo kot
vektorji, da teža pojema na Luni ravno šestkrat (podatek), risbe in njihovo merilo, opis stojala in magnetnega nosilca, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.Sile

open Real (sin cos tan)
open scoped Real

/-- Velikost vektorja v ravnini. -/
noncomputable def vel (a : ℝ × ℝ) : ℝ := √(a.1 ^ 2 + a.2 ^ 2)
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Sila velikosti F pod kotom α stopinj nad vodoravnico. -/
noncomputable def vek (F α : ℝ) : ℝ × ℝ := (F * cos (st α), F * sin (st α))
/-- Velikost rezultante sil a in b, ki oklepata kot φ stopinj. -/
noncomputable def R (a b φ : ℝ) : ℝ := vel (vek a 0 + vek b φ)

/-- pomozno -/
theorem koren {x b d : ℝ} (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) : |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith)).2 h2
  rw [abs_lt]; constructor <;> linarith

local macro "ocena" : tactic => `(tactic| (rw [abs_lt]; constructor <;> norm_num))
local macro "kor" : tactic => `(tactic| exact koren (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem st0 : st 0 = 0 := by unfold st; ring
/-- pomozno -/
theorem st90 : st 90 = π / 2 := by unfold st; ring
/-- pomozno -/
theorem st180 : st 180 = π := by unfold st; ring
/-- pomozno -/
theorem cos30 : cos (st 30) = √3 / 2 := by
  rw [← Real.cos_pi_div_six]; congr 1; unfold st; ring
/-- pomozno -/
theorem sin30 : sin (st 30) = 1 / 2 := by
  rw [← Real.sin_pi_div_six]; congr 1; unfold st; ring
/-- pomozno -/
theorem cos60 : cos (st 60) = 1 / 2 := by
  rw [← Real.cos_pi_div_three]; congr 1; unfold st; ring
/-- pomozno -/
theorem sin60 : sin (st 60) = √3 / 2 := by
  rw [← Real.sin_pi_div_three]; congr 1; unfold st; ring
/-- pomozno -/
theorem cos120 : cos (st 120) = -1 / 2 := by
  rw [show st 120 = π - st 60 by unfold st; ring, Real.cos_pi_sub, cos60]; norm_num
/-- pomozno -/
theorem koren3 : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Sinus in kosinus se zamenjata pri kotu, merjenem od navpičnice.
pomozno -/
theorem od_navpicnice (β : ℝ) : cos (st (90 - β)) = sin (st β) ∧ sin (st (90 - β)) = cos (st β) := by
  rw [show st (90 - β) = π / 2 - st β by unfold st; ring, Real.cos_pi_div_two_sub, Real.sin_pi_div_two_sub]
  exact ⟨rfl, rfl⟩

/-- pomozno -/
theorem st_mono {a b : ℝ} (h : a < b) : st a < st b := by
  unfold st; have := Real.pi_pos; nlinarith

/-- Na [0°, 180°] kosinus strogo pada.
pomozno -/
theorem cos_pada {a b : ℝ} (ha : 0 ≤ a) (h : a < b) (hb : b ≤ 180) : cos (st b) < cos (st a) := by
  refine Real.cos_lt_cos_of_nonneg_of_le_pi ?_ ?_ (st_mono h)
  · unfold st; have := Real.pi_pos; positivity
  · rw [← st180]; rcases hb.lt_or_eq with h1 | h1
    · exact (st_mono h1).le
    · rw [h1]

/-- Na [0°, 90°] sinus strogo narašča.
pomozno -/
theorem sin_raste {a b : ℝ} (ha : 0 ≤ a) (h : a < b) (hb : b ≤ 90) : sin (st a) < sin (st b) := by
  rw [← (od_navpicnice a).1, ← (od_navpicnice b).1]
  exact cos_pada (by linarith) (by linarith) (by linarith)

/-- Za kot strogo med 0° in 90° sta sinus in kosinus strogo med 0 in 1.
pomozno -/
theorem oster {α : ℝ} (h1 : 0 < α) (h2 : α < 90) : 0 < cos (st α) ∧ cos (st α) < 1 ∧ 0 < sin (st α) ∧ sin (st α) < 1 := by
  have a := cos_pada h1.le h2 (by norm_num)
  have b := cos_pada le_rfl h1 (by linarith)
  have c := sin_raste le_rfl h1 h2.le
  have d := sin_raste h1.le h2 le_rfl
  rw [st90, Real.cos_pi_div_two] at a
  rw [st0, Real.cos_zero] at b
  rw [st0, Real.sin_zero] at c
  rw [st90, Real.sin_pi_div_two] at d
  exact ⟨a, b, c, d⟩

/-- pomozno -/
theorem vel_vek {F : ℝ} (hF : 0 ≤ F) (α : ℝ) : vel (vek F α) = F := by
  unfold vel vek
  rw [show (F * cos (st α)) ^ 2 + (F * sin (st α)) ^ 2 = F ^ 2 * (sin (st α) ^ 2 + cos (st α) ^ 2) by ring,
    Real.sin_sq_add_cos_sq, mul_one, Real.sqrt_sq hF]

/-- Velikost rezultante iz velikosti sil in kota med njima; smer prve sile ni pomembna.
pomozno -/
theorem rezultanta (a b φ α : ℝ) : vel (vek a α + vek b (α + φ)) = √(a ^ 2 + b ^ 2 + 2 * a * b * cos (st φ)) := by
  unfold vel vek
  congr 1
  have e : cos (st φ) = cos (st (α + φ)) * cos (st α) + sin (st (α + φ)) * sin (st α) := by
    rw [← Real.cos_sub]; congr 1; unfold st; ring
  have h1 := Real.sin_sq_add_cos_sq (st α)
  have h2 := Real.sin_sq_add_cos_sq (st (α + φ))
  simp only [Prod.fst_add, Prod.snd_add]
  rw [e]; linear_combination a ^ 2 * h1 + b ^ 2 * h2

/-- pomozno -/
theorem R_enacba (a b φ : ℝ) : R a b φ = √(a ^ 2 + b ^ 2 + 2 * a * b * cos (st φ)) := by
  have := rezultanta a b φ 0; rwa [zero_add] at this

/-- pomozno -/
theorem R0 {a b : ℝ} (h : 0 ≤ a + b) : R a b 0 = a + b := by
  rw [R_enacba, st0, Real.cos_zero, show a ^ 2 + b ^ 2 + 2 * a * b * 1 = (a + b) ^ 2 by ring, Real.sqrt_sq h]
/-- pomozno -/
theorem R180 (a b : ℝ) : R a b 180 = |a - b| := by
  rw [R_enacba, st180, Real.cos_pi, show a ^ 2 + b ^ 2 + 2 * a * b * -1 = (a - b) ^ 2 by ring, Real.sqrt_sq_eq_abs]
/-- pomozno -/
theorem R90 (a b : ℝ) : R a b 90 = √(a ^ 2 + b ^ 2) := by
  rw [R_enacba, st90, Real.cos_pi_div_two, mul_zero, add_zero]

/-- Za a, b > 0 rezultanta strogo pada s kotom med 0° in 180°.
pomozno -/
theorem R_pada {a b φ ψ : ℝ} (ha : 0 < a) (hb : 0 < b) (h0 : 0 ≤ φ) (h : φ < ψ) (h1 : ψ ≤ 180) : R a b ψ < R a b φ := by
  rw [R_enacba, R_enacba]
  have hc := cos_pada h0 h h1
  have hm := Real.neg_one_le_cos (st ψ)
  have hab : 0 < 2 * a * b := by positivity
  apply Real.sqrt_lt_sqrt
  · nlinarith [sq_nonneg (a - b), mul_le_mul_of_nonneg_left hm hab.le]
  · linarith [mul_lt_mul_of_pos_left hc hab]

/-! ## Razlaga -/

/-- Kabel 3 N in prst 4 N: isto smer, nasprotni smeri, pravokotno.
trditev: FIZ-SS-1/sile#kabel-in-prst
besedilo: »Če kažeta v isto smer, ja. Če kažeta v nasprotni smeri, ostane le $1\,\mathrm{N}$. Če sta pravokotni, pa ne dobimo ne $7$ ne $1$, ampak $5\,\mathrm{N}$« -/
theorem kabel_in_prst : R 3 4 0 = 7 ∧ R 3 4 180 = 1 ∧ R 3 4 90 = 5 := by
  refine ⟨by rw [R0] <;> norm_num, by rw [R180]; norm_num, ?_⟩
  rw [R90, Real.sqrt_eq_iff_eq_sq] <;> norm_num

/-- Enoti kot potence (kg, m, s): N = kg·m/s², zato N/kg = m/s².
trditev: FIZ-SS-1/sile#enota-pospeska
besedilo: »saj je $1\,\mathrm{N/kg} = 1\,\mathrm{m/s^2}$« -/
theorem enota_pospeska (N kg m s : ℤ × ℤ × ℤ) (hkg : kg = (1, 0, 0)) (hm : m = (0, 1, 0)) (hs : s = (0, 0, 1))
    (hN : N = kg + m - 2 • s) : N - kg = m - 2 • s ∧ N - kg = (0, 1, -2) := by
  subst hkg hm hs hN; decide

example := enota_pospeska (1, 1, -2) (1, 0, 0) (0, 1, 0) (0, 0, 1) rfl rfl rfl (by decide)

/-- Šestkrat manjši g pri isti masi da šestkrat manjšo težo.
trditev: FIZ-SS-1/sile#teza-na-luni
besedilo: »Teža se zmanjša na približno šestino, ker je $F_\mathrm{g} = m\,g$ in se je zmanjšal $g$« -/
theorem teza_na_luni (m g gL T TL : ℝ) (hT : T = m * g) (hL : TL = m * gL) (hg : gL = g / 6) : TL = T / 6 := by
  rw [hT, hL, hg]; ring

example := teza_na_luni 0.17 9.81 1.635 1.6677 0.27795 (by norm_num) (by norm_num) (by norm_num)

/-- Sili v isti smeri: splošno (a, b ≥ 0) in 3 N + 4 N; rezultanta kaže v isto smer.
trditev: FIZ-SS-1/sile#ista-smer
besedilo: »sili v isti smeri seštejemo: $3\,\mathrm{N} + 4\,\mathrm{N} = 7\,\mathrm{N}$;« -/
theorem ista_smer (a b α : ℝ) : vek a α + vek b α = vek (a + b) α ∧ (0 ≤ a → 0 ≤ b → R a b 0 = a + b) ∧
    R 3 4 0 = 7 ∧ (3 + 4 : ℝ) = 7 := by
  refine ⟨?_, fun ha hb => R0 (by linarith), kabel_in_prst.1, by norm_num⟩
  ext <;> simp only [vek, Prod.fst_add, Prod.snd_add] <;> ring

example := (ista_smer 3 4 0).2.1 (by norm_num) (by norm_num)

/-- Nasprotni sili (a ≥ b): razlika, v smeri večje sile a.
trditev: FIZ-SS-1/sile#nasprotni-sili
besedilo: »nasprotni sili odštejemo: $4\,\mathrm{N} - 3\,\mathrm{N} = 1\,\mathrm{N}$, rezultanta kaže v smer večje;« -/
theorem nasprotni_sili (a b α : ℝ) (h : b ≤ a) :
    vek a α + vek b (α + 180) = vek (a - b) α ∧ vel (vek a α + vek b (α + 180)) = a - b ∧ R 4 3 180 = 1 ∧ (4 - 3 : ℝ) = 1 := by
  have e : vek a α + vek b (α + 180) = vek (a - b) α := by
    have h1 : st (α + 180) = st α + π := by unfold st; ring
    ext <;> simp only [vek, Prod.fst_add, Prod.snd_add, h1, Real.cos_add_pi, Real.sin_add_pi] <;> ring
  exact ⟨e, by rw [e, vel_vek (by linarith)], by rw [R180]; norm_num, by norm_num⟩

example := nasprotni_sili 4 3 0 (by norm_num)

/-- Pravokotni sili (skalarni produkt komponent je 0): Pitagorov izrek.
trditev: FIZ-SS-1/sile#pravokotni-sili
besedilo: »$$F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$$« -/
theorem pravokotni_sili (u w : ℝ × ℝ) (h : u.1 * w.1 + u.2 * w.2 = 0) : vel (u + w) = √(vel u ^ 2 + vel w ^ 2) := by
  have hk : ∀ a : ℝ × ℝ, vel a ^ 2 = a.1 ^ 2 + a.2 ^ 2 := fun a => Real.sq_sqrt (by positivity)
  rw [hk, hk]; unfold vel; congr 1
  simp only [Prod.fst_add, Prod.snd_add]; linear_combination 2 * h

example := pravokotni_sili (3, 0) (0, 4) (by norm_num)

/-- Večji kot med silama (0° do 180°, sili > 0) pomeni manjšo rezultanto, ki je med razliko in vsoto velikosti.
trditev: FIZ-SS-1/sile#kot-in-rezultanta
besedilo: »Ko je kot med silama večji, je rezultanta manjša. Leži nekje med razliko in vsoto velikosti« -/
theorem kot_in_rezultanta (a b φ : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 ≤ φ) (h1 : φ ≤ 180) :
    (∀ ψ, φ < ψ → ψ ≤ 180 → R a b ψ < R a b φ) ∧ |a - b| ≤ R a b φ ∧ R a b φ ≤ a + b := by
  refine ⟨fun ψ h h2 => R_pada ha hb h0 h h2, ?_, ?_⟩
  · rw [← R180]; rcases h1.lt_or_eq with h | h
    · exact (R_pada ha hb h0 h le_rfl).le
    · rw [h]
  · rw [← R0 (by linarith : 0 ≤ a + b)]; rcases h0.lt_or_eq with h | h
    · exact (R_pada ha hb le_rfl h h1).le
    · rw [← h]

example := kot_in_rezultanta 3 4 90 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (kot_in_rezultanta 3 4 90 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 120 (by norm_num) (by norm_num)

/-- Drsnik: 90° da 5,0 N, z večjim kotom je rezultanta manjša, pri 120° je √13 ≈ 3,6 N.
trditev: FIZ-SS-1/sile#drsnik-sto-dvajset
besedilo: »Slika kaže pravi kot in rezultanto $5{,}0\,\mathrm{N}$. Ko kot raste, je rezultanta vse manjša: pri $120^\circ$ na drsniku odčitaš okoli $3{,}6\,\mathrm{N}$« -/
theorem drsnik_sto_dvajset : R 3 4 90 = 5 ∧ (∀ φ ψ, 0 ≤ φ → φ < ψ → ψ ≤ 180 → R 3 4 ψ < R 3 4 φ) ∧ |R 3 4 120 - 3.6| < 0.05 := by
  refine ⟨kabel_in_prst.2.2, fun φ ψ h0 h h1 => R_pada (by norm_num) (by norm_num) h0 h h1, ?_⟩
  rw [R_enacba, cos120]; kor

example := drsnik_sto_dvajset.2.1 90 120 (by norm_num) (by norm_num) (by norm_num)

/-- Meje za cos 20° iz cos 60° = 1/2 = 4c³ − 3c, za sin 20° iz sin² + cos² = 1.
pomozno -/
theorem kot20 : 0.9396 < cos (st 20) ∧ cos (st 20) < 0.9398 ∧ 0.3417 < sin (st 20) ∧ sin (st 20) < 0.3423 := by
  have h3 : 4 * cos (st 20) ^ 3 - 3 * cos (st 20) = 1 / 2 := by
    rw [← Real.cos_three_mul, ← cos60]; congr 1; unfold st; ring
  have h2 : 0.86 < cos (st 20) := by
    have h4 := cos_pada (a := 20) (b := 30) (by norm_num) (by norm_num) (by norm_num)
    rw [cos30] at h4; have := koren3.1; norm_num at this ⊢; linarith
  have h0 := (oster (α := 20) (by norm_num) (by norm_num)).2.2.1
  have h1 := Real.sin_sq_add_cos_sq (st 20)
  generalize cos (st 20) = c at h1 h3 h2 ⊢
  generalize sin (st 20) = s at h0 h1 ⊢
  norm_num at h2
  have a : 2349 / 2500 < c := by
    by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * (2349 / 2500) + (2349 / 2500) ^ 2) - 3)]
  have b : c < 4699 / 5000 := by
    by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * (4699 / 5000) + (4699 / 5000) ^ 2) - 3)]
  norm_num
  exact ⟨a, b, by nlinarith, by nlinarith⟩

/-- Rezultanta 4 N: pri 110° je še malo večja od 4 N, pri 113° že malo manjša; kot je torej med 110° in 113°.
trditev: FIZ-SS-1/sile#drsnik-stiri-newtone
besedilo: »pri katerem kotu bo rezultanta okoli $4\,\mathrm{N}$, nato preveri z drsnikom (blizu $110^\circ$)« -/
theorem drsnik_stiri_newtone : |R 3 4 110 - 4| < 0.1 ∧ R 3 4 113 < 4 ∧
    ∀ φ, 0 ≤ φ → φ ≤ 180 → R 3 4 φ = 4 → 110 < φ ∧ φ < 113 := by
  have hc : cos (st 110) = -sin (st 20) := by
    rw [show st 110 = st 20 + π / 2 by unfold st; ring, Real.cos_add_pi_div_two]
  have h := kot20
  norm_num at h
  have hR : 4 < R 3 4 110 ∧ R 3 4 110 < 4.1 := by
    rw [R_enacba, hc]
    exact ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num; linarith), (Real.sqrt_lt' (by norm_num)).2 (by norm_num; linarith)⟩
  have hR3 : R 3 4 113 < 4 := by
    have hc3 : cos (st 113) = -(sin (st 20) * cos (st 3) + cos (st 20) * sin (st 3)) := by
      rw [← Real.sin_add, show st 113 = (st 20 + st 3) + π / 2 by unfold st; ring, Real.cos_add_pi_div_two]
    have p1 := Real.pi_gt_three
    have p2 := Real.pi_lt_d2
    norm_num at p2
    have x1 : 0.05 < st 3 := by unfold st; norm_num; linarith
    have x2 : st 3 < 0.053 := by unfold st; norm_num; linarith
    have s3 : 0.0499 < sin (st 3) := by
      have := Real.sin_gt_sub_cube (x := st 3) (by linarith)
      norm_num at x1 x2 ⊢
      nlinarith [pow_le_pow_left₀ (by linarith) x2.le 3]
    have c3 : 0.99 < cos (st 3) := by
      have := Real.one_sub_sq_div_two_le_cos (x := st 3)
      norm_num at x1 x2 ⊢
      nlinarith
    rw [R_enacba, hc3, Real.sqrt_lt' (by norm_num)]
    norm_num at s3 c3
    nlinarith [mul_lt_mul'' h.2.2.1 c3 (by norm_num) (by norm_num), mul_lt_mul'' h.1 s3 (by norm_num) (by norm_num)]
  refine ⟨by rw [abs_lt]; constructor <;> norm_num at hR ⊢ <;> linarith, hR3, fun φ h0 h1 h4 => ⟨?_, ?_⟩⟩
  swap
  · by_contra hf
    rcases (not_lt.1 hf).lt_or_eq with h5 | h5
    · have := R_pada (a := 3) (b := 4) (by norm_num) (by norm_num) (by norm_num) h5 h1; linarith
    · rw [← h5] at h4; linarith
  by_contra hf
  rcases (not_lt.1 hf).lt_or_eq with h5 | h5
  · have := R_pada (a := 3) (b := 4) (by norm_num) (by norm_num) h0 h5 (by norm_num); linarith [hR.1]
  · rw [h5] at h4; linarith [hR.1]

/-- Kot z rezultanto 4 N obstaja (priča za izpolnljivost).
pomozno -/
theorem prica_stiri : R 3 4 (Real.arccos (-9 / 24) * 180 / π) = 4 := by
  rw [R_enacba, show st (Real.arccos (-9 / 24) * 180 / π) = Real.arccos (-9 / 24) by
    unfold st; have := Real.pi_pos; field_simp, Real.cos_arccos (by norm_num) (by norm_num), Real.sqrt_eq_iff_eq_sq] <;> norm_num

example := drsnik_stiri_newtone.2.2 _ (by have := Real.arccos_nonneg (-9 / 24); have := Real.pi_pos; positivity)
  (by have := Real.arccos_le_pi (-9 / 24); have h := Real.pi_pos; rw [div_le_iff₀ h]; linarith) prica_stiri

/-- Skrajna kota; vsoto 7 N dobimo le pri kotu 0°.
trditev: FIZ-SS-1/sile#skrajna-kota
besedilo: »Pri $0^\circ$ in $180^\circ$ bi vse tri puščice ležale na isti premici: tam dobiš $7{,}0\,\mathrm{N}$ oziroma le $1{,}0\,\mathrm{N}$. Jaka je torej imel prav le v enem posebnem primeru« -/
theorem skrajna_kota : R 3 4 0 = 7 ∧ R 3 4 180 = 1 ∧ ∀ φ, 0 ≤ φ → φ ≤ 180 → (R 3 4 φ = 7 ↔ φ = 0) := by
  refine ⟨kabel_in_prst.1, kabel_in_prst.2.1, fun φ h0 h1 => ⟨fun h => ?_, fun h => by rw [h]; exact kabel_in_prst.1⟩⟩
  by_contra hn
  have := R_pada (a := 3) (b := 4) (by norm_num) (by norm_num) le_rfl (lt_of_le_of_ne h0 (Ne.symm hn)) h1
  rw [kabel_in_prst.1] at this; linarith

example := skrajna_kota.2.2 90 (by norm_num) (by norm_num)

/-- Telefon na mizi: ravnovesje teže T navzdol in sile podlage P navzgor pomeni enaki velikosti.
trditev: FIZ-SS-1/sile#telefon-ravnovesje
besedilo: »Za telefon na mizi: teža kaže navzdol, sila podlage enako močno navzgor« -/
theorem telefon_ravnovesje (T P : ℝ) : ((0 : ℝ), -T) + ((0 : ℝ), P) = (0, 0) ↔ P = T := by
  rw [Prod.mk_add_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨-, h⟩; linarith
  · rintro rfl; exact ⟨by ring, by ring⟩

/-- Oster kot s tangensom 4/3 je na stopinjo 53°.
pomozno -/
theorem kot53 {φ : ℝ} (h0 : 0 < φ) (h9 : φ < 90) (ht : tan (st φ) = 4 / 3) :
    cos (st φ) = 3 / 5 ∧ sin (st φ) = 4 / 5 ∧ |φ - 53| < 0.5 := by
  have ho := oster h0 h9
  rw [Real.tan_eq_sin_div_cos, div_eq_iff ho.1.ne'] at ht
  have h1 := Real.sin_sq_add_cos_sq (st φ)
  rw [ht] at h1
  have hc : cos (st φ) = 3 / 5 := by
    have : (cos (st φ) - 3 / 5) * (cos (st φ) + 3 / 5) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · linarith [ho.1]
  refine ⟨hc, by rw [ht, hc]; norm_num, ?_⟩
  have p1 := Real.pi_gt_d2
  have p2 := Real.pi_lt_d2
  norm_num at p1 p2
  have k3 := koren3
  norm_num at k3
  have hx : ∀ d, cos (st (60 - d)) = 1 / 2 * cos (st d) + √3 / 2 * sin (st d) := fun d => by
    rw [show st (60 - d) = st 60 - st d by unfold st; ring, Real.cos_sub, cos60, sin60]
  have hi : cos (st 53.5) < 3 / 5 := by
    rw [show (53.5 : ℝ) = 60 - 6.5 by norm_num, hx]
    have a := Real.cos_le_one (st 6.5)
    have b0 : 0 < st 6.5 := by unfold st; positivity
    have b := Real.sin_lt b0
    have c : st 6.5 < 0.1138 := by unfold st; norm_num; linarith
    norm_num at c
    nlinarith [mul_lt_mul_of_pos_left b (by linarith : 0 < √3 / 2)]
  have lo : 3 / 5 < cos (st 52.5) := by
    rw [show (52.5 : ℝ) = 60 - 7.5 by norm_num, hx]
    have c1 : 0.1308 < st 7.5 := by unfold st; norm_num; linarith
    have c2 : st 7.5 < 0.1313 := by unfold st; norm_num; linarith
    generalize st 7.5 = x at c1 c2 ⊢
    norm_num at c1 c2
    have a := Real.one_sub_sq_div_two_le_cos (x := x)
    have b := Real.sin_gt_sub_cube (x := x) (by linarith)
    have hs : 13 / 100 < sin x := by nlinarith [mul_pos (by linarith : 0 < x) (by linarith : 0 < x), mul_pos (mul_pos (by linarith : 0 < x) (by linarith : 0 < x)) (by linarith : 0 < x), mul_lt_mul_of_pos_left c2 (mul_pos (by linarith : 0 < x) (by linarith : 0 < x))]
    have hk : 99 / 100 < cos x := by nlinarith
    nlinarith [mul_pos (by linarith : 0 < √3 - 1.732) (by linarith : 0 < sin x)]
  rw [abs_lt]
  constructor
  · by_contra h
    rcases (by linarith [not_lt.1 h] : φ ≤ 52.5).lt_or_eq with h5 | h5
    · linarith [cos_pada h0.le h5 (by norm_num)]
    · rw [h5] at hc; linarith
  · by_contra h
    rcases (by linarith [not_lt.1 h] : 53.5 ≤ φ).lt_or_eq with h5 | h5
    · linarith [cos_pada (by norm_num) h5 (by linarith)]
    · rw [← h5] at hc; linarith

/-- Tak kot obstaja (priča za izpolnljivost).
pomozno -/
theorem prica53 : 0 < Real.arctan (4 / 3) * 180 / π ∧ Real.arctan (4 / 3) * 180 / π < 90 ∧
    tan (st (Real.arctan (4 / 3) * 180 / π)) = 4 / 3 := by
  have hp := Real.pi_pos
  have e : st (Real.arctan (4 / 3) * 180 / π) = Real.arctan (4 / 3) := by unfold st; field_simp
  refine ⟨by have := Real.arctan_pos.2 (by norm_num : (0 : ℝ) < 4 / 3); positivity, ?_, by rw [e, Real.tan_arctan]⟩
  rw [div_lt_iff₀ hp]; linarith [Real.arctan_lt_pi_div_two (4 / 3)]

/-- Trikotnik s katetama 3 in 4 in hipotenuzo 5 (α ob kateti 3): kotne funkcije in kot.
trditev: FIZ-SS-1/sile#trikotnik-tri-stiri
besedilo: »Na znanem trikotniku s katetama $3$ in $4$ ter hipotenuzo $5$ je za kot ob kateti $3$: $\cos\alpha = \frac{3}{5} = 0{,}6$, $\sin\alpha = \frac{4}{5} = 0{,}8$ in $\tan\alpha = \frac{4}{3}$, torej $\alpha \approx 53^\circ$« -/
theorem trikotnik_tri_stiri (α : ℝ) (h0 : 0 < α) (h9 : α < 90) (h3 : vek 5 α = (3, 4)) :
    (3 ^ 2 + 4 ^ 2 : ℝ) = 5 ^ 2 ∧ cos (st α) = 3 / 5 ∧ (3 / 5 : ℝ) = 0.6 ∧ sin (st α) = 4 / 5 ∧ (4 / 5 : ℝ) = 0.8 ∧
      tan (st α) = 4 / 3 ∧ |α - 53| < 0.5 := by
  have a := congrArg Prod.fst h3
  have b := congrArg Prod.snd h3
  simp only [vek] at a b
  have hc : cos (st α) = 3 / 5 := by linarith
  have hs : sin (st α) = 4 / 5 := by linarith
  have ht : tan (st α) = 4 / 3 := by rw [Real.tan_eq_sin_div_cos, hc, hs]; norm_num
  exact ⟨by norm_num, hc, by norm_num, hs, by norm_num, ht, (kot53 h0 h9 ht).2.2⟩

example := trikotnik_tri_stiri _ prica53.1 prica53.2.1 (by
  have h := kot53 prica53.1 prica53.2.1 prica53.2.2
  simp only [vek]; rw [h.1, h.2.1]; norm_num)

/-- cos 30° ≈ 0,87; kosinus 30 radianov je ≈ 0,15 (30 − 9,5π ≈ 0,155, cos 30 = sin(30 − 9,5π)).
trditev: FIZ-SS-1/sile#nacin-rad
besedilo: »V načinu RAD dobiš za $\cos 30^\circ$ namesto $0{,}87$ napačno število $0{,}15$« -/
theorem nacin_rad : |cos (st 30) - 0.87| < 0.005 ∧ |cos 30 - 0.15| < 0.005 := by
  have k3 := koren3
  norm_num at k3
  refine ⟨by rw [cos30, abs_lt]; constructor <;> norm_num <;> linarith, ?_⟩
  have e : cos 30 = sin (30 - 19 / 2 * π) := by
    rw [show (30 : ℝ) - 19 / 2 * π = 30 + π / 2 - (5 : ℕ) * (2 * π) by push_cast; ring, Real.sin_sub_nat_mul_two_pi,
      Real.sin_add_pi_div_two]
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  norm_num at p1 p2
  have x1 : 0.1548 < 30 - 19 / 2 * π := by norm_num; linarith
  have x2 : 30 - 19 / 2 * π < 0.1549 := by norm_num; linarith
  rw [e]
  generalize 30 - 19 / 2 * π = x at x1 x2 ⊢
  norm_num at x1 x2
  have h1 := Real.sin_lt (x := x) (by linarith)
  have h2 := Real.sin_gt_sub_cube (x := x) (by linarith)
  have h3 : x ^ 3 < 1 / 200 := by
    have : x ^ 3 ≤ (1549 / 10000) ^ 3 := pow_le_pow_left₀ (by linarith) x2.le 3
    norm_num at this ⊢; linarith
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- Vodoravna komponenta: priležna kateta; razmerje komponente in sile F ≠ 0 je cos α.
trditev: FIZ-SS-1/sile#komponenta-x
besedilo: »$$F_x = F\cos\alpha$$« -/
theorem komponenta_x (F α : ℝ) (hF : F ≠ 0) : (vek F α).1 = F * cos (st α) ∧ (vek F α).1 / F = cos (st α) :=
  ⟨rfl, mul_div_cancel_left₀ _ hF⟩

example := komponenta_x 2 30 (by norm_num)

/-- Navpična komponenta: nasprotna kateta.
trditev: FIZ-SS-1/sile#komponenta-y
besedilo: »$$F_y = F\sin\alpha$$« -/
theorem komponenta_y (F α : ℝ) (hF : F ≠ 0) : (vek F α).2 = F * sin (st α) ∧ (vek F α).2 / F = sin (st α) :=
  ⟨rfl, mul_div_cancel_left₀ _ hF⟩

example := komponenta_y 2 30 (by norm_num)

/-- Komponenti sta kateti: vsota kvadratov je kvadrat sile.
trditev: FIZ-SS-1/sile#pitagora-komponent
besedilo: »Preizkus: $F_x^2 + F_y^2 = F^2$« -/
theorem pitagora_komponent (F α : ℝ) : (vek F α).1 ^ 2 + (vek F α).2 ^ 2 = F ^ 2 := by
  simp only [vek]; linear_combination F ^ 2 * Real.sin_sq_add_cos_sq (st α)

/-- 2,0 N pod 30°: komponenti.
trditev: FIZ-SS-1/sile#kabel-komponenti
besedilo: »Slika kaže silo $2{,}0\,\mathrm{N}$ pod $30^\circ$: vodoravna komponenta je $1{,}73\,\mathrm{N}$, navpična $1{,}00\,\mathrm{N}$« -/
theorem kabel_komponenti : |(vek 2 30).1 - 1.73| < 0.005 ∧ (vek 2 30).2 = 1 := by
  have h := koren3
  simp only [vek]; rw [cos30, sin30]
  exact ⟨by rw [abs_lt]; constructor <;> norm_num at h ⊢ <;> linarith, by norm_num⟩

/-- Enaki komponenti (F > 0, kot od 0° do 90°) natanko pri 45°.
trditev: FIZ-SS-1/sile#enaki-komponenti
besedilo: »Komponenti sta enaki pri $45^\circ$, ker tam velja enačba $\cos\alpha = \sin\alpha$« -/
theorem enaki_komponenti (F α : ℝ) (hF : 0 < F) (h0 : 0 ≤ α) (h9 : α ≤ 90) :
    ((vek F α).1 = (vek F α).2 ↔ cos (st α) = sin (st α)) ∧ (cos (st α) = sin (st α) ↔ α = 45) := by
  refine ⟨by simp only [vek]; exact mul_right_inj' hF.ne', ?_⟩
  have e : cos (st 45) = sin (st 45) := by
    have := (od_navpicnice 45).1; norm_num at this; exact this
  constructor
  · intro h
    rcases lt_trichotomy α 45 with h1 | h1 | h1
    · linarith [cos_pada h0 h1 (by norm_num), sin_raste h0 h1 (by norm_num)]
    · exact h1
    · linarith [cos_pada (by norm_num) h1 (by linarith), sin_raste (by norm_num) h1 h9]
  · rintro rfl; exact e

example := enaki_komponenti 2 30 (by norm_num) (by norm_num) (by norm_num)

/-- Vodoravna komponenta pri 30° je večja od polovice sile (87 %); s kotom pada, navpična raste; pri 90° je le še navpična.
trditev: FIZ-SS-1/sile#strmejsi-kabel
besedilo: »Večja: $\cos 30^\circ \approx 0{,}87$, zato vodoravno deluje približno $87\,\%$ sile. Pri strmejšem kablu se vodoravna komponenta manjša, navpična pa raste. Pri $90^\circ$ kabel telefon le še dviguje.« -/
theorem strmejsi_kabel (F : ℝ) (hF : 0 < F) :
    F / 2 < (vek F 30).1 ∧ |cos (st 30) - 0.87| < 0.005 ∧
      (∀ α β, 0 ≤ α → α < β → β ≤ 90 → (vek F β).1 < (vek F α).1 ∧ (vek F α).2 < (vek F β).2) ∧ vek F 90 = (0, F) := by
  have h := koren3
  norm_num at h
  refine ⟨?_, nacin_rad.1, fun α β h0 h1 h2 => ⟨?_, ?_⟩, ?_⟩
  · simp only [vek]; rw [cos30]; nlinarith
  · exact mul_lt_mul_of_pos_left (cos_pada h0 h1 (by linarith)) hF
  · exact mul_lt_mul_of_pos_left (sin_raste h0 h1 h2) hF
  · simp [vek, st90]

example := strmejsi_kabel 2 (by norm_num)
example := (strmejsi_kabel 2 (by norm_num)).2.2.1 30 60 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1: telefon na mizi -/

/-- Obrazec: teža m·g navzdol in sila podlage P navzgor sta v ravnovesju natanko tedaj, ko je P = m·g; rezultanta ima velikost 0.
trditev: FIZ-SS-1/sile#obrazec-telefon
besedilo: »$F_\mathrm{g} = m\,g$; v ravnovesju je $F_\mathrm{r} = 0$« -/
theorem obrazec_telefon (m g P : ℝ) :
    (vel ((0, -(m * g)) + (0, P)) = 0 ↔ ((0 : ℝ), -(m * g)) + ((0 : ℝ), P) = (0, 0)) ∧
      (((0 : ℝ), -(m * g)) + ((0 : ℝ), P) = (0, 0) ↔ P = m * g) := by
  refine ⟨?_, telefon_ravnovesje _ _⟩
  rw [telefon_ravnovesje]
  unfold vel
  simp only [Prod.mk_add_mk, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add,
    Real.sqrt_sq_eq_abs, abs_eq_zero]
  constructor <;> intro h <;> linarith

/-- 1. korak: gram je tisočinka kilograma.
trditev: FIZ-SS-1/sile#telefon-masa
besedilo: »Masa v kilogramih: $170\,\mathrm{g} = 0{,}17\,\mathrm{kg}$« -/
theorem telefon_masa : (170 * (1 / 1000) : ℝ) = 0.17 := by norm_num

/-- 2. korak: teža.
trditev: FIZ-SS-1/sile#telefon-teza
besedilo: »Teža (sila Zemlje, na daljavo): $F_\mathrm{g} = 0{,}17\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 1{,}7\,\mathrm{N}$, navzdol.« -/
theorem telefon_teza (m g T : ℝ) (hT : T = m * g) (hm : m = 0.17) (hg : g = 9.81) : T = 0.17 * 9.81 ∧ |T - 1.7| < 0.05 := by
  rw [hT, hm, hg]; exact ⟨rfl, by ocena⟩

example := telefon_teza 0.17 9.81 (0.17 * 9.81) rfl rfl rfl

/-- 3. korak: iz ravnovesja je sila podlage enaka teži.
trditev: FIZ-SS-1/sile#telefon-podlaga
besedilo: »telefon miruje, zato mora biti enako velika in nasprotna, $F_\mathrm{pod} \approx 1{,}7\,\mathrm{N}$« -/
theorem telefon_podlaga (P : ℝ) (h : ((0 : ℝ), -(0.17 * 9.81)) + ((0 : ℝ), P) = (0, 0)) :
    P = 0.17 * 9.81 ∧ |P - 1.7| < 0.05 ∧ 0 < P := by
  have e := (telefon_ravnovesje _ _).1 h
  rw [e]; exact ⟨rfl, by ocena, by norm_num⟩

example := telefon_podlaga (0.17 * 9.81) ((telefon_ravnovesje _ _).2 rfl)

/-- 4. korak: enako veliki nasprotni sili imata rezultanto velikosti nič.
trditev: FIZ-SS-1/sile#telefon-rezultanta
besedilo: »Nasprotni sili odštejemo: $F_\mathrm{r} = 0$.« -/
theorem telefon_rezultanta (T α : ℝ) : vel (vek T α + vek T (α + 180)) = 0 ∧ R T T 180 = 0 :=
  ⟨by rw [(nasprotni_sili T T α le_rfl).2.1, sub_self], by rw [R180, sub_self, abs_zero]⟩

/-- 5. korak: odgovor.
trditev: FIZ-SS-1/sile#telefon-odgovor
besedilo: »Odgovor: nanj delujeta teža $1{,}7\,\mathrm{N}$ navzdol in sila mize $1{,}7\,\mathrm{N}$ navzgor; rezultanta je nič.« -/
theorem telefon_odgovor (T P : ℝ) (hT : T = 0.17 * 9.81) (h : ((0 : ℝ), -T) + ((0 : ℝ), P) = (0, 0)) :
    |T - 1.7| < 0.05 ∧ |P - 1.7| < 0.05 ∧ vel ((0, -T) + (0, P)) = 0 := by
  rw [hT] at h ⊢
  exact ⟨by ocena, (telefon_podlaga P h).2.1, by rw [h]; simp [vel]⟩

example := telefon_odgovor (0.17 * 9.81) (0.17 * 9.81) rfl ((telefon_ravnovesje _ _).2 rfl)

/-! ## Primer 2: dva kabla -/

/-- Obrazec: sili F₁ > 0 proti vzhodu in F₂ proti severu; rezultanta pod kotom φ od vzhoda.
trditev: FIZ-SS-1/sile#obrazec-kabla
besedilo: »$F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$, $\tan\varphi = \dfrac{F_2}{F_1}$« -/
theorem obrazec_kabla (F₁ F₂ r φ : ℝ) (h1 : 0 < F₁) (hr : 0 ≤ r) (h : (F₁, (0 : ℝ)) + ((0 : ℝ), F₂) = vek r φ) :
    r = √(F₁ ^ 2 + F₂ ^ 2) ∧ tan (st φ) = F₂ / F₁ := by
  have e : vek r φ = (F₁, F₂) := by rw [← h]; simp
  have a := congrArg Prod.fst e
  have b := congrArg Prod.snd e
  simp only [vek] at a b
  refine ⟨by rw [← vel_vek hr φ, e]; rfl, ?_⟩
  have hr0 : r ≠ 0 := by rintro rfl; linarith
  rw [← a, ← b, mul_div_mul_left _ _ hr0, Real.tan_eq_sin_div_cos]

/-- Rezultanta kablov obstaja: 5 N pod kotom s tangensom 4/3 (priča za izpolnljivost).
pomozno -/
theorem prica_kabla : ((3.0 : ℝ), (0 : ℝ)) + ((0 : ℝ), (4.0 : ℝ)) = vek 5 (Real.arctan (4 / 3) * 180 / π) := by
  have h := kot53 prica53.1 prica53.2.1 prica53.2.2
  simp only [vek]; rw [h.1, h.2.1]; norm_num

example := obrazec_kabla 3.0 4.0 _ _ (by norm_num) (by norm_num) prica_kabla

/-- 1. korak: velikost.
trditev: FIZ-SS-1/sile#kabla-velikost
besedilo: »Sili sta pravokotni, zato velja Pitagorov izrek: $F_\mathrm{r} = \sqrt{3{,}0^2 + 4{,}0^2}\,\mathrm{N} = 5{,}0\,\mathrm{N}$.« -/
theorem kabla_velikost (r φ : ℝ) (hr : 0 ≤ r) (h : ((3.0 : ℝ), (0 : ℝ)) + ((0 : ℝ), (4.0 : ℝ)) = vek r φ) :
    r = √(3.0 ^ 2 + 4.0 ^ 2) ∧ √(3.0 ^ 2 + 4.0 ^ 2) = 5.0 := by
  refine ⟨(obrazec_kabla 3.0 4.0 r φ (by norm_num) hr h).1, ?_⟩
  rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num

example := kabla_velikost _ _ (by norm_num) prica_kabla

/-- 2. korak: smer (φ med 0° in 90°).
trditev: FIZ-SS-1/sile#kabla-smer
besedilo: »Smer: v pravokotnem trikotniku je $\tan\varphi = \dfrac{4{,}0}{3{,}0} \approx 1{,}33$, torej $\varphi \approx 53^\circ$ (tipka $\tan^{-1}$ na računalu).« -/
theorem kabla_smer (r φ : ℝ) (hr : 0 ≤ r) (h0 : 0 < φ) (h9 : φ < 90)
    (h : ((3.0 : ℝ), (0 : ℝ)) + ((0 : ℝ), (4.0 : ℝ)) = vek r φ) :
    tan (st φ) = 4.0 / 3.0 ∧ |(4.0 / 3.0 : ℝ) - 1.33| < 0.005 ∧ |φ - 53| < 0.5 := by
  have e := (obrazec_kabla 3.0 4.0 r φ (by norm_num) hr h).2
  exact ⟨e, by ocena, (kot53 h0 h9 (by rw [e]; norm_num)).2.2⟩

example := kabla_smer _ _ (by norm_num) prica53.1 prica53.2.1 prica_kabla

/-- 3. korak: odgovor; 7 N ni prava velikost.
trditev: FIZ-SS-1/sile#kabla-odgovor
besedilo: »Odgovor: rezultanta sil obeh kablov je $5{,}0\,\mathrm{N}$ in kaže $53^\circ$ od vzhoda proti severu. Jakova trditev o $7\,\mathrm{N}$ tu ne drži.« -/
theorem kabla_odgovor (r φ : ℝ) (hr : 0 ≤ r) (h0 : 0 < φ) (h9 : φ < 90)
    (h : ((3.0 : ℝ), (0 : ℝ)) + ((0 : ℝ), (4.0 : ℝ)) = vek r φ) : r = 5.0 ∧ |φ - 53| < 0.5 ∧ r ≠ 7 := by
  have e := (kabla_velikost r φ hr h).1.trans (kabla_velikost r φ hr h).2
  exact ⟨e, (kabla_smer r φ hr h0 h9 h).2.2, by rw [e]; norm_num⟩

example := kabla_odgovor _ _ (by norm_num) prica53.1 prica53.2.1 prica_kabla

/-! ## Primer 3: kabel pod kotom -/

/-- Obrazec: navpično ravnovesje teže T, sile kabla F pod kotom α in sile podlage P.
trditev: FIZ-SS-1/sile#obrazec-kabel
besedilo: »$F_x = F\cos\alpha$, $F_y = F\sin\alpha$; navpično: $F_\mathrm{pod} = F_\mathrm{g} - F_y$« -/
theorem obrazec_kabel (F α T P : ℝ) : (vek F α).1 = F * cos (st α) ∧ (vek F α).2 = F * sin (st α) ∧
    ((vek F α + (0, P) + (0, -T)).2 = 0 ↔ P = T - (vek F α).2) := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [Prod.snd_add]; constructor <;> intro h <;> linarith

/-- 1. korak: vodoravna komponenta.
trditev: FIZ-SS-1/sile#kabel-vodoravno
besedilo: »Vodoravna komponenta leži ob kotu, zato kosinus: $F_x = 2{,}0\,\mathrm{N} \cdot \cos 30^\circ \approx 1{,}7\,\mathrm{N}$.« -/
theorem kabel_vodoravno : (vek 2.0 30).1 = 2.0 * cos (st 30) ∧ |2.0 * cos (st 30) - 1.7| < 0.05 := by
  have h := koren3
  refine ⟨rfl, ?_⟩
  rw [cos30, abs_lt]; constructor <;> norm_num at h ⊢ <;> linarith

/-- 2. korak: navpična komponenta.
trditev: FIZ-SS-1/sile#kabel-navpicno
besedilo: »Navpična komponenta je nasprotna kateta, zato sinus: $F_y = 2{,}0\,\mathrm{N} \cdot \sin 30^\circ = 1{,}0\,\mathrm{N}$.« -/
theorem kabel_navpicno : (vek 2.0 30).2 = 2.0 * sin (st 30) ∧ 2.0 * sin (st 30) = 1.0 := by
  refine ⟨rfl, ?_⟩; rw [sin30]; norm_num

/-- 3. korak: teža telefona z 0,20 kg.
trditev: FIZ-SS-1/sile#kabel-teza
besedilo: »Teža telefona: $F_\mathrm{g} = 0{,}20\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 2{,}0\,\mathrm{N}$.« -/
theorem kabel_teza (m g T : ℝ) (hT : T = m * g) (hm : m = 0.20) (hg : g = 9.81) : T = 0.20 * 9.81 ∧ |T - 2.0| < 0.05 := by
  rw [hT, hm, hg]; exact ⟨rfl, by ocena⟩

example := kabel_teza 0.20 9.81 (0.20 * 9.81) rfl rfl rfl

/-- 4. korak: sila podlage iz navpičnega ravnovesja; z zaokroženo težo 1,0, natančno 0,962 ≈ 1,0.
trditev: FIZ-SS-1/sile#kabel-podlaga
besedilo: »Navpično je telefon v ravnovesju: navzgor delujeta $F_y$ in $F_\mathrm{pod}$, navzdol teža. Zato $F_\mathrm{pod} = 2{,}0\,\mathrm{N} - 1{,}0\,\mathrm{N} = 1{,}0\,\mathrm{N}$.« -/
theorem kabel_podlaga (P : ℝ) (h : (vek 2.0 30 + (0, P) + (0, -(0.20 * 9.81))).2 = 0) :
    (vek 2.0 30).2 + P = 0.20 * 9.81 ∧ (2.0 - 1.0 : ℝ) = 1.0 ∧ |P - 1.0| < 0.05 := by
  have e := (obrazec_kabel 2.0 30 (0.20 * 9.81) P).2.2.1 h
  have e2 := kabel_navpicno.1.trans kabel_navpicno.2
  rw [e, e2]; exact ⟨by norm_num, by norm_num, by ocena⟩

/-- pomozno -/
theorem prica_kabel : (vek 2.0 30 + (0, 0.962) + (0, -(0.20 * 9.81))).2 = 0 := by
  rw [(obrazec_kabel 2.0 30 (0.20 * 9.81) 0.962).2.2, kabel_navpicno.1, kabel_navpicno.2]; norm_num

example := kabel_podlaga _ prica_kabel

/-- 5. korak: odgovor; P je okoli polovica teže (0,962 : 1,962 ≈ 0,49).
trditev: FIZ-SS-1/sile#kabel-odgovor
besedilo: »kabel vleče vodoravno z $1{,}7\,\mathrm{N}$ in dviguje z $1{,}0\,\mathrm{N}$; miza zato podpira telefon le še z okoli $1{,}0\,\mathrm{N}$, to je s polovico teže« -/
theorem kabel_odgovor (P : ℝ) (h : (vek 2.0 30 + (0, P) + (0, -(0.20 * 9.81))).2 = 0) :
    |(vek 2.0 30).1 - 1.7| < 0.05 ∧ (vek 2.0 30).2 = 1.0 ∧ |P - 1.0| < 0.05 ∧ |P / (0.20 * 9.81) - 0.5| < 0.05 := by
  refine ⟨kabel_vodoravno.2, kabel_navpicno.2, (kabel_podlaga P h).2.2, ?_⟩
  rw [(obrazec_kabel 2.0 30 (0.20 * 9.81) P).2.2.1 h, kabel_navpicno.1, kabel_navpicno.2]; ocena

example := kabel_odgovor _ prica_kabel

/-! ## Primer 4: dron -/

/-- Kot β je merjen od navpičnice, od vodoravnice torej 90° − β: ob kotu je navpična komponenta.
trditev: FIZ-SS-1/sile#obrazec-dron
besedilo: »Komponenta ob kotu: $F\cos\beta$; nasprotna komponenta: $F\sin\beta$« -/
theorem obrazec_dron (F β : ℝ) : (vek F (90 - β)).2 = F * cos (st β) ∧ (vek F (90 - β)).1 = F * sin (st β) := by
  simp only [vek]; rw [(od_navpicnice β).1, (od_navpicnice β).2]; exact ⟨rfl, rfl⟩

/-- 1. korak: navpična komponenta.
trditev: FIZ-SS-1/sile#dron-navpicno
besedilo: »Kot je merjen od navpičnice, zato ob kotu leži **navpična** komponenta: $F_y = F\cos\beta$.« -/
theorem dron_navpicno (F β : ℝ) : (vek F (90 - β)).2 = F * cos (st β) := (obrazec_dron F β).1

/-- 2. korak: vodoravna komponenta.
trditev: FIZ-SS-1/sile#dron-vodoravno
besedilo: »Vodoravna je nasprotna kateta: $F_x = F\sin\beta$.« -/
theorem dron_vodoravno (F β : ℝ) : (vek F (90 - β)).1 = F * sin (st β) := (obrazec_dron F β).2

/-- Rezultat za 5,0 N in 20°; preizkus z zaokroženima komponentama (24,98 ≈ 25).
trditev: FIZ-SS-1/sile#dron-rezultat
besedilo: »$F_y \approx 4{,}7\,\mathrm{N}$ in $F_x \approx 1{,}7\,\mathrm{N}$. Preizkus: $4{,}7^2 + 1{,}7^2 \approx 25$, kar je $5{,}0^2$.« -/
theorem dron_rezultat : |(vek 5.0 (90 - 20)).2 - 4.7| < 0.05 ∧ |(vek 5.0 (90 - 20)).1 - 1.7| < 0.05 ∧
    |(4.7 ^ 2 + 1.7 ^ 2 : ℝ) - 25| < 0.5 ∧ (25 : ℝ) = 5.0 ^ 2 := by
  have h := kot20
  norm_num at h
  rw [dron_navpicno, dron_vodoravno]
  refine ⟨?_, ?_, by ocena, by norm_num⟩ <;> (rw [abs_lt]; constructor <;> norm_num <;> linarith)

/-! ## Pogoste napake in povzetek -/

/-- Vsota 7 N le pri isti smeri; pravokotno 5 N, nasprotno 1 N.
trditev: FIZ-SS-1/sile#velikosti-sestejem
besedilo: »»$3\,\mathrm{N}$ in $4\,\mathrm{N}$ je $7\,\mathrm{N}$« velja le za sili v isti smeri. Sila je vektor, zato šteje tudi smer. Pri pravokotnih silah je rezultanta $5\,\mathrm{N}$, pri nasprotnih $1\,\mathrm{N}$« -/
theorem velikosti_sestejem : (∀ φ, 0 ≤ φ → φ ≤ 180 → (R 3 4 φ = 7 ↔ φ = 0)) ∧ R 3 4 90 = 5 ∧ R 3 4 180 = 1 :=
  ⟨skrajna_kota.2.2, kabel_in_prst.2.2, kabel_in_prst.2.1⟩

example := velikosti_sestejem.1 90 (by norm_num) (by norm_num)

/-- Vsota komponent je pri ostrem kotu večja od sile F > 0; pri 2,0 N in 30° je 2,7 N; pravilno je Pitagorovo pravilo.
trditev: FIZ-SS-1/sile#komponenti-sestejem
besedilo: »**Komponenti seštejem v silo.** Pri sili $2{,}0\,\mathrm{N}$ pod $30^\circ$ sta komponenti $1{,}7\,\mathrm{N}$ in $1{,}0\,\mathrm{N}$; njuna vsota $2{,}7\,\mathrm{N}$ je večja od sile. Komponenti sta kateti, zato velja $F_x^2 + F_y^2 = F^2$.« -/
theorem komponenti_sestejem (F α : ℝ) (hF : 0 < F) (h0 : 0 < α) (h9 : α < 90) :
    |(vek 2.0 30).1 - 1.7| < 0.05 ∧ (vek 2.0 30).2 = 1.0 ∧ (1.7 + 1.0 : ℝ) = 2.7 ∧ |(vek 2.0 30).1 + (vek 2.0 30).2 - 2.7| < 0.05 ∧
      F < (vek F α).1 + (vek F α).2 ∧ (vek F α).1 ^ 2 + (vek F α).2 ^ 2 = F ^ 2 := by
  have h := oster h0 h9
  have h1 := Real.sin_sq_add_cos_sq (st α)
  have k := kabel_vodoravno.2
  refine ⟨k, kabel_navpicno.2, by norm_num, ?_, ?_, pitagora_komponent F α⟩
  · rw [kabel_navpicno.1, kabel_navpicno.2, kabel_vodoravno.1]
    rw [abs_lt] at k ⊢; norm_num at k ⊢; constructor <;> linarith
  · simp only [vek]
    have : 1 < cos (st α) + sin (st α) := by nlinarith [mul_pos h.1 h.2.2.1]
    nlinarith

example := komponenti_sestejem 2 30 (by norm_num) (by norm_num) (by norm_num)

/-- Kot od navpičnice: kosinus da navpično komponento; ta je enaka vodoravni F·cos β le v posebnih primerih, npr. pri 20° ni.
trditev: FIZ-SS-1/sile#zamenjana-kosinus
besedilo: »Če je kot merjen od navpičnice, je z njim navpična komponenta, ne vodoravna« -/
theorem zamenjana_kosinus (F β : ℝ) : (vek F (90 - β)).2 = F * cos (st β) ∧ (vek 5 (90 - 20)).1 ≠ 5 * cos (st 20) := by
  refine ⟨dron_navpicno F β, ?_⟩
  have h := kot20
  norm_num at h
  rw [dron_vodoravno]; intro e; linarith

/-- Teža telefona z maso 0,17 kg ni 0,17 N.
trditev: FIZ-SS-1/sile#masa-ni-teza
besedilo: »Telefon z maso $0{,}17\,\mathrm{kg}$ ima težo $1{,}7\,\mathrm{N}$, ne $0{,}17\,\mathrm{N}$« -/
theorem masa_ni_teza : |(0.17 * 9.81 : ℝ) - 1.7| < 0.05 ∧ (0.17 * 9.81 : ℝ) ≠ 0.17 := ⟨by ocena, by norm_num⟩

/-- Povzetek sestavljanja (a, b ≥ 0).
trditev: FIZ-SS-1/sile#povzetek-rezultanta
besedilo: »Rezultanta nadomesti vse sile: v isti smeri seštejemo, v nasprotni odštejemo, pri pravokotnih $F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$, sicer paralelogram.« -/
theorem povzetek_rezultanta (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    R a b 0 = a + b ∧ R a b 180 = |a - b| ∧ R a b 90 = √(a ^ 2 + b ^ 2) ∧ ∀ u w : ℝ × ℝ, u + w = (u.1 + w.1, u.2 + w.2) :=
  ⟨R0 (by linarith), R180 a b, R90 a b, fun _ _ => rfl⟩

example := povzetek_rezultanta 3 4 (by norm_num) (by norm_num)

/-- Povzetek: meje rezultante in odvisnost od kota (sili > 0, kota od 0° do 180°).
trditev: FIZ-SS-1/sile#povzetek-meje
besedilo: »Rezultanta leži med razliko in vsoto velikosti sil; večji kot med silama pomeni manjšo rezultanto.« -/
theorem povzetek_meje (a b φ ψ : ℝ) (ha : 0 < a) (hb : 0 < b) (h0 : 0 ≤ φ) (h : φ < ψ) (h1 : ψ ≤ 180) :
    (|a - b| ≤ R a b φ ∧ R a b φ ≤ a + b) ∧ R a b ψ < R a b φ :=
  ⟨(kot_in_rezultanta a b φ ha hb h0 (by linarith)).2, R_pada ha hb h0 h h1⟩

example := povzetek_meje 3 4 90 120 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: komponenti določata silo in sta F·cos α, F·sin α; vsaka sila (x, y) je take oblike.
trditev: FIZ-SS-1/sile#povzetek-komponenti
besedilo: »Razstavljanje: $F_x = F\cos\alpha$, $F_y = F\sin\alpha$, če je $\alpha$ kot z vodoravnico; kosinus spada h kateti ob kotu.« -/
theorem povzetek_komponenti (F α : ℝ) : (vek F α).1 = F * cos (st α) ∧ (vek F α).2 = F * sin (st α) ∧
    vek F α = (F * cos (st α), 0) + (0, F * sin (st α)) := by
  refine ⟨rfl, rfl, ?_⟩
  simp [vek]

/-! ## Drugače -/

/-- Rep na glavo: od (0, 0) za (3, 0), nato od tam za (0, 4) do konice (3, 4), ki je od začetka oddaljena 5.
trditev: FIZ-SS-1/sile#rep-na-glavo
besedilo: »Rezultanta je puščica od repa prve do konice druge. Izmeri jo z ravnilom: $5\,\mathrm{cm}$, torej $5\,\mathrm{N}$« -/
theorem rep_na_glavo : ((3 : ℝ), (0 : ℝ)) + ((0 : ℝ), (4 : ℝ)) = (3, 4) ∧ vel ((3, 0) + (0, 4)) = 5 := by
  refine ⟨by norm_num, ?_⟩
  unfold vel; rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num

/-- Položnejša puščica (manjši kot do 90°, F > 0): daljša senca na tleh, krajša na steni.
trditev: FIZ-SS-1/sile#senci
besedilo: »Bolj kot je puščica položna, daljša je senca na tleh in krajša na steni« -/
theorem senci (F α β : ℝ) (hF : 0 < F) (h0 : 0 ≤ α) (h : α < β) (h9 : β ≤ 90) :
    (vek F β).1 < (vek F α).1 ∧ (vek F α).2 < (vek F β).2 := (strmejsi_kabel F hF).2.2.1 α β h0 h h9

example := senci 2 30 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vrečka teže T > 0 v dveh rokah, vsaka vleče s silo F pod kotom φ od navpičnice, ena v levo, druga v desno: vodoravni komponenti
se izničita, navpični držita težo. Pri φ = 0 vsak drži polovico, pri večjem kotu mora vleči bolj.
trditev: FIZ-SS-1/sile#vrecka
besedilo: »Ko z bratom nosita težko vrečko vsak za en ročaj in sta tik skupaj, vsak drži približno polovico. Ko se razmakneta, ročaja vlečeta postrani in vsak mora vleči **bolj**: vrečko drži le navpična komponenta njegove sile. Vodoravni komponenti obeh sil vlečeta ročaja narazen in se izničita« -/
theorem vrecka (T F F' φ ψ : ℝ) (hT : 0 < T) (h0 : 0 ≤ φ) (h : φ < ψ) (h9 : ψ < 90)
    (r1 : vek F (90 - φ) + (-(vek F (90 - φ)).1, (vek F (90 - φ)).2) = (0, T))
    (r2 : vek F' (90 - ψ) + (-(vek F' (90 - ψ)).1, (vek F' (90 - ψ)).2) = (0, T)) :
    2 * (F * cos (st φ)) = T ∧ (φ = 0 → F = T / 2) ∧ F < F' ∧ (vek F (90 - φ)).1 + -(vek F (90 - φ)).1 = 0 := by
  have a := congrArg Prod.snd r1
  have b := congrArg Prod.snd r2
  simp only [Prod.snd_add, dron_navpicno] at a b
  have hc := cos_pada h0 h (by linarith)
  have hp := (oster (by linarith) h9).1
  refine ⟨by linarith, ?_, ?_, by ring⟩
  · rintro rfl; rw [st0, Real.cos_zero] at a; linarith
  · by_contra hn
    have hF : 0 < F := by
      by_contra hf
      nlinarith [mul_nonneg (sub_nonneg.2 (not_lt.1 hf)) (hp.trans hc).le]
    nlinarith [mul_lt_mul_of_pos_left hc hF, mul_le_mul_of_nonneg_right (not_lt.1 hn) hp.le]

example := vrecka 2 1 2 0 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by ext
      · simp
      · simp only [Prod.snd_add, dron_navpicno, st0, Real.cos_zero]; norm_num)
  (by ext
      · simp
      · simp only [Prod.snd_add, dron_navpicno, cos60]; norm_num)

/-! ## Preveri se -/

/-- Enako veliki in nasprotni sili: rezultanta nič.
trditev: FIZ-SS-1/sile#kviz-mirovanje
besedilo: »Ker sta enako veliki in nasprotni, je rezultanta nič« -/
theorem kviz_mirovanje (u w : ℝ × ℝ) : u + w = (0, 0) ↔ w = -u := by
  rw [show ((0 : ℝ), (0 : ℝ)) = 0 from rfl, add_comm, add_eq_zero_iff_eq_neg]

/-- Sili 3 N in 4 N: rezultanta je med 1 N in 7 N, obe meji sta doseženi.
trditev: FIZ-SS-1/sile#kviz-meje
besedilo: »Sili $3\,\mathrm{N}$ in $4\,\mathrm{N}$ dasta glede na smer rezultanto med $1\,\mathrm{N}$ in $7\,\mathrm{N}$« -/
theorem kviz_meje (φ : ℝ) (h0 : 0 ≤ φ) (h1 : φ ≤ 180) : 1 ≤ R 3 4 φ ∧ R 3 4 φ ≤ 7 ∧ R 3 4 180 = 1 ∧ R 3 4 0 = 7 := by
  have h := (kot_in_rezultanta 3 4 φ (by norm_num) (by norm_num) h0 h1).2
  norm_num at h
  exact ⟨h.1, h.2, kabel_in_prst.2.1, kabel_in_prst.1⟩

example := kviz_meje 90 (by norm_num) (by norm_num)

/-- Teža telefona z maso 0,17 kg.
trditev: FIZ-SS-1/sile#kviz-teza
besedilo: »Teža je $m\,g \approx 1{,}7\,\mathrm{N}$« -/
theorem kviz_teza (m g : ℝ) (hm : m = 0.17) (hg : g = 9.81) : |m * g - 1.7| < 0.05 := by rw [hm, hg]; ocena

example := kviz_teza 0.17 9.81 rfl rfl

/-- Meje za cos 25° iz cos 75° = 4c³ − 3c.
pomozno -/
theorem kot25 : 0.9061 < cos (st 25) ∧ cos (st 25) < 0.9065 ∧ 0.4221 < sin (st 25) ∧ sin (st 25) < 0.4231 := by
  have k3 := koren3
  have k2 : 1.41421 < √2 ∧ √2 < 1.41422 :=
    ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have h3 : 4 * cos (st 25) ^ 3 - 3 * cos (st 25) = √2 / 4 * (√3 - 1) := by
    rw [← Real.cos_three_mul, show 3 * st 25 = π / 4 + π / 6 by unfold st; ring, Real.cos_add, Real.cos_pi_div_four,
      Real.sin_pi_div_four, Real.cos_pi_div_six, Real.sin_pi_div_six]
    ring
  norm_num at k2 k3
  have t1 : 0.2588 < √2 / 4 * (√3 - 1) := by norm_num; nlinarith
  have t2 : √2 / 4 * (√3 - 1) < 0.2589 := by norm_num; nlinarith
  rw [← h3] at t1 t2
  have h2 : 0.86 < cos (st 25) := by
    have h4 := cos_pada (a := 25) (b := 30) (by norm_num) (by norm_num) (by norm_num)
    rw [cos30] at h4; norm_num; linarith
  have h0 := (oster (α := 25) (by norm_num) (by norm_num)).2.2.1
  have h1 := Real.sin_sq_add_cos_sq (st 25)
  clear h3
  generalize cos (st 25) = c at h1 h2 t1 t2 ⊢
  generalize sin (st 25) = s at h0 h1 ⊢
  norm_num at h2 t1 t2
  have a : 9061 / 10000 < c := by
    by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * (9061 / 10000) + (9061 / 10000) ^ 2) - 3)]
  have b : c < 1813 / 2000 := by
    by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * (1813 / 2000) + (1813 / 2000) ^ 2) - 3)]
  norm_num
  exact ⟨a, b, by nlinarith, by nlinarith⟩

/-- Napačen odgovor 33,8 je sinus namesto kosinusa.
trditev: FIZ-SS-1/sile#sani-sinus
besedilo: »Zamenjal si sinus in kosinus. Vodoravna komponenta leži ob kotu, zato $F\cos\alpha$.« -/
theorem sani_sinus : |80 * sin (st 25) - 33.8| < 0.05 ∧ (vek 80 25).1 = 80 * cos (st 25) ∧ (vek 80 25).1 ≠ 80 * sin (st 25) := by
  have h := kot25
  norm_num at h
  refine ⟨by rw [abs_lt]; constructor <;> norm_num <;> linarith, rfl, fun e => ?_⟩
  simp only [vek] at e; linarith

/-- Napačen odgovor 79,3 je 80·cos(25 radianov).
trditev: FIZ-SS-1/sile#sani-radiani
besedilo: »Računalo je bilo v načinu RAD. Preklopi na stopinje (DEG).« -/
theorem sani_radiani : |80 * cos 25 - 79.3| < 0.05 := by
  have e : cos 25 = cos (25 - 8 * π) := by
    rw [show (25 : ℝ) - 8 * π = 25 - (4 : ℕ) * (2 * π) by push_cast; ring, Real.cos_sub_nat_mul_two_pi]
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  norm_num at p1 p2
  have x1 : -0.1328 < 25 - 8 * π := by norm_num; linarith
  have x2 : 25 - 8 * π < -0.1327 := by norm_num; linarith
  rw [e]
  generalize 25 - 8 * π = x at x1 x2 ⊢
  norm_num at x1 x2
  have hx : |x| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  have h1 := abs_le.1 (Real.cos_bound hx)
  have h4 : |x| ^ 4 ≤ 1 / 1000 := by
    have : |x| ≤ 0.14 := abs_le.2 ⟨by norm_num; linarith, by norm_num; linarith⟩
    have := pow_le_pow_left₀ (abs_nonneg x) this 4
    norm_num at this ⊢; linarith
  have q1 : x ^ 2 < 0.01764 := by norm_num; nlinarith
  have q2 : 0.0176 < x ^ 2 := by norm_num; nlinarith
  norm_num at q1 q2
  rw [abs_lt]; constructor <;> norm_num <;> linarith [h1.1, h1.2]

/-- Vodoravna komponenta sile sani; navpična je manjša, a pozitivna (dviguje).
trditev: FIZ-SS-1/sile#sani-resitev
besedilo: »$F_x = F\cos\alpha = 80\,\mathrm{N} \cdot \cos 25^\circ \approx 72{,}5\,\mathrm{N}$. Preostanek sile sani rahlo dviguje.« -/
theorem sani_resitev : (vek 80 25).1 = 80 * cos (st 25) ∧ |80 * cos (st 25) - 72.5| < 0.05 ∧ 0 < (vek 80 25).2 := by
  have h := kot25
  norm_num at h
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num <;> linarith, by simp only [vek]; linarith⟩

/-- Komponenti 10 N pod 60° se seštevata po Pitagoru; navadna vsota je 13,7 N, več od 10 N.
trditev: FIZ-SS-1/sile#kviz-vsota-komponent
besedilo: »Komponenti sta kateti, zato se seštevata po Pitagoru, ne navadno. Tu je njuna vsota $13{,}7\,\mathrm{N}$, več od $10\,\mathrm{N}$.« -/
theorem kviz_vsota_komponent : (vek 10 60).1 ^ 2 + (vek 10 60).2 ^ 2 = 10 ^ 2 ∧ |(vek 10 60).1 + (vek 10 60).2 - 13.7| < 0.05 ∧
    10 < (vek 10 60).1 + (vek 10 60).2 := by
  have h := koren3
  norm_num at h
  refine ⟨pitagora_komponent 10 60, ?_, ?_⟩ <;> simp only [vek] <;> rw [cos60, sin60]
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · linarith

/-- 10 N pod 60°: pravilni komponenti; navpična je večja.
trditev: FIZ-SS-1/sile#kviz-zamenjava
besedilo: »Kot $60^\circ$ je merjen od vodoravnice, zato vodoravni komponenti pripada kosinus: $F_x = 5{,}0\,\mathrm{N}$, $F_y \approx 8{,}7\,\mathrm{N}$. Strm kabel bolj dviguje kot vleče.« -/
theorem kviz_zamenjava : (vek 10 60).1 = 10 * cos (st 60) ∧ (vek 10 60).1 = 5.0 ∧ |(vek 10 60).2 - 8.7| < 0.05 ∧
    (vek 10 60).1 < (vek 10 60).2 := by
  have h := koren3
  norm_num at h
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> simp only [vek]
  · rw [cos60]; norm_num
  · rw [sin60, abs_lt]; constructor <;> norm_num <;> linarith
  · rw [cos60, sin60]; linarith

/-- Mreža: F₁ = (4, 0), F₂ = (2, 3), rezultanta je (6, 3) z velikostjo √45.
pomozno -/
theorem mreza : ((4 : ℝ), (0 : ℝ)) + ((2 : ℝ), (3 : ℝ)) = (6, 3) ∧ vel ((4, 0) + (2, 3)) = √(6 ^ 2 + 3 ^ 2) ∧
    |√(6 ^ 2 + 3 ^ 2) - 6.7| < 0.05 := by
  refine ⟨by norm_num, by unfold vel; norm_num, by kor⟩

/-- Napačen odgovor 9: vsota kvadratkov; hipotenuza je krajša.
trditev: FIZ-SS-1/sile#mreza-devet
besedilo: »Seštel si kvadratke vodoravno in navpično ($6 + 3$). Rezultanta je hipotenuza: uporabi Pitagorov izrek.« -/
theorem mreza_devet : (6 + 3 : ℝ) = 9 ∧ vel ((4, 0) + (2, 3)) = √(6 ^ 2 + 3 ^ 2) ∧ vel ((4, 0) + (2, 3)) < 9 := by
  have h := abs_lt.1 mreza.2.2
  norm_num at h
  refine ⟨by norm_num, mreza.2.1, ?_⟩
  rw [mreza.2.1]; norm_num; linarith

/-- Napačen odgovor 7,6: vsota velikosti; sili nista v isti smeri, zato je rezultanta manjša.
trditev: FIZ-SS-1/sile#mreza-vsota
besedilo: »Seštel si velikosti $F_1 = 4\,\mathrm{N}$ in $F_2 \approx 3{,}6\,\mathrm{N}$, kot da bi kazali v isto smer. Sili oklepata kot.« -/
theorem mreza_vsota : vel (4, 0) = 4 ∧ |vel (2, 3) - 3.6| < 0.05 ∧ |vel (4, 0) + vel (2, 3) - 7.6| < 0.05 ∧
    vel ((4, 0) + (2, 3)) < vel (4, 0) + vel (2, 3) := by
  have e1 : vel (4, 0) = 4 := by unfold vel; rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num
  have e2 : vel (2, 3) = √13 := by unfold vel; norm_num
  have h : |√13 - 3.605| < 0.005 := by kor
  have h := abs_lt.1 h
  have h2 := abs_lt.1 mreza.2.2
  rw [mreza.2.1, e1, e2]
  norm_num at h h2 ⊢
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by linarith⟩

/-- Rezultanta (6, 3).
trditev: FIZ-SS-1/sile#mreza-resitev
besedilo: »Rezultanta kaže $6$ kvadratkov desno in $3$ navzgor, zato $F_\mathrm{r} = \sqrt{6^2 + 3^2}\,\mathrm{N} \approx 6{,}7\,\mathrm{N}$. To je manj od vsote $7{,}6\,\mathrm{N}$, ker sili nista v isti smeri.« -/
theorem mreza_resitev : ((4 : ℝ), (0 : ℝ)) + ((2 : ℝ), (3 : ℝ)) = (6, 3) ∧ vel ((4, 0) + (2, 3)) = √(6 ^ 2 + 3 ^ 2) ∧
    |√(6 ^ 2 + 3 ^ 2) - 6.7| < 0.05 ∧ vel ((4, 0) + (2, 3)) < 7.6 := by
  refine ⟨mreza.1, mreza.2.1, mreza.2.2, ?_⟩
  have h2 := abs_lt.1 mreza.2.2
  rw [mreza.2.1]; norm_num at h2 ⊢; linarith

/-- Dve sili po 5 N pri kotih 0°, 60°, 90°, 120° in 180°; večji kot da manjšo rezultanto.
trditev: FIZ-SS-1/sile#dve-po-pet
besedilo: »Večji kot med silama pomeni manjšo rezultanto: $10\,\mathrm{N}$; okoli $8{,}7\,\mathrm{N}$; okoli $7{,}1\,\mathrm{N}$; $5{,}0\,\mathrm{N}$ in $0$.« -/
theorem dve_po_pet : (∀ φ ψ, 0 ≤ φ → φ < ψ → ψ ≤ 180 → R 5 5 ψ < R 5 5 φ) ∧ R 5 5 0 = 10 ∧ |R 5 5 60 - 8.7| < 0.05 ∧
    |R 5 5 90 - 7.1| < 0.05 ∧ R 5 5 120 = 5.0 ∧ R 5 5 180 = 0 := by
  refine ⟨fun φ ψ h0 h h1 => R_pada (by norm_num) (by norm_num) h0 h h1, by rw [R0] <;> norm_num, ?_, ?_, ?_, ?_⟩
  · rw [R_enacba, cos60]; kor
  · rw [R90]; kor
  · rw [R_enacba, cos120, Real.sqrt_eq_iff_eq_sq] <;> norm_num
  · rw [R180, sub_self, abs_zero]

example := dve_po_pet.1 60 90 (by norm_num) (by norm_num) (by norm_num)

/-- Napačen odgovor 3,4: vsota velikosti velja le za isto smer; teža (0, −2,4) in veter (1, 0) sta pravokotna.
trditev: FIZ-SS-1/sile#dron-vsota
besedilo: »Velikosti si seštel, kot da bi sili kazali v isto smer. Teža in veter sta pravokotna.« -/
theorem dron_vsota : (2.4 + 1.0 : ℝ) = 3.4 ∧ (0 * 1.0 + -2.4 * 0 : ℝ) = 0 ∧ vel ((0, -2.4) + (1.0, 0)) ≠ 3.4 := by
  have e : vel ((0, -2.4) + (1.0, 0)) = 2.6 := by unfold vel; rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num
  exact ⟨by norm_num, by norm_num, by rw [e]; norm_num⟩

/-- Dron v vetru: iz ravnovesja teže, vetra in sile propelerjev P sledi velikost 2,6 N in nagib proti vetru.
trditev: FIZ-SS-1/sile#dron-v-vetru
besedilo: »Propelerji morajo uravnovesiti rezultanto teže in vetra: $\sqrt{2{,}4^2 + 1{,}0^2}\,\mathrm{N} = 2{,}6\,\mathrm{N}$. Zato je dron v vetru nagnjen proti vetru.« -/
theorem dron_v_vetru (P : ℝ × ℝ) (h : (0, -2.4) + (1.0, 0) + P = (0, 0)) :
    P = -((0, -2.4) + (1.0, 0)) ∧ vel P = √(2.4 ^ 2 + 1.0 ^ 2) ∧ √(2.4 ^ 2 + 1.0 ^ 2) = 2.6 ∧ P.1 < 0 := by
  have e := (kviz_mirovanje _ P).1 h
  refine ⟨e, ?_, by rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num, by rw [e]; norm_num⟩
  rw [e]; unfold vel; norm_num

example := dron_v_vetru (-1.0, 2.4) (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.Sile
