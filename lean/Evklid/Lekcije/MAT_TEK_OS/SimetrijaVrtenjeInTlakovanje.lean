/-
vir: content/lessons/MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje.md
sha256: 5690e2df519c8d46b6636acbcd5ec0d622714f8d321dcf6796a125f5cf08656c
Model: ravnina je ℂ; `vrti O α` je vrtenje okrog O za α (radiani, `st` pretvori stopinje), `zrcali O β` zrcaljenje čez premico skozi O
v smeri β. Lik se prekrije sam s sabo, ko je njegova slika enaka liku. Pravilni n-kotnik predstavljajo oglišča z = n-ti koreni enote,
ventilator tri lopatice z ravnim robom (z³ = 1) in zamaknjenimi konicami (z³ = 8i). Notranji kot pravilnega n-kotnika je x z
n·x = (n − 2)·180. Kosi iz 4 kvadratkov so povezane množice polj (y navzdol), poravnane v kot; kos so vsi njegovi zasuki. Domina
sta polji s skupno stranico, pokritje so paroma disjunktne domine, ki skupaj dajo mrežo; polje (x, y) je črno, ko je x + y sodo.
Ni v Leanu: poskus s kamero, simulacija, risbe, zgodbe; tabela osi za pravokotnik, romb in paralelogram ter diagonala pravokotnika;
da vsak trikotnik in štirikotnik tlakuje ravnino in da vzorec iz Primera 3 pokrije vso ravnino (dokazan je pogoj za kote v oglišču);
da trikotniki, kvadrati in šestkotniki ravnino res pokrijejo in da je noben drug pravilni n-kotnik sam ne (dokazano je le, da
notranji kot deli 360° natanko pri n = 3, 4, 6);
nasveti v »Pogostih napakah«.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.MAT_TEK_OS.SimetrijaVrtenjeInTlakovanje

open Finset Complex ComplexConjugate
open scoped Real

/-! ## Vrtenje in zrcaljenje: definicije in pomožne trditve -/

/-- Kot v stopinjah kot število radianov. -/
noncomputable def st (a : ℝ) : ℝ := a * π / 180

/-- Enotsko število v smeri α. -/
noncomputable def smer (α : ℝ) : ℂ := exp (α * I)

/-- Vrtenje okrog O za kot α (nasprotno smeri urinega kazalca). -/
noncomputable def vrti (O : ℂ) (α : ℝ) (P : ℂ) : ℂ := O + smer α * (P - O)

/-- Zrcaljenje čez premico skozi O v smeri β. -/
noncomputable def zrcali (O : ℂ) (β : ℝ) (P : ℂ) : ℂ := O + smer (2 * β) * conj (P - O)

/-- Lik K se pri preslikavi f prekrije sam s sabo. -/
def Prekrije (f : ℂ → ℂ) (K : Set ℂ) : Prop := f '' K = K

/-- Orientacija trojice: pozitivna, ko si A, B, C sledijo nasprotno smeri urinega kazalca (dvakratna predznačena ploščina). -/
noncomputable def orientacija (A B C : ℂ) : ℝ := (conj (B - A) * (C - A)).im

/-- Oglišča pravilnega n-kotnika s središčem 0. -/
def kotnik (n : ℕ) : Set ℂ := {z | z ^ n = 1}

/-- Pomožno: smer vsote je zmnožek smeri.
pomozno -/
theorem smer_add (α β : ℝ) : smer (α + β) = smer α * smer β := by
  unfold smer
  rw [← Complex.exp_add]; push_cast; ring_nf

/-- Pomožno: smer 0 je 1.
pomozno -/
theorem smer_zero : smer 0 = 1 := by simp [smer]

/-- Pomožno: smer ni 0.
pomozno -/
theorem smer_ne (α : ℝ) : smer α ≠ 0 := Complex.exp_ne_zero _

/-- Pomožno: smer ima dolžino 1.
pomozno -/
theorem norm_smer (α : ℝ) : ‖smer α‖ = 1 := Complex.norm_exp_ofReal_mul_I α

/-- Pomožno: konjugirana smer je nasprotna.
pomozno -/
theorem conj_smer (α : ℝ) : conj (smer α) = smer (-α) := by
  unfold smer
  rw [← Complex.exp_conj]; simp

/-- Pomožno: zmnožek smeri in njene konjugirane je 1.
pomozno -/
theorem smer_conj (α : ℝ) : conj (smer α) * smer α = 1 := by
  rw [conj_smer, ← smer_add, neg_add_cancel, smer_zero]

/-- Pomožno: smer dvojnega kota je kvadrat.
pomozno -/
theorem smer_dva (β : ℝ) : smer (2 * β) = smer β * smer β := by rw [two_mul, smer_add]

/-- Pomožno: smer π = −1, smer π/2 = i, smer 2π = 1.
pomozno -/
theorem smer_posebni : smer π = -1 ∧ smer (π / 2) = I ∧ smer (2 * π) = 1 := by
  refine ⟨by simp [smer], ?_, by simp [smer]⟩
  unfold smer
  push_cast
  exact Complex.exp_pi_div_two_mul_I

/-- Pomožno: usmerjeni kot med OP in OP' pri vrtenju je α.
pomozno -/
theorem kot_vrtenja {O P : ℂ} (h : P ≠ O) (α : ℝ) : ((arg ((vrti O α P - O) / (P - O)) : ℝ) : Real.Angle) = α := by
  have e : (vrti O α P - O) / (P - O) = smer α := by
    unfold vrti
    field_simp [sub_ne_zero.2 h]
    ring
  rw [e, smer, Complex.exp_mul_I]
  have := Complex.arg_cos_add_sin_mul_I_coe_angle (α : Real.Angle)
  simpa using this

/-- Pomožno: vrtenje ohranja razdalje in orientacijo.
pomozno -/
theorem vrti_skladnost (O A B C : ℂ) (α : ℝ) : dist (vrti O α A) (vrti O α B) = dist A B ∧
    orientacija (vrti O α A) (vrti O α B) (vrti O α C) = orientacija A B C := by
  constructor
  · rw [dist_eq_norm, dist_eq_norm, show vrti O α A - vrti O α B = smer α * (A - B) by unfold vrti; ring, norm_mul,
      norm_smer, one_mul]
  · unfold orientacija
    congr 1
    rw [show vrti O α B - vrti O α A = smer α * (B - A) by unfold vrti; ring,
      show vrti O α C - vrti O α A = smer α * (C - A) by unfold vrti; ring, map_mul]
    linear_combination (conj (B - A) * (C - A)) * smer_conj α

/-- Pomožno: zrcaljenje ohranja razdalje in obrne orientacijo.
pomozno -/
theorem zrcali_skladnost (O A B C : ℂ) (β : ℝ) : dist (zrcali O β A) (zrcali O β B) = dist A B ∧
    orientacija (zrcali O β A) (zrcali O β B) (zrcali O β C) = -orientacija A B C := by
  constructor
  · rw [dist_eq_norm, dist_eq_norm, show zrcali O β A - zrcali O β B = smer (2 * β) * conj (A - B) by
      unfold zrcali; simp only [map_sub]; ring, norm_mul, norm_smer, one_mul, Complex.norm_conj]
  · unfold orientacija
    rw [show zrcali O β B - zrcali O β A = smer (2 * β) * conj (B - A) by unfold zrcali; simp only [map_sub]; ring,
      show zrcali O β C - zrcali O β A = smer (2 * β) * conj (C - A) by unfold zrcali; simp only [map_sub]; ring,
      ← Complex.conj_im]
    congr 1
    simp only [map_mul, Complex.conj_conj]
    linear_combination ((B - A) * conj (C - A)) * smer_conj (2 * β)

/-- Pomožno: os je simetrala daljice PP'.
pomozno -/
theorem os_simetrala (O P : ℂ) (β : ℝ) : (∃ t : ℝ, (P + zrcali O β P) / 2 = O + t * smer β) ∧
    ((zrcali O β P - P) * conj (smer β)).re = 0 := by
  have hc := smer_conj β
  constructor
  · refine ⟨(conj (smer β) * (P - O)).re, ?_⟩
    have hre := Complex.add_conj (conj (smer β) * (P - O))
    simp only [map_mul, Complex.conj_conj, Complex.ofReal_mul, Complex.ofReal_ofNat] at hre
    unfold zrcali
    rw [smer_dva]
    linear_combination (smer β / 2) * hre - ((P - O) / 2) * hc
  · have e : (zrcali O β P - P) * conj (smer β) = smer β * conj (P - O) - conj (smer β * conj (P - O)) := by
      unfold zrcali
      rw [smer_dva]
      simp only [map_mul, Complex.conj_conj]
      linear_combination (smer β * conj (P - O)) * hc
    rw [e, Complex.sub_re, Complex.conj_re, sub_self]

/-- Pomožno: dvakratno zrcaljenje je vrtenje za dvojni kot.
pomozno -/
theorem dvakrat (O P : ℂ) (γ β : ℝ) : zrcali O (γ + β) (zrcali O γ P) = vrti O (2 * β) P := by
  unfold zrcali vrti
  rw [add_sub_cancel_left, map_mul, Complex.conj_conj, conj_smer, ← mul_assoc, ← smer_add]
  congr 3; ring

/-- Pomožno: lik z osema pod kotom β se prekrije pri zasuku za 2β.
pomozno -/
theorem dve_osi {O : ℂ} {γ β : ℝ} {K : Set ℂ} (h₁ : Prekrije (zrcali O γ) K) (h₂ : Prekrije (zrcali O (γ + β)) K) :
    Prekrije (vrti O (2 * β)) K := by
  unfold Prekrije at *
  have e : vrti O (2 * β) = zrcali O (γ + β) ∘ zrcali O γ := by ext P; exact (dvakrat O P γ β).symm
  rw [e, Set.image_comp, h₁, h₂]

/-- Pomožno: vrtenja, pri katerih se lik prekrije, so grupa.
pomozno -/
def zasuki (O : ℂ) (K : Set ℂ) : AddSubgroup ℝ where
  carrier := {α | Prekrije (vrti O α) K}
  add_mem' {a b} ha hb := by
    simp only [Set.mem_ofPred_eq, Prekrije] at *
    have e : vrti O (a + b) = vrti O a ∘ vrti O b := by
      ext P; simp only [vrti, Function.comp, smer_add]; ring
    rw [e, Set.image_comp, hb, ha]
  zero_mem' := by
    have e : vrti O 0 = id := by ext P; simp [vrti, smer_zero]
    simp [Prekrije, e]
  neg_mem' {a} ha := by
    simp only [Set.mem_ofPred_eq, Prekrije] at *
    have e : vrti O (-a) ∘ vrti O a = id := by
      ext P
      simp only [vrti, Function.comp, add_sub_cancel_left, id]
      rw [← mul_assoc, ← smer_add, neg_add_cancel, smer_zero]; ring
    conv_lhs => rw [← ha]
    rw [← Set.image_comp, e, Set.image_id]

