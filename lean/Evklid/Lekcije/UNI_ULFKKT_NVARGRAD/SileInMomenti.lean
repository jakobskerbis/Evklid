/-
vir: content/lessons/UNI-ULFKKT-NVARGRAD/sile-in-momenti.md
sha256: f9af583d47ba5398d6899abfd3e60bc46449e403c53162a989597002d805053d
Model: sile, momenti in razdalje so realna števila v enotah lekcije (N ali kN, m; pri zobu N in mm). Ravnina je ℝ × ℝ, `mom` = x F_y − y F_x (pozitivno v nasprotni
smeri urnega kazalca), prostor je EuclideanSpace ℝ (Fin 3) z vektorskim produktom `kr`. Ročica (`Roc`, `Rocica`) je najmanjša razdalja od točke do točk nosilke.
Obremenitev `Obt` so sile s prijemališči, dvojice in porazdeljene obtežbe (integral po parametru); `Enak` = enakovredni sistemi: enaka rezultanta in enak moment glede na
vsako točko. To je definicija enakega učinka na togo telo (fizikalno dejstvo, da je učinek res enak, je predpostavka modela). Kot sile α je arg oziroma arctan,
»vrti« pomeni od nič različen moment. »≈« so meje na zapisana mesta, za točne vrednosti in, kjer lekcija računa z zaokroženimi, tudi zanje.
Ni v Leanu: enote, pravilo desne roke, izrek, da togo telo pri ničelni rezultanti in momentu miruje (vrstici 24 in 35, dinamika), definicije brez posledice (konkurentne sile,
vrstice 43, 45, 69, 89), zgodba o bicepsu, smer upogiba kolena, uporaba v stroki, analogije, risbi, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_NVARGRAD.SileInMomenti

open Real

/-! ## Orodje: sile, momenti in obremenitve v ravnini -/

/-- Točka ali vektor v ravnini s komponentama (x, y). -/
abbrev T := ℝ × ℝ
/-- Moment sile F s krajevnim vektorjem prijemališča r, pozitiven v nasprotni smeri urnega kazalca. -/
def mom (r F : T) : ℝ := r.1 * F.2 - r.2 * F.1
/-- Dolžina vektorja v ravnini. -/
noncomputable def dol (v : T) : ℝ := √(v.1 ^ 2 + v.2 ^ 2)
/-- Ročica: najmanjša razdalja od izhodišča krajevnega vektorja r do točk nosilke r + tF. -/
def Roc (r F : T) (d : ℝ) : Prop := IsLeast (Set.range fun t : ℝ => dol (r + t • F)) d
/-- Kot v stopinjah. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Porazdeljena obtežba: na mestu `lega s` deluje sila `q s` na enoto parametra s, a ≤ s ≤ b. -/
structure Zvezna where
  lega : ℝ → T
  q : ℝ → T
  a : ℝ
  b : ℝ
  hl : Continuous lega
  hq : Continuous q
/-- Obremenitev togega telesa v ravnini: sile (prijemališče, sila), dvojice (moment s predznakom) in porazdeljene obtežbe. -/
structure Obt where
  sile : List (T × T)
  dvojice : List ℝ := []
  zvezne : List Zvezna := []
/-- Rezultanta porazdeljene obtežbe, komponenta x. -/
noncomputable def zFx (z : Zvezna) : ℝ := ∫ s in z.a..z.b, (z.q s).1
/-- Rezultanta porazdeljene obtežbe, komponenta y. -/
noncomputable def zFy (z : Zvezna) : ℝ := ∫ s in z.a..z.b, (z.q s).2
/-- Moment porazdeljene obtežbe glede na P. -/
noncomputable def zMo (z : Zvezna) (P : T) : ℝ := ∫ s in z.a..z.b, mom (z.lega s - P) (z.q s)
/-- Vsota komponent x vseh sil. -/
noncomputable def Fx (S : Obt) : ℝ := (S.sile.map fun s => s.2.1).sum + (S.zvezne.map zFx).sum
/-- Vsota komponent y vseh sil. -/
noncomputable def Fy (S : Obt) : ℝ := (S.sile.map fun s => s.2.2).sum + (S.zvezne.map zFy).sum
/-- Vsota momentov vseh sil, dvojic in obtežb glede na točko P. -/
noncomputable def Mo (S : Obt) (P : T) : ℝ :=
  (S.sile.map fun s => mom (s.1 - P) s.2).sum + S.dvojice.sum + (S.zvezne.map fun z => zMo z P).sum

/-- pomozno -/
theorem zmo_premik (z : Zvezna) (O P : T) : zMo z P = zMo z O + mom (O - P) (zFx z, zFy z) := by
  have h1 : Continuous fun s => (z.q s).1 := continuous_fst.comp z.hq
  have h2 : Continuous fun s => (z.q s).2 := continuous_snd.comp z.hq
  have h3 : Continuous fun s => mom (z.lega s - O) (z.q s) :=
    (((continuous_fst.comp z.hl).sub continuous_const).mul h2).sub (((continuous_snd.comp z.hl).sub continuous_const).mul h1)
  have e : (fun s => mom (z.lega s - P) (z.q s)) =
      fun s => mom (z.lega s - O) (z.q s) + ((O.1 - P.1) * (z.q s).2 - (O.2 - P.2) * (z.q s).1) := by
    funext s; simp only [mom, Prod.fst_sub, Prod.snd_sub]; ring
  have h4 : Continuous fun s => (O.1 - P.1) * (z.q s).2 := h2.const_mul _
  have h5 : Continuous fun s => (O.2 - P.2) * (z.q s).1 := h1.const_mul _
  have h6 : Continuous fun s => (O.1 - P.1) * (z.q s).2 - (O.2 - P.2) * (z.q s).1 := h4.sub h5
  rw [zMo, e, intervalIntegral.integral_add (h3.intervalIntegrable _ _) (h6.intervalIntegrable _ _),
    intervalIntegral.integral_sub (h4.intervalIntegrable _ _) (h5.intervalIntegrable _ _), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul]
  rfl

/-- Prehod na drugo točko: M_P = M_O + OP-člen z rezultanto.
pomozno -/
theorem mo_premik (S : Obt) (O P : T) : Mo S P = Mo S O + mom (O - P) (Fx S, Fy S) := by
  have h1 : ∀ l : List (T × T), (l.map fun s => mom (s.1 - P) s.2).sum = (l.map fun s => mom (s.1 - O) s.2).sum +
      mom (O - P) ((l.map fun s => s.2.1).sum, (l.map fun s => s.2.2).sum) := by
    intro l; induction l with
    | nil => simp [mom]
    | cons s l ih => simp only [List.map_cons, List.sum_cons, ih]; simp only [mom, Prod.fst_sub, Prod.snd_sub]; ring
  have h2 : ∀ l : List Zvezna, (l.map fun z => zMo z P).sum = (l.map fun z => zMo z O).sum +
      mom (O - P) ((l.map zFx).sum, (l.map zFy).sum) := by
    intro l; induction l with
    | nil => simp [mom]
    | cons s l ih => simp only [List.map_cons, List.sum_cons, ih, zmo_premik s O P]; simp only [mom]; ring
  rw [Mo, Mo, h1, h2, Fx, Fy]; simp only [mom]; ring

/-- Navpična obtežba navzdol z gostoto q(x) na vodoravnem nosilcu (os x) od a do b. -/
def navp (q : ℝ → ℝ) (a b : ℝ) (h : Continuous q) : Zvezna where
  lega := fun x => (x, 0)
  q := fun x => (0, -q x)
  a := a
  b := b
  hl := by fun_prop
  hq := by fun_prop
/-- Enakomerna navpična obtežba q od a do b. -/
def enako (q a b : ℝ) : Zvezna := navp (fun _ => q) a b continuous_const
/-- Trikotna navpična obtežba, ki raste od 0 pri x = 0 do q₀ pri x = l. -/
noncomputable def trik (q₀ l : ℝ) : Zvezna := navp (fun x => q₀ / l * x) 0 l (by fun_prop)

/-- pomozno -/
theorem navp_fx (q : ℝ → ℝ) (a b : ℝ) (h : Continuous q) : zFx (navp q a b h) = 0 := by simp [zFx, navp]
/-- pomozno -/
theorem navp_fy (q : ℝ → ℝ) (a b : ℝ) (h : Continuous q) : zFy (navp q a b h) = -∫ x in a..b, q x := by simp [zFy, navp]
/-- pomozno -/
theorem navp_mo (q : ℝ → ℝ) (a b : ℝ) (h : Continuous q) (P : T) :
    zMo (navp q a b h) P = -(∫ x in a..b, x * q x) + P.1 * ∫ x in a..b, q x := by
  have := zmo_premik (navp q a b h) 0 P
  rw [navp_fx, navp_fy] at this
  rw [this, zMo]
  simp [navp, mom]
/-- pomozno -/
theorem enako_fx (q a b : ℝ) : zFx (enako q a b) = 0 := navp_fx _ _ _ _
/-- pomozno -/
theorem enako_fy (q a b : ℝ) : zFy (enako q a b) = -(q * (b - a)) := by
  rw [enako, navp_fy, intervalIntegral.integral_const, smul_eq_mul]; ring
/-- pomozno -/
theorem enako_mo (q a b : ℝ) (P : T) : zMo (enako q a b) P = -(q * (b - a) * ((a + b) / 2 - P.1)) := by
  rw [enako, navp_mo, intervalIntegral.integral_const, intervalIntegral.integral_mul_const, integral_id, smul_eq_mul]; ring
/-- pomozno -/
theorem trik_fx (q l : ℝ) : zFx (trik q l) = 0 := navp_fx _ _ _ _
/-- pomozno -/
theorem trik_fy (q l : ℝ) (hl : l ≠ 0) : zFy (trik q l) = -(q * l / 2) := by
  rw [trik, navp_fy, intervalIntegral.integral_const_mul, integral_id]; field_simp; ring
/-- pomozno -/
theorem trik_mo (q l : ℝ) (hl : l ≠ 0) (P : T) : zMo (trik q l) P = -(q * l / 2 * (2 / 3 * l - P.1)) := by
  rw [trik, navp_mo, intervalIntegral.integral_const_mul, integral_id,
    show (fun x : ℝ => x * (q / l * x)) = fun x => q / l * x ^ 2 by funext x; ring, intervalIntegral.integral_const_mul, integral_pow]
  norm_num; field_simp; ring

/-- pomozno -/
theorem dol_poz {F : T} (hF : F ≠ 0) : 0 < dol F := by
  rw [dol, Real.sqrt_pos]
  by_contra h
  apply hF
  have h1 : F.1 = 0 := by nlinarith [sq_nonneg F.1, sq_nonneg F.2]
  have h2 : F.2 = 0 := by nlinarith [sq_nonneg F.1, sq_nonneg F.2]
  exact Prod.ext h1 h2
