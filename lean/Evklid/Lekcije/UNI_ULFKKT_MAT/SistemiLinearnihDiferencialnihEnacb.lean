/-
vir: content/lessons/UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb.md
sha256: 644cc5c7d87b5e970487e87c8e93fe4e2d7d29bc0e62b45f0fee18230a43f0ca
Model: rešitev sistema ẋ = Ax je `Res A x`: vektorska funkcija x : ℝ → (n → ℝ) ima v vsakem t odvod A·x(t). Lastna vrednost je ničla
det(A − λI), lastni vektor neničelni v z Av = λv. Kompleksni vektor p + iq je zapisan po komponentah v ℂ. Koncentracija vmesnega
produkta je `bf k₁ k₂ t = k₁/(k₁ − k₂)·(e^(−k₂t) − e^(−k₁t))` (pri a₀ = 1). Enote (min, h, mol/L, mm, s) so izpuščene; zaokrožena
števila so dokazana kot meje.
Ni v Leanu: zgodbe (smola, nosilec, reaktor, posode z vodo, uporaba v stroki), risbe krivulj, navodila za postopek, seznam za izpit,
splošni izrek o stabilnosti (vsi Re λ < 0) in približek stacionarnega stanja kot opis; formula za nehomogeni sistem in Jordanova oblika
(dokaz splošne oblike bi bil dolg); klasifikacija faznih portretov kot risb (dokazani so predznaki za primera 1 in 2);
splošna linearna neodvisnost realnih rešitev x₁, x₂ pri α ± iβ (dokazano je, da sta obe rešitvi);
enakost karakterističnih polinomov enačbe drugega reda in njenega sistema v splošni obliki; da je rešitev pri k₁ = k₂ limita formule iz primera 3, ko
k₂ → k₁; diagonalizabilnost matrike 4 × 4 v Nalogi 1 (dokazane so lastne vrednosti in eksplicitna rešitev).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.SistemiLinearnihDiferencialnihEnacb

open Real Set Filter Topology Matrix

variable {n : Type*} [Fintype n]

/-- x je rešitev homogenega sistema ẋ = Ax na vsej osi. -/
def Res (A : Matrix n n ℝ) (x : ℝ → n → ℝ) : Prop := ∀ t, HasDerivAt x (A *ᵥ x t) t