/-- Pomožno: večkratnikov c > 0 na intervalu [0, n·c) je n.
pomozno -/
theorem st_veckratnikov {c : ℝ} (hc : 0 < c) (n : ℕ) :
    {α : ℝ | (0 ≤ α ∧ α < n * c) ∧ ∃ z : ℤ, α = z * c}.ncard = n := by
  have e : {α : ℝ | (0 ≤ α ∧ α < n * c) ∧ ∃ z : ℤ, α = z * c} = (fun j : ℕ => (j : ℝ) * c) '' (Set.Iio n) := by
    ext α
    constructor
    · rintro ⟨⟨h0, h1⟩, z, rfl⟩
      have hz : 0 ≤ z := by
        have : (0 : ℝ) ≤ z := nonneg_of_mul_nonneg_left h0 hc
        exact_mod_cast this
      lift z to ℕ using hz
      refine ⟨z, ?_, by push_cast; rfl⟩
      have := lt_of_mul_lt_mul_right h1 hc.le
      exact_mod_cast this
    · rintro ⟨j, hj, rfl⟩
      refine ⟨⟨by positivity, ?_⟩, j, by push_cast; rfl⟩
      have : (j : ℝ) < n := by exact_mod_cast hj
      exact mul_lt_mul_of_pos_right this hc
  rw [e, Set.ncard_image_of_injective]
  · rw [← Finset.coe_Iio, Set.ncard_coe_finset]; simp
  · intro a b h
    have := mul_right_cancel₀ hc.ne' h
    exact_mod_cast this

/-- Pomožno: če je v enem obratu natanko k ≥ 1 leg, je najmanjši pozitivni zasuk 2π/k.
pomozno -/
theorem najmanjsi_zasuk {O : ℂ} {K : Set ℂ} {k : ℕ} (hk : 0 < k)
    (h : {α : ℝ | (0 ≤ α ∧ α < 2 * π) ∧ Prekrije (vrti O α) K}.ncard = k) :
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti O α) K} (2 * π / k) := by
  have hpi := Real.pi_pos
  have hfin := Set.finite_of_ncard_pos (h ▸ hk)
  have h2 : (2 * π) ∈ zasuki O K := by
    have e : vrti O (2 * π) = id := by ext P; simp [vrti, smer_posebni.2.2]
    change Prekrije _ K
    simp [Prekrije, e]
  have hT : {α : ℝ | (0 < α ∧ α ≤ 2 * π) ∧ α ∈ zasuki O K}.Finite := by
    refine (hfin.union (Set.finite_singleton (2 * π))).subset ?_
    rintro α ⟨⟨h0, h1⟩, h3⟩
    rcases h1.lt_or_eq with h1 | h1
    · exact Or.inl ⟨⟨h0.le, h1⟩, h3⟩
    · exact Or.inr h1
  obtain ⟨a, ⟨⟨a0, a1⟩, a2⟩, amin⟩ := Set.exists_min_image _ id hT ⟨2 * π, ⟨by positivity, le_rfl⟩, h2⟩
  have hl : IsLeast {g : ℝ | g ∈ zasuki O K ∧ 0 < g} a := by
    refine ⟨⟨a2, a0⟩, fun b hb => ?_⟩
    rcases le_total b (2 * π) with h1 | h1
    · exact amin b ⟨⟨hb.2, h1⟩, hb.1⟩
    · exact a1.trans h1
  have hz := AddSubgroup.zmultiples_eq_of_isLeast_mem_and_pos hl
  have hmem : ∀ α : ℝ, Prekrije (vrti O α) K ↔ ∃ z : ℤ, α = z * a := by
    intro α
    change α ∈ zasuki O K ↔ _
    rw [← hz, AddSubgroup.mem_zmultiples_iff]
    simp only [zsmul_eq_mul, eq_comm]
  obtain ⟨m, hm⟩ := (hmem _).1 h2
  have hm0 : 0 < m := by
    have : (0 : ℝ) < m := by
      by_contra hc
      have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hc) a0.le
      linarith
    exact_mod_cast this
  lift m to ℕ using hm0.le
  have hm' : 2 * π = (m : ℝ) * a := by exact_mod_cast hm
  have hcard := st_veckratnikov a0 m
  rw [← hm'] at hcard
  simp only [hmem] at h
  have hkm : m = k := hcard.symm.trans h
  have ha : a = 2 * π / k := by
    rw [hm', hkm]
    field_simp
  rw [← ha]
  exact ⟨⟨a0, a2⟩, fun b hb => hl.2 ⟨hb.2, hb.1⟩⟩

/-- Pomožno: n-ta potenca smeri α je 1 natanko pri večkratnikih 2π/n.
pomozno -/
theorem smer_pow {n : ℕ} (hn : 0 < n) (α : ℝ) : smer α ^ n = 1 ↔ ∃ z : ℤ, α = z * (2 * π / n) := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  unfold smer
  rw [← Complex.exp_nat_mul, Complex.exp_eq_one_iff]
  refine exists_congr fun z => ?_
  have e : (n : ℂ) * (α * I) = z * (2 * π * I) ↔ (n : ℝ) * α = z * (2 * π) := by
    rw [show (n : ℂ) * (α * I) = (n * α) * I by ring, show (z : ℂ) * (2 * π * I) = (z * (2 * π)) * I by ring,
      mul_left_inj' I_ne_zero]
    exact_mod_cast Iff.rfl
  rw [e]
  constructor
  · intro h; field_simp; linarith
  · rintro rfl; field_simp

/-- Pomožno: množenje, ki množico in z obratom slika vase, jo prekrije.
pomozno -/
theorem prekrije_mul {K : Set ℂ} {u : ℂ} (hu : u ≠ 0) (h₁ : ∀ z ∈ K, u * z ∈ K) (h₂ : ∀ z ∈ K, u⁻¹ * z ∈ K) :
    (fun z => u * z) '' K = K := by
  ext w
  constructor
  · rintro ⟨z, hz, rfl⟩; exact h₁ z hz
  · intro hw; exact ⟨u⁻¹ * w, h₂ w hw, by simp [hu]⟩

/-- Pomožno: zasuki pravilnega n-kotnika.
pomozno -/
theorem kotnik_zasuk {n : ℕ} (hn : 0 < n) (α : ℝ) : Prekrije (vrti 0 α) (kotnik n) ↔ ∃ z : ℤ, α = z * (2 * π / n) := by
  rw [← smer_pow hn]
  have e : vrti 0 α = fun z => smer α * z := by ext z; simp [vrti]
  unfold Prekrije
  rw [e]
  constructor
  · intro h
    have : smer α * 1 ∈ kotnik n := h ▸ ⟨1, by simp [kotnik], rfl⟩
    simpa [kotnik] using this
  · intro h
    refine prekrije_mul (smer_ne α) (fun z hz => ?_) (fun z hz => ?_) <;>
      simp only [kotnik, Set.mem_ofPred_eq] at hz ⊢ <;> simp [mul_pow, h, hz]

/-- Pomožno: osi pravilnega n-kotnika skozi središče.
pomozno -/
theorem kotnik_os {n : ℕ} (hn : 0 < n) (β : ℝ) : Prekrije (zrcali 0 β) (kotnik n) ↔ ∃ z : ℤ, β = z * (π / n) := by
  have hs : smer (2 * β) ^ n = 1 ↔ ∃ z : ℤ, β = z * (π / n) := by
    rw [smer_pow hn]
    refine exists_congr fun z => ⟨fun h => ?_, fun h => ?_⟩
    · linear_combination h / 2
    · linear_combination 2 * h
  rw [← hs]
  constructor
  · intro h
    have : zrcali 0 β 1 ∈ kotnik n := by
      have h' : zrcali 0 β '' kotnik n = kotnik n := h
      exact h' ▸ ⟨1, by simp [kotnik], rfl⟩
    simpa [kotnik, zrcali] using this
  · intro h
    have hin : ∀ z ∈ kotnik n, zrcali 0 β z ∈ kotnik n := by
      intro z hz
      simp only [kotnik, Set.mem_ofPred_eq] at hz ⊢
      simp only [zrcali, sub_zero, zero_add, mul_pow, h, one_mul]
      rw [← map_pow, hz, map_one]
    unfold Prekrije
    ext w
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hin z hz
    · intro hw
      refine ⟨zrcali 0 β w, hin w hw, ?_⟩
      have := dvakrat 0 w β 0
      simpa [vrti, smer_zero] using this

/-- Pomožno: če se končna množica prekrije pri zasuku okrog 0 (množenje z ζ ≠ 1), gre vsaka njena os skozi 0.
pomozno -/
theorem os_skozi_sredisce {K : Set ℂ} (hf : K.Finite) (hne : K.Nonempty) {ζ : ℂ} (h0 : ζ ≠ 0) (h1 : ζ ≠ 1)
    (hr : (fun z => ζ * z) '' K = K) {O : ℂ} {β : ℝ} (h : Prekrije (zrcali O β) K) : zrcali O β = zrcali 0 β := by
  classical
  obtain ⟨F, rfl⟩ := hf.exists_finset_coe
  have hr' : F.image (fun z => ζ * z) = F := by exact_mod_cast hr
  have h' : F.image (zrcali O β) = F := by
    apply Finset.coe_injective
    rw [Finset.coe_image]; exact h
  have hS : ∑ z ∈ F, z = 0 := by
    have e : ∑ z ∈ F, z = ζ * ∑ z ∈ F, z := by
      conv_lhs => rw [← hr']
      rw [Finset.sum_image (fun a _ b _ hab => mul_left_cancel₀ h0 hab), Finset.mul_sum]
    have : (ζ - 1) * ∑ z ∈ F, z = 0 := by linear_combination -e
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 h1)
  have ez : ∀ z, zrcali O β z = zrcali O β 0 + smer (2 * β) * conj z := by
    intro z; unfold zrcali; simp only [map_sub, map_zero]; ring
  have hinj : Function.Injective (zrcali O β) := by
    intro a b hab
    rw [ez a, ez b] at hab
    exact (starRingEnd ℂ).injective (mul_left_cancel₀ (smer_ne _) (add_left_cancel hab))
  have hS2 : ∑ z ∈ F, z = #F * zrcali O β 0 := by
    conv_lhs => rw [← h']
    rw [Finset.sum_image (fun a _ b _ hab => hinj hab), Finset.sum_congr rfl fun z _ => ez z, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← map_sum, hS]
    simp
  have ha : zrcali O β 0 = 0 := by
    rw [hS] at hS2
    have hc : (#F : ℂ) ≠ 0 := by
      have : #F ≠ 0 := Finset.card_ne_zero.2 (by exact_mod_cast hne)
      exact_mod_cast this
    exact (mul_eq_zero.1 hS2.symm).resolve_left hc
  ext z
  rw [ez z, ha]; simp [zrcali]

/-- Pomožno: rešitve zⁿ = c so končna množica.
pomozno -/
theorem koncno {n : ℕ} (hn : 0 < n) (c : ℂ) : {z : ℂ | z ^ n = c}.Finite := by
  classical
  refine (Polynomial.nthRootsFinset n c).finite_toSet.subset fun z hz => ?_
  exact_mod_cast (Polynomial.mem_nthRootsFinset hn c).2 hz

/-- Pomožno: vsaka os pravilnega n-kotnika (n ≥ 2) gre skozi središče.
pomozno -/
theorem kotnik_os_sredisce {n : ℕ} (hn : 2 ≤ n) {O : ℂ} {β : ℝ} (h : Prekrije (zrcali O β) (kotnik n)) :
    zrcali O β = zrcali 0 β := by
  have h1 := Complex.isPrimitiveRoot_exp n (by omega)
  refine os_skozi_sredisce (koncno (by omega) 1) ⟨1, by simp⟩ (h1.ne_zero (by omega)) (h1.ne_one (by omega)) ?_ h
  refine prekrije_mul (h1.ne_zero (by omega)) (fun z hz => ?_) (fun z hz => ?_) <;>
    simp only [Set.mem_ofPred_eq] at hz ⊢ <;> simp [mul_pow, h1.pow_eq_one, hz]

/-- Pomožno: število osi in najmanjši zasuk pravilnega n-kotnika.
pomozno -/
theorem kotnik_simetrije {n : ℕ} (hn : 2 ≤ n) :
    {β : ℝ | (0 ≤ β ∧ β < π) ∧ Prekrije (zrcali 0 β) (kotnik n)}.ncard = n ∧
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) (kotnik n)} (st (360 / n)) := by
  have hpi := Real.pi_pos
  have h0 : 0 < n := by omega
  have hn' : (n : ℝ) ≠ 0 := by positivity
  constructor
  · simp only [kotnik_os h0]
    have := st_veckratnikov (c := π / n) (by positivity) n
    rwa [show (n : ℝ) * (π / n) = π by field_simp] at this
  · have := najmanjsi_zasuk (O := 0) (K := kotnik n) h0 (by
      simp only [kotnik_zasuk h0]
      have := st_veckratnikov (c := 2 * π / n) (by positivity) n
      rwa [show (n : ℝ) * (2 * π / n) = 2 * π by field_simp] at this)
    rwa [show st (360 / n) = 2 * π / n by unfold st; field_simp; ring]

/-! ## Razlaga: zrcaljenje in osi -/

/-- Razlaga 1: os (premica skozi O v smeri β) je pravokotna na PP' in gre skozi razpolovišče PP'; točke osi so negibne; razdalje se
ohranijo; orientacija trojice se obrne.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#zrcaljenje
besedilo: »daljica $PP'$ pravokotna na os in jo os razpolavlja (os je torej **simetrala** daljice $PP'$). Točka na osi ostane, kjer je. Lik se pri zrcaljenju ne skrči in ne raztegne: slika je **skladna** z likom. Spremeni pa se **orientacija**: če si oglišča $A$, $B$, $C$ sledijo v smeri urinega kazalca, si $A'$, $B'$, $C'$ sledijo v nasprotni smeri.« -/
theorem zrcaljenje (O P A B C : ℂ) (β t : ℝ) (h : orientacija A B C < 0) :
    ((zrcali O β P - P) * conj (smer β)).re = 0 ∧ (∃ s : ℝ, (P + zrcali O β P) / 2 = O + s * smer β) ∧
    zrcali O β (O + t * smer β) = O + t * smer β ∧ dist (zrcali O β A) (zrcali O β B) = dist A B ∧
    0 < orientacija (zrcali O β A) (zrcali O β B) (zrcali O β C) := by
  refine ⟨(os_simetrala O P β).2, (os_simetrala O P β).1, ?_, (zrcali_skladnost O A B C β).1, ?_⟩
  · unfold zrcali
    rw [smer_dva, add_sub_cancel_left, map_mul, Complex.conj_ofReal]
    linear_combination (t * smer β) * smer_conj β
  · rw [(zrcali_skladnost O A B C β).2]; linarith

example := zrcaljenje 0 1 0 I 1 0 1 (by norm_num [orientacija])

/-- Tabela: pravilni n-kotnik ima n osi (smeri β v [0, π) skozi središče; druge osi ni) in najmanjši zasuk 360°/n.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#tabela-n-kotnik
besedilo: »| pravilni $n$-kotnik | $n$ | $\dfrac{360^\circ}{n}$ |« -/
theorem tabela_n_kotnik {n : ℕ} (hn : 3 ≤ n) :
    {β : ℝ | (0 ≤ β ∧ β < π) ∧ Prekrije (zrcali 0 β) (kotnik n)}.ncard = n ∧
    (∀ (O : ℂ) (β : ℝ), Prekrije (zrcali O β) (kotnik n) → zrcali O β = zrcali 0 β) ∧
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) (kotnik n)} (st (360 / n)) :=
  ⟨(kotnik_simetrije (by omega)).1, fun _ _ h => kotnik_os_sredisce (by omega) h, (kotnik_simetrije (by omega)).2⟩