/-- pomozno -/
theorem dol_sq (v : T) : dol v ^ 2 = v.1 ^ 2 + v.2 ^ 2 := Real.sq_sqrt (by positivity)
/-- pomozno -/
theorem dol_eq {v : T} {d : ℝ} (hd : 0 ≤ d) (h : v.1 ^ 2 + v.2 ^ 2 = d ^ 2) : dol v = d := by rw [dol, h, Real.sqrt_sq hd]
/-- pomozno -/
theorem roc (r F : T) (hF : F ≠ 0) : Roc r F (|mom r F| / dol F) := by
  have f0 := dol_poz hF
  have fs := dol_sq F
  have e : ∀ t : ℝ, dol (r + t • F) ^ 2 = (|mom r F| / dol F) ^ 2 + ((r.1 * F.1 + r.2 * F.2 + t * dol F ^ 2) / dol F) ^ 2 := fun t => by
    rw [dol_sq, div_pow, div_pow, sq_abs, ← add_div, eq_div_iff (by positivity), fs]
    simp only [mom, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  have n : ∀ v : T, 0 ≤ dol v := fun v => Real.sqrt_nonneg _
  constructor
  · refine ⟨-(r.1 * F.1 + r.2 * F.2) / dol F ^ 2, (sq_eq_sq₀ (n _) (by positivity)).1 ?_⟩
    rw [e, div_mul_cancel₀ _ (by positivity), add_neg_cancel, zero_div]; ring
  · rintro _ ⟨t, rfl⟩
    refine (sq_le_sq₀ (by positivity) (n _)).1 ?_
    rw [e]; linarith [sq_nonneg ((r.1 * F.1 + r.2 * F.2 + t * dol F ^ 2) / dol F)]
/-- pomozno -/
theorem roc_iff {r F : T} (hF : F ≠ 0) {d : ℝ} : Roc r F d ↔ d = |mom r F| / dol F :=
  ⟨fun h => h.unique (roc r F hF), fun h => h ▸ roc r F hF⟩
/-- pomozno -/
theorem roc_mom {r F : T} (hF : F ≠ 0) {d : ℝ} (h : Roc r F d) : |mom r F| = dol F * d := by
  rw [(roc_iff hF).1 h, mul_div_cancel₀ _ (dol_poz hF).ne']

/-! Vrednosti kotov in korenov -/
/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
/-- pomozno -/
theorem k3 : 1.7320508 < √3 ∧ √3 < 1.7320509 := by
  have := abs_lt.1 (kor 3 1.73205085 0.00000005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem c30 : cos (st 30) = √3 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]
/-- pomozno -/
theorem s30 : sin (st 30) = 1 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]
/-- pomozno -/
theorem c60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/
theorem s60 : sin (st 60) = √3 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three]
/-- Meje za arctan pri x ≥ 0.
pomozno -/
theorem atn {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 ≤ arctan x ∧ arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 := by
  have h1 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => arctan x - (x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7))
      (1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7)) x := fun x => by
    have := (Real.hasDerivAt_arctan x).fun_sub ((((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub ((hasDerivAt_pow 7 x).div_const 7))
    simpa using this
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (x - x ^ 3 / 3 + x ^ 5 / 5) - arctan x)
      ((1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2)) x := fun x => by
    have := (((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub (Real.hasDerivAt_arctan x)
    simpa using this
  have m1 := monotone_of_deriv_nonneg (fun x => (h1 x).differentiableAt) fun x => by
    rw [(h1 x).deriv, show 1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7) = x ^ 8 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have m2 := monotone_of_deriv_nonneg (fun x => (h2 x).differentiableAt) fun x => by
    rw [(h2 x).deriv, show (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2) = x ^ 6 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have h1 := m1 hx
  have h2 := m2 hx
  simp at h1 h2
  constructor <;> linarith
/-- Kot v stopinjah iz mej za arctan (0 ≤ v).
pomozno -/
theorem kotm (v d e : ℝ) (hv : 0 ≤ v) (h0 : 0 ≤ d - e) (h1 : (d - e) * 3.1416 < 180 * (v - v ^ 3 / 3 + v ^ 5 / 5 - v ^ 7 / 7))
    (h2 : 180 * (v - v ^ 3 / 3 + v ^ 5 / 5) < (d + e) * 3.1415) (he : 0 < e) : |arctan v * 180 / π - d| < e := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4; have p0 := pi_pos
  obtain ⟨a1, a2⟩ := atn hv
  rw [abs_lt]
  constructor
  · have : d - e < arctan v * 180 / π := by rw [lt_div_iff₀ p0]; nlinarith
    linarith
  · have : arctan v * 180 / π < d + e := by rw [div_lt_iff₀ p0]; nlinarith
    linarith
/-- Kot v stopinjah za v > 0 prek obratne vrednosti: arctan v = 90° − arctan (1/v).
pomozno -/
theorem kotv (v d e : ℝ) (hv : 0 < v) (h : |arctan v⁻¹ * 180 / π - (90 - d)| < e) : |arctan v * 180 / π - d| < e := by
  have p0 := pi_pos
  have e1 : arctan v * 180 / π - d = -(arctan v⁻¹ * 180 / π - (90 - d)) := by
    rw [Real.arctan_inv_of_pos hv]; field_simp; ring
  rwa [e1, abs_neg]
/-- Meje za kot v stopinjah, kadar je v med lo in hi.
pomozno -/
theorem koti (v lo hi d e : ℝ) (hl : lo ≤ v) (hh : v ≤ hi) (h1 : |arctan lo * 180 / π - d| < e) (h2 : |arctan hi * 180 / π - d| < e) :
    |arctan v * 180 / π - d| < e := by
  have p0 := pi_pos
  have a1 := Real.arctan_mono hl
  have a2 := Real.arctan_mono hh
  rw [abs_lt] at *
  have b1 : arctan lo * 180 / π ≤ arctan v * 180 / π := by gcongr
  have b2 : arctan v * 180 / π ≤ arctan hi * 180 / π := by gcongr
  constructor <;> linarith [h1.1, h2.2]

/-- Obremenitvi sta enakovredni za togo telo: enaki rezultanti in enaka momenta glede na vsako točko. -/
def Enak (S S' : Obt) : Prop := Fx S = Fx S' ∧ Fy S = Fy S' ∧ ∀ P, Mo S P = Mo S' P

/-- pomozno -/
theorem enak_iff {S S' : Obt} (O : T) : Enak S S' ↔ Fx S = Fx S' ∧ Fy S = Fy S' ∧ Mo S O = Mo S' O := by
  refine ⟨fun h => ⟨h.1, h.2.1, h.2.2 O⟩, fun h => ⟨h.1, h.2.1, fun P => ?_⟩⟩
  rw [mo_premik S O P, mo_premik S' O P, h.1, h.2.1, h.2.2]

/-- pomozno -/
theorem ena_sila (S : Obt) (P F : T) :
    Enak S ⟨[(P, F)], [], []⟩ ↔ F = (Fx S, Fy S) ∧ P.1 * Fy S - P.2 * Fx S = Mo S 0 := by
  rw [enak_iff 0]
  simp only [Fx, Fy, Mo, mom, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, sub_zero, Prod.ext_iff]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1.symm, h2.symm⟩, by rw [h1, h2, h3]⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩; rw [h1, h2]; exact ⟨rfl, rfl, h3.symm⟩

/-! Prostor -/
/-- Prostor s kartezičnimi koordinatami. -/
abbrev V := EuclideanSpace ℝ (Fin 3)
/-- Vektorski produkt v prostoru. -/
noncomputable def kr : V →ₗ[ℝ] V →ₗ[ℝ] V :=
  LinearMap.mk₂ ℝ (fun a b => WithLp.toLp 2 (crossProduct a.ofLp b.ofLp)) (by intros; simp) (by intros; simp)
    (by intros; simp) (by intros; simp)
/-- pomozno -/
theorem kr_apply (a b : V) : kr a b = WithLp.toLp 2 (crossProduct a.ofLp b.ofLp) := rfl
/-- pomozno -/
theorem kr_self (x : V) : kr x x = 0 := by rw [kr_apply, cross_self]; rfl
/-- pomozno -/
theorem kr_norm (r F : V) : ‖kr r F‖ = ‖r‖ * ‖F‖ * sin (InnerProductGeometry.angle r F) :=
  InnerProductGeometry.norm_ofLp_crossProduct r F
/-- Ročica v prostoru: najmanjša razdalja od točke O (izhodišča krajevnega vektorja r) do točk nosilke r + tF. -/
def Rocica (r F : V) (d : ℝ) : Prop := IsLeast (Set.range fun t : ℝ => ‖r + t • F‖) d
/-- pomozno -/
theorem rocica (r F : V) (hF : F ≠ 0) : Rocica r F (‖r‖ * sin (InnerProductGeometry.angle r F)) := by
  have f0 : 0 < ‖F‖ := norm_pos_iff.2 hF
  have hs := InnerProductGeometry.sin_angle_nonneg r F
  have hq := sin_sq_add_cos_sq (InnerProductGeometry.angle r F)
  have hc := InnerProductGeometry.cos_angle_mul_norm_mul_norm r F
  have e : ∀ t : ℝ, ‖r + t • F‖ ^ 2 = (‖r‖ * sin (InnerProductGeometry.angle r F)) ^ 2 +
      (t * ‖F‖ + ‖r‖ * cos (InnerProductGeometry.angle r F)) ^ 2 := fun t => by
    rw [norm_add_sq_real, inner_smul_right, ← hc, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
    linear_combination (-‖r‖ ^ 2) * hq
  constructor
  · refine ⟨-(‖r‖ * cos (InnerProductGeometry.angle r F)) / ‖F‖, ?_⟩
    refine (sq_eq_sq₀ (norm_nonneg _) (by positivity)).1 ?_
    rw [e, div_mul_cancel₀ _ f0.ne', neg_add_cancel, zero_pow two_ne_zero, add_zero]
  · rintro _ ⟨t, rfl⟩
    refine (sq_le_sq₀ (by positivity) (norm_nonneg _)).1 ?_
    rw [e]; linarith [sq_nonneg (t * ‖F‖ + ‖r‖ * cos (InnerProductGeometry.angle r F))]
/-- pomozno -/
theorem kr_rocica (r F : V) (hF : F ≠ 0) (d : ℝ) (hd : Rocica r F d) : ‖kr r F‖ = d * ‖F‖ := by
  rw [hd.unique (rocica r F hF), kr_norm]; ring
/-- Vsota momentov sil F i (prijemališča r i) in dvojic M j glede na točko P v prostoru. -/
noncomputable def Mp {ι κ : Type} [Fintype ι] [Fintype κ] (r F : ι → V) (M : κ → V) (P : V) : V :=
  ∑ i, kr (r i - P) (F i) + ∑ j, M j
/-- pomozno -/
theorem mp_premik {ι κ : Type} [Fintype ι] [Fintype κ] (r F : ι → V) (M : κ → V) (O P : V) :
    Mp r F M P = Mp r F M O + kr (O - P) (∑ i, F i) := by
  have e : ∀ i, kr (r i - P) (F i) = kr (r i - O) (F i) + kr (O - P) (F i) := fun i => by
    rw [← LinearMap.add_apply, ← map_add, sub_add_sub_cancel]
  rw [Mp, Mp, Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, map_sum]; abel
/-- pomozno -/
theorem v_ne {a b c : ℝ} (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) : (!₂[a, b, c] : V) ≠ 0 := fun e => by
  have h0 := congrArg (fun v : V => v 0) e
  have h1 := congrArg (fun v : V => v 1) e
  have h2 := congrArg (fun v : V => v 2) e
  simp at h0 h1 h2
  tauto

/-! ## Razlaga: sila, moment, Varignon -/

/-- Silo v ravnini predstavimo s kompleksnim številom F; α = arg F je kot glede na os x.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#komponenti
besedilo: »$$F_x = F\cos\alpha, \qquad F_y = F\sin\alpha.$$« -/
theorem komponenti (F : ℂ) : F.re = ‖F‖ * cos F.arg ∧ F.im = ‖F‖ * sin F.arg :=
  ⟨(Complex.norm_mul_cos_arg F).symm, (Complex.norm_mul_sin_arg F).symm⟩

/-- Rezultanta končno mnogo sil po komponentah.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#rezultanta
besedilo: »$$\vec{F}_R = \sum_i \vec{F}_i, \qquad F_{Rx} = \sum_i F_{ix}, \quad F_{Ry} = \sum_i F_{iy}.$$« -/
theorem rezultanta {ι : Type} [Fintype ι] (F : ι → T) (R : T) :
    R = ∑ i, F i ↔ R.1 = ∑ i, (F i).1 ∧ R.2 = ∑ i, (F i).2 := by rw [Prod.ext_iff, Prod.fst_sum, Prod.snd_sum]

/-- Velikost in smer rezultante; pri F_Rx = 0 tangens ni določen.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#velikost-smer
besedilo: »Velikost je $F_R = \sqrt{F_{Rx}^2 + F_{Ry}^2}$, smer pa določa $\tan\alpha_R = F_{Ry}/F_{Rx}$« -/
theorem velikost_smer (R : ℂ) (h : R.re ≠ 0) : ‖R‖ = √(R.re ^ 2 + R.im ^ 2) ∧ tan R.arg = R.im / R.re ∧ cos R.arg ≠ 0 := by
  refine ⟨by rw [Complex.norm_def, Complex.normSq_apply, sq, sq], Complex.tan_arg R, fun h0 => h ?_⟩
  rw [← Complex.norm_mul_cos_arg R, h0, mul_zero]

example := velikost_smer (⟨3, 4⟩) (by norm_num)

/-- Premik sile po nosilki (za t F): moment glede na vsako točko ostane enak, obremenitvi sta enakovredni.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#po-nosilki
besedilo: »Na togem telesu lahko silo premikamo vzdolž nosilke, ne da bi se učinek spremenil (**izrek o premikanju sile po nosilki**)« -/
theorem po_nosilki (A F : T) (t : ℝ) : Enak ⟨[(A, F)], [], []⟩ ⟨[(A + t • F, F)], [], []⟩ := by
  refine ⟨rfl, rfl, fun P => ?_⟩
  simp [Mo, mom]; ring

/-- Velikost momenta: φ je kot med r in F, ročica d je najmanjša razdalja od O do nosilke.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#velikost-momenta
besedilo: »$$M_O = rF\sin\varphi = F\,d,$$« -/
theorem velikost_momenta (r F : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica r F d) :
    ‖kr r F‖ = ‖r‖ * ‖F‖ * sin (InnerProductGeometry.angle r F) ∧ ‖kr r F‖ = ‖F‖ * d :=
  ⟨kr_norm r F, by rw [kr_rocica r F hF d hd, mul_comm]⟩

example := velikost_momenta (!₂[1, 0, 0]) (!₂[0, 1, 0]) _ (v_ne (by simp)) (rocica _ _ (v_ne (by simp)))

/-- Najmanjša razdalja od O do nosilke je natanko r sin φ, kjer je φ kot med r in F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#rocica
besedilo: »$\varphi$ je kot med $\vec{r}$ in $\vec{F}$, $d = r\sin\varphi$ pa je **ročica**: pravokotna razdalja od $O$ do nosilke sile.« -/
theorem rocica_sin (r F : V) (hF : F ≠ 0) (d : ℝ) : Rocica r F d ↔ d = ‖r‖ * sin (InnerProductGeometry.angle r F) :=
  ⟨fun h => h.unique (rocica r F hF), fun h => h ▸ rocica r F hF⟩

example := rocica_sin (!₂[1, 0, 0]) (!₂[0, 1, 0]) (v_ne (by simp)) 1

/-- Moment je pravokoten na r in na F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#pravokoten
besedilo: »Vektor $\vec{M}_O$ je pravokoten na ravnino, ki jo določata $\vec{r}$ in $\vec{F}$« -/
theorem pravokoten (r F : V) : inner ℝ r (kr r F) = 0 ∧ inner ℝ F (kr r F) = 0 := by
  constructor <;> simp [kr_apply, crossProduct, PiLp.inner_apply, Fin.sum_univ_three] <;> ring

/-- Lastnost 1: za vsako silo F ≠ 0 obstajata točki, glede na kateri sta momenta različna.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#izbira-tocke
besedilo: »Moment je odvisen od izbire točke $O$. Ista sila ima glede na različne točke različne momente.« -/
theorem izbira_tocke (A F : T) (hF : F ≠ 0) (O : T) : ∃ P, mom (A - P) F ≠ mom (A - O) F := by
  refine ⟨O + (F.2, -F.1), fun h => ?_⟩
  have := dol_poz hF
  have h2 := dol_sq F
  simp only [mom, Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add] at h
  nlinarith

example := izbira_tocke (1, 0) (0, 1) (by simp) (0, 0)

/-- Lastnost 2: če nosilka A + tF vsebuje O, je moment nič, ročica pa 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#skozi-tocko
besedilo: »Sila, katere nosilka gre skozi $O$, ima glede na $O$ moment nič ($d = 0$).« -/
theorem skozi_tocko (r F : V) (h : ∃ t : ℝ, r + t • F = 0) : kr r F = 0 ∧ Rocica r F 0 := by
  obtain ⟨t, h⟩ := h
  refine ⟨?_, ⟨t, by simp [h]⟩, by rintro _ ⟨s, rfl⟩; exact norm_nonneg _⟩
  rw [eq_neg_of_add_eq_zero_left h, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, kr_self]; simp

example := skozi_tocko (!₂[-3, 0, 0]) (!₂[1, 0, 0]) ⟨3, by ext i; fin_cases i <;> simp⟩

/-- Lastnost 3: premik prijemališča po nosilki ne spremeni ne momenta ne ročice.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#premik-moment
besedilo: »Moment se ne spremeni, če silo premaknemo po nosilki: ročica ostane enaka.« -/
theorem premik_moment (r F : V) (t d : ℝ) : kr (r + t • F) F = kr r F ∧ (Rocica (r + t • F) F d ↔ Rocica r F d) := by
  constructor
  · rw [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, kr_self]; simp
  · have e : (Set.range fun s : ℝ => ‖r + t • F + s • F‖) = Set.range fun s : ℝ => ‖r + s • F‖ := by
      ext x; constructor
      · rintro ⟨s, rfl⟩; exact ⟨t + s, by simp only [add_smul, add_assoc]⟩
      · rintro ⟨s, rfl⟩; exact ⟨s - t, by simp only [sub_smul]; congr 1; abel⟩
    rw [Rocica, Rocica, e]

/-- V ravnini xy ima moment le komponento z, torej ga določa eno število s predznakom.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#ravnina
besedilo: »**V ravnini** so vsi momenti pravokotni na ravnino, zato jih obravnavamo kot števila s predznakom.« -/
theorem ravnina (r F : V) (hr : r 2 = 0) (hF : F 2 = 0) : ∃! M : ℝ, kr r F = M • !₂[0, 0, 1] := by
  refine ⟨r 0 * F 1 - r 1 * F 0, ?_, fun M h => ?_⟩
  · ext i; fin_cases i <;> simp [kr_apply, crossProduct, hr, hF]
  · have := congrArg (fun v : V => v 2) h
    simpa [kr_apply, crossProduct] using this.symm

example := ravnina (!₂[1, 2, 0]) (!₂[3, 4, 0]) (by simp) (by simp)

/-- Komponenta z vektorskega produkta (x, y, 0) × (F_x, F_y, 0) je `mom (x, y) (F_x, F_y)`; drugi dve sta 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#ravninski-moment
besedilo: »$$M_O = xF_y - yF_x.$$« -/
theorem ravninski_moment (x y a b : ℝ) : kr (!₂[x, y, 0]) (!₂[a, b, 0]) = !₂[0, 0, x * b - y * a] ∧ mom (x, y) (a, b) = x * b - y * a := by
  refine ⟨?_, rfl⟩
  ext i; fin_cases i <;> simp [kr_apply, crossProduct]

/-- Varignonov izrek v prostoru: sile s skupnim prijemališčem A, poljubna točka O.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#varignon
besedilo: »**Varignonov izrek.** Moment rezultante konkurentnih sil glede na katero koli točko je enak vsoti momentov posameznih sil glede na isto točko.« -/
theorem varignon {ι : Type} [Fintype ι] (F : ι → V) (A O : V) : kr (A - O) (∑ i, F i) = ∑ i, kr (A - O) (F i) := map_sum _ _ _

/-- Dokaz: distributivnost vektorskega produkta za n sil.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#varignon-dokaz
besedilo: »Vektorski produkt je distributiven, zato je $\vec{r}\times\vec{F}_1 + \dots + \vec{r}\times\vec{F}_n = \vec{r}\times(\vec{F}_1 + \dots + \vec{F}_n) = \vec{r}\times\vec{F}_R$« -/
theorem varignon_dokaz (n : ℕ) (r R : V) (F : Fin n → V) (hR : R = ∑ i, F i) :
    (∀ a b : V, kr r (a + b) = kr r a + kr r b) ∧ ∑ i, kr r (F i) = kr r (∑ i, F i) ∧ kr r (∑ i, F i) = kr r R :=
  ⟨fun a b => map_add _ _ _, (map_sum _ _ _).symm, by rw [hR]⟩

example := varignon_dokaz 2 (!₂[1, 0, 0]) _ (![!₂[0, 1, 0], !₂[0, 2, 0]]) rfl

/-- Momenta komponent: (0, F_y) prispeva x F_y (ročica |x|), (F_x, 0) prispeva −y F_x (ročica |y|).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#komponentna-momenta
besedilo: »silo razstavimo na komponenti $F_x$ in $F_y$ in seštejemo njuna momenta. To je točno formula $M_O = xF_y - yF_x$: komponenta $F_y$ ima ročico $x$, komponenta $F_x$ ročico $y$ in vrti v drugo smer.« -/
theorem komponentna_momenta (x y a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    mom (x, y) (a, b) = mom (x, y) (0, b) + mom (x, y) (a, 0) ∧ mom (x, y) (0, b) = x * b ∧ mom (x, y) (a, 0) = -(y * a) ∧
      Roc (x, y) (0, b) |x| ∧ Roc (x, y) (a, 0) |y| := by
  have h1 : dol (0, b) = |b| := dol_eq (abs_nonneg _) (by simp)
  have h2 : dol (a, 0) = |a| := dol_eq (abs_nonneg _) (by simp)
  refine ⟨by simp [mom]; ring, by simp [mom], by simp [mom], (roc_iff (by simp [hb])).2 ?_, (roc_iff (by simp [ha])).2 ?_⟩
  · rw [h1]; simp [mom, abs_mul, hb]
  · rw [h2]; simp [mom, abs_mul, ha]

example := komponentna_momenta 1 2 3 4 (by norm_num) (by norm_num)

/-- Moment glede na os (|e| = 1) je pravokotna projekcija M_O na os: ostanek M_O − M_e e je pravokoten na e. Sila, vzporedna z osjo, in sila,
katere nosilka seka os {s e}, imata moment glede na os nič.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#os
besedilo: »To je komponenta $\vec{M}_O$ v smeri osi. Sila, vzporedna z osjo ali z nosilko, ki os seka, ima glede na os moment nič.« -/
theorem os (r F e : V) (he : ‖e‖ = 1) :
    inner ℝ e (kr r F - (inner ℝ e (kr r F) : ℝ) • e) = 0 ∧ ((∃ k : ℝ, F = k • e) → inner ℝ e (kr r F) = 0) ∧
      ((∃ t s : ℝ, r + t • F = s • e) → inner ℝ e (kr r F) = 0) := by
  have p : ∀ a b : V, inner ℝ a (kr b a) = 0 ∧ inner ℝ a (kr a b) = 0 := fun a b => by
    constructor <;> simp [kr_apply, crossProduct, PiLp.inner_apply, Fin.sum_univ_three] <;> ring
  refine ⟨?_, ?_, ?_⟩
  · rw [inner_sub_right, inner_smul_right, real_inner_self_eq_norm_sq, he]; ring
  · rintro ⟨k, rfl⟩; rw [map_smul, inner_smul_right, (p e r).1, mul_zero]
  · rintro ⟨t, s, h⟩
    rw [eq_sub_of_add_eq h, map_sub, map_smul, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply, kr_self,
      smul_zero, sub_zero, inner_smul_right, (p e F).2, mul_zero]

example := (os (!₂[1, 0, 0]) (!₂[0, 0, 2]) (!₂[0, 0, 1]) (by simp [EuclideanSpace.norm_eq, Fin.sum_univ_three])).2.1 ⟨2, by ext i; fin_cases i <;> simp⟩
example := (os (!₂[1, 0, 0]) (!₂[1, 0, 0]) (!₂[0, 0, 1]) (by simp [EuclideanSpace.norm_eq, Fin.sum_univ_three])).2.2 ⟨-1, 0, by ext i; fin_cases i <;> simp⟩

/-- Ključ dolžine r vzdolž osi x, sila velikosti F pod kotom φ glede na ročaj: moment r F sin φ.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kljuc
besedilo: »Pri kotu $30^\circ$ je ročica $r\sin 30^\circ = r/2$, zato je moment polovico manjši.« -/
theorem kljuc (r F : ℝ) (hr : 0 < r) (hF : 0 < F) : Roc (r, 0) (F * cos (st 30), F * sin (st 30)) (r * sin (st 30)) ∧ r * sin (st 30) = r / 2 ∧
    mom (r, 0) (F * cos (st 30), F * sin (st 30)) = 1 / 2 * mom (r, 0) (0, F) := by
  have h : dol (F * cos (st 30), F * sin (st 30)) = F := dol_eq hF.le (by linear_combination F ^ 2 * sin_sq_add_cos_sq (st 30))
  have h0 : (F * cos (st 30), F * sin (st 30)) ≠ (0 : T) := by rw [s30]; intro e; have := congrArg Prod.snd e; simp at this; exact hF.ne' this
  refine ⟨(roc_iff h0).2 ?_, by rw [s30]; ring, by simp only [mom, s30]; ring⟩
  rw [h]; simp only [mom, s30, zero_mul, sub_zero]; rw [abs_of_nonneg (by positivity)]; field_simp

example := kljuc 0.2 100 (by norm_num) (by norm_num)

/-- Sila v smeri ročaja: φ = 0, ročica 0, moment 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kljuc-vzdolz
besedilo: »Sila v smeri ročaja ima nosilko skozi os vijaka ($\varphi = 0$, $d = 0$), zato je njen moment nič« -/
theorem kljuc_vzdolz (r F : ℝ) (hF : F ≠ 0) : (∃ t : ℝ, ((r, 0) : T) + t • ((F, 0) : T) = 0) ∧ Roc (r, 0) (F, 0) 0 ∧ mom (r, 0) (F, 0) = 0 :=
  ⟨⟨-r / F, by ext <;> simp [hF]⟩, (roc_iff (by simp [hF])).2 (by simp [mom]), by simp [mom]⟩

example := kljuc_vzdolz 0.2 100 (by norm_num)

/-! ## Dvojica sil in redukcija -/

/-- Dvojica: F v A in −F v B. Vsota je nič, vsota momentov glede na vsako točko O enaka; d je razdalja od B do nosilke sile F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#dvojica
besedilo: »$$\vec{M} = \vec{r}_{BA}\times\vec{F}, \qquad M = F\,d,$$« -/
theorem dvojica (A B F : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica (A - B) F d) (O : V) :
    F + -F = 0 ∧ kr (A - O) F + kr (B - O) (-F) = kr (A - B) F ∧ ‖kr (A - O) F + kr (B - O) (-F)‖ = ‖F‖ * d := by
  have e : kr (A - O) F + kr (B - O) (-F) = kr (A - B) F := by
    rw [map_neg, ← sub_eq_add_neg, ← LinearMap.sub_apply, ← map_sub, sub_sub_sub_cancel_right]
  exact ⟨add_neg_cancel F, e, by rw [e, kr_rocica _ F hF d hd, mul_comm]⟩

example := dvojica (!₂[1, 0, 0]) 0 (!₂[0, 1, 0]) _ (v_ne (by simp)) (rocica _ _ (v_ne (by simp))) 0

/-- Ista trditev v besedah.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#dvojica-izrek
besedilo: »**Izrek.** Rezultanta dvojice je nič, njen moment pa je enak glede na vsako točko:« -/
theorem dvojica_izrek (A B F O P : V) : F + -F = 0 ∧ kr (A - O) F + kr (B - O) (-F) = kr (A - P) F + kr (B - P) (-F) := by
  refine ⟨add_neg_cancel F, ?_⟩
  simp only [map_neg, map_sub, LinearMap.sub_apply]; abel

/-- Dokaz: r_A in r_B sta krajevna vektorja od O.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#dvojica-dokaz
besedilo: »Za poljubno točko $O$ je vsota momentov $\vec{r}_A\times\vec{F} + \vec{r}_B\times(-\vec{F}) = (\vec{r}_A - \vec{r}_B)\times\vec{F} = \overrightarrow{BA}\times\vec{F}$. Rezultat ne vsebuje $O$, torej je moment neodvisen od izbire točke.« -/
theorem dvojica_dokaz (A B F O rA rB : V) (hA : rA = A - O) (hB : rB = B - O) :
    kr rA F + kr rB (-F) = kr (rA - rB) F ∧ kr (rA - rB) F = kr (A - B) F := by
  subst hA hB
  constructor
  · rw [map_neg, ← sub_eq_add_neg, ← LinearMap.sub_apply, ← map_sub]
  · rw [sub_sub_sub_cancel_right]

example := dvojica_dokaz (!₂[1, 0, 0]) 0 (!₂[0, 1, 0]) (!₂[0, 0, 1]) _ _ rfl rfl

/-- Dvojici z enakim momentom sta enakovredni (tudi zamenjani z golim momentom M): sili F v A, −F v B in G v C, −G v D.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#enakovredni-dvojici
besedilo: »Dve dvojici z enakim momentom sta enakovredni, tudi če imata različni sili in ročici: dvojica $10\,\mathrm{N}$ na ročici $0{,}2\,\mathrm{m}$ učinkuje kot $4\,\mathrm{N}$ na ročici $0{,}5\,\mathrm{m}$.« -/
theorem enakovredni_dvojici (A B C D F G : T) (h : mom (A - B) F = mom (C - D) G) (l : ℝ) :
    Enak ⟨[(A, F), (B, -F)], [], []⟩ ⟨[(C, G), (D, -G)], [], []⟩ ∧
      Enak ⟨[((l + 0.2, 0), (0, 10)), ((l, 0), (0, -10))], [], []⟩ ⟨[((l + 0.5, 0), (0, 4)), ((l, 0), (0, -4))], [], []⟩ := by
  constructor
  · refine ⟨by simp [Fx], by simp [Fy], fun P => ?_⟩
    simp only [mom, Prod.fst_sub, Prod.snd_sub] at h
    simp only [Mo, mom, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg]
    linarith
  · refine ⟨by simp [Fx], by simp [Fy], fun P => ?_⟩
    simp only [Mo, mom, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Prod.fst_sub, Prod.snd_sub]
    norm_num; ring

example := enakovredni_dvojici (0.2, 0) (0, 0) (0.5, 0) (0, 0) (0, 10) (0, 4) (by norm_num [mom]) 3

/-- Dvojica M ≠ 0 z eno silo nikoli ni v ravnotežju, z dvojico −M pa je.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#dvojica-ravnotezje
besedilo: »Dvojice ne moremo uravnotežiti z eno samo silo, le z drugo dvojico.« -/
theorem dvojica_ravnotezje (M : ℝ) (hM : M ≠ 0) : (∀ P F : T, ¬ Enak ⟨[(P, F)], [M], []⟩ ⟨[], [], []⟩) ∧
    ∀ N : ℝ, Enak ⟨[], [M, N], []⟩ ⟨[], [], []⟩ ↔ N = -M := by
  constructor
  · rintro P F ⟨h1, h2, h3⟩
    have := h3 P
    simp [Mo, mom] at this; exact hM this
  · intro N
    rw [enak_iff 0]
    simp only [Fx, Fy, Mo, List.map_nil, List.sum_cons, List.sum_nil]
    constructor
    · rintro ⟨-, -, h⟩; linarith
    · rintro rfl; norm_num

example := dvojica_ravnotezje 5 (by norm_num)

/-- Vzporedni premik v prostoru: sila F v A ima enako rezultanto in glede na vsako točko P enak moment kot F v O in dvojica OA × F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#vzporedni-premik
besedilo: »**Izrek o vzporednem premiku sile.** Sila $\vec{F}$ s prijemališčem v $A$ je enakovredna enaki sili $\vec{F}$ v točki $O$ in dvojici z momentom $\vec{M} = \overrightarrow{OA}\times\vec{F}$.« -/
theorem vzporedni_premik (A O F P : V) :
    Mp (fun _ : Unit => A) (fun _ => F) (fun j : Empty => j.elim) P = Mp (fun _ : Unit => O) (fun _ => F) (fun _ : Unit => kr (A - O) F) P := by
  simp only [Mp, Finset.univ_unique, Finset.sum_const, Finset.card_singleton, one_smul, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
  rw [← LinearMap.add_apply, ← map_add, add_comm, sub_add_sub_cancel]

/-- Dokaz: v O dodamo F in −F (vsota nič, moment nič); F v A in −F v O sta dvojica z momentom OA × F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#vzporedni-dokaz
besedilo: »V točki $O$ dodamo sili $\vec{F}$ in $-\vec{F}$; skupaj sta nič, zato se učinek ne spremeni. Prvotna sila v $A$ in $-\vec{F}$ v $O$ tvorita dvojico z momentom $\overrightarrow{OA}\times\vec{F}$.« -/
theorem vzporedni_dokaz (A O F P : V) : F + -F = 0 ∧ kr (O - P) F + kr (O - P) (-F) = 0 ∧
    kr (A - P) F + kr (O - P) (-F) = kr (A - O) F := by
  refine ⟨add_neg_cancel F, by rw [map_neg, add_neg_cancel], ?_⟩
  rw [map_neg, ← sub_eq_add_neg, ← LinearMap.sub_apply, ← map_sub, sub_sub_sub_cancel_right]

/-- Redukcija na O: sistem sil in dvojic ima glede na vsako točko P enak moment kot sila F_R v O in dvojica M_RO, s tema vrednostma in z nobeno drugo.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#redukcija
besedilo: »$$\vec{F}_R = \sum_i\vec{F}_i, \qquad \vec{M}_{RO} = \sum_i\vec{r}_i\times\vec{F}_i + \sum_j\vec{M}_j.$$« -/
theorem redukcija {ι κ : Type} [Fintype ι] [Fintype κ] (r F : ι → V) (M : κ → V) (R N : V) :
    (R = ∑ i, F i ∧ ∀ P, Mp r F M P = kr (0 - P) R + N) ↔ R = ∑ i, F i ∧ N = ∑ i, kr (r i) (F i) + ∑ j, M j := by
  have e0 : Mp r F M 0 = ∑ i, kr (r i) (F i) + ∑ j, M j := by simp [Mp]
  constructor
  · rintro ⟨h, h2⟩; refine ⟨h, ?_⟩
    have := h2 0; rw [e0] at this; simpa using this.symm
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, fun P => by rw [mp_premik r F M 0 P, e0, add_comm]⟩

/-- Prehod z O na P: PO = O − P.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#prehod
besedilo: »\vec{M}_{RO}$ pa je: pri prehodu na točko $P$ velja $\vec{M}_{RP} = \vec{M}_{RO} + \overrightarrow{PO}\times\vec{F}_R$« -/
theorem prehod {ι κ : Type} [Fintype ι] [Fintype κ] (r F : ι → V) (M : κ → V) (O P : V) :
    Mp r F M P = Mp r F M O + kr (O - P) (∑ i, F i) := mp_premik r F M O P

/-- Ravninski sistem (sile in dvojice): moment glede na izhodišče.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#ravninski-sistem
besedilo: »Za sile v ravnini $xy$ je $M_{RO} = \sum(x_iF_{iy} - y_iF_{ix}) + \sum M_j$« -/
theorem ravninski_sistem (l : List (T × T)) (m : List ℝ) :
    Mo ⟨l, m, []⟩ 0 = (l.map fun s => s.1.1 * s.2.2 - s.1.2 * s.2.1).sum + m.sum := by simp [Mo, mom]

/-- Tabela, 1. vrstica: sistem je enakovreden ničelnemu natanko tedaj, ko je F_R = 0 in M_RO = 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#izid-ravnotezje
besedilo: »| $0$ | $0$ | ničelnemu sistemu (ravnotežje) |« -/
theorem izid_ravnotezje (S : Obt) : Enak S ⟨[], [], []⟩ ↔ (Fx S = 0 ∧ Fy S = 0) ∧ Mo S 0 = 0 := by
  rw [enak_iff 0, and_assoc]; simp [Fx, Fy, Mo]

/-- Tabela, 2. vrstica: F_R = 0 in M_RO ≠ 0 natanko tedaj, ko je sistem enakovreden eni dvojici M ≠ 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#izid-dvojica
besedilo: »| $0$ | $\neq 0$ | eni dvojici |« -/
theorem izid_dvojica (S : Obt) : ((Fx S = 0 ∧ Fy S = 0) ∧ Mo S 0 ≠ 0) ↔ ∃ M : ℝ, M ≠ 0 ∧ Enak S ⟨[], [M], []⟩ := by
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨Mo S 0, h3, (enak_iff 0).2 ⟨by simpa [Fx] using h1, by simpa [Fy] using h2, by simp [Mo]⟩⟩
  · rintro ⟨M, hM, h⟩
    obtain ⟨h1, h2, h3⟩ := (enak_iff 0).1 h
    refine ⟨⟨by rw [h1]; simp [Fx], by rw [h2]; simp [Fy]⟩, by rw [h3]; simpa [Mo] using hM⟩

/-- Tabela, 3. vrstica: pri F_R ≠ 0 je sistem enakovreden eni sili F v točki P natanko tedaj, ko je F = F_R in P na navedeni premici (ki ni prazna).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#izid-sila
besedilo: »| $\neq 0$ | poljuben | eni sili (rezultanti) na nosilki $xF_{Ry} - yF_{Rx} = M_{RO}$ |« -/
theorem izid_sila (S : Obt) (hS : Fx S ≠ 0 ∨ Fy S ≠ 0) :
    (∀ P F : T, Enak S ⟨[(P, F)], [], []⟩ ↔ F = (Fx S, Fy S) ∧ P.1 * Fy S - P.2 * Fx S = Mo S 0) ∧
      ∃ P : T, P.1 * Fy S - P.2 * Fx S = Mo S 0 := by
  refine ⟨fun P F => ena_sila S P F, ?_⟩
  rcases hS with h | h
  · exact ⟨(0, -Mo S 0 / Fx S), by field_simp; ring⟩
  · exact ⟨(Mo S 0 / Fy S, 0), by field_simp; ring⟩

example := izid_sila ⟨[((1, 0), (0, 2))], [3], []⟩ (by right; simp [Fy])

/-- Ročica rezultante glede na O: (x, y) je poljubna točka nosilke.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#rocica-rezultante
besedilo: »Ročica rezultante glede na $O$ je $d_R = |M_{RO}|/F_R$.« -/
theorem rocica_rezultante (S : Obt) (P : T) (d : ℝ) (hS : (Fx S, Fy S) ≠ (0 : T)) (hP : P.1 * Fy S - P.2 * Fx S = Mo S 0)
    (hd : Roc P (Fx S, Fy S) d) : d = |Mo S 0| / √(Fx S ^ 2 + Fy S ^ 2) := by
  rw [(roc_iff hS).1 hd, dol, ← hP]; rfl

example := rocica_rezultante ⟨[((1, 0), (0, 2))], [3], []⟩ (2.5, 0) _ (by simp [Fy]) (by norm_num [Fx, Fy, Mo, mom]) (roc _ _ (by simp [Fy]))

/-- Porazdeljena obtežba q (navzdol) na [a, b] s F_q ≠ 0: ena sama sila navzdol na osi v točki x je enakovredna natanko pri teh dveh vrednostih.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#porazdeljena
besedilo: »$$F_q = \int_a^b q(x)\,\mathrm{d}x, \qquad x_q = \frac{1}{F_q}\int_a^b x\,q(x)\,\mathrm{d}x.$$« -/
theorem porazdeljena (q : ℝ → ℝ) (a b F x : ℝ) (h : Continuous q) (h0 : ∫ x in a..b, q x ≠ 0) :
    Enak ⟨[], [], [navp q a b h]⟩ ⟨[((x, 0), (0, -F))], [], []⟩ ↔
      F = ∫ x in a..b, q x ∧ x = 1 / (∫ x in a..b, q x) * ∫ x in a..b, x * q x := by
  rw [enak_iff 0]
  simp only [Fx, Fy, Mo, mom, navp_fx, navp_fy, navp_mo, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Prod.fst_zero, Prod.snd_zero, Prod.fst_sub,
    Prod.snd_sub]
  generalize ∫ x in a..b, q x = I at *
  generalize ∫ x in a..b, x * q x = J at *
  constructor
  · rintro ⟨-, h2, h3⟩
    have : F = I := by linarith
    subst this; refine ⟨rfl, ?_⟩
    field_simp; linarith
  · rintro ⟨rfl, rfl⟩; refine ⟨by norm_num, by ring, ?_⟩
    field_simp; ring

example := porazdeljena (fun _ => 2) 0 1 2 (1 / 2) continuous_const (by norm_num)

/-- Enakomerna obtežba q na odseku od a do a + l in trikotna od 0 (pri x = 0) do q₀ (pri x = l): enakovredni sili.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#enakomerna-trikotna
besedilo: »Za enakomerno obtežbo $q$ na dolžini $l$ je $F_q = ql$ na sredini odseka, za trikotno (od $0$ do $q_0$) je $F_q = \tfrac12 q_0l$ na tretjini dolžine od večje ordinate.« -/
theorem enakomerna_trikotna (q q₀ a l F x : ℝ) (hl : 0 < l) (hq : q ≠ 0) (hq0 : q₀ ≠ 0) :
    (Enak ⟨[], [], [enako q a (a + l)]⟩ ⟨[((x, 0), (0, -F))], [], []⟩ ↔ F = q * l ∧ x = a + l / 2) ∧
      (Enak ⟨[], [], [trik q₀ l]⟩ ⟨[((x, 0), (0, -F))], [], []⟩ ↔ F = 1 / 2 * q₀ * l ∧ l - x = l / 3) := by
  rw [enak_iff 0, enak_iff 0]
  simp only [Fx, Fy, Mo, mom, enako_fx, enako_fy, enako_mo, trik_fx, trik_fy _ _ hl.ne', trik_mo _ _ hl.ne', List.map_cons, List.map_nil, List.sum_cons,
    List.sum_nil, Prod.fst_zero, Prod.snd_zero, Prod.fst_sub, Prod.snd_sub]
  constructor
  · constructor
    · rintro ⟨-, h2, h3⟩
      have e : F = q * l := by linarith
      refine ⟨e, ?_⟩
      have h0 : q * l ≠ 0 := mul_ne_zero hq hl.ne'
      have : q * l * (x - (a + l / 2)) = 0 := by rw [e] at h3; linarith
      linarith [(mul_eq_zero.1 this).resolve_left h0]
    · rintro ⟨rfl, rfl⟩; exact ⟨by norm_num, by ring, by ring⟩
  · constructor
    · rintro ⟨-, h2, h3⟩
      have e : F = 1 / 2 * q₀ * l := by linarith
      refine ⟨e, ?_⟩
      have h0 : q₀ * l ≠ 0 := mul_ne_zero hq0 hl.ne'
      have : q₀ * l * (x - 2 / 3 * l) = 0 := by rw [e] at h3; linarith
      linarith [(mul_eq_zero.1 this).resolve_left h0]
    · rintro ⟨rfl, h⟩; obtain rfl : x = 2 / 3 * l := by linarith
      exact ⟨by norm_num, by ring, by ring⟩

example := enakomerna_trikotna 2 3 1 4 5 2 (by norm_num) (by norm_num) (by norm_num)

/-- Plošča: sila 8 (v smeri +y, prijemališče v izhodišču) in dvojica −12. Enakovredna ena sila je ista sila na nosilki, od prvotnega prijemališča
oddaljeni 1,5, z momentom −12; sama dvojica −12 nima nadomestne sile.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#plosca
besedilo: »Prvi primer: da. Ista sila $8\,\mathrm{kN}$, premaknjena vzporedno za $d = 12/8 = 1{,}5\,\mathrm{m}$ na tisto stran, da njen moment glede na prvotno prijemališče znaša $-12\,\mathrm{kN\,m}$ (vrti v smeri urnega kazalca). Drugi primer: ne. Dvojica ima rezultanto nič, ena sila pa ima rezultanto različno od nič; dvojico nadomesti le druga dvojica.« -/
theorem plosca (P F : T) : (Enak ⟨[((0, 0), (0, 8))], [-12], []⟩ ⟨[(P, F)], [], []⟩ ↔ F = (0, 8) ∧ P.1 = -1.5) ∧
    (F = (0, 8) → P.1 = -1.5 → Roc P F 1.5 ∧ mom P F = -12) ∧ (12 : ℝ) / 8 = 1.5 ∧ ¬ Enak ⟨[], [-12], []⟩ ⟨[(P, F)], [], []⟩ ∧
    Enak ⟨[], [-12], []⟩ ⟨[((0, 0), (0, 8)), ((1.5, 0), (0, -8))], [], []⟩ := by
  refine ⟨?_, ?_, by norm_num, fun h => ?_, ?_⟩
  · rw [ena_sila _ P F]
    simp only [Fx, Fy, Mo, mom, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Prod.fst_zero, Prod.snd_zero, Prod.fst_sub, Prod.snd_sub]
    norm_num
    intro _; constructor <;> intro h <;> linarith
  · rintro rfl h
    have hd : dol (0, 8) = 8 := dol_eq (by norm_num) (by norm_num)
    refine ⟨(roc_iff (by simp)).2 ?_, by simp only [mom, h]; norm_num⟩
    rw [hd]; simp only [mom, h]; norm_num [abs_of_nonneg, abs_of_neg]
  · have := h.2.2 P; simp [Mo, mom] at this
  · rw [enak_iff 0]; norm_num [Fx, Fy, Mo, mom]

example := (plosca (-1.5, 0) (0, 8)).2.1 rfl rfl

/-! ## Rešeni primeri -/

/-- Razpis vsot za konkretno obremenitev. -/
macro "razpis" : tactic => `(tactic| simp only [Fx, Fy, Mo, mom, enako_fx, enako_fy, enako_mo, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
  Prod.fst_zero, Prod.snd_zero, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg])

/-- Teža uteži 30 (navzdol) glede na koleno; golen dolžine 0,40 je β pod vodoravnico: prijemališče (0,4 cos β, −0,4 sin β). -/
noncomputable def golen (β : ℝ) : T := (0.4 * cos β, -(0.4 * sin β))

/-- Splošno: sila F navzdol, golen dolžine r pod kotom β (0 ≤ cos β): ročica r cos β in moment F·d v smeri urnega kazalca.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#golen-formula
besedilo: »$M = F\,d$, ročica $d = r\cos\beta$ (vodoravna razdalja od kolena do navpične nosilke teže)« -/
theorem golen_formula (r F β : ℝ) (hr : 0 ≤ r) (hF : 0 < F) (hβ : 0 ≤ cos β) :
    Roc (r * cos β, -(r * sin β)) (0, -F) (r * cos β) ∧ mom (r * cos β, -(r * sin β)) (0, -F) = -(F * (r * cos β)) := by
  have hd : dol (0, -F) = F := dol_eq hF.le (by ring)
  refine ⟨(roc_iff (by simp [hF.ne'])).2 ?_, by simp only [mom]; ring⟩
  rw [hd, show mom (r * cos β, -(r * sin β)) (0, -F) = -(F * (r * cos β)) by simp only [mom]; ring, abs_neg, abs_of_nonneg (by positivity)]
  field_simp

example := golen_formula 0.4 30 0 (by norm_num) (by norm_num) (by simp)

/-- pomozno -/
theorem golen_m (β : ℝ) : mom (golen β) (0, -30) = -(12 * cos β) := by simp only [mom, golen]; ring

/-- Vodoravna golen, β = 0.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#golen-vodoravna
besedilo: »Vodoravna golen: $d = 0{,}40\,\mathrm{m}$, $M = 30 \cdot 0{,}40\,\mathrm{N\,m} = 12\,\mathrm{N\,m}$.« -/
theorem golen_vodoravna : Roc (golen 0) (0, -30) 0.4 ∧ |mom (golen 0) (0, -30)| = 30 * 0.4 ∧ (30 : ℝ) * 0.4 = 12 := by
  have h := (golen_formula 0.4 30 0 (by norm_num) (by norm_num) (by simp)).1
  rw [cos_zero, mul_one] at h
  refine ⟨by rw [golen, cos_zero, mul_one]; exact h, by rw [golen_m, cos_zero]; norm_num, by norm_num⟩

/-- Golen 30° pod vodoravnico.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#golen-30
besedilo: »Pri $30^\circ$: $d = 0{,}40\,\mathrm{m}\cdot\cos 30^\circ \approx 0{,}346\,\mathrm{m}$, $M \approx 30\,\mathrm{N}\cdot 0{,}346\,\mathrm{m} \approx 10{,}4\,\mathrm{N\,m}$.« -/
theorem golen_30 : ∃ d : ℝ, Roc (golen (st 30)) (0, -30) d ∧ d = 0.4 * cos (st 30) ∧ |d - 0.346| < 0.0005 ∧
    |mom (golen (st 30)) (0, -30)| = 30 * d ∧ |30 * d - 10.4| < 0.05 ∧ |(30 : ℝ) * 0.346 - 10.4| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨_, (golen_formula 0.4 30 (st 30) (by norm_num) (by norm_num) (by rw [c30]; positivity)).1, rfl, ?_, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [c30, abs_lt]; constructor <;> linarith
  · rw [golen_m, abs_neg, abs_of_nonneg (by rw [c30]; positivity)]; ring
  · rw [c30, abs_lt]; constructor <;> linarith

/-- Navpična golen: nosilka (prijemališče + t F) vsebuje koleno (0, 0).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#golen-navpicna
besedilo: »Navpična golen: nosilka teže gre skozi koleno, $d = 0$, zato $M = 0$.« -/
theorem golen_navpicna : (∃ t : ℝ, golen (π / 2) + t • ((0, -30) : T) = 0) ∧ Roc (golen (π / 2)) (0, -30) 0 ∧ mom (golen (π / 2)) (0, -30) = 0 := by
  have h := (golen_formula 0.4 30 (π / 2) (by norm_num) (by norm_num) (by simp)).1
  refine ⟨⟨-(0.4 / 30), ?_⟩, by rw [cos_pi_div_two, mul_zero] at h; simpa [golen] using h, by rw [golen_m, cos_pi_div_two]; norm_num⟩
  ext
  · simp [golen]
  · simp [golen]

/-- Odgovor: vrednosti momenta v treh legah in največji moment pri vodoravni goleni (za vsak kot β).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#golen-odgovor
besedilo: »moment je $12\,\mathrm{N\,m}$ pri vodoravni goleni, približno $10{,}4\,\mathrm{N\,m}$ pri $30^\circ$ in nič pri navpični. Sila je ves čas enaka, moment pa se spreminja z ročico – zato je vaja najtežja pri iztegnjeni nogi.« -/
theorem golen_odgovor : |mom (golen 0) (0, -30)| = 12 ∧ |(|mom (golen (st 30)) (0, -30)|) - 10.4| < 0.05 ∧ |mom (golen (π / 2)) (0, -30)| = 0 ∧
    ∀ β, |mom (golen β) (0, -30)| ≤ |mom (golen 0) (0, -30)| := by
  obtain ⟨d, -, -, -, h1, h2, -⟩ := golen_30
  refine ⟨by rw [golen_m, cos_zero]; norm_num, by rw [h1]; exact h2, by rw [golen_navpicna.2.2, abs_zero], fun β => ?_⟩
  rw [golen_m, golen_m, cos_zero, abs_neg, abs_neg, abs_mul, abs_mul, abs_one]
  exact mul_le_mul_of_nonneg_left (abs_cos_le_one β) (abs_nonneg _)

/-- Sila velikosti f pod kotom α° glede na os x. -/
noncomputable def sm (f α : ℝ) : T := (f * cos (st α), f * sin (st α))
/-- pomozno -/
theorem k210 : cos (st 210) = -(√3 / 2) ∧ sin (st 210) = -(1 / 2) := by
  rw [show st 210 = π / 6 + π by unfold st; ring, cos_add_pi, sin_add_pi, cos_pi_div_six, sin_pi_div_six]; simp
/-- Vozliščna plošča: tri sile v skupnem prijemališču A. -/
noncomputable def pl (A : T) : Obt := ⟨[(A, sm 400 0), (A, sm 300 60), (A, sm 250 210)], [], []⟩
/-- pomozno -/
theorem pl_r (A : T) : Fx (pl A) = 550 - 125 * √3 ∧ Fy (pl A) = 150 * √3 - 125 := by
  have h0 : st 0 = 0 := by unfold st; ring
  constructor
  · simp only [pl, sm, Fx, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, c60, k210.1, h0, cos_zero]; ring
  · simp only [pl, sm, Fy, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, s60, k210.2, h0, sin_zero]; ring

/-- Splošno: konkurentne sile velikosti f i pod koti α i.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#resultanta-koti
besedilo: »$F_{Rx} = \sum F_i\cos\alpha_i$, $F_{Ry} = \sum F_i\sin\alpha_i$, $F_R = \sqrt{F_{Rx}^2 + F_{Ry}^2}$, $\tan\alpha_R = F_{Ry}/F_{Rx}$« -/
theorem resultanta_koti {ι : Type} [Fintype ι] (f α : ι → ℝ) (R : T) (hR : R = ∑ i, sm (f i) (α i)) :
    R.1 = ∑ i, f i * cos (st (α i)) ∧ R.2 = ∑ i, f i * sin (st (α i)) ∧ dol R = √(R.1 ^ 2 + R.2 ^ 2) ∧
      (0 < R.1 → tan (arctan (R.2 / R.1)) = R.2 / R.1 ∧ R = (dol R * cos (arctan (R.2 / R.1)), dol R * sin (arctan (R.2 / R.1)))) := by
  refine ⟨by rw [hR, Prod.fst_sum]; rfl, by rw [hR, Prod.snd_sum]; rfl, rfl, fun h => ⟨tan_arctan _, ?_⟩⟩
  have e : dol R = R.1 * √(1 + (R.2 / R.1) ^ 2) := dol_eq (by positivity) (by rw [mul_pow, Real.sq_sqrt (by positivity)]; field_simp)
  have h1 : 0 < √(1 + (R.2 / R.1) ^ 2) := by positivity
  rw [cos_arctan, sin_arctan, e]
  ext
  · simp only []; field_simp
  · simp only []; field_simp

example := (resultanta_koti (fun _ : Fin 1 => 2) (fun _ => 60) _ rfl).2.2.2 (by simp [sm, c60])

/-- Tabela komponent, druga sila.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#tabela-f2
besedilo: »| $F_2$ | $150{,}0$ | $259{,}8$ |« -/
theorem tabela_f2 : (sm 300 60).1 = 150 ∧ |(sm 300 60).2 - 259.8| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  simp only [sm, c60, s60, abs_lt]; refine ⟨by norm_num, ?_, ?_⟩ <;> linarith

/-- Tabela komponent, tretja sila.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#tabela-f3
besedilo: »| $F_3$ | $-216{,}5$ | $-125{,}0$ |« -/
theorem tabela_f3 : |(sm 250 210).1 - -216.5| < 0.05 ∧ (sm 250 210).2 = -125 := by
  obtain ⟨h1, h2⟩ := k3
  simp only [sm, k210.1, k210.2, abs_lt]; refine ⟨⟨?_, ?_⟩, by norm_num⟩ <;> linarith

/-- Tabela komponent, vsota (rezultanta).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#tabela-vsota
besedilo: »| vsota | $333{,}5$ | $134{,}8$ |« -/
theorem tabela_vsota (A : T) : |Fx (pl A) - 333.5| < 0.05 ∧ |Fy (pl A) - 134.8| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  rw [(pl_r A).1, (pl_r A).2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-- Kot 210° je v tretjem kvadrantu.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kot-210
besedilo: »Pri $F_3$ sta obe komponenti negativni, ker je $210^\circ$ v tretjem kvadrantu: $\cos 210^\circ \approx -0{,}866$, $\sin 210^\circ = -0{,}5$.« -/
theorem kot_210 : (sm 250 210).1 < 0 ∧ (sm 250 210).2 < 0 ∧ |cos (st 210) - -0.866| < 0.0005 ∧ sin (st 210) = -0.5 := by
  obtain ⟨h1, h2⟩ := k3
  simp only [sm, k210.1, k210.2, abs_lt]; refine ⟨by linarith, by norm_num, ⟨?_, ?_⟩, by norm_num⟩ <;> linarith

/-- Velikost rezultante: iz zaokroženih in iz točnih komponent.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#velikost-plosca
besedilo: »Velikost: $F_R = \sqrt{333{,}5^2 + 134{,}8^2}\,\mathrm{N} \approx 359{,}7\,\mathrm{N}$.« -/
theorem velikost_plosca (A : T) : |√(333.5 ^ 2 + 134.8 ^ 2) - 359.7| < 0.05 ∧ |dol (Fx (pl A), Fy (pl A)) - 359.7| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [dol, (pl_r A).1, (pl_r A).2, show (550 - 125 * √3) ^ 2 + (150 * √3 - 125) ^ 2 = 432500 - 175000 * √3 by linear_combination 38125 * h3]
  refine kor _ _ _ (by norm_num) (by norm_num) ?_ ?_ <;> norm_num <;> linarith

/-- Smer rezultante: obe komponenti sta pozitivni, kot α_R = arctan(F_Ry/F_Rx).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#smer-plosca
besedilo: »Smer: obe komponenti sta pozitivni, rezultanta je v prvem kvadrantu; $\alpha_R = \arctan(134{,}8/333{,}5) \approx 22{,}0^\circ$.« -/
theorem smer_plosca (A : T) : 0 < Fx (pl A) ∧ 0 < Fy (pl A) ∧ |arctan (134.8 / 333.5) * 180 / π - 22| < 0.05 ∧
    |arctan (Fy (pl A) / Fx (pl A)) * 180 / π - 22| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨e1, e2⟩ := pl_r A
  have p1 : 0 < Fx (pl A) := by rw [e1]; linarith
  have p2 : 0 < Fy (pl A) := by rw [e2]; linarith
  have a := kotm 0.404 22 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := kotm 0.4045 22 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨p1, p2, koti _ _ _ _ _ (by norm_num) (by norm_num) a b, koti _ _ _ _ _ ?_ ?_ a b⟩
  · rw [le_div_iff₀ p1, e1, e2]; linarith
  · rw [div_le_iff₀ p1, e1, e2]; linarith

/-- Odgovor: ena sila v skupnem prijemališču A nadomesti vse tri, brez dvojice.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#plosca-odgovor
besedilo: »Odgovor: rezultanta ima velikost približno $360\,\mathrm{N}$ in z osjo $x$ oklepa kot približno $22^\circ$. Ker so sile konkurentne, prijemlje v isti točki in ni nobene dvojice.« -/
theorem plosca_odgovor (A : T) : |dol (Fx (pl A), Fy (pl A)) - 360| < 5 ∧ |arctan (Fy (pl A) / Fx (pl A)) * 180 / π - 22| < 0.5 ∧
    Enak (pl A) ⟨[(A, (Fx (pl A), Fy (pl A)))], [], []⟩ ∧ Mo (pl A) A = 0 := by
  have a := abs_lt.1 (velikost_plosca A).2
  have b := (smer_plosca A).2.2.2
  have m : Mo (pl A) A = 0 := by simp [Mo, pl, mom]
  refine ⟨by rw [abs_lt]; constructor <;> linarith [a.1, a.2], b.trans (by norm_num), ?_, m⟩
  rw [enak_iff A, m]; simp [Fx, Fy, Mo, mom]

/-- Nosilec AB na osi x: sila 10 pri x = 2, obtežba 4 na [3, 6], sila 5 v B pod 30° navzdol in v levo, dvojica +6. -/
noncomputable def nos : Obt := ⟨[((2, 0), (0, -10)), ((6, 0), (-(5 * cos (st 30)), -(5 * sin (st 30))))], [6], [enako 4 3 6]⟩
/-- pomozno -/
theorem nos_r : Fx nos = -(5 * √3 / 2) ∧ Fy nos = -24.5 ∧ Mo nos 0 = -83 := by
  rw [nos, c30, s30]; razpis; refine ⟨by ring, by norm_num, by norm_num⟩

/-- Splošno: ena sila v točki (x_R, 0) nadomesti sistem natanko tedaj, ko je enaka rezultanti in je x_R F_Ry = M_RA.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nosilka-os
besedilo: »nosilka: $x_R F_{Ry} = M_{RA}$ pri $y = 0$« -/
theorem nosilka_os (S : Obt) (x : ℝ) (F : T) :
    Enak S ⟨[((x, 0), F)], [], []⟩ ↔ F = (Fx S, Fy S) ∧ x * Fy S = Mo S 0 := by
  rw [ena_sila S _ F]; simp

/-- Porazdeljeno obtežbo nadomesti sila F_q v x_q (in nobena druga sila navzdol na osi).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-q
besedilo: »Porazdeljeno obtežbo nadomestimo z rezultanto: $F_q = 4{,}0 \cdot 3{,}0\,\mathrm{kN} = 12\,\mathrm{kN}$ navzdol pri $x_q = 4{,}5\,\mathrm{m}$ (sredina odseka).« -/
theorem nos_q (F x : ℝ) : (Enak ⟨[], [], [enako 4 3 6]⟩ ⟨[((x, 0), (0, -F))], [], []⟩ ↔ F = 12 ∧ x = 4.5) ∧ (4 : ℝ) * 3 = 12 := by
  have := (enakomerna_trikotna 4 1 3 3 F x (by norm_num) (by norm_num) (by norm_num)).1
  rw [show (3 : ℝ) + 3 = 6 by norm_num] at this
  refine ⟨this.trans ?_, by norm_num⟩
  norm_num

/-- Komponenti sile v B.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-f3
besedilo: »Sila v $B$ po komponentah: $F_{3x} = -5{,}0\cos 30^\circ\,\mathrm{kN} \approx -4{,}33\,\mathrm{kN}$, $F_{3y} = -5{,}0\sin 30^\circ\,\mathrm{kN} = -2{,}5\,\mathrm{kN}$.« -/
theorem nos_f3 : |-5 * cos (st 30) - -4.33| < 0.005 ∧ -5 * sin (st 30) = -2.5 ∧ dol (-5 * cos (st 30), -5 * sin (st 30)) = 5 := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨by rw [c30, abs_lt]; constructor <;> linarith, by rw [s30]; norm_num, dol_eq (by norm_num) ?_⟩
  linear_combination 25 * sin_sq_add_cos_sq (st 30)

/-- Rezultanta celega nosilca.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-rezultanta
besedilo: »Rezultanta: $F_{Rx} \approx -4{,}33\,\mathrm{kN}$, $F_{Ry} = -10 - 12 - 2{,}5 = -24{,}5\,\mathrm{kN}$.« -/
theorem nos_rezultanta : |Fx nos - -4.33| < 0.005 ∧ Fy nos = -10 - 12 - 2.5 ∧ Fy nos = -24.5 := by
  obtain ⟨h1, h2⟩ := k3
  rw [nos_r.1, nos_r.2.1]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num, rfl⟩

/-- Moment glede na A; vodoravna komponenta f sile s prijemališčem na osi nima momenta.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-moment
besedilo: »Momenti glede na $A$ (vsa prijemališča imajo $y = 0$, zato vodoravne komponente nimajo momenta, Varignonov izrek): $M_{RA} = 2{,}0 \cdot (-10) + 4{,}5 \cdot (-12) + 6{,}0 \cdot (-2{,}5) + 6{,}0 = -83\,\mathrm{kN\,m}$.« -/
theorem nos_moment : (∀ x f g : ℝ, mom (x, 0) (f, g) = x * g) ∧ Mo nos 0 = 2 * (-10) + 4.5 * (-12) + 6 * (-2.5) + 6 ∧ Mo nos 0 = -83 := by
  refine ⟨fun x f g => by simp [mom], ?_, nos_r.2.2⟩
  rw [nos_r.2.2]; norm_num

/-- Redukcija na A: sila v A in dvojica M sta enakovredni sistemu natanko pri teh vrednostih.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-redukcija
besedilo: »Redukcija na $A$: sila $(-4{,}33; -24{,}5)\,\mathrm{kN}$ in dvojica $-83\,\mathrm{kN\,m}$ (v smeri urnega kazalca).« -/
theorem nos_redukcija (F : T) (M : ℝ) : (Enak nos ⟨[(0, F)], [M], []⟩ ↔ F = (Fx nos, Fy nos) ∧ M = -83) ∧
    |Fx nos - -4.33| < 0.005 ∧ Fy nos = -24.5 := by
  refine ⟨?_, nos_rezultanta.1, nos_r.2.1⟩
  rw [enak_iff 0, nos_r.2.2, Prod.ext_iff]
  constructor
  · rintro ⟨h1, h2, h3⟩
    simp [Fx, Fy, Mo, mom] at h1 h2 h3 ⊢
    exact ⟨⟨by simp [Fx, h1], by simp [Fy, h2]⟩, h3.symm⟩
  · rintro ⟨⟨h1, h2⟩, rfl⟩
    refine ⟨?_, ?_, ?_⟩
    · simp [Fx] at h1 ⊢; exact h1.symm
    · simp [Fy] at h2 ⊢; exact h2.symm
    · simp [Mo, mom]

/-- Velikost in smer rezultante (obe komponenti sta negativni).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-velikost
besedilo: »Velikost rezultante: $F_R = \sqrt{4{,}33^2 + 24{,}5^2}\,\mathrm{kN} \approx 24{,}9\,\mathrm{kN}$; z vodoravnico oklepa kot $\arctan(24{,}5/4{,}33) \approx 80{,}0^\circ$ in kaže navzdol in v levo.« -/
theorem nos_velikost : |√(4.33 ^ 2 + 24.5 ^ 2) - 24.9| < 0.05 ∧ |dol (Fx nos, Fy nos) - 24.9| < 0.05 ∧
    |arctan (24.5 / 4.33) * 180 / π - 80| < 0.05 ∧ |arctan (|Fy nos| / |Fx nos|) * 180 / π - 80| < 0.05 ∧ Fx nos < 0 ∧ Fy nos < 0 := by
  obtain ⟨h1, h2⟩ := k3
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have a := kotm 0.1767 (90 - 80) 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := kotm 0.1768 (90 - 80) 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, kotv _ _ _ (by norm_num) (koti _ _ _ _ _ (by norm_num) (by norm_num) a b),
    ?_, by rw [nos_r.1]; linarith, by rw [nos_r.2.1]; norm_num⟩
  · rw [dol, nos_r.1, nos_r.2.1, show (-(5 * √3 / 2)) ^ 2 + (-24.5 : ℝ) ^ 2 = 619 by linear_combination 25 / 4 * h3]
    exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · have e : |Fy nos| / |Fx nos| = 24.5 / (5 * √3 / 2) := by
      rw [nos_r.1, nos_r.2.1, abs_neg, abs_neg, abs_of_pos (by norm_num), abs_of_pos (by positivity)]
    rw [e]
    refine kotv _ _ _ (by positivity) (koti _ _ _ _ _ ?_ ?_ a b)
    · rw [inv_div, le_div_iff₀ (by norm_num)]; linarith
    · rw [inv_div, div_le_iff₀ (by norm_num)]; linarith

/-- Ena sila v (x_R, 0) nadomesti sistem natanko pri x_R = −83/(−24,5).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-presecisce
besedilo: »Ker $F_R \neq 0$, sistem nadomesti ena sila. Njena nosilka seka os nosilca v točki $(x_R, 0)$, za katero mora biti moment rezultante glede na $A$ enak $M_{RA}$: $x_R F_{Ry} = M_{RA}$, torej $x_R = -83/(-24{,}5)\,\mathrm{m} \approx 3{,}39\,\mathrm{m}$.« -/
theorem nos_presecisce (x : ℝ) : (Fx nos, Fy nos) ≠ (0 : T) ∧ (Enak nos ⟨[((x, 0), (Fx nos, Fy nos))], [], []⟩ ↔ x * Fy nos = Mo nos 0) ∧
    (x * Fy nos = Mo nos 0 ↔ x = -83 / (-24.5)) ∧ |(-83 : ℝ) / (-24.5) - 3.39| < 0.005 := by
  refine ⟨fun h => ?_, by rw [nosilka_os]; simp, ?_, by norm_num [abs_lt]⟩
  · have := congrArg Prod.snd h; simp only [nos_r.2.1] at this; norm_num at this
  · rw [nos_r.2.1, nos_r.2.2]; constructor <;> intro h <;> linarith

/-- Brez dvojice bi bilo presečišče x' dlje od A; z njo je bliže A in med 2 in 4,5.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-smisel
besedilo: »dvojica v nasprotni smeri urnega kazalca pa rezultanto premakne nekoliko proti $A$. Vrednost med $2$ in $4{,}5\,\mathrm{m}$ je smiselna.« -/
theorem nos_smisel (x x' : ℝ) (h : Enak nos ⟨[((x, 0), (Fx nos, Fy nos))], [], []⟩)
    (h' : Enak ⟨nos.sile, [], nos.zvezne⟩ ⟨[((x', 0), (Fx nos, Fy nos))], [], []⟩) : x < x' ∧ 2 < x ∧ x < 4.5 := by
  have e := ((nos_presecisce x).2.2.1).1 ((nos_presecisce x).2.1.1 h)
  have e' := ((nosilka_os _ _ _).1 h').2
  have a : Fy ⟨nos.sile, [], nos.zvezne⟩ = -24.5 := nos_r.2.1
  have b : Mo ⟨nos.sile, [], nos.zvezne⟩ 0 = -89 := by
    have := nos_r.2.2
    simp only [Mo, nos, List.sum_cons, List.sum_nil] at this ⊢; linarith
  rw [a, b] at e'
  norm_num at e
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := nos_smisel (83 / 24.5) (89 / 24.5) (((nos_presecisce _).2.1).2 (((nos_presecisce _).2.2.1).2 (by norm_num)))
  ((nosilka_os _ _ _).2 ⟨rfl, by
    have b : Mo ⟨nos.sile, [], nos.zvezne⟩ 0 = -89 := by
      have := nos_r.2.2
      simp only [Mo, nos, List.sum_cons, List.sum_nil] at this ⊢; linarith
    have a : Fy ⟨nos.sile, [], nos.zvezne⟩ = -24.5 := nos_r.2.1
    rw [a, b]; norm_num⟩)

/-- Odgovor: enakovredna ena sila in redukcija na A.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#nos-odgovor
besedilo: »Odgovor: sistem je enakovreden sili približno $24{,}9\,\mathrm{kN}$, ki kaže navzdol in v levo pod kotom $80^\circ$ glede na vodoravnico; njena nosilka seka os nosilca $3{,}39\,\mathrm{m}$ od $A$. Redukcija na $A$ da isto silo in dvojico $-83\,\mathrm{kN\,m}$.« -/
theorem nos_odgovor : (∃ x : ℝ, |x - 3.39| < 0.005 ∧ Enak nos ⟨[((x, 0), (Fx nos, Fy nos))], [], []⟩) ∧ |dol (Fx nos, Fy nos) - 24.9| < 0.05 ∧
    |arctan (|Fy nos| / |Fx nos|) * 180 / π - 80| < 0.05 ∧ Fx nos < 0 ∧ Fy nos < 0 ∧ Enak nos ⟨[(0, (Fx nos, Fy nos))], [-83], []⟩ :=
  ⟨⟨-83 / (-24.5), (nos_presecisce 0).2.2.2, ((nos_presecisce _).2.1).2 (((nos_presecisce _).2.2.1).2 rfl)⟩, nos_velikost.2.1, nos_velikost.2.2.2.1,
    nos_velikost.2.2.2.2.1, nos_velikost.2.2.2.2.2, ((nos_redukcija _ _).1).2 ⟨rfl, rfl⟩⟩

/-- Zob: središče upora je izhodišče, vodoravna sila F prijemlje d nad njim, dvojica G v A in −G v B z ročico d_D. Brez momenta je natanko tedaj, ko je
moment dvojice nasproten momentu sile; tedaj je velikost F_D d_D = F d.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#zob-formula
besedilo: »$M_F = F\,d$; dvojica: $M_D = F_D\,d_D$; brez nagibanja: $M_D = -M_F$« -/
theorem zob_formula (F d dD : ℝ) (A B G : T) (hF : 0 < F) (hd : 0 < d) (hG : G ≠ 0) (h : Roc (A - B) G dD) :
    |mom (0, d) (F, 0)| = F * d ∧ |mom (A - B) G| = dol G * dD ∧
      (Mo ⟨[((0, d), (F, 0)), (A, G), (B, -G)], [], []⟩ 0 = 0 ↔ mom (A - B) G = -mom (0, d) (F, 0)) := by
  refine ⟨?_, roc_mom hG h, ?_⟩
  · rw [show mom (0, d) (F, 0) = -(F * d) by simp [mom]; ring, abs_neg, abs_of_pos (by positivity)]
  · razpis; constructor <;> intro h <;> linarith

example := zob_formula 1.2 9 4 (0, 0) (4, 0) (0, -2.7) (by norm_num) (by norm_num) (by norm_num)
  ((roc_iff (by norm_num)).2 (by rw [show dol (0, -2.7) = 2.7 from dol_eq (by norm_num) (by norm_num)]; norm_num [mom, abs_of_pos]))

/-- Moment sile 1,2 na višini 9 nad središčem upora (v N mm).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#zob-moment
besedilo: »Moment sile glede na središče upora: $M_F = 1{,}2 \cdot 9{,}0\,\mathrm{N\,mm} = 10{,}8\,\mathrm{N\,mm}$« -/
theorem zob_moment : Roc (0, 9) (1.2, 0) 9 ∧ |mom (0, 9) (1.2, 0)| = 1.2 * 9 ∧ (1.2 : ℝ) * 9 = 10.8 := by
  have e : mom (0, 9) (1.2, 0) = -10.8 := by norm_num [mom]
  refine ⟨(roc_iff (by norm_num)).2 ?_, by rw [e]; norm_num [abs_of_neg], by norm_num⟩
  rw [e, show dol (1.2, 0) = 1.2 from dol_eq (by norm_num) (by norm_num)]; norm_num [abs_of_neg]

/-- Potrebna dvojica M_D izniči moment sile.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#zob-dvojica
besedilo: »potrebujemo dvojico z $|M_D| = 10{,}8\,\mathrm{N\,mm}$ v nasprotni smeri.« -/
theorem zob_dvojica (M : ℝ) : (Mo ⟨[((0, 9), (1.2, 0))], [M], []⟩ 0 = 0 ↔ M = -mom (0, 9) (1.2, 0)) ∧
    (M = -mom (0, 9) (1.2, 0) → |M| = 10.8 ∧ mom (0, 9) (1.2, 0) < 0 ∧ 0 < M) := by
  have e : mom (0, 9) (1.2, 0) = -10.8 := by norm_num [mom]
  constructor
  · simp [Mo]; constructor <;> intro h <;> linarith
  · rintro rfl; rw [e]; norm_num [abs_of_pos]

example := (zob_dvojica 10.8).2 (by norm_num [mom])

/-- Sili dvojice G, −G z ročico 4: brez momenta velja |G| = 2,7 in ostane natanko sila 1,2 s prijemališčem v središču upora; razmerje moment/sila je 9.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#zob-odgovor
besedilo: »$F_D = M_D/d_D = 10{,}8\,\mathrm{N\,mm}/4{,}0\,\mathrm{mm} = 2{,}7\,\mathrm{N}$. Dvojica ima rezultanto nič, zato ostane le sila $1{,}2\,\mathrm{N}$, zdaj brez momenta glede na središče upora: zob se premakne vzporedno. Ortodonti to opišejo z razmerjem moment/sila $10{,}8/1{,}2 = 9{,}0\,\mathrm{mm}$.« -/
theorem zob_odgovor (A B G : T) (hG : G ≠ 0) (h : Roc (A - B) G 4) (h0 : Mo ⟨[((0, 9), (1.2, 0)), (A, G), (B, -G)], [], []⟩ 0 = 0) :
    dol G = 10.8 / 4 ∧ (10.8 : ℝ) / 4 = 2.7 ∧ G + -G = 0 ∧ Enak ⟨[((0, 9), (1.2, 0)), (A, G), (B, -G)], [], []⟩ ⟨[(0, (1.2, 0))], [], []⟩ ∧
      (10.8 : ℝ) / 1.2 = 9 := by
  have h1 := roc_mom hG h
  have h2 := ((zob_formula 1.2 9 4 A B G (by norm_num) (by norm_num) hG h).2.2).1 h0
  have e : mom (0, 9) (1.2, 0) = -10.8 := by norm_num [mom]
  rw [h2, e, neg_neg, abs_of_pos (by norm_num)] at h1
  refine ⟨by linarith, by norm_num, add_neg_cancel G, (enak_iff 0).2 ⟨by simp [Fx], by simp [Fy], by rw [h0]; simp [Mo, mom]⟩, by norm_num⟩

example := zob_odgovor (0, 0) (4, 0) (0, -2.7) (by norm_num)
  ((roc_iff (by norm_num)).2 (by rw [show dol (0, -2.7) = 2.7 from dol_eq (by norm_num) (by norm_num)]; norm_num [mom, abs_of_pos])) (by norm_num [Mo, mom])

/-! ## Pogoste napake in povzetek -/

/-- Poševna sila (r in F nista pravokotna in ne velja r · F = 0): ročica je r sin φ in je manjša od razdalje r.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#napaka-rocica
besedilo: »Pri poševni sili je $r$ razdalja do prijemališča, ročica pa $d = r\sin\varphi$.« -/
theorem napaka_rocica (r F : V) (d : ℝ) (h : inner ℝ r F ≠ 0) (hd : Rocica r F d) :
    d = ‖r‖ * sin (InnerProductGeometry.angle r F) ∧ d < ‖r‖ := by
  have hF : F ≠ 0 := fun e => h (by rw [e, inner_zero_right])
  have hr : 0 < ‖r‖ := norm_pos_iff.2 fun e => h (by rw [e, inner_zero_left])
  have hc := InnerProductGeometry.cos_angle_mul_norm_mul_norm r F
  have c0 : cos (InnerProductGeometry.angle r F) ≠ 0 := fun e => h (by rw [← hc, e, zero_mul])
  have e := hd.unique (rocica r F hF)
  refine ⟨e, ?_⟩
  have hs : sin (InnerProductGeometry.angle r F) < 1 := by
    nlinarith [sin_sq_add_cos_sq (InnerProductGeometry.angle r F), sq_pos_of_ne_zero c0, sin_le_one (InnerProductGeometry.angle r F)]
  rw [e]; nlinarith

example := napaka_rocica (!₂[1, 0, 0]) (!₂[1, 1, 0]) _ (by simp [PiLp.inner_apply, Fin.sum_univ_three]) (rocica _ _ (v_ne (by simp)))

/-- Dvojica z različnima nosilkama (B ni na nosilki sile F v A): rezultanta je nič, moment pa ne, zato ni enakovredna ničelnemu sistemu.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#napaka-miruje
besedilo: »Pri dvojici je $\vec{F}_R = 0$, pa se telo vrti. Pri togem telesu je treba preveriti tudi momente.« -/
theorem napaka_miruje (A B F : T) (hF : F ≠ 0) (h : ∀ t : ℝ, B ≠ A + t • F) :
    Fx ⟨[(A, F), (B, -F)], [], []⟩ = 0 ∧ Fy ⟨[(A, F), (B, -F)], [], []⟩ = 0 ∧ ∀ P, Mo ⟨[(A, F), (B, -F)], [], []⟩ P ≠ 0 := by
  refine ⟨by simp [Fx], by simp [Fy], fun P hP => h (((B.1 - A.1) * F.1 + (B.2 - A.2) * F.2) / dol F ^ 2) ?_⟩
  have f0 := dol_poz hF
  have fs := dol_sq F
  have m : (A.1 - B.1) * F.2 - (A.2 - B.2) * F.1 = 0 := by
    simp only [Mo, mom, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg] at hP
    linarith
  have k : dol F ^ 2 ≠ 0 := by positivity
  ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [← sub_eq_iff_eq_add', div_mul_eq_mul_div, eq_div_iff k, fs]
  · linear_combination (-F.2) * m
  · linear_combination F.1 * m

example := napaka_miruje (1, 0) (0, 0) (0, 1) (by simp) (fun t h => by simpa using congrArg Prod.fst h)

/-- Moment dvojice je glede na vsako točko O po velikosti F d; moment posamezne sile F ≠ 0 se s točko spreminja.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#napaka-tocka
besedilo: »Moment dvojice je glede na vse točke enak $F\,d$; moment posamezne sile pa ni.« -/
theorem napaka_tocka (A B F : T) (d : ℝ) (hF : F ≠ 0) (hd : Roc (A - B) F d) :
    (∀ O, |Mo ⟨[(A, F), (B, -F)], [], []⟩ O| = dol F * d) ∧ ∃ O P, mom (A - O) F ≠ mom (A - P) F := by
  refine ⟨fun O => ?_, ?_⟩
  · rw [← roc_mom hF hd]; congr 1; razpis; ring
  · obtain ⟨P, h⟩ := izbira_tocke A F hF 0; exact ⟨P, 0, h⟩

example := napaka_tocka (1, 0) (0, 0) (0, 1) _ (by simp) (roc _ _ (by simp))

/-- Vodoravna sila F_x > 0 na višini y > 0 nad O ima negativen moment −y F_x.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#napaka-predznak
besedilo: »V $M_O = xF_y - yF_x$ ima člen $yF_x$ minus: vodoravna sila v smeri $+x$ nad točko $O$ vrti v smeri urnega kazalca.« -/
theorem napaka_predznak (x y a b : ℝ) (ha : 0 < a) (hy : 0 < y) :
    mom (x, y) (a, b) = x * b - y * a ∧ mom (x, y) (a, 0) = -(y * a) ∧ mom (x, y) (a, 0) < 0 := by
  have : 0 < y * a := by positivity
  refine ⟨rfl, by simp [mom], by simp [mom]; linarith⟩

example := napaka_predznak 1 2 3 4 (by norm_num) (by norm_num)

/-- Trikotna obtežba: nadomestna sila v sredini odseka ni enakovredna, enakovredna je v 2l/3, torej l/3 od večje ordinate.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#napaka-trikotna
besedilo: »Rezultanta trikotne obtežbe ni na sredini, ampak v težišču trikotnika, na tretjini od večje ordinate.« -/
theorem napaka_trikotna (q₀ l : ℝ) (hl : 0 < l) (hq : q₀ ≠ 0) (F : ℝ) : ¬ Enak ⟨[], [], [trik q₀ l]⟩ ⟨[((l / 2, 0), (0, -F))], [], []⟩ ∧
    Enak ⟨[], [], [trik q₀ l]⟩ ⟨[((l - l / 3, 0), (0, -(1 / 2 * q₀ * l)))], [], []⟩ := by
  constructor
  · intro h
    have := (((enakomerna_trikotna 1 q₀ 0 l F (l / 2) hl one_ne_zero hq).2).1 h).2
    linarith
  · exact ((enakomerna_trikotna 1 q₀ 0 l _ _ hl one_ne_zero hq).2).2 ⟨rfl, by ring⟩

example := napaka_trikotna 3 6 (by norm_num) (by norm_num) 9

/-- Povzetek: rezultanta sil po komponentah.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#povzetek-rezultanta
besedilo: »Rezultanta: $\vec{F}_R = \sum\vec{F}_i$, po komponentah $F_{Rx} = \sum F_{ix}$, $F_{Ry} = \sum F_{iy}$.« -/
theorem povzetek_rezultanta (l : List (T × T)) (m : List ℝ) :
    ((l.map Prod.snd).sum).1 = Fx ⟨l, m, []⟩ ∧ ((l.map Prod.snd).sum).2 = Fy ⟨l, m, []⟩ := by
  constructor <;> induction l with
  | nil => simp [Fx, Fy]
  | cons s l ih => simp only [Fx, Fy, List.map_cons, List.sum_cons, Prod.fst_add, Prod.snd_add, List.map_nil, List.sum_nil, add_zero] at ih ⊢; rw [ih]

/-- Povzetek: velikost F d, v ravnini x F_y − y F_x, pozitivno za sprednji vrtež (sila (−y, x) v točki (x, y) ≠ 0 vrti v nasprotni smeri urnega kazalca).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#povzetek-moment
besedilo: »$M_O = F\,d$; v ravnini $M_O = xF_y - yF_x$, pozitivno v nasprotni smeri urnega kazalca.« -/
theorem povzetek_moment (r F : T) (d : ℝ) (hF : F ≠ 0) (hd : Roc r F d) (hr : r ≠ 0) :
    |mom r F| = dol F * d ∧ mom r F = r.1 * F.2 - r.2 * F.1 ∧ 0 < mom r (-r.2, r.1) := by
  have h := dol_poz hr
  have h2 := dol_sq r
  exact ⟨roc_mom hF hd, rfl, by simp only [mom]; nlinarith⟩

example := povzetek_moment (1, 0) (0, 1) _ (by simp) (roc _ _ (by simp)) (by simp)

/-- Povzetek: vzporedni premik da silo in dvojico (v ravnini).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#povzetek-premik
besedilo: »Vzporedni premik sile da silo in dvojico $\overrightarrow{OA}\times\vec{F}$« -/
theorem povzetek_premik (A O F : T) : Enak ⟨[(A, F)], [], []⟩ ⟨[(O, F)], [mom (A - O) F], []⟩ := by
  refine ⟨rfl, rfl, fun P => ?_⟩
  razpis; ring

/-! ## Za izpit -/

/-- pomozno -/
theorem nrm (a b c d : ℝ) (hd : 0 ≤ d) (h : a ^ 2 + b ^ 2 + c ^ 2 = d ^ 2) : ‖(!₂[a, b, c] : V)‖ = d := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_three, h, Real.sqrt_sq hd]
/-- pomozno -/
theorem v_ext (a b c a' b' c' : ℝ) (h1 : a = a') (h2 : b = b') (h3 : c = c') : (!₂[a, b, c] : V) = !₂[a', b', c'] := by rw [h1, h2, h3]
/-- pomozno -/
theorem v_smul (k a b c : ℝ) : k • (!₂[a, b, c] : V) = !₂[k * a, k * b, k * c] := by ext i; fin_cases i <;> simp
/-- pomozno -/
theorem v_sub (a b c a' b' c' : ℝ) : (!₂[a, b, c] : V) - !₂[a', b', c'] = !₂[a - a', b - b', c - c'] := by ext i; fin_cases i <;> simp
/-- pomozno -/
theorem v_kr (a b c a' b' c' : ℝ) : kr (!₂[a, b, c]) (!₂[a', b', c']) = !₂[b * c' - c * b', c * a' - a * c', a * b' - b * a'] := by
  ext i; fin_cases i <;> simp [kr_apply, crossProduct]
/-- pomozno -/
theorem v_inner (a b c a' b' c' : ℝ) : inner ℝ (!₂[a, b, c] : V) (!₂[a', b', c']) = a * a' + b * b' + c * c' := by
  simp [PiLp.inner_apply, Fin.sum_univ_three]; ring

/-- Vrh droga A. -/
noncomputable def dA : V := !₂[0, 0, 7]
/-- Sidro B. -/
noncomputable def dB : V := !₂[4, -4, 0]
/-- Sila vrvi: velikost 18, smer od A proti B. -/
noncomputable def dF : V := (18 : ℝ) • (‖dB - dA‖⁻¹ • (dB - dA))

/-- Vektor AB in njegova dolžina.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-smer
besedilo: »Smer vrvi od $A$ proti $B$: $\overrightarrow{AB} = (4; -4; -7)\,\mathrm{m}$, dolžina $\sqrt{16 + 16 + 49}\,\mathrm{m} = 9\,\mathrm{m}$.« -/
theorem drog_smer : dB - dA = !₂[4, -4, -7] ∧ ‖dB - dA‖ = √(16 + 16 + 49) ∧ √(16 + 16 + 49 : ℝ) = 9 := by
  have e : dB - dA = !₂[4, -4, -7] := by rw [dB, dA, v_sub]; norm_num
  have h : √(16 + 16 + 49 : ℝ) = 9 := by rw [show (16 + 16 + 49 : ℝ) = 9 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  exact ⟨e, by rw [h, e]; exact nrm _ _ _ _ (by norm_num) (by norm_num), h⟩

/-- Sila vrvi po komponentah.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-sila
besedilo: »Sila vrvi na drog kaže od $A$ proti sidru: $\vec{F} = 18\,\mathrm{kN}\cdot\tfrac{1}{9}(4; -4; -7) = (8; -8; -14)\,\mathrm{kN}$.« -/
theorem drog_sila : dF = (18 : ℝ) • ((1 / 9 : ℝ) • !₂[4, -4, -7]) ∧ dF = !₂[8, -8, -14] := by
  have h : dF = (18 : ℝ) • ((1 / 9 : ℝ) • !₂[4, -4, -7]) := by rw [dF, drog_smer.2.1, drog_smer.2.2, drog_smer.1, one_div]
  exact ⟨h, by rw [h, v_smul, v_smul]; norm_num⟩

/-- Moment glede na O; r = OA.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-moment
besedilo: »Moment glede na $O$ z $\vec{r} = \overrightarrow{OA} = (0; 0; 7)\,\mathrm{m}$: $\vec{M}_O = \vec{r}\times\vec{F} = (0\cdot(-14) - 7\cdot(-8);\ 7\cdot 8 - 0\cdot(-14);\ 0\cdot(-8) - 0\cdot 8)\,\mathrm{kN\,m} = (56; 56; 0)\,\mathrm{kN\,m}$.« -/
theorem drog_moment : dA - 0 = !₂[0, 0, 7] ∧ kr dA dF = !₂[0 * (-14) - 7 * (-8), 7 * 8 - 0 * (-14), 0 * (-8) - 0 * 8] ∧ kr dA dF = !₂[56, 56, 0] := by
  have h : kr dA dF = !₂[0 * (-14) - 7 * (-8), 7 * 8 - 0 * (-14), 0 * (-8) - 0 * 8] := by rw [drog_sila.2, dA, v_kr]
  exact ⟨by rw [sub_zero, dA], h, by rw [h]; norm_num⟩

/-- Velikost momenta; komponenta z je nič, ker nosilka seka os droga (v A).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-velikost
besedilo: »Velikost: $M_O = \sqrt{56^2 + 56^2}\,\mathrm{kN\,m} \approx 79{,}2\,\mathrm{kN\,m}$. Komponenta $z$ je nič, ker nosilka seka os droga (v $A$).« -/
theorem drog_velikost : ‖kr dA dF‖ = √(56 ^ 2 + 56 ^ 2) ∧ |√(56 ^ 2 + 56 ^ 2 : ℝ) - 79.2| < 0.05 ∧ (kr dA dF) 2 = 0 ∧
    ∀ (r F : V) (t s : ℝ), r + t • F = s • !₂[0, 0, 1] → (kr r F) 2 = 0 := by
  refine ⟨?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), by rw [drog_moment.2.2]; simp, fun r F t s h => ?_⟩
  · rw [drog_moment.2.2]; exact nrm _ _ _ _ (by positivity) (by rw [Real.sq_sqrt (by positivity)]; norm_num)
  · have := (os r F (!₂[0, 0, 1]) (nrm _ _ _ _ (by norm_num) (by norm_num))).2.2 ⟨t, s, h⟩
    simpa [PiLp.inner_apply, Fin.sum_univ_three] using this

example := drog_velikost.2.2.2 (!₂[0, 0, 7]) (!₂[1, 2, 3]) 0 7 (by ext i; fin_cases i <;> simp)

/-- Razdalja od O do nosilke vrvi (najmanjša razdalja do njenih točk).
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-razdalja
besedilo: »Razdalja do nosilke: $d = M_O/F \approx 79{,}2/18\,\mathrm{m} \approx 4{,}40\,\mathrm{m}$.« -/
theorem drog_razdalja (d : ℝ) (hd : Rocica dA dF d) : d = ‖kr dA dF‖ / ‖dF‖ ∧ ‖dF‖ = 18 ∧ |d - 4.40| < 0.005 ∧ |(79.2 : ℝ) / 18 - 4.40| < 0.005 := by
  have hF : ‖dF‖ = 18 := by rw [drog_sila.2]; exact nrm _ _ _ _ (by norm_num) (by norm_num)
  have h0 : dF ≠ 0 := norm_ne_zero_iff.1 (by rw [hF]; norm_num)
  have e : d = ‖kr dA dF‖ / ‖dF‖ := by rw [kr_rocica _ _ h0 d hd]; field_simp
  refine ⟨e, hF, ?_, by norm_num [abs_lt]⟩
  have h := abs_lt.1 drog_velikost.2.1
  rw [e, hF, drog_velikost.1, abs_lt]
  constructor <;> linarith [h.1, h.2]

example := drog_razdalja _ (rocica dA dF (by rw [drog_sila.2]; exact v_ne (by norm_num)))

/-- Enotski vektor osi OC in moment glede nanjo.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-os
besedilo: »Os $OC$: enotski vektor $\vec{e} = (3; 4; 0)/5 = (0{,}6; 0{,}8; 0)$; $M_e = \vec{e}\cdot\vec{M}_O = 0{,}6 \cdot 56 + 0{,}8 \cdot 56 = 78{,}4\,\mathrm{kN\,m}$.« -/
theorem drog_os : ‖(!₂[3, 4, 0] : V)‖ = 5 ∧ (5 : ℝ)⁻¹ • (!₂[3, 4, 0] : V) = !₂[0.6, 0.8, 0] ∧ ‖(!₂[0.6, 0.8, 0] : V)‖ = 1 ∧
    inner ℝ (!₂[0.6, 0.8, 0] : V) (kr dA dF) = 0.6 * 56 + 0.8 * 56 ∧ (0.6 : ℝ) * 56 + 0.8 * 56 = 78.4 := by
  refine ⟨nrm _ _ _ _ (by norm_num) (by norm_num), by rw [v_smul]; norm_num, nrm _ _ _ _ (by norm_num) (by norm_num), ?_, by norm_num⟩
  rw [drog_moment.2.2, v_inner]; norm_num

/-- Odgovor naloge z drogom.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#drog-odgovor
besedilo: »Odgovor: $\vec{F} = (8; -8; -14)\,\mathrm{kN}$, $\vec{M}_O = (56; 56; 0)\,\mathrm{kN\,m}$ z velikostjo $79{,}2\,\mathrm{kN\,m}$, nosilka je $4{,}40\,\mathrm{m}$ od $O$, moment glede na os $OC$ pa je $78{,}4\,\mathrm{kN\,m}$.« -/
theorem drog_odgovor (d : ℝ) (hd : Rocica dA dF d) : dF = !₂[8, -8, -14] ∧ kr dA dF = !₂[56, 56, 0] ∧ |‖kr dA dF‖ - 79.2| < 0.05 ∧ |d - 4.40| < 0.005 ∧
    inner ℝ (!₂[0.6, 0.8, 0] : V) (kr dA dF) = 78.4 :=
  ⟨drog_sila.2, drog_moment.2.2, by rw [drog_velikost.1]; exact drog_velikost.2.1, (drog_razdalja d hd).2.2.1,
    by rw [drog_os.2.2.2.1, drog_os.2.2.2.2]⟩

example := drog_odgovor _ (rocica dA dF (by rw [drog_sila.2]; exact v_ne (by norm_num)))

/-- Naloga 2, korak 1: vsota sil dvojice je nič; nosilki (skozi A in B v smeri F) sta vzporedni in sta različni natanko tedaj, ko je moment različen od nič.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n2-definicija
besedilo: »Definicija: dvojica sta sili $\vec{F}$ v $A$ in $-\vec{F}$ v $B$ z vzporednima, različnima nosilkama; rezultanta je $\vec{F} + (-\vec{F}) = 0$.« -/
theorem n2_definicija (A B F : V) (hF : F ≠ 0) : F + -F = 0 ∧ ((∀ t : ℝ, B ≠ A + t • F) ↔ kr (A - B) F ≠ 0) := by
  refine ⟨add_neg_cancel F, ?_⟩
  rw [← not_iff_not]; push Not
  constructor
  · rintro ⟨t, rfl⟩
    rw [show A - (A + t • F) = (-t) • F by rw [neg_smul]; abel, map_smul, LinearMap.smul_apply, kr_self, smul_zero]
  · intro h
    have h1 := kr_rocica (A - B) F hF _ (rocica _ F hF)
    rw [h, norm_zero, eq_comm, mul_eq_zero, or_iff_left (norm_ne_zero_iff.2 hF)] at h1
    have h2 := rocica (A - B) F hF
    rw [h1] at h2
    obtain ⟨⟨t, ht⟩, -⟩ := h2
    refine ⟨t, ?_⟩
    have := norm_eq_zero.1 ht
    rw [eq_comm, ← sub_eq_zero, ← this]; abel

example := n2_definicija (!₂[1, 0, 0]) 0 (!₂[0, 1, 0]) (v_ne (by simp))

/-- Naloga 2, korak 2: r_A in r_B merjena od poljubne točke O; velikost je F d.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n2-dokaz
besedilo: »Za poljubno točko $O$: $\vec{r}_A\times\vec{F} - \vec{r}_B\times\vec{F} = (\vec{r}_A - \vec{r}_B)\times\vec{F} = \overrightarrow{BA}\times\vec{F}$; izraz ne vsebuje $O$, velikost je $F\,d$.« -/
theorem n2_dokaz (A B F O : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica (A - B) F d) :
    kr (A - O) F - kr (B - O) F = kr ((A - O) - (B - O)) F ∧ kr ((A - O) - (B - O)) F = kr (A - B) F ∧ ‖kr (A - B) F‖ = ‖F‖ * d :=
  ⟨by rw [← LinearMap.sub_apply, ← map_sub], by rw [sub_sub_sub_cancel_right], by rw [kr_rocica _ F hF d hd, mul_comm]⟩

example := n2_dokaz (!₂[1, 0, 0]) 0 (!₂[0, 1, 0]) 0 _ (v_ne (by simp)) (rocica _ _ (v_ne (by simp)))

/-- Naloga 2, korak 4: F v O in dvojica M sta enakovredni F v točki P natanko tedaj, ko je moment OP × F enak M; dvojica iz vzporednega premika −(OP × F)
in dvojica M se tedaj izničita.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n2-obratno
besedilo: »Obratno: sila $\vec{F}$ v $O$ in dvojica $M$ v ravnini. Premaknemo $\vec{F}$ vzporedno v točko $P$, za katero je $\overrightarrow{OP}\times\vec{F} = M\vec{k}$ ($\vec{k}$ je enotski vektor, pravokoten na ravnino); tedaj sta dvojici iz koraka 3 in $M$ nasprotno enaki in se izničita.« -/
theorem n2_obratno (O P F : T) (M : ℝ) : (Enak ⟨[(O, F)], [M], []⟩ ⟨[(P, F)], [], []⟩ ↔ mom (P - O) F = M) ∧
    Enak ⟨[(O, F)], [M], []⟩ ⟨[(P, F)], [mom (O - P) F, M], []⟩ ∧ mom (O - P) F = -mom (P - O) F := by
  refine ⟨?_, ⟨rfl, rfl, fun Q => by razpis; ring⟩, by simp only [mom, Prod.fst_sub, Prod.snd_sub]; ring⟩
  rw [enak_iff O]; razpis
  constructor
  · rintro ⟨-, -, h⟩; linarith
  · intro h; exact ⟨trivial, trivial, by linarith⟩

/-- Naloga 2, korak 5: točka P na pravokotnici na F skozi O (tu O = 0) na razdalji |M|/F s pravim momentom vedno obstaja.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n2-tocka
besedilo: »Taka točka obstaja vedno, kadar je $F \neq 0$: vzamemo $P$ na pravokotnici na $\vec{F}$ skozi $O$ na razdalji $d = |M|/F$, na tisto stran, da je predznak momenta pravilen.« -/
theorem n2_tocka (F : T) (M : ℝ) (hF : F ≠ 0) : ∃ P : T, P.1 * F.1 + P.2 * F.2 = 0 ∧ dol P = |M| / dol F ∧ mom P F = M := by
  have f0 := dol_poz hF
  have fs := dol_sq F
  have k : F.1 ^ 2 + F.2 ^ 2 ≠ 0 := by rw [← fs]; positivity
  refine ⟨(M * F.2 / dol F ^ 2, -(M * F.1 / dol F ^ 2)), by simp only []; ring, dol_eq (by positivity) ?_, ?_⟩
  · simp only []; rw [div_pow, div_pow, sq_abs, neg_sq, div_pow, ← add_div, div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (-M ^ 2 * dol F ^ 2) * fs
  · simp only [mom]; rw [fs]; field_simp; ring

example := n2_tocka (0, 2) 3 (by simp)

/-- Naloga 2, korak 6: nosilka je premica x F_y − y F_x = M, od O oddaljena |M|/F; pri F = 0 in M ≠ 0 ena sila ne zadošča.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n2-nosilka
besedilo: »Nosilka je vzporedna s $\vec{F}$, od $O$ oddaljena $|M|/F$; v koordinatah je to premica $xF_y - yF_x = M$. Če je $F = 0$, ena sila ne zadošča: sistem je dvojica.« -/
theorem n2_nosilka (F P : T) (M : ℝ) : (Enak ⟨[(0, F)], [M], []⟩ ⟨[(P, F)], [], []⟩ ↔ P.1 * F.2 - P.2 * F.1 = M) ∧
    (F ≠ 0 → P.1 * F.2 - P.2 * F.1 = M → Roc P F (|M| / dol F)) ∧ (M ≠ 0 → ¬ ∃ Q G : T, Enak ⟨[(0, 0)], [M], []⟩ ⟨[(Q, G)], [], []⟩) := by
  refine ⟨by rw [(n2_obratno 0 P F M).1, sub_zero]; rfl, fun hF h => h ▸ roc P F hF, ?_⟩
  rintro hM ⟨Q, G, h⟩
  have := h.2.2 Q
  simp [Mo, mom] at this; exact hM this

example := (n2_nosilka (0, 2) (1.5, 0) 3).2.1 (by simp) (by norm_num)
example := (n2_nosilka (0, 2) (1.5, 0) 3).2.2 (by norm_num)

/-- Pravokotna plošča: sile v A(4, 0), B(4, 3), C(0, 3) in dvojica −10. -/
noncomputable def obt3 : Obt := ⟨[((4, 0), (0, 6)), ((4, 3), (-8, 0)), ((0, 3), (3, -4))], [-10], []⟩
/-- pomozno -/
theorem obt3_r : Fx obt3 = -5 ∧ Fy obt3 = 2 ∧ Mo obt3 0 = 29 := by rw [obt3]; razpis; norm_num
/-- pomozno -/
theorem k29 : dol (-5, 2) = √29 ∧ |√29 - 5.39| < 0.005 :=
  ⟨by rw [dol]; norm_num, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Rezultanta.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-rezultanta
besedilo: »Rezultanta: $F_{Rx} = -8 + 3 = -5\,\mathrm{kN}$, $F_{Ry} = 6 - 4 = 2\,\mathrm{kN}$; $F_R = \sqrt{5^2 + 2^2}\,\mathrm{kN} \approx 5{,}39\,\mathrm{kN}$.« -/
theorem n3_rezultanta : Fx obt3 = -8 + 3 ∧ (-8 : ℝ) + 3 = -5 ∧ Fy obt3 = 6 - 4 ∧ (6 : ℝ) - 4 = 2 ∧ dol (Fx obt3, Fy obt3) = √(5 ^ 2 + 2 ^ 2) ∧
    |√(5 ^ 2 + 2 ^ 2 : ℝ) - 5.39| < 0.005 := by
  rw [obt3_r.1, obt3_r.2.1]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [dol]; norm_num, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Momenti posameznih sil glede na O; dvojica prispeva −10.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-momenti
besedilo: »Momenti glede na $O$ po $M = xF_y - yF_x$: sila v $A$: $4 \cdot 6 = 24\,\mathrm{kN\,m}$; sila v $B$: $4 \cdot 0 - 3 \cdot (-8) = 24\,\mathrm{kN\,m}$; sila v $C$: $0 \cdot (-4) - 3 \cdot 3 = -9\,\mathrm{kN\,m}$; dvojica $-10\,\mathrm{kN\,m}$.« -/
theorem n3_momenti : (∀ x y a b : ℝ, mom (x, y) (a, b) = x * b - y * a) ∧ mom (4, 0) (0, 6) = 24 ∧ mom (4, 3) (-8, 0) = 24 ∧ mom (0, 3) (3, -4) = -9 ∧
    obt3.dvojice = [-10] := by
  refine ⟨fun _ _ _ _ => rfl, ?_, ?_, ?_, rfl⟩ <;> norm_num [mom]

/-- Skupni moment.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-skupaj
besedilo: »Skupaj: $M_{RO} = 24 + 24 - 9 - 10 = 29\,\mathrm{kN\,m}$.« -/
theorem n3_skupaj : Mo obt3 0 = mom (4, 0) (0, 6) + mom (4, 3) (-8, 0) + mom (0, 3) (3, -4) - 10 ∧ Mo obt3 0 = 24 + 24 - 9 - 10 ∧ Mo obt3 0 = 29 := by
  rw [obt3_r.2.2]; norm_num [mom]

/-- Nosilka: množica točk, v katerih ena sila (nujno (−5, 2)) nadomesti sistem.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-nosilka
besedilo: »Nosilka: $xF_{Ry} - yF_{Rx} = M_{RO}$, torej $2x + 5y = 29$ (v metrih).« -/
theorem n3_nosilka (x y : ℝ) (F : T) : Enak obt3 ⟨[((x, y), F)], [], []⟩ ↔ F = (-5, 2) ∧ 2 * x + 5 * y = 29 := by
  rw [ena_sila obt3 _ F, obt3_r.1, obt3_r.2.1, obt3_r.2.2]
  refine and_congr_right fun _ => ?_
  simp only []; constructor <;> intro h <;> linarith

/-- Presečišči z osema; nosilka ne seka plošče [0, 4] × [0, 3].
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-presecisci
besedilo: »pri $y = 0$ je $x = 14{,}5\,\mathrm{m}$, pri $x = 0$ je $y = 5{,}8\,\mathrm{m}$. Nosilka teče zunaj plošče, kar je dovoljeno« -/
theorem n3_presecisci (x y : ℝ) : (2 * x + 5 * 0 = 29 ↔ x = 14.5) ∧ (2 * 0 + 5 * y = 29 ↔ y = 5.8) ∧ (0 ≤ x → x ≤ 4 → 0 ≤ y → y ≤ 3 → 2 * x + 5 * y ≠ 29) := by
  refine ⟨?_, ?_, fun h1 h2 h3 h4 h => by linarith⟩ <;> constructor <;> intro h <;> linarith

example := (n3_presecisci 1 1).2.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razdalja nosilke skozi (14,5; 0) v smeri (−5, 2) od O.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-razdalja
besedilo: »Razdalja nosilke od $O$: $d = M_{RO}/F_R = 29/\sqrt{29}\,\mathrm{m} \approx 5{,}39\,\mathrm{m}$.« -/
theorem n3_razdalja (d : ℝ) (hd : Roc (14.5, 0) (-5, 2) d) : d = 29 / √29 ∧ |d - 5.39| < 0.005 := by
  have e : d = 29 / √29 := by rw [(roc_iff (by simp)).1 hd, k29.1]; norm_num [mom]
  exact ⟨e, by rw [e, Real.div_sqrt]; exact k29.2⟩
example := n3_razdalja _ (roc (14.5, 0) (-5, 2) (by simp))

/-- Odgovor.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#n3-odgovor
besedilo: »Odgovor: redukcija na $O$ da silo $(-5; 2)\,\mathrm{kN}$ in dvojico $29\,\mathrm{kN\,m}$; rezultanta $5{,}39\,\mathrm{kN}$ leži na premici $2x + 5y = 29$, ki seka os $x$ pri $14{,}5\,\mathrm{m}$ in os $y$ pri $5{,}8\,\mathrm{m}$.« -/
theorem n3_odgovor (F : T) (M x y : ℝ) : (Enak obt3 ⟨[(0, F)], [M], []⟩ ↔ F = (-5, 2) ∧ M = 29) ∧ |dol (-5, 2) - 5.39| < 0.005 ∧
    (Enak obt3 ⟨[((x, y), (-5, 2))], [], []⟩ ↔ 2 * x + 5 * y = 29) ∧ (2 * x + 5 * 0 = 29 ↔ x = 14.5) ∧ (2 * 0 + 5 * y = 29 ↔ y = 5.8) := by
  refine ⟨?_, by rw [k29.1]; exact k29.2, by rw [n3_nosilka]; simp, (n3_presecisci x y).1, (n3_presecisci x y).2.1⟩
  rw [enak_iff 0, obt3_r.1, obt3_r.2.1, obt3_r.2.2, Prod.ext_iff]
  simp [Fx, Fy, Mo, mom]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1.symm, h2.symm⟩, h3.symm⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1.symm, h2.symm, h3.symm⟩

/-! ## Preveri se -/

/-- pomozno -/
theorem c45 : cos (st 45) = √2 / 2 ∧ sin (st 45) = √2 / 2 := by
  rw [show st 45 = π / 4 by unfold st; ring, cos_pi_div_four, sin_pi_div_four]; exact ⟨rfl, rfl⟩

/-- Prijemališče (1, 0), enako velike sile F: a navpično navzdol, b 45° navzdol (stran od O), c proti O; ročice in momenti.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-rocice
besedilo: »Moment je $F\,d$. Pri a je ročica cel $1{,}0\,\mathrm{m}$, pri b le $1{,}0 \cdot \sin 45^\circ \approx 0{,}71\,\mathrm{m}$, pri c je nosilka skozi $O$ in moment nič.« -/
theorem kviz_rocice (F : ℝ) (hF : 0 < F) : Roc (1, 0) (0, -F) 1 ∧ Roc (1, 0) (F * cos (st 45), -(F * sin (st 45))) (1 * sin (st 45)) ∧
    |1 * sin (st 45) - 0.71| < 0.005 ∧ (∃ t : ℝ, ((1, 0) : T) + t • ((-F, 0) : T) = 0) ∧ mom (1, 0) (-F, 0) = 0 := by
  have h2 := abs_lt.1 (kor 2 1.415 0.005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have s0 : 0 < √2 := by positivity
  have e1 : dol (0, -F) = F := dol_eq hF.le (by ring)
  have e2 : dol (F * cos (st 45), -(F * sin (st 45))) = F := dol_eq hF.le (by linear_combination F ^ 2 * sin_sq_add_cos_sq (st 45))
  refine ⟨(roc_iff (by simp [hF.ne'])).2 ?_, (roc_iff fun h => ?_).2 ?_, ?_, ⟨1 / F, by ext <;> simp [hF.ne']⟩, by simp [mom]⟩
  · rw [e1]; simp [mom, abs_of_pos hF, hF.ne']
  · have := congrArg Prod.fst h; simp [c45.1, hF.ne'] at this
  · rw [e2]; simp only [mom, c45.2, zero_mul, sub_zero, one_mul, abs_neg]; rw [abs_of_pos (by positivity)]; field_simp
  · rw [c45.2, abs_lt]; constructor <;> linarith [h2.1, h2.2]

example := kviz_rocice 5 (by norm_num)

/-- Napačen odgovor b: le navpična komponenta ima moment, moment je manjši kot pri a.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-b
besedilo: »le navpična komponenta ima ročico; ta je manjša od cele sile, zato je moment manjši.« -/
theorem kviz_b (F : ℝ) (hF : 0 < F) : mom (1, 0) (F * cos (st 45), 0) = 0 ∧ F * sin (st 45) < F ∧
    |mom (1, 0) (F * cos (st 45), -(F * sin (st 45)))| < |mom (1, 0) (0, -F)| := by
  have h2 := abs_lt.1 (kor 2 1.415 0.005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have h : F * sin (st 45) < F := by rw [c45.2]; nlinarith [h2.1, h2.2]
  have h0 : 0 < F * sin (st 45) := by rw [c45.2]; positivity
  refine ⟨by simp [mom], h, ?_⟩
  simp only [mom, one_mul, zero_mul, sub_zero, abs_neg]; rw [abs_of_pos h0, abs_of_pos hF]; exact h

example := kviz_b 5 (by norm_num)

/-- Biceps: utež 10 kg (teža ≈ 98) na 0,35, sila bicepsa F navzgor na 0,04; ravnotežje momentov glede na komolec.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-biceps
besedilo: »Moment teže je približno $98\,\mathrm{N}\cdot 0{,}35\,\mathrm{m} \approx 34\,\mathrm{N\,m}$; deljeno z ročico $0{,}04\,\mathrm{m}$ da približno $860\,\mathrm{N}$, torej reda velikosti $900\,\mathrm{N}$.« -/
theorem kviz_biceps (F : ℝ) : (Mo ⟨[((0.35, 0), (0, -98)), ((0.04, 0), (0, F))], [], []⟩ 0 = 0 ↔ F = 98 * 0.35 / 0.04) ∧
    |(98 : ℝ) * 0.35 - 34| < 0.5 ∧ |(98 : ℝ) * 0.35 / 0.04 - 860| < 5 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  razpis; rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Napačen odgovor 34: to je moment; pravi rezultat dobimo šele z deljenjem z 0,04 in je drugačen.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-34
besedilo: »To je moment teže v $\mathrm{N\,m}$, ne sila. Moment moraš deliti še z ročico mišice, $0{,}04\,\mathrm{m}$.« -/
theorem kviz_34 : |mom (0.35, 0) (0, -98)| = 34.3 ∧ |(34.3 : ℝ) - 34| < 0.5 ∧ (34.3 : ℝ) / 0.04 = 857.5 ∧ (34.3 : ℝ) / 0.04 ≠ 34.3 := by
  refine ⟨by norm_num [mom, abs_of_neg], by norm_num [abs_lt], by norm_num, by norm_num⟩

/-- Premik točke z O na P: momenta sil dvojice se spremenita za nasprotno enaka zneska.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-dvojica
besedilo: »Če točko premaknemo, se momenta obeh sil spremenita za nasprotno enaka zneska, ker sta sili nasprotno enaki. Ostane $\overrightarrow{BA}\times\vec{F}$ z velikostjo $F\,d$.« -/
theorem kviz_dvojica (A B F O P : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica (A - B) F d) :
    kr (A - P) F - kr (A - O) F = -(kr (B - P) (-F) - kr (B - O) (-F)) ∧ kr (A - P) F + kr (B - P) (-F) = kr (A - B) F ∧ ‖kr (A - B) F‖ = ‖F‖ * d := by
  refine ⟨?_, (dvojica A B F d hF hd P).2.1, by rw [kr_rocica _ F hF d hd, mul_comm]⟩
  simp only [map_neg, map_sub, LinearMap.sub_apply]; abel

example := kviz_dvojica (!₂[1, 0, 0]) 0 (!₂[0, 1, 0]) 0 (!₂[0, 0, 1]) _ (v_ne (by simp)) (rocica _ _ (v_ne (by simp)))

/-- Napačen odgovor: rezultanta dvojice je nič, moment pa ni, če je ročica d pozitivna.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-nic
besedilo: »Rezultanta je res nič, moment pa ni: znaša $F\,d$.« -/
theorem kviz_nic (A B F O : V) (d : ℝ) (hF : F ≠ 0) (hd : Rocica (A - B) F d) (h0 : 0 < d) :
    F + -F = 0 ∧ ‖kr (A - O) F + kr (B - O) (-F)‖ = ‖F‖ * d ∧ kr (A - O) F + kr (B - O) (-F) ≠ 0 := by
  obtain ⟨h1, -, h3⟩ := dvojica A B F d hF hd O
  refine ⟨h1, h3, fun h => ?_⟩
  rw [h, norm_zero] at h3
  have := mul_pos (norm_pos_iff.2 hF) h0
  linarith

example := kviz_nic (!₂[2, 0, 0]) 0 (!₂[0, 1, 0]) 0 _ (v_ne (by simp)) (rocica _ _ (v_ne (by simp))) (by
  rw [(rocica_sin _ _ (v_ne (by simp)) _).1 (rocica _ _ (v_ne (by simp))), show InnerProductGeometry.angle (!₂[2, 0, 0] - 0 : V) (!₂[0, 1, 0]) = π / 2 from
    InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _ |>.1 (by rw [sub_zero, v_inner]; norm_num), sin_pi_div_two, sub_zero,
    nrm 2 0 0 2 (by norm_num) (by norm_num)]; norm_num)

/-- Momentni ključ: pravokotna sila 150 na razdalji d (ročica d) ima moment 60.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-kljuc
besedilo: »Iz $M = F\,d$ je $d = 60\,\mathrm{N\,m}/150\,\mathrm{N} = 0{,}40\,\mathrm{m}$.« -/
theorem kviz_kljuc (d : ℝ) (hd : 0 ≤ d) : Roc (d, 0) (0, 150) d ∧ (mom (d, 0) (0, 150) = 60 ↔ d = 60 / 150) ∧ (60 : ℝ) / 150 = 0.40 := by
  refine ⟨(roc_iff (by simp)).2 ?_, ?_, by norm_num⟩
  · rw [show dol (0, 150) = 150 from dol_eq (by norm_num) (by norm_num), show mom (d, 0) (0, 150) = 150 * d by simp [mom]; ring,
      abs_of_nonneg (by positivity)]; field_simp
  · simp only [mom]; constructor <;> intro h <;> linarith

example := kviz_kljuc 0.4 (by norm_num)

/-- Napačna pot: 150/60 = 2,5 ni ročica; iz M = F d sledi d = M/F.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-kljuc-napaka
besedilo: »Silo si delil z momentom ($150/60$). Iz $M = F\,d$ je $d = M/F$.« -/
theorem kviz_kljuc_napaka (M F d : ℝ) (hF : 0 < F) : (M = F * d ↔ d = M / F) ∧ (150 : ℝ) / 60 = 2.5 ∧ (150 : ℝ) / 60 ≠ 60 / 150 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [eq_div_iff hF.ne']; constructor <;> intro h <;> linarith

example := kviz_kljuc_napaka 60 150 0.4 (by norm_num)

/-- Napačna pot: zmnožek 60 · 150 = 9000 ni ročica.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-kljuc-zmnozek
besedilo: »Silo in moment si pomnožil. Ročica je kvocient momenta in sile.« -/
theorem kviz_kljuc_zmnozek (M F d : ℝ) (hF : 0 < F) (h : M = F * d) : d = M / F ∧ (60 : ℝ) * 150 = 9000 ∧ (9000 : ℝ) ≠ 60 / 150 :=
  ⟨((kviz_kljuc_napaka M F d hF).1).1 h, by norm_num, by norm_num⟩

example := kviz_kljuc_zmnozek 60 150 0.4 (by norm_num) (by norm_num)

/-- Veter 1,5 na dolžini 8: enakovredna sila je 12 na sredini (4 od konca), v smeri obtežbe.
trditev: UNI-ULFKKT-NVARGRAD/sile-in-momenti#kviz-veter
besedilo: »Rezultanta je ploščina diagrama, $1{,}5 \cdot 8{,}0 = 12\,\mathrm{kN}$, in prijemlje v težišču pravokotnika, na sredini dolžine.« -/
theorem kviz_veter (F x : ℝ) : (Enak ⟨[], [], [enako 1.5 0 8]⟩ ⟨[((x, 0), (0, -F))], [], []⟩ ↔ F = 12 ∧ x = 8 / 2) ∧ (1.5 : ℝ) * 8 = 12 := by
  have := (enakomerna_trikotna 1.5 1 0 8 F x (by norm_num) (by norm_num) (by norm_num)).1
  rw [zero_add] at this
  refine ⟨this.trans ?_, by norm_num⟩
  norm_num
end Evklid.Lekcije.UNI_ULFKKT_NVARGRAD.SileInMomenti
