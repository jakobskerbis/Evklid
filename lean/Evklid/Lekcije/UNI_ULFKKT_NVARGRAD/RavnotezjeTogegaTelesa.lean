/-
vir: content/lessons/UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa.md
sha256: 07ff1b545ec5b3ff490c0c53b247a051e7e602e68ab24102e28252507b088ba9
Model: sile, dolžine in momenti so realna števila v enotah lekcije (kN ali N, m, kN m). Ravnina je ℝ × ℝ, `mom` = x F_y − y F_x (pozitivno v nasprotni smeri urnega
kazalca), prostor Fin 3 → ℝ z vektorskim produktom ⨯₃. Obremenitev `Obt` so sile s prijemališči, dvojice in porazdeljene obtežbe (integral); podpore so nadomeščene z
reakcijami iz tabele podpor (diagram prostega telesa). `Ravn`: ΣF = 0 in ΣM = 0 za neko točko. Da togo telo miruje natanko pri teh pogojih, je zakon mehanike (predpostavka).
Določenost: reakcija enotske velikosti je vektor (F_x, F_y, M) (`enot`), `Resi R w X` pomeni, da velikosti X uravnotežijo obtežbo w. »≈« so meje na zapisana mesta.
Ni v Leanu: izrek o mirovanju (vrstica 26, dinamika), tabela podpor (definicije), enote, začetka vrstic 268 (0,8 · 9,17 = 7,336) in 270 (√(7,33² + 2,5²) = 7,7446) in prvi del vrstice 299 (z zaokroženim 7,58
dobimo 22,74, ne 22,75; dokazano je z natančno reakcijo), vrstica 237 (dogovor o smeri na skici), prostorske podpore razen nog (340), stabilnost, zgodba, strokovna uporaba,
risba, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_NVARGRAD.RavnotezjeTogegaTelesa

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
/-- Pogoji ravnotežja v ravnini: vsota sil je nič in vsota momentov je nič za neko točko O. -/
def Ravn (S : Obt) : Prop := (Fx S = 0 ∧ Fy S = 0) ∧ ∃ O, Mo S O = 0

