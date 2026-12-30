/-
vir: content/lessons/MAT-OS-7/obseg-in-ploscina-trikotnika.md
sha256: ffdb4d0316c349fe50821285206d71786c982672b3bcfdafa65cb0888fd24bfe
Model: trikotnik z osnovnico a > 0 in višino h > 0 postavimo v ravnino ℝ × ℝ s koordinatama (y, x): y je višina
nad osnovnico, x vodoravna lega. Oglišča so (0, 0), (0, a) in vrh (h, s); s je »zamik vrha« (simulacija), vsak
realen s je dovoljen (s < 0 ali s > a: višina pade zunaj, na podaljšek osnovnice). Trikotnik je množica točk,
ki na višini y ∈ [0, h] ležijo med stranicama: `regionBetween` (vodoravna daljica brez krajišč; robovi imajo mero
0), ploščina je Lebesgueova mera `volume` v ℝ × ℝ. Dolžini poševnih stranic sta po formuli za razdaljo
√(h² + s²) in √(h² + (a − s)²); obseg je vsota treh stranic (`obseg`). Konkretni trikotniki iz lekcije so dani
z a, h, s; da imajo stranice iz lekcije (13, 13, 10; 5, 5, 8 …), je dokazano. Splošni trikotnik ABC je konveksna
ogrinjača (`lik`) treh točk ravnine ℝ × ℝ, ploščina (`pl`) je njena mera, dolžina stranice je razdalja (`raz`), višina
(`Visina`) pa razdalja oglišča do pravokotnega nožišča na premici nasprotne stranice (tudi na podaljšku); a = |BC|,
b = |CA|, c = |AB|; `obs` je vsota stranic. Decimalna števila so točni ulomki
(4,8 = 24/5, 0,5 = 1/2); enote (cm, m) so le v docstringih, 0,5 m = 50 cm je 1/2 · 100 = 50.
Ni v Leanu: risbe, simulacija in zgodba (dokazani so računi in splošni trditvi, da ploščina ni odvisna od zamika
vrha in da je obseg najmanjši, ko je vrh nad sredino); definicije in poimenovanja (osnovnica, višina, pripadajoča
stranica, kaj je v_c: Preveri se 1, opis); »pravokotni trikotnik: samo tu smeš
množiti dve stranici« je dokazano le za stranici ob oglišču (0, 0) (a · √(h² + s²)/2 je ploščina natanko pri s = 0);
»višini na stranici ob topem kotu padeta zunaj« je dokazano za
stranico, postavljeno kot osnovnica a (top kot ob (0, a) ali (0, 0) natanko tedaj, ko vrh ni nad [0, a]; da lahko
za osnovnico postavimo katerokoli stranico, je opis); razrez z višino na dva pravokotna trikotnika in »diagonala razpolovi pravokotnik« (dokazana je algebra
s·h/2 + (a − s)·h/2 = a·h/2 in da je ploščina pravokotnika a·h, trikotnika pa pol tega); rast obsega z oddaljenostjo vrha
je dokazana za vrh zunaj osnovnice (med sredino in ogliščem le, da je nad sredino najmanjši); hipotenuza ruti »približno 136 cm« je dokazana kot 135,5 < √18432 < 136,5; postopek
»Korak za korakom«, Pogoste napake 4 in Primer 2, korak 2 (višina mora pripadati osnovnici, stranice c ne smemo
vzeti, ker v_a ne pade nanjo: opis), zadnja alineja Povzetka (rob je
obseg, površina je ploščina, opis), nasveti o enotah in besedilo napačnih odgovorov v Preveri se (dokazane so napačne vrednosti);
v zgodbi, da sta pol kvadrata dve enaki ruti (dokazano 96 · 96 = 9216 in 9216 : 2 = 4608 ter ploščina modela).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.ObsegInPloscinaTrikotnika

open MeasureTheory Set

/-- Model: trikotnik z oglišči (0, 0), (0, a) in vrhom (h, s) v koordinatah (y, x): na višini y ∈ [0, h] so
točke z x med levo stranico s·y/h in desno stranico s·y/h + a·(1 − y/h). -/
noncomputable def trikotnik (a h s : ℝ) : Set (ℝ × ℝ) :=
  regionBetween (fun y => s * y / h) (fun y => s * y / h + a * (1 - y / h)) (Icc 0 h)

/-- Model: obseg trikotnika (osnovnica a in poševni stranici √(h² + s²), √(h² + (a − s)²)). -/
noncomputable def obseg (a h s : ℝ) : ℝ := a + √(h ^ 2 + s ^ 2) + √(h ^ 2 + (a - s) ^ 2)

/-! ## Orodja: ploščina kot mera iz oglišč, višina -/

section

open scoped Pointwise

/-- Ploščina lika v ravnini ℝ × ℝ (Lebesgueova mera). -/
noncomputable def pl (S : Set (ℝ × ℝ)) : ℝ := (volume S).toReal

/-- Večkotnik z danimi oglišči in notranjostjo (konveksna ogrinjača). -/
def lik (O : Set (ℝ × ℝ)) : Set (ℝ × ℝ) := convexHull ℝ O

/-- Ploščina slike lika pri preslikavi (s, t) ↦ A + s·u + t·v: množi se z |det(u, v)|.
pomozno -/
theorem pl_slika (S : Set (ℝ × ℝ)) (A u v : ℝ × ℝ) :
    pl (lik ((fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S)) = |u.1 * v.2 - v.1 * u.2| * pl (lik S) := by
  let L : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ := Matrix.toLin (Module.Basis.finTwoProd ℝ) (Module.Basis.finTwoProd ℝ) !![u.1, v.1; u.2, v.2]
  have hL : ∀ p, L p = p.1 • u + p.2 • v := by
    intro p; simp only [L, Matrix.toLin_finTwoProd_apply]; ext <;> simp <;> ring
  have hd : LinearMap.det L = u.1 * v.2 - v.1 * u.2 := by
    simp only [L, LinearMap.det_toLin, Matrix.det_fin_two_of]
  have h1 : (fun p : ℝ × ℝ => A + (p.1 • u + p.2 • v)) '' S = A +ᵥ (L '' S) := by
    rw [show A +ᵥ (L '' S) = (fun x => A + x) '' (L '' S) from rfl, image_image]; simp only [hL]
  rw [pl, pl, lik, lik, h1, convexHull_vadd, ← LinearMap.image_convexHull, measure_vadd,
    Measure.addHaar_image_linearMap, ENNReal.toReal_mul, hd, ENNReal.toReal_ofReal (abs_nonneg _)]

/-- Trikotnik (0, 0), (1, 0), (0, 1) je množica x ≥ 0, y ≥ 0, x + y ≤ 1.
pomozno -/
theorem lik_T0 : lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} = {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
  apply Subset.antisymm
  · refine convexHull_min ?_ ?_
    · rintro p (rfl | rfl | rfl) <;> norm_num
    · rintro p ⟨h1, h2, h3⟩ q ⟨h4, h5, h6⟩ a b ha hb hab
      simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      refine ⟨by positivity, by positivity, by nlinarith⟩
  · rintro ⟨x, y⟩ ⟨h1, h2, h3⟩; simp only at h1 h2 h3
    have h := (convex_convexHull ℝ {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}).sum_mem
      (t := (Finset.univ : Finset (Fin 3))) (w := ![1 - x - y, x, y]) (z := ![(0, 0), (1, 0), (0, 1)])
      (by intro i _; fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_three]; ring)
      (by intro i _; apply subset_convexHull; fin_cases i <;> simp)
    simpa [Fin.sum_univ_three, lik] using h

