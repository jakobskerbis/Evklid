/-
vir: content/lessons/UNI-ULFE-MERITVE/merjenje-moci-in-energije.md
sha256: 5b7320e74f632298a0e4422aea2dd0273a5ce3872cc0d72a4ba804ebb0e6aff5
Model: količine so realna števila v osnovnih enotah SI (kjer je zapisano, v kW, kWh, urah), koti v radianih; `st x` je x stopinj. Napetosti in tokovi so funkcije časa: `Moc u i T` je povprečje produkta čez periodo T, `Ef u T` efektivna vrednost,
`sinus U ω ψ` je √2 U sin(ωt + ψ). Vatmeter pokaže `Moc` svojih dveh veličin. Trifazno omrežje so tri sinusne napetosti, zamaknjene za 120° (zaporedje L1, L2, L3), pri simetričnem bremenu tok vsake faze zaostaja za svojo napetostjo za φ.
Ohmov, Kirchhoffov in indukcijski zakon ter prestave transformatorjev so predpostavke; moči, odčitki in popravki so izpeljani. `Aron` združi odčitka simetričnega bremena. »≈« in zaokroženi »=« so meje na zapisana mesta, tudi za račune z
zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: zgodovina, zgradba in priključevanje inštrumentov, da vatmeter in števec res delujeta tako, vzorčenje v splošnem (dokazana je tabela), nadomestne definicije moči, da faktor moči pokvari oblika toka, analogija s čolnom in vrati,
uporaba v stroki (razen porabe napetostne veje), risbe, skica, vrstni red korakov, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFE_MERITVE.MerjenjeMociInEnergije

open Real Set MeasureTheory

/-! ## Orodje -/

/-- Povprečje trenutne moči u(t) i(t) čez periodo T (delovna moč, odčitek vatmetra). -/
noncomputable def Moc (u i : ℝ → ℝ) (T : ℝ) : ℝ := 1 / T * ∫ t in (0 : ℝ)..T, u t * i t
/-- Efektivna vrednost. -/
noncomputable def Ef (u : ℝ → ℝ) (T : ℝ) : ℝ := √(Moc u u T)
/-- Sinusna veličina z efektivno vrednostjo U, krožno frekvenco ω in začetnim kotom ψ. -/
noncomputable def sinus (U ω ψ : ℝ) (t : ℝ) : ℝ := √2 * U * sin (ω * t + ψ)
/-- Kot v stopinjah. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- pomozno -/
theorem s3 : 1.73205 < √3 ∧ √3 < 1.73206 ∧ √3 * √3 = 3 ∧ (√3) ^ 2 = 3 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num), Real.mul_self_sqrt (by norm_num), Real.sq_sqrt (by norm_num)⟩
/-- pomozno -/
theorem s22 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
/-- pomozno -/
theorem k30 : cos (st 30) = √3 / 2 ∧ sin (st 30) = 1 / 2 := by
  have : st 30 = π / 6 := by unfold st; ring
  rw [this]; exact ⟨cos_pi_div_six, sin_pi_div_six⟩
/-- pomozno -/
theorem k60 : cos (st 60) = 1 / 2 ∧ sin (st 60) = √3 / 2 := by
  have : st 60 = π / 3 := by unfold st; ring
  rw [this]; exact ⟨cos_pi_div_three, sin_pi_div_three⟩
/-- pomozno -/
theorem k90 : cos (st 90) = 0 ∧ sin (st 90) = 1 := by
  have : st 90 = π / 2 := by unfold st; ring
  rw [this]; exact ⟨cos_pi_div_two, sin_pi_div_two⟩
/-- pomozno -/
theorem k120 : cos (st 120) = -(1 / 2) ∧ sin (st 120) = √3 / 2 := by
  have : st 120 = st 60 + st 60 := by unfold st; ring
  rw [this, cos_add, sin_add, k60.1, k60.2]; constructor <;> nlinarith [s3.2.2.1]
/-- pomozno -/
theorem st_add (x y : ℝ) : st (x + y) = st x + st y ∧ st (x - y) = st x - st y ∧ st (-x) = -st x := by unfold st; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- pomozno -/
theorem sinus_zv (U ω ψ : ℝ) : Continuous (sinus U ω ψ) := by unfold sinus; fun_prop
/-- pomozno -/
theorem produkt (U I ω α β t : ℝ) : sinus U ω α t * sinus I ω β t = U * I * cos (α - β) - U * I * cos (2 * ω * t + (α + β)) := by
  have e1 : α - β = (ω * t + α) - (ω * t + β) := by ring
  have e2 : 2 * ω * t + (α + β) = (ω * t + α) + (ω * t + β) := by ring
  rw [e1, e2, cos_sub (ω * t + α) (ω * t + β), cos_add (ω * t + α) (ω * t + β)]; unfold sinus
  linear_combination (U * I * sin (ω * t + α) * sin (ω * t + β)) * s22
/-- pomozno -/
theorem utrip_nic (ω γ : ℝ) (hω : ω ≠ 0) : ∫ t in (0 : ℝ)..(2 * π / ω), cos (2 * ω * t + γ) = 0 := by
  have w : 2 * ω ≠ 0 := by simpa using hω
  have d : ∀ t ∈ uIcc (0 : ℝ) (2 * π / ω), HasDerivAt (fun t => sin (2 * ω * t + γ) / (2 * ω)) (cos (2 * ω * t + γ)) t := fun t _ => by
    have := (((hasDerivAt_id' t).const_mul (2 * ω)).add_const γ).sin.div_const (2 * ω)
    refine this.congr_deriv ?_; field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d ((by fun_prop : Continuous fun t => cos (2 * ω * t + γ)).intervalIntegrable _ _)]
  have e : 2 * ω * (2 * π / ω) + γ = γ + (2 : ℕ) * (2 * π) := by field_simp; push_cast; ring
  rw [e, Real.sin_add_nat_mul_two_pi]; simp
/-- Povprečna moč dveh sinusnih veličin z isto frekvenco.
pomozno -/
theorem moc_sin (U I ω α β : ℝ) (hω : ω ≠ 0) : Moc (sinus U ω α) (sinus I ω β) (2 * π / ω) = U * I * cos (α - β) := by
  unfold Moc
  simp only [produkt]
  rw [intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun t => U * I * cos (2 * ω * t + (α + β))).intervalIntegrable _ _), intervalIntegral.integral_const, intervalIntegral.integral_const_mul, utrip_nic ω _ hω]
  have := pi_pos
  simp; field_simp
/-- pomozno -/
theorem ef_sin (U ω α : ℝ) (hω : ω ≠ 0) (hU : 0 ≤ U) : Ef (sinus U ω α) (2 * π / ω) = U := by
  rw [Ef, moc_sin U U ω α α hω, sub_self, cos_zero, mul_one, Real.sqrt_mul_self hU]
/-- pomozno -/
theorem moc_add {u v i j : ℝ → ℝ} (T : ℝ) (hu : Continuous u) (hv : Continuous v) (hi : Continuous i) (hj : Continuous j) : Moc (fun t => u t + v t) i T = Moc u i T + Moc v i T ∧ Moc u (fun t => i t + j t) T = Moc u i T + Moc u j T := by
  unfold Moc
  constructor
  · simp only [add_mul]; rw [intervalIntegral.integral_add (f := fun t => u t * i t) (g := fun t => v t * i t) ((hu.mul hi).intervalIntegrable _ _) ((hv.mul hi).intervalIntegrable _ _), mul_add]
  · simp only [mul_add]; rw [intervalIntegral.integral_add (f := fun t => u t * i t) (g := fun t => u t * j t) ((hu.mul hi).intervalIntegrable _ _) ((hu.mul hj).intervalIntegrable _ _), mul_add]
/-- pomozno -/
theorem moc_mul (a b : ℝ) (u i : ℝ → ℝ) (T : ℝ) : Moc (fun t => a * u t) (fun t => b * i t) T = a * b * Moc u i T := by
  unfold Moc
  rw [show (fun t => a * u t * (b * i t)) = fun t => a * b * (u t * i t) from funext fun t => by ring, intervalIntegral.integral_const_mul]; ring

/-! ## Slika 1: moč, ki utripa -/

/-- Trenutna moč z grafa: 50 Hz (t v ms), UI = 1000 VA, φ = 60°.
pomozno -/
theorem graf (U I t : ℝ) (h : U * I = 1000) : sinus U (2 * π / 20) 0 t * sinus I (2 * π / 20) (-(π / 3)) t = 500 - 1000 * cos (2 * π * t / 10 - π / 3) := by
  rw [produkt, h, show (0 : ℝ) - -(π / 3) = π / 3 by ring, cos_pi_div_three, show 2 * (2 * π / 20) * t + (0 + -(π / 3)) = 2 * π * t / 10 - π / 3 by ring]; norm_num

/-- V eni periodi napetosti (20 ms) ima moč natanko dva vrhova, ponovi pa se že po 10 ms.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#dva-vrhova
besedilo: »krivulja niha **dvakrat hitreje** od napetosti: v eni periodi $20\,\mathrm{ms}$ ima dva vrhova;« -/
theorem dva_vrhova (U I : ℝ) (h : U * I = 1000) (p : ℝ → ℝ) (hp : p = fun t => sinus U (2 * π / 20) 0 t * sinus I (2 * π / 20) (-(π / 3)) t) :
    (∀ t, p (t + 10) = p t) ∧ (∀ t, p t ≤ 1500) ∧ ∀ t, 0 ≤ t → t < 20 → (p t = 1500 ↔ t = 20 / 3 ∨ t = 50 / 3) := by
  have e : ∀ t, p t = 500 - 1000 * cos (2 * π * t / 10 - π / 3) := fun t => by rw [hp]; exact graf U I t h
  refine ⟨fun t => ?_, fun t => ?_, fun t h0 h1 => ?_⟩
  · rw [e, e, show 2 * π * (t + 10) / 10 - π / 3 = 2 * π * t / 10 - π / 3 + 2 * π by ring, cos_add_two_pi]
  · rw [e]; linarith [neg_one_le_cos (2 * π * t / 10 - π / 3)]
  · have k : p t = 1500 ↔ cos (2 * π * t / 10 - π / 3 - π) = 1 := by rw [e, cos_sub_pi]; constructor <;> intro q <;> linarith
    rw [k, Real.cos_eq_one_iff]
    have hp0 := pi_pos
    constructor
    · rintro ⟨n, hn⟩
      have q : t = 20 / 3 + 10 * n := by
        have : π * (10 * n * 2) = π * (2 * t - 40 / 3) := by linear_combination 10 * hn
        linarith [mul_left_cancel₀ hp0.ne' this]
      have n0 : (-1 : ℝ) < n := by linarith
      have n1 : (n : ℝ) < 2 := by linarith
      have a : -1 < n := by exact_mod_cast n0
      have b : n < 2 := by exact_mod_cast n1
      have : n = 0 ∨ n = 1 := by omega
      rcases this with rfl | rfl
      · left; rw [q]; norm_num
      · right; rw [q]; norm_num
    · rintro (rfl | rfl)
      · exact ⟨0, by push_cast; ring⟩
      · exact ⟨1, by push_cast; ring⟩
example := dva_vrhova 1000 1 (by norm_num) _ rfl

/-- Moč je nekaj časa negativna, na primer ob t = 5/3 ms (−500 W).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#negativna
besedilo: »nekaj časa je **negativna**: takrat breme energijo vrača v omrežje;« -/
theorem negativna (U I : ℝ) (h : U * I = 1000) : sinus U (2 * π / 20) 0 (5 / 3) * sinus I (2 * π / 20) (-(π / 3)) (5 / 3) = -500 := by
  rw [graf U I _ h, show 2 * π * (5 / 3) / 10 - π / 3 = 0 by ring, cos_zero]; norm_num
example := negativna 1000 1 (by norm_num)

/-- Povprečje je polovica produkta UI.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#povprecje-500
besedilo: »njeno **povprečje** ($500\,\mathrm{W}$) je pol manjše od produkta $UI = 1000\,\mathrm{VA}$.« -/
theorem povprecje_500 (U I : ℝ) (h : U * I = 1000) : Moc (sinus U (2 * π / 20) 0) (sinus I (2 * π / 20) (-(π / 3))) 20 = 500 ∧ (500 : ℝ) = 1000 / 2 := by
  have hp := pi_pos
  have := moc_sin U I (2 * π / 20) 0 (-(π / 3)) (by positivity)
  rw [show 2 * π / (2 * π / 20) = 20 by field_simp] at this
  rw [this, h, show (0 : ℝ) - -(π / 3) = π / 3 by ring, cos_pi_div_three]; norm_num
example := povprecje_500 1000 1 (by norm_num)

/-- Zmnožek odčitkov voltmetra in ampermetra je dvakratnik delovne moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#stevec-ui
besedilo: »Števec, ki bi samo množil odčitka voltmetra in ampermetra, bi tukaj zaračunal dvakrat preveč.« -/
theorem stevec_ui (U I ω : ℝ) (hω : 0 < ω) (hU : 0 ≤ U) (hI : 0 ≤ I) : Ef (sinus U ω 0) (2 * π / ω) * Ef (sinus I ω (-(π / 3))) (2 * π / ω) = 2 * Moc (sinus U ω 0) (sinus I ω (-(π / 3))) (2 * π / ω) := by
  rw [ef_sin _ _ _ hω.ne' hU, ef_sin _ _ _ hω.ne' hI, moc_sin _ _ _ _ _ hω.ne', show (0 : ℝ) - -(π / 3) = π / 3 by ring, cos_pi_div_three]; ring
example := stevec_ui 230 5 314 (by norm_num) (by norm_num) (by norm_num)

/-- Produkt sinusov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#produkt-sinusov
besedilo: »$$\begin{aligned}2\sin\omega t\,&\sin(\omega t - \varphi) \\ &= \cos\varphi - \cos(2\omega t - \varphi)\end{aligned}$$« -/
theorem produkt_sinusov (ω t φ : ℝ) : 2 * sin (ω * t) * sin (ω * t - φ) = cos φ - cos (2 * ω * t - φ) := by
  have e : φ = ω * t - (ω * t - φ) := by ring
  have e2 : 2 * ω * t - φ = ω * t + (ω * t - φ) := by ring
  rw [e2, cos_add]; nth_rewrite 2 [e]; rw [cos_sub]; ring

/-- Trenutna moč.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#trenutna-moc
besedilo: »$$p(t) = UI\cos\varphi - UI\cos(2\omega t - \varphi)$$« -/
theorem trenutna_moc (U I ω φ t : ℝ) (p : ℝ) (hp : p = (√2 * U * sin (ω * t)) * (√2 * I * sin (ω * t - φ))) : p = U * I * cos φ - U * I * cos (2 * ω * t - φ) := by
  rw [hp]; linear_combination (U * I * sin (ω * t) * sin (ω * t - φ)) * s22 + U * I * produkt_sinusov ω t φ
example := trenutna_moc 230 5 314 1 2 _ rfl

/-- Nihajoči člen ima dvakratno krožno frekvenco (ponovi se po polovici periode) in povprečje nič.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#drugi-clen
besedilo: »Drugi člen niha z dvojno frekvenco in ima povprečje nič.« -/
theorem drugi_clen (U I ω φ : ℝ) (hω : ω ≠ 0) : (∀ t, U * I * cos (2 * ω * (t + 2 * π / ω / 2) - φ) = U * I * cos (2 * ω * t - φ)) ∧ 1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), U * I * cos (2 * ω * t - φ) = 0 := by
  constructor
  · intro t
    rw [show 2 * ω * (t + 2 * π / ω / 2) - φ = 2 * ω * t - φ + 2 * π by field_simp; ring, cos_add_two_pi]
  · have := utrip_nic ω (-φ) hω
    simp only [← sub_eq_add_neg] at this
    rw [intervalIntegral.integral_const_mul, this]; ring
example := drugi_clen 230 5 314 1 (by norm_num)

/-- Delovna moč sinusnih veličin iz povprečja trenutne moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#delovna-moc
besedilo: »$$P = UI\cos\varphi$$« -/
theorem delovna_moc (U I ω φ : ℝ) (hω : ω ≠ 0) : Moc (fun t => √2 * U * sin (ω * t)) (fun t => √2 * I * sin (ω * t - φ)) (2 * π / ω) = U * I * cos φ := by
  have := moc_sin U I ω 0 (-φ) hω
  rw [show (0 : ℝ) - -φ = φ by ring] at this
  rw [← this]; unfold sinus; simp only [add_zero, ← sub_eq_add_neg]
example := delovna_moc 230 5 314 1 (by norm_num)

/-- Jalova moč: trenutna moč je del, ki ni nikoli negativen in ima povprečje P, minus nihanje z amplitudo Q in povprečjem nič; S² = P² + Q², P/S = cos φ.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#jalova-moc
besedilo: »je amplituda tistega dela trenutne moči, ki med virom in bremenom samo niha in ima povprečje nič. Za sinusne veličine velja $S^2 = P^2 + Q^2$, faktor moči pa je enak $\cos\varphi$« -/
theorem jalova_moc (U I ω φ P Q S : ℝ) (hω : ω ≠ 0) (hU : 0 < U) (hI : 0 < I) (hP : P = U * I * cos φ) (hQ : Q = U * I * sin φ) (hS : S = U * I) :
    (∀ t, (√2 * U * sin (ω * t)) * (√2 * I * sin (ω * t - φ)) = P * (1 - cos (2 * ω * t)) - Q * sin (2 * ω * t)) ∧ 1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), Q * sin (2 * ω * t) = 0 ∧ S ^ 2 = P ^ 2 + Q ^ 2 ∧ P / S = cos φ := by
  refine ⟨fun t => ?_, ?_, ?_, ?_⟩
  · rw [trenutna_moc U I ω φ t _ rfl, cos_sub, hP, hQ]; ring
  · have := utrip_nic ω (-(π / 2)) hω
    simp only [← sub_eq_add_neg, cos_sub_pi_div_two] at this
    rw [intervalIntegral.integral_const_mul, this]; ring
  · rw [hP, hQ, hS]; linear_combination -(U * I) ^ 2 * sin_sq_add_cos_sq φ
  · rw [hP, hS]; field_simp
