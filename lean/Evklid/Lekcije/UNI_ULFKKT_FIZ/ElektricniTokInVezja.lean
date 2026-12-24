/-
vir: content/lessons/UNI-ULFKKT-FIZ/elektricni-tok-in-vezja.md
sha256: 0298027e8264fac1c3f4d5fff7a1517d22cdd838e221858d3a7bec630b26d172
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene; mm², kΩ, µF, mA, ms so faktorji potenc 10. Naravni zakoni in
definicije so predpostavke: Kirchhoffova zakona (`Vozlisce`: vsota pritekajočih = vsota odtekajočih tokov; `Zanka`: vsota gonilnih
napetosti = vsota padcev), Ohmov zakon U = RI za vsak upor, v točki j = σE (`Zica`), Q = CU, I = dQ/dt. Vezave so strukture enačb za posamezne
upore; nadomestni upor je določen z U = R·I. RC vezje (`RC`) je zančni zakon U_g = RI + Q/C z I = dQ/dt za čase t ≥ 0 (pri t = 0 desni
odvod) in začetnim nabojem Q₀; rešitev je dokazana kot edina. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; tudi »=« pri zaokroženih
vrednostih je dokazan le kot ≈.
Ni v Leanu: da zakoni veljajo za resnične snovi in vezja (izkustvo: ohmski vodniki, odvisnost upora od temperature, dioda, žarnica,
elektroliti); definicije enot, toka in gostote toka; smer gibanja elektronov, hitrost širjenja polja, segrevanje baterije; stacionarnost tokov kot
pogoj; postopek reševanja vezij in izrek o številu neodvisnih enačb (N − 1 in B − N + 1); mamljive predstave iz uvodne tabele; vrednost
e^(−1,36) ≈ 0,256 (dokazana je za natančen eksponent 3,0/2,2, pri 1,36 je 0,2567); celična membrana, konduktometrija in pH-elektroda kot
uporaba (dokazana sta časovna konstanta in vzporedna vezava voltmetra); risba vezja; seznam »Za izpit« (izpeljave same so dokazane);
besedila nalog (podatki so v predpostavkah izrekov).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.ElektricniTokInVezja

open Real

/-- Osnovni naboj, vrednost iz Primera 1. -/
noncomputable def e0 : ℝ := 1.6 * 10 ^ (-19 : ℤ)

/-- Prvi Kirchhoffov zakon: vsota pritekajočih tokov je enaka vsoti odtekajočih. -/
def Vozlisce (vt iz : List ℝ) : Prop := vt.sum = iz.sum
/-- Drugi Kirchhoffov zakon: vsota gonilnih napetosti v zanki je enaka vsoti padcev napetosti. -/
def Zanka (viri padci : List ℝ) : Prop := viri.sum = padci.sum

/-- Homogena žica: polje U/l, gostota toka I/S, Ohmov zakon v točki j = σE s σ = 1/ζ; R je upor žice (U = RI). -/
structure Zica (ζ l S U I R : ℝ) : Prop where
  tocka : I / S = 1 / ζ * (U / l)
  ohm : U = R * I

/-- Vir z gonilno napetostjo Ug in notranjim uporom Rn, priključen na zunanji upor R; U je napetost na sponkah. -/
structure Vir (Ug Rn R I U : ℝ) : Prop where
  zanka : Zanka [Ug] [Rn * I, U]
  ohm : U = R * I

/-- Vzporedno vezani upori: ista napetost U, tokovi se v vozlišču seštejejo; Rn je nadomestni upor. -/
structure Vzp {n : ℕ} (R I : Fin n → ℝ) (U Is Rn : ℝ) : Prop where
  vsak : ∀ i, U = R i * I i
  vsota : Is = ∑ i, I i
  skupaj : U = Rn * Is
/-- Zaporedno vezani upori: isti tok I, napetosti se v zanki seštejejo. -/
structure Zap {n : ℕ} (R U : Fin n → ℝ) (I Us Rn : ℝ) : Prop where
  vsak : ∀ i, U i = R i * I
  vsota : Us = ∑ i, U i
  skupaj : Us = Rn * I

/-- RC vezje: vir Ug, upor R, kondenzator C z začetnim nabojem Q₀; Q(t) je naboj, I(t) = dQ/dt tok. Pri Ug = 0 je to praznjenje. -/
structure RC (R C Ug Q₀ : ℝ) (Q I : ℝ → ℝ) : Prop where
  zanka : ∀ t, 0 ≤ t → Ug = R * I t + Q t / C
  tok : ∀ t, 0 ≤ t → HasDerivWithinAt Q (I t) (Set.Ici 0) t
  zacetek : Q 0 = Q₀

/-! ## Pomožno -/