example := tabela_n_kotnik (n := 5) (by norm_num)

/-- Tabela: kvadrat (pravilni štirikotnik) ima 4 osi (vse skozi središče, druge osi ni) in najmanjši zasuk 90°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#tabela-kvadrat
besedilo: »| kvadrat | $4$ | $90^\circ$ |« -/
theorem tabela_kvadrat : {β : ℝ | (0 ≤ β ∧ β < π) ∧ Prekrije (zrcali 0 β) (kotnik 4)}.ncard = 4 ∧
    (∀ (O : ℂ) (β : ℝ), Prekrije (zrcali O β) (kotnik 4) → zrcali O β = zrcali 0 β) ∧
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) (kotnik 4)} (st 90) := by
  have h := kotnik_simetrije (n := 4) (by norm_num)
  refine ⟨h.1, fun _ _ h => kotnik_os_sredisce (by norm_num) h, ?_⟩
  have e : (360 / (4 : ℕ) : ℝ) = 90 := by norm_num
  rw [e] at h
  exact h.2

example := tabela_kvadrat.2.1 0 0 ((kotnik_os (by norm_num) 0).2 ⟨0, by simp⟩)

/-- Pomožno: krog s polmerom r se prekrije pri zrcaljenju čez premico skozi središče v smeri β.
pomozno -/
theorem krog_os (O : ℂ) (r β : ℝ) : Prekrije (zrcali O β) (Metric.closedBall O r) := by
  have hin : ∀ z ∈ Metric.closedBall O r, zrcali O β z ∈ Metric.closedBall O r := by
    intro z hz
    rw [Metric.mem_closedBall, dist_eq_norm] at hz ⊢
    simpa [zrcali, norm_smer, ← map_sub] using hz
  unfold Prekrije
  ext w
  constructor
  · rintro ⟨z, hz, rfl⟩; exact hin z hz
  · intro hw
    refine ⟨zrcali O β w, hin w hw, ?_⟩
    have := dvakrat O w β 0
    simpa [vrti, smer_zero] using this

/-- Razlaga 2: krog s polmerom r se prekrije pri zrcaljenju čez vsako premico skozi središče; smeri osi v [0, π) je neskončno.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#krog
besedilo: »Krog ima neskončno osi: vsaka premica skozi središče je os.« -/
theorem krog (O : ℂ) (r : ℝ) : (∀ β : ℝ, Prekrije (zrcali O β) (Metric.closedBall O r)) ∧
    {β : ℝ | (0 ≤ β ∧ β < π) ∧ Prekrije (zrcali O β) (Metric.closedBall O r)}.Infinite :=
  ⟨krog_os O r, (Set.Ico_infinite Real.pi_pos).mono fun β hβ => ⟨hβ, krog_os O r β⟩⟩

/-! ## Razlaga: vrtenje -/

/-- Razlaga 3: |OP'| = |OP|, usmerjeni kot POP' je α, O je negiben, razdalje in orientacija se ohranijo; pri 180° je O razpolovišče PP'.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#vrtenje
besedilo: »Vsaka točka $P$ se premakne po krožnici s središčem $O$, tako da je $|OP'| = |OP|$ in $\angle POP' = \alpha$. Središče ostane na mestu. Pri vrtenju je slika skladna z likom in **orientacija ostane enaka**. Vrtenje za $180^\circ$ se imenuje **središčna simetrija**: $O$ je takrat razpolovišče daljice $PP'$.« -/
theorem vrtenje {O P : ℂ} (h : P ≠ O) (A B C : ℂ) (α : ℝ) : dist O (vrti O α P) = dist O P ∧
    ((arg ((vrti O α P - O) / (P - O)) : ℝ) : Real.Angle) = α ∧ vrti O α O = O ∧
    dist (vrti O α A) (vrti O α B) = dist A B ∧
    orientacija (vrti O α A) (vrti O α B) (vrti O α C) = orientacija A B C ∧
    (P + vrti O (st 180) P) / 2 = O := by
  have h0 : vrti O α O = O := by simp [vrti]
  refine ⟨?_, kot_vrtenja h α, h0, (vrti_skladnost O A B C α).1, (vrti_skladnost O A B C α).2, ?_⟩
  · conv_lhs => rw [← h0]
    rw [h0]
    have := (vrti_skladnost O O P 0 α).1
    rwa [h0] at this
  · rw [show st 180 = π by unfold st; ring, vrti, smer_posebni.1]; ring

example := vrtenje (O := 0) (P := 1) one_ne_zero 0 1 I 1