/-- Ploščina trikotnika (0, 0), (1, 0), (0, 1) je 1/2.
pomozno -/
theorem pl_T0 : pl (lik {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)}) = 1 / 2 := by
  have h : volume {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ENNReal.ofReal (1 / 2) := by
    have hm : MeasurableSet {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} := by
      apply IsClosed.measurableSet
      exact (isClosed_le continuous_const continuous_fst).inter
        ((isClosed_le continuous_const continuous_snd).inter
          (isClosed_le (continuous_fst.add continuous_snd) continuous_const))
    rw [Measure.volume_eq_prod, Measure.prod_apply hm]
    have e : ∀ x : ℝ, volume (Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1}) =
        (Icc (0 : ℝ) 1).indicator (fun x => ENNReal.ofReal (1 - x)) x := by
      intro x
      by_cases hx : x ∈ Icc (0 : ℝ) 1
      · rw [indicator_of_mem hx]; have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = Icc 0 (1 - x) := by
          ext y; simp only [mem_preimage, mem_ofPred_eq, mem_Icc]; constructor
          · rintro ⟨-, h2, h3⟩; exact ⟨h2, by linarith⟩
          · rintro ⟨h2, h3⟩; exact ⟨hx.1, h2, by linarith⟩
        rw [this, Real.volume_Icc, sub_zero]
      · rw [indicator_of_notMem hx]; have : Prod.mk x ⁻¹' {p : ℝ × ℝ | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1} = ∅ := by
          ext y; simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]; rintro ⟨h1, h2, h3⟩; exact hx ⟨h1, by linarith⟩
        rw [this, measure_empty]
    simp_rw [e]
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal]
    · congr 1; rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
      rw [intervalIntegral.integral_sub (f := fun _ : ℝ => (1 : ℝ)) (g := fun x : ℝ => x) intervalIntegrable_const
        (continuous_id.intervalIntegrable 0 1)]
      norm_num
    · exact (by fun_prop : Continuous fun x : ℝ => 1 - x).integrableOn_Icc
    · filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
      simp only [Pi.zero_apply]; linarith [hx.2]
  rw [pl, lik_T0, h, ENNReal.toReal_ofReal (by norm_num)]

/-- Ploščina trikotnika z danimi oglišči.
pomozno -/
theorem pl_trik (A B C : ℝ × ℝ) : pl (lik {A, B, C}) = |(B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)| / 2 := by
  have h : ({A, B, C} : Set (ℝ × ℝ)) =
      (fun p : ℝ × ℝ => A + (p.1 • (B - A) + p.2 • (C - A))) '' {((0 : ℝ), (0 : ℝ)), (1, 0), (0, 1)} := by
    simp [image_insert_eq]
  rw [h, pl_slika, pl_T0]; simp only [Prod.fst_sub, Prod.snd_sub]; ring

end

/-- Razdalja med točkama ravnine (Pitagorov izrek): dolžina daljice. -/
noncomputable def raz (A B : ℝ × ℝ) : ℝ := √((A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2)

/-- v je višina iz R na stranico PQ: N leži na premici PQ (na stranici ali njenem podaljšku), RN ⟂ PQ in |RN| = v. -/
def Visina (P Q R : ℝ × ℝ) (v : ℝ) : Prop :=
  ∃ N : ℝ × ℝ, (∃ t : ℝ, N = P + t • (Q - P)) ∧ (Q.1 - P.1) * (R.1 - N.1) + (Q.2 - P.2) * (R.2 - N.2) = 0 ∧ raz R N = v

/-- Pomožno: |AB| = r natanko tedaj, ko je vsota kvadratov razlik r² (r ≥ 0).
pomozno -/
theorem raz_iff (A B : ℝ × ℝ) {r : ℝ} (hr : 0 ≤ r) : raz A B = r ↔ (A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2 = r ^ 2 := by
  unfold raz
  constructor
  · intro h; rw [← h, Real.sq_sqrt (by positivity)]
  · intro h; rw [h, Real.sqrt_sq hr]

/-- Pomožno: dolžina je nenegativna.
pomozno -/
theorem raz_nonneg (A B : ℝ × ℝ) : 0 ≤ raz A B := Real.sqrt_nonneg _

/-- Pomožno: |AB| = |BA|.
pomozno -/
theorem raz_comm (A B : ℝ × ℝ) : raz A B = raz B A := by unfold raz; congr 1; ring

/-- Pomožno: |det(Q − P, R − P)| = |PQ| · v za višino v iz R na PQ.
pomozno -/
theorem det_visina {P Q R : ℝ × ℝ} {v : ℝ} (h : Visina P Q R v) :
    |(Q.1 - P.1) * (R.2 - P.2) - (R.1 - P.1) * (Q.2 - P.2)| = raz P Q * v := by
  obtain ⟨N, ⟨t, hN⟩, ho, rfl⟩ := h
  have e1 : N.1 = P.1 + t * (Q.1 - P.1) := by rw [hN]; simp
  have e2 : N.2 = P.2 + t * (Q.2 - P.2) := by rw [hN]; simp
  unfold raz
  rw [← Real.sqrt_mul (by positivity), ← Real.sqrt_sq_eq_abs]
  congr 1
  rw [e1, e2] at ho ⊢
  linear_combination ((Q.1 - P.1) * (R.1 - (P.1 + t * (Q.1 - P.1))) + (Q.2 - P.2) * (R.2 - (P.2 + t * (Q.2 - P.2)))) * (-1) * ho
/-- Obseg trikotnika ABC: vsota dolžin stranic. -/
noncomputable def obs (A B C : ℝ × ℝ) : ℝ := raz B C + raz C A + raz A B

/-- Pomožno: ploščina trikotnika PQR je |PQ| · v/2 za višino v iz R na PQ.
pomozno -/
theorem pl_visina {P Q R : ℝ × ℝ} {v : ℝ} (h : Visina P Q R v) : pl (lik {P, Q, R}) = raz P Q * v / 2 := by
  rw [pl_trik, det_visina h]

/-- Pomožno: ploščina ni odvisna od vrstnega reda oglišč.
pomozno -/
theorem pl_krozno (A B C : ℝ × ℝ) : pl (lik {A, B, C}) = pl (lik {B, C, A}) := by
  congr 2; ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto

/-- Pomožno: trikotnik A(0, 0), B(8, 0), C(4, 3) ima stranice 5, 5, 8 in višine 24/5, 24/5, 3.
pomozno -/
theorem komolec : (raz (8, 0) (4, 3) = 5 ∧ raz (4, 3) (0, 0) = 5 ∧ raz (0, 0) (8, 0) = 8) ∧
    Visina (8, 0) (4, 3) (0, 0) (24 / 5) ∧ Visina (4, 3) (0, 0) (8, 0) (24 / 5) ∧ Visina (0, 0) (8, 0) (4, 3) 3 := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨(72 / 25, 96 / 25), ⟨32 / 25, ?_⟩, ?_, ?_⟩, ⟨(128 / 25, 96 / 25), ⟨-7 / 25, ?_⟩, ?_, ?_⟩,
    ⟨(4, 0), ⟨1 / 2, ?_⟩, ?_, ?_⟩⟩
  all_goals first
    | (rw [raz_iff _ _ (by norm_num)]; norm_num) | (ext <;> norm_num) | (norm_num)

/-! ## Splošna pravila -/

/-- Razlaga (Ploščina), Povzetek, simulacija, Preveri se 3: ploščina trikotnika z osnovnico a in višino h je
a · h/2, za vsak zamik vrha s (tudi pri topokotnem trikotniku, ko višina pade na podaljšek osnovnice).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#ploscina
besedilo: »$$p = \frac{a \cdot v_a}{2}$$« -/
theorem ploscina (a h s : ℝ) (ha : 0 < a) (hh : 0 < h) :
    volume (trikotnik a h s) = ENNReal.ofReal (a * h / 2) := by
  unfold trikotnik
  rw [Measure.volume_eq_prod]
  have hf : Continuous (fun y : ℝ => s * y / h) := by fun_prop
  have hg : Continuous (fun y : ℝ => s * y / h + a * (1 - y / h)) := by fun_prop
  rw [volume_regionBetween_eq_integral (hf.integrableOn_Icc) (hg.integrableOn_Icc) measurableSet_Icc
    (fun y hy => by
      have h1 : y / h ≤ 1 := (div_le_one hh).mpr hy.2
      nlinarith)]
  congr 1
  have e : ∀ y : ℝ, ((fun y => s * y / h + a * (1 - y / h)) - fun y => s * y / h) y = a - a / h * y := by
    intro y; simp only [Pi.sub_apply]; ring
  simp_rw [e]
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hh.le,
    intervalIntegral.integral_sub (f := fun _ : ℝ => a) (g := fun x : ℝ => a / h * x) intervalIntegrable_const
      ((continuous_const.mul continuous_id).intervalIntegrable 0 h),
    intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id]
  simp only [smul_eq_mul]
  field_simp
  ring

/-- Predpostavki `ploscina` se dajo izpolniti (a = 6, h = 4). -/
example := ploscina 6 4 3 (by norm_num) (by norm_num)

/-- Razlaga (Ploščina), Pogoste napake 2: pravokotnik okoli trikotnika (stranici a in h) ima ploščino a · h;
trikotnik ima pol te ploščine.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#pol-pravokotnika
besedilo: »Zmnožek $a \cdot v_a$ je ploščina celega pravokotnika okoli trikotnika. Trikotnik je le njegova polovica.« -/
theorem pol_pravokotnika (a h s : ℝ) (ha : 0 < a) (hh : 0 < h) :
    volume (Icc (0:ℝ) h ×ˢ Icc (0:ℝ) a) = ENNReal.ofReal (a * h) ∧
    volume (trikotnik a h s) = ENNReal.ofReal (a * h / 2) := by
  refine ⟨?_, ploscina a h s ha hh⟩
  rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
    ← ENNReal.ofReal_mul (by linarith)]
  congr 1; ring

