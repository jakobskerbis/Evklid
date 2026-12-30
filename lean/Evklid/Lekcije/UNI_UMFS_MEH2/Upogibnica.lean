/-
vir: content/lessons/UNI-UMFS-MEH2/upogibnica.md
sha256: dcabbd8367caa5b6ea762f43d311d920c15fae609e8090426d025f1600418c7b
Model: os x teče vzdolž nosilca 0 ≤ x ≤ L (pri konzoli od vpetja, pri nosilcu na podporah od leve podpore), w je poves navzdol, v = w' zasuk v radianih. `Upog E I M L w v` je linearizirana
enačba upogibnice: w' = v in v' = −M/(EI) na [0, L] (na krajiščih enostranska odvoda). Moment je izpeljan iz ravnovesja: `MK` iz sil desno od prereza konzole, `MP` iz sil levo od prereza
nosilca na podporah z reakcijama A, B, ki ustrezata ravnovesju `Ravn`. Breme je enakomerna obtežba q in sila F (na prostem koncu konzole oziroma na sredini nosilca). Robni pogoji: vpetje
w = v = 0 (`Konzola`), členka w(0) = w(L) = 0 (`Prosto`). Obstoj rešitev je dokazan (`kz_ex`, `pr_ex`), formule pa veljajo za vsako rešitev. Iz upogiba so prevzeti ε = y/ρ, Hookov zakon in
σ = My/I. Enote SI (N, m, Pa, m⁴, rad); »≈« so meje na zapisana mesta, vrednost 0,3125 ≈ 0,313 je natanko na polovici (zato ≤).
Ni v Leanu: definiciji povesa in zasuka ter dogovor o predznaku, veljavnost Bernoullijeve hipoteze, statično nedoločeni nosilci, nelinearna teorija, besedila nalog, zgodba, opisi slik.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.UNI_UMFS_MEH2.Upogibnica

open Real Set

/-! ## Enačba in njene rešitve -/
/-- Linearizirana enačba upogibnice na [0, L]. -/
structure Upog (E I : ℝ) (M : ℝ → ℝ) (L : ℝ) (w v : ℝ → ℝ) : Prop where
  w' : ∀ x ∈ Icc 0 L, HasDerivWithinAt w (v x) (Icc 0 L) x
  v' : ∀ x ∈ Icc 0 L, HasDerivWithinAt v (-M x / (E * I)) (Icc 0 L) x
/-- Moment v konzoli (vpetje v 0): sile desno od prereza x, zgornja vlakna v nategu. -/ noncomputable def MK (q F L x : ℝ) : ℝ := -(∫ t in x..L, q * (t - x)) - F * (L - x)
/-- Moment v nosilcu na podporah: reakcija A, obtežba q in sila F na sredini, levo od prereza. -/ noncomputable def MP (q F A L x : ℝ) : ℝ := A * x - (∫ t in 0..x, q * (x - t)) - if L / 2 < x then F * (x - L / 2) else 0
/-- Ravnovesje sil in momentov okoli x = 0. -/ def Ravn (q F A B L : ℝ) : Prop := A + B = (∫ _t in 0..L, q) + F ∧ B * L = (∫ t in 0..L, q * t) + F * (L / 2)
/-- Konzola z vpetjem v 0. -/
structure Konzola (E I q F L : ℝ) (w v : ℝ → ℝ) : Prop where
  u : Upog E I (MK q F L) L w v
  w0 : w 0 = 0
  v0 : v 0 = 0
/-- Nosilec na dveh členkastih podporah. -/
structure Prosto (E I q F A B L : ℝ) (w v : ℝ → ℝ) : Prop where
  r : Ravn q F A B L
  u : Upog E I (MP q F A L) L w v
  w0 : w 0 = 0
  wL : w L = 0
/-- pomozno -/ theorem MK_e (q F L x : ℝ) : MK q F L x = -(q * (L - x) ^ 2 / 2) - F * (L - x) := by
  rw [MK, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id]; simp; ring
/-- pomozno -/ theorem MP_e (q F A L x : ℝ) : MP q F A L x = A * x - q * x ^ 2 / 2 - if L / 2 < x then F * (x - L / 2) else 0 := by
  rw [MP, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id]; simp; ring
/-- pomozno -/ theorem Ravn_e {q F A B L : ℝ} (hL : 0 < L) : Ravn q F A B L ↔ A = q * L / 2 + F / 2 ∧ B = q * L / 2 + F / 2 := by
  rw [Ravn, intervalIntegral.integral_const_mul, integral_id, intervalIntegral.integral_const, smul_eq_mul]
  constructor
  · rintro ⟨h1, h2⟩
    have : L * (B - (q * L / 2 + F / 2)) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left hL.ne'
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> ring
/-- pomozno -/ theorem konst {f : ℝ → ℝ} {L : ℝ} (h : ∀ x ∈ Icc 0 L, HasDerivWithinAt f 0 (Icc 0 L) x) : ∀ x ∈ Icc 0 L, f x = f 0 :=
  constant_of_derivWithin_zero (fun x hx => (h x hx).differentiableWithinAt) fun x hx =>
    (h x ⟨hx.1, hx.2.le⟩).derivWithin (uniqueDiffOn_Icc (hx.1.trans_lt hx.2) x ⟨hx.1, hx.2.le⟩)