/-- Razlaga 3, vrtilna simetrija: če se lik v polnem obratu prekrije natanko k-krat, je najmanjši kot 360°/k.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#vrtilna-simetrija
besedilo: »Najmanjši tak kot vedno deli $360^\circ$. Če se lik prekrije $k$-krat v enem polnem obratu, je najmanjši kot $\dfrac{360^\circ}{k}$.« -/
theorem vrtilna_simetrija {O : ℂ} {K : Set ℂ} {k : ℕ} (hk : 0 < k)
    (h : {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti O α) K}.ncard = k) :
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti O α) K} (st (360 / k)) ∧ k * st (360 / k) = st 360 := by
  have hk' : (k : ℝ) ≠ 0 := by positivity
  have e : st 360 = 2 * π := by unfold st; ring
  rw [e] at h ⊢
  have e' : st (360 / k) = 2 * π / k := by unfold st; field_simp; ring
  rw [e']
  exact ⟨najmanjsi_zasuk hk h, by field_simp⟩

/-- Pomožno: trikotnik se prekrije v treh legah (priča predpostavk).
pomozno -/
theorem trikotnik_lege : {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti 0 α) (kotnik 3)}.ncard = 3 := by
  have hpi := Real.pi_pos
  simp only [kotnik_zasuk (n := 3) (by norm_num)]
  have := st_veckratnikov (c := 2 * π / (3 : ℕ)) (by positivity) 3
  rwa [show ((3 : ℕ) : ℝ) * (2 * π / (3 : ℕ)) = st 360 by unfold st; push_cast; ring] at this

example := vrtilna_simetrija (O := 0) (K := kotnik 3) (k := 3) (by norm_num) trikotnik_lege

/-- Razlaga 4: zrcaljenji čez osi skozi O v smereh γ in γ + β sta skupaj vrtenje okrog O za 2β; orientacija je spet prvotna; lik z
osema pod kotom β se prekrije pri zasuku za 2β.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#dvakratno-zrcaljenje
besedilo: »Če se osi sekata pod kotom $\beta$, sta obe zrcaljenji skupaj **vrtenje za $2\beta$** okrog presečišča osi. Orientacija se je namreč obrnila dvakrat, torej je spet prvotna. Od tod sledi pravilo: če ima lik dve osi pod kotom $\beta$, ga smemo zasukati za $2\beta$.« -/
theorem dvakratno_zrcaljenje {O : ℂ} {γ β : ℝ} {K : Set ℂ} (h₁ : Prekrije (zrcali O γ) K)
    (h₂ : Prekrije (zrcali O (γ + β)) K) (A B C : ℂ) : (∀ P, zrcali O (γ + β) (zrcali O γ P) = vrti O (2 * β) P) ∧
    orientacija (zrcali O (γ + β) (zrcali O γ A)) (zrcali O (γ + β) (zrcali O γ B)) (zrcali O (γ + β) (zrcali O γ C)) =
      orientacija A B C ∧ Prekrije (vrti O (2 * β)) K := by
  refine ⟨fun P => dvakrat O P γ β, ?_, dve_osi h₁ h₂⟩
  rw [(zrcali_skladnost _ _ _ _ _).2, (zrcali_skladnost _ _ _ _ _).2, neg_neg]

example := dvakratno_zrcaljenje (krog_os 0 1 0) (krog_os 0 1 (0 + 1)) 0 1 I

/-- Kvadrat s stranicama, vzporednima osema (poln lik). -/
def kvadrat : Set ℂ := {z | |z.re| ≤ 1 ∧ |z.im| ≤ 1}

/-- Razlaga (premisli): kvadrat ima os v smeri 0° (simetrala stranice) in 45° (diagonala skozi oglišče 1 + i), oklepata 45°; zato se
prekrije pri zasuku za 2 · 45° = 90°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kvadrat-osi
besedilo: »Lik se sme zasukati za $2 \cdot 45^\circ = 90^\circ$. Primer je kvadrat: diagonala in srednjica (simetrala stranice) oklepata kot $45^\circ$, kvadrat pa se prekrije pri zasuku za $90^\circ$.« -/
theorem kvadrat_osi : (2 * 45 : ℝ) = 90 ∧ Prekrije (zrcali 0 0) kvadrat ∧ Prekrije (zrcali 0 (0 + st 45)) kvadrat ∧
    zrcali 0 (st 45) (1 + I) = 1 + I ∧ Prekrije (vrti 0 (st 90)) kvadrat := by
  have e2 : smer (2 * st 45) = I := by
    rw [show 2 * st 45 = π / 2 by unfold st; ring]; exact smer_posebni.2.1
  have h1 : Prekrije (zrcali 0 0) kvadrat := by
    have hin : ∀ z ∈ kvadrat, zrcali 0 0 z ∈ kvadrat := by
      rintro z ⟨a, b⟩
      constructor <;> simpa [zrcali, smer_zero] using (by assumption)
    unfold Prekrije
    ext w
    exact ⟨by rintro ⟨z, hz, rfl⟩; exact hin z hz,
      fun hw => ⟨zrcali 0 0 w, hin w hw, by simp [zrcali, smer_zero]⟩⟩
  have h2 : Prekrije (zrcali 0 (0 + st 45)) kvadrat := by
    have hin : ∀ z ∈ kvadrat, zrcali 0 (0 + st 45) z ∈ kvadrat := by
      rintro z ⟨a, b⟩
      rw [zero_add]
      constructor <;> simp [zrcali, e2] <;> assumption
    unfold Prekrije
    ext w
    refine ⟨by rintro ⟨z, hz, rfl⟩; exact hin z hz, fun hw => ⟨_, hin w hw, ?_⟩⟩
    have := dvakrat 0 w (0 + st 45) 0
    simpa [vrti, smer_zero] using this
  refine ⟨by norm_num, h1, h2, ?_, ?_⟩
  · simp only [zrcali, e2, sub_zero, zero_add, map_add, map_one, Complex.conj_I]
    linear_combination -Complex.I_mul_I
  · have := dve_osi h1 h2
    rwa [show 2 * st 45 = st 90 by unfold st; ring] at this

/-! ## Razlaga: tlakovanje -/

/-- Razlaga 5: notranji kot x pravilnega n-kotnika (n enakih kotov z vsoto (n − 2) · 180) je (n − 2) · 180/n; v oglišču se sami taki
liki zložijo v 360° natanko pri n = 3, 4, 6; tam gre 6 · 60, 4 · 90, 3 · 120.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#koti-v-ogliscu
besedilo: »trikotniki ($6 \cdot 60^\circ$), kvadrati ($4 \cdot 90^\circ$) in šestkotniki ($3 \cdot 120^\circ$).« -/
theorem koti_v_ogliscu {n : ℕ} (hn : 3 ≤ n) (x : ℚ) : (n * x = (n - 2) * 180 ↔ x = (n - 2) * 180 / n) ∧
    ((∃ k : ℕ, k * (((n : ℚ) - 2) * 180 / n) = 360) ↔ n = 3 ∨ n = 4 ∨ n = 6) ∧
    (6 * 60 : ℚ) = 360 ∧ (4 * 90 : ℚ) = 360 ∧ (3 * 120 : ℚ) = 360 ∧
    ((3 : ℚ) - 2) * 180 / 3 = 60 ∧ ((4 : ℚ) - 2) * 180 / 4 = 90 ∧ ((6 : ℚ) - 2) * 180 / 6 = 120 := by
  have h0 : (n : ℚ) ≠ 0 := by positivity
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [eq_div_iff h0, mul_comm]
  · constructor
    · rintro ⟨k, hk⟩
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
      field_simp at hk
      push_cast at hk
      have h : k * m = 2 * (m + 2) := by
        have : (k : ℚ) * m = 2 * (m + 2) := by linarith
        exact_mod_cast this
      have hm : m ∣ 4 := by
        have h1 : m ∣ 2 * (m + 2) := ⟨k, by rw [← h, mul_comm]⟩
        have h2 : 2 * (m + 2) = m * 2 + 4 := by ring
        rw [h2] at h1
        exact (Nat.dvd_add_right (dvd_mul_right m 2)).1 h1
      have := Nat.le_of_dvd (by norm_num) hm
      interval_cases m <;> omega
    · rintro (rfl | rfl | rfl)
      · exact ⟨6, by norm_num⟩
      · exact ⟨4, by norm_num⟩
      · exact ⟨3, by norm_num⟩

example := koti_v_ogliscu (n := 5) (by norm_num) 108

/-- Razlaga 5: petkotnik ima kot 108°, ki ne deli 360°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#petkotnik
besedilo: »Pravilni petkotnik ima kot $108^\circ$, kar ne deli $360^\circ$.« -/
theorem petkotnik (x : ℚ) : (5 * x = (5 - 2) * 180 ↔ x = 108) ∧ ¬ 108 ∣ 360 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Razlaga 5 (preizkus): trije petkotniki dajo 324°, vrzel je 36° (četrti ne gre).
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#trije-petkotniki
besedilo: »Ne, saj $3 \cdot 108^\circ = 324^\circ$ pusti vrzel $36^\circ$.« -/
theorem trije_petkotniki : 3 * 108 = 324 ∧ 360 - 324 = 36 ∧ 0 < 36 ∧ 36 < 108 := by norm_num

/-! ## Primer 1: ventilator -/

/-- Ikona: tri lopatice, vsaka z robom (z³ = 1) in konico, zamaknjeno vedno v isto smer (z³ = 8i). -/
def ikona : Set ℂ := {z | z ^ 3 = 1} ∪ {z | z ^ 3 = 8 * I}

/-- Pomožno: smer (norme 1), ki je v ikoni, je kubični koren enote.
pomozno -/
theorem smer_v_ikoni {α : ℝ} (h : smer α ∈ ikona) : smer α ^ 3 = 1 := by
  rcases h with h | h
  · exact h
  · exfalso
    have h' : smer α ^ 3 = 8 * I := h
    have := congrArg norm h'
    rw [norm_pow, norm_smer] at this
    norm_num at this

/-- Pomožno: ikona se prekrije natanko pri večkratnikih 120°.
pomozno -/
theorem ikona_zasuk (α : ℝ) : Prekrije (vrti 0 α) ikona ↔ ∃ z : ℤ, α = z * (2 * π / (3 : ℕ)) := by
  rw [← smer_pow (n := 3) (by norm_num)]
  have e : vrti 0 α = fun z => smer α * z := by ext z; simp [vrti]
  unfold Prekrije
  rw [e]
  constructor
  · intro h
    refine smer_v_ikoni ?_
    have : smer α * 1 ∈ ikona := h ▸ ⟨1, Or.inl (by simp), rfl⟩
    simpa using this
  · intro h
    refine prekrije_mul (smer_ne α) (fun z hz => ?_) (fun z hz => ?_) <;>
      simp only [ikona, Set.mem_union, Set.mem_ofPred_eq] at hz ⊢ <;> simpa [mul_pow, h] using hz