example := jalova_moc 230 5 314 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl

/-! ## Slika 2: tabela vzorcev -/

/-- Vzorci napetosti iz tabele. -/
def uV : Fin 8 → ℝ := ![124, 300, 300, 124, -124, -300, -300, -124]
/-- Vzorci toka iz tabele. -/
def iV : Fin 8 → ℝ := ![0, 2, 2, 0, 0, -2, -2, 0]
/-- pomozno -/
theorem vzorci : 1 / 8 * ∑ k, uV k * iV k = 300 ∧ 1 / 8 * ∑ k, uV k ^ 2 = 52688 ∧ 1 / 8 * ∑ k, iV k ^ 2 = 2 := by
  simp [uV, iV, Fin.sum_univ_succ]; norm_num

/-- Vsota zadnjega stolpca in povprečje.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#tabela-povprecje
besedilo: »Povprečje zadnjega stolpca je $2400/8 = 300\,\mathrm{W}$« -/
theorem tabela_povprecje : ∑ k, uV k * iV k = 2400 ∧ 1 / 8 * ∑ k, uV k * iV k = 2400 / 8 ∧ (2400 / 8 : ℝ) = 300 := by
  have := vzorci.1
  refine ⟨by linarith, by rw [this]; norm_num, by norm_num⟩

/-- Efektivni vrednosti, navidezna moč in faktor moči iz istih vzorcev.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#tabela-faktor
besedilo: »Iz istih vzorcev dobi efektivni vrednosti $U = 229{,}5\,\mathrm{V}$ in $I = 1{,}414\,\mathrm{A}$. Navidezna moč je okoli $325\,\mathrm{VA}$, faktor moči $0{,}92$« -/
theorem tabela_faktor (U I S P : ℝ) (hU : U = √(1 / 8 * ∑ k, uV k ^ 2)) (hI : I = √(1 / 8 * ∑ k, iV k ^ 2)) (hS : S = U * I) (hP : P = 1 / 8 * ∑ k, uV k * iV k) : |U - 229.5| < 0.05 ∧ |I - 1.414| < 0.0005 ∧ |S - 325| < 0.5 ∧ |P / S - 0.92| < 0.005 := by
  rw [vzorci.2.1] at hU; rw [vzorci.2.2] at hI; rw [vzorci.1] at hP
  have a1 : 229.53 < U := by rw [hU]; exact Real.lt_sqrt_of_sq_lt (by norm_num)
  have a2 : U < 229.54 := by rw [hU]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have b1 : 1.4142 < I := by rw [hI]; exact Real.lt_sqrt_of_sq_lt (by norm_num)
  have b2 : I < 1.4143 := by rw [hI]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have c1 : 229.53 * 1.4142 < S := by rw [hS]; exact mul_lt_mul'' a1 b1 (by norm_num) (by norm_num)
  have c2 : S < 229.54 * 1.4143 := by rw [hS]; exact mul_lt_mul'' a2 b2 (by linarith) (by linarith)
  have p : 0 < S := lt_trans (by norm_num) c1
  rw [hP, abs_lt, abs_lt, abs_lt, abs_lt, lt_sub_iff_add_lt (b := (0.92 : ℝ)), sub_lt_iff_lt_add (c := (0.92 : ℝ)), lt_div_iff₀ p, div_lt_iff₀ p]
  norm_num at *; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith
example := tabela_faktor _ _ _ _ rfl rfl rfl rfl

/-! ## Slika 3: vatmeter -/

