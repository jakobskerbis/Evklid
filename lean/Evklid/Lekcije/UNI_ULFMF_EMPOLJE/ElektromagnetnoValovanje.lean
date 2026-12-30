/-
vir: content/lessons/UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje.md
sha256: c4e4e9bbf9427615d15bd21c1427d0ce6cad4d02d3c65565c7d397cb6c80415b
Model: točka je (t, (x, y, z)), polji E in B sta funkciji ℝ × ℝ³ → ℝ³, `D v f` je odvod v smeri v (parcialni odvodi po t, x, y, z); divergenca, rotor in Laplace so sestavljeni iz njih. Naravni
zakoni so predpostavke: Maxwellove enačbe v praznem prostoru (`Vak`; za Poyntingov izrek zakona o rotorju s tokom j), gostota energije ε₀E²/2 + B²/(2µ₀), gibalna količina svetlobe W/c, zveznost
tangencialnih komponent E in H na meji. Izpeljani so valovna enačba (za dvakrat zvezno odvedljivi polji), ω = ck, transverzalnost, B₀ = E₀/c, S in I, Poyntingov izrek v točki, odbojni in lomni
zakon iz faz na meji, Fresnelove enačbe, mejni in Brewstrov kot. Skupna faza E in B je v nastavku vala; iz Faradayevega zakona jo izpelje `naloga1_magnetno`. V snovi je hitrost 1/√(ε₀εᵣµ₀µᵣ). Koti so v stopinjah. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta,
»okoli« s povedano mejo; podatka ε₀ = 8,854·10⁻¹² in c = 2,998·10⁸ sta iz lekcije.
Ni v Leanu: Poyntingov izrek za poljuben prostor V (dokazana je oblika v točki, iz katere sledi z Gaussovim izrekom); da je svetloba elektromagnetno valovanje; poskusi in izmerjene vrednosti;
evanescentno polje; prevodnost bakra je podatek; analogije, uporaba v stroki, besedila nalog in vprašanj, risba.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFMF_EMPOLJE.ElektromagnetnoValovanje

open Real Filter Topology MeasureTheory

/-! ## Polja in odvodi -/

/-- Vektorji (x, y, z). -/
abbrev V := ℝ × ℝ × ℝ
/-- Dogodki (t, r). -/
abbrev P := ℝ × V
/-- Skalarni produkt. -/
def dot (u v : V) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2
/-- Vektorski produkt. -/
def kri (u v : V) : V := (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)
/-- Velikost vektorja. -/
noncomputable def dol (u : V) : ℝ := √(dot u u)
/-- Odvod v smeri v. -/
noncomputable def D (v : P) (f : P → ℝ) : P → ℝ := fun p => fderiv ℝ f p v
/-- Smer časa. -/
def et : P := (1, 0, 0, 0)
/-- Smer x. -/
def ex : P := (0, 1, 0, 0)
/-- Smer y. -/
def ey : P := (0, 0, 1, 0)
/-- Smer z. -/
def ez : P := (0, 0, 0, 1)
/-- Divergenca. -/
noncomputable def dv (F : P → V) (p : P) : ℝ := D ex (fun q => (F q).1) p + D ey (fun q => (F q).2.1) p + D ez (fun q => (F q).2.2) p
/-- Rotor. -/
noncomputable def rot (F : P → V) (p : P) : V := (D ey (fun q => (F q).2.2) p - D ez (fun q => (F q).2.1) p, D ez (fun q => (F q).1) p - D ex (fun q => (F q).2.2) p,
  D ex (fun q => (F q).2.1) p - D ey (fun q => (F q).1) p)
/-- Časovni odvod. -/
noncomputable def dt (F : P → V) (p : P) : V := (D et (fun q => (F q).1) p, D et (fun q => (F q).2.1) p, D et (fun q => (F q).2.2) p)
/-- Gradient. -/
noncomputable def gr (f : P → ℝ) (p : P) : V := (D ex f p, D ey f p, D ez f p)
/-- Laplaceov operator za skalar. -/
noncomputable def la (f : P → ℝ) (p : P) : ℝ := D ex (D ex f) p + D ey (D ey f) p + D ez (D ez f) p
/-- Laplaceov operator za vektorsko polje, po komponentah. -/
noncomputable def lap (F : P → V) (p : P) : V := (la (fun q => (F q).1) p, la (fun q => (F q).2.1) p, la (fun q => (F q).2.2) p)
/-- pomozno -/ theorem D_dif {f : P → ℝ} (h : ContDiff ℝ 2 f) (v : P) : Differentiable ℝ (D v f) := by
  have : ContDiff ℝ 1 (fderiv ℝ f) := h.fderiv_right (by norm_num)
  exact (this.clm_apply contDiff_const).differentiable (by norm_num)
/-- Zamenjava vrstnega reda odvajanja.
pomozno -/
theorem D_kom {f : P → ℝ} (h : ContDiff ℝ 2 f) (u v : P) : D u (D v f) = D v (D u f) := by
  have d : Differentiable ℝ (fderiv ℝ f) := (h.fderiv_right (m := 1) (by norm_num)).differentiable (by norm_num)
  have k : ∀ a b p, D a (D b f) p = fderiv ℝ (fderiv ℝ f) p a b := fun a b p => by
    unfold D; rw [fderiv_clm_apply (d p) (differentiableAt_const b)]; simp
  funext p; rw [k, k]
  exact (h.contDiffAt.isSymmSndFDerivAt (by simp)).eq u v
/-- pomozno -/ theorem D_s {f g : P → ℝ} (hf : Differentiable ℝ f) (hg : Differentiable ℝ g) (v p : P) : D v (fun q => f q - g q) p = D v f p - D v g p := by
  unfold D; rw [fderiv_fun_sub (hf p) (hg p)]; rfl
/-- pomozno -/ theorem D_a {f g : P → ℝ} (hf : Differentiable ℝ f) (hg : Differentiable ℝ g) (v p : P) : D v (fun q => f q + g q) p = D v f p + D v g p := by
  unfold D; rw [fderiv_fun_add (hf p) (hg p)]; rfl
/-- pomozno -/ theorem D_m {f g : P → ℝ} (hf : Differentiable ℝ f) (hg : Differentiable ℝ g) (v p : P) : D v (fun q => f q * g q) p = f p * D v g p + g p * D v f p := by
  unfold D; rw [fderiv_fun_mul (hf p) (hg p)]; rfl
/-- pomozno -/ theorem D_c (f : P → ℝ) (hf : Differentiable ℝ f) (c : ℝ) (v p : P) : D v (fun q => c * f q) p = c * D v f p := by
  unfold D; rw [fderiv_const_mul (hf p)]; rfl
/-- Komponente dvakrat zvezno odvedljivega polja.
pomozno -/
theorem kom2 {F : P → V} (h : ContDiff ℝ 2 F) : ContDiff ℝ 2 (fun q => (F q).1) ∧ ContDiff ℝ 2 (fun q => (F q).2.1) ∧ ContDiff ℝ 2 (fun q => (F q).2.2) := ⟨h.fst, h.snd.fst, h.snd.snd⟩
/-- Rotor rotorja je gradient divergence minus Laplace.
pomozno -/
theorem rot_rot {F : P → V} (h : ContDiff ℝ 2 F) (p : P) : rot (rot F) p = gr (dv F) p - lap F p := by
  obtain ⟨a, b, c⟩ := kom2 h
  have d := fun v => D_dif a v; have e := fun v => D_dif b v; have g := fun v => D_dif c v
  have k : ∀ v, D v (dv F) p = D v (D ex fun q => (F q).1) p + D v (D ey fun q => (F q).2.1) p + D v (D ez fun q => (F q).2.2) p := fun v =>
    (D_a (f := fun q => D ex (fun q => (F q).1) q + D ey (fun q => (F q).2.1) q) ((d _).fun_add (e _)) (g _) v p).trans (by rw [D_a (d _) (e _)])
  unfold gr; rw [k, k, k]
  unfold rot lap la
  simp only []
  rw [D_s (e _) (d _), D_s (d _) (g _), D_s (g _) (e _), D_s (d _) (g _), D_s (g _) (e _), D_s (e _) (d _), D_kom a ex ey, D_kom a ex ez, D_kom b ey ex, D_kom b ey ez, D_kom c ez ex, D_kom c ez ey]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.fst_sub, Prod.snd_sub] <;> ring
/-- Maxwellove enačbe v praznem prostoru (m = µ₀, ε = ε₀). -/
structure Vak (m ε : ℝ) (E B : P → V) : Prop where
  gE : ∀ p, dv E p = 0
  gB : ∀ p, dv B p = 0
  far : ∀ p, rot E p = -dt B p
  amp : ∀ p, rot B p = (m * ε) • dt E p
/-- Rotor in časovni odvod se zamenjata.
pomozno -/
theorem rot_dt {F : P → V} (h : ContDiff ℝ 2 F) (p : P) : rot (dt F) p = dt (rot F) p := by
  obtain ⟨a, b, c⟩ := kom2 h
  have d := fun v => D_dif a v; have e := fun v => D_dif b v; have g := fun v => D_dif c v
  unfold rot dt; simp only []
  rw [D_s (g _) (e _), D_s (d _) (g _), D_s (e _) (d _), D_kom a et ey, D_kom a et ez, D_kom b et ex, D_kom b et ez, D_kom c et ex, D_kom c et ey]
/-- pomozno -/ theorem rot_sm {F G : P → V} (hF : ContDiff ℝ 2 G) (c : ℝ) (h : ∀ p, F p = c • dt G p) (p : P) : rot F p = c • rot (dt G) p := by
  obtain ⟨a, b, d⟩ := kom2 hF
  have e : F = fun p => c • dt G p := funext h
  subst e; unfold rot dt; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  simp only [D_c _ (D_dif a _), D_c _ (D_dif b _), D_c _ (D_dif d _), Prod.smul_mk, smul_eq_mul, ← mul_sub]
/-- pomozno -/ theorem dt_sm {F G : P → V} (hF : ContDiff ℝ 2 G) (c : ℝ) (h : ∀ p, F p = c • dt G p) (p : P) : dt F p = c • dt (dt G) p := by
  obtain ⟨a, b, d⟩ := kom2 hF
  have e : F = fun p => c • dt G p := funext h
  subst e; unfold dt; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  simp only [D_c _ (D_dif a _), D_c _ (D_dif b _), D_c _ (D_dif d _), Prod.smul_mk, smul_eq_mul]
/-- pomozno -/ theorem gr0 {f : P → ℝ} (h : ∀ p, f p = 0) (p : P) : gr f p = 0 := by
  rw [show f = fun _ => 0 from funext h]; simp [gr, D]
/-- Naloga 1, korak 1: rotor Faradayevega zakona in Ampère–Maxwellov zakon.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#rotor-rotorja
besedilo: »$\nabla\times(\nabla\times\vec{E}) = -\frac{\partial}{\partial t}(\nabla\times\vec{B}) = -\mu_0\varepsilon_0\frac{\partial^2\vec{E}}{\partial t^2}$.« -/
theorem rotor_rotorja (m ε : ℝ) (E B : P → V) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (h : Vak m ε E B) (p : P) : rot (rot E) p = -dt (rot B) p ∧ -dt (rot B) p = -((m * ε) • dt (dt E) p) := by
  have a := rot_sm (F := rot E) hB (-1) (fun p => by rw [h.far, neg_one_smul]) p
  exact ⟨by rw [a, rot_dt hB, neg_one_smul], by rw [dt_sm hE (m * ε) h.amp]⟩
/-- Naloga 1, korak 2: leva stran in valovna enačba.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#valovna-iz-rotorja
besedilo: »Leva stran: $\nabla(\nabla\cdot\vec{E}) - \nabla^2\vec{E} = -\nabla^2\vec{E}$, ker je $\nabla\cdot\vec{E} = 0$. Torej $\nabla^2\vec{E} = \mu_0\varepsilon_0\,\partial^2\vec{E}/\partial t^2$.« -/
theorem valovna_e (m ε : ℝ) (E B : P → V) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (h : Vak m ε E B) (p : P) : rot (rot E) p = gr (dv E) p - lap E p ∧ gr (dv E) p - lap E p = -lap E p ∧ lap E p = (m * ε) • dt (dt E) p := by
  have a := rot_rot hE p; have b := gr0 h.gE p; have c := rotor_rotorja m ε E B hE hB h p
  refine ⟨a, by rw [b, zero_sub], ?_⟩
  rw [c.1, c.2, b, zero_sub] at a; exact (neg_injective a).symm
/-- pomozno -/ theorem nic_c (c : V) : ContDiff ℝ 2 (fun _ : P => c) := contDiff_const
/-- Razlaga: izpeljava valovne enačbe za E.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#valovna-izpeljava
besedilo: »**Izpeljava.** Na tretjo enačbo delujemo z rotorjem in upoštevamo $\nabla\times(\nabla\times\vec{E}) = \nabla(\nabla\cdot\vec{E}) - \nabla^2\vec{E} = -\nabla^2\vec{E}$ (ker je $\nabla\cdot\vec{E} = 0$). Na desni zamenjamo vrstni red odvajanja in vstavimo četrto enačbo:« -/
theorem valovna_izp (m ε : ℝ) (E B : P → V) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (h : Vak m ε E B) (p : P) : rot (rot E) p = -lap E p ∧ rot (dt B) p = dt (rot B) p ∧ dt (rot B) p = (m * ε) • dt (dt E) p := by
  have a := valovna_e m ε E B hE hB h p; exact ⟨a.1.trans a.2.1, rot_dt hB p, dt_sm hE (m * ε) h.amp p⟩
/-- Razlaga: valovna enačba za E in enaka za B.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#valovna-enacba
besedilo: »$$\nabla^2\vec{E} = \mu_0\varepsilon_0\frac{\partial^2\vec{E}}{\partial t^2}.$$« -/
theorem valovna (m ε : ℝ) (E B : P → V) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (h : Vak m ε E B) (p : P) : lap E p = (m * ε) • dt (dt E) p ∧ lap B p = (m * ε) • dt (dt B) p := by
  refine ⟨(valovna_e m ε E B hE hB h p).2.2, ?_⟩
  have a := rot_rot hB p
  rw [gr0 h.gB p, zero_sub, rot_sm (F := rot B) hE (m * ε) h.amp, rot_dt hE, dt_sm (F := rot E) hB (-1) (fun p => by rw [h.far, neg_one_smul]), neg_one_smul, smul_neg] at a
  exact (neg_injective a).symm

/-! ## Ravni val -/

/-- Faza k·r − ωt. -/
def faz (k : V) (w : ℝ) (p : P) : ℝ := dot k p.2 - w * p.1
/-- Ravni val z amplitudo A. -/
noncomputable def val (A k : V) (w : ℝ) (p : P) : V := cos (faz k w p) • A
/-- pomozno -/ theorem faz_dif (k : V) (w : ℝ) : ContDiff ℝ 2 (faz k w) := by unfold faz dot; fun_prop
/-- pomozno -/ theorem val_dif (A k : V) (w : ℝ) : ContDiff ℝ 2 (val A k w) := (contDiff_cos.comp (faz_dif k w)).smul contDiff_const
/-- Odvod sestavljene funkcije g(faza).
pomozno -/
theorem D_f (k : V) (w a : ℝ) {g g' : ℝ → ℝ} (hg : ∀ x, HasDerivAt g (g' x) x) (v p : P) : D v (fun q => g (faz k w q) * a) p = g' (faz k w p) * faz k w v * a := by
  have hf : DifferentiableAt ℝ (fun q => g (faz k w q) * a) p := ((hg _).differentiableAt.comp p ((faz_dif k w).differentiable (by norm_num) p)).mul_const a
  rw [D, ← hf.lineDeriv_eq_fderiv, lineDeriv]
  have e : (fun s : ℝ => g (faz k w (p + s • v)) * a) = fun s : ℝ => g (faz k w p + s * faz k w v) * a := by funext s; congr 2; simp [faz, dot]; ring
  rw [e]
  have h1 : HasDerivAt (fun s : ℝ => faz k w p + s * faz k w v) (faz k w v) 0 := by simpa using ((hasDerivAt_id' (0 : ℝ)).mul_const (faz k w v)).const_add (faz k w p)
  have h2 := (hg (faz k w p + 0 * faz k w v)).comp (0 : ℝ) h1
  rw [zero_mul, add_zero] at h2; exact (h2.mul_const a).deriv
/-- pomozno -/ theorem D_cos (k : V) (w a : ℝ) (v p : P) : D v (fun q => cos (faz k w q) * a) p = -sin (faz k w p) * faz k w v * a := D_f k w a hasDerivAt_cos v p
/-- pomozno -/ theorem D_sin (k : V) (w a : ℝ) (v p : P) : D v (fun q => -sin (faz k w q) * a) p = -cos (faz k w p) * faz k w v * a := D_f k w a (fun x => (hasDerivAt_sin x).neg) v p
/-- pomozno -/ theorem fz (k : V) (w : ℝ) : faz k w et = -w ∧ faz k w ex = k.1 ∧ faz k w ey = k.2.1 ∧ faz k w ez = k.2.2 := by simp [faz, dot, et, ex, ey, ez]
/-- Odvodi ravnega vala.
pomozno -/
theorem val_odv (A k : V) (w : ℝ) (p : P) : dv (val A k w) p = -(dot k A * sin (faz k w p)) ∧ rot (val A k w) p = (-sin (faz k w p)) • kri k A ∧ dt (val A k w) p = (w * sin (faz k w p)) • A := by
  obtain ⟨a, b, c, d⟩ := fz k w
  refine ⟨?_, ?_, ?_⟩
  · unfold dv val; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, D_cos, b, c, d]; unfold dot; ring
  · unfold rot val; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, D_cos, b, c, d]; unfold kri; ext <;> simp <;> ring
  · unfold dt val; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, D_cos, a]; refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
/-- pomozno -/ theorem val_odv2 (A k : V) (w : ℝ) (p : P) : lap (val A k w) p = (-dot k k) • val A k w p ∧ dt (dt (val A k w)) p = (-w ^ 2) • val A k w p := by
  obtain ⟨a, b, c, d⟩ := fz k w
  have q : ∀ (r : ℝ) (v u : P), D v (D u fun q => cos (faz k w q) * r) p = -(cos (faz k w p) * faz k w v * faz k w u * r) := fun r v u => by
    rw [show (D u fun q => cos (faz k w q) * r) = fun q => -sin (faz k w q) * (faz k w u * r) by funext q; rw [D_cos]; ring, D_sin]; ring
  constructor
  · unfold lap la val; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, q, b, c, d]; unfold dot; ext <;> simp <;> ring
  · unfold dt val; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, q, a]; ext <;> simp <;> ring
/-- pomozno -/ theorem faz_vr (k : V) {w : ℝ} (hw : w ≠ 0) (x : ℝ) : ∃ p, faz k w p = x := ⟨(-x / w, 0, 0, 0), by simp [faz, dot]; field_simp⟩
/-- Hitrost valovanja. -/
noncomputable def hit (m ε : ℝ) : ℝ := 1 / √(m * ε)
/-- pomozno -/ theorem hit_p {m ε : ℝ} (hm : 0 < m) (he : 0 < ε) : 0 < hit m ε ∧ m * ε * hit m ε ^ 2 = 1 := by
  have : 0 < m * ε := by positivity
  unfold hit; refine ⟨by positivity, ?_⟩; rw [div_pow, sq_sqrt this.le]; field_simp
/-- Smerni valovni vektor velikosti k v smeri z in amplitudi v smereh x in y. -/
def kz (k : ℝ) : V := (0, 0, k)
/-- Smer x z velikostjo a. -/
def vx (a : ℝ) : V := (a, 0, 0)
/-- Smer y z velikostjo a. -/
def vy (a : ℝ) : V := (0, a, 0)
/-- pomozno -/ theorem nic_enako {x y : V} {s : ℝ} (h : ∀ p : ℝ, sin p • x = sin p • (s • y)) : x = s • y := by have := h (π / 2); simpa using this
/-- Ravni val reši valovno enačbo natanko tedaj, ko je |k|² = µ₀ε₀ω².
pomozno -/
theorem disperzija (m ε w : ℝ) (A k : V) (hA : A ≠ 0) (hw : w ≠ 0) : (∀ p, lap (val A k w) p = (m * ε) • dt (dt (val A k w)) p) ↔ dot k k = m * ε * w ^ 2 := by
  constructor
  · intro h; obtain ⟨p, hp⟩ := faz_vr k hw 0
    have := h p; rw [(val_odv2 A k w p).1, (val_odv2 A k w p).2, val, hp, cos_zero, one_smul, smul_smul, ← sub_eq_zero, ← sub_smul] at this
    have := (smul_eq_zero.1 this).resolve_right hA; linarith
  · intro h p; rw [(val_odv2 A k w p).1, (val_odv2 A k w p).2, smul_smul, h]; congr 1; ring
/-- pomozno -/ theorem vx0 {a : ℝ} (h : a ≠ 0) : vx a ≠ 0 := fun e => h (congrArg Prod.fst e)
/-- pomozno -/ theorem disp_c {m ε k w : ℝ} (hm : 0 < m) (he : 0 < ε) (hk : 0 < k) (hw : 0 < w) : k ^ 2 = m * ε * w ^ 2 ↔ w = hit m ε * k := by
  obtain ⟨a, b⟩ := hit_p hm he
  constructor
  · intro h; refine (pow_left_inj₀ hw.le (by positivity) two_ne_zero).1 ?_; rw [mul_pow, h]; linear_combination -w ^ 2 * b
  · rintro rfl; linear_combination -k ^ 2 * b
/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#disperzija
besedilo: »Vstavitev: $\nabla^2\vec{E} = -k^2\vec{E}$, $\partial^2\vec{E}/\partial t^2 = -\omega^2\vec{E}$; enačba velja, ko je $k^2 = \mu_0\varepsilon_0\omega^2$, torej $\omega = ck$.« -/
theorem naloga1_disperzija (m ε E₀ k w : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) :
    (∀ p, lap (val (vx E₀) (kz k) w) p = (-k ^ 2) • val (vx E₀) (kz k) w p ∧ dt (dt (val (vx E₀) (kz k) w)) p = (-w ^ 2) • val (vx E₀) (kz k) w p) ∧
      ((∀ p, lap (val (vx E₀) (kz k) w) p = (m * ε) • dt (dt (val (vx E₀) (kz k) w)) p) ↔ k ^ 2 = m * ε * w ^ 2) ∧ (k ^ 2 = m * ε * w ^ 2 ↔ w = hit m ε * k) := by
  have q : dot (kz k) (kz k) = k ^ 2 := by simp [dot, kz]; ring
  exact ⟨fun p => by rw [← q]; exact val_odv2 _ _ _ p, by rw [← q]; exact disperzija m ε w _ _ (vx0 hE) hw.ne', disp_c hm he hk hw⟩