/-- Pomožno: leg ikone v enem obratu je 3.
pomozno -/
theorem ikona_lege : {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti 0 α) ikona}.ncard = 3 := by
  have hpi := Real.pi_pos
  simp only [ikona_zasuk]
  have := st_veckratnikov (c := 2 * π / (3 : ℕ)) (by positivity) 3
  rwa [show ((3 : ℕ) : ℝ) * (2 * π / (3 : ℕ)) = st 360 by unfold st; push_cast; ring] at this

/-- Pomožno: ikona nima osi (nobena premica v ravnini).
pomozno -/
theorem ikona_brez_osi (O : ℂ) (β : ℝ) : ¬ Prekrije (zrcali O β) ikona := by
  intro h
  have hr : Prekrije (vrti 0 (2 * π / (3 : ℕ))) ikona := (ikona_zasuk _).2 ⟨1, by push_cast; ring⟩
  have e : vrti 0 (2 * π / (3 : ℕ)) = fun z => smer (2 * π / (3 : ℕ)) * z := by ext z; simp [vrti]
  have hne : smer (2 * π / (3 : ℕ)) ≠ 1 := by
    have := (Complex.isPrimitiveRoot_exp 3 (by norm_num)).ne_one (by norm_num)
    intro hs
    apply this
    rw [← hs, smer]
    push_cast
    congr 1
    ring
  unfold Prekrije at hr
  rw [e] at hr
  have ho := os_skozi_sredisce ((koncno (by norm_num) 1).union (koncno (by norm_num) (8 * I))) ⟨1, Or.inl (by simp)⟩
    (smer_ne _) hne hr h
  rw [ho] at h
  have hin : ∀ z ∈ ikona, zrcali 0 β z ∈ ikona := fun z hz => by
    have h' : zrcali 0 β '' ikona = ikona := h
    exact h' ▸ ⟨z, hz, rfl⟩
  have h1 : smer (2 * β) ^ 3 = 1 := smer_v_ikoni (by simpa [zrcali] using hin 1 (Or.inl (by simp)))
  have hI : I ^ 3 = -I := Complex.I_pow_three
  have h2 := hin (-2 * I) (Or.inr (by
    change (-2 * I) ^ 3 = 8 * I
    rw [mul_pow, hI]; ring))
  have h3 : zrcali 0 β (-2 * I) ^ 3 = -8 * I := by
    simp only [zrcali, sub_zero, zero_add, map_mul, map_neg, Complex.conj_I, mul_pow, h1, one_mul]
    simp only [map_ofNat]
    linear_combination 8 * hI
  rcases h2 with h2 | h2
  · have h4 : zrcali 0 β (-2 * I) ^ 3 = 1 := h2
    rw [h3] at h4
    have := congrArg Complex.re h4
    norm_num at this
  · have h4 : zrcali 0 β (-2 * I) ^ 3 = 8 * I := h2
    rw [h3] at h4
    have := congrArg Complex.im h4
    norm_num at this

/-- Primer 1 (formula): splošno za lik s k legami je α = 360°/k; zrcaljenje obrne orientacijo.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-1-formula
besedilo: »$\alpha = \dfrac{360^\circ}{k}$, kjer je $k$ število leg, v katerih se ikona prekrije sama s sabo; zrcaljenje obrne orientacijo.« -/
theorem primer1_formula {K : Set ℂ} {k : ℕ} (hk : 0 < k)
    (h : {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti 0 α) K}.ncard = k) :
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) K} (st (360 / k)) ∧
    ∀ (O A B C : ℂ) (β : ℝ), orientacija (zrcali O β A) (zrcali O β B) (zrcali O β C) = -orientacija A B C :=
  ⟨(vrtilna_simetrija hk h).1, fun O A B C β => (zrcali_skladnost O A B C β).2⟩

example := primer1_formula (K := ikona) (k := 3) (by norm_num) ikona_lege

/-- Primer 1, korak 1: zasuk za 120° (lopatica na mesto naslednje) ikono prekrije; leg v enem obratu je 3.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#tri-lege
besedilo: »Ko ikono zasučemo tako, da pride vsaka lopatica na mesto naslednje, je videti enako. Takih leg je v enem obratu $k = 3$.« -/
theorem tri_lege : Prekrije (vrti 0 (st 120)) ikona ∧
    {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti 0 α) ikona}.ncard = 3 :=
  ⟨(ikona_zasuk _).2 ⟨1, by unfold st; push_cast; ring⟩, ikona_lege⟩

/-- Primer 1, korak 2: 360 : 3 = 120 je najmanjši pozitivni zasuk.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#sto-dvajset
besedilo: »Zato $\alpha = 360^\circ : 3 = 120^\circ$.« -/
theorem sto_dvajset : (360 / 3 : ℝ) = 120 ∧ IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) ikona} (st (360 / 3)) :=
  ⟨by norm_num, by simpa using (vrtilna_simetrija (O := 0) (k := 3) (by norm_num) ikona_lege).1⟩

/-- Primer 1, korak 3: pri nobeni premici se zrcalna slika ikone ne prekrije z ikono.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#brez-osi
besedilo: »Slika se z ikono ne prekrije pri nobeni osi.« -/
theorem brez_osi : ∀ (O : ℂ) (β : ℝ), zrcali O β '' ikona ≠ ikona := ikona_brez_osi

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-1
besedilo: »Odgovor: ikono moramo zasukati za $120^\circ$, osi simetrije pa nima.« -/
theorem primer1 : IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) ikona} (st 120) ∧
    ¬ ∃ (O : ℂ) (β : ℝ), Prekrije (zrcali O β) ikona := by
  refine ⟨?_, fun ⟨O, β, h⟩ => ikona_brez_osi O β h⟩
  have := sto_dvajset.2
  rwa [sto_dvajset.1] at this

/-! ## Primer 2: kosi v igri -/

/-- Lik iz kvadratkov, poravnan v levi zgornji kot (koordinate so največ 3). -/
def poravnaj (s : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) :=
  s.image fun p => (p.1 - (3 - s.sup fun q => 3 - q.1), p.2 - (3 - s.sup fun q => 3 - q.2))