/-- pomozno -/
theorem vsota_c {n : ℕ} {a x : Fin n → ℝ} {y s c : ℝ} (h1 : ∀ i, x i = a i * y) (h2 : s = ∑ i, x i) (h3 : s = c * y) (hy : y ≠ 0) :
    c = ∑ i, a i := by
  refine mul_right_cancel₀ hy ?_
  rw [← h3, h2, Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => h1 i

/-- pomozno -/
theorem vsota_r {n : ℕ} {a x : Fin n → ℝ} {y s c : ℝ} (h1 : ∀ i, y = a i * x i) (h2 : s = ∑ i, x i) (h3 : y = c * s) (hy : y ≠ 0) :
    1 / c = ∑ i, 1 / a i := by
  have ha : ∀ i, a i ≠ 0 := fun i h0 => hy (by rw [h1 i, h0, zero_mul])
  have hc : c ≠ 0 := fun h0 => hy (by rw [h3, h0, zero_mul])
  have hs : s = y * ∑ i, 1 / a i := by
    rw [h2, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    have := ha i
    rw [h1 i]; field_simp
  rw [hs] at h3
  rw [div_eq_iff hc]
  refine mul_left_cancel₀ hy ?_
  rw [mul_one]; linarith

/-- Dva vzporedna upora.
pomozno -/
theorem vzp_dva {a b U Is Rn : ℝ} {I : Fin 2 → ℝ} (h : Vzp (![a, b]) I U Is Rn) (hU : U ≠ 0) (hs : a + b ≠ 0) :
    1 / Rn = 1 / a + 1 / b ∧ Rn = a * b / (a + b) := by
  have k := vsota_r h.vsak h.vsota h.skupaj hU
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at k
  have ha : a ≠ 0 := fun h0 => hU (by have := h.vsak 0; simpa [h0] using this)
  have hb : b ≠ 0 := fun h0 => hU (by have := h.vsak 1; simpa [h0] using this)
  have hc : Rn ≠ 0 := fun h0 => hU (by rw [h.skupaj, h0, zero_mul])
  refine ⟨k, ?_⟩
  field_simp at k ⊢; linarith

/-- Dva zaporedna upora.
pomozno -/
theorem zap_dva {a b I Us Rn : ℝ} {U : Fin 2 → ℝ} (h : Zap (![a, b]) U I Us Rn) (hI : I ≠ 0) : Rn = a + b := by
  have k := vsota_c h.vsak h.vsota h.skupaj hI
  simpa only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] using k

/-- Obstoj vzporedne vezave dveh uporov.
pomozno -/
theorem vzp_je {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (U : ℝ) : Vzp (![a, b]) (![U / a, U / b]) U (U / a + U / b) (a * b / (a + b)) := by
  refine ⟨?_, by simp [Fin.sum_univ_two], by field_simp; ring⟩
  rw [Fin.forall_fin_two]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  constructor <;> field_simp
/-- pomozno -/
theorem zap_je (a b I : ℝ) : Zap (![a, b]) (![a * I, b * I]) I (a * I + b * I) (a + b) := by
  refine ⟨?_, by simp [Fin.sum_univ_two], by ring⟩
  rw [Fin.forall_fin_two]; simp

/-- Edina rešitev enačbe RC vezja: Q(t) = CU_g + (Q₀ − CU_g)e^(−t/RC), I(t) = (U_g − Q₀/C)/R · e^(−t/RC) za t ≥ 0.
pomozno -/
theorem rc_iff {R C Ug Q₀ : ℝ} (hR : 0 < R) (hC : 0 < C) (Q I : ℝ → ℝ) : RC R C Ug Q₀ Q I ↔
    ∀ t, 0 ≤ t → Q t = C * Ug + (Q₀ - C * Ug) * exp (-t / (R * C)) ∧ I t = (Ug - Q₀ / C) / R * exp (-t / (R * C)) := by
  constructor
  · intro h
    have hI : ∀ t, 0 ≤ t → I t = (Ug - Q t / C) / R := fun t ht => by
      rw [eq_div_iff hR.ne']; linarith [h.zanka t ht]
    have hf : ∀ t, 0 ≤ t → HasDerivWithinAt (fun t => (Q t - C * Ug) * exp (t / (R * C))) 0 (Set.Ici 0) t := fun t ht => by
      have h1 := (h.tok t ht).sub_const (C * Ug)
      have h2 : HasDerivWithinAt (fun t => exp (t / (R * C))) (exp (t / (R * C)) * (1 / (R * C))) (Set.Ici 0) t :=
        ((hasDerivAt_id t).div_const (R * C)).exp.hasDerivWithinAt
      refine (h1.mul h2).congr_deriv ?_
      rw [hI t ht]; field_simp; ring
    have hQ : ∀ t, 0 ≤ t → Q t = C * Ug + (Q₀ - C * Ug) * exp (-t / (R * C)) := fun t ht => by
      have k := constant_of_has_deriv_right_zero (a := 0) (b := t) (f := fun t => (Q t - C * Ug) * exp (t / (R * C)))
        (fun x hx => (hf x hx.1).continuousWithinAt.mono fun y hy => hy.1)
        (fun x hx => (hf x hx.1).mono (Set.Ici_subset_Ici.2 hx.1)) t ⟨ht, le_rfl⟩
      simp only [zero_div, exp_zero, mul_one, h.zacetek] at k
      rw [← k, mul_assoc, ← exp_add, neg_div, add_neg_cancel, exp_zero, mul_one]; ring
    intro t ht
    refine ⟨hQ t ht, ?_⟩
    rw [hI t ht, hQ t ht]; field_simp; ring
  · intro h
    refine ⟨fun t ht => ?_, fun t ht => ?_, ?_⟩
    · rw [(h t ht).1, (h t ht).2]; field_simp; ring
    · have h2 : HasDerivWithinAt (fun t => C * Ug + (Q₀ - C * Ug) * exp (-t / (R * C)))
          ((Q₀ - C * Ug) * (exp (-t / (R * C)) * (-1 / (R * C)))) (Set.Ici 0) t :=
        ((((hasDerivAt_id t).neg.div_const (R * C)).exp.const_mul (Q₀ - C * Ug)).const_add (C * Ug)).hasDerivWithinAt
      refine (h2.congr (fun x hx => (h x hx).1) (h t ht).1).congr_deriv ?_
      rw [(h t ht).2]; field_simp; ring
    · rw [(h 0 le_rfl).1]; simp

/-- RC vezje z danimi podatki obstaja.
pomozno -/
theorem rc_je {R C : ℝ} (hR : 0 < R) (hC : 0 < C) (Ug Q₀ : ℝ) : RC R C Ug Q₀ (fun t => C * Ug + (Q₀ - C * Ug) * exp (-t / (R * C)))
    (fun t => (Ug - Q₀ / C) / R * exp (-t / (R * C))) := (rc_iff hR hC _ _).2 fun _ _ => ⟨rfl, rfl⟩

/-- Polnjenje praznega kondenzatorja.
pomozno -/
theorem polni {R C Ug : ℝ} {Q I : ℝ → ℝ} (hR : 0 < R) (hC : 0 < C) (h : RC R C Ug 0 Q I) {t : ℝ} (ht : 0 ≤ t) :
    Q t = C * Ug * (1 - exp (-t / (R * C))) ∧ I t = Ug / R * exp (-t / (R * C)) ∧ Q t / C = Ug * (1 - exp (-t / (R * C))) := by
  have k := (rc_iff hR hC Q I).1 h t ht
  have q : Q t = C * Ug * (1 - exp (-t / (R * C))) := by rw [k.1]; ring
  exact ⟨q, by rw [k.2, zero_div, sub_zero], by rw [q]; field_simp⟩

/-- Praznjenje.
pomozno -/
theorem prazni {R C Q₀ : ℝ} {Q I : ℝ → ℝ} (hR : 0 < R) (hC : 0 < C) (h : RC R C 0 Q₀ Q I) {t : ℝ} (ht : 0 ≤ t) :
    Q t = Q₀ * exp (-t / (R * C)) ∧ I t = -(Q₀ / C / R) * exp (-t / (R * C)) ∧ Q t / C = Q₀ / C * exp (-t / (R * C)) := by
  have k := (rc_iff hR hC Q I).1 h t ht
  have q : Q t = Q₀ * exp (-t / (R * C)) := by rw [k.1]; ring
  exact ⟨q, by rw [k.2, zero_sub, neg_div], by rw [q]; ring⟩

/-- Delež p končne vrednosti je dosežen natanko ob τ·ln(1/(1−p)).
pomozno -/
theorem doseg {τ p t : ℝ} (hτ : 0 < τ) (hp : p < 1) : 1 - exp (-t / τ) = p ↔ t = τ * log (1 / (1 - p)) := by
  have h1 : 0 < 1 - p := by linarith
  rw [one_div, log_inv]
  constructor
  · intro h
    have : 1 - p = exp (-t / τ) := by linarith
    rw [this, log_exp]; field_simp
  · intro h
    rw [h, show -(τ * -log (1 - p)) / τ = log (1 - p) by field_simp, exp_log h1]; ring

/-- Meji za e^x, 0 ≤ x ≤ 1, iz Taylorjeve vsote.
pomozno -/
theorem exp_meji {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 ≤ exp x ∧
      exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120 + x ^ 6 / 720 + x ^ 7 / 5040 + x ^ 8 * 9 / 322560 := by
  have a := Real.sum_le_exp_of_nonneg h0 8
  have b := Real.exp_bound' h0 h1 (n := 8) (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at a b
  norm_num at a b
  constructor <;> linarith

/-- pomozno -/
theorem e_ena : 0.3678 < exp (-1) ∧ exp (-1) < 0.3679 := by
  have a := Real.exp_neg_one_gt_d9
  have b := Real.exp_neg_one_lt_d9
  constructor <;> linarith

/-- pomozno -/
theorem e_k (k : ℕ) : exp (-(k : ℝ)) = exp (-1) ^ k := by rw [← Real.exp_nat_mul]; congr 1; ring

/-- pomozno -/
theorem ln_94 : 0.8105 < log (9 / 4) ∧ log (9 / 4) < 0.8115 := by
  constructor
  · rw [Real.lt_log_iff_exp_lt (by norm_num)]
    refine (exp_meji (by norm_num) (by norm_num)).2.trans_lt ?_
    norm_num
  · rw [Real.log_lt_iff_lt_exp (by norm_num)]
    refine lt_of_lt_of_le ?_ (exp_meji (by norm_num) (by norm_num)).1
    norm_num

/-- pomozno -/
theorem ln_10 : 2.3025 < log 10 ∧ log 10 < 2.303 := by
  constructor
  · rw [Real.lt_log_iff_exp_lt (by norm_num), show (2.3025 : ℝ) = ((4 : ℕ) : ℝ) * 0.575625 by norm_num, Real.exp_nat_mul]
    have := (exp_meji (x := 0.575625) (by norm_num) (by norm_num)).2
    refine lt_of_le_of_lt (pow_le_pow_left₀ (exp_pos _).le this 4) ?_
    norm_num
  · rw [Real.log_lt_iff_lt_exp (by norm_num), show (2.303 : ℝ) = ((4 : ℕ) : ℝ) * 0.57575 by norm_num, Real.exp_nat_mul]
    have := (exp_meji (x := 0.57575) (by norm_num) (by norm_num)).1
    refine lt_of_lt_of_le ?_ (pow_le_pow_left₀ (by norm_num) this 4)
    norm_num

/-- Delo pri polnjenju do naboja Q.
pomozno -/
theorem energija_int (Q C : ℝ) : ∫ q in (0 : ℝ)..Q, q / C = Q ^ 2 / (2 * C) := by
  rw [intervalIntegral.integral_div, integral_id, div_div]; ring

/-! ## Tok, upor in moč -/

/-- Točka 1: skozi presek v času t preide naboj nosilcev iz valja z dolžino vt; njegov odvod po času je tok.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tok-mikroskopsko
besedilo: »$$I = n e_0 v S.$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem tok_mikro {n e₀ v S I : ℝ} {Q : ℝ → ℝ} (hQ : ∀ t, Q t = n * (S * (v * t)) * e₀) {t : ℝ} (hI : HasDerivAt Q I t) : I = n * e₀ * v * S := by
  have e : Q = fun t => n * S * v * e₀ * t := by funext t; rw [hQ]; ring
  rw [e] at hI
  have := hI.unique ((hasDerivAt_id t).const_mul (n * S * v * e₀))
  rw [this]; ring

example := tok_mikro (n := 1) (e₀ := 2) (v := 3) (S := 4) (I := 24) (Q := fun t => 1 * (4 * (3 * t)) * 2) (fun _ => rfl) (t := 0)
  (((((hasDerivAt_id (0 : ℝ)).const_mul 3).const_mul 4).const_mul 1).mul_const 2 |>.congr_deriv (by norm_num))

/-- Izpeljava: valj s presekom S in dolžino v·dt ima n·S·v·dt nosilcev z nabojem e₀; naboj na čas je tok.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#izpeljava-toka
besedilo: »V času $\mathrm{d}t$ preidejo presek vsi nosilci v valju s presekom $S$ in dolžino $v\,\mathrm{d}t$, torej $\mathrm{d}Q = ne_0Sv\,\mathrm{d}t$.« -/
theorem izpeljava_toka {n e₀ v S dt V N dQ : ℝ} (ht : dt ≠ 0) (hV : V = S * (v * dt)) (hN : N = n * V) (hQ : dQ = N * e₀) :
    dQ = n * e₀ * S * v * dt ∧ dQ / dt = n * e₀ * v * S := by
  have e : dQ = n * e₀ * S * v * dt := by rw [hQ, hN, hV]; ring
  exact ⟨e, by rw [e, mul_div_cancel_right₀ _ ht]; ring⟩

example := izpeljava_toka (n := 1) (e₀ := 2) (v := 3) (S := 4) (dt := 5) (by norm_num) rfl rfl rfl

/-- Točka 2: če je tok sorazmeren z napetostjo, I(U) = G·U (G ≠ 0), je U = R·I z istim R = 1/G pri vsaki napetosti, in R = U/I.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#ohm
besedilo: »$$U = RI, \qquad [R] = \Omega = \mathrm{V/A}.$$« -/
theorem ohm {G : ℝ} (hG : G ≠ 0) {I : ℝ → ℝ} (h : ∀ U, I U = G * U) : ∃ R : ℝ, R = 1 / G ∧ (∀ U, U = R * I U) ∧ ∀ U, U ≠ 0 → R = U / I U := by
  refine ⟨1 / G, rfl, fun U => by rw [h]; field_simp, fun U hU => by rw [h]; field_simp⟩

example := ohm (G := 2) two_ne_zero (I := fun U => 2 * U) (fun _ => rfl)

/-- pomozno -/
theorem zica_R {ζ l S U I R : ℝ} (hζ : ζ ≠ 0) (hl : l ≠ 0) (hS : S ≠ 0) (hI : I ≠ 0) (h : Zica ζ l S U I R) :
    R = ζ * l / S ∧ U = ζ * (l / S) * I := by
  have e : U = ζ * (l / S) * I := by
    have := h.tocka
    field_simp at this ⊢; linarith
  refine ⟨mul_right_cancel₀ hI ?_, e⟩
  rw [← h.ohm, e]; ring
/-- pomozno -/
theorem zica_je {ζ l S : ℝ} (hζ : ζ ≠ 0) (hl : l ≠ 0) (I : ℝ) : Zica ζ l S (ζ * l / S * I) I (ζ * l / S) := by
  refine ⟨?_, rfl⟩; field_simp

/-- Točka 2: upor homogene žice iz Ohmovega zakona v točki.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#upor-zice
besedilo: »$$R = \zeta\,\frac{l}{S},$$« -/
theorem upor_zice {ζ l S U I R : ℝ} (hζ : ζ ≠ 0) (hl : l ≠ 0) (hS : S ≠ 0) (hI : I ≠ 0) (h : Zica ζ l S U I R) : R = ζ * (l / S) := by
  rw [(zica_R hζ hl hS hI h).1]; ring

example := upor_zice (l := 2) (S := 3) (I := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (zica_je (ζ := 5) (by norm_num) (by norm_num) 1)

/-- Izpeljava: iz j = σE z E = U/l, j = I/S in σ = 1/ζ sledi U = (l/σS)·I = ζ(l/S)·I.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#izpeljava-upora
besedilo: »V homogeni žici je $E = U/l$ in $j = I/S$, zato $I/S = \sigma U/l$ oziroma $U = \dfrac{l}{\sigma S}\,I = \zeta\dfrac{l}{S}\,I$.« -/
theorem izpeljava_upora {ζ σ l S U I E j : ℝ} (hζ : ζ ≠ 0) (hσ : σ = 1 / ζ) (hl : l ≠ 0) (hS : S ≠ 0) (hE : E = U / l) (hj : j = I / S) (h : j = σ * E) :
    I / S = σ * U / l ∧ U = l / (σ * S) * I ∧ l / (σ * S) * I = ζ * (l / S) * I := by
  have a : I / S = σ * U / l := by rw [← hj, h, hE, mul_div_assoc]
  have c : l / (σ * S) * I = ζ * (l / S) * I := by rw [hσ]; field_simp
  refine ⟨a, ?_, c⟩
  rw [c]; rw [hσ] at a; field_simp at a ⊢; linarith

example := izpeljava_upora (ζ := 1 / 2) (σ := 2) (l := 3) (S := 4) (U := 6) (I := 16) (E := 2) (j := 4) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Točka 3: delo polja A = U·Q(t), moč je njegov odvod; na uporu U = RI (R ≠ 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#moc
besedilo: »$$P = UI = I^2R = \frac{U^2}{R}.$$« -/
theorem moc {R U I P t : ℝ} {Q : ℝ → ℝ} (hR : R ≠ 0) (ohm : U = R * I) (hI : HasDerivAt Q I t) (hP : HasDerivAt (fun t => U * Q t) P t) :
    P = U * I ∧ P = I ^ 2 * R ∧ P = U ^ 2 / R := by
  have e : P = U * I := hP.unique (hI.const_mul U)
  refine ⟨e, by rw [e, ohm]; ring, by rw [e, ohm]; field_simp⟩

example := moc (R := 2) (U := 6) (I := 3) (P := 18) (t := 0) (Q := fun t => 3 * t) (by norm_num) (by norm_num)
  (by simpa using (hasDerivAt_id (0 : ℝ)).const_mul 3) ((((hasDerivAt_id (0 : ℝ)).const_mul 3).const_mul 6).congr_deriv (by norm_num))

/-! ## Viri in vezave -/

/-- pomozno -/
theorem vir_vse {Ug Rn R I U : ℝ} (h : Vir Ug Rn R I U) : U = Ug - I * Rn ∧ Ug = (R + Rn) * I := by
  have := h.zanka
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero] at this
  exact ⟨by linarith, by rw [this, h.ohm]; ring⟩
/-- pomozno -/
theorem vir_je {Ug Rn R : ℝ} (h : R + Rn ≠ 0) : Vir Ug Rn R (Ug / (R + Rn)) (R * (Ug / (R + Rn))) := by
  refine ⟨?_, rfl⟩
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]; field_simp; ring

/-- Točka 4: napetost na sponkah iz zančnega zakona.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#sponke
besedilo: »$$U = U_g - IR_n.$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem sponke {Ug Rn R I U : ℝ} (h : Vir Ug Rn R I U) : U = Ug - I * Rn := (vir_vse h).1

example := sponke (vir_je (Ug := 9) (Rn := 0.5) (R := 4) (by norm_num))

/-- Točka 4: tok skozi zunanji upor R.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tok-vira
besedilo: »Z zunanjim uporom $R$ je $U = RI$, zato $I = U_g/(R + R_n)$.« -/
theorem tok_vira {Ug Rn R I U : ℝ} (hR : R + Rn ≠ 0) (h : Vir Ug Rn R I U) : U = R * I ∧ I = Ug / (R + Rn) :=
  ⟨h.ohm, by rw [eq_div_iff hR, mul_comm, ← (vir_vse h).2]⟩

example := tok_vira (by norm_num) (vir_je (Ug := 9) (Rn := 0.5) (R := 4) (by norm_num))

/-- Točka 4: pri R = 0 je tok U_g/R_n, pri vsakem R > 0 pa manjši.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kratek-stik
besedilo: »Pri kratkem stiku ($R = 0$) teče največji tok $U_g/R_n$« -/
theorem kratek_stik {Ug Rn : ℝ} (hU : 0 < Ug) (hn : 0 < Rn) : (∀ I U, Vir Ug Rn 0 I U → I = Ug / Rn) ∧
    ∀ R I U, 0 < R → Vir Ug Rn R I U → I < Ug / Rn := by
  refine ⟨fun I U h => ?_, fun R I U hR h => ?_⟩
  · have := (tok_vira (by linarith) h).2; rwa [zero_add] at this
  · rw [(tok_vira (by linarith) h).2]
    exact div_lt_div_of_pos_left hU hn (by linarith)

example := (kratek_stik (Ug := 9) (Rn := 0.5) (by norm_num) (by norm_num)).1 _ _ (vir_je (by norm_num))
example := (kratek_stik (Ug := 9) (Rn := 0.5) (by norm_num) (by norm_num)).2 4 _ _ (by norm_num) (vir_je (by norm_num))

/-- pomozno -/
theorem vzp_manjsi {n : ℕ} {R I : Fin n → ℝ} {U Is Rn : ℝ} (hn : 2 ≤ n) (hR : ∀ i, 0 < R i) (h : Vzp R I U Is Rn) (hU : U ≠ 0) (i : Fin n) :
    0 < Rn ∧ Rn < R i := by
  have k := vsota_r h.vsak h.vsota h.skupaj hU
  have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.2 hn
  obtain ⟨j, hj⟩ := exists_ne i
  have s : 1 / R i < ∑ i, 1 / R i := Finset.single_lt_sum (f := fun i => 1 / R i) hj (Finset.mem_univ i) (Finset.mem_univ j)
    (one_div_pos.2 (hR j)) (fun k _ _ => (one_div_pos.2 (hR k)).le)
  rw [← k] at s
  have p : 0 < Rn := one_div_pos.1 ((one_div_pos.2 (hR i)).trans s)
  exact ⟨p, (one_div_lt_one_div (hR i) p).1 s⟩

/-- Točka 5: poljubno mnogo uporov; dokaz z vsotama U = IΣR_k in I = UΣ1/R_k. Vzporedna vezava vsaj dveh (pozitivnih) uporov ima manjši upor od
vsakega posameznega.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#vezavi
besedilo: »brez razcepov je po vozliščnem zakonu tok povsod isti in $U = \sum IR_k = I\sum R_k$; pri vzporedni vezavi je po zančnem zakonu napetost na vseh vejah enaka in $I = \sum U/R_k = U\sum 1/R_k$. Nadomestni upor vzporedne vezave je vedno manjši od najmanjšega posameznega upora.« -/
theorem vezavi {n : ℕ} {R I U' : Fin n → ℝ} {U Is Rv I' Us Rz : ℝ} (hR : ∀ i, 0 < R i) (hz : Zap R U' I' Us Rz) (hI : I' ≠ 0)
    (hv : Vzp R I U Is Rv) (hU : U ≠ 0) :
    (Us = ∑ k, R k * I' ∧ Us = I' * ∑ k, R k ∧ Rz = ∑ k, R k) ∧ (Is = ∑ k, U / R k ∧ Is = U * ∑ k, 1 / R k ∧ 1 / Rv = ∑ k, 1 / R k) ∧
      (2 ≤ n → ∀ i, Rv < R i) := by
  have a := vsota_c hz.vsak hz.vsota hz.skupaj hI
  have b := vsota_r hv.vsak hv.vsota hv.skupaj hU
  have i : Is = ∑ k, U / R k := by
    rw [hv.vsota]; refine Finset.sum_congr rfl fun k _ => ?_
    rw [hv.vsak k, mul_div_cancel_left₀ _ (hR k).ne']
  refine ⟨⟨by rw [hz.vsota]; exact Finset.sum_congr rfl fun k _ => hz.vsak k, by rw [hz.skupaj, a, mul_comm], a⟩,
    ⟨i, ?_, b⟩, fun hn i => (vzp_manjsi hn hR hv hU i).2⟩
  rw [i, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by rw [mul_one_div]

example := (vezavi (R := ![6, 3]) (by rw [Fin.forall_fin_two]; norm_num) (zap_je 6 3 2) (by norm_num)
  (vzp_je (a := 6) (b := 3) (by norm_num) (by norm_num) 12) (by norm_num)).2.2 le_rfl 0

/-- Premisli: žarnici R in 2R (R > 0): pri isti napetosti U ≠ 0 je moč U²/R večja pri R, pri istem toku I ≠ 0 je moč I²R večja pri 2R.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zarnici
besedilo: »Vzporedno imata isto napetost, zato je $P = U^2/R$ večja pri manjšem uporu: močneje sveti žarnica z $R$. Zaporedno teče skozi obe isti tok, zato je $P = I^2R$ večja pri večjem uporu: močneje sveti žarnica z $2R$ (upor žarnic tu jemljemo kot stalen).« -/
theorem zarnici {R U I₁ I₂ I U₁ U₂ : ℝ} (hR : 0 < R) (hU : U ≠ 0) (h1 : U = R * I₁) (h2 : U = 2 * R * I₂) (hI : I ≠ 0) (h3 : U₁ = R * I)
    (h4 : U₂ = 2 * R * I) : U * I₁ = U ^ 2 / R ∧ U * I₂ = U ^ 2 / (2 * R) ∧ U * I₂ < U * I₁ ∧
      U₁ * I = I ^ 2 * R ∧ U₂ * I = I ^ 2 * (2 * R) ∧ U₁ * I < U₂ * I := by
  have a : I₁ = U / R := by rw [h1]; field_simp
  have b : I₂ = U / (2 * R) := by rw [h2]; field_simp
  have u : 0 < U ^ 2 := by positivity
  have i : 0 < I ^ 2 := by positivity
  have p1 : U * I₁ = U ^ 2 / R := by rw [a]; ring
  have p2 : U * I₂ = U ^ 2 / (2 * R) := by rw [b]; ring
  refine ⟨p1, p2, ?_, by rw [h3]; ring, by rw [h4]; ring, ?_⟩
  · rw [p1, p2]; exact div_lt_div_of_pos_left u hR (by linarith)
  · rw [h3, h4]; nlinarith [mul_pos hR i]

example := zarnici (R := 1) (U := 2) (I₁ := 2) (I₂ := 1) (I := 3) one_pos two_ne_zero (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Kirchhoffova zakona -/

/-- Točka 6: če se v vozlišču naboj q ne nabira (je stalen) in ga spreminjajo tokovi I_k (pritekajoči pozitivni), je njihova vsota 0; za pritekajoče a in
odtekajoče b to pomeni enaki vsoti.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#vozliscni
besedilo: »vsota tokov, ki pritekajo v vozlišče, je enaka vsoti tokov, ki iz njega odtekajo, $\sum I_k = 0$ (pritekajoče štejemo pozitivno, odtekajoče negativno). To je ohranitev naboja: v vozlišču se naboj ne nabira, zato je naboj, ki v času $\mathrm{d}t$ priteče, enak naboju, ki odteče.« -/
theorem vozliscni {n m : ℕ} (a : Fin n → ℝ) (b : Fin m → ℝ) (q : ℝ → ℝ) (q₀ : ℝ) (stalen : ∀ t, q t = q₀) {t : ℝ}
    (h : HasDerivAt q (∑ i, a i + ∑ j, -b j) t) : ∑ i, a i + ∑ j, -b j = 0 ∧ ∑ i, a i = ∑ j, b j ∧ ∀ dt, (∑ i, a i) * dt = (∑ j, b j) * dt := by
  have e : ∑ i, a i + ∑ j, -b j = 0 := h.unique (by rw [show q = fun _ => q₀ from funext stalen]; exact hasDerivAt_const t q₀)
  have f : ∑ i, a i = ∑ j, b j := by rw [Finset.sum_neg_distrib] at e; linarith
  exact ⟨e, f, fun dt => by rw [f]⟩

example := vozliscni (![1, 2]) (![3]) (fun _ => 5) 5 (fun _ => rfl) (t := 0) ((hasDerivAt_const (0 : ℝ) (5 : ℝ)).congr_deriv (by simp; norm_num))

/-- Točka 6: zanka n elementov; φ_k je potencial pred k-tim elementom, ki ga dvigne za gonilno napetost U_k in zniža za R_kI_k; po obhodu smo na istem
potencialu.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zancni
besedilo: »vsota gonilnih napetosti v sklenjeni zanki je enaka vsoti padcev napetosti na uporih, $\sum U_{g,k} = \sum R_kI_k$. To je ohranitev energije: pri stacionarnih tokovih je električno polje potencialno, $\oint\vec{E}\cdot\mathrm{d}\vec{s} = 0$, zato se naboj, ki obkroži zanko, vrne na isti potencial.« -/
theorem zancni (n : ℕ) (φ Ug R I : ℕ → ℝ) (element : ∀ k, k < n → φ (k + 1) - φ k = Ug k - R k * I k) (obhod : φ n = φ 0) :
    ∑ k ∈ Finset.range n, Ug k = ∑ k ∈ Finset.range n, R k * I k := by
  have h := Finset.sum_range_sub φ n
  rw [obhod, sub_self, Finset.sum_congr rfl fun k hk => element k (Finset.mem_range.1 hk), Finset.sum_sub_distrib] at h
  linarith

example := zancni 2 (fun k => if k = 1 then 6 else 0) (fun k => if k = 0 then 6 else 0) (fun k => if k = 0 then 0 else 3) (fun _ => 2)
  (fun k hk => by interval_cases k <;> norm_num) (by norm_num)

/-! ## Kondenzator in RC vezje -/

/-- Točka 7: Q = CU. Pri stalni napetosti je tok do plošč 0, pri naraščajoči napetosti teče naboj na plošče (I > 0), pri padajoči nazaj (I < 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kondenzator-v-vezju
besedilo: »Kondenzator s kapaciteto $C$ ima na ploščah naboj $Q = CU$. Enosmeren tok skozenj ne teče, med polnjenjem ali praznjenjem pa naboj teče po žicah do plošč in nazaj.« -/
theorem kondenzator_v_vezju {C : ℝ} (hC : 0 < C) {Q U : ℝ → ℝ} (h : ∀ t, Q t = C * U t) {I U' t : ℝ} (hI : HasDerivAt Q I t) (hU : HasDerivAt U U' t) :
    (U' = 0 → I = 0) ∧ (0 < U' → 0 < I) ∧ (U' < 0 → I < 0) := by
  have e : I = C * U' := hI.unique (by rw [show Q = fun t => C * U t from funext h]; exact hU.const_mul C)
  rw [e]
  exact ⟨fun h0 => by rw [h0, mul_zero], fun h0 => mul_pos hC h0, fun h0 => mul_neg_of_pos_of_neg hC h0⟩

example := (kondenzator_v_vezju (C := 2) two_pos (Q := fun _ => 2 * 3) (U := fun _ => 3) (fun _ => rfl) (hasDerivAt_const (0 : ℝ) _) (hasDerivAt_const (0 : ℝ) _)).1 rfl
example := (kondenzator_v_vezju (C := 2) two_pos (Q := fun t => 2 * t) (U := fun t => t) (I := 2) (fun _ => rfl) (t := 0)
  (by simpa using (hasDerivAt_id (0 : ℝ)).const_mul 2) (hasDerivAt_id 0)).2.1 one_pos
example := (kondenzator_v_vezju (C := 2) two_pos (Q := fun t => 2 * -t) (U := fun t => -t) (I := -2) (fun _ => rfl) (t := 0)
  (((hasDerivAt_neg (0 : ℝ)).const_mul 2).congr_deriv (by norm_num)) (hasDerivAt_neg 0)).2.2 (by norm_num)

/-- Točka 8: diferencialna enačba iz zančnega zakona in I = dQ/dt (t > 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#rc-enacba
besedilo: »$$R\,\frac{\mathrm{d}Q}{\mathrm{d}t} + \frac{Q}{C} = U_g.$$« -/
theorem rc_enacba {R C Ug Q₀ : ℝ} {Q I : ℝ → ℝ} (h : RC R C Ug Q₀ Q I) {t : ℝ} (ht : 0 < t) : R * deriv Q t + Q t / C = Ug := by
  rw [((h.tok t ht.le).hasDerivAt (Ici_mem_nhds ht)).deriv, ← h.zanka t ht.le]

example := rc_enacba (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (t := 1) one_pos

/-- Točka 8, rešitev: y = Q − CU_g ima odvod −y/(RC), zato y = y₀e^(−t/RC); pri praznem kondenzatorju je y₀ = −CU_g.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#rc-resitev
besedilo: »Z novo spremenljivko $y = Q - CU_g$ dobimo $\dot{y} = -y/(RC)$, torej $y = y_0e^{-t/RC}$. Iz začetnega pogoja $Q(0) = 0$ sledi $y_0 = -CU_g$« -/
theorem rc_resitev {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I y : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hy : ∀ t, y t = Q t - C * Ug) :
    (∀ t, 0 < t → HasDerivAt y (-y t / (R * C)) t) ∧ (∀ t, 0 ≤ t → y t = y 0 * exp (-t / (R * C))) ∧ y 0 = -(C * Ug) := by
  have y0 : y 0 = -(C * Ug) := by rw [hy, h.zacetek, zero_sub]
  refine ⟨fun t ht => ?_, fun t ht => ?_, y0⟩
  · have d := ((h.tok t ht.le).hasDerivAt (Ici_mem_nhds ht)).sub_const (C * Ug)
    rw [show y = fun t => Q t - C * Ug from funext hy]
    refine d.congr_deriv ?_
    have := h.zanka t ht.le
    have e : I t = (Ug - Q t / C) / R := by rw [eq_div_iff hR.ne']; linarith
    rw [e]; field_simp; ring
  · rw [y0, hy, (polni hR hC h ht).1]; ring

example := (rc_resitev one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (fun _ => rfl)).1 1 one_pos
example := (rc_resitev one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (fun _ => rfl)).2.1 1 (by norm_num)

/-- Točka 8: enačba RC vezja s praznim kondenzatorjem ima za t ≥ 0 natanko to rešitev.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#rc-polnjenje
besedilo: »$$Q(t) = CU_g\left(1 - e^{-t/\tau}\right), \qquad I(t) = \frac{U_g}{R}\,e^{-t/\tau}, \qquad \tau = RC.$$« -/
theorem rc_polnjenje {R C Ug τ : ℝ} (hR : 0 < R) (hC : 0 < C) (hτ : τ = R * C) (Q I : ℝ → ℝ) :
    RC R C Ug 0 Q I ↔ ∀ t, 0 ≤ t → Q t = C * Ug * (1 - exp (-t / τ)) ∧ I t = Ug / R * exp (-t / τ) := by
  rw [rc_iff hR hC, hτ]
  refine forall₂_congr fun t _ => ?_
  rw [zero_div, sub_zero, show C * Ug + (0 - C * Ug) * exp (-t / (R * C)) = C * Ug * (1 - exp (-t / (R * C))) by ring]

example := (rc_polnjenje (R := 1) (C := 2) (Ug := 3) one_pos two_pos rfl _ _).1 (rc_je one_pos two_pos 3 0) 1 (by norm_num)
example := (rc_polnjenje (R := 1) (C := 2) (Ug := 3) one_pos two_pos rfl (fun t => 2 * 3 * (1 - exp (-t / (1 * 2)))) (fun t => 3 / 1 * exp (-t / (1 * 2)))).2
  (fun _ _ => ⟨rfl, rfl⟩)

/-- Točka 8: delež naboja po času τ (na odstotek) in po 5τ; praznjenje: naboj, napetost Q/C in velikost toka pojemajo z istim faktorjem.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#casovna-konstanta
besedilo: »V času $\tau$ se kondenzator napolni do $1 - e^{-1} \approx 63\,\%$ končnega naboja, po $5\tau$ pa do več kot $99\,\%$. Pri **praznjenju** kondenzatorja z začetnim nabojem $Q_0$ prek upora $R$ je $Q(t) = Q_0\,e^{-t/\tau}$, napetost in tok pojemata z isto časovno konstanto.« -/
theorem casovna_konstanta {R C Ug Q₀ : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I Qp Ip : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hp : RC R C 0 Q₀ Qp Ip) :
    Q (R * C) = (1 - exp (-1)) * (C * Ug) ∧ |(1 - exp (-1)) - 0.63| < 0.005 ∧ 0.99 * (C * Ug) < Q (5 * (R * C)) ∧
      ∀ t, 0 ≤ t → Qp t = Q₀ * exp (-t / (R * C)) ∧ Qp t / C = Qp 0 / C * exp (-t / (R * C)) ∧ Ip t = Ip 0 * exp (-t / (R * C)) := by
  have hτ : 0 < R * C := by positivity
  obtain ⟨a, b⟩ := e_ena
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, ?_, fun t ht => ?_⟩
  · rw [(polni hR hC h hτ.le).1, neg_div, div_self hτ.ne']; ring
  · rw [(polni hR hC h (by positivity)).1, show -(5 * (R * C)) / (R * C) = -((5 : ℕ) : ℝ) by field_simp; norm_num, e_k]
    have : exp (-1) ^ 5 < 0.01 := lt_trans (pow_lt_pow_left₀ b (exp_pos _).le (by norm_num)) (by norm_num)
    have : 0 < C * Ug := by positivity
    nlinarith
  · have p := prazni hR hC hp ht
    have p0 := prazni hR hC hp le_rfl
    refine ⟨p.1, by rw [p.2.2, p0.2.2]; simp, by rw [p.2.1, p0.2.1]; simp⟩

example := (casovna_konstanta one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (rc_je (R := 1) (C := 2) one_pos two_pos 0 5)).2.2.2 1 (by norm_num)

/-- Premisli: ob t = 0 je na kondenzatorju napetost 0, na uporu vsa gonilna napetost, tok U_g/R; nato napetost kondenzatorja strogo raste, napetost na uporu
in tok strogo pojemata.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#ob-priklopu
besedilo: »Na praznem kondenzatorju je napetost $Q/C = 0$, zato je ob $t = 0$ vsa gonilna napetost na uporu in teče tok $U_g/R$; naboj teče po žicah do plošč, ne skozi izolator. Ko se kondenzator polni, njegova napetost raste, napetost na uporu in tok pa pojemata.« -/
theorem ob_priklopu {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    Q 0 / C = 0 ∧ R * I 0 = Ug ∧ I 0 = Ug / R ∧ ∀ s t, 0 ≤ s → s < t → Q s / C < Q t / C ∧ R * I t < R * I s ∧ I t < I s := by
  have k := polni hR hC h (le_refl 0)
  have i : I 0 = Ug / R := by rw [k.2.1]; simp
  refine ⟨by rw [h.zacetek, zero_div], by rw [i]; field_simp, i, fun s t hs hst => ?_⟩
  have a := polni hR hC h hs
  have b := polni hR hC h (hs.trans hst.le)
  have e : exp (-t / (R * C)) < exp (-s / (R * C)) := exp_lt_exp.2 (div_lt_div_of_pos_right (by linarith) (by positivity))
  have j : I t < I s := by rw [a.2.1, b.2.1]; exact mul_lt_mul_of_pos_left e (by positivity)
  refine ⟨?_, mul_lt_mul_of_pos_left j hR, j⟩
  rw [a.2.2, b.2.2]; exact mul_lt_mul_of_pos_left (by linarith) hU

example := (ob_priklopu one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).2.2.2 0 1 le_rfl one_pos

/-! ## Primer 1: podaljšek -/

/-- Primer 1, obrazci: upor žice iz Ohmovega zakona v točki, moč kot delo UQ na čas in tok nosilcev.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#obrazci-1
besedilo: »$R = \zeta l/S$, $U = RI$, $P = I^2R$, $I = ne_0vS$« -/
theorem obrazci_1 {ζ l S U I R P n e₀ v t : ℝ} {Q : ℝ → ℝ} (hζ : ζ ≠ 0) (hl : l ≠ 0) (hS : S ≠ 0) (hI : I ≠ 0) (h : Zica ζ l S U I R)
    (hQ : ∀ t, Q t = n * (S * (v * t)) * e₀) (hQI : HasDerivAt Q I t) (hP : HasDerivAt (fun t => U * Q t) P t) :
    R = ζ * l / S ∧ U = R * I ∧ P = I ^ 2 * R ∧ I = n * e₀ * v * S := by
  refine ⟨(zica_R hζ hl hS hI h).1, h.ohm, ?_, tok_mikro hQ hQI⟩
  rw [hP.unique (hQI.const_mul U), h.ohm]; ring

example := obrazci_1 (ζ := 5) (l := 2) (S := 1) (I := 6) (n := 1) (e₀ := 2) (v := 3) (P := 5 * 2 / 1 * 6 * 6) (t := 0) (Q := fun t => 1 * (1 * (3 * t)) * 2)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (zica_je (by norm_num) (by norm_num) 6) (fun _ => rfl)
  (((((hasDerivAt_id (0 : ℝ)).const_mul 3).const_mul 1).const_mul 1).mul_const 2 |>.congr_deriv (by norm_num))
  ((((((hasDerivAt_id (0 : ℝ)).const_mul 3).const_mul 1).const_mul 1).mul_const 2).const_mul (5 * 2 / 1 * 6) |>.congr_deriv (by norm_num))

/-- Upor podaljška: 1,5 mm² = 1,5·(10⁻³)² m².
pomozno -/
theorem podaljsek {U R : ℝ} (h : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) U 10 R) : R = 17 / 75 ∧ U = 34 / 15 := by
  have r : R = 17 / 75 := by rw [(zica_R (by norm_num) (by norm_num) (by norm_num) (by norm_num) h).1]; norm_num
  exact ⟨r, by rw [h.ohm, r]; norm_num⟩
/-- pomozno -/
theorem podaljsek_je : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) (17 / 75 * 10) 10 (17 / 75) := by
  have := zica_je (ζ := 1.7 * 10 ^ (-8 : ℤ)) (l := 20) (S := 1.5 * (10 ^ (-3 : ℤ)) ^ 2) (by norm_num) (by norm_num) 10
  rwa [show (1.7 * 10 ^ (-8 : ℤ) * 20 / (1.5 * (10 ^ (-3 : ℤ)) ^ 2) : ℝ) = 17 / 75 by norm_num] at this

/-- Primer 1, korak 1: upor žice.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zica-1
besedilo: »$R = 1{,}7 \cdot 10^{-8}\,\Omega\,\mathrm{m} \cdot 20\,\mathrm{m} / 1{,}5 \cdot 10^{-6}\,\mathrm{m^2} \approx 0{,}227\,\Omega$.« -/
theorem zica_1 {U R : ℝ} (h : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) U 10 R) :
    R = 1.7 * 10 ^ (-8 : ℤ) * 20 / (1.5 * 10 ^ (-6 : ℤ)) ∧ |R - 0.227| < 0.0005 := by
  rw [(podaljsek h).1, abs_lt]; norm_num

/-- Primer 1, korak 2: padec napetosti pri toku 10 A.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zica-2
besedilo: »Po Ohmovem zakonu za žico: $U = 0{,}227\,\Omega \cdot 10\,\mathrm{A} \approx 2{,}27\,\mathrm{V}$.« -/
theorem zica_2 {U R : ℝ} (h : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) U 10 R) :
    U = R * 10 ∧ (0.227 * 10 : ℝ) = 2.27 ∧ |U - 2.27| < 0.005 := by
  refine ⟨h.ohm, by norm_num, ?_⟩
  rw [(podaljsek h).2, abs_lt]; norm_num

/-- Primer 1, korak 3: moč, ki se pretvori v toploto (UI).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zica-3
besedilo: »zato $P = (10\,\mathrm{A})^2 \cdot 0{,}227\,\Omega \approx 22{,}7\,\mathrm{W}$.« -/
theorem zica_3 {U R : ℝ} (h : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) U 10 R) :
    U * 10 = 10 ^ 2 * R ∧ (10 ^ 2 * 0.227 : ℝ) = 22.7 ∧ |U * 10 - 22.7| < 0.05 := by
  rw [(podaljsek h).1, (podaljsek h).2, abs_lt]; norm_num

/-- Primer 1, korak 4: hitrost potovanja iz I = ne₀vS.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zica-4
besedilo: »Iz $I = ne_0vS$ izrazimo hitrost: $v = I/(ne_0S) = 10\,\mathrm{A} / (8{,}5 \cdot 10^{28}\,\mathrm{m^{-3}} \cdot 1{,}6 \cdot 10^{-19}\,\mathrm{C} \cdot 1{,}5 \cdot 10^{-6}\,\mathrm{m^2}) \approx 4{,}9 \cdot 10^{-4}\,\mathrm{m/s}$.« -/
theorem zica_4 {n S v I : ℝ} (hn : n = 8.5 * 10 ^ 28) (hS : S = 1.5 * 10 ^ (-6 : ℤ)) (hI : I = 10) (h : I = n * e0 * v * S) :
    v = I / (n * e0 * S) ∧ v = 10 / (8.5 * 10 ^ 28 * (1.6 * 10 ^ (-19 : ℤ)) * (1.5 * 10 ^ (-6 : ℤ))) ∧ |v - 4.9 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) := by
  have p : n * e0 * S ≠ 0 := by rw [hn, hS, e0]; norm_num
  have e : v = I / (n * e0 * S) := by rw [eq_div_iff p, h]; ring
  have e' : v = 10 / (8.5 * 10 ^ 28 * (1.6 * 10 ^ (-19 : ℤ)) * (1.5 * 10 ^ (-6 : ℤ))) := by rw [e, hn, hS, hI, e0]
  refine ⟨e, e', ?_⟩
  rw [e', abs_lt]; constructor <;> norm_num

/-- pomozno -/
theorem hitrost_je : (10 : ℝ) = 8.5 * 10 ^ 28 * e0 * (10 / (8.5 * 10 ^ 28 * e0 * (1.5 * 10 ^ (-6 : ℤ)))) * (1.5 * 10 ^ (-6 : ℤ)) := by
  rw [e0]; norm_num

/-- Primer 1, odgovor (mm/s = 10⁻³ m/s).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#zica-odgovor
besedilo: »upor žice je približno $0{,}23\,\Omega$, padec napetosti $2{,}3\,\mathrm{V}$, na žici se sprošča okoli $23\,\mathrm{W}$ toplote; elektroni potujejo s hitrostjo le okoli $0{,}5\,\mathrm{mm/s}$.« -/
theorem zica_odgovor {U R v : ℝ} (h : Zica (1.7 * 10 ^ (-8 : ℤ)) 20 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) U 10 R)
    (hv : 10 = 8.5 * 10 ^ 28 * e0 * v * (1.5 * 10 ^ (-6 : ℤ))) :
    |R - 0.23| < 0.005 ∧ |U - 2.3| < 0.05 ∧ |U * 10 - 23| < 0.5 ∧ |v / 10 ^ (-3 : ℤ) - 0.5| < 0.05 := by
  have e := (zica_4 rfl rfl rfl hv).2.1
  rw [(podaljsek h).1, (podaljsek h).2, e, abs_lt, abs_lt, abs_lt, abs_lt]; norm_num

example := zica_1 podaljsek_je
example := zica_2 podaljsek_je
example := zica_3 podaljsek_je
example := zica_4 rfl rfl rfl hitrost_je
example := zica_odgovor podaljsek_je hitrost_je

/-! ## Primer 2: vezje z dvema viroma -/

/-- Dva vira v zunanjih vejah in upor R₃ v srednji: veje med vozliščema A in B z napetostjo UAB = φ_A − φ_B; I₁, I₂ tečeta proti A, I₃ od A. -/
structure DvaVira (U₁ U₂ R₁ R₂ R₃ I₁ I₂ I₃ UAB : ℝ) : Prop where
  vozlisce : Vozlisce [I₁, I₂] [I₃]
  leva : UAB = U₁ - R₁ * I₁
  desna : UAB = U₂ - R₂ * I₂
  srednja : UAB = R₃ * I₃

/-- pomozno -/
theorem dva_je : DvaVira 12 6.0 2.0 4.0 6.0 (21 / 11) (-6 / 11) (15 / 11) (90 / 11) :=
  ⟨by simp only [Vozlisce, List.sum_cons, List.sum_nil]; norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 2, obrazci: iz napetosti posameznih vej sledita zančna zakona za levo in desno zanko skozi srednjo vejo.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#obrazci-2
besedilo: »Vozlišče: $I_1 + I_2 = I_3$. Zanki: $U_1 = R_1I_1 + R_3I_3$, $U_2 = R_2I_2 + R_3I_3$.« -/
theorem obrazci_2 {U₁ U₂ R₁ R₂ R₃ I₁ I₂ I₃ UAB : ℝ} (h : DvaVira U₁ U₂ R₁ R₂ R₃ I₁ I₂ I₃ UAB) :
    I₁ + I₂ = I₃ ∧ Zanka [U₁] [R₁ * I₁, R₃ * I₃] ∧ Zanka [U₂] [R₂ * I₂, R₃ * I₃] ∧ U₁ = R₁ * I₁ + R₃ * I₃ ∧ U₂ = R₂ * I₂ + R₃ * I₃ := by
  have v := h.vozlisce
  simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero] at v
  have a : U₁ = R₁ * I₁ + R₃ * I₃ := by linarith [h.leva, h.srednja]
  have b : U₂ = R₂ * I₂ + R₃ * I₃ := by linarith [h.desna, h.srednja]
  refine ⟨v, ?_, ?_, a, b⟩ <;> simp only [Zanka, List.sum_cons, List.sum_nil, add_zero] <;> assumption

example := obrazci_2 dva_je

/-- Primer 2, korak 2: zančni enačbi s podatki naloge.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kirchhoff-2
besedilo: »Leva zanka: $12 = 2I_1 + 6I_3$. Desna zanka: $6 = 4I_2 + 6I_3$ (tokovi v A« -/
theorem kirchhoff_2 {I₁ I₂ I₃ UAB : ℝ} (h : DvaVira 12 6.0 2.0 4.0 6.0 I₁ I₂ I₃ UAB) : 12 = 2 * I₁ + 6 * I₃ ∧ 6 = 4 * I₂ + 6 * I₃ := by
  have k := obrazci_2 h
  constructor <;> linarith [k.2.2.2.1, k.2.2.2.2]

/-- Primer 2, korak 3: izražena tokova, enačba za I₃ in njena rešitev.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kirchhoff-3
besedilo: »Iz zank: $I_1 = 6 - 3I_3$ in $I_2 = 1{,}5 - 1{,}5\,I_3$. Vstavimo v vozliščno enačbo: $7{,}5 - 4{,}5\,I_3 = I_3$, torej $I_3 = 7{,}5/5{,}5 = 15/11 \approx 1{,}36\,\mathrm{A}$.« -/
theorem kirchhoff_3 {I₁ I₂ I₃ UAB : ℝ} (h : DvaVira 12 6.0 2.0 4.0 6.0 I₁ I₂ I₃ UAB) :
    I₁ = 6 - 3 * I₃ ∧ I₂ = 1.5 - 1.5 * I₃ ∧ 7.5 - 4.5 * I₃ = I₃ ∧ I₃ = 7.5 / 5.5 ∧ I₃ = 15 / 11 ∧ |I₃ - 1.36| < 0.005 := by
  obtain ⟨a, b⟩ := kirchhoff_2 h
  have v := (obrazci_2 h).1
  have c : I₃ = 15 / 11 := by linarith
  refine ⟨by linarith, by linarith, by linarith, by rw [c]; norm_num, c, by rw [c, abs_lt]; norm_num⟩

/-- Primer 2, korak 4: tokova I₁ in I₂; to je edina rešitev sistema treh enačb.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kirchhoff-4
besedilo: »$I_1 = 6 - 3 \cdot 15/11 = 21/11 \approx 1{,}91\,\mathrm{A}$, $I_2 = 1{,}5 - 1{,}5 \cdot 15/11 = -6/11 \approx -0{,}55\,\mathrm{A}$.« -/
theorem kirchhoff_4 (I₁ I₂ I₃ : ℝ) : (I₁ + I₂ = I₃ ∧ 12 = 2 * I₁ + 6 * I₃ ∧ 6 = 4 * I₂ + 6 * I₃) ↔
    I₃ = 15 / 11 ∧ (I₁ = 6 - 3 * (15 / 11) ∧ I₁ = 21 / 11 ∧ |I₁ - 1.91| < 0.005) ∧
      (I₂ = 1.5 - 1.5 * (15 / 11) ∧ I₂ = -6 / 11 ∧ |I₂ - -0.55| < 0.005) := by
  constructor
  · rintro ⟨a, b, c⟩
    have e : I₃ = 15 / 11 := by linarith
    have f : I₁ = 21 / 11 := by linarith
    have g : I₂ = -6 / 11 := by linarith
    rw [e, f, g, abs_lt, abs_lt]; norm_num
  · rintro ⟨e, ⟨-, f, -⟩, -, g, -⟩
    rw [e, f, g]; norm_num

/-- Primer 2, korak 5: preizkus in napetost med A in B.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kirchhoff-5
besedilo: »Preizkus: $1{,}91 - 0{,}55 = 1{,}36$ ✓. Napetost med $A$ in $B$ je $R_3I_3 \approx 8{,}18\,\mathrm{V}$.« -/
theorem kirchhoff_5 {I₁ I₂ I₃ UAB : ℝ} (h : DvaVira 12 6.0 2.0 4.0 6.0 I₁ I₂ I₃ UAB) :
    (1.91 - 0.55 : ℝ) = 1.36 ∧ I₁ + I₂ = I₃ ∧ UAB = 6.0 * I₃ ∧ |UAB - 8.18| < 0.005 := by
  refine ⟨by norm_num, (obrazci_2 h).1, h.srednja, ?_⟩
  rw [h.srednja, (kirchhoff_3 h).2.2.2.2.1, abs_lt]; norm_num

/-- Primer 2, odgovor: I₁ > 0, I₃ > 0, I₂ < 0; močnejši vir oddaja moč, šibkejši jo prejema (moč U₂I₂ < 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kirchhoff-odgovor
besedilo: »v levi veji teče $1{,}91\,\mathrm{A}$ proti $A$, v srednji $1{,}36\,\mathrm{A}$ navzdol, v desni pa $0{,}55\,\mathrm{A}$ v nasprotni smeri, kot smo jo izbrali, torej skozi šibkejši vir od $+$ proti $-$: močnejši vir šibkejšega polni.« -/
theorem kirchhoff_odgovor {I₁ I₂ I₃ UAB : ℝ} (h : DvaVira 12 6.0 2.0 4.0 6.0 I₁ I₂ I₃ UAB) :
    (0 < I₁ ∧ |I₁ - 1.91| < 0.005) ∧ (0 < I₃ ∧ |I₃ - 1.36| < 0.005) ∧ (I₂ < 0 ∧ |-I₂ - 0.55| < 0.005) ∧ 0 < 12 * I₁ ∧ 6.0 * I₂ < 0 := by
  have k := (kirchhoff_4 I₁ I₂ I₃).1 ⟨(obrazci_2 h).1, kirchhoff_2 h⟩
  rw [k.1, k.2.1.2.1, k.2.2.2.1, abs_lt, abs_lt, abs_lt]; norm_num

example := kirchhoff_2 dva_je
example := kirchhoff_3 dva_je
example := kirchhoff_5 dva_je
example := kirchhoff_odgovor dva_je

/-! ## Primer 3: počasen model membrane -/

/-- Primer 3, obrazci: polnjenje praznega kondenzatorja in energija polnega (Q = CU_g), kot delo ∫(q/C) dq.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#obrazci-3
besedilo: »$\tau = RC$, $U_C(t) = U_g(1 - e^{-t/\tau})$, $I(t) = \dfrac{U_g}{R}e^{-t/\tau}$, $W = \tfrac{1}{2}CU_g^2$« -/
theorem obrazci_3 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    (∀ t, 0 ≤ t → Q t / C = Ug * (1 - exp (-t / (R * C))) ∧ I t = Ug / R * exp (-t / (R * C))) ∧
      ∫ q in (0 : ℝ)..(C * Ug), q / C = 1 / 2 * C * Ug ^ 2 := by
  refine ⟨fun t ht => ⟨(polni hR hC h ht).2.2, (polni hR hC h ht).2.1⟩, ?_⟩
  rw [energija_int]; field_simp

example := (obrazci_3 one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).1 1 (by norm_num)

/-- Primer 3, korak 1: časovna konstanta (100 kΩ, 47 µF).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-1
besedilo: »$\tau = 1{,}0 \cdot 10^5\,\Omega \cdot 4{,}7 \cdot 10^{-5}\,\mathrm{F} = 4{,}7\,\mathrm{s}$.« -/
theorem model_1 : (100 * 10 ^ 3 * (47 * 10 ^ (-6 : ℤ)) : ℝ) = 1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) ∧
    (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) : ℝ) = 4.7 := by norm_num

/-- Čas, ko je na kondenzatorju 5,0 V.
pomozno -/
theorem cas_5 {R : ℝ} (hR : 0 < R) {Q I : ℝ → ℝ} (h : RC R (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) {t : ℝ} (ht : 0 ≤ t) :
    (Q t / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 ↔ exp (-t / (R * (4.7 * 10 ^ (-5 : ℤ)))) = 4 / 9) ∧
      (Q t / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 ↔ t = R * (4.7 * 10 ^ (-5 : ℤ)) * log (9 / 4)) := by
  have hC : (0 : ℝ) < 4.7 * 10 ^ (-5 : ℤ) := by positivity
  have a : Q t / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 ↔ exp (-t / (R * (4.7 * 10 ^ (-5 : ℤ)))) = 4 / 9 := by
    rw [(polni hR hC h ht).2.2]; constructor <;> intro k <;> norm_num at k ⊢ <;> linarith
  refine ⟨a, a.trans ?_⟩
  have d := doseg (τ := R * (4.7 * 10 ^ (-5 : ℤ))) (p := 5 / 9) (t := t) (by positivity) (by norm_num)
  rw [show (1 / (1 - 5 / 9) : ℝ) = 9 / 4 by norm_num] at d
  rw [← d]; constructor <;> intro k <;> linarith

/-- pomozno -/
theorem model_je : RC (1.0 * 10 ^ 5) (4.7 * 10 ^ (-5 : ℤ)) 9.0 0
    (fun t => 4.7 * 10 ^ (-5 : ℤ) * 9.0 + (0 - 4.7 * 10 ^ (-5 : ℤ) * 9.0) * exp (-t / (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)))))
    (fun t => (9.0 - 0 / (4.7 * 10 ^ (-5 : ℤ))) / (1.0 * 10 ^ 5) * exp (-t / (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ))))) := rc_je (by norm_num) (by norm_num) 9.0 0

/-- Primer 3, korak 2: napetost 5,0 V je dosežena natanko ob t₁ = τ ln(9/4) ≈ 3,8 s.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-2
besedilo: »Iz $5{,}0 = 9{,}0\,(1 - e^{-t_1/\tau})$ sledi $e^{-t_1/\tau} = 4/9$, torej $t_1 = \tau\ln(9/4) = 4{,}7\,\mathrm{s} \cdot 0{,}811 \approx 3{,}8\,\mathrm{s}$.« -/
theorem model_2 {Q I : ℝ → ℝ} (h : RC (1.0 * 10 ^ 5) (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) {t₁ : ℝ} (ht : 0 ≤ t₁) :
    (Q t₁ / (4.7 * 10 ^ (-5 : ℤ)) = 9.0 * (1 - exp (-t₁ / 4.7))) ∧ (5.0 = 9.0 * (1 - exp (-t₁ / 4.7)) ↔ exp (-t₁ / 4.7) = 4 / 9) ∧
      (5.0 = 9.0 * (1 - exp (-t₁ / 4.7)) ↔ t₁ = 4.7 * log (9 / 4)) ∧ |log (9 / 4) - 0.811| < 0.0005 ∧ |4.7 * log (9 / 4) - 3.8| < 0.05 := by
  have τ : (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) : ℝ) = 4.7 := model_1.2
  have p := (polni (by norm_num) (by norm_num) h ht).2.2
  have k := cas_5 (by norm_num) h ht
  rw [p, τ] at k
  rw [τ] at p
  obtain ⟨a, b⟩ := ln_94
  refine ⟨p, by rw [eq_comm]; exact k.1, by rw [eq_comm]; exact k.2, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 3, korak 3: začetni tok 90 µA, ob t₁ (napetost 5,0 V) 40 µA.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-3
besedilo: »Začetni tok je $U_g/R = 9{,}0\,\mathrm{V}/1{,}0 \cdot 10^5\,\Omega = 90\,\mu\mathrm{A}$. Ob $t_1$: $I = 90\,\mu\mathrm{A} \cdot 4/9 = 40\,\mu\mathrm{A}$.« -/
theorem model_3 {Q I : ℝ → ℝ} (h : RC (1.0 * 10 ^ 5) (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) {t₁ : ℝ} (ht : 0 ≤ t₁)
    (h5 : Q t₁ / (4.7 * 10 ^ (-5 : ℤ)) = 5.0) :
    I 0 = 9.0 / (1.0 * 10 ^ 5) ∧ I 0 = 90 * 10 ^ (-6 : ℤ) ∧ I t₁ = I 0 * (4 / 9) ∧ I t₁ = 40 * 10 ^ (-6 : ℤ) := by
  have i := (ob_priklopu (by norm_num) (by norm_num) (by norm_num) h).2.2.1
  have e := (cas_5 (by norm_num) h ht).1.1 h5
  have j := (polni (by norm_num) (by norm_num) h ht).2.1
  rw [e] at j
  rw [i, j]; norm_num

/-- Primer 3, korak 4: preizkus z zančnim zakonom.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-4
besedilo: »Preizkus z zančnim zakonom: $RI + U_C = 10^5\,\Omega \cdot 40 \cdot 10^{-6}\,\mathrm{A} + 5{,}0\,\mathrm{V} = 4{,}0\,\mathrm{V} + 5{,}0\,\mathrm{V} = 9{,}0\,\mathrm{V}$ ✓.« -/
theorem model_4 {Q I : ℝ → ℝ} (h : RC (1.0 * 10 ^ 5) (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) {t₁ : ℝ} (ht : 0 ≤ t₁)
    (h5 : Q t₁ / (4.7 * 10 ^ (-5 : ℤ)) = 5.0) :
    1.0 * 10 ^ 5 * I t₁ + Q t₁ / (4.7 * 10 ^ (-5 : ℤ)) = 10 ^ 5 * (40 * 10 ^ (-6 : ℤ)) + 5.0 ∧
      (10 ^ 5 * (40 * 10 ^ (-6 : ℤ)) + 5.0 : ℝ) = 4.0 + 5.0 ∧ (4.0 + 5.0 : ℝ) = 9.0 := by
  rw [h5, (model_3 h ht h5).2.2.2]; norm_num

/-- pomozno -/
theorem t1_je : (fun t : ℝ => 4.7 * 10 ^ (-5 : ℤ) * 9.0 + (0 - 4.7 * 10 ^ (-5 : ℤ) * 9.0) * exp (-t / (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)))))
    (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) * log (9 / 4)) / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 :=
  (cas_5 (by norm_num) model_je (by have := ln_94.1; positivity)).2.2 rfl
/-- pomozno -/
theorem t1_poz : 0 ≤ 1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) * log (9 / 4) := by
  have : 0 < log (9 / 4) := by have := ln_94.1; linarith
  positivity

example := model_2 model_je t1_poz
example := model_3 model_je t1_poz t1_je
example := model_4 model_je t1_poz t1_je

/-- Primer 3, korak 5: pri uporu R' je napetost 5,0 V dosežena ob 10 s natanko, ko je R' = 10/(C ln(9/4)); čas je sorazmeren z R.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-5
besedilo: »$t_1 = RC\ln(9/4)$ je sorazmeren z $R$, zato za $t_1' = 10\,\mathrm{s}$ potrebujemo $R' = \dfrac{t_1'}{C\ln(9/4)} = \dfrac{10\,\mathrm{s}}{4{,}7 \cdot 10^{-5}\,\mathrm{F} \cdot 0{,}811} \approx 2{,}6 \cdot 10^5\,\Omega$.« -/
theorem model_5 {R' : ℝ} (hR : 0 < R') {Q I : ℝ → ℝ} (h : RC R' (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) :
    (∀ t, 0 ≤ t → (Q t / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 ↔ t = R' * (4.7 * 10 ^ (-5 : ℤ)) * log (9 / 4))) ∧
      (Q 10 / (4.7 * 10 ^ (-5 : ℤ)) = 5.0 ↔ R' = 10 / (4.7 * 10 ^ (-5 : ℤ) * log (9 / 4))) ∧
      |10 / (4.7 * 10 ^ (-5 : ℤ) * log (9 / 4)) - 2.6 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧
      |(10 / (4.7 * 10 ^ (-5 : ℤ) * 0.811) : ℝ) - 2.6 * 10 ^ 5| < 0.05 * 10 ^ 5 := by
  obtain ⟨a, b⟩ := ln_94
  have l : 0 < log (9 / 4) := by linarith
  have p : 0 < 4.7 * 10 ^ (-5 : ℤ) * log (9 / 4) := by positivity
  refine ⟨fun t ht => (cas_5 hR h ht).2, ?_, ?_, by rw [abs_lt]; norm_num⟩
  · rw [(cas_5 hR h (by norm_num)).2, eq_div_iff p.ne', mul_assoc, eq_comm]
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
    constructor <;> norm_num <;> linarith

example := (model_5 (R' := 1.0 * 10 ^ 5) (by norm_num) model_je).1 1 (by norm_num)

/-- Primer 3, korak 6: energija polnega kondenzatorja.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-6
besedilo: »$W = \tfrac{1}{2} \cdot 4{,}7 \cdot 10^{-5}\,\mathrm{F} \cdot (9{,}0\,\mathrm{V})^2 \approx 1{,}9 \cdot 10^{-3}\,\mathrm{J}$.« -/
theorem model_6 : ∫ q in (0 : ℝ)..(4.7 * 10 ^ (-5 : ℤ) * 9.0), q / (4.7 * 10 ^ (-5 : ℤ)) = 1 / 2 * (4.7 * 10 ^ (-5 : ℤ)) * 9.0 ^ 2 ∧
    |(1 / 2 * (4.7 * 10 ^ (-5 : ℤ)) * 9.0 ^ 2 : ℝ) - 1.9 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  refine ⟨(obrazci_3 (by norm_num) (by norm_num) model_je).2, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#model-odgovor
besedilo: »časovna konstanta je $4{,}7\,\mathrm{s}$; napetost $5{,}0\,\mathrm{V}$ doseže po približno $3{,}8\,\mathrm{s}$, ko teče tok $40\,\mu\mathrm{A}$; napolnjen kondenzator hrani približno $1{,}9\,\mathrm{mJ}$ energije. Za $10\,\mathrm{s}$ bi potrebovala upor okoli $260\,\mathrm{k}\Omega$.« -/
theorem model_odgovor {Q I : ℝ → ℝ} (h : RC (1.0 * 10 ^ 5) (4.7 * 10 ^ (-5 : ℤ)) 9.0 0 Q I) {t₁ : ℝ} (ht : 0 ≤ t₁)
    (h5 : Q t₁ / (4.7 * 10 ^ (-5 : ℤ)) = 5.0) :
    (1.0 * 10 ^ 5 * (4.7 * 10 ^ (-5 : ℤ)) : ℝ) = 4.7 ∧ |t₁ - 3.8| < 0.05 ∧ I t₁ = 40 * 10 ^ (-6 : ℤ) ∧
      |(∫ q in (0 : ℝ)..(4.7 * 10 ^ (-5 : ℤ) * 9.0), q / (4.7 * 10 ^ (-5 : ℤ))) / 10 ^ (-3 : ℤ) - 1.9| < 0.05 ∧
      |10 / (4.7 * 10 ^ (-5 : ℤ) * log (9 / 4)) / 10 ^ 3 - 260| < 5 := by
  have k := (cas_5 (by norm_num) h ht).2.1 h5
  rw [model_1.2] at k
  refine ⟨model_1.2, by rw [k]; exact (model_2 h ht).2.2.2.2, (model_3 h ht h5).2.2.2, by rw [model_6.1, abs_lt]; norm_num, ?_⟩
  have := abs_lt.1 (model_5 (by norm_num) h).2.2.1
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := model_odgovor model_je t1_poz t1_je

/-! ## Primer 4: praznjenje -/

/-- Primer 4, obrazca: napetost pri praznjenju z začetno napetostjo U₀ (Q₀ = CU₀).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#obrazci-4
besedilo: »$\tau = RC$, $U_C(t) = U_0\,e^{-t/\tau}$« -/
theorem obrazci_4 {R C U₀ : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C 0 (C * U₀) Q I) :
    ∀ t, 0 ≤ t → Q t / C = U₀ * exp (-t / (R * C)) := fun t ht => by
  rw [(prazni hR hC h ht).2.2, mul_div_cancel_left₀ _ hC.ne']

example := obrazci_4 one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 0 (2 * 3)) 1 (by norm_num)

/-- Primer 4, korak 1: časovna konstanta.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#praznjenje-1
besedilo: »$\tau = 2{,}2 \cdot 10^5\,\Omega \cdot 1{,}0 \cdot 10^{-5}\,\mathrm{F} = 2{,}2\,\mathrm{s}$.« -/
theorem praznjenje_1 : (220 * 10 ^ 3 * (10 * 10 ^ (-6 : ℤ)) : ℝ) = 2.2 * 10 ^ 5 * (1.0 * 10 ^ (-5 : ℤ)) ∧
    (2.2 * 10 ^ 5 * (1.0 * 10 ^ (-5 : ℤ)) : ℝ) = 2.2 := by norm_num

/-- Primer 4, korak 2: velikost toka je U_C/R in napetost pojema eksponentno (za vsako praznjenje); t/τ ≈ 1,36.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#praznjenje-2
besedilo: »Tok praznjenja $I = U_C/R$ je sorazmeren z napetostjo, zato napetost pojema eksponentno. Razmerje v eksponentu: $t/\tau = 3{,}0/2{,}2 \approx 1{,}36$.« -/
theorem praznjenje_2 {R C U₀ : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C 0 (C * U₀) Q I) :
    (∀ t, 0 ≤ t → -I t = Q t / C / R ∧ Q t / C = U₀ * exp (-t / (R * C))) ∧ |(3.0 / 2.2 : ℝ) - 1.36| < 0.005 := by
  refine ⟨fun t ht => ⟨?_, obrazci_4 hR hC h t ht⟩, by rw [abs_lt]; norm_num⟩
  rw [eq_div_iff hR.ne']; linarith [h.zanka t ht]

example := (praznjenje_2 one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 0 (2 * 3))).1 1 (by norm_num)

/-- pomozno -/
theorem exp_36 : 0.2555 < exp (-3.0 / 2.2) ∧ exp (-3.0 / 2.2) < 0.2565 := by
  have a := exp_meji (x := 3 / 4.4) (by norm_num) (by norm_num)
  have e : exp (-3.0 / 2.2) = (exp (3 / 4.4) ^ 2)⁻¹ := by
    rw [← Real.exp_nat_mul, ← Real.exp_neg]; congr 1; norm_num
  have p : 0 < exp (3 / 4.4) := exp_pos _
  rw [e]
  constructor
  · rw [lt_inv_comm₀ (by norm_num) (by positivity)]
    exact lt_of_le_of_lt (pow_le_pow_left₀ p.le a.2 2) (by norm_num)
  · rw [inv_lt_comm₀ (by positivity) (by norm_num)]
    exact lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) a.1 2)

/-- Primer 4, odgovor: napetost po 3,0 s je ≈ 3,1 V; ostalo je okoli 26 % (manj kot e⁻¹ ≈ 37 %, ker je t > τ).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#praznjenje-3
besedilo: »Ker je $3{,}0\,\mathrm{s}$ nekaj več kot $\tau$, je ostalo manj kot $37\,\%$ začetne napetosti, okoli $26\,\%$.« -/
theorem praznjenje_3 {Q I : ℝ → ℝ} (h : RC (2.2 * 10 ^ 5) (1.0 * 10 ^ (-5 : ℤ)) 0 (1.0 * 10 ^ (-5 : ℤ) * 12) Q I) :
    Q 3.0 / (1.0 * 10 ^ (-5 : ℤ)) = 12 * exp (-3.0 / 2.2) ∧ |Q 3.0 / (1.0 * 10 ^ (-5 : ℤ)) - 3.1| < 0.05 ∧ (2.2 : ℝ) < 3.0 ∧
      exp (-3.0 / 2.2) < exp (-1) ∧ |exp (-1) - 0.37| < 0.005 ∧ |exp (-3.0 / 2.2) - 0.26| < 0.005 := by
  have e := obrazci_4 (by norm_num) (by norm_num) h 3.0 (by norm_num)
  rw [praznjenje_1.2] at e
  obtain ⟨a, b⟩ := exp_36
  obtain ⟨c, d⟩ := e_ena
  refine ⟨e, ?_, by norm_num, by linarith, ?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

example := praznjenje_3 (rc_je (by norm_num) (by norm_num) 0 _)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: 4 Ω in 12 Ω vzporedno: seštejejo se obratne vrednosti, izid 3 Ω in ne vsota 16 Ω.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#napaka-vzporedno
besedilo: »Seštevajo se obratne vrednosti. Upora $4\,\Omega$ in $12\,\Omega$ vzporedno dasta $3\,\Omega$, ne $16\,\Omega$.« -/
theorem napaka_vzporedno {I : Fin 2 → ℝ} {U Is Rn : ℝ} (h : Vzp (![4, 12]) I U Is Rn) (hU : U ≠ 0) :
    1 / Rn = 1 / 4 + 1 / 12 ∧ Rn = 3 ∧ (4 + 12 : ℝ) = 16 ∧ Rn ≠ 16 := by
  obtain ⟨a, b⟩ := vzp_dva h hU (by norm_num)
  have c : Rn = 3 := by rw [b]; norm_num
  exact ⟨a, c, by norm_num, by rw [c]; norm_num⟩

example := napaka_vzporedno (vzp_je (by norm_num) (by norm_num) 12) (by norm_num)

/-- pomozno -/
theorem ln2 : 0.685 < log 2 ∧ log 2 < 0.695 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  constructor <;> linarith

/-- Pogosta napaka: po času τ je delež 1 − e⁻¹ ≈ 63 %, ne ½ in ne 1; polovica je dosežena natanko ob τ ln 2 ≈ 0,69 τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#napolnjenost
besedilo: »Po času $\tau$ je kondenzator napolnjen do $63\,\%$, ne do polovice in ne do konca. Polovico doseže po $\tau\ln 2 \approx 0{,}69\,\tau$.« -/
theorem napolnjenost {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    |Q (R * C) / (C * Ug) - 0.63| < 0.005 ∧ Q (R * C) / (C * Ug) ≠ 1 / 2 ∧ Q (R * C) / (C * Ug) ≠ 1 ∧
      (∀ t, 0 ≤ t → (Q t / (C * Ug) = 1 / 2 ↔ t = R * C * log 2)) ∧ |log 2 - 0.69| < 0.005 := by
  have hτ : 0 < R * C := by positivity
  have hq : 0 < C * Ug := by positivity
  have f : ∀ t, 0 ≤ t → Q t / (C * Ug) = 1 - exp (-t / (R * C)) := fun t ht => by
    rw [(polni hR hC h ht).1, mul_div_cancel_left₀ _ hq.ne']
  obtain ⟨a, b⟩ := e_ena
  obtain ⟨c, d⟩ := ln2
  rw [f _ hτ.le, neg_div, div_self hτ.ne']
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith, fun t ht => ?_, by rw [abs_lt]; constructor <;> linarith⟩
  rw [f t ht, doseg hτ (by norm_num), show (1 / (1 - 1 / 2) : ℝ) = 2 by norm_num]

example := (napolnjenost one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).2.2.2.1 1 (by norm_num)

/-- Pogosta napaka: kΩ = 10³ Ω, µF = 10⁻⁶ F, ms = 10⁻³ s.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#enote-tau
besedilo: »$1\,\mathrm{k}\Omega \cdot 1\,\mu\mathrm{F} = 1\,\mathrm{ms}$.« -/
theorem enote_tau : (1 * 10 ^ 3 * (1 * 10 ^ (-6 : ℤ)) : ℝ) = 1 * 10 ^ (-3 : ℤ) := by norm_num

/-- Povzetek: naboj nosilcev iz valja dolžine vt, njegov odvod je tok; tok na presek je j = I/S = ne₀v.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-tok
besedilo: »Tok $I = \mathrm{d}Q/\mathrm{d}t$, mikroskopsko $I = ne_0vS$; gostota toka $j = I/S$.« -/
theorem povzetek_tok {n e₀ v S j : ℝ} (hS : S ≠ 0) {Q I : ℝ → ℝ} (hQ : ∀ t, Q t = n * (S * (v * t)) * e₀) (hI : ∀ t, I t = deriv Q t) :
    ∀ t, I t = n * e₀ * v * S ∧ (j = I t / S ↔ j = n * e₀ * v) := by
  intro t
  have d : HasDerivAt Q (n * e₀ * v * S) t := by
    rw [show Q = fun t => n * e₀ * v * S * t by funext t; rw [hQ]; ring]
    simpa using (hasDerivAt_id t).const_mul (n * e₀ * v * S)
  have e : I t = n * e₀ * v * S := by rw [hI, d.deriv]
  exact ⟨e, by rw [e, mul_div_cancel_right₀ _ hS]⟩

example := povzetek_tok (n := 1) (e₀ := 2) (v := 3) (S := 4) (j := 6) (by norm_num) (Q := fun t => 1 * (4 * (3 * t)) * 2) (fun _ => rfl) (fun _ => rfl)

/-- Povzetek: upor žice in moč na uporu.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-ohm
besedilo: »upor žice $R = \zeta l/S$, moč $P = UI = I^2R$.« -/
theorem povzetek_ohm {ζ l S U I R P t : ℝ} {Q : ℝ → ℝ} (hζ : ζ ≠ 0) (hl : l ≠ 0) (hS : S ≠ 0) (hI : I ≠ 0) (h : Zica ζ l S U I R)
    (hQ : HasDerivAt Q I t) (hP : HasDerivAt (fun t => U * Q t) P t) : R = ζ * l / S ∧ P = U * I ∧ P = I ^ 2 * R := by
  have e : P = U * I := hP.unique (hQ.const_mul U)
  exact ⟨(zica_R hζ hl hS hI h).1, e, by rw [e, h.ohm]; ring⟩

example := povzetek_ohm (ζ := 5) (l := 2) (S := 1) (I := 6) (P := 5 * 2 / 1 * 6 * 6) (t := 0) (Q := fun t => 6 * t)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (zica_je (by norm_num) (by norm_num) 6)
  (by simpa using (hasDerivAt_id (0 : ℝ)).const_mul 6) ((((hasDerivAt_id (0 : ℝ)).const_mul 6).const_mul (5 * 2 / 1 * 6)).congr_deriv (by norm_num))

/-- Povzetek: napetost na sponkah realnega vira iz zančnega zakona; manjša je od gonilne, ko teče tok.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-vir
besedilo: »Realni vir: $U = U_g - IR_n$.« -/
theorem povzetek_vir {Ug Rn R I U : ℝ} (h : Vir Ug Rn R I U) (hn : 0 < Rn) (hI : 0 < I) : U = Ug - I * Rn ∧ U < Ug := by
  have e := (vir_vse h).1
  exact ⟨e, by rw [e]; linarith [mul_pos hI hn]⟩

example := povzetek_vir (vir_je (Ug := 9) (Rn := 0.5) (R := 4) (by norm_num)) (by norm_num) (by norm_num)

/-- Povzetek: vezavi poljubno mnogo uporov.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-vezavi
besedilo: »Zaporedno: $R = \sum R_k$; vzporedno: $1/R = \sum 1/R_k$.« -/
theorem povzetek_vezavi {n : ℕ} {R I U' : Fin n → ℝ} {U Is Rv I' Us Rz : ℝ} (hz : Zap R U' I' Us Rz) (hI : I' ≠ 0) (hv : Vzp R I U Is Rv) (hU : U ≠ 0) :
    Rz = ∑ k, R k ∧ 1 / Rv = ∑ k, 1 / R k :=
  ⟨vsota_c hz.vsak hz.vsota hz.skupaj hI, vsota_r hv.vsak hv.vsota hv.skupaj hU⟩

example := povzetek_vezavi (zap_je 6 3 2) (by norm_num) (vzp_je (a := 6) (b := 3) (by norm_num) (by norm_num) 12) (by norm_num)

/-- Povzetek: vozliščni zakon iz stalnega naboja v vozlišču, zančni iz vrnitve na isti potencial.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-kirchhoff
besedilo: »Kirchhoff: v vozlišču $\sum I = 0$ (ohranitev naboja), v zanki $\sum U_g = \sum RI$ (ohranitev energije).« -/
theorem povzetek_kirchhoff {m : ℕ} (J : Fin m → ℝ) (q : ℝ → ℝ) (q₀ : ℝ) (stalen : ∀ t, q t = q₀) {t : ℝ} (h : HasDerivAt q (∑ i, J i) t)
    (n : ℕ) (φ Ug R I : ℕ → ℝ) (element : ∀ k, k < n → φ (k + 1) - φ k = Ug k - R k * I k) (obhod : φ n = φ 0) :
    ∑ i, J i = 0 ∧ ∑ k ∈ Finset.range n, Ug k = ∑ k ∈ Finset.range n, R k * I k :=
  ⟨h.unique (by rw [show q = fun _ => q₀ from funext stalen]; exact hasDerivAt_const t q₀), zancni n φ Ug R I element obhod⟩

example := povzetek_kirchhoff (![1, 2, -3]) (fun _ => 5) 5 (fun _ => rfl) (t := 0)
  ((hasDerivAt_const (0 : ℝ) (5 : ℝ)).congr_deriv (by simp [Fin.sum_univ_three]; norm_num)) 2 (fun k => if k = 1 then 6 else 0)
  (fun k => if k = 0 then 6 else 0) (fun k => if k = 0 then 0 else 3) (fun _ => 2) (fun k hk => by interval_cases k <;> norm_num) (by norm_num)

/-- Povzetek: polnjenje, praznjenje, sorazmernost toka z e^(−t/τ) in energija.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#povzetek-rc
besedilo: »RC vezje: $\tau = RC$; polnjenje $U_C = U_g(1 - e^{-t/\tau})$, praznjenje $U_C = U_0e^{-t/\tau}$, tok $I \propto e^{-t/\tau}$; energija $W = \tfrac{1}{2}CU^2$.« -/
theorem povzetek_rc {R C Ug U₀ : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I Qp Ip : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hp : RC R C 0 (C * U₀) Qp Ip) :
    (∀ t, 0 ≤ t → Q t / C = Ug * (1 - exp (-t / (R * C))) ∧ Qp t / C = U₀ * exp (-t / (R * C)) ∧ I t = I 0 * exp (-t / (R * C)) ∧
      Ip t = Ip 0 * exp (-t / (R * C))) ∧ ∀ U, ∫ q in (0 : ℝ)..(C * U), q / C = 1 / 2 * C * U ^ 2 := by
  refine ⟨fun t ht => ⟨(polni hR hC h ht).2.2, obrazci_4 hR hC hp t ht, ?_, ?_⟩, fun U => by rw [energija_int]; field_simp⟩
  · rw [(polni hR hC h ht).2.1, (polni hR hC h le_rfl).2.1]; simp
  · rw [(prazni hR hC hp ht).2.1, (prazni hR hC hp le_rfl).2.1]; simp

example := (povzetek_rc one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (rc_je (R := 1) (C := 2) one_pos two_pos 0 (2 * 3))).1 1 (by norm_num)

/-! ## Naloga 1: kondenzator z vzporednim uporom -/

/-- Vir Ug prek R₁ na vzporedno vezavo R₂ in praznega kondenzatorja C: vozliščni zakon, dve zanki, dQ/dt = C·dU/dt = I_C. -/
structure DvaUpora (R₁ R₂ C Ug : ℝ) (U I₁ I₂ Ic : ℝ → ℝ) : Prop where
  vozlisce : ∀ t, 0 ≤ t → Vozlisce [I₁ t] [I₂ t, Ic t]
  zanka₁ : ∀ t, 0 ≤ t → Zanka [Ug] [R₁ * I₁ t, U t]
  zanka₂ : ∀ t, 0 ≤ t → U t = R₂ * I₂ t
  naboj : ∀ t, 0 ≤ t → HasDerivWithinAt (fun t => C * U t) (Ic t) (Set.Ici 0) t
  prazen : U 0 = 0

/-- Vezje je enakovredno RC vezju z U_∞ = U_gR₂/(R₁+R₂) in R_p = R₁R₂/(R₁+R₂).
pomozno -/
theorem dva_rc {R₁ R₂ C Ug : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hC : 0 < C) {U I₁ I₂ Ic : ℝ → ℝ} (h : DvaUpora R₁ R₂ C Ug U I₁ I₂ Ic) :
    RC (R₁ * R₂ / (R₁ + R₂)) C (Ug * (R₂ / (R₁ + R₂))) 0 (fun t => C * U t) Ic ∧
      ∀ t, 0 ≤ t → I₁ t = (Ug - U t) / R₁ ∧ I₂ t = U t / R₂ ∧ Ic t = (Ug - U t) / R₁ - U t / R₂ := by
  have k : ∀ t, 0 ≤ t → I₁ t = (Ug - U t) / R₁ ∧ I₂ t = U t / R₂ ∧ Ic t = (Ug - U t) / R₁ - U t / R₂ := fun t ht => by
    have a := h.vozlisce t ht
    have b := h.zanka₁ t ht
    simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b
    have e1 : I₁ t = (Ug - U t) / R₁ := by rw [eq_div_iff h1.ne']; linarith
    have e2 : I₂ t = U t / R₂ := by rw [eq_div_iff h2.ne', h.zanka₂ t ht]; ring
    exact ⟨e1, e2, by rw [← e1, ← e2]; linarith⟩
  refine ⟨⟨fun t ht => ?_, h.naboj, by rw [h.prazen, mul_zero]⟩, k⟩
  rw [(k t ht).2.2]; field_simp; ring

/-- pomozno -/
theorem dva_vse {R₁ R₂ C Ug : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hC : 0 < C) {U I₁ I₂ Ic : ℝ → ℝ} (h : DvaUpora R₁ R₂ C Ug U I₁ I₂ Ic) {t : ℝ} (ht : 0 ≤ t) :
    U t = Ug * (R₂ / (R₁ + R₂)) * (1 - exp (-t / (R₁ * R₂ / (R₁ + R₂) * C))) := by
  have := (polni (by positivity) hC (dva_rc h1 h2 hC h).1 ht).2.2
  rwa [mul_div_cancel_left₀ _ hC.ne'] at this

/-- Rešitev vezja kot funkcija časa.
pomozno -/
noncomputable def uD (R₁ R₂ C Ug t : ℝ) : ℝ := Ug * (R₂ / (R₁ + R₂)) * (1 - exp (-t / (R₁ * R₂ / (R₁ + R₂) * C)))

/-- Vezje s temi tokovi in napetostjo obstaja.
pomozno -/
theorem upora_je {R₁ R₂ C : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hC : 0 < C) (Ug : ℝ) : DvaUpora R₁ R₂ C Ug (uD R₁ R₂ C Ug) (fun t => (Ug - uD R₁ R₂ C Ug t) / R₁)
    (fun t => uD R₁ R₂ C Ug t / R₂) (fun t => (Ug - uD R₁ R₂ C Ug t) / R₁ - uD R₁ R₂ C Ug t / R₂) := by
  refine ⟨fun t _ => ?_, fun t _ => ?_, fun t _ => by field_simp, fun t _ => ?_, by simp [uD]⟩
  · simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero]; ring
  · simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]; field_simp; ring
  · have d := (((((hasDerivAt_id t).neg.div_const (R₁ * R₂ / (R₁ + R₂) * C)).exp.const_sub 1).const_mul (Ug * (R₂ / (R₁ + R₂)))).const_mul C)
    refine (d.congr_deriv ?_).hasDerivWithinAt
    simp only [uD, id, Pi.neg_apply]; field_simp; ring

/-- Naloga 1, korak 2: tokova iz zank, diferencialna enačba in njena oblika RC vezja (t > 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#dva-2
besedilo: »Vstavimo $I_1 = (U_g - U_C)/R_1$ in $I_2 = U_C/R_2$ v vozliščno enačbo: $C\,\dfrac{\mathrm{d}U_C}{\mathrm{d}t} = \dfrac{U_g - U_C}{R_1} - \dfrac{U_C}{R_2}$. Pomnožimo z $R_p = \dfrac{R_1R_2}{R_1 + R_2}$: $R_pC\,\dfrac{\mathrm{d}U_C}{\mathrm{d}t} + U_C = U_g\dfrac{R_2}{R_1 + R_2}$.« -/
theorem dva_2 {R₁ R₂ C Ug Rp : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hC : 0 < C) (hp : Rp = R₁ * R₂ / (R₁ + R₂)) {U I₁ I₂ Ic : ℝ → ℝ}
    (h : DvaUpora R₁ R₂ C Ug U I₁ I₂ Ic) {t : ℝ} (ht : 0 < t) :
    I₁ t = (Ug - U t) / R₁ ∧ I₂ t = U t / R₂ ∧ C * deriv U t = (Ug - U t) / R₁ - U t / R₂ ∧ Rp * C * deriv U t + U t = Ug * (R₂ / (R₁ + R₂)) := by
  have k := (dva_rc h1 h2 hC h).2 t ht.le
  have d : HasDerivAt U (Ic t / C) t := by
    have := ((h.naboj t ht.le).hasDerivAt (Ici_mem_nhds ht)).div_const C
    rwa [show (fun t => C * U t / C) = U by funext t; field_simp] at this
  have e : C * deriv U t = (Ug - U t) / R₁ - U t / R₂ := by rw [d.deriv, ← k.2.2]; field_simp
  refine ⟨k.1, k.2.1, e, ?_⟩
  rw [mul_assoc, e, hp]; field_simp; ring

/-- Vezje s podatki naloge.
pomozno – kratica za podatke, ne trditev lekcije -/
def Podatki1 (U I₁ I₂ Ic : ℝ → ℝ) : Prop := DvaUpora (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12 U I₁ I₂ Ic

/-- pomozno -/
theorem tau_1 : (10 * 10 ^ 3 * (20 * 10 ^ 3) / (10 * 10 ^ 3 + 20 * 10 ^ 3) * (100 * 10 ^ (-6 : ℤ)) : ℝ) = 2 / 3 ∧
    (12 * (20 * 10 ^ 3 / (10 * 10 ^ 3 + 20 * 10 ^ 3)) : ℝ) = 8 := by norm_num

/-- pomozno -/
theorem resitev_1 {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) {t : ℝ} (ht : 0 ≤ t) : U t = 8 * (1 - exp (-t / (2 / 3))) ∧
    I₁ t = (12 - U t) / (10 * 10 ^ 3) ∧ I₂ t = U t / (20 * 10 ^ 3) ∧ I₁ t = I₂ t + Ic t := by
  have a := dva_vse (by norm_num) (by norm_num) (by norm_num) h ht
  rw [tau_1.1, tau_1.2] at a
  have k := (dva_rc (by norm_num) (by norm_num) (by norm_num) h).2 t ht
  have v := h.vozlisce t ht
  simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero] at v
  exact ⟨a, k.1, k.2.1, v⟩

/-- Naloga 1, korak 3: končna napetost, nadomestni upor, časovna konstanta in rešitev.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#dva-3
besedilo: »z gonilno napetostjo $U_\infty = 12 \cdot 20/30\,\mathrm{V} = 8{,}0\,\mathrm{V}$ in uporom $R_p = 10 \cdot 20/30\,\mathrm{k}\Omega \approx 6{,}67\,\mathrm{k}\Omega$, zato $U_C(t) = U_\infty(1 - e^{-t/\tau})$ s $\tau = R_pC = 6{,}67 \cdot 10^3\,\Omega \cdot 1{,}0 \cdot 10^{-4}\,\mathrm{F} \approx 0{,}667\,\mathrm{s}$.« -/
theorem dva_3 {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) :
    (12 * 20 / 30 : ℝ) = 8.0 ∧ |(10 * 20 / 30 : ℝ) - 6.67| < 0.005 ∧ |(6.67 * 10 ^ 3 * (1.0 * 10 ^ (-4 : ℤ)) : ℝ) - 0.667| < 0.0005 ∧
      ∃ τ : ℝ, τ = 10 * 20 / 30 * 10 ^ 3 * (100 * 10 ^ (-6 : ℤ)) ∧ |τ - 0.667| < 0.0005 ∧ ∀ t, 0 ≤ t → U t = 8.0 * (1 - exp (-t / τ)) := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, 2 / 3, by norm_num, by rw [abs_lt]; norm_num, fun t ht => ?_⟩
  rw [(resitev_1 h ht).1]; norm_num

/-- pomozno -/
theorem lim_1 {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) : Filter.Tendsto U Filter.atTop (nhds 8) := by
  have e : Filter.Tendsto (fun t : ℝ => 8 * (1 - exp (-(t / (2 / 3))))) Filter.atTop (nhds (8 * (1 - 0))) :=
    ((Real.tendsto_exp_neg_atTop_nhds_zero.comp (Filter.tendsto_id.atTop_div_const (by norm_num : (0 : ℝ) < 2 / 3))).const_sub 1).const_mul 8
  rw [sub_zero, mul_one] at e
  refine e.congr' (Filter.eventually_atTop.2 ⟨0, fun t ht => ?_⟩)
  rw [(resitev_1 h ht).1, neg_div]

/-- Naloga 1, korak 4: tokovi ob t = 0 in po dolgem času (limita t → ∞).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#dva-4
besedilo: »Ob $t = 0$ je $U_C = 0$, zato $I_2 = 0$ in $I_1 = U_g/R_1 = 12\,\mathrm{V}/10^4\,\Omega = 1{,}2\,\mathrm{mA}$. Po dolgem času je $I_C = 0$ in $I_1 = I_2 = U_g/(R_1 + R_2) = 12\,\mathrm{V}/(3{,}0 \cdot 10^4\,\Omega) = 0{,}40\,\mathrm{mA}$.« -/
theorem dva_4 {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) :
    U 0 = 0 ∧ I₂ 0 = 0 ∧ I₁ 0 = 12 / 10 ^ 4 ∧ I₁ 0 = 1.2 * 10 ^ (-3 : ℤ) ∧ Filter.Tendsto Ic Filter.atTop (nhds 0) ∧
      Filter.Tendsto I₁ Filter.atTop (nhds (0.40 * 10 ^ (-3 : ℤ))) ∧ Filter.Tendsto I₂ Filter.atTop (nhds (0.40 * 10 ^ (-3 : ℤ))) ∧
      (12 / (10 * 10 ^ 3 + 20 * 10 ^ 3) : ℝ) = 12 / (3.0 * 10 ^ 4) ∧ (12 / (3.0 * 10 ^ 4) : ℝ) = 0.40 * 10 ^ (-3 : ℤ) := by
  have k := resitev_1 h le_rfl
  have u : U 0 = 0 := h.prazen
  have l := lim_1 h
  have l1 : Filter.Tendsto I₁ Filter.atTop (nhds (0.40 * 10 ^ (-3 : ℤ))) := by
    have := (l.const_sub 12).div_const (10 * 10 ^ 3)
    rw [show ((12 - 8) / (10 * 10 ^ 3) : ℝ) = 0.40 * 10 ^ (-3 : ℤ) by norm_num] at this
    exact this.congr' (Filter.eventually_atTop.2 ⟨0, fun t ht => (resitev_1 h ht).2.1.symm⟩)
  have l2 : Filter.Tendsto I₂ Filter.atTop (nhds (0.40 * 10 ^ (-3 : ℤ))) := by
    have := l.div_const (20 * 10 ^ 3)
    rw [show (8 / (20 * 10 ^ 3) : ℝ) = 0.40 * 10 ^ (-3 : ℤ) by norm_num] at this
    exact this.congr' (Filter.eventually_atTop.2 ⟨0, fun t ht => (resitev_1 h ht).2.2.1.symm⟩)
  have l3 : Filter.Tendsto Ic Filter.atTop (nhds 0) := by
    have := l1.sub l2
    rw [sub_self] at this
    exact this.congr' (Filter.eventually_atTop.2 ⟨0, fun t ht => by rw [(resitev_1 h ht).2.2.2]; ring⟩)
  refine ⟨u, by rw [k.2.2.1, u, zero_div], by rw [k.2.1, u]; norm_num, by rw [k.2.1, u]; norm_num, l3, l1, l2, by norm_num, by norm_num⟩

/-- Naloga 1, korak 5: 90 % končne vrednosti natanko ob τ ln 10.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#dva-5
besedilo: »$90\,\%$: $e^{-t/\tau} = 0{,}10$, torej $t = \tau\ln 10 = 0{,}667\,\mathrm{s} \cdot 2{,}303 \approx 1{,}54\,\mathrm{s}$.« -/
theorem dva_5 {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) {t : ℝ} (ht : 0 ≤ t) :
    (U t = 0.90 * 8 ↔ exp (-t / (2 / 3)) = 0.10) ∧ (U t = 0.90 * 8 ↔ t = 2 / 3 * log 10) ∧ |log 10 - 2.303| < 0.0005 ∧
      |2 / 3 * log 10 - 1.54| < 0.005 ∧ |(0.667 * 2.303 : ℝ) - 1.54| < 0.005 := by
  obtain ⟨a, b⟩ := ln_10
  have e : U t = 0.90 * 8 ↔ exp (-t / (2 / 3)) = 0.10 := by
    rw [(resitev_1 h ht).1]; constructor <;> intro k <;> norm_num at k ⊢ <;> linarith
  refine ⟨e, e.trans ?_, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num⟩
  have d := doseg (τ := 2 / 3) (p := 0.9) (t := t) (by norm_num) (by norm_num)
  rw [show (1 / (1 - 0.9) : ℝ) = 10 by norm_num] at d
  rw [← d]; constructor <;> intro k <;> norm_num at k ⊢ <;> linarith

/-- Naloga 1, odgovor (τ = 2/3 s ≈ 0,667 s).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#dva-odgovor
besedilo: »končna napetost je $8{,}0\,\mathrm{V}$, $\tau \approx 0{,}67\,\mathrm{s}$; tok skozi $R_1$ pade z $1{,}2\,\mathrm{mA}$ na $0{,}40\,\mathrm{mA}$; $90\,\%$ končne napetosti je doseženih po približno $1{,}5\,\mathrm{s}$.« -/
theorem dva_odgovor {U I₁ I₂ Ic : ℝ → ℝ} (h : Podatki1 U I₁ I₂ Ic) :
    Filter.Tendsto U Filter.atTop (nhds 8) ∧ |(2 / 3 : ℝ) - 0.67| < 0.005 ∧ (∀ t, 0 ≤ t → U t = 8.0 * (1 - exp (-t / (2 / 3)))) ∧
      I₁ 0 = 1.2 * 10 ^ (-3 : ℤ) ∧ Filter.Tendsto I₁ Filter.atTop (nhds (0.40 * 10 ^ (-3 : ℤ))) ∧
      ∀ t, 0 ≤ t → U t = 0.90 * 8 → |t - 1.5| < 0.05 := by
  refine ⟨lim_1 h, by rw [abs_lt]; norm_num, fun t ht => by rw [(resitev_1 h ht).1]; norm_num, (dva_4 h).2.2.2.1, (dva_4 h).2.2.2.2.2.1,
    fun t ht k => ?_⟩
  obtain ⟨a, b⟩ := ln_10
  rw [(dva_5 h ht).2.1.1 k, abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem pod1 : Podatki1 (uD (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12)
    (fun t => (12 - uD (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12 t) / (10 * 10 ^ 3))
    (fun t => uD (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12 t / (20 * 10 ^ 3))
    (fun t => (12 - uD (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12 t) / (10 * 10 ^ 3) -
      uD (10 * 10 ^ 3) (20 * 10 ^ 3) (100 * 10 ^ (-6 : ℤ)) 12 t / (20 * 10 ^ 3)) :=
  upora_je (by norm_num) (by norm_num) (by norm_num) 12

example := dva_2 one_pos two_pos one_pos rfl (upora_je one_pos two_pos one_pos 3) one_pos
example := (dva_3 pod1).2.2.2.imp fun _ h => h.2.2 1 (by norm_num)
example := dva_4 pod1
example := dva_5 pod1 (t := 1) (by norm_num)
example := (dva_odgovor pod1).2.2.1 1 (by norm_num)
example := (dva_odgovor pod1).2.2.2.2.2 (2 / 3 * log 10) (by have := ln_10.1; positivity)
  ((dva_5 pod1 (by have := ln_10.1; positivity)).2.1.2 rfl)

/-! ## Naloga 2: polovica dela vira se pretvori v toploto -/

/-- Naloga 2, korak 1: diferencialna enačba iz zančnega zakona (kondenzator s poljubnim začetnim nabojem).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-1
besedilo: »Zančni zakon: $U_g = RI + Q/C$, z $I = \mathrm{d}Q/\mathrm{d}t$ torej $R\,\dfrac{\mathrm{d}Q}{\mathrm{d}t} + \dfrac{Q}{C} = U_g$.« -/
theorem bilanca_1 {R C Ug Q₀ : ℝ} {Q I : ℝ → ℝ} (h : RC R C Ug Q₀ Q I) {t : ℝ} (ht : 0 < t) :
    Ug = R * I t + Q t / C ∧ I t = deriv Q t ∧ R * deriv Q t + Q t / C = Ug :=
  ⟨h.zanka t ht.le, (((h.tok t ht.le).hasDerivAt (Ici_mem_nhds ht)).deriv).symm, rc_enacba h ht⟩

example := bilanca_1 (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (t := 1) one_pos

/-- Naloga 2, korak 2: substitucija in rešitev.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-2
besedilo: »Z $y = Q - CU_g$ dobimo $\mathrm{d}y/\mathrm{d}t = -y/(RC)$ in $y = y_0e^{-t/\tau}$, $\tau = RC$. Iz $Q(0) = 0$ sledi $y_0 = -CU_g$, zato $Q(t) = CU_g(1 - e^{-t/\tau})$ in $I(t) = \dfrac{U_g}{R}e^{-t/\tau}$.« -/
theorem bilanca_2 {R C Ug τ : ℝ} (hR : 0 < R) (hC : 0 < C) (hτ : τ = R * C) {Q I y : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hy : ∀ t, y t = Q t - C * Ug) :
    (∀ t, 0 < t → HasDerivAt y (-y t / (R * C)) t) ∧ y 0 = -(C * Ug) ∧
      ∀ t, 0 ≤ t → y t = y 0 * exp (-t / τ) ∧ Q t = C * Ug * (1 - exp (-t / τ)) ∧ I t = Ug / R * exp (-t / τ) := by
  have k := rc_resitev hR hC h hy
  rw [hτ]
  exact ⟨k.1, k.2.2, fun t ht => ⟨k.2.1 t ht, (polni hR hC h ht).1, (polni hR hC h ht).2.1⟩⟩

example := (bilanca_2 one_pos two_pos rfl (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (fun _ => rfl)).1 1 one_pos
example := (bilanca_2 one_pos two_pos rfl (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (fun _ => rfl)).2.2 1 (by norm_num)

/-- ∫₀^∞ e^(−at) dt = 1/a.
pomozno -/
theorem int_exp {a : ℝ} (ha : 0 < a) : ∫ t in Set.Ioi (0 : ℝ), exp (-a * t) = 1 / a := by
  rw [integral_exp_mul_Ioi (by linarith : -a < 0)]; simp

/-- Naloga 2, korak 3: naboj, ki ga vir prenese (∫I dt), in delo vira ∫U_g·I dt.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-3
besedilo: »Vir pri stalni napetosti $U_g$ prenese naboj $CU_g$ in opravi delo $A = U_g \cdot CU_g = CU_g^2$.« -/
theorem bilanca_3 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    ∫ t in Set.Ioi (0 : ℝ), I t = C * Ug ∧ ∫ t in Set.Ioi (0 : ℝ), Ug * I t = Ug * (C * Ug) ∧ Ug * (C * Ug) = C * Ug ^ 2 := by
  have k : ∫ t in Set.Ioi (0 : ℝ), I t = C * Ug := by
    rw [MeasureTheory.setIntegral_congr_fun measurableSet_Ioi (g := fun t => Ug / R * exp (-(1 / (R * C)) * t)) fun t ht => by
      rw [(polni hR hC h (le_of_lt ht)).2.1]; congr 2; ring, MeasureTheory.integral_const_mul, int_exp (by positivity)]
    field_simp
  exact ⟨k, by rw [MeasureTheory.integral_const_mul, k], by ring⟩

example := bilanca_3 one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)

/-- Naloga 2, korak 4: energija v kondenzatorju.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-4
besedilo: »$W = \int_0^{CU_g}\dfrac{Q}{C}\,\mathrm{d}Q = \tfrac{1}{2}CU_g^2$.« -/
theorem bilanca_4 {C : ℝ} (hC : C ≠ 0) (Ug : ℝ) : ∫ q in (0 : ℝ)..(C * Ug), q / C = 1 / 2 * C * Ug ^ 2 := by
  rw [energija_int]; field_simp

example := bilanca_4 (C := 2) two_ne_zero 3

/-- Naloga 2, korak 5: toplota v uporu.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-5
besedilo: »$\int_0^\infty I^2R\,\mathrm{d}t = \dfrac{U_g^2}{R}\int_0^\infty e^{-2t/\tau}\,\mathrm{d}t = \dfrac{U_g^2}{R} \cdot \dfrac{\tau}{2} = \tfrac{1}{2}CU_g^2$.« -/
theorem bilanca_5 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = Ug ^ 2 / R * ∫ t in Set.Ioi (0 : ℝ), exp (-2 * t / (R * C)) ∧
      ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = Ug ^ 2 / R * (R * C / 2) ∧ Ug ^ 2 / R * (R * C / 2) = 1 / 2 * C * Ug ^ 2 := by
  have a : ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = Ug ^ 2 / R * ∫ t in Set.Ioi (0 : ℝ), exp (-2 * t / (R * C)) := by
    rw [← MeasureTheory.integral_const_mul]
    refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have e : exp (-2 * t / (R * C)) = exp (-t / (R * C)) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; norm_num; ring
    simp only [(polni hR hC h (le_of_lt ht)).2.1, e]; field_simp
  have b : ∫ t in Set.Ioi (0 : ℝ), exp (-2 * t / (R * C)) = R * C / 2 := by
    rw [show (fun t : ℝ => exp (-2 * t / (R * C))) = fun t => exp (-(2 / (R * C)) * t) by funext t; congr 1; ring, int_exp (by positivity)]
    field_simp
  exact ⟨a, by rw [a, b], by field_simp⟩

example := bilanca_5 one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)

/-- Naloga 2, korak 6: delo vira = energija kondenzatorja + toplota, za poljubna upora R in R' je toplota enaka; pri manjšem uporu je začetni tok večji in
časovna konstanta manjša (U_g > 0).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-6
besedilo: »Bilanca: $CU_g^2 = \tfrac{1}{2}CU_g^2 + \tfrac{1}{2}CU_g^2$. Upor $R$ se je pokrajšal: manjši upor da večji tok v krajšem času, izguba pa ostane enaka.« -/
theorem bilanca_6 {R R' C Ug : ℝ} (hR : 0 < R) (hR' : R < R') (hC : 0 < C) (hU : 0 < Ug) {Q I Q' I' : ℝ → ℝ} (h : RC R C Ug 0 Q I) (h' : RC R' C Ug 0 Q' I') :
    ∫ t in Set.Ioi (0 : ℝ), Ug * I t = (∫ q in (0 : ℝ)..(C * Ug), q / C) + ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R ∧
      C * Ug ^ 2 = 1 / 2 * C * Ug ^ 2 + 1 / 2 * C * Ug ^ 2 ∧ I' 0 < I 0 ∧ R * C < R' * C ∧
      ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = ∫ t in Set.Ioi (0 : ℝ), I' t ^ 2 * R' := by
  have r := hR.trans hR'
  have a := bilanca_5 hR hC h
  have b := bilanca_5 r hC h'
  refine ⟨?_, by ring, ?_, mul_lt_mul_of_pos_right hR' hC, by rw [a.2.1, a.2.2, b.2.1, b.2.2]⟩
  · rw [(bilanca_3 hR hC h).2.1, bilanca_4 hC.ne', a.2.1, a.2.2]; ring
  · rw [(ob_priklopu hR hC hU h).2.2.1, (ob_priklopu r hC hU h').2.2.1]; exact div_lt_div_of_pos_left hU hR hR'

example := bilanca_6 one_pos one_lt_two two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (rc_je (R := 2) (C := 2) two_pos two_pos 3 0)

/-- Naloga 2, odgovor: toplota je polovica dela vira za vsak R > 0.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#bilanca-odgovor
besedilo: »$Q(t) = CU_g(1 - e^{-t/RC})$; v uporu se vedno pretvori polovica dela vira, $\tfrac{1}{2}CU_g^2$, ne glede na $R$.« -/
theorem bilanca_odgovor {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    (∀ t, 0 ≤ t → Q t = C * Ug * (1 - exp (-t / (R * C)))) ∧ ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = 1 / 2 * ∫ t in Set.Ioi (0 : ℝ), Ug * I t ∧
      ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = 1 / 2 * C * Ug ^ 2 := by
  have a := bilanca_5 hR hC h
  have e : ∫ t in Set.Ioi (0 : ℝ), I t ^ 2 * R = 1 / 2 * C * Ug ^ 2 := by rw [a.2.1, a.2.2]
  exact ⟨fun t ht => (polni hR hC h ht).1, by rw [e, (bilanca_3 hR hC h).2.1]; ring, e⟩

example := (bilanca_odgovor one_pos two_pos (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).1 1 (by norm_num)

/-! ## Na sliki -/

/-- Na sliki: strmina krivulje U_C(t) je (U_g/τ)e^(−t/τ), pri t = 0 največja in nato strogo pada; krivulja se bliža asimptoti U_g in je ne doseže.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#krivulja
besedilo: »Polnjenje kondenzatorja je krivulja, ki se pri $t = 0$ dviga najhitreje in se nato vse počasneje približuje vodoravni asimptoti $U_g$:« -/
theorem krivulja {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    (∀ t, 0 ≤ t → HasDerivWithinAt (fun t => Q t / C) (I t / C) (Set.Ici 0) t) ∧ (∀ s t, 0 ≤ s → s < t → I t / C < I s / C) ∧
      (∀ t, 0 ≤ t → Q t / C < Ug) ∧ Filter.Tendsto (fun t => Q t / C) Filter.atTop (nhds Ug) := by
  refine ⟨fun t ht => (h.tok t ht).div_const C, fun s t hs hst => div_lt_div_of_pos_right ((ob_priklopu hR hC hU h).2.2.2 s t hs hst).2.2 hC,
    fun t ht => ?_, ?_⟩
  · rw [(polni hR hC h ht).2.2]; have := exp_pos (-t / (R * C)); nlinarith
  · have e : Filter.Tendsto (fun t : ℝ => Ug * (1 - exp (-(t / (R * C))))) Filter.atTop (nhds (Ug * (1 - 0))) :=
      ((Real.tendsto_exp_neg_atTop_nhds_zero.comp (Filter.tendsto_id.atTop_div_const (by positivity : 0 < R * C))).const_sub 1).const_mul Ug
    rw [sub_zero, mul_one] at e
    refine e.congr' (Filter.eventually_atTop.2 ⟨0, fun t ht => ?_⟩)
    change _ = Q t / C
    rw [(polni hR hC h ht).2.2, neg_div]

example := (krivulja one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).2.1 0 1 le_rfl one_pos
example := (krivulja one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)).2.2.1 1 (by norm_num)

/-- Razmerji U_C/U_g in I/I₀ po času kτ.
pomozno -/
theorem razmerji {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) (k : ℕ) :
    Q (k * (R * C)) / C / Ug = 1 - exp (-1) ^ k ∧ I (k * (R * C)) / I 0 = exp (-1) ^ k := by
  have hτ : 0 < R * C := by positivity
  have p := polni hR hC h (t := k * (R * C)) (by positivity)
  rw [show -((k : ℝ) * (R * C)) / (R * C) = -(k : ℝ) by field_simp, e_k] at p
  refine ⟨by rw [p.2.2, mul_div_cancel_left₀ _ hU.ne'], ?_⟩
  rw [p.2.1, (ob_priklopu hR hC hU h).2.2.1, mul_div_cancel_left₀ _ (by positivity)]

/-- pomozno -/
theorem e_pot {k : ℕ} {a b : ℝ} (hk : k ≠ 0) (h1 : a ≤ 0.3678 ^ k) (h2 : 0.3679 ^ k ≤ b) : a < exp (-1) ^ k ∧ exp (-1) ^ k < b :=
  ⟨h1.trans_lt (pow_lt_pow_left₀ e_ena.1 (by norm_num) hk), (pow_lt_pow_left₀ e_ena.2 (exp_pos _).le hk).trans_le h2⟩

/-- Tabela, t = 0.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tabela-0
besedilo: »| $0$ | $0$ | $1$ |«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem tabela_0 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) : Q 0 / C / Ug = 0 ∧ I 0 / I 0 = 1 := by
  have := razmerji hR hC hU h 0
  simpa using this

/-- Tabela, t = τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tabela-1
besedilo: »| $1$ | $0{,}63$ | $0{,}37$ |« -/
theorem tabela_1 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    |Q (1 * (R * C)) / C / Ug - 0.63| < 0.005 ∧ |I (1 * (R * C)) / I 0 - 0.37| < 0.005 := by
  have k := razmerji hR hC hU h 1
  have e := e_pot (k := 1) (a := 0.367) (b := 0.369) (by norm_num) (by norm_num) (by norm_num)
  rw [Nat.cast_one] at k
  rw [k.1, k.2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [e.1, e.2]

/-- Tabela, t = 2τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tabela-2
besedilo: »| $2$ | $0{,}86$ | $0{,}14$ |« -/
theorem tabela_2 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    |Q (2 * (R * C)) / C / Ug - 0.86| < 0.005 ∧ |I (2 * (R * C)) / I 0 - 0.14| < 0.005 := by
  have k := razmerji hR hC hU h 2
  have e := e_pot (k := 2) (a := 0.1351) (b := 0.1359) (by norm_num) (by norm_num) (by norm_num)
  rw [Nat.cast_ofNat] at k
  rw [k.1, k.2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [e.1, e.2]

/-- Tabela, t = 3τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tabela-3
besedilo: »| $3$ | $0{,}95$ | $0{,}05$ |« -/
theorem tabela_3 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    |Q (3 * (R * C)) / C / Ug - 0.95| < 0.005 ∧ |I (3 * (R * C)) / I 0 - 0.05| < 0.005 := by
  have k := razmerji hR hC hU h 3
  have e := e_pot (k := 3) (a := 0.0497) (b := 0.0499) (by norm_num) (by norm_num) (by norm_num)
  rw [Nat.cast_ofNat] at k
  rw [k.1, k.2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [e.1, e.2]

/-- Tabela, t = 5τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tabela-5
besedilo: »| $5$ | $0{,}99$ | $0{,}01$ |« -/
theorem tabela_5 {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    |Q (5 * (R * C)) / C / Ug - 0.99| < 0.005 ∧ |I (5 * (R * C)) / I 0 - 0.01| < 0.005 := by
  have k := razmerji hR hC hU h 5
  have e := e_pot (k := 5) (a := 0.0067) (b := 0.0068) (by norm_num) (by norm_num) (by norm_num)
  rw [Nat.cast_ofNat] at k
  rw [k.1, k.2, abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [e.1, e.2]

example := tabela_0 one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
example := tabela_1 one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
example := tabela_2 one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
example := tabela_3 one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
example := tabela_5 one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)

/-- Na sliki: tangenta v izhodišču (strmina k = odvod U_C pri t = 0) doseže U_g natanko pri t = τ; pri stalnem začetnem toku je naboj I₀t enak CU_g natanko ob
t = τ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#tangenta
besedilo: »Tangenta na krivuljo $U_C(t)$ v izhodišču seka asimptoto ravno pri $t = \tau$: če bi tok ves čas ostal začetni, bi se kondenzator napolnil v času $\tau$.« -/
theorem tangenta {R C Ug k : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I)
    (hk : HasDerivWithinAt (fun t => Q t / C) k (Set.Ici 0) 0) (t : ℝ) : (k * t = Ug ↔ t = R * C) ∧ (I 0 * t = C * Ug ↔ t = R * C) := by
  have i := (ob_priklopu hR hC hU h).2.2.1
  have e : k = Ug / R / C := by
    rw [← i]
    exact UniqueDiffWithinAt.eq_deriv _ (uniqueDiffOn_Ici (0 : ℝ) 0 (Set.mem_Ici.2 le_rfl)) hk ((h.tok 0 le_rfl).div_const C)
  rw [e, i]
  constructor <;> field_simp

example := tangenta one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
  (((rc_je (R := 1) (C := 2) one_pos two_pos 3 0).tok 0 le_rfl).div_const 2) 2

/-! ## Uporaba v stroki -/

/-- Celična membrana: 1 kΩ·cm² · 1 µF/cm² = 1 ms ne glede na površino S (R = r/S, C = c·S).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#membrana
besedilo: »(mirujoča membrana: reda $1\,\mathrm{k}\Omega\,\mathrm{cm^2}$), zato je $\tau \approx 1\,\mathrm{ms}$« -/
theorem membrana {S : ℝ} (hS : S ≠ 0) : 1 * 10 ^ 3 * (10 ^ (-2 : ℤ)) ^ 2 / S * (1 * 10 ^ (-6 : ℤ) / (10 ^ (-2 : ℤ)) ^ 2 * S) = 1 * 10 ^ (-3 : ℤ) := by
  field_simp

example := membrana (S := 2) two_ne_zero

/-- Voltmeter z 10 MΩ vzporedno k uporu 1 MΩ: nadomestni upor ≈ 0,91 MΩ, manjši od 1 MΩ (v MΩ).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#voltmeter
besedilo: »Voltmeter z notranjim uporom $10\,\mathrm{M}\Omega$ na uporu $1\,\mathrm{M}\Omega$ tvori vzporedno vezavo z $0{,}91\,\mathrm{M}\Omega$ in meritev popači« -/
theorem voltmeter {I : Fin 2 → ℝ} {U Is Rn : ℝ} (h : Vzp (![10, 1]) I U Is Rn) (hU : U ≠ 0) : |Rn - 0.91| < 0.005 ∧ Rn ≠ 1 := by
  rw [(vzp_dva h hU (by norm_num)).2, abs_lt]; norm_num

example := voltmeter (vzp_je (by norm_num) (by norm_num) 1) (by norm_num)

/-! ## Korak za korakom s številkami -/

/-- R₁ in R₂ vzporedno (napetost U₁₂), zaporedno z njima R₃, vse na napetosti 12 V; I je skupni tok. -/
structure Mesano (I I₁ I₂ U₃ U₁₂ : ℝ) : Prop where
  vozlisce : Vozlisce [I] [I₁, I₂]
  zanka : Zanka [12] [U₃, U₁₂]
  ohm₁ : U₁₂ = 6.0 * I₁
  ohm₂ : U₁₂ = 3.0 * I₂
  ohm₃ : U₃ = 4.0 * I

/-- pomozno -/
theorem mesano_vse {I I₁ I₂ U₃ U₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) : I = 2 ∧ I₁ = 2 / 3 ∧ I₂ = 4 / 3 ∧ U₃ = 8 ∧ U₁₂ = 4 := by
  have a := h.vozlisce
  have b := h.zanka
  have c := h.ohm₁
  have d := h.ohm₂
  have e := h.ohm₃
  simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b
  norm_num at c d e
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem mesano_je : Mesano 2 (2 / 3) (4 / 3) 8 4 :=
  ⟨by simp only [Vozlisce, List.sum_cons, List.sum_nil]; norm_num, by simp only [Zanka, List.sum_cons, List.sum_nil]; norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Korak 1: nadomestni upor vzporednega dela, U₁₂ = R₁₂·I.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-1
besedilo: »$1/R_{12} = 1/6 + 1/3 = 1/2$, torej $R_{12} = 2{,}0\,\Omega$.« -/
theorem mesano_1 {I I₁ I₂ U₃ U₁₂ R₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) (hR : U₁₂ = R₁₂ * I) :
    1 / R₁₂ = 1 / 6 + 1 / 3 ∧ (1 / 6 + 1 / 3 : ℝ) = 1 / 2 ∧ R₁₂ = 2.0 := by
  have k := mesano_vse h
  rw [k.1, k.2.2.2.2] at hR
  have e : R₁₂ = 2 := by linarith
  rw [e]; norm_num

/-- Korak 2: celotni upor, 12 = R·I.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-2
besedilo: »$R = R_{12} + R_3 = 2{,}0 + 4{,}0 = 6{,}0\,\Omega$.« -/
theorem mesano_2 {I I₁ I₂ U₃ U₁₂ R₁₂ R : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) (h12 : U₁₂ = R₁₂ * I) (hR : 12 = R * I) :
    R = R₁₂ + 4.0 ∧ R = 2.0 + 4.0 ∧ R = 6.0 := by
  have k := mesano_vse h
  have e := (mesano_1 h h12).2.2
  rw [k.1] at hR
  have r : R = 6 := by linarith
  rw [e, r]; norm_num

/-- Korak 3: celotni tok, isti teče skozi R₃ (U₃ = R₃·I).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-3
besedilo: »$I = 12\,\mathrm{V}/6{,}0\,\Omega = 2{,}0\,\mathrm{A}$; ta tok teče skozi $R_3$.« -/
theorem mesano_3 {I I₁ I₂ U₃ U₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) : I = 12 / 6.0 ∧ I = 2.0 ∧ U₃ / 4.0 = I := by
  have k := mesano_vse h
  rw [k.1, k.2.2.2.1]; norm_num

/-- Korak 4: napetosti na R₃ in vzporednem delu.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-4
besedilo: »$U_3 = 4{,}0\,\Omega \cdot 2{,}0\,\mathrm{A} = 8{,}0\,\mathrm{V}$, na vzporednem delu $U_{12} = 2{,}0\,\Omega \cdot 2{,}0\,\mathrm{A} = 4{,}0\,\mathrm{V}$. Vsota $12\,\mathrm{V}$ ✓.« -/
theorem mesano_4 {I I₁ I₂ U₃ U₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) : U₃ = 4.0 * 2.0 ∧ U₃ = 8.0 ∧ U₁₂ = 2.0 * 2.0 ∧ U₁₂ = 4.0 ∧ U₃ + U₁₂ = 12 := by
  have k := mesano_vse h
  rw [k.2.2.2.1, k.2.2.2.2]; norm_num

/-- Korak 5: tokova v vejah.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-5
besedilo: »$I_1 = 4{,}0/6{,}0 \approx 0{,}67\,\mathrm{A}$, $I_2 = 4{,}0/3{,}0 \approx 1{,}33\,\mathrm{A}$. Vsota $2{,}0\,\mathrm{A}$ ✓ (vozliščni zakon).« -/
theorem mesano_5 {I I₁ I₂ U₃ U₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) :
    I₁ = 4.0 / 6.0 ∧ |I₁ - 0.67| < 0.005 ∧ I₂ = 4.0 / 3.0 ∧ |I₂ - 1.33| < 0.005 ∧ I₁ + I₂ = 2.0 ∧ I₁ + I₂ = I := by
  have k := mesano_vse h
  rw [k.1, k.2.1, k.2.2.1, abs_lt, abs_lt]; norm_num

/-- Korak 6: moči na celotnem vezju in posameznih uporih (U·I), vsota je 24 W.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#mesano-6
besedilo: »$P = UI = 12\,\mathrm{V} \cdot 2{,}0\,\mathrm{A} = 24\,\mathrm{W}$; na $R_3$ je $16\,\mathrm{W}$, na $R_1$ $2{,}7\,\mathrm{W}$, na $R_2$ $5{,}3\,\mathrm{W}$.« -/
theorem mesano_6 {I I₁ I₂ U₃ U₁₂ : ℝ} (h : Mesano I I₁ I₂ U₃ U₁₂) :
    12 * I = 12 * 2.0 ∧ 12 * I = 24 ∧ U₃ * I = 16 ∧ |U₁₂ * I₁ - 2.7| < 0.05 ∧ |U₁₂ * I₂ - 5.3| < 0.05 ∧ U₃ * I + U₁₂ * I₁ + U₁₂ * I₂ = 24 := by
  have k := mesano_vse h
  rw [k.1, k.2.1, k.2.2.1, k.2.2.2.1, k.2.2.2.2, abs_lt, abs_lt]; norm_num

example := mesano_1 mesano_je (R₁₂ := 2) (by norm_num)
example := mesano_2 mesano_je (R₁₂ := 2) (R := 6) (by norm_num) (by norm_num)
example := mesano_3 mesano_je
example := mesano_4 mesano_je
example := mesano_5 mesano_je
example := mesano_6 mesano_je

/-! ## Bolj natančno in Preveri se -/

/-- Drudejev model: med trkoma (povprečni čas t_c) ima elektron pospešek e₀E/m (2. Newtonov zakon), zato v = e₀Et_c/m; gostota toka j = ne₀v je sorazmerna z E,
faktor je σ.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#drude
besedilo: »zato je hitrost potovanja $v = e_0Et_\mathrm{c}/m$« -/
theorem drude {n e₀ m a v tc E j : ℝ} (hm : m ≠ 0) (newton : m * a = e₀ * E) (hv : v = a * tc) (hj : j = n * e₀ * v) :
    v = e₀ * E * tc / m ∧ j = n * e₀ ^ 2 * tc / m * E := by
  have e : a = e₀ * E / m := by rw [eq_div_iff hm, mul_comm, newton]
  have f : v = e₀ * E * tc / m := by rw [hv, e]; ring
  exact ⟨f, by rw [hj, f]; ring⟩

example := drude (n := 1) (e₀ := 2) (m := 3) (a := 4) (v := 20) (tc := 5) (E := 6) (j := 40) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 1: vsota 16 Ω je upor zaporedne vezave, pri vzporedni se seštevajo obratne vrednosti.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-1a
besedilo: »To je zaporedna vezava; pri vzporedni se seštevajo obratne vrednosti uporov.« -/
theorem kviz_1a {I Uk : Fin 2 → ℝ} {U Is Rn J Us Rz : ℝ} (h : Vzp (![4, 12]) I U Is Rn) (hU : U ≠ 0) (hz : Zap (![4, 12]) Uk J Us Rz) (hJ : J ≠ 0) :
    Rz = 16 ∧ 1 / Rn = 1 / 4 + 1 / 12 ∧ Rn ≠ 16 := by
  have k := napaka_vzporedno h hU
  exact ⟨by rw [zap_dva hz hJ]; norm_num, k.1, k.2.2.2⟩

/-- Preveri se 1: povprečje (4 + 12)/2 = 8 ni nadomestni upor, ta je manjši od 4 Ω.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-1b
besedilo: »Povprečje ni nadomestni upor: vzporedna vezava ima upor, manjši od najmanjšega posameznega ($4\,\Omega$), ker tok dobi dodatno pot.« -/
theorem kviz_1b {I : Fin 2 → ℝ} {U Is Rn : ℝ} (h : Vzp (![4, 12]) I U Is Rn) (hU : U ≠ 0) :
    ((4 + 12) / 2 : ℝ) = 8 ∧ Rn ≠ 8 ∧ Rn < 4 ∧ ∀ {n : ℕ} {R I : Fin n → ℝ} {U Is Rn : ℝ}, 2 ≤ n → (∀ i, 0 < R i) → Vzp R I U Is Rn → U ≠ 0 → ∀ i, Rn < R i := by
  have k := (napaka_vzporedno h hU).2.1
  exact ⟨by norm_num, by rw [k]; norm_num, by rw [k]; norm_num, fun hn hR h hU i => (vzp_manjsi hn hR h hU i).2⟩

/-- Preveri se 1: pravi račun.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-1c
besedilo: »$1/R = 1/4 + 1/12 = 4/12$, torej $R = 3\,\Omega$. $16\,\Omega$ je zaporedna vezava, $8\,\Omega$ pa povprečje.« -/
theorem kviz_1c {I Uk : Fin 2 → ℝ} {U Is Rn J Us Rz : ℝ} (h : Vzp (![4, 12]) I U Is Rn) (hU : U ≠ 0) (hz : Zap (![4, 12]) Uk J Us Rz) (hJ : J ≠ 0) :
    1 / Rn = 1 / 4 + 1 / 12 ∧ (1 / 4 + 1 / 12 : ℝ) = 4 / 12 ∧ Rn = 3 ∧ Rz = 16 ∧ ((4 + 12) / 2 : ℝ) = 8 := by
  have k := napaka_vzporedno h hU
  exact ⟨k.1, by norm_num, k.2.1, (kviz_1a h hU hz hJ).1, by norm_num⟩

example := kviz_1a (vzp_je (by norm_num) (by norm_num) 12) (by norm_num) (zap_je 4 12 1) one_ne_zero
example := (kviz_1b (vzp_je (by norm_num) (by norm_num) 12) (by norm_num)).2.2.2 (R := ![6, 3]) le_rfl (by rw [Fin.forall_fin_two]; norm_num)
  (vzp_je (by norm_num) (by norm_num) 1) one_ne_zero 0
example := kviz_1c (vzp_je (by norm_num) (by norm_num) 12) (by norm_num) (zap_je 4 12 1) one_ne_zero

/-- Preveri se 2: 2,0·50 = 100 brez predpon je 1000-krat preveč.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-2a
besedilo: »Pomnožil si $2{,}0 \cdot 50$ brez predpon; $\mathrm{k} = 10^3$ in $\mu = 10^{-6}$ dasta skupaj faktor $10^{-3}$.« -/
theorem kviz_2a : (2.0 * 50 : ℝ) = 100 ∧ (10 ^ 3 * 10 ^ (-6 : ℤ) : ℝ) = 10 ^ (-3 : ℤ) ∧ (2.0 * 10 ^ 3 * (50 * 10 ^ (-6 : ℤ)) : ℝ) = 100 * 10 ^ (-3 : ℤ) ∧
    (2.0 * 10 ^ 3 * (50 * 10 ^ (-6 : ℤ)) : ℝ) ≠ 100 := by norm_num

/-- Preveri se 2: z 5·10⁻⁶ F namesto 50 µF dobiš 0,01 s, desetkrat premalo.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-2b
besedilo: »Zmotil si se za red velikosti pri predponi, na primer $50\,\mu\mathrm{F}$ zapisal kot $5 \cdot 10^{-6}\,\mathrm{F}$.« -/
theorem kviz_2b : (2.0 * 10 ^ 3 * (5 * 10 ^ (-6 : ℤ)) : ℝ) = 0.01 ∧ (50 * 10 ^ (-6 : ℤ) : ℝ) ≠ 5 * 10 ^ (-6 : ℤ) ∧
    (2.0 * 10 ^ 3 * (50 * 10 ^ (-6 : ℤ)) : ℝ) ≠ 0.01 := by norm_num

/-- Preveri se 2: pravi račun.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-2c
besedilo: »$\tau = RC = 2{,}0 \cdot 10^3\,\Omega \cdot 50 \cdot 10^{-6}\,\mathrm{F} = 0{,}10\,\mathrm{s}$. $100\,\mathrm{s}$ dobiš, če predpon ne pretvoriš.« -/
theorem kviz_2c : (2.0 * 10 ^ 3 * (50 * 10 ^ (-6 : ℤ)) : ℝ) = 0.10 ∧ (2.0 * 50 : ℝ) = 100 := by norm_num

/-- Preveri se 3: delež po času τ pri polnjenju je 1 − e⁻¹; e⁻¹ ≈ 37 % je delež začetnega toka oziroma delež naboja, ki ostane pri praznjenju.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-3a
besedilo: »To je $e^{-1}$: delež naboja, ki ostane pri praznjenju, ali delež začetnega toka; pri polnjenju je naboj $1 - e^{-1}$ končnega.« -/
theorem kviz_3a {R C Ug Q₀ : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) (hQ : Q₀ ≠ 0) {Q I Qp Ip : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hp : RC R C 0 Q₀ Qp Ip) :
    Qp (R * C) / Q₀ = exp (-1) ∧ I (R * C) / I 0 = exp (-1) ∧ Q (R * C) / (C * Ug) = 1 - exp (-1) ∧ |exp (-1) - 0.37| < 0.005 ∧ 1 - exp (-1) ≠ exp (-1) := by
  have hτ : 0 < R * C := by positivity
  have k := razmerji hR hC hU h 1
  rw [Nat.cast_one, one_mul, pow_one] at k
  obtain ⟨a, b⟩ := e_ena
  refine ⟨?_, k.2, by rw [← div_div, k.1], by rw [abs_lt]; constructor <;> linarith, by linarith⟩
  rw [(prazni hR hC hp hτ.le).1, neg_div, div_self hτ.ne', mul_div_cancel_left₀ _ hQ]

/-- Preveri se 3: polovica je dosežena že ob τ ln 2 ≈ 0,69 τ < τ; naraščanje ni linearno (ob 2τ ni dvakrat toliko kot ob τ).
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-3b
besedilo: »Polovico naboja doseže že prej, po $\tau\ln 2 \approx 0{,}69\,\tau$; polnjenje ni linearno.« -/
theorem kviz_3b {R C Ug : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) {Q I : ℝ → ℝ} (h : RC R C Ug 0 Q I) :
    Q (R * C * log 2) / (C * Ug) = 1 / 2 ∧ |log 2 - 0.69| < 0.005 ∧ R * C * log 2 < R * C ∧ Q (2 * (R * C)) ≠ 2 * Q (R * C) := by
  have hτ : 0 < R * C := by positivity
  obtain ⟨c, d⟩ := ln2
  obtain ⟨a, b⟩ := e_ena
  have n := napolnjenost hR hC hU h
  refine ⟨(n.2.2.2.1 _ (by positivity)).2 rfl, n.2.2.2.2, by nlinarith, fun e => ?_⟩
  have k1 := (razmerji hR hC hU h 1).1
  have k2 := (razmerji hR hC hU h 2).1
  rw [Nat.cast_one, one_mul, pow_one] at k1
  rw [Nat.cast_ofNat, e, mul_div_assoc, mul_div_assoc, k1] at k2
  nlinarith

/-- Preveri se 3: 1 − e⁻¹ ≈ 0,63 pri polnjenju (Q_∞ = CU_g), 37 % pri praznjenju.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-3c
besedilo: »$Q(\tau)/Q_\infty = 1 - e^{-1} \approx 0{,}63$. $37\,\%$ je delež naboja, ki ostane po času $\tau$ pri praznjenju.« -/
theorem kviz_3c {R C Ug Q₀ : ℝ} (hR : 0 < R) (hC : 0 < C) (hU : 0 < Ug) (hQ : Q₀ ≠ 0) {Q I Qp Ip : ℝ → ℝ} (h : RC R C Ug 0 Q I) (hp : RC R C 0 Q₀ Qp Ip) :
    Q (R * C) / (C * Ug) = 1 - exp (-1) ∧ |(1 - exp (-1)) - 0.63| < 0.005 ∧ |Qp (R * C) / Q₀ - 0.37| < 0.005 := by
  have k := kviz_3a hR hC hU hQ h hp
  exact ⟨k.2.2.1, (casovna_konstanta hR hC hU h hp).2.1, by rw [k.1]; exact k.2.2.2.1⟩

example := kviz_3a one_pos two_pos (by norm_num) (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (rc_je (R := 1) (C := 2) one_pos two_pos 0 5)
example := kviz_3b one_pos two_pos (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0)
example := kviz_3c one_pos two_pos (by norm_num) (by norm_num) (rc_je (R := 1) (C := 2) one_pos two_pos 3 0) (rc_je (R := 1) (C := 2) one_pos two_pos 0 5)

/-- Baterija 9,0 V z notranjim uporom 0,50 Ω in zunanjim 4,0 Ω.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-4c
besedilo: »$I = 9{,}0/(4{,}0 + 0{,}50) = 2{,}0\,\mathrm{A}$, $U = U_g - IR_n = 9{,}0 - 1{,}0 = 8{,}0\,\mathrm{V}$. $1{,}0\,\mathrm{V}$ je padec na notranjem uporu.« -/
theorem kviz_4c {I U : ℝ} (h : Vir 9.0 0.50 4.0 I U) :
    I = 9.0 / (4.0 + 0.50) ∧ I = 2.0 ∧ U = 9.0 - I * 0.50 ∧ U = 9.0 - 1.0 ∧ U = 8.0 ∧ I * 0.50 = 1.0 := by
  have a := (tok_vira (by norm_num) h).2
  have i : I = 2.0 := by rw [a]; norm_num
  have u := (vir_vse h).1
  exact ⟨a, i, u, by rw [u, i]; norm_num, by rw [u, i]; norm_num, by rw [i]; norm_num⟩

/-- Preveri se 4: 9,0 V je gonilna napetost: takšna je po zančnem zakonu napetost na sponkah pri I = 0; ko teče tok 2 A, je manjša.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-4a
besedilo: »To je gonilna napetost, ki jo izmeriš, ko tok ne teče; ko tok teče, del napetosti pade na notranjem uporu.« -/
theorem kviz_4a {I U : ℝ} (h : Vir 9.0 0.50 4.0 I U) : (∀ U', Zanka [9.0] [0.50 * 0, U'] → U' = 9.0) ∧ 0 < I ∧ 0 < I * 0.50 ∧ U < 9.0 := by
  have k := kviz_4c h
  refine ⟨fun U' h' => by simpa [Zanka] using h'.symm, by rw [k.2.1]; norm_num, by rw [k.2.1]; norm_num, by rw [k.2.2.2.2.1]; norm_num⟩

/-- Preveri se 4: 1,0 V je padec na notranjem uporu, napetost na sponkah je za toliko manjša od gonilne.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-4b
besedilo: »To je padec $IR_n$ na notranjem uporu, ne napetost na sponkah; ta je gonilna napetost, zmanjšana za ta padec.« -/
theorem kviz_4b {I U : ℝ} (h : Vir 9.0 0.50 4.0 I U) : I * 0.50 = 1.0 ∧ U ≠ 1.0 ∧ U = 9.0 - I * 0.50 := by
  have k := kviz_4c h
  exact ⟨k.2.2.2.2.2, by rw [k.2.2.2.2.1]; norm_num, k.2.2.1⟩

/-- pomozno -/
theorem baterija : Vir 9.0 0.50 4.0 2 8 := ⟨by simp only [Zanka, List.sum_cons, List.sum_nil]; norm_num, by norm_num⟩

example := kviz_4a baterija
example := (kviz_4a baterija).1 9.0 (by simp [Zanka])
example := kviz_4b baterija
example := kviz_4c baterija

/-- Preveri se 5: tok I₂ = −6/11 v izbrani smeri in I₂' = 6/11 v nasprotni smeri (vozlišče I₁ = I₂' + I₃, padec −R₂I₂') sta rešitvi istega vezja; velja
splošno za vsako vezje z dvema viroma, zato izbira smeri računa ne pokvari.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-5b
besedilo: »negativen rezultat pove le, da je bila izbira smeri napačna, račun pa je lahko pravilen.« -/
theorem kviz_5b {U₁ U₂ R₁ R₂ R₃ I₁ I₂ I₃ UAB : ℝ} : DvaVira U₁ U₂ R₁ R₂ R₃ I₁ I₂ I₃ UAB ↔
    Vozlisce [I₁] [-I₂, I₃] ∧ UAB = U₁ - R₁ * I₁ ∧ UAB = U₂ + R₂ * -I₂ ∧ UAB = R₃ * I₃ := by
  constructor
  · rintro ⟨a, b, c, d⟩
    simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero] at a ⊢
    exact ⟨by linarith, b, by linarith, d⟩
  · rintro ⟨a, b, c, d⟩
    simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero] at a
    exact ⟨by simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero]; linarith, b, by linarith, d⟩

/-- Preveri se 5: v vezju iz Primera 2 je I₂ < 0; pri nasprotno izbrani smeri (I₂' = −I₂) je tok pozitiven, moč desnega vira U₂I₂ negativna (prejema), levega
pozitivna.
trditev: UNI-ULFKKT-FIZ/elektricni-tok-in-vezja#kviz-5
besedilo: »Predznak toka je glede na izbrano smer. Tako je v Primeru 2 desni vir tok prejemal: močnejši vir je šibkejšega polnil.« -/
theorem kviz_5 {I₁ I₂ I₃ UAB : ℝ} (h : DvaVira 12 6.0 2.0 4.0 6.0 I₁ I₂ I₃ UAB) : I₂ < 0 ∧ 0 < -I₂ ∧ 6.0 * I₂ < 0 ∧ 0 < 12 * I₁ ∧ (6.0 : ℝ) < 12 := by
  have k := kirchhoff_odgovor h
  exact ⟨k.2.2.1.1, by linarith [k.2.2.1.1], k.2.2.2.2, k.2.2.2.1, by norm_num⟩

example := kviz_5 dva_je

end Evklid.Lekcije.UNI_ULFKKT_FIZ.ElektricniTokInVezja
