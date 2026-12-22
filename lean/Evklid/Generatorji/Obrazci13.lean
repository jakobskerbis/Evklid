/-
Obrazci generatorjev nalog, trinajsti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi
pod »Pokaži formulo«); nadaljevanje Obrazci12.lean. Tu: vsota notranjih kotov n-kotnika in Fermatova točka. Dogovori
zapisa so v Obrazci.lean (koti v radianih: 180° = π).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Modeli:
* Ravnina je ℂ; `ori x y z` je usmerjena dvakratna ploščina trikotnika xyz (pozitivna, ko si x, y, z sledijo v
  pozitivni smeri); ploščina trikotnika je |ori|/2.
* n-kotnik so oglišča p 0, …, p (n − 1) (p : ℕ → ℂ); konveksen v pozitivni smeri pomeni, da je vsaka trojica oglišč
  v tem vrstnem redu pozitivno usmerjena. Notranji kot pri oglišču i je nesmerni kot med sosedoma
  (`EuclideanGeometry.angle`). Model predpostavi strogo konveksen n-kotnik (zato `pogoj`); pozitivna smer je
  le izbira oštevilčenja oglišč. Nekonveksni n-kotniki v Leanu niso zajeti.
* Ploščina |ori A B C|/2 je ista kot Mathlibova ploščina trikotnika `volume` (`ori_ploscina`, prek
  Obrazci8.ploscina_koordinate, ki jo poveže s Heronovim obrazcem).
* Fermatova točka: F je najmanjša vrednost vsote razdalj |XA| + |XB| + |XC| po vseh točkah X ravnine (`IsLeast`).
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci8

public section

namespace Evklid.Generatorji.Obrazci13

open Real Complex Finset InnerProductGeometry
open scoped RealInnerProductSpace

/-! ## Vsota notranjih kotov n-kotnika -/
/-- Usmerjenost trojice x, y, z (pozitivna = v pozitivni smeri); |ori x y z| je dvakratna ploščina trikotnika. -/
def ori (x y z : ℂ) : ℝ := (y.re - x.re) * (z.im - x.im) - (z.re - x.re) * (y.im - x.im)

private lemma ori_krog (x y z : ℂ) : ori x y z = ori y z x := by unfold ori; ring

private lemma razlicni {x y z : ℂ} (h : 0 < ori x y z) : y - x ≠ 0 ∧ z - x ≠ 0 := by
  constructor <;> intro h0 <;>
  · have h1 := congrArg Complex.re h0
    have h2 := congrArg Complex.im h0
    simp only [sub_re, sub_im, zero_re, zero_im] at h1 h2
    unfold ori at h; rw [h1, h2] at h; simp at h

private lemma im_kvocienta (v a b : ℂ) :
    ((b - v) / (a - v)).im = ori v a b / normSq (a - v) := by
  rw [Complex.div_im, ori]; simp only [sub_re, sub_im]; ring