/-- Zasuk za četrt obrata. -/
def zavrti (s : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := poravnaj (s.image fun p => (3 - p.2, p.1))

/-- Zrcalna slika čez navpično os. -/
def prezrcali (s : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := poravnaj (s.image fun p => (3 - p.1, p.2))

/-- Kvadratka se stikata s celo stranico. -/
def Sosednja (p q : ℕ × ℕ) : Prop :=
  (p.1 = q.1 ∧ (p.2 + 1 = q.2 ∨ q.2 + 1 = p.2)) ∨ (p.2 = q.2 ∧ (p.1 + 1 = q.1 ∨ q.1 + 1 = p.1))

instance (p q : ℕ × ℕ) : Decidable (Sosednja p q) := by unfold Sosednja; infer_instance

/-- Lik je povezan: vsak pravi neprazni del se s celo stranico stika s preostankom. -/
def Povezan (s : Finset (ℕ × ℕ)) : Prop :=
  ∀ t ∈ s.powerset, t.Nonempty → t ≠ s → ∃ p ∈ t, ∃ q ∈ s \ t, Sosednja p q

instance (s : Finset (ℕ × ℕ)) : Decidable (Povezan s) := by unfold Povezan; infer_instance

/-- Vse lege likov iz 4 povezanih kvadratkov (do vzporednega premika). -/
def lege : Finset (Finset (ℕ × ℕ)) :=
  (powersetCard 4 (range 4 ×ˢ range 4)).filter fun s => poravnaj s = s ∧ Povezan s

/-- Kos v igri: lik z vsemi zasuki. -/
def kos (s : Finset (ℕ × ℕ)) : Finset (Finset (ℕ × ℕ)) :=
  {s, zavrti s, zavrti (zavrti s), zavrti (zavrti (zavrti s))}

/-- Najdaljša vrsta kvadratkov (vodoravno ali navpično). -/
def vrsta (s : Finset (ℕ × ℕ)) : ℕ :=
  (range 4).sup fun i => max #(s.filter fun p => p.1 = i) #(s.filter fun p => p.2 = i)

/-- Palica. -/
def likI : Finset (ℕ × ℕ) := {(0, 0), (1, 0), (2, 0), (3, 0)}
/-- Vrsta treh, četrti pod krajnim. -/
def likL : Finset (ℕ × ℕ) := {(0, 0), (1, 0), (2, 0), (0, 1)}
/-- Vrsta treh, četrti pod srednjim. -/
def likT : Finset (ℕ × ℕ) := {(0, 0), (1, 0), (2, 0), (1, 1)}
/-- Kvadrat. -/
def likO : Finset (ℕ × ℕ) := {(0, 0), (1, 0), (0, 1), (1, 1)}
/-- Zamaknjeni dvojici. -/
def likS : Finset (ℕ × ℕ) := {(1, 0), (2, 0), (0, 1), (1, 1)}

/-- Pomožno: seznam vseh leg (iz izčrpnega pregleda 1820 izborov 4 polj od 16).
pomozno -/
theorem lege_seznam : lege = ({likI, likO, likT, likL, prezrcali likL, likS, prezrcali likS} : Finset _).biUnion kos := by
  decide +kernel

/-- Primer 2 (formula): lik z osjo (zrcalna slika je zasuk) da 1 kos, lik brez osi 2.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kosi-formula
besedilo: »Lik z osjo simetrije da $1$ kos, lik brez osi pa $2$: sebe in svojo zrcalno sliko.« -/
theorem kosi_formula : ∀ s ∈ lege, #{kos s, kos (prezrcali s)} = if prezrcali s ∈ kos s then 1 else 2 := by
  rw [lege_seznam]; decide +kernel

example := kosi_formula likS (by rw [lege_seznam]; decide +kernel)

/-- Primer 2, korak 1: do zasuka in zrcaljenja je likov 5: I (vrsta 4), L in T (vrsta 3), O in S (vrsta 2).
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#pet-likov
besedilo: »Vrsta $4$: ravna palica I. Vrsta $3$: četrti kvadratek je pod krajnim (L) ali pod srednjim (T). Vrsta $2$: druga dvojica je točno spodaj (kvadrat O) ali zamaknjena (S). Skupaj $5$ likov.« -/
theorem pet_likov : (vrsta likI = 4 ∧ vrsta likL = 3 ∧ vrsta likT = 3 ∧ vrsta likO = 2 ∧ vrsta likS = 2) ∧
    (lege.image fun s => kos s ∪ kos (prezrcali s)) =
      ({likI, likL, likT, likO, likS} : Finset _).image (fun s => kos s ∪ kos (prezrcali s)) ∧
    #(lege.image fun s => kos s ∪ kos (prezrcali s)) = 5 := by
  rw [lege_seznam]; decide +kernel

/-- Primer 2, korak 2: zrcalne slike I, O in T so zasuki istega lika.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#liki-z-osjo
besedilo: »I, O in T imajo os simetrije. Njihova zrcalna slika je kar zasukan isti lik, zato vsak da en kos.« -/
theorem liki_z_osjo : prezrcali likI = likI ∧ prezrcali likO = likO ∧ prezrcali likT = likT ∧
    kos (prezrcali likI) = kos likI ∧ kos (prezrcali likO) = kos likO ∧ kos (prezrcali likT) = kos likT := by
  decide +kernel

/-- Primer 2, korak 3: J in Z sta zrcalni sliki L in S; noben zasuk L ni J in noben zasuk S ni Z.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#liki-brez-osi
besedilo: »L in S nimata osi. Zrcalna slika L je kos J, zrcalna slika S je kos Z. Z vrtenjem ju ne dobimo« -/
theorem liki_brez_osi : prezrcali likL = {(0, 0), (1, 0), (2, 0), (2, 1)} ∧ prezrcali likS = {(0, 0), (1, 0), (1, 1), (2, 1)} ∧
    (∀ s ∈ kos likL, prezrcali s ≠ s ∧ prezrcali likL ≠ s) ∧ ∀ s ∈ kos likS, prezrcali s ≠ s ∧ prezrcali likS ≠ s := by
  decide +kernel

example := liki_brez_osi.2.2.2 likS (by decide +kernel)

/-- Primer 2, korak 4: likov z osjo je 3, brez osi 2; kosov je 3 + 2 · 2 = 7.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#stevilo-kosov
besedilo: »Število kosov: $3 + 2 \cdot 2 = 7$.« -/
theorem stevilo_kosov : #(({likI, likL, likT, likO, likS} : Finset _).filter fun s => prezrcali s ∈ kos s) = 3 ∧
    #(({likI, likL, likT, likO, likS} : Finset _).filter fun s => prezrcali s ∉ kos s) = 2 ∧
    #(lege.image kos) = 3 + 2 * 2 ∧ 3 + 2 * 2 = 7 := by
  rw [lege_seznam]; decide +kernel

/-- Primer 2, odgovor: različnih kosov (do zasuka) je 7.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-2
besedilo: »Odgovor: igra potrebuje $7$ različnih kosov.« -/
theorem primer2 : #(lege.image kos) = 7 := stevilo_kosov.2.2.1

/-! ## Primer 3: tretji lik v oglišču -/

/-- Primer 3 (formula): 90 + 120 + x = 360, kjer je x notranji kot n-kotnika; oba pogoja skupaj veljata natanko za n = 12 in x = 150.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-3-formula
besedilo: »$90^\circ + 120^\circ + x = 360^\circ$ in $x = \dfrac{(n-2) \cdot 180^\circ}{n}$« -/
theorem primer3_formula {n : ℕ} (hn : 3 ≤ n) (x : ℚ) :
    (90 + 120 + x = 360 ∧ x = (n - 2) * 180 / n) ↔ (n = 12 ∧ x = 150) := by
  have h0 : (n : ℚ) ≠ 0 := by positivity
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : x = 150 := by linarith
    rw [h3, eq_div_iff h0] at h2
    refine ⟨?_, h3⟩
    have : (n : ℚ) = 12 := by linarith
    exact_mod_cast this
  · rintro ⟨rfl, rfl⟩; norm_num

example := primer3_formula (n := 12) (by norm_num) 150

/-- Primer 3, korak 1.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#ostane-150
besedilo: »Kot, ki ostane za tretji lik: $360^\circ - 90^\circ - 120^\circ = 150^\circ$.« -/
theorem ostane_150 (x : ℚ) : (90 + 120 + x = 360 ↔ x = 360 - 90 - 120) ∧ (360 - 90 - 120 : ℚ) = 150 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 3, korak 2: kot (n − 2) · 180/n je 150 natanko, ko je (n − 2) · 180 = 150 · n.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#enacba-kota
besedilo: »Notranji kot $n$-kotnika mora biti $150^\circ$: $(n-2) \cdot 180 = 150 \cdot n$.« -/
theorem enacba_kota {n : ℕ} (hn : 3 ≤ n) : ((n : ℚ) - 2) * 180 / n = 150 ↔ ((n : ℚ) - 2) * 180 = 150 * n :=
  div_eq_iff (by positivity)

example := enacba_kota (n := 12) (by norm_num)

/-- Primer 3, korak 3.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#resitev-12
besedilo: »Odpravimo oklepaj: $180n - 360 = 150n$, torej $30n = 360$ in $n = 12$.« -/
theorem resitev12 (n : ℚ) : ((n - 2) * 180 = 150 * n ↔ 180 * n - 360 = 150 * n) ∧
    (180 * n - 360 = 150 * n ↔ 30 * n = 360) ∧ (30 * n = 360 ↔ n = 12) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 4.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#preizkus-12
besedilo: »Preverimo: $\dfrac{10 \cdot 180^\circ}{12} = 150^\circ$, kar se ujema.« -/
theorem preizkus12 : (12 - 2 : ℚ) = 10 ∧ (10 * 180 / 12 : ℚ) = 150 ∧ (90 + 120 + 150 : ℚ) = 360 := by norm_num

/-- Primer 3, odgovor: edini pravilni lik, ki s kvadratom in šestkotnikom zapolni 360°, je dvanajstkotnik.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-3
besedilo: »Odgovor: tretji lik je pravilni dvanajstkotnik.« -/
theorem primer3 {n : ℕ} (hn : 3 ≤ n) : (90 + 120 + ((n : ℚ) - 2) * 180 / n = 360) ↔ n = 12 := by
  have := primer3_formula hn (((n : ℚ) - 2) * 180 / n)
  constructor
  · intro h; exact (this.1 ⟨h, rfl⟩).1
  · rintro rfl; norm_num

example := primer3 (n := 12) (by norm_num)

/-! ## Domine in šahovsko barvanje -/

/-- Domina 1 × 2 z začetkom v polju p, vodoravna (true) ali navpična (false). -/
def domina (p : ℕ × ℕ) (b : Bool) : Finset (ℕ × ℕ) := if b then {p, (p.1 + 1, p.2)} else {p, (p.1, p.2 + 1)}

/-- Črno polje šahovnice. -/
def Crno (p : ℕ × ℕ) : Prop := (p.1 + p.2) % 2 = 0

instance (p : ℕ × ℕ) : Decidable (Crno p) := by unfold Crno; infer_instance

/-- Domine D pokrijejo mrežo M brez prekrivanja. -/
def Pokritje (M : Finset (ℕ × ℕ)) (D : Finset (Finset (ℕ × ℕ))) : Prop :=
  (∀ d ∈ D, ∃ p b, d = domina p b) ∧ (∀ d ∈ D, ∀ e ∈ D, d ≠ e → Disjoint d e) ∧ D.biUnion id = M

/-- Pomožno: vsaka domina ima eno črno in eno belo polje.
pomozno -/
theorem domina_barvi (p : ℕ × ℕ) (b : Bool) :
    #((domina p b).filter Crno) = 1 ∧ #((domina p b).filter fun q => ¬ Crno q) = 1 := by
  obtain ⟨x, y⟩ := p
  rcases Nat.mod_two_eq_zero_or_one (x + y) with h | h
  · have h0 : Crno (x, y) := h
    have h1 : ¬ Crno (x + 1, y) := by simp only [Crno]; omega
    have h2 : ¬ Crno (x, y + 1) := by simp only [Crno]; omega
    cases b <;> simp [domina, Finset.filter_insert, Finset.filter_singleton, h0, h1, h2]
  · have h0 : ¬ Crno (x, y) := by simp only [Crno]; omega
    have h1 : Crno (x + 1, y) := by simp only [Crno]; omega
    have h2 : Crno (x, y + 1) := by simp only [Crno]; omega
    cases b <;> simp [domina, Finset.filter_insert, Finset.filter_singleton, h0, h1, h2]

/-- Pomožno: domine pokrijejo toliko črnih kot belih polj, vsake barve toliko, kolikor je domin.
pomozno -/
theorem pokritje_barvi {M : Finset (ℕ × ℕ)} {D : Finset (Finset (ℕ × ℕ))} (h : Pokritje M D) :
    #(M.filter Crno) = #D ∧ #(M.filter fun q => ¬ Crno q) = #D := by
  obtain ⟨h1, h2, rfl⟩ := h
  constructor <;>
  · rw [Finset.filter_biUnion, Finset.card_biUnion]
    · rw [Finset.card_eq_sum_ones]
      refine Finset.sum_congr rfl fun d hd => ?_
      obtain ⟨p, b, rfl⟩ := h1 d hd
      first | exact (domina_barvi p b).1 | exact (domina_barvi p b).2
    · intro d hd e he hne
      exact Finset.disjoint_filter_filter (h2 d hd e he hne)

/-- Razlaga 6: vsaka domina pokrije 1 črno in 1 belo polje; mreža z različnim številom črnih in belih polj nima pokritja.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#sahovsko-barvanje
besedilo: »vsaka domina $1 \times 2$ pokrije eno črno in eno belo polje, ne glede na to, kako jo položiš. Če je črnih in belih polj različno, pokritje z dominami ne obstaja.« -/
theorem sahovsko_barvanje {M : Finset (ℕ × ℕ)} (h : #(M.filter Crno) ≠ #(M.filter fun q => ¬ Crno q)) :
    (∀ p b, #((domina p b).filter Crno) = 1 ∧ #((domina p b).filter fun q => ¬ Crno q) = 1) ∧ ¬ ∃ D, Pokritje M D :=
  ⟨domina_barvi, fun ⟨_, hD⟩ => h ((pokritje_barvi hD).1.trans (pokritje_barvi hD).2.symm)⟩

example := sahovsko_barvanje (M := {(0, 0)}) (by decide)

/-- Razlaga 6 (preizkus): 8 domin pokrije natanko 8 belih polj.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#osem-domin
besedilo: »koliko belih polj pokrije $8$ domin? Natanko $8$.« -/
theorem osem_domin {M : Finset (ℕ × ℕ)} {D : Finset (Finset (ℕ × ℕ))} (h : Pokritje M D) (h8 : #D = 8) :
    #(M.filter fun q => ¬ Crno q) = 8 := (pokritje_barvi h).2.trans h8

/-- Pomožno: vrsta 8 vodoravnih domin ena pod drugo (priča predpostavk).
pomozno -/
theorem osem_domin_zgled : Pokritje (range 2 ×ˢ range 8) ((range 8).image fun y => domina (0, y) true) :=
  ⟨by simp only [mem_image]; rintro _ ⟨y, -, rfl⟩; exact ⟨_, _, rfl⟩, by decide +kernel, by decide +kernel⟩

example := osem_domin osem_domin_zgled (by decide +kernel)

/-- Mreža 6 × 6 brez dveh nasprotnih kotnih polj. -/
def mreza6 : Finset (ℕ × ℕ) := (range 6 ×ˢ range 6) \ {(0, 0), (5, 5)}

/-- Primer 4 (formula).
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-4-formula
besedilo: »Šahovsko barvanje: vsaka domina pokrije $1$ črno in $1$ belo polje.« -/
theorem primer4_formula (p : ℕ × ℕ) (b : Bool) :
    #((domina p b).filter Crno) = 1 ∧ #((domina p b).filter fun q => ¬ Crno q) = 1 := domina_barvi p b

/-- Primer 4, korak 1: ostane 36 − 2 = 34 = 2 · 17 polj, sodo.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#ostane-34
besedilo: »Ostane $36 - 2 = 34$ polj, kar je sodo. Ploščina bi zadostovala za $17$ domin« -/
theorem ostane34 : #(range 6 ×ˢ range 6) = 36 ∧ 36 - 2 = 34 ∧ #mreza6 = 34 ∧ Even 34 ∧ 34 = 17 * 2 ∧
    ∀ p b, #(domina p b) = 2 := by
  refine ⟨by decide, rfl, by decide +kernel, by decide, rfl, fun p b => ?_⟩
  cases b <;> simp [domina, Prod.ext_iff]

/-- Primer 4, korak 2: 18 črnih in 18 belih polj; nasprotni kotni polji sta obe črni.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#osemnajst
besedilo: »Mrežo pobarvamo šahovsko: $18$ črnih in $18$ belih polj. Nasprotni kotni polji ležita na isti diagonali, zato sta iste barve, recimo obe črni.« -/
theorem osemnajst : #((range 6 ×ˢ range 6).filter Crno) = 18 ∧ #((range 6 ×ˢ range 6).filter fun q => ¬ Crno q) = 18 ∧
    Crno (0, 0) ∧ Crno (5, 5) := by decide +kernel

/-- Primer 4, odgovor: ostane 16 črnih in 18 belih polj; 17 domin bi pokrilo 17 in 17, zato pokritja ni.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#primer-4
besedilo: »Ostane $16$ črnih in $18$ belih polj. $17$ domin bi pokrilo $17$ črnih in $17$ belih, zato pokritje ne obstaja.« -/
theorem primer4 : #(mreza6.filter Crno) = 16 ∧ #(mreza6.filter fun q => ¬ Crno q) = 18 ∧
    (∀ M D, Pokritje M D → #D = 17 → #(M.filter Crno) = 17 ∧ #(M.filter fun q => ¬ Crno q) = 17) ∧
    ¬ ∃ D, Pokritje mreza6 D := by
  have h1 : #(mreza6.filter Crno) = 16 := by decide +kernel
  have h2 : #(mreza6.filter fun q => ¬ Crno q) = 18 := by decide +kernel
  refine ⟨h1, h2, fun M D h h17 => ⟨(pokritje_barvi h).1.trans h17, (pokritje_barvi h).2.trans h17⟩, ?_⟩
  exact (sahovsko_barvanje (by rw [h1, h2]; norm_num)).2

example := primer4.2.2.1 (range 2 ×ˢ range 17) ((range 17).image fun y => domina (0, y) true)
  ⟨by simp only [mem_image]; rintro _ ⟨y, -, rfl⟩; exact ⟨_, _, rfl⟩, by decide +kernel, by decide +kernel⟩
  (by decide +kernel)

/-! ## Povzetek -/

/-- Povzetek, zrcaljenje.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#povzetek-zrcaljenje
besedilo: »Zrcaljenje čez os: os je simetrala daljice $PP'$; slika je skladna, orientacija se obrne.« -/
theorem povzetek_zrcaljenje (O P A B C : ℂ) (β : ℝ) : ((∃ s : ℝ, (P + zrcali O β P) / 2 = O + s * smer β) ∧
    ((zrcali O β P - P) * conj (smer β)).re = 0) ∧ dist (zrcali O β A) (zrcali O β B) = dist A B ∧
    orientacija (zrcali O β A) (zrcali O β B) (zrcali O β C) = -orientacija A B C :=
  ⟨os_simetrala O P β, zrcali_skladnost O A B C β⟩

/-- Povzetek, vrtenje: |OP'| = |OP|, kot je α, orientacija ostane; zasuk za 180° pošlje P v 2O − P (O je razpolovišče).
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#povzetek-vrtenje
besedilo: »Vrtenje okrog $O$ za $\alpha$: $|OP'| = |OP|$, orientacija ostane. Zasuk za $180^\circ$ je središčna simetrija.« -/
theorem povzetek_vrtenje {O P : ℂ} (h : P ≠ O) (A B C : ℂ) (α : ℝ) : dist O (vrti O α P) = dist O P ∧
    ((arg ((vrti O α P - O) / (P - O)) : ℝ) : Real.Angle) = α ∧
    orientacija (vrti O α A) (vrti O α B) (vrti O α C) = orientacija A B C ∧ vrti O (st 180) P = 2 * O - P := by
  obtain ⟨h1, h2, -, -, h5, h6⟩ := vrtenje h A B C α
  exact ⟨h1, h2, h5, by linear_combination 2 * h6⟩

example := povzetek_vrtenje (O := 0) (P := 1) one_ne_zero 0 1 I 1

/-- Povzetek, najmanjši vrtilni kot 360°/k; pravilni n-kotnik ima n osi (vse skozi središče, druge osi ni) in kot 360°/n.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#povzetek-kot
besedilo: »Najmanjši vrtilni kot lika je $\dfrac{360^\circ}{k}$. Pravilni $n$-kotnik ima $n$ osi in kot $\dfrac{360^\circ}{n}$.« -/
theorem povzetek_kot {O : ℂ} {K : Set ℂ} {k n : ℕ} (hk : 0 < k)
    (h : {α : ℝ | (0 ≤ α ∧ α < st 360) ∧ Prekrije (vrti O α) K}.ncard = k) (hn : 3 ≤ n) :
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti O α) K} (st (360 / k)) ∧
    {β : ℝ | (0 ≤ β ∧ β < π) ∧ Prekrije (zrcali 0 β) (kotnik n)}.ncard = n ∧
    (∀ (O : ℂ) (β : ℝ), Prekrije (zrcali O β) (kotnik n) → zrcali O β = zrcali 0 β) ∧
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) (kotnik n)} (st (360 / n)) :=
  ⟨(vrtilna_simetrija hk h).1, tabela_n_kotnik hn⟩

example := povzetek_kot (O := 0) (K := ikona) (k := 3) (n := 5) (by norm_num) ikona_lege (by norm_num)

/-- Povzetek, dve zrcaljenji.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#povzetek-dve-zrcaljenji
besedilo: »Dve zrcaljenji čez osi pod kotom $\beta$ dasta vrtenje za $2\beta$.« -/
theorem povzetek_dve_zrcaljenji (O : ℂ) (γ β : ℝ) : zrcali O (γ + β) ∘ zrcali O γ = vrti O (2 * β) := by
  ext P; exact dvakrat O P γ β

/-! ## Drugače: bolj natančno -/

/-- Bolj natančno: zrcaljenje čez p (smer 0) pošlje smer φ v −φ, zrcaljenje čez q (smer β) smer ψ v 2β − ψ, skupaj φ v 2β + φ;
razdalja r do O ostane.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#racun-s-smermi
besedilo: »Zrcaljenje čez $p$ jo pošlje v smer $-\varphi$. Zrcaljenje čez $q$ pošlje smer $\psi$ v smer $2\beta - \psi$, torej $-\varphi$ v $2\beta + \varphi$. Točka se je zasukala za $2\beta$, ne glede na $\varphi$, razdalja do $O$ pa se ni spremenila.« -/
theorem racun_s_smermi (O : ℂ) (r φ ψ β : ℝ) : zrcali O 0 (O + r * smer φ) = O + r * smer (-φ) ∧
    zrcali O β (O + r * smer ψ) = O + r * smer (2 * β - ψ) ∧
    zrcali O β (zrcali O 0 (O + r * smer φ)) = O + r * smer (2 * β + φ) := by
  have key : ∀ b t : ℝ, zrcali O b (O + r * smer t) = O + r * smer (2 * b - t) := by
    intro b t
    unfold zrcali
    rw [add_sub_cancel_left, map_mul, Complex.conj_ofReal, conj_smer, sub_eq_add_neg, smer_add]
    ring
  have h1 : zrcali O 0 (O + r * smer φ) = O + r * smer (-φ) := by
    rw [key]; congr 3; ring
  refine ⟨h1, key β ψ, ?_⟩
  rw [h1, key]; congr 3; ring

/-- Bolj natančno: zrcaljenji čez vzporednici na razdalji d (druga gre skozi O + d·i·smer β) sta premik za 2d pravokotno na osi.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#vzporedni-osi
besedilo: »Če sta osi vzporedni, na razdalji $d$, dasta zrcaljenji **vzporedni premik** za $2d$.« -/
theorem vzporedni_osi (O P : ℂ) (β d : ℝ) :
    zrcali (O + d * (I * smer β)) β (zrcali O β P) = P + 2 * d * (I * smer β) ∧ ‖2 * d * (I * smer β)‖ = 2 * |d| := by
  constructor
  · unfold zrcali
    rw [smer_dva]
    simp only [map_sub, map_add, map_mul, Complex.conj_conj, Complex.conj_ofReal, Complex.conj_I]
    linear_combination ((P - O) * (conj (smer β) * smer β + 1) + d * I * smer β) * smer_conj β
  · rw [norm_mul, norm_mul, norm_mul, norm_smer]; simp

/-- Bolj natančno: notranji kot x = (n − 2)·180/n je manjši od 180, zato v oglišču sreča k ≥ 3 likov in je x ≤ 120; x ≤ 120 velja
natanko za n ≤ 6; med n = 3, 4, 5, 6 kot deli 360 natanko, ko n ≠ 5 (kot 108).
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#zakaj-trije
besedilo: »v oglišču se morajo srečati vsaj trije liki, saj je vsak notranji kot manjši od $180^\circ$. Zato mora biti kot največ $120^\circ$, kar velja le za $n \le 6$. Od $n = 3, 4, 5, 6$ deli $360^\circ$ vsak kot razen $108^\circ$.« -/
theorem zakaj_trije {n : ℕ} (hn : 3 ≤ n) : ((n : ℚ) - 2) * 180 / n < 180 ∧
    (∀ k : ℕ, k * (((n : ℚ) - 2) * 180 / n) = 360 → 3 ≤ k ∧ ((n : ℚ) - 2) * 180 / n ≤ 120) ∧
    (((n : ℚ) - 2) * 180 / n ≤ 120 ↔ n ≤ 6) ∧
    (n ≤ 6 → ((∃ k : ℕ, k * (((n : ℚ) - 2) * 180 / n) = 360) ↔ ((n : ℚ) - 2) * 180 / n ≠ 108)) := by
  have h0 : (0 : ℚ) < n := by positivity
  have h3 : (3 : ℚ) ≤ n := by exact_mod_cast hn
  have hlt : ((n : ℚ) - 2) * 180 / n < 180 := by rw [div_lt_iff₀ h0]; linarith
  have hpos : 0 < ((n : ℚ) - 2) * 180 / n := div_pos (by linarith) h0
  refine ⟨hlt, fun k hk => ?_, ?_, fun h6 => ?_⟩
  · have hk3 : 3 ≤ k := by
      by_contra hc
      have : (k : ℚ) ≤ 2 := by exact_mod_cast (by omega : k ≤ 2)
      nlinarith
    have : (3 : ℚ) ≤ k := by exact_mod_cast hk3
    exact ⟨hk3, by nlinarith⟩
  · rw [div_le_iff₀ h0]
    constructor
    · intro h
      have : (n : ℚ) ≤ 6 := by linarith
      exact_mod_cast this
    · intro h
      have : (n : ℚ) ≤ 6 := by exact_mod_cast h
      linarith
  · rw [(koti_v_ogliscu hn 0).2.1]
    interval_cases n <;> norm_num

example := zakaj_trije (n := 5) (by norm_num)

/-! ## Preveri se (razlage) -/

/-- Preveri se 2, povratna informacija: štirje petkotniki dajo 432° > 360°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kviz-stirje
besedilo: »$4 \cdot 108^\circ = 432^\circ$, kar je več kot $360^\circ$: četrti bi se prekrival.« -/
theorem kviz_stirje : 4 * 108 = 432 ∧ 360 < 432 := by norm_num

/-- Preveri se 2, povratna informacija: trije petkotniki pustijo vrzel 36°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kviz-trije
besedilo: »$3 \cdot 108^\circ = 324^\circ$, ostane vrzel $36^\circ$.« -/
theorem kviz_trije : 3 * 108 = 324 ∧ 324 + 36 = 360 := by norm_num

/-- Preveri se 2, razlaga: 360 : 108 je približno 3,3 (napaka pod 0,05) in ni celo število.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kviz-ni-celo
besedilo: »$360^\circ : 108^\circ \approx 3{,}3$. Število ni celo, zato ostane vrzel ali pride do prekrivanja.« -/
theorem kviz_ni_celo : |(360 / 108 : ℚ) - 3.3| < 0.05 ∧ ∀ k : ℤ, k * 108 < 360 ∨ 360 < k * 108 := by
  refine ⟨by norm_num [abs_of_pos], fun k => by omega⟩

/-- Pomožno: lik, ki ima osi skozi O natanko v smereh γ + z · 30° (šest osi), ima najmanjši zasuk 60°.
pomozno -/
theorem sest_osi {O : ℂ} {K : Set ℂ} {γ : ℝ} (h : ∀ β : ℝ, Prekrije (zrcali O β) K ↔ ∃ z : ℤ, β = γ + z * st 30) :
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti O α) K} (st 60) := by
  have hp : 0 < st 30 := by unfold st; have := Real.pi_pos; positivity
  have e60 : st 60 = 2 * st 30 := by unfold st; ring
  have h0 : Prekrije (zrcali O γ) K := (h γ).2 ⟨0, by simp⟩
  refine ⟨⟨by linarith, ?_⟩, fun α hα => ?_⟩
  · rw [e60]; exact dve_osi h0 ((h _).2 ⟨1, by simp⟩)
  · have hv : Prekrije (zrcali O (γ + α / 2)) K := by
      have e : zrcali O (γ + α / 2) = vrti O α ∘ zrcali O γ := by
        ext P
        simp only [zrcali, vrti, Function.comp]
        rw [show 2 * (γ + α / 2) = α + 2 * γ by ring, smer_add]; ring
      have h2 := hα.2
      unfold Prekrije at *
      rw [e, Set.image_comp, h0, h2]
    obtain ⟨z, hz⟩ := (h _).1 hv
    have hz1 : α = 2 * (z * st 30) := by linarith
    have hz0 : 0 < z := by
      by_contra hc
      have : (z : ℝ) ≤ 0 := by exact_mod_cast not_lt.1 hc
      have := mul_nonpos_of_nonpos_of_nonneg this hp.le
      linarith [hα.1]
    have : (1 : ℝ) ≤ z := by exact_mod_cast hz0
    rw [e60, hz1]; nlinarith