/-- Skala je linearna, polni odklon N_d ustreza produktu U_n I_n: konstanta je enolično določena.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#konstanta
besedilo: »$$k_W = \frac{U_n I_n}{N_d}$$« -/
theorem konstanta (Un In Nd k : ℝ) (hN : 0 < Nd) : k * Nd = Un * In ↔ k = Un * In / Nd := (eq_div_iff hN.ne').symm
example := konstanta 300 5 150 10 (by norm_num)

/-- Moč pri odklonu α, tudi z nazivnim faktorjem moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#odklon
besedilo: »(če ima inštrument nazivni faktor moči, manjši od $1$, produkt pomnožimo še z njim). Moč je odklon krat konstanta: $P = k_W\,\alpha$.« -/
theorem odklon (Un In Nd fn k : ℝ) (P : ℝ → ℝ) (hN : 0 < Nd) (lin : ∀ α, P α = k * α) (poln : P Nd = Un * In * fn) : k = Un * In / Nd * fn ∧ ∀ α, P α = k * α := by
  refine ⟨?_, lin⟩
  rw [lin] at poln
  rw [div_mul_eq_mul_div, eq_div_iff hN.ne', poln]
example := odklon 300 5 150 1 10 (fun α => 10 * α) (by norm_num) (fun _ => rfl) (by norm_num)

/-- Obrnjena veja: napetost ali tok z nasprotnim predznakom; obe obrnjeni veji se izničita.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#obrnjena-veja
besedilo: »Če eno vejo obrneš, se odklonu zamenja predznak.« -/
theorem obrnjena_veja (u i : ℝ → ℝ) (T : ℝ) : Moc (fun t => -u t) i T = -Moc u i T ∧ Moc u (fun t => -i t) T = -Moc u i T ∧ Moc (fun t => -u t) (fun t => -i t) T = Moc u i T := by
  unfold Moc; simp only [neg_mul, mul_neg, neg_neg, intervalIntegral.integral_neg]; simp

/-- Lastna poraba pri poljubnih zveznih signalih: v tokovni veji teče še tok u/R_V, oziroma napetostna veja meri še padec R_A i. Efektivni vrednosti sta U = Ef u in I = Ef i.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#lastna-poraba
besedilo: »Pri vezavi s slike teče skozi tokovno vejo tudi tok napetostne veje, zato inštrument pokaže za $U^2/R_V$ preveč. Če napetostno vejo priključiš pred tokovno, pokaže preveč za $I^2 R_A$. Pri tem je $R_V$ upornost napetostne, $R_A$ pa upornost tokovne veje.« -/
theorem lastna_poraba (u i : ℝ → ℝ) (T RV RA : ℝ) (hu : Continuous u) (hi : Continuous i) (hT : 0 < T) :
    Moc u (fun t => i t + 1 / RV * u t) T = Moc u i T + Ef u T ^ 2 / RV ∧ Moc (fun t => u t + RA * i t) i T = Moc u i T + Ef i T ^ 2 * RA := by
  have nn : ∀ v : ℝ → ℝ, 0 ≤ Moc v v T := fun v => mul_nonneg (by positivity) (intervalIntegral.integral_nonneg hT.le fun t _ => mul_self_nonneg _)
  have a := (moc_add T hu hu hi (by fun_prop : Continuous fun t => 1 / RV * u t)).2
  have b := (moc_add T hu (by fun_prop : Continuous fun t => RA * i t) hi hi).1
  have c := moc_mul 1 (1 / RV) u u T
  have d := moc_mul RA 1 i i T
  simp only [one_mul] at c d
  rw [a, b, c, d, Ef, Ef, Real.sq_sqrt (nn u), Real.sq_sqrt (nn i)]
  exact ⟨by ring, by ring⟩
example := lastna_poraba sin cos 1 1000 0.1 continuous_sin continuous_cos one_pos

/-- Tuljava s cos φ = 0,1 pri 230 V: desetina polnega odklona 300 V · 5 A je 150 W, tok pa presega 5 A (in 1 A).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#preobremenitev
besedilo: »Pri $230\,\mathrm{V}$ in desetini polnega odklona ($150\,\mathrm{W}$) je tok $150/(230 \cdot 0{,}1) \approx 6{,}5\,\mathrm{A}$. Tokovna veja je že zdaj preobremenjena, na nižjem območju bi jo poškodoval. Majhen odklon ne pomeni majhnega toka.« -/
theorem preobremenitev (I P : ℝ) (hP : P = 300 * 5 / 10) (h : P = 230 * I * 0.1) : P = 150 ∧ I = 150 / (230 * 0.1) ∧ |I - 6.5| < 0.05 ∧ 5 < I ∧ 1 < I := by
  have e : I = 150 / 23 := by rw [hP] at h; norm_num at *; linarith
  rw [hP, e, abs_lt]; norm_num
example := preobremenitev (150 / 23) _ rfl (by norm_num)

/-! ## Slika 4: tri faze -/

/-- pomozno -/
theorem medfazna12 (Uf ω : ℝ) : (fun t => sinus Uf ω 0 t - sinus Uf ω (-st 120) t) = sinus (√3 * Uf) ω (st 30) := by
  funext t
  unfold sinus
  rw [sin_add, sin_add, sin_add, cos_neg, sin_neg, k120.1, k120.2, k30.1, k30.2, cos_zero, sin_zero]
  linear_combination -(√2 * Uf * sin (ω * t) / 2) * s3.2.2.1
/-- pomozno -/
theorem medfazna32 (Uf ω : ℝ) : (fun t => sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t) = sinus (√3 * Uf) ω (st 120 - st 30) := by
  funext t
  have : st 120 - st 30 = st 90 := by unfold st; ring
  unfold sinus
  rw [this, sin_add, sin_add, sin_add, cos_neg, sin_neg, k120.1, k120.2, k90.1, k90.2]; ring

/-- Medfazna napetost simetričnega omrežja; 230 V da približno 400 V (natančneje 398 V).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#medfazna
besedilo: »V simetričnem omrežju je $U_L = \sqrt{3}\,U_f$ (v nizkonapetostnem omrežju $230\,\mathrm{V}$ in $400\,\mathrm{V}$)« -/
theorem medfazna (Uf ω : ℝ) (hω : 0 < ω) (hU : 0 ≤ Uf) : Ef (fun t => sinus Uf ω 0 t - sinus Uf ω (-st 120) t) (2 * π / ω) = √3 * Uf ∧ |√3 * 230 - 400| < 5 := by
  obtain ⟨a, b, -⟩ := s3
  refine ⟨by rw [medfazna12, ef_sin _ _ _ hω.ne' (by positivity)], by rw [abs_lt]; constructor <;> linarith⟩
example := medfazna 230 314 (by norm_num) (by norm_num)

/-- Skupna moč simetričnega bremena: vsota treh faz.
pomozno -/
theorem trifazna (Uf I ω φ : ℝ) (hω : ω ≠ 0) : Moc (sinus Uf ω 0) (sinus I ω (0 - φ)) (2 * π / ω) + Moc (sinus Uf ω (-st 120)) (sinus I ω (-st 120 - φ)) (2 * π / ω) + Moc (sinus Uf ω (st 120)) (sinus I ω (st 120 - φ)) (2 * π / ω) = 3 * Uf * I * cos φ := by
  rw [moc_sin _ _ _ _ _ hω, moc_sin _ _ _ _ _ hω, moc_sin _ _ _ _ _ hω, sub_sub_cancel, sub_sub_cancel, sub_sub_cancel]; ring
/-- Vsaka faza ima isti tok in isti zamik φ glede na svojo fazno napetost.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#simetricno-fazna
besedilo: »Takrat pri sinusnih veličinah velja $P = 3U_f I\cos\varphi$, kjer je $\varphi$ kot med *fazno* napetostjo in tokom iste faze« -/
theorem simetricno_fazna (Uf I ω φ P : ℝ) (hω : ω ≠ 0) (hP : P = Moc (sinus Uf ω 0) (sinus I ω (0 - φ)) (2 * π / ω) + Moc (sinus Uf ω (-st 120)) (sinus I ω (-st 120 - φ)) (2 * π / ω) + Moc (sinus Uf ω (st 120)) (sinus I ω (st 120 - φ)) (2 * π / ω)) : P = 3 * Uf * I * cos φ := by
  rw [hP, trifazna _ _ _ _ hω]
example := simetricno_fazna 230 5 314 1 _ (by norm_num) rfl
/-- Isti izid z medfazno napetostjo U_L = √3 U_f.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#simetricno-medfazna
besedilo: »$$P = \sqrt{3}\,U_L I\cos\varphi$$« -/
theorem simetricno_medfazna (Uf UL I ω φ P : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) (hP : P = Moc (sinus Uf ω 0) (sinus I ω (0 - φ)) (2 * π / ω) + Moc (sinus Uf ω (-st 120)) (sinus I ω (-st 120 - φ)) (2 * π / ω) + Moc (sinus Uf ω (st 120)) (sinus I ω (st 120 - φ)) (2 * π / ω)) : P = √3 * UL * I * cos φ := by
  rw [simetricno_fazna Uf I ω φ P hω hP, hL]; linear_combination -(Uf * I * cos φ) * s3.2.2.1
example := simetricno_medfazna 230 _ 5 314 1 _ (by norm_num) rfl rfl

/-- pomozno -/
theorem blondel_t {n : ℕ} (v i : Fin (n + 1) → ℝ) (h : ∑ k, i k = 0) : ∑ k, v k * i k = ∑ k : Fin n, (v k.castSucc - v (Fin.last n)) * i k.castSucc := by
  rw [Fin.sum_univ_castSucc] at h ⊢
  simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum]
  linear_combination v (Fin.last n) * h
/-- Blondelov izrek za N = n + 1 vodnikov in poljubne signale (produkti morajo biti integrabilni): skupna moč je vsota odčitkov n vatmetrov, vsi merijo proti zadnjemu vodniku.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#blondel
besedilo: »Moč, ki se prenaša po $N$ vodnikih, izmerimo z $N - 1$ vatmetri. Njihove tokovne veje so v $N - 1$ različnih vodnikih, vse napetostne veje pa merijo proti preostalemu vodniku. Skupna moč je algebrska vsota odčitkov, ne glede na simetrijo in obliko signalov.« -/
theorem blondel {n : ℕ} (v i : Fin (n + 1) → ℝ → ℝ) (T : ℝ) (h : ∀ t, ∑ k, i k t = 0) (hint : ∀ k : Fin n, IntervalIntegrable (fun t => (v k.castSucc t - v (Fin.last n) t) * i k.castSucc t) volume 0 T) :
    1 / T * ∫ t in (0 : ℝ)..T, ∑ k, v k t * i k t = ∑ k : Fin n, Moc (fun t => v k.castSucc t - v (Fin.last n) t) (i k.castSucc) T := by
  simp only [fun t => blondel_t (fun k => v k t) (fun k => i k t) (h t)]
  rw [intervalIntegral.integral_finsetSum fun k _ => hint k, Finset.mul_sum]; rfl
example := blondel (![fun t => sin t, fun _ => 0] : Fin (1 + 1) → ℝ → ℝ) (![fun t => cos t, fun t => -cos t]) 1 (fun t => by simp) (fun k => by fin_cases k; simpa using (by fun_prop : Continuous fun t : ℝ => sin t * cos t).intervalIntegrable 0 1)

/-- Trenutna moč se ne spremeni, če vsem potencialom odštejemo v_N; izbira referenčne točke r ne vpliva.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#blondel-dokaz
besedilo: »Po Kirchhoffovem zakonu je $i_1 + \dots + i_N = 0$, saj ima breme samo teh $N$ priključkov. Zato lahko odštejemo $v_N(i_1 + \dots + i_N) = 0$ in dobimo« -/
theorem blondel_dokaz {n : ℕ} (v i : Fin (n + 1) → ℝ) (r : ℝ) (h : ∑ k, i k = 0) : v (Fin.last n) * ∑ k, i k = 0 ∧ ∑ k, v k * i k = ∑ k, v k * i k - v (Fin.last n) * ∑ k, i k ∧ ∑ k, (v k - r) * i k = ∑ k, v k * i k := by
  rw [h]; refine ⟨by ring, by ring, ?_⟩
  simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum, h]; ring
example := blondel_dokaz (![3, 0] : Fin (1 + 1) → ℝ) (![2, -2]) 5 (by simp)
/-- Vsota N − 1 členov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#blondel-vsota
besedilo: »$$\begin{aligned}p = {}&(v_1 - v_N)i_1 + \dots \\ &+ (v_{N-1} - v_N)i_{N-1}\end{aligned}$$« -/
theorem blondel_vsota {n : ℕ} (v i : Fin (n + 1) → ℝ) (h : ∑ k, i k = 0) : ∑ k, v k * i k = ∑ k : Fin n, (v k.castSucc - v (Fin.last n)) * i k.castSucc := blondel_t v i h
example := blondel_vsota (![3, 0] : Fin (1 + 1) → ℝ) (![2, -2]) (by simp)
/-- Zadnji člen vsote po vseh vodnikih je nič.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#blondel-zadnji
besedilo: »Člen z $i_N$ je izginil, ker je njegova napetost $v_N - v_N = 0$.« -/
theorem blondel_zadnji {n : ℕ} (v i : Fin (n + 1) → ℝ) : (v (Fin.last n) - v (Fin.last n)) * i (Fin.last n) = 0 ∧ ∑ k, (v k - v (Fin.last n)) * i k = ∑ k : Fin n, (v k.castSucc - v (Fin.last n)) * i k.castSucc := by
  refine ⟨by ring, ?_⟩
  rw [Fin.sum_univ_castSucc]; simp

/-! ## Slika 5: Aronova vezava -/

/-- Dva vatmetra pri treh vodnikih: tokovni veji v L1 in L3, napetostni proti L2; velja za vsako breme.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-vsota
besedilo: »**Aronova vezava** (trije vodniki): $P = P_1 + P_3$ algebrsko, za vsako breme.« -/
theorem aron_vsota (v₁ v₂ v₃ i₁ i₂ i₃ : ℝ → ℝ) (T : ℝ) (h : ∀ t, i₁ t + i₂ t + i₃ t = 0) (h1 : IntervalIntegrable (fun t => (v₁ t - v₂ t) * i₁ t) volume 0 T) (h3 : IntervalIntegrable (fun t => (v₃ t - v₂ t) * i₃ t) volume 0 T) :
    1 / T * ∫ t in (0 : ℝ)..T, (v₁ t * i₁ t + v₂ t * i₂ t + v₃ t * i₃ t) = Moc (fun t => v₁ t - v₂ t) i₁ T + Moc (fun t => v₃ t - v₂ t) i₃ T := by
  rw [show (fun t => v₁ t * i₁ t + v₂ t * i₂ t + v₃ t * i₃ t) = fun t => (v₁ t - v₂ t) * i₁ t + (v₃ t - v₂ t) * i₃ t from funext fun t => by linear_combination v₂ t * h t, intervalIntegral.integral_add h1 h3, mul_add]; rfl
example := aron_vsota sin 0 cos cos (fun t => -cos t - sin t) sin 1 (fun t => by ring) ((by simp; fun_prop : Continuous fun t : ℝ => (sin t - (0 : ℝ → ℝ) t) * cos t).intervalIntegrable _ _) ((by simp; fun_prop : Continuous fun t : ℝ => (cos t - (0 : ℝ → ℝ) t) * sin t).intervalIntegrable _ _)

/-- Odčitka v Aronovi vezavi pri simetričnem bremenu, izpeljana iz časovnih potekov.
pomozno -/
theorem odcitka (Uf I ω φ : ℝ) (hω : ω ≠ 0) : Moc (fun t => sinus Uf ω 0 t - sinus Uf ω (-st 120) t) (sinus I ω (0 - φ)) (2 * π / ω) = √3 * Uf * I * cos (φ + st 30) ∧
    Moc (fun t => sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t) (sinus I ω (st 120 - φ)) (2 * π / ω) = √3 * Uf * I * cos (φ - st 30) := by
  rw [medfazna12, medfazna32, moc_sin _ _ _ _ _ hω, moc_sin _ _ _ _ _ hω]
  exact ⟨by congr 2; ring, by congr 2; ring⟩

/-- Napetost u₁₂ je sinusna z začetnim kotom +30° glede na u₁, u₃₂ z −30° glede na u₃; kota do tokov sta φ + 30° in φ − 30°.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-kota
besedilo: »Kazalec $U_{12}$ **prehiteva** $U_1$ za $30^\circ$, zato je kot do $I_1$ enak $\varphi + 30^\circ$. Kazalec $U_{32}$ za $U_3$ **zaostaja** za $30^\circ$, zato je kot do $I_3$ enak $\varphi - 30^\circ$« -/
theorem aron_kota (Uf ω φ : ℝ) : (∀ t, sinus Uf ω 0 t - sinus Uf ω (-st 120) t = sinus (√3 * Uf) ω (0 + st 30) t) ∧ (∀ t, sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t = sinus (√3 * Uf) ω (st 120 - st 30) t) ∧
    (0 + st 30) - (0 - φ) = φ + st 30 ∧ (st 120 - st 30) - (st 120 - φ) = φ - st 30 := by
  rw [zero_add]; exact ⟨fun t => congrFun (medfazna12 Uf ω) t, fun t => congrFun (medfazna32 Uf ω) t, by ring, by ring⟩

/-- Prvi vatmeter: U_L = √3 U_f.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-p1
besedilo: »$$P_1 = U_L I\cos(\varphi + 30^\circ)$$« -/
theorem aron_p1 (Uf UL I ω φ P₁ : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) (h : P₁ = Moc (fun t => sinus Uf ω 0 t - sinus Uf ω (-st 120) t) (sinus I ω (0 - φ)) (2 * π / ω)) : P₁ = UL * I * cos (φ + st 30) := by
  rw [h, hL, (odcitka Uf I ω φ hω).1]
example := aron_p1 230 _ 5 314 1 _ (by norm_num) rfl rfl
/-- Drugi vatmeter.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-p3
besedilo: »$$P_3 = U_L I\cos(\varphi - 30^\circ)$$« -/
theorem aron_p3 (Uf UL I ω φ P₃ : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) (h : P₃ = Moc (fun t => sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t) (sinus I ω (st 120 - φ)) (2 * π / ω)) : P₃ = UL * I * cos (φ - st 30) := by
  rw [h, hL, (odcitka Uf I ω φ hω).2]
example := aron_p3 230 _ 5 314 1 _ (by norm_num) rfl rfl

/-- Odčitka simetričnega bremena v Aronovi vezavi (`aron_p1`, `aron_p3`). -/
structure Aron (UL I φ P₁ P₃ : ℝ) : Prop where
  poz_U : 0 < UL
  poz_I : 0 < I
  prvi : P₁ = UL * I * cos (φ + st 30)
  drugi : P₃ = UL * I * cos (φ - st 30)

/-- pomozno -/
theorem aron {UL I φ P₁ P₃ : ℝ} (a : Aron UL I φ P₁ P₃) : P₁ + P₃ = √3 * UL * I * cos φ ∧ P₃ - P₁ = UL * I * sin φ ∧ √3 * (P₃ - P₁) = √3 * UL * I * sin φ := by
  have e : P₃ - P₁ = UL * I * sin φ := by rw [a.prvi, a.drugi, cos_add, cos_sub, k30.1, k30.2]; ring
  refine ⟨by rw [a.prvi, a.drugi, cos_add, cos_sub, k30.1, k30.2]; ring, e, by rw [e]; ring⟩

/-- Vsota kosinusov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#vsota-kosinusov
besedilo: »Vsota da $2\cos\varphi\cos 30^\circ = \sqrt{3}\cos\varphi$« -/
theorem vsota_kosinusov (φ : ℝ) : cos (φ + st 30) + cos (φ - st 30) = 2 * cos φ * cos (st 30) ∧ 2 * cos φ * cos (st 30) = √3 * cos φ := by
  rw [cos_add, cos_sub]; exact ⟨by ring, by rw [k30.1]; ring⟩
/-- Vsota odčitkov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-moc
besedilo: »$$P_1 + P_3 = \sqrt{3}\,U_L I\cos\varphi$$« -/
theorem aron_moc (UL I φ P₁ P₃ : ℝ) (a : Aron UL I φ P₁ P₃) : P₁ + P₃ = √3 * UL * I * cos φ := (aron a).1
/-- pomozno -/
theorem aron_je (UL I φ : ℝ) (hU : 0 < UL) (hI : 0 < I) : Aron UL I φ (UL * I * cos (φ + st 30)) (UL * I * cos (φ - st 30)) := ⟨hU, hI, rfl, rfl⟩
example := aron_moc 400 5 1 _ _ (aron_je _ _ _ (by norm_num) (by norm_num))
/-- Razlika odčitkov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-razlika
besedilo: »Razlika $P_3 - P_1 = U_L I\sin\varphi$« -/
theorem aron_razlika (UL I φ P₁ P₃ : ℝ) (a : Aron UL I φ P₁ P₃) : P₃ - P₁ = UL * I * sin φ := (aron a).2.1
example := aron_razlika 400 5 1 _ _ (aron_je _ _ _ (by norm_num) (by norm_num))
/-- Jalova moč simetričnega bremena je trikratnik jalove moči ene faze, 3 U_f I sin φ.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#aron-jalova
besedilo: »$$Q = \sqrt{3}\,(P_3 - P_1)$$« -/
theorem aron_jalova (Uf UL I φ P₁ P₃ Q : ℝ) (hL : UL = √3 * Uf) (hQ : Q = 3 * (Uf * I * sin φ)) (a : Aron UL I φ P₁ P₃) : Q = √3 * (P₃ - P₁) := by
  rw [(aron a).2.2, hL, hQ]; linear_combination -(Uf * I * sin φ) * s3.2.2.1
example := aron_jalova 230 _ 5 1 _ _ _ rfl rfl (aron_je _ _ _ (by positivity) (by norm_num))

/-- Vrstica za 0° (v enotah U_L I).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#vrstica-0
besedilo: »| $0^\circ$ | 0,866 | 0,866 | enaka |« -/
theorem vrstica_0 : |cos (st 0 + st 30) - 0.866| < 0.0005 ∧ |cos (st 0 - st 30) - 0.866| < 0.0005 ∧ cos (st 0 + st 30) = cos (st 0 - st 30) := by
  have z : st 0 = 0 := by unfold st; ring
  obtain ⟨a, b, -⟩ := s3
  rw [z, zero_add, zero_sub, cos_neg, k30.1, abs_lt]; refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, rfl⟩ <;> linarith
/-- Vrstica za 30°.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#vrstica-30
besedilo: »| $30^\circ$ | 0,5 | 1 | 1 : 2 |« -/
theorem vrstica_30 : cos (st 30 + st 30) = 0.5 ∧ cos (st 30 - st 30) = 1 ∧ cos (st 30 - st 30) = 2 * cos (st 30 + st 30) := by
  rw [← (st_add 30 30).1, sub_self, cos_zero, show (30 + 30 : ℝ) = 60 by norm_num, k60.1]; norm_num
/-- Vrstica za 60°.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#vrstica-60
besedilo: »| $60^\circ$ | 0 | 0,866 | en je nič |« -/
theorem vrstica_60 : cos (st 60 + st 30) = 0 ∧ |cos (st 60 - st 30) - 0.866| < 0.0005 := by
  obtain ⟨a, b, -⟩ := s3
  rw [← (st_add 60 30).1, ← (st_add 60 30).2.1, show (60 + 30 : ℝ) = 90 by norm_num, show (60 - 30 : ℝ) = 30 by norm_num, k90.1, k30.1, abs_lt]
  refine ⟨rfl, ?_, ?_⟩ <;> linarith
/-- Vrstica za 90°.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#vrstica-90
besedilo: »| $90^\circ$ | −0,5 | 0,5 | vsota nič |« -/
theorem vrstica_90 : cos (st 90 + st 30) = -0.5 ∧ cos (st 90 - st 30) = 0.5 ∧ cos (st 90 + st 30) + cos (st 90 - st 30) = 0 := by
  rw [← (st_add 90 30).1, ← (st_add 90 30).2.1, show (90 + 30 : ℝ) = 120 by norm_num, show (90 - 30 : ℝ) = 60 by norm_num, k120.1, k60.1]; norm_num

/-- pomozno -/
theorem predznak {UL I φ P₁ P₃ : ℝ} (a : Aron UL I φ P₁ P₃) (h0 : 0 ≤ φ) (h9 : φ ≤ st 90) : (P₁ < 0 ↔ st 60 < φ) ∧ 0 < P₃ := by
  have u := mul_pos a.poz_U a.poz_I
  have p := pi_pos
  unfold st at h9
  rw [a.prvi, a.drugi]
  constructor
  · constructor
    · intro h; by_contra q; push Not at q
      have : 0 ≤ cos (φ + st 30) := cos_nonneg_of_mem_Icc ⟨by unfold st; linarith, by unfold st at *; linarith⟩
      nlinarith
    · intro h
      have : cos (φ + st 30) < 0 := cos_neg_of_pi_div_two_lt_of_lt (by unfold st at *; linarith) (by unfold st at *; linarith)
      nlinarith
  · have : 0 < cos (φ - st 30) := cos_pos_of_mem_Ioo ⟨by unfold st; linarith, by unfold st; linarith⟩
    positivity
/-- Med 0° in 90° je prvi odčitek negativen natanko pri φ > 60°, drugi je vedno pozitiven; moč je vsota s predznakom.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#negativen-odcitek
besedilo: »Pri $\varphi > 60^\circ$ je en odčitek negativen. To ni okvara: vsota je algebrska, zato ga odšteješ.« -/
theorem negativen_odcitek (UL I φ P₁ P₃ : ℝ) (a : Aron UL I φ P₁ P₃) (h0 : 0 ≤ φ) (h9 : φ ≤ st 90) (h : st 60 < φ) : P₁ < 0 ∧ 0 < P₃ ∧ √3 * UL * I * cos φ = P₃ - |P₁| := by
  obtain ⟨x, y⟩ := predznak a h0 h9
  have n := x.2 h
  exact ⟨n, y, by rw [abs_of_neg n, ← (aron a).1]; ring⟩
example := negativen_odcitek 400 5 (st 70) _ _ (aron_je _ _ _ (by norm_num) (by norm_num)) (by unfold st; positivity) (by unfold st; linarith [pi_pos]) (by unfold st; linarith [pi_pos])
/-- Priključka drugače obrnjenega vatmetra pokažeta −P₁ > 0; to vrednost odštejemo.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#obrnjen-vatmeter
besedilo: »Pri $\varphi > 60^\circ$ en vatmeter v Aronovi vezavi res kaže nazaj. Priključka smeš obrniti, da odčitaš velikost, a to vrednost nato *odšteješ*« -/
theorem obrnjen_vatmeter (UL I φ P₁ P₃ B : ℝ) (a : Aron UL I φ P₁ P₃) (h0 : 0 ≤ φ) (h9 : φ ≤ st 90) (h : st 60 < φ) (hB : B = -P₁) : 0 < B ∧ √3 * UL * I * cos φ = P₃ - B := by
  have n := (predznak a h0 h9).1.2 h
  rw [hB]; exact ⟨by linarith, by rw [← (aron a).1]; ring⟩
example := obrnjen_vatmeter 400 5 (st 70) _ _ _ (aron_je _ _ _ (by norm_num) (by norm_num)) (by unfold st; positivity) (by unfold st; linarith [pi_pos]) (by unfold st; linarith [pi_pos]) rfl

/-- Štirje vodniki: vsota dveh odčitkov se od prave moči loči za povprečje (v₂ − v_N)(i₁ + i₂ + i₃). Pri simetričnih sinusnih tokovih je vsota tokov nič.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#nevtralni
besedilo: »Po N teče tok, torej $i_1 + i_2 + i_3 \neq 0$ in dokaz odpove. Vodniki so štirje, izrek zato zahteva tri vatmetre. Če je breme simetrično in so tokovi sinusni, je tok v N nič in vsota je slučajno spet prava.« -/
theorem nevtralni (v₁ v₂ v₃ vN i₁ i₂ i₃ : ℝ) (I ω φ t : ℝ) : ((v₁ - vN) * i₁ + (v₂ - vN) * i₂ + (v₃ - vN) * i₃) - ((v₁ - v₂) * i₁ + (v₃ - v₂) * i₃) = (v₂ - vN) * (i₁ + i₂ + i₃) ∧
    sinus I ω (0 - φ) t + sinus I ω (-st 120 - φ) t + sinus I ω (st 120 - φ) t = 0 ∧ ∃ w₁ w₂ w₃ wN j₁ j₂ j₃ : ℝ, (w₁ - w₂) * j₁ + (w₃ - w₂) * j₃ ≠ (w₁ - wN) * j₁ + (w₂ - wN) * j₂ + (w₃ - wN) * j₃ := by
  refine ⟨by ring, ?_, 0, 1, 0, 0, 0, 1, 0, by norm_num⟩
  unfold sinus
  rw [show ω * t + (0 - φ) = ω * t - φ by ring, show ω * t + (-st 120 - φ) = (ω * t - φ) - st 120 by ring, show ω * t + (st 120 - φ) = (ω * t - φ) + st 120 by ring, sin_sub (ω * t - φ), sin_add (ω * t - φ), k120.1, k120.2]; ring

/-! ## Slika 6: energija -/

/-- Delo, ki raste s hitrostjo P(t) in se začne z nič, je ploščina pod grafom moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#delo
besedilo: »$$W = \int_0^{t} P(\tau)\,d\tau$$« -/
theorem delo (W P : ℝ → ℝ) (t : ℝ) (hP : Continuous P) (h0 : W 0 = 0) (h : ∀ s, HasDerivAt W (P s) s) : W t = ∫ τ in (0 : ℝ)..t, P τ := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => h s) (hP.intervalIntegrable _ _), h0, sub_zero]
example := delo (fun t => 5 * t) (fun _ => 5) 2 continuous_const (by norm_num) (fun s => by simpa using (hasDerivAt_id' s).const_mul 5)
/-- Stalna moč; kilovatna ura v džulih.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kwh
besedilo: »Pri stalni moči je to $W = Pt$. Trgovska enota je kilovatna ura: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3{,}6\,\mathrm{MJ}$.« -/
theorem kwh (P t : ℝ) : ∫ _ in (0 : ℝ)..t, P = P * t ∧ (1000 * 3600 : ℝ) = 3.6 * 10 ^ 6 := by
  constructor
  · simp [mul_comm]
  · norm_num
/-- Iz povzetka: 1 kW skozi 1 h.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kwh-povzetek
besedilo: »$1\,\mathrm{kWh} = 3{,}6\,\mathrm{MJ}$« -/
theorem kwh_povzetek : ∫ _ in (0 : ℝ)..3600, (1000 : ℝ) = 3.6 * 10 ^ 6 := by simp; norm_num

/-- Števec odda c impulzov na kilovatno uro (n = cW).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#stevec-w
besedilo: »$$W = \frac{n}{c}$$« -/
theorem stevec_w (n c W : ℝ) (hc : 0 < c) : n = c * W ↔ W = n / c := by rw [eq_div_iff hc.ne']; constructor <;> intro h <;> linarith
example := stevec_w 25 1000 0.025 (by norm_num)
/-- Moč iz štetja impulzov v času t (v urah, moč v kW).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#stevec-p
besedilo: »$$P = \frac{n}{c\,t}$$« -/
theorem stevec_p (n c W P t : ℝ) (hc : 0 < c) (ht : 0 < t) (h : n = c * W) (hP : W = P * t) : P = n / (c * t) := by rw [h, hP]; field_simp
example := stevec_p 25 1000 0.025 1.5 (1 / 60) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Merilna transformatorja: u = k_U u_m, i = k_I i_m (poljubna signala).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#transformatorja
besedilo: »$$P = k_U k_I P_m$$« -/
theorem transformatorja (um im : ℝ → ℝ) (kU kI T : ℝ) : Moc (fun t => kU * um t) (fun t => kI * im t) T = kU * kI * Moc um im T := moc_mul kU kI um im T

/-! ## Primer 1 -/

/-- Obrazci: moč iz odklona, S = UI, Q iz S² = P² + Q² (za Q ≥ 0).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-obrazci
besedilo: »$P = k_W\,\alpha$, $\quad k_W = \dfrac{U_n I_n}{N_d}$, $\quad S = UI$, $\quad Q = \sqrt{S^2 - P^2}$« -/
theorem primer1_obrazci (Un In Nd α k P S Q : ℝ) (hN : 0 < Nd) (hk : k * Nd = Un * In) (hP : P = k * α) (hQ : 0 ≤ Q) (h : S ^ 2 = P ^ 2 + Q ^ 2) : k = Un * In / Nd ∧ P = Un * In / Nd * α ∧ Q = √(S ^ 2 - P ^ 2) := by
  have e := (konstanta Un In Nd k hN).1 hk
  exact ⟨e, by rw [hP, e], by rw [h, add_sub_cancel_left, Real.sqrt_sq hQ]⟩
example := primer1_obrazci 300 5 150 2 10 _ (√(20 ^ 2 + 3 ^ 2)) 3 (by norm_num) (by norm_num) rfl (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
/-- Konstanta vatmetra.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-konstanta
besedilo: »$k_W = 300 \cdot 5/150 = 10$ vatov na razdelek.« -/
theorem primer1_konstanta (k : ℝ) (h : k * 150 = 300 * 5) : k = 300 * 5 / 150 ∧ k = 10 := by constructor <;> linarith
example := primer1_konstanta 10 (by norm_num)
/-- Delovna moč.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-moc
besedilo: »$P = 10 \cdot 84 = 840$ vatov.« -/
theorem primer1_moc (k P : ℝ) (h : k * 150 = 300 * 5) (hP : P = k * 84) : P = 10 * 84 ∧ P = 840 := by constructor <;> linarith
example := primer1_moc 10 840 (by norm_num) (by norm_num)
/-- Navidezna moč.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-navidezna
besedilo: »$S = 230 \cdot 4{,}60 = 1058$ voltamperov.« -/
theorem primer1_navidezna (U I S : ℝ) (hU : U = 230) (hI : I = 4.60) (hS : S = U * I) : S = 230 * 4.60 ∧ S = 1058 := by rw [hS, hU, hI]; norm_num
example := primer1_navidezna _ _ _ rfl rfl rfl
/-- Faktor moči iz odčitkov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-faktor
besedilo: »$\cos\varphi = 840/1058 \approx 0{,}794$.« -/
theorem primer1_faktor (k φ : ℝ) (h : k * 150 = 300 * 5) (hP : k * 84 = 230 * 4.60 * cos φ) : cos φ = 840 / 1058 ∧ |cos φ - 0.794| < 0.0005 := by
  have e : cos φ = 840 / 1058 := by norm_num at *; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := primer1_faktor 10 (arccos (840 / 1058)) (by norm_num) (by rw [Real.cos_arccos (by norm_num) (by norm_num)]; norm_num)
/-- pomozno -/
theorem jal1 : |√(1058 ^ 2 - 840 ^ 2) - 643| < 0.5 := by
  rw [abs_lt]; constructor
  · linarith [Real.lt_sqrt_of_sq_lt (show (642.6 : ℝ) ^ 2 < 1058 ^ 2 - 840 ^ 2 by norm_num)]
  · linarith [(Real.sqrt_lt' (show (0 : ℝ) < 643.4 by norm_num)).2 (show (1058 : ℝ) ^ 2 - 840 ^ 2 < 643.4 ^ 2 by norm_num)]
/-- Jalova moč.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-jalova
besedilo: »$Q = \sqrt{1058^2 - 840^2} \approx 643$ varov.« -/
theorem primer1_jalova (P S Q : ℝ) (hP : P = 840) (hS : S = 1058) (hQ : 0 ≤ Q) (h : S ^ 2 = P ^ 2 + Q ^ 2) : Q = √(1058 ^ 2 - 840 ^ 2) ∧ |Q - 643| < 0.5 := by
  have e : Q = √(1058 ^ 2 - 840 ^ 2) := by rw [← hP, ← hS, h, add_sub_cancel_left, Real.sqrt_sq hQ]
  exact ⟨e, by rw [e]; exact jal1⟩
example := primer1_jalova _ _ (√(1058 ^ 2 - 840 ^ 2)) rfl rfl (by positivity) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
/-- Mejni pogrešek razreda 0,5.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-pogresek
besedilo: »je $\Delta P = 0{,}005 \cdot 1500 = 7{,}5$ vata, kar je $7{,}5/840 \approx 0{,}0089$« -/
theorem primer1_pogresek (d : ℝ) (h : d = 0.5 / 100 * (300 * 5)) : d = 0.005 * 1500 ∧ d = 7.5 ∧ |d / 840 - 0.0089| < 0.00005 := by rw [h, abs_lt]; norm_num
example := primer1_pogresek _ rfl
/-- Relativni pogrešek raste, ko se odklon manjša.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer1-odgovor
besedilo: »Mejni pogrešek je $7{,}5\,\mathrm{W}$ oziroma $0{,}9\,\%$ izmerjene vrednosti; pri manjšem odklonu bi bil relativno večji.« -/
theorem primer1_odgovor (d P P' : ℝ) (hd : d = 0.005 * 1500) (h : 0 < P') (hP : P' < P) : d = 7.5 ∧ |d / 840 * 100 - 0.9| < 0.05 ∧ d / P < d / P' := by
  have d0 : d = 7.5 := by rw [hd]; norm_num
  rw [d0, abs_lt]; refine ⟨rfl, by norm_num, by gcongr⟩
example := primer1_odgovor _ 840 400 rfl (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Obrazca iz konstante števca (n = cW₁) in definicije moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-obrazca
besedilo: »$P = \dfrac{n}{c\,t}$, $\quad W = Pt$« -/
theorem primer2_obrazca (n c t W₁ P t' W : ℝ) (hc : 0 < c) (ht : 0 < t) (h : n = c * W₁) (hP : W₁ = P * t) (hW : W = ∫ _ in (0 : ℝ)..t', P) : P = n / (c * t) ∧ W = P * t' :=
  ⟨stevec_p n c W₁ P t hc ht h hP, by rw [hW, (kwh P t').1]⟩
example := primer2_obrazca 25 1000 (1 / 60) 0.025 1.5 6 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl
/-- Energija 25 razmikov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-energija
besedilo: »$25/1000 = 0{,}025$ kilovatne ure.« -/
theorem primer2_energija (W : ℝ) (h : 26 - 1 = 1000 * W) : W = 25 / 1000 ∧ W = 0.025 := by constructor <;> norm_num at * <;> linarith
example := primer2_energija 0.025 (by norm_num)
/-- pomozno -/
theorem elektrarna {W P : ℝ} (h : 25 = 1000 * W) (hP : W = P * (60 / 3600)) : P = 1.5 := by norm_num at *; linarith
/-- Pretvorba sekund v ure; brez nje bi bil izid 3600-krat premajhen.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-cas
besedilo: »$60/3600 = 1/60$ ure.« -/
theorem primer2_cas (t : ℝ) (h : t * 3600 = 60) : t = 60 / 3600 ∧ t = 1 / 60 := by constructor <;> linarith
example := primer2_cas (1 / 60) (by norm_num)
/-- Moč v kilovatih.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-moc
besedilo: »$P = 0{,}025 \cdot 60 = 1{,}5$ kilovata.« -/
theorem primer2_moc (W P : ℝ) (h : 25 = 1000 * W) (hP : W = P * (60 / 3600)) : P = 0.025 * 60 ∧ P = 1.5 := by rw [elektrarna h hP]; norm_num
example := primer2_moc 0.025 1.5 (by norm_num) (by norm_num)
/-- Energija v šestih urah.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-sest-ur
besedilo: »$W = 1{,}5 \cdot 6 = 9$ kilovatnih ur, kar je $9 \cdot 3{,}6 = 32{,}4$ megajoula.« -/
theorem primer2_sest_ur (W P E : ℝ) (h : 25 = 1000 * W) (hP : W = P * (60 / 3600)) (hE : E = ∫ _ in (0 : ℝ)..6, P) : E = 1.5 * 6 ∧ E = 9 ∧ E * 3.6 = 32.4 := by
  rw [hE, (kwh P 6).1, elektrarna h hP]; norm_num
example := primer2_sest_ur 0.025 1.5 _ (by norm_num) (by norm_num) rfl
/-- Prihranek izpustov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-prihranek
besedilo: »$9 \cdot 0{,}25 = 2{,}25$ kilograma.« -/
theorem primer2_prihranek (E m : ℝ) (hE : E = 1.5 * 6) (hm : m = E * 0.25) : m = 9 * 0.25 ∧ m = 2.25 := by rw [hm, hE]; norm_num
example := primer2_prihranek _ _ rfl rfl
/-- Relativni pogrešek: za P = K/t je −t P'(t)/P = 1, zato je Δt/t; dejanski odmik pri napaki do 0,3 s ostane pod 0,51 %.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-pogresek
besedilo: »$P$ je obratno sorazmeren s časom, zato je relativni pogrešek enak kot pri času: $0{,}3/60 = 0{,}005$.« -/
theorem primer2_pogresek (K t : ℝ) (hK : 0 < K) (ht : 0 < t) : HasDerivAt (fun t => K / t) (-(K / t) / t) t ∧ (0.3 / 60 : ℝ) = 0.005 ∧ ∀ s, |s - 60| ≤ 0.3 → |K / s - K / 60| / (K / 60) < 0.0051 := by
  refine ⟨?_, by norm_num, fun s hs => ?_⟩
  · have := (hasDerivAt_inv ht.ne').const_mul K
    simp only [← div_eq_mul_inv] at this
    refine this.congr_deriv ?_; field_simp
  · obtain ⟨a, b⟩ := abs_le.1 hs
    have p : 0 < s := by norm_num at a; linarith
    have e : |K / s - K / 60| / (K / 60) = |60 - s| / s := by
      rw [show K / s - K / 60 = K / 60 * ((60 - s) / s) by field_simp, abs_mul, abs_of_pos (show 0 < K / 60 by positivity), abs_div, abs_of_pos p]; field_simp
    rw [e, div_lt_iff₀ p, abs_lt]; norm_num at *; constructor <;> linarith
example := (primer2_pogresek 2 60 two_pos (by norm_num)).2.2 60.2 (by rw [abs_le]; norm_num)
/-- Odgovor; med n + 1 utripi je n razmikov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer2-odgovor
besedilo: »elektrarna oddaja $1{,}5\,\mathrm{kW}$ (na $0{,}5\,\%$ natančno zaradi merjenja časa), v šestih urah odda $9\,\mathrm{kWh}$ in prihrani $2{,}25\,\mathrm{kg}$ $\mathrm{CO_2}$. Štejemo razmike med utripi, ne utripov: teh je eden več.« -/
theorem primer2_odgovor (W P E m : ℝ) (h : 25 = 1000 * W) (hP : W = P * (60 / 3600)) (hE : E = P * 6) (hm : m = E * 0.25) : P = 1.5 ∧ E = 9 ∧ m = 2.25 ∧ (0.3 / 60 : ℝ) * 100 = 0.5 ∧ (Finset.range 26).card = (Finset.range 25).card + 1 := by
  rw [hm, hE, elektrarna h hP]; norm_num
example := primer2_odgovor 0.025 1.5 _ _ (by norm_num) (by norm_num) rfl rfl

/-! ## Primer 3 -/

/-- Vsota, jalova moč in tok iz odčitkov simetričnega bremena.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-obrazci
besedilo: »$P = P_1 + P_3$, $\quad Q = \sqrt{3}\,(P_3 - P_1)$, $\quad I = \dfrac{P}{\sqrt{3}\,U_L\cos\varphi}$« -/
theorem primer3_obrazci (UL I φ P₁ P₃ P Q : ℝ) (a : Aron UL I φ P₁ P₃) (hc : 0 < cos φ) (hP : P = √3 * UL * I * cos φ) (hQ : Q = √3 * UL * I * sin φ) : P = P₁ + P₃ ∧ Q = √3 * (P₃ - P₁) ∧ I = P / (√3 * UL * cos φ) := by
  have := a.poz_U
  refine ⟨by rw [hP, (aron a).1], by rw [hQ, (aron a).2.2], by rw [hP]; field_simp⟩
example := primer3_obrazci 400 5 0 _ _ _ _ (aron_je _ _ _ (by norm_num) (by norm_num)) (by rw [cos_zero]; norm_num) rfl rfl

/-- Vsako pozitivno moč P₁ + P₃ > 0 da neko simetrično breme.
pomozno -/
theorem aron_obst {UL P₁ P₃ : ℝ} (hU : 0 < UL) (h : 0 < P₁ + P₃) : ∃ I φ, Aron UL I φ P₁ P₃ ∧ 0 < cos φ := by
  set φ := arctan (√3 * (P₃ - P₁) / (P₁ + P₃)) with hφ
  have c := Real.cos_arctan_pos (√3 * (P₃ - P₁) / (P₁ + P₃))
  rw [← hφ] at c
  have t : sin φ / cos φ = √3 * (P₃ - P₁) / (P₁ + P₃) := by rw [← tan_eq_sin_div_cos, hφ, Real.tan_arctan]
  have r3 : 0 < √3 := by positivity
  refine ⟨(P₁ + P₃) / (√3 * UL * cos φ), φ, ⟨hU, by positivity, ?_, ?_⟩, c⟩
  all_goals
    have s : sin φ = √3 * (P₃ - P₁) / (P₁ + P₃) * cos φ := by rw [← t]; field_simp
    first | rw [cos_add] | rw [cos_sub]
    rw [k30.1, k30.2, s]; field_simp; linear_combination 0 * s3.2.2.1

/-- pomozno -/
theorem crpalka {I φ : ℝ} (a : Aron 400 I φ 1200 4800) : √3 * 400 * I * cos φ = 6000 ∧ √3 * 400 * I * sin φ = √3 * 3600 ∧ (√3 * 400 * I) ^ 2 = 74880000 ∧ 8653.2 < √3 * 400 * I ∧ √3 * 400 * I < 8653.4 := by
  obtain ⟨h1, -, h3⟩ := aron a
  have e1 : √3 * 400 * I * cos φ = 6000 := by rw [← h1]; norm_num
  have e2 : √3 * 400 * I * sin φ = √3 * 3600 := by rw [← h3]; norm_num
  have q : (√3 * 400 * I) ^ 2 = 74880000 := by
    have : (√3 * 400 * I) ^ 2 = (√3 * 400 * I * cos φ) ^ 2 + (√3 * 400 * I * sin φ) ^ 2 := by linear_combination -(√3 * 400 * I) ^ 2 * sin_sq_add_cos_sq φ
    rw [this, e1, e2]; linear_combination 3600 ^ 2 * s3.2.2.1
  have p : 0 < √3 * 400 * I := by have := a.poz_I; positivity
  exact ⟨e1, e2, q, lt_of_pow_lt_pow_left₀ 2 p.le (by rw [q]; norm_num), lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [q]; norm_num)⟩

/-- Delovna moč motorja.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-p
besedilo: »Moč: $P = 1{,}20 + 4{,}80 = 6{,}00$ kilovata.« -/
theorem primer3_p (I φ P : ℝ) (a : Aron 400 I φ 1200 4800) (hP : P = √3 * 400 * I * cos φ) : P / 1000 = 1.20 + 4.80 ∧ P / 1000 = 6.00 := by rw [hP, (crpalka a).1]; norm_num
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ √3 * 400 * I * cos φ / 1000 = 6.00 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_p I φ _ a rfl).2⟩
/-- Jalova moč motorja.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-q
besedilo: »$Q = \sqrt{3} \cdot 3{,}60 \approx 6{,}235$ kilovara.« -/
theorem primer3_q (I φ Q : ℝ) (a : Aron 400 I φ 1200 4800) (hQ : Q = √3 * 400 * I * sin φ) : Q / 1000 = √3 * 3.60 ∧ |Q / 1000 - 6.235| < 0.0005 := by
  obtain ⟨x, y, -⟩ := s3
  have e : Q / 1000 = √3 * 3.60 := by rw [hQ, (crpalka a).2.1]; ring
  exact ⟨e, by rw [e, abs_lt]; constructor <;> norm_num at * <;> linarith⟩
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ √3 * 400 * I * sin φ / 1000 = √3 * 3.60 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_q I φ _ a rfl).1⟩
/-- Navidezna moč in faktor moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-s
besedilo: »$S = \sqrt{P^2 + Q^2}$, torej $\sqrt{6{,}00^2 + 6{,}235^2} \approx 8{,}653$ kilovoltampera, zato je $\cos\varphi = 6{,}00/8{,}653 \approx 0{,}693$.« -/
theorem primer3_s (I φ P Q S : ℝ) (a : Aron 400 I φ 1200 4800) (hP : P = √3 * 400 * I * cos φ) (hQ : Q = √3 * 400 * I * sin φ) (hS : S = √3 * 400 * I) :
    S = √(P ^ 2 + Q ^ 2) ∧ |√(6.00 ^ 2 + 6.235 ^ 2) - 8.653| < 0.0005 ∧ |S / 1000 - 8.653| < 0.0005 ∧ |6.00 / 8.653 - (0.693 : ℝ)| < 0.0005 ∧ |cos φ - 0.693| < 0.0005 := by
  obtain ⟨e1, -, -, x, y⟩ := crpalka a
  have p : 0 < √3 * 400 * I := by linarith
  refine ⟨?_, ?_, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [hP, hQ, hS, show (√3 * 400 * I * cos φ) ^ 2 + (√3 * 400 * I * sin φ) ^ 2 = (√3 * 400 * I) ^ 2 by linear_combination (√3 * 400 * I) ^ 2 * sin_sq_add_cos_sq φ, Real.sqrt_sq p.le]
  · rw [abs_lt]; constructor
    · linarith [Real.lt_sqrt_of_sq_lt (show (8.6526 : ℝ) ^ 2 < 6.00 ^ 2 + 6.235 ^ 2 by norm_num)]
    · linarith [(Real.sqrt_lt' (show (0 : ℝ) < 8.6534 by norm_num)).2 (show (6.00 : ℝ) ^ 2 + 6.235 ^ 2 < 8.6534 ^ 2 by norm_num)]
  · rw [hS, abs_lt]; constructor <;> linarith
  · have e : cos φ = 6000 / (√3 * 400 * I) := by rw [eq_div_iff p.ne', ← e1]; ring
    rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> norm_num at * <;> linarith
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ |cos φ - 0.693| < 0.0005 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_s I φ _ _ _ a rfl rfl rfl).2.2.2.2⟩
/-- pomozno -/
theorem crpalka_tok {I φ : ℝ} (a : Aron 400 I φ 1200 4800) : 12.4898 < I ∧ I < 12.4904 := by
  obtain ⟨-, -, q, -⟩ := crpalka a
  have p := a.poz_I
  have e : I ^ 2 = 156 := by
    have : (√3 * 400 * I) ^ 2 = 480000 * I ^ 2 := by linear_combination 160000 * I ^ 2 * s3.2.2.1
    rw [this] at q; linarith
  exact ⟨lt_of_pow_lt_pow_left₀ 2 p.le (by rw [e]; norm_num), lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [e]; norm_num)⟩
/-- Tok motorja.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-tok
besedilo: »$I = 8653/(\sqrt{3} \cdot 400) \approx 12{,}49$ ampera.« -/
theorem primer3_tok (I φ S : ℝ) (a : Aron 400 I φ 1200 4800) (hS : S = √3 * 400 * I) : I = S / (√3 * 400) ∧ |8653 / (√3 * 400) - 12.49| < 0.005 ∧ |I - 12.49| < 0.005 := by
  obtain ⟨x, y, -⟩ := s3
  obtain ⟨i1, i2⟩ := crpalka_tok a
  have p : 0 < √3 * 400 := by positivity
  refine ⟨by rw [hS]; field_simp, ?_, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> norm_num at * <;> linarith
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ |I - 12.49| < 0.005 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_tok I φ _ a rfl).2.2⟩

/-- pomozno -/
theorem tan95 {φ : ℝ} (hc : cos φ = 0.95) (hs : 0 < sin φ) : 0.32868 < tan φ ∧ tan φ < 0.32869 := by
  have q : sin φ ^ 2 = 0.0975 := by have := sin_sq_add_cos_sq φ; rw [hc] at this; norm_num at *; linarith
  have a : 0.312249 < sin φ := lt_of_pow_lt_pow_left₀ 2 hs.le (by rw [q]; norm_num)
  have b : sin φ < 0.31225 := lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [q]; norm_num)
  rw [tan_eq_sin_div_cos, hc, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem k95 : cos (arccos 0.95) = 0.95 ∧ 0 < sin (arccos 0.95) := by
  refine ⟨Real.cos_arccos (by norm_num) (by norm_num), ?_⟩
  rw [Real.sin_arccos]; exact Real.sqrt_pos.2 (by norm_num)
/-- Dovoljena jalova moč Q' = P tan φ' (v kilovarih).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-dovoljena
besedilo: »Pri $\cos\varphi' = 0{,}95$ je $\tan\varphi' \approx 0{,}3287$ in dovoljena jalova moč $6{,}00 \cdot 0{,}3287 \approx 1{,}972$« -/
theorem primer3_dovoljena (φ' P Q' S' : ℝ) (hc : cos φ' = 0.95) (hs : 0 < sin φ') (hP : P = 6.00) (h1 : P = S' * cos φ') (h2 : Q' = S' * sin φ') : |tan φ' - 0.3287| < 0.00005 ∧ Q' = P * tan φ' ∧ |6.00 * 0.3287 - (1.972 : ℝ)| < 0.0005 ∧ |Q' - 1.972| < 0.0005 := by
  obtain ⟨a, b⟩ := tan95 hc hs
  have e : Q' = P * tan φ' := by rw [h2, h1, tan_eq_sin_div_cos]; have : cos φ' ≠ 0 := by rw [hc]; norm_num
                                 field_simp
  refine ⟨by rw [abs_lt]; constructor <;> norm_num at * <;> linarith, e, by rw [abs_lt]; norm_num, ?_⟩
  rw [e, hP, abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer3_dovoljena (arccos 0.95) _ _ (6.00 / 0.95) k95.1 k95.2 rfl (by rw [k95.1]; norm_num) rfl
/-- Jalova moč kondenzatorjev.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-kondenzatorji
besedilo: »$Q_C = 6{,}235 - 1{,}972 = 4{,}263$« -/
theorem primer3_kondenzatorji (φ' QC : ℝ) (hc : cos φ' = 0.95) (hs : 0 < sin φ') (h : √3 * 3.60 = 6.00 * tan φ' + QC) : (6.235 : ℝ) - 1.972 = 4.263 ∧ |QC - 4.263| < 0.0005 := by
  obtain ⟨a, b⟩ := tan95 hc hs
  obtain ⟨x, y, -⟩ := s3
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at * <;> linarith
example := primer3_kondenzatorji (arccos 0.95) (√3 * 3.60 - 6.00 * tan (arccos 0.95)) k95.1 k95.2 (add_sub_cancel _ _).symm
/-- pomozno -/
theorem novi_tok {I' φ' : ℝ} (hc : cos φ' = 0.95) (h : √3 * 400 * I' * cos φ' = 6000) : I' = 6000 / (√3 * 400 * 0.95) ∧ 9.1159 < I' ∧ I' < 9.1162 := by
  obtain ⟨x, y, -⟩ := s3
  have p : 0 < √3 * 400 * 0.95 := by positivity
  have e : I' = 6000 / (√3 * 400 * 0.95) := by rw [eq_div_iff p.ne', ← h, hc]; ring
  refine ⟨e, ?_⟩
  rw [e, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> norm_num at * <;> linarith
/-- Novi tok pri isti delovni moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-novi-tok
besedilo: »$I' = 6000/(\sqrt{3} \cdot 400 \cdot 0{,}95)$, kar je $9{,}12$ ampera.« -/
theorem primer3_novi_tok (I' φ' : ℝ) (hc : cos φ' = 0.95) (h : √3 * 400 * I' * cos φ' = 6000) : I' = 6000 / (√3 * 400 * 0.95) ∧ |I' - 9.12| < 0.005 := by
  obtain ⟨e, a, b⟩ := novi_tok hc h
  exact ⟨e, by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
/-- pomozno -/
theorem novi_je : √3 * 400 * (6000 / (√3 * 400 * 0.95)) * cos (arccos 0.95) = 6000 := by rw [k95.1]; field_simp
example := primer3_novi_tok _ (arccos 0.95) k95.1 novi_je
/-- Delež izgub R I'²/(R I²).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-izgube
besedilo: »Izgube so sorazmerne s kvadratom toka: $(9{,}12/12{,}49)^2 \approx 0{,}533$.« -/
theorem primer3_izgube (I φ I' φ' R : ℝ) (hR : 0 < R) (a : Aron 400 I φ 1200 4800) (hc : cos φ' = 0.95) (h : √3 * 400 * I' * cos φ' = 6000) : (3 * R * I' ^ 2) / (3 * R * I ^ 2) = (I' / I) ^ 2 ∧ |(9.12 / 12.49) ^ 2 - (0.533 : ℝ)| < 0.0005 ∧ |(I' / I) ^ 2 - 0.533| < 0.0005 := by
  obtain ⟨-, a1, b1⟩ := novi_tok hc h
  obtain ⟨a2, b2⟩ := crpalka_tok a
  have p := a.poz_I
  have l1 : 0.7298 < I' / I := by rw [lt_div_iff₀ p]; norm_num at *; linarith
  have l2 : I' / I < 0.7299 := by rw [div_lt_iff₀ p]; norm_num at *; linarith
  refine ⟨by rw [div_pow, mul_div_mul_left _ _ (by positivity)], by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at * <;> nlinarith
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ |(6000 / (√3 * 400 * 0.95) / I) ^ 2 - 0.533| < 0.0005 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_izgube I φ _ (arccos 0.95) 1 one_pos a k95.1 novi_je).2.2⟩
/-- pomozno -/
theorem nova_odcitka {I' φ' P₁' P₃' : ℝ} (a : Aron 400 I' φ' P₁' P₃') (hc : cos φ' = 0.95) (hs : 0 < sin φ') (h : √3 * 400 * I' * cos φ' = 6000) : P₁' + P₃' = 6000 ∧ P₃' - P₁' = 6000 * tan φ' / √3 ∧ 1138.5 < P₃' - P₁' ∧ P₃' - P₁' < 1138.7 := by
  obtain ⟨h1, h2, -⟩ := aron a
  obtain ⟨x, y, z, -⟩ := s3
  obtain ⟨t1, t2⟩ := tan95 hc hs
  have r3 : 0 < √3 := by positivity
  have e : P₃' - P₁' = 6000 * tan φ' / √3 := by
    have : cos φ' ≠ 0 := by rw [hc]; norm_num
    rw [h2, eq_div_iff r3.ne', ← h, tan_eq_sin_div_cos]; field_simp
  refine ⟨by rw [h1, h], e, ?_⟩
  rw [e, lt_div_iff₀ r3, div_lt_iff₀ r3]; constructor <;> norm_num at * <;> linarith
/-- Nova odčitka iz vsote in razlike (kW).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-odcitka
besedilo: »Vsota ostane $6{,}00\,\mathrm{kW}$, razlika postane $1{,}972/\sqrt{3} \approx 1{,}139$ kilovata. Polovična vsota in razlika dasta $(6{,}00 + 1{,}139)/2 \approx 3{,}57$ za $P_3'$ in $(6{,}00 - 1{,}139)/2 \approx 2{,}43$ za $P_1'$ (v kilovatih).« -/
theorem primer3_odcitka (I' φ' P₁' P₃' : ℝ) (a : Aron 400 I' φ' P₁' P₃') (hc : cos φ' = 0.95) (hs : 0 < sin φ') (h : √3 * 400 * I' * cos φ' = 6000) :
    (P₁' + P₃') / 1000 = 6.00 ∧ |1.972 / √3 - 1.139| < 0.0005 ∧ |(P₃' - P₁') / 1000 - 1.139| < 0.0005 ∧ P₃' = ((P₁' + P₃') + (P₃' - P₁')) / 2 ∧ P₁' = ((P₁' + P₃') - (P₃' - P₁')) / 2 ∧
      |(6.00 + 1.139) / 2 - (3.57 : ℝ)| < 0.005 ∧ |(6.00 - 1.139) / 2 - (2.43 : ℝ)| < 0.005 ∧ |P₃' / 1000 - 3.57| < 0.005 ∧ |P₁' / 1000 - 2.43| < 0.005 := by
  obtain ⟨e, -, d1, d2⟩ := nova_odcitka a hc hs h
  obtain ⟨x, y, -⟩ := s3
  refine ⟨by rw [e]; norm_num, ?_, ?_, by ring, by ring, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> norm_num at * <;> linarith
  all_goals rw [abs_lt]; constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem kompenziran : Aron 400 (6000 / (√3 * 400 * 0.95)) (arccos 0.95) (400 * (6000 / (√3 * 400 * 0.95)) * cos (arccos 0.95 + st 30)) (400 * (6000 / (√3 * 400 * 0.95)) * cos (arccos 0.95 - st 30)) := aron_je _ _ _ (by norm_num) (by positivity)
example := primer3_odcitka _ _ _ _ kompenziran k95.1 k95.2 novi_je
/-- Odgovor z zaokroženimi vrednostmi.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer3-odgovor
besedilo: »motor jemlje $6{,}00\,\mathrm{kW}$ in $6{,}24\,\mathrm{kvar}$ pri $\cos\varphi \approx 0{,}69$ in $12{,}5\,\mathrm{A}$. S kondenzatorji za $4{,}26\,\mathrm{kvar}$ tok pade na $9{,}1\,\mathrm{A}$, izgube v kablu na $53\,\%$, vatmetra pa pokažeta $2{,}43\,\mathrm{kW}$ in $3{,}57\,\mathrm{kW}$.« -/
theorem primer3_odgovor (I φ I' φ' P₁' P₃' QC : ℝ) (a : Aron 400 I φ 1200 4800) (a' : Aron 400 I' φ' P₁' P₃') (hc : cos φ' = 0.95) (hs : 0 < sin φ') (h : √3 * 400 * I' * cos φ' = 6000) (hQ : √3 * 3.60 = 6.00 * tan φ' + QC) :
    √3 * 400 * I * cos φ / 1000 = 6.00 ∧ |√3 * 400 * I * sin φ / 1000 - 6.24| < 0.005 ∧ |cos φ - 0.69| < 0.005 ∧ |I - 12.5| < 0.05 ∧ |QC - 4.26| < 0.005 ∧ |I' - 9.1| < 0.05 ∧ |(I' / I) ^ 2 * 100 - 53| < 0.5 ∧ |P₁' / 1000 - 2.43| < 0.005 ∧ |P₃' / 1000 - 3.57| < 0.005 := by
  have q1 := (primer3_p I φ _ a rfl).2
  have q2 : 6.23538 < √3 * 400 * I * sin φ / 1000 ∧ √3 * 400 * I * sin φ / 1000 < 6.23542 := by
    obtain ⟨x, y, -⟩ := s3
    rw [(primer3_q I φ _ a rfl).1]; constructor <;> norm_num at * <;> linarith
  have q3 := abs_lt.1 (primer3_s I φ _ _ _ a rfl rfl rfl).2.2.2.2
  have q4 := crpalka_tok a
  have q5 := abs_lt.1 (primer3_kondenzatorji φ' QC hc hs hQ).2
  have q6 := (novi_tok hc h).2
  have q7 := abs_lt.1 (primer3_izgube I φ I' φ' 1 one_pos a hc h).2.2
  have q8 := (primer3_odcitka I' φ' P₁' P₃' a' hc hs h).2.2.2.2.2.2.2
  refine ⟨q1, ?_, ?_, ?_, ?_, ?_, ?_, q8.2, q8.1⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at q2 q3 q4 q5 q6 q7 ⊢ <;> linarith
example : ∃ I φ, Aron 400 I φ 1200 4800 ∧ |I - 12.5| < 0.05 := by
  obtain ⟨I, φ, a, -⟩ := aron_obst (UL := 400) (P₁ := 1200) (P₃ := 4800) (by norm_num) (by norm_num)
  exact ⟨I, φ, a, (primer3_odgovor I φ _ _ _ _ (√3 * 3.60 - 6.00 * tan (arccos 0.95)) a kompenziran k95.1 k95.2 novi_je (add_sub_cancel _ _).symm).2.2.2.1⟩

/-! ## Primer 4 -/

/-- Obrazca iz časovnih potekov simetričnega bremena.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer4-obrazca
besedilo: »$P_1 = U_L I\cos(\varphi + 30^\circ)$, $\quad P_3 = U_L I\cos(\varphi - 30^\circ)$« -/
theorem primer4_obrazca (Uf UL I ω φ : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) : Moc (fun t => sinus Uf ω 0 t - sinus Uf ω (-st 120) t) (sinus I ω (0 - φ)) (2 * π / ω) = UL * I * cos (φ + st 30) ∧
    Moc (fun t => sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t) (sinus I ω (st 120 - φ)) (2 * π / ω) = UL * I * cos (φ - st 30) := by rw [hL]; exact odcitka Uf I ω φ hω
example := primer4_obrazca 230 _ 5 314 1 (by norm_num) rfl
/-- Kota; pri kotu med 90° in 180° je kosinus negativen.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer4-kota
besedilo: »Kota sta $70^\circ + 30^\circ = 100^\circ$ in $70^\circ - 30^\circ = 40^\circ$. Prvi je večji od $90^\circ$, zato pričakujemo negativen odčitek« -/
theorem primer4_kota : st 70 + st 30 = st 100 ∧ st 70 - st 30 = st 40 ∧ st 90 < st 100 ∧ cos (st 100) < 0 ∧ 0 < cos (st 40) := by
  have := pi_pos
  refine ⟨by unfold st; ring, by unfold st; ring, by unfold st; linarith, cos_neg_of_pi_div_two_lt_of_lt (by unfold st; linarith) (by unfold st; linarith), cos_pos_of_mem_Ioo ⟨by unfold st; linarith, by unfold st; linarith⟩⟩
/-- cos 40° je rešitev enačbe 8c³ − 6c + 1 = 0.
pomozno -/
theorem c40 : 0.76604 < cos (st 40) ∧ cos (st 40) < 0.76605 := by
  have hp := pi_pos
  have e : cos (st 120) = 4 * cos (st 40) ^ 3 - 3 * cos (st 40) := by rw [← cos_three_mul]; congr 1; unfold st; ring
  rw [k120.1] at e
  have a : 1 / 2 < cos (st 40) := by rw [← k60.1]; exact cos_lt_cos_of_nonneg_of_le_pi (by unfold st; positivity) (by unfold st; linarith) (by unfold st; linarith)
  generalize cos (st 40) = c at *
  constructor
  · by_contra q; push Not at q; nlinarith [mul_nonneg (sub_nonneg.2 a.le) (sub_nonneg.2 q), sq_nonneg (c - 0.76604), mul_nonneg (mul_nonneg (sub_nonneg.2 a.le) (sub_nonneg.2 q)) (by linarith : 0 ≤ c)]
  · by_contra q; push Not at q; nlinarith [mul_nonneg (sub_nonneg.2 a.le) (sub_nonneg.2 q), mul_nonneg (mul_nonneg (sub_nonneg.2 a.le) (sub_nonneg.2 q)) (by linarith : 0 ≤ c)]
/-- pomozno -/
theorem c100 : cos (st 100) = 1 - 2 * cos (st 40) ^ 2 := by
  rw [show st 100 = π - 2 * st 40 by unfold st; ring, cos_pi_sub, cos_two_mul]; ring
/-- Odčitka vretena, moč kot vsota in z obrazcem; brez predznaka bi bil izid skoraj 60 % prevelik.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer4-odgovor
besedilo: »$P_1 = 2000\cos 100^\circ$, kar je $-347\,\mathrm{W}$, in $P_3 = 2000\cos 40^\circ$, kar je $1532\,\mathrm{W}$. Moč je $P \approx 1185\,\mathrm{W}$. Preizkus: $\sqrt{3} \cdot 2000 \cdot \cos 70^\circ \approx 1185\,\mathrm{W}$. Kdor negativni predznak spregleda, dobi $1879\,\mathrm{W}$, skoraj $60\,\%$ preveč.« -/
theorem primer4_odgovor (P₁ P₃ : ℝ) (a : Aron 400 5.0 (st 70) P₁ P₃) : P₁ = 2000 * cos (st 100) ∧ |P₁ - (-347)| < 0.5 ∧ P₃ = 2000 * cos (st 40) ∧ |P₃ - 1532| < 0.5 ∧ |P₁ + P₃ - 1185| < 0.5 ∧ √3 * 2000 * cos (st 70) = P₁ + P₃ ∧
    |(|P₁| + P₃) - 1879| < 0.5 ∧ |(|P₁| + P₃) / (P₁ + P₃) - 1.6| < 0.05 ∧ (|P₁| + P₃) / (P₁ + P₃) < 1.6 := by
  obtain ⟨x, y⟩ := c40
  have e1 : P₁ = 2000 * cos (st 100) := by rw [a.prvi, primer4_kota.1]; norm_num
  have e3 : P₃ = 2000 * cos (st 40) := by rw [a.drugi, primer4_kota.2.1]; norm_num
  have s : √3 * 2000 * cos (st 70) = P₁ + P₃ := by rw [(aron a).1, show (5.0 : ℝ) = 5 by norm_num]; ring
  rw [c100] at e1
  have b1 : -347.35 < P₁ := by rw [e1]; norm_num at *; nlinarith
  have b2 : P₁ < -347.25 := by rw [e1]; norm_num at *; nlinarith
  have d1 : 1532.08 < P₃ := by rw [e3]; norm_num at *; linarith
  have d2 : P₃ < 1532.1 := by rw [e3]; norm_num at *; linarith
  have n : |P₁| = -P₁ := abs_of_neg (by linarith)
  have p : 0 < P₁ + P₃ := by linarith
  refine ⟨by rw [e1, c100], ?_, e3, ?_, ?_, s, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [n, abs_lt]; constructor <;> linarith
  · rw [n, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith
  · rw [n, div_lt_iff₀ p]; linarith
example := primer4_odgovor _ _ (aron_je 400 5.0 (st 70) (by norm_num) (by norm_num))
/-- Skupni faktor.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#primer4-faktor
besedilo: »$U_L I = 400 \cdot 5{,}0 = 2000$ voltamperov.« -/
theorem primer4_faktor (UL I : ℝ) (h1 : UL = 400) (h2 : I = 5.0) : UL * I = 400 * 5.0 ∧ UL * I = 2000 := by rw [h1, h2]; norm_num
example := primer4_faktor _ _ rfl rfl

/-! ## Naloga 1: nesimetrično breme -/

/-- Medfazne napetosti 400 V (ω poljubna): vsota je nič, u₁₃ = −u₃₁ ima kot −60°.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-napetosti
besedilo: »je $\underline U_{23} = 400\,\mathrm{V}\angle{-120^\circ}$ in $\underline U_{31} = 400\,\mathrm{V}\angle 120^\circ$, zato je $\underline U_{13} = 400\,\mathrm{V}\angle{-60^\circ}$.« -/
theorem naloga1_napetosti (ω t : ℝ) : sinus 400 ω 0 t + sinus 400 ω (-st 120) t + sinus 400 ω (st 120) t = 0 ∧ -sinus 400 ω (st 120) t = sinus 400 ω (-st 60) t := by
  unfold sinus
  rw [sin_add, sin_add, sin_add, sin_add, cos_neg, sin_neg, cos_neg, sin_neg, k120.1, k120.2, k60.1, k60.2, cos_zero, sin_zero]; constructor <;> ring
/-- Tok grelnika 80 Ω po Ohmovem zakonu.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-grelnik
besedilo: »Tok grelnika je v fazi z $\underline U_{12}$ in ima velikost $400/80 = 5$ amperov. To je tok v L1: $\underline I_1 = 5\,\mathrm{A}\angle 0^\circ$.« -/
theorem naloga1_grelnik (ω : ℝ) (i₁ : ℝ → ℝ) (h : ∀ t, 80 * i₁ t = sinus 400 ω 0 t) : i₁ = sinus (400 / 80) ω 0 ∧ (400 / 80 : ℝ) = 5 := by
  refine ⟨funext fun t => ?_, by norm_num⟩
  have := h t
  unfold sinus at *; linarith
example := naloga1_grelnik 314 (sinus 5 314 0) (fun t => by unfold sinus; ring)
/-- Tok dušilke z reaktanco ωL = 100 Ω zadošča indukcijskemu zakonu L i' = u₂₃: velikost 4 A, kot −210°, torej 90° za napetostjo.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-dusilka
besedilo: »Tok dušilke ima velikost $400/100 = 4$ ampere in zaostaja za $\underline U_{23}$ za $90^\circ$: $\underline I_{23} = 4\,\mathrm{A}\angle{-210^\circ}$.« -/
theorem naloga1_dusilka (ω L : ℝ) (hL : ω * L = 100) : (∀ t, HasDerivAt (sinus (400 / 100) ω (-st 210)) (sinus 400 ω (-st 120) t / L) t) ∧ (400 / 100 : ℝ) = 4 ∧ -st 120 - st 90 = -st 210 := by
  have L0 : L ≠ 0 := by rintro rfl; norm_num at hL
  have k : -st 120 - st 90 = -st 210 := by unfold st; ring
  refine ⟨fun t => ?_, by norm_num, k⟩
  have := (((hasDerivAt_id' t).const_mul ω).add_const (-st 210)).sin.const_mul (√2 * (400 / 100))
  refine this.congr_deriv ?_
  have c : cos (ω * t + -st 210) = sin (ω * t + -st 120) := by
    rw [← k, show ω * t + (-st 120 - st 90) = (ω * t + -st 120) - st 90 by ring, cos_sub, k90.1, k90.2]; ring
  unfold sinus
  rw [c, eq_div_iff L0]; linear_combination (√2 * (400 / 100) * sin (ω * t + -st 120)) * hL
example := naloga1_dusilka 50 2 (by norm_num)
/-- Prvi vatmeter: u₁₃ in tok grelnika.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-prvi
besedilo: »kot med $\underline U_{13}$ in $\underline I_1$ je $60^\circ$, zato je $P_1 = 400 \cdot 5 \cdot 0{,}5 = 1000$ vatov.« -/
theorem naloga1_prvi (ω : ℝ) (hω : ω ≠ 0) : Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω) = 400 * 5 * 0.5 ∧ (400 * 5 * 0.5 : ℝ) = 1000 := by
  rw [moc_sin _ _ _ _ _ hω, sub_zero, cos_neg, k60.1]; norm_num
example := naloga1_prvi 314 (by norm_num)
/-- pomozno -/
theorem drugi_vat (ω : ℝ) (hω : ω ≠ 0) : Moc (sinus 400 ω (-st 120)) (sinus 4 ω (-st 210)) (2 * π / ω) = 0 ∧ Moc (sinus 400 ω (-st 120)) (sinus 5 ω 0) (2 * π / ω) = -1000 := by
  rw [moc_sin _ _ _ _ _ hω, moc_sin _ _ _ _ _ hω, sub_zero, cos_neg, k120.1, show -st 120 - -st 210 = st 90 by unfold st; ring, k90.1]; norm_num
/-- Drugi vatmeter: u₂₃ in tok i₂ = i₂₃ − i₁.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-drugi
besedilo: »Drugi vatmeter meri $\underline U_{23}$ in tok $\underline I_2 = \underline I_{23} - \underline I_1$. Prispevek dušilke je nič (kot $90^\circ$). Prispevek grelnika je $-400 \cdot 5 \cdot \cos 120^\circ = 1000$ vatov.« -/
theorem naloga1_drugi (ω : ℝ) (hω : ω ≠ 0) : Moc (sinus 400 ω (-st 120)) (sinus 4 ω (-st 210)) (2 * π / ω) = 0 ∧ -400 * 5 * cos (st 120) = 1000 ∧ Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω) = 0 + 1000 := by
  obtain ⟨a, b⟩ := drugi_vat ω hω
  refine ⟨a, by rw [k120.1]; norm_num, ?_⟩
  have := (moc_add (2 * π / ω) (sinus_zv 400 ω (-st 120)) (sinus_zv 400 ω 0) (sinus_zv 4 ω (-st 210)) (sinus_zv 5 ω 0).neg).2
  simp only [Pi.neg_apply, ← sub_eq_add_neg] at this
  rw [this, a]
  have c := (obrnjena_veja (sinus 400 ω (-st 120)) (sinus 5 ω 0) (2 * π / ω)).2.1
  have d : Moc (sinus 400 ω (-st 120)) (-sinus 5 ω 0) (2 * π / ω) = -Moc (sinus 400 ω (-st 120)) (sinus 5 ω 0) (2 * π / ω) := c
  rw [d, b]; norm_num
example := naloga1_drugi 314 (by norm_num)
/-- Skupna moč obeh vatmetrov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-skupna
besedilo: »$P = 1000 + 1000 = 2000$ vatov.« -/
theorem naloga1_skupna (ω P : ℝ) (hω : ω ≠ 0) (h : P = Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω) + Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω)) : P = 1000 + 1000 ∧ P = 2000 := by
  rw [h, (naloga1_prvi ω hω).1, (naloga1_drugi ω hω).2.2]; norm_num
example := naloga1_skupna 314 _ (by norm_num) rfl
/-- Moč neposredno na grelniku; dušilka delovne moči ne porabi.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-neposredno
besedilo: »Moč porablja samo grelnik: $400^2/80 = 2000$ vatov. Ujema se.« -/
theorem naloga1_neposredno (ω : ℝ) (hω : ω ≠ 0) : Moc (sinus 400 ω 0) (sinus 5 ω 0) (2 * π / ω) = 400 ^ 2 / 80 ∧ (400 ^ 2 / 80 : ℝ) = 2000 ∧ Moc (sinus 400 ω (-st 120)) (sinus 4 ω (-st 210)) (2 * π / ω) = 0 := by
  refine ⟨?_, by norm_num, (drugi_vat ω hω).1⟩
  rw [moc_sin _ _ _ _ _ hω, sub_self, cos_zero]; norm_num
example := naloga1_neposredno 314 (by norm_num)
/-- Obrazec za simetrično breme da 0, jalova moč dušilke UI sin 90° je 1600 var.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-jalova
besedilo: »Razlika odčitkov je nič, zato bi formula za simetrično breme dala $Q = 0$. Resnična jalova moč dušilke je $400^2/100 = 1600$ varov. Formula tu ne velja, ker breme ni simetrično.« -/
theorem naloga1_jalova (ω P₁ P₂ : ℝ) (hω : ω ≠ 0) (h1 : P₁ = Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω)) (h2 : P₂ = Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω)) :
    √3 * (P₂ - P₁) = 0 ∧ 400 * 4 * sin (-st 120 - -st 210) = 400 ^ 2 / 100 ∧ (400 ^ 2 / 100 : ℝ) = 1600 ∧ (400 ^ 2 / 100 : ℝ) ≠ √3 * (P₂ - P₁) := by
  have z : √3 * (P₂ - P₁) = 0 := by rw [h1, h2, (naloga1_prvi ω hω).1, (naloga1_drugi ω hω).2.2]; norm_num
  rw [z, show -st 120 - -st 210 = st 90 by unfold st; ring, k90.2]; norm_num
example := naloga1_jalova 314 _ _ (by norm_num) rfl rfl
/-- Obrazec za Q pri nesimetričnem bremenu odpove (isti primer).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#nesimetricno
besedilo: »Vsota odčitkov velja vedno, kadar so vodniki trije. Formula $Q = \sqrt{3}(P_3 - P_1)$ pa je izpeljana iz enakih tokov in enakih kotov, zato pri nesimetričnem bremenu odpove« -/
theorem nesimetricno (ω : ℝ) (hω : ω ≠ 0) : Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω) + Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω) = 400 ^ 2 / 80 ∧
    √3 * (Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω) - Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω)) ≠ 400 ^ 2 / 100 := by
  rw [(naloga1_prvi ω hω).1, (naloga1_drugi ω hω).2.2]; norm_num
example := nesimetricno 314 (by norm_num)
/-- Števec: 50 impulzov pri 500 imp/kWh v 178 s.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-stevec
besedilo: »Števec izmeri $50/500 = 0{,}1$ kilovatne ure v $178\,\mathrm{s}$, kar ustreza moči $0{,}1 \cdot 3600/178 \approx 2{,}022$ kilovata. Odstopanje je približno $22\,\mathrm{W}$ oziroma $1{,}1\,\%$.« -/
theorem naloga1_stevec (W P : ℝ) (h : 50 = 500 * W) (hP : W = P * (178 / 3600)) : W = 50 / 500 ∧ W = 0.1 ∧ P = 0.1 * 3600 / 178 ∧ |P - 2.022| < 0.0005 ∧ |P * 1000 - 2000 - 22| < 0.5 ∧ |(P * 1000 - 2000) / 2000 * 100 - 1.1| < 0.05 := by
  have w : W = 0.1 := by norm_num at *; linarith
  have p : P = 0.1 * 3600 / 178 := by rw [w] at hP; norm_num at *; linarith
  refine ⟨by rw [w]; norm_num, w, p, ?_, ?_, ?_⟩ <;> rw [p, abs_lt] <;> norm_num
example := naloga1_stevec 0.1 (0.1 * 3600 / 178) (by norm_num) (by norm_num)
/-- Prava moč z mejnima pogreškoma po 8 W; proti zgornji meji je pogrešek števca 0,3 %, pod dopustnim 1 %.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-meja
besedilo: »Prava moč je zaradi vatmetrov znana le na $\pm 16\,\mathrm{W}$, torej je med $1984\,\mathrm{W}$ in $2016\,\mathrm{W}$. Glede na $2016\,\mathrm{W}$ je pogrešek števca samo okoli $0{,}3\,\%$.« -/
theorem naloga1_meja (p₁ p₂ : ℝ) (h1 : |p₁ - 1000| ≤ 8) (h2 : |p₂ - 1000| ≤ 8) : 1984 ≤ p₁ + p₂ ∧ p₁ + p₂ ≤ 2016 ∧ |(0.1 * 3600 / 178 * 1000 - 2016) / 2016 * 100 - (0.3 : ℝ)| < 0.05 ∧ (0.1 * 3600 / 178 * 1000 - 2016) / 2016 * 100 < (1 : ℝ) := by
  rw [abs_le] at h1 h2
  refine ⟨by linarith, by linarith, by rw [abs_lt]; norm_num, by norm_num⟩
example := naloga1_meja 1008 1008 (by norm_num) (by norm_num)
/-- Odgovor: odstopanje presega 1 %, a obstaja z meritvijo skladna prava moč, pri kateri števec ustreza.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga1-odgovor
besedilo: »vatmetra kažeta po $1000\,\mathrm{W}$, skupna moč je $2000\,\mathrm{W}$, jalova moč pa $1600\,\mathrm{var}$ in ne nič. Neustreznosti števca s to meritvijo ne moreš dokazati, čeprav izmerjeno odstopanje presega $1\,\%$« -/
theorem naloga1_odgovor (ω P : ℝ) (hω : ω ≠ 0) (hP : P = 0.1 * 3600 / 178 * 1000) : Moc (sinus 400 ω (-st 60)) (sinus 5 ω 0) (2 * π / ω) = 1000 ∧ Moc (sinus 400 ω (-st 120)) (fun t => sinus 4 ω (-st 210) t - sinus 5 ω 0 t) (2 * π / ω) = 1000 ∧
    400 * 4 * sin (-st 120 - -st 210) = 1600 ∧ 1 < (P - 2000) / 2000 * 100 ∧ ∃ p₁ p₂ : ℝ, |p₁ - 1000| ≤ 8 ∧ |p₂ - 1000| ≤ 8 ∧ |(P - (p₁ + p₂)) / (p₁ + p₂) * 100| ≤ 1 := by
  rw [(naloga1_prvi ω hω).1, (naloga1_drugi ω hω).2.2, show -st 120 - -st 210 = st 90 by unfold st; ring, k90.2, hP]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, 1008, 1008, by norm_num, by norm_num, by rw [abs_le]; norm_num⟩
example := naloga1_odgovor 314 _ (by norm_num) rfl

/-! ## Naloga 2 -/

/-- Dokaz za tri vodnike v trenutnih vrednostih.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-dokaz
besedilo: »$p = v_1 i_1 + v_2 i_2 + v_3 i_3$. Ker je $i_2 = -i_1 - i_3$, dobimo $p = (v_1 - v_2)i_1 + (v_3 - v_2)i_3$.« -/
theorem naloga2_dokaz (v₁ v₂ v₃ i₁ i₂ i₃ p : ℝ) (hp : p = v₁ * i₁ + v₂ * i₂ + v₃ * i₃) (h : i₁ + i₂ + i₃ = 0) : i₂ = -i₁ - i₃ ∧ p = (v₁ - v₂) * i₁ + (v₃ - v₂) * i₃ := ⟨by linarith, by rw [hp]; linear_combination v₂ * h⟩
example := naloga2_dokaz 1 2 3 4 (-9) 5 _ rfl (by norm_num)
/-- Povprečje čez periodo, za vsako obliko signalov z integrabilnima členoma.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-povprecje
besedilo: »Povprečimo čez periodo. Prvi člen da odčitek vatmetra v L1, drugi odčitek vatmetra v L3.« -/
theorem naloga2_povprecje (v₁ v₂ v₃ i₁ i₃ p : ℝ → ℝ) (T : ℝ) (hp : ∀ t, p t = (v₁ t - v₂ t) * i₁ t + (v₃ t - v₂ t) * i₃ t) (h1 : IntervalIntegrable (fun t => (v₁ t - v₂ t) * i₁ t) volume 0 T) (h3 : IntervalIntegrable (fun t => (v₃ t - v₂ t) * i₃ t) volume 0 T) :
    1 / T * ∫ t in (0 : ℝ)..T, p t = Moc (fun t => v₁ t - v₂ t) i₁ T + Moc (fun t => v₃ t - v₂ t) i₃ T := by
  rw [show p = fun t => (v₁ t - v₂ t) * i₁ t + (v₃ t - v₂ t) * i₃ t from funext hp, intervalIntegral.integral_add h1 h3, mul_add]; rfl
example := naloga2_povprecje (fun _ => 3) (fun _ => 1) (fun _ => 2) (fun _ => 1) (fun _ => 1) (fun _ => 3) 1 (fun _ => by norm_num) (by simp) (by simp)
/-- Prvi odčitek iz kota φ + 30° med u₁₂ in i₁.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-prvi
besedilo: »Pri simetričnem bremenu $\underline U_{12}$ prehiteva $\underline U_1$ za $30^\circ$, tok $\underline I_1$ pa zaostaja za $\varphi$. Kot med njima je $\varphi + 30^\circ$, zato je $P_1 = U_L I\cos(\varphi + 30^\circ)$.« -/
theorem naloga2_prvi (Uf UL I ω φ : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) : (∀ t, sinus Uf ω 0 t - sinus Uf ω (-st 120) t = sinus UL ω (0 + st 30) t) ∧ (0 + st 30) - (0 - φ) = φ + st 30 ∧ Moc (sinus UL ω (0 + st 30)) (sinus I ω (0 - φ)) (2 * π / ω) = UL * I * cos (φ + st 30) := by
  rw [moc_sin _ _ _ _ _ hω, hL]; exact ⟨(aron_kota Uf ω φ).1, by ring, by congr 2; ring⟩
example := naloga2_prvi 230 _ 5 314 1 (by norm_num) rfl
/-- Drugi odčitek.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-drugi
besedilo: »Podobno $\underline U_{32}$ zaostaja za $\underline U_3$ za $30^\circ$, zato je $P_3 = U_L I\cos(\varphi - 30^\circ)$.« -/
theorem naloga2_drugi (Uf UL I ω φ : ℝ) (hω : ω ≠ 0) (hL : UL = √3 * Uf) : (∀ t, sinus Uf ω (st 120) t - sinus Uf ω (-st 120) t = sinus UL ω (st 120 - st 30) t) ∧ Moc (sinus UL ω (st 120 - st 30)) (sinus I ω (st 120 - φ)) (2 * π / ω) = UL * I * cos (φ - st 30) := by
  rw [moc_sin _ _ _ _ _ hω, hL]; exact ⟨(aron_kota Uf ω φ).2.1, by congr 2; ring⟩
example := naloga2_drugi 230 _ 5 314 1 (by norm_num) rfl
/-- Vsota in razlika odčitkov.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-vsota
besedilo: »Adicijska izreka dasta vsoto $P_3 + P_1 = \sqrt{3}\,U_L I\cos\varphi$. Razlika vsebuje faktor $2\sin 30^\circ = 1$, zato je $P_3 - P_1 = U_L I\sin\varphi$.« -/
theorem naloga2_vsota (UL I φ P₁ P₃ : ℝ) (a : Aron UL I φ P₁ P₃) : P₃ + P₁ = √3 * UL * I * cos φ ∧ cos (φ - st 30) - cos (φ + st 30) = 2 * sin (st 30) * sin φ ∧ 2 * sin (st 30) = 1 ∧ P₃ - P₁ = UL * I * sin φ := by
  refine ⟨by rw [add_comm]; exact (aron a).1, by rw [cos_add, cos_sub]; ring, by rw [k30.2]; norm_num, (aron a).2.1⟩
example := naloga2_vsota 400 5 1 _ _ (aron_je _ _ _ (by norm_num) (by norm_num))
/-- Tangens faznega kota (cos φ ≠ 0, sicer sta vsota in imenovalec nič).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga2-tangens
besedilo: »$\tan\varphi = \sqrt{3}\,\dfrac{P_3 - P_1}{P_3 + P_1}$.« -/
theorem naloga2_tangens (UL I φ P₁ P₃ : ℝ) (a : Aron UL I φ P₁ P₃) (hc : cos φ ≠ 0) : P₃ + P₁ ≠ 0 ∧ tan φ = √3 * ((P₃ - P₁) / (P₃ + P₁)) := by
  have := a.poz_U; have := a.poz_I
  have r : √3 ≠ 0 := by positivity
  rw [(naloga2_vsota _ _ _ _ _ a).1, (aron a).2.1, tan_eq_sin_div_cos]
  exact ⟨by positivity, by field_simp⟩
example := naloga2_tangens 400 5 0 _ _ (aron_je _ _ _ (by norm_num) (by norm_num)) (by rw [cos_zero]; norm_num)

/-! ## Naloga 3: kotni pogrešek -/

/-- Sekundarni tok prehiteva pravega za δ: vatmeter vidi φ − δ.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-kot
besedilo: »Vatmeter vidi kot $\varphi - \delta$ namesto $\varphi$, zato je izmerjena moč $P' = UI\cos(\varphi - \delta)$.« -/
theorem naloga3_kot (U I ω φ δ : ℝ) (hω : ω ≠ 0) : Moc (sinus U ω 0) (sinus I ω (-φ + δ)) (2 * π / ω) = U * I * cos (φ - δ) := by rw [moc_sin _ _ _ _ _ hω]; congr 2; ring
example := naloga3_kot 230 160 314 1 0.01 (by norm_num)
/-- Razmerje izmerjene in prave moči.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-razmerje
besedilo: »Kosinus razlike je $\cos\varphi\cos\delta + \sin\varphi\sin\delta$. Delimo s $\cos\varphi$: $\dfrac{P'}{P} = \cos\delta + \tan\varphi\sin\delta$.« -/
theorem naloga3_razmerje (U I φ δ P P' : ℝ) (hU : 0 < U) (hI : 0 < I) (hc : cos φ ≠ 0) (hP : P = U * I * cos φ) (hP' : P' = U * I * cos (φ - δ)) : cos (φ - δ) = cos φ * cos δ + sin φ * sin δ ∧ P' / P = cos δ + tan φ * sin δ := by
  refine ⟨cos_sub φ δ, ?_⟩
  rw [hP, hP', cos_sub, tan_eq_sin_div_cos]; field_simp
example := naloga3_razmerje 230 160 0 0.01 _ _ (by norm_num) (by norm_num) (by rw [cos_zero]; norm_num) rfl rfl
/-- Relativni pogrešek e(δ) = cos δ + tan φ sin δ − 1 ima pri δ = 0 vrednost nič in odvod tan φ, zato je e ≈ δ tan φ; odmik približka je največ δ²/2 + |tan φ| |δ|³/4.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-priblizek
besedilo: »Za majhen $\delta$ v radianih je $\cos\delta \approx 1$ in $\sin\delta \approx \delta$. Relativni pogrešek je $e \approx \delta\tan\varphi$.« -/
theorem naloga3_priblizek (φ : ℝ) : HasDerivAt (fun δ => cos δ + tan φ * sin δ - 1) (tan φ) 0 ∧ (cos 0 + tan φ * sin 0 - 1 = 0) ∧ ∀ δ, 0 ≤ δ → δ ≤ 1 → |(cos δ + tan φ * sin δ - 1) - δ * tan φ| ≤ δ ^ 2 / 2 + |tan φ| * (δ ^ 3 / 4) := by
  refine ⟨?_, by simp, fun δ h0 h1 => ?_⟩
  · have := ((Real.hasDerivAt_cos 0).add ((Real.hasDerivAt_sin 0).const_mul (tan φ))).sub_const 1
    exact this.congr_deriv (by simp)
  · have a : |cos δ - 1| ≤ δ ^ 2 / 2 := by rw [abs_le]; exact ⟨by linarith [Real.one_sub_sq_div_two_le_cos (x := δ)], by have := cos_le_one δ; have := sq_nonneg δ; linarith⟩
    have b : |sin δ - δ| ≤ δ ^ 3 / 4 := by
      rcases h0.eq_or_lt with rfl | h
      · simp
      · rw [abs_le]; have k : 0 ≤ δ ^ 3 := by positivity
        exact ⟨by linarith [Real.sin_gt_sub_cube h], by linarith [Real.sin_lt h]⟩
    rw [show (cos δ + tan φ * sin δ - 1) - δ * tan φ = (cos δ - 1) + tan φ * (sin δ - δ) by ring]
    refine (abs_add_le _ _).trans (add_le_add a ?_)
    rw [abs_mul]; gcongr
example := (naloga3_priblizek 1).2.2 0.01 (by norm_num) (by norm_num)

/-- pomozno -/
theorem delta : 0.0087266 < st 0.50 ∧ st 0.50 < 0.0087267 := by
  have a := pi_gt_d6; have b := pi_lt_d6
  unfold st; constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem sc : 0.99996 < cos (st 0.50) ∧ cos (st 0.50) < 0.999963 ∧ 0.0087264 < sin (st 0.50) ∧ sin (st 0.50) < 0.0087267 := by
  obtain ⟨a, b⟩ := delta
  have p : 0 < st 0.50 := by linarith
  have s1 := Real.sin_lt p
  have s2 := Real.sin_gt_sub_cube p
  have c1 := Real.one_sub_sq_div_two_le_cos (x := st 0.50)
  have h : st 0.50 ^ 2 < 0.0087267 ^ 2 := by gcongr
  have h3 : st 0.50 ^ 3 < 0.0087267 ^ 3 := by gcongr
  have s3 : 0.0087264 < sin (st 0.50) := by norm_num at *; linarith
  have q := Real.cos_sq' (st 0.50)
  have r : 0.0087264 ^ 2 < sin (st 0.50) ^ 2 := by gcongr
  refine ⟨by norm_num at *; linarith, ?_, s3, by linarith⟩
  by_contra t; push Not at t
  have : (0.999963 : ℝ) ^ 2 ≤ cos (st 0.50) ^ 2 := by gcongr
  rw [q] at this
  norm_num at *; linarith
/-- pomozno -/
theorem c595 : 0.507534 < cos (st 59.5) ∧ cos (st 59.5) < 0.5075395 := by
  obtain ⟨a, b, c, d⟩ := sc
  obtain ⟨x, y, -⟩ := s3
  have e : cos (st 59.5) = 1 / 2 * cos (st 0.50) + √3 / 2 * sin (st 0.50) := by rw [← k60.1, ← k60.2, ← cos_sub, ← (st_add 60 0.50).2.1]; norm_num
  rw [e]; constructor <;> norm_num at * <;> nlinarith
/-- Prestava in primarni tok.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-prestava
besedilo: »Prestava je $k_I = 200/5 = 40$, pravi tok $40 \cdot 4{,}00 = 160$ amperov.« -/
theorem naloga3_prestava (kI I : ℝ) (h : kI = 200 / 5) (hI : I = kI * 4.00) : kI = 40 ∧ I = 40 * 4.00 ∧ I = 160 := by rw [hI, h]; norm_num
example := naloga3_prestava _ _ rfl rfl
/-- Prava moč pri faktorju moči 0,50.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-prava
besedilo: »$P = 230 \cdot 160 \cdot 0{,}50 = 18400$ vatov.« -/
theorem naloga3_prava (φ ω : ℝ) (hω : ω ≠ 0) (hc : cos φ = 0.50) : Moc (sinus 230 ω 0) (sinus 160 ω (-φ)) (2 * π / ω) = 230 * 160 * 0.50 ∧ (230 * 160 * 0.50 : ℝ) = 18400 := by
  rw [moc_sin _ _ _ _ _ hω, show 0 - -φ = φ by ring, hc]; norm_num
example := naloga3_prava (st 60) 314 (by norm_num) (by rw [k60.1]; norm_num)
/-- Pravi kot s kosinusom 0,50 med 0° in 90° je 60°, izmerjeni 59,5°; izmerjena moč.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-izmerjena
besedilo: »Pravi kot je $60^\circ$, izmerjeni $59{,}5^\circ$. Izmerjena moč: $P' = 36800\cos 59{,}5^\circ$, kar je $18677$ vatov.« -/
theorem naloga3_izmerjena (φ ω P' : ℝ) (hω : ω ≠ 0) (h0 : 0 ≤ φ) (h1 : φ ≤ st 90) (hc : cos φ = 0.50) (h : P' = Moc (sinus 230 ω 0) (sinus 160 ω (-φ + st 0.50)) (2 * π / ω)) : φ = st 60 ∧ φ - st 0.50 = st 59.5 ∧ P' = 36800 * cos (st 59.5) ∧ |P' - 18677| < 0.5 := by
  have p := pi_pos
  have e : φ = st 60 := by
    refine Real.injOn_cos ⟨h0, by unfold st at h1; linarith⟩ ⟨by unfold st; positivity, by unfold st; linarith⟩ ?_
    rw [hc, k60.1]; norm_num
  have e' : φ - st 0.50 = st 59.5 := by rw [e]; unfold st; ring
  have m : P' = 36800 * cos (st 59.5) := by rw [h, naloga3_kot _ _ _ _ _ hω, e']; norm_num
  obtain ⟨a, b⟩ := c595
  refine ⟨e, e', m, ?_⟩
  rw [m, abs_lt]; constructor <;> norm_num at * <;> linarith
example := naloga3_izmerjena (st 60) 314 _ (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos]) (by rw [k60.1]; norm_num) rfl
/-- Relativni pogrešek in približek δ tan φ (tan 60° = √3).
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-pogresek
besedilo: »Vatmeter kaže $18677 - 18400 = 277$ vatov preveč, relativno $277/18400 \approx 0{,}0151$. Približek da enako: $\delta = 0{,}008727$ in $0{,}008727 \cdot \sqrt{3} \approx 0{,}0151$.« -/
theorem naloga3_pogresek (P' : ℝ) (h : P' = 36800 * cos (st 59.5)) : (18677 : ℝ) - 18400 = 277 ∧ |277 / 18400 - (0.0151 : ℝ)| < 0.00005 ∧ |(P' - 18400) / 18400 - 0.0151| < 0.00005 ∧ |st 0.50 - 0.008727| < 0.0000005 ∧ tan (st 60) = √3 ∧ |st 0.50 * tan (st 60) - 0.0151| < 0.00005 := by
  obtain ⟨a, b⟩ := c595
  obtain ⟨c, d⟩ := delta
  obtain ⟨x, y, -⟩ := s3
  have t : tan (st 60) = √3 := by rw [tan_eq_sin_div_cos, k60.1, k60.2]; field_simp
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, ?_, ?_, t, ?_⟩
  · rw [h, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [t, abs_lt]; constructor <;> norm_num at * <;> nlinarith
example := naloga3_pogresek _ rfl
/-- pomozno -/
theorem tan10 {φ : ℝ} (hc : cos φ = 0.10) (hs : 0 < sin φ) : 9.9498 < tan φ ∧ tan φ < 9.95 := by
  have q : sin φ ^ 2 = 0.99 := by have := sin_sq_add_cos_sq φ; rw [hc] at this; norm_num at *; linarith
  have a : 0.99498 < sin φ := lt_of_pow_lt_pow_left₀ 2 hs.le (by rw [q]; norm_num)
  have b : sin φ < 0.995 := lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [q]; norm_num)
  rw [tan_eq_sin_div_cos, hc, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; constructor <;> norm_num at * <;> linarith
/-- Pogreška pri faktorjih moči 0,10 in 0,95.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-drugi-faktorji
besedilo: »(c) Pri faktorju moči $0{,}10$ je $\tan\varphi \approx 9{,}95$ in pogrešek $0{,}008727 \cdot 9{,}95 \approx 0{,}0868$. Pri $0{,}95$ je $\tan\varphi \approx 0{,}3287$ in pogrešek $0{,}008727 \cdot 0{,}3287 \approx 0{,}0029$.« -/
theorem naloga3_drugi_faktorji (φ φ' : ℝ) (hc : cos φ = 0.10) (hs : 0 < sin φ) (hc' : cos φ' = 0.95) (hs' : 0 < sin φ') : |tan φ - 9.95| < 0.005 ∧ |st 0.50 * tan φ - 0.0868| < 0.00005 ∧ |tan φ' - 0.3287| < 0.00005 ∧ |st 0.50 * tan φ' - 0.0029| < 0.00005 ∧
    |0.008727 * 9.95 - (0.0868 : ℝ)| < 0.00005 ∧ |0.008727 * 0.3287 - (0.0029 : ℝ)| < 0.00005 := by
  obtain ⟨a, b⟩ := tan10 hc hs
  obtain ⟨a', b'⟩ := tan95 hc' hs'
  obtain ⟨c, d⟩ := delta
  refine ⟨?_, ?_, ?_, ?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> nlinarith
/-- pomozno -/
theorem k10 : cos (arccos 0.10) = 0.10 ∧ 0 < sin (arccos 0.10) := by
  refine ⟨Real.cos_arccos (by norm_num) (by norm_num), ?_⟩
  rw [Real.sin_arccos]; exact Real.sqrt_pos.2 (by norm_num)
example := naloga3_drugi_faktorji _ _ k10.1 k10.2 k95.1 k95.2
/-- Odgovor: natančni relativni pogreški cos δ + tan φ sin δ − 1 v odstotkih.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#naloga3-odgovor
besedilo: »izmerjena moč je $18{,}68\,\mathrm{kW}$ namesto $18{,}40\,\mathrm{kW}$ ($+1{,}5\,\%$). Pri faktorju moči $0{,}10$ bi isti transformator dal $+8{,}7\,\%$, pri $0{,}95$ le $+0{,}3\,\%$« -/
theorem naloga3_odgovor (φ φ' P' : ℝ) (h : P' = 36800 * cos (st 59.5)) (hc : cos φ = 0.10) (hs : 0 < sin φ) (hc' : cos φ' = 0.95) (hs' : 0 < sin φ') : |P' / 1000 - 18.68| < 0.005 ∧ |(P' - 18400) / 18400 * 100 - 1.5| < 0.05 ∧
    |(cos (st 0.50) + tan φ * sin (st 0.50) - 1) * 100 - 8.7| < 0.05 ∧ |(cos (st 0.50) + tan φ' * sin (st 0.50) - 1) * 100 - 0.3| < 0.05 := by
  obtain ⟨a, b⟩ := tan10 hc hs
  obtain ⟨a', b'⟩ := tan95 hc' hs'
  obtain ⟨c1, c2, s1, s2⟩ := sc
  obtain ⟨x, y⟩ := c595
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [h, abs_lt]; constructor <;> norm_num at * <;> linarith
  · rw [abs_lt]; constructor <;> norm_num at * <;> nlinarith
  · rw [abs_lt]; constructor <;> norm_num at * <;> nlinarith
example := naloga3_odgovor _ _ _ rfl k10.1 k10.2 k95.1 k95.2

/-! ## Uporaba in Preveri se -/

/-- Lastna poraba napetostne veje 1 MΩ pri 230 V proti 0,5 W.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#pripravljenost
besedilo: »napetostna veja z upornostjo $1\,\mathrm{M\Omega}$ pri $230\,\mathrm{V}$ porabi $0{,}053\,\mathrm{W}$, kar je že desetina merjene vrednosti« -/
theorem pripravljenost (P : ℝ) (h : P = 230 ^ 2 / 10 ^ 6) : |P - 0.053| < 0.0005 ∧ 0.1 < P / 0.5 := by rw [h, abs_lt]; norm_num
example := pripravljenost _ rfl

/-- Sinusno utripajoča moč z največjo vrednostjo 1000 W in najmanjšo −200 W: povprečje 400 W, amplituda (navidezna moč) 600 VA.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kviz-povprecje
besedilo: »Sinusna krivulja niha simetrično okoli povprečja: $P = \dfrac{1000 + (-200)}{2} = 400\,\mathrm{W}$.« -/
theorem kviz_povprecje (U I ω φ : ℝ) (hω : ω ≠ 0) (h1 : U * I * cos φ + U * I = 1000) (h2 : U * I * cos φ - U * I = -200) : Moc (sinus U ω 0) (sinus I ω (-φ)) (2 * π / ω) = (1000 + (-200)) / 2 ∧ (1000 + (-200) : ℝ) / 2 = 400 := by
  rw [moc_sin _ _ _ _ _ hω, show 0 - -φ = φ by ring]; constructor <;> linarith
/-- pomozno – podatki za primer izpolnljivosti, razlage lekcije ne povzema -/
theorem kviz_je : (600 : ℝ) * 1 * cos (arccos (2 / 3)) + 600 * 1 = 1000 ∧ (600 : ℝ) * 1 * cos (arccos (2 / 3)) - 600 * 1 = -200 := by rw [Real.cos_arccos (by norm_num) (by norm_num)]; norm_num
example := kviz_povprecje 600 1 314 _ (by norm_num) kviz_je.1 kviz_je.2
/-- Amplituda 600 je navidezna moč, ne delovna.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kviz-amplituda
besedilo: »To je amplituda nihanja, torej navidezna moč $UI$ (v $\mathrm{VA}$).« -/
theorem kviz_amplituda (U I φ : ℝ) (h1 : U * I * cos φ + U * I = 1000) (h2 : U * I * cos φ - U * I = -200) : U * I = 600 ∧ (∀ x, |U * I * cos φ - U * I * cos x - U * I * cos φ| ≤ 600) ∧ U * I * cos φ ≠ 600 := by
  have e : U * I = 600 := by linarith
  refine ⟨e, fun x => ?_, by linarith [h1, e] |> fun (q : U * I * cos φ = 400) => by rw [q]; norm_num⟩
  rw [show U * I * cos φ - U * I * cos x - U * I * cos φ = -(U * I * cos x) by ring, abs_neg, e, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 600)]
  linarith [abs_cos_le_one x]
example := kviz_amplituda 600 1 _ kviz_je.1 kviz_je.2

/-- Kompenzacija: pri nespremenjeni delovni moči in manjši jalovi se vsota ohrani, razlika (Q/√3) pa zmanjša.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kviz-kompenzacija
besedilo: »$P_1 + P_3 = P$ se ne spremeni, $P_3 - P_1 = Q/\sqrt{3}$ pa se zmanjša.« -/
theorem kviz_kompenzacija (UL I φ P₁ P₃ I' φ' P₁' P₃' P Q Q' : ℝ) (a : Aron UL I φ P₁ P₃) (a' : Aron UL I' φ' P₁' P₃') (hP : P = √3 * UL * I * cos φ) (hP' : P = √3 * UL * I' * cos φ') (hQ : Q = √3 * UL * I * sin φ) (hQ' : Q' = √3 * UL * I' * sin φ') (h : Q' < Q) :
    P₁ + P₃ = P ∧ P₁' + P₃' = P ∧ P₃ - P₁ = Q / √3 ∧ P₃' - P₁' = Q' / √3 ∧ P₃' - P₁' < P₃ - P₁ := by
  have r : 0 < √3 := by positivity
  have e : P₃ - P₁ = Q / √3 := by rw [eq_div_iff r.ne', hQ, ← (aron a).2.2]; ring
  have e' : P₃' - P₁' = Q' / √3 := by rw [eq_div_iff r.ne', hQ', ← (aron a').2.2]; ring
  exact ⟨by rw [hP, (aron a).1], by rw [hP', (aron a').1], e, e', by rw [e, e']; gcongr⟩
example := kviz_kompenzacija 400 2 (st 60) _ _ 1 0 _ _ _ _ _ (aron_je _ _ _ (by norm_num) (by norm_num)) (aron_je _ _ _ (by norm_num) (by norm_num)) rfl (by rw [k60.1, cos_zero]; ring) rfl rfl (by rw [k60.2, sin_zero]; have := s3.1; nlinarith [s3.2.2.1])

/-- Grelnik: 40 impulzov pri 800 imp/kWh v 90 s.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kviz-grelnik
besedilo: »$P = W/t = 0{,}05/0{,}025 = 2\,\mathrm{kW}$« -/
theorem kviz_grelnik (W t P : ℝ) (h : 40 = 800 * W) (ht : t * 3600 = 90) (hP : W = P * t) : P = W / t ∧ W / t = 0.05 / 0.025 ∧ P = 2 := by
  have w : W = 0.05 := by norm_num at *; linarith
  have s : t = 0.025 := by norm_num at *; linarith
  have p : P = 2 := by rw [w, s] at hP; norm_num at *; linarith
  rw [p, w, s]; norm_num
example := kviz_grelnik 0.05 0.025 2 (by norm_num) (by norm_num) (by norm_num)
/-- Množenje namesto deljenja s časom: 0,00125 namesto 2.
trditev: UNI-ULFE-MERITVE/merjenje-moci-in-energije#kviz-pretvorba
besedilo: »Pretvorba $0{,}00125 \cdot 1000 = 1{,}25$ je pravilna, napaka je nastala prej.« -/
theorem kviz_pretvorba (W t : ℝ) (h : 40 = 800 * W) (ht : t * 3600 = 90) : W * t = 0.00125 ∧ (0.00125 * 1000 : ℝ) = 1.25 ∧ W * t ≠ W / t := by
  have w : W = 0.05 := by norm_num at *; linarith
  have s : t = 0.025 := by norm_num at *; linarith
  rw [w, s]; norm_num
example := kviz_pretvorba 0.05 0.025 (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFE_MERITVE.MerjenjeMociInEnergije