/-- pomozno -/
theorem enak_iff {S S' : Obt} (O : T) : Enak S S' ↔ Fx S = Fx S' ∧ Fy S = Fy S' ∧ Mo S O = Mo S' O := by
  refine ⟨fun h => ⟨h.1, h.2.1, h.2.2 O⟩, fun h => ⟨h.1, h.2.1, fun P => ?_⟩⟩
  rw [mo_premik S O P, mo_premik S' O P, h.1, h.2.1, h.2.2]
/-- pomozno -/
theorem mo_isti {S : Obt} (h1 : Fx S = 0) (h2 : Fy S = 0) (O P : T) : Mo S P = Mo S O := by
  rw [mo_premik S O P, h1, h2]; simp [mom]
/-- pomozno -/
theorem ravn_iff (S : Obt) (P : T) : Ravn S ↔ Fx S = 0 ∧ Fy S = 0 ∧ Mo S P = 0 := by
  constructor
  · rintro ⟨⟨h1, h2⟩, O, h3⟩; exact ⟨h1, h2, (mo_isti h1 h2 O P).trans h3⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, P, h3⟩

/-- Enakomerna obtežba g (sila na enoto parametra) vzdolž daljice r₀ + s v, a ≤ s ≤ b. -/
def premi (r₀ v g : T) (a b : ℝ) : Zvezna where
  lega := fun s => r₀ + s • v
  q := fun _ => g
  a := a
  b := b
  hl := by fun_prop
  hq := by fun_prop
/-- pomozno -/
theorem premi_fx (r₀ v g : T) (a b : ℝ) : zFx (premi r₀ v g a b) = (b - a) * g.1 := by simp [zFx, premi]
/-- pomozno -/
theorem premi_fy (r₀ v g : T) (a b : ℝ) : zFy (premi r₀ v g a b) = (b - a) * g.2 := by simp [zFy, premi]
/-- pomozno -/
theorem premi_mo (r₀ v g : T) (a b : ℝ) (P : T) : zMo (premi r₀ v g a b) P = (b - a) * mom (r₀ + ((a + b) / 2) • v - P) g := by
  have e : (fun s : ℝ => mom (r₀ + s • v - P) g) = fun s => mom (r₀ - P) g + mom v g * s := by
    funext s; simp only [mom, Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [zMo, premi]; simp only []
  rw [e, intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id]
  simp only [mom, Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- Razpis vsot za konkretno obremenitev. -/
macro "razpis" : tactic => `(tactic| simp only [Fx, Fy, Mo, mom, enako_fx, enako_fy, enako_mo, premi_fx, premi_fy, premi_mo, List.map_cons, List.map_nil, List.sum_cons,
  List.sum_nil, Prod.fst_zero, Prod.snd_zero, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul])

/-- pomozno -/
theorem kot45 (w d e : ℝ) (h1 : w < 1) (h : |arctan w * 180 / π - (d - 45)| < e) : |arctan ((w + 1) / (1 - w * 1)) * 180 / π - d| < e := by
  have p0 := pi_pos
  rw [← Real.arctan_add (by linarith : w * 1 < 1), Real.arctan_one,
    show (arctan w + π / 4) * 180 / π - d = arctan w * 180 / π - (d - 45) by field_simp; ring]
  exact h
/-- pomozno -/
theorem kotn (w d e : ℝ) (h : |arctan w * 180 / π - d| < e) : |arctan (-w) * 180 / π - -d| < e := by
  rw [Real.arctan_neg, show -arctan w * 180 / π - -d = -(arctan w * 180 / π - d) by ring, abs_neg]; exact h

/-! Prostor -/
/-- Prostor s kartezičnimi koordinatami. -/
abbrev V := Fin 3 → ℝ
open scoped Matrix
/-- Vsota momentov sil F i s prijemališči r i glede na točko P v prostoru. -/
def Mp {ι : Type} [Fintype ι] (r F : ι → V) (P : V) : V := ∑ i, (r i - P) ⨯₃ F i
/-- pomozno -/
theorem mp_premik {ι : Type} [Fintype ι] (r F : ι → V) (O P : V) : Mp r F P = Mp r F O - (P - O) ⨯₃ (∑ i, F i) := by
  have e : ∀ i, (r i - P) ⨯₃ F i = (r i - O) ⨯₃ F i - (P - O) ⨯₃ F i := fun i => by
    rw [← LinearMap.sub_apply, ← map_sub, sub_sub_sub_cancel_right]
  rw [Mp, Mp, Finset.sum_congr rfl fun i _ => e i, Finset.sum_sub_distrib, map_sum]

/-! Neznane reakcije -/
/-- Posplošena sila (F_x, F_y, moment glede na izhodišče) enotske reakcije v smeri e s prijemališčem P. -/
def enot (P e : T) : Fin 3 → ℝ := ![e.1, e.2, mom P e]
/-- Reakcije velikosti X i v smereh R i uravnotežijo obtežbo w (tri enačbe: F_x, F_y, M). -/
def Resi {n : ℕ} (R : Fin n → Fin 3 → ℝ) (w : Fin 3 → ℝ) (X : Fin n → ℝ) : Prop := ∑ i, X i • R i + w = 0
/-- pomozno -/
theorem resi_ne {n : ℕ} (R : Fin n → Fin 3 → ℝ) (hn : n < 3) : ∃ w, ∀ X, ¬ Resi R w X := by
  by_contra h
  push Not at h
  have : Function.Surjective (Fintype.linearCombination ℝ R) := fun v => by
    obtain ⟨X, hX⟩ := h (-v)
    refine ⟨X, ?_⟩
    rw [Fintype.linearCombination_apply]; rw [Resi, ← sub_eq_add_neg, sub_eq_zero] at hX; exact hX
  have := LinearMap.finrank_le_finrank_of_surjective this
  simp at this; omega
/-- pomozno -/
theorem resi_vec {n : ℕ} (R : Fin n → Fin 3 → ℝ) (hn : 3 < n) (w : Fin 3 → ℝ) (X : Fin n → ℝ) (hX : Resi R w X) : ∃ Y, Y ≠ X ∧ Resi R w Y := by
  have h : ¬ Function.Injective (Fintype.linearCombination ℝ R) := fun h => by
    have := LinearMap.finrank_le_finrank_of_injective h
    simp at this; omega
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff] at h
  push Not at h
  obtain ⟨K, hK, h0⟩ := h
  rw [LinearMap.mem_ker, Fintype.linearCombination_apply] at hK
  refine ⟨X + K, by simpa using h0, ?_⟩
  rw [Resi] at *
  simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib, hK, add_zero]; exact hX
/-- pomozno -/
theorem resi_ena (R : Fin 3 → Fin 3 → ℝ) (h : LinearIndependent ℝ R) (w : Fin 3 → ℝ) : ∃! X, Resi R w X := by
  have hi : Function.Injective (Fintype.linearCombination ℝ R) := linearIndependent_iff_injective_fintypeLinearCombination.1 h
  have hs : Function.Surjective (Fintype.linearCombination ℝ R) := LinearMap.surjective_of_injective hi
  obtain ⟨X, hX⟩ := hs (-w)
  rw [Fintype.linearCombination_apply] at hX
  refine ⟨X, by simp only [Resi]; rw [hX, neg_add_cancel], fun Y hY => hi ?_⟩
  rw [Fintype.linearCombination_apply, Fintype.linearCombination_apply, hX]
  simp only [Resi] at hY; exact eq_neg_of_add_eq_zero_left hY

/-! ## Pogoji ravnotežja -/

/-- Brv dolžine 5, človek s težo F stoji 1 od levega brega: pri dveh enakih reakcijah F/2 moment glede na sredino ni nič.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-polovica
besedilo: »sili bregov sta enaki, teža človeka pa je bližje levemu bregu, zato bi vsota momentov glede na sredino ne bila nič.« -/
theorem brv_polovica (F : ℝ) (hF : F ≠ 0) : Mo ⟨[((0, 0), (0, F / 2)), ((5, 0), (0, F / 2)), ((1, 0), (0, -F))], [], []⟩ (2.5, 0) ≠ 0 := by
  razpis; intro h; apply hF; linarith
example := brv_polovica 800 (by norm_num)

/-- Izrek v prostoru: vsota sil nič in vsota momentov nič za eno točko pomeni oboje za vsako točko.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#vsaka-tocka
besedilo: »za neko točko $O$. Če sta izpolnjena oba pogoja, je vsota momentov enaka nič glede na **vsako** točko.« -/
theorem vsaka_tocka {ι : Type} [Fintype ι] (r F : ι → V) :
    (∑ i, F i = 0 ∧ ∃ O, Mp r F O = 0) ↔ ∑ i, F i = 0 ∧ ∀ P, Mp r F P = 0 := by
  refine and_congr_right fun h => ⟨fun ⟨O, hO⟩ P => ?_, fun h => ⟨0, h 0⟩⟩
  rw [mp_premik r F O P, h, hO]; simp

/-- Dokaz: r_i in r_P sta krajevna vektorja od O; prvi člen je moment glede na O, drugi je nič, ker je vsota sil nič.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#vsaka-tocka-dokaz
besedilo: »Za točko $P$ je $\sum(\vec{r}_i - \vec{r}_P)\times\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i - \vec{r}_P\times\sum\vec{F}_i$. Prvi člen je moment glede na $O$, ki je nič, drugi pa vsebuje $\sum\vec{F}_i = 0$.« -/
theorem vsaka_tocka_dokaz {ι : Type} [Fintype ι] (r F : ι → V) (rP : V) :
    ∑ i, (r i - rP) ⨯₃ F i = ∑ i, r i ⨯₃ F i - rP ⨯₃ (∑ i, F i) ∧ (∑ i, F i = 0 → ∑ i, r i ⨯₃ F i = 0 → ∑ i, (r i - rP) ⨯₃ F i = 0) := by
  have e := mp_premik r F 0 rP
  simp only [Mp, sub_zero] at e
  exact ⟨e, fun h1 h2 => by rw [e, h1, h2]; simp⟩
example := (vsaka_tocka_dokaz (![![0, 0, 0], ![1, 0, 0]]) (![![1, 0, 0], ![-1, 0, 0]]) (![0, 1, 0])).2 (by simp [Fin.sum_univ_two])
  (by ext i; fin_cases i <;> simp [Fin.sum_univ_two, crossProduct])

/-- Tri skalarne enačbe za ravninski sistem; točka A je poljubna.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#tri-enacbe
besedilo: »$$\sum F_{ix} = 0, \qquad \sum F_{iy} = 0, \qquad \sum M_{A,i} = 0.$$« -/
theorem tri_enacbe (S : Obt) (A : T) : Ravn S ↔ Fx S = 0 ∧ Fy S = 0 ∧ Mo S A = 0 := ravn_iff S A

/-- Dve momentni in ena projekcijska enačba so za vsak sistem enakovredne ravnotežju natanko tedaj, ko imata A in B različni koordinati x (premica AB ni
pravokotna na os x).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-momentni
besedilo: »dve momentni in ena projekcijska enačba, $\sum M_A = 0$, $\sum M_B = 0$, $\sum F_x = 0$, če premica $AB$ **ni pravokotna** na os $x$;« -/
theorem dve_momentni (A B : T) : (∀ S : Obt, (Mo S A = 0 ∧ Mo S B = 0 ∧ Fx S = 0) ↔ Ravn S) ↔ A.1 ≠ B.1 := by
  constructor
  · intro h e
    have := (ravn_iff _ A).1 ((h ⟨[(A, (0, 1))], [], []⟩).1 ⟨by simp [Mo, mom], by simp [Mo, mom, e], by simp [Fx]⟩)
    simpa [Fy] using this.2.1
  · intro h S
    rw [ravn_iff S A]
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨h3, ?_, h1⟩
      rw [mo_premik S A B, h1, h3] at h2
      simp only [mom, Prod.fst_sub, mul_zero, sub_zero, zero_add] at h2
      exact (mul_eq_zero.1 h2).resolve_left (sub_ne_zero.2 h)
    · rintro ⟨h1, h2, h3⟩; exact ⟨h3, (mo_isti h1 h2 A B).trans h3, h1⟩

/-- Tri momentne enačbe so za vsak sistem enakovredne ravnotežju natanko tedaj, ko A, B, C niso na isti premici (AB × AC ≠ 0).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#tri-momentne
besedilo: »tri momentne enačbe, $\sum M_A = 0$, $\sum M_B = 0$, $\sum M_C = 0$, če točke $A$, $B$, $C$ **ne ležijo na isti premici**.« -/
theorem tri_momentne (A B C : T) : (∀ S : Obt, (Mo S A = 0 ∧ Mo S B = 0 ∧ Mo S C = 0) ↔ Ravn S) ↔ mom (B - A) (C - A) ≠ 0 := by
  constructor
  · intro h e
    obtain ⟨u, hu, h1, h2⟩ : ∃ u : T, u ≠ 0 ∧ mom (A - B) u = 0 ∧ mom (A - C) u = 0 := by
      by_cases hB : B - A = 0
      · by_cases hC : C - A = 0
        · refine ⟨(1, 0), by simp, ?_, ?_⟩
          · rw [← neg_sub, hB]; simp [mom]
          · rw [← neg_sub, hC]; simp [mom]
        · refine ⟨C - A, hC, ?_, ?_⟩
          · rw [← neg_sub, hB]; simp [mom]
          · simp only [mom, Prod.fst_sub, Prod.snd_sub]; ring
      · refine ⟨B - A, hB, ?_, ?_⟩
        · simp only [mom, Prod.fst_sub, Prod.snd_sub]; ring
        · simp only [mom, Prod.fst_sub, Prod.snd_sub] at e ⊢; linarith
    have := (ravn_iff _ A).1 ((h ⟨[(A, u)], [], []⟩).1 ⟨by simp [Mo, mom], by simpa [Mo] using h1, by simpa [Mo] using h2⟩)
    exact hu (Prod.ext (by simpa [Fx] using this.1) (by simpa [Fy] using this.2.1))
  · intro h S
    rw [ravn_iff S A]
    constructor
    · rintro ⟨h1, h2, h3⟩
      rw [mo_premik S A B, h1] at h2; rw [mo_premik S A C, h1] at h3
      simp only [mom, Prod.fst_sub, Prod.snd_sub, zero_add] at h h2 h3
      refine ⟨(mul_eq_zero.1 ?_).resolve_left h, (mul_eq_zero.1 ?_).resolve_left h, h1⟩
      · linear_combination (B.1 - A.1) * h3 - (C.1 - A.1) * h2
      · linear_combination (B.2 - A.2) * h3 - (C.2 - A.2) * h2
    · rintro ⟨h1, h2, h3⟩; exact ⟨h3, (mo_isti h1 h2 A B).trans h3, (mo_isti h1 h2 A C).trans h3⟩

/-- Pogoj ni odveč: pri AB pravokotno na x neničelna rezultanta na premici AB izpolni vse tri enačbe, ravnotežja pa ni.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#pogoj-ni-okras
besedilo: »Pogoja nista okras: če bi $AB$ bila pravokotna na $x$, bi rezultanta, ki leži na premici $AB$, izpolnila vse tri enačbe, ne da bi bila nič.« -/
theorem pogoj_ni_okras (A B : T) (R t : ℝ) (h : A.1 = B.1) (hR : R ≠ 0) :
    Mo ⟨[(A + t • (B - A), (0, R))], [], []⟩ A = 0 ∧ Mo ⟨[(A + t • (B - A), (0, R))], [], []⟩ B = 0 ∧ Fx ⟨[(A + t • (B - A), (0, R))], [], []⟩ = 0 ∧
      ¬ Ravn ⟨[(A + t • (B - A), (0, R))], [], []⟩ := by
  refine ⟨by simp [Mo, mom, h], by simp [Mo, mom, h], by simp [Fx], fun e => hR ?_⟩
  simpa [Fy] using e.1.2
example := pogoj_ni_okras (1, 0) (1, 3) 5 0.5 (by norm_num) (by norm_num)

/-- Če tri ravnotežne enačbe enolično določijo n neznanih reakcij (vsaj pri eni obtežbi w), je n ≤ 3.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#najvec-tri
besedilo: »Ker so enačbe v ravnini točno tri, iz njih lahko izračunamo največ tri neznane reakcije.« -/
theorem najvec_tri (n : ℕ) (R : Fin n → Fin 3 → ℝ) (w : Fin 3 → ℝ) (h : ∃! X, Resi R w X) : n ≤ 3 := by
  by_contra hn
  obtain ⟨X, hX, hu⟩ := h
  obtain ⟨Y, hY, h2⟩ := resi_vec R (by omega) w X hX
  exact hY (hu Y h2)

/-- pomozno -/
theorem li_prosto : LinearIndependent ℝ (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (1, 0) (0, 1)]) := by
  rw [Fintype.linearIndependent_iff]
  intro g h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [Fin.sum_univ_three, enot, mom] at h0 h1 h2
  intro i; fin_cases i
  · exact h0
  · simpa [h2] using h1
  · exact h2
example := najvec_tri 3 (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (1, 0) (0, 1)]) 0 (resi_ena _ li_prosto 0)

/-- Sile v A imajo glede na A moment nič; v momentni enačbi okoli A ostane od reakcij nosilca le B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#prva-enacba
besedilo: »Neznane sile v $A$ imajo nosilke skozi $A$, zato je njihov moment glede na $A$ nič; v enačbi ostane le reakcija v $B$.« -/
theorem prva_enacba (l Ax Ay B : ℝ) (b : List (T × T)) (m : List ℝ) (z : List Zvezna) :
    mom ((0, 0) - (0, 0)) (Ax, Ay) = 0 ∧ Mo ⟨((0, 0), (Ax, Ay)) :: ((l, 0), (0, B)) :: b, m, z⟩ (0, 0) = l * B + Mo ⟨b, m, z⟩ (0, 0) := by
  refine ⟨by simp [mom], ?_⟩
  simp [Mo, mom]; ring

/-- n < 3: obstaja obtežba, ki je reakcije ne morejo uravnotežiti (mogoče je le pri posebnih, npr. pri w = 0).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#mehanizem
besedilo: »$n < 3$: telo je **mehanizem** (labilno), ravnotežje je mogoče le pri posebnih obtežbah.« -/
theorem mehanizem (n : ℕ) (hn : n < 3) (R : Fin n → Fin 3 → ℝ) : (∃ w, ∀ X, ¬ Resi R w X) ∧ ∃ w X, Resi R w X :=
  ⟨resi_ne R hn, 0, 0, by simp [Resi]⟩
example := mehanizem 2 (by norm_num) (![enot (0, 0) (1, 0), enot (0, 0) (0, 1)])

/-- n = 3 in neodvisne (pravilno razporejene) reakcije: vsaka obtežba da natanko eno rešitev.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dolocen
besedilo: »$n = 3$ in podpore so pravilno razporejene: telo je **statično določeno**, reakcije dobimo iz treh enačb.« -/
theorem dolocen (R : Fin 3 → Fin 3 → ℝ) (h : LinearIndependent ℝ R) : ∀ w, ∃! X, Resi R w X := resi_ena R h
example := dolocen _ li_prosto

/-- n > 3: če rešitev obstaja, ni edina; če podpore preprečijo vse premike (reakcije napenjajo prostor (F_x, F_y, M)), rešitev obstaja pri vsaki obtežbi.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nedolocen
besedilo: »$n > 3$ (in podpore preprečijo vse premike): telo je **statično nedoločeno**; enačbe ravnotežja niso dovolj, potrebujemo še deformacije (pri trdnosti).« -/
theorem nedolocen (n : ℕ) (hn : 3 < n) (R : Fin n → Fin 3 → ℝ) : (∀ w X, Resi R w X → ∃ Y, Y ≠ X ∧ Resi R w Y) ∧
    (Submodule.span ℝ (Set.range R) = ⊤ → ∀ w, ∃ X, Resi R w X) := by
  refine ⟨fun w X hX => resi_vec R hn w X hX, fun h w => ?_⟩
  obtain ⟨X, hX⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).1 (h ▸ Submodule.mem_top : -w ∈ Submodule.span ℝ (Set.range R))
  exact ⟨X, by rw [Resi, hX, neg_add_cancel]⟩
example := (nedolocen 4 (by norm_num) (fun _ => enot (0, 0) (1, 0))).1 0 0 (by simp [Resi])

/-- Nosilke treh reakcij skozi isto točko Q ali vse tri vzporedne smeri u: moment (zasuk okoli Q) oziroma sila pravokotno na u ostane neuravnotežena.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#labilno
besedilo: »Če se nosilke treh reakcij sekajo v isti točki ali so vse tri vzporedne, je telo **geometrijsko labilno**: zasuk okoli presečišča (ali premik pravokotno na vzporedne nosilke) ne povzroči nobene reakcije.« -/
theorem labilno (P e : Fin 3 → T) (X : Fin 3 → ℝ) :
    (∀ Q : T, (∀ i, mom (P i - Q) (e i) = 0) → ¬ Resi (fun i => enot (P i) (e i)) (![0, 0, 1]) X) ∧
      ∀ u : T, u ≠ 0 → (∀ i, ∃ k : ℝ, e i = k • u) → ¬ Resi (fun i => enot (P i) (e i)) (![-u.2, u.1, 0]) X := by
  constructor
  · intro Q hQ h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    have a := hQ 0; have b := hQ 1; have c := hQ 2
    simp [Fin.sum_univ_three, enot, mom] at h0 h1 h2 a b c
    have : (1 : ℝ) = 0 := by linear_combination h2 - Q.1 * h1 + Q.2 * h0 - X 0 * a - X 1 * b - X 2 * c
    exact one_ne_zero this
  · intro u hu hk h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    obtain ⟨a, ha⟩ := hk 0; obtain ⟨b, hb⟩ := hk 1; obtain ⟨c, hc⟩ := hk 2
    simp [Fin.sum_univ_three, enot, mom, ha, hb, hc] at h0 h1
    have h3 : u.1 ^ 2 + u.2 ^ 2 = 0 := by linear_combination u.1 * h1 - u.2 * h0
    have := dol_poz hu
    rw [dol, h3, Real.sqrt_zero] at this
    exact lt_irrefl _ this
example := (labilno (![(0, 0), (1, 0), (2, 0)]) (fun _ => (0, 1)) 0).2 (0, 1) (by simp) (fun _ => ⟨1, by simp⟩)
example := (labilno (fun _ => (0, 0)) (![(1, 0), (0, 1), (1, 1)]) 0).1 (0, 0) (fun _ => by simp [mom])

/-! ## Prostoležeči nosilec in konzola -/

/-- Prostoležeči nosilec: členek A v (0, 0), pomična podpora B v (l, 0), navpična sila F navzdol na razdalji a od A. -/
def prosto (l a F Ax Ay B : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((l, 0), (0, B)), ((a, 0), (0, -F))], [], []⟩
/-- pomozno -/
theorem prosto_iff {l : ℝ} (hl : 0 < l) (a F Ax Ay B : ℝ) : Ravn (prosto l a F Ax Ay B) ↔ Ax = 0 ∧ Ay = F * (l - a) / l ∧ B = F * a / l := by
  rw [ravn_iff _ 0, prosto]; razpis
  rw [eq_div_iff hl.ne', eq_div_iff hl.ne']
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨by linarith, ?_, by linarith⟩
    have : Ay = F - B := by linarith
    rw [this]; linear_combination -h3
  · rintro ⟨h1, h2, h3⟩
    refine ⟨by linarith, ?_, by linarith⟩
    have : (Ay + B - F) * l = 0 := by linear_combination h2 + h3
    linarith [(mul_eq_zero.1 this).resolve_right hl.ne']

/-- Reakcije A_x, A_y in B so pri podpori A v 0 in B v l za vsako obtežbo w enolično določene.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#prosto-reakcije
besedilo: »**Prostoležeči nosilec** je raven nosilec z nepomično členkasto podporo $A$ na enem koncu in pomično podporo $B$ na drugem; reakcije so $A_x$, $A_y$ in $B$.« -/
theorem prosto_reakcije (l : ℝ) (hl : 0 < l) (w : Fin 3 → ℝ) : ∃! X, Resi (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (l, 0) (0, 1)]) w X := by
  refine resi_ena _ ?_ w
  rw [Fintype.linearIndependent_iff]
  intro g h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [Fin.sum_univ_three, enot, mom, hl.ne'] at h0 h1 h2
  intro i; fin_cases i
  · exact h0
  · simpa [h2] using h1
  · exact h2
example := prosto_reakcije 5 (by norm_num) 0

/-- Izpeljava: posamezne enačbe za prostoležeči nosilec, b = l − a.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#prosto-izpeljava
besedilo: »Iz $\sum F_x = 0$ je $A_x = 0$. Momentna enačba glede na $A$ (pozitivno v nasprotni smeri urnega kazalca): $B\,l - F\,a = 0$. Momentna enačba glede na $B$: $-A_y\,l + F\,b = 0$.« -/
theorem prosto_izpeljava (l a b F Ax Ay B : ℝ) (hb : b = l - a) : (Fx (prosto l a F Ax Ay B) = 0 ↔ Ax = 0) ∧
    Mo (prosto l a F Ax Ay B) (0, 0) = B * l - F * a ∧ Mo (prosto l a F Ax Ay B) (l, 0) = -Ay * l + F * b := by
  subst hb; rw [prosto]; razpis; refine ⟨by constructor <;> intro h <;> linarith, by ring, by ring⟩
example := prosto_izpeljava 5 2 3 3 0 1.8 1.2 (by norm_num)

/-- Reakciji prostoležečega nosilca: ravnotežje velja natanko pri teh vrednostih.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#prosto-obrazca
besedilo: »$$A_y = \frac{F\,b}{l}, \qquad B = \frac{F\,a}{l}.$$« -/
theorem prosto_obrazca (l a b F Ax Ay B : ℝ) (hl : 0 < l) (hb : b = l - a) :
    Ravn (prosto l a F Ax Ay B) ↔ Ax = 0 ∧ Ay = F * b / l ∧ B = F * a / l := by rw [hb]; exact prosto_iff hl a F Ax Ay B
example := prosto_obrazca 5 2 3 3 0 1.8 1.2 (by norm_num) (by norm_num)

/-- Preizkus vsote reakcij.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#prosto-preizkus
besedilo: »Preizkus: $A_y + B = F(a + b)/l = F$, kar mora veljati po $\sum F_y = 0$.« -/
theorem prosto_preizkus (l a b F Ax Ay B : ℝ) (hl : 0 < l) (hb : b = l - a) (h : Ravn (prosto l a F Ax Ay B)) :
    Ay + B = F * (a + b) / l ∧ F * (a + b) / l = F := by
  obtain ⟨-, h1, h2⟩ := (prosto_obrazca l a b F Ax Ay B hl hb).1 h
  refine ⟨by rw [h1, h2]; ring, by rw [hb]; field_simp; ring⟩
example := prosto_preizkus 5 2 3 3 0 1.8 1.2 (by norm_num) (by norm_num) ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Podpora bliže bremenu nosi več; polovico nosita natanko pri bremenu na sredini (ena sila; za več bremen glej `napaka_polovica`).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#blizja-podpora
besedilo: »Podpora bližje bremenu nosi več, kar je ravno nasprotno od »vsak pol«. Polovico nosi vsaka le, če gre rezultanta bremen skozi sredino razpona (pri enem bremenu: če je breme na sredini)« -/
theorem blizja_podpora (l a F Ax Ay B : ℝ) (hl : 0 < l) (hF : 0 < F) (h : Ravn (prosto l a F Ax Ay B)) :
    (B < Ay ↔ a < l - a) ∧ (Ay = F / 2 ∧ B = F / 2 ↔ a = l / 2) := by
  obtain ⟨-, h1, h2⟩ := (prosto_iff hl a F Ax Ay B).1 h
  rw [h1, h2]
  constructor
  · rw [div_lt_div_iff_of_pos_right hl, mul_lt_mul_iff_right₀ hF]
  · rw [div_eq_div_iff hl.ne' two_ne_zero, div_eq_div_iff hl.ne' two_ne_zero]
    constructor
    · rintro ⟨-, h⟩; have : F * (2 * a - l) = 0 := by linarith
      linarith [(mul_eq_zero.1 this).resolve_left hF.ne']
    · rintro rfl; constructor <;> ring
example := blizja_podpora 5 2 3 0 1.8 1.2 (by norm_num) (by norm_num) ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Načelo superpozicije: reakcije za vsoto obtežb (sil navzdol s = (a, F)) so vsote reakcij posameznih obtežb.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#superpozicija
besedilo: »Za več bremen se reakcije seštejejo (**načelo superpozicije**, ker so enačbe linearne« -/
theorem superpozicija (l : ℝ) (hl : 0 < l) (s : List (ℝ × ℝ)) (Ax Ay B : ℝ) :
    Ravn ⟨((0, 0), (Ax, Ay)) :: ((l, 0), (0, B)) :: s.map (fun p => ((p.1, 0), (0, -p.2))), [], []⟩ ↔
      Ax = 0 ∧ Ay = (s.map fun p => p.2 * (l - p.1) / l).sum ∧ B = (s.map fun p => p.2 * p.1 / l).sum := by
  have e : ∀ s : List (ℝ × ℝ), ((s.map fun p : ℝ × ℝ => (((p.1, 0), (0, -p.2)) : T × T)).map fun s => s.2.1).sum = 0 ∧
      ((s.map fun p : ℝ × ℝ => (((p.1, 0), (0, -p.2)) : T × T)).map fun s => s.2.2).sum =
        -((s.map fun p => p.2 * (l - p.1) / l).sum + (s.map fun p => p.2 * p.1 / l).sum) ∧
      ((s.map fun p : ℝ × ℝ => (((p.1, 0), (0, -p.2)) : T × T)).map fun s => mom (s.1 - 0) s.2).sum = -(l * (s.map fun p => p.2 * p.1 / l).sum) := by
    intro s; induction s with
    | nil => simp
    | cons p s ih =>
      obtain ⟨h1, h2, h3⟩ := ih
      simp only [List.map_cons, List.sum_cons, h1, h2, h3]
      refine ⟨by ring, ?_, ?_⟩
      · field_simp; ring
      · simp only [mom, sub_zero]; field_simp; ring
  obtain ⟨h1, h2, h3⟩ := e s
  rw [ravn_iff _ 0]
  simp only [Fx, Fy, Mo, List.map_nil, List.sum_nil]
  rw [List.map_cons, List.map_cons, List.sum_cons, List.sum_cons, h1, List.map_cons, List.map_cons, List.sum_cons, List.sum_cons, h2, List.map_cons, List.map_cons,
    List.sum_cons, List.sum_cons, h3]
  simp only [mom, sub_zero, zero_mul, zero_add, add_zero, mul_zero]
  generalize (s.map fun p => p.2 * p.1 / l).sum = Y
  generalize (s.map fun p => p.2 * (l - p.1) / l).sum = X
  constructor
  · rintro ⟨h1, h2, h3⟩
    have : l * (B - Y) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left hl.ne'
    exact ⟨h1, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; exact ⟨rfl, by ring, by ring⟩
example := superpozicija 8 (by norm_num) [(2, 12), (6, 6)] 0 10.5 7.5

/-- Konzola: togo vpetje v (0, 0) (sili in moment M_A), navpična sila F navzdol na razdalji a. -/
def konzola (a F Ax Ay MA : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((a, 0), (0, -F))], [MA], []⟩
/-- Reakcije konzole.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#konzola
besedilo: »$$A_x = 0, \qquad A_y = F, \qquad M_A = F\,a.$$« -/
theorem konzola_iff (a F Ax Ay MA : ℝ) : Ravn (konzola a F Ax Ay MA) ↔ Ax = 0 ∧ Ay = F ∧ MA = F * a := by
  rw [ravn_iff _ 0, konzola]; razpis
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩

/-- Pri dvakratni ročici 2a se moment vpetja podvoji, navpična reakcija ostane enaka.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#konzola-dvakrat
besedilo: »Ista sila na dvakrat daljši roki pomeni dvakrat večji moment vpetja, navpična reakcija pa ostane enaka.« -/
theorem konzola_dvakrat (a F Ax Ay M Ax' Ay' M' : ℝ) (h : Ravn (konzola a F Ax Ay M)) (h' : Ravn (konzola (2 * a) F Ax' Ay' M')) :
    M' = 2 * M ∧ Ay' = Ay := by
  obtain ⟨-, h1, h2⟩ := (konzola_iff _ _ _ _ _).1 h
  obtain ⟨-, h3, h4⟩ := (konzola_iff _ _ _ _ _).1 h'
  exact ⟨by rw [h2, h4]; ring, by rw [h1, h3]⟩
example := konzola_dvakrat 1 3 0 3 3 0 3 6 ((konzola_iff _ _ _ _ _).2 (by norm_num)) ((konzola_iff _ _ _ _ _).2 (by norm_num))

/-- Konzola, podprta le s členkom (dve reakciji, brez momenta), ni v ravnotežju pri nobenih reakcijah.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#le-clenek
besedilo: »Ne. Členek ima le dve reakciji in ne more dati momenta. Teža ima glede na členek moment, ki ga nič ne uravnoteži, zato se konzola zasuče navzdol: je mehanizem ($n = 2 < 3$).« -/
theorem le_clenek (a F : ℝ) (ha : 0 < a) (hF : 0 < F) : (∀ Ax Ay, ¬ Ravn ⟨[((0, 0), (Ax, Ay)), ((a, 0), (0, -F))], [], []⟩) ∧ 2 < 3 := by
  refine ⟨fun Ax Ay h => ?_, by norm_num⟩
  have := ((ravn_iff _ 0).1 h).2.2
  simp [Mo, mom] at this
  rcases this with h | h <;> linarith
example := le_clenek 2 3 (by norm_num) (by norm_num)

/-! ## Primer 1 in 2 -/

/-- Brv: enačbe za l = 5, F = 3, a = 2, b = 3 (splošno zapisane s črkami).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-enacbe
besedilo: »$\sum M_A = 0$: $B\,l - F\,a = 0$; $\sum M_B = 0$: $-A_y\,l + F\,b = 0$; $\sum F_x = 0$« -/
theorem brv_enacbe (l a b F Ax Ay B : ℝ) (hb : b = l - a) : (Mo (prosto l a F Ax Ay B) (0, 0) = 0 ↔ B * l - F * a = 0) ∧
    (Mo (prosto l a F Ax Ay B) (l, 0) = 0 ↔ -Ay * l + F * b = 0) := by
  rw [(prosto_izpeljava l a b F Ax Ay B hb).2.1, (prosto_izpeljava l a b F Ax Ay B hb).2.2]; exact ⟨Iff.rfl, Iff.rfl⟩
example := brv_enacbe 5 2 3 3 0 1.8 1.2 (by norm_num)

/-- Brv, vodoravna reakcija.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-ax
besedilo: »Vodoravnih sil ni, zato je $A_x = 0$.« -/
theorem brv_ax (Ax Ay B : ℝ) (h : Ravn (prosto 5 2 3 Ax Ay B)) : Ax = 0 := ((prosto_iff (by norm_num) _ _ _ _ _).1 h).1
example := brv_ax 0 1.8 1.2 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Brv, momentna enačba okoli A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-b
besedilo: »Momentna enačba okoli $A$ vsebuje le neznanko $B$: $B = F\,a/l = 3{,}0 \cdot 2{,}0/5{,}0\,\mathrm{kN} = 1{,}2\,\mathrm{kN}$.« -/
theorem brv_b (Ax Ay B : ℝ) : (Mo (prosto 5 2 3 Ax Ay B) (0, 0) = 0 ↔ B = 3 * 2 / 5) ∧ (3 : ℝ) * 2 / 5 = 1.2 := by
  refine ⟨?_, by norm_num⟩
  rw [(prosto_izpeljava 5 2 3 3 Ax Ay B (by norm_num)).2.1]; constructor <;> intro h <;> linarith

/-- Brv, momentna enačba okoli B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-ay
besedilo: »Momentna enačba okoli $B$ vsebuje le $A_y$: $A_y = F\,b/l = 3{,}0 \cdot 3{,}0/5{,}0\,\mathrm{kN} = 1{,}8\,\mathrm{kN}$.« -/
theorem brv_ay (Ax Ay B : ℝ) : (Mo (prosto 5 2 3 Ax Ay B) (5, 0) = 0 ↔ Ay = 3 * 3 / 5) ∧ (3 : ℝ) * 3 / 5 = 1.8 := by
  refine ⟨?_, by norm_num⟩
  rw [(prosto_izpeljava 5 2 3 3 Ax Ay B (by norm_num)).2.2]; constructor <;> intro h <;> linarith

/-- Brv, preizkus.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-preizkus
besedilo: »Preizkus z vsoto navpičnih sil: $1{,}8 + 1{,}2 = 3{,}0\,\mathrm{kN}$. ✓« -/
theorem brv_preizkus : (1.8 : ℝ) + 1.2 = 3 ∧ Fy (prosto 5 2 3 0 1.8 1.2) = 0 := by rw [prosto]; razpis; norm_num

/-- Brv, odgovor.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#brv-odgovor
besedilo: »Odgovor: levi opornik nosi $1{,}8\,\mathrm{kN}$, desni $1{,}2\,\mathrm{kN}$. Bližji opornik nosi več, ne polovice.« -/
theorem brv_odgovor (Ax Ay B : ℝ) : (Ravn (prosto 5 2 3 Ax Ay B) ↔ Ax = 0 ∧ Ay = 1.8 ∧ B = 1.2) ∧ (1.2 : ℝ) < 3 / 2 ∧ (3 / 2 : ℝ) < 1.8 := by
  rw [prosto_iff (by norm_num)]; norm_num

/-- Jeklena roka: vpetje v (0, 0), merilnik 0,6 in vodoravna sila 0,2 na koncu, lastna teža 0,4 na dolžini 2,5. -/
noncomputable def roka (Ax Ay MA : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((2.5, 0), (0, -0.6)), ((2.5, 0), (0.2, 0))], [MA], [enako 0.4 0 2.5]⟩

/-- Splošno: lastna teža q na dolžini l je enakovredna sili q l na sredini; dvojica vijakov (zgoraj vleče k zidu, spodaj tišči od njega) z razmikom e
je enakovredna momentu velikosti M = |M_A| ≥ 0 natanko pri T e = |M|.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-formula
besedilo: »$F_q = q\,l$ pri $l/2$; $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_A = 0$; dvojica vijakov $T\,e = |M_A|$« -/
theorem roka_formula (q l e T' M : ℝ) (hM : 0 ≤ M) : Enak ⟨[], [], [enako q 0 l]⟩ ⟨[((l / 2, 0), (0, -(q * l)))], [], []⟩ ∧
    (Enak ⟨[((0, e), (-T', 0)), ((0, 0), (T', 0))], [], []⟩ ⟨[], [M], []⟩ ↔ T' * e = |M|) := by
  rw [abs_of_nonneg hM, enak_iff 0, enak_iff 0]
  constructor
  · razpis; refine ⟨by norm_num, by ring, by ring⟩
  · razpis
    constructor
    · rintro ⟨-, -, h⟩; norm_num at h; linarith
    · intro h; refine ⟨by norm_num, by norm_num, ?_⟩; norm_num; linarith
example := roka_formula 0.4 2.5 0.2 13.75 2.75 (by norm_num)

/-- Lastna teža roke.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-teza
besedilo: »Rezultanta lastne teže: $F_q = 0{,}40 \cdot 2{,}5\,\mathrm{kN} = 1{,}0\,\mathrm{kN}$ na sredini roke, $1{,}25\,\mathrm{m}$ od zidu.« -/
theorem roka_teza : Enak ⟨[], [], [enako 0.4 0 2.5]⟩ ⟨[((1.25, 0), (0, -1))], [], []⟩ ∧ (0.4 : ℝ) * 2.5 = 1 ∧ (2.5 : ℝ) / 2 = 1.25 := by
  have := (roka_formula 0.4 2.5 0 0 0 le_rfl).1
  norm_num at this ⊢; exact this

/-- Vodoravna reakcija roke.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-ax
besedilo: »Vodoravno: $A_x + 0{,}20\,\mathrm{kN} = 0$, torej $A_x = -0{,}20\,\mathrm{kN}$ (zid vleče roko k sebi).« -/
theorem roka_ax (Ax Ay MA : ℝ) : Fx (roka Ax Ay MA) = Ax + 0.20 ∧ (Ax + 0.20 = 0 ↔ Ax = -0.20) := by
  rw [roka]; razpis; refine ⟨by ring, ?_⟩; constructor <;> intro h <;> linarith

/-- Navpična reakcija roke.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-ay
besedilo: »Navpično: $A_y = 1{,}0 + 0{,}60 = 1{,}6\,\mathrm{kN}$.« -/
theorem roka_ay (Ax Ay MA : ℝ) : (Fy (roka Ax Ay MA) = 0 ↔ Ay = 1.0 + 0.60) ∧ (1.0 : ℝ) + 0.60 = 1.6 := by
  rw [roka]; razpis; refine ⟨?_, by norm_num⟩; constructor <;> intro h <;> linarith

/-- Momenti okoli A; sila H = 0,2 leži na osi in nima momenta.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-ma
besedilo: »Momenti okoli $A$ (sila $H$ leži na osi roke in nima momenta): $M_A - 1{,}0 \cdot 1{,}25 - 0{,}60 \cdot 2{,}5 = 0$, torej $M_A = 1{,}25 + 1{,}5 = 2{,}75\,\mathrm{kN\,m}$ v nasprotni smeri urnega kazalca (zid roko »dviga« nazaj).« -/
theorem roka_ma (Ax Ay MA : ℝ) : mom (2.5, 0) (0.2, 0) = 0 ∧ Mo (roka Ax Ay MA) (0, 0) = MA - 1.0 * 1.25 - 0.60 * 2.5 ∧
    (MA - 1.0 * 1.25 - 0.60 * 2.5 = 0 ↔ MA = 1.25 + 1.5) ∧ (1.25 : ℝ) + 1.5 = 2.75 := by
  rw [roka]; razpis; refine ⟨by norm_num, by norm_num; ring, ?_, by norm_num⟩; constructor <;> intro h <;> linarith

/-- Dvojica vijakov z razmikom 0,2: zgornja vrsta vleče roko k zidu s T, spodaj zid pritiska s T; moment vpetja 2,75.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-vijaki
besedilo: »Moment vpetja da dvojica vijakov: zgornja vrsta vleče, spodnji del plošče pritiska ob zid. $T = M_A/e = 2{,}75/0{,}20\,\mathrm{kN} = 13{,}75\,\mathrm{kN}$.« -/
theorem roka_vijaki (T' : ℝ) : (Enak ⟨[((0, 0.2), (-T', 0)), ((0, 0), (T', 0))], [], []⟩ ⟨[], [2.75], []⟩ ↔ T' = 2.75 / 0.20) ∧ (2.75 : ℝ) / 0.20 = 13.75 := by
  refine ⟨?_, by norm_num⟩
  rw [enak_iff 0]; razpis
  constructor
  · rintro ⟨-, -, h⟩; linarith
  · rintro rfl; norm_num

/-- Primerjava sile vijakov in navpične reakcije.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-primerjava
besedilo: »Primerjava: navpična reakcija je $1{,}6\,\mathrm{kN}$, natezna sila v zgornjih vijakih pa okoli $14\,\mathrm{kN}$ – skoraj devetkrat več.« -/
theorem roka_primerjava : |(13.75 : ℝ) - 14| < 0.5 ∧ (8.5 : ℝ) < 13.75 / 1.6 ∧ (13.75 : ℝ) / 1.6 < 9 := by norm_num [abs_lt]

/-- Odgovor za roko.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#roka-odgovor
besedilo: »$A_x = -0{,}20\,\mathrm{kN}$, $A_y = 1{,}6\,\mathrm{kN}$, $M_A = 2{,}75\,\mathrm{kN\,m}$; zgornja vrsta vijakov mora prenesti približno $14\,\mathrm{kN}$ natega.« -/
theorem roka_odgovor (Ax Ay MA : ℝ) : (Ravn (roka Ax Ay MA) ↔ Ax = -0.20 ∧ Ay = 1.6 ∧ MA = 2.75) ∧ |(2.75 : ℝ) / 0.20 - 14| < 0.5 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [ravn_iff _ (0, 0), (roka_ax Ax Ay MA).1, (roka_ax Ax Ay MA).2, (roka_ay Ax Ay MA).1, (roka_ma Ax Ay MA).2.1, (roka_ma Ax Ay MA).2.2.1]; norm_num

/-! ## Primer 3 in 4 -/

/-- Nosilec s previsom: A v 0, B v 6, C v 8; sila 4 pod 60° navzdol in v desno, dvojica −5, trikotna obtežba do 3 na [0, 6]. -/
noncomputable def previs (Ax Ay B : ℝ) : Obt :=
  ⟨[((0, 0), (Ax, Ay)), ((6, 0), (0, B)), ((8, 0), (4 * cos (st 60), -(4 * sin (st 60))))], [-5], [trik 3 6]⟩
/-- pomozno -/
theorem previs_r (Ax Ay B : ℝ) : Fx (previs Ax Ay B) = Ax + 2 ∧ Fy (previs Ax Ay B) = Ay + B - 2 * √3 - 9 ∧
    Mo (previs Ax Ay B) (0, 0) = 6 * B - 9 * 4 - 2 * √3 * 8 - 5 ∧ Mo (previs Ax Ay B) (6, 0) = -Ay * 6 + 9 * 2 - 2 * √3 * 2 - 5 := by
  rw [previs, c60, s60]; razpis
  rw [trik_fx, trik_fy _ _ (by norm_num), trik_mo _ _ (by norm_num), trik_mo _ _ (by norm_num)]
  refine ⟨by ring, by ring, by ring, by ring⟩
/-- pomozno -/
theorem previs_iff (Ax Ay B : ℝ) : Ravn (previs Ax Ay B) ↔ Ax = -2 ∧ Ay = 9 + 2 * √3 - (36 + 16 * √3 + 5) / 6 ∧ B = (36 + 16 * √3 + 5) / 6 := by
  obtain ⟨h1, h2, h3, -⟩ := previs_r Ax Ay B
  rw [ravn_iff _ (0, 0), h1, h2, h3]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩

/-- Splošno: trikotna obtežba do q₀ na dolžini l je enakovredna sili ½ q₀ l v 2l/3.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#trikotna
besedilo: »$F_q = \tfrac{1}{2}q_0\,l_{AB}$ pri $\tfrac{2}{3}l_{AB}$ od $A$« -/
theorem trikotna (q₀ l : ℝ) (hl : 0 < l) : Enak ⟨[], [], [trik q₀ l]⟩ ⟨[((2 / 3 * l, 0), (0, -(1 / 2 * q₀ * l)))], [], []⟩ := by
  rw [enak_iff 0]; razpis; rw [trik_fx, trik_fy _ _ hl.ne', trik_mo _ _ hl.ne']; refine ⟨by norm_num, by ring, ?_⟩
  simp only [Prod.fst_zero]; ring
example := trikotna 3 6 (by norm_num)

/-- Rezultanta trikotne obtežbe v primeru; lega 4 je tretjina razpona od B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-q
besedilo: »Trikotna obtežba: $F_q = \tfrac{1}{2} \cdot 3{,}0 \cdot 6{,}0\,\mathrm{kN} = 9{,}0\,\mathrm{kN}$, v težišču trikotnika pri $x = 4{,}0\,\mathrm{m}$ (tretjina razpona od večje ordinate pri $B$).« -/
theorem previs_q : Enak ⟨[], [], [trik 3 6]⟩ ⟨[((4, 0), (0, -9))], [], []⟩ ∧ (1 / 2 : ℝ) * 3 * 6 = 9 ∧ (6 : ℝ) - 4 = 6 / 3 := by
  have := trikotna 3 6 (by norm_num)
  norm_num at this ⊢; exact this

/-- Komponenti sile v C.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-c
besedilo: »Sila v $C$: $F_{Cx} = 4{,}0\cos 60^\circ\,\mathrm{kN} = 2{,}0\,\mathrm{kN}$, $F_{Cy} = -4{,}0\sin 60^\circ\,\mathrm{kN} \approx -3{,}464\,\mathrm{kN}$.« -/
theorem previs_c : 4 * cos (st 60) = 2 ∧ |-4 * sin (st 60) - -3.464| < 0.0005 ∧ dol (4 * cos (st 60), -4 * sin (st 60)) = 4 := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨by rw [c60]; norm_num, by rw [s60, abs_lt]; constructor <;> linarith, dol_eq (by norm_num) ?_⟩
  linear_combination 16 * sin_sq_add_cos_sq (st 60)

/-- Momentna enačba okoli A; 3,464 je zaokrožena vrednost 2√3. Dvojica prispeva −5 glede na vsako točko P.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-ma
besedilo: »$\sum M_A = 0$ (dvojica šteje s svojim predznakom ne glede na lego): $6{,}0\,B - 9{,}0 \cdot 4{,}0 - 3{,}464 \cdot 8{,}0 - 5{,}0 = 0$.« -/
theorem previs_ma (Ax Ay B : ℝ) (P : T) : (Mo (previs Ax Ay B) (0, 0) = 0 ↔ 6 * B - 9 * 4 - 2 * √3 * 8 - 5 = 0) ∧ |2 * √3 - 3.464| < 0.0005 ∧
    Mo ⟨[], [-5], []⟩ P = -5 := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨by rw [(previs_r Ax Ay B).2.2.1], by rw [abs_lt]; constructor <;> linarith, by simp [Mo]⟩

/-- Reakcija B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-b
besedilo: »Od tod $B = (36 + 27{,}71 + 5{,}0)/6{,}0\,\mathrm{kN} \approx 11{,}45\,\mathrm{kN}$.« -/
theorem previs_b (Ax Ay B : ℝ) (h : Ravn (previs Ax Ay B)) : B = (36 + 16 * √3 + 5) / 6 ∧ |16 * √3 - 27.71| < 0.005 ∧ |B - 11.45| < 0.005 ∧
    |(36 + 27.71 + 5 : ℝ) / 6 - 11.45| < 0.005 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨-, -, e⟩ := (previs_iff Ax Ay B).1 h
  refine ⟨e, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem previs_ok : Ravn (previs (-2) (9 + 2 * √3 - (36 + 16 * √3 + 5) / 6) ((36 + 16 * √3 + 5) / 6)) := (previs_iff _ _ _).2 ⟨rfl, rfl, rfl⟩
example := previs_b _ _ _ previs_ok

/-- Reakcija A_y.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-ay
besedilo: »$\sum F_y = 0$: $A_y = 9{,}0 + 3{,}464 - 11{,}45 \approx 1{,}01\,\mathrm{kN}$.« -/
theorem previs_ay (Ax Ay B : ℝ) (h : Ravn (previs Ax Ay B)) : Ay = 9 + 2 * √3 - B ∧ |Ay - 1.01| < 0.005 ∧ |(9 + 3.464 - 11.45 : ℝ) - 1.01| < 0.005 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨-, e2, e⟩ := (previs_iff Ax Ay B).1 h
  refine ⟨by rw [e]; exact e2, ?_, by norm_num [abs_lt]⟩
  rw [e2, abs_lt]; constructor <;> linarith
example := previs_ay _ _ _ previs_ok

/-- Reakcija A_x.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-ax
besedilo: »$\sum F_x = 0$: $A_x + 2{,}0 = 0$, torej $A_x = -2{,}0\,\mathrm{kN}$ (deluje v levo).« -/
theorem previs_ax (Ax Ay B : ℝ) : (Fx (previs Ax Ay B) = 0 ↔ Ax + 2 = 0) ∧ (Ax + 2 = 0 ↔ Ax = -2) := by
  rw [(previs_r Ax Ay B).1]; refine ⟨Iff.rfl, ?_⟩; constructor <;> intro h <;> linarith

/-- Preizkus z momentom okoli B: točno in z zaokroženimi vrednostmi.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-preizkus
besedilo: »Preizkus z $\sum M_B = 0$: $-1{,}012 \cdot 6{,}0 + 9{,}0 \cdot 2{,}0 - 3{,}464 \cdot 2{,}0 - 5{,}0 \approx -6{,}07 + 18 - 6{,}93 - 5{,}0 = 0$. ✓« -/
theorem previs_preizkus (Ax Ay B : ℝ) (h : Ravn (previs Ax Ay B)) : Mo (previs Ax Ay B) (6, 0) = -Ay * 6 + 9 * 2 - 2 * √3 * 2 - 5 ∧ Mo (previs Ax Ay B) (6, 0) = 0 ∧
    (-1.012 * 6 + 9 * 2 - 3.464 * 2 - 5 : ℝ) = 0 ∧ |(-1.012 * 6 : ℝ) - -6.07| < 0.005 ∧ |(3.464 * 2 : ℝ) - 6.93| < 0.005 ∧ (-6.07 + 18 - 6.93 - 5 : ℝ) = 0 :=
  ⟨(previs_r Ax Ay B).2.2.2, ((ravn_iff _ _).1 h).2.2, by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num⟩
example := previs_preizkus _ _ _ previs_ok

/-- Odgovor; navpična obtežba je 9 + 2√3 ≈ 12,46.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#previs-odgovor
besedilo: »Odgovor: $A_x = -2{,}0\,\mathrm{kN}$, $A_y \approx 1{,}01\,\mathrm{kN}$, $B \approx 11{,}45\,\mathrm{kN}$. Previs s silo na koncu »dviga« levi del nosilca, zato je $A_y$ majhna, $B$ pa nosi skoraj vso navpično obtežbo ($11{,}45$ od skupaj $12{,}46\,\mathrm{kN}$).« -/
theorem previs_odgovor (Ax Ay B : ℝ) (h : Ravn (previs Ax Ay B)) : Ax = -2 ∧ |Ay - 1.01| < 0.005 ∧ |B - 11.45| < 0.005 ∧ Ay + B = 9 + 2 * √3 ∧
    |9 + 2 * √3 - 12.46| < 0.005 := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨((previs_iff Ax Ay B).1 h).1, (previs_ay _ _ _ h).2.1, (previs_b _ _ _ h).2.2.1, by linarith [(previs_ay _ _ _ h).1], ?_⟩
  rw [abs_lt]; constructor <;> linarith
example := previs_odgovor _ _ _ previs_ok

/-- Prostoležeči nosilec z enakomerno obtežbo q od A do l_q ≤ l. -/
noncomputable def sneg (l q lq Ax Ay B : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((l, 0), (0, B))], [], [enako q 0 lq]⟩
/-- Splošno: F_q = q l_q v x_q = l_q/2.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#sneg-formula
besedilo: »$F_q = q\,l_q$ v sredini odseka; $B = F_q\,x_q/l$; $A_y = F_q - B$« -/
theorem sneg_formula (l q lq Fq xq Ax Ay B : ℝ) (hl : 0 < l) (hF : Fq = q * lq) (hx : xq = lq / 2) :
    Ravn (sneg l q lq Ax Ay B) ↔ Ax = 0 ∧ B = Fq * xq / l ∧ Ay = Fq - B := by
  subst hF hx; rw [ravn_iff _ 0, sneg]; razpis; rw [eq_div_iff hl.ne']
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
example := sneg_formula 4 1.5 3 4.5 1.5 0 2.8125 1.6875 (by norm_num) (by norm_num) (by norm_num)

/-- Rezultanta snega.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#sneg-q
besedilo: »Rezultanta snega: $F_q = 1{,}5 \cdot 3{,}0\,\mathrm{kN} = 4{,}5\,\mathrm{kN}$, pri $x_q = 1{,}5\,\mathrm{m}$.« -/
theorem sneg_q : Enak ⟨[], [], [enako 1.5 0 3]⟩ ⟨[((1.5, 0), (0, -4.5))], [], []⟩ ∧ (1.5 : ℝ) * 3 = 4.5 := by
  rw [enak_iff 0]; razpis; norm_num

/-- Vodoravna reakcija.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#sneg-ax
besedilo: »Vodoravnih sil ni: $A_x = 0$.« -/
theorem sneg_ax (Ax Ay B : ℝ) (h : Ravn (sneg 4 1.5 3 Ax Ay B)) : Ax = 0 := ((sneg_formula 4 1.5 3 _ _ Ax Ay B (by norm_num) rfl rfl).1 h).1

/-- pomozno -/
theorem sneg_iff (Ax Ay B : ℝ) : Ravn (sneg 4 1.5 3 Ax Ay B) ↔ Ax = 0 ∧ B = 1.6875 ∧ Ay = 2.8125 := by
  rw [sneg_formula 4 1.5 3 4.5 1.5 Ax Ay B (by norm_num) (by norm_num) (by norm_num)]
  constructor
  · rintro ⟨h1, h2, h3⟩; rw [h2] at h3; norm_num at h2 h3 ⊢; exact ⟨h1, h2, h3⟩
  · rintro ⟨h1, h2, h3⟩; rw [h2, h3]; norm_num; exact h1
example := sneg_ax 0 2.8125 1.6875 ((sneg_iff _ _ _).2 (by norm_num))

/-- Odgovor za sneg; rezultanta (x = 1,5) je bliže A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#sneg-odgovor
besedilo: »$B\cdot 4{,}0 - 4{,}5 \cdot 1{,}5 = 0$, torej $B = 6{,}75/4{,}0\,\mathrm{kN} \approx 1{,}69\,\mathrm{kN}$; $A_y = 4{,}5 - 1{,}69 \approx 2{,}81\,\mathrm{kN}$. Več nosi $A$, ker je rezultanta snega bližje njej.« -/
theorem sneg_odgovor (Ax Ay B : ℝ) (h : Ravn (sneg 4 1.5 3 Ax Ay B)) : B * 4 - 4.5 * 1.5 = 0 ∧ B = 6.75 / 4 ∧ |B - 1.69| < 0.005 ∧ Ay = 4.5 - B ∧ |Ay - 2.81| < 0.005 ∧
    B < Ay ∧ (1.5 : ℝ) < 4 - 1.5 := by
  obtain ⟨-, rfl, rfl⟩ := (sneg_iff _ _ _).1 h; norm_num [abs_lt]
example := sneg_odgovor 0 2.8125 1.6875 ((sneg_iff _ _ _).2 (by norm_num))

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Reakciji prostoležečega nosilca sta enaki natanko tedaj, ko je moment vseh bremen (sil navzdol s = (a, F)) glede na sredino razpona nič, torej ko gre
rezultanta (če ni nič) skozi sredino; pri simetrični obtežbi (bremena t in njihove zrcalne slike) to velja.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#napaka-polovica
besedilo: »To velja le, če gre rezultanta obtežbe skozi sredino razpona, npr. pri simetrični obtežbi.« -/
theorem napaka_polovica (l : ℝ) (hl : 0 < l) (s : List (ℝ × ℝ)) (Ax Ay B : ℝ)
    (h : Ravn ⟨((0, 0), (Ax, Ay)) :: ((l, 0), (0, B)) :: s.map (fun p => ((p.1, 0), (0, -p.2))), [], []⟩) :
    (Ay = B ↔ (s.map fun p => p.2 * (p.1 - l / 2)).sum = 0) ∧
      ∀ t : List (ℝ × ℝ), s = t ++ t.map (fun p => (l - p.1, p.2)) → Ay = B := by
  obtain ⟨-, h1, h2⟩ := (superpozicija l hl s Ax Ay B).1 h
  have k : (s.map fun p => p.2 * (l - p.1) / l).sum - (s.map fun p => p.2 * p.1 / l).sum = -2 / l * (s.map fun p => p.2 * (p.1 - l / 2)).sum := by
    clear h h1 h2
    induction s with
    | nil => simp
    | cons p s ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [mul_add, ← ih]; field_simp; ring
  have m : Ay = B ↔ (s.map fun p => p.2 * (p.1 - l / 2)).sum = 0 := by
    rw [h1, h2, ← sub_eq_zero, k]
    constructor
    · intro h; exact (mul_eq_zero.1 h).resolve_left (by have := hl.ne'; field_simp; norm_num)
    · intro h; rw [h, mul_zero]
  refine ⟨m, ?_⟩
  rintro t rfl
  rw [m]; clear * -
  induction t with
  | nil => simp
  | cons p t ih =>
    simp only [List.map_append, List.sum_append, List.map_cons, List.sum_cons, List.cons_append] at ih ⊢
    linarith
example := (napaka_polovica 8 (by norm_num) [(2, 12), (6, 12)] 0 12 12 ((superpozicija 8 (by norm_num) _ _ _ _).2 (by norm_num))).2 [(2, 12)] (by norm_num)

/-- Konzola brez momenta vpetja: momentna enačba nima rešitve.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#napaka-vpetje
besedilo: »Brez njega momentna enačba nima rešitve« -/
theorem napaka_vpetje (a F : ℝ) (ha : 0 < a) (hF : 0 < F) : ¬ ∃ Ax Ay : ℝ, Mo (konzola a F Ax Ay 0) (0, 0) = 0 := by
  rintro ⟨Ax, Ay, h⟩
  have := mul_pos ha hF
  simp [Mo, konzola, mom] at h; rcases h with h | h <;> linarith
example := napaka_vpetje 2 3 (by norm_num) (by norm_num)

/-- Povzetek: tri enačbe v ravnini.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#povzetek-ravnotezje
besedilo: »Ravnotežje: $\sum\vec{F} = 0$ in $\sum\vec{M} = 0$; v ravnini tri enačbe, npr. $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_A = 0$.« -/
theorem povzetek_ravnotezje (S : Obt) (A : T) : Ravn S ↔ Fx S = 0 ∧ Fy S = 0 ∧ Mo S A = 0 := ravn_iff S A

/-- Povzetek določenosti: n < 3 (nekatere obtežbe neuravnotežene), n = 3 neodvisnih (natanko ena rešitev), n > 3 (rešitev ni edina;
pri podporah, ki preprečijo vse premike, tudi obstaja).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#povzetek-dolocen
besedilo: »Statično določeno: $n = 3$ pravilno razporejenih reakcij; $n < 3$ mehanizem, $n > 3$ (in podpore preprečijo vse premike) nedoločeno.« -/
theorem povzetek_dolocen (n : ℕ) (R : Fin n → Fin 3 → ℝ) : (n = 3 → LinearIndependent ℝ R → ∀ w, ∃! X, Resi R w X) ∧ (n < 3 → ∃ w, ∀ X, ¬ Resi R w X) ∧
    (3 < n → (∀ w X, Resi R w X → ∃ Y, Y ≠ X ∧ Resi R w Y) ∧ (Submodule.span ℝ (Set.range R) = ⊤ → ∀ w, ∃ X, Resi R w X)) := by
  refine ⟨?_, resi_ne R, fun h => nedolocen n h R⟩
  rintro rfl h; exact resi_ena R h
example := (povzetek_dolocen 3 _).1 rfl li_prosto
example := (povzetek_dolocen 2 (![enot (0, 0) (1, 0), enot (0, 0) (0, 1)])).2.1 (by norm_num)
example := ((povzetek_dolocen 4 (fun _ => enot (0, 0) (1, 0))).2.2 (by norm_num)).1 0 0 (by simp [Resi])

/-- Povzetek: prostoležeči nosilec, b = l − a.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#povzetek-prosto
besedilo: »Prostoležeči nosilec: $A_y = F\,b/l$, $B = F\,a/l$.« -/
theorem povzetek_prosto (l a b F Ax Ay B : ℝ) (hl : 0 < l) (hb : b = l - a) (h : Ravn (prosto l a F Ax Ay B)) : Ay = F * b / l ∧ B = F * a / l :=
  ((prosto_obrazca l a b F Ax Ay B hl hb).1 h).2
example := povzetek_prosto 5 2 3 3 0 1.8 1.2 (by norm_num) (by norm_num) ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Povzetek: konzola; pri F > 0 moment vpetja narašča z ročico a.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#povzetek-konzola
besedilo: »Konzola: $A_y = F$, $M_A = F\,a$; moment vpetja raste z ročico.« -/
theorem povzetek_konzola (F : ℝ) (hF : 0 < F) : (∀ a Ax Ay MA, Ravn (konzola a F Ax Ay MA) → Ay = F ∧ MA = F * a) ∧ StrictMono fun a : ℝ => F * a :=
  ⟨fun _ _ _ _ h => ((konzola_iff _ _ _ _ _).1 h).2, fun _ _ h => mul_lt_mul_of_pos_left h hF⟩
example := (povzetek_konzola 3 (by norm_num)).1 2 0 3 6 ((konzola_iff _ _ _ _ _).2 (by norm_num))

/-- Pri ničelni rezultanti je vsota momentov glede na vsaki dve točki enaka.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#neodvisnost
besedilo: »ob $\sum\vec{F} = 0$ vsota momentov neodvisna od izbire točke;« -/
theorem neodvisnost (S : Obt) (h1 : Fx S = 0) (h2 : Fy S = 0) (O P : T) : Mo S P = Mo S O := mo_isti h1 h2 O P
example := neodvisnost ⟨[], [5], []⟩ (by simp [Fx]) (by simp [Fy]) 0 (1, 2)

/-- Nadstrešek: članek A v (0, 0), vrv S od B(4, 0) proti C(0, 3), lastna teža 0,5 na dolžini 4, naprava 6 v 3. -/
noncomputable def nad (Ax Ay S : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((4, 0), S • (-4 / 5, 3 / 5)), ((3, 0), (0, -6))], [], [enako 0.5 0 4]⟩
/-- pomozno -/
theorem nad_r (Ax Ay S : ℝ) : Fx (nad Ax Ay S) = Ax - 0.8 * S ∧ Fy (nad Ax Ay S) = Ay + 0.6 * S - 2 - 6 ∧
    Mo (nad Ax Ay S) (0, 0) = 0.6 * S * 4 - 2 * 2 - 6 * 3 := by
  rw [nad]; razpis; norm_num; refine ⟨by ring, by ring, by ring⟩
/-- pomozno -/
theorem nad_iff (Ax Ay S : ℝ) : Ravn (nad Ax Ay S) ↔ Ax = 22 / 3 ∧ Ay = 5 / 2 ∧ S = 55 / 6 := by
  obtain ⟨h1, h2, h3⟩ := nad_r Ax Ay S
  rw [ravn_iff _ (0, 0), h1, h2, h3]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; rw [a, b, c]; norm_num
/-- pomozno -/
theorem nad_ok : Ravn (nad (22 / 3) (5 / 2) (55 / 6)) := (nad_iff _ _ _).2 ⟨rfl, rfl, rfl⟩

/-- Smer vrvi od B(4, 0) proti C(0, 3), dolžina 5; teža nosilca v sredini; tri neznanke so enolično določene.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-diagram
besedilo: »Diagram prostega telesa: v $A$ neznanki $A_x$, $A_y$; v $B$ sila vrvi $S$ v smeri od $B$ proti $C$, torej $(-4{,}0; 3{,}0)/5{,}0$; teža nosilca $0{,}50 \cdot 4{,}0 = 2{,}0\,\mathrm{kN}$ pri $2{,}0\,\mathrm{m}$, naprava $6{,}0\,\mathrm{kN}$ pri $3{,}0\,\mathrm{m}$. Neznanke so tri, telo je statično določeno.« -/
theorem nad_diagram : ((0, 3) : T) - (4, 0) = (-4, 3) ∧ dol (-4, 3) = 5 ∧ Enak ⟨[], [], [enako 0.5 0 4]⟩ ⟨[((2, 0), (0, -2))], [], []⟩ ∧ (0.5 : ℝ) * 4 = 2 ∧
    ∃! X : ℝ × ℝ × ℝ, Ravn (nad X.1 X.2.1 X.2.2) := by
  refine ⟨by ext <;> simp, dol_eq (by norm_num) (by norm_num), ?_, by norm_num, (22 / 3, 5 / 2, 55 / 6), nad_ok, fun X h => ?_⟩
  · rw [enak_iff 0]; razpis; norm_num
  · obtain ⟨a, b, c⟩ := (nad_iff _ _ _).1 h; exact Prod.ext a (Prod.ext b c)

/-- Momentna enačba okoli A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-moment
besedilo: »$\sum M_A = 0$: vodoravna komponenta vrvi leži na osi nosilca, zato ostane $0{,}6\,S \cdot 4{,}0 - 2{,}0 \cdot 2{,}0 - 6{,}0 \cdot 3{,}0 = 0$.« -/
theorem nad_moment (Ax Ay S : ℝ) : mom (4, 0) (S * (-4 / 5), 0) = 0 ∧ (Mo (nad Ax Ay S) (0, 0) = 0 ↔ 0.6 * S * 4 - 2 * 2 - 6 * 3 = 0) :=
  ⟨by simp [mom], by rw [(nad_r Ax Ay S).2.2]⟩

/-- Sila v vrvi.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-s
besedilo: »$2{,}4\,S = 22$, torej $S \approx 9{,}17\,\mathrm{kN}$.« -/
theorem nad_s (S : ℝ) : (0.6 * S * 4 - 2 * 2 - 6 * 3 = 0 ↔ 2.4 * S = 22) ∧ (2.4 * S = 22 → |S - 9.17| < 0.005) := by
  constructor
  · constructor <;> intro h <;> linarith
  · intro h; rw [abs_lt]; constructor <;> linarith
example := (nad_s (55 / 6)).2 (by norm_num)

/-- Vodoravna reakcija členka.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-ax
besedilo: »torej $A_x \approx 7{,}33\,\mathrm{kN}$ (zid nosilec potiska stran od sebe).« -/
theorem nad_ax (Ax Ay S : ℝ) (h : Ravn (nad Ax Ay S)) : Ax - 0.8 * S = 0 ∧ |Ax - 7.33| < 0.005 ∧ 0 < Ax := by
  obtain ⟨rfl, rfl, rfl⟩ := (nad_iff _ _ _).1 h; norm_num [abs_lt]
example := nad_ax _ _ _ nad_ok

/-- Navpična reakcija členka; 0,6 S je natanko 5,5.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-ay
besedilo: »$\sum F_y = 0$: $A_y + 0{,}6 \cdot 9{,}17 - 2{,}0 - 6{,}0 = 0$, torej $A_y = 8{,}0 - 5{,}5 = 2{,}5\,\mathrm{kN}$.« -/
theorem nad_ay (Ax Ay S : ℝ) (h : Ravn (nad Ax Ay S)) : Ay + 0.6 * S - 2 - 6 = 0 ∧ 0.6 * S = 5.5 ∧ Ay = 8 - 5.5 ∧ Ay = 2.5 := by
  obtain ⟨rfl, rfl, rfl⟩ := (nad_iff _ _ _).1 h; norm_num
example := nad_ay _ _ _ nad_ok

/-- Kot reakcije členka in njena velikost iz natančnih komponent (√(7,33² + 2,5²) = 7,7446 se zaokroži na 7,74, zato tega dela ne citiramo).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-velikost
besedilo: »kot nad vodoravnico $\arctan(2{,}5/7{,}33) \approx 18{,}8^\circ$.« -/
theorem nad_velikost (Ax Ay S : ℝ) (h : Ravn (nad Ax Ay S)) : |dol (Ax, Ay) - 7.75| < 0.005 ∧
    |arctan (2.5 / 7.33) * 180 / π - 18.8| < 0.05 ∧ |arctan (Ay / Ax) * 180 / π - 18.8| < 0.05 := by
  obtain ⟨rfl, rfl, rfl⟩ := (nad_iff _ _ _).1 h
  refine ⟨kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := nad_velikost _ _ _ nad_ok

/-- Odgovor: vrv nosi več kot vsa teža 2 + 6; njen naklon je arctan(3/4).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nad-odgovor
besedilo: »Odgovor: sila v vrvi je približno $9{,}17\,\mathrm{kN}$, reakcija v členku približno $7{,}75\,\mathrm{kN}$, usmerjena stran od zidu in $18{,}8^\circ$ navzgor. Vrv nosi več kot vsa teža skupaj ($8{,}0\,\mathrm{kN}$), ker je strma le $37^\circ$, členek pa zato prevzame veliko vodoravno silo.« -/
theorem nad_odgovor (Ax Ay S : ℝ) (h : Ravn (nad Ax Ay S)) : |S - 9.17| < 0.005 ∧ |dol (Ax, Ay) - 7.75| < 0.005 ∧ |arctan (Ay / Ax) * 180 / π - 18.8| < 0.05 ∧
    0 < Ax ∧ 0 < Ay ∧ (2 : ℝ) + 6 = 8 ∧ 8 < S ∧ |arctan (3 / 4) * 180 / π - 37| < 0.5 := by
  have k := nad_velikost _ _ _ h
  obtain ⟨rfl, rfl, rfl⟩ := (nad_iff _ _ _).1 h
  refine ⟨by norm_num [abs_lt], k.1, k.2.2, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  have := kot45 (-(1 / 7)) 37 0.5 (by norm_num) (by
    rw [show (37 : ℝ) - 45 = -8 by norm_num]
    exact kotn _ _ _ (kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)))
  rwa [show (-(1 / 7) + 1 : ℝ) / (1 - -(1 / 7) * 1) = 3 / 4 by norm_num] at this
example := nad_odgovor _ _ _ nad_ok

/-- Naloga 2, korak 1: pogoji za neko točko O.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-pogoji
besedilo: »Pogoji: $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_O = 0$ za neko točko $O$.« -/
theorem n2_pogoji (S : Obt) : Ravn S ↔ ∃ O : T, Fx S = 0 ∧ Fy S = 0 ∧ Mo S O = 0 :=
  ⟨fun h => ⟨0, (ravn_iff S 0).1 h⟩, fun ⟨O, h⟩ => (ravn_iff S O).2 h⟩

/-- Naloga 2, korak 2: r_i in r_P merjena od O.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-dokaz
besedilo: »Dokaz: $\sum\vec{M}_P = \sum(\vec{r}_i - \vec{r}_P)\times\vec{F}_i = \sum\vec{M}_O - \vec{r}_P\times\sum\vec{F}_i = 0 - 0 = 0$, kjer so $\vec{r}_i$ in $\vec{r}_P$ merjeni od $O$.« -/
theorem n2_dokaz {ι : Type} [Fintype ι] (r F : ι → V) (O P : V) (h1 : ∑ i, F i = 0) (h2 : Mp r F O = 0) :
    Mp r F P = ∑ i, ((r i - O) - (P - O)) ⨯₃ F i ∧ Mp r F P = Mp r F O - (P - O) ⨯₃ (∑ i, F i) ∧ Mp r F P = 0 := by
  have e := mp_premik r F O P
  refine ⟨Finset.sum_congr rfl fun i _ => by rw [sub_sub_sub_cancel_right], e, by rw [e, h1, h2]; simp⟩
example := n2_dokaz (![![0, 0, 0], ![1, 0, 0]]) (![![1, 0, 0], ![-1, 0, 0]]) 0 (![0, 1, 0]) (by simp [Fin.sum_univ_two])
  (by ext i; fin_cases i <;> simp [Mp, Fin.sum_univ_two, crossProduct])

/-- Naloga 2, korak 3: iz M_A = 0 sledi enakovrednost rezultanti v A (pri R = 0 je to ničelni sistem); iz M_B = 0 še, da B leži na njeni nosilki.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-druga-oblika
besedilo: »Druga oblika: iz $\sum M_A = 0$ sledi, da je sistem bodisi ničelni bodisi enakovreden rezultanti z nosilko skozi $A$ (dvojica bi imela moment). Iz $\sum M_B = 0$ mora nosilka iti tudi skozi $B$, torej leži na premici $AB$.« -/
theorem n2_druga_oblika (S : Obt) (A B : T) (hA : Mo S A = 0) (hB : Mo S B = 0) : Enak S ⟨[(A, (Fx S, Fy S))], [], []⟩ ∧
    (Fx S = 0 → Fy S = 0 → Enak S ⟨[], [], []⟩) ∧ ((Fx S, Fy S) ≠ (0 : T) → ∃ t : ℝ, B = A + t • (Fx S, Fy S)) := by
  refine ⟨(enak_iff A).2 ⟨by simp [Fx], by simp [Fy], by rw [hA]; simp [Mo, mom]⟩,
    fun h1 h2 => (enak_iff A).2 ⟨by rw [h1]; simp [Fx], by rw [h2]; simp [Fy], by rw [hA]; simp [Mo]⟩, fun hR => ?_⟩
  rw [mo_premik S A B, hA] at hB
  simp only [mom, Prod.fst_sub, Prod.snd_sub, zero_add] at hB
  have f0 := dol_poz hR
  have fs := dol_sq (Fx S, Fy S)
  generalize Fx S = a at *; generalize Fy S = b at *
  simp only [] at fs
  have k : a ^ 2 + b ^ 2 ≠ 0 := by rw [← fs]; positivity
  refine ⟨((B.1 - A.1) * a + (B.2 - A.2) * b) / (a ^ 2 + b ^ 2), ?_⟩
  ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_mk, smul_eq_mul] <;> rw [← sub_eq_iff_eq_add', div_mul_eq_mul_div, eq_div_iff k]
  · linear_combination (-b) * hB
  · linear_combination a * hB
example := n2_druga_oblika ⟨[((0, 0), (1, 0))], [], []⟩ (0, 0) (3, 0) (by simp [Mo, mom]) (by simp [Mo, mom])

/-- Naloga 2, korak 4: neničelna sila k(B − A) na premici AB ima komponento x natanko tedaj, ko AB ni pravokotna na os x; zato ΣF_x = 0 zahteva F_R = 0;
sicer sila v A izpolni vse tri enačbe.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-pravokotna
besedilo: »Če $AB$ ni pravokotna na os $x$, ima neničelna sila na tej premici komponento $x$, zato $\sum F_x = 0$ zahteva $F_R = 0$. Če pa je $AB$ pravokotna na $x$, sila na premici $AB$ nima komponente $x$ in bi izpolnila vse tri enačbe, ne da bi bila nič – ravnotežje ne bi bilo zagotovljeno.« -/
theorem n2_pravokotna (A B : T) (hAB : A ≠ B) : (A.1 ≠ B.1 → ∀ k : ℝ, (k • (B - A)).1 = 0 → k • (B - A) = 0) ∧
    (A.1 = B.1 → B - A ≠ 0 ∧ Mo ⟨[(A, B - A)], [], []⟩ A = 0 ∧ Mo ⟨[(A, B - A)], [], []⟩ B = 0 ∧ Fx ⟨[(A, B - A)], [], []⟩ = 0 ∧ ¬ Ravn ⟨[(A, B - A)], [], []⟩) := by
  constructor
  · intro h k hk
    simp only [Prod.smul_fst, Prod.fst_sub, smul_eq_mul] at hk
    rw [(mul_eq_zero.1 hk).resolve_right (sub_ne_zero.2 h.symm), zero_smul]
  · intro h
    have h0 : B - A ≠ 0 := sub_ne_zero.2 hAB.symm
    refine ⟨h0, by simp [Mo, mom], by simp [Mo, mom, h], by simp [Fx, h], fun e => h0 ?_⟩
    have := e.1.2; simp [Fy] at this
    exact Prod.ext (by simp [h]) (by simpa using this)
example := (n2_pravokotna (0, 0) (1, 0) (by simp)).1 (by simp) 0 (by simp)
example := (n2_pravokotna (0, 0) (0, 1) (by simp)).2 rfl

/-- Dva nepomična členka v 0 in l: štiri reakcije; pri rešitvi X so vse rešitve X + t (1, 0, −1, 0), torej ostane neznan natanko vodoravni par.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-dva-clenka
besedilo: »(a) Dve nepomični členkasti podpori dasta $n = 4 > 3$ reakcije: nosilec je enkrat statično nedoločen (vodoravnih reakcij ne ločimo brez deformacij).« -/
theorem n2_dva_clenka (l : ℝ) (hl : 0 < l) (w : Fin 3 → ℝ) (X Y : Fin 4 → ℝ)
    (hX : Resi (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (l, 0) (1, 0), enot (l, 0) (0, 1)]) w X) : 4 > 3 ∧
    (Resi (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (l, 0) (1, 0), enot (l, 0) (0, 1)]) w Y ↔ ∃ t : ℝ, Y = X + t • ![1, 0, -1, 0]) := by
  refine ⟨by norm_num, ?_⟩
  have e : ∀ X : Fin 4 → ℝ, Resi (![enot (0, 0) (1, 0), enot (0, 0) (0, 1), enot (l, 0) (1, 0), enot (l, 0) (0, 1)]) w X ↔
      X 0 + X 2 + w 0 = 0 ∧ X 1 + X 3 + w 1 = 0 ∧ X 3 * l + w 2 = 0 := fun X => by
    rw [Resi, funext_iff, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ]
    simp [Fin.sum_univ_four, enot, mom]
  rw [e] at hX ⊢
  obtain ⟨h1, h2, h3⟩ := hX
  constructor
  · rintro ⟨g1, g2, g3⟩
    have k : l * (Y 3 - X 3) = 0 := by linarith
    have k := (mul_eq_zero.1 k).resolve_left hl.ne'
    refine ⟨Y 0 - X 0, ?_⟩
    ext i; fin_cases i <;> simp <;> linarith
  · rintro ⟨t, rfl⟩
    simp
    exact ⟨by linarith, h2, h3⟩
example := n2_dva_clenka 1 (by norm_num) 0 0 0 (by simp [Resi])

/-- Tri pomične podpore na vodoravni podlagi (navpične reakcije v x₁, x₂, x₃): vodoravne obtežbe H ≠ 0 ne uravnotežijo nobene reakcije.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#n2-tri-pomicne
besedilo: »(b) Tri pomične podpore: $n = 3$, a vse reakcije so navpične in vzporedne. Nobena ne prepreči vodoravnega premika, zato je nosilec geometrijsko labilen, čeprav so reakcije tri.« -/
theorem n2_tri_pomicne (x : Fin 3 → ℝ) (H : ℝ) (hH : H ≠ 0) (X : Fin 3 → ℝ) : ¬ Resi (fun i => enot (x i, 0) (0, 1)) (![H, 0, 0]) X := by
  intro h; have := congrFun h 0; simp [enot] at this; exact hH this
example := n2_tri_pomicne (![0, 1, 2]) 3 (by norm_num) 0

/-- Stopniščna rama: A(0, 0), B(4, 3) (reakcija v −x), sila 3 v (3; 2,25), sneg 2 na tloris (x od 0 do 4), veter 0,5 na naris (y od 0 do 3), oba vzdolž AB. -/
noncomputable def rama (Ax Ay B : ℝ) : Obt :=
  ⟨[((0, 0), (Ax, Ay)), ((4, 3), (-B, 0)), ((3, 2.25), (0, -3))], [], [premi 0 (1, 3 / 4) (0, -2) 0 4, premi 0 (4 / 3, 1) (0.5, 0) 0 3]⟩
/-- pomozno -/
theorem rama_r (Ax Ay B : ℝ) : Fx (rama Ax Ay B) = Ax - B + 1.5 ∧ Fy (rama Ax Ay B) = Ay - 8 - 3 ∧ Mo (rama Ax Ay B) (0, 0) = 3 * B - 16 - 9 - 2.25 ∧
    Mo (rama Ax Ay B) (4, 3) = (-4 * Ay - -3 * Ax) + 16 + 3 + 2.25 := by
  rw [rama]; razpis; norm_num; refine ⟨by ring, by ring, by ring, by ring⟩
/-- pomozno -/
theorem rama_iff (Ax Ay B : ℝ) : Ravn (rama Ax Ay B) ↔ Ax = 91 / 12 ∧ Ay = 11 ∧ B = 109 / 12 := by
  obtain ⟨h1, h2, h3, -⟩ := rama_r Ax Ay B
  rw [ravn_iff _ (0, 0), h1, h2, h3]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; rw [a, b, c]; norm_num
/-- pomozno -/
theorem rama_ok : Ravn (rama (91 / 12) 11 (109 / 12)) := (rama_iff _ _ _).2 ⟨rfl, rfl, rfl⟩

/-- Rezultanti snega in vetra prijemljeta v sredini nosilca (2; 1,5).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-rezultanti
besedilo: »Rezultanti porazdeljenih obtežb: sneg $F_s = 2{,}0 \cdot 4 = 8{,}0\,\mathrm{kN}$ navzdol, veter $F_w = 0{,}50 \cdot 3 = 1{,}5\,\mathrm{kN}$ v $+x$. Obe sta enakomerni vzdolž nosilca, zato prijemljeta na njegovi sredini, v točki $(2; 1{,}5)$.« -/
theorem rama_rezultanti : Enak ⟨[], [], [premi 0 (1, 3 / 4) (0, -2) 0 4]⟩ ⟨[((2, 1.5), (0, -8))], [], []⟩ ∧ (2 : ℝ) * 4 = 8 ∧
    Enak ⟨[], [], [premi 0 (4 / 3, 1) (0.5, 0) 0 3]⟩ ⟨[((2, 1.5), (1.5, 0))], [], []⟩ ∧ (0.50 : ℝ) * 3 = 1.5 := by
  rw [enak_iff 0, enak_iff 0]; razpis; norm_num

/-- Posamezni momenti glede na A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-momenti
besedilo: »$\sum M_A = 0$ z $M = xF_y - yF_x$: reakcija $B$ v $(4; 3)$ da $-3 \cdot (-B) = 3B$; sneg $2 \cdot (-8{,}0) = -16$; sila $3 \cdot (-3{,}0) = -9{,}0$; veter $-1{,}5 \cdot 1{,}5 = -2{,}25$ (v $\mathrm{kN\,m}$).« -/
theorem rama_momenti (B : ℝ) : (∀ x y a b : ℝ, mom (x, y) (a, b) = x * b - y * a) ∧ mom (4, 3) (-B, 0) = 3 * B ∧ mom (2, 1.5) (0, -8) = -16 ∧
    mom (3, 2.25) (0, -3) = -9 ∧ mom (2, 1.5) (1.5, 0) = -2.25 := by
  refine ⟨fun _ _ _ _ => rfl, by simp [mom], ?_, ?_, ?_⟩ <;> norm_num [mom]

/-- Reakcija B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-b
besedilo: »$3B - 16 - 9{,}0 - 2{,}25 = 0$, torej $B = 27{,}25/3\,\mathrm{kN} \approx 9{,}08\,\mathrm{kN}$.« -/
theorem rama_b (Ax Ay B : ℝ) : (Mo (rama Ax Ay B) (0, 0) = 0 ↔ 3 * B - 16 - 9 - 2.25 = 0) ∧ (3 * B - 16 - 9 - 2.25 = 0 ↔ B = 27.25 / 3) ∧
    |(27.25 : ℝ) / 3 - 9.08| < 0.005 := by
  refine ⟨by rw [(rama_r Ax Ay B).2.2.1], ?_, by norm_num [abs_lt]⟩
  constructor <;> intro h <;> linarith

/-- Reakcija A_x.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-ax
besedilo: »$\sum F_x = 0$: $A_x - 9{,}08 + 1{,}5 = 0$, torej $A_x \approx 7{,}58\,\mathrm{kN}$ (v $+x$, proti steni).« -/
theorem rama_ax (Ax Ay B : ℝ) (h : Ravn (rama Ax Ay B)) : Ax - B + 1.5 = 0 ∧ |B - 9.08| < 0.005 ∧ |Ax - 7.58| < 0.005 ∧ (9.08 - 1.5 : ℝ) = 7.58 := by
  obtain ⟨rfl, rfl, rfl⟩ := (rama_iff _ _ _).1 h; norm_num [abs_lt]
example := rama_ax _ _ _ rama_ok

/-- Reakcija A_y.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-ay
besedilo: »$\sum F_y = 0$: $A_y - 8{,}0 - 3{,}0 = 0$, torej $A_y = 11{,}0\,\mathrm{kN}$.« -/
theorem rama_ay (Ax Ay B : ℝ) : (Fy (rama Ax Ay B) = 0 ↔ Ay - 8 - 3 = 0) ∧ (Ay - 8 - 3 = 0 ↔ Ay = 11) := by
  refine ⟨by rw [(rama_r Ax Ay B).2.1], ?_⟩; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem kot_rama (v : ℝ) (h1 : 1.45 ≤ v) (h2 : v ≤ 1.4515) : |arctan v * 180 / π - 55.4| < 0.05 := by
  have a := kot45 0.1836 55.4 0.05 (by norm_num) (kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have b := kot45 0.1842 55.4 0.05 (by norm_num) (kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  exact koti _ _ _ _ _ (le_trans (by norm_num) h1) (h2.trans (by norm_num)) a b

/-- Velikost in kot reakcije v A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-velikost
besedilo: »Velikost: $A = \sqrt{7{,}58^2 + 11{,}0^2}\,\mathrm{kN} \approx 13{,}36\,\mathrm{kN}$, kot nad vodoravnico $\arctan(11{,}0/7{,}58) \approx 55{,}4^\circ$.« -/
theorem rama_velikost (Ax Ay B : ℝ) (h : Ravn (rama Ax Ay B)) : |√(7.58 ^ 2 + 11.0 ^ 2) - 13.36| < 0.005 ∧ |dol (Ax, Ay) - 13.36| < 0.005 ∧
    |arctan (11.0 / 7.58) * 180 / π - 55.4| < 0.05 ∧ |arctan (Ay / Ax) * 180 / π - 55.4| < 0.05 := by
  obtain ⟨rfl, rfl, rfl⟩ := (rama_iff _ _ _).1 h
  exact ⟨kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    kot_rama _ (by norm_num) (by norm_num), kot_rama _ (by norm_num) (by norm_num)⟩
example := rama_velikost _ _ _ rama_ok

/-- Preizkus z momenti okoli B; prispevki posameznih sil.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-preizkus
besedilo: »sneg pri $(-2; -1{,}5)$ da $16$; sila pri $(-1; -0{,}75)$ da $3{,}0$; veter da $-(-1{,}5)(1{,}5) = 2{,}25$. Vsota: $-21{,}25 + 16 + 3{,}0 + 2{,}25 = 0$. ✓« -/
theorem rama_preizkus (Ax Ay B : ℝ) (h : Ravn (rama Ax Ay B)) : ((0, 0) : T) - (4, 3) = (-4, -3) ∧ mom (-4, -3) (Ax, Ay) = -44 + 22.75 ∧ (-44 + 22.75 : ℝ) = -21.25 ∧
    mom (-2, -1.5) (0, -8) = 16 ∧ mom (-1, -0.75) (0, -3) = 3 ∧ mom (-2, -1.5) (1.5, 0) = 2.25 ∧
    (-21.25 + 16 + 3 + 2.25 : ℝ) = 0 ∧ Mo (rama Ax Ay B) (4, 3) = 0 := by
  refine ⟨by simp, ?_, by norm_num, by norm_num [mom], by norm_num [mom], by norm_num [mom], by norm_num, ((ravn_iff _ _).1 h).2.2⟩
  obtain ⟨rfl, rfl, rfl⟩ := (rama_iff _ _ _).1 h; norm_num [mom]
example := rama_preizkus _ _ _ rama_ok

/-- Odgovor za ramo.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#rama-odgovor
besedilo: »$B \approx 9{,}08\,\mathrm{kN}$ (stena potiska ramo stran od sebe), $A_x \approx 7{,}58\,\mathrm{kN}$, $A_y = 11{,}0\,\mathrm{kN}$, $|A| \approx 13{,}4\,\mathrm{kN}$ pod $55{,}4^\circ$.« -/
theorem rama_odgovor (Ax Ay B : ℝ) (h : Ravn (rama Ax Ay B)) : |B - 9.08| < 0.005 ∧ |Ax - 7.58| < 0.005 ∧ Ay = 11 ∧ |dol (Ax, Ay) - 13.4| < 0.05 ∧
    |arctan (Ay / Ax) * 180 / π - 55.4| < 0.05 := by
  have k := rama_velikost _ _ _ h
  have a := abs_lt.1 k.2.1
  exact ⟨(rama_ax _ _ _ h).2.1, (rama_ax _ _ _ h).2.2.1, ((rama_iff _ _ _).1 h).2.1, by rw [abs_lt]; constructor <;> linarith [a.1, a.2], k.2.2.2⟩
example := rama_odgovor _ _ _ rama_ok

/-- Nosilec s poševno podlago v B: reakcija velikosti B kaže navzgor in v levo, 30° od navpičnice; sila 10 v 2, vodoravna sila 3 v B. -/
noncomputable def nagib (Ax Ay B : ℝ) : Obt :=
  ⟨[((0, 0), (Ax, Ay)), ((5, 0), (-(B * sin (st 30)), B * cos (st 30))), ((2, 0), (0, -10)), ((5, 0), (3, 0))], [], []⟩
/-- pomozno -/
theorem nagib_iff (Ax Ay B : ℝ) : Ravn (nagib Ax Ay B) ↔ Ax + 3 - B * sin (st 30) = 0 ∧ Ay = 6 ∧ B * cos (st 30) = 4 := by
  rw [ravn_iff _ 0, nagib]; razpis
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem nagib_b {Ax Ay B : ℝ} (h : Ravn (nagib Ax Ay B)) : 4.6188 < B ∧ B < 4.6189 ∧ Ax = B / 2 - 3 := by
  obtain ⟨h1, -, h3⟩ := (nagib_iff _ _ _).1 h
  obtain ⟨k1, k2⟩ := k3
  rw [c30] at h3; rw [s30] at h1
  have e : B = 8 / √3 := by rw [eq_div_iff (by positivity)]; linarith
  refine ⟨by rw [e, lt_div_iff₀ (by positivity)]; linarith, by rw [e, div_lt_iff₀ (by positivity)]; linarith, by linarith⟩
/-- pomozno -/
theorem nagib_ok : Ravn (nagib (8 / √3 / 2 - 3) 6 (8 / √3)) := by
  rw [nagib_iff, c30, s30]; have : (0 : ℝ) < √3 := by positivity
  refine ⟨by ring, rfl, by field_simp; norm_num⟩

/-- Momentna enačba: vodoravne sile na osi nosilca nimajo momenta.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nagib-by
besedilo: »$\sum M_A = 0$: vodoravne sile ležijo na osi nosilca, zato $B_y \cdot 5{,}0 - 10 \cdot 2{,}0 = 0$ in $B_y = 4{,}0\,\mathrm{kN}$.« -/
theorem nagib_by (Ax Ay B x f : ℝ) : mom (x, 0) (f, 0) = 0 ∧ (Mo (nagib Ax Ay B) (0, 0) = 0 ↔ B * cos (st 30) * 5 - 10 * 2 = 0) ∧
    (B * cos (st 30) * 5 - 10 * 2 = 0 ↔ B * cos (st 30) = 4) := by
  refine ⟨by simp [mom], ?_, by constructor <;> intro h <;> linarith⟩
  rw [nagib]; razpis; constructor <;> intro h <;> linarith

/-- Velikost reakcije B in njena vodoravna komponenta.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nagib-b
besedilo: »$B = B_y/\cos 30^\circ \approx 4{,}62\,\mathrm{kN}$, $B_x = -4{,}62\sin 30^\circ\,\mathrm{kN} \approx -2{,}31\,\mathrm{kN}$.« -/
theorem nagib_velikost (Ax Ay B : ℝ) (h : Ravn (nagib Ax Ay B)) : B = 4 / cos (st 30) ∧ |B - 4.62| < 0.005 ∧ |-(B * sin (st 30)) - -2.31| < 0.005 ∧
    -4.62 * sin (st 30) = -2.31 := by
  obtain ⟨h1, h2, -⟩ := nagib_b h
  have h3 := ((nagib_iff _ _ _).1 h).2.2
  refine ⟨by rw [eq_div_iff (by rw [c30]; positivity)]; exact h3, by rw [abs_lt]; constructor <;> linarith, ?_, by rw [s30]; norm_num⟩
  rw [s30, abs_lt]; constructor <;> linarith
example := nagib_velikost _ _ _ nagib_ok

/-- Navpična reakcija A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nagib-ay
besedilo: »$\sum F_y = 0$: $A_y = 10 - 4{,}0 = 6{,}0\,\mathrm{kN}$.« -/
theorem nagib_ay (Ax Ay B : ℝ) (h : Ravn (nagib Ax Ay B)) : Ay = 10 - B * cos (st 30) ∧ Ay = 10 - 4 ∧ Ay = 6 := by
  obtain ⟨-, h2, h3⟩ := (nagib_iff _ _ _).1 h; exact ⟨by linarith, by linarith, h2⟩
example := nagib_ay _ _ _ nagib_ok

/-- Vodoravna reakcija A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nagib-ax
besedilo: »$\sum F_x = 0$: $A_x + 3{,}0 - 2{,}31 = 0$, torej $A_x \approx -0{,}69\,\mathrm{kN}$ (v levo).« -/
theorem nagib_ax (Ax Ay B : ℝ) (h : Ravn (nagib Ax Ay B)) : Ax + 3 - B * sin (st 30) = 0 ∧ |Ax - -0.69| < 0.005 ∧ (-3 + 2.31 : ℝ) = -0.69 := by
  obtain ⟨h1, h2, h3⟩ := nagib_b h
  refine ⟨((nagib_iff _ _ _).1 h).1, by rw [abs_lt]; constructor <;> linarith, by norm_num⟩
example := nagib_ax _ _ _ nagib_ok

/-- Odgovor.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#nagib-odgovor
besedilo: »Odgovor: $A_x \approx -0{,}69\,\mathrm{kN}$, $A_y = 6{,}0\,\mathrm{kN}$, $B \approx 4{,}62\,\mathrm{kN}$ pod $30^\circ$ od navpičnice. Poševna podlaga v $B$ prevzame del vodoravne sile, zato $A_x$ ni enaka $-3{,}0\,\mathrm{kN}$.« -/
theorem nagib_odgovor (Ax Ay B : ℝ) (h : Ravn (nagib Ax Ay B)) : |Ax - -0.69| < 0.005 ∧ Ay = 6 ∧ |B - 4.62| < 0.005 ∧ Ax ≠ -3 := by
  obtain ⟨h1, h2, h3⟩ := nagib_b h
  exact ⟨(nagib_ax _ _ _ h).2.1, (nagib_ay _ _ _ h).2.2, (nagib_velikost _ _ _ h).2.1, by rw [h3]; intro e; linarith⟩
example := nagib_odgovor _ _ _ nagib_ok

/-! ## Korak za korakom, prostor, Preveri se -/

/-- Nosilec razpona 8 s silama f₁ v 2 in f₂ v 6. -/
def dve (f₁ f₂ Ax Ay B : ℝ) : Obt := ⟨[((0, 0), (Ax, Ay)), ((8, 0), (0, B)), ((2, 0), (0, -f₁)), ((6, 0), (0, -f₂))], [], []⟩
/-- pomozno -/
theorem dve_iff (f₁ f₂ Ax Ay B : ℝ) : Ravn (dve f₁ f₂ Ax Ay B) ↔ Ax = 0 ∧ Ay = (6 * f₁ + 2 * f₂) / 8 ∧ B = (2 * f₁ + 6 * f₂) / 8 := by
  rw [ravn_iff _ 0, dve]; razpis
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, by linarith, by linarith⟩

/-- Vodoravna enačba.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-ax
besedilo: »**Vodoravno:** ni vodoravnih sil, $A_x = 0$.« -/
theorem dve_ax (Ax Ay B : ℝ) : Fx (dve 12 6 Ax Ay B) = 0 ↔ Ax = 0 := by rw [dve]; razpis; norm_num

/-- Momenti okoli A.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-b
besedilo: »**Momenti okoli $A$:** $8{,}0\,B = 12 \cdot 2{,}0 + 6{,}0 \cdot 6{,}0 = 24 + 36 = 60$, torej $B = 7{,}5\,\mathrm{kN}$.« -/
theorem dve_b (Ax Ay B : ℝ) : (Mo (dve 12 6 Ax Ay B) (0, 0) = 0 ↔ 8 * B = 12 * 2 + 6 * 6) ∧ (12 : ℝ) * 2 + 6 * 6 = 24 + 36 ∧ (24 : ℝ) + 36 = 60 ∧
    (8 * B = 60 ↔ B = 7.5) := by
  refine ⟨?_, by norm_num, by norm_num, by constructor <;> intro h <;> linarith⟩
  rw [dve]; razpis; constructor <;> intro h <;> linarith

/-- Momenti okoli B.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-ay
besedilo: »**Momenti okoli $B$:** $8{,}0\,A_y = 12 \cdot 6{,}0 + 6{,}0 \cdot 2{,}0 = 72 + 12 = 84$, torej $A_y = 10{,}5\,\mathrm{kN}$.« -/
theorem dve_ay (Ax Ay B : ℝ) : (Mo (dve 12 6 Ax Ay B) (8, 0) = 0 ↔ 8 * Ay = 12 * 6 + 6 * 2) ∧ (12 : ℝ) * 6 + 6 * 2 = 72 + 12 ∧ (72 : ℝ) + 12 = 84 ∧
    (8 * Ay = 84 ↔ Ay = 10.5) := by
  refine ⟨?_, by norm_num, by norm_num, by constructor <;> intro h <;> linarith⟩
  rw [dve]; razpis; constructor <;> intro h <;> linarith

/-- Preizkus z vsoto navpičnih sil.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-preizkus
besedilo: »**Preizkus:** $10{,}5 + 7{,}5 = 18 = 12 + 6{,}0$. ✓« -/
theorem dve_preizkus : (10.5 : ℝ) + 7.5 = 18 ∧ (18 : ℝ) = 12 + 6 ∧ Fy (dve 12 6 0 10.5 7.5) = 0 := by rw [dve]; razpis; norm_num

/-- Superpozicija: posamezni sili in vsoti reakcij.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#dve-superpozicija
besedilo: »**Superpozicija:** sama sila $12\,\mathrm{kN}$ bi dala $A_y = 9{,}0\,\mathrm{kN}$, $B = 3{,}0\,\mathrm{kN}$; sama sila $6{,}0\,\mathrm{kN}$ pa $A_y = 1{,}5\,\mathrm{kN}$, $B = 4{,}5\,\mathrm{kN}$. Vsoti sta enaki kot zgoraj.« -/
theorem dve_superpozicija (Ax Ay B : ℝ) : (Ravn (dve 12 0 Ax Ay B) ↔ Ax = 0 ∧ Ay = 9 ∧ B = 3) ∧ (Ravn (dve 0 6 Ax Ay B) ↔ Ax = 0 ∧ Ay = 1.5 ∧ B = 4.5) ∧
    (Ravn (dve 12 6 Ax Ay B) ↔ Ax = 0 ∧ Ay = 9 + 1.5 ∧ B = 3 + 4.5) := by
  rw [dve_iff, dve_iff, dve_iff]; norm_num

/-- V prostoru sta vektorski enačbi natanko šest skalarnih (komponente x, y, z).
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#sest-enacb
besedilo: »$$\sum F_x = 0, \quad \sum F_y = 0, \quad \sum F_z = 0, \quad \sum M_x = 0, \quad \sum M_y = 0, \quad \sum M_z = 0.$$« -/
theorem sest_enacb {ι : Type} [Fintype ι] (r F : ι → V) (P : V) : (∑ i, F i = 0 ∧ Mp r F P = 0) ↔
    (∑ i, F i 0 = 0 ∧ ∑ i, F i 1 = 0 ∧ ∑ i, F i 2 = 0) ∧ Mp r F P 0 = 0 ∧ Mp r F P 1 = 0 ∧ Mp r F P 2 = 0 := by
  refine and_congr ?_ ?_ <;> rw [funext_iff, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ] <;> simp

/-- Navpična noga v točki P plošče: enačbe ΣF_z, ΣM_x, ΣM_y za enotsko silo navzgor. -/
def noga (P : T) : Fin 3 → ℝ := ![1, P.2, -P.1]
/-- Tri navpične noge, ki niso na isti premici: vsaka navpična obtežba w da natanko eno rešitev. Štiri noge v ogliščih pravokotnika (±a, ±b): ob rešitvi X so vse
rešitve X + t (1, −1, 1, −1), torej je en parameter nedoločen.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#noge
besedilo: »plošča na treh navpičnih nogah je pri navpični obtežbi določena (tri enačbe $\sum F_z$, $\sum M_x$, $\sum M_y$), miza s štirimi nogami pa je enkrat nedoločena« -/
theorem noge (A B C : T) (h : mom (B - A) (C - A) ≠ 0) (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (∀ w, ∃! X, Resi (![noga A, noga B, noga C]) w X) ∧
    ∀ (w : Fin 3 → ℝ) (X Y : Fin 4 → ℝ), Resi (![noga (a, b), noga (-a, b), noga (-a, -b), noga (a, -b)]) w X →
      (Resi (![noga (a, b), noga (-a, b), noga (-a, -b), noga (a, -b)]) w Y ↔ ∃ t : ℝ, Y = X + t • ![1, -1, 1, -1]) := by
  constructor
  · refine resi_ena _ ?_
    rw [Fintype.linearIndependent_iff]
    intro g hg
    have h0 := congrFun hg 0
    have h1 := congrFun hg 1
    have h2 := congrFun hg 2
    simp [Fin.sum_univ_three, noga] at h0 h1 h2
    simp only [mom, Prod.fst_sub, Prod.snd_sub] at h
    have k1 : g 1 = 0 := (mul_eq_zero.1 (show ((B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)) * g 1 = 0 by
      linear_combination (-(C.2 - A.2)) * h2 - (C.1 - A.1) * h1 + ((C.1 - A.1) * A.2 - (C.2 - A.2) * A.1) * h0)).resolve_left h
    have k2 : g 2 = 0 := (mul_eq_zero.1 (show ((B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)) * g 2 = 0 by
      linear_combination (B.2 - A.2) * h2 + (B.1 - A.1) * h1 + (-(B.1 - A.1) * A.2 + (B.2 - A.2) * A.1) * h0)).resolve_left h
    have k0 : g 0 = 0 := by rw [k1, k2] at h0; linarith
    intro i; fin_cases i
    · exact k0
    · exact k1
    · exact k2
  · intro w X Y
    have e : ∀ X : Fin 4 → ℝ, Resi (![noga (a, b), noga (-a, b), noga (-a, -b), noga (a, -b)]) w X ↔
        X 0 + X 1 + X 2 + X 3 + w 0 = 0 ∧ (X 0 + X 1 - X 2 - X 3) * b + w 1 = 0 ∧ (-X 0 + X 1 + X 2 - X 3) * a + w 2 = 0 := fun X => by
      rw [Resi, funext_iff, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ]
      simp [Fin.sum_univ_four, noga]
      refine fun _ => and_congr ?_ ?_ <;> constructor <;> intro h <;> linarith
    rw [e, e]
    rintro ⟨h1, h2, h3⟩
    constructor
    · rintro ⟨g1, g2, g3⟩
      have k2 := (mul_eq_zero.1 (show ((Y 0 + Y 1 - Y 2 - Y 3) - (X 0 + X 1 - X 2 - X 3)) * b = 0 by linarith)).resolve_right hb.ne'
      have k3 := (mul_eq_zero.1 (show ((-Y 0 + Y 1 + Y 2 - Y 3) - (-X 0 + X 1 + X 2 - X 3)) * a = 0 by linarith)).resolve_right ha.ne'
      refine ⟨Y 0 - X 0, ?_⟩
      ext i; fin_cases i <;> simp <;> linarith
    · rintro ⟨t, rfl⟩
      simp
      exact ⟨by linarith, by linarith, by linarith⟩
example := noge (0, 0) (1, 0) (0, 1) (by simp [mom]) 1 1 (by norm_num) (by norm_num)
example := (noge (0, 0) (1, 0) (0, 1) (by simp [mom]) 1 1 (by norm_num) (by norm_num)).2 0 0 0 (by simp [Resi])

/-- Nosilec 8, sila 12 v 2: reakciji.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-nosilec
besedilo: »$A_y = F\,b/l = 12 \cdot 6{,}0/8{,}0\,\mathrm{kN} = 9{,}0\,\mathrm{kN}$, $B = 3{,}0\,\mathrm{kN}$; skupaj $12\,\mathrm{kN}$.« -/
theorem kviz_nosilec (Ax Ay B : ℝ) (h : Ravn (prosto 8 2 12 Ax Ay B)) : Ay = 12 * 6 / 8 ∧ (12 : ℝ) * 6 / 8 = 9 ∧ B = 3 ∧ Ay + B = 12 := by
  obtain ⟨-, h1, h2⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  rw [h1, h2]; norm_num
example := kviz_nosilec 0 9 3 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Napačen odgovor 3: to je B, A nosi več; b = 6.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-zamenjava
besedilo: »To je reakcija v $B$. Bližja podpora nosi več: $A_y = F\,b/l$ z $b = 6{,}0\,\mathrm{m}$.« -/
theorem kviz_zamenjava (Ax Ay B : ℝ) (h : Ravn (prosto 8 2 12 Ax Ay B)) : B = 3 ∧ B < Ay ∧ Ay = 12 * 6 / 8 ∧ (6 : ℝ) = 8 - 2 ∧ Ay ≠ 3 := by
  obtain ⟨-, h1, h2⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  rw [h1, h2]; norm_num
example := kviz_zamenjava 0 9 3 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Konzola: M = F a narašča z a, A_y = F je neodvisna od lege bremena.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-konzola
besedilo: »Moment je $F\,a$; pri večji ročici raste. Vsota navpičnih sil zahteva $A_y = F$ ne glede na lego.« -/
theorem kviz_konzola (F : ℝ) (hF : 0 < F) : (∀ a Ax Ay MA, Ravn (konzola a F Ax Ay MA) → MA = F * a ∧ Ay = F) ∧ ∀ a a' : ℝ, a < a' → F * a < F * a' :=
  ⟨fun _ _ _ _ h => ((konzola_iff _ _ _ _ _).1 h).2.symm, fun _ _ h => mul_lt_mul_of_pos_left h hF⟩
example := (kviz_konzola 3 (by norm_num)).2 1 2 (by norm_num)
example := (kviz_konzola 3 (by norm_num)).1 2 0 3 6 ((konzola_iff _ _ _ _ _).2 (by norm_num))

/-- Konzola: posamezni enačbi in podvojitev ročice.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-podvoji
besedilo: »Iz $\sum F_y = 0$ je $A_y = F$ neodvisno od lege, iz $\sum M_A = 0$ pa $M_A = F\,a$, ki se pri dvakratni ročici podvoji.« -/
theorem kviz_podvoji (a F Ax Ay MA : ℝ) : (Fy (konzola a F Ax Ay MA) = 0 ↔ Ay = F) ∧ (Mo (konzola a F Ax Ay MA) (0, 0) = 0 ↔ MA = F * a) ∧
    F * (2 * a) = 2 * (F * a) := by
  rw [konzola]; razpis; refine ⟨?_, ?_, by ring⟩ <;> constructor <;> intro h <;> linarith

/-- Korak 1 je pravilen.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-korak1
besedilo: »Vodoravnih sil ni, zato je $A_x = 0$ pravilno.« -/
theorem kviz_korak1 (Ax Ay B : ℝ) (h : Ravn (prosto 6 2 9 Ax Ay B)) : Ax = 0 := ((prosto_iff (by norm_num) _ _ _ _ _).1 h).1
example := kviz_korak1 0 6 3 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Korak 2 je pravilen: ročica navpične sile v (2, 0) glede na A je 2.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-korak2
besedilo: »Ročica sile glede na $A$ je res $2{,}0\,\mathrm{m}$, zato je $B = 3{,}0\,\mathrm{kN}$ pravilno.« -/
theorem kviz_korak2 (Ax Ay B : ℝ) (h : Ravn (prosto 6 2 9 Ax Ay B)) : Roc (2, 0) (0, -9) 2 ∧ B = 3 := by
  obtain ⟨-, -, h2⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  refine ⟨(roc_iff (by simp)).2 ?_, by rw [h2]; norm_num⟩
  rw [show dol (0, -9) = 9 from dol_eq (by norm_num) (by norm_num)]; norm_num [mom, abs_of_neg]
example := kviz_korak2 0 6 3 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Korak 3 je napačen: ročica glede na B je 4, A_y = 6; vsota 3 + 3 ni 9.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-korak3
besedilo: »Okoli $B$ je ročica sile $6{,}0 - 2{,}0 = 4{,}0\,\mathrm{m}$, ne $2{,}0\,\mathrm{m}$. Pravilno $A_y = 9{,}0 \cdot 4{,}0/6{,}0 = 6{,}0\,\mathrm{kN}$; preizkus $6{,}0 + 3{,}0 = 9{,}0\,\mathrm{kN}$ bi napako takoj odkril.« -/
theorem kviz_korak3 (Ax Ay B : ℝ) (h : Ravn (prosto 6 2 9 Ax Ay B)) : (6 : ℝ) - 2 = 4 ∧ (4 : ℝ) ≠ 2 ∧ Ay = 9 * 4 / 6 ∧ (9 : ℝ) * 4 / 6 = 6 ∧ (6 : ℝ) + 3 = 9 ∧
    (3 : ℝ) + 3 ≠ 9 := by
  obtain ⟨-, h1, -⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  rw [h1]; norm_num
example := kviz_korak3 0 6 3 ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Deska dolžine 3, delavec 800 pri 1.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-deska
besedilo: »Momenti okoli desnega roba: $3{,}0\,A = 800 \cdot 2{,}0$, torej $A \approx 533\,\mathrm{N}$. Na desni rob ostane $267\,\mathrm{N}$.« -/
theorem kviz_deska (Ax Ay B : ℝ) (h : Ravn (prosto 3 1 800 Ax Ay B)) : 3 * Ay = 800 * 2 ∧ |Ay - 533| < 0.5 ∧ |B - 267| < 0.5 ∧ Ay + B = 800 := by
  obtain ⟨-, h1, h2⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  rw [h1, h2]; norm_num [abs_lt]
example := kviz_deska 0 (1600 / 3) (800 / 3) ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))

/-- Napačen odgovor 267: to je sila na desni rob, na levi je druga.
trditev: UNI-ULFKKT-NVARGRAD/ravnotezje-togega-telesa#kviz-deska-desni
besedilo: »To je sila na desni, bolj oddaljeni rob: $800 \cdot 1{,}0/3{,}0$.« -/
theorem kviz_deska_desni (Ax Ay B : ℝ) (h : Ravn (prosto 3 1 800 Ax Ay B)) : B = 800 * 1 / 3 ∧ |(800 : ℝ) * 1 / 3 - 267| < 0.5 ∧ Ay ≠ B := by
  obtain ⟨-, h1, h2⟩ := (prosto_iff (by norm_num) _ _ _ _ _).1 h
  rw [h1, h2]; norm_num [abs_lt]
example := kviz_deska_desni 0 (1600 / 3) (800 / 3) ((prosto_iff (by norm_num) _ _ _ _ _).2 (by norm_num))
end Evklid.Lekcije.UNI_ULFKKT_NVARGRAD.RavnotezjeTogegaTelesa
