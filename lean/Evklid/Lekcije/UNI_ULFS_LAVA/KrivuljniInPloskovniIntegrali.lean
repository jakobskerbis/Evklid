/-
vir: content/lessons/UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali.md
sha256: 18ee326ce2989b2472e7120a89e09764b02928eb0de2cac002843fdbdd007e0f
Model: točke in vektorji so trojice V = ℝ × ℝ × ℝ s skalarnim produktom `dot`, vektorskim `kri` in dolžino `dol`; ravninska polja in krivulje
imajo z = 0. Krivuljna integrala sta `KS f r a b` = ∫ f(r(t)) |r'(t)| dt in `KV F r a b` = ∫ F(r(t)) · r'(t) dt, ploskovna `PS f r D` =
∬ f(r) |r_u × r_v| du dv in `PV F r D` = ∬ F(r) · (r_u × r_v) du dv, natanko po definicijah iz lekcije (odvodi so `deriv`, integral po D je
Lebesgueov). `Pot F D A B w`: v D obstaja odsekoma gladka pot od A do B z integralom polja F enakim w (kosi so parametrizirani na [0, 1]).
Polje ima na D potencial φ, če je F v vsaki točki D gradient φ (`Potencial`). `graf g` je ploskev z = g(x, y). Enote so izpuščene,
zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodba, risbe, simulacija, analogija in uporaba v stroki; Greenova formula za splošna območja (dokazana je za pravokotnik),
Stokesov izrek (v primeru 3 sta obe strani izračunani neposredno) in Posledica 1; Gaussov izrek za splošna telesa (dokazan je člen z R za
telo med grafoma, za valj in kvader sta obe strani izračunani); zato tudi ne, da je ½∮ x dy − y dx ploščina mnogokotnika (dokazani so prispevki
stranic in vsota), da je pretok naboja enak skozi vsako ploskev (dokazan je za sfero in div E = 0) in potencial na enostavno povezanih območjih
(dokazan je za odprte konveksne množice); divergenca kot limita, ovojno število splošne krivulje in diferencialne forme.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFS_LAVA.KrivuljniInPloskovniIntegrali

open Real Set Filter Topology MeasureTheory

/-- Prostor: točke in vektorji (x, y, z). -/
abbrev V := ℝ × ℝ × ℝ

/-- Skalarni produkt. -/
def dot (u v : V) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Vektorski produkt. -/
def kri (u v : V) : V := (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)

/-- Dolžina vektorja. -/
noncomputable def dol (u : V) : ℝ := √(u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2)

/-- Parcialni odvod po x. -/
noncomputable def dx (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (t, p.2.1, p.2.2)) p.1

/-- Parcialni odvod po y. -/
noncomputable def dy (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (p.1, t, p.2.2)) p.2.1

/-- Parcialni odvod po z. -/
noncomputable def dz (f : V → ℝ) (p : V) : ℝ := deriv (fun t => f (p.1, p.2.1, t)) p.2.2

/-- Divergenca. -/
noncomputable def div (F : V → V) (p : V) : ℝ := dx (fun q => (F q).1) p + dy (fun q => (F q).2.1) p + dz (fun q => (F q).2.2) p

/-- Rotor. -/
noncomputable def rot (F : V → V) (p : V) : V :=
  (dy (fun q => (F q).2.2) p - dz (fun q => (F q).2.1) p, dz (fun q => (F q).1) p - dx (fun q => (F q).2.2) p,
    dx (fun q => (F q).2.1) p - dy (fun q => (F q).1) p)

/-- Krivuljni integral skalarnega polja. -/
noncomputable def KS (f : V → ℝ) (r : ℝ → V) (a b : ℝ) : ℝ := ∫ t in a..b, f (r t) * dol (deriv r t)

/-- Krivuljni integral vektorskega polja. -/
noncomputable def KV (F : V → V) (r : ℝ → V) (a b : ℝ) : ℝ := ∫ t in a..b, dot (F (r t)) (deriv r t)

/-- r_u. -/
noncomputable def ru (r : ℝ × ℝ → V) (q : ℝ × ℝ) : V := deriv (fun t => r (t, q.2)) q.1

/-- r_v. -/
noncomputable def rv (r : ℝ × ℝ → V) (q : ℝ × ℝ) : V := deriv (fun t => r (q.1, t)) q.2

/-- Ploskovni integral skalarnega polja. -/
noncomputable def PS (f : V → ℝ) (r : ℝ × ℝ → V) (D : Set (ℝ × ℝ)) : ℝ := ∫ q in D, f (r q) * dol (kri (ru r q) (rv r q))

/-- Pretok vektorskega polja (normala v smeri r_u × r_v). -/
noncomputable def PV (F : V → V) (r : ℝ × ℝ → V) (D : Set (ℝ × ℝ)) : ℝ := ∫ q in D, dot (F (r q)) (kri (ru r q) (rv r q))

/-- Linearni funkcional v ↦ u · v. -/
noncomputable def lin : V →L[ℝ] V →L[ℝ] ℝ :=
  (ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)).smulRight (ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)) +
  ((ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).smulRight ((ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))) +
  ((ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).smulRight ((ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ)))

/-- φ je na D potencial polja F: F je gradient φ. -/
def Potencial (φ : V → ℝ) (F : V → V) (D : Set V) : Prop := ∀ p ∈ D, HasFDerivAt φ (lin (F p)) p

/-- Odsekoma gladka pot v D od A do B, po kateri je integral polja F enak w. -/
inductive Pot (F : V → V) (D : Set V) : V → V → ℝ → Prop
  | kos {A B : V} (r : ℝ → V) (h1 : ContDiff ℝ 1 r) (h0 : ∀ t ∈ Icc (0 : ℝ) 1, deriv r t ≠ 0) (hD : ∀ t ∈ Icc (0 : ℝ) 1, r t ∈ D) (hA : r 0 = A) (hB : r 1 = B) :
      Pot F D A B (KV F r 0 1)
  | stik {A B C : V} {w₁ w₂ : ℝ} (h₁ : Pot F D A B w₁) (h₂ : Pot F D B C w₂) : Pot F D A C (w₁ + w₂)

/-! ## Orodja -/

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Funkcional je skalarni produkt.
pomozno -/
theorem lin_dot (u v : V) : lin u v = dot u v := by simp [lin, dot]

/-- Skalarni produkt kot zvezna funkcija.
pomozno -/
theorem dot_zv {X : Type*} [TopologicalSpace X] {s : Set X} {f g : X → V} (hf : ContinuousOn f s) (hg : ContinuousOn g s) : ContinuousOn (fun x => dot (f x) (g x)) s := by
  unfold dot; fun_prop

/-- Dolžina je zvezna.
pomozno -/
theorem dol_zv : Continuous dol := by unfold dol; fun_prop

/-- Dolžina iz kvadrata.
pomozno -/
theorem dol_eq {u : V} {d : ℝ} (hd : 0 ≤ d) (h : u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = d ^ 2) : dol u = d := by rw [dol, h, sqrt_sq hd]

/-- Dolžina večkratnika.
pomozno -/
theorem dol_smul (c : ℝ) (u : V) : dol (c • u) = |c| * dol u := by
  rw [dol, dol, ← sqrt_sq_eq_abs, ← sqrt_mul (sq_nonneg c)]
  congr 1; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- Računanje krivuljnega integrala iz odvoda parametrizacije.