/-- Preveri se 4, razlaga: osi 6-krat simetričnega lika so na 180° : 6 = 30°, dve zrcaljenji dasta 60°; vsak lik s šestimi osmi na
30° ima najmanjši zasuk 60°; pravilni šestkotnik ima osi natanko na večkratnikih 30° in najmanjši zasuk 60°.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kviz-sest-osi
besedilo: »Sosednji osi oklepata $180^\circ : 6 = 30^\circ$. Dvakratno zrcaljenje je zasuk za $2 \cdot 30^\circ = 60^\circ$, kot pri pravilnem šestkotniku.« -/
theorem kviz_sest_osi (O : ℂ) (γ : ℝ) : (180 / 6 : ℝ) = 30 ∧ (2 * 30 : ℝ) = 60 ∧
    zrcali O (γ + st 30) ∘ zrcali O γ = vrti O (st 60) ∧
    (∀ K : Set ℂ, (∀ β : ℝ, Prekrije (zrcali O β) K ↔ ∃ z : ℤ, β = γ + z * st 30) →
      IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti O α) K} (st 60)) ∧
    (∀ β : ℝ, Prekrije (zrcali 0 β) (kotnik 6) ↔ ∃ z : ℤ, β = z * st 30) ∧
    IsLeast {α : ℝ | 0 < α ∧ Prekrije (vrti 0 α) (kotnik 6)} (st 60) := by
  refine ⟨by norm_num, by norm_num, ?_, fun _ h => sest_osi h, fun β => ?_, ?_⟩
  · rw [povzetek_dve_zrcaljenji]; congr 1; unfold st; ring
  · rw [kotnik_os (by norm_num), show π / (6 : ℕ) = st 30 by unfold st; push_cast; ring]
  · have h := (kotnik_simetrije (n := 6) (by norm_num)).2
    have e : (360 / (6 : ℕ) : ℝ) = 60 := by norm_num
    rwa [e] at h