/-- Predpostavki `pol_pravokotnika` se dajo izpolniti (a = 10, h = 12). -/
example := pol_pravokotnika 10 12 5 (by norm_num) (by norm_num)

/-- Razlaga (Obseg), Povzetek: obseg trikotnika ABC s stranicami a = |BC|, b = |CA|, c = |AB| je a + b + c, ne glede na to,
pri katerem oglišču začnemo; `obseg` modela (osnovnica a, višina h, zamik vrha s) je prav vsota razdalj med oglišči
(0, 0), (0, a), (h, s).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#obseg-vsota
besedilo: »Obseg trikotnika: $o = a + b + c$« -/
theorem obseg_vsota (A B C : ℝ × ℝ) (a b c h s : ℝ) (ha : raz B C = a) (hb : raz C A = b) (hc : raz A B = c)
    (h0 : 0 ≤ a) : obs A B C = a + b + c ∧ obs B C A = a + b + c ∧
    obseg a h s = raz (0, 0) (0, a) + raz (0, 0) (h, s) + raz (0, a) (h, s) := by
  refine ⟨by unfold obs; rw [ha, hb, hc], by unfold obs; rw [ha, hb, hc]; ring, ?_⟩
  unfold obseg raz
  simp only [zero_sub, neg_sq, sub_self]
  rw [show (0:ℝ) ^ 2 + a ^ 2 = a ^ 2 by ring, Real.sqrt_sq h0]

/-- Predpostavke `obseg_vsota` se dajo izpolniti (trikotnik 5, 5, 8). -/
example := obseg_vsota (0, 0) (8, 0) (4, 3) 5 5 8 4 3 komolec.1.1 komolec.1.2.1 komolec.1.2.2 (by norm_num)

/-- Razlaga (Ploščina), formule primerov: v poljubnem trikotniku ABC s stranico a = |BC| in višino v_a iz A na premico BC
(tudi če pade na podaljšek) je ploščina a · v_a/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#ploscina-splosno
besedilo: »$p = \dfrac{a \cdot v_a}{2}$« -/
theorem ploscina_splosno (A B C : ℝ × ℝ) (a v : ℝ) (ha : raz B C = a) (hv : Visina B C A v) :
    pl (lik {A, B, C}) = a * v / 2 := by
  rw [pl_krozno, pl_visina hv, ha]

/-- Predpostavki `ploscina_splosno` se dajo izpolniti (trikotnik 5, 5, 8, višina zunaj). -/
example := ploscina_splosno (0, 0) (8, 0) (4, 3) 5 (24 / 5) komolec.1.1 komolec.2.1

/-- Razlaga (Ploščina), Primer 4 (formula): na stranico c = |AB| z višino v_c iz C je ploščina c · v_c/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#ploscina-c
besedilo: »$p = \dfrac{c \cdot v_c}{2}$« -/
theorem ploscina_c (A B C : ℝ × ℝ) (c v : ℝ) (hc : raz A B = c) (hv : Visina A B C v) :
    pl (lik {A, B, C}) = c * v / 2 := by
  rw [pl_visina hv, hc]

/-- Predpostavki `ploscina_c` se dajo izpolniti (trikotnik 5, 5, 8). -/
example := ploscina_c (0, 0) (8, 0) (4, 3) 8 3 komolec.1.2.2 komolec.2.2.2

/-- Razlaga (Ploščina): isti obrazec velja za drugi dve stranici, p = b · v_b/2 in p = c · v_c/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#ploscina-drugi-stranici
besedilo: »Enako velja za drugi dve stranici: $p = \dfrac{b \cdot v_b}{2}$ in $p = \dfrac{c \cdot v_c}{2}$.« -/
theorem ploscina_drugi (A B C : ℝ × ℝ) (b c vb vc : ℝ) (hb : raz C A = b) (hc : raz A B = c) (h1 : Visina C A B vb)
    (h2 : Visina A B C vc) : pl (lik {A, B, C}) = b * vb / 2 ∧ pl (lik {A, B, C}) = c * vc / 2 :=
  ⟨by rw [pl_krozno, pl_krozno, pl_visina h1, hb], ploscina_c A B C c vc hc h2⟩

/-- Predpostavke `ploscina_drugi` se dajo izpolniti (trikotnik 5, 5, 8). -/
example := ploscina_drugi (0, 0) (8, 0) (4, 3) 5 8 (24 / 5) 3 komolec.1.2.1 komolec.1.2.2 komolec.2.2.1 komolec.2.2.2

/-- Povzetek (Ploščina): ploščina je ena sama, zato so vsi trije izrazi enaki: a · v_a/2 = b · v_b/2 = c · v_c/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#ploscina-vse-tri
besedilo: »Ploščina: $p = \dfrac{a \cdot v_a}{2} = \dfrac{b \cdot v_b}{2} = \dfrac{c \cdot v_c}{2}$« -/
theorem ploscina_vse_tri (A B C : ℝ × ℝ) (a b c va vb vc : ℝ) (ha : raz B C = a) (hb : raz C A = b) (hc : raz A B = c)
    (h1 : Visina B C A va) (h2 : Visina C A B vb) (h3 : Visina A B C vc) :
    pl (lik {A, B, C}) = a * va / 2 ∧ a * va / 2 = b * vb / 2 ∧ b * vb / 2 = c * vc / 2 := by
  have e1 := ploscina_splosno A B C a va ha h1
  have e2 := ploscina_drugi A B C b c vb vc hb hc h2 h3
  exact ⟨e1, by rw [← e1, e2.1], by rw [← e2.1, e2.2]⟩

/-- Predpostavke `ploscina_vse_tri` se dajo izpolniti (trikotnik 5, 5, 8 z višinami 4,8, 4,8 in 3). -/
example := ploscina_vse_tri (0, 0) (8, 0) (4, 3) 5 5 8 (24 / 5) (24 / 5) 3 komolec.1.1 komolec.1.2.1 komolec.1.2.2
  komolec.2.1 komolec.2.2.1 komolec.2.2.2

/-- Razlaga (Ploščina): višina razdeli osnovnico na dela s in a − s; polovici pravokotnikov s · h in (a − s) · h
skupaj data a · h/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#razrez-z-visino
besedilo: »Skupaj je trikotnik torej polovica pravokotnika:« -/
theorem razrez_z_visino (a h s : ℝ) : s * h / 2 + (a - s) * h / 2 = a * h / 2 := by ring