/-- Matrika sistema A → B → C. -/
def abc (k₁ k₂ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![-k₁, 0, 0; k₁, -k₂, 0; 0, k₂, 0]

/-- Koncentracija B pri a₀ = 1 in k₁ ≠ k₂. -/
noncomputable def bf (k₁ k₂ t : ℝ) : ℝ := k₁ / (k₁ - k₂) * (exp (-k₂ * t) - exp (-k₁ * t))

/-! ## Orodja -/

/-- Odvod e^(kx).
pomozno -/
theorem hexp (k x : ℝ) : HasDerivAt (fun x => exp (k * x)) (k * exp (k * x)) x :=
  (((hasDerivAt_id' x).const_mul k).exp).congr_deriv (by ring)

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Odvod dvojice.
pomozno -/
theorem d2 {f g : ℝ → ℝ} {f' g' t : ℝ} (hf : HasDerivAt f f' t) (hg : HasDerivAt g g' t) :
    HasDerivAt (fun t => ![f t, g t]) ![f', g'] t := by
  rw [hasDerivAt_pi, Fin.forall_fin_two]; exact ⟨hf, hg⟩

/-- Odvod trojice.
pomozno -/
theorem d3 {f g h : ℝ → ℝ} {f' g' h' t : ℝ} (hf : HasDerivAt f f' t) (hg : HasDerivAt g g' t) (hh : HasDerivAt h h' t) :
    HasDerivAt (fun t => ![f t, g t, h t]) ![f', g', h'] t := by
  rw [hasDerivAt_pi]; intro i; fin_cases i; exacts [hf, hg, hh]

/-- Odvod četverice.
pomozno -/
theorem d4 {f g h k : ℝ → ℝ} {f' g' h' k' t : ℝ} (hf : HasDerivAt f f' t) (hg : HasDerivAt g g' t) (hh : HasDerivAt h h' t)
    (hk : HasDerivAt k k' t) : HasDerivAt (fun t => ![f t, g t, h t, k t]) ![f', g', h', k'] t := by
  rw [hasDerivAt_pi]; intro i; fin_cases i; exacts [hf, hg, hh, hk]

/-- Enoličnost rešitve homogenega sistema.
pomozno -/
theorem enol {A : Matrix n n ℝ} {x y : ℝ → n → ℝ} (hx : Res A x) (hy : Res A y) (h : x 0 = y 0) : x = y := by
  let L : (n → ℝ) →L[ℝ] (n → ℝ) := (Matrix.mulVecLin A).toContinuousLinearMap
  exact ODE_solution_unique_univ (v := fun _ u => L u) (s := fun _ => univ) (t₀ := 0) (fun _ => L.lipschitzWith.lipschitzOnWith)
    (fun t => ⟨hx t, mem_univ _⟩) (fun t => ⟨hy t, mem_univ _⟩) h

/-- Začetni problem z znano rešitvijo g.
pomozno -/
theorem ivp {A : Matrix n n ℝ} {g : ℝ → n → ℝ} (hg : Res A g) {x₀ : n → ℝ} (h0 : g 0 = x₀) (x : ℝ → n → ℝ) :
    (Res A x ∧ x 0 = x₀) ↔ x = g :=
  ⟨fun h => enol h.1 hg (h.2.trans h0.symm), fun h => h ▸ ⟨hg, h0⟩⟩

/-- Obstoj rešitve z e^(tA).
pomozno -/
theorem obstoj (A : Matrix n n ℝ) (x₀ : n → ℝ) : ∃ x, Res A x ∧ x 0 = x₀ := by
  let L : (n → ℝ) →L[ℝ] (n → ℝ) := (Matrix.mulVecLin A).toContinuousLinearMap
  refine ⟨fun t => (NormedSpace.exp (t • L)) x₀, fun t => ?_, by simp⟩
  have h := (hasDerivAt_exp_smul_const' (𝕂 := ℝ) L t).clm_apply (hasDerivAt_const t x₀)
  exact h.congr_deriv (by simp [L])

/-- Linearna kombinacija rešitev je rešitev.
pomozno -/
theorem lk {A : Matrix n n ℝ} {x y : ℝ → n → ℝ} (hx : Res A x) (hy : Res A y) (a b : ℝ) : Res A (fun t => a • x t + b • y t) :=
  fun t => (((hx t).const_smul a).add ((hy t).const_smul b)).congr_deriv (by
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul])

/-- Prostor rešitev kot podprostor. -/
def prostor (A : Matrix n n ℝ) : Submodule ℝ (ℝ → n → ℝ) where
  carrier := {x | Res A x}
  add_mem' {x y} hx hy := by have := lk hx hy 1 1; simp only [one_smul] at this; exact this
  zero_mem' := fun t => (hasDerivAt_const t (0 : n → ℝ)).congr_deriv (by simp)
  smul_mem' c x hx := by have := lk hx hx c 0; simp only [zero_smul, add_zero] at this; exact this

/-- Nastavek v e^(λt) z danim lastnim vektorjem.
pomozno -/
theorem nas {A : Matrix n n ℝ} {v : n → ℝ} {l : ℝ} (h : A *ᵥ v = l • v) : Res A (fun t => exp (l * t) • v) := fun t =>
  ((hexp l t).smul_const v).congr_deriv (by rw [Matrix.mulVec_smul, h, smul_smul, mul_comm])

/-! ## Razlaga -/

/-- Vrh B pri k₁ > k₂: neenakost Bernoullija.
pomozno -/
theorem vrh_v {k₁ k₂ : ℝ} (h2 : 0 < k₂) (h : k₂ < k₁) (t : ℝ) :
    bf k₁ k₂ t ≤ bf k₁ k₂ (log (k₁ / k₂) / (k₁ - k₂)) ∧
      (bf k₁ k₂ t = bf k₁ k₂ (log (k₁ / k₂) / (k₁ - k₂)) → t = log (k₁ / k₂) / (k₁ - k₂)) := by
  set T := log (k₁ / k₂) / (k₁ - k₂) with hT
  have hd : 0 < k₁ - k₂ := by linarith
  have h1 : 0 < k₁ := by linarith
  have hm : k₂ * exp (-k₂ * T) = k₁ * exp (-k₁ * T) := by
    have e : (k₁ - k₂) * T = log (k₁ / k₂) := by rw [hT]; field_simp
    have e2 : exp (-k₂ * T) = exp (-k₁ * T) * (k₁ / k₂) := by
      rw [← exp_log (show 0 < k₁ / k₂ by positivity), ← exp_add, ← e]; congr 1; ring
    rw [e2]; field_simp
  have hA := exp_pos (-k₁ * T)
  have ea : exp (-k₂ * t) = exp (-k₂ * T) * exp (-k₂ * (t - T)) := by rw [← exp_add]; congr 1; ring
  have eb : exp (-k₁ * t) = exp (-k₁ * T) * exp (-k₂ * (t - T)) ^ (k₁ / k₂) := by
    rw [← exp_mul, ← exp_add]; congr 1; field_simp; ring
  have ec : exp (-k₂ * T) = k₁ / k₂ * exp (-k₁ * T) := by
    rw [div_mul_eq_mul_div, eq_div_iff h2.ne']; linarith
  have hr : 1 < k₁ / k₂ := (one_lt_div h2).2 h
  have hs := exp_pos (-k₂ * (t - T))
  have diff : bf k₁ k₂ T - bf k₁ k₂ t = k₁ / (k₁ - k₂) * exp (-k₁ * T) *
      (exp (-k₂ * (t - T)) ^ (k₁ / k₂) - (1 + k₁ / k₂ * (exp (-k₂ * (t - T)) - 1))) := by
    rw [bf, bf, ea, eb, ec]; ring
  have hc : 0 < k₁ / (k₁ - k₂) * exp (-k₁ * T) := by positivity
  constructor
  · have := one_add_mul_self_le_rpow_one_add (s := exp (-k₂ * (t - T)) - 1) (by linarith) hr.le
    rw [add_sub_cancel] at this
    nlinarith [mul_nonneg hc.le (sub_nonneg.2 this)]
  · intro he
    by_contra hne
    have h0 : exp (-k₂ * (t - T)) - 1 ≠ 0 := by
      rw [sub_ne_zero, Ne, exp_eq_one_iff]
      exact mul_ne_zero (neg_ne_zero.2 h2.ne') (sub_ne_zero.2 hne)
    have := one_add_mul_self_lt_rpow_one_add (s := exp (-k₂ * (t - T)) - 1) (by linarith) h0 hr
    rw [add_sub_cancel] at this
    nlinarith [mul_pos hc (sub_pos.2 this)]

/-- Zamenjava konstant pomnoži b z k₁/k₂.
pomozno -/
theorem bf_zam {k₁ k₂ : ℝ} (h2 : k₂ ≠ 0) (h : k₁ ≠ k₂) (t : ℝ) : bf k₁ k₂ t = k₁ / k₂ * bf k₂ k₁ t := by
  have a : k₁ - k₂ ≠ 0 := sub_ne_zero.2 h
  have b : k₂ - k₁ ≠ 0 := sub_ne_zero.2 h.symm
  rw [bf, bf]
  generalize exp (-k₂ * t) = E
  generalize exp (-k₁ * t) = F
  field_simp
  ring

/-- Čas vrha je simetričen.
pomozno -/
theorem T_zam {k₁ k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) : log (k₁ / k₂) / (k₁ - k₂) = log (k₂ / k₁) / (k₂ - k₁) := by
  rw [log_div h1.ne' h2.ne', log_div h2.ne' h1.ne', ← neg_sub (log k₂), ← neg_sub k₂, neg_div_neg_eq]

/-- Vrh B za poljubni različni konstanti.
pomozno -/
theorem vrh {k₁ k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) (h : k₁ ≠ k₂) (t : ℝ) :
    bf k₁ k₂ t ≤ bf k₁ k₂ (log (k₁ / k₂) / (k₁ - k₂)) ∧
      (bf k₁ k₂ t = bf k₁ k₂ (log (k₁ / k₂) / (k₁ - k₂)) ↔ t = log (k₁ / k₂) / (k₁ - k₂)) := by
  rcases lt_or_gt_of_ne h with h' | h'
  · have a := vrh_v h1 h' t
    have hc : 0 < k₁ / k₂ := by positivity
    rw [T_zam h1 h2, bf_zam h2.ne' h, bf_zam h2.ne' h]
    refine ⟨by gcongr; exact a.1, fun e => a.2 (mul_left_cancel₀ hc.ne' e), fun e => by rw [← e]⟩
  · exact ⟨(vrh_v h2 h' t).1, (vrh_v h2 h' t).2, fun e => by rw [← e]⟩

/-- Meje za ln 2 in ln 4.
pomozno -/
theorem ln4 : log 4 = 2 * log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num

/-- Uvod: pri zamenjanih konstantah 0,20 in 0,050 je vrh B ob istem času, a štirikrat nižji.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#zamenjava-konstant
besedilo: »Če konstanti hitrosti $k_1 = 0{,}20\,\mathrm{min^{-1}}$ in $k_2 = 0{,}050\,\mathrm{min^{-1}}$ zamenjamo, je vrh B ob natanko istem času, le štirikrat nižji.« -/
theorem zamenjava_konstant : ∃ T : ℝ, (∀ t, bf 0.20 0.050 t ≤ bf 0.20 0.050 T) ∧ (∀ t, bf 0.050 0.20 t ≤ bf 0.050 0.20 T) ∧
    (∀ t, bf 0.050 0.20 t = bf 0.050 0.20 T → t = T) ∧ bf 0.050 0.20 T = bf 0.20 0.050 T / 4 ∧ |T - 9.2| < 0.05 := by
  have p1 : (0 : ℝ) < 0.20 := by norm_num
  have p2 : (0 : ℝ) < 0.050 := by norm_num
  have ne : (0.20 : ℝ) ≠ 0.050 := by norm_num
  refine ⟨log (0.20 / 0.050) / (0.20 - 0.050), fun t => (vrh p1 p2 ne t).1, fun t => ?_, fun t => ?_, ?_, ?_⟩
  · rw [T_zam p1 p2]; exact (vrh p2 p1 ne.symm t).1
  · rw [T_zam p1 p2]; exact (vrh p2 p1 ne.symm t).2.1
  · rw [bf_zam p1.ne' ne.symm]; norm_num; ring
  · have e : log (0.20 / 0.050) / (0.20 - 0.050) = 40 / 3 * log 2 := by
      rw [show (0.20 : ℝ) / 0.050 = 4 by norm_num, ln4]; ring
    rw [e]
    exact meja (by linarith [log_two_gt_d9]) (by linarith [log_two_lt_d9])

example := zamenjava_konstant.choose_spec.2.2.1 _ rfl

/-- Krivulja b je razlika dveh eksponentnih funkcij (pri a₀ = 1): b = (4/3)(e^(−0,05t) − e^(−0,20t)).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#razlika-eksponentnih
besedilo: »Krivulja $b$ je razlika dveh eksponentnih funkcij: hitre $e^{-0{,}20t}$ in počasne $e^{-0{,}05t}$« -/
theorem razlika_eksponentnih (t : ℝ) : bf 0.20 0.05 t = 4 / 3 * exp (-0.05 * t) - 4 / 3 * exp (-0.20 * t) := by
  rw [bf]; norm_num; ring

/-- Zapis z matriko: sistem treh enačb je ẋ = Ax z matriko A → B → C.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#zapis-z-matriko
besedilo: »Z $\vec{x} = (a, b, c)^T$ je to $\dot{\vec{x}} = A\vec{x}$ z« -/
theorem zapis_z_matriko (k₁ k₂ : ℝ) (a b c : ℝ → ℝ) : Res (abc k₁ k₂) (fun t => ![a t, b t, c t]) ↔
    ∀ t, HasDerivAt a (-k₁ * a t) t ∧ HasDerivAt b (k₁ * a t - k₂ * b t) t ∧ HasDerivAt c (k₂ * b t) t := by
  refine forall_congr' fun t => ?_
  rw [hasDerivAt_pi, Fin.forall_fin_succ, Fin.forall_fin_two]
  simp [abc, Matrix.mulVec, dotProduct, Fin.sum_univ_three, sub_eq_add_neg]

/-- Izrek o obstoju in enoličnosti ter razsežnost prostora rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#obstoj-enolicnost
besedilo: »Za vsak začetni vektor $\vec{x}(0) = \vec{x}_0$ ima homogeni sistem natanko eno rešitev, definirano za vse $t \in \mathbb{R}$. Rešitve tvorijo vektorski prostor razsežnosti $n$.« -/
theorem obstoj_enolicnost (A : Matrix n n ℝ) :
    (∀ x₀ : n → ℝ, ∃! x : ℝ → n → ℝ, Res A x ∧ x 0 = x₀) ∧ Module.finrank ℝ (prostor A) = Fintype.card n := by
  constructor
  · intro x₀
    obtain ⟨x, hx, h0⟩ := obstoj A x₀
    exact ⟨x, ⟨hx, h0⟩, fun y hy => enol hy.1 hx (hy.2.trans h0.symm)⟩
  · let e : prostor A →ₗ[ℝ] (n → ℝ) :=
      { toFun := fun x => x.1 0, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have he : Function.Bijective e := by
      constructor
      · intro x y h; exact Subtype.ext (enol x.2 y.2 h)
      · intro x₀; obtain ⟨x, hx, h0⟩ := obstoj A x₀; exact ⟨⟨x, hx⟩, h0⟩
    rw [(LinearEquiv.ofBijective e he).finrank_eq, Module.finrank_fintype_fun_eq_card]

/-- Nastavek z lastnim vektorjem: vstavljanje.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#nastavek-vstavimo
besedilo: »Vstavimo: $\lambda\vec{v}e^{\lambda t} = A\vec{v}e^{\lambda t}$, torej« -/
theorem nastavek_vstavimo (A : Matrix n n ℝ) (v : n → ℝ) (l t : ℝ) :
    HasDerivAt (fun t => exp (l * t) • v) (exp (l * t) • (l • v)) t ∧ A *ᵥ (exp (l * t) • v) = exp (l * t) • (A *ᵥ v) ∧
      (exp (l * t) • (l • v) = exp (l * t) • (A *ᵥ v) → A *ᵥ v = l • v) :=
  ⟨((hexp l t).smul_const v).congr_deriv (by rw [smul_smul, mul_comm]), Matrix.mulVec_smul _ _ _, fun h =>
    (smul_right_injective _ (exp_pos (l * t)).ne' h).symm⟩

example := (nastavek_vstavimo (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 1 0).2.2 (by simp)

/-- v e^(λt) je rešitev natanko tedaj, ko je Av = λv.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#nastavek
besedilo: »$$A\vec{v} = \lambda\vec{v}.$$« -/
theorem nastavek (A : Matrix n n ℝ) (v : n → ℝ) (l : ℝ) : Res A (fun t => exp (l * t) • v) ↔ A *ᵥ v = l • v := by
  refine ⟨fun h => ?_, nas⟩
  have := (h 0).unique ((hexp l 0).smul_const v)
  simpa using this

/-- Splošna rešitev z n linearno neodvisnimi lastnimi vektorji.
pomozno -/
theorem spl {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (hv : LinearIndependent ℝ v) (h : ∀ i, A *ᵥ v i = l i • v i)
    (x : ℝ → n → ℝ) : Res A x ↔ ∃ C : n → ℝ, ∀ t, x t = ∑ i, C i • exp (l i * t) • v i := by
  have hr : ∀ C : n → ℝ, Res A (fun t => ∑ i, C i • exp (l i * t) • v i) := fun C t => by
    refine (HasDerivAt.fun_sum fun i _ => (nas (h i) t).const_smul (C i)).congr_deriv ?_
    rw [Matrix.mulVec_sum]; exact Finset.sum_congr rfl fun i _ => (Matrix.mulVec_smul _ _ _).symm
  constructor
  · intro hx
    let b := basisOfLinearIndependentOfCardEqFinrank' v hv (by simp)
    have hb : ∀ i, b i = v i := fun i => by simp [b]
    refine ⟨b.equivFun (x 0), fun t => congrFun (enol hx (hr _) ?_) t⟩
    have := b.sum_equivFun (x 0)
    simp only [hb] at this
    simp only [mul_zero, exp_zero, one_smul]
    exact this.symm
  · rintro ⟨C, hC⟩
    rw [show x = _ from funext hC]; exact hr C

/-- Izrek: splošna rešitev je C₁v₁e^(λ₁t) + ⋯ + Cₙvₙe^(λₙt).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#splosna-resitev
besedilo: »$$\vec{x}(t) = C_1\vec{v}_1e^{\lambda_1t} + \cdots + C_n\vec{v}_ne^{\lambda_nt}.$$« -/
theorem splosna_resitev {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (hv : LinearIndependent ℝ v)
    (h : ∀ i, A *ᵥ v i = l i • v i) (x : ℝ → n → ℝ) : Res A x ↔ ∃ C : n → ℝ, ∀ t, x t = ∑ i, C i • exp (l i * t) • v i :=
  spl hv h x

example := splosna_resitev (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ _ => 1) (l := fun _ => 1)
  (LinearIndependent.of_subsingleton 0 (by intro h; simpa using congrFun h 0)) (by intro i; simp) (fun _ => 0)

/-- Dokaz: x(0) = Σ Cᵢvᵢ z enolično določenimi Cᵢ, ki dajo edino rešitev s tem začetnim pogojem.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#splosna-dokaz
besedilo: »Vsak člen je rešitev (zgoraj), vsota rešitev je rešitev. Ob $t = 0$ je $\vec{x}(0) = C_1\vec{v}_1 + \cdots + C_n\vec{v}_n$. Ker so $\vec{v}_i$ baza prostora $\mathbb{R}^n$, lahko vsak $\vec{x}_0$ zapišemo tako z enolično določenimi $C_i$. Po izreku o enoličnosti je to edina rešitev s tem začetnim pogojem, zato zajame vse rešitve« -/
theorem splosna_dokaz {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (hv : LinearIndependent ℝ v)
    (h : ∀ i, A *ᵥ v i = l i • v i) :
    (∀ i, Res A (fun t => exp (l i * t) • v i)) ∧ (∀ x y, Res A x → Res A y → Res A (fun t => x t + y t)) ∧
      ∀ x₀ : n → ℝ, ∃! C : n → ℝ, x₀ = ∑ i, C i • v i ∧
        ∀ x, Res A x ∧ x 0 = x₀ ↔ x = fun t => ∑ i, C i • exp (l i * t) • v i := by
  refine ⟨fun i => nas (h i), fun x y hx hy => by simpa using lk hx hy 1 1, fun x₀ => ?_⟩
  let b := basisOfLinearIndependentOfCardEqFinrank' v hv (by simp)
  have hb : ∀ i, b i = v i := fun i => by simp [b]
  have h1 := b.sum_equivFun x₀
  simp only [hb] at h1
  refine ⟨b.equivFun x₀, ⟨h1.symm, fun x => ?_⟩, ?_⟩
  · refine ivp ((spl hv h _).2 ⟨_, fun t => rfl⟩) ?_ x
    simp only [mul_zero, exp_zero, one_smul]
    exact h1
  · rintro C ⟨hC, -⟩
    have : ∑ i, C i • b i = x₀ := by simp only [hb]; exact hC.symm
    rw [← this, b.equivFun_apply, Module.Basis.repr_sum_self]

example := (splosna_dokaz (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ _ => 1) (l := fun _ => 1)
  (LinearIndependent.of_subsingleton 0 (by intro h; simpa using congrFun h 0)) (by intro i; simp)).2.1 (fun _ => 0) (fun _ => 0)
  (prostor _).zero_mem (prostor _).zero_mem

/-- Lastna vrednost 0: A(0,0,1)ᵀ = 0; če je vsota vsakega stolpca 0, je 0 lastna vrednost.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#lastna-nic
besedilo: »Res, $A(0, 0, 1)^T = \vec{0}$, ker je zadnji stolpec matrike ničeln. Lastna vrednost $0$ se pojavi vedno, kadar se celotna množina ohranja (vsota vsakega stolpca matrike je $0$).« -/
theorem lastna_nic (k₁ k₂ : ℝ) : abc k₁ k₂ *ᵥ ![0, 0, 1] = 0 ∧ (∀ i, abc k₁ k₂ i 2 = 0) ∧ (∀ j, ∑ i, abc k₁ k₂ i j = 0) ∧
    ∀ (m : ℕ) (A : Matrix (Fin (m + 1)) (Fin (m + 1)) ℝ), (∀ j, ∑ i, A i j = 0) → ∃ v ≠ 0, A *ᵥ v = (0 : ℝ) • v := by
  refine ⟨?_, ?_, ?_, fun m A h => ?_⟩
  · ext i; fin_cases i <;> simp [abc, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  · intro i; fin_cases i <;> simp [abc]
  · intro j; fin_cases j <;> simp [abc, Fin.sum_univ_three]
  · have hd : A.det = 0 := Matrix.exists_vecMul_eq_zero_iff.1 ⟨fun _ => 1, fun h => by simpa using congrFun h 0, by
      ext j; simpa [Matrix.vecMul, dotProduct] using h j⟩
    obtain ⟨v, hv, h2⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hd
    exact ⟨v, hv, by rw [h2, zero_smul]⟩

example := (lastna_nic 1 1).2.2.2 0 0 (by simp)

/-- Lastni vektor p + iq realne matrike za α + iβ: Ap = αp − βq, Aq = βp + αq.
pomozno -/
theorem kompl {A : Matrix n n ℝ} {p q : n → ℝ} {α β : ℝ}
    (h : A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i) = ((α : ℂ) + Complex.I * β) • fun i => (p i : ℂ) + Complex.I * q i) :
    A *ᵥ p = α • p - β • q ∧ A *ᵥ q = β • p + α • q := by
  have h1 : ∀ i, (A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i)) i =
      ((A *ᵥ p) i : ℂ) + Complex.I * ((A *ᵥ q) i : ℂ) := fun i => by
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Complex.coe_algebraMap, Complex.ofReal_sum, Complex.ofReal_mul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  constructor <;> ext i
  · have := congrArg Complex.re ((h1 i).symm.trans (congrFun h i))
    simpa using this
  · have := congrArg Complex.im ((h1 i).symm.trans (congrFun h i))
    simp at this
    simp [this]; ring

/-- Kompleksne lastne vrednosti realne matrike nastopajo v parih α ± iβ.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#konjugirani-par
besedilo: »Pri realni $A$ nastopajo v parih $\lambda = \alpha \pm i\beta$« -/
theorem konjugirani_par (A : Matrix n n ℝ) (v : n → ℂ) (l : ℂ) (h : A.map (algebraMap ℝ ℂ) *ᵥ v = l • v) (hv : v ≠ 0) :
    ∃ w ≠ 0, A.map (algebraMap ℝ ℂ) *ᵥ w = (starRingEnd ℂ) l • w := by
  refine ⟨fun i => (starRingEnd ℂ) (v i), fun h0 => hv ?_, ?_⟩
  · ext i; simpa using congrFun h0 i
  · ext i
    have := congrArg (starRingEnd ℂ) (congrFun h i)
    simpa [Matrix.mulVec, dotProduct] using this

example := konjugirani_par (1 : Matrix (Fin 1) (Fin 1) ℝ) (fun _ => 1) 1 (by simp) (fun h => by simpa using congrFun h 0)

/-- Eulerjeva formula za v e^(λt).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#euler
besedilo: »$$\vec{v}e^{\lambda t} = e^{\alpha t}(\vec{p} + i\vec{q})(\cos\beta t + i\sin\beta t).$$« -/
theorem euler (α β t p q : ℝ) : ((p : ℂ) + Complex.I * q) * Complex.exp (((α : ℂ) + Complex.I * β) * t) =
    (exp (α * t) : ℂ) * ((p : ℂ) + Complex.I * q) * ((cos (β * t) : ℂ) + Complex.I * (sin (β * t) : ℂ)) := by
  rw [show ((α : ℂ) + Complex.I * β) * t = ((α * t : ℝ) : ℂ) + ((β * t : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_add,
    Complex.exp_mul_I]
  push_cast; ring

/-- Prva realna rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#realna-prva
besedilo: »$$\vec{x}_1 = e^{\alpha t}(\vec{p}\cos\beta t - \vec{q}\sin\beta t),$$« -/
theorem realna_prva {A : Matrix n n ℝ} {p q : n → ℝ} {α β : ℝ}
    (h : A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i) = ((α : ℂ) + Complex.I * β) • fun i => (p i : ℂ) + Complex.I * q i) :
    Res A (fun t => exp (α * t) • (cos (β * t) • p - sin (β * t) • q)) := by
  obtain ⟨h1, h2⟩ := kompl h
  intro t
  have hc : HasDerivAt (fun t => cos (β * t)) (-β * sin (β * t)) t := (((hasDerivAt_id' t).const_mul β).cos).congr_deriv (by ring)
  have hs : HasDerivAt (fun t => sin (β * t)) (β * cos (β * t)) t := (((hasDerivAt_id' t).const_mul β).sin).congr_deriv (by ring)
  refine ((hexp α t).smul ((hc.smul_const p).sub (hs.smul_const q))).congr_deriv ?_
  rw [Matrix.mulVec_smul, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul, h1, h2]
  ext i; simp; ring

/-- Druga realna rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#realna-druga
besedilo: »$$\vec{x}_2 = e^{\alpha t}(\vec{p}\sin\beta t + \vec{q}\cos\beta t).$$« -/
theorem realna_druga {A : Matrix n n ℝ} {p q : n → ℝ} {α β : ℝ}
    (h : A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (p i : ℂ) + Complex.I * q i) = ((α : ℂ) + Complex.I * β) • fun i => (p i : ℂ) + Complex.I * q i) :
    Res A (fun t => exp (α * t) • (sin (β * t) • p + cos (β * t) • q)) := by
  obtain ⟨h1, h2⟩ := kompl h
  intro t
  have hc : HasDerivAt (fun t => cos (β * t)) (-β * sin (β * t)) t := (((hasDerivAt_id' t).const_mul β).cos).congr_deriv (by ring)
  have hs : HasDerivAt (fun t => sin (β * t)) (β * cos (β * t)) t := (((hasDerivAt_id' t).const_mul β).sin).congr_deriv (by ring)
  refine ((hexp α t).smul ((hs.smul_const p).add (hc.smul_const q))).congr_deriv ?_
  rw [Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, h1, h2]
  ext i; simp; ring

example := realna_prva (A := !![0, 1; -5, -2]) (p := ![1, -1]) (q := ![0, 2]) (α := -1) (β := 2) (by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Complex.ext_iff]; norm_num)
example := realna_druga (A := !![0, 1; -5, -2]) (p := ![1, -1]) (q := ![0, 2]) (α := -1) (β := 2) (by
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Complex.ext_iff]; norm_num)

/-- Druga rešitev s posplošenim lastnim vektorjem.
pomozno -/
theorem pospl [DecidableEq n] {A : Matrix n n ℝ} {v w : n → ℝ} {l : ℝ} (hv : A *ᵥ v = l • v) (hw : (A - l • (1 : Matrix n n ℝ)) *ᵥ w = v) :
    Res A (fun t => exp (l * t) • (t • v + w)) := by
  have hw' : A *ᵥ w = v + l • w := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] at hw; rw [← hw]; abel
  intro t
  refine ((hexp l t).smul (((hasDerivAt_id' t).smul_const v).add_const w)).congr_deriv ?_
  rw [Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_smul, hv, hw']
  ext i; simp; ring

/-- x₂ = e^(λt)(vt + w), (A − λI)w = v.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#posploseni
besedilo: »$$\vec{x}_2 = e^{\lambda t}(\vec{v}\,t + \vec{w}), \qquad (A - \lambda I)\vec{w} = \vec{v}.$$« -/
theorem posploseni [DecidableEq n] {A : Matrix n n ℝ} {v w : n → ℝ} {l : ℝ} (hv : A *ᵥ v = l • v) (hw : (A - l • (1 : Matrix n n ℝ)) *ᵥ w = v) :
    Res A (fun t => exp (l * t) • (t • v + w)) := pospl hv hw

example := posploseni (A := !![-1, 0; 1, -1]) (v := ![0, 1]) (w := ![1, 0]) (l := -1)
  (by ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two])
  (by ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two])

/-- Enačba drugega reda ÿ + pẏ + qy = 0 je sistem za (y, ẏ).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#drugi-red-sistem
besedilo: »$$\dot{\vec{x}} = \begin{pmatrix} 0 & 1 \\ -q & -p \end{pmatrix}\vec{x}.$$« -/
theorem drugi_red_sistem (p q : ℝ) (y y₁ : ℝ → ℝ) : Res !![0, 1; -q, -p] (fun t => ![y t, y₁ t]) ↔
    ∀ t, HasDerivAt y (y₁ t) t ∧ HasDerivAt y₁ (-p * y₁ t - q * y t) t := by
  refine forall_congr' fun t => ?_
  rw [hasDerivAt_pi, Fin.forall_fin_two]
  have e : -(q * y t) + -(p * y₁ t) = -(p * y₁ t) - q * y t := by ring
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, e]

/-! ## Primer 1 -/

/-- Eksplicitna rešitev sistema z matriko (1 2; 2 1).
pomozno -/
theorem p1 : Res !![1, 2; 2, 1] (fun t => ![2 * exp (3 * t) + exp (-1 * t), 2 * exp (3 * t) - exp (-1 * t)]) := fun t =>
  (d2 (((hexp 3 t).const_mul 2).add (hexp (-1) t)) (((hexp 3 t).const_mul 2).sub (hexp (-1) t))).congr_deriv (by
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring)

/-- Začetni problem primera 1 in njegova edina rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-problem
besedilo: »$$\dot{\vec{x}} = \begin{pmatrix} 1 & 2 \\ 2 & 1 \end{pmatrix}\vec{x}, \qquad \vec{x}(0) = \begin{pmatrix} 3 \\ 1 \end{pmatrix}.$$« -/
theorem p1_problem (x : ℝ → Fin 2 → ℝ) : (Res !![1, 2; 2, 1] x ∧ x 0 = ![3, 1]) ↔
    x = fun t => ![2 * exp (3 * t) + exp (-1 * t), 2 * exp (3 * t) - exp (-1 * t)] :=
  ivp p1 (by norm_num) x

/-- Formula za 2 × 2.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-formula
besedilo: »$\det(A - \lambda I) = 0$; $\quad \vec{x} = C_1\vec{v}_1e^{\lambda_1t} + C_2\vec{v}_2e^{\lambda_2t}$« -/
theorem p1_formula {A : Matrix (Fin 2) (Fin 2) ℝ} {v : Fin 2 → Fin 2 → ℝ} {l : Fin 2 → ℝ} (hv : LinearIndependent ℝ v)
    (h : ∀ i, A *ᵥ v i = l i • v i) (x : ℝ → Fin 2 → ℝ) :
    (∀ i, (A - l i • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = 0) ∧
      (Res A x ↔ ∃ C : Fin 2 → ℝ, ∀ t, x t = C 0 • exp (l 0 * t) • v 0 + C 1 • exp (l 1 * t) • v 1) := by
  refine ⟨fun i => Matrix.exists_mulVec_eq_zero_iff.1 ⟨v i, hv.ne_zero i, ?_⟩, ?_⟩
  · rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, h i, sub_self]
  · rw [spl hv h]; simp only [Fin.sum_univ_two]

example := p1_formula (A := 1) (v := ![![1, 0], ![0, 1]]) (l := ![1, 1])
  (by rw [LinearIndependent.pair_iff]; intro s t h; have a := congrFun h 0; have b := congrFun h 1; simp at a b; exact ⟨a, b⟩)
  (by intro i; fin_cases i <;> simp) (fun _ => 0)

/-- Korak 1: lastni vrednosti 3 in −1.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-korak1
besedilo: »$\det(A - \lambda I) = (1 - \lambda)^2 - 4 = 0$, torej $1 - \lambda = \pm 2$: $\lambda_1 = 3$, $\lambda_2 = -1$.« -/
theorem p1_korak1 (l : ℝ) : (!![1, 2; 2, 1] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (1 - l) ^ 2 - 4 ∧
    ((1 - l) ^ 2 - 4 = 0 ↔ 1 - l = 2 ∨ 1 - l = -2) ∧ ((1 - l) ^ 2 - 4 = 0 ↔ l = 3 ∨ l = -1) := by
  have h : (1 - l) ^ 2 - 4 = (l - 3) * (l + 1) := by ring
  have h' : (1 - l) ^ 2 - 4 = 0 ↔ l = 3 ∨ l = -1 := by rw [h, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  refine ⟨by simp [Matrix.det_fin_two]; ring, ?_, h'⟩
  rw [h']
  constructor <;> rintro (h | h)
  · right; linarith
  · left; linarith
  · right; linarith
  · left; linarith

/-- Korak 2: lastna vektorja (1, 1) in (1, −1).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-korak2
besedilo: »Za $\lambda_1 = 3$: $-2v_1 + 2v_2 = 0$, $\vec{v}_1 = (1, 1)^T$. Za $\lambda_2 = -1$: $2v_1 + 2v_2 = 0$, $\vec{v}_2 = (1, -1)^T$.« -/
theorem p1_korak2 (v₁ v₂ : ℝ) : ((!![1, 2; 2, 1] - (3 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) *ᵥ ![v₁, v₂] = 0 ↔ -2 * v₁ + 2 * v₂ = 0) ∧
    ((!![1, 2; 2, 1] - (-1 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) *ᵥ ![v₁, v₂] = 0 ↔ 2 * v₁ + 2 * v₂ = 0) ∧
    !![1, 2; 2, 1] *ᵥ ![(1 : ℝ), 1] = (3 : ℝ) • ![(1 : ℝ), 1] ∧ !![1, 2; 2, 1] *ᵥ ![(1 : ℝ), -1] = (-1 : ℝ) • ![(1 : ℝ), -1] := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    constructor
    · intro h; linarith [h.1]
    · intro h; constructor <;> linarith
  · rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    constructor
    · intro h; linarith [h.1]
    · intro h; constructor <;> linarith
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

/-- Korak 3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-korak3
besedilo: »Začetni pogoj: $C_1 + C_2 = 3$ in $C_1 - C_2 = 1$, torej $C_1 = 2$, $C_2 = 1$.« -/
theorem p1_korak3 (C₁ C₂ : ℝ) : (C₁ • ![1, 1] + C₂ • ![1, -1] = ![(3 : ℝ), 1] ↔ C₁ + C₂ = 3 ∧ C₁ - C₂ = 1) ∧
    (C₁ + C₂ = 3 ∧ C₁ - C₂ = 1 ↔ C₁ = 2 ∧ C₂ = 1) := by
  constructor
  · rw [funext_iff, Fin.forall_fin_two]; simp [sub_eq_add_neg]
  · constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

/-- Korak 4: rešitev, preizkus in neomejenost.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p1-korak4
besedilo: »Odgovor: $x_1 = 2e^{3t} + e^{-t}$, $x_2 = 2e^{3t} - e^{-t}$. Preizkus: $\dot x_1 = 6e^{3t} - e^{-t}$ in $x_1 + 2x_2 = 6e^{3t} - e^{-t}$. Ker je $\lambda_1 > 0$, rešitev neomejeno raste« -/
theorem p1_korak4 : (∀ x : ℝ → Fin 2 → ℝ, (Res !![1, 2; 2, 1] x ∧ x 0 = ![3, 1]) ↔
      x = fun t => ![2 * exp (3 * t) + exp (-1 * t), 2 * exp (3 * t) - exp (-1 * t)]) ∧
    (∀ t : ℝ, HasDerivAt (fun t => 2 * exp (3 * t) + exp (-1 * t)) (6 * exp (3 * t) - exp (-1 * t)) t ∧
      (2 * exp (3 * t) + exp (-1 * t)) + 2 * (2 * exp (3 * t) - exp (-1 * t)) = 6 * exp (3 * t) - exp (-1 * t)) ∧
    (0 : ℝ) < 3 ∧ Tendsto (fun t => 2 * exp (3 * t) + exp (-1 * t)) atTop atTop := by
  refine ⟨p1_problem, fun t => ⟨(((hexp 3 t).const_mul 2).add (hexp (-1) t)).congr_deriv (by ring), by ring⟩, by norm_num, ?_⟩
  refine tendsto_atTop_mono (f := fun t => t) (fun t => ?_) tendsto_id
  have h1 := add_one_le_exp (3 * t)
  have h2 := exp_pos (-1 * t)
  have h3 := exp_pos (3 * t)
  rcases le_or_gt 0 t with h | h <;> linarith

/-! ## Primer 2 -/

/-- Rešitev nosilca kot sistem.
pomozno -/
theorem p2 : Res !![0, 1; -5, -2] (fun t => ![exp (-1 * t) * (cos (2 * t) + 1 / 2 * sin (2 * t)), exp (-1 * t) * (-5 / 2 * sin (2 * t))]) := by
  intro t
  have hc : HasDerivAt (fun t => cos (2 * t)) (-2 * sin (2 * t)) t := (((hasDerivAt_id' t).const_mul 2).cos).congr_deriv (by ring)
  have hs : HasDerivAt (fun t => sin (2 * t)) (2 * cos (2 * t)) t := (((hasDerivAt_id' t).const_mul 2).sin).congr_deriv (by ring)
  refine (d2 ((hexp (-1) t).mul (hc.add (hs.const_mul (1 / 2)))) ((hexp (-1) t).mul (hs.const_mul (-5 / 2)))).congr_deriv ?_
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

/-- Korak 1: karakteristični polinom in ničli −1 ± 2i.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p2-korak1
besedilo: »$A = \begin{pmatrix} 0 & 1 \\ -5 & -2 \end{pmatrix}$, karakteristični polinom $\lambda^2 + 2\lambda + 5 = 0$, $\lambda = -1 \pm 2i$.« -/
theorem p2_korak1 : (∀ l : ℝ, (!![0, 1; -5, -2] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = l ^ 2 + 2 * l + 5) ∧
    ∀ l : ℂ, l ^ 2 + 2 * l + 5 = 0 ↔ l = -1 + 2 * Complex.I ∨ l = -1 - 2 * Complex.I := by
  refine ⟨fun l => by simp [Matrix.det_fin_two]; ring, fun l => ?_⟩
  have h : l ^ 2 + 2 * l + 5 = (l - (-1 + 2 * Complex.I)) * (l - (-1 - 2 * Complex.I)) := by
    linear_combination (4 : ℂ) * Complex.I_sq
  rw [h, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Korak 2: lastni vektor (1, −1 + 2i) = p + iq.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p2-korak2
besedilo: »Za $\lambda = -1 + 2i$ prva vrstica $(A - \lambda I)\vec{v} = \vec{0}$ da $(1 - 2i)v_1 + v_2 = 0$; izberemo $v_1 = 1$, $v_2 = -1 + 2i$. Torej $\vec{p} = (1, -1)^T$, $\vec{q} = (0, 2)^T$.« -/
theorem p2_korak2 : (∀ v₁ v₂ : ℂ, (0 - (-1 + 2 * Complex.I)) * v₁ + 1 * v₂ = 0 ↔ (1 - 2 * Complex.I) * v₁ + v₂ = 0) ∧
    (1 - 2 * Complex.I) * 1 + (-1 + 2 * Complex.I) = 0 ∧
    -5 * 1 + (-2 - (-1 + 2 * Complex.I)) * (-1 + 2 * Complex.I) = 0 ∧
    (![1, -1 + 2 * Complex.I] : Fin 2 → ℂ) = fun i => ((![1, -1] i : ℝ) : ℂ) + Complex.I * ((![0, 2] i : ℝ) : ℂ) := by
  refine ⟨fun a b => ?_, by ring, by linear_combination (-4 : ℂ) * Complex.I_sq, ?_⟩
  · rw [show (0 - (-1 + 2 * Complex.I)) * a + 1 * b = (1 - 2 * Complex.I) * a + b by ring]
  · ext i; fin_cases i <;> simp; ring

/-- Korak 3: realni rešitvi.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p2-korak3
besedilo: »Realni rešitvi: $\vec{x}_1 = e^{-t}(\cos 2t,\ -\cos 2t - 2\sin 2t)^T$, $\vec{x}_2 = e^{-t}(\sin 2t,\ -\sin 2t + 2\cos 2t)^T$.« -/
theorem p2_korak3 : Res !![0, 1; -5, -2] (fun t => ![exp (-1 * t) * cos (2 * t), exp (-1 * t) * (-cos (2 * t) - 2 * sin (2 * t))]) ∧
    Res !![0, 1; -5, -2] (fun t => ![exp (-1 * t) * sin (2 * t), exp (-1 * t) * (-sin (2 * t) + 2 * cos (2 * t))]) := by
  have hc : ∀ t : ℝ, HasDerivAt (fun t => cos (2 * t)) (-2 * sin (2 * t)) t := fun t => (((hasDerivAt_id' t).const_mul 2).cos).congr_deriv (by ring)
  have hs : ∀ t : ℝ, HasDerivAt (fun t => sin (2 * t)) (2 * cos (2 * t)) t := fun t => (((hasDerivAt_id' t).const_mul 2).sin).congr_deriv (by ring)
  constructor <;> intro t
  · refine (d2 ((hexp (-1) t).mul (hc t)) ((hexp (-1) t).mul ((hc t).neg.sub ((hs t).const_mul 2)))).congr_deriv ?_
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring
  · refine (d2 ((hexp (-1) t).mul (hs t)) ((hexp (-1) t).mul ((hs t).neg.add ((hc t).const_mul 2)))).congr_deriv ?_
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

/-- Korak 4: konstanti.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p2-korak4
besedilo: »Ob $t = 0$: $C_1(1, -1) + C_2(0, 2) = (1, 0)$, torej $C_1 = 1$ in $-1 + 2C_2 = 0$, $C_2 = \frac{1}{2}$.« -/
theorem p2_korak4 (C₁ C₂ : ℝ) : (C₁ • ![1, -1] + C₂ • ![0, 2] = ![(1 : ℝ), 0] ↔ C₁ = 1 ∧ -1 + 2 * C₂ = 0) ∧ (-1 + 2 * C₂ = 0 ↔ C₂ = 1 / 2) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [funext_iff, Fin.forall_fin_two]
  simp
  rintro rfl
  constructor <;> intro h <;> linarith

/-- Korak 5: y(t) = e^(−t)(cos 2t + ½ sin 2t) je edina rešitev ÿ + 2ẏ + 5y = 0, y(0) = 1, ẏ(0) = 0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p2-korak5
besedilo: »Prva komponenta je $y$: $y(t) = e^{-t}\left(\cos 2t + \tfrac{1}{2}\sin 2t\right)« -/
theorem p2_korak5 (y y₁ : ℝ → ℝ) (h : ∀ t, HasDerivAt y (y₁ t) t ∧ HasDerivAt y₁ (-2 * y₁ t - 5 * y t) t) (h0 : y 0 = 1) (h1 : y₁ 0 = 0) :
    ∀ t, y t = exp (-1 * t) * (cos (2 * t) + 1 / 2 * sin (2 * t)) := by
  have := (ivp p2 (x₀ := ![1, 0]) (by simp) (fun t => ![y t, y₁ t])).1 ⟨(drugi_red_sistem 2 5 y y₁).2 h, by simp [h0, h1]⟩
  intro t
  simpa using congrFun (congrFun this t) 0

example := p2_korak5 _ _ ((drugi_red_sistem 2 5 _ _).1 p2) (by simp) (by simp)

/-! ## Primer 3 -/

/-- Rešitev sistema A → B → C.
pomozno -/
theorem p3 {k₁ k₂ : ℝ} (h : k₁ ≠ k₂) (a₀ : ℝ) : Res (abc k₁ k₂) (fun t => ![a₀ * exp (-k₁ * t),
    k₁ * a₀ / (k₁ - k₂) * (exp (-k₂ * t) - exp (-k₁ * t)),
    a₀ - a₀ * exp (-k₁ * t) - k₁ * a₀ / (k₁ - k₂) * (exp (-k₂ * t) - exp (-k₁ * t))]) := by
  have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.2 h
  intro t
  have ha := (hexp (-k₁) t).const_mul a₀
  have hb := ((hexp (-k₂) t).sub (hexp (-k₁) t)).const_mul (k₁ * a₀ / (k₁ - k₂))
  refine (d3 ha hb ((ha.const_sub a₀).sub hb)).congr_deriv ?_
  ext i; fin_cases i <;> simp [abc, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> field_simp <;> ring

/-- Lastne vrednosti matrike A → B → C.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-lastne
besedilo: »$\dot{\vec{x}} = A\vec{x}$ z lastnimi vrednostmi $-k_1$, $-k_2$, $0$« -/
theorem p3_lastne (k₁ k₂ l : ℝ) : (abc k₁ k₂ - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = 0 ↔ l = -k₁ ∨ l = -k₂ ∨ l = 0 := by
  have h : (abc k₁ k₂ - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = -((l + k₁) * ((l + k₂) * l)) := by
    simp [abc, Matrix.det_fin_three]; ring
  rw [h, neg_eq_zero, mul_eq_zero, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]

/-- Korak 2: lastni vektorji.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak2
besedilo: »Lastni vektorji: za $-k_1$ iz $k_1v_1 + (k_1 - k_2)v_2 = 0$ in $k_2v_2 + k_1v_3 = 0$ dobimo $\vec{v}_1 = (k_1 - k_2,\ -k_1,\ k_2)^T$; za $-k_2$: $\vec{v}_2 = (0, 1, -1)^T$; za $0$: $\vec{v}_3 = (0, 0, 1)^T$.« -/
theorem p3_korak2 (k₁ k₂ : ℝ) : (∀ v₁ v₂ v₃ : ℝ, abc k₁ k₂ *ᵥ ![v₁, v₂, v₃] = (-k₁) • ![v₁, v₂, v₃] ↔
      k₁ * v₁ + (k₁ - k₂) * v₂ = 0 ∧ k₂ * v₂ + k₁ * v₃ = 0) ∧
    abc k₁ k₂ *ᵥ ![k₁ - k₂, -k₁, k₂] = (-k₁) • ![k₁ - k₂, -k₁, k₂] ∧ abc k₁ k₂ *ᵥ ![0, 1, -1] = (-k₂) • ![0, 1, -1] ∧
    abc k₁ k₂ *ᵥ ![0, 0, 1] = (0 : ℝ) • ![0, 0, 1] := by
  refine ⟨fun a b c => ?_, ?_, ?_, ?_⟩
  · rw [funext_iff, Fin.forall_fin_succ, Fin.forall_fin_two]
    simp [abc, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith
  all_goals ext i; fin_cases i <;> simp [abc, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring

/-- Korak 3: konstante.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak3
besedilo: »Začetni pogoj $(a_0, 0, 0)$: prva komponenta da $C_1 = \frac{a_0}{k_1 - k_2}$; druga $-k_1C_1 + C_2 = 0$, torej $C_2 = \frac{k_1a_0}{k_1 - k_2}$; tretja $k_2C_1 - C_2 + C_3 = 0$, torej $C_3 = a_0$.« -/
theorem p3_korak3 {k₁ k₂ : ℝ} (h : k₁ ≠ k₂) (a₀ C₁ C₂ C₃ : ℝ) :
    ((k₁ - k₂) * C₁ = a₀ ∧ -k₁ * C₁ + C₂ = 0 ∧ k₂ * C₁ - C₂ + C₃ = 0) ↔
      C₁ = a₀ / (k₁ - k₂) ∧ C₂ = k₁ * a₀ / (k₁ - k₂) ∧ C₃ = a₀ := by
  have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.2 h
  constructor
  · rintro ⟨h1, h2, h3⟩
    have e1 : C₁ = a₀ / (k₁ - k₂) := by rw [eq_div_iff hd]; linarith
    have e2 : C₂ = k₁ * a₀ / (k₁ - k₂) := by rw [mul_div_assoc, ← e1]; linarith
    exact ⟨e1, e2, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨by field_simp, by ring, by field_simp; ring⟩

example := p3_korak3 (k₁ := 2) (k₂ := 1) (by norm_num) 1 1 2 1

/-- Korak 4: rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak4
besedilo: »Rešitev: $a = a_0e^{-k_1t}$, $b = \frac{k_1a_0}{k_1 - k_2}\left(e^{-k_2t} - e^{-k_1t}\right)$, $c = a_0 - a - b$ (vsota se ohranja).« -/
theorem p3_korak4 {k₁ k₂ : ℝ} (h : k₁ ≠ k₂) (a₀ : ℝ) (x : ℝ → Fin 3 → ℝ) : (Res (abc k₁ k₂) x ∧ x 0 = ![a₀, 0, 0]) ↔
    x = fun t => ![a₀ * exp (-k₁ * t), k₁ * a₀ / (k₁ - k₂) * (exp (-k₂ * t) - exp (-k₁ * t)),
      a₀ - a₀ * exp (-k₁ * t) - k₁ * a₀ / (k₁ - k₂) * (exp (-k₂ * t) - exp (-k₁ * t))] :=
  ivp (p3 h a₀) (by simp) x

example := p3_korak4 (k₁ := 2) (k₂ := 1) (by norm_num) 1 (fun _ => 0)

/-- Korak 5: ḃ = 0 natanko pri t_max; ln 4/0,15 ≈ 9,24.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak5
besedilo: »Vrh: $\dot b = 0$ da $k_2e^{-k_2t} = k_1e^{-k_1t}$, torej $t_{\max} = \frac{\ln(k_1/k_2)}{k_1 - k_2} = \frac{\ln 4}{0{,}15}\,\mathrm{min} \approx 9{,}24\,\mathrm{min}$.« -/
theorem p3_korak5 : (∀ k₁ k₂ : ℝ, 0 < k₁ → 0 < k₂ → k₁ ≠ k₂ → ∀ t, HasDerivAt (bf k₁ k₂)
      (k₁ / (k₁ - k₂) * (-k₂ * exp (-k₂ * t) - -k₁ * exp (-k₁ * t))) t ∧
      (k₁ / (k₁ - k₂) * (-k₂ * exp (-k₂ * t) - -k₁ * exp (-k₁ * t)) = 0 ↔ k₂ * exp (-k₂ * t) = k₁ * exp (-k₁ * t)) ∧
      (k₂ * exp (-k₂ * t) = k₁ * exp (-k₁ * t) ↔ t = log (k₁ / k₂) / (k₁ - k₂))) ∧
    log (0.20 / 0.050) / (0.20 - 0.050) = log 4 / 0.15 ∧ |log 4 / 0.15 - 9.24| < 0.005 := by
  refine ⟨fun k₁ k₂ h1 h2 h t => ⟨((hexp (-k₂) t).sub (hexp (-k₁) t)).const_mul _, ?_, ?_⟩, by norm_num, ?_⟩
  · have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.2 h
    rw [mul_eq_zero, or_iff_right (div_ne_zero h1.ne' hd)]
    constructor <;> intro h <;> linarith
  · have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.2 h
    rw [eq_div_iff hd, log_div h1.ne' h2.ne', ← exp_log h1, ← exp_log h2, log_exp, log_exp, ← exp_add, ← exp_add, exp_log h1, exp_log h2,
      exp_eq_exp]
    constructor <;> intro h <;> linarith
  · rw [ln4]
    have e : 2 * log 2 / 0.15 = 40 / 3 * log 2 := by ring
    rw [e]
    exact meja (by linarith [log_two_gt_d9]) (by linarith [log_two_lt_d9])

example := p3_korak5.1 2 1 two_pos one_pos (by norm_num) 0

/-- Korak 6: simetrija časa vrha, vrh se zniža za faktor k₂/k₁ = 1/4.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak6
besedilo: »Izraz je simetričen: zamenjava $k_1 \leftrightarrow k_2$ zamenja predznak števca in imenovalca, $t_{\max}$ ostane enak. Spremeni pa se faktor $\frac{k_1}{k_1 - k_2}$ pred oklepajem, zato se vrh zniža za faktor $k_2/k_1 = \frac{1}{4}$.« -/
theorem p3_korak6 : (∀ k₁ k₂ : ℝ, 0 < k₁ → 0 < k₂ → k₁ ≠ k₂ → log (k₁ / k₂) / (k₁ - k₂) = log (k₂ / k₁) / (k₂ - k₁) ∧
      log (k₂ / k₁) = -log (k₁ / k₂) ∧ k₂ - k₁ = -(k₁ - k₂) ∧ ∀ t, bf k₂ k₁ t = k₂ / k₁ * bf k₁ k₂ t) ∧
    (0.050 : ℝ) / 0.20 = 1 / 4 :=
  ⟨fun k₁ k₂ h1 h2 h => ⟨T_zam h1 h2, by rw [← log_inv, inv_div], by ring, bf_zam h1.ne' h.symm⟩, by norm_num⟩

example := p3_korak6.1 2 1 two_pos one_pos (by norm_num)

/-- Meje za e^(−0,4621).
pomozno -/
theorem e4621 : 0.6299 < exp (-0.4621) ∧ exp (-0.4621) < 0.6300 := by
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have hw : exp (-0.4621) ^ 3 = exp (-0.69315) ^ 2 := by rw [← exp_nat_mul, ← exp_nat_mul]; norm_num
  have h2 : exp (-log 2) = 1 / 2 := by rw [exp_neg, exp_log two_pos, one_div]
  have u : exp (-0.69315) < 1 / 2 := by rw [← h2, exp_lt_exp]; linarith
  have l : 0.499998 < exp (-0.69315) := by
    have e : exp (-0.69315) = 1 / 2 * exp (log 2 - 0.69315) := by rw [← h2, ← exp_add]; congr 1; ring
    have := add_one_le_exp (log 2 - 0.69315)
    rw [e]; linarith
  have hp := exp_pos (-0.4621)
  constructor
  · refine lt_of_pow_lt_pow_left₀ 3 hp.le ?_
    rw [hw]; nlinarith
  · refine lt_of_pow_lt_pow_left₀ 3 (by norm_num) ?_
    rw [hw]; nlinarith [exp_pos (-0.69315)]

/-- Korak 7: b_max ≈ 0,630.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak7
besedilo: »Vrednost vrha (s $\frac{k_1}{k_1 - k_2} = \frac{4}{3}$): $b_{\max} = \frac{4}{3}\left(e^{-0{,}4621} - e^{-1{,}8484}\right)\,\mathrm{mol/L} \approx 0{,}630\,\mathrm{mol/L}$.« -/
theorem p3_korak7 : (0.20 : ℝ) / (0.20 - 0.050) = 4 / 3 ∧ |4 / 3 * (exp (-0.4621) - exp (-1.8484)) - 0.630| < 0.0005 ∧
    |0.050 * (log 4 / 0.15) - 0.4621| < 0.00005 ∧ |0.20 * (log 4 / 0.15) - 1.8484| < 0.00005 := by
  obtain ⟨l, u⟩ := e4621
  have e : exp (-1.8484) = exp (-0.4621) ^ 4 := by rw [← exp_nat_mul]; norm_num
  have h1 : (0.6299 : ℝ) ^ 4 < exp (-0.4621) ^ 4 := by gcongr
  have h2 : exp (-0.4621) ^ 4 < (0.6300 : ℝ) ^ 4 := by gcongr
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have e1 : 0.050 * (log 4 / 0.15) = 2 / 3 * log 2 := by rw [ln4]; ring
  have e2 : 0.20 * (log 4 / 0.15) = 8 / 3 * log 2 := by rw [ln4]; ring
  rw [e, e1, e2]
  norm_num at h1 h2 l u ⊢
  exact ⟨meja (by linarith) (by linarith), meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-- Meje za e^(−1), e^(−2), e^(−0,5), e^(−1,5), e^(−3).
pomozno -/
theorem emeje : (0.13533 < exp (-2) ∧ exp (-2) < 0.13534) ∧ (0.60653 < exp (-0.5) ∧ exp (-0.5) < 0.606531) ∧
    (0.22312 < exp (-1.5) ∧ exp (-1.5) < 0.223135) ∧ 0.049786 < exp (-3) ∧ exp (-3) < 0.04979 := by
  have a := exp_neg_one_gt_d9
  have b := exp_neg_one_lt_d9
  have e2 : exp (-2) = exp (-1) ^ 2 := by rw [← exp_nat_mul]; norm_num
  have e3 : exp (-3) = exp (-1) ^ 3 := by rw [← exp_nat_mul]; norm_num
  have e5 : exp (-0.5) ^ 2 = exp (-1) := by rw [← exp_nat_mul]; norm_num
  have e15 : exp (-1.5) = exp (-0.5) ^ 3 := by rw [← exp_nat_mul]; norm_num
  have l1 : 0.367879 < exp (-1) := by linarith
  have u1 : exp (-1) < 0.367880 := by linarith
  have h5 : 0.60653 < exp (-0.5) := lt_of_pow_lt_pow_left₀ 2 (exp_pos _).le (by rw [e5]; norm_num at l1 ⊢; linarith)
  have h6 : exp (-0.5) < 0.606531 := lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [e5]; norm_num at u1 ⊢; linarith)
  have p1 : (0.367879 : ℝ) ^ 2 < exp (-1) ^ 2 := by gcongr
  have p2 : exp (-1) ^ 2 < (0.367880 : ℝ) ^ 2 := by gcongr
  have p3 : (0.367879 : ℝ) ^ 3 < exp (-1) ^ 3 := by gcongr
  have p4 : exp (-1) ^ 3 < (0.367880 : ℝ) ^ 3 := by gcongr
  have p5 : (0.60653 : ℝ) ^ 3 < exp (-0.5) ^ 3 := by gcongr
  have p6 : exp (-0.5) ^ 3 < (0.606531 : ℝ) ^ 3 := by gcongr
  rw [e2, e3, e15]
  refine ⟨⟨?_, ?_⟩, ⟨h5, h6⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine lt_trans ?_ p1; norm_num
  · refine lt_trans p2 ?_; norm_num
  · refine lt_trans ?_ p5; norm_num
  · refine lt_trans p6 ?_; norm_num
  · refine lt_trans ?_ p3; norm_num
  · refine lt_trans p4 ?_; norm_num

/-- Korak 8: sestava ob t = 10.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p3-korak8
besedilo: »Ob $10\,\mathrm{min}$: $a = e^{-2} \approx 0{,}135$, $b = \frac{4}{3}(e^{-0{,}5} - e^{-2}) \approx 0{,}628$, $c = 1 - a - b \approx 0{,}236\,\mathrm{mol/L}$ (z nezaokroženima $a$ in $b$).« -/
theorem p3_korak8 : exp (-0.20 * 10) = exp (-2) ∧ |exp (-2) - 0.135| < 0.0005 ∧ bf 0.20 0.050 10 = 4 / 3 * (exp (-0.5) - exp (-2)) ∧
    |4 / 3 * (exp (-0.5) - exp (-2)) - 0.628| < 0.0005 ∧ |1 - exp (-2) - 4 / 3 * (exp (-0.5) - exp (-2)) - 0.236| < 0.0005 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, -, -⟩ := emeje
  exact ⟨by norm_num, meja (by linarith) (by linarith), by rw [bf]; norm_num, meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-! ## Primer 4: k₁ = k₂ -/

/-- Rešitev pri enakih konstantah.
pomozno -/
theorem p4 (k a₀ : ℝ) : Res !![-k, 0; k, -k] (fun t => ![a₀ * exp (-k * t), a₀ * k * t * exp (-k * t)]) := fun t =>
  (d2 ((hexp (-k) t).const_mul a₀) (((hasDerivAt_id' t).const_mul (a₀ * k)).mul (hexp (-k) t))).congr_deriv (by
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring)

/-- Korak 1: dvojna lastna vrednost −k z enim lastnim vektorjem (k ≠ 0).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p4-korak1
besedilo: »Za $(a, b)$ je $A = \begin{pmatrix} -k & 0 \\ k & -k \end{pmatrix}$, dvojna lastna vrednost $-k$. $A + kI = \begin{pmatrix} 0 & 0 \\ k & 0 \end{pmatrix}$ ima jedro, razpeto le z $\vec{v} = (0, 1)^T$: en lastni vektor.« -/
theorem p4_korak1 {k : ℝ} (hk : k ≠ 0) : (∀ l : ℝ, (!![-k, 0; k, -k] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (l + k) ^ 2) ∧
    !![-k, 0; k, -k] + k • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![0, 0; k, 0] ∧
    ∀ v : Fin 2 → ℝ, !![0, 0; k, 0] *ᵥ v = 0 ↔ ∃ c : ℝ, v = c • ![0, 1] := by
  refine ⟨fun l => by simp [Matrix.det_fin_two]; ring, ?_, fun v => ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp
  · constructor
    · intro h
      have h1 := congrFun h 1
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, hk] at h1
      exact ⟨v 1, by ext i; fin_cases i <;> simp [h1]⟩
    · rintro ⟨c, rfl⟩
      ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

example := p4_korak1 one_ne_zero

/-- Korak 2: posplošeni lastni vektor (1/k, 0).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p4-korak2
besedilo: »Posplošeni: $(A + kI)\vec{w} = \vec{v}$ da $kw_1 = 1$, $\vec{w} = (1/k, 0)^T$.« -/
theorem p4_korak2 {k : ℝ} (hk : k ≠ 0) : (∀ w₁ w₂ : ℝ, !![0, 0; k, 0] *ᵥ ![w₁, w₂] = ![0, 1] ↔ k * w₁ = 1) ∧
    !![0, 0; k, 0] *ᵥ ![1 / k, 0] = ![0, 1] := by
  constructor
  · intro w₁ w₂
    rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, hk]

example := p4_korak2 one_ne_zero

/-- s·e^(−s) ≤ e^(−1) z enakostjo natanko pri s = 1.
pomozno -/
theorem vrh_s (s : ℝ) : s * exp (-s) ≤ exp (-1) ∧ (s * exp (-s) = exp (-1) ↔ s = 1) := by
  have e : exp (-1) = exp (s - 1) * exp (-s) := by rw [← exp_add]; congr 1; ring
  have hp := exp_pos (-s)
  have h1 := add_one_le_exp (s - 1)
  refine ⟨by rw [e]; nlinarith, ⟨fun h => ?_, fun h => by rw [h, one_mul]⟩⟩
  by_contra hne
  have h2 := add_one_lt_exp (sub_ne_zero.2 hne)
  rw [e] at h
  have := mul_right_cancel₀ hp.ne' h
  linarith

/-- Rešitev primera 4: b = a₀kt e^(−kt), vrh pri t = 1/k z vrednostjo a₀/e ≈ 0,37a₀.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#p4-resitev
besedilo: »Iz $\vec{x}(0) = (a_0, 0)$: $C_2 = ka_0$, $C_1 = 0$. Torej $a = a_0e^{-kt}$, $b = a_0kt\,e^{-kt}$. Vrh pri $\dot b = a_0k e^{-kt}(1 - kt) = 0$: $t_{\max} = 1/k$, $b_{\max} = a_0/e \approx 0{,}37\,a_0$« -/
theorem p4_resitev {k a₀ : ℝ} (hk : 0 < k) (ha : 0 < a₀) :
    (∀ C₁ C₂ : ℝ, C₁ • ![0, 1] + C₂ • ![1 / k, 0] = ![a₀, 0] ↔ C₂ = k * a₀ ∧ C₁ = 0) ∧
    (∀ x : ℝ → Fin 2 → ℝ, (Res !![-k, 0; k, -k] x ∧ x 0 = ![a₀, 0]) ↔ x = fun t => ![a₀ * exp (-k * t), a₀ * k * t * exp (-k * t)]) ∧
    (∀ t : ℝ, HasDerivAt (fun t => a₀ * k * t * exp (-k * t)) (a₀ * k * exp (-k * t) * (1 - k * t)) t ∧
      (a₀ * k * exp (-k * t) * (1 - k * t) = 0 ↔ t = 1 / k) ∧ a₀ * k * t * exp (-k * t) ≤ a₀ / exp 1) ∧
    a₀ * k * (1 / k) * exp (-k * (1 / k)) = a₀ / exp 1 ∧ |1 / exp 1 - 0.37| < 0.005 := by
  have e1 : 1 / exp 1 = exp (-1) := by rw [exp_neg, one_div]
  refine ⟨fun C₁ C₂ => ?_, ivp (p4 k a₀) (by simp), fun t => ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · rw [funext_iff, Fin.forall_fin_two]
    have : C₂ * k⁻¹ = a₀ ↔ C₂ = k * a₀ := by rw [← div_eq_mul_inv, div_eq_iff hk.ne', mul_comm]
    simp [this]
  · exact (((hasDerivAt_id' t).const_mul (a₀ * k)).mul (hexp (-k) t)).congr_deriv (by ring)
  · have := exp_pos (-k * t)
    rw [mul_eq_zero, or_iff_right (by positivity), eq_div_iff hk.ne']
    constructor <;> intro h <;> linarith
  · have := (vrh_s (k * t)).1
    rw [div_eq_mul_one_div, e1, show a₀ * k * t * exp (-k * t) = a₀ * (k * t * exp (-(k * t))) by rw [neg_mul]; ring]
    gcongr
  · rw [show -k * (1 / k) = -1 by field_simp, exp_neg]; field_simp
  · rw [e1]; exact meja (by linarith [exp_neg_one_gt_d9]) (by linarith [exp_neg_one_lt_d9])

example := p4_resitev one_pos one_pos

/-! ## Povzetek -/

/-- Povzetek: natanko ena rešitev, prostor razsežnosti n.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#povzetek-obstoj
besedilo: »Sistem $\dot{\vec{x}} = A\vec{x}$: za vsak $\vec{x}(0)$ natanko ena rešitev; rešitve tvorijo prostor razsežnosti $n$.« -/
theorem povzetek_obstoj (A : Matrix n n ℝ) :
    (∀ x₀ : n → ℝ, ∃! x : ℝ → n → ℝ, Res A x ∧ x 0 = x₀) ∧ Module.finrank ℝ (prostor A) = Fintype.card n := obstoj_enolicnost A

/-- Povzetek: nastavek.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#povzetek-nastavek
besedilo: »Nastavek $\vec{v}e^{\lambda t}$ je rešitev natanko tedaj, ko je $A\vec{v} = \lambda\vec{v}$.« -/
theorem povzetek_nastavek (A : Matrix n n ℝ) (v : n → ℝ) (l : ℝ) : Res A (fun t => exp (l * t) • v) ↔ A *ᵥ v = l • v := nastavek A v l

/-- Povzetek: diagonalizabilna matrika; konstante so določene z x(0).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#povzetek-diagonalizabilna
besedilo: »Diagonalizabilna $A$: $\vec{x} = \sum C_i\vec{v}_ie^{\lambda_it}$; konstante iz $\vec{x}(0)$.« -/
theorem povzetek_diagonalizabilna {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (hv : LinearIndependent ℝ v)
    (h : ∀ i, A *ᵥ v i = l i • v i) (x₀ : n → ℝ) :
    ∃! C : n → ℝ, x₀ = ∑ i, C i • v i ∧ ∀ x, Res A x ∧ x 0 = x₀ ↔ x = fun t => ∑ i, C i • exp (l i * t) • v i :=
  (splosna_dokaz hv h).2.2 x₀

example := povzetek_diagonalizabilna (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ _ => 1) (l := fun _ => 1)
  (LinearIndependent.of_subsingleton 0 (by intro h; simpa using congrFun h 0)) (by intro i; simp) 0

/-- Povzetek: dvojna lastna vrednost.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#povzetek-dvojna
besedilo: »Dvojna $\lambda$ z enim lastnim vektorjem: $e^{\lambda t}(\vec{v}t + \vec{w})$, $(A - \lambda I)\vec{w} = \vec{v}$.« -/
theorem povzetek_dvojna [DecidableEq n] {A : Matrix n n ℝ} {v w : n → ℝ} {l : ℝ} (hv : A *ᵥ v = l • v) (hw : (A - l • (1 : Matrix n n ℝ)) *ᵥ w = v) :
    Res A (fun t => exp (l * t) • (t • v + w)) := pospl hv hw

example := povzetek_dvojna (A := !![-1, 0; 1, -1]) (v := ![0, 1]) (w := ![1, 0]) (l := -1)
  (by ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two])
  (by ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two])

/-- Povzetek: A → B → C.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#povzetek-abc
besedilo: »A → B → C: lastne vrednosti $-k_1$, $-k_2$, $0$; $t_{\max} = \ln(k_1/k_2)/(k_1 - k_2)$, simetričen v $k_1$, $k_2$.« -/
theorem povzetek_abc {k₁ k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) (h : k₁ ≠ k₂) :
    (∀ l : ℝ, (abc k₁ k₂ - l • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = 0 ↔ l = -k₁ ∨ l = -k₂ ∨ l = 0) ∧
    (∀ t, bf k₁ k₂ t ≤ bf k₁ k₂ (log (k₁ / k₂) / (k₁ - k₂))) ∧
    log (k₁ / k₂) / (k₁ - k₂) = log (k₂ / k₁) / (k₂ - k₁) :=
  ⟨p3_lastne k₁ k₂, fun t => (vrh h1 h2 h t).1, T_zam h1 h2⟩

example := povzetek_abc (k₁ := 2) (k₂ := 1) two_pos one_pos (by norm_num)

/-! ## Naloga 1: A → B → C in B → D -/

/-- Matrika naloge 1. -/
def abcd (k₁ k₂ k₃ : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := !![-k₁, 0, 0, 0; k₁, -(k₂ + k₃), 0, 0; 0, k₂, 0, 0; 0, k₃, 0, 0]

/-- Korak 1: sistem in lastne vrednosti.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak1
besedilo: »(a) $\dot a = -k_1a$, $\dot b = k_1a - (k_2 + k_3)b$, $\dot c = k_2b$, $\dot d = k_3b$. Matrika je spodnje trikotna z diagonalo $-k_1$, $-(k_2 + k_3)$, $0$, $0$; s $s = k_2 + k_3 = 0{,}15\,\mathrm{h^{-1}}$ so lastne vrednosti $-0{,}30$; $-0{,}15$; $0$; $0$.« -/
theorem n1_korak1 : (∀ (k₁ k₂ k₃ : ℝ) (a b c d : ℝ → ℝ), Res (abcd k₁ k₂ k₃) (fun t => ![a t, b t, c t, d t]) ↔
      ∀ t, HasDerivAt a (-k₁ * a t) t ∧ HasDerivAt b (k₁ * a t - (k₂ + k₃) * b t) t ∧ HasDerivAt c (k₂ * b t) t ∧ HasDerivAt d (k₃ * b t) t) ∧
    (∀ (k₁ k₂ k₃ : ℝ) (i j : Fin 4), i < j → abcd k₁ k₂ k₃ i j = 0) ∧
    (∀ k₁ k₂ k₃ l : ℝ, (abcd k₁ k₂ k₃ - l • (1 : Matrix (Fin 4) (Fin 4) ℝ)).det = (-k₁ - l) * (-(k₂ + k₃) - l) * (0 - l) * (0 - l)) ∧
    (0.10 : ℝ) + 0.050 = 0.15 := by
  have tri : ∀ (k₁ k₂ k₃ : ℝ) (i j : Fin 4), i < j → abcd k₁ k₂ k₃ i j = 0 := by
    intro k₁ k₂ k₃ i j h
    fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide)
  refine ⟨fun k₁ k₂ k₃ a b c d => forall_congr' fun t => ?_, tri, fun k₁ k₂ k₃ l => ?_, by norm_num⟩
  · have e : k₁ * a t - (k₂ + k₃) * b t = k₁ * a t + (-k₃ + -k₂) * b t := by ring
    rw [hasDerivAt_pi, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_two, e]
    simp [abcd, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · rw [Matrix.det_of_isLowerTriangular]
    · simp [abcd, Fin.prod_univ_four]
    · intro i j h
      have h' : i < j := h
      simp [tri k₁ k₂ k₃ i j h', h'.ne]

example := n1_korak1.2.1 1 1 1 0 1 (by decide)

/-- Eksplicitna rešitev sistema z matriko `abcd`.
pomozno -/
theorem n1 {k₁ s k₂ k₃ : ℝ} (hs : k₂ + k₃ = s) (h0 : s ≠ 0) (h : k₁ ≠ s) (a₀ : ℝ) : Res (abcd k₁ k₂ k₃) (fun t => ![a₀ * exp (-k₁ * t),
    k₁ * a₀ / (k₁ - s) * (exp (-s * t) - exp (-k₁ * t)),
    k₂ / s * (a₀ - a₀ * exp (-k₁ * t) - k₁ * a₀ / (k₁ - s) * (exp (-s * t) - exp (-k₁ * t))),
    k₃ / s * (a₀ - a₀ * exp (-k₁ * t) - k₁ * a₀ / (k₁ - s) * (exp (-s * t) - exp (-k₁ * t)))]) := by
  have hd : k₁ - s ≠ 0 := sub_ne_zero.2 h
  intro t
  have ha := (hexp (-k₁) t).const_mul a₀
  have hb := ((hexp (-s) t).sub (hexp (-k₁) t)).const_mul (k₁ * a₀ / (k₁ - s))
  have hc := (ha.const_sub a₀).sub hb
  refine (d4 ha hb (hc.const_mul (k₂ / s)) (hc.const_mul (k₃ / s))).congr_deriv ?_
  have e : -k₃ + -k₂ = -s := by rw [← hs]; ring
  ext i; fin_cases i <;> simp [abcd, Matrix.mulVec, dotProduct, Fin.sum_univ_four, e] <;> field_simp <;> ring

/-- Korak 3: b = 2(e^(−0,15t) − e^(−0,30t)).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak3
besedilo: »(b) Enačbi za $a$ in $b$ sta enaki kot pri A → B → C s $k_2$ zamenjanim s $s$: $b = \frac{k_1a_0}{k_1 - s}\left(e^{-st} - e^{-k_1t}\right) = 2\left(e^{-0{,}15t} - e^{-0{,}30t}\right)\,\mathrm{mol/L}$.« -/
theorem n1_korak3 (x : ℝ → Fin 4 → ℝ) (h : Res (abcd 0.30 0.10 0.050) x ∧ x 0 = ![1.0, 0, 0, 0]) (t : ℝ) :
    x t 1 = 0.30 * 1.0 / (0.30 - 0.15) * (exp (-0.15 * t) - exp (-0.30 * t)) ∧ x t 1 = 2 * (exp (-0.15 * t) - exp (-0.30 * t)) := by
  have := (ivp (n1 (k₁ := 0.30) (s := 0.15) (k₂ := 0.10) (k₃ := 0.050) (by norm_num) (by norm_num) (by norm_num) 1.0) (by simp) x).1 h
  have e : x t 1 = 0.30 * 1.0 / (0.30 - 0.15) * (exp (-0.15 * t) - exp (-0.30 * t)) := by rw [this]; rfl
  refine ⟨e, ?_⟩
  rw [e]; norm_num

example := n1_korak3 _ ⟨n1 (k₁ := 0.30) (s := 0.15) (k₂ := 0.10) (k₃ := 0.050) (by norm_num) (by norm_num) (by norm_num) 1.0, by simp⟩ 0

/-- Korak 4: vrh 0,50 ob ln 2/0,15 ≈ 4,62.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak4
besedilo: »$t_{\max} = \frac{\ln(k_1/s)}{k_1 - s} = \frac{\ln 2}{0{,}15}\,\mathrm{h} \approx 4{,}62\,\mathrm{h}$; tam je $e^{-0{,}15t} = \frac{1}{2}$ in $e^{-0{,}30t} = \frac{1}{4}$, zato $b_{\max} = 2\left(\frac{1}{2} - \frac{1}{4}\right) = 0{,}50\,\mathrm{mol/L}$.« -/
theorem n1_korak4 : log (0.30 / 0.15) / (0.30 - 0.15) = log 2 / 0.15 ∧ |log 2 / 0.15 - 4.62| < 0.005 ∧
    exp (-0.15 * (log 2 / 0.15)) = 1 / 2 ∧ exp (-0.30 * (log 2 / 0.15)) = 1 / 4 ∧ (2 : ℝ) * (1 / 2 - 1 / 4) = 0.50 ∧
    ∀ t, bf 0.30 0.15 t ≤ bf 0.30 0.15 (log 2 / 0.15) := by
  have e : log (0.30 / 0.15) / (0.30 - 0.15) = log 2 / 0.15 := by norm_num
  have h2 : exp (-log 2) = 1 / 2 := by rw [exp_neg, exp_log two_pos, one_div]
  refine ⟨e, ?_, ?_, ?_, by norm_num, fun t => ?_⟩
  · have e : log 2 / 0.15 = 20 / 3 * log 2 := by ring
    rw [e]; exact meja (by linarith [log_two_gt_d9]) (by linarith [log_two_lt_d9])
  · rw [← h2]; congr 1; ring
  · rw [show -0.30 * (log 2 / 0.15) = -log 2 + -log 2 by ring, exp_add, h2]; norm_num
  · rw [← e]; exact (vrh (by norm_num) (by norm_num) (by norm_num) t).1

/-- e^(−kt) → 0.
pomozno -/
theorem lim0 {k : ℝ} (hk : 0 < k) : Tendsto (fun t => exp (-k * t)) atTop (𝓝 0) := by
  refine tendsto_exp_atBot.comp ?_
  exact tendsto_id.const_mul_atTop_of_neg (neg_neg_of_pos hk)

/-- Korak 5: končni koncentraciji 2/3 in 1/3.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak5
besedilo: »(c) Ves A se pretvori, iz B pa gre v C delež $k_2/s$ in v D delež $k_3/s$, ker je $\dot c : \dot d = k_2 : k_3$ ob vsakem času. Torej $c_\infty = \frac{2}{3}\,\mathrm{mol/L} \approx 0{,}667$, $d_\infty = \frac{1}{3}\,\mathrm{mol/L} \approx 0{,}333$.« -/
theorem n1_korak5 : (0.10 : ℝ) / 0.15 = 2 / 3 ∧ (0.050 : ℝ) / 0.15 = 1 / 3 ∧ |(2 : ℝ) / 3 - 0.667| < 0.0005 ∧ |(1 : ℝ) / 3 - 0.333| < 0.0005 ∧
    ∀ x : ℝ → Fin 4 → ℝ, Res (abcd 0.30 0.10 0.050) x ∧ x 0 = ![1.0, 0, 0, 0] →
      Tendsto (fun t => x t 0) atTop (𝓝 0) ∧ (∀ t, 0.050 * (0.10 * x t 1) = 0.10 * (0.050 * x t 1)) ∧
      Tendsto (fun t => x t 2) atTop (𝓝 (2 / 3)) ∧ Tendsto (fun t => x t 3) atTop (𝓝 (1 / 3)) := by
  refine ⟨by norm_num, by norm_num, meja (by norm_num) (by norm_num), meja (by norm_num) (by norm_num), fun x h => ?_⟩
  have := (ivp (n1 (k₁ := 0.30) (s := 0.15) (k₂ := 0.10) (k₃ := 0.050) (by norm_num) (by norm_num) (by norm_num) 1.0) (by simp) x).1 h
  have l1 := lim0 (k := 0.30) (by norm_num)
  have l2 := lim0 (k := 0.15) (by norm_num)
  have l := (((l1.const_mul 1.0).const_sub 1.0).sub ((l2.sub l1).const_mul (0.30 * 1.0 / (0.30 - 0.15))))
  subst this
  refine ⟨by simpa using l1.const_mul 1.0, fun t => by ring, ?_, ?_⟩
  · have := l.const_mul (0.10 / 0.15)
    norm_num at this ⊢; exact this
  · have := l.const_mul (0.050 / 0.15)
    norm_num at this ⊢; exact this

example := n1_korak5.2.2.2.2 _ ⟨n1 (k₁ := 0.30) (s := 0.15) (k₂ := 0.10) (k₃ := 0.050) (by norm_num) (by norm_num) (by norm_num) 1.0, by simp⟩

/-- Korak 6: c in d iz razmerja.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak6
besedilo: »(d) Iz istega razmerja: $c = \frac{k_2}{s}(a_0 - a - b)$, $d = \frac{k_3}{s}(a_0 - a - b)$.« -/
theorem n1_korak6 {k₁ k₂ k₃ s a₀ : ℝ} (hs : k₂ + k₃ = s) (h0 : s ≠ 0) (h : k₁ ≠ s) (x : ℝ → Fin 4 → ℝ)
    (hx : Res (abcd k₁ k₂ k₃) x ∧ x 0 = ![a₀, 0, 0, 0]) (t : ℝ) :
    x t 2 = k₂ / s * (a₀ - x t 0 - x t 1) ∧ x t 3 = k₃ / s * (a₀ - x t 0 - x t 1) := by
  rw [(ivp (n1 hs h0 h a₀) (by simp) x).1 hx]
  exact ⟨rfl, rfl⟩

example := n1_korak6 (k₁ := 3) (k₂ := 1) (k₃ := 1) (s := 2) (a₀ := 1) (by norm_num) (by norm_num) (by norm_num) _
  ⟨n1 (k₁ := 3) (s := 2) (k₂ := 1) (k₃ := 1) (by norm_num) (by norm_num) (by norm_num) 1, by simp⟩ 0

/-- Korak 7: ob t = 10.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak7
besedilo: »Ob $10\,\mathrm{h}$: $a = e^{-3} \approx 0{,}0498$, $b = 2(e^{-1{,}5} - e^{-3}) \approx 0{,}347$, torej $a_0 - a - b \approx 0{,}604$.« -/
theorem n1_korak7 : exp (-0.30 * 10) = exp (-3) ∧ |exp (-3) - 0.0498| < 0.00005 ∧ exp (-0.15 * 10) = exp (-1.5) ∧
    |2 * (exp (-1.5) - exp (-3)) - 0.347| < 0.0005 ∧ |1 - exp (-3) - 2 * (exp (-1.5) - exp (-3)) - 0.604| < 0.0005 := by
  obtain ⟨-, -, ⟨a, b⟩, c, d⟩ := emeje
  exact ⟨by norm_num, meja (by linarith) (by linarith), by norm_num, meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-- Korak 8: c ≈ 0,402, d ≈ 0,201.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n1-korak8
besedilo: »$c \approx \frac{2}{3} \cdot 0{,}6035 \approx 0{,}402\,\mathrm{mol/L}$, $d \approx \frac{1}{3} \cdot 0{,}6035 \approx 0{,}201\,\mathrm{mol/L}$.« -/
theorem n1_korak8 : |1 - exp (-3) - 2 * (exp (-1.5) - exp (-3)) - 0.6035| < 0.00005 ∧ |(2 : ℝ) / 3 * 0.6035 - 0.402| < 0.0005 ∧
    |(1 : ℝ) / 3 * 0.6035 - 0.201| < 0.0005 := by
  obtain ⟨-, -, ⟨a, b⟩, c, d⟩ := emeje
  exact ⟨meja (by linarith) (by linarith), meja (by norm_num) (by norm_num), meja (by norm_num) (by norm_num)⟩

/-! ## Naloga 2 -/

/-- Korak 2: vsak člen je rešitev, po linearnosti tudi vsota.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n2-korak2
besedilo: »$\frac{\mathrm{d}}{\mathrm{d}t}(\vec{v}_ie^{\lambda_it}) = \lambda_i\vec{v}_ie^{\lambda_it} = A\vec{v}_ie^{\lambda_it}$, zato je vsak člen rešitev; po linearnosti tudi vsota.« -/
theorem n2_korak2 {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (h : ∀ i, A *ᵥ v i = l i • v i) :
    (∀ i t, HasDerivAt (fun t => exp (l i * t) • v i) (exp (l i * t) • l i • v i) t ∧
      exp (l i * t) • l i • v i = exp (l i * t) • (A *ᵥ v i) ∧ Res A (fun t => exp (l i * t) • v i)) ∧
      ∀ C : n → ℝ, Res A (fun t => ∑ i, C i • exp (l i * t) • v i) := by
  refine ⟨fun i t => ⟨(nastavek_vstavimo A (v i) (l i) t).1, by rw [h i], nas (h i)⟩, fun C t => ?_⟩
  refine (HasDerivAt.fun_sum fun i _ => (nas (h i) t).const_smul (C i)).congr_deriv ?_
  rw [Matrix.mulVec_sum]; exact Finset.sum_congr rfl fun i _ => (Matrix.mulVec_smul _ _ _).symm

example := n2_korak2 (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ _ => 1) (l := fun _ => 1) (by intro i; simp)

/-- Korak 3: x = y po enoličnosti.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n2-korak3
besedilo: »Za dano rešitev $\vec{x}$ zapišemo $\vec{x}(0) = \sum C_i\vec{v}_i$ (baza). Funkcija $\vec{y} = \sum C_i\vec{v}_ie^{\lambda_it}$ je rešitev z istim začetnim pogojem; po enoličnosti je $\vec{x} = \vec{y}$.« -/
theorem n2_korak3 {A : Matrix n n ℝ} {v : n → n → ℝ} {l : n → ℝ} (hv : LinearIndependent ℝ v) (h : ∀ i, A *ᵥ v i = l i • v i)
    (x : ℝ → n → ℝ) (hx : Res A x) : ∃ C : n → ℝ, x 0 = ∑ i, C i • v i ∧ Res A (fun t => ∑ i, C i • exp (l i * t) • v i) ∧
      x = fun t => ∑ i, C i • exp (l i * t) • v i := by
  obtain ⟨C, hC⟩ := (spl hv h x).1 hx
  exact ⟨C, by simpa using hC 0, (n2_korak2 h).2 C, funext hC⟩

example := n2_korak3 (A := (1 : Matrix (Fin 1) (Fin 1) ℝ)) (v := fun _ _ => 1) (l := fun _ => 1)
  (LinearIndependent.of_subsingleton 0 (by intro h; simpa using congrFun h 0)) (by intro i; simp) (fun _ => 0) (prostor _).zero_mem

/-- Koraka 4 in 5: realni in imaginarni del kompleksne rešitve realnega sistema.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n2-korak5
besedilo: »Ker je $A$ realna, sta $A\vec{u}$ in $A\vec{w}$ realna. Enakost realnih in imaginarnih delov da $\dot{\vec{u}} = A\vec{u}$ in $\dot{\vec{w}} = A\vec{w}$« -/
theorem n2_korak5 {A : Matrix n n ℝ} {u w : ℝ → n → ℝ}
    (h : ∀ t, HasDerivAt (fun t i => (u t i : ℂ) + Complex.I * w t i) (A.map (algebraMap ℝ ℂ) *ᵥ fun i => (u t i : ℂ) + Complex.I * w t i) t) :
    Res A u ∧ Res A w := by
  have h1 : ∀ t i, (A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (u t i : ℂ) + Complex.I * w t i)) i =
      ((A *ᵥ u t) i : ℂ) + Complex.I * ((A *ᵥ w t) i : ℂ) := fun t i => by
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Complex.coe_algebraMap, Complex.ofReal_sum, Complex.ofReal_mul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  have h2 : ∀ t i, HasDerivAt (fun t => (u t i : ℂ) + Complex.I * w t i) (((A *ᵥ u t) i : ℂ) + Complex.I * ((A *ᵥ w t) i : ℂ)) t :=
    fun t i => (hasDerivAt_pi.1 (h t) i).congr_deriv (h1 t i)
  constructor <;> intro t <;> rw [hasDerivAt_pi] <;> intro i
  · have := (Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (h2 t i))
    simpa [Function.comp_def] using this
  · have := (Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (h2 t i))
    simpa [Function.comp_def] using this

example := n2_korak5 (A := (0 : Matrix (Fin 1) (Fin 1) ℝ)) (u := fun _ _ => 0) (w := fun _ _ => 0) (fun t =>
  (hasDerivAt_const t (fun _ : Fin 1 => (0 : ℂ) + Complex.I * 0)).congr_deriv (by ext i; simp [Matrix.mulVec, dotProduct]))

/-! ## Naloga 3 -/

/-- Eksplicitna rešitev sistema z matriko [[3, 1], [−1, 1]].
pomozno -/
theorem n3 : Res !![3, 1; -1, 1] (fun t => ![(1 + 3 * t) * exp (2 * t), (2 - 3 * t) * exp (2 * t)]) := fun t =>
  (d2 ((((hasDerivAt_id' t).const_mul 3).const_add 1).mul (hexp 2 t)) ((((hasDerivAt_id' t).const_mul 3).const_sub 2).mul (hexp 2 t))).congr_deriv (by
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring)

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak1
besedilo: »$\det\begin{pmatrix} 3 - \lambda & 1 \\ -1 & 1 - \lambda \end{pmatrix} = \lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$: dvojna $\lambda = 2$.« -/
theorem n3_korak1 (l : ℝ) : !![3 - l, 1; -1, 1 - l].det = l ^ 2 - 4 * l + 4 ∧ l ^ 2 - 4 * l + 4 = (l - 2) ^ 2 ∧ ((l - 2) ^ 2 = 0 ↔ l = 2) := by
  refine ⟨by simp [Matrix.det_fin_two]; ring, by ring, ?_⟩
  rw [pow_eq_zero_iff two_ne_zero, sub_eq_zero]

/-- Korak 2: en lastni vektor (1, −1), rang 1.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak2
besedilo: »$A - 2I = \begin{pmatrix} 1 & 1 \\ -1 & -1 \end{pmatrix}$ ima rang $1$: en lastni vektor $\vec{v} = (1, -1)^T$.« -/
theorem n3_korak2 : !![3, 1; -1, 1] - (2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = !![1, 1; -1, -1] ∧
    (!![1, 1; -1, -1] : Matrix (Fin 2) (Fin 2) ℝ).rank = 1 ∧ ∀ v : Fin 2 → ℝ, !![1, 1; -1, -1] *ᵥ v = 0 ↔ ∃ c : ℝ, v = c • ![1, -1] := by
  refine ⟨?_, ?_, fun v => ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num
  · have e : (!![1, 1; -1, -1] : Matrix (Fin 2) (Fin 2) ℝ) = Matrix.vecMulVec ![1, -1] ![1, 1] := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.vecMulVec]
    refine le_antisymm (e ▸ Matrix.rank_vecMulVec_le _ _) ?_
    rw [Nat.one_le_iff_ne_zero, Ne, Matrix.rank, Submodule.finrank_eq_zero, LinearMap.range_eq_bot]
    intro h
    have := congrFun (LinearMap.congr_fun h ![1, 0]) 0
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at this
  · constructor
    · intro h
      have h1 := congrFun h 0
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at h1
      exact ⟨v 0, by ext i; fin_cases i <;> simp; linarith⟩
    · rintro ⟨c, rfl⟩
      ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Korak 3: posplošeni lastni vektor.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak3
besedilo: »Posplošeni: $w_1 + w_2 = 1$, izberemo $\vec{w} = (1, 0)^T$.« -/
theorem n3_korak3 : (∀ w₁ w₂ : ℝ, !![1, 1; -1, -1] *ᵥ ![w₁, w₂] = ![1, -1] ↔ w₁ + w₂ = 1) ∧
    !![1, 1; -1, -1] *ᵥ ![(1 : ℝ), 0] = ![1, -1] := by
  constructor
  · intro w₁ w₂
    rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    intro h; linarith
  · ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Korak 4: konstanti.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak4
besedilo: »$\vec{x} = C_1\vec{v}e^{2t} + C_2e^{2t}(\vec{v}t + \vec{w})$. Ob $t = 0$: $(C_1 + C_2,\ -C_1) = (1, 2)$, torej $C_1 = -2$, $C_2 = 3$.« -/
theorem n3_korak4 (C₁ C₂ : ℝ) : Res !![3, 1; -1, 1] (fun t => C₁ • exp (2 * t) • ![1, -1] + C₂ • exp (2 * t) • (t • ![1, -1] + ![1, 0])) ∧
    C₁ • exp (2 * 0) • ![1, -1] + C₂ • exp (2 * 0) • ((0 : ℝ) • ![1, -1] + ![1, 0]) = ![C₁ + C₂, -C₁] ∧
    (![C₁ + C₂, -C₁] = ![1, 2] ↔ C₁ = -2 ∧ C₂ = 3) := by
  have hv : !![3, 1; -1, 1] *ᵥ ![(1 : ℝ), -1] = (2 : ℝ) • ![(1 : ℝ), -1] := by
    ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num
  refine ⟨lk (nas hv) (pospl hv ?_) C₁ C₂, ?_, ?_⟩
  · rw [n3_korak2.1]; exact n3_korak3.2
  · ext i; fin_cases i <;> simp
  · rw [funext_iff, Fin.forall_fin_two]; simp
    constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

/-- Korak 5: rešitev.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak5
besedilo: »$x_1 = (1 + 3t)e^{2t}$, $x_2 = (2 - 3t)e^{2t}$.« -/
theorem n3_korak5 (x : ℝ → Fin 2 → ℝ) : (Res !![3, 1; -1, 1] x ∧ x 0 = ![1, 2]) ↔
    x = fun t => ![(1 + 3 * t) * exp (2 * t), (2 - 3 * t) * exp (2 * t)] := ivp n3 (by simp) x

/-- Korak 6: preizkus.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak6
besedilo: »Preizkus: $\dot x_1 = (5 + 6t)e^{2t}$ in $3x_1 + x_2 = (3 + 9t + 2 - 3t)e^{2t} = (5 + 6t)e^{2t}$.« -/
theorem n3_korak6 (t : ℝ) : HasDerivAt (fun t => (1 + 3 * t) * exp (2 * t)) ((5 + 6 * t) * exp (2 * t)) t ∧
    3 * ((1 + 3 * t) * exp (2 * t)) + (2 - 3 * t) * exp (2 * t) = (3 + 9 * t + 2 - 3 * t) * exp (2 * t) ∧
    (3 + 9 * t + 2 - 3 * t) * exp (2 * t) = (5 + 6 * t) * exp (2 * t) :=
  ⟨((((hasDerivAt_id' t).const_mul 3).const_add 1).mul (hexp 2 t)).congr_deriv (by ring), by ring, by ring⟩

/-- Korak 7: rešitev ni omejena.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#n3-korak7
besedilo: »Odgovor: $x_1 = (1 + 3t)e^{2t}$, $x_2 = (2 - 3t)e^{2t}$; ker je $\lambda = 2 > 0$, rešitev ni omejena.« -/
theorem n3_korak7 (x : ℝ → Fin 2 → ℝ) (h : Res !![3, 1; -1, 1] x ∧ x 0 = ![1, 2]) :
    (∀ t, x t = ![(1 + 3 * t) * exp (2 * t), (2 - 3 * t) * exp (2 * t)]) ∧ ∀ M : ℝ, ∃ t ≥ 0, M < x t 0 := by
  have := (n3_korak5 x).1 h
  refine ⟨fun t => congrFun this t, fun M => ⟨|M|, abs_nonneg M, ?_⟩⟩
  rw [this]
  have h1 : 1 ≤ exp (2 * |M|) := one_le_exp (by positivity)
  have h2 := le_abs_self M
  have h3 := abs_nonneg M
  change M < (1 + 3 * |M|) * exp (2 * |M|)
  nlinarith

example := n3_korak7 _ ((n3_korak5 _).2 rfl)

/-! ## Bolj natančno in Preveri se -/

/-- Matrična eksponentna funkcija diagonalizabilne matrike.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#matricna-eksponentna
besedilo: »Za $A = PDP^{-1}$ je $e^{At} = Pe^{Dt}P^{-1}$, $e^{Dt}$ pa diagonalna z elementi $e^{\lambda_it}$« -/
theorem matricna_eksponentna [DecidableEq n] (P : Matrix n n ℝ) (hP : IsUnit P) (d : n → ℝ) (t : ℝ) :
    NormedSpace.exp (t • (P * Matrix.diagonal d * P⁻¹)) = P * NormedSpace.exp (t • Matrix.diagonal d) * P⁻¹ ∧
      NormedSpace.exp (t • Matrix.diagonal d) = Matrix.diagonal fun i => exp (d i * t) := by
  constructor
  · rw [← Matrix.exp_conj P _ hP, Matrix.mul_smul, Matrix.smul_mul]
  · rw [← Matrix.diagonal_smul, Matrix.exp_diagonal]
    congr 1; rw [Pi.exp_def]; funext i
    rw [← Real.exp_eq_exp_ℝ, Pi.smul_apply, smul_eq_mul, mul_comm]

example := matricna_eksponentna (1 : Matrix (Fin 1) (Fin 1) ℝ) isUnit_one 0 0

/-- Fazni portret: primer 1 ima Δ < 0 (sedlo), primer 2 τ² < 4Δ in τ < 0 (stabilna spirala).
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#fazni-portret
besedilo: »Primer 1 je sedlo, primer 2 stabilna spirala.« -/
theorem fazni_portret : (!![1, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℝ).det < 0 ∧
    (!![0, 1; -5, -2] : Matrix (Fin 2) (Fin 2) ℝ).trace ^ 2 < 4 * (!![0, 1; -5, -2] : Matrix (Fin 2) (Fin 2) ℝ).det ∧
    (!![0, 1; -5, -2] : Matrix (Fin 2) (Fin 2) ℝ).trace < 0 := by
  simp [Matrix.det_fin_two, Matrix.trace_fin_two]; norm_num

/-- Način (0, 1, −1)e^(−k₂t): a = 0, B pojema, C se poveča za enako.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-nacin
besedilo: »Pri tem načinu je $a = 0$, B pojema z $e^{-k_2t}$ in za enako se poveča C (vsota komponent je $0$, množina se ohranja).« -/
theorem kviz_nacin (k₁ k₂ : ℝ) : Res (abc k₁ k₂) (fun t => exp (-k₂ * t) • ![0, 1, -1]) ∧
    ∀ t, (exp (-k₂ * t) • ![0, 1, -1] : Fin 3 → ℝ) 0 = 0 ∧ (exp (-k₂ * t) • ![0, 1, -1] : Fin 3 → ℝ) 1 = exp (-k₂ * t) ∧
      ∑ i, (exp (-k₂ * t) • ![0, 1, -1] : Fin 3 → ℝ) i = 0 ∧ (0 : ℝ) + 1 + -1 = 0 :=
  ⟨nas (p3_korak2 k₁ k₂).2.2.1, fun t => ⟨by simp, by simp, by simp [Fin.sum_univ_three], by norm_num⟩⟩

/-- Predznak: iz (−3 − λ)² = 1 sledi λ = −3 ± 1.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-predznak
besedilo: »Predznak: iz $(-3 - \lambda)^2 = 1$ sledi $\lambda = -3 \pm 1$.« -/
theorem kviz_predznak (l : ℝ) : (-3 - l) ^ 2 = 1 ↔ l = -3 + 1 ∨ l = -3 - 1 := by
  have h : (-3 - l) ^ 2 = 1 ↔ (l + 2) * (l + 4) = 0 := by constructor <;> intro h <;> linarith
  rw [h, mul_eq_zero]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith

/-- Lastni vrednosti −2 in −4.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-lastni
besedilo: »$(-3 - \lambda)^2 - 1 = 0$, $-3 - \lambda = \pm 1$, $\lambda \in \{-2, -4\}$.« -/
theorem kviz_lastni (l : ℝ) : (!![-3, 1; 1, -3] - l • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = (-3 - l) ^ 2 - 1 ∧
    ((-3 - l) ^ 2 - 1 = 0 ↔ -3 - l = 1 ∨ -3 - l = -1) ∧ ((-3 - l) ^ 2 - 1 = 0 ↔ l ∈ ({-2, -4} : Set ℝ)) := by
  have h : (-3 - l) ^ 2 - 1 = (l + 2) * (l + 4) := by ring
  refine ⟨by simp [Matrix.det_fin_two]; ring, ?_, ?_⟩
  · rw [show (-3 - l) ^ 2 - 1 = (-3 - l - 1) * (-3 - l + 1) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · rw [h, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]; simp

/-- Na začetku je b(0) = 0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-zacetek
besedilo: »Na začetku B še ni, $b(0) = 0$.« -/
theorem kviz_zacetek (k a₀ : ℝ) : a₀ * k * 0 * exp (-k * 0) = 0 ∧ bf 0.20 0.05 0 = 0 := by simp [bf]

/-- Vrh je pri 1/k, ne 2/k.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-vrh
besedilo: »Vrh je pri $t = 1/k$, ne $2/k$.« -/
theorem kviz_vrh {k a₀ : ℝ} (hk : 0 < k) (ha : 0 < a₀) (t : ℝ) :
    a₀ * k * t * exp (-k * t) ≤ a₀ * k * (1 / k) * exp (-k * (1 / k)) ∧
      a₀ * k * (2 / k) * exp (-k * (2 / k)) < a₀ * k * (1 / k) * exp (-k * (1 / k)) := by
  have h := p4_resitev hk ha
  refine ⟨by rw [h.2.2.2.1]; exact (h.2.2.1 t).2.2, ?_⟩
  have e1 : a₀ * k * (2 / k) * exp (-k * (2 / k)) = a₀ * (2 * exp (-2)) := by rw [show -k * (2 / k) = -2 by field_simp]; field_simp
  have e2 : a₀ * k * (1 / k) * exp (-k * (1 / k)) = a₀ * exp (-1) := by rw [show -k * (1 / k) = -1 by field_simp]; field_simp
  rw [e1, e2]
  have := lt_of_le_of_ne (vrh_s 2).1 (fun h => by have := (vrh_s 2).2.1 h; norm_num at this)
  gcongr

example := kviz_vrh one_pos one_pos 1

/-- Enaki konstanti: b = a₀kt e^(−kt), t_max = 1/k = 4,0.
trditev: UNI-ULFKKT-MAT/sistemi-linearnih-diferencialnih-enacb#kviz-enaki
besedilo: »Pri enakih konstantah je $b = a_0kt\,e^{-kt}$ in $t_{\max} = 1/k = 4{,}0\,\mathrm{min}$.« -/
theorem kviz_enaki {k a₀ : ℝ} (hk : 0 < k) (ha : 0 < a₀) :
    (∀ x : ℝ → Fin 2 → ℝ, Res !![-k, 0; k, -k] x ∧ x 0 = ![a₀, 0] → ∀ t, x t 1 = a₀ * k * t * exp (-k * t)) ∧
      (∀ t, a₀ * k * t * exp (-k * t) ≤ a₀ * k * (1 / k) * exp (-k * (1 / k))) ∧ (1 : ℝ) / 0.25 = 4.0 :=
  ⟨fun x h t => by rw [((p4_resitev hk ha).2.1 x).1 h]; rfl, fun t => (kviz_vrh hk ha t).1, by norm_num⟩

example := (kviz_enaki one_pos one_pos).1 _ (((p4_resitev one_pos one_pos).2.1 _).2 rfl)

end Evklid.Lekcije.UNI_ULFKKT_MAT.SistemiLinearnihDiferencialnihEnacb