example := (kviz_sest_osi 0 0).2.2.2.1 (kotnik 6) fun β => by
  simpa only [zero_add] using (kviz_sest_osi 0 0).2.2.2.2.1 β

/-- Mreža 5 × 5 brez srednjega polja. -/
def mreza5 : Finset (ℕ × ℕ) := (range 5 ×ˢ range 5) \ {(2, 2)}

/-- Zunanji obroč mreže 5 × 5. -/
def zunanji : Finset (ℕ × ℕ) := mreza5.filter fun p => p.1 = 0 ∨ p.1 = 4 ∨ p.2 = 0 ∨ p.2 = 4

/-- Domine po obodu zunanjega obroča. -/
def domineZunaj : Finset ((ℕ × ℕ) × Bool) := {((0, 0), true), ((2, 0), true), ((4, 0), false), ((4, 2), false), ((3, 4), true),
  ((1, 4), true), ((0, 3), false), ((0, 1), false)}

/-- Domine po obodu notranjega obroča. -/
def domineZnotraj : Finset ((ℕ × ℕ) × Bool) := {((1, 1), true), ((3, 1), false), ((2, 3), true), ((1, 2), false)}

/-- Preveri se 5, razlaga: 25 − 1 = 24 polj, 12 črnih, 12 belih; zunanji obroč ima 16, notranji 8 polj, vsakega pokrijejo domine po
obodu, skupaj celo mrežo.
trditev: MAT-TEK-OS/simetrija-vrtenje-in-tlakovanje#kviz-obroca
besedilo: »$25 - 1 = 24$ polj, $12$ črnih in $12$ belih. Pokritje obstaja: vsak obroč ima sodo število polj, zato ga domine pokrijejo zaporedoma.« -/
theorem kviz_obroca : 25 - 1 = 24 ∧ #mreza5 = 24 ∧ #(mreza5.filter Crno) = 12 ∧ #(mreza5.filter fun q => ¬ Crno q) = 12 ∧
    #zunanji = 16 ∧ #(mreza5 \ zunanji) = 8 ∧ Even 16 ∧ Even 8 ∧
    Pokritje zunanji (domineZunaj.image fun e => domina e.1 e.2) ∧
    Pokritje (mreza5 \ zunanji) (domineZnotraj.image fun e => domina e.1 e.2) ∧ ∃ D, Pokritje mreza5 D := by
  have hd : ∀ E : Finset ((ℕ × ℕ) × Bool), ∀ d ∈ E.image (fun e => domina e.1 e.2), ∃ p b, d = domina p b := by
    intro E d hd
    obtain ⟨e, -, rfl⟩ := mem_image.1 hd
    exact ⟨_, _, rfl⟩
  refine ⟨rfl, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide,
    by decide, ⟨hd _, by decide +kernel, by decide +kernel⟩, ⟨hd _, by decide +kernel, by decide +kernel⟩,
    (domineZunaj ∪ domineZnotraj).image fun e => domina e.1 e.2, hd _, by decide +kernel, by decide +kernel⟩

end Evklid.Lekcije.MAT_TEK_OS.SimetrijaVrtenjeInTlakovanje