/-- Razlaga (Pravokotni trikotnik), Povzetek, Pogoste napake 1: pri s = 0 je stranica od (0, 0) do vrha (h, 0)
pravokotna na osnovnico in dolga h, zato je ploščina polovica zmnožka katet a · h/2. Zmnožek osnovnice in poševne
stranice √(h² + s²) ob istem oglišču da ploščino natanko tedaj, ko je s = 0 (kot pri (0, 0) je pravi).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#pravokotni
besedilo: »Samo tu smeš množiti dve stranici: $p = \dfrac{a \cdot b}{2}$, kjer sta $a$ in $b$ kateti.« -/
theorem pravokotni (a h s : ℝ) (ha : 0 < a) (hh : 0 < h) :
    volume (trikotnik a h 0) = ENNReal.ofReal (a * h / 2) ∧ √(h ^ 2 + 0 ^ 2) = h ∧
    (a * √(h ^ 2 + s ^ 2) / 2 = a * h / 2 ↔ s = 0) := by
  refine ⟨ploscina a h 0 ha hh, by simp [Real.sqrt_sq hh.le], ?_⟩
  constructor
  · intro e
    have e2 : √(h ^ 2 + s ^ 2) = h := by
      have := mul_left_cancel₀ ha.ne' (by linarith : a * √(h ^ 2 + s ^ 2) = a * h)
      exact this
    have e3 : h ^ 2 + s ^ 2 = h ^ 2 := by
      have := Real.sq_sqrt (by positivity : (0:ℝ) ≤ h ^ 2 + s ^ 2)
      rw [e2] at this; linarith
    nlinarith
  · rintro rfl; simp [Real.sqrt_sq hh.le]

/-- Predpostavki `pravokotni` se dajo izpolniti (a = 96, h = 96). -/
example := pravokotni 96 96 0 (by norm_num) (by norm_num)

/-- Pravokotni trikotnik (formula Primera 1, Povzetek): pri pravem kotu v C je kateta b = |AC| višina na kateto a = |CB|, zato
je ploščina a · b/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#pravokotni-kateti
besedilo: »Pravokotni trikotnik: $p = \dfrac{a \cdot b}{2}$« -/
theorem pravokotni_kateti (A B C : ℝ × ℝ) (a b : ℝ) (ha : raz C B = a) (hb : raz A C = b)
    (h : (B.1 - C.1) * (A.1 - C.1) + (B.2 - C.2) * (A.2 - C.2) = 0) :
    Visina C B A b ∧ pl (lik {A, B, C}) = a * b / 2 := by
  have hv : Visina C B A b := ⟨C, ⟨0, by simp⟩, h, hb⟩
  refine ⟨hv, ?_⟩
  rw [← ha, ← pl_visina hv]
  congr 2; ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto

/-- Predpostavke `pravokotni_kateti` se dajo izpolniti (A(0, 3), B(4, 0), C(0, 0)). -/
example := pravokotni_kateti (0, 3) (4, 0) (0, 0) 4 3 (by rw [raz_iff _ _ (by norm_num)]; norm_num)
  (by rw [raz_iff _ _ (by norm_num)]; norm_num) (by norm_num)

/-- Razlaga (Topokotni trikotnik): pri s > a pade višina iz vrha zunaj osnovnice [0, a] in kot pri (0, a) je top
(skalarni produkt stranic iz (0, a), (0, −a) · (h, s − a) = −a(s − a), je negativen).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#topokotni
besedilo: »Pri topokotnem trikotniku lahko višina pade na podaljšek stranice.« -/
theorem topokotni (a h s : ℝ) (ha : 0 < a) (hs : a < s) : s ∉ Icc 0 a ∧ 0 * h + (-a) * (s - a) < 0 := by
  refine ⟨fun h' => by linarith [h'.2], by nlinarith⟩

/-- Predpostavki `topokotni` se dajo izpolniti (a = 5, s = 32/5 iz Primera 2). -/
example := topokotni 5 (24 / 5) (32 / 5) (by norm_num) (by norm_num)

/-- Razlaga (Topokotni trikotnik), obrat: če je kot ob oglišču osnovnice top (pri (0, a): skalarni produkt
(0, −a) · (h, s − a) < 0; pri (0, 0): (0, a) · (h, s) < 0), višina na osnovnico pade zunaj [0, a]. Ker je
osnovnica stranica ob tem topem kotu, je to trditev »višina na stranico ob topem kotu pade zunaj«.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#topokotni-obrat
besedilo: »Višini na stranici ob topem kotu padeta zunaj trikotnika, na podaljšek stranice.« -/
theorem topokotni_obrat (a h s : ℝ) (ha : 0 < a) :
    (0 * h + (-a) * (s - a) < 0 → a < s ∧ s ∉ Icc 0 a) ∧
    (0 * h + a * s < 0 → s < 0 ∧ s ∉ Icc 0 a) := by
  constructor
  · intro e
    have : a < s := by nlinarith
    exact ⟨this, fun h' => by linarith [h'.2]⟩
  · intro e
    have : s < 0 := by nlinarith
    exact ⟨this, fun h' => by linarith [h'.1]⟩

/-- Predpostavka `topokotni_obrat` se da izpolniti (a = 5); top kot ob (0, 5) pri s = 32/5 iz Primera 2. -/
example := (topokotni_obrat 5 (24 / 5) (32 / 5) (by norm_num)).1 (by norm_num)