/-- pomozno -/ theorem polinom (a b c d x : ℝ) : HasDerivAt (fun x => a * x ^ 4 + b * x ^ 3 + c * x ^ 2 + d * x) (4 * a * x ^ 3 + 3 * b * x ^ 2 + 2 * c * x + d) x :=
  (((((hasDerivAt_id' x).pow 4).const_mul a).fun_add (((hasDerivAt_id' x).pow 3).const_mul b)).fun_add (((hasDerivAt_id' x).pow 2).const_mul c)).fun_add
    ((hasDerivAt_id' x).const_mul d) |>.congr_deriv (by norm_num; ring)
/-- pomozno -/ theorem resi {E I L a b c : ℝ} {M w v : ℝ → ℝ} (hK : E * I ≠ 0) (u : Upog E I M L w v) (hM : ∀ x ∈ Icc 0 L, -M x = 12 * a * x ^ 2 + 6 * b * x + 2 * c) :
    ∀ x ∈ Icc 0 L, E * I * v x = 4 * a * x ^ 3 + 3 * b * x ^ 2 + 2 * c * x + E * I * v 0 ∧
      E * I * w x = a * x ^ 4 + b * x ^ 3 + c * x ^ 2 + E * I * v 0 * x + E * I * w 0 := by
  have h1 : ∀ x ∈ Icc 0 L, E * I * v x = 4 * a * x ^ 3 + 3 * b * x ^ 2 + 2 * c * x + E * I * v 0 := fun x hx => by
    have k := konst (f := fun x => E * I * v x - (0 * x ^ 4 + 4 * a * x ^ 3 + 3 * b * x ^ 2 + 2 * c * x)) (L := L) (fun y hy =>
      (((u.v' y hy).const_mul (E * I)).fun_sub (polinom 0 (4 * a) (3 * b) (2 * c) y).hasDerivWithinAt).congr_deriv (by
        rw [mul_div_cancel₀ _ hK, hM y hy]; ring)) x hx
    linarith
  refine fun x hx => ⟨h1 x hx, ?_⟩
  have k := konst (f := fun x => E * I * w x - (a * x ^ 4 + b * x ^ 3 + c * x ^ 2 + E * I * v 0 * x)) (L := L) (fun y hy =>
    (((u.w' y hy).const_mul (E * I)).fun_sub (polinom a b c (E * I * v 0) y).hasDerivWithinAt).congr_deriv (by rw [h1 y hy]; ring)) x hx
  linarith
/-- pomozno -/ theorem omeji {E I L l : ℝ} {M w v : ℝ → ℝ} (u : Upog E I M L w v) (h : l ≤ L) : Upog E I M l w v :=
  have s : Icc 0 l ⊆ Icc 0 L := Icc_subset_Icc le_rfl h
  ⟨fun x hx => (u.w' x (s hx)).mono s, fun x hx => (u.v' x (s hx)).mono s⟩
/-- pomozno -/ theorem sestej {E I L : ℝ} {M N w v y z : ℝ → ℝ} (k : ℝ) (u : Upog E I M L w v) (t : Upog E I N L y z) :
    Upog E I (fun x => M x + k * N x) L (fun x => w x + k * y x) (fun x => v x + k * z x) :=
  ⟨fun x hx => (u.w' x hx).fun_add ((t.w' x hx).const_mul k), fun x hx => ((u.v' x hx).fun_add ((t.v' x hx).const_mul k)).congr_deriv (by ring)⟩
/-- pomozno -/ theorem enaka {E I L : ℝ} {M w v y z : ℝ → ℝ} (hK : E * I ≠ 0) (u : Upog E I M L w v) (t : Upog E I M L y z) :
    ∀ x ∈ Icc 0 L, v x - z x = v 0 - z 0 ∧ w x - y x = (v 0 - z 0) * x + (w 0 - y 0) := fun x hx => by
  obtain ⟨h1, h2⟩ := resi (a := 0) (b := 0) (c := 0) hK (sestej (-1) u t) (fun x _ => by ring) x hx
  constructor <;> refine mul_left_cancel₀ hK ?_ <;> linarith
/-- pomozno -/ theorem zrcalo {E I L : ℝ} {M w v : ℝ → ℝ} (u : Upog E I M L w v) : Upog E I (fun x => M (L - x)) L (fun x => w (L - x)) (fun x => -v (L - x)) := by
  have m : MapsTo (fun x => L - x) (Icc 0 L) (Icc 0 L) := fun x hx => ⟨by linarith [hx.2], by linarith [hx.1]⟩
  have d : ∀ x, HasDerivWithinAt (fun x => L - x) (-1) (Icc 0 L) x := fun x => ((hasDerivAt_id' x).const_sub L).hasDerivWithinAt
  exact ⟨fun x hx => ((u.w' _ (m hx)).comp x (d x) m).congr_deriv (by ring), fun x hx => ((u.v' _ (m hx)).comp x (d x) m).fun_neg.congr_deriv (by ring)⟩
/-- pomozno -/ theorem simetrija {E I L : ℝ} {M w v : ℝ → ℝ} (hK : E * I ≠ 0) (hL : 0 < L) (u : Upog E I M L w v) (hM : ∀ x, M (L - x) = M x) (h0 : w 0 = 0) (h1 : w L = 0) :
    (∀ x ∈ Icc 0 L, w (L - x) = w x) ∧ v (L / 2) = 0 := by
  have z := zrcalo u
  simp only [hM] at z
  have e := enaka hK u z
  have a := (e L ⟨hL.le, le_rfl⟩).2
  simp only [sub_self, sub_zero, h0, h1] at a
  have b := (mul_eq_zero.1 (show (v 0 - -v L) * L = 0 by linarith)).resolve_right hL.ne'
  refine ⟨fun x hx => ?_, ?_⟩
  · have := (e x hx).2
    simp only [sub_zero, h0, h1, b] at this; linarith
  · have := (e (L / 2) ⟨by linarith, by linarith⟩).1
    simp only [sub_zero, b] at this
    rw [show L - L / 2 = L / 2 by ring] at this; linarith
/-- Rešitev z integracijo: zasuk in poves pri začetnem zasuku c. -/ noncomputable def rv (M : ℝ → ℝ) (K c x : ℝ) : ℝ := c - ∫ t in 0..x, M t / K
@[inherit_doc rv] noncomputable def rw' (M : ℝ → ℝ) (K c x : ℝ) : ℝ := ∫ t in 0..x, rv M K c t
/-- pomozno -/ theorem obstaja {M : ℝ → ℝ} (hM : Continuous M) (E I L c : ℝ) : Upog E I M L (rw' M (E * I) c) (rv M (E * I) c) ∧ rw' M (E * I) c 0 = 0 ∧ rv M (E * I) c 0 = c ∧
    rw' M (E * I) c L = c * L - ∫ x in 0..L, ∫ t in 0..x, M t / (E * I) := by
  have h : Continuous fun t => M t / (E * I) := hM.div_const _
  have d : ∀ x, HasDerivAt (rv M (E * I) c) (-M x / (E * I)) x := fun x =>
    ((h.integral_hasStrictDerivAt 0 x).hasDerivAt.const_sub c).congr_deriv (by ring)
  have z : Continuous fun x => ∫ t in 0..x, M t / (E * I) := intervalIntegral.continuous_primitive (fun a b => h.intervalIntegrable a b) 0
  have k : Continuous (rv M (E * I) c) := continuous_const.sub z
  refine ⟨⟨fun x _ => (k.integral_hasStrictDerivAt 0 x).hasDerivAt.hasDerivWithinAt, fun x _ => (d x).hasDerivWithinAt⟩, by simp [rw'], by simp [rv], ?_⟩
  simp only [rw', rv]
  rw [intervalIntegral.integral_sub (by simp) (z.intervalIntegrable _ _)]; simp [mul_comm]
/-- pomozno -/ theorem MK_z (q F L : ℝ) : Continuous (MK q F L) := by rw [show MK q F L = _ from funext (MK_e q F L)]; fun_prop
/-- pomozno -/ theorem MP_z (q F A L : ℝ) : Continuous (MP q F A L) := by
  have : MP q F A L = fun x => A * x - q * x ^ 2 / 2 - F * max (x - L / 2) 0 := by
    funext x; rw [MP_e]
    split_ifs with h
    · rw [max_eq_left (by linarith)]
    · rw [max_eq_right (by linarith), mul_zero]
  rw [this]; fun_prop
/-- pomozno -/ theorem kz_ex (E I q F L : ℝ) : Konzola E I q F L (rw' (MK q F L) (E * I) 0) (rv (MK q F L) (E * I) 0) :=
  have h := obstaja (MK_z q F L) E I L 0
  ⟨h.1, h.2.1, h.2.2.1⟩
/-- Začetni zasuk, pri katerem je w(L) = 0. -/ noncomputable def cc (E I q F L : ℝ) : ℝ := (∫ x in 0..L, ∫ t in 0..x, MP q F (q * L / 2 + F / 2) L t / (E * I)) / L
/-- pomozno -/ theorem pr_ex (E I q F : ℝ) {L : ℝ} (hL : 0 < L) : Prosto E I q F (q * L / 2 + F / 2) (q * L / 2 + F / 2) L
    (rw' (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L)) (rv (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L)) :=
  have h := obstaja (MP_z q F (q * L / 2 + F / 2) L) E I L (cc E I q F L)
  ⟨(Ravn_e hL).2 ⟨rfl, rfl⟩, h.1, h.2.1, by rw [h.2.2.2, cc, div_mul_cancel₀ _ hL.ne', sub_self]⟩
/-- pomozno -/ theorem kzU (E I q F L : ℝ) : Upog E I (MK q F L) L (rw' (MK q F L) (E * I) 0) (rv (MK q F L) (E * I) 0) := (kz_ex E I q F L).u
/-- pomozno -/ theorem kz0 (E I q F L : ℝ) : rw' (MK q F L) (E * I) 0 0 = 0 := (kz_ex E I q F L).w0
/-- pomozno -/ theorem kzv (E I q F L : ℝ) : rv (MK q F L) (E * I) 0 0 = 0 := (kz_ex E I q F L).v0
/-- pomozno -/ theorem prU (E I q F : ℝ) {L : ℝ} (hL : 0 < L) : Upog E I (MP q F (q * L / 2 + F / 2) L) L
    (rw' (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L)) (rv (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L)) := (pr_ex E I q F hL).u
/-- pomozno -/ theorem pr0 (E I q F : ℝ) {L : ℝ} (hL : 0 < L) : rw' (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L) 0 = 0 := (pr_ex E I q F hL).w0
/-- pomozno -/ theorem prL (E I q F : ℝ) {L : ℝ} (hL : 0 < L) : rw' (MP q F (q * L / 2 + F / 2) L) (E * I) (cc E I q F L) L = 0 := (pr_ex E I q F hL).wL
/-- pomozno -/ theorem obU {M : ℝ → ℝ} (hM : Continuous M) (E I L c : ℝ) : Upog E I M L (rw' M (E * I) c) (rv M (E * I) c) := (obstaja hM E I L c).1
/-- pomozno -/ theorem ob0 (M : ℝ → ℝ) (K c : ℝ) : rw' M K c 0 = 0 := by simp [rw']
/-- pomozno -/ theorem obv (M : ℝ → ℝ) (K c : ℝ) : rv M K c 0 = c := by simp [rv]
/-- pomozno -/ theorem konz {E I q F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q F L w v) :
    (∀ x ∈ Icc 0 L, E * I * v x = q * (L ^ 3 - (L - x) ^ 3) / 6 + F * (L * x - x ^ 2 / 2) ∧
      E * I * w x = q * (L - x) ^ 4 / 24 + q * L ^ 3 / 6 * x - q * L ^ 4 / 24 + F * (L * x ^ 2 / 2 - x ^ 3 / 6)) ∧
    w L = q * L ^ 4 / (8 * (E * I)) + F * L ^ 3 / (3 * (E * I)) ∧ v L = q * L ^ 3 / (6 * (E * I)) + F * L ^ 2 / (2 * (E * I)) := by
  have hK : 0 < E * I := mul_pos hE hI
  have k : ∀ x ∈ Icc 0 L, E * I * v x = q * (L ^ 3 - (L - x) ^ 3) / 6 + F * (L * x - x ^ 2 / 2) ∧
      E * I * w x = q * (L - x) ^ 4 / 24 + q * L ^ 3 / 6 * x - q * L ^ 4 / 24 + F * (L * x ^ 2 / 2 - x ^ 3 / 6) := fun x hx => by
    obtain ⟨h1, h2⟩ := resi (a := q / 24) (b := -(q * L / 6) - F / 6) (c := q * L ^ 2 / 4 + F * L / 2) hK.ne' h.u (fun x _ => by rw [MK_e]; ring) x hx
    rw [h1, h2, h.w0, h.v0]; constructor <;> ring
  obtain ⟨a, b⟩ := k L ⟨hL.le, le_rfl⟩
  refine ⟨k, ?_, ?_⟩ <;> refine mul_left_cancel₀ hK.ne' ?_
  · rw [b]; field_simp; ring
  · rw [a]; field_simp; ring
/-- pomozno -/ theorem pros {E I q F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q F A B L w v) :
    (A = q * L / 2 + F / 2 ∧ B = q * L / 2 + F / 2) ∧ v (L / 2) = 0 ∧ v 0 = q * L ^ 3 / (24 * (E * I)) + F * L ^ 2 / (16 * (E * I)) ∧
    w (L / 2) = 5 * q * L ^ 4 / (384 * (E * I)) + F * L ^ 3 / (48 * (E * I)) ∧ (∀ x ∈ Icc 0 L, w (L - x) = w x) ∧
    ∀ x ∈ Icc 0 (L / 2), E * I * v x = q * x ^ 3 / 6 - (q * L / 2 + F / 2) * x ^ 2 / 2 + E * I * v 0 ∧
      E * I * w x = q * x ^ 4 / 24 - (q * L / 2 + F / 2) * x ^ 3 / 6 + E * I * v 0 * x := by
  have hK : 0 < E * I := mul_pos hE hI
  obtain ⟨rfl, rfl⟩ := (Ravn_e hL).1 h.r
  have s := simetrija hK.ne' hL h.u (fun x => by
    rw [MP_e, MP_e]
    rcases lt_trichotomy x (L / 2) with k | k | k
    · rw [ite_eq_left (by linarith), ite_eq_right (by linarith)]; ring
    · rw [ite_eq_right (by linarith), ite_eq_right (by linarith), k]; ring
    · rw [ite_eq_right (by linarith), ite_eq_left (by linarith)]; ring) h.w0 h.wL
  have k : ∀ x ∈ Icc 0 (L / 2), E * I * v x = q * x ^ 3 / 6 - (q * L / 2 + F / 2) * x ^ 2 / 2 + E * I * v 0 ∧
      E * I * w x = q * x ^ 4 / 24 - (q * L / 2 + F / 2) * x ^ 3 / 6 + E * I * v 0 * x := fun x hx => by
    obtain ⟨h1, h2⟩ := resi (a := q / 24) (b := -((q * L / 2 + F / 2) / 6)) (c := 0) hK.ne' (omeji h.u (by linarith : L / 2 ≤ L))
      (fun x hx => by rw [MP_e, ite_eq_right (by linarith [hx.2])]; ring) x hx
    rw [h1, h2, h.w0]; constructor <;> ring
  obtain ⟨a, b⟩ := k (L / 2) ⟨by linarith, le_rfl⟩
  rw [s.2] at a
  have c : E * I * v 0 = q * L ^ 3 / 24 + F * L ^ 2 / 16 := by linarith
  refine ⟨⟨rfl, rfl⟩, s.2, ?_, ?_, s.1, k⟩ <;> refine mul_left_cancel₀ hK.ne' ?_
  · rw [c]; field_simp
  · rw [b, c]; field_simp; ring
/-- pomozno -/ theorem pros_q {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    ∀ x ∈ Icc 0 L, MP q 0 A L x = q * x * (L - x) / 2 ∧ E * I * v x = -(q / 2) * (L * x ^ 2 / 2 - x ^ 3 / 3) + E * I * v 0 ∧
      E * I * w x = -(q / 2) * (L * x ^ 3 / 6 - x ^ 4 / 12) + E * I * v 0 * x + E * I * w 0 := fun x hx => by
  obtain ⟨rfl, rfl⟩ := (Ravn_e hL).1 h.r
  have m : ∀ x, MP q 0 (q * L / 2 + 0 / 2) L x = q * x * (L - x) / 2 := fun x => by rw [MP_e]; simp; ring
  obtain ⟨h1, h2⟩ := resi (a := q / 24) (b := -(q * L / 12)) (c := 0) (mul_pos hE hI).ne' h.u (fun x _ => by rw [m]; ring) x hx
  rw [h1, h2, m]; refine ⟨rfl, ?_, ?_⟩ <;> ring

/-! ## Razlaga -/
/-- Iz raztezka, Hookovega zakona in napetosti pri upogibu (v vlaknu y ≠ 0) sledi ukrivljenost.
trditev: UNI-UMFS-MEH2/upogibnica#ukrivljenost
besedilo: »Pri upogibu si izpeljal, da se vlakno na razdalji $y$ od nevtralne osi raztegne za $\varepsilon = y/\rho$, kjer je $\rho$ polmer ukrivljenosti. Hookov zakon da $\sigma = E\varepsilon = E y/\rho$, iz upogiba pa poznaš $\sigma = M y / I$. Izenačimo in dobimo« -/
theorem ukrivljenost {E I ρ M y ε σ : ℝ} (hE : 0 < E) (hy : y ≠ 0) (h1 : ε = y / ρ) (h2 : σ = E * ε) (h3 : σ = M * y / I) :
    σ = E * y / ρ ∧ E * y / ρ = M * y / I ∧ 1 / ρ = M / (E * I) := by
  have a : σ = E * y / ρ := by rw [h2, h1]; ring
  have b := a.symm.trans h3
  refine ⟨a, b, mul_left_cancel₀ (mul_ne_zero hE.ne' hy) ?_⟩
  calc E * y * (1 / ρ) = E * y / ρ := by ring
    _ = M * y / I := b
    _ = E * y * (M / (E * I)) := by field_simp
example := ukrivljenost (E := 2) (I := 1) (ρ := 1) (M := 2) (y := 1) (ε := 1) (σ := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem vlakno {E I ρ M : ℝ} (hE : 0 < E) (h : ∀ y : ℝ, E * (y / ρ) = M * y / I) : 1 / ρ = M / (E * I) :=
  (ukrivljenost hE one_ne_zero rfl rfl (h 1)).2.2
/-- pomozno -/ theorem vl_ex : ∀ y : ℝ, 2 * (y / 1) = 2 * y / 1 := fun y => by ring
/-- Ukrivljenost je M/(EI); z momentom raste, s togostjo pada.
trditev: UNI-UMFS-MEH2/upogibnica#ukr-formula
besedilo: »$$\frac{1}{\rho} = \frac{M}{E I}$$« -/
theorem ukr_formula {E I ρ M : ℝ} (hE : 0 < E) (hI : 0 < I) (hM : 0 < M) (h : ∀ y : ℝ, E * (y / ρ) = M * y / I) : 1 / ρ = M / (E * I) ∧
    (∀ M', M < M' → M / (E * I) < M' / (E * I)) ∧ ∀ K, E * I < K → M / K < M / (E * I) := by
  have := mul_pos hE hI
  exact ⟨vlakno hE h, fun M' k => by gcongr, fun K k => by gcongr⟩
example := (ukr_formula (E := 2) (I := 1) (ρ := 1) (M := 2) (by norm_num) (by norm_num) (by norm_num) vl_ex).2.1 3 (by norm_num)
example := (ukr_formula (E := 2) (I := 1) (ρ := 1) (M := 2) (by norm_num) (by norm_num) (by norm_num) vl_ex).2.2 3 (by norm_num)
/-- Trikratni modul elastičnosti: tretjina ukrivljenosti.
trditev: UNI-UMFS-MEH2/upogibnica#jeklo
besedilo: »*Preizkus:* aluminij ($E = 70\,\mathrm{GPa}$) zamenjamo z jeklom ($E = 210\,\mathrm{GPa}$). Kaj se zgodi z ukrivljenostjo? *(Pade na tretjino.)*« -/
theorem jeklo {I ρ ρ' M : ℝ} (h : ∀ y : ℝ, 70 * 10 ^ 9 * (y / ρ) = M * y / I) (h' : ∀ y : ℝ, 210 * 10 ^ 9 * (y / ρ') = M * y / I) : 1 / ρ' = 1 / ρ / 3 := by
  rw [vlakno (by norm_num) h, vlakno (by norm_num) h']; ring
example := jeklo (I := 1) (ρ := 70 * 10 ^ 9) (ρ' := 210 * 10 ^ 9) (M := 1) (fun y => by ring) (fun y => by ring)
/-- pomozno -/ theorem imen {s : ℝ} : 1 ≤ (1 + s ^ 2) ^ (3 / 2 : ℝ) := Real.one_le_rpow (by nlinarith [sq_nonneg s]) (by norm_num)
/-- pomozno – od natančne ukrivljenosti (predznak: M > 0 pomeni w'' < 0) do linearizirane enačbe -/
theorem polozna {K M w1 w2 s : ℝ} (hK : 0 < K) (h : M / K = -w2 / (1 + w1 ^ 2) ^ (3 / 2 : ℝ)) (hs : |w1| ≤ s) :
    (0 < M ↔ w2 < 0) ∧ |M| / K = |w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ) ∧ |K * w2 - -M| ≤ ((1 + s ^ 2) ^ (3 / 2 : ℝ) - 1) * |M| := by
  have p := imen (s := w1)
  have p0 : 0 < (1 + w1 ^ 2) ^ (3 / 2 : ℝ) := by linarith
  have q : (1 + w1 ^ 2) ^ (3 / 2 : ℝ) ≤ (1 + s ^ 2) ^ (3 / 2 : ℝ) := by
    have : w1 ^ 2 ≤ s ^ 2 := sq_le_sq' (abs_le.1 hs).1 (abs_le.1 hs).2
    gcongr
  have a := congrArg abs h
  rw [abs_div, abs_div, abs_neg, abs_of_pos hK, abs_of_pos p0] at a
  have e : K * w2 = -M * (1 + w1 ^ 2) ^ (3 / 2 : ℝ) := by
    rw [div_eq_div_iff hK.ne' p0.ne'] at h; linarith
  refine ⟨?_, a, ?_⟩
  · constructor
    · intro m; by_contra k; nlinarith [mul_pos m p0, mul_nonneg hK.le (not_lt.1 k)]
    · intro m; by_contra k; nlinarith [mul_pos hK (neg_pos.2 m), mul_nonneg (neg_nonneg.2 (not_lt.1 k)) p0.le]
  · rw [e, show -M * (1 + w1 ^ 2) ^ (3 / 2 : ℝ) - -M = -M * ((1 + w1 ^ 2) ^ (3 / 2 : ℝ) - 1) by ring, abs_mul, abs_neg,
      abs_of_nonneg (show 0 ≤ (1 + w1 ^ 2) ^ (3 / 2 : ℝ) - 1 by linarith), mul_comm |M|]
    exact mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg M)
/-- pomozno -/ theorem po_ex : (1 : ℝ) / 1 = -(-1) / (1 + 0 ^ 2) ^ (3 / 2 : ℝ) := by norm_num
/-- pomozno -/ theorem konkavna {E I L : ℝ} {M w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (hM : ∀ x ∈ Ioo 0 L, 0 < M x) :
    StrictConcaveOn ℝ (Icc 0 L) w ∧ (w 0 + w L) / 2 < w (L / 2) ∧ (w 0 = w L → w 0 < w (L / 2) ∧ ∃ x ∈ Ioo 0 L, IsMaxOn w (Icc 0 L) x) := by
  have hK := mul_pos hE hI
  have nb : ∀ x ∈ Ioo 0 L, Icc 0 L ∈ nhds x := fun x hx => Icc_mem_nhds hx.1 hx.2
  have dw : ∀ x ∈ Ioo 0 L, deriv w x = v x := fun x hx => ((u.w' x ⟨hx.1.le, hx.2.le⟩).hasDerivAt (nb x hx)).deriv
  have m : StrictAntiOn v (Icc 0 L) := by
    refine strictAntiOn_of_deriv_neg (convex_Icc _ _) (fun x hx => (u.v' x hx).continuousWithinAt) fun x hx => ?_
    rw [interior_Icc] at hx
    rw [((u.v' x ⟨hx.1.le, hx.2.le⟩).hasDerivAt (nb x hx)).deriv]
    exact div_neg_of_neg_of_pos (neg_neg_of_pos (hM x hx)) hK
  have c : StrictConcaveOn ℝ (Icc 0 L) w := by
    refine StrictAntiOn.strictConcaveOn_of_deriv (convex_Icc _ _) (fun x hx => (u.w' x hx).continuousWithinAt) ?_
    rw [interior_Icc]
    intro x hx y hy h
    rw [dw x hx, dw y hy]; exact m ⟨hx.1.le, hx.2.le⟩ ⟨hy.1.le, hy.2.le⟩ h
  have s : (w 0 + w L) / 2 < w (L / 2) := by
    have := c.2 ⟨le_rfl, hL.le⟩ ⟨hL.le, le_rfl⟩ hL.ne (show (0 : ℝ) < 1 / 2 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num)
    simp only [smul_eq_mul] at this
    rw [show 1 / 2 * 0 + 1 / 2 * L = L / 2 by ring] at this; linarith
  refine ⟨c, s, fun e => ⟨by linarith, ?_⟩⟩
  obtain ⟨x, hx, m⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 hL.le) (fun x hx => (u.w' x hx).continuousWithinAt)
  have n : w (L / 2) ≤ w x := m (show L / 2 ∈ Icc 0 L from ⟨by linarith, by linarith⟩)
  refine ⟨x, ⟨lt_of_le_of_ne hx.1 ?_, lt_of_le_of_ne hx.2 ?_⟩, m⟩ <;> rintro rfl <;> linarith
/-- Pozitiven moment: drugi odvod povesa je negativen, sredina je nižje (poves večji) od povprečja krajev; pri enako visokih krajih je nižje od obeh in poves je največji v notranjosti.
Iz natančne ukrivljenosti sledi, da je m > 0 natanko tedaj, ko je w'' < 0.
trditev: UNI-UMFS-MEH2/upogibnica#predznak
besedilo: »Pozitiven moment napenja spodnja vlakna, zato se nosilec usloči kot skleda: sredina je nižje od krajev. Ker $w$ štejemo navzdol, ima $w(x)$ tam največjo vrednost, zato je $w'' < 0$« -/
theorem predznak {E I L : ℝ} {M w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (hM : ∀ x ∈ Ioo 0 L, 0 < M x) :
    (∀ x ∈ Ioo 0 L, -M x / (E * I) < 0) ∧ StrictConcaveOn ℝ (Icc 0 L) w ∧ (w 0 + w L) / 2 < w (L / 2) ∧
    (w 0 = w L → w 0 < w (L / 2) ∧ ∃ x ∈ Ioo 0 L, IsMaxOn w (Icc 0 L) x) ∧
    ∀ m w1 w2 : ℝ, m / (E * I) = -w2 / (1 + w1 ^ 2) ^ (3 / 2 : ℝ) → |m| / (E * I) = |w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ) ∧ (0 < m ↔ w2 < 0) :=
  ⟨fun x hx => div_neg_of_neg_of_pos (neg_neg_of_pos (hM x hx)) (mul_pos hE hI), (konkavna hE hI hL u hM).1, (konkavna hE hI hL u hM).2.1, (konkavna hE hI hL u hM).2.2,
    fun _ _ _ h => ⟨(polozna (mul_pos hE hI) h le_rfl).2.1, (polozna (mul_pos hE hI) h le_rfl).1⟩⟩
/-- pomozno -/ theorem mp_p : ∀ x ∈ Ioo (0 : ℝ) 2, 0 < MP 3 0 (3 * 2 / 2 + 0 / 2) 2 x := fun x hx => by
  rw [MP_e]; simp only [zero_mul, ite_self]; nlinarith [mul_pos hx.1 (sub_pos.2 hx.2)]
example := (predznak one_pos one_pos two_pos (prU 1 1 3 0 two_pos) mp_p).1 1 ⟨by norm_num, by norm_num⟩
example := (predznak one_pos one_pos two_pos (prU 1 1 3 0 two_pos) mp_p).2.2.2.2 1 0 (-1) (by norm_num)
example := (predznak one_pos one_pos two_pos (prU 1 1 3 0 two_pos) mp_p).2.2.2.1 ((pr0 1 1 3 0 two_pos).trans (prL 1 1 3 0 two_pos).symm)
/-- Diferencialna enačba upogibnice: odstopanje natančne enačbe od linearizirane je pri zasukih do s največ ((1 + s²)^(3/2) − 1)|M|.
trditev: UNI-UMFS-MEH2/upogibnica#enacba
besedilo: »$$E I\, w'' = -M(x)$$« -/
theorem enacba {E I M w1 w2 s : ℝ} (hE : 0 < E) (hI : 0 < I) (h : M / (E * I) = -w2 / (1 + w1 ^ 2) ^ (3 / 2 : ℝ)) (hs : |w1| ≤ s) :
    |E * I * w2 - -M| ≤ ((1 + s ^ 2) ^ (3 / 2 : ℝ) - 1) * |M| ∧ (w1 = 0 → E * I * w2 = -M) := by
  refine ⟨(polozna (mul_pos hE hI) h hs).2.2, fun h0 => ?_⟩
  have := (polozna (s := 0) (mul_pos hE hI) h (by simp [h0])).2.2
  norm_num at this
  linarith
example := enacba (E := 1) (I := 1) (M := 1) (w1 := 0) (w2 := -1) (s := 0) one_pos one_pos (by norm_num) (by norm_num)
example := (enacba (E := 1) (I := 1) (M := 1) (w1 := 0) (w2 := -1) (s := 0) one_pos one_pos (by norm_num) (by norm_num)).2 rfl
/-- Ukrivljenost konzole je največja ob vpetju, na koncu je 0.
trditev: UNI-UMFS-MEH2/upogibnica#premisli-konzola
besedilo: »Največja je ob vpetju, kjer je $\lvert M \rvert = F L$ največji. Na prostem koncu je $M = 0$, zato je tam $w'' = 0$« -/
theorem premisli_konzola {E I F L : ℝ} {w v : ℝ → ℝ} (hF : 0 < F) (hL : 0 < L) (h : Konzola E I 0 F L w v) :
    |MK 0 F L 0| = F * L ∧ IsGreatest ((fun x => |MK 0 F L x|) '' Icc 0 L) (F * L) ∧ MK 0 F L L = 0 ∧ HasDerivWithinAt v 0 (Icc 0 L) L := by
  have e : ∀ x ∈ Icc 0 L, |MK 0 F L x| = F * (L - x) := fun x hx => by
    rw [MK_e, show -(0 * (L - x) ^ 2 / 2) - F * (L - x) = -(F * (L - x)) by ring, abs_neg, abs_of_nonneg (mul_nonneg hF.le (by linarith [hx.2]))]
  have z : MK 0 F L L = 0 := by rw [MK_e]; ring
  have a : |MK 0 F L 0| = F * L := by rw [e 0 ⟨le_rfl, hL.le⟩, sub_zero]
  refine ⟨a, ⟨⟨0, ⟨le_rfl, hL.le⟩, a⟩, ?_⟩, z, (h.u.v' L ⟨hL.le, le_rfl⟩).congr_deriv (by rw [z]; simp)⟩
  rintro _ ⟨x, hx, rfl⟩
  simp only []; rw [e x hx]; nlinarith [hx.1]
example := premisli_konzola (E := 1) (I := 1) (F := 5) (L := 2) (by norm_num) (by norm_num) (kz_ex 1 1 0 5 2)
/-- pomozno – isti moment in isti robni pogoji: rešitev je ena sama (vpetje ali dve podpori) -/
theorem enolicnost {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) (h0 : w 0 = 0) (k0 : y 0 = 0) :
    (v 0 = 0 → z 0 = 0 → ∀ x ∈ Icc 0 L, w x = y x) ∧ (w L = 0 → y L = 0 → ∀ x ∈ Icc 0 L, w x = y x) := by
  have e := enaka (mul_pos hE hI).ne' u t
  constructor
  · intro a b x hx
    have := (e x hx).2; rw [a, b, h0, k0] at this; linarith
  · intro a b x hx
    have c := (e L ⟨hL.le, le_rfl⟩).2
    rw [a, b, h0, k0] at c
    have d := (mul_eq_zero.1 (show (v 0 - z 0) * L = 0 by linarith)).resolve_right hL.ne'
    have := (e x hx).2; rw [d, h0, k0] at this; linarith
/-- pomozno – en sam pogoj w(0) = 0 rešitve ne določi: zasuk na členku je lahko karkoli -/
theorem prosti_zasuk {E I L : ℝ} {M w v : ℝ → ℝ} (u : Upog E I M L w v) (h0 : w 0 = 0) (c : ℝ) :
    Upog E I M L (fun x => w x + c * x) (fun x => v x + c) ∧ w 0 + c * 0 = 0 :=
  ⟨⟨fun x hx => (u.w' x hx).fun_add (((hasDerivAt_id' x).const_mul c).hasDerivWithinAt.congr_deriv (by ring)), fun x hx => (u.v' x hx).add_const c⟩, by rw [h0]; ring⟩
/-- Pogoja w(0) = 0 in w(L) = 0 določita upogibnico, sam w(0) = 0 pa zasuka na členku ne.
trditev: UNI-UMFS-MEH2/upogibnica#podpori
besedilo: »Iz tabele: $w(0) = 0$ in $w(L) = 0$; zasuka na členkih nista znana.« -/
theorem podpori {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) (h0 : w 0 = 0) (k0 : y 0 = 0) :
    (w L = 0 → y L = 0 → ∀ x ∈ Icc 0 L, w x = y x) ∧ ∀ c : ℝ, ∃ y z : ℝ → ℝ, Upog E I M L y z ∧ y 0 = 0 ∧ z 0 = c :=
  ⟨(enolicnost hE hI hL u t h0 k0).2, fun c => ⟨_, _, (prosti_zasuk u h0 (c - v 0)).1, (prosti_zasuk u h0 (c - v 0)).2, by ring⟩⟩
example := (podpori one_pos one_pos two_pos (prU 1 1 3 0 two_pos) (prU 1 1 3 0 two_pos) (pr0 1 1 3 0 two_pos) (pr0 1 1 3 0 two_pos)).1
  (prL 1 1 3 0 two_pos) (prL 1 1 3 0 two_pos) 1 ⟨by norm_num, by norm_num⟩
/-- Moment v konzoli s silo na koncu iz ravnovesja desnega dela.
trditev: UNI-UMFS-MEH2/upogibnica#b5-moment
besedilo: »Moment v prerezu $x$ je $M(x) = -F(L - x)$, saj napenja zgornja vlakna.« -/
theorem b5_moment {F L x : ℝ} (hF : 0 < F) (hx : x < L) : MK 0 F L x = -F * (L - x) ∧ MK 0 F L x < 0 := by
  have : MK 0 F L x = -F * (L - x) := by rw [MK_e]; ring
  exact ⟨this, by rw [this]; nlinarith [mul_pos hF (sub_pos.2 hx)]⟩
example := b5_moment (F := 5) (L := 2) (x := 1) (by norm_num) (by norm_num)
/-- Enačba za konzolo.
trditev: UNI-UMFS-MEH2/upogibnica#b5-enacba
besedilo: »$$E I\, w'' = F(L - x)$$« -/
theorem b5_enacba {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (h : Konzola E I 0 F L w v) :
    ∀ x ∈ Icc 0 L, HasDerivWithinAt w (v x) (Icc 0 L) x ∧ HasDerivWithinAt (fun x => E * I * v x) (F * (L - x)) (Icc 0 L) x := fun x hx =>
  ⟨h.u.w' x hx, ((h.u.v' x hx).const_mul (E * I)).congr_deriv (by rw [mul_div_cancel₀ _ (mul_pos hE hI).ne', MK_e]; ring)⟩
example := b5_enacba one_pos one_pos (kz_ex 1 1 0 5 2) 1 ⟨by norm_num, by norm_num⟩
/-- Splošna prva integracija; pogoj w'(0) = 0 da C₁ = 0.
trditev: UNI-UMFS-MEH2/upogibnica#b5-c1
besedilo: »Prva integracija in pogoj $w'(0) = 0$ dasta $C_1 = 0$:« -/
theorem b5_c1 {E I F L C : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I (MK 0 F L) L w v) :
    (∀ x ∈ Icc 0 L, E * I * v x = F * (L * x - x ^ 2 / 2) + E * I * v 0) ∧ ((∀ x ∈ Icc 0 L, E * I * v x = F * (L * x - x ^ 2 / 2) + C) → (v 0 = 0 ↔ C = 0)) := by
  have hK := (mul_pos hE hI).ne'
  refine ⟨fun x hx => ?_, fun k => ?_⟩
  · rw [(resi (a := 0) (b := -(F / 6)) (c := F * L / 2) hK u (fun x _ => by rw [MK_e]; ring) x hx).1]; ring
  · have := k 0 ⟨le_rfl, hL.le⟩
    constructor
    · intro h; rw [h] at this; linarith
    · intro h; exact (mul_eq_zero.1 (show E * I * v 0 = 0 by rw [this, h]; ring)).resolve_left hK
/-- pomozno -/ theorem c1_ex : ∀ x ∈ Icc (0 : ℝ) 2, 1 * 1 * rv (MK 0 5 2) (1 * 1) 0 x = 5 * (2 * x - x ^ 2 / 2) + 0 := fun x hx => by
  rw [((konz one_pos one_pos two_pos (kz_ex 1 1 0 5 2)).1 x hx).1]; ring
example := (b5_c1 one_pos one_pos two_pos (kzU 1 1 0 5 2)).2 c1_ex
/-- Zasuk konzole.
trditev: UNI-UMFS-MEH2/upogibnica#b5-zasuk
besedilo: »$$E I\, w' = F\left(L x - \frac{x^2}{2}\right)$$« -/
theorem b5_zasuk {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I 0 F L w v) :
    ∀ x ∈ Icc 0 L, E * I * v x = F * (L * x - x ^ 2 / 2) := fun x hx => by rw [((konz hE hI hL h).1 x hx).1]; ring
example := b5_zasuk one_pos one_pos two_pos (kz_ex 1 1 0 5 2) 1 ⟨by norm_num, by norm_num⟩
/-- Druga integracija; pogoj w(0) = 0 da C₂ = 0.
trditev: UNI-UMFS-MEH2/upogibnica#b5-c2
besedilo: »Druga integracija in pogoj $w(0) = 0$ dasta $C_2 = 0$:« -/
theorem b5_c2 {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (u : Upog E I (MK 0 F L) L w v) (hv : v 0 = 0) :
    (∀ x ∈ Icc 0 L, E * I * w x = F * (L * x ^ 2 / 2 - x ^ 3 / 6) + E * I * w 0) ∧ (w 0 = 0 ↔ E * I * w 0 = 0) := by
  have hK := (mul_pos hE hI).ne'
  refine ⟨fun x hx => ?_, by simp [hE.ne', hI.ne']⟩
  rw [(resi (a := 0) (b := -(F / 6)) (c := F * L / 2) hK u (fun x _ => by rw [MK_e]; ring) x hx).2, hv]; ring
example := (b5_c2 one_pos one_pos (kzU 1 1 0 5 2) (kzv 1 1 0 5 2)).1 1 ⟨by norm_num, by norm_num⟩
/-- Poves konzole.
trditev: UNI-UMFS-MEH2/upogibnica#b5-poves
besedilo: »$$E I\, w = F\left(\frac{L x^2}{2} - \frac{x^3}{6}\right)$$« -/
theorem b5_poves {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I 0 F L w v) :
    ∀ x ∈ Icc 0 L, E * I * w x = F * (L * x ^ 2 / 2 - x ^ 3 / 6) := fun x hx => by rw [((konz hE hI hL h).1 x hx).2]; ring
example := b5_poves one_pos one_pos two_pos (kz_ex 1 1 0 5 2) 1 ⟨by norm_num, by norm_num⟩
/-- pomozno -/ theorem konc {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    (w L = F * L ^ 3 / (3 * E * I) ∧ IsGreatest (w '' Icc 0 L) (F * L ^ 3 / (3 * E * I))) ∧
    v L = F * L ^ 2 / (2 * E * I) ∧ IsGreatest (v '' Icc 0 L) (F * L ^ 2 / (2 * E * I)) := by
  have hK := mul_pos hE hI
  obtain ⟨-, a, b⟩ := konz hE hI hL h
  have a : w L = F * L ^ 3 / (3 * E * I) := by rw [a, mul_assoc]; simp
  have b : v L = F * L ^ 2 / (2 * E * I) := by rw [b, mul_assoc]; simp
  have m : L ∈ Icc 0 L := ⟨hL.le, le_rfl⟩
  refine ⟨⟨a, a ▸ ⟨L, m, rfl⟩, ?_⟩, b, b ▸ ⟨L, m, rfl⟩, ?_⟩ <;> rintro _ ⟨x, hx, rfl⟩
  · rw [← a]
    refine le_of_mul_le_mul_left ?_ hK
    rw [b5_poves hE hI hL h x hx, b5_poves hE hI hL h L m]
    refine mul_le_mul_of_nonneg_left ?_ hF
    nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (mul_nonneg hL.le (sub_nonneg.2 hx.2)), mul_nonneg (sub_nonneg.2 hx.2) (mul_nonneg hL.le hx.1),
      mul_nonneg (sub_nonneg.2 hx.2) (mul_nonneg hx.1 (sub_nonneg.2 hx.2)), mul_nonneg (sub_nonneg.2 hx.2) (sq_nonneg L)]
  · rw [← b]
    refine le_of_mul_le_mul_left ?_ hK
    rw [b5_zasuk hE hI hL h x hx, b5_zasuk hE hI hL h L m]
    exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (L - x)]) hF
/-- Največja poves in zasuk sta na prostem koncu.
trditev: UNI-UMFS-MEH2/upogibnica#b5-konec
besedilo: »Na prostem koncu vstavimo $x = L$ in dobimo največji poves in zasuk:« -/
theorem b5_konec {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    IsGreatest (w '' Icc 0 L) (w L) ∧ IsGreatest (v '' Icc 0 L) (v L) := by
  have k := konc hE hI hL hF h
  rw [k.1.1, k.2.1]; exact ⟨k.1.2, k.2.2⟩
example := b5_konec (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)
/-- Največji poves konzole.
trditev: UNI-UMFS-MEH2/upogibnica#w-max
besedilo: »$$w_{\max} = \frac{F L^3}{3 E I}$$« -/
theorem w_max {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    IsGreatest (w '' Icc 0 L) (F * L ^ 3 / (3 * E * I)) := (konc hE hI hL hF h).1.2
example := w_max (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)
/-- Največji zasuk konzole.
trditev: UNI-UMFS-MEH2/upogibnica#phi-max
besedilo: »$$\varphi_{\max} = \frac{F L^2}{2 E I}$$« -/
theorem phi_max {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    IsGreatest (v '' Icc 0 L) (F * L ^ 2 / (2 * E * I)) := (konc hE hI hL hF h).2.2
example := phi_max (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)
/-- Podvojena dolžina: poves 8-krat (3 mm → 24 mm), zasuk 4-krat.
trditev: UNI-UMFS-MEH2/upogibnica#podvojena
besedilo: »Poves raste z $L^3$, torej $2^3 = 8$-krat: s $3\,\mathrm{mm}$ na $24\,\mathrm{mm}$. Zasuk raste z $L^2$, torej $4$-krat.« -/
theorem podvojena {E I F L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v)
    (h' : Konzola E I 0 F (2 * L) y z) : y (2 * L) = 2 ^ 3 * w L ∧ (2 ^ 3 : ℝ) = 8 ∧ z (2 * L) = 4 * v L ∧ (w L = 0.003 → y (2 * L) = 0.024) := by
  have a := konc hE hI hL hF h
  have b := konc hE hI (by linarith) hF h'
  have c : y (2 * L) = 2 ^ 3 * w L := by rw [a.1.1, b.1.1]; ring
  exact ⟨c, by norm_num, by rw [a.2.1, b.2.1]; ring, fun k => by rw [c, k]; norm_num⟩
example := (podvojena (F := 0.009) one_pos one_pos one_pos (by norm_num) (kz_ex 1 1 0 0.009 1) (kz_ex 1 1 0 0.009 (2 * 1))).2.2.2
  (by rw [(konc one_pos one_pos one_pos (by norm_num) (kz_ex 1 1 0 0.009 1)).1.1]; norm_num)

/-! ## Primeri -/
/-- Poves in zasuk prostega konca konzole.
trditev: UNI-UMFS-MEH2/upogibnica#p1-formula
besedilo: »$w_{\max} = \dfrac{F L^3}{3 E I}$, $\varphi_{\max} = \dfrac{F L^2}{2 E I}$« -/
theorem p1_formula {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    w L = F * L ^ 3 / (3 * E * I) ∧ v L = F * L ^ 2 / (2 * E * I) := ⟨(konc hE hI hL hF h).1.1, (konc hE hI hL hF h).2.1⟩
example := p1_formula (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)
/-- Upogibna togost antene.
trditev: UNI-UMFS-MEH2/upogibnica#p1-1
besedilo: »Upogibna togost: $E I = 7 \cdot 10^{10} \cdot 1{,}5 \cdot 10^{-7} = 1{,}05 \cdot 10^{4}\,\mathrm{N\,m^2}$« -/
theorem p1_1 : (7 * 10 ^ 10 * (1.5 * 10 ^ (-7 : ℤ)) : ℝ) = 1.05 * 10 ^ 4 := by norm_num
/-- pomozno -/ theorem antena {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2 w v) :
    w 1.2 = 50 * 1.728 / (3 * (1.05 * 10 ^ 4)) ∧ v 1.2 = 50 * 1.44 / (2 * (1.05 * 10 ^ 4)) := by
  have k := p1_formula (by norm_num) (by norm_num) (by norm_num) (by norm_num) h
  rw [k.1, k.2]; norm_num
/-- Poves konca antene.
trditev: UNI-UMFS-MEH2/upogibnica#p1-2
besedilo: »Poves: $w_{\max} = \dfrac{50 \cdot 1{,}728}{3 \cdot 1{,}05 \cdot 10^{4}} \approx 0{,}00274\,\mathrm{m}$, kjer je $1{,}2^3 = 1{,}728$.« -/
theorem p1_2 {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2 w v) :
    w 1.2 = 50 * 1.728 / (3 * (1.05 * 10 ^ 4)) ∧ |w 1.2 - 0.00274| < 0.000005 ∧ (1.2 ^ 3 : ℝ) = 1.728 := by
  rw [(antena h).1]; norm_num [abs_lt]
example := p1_2 (kz_ex (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2)
/-- Zasuk konca antene.
trditev: UNI-UMFS-MEH2/upogibnica#p1-3
besedilo: »Zasuk: $\varphi_{\max} = \dfrac{50 \cdot 1{,}44}{2 \cdot 1{,}05 \cdot 10^{4}} \approx 0{,}00343\,\mathrm{rad}$.« -/
theorem p1_3 {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2 w v) :
    v 1.2 = 50 * 1.44 / (2 * (1.05 * 10 ^ 4)) ∧ |v 1.2 - 0.00343| < 0.000005 := by rw [(antena h).2]; norm_num [abs_lt]
example := p1_3 (kz_ex (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2)
/-- Zasuk v stopinjah: z zaokroženo vrednostjo 0,00343 je 0,1965, z natančno 0,1964.
trditev: UNI-UMFS-MEH2/upogibnica#p1-4
besedilo: »V stopinjah: $0{,}00343 \cdot 180/\pi \approx 0{,}196^\circ$.« -/
theorem p1_4 {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2 w v) :
    |0.00343 * 180 / π - 0.1965| < 0.00005 ∧ |v 1.2 * 180 / π - 0.196| < 0.0005 := by
  have a := pi_gt_d6
  have b := pi_lt_d6
  have p := pi_pos
  rw [(antena h).2]
  constructor <;> rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p] <;> constructor <;> norm_num <;> linarith
example := p1_4 (kz_ex (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2)
/-- Odgovor.
trditev: UNI-UMFS-MEH2/upogibnica#p1-odgovor
besedilo: »Odgovor: konec antene se povesi za približno $2{,}74\,\mathrm{mm}$ in se nagne za $0{,}00343\,\mathrm{rad}$ (okrog $0{,}2^\circ$).« -/
theorem p1_odgovor {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2 w v) :
    |w 1.2 * 1000 - 2.74| < 0.005 ∧ |v 1.2 - 0.00343| < 0.000005 ∧ |v 1.2 * 180 / π - 0.2| < 0.005 := by
  have k := abs_lt.1 (p1_4 h).2
  exact ⟨by rw [(antena h).1]; norm_num [abs_lt], (p1_3 h).2, by rw [abs_lt]; constructor <;> linarith⟩
example := p1_odgovor (kz_ex (7 * 10 ^ 10) (1.5 * 10 ^ (-7 : ℤ)) 0 50 1.2)
/-- Moment prostoležečega nosilca z enakomerno obtežbo iz ravnovesja in enačba upogibnice.
trditev: UNI-UMFS-MEH2/upogibnica#p2-formula
besedilo: »$E I\, w'' = -M(x)$, $M(x) = \dfrac{q x (L - x)}{2}$; robna pogoja $w(0) = 0$, $w(L) = 0$« -/
theorem p2_formula {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    ∀ x ∈ Icc 0 L, HasDerivWithinAt (fun x => E * I * v x) (-MP q 0 A L x) (Icc 0 L) x ∧ MP q 0 A L x = q * x * (L - x) / 2 ∧ w 0 = 0 ∧ w L = 0 := fun x hx =>
  ⟨((h.u.v' x hx).const_mul (E * I)).congr_deriv (mul_div_cancel₀ _ (mul_pos hE hI).ne'), (pros_q hE hI hL h x hx).1, h.w0, h.wL⟩
example := p2_formula one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos) 1 ⟨by norm_num, by norm_num⟩
/-- Enačba; moment je med podporama pozitiven, drugi odvod negativen.
trditev: UNI-UMFS-MEH2/upogibnica#p2-1
besedilo: »$E I\, w'' = -\dfrac{q}{2}\left(L x - x^2\right)$. Moment je pozitiven, nosilec se usloči navzdol.« -/
theorem p2_1 {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v) :
    (∀ x ∈ Icc 0 L, HasDerivWithinAt (fun x => E * I * v x) (-(q / 2) * (L * x - x ^ 2)) (Icc 0 L) x) ∧ (∀ x ∈ Ioo 0 L, 0 < MP q 0 A L x) ∧ (w 0 + w L) / 2 < w (L / 2) := by
  have k := p2_formula hE hI hL h
  have p : ∀ x ∈ Ioo 0 L, 0 < MP q 0 A L x := fun x hx => by
    rw [(k x ⟨hx.1.le, hx.2.le⟩).2.1]; have := mul_pos (mul_pos hq hx.1) (sub_pos.2 hx.2); linarith
  exact ⟨fun x hx => (k x hx).1.congr_deriv (by rw [(k x hx).2.1]; ring), p, (konkavna hE hI hL h.u p).2.1⟩
example := (p2_1 (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos)).1 1 ⟨by norm_num, by norm_num⟩
/-- Prva integracija.
trditev: UNI-UMFS-MEH2/upogibnica#p2-2
besedilo: »Prva integracija: $E I\, w' = -\dfrac{q}{2}\left(\dfrac{L x^2}{2} - \dfrac{x^3}{3}\right) + C_1$.« -/
theorem p2_2 {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    ∃ C₁, ∀ x ∈ Icc 0 L, E * I * v x = -(q / 2) * (L * x ^ 2 / 2 - x ^ 3 / 3) + C₁ := ⟨_, fun x hx => (pros_q hE hI hL h x hx).2.1⟩
example := p2_2 one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos)
/-- Druga integracija z istim C₁.
trditev: UNI-UMFS-MEH2/upogibnica#p2-3
besedilo: »Druga: $E I\, w = -\dfrac{q}{2}\left(\dfrac{L x^3}{6} - \dfrac{x^4}{12}\right) + C_1 x + C_2$.« -/
theorem p2_3 {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    ∃ C₁ C₂, ∀ x ∈ Icc 0 L, E * I * v x = -(q / 2) * (L * x ^ 2 / 2 - x ^ 3 / 3) + C₁ ∧ E * I * w x = -(q / 2) * (L * x ^ 3 / 6 - x ^ 4 / 12) + C₁ * x + C₂ :=
  ⟨_, _, fun x hx => (pros_q hE hI hL h x hx).2⟩
example := p2_3 one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos)
/-- Konstanti iz robnih pogojev.
trditev: UNI-UMFS-MEH2/upogibnica#p2-4
besedilo: »Iz $w(0) = 0$ sledi $C_2 = 0$. Iz $w(L) = 0$ sledi $-\dfrac{q L^4}{24} + C_1 L = 0$, torej $C_1 = \dfrac{q L^3}{24}$.« -/
theorem p2_4 {E I q A B L C₁ C₂ : ℝ} {w v : ℝ → ℝ} (hL : 0 < L) (h : Prosto E I q 0 A B L w v)
    (k : ∀ x ∈ Icc 0 L, E * I * w x = -(q / 2) * (L * x ^ 3 / 6 - x ^ 4 / 12) + C₁ * x + C₂) : C₂ = 0 ∧ -(q * L ^ 4 / 24) + C₁ * L = 0 ∧ C₁ = q * L ^ 3 / 24 := by
  have a := k 0 ⟨le_rfl, hL.le⟩
  have b := k L ⟨hL.le, le_rfl⟩
  rw [h.w0] at a
  rw [h.wL] at b
  have c : C₂ = 0 := by linarith
  have d : -(q * L ^ 4 / 24) + C₁ * L = 0 := by rw [c] at b; linarith
  exact ⟨c, d, mul_right_cancel₀ hL.ne' (by linarith)⟩
/-- pomozno -/ theorem p24_ex : ∀ x ∈ Icc (0 : ℝ) 2, 1 * 1 * rw' (MP 3 0 (3 * 2 / 2 + 0 / 2) 2) (1 * 1) (cc 1 1 3 0 2) x =
    -(3 / 2) * (2 * x ^ 3 / 6 - x ^ 4 / 12) + 1 * 1 * rv (MP 3 0 (3 * 2 / 2 + 0 / 2) 2) (1 * 1) (cc 1 1 3 0 2) 0 * x + 1 * 1 * rw' (MP 3 0 (3 * 2 / 2 + 0 / 2) 2) (1 * 1) (cc 1 1 3 0 2) 0 :=
  fun x hx => (pros_q one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos) x hx).2.2
example := p2_4 two_pos (pr_ex 1 1 3 0 two_pos) p24_ex
/-- pomozno -/ theorem pros_qf {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    w (L / 2) = 5 * q * L ^ 4 / (384 * E * I) ∧ v 0 = q * L ^ 3 / (24 * E * I) ∧ v (L / 2) = 0 := by
  have k := pros hE hI hL h
  exact ⟨by rw [k.2.2.2.1, mul_assoc 384]; simp, by rw [k.2.2.1, mul_assoc 24]; simp, k.2.1⟩
/-- Poves na sredini in zasuk ob podpori.
trditev: UNI-UMFS-MEH2/upogibnica#p2-5
besedilo: »Pri $x = L/2$: $E I\, w = -\dfrac{q L^4}{128} + \dfrac{q L^4}{48} = \dfrac{5 q L^4}{384}$. Zasuk ob podpori je $\varphi(0) = \dfrac{C_1}{E I} = \dfrac{q L^3}{24 E I}$.« -/
theorem p2_5 {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    E * I * w (L / 2) = -(q * L ^ 4 / 128) + q * L ^ 4 / 48 ∧ -(q * L ^ 4 / 128) + q * L ^ 4 / 48 = 5 * q * L ^ 4 / 384 ∧
    v 0 = q * L ^ 3 / 24 / (E * I) ∧ v 0 = q * L ^ 3 / (24 * E * I) := by
  have k := pros_qf hE hI hL h
  refine ⟨by rw [k.1]; field_simp; ring, by ring, by rw [k.2.1]; field_simp, k.2.1⟩
example := p2_5 one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos)
/-- Togost jeklenega nosilca.
trditev: UNI-UMFS-MEH2/upogibnica#p2-6
besedilo: »Številke: $E I = 2{,}1 \cdot 10^{11} \cdot 8{,}69 \cdot 10^{-6} = 1{,}8249 \cdot 10^{6}\,\mathrm{N\,m^2}$.« -/
theorem p2_6 : (2.1 * 10 ^ 11 * (8.69 * 10 ^ (-6 : ℤ)) : ℝ) = 1.8249 * 10 ^ 6 := by norm_num
/-- Številke za poves in zasuk.
trditev: UNI-UMFS-MEH2/upogibnica#p2-7
besedilo: »$w = \dfrac{5 \cdot 2000 \cdot 256}{384 \cdot 1{,}8249 \cdot 10^{6}} \approx 0{,}00365\,\mathrm{m}$ in $\varphi(0) = \dfrac{2000 \cdot 64}{24 \cdot 1{,}8249 \cdot 10^{6}} \approx 0{,}00292\,\mathrm{rad}$.« -/
theorem p2_7 {A B : ℝ} {w v : ℝ → ℝ} (h : Prosto (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 2000 0 A B 4 w v) :
    w 2 = 5 * 2000 * 256 / (384 * (1.8249 * 10 ^ 6)) ∧ |w 2 - 0.00365| < 0.000005 ∧ v 0 = 2000 * 64 / (24 * (1.8249 * 10 ^ 6)) ∧ |v 0 - 0.00292| < 0.000005 := by
  have k := pros_qf (by norm_num) (by norm_num) (by norm_num) h
  rw [show (4 / 2 : ℝ) = 2 by norm_num] at k
  rw [k.1, k.2.1]; norm_num [abs_lt]
example := p2_7 (pr_ex (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 2000 0 (L := 4) (by norm_num))
/-- Odgovor.
trditev: UNI-UMFS-MEH2/upogibnica#p2-odgovor
besedilo: »Odgovor: nosilec se na sredini povesi za približno $3{,}65\,\mathrm{mm}$, ob podpori se zasuka za približno $0{,}0029\,\mathrm{rad}$.« -/
theorem p2_odgovor {A B : ℝ} {w v : ℝ → ℝ} (h : Prosto (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 2000 0 A B 4 w v) :
    |w 2 * 1000 - 3.65| < 0.005 ∧ |v 0 - 0.0029| < 0.00005 := by
  rw [(p2_7 h).1, (p2_7 h).2.2.1]; norm_num [abs_lt]
example := p2_odgovor (pr_ex (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 2000 0 (L := 4) (by norm_num))
/-- Potrebni I pri danem povesu; manjši I bi dal večji poves.
trditev: UNI-UMFS-MEH2/upogibnica#p3-formula
besedilo: »$F = m\, g_L$, $w_{\max} = \dfrac{F L^3}{3 E I}$, torej $I = \dfrac{F L^3}{3 E\, w_{\max}}$« -/
theorem p3_formula {E I m g L wm : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hm : 0 < m) (hg : 0 < g) (hw : 0 < wm) (h : Konzola E I 0 (m * g) L w v) :
    w L = m * g * L ^ 3 / (3 * E * I) ∧ (w L = wm ↔ I = m * g * L ^ 3 / (3 * E * wm)) ∧ (w L ≤ wm ↔ m * g * L ^ 3 / (3 * E * wm) ≤ I) := by
  have k := (p1_formula hE hI hL (mul_pos hm hg).le h).1
  rw [k]
  refine ⟨rfl, ?_, ?_⟩
  · rw [div_eq_iff (by positivity), eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · rw [div_le_iff₀ (by positivity), div_le_iff₀ (by positivity)]; constructor <;> intro h <;> linarith
example := p3_formula (wm := 1) (m := 12) (g := 1.62) one_pos one_pos two_pos (by norm_num) (by norm_num) one_pos (kz_ex 1 1 0 (12 * 1.62) 2)
/-- Teža kamere na Luni.
trditev: UNI-UMFS-MEH2/upogibnica#p3-1
besedilo: »Sila kamere na Luni: $F = 12 \cdot 1{,}62 = 19{,}44\,\mathrm{N}$.« -/
theorem p3_1 : (12 * 1.62 : ℝ) = 19.44 := by norm_num
/-- Najmanjši I.
trditev: UNI-UMFS-MEH2/upogibnica#p3-3
besedilo: »$I = \dfrac{19{,}44 \cdot 8}{3 \cdot 7 \cdot 10^{10} \cdot 0{,}001} \approx 7{,}41 \cdot 10^{-7}\,\mathrm{m^4}$, kar je približno $74{,}1\,\mathrm{cm^4}$.« -/
theorem p3_3 {I : ℝ} {w v : ℝ → ℝ} (hI : 0 < I) (h : Konzola (7 * 10 ^ 10) I 0 (12 * 1.62) 2 w v) :
    (w 2 ≤ 0.001 ↔ 19.44 * 8 / (3 * (7 * 10 ^ 10) * 0.001) ≤ I) ∧ |(19.44 * 8 / (3 * (7 * 10 ^ 10) * 0.001) : ℝ) - 7.41 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧
    |(19.44 * 8 / (3 * (7 * 10 ^ 10) * 0.001) : ℝ) * 100 ^ 4 - 74.1| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [(p3_formula (by norm_num) hI (by norm_num) (by norm_num) (by norm_num) (by norm_num) h).2.2]; norm_num
example := p3_3 one_pos (kz_ex (7 * 10 ^ 10) 1 0 (12 * 1.62) 2)
/-- Isti drog na Zemlji.
trditev: UNI-UMFS-MEH2/upogibnica#p3-zemlja
besedilo: »Poves je premo sorazmeren s silo, ta pa z $g$. Razmerje je $9{,}81/1{,}62 \approx 6{,}06$, zato je poves na Zemlji približno $6{,}06\,\mathrm{mm}$. Preizkus na Zemlji zato ne sme zahtevati meje $1\,\mathrm{mm}$.« -/
theorem p3_zemlja {E I L g g' : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hg : 0 < g) (hg' : 0 < g') (h : Konzola E I 0 (12 * g) L w v)
    (h' : Konzola E I 0 (12 * g') L y z) : y L = g' / g * w L ∧ |(9.81 / 1.62 : ℝ) - 6.06| < 0.005 ∧
    (g = 1.62 → g' = 9.81 → w L = 0.001 → |y L * 1000 - 6.06| < 0.005 ∧ 0.001 < y L) := by
  have e : y L = g' / g * w L := by
    rw [(p1_formula hE hI hL (by linarith) h).1, (p1_formula hE hI hL (by linarith) h').1]; field_simp
  refine ⟨e, by norm_num [abs_lt], fun a b c => ?_⟩
  rw [e, a, b, c]; norm_num [abs_lt]
/-- pomozno -/ theorem p3_w : rw' (MK 0 (12 * 1.62) 1) (1 * 6480) 0 1 = 0.001 := by
  rw [(p1_formula one_pos (by norm_num) one_pos (by norm_num) (kz_ex 1 6480 0 (12 * 1.62) 1)).1]; norm_num
example := (p3_zemlja one_pos (by norm_num) one_pos (by norm_num) (by norm_num) (kz_ex 1 6480 0 (12 * 1.62) 1) (kz_ex 1 6480 0 (12 * 9.81) 1)).2.2 rfl rfl p3_w

/-! ## Pogoste napake in povzetek -/
/-- Dvakratna dolžina: pri sili 8-krat, pri obtežbi 16-krat.
trditev: UNI-UMFS-MEH2/upogibnica#n-dvakrat
besedilo: »Pri sili na koncu poves raste z $L^3$, pri enakomerni obtežbi celo z $L^4$« -/
theorem n_dvakrat {E I q F L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q F L w v) (h' : Konzola E I q F (2 * L) y z) :
    (F = 0 → w L = q * L ^ 4 / (8 * (E * I)) ∧ y (2 * L) = 2 ^ 4 * w L) ∧ (q = 0 → w L = F * L ^ 3 / (3 * (E * I)) ∧ y (2 * L) = 2 ^ 3 * w L) := by
  rw [(konz hE hI hL h).2.1, (konz hE hI (by linarith) h').2.1]
  constructor <;> rintro rfl <;> constructor <;> ring
example := (n_dvakrat one_pos one_pos one_pos (kz_ex 1 1 3 0 1) (kz_ex 1 1 3 0 (2 * 1))).1 rfl
example := (n_dvakrat one_pos one_pos one_pos (kz_ex 1 1 0 5 1) (kz_ex 1 1 0 5 (2 * 1))).2 rfl
/-- Pogoj w'(0) = 0 na členku ni združljiv z obtežbo; na simetrijski osi velja.
trditev: UNI-UMFS-MEH2/upogibnica#n-clenek
besedilo: »**Zasuk na členkasti podpori je nič.** Kdor tako misli, pri prostoležečem nosilcu postavi $w'(0) = 0$. Členek se prosto vrti, zato velja le $w = 0$. Pogoj $w' = 0$ velja samo na togem vpetju ali na simetrijski osi.« -/
theorem n_clenek {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v) :
    w 0 = 0 ∧ 0 < v 0 ∧ v (L / 2) = 0 ∧ ∀ y z, Konzola E I q 0 L y z → z 0 = 0 := by
  have := mul_pos hE hI
  exact ⟨h.w0, by rw [(pros_qf hE hI hL h).2.1, mul_assoc]; positivity, (pros_qf hE hI hL h).2.2, fun _ _ k => k.v0⟩
example := (n_clenek (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos)).2.2.2 _ _ (kz_ex 1 1 3 0 2)
/-- Z enačbo EI w'' = +M (torej z momentom −M) dobiš poves navzgor.
trditev: UNI-UMFS-MEH2/upogibnica#n-predznak
besedilo: »Če zapišeš $E I\, w'' = +M$ ob $w$ navzdol, dobiš poves navzgor« -/
theorem n_predznak {E I q F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (hF : 0 ≤ F) (u : Upog E I (fun x => -MK q F L x) L w v)
    (h0 : w 0 = 0) (h1 : v 0 = 0) : (∀ y z, Konzola E I q F L y z → ∀ x ∈ Icc 0 L, w x = -y x) ∧ w L < 0 := by
  have k : Konzola E I (-q) (-F) L w v := ⟨by rwa [show MK (-q) (-F) L = fun x => -MK q F L x from funext fun x => by rw [MK_e, MK_e]; ring], h0, h1⟩
  have hK := mul_pos hE hI
  refine ⟨fun y z h x hx => mul_left_cancel₀ hK.ne' ?_, ?_⟩
  · have a := ((konz hE hI hL k).1 x hx).2
    have b := ((konz hE hI hL h).1 x hx).2
    linarith
  · have p : 0 < q * L ^ 4 / (8 * (E * I)) := by positivity
    have r : 0 ≤ F * L ^ 3 / (3 * (E * I)) := by positivity
    have e : w L = -(q * L ^ 4 / (8 * (E * I)) + F * L ^ 3 / (3 * (E * I))) := by rw [(konz hE hI hL k).2.1]; ring
    linarith
/-- pomozno -/ theorem np_ex : Upog 1 1 (fun x => -MK 3 0 2 x) 2 (rw' (MK (-3) 0 2) (1 * 1) 0) (rv (MK (-3) 0 2) (1 * 1) 0) := by
  rw [show (fun x => -MK 3 0 2 x) = MK (-3) 0 2 from funext fun x => by rw [MK_e, MK_e]; ring]; exact (kzU 1 1 (-3) 0 2)
example := (n_predznak (q := 3) (F := 0) one_pos one_pos two_pos (by norm_num) le_rfl np_ex (kz0 1 1 (-3) 0 2) (kzv 1 1 (-3) 0 2)).1 _ _ (kz_ex 1 1 3 0 2)
/-- En radian je približno 57 stopinj.
trditev: UNI-UMFS-MEH2/upogibnica#n-stopinje
besedilo: »**Zasuk v stopinjah.** Formula da zasuk v radianih. Kdor ga razume kot stopinje, ga podceni za faktor $57$.« -/
theorem n_stopinje (φ : ℝ) : φ * 180 / π = 180 / π * φ ∧ |180 / π - 57| < 0.5 := by
  have p := pi_pos
  refine ⟨by ring, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> linarith [pi_gt_d6, pi_lt_d6]
/-- Ukrivljenost iz upogiba in linearizirana enačba za položno os.
trditev: UNI-UMFS-MEH2/upogibnica#pov-enacba
besedilo: »Iz upogiba: $1/\rho = M/(E I)$; za položno os velja diferencialna enačba upogibnice $E I\, w'' = -M(x)$ ($w$ navzdol).« -/
theorem pov_enacba {E I ρ M w1 w2 s : ℝ} (hE : 0 < E) (hI : 0 < I) (h : ∀ y : ℝ, E * (y / ρ) = M * y / I) (hκ : 1 / ρ = -w2 / (1 + w1 ^ 2) ^ (3 / 2 : ℝ))
    (hs : |w1| ≤ s) : 1 / ρ = M / (E * I) ∧ |E * I * w2 - -M| ≤ ((1 + s ^ 2) ^ (3 / 2 : ℝ) - 1) * |M| :=
  ⟨vlakno hE h, (enacba hE hI ((vlakno hE h).symm.trans hκ) hs).1⟩
example := pov_enacba (E := 1) (I := 1) (ρ := 1) (M := 1) (w1 := 0) (w2 := -1) (s := 0) one_pos one_pos (fun y => by ring) (by norm_num) (by norm_num)
/-- Dve konstanti, ki ju določita robna pogoja vpetja (C₁ = C₂ = 0) ali členkov.
trditev: UNI-UMFS-MEH2/upogibnica#pov-robni
besedilo: »Dve integraciji dasta $C_1$, $C_2$; določita ju robna pogoja: vpetje $w = 0$, $w' = 0$; členek $w = 0$.« -/
theorem pov_robni {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) :
    (∃ C₁ C₂, ∀ x ∈ Icc 0 L, v x = z x + C₁ ∧ w x = y x + C₁ * x + C₂) ∧ (w 0 = 0 → y 0 = 0 → v 0 = 0 → z 0 = 0 → ∀ x ∈ Icc 0 L, w x = y x) ∧
    (w 0 = 0 → y 0 = 0 → w L = 0 → y L = 0 → ∀ x ∈ Icc 0 L, w x = y x) := by
  refine ⟨⟨v 0 - z 0, w 0 - y 0, fun x hx => ?_⟩, fun a b => (enolicnost hE hI hL u t a b).1, fun a b => (enolicnost hE hI hL u t a b).2⟩
  have := enaka (mul_pos hE hI).ne' u t x hx
  constructor <;> linarith [this.1, this.2]
example := (pov_robni one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2)).2.1 (kz0 1 1 0 5 2) (kz0 1 1 0 5 2) (kzv 1 1 0 5 2) (kzv 1 1 0 5 2) 1
  ⟨by norm_num, by norm_num⟩
example := (pov_robni one_pos one_pos two_pos (prU 1 1 3 0 two_pos) (prU 1 1 3 0 two_pos)).2.2 (pr0 1 1 3 0 two_pos) (pr0 1 1 3 0 two_pos)
  (prL 1 1 3 0 two_pos) (prL 1 1 3 0 two_pos) 1 ⟨by norm_num, by norm_num⟩
/-- Povzetek: konzola.
trditev: UNI-UMFS-MEH2/upogibnica#pov-konzola
besedilo: »Konzola s silo na koncu: $w_{\max} = F L^3/(3 E I)$, $\varphi_{\max} = F L^2/(2 E I)$.« -/
theorem pov_konzola {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v) :
    IsGreatest (w '' Icc 0 L) (F * L ^ 3 / (3 * E * I)) ∧ IsGreatest (v '' Icc 0 L) (F * L ^ 2 / (2 * E * I)) := ⟨w_max hE hI hL hF h, phi_max hE hI hL hF h⟩
example := pov_konzola (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)
/-- Povzetek: prostoležeči nosilec.
trditev: UNI-UMFS-MEH2/upogibnica#pov-prosto
besedilo: »Prostoležeči nosilec s $q$: $w(L/2) = 5 q L^4/(384 E I)$, $\varphi(0) = q L^3/(24 E I)$.« -/
theorem pov_prosto {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q 0 A B L w v) :
    w (L / 2) = 5 * q * L ^ 4 / (384 * E * I) ∧ v 0 = q * L ^ 3 / (24 * E * I) := ⟨(pros_qf hE hI hL h).1, (pros_qf hE hI hL h).2.1⟩
example := pov_prosto one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos)
/-- V vsaki točki nosilca, vpetega (w = w' = 0) ali podprtega na krajiščih: k-krat večja obtežba da k-krat večji moment (in reakciji) ter k-krat večji poves,
k-krat večji produkt EI (poljubna E' in I') pa pri istem momentu k-krat manjšega.
trditev: UNI-UMFS-MEH2/upogibnica#pov-sorazmerje
besedilo: »Poves je sorazmeren z obtežbo in obratno sorazmeren z $E I$« -/
theorem pov_sorazmerje {E I E' I' L k : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hk : 0 < k) (u : Upog E I M L w v)
    (h : (w 0 = 0 ∧ v 0 = 0 ∧ y 0 = 0 ∧ z 0 = 0) ∨ (w 0 = 0 ∧ w L = 0 ∧ y 0 = 0 ∧ y L = 0)) :
    (Upog E I (fun x => k * M x) L y z → ∀ x ∈ Icc 0 L, y x = k * w x) ∧ (Upog E' I' M L y z → E' * I' = k * (E * I) → ∀ x ∈ Icc 0 L, y x = w x / k) ∧
    ∀ q F A B x, MK (k * q) (k * F) L x = k * MK q F L x ∧ MP (k * q) (k * F) (k * A) L x = k * MP q F A L x ∧ (Ravn q F A B L → Ravn (k * q) (k * F) (k * A) (k * B) L) := by
  have hK := mul_pos hE hI
  have e : ∀ {E I c : ℝ} {N : ℝ → ℝ}, E * I ≠ 0 → Upog E I N L y z → Upog E I N L (fun x => c * w x) (fun x => c * v x) → ∀ x ∈ Icc 0 L, y x = c * w x := by
    intro E I c N hK a b x hx
    have r := enaka hK a b
    have p := (r x hx).2
    rcases h with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · simp only [h1, h2, h3, h4, mul_zero, sub_self, zero_mul, add_zero] at p; linarith
    · have s := (r L ⟨hL.le, le_rfl⟩).2
      simp only [h1, h2, h3, h4, mul_zero, sub_self, add_zero] at s p
      rw [(mul_eq_zero.1 s.symm).resolve_right hL.ne'] at p; linarith
  refine ⟨fun a => e hK.ne' a ⟨fun x hx => (u.w' x hx).const_mul k, fun x hx => ((u.v' x hx).const_mul k).congr_deriv (by ring)⟩, fun a g x hx => ?_, fun q F A B x => ⟨?_, ?_, fun r => ?_⟩⟩
  · rw [e (c := k⁻¹) (by rw [g]; positivity) a ⟨fun x hx => (u.w' x hx).const_mul k⁻¹, fun x hx => ((u.v' x hx).const_mul k⁻¹).congr_deriv (by rw [g]; field_simp)⟩ x hx]
    field_simp
  · rw [MK_e, MK_e]; ring
  · rw [MP_e, MP_e]; split_ifs <;> ring
  · obtain ⟨rfl, rfl⟩ := (Ravn_e hL).1 r
    exact (Ravn_e hL).2 ⟨by ring, by ring⟩
example := (pov_sorazmerje (E' := 1) (I' := 1) (k := 2) one_pos one_pos two_pos two_pos (kzU 1 1 3 5 2) (Or.inl ⟨kz0 1 1 3 5 2, kzv 1 1 3 5 2, kz0 1 1 (2 * 3) (2 * 5) 2, kzv 1 1 (2 * 3) (2 * 5) 2⟩)).1
  (by rw [show (fun x => 2 * MK 3 5 2 x) = MK (2 * 3) (2 * 5) 2 from funext fun x => by rw [MK_e, MK_e]; ring]; exact kzU 1 1 (2 * 3) (2 * 5) 2)
example := (pov_sorazmerje (E' := 2) (I' := 3) (k := 6) one_pos one_pos two_pos (by norm_num) (prU 1 1 3 0 two_pos)
  (Or.inr ⟨pr0 1 1 3 0 two_pos, prL 1 1 3 0 two_pos, pr0 2 3 3 0 two_pos, prL 2 3 3 0 two_pos⟩)).2.1 (prU 2 3 3 0 two_pos) (by norm_num)

/-! ## Za izpit -/
/-- Zveza 1/ρ = M/(EI) z izpeljavo; EI je moment na enoto ukrivljenosti.
trditev: UNI-UMFS-MEH2/upogibnica#izp-ukr
besedilo: »zvezo $1/\rho = M/(E I)$ z izpeljavo in pomen upogibne togosti $E I$;« -/
theorem izp_ukr {E I ρ M : ℝ} (hE : 0 < E) (hI : 0 < I) (h : ∀ y : ℝ, E * (y / ρ) = M * y / I) : 1 / ρ = M / (E * I) ∧ M = E * I * (1 / ρ) := by
  refine ⟨vlakno hE h, ?_⟩
  rw [vlakno hE h, mul_div_cancel₀ _ (mul_pos hE hI).ne']
example := izp_ukr (E := 2) (I := 1) (ρ := 1) (M := 2) (by norm_num) (by norm_num) vl_ex
/-- Enačba, predznak in vloga majhnih zasukov.
trditev: UNI-UMFS-MEH2/upogibnica#izp-enacba
besedilo: »diferencialno enačbo upogibnice $E I\, w'' = -M(x)$, njen predznak in predpostavko majhnih zasukov;« -/
theorem izp_enacba {E I M w1 w2 s : ℝ} (hE : 0 < E) (hI : 0 < I) (h : M / (E * I) = -w2 / (1 + w1 ^ 2) ^ (3 / 2 : ℝ)) (hs : |w1| ≤ s) :
    |E * I * w2 - -M| ≤ ((1 + s ^ 2) ^ (3 / 2 : ℝ) - 1) * |M| ∧ (0 < M ↔ w2 < 0) := ⟨(enacba hE hI h hs).1, (polozna (mul_pos hE hI) h hs).1⟩
example := izp_enacba (E := 1) (I := 1) (M := 1) (w1 := 0) (w2 := -1) (s := 0) one_pos one_pos (by norm_num) (by norm_num)
/-- Moment na členkih in na prostem koncu je nič, ob vpetju pa ne; v simetričnem nosilcu je zasuk na sredini nič.
trditev: UNI-UMFS-MEH2/upogibnica#izp-robni
besedilo: »robne pogoje za togo vpetje, členkasto podporo in prosti konec ter pogoj $w' = 0$ na simetrijski osi;« -/
theorem izp_robni {E I q F A B L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 < F) (hq : 0 ≤ q) (h : Prosto E I q F A B L w v)
    (k : Konzola E I q F L y z) : (w 0 = 0 ∧ MP q F A L 0 = 0 ∧ w L = 0 ∧ MP q F A L L = 0 ∧ v (L / 2) = 0) ∧ y 0 = 0 ∧ z 0 = 0 ∧ MK q F L 0 ≠ 0 ∧ MK q F L L = 0 := by
  have a := pros hE hI hL h
  refine ⟨⟨h.w0, ?_, h.wL, ?_, a.2.1⟩, k.w0, k.v0, ?_, by rw [MK_e]; ring⟩
  · rw [MP_e, ite_eq_right (by linarith)]; ring
  · rw [MP_e, ite_eq_left (by linarith), a.1.1]; ring
  · rw [MK_e]
    have : 0 < F * L := mul_pos hF hL
    have : 0 ≤ q * L ^ 2 := by positivity
    intro e; linarith
example := izp_robni (q := 3) (F := 5) one_pos one_pos two_pos (by norm_num) (by norm_num) (pr_ex 1 1 3 5 two_pos) (kz_ex 1 1 3 5 2)
/-- Tri formule.
trditev: UNI-UMFS-MEH2/upogibnica#izp-formule
besedilo: »izpeljavo $w_{\max} = F L^3/(3 E I)$ in $\varphi_{\max} = F L^2/(2 E I)$ za konzolo ter $w(L/2) = 5 q L^4/(384 E I)$ za prostoležeči nosilec;« -/
theorem izp_formule {E I q F A B L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 ≤ F) (h : Konzola E I 0 F L w v)
    (k : Prosto E I q 0 A B L y z) : IsGreatest (w '' Icc 0 L) (F * L ^ 3 / (3 * E * I)) ∧ IsGreatest (v '' Icc 0 L) (F * L ^ 2 / (2 * E * I)) ∧
    y (L / 2) = 5 * q * L ^ 4 / (384 * E * I) := ⟨w_max hE hI hL hF h, phi_max hE hI hL hF h, (pov_prosto hE hI hL k).1⟩
example := izp_formule (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2) (pr_ex 1 1 3 0 two_pos)
/-- Superpozicija: vsota povesov reši enačbo za vsoto momentov, robni pogoji se ohranijo; za konzolo in nosilec na podporah.
trditev: UNI-UMFS-MEH2/upogibnica#superpozicija
besedilo: »načelo superpozicije in zakaj velja.« -/
theorem superpozicija {E I L q F r G : ℝ} {M N w v y z : ℝ → ℝ} (u : Upog E I M L w v) (t : Upog E I N L y z) :
    Upog E I (fun x => M x + N x) L (fun x => w x + y x) (fun x => v x + z x) ∧ (w 0 = 0 → y 0 = 0 → w 0 + y 0 = 0) ∧ (v 0 = 0 → z 0 = 0 → v 0 + z 0 = 0) ∧
    (w L = 0 → y L = 0 → w L + y L = 0) ∧ ∀ x, MK (q + r) (F + G) L x = MK q F L x + MK r G L x := by
  have s := sestej 1 u t
  simp only [one_mul] at s
  exact ⟨s, fun a b => by rw [a, b, add_zero], fun a b => by rw [a, b, add_zero], fun a b => by rw [a, b, add_zero], fun x => by rw [MK_e, MK_e, MK_e]; ring⟩
example := (superpozicija (q := 1) (F := 1) (r := 1) (G := 1) (kzU 1 1 3 0 2) (kzU 1 1 0 5 2)).2.1 (kz0 1 1 3 0 2) (kz0 1 1 0 5 2)
example := (superpozicija (q := 1) (F := 1) (r := 1) (G := 1) (kzU 1 1 3 0 2) (kzU 1 1 0 5 2)).2.2.1 (kzv 1 1 3 0 2) (kzv 1 1 0 5 2)
example := (superpozicija (q := 1) (F := 1) (r := 1) (G := 1) (prU 1 1 3 0 two_pos) (prU 1 1 0 5 two_pos)).2.2.2.1 (prL 1 1 3 0 two_pos) (prL 1 1 0 5 two_pos)

/-! ## Naloga 1 -/
/-- Moment zaradi obtežbe desno od prereza: rezultanta q(L − x) na ročici (L − x)/2.
trditev: UNI-UMFS-MEH2/upogibnica#d1-1
besedilo: »Desno od prereza $x$ leži obtežba $q(L - x)$ s prijemališčem na razdalji $\dfrac{L - x}{2}$, zato je $M(x) = -\dfrac{q (L - x)^2}{2}$ (napeta so zgornja vlakna« -/
theorem d1_1 {q L x : ℝ} (hq : 0 < q) (hx : x < L) : (∫ _t in x..L, q) = q * (L - x) ∧ MK q 0 L x = -(q * (L - x) * ((L - x) / 2)) ∧
    MK q 0 L x = -(q * (L - x) ^ 2 / 2) ∧ MK q 0 L x < 0 := by
  have e : MK q 0 L x = -(q * (L - x) ^ 2 / 2) := by rw [MK_e]; ring
  have : 0 < q * (L - x) ^ 2 := mul_pos hq (pow_pos (sub_pos.2 hx) 2)
  exact ⟨by simp [mul_comm], by rw [e]; ring, e, by rw [e]; linarith⟩
example := d1_1 (q := 6) (L := 1.5) (x := 1) (by norm_num) (by norm_num)
/-- Enačba upogibnice.
trditev: UNI-UMFS-MEH2/upogibnica#d1-2
besedilo: »Enačba upogibnice: $E I\, w'' = \dfrac{q (L - x)^2}{2}$.« -/
theorem d1_2 {E I q L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (h : Konzola E I q 0 L w v) :
    ∀ x ∈ Icc 0 L, HasDerivWithinAt (fun x => E * I * v x) (q * (L - x) ^ 2 / 2) (Icc 0 L) x := fun x hx =>
  ((h.u.v' x hx).const_mul (E * I)).congr_deriv (by rw [mul_div_cancel₀ _ (mul_pos hE hI).ne', MK_e]; ring)
example := d1_2 one_pos one_pos (kz_ex 1 1 3 0 2) 1 ⟨by norm_num, by norm_num⟩
/-- Prva integracija in C₁.
trditev: UNI-UMFS-MEH2/upogibnica#d1-3
besedilo: »Prva integracija: $E I\, w' = -\dfrac{q (L - x)^3}{6} + C_1$. Iz $w'(0) = 0$ sledi $C_1 = \dfrac{q L^3}{6}$.« -/
theorem d1_3 {E I q L C₁ : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q 0 L w v) :
    (∀ x ∈ Icc 0 L, E * I * v x = -(q * (L - x) ^ 3 / 6) + C₁) ↔ C₁ = q * L ^ 3 / 6 := by
  constructor
  · intro k
    have := k 0 ⟨le_rfl, hL.le⟩
    rw [h.v0] at this; ring_nf at this ⊢; linarith
  · rintro rfl x hx; rw [((konz hE hI hL h).1 x hx).1]; ring
example := (d1_3 one_pos one_pos two_pos (kz_ex 1 1 3 0 2)).2 rfl 1 ⟨by norm_num, by norm_num⟩
/-- Druga integracija in C₂.
trditev: UNI-UMFS-MEH2/upogibnica#d1-4
besedilo: »Druga integracija: $E I\, w = \dfrac{q (L - x)^4}{24} + \dfrac{q L^3}{6}\,x + C_2$. Iz $w(0) = 0$ sledi $C_2 = -\dfrac{q L^4}{24}$.« -/
theorem d1_4 {E I q L C₂ : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q 0 L w v) :
    (∀ x ∈ Icc 0 L, E * I * w x = q * (L - x) ^ 4 / 24 + q * L ^ 3 / 6 * x + C₂) ↔ C₂ = -(q * L ^ 4 / 24) := by
  constructor
  · intro k
    have := k 0 ⟨le_rfl, hL.le⟩
    rw [h.w0] at this; ring_nf at this ⊢; linarith
  · rintro rfl x hx; rw [((konz hE hI hL h).1 x hx).2]; ring
example := (d1_4 one_pos one_pos two_pos (kz_ex 1 1 3 0 2)).2 rfl 1 ⟨by norm_num, by norm_num⟩
/-- pomozno -/ theorem konz_q {E I q L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q 0 L w v) :
    w L = q * L ^ 4 / (8 * E * I) ∧ v L = q * L ^ 3 / (6 * E * I) := by
  rw [(konz hE hI hL h).2.1, (konz hE hI hL h).2.2, mul_assoc 8, mul_assoc 6]; simp
/-- Poves in zasuk konca.
trditev: UNI-UMFS-MEH2/upogibnica#d1-5
besedilo: »Pri $x = L$: $E I\, w = \dfrac{q L^4}{6} - \dfrac{q L^4}{24} = \dfrac{q L^4}{8}$ in $E I\, w' = \dfrac{q L^3}{6}$. Torej $w_q = \dfrac{q L^4}{8 E I}$ in $\varphi_q = \dfrac{q L^3}{6 E I}$.« -/
theorem d1_5 {E I q L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Konzola E I q 0 L w v) :
    E * I * w L = q * L ^ 4 / 6 - q * L ^ 4 / 24 ∧ q * L ^ 4 / 6 - q * L ^ 4 / 24 = q * L ^ 4 / 8 ∧ E * I * v L = q * L ^ 3 / 6 ∧
    w L = q * L ^ 4 / (8 * E * I) ∧ v L = q * L ^ 3 / (6 * E * I) := by
  have k := konz_q hE hI hL h
  exact ⟨by rw [k.1]; field_simp; ring, by ring, by rw [k.2]; field_simp, k⟩
example := d1_5 one_pos one_pos two_pos (kz_ex 1 1 3 0 2)
/-- Togost cevi.
trditev: UNI-UMFS-MEH2/upogibnica#d1-6
besedilo: »Upogibna togost: $E I = 7 \cdot 10^{10} \cdot 4{,}32 \cdot 10^{-8} = 3024\,\mathrm{N\,m^2}$.« -/
theorem d1_6 : (7 * 10 ^ 10 * (4.32 * 10 ^ (-8 : ℤ)) : ℝ) = 3024 := by norm_num
/-- Prispevek lastne teže.
trditev: UNI-UMFS-MEH2/upogibnica#d1-7
besedilo: »Lastna teža: $w_q = \dfrac{6 \cdot 5{,}0625}{8 \cdot 3024} \approx 0{,}00126\,\mathrm{m}$, kjer je $1{,}5^4 = 5{,}0625$; $\varphi_q = \dfrac{6 \cdot 3{,}375}{6 \cdot 3024} \approx 0{,}00112\,\mathrm{rad}$.« -/
theorem d1_7 {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5 w v) : w 1.5 = 6 * 5.0625 / (8 * 3024) ∧ |w 1.5 - 0.00126| < 0.000005 ∧
    (1.5 ^ 4 : ℝ) = 5.0625 ∧ v 1.5 = 6 * 3.375 / (6 * 3024) ∧ |v 1.5 - 0.00112| < 0.000005 := by
  have k := konz_q (by norm_num) (by norm_num) (by norm_num) h
  rw [k.1, k.2]; norm_num [abs_lt]
example := d1_7 (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5)
/-- Prispevek merilnika.
trditev: UNI-UMFS-MEH2/upogibnica#d1-8
besedilo: »Merilnik: $w_F = \dfrac{10 \cdot 3{,}375}{3 \cdot 3024} \approx 0{,}00372\,\mathrm{m}$ in $\varphi_F = \dfrac{10 \cdot 2{,}25}{2 \cdot 3024} \approx 0{,}00372\,\mathrm{rad}$.« -/
theorem d1_8 {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 0 10 1.5 w v) : w 1.5 = 10 * 3.375 / (3 * 3024) ∧ |w 1.5 - 0.00372| < 0.000005 ∧
    v 1.5 = 10 * 2.25 / (2 * 3024) ∧ |v 1.5 - 0.00372| < 0.000005 := by
  have k := p1_formula (by norm_num) (by norm_num) (by norm_num) (by norm_num) h
  rw [k.1, k.2]; norm_num [abs_lt]
example := d1_8 (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 0 10 1.5)
/-- pomozno -/ theorem cev {w v : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5 w v) :
    w 1.5 = 6 * 5.0625 / (8 * 3024) + 10 * 3.375 / (3 * 3024) ∧ v 1.5 = 6 * 3.375 / (6 * 3024) + 10 * 2.25 / (2 * 3024) := by
  have k := konz (by norm_num) (by norm_num) (by norm_num) h
  rw [k.2.1, k.2.2]; norm_num
/-- Skupaj: prispevka se seštejeta za vsako rešitev z obema bremenoma.
trditev: UNI-UMFS-MEH2/upogibnica#d1-9
besedilo: »Enačba je linearna, zato prispevka seštejemo: $w = 0{,}00126 + 0{,}00372 = 0{,}00498\,\mathrm{m}$ in $\varphi = 0{,}00112 + 0{,}00372 = 0{,}00484\,\mathrm{rad}$.« -/
theorem d1_9 {w v a b c d : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5 w v) (h1 : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5 a b)
    (h2 : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 0 10 1.5 c d) : w 1.5 = a 1.5 + c 1.5 ∧ v 1.5 = b 1.5 + d 1.5 ∧
    (0.00126 + 0.00372 : ℝ) = 0.00498 ∧ |w 1.5 - 0.00498| < 0.000005 ∧ (0.00112 + 0.00372 : ℝ) = 0.00484 ∧ |v 1.5 - 0.00484| < 0.000005 := by
  rw [(cev h).1, (cev h).2, (d1_7 h1).1, (d1_7 h1).2.2.2.1, (d1_8 h2).1, (d1_8 h2).2.2.1]; norm_num [abs_lt]
example := d1_9 (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5) (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5) (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 0 10 1.5)
/-- pomozno -/ theorem cev_I {I : ℝ} {w v : ℝ → ℝ} (hI : 0 < I) (h : Konzola (7 * 10 ^ 10) I 6 10 1.5 w v) :
    ∃ I₀ : ℝ, |I₀ - 7.17 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) ∧ (w 1.5 ≤ 0.003 ↔ I₀ ≤ I) := by
  refine ⟨(6 * 5.0625 / 8 + 10 * 3.375 / 3) / (7 * 10 ^ 10 * 0.003), by norm_num [abs_lt], ?_⟩
  rw [(konz (by norm_num) hI (by norm_num) h).2.1,
    show (6 * 1.5 ^ 4 / (8 * (7 * 10 ^ 10 * I)) + 10 * 1.5 ^ 3 / (3 * (7 * 10 ^ 10 * I)) : ℝ) = (6 * 5.0625 / 8 + 10 * 3.375 / 3) / (7 * 10 ^ 10) / I by field_simp; norm_num,
    div_le_iff₀ hI]
  constructor <;> intro k <;> norm_num at k ⊢ <;> linarith
/-- Najmanjši I: poves je obratno sorazmeren z I; račun z zaokroženim povesom in natančna meja.
trditev: UNI-UMFS-MEH2/upogibnica#d1-10
besedilo: »Poves je obratno sorazmeren z $I$: $I_{\min} = 4{,}32 \cdot 10^{-8} \cdot \dfrac{4{,}98}{3} \approx 7{,}17 \cdot 10^{-8}\,\mathrm{m^4}$.« -/
theorem d1_10 {I : ℝ} {w v : ℝ → ℝ} (hI : 0 < I) (h : Konzola (7 * 10 ^ 10) I 6 10 1.5 w v) :
    (∀ I' y z, 0 < I' → Konzola (7 * 10 ^ 10) I' 6 10 1.5 y z → y 1.5 * I' = w 1.5 * I) ∧
    |(4.32 * 10 ^ (-8 : ℤ) * (4.98 / 3) : ℝ) - 7.17 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) ∧
    ∃ I₀ : ℝ, |I₀ - 7.17 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) ∧ (w 1.5 ≤ 0.003 ↔ I₀ ≤ I) := by
  refine ⟨fun I' y z hI' h' => ?_, by norm_num [abs_lt], cev_I hI h⟩
  rw [(konz (by norm_num) hI (by norm_num) h).2.1, (konz (by norm_num) hI' (by norm_num) h').2.1]; field_simp
example := (d1_10 one_pos (kz_ex (7 * 10 ^ 10) 1 6 10 1.5)).1 2 _ _ two_pos (kz_ex (7 * 10 ^ 10) 2 6 10 1.5)
/-- Odgovor; lastna teža prispeva približno četrtino povesa.
trditev: UNI-UMFS-MEH2/upogibnica#d1-11
besedilo: »Odgovor: (a) $w_q = \dfrac{q L^4}{8 E I}$, $\varphi_q = \dfrac{q L^3}{6 E I}$; (b) konec se povesi za približno $4{,}98\,\mathrm{mm}$ in zasuka za $0{,}00484\,\mathrm{rad}$, četrtino povesa prispeva lastna teža; (c) $I \ge 7{,}17 \cdot 10^{-8}\,\mathrm{m^4}$.« -/
theorem d1_11 {w v a b : ℝ → ℝ} (h : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5 w v) (h1 : Konzola (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5 a b) :
    (∀ (E I q L : ℝ) (y z : ℝ → ℝ), 0 < E → 0 < I → 0 < L → Konzola E I q 0 L y z → y L = q * L ^ 4 / (8 * E * I) ∧ z L = q * L ^ 3 / (6 * E * I)) ∧
    |w 1.5 * 1000 - 4.98| < 0.005 ∧ |v 1.5 - 0.00484| < 0.000005 ∧ |a 1.5 / w 1.5 - 1 / 4| < 0.005 ∧
    ∀ (I : ℝ) (y z : ℝ → ℝ), 0 < I → Konzola (7 * 10 ^ 10) I 6 10 1.5 y z → ∃ I₀ : ℝ, |I₀ - 7.17 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) ∧ (y 1.5 ≤ 0.003 ↔ I₀ ≤ I) := by
  refine ⟨fun E I q L y z hE hI hL k => konz_q hE hI hL k, ?_, ?_, ?_, fun I y z hI k => cev_I hI k⟩
  · rw [(cev h).1]; norm_num [abs_lt]
  · rw [(cev h).2]; norm_num [abs_lt]
  · rw [(cev h).1, (d1_7 h1).1]; norm_num [abs_lt]
example := (d1_11 (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5) (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5)).1 1 1 3 2 _ _ one_pos one_pos two_pos (kz_ex 1 1 3 0 2)
example := (d1_11 (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 10 1.5) (kz_ex (7 * 10 ^ 10) (4.32 * 10 ^ (-8 : ℤ)) 6 0 1.5)).2.2.2.2 1 _ _ one_pos (kz_ex (7 * 10 ^ 10) 1 6 10 1.5)

/-! ## Naloga 2 -/
/-- Napetost v vlaknu iz raztezka.
trditev: UNI-UMFS-MEH2/upogibnica#d2-1
besedilo: »Pri upogibu se vlakno na razdalji $y$ od nevtralne osi raztegne za $\varepsilon = \dfrac{y}{\rho}$. Hookov zakon da $\sigma = E\varepsilon = \dfrac{E y}{\rho}$.« -/
theorem d2_1 {E ρ y ε σ : ℝ} (h1 : ε = y / ρ) (h2 : σ = E * ε) : σ = E * y / ρ := by rw [h2, h1]; ring
example := d2_1 (E := 2) (ρ := 1) (y := 1) (ε := 1) (σ := 2) (by norm_num) (by norm_num)
/-- Izenačenje.
trditev: UNI-UMFS-MEH2/upogibnica#d2-2
besedilo: »Iz upogiba velja $\sigma = \dfrac{M y}{I}$. Izenačimo: $\dfrac{E y}{\rho} = \dfrac{M y}{I}$, torej $\dfrac{1}{\rho} = \dfrac{M}{E I}$.« -/
theorem d2_2 {E I ρ M y : ℝ} (hE : 0 < E) (hy : y ≠ 0) (h : E * y / ρ = M * y / I) : 1 / ρ = M / (E * I) :=
  (ukrivljenost (ε := y / ρ) (σ := E * (y / ρ)) hE hy rfl rfl (by rw [← h]; ring)).2.2
example := d2_2 (E := 2) (I := 1) (ρ := 1) (M := 2) (y := 1) (by norm_num) (by norm_num) (by norm_num)
/-- Pri majhnem zasuku je relativna razlika med ukrivljenostjo in |w''| poljubno majhna.
trditev: UNI-UMFS-MEH2/upogibnica#d2-3
besedilo: »Za položno krivuljo (majhni zasuki, $w'^2 \ll 1$) je ukrivljenost $\dfrac{1}{\rho} \approx \lvert w'' \rvert$.« -/
theorem d2_3 (w2 : ℝ) : Filter.Tendsto (fun w1 : ℝ => |w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ)) (nhds 0) (nhds |w2|) ∧
    ∀ w1 : ℝ, |w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ) ≤ |w2| ∧ |w2| ≤ (1 + 3 / 2 * w1 ^ 2 + w1 ^ 4) * (|w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ)) := by
  have p : ∀ w1 : ℝ, 0 < 1 + w1 ^ 2 := fun w1 => by positivity
  constructor
  · have c : Continuous fun w1 : ℝ => |w2| / (1 + w1 ^ 2) ^ (3 / 2 : ℝ) :=
      continuous_const.div ((by fun_prop : Continuous fun w1 : ℝ => 1 + w1 ^ 2).rpow_const fun x => Or.inl (p x).ne') fun x => (Real.rpow_pos_of_pos (p x) _).ne'
    simpa using c.tendsto 0
  · intro w1
    have q := Real.rpow_pos_of_pos (p w1) (3 / 2)
    refine ⟨div_le_self (abs_nonneg _) imen, ?_⟩
    rw [mul_div_assoc', le_div_iff₀ q, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    refine le_of_abs_le (abs_le_of_sq_le_sq ?_ (by positivity))
    rw [← Real.rpow_natCast, ← Real.rpow_mul (p w1).le, show (3 / 2 * (2 : ℕ) : ℝ) = (3 : ℕ) by norm_num, Real.rpow_natCast]
    have := sq_nonneg w1
    nlinarith [pow_nonneg this 2, pow_nonneg this 3, pow_nonneg this 4]
/-- Predznak: pozitiven M da w'' < 0, sredina je nižje, poves je pri enako visokih krajih največji v notranjosti; iz |w''| = |M|/(EI) in nasprotnega predznaka sledi EI w'' = −M.
trditev: UNI-UMFS-MEH2/upogibnica#d2-4
besedilo: »Predznak: pozitiven $M$ napenja spodnja vlakna, nosilec se usloči kot skleda: sredina je nižje od krajev. Ker $w$ štejemo navzdol, ima $w(x)$ tam največjo vrednost, torej $w'' < 0$. Zato $E I\, w'' = -M(x)$.« -/
theorem d2_4 {E I L : ℝ} {M w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (hM : ∀ x ∈ Ioo 0 L, 0 < M x) :
    (w 0 + w L) / 2 < w (L / 2) ∧ (∀ x ∈ Ioo 0 L, -M x / (E * I) < 0) ∧ (∀ x ∈ Icc 0 L, HasDerivWithinAt (fun x => E * I * v x) (-M x) (Icc 0 L) x) ∧
    (w 0 = w L → w 0 < w (L / 2) ∧ ∃ x ∈ Ioo 0 L, IsMaxOn w (Icc 0 L) x) ∧
    ∀ K m w2 : ℝ, 0 < K → |w2| = |m| / K → (0 < m → w2 < 0) → (m < 0 → 0 < w2) → K * w2 = -m := by
  refine ⟨(konkavna hE hI hL u hM).2.1, (predznak hE hI hL u hM).1, fun x hx => ((u.v' x hx).const_mul (E * I)).congr_deriv (mul_div_cancel₀ _ (mul_pos hE hI).ne'),
    (konkavna hE hI hL u hM).2.2, fun K m w2 hK h a b => ?_⟩
  rw [eq_div_iff hK.ne'] at h
  rcases lt_trichotomy m 0 with k | rfl | k
  · rw [abs_of_neg k, abs_of_pos (b k)] at h; linarith
  · simpa [hK.ne'] using h
  · rw [abs_of_pos k, abs_of_neg (a k)] at h; linarith
example := (d2_4 one_pos one_pos two_pos (prU 1 1 3 0 two_pos) mp_p).2.1 1 ⟨by norm_num, by norm_num⟩
example := (d2_4 one_pos one_pos two_pos (prU 1 1 3 0 two_pos) mp_p).2.2.2.2 2 4 (-2) two_pos (by norm_num) (by norm_num) (by norm_num)
/-- Splošna rešitev ima dve konstanti; pogoja togega vpetja ju določita.
trditev: UNI-UMFS-MEH2/upogibnica#d2-6
besedilo: »Dve integraciji prineseta konstanti $C_1$ in $C_2$, ki ju določita robna pogoja. Na togem vpetju sta preprečena premik in zasuk: $w = 0$, $w' = 0$.« -/
theorem d2_6 {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) (h0 : y 0 = 0) (h1 : z 0 = 0) :
    ∃! C : ℝ × ℝ, (∀ x ∈ Icc 0 L, w x + C.1 * x + C.2 = y x) := by
  have e := enaka (mul_pos hE hI).ne' u t
  refine ⟨(-v 0, -w 0), fun x hx => ?_, fun C k => ?_⟩
  · have := (e x hx).2; rw [h0, h1] at this; simp only []; linarith
  · have a := k 0 ⟨le_rfl, hL.le⟩
    have b := k L ⟨hL.le, le_rfl⟩
    have c := (e L ⟨hL.le, le_rfl⟩).2
    rw [h0] at a c
    rw [h1] at c
    have a' : C.2 = -w 0 := by linarith
    have : (C.1 + v 0) * L = 0 := by rw [a'] at b; linarith
    exact Prod.ext (by have := (mul_eq_zero.1 this).resolve_right hL.ne'; simp only []; linarith) a'
example := d2_6 one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2) (kz0 1 1 0 5 2) (kzv 1 1 0 5 2)
/-- Členkasti podpori: na njiju je M = 0, zasuk pogoju w(0) = 0 ne podleže, pogoja w(0) = w(L) = 0 pa dasta eno rešitev.
trditev: UNI-UMFS-MEH2/upogibnica#d2-7
besedilo: »Členkasta podpora prepreči samo premik, zasuk pa dopušča in momenta ne prenese: velja $w = 0$ (in $M = 0$), $w'$ ni znan. Pri prostoležečem nosilcu sta zato pogoja $w(0) = 0$ in $w(L) = 0$.« -/
theorem d2_7 {E I q F A B L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I q F A B L w v) (h' : Prosto E I q F A B L y z) :
    (MP q F A L 0 = 0 ∧ MP q F A L L = 0) ∧ (∀ c : ℝ, ∃ y z : ℝ → ℝ, Upog E I (MP q F A L) L y z ∧ y 0 = 0 ∧ z 0 = c) ∧ ∀ x ∈ Icc 0 L, w x = y x := by
  have p := podpori hE hI hL h.u h'.u h.w0 h'.w0
  refine ⟨⟨?_, ?_⟩, p.2, p.1 h.wL h'.wL⟩
  · rw [MP_e, ite_eq_right (by linarith)]; ring
  · rw [MP_e, ite_eq_left (by linarith), (pros hE hI hL h).1.1]; ring
example := (d2_7 one_pos one_pos two_pos (pr_ex 1 1 3 0 two_pos) (pr_ex 1 1 3 0 two_pos)).2.2 1 ⟨by norm_num, by norm_num⟩
/-- Pri w'(0) = 0 druga podpora ne drži več (w(L) ≠ 0); pravi zasuk ob podpori ni nič, na sredini pa je.
trditev: UNI-UMFS-MEH2/upogibnica#d2-8
besedilo: »Kdor postavi $w'(0) = 0$, v resnici računa nosilec, ki je levo togo vpet. Pri enakomerni obtežbi je pravi zasuk ob podpori $\varphi(0) = \dfrac{q L^3}{24 E I} \ne 0$; tangenta je vodoravna na sredini, na simetrijski osi.« -/
theorem d2_8 {E I q A B L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v)
    (t : Upog E I (MP q 0 A L) L y z) (h0 : y 0 = 0) (h1 : z 0 = 0) : v 0 = q * L ^ 3 / (24 * E * I) ∧ v 0 ≠ 0 ∧ v (L / 2) = 0 ∧ y L ≠ 0 := by
  have k := pros_qf hE hI hL h
  have p : 0 < v 0 := (n_clenek hE hI hL hq h).2.1
  refine ⟨k.2.1, p.ne', k.2.2, fun e => ?_⟩
  have := (enaka (mul_pos hE hI).ne' h.u t L ⟨hL.le, le_rfl⟩).2
  rw [h.wL, h.w0, h0, h1, e] at this
  nlinarith [mul_pos p hL]
example := d2_8 (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos) (obU (MP_z 3 0 (3 * 2 / 2 + 0 / 2) 2) 1 1 2 0) (ob0 _ _ _) (obv _ _ _)

/-! ## Naloga 3 -/
/-- Reakciji in moment na levi polovici.
trditev: UNI-UMFS-MEH2/upogibnica#d3-1
besedilo: »Reakciji sta $\dfrac{F}{2}$. Za levo polovico, $0 \le x \le \dfrac{L}{2}$, je $M(x) = \dfrac{F x}{2}$.« -/
theorem d3_1 {F A B L : ℝ} (hL : 0 < L) (h : Ravn 0 F A B L) : (A = F / 2 ∧ B = F / 2) ∧ ∀ x ∈ Icc 0 (L / 2), MP 0 F A L x = F * x / 2 := by
  obtain ⟨a, b⟩ := (Ravn_e hL).1 h
  refine ⟨⟨by rw [a]; ring, by rw [b]; ring⟩, fun x hx => ?_⟩
  rw [MP_e, ite_eq_right (by linarith [hx.2]), a]; ring
example := (d3_1 two_pos (pr_ex 1 1 0 6 two_pos).r).2 1 ⟨by norm_num, by norm_num⟩
/-- Enačba na levi polovici; desno od sile velja F(L − x)/2, naklona M levo (F/2) in desno (−F/2) od sile sta različna.
trditev: UNI-UMFS-MEH2/upogibnica#d3-2
besedilo: »Enačba upogibnice: $E I\, w'' = -\dfrac{F x}{2}$. Velja le na levi polovici, ker ima $M(x)$ pod silo lom.« -/
theorem d3_2 {E I F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) :
    (∀ x ∈ Icc 0 (L / 2), HasDerivWithinAt (fun x => E * I * v x) (-(F * x / 2)) (Icc 0 L) x) ∧ ∀ x, L / 2 < x → MP 0 F A L x = F * (L - x) / 2 := by
  have k := d3_1 hL h.r
  refine ⟨fun x hx => ((h.u.v' x ⟨hx.1, by linarith [hx.2]⟩).const_mul (E * I)).congr_deriv (by rw [mul_div_cancel₀ _ (mul_pos hE hI).ne', k.2 x hx]), fun x hx => ?_⟩
  rw [MP_e, ite_eq_left hx, k.1.1]; ring
example := (d3_2 one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)).1 1 ⟨by norm_num, by norm_num⟩
example := (d3_2 one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)).2 (3 / 2) (by norm_num)
/-- pomozno -/ theorem pros_F {E I F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) :
    w (L / 2) = F * L ^ 3 / (48 * E * I) ∧ v 0 = F * L ^ 2 / (16 * E * I) ∧ v (L / 2) = 0 := by
  have k := pros hE hI hL h
  exact ⟨by rw [k.2.2.2.1, mul_assoc 48]; simp, by rw [k.2.2.1, mul_assoc 16]; simp, k.2.1⟩
/-- pomozno -/ theorem EIv0 {E I F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) : E * I * v 0 = F * L ^ 2 / 16 := by
  rw [(pros_F hE hI hL h).2.1]; field_simp
/-- Prva integracija; simetrija (dokazana iz enoličnosti rešitve) da w'(L/2) = 0 in C₁.
trditev: UNI-UMFS-MEH2/upogibnica#d3-3
besedilo: »Prva integracija: $E I\, w' = -\dfrac{F x^2}{4} + C_1$. Nosilec in obtežba sta simetrična, zato je $w'(L/2) = 0$ in $C_1 = \dfrac{F L^2}{16}$.« -/
theorem d3_3 {E I F A B L C₁ : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) :
    (∀ x ∈ Icc 0 L, w (L - x) = w x) ∧ v (L / 2) = 0 ∧ ((∀ x ∈ Icc 0 (L / 2), E * I * v x = -(F * x ^ 2 / 4) + C₁) ↔ C₁ = F * L ^ 2 / 16) := by
  have k := pros hE hI hL h
  refine ⟨k.2.2.2.2.1, k.2.1, fun c => ?_, fun c x hx => ?_⟩
  · have := c (L / 2) ⟨by linarith, le_rfl⟩
    rw [k.2.1] at this; linarith
  · rw [(k.2.2.2.2.2 x hx).1, EIv0 hE hI hL h, c]; ring
example := (d3_3 (C₁ := 1) one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)).1 1 ⟨by norm_num, by norm_num⟩
/-- Druga integracija.
trditev: UNI-UMFS-MEH2/upogibnica#d3-4
besedilo: »Druga integracija: $E I\, w = -\dfrac{F x^3}{12} + \dfrac{F L^2}{16}\,x + C_2$. Iz $w(0) = 0$ sledi $C_2 = 0$.« -/
theorem d3_4 {E I F A B L C₂ : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) :
    (∀ x ∈ Icc 0 (L / 2), E * I * w x = -(F * x ^ 3 / 12) + F * L ^ 2 / 16 * x + C₂) ↔ C₂ = 0 := by
  have k := pros hE hI hL h
  refine ⟨fun c => ?_, fun c x hx => ?_⟩
  · have := c 0 ⟨le_rfl, by linarith⟩
    rw [h.w0] at this; linarith
  · rw [(k.2.2.2.2.2 x hx).2, EIv0 hE hI hL h, c]; ring
example := (d3_4 one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)).2 rfl 1 ⟨by norm_num, by norm_num⟩
/-- Poves pod silo in zasuk ob podpori.
trditev: UNI-UMFS-MEH2/upogibnica#d3-5
besedilo: »Pri $x = \dfrac{L}{2}$: $E I\, w = -\dfrac{F L^3}{96} + \dfrac{F L^3}{32} = \dfrac{F L^3}{48}$. Zasuk ob podpori: $\varphi(0) = \dfrac{C_1}{E I} = \dfrac{F L^2}{16 E I}$.« -/
theorem d3_5 {E I F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Prosto E I 0 F A B L w v) :
    E * I * w (L / 2) = -(F * L ^ 3 / 96) + F * L ^ 3 / 32 ∧ -(F * L ^ 3 / 96) + F * L ^ 3 / 32 = F * L ^ 3 / 48 ∧
    v 0 = F * L ^ 2 / 16 / (E * I) ∧ v 0 = F * L ^ 2 / (16 * E * I) := by
  have k := pros_F hE hI hL h
  exact ⟨by rw [k.1]; field_simp; ring, by ring, by rw [k.2.1]; field_simp, k.2.1⟩
example := d3_5 one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)
/-- Togost.
trditev: UNI-UMFS-MEH2/upogibnica#d3-6
besedilo: »$E I = 2{,}1 \cdot 10^{11} \cdot 8{,}69 \cdot 10^{-6} = 1{,}8249 \cdot 10^{6}\,\mathrm{N\,m^2}$.« -/
theorem d3_6 : (2.1 * 10 ^ 11 * (8.69 * 10 ^ (-6 : ℤ)) : ℝ) = 1.8249 * 10 ^ 6 := p2_6
/-- Številke.
trditev: UNI-UMFS-MEH2/upogibnica#d3-7
besedilo: »$w = \dfrac{6000 \cdot 64}{48 \cdot 1{,}8249 \cdot 10^{6}} \approx 0{,}00438\,\mathrm{m}$ in $\varphi(0) = \dfrac{6000 \cdot 16}{16 \cdot 1{,}8249 \cdot 10^{6}} \approx 0{,}00329\,\mathrm{rad}$.« -/
theorem d3_7 {A B : ℝ} {w v : ℝ → ℝ} (h : Prosto (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 0 6000 A B 4 w v) :
    w 2 = 6000 * 64 / (48 * (1.8249 * 10 ^ 6)) ∧ |w 2 - 0.00438| < 0.000005 ∧ v 0 = 6000 * 16 / (16 * (1.8249 * 10 ^ 6)) ∧ |v 0 - 0.00329| < 0.000005 := by
  have k := pros_F (by norm_num) (by norm_num) (by norm_num) h
  rw [show (4 / 2 : ℝ) = 2 by norm_num] at k
  rw [k.1, k.2.1]; norm_num [abs_lt]
example := d3_7 (pr_ex (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 0 6000 (L := 4) (by norm_num))
/-- Isto breme enakomerno po dolžini.
trditev: UNI-UMFS-MEH2/upogibnica#d3-8
besedilo: »Enakomerno razporejeno breme pomeni $q = \dfrac{F}{L}$, torej $w = \dfrac{5 q L^4}{384 E I} = \dfrac{5 F L^3}{384 E I}$. Razmerje: $\dfrac{F L^3}{48 E I} : \dfrac{5 F L^3}{384 E I} = \dfrac{384}{5 \cdot 48} = 1{,}6$.« -/
theorem d3_8 {E I F A B A' B' L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 < F) (h : Prosto E I 0 F A B L w v)
    (h' : Prosto E I (F / L) 0 A' B' L y z) : y (L / 2) = 5 * F * L ^ 3 / (384 * E * I) ∧ w (L / 2) / y (L / 2) = 384 / (5 * 48) ∧ (384 / (5 * 48) : ℝ) = 1.6 := by
  have e : y (L / 2) = 5 * F * L ^ 3 / (384 * E * I) := by rw [(pros_qf hE hI hL h').1]; field_simp
  exact ⟨e, by rw [e, (pros_F hE hI hL h).1]; field_simp, by norm_num⟩
example := d3_8 (F := 6) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 0 6 two_pos) (pr_ex 1 1 (6 / 2) 0 two_pos)
/-- Odgovor.
trditev: UNI-UMFS-MEH2/upogibnica#d3-9
besedilo: »Odgovor: (a) $w(L/2) = \dfrac{F L^3}{48 E I}$, $\varphi(0) = \dfrac{F L^2}{16 E I}$; (b) približno $4{,}38\,\mathrm{mm}$ in $0{,}00329\,\mathrm{rad}$; (c) poves bi bil $1{,}6$-krat manjši, približno $2{,}74\,\mathrm{mm}$.« -/
theorem d3_9 {A B A' B' : ℝ} {w v y z : ℝ → ℝ} (h : Prosto (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 0 6000 A B 4 w v)
    (h' : Prosto (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) (6000 / 4) 0 A' B' 4 y z) :
    (∀ (E I F A B L : ℝ) (w v : ℝ → ℝ), 0 < E → 0 < I → 0 < L → Prosto E I 0 F A B L w v → w (L / 2) = F * L ^ 3 / (48 * E * I) ∧ v 0 = F * L ^ 2 / (16 * E * I)) ∧
    |w 2 * 1000 - 4.38| < 0.005 ∧ |v 0 - 0.00329| < 0.000005 ∧ w 2 = 1.6 * y 2 ∧ |y 2 * 1000 - 2.74| < 0.005 := by
  have k := pros_qf (by norm_num) (by norm_num) (by norm_num) h'
  rw [show (4 / 2 : ℝ) = 2 by norm_num] at k
  refine ⟨fun E I F A B L w v hE hI hL k => ⟨(pros_F hE hI hL k).1, (pros_F hE hI hL k).2.1⟩, ?_, (d3_7 h).2.2.2, ?_, ?_⟩
  · rw [(d3_7 h).1]; norm_num [abs_lt]
  · rw [(d3_7 h).1, k.1]; norm_num
  · rw [k.1]; norm_num [abs_lt]
example := (d3_9 (pr_ex (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) 0 6000 (L := 4) (by norm_num))
  (pr_ex (2.1 * 10 ^ 11) (8.69 * 10 ^ (-6 : ℤ)) (6000 / 4) 0 (L := 4) (by norm_num))).1 1 1 6 _ _ 2 _ _ one_pos one_pos two_pos (pr_ex 1 1 0 6 two_pos)

/-! ## Drugače -/
/-- Poves v deležih največjega; na polovici manj kot tretjina.
trditev: UNI-UMFS-MEH2/upogibnica#sl-polovica
besedilo: »Na polovici dolžine je poves manj kot tretjina končnega.« -/
theorem sl_polovica {E I F L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 < F) (h : Konzola E I 0 F L w v) :
    (∀ t ∈ Icc (0 : ℝ) 1, w (t * L) / w L = (3 * t ^ 2 - t ^ 3) / 2) ∧ |w (0.25 * L) / w L - 0.086| < 0.0005 ∧ |w (0.5 * L) / w L - 0.313| ≤ 0.0005 ∧
    |w (0.75 * L) / w L - 0.633| < 0.0005 ∧ w (0.5 * L) / w L < 1 / 3 := by
  have k : ∀ t ∈ Icc (0 : ℝ) 1, w (t * L) / w L = (3 * t ^ 2 - t ^ 3) / 2 := fun t ht => by
    have a := b5_poves hE hI hL h (t * L) ⟨mul_nonneg ht.1 hL.le, by nlinarith [ht.2]⟩
    have b := b5_poves hE hI hL h L ⟨hL.le, le_rfl⟩
    have hK := (mul_pos hE hI).ne'
    rw [← mul_div_mul_left _ _ hK, a, b, div_eq_div_iff (by nlinarith [mul_pos hF (pow_pos hL 3)]) two_ne_zero]; ring
  refine ⟨k, ?_, ?_, ?_, ?_⟩ <;> rw [k _ ⟨by norm_num, by norm_num⟩] <;> norm_num [abs_lt, abs_le]
example := (sl_polovica (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2)).1 1 ⟨by norm_num, by norm_num⟩
/-- Ukrivljenost je sprememba kota tangente φ = arctan w' na enoto dolžine loka s.
trditev: UNI-UMFS-MEH2/upogibnica#b-ukr
besedilo: »$$\frac{1}{\rho} = \frac{\lvert w'' \rvert}{\left(1 + w'^2\right)^{3/2}}$$« -/
theorem b_ukr {w v s : ℝ → ℝ} {x k : ℝ} (_hw : HasDerivAt w (v x) x) (hv : HasDerivAt v k x) (hs : HasDerivAt s √(1 + v x ^ 2) x) :
    HasDerivAt (fun x => arctan (v x)) (k / (1 + v x ^ 2)) x ∧ |deriv (fun x => arctan (v x)) x / deriv s x| = |k| / (1 + v x ^ 2) ^ (3 / 2 : ℝ) := by
  have p : 0 < 1 + v x ^ 2 := by positivity
  have a : HasDerivAt (fun x => arctan (v x)) (k / (1 + v x ^ 2)) x := hv.arctan.congr_deriv (by ring)
  refine ⟨a, ?_⟩
  rw [a.deriv, hs.deriv, div_div, abs_div, abs_of_pos (mul_pos p (Real.sqrt_pos.2 p)), Real.sqrt_eq_rpow]
  congr 1
  nth_rewrite 1 [← Real.rpow_one (1 + v x ^ 2)]
  rw [← Real.rpow_add p]; norm_num
/-- pomozno -/ theorem bu_ex : HasDerivAt (fun x : ℝ => √(1 + 0 ^ 2) * x) √(1 + 0 ^ 2) 1 := by simpa using hasDerivAt_id' (1 : ℝ)
example := b_ukr (w := fun _ => 0) (v := fun _ => 0) (hasDerivAt_const (1 : ℝ) (0 : ℝ)) (hasDerivAt_const (1 : ℝ) (0 : ℝ)) bu_ex
/-- Imenovalec pri zasuku 0,05 in napaka linearne teorije.
trditev: UNI-UMFS-MEH2/upogibnica#b-napaka
besedilo: »Pri zasuku $w' = 0{,}05$ je imenovalec $1{,}0025^{1{,}5} \approx 1{,}0038$, zato je napaka linearne teorije pod $0{,}4\,\%$« -/
theorem b_napaka : (1 + 0.05 ^ 2 : ℝ) = 1.0025 ∧ |(1.0025 : ℝ) ^ (1.5 : ℝ) - 1.0038| < 0.00005 ∧
    ∀ w2 : ℝ, w2 ≠ 0 → |(|w2| - |w2| / (1.0025 : ℝ) ^ (1.5 : ℝ)) / (|w2| / (1.0025 : ℝ) ^ (1.5 : ℝ))| < 0.004 := by
  have p : 0 < (1.0025 : ℝ) ^ (1.5 : ℝ) := by positivity
  have s : ((1.0025 : ℝ) ^ (1.5 : ℝ)) ^ 2 = 1.0025 ^ 3 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), show (1.5 * (2 : ℕ) : ℝ) = (3 : ℕ) by norm_num, Real.rpow_natCast]
  generalize (1.0025 : ℝ) ^ (1.5 : ℝ) = r at *
  norm_num at s
  have h1 : 1.00375 < r := by nlinarith
  have h2 : r < 1.0038 := by nlinarith
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, fun w2 h => ?_⟩
  have : (|w2| - |w2| / r) / (|w2| / r) = r - 1 := by have := abs_pos.2 h; field_simp
  rw [this, abs_lt]; constructor <;> linarith
example := b_napaka.2.2 1 one_ne_zero
/-- Ravnovesje vsakega kosa nosilca od a do b: prečna sila V, moment M, obtežba q navzdol. -/
structure Kos (q V M : ℝ → ℝ) : Prop where
  sile : ∀ a b, V a - (∫ t in a..b, q t) - V b = 0
  momenti : ∀ a b, M a + V a * (b - a) - (∫ t in a..b, q t * (b - t)) - M b = 0
/-- pomozno -/ theorem kos_d {q V M : ℝ → ℝ} (hq : Continuous q) (h : Kos q V M) (x : ℝ) : HasDerivAt V (-q x) x ∧ HasDerivAt M (V x) x := by
  have i1 : HasDerivAt (fun y => ∫ t in 0..y, q t) (q x) x := (hq.integral_hasStrictDerivAt 0 x).hasDerivAt
  have i2 : HasDerivAt (fun y => ∫ t in 0..y, q t * t) (q x * x) x := ((hq.mul continuous_id).integral_hasStrictDerivAt 0 x).hasDerivAt
  have e1 : V = fun y => V 0 - ∫ t in 0..y, q t := funext fun y => by linarith [h.sile 0 y]
  have e2 : M = fun y => M 0 + V 0 * y - (y * (∫ t in 0..y, q t) - ∫ t in 0..y, q t * t) := funext fun y => by
    have m : ∫ t in 0..y, q t * (y - t) = y * (∫ t in 0..y, q t) - ∫ t in 0..y, q t * t := by
      rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)]
      congr 1; funext t; ring
    linarith [h.momenti 0 y]
  constructor
  · rw [e1]; exact (i1.const_sub (V 0)).congr_deriv (by ring)
  · rw [e2]
    exact ((((hasDerivAt_id' x).const_mul (V 0)).const_add (M 0)).fun_sub (((hasDerivAt_id' x).fun_mul i1).fun_sub i2)).congr_deriv (by
      rw [show V x = V 0 - ∫ t in 0..x, q t by linarith [h.sile 0 x]]; ring)
/-- pomozno -/ theorem kos_ex : Kos (fun _ => 1) (fun x => -x) (fun x => -(x ^ 2 / 2)) := by
  refine ⟨fun a b => by simp; ring, fun a b => ?_⟩
  simp only [one_mul]
  rw [intervalIntegral.integral_sub (by simp) (by simp), integral_id]; simp; ring
/-- Iz ravnovesja delčka: V' = −q, M' = V, M'' = −q.
trditev: UNI-UMFS-MEH2/upogibnica#b-delcek
besedilo: »Iz ravnovesja delčka nosilca sledita $V' = -q$ in $M' = V$, torej $M'' = -q$« -/
theorem b_delcek {q V M : ℝ → ℝ} (hq : Continuous q) (h : Kos q V M) (x : ℝ) : HasDerivAt V (-q x) x ∧ HasDerivAt M (V x) x ∧ deriv (deriv M) x = -q x := by
  refine ⟨(kos_d hq h x).1, (kos_d hq h x).2, ?_⟩
  rw [show deriv M = V from funext fun y => (kos_d hq h y).2.deriv]; exact (kos_d hq h x).1.deriv
example := b_delcek continuous_const kos_ex 1
/-- Enačba četrtega reda pri stalni togosti.
trditev: UNI-UMFS-MEH2/upogibnica#b-cetrti
besedilo: »$$E I\, w'''' = q(x)$$« -/
theorem b_cetrti {E I : ℝ} {q V M w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hq : Continuous q) (h : Kos q V M) (hw : ∀ x, HasDerivAt w (v x) x)
    (hv : ∀ x, HasDerivAt v (-M x / (E * I)) x) (x : ℝ) : E * I * iteratedDeriv 4 w x = q x := by
  have a : deriv w = v := funext fun y => (hw y).deriv
  have b : deriv v = fun y => -M y / (E * I) := funext fun y => (hv y).deriv
  have c : deriv (fun y => -M y / (E * I)) = fun y => -V y / (E * I) := funext fun y => ((kos_d hq h y).2.fun_neg.div_const (E * I)).deriv
  have d : deriv (fun y => -V y / (E * I)) x = q x / (E * I) := by rw [((kos_d hq h x).1.fun_neg.div_const (E * I)).deriv, neg_neg]
  rw [iteratedDeriv_succ, iteratedDeriv_succ, iteratedDeriv_succ, iteratedDeriv_one, a, b, c, d, mul_div_cancel₀ _ (mul_pos hE hI).ne']
/-- pomozno -/ theorem bc_ex : (∀ x : ℝ, HasDerivAt (fun x : ℝ => 1 / 24 * x ^ 4 + 0 * x ^ 3 + 0 * x ^ 2 + 0 * x) (1 / 6 * x ^ 3) x) ∧
    ∀ x : ℝ, HasDerivAt (fun x : ℝ => 1 / 6 * x ^ 3) (-(-(x ^ 2 / 2)) / (1 * 1)) x :=
  ⟨fun x => (polinom (1 / 24) 0 0 0 x).congr_deriv (by ring), fun x => (((hasDerivAt_id' x).pow 3).const_mul (1 / 6)).congr_deriv (by norm_num; ring)⟩
example := b_cetrti one_pos one_pos continuous_const kos_ex bc_ex.1 bc_ex.2 1
/-- pomozno -/ theorem konstR {f g : ℝ → ℝ} (c : ℝ) (h : ∀ x, HasDerivAt f (g x) x) (hg : ∀ x, g x = c) (x : ℝ) : f x = f 0 + c * x := by
  have := is_const_of_deriv_eq_zero (f := fun x => f x - c * x) (fun x => ((h x).fun_sub ((hasDerivAt_id' x).const_mul c)).differentiableAt)
    (fun x => by rw [((h x).fun_sub ((hasDerivAt_id' x).const_mul c)).deriv, hg]; ring) x 0
  simp only [mul_zero, sub_zero] at this; linarith
/-- Dve rešitvi enačbe četrtega reda se razlikujeta za kubni polinom (štiri konstante); vpetje v 0 in prosti konec v L (M = V = 0, torej w'' = w''' = 0) jih določijo.
trditev: UNI-UMFS-MEH2/upogibnica#b-konstante
besedilo: »s štirimi konstantami in po dvema pogojema na vsakem koncu (prosti konec: $M = 0$ in $V = 0$)« -/
theorem b_konstante {K L : ℝ} {q w w1 w2 w3 y y1 y2 y3 : ℝ → ℝ}
    (a : ∀ x, HasDerivAt w (w1 x) x ∧ HasDerivAt w1 (w2 x) x ∧ HasDerivAt w2 (w3 x) x ∧ HasDerivAt w3 (q x / K) x)
    (b : ∀ x, HasDerivAt y (y1 x) x ∧ HasDerivAt y1 (y2 x) x ∧ HasDerivAt y2 (y3 x) x ∧ HasDerivAt y3 (q x / K) x) :
    (∃ c₀ c₁ c₂ c₃ : ℝ, ∀ x, w x = y x + c₀ + c₁ * x + c₂ * x ^ 2 + c₃ * x ^ 3) ∧
    (w 0 = y 0 → w1 0 = y1 0 → w2 L = 0 → y2 L = 0 → w3 L = 0 → y3 L = 0 → ∀ x, w x = y x) := by
  have h3 : ∀ x, w3 x - y3 x = w3 0 - y3 0 := fun x => by
    have := konstR 0 (fun x => (a x).2.2.2.fun_sub (b x).2.2.2) (fun x => sub_self _) x
    linarith
  have h2 : ∀ x, w2 x - y2 x = w2 0 - y2 0 + (w3 0 - y3 0) * x := fun x => by
    have := konstR _ (fun x => (a x).2.2.1.fun_sub (b x).2.2.1) h3 x
    simpa using this
  have h1 : ∀ x, w1 x - y1 x = w1 0 - y1 0 + (w2 0 - y2 0) * x + (w3 0 - y3 0) / 2 * x ^ 2 := fun x => by
    have := konstR 0 (fun x => ((a x).2.1.fun_sub (b x).2.1).fun_sub (polinom 0 0 ((w3 0 - y3 0) / 2) (w2 0 - y2 0) x)) (fun x => by rw [h2]; ring) x
    linarith
  have h0 : ∀ x, w x - y x = w 0 - y 0 + (w1 0 - y1 0) * x + (w2 0 - y2 0) / 2 * x ^ 2 + (w3 0 - y3 0) / 6 * x ^ 3 := fun x => by
    have := konstR 0 (fun x => ((a x).1.fun_sub (b x).1).fun_sub (polinom 0 ((w3 0 - y3 0) / 6) ((w2 0 - y2 0) / 2) (w1 0 - y1 0) x)) (fun x => by rw [h1]; ring) x
    linarith
  refine ⟨⟨w 0 - y 0, w1 0 - y1 0, (w2 0 - y2 0) / 2, (w3 0 - y3 0) / 6, fun x => by linarith [h0 x]⟩, fun e0 e1 e2 e2' e3 e3' x => ?_⟩
  have k3 := h3 L
  rw [e3, e3', sub_self] at k3
  have k2 := h2 L
  rw [e2, e2', ← k3] at k2
  have k := h0 x
  rw [e0, e1, ← k3, show w2 0 - y2 0 = 0 by linarith] at k
  linarith
/-- pomozno -/ theorem nic_ex : ∀ x : ℝ, HasDerivAt (fun _ : ℝ => (0 : ℝ)) ((fun _ => 0) x) x ∧ HasDerivAt (fun _ : ℝ => (0 : ℝ)) ((fun _ => 0) x) x ∧
    HasDerivAt (fun _ : ℝ => (0 : ℝ)) ((fun _ => 0) x) x ∧ HasDerivAt (fun _ : ℝ => (0 : ℝ)) ((fun _ : ℝ => (0 : ℝ)) x / 1) x := fun x => by
  simp [hasDerivAt_const]
example := (b_konstante (K := 1) (L := 1) nic_ex nic_ex).2 rfl rfl rfl rfl rfl rfl 1
/-- Superpozicija za poljubna momenta.
trditev: UNI-UMFS-MEH2/upogibnica#b-superpozicija
besedilo: »Enačba je linearna, zato velja **superpozicija**: poves zaradi več bremen je vsota povesov zaradi vsakega posebej.« -/
theorem b_superpozicija {E I L : ℝ} {M N w v y z a b : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (h : Upog E I (fun x => M x + N x) L a b)
    (u : Upog E I M L w v) (t : Upog E I N L y z) (h0 : a 0 = 0 ∧ w 0 = 0 ∧ y 0 = 0) :
    (b 0 = 0 → v 0 = 0 → z 0 = 0 → ∀ x ∈ Icc 0 L, a x = w x + y x) ∧ (a L = 0 → w L = 0 → y L = 0 → ∀ x ∈ Icc 0 L, a x = w x + y x) := by
  have s := sestej 1 u t
  simp only [one_mul] at s
  have e := enolicnost hE hI hL h s h0.1 (by rw [h0.2.1, h0.2.2, add_zero])
  exact ⟨fun p q r => e.1 p (by rw [q, r, add_zero]), fun p q r => e.2 p (by rw [q, r, add_zero])⟩
example := (b_superpozicija one_pos one_pos two_pos (obU ((MK_z 3 0 2).add (MK_z 0 5 2)) 1 1 2 0) (kzU 1 1 3 0 2) (kzU 1 1 0 5 2) ⟨ob0 _ _ _, (kz0 1 1 3 0 2), (kz0 1 1 0 5 2)⟩).1
  (obv _ _ _) (kzv 1 1 3 0 2) (kzv 1 1 0 5 2) 1 ⟨by norm_num, by norm_num⟩

/-! ## Preveri se -/
/-- w = 0 in M = 0 velja na členkih; ob vpetju obremenjene konzole M ni nič.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-clenek
besedilo: »To sta pogoja členkaste podpore. Vpetje prenese moment, zato $M$ tam ni nič.« -/
theorem kviz_clenek {E I q F A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 < F) (hq : 0 ≤ q) (h : Prosto E I q F A B L w v) :
    (w 0 = 0 ∧ MP q F A L 0 = 0) ∧ (w L = 0 ∧ MP q F A L L = 0) ∧ MK q F L 0 ≠ 0 := by
  have k := izp_robni hE hI hL hF hq h (kz_ex E I q F L)
  exact ⟨⟨k.1.1, k.1.2.1⟩, ⟨k.1.2.2.1, k.1.2.2.2.1⟩, k.2.2.2.1⟩
example := kviz_clenek (q := 3) (F := 5) one_pos one_pos two_pos (by norm_num) (by norm_num) (pr_ex 1 1 3 5 two_pos)
/-- M = 0 in V = 0 velja na prostem koncu (brez sile F), ob vpetju ne.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-prosti
besedilo: »To sta pogoja prostega konca, ne vpetja.« -/
theorem kviz_prosti {q L : ℝ} (hq : 0 < q) (hL : 0 < L) : (MK q 0 L L = 0 ∧ HasDerivAt (MK q 0 L) 0 L) ∧ MK q 0 L 0 ≠ 0 ∧ ¬ HasDerivAt (MK q 0 L) 0 0 := by
  have d : ∀ x, HasDerivAt (MK q 0 L) (q * (L - x)) x := fun x => by
    rw [show MK q 0 L = fun x => -(q / 2) * (L - x) ^ 2 from funext fun x => by rw [MK_e]; ring]
    exact (((((hasDerivAt_id' x).const_sub L).pow 2).const_mul (-(q / 2)))).congr_deriv (by norm_num; ring)
  refine ⟨⟨by rw [MK_e]; ring, (d L).congr_deriv (by ring)⟩, ?_, fun h => ?_⟩
  · rw [MK_e]; have : 0 < q * L ^ 2 := by positivity
    intro e; norm_num at e; rcases e with e | e <;> [exact hq.ne' e; exact hL.ne' e]
  · have := h.unique (d 0); have := mul_pos hq hL; linarith
example := kviz_prosti (q := 3) (L := 2) (by norm_num) (by norm_num)
/-- Pogoja vpetja določita rešitev; brez w(0) = 0 ali brez w'(0) = 0 je rešitev več.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-vpetje
besedilo: »Togo vpetje prepreči premik in zasuk: $w = 0$, $w' = 0$.« -/
theorem kviz_vpetje {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) :
    (w 0 = 0 → y 0 = 0 → v 0 = 0 → z 0 = 0 → ∀ x ∈ Icc 0 L, w x = y x) ∧ (∀ c : ℝ, Upog E I M L (fun x => w x + c) v) ∧
    (w 0 = 0 → ∀ c : ℝ, Upog E I M L (fun x => w x + c * x) (fun x => v x + c) ∧ w 0 + c * 0 = 0) :=
  ⟨(pov_robni hE hI hL u t).2.1, fun c => ⟨fun x hx => (u.w' x hx).add_const c, u.v'⟩, fun h c => prosti_zasuk u h c⟩
example := (kviz_vpetje one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2)).1 (kz0 1 1 0 5 2) (kz0 1 1 0 5 2) (kzv 1 1 0 5 2) (kzv 1 1 0 5 2) 1
  ⟨by norm_num, by norm_num⟩
example := (kviz_vpetje one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2)).2.2 (kz0 1 1 0 5 2) 1
/-- pomozno – poves konca konzole iz kviza -/
theorem kon {E I : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hK : E * I = 4 * 10 ^ 4) (h : Konzola E I 0 200 2 w v) : w 2 = 200 * 8 / (3 * (4 * 10 ^ 4)) := by
  rw [(p1_formula hE hI (by norm_num) (by norm_num) h).1, mul_assoc, hK]; norm_num
/-- Z 2 v imenovalcu bi dobil 20 mm.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-20
besedilo: »V imenovalcu je $3$, ne $2$; $2$ je pri formuli za zasuk.« -/
theorem kviz_20 {E I : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hK : E * I = 4 * 10 ^ 4) (h : Konzola E I 0 200 2 w v) :
    (200 * 2 ^ 3 / (2 * (4 * 10 ^ 4)) * 1000 : ℝ) = 20 ∧ w 2 = 200 * 2 ^ 3 / (3 * (4 * 10 ^ 4)) ∧ w 2 * 1000 ≠ 20 ∧ v 2 = 200 * 2 ^ 2 / (2 * (4 * 10 ^ 4)) := by
  refine ⟨by norm_num, by rw [kon hE hI hK h]; norm_num, by rw [kon hE hI hK h]; norm_num, ?_⟩
  rw [(p1_formula hE hI (by norm_num) (by norm_num) h).2, mul_assoc, hK]
example := kviz_20 (E := 4 * 10 ^ 4) (I := 1) (by norm_num) one_pos (by norm_num) (kz_ex (4 * 10 ^ 4) 1 0 200 2)
/-- Z L² bi dobil 6,67 mm.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-667
besedilo: »To dobiš z $L^2$ namesto $L^3$. Poves raste s kubom dolžine.« -/
theorem kviz_667 {E I : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hK : E * I = 4 * 10 ^ 4) (h : Konzola E I 0 200 2 w v) :
    |(200 * 2 ^ 2 / (3 * (4 * 10 ^ 4)) * 1000 : ℝ) - 6.67| < 0.005 ∧ w 2 * 1000 = 2 * (200 * 2 ^ 2 / (3 * (4 * 10 ^ 4)) * 1000) := by
  rw [kon hE hI hK h]; norm_num [abs_lt]
example := kviz_667 (E := 4 * 10 ^ 4) (I := 1) (by norm_num) one_pos (by norm_num) (kz_ex (4 * 10 ^ 4) 1 0 200 2)
/-- Pretvorba v milimetre.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-133
besedilo: »Napaka pri pretvorbi: $0{,}0133\,\mathrm{m}$ je $13{,}3\,\mathrm{mm}$.« -/
theorem kviz_133 : (0.0133 * 1000 : ℝ) = 13.3 ∧ (13.3 : ℝ) ≠ 1.33 := by norm_num
/-- Pravi izid.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-poves
besedilo: »$w_{\max} = \dfrac{200 \cdot 8}{3 \cdot 4 \cdot 10^{4}} \approx 0{,}0133\,\mathrm{m} = 13{,}3\,\mathrm{mm}$.« -/
theorem kviz_poves {E I : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hK : E * I = 4 * 10 ^ 4) (h : Konzola E I 0 200 2 w v) :
    w 2 = 200 * 8 / (3 * (4 * 10 ^ 4)) ∧ |w 2 - 0.0133| < 0.00005 ∧ |w 2 * 1000 - 13.3| < 0.05 := by
  rw [kon hE hI hK h]; norm_num [abs_lt]
example := kviz_poves (E := 4 * 10 ^ 4) (I := 1) (by norm_num) one_pos (by norm_num) (kz_ex (4 * 10 ^ 4) 1 0 200 2)
/-- Moment pri enakomerni obtežbi je parabola, ne konstanta.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-parabola
besedilo: »Pri enakomerni obtežbi je $M(x)$ parabola, ne konstanta; tu napake ni.« -/
theorem kviz_parabola {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v) :
    (∀ x ∈ Icc 0 L, MP q 0 A L x = -(q / 2) * x ^ 2 + q * L / 2 * x) ∧ ¬ ∃ c, ∀ x ∈ Icc 0 L, MP q 0 A L x = c := by
  have k := fun x hx => (pros_q hE hI hL h x hx).1
  refine ⟨fun x hx => by rw [k x hx]; ring, fun ⟨c, hc⟩ => ?_⟩
  have a := (hc 0 ⟨le_rfl, hL.le⟩).symm.trans (k 0 ⟨le_rfl, hL.le⟩)
  have b := (hc (L / 2) ⟨by linarith, by linarith⟩).symm.trans (k (L / 2) ⟨by linarith, by linarith⟩)
  have := mul_pos hq (mul_pos hL hL)
  rw [a] at b; ring_nf at b; nlinarith
example := (kviz_parabola (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos)).1 1 ⟨by norm_num, by norm_num⟩
/-- Dva pogoja zadoščata pri enačbi drugega reda.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-dva
besedilo: »Pri $w'' = \ldots$ sta dovolj dva.« -/
theorem kviz_dva {E I L : ℝ} {M w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (u : Upog E I M L w v) (t : Upog E I M L y z) :
    (w 0 = y 0 → w L = y L → ∀ x ∈ Icc 0 L, w x = y x) ∧ (w 0 = y 0 → v 0 = z 0 → ∀ x ∈ Icc 0 L, w x = y x) := by
  have e := enaka (mul_pos hE hI).ne' u t
  refine ⟨fun a b x hx => ?_, fun a b x hx => ?_⟩
  · have c := (e L ⟨hL.le, le_rfl⟩).2
    rw [a, b] at c
    have d := (mul_eq_zero.1 (show (v 0 - z 0) * L = 0 by linarith)).resolve_right hL.ne'
    have := (e x hx).2; rw [d, a] at this; linarith
  · have := (e x hx).2; rw [a, b] at this; linarith
example := (kviz_dva one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2)).1 rfl rfl 1 ⟨by norm_num, by norm_num⟩
example := (kviz_dva one_pos one_pos two_pos (kzU 1 1 0 5 2) (kzU 1 1 0 5 2)).2 rfl rfl 1 ⟨by norm_num, by norm_num⟩
/-- Predznak −M: nosilec se pri obtežbi navzdol povesi navzdol.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-minus
besedilo: »Ob $w$ navzdol in pozitivnem $M$ je $E I\, w'' = -M$ pravilno.« -/
theorem kviz_minus {E I q A B L : ℝ} {w v : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v) :
    (∀ x ∈ Ioo 0 L, 0 < MP q 0 A L x) ∧ (∀ x ∈ Icc 0 L, HasDerivWithinAt (fun x => E * I * v x) (-MP q 0 A L x) (Icc 0 L) x) ∧ 0 < w (L / 2) := by
  have k := p2_1 hE hI hL hq h
  refine ⟨k.2.1, fun x hx => (p2_formula hE hI hL h x hx).1, ?_⟩
  have := k.2.2; rw [h.w0, h.wL] at this; linarith
example := (kviz_minus (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos)).1 1 ⟨by norm_num, by norm_num⟩
/-- Pogoja na členkih.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-pogoj
besedilo: »Pogoj $w'(0) = 0$ velja le na vpetju. Na členku velja samo $w = 0$, drugi pogoj da druga podpora.« -/
theorem kviz_pogoj {E I q A B L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hq : 0 < q) (h : Prosto E I q 0 A B L w v) (h' : Prosto E I q 0 A B L y z) :
    v 0 ≠ 0 ∧ (∀ c : ℝ, ∃ y z : ℝ → ℝ, Upog E I (MP q 0 A L) L y z ∧ y 0 = 0 ∧ z 0 = c) ∧ ∀ x ∈ Icc 0 L, w x = y x :=
  ⟨(n_clenek hE hI hL hq h).2.1.ne', (d2_7 hE hI hL h h').2.1, (d2_7 hE hI hL h h').2.2⟩
example := (kviz_pogoj (q := 3) one_pos one_pos two_pos (by norm_num) (pr_ex 1 1 3 0 two_pos) (pr_ex 1 1 3 0 two_pos)).2.2 1 ⟨by norm_num, by norm_num⟩
/-- Kub faktorja 0,8.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-08
besedilo: »Krajša za $20\,\%$ pomeni $0{,}8\,L$, torej $0{,}8^3 = 0{,}512$, ne $0{,}2^3$.« -/
theorem kviz_08 (L : ℝ) : L - 20 / 100 * L = 0.8 * L ∧ (0.8 * L) ^ 3 = 0.512 * L ^ 3 ∧ (0.8 ^ 3 : ℝ) = 0.512 ∧ (0.8 ^ 3 : ℝ) ≠ 0.2 ^ 3 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num⟩
/-- 0,512 je malo več kot polovica.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-razlika
besedilo: »Razlika je majhna, a ni nič: $0{,}8^3 = 0{,}512$, kar je malo več kot $0{,}5$.« -/
theorem kviz_razlika : (0.8 ^ 3 : ℝ) = 0.512 ∧ (0.5 : ℝ) < 0.512 ∧ (0.512 - 0.5 : ℝ) < 0.02 := by norm_num
/-- Dvojni I da pol povesa, dolžina 0,8 L pa 0,512.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-dvojni
besedilo: »$w \propto L^3 / I$: dvojni $I$ da $0{,}5$, dolžina $0{,}8\,L$ pa $0{,}512$. Dvojni $I$ je malenkost boljši.« -/
theorem kviz_dvojni {E I F L : ℝ} {w v y z a b : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) (hF : 0 < F) (h : Konzola E I 0 F L w v) (h1 : Konzola E (2 * I) 0 F L y z)
    (h2 : Konzola E I 0 F (0.8 * L) a b) : y L = 0.5 * w L ∧ a (0.8 * L) = 0.512 * w L ∧ y L < a (0.8 * L) := by
  have k := (p1_formula hE hI hL hF.le h).1
  have p : 0 < w L := by rw [k]; positivity
  have e1 : y L = 0.5 * w L := by rw [k, (p1_formula hE (by linarith) hL hF.le h1).1]; field_simp; norm_num
  have e2 : a (0.8 * L) = 0.512 * w L := by rw [k, (p1_formula hE hI (by linarith) hF.le h2).1]; ring
  exact ⟨e1, e2, by rw [e1, e2]; linarith⟩
example := kviz_dvojni (F := 5) one_pos one_pos two_pos (by norm_num) (kz_ex 1 1 0 5 2) (kz_ex 1 (2 * 1) 0 5 2) (kz_ex 1 1 0 5 (0.8 * 2))
/-- Moment konzole s silo F na razdalji a od vpetja: desno od sile je 0. -/ noncomputable def Ma (F a x : ℝ) : ℝ := -F * max (a - x) 0
/-- Pod bremenom na razdalji a ≤ L; na polovici deske je poves pod skakalcem osmina.
trditev: UNI-UMFS-MEH2/upogibnica#kviz-deska
besedilo: »Pod bremenom na razdalji $a$ je poves $F a^3/(3 E I)$. Pri $a = L/2$ je to $(1/2)^3 = 1/8$ povesa na koncu.« -/
theorem kviz_deska {E I F a L : ℝ} {w v y z : ℝ → ℝ} (hE : 0 < E) (hI : 0 < I) (ha : 0 < a) (haL : a ≤ L) (hF : 0 < F) (u : Upog E I (Ma F a) L w v) (h0 : w 0 = 0)
    (h1 : v 0 = 0) (h : Konzola E I 0 F L y z) : w a = F * a ^ 3 / (3 * E * I) ∧ (a = L / 2 → w a = (1 / 2) ^ 3 * y L) ∧ ((1 / 2) ^ 3 : ℝ) = 1 / 8 := by
  have hK := mul_pos hE hI
  have e : w a = F * a ^ 3 / (3 * E * I) := by
    have k := (resi (a := 0) (b := -(F / 6)) (c := F * a / 2) hK.ne' (omeji u haL) (fun x hx => by rw [Ma, max_eq_left (by linarith [hx.2])]; ring) a ⟨ha.le, le_rfl⟩).2
    rw [h0, h1] at k
    refine mul_left_cancel₀ hK.ne' ?_
    rw [k]; field_simp; ring
  refine ⟨e, fun k => ?_, by norm_num⟩
  rw [e, (p1_formula hE hI (by linarith) hF.le h).1, k]; ring
/-- pomozno -/ theorem Ma_z : Continuous (Ma 5 1) := by unfold Ma; fun_prop
example := (kviz_deska (F := 5) one_pos one_pos one_pos (by norm_num) (by norm_num) (obU Ma_z 1 1 2 0) (ob0 _ _ _) (obv _ _ _) (kz_ex 1 1 0 5 2)).2.1 (by norm_num)

end Evklid.Lekcije.UNI_UMFS_MEH2.Upogibnica