/-- Kot a v b pri pozitivno usmerjeni trojici je arg((b − v)/(a − v)) ∈ (0, π). -/
private lemma kot {v a b : ℂ} (h : 0 < ori v a b) :
    EuclideanGeometry.angle a v b = arg ((b - v) / (a - v)) ∧ 0 < arg ((b - v) / (a - v)) ∧
      arg ((b - v) / (a - v)) < π := by
  obtain ⟨ha, hb⟩ := razlicni h
  have him : 0 < ((b - v) / (a - v)).im := by
    rw [im_kvocienta v a b]; exact div_pos h (normSq_pos.2 ha)
  have h0 : 0 < arg ((b - v) / (a - v)) := by
    rcases (arg_nonneg_iff.2 him.le).lt_or_eq with h1 | h1
    · exact h1
    · exfalso; have := (arg_eq_zero_iff.1 h1.symm).2; linarith
  refine ⟨?_, h0, arg_lt_pi_iff.2 (Or.inr him.ne')⟩
  rw [EuclideanGeometry.angle, InnerProductGeometry.angle_comm, vsub_eq_sub, vsub_eq_sub, Complex.angle_eq_abs_arg hb ha, abs_of_pos h0]

private lemma sestej {v a b c : ℂ} (h1 : 0 < ori v a b) (h2 : 0 < ori v b c) (h3 : 0 < ori v a c) :
    EuclideanGeometry.angle a v c = EuclideanGeometry.angle a v b + EuclideanGeometry.angle b v c := by
  obtain ⟨k1, p1, q1⟩ := kot h1
  obtain ⟨k2, p2, q2⟩ := kot h2
  obtain ⟨k3, p3, q3⟩ := kot h3
  obtain ⟨ha, hb⟩ := razlicni h1
  rw [k1, k2, k3]
  have hz : (b - v) / (a - v) ≠ 0 := div_ne_zero hb ha
  have hw : (c - v) / (b - v) ≠ 0 := div_ne_zero (razlicni h2).2 hb
  have hm : (c - v) / (a - v) = (b - v) / (a - v) * ((c - v) / (b - v)) := by field_simp
  have hc := arg_mul_coe_angle hz hw
  rw [← hm, ← Real.Angle.coe_add, Real.Angle.angle_eq_iff_two_pi_dvd_sub] at hc
  obtain ⟨k, hk⟩ := hc
  have hk1 : (k : ℝ) < 1 / 2 := by nlinarith [pi_pos]
  have hk2 : (-1 : ℝ) < k := by nlinarith [pi_pos]
  have : k = 0 := by
    have a1 : k < 1 := by exact_mod_cast (show (k : ℝ) < 1 by linarith)
    have a2 : -1 < k := by exact_mod_cast hk2
    omega
  subst this
  simp at hk
  linarith

/-- Notranji kot n-kotnika p 0, …, p (n − 1) pri oglišču i. -/
noncomputable def notranji (p : ℕ → ℂ) (n i : ℕ) : ℝ :=
  EuclideanGeometry.angle (p (if i = 0 then n - 1 else i - 1)) (p i) (p (if i + 1 = n then 0 else i + 1))

/-- Strogo konveksen n-kotnik v pozitivni smeri: vsaka trojica oglišč v vrstnem redu je pozitivno usmerjena. -/
def konveksen (p : ℕ → ℂ) (n : ℕ) : Prop := ∀ i j k, i < j → j < k → k < n → 0 < ori (p i) (p j) (p k)

private lemma razcep (g : ℕ → ℝ) (k : ℕ) :
    ∑ i ∈ range (k + 3), g i = g 0 + ∑ i ∈ range (k + 1), g (i + 1) + g (k + 2) := by
  rw [sum_range_succ, sum_range_succ']
  ring

private lemma trikotnik {x y z : ℂ} (h : 0 < ori x y z) :
    EuclideanGeometry.angle y x z + EuclideanGeometry.angle x y z + EuclideanGeometry.angle y z x = π := by
  obtain ⟨h1, h2⟩ := razlicni h
  have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (p₁ := x) z (sub_ne_zero.1 h1)
  rw [EuclideanGeometry.angle_comm y x z]
  linarith

/-- Vsota notranjih kotov konveksnega n-kotnika (n ≥ 3) je (n − 2)·π = (n − 2)·180°. Dokaz: indukcija po n; zadnje
oglišče odreže trikotnik p 0, p (n − 2), p (n − 1), ki doda π (kota pri p 0 in p (n − 2) se seštejeta po
`sestej`). Model: strogo konveksen n-kotnik, oglišča v pozitivni smeri; šolski obrazec velja za vsak enostaven
n-kotnik, zato `pogoj`.
obrazec: »S = (n - 2) \cdot 180^\circ«
pogoj: »\text{strogo konveksen } n\text{-kotnik}« -/
theorem vsota_kotov (n : ℕ) (hn : 3 ≤ n) (p : ℕ → ℂ) (hp : konveksen p n) :
    ∑ i ∈ range n, notranji p n i = (n - 2) * π := by
  induction n, hn using Nat.le_induction with
  | base =>
    simp only [sum_range_succ, sum_range_zero, notranji]
    norm_num
    have := trikotnik (hp 0 1 2 (by norm_num) (by norm_num) (by norm_num))
    rw [EuclideanGeometry.angle_comm (p 2) (p 0) (p 1)]
    linarith
  | succ m hm ih =>
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 3 := ⟨m - 3, by omega⟩
    have hp' : konveksen p (k + 3) := fun i j l a b c => hp i j l a b (by omega)
    have ih' := ih hp'
    rw [sum_range_succ, razcep]
    rw [razcep] at ih'
    have hsr : ∑ i ∈ range (k + 1), notranji p (k + 3 + 1) (i + 1) = ∑ i ∈ range (k + 1), notranji p (k + 3) (i + 1) := by
      refine sum_congr rfl fun i hi => ?_
      rw [mem_range] at hi
      have e1 : i + 1 ≠ 0 := by omega
      have e2 : i + 1 + 1 ≠ k + 3 + 1 := by omega
      have e3 : i + 1 + 1 ≠ k + 3 := by omega
      simp only [notranji, e1, e2, e3, ↓reduceIte]
    have g0 : notranji p (k + 3 + 1) 0 = EuclideanGeometry.angle (p 1) (p 0) (p (k + 3)) := by
      simp [notranji, EuclideanGeometry.angle_comm (p (k + 3))]
    have g2 : notranji p (k + 3 + 1) (k + 2) = EuclideanGeometry.angle (p (k + 3)) (p (k + 2)) (p (k + 1)) := by
      simp [notranji, EuclideanGeometry.angle_comm (p (k + 1))]
    have g3 : notranji p (k + 3 + 1) (k + 3) = EuclideanGeometry.angle (p (k + 2)) (p (k + 3)) (p 0) := by
      simp [notranji]
    have h0 : notranji p (k + 3) 0 = EuclideanGeometry.angle (p 1) (p 0) (p (k + 2)) := by
      simp [notranji, EuclideanGeometry.angle_comm (p (k + 2))]
    have h2 : notranji p (k + 3) (k + 2) = EuclideanGeometry.angle (p 0) (p (k + 2)) (p (k + 1)) := by
      simp [notranji, EuclideanGeometry.angle_comm (p (k + 1))]
    have o1 := hp 0 1 (k + 2) (by omega) (by omega) (by omega)
    have o2 := hp 0 (k + 2) (k + 3) (by omega) (by omega) (by omega)
    have o3 := hp 0 1 (k + 3) (by omega) (by omega) (by omega)
    have o4 := hp 0 (k + 1) (k + 2) (by omega) (by omega) (by omega)
    have o5 := hp (k + 1) (k + 2) (k + 3) (by omega) (by omega) (by omega)
    have s0 := sestej o1 o2 o3
    have s2 := sestej (v := p (k + 2)) (a := p (k + 3)) (b := p 0) (c := p (k + 1))
      (by rw [ori_krog, ori_krog]; exact o2) (by rw [ori_krog]; exact o4) (by linarith [ori_krog (p (k + 1)) (p (k + 2)) (p (k + 3))])
    have tr := trikotnik o2
    rw [g0, g2, g3, hsr, s0, s2]
    rw [h0, h2] at ih'
    push_cast at ih' ⊢
    linarith [EuclideanGeometry.angle_comm (p (k + 3)) (p (k + 2)) (p 0)]

/-! ## Fermatova točka -/

/-- Ploščina |ori A B C|/2 je Mathlibova ploščina trikotnika (`volume`). -/
theorem ori_ploscina (t : Affine.Triangle ℝ ℂ) :
    |ori (t.points 0) (t.points 1) (t.points 2)| / 2 = t.volume := by
  rw [Obrazci8.ploscina_koordinate t, ori]; ring
/-- |v + w| ≤ |v| + ⟨v, w⟩/|v| + |w|²/(2|v|) (zgornja meja, s katero premik zmanjša vsoto razdalj). -/
private lemma meja (v w : ℂ) (hv : v ≠ 0) : ‖v + w‖ ≤ ‖v‖ + ⟪v, w⟫ / ‖v‖ + ‖w‖ ^ 2 / (2 * ‖v‖) := by
  have hq : 0 < ‖v‖ := norm_pos_iff.2 hv
  have hcs : -(‖v‖ * ‖w‖) ≤ ⟪v, w⟫ := neg_le_of_abs_le (abs_real_inner_le_norm v w)
  have hR : 0 ≤ ‖v‖ + ⟪v, w⟫ / ‖v‖ + ‖w‖ ^ 2 / (2 * ‖v‖) := by
    have : ‖v‖ + ⟪v, w⟫ / ‖v‖ + ‖w‖ ^ 2 / (2 * ‖v‖) = (2 * ‖v‖ ^ 2 + 2 * ⟪v, w⟫ + ‖w‖ ^ 2) / (2 * ‖v‖) := by
      field_simp
    rw [this]; apply div_nonneg _ (by positivity)
    nlinarith [sq_nonneg (‖v‖ - ‖w‖), norm_nonneg w]
  have hsq : ‖v + w‖ ^ 2 ≤ (‖v‖ + ⟪v, w⟫ / ‖v‖ + ‖w‖ ^ 2 / (2 * ‖v‖)) ^ 2 := by
    rw [norm_add_sq_real]
    have : (‖v‖ + ⟪v, w⟫ / ‖v‖ + ‖w‖ ^ 2 / (2 * ‖v‖)) ^ 2 =
        ‖v‖ ^ 2 + 2 * ⟪v, w⟫ + ‖w‖ ^ 2 + ((2 * ⟪v, w⟫ + ‖w‖ ^ 2) / (2 * ‖v‖)) ^ 2 := by
      field_simp; ring
    rw [this]; nlinarith [sq_nonneg ((2 * ⟪v, w⟫ + ‖w‖ ^ 2) / (2 * ‖v‖))]
  exact le_of_pow_le_pow_left₀ two_ne_zero hR hsq

private lemma korak (M P w : ℂ) (h : M ≠ P) :
    dist (M + w) P ≤ dist M P + ⟪‖M - P‖⁻¹ • (M - P), w⟫ + ‖w‖ ^ 2 / (2 * dist M P) := by
  have := meja (M - P) w (sub_ne_zero.2 h)
  rw [dist_eq_norm, dist_eq_norm, real_inner_smul_left, show M + w - P = M - P + w by abel]
  rw [div_eq_inv_mul] at this
  linarith

/-- Vsota razdalj do oglišč. -/
noncomputable def vsota (A B C X : ℂ) : ℝ := dist X A + dist X B + dist X C

/-- V najmanjši točki M, ki ni oglišče, se enotski vektorji (M − A)/|MA|, (M − B)/|MB|, (M − C)/|MC| seštejejo v 0. -/
private lemma ravnovesje (A B C M : ℂ) (hA : M ≠ A) (hB : M ≠ B) (hC : M ≠ C) (hmin : ∀ X, vsota A B C M ≤ vsota A B C X) :
    ‖M - A‖⁻¹ • (M - A) + ‖M - B‖⁻¹ • (M - B) + ‖M - C‖⁻¹ • (M - C) = 0 := by
  by_contra hs
  set s := ‖M - A‖⁻¹ • (M - A) + ‖M - B‖⁻¹ • (M - B) + ‖M - C‖⁻¹ • (M - C) with hsdef
  have hs2 : 0 < ‖s‖ ^ 2 := by positivity
  have dA : 0 < dist M A := dist_pos.2 hA
  have dB : 0 < dist M B := dist_pos.2 hB
  have dC : 0 < dist M C := dist_pos.2 hC
  set K := 1 / (2 * dist M A) + 1 / (2 * dist M B) + 1 / (2 * dist M C) with hK
  have hK0 : 0 < K := by positivity
  set t := 1 / (2 * K) with ht
  have ht0 : 0 < t := by positivity
  have k1 := korak M A (-(t • s)) hA
  have k2 := korak M B (-(t • s)) hB
  have k3 := korak M C (-(t • s)) hC
  have hin : ⟪‖M - A‖⁻¹ • (M - A), -(t • s)⟫ + ⟪‖M - B‖⁻¹ • (M - B), -(t • s)⟫ +
      ⟪‖M - C‖⁻¹ • (M - C), -(t • s)⟫ = -t * ‖s‖ ^ 2 := by
    rw [← inner_add_left, ← inner_add_left, ← hsdef, inner_neg_right, real_inner_smul_right,
      real_inner_self_eq_norm_sq]; ring
  have hw : ‖-(t • s)‖ ^ 2 = t ^ 2 * ‖s‖ ^ 2 := by
    rw [norm_neg, norm_smul, Real.norm_of_nonneg ht0.le]; ring
  have hm := hmin (M + -(t • s))
  unfold vsota at hm
  rw [hw] at k1 k2 k3
  have htK : t ^ 2 * K = t / 2 := by rw [ht]; field_simp
  have : t ^ 2 * ‖s‖ ^ 2 / (2 * dist M A) + t ^ 2 * ‖s‖ ^ 2 / (2 * dist M B) +
      t ^ 2 * ‖s‖ ^ 2 / (2 * dist M C) = t / 2 * ‖s‖ ^ 2 := by
    rw [← htK, hK]; field_simp
  nlinarith

private lemma cos_dve_tretjini : Real.cos (2 * π / 3) = -1 / 2 := by
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; ring

/-- Pri kotu manjšem od 120° oglišče V ni najmanjša točka: premik v smeri simetrale zmanjša vsoto. -/
private lemma ni_oglisce (V P Q : ℂ) (hP : P ≠ V) (hQ : Q ≠ V) (hk : EuclideanGeometry.angle P V Q < 2 * π / 3)
    (hmin : ∀ X, vsota V P Q V ≤ vsota V P Q X) : False := by
  have dP : 0 < ‖P - V‖ := norm_pos_iff.2 (sub_ne_zero.2 hP)
  have dQ : 0 < ‖Q - V‖ := norm_pos_iff.2 (sub_ne_zero.2 hQ)
  set eP := ‖P - V‖⁻¹ • (P - V)
  set eQ := ‖Q - V‖⁻¹ • (Q - V)
  set d := eP + eQ with hd
  have nP : ‖eP‖ = 1 := by simp only [eP, norm_smul, norm_inv, norm_norm]; field_simp
  have nQ : ‖eQ‖ = 1 := by simp only [eQ, norm_smul, norm_inv, norm_norm]; field_simp
  have hcos : -1 / 2 < ⟪eP, eQ⟫ := by
    have hc := Real.cos_lt_cos_of_nonneg_of_le_pi (InnerProductGeometry.angle_nonneg _ _)
      (by linarith [pi_pos]) hk
    rw [cos_dve_tretjini, cos_angle, vsub_eq_sub, vsub_eq_sub] at hc
    simp only [eP, eQ, real_inner_smul_left, real_inner_smul_right]
    have e : ‖Q - V‖⁻¹ * (‖P - V‖⁻¹ * ⟪P - V, Q - V⟫) = ⟪P - V, Q - V⟫ / (‖P - V‖ * ‖Q - V‖) := by
      field_simp
    rw [e]; linarith
  have hd2 : 1 < ‖d‖ ^ 2 := by
    rw [hd, norm_add_sq_real, nP, nQ]; linarith
  have hd1 : 1 < ‖d‖ := by nlinarith [norm_nonneg d]
  set δ := ‖d‖ ^ 2 - ‖d‖ with hδ
  have hδ0 : 0 < δ := by nlinarith
  set K := 1 / (2 * dist V P) + 1 / (2 * dist V Q) with hK
  have hK0 : 0 < K := by
    have : 0 < dist V P := dist_pos.2 hP.symm
    have : 0 < dist V Q := dist_pos.2 hQ.symm
    positivity
  set t := δ / (2 * ‖d‖ ^ 2 * K) with ht
  have ht0 : 0 < t := by positivity
  have k1 := korak V P (t • d) hP.symm
  have k2 := korak V Q (t • d) hQ.symm
  have hm := hmin (V + t • d)
  unfold vsota at hm
  have e0 : dist (V + t • d) V = t * ‖d‖ := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht0.le]
  have hw : ‖t • d‖ ^ 2 = t ^ 2 * ‖d‖ ^ 2 := by rw [norm_smul, Real.norm_of_nonneg ht0.le]; ring
  have hVP : ‖V - P‖⁻¹ • (V - P) = -eP := by
    simp only [eP]; rw [← norm_neg (P - V), neg_sub, ← smul_neg, neg_sub]
  have hVQ : ‖V - Q‖⁻¹ • (V - Q) = -eQ := by
    simp only [eQ]; rw [← norm_neg (Q - V), neg_sub, ← smul_neg, neg_sub]
  rw [hVP, hw] at k1
  rw [hVQ, hw] at k2
  have hin : ⟪-eP, t • d⟫ + ⟪-eQ, t • d⟫ = -t * ‖d‖ ^ 2 := by
    rw [← inner_add_left, ← neg_add, ← hd, inner_neg_left, real_inner_smul_right, real_inner_self_eq_norm_sq]; ring
  have htK : t ^ 2 * ‖d‖ ^ 2 * K = t * δ / 2 := by rw [ht]; field_simp
  have : t ^ 2 * ‖d‖ ^ 2 / (2 * dist V P) + t ^ 2 * ‖d‖ ^ 2 / (2 * dist V Q) = t * δ / 2 := by
    rw [← htK, hK]; field_simp
  simp only [dist_self, zero_add] at hm
  nlinarith

private lemma enotski (M A : ℂ) (h : M ≠ A) : (‖M - A‖⁻¹ • (M - A)).re ^ 2 + (‖M - A‖⁻¹ • (M - A)).im ^ 2 = 1 := by
  have h0 : 0 < ‖M - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  have : ‖‖M - A‖⁻¹ • (M - A)‖ = 1 := by rw [norm_smul, norm_inv, norm_norm]; field_simp
  have h2 := congrArg (· ^ 2) this
  simp only [Complex.sq_norm, Complex.normSq_apply, one_pow] at h2
  nlinarith

private lemma razstavi (M A : ℂ) (h : M ≠ A) : A = M - ‖M - A‖ • (‖M - A‖⁻¹ • (M - A)) := by
  rw [smul_inv_smul₀ (norm_ne_zero_iff.2 (sub_ne_zero.2 h))]; ring

/-- Fermatova točka: pri trikotniku ABC z vsemi koti manjšimi od 120° najmanjša vsota razdalj F točke X do oglišč
obstaja in velja F² = (a² + b² + c²)/2 + 2√3·p (a = BC, b = CA, c = AB, p = |ori A B C|/2 ploščina, ista kot `volume` po `ori_ploscina`). Najmanjša
točka obstaja (kompaktnost), ni oglišče (`ni_oglisce`), zato so enotski vektorji proti njej v ravnovesju in med seboj
oklepajo 120°; od tod a² = y² + z² + yz … in p = (√3/4)(xy + yz + zx) (x, y, z razdalje do oglišč).
obrazec: »F^2 = \dfrac{a^2 + b^2 + c^2}{2} + 2\sqrt{3}\, p«
pogoj: »\text{vsi koti trikotnika so manjši od } 120^\circ« -/
theorem fermat (A B C : ℂ) (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A)
    (hA : EuclideanGeometry.angle B A C < 2 * π / 3) (hB : EuclideanGeometry.angle A B C < 2 * π / 3)
    (hC : EuclideanGeometry.angle A C B < 2 * π / 3) :
    ∃ F, IsLeast (Set.range (vsota A B C)) F ∧
      F ^ 2 = (dist B C ^ 2 + dist C A ^ 2 + dist A B ^ 2) / 2 + 2 * √3 * (|ori A B C| / 2) := by
  have hc : Continuous (vsota A B C) := by unfold vsota; fun_prop
  obtain ⟨M, -, hM⟩ := (isCompact_closedBall A (vsota A B C A)).exists_isMinOn
    ⟨A, Metric.mem_closedBall_self (by unfold vsota; positivity)⟩ hc.continuousOn
  have hmin : ∀ X, vsota A B C M ≤ vsota A B C X := by
    intro X
    by_cases hX : X ∈ Metric.closedBall A (vsota A B C A)
    · exact hM hX
    · rw [Metric.mem_closedBall, not_le] at hX
      have h1 : vsota A B C M ≤ vsota A B C A := hM (Metric.mem_closedBall_self (by unfold vsota; positivity))
      have h2 : dist X A ≤ vsota A B C X := by unfold vsota; linarith [dist_nonneg (x := X) (y := B), dist_nonneg (x := X) (y := C)]
      linarith
  have nA : M ≠ A := by
    rintro rfl; exact ni_oglisce M B C hAB.symm hCA hA hmin
  have nB : M ≠ B := by
    rintro rfl
    exact ni_oglisce M A C hAB hBC.symm hB fun X => by
      have := hmin X; unfold vsota at this ⊢; linarith
  have nC : M ≠ C := by
    rintro rfl
    exact ni_oglisce M A B hCA.symm hBC hC fun X => by
      have := hmin X; unfold vsota at this ⊢; linarith
  have hs := ravnovesje A B C M nA nB nC hmin
  refine ⟨vsota A B C M, ⟨⟨M, rfl⟩, ?_⟩, ?_⟩
  · rintro _ ⟨X, rfl⟩; exact hmin X
  have eA := razstavi M A nA
  have eB := razstavi M B nB
  have eC := razstavi M C nC
  have uA := enotski M A nA
  have uB := enotski M B nB
  have uC := enotski M C nC
  have hs1 := congrArg Complex.re hs
  have hs2 := congrArg Complex.im hs
  simp only [Complex.add_re, Complex.add_im, Complex.zero_re, Complex.zero_im] at hs1 hs2
  set a := ‖M - A‖⁻¹ • (M - A)
  set b := ‖M - B‖⁻¹ • (M - B)
  set c := ‖M - C‖⁻¹ • (M - C)
  set x := ‖M - A‖
  set y := ‖M - B‖
  set z := ‖M - C‖
  have hx : 0 ≤ x := norm_nonneg _
  have hy : 0 ≤ y := norm_nonneg _
  have hz : 0 ≤ z := norm_nonneg _
  have ha1 : a.re = -b.re - c.re := by linarith
  have ha2 : a.im = -b.im - c.im := by linarith
  have hbc : b.re * c.re + b.im * c.im = -1 / 2 := by
    rw [ha1, ha2] at uA; linear_combination (uA - uB - uC) / 2
  set κ := b.re * c.im - b.im * c.re
  have hκ : κ ^ 2 = 3 / 4 := by nlinarith
  have hκa : |κ| = √3 / 2 := by
    rw [← Real.sqrt_sq_eq_abs, hκ, Real.sqrt_div' _ (by norm_num : (0:ℝ) ≤ 4),
      show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hF : vsota A B C M = x + y + z := by
    unfold vsota; simp only [dist_eq_norm, x, y, z]
  have hori : ori A B C = κ * (x * y + y * z + z * x) := by
    rw [eA, eB, eC]; unfold ori
    simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    rw [ha1, ha2]; ring
  have d1 : dist B C ^ 2 = y ^ 2 + z ^ 2 + y * z := by
    rw [dist_eq_norm, Complex.sq_norm, Complex.normSq_apply, eB, eC]
    simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    linear_combination (z ^ 2) * uC + y ^ 2 * uB - 2 * y * z * hbc
  have hca : c.re * a.re + c.im * a.im = -1 / 2 := by
    rw [ha1, ha2]; linear_combination -hbc - uC
  have hab : a.re * b.re + a.im * b.im = -1 / 2 := by
    rw [ha1, ha2]; linear_combination -hbc - uB
  have d2 : dist C A ^ 2 = z ^ 2 + x ^ 2 + z * x := by
    rw [dist_eq_norm, Complex.sq_norm, Complex.normSq_apply, eC, eA]
    simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    linear_combination (x ^ 2) * uA + z ^ 2 * uC - 2 * z * x * hca
  have d3 : dist A B ^ 2 = x ^ 2 + y ^ 2 + x * y := by
    rw [dist_eq_norm, Complex.sq_norm, Complex.normSq_apply, eA, eB]
    simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, smul_eq_mul]
    linear_combination (y ^ 2) * uB + x ^ 2 * uA - 2 * x * y * hab
  have s3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  rw [hF, d1, d2, d3, hori, abs_mul, hκa, abs_of_nonneg (by positivity)]
  linear_combination (-(x * y + y * z + z * x) / 2) * s3

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

/-- Konveksen petkotnik 2, 1 + 2i, −1 + 2i, −2, −2i (pozitivna smer). -/
private def petkotnik : ℕ → ℂ
  | 0 => 2
  | 1 => 1 + 2 * I
  | 2 => -1 + 2 * I
  | 3 => -2
  | _ => -2 * I

private lemma petkotnik_konveksen : konveksen petkotnik 5 := by
  intro i j k hij hjk hk
  interval_cases k <;> interval_cases j <;> interval_cases i <;> norm_num [ori, petkotnik]

example := vsota_kotov 5 (by norm_num) petkotnik petkotnik_konveksen

/-- Kot z nenegativnim skalarnim produktom krakov je največ 90°, torej manjši od 120°. -/
private lemma ostri {V P Q : ℂ} (h : 0 ≤ ⟪P - V, Q - V⟫) : EuclideanGeometry.angle P V Q < 2 * π / 3 := by
  have : EuclideanGeometry.angle P V Q ≤ π / 2 := by
    rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub]
    exact not_lt.1 fun h' => absurd (inner_neg_iff_pi_div_two_lt_angle.2 h') (not_lt.2 h)
  linarith [pi_pos]