example := naloga1_disperzija 1 1 1 1 1 one_pos one_pos one_ne_zero one_pos one_pos
/-- Razlaga: k = 2π/λ, ω = 2πν; valovna enačba da ω = ck in c = λν.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#valovno-stevilo
besedilo: »kjer je $k = 2\pi/\lambda$ valovno število in $\omega = 2\pi\nu$ krožna frekvenca. Vstavitev v valovno enačbo da $\omega = ck$, torej $c = \lambda\nu$.« -/
theorem valovno_stevilo (m ε E₀ k w l ν : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hl : 0 < l) (hν : 0 < ν) (hk : k = 2 * π / l) (hw : w = 2 * π * ν)
    (h : ∀ p, lap (val (vx E₀) (kz k) w) p = (m * ε) • dt (dt (val (vx E₀) (kz k) w)) p) : w = hit m ε * k ∧ hit m ε = l * ν := by
  have hp := pi_pos
  have a := naloga1_disperzija m ε E₀ k w hm he hE (by rw [hk]; positivity) (by rw [hw]; positivity)
  have b := a.2.2.1 (a.2.1.1 h); refine ⟨b, ?_⟩
  rw [hk, hw] at b; field_simp at b; linarith
/-- pomozno -/ theorem enota (p : P) : lap (val (vx 1) (kz (2 * π / 1)) (2 * π * 1)) p = (1 * 1 : ℝ) • dt (dt (val (vx 1) (kz (2 * π / 1)) (2 * π * 1))) p :=
  (disperzija 1 1 _ _ _ (vx0 one_ne_zero) (by have := pi_pos; positivity)).2 (by simp [dot, kz]; ring) p
example := valovno_stevilo 1 1 1 _ _ 1 1 one_pos one_pos one_ne_zero one_pos one_pos rfl rfl enota
/-- Ravni val z danima amplitudama je rešitev Maxwellovih enačb natanko pri pogojih za amplitudi.
pomozno -/
theorem vak_val (m ε w : ℝ) (A C k : V) (hw : w ≠ 0) : Vak m ε (val A k w) (val C k w) ↔ dot k A = 0 ∧ dot k C = 0 ∧ kri k A = w • C ∧ kri k C = (-(m * ε * w)) • A := by
  obtain ⟨p, hp⟩ := faz_vr k hw (π / 2)
  constructor
  · intro h
    have a := h.gE p; have b := h.gB p; have c := h.far p; have d := h.amp p
    rw [(val_odv _ _ _ p).1, hp, sin_pi_div_two, mul_one, neg_eq_zero] at a b
    rw [(val_odv _ _ _ p).2.1, (val_odv _ _ _ p).2.2, hp, sin_pi_div_two, mul_one, neg_one_smul] at c d
    exact ⟨a, b, neg_injective c, by rw [neg_smul, ← smul_smul, ← d, neg_neg]⟩
  · rintro ⟨a, b, c, d⟩
    refine ⟨fun q => by rw [(val_odv _ _ _ q).1, a]; ring, fun q => by rw [(val_odv _ _ _ q).1, b]; ring, fun q => ?_, fun q => ?_⟩
    · rw [(val_odv _ _ _ q).2.1, (val_odv _ _ _ q).2.2, c, smul_smul, neg_mul, neg_smul, mul_comm]
    · rw [(val_odv _ _ _ q).2.1, (val_odv _ _ _ q).2.2, d, smul_smul, smul_smul]; congr 1; ring
/-- pomozno -/ theorem dvakrat (k A : V) (h : dot k A = 0) : kri k (kri k A) = (-dot k k) • A ∧ dot (kri k A) (kri k A) = dot k k * dot A A := by
  unfold dot at h
  constructor
  · unfold kri dot; ext <;> simp
    · linear_combination k.1 * h
    · linear_combination k.2.1 * h
    · linear_combination k.2.2 * h
  · unfold kri dot; simp only []; linear_combination -(k.1 * A.1 + k.2.1 * A.2.1 + k.2.2 * A.2.2) * h
/-- pomozno -/ theorem dol_k {k : V} {s : ℝ} (hs : 0 ≤ s) (h : dot k k = s ^ 2) : dol k = s := by rw [dol, h, sqrt_sq hs]
/-- pomozno -/ theorem dot_p (k : V) : 0 ≤ dot k k := add_nonneg (add_nonneg (mul_self_nonneg _) (mul_self_nonneg _)) (mul_self_nonneg _)
/-- Izrek o ravnem valu v praznem prostoru za poljubno smer valovnega vektorja k.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#ravni-val-izrek
besedilo: »**Izrek.** Za ravni val v praznem prostoru velja: $\vec{E} \perp \vec{k}$, $\vec{B} \perp \vec{k}$, $\vec{B} = \frac{1}{\omega}\vec{k}\times\vec{E}$ in zato $B_0 = E_0/c$.« -/
theorem ravni_val (m ε w : ℝ) (A C k : V) (hm : 0 < m) (he : 0 < ε) (hw : 0 < w) (hA : A ≠ 0) (h : Vak m ε (val A k w) (val C k w)) :
    (∀ p, dot (val A k w p) k = 0 ∧ dot (val C k w p) k = 0 ∧ val C k w p = (1 / w) • kri k (val A k w p)) ∧ w = hit m ε * dol k ∧ dol C = dol A / hit m ε := by
  obtain ⟨a, b, c, d⟩ := (vak_val m ε w A C k hw.ne').1 h
  have e : C = (1 / w) • kri k A := by rw [c, smul_smul, one_div_mul_cancel hw.ne', one_smul]
  have f : dot k k = m * ε * w ^ 2 := by
    have u := (dvakrat k A a).1; rw [c] at u
    have : kri k (w • C) = w • kri k C := by unfold kri; ext <;> simp <;> ring
    rw [this, d, smul_smul, ← sub_eq_zero, ← sub_smul] at u
    have := (smul_eq_zero.1 u).resolve_right hA; linarith
  obtain ⟨g, g'⟩ := hit_p hm he
  have k1 : dol k = w / hit m ε := dol_k (by positivity) (by rw [f, div_pow]; field_simp; linear_combination g')
  refine ⟨fun p => ⟨?_, ?_, ?_⟩, by rw [k1]; field_simp, ?_⟩
  · unfold val; have : dot (cos (faz k w p) • A) k = cos (faz k w p) * dot k A := by simp [dot]; ring
    rw [this, a, mul_zero]
  · unfold val; have : dot (cos (faz k w p) • C) k = cos (faz k w p) * dot k C := by simp [dot]; ring
    rw [this, b, mul_zero]
  · unfold val; rw [show kri k (cos (faz k w p) • A) = cos (faz k w p) • kri k A by unfold kri; ext <;> simp <;> ring, c, smul_smul, smul_smul]; congr 1; field_simp
  · refine dol_k (by unfold dol; positivity) ?_
    have v := (dvakrat k A a).2; rw [c] at v
    have : dot (w • C) (w • C) = w ^ 2 * dot C C := by simp [dot]; ring
    rw [this, f] at v
    rw [div_pow, dol, sq_sqrt (dot_p A), eq_div_iff (by positivity)]
    have : w ^ 2 * (dot C C * hit m ε ^ 2) = w ^ 2 * dot A A := by linear_combination hit m ε ^ 2 * v + w ^ 2 * dot A A * g'
    exact mul_left_cancel₀ (by positivity) this
/-- Val v smeri z z E v smeri x in B v smeri y: Maxwellove enačbe veljajo natanko pri ω = ck in B₀ = E₀/c.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#ravni-val-v-z
besedilo: »$$\vec{E}(z, t) = E_0\cos(kz - \omega t)\,\vec{e}_x, \qquad \vec{B}(z, t) = B_0\cos(kz - \omega t)\,\vec{e}_y,$$« -/
theorem val_z (m ε E₀ B₀ k w : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) : Vak m ε (val (vx E₀) (kz k) w) (val (vy B₀) (kz k) w) ↔ w = hit m ε * k ∧ B₀ = E₀ / hit m ε := by
  obtain ⟨g, g'⟩ := hit_p hm he
  rw [vak_val m ε w _ _ _ hw.ne']
  simp only [dot, kri, kz, vx, vy, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨-, -, ⟨-, a, -⟩, ⟨b, -, -⟩⟩
    have a' : k * E₀ = w * B₀ := by linarith
    have b' : k * B₀ = m * ε * w * E₀ := by linarith
    have c : k ^ 2 = m * ε * w ^ 2 := by refine mul_right_cancel₀ hE ?_; linear_combination k * a' + w * b'
    have d := (disp_c hm he hk hw).1 c
    refine ⟨d, ?_⟩; rw [eq_div_iff g.ne']; rw [d] at a'; exact mul_left_cancel₀ hk.ne' (by linear_combination -a')
  · rintro ⟨rfl, rfl⟩
    refine ⟨by ring, by ring, ⟨by ring, by field_simp; ring, by ring⟩, ⟨?_, by ring, by ring⟩⟩
    field_simp; linear_combination k * E₀ * g'
/-- pomozno -/ theorem hit1 : hit 1 1 = 1 := by simp [hit]
/-- pomozno -/ theorem vak1 : Vak 1 1 (val (vx 1) (kz 1) 1) (val (vy 1) (kz 1) 1) := (val_z 1 1 1 1 1 1 one_pos one_pos one_ne_zero one_pos one_pos).2 (by rw [hit1]; norm_num)
example := (val_z 1 1 1 1 1 1 one_pos one_pos one_ne_zero one_pos one_pos).1 vak1
example := ravni_val 1 1 1 _ _ _ one_pos one_pos one_pos (vx0 one_ne_zero) vak1
example := rotor_rotorja 1 1 _ _ (val_dif _ _ _) (val_dif _ _ _) vak1 0
example := valovna_e 1 1 _ _ (val_dif _ _ _) (val_dif _ _ _) vak1 0
example := valovna_izp 1 1 _ _ (val_dif _ _ _) (val_dif _ _ _) vak1 0
example := valovna 1 1 _ _ (val_dif _ _ _) (val_dif _ _ _) vak1 0
/-- Razlaga: ravni val ustreza vsem štirim Maxwellovim enačbam v praznem prostoru.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#maxwellove-enacbe
besedilo: »$$\nabla\cdot\vec{E} = 0, \quad \nabla\cdot\vec{B} = 0, \quad \nabla\times\vec{E} = -\frac{\partial\vec{B}}{\partial t}, \quad \nabla\times\vec{B} = \mu_0\varepsilon_0\frac{\partial\vec{E}}{\partial t}.$$« -/
theorem maxwell (m ε E₀ k : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) (p : P) (E B : P → V) (h1 : E = val (vx E₀) (kz k) (hit m ε * k)) (h2 : B = val (vy (E₀ / hit m ε)) (kz k) (hit m ε * k)) :
    dv E p = 0 ∧ dv B p = 0 ∧ rot E p = -dt B p ∧ rot B p = (m * ε) • dt E p := by
  have h := (val_z m ε E₀ _ k _ hm he hE hk (mul_pos (hit_p hm he).1 hk)).2 ⟨rfl, rfl⟩; rw [← h1, ← h2] at h; exact ⟨h.gE p, h.gB p, h.far p, h.amp p⟩
example := maxwell 1 1 1 1 one_pos one_pos one_ne_zero one_pos 0 _ _ rfl rfl
/-- Dokaz v lekciji po korakih, za poljubni amplitudi A = E₀ in C = B₀.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#ravni-val-dokaz
besedilo: »**Dokaz.** Za $\vec{E} = \vec{E}_0\cos(\vec{k}\cdot\vec{r} - \omega t)$ je $\nabla\cdot\vec{E} = -\vec{k}\cdot\vec{E}_0\sin(\dots) = 0$, torej $\vec{k}\cdot\vec{E}_0 = 0$; enako za $\vec{B}$. Iz $\nabla\times\vec{E} = -\partial\vec{B}/\partial t$: levo $-\vec{k}\times\vec{E}_0\sin(\dots)$, desno $-\omega\vec{B}_0\sin(\dots)$, torej $\vec{B}_0 = \vec{k}\times\vec{E}_0/\omega$. Ker je $\vec{k} \perp \vec{E}_0$, je $B_0 = kE_0/\omega = E_0/c$. $\square$« -/
theorem ravni_dokaz (m ε w : ℝ) (A C k : V) (hm : 0 < m) (he : 0 < ε) (hw : 0 < w) (hA : A ≠ 0) (h : Vak m ε (val A k w) (val C k w)) :
    (∀ p, dv (val A k w) p = -(dot k A * sin (faz k w p)) ∧ rot (val A k w) p = (-sin (faz k w p)) • kri k A ∧ -dt (val C k w) p = (-(w * sin (faz k w p))) • C) ∧
      dot k A = 0 ∧ dot k C = 0 ∧ C = (1 / w) • kri k A ∧ dol C = dol k * dol A / w ∧ dol C = dol A / hit m ε := by
  obtain ⟨a, b, c, d⟩ := (vak_val m ε w A C k hw.ne').1 h
  have r := ravni_val m ε w A C k hm he hw hA h; have g := (hit_p hm he).1
  refine ⟨fun p => ⟨(val_odv A k w p).1, (val_odv A k w p).2.1, by rw [(val_odv C k w p).2.2, neg_smul]⟩, a, b, by rw [c, smul_smul, one_div_mul_cancel hw.ne', one_smul], ?_, r.2.2⟩
  have q : 0 < dol k := pos_of_mul_pos_right (r.2.1 ▸ hw) g.le
  rw [r.2.2, r.2.1]; field_simp
example := ravni_dokaz 1 1 1 _ _ _ one_pos one_pos one_pos (vx0 one_ne_zero) vak1
/-- Za izpit: transverzalnost in razmerje amplitud.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#izpit-ravni-val
besedilo: »dokaz, da je ravni val transverzalen in da je $B_0 = E_0/c$;« -/
theorem izpit_ravni (m ε w : ℝ) (A C k : V) (hm : 0 < m) (he : 0 < ε) (hw : 0 < w) (hA : A ≠ 0) (h : Vak m ε (val A k w) (val C k w)) : dot k A = 0 ∧ dot k C = 0 ∧ dot A C = 0 ∧ dol C = dol A / hit m ε := by
  obtain ⟨-, a, b, c, -, d⟩ := ravni_dokaz m ε w A C k hm he hw hA h
  refine ⟨a, b, ?_, d⟩; rw [c]; simp [dot, kri]; ring
example := izpit_ravni 1 1 1 _ _ _ one_pos one_pos one_pos (vx0 one_ne_zero) vak1
/-- Premisli: vzdolžni val E = E₀cos(kz − ωt)e_z ima divergenco, različno od nič, zato nobeno polje B ne dopolni E do rešitve.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vzdolzni-val
besedilo: »Ne. Pri $\vec{E} = E_0\cos(kz - \omega t)\,\vec{e}_z$ bi bil $\nabla\cdot\vec{E} = -kE_0\sin(\dots) \neq 0$, kar nasprotuje Gaussovemu zakonu brez nabojev ($\nabla\cdot\vec{E} = 0$). Elektromagnetni val v praznem prostoru je zato vedno transverzalen.« -/
theorem vzdolzni (m ε E₀ k w : ℝ) (hE : E₀ ≠ 0) (hk : k ≠ 0) (hw : w ≠ 0) : (∀ p, dv (val (kz E₀) (kz k) w) p = -(k * E₀ * sin (faz (kz k) w p))) ∧ (∃ p, dv (val (kz E₀) (kz k) w) p ≠ 0) ∧ ∀ B, ¬Vak m ε (val (kz E₀) (kz k) w) B := by
  have a : ∀ p, dv (val (kz E₀) (kz k) w) p = -(k * E₀ * sin (faz (kz k) w p)) := fun p => by rw [(val_odv _ _ _ p).1]; simp [dot, kz]
  obtain ⟨p, hp⟩ := faz_vr (kz k) hw (π / 2)
  have b : dv (val (kz E₀) (kz k) w) p ≠ 0 := by rw [a, hp, sin_pi_div_two, mul_one, neg_ne_zero]; exact mul_ne_zero hk hE
  exact ⟨a, ⟨p, b⟩, fun B h => b (h.gE p)⟩
example := vzdolzni 1 1 1 1 1 one_ne_zero one_ne_zero one_ne_zero
/-- Naloga 1, korak 4: rotor E ima le komponento y, ∂E_x/∂z.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#faraday-ravni-val
besedilo: »Faraday: $\nabla\times\vec{E} = \frac{\partial E_x}{\partial z}\vec{e}_y = -kE_0\sin(kz - \omega t)\,\vec{e}_y = -\partial\vec{B}/\partial t$.« -/
theorem naloga1_faraday (E₀ k w : ℝ) (p : P) (E B : P → V) (hE : E = val (vx E₀) (kz k) w) (h : ∀ p, rot E p = -dt B p) :
    rot E p = vy (D ez (fun q => (E q).1) p) ∧ rot E p = vy (-(k * E₀ * sin (faz (kz k) w p))) ∧ vy (-(k * E₀ * sin (faz (kz k) w p))) = -dt B p := by
  have a : rot E p = vy (-(k * E₀ * sin (faz (kz k) w p))) := by rw [hE, (val_odv _ _ _ p).2.1]; simp [kri, kz, vx, vy]; ring
  refine ⟨?_, a, by rw [← a, h]⟩
  rw [a, hE]; congr 1; unfold val; simp only [Prod.smul_fst, smul_eq_mul, D_cos, (fz _ _).2.2.2]; simp [kz, vx]; ring
example := naloga1_faraday 1 1 1 0 _ _ rfl vak1.far
/-- Naloga 1, korak 5: vsako polje, ki ustreza Faradayevemu zakonu, je navedeni val in od časa neodvisen del.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#magnetno-polje-vala
besedilo: »Integriramo po času: $\vec{B} = \frac{k}{\omega}E_0\cos(kz - \omega t)\,\vec{e}_y = \frac{E_0}{c}\cos(kz - \omega t)\,\vec{e}_y$ (stalni del, ki ni val, izpustimo).« -/
theorem naloga1_magnetno (m ε E₀ k w : ℝ) (hm : 0 < m) (he : 0 < ε) (hk : 0 < k) (hw : w = hit m ε * k) (B : P → V) (hB : ContDiff ℝ 2 B) (h : ∀ p, rot (val (vx E₀) (kz k) w) p = -dt B p) :
    k / w * E₀ = E₀ / hit m ε ∧ ∀ t r, B (t, r) = val (vy (k / w * E₀)) (kz k) w (t, r) + (B (0, r) - val (vy (k / w * E₀)) (kz k) w (0, r)) := by
  have g := (hit_p hm he).1
  have w0 : w ≠ 0 := by rw [hw]; positivity
  refine ⟨by rw [hw]; field_simp, fun t r => ?_⟩
  set F := val (vy (k / w * E₀)) (kz k) w with hF
  have hF2 : ContDiff ℝ 2 F := val_dif _ _ _
  have e : ∀ p, dt B p = dt F p := fun p => by
    have a := h p; rw [(val_odv _ _ _ p).2.1] at a
    rw [hF, (val_odv _ _ _ p).2.2, ← neg_inj, ← a]; simp [kri, kz, vx, vy]; field_simp
  have key : ∀ f g : P → ℝ, ContDiff ℝ 2 f → ContDiff ℝ 2 g → (∀ p, D et f p = D et g p) → f (t, r) - g (t, r) = f (0, r) - g (0, r) := fun f g hf hg hh => by
    have df := hf.differentiable (by norm_num); have dg := hg.differentiable (by norm_num)
    have l : ∀ s : ℝ, HasDerivAt (fun s : ℝ => ((s, r) : P)) et s := fun s => (hasDerivAt_id' s).prodMk (hasDerivAt_const s r)
    have q : ∀ s : ℝ, HasDerivAt (fun s : ℝ => f (s, r) - g (s, r)) 0 s := fun s => by
      have := ((df (s, r)).hasFDerivAt.comp_hasDerivAt s (l s)).sub ((dg (s, r)).hasFDerivAt.comp_hasDerivAt s (l s))
      exact this.congr_deriv (sub_eq_zero.2 (hh (s, r)))
    exact is_const_of_deriv_eq_zero (fun s => (q s).differentiableAt) (fun s => (q s).deriv) t 0
  obtain ⟨b1, b2, b3⟩ := kom2 hB; obtain ⟨f1, f2, f3⟩ := kom2 hF2
  have k1 := key _ _ b1 f1 fun p => congrArg Prod.fst (e p)
  have k2 := key _ _ b2 f2 fun p => congrArg (fun v => v.2.1) (e p)
  have k3 := key _ _ b3 f3 fun p => congrArg (fun v => v.2.2) (e p)
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub] <;> linarith
example := naloga1_magnetno 1 1 1 1 1 one_pos one_pos one_pos (by rw [hit1]; norm_num) _ (val_dif _ _ _) vak1.far

/-! ## Hitrost, energija in Poyntingov vektor -/

/-- Lekcijska vrednost influenčne konstante. -/
noncomputable def e0 : ℝ := 8.854 * 10 ^ (-12 : ℤ)
/-- Lekcijska vrednost hitrosti svetlobe. -/
noncomputable def c0' : ℝ := 2.998 * 10 ^ 8
/-- pomozno -/ theorem kor {x lo hi : ℝ} (h1 : 0 < hi) (a : lo ^ 2 < x) (b : x < hi ^ 2) : lo < √x ∧ √x < hi := ⟨lt_sqrt_of_sq_lt a, (sqrt_lt' h1).2 b⟩
/-- pomozno -/ theorem bl {x u e : ℝ} (lo hi : ℝ) (h : lo < x ∧ x < hi) (a : u - e ≤ lo) (b : hi ≤ u + e) : |x - u| < e := by rw [abs_lt]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem pim : 3.1415 < π ∧ π < 3.1416 := ⟨pi_gt_d4, pi_lt_d4⟩
/-- Razlaga: valovna enačba s hitrostjo c; µ₀ = 4π·10⁻⁷ Vs/(Am).
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#hitrost-svetlobe
besedilo: »$$c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} \approx 2{,}998 \cdot 10^8\,\mathrm{m/s}.$$« -/
theorem hitrost (m ε : ℝ) (hm : 0 < m) (he : 0 < ε) : hit m ε = 1 / √(m * ε) ∧ m * ε * hit m ε ^ 2 = 1 ∧ |hit (4 * π * 10 ^ (-7 : ℤ)) e0 - 2.998 * 10 ^ 8| < 0.0005 * 10 ^ 8 := by
  refine ⟨rfl, (hit_p hm he).2, ?_⟩
  have p := pim; have hp := pi_pos
  have h := hit_p (m := 4 * π * 10 ^ (-7 : ℤ)) (ε := e0) (by positivity) (by unfold e0; positivity)
  generalize hit (4 * π * 10 ^ (-7 : ℤ)) e0 = c at *
  obtain ⟨c0, h⟩ := h
  have e : c ^ 2 = 10 ^ 19 / (4 * π * 8.854) := by
    unfold e0 at h; rw [eq_div_iff (by positivity)]; norm_num at h ⊢; linarith
  refine bl (2.9978 * 10 ^ 8) (2.9982 * 10 ^ 8) ⟨?_, ?_⟩ (by norm_num) (by norm_num) <;> refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_ <;> rw [e]
  · rw [lt_div_iff₀ (by positivity)]; norm_num; linarith [p.2]
  · rw [div_lt_iff₀ (by positivity)]; norm_num; linarith [p.1]
example := hitrost 1 1 one_pos one_pos
/-- Razlaga: snov z εᵣ in µᵣ; hitrost je c/n, za µᵣ = 1 je n = √εᵣ.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#lomni-kolicnik
besedilo: »V snovi z relativno dielektričnostjo $\varepsilon_r$ in relativno permeabilnostjo $\mu_r$ je hitrost $v = c/n$ z **lomnim količnikom** $n = \sqrt{\varepsilon_r\mu_r}$; za nemagnetne snovi $n \approx \sqrt{\varepsilon_r}$ (pri frekvenci svetlobe).« -/
theorem lomni_kol (m ε er mr : ℝ) (hm : 0 < m) (he : 0 < ε) (h1 : 0 < er) (h2 : 0 < mr) : hit (m * mr) (ε * er) = hit m ε / √(er * mr) ∧ (mr = 1 → √(er * mr) = √er) := by
  refine ⟨?_, fun h => by rw [h, mul_one]⟩
  unfold hit; rw [show m * mr * (ε * er) = m * ε * (er * mr) by ring, sqrt_mul (by positivity)]; field_simp
example := lomni_kol 1 1 2.25 1 one_pos one_pos (by norm_num) one_pos
/-- Povzetek: Maxwellove enačbe dajo valovno enačbo; hitrost v praznem prostoru in v snovi.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#povzetek-valovna
besedilo: »Iz Maxwellovih enačb v praznem prostoru sledi valovna enačba s hitrostjo $c = 1/\sqrt{\mu_0\varepsilon_0}$; v snovi $v = c/n$.« -/
theorem povzetek_valovna (m ε er mr : ℝ) (hm : 0 < m) (he : 0 < ε) (h1 : 0 < er) (h2 : 0 < mr) (E B : P → V) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (h : Vak m ε E B) :
    (∀ p, lap E p = (1 / hit m ε ^ 2) • dt (dt E) p) ∧ hit m ε = 1 / √(m * ε) ∧ hit (m * mr) (ε * er) = hit m ε / √(er * mr) := by
  obtain ⟨g, g'⟩ := hit_p hm he
  refine ⟨fun p => ?_, rfl, (lomni_kol m ε er mr hm he h1 h2).1⟩
  rw [(valovna m ε E B hE hB h p).1]; congr 1; rw [eq_div_iff (by positivity)]; exact g'
example := povzetek_valovna 1 1 1 1 one_pos one_pos one_pos one_pos _ _ (val_dif _ _ _) (val_dif _ _ _) vak1
/-- Ravni val v smeri z v praznem prostoru: električno polje. -/
noncomputable def Ez (m ε E₀ k : ℝ) : P → V := val (vx E₀) (kz k) (hit m ε * k)
/-- Pripadajoče magnetno polje. -/
noncomputable def Bz (m ε E₀ k : ℝ) : P → V := val (vy (E₀ / hit m ε)) (kz k) (hit m ε * k)
/-- Gostota energije polja. -/
noncomputable def gE (m ε : ℝ) (E B : V) : ℝ := 1 / 2 * ε * dol E ^ 2 + 1 / (2 * m) * dol B ^ 2
/-- Poyntingov vektor. -/
noncomputable def Sp (m : ℝ) (E B : V) : V := (1 / m) • kri E B
/-- pomozno -/ theorem dol_c (a : ℝ) (e : V) (h : dot e e = 1) : dol (a • e) = |a| := by
  unfold dol; rw [show dot (a • e) (a • e) = a ^ 2 * dot e e by simp [dot]; ring, h, mul_one, sqrt_sq_eq_abs]
/-- pomozno -/ theorem ez_o (m ε E₀ k : ℝ) (p : P) : Ez m ε E₀ k p = (E₀ * cos (faz (kz k) (hit m ε * k) p)) • ((1, 0, 0) : V) ∧ Bz m ε E₀ k p = (E₀ * cos (faz (kz k) (hit m ε * k) p) / hit m ε) • ((0, 1, 0) : V) := by
  unfold Ez Bz val vx vy; constructor <;> refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.smul_mk, smul_eq_mul] <;> ring
/-- pomozno -/ theorem ez_d (m ε E₀ k : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) : dol (Ez m ε E₀ k p) = |E₀ * cos (faz (kz k) (hit m ε * k) p)| ∧ dol (Bz m ε E₀ k p) = dol (Ez m ε E₀ k p) / hit m ε := by
  have a : dol (Ez m ε E₀ k p) = |E₀ * cos (faz (kz k) (hit m ε * k) p)| := by rw [(ez_o m ε E₀ k p).1, dol_c _ _ (by norm_num [dot])]
  exact ⟨a, by rw [a, (ez_o m ε E₀ k p).2, dol_c _ _ (by norm_num [dot]), abs_div, abs_of_pos (hit_p hm he).1]⟩
/-- Slika vala: v vsaki točki in ob vsakem času je B = E/c.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#razmerje-velikosti
besedilo: »Razmerje velikosti je v vsaki točki enako, $B = E/c$.« -/
theorem razmerje (m ε E₀ k : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) : Vak m ε (Ez m ε E₀ k) (Bz m ε E₀ k) ∧ ∀ p, dol (Bz m ε E₀ k p) = dol (Ez m ε E₀ k p) / hit m ε :=
  ⟨(val_z m ε E₀ _ k _ hm he hE hk (mul_pos (hit_p hm he).1 hk)).2 ⟨rfl, rfl⟩, fun p => (ez_d m ε E₀ k p hm he).2⟩
example := razmerje 1 1 1 1 one_pos one_pos one_ne_zero one_pos
/-- Pogosta napaka: polji nista neodvisni; obe sta sorazmerni z istim faktorjem cos(kz − ωt), amplitudi veže c.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#polji-povezani
besedilo: »**$B$ in $E$ kot neodvisni polji.** V ravnem valu sta povezani, $B_0 = E_0/c$, in nihata v fazi; magnetnega polja ne računaš posebej.« -/
theorem polji_povezani (m ε E₀ B₀ k w : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (h : Vak m ε (val (vx E₀) (kz k) w) (val (vy B₀) (kz k) w)) :
    B₀ = E₀ / hit m ε ∧ ∀ p, val (vx E₀) (kz k) w p = cos (faz (kz k) w p) • vx E₀ ∧ val (vy B₀) (kz k) w p = cos (faz (kz k) w p) • vy B₀ := ⟨((val_z m ε E₀ B₀ k w hm he hE hk hw).1 h).2, fun _ => ⟨rfl, rfl⟩⟩
example := polji_povezani 1 1 1 1 1 1 one_pos one_pos one_ne_zero one_pos one_pos vak1
/-- Povzetek: ravni val.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#povzetek-ravni-val
besedilo: »Ravni val: $\vec{E} \perp \vec{B} \perp \vec{k}$, nihata v fazi, $B_0 = E_0/c$, $\omega = ck$.« -/
theorem povzetek_ravni (m ε w : ℝ) (A C k : V) (hm : 0 < m) (he : 0 < ε) (hw : 0 < w) (hA : A ≠ 0) (h : Vak m ε (val A k w) (val C k w)) : dot A C = 0 ∧ dot k C = 0 ∧ dol C = dol A / hit m ε ∧ w = hit m ε * dol k := by
  have a := izpit_ravni m ε w A C k hm he hw hA h; exact ⟨a.2.2.1, a.2.1, a.2.2.2, (ravni_val m ε w A C k hm he hw hA h).2.1⟩
example := povzetek_ravni 1 1 1 _ _ _ one_pos one_pos one_pos (vx0 one_ne_zero) vak1
/-- Gostota energije je vsota električnega in magnetnega dela; pri ravnem valu sta v vsaki točki enaka.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#gostota-energije
besedilo: »$$w = \frac{1}{2}\varepsilon_0E^2 + \frac{1}{2\mu_0}B^2.$$« -/
theorem gostota (m ε E₀ k : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) : gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) = 1 / 2 * ε * dol (Ez m ε E₀ k p) ^ 2 + 1 / (2 * m) * dol (Bz m ε E₀ k p) ^ 2 ∧
    1 / (2 * m) * dol (Bz m ε E₀ k p) ^ 2 = 1 / 2 * ε * dol (Ez m ε E₀ k p) ^ 2 := by
  obtain ⟨g, g'⟩ := hit_p hm he
  refine ⟨rfl, ?_⟩; rw [(ez_d m ε E₀ k p hm he).2]; generalize dol (Ez m ε E₀ k p) = E
  generalize hit m ε = c at *; field_simp; linear_combination -E ^ 2 * g'
example := gostota 1 1 1 1 0 one_pos one_pos
/-- Razlaga: 1/(µ₀c²) = ε₀, w = ε₀E², vsak del je polovica.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#energija-pol-pol
besedilo: »Pri ravnem valu je $B = E/c$ in $1/(\mu_0c^2) = \varepsilon_0$, zato sta oba dela enaka in $w = \varepsilon_0E^2$: polovica energije je v električnem, polovica v magnetnem polju.« -/
theorem energija_pol (m ε E₀ k : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) : dol (Bz m ε E₀ k p) = dol (Ez m ε E₀ k p) / hit m ε ∧ 1 / (m * hit m ε ^ 2) = ε ∧ gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) = ε * dol (Ez m ε E₀ k p) ^ 2 ∧
    1 / 2 * ε * dol (Ez m ε E₀ k p) ^ 2 = gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) / 2 := by
  obtain ⟨g, g'⟩ := hit_p hm he; have h := gostota m ε E₀ k p hm he
  have e : gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) = ε * dol (Ez m ε E₀ k p) ^ 2 := by rw [h.1, h.2]; ring
  exact ⟨(ez_d m ε E₀ k p hm he).2, by rw [div_eq_iff (by positivity)]; linarith, e, by rw [e]; ring⟩
example := energija_pol 1 1 1 1 0 one_pos one_pos
/-- Naloga 1, korak 6.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#gostoti-enaki
besedilo: »Gostoti: $\frac{B^2}{2\mu_0} = \frac{E^2}{2\mu_0c^2} = \frac{\varepsilon_0E^2}{2}$, ker je $\mu_0\varepsilon_0c^2 = 1$.« -/
theorem naloga1_gostoti (m ε E B : ℝ) (hm : 0 < m) (he : 0 < ε) (h : B = E / hit m ε) : m * ε * hit m ε ^ 2 = 1 ∧ B ^ 2 / (2 * m) = E ^ 2 / (2 * m * hit m ε ^ 2) ∧ E ^ 2 / (2 * m * hit m ε ^ 2) = ε * E ^ 2 / 2 := by
  obtain ⟨g, g'⟩ := hit_p hm he
  refine ⟨g', by rw [h]; field_simp, ?_⟩; generalize hit m ε = c at *; field_simp; linear_combination -E ^ 2 * g'
example := naloga1_gostoti 1 1 3 3 one_pos one_pos (by rw [hit1]; norm_num)
/-- pomozno -/ theorem s_z (m ε E₀ k : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) : Sp m (Ez m ε E₀ k p) (Bz m ε E₀ k p) = kz (ε * hit m ε * E₀ ^ 2 * cos (faz (kz k) (hit m ε * k) p) ^ 2) := by
  obtain ⟨g, g'⟩ := hit_p hm he
  rw [(ez_o m ε E₀ k p).1, (ez_o m ε E₀ k p).2]; generalize cos _ = x; unfold Sp kri kz
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.smul_mk, smul_eq_mul]
  · ring
  · ring
  · generalize hit m ε = c at *; field_simp; linear_combination -E₀ ^ 2 * x ^ 2 * g'
/-- pomozno -/ theorem dol_kz (a : ℝ) (h : 0 ≤ a) : dol (kz a) = a := by unfold dol kz dot; simp only [mul_zero, zero_add, add_zero]; exact sqrt_mul_self h
/-- Definicija Poyntingovega vektorja na ravnem valu: pravokoten je na E in B, kaže v smer širjenja, velikost je c-krat gostota energije.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#poyntingov-vektor
besedilo: »$$\vec{S} = \frac{1}{\mu_0}\vec{E}\times\vec{B}$$« -/
theorem poynting_v (m ε E₀ k : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) : (∀ E B : V, Sp m E B = (1 / m) • kri E B ∧ dot (Sp m E B) E = 0 ∧ dot (Sp m E B) B = 0) ∧
    Sp m (Ez m ε E₀ k p) (Bz m ε E₀ k p) = kz (hit m ε * gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p)) := by
  refine ⟨fun E B => ⟨rfl, by simp [Sp, dot, kri]; ring, by simp [Sp, dot, kri]; ring⟩, ?_⟩
  rw [s_z m ε E₀ k p hm he, (energija_pol m ε E₀ k p hm he).2.2.1, (ez_d m ε E₀ k p hm he).1, sq_abs]; congr 1; ring
example := poynting_v 1 1 1 1 0 one_pos one_pos
/-- Kviz: energija v valju s presekom A in dolžino c·t steče skozi A v času t; na enoto ploskve in časa je to |S|, smer je smer širjenja.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-poynting
besedilo: »$\vec{S} = \vec{E}\times\vec{B}/\mu_0$ kaže smer prenosa energije, njegova velikost je moč na enoto ploskve.« -/
theorem kviz_poynting (m ε E₀ k A t : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) (hA : 0 < A) (ht : 0 < t) :
    gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) * (A * (hit m ε * t)) / (A * t) = dol (Sp m (Ez m ε E₀ k p) (Bz m ε E₀ k p)) ∧ ∃ s, 0 ≤ s ∧ Sp m (Ez m ε E₀ k p) (Bz m ε E₀ k p) = kz s := by
  have q : 0 ≤ hit m ε * gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) := by have := (hit_p hm he).1; unfold gE; positivity
  rw [(poynting_v m ε E₀ k p hm he).2]; exact ⟨by rw [dol_kz _ q]; field_simp, _, q, rfl⟩