/-- Razlaga (simulacija), Korak za korakom, Preveri se 3: obseg je najmanjši, ko je vrh nad sredino osnovnice
(s = a/2); pri ostalih legah vrha je obseg enak ali večji.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#obseg-najmanjsi
besedilo: »| nad sredino | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | najmanjši |« -/
theorem obseg_najmanjsi (a h s : ℝ) : obseg a h (a / 2) ≤ obseg a h s := by
  simp only [obseg]
  have hm : √(h ^ 2 + (a / 2) ^ 2) + √(h ^ 2 + (a - a / 2) ^ 2) = √(4 * h ^ 2 + a ^ 2) := by
    rw [show a - a / 2 = a / 2 by ring, ← two_mul,
      show 4 * h ^ 2 + a ^ 2 = 2 ^ 2 * (h ^ 2 + (a / 2) ^ 2) by ring,
      Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  set u := √(h ^ 2 + s ^ 2) with hu_def
  set w := √(h ^ 2 + (a - s) ^ 2) with hw_def
  have hu : 0 ≤ u := Real.sqrt_nonneg _
  have hw : 0 ≤ w := Real.sqrt_nonneg _
  have hu2 : u ^ 2 = h ^ 2 + s ^ 2 := Real.sq_sqrt (by positivity)
  have hw2 : w ^ 2 = h ^ 2 + (a - s) ^ 2 := Real.sq_sqrt (by positivity)
  have huw : h ^ 2 + s * (a - s) ≤ u * w := by
    have e : u * w = √((h ^ 2 + s ^ 2) * (h ^ 2 + (a - s) ^ 2)) :=
      (Real.sqrt_mul (by positivity) _).symm
    rw [e]
    refine le_trans (le_abs_self _) (Real.abs_le_sqrt ?_)
    nlinarith [sq_nonneg (h * (a - s) - h * s)]
  have key : √(4 * h ^ 2 + a ^ 2) ≤ u + w := by
    calc √(4 * h ^ 2 + a ^ 2) ≤ √((u + w) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
      _ = u + w := Real.sqrt_sq (by positivity)
  linarith

/-! ## Zakaj se tega učimo in razlaga -/

/-- Uvod, Razlaga (preglednica): ozek obliž (osnovnica 10, višina 12, vrh nad sredino) ima stranici 13 in 13;
širok obliž (osnovnica 24, višina 5) ima stranici 13 in 13; drugi ima za 24 − 10 = 14 daljši rob.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#oblizi-stranice
besedilo: »Prvi obliž ima nad stranico $10\,\text{cm}$ višino $12\,\text{cm}$, drugi nad stranico $24\,\text{cm}$ višino $5\,\text{cm}$:« -/
theorem oblizi_stranice : √((12:ℝ) ^ 2 + 5 ^ 2) = 13 ∧ √((12:ℝ) ^ 2 + (10 - 5) ^ 2) = 13 ∧
    √((5:ℝ) ^ 2 + 12 ^ 2) = 13 ∧ √((5:ℝ) ^ 2 + (24 - 12) ^ 2) = 13 ∧ (24:ℝ) - 10 = 14 := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num⟩ <;>
  · rw [Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)]; norm_num

/-- Uvod, Razlaga (preglednica), Pogoste napake 3: oba obliža pokrijeta natanko 60 cm² (10 · 12/2 = 24 · 5/2 = 60),
obseg prvega je 10 + 13 + 13 = 36 cm, drugega 24 + 13 + 13 = 50 cm: daljši rob, enaka ploščina.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#oblizi-enaka-ploscina
besedilo: »Presenečenje: oba pokrijeta **natanko enako** kože, po $60\,\text{cm}^2$.« -/
theorem oblizi : volume (trikotnik 10 12 5) = ENNReal.ofReal 60 ∧ volume (trikotnik 24 5 12) = ENNReal.ofReal 60 ∧
    obseg 10 12 5 = 10 + 13 + 13 ∧ (10:ℝ) + 13 + 13 = 36 ∧ obseg 24 5 12 = 24 + 13 + 13 ∧
    (24:ℝ) + 13 + 13 = 50 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := oblizi_stranice
  refine ⟨?_, ?_, ?_, by norm_num, ?_, by norm_num⟩
  · rw [ploscina 10 12 5 (by norm_num) (by norm_num)]; norm_num
  · rw [ploscina 24 5 12 (by norm_num) (by norm_num)]; norm_num
  · simp only [obseg]; rw [h1, h2]
  · simp only [obseg]; rw [h3, h4]

/-- Razlaga (Obseg): obsega obližev: 10 + 13 + 13 = 36 cm in 24 + 13 + 13 = 50 cm.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#oblizi-obseg
besedilo: »Prvi obliž ima obseg $10 + 13 + 13 = 36\,\text{cm}$, drugi $24 + 13 + 13 = 50\,\text{cm}$.« -/
theorem oblizi_obseg : (obseg 10 12 5 = 10 + 13 + 13 ∧ (10:ℝ) + 13 + 13 = 36) ∧
    obseg 24 5 12 = 24 + 13 + 13 ∧ (24:ℝ) + 13 + 13 = 50 :=
  ⟨⟨oblizi.2.2.1, oblizi.2.2.2.1⟩, oblizi.2.2.2.2.1, oblizi.2.2.2.2.2⟩

/-- Razlaga (mamljiva napačna ideja), Pogoste napake 1: 13 · 13/2 = 84,5 ni 60.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#napacna-ideja
besedilo: »Preizkusimo to na prvem obližu: $\dfrac{13 \cdot 13}{2} = 84{,}5$.« -/
theorem napacna_ideja : (13:ℝ) * 13 / 2 = 169 / 2 ∧ (169:ℝ) / 2 ≠ 60 := by norm_num

/-- Razlaga, premisli 1: kos, prerezan vzdolž višine, ima osnovnico 5 in višino 12, je pravokotni trikotnik
(vrh nad ogliščem, s = 0) s ploščino 5 · 12/2 = 30 = 60/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#polovica-obliza
besedilo: »zato ploščino $\dfrac{5 \cdot 12}{2} = 30\,\text{cm}^2$, pol od $60\,\text{cm}^2$. Kosa sta pravokotna trikotnika.« -/
theorem polovica_obliza : volume (trikotnik 5 12 0) = ENNReal.ofReal 30 ∧ (5:ℝ) * 12 / 2 = 30 ∧
    (60:ℝ) / 2 = 30 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [ploscina 5 12 0 (by norm_num) (by norm_num)]; norm_num

/-- Razlaga (simulacija), Korak za korakom (preglednica): a = 6, v = 4: ploščina je 6 · 4/2 = 12 za vsak zamik
vrha s; obseg nad sredino je 6 + 5 + 5 = 16, nad ogliščem 6 + 4 + √52, kar je več kot 16 (obseg se spremeni).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#simulacija
besedilo: »Opazuj: poševni stranici se daljšata ali krajšata, obseg se spreminja, ploščina pa ostane $12$.« -/
theorem simulacija (s : ℝ) : volume (trikotnik 6 4 s) = ENNReal.ofReal 12 ∧ (6:ℝ) * 4 = 24 ∧
    obseg 6 4 3 = 16 ∧ obseg 6 4 0 = 6 + 4 + √52 ∧ obseg 6 4 3 < obseg 6 4 0 := by
  have h5 : √((4:ℝ) ^ 2 + 3 ^ 2) = 5 := by
    rw [show (4:ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h5' : √((4:ℝ) ^ 2 + (6 - 3) ^ 2) = 5 := by
    rw [show (4:ℝ) ^ 2 + (6 - 3) ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h4 : √((4:ℝ) ^ 2 + 0 ^ 2) = 4 := by
    rw [show (4:ℝ) ^ 2 + 0 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h52 : √((4:ℝ) ^ 2 + (6 - 0) ^ 2) = √52 := by norm_num
  have hlt : (6:ℝ) < √52 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have o3 : obseg 6 4 3 = 16 := by simp only [obseg]; rw [h5, h5']; norm_num
  have o0 : obseg 6 4 0 = 6 + 4 + √52 := by simp only [obseg]; rw [h4, h52]
  refine ⟨?_, by norm_num, o3, o0, ?_⟩
  · rw [ploscina 6 4 s (by norm_num) (by norm_num)]; norm_num
  · rw [o3, o0]; linarith

/-- Razlaga (premisli o drsenju vrha): pri isti osnovnici a in isti višini h je ploščina a · h/2 za vsak zamik vrha s; poševna
stranica iz (0, 0) se pri 0 ≤ s < t podaljša, ploščina pa ostane enaka.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#drsenje-vrha
besedilo: »Osnovnica ostane ista, vrh pa je ves čas enako visoko nad njo, zato se višina ne spremeni. V obrazcu $p = \dfrac{a \cdot v_a}{2}$ ni poševnih stranic, zato njihovo daljšanje ploščine ne spremeni.« -/
theorem drsenje_vrha (a h s t : ℝ) (ha : 0 < a) (hh : 0 < h) (hs : 0 ≤ s) (hst : s < t) :
    volume (trikotnik a h s) = ENNReal.ofReal (a * h / 2) ∧ volume (trikotnik a h t) = volume (trikotnik a h s) ∧
    √(h ^ 2 + s ^ 2) < √(h ^ 2 + t ^ 2) := by
  refine ⟨ploscina a h s ha hh, by rw [ploscina a h s ha hh, ploscina a h t ha hh], ?_⟩
  exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith)

/-- Predpostavke `drsenje_vrha` se dajo izpolniti (a = 6, h = 4, vrh od 3 do 5). -/
example := drsenje_vrha 6 4 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak za korakom (tabela, nad ogliščem): vrh nad ogliščem (s = 0): 6 · 4 = 24, ploščina 12, obseg večji kot nad sredino.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#tabela-oglisce
besedilo: »| nad ogliščem | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | večji |« -/
theorem tabela_oglisce : (6:ℝ) * 4 = 24 ∧ volume (trikotnik 6 4 0) = ENNReal.ofReal 12 ∧ obseg 6 4 3 < obseg 6 4 0 :=
  ⟨by norm_num, (simulacija 0).1, (simulacija 0).2.2.2.2⟩

/-- Pomožno: zunaj osnovnice obseg z oddaljevanjem vrha strogo raste.
pomozno -/
theorem obseg_raste (a h s t : ℝ) (ha : 0 < a) :
    (a ≤ s → s < t → obseg a h s < obseg a h t) ∧ (s ≤ 0 → t < s → obseg a h s < obseg a h t) ∧
    obseg a h a = obseg a h 0 := by
  unfold obseg
  refine ⟨fun h1 h2 => ?_, fun h1 h2 => ?_, ?_⟩
  · have e1 : √(h ^ 2 + s ^ 2) < √(h ^ 2 + t ^ 2) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    have e2 : √(h ^ 2 + (a - s) ^ 2) < √(h ^ 2 + (a - t) ^ 2) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    linarith
  · have e1 : √(h ^ 2 + s ^ 2) < √(h ^ 2 + t ^ 2) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    have e2 : √(h ^ 2 + (a - s) ^ 2) < √(h ^ 2 + (a - t) ^ 2) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    linarith
  · rw [sub_self, sub_zero]; ring

/-- Korak za korakom (tabela, daleč ob strani): vrh zunaj osnovnice (s > 6 ali s < 0): 6 · 4 = 24, ploščina 12, obseg pa še
večji kot nad ogliščem in z oddaljevanjem vrha še raste na obeh straneh (desno za 6 < s < t, levo za t < s < 0).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#tabela-dalec
besedilo: »| daleč ob strani | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | še večji |« -/
theorem tabela_dalec (s t : ℝ) : (6:ℝ) * 4 = 24 ∧ volume (trikotnik 6 4 s) = ENNReal.ofReal 12 ∧
    (6 < s → obseg 6 4 0 < obseg 6 4 s) ∧ (s < 0 → obseg 6 4 0 < obseg 6 4 s) ∧
    (6 < s → s < t → obseg 6 4 s < obseg 6 4 t) ∧ (s < 0 → t < s → obseg 6 4 s < obseg 6 4 t) := by
  refine ⟨by norm_num, (simulacija s).1, fun h => ?_, fun h => ?_, fun h h' => ?_, fun h h' => ?_⟩
  · have k := obseg_raste 6 4 6 s (by norm_num)
    rw [← k.2.2]; exact k.1 le_rfl h
  · exact (obseg_raste 6 4 0 s (by norm_num)).2.1 le_rfl h
  · exact (obseg_raste 6 4 s t (by norm_num)).1 h.le h'
  · exact (obseg_raste 6 4 s t (by norm_num)).2.1 h.le h'

/-- Predpostavke v `tabela_dalec` se dajo izpolniti (vrh pri 7 in nato pri 10; levo pri −1 in nato pri −4). -/
example := (tabela_dalec 7 10).2.2.2.2.1 (by norm_num) (by norm_num)
example := (tabela_dalec (-1) (-4)).2.2.2.2.2 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1 (ruta): kateti 96 in 96: o = 96 + 96 + 136 = 328 cm (s hipotenuzo, zaokroženo na 136),
p = 96 · 96/2 = 4608 cm²; ruta je pravokotni trikotnik modela z a = h = 96, s = 0.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer1-ruta
besedilo: »Odgovor: potrebuješ $328\,\text{cm}$ traku, v ruti je $4608\,\text{cm}^2$ blaga.« -/
theorem primer1 : (96:ℝ) + 96 + 136 = 328 ∧ (96:ℝ) * 96 / 2 = 4608 ∧
    volume (trikotnik 96 96 0) = ENNReal.ofReal 4608 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [ploscina 96 96 0 (by norm_num) (by norm_num)]; norm_num

/-- Primer 1, korak 2: trikotnik s pravim kotom v C in katetama 96 ima eno kateto za višino na drugo, zato je ploščina
96 · 96/2 = 4608.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer1-ploscina
besedilo: »Kateti sta pravokotni, zato je ena višina na drugo: $p = \dfrac{96 \cdot 96}{2} = 4608\,\text{cm}^2$.« -/
theorem primer1_ploscina (A B C : ℝ × ℝ) (ha : raz C B = 96) (hb : raz A C = 96)
    (h : (B.1 - C.1) * (A.1 - C.1) + (B.2 - C.2) * (A.2 - C.2) = 0) :
    Visina C B A 96 ∧ pl (lik {A, B, C}) = 96 * 96 / 2 ∧ (96:ℝ) * 96 / 2 = 4608 :=
  ⟨(pravokotni_kateti A B C 96 96 ha hb h).1, (pravokotni_kateti A B C 96 96 ha hb h).2, by norm_num⟩

/-- Predpostavke `primer1_ploscina` se dajo izpolniti (A(0, 96), B(96, 0), C(0, 0)). -/
example := primer1_ploscina (0, 96) (96, 0) (0, 0) (by rw [raz_iff _ _ (by norm_num)]; norm_num)
  (by rw [raz_iff _ _ (by norm_num)]; norm_num) (by norm_num)

/-- Primer 1: hipotenuza √(96² + 96²) = √18432 je približno 136 (135,5 < √18432 < 136,5), zato se točni obseg
96 + 96 + √18432 od 328 razlikuje za manj kot 1/2.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer1-obseg
besedilo: »Trak gre po robu, zato računamo obseg: $o = 96 + 96 + 136 = 328\,\text{cm}$.« -/
theorem primer1_hipotenuza : (96:ℝ) ^ 2 + 96 ^ 2 = 18432 ∧ 271 / 2 < √(18432:ℝ) ∧ √(18432:ℝ) < 273 / 2 ∧
    |obseg 96 96 0 - 328| < 1 / 2 := by
  have h1 : (271:ℝ) / 2 < √18432 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(18432:ℝ) < 273 / 2 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h96 : √((96:ℝ) ^ 2 + 0 ^ 2) = 96 := by
    rw [show (96:ℝ) ^ 2 + 0 ^ 2 = 96 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hh : √((96:ℝ) ^ 2 + (96 - 0) ^ 2) = √18432 := by norm_num
  refine ⟨by norm_num, h1, h2, ?_⟩
  simp only [obseg]; rw [h96, hh, abs_lt]; constructor <;> linarith

/-- Primer 2 (obliž za komolec): o = 5 + 5 + 8 = 18 cm; p = 5 · 4,8/2 = 12 cm²; preizkus z osnovnico c = 8 in
v_c = 3: 8 · 3/2 = 12. Trikotnik je topokoten (5² + 5² < 8²).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer2-komolec
besedilo: »Odgovor: obseg je $18\,\text{cm}$, ploščina $12\,\text{cm}^2$.« -/
theorem primer2 : (5:ℝ) + 5 + 8 = 18 ∧ (5:ℝ) * (24 / 5) / 2 = 12 ∧ (8:ℝ) * 3 / 2 = 12 ∧
    (5:ℝ) ^ 2 + 5 ^ 2 < 8 ^ 2 := by norm_num

/-- Primer 2, korak 1: trikotnik s stranicami a = 5, b = 5, c = 8 ima obseg 5 + 5 + 8 = 18.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer2-obseg
besedilo: »Obseg: $o = 5 + 5 + 8 = 18\,\text{cm}$.« -/
theorem primer2_obseg (A B C : ℝ × ℝ) (ha : raz B C = 5) (hb : raz C A = 5) (hc : raz A B = 8) :
    obs A B C = 5 + 5 + 8 ∧ (5:ℝ) + 5 + 8 = 18 := by
  refine ⟨by unfold obs; rw [ha, hb, hc], by norm_num⟩

/-- Predpostavke `primer2_obseg` se dajo izpolniti (A(0, 0), B(8, 0), C(4, 3)). -/
example := primer2_obseg (0, 0) (8, 0) (4, 3) komolec.1.1 komolec.1.2.1 komolec.1.2.2

/-- Primer 2, korak 3: v vsakem trikotniku s stranicami 5, 5, 8 je višina na a = 5 res 4,8, zato je ploščina
5 · 4,8/2 = 12.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer2-ploscina
besedilo: »$p = \dfrac{5 \cdot 4{,}8}{2} = 12\,\text{cm}^2$.« -/
theorem primer2_ploscina (A B C : ℝ × ℝ) (v : ℝ) (ha : raz B C = 5) (hb : raz C A = 5) (hc : raz A B = 8)
    (hv : Visina B C A v) : v = 4.8 ∧ pl (lik {A, B, C}) = 5 * 4.8 / 2 ∧ (5:ℝ) * 4.8 / 2 = 12 := by
  have h12 : pl (lik {A, B, C}) = 12 := by
    rw [raz_iff _ _ (by norm_num)] at ha hb hc
    rw [pl_trik, ← Real.sqrt_sq_eq_abs, show ((B.1 - A.1) * (C.2 - A.2) - (C.1 - A.1) * (B.2 - A.2)) ^ 2 = 24 ^ 2 by
      have hi : (B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2) = 32 := by linarith
      calc _ = ((A.1 - B.1) ^ 2 + (A.2 - B.2) ^ 2) * ((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2) -
            ((B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2)) ^ 2 := by ring
        _ = _ := by rw [hc, hb, hi]; norm_num, Real.sqrt_sq (by norm_num)]
    norm_num
  have e := ploscina_splosno A B C 5 v ha hv
  have hv' : v = 4.8 := by rw [h12] at e; norm_num; linarith
  exact ⟨hv', by rw [← hv']; exact e, by norm_num⟩

/-- Predpostavke `primer2_ploscina` se dajo izpolniti (A(0, 0), B(8, 0), C(4, 3)). -/
example := primer2_ploscina (0, 0) (8, 0) (4, 3) (24 / 5) komolec.1.1 komolec.1.2.1 komolec.1.2.2 komolec.2.1

/-- Primer 2 v modelu: na osnovnici a = 5 z višino v_a = 4,8 in zamikom vrha 6,4 (> 5: višina pade zunaj) ima
trikotnik stranici 8 in 5 in ploščino 12; na osnovnici c = 8 z višino 3 (vrh nad sredino) stranici 5 in 5 in
ploščino 12.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer2-preizkus
besedilo: »Preizkus: višina na $c$ meri $3\,\text{cm}$, in res $\dfrac{8 \cdot 3}{2} = 12$.« -/
theorem primer2_model :
    √((24 / 5 : ℝ) ^ 2 + (32 / 5) ^ 2) = 8 ∧ √((24 / 5 : ℝ) ^ 2 + (5 - 32 / 5) ^ 2) = 5 ∧ (5:ℝ) < 32 / 5 ∧
    volume (trikotnik 5 (24 / 5) (32 / 5)) = ENNReal.ofReal 12 ∧
    √((3:ℝ) ^ 2 + 4 ^ 2) = 5 ∧ √((3:ℝ) ^ 2 + (8 - 4) ^ 2) = 5 ∧
    volume (trikotnik 8 3 4) = ENNReal.ofReal 12 := by
  refine ⟨?_, ?_, by norm_num, ?_, ?_, ?_, ?_⟩
  · rw [show (24 / 5 : ℝ) ^ 2 + (32 / 5) ^ 2 = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (24 / 5 : ℝ) ^ 2 + (5 - 32 / 5) ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [ploscina 5 (24 / 5) (32 / 5) (by norm_num) (by norm_num)]; norm_num
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (3:ℝ) ^ 2 + (8 - 4) ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [ploscina 8 3 4 (by norm_num) (by norm_num)]; norm_num

/-- Primer 3, formula, Povzetek: iz p = a · v_a/2 sledi natanko v_a = 2p/a (a ≠ 0), oziroma a · v_a = 2p.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#visina-iz-ploscine
besedilo: »Neznano višino ali osnovnico dobiš iz $a \cdot v_a = 2p$.« -/
theorem visina_iz_ploscine (a p v : ℝ) (ha : a ≠ 0) :
    (p = a * v / 2 ↔ v = 2 * p / a) ∧ (p = a * v / 2 ↔ a * v = 2 * p) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  · rw [h]; field_simp
  · rw [h]; field_simp

/-- Predpostavka `visina_iz_ploscine` se da izpolniti (a = 50). -/
example := visina_iz_ploscine 50 750 30 (by norm_num)

/-- Primer 3 (blazina): 0,5 m = 50 cm; 2 · 750 = 1500; v_a = 1500 : 50 = 30 cm; preizkus 50 · 30/2 = 750; edina
višina z 750 = 50 · v/2 je 30.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer3-blazina
besedilo: »Odgovor: blazina mora biti visoka $30\,\text{cm}$.« -/
theorem primer3 (v : ℝ) : (1 / 2 : ℝ) * 100 = 50 ∧ (2:ℝ) * 750 = 1500 ∧ (1500:ℝ) / 50 = 30 ∧
    (50:ℝ) * 30 / 2 = 750 ∧ ((750:ℝ) = 50 * v / 2 ↔ v = 30) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  constructor
  · intro h; linarith
  · rintro rfl; norm_num

/-- Primer 3, korak 1: 1 m = 100 cm, zato je 0,5 m = 50 cm.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer3-enote
besedilo: »Enote poenotimo, ker je ploščina v $\text{cm}^2$: $a = 0{,}5\,\text{m} = 50\,\text{cm}$.« -/
theorem primer3_enote (m cm : ℝ) (h : m = 100 * cm) : 0.5 * m = 50 * cm := by rw [h]; ring

/-- Predpostavka `primer3_enote` se da izpolniti (cm = 1/100, m = 1). -/
example := primer3_enote 1 (1 / 100) (by norm_num)

/-- Pomožno: blazina A(0, 0), B(50, 0), C(10, 30) ima osnovnico 50, višino 30 in ploščino 750.
pomozno -/
theorem blazina : raz (0, 0) (50, 0) = 50 ∧ Visina (0, 0) (50, 0) (10, 30) 30 ∧
    pl (lik {((0:ℝ), (0:ℝ)), (50, 0), (10, 30)}) = 750 := by
  have h1 : raz (0, 0) (50, 0) = 50 := by rw [raz_iff _ _ (by norm_num)]; norm_num
  have h2 : Visina (0, 0) (50, 0) (10, 30) 30 :=
    ⟨(10, 0), ⟨1 / 5, by ext <;> norm_num⟩, by norm_num, by rw [raz_iff _ _ (by norm_num)]; norm_num⟩
  exact ⟨h1, h2, by rw [ploscina_c _ _ _ 50 30 h1 h2]; norm_num⟩

/-- Primer 3, korak 2: pri ploščini 750 je zmnožek osnovnice in njene višine 2 · 750 = 1500.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer3-zmnozek
besedilo: »Ploščina je polovica zmnožka, zato zmnožek $a \cdot v_a$ znaša $2 \cdot 750 = 1500\,\text{cm}^2$.« -/
theorem primer3_zmnozek (A B C : ℝ × ℝ) (a v : ℝ) (ha : raz A B = a) (hv : Visina A B C v)
    (hp : pl (lik {A, B, C}) = 750) : a * v = 2 * 750 ∧ (2:ℝ) * 750 = 1500 := by
  rw [ploscina_c A B C a v ha hv] at hp
  exact ⟨by linarith, by norm_num⟩

/-- Primer 3, korak 3: pri osnovnici 50 je višina 1500 : 50 = 30.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer3-visina
besedilo: »Zmnožek delimo z osnovnico: $v_a = 1500 : 50 = 30\,\text{cm}$.« -/
theorem primer3_visina (A B C : ℝ × ℝ) (v : ℝ) (ha : raz A B = 50) (hv : Visina A B C v)
    (hp : pl (lik {A, B, C}) = 750) : v = 1500 / 50 ∧ (1500:ℝ) / 50 = 30 := by
  have := (primer3_zmnozek A B C 50 v ha hv hp).1
  exact ⟨by linarith, by norm_num⟩

/-- Primer 3, korak 4 (preizkus): trikotnik z osnovnico 50 in višino 30 ima ploščino 50 · 30/2 = 750.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer3-preizkus
besedilo: »Preizkus: $\dfrac{50 \cdot 30}{2} = 750$« -/
theorem primer3_preizkus (A B C : ℝ × ℝ) (ha : raz A B = 50) (hv : Visina A B C 30) :
    pl (lik {A, B, C}) = 50 * 30 / 2 ∧ (50:ℝ) * 30 / 2 = 750 :=
  ⟨ploscina_c A B C 50 30 ha hv, by norm_num⟩

/-- Predpostavke `primer3_zmnozek` se dajo izpolniti (blazina z osnovnico 50 in višino 30). -/
example := primer3_zmnozek (0, 0) (50, 0) (10, 30) 50 30 blazina.1 blazina.2.1 blazina.2.2

/-- Predpostavke `primer3_visina` se dajo izpolniti (ista blazina). -/
example := primer3_visina (0, 0) (50, 0) (10, 30) 30 blazina.1 blazina.2.1 blazina.2.2

/-- Predpostavki `primer3_preizkus` se dajo izpolniti (ista blazina). -/
example := primer3_preizkus (0, 0) (50, 0) (10, 30) blazina.1 blazina.2.1

/-- Primer 4, korak 1: enakokraki trikotnik (|BC| = |CA|) z obsegom 16 in osnovnico |AB| = 6: kraka skupaj merita
16 − 6 = 10, saj je o = c + 2a.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer4-kraka
besedilo: »Kraka skupaj merita $16 - 6 = 10\,\text{cm}$, ker obseg vsebuje tudi osnovnico.« -/
theorem primer4_kraka (A B C : ℝ × ℝ) (hk : raz B C = raz C A) (hc : raz A B = 6) (ho : obs A B C = 16) :
    obs A B C = raz A B + 2 * raz B C ∧ raz B C + raz C A = 16 - 6 ∧ (16:ℝ) - 6 = 10 := by
  unfold obs at ho ⊢
  rw [hc] at ho ⊢
  exact ⟨by rw [← hk]; ring, by linarith, by norm_num⟩

/-- Predpostavke `primer4_kraka` se dajo izpolniti (A(0, 0), B(6, 0), C(3, 4)). -/
example :=
  have h1 : raz (6, 0) (3, 4) = 5 := by rw [raz_iff _ _ (by norm_num)]; norm_num
  have h2 : raz (3, 4) (0, 0) = 5 := by rw [raz_iff _ _ (by norm_num)]; norm_num
  have h3 : raz (0, 0) (6, 0) = 6 := by rw [raz_iff _ _ (by norm_num)]; norm_num
  primer4_kraka (0, 0) (6, 0) (3, 4) (by rw [h1, h2]) h3 (by unfold obs; rw [h1, h2, h3]; norm_num)

/-- Primer 4 (enakokraki obliž): 16 = 6 + 2a natanko pri a = 5 (16 − 6 = 10, 10 : 2 = 5); p = 6 · 4/2 = 12 cm².
V modelu (osnovnica 6, višina 4, vrh nad sredino) sta kraka res 5, obseg 16 in ploščina 12.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#primer4-krak
besedilo: »Krak: $10 : 2 = 5\,\text{cm}$. Ploščina: $p = \dfrac{6 \cdot 4}{2} = 12\,\text{cm}^2$.« -/
theorem primer4 (a : ℝ) : ((16:ℝ) = 6 + 2 * a ↔ a = 5) ∧ (16:ℝ) - 6 = 10 ∧ (10:ℝ) / 2 = 5 ∧
    (6:ℝ) * 4 / 2 = 12 ∧ obseg 6 4 3 = 16 ∧ volume (trikotnik 6 4 3) = ENNReal.ofReal 12 := by
  obtain ⟨h12, -, h16, -, -⟩ := simulacija 3
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num, h16, h12⟩

/-! ## Pogoste napake in zgodba -/

/-- Pogoste napake 3: širok, nizek obliž ima lahko daljši rob in celo manjšo ploščino: osnovnica 24, višina 4,
vrh nad sredino: ploščina 48 < 60, obseg 24 + 2√160 > 36.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#daljsi-rob-manjsa
besedilo: »širok, nizek obliž ima lahko daljši rob in enako ali celo manjšo ploščino« -/
theorem daljsi_rob_manjsa : volume (trikotnik 24 4 12) = ENNReal.ofReal 48 ∧ (48:ℝ) < 60 ∧
    obseg 24 4 12 = 24 + 2 * √160 ∧ (36:ℝ) < 24 + 2 * √160 := by
  have h12 : (12:ℝ) < √160 := Real.lt_sqrt_of_sq_lt (by norm_num)
  refine ⟨?_, by norm_num, ?_, by linarith⟩
  · rw [ploscina 24 4 12 (by norm_num) (by norm_num)]; norm_num
  · simp only [obseg]; norm_num; ring

/-- Kot zgodba: kvadrat 96 · 96 = 9216 cm², polovica 9216 : 2 = 4608 cm² (ruta iz Primera 1).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#zgodba-ruta
besedilo: »Nika je pomislila: kvadrat ima $96 \cdot 96 = 9216\,\text{cm}^2$ blaga. Ruti sta enaki, torej ima vsaka polovico, $4608\,\text{cm}^2$.« -/
theorem zgodba : (96:ℝ) * 96 = 9216 ∧ (9216:ℝ) / 2 = 4608 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 2: ploščine 9 · 2/2 = 9, 4 · 6/2 = 12, 6 · 5/2 = 15, torej A < B < C.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#preveri2
besedilo: »Ploščine so $\dfrac{9 \cdot 2}{2} = 9$, $\dfrac{4 \cdot 6}{2} = 12$ in $\dfrac{6 \cdot 5}{2} = 15\,\text{cm}^2$, torej A, B, C.« -/
theorem preveri2 : (9:ℝ) * 2 / 2 = 9 ∧ (4:ℝ) * 6 / 2 = 12 ∧ (6:ℝ) * 5 / 2 = 15 ∧ (9:ℝ) < 12 ∧ (12:ℝ) < 15 := by
  norm_num

/-- Preveri se 3: premik vrha ne spremeni ploščine (`ploscina` velja za vsak s), obseg pa se lahko spremeni
(`simulacija`: obseg 6 4 3 < obseg 6 4 0).
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#preveri3
besedilo: »Osnovnica in višina ostaneta enaki, zato $p = \dfrac{a \cdot v_a}{2}$ ostane enaka. Stranici se spremenita, zato se spremeni obseg.« -/
theorem preveri3 (a h s t : ℝ) (ha : 0 < a) (hh : 0 < h) :
    volume (trikotnik a h s) = volume (trikotnik a h t) ∧ obseg 6 4 3 ≠ obseg 6 4 0 := by
  refine ⟨by rw [ploscina a h s ha hh, ploscina a h t ha hh], ?_⟩
  exact ne_of_lt (simulacija 0).2.2.2.2

/-- Predpostavki `preveri3` se dajo izpolniti (a = 6, h = 4). -/
example := preveri3 6 4 0 3 (by norm_num) (by norm_num)

/-- Preveri se 4: p = 8 · 3/2 = 12 cm²; napačni odgovori: 8 · 3 = 24, 5 · 8/2 = 20, 5 + 5 + 8 = 18.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#preveri4
besedilo: »$p = \dfrac{8 \cdot 3}{2} = 12\,\text{cm}^2$: osnovnica $8\,\text{cm}$ in njena višina $3\,\text{cm}$ sta par.« -/
theorem preveri4 : (8:ℝ) * 3 / 2 = 12 ∧ (8:ℝ) * 3 = 24 ∧ (5:ℝ) * 8 / 2 = 20 ∧ (5:ℝ) + 5 + 8 = 18 := by norm_num

/-- Preveri se 5: 21 = 7 · v/2 natanko pri v = 6 (a · v_a = 2 · 21 = 42, 42 : 7 = 6; preizkus 7 · 6/2 = 21);
napačni odgovori 21 : 7 = 3, 21 : 2 = 10,5, 21 · 7 = 147.
trditev: MAT-OS-7/obseg-in-ploscina-trikotnika#preveri5
besedilo: »$a \cdot v_a = 2 \cdot 21 = 42$, zato $v_a = 42 : 7 = 6\,\text{cm}$. Preizkus: $\dfrac{7 \cdot 6}{2} = 21$.« -/
theorem preveri5 (v : ℝ) : ((21:ℝ) = 7 * v / 2 ↔ v = 6) ∧ (2:ℝ) * 21 = 42 ∧ (42:ℝ) / 7 = 6 ∧
    (7:ℝ) * 6 / 2 = 21 ∧ (21:ℝ) / 7 = 3 ∧ (21:ℝ) / 2 = 10 + 1 / 2 ∧ (21:ℝ) * 7 = 147 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_7.ObsegInPloscinaTrikotnika