private lemma nekolinearne (A B C : ℂ) (h : (B.re - A.re) * (C.im - A.im) - (C.re - A.re) * (B.im - A.im) ≠ 0) :
    ¬Collinear ℝ ({A, B, C} : Set ℂ) := by
  rw [collinear_iff_of_mem (p₀ := A) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨r, hr⟩ := hv B (by simp)
  obtain ⟨s, hs⟩ := hv C (by simp)
  apply h
  have h1 := congrArg Complex.re hr
  have h2 := congrArg Complex.im hr
  have h3 := congrArg Complex.re hs
  have h4 := congrArg Complex.im hs
  simp only [vadd_eq_add, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h1 h2 h3 h4
  rw [h1, h2, h3, h4]
  ring

/-- Pravokotni trikotnik z oglišči 0, 1, i. -/
private noncomputable def t₀ : Affine.Triangle ℝ ℂ :=
  ⟨![0, 1, I], affineIndependent_iff_not_collinear_set.2 (nekolinearne 0 1 I (by simp))⟩

example := ori_ploscina t₀

/-- Kot je manjši od 120°, ko je 4⟨x, y⟩² < |x|²|y|² (|cos| < 1/2). -/
private lemma pod120 {V P Q : ℂ} (hP : P ≠ V) (hQ : Q ≠ V)
    (h : 4 * ⟪P - V, Q - V⟫ ^ 2 < ‖P - V‖ ^ 2 * ‖Q - V‖ ^ 2) : EuclideanGeometry.angle P V Q < 2 * π / 3 := by
  have n1 : 0 < ‖P - V‖ := norm_pos_iff.2 (sub_ne_zero.2 hP)
  have n2 : 0 < ‖Q - V‖ := norm_pos_iff.2 (sub_ne_zero.2 hQ)
  have hc : -1 / 2 < Real.cos (EuclideanGeometry.angle P V Q) := by
    rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, cos_angle, lt_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (⟪P - V, Q - V⟫ + ‖P - V‖ * ‖Q - V‖ / 2), mul_pos n1 n2]
  by_contra h2
  have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (EuclideanGeometry.angle_le_pi _ _ _) (not_lt.1 h2)
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three] at this
  linarith

/-- Pravokotni trikotnik 3-4-5 (A = 0, B = 4, C = 3i; generator tek-geo-ekstremi ima iste stranice). -/
example := fermat 0 4 (3 * I) (by norm_num) (by simp [Complex.ext_iff]) (by simp [Complex.ext_iff])
  (ostri (by simp [Complex.inner])) (ostri (by simp [Complex.inner]))
  (ostri (by simp [Complex.inner]))

/-- Topokotni trikotnik 5-5-8 iz generatorja (kot pri C ≈ 106°): A = −4, B = 4, C = 3i. -/
example := fermat (-4) 4 (3 * I) (by norm_num) (by simp [Complex.ext_iff]) (by simp [Complex.ext_iff])
  (ostri (by simp [Complex.inner])) (ostri (by simp [Complex.inner]; norm_num))
  (pod120 (by simp [Complex.ext_iff]) (by simp [Complex.ext_iff])
    (by simp [Complex.inner, Complex.sq_norm, Complex.normSq_apply]; norm_num))

end Primeri


end Evklid.Generatorji.Obrazci13