example := kviz_poynting 1 1 1 1 1 1 0 one_pos one_pos one_pos one_pos
/-- pomozno -/ theorem D_dot {F G : P → V} (hF : ContDiff ℝ 2 F) (p : P) (hG : ContDiff ℝ 2 G) : D et (fun q => dot (F q) (G q)) p = dot (F p) (dt G p) + dot (G p) (dt F p) := by
  obtain ⟨a, b, c⟩ := kom2 hF; obtain ⟨a', b', c'⟩ := kom2 hG
  replace a := a.differentiable (by norm_num); replace b := b.differentiable (by norm_num); replace c := c.differentiable (by norm_num)
  replace a' := a'.differentiable (by norm_num); replace b' := b'.differentiable (by norm_num); replace c' := c'.differentiable (by norm_num)
  unfold dot dt
  rw [D_a ((a.fun_mul a').fun_add (b.fun_mul b')) (c.fun_mul c'), D_a (a.fun_mul a') (b.fun_mul b'), D_m a a', D_m b b', D_m c c']; ring
/-- Divergenca vektorskega produkta.
pomozno -/
theorem div_kri {E B : P → V} (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (p : P) : dv (fun q => kri (E q) (B q)) p = dot (B p) (rot E p) - dot (E p) (rot B p) := by
  obtain ⟨a, b, c⟩ := kom2 hE; obtain ⟨a', b', c'⟩ := kom2 hB
  replace a := a.differentiable (by norm_num); replace b := b.differentiable (by norm_num); replace c := c.differentiable (by norm_num)
  replace a' := a'.differentiable (by norm_num); replace b' := b'.differentiable (by norm_num); replace c' := c'.differentiable (by norm_num)
  unfold dv kri rot dot; simp only []
  rw [D_s (b.fun_mul c') (c.fun_mul b'), D_s (c.fun_mul a') (a.fun_mul c'), D_s (a.fun_mul b') (b.fun_mul a'), D_m b c', D_m c b', D_m c a', D_m a c', D_m a b', D_m b a']; ring
/-- Poyntingov izrek v točki: zmanjševanje gostote energije je odtekanje div S in delo na tokovih j·E; za poljubni dvakrat zvezno odvedljivi polji, ki ustrezata Faradayevemu in Ampère–Maxwellovemu zakonu.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#poyntingov-izrek
besedilo: »energija polja v $V$ se zmanjša za tisto, kar steče skozi rob, in za delo polja na tokovih ($\vec{j}\cdot\vec{E}$ je Joulova moč na prostornino). Izpelješ ga iz Maxwellovih enačb in identitete $\nabla\cdot(\vec{E}\times\vec{B}) = \vec{B}\cdot(\nabla\times\vec{E}) - \vec{E}\cdot(\nabla\times\vec{B})$.« -/
theorem poynting (m ε : ℝ) (E B j : P → V) (hm : 0 < m) (hE : ContDiff ℝ 2 E) (hB : ContDiff ℝ 2 B) (far : ∀ p, rot E p = -dt B p) (amp : ∀ p, rot B p = m • (j p + ε • dt E p)) (p : P) :
    dv (fun q => kri (E q) (B q)) p = dot (B p) (rot E p) - dot (E p) (rot B p) ∧
      -D et (fun q => 1 / 2 * ε * dot (E q) (E q) + 1 / (2 * m) * dot (B q) (B q)) p = 1 / m * dv (fun q => kri (E q) (B q)) p + dot (j p) (E p) := by
  have a := div_kri hE hB p; refine ⟨a, ?_⟩
  have k : ∀ {F : P → V}, ContDiff ℝ 2 F → Differentiable ℝ fun q => dot (F q) (F q) := fun h => by
    obtain ⟨a, b, c⟩ := kom2 h
    exact ((a.differentiable (by norm_num)).fun_mul (a.differentiable (by norm_num))).fun_add ((b.differentiable (by norm_num)).fun_mul (b.differentiable (by norm_num))) |>.fun_add ((c.differentiable (by norm_num)).fun_mul (c.differentiable (by norm_num)))
  rw [D_a ((k hE).const_mul _) ((k hB).const_mul _), D_c _ (k hE), D_c _ (k hB), D_dot hE p hE, D_dot hB p hB, a, far, amp]
  unfold dot; simp only [Prod.fst_neg, Prod.snd_neg, Prod.smul_fst, Prod.smul_snd, Prod.fst_add, Prod.snd_add, smul_eq_mul]; field_simp; ring
example := poynting 1 1 _ _ (fun _ => 0) one_pos (val_dif _ _ _) (val_dif _ _ _) vak1.far (fun p => by rw [vak1.amp, one_smul, zero_add]; norm_num) 0
/-- pomozno -/ theorem povp (z k w : ℝ) (hw : 0 < w) : w / (2 * π) * ∫ t in (0 : ℝ)..2 * π / w, cos (k * z - w * t) ^ 2 = 1 / 2 := by
  have hp := pi_pos
  rw [intervalIntegral.integral_comp_sub_mul (fun x => cos x ^ 2) hw.ne' (k * z), integral_cos_sq, smul_eq_mul]
  rw [mul_div_cancel₀ _ hw.ne', cos_sub_two_pi, sin_sub_two_pi, mul_zero, sub_zero]; field_simp; ring
/-- Intenziteta. -/
noncomputable def Int (ε c E₀ : ℝ) : ℝ := 1 / 2 * ε * c * E₀ ^ 2
/-- Razlaga: Poyntingov vektor ravnega vala na mestu z ob času t.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#poynting-ravni-val
besedilo: »Za ravni val je $S = \varepsilon_0cE_0^2\cos^2(kz - \omega t)$.« -/
theorem poynting_ravni (m ε E₀ k z t : ℝ) (hm : 0 < m) (he : 0 < ε) : dol (Sp m (Ez m ε E₀ k (t, 0, 0, z)) (Bz m ε E₀ k (t, 0, 0, z))) = ε * hit m ε * E₀ ^ 2 * cos (k * z - hit m ε * k * t) ^ 2 := by
  have := (hit_p hm he).1
  rw [s_z m ε E₀ k _ hm he, dol_kz _ (by positivity)]; simp [faz, dot, kz]
example := poynting_ravni 1 1 1 1 0 0 one_pos one_pos
/-- Časovno povprečje velikosti S po eni periodi 2π/ω.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#intenziteta
besedilo: »$$I = \langle S\rangle = \frac{1}{2}\varepsilon_0cE_0^2 = \frac{E_0^2}{2\mu_0c},$$« -/
theorem intenziteta (m ε E₀ k z : ℝ) (hm : 0 < m) (he : 0 < ε) (hk : 0 < k) : hit m ε * k / (2 * π) * ∫ t in (0 : ℝ)..2 * π / (hit m ε * k), dol (Sp m (Ez m ε E₀ k (t, 0, 0, z)) (Bz m ε E₀ k (t, 0, 0, z))) = Int ε (hit m ε) E₀ ∧
    Int ε (hit m ε) E₀ = 1 / 2 * ε * hit m ε * E₀ ^ 2 ∧ Int ε (hit m ε) E₀ = E₀ ^ 2 / (2 * m * hit m ε) := by
  obtain ⟨g, g'⟩ := hit_p hm he
  refine ⟨?_, rfl, ?_⟩
  · simp only [poynting_ravni m ε E₀ k z _ hm he]
    rw [intervalIntegral.integral_const_mul]; unfold Int; linear_combination ε * hit m ε * E₀ ^ 2 * povp z k (hit m ε * k) (by positivity)
  · unfold Int; generalize hit m ε = c at *; field_simp; linear_combination E₀ ^ 2 * g'
example := intenziteta 1 1 1 1 0 one_pos one_pos one_pos
/-- Povzetek: gostota energije, Poyntingov vektor, intenziteta.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#povzetek-energija
besedilo: »Gostota energije $w = \varepsilon_0E^2$ (pol električne, pol magnetne); Poyntingov vektor $\vec{S} = \vec{E}\times\vec{B}/\mu_0$; intenziteta $I = \tfrac12\varepsilon_0cE_0^2$.« -/
theorem povzetek_energija (m ε E₀ k z : ℝ) (p : P) (hm : 0 < m) (he : 0 < ε) (hk : 0 < k) : gE m ε (Ez m ε E₀ k p) (Bz m ε E₀ k p) = ε * dol (Ez m ε E₀ k p) ^ 2 ∧
    1 / (2 * m) * dol (Bz m ε E₀ k p) ^ 2 = 1 / 2 * ε * dol (Ez m ε E₀ k p) ^ 2 ∧
      hit m ε * k / (2 * π) * ∫ t in (0 : ℝ)..2 * π / (hit m ε * k), dol ((1 / m) • kri (Ez m ε E₀ k (t, 0, 0, z)) (Bz m ε E₀ k (t, 0, 0, z))) = 1 / 2 * ε * hit m ε * E₀ ^ 2 :=
  ⟨(energija_pol m ε E₀ k p hm he).2.2.1, (gostota m ε E₀ k p hm he).2, (intenziteta m ε E₀ k z hm he hk).1⟩
example := povzetek_energija 1 1 1 1 0 0 one_pos one_pos one_pos
/-- Za izpit: povprečje Poyntingovega vektorja da I.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#izpit-intenziteta
besedilo: »izpeljavo $I = \tfrac12\varepsilon_0cE_0^2$;« -/
theorem izpit_int (m ε E₀ k z : ℝ) (hm : 0 < m) (he : 0 < ε) (hk : 0 < k) : hit m ε * k / (2 * π) * ∫ t in (0 : ℝ)..2 * π / (hit m ε * k), dol (Sp m (Ez m ε E₀ k (t, 0, 0, z)) (Bz m ε E₀ k (t, 0, 0, z))) = 1 / 2 * ε * hit m ε * E₀ ^ 2 :=
  (intenziteta m ε E₀ k z hm he hk).1
example := izpit_int 1 1 1 1 0 one_pos one_pos one_pos
/-- Pogosta napaka: ε₀cE₀² je največja vrednost S, povprečje pol manjše; z efektivno vrednostjo faktorja 1/2 ni.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#faktor-pol
besedilo: »**Pozabljen faktor $\tfrac12$.** $\varepsilon_0cE_0^2$ je največja vrednost $S$, povprečje je pol manjše. Pri efektivni vrednosti $E_{ef} = E_0/\sqrt2$ pa je $I = \varepsilon_0cE_{ef}^2$.« -/
theorem faktor_pol (m ε E₀ k : ℝ) (hm : 0 < m) (he : 0 < ε) : IsGreatest (Set.range fun t : ℝ => dol (Sp m (Ez m ε E₀ k (t, 0, 0, 0)) (Bz m ε E₀ k (t, 0, 0, 0)))) (ε * hit m ε * E₀ ^ 2) ∧
    Int ε (hit m ε) E₀ = ε * hit m ε * E₀ ^ 2 / 2 ∧ Int ε (hit m ε) E₀ = ε * hit m ε * (E₀ / √2) ^ 2 := by
  have g := (hit_p hm he).1
  simp only [poynting_ravni m ε E₀ k 0 _ hm he]
  refine ⟨⟨⟨0, by simp⟩, ?_⟩, by unfold Int; ring, by unfold Int; rw [div_pow, sq_sqrt zero_le_two]; ring⟩
  rintro _ ⟨t, rfl⟩; exact mul_le_of_le_one_right (by positivity) (cos_sq_le_one _)
example := faktor_pol 1 1 1 1 one_pos one_pos
/-- Pogosta napaka: dvakratna amplituda, štirikratna intenziteta.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#stirikratna-intenziteta
besedilo: »dvakratna amplituda da štirikratno intenziteto.« -/
theorem stirikratna (ε c E₀ s : ℝ) : Int ε c (s * E₀) = s ^ 2 * Int ε c E₀ ∧ Int ε c (2 * E₀) = 4 * Int ε c E₀ := by unfold Int; constructor <;> ring
/-- Kviz: podvojena amplituda ne podvoji intenzitete.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-kvadrat
besedilo: »Intenziteta je sorazmerna s kvadratom amplitude, $I = \tfrac12\varepsilon_0cE_0^2$.« -/
theorem kviz_kvadrat (ε c E₀ : ℝ) (he : 0 < ε) (hc : 0 < c) (hE : 0 < E₀) : Int ε c E₀ = 1 / 2 * ε * c * E₀ ^ 2 ∧ Int ε c (2 * E₀) ≠ 2 * Int ε c E₀ := by
  refine ⟨rfl, fun h => ?_⟩; have : 0 < Int ε c E₀ := by unfold Int; positivity
  rw [(stirikratna ε c E₀ 1).2] at h; linarith
example := kviz_kvadrat 1 1 1 one_pos one_pos one_pos
/-- Kviz: ko se E₀ podvoji, se podvoji tudi B₀.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-magnetno
besedilo: »Magnetno polje se tudi podvoji, ker je $B_0 = E_0/c$.« -/
theorem kviz_magnetno (m ε E₀ B₀ B₁ k w : ℝ) (hm : 0 < m) (he : 0 < ε) (hE : E₀ ≠ 0) (hk : 0 < k) (hw : 0 < w) (h : Vak m ε (val (vx E₀) (kz k) w) (val (vy B₀) (kz k) w)) (h' : Vak m ε (val (vx (2 * E₀)) (kz k) w) (val (vy B₁) (kz k) w)) :
    B₀ = E₀ / hit m ε ∧ B₁ = 2 * B₀ := by
  have a := ((val_z m ε _ _ k w hm he hE hk hw).1 h).2; have b := ((val_z m ε _ _ k w hm he (mul_ne_zero two_ne_zero hE) hk hw).1 h').2
  exact ⟨a, by rw [a, b]; ring⟩
example := kviz_magnetno 1 1 1 1 2 1 1 one_pos one_pos one_ne_zero one_pos one_pos vak1 ((val_z 1 1 _ _ 1 1 one_pos one_pos (by norm_num) one_pos one_pos).2 (by rw [hit1]; norm_num))
/-- Kviz: 2² = 4.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-stirikrat
besedilo: »$I \propto E_0^2$, torej $2^2 = 4$.« -/
theorem kviz_stirikrat (ε c E₀ : ℝ) : Int ε c (2 * E₀) = 2 ^ 2 * Int ε c E₀ ∧ (2 ^ 2 : ℝ) = 4 := ⟨(stirikratna ε c E₀ 2).1, by norm_num⟩
/-- Tlak: v času t pade na ploskev A energija I·A·t z gibalno količino I·A·t/c; vpojna ploskev prevzame vso, zrcalo dvakratno (G prej minus −G potem). Sila je sprememba gibalne količine na čas, tlak sila na ploskev.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#tlak-sevanja
besedilo: »**Gibalna količina.** Val z energijo $W$ nosi gibalno količino $W/c$. Zato na ploskev, ki ga pravokotno vpije, deluje **tlak sevanja** $p = I/c$, na zrcalo, ki ga odbije nazaj, pa $p = 2I/c$.« -/
theorem tlak (I c A t G p₁ p₂ : ℝ) (hA : 0 < A) (ht : 0 < t) (hG : G = I * A * t / c) (h1 : p₁ = (G - 0) / t / A) (h2 : p₂ = (G - -G) / t / A) : p₁ = I / c ∧ p₂ = 2 * I / c := by
  subst hG h1 h2; constructor <;> field_simp <;> ring
example := tlak 6 2 1 1 _ _ _ one_pos one_pos rfl rfl rfl
/-- Pogosta napaka: pri popolnem odboju je tlak dvakrat večji.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#tlak-odboj
besedilo: »Pri popolnem odboju nazaj je dvakrat večji, $2I/c$, ker se gibalna količina obrne.« -/
theorem tlak_odboj (I c A t G p₁ p₂ : ℝ) (hA : 0 < A) (ht : 0 < t) (hG : G = I * A * t / c) (h1 : p₁ = (G - 0) / t / A) (h2 : p₂ = (G - -G) / t / A) : p₂ = 2 * p₁ ∧ p₂ = 2 * I / c := by
  have h := tlak I c A t G p₁ p₂ hA ht hG h1 h2; exact ⟨by rw [h.1, h.2]; ring, h.2⟩
example := tlak_odboj 6 2 1 1 _ _ _ one_pos one_pos rfl rfl rfl

/-! ## Primera 1 in 2, Naloga 2 -/

/-- Amplituda iz intenzitete. -/
noncomputable def Ea (I : ℝ) : ℝ := √(2 * I / (e0 * c0'))
/-- pomozno -/ theorem ec : e0 * c0' = 2.6544292 / 10 ^ 3 := by unfold e0 c0'; norm_num
/-- Intenziteta kazalnika: moč na prerez kroga s premerom d. -/
noncomputable def Ip (W d : ℝ) : ℝ := W / (π * d ^ 2 / 4)
/-- pomozno -/ theorem i1 : 1591.5 < Ip 0.005 0.002 ∧ Ip 0.005 0.002 < 1591.7 := by
  have p := pim; have hp := pi_pos; unfold Ip
  constructor
  · rw [lt_div_iff₀ (by positivity)]; linarith [p.2]
  · rw [div_lt_iff₀ (by positivity)]; linarith [p.1]
/-- pomozno -/ theorem ea1 : 1095 < Ea (Ip 0.005 0.002) ∧ Ea (Ip 0.005 0.002) < 1095.2 := by
  have h := i1; unfold Ea; rw [ec]
  refine kor (by norm_num) ?_ ?_
  · rw [lt_div_iff₀ (by norm_num)]; norm_num; linarith [h.1]
  · rw [div_lt_iff₀ (by norm_num)]; norm_num; linarith [h.2]
/-- Primer 1, formule: E₀ = √(2I/(ε₀c)) je edina nenegativna rešitev enačbe I = ½ε₀cE₀².
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#primer-ena-formule
besedilo: »$I = \dfrac{P}{\pi d^2/4}$; $I = \tfrac{1}{2}\varepsilon_0cE_0^2$; $B_0 = \dfrac{E_0}{c}$; $p = \dfrac{I}{c}$« -/
theorem primer1_formule (W d ε c I E₀ B₀ p G t A : ℝ) (hd : 0 < d) (he : 0 < ε) (hc : 0 < c) (hE : 0 ≤ E₀) (hI : I * (π * (d / 2) ^ 2) = W) (h : I = Int ε c E₀) (hB : B₀ * c = E₀) (hA : 0 < A) (ht : 0 < t)
    (hG : G = I * A * t / c) (hp : p = (G - 0) / t / A) : I = W / (π * d ^ 2 / 4) ∧ I = 1 / 2 * ε * c * E₀ ^ 2 ∧ E₀ = √(2 * I / (ε * c)) ∧ B₀ = E₀ / c ∧ p = I / c := by
  have := pi_pos
  refine ⟨by rw [eq_div_iff (by positivity)]; linarith, h, ?_, by rw [eq_div_iff hc.ne']; exact hB, (tlak I c A t G p _ hA ht hG hp rfl).1⟩
  rw [h, Int, show 2 * (1 / 2 * ε * c * E₀ ^ 2) / (ε * c) = E₀ ^ 2 by field_simp, sqrt_sq hE]
example := primer1_formule π 2 2 1 1 1 1 1 1 1 1 two_pos two_pos one_pos zero_le_one (by ring) (by norm_num [Int]) (by norm_num) one_pos one_pos (by norm_num) (by norm_num)
/-- Primer 1, koraka 1 in 2.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#laser-intenziteta
besedilo: »Intenziteta: $I = 5{,}0 \cdot 10^{-3}/3{,}14 \cdot 10^{-6}\,\mathrm{W/m^2} \approx 1590\,\mathrm{W/m^2}$, malo več od sončne.« -/
theorem laser_int : |π * (1.0 * 10 ^ (-3 : ℤ)) ^ 2 - 3.14 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) ∧ |Ip 0.005 0.002 - 1590| < 5 ∧ 1361 < Ip 0.005 0.002 := by
  have h := i1; have p := pim; refine ⟨by rw [abs_lt]; constructor <;> norm_num <;> linarith [p.1, p.2], bl _ _ h (by norm_num) (by norm_num), by linarith [h.1]⟩
/-- Primer 1, korak 3.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#laser-elektricno
besedilo: »Amplituda iz $E_0 = \sqrt{2I/(\varepsilon_0c)}$: najprej $\varepsilon_0c \approx 8{,}854 \cdot 10^{-12} \cdot 2{,}998 \cdot 10^8 \approx 2{,}654 \cdot 10^{-3}\,\mathrm{A/V}$, nato $E_0 \approx \sqrt{3180/2{,}654 \cdot 10^{-3}}\,\mathrm{V/m} \approx 1100\,\mathrm{V/m}$.« -/
theorem laser_el : |e0 * c0' - 2.654 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ) ∧ |Ea (Ip 0.005 0.002) - 1100| < 50 := ⟨by rw [ec]; norm_num [abs_lt], bl _ _ ea1 (by norm_num) (by norm_num)⟩
/-- Primer 1, korak 4.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#laser-magnetno
besedilo: »Magnetno polje: $B_0 = 1100/2{,}998 \cdot 10^8\,\mathrm{T} \approx 3{,}7 \cdot 10^{-6}\,\mathrm{T}$, manj od desetine Zemljinega polja (okoli $50\,\mathrm{\mu T}$).« -/
theorem laser_mag : |Ea (Ip 0.005 0.002) / c0' - 3.7 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) ∧ Ea (Ip 0.005 0.002) / c0' < 50 * 10 ^ (-6 : ℤ) / 10 := by
  have h := ea1; unfold c0'; generalize Ea _ = x at *
  refine ⟨?_, by rw [div_lt_iff₀ (by norm_num)]; norm_num; linarith [h.2]⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; norm_num; constructor <;> linarith [h.1, h.2]
/-- Primer 1, korak 5.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#laser-tlak
besedilo: »Tlak na črno ploskev: $p = 1590/2{,}998 \cdot 10^8\,\mathrm{Pa} \approx 5{,}3 \cdot 10^{-6}\,\mathrm{Pa}$.« -/
theorem laser_tlak : |Ip 0.005 0.002 / c0' - 5.3 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  have h := i1; unfold c0'; generalize Ip _ _ = x at *
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; norm_num; constructor <;> linarith [h.1, h.2]
/-- Primer 1, odgovor (v kW/m², kV/m, µT, µPa).
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#laser-odgovor
besedilo: »Odgovor: $I \approx 1{,}6\,\mathrm{kW/m^2}$, $E_0 \approx 1{,}1\,\mathrm{kV/m}$, $B_0 \approx 3{,}7\,\mathrm{\mu T}$, $p \approx 5{,}3\,\mathrm{\mu Pa}$.« -/
theorem laser_odg : |Ip 0.005 0.002 / 1000 - 1.6| < 0.05 ∧ |Ea (Ip 0.005 0.002) / 1000 - 1.1| < 0.05 ∧ |Ea (Ip 0.005 0.002) / c0' - 3.7 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) ∧ |Ip 0.005 0.002 / c0' - 5.3 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  have h := i1; have g := ea1; exact ⟨by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by rw [abs_lt]; constructor <;> linarith [g.1, g.2], laser_mag.1, laser_tlak⟩
/-- Primer 2, formule: popolni odboj, sila F v času t telesu z maso m spremeni hitrost za Δv.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-formule
besedilo: »$E_0 = \sqrt{\dfrac{2I}{\varepsilon_0c}}$; $p = \dfrac{2I}{c}$; $F = pA$; $t = \dfrac{m\,\Delta v}{F}$« -/
theorem jadro_formule (ε c I E₀ A G τ p F m Δv t : ℝ) (he : 0 < ε) (hc : 0 < c) (hE : 0 ≤ E₀) (h : I = Int ε c E₀) (hA : 0 < A) (hτ : 0 < τ) (hG : G = I * A * τ / c) (hp : p = (G - -G) / τ / A) (hF : p = F / A) (hF0 : 0 < F) (ht : F * t = m * Δv) :
    E₀ = √(2 * I / (ε * c)) ∧ p = 2 * I / c ∧ F = p * A ∧ t = m * Δv / F := by
  refine ⟨?_, (tlak I c A τ G _ p hA hτ hG rfl hp).2, by rw [hF]; field_simp, by rw [eq_div_iff hF0.ne']; linarith⟩
  rw [h, Int, show 2 * (1 / 2 * ε * c * E₀ ^ 2) / (ε * c) = E₀ ^ 2 by field_simp, sqrt_sq hE]
example := jadro_formule 2 1 1 1 1 1 1 2 2 1 2 1 two_pos one_pos zero_le_one (by norm_num [Int]) one_pos one_pos (by norm_num) (by norm_num) (by norm_num) two_pos (by norm_num)
/-- pomozno -/ theorem ea2 : 1012 < Ea 1361 ∧ Ea 1361 < 1013 := by
  unfold Ea; rw [ec]; exact kor (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2, korak 1.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-polje
besedilo: »Z $\varepsilon_0c \approx 2{,}654 \cdot 10^{-3}\,\mathrm{A/V}$: $E_0 = \sqrt{2 \cdot 1361/2{,}654 \cdot 10^{-3}}\,\mathrm{V/m} \approx 1010\,\mathrm{V/m}$.« -/
theorem jadro_polje : |e0 * c0' - 2.654 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ) ∧ |Ea 1361 - 1010| < 5 := ⟨laser_el.1, bl _ _ ea2 (by norm_num) (by norm_num)⟩
/-- Primer 2, korak 2: odboj obrne gibalno količino, tlak je dvakraten.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-tlak
besedilo: »Odboj nazaj obrne gibalno količino, zato je tlak dvakrat večji kot pri vpijanju: $p = 2 \cdot 1361/2{,}998 \cdot 10^8\,\mathrm{Pa} \approx 9{,}08 \cdot 10^{-6}\,\mathrm{Pa}$.« -/
theorem jadro_tlak (A t G p₁ p₂ : ℝ) (hA : 0 < A) (ht : 0 < t) (hG : G = 1361 * A * t / c0') (h1 : p₁ = (G - 0) / t / A) (h2 : p₂ = (G - -G) / t / A) : p₂ = 2 * p₁ ∧ p₂ = 2 * 1361 / (2.998 * 10 ^ 8) ∧ |p₂ - 9.08 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  have h := tlak_odboj 1361 c0' A t G p₁ p₂ hA ht hG h1 h2; refine ⟨h.1, h.2, ?_⟩; rw [h.2, c0']; norm_num [abs_lt]
example := jadro_tlak 200 1 _ _ _ (by norm_num) one_pos rfl rfl rfl
/-- Primer 2, korak 3.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-sila
besedilo: »Sila: $F = 9{,}08 \cdot 10^{-6} \cdot 200\,\mathrm{N} \approx 1{,}82 \cdot 10^{-3}\,\mathrm{N}$.« -/
theorem jadro_sila : |2 * 1361 / c0' * 200 - 1.82 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) := by unfold c0'; norm_num [abs_lt]
/-- Primer 2, korak 4: iz sile F in zakona F·t = m·Δv; dan ima 86400 s.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-cas
besedilo: »Čas: $t = 300 \cdot 1/1{,}82 \cdot 10^{-3}\,\mathrm{s} \approx 1{,}65 \cdot 10^5\,\mathrm{s}$, okoli dva dni.« -/
theorem jadro_cas (t : ℝ) (h : 2 * 1361 / c0' * 200 * t = 300 * 1) : |t - 1.65 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ |t / 86400 - 2| < 0.1 := by
  have e : t = 300 / (2 * 1361 / c0' * 200) := by rw [eq_div_iff (by unfold c0'; norm_num)]; linarith
  rw [e, c0']; norm_num [abs_lt]
/-- pomozno -/ theorem jc : 2 * 1361 / c0' * 200 * (300 * 1 / (2 * 1361 / c0' * 200)) = 300 * 1 := mul_div_cancel₀ _ (by unfold c0'; norm_num)
example := jadro_cas _ jc
/-- Primer 2, odgovor; masa z enako težo iz F = m·9,81, leto ima 365,25 dneva.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#jadro-odgovor
besedilo: »Odgovor: $E_0 \approx 1{,}0\,\mathrm{kV/m}$, sila na jadro je okoli $1{,}8\,\mathrm{mN}$ (na Zemlji teža telesa z maso okoli $0{,}2\,\mathrm{g}$), sonda pa bi se v dveh dneh pospešila za $1\,\mathrm{m/s}$, v letu za okoli $190\,\mathrm{m/s}$.« -/
theorem jadro_odg : |Ea 1361 / 1000 - 1.0| < 0.05 ∧ |2 * 1361 / c0' * 200 * 1000 - 1.8| < 0.05 ∧ |2 * 1361 / c0' * 200 / 9.81 * 1000 - 0.2| < 0.05 ∧ |2 * 1361 / c0' * 200 / 300 * (365.25 * 86400) - 190| < 5 := by
  have h := ea2; refine ⟨by rw [abs_lt]; constructor <;> linarith [h.1, h.2], ?_, ?_, ?_⟩ <;> unfold c0' <;> norm_num [abs_lt]
/-- Naloga 2: moč, ki jo prestreže krogla s polmerom R (presek πR²). -/
noncomputable def Pz (R I : ℝ) : ℝ := π * R ^ 2 * I
/-- pomozno -/ theorem pz : 1.7354 * 10 ^ 17 < Pz (6.371 * 10 ^ 6) 1361 ∧ Pz (6.371 * 10 ^ 6) 1361 < 1.7356 * 10 ^ 17 := by
  have p := pim; unfold Pz; constructor <;> norm_num <;> linarith [p.1, p.2]
/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zemlja-moc
besedilo: »Zemlja prestreže svetlobo s prerezom kroga: $P = \pi R^2I = \pi \cdot (6{,}371 \cdot 10^6)^2 \cdot 1361\,\mathrm{W} \approx 1{,}74 \cdot 10^{17}\,\mathrm{W}$.« -/
theorem zemlja_moc : |Pz (6.371 * 10 ^ 6) 1361 - 1.74 * 10 ^ 17| < 0.005 * 10 ^ 17 := bl _ _ pz (by norm_num) (by norm_num)
/-- pomozno -/ theorem fs : 5.788 * 10 ^ 8 < Pz (6.371 * 10 ^ 6) 1361 / c0' ∧ Pz (6.371 * 10 ^ 6) 1361 / c0' < 5.79 * 10 ^ 8 := by
  have h := pz; unfold c0'; rw [lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; norm_num at h ⊢; constructor <;> linarith [h.1, h.2]
/-- Naloga 2, korak 2.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zemlja-sila
besedilo: »Sila pri vpijanju: $F_s = P/c \approx 1{,}74 \cdot 10^{17}/2{,}998 \cdot 10^8\,\mathrm{N} \approx 5{,}8 \cdot 10^8\,\mathrm{N}$.« -/
theorem zemlja_sila : |Pz (6.371 * 10 ^ 6) 1361 / c0' - 5.8 * 10 ^ 8| < 0.05 * 10 ^ 8 := bl _ _ fs (by norm_num) (by norm_num)
/-- Gravitacijska sila Sonca na Zemljo s podatki iz naloge. -/
noncomputable def Fg : ℝ := 6.674 * 10 ^ (-11 : ℤ) * (1.989 * 10 ^ 30) * (5.972 * 10 ^ 24) / (1.496 * 10 ^ 11) ^ 2
/-- pomozno -/ theorem fg : 3.542 * 10 ^ 22 < Fg ∧ Fg < 3.5424 * 10 ^ 22 := by unfold Fg; norm_num
/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zemlja-gravitacija
besedilo: »Gravitacijska sila: $F_g = GMm/r^2 \approx 6{,}674 \cdot 10^{-11} \cdot 1{,}989 \cdot 10^{30} \cdot 5{,}972 \cdot 10^{24}/(1{,}496 \cdot 10^{11})^2\,\mathrm{N} \approx 3{,}54 \cdot 10^{22}\,\mathrm{N}$.« -/
theorem zemlja_grav : |Fg - 3.54 * 10 ^ 22| < 0.005 * 10 ^ 22 := bl _ _ fg (by norm_num) (by norm_num)
/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zemlja-razmerje
besedilo: »Razmerje: $F_s/F_g \approx 1{,}6 \cdot 10^{-14}$.« -/
theorem zemlja_raz : |Pz (6.371 * 10 ^ 6) 1361 / c0' / Fg - 1.6 * 10 ^ (-14 : ℤ)| < 0.05 * 10 ^ (-14 : ℤ) := by
  have a := fs; have b := fg; have b0 : 0 < Fg := by linarith [b.1]
  generalize Pz (6.371 * 10 ^ 6) 1361 / c0' = x at *; generalize Fg = y at *
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ b0, div_lt_iff₀ b0]; norm_num at a b ⊢; constructor <;> linarith [a.1, a.2, b.1, b.2]
/-- Naloga 2, korak 5: krogla z gostoto ρ in polmerom R na razdalji r od Sonca s sijem L in maso M. Razmerje je obratno sorazmerno z ρR in od r ni odvisno; pod mejnim polmerom je večje od 1.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#majhna-telesa
besedilo: »Tlak sevanja je sorazmeren s prerezom ($\propto R^2$), gravitacija z maso ($\propto R^3$). Razmerje je zato $\propto 1/(\rho R)$: pri zelo majhnih ali zelo tankih telesih postane primerljivo z $1$. Oba prispevka padata kot $1/r^2$, zato razmerje od oddaljenosti od Sonca ni odvisno.« -/
theorem majhna (L M G c ρ R r : ℝ) (hL : 0 < L) (hM : 0 < M) (hG : 0 < G) (hc : 0 < c) (hρ : 0 < ρ) (hR : 0 < R) (hr : 0 < r) :
    Pz R (L / (4 * π * r ^ 2)) / c / (G * M * (ρ * (4 / 3 * π * R ^ 3)) / r ^ 2) = 3 * L / (16 * π * G * M * c) * (1 / (ρ * R)) ∧
      (1 ≤ 3 * L / (16 * π * G * M * c) * (1 / (ρ * R)) ↔ R ≤ 3 * L / (16 * π * G * M * c * ρ)) := by
  have := pi_pos
  refine ⟨by unfold Pz; field_simp; norm_num, ?_⟩
  rw [show 3 * L / (16 * π * G * M * c) * (1 / (ρ * R)) = 3 * L / (16 * π * G * M * c * ρ) / R by field_simp, le_div_iff₀ hR, one_mul]
example := majhna 1 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos one_pos
/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zemlja-odgovor
besedilo: »Odgovor: $P \approx 1{,}7 \cdot 10^{17}\,\mathrm{W}$, $F_s \approx 5{,}8 \cdot 10^8\,\mathrm{N}$, kar je le $1{,}6 \cdot 10^{-14}$ gravitacijske sile« -/
theorem zemlja_odg : |Pz (6.371 * 10 ^ 6) 1361 - 1.7 * 10 ^ 17| < 0.05 * 10 ^ 17 ∧ |Pz (6.371 * 10 ^ 6) 1361 / c0' - 5.8 * 10 ^ 8| < 0.05 * 10 ^ 8 ∧ |Pz (6.371 * 10 ^ 6) 1361 / c0' / Fg - 1.6 * 10 ^ (-14 : ℤ)| < 0.05 * 10 ^ (-14 : ℤ) :=
  ⟨bl _ _ pz (by norm_num) (by norm_num), zemlja_sila, zemlja_raz⟩
/-- Kviz: prerez s polmerom 0,5 mm in intenziteta.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-laser
besedilo: »Prerez je $\pi(0{,}5 \cdot 10^{-3})^2 \approx 7{,}85 \cdot 10^{-7}\,\mathrm{m^2}$, zato $I \approx 10^{-3}/7{,}85 \cdot 10^{-7} \approx 1{,}27 \cdot 10^3\,\mathrm{W/m^2}$.« -/
theorem kviz_laser : |π * (0.5 * 10 ^ (-3 : ℤ)) ^ 2 - 7.85 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧ |Ip 0.001 0.001 - 1.27 * 10 ^ 3| < 0.005 * 10 ^ 3 := by
  have p := pim; have hp := pi_pos; constructor
  · rw [abs_lt]; constructor <;> norm_num <;> linarith [p.1, p.2]
  · unfold Ip; rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> linarith [p.1, p.2]
/-- Kviz: prerez πd² namesto πd²/4 je štirikrat prevelik in da okoli 320 W/m².
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-premer
besedilo: »Vzel si premer namesto polmera v $\pi r^2$ ($\pi d^2$): prerez je bil štirikrat prevelik.« -/
theorem kviz_premer (d W : ℝ) (hd : 0 < d) : π * d ^ 2 = 4 * (π * (d / 2) ^ 2) ∧ W / (π * d ^ 2) = Ip W d / 4 ∧ |Ip 0.001 0.001 / 4 - 3.2 * 10 ^ 2| < 0.05 * 10 ^ 2 := by
  have := pi_pos; have h := abs_lt.1 kviz_laser.2
  refine ⟨by ring, by unfold Ip; field_simp, by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩
example := kviz_premer 1 1 one_pos

/-! ## Orodje: vrednosti kotnih funkcij -/

/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x`
oddaljena od Taylorjevih polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) : |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq; have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9,
      Nat.factorial]
    push_cast
    ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb; have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb; have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb; have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb; constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20; have h2 := pi_lt_d20; rw [abs_le]; constructor <;> norm_num at * <;> linarith
/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1; rw [abs_of_nonneg hq0] at ht; have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)

/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2; rw [abs_of_nonneg hq0] at ht; have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- pomozno -/ theorem sin_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (a : lo < q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  have h := abs_le.1 (sin_stopinj θ q hq h0 h1); rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem cos_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < cos (st θ) ∧ cos (st θ) < hi := by
  have h := abs_le.1 (cos_stopinj θ q hq h0 h1); rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem sin_kompl (x : ℝ) : sin (st x) = cos (st (90 - x)) := by
  rw [← cos_pi_div_two_sub]; congr 1; unfold st; ring
/-- pomozno -/ theorem sin_meja' (θ lo hi q : ℝ) (hq : q = (90 - θ) * 3.1415926536 / 180) (h0 : 33 ≤ θ) (h1 : θ ≤ 90) (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  rw [sin_kompl]; exact cos_meja _ lo hi q hq (by linarith) (by linarith) a b
/-- pomozno -/ theorem s0 : sin (st 0) = 0 := by simp [st]
/-- pomozno -/ theorem s90 : sin (st 90) = 1 := by rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]
/-- pomozno -/ theorem sin_raste {x y : ℝ} (h0 : 0 ≤ x) (h : x < y) (h1 : y ≤ 90) : sin (st x) < sin (st y) := by
  have hp := pi_pos; refine sin_lt_sin_of_lt_of_le_pi_div_two ?_ ?_ ?_ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
  · gcongr
/-- pomozno -/ theorem sin_raste_iff {x y : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 90) (hy : 0 ≤ y) (hy' : y ≤ 90) : sin (st x) < sin (st y) ↔ x < y := by
  refine ⟨fun h => ?_, fun h => sin_raste hx h hy'⟩
  by_contra hh
  rcases (not_lt.1 hh).lt_or_eq with h1 | h1
  · linarith [sin_raste hy h1 hx']
  · rw [h1] at h; exact lt_irrefl _ h
/-- pomozno -/ theorem sin_nn {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 90) : 0 ≤ sin (st x) := by
  rcases h0.lt_or_eq with h | h
  · rw [← s0]; exact (sin_raste le_rfl h h1).le
  · rw [← h, s0]
/-- pomozno -/ theorem kot {x u : ℝ} (lo hi : ℝ) (h0 : 0 ≤ x) (h9 : x ≤ 90) (h : sin (st x) = u) (l : 0 ≤ lo) (lh : lo ≤ hi) (h' : hi ≤ 90)
    (a : sin (st lo) < u) (b : u < sin (st hi)) : lo < x ∧ x < hi := by
  rw [← h] at a b; exact ⟨(sin_raste_iff l (lh.trans h') h0 h9).1 a, (sin_raste_iff h0 h9 (l.trans lh) h').1 b⟩
/-- pomozno -/ theorem cos_poz {x : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) : 0 < cos (st x) := by
  have hp := pi_pos; refine cos_pos_of_mem_Ioo ⟨?_, ?_⟩ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
/-- Kot v stopinjah z danim sinusom. -/
noncomputable def ks (u : ℝ) : ℝ := arcsin u * 180 / π
/-- Kot v stopinjah z danim tangensom. -/
noncomputable def kt (t : ℝ) : ℝ := arctan t * 180 / π
/-- pomozno -/ theorem ks_p {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ ks u ∧ ks u ≤ 90 ∧ sin (st (ks u)) = u := by
  have hp := pi_pos; have a := arcsin_nonneg.2 h0; have b := arcsin_le_pi_div_two u; refine ⟨by unfold ks; positivity, by unfold ks; rw [div_le_iff₀ hp]; linarith, ?_⟩
  rw [show st (ks u) = arcsin u by unfold st ks; field_simp, sin_arcsin (by linarith) h1]
/-- pomozno -/ theorem ks_o {u : ℝ} (h0 : 0 ≤ u) (h1 : u < 1) : ks u < 90 := by
  obtain ⟨-, b, c⟩ := ks_p h0 h1.le; refine lt_of_le_of_ne b fun e => ?_
  rw [e, s90] at c; linarith
/-- pomozno -/ theorem kt_p {t : ℝ} (h0 : 0 ≤ t) : 0 ≤ kt t ∧ kt t < 90 ∧ tan (st (kt t)) = t := by
  have hp := pi_pos; have a := arctan_nonneg.2 h0; have b := arctan_lt_pi_div_two t; refine ⟨by unfold kt; positivity, by unfold kt; rw [div_lt_iff₀ hp]; linarith, ?_⟩
  rw [show st (kt t) = arctan t by unfold st kt; field_simp, tan_arctan]
/-- Meji za kot z danim tangensom: primerjava s sinusom in kosinusom mejnih kotov.
pomozno -/
theorem ktm {t lo hi : ℝ} (h0 : 0 ≤ lo) (l : lo < 90) (h1 : 0 ≤ hi) (h : hi < 90) (a : sin (st lo) < t * cos (st lo)) (b : t * cos (st hi) < sin (st hi)) : lo < kt t ∧ kt t < hi := by
  have hp := pi_pos
  have k : ∀ x : ℝ, 0 ≤ x → x < 90 → arctan (tan (st x)) = x * π / 180 := fun x h0 h9 => by
    rw [st]; exact arctan_tan (by have : 0 ≤ x * π / 180 := by positivity
                                  linarith) (by nlinarith)
  have p1 := cos_poz h0 l; have p2 := cos_poz h1 h
  constructor
  · have := arctan_strictMono (show tan (st lo) < t by rw [tan_eq_sin_div_cos, div_lt_iff₀ p1]; exact a)
    rw [k lo h0 l] at this; unfold kt; rw [lt_div_iff₀ hp]; linarith
  · have := arctan_strictMono (show t < tan (st hi) by rw [tan_eq_sin_div_cos, lt_div_iff₀ p2]; exact b)
    rw [k hi h1 h] at this; unfold kt; rw [div_lt_iff₀ hp]; linarith
/-- pomozno -/ theorem kt_en {x t : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) (h : tan (st x) = t) : x = kt t := by
  have hp := pi_pos; subst h
  rw [kt, st, arctan_tan (by have : 0 ≤ x * π / 180 := by positivity
                             linarith) (by nlinarith)]; field_simp
/-- pomozno -/ theorem kot_eq {x y : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 90) (hy : 0 ≤ y) (hy' : y ≤ 90) (h : sin (st x) = sin (st y)) : x = y := by
  rcases lt_trichotomy x y with a | a | a
  · exact absurd h (sin_raste hx a hy').ne
  · exact a
  · exact absurd h (sin_raste hy a hx').ne'
/-- pomozno -/ theorem c0 : cos (st 0) = 1 := by simp [st]
/-- pomozno -/ theorem c90 : cos (st 90) = 0 := by rw [show st 90 = π / 2 by unfold st; ring, cos_pi_div_two]
/-- pomozno -/ theorem c30 : cos (st 30) ^ 2 = 3 / 4 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six, div_pow, sq_sqrt (by norm_num)]; norm_num
/-- pomozno -/ theorem c45 : cos (st 45) ^ 2 = 1 / 2 := by rw [show st 45 = π / 4 by unfold st; ring, cos_pi_div_four, div_pow, sq_sqrt (by norm_num)]; norm_num
/-- pomozno -/ theorem c60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/ theorem st_a (x y : ℝ) : st (x + y) = st x + st y := by unfold st; ring
/-- pomozno -/ theorem st_s (x y : ℝ) : st (x - y) = st x - st y := by unfold st; ring
/-- pomozno -/ theorem s_k (x : ℝ) : sin (st (90 - x)) = cos (st x) := by rw [sin_kompl]; congr 2; ring
/-- pomozno -/ theorem c_k (x : ℝ) : cos (st (90 - x)) = sin (st x) := (sin_kompl x).symm
/-- pomozno -/ theorem ks_b {u : ℝ} (lo hi : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) (l : 0 ≤ lo) (lh : lo ≤ hi) (h' : hi ≤ 90) {a b : ℝ} (ha : sin (st lo) < a) (hb : b < sin (st hi)) (ua : a ≤ u) (ub : u ≤ b) : lo < ks u ∧ ks u < hi := by
  obtain ⟨x, y, z⟩ := ks_p h0 h1; exact kot lo hi x y z l lh h' (ha.trans_le ua) (ub.trans_lt hb)
/-- pomozno -/ theorem kv : 48.752 < ks (1 / 1.33) ∧ ks (1 / 1.33) < 48.755 :=
  ks_b _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 48.752 0.751862 0.751864 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (sin_meja 48.755 0.751896 0.751898 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem kg : 41.809 < ks (1 / 1.5) ∧ ks (1 / 1.5) < 41.812 :=
  ks_b _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 41.809 0.666649 0.666650 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (sin_meja 41.812 0.666688 0.666689 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem kd : 24.405 < ks (1 / 2.42) ∧ ks (1 / 2.42) < 24.409 :=
  ks_b _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 24.405 0.413183 0.413185 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (sin_meja 24.409 0.413247 0.413248 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem kf : 80.566 < ks (1.46 / 1.48) ∧ ks (1.46 / 1.48) < 80.572 :=
  ks_b _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja' 80.566 0.986474 0.986476 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (sin_meja' 80.572 0.986491 0.986493 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem kb : 53.055 < kt 1.33 ∧ kt 1.33 < 53.07 := by
  have a := sin_meja 53.055 0.799212 0.799214 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 53.055 0.601047 0.601049 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 53.07 0.799369 0.799371 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 53.07 0.600838 0.600840 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])


/-! ## Odbojni in lomni zakon iz faz na meji -/

/-- Vsota treh nihanj, ki je ves čas nič: enako velja za drugi odvod.
pomozno -/
theorem osc {A B C p q s a b c : ℝ} (h : ∀ x, A * cos (p * x + a) + B * cos (q * x + b) + C * cos (s * x + c) = 0) (x : ℝ) :
    A * p ^ 2 * cos (p * x + a) + B * q ^ 2 * cos (q * x + b) + C * s ^ 2 * cos (s * x + c) = 0 := by
  have l : ∀ p a x : ℝ, HasDerivAt (fun x => p * x + a) p x := fun p a x => by simpa using ((hasDerivAt_id' x).const_mul p).add_const a
  have h1 : ∀ x, A * (-sin (p * x + a) * p) + B * (-sin (q * x + b) * q) + C * (-sin (s * x + c) * s) = 0 := fun x => by
    have d := (((l p a x).cos.const_mul A).fun_add ((l q b x).cos.const_mul B)).fun_add ((l s c x).cos.const_mul C)
    rw [show (fun x => A * cos (p * x + a) + B * cos (q * x + b) + C * cos (s * x + c)) = fun _ => 0 from funext h] at d
    exact d.unique (hasDerivAt_const x 0)
  have d := ((((l p a x).sin.fun_neg.mul_const p).const_mul A).fun_add (((l q b x).sin.fun_neg.mul_const q).const_mul B)).fun_add (((l s c x).sin.fun_neg.mul_const s).const_mul C)
  rw [show (fun x => A * (-sin (p * x + a) * p) + B * (-sin (q * x + b) * q) + C * (-sin (s * x + c) * s)) = fun _ => 0 from funext h1] at d
  linear_combination -d.unique (hasDerivAt_const x 0)
/-- Tri različna nihanja se ne morejo ves čas izničiti.
pomozno -/
theorem osc3 {A B C p q s a b c : ℝ} (h : ∀ x, A * cos (p * x + a) + B * cos (q * x + b) + C * cos (s * x + c) = 0) (x : ℝ) :
    C * (s ^ 2 - p ^ 2) * (s ^ 2 - q ^ 2) * cos (s * x + c) = 0 ∧ (s ^ 2 = p ^ 2 → B * (q ^ 2 - p ^ 2) * cos (q * x + b) = 0) ∧ (s ^ 2 = q ^ 2 → A * (p ^ 2 - q ^ 2) * cos (p * x + a) = 0) := by
  have e0 := h x; have e2 := osc h x; have e4 := osc (osc h) x
  refine ⟨by linear_combination e4 - (p ^ 2 + q ^ 2) * e2 + p ^ 2 * q ^ 2 * e0, fun g => ?_, fun g => ?_⟩
  · rw [g] at e2; linear_combination e2 - p ^ 2 * e0
  · rw [g] at e2; linear_combination e2 - q ^ 2 * e0
/-- pomozno -/ theorem osc_k {A B C P Q S : ℝ} (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0) (h : C * (S - P) * (S - Q) = 0) (h1 : S = P → B * (Q - P) = 0) (h2 : S = Q → A * (P - Q) = 0) : P = Q ∧ S = P := by
  rcases mul_eq_zero.1 h with h | h
  · have e : S = P := by have := (mul_eq_zero.1 h).resolve_left hC; linarith
    have := (mul_eq_zero.1 (h1 e)).resolve_left hB; exact ⟨by linarith, e⟩
  · have e : S = Q := by linarith
    have := (mul_eq_zero.1 (h2 e)).resolve_left hA; exact ⟨by linarith, by linarith⟩
/-- Tangencialna komponenta skupnega polja na meji (vpadni + odbiti = lomljeni) v vsaki točki x meje in ob vsakem času: frekvence so enake, komponente valovnih vektorjev vzdolž meje enake po velikosti.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#ujemanje-faz
besedilo: »izpeljavo odbojnega in lomnega zakona iz robnih pogojev (ujemanje faz);« -/
theorem faze (A B C p q s w w' w'' a b c : ℝ) (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0) (hw : 0 < w) (hw' : 0 < w') (hw'' : 0 < w'') (hp : 0 ≤ p) (hq : 0 ≤ q) (hs : 0 ≤ s)
    (h : ∀ x t, A * cos (p * x - w * t + a) + B * cos (q * x - w' * t + b) = C * cos (s * x - w'' * t + c)) : w' = w ∧ w'' = w ∧ q = p ∧ s = p := by
  have cs : ∀ {r : ℝ} {z : ℝ → ℝ}, (∃ x, z x = 1) → (∀ x, r * z x = 0) → r = 0 := fun ⟨x, hx⟩ g => by have := g x; rwa [hx, mul_one] at this
  have k1 : ∀ t, A * cos (-w * t + a) + B * cos (-w' * t + b) + -C * cos (-w'' * t + c) = 0 := fun t => by
    have := h 0 t; simp only [mul_zero, zero_sub] at this; simp only [neg_mul]; linarith
  have v : ∀ w c : ℝ, 0 < w → ∃ t, cos (-w * t + c) = 1 := fun w c h => ⟨c / w, by rw [show -w * (c / w) + c = 0 by field_simp; ring, cos_zero]⟩
  have r1 := osc_k (P := (-w) ^ 2) (Q := (-w') ^ 2) (S := (-w'') ^ 2) hA hB (neg_ne_zero.2 hC) (cs (v w'' c hw'') fun t => (osc3 k1 t).1) (fun g => cs (v w' b hw') fun t => (osc3 k1 t).2.1 g) (fun g => cs (v w a hw) fun t => (osc3 k1 t).2.2 g)
  rw [neg_sq, neg_sq, neg_sq] at r1
  have u : ∀ {x y : ℝ}, 0 ≤ x → 0 ≤ y → x ^ 2 = y ^ 2 → x = y := fun hx hy g => (pow_left_inj₀ hx hy two_ne_zero).1 g
  have k2 : ∀ t x, A * cos (p * x + (a - w * t)) + B * cos (q * x + (b - w' * t)) + -C * cos (s * x + (c - w'' * t)) = 0 := fun t x => by
    have := h x t; rw [show p * x + (a - w * t) = p * x - w * t + a by ring, show q * x + (b - w' * t) = q * x - w' * t + b by ring, show s * x + (c - w'' * t) = s * x - w'' * t + c by ring]; linarith
  have v' : ∀ (r w c : ℝ), 0 < w → ∃ t, cos (r * 0 + (c - w * t)) = 1 := fun r w c h => ⟨c / w, by rw [show r * 0 + (c - w * (c / w)) = 0 by field_simp; ring, cos_zero]⟩
  have r2 := osc_k (P := p ^ 2) (Q := q ^ 2) (S := s ^ 2) hA hB (neg_ne_zero.2 hC) (cs (v' s w'' c hw'') fun t => (osc3 (k2 t) 0).1) (fun g => cs (v' q w' b hw') fun t => (osc3 (k2 t) 0).2.1 g) (fun g => cs (v' p w a hw) fun t => (osc3 (k2 t) 0).2.2 g)
  exact ⟨(u hw.le hw'.le r1.1).symm, u hw''.le hw.le r1.2, (u hp hq r2.1).symm, u hs hp r2.2⟩
example := faze 1 1 2 1 1 1 1 1 1 0 0 0 one_ne_zero one_ne_zero two_ne_zero one_pos one_pos one_pos zero_le_one zero_le_one zero_le_one (fun x t => by ring)
/-- Lomni zakon: iz snovi n₁ pod kotom x v snov n₂ pod kotom y. -/
def Lom (n₁ n₂ x y : ℝ) : Prop := n₁ * sin (st x) = n₂ * sin (st y)
/-- s-komponenta: E je vzporeden z mejo, zato 1 + r = t; tangencialni H (∝ n·E·cos) je zvezen. -/
def MejaS (n₁ n₂ x y r t : ℝ) : Prop := 1 + r = t ∧ n₁ * cos (st x) * (1 - r) = n₂ * cos (st y) * t
/-- p-komponenta: H (∝ n·E) je vzporeden z mejo in zvezen, zvezna je tudi tangencialna komponenta E. -/
def MejaP (n₁ n₂ x y r t : ℝ) : Prop := n₁ * (1 + r) = n₂ * t ∧ cos (st x) * (1 - r) = cos (st y) * t
/-- Kota sta na območju: vpadni med 0° in 90°, lomni pod 90°; velja lomni zakon. -/
structure Odboj (n₁ n₂ x y : ℝ) : Prop where
  h1 : 0 < n₁
  h2 : 0 < n₂
  x0 : 0 < x
  x9 : x < 90
  y0 : 0 ≤ y
  y9 : y < 90
  lom : Lom n₁ n₂ x y
/-- pomozno -/ theorem Odboj.poz {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) : 0 < sin (st x) ∧ 0 < cos (st x) ∧ 0 < sin (st y) ∧ 0 < cos (st y) := by
  obtain ⟨h1, h2, x0, x9, y0, y9, l⟩ := o
  have a := sin_raste le_rfl x0 x9.le; rw [s0] at a
  have b : 0 < n₂ * sin (st y) := by rw [← l]; positivity
  exact ⟨a, cos_poz x0.le x9, pos_of_mul_pos_right b h2.le, cos_poz y0 y9⟩
/-- pomozno -/ theorem Odboj.vs {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) : 0 < sin (st (x + y)) ∧ 0 < cos (st (x - y)) := by
  obtain ⟨a, b, c, d⟩ := o.poz; rw [st_a, st_s, sin_add, cos_sub]; constructor <;> positivity
/-- pomozno -/ theorem fr_p {n₁ n₂ x y r t : ℝ} (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) : r * (sin (st (x + y)) * cos (st (x - y))) = sin (st (x - y)) * cos (st (x + y)) := by
  obtain ⟨e, f⟩ := h; have l := o.lom; unfold Lom at l
  have q := sin_sq_add_cos_sq (st x); have q' := sin_sq_add_cos_sq (st y)
  have k : n₁ * (r * (sin (st x) * cos (st x) + sin (st y) * cos (st y)) - (sin (st x) * cos (st x) - sin (st y) * cos (st y))) = 0 := by
    linear_combination -cos (st x) * (1 - r) * l - n₂ * sin (st y) * f + sin (st y) * cos (st y) * e
  have k' : r * (sin (st x) * cos (st x) + sin (st y) * cos (st y)) = sin (st x) * cos (st x) - sin (st y) * cos (st y) := by
    rcases mul_eq_zero.1 k with k | k
    · exact absurd k o.h1.ne'
    · linarith
  rw [st_a, st_s, sin_add, cos_sub, sin_sub, cos_add]
  linear_combination k' + sin (st x) * cos (st x) * (r - 1) * q' + sin (st y) * cos (st y) * (r + 1) * q
/-- pomozno -/ theorem x_ne_y {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) (hn : n₁ ≠ n₂) : x ≠ y := by
  rintro rfl; exact hn (mul_right_cancel₀ o.poz.1.ne' o.lom)
/-- pomozno -/ theorem sin_raz {x y : ℝ} (x0 : 0 ≤ x) (x9 : x < 90) (y0 : 0 ≤ y) (y9 : y < 90) (h : sin (st (x - y)) = 0) : x = y := by
  rcases le_total x y with a | a
  · have := kot_eq (x := y - x) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, ← neg_eq_zero, ← sin_neg, ← h]; congr 1; unfold st; ring)
    linarith
  · have := kot_eq (x := x - y) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, h])
    linarith
/-- pomozno -/ theorem cos_vs {x y : ℝ} (x0 : 0 ≤ x) (x9 : x < 90) (y0 : 0 ≤ y) (y9 : y < 90) : cos (st (x + y)) = 0 ↔ x + y = 90 := by
  constructor
  · intro h
    rcases le_total (x + y) 90 with a | a
    · have := kot_eq (x := 90 - (x + y)) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, ← h, s_k])
      linarith
    · have := kot_eq (x := x + y - 90) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by
        rw [s0, ← neg_eq_zero, ← sin_neg, show -st (x + y - 90) = st (90 - (x + y)) by unfold st; ring, s_k, h])
      linarith
  · intro h; rw [h, c90]
/-- Valovanja na meji: v snovi n je valovno število nω/c, komponenta vzdolž meje pa nω/c·sin kota; vsota vpadnega in odbitega nihanja je v vsaki točki meje in ob vsakem času enaka lomljenemu. -/
structure Meja (n₁ n₂ c α α' β : ℝ) : Prop where
  n1 : 0 < n₁
  n2 : 0 < n₂
  cp : 0 < c
  a0 : 0 ≤ α ∧ α ≤ 90
  b0 : 0 ≤ α' ∧ α' ≤ 90
  g0 : 0 ≤ β ∧ β ≤ 90
  pog : ∃ A B C w w' w'' a b d : ℝ, A ≠ 0 ∧ B ≠ 0 ∧ C ≠ 0 ∧ 0 < w ∧ 0 < w' ∧ 0 < w'' ∧ ∀ x t, A * cos (n₁ * w / c * sin (st α) * x - w * t + a) + B * cos (n₁ * w' / c * sin (st α') * x - w' * t + b) =
    C * cos (n₂ * w'' / c * sin (st β) * x - w'' * t + d)
/-- Dokaz v lekciji: iz ujemanja faz sledita odbojni in lomni zakon.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#lomni-zakon-dokaz
besedilo: »To je mogoče le, če imajo vsi trije valovi na meji enako frekvenco in enako fazo $\vec{k}\cdot\vec{r}$ za vse točke meje. Komponente valovnih vektorjev vzdolž meje so zato enake: $k_1\sin\alpha = k_1\sin\alpha' = k_2\sin\beta$. Ker je $k = n\omega/c$, sledita $\alpha' = \alpha$ in $n_1\sin\alpha = n_2\sin\beta$. $\square$« -/
theorem lomni_dokaz (n₁ n₂ c α α' β : ℝ) (h : Meja n₁ n₂ c α α' β) : ∃ w, 0 < w ∧ n₁ * w / c * sin (st α) = n₁ * w / c * sin (st α') ∧ n₁ * w / c * sin (st α') = n₂ * w / c * sin (st β) ∧ α' = α ∧ n₁ * sin (st α) = n₂ * sin (st β) := by
  obtain ⟨n1, n2, cp, a0, b0, g0, A, B, C, w, w', w'', a, b, d, hA, hB, hC, h1, h2, h3, e⟩ := h
  have s1 := sin_nn a0.1 a0.2; have s2 := sin_nn b0.1 b0.2; have s3 := sin_nn g0.1 g0.2
  obtain ⟨rfl, rfl, q, s⟩ := faze A B C _ _ _ w w' w'' a b d hA hB hC h1 h2 h3 (by positivity) (by positivity) (by positivity) e
  have t0 : w'' / c ≠ 0 := by positivity
  have k : n₁ * sin (st α) = n₂ * sin (st β) := mul_left_cancel₀ t0 (by linear_combination -s)
  refine ⟨_, h1, q.symm, by rw [q, s], ?_, k⟩
  have : n₁ * w'' / c ≠ 0 := by positivity
  exact kot_eq b0.1 b0.2 a0.1 a0.2 (mul_left_cancel₀ this q)
/-- pomozno -/ theorem m_vz : Meja 1 2 1 90 90 30 := ⟨one_pos, two_pos, one_pos, by norm_num, by norm_num, by norm_num, 1, 1, 2, 1, 1, 1, 0, 0, 0, one_ne_zero, one_ne_zero, two_ne_zero, one_pos, one_pos, one_pos, fun x t => by
  rw [s90, sin_kompl, show (90 : ℝ) - 30 = 60 by norm_num, c60]; ring_nf⟩
example := lomni_dokaz 1 2 1 90 90 30 m_vz
/-- Odbojni in lomni zakon.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#lomni-zakon
besedilo: »$$n_1\sin\alpha = n_2\sin\beta.$$« -/
theorem lomni (n₁ n₂ c α α' β : ℝ) (h : Meja n₁ n₂ c α α' β) : α' = α ∧ n₁ * sin (st α) = n₂ * sin (st β) := by obtain ⟨w, -, -, -, a, b⟩ := lomni_dokaz _ _ _ _ _ _ h; exact ⟨a, b⟩
example := lomni 1 2 1 90 90 30 m_vz
/-- Izrek, prvi del.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#odbojni-zakon
besedilo: »**Izrek (odbojni in lomni zakon).** Velja $\alpha' = \alpha$ in« -/
theorem odbojni (n₁ n₂ c α α' β : ℝ) (h : Meja n₁ n₂ c α α' β) : α' = α := (lomni n₁ n₂ c α α' β h).1
example := odbojni 1 2 1 90 90 30 m_vz

/-! ## Odbojnost -/

/-- Odbojnost pri pravokotnem vpadu. -/
noncomputable def Rn (n₁ n₂ : ℝ) : ℝ := ((n₁ - n₂) / (n₁ + n₂)) ^ 2
/-- Naloga 3, korak 2: H = B/µ₀ in B = E/v = nE/c; odbiti val se širi nazaj, zato ima H nasprotno smer. Zveznost H da n₁(E₀ − E_r) = n₂E_t.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#zveznost-polj
besedilo: »Zveznost $E$: $E_0 + E_r = E_t$. Zveznost $H$ ($H = nE/(\mu_0c)$, odbiti val ima nasprotno smer): $n_1(E_0 - E_r) = n_2E_t$.« -/
theorem zveznost (m c n₁ n₂ E₀ Er Et H₀ Hr Ht : ℝ) (hm : 0 < m) (hc : 0 < c) (h0 : H₀ = E₀ / (c / n₁) / m) (hr : Hr = Er / (c / n₁) / m) (ht : Ht = Et / (c / n₂) / m) (hE : E₀ + Er = Et) (hH : H₀ - Hr = Ht) :
    H₀ = n₁ * E₀ / (m * c) ∧ E₀ + Er = Et ∧ n₁ * (E₀ - Er) = n₂ * Et := by
  refine ⟨by rw [h0]; field_simp, hE, ?_⟩; rw [h0, hr, ht] at hH; field_simp at hH; linarith
example := zveznost 1 1 1 3 2 (-1) 1 2 (-1) 3 one_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#odbojnost-izpeljava
besedilo: »Iz obeh: $r = E_r/E_0 = (n_1 - n_2)/(n_1 + n_2)$; odbojnost $R = r^2$ (intenziteti sta v isti snovi, zato le kvadrat).« -/
theorem odbojnost_izp (ε c n₁ n₂ E₀ Er Et : ℝ) (he : 0 < ε) (hc : 0 < c) (h1 : 0 < n₁) (h2 : 0 < n₂) (hE : E₀ ≠ 0) (a : E₀ + Er = Et) (b : n₁ * (E₀ - Er) = n₂ * Et) :
    Er / E₀ = (n₁ - n₂) / (n₁ + n₂) ∧ Int (ε * n₁ ^ 2) (c / n₁) Er / Int (ε * n₁ ^ 2) (c / n₁) E₀ = (Er / E₀) ^ 2 := by
  refine ⟨?_, by unfold Int; field_simp⟩; rw [div_eq_div_iff hE (by positivity)]; rw [← a] at b; linarith
example := odbojnost_izp 1 1 1 3 2 (-1) 1 one_pos one_pos one_pos (by norm_num) two_ne_zero (by norm_num) (by norm_num)
/-- Razlaga: delež odbite intenzitete pri pravokotnem vpadu.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#odbojnost-pravokotno
besedilo: »$$R = \left(\frac{n_1 - n_2}{n_1 + n_2}\right)^2.$$« -/
theorem odbojnost_prav (ε c n₁ n₂ E₀ Er Et : ℝ) (he : 0 < ε) (hc : 0 < c) (h1 : 0 < n₁) (h2 : 0 < n₂) (hE : E₀ ≠ 0) (a : E₀ + Er = Et) (b : n₁ * (E₀ - Er) = n₂ * Et) :
    Int (ε * n₁ ^ 2) (c / n₁) Er / Int (ε * n₁ ^ 2) (c / n₁) E₀ = ((n₁ - n₂) / (n₁ + n₂)) ^ 2 := by
  have h := odbojnost_izp ε c n₁ n₂ E₀ Er Et he hc h1 h2 hE a b; rw [h.2, h.1]
example := odbojnost_prav 1 1 1 3 2 (-1) 1 one_pos one_pos one_pos (by norm_num) two_ne_zero (by norm_num) (by norm_num)
/-- Razlaga: zrak–steklo.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#steklo-stiri-odstotke
besedilo: »Za mejo zrak–steklo ($n = 1{,}50$) je $R = 0{,}04$: steklo odbije $4\,\%$ svetlobe na vsaki površini.« -/
theorem steklo4 : Rn 1 1.50 = 0.04 ∧ Rn 1.50 1 = 0.04 := by unfold Rn; norm_num
/-- Naloga 3, korak 4.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#steklo-voda
besedilo: »Zrak–steklo: $R = (0{,}50/2{,}50)^2 = 0{,}040$; zrak–voda: $R = (0{,}33/2{,}33)^2 \approx 0{,}020$.« -/
theorem steklo_voda : Rn 1 1.50 = (0.50 / 2.50) ^ 2 ∧ Rn 1 1.50 = 0.040 ∧ Rn 1 1.33 = (0.33 / 2.33) ^ 2 ∧ |Rn 1 1.33 - 0.020| < 0.0005 := by unfold Rn; norm_num [abs_lt]
/-- Naloga 3, korak 5: na vsaki od dveh površin gre skozi 1 − R.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#steklena-plosca
besedilo: »Plošča: na vsaki površini gre skozi $96\,\%$, skupaj $0{,}96^2 \approx 0{,}922$, torej okoli $92\,\%$.« -/
theorem plosca : 1 - Rn 1 1.50 = 0.96 ∧ (1 - Rn 1 1.50) * (1 - Rn 1.50 1) = 0.96 ^ 2 ∧ |(0.96 : ℝ) ^ 2 - 0.922| < 0.0005 := by unfold Rn; norm_num [abs_lt]
/-- Uporaba: deset površin z odbojnostjo 4 %.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#deset-povrsin
besedilo: »objektiv z desetimi površinami izgubil dobro tretjino svetlobe ($1 - 0{,}96^{10} \approx 0{,}34$)« -/
theorem deset : 1 - (1 - Rn 1 1.50) ^ 10 = 1 - 0.96 ^ 10 ∧ |(1 - 0.96 ^ 10 : ℝ) - 0.34| < 0.005 ∧ (1 : ℝ) / 3 < 1 - 0.96 ^ 10 := by unfold Rn; norm_num [abs_lt]
/-- Kviz: 20 % je amplitudni koeficient, odbojnost je njegov kvadrat.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-amplitudni
besedilo: »To je amplitudni odbojni koeficient $r = 0{,}5/2{,}5$; odbojnost je njegov kvadrat.« -/
theorem kviz_ampl : |(1 - 1.5) / (1 + 1.5)| = (0.5 / 2.5 : ℝ) ∧ (0.5 / 2.5 : ℝ) = 0.20 ∧ Rn 1 1.5 = (0.5 / 2.5) ^ 2 ∧ Rn 1 1.5 ≠ 0.20 := by unfold Rn; norm_num [abs_of_neg, abs_div]
/-- Kviz: razlika lomnih količnikov 0,5 ni odbojnost.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-razlika
besedilo: »Razlika lomnih količnikov ni delež odbite svetlobe; uporabi Fresnelovo formulo.« -/
theorem kviz_razlika : (1.50 - 1 : ℝ) = 0.50 ∧ Rn 1 1.50 ≠ 1.50 - 1 := by unfold Rn; norm_num
/-- Kviz: 0,2² = 0,04.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-odbojnost
besedilo: »$R = ((1{,}50 - 1)/(1{,}50 + 1))^2 = 0{,}2^2 = 0{,}04$.« -/
theorem kviz_odb : ((1.50 - 1) / (1.50 + 1) : ℝ) ^ 2 = 0.2 ^ 2 ∧ Rn 1 1.50 = 0.2 ^ 2 ∧ (0.2 ^ 2 : ℝ) = 0.04 := by unfold Rn; norm_num
/-- Amplitudni koeficient na meji a–b pri pravokotnem vpadu. -/
noncomputable def ra (a b : ℝ) : ℝ := (a - b) / (a + b)
/-- Protiodbojna prevleka: odboja s fazo φ in φ + π (dodatna pot 2d v snovi z n_p) se izničita, ko sta enako močna; debelina λ/(4n_p) za λ = 550 nm.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#protiodbojna-prevleka
besedilo: »Enaka moč zahteva $n_p = \sqrt{n_1n_2} = \sqrt{1{,}50} \approx 1{,}225$; protifaza zahteva (oba odboja dobita enak fazni skok $\pi$, ker $n$ na obeh mejah naraste) dodatno pot $2d = \lambda/(2n_p)$, torej $d = \lambda/(4n_p) \approx 550/(4 \cdot 1{,}225)\,\mathrm{nm} \approx 112\,\mathrm{nm}$.« -/
theorem prevleka (n₁ n₂ np l d : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hp : 0 < np) (hl : 0 < l) : (ra n₁ np = ra np n₂ ↔ np = √(n₁ * n₂)) ∧ (2 * d = l / (2 * np) ↔ d = l / (4 * np)) ∧ (2 * π * np * (2 * d) / l = π ↔ 2 * d = l / (2 * np)) ∧
    (ra n₁ np = ra np n₂ → ∀ φ, ra n₁ np * cos φ + ra np n₂ * cos (φ + π) = 0) ∧ |√(1 * 1.50) - 1.225| < 0.0005 ∧ |550 / (4 * √(1 * 1.50)) - 112| < 0.5 := by
  have pp := pi_pos
  have s := kor (x := 1 * 1.50) (lo := 1.2247) (hi := 1.2248) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, ?_, fun h φ => by rw [h, cos_add_pi]; ring, bl _ _ s (by norm_num) (by norm_num), ?_⟩
  · unfold ra; rw [div_eq_div_iff (by positivity) (by positivity)]
    constructor
    · intro h; rw [eq_comm, sqrt_eq_iff_mul_self_eq (by positivity) hp.le]; linarith
    · intro h; have : np * np = n₁ * n₂ := by rw [h]; exact mul_self_sqrt (by positivity)
      linarith
  · rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · rw [div_eq_iff hl.ne', eq_div_iff (by positivity)]
    constructor <;> intro h
    · exact mul_left_cancel₀ pp.ne' (by linear_combination h)
    · linear_combination π * h
  · generalize √(1 * 1.50) = r at *; have r0 : 0 < 4 * r := by linarith [s.1]
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ r0, div_lt_iff₀ r0]; constructor <;> linarith [s.1, s.2]
example := prevleka 1 1.5 1.38 550 100 one_pos (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 3, odgovor; za MgF₂ se amplitudi obeh odbojev pri debelini četrt valovne dolžine odštejeta.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#prevleka-odgovor
besedilo: »Odgovor: $R = 4{,}0\,\%$ za steklo, $2{,}0\,\%$ za vodo; plošča prepusti okoli $92\,\%$; prevleka z $n \approx 1{,}22$ in debelino okoli $112\,\mathrm{nm}$ (v praksi $\mathrm{MgF_2}$ z $n = 1{,}38$, ki odboj zmanjša na okoli $1{,}4\,\%$).« -/
theorem prevleka_odg : Rn 1 1.50 = 0.040 ∧ |Rn 1 1.33 - 0.020| < 0.0005 ∧ |(1 - Rn 1 1.50) * (1 - Rn 1.50 1) - 0.92| < 0.005 ∧ |√(1 * 1.50) - 1.22| < 0.005 ∧ |550 / (4 * √(1 * 1.50)) - 112| < 0.5 ∧ |(ra 1 1.38 - ra 1.38 1.50) ^ 2 - 0.014| < 0.0005 := by
  have s := kor (x := 1 * 1.50) (lo := 1.2247) (hi := 1.2248) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨steklo_voda.2.1, steklo_voda.2.2.2, by unfold Rn; norm_num [abs_lt], bl _ _ s (by norm_num) (by norm_num), (prevleka 1 1.5 1.38 550 100 one_pos (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.2, by unfold ra; norm_num [abs_lt]⟩
/-- Brewstrov izrek: za različni snovi je odboj p-komponente nič natanko tedaj, ko sta odbiti in lomljeni žarek pravokotna, in natanko tedaj, ko je tan θ₁ = n₂/n₁.
pomozno -/
theorem brewster (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (hn : n₁ ≠ n₂) : (r = 0 ↔ tan (st x) = n₂ / n₁) ∧ (r = 0 ↔ x + y = 90) := by
  have k := fr_p o h; obtain ⟨a, b⟩ := o.vs; obtain ⟨s1, c1, s2, c2⟩ := o.poz; have l := o.lom; unfold Lom at l
  have A : r = 0 ↔ x + y = 90 := by
    rw [← cos_vs o.x0.le o.x9 o.y0 o.y9]
    constructor
    · intro e; rw [e, zero_mul] at k
      exact (mul_eq_zero.1 k.symm).resolve_left fun e => x_ne_y o hn (sin_raz o.x0.le o.x9 o.y0 o.y9 e)
    · intro e; rw [e, mul_zero] at k; exact (mul_eq_zero.1 k).resolve_right (by positivity)
  refine ⟨A.trans ?_, A⟩
  rw [tan_eq_sin_div_cos, div_eq_div_iff c1.ne' o.h1.ne']
  constructor
  · intro e; rw [show y = 90 - x by linarith, s_k] at l; linarith
  · intro e
    have : sin (st y) = sin (st (90 - x)) := by rw [s_k]; refine mul_left_cancel₀ o.h2.ne' ?_; linarith
    have := kot_eq o.y0 o.y9.le (by linarith [o.x9]) (by linarith [o.x0]) this; linarith
/-- Zgled: pri kotu kt(n₂/n₁) so vsi pogoji izpolnjeni, r = 0.
pomozno -/
theorem brew_obst (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : Odboj n₁ n₂ (kt (n₂ / n₁)) (90 - kt (n₂ / n₁)) ∧ MejaP n₁ n₂ (kt (n₂ / n₁)) (90 - kt (n₂ / n₁)) 0 (n₁ / n₂) := by
  have q : 0 < n₂ / n₁ := by positivity
  obtain ⟨a, b, c⟩ := kt_p q.le
  have a' : 0 < kt (n₂ / n₁) := lt_of_le_of_ne a fun e => by rw [← e] at c; simp [st] at c; exact absurd c (by positivity)
  have p := cos_poz a b
  rw [tan_eq_sin_div_cos, div_eq_div_iff p.ne' h1.ne'] at c
  refine ⟨⟨h1, h2, a', b, by linarith, by linarith, by unfold Lom; rw [s_k]; linarith⟩, by field_simp; norm_num, ?_⟩
  rw [c_k, sub_zero, mul_one]; field_simp; linarith
/-- pomozno -/ theorem o_vz : Odboj 1 1.5 (kt (1.5 / 1)) (90 - kt (1.5 / 1)) := (brew_obst 1 1.5 one_pos (by norm_num)).1
/-- pomozno -/ theorem p_vz : MejaP 1 1.5 (kt (1.5 / 1)) (90 - kt (1.5 / 1)) 0 (1 / 1.5) := (brew_obst 1 1.5 one_pos (by norm_num)).2
/-- pomozno -/ theorem s_vz (n₁ n₂ x y : ℝ) (o : Odboj n₁ n₂ x y) : MejaS n₁ n₂ x y ((n₁ * cos (st x) - n₂ * cos (st y)) / (n₁ * cos (st x) + n₂ * cos (st y))) (1 + (n₁ * cos (st x) - n₂ * cos (st y)) / (n₁ * cos (st x) + n₂ * cos (st y))) := by
  have := o.h1; have := o.h2; obtain ⟨-, a, -, b⟩ := o.poz
  have p : 0 < n₁ * cos (st x) + n₂ * cos (st y) := by positivity
  refine ⟨rfl, ?_⟩; field_simp; ring
example := brewster 1 1.5 _ _ _ _ o_vz p_vz (by norm_num)
/-- Brewstrov kot: odbiti in lomljeni žarek pravokotna, p-komponenta se ne odbije, s-komponenta (pravokotna na vpadno ravnino) pa se.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#brewstrov-kot
besedilo: »Pri vpadnem kotu $\tan\alpha_B = n_2/n_1$ sta odbiti in lomljeni žarek pravokotna, odbije pa se le svetloba, polarizirana pravokotno na vpadno ravnino. Odbita svetloba je tedaj popolnoma polarizirana.« -/
theorem brewster_kot (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) (h : tan (st x) = n₂ / n₁) :
    x + y = 90 ∧ (∀ A B, (rs * A, rp * B) = (rs * A, 0)) ∧ rs ≠ 0 := by
  have b := brewster _ _ _ _ _ _ o hp hn; have r0 := b.1.2 h
  refine ⟨b.2.1 r0, fun A B => by rw [r0, zero_mul], fun e => hn ?_⟩
  obtain ⟨c, d⟩ := hs; rw [e] at c d; rw [← c] at d
  have l := o.lom; unfold Lom at l; have := sin_sq_add_cos_sq (st x); have := sin_sq_add_cos_sq (st y)
  have q : n₁ ^ 2 = n₂ ^ 2 := by
    have d1 : n₁ * cos (st x) = n₂ * cos (st y) := by linarith
    have a1 : (n₁ * sin (st x)) ^ 2 + (n₁ * cos (st x)) ^ 2 = (n₂ * sin (st y)) ^ 2 + (n₂ * cos (st y)) ^ 2 := by rw [l, d1]
    linear_combination a1 - n₁ ^ 2 * sin_sq_add_cos_sq (st x) + n₂ ^ 2 * sin_sq_add_cos_sq (st y)
  exact (pow_left_inj₀ o.h1.le o.h2.le two_ne_zero).1 q
example := brewster_kot 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num) (kt_p (by norm_num)).2.2
/-- Poševni vpad: Fresnelovi enačbi, izpeljani iz pogojev na meji.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#fresnelovi-enacbi
besedilo: »$$r_s = \frac{n_1\cos\alpha - n_2\cos\beta}{n_1\cos\alpha + n_2\cos\beta}, \qquad r_p = \frac{n_2\cos\alpha - n_1\cos\beta}{n_2\cos\alpha + n_1\cos\beta}.$$« -/
theorem fresnel (n₁ n₂ x y rs ts rp tp : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hx : 0 < cos (st x)) (hy : 0 < cos (st y)) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) :
    rs = (n₁ * cos (st x) - n₂ * cos (st y)) / (n₁ * cos (st x) + n₂ * cos (st y)) ∧ rp = (n₂ * cos (st x) - n₁ * cos (st y)) / (n₂ * cos (st x) + n₁ * cos (st y)) := by
  obtain ⟨a, b⟩ := hs; obtain ⟨c, d⟩ := hp
  constructor
  · rw [eq_div_iff (by positivity)]; rw [← a] at b; linarith
  · rw [eq_div_iff (by positivity)]; linear_combination cos (st y) * c - n₂ * d
example := fresnel 1 1.5 _ _ _ _ _ _ one_pos (by norm_num) o_vz.poz.2.1 o_vz.poz.2.2.2 (s_vz _ _ _ _ o_vz) p_vz
/-- Kosinus lomnega kota iz lomnega zakona. -/
noncomputable def cb (n₁ n₂ x : ℝ) : ℝ := √(1 - (n₁ / n₂ * sin (st x)) ^ 2)
/-- pomozno -/ theorem cb_ok {n₁ n₂ x y : ℝ} (h2 : 0 < n₂) (h : 0 ≤ cos (st y)) (l : Lom n₁ n₂ x y) : cos (st y) = cb n₁ n₂ x := by
  unfold Lom at l; have := sin_sq_add_cos_sq (st y)
  rw [cb, show n₁ / n₂ * sin (st x) = sin (st y) by rw [div_mul_eq_mul_div, l]; field_simp, show 1 - sin (st y) ^ 2 = cos (st y) ^ 2 by linarith, sqrt_sq h]
/-- Posledice: pravokotni vpad da Rn, r_p = 0 je Brewstrov kot, pri drsnem vpadu iz redkejše snovi gresta obe odbojnosti proti 1 (cos β je iz lomnega zakona).
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#fresnel-posledice
besedilo: »Pri $\alpha = 0$ obe dasta formulo iz Razlage. Koeficient $r_p$ je nič, ko je $n_2\cos\alpha = n_1\cos\beta$; skupaj z lomnim zakonom to da $\alpha + \beta = 90^\circ$ in $\tan\alpha_B = n_2/n_1$ – Brewstrov kot. Pri vpadu skoraj vzporedno s površino gre $R$ za obe polarizaciji proti $1$« -/
theorem fresnel_posl (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) :
    ((n₁ * cos (st 0) - n₂ * cos (st 0)) / (n₁ * cos (st 0) + n₂ * cos (st 0))) ^ 2 = Rn n₁ n₂ ∧ ((n₂ * cos (st 0) - n₁ * cos (st 0)) / (n₂ * cos (st 0) + n₁ * cos (st 0))) ^ 2 = Rn n₁ n₂ ∧
      (∀ x y r t, Odboj n₁ n₂ x y → MejaP n₁ n₂ x y r t → (r = 0 ↔ n₂ * cos (st x) = n₁ * cos (st y)) ∧ (n₁ ≠ n₂ → r = 0 → x + y = 90 ∧ tan (st x) = n₂ / n₁)) ∧
        (∀ x y, 0 ≤ cos (st y) → Lom n₁ n₂ x y → cos (st y) = cb n₁ n₂ x) ∧
          (n₁ < n₂ → Tendsto (fun x => ((n₁ * cos (st x) - n₂ * cb n₁ n₂ x) / (n₁ * cos (st x) + n₂ * cb n₁ n₂ x)) ^ 2) (𝓝 90) (𝓝 1) ∧ Tendsto (fun x => ((n₂ * cos (st x) - n₁ * cb n₁ n₂ x) / (n₂ * cos (st x) + n₁ * cb n₁ n₂ x)) ^ 2) (𝓝 90) (𝓝 1)) := by
  refine ⟨by rw [c0, Rn]; simp, by rw [c0, Rn]; simp only [mul_one]; rw [div_pow, div_pow]; congr 1 <;> ring, fun x y r t o h => ⟨?_, fun hn e => ?_⟩, fun x y a l => cb_ok h2 a l, fun h => ?_⟩
  · have a := o.poz; obtain ⟨c, d⟩ := h
    have k : r * (n₂ * cos (st x) + n₁ * cos (st y)) = n₂ * cos (st x) - n₁ * cos (st y) := by linear_combination cos (st y) * c - n₂ * d
    have q : 0 < n₂ * cos (st x) + n₁ * cos (st y) := by have := a.2.1; have := a.2.2.2; positivity
    constructor
    · intro e; rw [e, zero_mul] at k; linarith
    · intro e; exact (mul_eq_zero.1 (k.trans (sub_eq_zero.2 e))).resolve_right q.ne'
  · have b := brewster _ _ _ _ _ _ o h hn; exact ⟨b.2.1 e, b.1.1 e⟩
  · have hst : Continuous st := by unfold st; fun_prop
    have c1 : Continuous fun x => cos (st x) := continuous_cos.comp hst
    have c2 : Continuous (cb n₁ n₂) := by unfold cb; exact continuous_sqrt.comp (continuous_const.sub ((continuous_const.mul (continuous_sin.comp hst)).pow 2))
    have q : 0 < cb n₁ n₂ 90 := by
      unfold cb; rw [s90, mul_one]; have a : n₁ / n₂ < 1 := by rw [div_lt_one h2]; exact h
      have b : 0 < n₁ / n₂ := by positivity
      exact sqrt_pos.2 (by nlinarith)
    have g : ∀ a b : ℝ, 0 < b → Tendsto (fun x => ((a * cos (st x) - b * cb n₁ n₂ x) / (a * cos (st x) + b * cb n₁ n₂ x)) ^ 2) (𝓝 90) (𝓝 1) := fun a b hb => by
      have c3 : Continuous fun x => a * cos (st x) - b * cb n₁ n₂ x := (continuous_const.mul c1).sub (continuous_const.mul c2)
      have c4 : Continuous fun x => a * cos (st x) + b * cb n₁ n₂ x := (continuous_const.mul c1).add (continuous_const.mul c2)
      have t := (c3.tendsto 90).div (c4.tendsto 90) (by rw [c90, mul_zero, zero_add]; positivity)
      have v : ((a * cos (st 90) - b * cb n₁ n₂ 90) / (a * cos (st 90) + b * cb n₁ n₂ 90)) ^ 2 = 1 := by rw [c90, mul_zero, zero_add, zero_sub, neg_div, div_self (by positivity), neg_one_sq]
      rw [← v]; exact t.pow 2
    exact ⟨g n₁ n₂ h2, g n₂ n₁ h1⟩
example := (fresnel_posl 1 1.5 one_pos (by norm_num)).2.2.1 _ _ _ _ o_vz p_vz
example := (fresnel_posl 1 1.5 one_pos (by norm_num)).2.2.2.2 (by norm_num)
/-- Zapis pogoja sin α_m = n₂/n₁: nad α_m lomni zakon nima rešitve, do njega jo ima, pri njem je β = 90°.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#mejni-kot
besedilo: »$$\sin\alpha_m = \frac{n_2}{n_1}$$« -/
theorem mejni (n₁ n₂ : ℝ) (h2 : 0 < n₂) (h : n₂ < n₁) : sin (st (ks (n₂ / n₁))) = n₂ / n₁ ∧ Lom n₁ n₂ (ks (n₂ / n₁)) 90 ∧ ∀ x, 0 ≤ x → x ≤ 90 → ((∃ y, Lom n₁ n₂ x y) ↔ x ≤ ks (n₂ / n₁)) := by
  have h1 : 0 < n₁ := h2.trans h
  have q : 0 ≤ n₂ / n₁ := by positivity
  have q1 : n₂ / n₁ < 1 := by rw [div_lt_one h1]; exact h
  obtain ⟨a, b, c⟩ := ks_p q q1.le
  refine ⟨c, by unfold Lom; rw [c, s90]; field_simp, fun x h0 h9 => ⟨?_, fun hx => ?_⟩⟩
  · rintro ⟨y, l⟩; by_contra k
    have := sin_raste a (not_le.1 k) h9; rw [c, div_lt_iff₀ h1] at this; have := mul_le_mul_of_nonneg_left (sin_le_one (st y)) h2.le; unfold Lom at l; linarith
  · have s : sin (st x) ≤ n₂ / n₁ := by
      rcases hx.lt_or_eq with g | g
      · have := sin_raste h0 g b; rw [c] at this; exact this.le
      · rw [g, c]
    have s0' := sin_nn h0 h9
    obtain ⟨-, -, e⟩ := ks_p (u := n₁ / n₂ * sin (st x)) (by positivity) (by rw [le_div_iff₀ h1] at s; rw [div_mul_eq_mul_div, div_le_one h2]; linarith)
    exact ⟨_, by unfold Lom; rw [e]; field_simp⟩
example := mejni 1.33 1 one_pos (by norm_num)
/-- Totalni odboj: ko bi bil sin β > 1, lomnega kota ni; pogoj na meji (cos β = iκ, pojemajoče polje) da odbito amplitudo z absolutno vrednostjo 1, vsa svetloba se odbije.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#totalni-odboj
besedilo: »Pri prehodu v optično redkejšo snov ($n_1 > n_2$) lomni zakon nima rešitve, ko bi bil $\sin\beta > 1$« -/
theorem totalni (n₁ n₂ x κ : ℝ) (r t r' t' : ℂ) (h1 : 0 < n₁) (h2 : 0 < n₂) (h0 : 0 ≤ x) (h9 : x < 90) (hx : 1 < n₁ / n₂ * sin (st x)) (hs : 1 + r = t ∧ (n₁ * cos (st x) : ℝ) * (1 - r) = (n₂ * κ : ℝ) * Complex.I * t)
    (hp : n₁ * (1 + r') = n₂ * t' ∧ (cos (st x) : ℝ) * (1 - r') = (κ : ℝ) * Complex.I * t') : (¬∃ y, Lom n₁ n₂ x y) ∧ n₂ < n₁ ∧ ‖r‖ = 1 ∧ ‖r'‖ = 1 := by
  have cp := cos_poz h0 h9
  have f : ∀ (a b : ℝ) (z : ℂ), 0 < a → (a : ℂ) * (1 - z) = b * Complex.I * (1 + z) → ‖z‖ = 1 := fun a b z ha e => by
    have e' : z * (a + b * Complex.I) = a - b * Complex.I := by linear_combination -e
    have n : ‖(a - b * Complex.I : ℂ)‖ = ‖(a + b * Complex.I : ℂ)‖ := by
      rw [show (a - b * Complex.I : ℂ) = (starRingEnd ℂ) (a + b * Complex.I) by simp [sub_eq_add_neg]]; exact Complex.norm_conj _
    have nz : (a + b * Complex.I : ℂ) ≠ 0 := fun g => by have := congrArg Complex.re g; simp at this; exact ha.ne' this
    have := congrArg norm e'; rw [norm_mul, n] at this
    exact mul_right_cancel₀ (norm_ne_zero_iff.2 nz) (this.trans (one_mul _).symm)
  refine ⟨?_, ?_, f (n₁ * cos (st x)) (n₂ * κ) r (by positivity) (by rw [hs.1]; exact hs.2), f (n₂ * cos (st x)) (n₁ * κ) r' (by positivity) ?_⟩
  · rintro ⟨y, l⟩; have := sin_le_one (st y); unfold Lom at l; rw [div_mul_eq_mul_div, l, mul_div_cancel_left₀ _ h2.ne'] at hx; linarith
  · have := sin_le_one (st x); rw [div_mul_eq_mul_div, lt_div_iff₀ h2, one_mul] at hx; nlinarith
  · have e := hp.2; push_cast at e ⊢; linear_combination (n₂ : ℂ) * e - κ * Complex.I * hp.1
/-- pomozno -/ theorem tot_vz : 1 < 3 / 1 * sin (st 30) := by rw [sin_kompl, show (90 : ℝ) - 30 = 60 by norm_num, c60]; norm_num
/-- Odbita amplituda za zgled. -/
noncomputable def tr (a b : ℝ) : ℂ := (a - b * Complex.I) / (a + b * Complex.I)
/-- pomozno -/ theorem tot_z (a b : ℝ) (ha : 0 < a) : (a : ℂ) * (1 - tr a b) = b * Complex.I * (1 + tr a b) := by
  have nz : (a + b * Complex.I : ℂ) ≠ 0 := fun g => by have := congrArg Complex.re g; simp at this; exact ha.ne' this
  unfold tr; field_simp; ring
/-- pomozno -/ theorem tot_c : 0 < cos (st 30) := cos_poz (by norm_num) (by norm_num)
/-- pomozno -/ theorem tot_s : 1 + tr (3 * cos (st 30)) (1 * 1) = 1 + tr (3 * cos (st 30)) (1 * 1) ∧ ((3 * cos (st 30) : ℝ) : ℂ) * (1 - tr (3 * cos (st 30)) (1 * 1)) = ((1 * 1 : ℝ) : ℂ) * Complex.I * (1 + tr (3 * cos (st 30)) (1 * 1)) :=
  ⟨rfl, tot_z (3 * cos (st 30)) (1 * 1) (by have := tot_c; positivity)⟩
/-- pomozno -/ theorem tot_p : ((3 : ℝ) : ℂ) * (1 + tr (cos (st 30)) 3) = ((1 : ℝ) : ℂ) * (3 * (1 + tr (cos (st 30)) 3)) ∧ ((cos (st 30) : ℝ) : ℂ) * (1 - tr (cos (st 30)) 3) = ((1 : ℝ) : ℂ) * Complex.I * (3 * (1 + tr (cos (st 30)) 3)) :=
  ⟨by push_cast; ring, (tot_z (cos (st 30)) 3 tot_c).trans (by push_cast; ring)⟩
example := totalni 3 1 30 1 _ _ _ _ (by norm_num) one_pos (by norm_num) (by norm_num) tot_vz tot_s tot_p
/-- Pogosta napaka: pri prehodu v gostejšo snov lomni kot vedno obstaja.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#totalni-gostejsa
besedilo: »Totalni odboj je mogoč le pri prehodu v snov z **manjšim** lomnim količnikom.« -/
theorem v_gostejso (n₁ n₂ x : ℝ) (h1 : 0 < n₁) (h : n₁ ≤ n₂) (h0 : 0 ≤ x) (h9 : x ≤ 90) : ∃ y, 0 ≤ y ∧ y ≤ 90 ∧ Lom n₁ n₂ x y := by
  have h2 : 0 < n₂ := h1.trans_le h; have s := sin_nn h0 h9; have := sin_le_one (st x)
  obtain ⟨a, b, c⟩ := ks_p (u := n₁ / n₂ * sin (st x)) (by positivity) (by rw [div_mul_eq_mul_div, div_le_one h2]; nlinarith)
  exact ⟨_, a, b, by unfold Lom; rw [c]; field_simp⟩
example := v_gostejso 1 1.5 90 one_pos (by norm_num) (by norm_num) le_rfl
/-- Voda–zrak: pod mejnim kotom je lomni kot večji od vpadnega, pri 48,8° je 90°, nad njim lomljenega žarka ni in je absolutna vrednost odbite amplitude 1 (`totalni`): odbije se vsa svetloba.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#iz-vode-v-zrak
besedilo: »Pri $48{,}8^\circ$ ($\sin\alpha_m = 1/1{,}33$) lomljenega žarka ni več: nad mejnim kotom se vsa svetloba odbije nazaj v vodo.« -/
theorem iz_vode : |ks (1 / 1.33) - 48.8| < 0.05 ∧ sin (st (ks (1 / 1.33))) = 1 / 1.33 ∧ Lom 1.33 1 (ks (1 / 1.33)) 90 ∧ (∀ x y, 0 < x → x < 90 → 0 ≤ y → y ≤ 90 → Lom 1.33 1 x y → x < y) ∧ (∀ x, ks (1 / 1.33) < x → x ≤ 90 → ¬∃ y, Lom 1.33 1 x y) ∧
    ∀ (x κ : ℝ) (r t r' t' : ℂ), ks (1 / 1.33) < x → x < 90 → 1 + r = t ∧ (1.33 * cos (st x) : ℝ) * (1 - r) = (1 * κ : ℝ) * Complex.I * t →
      (1.33 : ℝ) * (1 + r') = (1 : ℝ) * t' ∧ (cos (st x) : ℝ) * (1 - r') = (κ : ℝ) * Complex.I * t' → ‖r‖ = 1 ∧ ‖r'‖ = 1 := by
  have m := mejni 1.33 1 one_pos (by norm_num)
  refine ⟨bl _ _ kv (by norm_num) (by norm_num), m.1, m.2.1, fun x y h0 h9 y0 y9 l => ?_, fun x hx h9 h => absurd ((m.2.2 x (by linarith [kv.1]) h9).1 h) (not_le.2 hx),
    fun x κ r t r' t' hx h9 hs hp => (totalni 1.33 1 x κ r t r' t' (by norm_num) one_pos (by linarith [kv.1]) h9 ?_ hs hp).2.2⟩
  · rw [← sin_raste_iff h0.le h9.le y0 y9]; unfold Lom at l; have := sin_raste le_rfl h0 h9.le; rw [s0] at this; linarith
  · have := sin_raste (by linarith [kv.1]) hx h9.le; rw [m.1] at this; norm_num at this ⊢; linarith
example := iz_vode.2.2.2.2.1 60 (by linarith [kv.2]) (by norm_num)
/-- Povzetek: odboj, lom, pravokotni vpad.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#povzetek-odboj
besedilo: »Odboj $\alpha' = \alpha$, lom $n_1\sin\alpha = n_2\sin\beta$; pri pravokotnem vpadu $R = ((n_1 - n_2)/(n_1 + n_2))^2$.« -/
theorem povzetek_odboj (n₁ n₂ c α α' β E₀ Er Et : ℝ) (h : Meja n₁ n₂ c α α' β) (hE : E₀ ≠ 0) (a : E₀ + Er = Et) (b : n₁ * (E₀ - Er) = n₂ * Et) : α' = α ∧ n₁ * sin (st α) = n₂ * sin (st β) ∧ (Er / E₀) ^ 2 = ((n₁ - n₂) / (n₁ + n₂)) ^ 2 := by
  have l := lomni n₁ n₂ c α α' β h; exact ⟨l.1, l.2, by rw [(odbojnost_izp 1 1 n₁ n₂ E₀ Er Et one_pos one_pos h.n1 h.n2 hE a b).1]⟩
example := povzetek_odboj 1 2 1 90 90 30 3 (-1) 2 m_vz three_ne_zero (by norm_num) (by norm_num)
/-- Povzetek: nad mejnim kotom, sin α_m = n₂/n₁, lomljenega žarka ni (da se odbije vsa svetloba, dokaže `totalni`); odbita amplituda vala, polariziranega v vpadni ravnini, je nič natanko pri tan α = n₂/n₁.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#povzetek-kota
besedilo: »Totalni odboj nad $\sin\alpha_m = n_2/n_1$; Brewstrov kot $\tan\alpha_B = n_2/n_1$.« -/
theorem povzetek_kota (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (hn : n₂ < n₁) : (∀ z, ks (n₂ / n₁) < z → z ≤ 90 → ¬∃ y, Lom n₁ n₂ z y) ∧ sin (st (ks (n₂ / n₁))) = n₂ / n₁ ∧ (r = 0 ↔ tan (st x) = n₂ / n₁) := by
  have m := mejni n₁ n₂ o.h2 hn
  exact ⟨fun z hz h9 g => absurd ((m.2.2 z ((ks_p (div_pos o.h2 o.h1).le ((div_le_one o.h1).2 hn.le)).1.trans hz.le) h9).1 g) (not_le.2 hz), m.1, (brewster _ _ _ _ _ _ o h hn.ne').1⟩
/-- pomozno -/ theorem o_izv : Odboj 1.5 1 (kt (1 / 1.5)) (90 - kt (1 / 1.5)) := (brew_obst 1.5 1 (by norm_num) one_pos).1
/-- pomozno -/ theorem p_izv : MejaP 1.5 1 (kt (1 / 1.5)) (90 - kt (1 / 1.5)) 0 (1.5 / 1) := (brew_obst 1.5 1 (by norm_num) one_pos).2
example := (povzetek_kota 1.5 1 _ _ _ _ o_izv p_izv (by norm_num)).1 60 (by linarith [kg.2]) (by norm_num)
/-- Kviz: večji n, manjši mejni kot; vrstni red voda, steklo, diamant je obrnjen.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-obrnjen-red
besedilo: »Večji lomni količnik pomeni manjši $\sin\alpha_m = 1/n$, torej manjši mejni kot; vrstni red je obrnjen.« -/
theorem kviz_red (n n' : ℝ) (hn : 1 ≤ n) (h : n < n') : 1 / n' < 1 / n ∧ ks (1 / n') < ks (1 / n) ∧ ks (1 / 1.50) < ks (1 / 1.33) ∧ ks (1 / 2.42) < ks (1 / 1.50) := by
  have k : ∀ a b : ℝ, 1 ≤ a → a < b → 1 / b < 1 / a ∧ ks (1 / b) < ks (1 / a) := fun a b ha hb => by
    have a0 : 0 < a := by linarith
    have b0 : 0 < b := by linarith
    have e : 1 / b < 1 / a := one_div_lt_one_div_of_lt a0 hb
    obtain ⟨p, q, r⟩ := ks_p (u := 1 / a) (by positivity) (by rw [div_le_one a0]; exact ha); obtain ⟨p', q', r'⟩ := ks_p (u := 1 / b) (by positivity) (by rw [div_le_one b0]; linarith)
    exact ⟨e, by rw [← sin_raste_iff p' q' p q, r, r']; exact e⟩
  exact ⟨(k n n' hn h).1, (k n n' hn h).2, (k _ _ (by norm_num) (by norm_num)).2, (k _ _ (by norm_num) (by norm_num)).2⟩
example := kviz_red 1.33 1.5 (by norm_num) (by norm_num)
/-- Kviz: diamant ima najmanjši mejni kot od treh.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-diamant
besedilo: »Mejni kot pada z naraščajočim $n$: diamant ($24{,}4^\circ$) ima najmanjšega.« -/
theorem kviz_diamant : |ks (1 / 2.42) - 24.4| < 0.05 ∧ ks (1 / 2.42) < ks (1 / 1.5) ∧ ks (1 / 2.42) < ks (1 / 1.33) := ⟨bl _ _ kd (by norm_num) (by norm_num), by linarith [kd.2, kg.1], by linarith [kd.2, kv.1]⟩
/-- Kviz: vrednosti mejnih kotov.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kviz-mejni-koti
besedilo: »$\alpha_m = \arcsin(1/n)$: diamant $24{,}4^\circ$, steklo $41{,}8^\circ$, voda $48{,}8^\circ$« -/
theorem kviz_koti : |ks (1 / 2.42) - 24.4| < 0.05 ∧ |ks (1 / 1.5) - 41.8| < 0.05 ∧ |ks (1 / 1.33) - 48.8| < 0.05 := ⟨kviz_diamant.1, bl _ _ kg (by norm_num) (by norm_num), iz_vode.1⟩

/-! ## Primera 3 in 4 -/

/-- Primer 3, koraka 1 in odgovor (a).
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-mejni-kot
besedilo: »(a) $\sin\alpha_m = 1{,}46/1{,}48 \approx 0{,}9865$, torej $\alpha_m \approx 80{,}6^\circ$. Žarek mora na plašč vpadati zelo položno.« -/
theorem vlakno_mejni : Lom 1.48 1.46 (ks (1.46 / 1.48)) 90 ∧ |(1.46 / 1.48 : ℝ) - 0.9865| < 0.00005 ∧ |ks (1.46 / 1.48) - 80.6| < 0.05 := ⟨(mejni 1.48 1.46 (by norm_num) (by norm_num)).2.1, by norm_num [abs_lt], bl _ _ kf (by norm_num) (by norm_num)⟩
/-- Primer 3, korak 2: na meji jedro–plašč je vpadni kot 90° − θ₁; lomljenega žarka v plašč (z lomnim kotom pod 90°) ni natanko pri θ₁ ≤ 90° − α_m.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-ujet
besedilo: »(b) V jedru oklepa žarek z osjo kot $\theta_1$, s pravokotnico na plašč pa $90^\circ - \theta_1$. Ujet je, če je $90^\circ - \theta_1 \geq \alpha_m$, torej $\theta_1 \leq 9{,}43^\circ$.« -/
theorem vlakno_ujet (θ₁ : ℝ) (g0 : 0 ≤ θ₁) (g9 : θ₁ ≤ 90) : ((¬∃ y, 0 ≤ y ∧ y < 90 ∧ Lom 1.48 1.46 (90 - θ₁) y) ↔ θ₁ ≤ 90 - ks (1.46 / 1.48)) ∧ |(90 - ks (1.46 / 1.48)) - 9.43| < 0.005 := by
  have h := kf
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩
  obtain ⟨a, b, c⟩ := ks_p (u := 1.46 / 1.48) (by norm_num) (by norm_num)
  rw [← not_lt, not_iff_not]
  constructor
  · rintro ⟨y, y0, y9, l⟩
    have s := sin_raste y0 y9 le_rfl; rw [s90] at s; unfold Lom at l
    have : sin (st (90 - θ₁)) < sin (st (ks (1.46 / 1.48))) := by rw [c]; linarith
    have := (sin_raste_iff (by linarith) (by linarith) a b).1 this; linarith
  · intro k
    have s := sin_raste (x := 90 - θ₁) (y := ks (1.46 / 1.48)) (by linarith) (by linarith) b; rw [c] at s
    have s0' := sin_nn (x := 90 - θ₁) (by linarith) (by linarith)
    have u1 : 1.48 / 1.46 * sin (st (90 - θ₁)) < 1 := by linarith
    obtain ⟨p, -, e⟩ := ks_p (u := 1.48 / 1.46 * sin (st (90 - θ₁))) (by positivity) u1.le
    exact ⟨_, p, ks_o (by positivity) u1, by unfold Lom; rw [e]; ring⟩
example := (vlakno_ujet 9 (by norm_num) (by norm_num)).1.2 (by linarith [kf.2])
/-- Primer 3, korak 3, splošno: numerična apertura.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#numericna-apertura
besedilo: »Lomni zakon na čelni ploskvi: $\sin\theta_{max} = n_1\sin\theta_{1,max} = n_1\cos\alpha_m = \sqrt{n_1^2 - n_2^2}$.« -/
theorem apertura (n₁ n₂ θ : ℝ) (h2 : 0 < n₂) (h : n₂ < n₁) (l : Lom 1 n₁ θ (90 - ks (n₂ / n₁))) : sin (st θ) = n₁ * sin (st (90 - ks (n₂ / n₁))) ∧ n₁ * sin (st (90 - ks (n₂ / n₁))) = n₁ * cos (st (ks (n₂ / n₁))) ∧ n₁ * cos (st (ks (n₂ / n₁))) = √(n₁ ^ 2 - n₂ ^ 2) := by
  have h1 : 0 < n₁ := h2.trans h
  have q1 : n₂ / n₁ < 1 := by rw [div_lt_one h1]; exact h
  obtain ⟨a, b, c⟩ := ks_p (u := n₂ / n₁) (by positivity) q1.le
  unfold Lom at l; refine ⟨by linarith, by rw [s_k], ?_⟩
  have cp := cos_poz a (ks_o (by positivity) q1); have e := sin_sq_add_cos_sq (st (ks (n₂ / n₁))); rw [c] at e
  rw [eq_comm, sqrt_eq_iff_mul_self_eq (by nlinarith) (by positivity)]; field_simp at e; linarith
/-- pomozno -/ theorem ap_vr : 0.2424 < √(1.48 ^ 2 - 1.46 ^ 2) ∧ √(1.48 ^ 2 - 1.46 ^ 2) < 0.2425 := kor (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem ap_s : 1.48 * cos (st (ks (1.46 / 1.48))) = √(1.48 ^ 2 - 1.46 ^ 2) := by
  obtain ⟨a, b, c⟩ := ks_p (u := 1.46 / 1.48) (by norm_num) (by norm_num)
  have cp := cos_poz a (ks_o (by norm_num) (by norm_num)); have e := sin_sq_add_cos_sq (st (ks (1.46 / 1.48))); rw [c] at e
  rw [eq_comm, sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]; norm_num at e ⊢; linarith
/-- pomozno -/ theorem ap_l : Lom 1 1.48 (ks (√(1.48 ^ 2 - 1.46 ^ 2))) (90 - ks (1.46 / 1.48)) := by
  have h := ap_vr; unfold Lom; rw [s_k, ap_s, (ks_p (by linarith [h.1]) (by linarith [h.2])).2.2, one_mul]
example := apertura 1.48 1.46 _ (by norm_num) (by norm_num) ap_l
/-- Primer 3, korak 4.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#apertura-stevilo
besedilo: »$\sqrt{1{,}48^2 - 1{,}46^2} = \sqrt{2{,}1904 - 2{,}1316} = \sqrt{0{,}0588} \approx 0{,}2425$. To je **numerična apertura**.« -/
theorem apertura_st : (1.48 ^ 2 - 1.46 ^ 2 : ℝ) = 2.1904 - 2.1316 ∧ (2.1904 - 2.1316 : ℝ) = 0.0588 ∧ |√(1.48 ^ 2 - 1.46 ^ 2) - 0.2425| < 0.00005 := ⟨by norm_num, by norm_num, bl 0.24248 0.2425 (kor (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩
/-- pomozno -/ theorem kn : 14.02 < ks (√(1.48 ^ 2 - 1.46 ^ 2)) ∧ ks (√(1.48 ^ 2 - 1.46 ^ 2)) < 14.04 := by
  have h := ap_vr; obtain ⟨a, b, c⟩ := ks_p (u := √(1.48 ^ 2 - 1.46 ^ 2)) (by linarith [h.1]) (by linarith [h.2])
  exact kot 14.02 14.04 a b c (by norm_num) (by norm_num) (by norm_num) ((sin_meja 14.02 0.242 0.2424 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans h.1)
    (h.2.trans (sin_meja 14.04 0.2425 0.243 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
/-- Primer 3, korak 5: žarek, ki vpade pod θ in se lomi pod θ₁, ostane ujet natanko pri θ ≤ θ_max.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-najvecji-kot
besedilo: »$\theta_{max} \approx \arcsin 0{,}2425 \approx 14{,}0^\circ$.« -/
theorem vlakno_kot (θ θ₁ : ℝ) (h0 : 0 ≤ θ) (h9 : θ ≤ 90) (g0 : 0 ≤ θ₁) (g9 : θ₁ ≤ 90) (l : Lom 1 1.48 θ θ₁) : (ks (1.46 / 1.48) ≤ 90 - θ₁ ↔ θ ≤ ks (√(1.48 ^ 2 - 1.46 ^ 2))) ∧ |ks (√(1.48 ^ 2 - 1.46 ^ 2)) - 14.0| < 0.05 := by
  have k := kf; have k' := kn; have m := ap_l; unfold Lom at l m
  refine ⟨?_, bl _ _ kn (by norm_num) (by norm_num)⟩
  rw [show ks (1.46 / 1.48) ≤ 90 - θ₁ ↔ θ₁ ≤ 90 - ks (1.46 / 1.48) by constructor <;> intro h <;> linarith, ← not_lt, ← not_lt, ← sin_raste_iff (by linarith) (by linarith) g0 g9, ← sin_raste_iff (by linarith) (by linarith) h0 h9]
  constructor <;> intro h h' <;> exact h (by linarith)
example := vlakno_kot 0 0 le_rfl (by norm_num) le_rfl (by norm_num) (by unfold Lom; rw [s0]; ring)
/-- Primer 3, korak 6.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-odboj
besedilo: »(c) $R = (0{,}48/2{,}48)^2 \approx 0{,}0375$; na čelni ploskvi se izgubi okoli $3{,}7\,\%$ svetlobe (enako še na izstopu).« -/
theorem vlakno_odboj : Rn 1.48 1 = (0.48 / 2.48) ^ 2 ∧ |Rn 1.48 1 - 0.0375| < 0.00005 ∧ |Rn 1.48 1 - 0.037| < 0.0005 ∧ Rn 1 1.48 = Rn 1.48 1 := by unfold Rn; norm_num [abs_lt]
/-- Primer 3, formule.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-formule
besedilo: »$\sin\alpha_m = \dfrac{n_2}{n_1}$; lomni zakon na čelni ploskvi $n_0\sin\theta = n_1\sin\theta_1$ z $\theta_1 = 90^\circ - \alpha_m$; $R = \left(\dfrac{n_1 - n_0}{n_1 + n_0}\right)^2$« -/
theorem vlakno_formule (n₀ n₁ n₂ θ θ₁ : ℝ) (h0 : 0 < n₀) (h2 : 0 < n₂) (h : n₂ < n₁) (hθ : θ₁ = 90 - ks (n₂ / n₁)) (l : Lom n₀ n₁ θ θ₁) (E₀ Er Et : ℝ) (hE : E₀ ≠ 0) (a : E₀ + Er = Et) (b : n₁ * (E₀ - Er) = n₀ * Et) :
    sin (st (ks (n₂ / n₁))) = n₂ / n₁ ∧ n₀ * sin (st θ) = n₁ * cos (st (ks (n₂ / n₁))) ∧ (Er / E₀) ^ 2 = ((n₁ - n₀) / (n₁ + n₀)) ^ 2 := by
  refine ⟨(mejni n₁ n₂ h2 h).1, by unfold Lom at l; rw [l, hθ, s_k], by rw [(odbojnost_izp 1 1 n₁ n₀ E₀ Er Et one_pos one_pos (h2.trans h) h0 hE a b).1]⟩
example := vlakno_formule 1 1.48 1.46 _ _ one_pos (by norm_num) (by norm_num) rfl ap_l 1 (0.48 / 2.48) (1 + 0.48 / 2.48) one_ne_zero rfl (by norm_num)
/-- Primer 3, odgovor.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#vlakno-odgovor
besedilo: »Odgovor: mejni kot je $80{,}6^\circ$; vlakno ujame žarke do $14{,}0^\circ$ od osi (numerična apertura $0{,}24$); na vsaki čelni ploskvi se odbije okoli $3{,}7\,\%$.« -/
theorem vlakno_odg : |ks (1.46 / 1.48) - 80.6| < 0.05 ∧ |ks (√(1.48 ^ 2 - 1.46 ^ 2)) - 14.0| < 0.05 ∧ |√(1.48 ^ 2 - 1.46 ^ 2) - 0.24| < 0.005 ∧ |Rn 1.48 1 - 0.037| < 0.0005 :=
  ⟨vlakno_mejni.2.2, bl _ _ kn (by norm_num) (by norm_num), bl _ _ ap_vr (by norm_num) (by norm_num), vlakno_odboj.2.2.1⟩
/-- Primer 4, formuli.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#brewster-formuli
besedilo: »$\tan\alpha_B = \dfrac{n_2}{n_1}$; $n_1\sin\alpha = n_2\sin\beta$« -/
theorem brew_formuli (n₁ n₂ α β r t : ℝ) (o : Odboj n₁ n₂ α β) (h : MejaP n₁ n₂ α β r t) (hn : n₁ ≠ n₂) (hr : r = 0) : tan (st α) = n₂ / n₁ ∧ n₁ * sin (st α) = n₂ * sin (st β) := ⟨(brewster _ _ _ _ _ _ o h hn).1.1 hr, o.lom⟩
example := brew_formuli 1 1.5 _ _ _ _ o_vz p_vz (by norm_num) rfl
/-- pomozno -/ theorem o_vod : Odboj 1 1.33 (kt (1.33 / 1)) (90 - kt (1.33 / 1)) ∧ MejaP 1 1.33 (kt (1.33 / 1)) (90 - kt (1.33 / 1)) 0 (1 / 1.33) := brew_obst 1 1.33 one_pos (by norm_num)
/-- Primer 4: voda; pri kotu, kjer p-komponente ni, je tan α = 1,33.
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#brewster-voda
besedilo: »$\alpha_B = \arctan 1{,}33 \approx 53{,}1^\circ$. Iz lomnega zakona $\sin\beta = \sin 53{,}1^\circ/1{,}33 \approx 0{,}601$, torej $\beta \approx 36{,}9^\circ$. Vsota $53{,}1^\circ + 36{,}9^\circ = 90^\circ$: odbiti žarek oklepa z lomljenim pravi kot. ✓« -/
theorem brew_voda (α β r t : ℝ) (o : Odboj 1 1.33 α β) (h : MejaP 1 1.33 α β r t) (hr : r = 0) : tan (st α) = 1.33 ∧ α = kt 1.33 ∧ |α - 53.1| < 0.05 ∧ |sin (st 53.1) / 1.33 - 0.601| < 0.0005 ∧ |β - 36.9| < 0.05 ∧ (53.1 + 36.9 : ℝ) = 90 ∧ α + β = 90 := by
  have b := brewster _ _ _ _ _ _ o h (by norm_num); have e := b.1.1 hr; rw [div_one] at e; have s := b.2.1 hr
  have a := kt_en o.x0.le o.x9 e; have k := kb; rw [← a] at k
  have q := sin_meja 53.1 0.79968 0.7997 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨e, a, bl _ _ k (by norm_num) (by norm_num), ?_, ?_, by norm_num, s⟩ <;> rw [abs_lt]
  · rw [lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; constructor <;> linarith [q.1, q.2]
  · constructor <;> linarith [k.1, k.2]
example := brew_voda _ _ _ _ o_vod.1 o_vod.2 rfl
/-- Prevodnik: E(z, t) = e^{−z/δ}cos(ωt − z/δ) z navedenim δ reši enačbo ∂²E/∂z² = µ₀σ ∂E/∂t; pojemek na globini δ je 1/e. Baker: σ = 5,8·10⁷ S/m (podatek).
trditev: UNI-ULFMF-EMPOLJE/elektromagnetno-valovanje#kozni-pojav
besedilo: »$\delta = \sqrt{2/(\mu_0\sigma_e\omega)}$. Za baker pri $50\,\mathrm{Hz}$ je okoli $9\,\mathrm{mm}$, pri $1\,\mathrm{GHz}$ le okoli $2\,\mathrm{\mu m}$« -/
theorem kozni (m σ w δ : ℝ) (hm : 0 < m) (hs : 0 < σ) (hw : 0 < w) (hδ : δ = √(2 / (m * σ * w))) :
    (∀ z t, deriv (fun z => deriv (fun z => exp (-z / δ) * cos (w * t - z / δ)) z) z = m * σ * deriv (fun t => exp (-z / δ) * cos (w * t - z / δ)) t) ∧ exp (-δ / δ) = exp (-1) ∧
      |√(2 / (4 * π * 10 ^ (-7 : ℤ) * (5.8 * 10 ^ 7) * (2 * π * 50))) * 1000 - 9| < 0.5 ∧ |√(2 / (4 * π * 10 ^ (-7 : ℤ) * (5.8 * 10 ^ 7) * (2 * π * 10 ^ 9))) * 10 ^ 6 - 2| < 0.1 := by
  have p : 0 < δ := by rw [hδ]; positivity
  have d2 : 2 / δ ^ 2 = m * σ * w := by rw [hδ, sq_sqrt (by positivity)]; field_simp
  have pp := pim; have hp := pi_pos
  refine ⟨fun z t => ?_, by rw [neg_div, div_self p.ne'], ?_, ?_⟩
  · have l : ∀ z, HasDerivAt (fun z : ℝ => -z / δ) (-1 / δ) z := fun z => ((hasDerivAt_id' z).fun_neg).div_const δ
    have l' : ∀ z, HasDerivAt (fun z : ℝ => w * t - z / δ) (-1 / δ) z := fun z => (((hasDerivAt_id' z).div_const δ).const_sub (w * t)).congr_deriv (by ring)
    have a : ∀ z, HasDerivAt (fun z : ℝ => exp (-z / δ) * cos (w * t - z / δ)) (exp (-z / δ) * (sin (w * t - z / δ) - cos (w * t - z / δ)) / δ) z := fun z => ((l z).exp.fun_mul (l' z).cos).congr_deriv (by ring)
    have b : HasDerivAt (fun z : ℝ => exp (-z / δ) * (sin (w * t - z / δ) - cos (w * t - z / δ)) / δ) (-(2 / δ ^ 2) * exp (-z / δ) * sin (w * t - z / δ)) z :=
      (((l z).exp.fun_mul ((l' z).sin.fun_sub (l' z).cos)).div_const δ).congr_deriv (by ring)
    have c : HasDerivAt (fun t : ℝ => exp (-z / δ) * cos (w * t - z / δ)) (exp (-z / δ) * (-sin (w * t - z / δ) * w)) t :=
      ((((hasDerivAt_id' t).const_mul w).sub_const (z / δ)).cos.const_mul _).congr_deriv (by ring)
    rw [show (fun z => deriv (fun z => exp (-z / δ) * cos (w * t - z / δ)) z) = _ from funext fun z => (a z).deriv, b.deriv, c.deriv, d2]; ring
  · have e : 2 / (4 * π * 10 ^ (-7 : ℤ) * (5.8 * 10 ^ 7) * (2 * π * 50)) = 1 / (1160 * π ^ 2) := by norm_num; field_simp; norm_num
    have s := kor (x := 1 / (1160 * π ^ 2)) (lo := 0.0093) (hi := 0.0094) (by norm_num) (by rw [lt_div_iff₀ (by positivity)]; nlinarith [pp.2]) (by rw [div_lt_iff₀ (by positivity)]; nlinarith [pp.1])
    rw [e]; rw [abs_lt]; constructor <;> linarith [s.1, s.2]
  · have e : 2 / (4 * π * 10 ^ (-7 : ℤ) * (5.8 * 10 ^ 7) * (2 * π * 10 ^ 9)) = 1 / (23200000000 * π ^ 2) := by norm_num; field_simp; norm_num
    have s := kor (x := 1 / (23200000000 * π ^ 2)) (lo := 0.00000208) (hi := 0.0000021) (by norm_num) (by rw [lt_div_iff₀ (by positivity)]; nlinarith [pp.2]) (by rw [div_lt_iff₀ (by positivity)]; nlinarith [pp.1])
    rw [e]; rw [abs_lt]; constructor <;> linarith [s.1, s.2]
example := kozni 1 1 1 _ one_pos one_pos one_pos rfl

end Evklid.Lekcije.UNI_ULFMF_EMPOLJE.ElektromagnetnoValovanje