pomozno -/
theorem kv {F : V → V} {r r' : ℝ → V} {h : ℝ → ℝ} (a b : ℝ) (hr : ∀ t, HasDerivAt r (r' t) t) (hh : ∀ t, dot (F (r t)) (r' t) = h t) : KV F r a b = ∫ t in a..b, h t := by
  simp only [KV, (hr _).deriv, hh]

/-- Računanje pretoka iz odvodov parametrizacije.
pomozno -/
theorem pv {F : V → V} {r U W : ℝ × ℝ → V} {g : ℝ × ℝ → ℝ} (D : Set (ℝ × ℝ)) (hU : ∀ q : ℝ × ℝ, HasDerivAt (fun t => r (t, q.2)) (U q) q.1)
    (hW : ∀ q : ℝ × ℝ, HasDerivAt (fun t => r (q.1, t)) (W q) q.2) (h : ∀ q, dot (F (r q)) (kri (U q) (W q)) = g q) : PV F r D = ∫ q in D, g q := by
  simp only [PV, ru, rv, (hU _).deriv, (hW _).deriv, h]

/-- Dvojni integral po pravokotniku, v obeh vrstnih redih.
pomozno -/
theorem dvoj {g : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hg : ContinuousOn g (Icc a b ×ˢ Icc c d)) :
    ∫ q in Icc a b ×ˢ Icc c d, g q = ∫ x in a..b, ∫ y in c..d, g (x, y) := by
  have hi : IntegrableOn g (Icc a b ×ˢ Icc c d) (volume.prod volume) := hg.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  rw [Measure.volume_eq_prod, setIntegral_prod g hi, integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le hab]
  simp only [integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le hcd]

/-- Zamenjan vrstni red.
pomozno -/
theorem dvoj' {g : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hg : ContinuousOn g (Icc a b ×ˢ Icc c d)) :
    ∫ q in Icc a b ×ˢ Icc c d, g q = ∫ y in c..d, ∫ x in a..b, g (x, y) := by
  rw [Measure.volume_eq_prod, ← setIntegral_prod_swap, ← Measure.volume_eq_prod, dvoj (g := fun z => g z.swap) hcd hab]
  · rfl
  · exact hg.comp continuous_swap.continuousOn fun z hz => ⟨hz.2, hz.1⟩

/-- Integral kvadratne funkcije.
pomozno -/
theorem kvad {f : ℝ → ℝ} {a b : ℝ} (p q s : ℝ) (h : ∀ x, f x = p + q * x + s * x ^ 2) : ∫ x in a..b, f x = p * (b - a) + q * (b ^ 2 - a ^ 2) / 2 + s * (b ^ 3 - a ^ 3) / 3 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => p * x + q * x ^ 2 / 2 + s * x ^ 3 / 3)]
  · ring
  · intro x _
    rw [h]
    exact ((((hasDerivAt_id' x).const_mul p).add (((hasDerivAt_pow 2 x).const_mul q).div_const 2)).add (((hasDerivAt_pow 3 x).const_mul s).div_const 3)).congr_deriv
      (by norm_num; ring)
  · exact (by rw [show f = _ from funext h]; fun_prop : Continuous f).intervalIntegrable _ _

/-- Integral po krogu v polarnih koordinatah.
pomozno -/
theorem krog {f : ℝ × ℝ → ℝ} {h : ℝ → ℝ} {R : ℝ} (hR : 0 ≤ R) (hf : ∀ ρ α, 0 < ρ → f (ρ * cos α, ρ * sin α) = h ρ) :
    ∫ q in {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2}, f q = 2 * π * ∫ ρ in (0 : ℝ)..R, h ρ * ρ := by
  have hm : MeasurableSet {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2} := measurableSet_le (by fun_prop) (by fun_prop)
  rw [← integral_indicator hm, ← integral_comp_polarCoord_symm]
  have hs : Ioc 0 R ×ˢ Ioo (-π) π ⊆ polarCoord.target := by rw [polarCoord_target]; exact prod_mono Ioc_subset_Ioi_self subset_rfl
  have e : ∀ p ∈ polarCoord.target, p.1 • indicator {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2} f (polarCoord.symm p) =
      indicator (Ioc 0 R ×ˢ Ioo (-π) π) (fun p : ℝ × ℝ => (h p.1 * p.1) * (1 : ℝ)) p := by
    intro p hp
    rw [polarCoord_target] at hp
    have h0 : 0 < p.1 := hp.1
    have hq : (p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 = p.1 ^ 2 := by linear_combination p.1 ^ 2 * sin_sq_add_cos_sq p.2
    rw [polarCoord_symm_apply]
    by_cases hc : p.1 ≤ R
    · rw [indicator_of_mem (show (p.1 * cos p.2, p.1 * sin p.2) ∈ {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2} by
        change (p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 ≤ R ^ 2; rw [hq]; exact pow_le_pow_left₀ h0.le hc 2),
        indicator_of_mem (show p ∈ Ioc 0 R ×ˢ Ioo (-π) π from ⟨⟨h0, hc⟩, hp.2⟩), hf _ _ h0, smul_eq_mul]; ring
    · rw [indicator_of_notMem (show (p.1 * cos p.2, p.1 * sin p.2) ∉ {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2} by
        change ¬(p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 ≤ R ^ 2; rw [hq, not_le]; exact pow_lt_pow_left₀ (not_le.1 hc) hR two_ne_zero),
        indicator_of_notMem (show p ∉ Ioc 0 R ×ˢ Ioo (-π) π from fun hh => hc hh.1.2), smul_zero]
  rw [setIntegral_congr_fun polarCoord.open_target.measurableSet e, setIntegral_indicator (measurableSet_Ioc.prod measurableSet_Ioo), inter_eq_right.2 hs,
    Measure.volume_eq_prod, setIntegral_prod_mul (fun ρ => h ρ * ρ) (fun _ => (1 : ℝ)), ← intervalIntegral.integral_of_le hR]
  simp [Real.volume_Ioo, measureReal_def]
  rw [ENNReal.toReal_ofReal (by positivity)]; ring

/-- Krog je kompakten.
pomozno -/
theorem krog_k (R : ℝ) : IsCompact {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2} := by
  refine (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc (-|R|) |R| ×ˢ Icc (-|R|) |R|)).of_isClosed_subset (isClosed_le (by fun_prop) (by fun_prop)) fun q hq => ?_
  have hq : q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2 := hq
  exact ⟨abs_le.1 (sq_le_sq.1 (by nlinarith [sq_nonneg q.2])), abs_le.1 (sq_le_sq.1 (by nlinarith [sq_nonneg q.1]))⟩

/-- Telo med grafoma g₁ in g₂ nad D. -/
def telo (D : Set (ℝ × ℝ)) (g₁ g₂ : ℝ × ℝ → ℝ) : Set V := {p | (p.1, p.2.1) ∈ D ∧ g₁ (p.1, p.2.1) ≤ p.2.2 ∧ p.2.2 ≤ g₂ (p.1, p.2.1)}

/-- Trojni integral po telesu med grafoma.
pomozno -/
theorem troj {D : Set (ℝ × ℝ)} (hD : IsCompact D) {g₁ g₂ : ℝ × ℝ → ℝ} (h1 : ContinuousOn g₁ D) (h2 : ContinuousOn g₂ D) (h12 : ∀ q ∈ D, g₁ q ≤ g₂ q) {f : V → ℝ}
    (hf : ContinuousOn f (telo D g₁ g₂)) : ∫ p in telo D g₁ g₂, f p = ∫ q in D, ∫ z in g₁ q..g₂ q, f (q.1, q.2, z) := by
  have hT : IsCompact (telo D g₁ g₂) := by
    have : telo D g₁ g₂ = (fun s : (ℝ × ℝ) × ℝ => ((s.1.1, s.1.2, g₁ s.1 + s.2 * (g₂ s.1 - g₁ s.1)) : V)) '' (D ×ˢ Icc 0 1) := by
      ext p; constructor
      · rintro ⟨a, b, c⟩
        rcases (h12 _ a).eq_or_lt with e | e
        · exact ⟨((p.1, p.2.1), 0), ⟨a, by simp⟩, by ext <;> simp; linarith⟩
        · have e' : 0 < g₂ (p.1, p.2.1) - g₁ (p.1, p.2.1) := sub_pos.2 e
          refine ⟨((p.1, p.2.1), (p.2.2 - g₁ (p.1, p.2.1)) / (g₂ (p.1, p.2.1) - g₁ (p.1, p.2.1))), ⟨a, div_nonneg (sub_nonneg.2 b) e'.le, (div_le_one e').2 (by linarith)⟩, ?_⟩
          ext <;> simp
          rw [div_mul_cancel₀ _ e'.ne']; ring
      · rintro ⟨s, ⟨a, b, c⟩, rfl⟩
        have := h12 _ a
        exact ⟨a, by dsimp only; nlinarith, by dsimp only; nlinarith⟩
    rw [this]
    refine (hD.prod isCompact_Icc).image_of_continuousOn ?_
    have k1 : ContinuousOn (fun s : (ℝ × ℝ) × ℝ => g₁ s.1) (D ×ˢ Icc 0 1) := h1.comp continuous_fst.continuousOn fun s hs => hs.1
    have k2 : ContinuousOn (fun s : (ℝ × ℝ) × ℝ => g₂ s.1) (D ×ˢ Icc 0 1) := h2.comp continuous_fst.continuousOn fun s hs => hs.1
    exact continuous_fst.fst.continuousOn.prodMk (continuous_fst.snd.continuousOn.prodMk (k1.add (continuous_snd.continuousOn.mul (k2.sub k1))))
  have hi : IntegrableOn f (telo D g₁ g₂) := hf.integrableOn_compact hT
  have hp := volume_preserving_prodAssoc (α₁ := ℝ) (β₁ := ℝ) (γ₁ := ℝ)
  have he := (MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ).measurableEmbedding
  rw [← hp.setIntegral_preimage_emb he f, ← integral_indicator (he.measurable hT.measurableSet), Measure.volume_eq_prod (ℝ × ℝ) ℝ, integral_prod]
  · rw [← integral_indicator hD.measurableSet]
    refine integral_congr_ae (Eventually.of_forall fun q => ?_)
    dsimp only
    by_cases hq : q ∈ D
    · rw [indicator_of_mem hq, intervalIntegral.integral_of_le (h12 q hq), ← integral_Icc_eq_integral_Ioc, ← integral_indicator measurableSet_Icc]
      refine integral_congr_ae (Eventually.of_forall fun z => ?_)
      dsimp only
      by_cases hz : z ∈ Icc (g₁ q) (g₂ q)
      · rw [indicator_of_mem hz, indicator_of_mem (show (q, z) ∈ (MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ) ⁻¹' telo D g₁ g₂ from ⟨hq, hz⟩)]; rfl
      · rw [indicator_of_notMem hz, indicator_of_notMem (show (q, z) ∉ (MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ) ⁻¹' telo D g₁ g₂ from fun h => hz h.2)]
    · rw [indicator_of_notMem hq]
      refine (integral_congr_ae (Eventually.of_forall fun z => indicator_of_notMem (show (q, z) ∉ (MeasurableEquiv.prodAssoc : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ) ⁻¹' telo D g₁ g₂ from fun h => hq h.1) _)).trans (by simp)
  · rw [integrable_indicator_iff (he.measurable hT.measurableSet)]
    exact (hp.integrableOn_comp_preimage he).2 hi

/-- Odvod polinoma do stopnje 3.
pomozno -/
theorem pol {f : ℝ → ℝ} (b c d e : ℝ) (h : ∀ x, f x = b * x ^ 3 + c * x ^ 2 + d * x + e) {x f' : ℝ}
    (h' : f' = 3 * b * x ^ 2 + 2 * c * x + d) : HasDerivAt f f' x := by
  rw [show f = _ from funext h, h']
  exact ((((((hasDerivAt_pow 3 x).const_mul b)).add ((hasDerivAt_pow 2 x).const_mul c)).add
    ((hasDerivAt_id' x).const_mul d)).add_const e).congr_deriv (by norm_num; ring)

/-- Odvod daljice.
pomozno -/
theorem dal (A B : V) (t : ℝ) : HasDerivAt (fun t : ℝ => A + t • (B - A)) (B - A) t := by
  simpa using ((hasDerivAt_id' t).smul_const (B - A)).const_add A

/-- Parcialni odvodi komponent iz diferenciala.
pomozno -/
theorem par {F : V → V} {F' : V →L[ℝ] V} {p : V} (h : HasFDerivAt F F' p) :
    HasDerivAt (fun t => F (t, p.2.1, p.2.2)) (F' (1, 0, 0)) p.1 ∧ HasDerivAt (fun t => F (p.1, t, p.2.2)) (F' (0, 1, 0)) p.2.1 ∧
    HasDerivAt (fun t => F (p.1, p.2.1, t)) (F' (0, 0, 1)) p.2.2 :=
  ⟨HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => ((t, p.2.1, p.2.2) : V)) p.1 h ((hasDerivAt_id' p.1).prodMk ((hasDerivAt_const p.1 p.2.1).prodMk (hasDerivAt_const p.1 p.2.2))),
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => ((p.1, t, p.2.2) : V)) p.2.1 h ((hasDerivAt_const p.2.1 p.1).prodMk ((hasDerivAt_id' p.2.1).prodMk (hasDerivAt_const p.2.1 p.2.2))),
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => ((p.1, p.2.1, t) : V)) p.2.2 h ((hasDerivAt_const p.2.2 p.1).prodMk ((hasDerivAt_const p.2.2 p.2.1).prodMk (hasDerivAt_id' p.2.2)))⟩

/-- Rotor iz diferenciala.
pomozno -/
theorem rot_f {F : V → V} {F' : V →L[ℝ] V} {p : V} (h : HasFDerivAt F F' p) : rot F p = ((F' (0, 1, 0)).2.2 - (F' (0, 0, 1)).2.1,
    (F' (0, 0, 1)).1 - (F' (1, 0, 0)).2.2, (F' (1, 0, 0)).2.1 - (F' (0, 1, 0)).1) := by
  obtain ⟨a, b, c⟩ := par h
  have k : ∀ {f : ℝ → V} {f' : V} {t : ℝ}, HasDerivAt f f' t → HasDerivAt (fun t => (f t).1) f'.1 t ∧ HasDerivAt (fun t => (f t).2.1) f'.2.1 t ∧ HasDerivAt (fun t => (f t).2.2) f'.2.2 t :=
    fun {f f' t} h => ⟨(ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)).hasFDerivAt.comp_hasDerivAt t h,
      ((ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).hasFDerivAt.comp_hasDerivAt t h,
      ((ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).hasFDerivAt.comp_hasDerivAt t h⟩
  simp only [rot, dx, dy, dz, (k a).2.1.deriv, (k a).2.2.deriv, (k b).1.deriv, (k b).2.2.deriv, (k c).1.deriv, (k c).2.1.deriv]

/-- Rotor polja (P, Q, 0), neodvisnega od z.
pomozno -/
theorem rot_r {F : V → V} {P Q : ℝ → ℝ → ℝ} (hF : ∀ x y z, F (x, y, z) = (P x y, Q x y, 0)) {x y z a b : ℝ} (h1 : HasDerivAt (fun t => Q t y) a x)
    (h2 : HasDerivAt (fun t => P x t) b y) : rot F (x, y, z) = (0, 0, a - b) := by
  simp only [rot, dx, dy, dz, hF, h1.deriv, h2.deriv, deriv_const, sub_self]

/-! ## Krivuljni integral -/

/-- Sila olja (−y, x). -/
def olje (p : V) : V := (-p.2.1, p.1, 0)

/-- Lok krožnice in njegov odvod.
pomozno -/
theorem lok_d (R t : ℝ) : HasDerivAt (fun t : ℝ => ((R * cos t, R * sin t, 0) : V)) (R * -sin t, R * cos t, 0) t :=
  ((hasDerivAt_cos t).const_mul R).prodMk (((hasDerivAt_sin t).const_mul R).prodMk (hasDerivAt_const t 0))

/-- Delo po loku.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#lok
besedilo: »Zato je $\vec F \cdot \dot{\vec r} = \sin^2 t + \cos^2 t = 1$ in delo $\int_0^{\pi/2} 1\,dt = \frac{\pi}{2} \approx 1{,}57\,\mathrm{J}$.« -/
theorem lok (r : ℝ → V) (hr : r = fun t => (cos t, sin t, 0)) : (∀ t, deriv r t = (-sin t, cos t, 0) ∧ dot (olje (r t)) (deriv r t) = sin t ^ 2 + cos t ^ 2 ∧ sin t ^ 2 + cos t ^ 2 = 1) ∧
    r 0 = (1, 0, 0) ∧ r (π / 2) = (0, 1, 0) ∧ KV olje r 0 (π / 2) = ∫ _t in (0 : ℝ)..π / 2, (1 : ℝ) ∧ KV olje r 0 (π / 2) = π / 2 ∧ |π / 2 - 1.57| < 0.005 := by
  subst hr
  have d : ∀ t : ℝ, HasDerivAt (fun t : ℝ => ((cos t, sin t, 0) : V)) (-sin t, cos t, 0) t := fun t => by simpa using lok_d 1 t
  have h := kv (F := olje) (h := fun _ => 1) 0 (π / 2) d fun t => by simp only [olje, dot]; linear_combination sin_sq_add_cos_sq t
  refine ⟨fun t => ⟨(d t).deriv, by rw [(d t).deriv]; simp only [olje, dot]; ring, sin_sq_add_cos_sq t⟩, by simp, by simp, h, by rw [h]; simp, ?_⟩
  exact meja (by linarith [pi_gt_d2]) (by linarith [pi_lt_d2])

example := lok _ rfl

/-- Delo po daljici.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#daljica
besedilo: »Zato je $\vec F \cdot \dot{\vec r} = t + (1 - t) = 1$ in delo $\int_0^1 1\,dt = 1\,\mathrm{J}$.« -/
theorem daljica (r : ℝ → V) (hr : r = fun t => (1 - t, t, 0)) : (∀ t, deriv r t = (-1, 1, 0) ∧ dot (olje (r t)) (deriv r t) = t + (1 - t) ∧ t + (1 - t) = 1) ∧
    r 0 = (1, 0, 0) ∧ r 1 = (0, 1, 0) ∧ KV olje r 0 1 = ∫ _t in (0 : ℝ)..1, (1 : ℝ) ∧ KV olje r 0 1 = 1 := by
  subst hr
  have d : ∀ t : ℝ, HasDerivAt (fun t : ℝ => ((1 - t, t, 0) : V)) (-1, 1, 0) t := fun t =>
    ((hasDerivAt_id' t).const_sub 1).prodMk ((hasDerivAt_id' t).prodMk (hasDerivAt_const t 0))
  have h := kv (F := olje) (h := fun _ => 1) 0 1 d fun t => by simp only [olje, dot]; ring
  exact ⟨fun t => ⟨(d t).deriv, by rw [(d t).deriv]; simp only [olje, dot]; ring, by ring⟩, by simp, by simp, h, by rw [h]; simp⟩

example := daljica _ rfl

/-- Definicija krivuljnega integrala vektorskega polja, tudi v zapisu P dx + Q dy + R dz.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#integral-vektorski
besedilo: »$$\int_C \vec F \cdot d\vec r = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt.$$ Drugega pišemo tudi $\int_C P\,dx + Q\,dy + R\,dz$.« -/
theorem integral_vektorski (P Q R : V → ℝ) (x y z : ℝ → ℝ) (a b : ℝ) (hx : Differentiable ℝ x) (hy : Differentiable ℝ y) (hz : Differentiable ℝ z) :
    KV (fun p => (P p, Q p, R p)) (fun t => (x t, y t, z t)) a b =
    ∫ t in a..b, P (x t, y t, z t) * deriv x t + Q (x t, y t, z t) * deriv y t + R (x t, y t, z t) * deriv z t :=
  kv a b (fun t => (hx t).hasDerivAt.prodMk ((hy t).hasDerivAt.prodMk (hz t).hasDerivAt)) fun _ => rfl

example := integral_vektorski (fun _ => 1) (fun _ => 1) (fun _ => 1) id id id 0 1 differentiable_id differentiable_id differentiable_id

/-- Zamenjava parametra: `c`, `d` gre z u v parametra `u c`, `u d`.
pomozno -/
theorem zamenjava {F : V → V} {f : V → ℝ} {r : ℝ → V} (hr : ContDiff ℝ 1 r) (hF : Continuous fun t => F (r t)) (hf : Continuous fun t => f (r t)) {u u' : ℝ → ℝ} (c d : ℝ)
    (hu : ∀ s, HasDerivAt u (u' s) s) (hu' : Continuous u') : KV F (fun s => r (u s)) c d = KV F r (u c) (u d) ∧
    ∫ s in c..d, f (r (u s)) * dol (deriv r (u s)) * u' s = KS f r (u c) (u d) ∧ ∀ s, deriv (fun s => r (u s)) s = u' s • deriv r (u s) := by
  have hd : Continuous (deriv r) := hr.continuous_deriv le_rfl
  have e : ∀ s, HasDerivAt (fun s => r (u s)) (u' s • deriv r (u s)) s := fun s => ((hr.differentiable one_ne_zero (u s)).hasDerivAt).scomp s (hu s)
  have g1 : Continuous fun t => dot (F (r t)) (deriv r t) := by
    have := dot_zv (s := univ) hF.continuousOn hd.continuousOn; rwa [continuousOn_univ] at this
  have g2 : Continuous fun t => f (r t) * dol (deriv r t) := hf.mul (dol_zv.comp hd)
  refine ⟨?_, ?_, fun s => (e s).deriv⟩
  · rw [kv (h := fun s => dot (F (r (u s))) (deriv r (u s)) * u' s) c d e fun s => by simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring]
    exact intervalIntegral.integral_comp_mul_deriv (fun s _ => hu s) hu'.continuousOn g1
  · exact intervalIntegral.integral_comp_mul_deriv (fun s _ => hu s) hu'.continuousOn g2

/-- Neodvisnost od parametrizacije v isti smeri (u' ≥ 0).
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#parametrizacija
besedilo: »Od izbire parametrizacije nista odvisna, če krivuljo vsakič prehodimo enkrat in v isti smeri.« -/
theorem parametrizacija {F : V → V} {f : V → ℝ} {r : ℝ → V} (hr : ContDiff ℝ 1 r) (hF : Continuous fun t => F (r t)) (hf : Continuous fun t => f (r t)) {u u' : ℝ → ℝ} {a b c d : ℝ}
    (hu : ∀ s, HasDerivAt u (u' s) s) (hu' : Continuous u') (h0 : ∀ s, 0 ≤ u' s) (hc : u c = a) (hd : u d = b) :
    KV F (fun s => r (u s)) c d = KV F r a b ∧ KS f (fun s => r (u s)) c d = KS f r a b := by
  obtain ⟨h1, h2, h3⟩ := zamenjava (f := f) hr hF hf c d hu hu'
  rw [hc, hd] at h1 h2
  refine ⟨h1, h2 ▸ ?_⟩
  simp only [KS, h3, dol_smul, abs_of_nonneg (h0 _)]
  exact intervalIntegral.integral_congr fun s _ => by ring

example := parametrizacija (F := olje) (f := fun _ => 1) (r := fun t => (t, t, t)) (u := fun s => 2 * s) (u' := fun _ => 2) (a := 0) (b := 2) (c := 0) (d := 1) (by fun_prop)
  (by unfold olje; fun_prop) (by fun_prop) (fun s => by simpa using (hasDerivAt_id' s).const_mul (2 : ℝ)) (by fun_prop) (fun _ => by norm_num) (by norm_num) (by norm_num)

/-- Nasprotna smer (u' ≤ 0, u zamenja krajišči).
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#orientacija
besedilo: »če krivuljo prehodimo v nasprotni smeri, se integral vektorskega polja pomnoži z $-1$, integral skalarnega polja pa ostane enak (dolžina poti nima smeri).« -/
theorem orientacija {F : V → V} {f : V → ℝ} {r : ℝ → V} (hr : ContDiff ℝ 1 r) (hF : Continuous fun t => F (r t)) (hf : Continuous fun t => f (r t)) {u u' : ℝ → ℝ} {a b c d : ℝ}
    (hu : ∀ s, HasDerivAt u (u' s) s) (hu' : Continuous u') (h0 : ∀ s, u' s ≤ 0) (hc : u c = b) (hd : u d = a) :
    KV F (fun s => r (u s)) c d = -KV F r a b ∧ KS f (fun s => r (u s)) c d = KS f r a b := by
  obtain ⟨h1, h2, h3⟩ := zamenjava (f := f) hr hF hf c d hu hu'
  rw [hc, hd] at h1 h2
  refine ⟨by rw [h1, KV, KV, intervalIntegral.integral_symm], ?_⟩
  have : KS f r b a = -KS f r a b := by rw [KS, KS, intervalIntegral.integral_symm]
  rw [this] at h2
  rw [← neg_eq_iff_eq_neg.2 h2, ← intervalIntegral.integral_neg]
  simp only [KS, h3, dol_smul, abs_of_nonpos (h0 _)]
  exact intervalIntegral.integral_congr fun s _ => by ring

example := orientacija (F := olje) (f := fun _ => 1) (r := fun t => (t, t, t)) (u := fun s => 1 - s) (u' := fun _ => -1) (a := 0) (b := 1) (c := 0) (d := 1) (by fun_prop)
  (by unfold olje; fun_prop) (by fun_prop) (fun s => (hasDerivAt_id' s).const_sub 1) (by fun_prop) (fun _ => by norm_num) (by norm_num) (by norm_num)

/-! ## Potencial -/

/-- Verižno pravilo in izrek za gladko krivuljo na [a, b].
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#potencial-dokaz
besedilo: »Za gladko krivuljo je po verižnem pravilu $\nabla\varphi(\vec r(t)) \cdot \dot{\vec r}(t) = \frac{d}{dt}\varphi(\vec r(t))$. Integral tega odvoda od $a$ do $b$ je $\varphi(\vec r(b)) - \varphi(\vec r(a))$.« -/
theorem potencial_dokaz {φ : V → ℝ} {F : V → V} {D : Set V} (hφ : Potencial φ F D) (hF : ContinuousOn F D) {r : ℝ → V} (hr : ContDiff ℝ 1 r) {a b : ℝ} (hab : a ≤ b)
    (hD : ∀ t ∈ Icc a b, r t ∈ D) : (∀ t ∈ Icc a b, HasDerivAt (fun t => φ (r t)) (dot (F (r t)) (deriv r t)) t) ∧ KV F r a b = φ (r b) - φ (r a) := by
  have d : ∀ t ∈ Icc a b, HasDerivAt (fun t => φ (r t)) (dot (F (r t)) (deriv r t)) t := fun t ht => by
    rw [← lin_dot]; exact (hφ _ (hD t ht)).comp_hasDerivAt t (hr.differentiable one_ne_zero t).hasDerivAt
  refine ⟨d, ?_⟩
  rw [KV]
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => φ (r t)) (by rwa [uIcc_of_le hab]) (ContinuousOn.intervalIntegrable ?_)
  rw [uIcc_of_le hab]
  exact dot_zv (hF.comp hr.continuous.continuousOn hD) (hr.continuous_deriv le_rfl).continuousOn

/-- φ = x je potencial polja (1, 0, 0), za zglede.
pomozno -/
theorem pot_x (D : Set V) : Potencial (fun p => p.1) (fun _ => (1, 0, 0)) D := fun p _ => by
  have : lin (1, 0, 0) = ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ) := by ext <;> simp [lin]
  rw [this]; exact hasFDerivAt_fst

example := potencial_dokaz (pot_x univ) continuousOn_const (r := fun t => (t, t, t)) (by fun_prop) zero_le_one fun _ _ => mem_univ _

/-- Izrek o potencialu za odsekoma gladke krivulje.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#potencial
besedilo: »$$\int_C \nabla\varphi \cdot d\vec r = \varphi(B) - \varphi(A).$$« -/
theorem potencial {φ : V → ℝ} {F : V → V} {D : Set V} (hφ : Potencial φ F D) (hF : ContinuousOn F D) {A B : V} {w : ℝ} (h : Pot F D A B w) : w = φ B - φ A := by
  induction h with
  | kos r h1 _ hD hA hB => rw [← hA, ← hB]; exact (potencial_dokaz hφ hF h1 zero_le_one hD).2
  | stik _ _ a b => rw [a, b]; ring

/-- Daljica kot pot.
pomozno -/
theorem pot_dal {F : V → V} {D : Set V} {A B : V} (h : A ≠ B) (hD : ∀ t ∈ Icc (0 : ℝ) 1, A + t • (B - A) ∈ D) : Pot F D A B (KV F (fun t => A + t • (B - A)) 0 1) :=
  .kos _ (by fun_prop) (fun t _ => by rw [(dal A B t).deriv]; exact sub_ne_zero.2 h.symm) hD (by simp) (by simp)

example := potencial (pot_x univ) continuousOn_const (pot_dal (A := 0) (B := (1, 0, 0)) (fun h => by simpa using congrArg Prod.fst h) fun _ _ => mem_univ _)

/-- Obrnjena pot ima nasproten integral.
pomozno -/
theorem Pot.obrni {F : V → V} {D : Set V} {A B : V} {w : ℝ} (h : Pot F D A B w) : Pot F D B A (-w) := by
  induction h with
  | kos r h1 h0 hD hA hB =>
    have d : ∀ t : ℝ, HasDerivAt (fun t => r (1 - t)) (-deriv r (1 - t)) t := fun t =>
      (((h1.differentiable one_ne_zero (1 - t)).hasDerivAt).scomp t ((hasDerivAt_id' t).const_sub 1)).congr_deriv (by simp)
    have m : ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ∈ Icc (0 : ℝ) 1 := fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩
    have e : KV F (fun t => r (1 - t)) 0 1 = -KV F r 0 1 := by
      rw [kv (h := fun t => -dot (F (r (1 - t))) (deriv r (1 - t))) 0 1 d fun t => by simp only [dot, Prod.fst_neg, Prod.snd_neg]; ring, intervalIntegral.integral_neg,
        intervalIntegral.integral_comp_sub_left (fun t => dot (F (r t)) (deriv r t)) 1]
      simp [KV]
    rw [← e]
    exact .kos _ (h1.comp (by fun_prop)) (fun t ht => by rw [(d t).deriv]; exact neg_ne_zero.2 (h0 _ (m t ht))) (fun t ht => hD _ (m t ht)) (by simpa using hB) (by simpa using hA)
  | stik _ _ a b => rw [neg_add_rev]; exact .stik b a

/-- Enakovredni pogoji za potencialnost.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#enakovredni
besedilo: »Za zvezno polje $\vec F$ na odprti množici $D$, v kateri lahko vsaki dve točki povežemo s krivuljo, je enakovredno: 1. $\vec F$ ima na $D$ potencial; 2. $\int_C \vec F \cdot d\vec r$ je odvisen le od začetne in končne točke krivulje $C$ v $D$; 3. $\oint_C \vec F \cdot d\vec r = 0$ za vsako sklenjeno krivuljo $C$ v $D$.« -/
theorem enakovredni {F : V → V} {D : Set V} (hD : IsOpen D) (hF : ContinuousOn F D) (hp : ∀ A ∈ D, ∀ B ∈ D, ∃ w, Pot F D A B w) :
    ((∃ φ, Potencial φ F D) → ∀ A w, Pot F D A A w → w = 0) ∧ ((∀ A w, Pot F D A A w → w = 0) → ∀ A B w₁ w₂, Pot F D A B w₁ → Pot F D A B w₂ → w₁ = w₂) ∧
    ((∀ A B w₁ w₂, Pot F D A B w₁ → Pot F D A B w₂ → w₁ = w₂) → ∃ φ, Potencial φ F D) := by
  refine ⟨fun ⟨φ, h⟩ A w hw => by rw [potencial h hF hw, sub_self], fun h A B w₁ w₂ h₁ h₂ => ?_, fun h => ?_⟩
  · have := h A _ (h₁.stik h₂.obrni); linarith
  classical
  rcases D.eq_empty_or_nonempty with he | ⟨A, hA⟩
  · exact ⟨fun _ => 0, fun p hp => by simp [he] at hp⟩
  choose! W hW using hp A hA
  refine ⟨W, fun p hp => ?_⟩
  have hc : ∀ᶠ q in 𝓝 p, ContinuousAt (fun q => lin (F q)) q := (hD.eventually_mem hp).mono fun q hq => lin.continuous.continuousAt.comp (hF.continuousAt (hD.mem_nhds hq))
  have hd := (HasFDerivAt.curveIntegral_segment_source' hc).const_add (W p)
  refine hd.congr_of_eventuallyEq ?_
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hD p hp
  filter_upwards [Metric.ball_mem_nhds p hε] with q hq
  have seg : ∫ᶜ x in .segment p q, (fun q => lin (F q)) x = KV F (fun t => p + t • (q - p)) 0 1 := by
    rw [curveIntegral_segment, kv 0 1 (dal p q) fun _ => rfl]
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [lin_dot, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  rcases eq_or_ne p q with rfl | hne
  · simp
  · rw [seg]
    have hs : ∀ t ∈ Icc (0 : ℝ) 1, p + t • (q - p) ∈ D := fun t ht => hb ((convex_ball p ε).add_smul_sub_mem (Metric.mem_ball_self hε) hq ht)
    exact h A q _ _ (hW q (hb hq)) ((hW p hp).stik (pot_dal hne hs))

/-- V vsem prostoru lahko vsaki točki povežemo.
pomozno -/
theorem pov_univ (F : V → V) (A B : V) : ∃ w, Pot F univ A B w := by
  have k : ∀ {A B : V}, A ≠ B → ∃ w, Pot F univ A B w := fun h => ⟨_, pot_dal h fun _ _ => mem_univ _⟩
  rcases eq_or_ne A B with rfl | h
  · have h1 : A ≠ A + (1, 0, 0) := fun h => by simpa using congrArg Prod.fst h
    obtain ⟨w, hw⟩ := k h1
    exact ⟨_, hw.stik hw.obrni⟩
  · exact k h

example := enakovredni (F := fun _ => (1, 0, 0)) isOpen_univ continuousOn_const fun A _ B _ => pov_univ _ A B

/-- Korak (2 ⇒ 1): diferenčni količnik je povprečje P na daljici in gre proti P(x, y, z).
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kolicnik
besedilo: »Tedaj je $\frac{\varphi(x + h, y, z) - \varphi(x, y, z)}{h} = \frac1h\int_x^{x+h} P(u, y, z)\,du$, kar gre zaradi zveznosti proti $P(x, y, z)$. Torej je $\varphi_x = P$« -/
theorem kolicnik {P φ : V → ℝ} (hP : Continuous P) (x y z : ℝ) (hφ : ∀ h, φ (x + h, y, z) - φ (x, y, z) = ∫ u in x..x + h, P (u, y, z)) :
    (∀ h, (φ (x + h, y, z) - φ (x, y, z)) / h = 1 / h * ∫ u in x..x + h, P (u, y, z)) ∧
    Tendsto (fun h => (φ (x + h, y, z) - φ (x, y, z)) / h) (𝓝[≠] 0) (𝓝 (P (x, y, z))) ∧ dx φ (x, y, z) = P (x, y, z) := by
  have hc : Continuous fun u => P (u, y, z) := by fun_prop
  have hi : HasDerivAt (fun v => ∫ u in x..v, P (u, y, z)) (P (x, y, z)) x := intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _) (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  have hd : HasDerivAt (fun t => φ (t, y, z)) (P (x, y, z)) x := by
    refine (hi.const_add (φ (x, y, z))).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
    have := hφ (t - x); rw [add_sub_cancel] at this
    dsimp only; linarith
  refine ⟨fun h => by rw [hφ]; ring, ?_, hd.deriv⟩
  have := hasDerivAt_iff_tendsto_slope_zero.1 hd
  simpa only [smul_eq_mul, inv_mul_eq_div] using this

example := kolicnik (P := fun _ => 1) (φ := fun p => p.1) continuous_const 0 0 0 (fun h => by simp)

/-- Potencialno polje razreda C¹ nima rotorja.
pomozno -/
theorem pot_rot {φ : V → ℝ} {F : V → V} {D : Set V} (hD : IsOpen D) (hφ : Potencial φ F D) {p : V} (hp : p ∈ D) (hF : DifferentiableAt ℝ F p) : rot F p = 0 := by
  have s := second_derivative_symmetric_of_eventually (𝕜 := ℝ) ((hD.eventually_mem hp).mono fun q hq => hφ q hq) (lin.hasFDerivAt.comp p hF.hasFDerivAt)
  have a := s (1, 0, 0) (0, 1, 0)
  have b := s (0, 1, 0) (0, 0, 1)
  have c := s (0, 0, 1) (1, 0, 0)
  simp only [ContinuousLinearMap.comp_apply, lin_dot, dot] at a b c
  rw [rot_f hF.hasFDerivAt]
  simp only [Prod.mk_eq_zero]
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Pri potencialnem polju je Q_x = P_y; sila olja ni potencialna na nobeni odprti neprazni množici.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#olje-ni-potencialna
besedilo: »Pri potencialnem ravninskem polju razreda $C^1$ je $Q_x = \varphi_{yx} = \varphi_{xy} = P_y$. Sila olja ima $Q_x - P_y = 1 - (-1) = 2 \neq 0$, zato ni potencialna.« -/
theorem olje_ni : (∀ {φ : V → ℝ} {F : V → V} {D : Set V}, IsOpen D → Potencial φ F D → ∀ p ∈ D, DifferentiableAt ℝ F p → dx (fun q => (F q).2.1) p = dy (fun q => (F q).1) p) ∧
    (∀ p, rot olje p = (0, 0, 1 - (-1)) ∧ (1 - (-1) : ℝ) = 2) ∧ ∀ D : Set V, IsOpen D → D.Nonempty → ¬∃ φ, Potencial φ olje D := by
  have r : ∀ p, rot olje p = (0, 0, 1 - (-1)) := fun p =>
    rot_r (P := fun _ y => -y) (Q := fun x _ => x) (fun _ _ _ => rfl) (hasDerivAt_id' _) (hasDerivAt_id' _).neg
  refine ⟨fun hD hφ p hp hF => ?_, fun p => ⟨r p, by norm_num⟩, fun D hD ⟨p, hp⟩ ⟨φ, hφ⟩ => ?_⟩
  · have := pot_rot hD hφ hp hF
    simp only [rot, Prod.mk_eq_zero, sub_eq_zero] at this; exact this.2.2
  · have := pot_rot hD hφ hp (by unfold olje; fun_prop)
    rw [r] at this; norm_num [Prod.ext_iff] at this

example := olje_ni.1 isOpen_univ (pot_x univ) 0 (mem_univ _) (by fun_prop)
example := olje_ni.2.2 univ isOpen_univ ⟨0, mem_univ _⟩

/-- Delo sile olja po paraboli y = b(1 − x²) od (1, 0) do (−1, 0); po osi x je delo nič.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#parabola
besedilo: »Rotor je povsod enak $2$: vsak košček ploščine prispeva k cirkulaciji dvakrat svojo ploščino. Pod parabolo je ploščina $\frac{4b}{3}$, delo pa $\frac{8b}{3}$.« -/
theorem parabola (b : ℝ) : (∀ p, rot olje p = (0, 0, 2)) ∧ ∫ x in (-1 : ℝ)..1, b * (1 - x ^ 2) = 4 * b / 3 ∧ KV olje (fun t => (-t, b * (1 - t ^ 2), 0)) (-1) 1 = 8 * b / 3 ∧
    KV olje (fun t => (t, 0, 0)) (-1) 1 = 0 ∧ 8 * b / 3 = 2 * (4 * b / 3) := by
  refine ⟨fun p => by rw [(olje_ni.2.1 p).1]; norm_num, by rw [kvad b 0 (-b) fun x => by ring]; ring, ?_, ?_, by ring⟩
  · rw [kv (r' := fun t => (-1, b * -(2 * t), 0)) (h := fun t => b * (1 - t ^ 2) + 2 * b * t ^ 2) (-1) 1 (fun t => ?_) fun t => by simp only [olje, dot]; ring, kvad b 0 b fun x => by ring]
    · ring
    · refine (hasDerivAt_id' t).neg.prodMk ((HasDerivAt.congr_deriv (((hasDerivAt_pow 2 t).const_sub 1).const_mul b) (by norm_num)).prodMk (hasDerivAt_const t 0))
  · rw [kv (r' := fun _ => (1, 0, 0)) (h := fun _ => 0) (-1) 1 (fun t => (hasDerivAt_id' t).prodMk ((hasDerivAt_const t 0).prodMk (hasDerivAt_const t 0))) fun t => by simp [olje, dot]]
    simp

/-! ## Ploskovni integral in pretok -/

/-- Integral kubične funkcije.
pomozno -/
theorem kub {f : ℝ → ℝ} {a b : ℝ} (p q s u : ℝ) (h : ∀ x, f x = p + q * x + s * x ^ 2 + u * x ^ 3) :
    ∫ x in a..b, f x = p * (b - a) + q * (b ^ 2 - a ^ 2) / 2 + s * (b ^ 3 - a ^ 3) / 3 + u * (b ^ 4 - a ^ 4) / 4 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => p * x + q * x ^ 2 / 2 + s * x ^ 3 / 3 + u * x ^ 4 / 4)]
  · ring
  · intro x _
    rw [h]
    exact (((((hasDerivAt_id' x).const_mul p).add (((hasDerivAt_pow 2 x).const_mul q).div_const 2)).add (((hasDerivAt_pow 3 x).const_mul s).div_const 3)).add
      (((hasDerivAt_pow 4 x).const_mul u).div_const 4)).congr_deriv (by norm_num; ring)
  · exact (by rw [show f = _ from funext h]; fun_prop : Continuous f).intervalIntegrable _ _

/-- Vektor r_u × r_v je pravokoten na ploskev, njegova dolžina je ploščina paralelograma: |u × v|² = |u|²|v|² − (u · v)².
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#normala
besedilo: »Vektor $\vec r_u \times \vec r_v$ je pravokoten na ploskev, njegova dolžina pa je faktor, s katerim se poveča ploščina: $dS = |\vec r_u \times \vec r_v|\,du\,dv$.« -/
theorem normala (u v : V) : dot (kri u v) u = 0 ∧ dot (kri u v) v = 0 ∧ dol (kri u v) ^ 2 = dol u ^ 2 * dol v ^ 2 - dot u v ^ 2 := by
  refine ⟨by simp only [dot, kri]; ring, by simp only [dot, kri]; ring, ?_⟩
  rw [dol, dol, dol, sq_sqrt (by positivity), sq_sqrt (by positivity), sq_sqrt (by positivity)]
  simp only [dot, kri]; ring

/-- Pretok z enotsko normalo in dS je integral F · (r_u × r_v); pri nasprotni normali se spremeni predznak.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#pretok
besedilo: »$$\iint_\Sigma \vec F \cdot d\vec S = \iint_D \vec F \cdot (\vec r_u \times \vec r_v)\,du\,dv,$$ če $\vec r_u \times \vec r_v$ kaže v smeri $\vec n$; sicer rezultatu spremenimo predznak.« -/
theorem pretok (F : V → V) (r : ℝ × ℝ → V) {D : Set (ℝ × ℝ)} (hD : MeasurableSet D) (h0 : ∀ q ∈ D, dol (kri (ru r q) (rv r q)) ≠ 0) :
    ∫ q in D, dot (F (r q)) ((1 / dol (kri (ru r q) (rv r q))) • kri (ru r q) (rv r q)) * dol (kri (ru r q) (rv r q)) = PV F r D ∧
    ∫ q in D, dot (F (r q)) (-((1 / dol (kri (ru r q) (rv r q))) • kri (ru r q) (rv r q))) * dol (kri (ru r q) (rv r q)) = -PV F r D := by
  have k : ∀ (u v : V) (c : ℝ), dot u (c • v) = c * dot u v ∧ dot u (-(c • v)) = -(c * dot u v) := fun u v c => by
    simp only [dot, Prod.smul_fst, Prod.smul_snd, Prod.fst_neg, Prod.snd_neg, smul_eq_mul]; exact ⟨by ring, by ring⟩
  constructor
  · refine setIntegral_congr_fun hD fun q hq => ?_
    have := h0 q hq
    rw [(k _ _ _).1]; field_simp
  · rw [PV, ← integral_neg]
    refine setIntegral_congr_fun hD fun q hq => ?_
    have := h0 q hq
    rw [(k _ _ _).2]; field_simp

/-- Ploskev z = g(x, y). -/
def graf (g : ℝ × ℝ → ℝ) (q : ℝ × ℝ) : V := (q.1, q.2, g q)

/-- Odvoda in normala grafa.
pomozno -/
theorem graf_n {g : ℝ × ℝ → ℝ} {q : ℝ × ℝ} {a b : ℝ} (hx : HasDerivAt (fun t => g (t, q.2)) a q.1) (hy : HasDerivAt (fun t => g (q.1, t)) b q.2) :
    ru (graf g) q = (1, 0, a) ∧ rv (graf g) q = (0, 1, b) ∧ kri (ru (graf g) q) (rv (graf g) q) = (-a, -b, 1) := by
  have u : ru (graf g) q = (1, 0, a) := ((hasDerivAt_id' q.1).prodMk ((hasDerivAt_const q.1 q.2).prodMk hx)).deriv
  have v : rv (graf g) q = (0, 1, b) := ((hasDerivAt_const q.2 q.1).prodMk ((hasDerivAt_id' q.2).prodMk hy)).deriv
  refine ⟨u, v, ?_⟩
  rw [u, v]; simp [kri]

/-- Normala vodoravne ploskve.
pomozno -/
theorem graf_c (c : ℝ) (q : ℝ × ℝ) : kri (ru (graf fun _ => c) q) (rv (graf fun _ => c) q) = (0, 0, 1) := by
  rw [(graf_n (g := fun _ => c) (a := 0) (b := 0) (hasDerivAt_const _ _) (hasDerivAt_const _ _)).2.2]; simp

example := pretok (fun _ => (0, 0, 1)) (graf fun _ => 0) (MeasurableSet.univ) fun q _ => by
  rw [graf_c, dol_eq zero_le_one (by norm_num)]; exact one_ne_zero

/-- Normala grafa kaže navzgor.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#graf
besedilo: »$$\vec r_x \times \vec r_y = (-g_x, -g_y, 1).$$« -/
theorem normala_grafa {g : ℝ × ℝ → ℝ} {q : ℝ × ℝ} (h : DifferentiableAt ℝ g q) :
    kri (ru (graf g) q) (rv (graf g) q) = (-deriv (fun t => g (t, q.2)) q.1, -deriv (fun t => g (q.1, t)) q.2, 1) ∧ 0 < (kri (ru (graf g) q) (rv (graf g) q)).2.2 := by
  have a : DifferentiableAt ℝ (fun t => g (t, q.2)) q.1 := DifferentiableAt.comp (g := g) (f := fun t : ℝ => (t, q.2)) q.1 h (by fun_prop)
  have b : DifferentiableAt ℝ (fun t => g (q.1, t)) q.2 := DifferentiableAt.comp (g := g) (f := fun t : ℝ => (q.1, t)) q.2 h (by fun_prop)
  rw [(graf_n a.hasDerivAt b.hasDerivAt).2.2]; exact ⟨rfl, one_pos⟩

example := normala_grafa (g := fun q => q.1) (q := 0) (by fun_prop)

/-- Odvoda ravne ploskve p = s a + t b.
pomozno -/
theorem ravna_d (a b : V) (q : ℝ × ℝ) : HasDerivAt (fun t => t • a + q.2 • b) a q.1 ∧ HasDerivAt (fun t => q.1 • a + t • b) b q.2 :=
  ⟨by simpa using ((hasDerivAt_id' q.1).smul_const a).add_const (q.2 • b), by simpa using ((hasDerivAt_id' q.2).smul_const b).const_add (q.1 • a)⟩

/-- Okvir (paralelogram z robovoma a, b) v enakomernem toku: pretok je normalna komponenta hitrosti krat ploščina, pri pravokotnem okvirju |v| S.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#okvir
besedilo: »Če stoji okvir pravokotno na tok, gre skozenj vsako sekundo prostornina $|\vec v|S$. Če ga nagnemo, šteje le komponenta hitrosti v smeri normale, torej $\vec v \cdot \vec n\,S$.« -/
theorem okvir (v a b n : V) (S : ℝ) (hS : S = dol (kri a b)) (h0 : S ≠ 0) (hn : n = (1 / S) • kri a b) :
    PS (fun _ => 1) (fun q => q.1 • a + q.2 • b) (Icc 0 1 ×ˢ Icc 0 1) = S ∧ PV (fun _ => v) (fun q => q.1 • a + q.2 • b) (Icc 0 1 ×ˢ Icc 0 1) = dot v n * S ∧
    (v = dol v • n → PV (fun _ => v) (fun q => q.1 • a + q.2 • b) (Icc 0 1 ×ˢ Icc 0 1) = dol v * S) := by
  have m : volume.real (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) = 1 := by rw [measureReal_def, Measure.volume_eq_prod, Measure.prod_prod]; simp
  have e : PV (fun _ => v) (fun q => q.1 • a + q.2 • b) (Icc 0 1 ×ˢ Icc 0 1) = dot v n * S := by
    rw [pv (g := fun _ => dot v (kri a b)) _ (fun q => (ravna_d a b q).1) (fun q => (ravna_d a b q).2) fun _ => rfl, setIntegral_const, m, hn]
    simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; field_simp
  have nn : dot n n = 1 := by
    have : dol (kri a b) ^ 2 = dot (kri a b) (kri a b) := by rw [dol, sq_sqrt (by positivity), dot]; ring
    rw [← hS] at this
    have t : dot n n = (1 / S) ^ 2 * dot (kri a b) (kri a b) := by rw [hn]; simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    rw [t, ← this]; field_simp
  refine ⟨?_, e, fun hv => ?_⟩
  · simp only [PS, ru, rv, (ravna_d a b _).1.deriv, (ravna_d a b _).2.deriv]
    rw [setIntegral_const, m, hS]; simp
  · rw [e]; congr 1
    have : dot v n = dol v * dot n n := by conv_lhs => rw [hv]
                                           simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    rw [this, nn, mul_one]

example := (okvir (0, 0, 1) (1, 0, 0) (0, 1, 0) (0, 0, 1) 1 (by rw [dol_eq zero_le_one]; simp [kri]) one_ne_zero (by simp [kri])).2.2 (by rw [dol_eq zero_le_one (by norm_num)]; simp)

/-! ## Greenova formula za pravokotnik -/

/-- Ravninsko polje (P, Q). -/
def ravn (P Q : ℝ × ℝ → ℝ) (p : V) : V := (P (p.1, p.2.1), Q (p.1, p.2.1), 0)

/-- Cirkulacija po robu pravokotnika [a, b] × [c, d] v nasprotni smeri urinega kazalca: spodnja, desna, zgornja, leva stranica. -/
noncomputable def cirk (F : V → V) (a b c d : ℝ) : ℝ := KV F (fun t => (t, c, 0)) a b + KV F (fun t => (b, t, 0)) c d + KV F (fun t => (a + b - t, d, 0)) a b +
  KV F (fun t => (a, c + d - t, 0)) c d

/-- Cirkulacija po stranicah.
pomozno -/
theorem cirk_eq (P Q : ℝ × ℝ → ℝ) (a b c d : ℝ) : cirk (ravn P Q) a b c d = (∫ x in a..b, P (x, c)) + (∫ y in c..d, Q (b, y)) - (∫ x in a..b, P (x, d)) - ∫ y in c..d, Q (a, y) := by
  rw [cirk, kv (r' := fun _ => (1, 0, 0)) (h := fun t => P (t, c)) a b (fun t => (hasDerivAt_id' t).prodMk ((hasDerivAt_const t c).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
    kv (r' := fun _ => (0, 1, 0)) (h := fun t => Q (b, t)) c d (fun t => (hasDerivAt_const t b).prodMk ((hasDerivAt_id' t).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
    kv (r' := fun _ => (-1, 0, 0)) (h := fun t => -P (a + b - t, d)) a b (fun t => ((hasDerivAt_id' t).const_sub (a + b)).prodMk ((hasDerivAt_const t d).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
    kv (r' := fun _ => (0, -1, 0)) (h := fun t => -Q (a, c + d - t)) c d (fun t => (hasDerivAt_const t a).prodMk (((hasDerivAt_id' t).const_sub (c + d)).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
    intervalIntegral.integral_neg, intervalIntegral.integral_neg, intervalIntegral.integral_comp_sub_left (fun t => P (t, d)), intervalIntegral.integral_comp_sub_left (fun t => Q (a, t))]
  simp only [add_sub_cancel_right, add_sub_cancel_left]; ring

/-- Desna in leva stranica; spodnja in zgornja stranica.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#green-stranice
besedilo: »$$\int_c^d \left(Q(b, y) - Q(a, y)\right)dy = \int_c^d\!\int_a^b Q_x\,dx\,dy,$$ spodnja in zgornja pa $$\int_a^b \left(P(x, c) - P(x, d)\right)dx = -\int_a^b\!\int_c^d P_y\,dy\,dx.$$« -/
theorem green_stranice {P Q Py Qx : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hQ : ∀ q ∈ Icc a b ×ˢ Icc c d, HasDerivAt (fun t => Q (t, q.2)) (Qx q) q.1)
    (hP : ∀ q ∈ Icc a b ×ˢ Icc c d, HasDerivAt (fun t => P (q.1, t)) (Py q) q.2) (hQx : ContinuousOn Qx (Icc a b ×ˢ Icc c d)) (hPy : ContinuousOn Py (Icc a b ×ˢ Icc c d)) :
    ∫ y in c..d, (Q (b, y) - Q (a, y)) = ∫ y in c..d, ∫ x in a..b, Qx (x, y) ∧ ∫ x in a..b, (P (x, c) - P (x, d)) = -∫ x in a..b, ∫ y in c..d, Py (x, y) := by
  constructor
  · refine intervalIntegral.integral_congr fun y hy => ?_
    rw [uIcc_of_le hcd] at hy
    refine (intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => Q (x, y)) (fun x hx => hQ (x, y) ⟨by rwa [uIcc_of_le hab] at hx, hy⟩) (ContinuousOn.intervalIntegrable ?_)).symm
    rw [uIcc_of_le hab]
    exact hQx.comp (f := fun x : ℝ => (x, y)) (by fun_prop) fun x hx => ⟨hx, hy⟩
  · rw [← intervalIntegral.integral_neg]
    refine intervalIntegral.integral_congr fun x hx => ?_
    rw [uIcc_of_le hab] at hx
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun y => P (x, y)) (fun y hy => hP (x, y) ⟨hx, by rwa [uIcc_of_le hcd] at hy⟩) (ContinuousOn.intervalIntegrable ?_)]
    · ring
    · rw [uIcc_of_le hcd]
      exact hPy.comp (f := fun y : ℝ => (x, y)) (by fun_prop) fun y hy => ⟨hx, hy⟩

example := green_stranice (P := fun q => -q.2) (Q := fun q => q.1) (Py := fun _ => -1) (Qx := fun _ => 1) (zero_le_one (α := ℝ)) (zero_le_one (α := ℝ)) (fun _ _ => hasDerivAt_id' _)
  (fun _ _ => (hasDerivAt_id' _).neg) continuousOn_const continuousOn_const

/-- Greenova formula za pravokotnik: cirkulacija po robu je dvojni integral Q_x − P_y.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#green-pravokotnik
besedilo: »(Osnovni izrek integralskega računa.) Cirkulacija po robu je torej dvojni integral funkcije $Q_x - P_y$.« -/
theorem green {P Q Py Qx : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hQ : ∀ q ∈ Icc a b ×ˢ Icc c d, HasDerivAt (fun t => Q (t, q.2)) (Qx q) q.1)
    (hP : ∀ q ∈ Icc a b ×ˢ Icc c d, HasDerivAt (fun t => P (q.1, t)) (Py q) q.2) (hQx : ContinuousOn Qx (Icc a b ×ˢ Icc c d)) (hPy : ContinuousOn Py (Icc a b ×ˢ Icc c d))
    (hPc : ContinuousOn P (Icc a b ×ˢ Icc c d)) (hQc : ContinuousOn Q (Icc a b ×ˢ Icc c d)) : cirk (ravn P Q) a b c d = ∫ q in Icc a b ×ˢ Icc c d, (Qx q - Py q) := by
  obtain ⟨h1, h2⟩ := green_stranice hab hcd hQ hP hQx hPy
  have iP : ∀ y ∈ Icc c d, IntervalIntegrable (fun x => P (x, y)) volume a b := fun y hy => ContinuousOn.intervalIntegrable (by
    rw [uIcc_of_le hab]; exact hPc.comp (f := fun x : ℝ => (x, y)) (by fun_prop) fun x hx => ⟨hx, hy⟩)
  have iQ : ∀ x ∈ Icc a b, IntervalIntegrable (fun y => Q (x, y)) volume c d := fun x hx => ContinuousOn.intervalIntegrable (by
    rw [uIcc_of_le hcd]; exact hQc.comp (f := fun y : ℝ => (x, y)) (by fun_prop) fun y hy => ⟨hx, hy⟩)
  rw [intervalIntegral.integral_sub (iQ b (right_mem_Icc.2 hab)) (iQ a (left_mem_Icc.2 hab)), ← dvoj' hab hcd hQx] at h1
  rw [intervalIntegral.integral_sub (iP c (left_mem_Icc.2 hcd)) (iP d (right_mem_Icc.2 hcd)), ← dvoj hab hcd hPy] at h2
  have k : IsCompact (Icc a b ×ˢ Icc c d) := isCompact_Icc.prod isCompact_Icc
  rw [cirk_eq, integral_sub (hQx.integrableOn_compact k) (hPy.integrableOn_compact k)]
  linarith

example := green (P := fun q => -q.2) (Q := fun q => q.1) (Py := fun _ => -1) (Qx := fun _ => 1) (zero_le_one (α := ℝ)) (zero_le_one (α := ℝ)) (fun _ _ => hasDerivAt_id' _)
  (fun _ _ => (hasDerivAt_id' _).neg) continuousOn_const continuousOn_const (by fun_prop) (by fun_prop)

/-- Staknjena pravokotnika: prispevka skupne stranice se izničita.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#stik
besedilo: »Ko dva pravokotnika staknemo, po skupni stranici potujemo enkrat gor in enkrat dol. Prispevka se izničita in ostane samo zunanji rob.« -/
theorem stik {P Q : ℝ × ℝ → ℝ} (hP : Continuous P) (a b e c d : ℝ) : KV (ravn P Q) (fun t => (b, t, 0)) c d + KV (ravn P Q) (fun t => (b, c + d - t, 0)) c d = 0 ∧
    cirk (ravn P Q) a b c d + cirk (ravn P Q) b e c d = cirk (ravn P Q) a e c d := by
  constructor
  · rw [kv (r' := fun _ => (0, 1, 0)) (h := fun t => Q (b, t)) c d (fun t => (hasDerivAt_const t b).prodMk ((hasDerivAt_id' t).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
      kv (r' := fun _ => (0, -1, 0)) (h := fun t => -Q (b, c + d - t)) c d (fun t => (hasDerivAt_const t b).prodMk (((hasDerivAt_id' t).const_sub (c + d)).prodMk (hasDerivAt_const t 0))) fun t => by simp [ravn, dot],
      intervalIntegral.integral_neg, intervalIntegral.integral_comp_sub_left (fun t => Q (b, t))]
    simp
  · have i : ∀ y u v, IntervalIntegrable (fun x => P (x, y)) volume u v := fun y u v => (by fun_prop : Continuous fun x => P (x, y)).intervalIntegrable _ _
    rw [cirk_eq, cirk_eq, cirk_eq, ← intervalIntegral.integral_add_adjacent_intervals (i c a b) (i c b e), ← intervalIntegral.integral_add_adjacent_intervals (i d a b) (i d b e)]
    ring

example := stik (P := fun q => -q.2) (Q := fun q => q.1) (by fun_prop) 0 1 2 0 1

/-- Posledica 2 na odprti konveksni množici: polje brez rotorja je potencialno in cirkulacija po vsaki sklenjeni poti je nič.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#brez-rotorja
besedilo: »Na takem območju je polje razreda $C^1$ z $\operatorname{rot}\vec F = \vec 0$ potencialno« -/
theorem brez_rotorja {F : V → V} {D : Set V} (hD : IsOpen D) (hk : Convex ℝ D) (hF : DifferentiableOn ℝ F D) (hr : ∀ p ∈ D, rot F p = 0) :
    (∃ φ, Potencial φ F D) ∧ ∀ A w, Pot F D A A w → w = 0 := by
  have h0 : ∀ p ∈ D, HasFDerivAt F (fderiv ℝ F p) p := fun p hp => (hF.differentiableAt (hD.mem_nhds hp)).hasFDerivAt
  have h1 : ∀ p ∈ D, HasFDerivAt (fun q => lin (F q)) (lin.comp (fderiv ℝ F p)) p := fun p hp => lin.hasFDerivAt.comp p (h0 p hp)
  have h : ∃ φ, Potencial φ F D := by
    refine hk.exists_forall_hasFDerivAt_of_fderiv_symmetric hD (fun p hp => (h1 p hp).differentiableAt.differentiableWithinAt) fun p hp x y => ?_
    rw [(h1 p hp).fderiv, ContinuousLinearMap.comp_apply, ContinuousLinearMap.comp_apply, lin_dot, lin_dot]
    have r := hr p hp
    rw [rot_f (h0 p hp)] at r
    simp only [Prod.mk_eq_zero, sub_eq_zero] at r
    obtain ⟨r1, r2, r3⟩ := r
    have e : ∀ v : V, fderiv ℝ F p v = v.1 • fderiv ℝ F p (1, 0, 0) + v.2.1 • fderiv ℝ F p (0, 1, 0) + v.2.2 • fderiv ℝ F p (0, 0, 1) := fun v => by
      rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]; congr 1; ext <;> simp
    rw [e x, e y]
    simp only [dot, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    linear_combination (x.2.1 * y.2.2 - x.2.2 * y.2.1) * r1 + (x.2.2 * y.1 - x.1 * y.2.2) * r2 + (x.1 * y.2.1 - x.2.1 * y.1) * r3
  obtain ⟨φ, hφ⟩ := h
  exact ⟨⟨φ, hφ⟩, fun A w hw => by rw [potencial hφ hF.continuousOn hw, sub_self]⟩

example := brez_rotorja (F := fun _ => (1, 0, 0)) isOpen_univ convex_univ (by fun_prop) fun p _ => by
  rw [rot_f (hasFDerivAt_const ((1, 0, 0) : V) p)]; simp

/-! ## Gaussov izrek -/

/-- Trojni integral R_z po telesu med grafoma.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#gauss-rz
besedilo: »$$\iiint_V R_z\,dV = \iint_D \left(R(x, y, g_2) - R(x, y, g_1)\right)dx\,dy.$$« -/
theorem gauss_rz {D : Set (ℝ × ℝ)} (hD : IsCompact D) {g₁ g₂ : ℝ × ℝ → ℝ} (h1 : ContinuousOn g₁ D) (h2 : ContinuousOn g₂ D) (h12 : ∀ q ∈ D, g₁ q ≤ g₂ q) {R Rz : V → ℝ}
    (hR : ∀ p ∈ telo D g₁ g₂, HasDerivAt (fun t => R (p.1, p.2.1, t)) (Rz p) p.2.2) (hRz : ContinuousOn Rz (telo D g₁ g₂)) :
    ∫ p in telo D g₁ g₂, Rz p = ∫ q in D, (R (q.1, q.2, g₂ q) - R (q.1, q.2, g₁ q)) := by
  rw [troj hD h1 h2 h12 hRz]
  refine setIntegral_congr_fun hD.measurableSet fun q hq => ?_
  have m : ∀ z ∈ Icc (g₁ q) (g₂ q), ((q.1, q.2, z) : V) ∈ telo D g₁ g₂ := fun z hz => ⟨hq, hz⟩
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun z => R (q.1, q.2, z)) (fun z hz => ?_) (ContinuousOn.intervalIntegrable ?_)
  · rw [uIcc_of_le (h12 q hq)] at hz; exact hR _ (m z hz)
  · rw [uIcc_of_le (h12 q hq)]; exact hRz.comp (f := fun z : ℝ => ((q.1, q.2, z) : V)) (by fun_prop) m

example := gauss_rz (D := Icc 0 1 ×ˢ Icc 0 1) (g₁ := fun _ => 0) (g₂ := fun _ => 1) (R := fun p => p.2.2) (Rz := fun _ => 1) (isCompact_Icc.prod isCompact_Icc) continuousOn_const
  continuousOn_const (fun _ _ => zero_le_one) (fun _ _ => hasDerivAt_id' _) continuousOn_const

/-- Pretok polja (0, 0, R) skozi graf je integral R po D.
pomozno -/
theorem tok_graf {D : Set (ℝ × ℝ)} (hD : MeasurableSet D) {g : ℝ × ℝ → ℝ} (hg : ∀ q ∈ D, DifferentiableAt ℝ g q) (F : V → V) (hF : ∀ p, (F p).1 = 0 ∧ (F p).2.1 = 0) :
    PV F (graf g) D = ∫ q in D, (F (q.1, q.2, g q)).2.2 := by
  refine setIntegral_congr_fun hD fun q hq => ?_
  rw [(normala_grafa (hg q hq)).1, dot, (hF _).1, (hF _).2, graf]; ring

/-- Gaussov izrek za člen z R: zgoraj zunanja normala (−g₂ₓ, −g₂ᵧ, 1), spodaj nasprotna, na navpičnem plašču (x(s), y(s), z) nima komponente z.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#gauss-r
besedilo: »Na zgornji ploskvi je zunanja normala $(-g_{2x}, -g_{2y}, 1)$, na spodnji nasprotna $(g_{1x}, g_{1y}, -1)$, na navpičnem plašču pa nima komponente $z$. Desna stran je zato ravno pretok polja $(0, 0, R)$ skozi $\partial V$.« -/
theorem gauss_r {D : Set (ℝ × ℝ)} (hD : IsCompact D) {g₁ g₂ : ℝ × ℝ → ℝ} (h1 : ∀ q ∈ D, DifferentiableAt ℝ g₁ q) (h2 : ∀ q ∈ D, DifferentiableAt ℝ g₂ q)
    (h12 : ∀ q ∈ D, g₁ q ≤ g₂ q) {R Rz : V → ℝ} (hR : ∀ p ∈ telo D g₁ g₂, HasDerivAt (fun t => R (p.1, p.2.1, t)) (Rz p) p.2.2) (hRz : ContinuousOn Rz (telo D g₁ g₂))
    (hRc : ContinuousOn R (telo D g₁ g₂)) : ∫ p in telo D g₁ g₂, Rz p = PV (fun p => (0, 0, R p)) (graf g₂) D - PV (fun p => (0, 0, R p)) (graf g₁) D ∧
    ∀ (x y : ℝ → ℝ) (q : ℝ × ℝ), DifferentiableAt ℝ x q.1 → DifferentiableAt ℝ y q.1 →
      (kri (ru (fun q => (x q.1, y q.1, q.2)) q) (rv (fun q => (x q.1, y q.1, q.2)) q)).2.2 = 0 ∧
      dot (0, 0, R (x q.1, y q.1, q.2)) (kri (ru (fun q => (x q.1, y q.1, q.2)) q) (rv (fun q => (x q.1, y q.1, q.2)) q)) = 0 := by
  have c1 : ContinuousOn g₁ D := fun q hq => (h1 q hq).continuousAt.continuousWithinAt
  have c2 : ContinuousOn g₂ D := fun q hq => (h2 q hq).continuousAt.continuousWithinAt
  constructor
  · rw [gauss_rz hD c1 c2 h12 hR hRz, tok_graf hD.measurableSet h2 _ fun _ => ⟨rfl, rfl⟩, tok_graf hD.measurableSet h1 _ fun _ => ⟨rfl, rfl⟩]
    refine integral_sub (ContinuousOn.integrableOn_compact hD ?_) (ContinuousOn.integrableOn_compact hD ?_)
    · exact hRc.comp (f := fun q : ℝ × ℝ => ((q.1, q.2, g₂ q) : V)) (continuous_fst.continuousOn.prodMk (continuous_snd.continuousOn.prodMk c2)) fun q hq => ⟨hq, h12 q hq, le_rfl⟩
    · exact hRc.comp (f := fun q : ℝ × ℝ => ((q.1, q.2, g₁ q) : V)) (continuous_fst.continuousOn.prodMk (continuous_snd.continuousOn.prodMk c1)) fun q hq => ⟨hq, le_rfl, h12 q hq⟩
  · intro x y q hx hy
    have u : ru (fun q => (x q.1, y q.1, q.2)) q = (deriv x q.1, deriv y q.1, 0) := (hx.hasDerivAt.prodMk (hy.hasDerivAt.prodMk (hasDerivAt_const q.1 q.2))).deriv
    have v : rv (fun q => (x q.1, y q.1, q.2)) q = (0, 0, 1) := ((hasDerivAt_const q.2 (x q.1)).prodMk ((hasDerivAt_const q.2 (y q.1)).prodMk (hasDerivAt_id' q.2))).deriv
    rw [u, v]; simp [kri, dot]

example := (gauss_r (D := Icc 0 1 ×ˢ Icc 0 1) (g₁ := fun _ => 0) (g₂ := fun _ => 1) (R := fun p => p.2.2) (Rz := fun _ => 1) (isCompact_Icc.prod isCompact_Icc) (fun _ _ => by fun_prop)
  (fun _ _ => by fun_prop) (fun _ _ => zero_le_one) (fun _ _ => hasDerivAt_id' _) continuousOn_const (by fun_prop)).2 id id 0 (by fun_prop) (by fun_prop)

/-! ## Primer 1: robotska roka -/

/-- Potencial −k/2 (x² + y²) − c z sile (−kx, −ky, −c).
pomozno -/
theorem pot_r (k c : ℝ) (D : Set V) : Potencial (fun p => -(k / 2) * (p.1 ^ 2 + p.2.1 ^ 2) - c * p.2.2) (fun p => (-k * p.1, -k * p.2.1, -c)) D := fun p _ => by
  have x : HasFDerivAt (fun p : V => p.1) (ContinuousLinearMap.fst ℝ ℝ (ℝ × ℝ)) p := hasFDerivAt_fst
  have y : HasFDerivAt (fun p : V => p.2.1) ((ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))) p := ((ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).hasFDerivAt
  have z : HasFDerivAt (fun p : V => p.2.2) ((ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))) p := ((ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.snd ℝ ℝ (ℝ × ℝ))).hasFDerivAt
  refine ((((x.pow 2).add (y.pow 2)).const_mul (-(k / 2))).sub (z.const_mul c)).congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
  rw [lin_dot]; simp [dot]; ring

/-- Sila vzmeti in teže v primeru 1. -/
noncomputable def Frob (p : V) : V := (-200 * p.1, -200 * p.2.1, -(2 * 9.81))

/-- Primer 1, parametrizacija daljice.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#robot-daljica
besedilo: »$$\begin{aligned}\vec r(t) &= A + t(B - A) \\ &= (0{,}1 + 0{,}2t;\; 0{,}4t;\; 0{,}5t),\end{aligned}$$ $0 \leq t \leq 1$. Odvod je $\dot{\vec r} = (0{,}2;\; 0{,}4;\; 0{,}5)$.« -/
theorem robot_daljica (t : ℝ) : ((0.1, 0, 0) : V) + t • ((0.3, 0.4, 0.5) - (0.1, 0, 0)) = (0.1 + 0.2 * t, 0.4 * t, 0.5 * t) ∧
    HasDerivAt (fun t : ℝ => ((0.1 + 0.2 * t, 0.4 * t, 0.5 * t) : V)) (0.2, 0.4, 0.5) t := by
  constructor
  · ext <;> simp <;> ring
  · exact (((hasDerivAt_id' t).const_mul 0.2).const_add 0.1 |>.congr_deriv (by norm_num)).prodMk
      (((hasDerivAt_id' t).const_mul 0.4 |>.congr_deriv (by norm_num)).prodMk ((hasDerivAt_id' t).const_mul 0.5 |>.congr_deriv (by norm_num)))

/-- Primer 1, skalarni produkti in integrala.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#robot-delo
besedilo: »$$\begin{aligned}&-200\left((0{,}1 + 0{,}2t) \cdot 0{,}2 + 0{,}4t \cdot 0{,}4\right) \\ &= -200(0{,}02 + 0{,}2t) \\ &= -4 - 40t.\end{aligned}$$ 3. Teža: $mg = 2 \cdot 9{,}81 = 19{,}62\,\mathrm{N}$, skalarni produkt je $-19{,}62 \cdot 0{,}5 = -9{,}81$. 4. Integriramo po $t$ od $0$ do $1$: vzmet da $-4 - 20 = -24\,\mathrm{J}$, teža $-9{,}81\,\mathrm{J}$.« -/
theorem robot_delo : (∀ t : ℝ, -200 * ((0.1 + 0.2 * t) * 0.2 + 0.4 * t * 0.4) = -200 * (0.02 + 0.2 * t) ∧ -200 * (0.02 + 0.2 * t) = -4 - 40 * t) ∧ (2 * 9.81 : ℝ) = 19.62 ∧
    (-19.62 * 0.5 : ℝ) = -9.81 ∧ ∫ t in (0 : ℝ)..1, (-4 - 40 * t) = -4 - 20 ∧ (-4 - 20 : ℝ) = -24 ∧ ∫ _t in (0 : ℝ)..1, (-9.81 : ℝ) = -9.81 ∧
    KV Frob (fun t => (0.1 + 0.2 * t, 0.4 * t, 0.5 * t)) 0 1 = -24 + -9.81 := by
  refine ⟨fun t => ⟨by ring, by ring⟩, by norm_num, by norm_num, by rw [kvad (-4) (-40) 0 fun x => by ring]; norm_num, by norm_num, by simp, ?_⟩
  rw [kv (h := fun t => (-4 - 40 * t) + -9.81) 0 1 (fun t => (robot_daljica t).2) fun t => by simp only [Frob, dot]; ring, kvad (-13.81) (-40) 0 fun x => by ring]; norm_num

/-- Primer 1, preizkus s potencialom; delo je enako po vsaki poti od A do B.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#robot-potencial
besedilo: »V $A$ je $-100 \cdot 0{,}01 = -1\,\mathrm{J}$, v $B$ pa $-100 \cdot 0{,}25 - 9{,}81 = -34{,}81\,\mathrm{J}$. Razlika je $-33{,}81\,\mathrm{J}$, kar se ujema. 6. Odgovor: sili opravita $W = -33{,}8\,\mathrm{J}$. Motorji morajo pri počasnem gibu dodati $33{,}8\,\mathrm{J}$, in to po katerikoli poti od $A$ do $B$.« -/
theorem robot_potencial (φ : V → ℝ) (hφ : φ = fun p => -(200 / 2) * (p.1 ^ 2 + p.2.1 ^ 2) - 2 * 9.81 * p.2.2) : Potencial φ Frob univ ∧ φ (0.1, 0, 0) = -1 ∧ φ (0.3, 0.4, 0.5) = -34.81 ∧
    φ (0.3, 0.4, 0.5) - φ (0.1, 0, 0) = -33.81 ∧ (-24 + -9.81 : ℝ) = -33.81 ∧ |(-33.81 : ℝ) - -33.8| < 0.05 ∧ ∀ w, Pot Frob univ (0.1, 0, 0) (0.3, 0.4, 0.5) w → w = -33.81 := by
  subst hφ
  have h : Potencial (fun p : V => -(200 / 2) * (p.1 ^ 2 + p.2.1 ^ 2) - 2 * 9.81 * p.2.2) Frob univ := pot_r 200 (2 * 9.81) univ
  refine ⟨h, by norm_num, by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num, fun w hw => ?_⟩
  rw [potencial h (by unfold Frob; fun_prop) hw]; norm_num

example := (robot_potencial _ rfl).2.2.2.2.2.2 _ (pot_dal (fun h => by have := congrArg Prod.fst h; norm_num at this) fun _ _ => mem_univ _)

/-! ## Primer 2: rešetka v kanalu -/

/-- Hitrost vode v kanalu. -/
noncomputable def vk (p : V) : V := (1.2 * (1 - p.2.1 ^ 2 / 4) * √(p.2.2 / 1.5), 0, 0)

/-- Rešetka r(y, z) = (z, y, z). -/
def resetka (q : ℝ × ℝ) : V := (q.2, q.1, q.2)

/-- Odvoda rešetke.
pomozno -/
theorem res_d (q : ℝ × ℝ) : HasDerivAt (fun t => resetka (t, q.2)) (0, 1, 0) q.1 ∧ HasDerivAt (fun t => resetka (q.1, t)) (1, 0, 1) q.2 :=
  ⟨(hasDerivAt_const q.1 q.2).prodMk ((hasDerivAt_id' q.1).prodMk (hasDerivAt_const q.1 q.2)), (hasDerivAt_id' q.2).prodMk ((hasDerivAt_const q.2 q.1).prodMk (hasDerivAt_id' q.2))⟩

/-- Primer 2, odvoda, normala, ploščina rešetke.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#resetka-normala
besedilo: »Odvoda sta $\vec r_y = (0, 1, 0)$ in $\vec r_z = (1, 0, 1)$. 2. Normala: $\vec r_y \times \vec r_z = (1, 0, -1)$. Prva komponenta je pozitivna, torej kaže v smeri toka. 3. Skalarni produkt je $\vec v \cdot (1, 0, -1) = v_x$. Rešetka je sicer $\sqrt 2$-krat večja od prereza« -/
theorem resetka_normala : (∀ q, ru resetka q = (0, 1, 0) ∧ rv resetka q = (1, 0, 1)) ∧ kri (0, 1, 0) (1, 0, 1) = (1, 0, -1) ∧ (∀ p, dot (vk p) (1, 0, -1) = (vk p).1) ∧
    PS (fun _ => 1) resetka (Icc (-2) 2 ×ˢ Icc 0 1.5) = √2 * (4 * 1.5) := by
  have k : kri (0, 1, 0) (1, 0, 1) = (1, 0, -1) := by simp [kri]
  refine ⟨fun q => ⟨(res_d q).1.deriv, (res_d q).2.deriv⟩, k, fun p => by simp [dot, vk], ?_⟩
  simp only [PS, ru, rv, (res_d _).1.deriv, (res_d _).2.deriv, k]
  rw [setIntegral_const, measureReal_def, Measure.volume_eq_prod, Measure.prod_prod, show dol (1, 0, -1) = √2 by rw [dol]; norm_num]
  simp; norm_num; ring

/-- Integral po globini.
pomozno -/
theorem globina : ∫ z in (0 : ℝ)..1.5, √(z / 1.5) = 2 / 3 * 1.5 := by
  rw [intervalIntegral.integral_comp_div (fun z => √z) (by norm_num : (1.5 : ℝ) ≠ 0), zero_div, div_self (by norm_num)]
  simp_rw [sqrt_eq_rpow]
  rw [integral_rpow (Or.inl (by norm_num))]; norm_num

/-- Primer 2, integrala in pretok.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#resetka-pretok
besedilo: »$$\int_{-2}^{2}\left(1 - \frac{y^2}{4}\right)dy = 4 - \frac{4}{3} = \frac{8}{3},$$ po globini: $$\int_0^{1{,}5}\sqrt{\frac{z}{1{,}5}}\,dz = \frac23 \cdot 1{,}5 = 1.$$ 5. Pretok: $\Phi = 1{,}2 \cdot \frac83 \cdot 1 = 3{,}2\,\mathrm{m^3/s}$. 6. Prečni prerez ima ploščino $S = 4 \cdot 1{,}5 = 6\,\mathrm{m^2}$, zato je $\bar v = \frac{3{,}2}{6} = 0{,}53\,\mathrm{m/s}$.« -/
theorem resetka_pretok : ∫ y in (-2 : ℝ)..2, (1 - y ^ 2 / 4) = 4 - 4 / 3 ∧ (4 - 4 / 3 : ℝ) = 8 / 3 ∧ ∫ z in (0 : ℝ)..1.5, √(z / 1.5) = 2 / 3 * 1.5 ∧ (2 / 3 * 1.5 : ℝ) = 1 ∧
    PV vk resetka (Icc (-2) 2 ×ˢ Icc 0 1.5) = 1.2 * (8 / 3) * 1 ∧ (1.2 * (8 / 3) * 1 : ℝ) = 3.2 ∧ (4 * 1.5 : ℝ) = 6 ∧ |(3.2 / 6 : ℝ) - 0.53| < 0.005 := by
  have a : ∫ y in (-2 : ℝ)..2, (1 - y ^ 2 / 4) = 4 - 4 / 3 := by rw [kvad 1 0 (-1 / 4) fun x => by ring]; norm_num
  refine ⟨a, by norm_num, globina, by norm_num, ?_, by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩
  rw [pv (g := fun q => (1.2 * (1 - q.1 ^ 2 / 4)) * √(q.2 / 1.5)) _ (fun q => (res_d q).1) (fun q => (res_d q).2) fun q => by simp [vk, resetka, kri, dot],
    dvoj (by norm_num) (by norm_num) (by fun_prop)]
  simp only [intervalIntegral.integral_const_mul, intervalIntegral.integral_mul_const]
  rw [a, globina]; norm_num

/-! ## Primer 3: tok v vodniku -/

/-- Jakost magnetnega polja v vodniku. -/
noncomputable def Hv (p : V) : V := (2 * (1 - (p.1 ^ 2 + p.2.1 ^ 2) / 8)) • (-p.2.1, p.1, 0)

/-- Primer 3, komponente, odvoda in gostota toka.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#vodnik-rotor
besedilo: »Komponenti sta $P = -2y + \frac{y(x^2 + y^2)}{4}$ in $Q = 2x - \frac{x(x^2 + y^2)}{4}$. Od $z$ nista odvisni in $R = 0$, zato ima rotor samo tretjo komponento. 2. $Q_x = 2 - \frac{3x^2 + y^2}{4}$ in $P_y = -2 + \frac{x^2 + 3y^2}{4}$. Torej je $J_z = Q_x - P_y = 4 - (x^2 + y^2)$ v $\mathrm{A/mm^2}$.« -/
theorem vodnik_rotor (x y z : ℝ) : Hv (x, y, z) = (-2 * y + y * (x ^ 2 + y ^ 2) / 4, 2 * x - x * (x ^ 2 + y ^ 2) / 4, 0) ∧
    HasDerivAt (fun t => 2 * t - t * (t ^ 2 + y ^ 2) / 4) (2 - (3 * x ^ 2 + y ^ 2) / 4) x ∧ HasDerivAt (fun t => -2 * t + t * (x ^ 2 + t ^ 2) / 4) (-2 + (x ^ 2 + 3 * y ^ 2) / 4) y ∧
    rot Hv (x, y, z) = (0, 0, 4 - (x ^ 2 + y ^ 2)) := by
  have h : ∀ x y z, Hv (x, y, z) = (-2 * y + y * (x ^ 2 + y ^ 2) / 4, 2 * x - x * (x ^ 2 + y ^ 2) / 4, 0) := fun x y z => by
    simp only [Hv, Prod.smul_mk, smul_eq_mul]; ext <;> simp <;> ring
  have a : HasDerivAt (fun t => 2 * t - t * (t ^ 2 + y ^ 2) / 4) (2 - (3 * x ^ 2 + y ^ 2) / 4) x := pol (-1 / 4) 0 (2 - y ^ 2 / 4) 0 (fun t => by ring) (by ring)
  have b : HasDerivAt (fun t => -2 * t + t * (x ^ 2 + t ^ 2) / 4) (-2 + (x ^ 2 + 3 * y ^ 2) / 4) y := pol (1 / 4) 0 (-2 + x ^ 2 / 4) 0 (fun t => by ring) (by ring)
  refine ⟨h x y z, a, b, ?_⟩
  rw [rot_r (P := fun x y => -2 * y + y * (x ^ 2 + y ^ 2) / 4) (Q := fun x y => 2 * x - x * (x ^ 2 + y ^ 2) / 4) h a b]
  ext <;> simp; ring

/-- Integral 4 − ρ² po krogu.
pomozno -/
theorem krog4 {R : ℝ} (hR : 0 ≤ R) : ∫ q in {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ R ^ 2}, (4 - (q.1 ^ 2 + q.2 ^ 2)) = 2 * π * ∫ ρ in (0 : ℝ)..R, (4 - ρ ^ 2) * ρ :=
  krog hR fun ρ α _ => by linear_combination -ρ ^ 2 * sin_sq_add_cos_sq α

/-- Primer 3, pretok gostote toka skozi ravnino z = x nad enotskim krogom.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#vodnik-stokes
besedilo: »Normala navzgor je $(-1, 0, 1)$ in je po pravilu desne roke usklajena s $C$. Zato je $\vec J \cdot (-1, 0, 1) = 4 - (x^2 + y^2)$.« -/
theorem vodnik_stokes : (∀ q, kri (ru (graf fun q => q.1) q) (rv (graf fun q => q.1) q) = (-1, 0, 1)) ∧ (∀ p, dot (rot Hv p) (-1, 0, 1) = 4 - (p.1 ^ 2 + p.2.1 ^ 2)) ∧
    PV (rot Hv) (graf fun q => q.1) {q | q.1 ^ 2 + q.2 ^ 2 ≤ 1 ^ 2} = 2 * π * ∫ ρ in (0 : ℝ)..1, (4 - ρ ^ 2) * ρ := by
  have n : ∀ q, kri (ru (graf fun q => q.1) q) (rv (graf fun q => q.1) q) = (-1, 0, 1) := fun q => by
    rw [(graf_n (a := 1) (b := 0) (hasDerivAt_id' _) (hasDerivAt_const _ _)).2.2]; simp
  have d : ∀ p, dot (rot Hv p) (-1, 0, 1) = 4 - (p.1 ^ 2 + p.2.1 ^ 2) := fun p => by rw [(vodnik_rotor p.1 p.2.1 p.2.2).2.2.2]; simp [dot]
  refine ⟨n, d, ?_⟩
  rw [← krog4 zero_le_one, PV]; simp only [n, d, graf]

/-- Primer 3, polarni integral in neposredni krivuljni integral se ujemata.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#vodnik-cirkulacija
besedilo: »$$\begin{aligned}\oint_C \vec H \cdot d\vec r &= \int_0^{2\pi}\!\int_0^1 (4 - \rho^2)\rho\,d\rho\,d\alpha \\ &= 2\pi\left(2 - \frac14\right) \\ &= \frac{7\pi}{2} \approx 11{,}0\,\mathrm{A}.\end{aligned}$$« -/
theorem vodnik_cirkulacija : KV Hv (fun t => (cos t, sin t, cos t)) 0 (2 * π) = PV (rot Hv) (graf fun q => q.1) {q | q.1 ^ 2 + q.2 ^ 2 ≤ 1 ^ 2} ∧
    PV (rot Hv) (graf fun q => q.1) {q | q.1 ^ 2 + q.2 ^ 2 ≤ 1 ^ 2} = ∫ _α in (0 : ℝ)..2 * π, ∫ ρ in (0 : ℝ)..1, (4 - ρ ^ 2) * ρ ∧
    ∫ _α in (0 : ℝ)..2 * π, ∫ ρ in (0 : ℝ)..1, (4 - ρ ^ 2) * ρ = 2 * π * (2 - 1 / 4) ∧ 2 * π * (2 - 1 / 4) = 7 * π / 2 ∧ |7 * π / 2 - 11.0| < 0.05 := by
  have i : ∫ ρ in (0 : ℝ)..1, (4 - ρ ^ 2) * ρ = 2 - 1 / 4 := by rw [kub 0 4 0 (-1) fun x => by ring]; norm_num
  have k : KV Hv (fun t => (cos t, sin t, cos t)) 0 (2 * π) = 7 / 4 * (2 * π) := by
    rw [kv (h := fun _ => 7 / 4) 0 (2 * π) (fun t => (hasDerivAt_cos t).prodMk ((hasDerivAt_sin t).prodMk (hasDerivAt_cos t))) fun t => by
      rw [(vodnik_rotor _ _ _).1]; simp only [dot]; have := sin_sq_add_cos_sq t
      rw [show cos t ^ 2 + sin t ^ 2 = 1 by linarith]; linear_combination 7 / 4 * this]
    simp; ring
  rw [vodnik_stokes.2.2, k, intervalIntegral.integral_const, i]
  refine ⟨by ring, by simp, by simp, by ring, meja (by linarith [pi_gt_d2]) (by linarith [pi_lt_d2])⟩

/-- Primer 3, neposredni račun po krivulji.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#vodnik-neposredno
besedilo: »Na $C$ je $\vec H = 2 \cdot \frac78(-\sin t, \cos t, 0)$ in $\vec H \cdot \dot{\vec r} = \frac74$. Integral je $\frac74 \cdot 2\pi = \frac{7\pi}{2}$, kot prej.« -/
theorem vodnik_neposredno : (∀ t, Hv (cos t, sin t, cos t) = (2 * (7 / 8) : ℝ) • (-sin t, cos t, 0) ∧ dot (Hv (cos t, sin t, cos t)) (deriv (fun t => (cos t, sin t, cos t)) t) = 7 / 4) ∧
    KV Hv (fun t => (cos t, sin t, cos t)) 0 (2 * π) = 7 / 4 * (2 * π) ∧ 7 / 4 * (2 * π) = 7 * π / 2 := by
  have h : ∀ t, Hv (cos t, sin t, cos t) = (2 * (7 / 8) : ℝ) • (-sin t, cos t, 0) := fun t => by
    rw [Hv]; dsimp only; rw [show cos t ^ 2 + sin t ^ 2 = 1 by linarith [sin_sq_add_cos_sq t]]; congr 1; norm_num
  refine ⟨fun t => ⟨h t, ?_⟩, ?_, by ring⟩
  · rw [h, ((hasDerivAt_cos t).prodMk ((hasDerivAt_sin t).prodMk (hasDerivAt_cos t))).deriv]
    simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; linear_combination 7 / 4 * sin_sq_add_cos_sq t
  · obtain ⟨a, b, c, d, -⟩ := vodnik_cirkulacija; rw [a, b, c]; ring

/-- Primer 3, celotni tok skozi prerez vodnika s polmerom 2.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#vodnik-tok
besedilo: »$$I = 2\pi\left(2 \cdot 4 - \frac{16}{4}\right) = 8\pi \approx 25{,}1\,\mathrm{A}.$$« -/
theorem vodnik_tok : PV (rot Hv) (graf fun _ => 0) {q | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2} = 2 * π * (2 * 4 - 16 / 4) ∧ 2 * π * (2 * 4 - 16 / 4) = 8 * π ∧ |8 * π - 25.1| < 0.05 := by
  refine ⟨?_, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩
  have n : ∀ q, kri (ru (graf fun _ => 0) q) (rv (graf fun _ => 0) q) = (0, 0, 1) := fun q => by
    rw [(graf_n (a := 0) (b := 0) (hasDerivAt_const _ _) (hasDerivAt_const _ _)).2.2]; simp
  have e : PV (rot Hv) (graf fun _ => 0) {q | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2} = ∫ q in {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2}, (4 - (q.1 ^ 2 + q.2 ^ 2)) := by
    simp only [PV, n, graf, (vodnik_rotor _ _ _).2.2.2, dot]; simp
  rw [e, krog4 (by norm_num), kub 0 4 0 (-1) fun x => by ring]; norm_num

/-! ## Primer 4: vroč valj -/

/-- Gostota toplotnega toka. -/
def qv (p : V) : V := (20 * p.1, 20 * p.2.1, 10 * p.2.2)

/-- Osnovna ploskev valja. -/
def osn : Set (ℝ × ℝ) := {q | q.1 ^ 2 + q.2 ^ 2 ≤ 0.10 ^ 2}

/-- Valj. -/
def valj : Set V := telo osn (fun _ => 0) fun _ => 0.20

/-- Plašč valja, r(α, z). -/
noncomputable def plasc (q : ℝ × ℝ) : V := (0.10 * cos q.1, 0.10 * sin q.1, q.2)

/-- Odvod linearne funkcije.
pomozno -/
theorem lin_o (c x : ℝ) : deriv (fun t => c * t) x = c := by simp

/-- Primer 4, divergenca.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#valj-div
besedilo: »$$\operatorname{div}\vec q = 20 + 20 + 10 = 50\,\mathrm{kW/m^3}.$$« -/
theorem valj_div (p : V) : div qv p = 20 + 20 + 10 ∧ (20 + 20 + 10 : ℝ) = 50 := by
  refine ⟨?_, by norm_num⟩
  simp only [div, dx, dy, dz, qv, lin_o]

/-- Integral konstante po osnovni ploskvi.
pomozno -/
theorem osn_i (c : ℝ) : ∫ _q in osn, c = c * (0.01 * π) := by
  rw [osn, krog (h := fun _ => c) (by norm_num) fun _ _ _ => rfl, kvad 0 c 0 fun x => by ring]; norm_num; ring

/-- Integral konstante po valju.
pomozno -/
theorem valj_i (c : ℝ) : ∫ _p in valj, c = c * (0.002 * π) := by
  rw [show valj = telo {q | q.1 ^ 2 + q.2 ^ 2 ≤ 0.10 ^ 2} (fun _ => 0) fun _ => 0.20 from rfl, troj (krog_k _) continuousOn_const continuousOn_const (fun _ _ => by norm_num) continuousOn_const]
  simp only [intervalIntegral.integral_const, smul_eq_mul]
  change ∫ _q in osn, _ = _
  rw [osn_i]; norm_num; ring

/-- Primer 4, prostornina in ves tok.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#valj-vse
besedilo: »$$\pi \cdot 0{,}10^2 \cdot 0{,}20 = 0{,}002\pi\,\mathrm{m^3},$$ zato je $$\Phi_{\mathrm{vse}} = 50 \cdot 0{,}002\pi = 0{,}1\pi\,\mathrm{kW} \approx 314\,\mathrm{W}.$$« -/
theorem valj_vse : ∫ _p in valj, (1 : ℝ) = π * 0.10 ^ 2 * 0.20 ∧ π * 0.10 ^ 2 * 0.20 = 0.002 * π ∧ ∫ p in valj, div qv p = 50 * (0.002 * π) ∧ 50 * (0.002 * π) = 0.1 * π ∧
    |0.1 * π * 1000 - 314| < 0.5 := by
  refine ⟨by rw [valj_i]; ring, by ring, ?_, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩
  simp only [(valj_div _).1]; rw [valj_i]; norm_num

/-- Primer 4, vse tri ploskve neposredno: spodaj nič, zgoraj 0,02π, plašč 0,08π, vsota je integral divergence.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#valj-ploskve
besedilo: »Zgoraj je gostota toka $10 \cdot 0{,}20 = 2\,\mathrm{kW/m^2}$, ploščina $0{,}01\pi\,\mathrm{m^2}$, pretok $0{,}02\pi\,\mathrm{kW} \approx 63\,\mathrm{W}$. Za plašč ostane $$\Phi_{\mathrm{pl}} = 0{,}1\pi - 0{,}02\pi = 0{,}08\pi\,\mathrm{kW} \approx 251\,\mathrm{W}.$$« -/
theorem valj_ploskve : PV qv (graf fun _ => 0) osn = 0 ∧ (10 * 0.20 : ℝ) = 2 ∧ ∫ _q in osn, (1 : ℝ) = 0.01 * π ∧ PV qv (graf fun _ => 0.20) osn = 0.02 * π ∧
    PV qv plasc (Icc 0 (2 * π) ×ˢ Icc 0 0.20) = 0.1 * π - 0.02 * π ∧ 0.1 * π - 0.02 * π = 0.08 * π ∧
    PV qv (graf fun _ => 0.20) osn - PV qv (graf fun _ => 0) osn + PV qv plasc (Icc 0 (2 * π) ×ˢ Icc 0 0.20) = ∫ p in valj, div qv p ∧ |0.02 * π * 1000 - 63| < 0.5 ∧
    |0.08 * π * 1000 - 251| < 0.5 := by
  have g : ∀ c : ℝ, PV qv (graf fun _ => c) osn = 10 * c * (0.01 * π) := fun c => by
    rw [← osn_i, PV]
    simp only [graf_c, graf, qv, dot]; simp
  have p : PV qv plasc (Icc 0 (2 * π) ×ˢ Icc 0 0.20) = 0.08 * π := by
    rw [pv (F := qv) (r := plasc) (U := fun q => (0.10 * -sin q.1, 0.10 * cos q.1, 0)) (W := fun _ => (0, 0, 1)) (g := fun _ => 0.2) _
      (fun q => ((hasDerivAt_cos q.1).const_mul _).prodMk (((hasDerivAt_sin q.1).const_mul _).prodMk (hasDerivAt_const _ _)))
      (fun q => (hasDerivAt_const q.2 (0.10 * cos q.1)).prodMk ((hasDerivAt_const q.2 (0.10 * sin q.1)).prodMk (hasDerivAt_id' q.2)))
      fun q => by simp only [qv, plasc, dot, kri]; linear_combination 0.2 * sin_sq_add_cos_sq q.1,
      dvoj (by positivity) (by norm_num) continuousOn_const]
    simp; ring
  refine ⟨by rw [g]; ring, by norm_num, by rw [osn_i]; ring, by rw [g]; ring, by rw [p]; ring, by ring, ?_, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]),
    meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩
  rw [valj_vse.2.2.1, g, g, p]; ring

/-- Primer 4, preizkus na plašču: normalna komponenta toka, ploščina plašča (ploskovni integral) in produkt.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#valj-preizkus
besedilo: »na plašču je $\vec q \cdot \vec n = 20 \cdot 0{,}10 = 2\,\mathrm{kW/m^2}$, njegova ploščina je $0{,}04\pi\,\mathrm{m^2}$, produkt je $0{,}08\pi\,\mathrm{kW}$.« -/
theorem valj_preizkus : (∀ q, dot (qv (plasc q)) (cos q.1, sin q.1, 0) = 20 * 0.10) ∧ (20 * 0.10 : ℝ) = 2 ∧
    PS (fun _ => 1) plasc (Icc 0 (2 * π) ×ˢ Icc 0 0.20) = 0.04 * π ∧ 2 * (0.04 * π) = 0.08 * π := by
  refine ⟨fun q => by simp only [qv, plasc, dot]; linear_combination 20 * 0.10 * sin_sq_add_cos_sq q.1, by norm_num, ?_, by ring⟩
  have hu : ∀ q, ru plasc q = (0.10 * -sin q.1, 0.10 * cos q.1, 0) := fun q =>
    (((hasDerivAt_cos q.1).const_mul (0.10 : ℝ)).prodMk (((hasDerivAt_sin q.1).const_mul (0.10 : ℝ)).prodMk (hasDerivAt_const _ q.2))).deriv
  have hv : ∀ q, rv plasc q = (0, 0, 1) := fun q =>
    ((hasDerivAt_const q.2 (0.10 * cos q.1)).prodMk ((hasDerivAt_const q.2 (0.10 * sin q.1)).prodMk (hasDerivAt_id' q.2))).deriv
  have hn : ∀ q, dol (kri (ru plasc q) (rv plasc q)) = 0.1 := fun q => by
    rw [hu, hv]
    exact dol_eq (by norm_num) (by simp only [kri]; linear_combination 0.01 * sin_sq_add_cos_sq q.1)
  simp only [PS, hn]
  rw [dvoj (by positivity) (by norm_num) continuousOn_const]
  simp; ring

/-! ## Naloga 1: podvodna kupola (c = ρg) -/

/-- Polje (0, 0, p) s tlakom p = c(10 − z). -/
def tl (c : ℝ) (p : V) : V := (0, 0, c * (10 - p.2.2))

/-- Odvod tlaka po z.
pomozno -/
theorem tl_d (c z : ℝ) : HasDerivAt (fun t => c * (10 - t)) (-c) z := (((hasDerivAt_id' z).const_sub 10).const_mul c).congr_deriv (by ring)

/-- Naloga 1 (a): divergenca, vodoravna odvoda in sila ρgV za telo med grafoma (sila je negativni pretok polja (0, 0, p)).
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#arhimed
besedilo: »Njegova divergenca je $p_z = -\rho g$. 2. Po Gaussu je $F_z = -\iiint_V (-\rho g)\,dV = \rho g V$. Vodoravni sta nič, ker je $p_x = p_y = 0$ (Arhimedov zakon).« -/
theorem arhimed (c : ℝ) {D : Set (ℝ × ℝ)} (hD : IsCompact D) {g₁ g₂ : ℝ × ℝ → ℝ} (h1 : ∀ q ∈ D, DifferentiableAt ℝ g₁ q) (h2 : ∀ q ∈ D, DifferentiableAt ℝ g₂ q)
    (h12 : ∀ q ∈ D, g₁ q ≤ g₂ q) : (∀ p, div (tl c) p = -c) ∧ (∀ p, dx (fun q => c * (10 - q.2.2)) p = 0 ∧ dy (fun q => c * (10 - q.2.2)) p = 0) ∧
    -(PV (tl c) (graf g₂) D - PV (tl c) (graf g₁) D) = -∫ _p in telo D g₁ g₂, -c ∧ -∫ _p in telo D g₁ g₂, -c = c * ∫ _p in telo D g₁ g₂, (1 : ℝ) := by
  refine ⟨fun p => by simp [div, dx, dy, dz, tl, (tl_d c _).deriv], fun p => ⟨by simp [dx], by simp [dy]⟩, ?_, ?_⟩
  · rw [(gauss_r hD h1 h2 h12 (R := fun p => c * (10 - p.2.2)) (Rz := fun _ => -c) (fun p _ => tl_d c _) continuousOn_const (by fun_prop)).1]; rfl
  · rw [integral_neg, neg_neg, ← integral_const_mul]; simp only [mul_one]

example := arhimed 1 (D := Icc 0 1 ×ˢ Icc 0 1) (g₁ := fun _ => 0) (g₂ := fun _ => 1) (isCompact_Icc.prod isCompact_Icc) (fun _ _ => by fun_prop) (fun _ _ => by fun_prop) fun _ _ => zero_le_one

/-- Krog s polmerom 2. -/
def kr2 : Set (ℝ × ℝ) := {q | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2}

/-- Kupola, r(ϑ, α). -/
noncomputable def kup (q : ℝ × ℝ) : V := (2 * (sin q.1 * cos q.2), 2 * (sin q.1 * sin q.2), 2 * cos q.1)

/-- Prostornina polkrogle s polmerom 2.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#polkrogla
besedilo: »dobimo polkroglo s prostornino $V = \frac23\pi \cdot 2^3 = \frac{16\pi}{3} = 16{,}76\,\mathrm{m^3}$.« -/
theorem polkrogla : ∫ _p in telo kr2 (fun _ => 0) (fun q => √(4 - (q.1 ^ 2 + q.2 ^ 2))), (1 : ℝ) = 2 / 3 * π * 2 ^ 3 ∧ 2 / 3 * π * 2 ^ 3 = 16 * π / 3 ∧ |16 * π / 3 - 16.76| < 0.005 := by
  refine ⟨?_, by ring, meja (by linarith [pi_gt_d6]) (by linarith [pi_lt_d4])⟩
  rw [show kr2 = {q | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2} from rfl, troj (krog_k 2) continuousOn_const (by fun_prop) (fun _ _ => sqrt_nonneg _) continuousOn_const]
  simp only [intervalIntegral.integral_const, smul_eq_mul, sub_zero, mul_one]
  rw [krog (h := fun ρ => √(4 - ρ ^ 2)) (by norm_num) fun ρ α _ => by congr 1; linear_combination -ρ ^ 2 * sin_sq_add_cos_sq α,
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (f := fun ρ => -(√(4 - ρ ^ 2) ^ 3) / 3) (by norm_num) (by fun_prop) (fun ρ hρ => ?_)
      ((by fun_prop : Continuous fun ρ : ℝ => √(4 - ρ ^ 2) * ρ).intervalIntegrable _ _)]
  · rw [show (4 - 2 ^ 2 : ℝ) = 0 by norm_num, show (4 - 0 ^ 2 : ℝ) = 2 ^ 2 by norm_num, sqrt_zero, sqrt_sq (by norm_num)]; ring
  · have p : 0 < 4 - ρ ^ 2 := by nlinarith [hρ.1, hρ.2]
    have s : √(4 - ρ ^ 2) ≠ 0 := (sqrt_pos.2 p).ne'
    refine ((((((hasDerivAt_pow 2 ρ).const_sub 4).sqrt p.ne').fun_pow 3).neg).div_const 3).congr_deriv ?_
    push_cast; field_simp

/-- Integral K.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kupola-k
besedilo: »Vrednost integrala je $K = 10 \cdot \frac12 - 2 \cdot \frac13 = \frac{13}{3}$, zato je $F_z = -\frac{104\pi}{3}\rho g$, enako kot v točki 5.« -/
theorem kupola_k (c : ℝ) : ∫ t in (0 : ℝ)..π / 2, (10 - 2 * cos t) * cos t * sin t = 10 * (1 / 2) - 2 * (1 / 3) ∧ (10 * (1 / 2) - 2 * (1 / 3) : ℝ) = 13 / 3 ∧
    -8 * π * c * (13 / 3) = -(104 * π / 3) * c := by
  refine ⟨?_, by norm_num, by ring⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => -5 * cos t ^ 2 + 2 / 3 * cos t ^ 3) (fun t _ => ?_) ((by fun_prop : Continuous _).intervalIntegrable _ _)]
  · simp; norm_num
  · exact ((((hasDerivAt_cos t).fun_pow 2).const_mul (-5)).add (((hasDerivAt_cos t).fun_pow 3).const_mul (2 / 3))).congr_deriv (by push_cast; ring)

/-- Naloga 1 (c): neposredni ploskovni integral po kupoli; normala r_ϑ × r_α = 4 sin ϑ · n kaže navzven.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kupola-neposredno
besedilo: »S kotom $\vartheta$ od navpičnice je $z = 2\cos\vartheta$, $n_z = \cos\vartheta$ in $dS = 4\sin\vartheta\,d\vartheta\,d\alpha$. Torej je $$F_z = -8\pi\rho g\,K,$$« -/
theorem kupola_neposredno (c : ℝ) : (∀ q, kri (ru kup q) (rv kup q) = (4 * sin q.1) • (sin q.1 * cos q.2, sin q.1 * sin q.2, cos q.1)) ∧
    (∀ q : ℝ × ℝ, dol (sin q.1 * cos q.2, sin q.1 * sin q.2, cos q.1) = 1) ∧
    -PV (tl c) kup (Icc 0 (π / 2) ×ˢ Icc 0 (2 * π)) = -8 * π * c * ∫ t in (0 : ℝ)..π / 2, (10 - 2 * cos t) * cos t * sin t := by
  have u : ∀ q : ℝ × ℝ, HasDerivAt (fun t => kup (t, q.2)) (2 * (cos q.1 * cos q.2), 2 * (cos q.1 * sin q.2), 2 * -sin q.1) q.1 := fun q =>
    (((hasDerivAt_sin q.1).mul_const (cos q.2)).const_mul 2).prodMk ((((hasDerivAt_sin q.1).mul_const (sin q.2)).const_mul 2).prodMk ((hasDerivAt_cos q.1).const_mul 2))
  have v : ∀ q : ℝ × ℝ, HasDerivAt (fun t => kup (q.1, t)) (2 * (sin q.1 * -sin q.2), 2 * (sin q.1 * cos q.2), 0) q.2 := fun q =>
    (((hasDerivAt_cos q.2).const_mul (sin q.1)).const_mul 2).prodMk ((((hasDerivAt_sin q.2).const_mul (sin q.1)).const_mul 2).prodMk (hasDerivAt_const q.2 (2 * cos q.1)))
  have n : ∀ q : ℝ × ℝ, kri (2 * (cos q.1 * cos q.2), 2 * (cos q.1 * sin q.2), 2 * -sin q.1) (2 * (sin q.1 * -sin q.2), 2 * (sin q.1 * cos q.2), 0) =
      (4 * sin q.1) • ((sin q.1 * cos q.2, sin q.1 * sin q.2, cos q.1) : V) := fun q => by
    simp only [kri, Prod.smul_mk, smul_eq_mul]
    refine Prod.ext (by dsimp only; ring) (Prod.ext (by dsimp only; ring) ?_)
    dsimp only; linear_combination 4 * sin q.1 * cos q.1 * sin_sq_add_cos_sq q.2
  refine ⟨fun q => by rw [ru, rv, (u q).deriv, (v q).deriv, n], fun q => dol_eq zero_le_one ?_, ?_⟩
  · dsimp only; linear_combination sin q.1 ^ 2 * sin_sq_add_cos_sq q.2 + sin_sq_add_cos_sq q.1
  · rw [pv (g := fun q => 4 * c * ((10 - 2 * cos q.1) * cos q.1 * sin q.1)) _ u v fun q => by rw [n]; simp only [tl, kup, dot, Prod.smul_mk, smul_eq_mul]; ring,
      dvoj (by positivity) (by positivity) (by fun_prop)]
    have e : ∀ t : ℝ, ∫ _α in (0 : ℝ)..2 * π, 4 * c * ((10 - 2 * cos t) * cos t * sin t) = 8 * π * c * ((10 - 2 * cos t) * cos t * sin t) := fun t => by
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    simp only [e]
    rw [intervalIntegral.integral_const_mul]; ring

/-- Naloga 1 (b): prispevek dna in navpična sila na kupolo.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kupola-sila
besedilo: »Od tega odštejemo prispevek spodnjega kroga (tlak na dnu krat ploščina), $\rho g \cdot 10 \cdot 4\pi = 40\pi\rho g$, ker tam vode ni. 5. Zato je $F_z = \rho g\left(\frac{16\pi}{3} - 40\pi\right) = -\frac{104\pi}{3}\rho g$.« -/
theorem kupola_sila (c : ℝ) : PV (tl c) (graf fun _ => 0) kr2 = c * 10 * (4 * π) ∧ c * 10 * (4 * π) = 40 * π * c ∧
    -PV (tl c) kup (Icc 0 (π / 2) ×ˢ Icc 0 (2 * π)) = c * (16 * π / 3 - 40 * π) ∧ c * (16 * π / 3 - 40 * π) = -(104 * π / 3) * c := by
  refine ⟨?_, by ring, ?_, by ring⟩
  · rw [tok_graf (D := kr2) (g := fun _ => 0) (krog_k 2).measurableSet (fun _ _ => by fun_prop) (tl c) fun _ => ⟨rfl, rfl⟩]
    simp only [tl]
    rw [show kr2 = {q | q.1 ^ 2 + q.2 ^ 2 ≤ 2 ^ 2} from rfl, krog (h := fun _ => c * 10) (by norm_num) fun _ _ _ => by simp, kvad 0 (c * 10) 0 fun x => by ring]; ring
  · rw [(kupola_neposredno c).2.2, (kupola_k c).1]; ring

/-- Naloga 1, številke.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kupola-stevilke
besedilo: »S številkami: $\rho g = 9810\,\mathrm{N/m^3}$ in $\frac{104\pi}{3} = 108{,}9\,\mathrm{m^3}$, zato je $F_z \approx -1{,}07 \cdot 10^6\,\mathrm{N}$.« -/
theorem kupola_stevilke : (1000 * 9.81 : ℝ) = 9810 ∧ |104 * π / 3 - 108.9| < 0.05 ∧ |-(104 * π / 3) * 9810 - -1.07 * 10 ^ 6| < 0.005 * 10 ^ 6 :=
  ⟨by norm_num, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), meja (by linarith [pi_lt_d4]) (by linarith [pi_gt_d4])⟩

/-! ## Naloga 2: ploščina parcele -/

/-- Naloga 2 (a): izbira polja P = −y/2, Q = x/2; za pravokotnik Greenova formula da ploščino.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#ploscina-polje
besedilo: »Vzamemo $P = -\frac{y}{2}$ in $Q = \frac{x}{2}$. Potem je $Q_x - P_y = \frac12 + \frac12 = 1$, dvojni integral pa je ploščina $S$.« -/
theorem ploscina_polje : (∀ q : ℝ × ℝ, deriv (fun t => t / 2) q.1 - deriv (fun t => -(t / 2)) q.2 = 1 / 2 + 1 / 2) ∧ (1 / 2 + 1 / 2 : ℝ) = 1 ∧
    (∀ D : Set (ℝ × ℝ), ∫ _q in D, (1 : ℝ) = volume.real D) ∧
    ∀ {a b c d : ℝ}, a ≤ b → c ≤ d → cirk (ravn (fun q => -(q.2 / 2)) fun q => q.1 / 2) a b c d = (b - a) * (d - c) := by
  have e : ∀ x : ℝ, HasDerivAt (fun t : ℝ => t / 2) (1 / 2) x := fun x => (hasDerivAt_id' x).div_const 2
  have e' : ∀ x : ℝ, HasDerivAt (fun t : ℝ => -(t / 2)) (-(1 / 2)) x := fun x => (e x).neg
  refine ⟨fun q => by rw [(e _).deriv, (e' _).deriv]; ring, by norm_num, fun D => by simp, fun {a b c d} hab hcd => ?_⟩
  rw [green (Qx := fun _ => 1 / 2) (Py := fun _ => -(1 / 2)) hab hcd (fun _ _ => e _) (fun _ _ => e' _) continuousOn_const continuousOn_const (by fun_prop) (by fun_prop),
    dvoj hab hcd continuousOn_const]
  simp; ring

example := ploscina_polje.2.2.2 (zero_le_one (α := ℝ)) (zero_le_one (α := ℝ))

/-- Naloga 2 (b): prispevek stranice od (x₁, y₁) do (x₂, y₂) in vsota po stranicah.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#stranica
besedilo: »Na njej je $x\,\Delta y - y\,\Delta x = x_i\,\Delta y - y_i\,\Delta x$, ker se člena s $t$ odštejeta. Ko vstavimo razliki koordinat, ostane $x_i y_{i+1} - x_{i+1} y_i$.« -/
theorem stranica (x₁ y₁ x₂ y₂ : ℝ) : (∀ t, (x₁ + t * (x₂ - x₁)) * (y₂ - y₁) - (y₁ + t * (y₂ - y₁)) * (x₂ - x₁) = x₁ * (y₂ - y₁) - y₁ * (x₂ - x₁)) ∧
    x₁ * (y₂ - y₁) - y₁ * (x₂ - x₁) = x₁ * y₂ - x₂ * y₁ ∧
    KV (ravn (fun q => -(q.2 / 2)) fun q => q.1 / 2) (fun t => (x₁ + t * (x₂ - x₁), y₁ + t * (y₂ - y₁), 0)) 0 1 = 1 / 2 * (x₁ * y₂ - x₂ * y₁) := by
  refine ⟨fun t => by ring, by ring, ?_⟩
  have d : ∀ a b t : ℝ, HasDerivAt (fun t => a + t * b) b t := fun a b t => by simpa using ((hasDerivAt_id' t).mul_const b).const_add a
  rw [kv (h := fun _ => 1 / 2 * (x₁ * y₂ - x₂ * y₁)) 0 1 (fun t => (d x₁ (x₂ - x₁) t).prodMk ((d y₁ (y₂ - y₁) t).prodMk (hasDerivAt_const t 0))) fun t => by simp only [ravn, dot]; ring]
  simp

/-- Naloga 2 (c), prispevki in vsota po petih stranicah.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#parcela
besedilo: »$40 \cdot 30 - 50 \cdot 0 = 1200$; $50 \cdot 45 - 20 \cdot 30 = 1650$; $20 \cdot 25 - (-5) \cdot 45 = 725$; $0$. 7. Vsota je $1200 + 1650 + 725 = 3575$, ploščina $S = \frac{3575}{2} = 1787{,}5\,\mathrm{m^2}$.« -/
theorem parcela (S : (ℝ × ℝ) → (ℝ × ℝ) → ℝ)
    (hS : S = fun A B => KV (ravn (fun q => -(q.2 / 2)) fun q => q.1 / 2) (fun t => (A.1 + t * (B.1 - A.1), A.2 + t * (B.2 - A.2), 0)) 0 1) :
    (0 * 0 - 40 * 0 : ℝ) = 0 ∧ (40 * 30 - 50 * 0 : ℝ) = 1200 ∧ (50 * 45 - 20 * 30 : ℝ) = 1650 ∧ (20 * 25 - (-5) * 45 : ℝ) = 725 ∧ (-5 * 0 - 0 * 25 : ℝ) = 0 ∧
    (1200 + 1650 + 725 : ℝ) = 3575 ∧ (3575 / 2 : ℝ) = 1787.5 ∧ S (0, 0) (40, 0) + S (40, 0) (50, 30) + S (50, 30) (20, 45) + S (20, 45) (-5, 25) + S (-5, 25) (0, 0) = 1787.5 := by
  subst hS
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [(stranica _ _ _ _).2.2]; norm_num

example := parcela _ rfl

/-! ## Naloga 3: naboj -/

/-- Polje točkastega naboja, k = e/(4πε₀). -/
noncomputable def En (k : ℝ) (p : V) : V := (k / dol p ^ 3) • p

/-- Sfera s polmerom a, r(ϑ, α). -/
noncomputable def sfera (a : ℝ) (q : ℝ × ℝ) : V := (a * (sin q.1 * cos q.2), a * (sin q.1 * sin q.2), a * cos q.1)

/-- Podatki o sferi.
pomozno -/
theorem sfera_d {a : ℝ} (ha : 0 < a) (q : ℝ × ℝ) : HasDerivAt (fun t => sfera a (t, q.2)) (a * (cos q.1 * cos q.2), a * (cos q.1 * sin q.2), a * -sin q.1) q.1 ∧
    HasDerivAt (fun t => sfera a (q.1, t)) (a * (sin q.1 * -sin q.2), a * (sin q.1 * cos q.2), 0) q.2 ∧
    kri (a * (cos q.1 * cos q.2), a * (cos q.1 * sin q.2), a * -sin q.1) (a * (sin q.1 * -sin q.2), a * (sin q.1 * cos q.2), 0) = (a * sin q.1) • sfera a q ∧ dol (sfera a q) = a ∧
    dot (sfera a q) (sfera a q) = a ^ 2 := by
  have e : dot (sfera a q) (sfera a q) = a ^ 2 := by
    simp only [dot, sfera]; linear_combination a ^ 2 * sin q.1 ^ 2 * sin_sq_add_cos_sq q.2 + a ^ 2 * sin_sq_add_cos_sq q.1
  refine ⟨(((hasDerivAt_sin q.1).mul_const (cos q.2)).const_mul a).prodMk ((((hasDerivAt_sin q.1).mul_const (sin q.2)).const_mul a).prodMk ((hasDerivAt_cos q.1).const_mul a)),
    (((hasDerivAt_cos q.2).const_mul (sin q.1)).const_mul a).prodMk ((((hasDerivAt_sin q.2).const_mul (sin q.1)).const_mul a).prodMk (hasDerivAt_const q.2 (a * cos q.1))), ?_, dol_eq ha.le ?_, e⟩
  · simp only [kri, sfera, Prod.smul_mk, smul_eq_mul]
    refine Prod.ext (by dsimp only; ring) (Prod.ext (by dsimp only; ring) ?_)
    dsimp only; linear_combination a ^ 2 * sin q.1 * cos q.1 * sin_sq_add_cos_sq q.2
  · rw [← e, dot]; ring

/-- Naloga 3 (a): normalna komponenta, površina in pretok skozi sfero s poljubnim polmerom.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#naboj-sfera
besedilo: »Na sferi je $\vec n = \frac{\vec r}{a}$, zato je $\vec E \cdot \vec n = \frac{e}{4\pi\varepsilon_0 a^2}$ stalen. Pomnožimo s površino $4\pi a^2$ in dobimo $\Phi = \frac{e}{\varepsilon_0}$, neodvisno od $a$.« -/
theorem naboj_sfera {a e ε : ℝ} (ha : 0 < a) (hε : 0 < ε) : (∀ q, dot (En (e / (4 * π * ε)) (sfera a q)) ((1 / a) • sfera a q) = e / (4 * π * ε * a ^ 2)) ∧
    PS (fun _ => 1) (sfera a) (Icc 0 π ×ˢ Icc 0 (2 * π)) = 4 * π * a ^ 2 ∧ PV (En (e / (4 * π * ε))) (sfera a) (Icc 0 π ×ˢ Icc 0 (2 * π)) = e / (4 * π * ε * a ^ 2) * (4 * π * a ^ 2) ∧
    e / (4 * π * ε * a ^ 2) * (4 * π * a ^ 2) = e / ε := by
  have hπ := pi_pos
  have k : ∀ (k c : ℝ) (q : ℝ × ℝ), dot (En k (sfera a q)) (c • sfera a q) = k / a * c := fun k c q => by
    obtain ⟨-, -, -, d, e⟩ := sfera_d ha q
    have : dot (En k (sfera a q)) (c • sfera a q) = k / a ^ 3 * c * dot (sfera a q) (sfera a q) := by
      rw [En, d]; simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    rw [this, e]; field_simp
  have s : ∫ t in (0 : ℝ)..π, sin t = 2 := by rw [integral_sin]; simp; norm_num
  refine ⟨fun q => by rw [k]; field_simp, ?_, ?_, by field_simp⟩
  · have e : PS (fun _ => 1) (sfera a) (Icc 0 π ×ˢ Icc 0 (2 * π)) = ∫ q in Icc 0 π ×ˢ Icc 0 (2 * π), a ^ 2 * sin q.1 := by
      refine setIntegral_congr_fun (measurableSet_Icc.prod measurableSet_Icc) fun q hq => ?_
      dsimp only
      rw [ru, rv, (sfera_d ha q).1.deriv, (sfera_d ha q).2.1.deriv, (sfera_d ha q).2.2.1, dol_smul, (sfera_d ha q).2.2.2.1,
        abs_of_nonneg (mul_nonneg ha.le (sin_nonneg_of_mem_Icc hq.1))]; ring
    rw [e, dvoj hπ.le (by positivity) (by fun_prop)]
    simp only [intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul, s]; ring
  · rw [pv (g := fun q => e / (4 * π * ε) * sin q.1) _ (fun q => (sfera_d ha q).1) (fun q => (sfera_d ha q).2.1) fun q => by rw [(sfera_d ha q).2.2.1, k]; field_simp,
      dvoj hπ.le (by positivity) (by fun_prop)]
    simp only [intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul, s]; field_simp; ring

example := naboj_sfera (a := 1) (e := 1) (ε := 1) one_pos one_pos

/-- Odvod t/(√(t² + s))³.
pomozno -/
theorem en_d (k s : ℝ) {x : ℝ} (h : 0 < x ^ 2 + s) : HasDerivAt (fun t => k / √(t ^ 2 + s) ^ 3 * t) (k * (x ^ 2 + s - 3 * x ^ 2) / √(x ^ 2 + s) ^ 5) x := by
  have p : 0 < √(x ^ 2 + s) := sqrt_pos.2 h
  have e : √(x ^ 2 + s) ^ 2 = x ^ 2 + s := sq_sqrt h.le
  refine (((hasDerivAt_const x k).fun_div ((((hasDerivAt_pow 2 x).add_const s).sqrt h.ne').fun_pow 3) (by positivity)).fun_mul (hasDerivAt_id' x)).congr_deriv ?_
  generalize √(x ^ 2 + s) = w at p e ⊢
  have hs : s = w ^ 2 - x ^ 2 := by linarith
  subst hs
  push_cast; field_simp; ring

/-- Naloga 3: zunaj izhodišča je div E = 0.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#naboj-div
besedilo: »V telesu med njima je polje razreda $C^1$ in $\operatorname{div}\vec E = 0$« -/
theorem naboj_div (k : ℝ) {p : V} (hp : p ≠ 0) : div (En k) p = 0 := by
  obtain ⟨x, y, z⟩ := p
  have h : 0 < x ^ 2 + y ^ 2 + z ^ 2 := by
    by_contra hc
    refine hp (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> simp <;> nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
  have a := en_d k (y ^ 2 + z ^ 2) (x := x) (by linarith)
  have b := en_d k (x ^ 2 + z ^ 2) (x := y) (by linarith)
  have c := en_d k (x ^ 2 + y ^ 2) (x := z) (by linarith)
  have a' : dx (fun q => (En k q).1) (x, y, z) = k * (x ^ 2 + (y ^ 2 + z ^ 2) - 3 * x ^ 2) / √(x ^ 2 + (y ^ 2 + z ^ 2)) ^ 5 := by
    refine Eq.trans ?_ a.deriv
    simp only [dx, En, dol, Prod.smul_mk, smul_eq_mul]; congr 1; ext t; rw [show t ^ 2 + y ^ 2 + z ^ 2 = t ^ 2 + (y ^ 2 + z ^ 2) by ring]
  have b' : dy (fun q => (En k q).2.1) (x, y, z) = k * (y ^ 2 + (x ^ 2 + z ^ 2) - 3 * y ^ 2) / √(y ^ 2 + (x ^ 2 + z ^ 2)) ^ 5 := by
    refine Eq.trans ?_ b.deriv
    simp only [dy, En, dol, Prod.smul_mk, smul_eq_mul]; congr 1; ext t; rw [show x ^ 2 + t ^ 2 + z ^ 2 = t ^ 2 + (x ^ 2 + z ^ 2) by ring]
  have c' : dz (fun q => (En k q).2.2) (x, y, z) = k * (z ^ 2 + (x ^ 2 + y ^ 2) - 3 * z ^ 2) / √(z ^ 2 + (x ^ 2 + y ^ 2)) ^ 5 := by
    refine Eq.trans ?_ c.deriv
    simp only [dz, En, dol, Prod.smul_mk, smul_eq_mul]; congr 1; ext t; rw [show x ^ 2 + y ^ 2 + t ^ 2 = t ^ 2 + (x ^ 2 + y ^ 2) by ring]
  rw [div, a', b', c', show y ^ 2 + (x ^ 2 + z ^ 2) = x ^ 2 + (y ^ 2 + z ^ 2) by ring, show z ^ 2 + (x ^ 2 + y ^ 2) = x ^ 2 + (y ^ 2 + z ^ 2) by ring]
  ring

example := naboj_div 1 (p := (1, 0, 0)) (fun h => by simpa using congrArg Prod.fst h)

/-- Naloga 3, številki.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#naboj-stevilo
besedilo: »$\Phi = \frac{5{,}0 \cdot 10^{-9}}{8{,}854 \cdot 10^{-12}} = 565\,\mathrm{Vm}$.« -/
theorem naboj_stevilo : |(5.0 * 10 ^ (-9 : ℤ) / (8.854 * 10 ^ (-12 : ℤ)) : ℝ) - 565| < 0.5 := by rw [abs_lt]; norm_num

/-- Naloga 3 (d): šest enakih pretokov z vsoto Φ.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#naboj-kocka
besedilo: »Šest ploskev ima zaradi simetrije enake pretoke, zato skozi eno teče $\frac{565}{6} = 94\,\mathrm{Vm}$.« -/
theorem naboj_kocka : (∀ (f : Fin 6 → ℝ) (Φ : ℝ), (∀ i j, f i = f j) → ∑ i, f i = Φ → ∀ i, f i = Φ / 6) ∧ |(565 / 6 : ℝ) - 94| < 0.5 ∧
    |(5.0 * 10 ^ (-9 : ℤ) / (8.854 * 10 ^ (-12 : ℤ)) / 6 : ℝ) - 94| < 0.5 := by
  refine ⟨fun f Φ h hs i => ?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩
  rw [Finset.sum_congr rfl fun j _ => h j i] at hs; simp at hs; linarith

example := naboj_kocka.1 (fun _ => 1) 6 (fun _ _ => rfl) (by simp)

/-! ## Bolj natančno: zanka okoli osi -/

/-- Polje polarnega kota. -/
noncomputable def kotno (p : V) : V := (-p.2.1 / (p.1 ^ 2 + p.2.1 ^ 2), p.1 / (p.1 ^ 2 + p.2.1 ^ 2), 0)

/-- N obhodov krožnice okoli osi: cirkulacija 2πN, čeprav je rotor zunaj osi nič; zato zunaj osi ni potenciala.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#ovoji
besedilo: »Po sklenjeni krivulji, ki osi $z$ ne seka, je zato cirkulacija celotna sprememba kota, $2\pi N$, kjer je $N$ **ovojno število**: kolikokrat krivulja obkroži os.« -/
theorem ovoji : (∀ p : V, p.1 ^ 2 + p.2.1 ^ 2 ≠ 0 → rot kotno p = 0) ∧ (∀ (R : ℝ) (N : ℕ), R ≠ 0 → KV kotno (fun t => (R * cos t, R * sin t, 0)) 0 (2 * π * N) = 2 * π * N) ∧
    ¬∃ φ, Potencial φ kotno {p | p.1 ^ 2 + p.2.1 ^ 2 ≠ 0} := by
  have k : ∀ (R : ℝ) (N : ℕ), R ≠ 0 → KV kotno (fun t => (R * cos t, R * sin t, 0)) 0 (2 * π * N) = 2 * π * N := fun R N hR => by
    rw [kv (h := fun _ => 1) 0 (2 * π * N) (lok_d R) fun t => ?_]
    · simp
    · have : (R * cos t) ^ 2 + (R * sin t) ^ 2 = R ^ 2 := by linear_combination R ^ 2 * sin_sq_add_cos_sq t
      simp only [kotno, dot, this]; field_simp; linear_combination sin_sq_add_cos_sq t
  refine ⟨fun p hp => ?_, k, fun ⟨φ, h⟩ => ?_⟩
  · have a : HasDerivAt (fun t => t / (t ^ 2 + p.2.1 ^ 2)) _ p.1 := (hasDerivAt_id' p.1).div ((hasDerivAt_pow 2 p.1).add_const (p.2.1 ^ 2)) hp
    have b : HasDerivAt (fun t => -t / (p.1 ^ 2 + t ^ 2)) _ p.2.1 := (hasDerivAt_id' p.2.1).fun_neg.div ((hasDerivAt_pow 2 p.2.1).const_add (p.1 ^ 2)) hp
    have := rot_r (F := kotno) (P := fun x y => -y / (x ^ 2 + y ^ 2)) (Q := fun x y => x / (x ^ 2 + y ^ 2)) (z := p.2.2) (fun _ _ _ => rfl) a b
    rw [show p = (p.1, p.2.1, p.2.2) from rfl, this]
    refine Prod.ext rfl (Prod.ext rfl ?_)
    dsimp only [Prod.snd_zero]; push_cast; field_simp; ring
  · have c : ContinuousOn kotno {p | p.1 ^ 2 + p.2.1 ^ 2 ≠ 0} := by
      unfold kotno
      exact ((by fun_prop : ContinuousOn (fun p : V => -p.2.1) _).div (by fun_prop) fun p hp => hp).prodMk
        (((by fun_prop : ContinuousOn (fun p : V => p.1) _).div (by fun_prop) fun p hp => hp).prodMk continuousOn_const)
    have := (potencial_dokaz h c (r := fun t => (1 * cos t, 1 * sin t, 0)) (by fun_prop) (by positivity : (0 : ℝ) ≤ 2 * π * (1 : ℕ)) fun t _ => by
      change (1 * cos t) ^ 2 + (1 * sin t) ^ 2 ≠ 0; rw [show (1 * cos t) ^ 2 + (1 * sin t) ^ 2 = 1 by linarith [sin_sq_add_cos_sq t]]; exact one_ne_zero).2
    rw [k 1 1 one_ne_zero] at this
    simp at this

example := ovoji.1 (1, 0, 0) (by norm_num)
example := ovoji.2.1 1 3 one_ne_zero

/-! ## Preveri se -/

/-- Preveri se: poti v olju; kvadrat ima poljubno lego.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kviz-olje
besedilo: »Po Greenu je delo dvakrat ploščina, s predznakom orientacije: $-2\pi \approx -6{,}28$; $2$; $2\pi \approx 6{,}28$; $8$. Lega središča ni pomembna, ker je rotor povsod $2$.« -/
theorem kviz_olje : (∀ x₀ y₀ : ℝ, KV olje (fun t => (x₀ + cos t, y₀ - sin t, 0)) 0 (2 * π) = -(2 * π) ∧ KV olje (fun t => (x₀ + cos t, y₀ + sin t, 0)) 0 (2 * π) = 2 * π) ∧
    (∀ a c s : ℝ, 0 ≤ s → cirk olje a (a + s) c (c + s) = 2 * s ^ 2) ∧ (2 * 1 ^ 2 : ℝ) = 2 ∧ (2 * 2 ^ 2 : ℝ) = 8 ∧ |2 * π - 6.28| < 0.005 ∧ -(2 * π) < 2 ∧ 2 < 2 * π ∧
    2 * π < 8 := by
  have p := pi_gt_d4
  have p' := pi_lt_d4
  refine ⟨fun x₀ y₀ => ⟨?_, ?_⟩, fun a c s hs => ?_, by norm_num, by norm_num, meja (by linarith) (by linarith), by linarith, by linarith, by linarith⟩
  · rw [kv (h := fun t => (-1 + y₀ * sin t) - x₀ * cos t) 0 (2 * π) (fun t => ((hasDerivAt_cos t).const_add x₀).prodMk (((hasDerivAt_sin t).const_sub y₀).prodMk (hasDerivAt_const t 0))) fun t => by
      simp only [olje, dot]; linear_combination -sin_sq_add_cos_sq t,
      intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
      intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _)]
    simp
  · rw [kv (h := fun t => (1 + y₀ * sin t) + x₀ * cos t) 0 (2 * π) (fun t => ((hasDerivAt_cos t).const_add x₀).prodMk (((hasDerivAt_sin t).const_add y₀).prodMk (hasDerivAt_const t 0))) fun t => by
      simp only [olje, dot]; linear_combination sin_sq_add_cos_sq t,
      intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
      intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _)]
    simp
  · have : cirk olje a (a + s) c (c + s) = cirk (ravn (fun q => -q.2) fun q => q.1) a (a + s) c (c + s) := rfl
    rw [this, cirk_eq]; simp; ring

example := kviz_olje.2.1 0 0 1 zero_le_one

/-- Preveri se: dron v stalnem vetru; delo je enako po vsaki poti s premikom (5, 2).
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kviz-dron
besedilo: »Stalna sila ima potencial $3x + 2y$, zato je delo odvisno le od premika $(5, 2)$: $3 \cdot 5 + 2 \cdot 2 = 19\,\mathrm{J}$.« -/
theorem kviz_dron : Potencial (fun p => 3 * p.1 + 2 * p.2.1) (fun _ => (3, 2, 0)) univ ∧ (3 * 5 + 2 * 2 : ℝ) = 19 ∧
    ∀ (A B : V) (w : ℝ), B - A = (5, 2, 0) → Pot (fun _ => (3, 2, 0)) univ A B w → w = 19 := by
  have h : Potencial (fun p => 3 * p.1 + 2 * p.2.1) (fun _ => (3, 2, 0)) univ := fun p _ => by
    have : (fun p : V => 3 * p.1 + 2 * p.2.1) = lin (3, 2, 0) := by ext p; rw [lin_dot]; simp [dot]
    rw [this]; exact ContinuousLinearMap.hasFDerivAt _
  refine ⟨h, by norm_num, fun A B w hAB hw => ?_⟩
  have a := congrArg Prod.fst hAB
  have b := congrArg (fun p : V => p.2.1) hAB
  simp only [Prod.fst_sub, Prod.snd_sub] at a b
  rw [potencial h continuousOn_const hw]; linarith

example := kviz_dron.2.2 0 (5, 2, 0) _ (sub_zero _) (pot_dal (fun h => by simpa using congrArg Prod.fst h) fun _ _ => mem_univ _)

/-- Gostota snovnega toka v reaktorju. -/
def jr (p : V) : V := (2 * p.1 + p.2.1, 3 * p.2.1 - p.2.2, p.2.2 + p.1 ^ 2)

/-- Preveri se: reaktor (kvader 1 × 2 × 3 s poljubnim ogliščem (a, b, c)); divergenca in pretok skozi vseh šest ploskev.
trditev: UNI-ULFS-LAVA/krivuljni-in-ploskovni-integrali#kviz-reaktor
besedilo: »$\operatorname{div}\vec j = 2 + 3 + 1 = 6$, prostornina je $6\,\mathrm{m^3}$, po Gaussu je pretok $6 \cdot 6 = 36\,\mathrm{mol/s}$.« -/
theorem kviz_reaktor (a b c : ℝ) : (∀ p, div jr p = 2 + 3 + 1) ∧ (2 + 3 + 1 : ℝ) = 6 ∧ (1 * 2 * 3 : ℝ) = 6 ∧ (6 * 6 : ℝ) = 36 ∧
    (∫ y in b..b + 2, ∫ z in c..c + 3, dot (jr (a + 1, y, z)) (1, 0, 0)) + (∫ y in b..b + 2, ∫ z in c..c + 3, dot (jr (a, y, z)) (-1, 0, 0)) +
    (∫ x in a..a + 1, ∫ z in c..c + 3, dot (jr (x, b + 2, z)) (0, 1, 0)) + (∫ x in a..a + 1, ∫ z in c..c + 3, dot (jr (x, b, z)) (0, -1, 0)) +
    (∫ x in a..a + 1, ∫ y in b..b + 2, dot (jr (x, y, c + 3)) (0, 0, 1)) + (∫ x in a..a + 1, ∫ y in b..b + 2, dot (jr (x, y, c)) (0, 0, -1)) = 36 := by
  refine ⟨fun p => ?_, by norm_num, by norm_num, by norm_num, ?_⟩
  · have x : HasDerivAt (fun t => 2 * t + p.2.1) 2 p.1 := pol 0 0 2 p.2.1 (fun t => by ring) (by ring)
    have y : HasDerivAt (fun t => 3 * t - p.2.2) 3 p.2.1 := pol 0 0 3 (-p.2.2) (fun t => by ring) (by ring)
    have z : HasDerivAt (fun t => t + p.1 ^ 2) 1 p.2.2 := pol 0 0 1 (p.1 ^ 2) (fun t => by ring) (by ring)
    simp only [div, dx, dy, dz, jr, x.deriv, y.deriv, z.deriv]
  · simp only [jr, dot]
    simp_rw [fun y => kvad (a := c) (b := c + 3) (2 * (a + 1) + y) 0 0 fun z => (by ring : (2 * (a + 1) + y) * 1 + (3 * y - z) * 0 + (z + (a + 1) ^ 2) * 0 = _),
      fun y => kvad (a := c) (b := c + 3) (-(2 * a + y)) 0 0 fun z => (by ring : (2 * a + y) * -1 + (3 * y - z) * 0 + (z + a ^ 2) * 0 = _),
      fun x => kvad (a := c) (b := c + 3) (3 * (b + 2)) (-1) 0 fun z => (by ring : (2 * x + (b + 2)) * 0 + (3 * (b + 2) - z) * 1 + (z + x ^ 2) * 0 = _),
      fun x => kvad (a := c) (b := c + 3) (-(3 * b)) 1 0 fun z => (by ring : (2 * x + b) * 0 + (3 * b - z) * -1 + (z + x ^ 2) * 0 = _),
      fun x => kvad (a := b) (b := b + 2) (c + 3 + x ^ 2) 0 0 fun y => (by ring : (2 * x + y) * 0 + (3 * y - (c + 3)) * 0 + (c + 3 + x ^ 2) * 1 = _),
      fun x => kvad (a := b) (b := b + 2) (-(c + x ^ 2)) 0 0 fun y => (by ring : (2 * x + y) * 0 + (3 * y - c) * 0 + (c + x ^ 2) * -1 = _)]
    rw [kvad (3 * (2 * (a + 1))) 3 0 fun y => by ring, kvad (-(3 * (2 * a))) (-3) 0 fun y => by ring, kvad (3 * (b + 2) * 3 - ((c + 3) ^ 2 - c ^ 2) / 2) 0 0 fun y => by ring,
      kvad (-(3 * b) * 3 + ((c + 3) ^ 2 - c ^ 2) / 2) 0 0 fun y => by ring, kvad (2 * (c + 3)) 0 2 fun y => by ring, kvad (-(2 * c)) 0 (-2) fun y => by ring]
    ring

end Evklid.Lekcije.UNI_ULFS_LAVA.KrivuljniInPloskovniIntegrali
