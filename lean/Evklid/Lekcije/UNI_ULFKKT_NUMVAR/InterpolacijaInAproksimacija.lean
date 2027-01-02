/-
vir: content/lessons/UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija.md
sha256: 9792bfc40a5298ce740847644b8fea8d526171d36be752e64eec7163ba22a2d0
Model: L v i in P v y sta Lagrangeov bazni in interpolacijski polinom (Mathlib `Lagrange.basis`) za vozle v₀, …, vₙ, `lin` premica skozi dve točki, S vsota
kvadratov, NS normalni sistem, k₀ in k₁ koeficienta po formulah lekcije. f⁽ᵏ⁾ na [a; b] je `iteratedDerivWithin` (na robu enostranski odvod), »(n+1)-krat zvezno
odvedljiva na [a; b]« je `ContDiffOn`. »Največja napaka« v Rungejevi tabeli je supremum na [−1; 1], dokazan na natančnost zapisa. Približki »≈« so meje
za pol zadnje zapisane decimalke, razen kjer trditev pove drugače. Enote so izpuščene.
Ni v Leanu: zgodbe, izbira med interpolacijo in aproksimacijo, tveganost ekstrapolacije in učinek osamelca kot splošni sodbi, zlepki, razlika med linearizacijo
in neposrednim prilagajanjem, primerjava s standardnimi vrednostmi elementov in snovi, razpršenost ostankov, preizkus z odloženimi podatki, uporaba v stroki, risbe in skica.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_NUMVAR.InterpolacijaInAproksimacija

open Real Filter Topology Set Polynomial
open scoped Nat

/-- Lagrangeov bazni polinom L_i za vozle v₀, …, vₙ. -/
noncomputable def L {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ[X] := Lagrange.basis Finset.univ v i

/-- Interpolacijski polinom p = Σ y_i L_i. -/
noncomputable def P {n : ℕ} (v y : Fin (n + 1) → ℝ) : ℝ[X] := ∑ i, C (y i) * L v i

/-- Zmnožek ω(x) = (x − x₀)(x − x₁)⋯(x − xₙ). -/
noncomputable def ω {n : ℕ} (v : Fin (n + 1) → ℝ) (x : ℝ) : ℝ := ∏ i, (x - v i)

/-- Premica skozi (x₀, y₀) in (x₁, y₁), zapisana z utežema. -/
noncomputable def lin (x₀ x₁ y₀ y₁ x : ℝ) : ℝ := y₀ * ((x - x₁) / (x₀ - x₁)) + y₁ * ((x - x₀) / (x₁ - x₀))

/-- Lagrangeov bazni polinom kot zmnožek.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#bazni-polinom
besedilo: »$$L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j}$$« -/
theorem bazni {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin (n + 1)) (x : ℝ) :
    (L v i).eval x = ∏ j ∈ Finset.univ.erase i, (x - v j) / (v i - v j) := by
  rw [L, Lagrange.basis, eval_prod]
  refine Finset.prod_congr rfl fun j _ => ?_
  simp [Lagrange.basisDivisor, div_eq_inv_mul]

/-- pomozno -/
theorem Lv {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin (n + 1)) (x : ℝ) :
    (L v i).eval x = ∏ j, if j = i then 1 else (x - v j) / (v i - v j) := by
  rw [bazni, ← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i), ite_eq_left rfl, one_mul]
  exact Finset.prod_congr rfl fun j hj => by rw [ite_eq_right (Finset.ne_of_mem_erase hj)]

/-- Interpolacijski polinom kot vsota vrednosti z utežmi.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#lagrangeov-polinom
besedilo: »$$p(x) = \sum_{i=0}^{n} y_i L_i(x)$$« -/
theorem lagrangeov {n : ℕ} (v y : Fin (n + 1) → ℝ) (x : ℝ) : (P v y).eval x = ∑ i, y i * (L v i).eval x := by
  simp [P, eval_finsetSum]

/-- pomozno -/
theorem P_int {n : ℕ} (v y : Fin (n + 1) → ℝ) : P v y = Lagrange.interpolate Finset.univ v y := by
  rw [Lagrange.interpolate_apply]; rfl

/-- pomozno -/
theorem deg_lt {n : ℕ} {p : ℝ[X]} (h : p.natDegree ≤ n) : p.degree < (Finset.univ : Finset (Fin (n + 1))).card := by
  rw [Finset.card_univ, Fintype.card_fin]
  exact (natDegree_le_iff_degree_le.mp h).trans_lt (by exact_mod_cast n.lt_succ_self)

/-- Dokaz obstoja, stopnja: vsak L_i ima stopnjo n, p stopnjo največ n.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#dokaz-stopnja
besedilo: »Vsak $L_i$ je zmnožek $n$ linearnih faktorjev, zato ima $p$ stopnjo največ $n$.« -/
theorem stopnja {n : ℕ} (v y : Fin (n + 1) → ℝ) (hv : Function.Injective v) :
    (∀ i, (L v i).natDegree = n) ∧ (P v y).natDegree ≤ n := by
  have h : ∀ i, (L v i).natDegree = n := fun i => by
    rw [L, Lagrange.natDegree_basis hv.injOn (Finset.mem_univ i)]; simp
  refine ⟨h, natDegree_sum_le_of_forall_le _ _ fun i _ => ?_⟩
  exact (natDegree_C_mul_le _ _).trans (h i).le

example := stopnja (![0, 1]) (![2, 3]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)

/-- Dokaz obstoja, vrednosti v vozlih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#dokaz-obstoj
besedilo: »V vozlu $x_k$ so vsi $L_i$ z $i \ne k$ enaki $0$, $L_k$ pa je $1$, torej $p(x_k) = y_k$.« -/
theorem v_vozlih {n : ℕ} (v y : Fin (n + 1) → ℝ) (hv : Function.Injective v) (k : Fin (n + 1)) :
    (∀ i, i ≠ k → (L v i).eval (v k) = 0) ∧ (L v k).eval (v k) = 1 ∧ (P v y).eval (v k) = y k := by
  have h0 : ∀ i, i ≠ k → (L v i).eval (v k) = 0 := fun i hi => Lagrange.eval_basis_of_ne hi (Finset.mem_univ k)
  have h1 : (L v k).eval (v k) = 1 := Lagrange.eval_basis_self hv.injOn (Finset.mem_univ k)
  refine ⟨h0, h1, ?_⟩
  rw [lagrangeov, Finset.sum_eq_single k (fun i _ hi => by rw [h0 i hi, mul_zero]) (by simp), h1, mul_one]

example := v_vozlih (![0, 1]) (![2, 3]) (by intro i j; fin_cases i <;> fin_cases j <;> simp) 0

/-- Dokaz enoličnosti, število ničel.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#dokaz-enolicnost
besedilo: »Neničelni polinom stopnje največ $n$ ima največ $n$ ničel, zato je $p - q = 0$.« -/
theorem enolicnost {n : ℕ} (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) :
    (∀ r : ℝ[X], r ≠ 0 → r.natDegree ≤ n → {x | r.eval x = 0}.ncard ≤ n) ∧
    ∀ p q : ℝ[X], p.natDegree ≤ n → q.natDegree ≤ n → (∀ i, p.eval (v i) = q.eval (v i)) → p - q = 0 := by
  refine ⟨fun r hr hn => ?_, fun p q hp hq h => sub_eq_zero.mpr ?_⟩
  · have : {x | r.eval x = 0} = (r.roots.toFinset : Set ℝ) := by ext x; simp [hr]
    rw [this, Set.ncard_coe_finset]
    exact (Multiset.toFinset_card_le _).trans ((card_roots' r).trans hn)
  · exact Polynomial.eq_of_degrees_lt_of_eval_index_eq Finset.univ hv.injOn (deg_lt hp) (deg_lt hq) fun i _ => h i

example := (enolicnost (![0, 1]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)).1 X X_ne_zero natDegree_X_le
example := (enolicnost (![0, 1]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)).2 X X natDegree_X_le natDegree_X_le fun _ => rfl

/-- Izrek o obstoju in enoličnosti.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#obstoj-in-enolicnost
besedilo: »Potem obstaja natanko en polinom $p$ stopnje največ $n$, za katerega je $p(x_i) = y_i$ za vse $i$.« -/
theorem obstoj_enolicnost {n : ℕ} (v y : Fin (n + 1) → ℝ) (hv : Function.Injective v) :
    ∃! p : ℝ[X], p.natDegree ≤ n ∧ ∀ i, p.eval (v i) = y i :=
  ⟨P v y, ⟨(stopnja v y hv).2, fun i => (v_vozlih v y hv i).2.2⟩, fun q hq => sub_eq_zero.mp
    ((enolicnost v hv).2 q (P v y) hq.1 (stopnja v y hv).2 fun i => by rw [hq.2 i, (v_vozlih v y hv i).2.2])⟩

example := obstoj_enolicnost (![0, 1]) (![2, 3]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)

/-- pomozno -/
theorem je_P {n : ℕ} {v y : Fin (n + 1) → ℝ} (hv : Function.Injective v) {p : ℝ[X]} (hp : p.natDegree ≤ n) (h : ∀ i, p.eval (v i) = y i) :
    p = P v y :=
  (obstoj_enolicnost v y hv).unique ⟨hp, h⟩ ⟨(stopnja v y hv).2, fun i => (v_vozlih v y hv i).2.2⟩

/-- Pogoj »različni vozli«: pri enakih vozlih z različnima vrednostma polinoma ni.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#razlicni-vozli
besedilo: »Pogoj »različni vozli« je nujen: pri enakih vozlih bi v imenovalcu dobili nič.« -/
theorem razlicni {n : ℕ} (v : Fin (n + 1) → ℝ) (i j : Fin (n + 1)) (_hij : i ≠ j) (h : v i = v j) :
    v i - v j = 0 ∧ ∀ y : Fin (n + 1) → ℝ, y i ≠ y j → ¬ ∃ p : ℝ[X], ∀ k, p.eval (v k) = y k :=
  ⟨sub_eq_zero.mpr h, fun _ hy ⟨_, hp⟩ => hy (by rw [← hp i, ← hp j, h])⟩

example := razlicni (![1, 1]) 0 1 (by decide) rfl
example := (razlicni (![1, 1]) 0 1 (by decide) rfl).2 (![0, 1]) (by simp)

/-- Tri točke na isti premici: polinom iz izreka ima stopnjo 1 (naklon k ≠ 0) in ne 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#najvec-n
besedilo: »gre skozi tri točke na isti premici polinom stopnje $1$ in ne $2$.« -/
theorem na_premici (v : Fin 3 → ℝ) (hv : Function.Injective v) (k m : ℝ) (hk : k ≠ 0) :
    (P v fun i => k * v i + m).natDegree = 1 := by
  rw [← je_P (n := 2) hv (p := C k * X + C m) (natDegree_linear_le.trans (by norm_num)) (by simp)]
  exact natDegree_linear hk

example := na_premici (![0, 1, 2]) (by intro i j; fin_cases i <;> fin_cases j <;> simp) 1 0 one_ne_zero

/-- Premisli: vsota vseh baznih polinomov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#vsota-utezi
besedilo: »Uteži se torej vedno seštejejo v $1$, čeprav je katera lahko negativna.« -/
theorem vsota_utezi {n : ℕ} (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) :
    (∀ x, ∑ i, (L v i).eval x = 1) ∧ (L ![0, 1] (0 : Fin 2)).eval 2 < 0 := by
  refine ⟨fun x => ?_, by simp [Lv]; norm_num⟩
  have h := congrArg (eval x) (Lagrange.sum_basis (s := Finset.univ) hv.injOn Finset.univ_nonempty)
  rwa [eval_finsetSum, eval_one] at h

example := vsota_utezi (![0, 1]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)

/-- Premisli, razlaga: vsota je polinom za podatke y_i = 1.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#vsota-je-interpolant
besedilo: »Vsota vseh $L_i(x)$ je interpolacijski polinom za podatke $y_i = 1$.« -/
theorem vsota_interpolant {n : ℕ} (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) : ∑ i, L v i = P v (fun _ => 1) ∧ P v (fun _ => 1) = 1 :=
  ⟨by simp [P], (je_P hv (by simp) (by simp)).symm⟩

example := vsota_interpolant (![0, 1]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)

/-- pomozno -/
theorem pol_glad (r : ℝ[X]) (k : ℕ) : ContDiff ℝ k fun t => r.eval t := by simpa [coe_aeval_eq_eval] using contDiff_aeval (𝕜 := ℝ) r k

/-- pomozno – k-ti odvod polinoma stopnje največ k -/
theorem pol_odv (k : ℕ) (r : ℝ[X]) : iteratedDeriv k (fun t => r.eval t) = fun t => (derivative^[k] r).eval t := by
  induction k generalizing r with
  | zero => simp
  | succ k ih =>
    have : deriv (fun t => r.eval t) = fun t => (derivative r).eval t := funext fun t => r.deriv
    rw [iteratedDeriv_succ', this, ih, Function.iterate_succ_apply]

/-- pomozno -/
theorem pol_vod {k : ℕ} {r : ℝ[X]} (hr : r.natDegree ≤ k) (x : ℝ) : (derivative^[k] r).eval x = k ! * r.coeff k := by
  have h : (derivative^[k] r).natDegree ≤ 0 := (natDegree_iterate_derivative r k).trans (by omega)
  rw [eq_C_of_natDegree_le_zero h, eval_C, coeff_iterate_derivative, zero_add, Nat.descFactorial_self, nsmul_eq_mul]

/-- pomozno -/
theorem odv_razl {a b : ℝ} (hab : a < b) {k : ℕ} {f : ℝ → ℝ} (hf : ContDiffOn ℝ k f (Icc a b)) {r : ℝ[X]} (hr : r.natDegree ≤ k)
    {ξ : ℝ} (hξ : ξ ∈ Icc a b) :
    iteratedDerivWithin k (fun t => f t - r.eval t) (Icc a b) ξ = iteratedDerivWithin k f (Icc a b) ξ - k ! * r.coeff k := by
  have hu := uniqueDiffOn_Icc hab
  have hc : ContDiff ℝ k fun t => r.eval t := pol_glad r k
  have := iteratedDerivWithin_sub hξ hu (hf ξ hξ) hc.contDiffAt.contDiffWithinAt
  rw [iteratedDerivWithin_eq_iteratedDeriv hu hc.contDiffAt hξ, pol_odv] at this
  rw [← pol_vod hr ξ]; exact this

/-- pomozno – Rolleov izrek, uporabljen n-krat; ničle in ξ so v [u; w] ⊆ [a; b] -/
theorem rolle_n {a b u w : ℝ} (hab : a < b) (hs : Icc u w ⊆ Icc a b) : ∀ (n : ℕ) (g : ℝ → ℝ), ContDiffOn ℝ n g (Icc a b) → ∀ Z : Finset ℝ,
    (∀ z ∈ Z, z ∈ Icc u w ∧ g z = 0) → n + 1 ≤ Z.card → ∃ ξ ∈ Icc u w, iteratedDerivWithin n g (Icc a b) ξ = 0
  | 0, g, _, Z, hZ, hc => by
    obtain ⟨z, hz⟩ := Finset.card_pos.mp (by omega : 0 < Z.card)
    exact ⟨z, (hZ z hz).1, by rw [iteratedDerivWithin_zero]; exact (hZ z hz).2⟩
  | n + 1, g, hg, Z, hZ, hc => by
    obtain ⟨Y, hY, hYc⟩ := Finset.exists_subset_card_eq hc
    let e := Y.orderEmbOfFin hYc
    have he : ∀ i, e i ∈ Icc u w ∧ g (e i) = 0 := fun i => hZ _ (hY (Y.orderEmbOfFin_mem hYc i))
    have key : ∀ i : Fin (n + 1), ∃ c ∈ Ioo (e i.castSucc) (e i.succ), derivWithin g (Icc a b) c = 0 := fun i => by
      have hsub : Icc (e i.castSucc) (e i.succ) ⊆ Icc u w := Icc_subset_Icc (he _).1.1 (he _).1.2
      obtain ⟨c, hc, h⟩ := exists_deriv_eq_zero (e.strictMono (Fin.castSucc_lt_succ (i := i)))
        (hg.continuousOn.mono (hsub.trans hs)) ((he _).2.trans (he _).2.symm)
      refine ⟨c, hc, ?_⟩
      rw [derivWithin_of_mem_nhds, h]
      exact mem_of_superset (Icc_mem_nhds hc.1 hc.2) (hsub.trans hs)
    choose c hc hc0 using key
    have hm : StrictMono c := fun i j hij => (hc i).2.trans_le ((e.monotone (by
      rw [Fin.le_def]; simp only [Fin.val_succ, Fin.val_castSucc]; exact hij)).trans (hc j).1.le)
    rw [iteratedDerivWithin_succ']
    refine rolle_n hab hs n _ (hg.derivWithin (uniqueDiffOn_Icc hab) (by norm_cast)) (Finset.univ.image c) (fun z hz => ?_) ?_
    · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hz
      exact ⟨⟨(he _).1.1.trans (hc i).1.le, (hc i).2.le.trans (he _).1.2⟩, hc0 i⟩
    · rw [Finset.card_image_of_injective _ hm.injective]; simp

/-- Izrek o napaki interpolacije. Odvod na robu [a; b] je enostranski (`iteratedDerivWithin`).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#napaka-interpolacije
besedilo: »$$f(x) - p(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}\,\omega(x)$$« -/
theorem napaka {n : ℕ} {a b : ℝ} (hab : a < b) (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) (hvI : ∀ i, v i ∈ Icc a b)
    (f : ℝ → ℝ) (hf : ContDiffOn ℝ (n + 1 : ℕ) f (Icc a b)) (x : ℝ) (hx : x ∈ Icc a b) :
    ∃ ξ ∈ Icc a b, f x - (P v fun i => f (v i)).eval x = iteratedDerivWithin (n + 1) f (Icc a b) ξ / (n + 1)! * ω v x := by
  have hp := v_vozlih v (fun i => f (v i)) hv
  by_cases hn : ∃ i, v i = x
  · obtain ⟨i, rfl⟩ := hn
    exact ⟨v i, hvI i, by rw [(hp i).2.2, sub_self, ω, Finset.prod_eq_zero (Finset.mem_univ i) (sub_self _), mul_zero]⟩
  · push Not at hn
    have hw : ω v x ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => sub_ne_zero.mpr (hn i).symm
    set p := P v fun i => f (v i)
    set K := (f x - p.eval x) / ω v x with hK
    set r := p + C K * Lagrange.nodal Finset.univ v with hr
    have hNd : (Lagrange.nodal Finset.univ v).natDegree = n + 1 := by rw [Lagrange.natDegree_nodal]; simp
    have hpd : p.natDegree ≤ n := (stopnja v _ hv).2
    have hrd : r.natDegree ≤ n + 1 := (natDegree_add_le _ _).trans (max_le (by omega) ((natDegree_C_mul_le _ _).trans hNd.le))
    have hrc : r.coeff (n + 1) = K := by
      have h1 := (Lagrange.nodal_monic (s := Finset.univ) (v := v)).coeff_natDegree
      rw [hNd] at h1
      rw [hr, coeff_add, coeff_eq_zero_of_natDegree_lt (by omega), coeff_C_mul, h1, zero_add, mul_one]
    have hre : ∀ t, r.eval t = p.eval t + K * ω v t := fun t => by simp [hr, Lagrange.eval_nodal, ω]
    have hxn : x ∉ Finset.univ.image v := by simpa using hn
    obtain ⟨ξ, hξ, h⟩ := rolle_n hab subset_rfl (n + 1) (fun t => f t - r.eval t) (hf.sub (pol_glad r (n + 1)).contDiffOn)
      (insert x (Finset.univ.image v)) (fun z hz => by
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact ⟨hx, by rw [hre, hK]; field_simp; ring⟩
        · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hz
          refine ⟨hvI i, ?_⟩
          rw [hre, (hp i).2.2, ω, Finset.prod_eq_zero (Finset.mem_univ i) (sub_self _)]; ring)
      (by rw [Finset.card_insert_of_notMem hxn, Finset.card_image_of_injective _ hv]; simp)
    refine ⟨ξ, hξ, ?_⟩
    rw [odv_razl hab hf hrd hξ, hrc] at h
    have hF : ((n + 1)! : ℝ) ≠ 0 := by exact_mod_cast (n + 1).factorial_ne_zero
    rw [show iteratedDerivWithin (n + 1) f (Icc a b) ξ = (n + 1)! * K by linarith, hK]
    field_simp

example := napaka (n := 1) zero_lt_one (![0, 1]) (by intro i j; fin_cases i <;> fin_cases j <;> simp)
  (by intro i; fin_cases i <;> simp) (fun x => x) contDiff_id.contDiffOn 1 (by norm_num)

/-- pomozno -/
theorem p2 (g : Fin (1 + 1) → ℝ) : ∏ i, g i = g 0 * g 1 := Fin.prod_univ_two g
/-- pomozno -/
theorem s2 (g : Fin (1 + 1) → ℝ) : ∑ i, g i = g 0 + g 1 := Fin.sum_univ_two g
/-- pomozno -/
theorem p3 (g : Fin (2 + 1) → ℝ) : ∏ i, g i = g 0 * g 1 * g 2 := Fin.prod_univ_three g
/-- pomozno -/
theorem s3 (g : Fin (2 + 1) → ℝ) : ∑ i, g i = g 0 + g 1 + g 2 := Fin.sum_univ_three g
/-- pomozno -/
theorem p5 (g : Fin (4 + 1) → ℝ) : ∏ i, g i = g 0 * g 1 * g 2 * g 3 * g 4 := Fin.prod_univ_five g
/-- pomozno -/
theorem s5 (g : Fin (4 + 1) → ℝ) : ∑ i, g i = g 0 + g 1 + g 2 + g 3 + g 4 := Fin.sum_univ_five g

/-- pomozno – injektivnost naraščajočega nabora vozlov -/
theorem inj2 {a b : ℝ} (h : a ≠ b) : Function.Injective ![a, b] := by
  intro i j; fin_cases i <;> fin_cases j <;> simp [h, h.symm]

/-- pomozno -/
theorem lin_P (x₀ x₁ y₀ y₁ x : ℝ) : (P ![x₀, x₁] ![y₀, y₁]).eval x = lin x₀ x₁ y₀ y₁ x := by
  rw [lagrangeov]; simp [Lv, s2, p2, lin]

/-- Premica skozi dve točki: graf gre skozi obe točki in je premica.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#premica
besedilo: »$$p(x) = y_0 \cdot \frac{x - x_1}{x_0 - x_1} + y_1 \cdot \frac{x - x_0}{x_1 - x_0}$$« -/
theorem premica (x₀ x₁ y₀ y₁ : ℝ) (h : x₀ ≠ x₁) :
    lin x₀ x₁ y₀ y₁ x₀ = y₀ ∧ lin x₀ x₁ y₀ y₁ x₁ = y₁ ∧ ∀ x, lin x₀ x₁ y₀ y₁ x = y₀ + (y₁ - y₀) / (x₁ - x₀) * (x - x₀) := by
  have h1 := sub_ne_zero.mpr h
  have h2 := sub_ne_zero.mpr h.symm
  refine ⟨by simp [lin, div_self h1], by simp [lin, div_self h2], fun x => ?_⟩
  rw [lin, show x₀ - x₁ = -(x₁ - x₀) by ring]; field_simp; ring

example := premica 0 1 2 3 zero_ne_one

/-- Uteži premice v vozlih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#premica-utezi
besedilo: »Prvi ulomek je v $x_0$ enak $1$, v $x_1$ pa $0$. Drugi se obnaša ravno obratno.« -/
theorem premica_utezi (x₀ x₁ : ℝ) (h : x₀ ≠ x₁) : (x₀ - x₁) / (x₀ - x₁) = 1 ∧ (x₁ - x₁) / (x₀ - x₁) = 0 ∧
    (x₀ - x₀) / (x₁ - x₀) = 0 ∧ (x₁ - x₀) / (x₁ - x₀) = 1 :=
  ⟨div_self (sub_ne_zero.mpr h), by simp, by simp, div_self (sub_ne_zero.mpr h.symm)⟩

example := premica_utezi 0 1 zero_ne_one

/-- Faktor jekla pri 550 °C, uteži sta 1/2 in 1/2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#faktor-550
besedilo: »po premici $k_y = \frac{0{,}78 + 0{,}47}{2} = 0{,}625$.« -/
theorem faktor_550 : lin 500 600 0.78 0.47 550 = (0.78 + 0.47) / 2 ∧ ((0.78 + 0.47) / 2 : ℝ) = 0.625 ∧
    ((550 : ℝ) - 600) / (500 - 600) = 1 / 2 ∧ ((550 : ℝ) - 500) / (600 - 500) = 1 / 2 := by norm_num [lin]

/-- Bliže ko smo vozlu, večja je utež.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#blize-vozlu
besedilo: »Bliže ko smo vozlu, večja je njegova utež.« -/
theorem blize (x₀ x₁ s t : ℝ) (hs : x₀ ≤ s) (hst : s < t) (ht : t ≤ x₁) : (t - x₁) / (x₀ - x₁) < (s - x₁) / (x₀ - x₁) ∧
    (s - x₀) / (x₁ - x₀) < (t - x₀) / (x₁ - x₀) := by
  have h : 0 < x₁ - x₀ := by linarith
  refine ⟨?_, by gcongr⟩
  rw [← neg_div_neg_eq, ← neg_div_neg_eq (s - x₁), neg_sub, neg_sub, neg_sub]; gcongr

example := blize 0 1 0 1 le_rfl one_pos le_rfl

/-- pomozno -/
theorem inj5 : Function.Injective (![1, 2, 3, 4, 5] : Fin 5 → ℝ) := by
  intro i j; fin_cases i <;> fin_cases j <;> norm_num

/-- pomozno – napetosti iz tabele -/
theorem polinom_6 (y : Fin 5 → ℝ) : (P ![1, 2, 3, 4, 5] y).eval 6 = y 0 - 5 * y 1 + 10 * y 2 - 10 * y 3 + 5 * y 4 ∧
    (P ![1, 2, 3, 4, 5] y).eval 0 = 5 * y 0 - 10 * y 1 + 10 * y 2 - 5 * y 3 + y 4 := by
  constructor <;>
  · rw [lagrangeov]
    simp only [Lv, s5, p5]
    simp
    norm_num
    ring

/-- Uvod: skozi pet meritev gre natanko en polinom stopnje največ 4, ta pa je res četrte stopnje.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#uvod-en-polinom
besedilo: »Skozi pet točk gre natanko en polinom četrte stopnje.« -/
theorem uvod_en : (∃! p : ℝ[X], p.natDegree ≤ 4 ∧ ∀ i, p.eval ((![1, 2, 3, 4, 5] : Fin 5 → ℝ) i) = (![72, 138, 213, 279, 352] : Fin 5 → ℝ) i) ∧
    ∃! p : ℝ[X], p.natDegree = 4 ∧ ∀ i, p.eval ((![1, 2, 3, 4, 5] : Fin 5 → ℝ) i) = (![72, 138, 213, 279, 352] : Fin 5 → ℝ) i := by
  have h := obstoj_enolicnost (n := 4) ![1, 2, 3, 4, 5] ![72, 138, 213, 279, 352] inj5
  refine ⟨h, ?_⟩
  obtain ⟨p, ⟨hd, hi⟩, hu⟩ := h
  refine ⟨p, ⟨le_antisymm hd (not_lt.1 fun c => ?_), hi⟩, fun q hq => hu q ⟨hq.1.le, hq.2⟩⟩
  have e := je_P (n := 3) (v := ![1, 2, 3, 4]) (y := ![72, 138, 213, 279]) (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) (Nat.lt_succ_iff.1 c)
    (fun i => by have h0 := hi 0; have h1 := hi 1; have h2 := hi 2; have h3 := hi 3; fin_cases i <;> assumption)
  have h5 : p.eval 5 = 352 := hi 4
  rw [e, lagrangeov] at h5
  simp only [Lv, show ∀ g : Fin (3 + 1) → ℝ, ∑ i, g i = g 0 + g 1 + g 2 + g 3 from Fin.sum_univ_four,
    show ∀ g : Fin (3 + 1) → ℝ, ∏ i, g i = g 0 * g 1 * g 2 * g 3 from Fin.prod_univ_four] at h5
  simp at h5
  norm_num at h5

/-- Uvod: napoved polinoma pri 6.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#uvod-polinom-6
besedilo: »Njegov polinom napove $482\,\mathrm{MPa}$.« -/
theorem uvod_6 : (P ![1, 2, 3, 4, 5] ![72, 138, 213, 279, 352]).eval 6 = 482 := by
  rw [(polinom_6 _).1]; simp; norm_num

/-- Uvod: napoved polinoma pri 0.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#uvod-polinom-0
besedilo: »Neobremenjeni palici pri raztezku $0$ pa pripiše napetost $67\,\mathrm{MPa}$, kar je nesmisel.« -/
theorem uvod_0 : (P ![1, 2, 3, 4, 5] ![72, 138, 213, 279, 352]).eval 0 = 67 := by
  rw [(polinom_6 _).2]; simp; norm_num

/-- Utež srednje meritve pri x = 6.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#utez-10
besedilo: »Srednja od petih meritev ima pri $x = 6$ utež $\frac{5 \cdot 4 \cdot 2 \cdot 1}{2 \cdot 1 \cdot (-1) \cdot (-2)} = 10$« -/
theorem utez_10 : (L (![1, 2, 3, 4, 5] : Fin 5 → ℝ) 2).eval 6 = 5 * 4 * 2 * 1 / (2 * 1 * (-1) * (-2)) ∧
    (5 * 4 * 2 * 1 / (2 * 1 * (-1) * (-2)) : ℝ) = 10 := by
  refine ⟨?_, by norm_num⟩
  simp only [Lv, p5]; simp; norm_num

/-- Ocena napake linearne interpolacije med sosednjima vozloma x₀ in x₀ + h.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#ocena-linearne
besedilo: »$$|f(x) - p(x)| \le \frac{M_2 h^2}{8}$$« -/
theorem ocena_lin (f : ℝ → ℝ) (x₀ h M₂ : ℝ) (hh : 0 < h) (hf : ContDiffOn ℝ 2 f (Icc x₀ (x₀ + h)))
    (hM : ∀ t ∈ Icc x₀ (x₀ + h), |iteratedDerivWithin 2 f (Icc x₀ (x₀ + h)) t| ≤ M₂) (x : ℝ) (hx : x ∈ Icc x₀ (x₀ + h)) :
    |f x - lin x₀ (x₀ + h) (f x₀) (f (x₀ + h)) x| ≤ M₂ * h ^ 2 / 8 := by
  have hab : x₀ < x₀ + h := by linarith
  obtain ⟨ξ, hξ, e⟩ := napaka (n := 1) hab ![x₀, x₀ + h] (inj2 hab.ne)
    (by intro i; fin_cases i <;> simp [hh.le]) f (by exact_mod_cast hf) x hx
  have hP : (P ![x₀, x₀ + h] fun i => f (![x₀, x₀ + h] i)).eval x = lin x₀ (x₀ + h) (f x₀) (f (x₀ + h)) x := by
    rw [← lin_P]; congr 2; ext i; fin_cases i <;> rfl
  rw [hP] at e
  rw [e, abs_mul, abs_div]
  have hw : |ω ![x₀, x₀ + h] x| ≤ h ^ 2 / 4 := by
    simp only [ω, p2, Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [abs_le]; constructor <;> nlinarith [hx.1, hx.2, sq_nonneg (2 * (x - x₀) - h), mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]
  have hm := hM ξ hξ
  have h2 : |(((1 + 1)! : ℕ) : ℝ)| = 2 := by norm_num [Nat.factorial]
  rw [h2]
  calc |iteratedDerivWithin 2 f (Icc x₀ (x₀ + h)) ξ| / 2 * |ω ![x₀, x₀ + h] x| ≤ M₂ / 2 * (h ^ 2 / 4) := by
        have h0 : 0 ≤ M₂ / 2 := by linarith [abs_nonneg (iteratedDerivWithin 2 f (Icc x₀ (x₀ + h)) ξ)]
        gcongr
    _ = M₂ * h ^ 2 / 8 := by ring

example := ocena_lin (fun _ => 0) 0 1 0 one_pos contDiffOn_const (fun t _ => by simp) 0 (by norm_num)

/-- Največja vrednost |ω| med sosednjima vozloma.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#omega-najvec
besedilo: »Med njima je $|\omega(x)|$ največji na sredini in meri $\frac{h^2}{4}$.« -/
theorem omega_max (x₀ h : ℝ) (hh : 0 < h) : |ω ![x₀, x₀ + h] (x₀ + h / 2)| = h ^ 2 / 4 ∧
    ∀ x ∈ Icc x₀ (x₀ + h), x ≠ x₀ + h / 2 → |ω ![x₀, x₀ + h] x| < h ^ 2 / 4 := by
  simp only [ω, p2, Matrix.cons_val_zero, Matrix.cons_val_one]
  refine ⟨by rw [show (x₀ + h / 2 - x₀) * (x₀ + h / 2 - (x₀ + h)) = -(h ^ 2 / 4) by ring, abs_neg, abs_of_pos (by positivity)], fun x hx hn => ?_⟩
  have h1 : 0 < (x - (x₀ + h / 2)) ^ 2 := by have := sub_ne_zero.mpr hn; positivity
  rw [abs_lt]; constructor <;> nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]

example := omega_max 0 1 one_pos
example := (omega_max 0 1 one_pos).2 0 (by norm_num) (by norm_num)

/-- Dvakrat gostejša tabela.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#gostejsa-tabela
besedilo: »Pri dvakrat gostejši tabeli je ta meja napake štirikrat manjša.« -/
theorem gostejsa (M₂ h : ℝ) : M₂ * (h / 2) ^ 2 / 8 = M₂ * h ^ 2 / 8 / 4 := by ring

/-- Vsota kvadratov ostankov S(c₀, c₁). -/
noncomputable def S {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : ℝ := ∑ i, (y i - c₀ - c₁ * x i) ^ 2

/-- Normalni sistem za premico (N je število meritev). -/
def NS {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : Prop :=
  Fintype.card ι * c₀ + c₁ * ∑ i, x i = ∑ i, y i ∧ c₀ * ∑ i, x i + c₁ * ∑ i, x i ^ 2 = ∑ i, x i * y i

/-- Naklon najboljše premice. -/
noncomputable def k₁ {ι : Type*} [Fintype ι] (x y : ι → ℝ) : ℝ :=
  (Fintype.card ι * ∑ i, x i * y i - (∑ i, x i) * ∑ i, y i) / (Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2)

/-- Začetna vrednost najboljše premice. -/
noncomputable def k₀ {ι : Type*} [Fintype ι] (x y : ι → ℝ) : ℝ := (∑ i, y i - k₁ x y * ∑ i, x i) / Fintype.card ι

/-- pomozno -/
theorem vs0 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : ∑ i, (y i - c₀ - c₁ * x i) = ∑ i, y i - (Fintype.card ι * c₀ + c₁ * ∑ i, x i) := by
  simp only [Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring

/-- pomozno -/
theorem vs1 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : ∑ i, x i * (y i - c₀ - c₁ * x i) = ∑ i, x i * y i - (c₀ * ∑ i, x i + c₁ * ∑ i, x i ^ 2) := by
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- Parcialni odvod po c₀ in ničla.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#odvod-c0
besedilo: »po $c_0$: $-2\sum (y_i - c_0 - c_1 x_i) = 0$« -/
theorem odvod_c0 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : HasDerivAt (fun c => S x y c c₁) (-2 * ∑ i, (y i - c₀ - c₁ * x i)) c₀ ∧
    ((∀ c, S x y c₀ c₁ ≤ S x y c c₁) → -2 * ∑ i, (y i - c₀ - c₁ * x i) = 0) := by
  have h : HasDerivAt (fun c => S x y c c₁) (-2 * ∑ i, (y i - c₀ - c₁ * x i)) c₀ := by
    rw [Finset.mul_sum]
    refine HasDerivAt.fun_sum fun i _ => ?_
    have := ((((hasDerivAt_id c₀).const_sub (y i)).sub_const (c₁ * x i)).pow 2)
    convert this using 1
    · ext c; simp
    · simp
  exact ⟨h, fun hm => IsLocalMin.hasDerivAt_eq_zero (Filter.Eventually.of_forall hm) h⟩

example := (odvod_c0 (fun _ : Fin 1 => 0) (fun _ => 0) 0 0).2 fun c => by simp [S]; positivity

/-- Parcialni odvod po c₁ in ničla.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#odvod-c1
besedilo: »po $c_1$: $-2\sum x_i (y_i - c_0 - c_1 x_i) = 0$« -/
theorem odvod_c1 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) : HasDerivAt (fun c => S x y c₀ c) (-2 * ∑ i, x i * (y i - c₀ - c₁ * x i)) c₁ ∧
    ((∀ c, S x y c₀ c₁ ≤ S x y c₀ c) → -2 * ∑ i, x i * (y i - c₀ - c₁ * x i) = 0) := by
  have h : HasDerivAt (fun c => S x y c₀ c) (-2 * ∑ i, x i * (y i - c₀ - c₁ * x i)) c₁ := by
    rw [Finset.mul_sum]
    refine HasDerivAt.fun_sum fun i _ => ?_
    have := (((hasDerivAt_id c₁).mul_const (x i)).const_sub (y i - c₀)).pow 2
    convert this using 1
    · ext c; simp
    · simp; ring
  exact ⟨h, fun hm => IsLocalMin.hasDerivAt_eq_zero (Filter.Eventually.of_forall hm) h⟩

example := (odvod_c1 (fun _ : Fin 1 => 0) (fun _ => 0) 0 0).2 fun c => by simp [S]

/-- Prva normalna enačba: iz odvoda po c₀.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#normalna-1
besedilo: »$$N c_0 + c_1 \sum x_i = \sum y_i$$« -/
theorem normalna_1 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) :
    -2 * ∑ i, (y i - c₀ - c₁ * x i) = 0 ↔ Fintype.card ι * c₀ + c₁ * ∑ i, x i = ∑ i, y i := by
  rw [vs0]; constructor <;> intro h <;> linarith

/-- Druga normalna enačba: iz odvoda po c₁.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#normalna-2
besedilo: »$$c_0 \sum x_i + c_1 \sum x_i^2 = \sum x_i y_i$$« -/
theorem normalna_2 {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) :
    -2 * ∑ i, x i * (y i - c₀ - c₁ * x i) = 0 ↔ c₀ * ∑ i, x i + c₁ * ∑ i, x i ^ 2 = ∑ i, x i * y i := by
  rw [vs1]; constructor <;> intro h <;> linarith

/-- Ostanki rešitve normalnega sistema.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#pogoja-ostankov
besedilo: »Njeni ostanki po normalnih enačbah ustrezajo pogojema $\sum r_i = 0$ in $\sum x_i r_i = 0$.« -/
theorem pogoja {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ : ℝ) :
    NS x y c₀ c₁ ↔ ∑ i, (y i - (c₀ + c₁ * x i)) = 0 ∧ ∑ i, x i * (y i - (c₀ + c₁ * x i)) = 0 := by
  simp only [← sub_sub]
  rw [vs0, vs1, sub_eq_zero, sub_eq_zero, NS, eq_comm, @eq_comm _ (c₀ * _ + _)]

/-- Imenovalec: identiteta in pozitivnost.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#imenovalec
besedilo: »Imenovalec je $N\sum x_i^2 - (\sum x_i)^2 = N \sum (x_i - \bar{x})^2$ in je pozitiven, ker vsi $x_i$ niso enaki.« -/
theorem imenovalec {ι : Type*} [Fintype ι] (x : ι → ℝ) (hx : ∃ i j, x i ≠ x j) :
    Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2 = Fintype.card ι * ∑ i, (x i - (∑ j, x j) / Fintype.card ι) ^ 2 ∧
    0 < Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2 := by
  obtain ⟨i, j, hij⟩ := hx
  have hN : (0 : ℝ) < Fintype.card ι := by exact_mod_cast Fintype.card_pos_iff.mpr ⟨i⟩
  have e : Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2 = Fintype.card ι * ∑ i, (x i - (∑ j, x j) / Fintype.card ι) ^ 2 := by
    simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
      nsmul_eq_mul]
    field_simp; ring
  refine ⟨e, e ▸ mul_pos hN ?_⟩
  by_contra h
  have h0 : ∑ i, (x i - (∑ j, x j) / Fintype.card ι) ^ 2 = 0 := le_antisymm (not_lt.mp h) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp h0
  have hi := pow_eq_zero_iff two_ne_zero |>.mp (h1 i (Finset.mem_univ i))
  have hj := pow_eq_zero_iff two_ne_zero |>.mp (h1 j (Finset.mem_univ j))
  exact hij (by linarith)

example := imenovalec (![0, 1] : Fin 2 → ℝ) ⟨0, 1, by simp⟩

/-- pomozno -/
theorem res {ι : Type*} [Fintype ι] (x y : ι → ℝ) (hx : ∃ i j, x i ≠ x j) (c₀ c₁ : ℝ) : NS x y c₀ c₁ ↔ c₁ = k₁ x y ∧ c₀ = k₀ x y := by
  have hD := (imenovalec x hx).2.ne'
  obtain ⟨i, -, -⟩ := hx
  have hN : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast (Fintype.card_pos_iff.mpr ⟨i⟩).ne'
  constructor
  · rintro ⟨h1, h2⟩
    have hc : c₁ = k₁ x y := by rw [k₁, eq_div_iff hD]; linear_combination Fintype.card ι * h2 - (∑ i, x i) * h1
    exact ⟨hc, by rw [k₀, eq_div_iff hN, ← hc]; linear_combination h1⟩
  · rintro ⟨rfl, rfl⟩
    have h1 : k₁ x y * (Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2) = Fintype.card ι * ∑ i, x i * y i - (∑ i, x i) * ∑ i, y i := div_mul_cancel₀ _ hD
    have h0 : k₀ x y * Fintype.card ι = ∑ i, y i - k₁ x y * ∑ i, x i := div_mul_cancel₀ _ hN
    exact ⟨by linear_combination h0, mul_left_cancel₀ hN (by linear_combination h1 + (∑ i, x i) * h0)⟩

/-- Formula za naklon: iz normalnega sistema, ko vsi x niso enaki.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naklon
besedilo: »$$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - \left(\sum x_i\right)^2}$$« -/
theorem naklon {ι : Type*} [Fintype ι] (x y : ι → ℝ) (hx : ∃ i j, x i ≠ x j) (c₀ c₁ : ℝ) (h : NS x y c₀ c₁) :
    c₁ = (Fintype.card ι * ∑ i, x i * y i - (∑ i, x i) * ∑ i, y i) / (Fintype.card ι * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2) :=
  ((res x y hx c₀ c₁).mp h).1

example := naklon (![0, 1] : Fin 2 → ℝ) (![0, 0]) ⟨0, 1, by simp⟩ 0 0 (by simp [NS])

/-- Formula za začetno vrednost.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#zacetna-vrednost
besedilo: »$$c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$$« -/
theorem zacetna {ι : Type*} [Fintype ι] (x y : ι → ℝ) [Nonempty ι] (c₀ c₁ : ℝ) (h : NS x y c₀ c₁) : c₀ = (∑ i, y i - c₁ * ∑ i, x i) / Fintype.card ι := by
  have hN : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [eq_div_iff hN]; linear_combination h.1

example := zacetna (![0, 1] : Fin 2 → ℝ) (![0, 0]) 0 0 (by simp [NS])

/-- Dokaz: vsota kvadratov za drugo premico (r_i so ostanki rešitve normalnega sistema).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#razcep-vsote
besedilo: »$$S' = \sum (r_i - \alpha - \beta x_i)^2 = \sum r_i^2 + \sum (\alpha + \beta x_i)^2$$« -/
theorem razcep {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ α β : ℝ) (h : NS x y c₀ c₁) (r : ι → ℝ) (hr : ∀ i, r i = y i - (c₀ + c₁ * x i)) :
    S x y (c₀ + α) (c₁ + β) = ∑ i, (r i - α - β * x i) ^ 2 ∧ ∑ i, (r i - α - β * x i) ^ 2 = ∑ i, r i ^ 2 + ∑ i, (α + β * x i) ^ 2 := by
  have hp := (pogoja x y c₀ c₁).mp h
  simp only [← hr] at hp
  refine ⟨Finset.sum_congr rfl fun i _ => by rw [hr i]; ring, ?_⟩
  have e : ∑ i, (r i - α - β * x i) ^ 2 = ∑ i, r i ^ 2 + ∑ i, (α + β * x i) ^ 2 - 2 * α * ∑ i, r i - 2 * β * ∑ i, x i * r i := by
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [e, hp.1, hp.2]; ring

example := razcep (![0, 1] : Fin 2 → ℝ) (![0, 0]) 0 0 1 1 (by simp [NS]) (fun _ => 0) (by intro i; fin_cases i <;> simp)

/-- Dokaz: kdaj je dodana vsota nič.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#le-nicelna-sprememba
besedilo: »Pri dveh različnih $x_i$ je to mogoče le za $\alpha = \beta = 0$.« -/
theorem le_nic {ι : Type*} (x : ι → ℝ) (hx : ∃ i j, x i ≠ x j) (α β : ℝ) (h : ∀ i, α + β * x i = 0) : α = 0 ∧ β = 0 := by
  obtain ⟨i, j, hij⟩ := hx
  have hb : β = 0 := (mul_eq_zero.mp (show β * (x i - x j) = 0 by linear_combination h i - h j)).resolve_right (sub_ne_zero.mpr hij)
  exact ⟨by have := h i; rwa [hb, zero_mul, add_zero] at this, hb⟩

example := le_nic (![0, 1] : Fin 2 → ℝ) ⟨0, 1, by simp⟩ 0 0 (by simp)

/-- Izrek o najboljši premici: minimum obstaja, je en sam in je edina rešitev normalnega sistema.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#najboljsa-premica
besedilo: »Če sta vsaj dva od $x_1, \dots, x_N$ različna, ima $S$ natanko en minimum, in sicer v edini rešitvi normalnega sistema.« -/
theorem najboljsa {ι : Type*} [Fintype ι] (x y : ι → ℝ) (hx : ∃ i j, x i ≠ x j) : ∃ c : ℝ × ℝ, NS x y c.1 c.2 ∧ (∀ d : ℝ × ℝ, NS x y d.1 d.2 → d = c) ∧
    (∀ d : ℝ × ℝ, d ≠ c → S x y c.1 c.2 < S x y d.1 d.2) := by
  have h : NS x y (k₀ x y) (k₁ x y) := (res x y hx _ _).mpr ⟨rfl, rfl⟩
  refine ⟨(k₀ x y, k₁ x y), h, fun d hd => Prod.ext ((res x y hx _ _).mp hd).2 ((res x y hx _ _).mp hd).1, fun d hd => ?_⟩
  have e := razcep x y _ _ (d.1 - k₀ x y) (d.2 - k₁ x y) h _ fun i => rfl
  rw [e.2, add_sub_cancel, add_sub_cancel] at e
  have hS : S x y (k₀ x y) (k₁ x y) = ∑ i, (y i - (k₀ x y + k₁ x y * x i)) ^ 2 := Finset.sum_congr rfl fun i _ => by ring
  rw [e.1, hS]
  refine lt_add_of_pos_right _ (lt_of_le_of_ne (Finset.sum_nonneg fun _ _ => sq_nonneg _) fun h0 => hd ?_)
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp h0.symm
  have h2 := le_nic x hx _ _ fun i => pow_eq_zero_iff two_ne_zero |>.mp (h1 i (Finset.mem_univ i))
  exact Prod.ext (sub_eq_zero.mp h2.1) (sub_eq_zero.mp h2.2)

example := najboljsa (![0, 1] : Fin 2 → ℝ) (![0, 0]) ⟨0, 1, by simp⟩

/-- Točka povprečij leži na najboljši premici.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tocka-povprecij
besedilo: »najboljša premica vedno gre skozi točko povprečij $(\bar{x}, \bar{y})$.« -/
theorem povprecji {ι : Type*} [Fintype ι] (x y : ι → ℝ) [Nonempty ι] (c₀ c₁ : ℝ) (h : NS x y c₀ c₁) :
    c₀ + c₁ * ((∑ i, x i) / Fintype.card ι) = (∑ i, y i) / Fintype.card ι := by
  have hN : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  field_simp; linear_combination h.1

example := povprecji (![0, 1] : Fin 2 → ℝ) (![0, 0]) 0 0 (by simp [NS])

/-- Vsota kvadratov za parabolo. -/
noncomputable def S₂ {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ c₂ : ℝ) : ℝ := ∑ i, (y i - (c₀ + c₁ * x i + c₂ * x i ^ 2)) ^ 2

/-- Normalni sistem za parabolo: ostanki krat 1, x, x². -/
def NS₂ {ι : Type*} [Fintype ι] (x y : ι → ℝ) (c₀ c₁ c₂ : ℝ) : Prop := ∑ i, (y i - (c₀ + c₁ * x i + c₂ * x i ^ 2)) = 0 ∧
  ∑ i, x i * (y i - (c₀ + c₁ * x i + c₂ * x i ^ 2)) = 0 ∧ ∑ i, x i ^ 2 * (y i - (c₀ + c₁ * x i + c₂ * x i ^ 2)) = 0

/-- pomozno -/
theorem par0 {ι : Type*} (x : ι → ℝ) (hx : ∃ i j k, x i ≠ x j ∧ x j ≠ x k ∧ x i ≠ x k) (a b c : ℝ) (h : ∀ i, a + b * x i + c * x i ^ 2 = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  obtain ⟨i, j, k, h1, h2, h3⟩ := hx
  have e1 : b + c * (x i + x j) = 0 :=
    (mul_eq_zero.mp (show (b + c * (x i + x j)) * (x i - x j) = 0 by linear_combination h i - h j)).resolve_right (sub_ne_zero.mpr h1)
  have e2 : b + c * (x i + x k) = 0 :=
    (mul_eq_zero.mp (show (b + c * (x i + x k)) * (x i - x k) = 0 by linear_combination h i - h k)).resolve_right (sub_ne_zero.mpr h3)
  have hc : c = 0 := (mul_eq_zero.mp (show c * (x j - x k) = 0 by linear_combination e1 - e2)).resolve_right (sub_ne_zero.mpr h2)
  have hb : b = 0 := by rwa [hc, zero_mul, add_zero] at e1
  exact ⟨by have := h i; rwa [hc, hb, zero_mul, zero_mul, add_zero, add_zero] at this, hb, hc⟩

/-- Parabola: normalni sistem ima natanko eno rešitev, ta da najmanjšo vsoto kvadratov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#parabola
besedilo: »Rešitev je ena sama, če so vsaj trije $x_i$ različni.« -/
theorem parabola {ι : Type*} [Fintype ι] (x y : ι → ℝ) (hx : ∃ i j k, x i ≠ x j ∧ x j ≠ x k ∧ x i ≠ x k) : ∃ c₀ c₁ c₂, NS₂ x y c₀ c₁ c₂ ∧
    (∀ d₀ d₁ d₂, NS₂ x y d₀ d₁ d₂ → d₀ = c₀ ∧ d₁ = c₁ ∧ d₂ = c₂) ∧
    ∀ d₀ d₁ d₂, S₂ x y c₀ c₁ c₂ ≤ S₂ x y d₀ d₁ d₂ ∧ (S₂ x y d₀ d₁ d₂ = S₂ x y c₀ c₁ c₂ → d₀ = c₀ ∧ d₁ = c₁ ∧ d₂ = c₂) := by
  let Φ : (ℝ × ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ × ℝ) :=
    { toFun := fun c => (∑ i, (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2), ∑ i, x i * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2),
        ∑ i, x i ^ 2 * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2))
      map_add' := fun c d => by
        simp only [Prod.fst_add, Prod.snd_add, Prod.mk_add_mk, ← Finset.sum_add_distrib]
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> exact Finset.sum_congr rfl fun i _ => by ring
      map_smul' := fun t c => by
        simp only [Prod.smul_fst, Prod.smul_snd, Prod.smul_mk, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> exact Finset.sum_congr rfl fun i _ => by ring }
  have hinj : Function.Injective Φ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro c hc
    have h1 : ∑ i, (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) = 0 := congrArg Prod.fst hc
    have h2 : ∑ i, x i * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) = 0 := congrArg (fun t => t.2.1) hc
    have h3 : ∑ i, x i ^ 2 * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) = 0 := congrArg (fun t => t.2.2) hc
    have h4 : ∑ i, (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) ^ 2 = 0 := by
      have : ∑ i, (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) ^ 2 = c.1 * ∑ i, (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) +
          c.2.1 * ∑ i, x i * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) + c.2.2 * ∑ i, x i ^ 2 * (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2) := by
        rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i _ => by ring
      rw [this, h1, h2, h3]; ring
    have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp h4
    obtain ⟨e1, e2, e3⟩ := par0 x hx _ _ _ fun i => pow_eq_zero_iff two_ne_zero |>.mp (h5 i (Finset.mem_univ i))
    exact Prod.ext e1 (Prod.ext e2 e3)
  have hNS : ∀ c : ℝ × ℝ × ℝ, NS₂ x y c.1 c.2.1 c.2.2 ↔ Φ c = (∑ i, y i, ∑ i, x i * y i, ∑ i, x i ^ 2 * y i) := fun c => by
    simp only [NS₂, mul_sub, Finset.sum_sub_distrib, sub_eq_zero, Φ, LinearMap.coe_mk, AddHom.coe_mk, Prod.mk.injEq]
    constructor <;> rintro ⟨h1, h2, h3⟩ <;> exact ⟨h1.symm, h2.symm, h3.symm⟩
  obtain ⟨c, hc⟩ := LinearMap.injective_iff_surjective.mp hinj (∑ i, y i, ∑ i, x i * y i, ∑ i, x i ^ 2 * y i)
  have hn := (hNS c).mpr hc
  refine ⟨c.1, c.2.1, c.2.2, hn, fun d₀ d₁ d₂ hd => ?_, fun d₀ d₁ d₂ => ?_⟩
  · have := hinj (((hNS (d₀, d₁, d₂)).mp hd).trans hc.symm)
    rw [← this]; exact ⟨rfl, rfl, rfl⟩
  · have e : S₂ x y d₀ d₁ d₂ = S₂ x y c.1 c.2.1 c.2.2 + ∑ i, ((d₀ - c.1) + (d₁ - c.2.1) * x i + (d₂ - c.2.2) * x i ^ 2) ^ 2 := by
      have : S₂ x y d₀ d₁ d₂ = S₂ x y c.1 c.2.1 c.2.2 + ∑ i, ((d₀ - c.1) + (d₁ - c.2.1) * x i + (d₂ - c.2.2) * x i ^ 2) ^ 2 -
          2 * (d₀ - c.1) * ∑ i, (y i - (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2)) -
          2 * (d₁ - c.2.1) * ∑ i, x i * (y i - (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2)) -
          2 * (d₂ - c.2.2) * ∑ i, x i ^ 2 * (y i - (c.1 + c.2.1 * x i + c.2.2 * x i ^ 2)) := by
        simp only [S₂, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun i _ => by ring
      rw [this, hn.1, hn.2.1, hn.2.2]; ring
    have h0 : 0 ≤ ∑ i, ((d₀ - c.1) + (d₁ - c.2.1) * x i + (d₂ - c.2.2) * x i ^ 2) ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
    refine ⟨by linarith, fun h => ?_⟩
    have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp (by linarith : ∑ i, ((d₀ - c.1) + (d₁ - c.2.1) * x i + (d₂ - c.2.2) * x i ^ 2) ^ 2 = 0)
    obtain ⟨e1, e2, e3⟩ := par0 x hx _ _ _ fun i => pow_eq_zero_iff two_ne_zero |>.mp (h5 i (Finset.mem_univ i))
    exact ⟨sub_eq_zero.mp e1, sub_eq_zero.mp e2, sub_eq_zero.mp e3⟩

example := parabola (![0, 1, 2] : Fin 3 → ℝ) (![0, 0, 0]) ⟨0, 1, 2, by simp, by simp, by simp⟩

/-- Premisli: premica najmanjših kvadratov skozi dve točki.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#dve-tocki
besedilo: »$S = 0$. Skozi dve točki gre premica točno, zato sta oba ostanka nič.« -/
theorem dve_tocki (x y : Fin 2 → ℝ) (h : x 0 ≠ x 1) : (∃ c₀ c₁, S x y c₀ c₁ = 0) ∧
    ∀ c₀ c₁, (∀ d₀ d₁, S x y c₀ c₁ ≤ S x y d₀ d₁) → S x y c₀ c₁ = 0 ∧ ∀ i, y i - (c₀ + c₁ * x i) = 0 := by
  have hn := sub_ne_zero.mpr h.symm
  have h0 : S x y (y 0 - (y 1 - y 0) / (x 1 - x 0) * x 0) ((y 1 - y 0) / (x 1 - x 0)) = 0 := by
    rw [S, Fin.sum_univ_two, show y 0 - (y 0 - (y 1 - y 0) / (x 1 - x 0) * x 0) - (y 1 - y 0) / (x 1 - x 0) * x 0 = 0 by ring,
      show y 1 - (y 0 - (y 1 - y 0) / (x 1 - x 0) * x 0) - (y 1 - y 0) / (x 1 - x 0) * x 1 = 0 by field_simp; ring]; norm_num
  refine ⟨⟨_, _, h0⟩, fun c₀ c₁ hm => ?_⟩
  have e : S x y c₀ c₁ = 0 := le_antisymm (h0 ▸ hm _ _) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  refine ⟨e, fun i => ?_⟩
  have := pow_eq_zero_iff two_ne_zero |>.mp ((Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp e i (Finset.mem_univ i))
  linarith

example := (dve_tocki (![0, 1]) (![0, 0]) (by simp)).2 0 0 fun d₀ d₁ => by simp [S]; positivity

/-- Rungejeva funkcija. -/
noncomputable def R (x : ℝ) : ℝ := 1 / (1 + 25 * x ^ 2)

/-- Enako razmaknjeni vozli na [−1; 1]. -/
noncomputable def vo (n : ℕ) (i : Fin (n + 1)) : ℝ := -1 + 2 * (i : ℕ) / n

/-- Lomljena črta skozi iste vozle: x leži v kosu z zaporedno številko i, tam je premica skozi krajišči. -/
noncomputable def lom (f : ℝ → ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  let i := min ⌊(x + 1) * n / 2⌋₊ (n - 1)
  lin (-1 + 2 * i / n) (-1 + 2 * (i + 1) / n) (f (-1 + 2 * i / n)) (f (-1 + 2 * (i + 1) / n)) x

/-- pomozno -/
theorem vo_inj (n : ℕ) (hn : (n : ℝ) ≠ 0) : Function.Injective (vo n) := fun i j h => by
  simp only [vo] at h
  field_simp at h
  exact Fin.ext (by exact_mod_cast (by linarith : ((i : ℕ) : ℝ) = (j : ℕ)))

/-- pomozno -/
theorem lom_kos (f : ℝ → ℝ) (n : ℕ) (hn : 0 < n) (x : ℝ) (hx : x ∈ Icc (-1 : ℝ) 1) : ∃ i < n, -1 + 2 * (i : ℝ) / n ≤ x ∧ x ≤ -1 + 2 * ((i : ℝ) + 1) / n ∧
    lom f n x = lin (-1 + 2 * i / n) (-1 + 2 * (i + 1) / n) (f (-1 + 2 * i / n)) (f (-1 + 2 * (i + 1) / n)) x := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have h0 : 0 ≤ (x + 1) * n / 2 := by have := hx.1; have : 0 ≤ x + 1 := by linarith
                                      positivity
  refine ⟨min ⌊(x + 1) * n / 2⌋₊ (n - 1), by omega, ?_, ?_, rfl⟩
  · have h1 : ((min ⌊(x + 1) * n / 2⌋₊ (n - 1) : ℕ) : ℝ) ≤ (x + 1) * n / 2 := (by exact_mod_cast min_le_left _ _ : _ ≤ (⌊(x + 1) * n / 2⌋₊ : ℝ)).trans (Nat.floor_le h0)
    have : 2 * ((min ⌊(x + 1) * n / 2⌋₊ (n - 1) : ℕ) : ℝ) / n ≤ x + 1 := by rw [div_le_iff₀ hN]; linarith
    linarith
  · have : x + 1 ≤ 2 * (((min ⌊(x + 1) * n / 2⌋₊ (n - 1) : ℕ) : ℝ) + 1) / n := by
      rw [le_div_iff₀ hN]
      rcases min_choice ⌊(x + 1) * n / 2⌋₊ (n - 1) with h | h
      · rw [h]; have := Nat.lt_floor_add_one ((x + 1) * n / 2); linarith
      · rw [h, Nat.cast_sub hn]; have := hx.2; push_cast; nlinarith
    linarith

/-- pomozno -/
theorem sup_bl (E : ℝ → ℝ) (s d : ℝ) (h : ∀ x ∈ Icc (-1 : ℝ) 1, |E x| ≤ s + d) (w : ℝ) (hw : w ∈ Icc (-1 : ℝ) 1) (hE : s - d ≤ |E w|) :
    |sSup ((fun x => |E x|) '' Icc (-1) 1) - s| ≤ d := by
  have hb : BddAbove ((fun x => |E x|) '' Icc (-1) 1) := ⟨s + d, by rintro _ ⟨x, hx, rfl⟩; exact h x hx⟩
  have h1 := le_csSup hb ⟨w, hw, rfl⟩
  have h2 : sSup ((fun x => |E x|) '' Icc (-1) 1) ≤ s + d := csSup_le ⟨_, w, hw, rfl⟩ (by rintro _ ⟨x, hx, rfl⟩; exact h x hx)
  simp only at h1
  rw [abs_le]; constructor <;> linarith

/-- pomozno -/
theorem ru4a (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (89/200) * (1 + 25 * u) - (1 - (1 * u ^ 0 + (-3225/754) * u ^ 1 + (1250/377) * u ^ 2) * (1 + 25 * u)) := by
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (89/25) * (u - 0) ^ 0 * ((1/2) - u) ^ 3 + (2602643/18850) * (u - 0) ^ 1 * ((1/2) - u) ^ 2 + (548859/9425) * (u - 0) ^ 2 * ((1/2) - u) ^ 1 + (124681/18850) * (u - 0) ^ 3 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (5/8) with h | h
  · have a1 : 0 ≤ u - (1/2) := by linarith
    have a2 : 0 ≤ (5/8) - u := by linarith
    have a3 : 0 ≤ (3989792/9425) * (u - (1/2)) ^ 0 * ((5/8) - u) ^ 3 + (6179976/9425) * (u - (1/2)) ^ 1 * ((5/8) - u) ^ 2 + (1953076/9425) * (u - (1/2)) ^ 2 * ((5/8) - u) ^ 1 + (544142/9425) * (u - (1/2)) ^ 3 * ((5/8) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (3/4) with h | h
  · have a1 : 0 ≤ u - (5/8) := by linarith
    have a2 : 0 ≤ (3/4) - u := by linarith
    have a3 : 0 ≤ (544142/9425) * (u - (5/8)) ^ 0 * ((3/4) - u) ^ 3 + (1311776/9425) * (u - (5/8)) ^ 1 * ((3/4) - u) ^ 2 + (4897376/9425) * (u - (5/8)) ^ 2 * ((3/4) - u) ^ 1 + (4910992/9425) * (u - (5/8)) ^ 3 * ((3/4) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (3/4) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (613874/9425) * (u - (3/4)) ^ 0 * (1 - u) ^ 3 + (4300522/9425) * (u - (3/4)) ^ 1 * (1 - u) ^ 2 + (9884422/9425) * (u - (3/4)) ^ 2 * (1 - u) ^ 1 + (18512/25) * (u - (3/4)) ^ 3 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem ru4b (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (89/200) * (1 + 25 * u) + (1 - (1 * u ^ 0 + (-3225/754) * u ^ 1 + (1250/377) * u ^ 2) * (1 + 25 * u)) := by
  rcases le_total u (1/8) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/8) - u := by linarith
    have a3 : 0 ≤ (5696/25) * (u - 0) ^ 0 * ((1/8) - u) ^ 3 + (652776/9425) * (u - 0) ^ 1 * ((1/8) - u) ^ 2 + (2675876/9425) * (u - 0) ^ 2 * ((1/8) - u) ^ 1 + (3389242/9425) * (u - 0) ^ 3 * ((1/8) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (1/4) with h | h
  · have a1 : 0 ≤ u - (1/8) := by linarith
    have a2 : 0 ≤ (1/4) - u := by linarith
    have a3 : 0 ≤ (3389242/9425) * (u - (1/8)) ^ 0 * ((1/4) - u) ^ 3 + (17659576/9425) * (u - (1/8)) ^ 1 * ((1/4) - u) ^ 2 + (30620176/9425) * (u - (1/8)) ^ 2 * ((1/4) - u) ^ 1 + (41296/25) * (u - (1/8)) ^ 3 * ((1/4) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - (1/4) := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (5162/25) * (u - (1/4)) ^ 0 * ((1/2) - u) ^ 3 + (9859622/9425) * (u - (1/4)) ^ 1 * ((1/2) - u) ^ 2 + (15443522/9425) * (u - (1/4)) ^ 2 * ((1/2) - u) ^ 1 + (6748724/9425) * (u - (1/4)) ^ 3 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (1/2) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (1687181/18850) * (u - (1/2)) ^ 0 * (1 - u) ^ 3 + (3731434/9425) * (u - (1/2)) ^ 1 * (1 - u) ^ 2 + (9082943/18850) * (u - (1/2)) ^ 2 * (1 - u) ^ 1 + (2314/25) * (u - (1/2)) ^ 3 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_0a (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) - (1 - ((179/754) + (75/377) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (962/25) * (x - (-1)) ^ 0 * ((-1/2) - x) ^ 3 + (861797/9425) * (x - (-1)) ^ 1 * ((-1/2) - x) ^ 2 + (2213513/37700) * (x - (-1)) ^ 2 * ((-1/2) - x) ^ 1 + (1073/100) * (x - (-1)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_0b (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) + (1 - ((179/754) + (75/377) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (962/25) * (x - (-1)) ^ 0 * ((-1/2) - x) ^ 3 + (616797/9425) * (x - (-1)) ^ 1 * ((-1/2) - x) ^ 2 + (1608513/37700) * (x - (-1)) ^ 2 * ((-1/2) - x) ^ 1 + (1073/100) * (x - (-1)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_1a (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ 0) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) - (1 - (1 + (50/29) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (-1/4) with h | h
  · have a1 : 0 ≤ x - (-1/2) := by linarith
    have a2 : 0 ≤ (-1/4) - x := by linarith
    have a3 : 0 ≤ (2146/25) * (x - (-1/2)) ^ 0 * ((-1/4) - x) ^ 3 + (238052/725) * (x - (-1/2)) ^ 1 * ((-1/4) - x) ^ 2 + (375629/1450) * (x - (-1/2)) ^ 2 * ((-1/4) - x) ^ 1 + (86493/1450) * (x - (-1/2)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (-1/4) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (86493/1450) * (x - (-1/4)) ^ 0 * (0 - x) ^ 3 + (143329/1450) * (x - (-1/4)) ^ 1 * (0 - x) ^ 2 + (5752/725) * (x - (-1/4)) ^ 2 * (0 - x) ^ 1 + (296/25) * (x - (-1/4)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_1b (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ 0) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) + (1 - (1 + (50/29) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (-3/8) with h | h
  · have a1 : 0 ≤ x - (-1/2) := by linarith
    have a2 : 0 ≤ (-3/8) - x := by linarith
    have a3 : 0 ≤ (17168/25) * (x - (-1/2)) ^ 0 * ((-3/8) - x) ^ 3 + (859016/725) * (x - (-1/2)) ^ 1 * ((-3/8) - x) ^ 2 + (481241/725) * (x - (-1/2)) ^ 2 * ((-3/8) - x) ^ 1 + (88847/725) * (x - (-1/2)) ^ 3 * ((-3/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-1/4) with h | h
  · have a1 : 0 ≤ x - (-3/8) := by linarith
    have a2 : 0 ≤ (-1/4) - x := by linarith
    have a3 : 0 ≤ (88847/725) * (x - (-3/8)) ^ 0 * ((-1/4) - x) ^ 3 + (51841/725) * (x - (-3/8)) ^ 1 * ((-1/4) - x) ^ 2 + (216/725) * (x - (-3/8)) ^ 2 * ((-1/4) - x) ^ 1 + (5972/725) * (x - (-3/8)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (-1/4) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (1493/1450) * (x - (-1/4)) ^ 0 * (0 - x) ^ 3 + (13329/1450) * (x - (-1/4)) ^ 1 * (0 - x) ^ 2 + (45752/725) * (x - (-1/4)) ^ 2 * (0 - x) ^ 1 + (296/25) * (x - (-1/4)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_2a (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) - (1 - (1 + (-50/29) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (1/4) with h | h
  · have a1 : 0 ≤ x - 0 := by linarith
    have a2 : 0 ≤ (1/4) - x := by linarith
    have a3 : 0 ≤ (296/25) * (x - 0) ^ 0 * ((1/4) - x) ^ 3 + (5752/725) * (x - 0) ^ 1 * ((1/4) - x) ^ 2 + (143329/1450) * (x - 0) ^ 2 * ((1/4) - x) ^ 1 + (86493/1450) * (x - 0) ^ 3 * ((1/4) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (1/4) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (86493/1450) * (x - (1/4)) ^ 0 * ((1/2) - x) ^ 3 + (375629/1450) * (x - (1/4)) ^ 1 * ((1/2) - x) ^ 2 + (238052/725) * (x - (1/4)) ^ 2 * ((1/2) - x) ^ 1 + (2146/25) * (x - (1/4)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_2b (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) + (1 - (1 + (-50/29) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (1/4) with h | h
  · have a1 : 0 ≤ x - 0 := by linarith
    have a2 : 0 ≤ (1/4) - x := by linarith
    have a3 : 0 ≤ (296/25) * (x - 0) ^ 0 * ((1/4) - x) ^ 3 + (45752/725) * (x - 0) ^ 1 * ((1/4) - x) ^ 2 + (13329/1450) * (x - 0) ^ 2 * ((1/4) - x) ^ 1 + (1493/1450) * (x - 0) ^ 3 * ((1/4) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (3/8) with h | h
  · have a1 : 0 ≤ x - (1/4) := by linarith
    have a2 : 0 ≤ (3/8) - x := by linarith
    have a3 : 0 ≤ (5972/725) * (x - (1/4)) ^ 0 * ((3/8) - x) ^ 3 + (216/725) * (x - (1/4)) ^ 1 * ((3/8) - x) ^ 2 + (51841/725) * (x - (1/4)) ^ 2 * ((3/8) - x) ^ 1 + (88847/725) * (x - (1/4)) ^ 3 * ((3/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (3/8) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (88847/725) * (x - (3/8)) ^ 0 * ((1/2) - x) ^ 3 + (481241/725) * (x - (3/8)) ^ 1 * ((1/2) - x) ^ 2 + (859016/725) * (x - (3/8)) ^ 2 * ((1/2) - x) ^ 1 + (17168/25) * (x - (3/8)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_3a (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ 1) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) - (1 - ((179/754) + (-75/377) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (1073/100) * (x - (1/2)) ^ 0 * (1 - x) ^ 3 + (2213513/37700) * (x - (1/2)) ^ 1 * (1 - x) ^ 2 + (861797/9425) * (x - (1/2)) ^ 2 * (1 - x) ^ 1 + (962/25) * (x - (1/2)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl4_3b (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ 1) : 0 ≤ (37/200) * (1 + 25 * x ^ 2) + (1 - ((179/754) + (-75/377) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (1073/100) * (x - (1/2)) ^ 0 * (1 - x) ^ 3 + (1608513/37700) * (x - (1/2)) ^ 1 * (1 - x) ^ 2 + (616797/9425) * (x - (1/2)) ^ 2 * (1 - x) ^ 1 + (962/25) * (x - (1/2)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rq4 (x : ℝ) : (P (vo 4) fun i => R (vo 4 i)).eval x = 1 * x ^ 0 + (-3225/754) * x ^ 2 + (1250/377) * x ^ 4 := by
  rw [← je_P (n := 4) (vo_inj 4 (by norm_num)) (p := C 1 * X ^ 0 + C (-3225/754) * X ^ 2 + C (1250/377) * X ^ 4) (by compute_degree) (by
    intro i; fin_cases i <;> norm_num [vo, R])]
  simp

/-- Rungejeva funkcija, n = 4: največja napaka polinoma in največja napaka lomljene črte.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#runge-polinom-4
besedilo: »| 4 | 0,44 | 0,18 |« -/
theorem runge_4 : |sSup ((fun x => |R x - (P (vo 4) fun i => R (vo 4 i)).eval x|) '' Icc (-1) 1) - (11/25)| ≤ (1/200) ∧
    |sSup ((fun x => |R x - lom R 4 x|) '' Icc (-1) 1) - (9/50)| ≤ (1/200) := by
  constructor
  · refine sup_bl _ _ _ (fun x hx => ?_) (159/200) (by norm_num) (by rw [rq4]; norm_num [R, abs_of_nonneg, abs_of_neg, le_abs])
    have hu : x ^ 2 ≤ 1 := by nlinarith [hx.1, hx.2]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    have a := ru4a (x ^ 2) (sq_nonneg x) hu
    have b := ru4b (x ^ 2) (sq_nonneg x) hu
    rw [rq4, R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    constructor <;> linarith
  · refine sup_bl _ _ _ (fun x hx => ?_) (267/1000) (by norm_num) (by
      have : ⌊(((267/1000) : ℝ) + 1) * (4 : ℕ) / 2⌋₊ = 2 := by rw [Nat.floor_eq_iff (by norm_num)]; norm_num
      norm_num [lom, this, lin, R, le_abs])
    obtain ⟨i, hi, h1, h2, e⟩ := lom_kos R 4 (by norm_num) x hx
    rw [e]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    rw [R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    interval_cases i
    · norm_num at h1 h2
      have a := rl4_0a x (by linarith) (by linarith)
      have b := rl4_0b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl4_1a x (by linarith) (by linarith)
      have b := rl4_1b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl4_2a x (by linarith) (by linarith)
      have b := rl4_2b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl4_3a x (by linarith) (by linarith)
      have b := rl4_3b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith

/-- pomozno -/
theorem ru8a (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (211/200) * (1 + 25 * u) - (1 - (1 * u ^ 0 + (-98366225/7450274) * u ^ 1 + (228601250/3725137) * u ^ 2 + (-383000000/3725137) * u ^ 3 + (200000000/3725137) * u ^ 4) * (1 + 25 * u)) := by
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (844/25) * (u - 0) ^ 0 * ((1/2) - u) ^ 5 + (14519679698/18625685) * (u - 0) ^ 1 * ((1/2) - u) ^ 4 + (11751625036/18625685) * (u - 0) ^ 2 * ((1/2) - u) ^ 3 + (4697342552/1432745) * (u - 0) ^ 3 * ((1/2) - u) ^ 2 + (48060734408/18625685) * (u - 0) ^ 4 * ((1/2) - u) ^ 1 + (49280148478/93128425) * (u - 0) ^ 5 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (3/4) with h | h
  · have a1 : 0 ≤ u - (1/2) := by linarith
    have a2 : 0 ≤ (3/4) - u := by linarith
    have a3 : 0 ≤ (1576964751296/93128425) * (u - (1/2)) ^ 0 * ((3/4) - u) ^ 5 + (1596475376416/18625685) * (u - (1/2)) ^ 1 * ((3/4) - u) ^ 4 + (2971034503072/18625685) * (u - (1/2)) ^ 2 * ((3/4) - u) ^ 3 + (185749481024/1432745) * (u - (1/2)) ^ 3 * ((3/4) - u) ^ 2 + (787819751776/18625685) * (u - (1/2)) ^ 4 * ((3/4) - u) ^ 1 + (440142876896/93128425) * (u - (1/2)) ^ 5 * ((3/4) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (13/16) with h | h
  · have a1 : 0 ≤ u - (3/4) := by linarith
    have a2 : 0 ≤ (13/16) - u := by linarith
    have a3 : 0 ≤ (450706305941504/93128425) * (u - (3/4)) ^ 0 * ((13/16) - u) ^ 5 + (12472449171456/642265) * (u - (3/4)) ^ 1 * ((13/16) - u) ^ 4 + (554591492005888/18625685) * (u - (3/4)) ^ 2 * ((13/16) - u) ^ 3 + (401805932067328/18625685) * (u - (3/4)) ^ 3 * ((13/16) - u) ^ 2 + (136685186064384/18625685) * (u - (3/4)) ^ 4 * ((13/16) - u) ^ 1 + (6898454315008/7163725) * (u - (3/4)) ^ 5 * ((13/16) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (7/8) with h | h
  · have a1 : 0 ≤ u - (13/16) := by linarith
    have a2 : 0 ≤ (7/8) - u := by linarith
    have a3 : 0 ≤ (6898454315008/7163725) * (u - (13/16)) ^ 0 * ((7/8) - u) ^ 5 + (42674626125824/18625685) * (u - (13/16)) ^ 1 * ((7/8) - u) ^ 4 + (25763692313088/18625685) * (u - (13/16)) ^ 2 * ((7/8) - u) ^ 3 + (10678132374528/18625685) * (u - (13/16)) ^ 3 * ((7/8) - u) ^ 2 + (25958786217984/18625685) * (u - (13/16)) ^ 4 * ((7/8) - u) ^ 1 + (6281038942208/7163725) * (u - (13/16)) ^ 5 * ((7/8) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (7/8) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (196282466944/7163725) * (u - (7/8)) ^ 0 * (1 - u) ^ 5 + (6032592072192/18625685) * (u - (7/8)) ^ 1 * (1 - u) ^ 4 + (27795774148224/18625685) * (u - (7/8)) ^ 2 * (1 - u) ^ 3 + (55751364152064/18625685) * (u - (7/8)) ^ 3 * (1 - u) ^ 2 + (50194102077952/18625685) * (u - (7/8)) ^ 4 * (1 - u) ^ 1 + (22470656/25) * (u - (7/8)) ^ 5 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem ru8b (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (211/200) * (1 + 25 * u) + (1 - (1 * u ^ 0 + (-98366225/7450274) * u ^ 1 + (228601250/3725137) * u ^ 2 + (-383000000/3725137) * u ^ 3 + (200000000/3725137) * u ^ 4) * (1 + 25 * u)) := by
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (844/25) * (u - 0) ^ 0 * ((1/2) - u) ^ 5 + (7488429698/18625685) * (u - 0) ^ 1 * ((1/2) - u) ^ 4 + (63704750036/18625685) * (u - 0) ^ 2 * ((1/2) - u) ^ 3 + (3525467552/1432745) * (u - 0) ^ 3 * ((1/2) - u) ^ 2 + (21107609408/18625685) * (u - 0) ^ 4 * ((1/2) - u) ^ 1 + (35608273478/93128425) * (u - 0) ^ 5 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (1/2) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (35608273478/93128425) * (u - (1/2)) ^ 0 * (1 - u) ^ 5 + (50108937548/18625685) * (u - (1/2)) ^ 1 * (1 - u) ^ 4 + (161836390736/18625685) * (u - (1/2)) ^ 2 * (1 - u) ^ 3 + (274431468876/18625685) * (u - (1/2)) ^ 3 * (1 - u) ^ 2 + (196931242258/18625685) * (u - (1/2)) ^ 4 * (1 - u) ^ 1 + (21944/25) * (u - (1/2)) ^ 5 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_0a (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-3/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((941/6266) + (350/3133) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-3/4) - x := by linarith
  have a3 : 0 ≤ (13416/125) * (x - (-1)) ^ 0 * ((-3/4) - x) ^ 3 + (112039134/391625) * (x - (-1)) ^ 1 * ((-3/4) - x) ^ 2 + (373054061/1566500) * (x - (-1)) ^ 2 * ((-3/4) - x) ^ 1 + (31089/500) * (x - (-1)) ^ 3 * ((-3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_0b (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-3/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((941/6266) + (350/3133) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-3/4) - x := by linarith
  have a3 : 0 ≤ (13416/125) * (x - (-1)) ^ 0 * ((-3/4) - x) ^ 3 + (99739134/391625) * (x - (-1)) ^ 1 * ((-3/4) - x) ^ 2 + (332604061/1566500) * (x - (-1)) ^ 2 * ((-3/4) - x) ^ 1 + (31089/500) * (x - (-1)) ^ 3 * ((-3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_1a (x : ℝ) (h0 : (-3/4) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((1964/6989) + (2000/6989) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/4) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (31089/500) * (x - (-3/4)) ^ 0 * ((-1/2) - x) ^ 3 + (618405913/3494500) * (x - (-3/4)) ^ 1 * ((-1/2) - x) ^ 2 + (120177072/873625) * (x - (-3/4)) ^ 2 * ((-1/2) - x) ^ 1 + (3741/125) * (x - (-3/4)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_1b (x : ℝ) (h0 : (-3/4) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((1964/6989) + (2000/6989) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/4) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (31089/500) * (x - (-3/4)) ^ 0 * ((-1/2) - x) ^ 3 + (414805913/3494500) * (x - (-3/4)) ^ 1 * ((-1/2) - x) ^ 2 + (81777072/873625) * (x - (-3/4)) ^ 2 * ((-1/2) - x) ^ 1 + (3741/125) * (x - (-3/4)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_2a (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ (-1/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((764/1189) + (1200/1189) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/2) := by linarith
  have a2 : 0 ≤ (-1/4) - x := by linarith
  have a3 : 0 ≤ (3741/125) * (x - (-1/2)) ^ 0 * ((-1/4) - x) ^ 3 + (18709622/148625) * (x - (-1/2)) ^ 1 * ((-1/4) - x) ^ 2 + (48334913/594500) * (x - (-1/2)) ^ 2 * ((-1/4) - x) ^ 1 + (5289/500) * (x - (-1/2)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_2b (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ (-1/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((764/1189) + (1200/1189) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/2) := by linarith
  have a2 : 0 ≤ (-1/4) - x := by linarith
  have a3 : 0 ≤ (3741/125) * (x - (-1/2)) ^ 0 * ((-1/4) - x) ^ 3 + (309622/148625) * (x - (-1/2)) ^ 1 * ((-1/4) - x) ^ 2 + (4734913/594500) * (x - (-1/2)) ^ 2 * ((-1/4) - x) ^ 1 + (5289/500) * (x - (-1/2)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_3a (x : ℝ) (h0 : (-1/4) ≤ x) (h1 : x ≤ 0) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - (1 + (100/41) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (-1/8) with h | h
  · have a1 : 0 ≤ x - (-1/4) := by linarith
    have a2 : 0 ≤ (-1/8) - x := by linarith
    have a3 : 0 ≤ (10578/125) * (x - (-1/4)) ^ 0 * ((-1/8) - x) ^ 3 + (1486644/5125) * (x - (-1/4)) ^ 1 * ((-1/8) - x) ^ 2 + (1776613/10250) * (x - (-1/4)) ^ 2 * ((-1/8) - x) ^ 1 + (295721/10250) * (x - (-1/4)) ^ 3 * ((-1/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-1/16) with h | h
  · have a1 : 0 ≤ x - (-1/8) := by linarith
    have a2 : 0 ≤ (-1/16) - x := by linarith
    have a3 : 0 ≤ (1182884/5125) * (x - (-1/8)) ^ 0 * ((-1/16) - x) ^ 3 + (1769752/5125) * (x - (-1/8)) ^ 1 * ((-1/16) - x) ^ 2 + (298077/5125) * (x - (-1/8)) ^ 2 * ((-1/16) - x) ^ 1 + (23709/5125) * (x - (-1/8)) ^ 3 * ((-1/16) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-3/64) with h | h
  · have a1 : 0 ≤ x - (-1/16) := by linarith
    have a2 : 0 ≤ (-3/64) - x := by linarith
    have a3 : 0 ≤ (1517376/5125) * (x - (-1/16)) ^ 0 * ((-3/64) - x) ^ 3 + (920928/5125) * (x - (-1/16)) ^ 1 * ((-3/64) - x) ^ 2 + (2268628/5125) * (x - (-1/16)) ^ 2 * ((-3/64) - x) ^ 1 + (3177576/5125) * (x - (-1/16)) ^ 3 * ((-3/64) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-1/32) with h | h
  · have a1 : 0 ≤ x - (-3/64) := by linarith
    have a2 : 0 ≤ (-1/32) - x := by linarith
    have a3 : 0 ≤ (3177576/5125) * (x - (-3/64)) ^ 0 * ((-1/32) - x) ^ 3 + (16796828/5125) * (x - (-3/64)) ^ 1 * ((-1/32) - x) ^ 2 + (29977328/5125) * (x - (-3/64)) ^ 2 * ((-1/32) - x) ^ 1 + (16670576/5125) * (x - (-3/64)) ^ 3 * ((-1/32) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (-1/32) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (2083822/5125) * (x - (-1/32)) ^ 0 * (0 - x) ^ 3 + (11260066/5125) * (x - (-1/32)) ^ 1 * (0 - x) ^ 2 + (19695616/5125) * (x - (-1/32)) ^ 2 * (0 - x) ^ 1 + (264192/125) * (x - (-1/32)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_3b (x : ℝ) (h0 : (-1/4) ≤ x) (h1 : x ≤ 0) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - (1 + (100/41) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (-1/8) with h | h
  · have a1 : 0 ≤ x - (-1/4) := by linarith
    have a2 : 0 ≤ (-1/8) - x := by linarith
    have a3 : 0 ≤ (10578/125) * (x - (-1/4)) ^ 0 * ((-1/8) - x) ^ 3 + (586644/5125) * (x - (-1/4)) ^ 1 * ((-1/8) - x) ^ 2 + (1576613/10250) * (x - (-1/4)) ^ 2 * ((-1/8) - x) ^ 1 + (645721/10250) * (x - (-1/4)) ^ 3 * ((-1/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (-1/8) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (645721/10250) * (x - (-1/8)) ^ 0 * (0 - x) ^ 3 + (2297713/10250) * (x - (-1/8)) ^ 1 * (0 - x) ^ 2 + (1307744/5125) * (x - (-1/8)) ^ 2 * (0 - x) ^ 1 + (4128/125) * (x - (-1/8)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_4a (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - (1 + (-100/41) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (1/32) with h | h
  · have a1 : 0 ≤ x - 0 := by linarith
    have a2 : 0 ≤ (1/32) - x := by linarith
    have a3 : 0 ≤ (264192/125) * (x - 0) ^ 0 * ((1/32) - x) ^ 3 + (19695616/5125) * (x - 0) ^ 1 * ((1/32) - x) ^ 2 + (11260066/5125) * (x - 0) ^ 2 * ((1/32) - x) ^ 1 + (2083822/5125) * (x - 0) ^ 3 * ((1/32) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (3/64) with h | h
  · have a1 : 0 ≤ x - (1/32) := by linarith
    have a2 : 0 ≤ (3/64) - x := by linarith
    have a3 : 0 ≤ (16670576/5125) * (x - (1/32)) ^ 0 * ((3/64) - x) ^ 3 + (29977328/5125) * (x - (1/32)) ^ 1 * ((3/64) - x) ^ 2 + (16796828/5125) * (x - (1/32)) ^ 2 * ((3/64) - x) ^ 1 + (3177576/5125) * (x - (1/32)) ^ 3 * ((3/64) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (1/16) with h | h
  · have a1 : 0 ≤ x - (3/64) := by linarith
    have a2 : 0 ≤ (1/16) - x := by linarith
    have a3 : 0 ≤ (3177576/5125) * (x - (3/64)) ^ 0 * ((1/16) - x) ^ 3 + (2268628/5125) * (x - (3/64)) ^ 1 * ((1/16) - x) ^ 2 + (920928/5125) * (x - (3/64)) ^ 2 * ((1/16) - x) ^ 1 + (1517376/5125) * (x - (3/64)) ^ 3 * ((1/16) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (1/8) with h | h
  · have a1 : 0 ≤ x - (1/16) := by linarith
    have a2 : 0 ≤ (1/8) - x := by linarith
    have a3 : 0 ≤ (23709/5125) * (x - (1/16)) ^ 0 * ((1/8) - x) ^ 3 + (298077/5125) * (x - (1/16)) ^ 1 * ((1/8) - x) ^ 2 + (1769752/5125) * (x - (1/16)) ^ 2 * ((1/8) - x) ^ 1 + (1182884/5125) * (x - (1/16)) ^ 3 * ((1/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (1/8) := by linarith
  have a2 : 0 ≤ (1/4) - x := by linarith
  have a3 : 0 ≤ (295721/10250) * (x - (1/8)) ^ 0 * ((1/4) - x) ^ 3 + (1776613/10250) * (x - (1/8)) ^ 1 * ((1/4) - x) ^ 2 + (1486644/5125) * (x - (1/8)) ^ 2 * ((1/4) - x) ^ 1 + (10578/125) * (x - (1/8)) ^ 3 * ((1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_4b (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - (1 + (-100/41) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (1/8) with h | h
  · have a1 : 0 ≤ x - 0 := by linarith
    have a2 : 0 ≤ (1/8) - x := by linarith
    have a3 : 0 ≤ (4128/125) * (x - 0) ^ 0 * ((1/8) - x) ^ 3 + (1307744/5125) * (x - 0) ^ 1 * ((1/8) - x) ^ 2 + (2297713/10250) * (x - 0) ^ 2 * ((1/8) - x) ^ 1 + (645721/10250) * (x - 0) ^ 3 * ((1/8) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (1/8) := by linarith
  have a2 : 0 ≤ (1/4) - x := by linarith
  have a3 : 0 ≤ (645721/10250) * (x - (1/8)) ^ 0 * ((1/4) - x) ^ 3 + (1576613/10250) * (x - (1/8)) ^ 1 * ((1/4) - x) ^ 2 + (586644/5125) * (x - (1/8)) ^ 2 * ((1/4) - x) ^ 1 + (10578/125) * (x - (1/8)) ^ 3 * ((1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_5a (x : ℝ) (h0 : (1/4) ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((764/1189) + (-1200/1189) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/4) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (5289/500) * (x - (1/4)) ^ 0 * ((1/2) - x) ^ 3 + (48334913/594500) * (x - (1/4)) ^ 1 * ((1/2) - x) ^ 2 + (18709622/148625) * (x - (1/4)) ^ 2 * ((1/2) - x) ^ 1 + (3741/125) * (x - (1/4)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_5b (x : ℝ) (h0 : (1/4) ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((764/1189) + (-1200/1189) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/4) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (5289/500) * (x - (1/4)) ^ 0 * ((1/2) - x) ^ 3 + (4734913/594500) * (x - (1/4)) ^ 1 * ((1/2) - x) ^ 2 + (309622/148625) * (x - (1/4)) ^ 2 * ((1/2) - x) ^ 1 + (3741/125) * (x - (1/4)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_6a (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ (3/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((1964/6989) + (-2000/6989) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ (3/4) - x := by linarith
  have a3 : 0 ≤ (3741/125) * (x - (1/2)) ^ 0 * ((3/4) - x) ^ 3 + (120177072/873625) * (x - (1/2)) ^ 1 * ((3/4) - x) ^ 2 + (618405913/3494500) * (x - (1/2)) ^ 2 * ((3/4) - x) ^ 1 + (31089/500) * (x - (1/2)) ^ 3 * ((3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_6b (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ (3/4)) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((1964/6989) + (-2000/6989) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ (3/4) - x := by linarith
  have a3 : 0 ≤ (3741/125) * (x - (1/2)) ^ 0 * ((3/4) - x) ^ 3 + (81777072/873625) * (x - (1/2)) ^ 1 * ((3/4) - x) ^ 2 + (414805913/3494500) * (x - (1/2)) ^ 2 * ((3/4) - x) ^ 1 + (31089/500) * (x - (1/2)) ^ 3 * ((3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_7a (x : ℝ) (h0 : (3/4) ≤ x) (h1 : x ≤ 1) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) - (1 - ((941/6266) + (-350/3133) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/4) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (31089/500) * (x - (3/4)) ^ 0 * (1 - x) ^ 3 + (373054061/1566500) * (x - (3/4)) ^ 1 * (1 - x) ^ 2 + (112039134/391625) * (x - (3/4)) ^ 2 * (1 - x) ^ 1 + (13416/125) * (x - (3/4)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl8_7b (x : ℝ) (h0 : (3/4) ≤ x) (h1 : x ≤ 1) : 0 ≤ (129/2000) * (1 + 25 * x ^ 2) + (1 - ((941/6266) + (-350/3133) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/4) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (31089/500) * (x - (3/4)) ^ 0 * (1 - x) ^ 3 + (332604061/1566500) * (x - (3/4)) ^ 1 * (1 - x) ^ 2 + (99739134/391625) * (x - (3/4)) ^ 2 * (1 - x) ^ 1 + (13416/125) * (x - (3/4)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rq8 (x : ℝ) : (P (vo 8) fun i => R (vo 8 i)).eval x = 1 * x ^ 0 + (-98366225/7450274) * x ^ 2 + (228601250/3725137) * x ^ 4 + (-383000000/3725137) * x ^ 6 + (200000000/3725137) * x ^ 8 := by
  rw [← je_P (n := 8) (vo_inj 8 (by norm_num)) (p := C 1 * X ^ 0 + C (-98366225/7450274) * X ^ 2 + C (228601250/3725137) * X ^ 4 + C (-383000000/3725137) * X ^ 6 + C (200000000/3725137) * X ^ 8) (by compute_degree) (by
    intro i; fin_cases i <;> norm_num [vo, R])]
  simp

/-- Rungejeva funkcija, n = 8: največja napaka polinoma in največja napaka lomljene črte.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#runge-polinom-8
besedilo: »| 8 | 1,05 | 0,064 |« -/
theorem runge_8 : |sSup ((fun x => |R x - (P (vo 8) fun i => R (vo 8 i)).eval x|) '' Icc (-1) 1) - (21/20)| ≤ (1/200) ∧
    |sSup ((fun x => |R x - lom R 8 x|) '' Icc (-1) 1) - (8/125)| ≤ (1/2000) := by
  constructor
  · refine sup_bl _ _ _ (fun x hx => ?_) (23/25) (by norm_num) (by rw [rq8]; norm_num [R, abs_of_nonneg, abs_of_neg, le_abs])
    have hu : x ^ 2 ≤ 1 := by nlinarith [hx.1, hx.2]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    have a := ru8a (x ^ 2) (sq_nonneg x) hu
    have b := ru8b (x ^ 2) (sq_nonneg x) hu
    rw [rq8, R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    constructor <;> linarith
  · refine sup_bl _ _ _ (fun x hx => ?_) (57/1000) (by norm_num) (by
      have : ⌊(((57/1000) : ℝ) + 1) * (8 : ℕ) / 2⌋₊ = 4 := by rw [Nat.floor_eq_iff (by norm_num)]; norm_num
      norm_num [lom, this, lin, R, le_abs])
    obtain ⟨i, hi, h1, h2, e⟩ := lom_kos R 8 (by norm_num) x hx
    rw [e]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    rw [R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    interval_cases i
    · norm_num at h1 h2
      have a := rl8_0a x (by linarith) (by linarith)
      have b := rl8_0b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_1a x (by linarith) (by linarith)
      have b := rl8_1b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_2a x (by linarith) (by linarith)
      have b := rl8_2b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_3a x (by linarith) (by linarith)
      have b := rl8_3b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_4a x (by linarith) (by linarith)
      have b := rl8_4b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_5a x (by linarith) (by linarith)
      have b := rl8_5b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_6a x (by linarith) (by linarith)
      have b := rl8_6b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl8_7a x (by linarith) (by linarith)
      have b := rl8_7b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith

/-- pomozno -/
theorem ru16a (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (289/20) * (1 + 25 * u) - (1 - (1 * u ^ 0 + (-3876218985722260225/170189292876156034) * u ^ 1 + (29951949586542901250/85094646438078017) * u ^ 2 + (-20294106941331000000/6545742033698309) * u ^ 3 + (99539441111400000000/6545742033698309) * u ^ 4 + (-274070012160000000000/6545742033698309) * u ^ 5 + (417250304000000000000/6545742033698309) * u ^ 6 + (-4230348800000000000000/85094646438078017) * u ^ 7 + (1310720000000000000000/85094646438078017) * u ^ 8) * (1 + 25 * u)) := by
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (36992/5) * (u - 0) ^ 0 * ((1/2) - u) ^ 9 + (67920403497459963104576/425473232190390085) * (u - 0) ^ 1 * ((1/2) - u) ^ 8 + (14420729725239425091776/14671490765185865) * (u - 0) ^ 2 * ((1/2) - u) ^ 7 + (1445245925638270665110976/425473232190390085) * (u - 0) ^ 3 * ((1/2) - u) ^ 6 + (59705286763130778317504/10377395907082685) * (u - 0) ^ 4 * ((1/2) - u) ^ 5 + (3143125450704278761868864/425473232190390085) * (u - 0) ^ 5 * ((1/2) - u) ^ 4 + (2554397689911510616813376/425473232190390085) * (u - 0) ^ 6 * ((1/2) - u) ^ 3 + (94324132335207313759808/32728710168491545) * (u - 0) ^ 7 * ((1/2) - u) ^ 2 + (336772644492527763530176/425473232190390085) * (u - 0) ^ 8 * ((1/2) - u) ^ 1 + (2457092628686854827392/25027837187670005) * (u - 0) ^ 9 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (3/4) with h | h
  · have a1 : 0 ≤ u - (1/2) := by linarith
    have a2 : 0 ≤ (3/4) - u := by linarith
    have a3 : 0 ≤ (1258031425887669671624704/25027837187670005) * (u - (1/2)) ^ 0 * ((3/4) - u) ^ 9 + (15577262711625621705703424/32728710168491545) * (u - (1/2)) ^ 1 * ((3/4) - u) ^ 8 + (16126397467397373931298816/8027796833780945) * (u - (1/2)) ^ 2 * ((3/4) - u) ^ 7 + (2116163034696541718715891712/425473232190390085) * (u - (1/2)) ^ 3 * ((3/4) - u) ^ 6 + (3392915423028037291891744768/425473232190390085) * (u - (1/2)) ^ 4 * ((3/4) - u) ^ 5 + (214642639169780117982920704/25027837187670005) * (u - (1/2)) ^ 5 * ((3/4) - u) ^ 4 + (2615627563069241146351706112/425473232190390085) * (u - (1/2)) ^ 6 * ((3/4) - u) ^ 3 + (91476451580554097436164096/32728710168491545) * (u - (1/2)) ^ 7 * ((3/4) - u) ^ 2 + (305128821914620439083098112/425473232190390085) * (u - (1/2)) ^ 8 * ((3/4) - u) ^ 1 + (2548850895608462064091136/32728710168491545) * (u - (1/2)) ^ 9 * ((3/4) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (7/8) with h | h
  · have a1 : 0 ≤ u - (3/4) := by linarith
    have a2 : 0 ≤ (7/8) - u := by linarith
    have a3 : 0 ≤ (1305011658551532576814661632/32728710168491545) * (u - (3/4)) ^ 0 * ((7/8) - u) ^ 9 + (3680891894284174020139024384/10377395907082685) * (u - (3/4)) ^ 1 * ((7/8) - u) ^ 8 + (589038350963091832656338354176/425473232190390085) * (u - (3/4)) ^ 2 * ((7/8) - u) ^ 7 + (1319379225731684627356378988544/425473232190390085) * (u - (3/4)) ^ 3 * ((7/8) - u) ^ 6 + (1860701781014232467771952726016/425473232190390085) * (u - (3/4)) ^ 4 * ((7/8) - u) ^ 5 + (1703493461515937994509336969216/425473232190390085) * (u - (3/4)) ^ 5 * ((7/8) - u) ^ 4 + (1004766247865095680831147474944/425473232190390085) * (u - (3/4)) ^ 6 * ((7/8) - u) ^ 3 + (364608167255528299424030130176/425473232190390085) * (u - (3/4)) ^ 7 * ((7/8) - u) ^ 2 + (73040276271503898194392121344/425473232190390085) * (u - (3/4)) ^ 8 * ((7/8) - u) ^ 1 + (470349949714749756690399232/32728710168491545) * (u - (3/4)) ^ 9 * ((7/8) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (29/32) with h | h
  · have a1 : 0 ≤ u - (7/8) := by linarith
    have a2 : 0 ≤ (29/32) - u := by linarith
    have a3 : 0 ≤ (123299417218023360217848016273408/32728710168491545) * (u - (7/8)) ^ 0 * ((29/32) - u) ^ 9 + (13245772222406636959792590315585536/425473232190390085) * (u - (7/8)) ^ 1 * ((29/32) - u) ^ 8 + (48268763595701363096387850908729344/425473232190390085) * (u - (7/8)) ^ 2 * ((29/32) - u) ^ 7 + (101708162466156576158412461295271936/425473232190390085) * (u - (7/8)) ^ 3 * ((29/32) - u) ^ 6 + (136415867857575117637879905705263104/425473232190390085) * (u - (7/8)) ^ 4 * ((29/32) - u) ^ 5 + (1355338043755834730765630555815936/4780598114498765) * (u - (7/8)) ^ 5 * ((29/32) - u) ^ 4 + (70218522721991002958934888819982336/425473232190390085) * (u - (7/8)) ^ 6 * ((29/32) - u) ^ 3 + (25907836477586479382475299140665344/425473232190390085) * (u - (7/8)) ^ 7 * ((29/32) - u) ^ 2 + (5488884694751803659923197196763136/425473232190390085) * (u - (7/8)) ^ 8 * ((29/32) - u) ^ 1 + (17519801158567155073668849074176/14671490765185865) * (u - (7/8)) ^ 9 * ((29/32) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total u (15/16) with h | h
  · have a1 : 0 ≤ u - (29/32) := by linarith
    have a2 : 0 ≤ (15/16) - u := by linarith
    have a3 : 0 ≤ (17519801158567155073668849074176/14671490765185865) * (u - (29/32)) ^ 0 * ((15/16) - u) ^ 9 + (3656451510020251288531942019956736/425473232190390085) * (u - (29/32)) ^ 1 * ((15/16) - u) ^ 8 + (11248370999734060411345257726214144/425473232190390085) * (u - (29/32)) ^ 2 * ((15/16) - u) ^ 7 + (19161987130174416559979743869403136/425473232190390085) * (u - (29/32)) ^ 3 * ((15/16) - u) ^ 6 + (88318502413138634571180224282624/1925218245205385) * (u - (29/32)) ^ 4 * ((15/16) - u) ^ 5 + (11922293236792051640492043328815104/425473232190390085) * (u - (29/32)) ^ 5 * ((15/16) - u) ^ 4 + (4135154136216843360502171394113536/425473232190390085) * (u - (29/32)) ^ 6 * ((15/16) - u) ^ 3 + (751609247665896697432705958150144/425473232190390085) * (u - (29/32)) ^ 7 * ((15/16) - u) ^ 2 + (107253654065897988662548901134336/425473232190390085) * (u - (29/32)) ^ 8 * ((15/16) - u) ^ 1 + (1464760731183018320045237338112/25027837187670005) * (u - (29/32)) ^ 9 * ((15/16) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (15/16) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (2860860803091832656338354176/25027837187670005) * (u - (15/16)) ^ 0 * (1 - u) ^ 9 + (894175522424237171046222921728/425473232190390085) * (u - (15/16)) ^ 1 * (1 - u) ^ 8 + (11574538482141695782690710618112/425473232190390085) * (u - (15/16)) ^ 2 * (1 - u) ^ 7 + (286989331310807089243402272768/1925218245205385) * (u - (15/16)) ^ 3 * (1 - u) ^ 6 + (182255769326769164928958219681792/425473232190390085) * (u - (15/16)) ^ 4 * (1 - u) ^ 5 + (308669392314725779773728585940992/425473232190390085) * (u - (15/16)) ^ 5 * (1 - u) ^ 4 + (321502144200081596412332634800128/425473232190390085) * (u - (15/16)) ^ 6 * (1 - u) ^ 3 + (203457871557325431275219805274112/425473232190390085) * (u - (15/16)) ^ 7 * (1 - u) ^ 2 + (5542294101667888045648569696256/32728710168491545) * (u - (15/16)) ^ 8 * (1 - u) ^ 1 + (129089537048576/5) * (u - (15/16)) ^ 9 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem ru16b (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ (289/20) * (1 + 25 * u) + (1 - (1 * u ^ 0 + (-3876218985722260225/170189292876156034) * u ^ 1 + (29951949586542901250/85094646438078017) * u ^ 2 + (-20294106941331000000/6545742033698309) * u ^ 3 + (99539441111400000000/6545742033698309) * u ^ 4 + (-274070012160000000000/6545742033698309) * u ^ 5 + (417250304000000000000/6545742033698309) * u ^ 6 + (-4230348800000000000000/85094646438078017) * u ^ 7 + (1310720000000000000000/85094646438078017) * u ^ 8) * (1 + 25 * u)) := by
  rcases le_total u (1/2) with h | h
  · have a1 : 0 ≤ u - 0 := by linarith
    have a2 : 0 ≤ (1/2) - u := by linarith
    have a3 : 0 ≤ (36992/5) * (u - 0) ^ 0 * ((1/2) - u) ^ 9 + (67435906427147463104576/425473232190390085) * (u - 0) ^ 1 * ((1/2) - u) ^ 8 + (15103661854145675091776/14671490765185865) * (u - 0) ^ 2 * ((1/2) - u) ^ 7 + (1287062842142176915110976/425473232190390085) * (u - 0) ^ 3 * ((1/2) - u) ^ 6 + (67128873188912028317504/10377395907082685) * (u - 0) ^ 4 * ((1/2) - u) ^ 5 + (3158812513692560011868864/425473232190390085) * (u - 0) ^ 5 * ((1/2) - u) ^ 4 + (2381385890595104366813376/425473232190390085) * (u - 0) ^ 6 * ((1/2) - u) ^ 3 + (92608016612551063759808/32728710168491545) * (u - 0) ^ 7 * ((1/2) - u) ^ 2 + (349452368613621513530176/425473232190390085) * (u - 0) ^ 8 * ((1/2) - u) ^ 1 + (2542388038843104827392/25027837187670005) * (u - 0) ^ 9 * ((1/2) - u) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ u - (1/2) := by linarith
  have a2 : 0 ≤ 1 - u := by linarith
  have a3 : 0 ≤ (2542388038843104827392/25027837187670005) * (u - (1/2)) ^ 0 * (1 - u) ^ 9 + (8085252288157897427392/8027796833780945) * (u - (1/2)) ^ 1 * (1 - u) ^ 8 + (1836432237233140229850304/425473232190390085) * (u - (1/2)) ^ 2 * (1 - u) ^ 7 + (4378848803907209270218176/425473232190390085) * (u - (1/2)) ^ 3 * (1 - u) ^ 6 + (70653906694219323805376/4780598114498765) * (u - (1/2)) ^ 4 * (1 - u) ^ 5 + (111786061459726399425088/8027796833780945) * (u - (1/2)) ^ 5 * (1 - u) ^ 4 + (289482030492691865995328/25027837187670005) * (u - (1/2)) ^ 6 * (1 - u) ^ 3 + (4367444976222954481066304/425473232190390085) * (u - (1/2)) ^ 7 * (1 - u) ^ 2 + (173547054684634528005952/32728710168491545) * (u - (1/2)) ^ 8 * (1 - u) ^ 1 + (961792/5) * (u - (1/2)) ^ 9 * (1 - u) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_0a (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-7/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((4289/33514) + (1500/16757) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-7/8) - x := by linarith
  have a3 : 0 ≤ (90688/125) * (x - (-1)) ^ 0 * ((-7/8) - x) ^ 3 + (4247873848/2094625) * (x - (-1)) ^ 1 * ((-7/8) - x) ^ 2 + (7801430321/4189250) * (x - (-1)) ^ 2 * ((-7/8) - x) ^ 1 + (140501/250) * (x - (-1)) ^ 3 * ((-7/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_0b (x : ℝ) (h0 : (-1) ≤ x) (h1 : x ≤ (-7/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((4289/33514) + (1500/16757) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1) := by linarith
  have a2 : 0 ≤ (-7/8) - x := by linarith
  have a3 : 0 ≤ (90688/125) * (x - (-1)) ^ 0 * ((-7/8) - x) ^ 3 + (4139473848/2094625) * (x - (-1)) ^ 1 * ((-7/8) - x) ^ 2 + (7603380321/4189250) * (x - (-1)) ^ 2 * ((-7/8) - x) ^ 1 + (140501/250) * (x - (-1)) ^ 3 * ((-7/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_1a (x : ℝ) (h0 : (-7/8) ≤ x) (h1 : x ≤ (-3/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((51824/310649) + (41600/310649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-7/8) := by linarith
  have a2 : 0 ≤ (-3/4) - x := by linarith
  have a3 : 0 ≤ (140501/250) * (x - (-7/8)) ^ 0 * ((-3/4) - x) ^ 3 + (121697026097/77662250) * (x - (-7/8)) ^ 1 * ((-3/4) - x) ^ 2 + (55216142636/38831125) * (x - (-7/8)) ^ 2 * ((-3/4) - x) ^ 1 + (52538/125) * (x - (-7/8)) ^ 3 * ((-3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_1b (x : ℝ) (h0 : (-7/8) ≤ x) (h1 : x ≤ (-3/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((51824/310649) + (41600/310649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-7/8) := by linarith
  have a2 : 0 ≤ (-3/4) - x := by linarith
  have a3 : 0 ≤ (140501/250) * (x - (-7/8)) ^ 0 * ((-3/4) - x) ^ 3 + (116479426097/77662250) * (x - (-7/8)) ^ 1 * ((-3/4) - x) ^ 2 + (52867342636/38831125) * (x - (-7/8)) ^ 2 * ((-3/4) - x) ^ 1 + (52538/125) * (x - (-7/8)) ^ 3 * ((-3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_2a (x : ℝ) (h0 : (-3/4) ≤ x) (h1 : x ≤ (-5/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((37424/166049) + (35200/166049) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/4) := by linarith
  have a2 : 0 ≤ (-5/8) - x := by linarith
  have a3 : 0 ≤ (52538/125) * (x - (-3/4)) ^ 0 * ((-5/8) - x) ^ 3 + (24391145936/20756125) * (x - (-3/4)) ^ 1 * ((-5/8) - x) ^ 2 + (43584973097/41512250) * (x - (-3/4)) ^ 2 * ((-5/8) - x) ^ 1 + (75101/250) * (x - (-3/4)) ^ 3 * ((-5/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_2b (x : ℝ) (h0 : (-3/4) ≤ x) (h1 : x ≤ (-5/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((37424/166049) + (35200/166049) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/4) := by linarith
  have a2 : 0 ≤ (-5/8) - x := by linarith
  have a3 : 0 ≤ (52538/125) * (x - (-3/4)) ^ 0 * ((-5/8) - x) ^ 3 + (22522345936/20756125) * (x - (-3/4)) ^ 1 * ((-5/8) - x) ^ 2 + (40287373097/41512250) * (x - (-3/4)) ^ 2 * ((-5/8) - x) ^ 1 + (75101/250) * (x - (-3/4)) ^ 3 * ((-5/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_3a (x : ℝ) (h0 : (-5/8) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((6356/19981) + (7200/19981) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-5/8) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (75101/250) * (x - (-5/8)) ^ 0 * ((-1/2) - x) ^ 3 + (4269496993/4995250) * (x - (-5/8)) ^ 1 * ((-1/2) - x) ^ 2 + (1867231484/2497625) * (x - (-5/8)) ^ 2 * ((-1/2) - x) ^ 1 + (25288/125) * (x - (-5/8)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_3b (x : ℝ) (h0 : (-5/8) ≤ x) (h1 : x ≤ (-1/2)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((6356/19981) + (7200/19981) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-5/8) := by linarith
  have a2 : 0 ≤ (-1/2) - x := by linarith
  have a3 : 0 ≤ (75101/250) * (x - (-5/8)) ^ 0 * ((-1/2) - x) ^ 3 + (3645096993/4995250) * (x - (-5/8)) ^ 1 * ((-1/2) - x) ^ 2 + (1600031484/2497625) * (x - (-5/8)) ^ 2 * ((-1/2) - x) ^ 1 + (25288/125) * (x - (-5/8)) ^ 3 * ((-1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_4a (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ (-3/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((3956/8381) + (5600/8381) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/2) := by linarith
  have a2 : 0 ≤ (-3/8) - x := by linarith
  have a3 : 0 ≤ (25288/125) * (x - (-1/2)) ^ 0 * ((-3/8) - x) ^ 3 + (638063284/1047625) * (x - (-1/2)) ^ 1 * ((-3/8) - x) ^ 2 + (1081258993/2095250) * (x - (-1/2)) ^ 2 * ((-3/8) - x) ^ 1 + (31501/250) * (x - (-1/2)) ^ 3 * ((-3/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_4b (x : ℝ) (h0 : (-1/2) ≤ x) (h1 : x ≤ (-3/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((3956/8381) + (5600/8381) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/2) := by linarith
  have a2 : 0 ≤ (-3/8) - x := by linarith
  have a3 : 0 ≤ (25288/125) * (x - (-1/2)) ^ 0 * ((-3/8) - x) ^ 3 + (450863284/1047625) * (x - (-1/2)) ^ 1 * ((-3/8) - x) ^ 2 + (776858993/2095250) * (x - (-1/2)) ^ 2 * ((-3/8) - x) ^ 1 + (31501/250) * (x - (-1/2)) ^ 3 * ((-3/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_5a (x : ℝ) (h0 : (-3/8) ≤ x) (h1 : x ≤ (-1/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((8624/11849) + (16000/11849) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/8) := by linarith
  have a2 : 0 ≤ (-1/4) - x := by linarith
  have a3 : 0 ≤ (31501/250) * (x - (-3/8)) ^ 0 * ((-1/4) - x) ^ 3 + (1294834897/2962250) * (x - (-3/8)) ^ 1 * ((-1/4) - x) ^ 2 + (516696136/1481125) * (x - (-3/8)) ^ 2 * ((-1/4) - x) ^ 1 + (8938/125) * (x - (-3/8)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_5b (x : ℝ) (h0 : (-3/8) ≤ x) (h1 : x ≤ (-1/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((8624/11849) + (16000/11849) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-3/8) := by linarith
  have a2 : 0 ≤ (-1/4) - x := by linarith
  have a3 : 0 ≤ (31501/250) * (x - (-3/8)) ^ 0 * ((-1/4) - x) ^ 3 + (557234897/2962250) * (x - (-3/8)) ^ 1 * ((-1/4) - x) ^ 2 + (247896136/1481125) * (x - (-3/8)) ^ 2 * ((-1/4) - x) ^ 1 + (8938/125) * (x - (-3/8)) ^ 3 * ((-1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_6a (x : ℝ) (h0 : (-1/4) ≤ x) (h1 : x ≤ (-1/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((3824/3649) + (9600/3649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/4) := by linarith
  have a2 : 0 ≤ (-1/8) - x := by linarith
  have a3 : 0 ≤ (8938/125) * (x - (-1/4)) ^ 0 * ((-1/8) - x) ^ 3 + (132357236/456125) * (x - (-1/4)) ^ 1 * ((-1/8) - x) ^ 2 + (174883897/912250) * (x - (-1/4)) ^ 2 * ((-1/8) - x) ^ 1 + (9701/250) * (x - (-1/4)) ^ 3 * ((-1/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_6b (x : ℝ) (h0 : (-1/4) ≤ x) (h1 : x ≤ (-1/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((3824/3649) + (9600/3649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/4) := by linarith
  have a2 : 0 ≤ (-1/8) - x := by linarith
  have a3 : 0 ≤ (8938/125) * (x - (-1/4)) ^ 0 * ((-1/8) - x) ^ 3 + (23557236/456125) * (x - (-1/4)) ^ 1 * ((-1/8) - x) ^ 2 + (77283897/912250) * (x - (-1/4)) ^ 2 * ((-1/8) - x) ^ 1 + (9701/250) * (x - (-1/4)) ^ 3 * ((-1/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_7a (x : ℝ) (h0 : (-1/8) ≤ x) (h1 : x ≤ 0) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - (1 + (200/89) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (-1/16) with h | h
  · have a1 : 0 ≤ x - (-1/8) := by linarith
    have a2 : 0 ≤ (-1/16) - x := by linarith
    have a3 : 0 ≤ (38804/125) * (x - (-1/8)) ^ 0 * ((-1/16) - x) ^ 3 + (5490568/11125) * (x - (-1/8)) ^ 1 * ((-1/16) - x) ^ 2 + (1562993/11125) * (x - (-1/8)) ^ 2 * ((-1/16) - x) ^ 1 + (150981/11125) * (x - (-1/8)) ^ 3 * ((-1/16) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-3/64) with h | h
  · have a1 : 0 ≤ x - (-1/16) := by linarith
    have a2 : 0 ≤ (-3/64) - x := by linarith
    have a3 : 0 ≤ (9662784/11125) * (x - (-1/16)) ^ 0 * ((-3/64) - x) ^ 3 + (11227552/11125) * (x - (-1/16)) ^ 1 * ((-3/64) - x) ^ 2 + (4736852/11125) * (x - (-1/16)) ^ 2 * ((-3/64) - x) ^ 1 + (3797084/11125) * (x - (-1/16)) ^ 3 * ((-3/64) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (-1/32) with h | h
  · have a1 : 0 ≤ x - (-3/64) := by linarith
    have a2 : 0 ≤ (-1/32) - x := by linarith
    have a3 : 0 ≤ (3797084/11125) * (x - (-3/64)) ^ 0 * ((-1/32) - x) ^ 3 + (18045652/11125) * (x - (-3/64)) ^ 1 * ((-1/32) - x) ^ 2 + (37845152/11125) * (x - (-3/64)) ^ 2 * ((-1/32) - x) ^ 1 + (24221584/11125) * (x - (-3/64)) ^ 3 * ((-1/32) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (-1/32) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (3027698/11125) * (x - (-1/32)) ^ 0 * (0 - x) ^ 3 + (17787994/11125) * (x - (-1/32)) ^ 1 * (0 - x) ^ 2 + (34002944/11125) * (x - (-1/32)) ^ 2 * (0 - x) ^ 1 + (223232/125) * (x - (-1/32)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_7b (x : ℝ) (h0 : (-1/8) ≤ x) (h1 : x ≤ 0) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - (1 + (200/89) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (-1/8) := by linarith
  have a2 : 0 ≤ 0 - x := by linarith
  have a3 : 0 ≤ (9701/250) * (x - (-1/8)) ^ 0 * (0 - x) ^ 3 + (4055117/22250) * (x - (-1/8)) ^ 1 * (0 - x) ^ 2 + (2531296/11125) * (x - (-1/8)) ^ 2 * (0 - x) ^ 1 + (3488/125) * (x - (-1/8)) ^ 3 * (0 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_8a (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - (1 + (-200/89) * x) * (1 + 25 * x ^ 2)) := by
  rcases le_total x (1/32) with h | h
  · have a1 : 0 ≤ x - 0 := by linarith
    have a2 : 0 ≤ (1/32) - x := by linarith
    have a3 : 0 ≤ (223232/125) * (x - 0) ^ 0 * ((1/32) - x) ^ 3 + (34002944/11125) * (x - 0) ^ 1 * ((1/32) - x) ^ 2 + (17787994/11125) * (x - 0) ^ 2 * ((1/32) - x) ^ 1 + (3027698/11125) * (x - 0) ^ 3 * ((1/32) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (3/64) with h | h
  · have a1 : 0 ≤ x - (1/32) := by linarith
    have a2 : 0 ≤ (3/64) - x := by linarith
    have a3 : 0 ≤ (24221584/11125) * (x - (1/32)) ^ 0 * ((3/64) - x) ^ 3 + (37845152/11125) * (x - (1/32)) ^ 1 * ((3/64) - x) ^ 2 + (18045652/11125) * (x - (1/32)) ^ 2 * ((3/64) - x) ^ 1 + (3797084/11125) * (x - (1/32)) ^ 3 * ((3/64) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  rcases le_total x (1/16) with h | h
  · have a1 : 0 ≤ x - (3/64) := by linarith
    have a2 : 0 ≤ (1/16) - x := by linarith
    have a3 : 0 ≤ (3797084/11125) * (x - (3/64)) ^ 0 * ((1/16) - x) ^ 3 + (4736852/11125) * (x - (3/64)) ^ 1 * ((1/16) - x) ^ 2 + (11227552/11125) * (x - (3/64)) ^ 2 * ((1/16) - x) ^ 1 + (9662784/11125) * (x - (3/64)) ^ 3 * ((1/16) - x) ^ 0 := by positivity
    linear_combination a3
  clear h0; rename' h => h0
  have a1 : 0 ≤ x - (1/16) := by linarith
  have a2 : 0 ≤ (1/8) - x := by linarith
  have a3 : 0 ≤ (150981/11125) * (x - (1/16)) ^ 0 * ((1/8) - x) ^ 3 + (1562993/11125) * (x - (1/16)) ^ 1 * ((1/8) - x) ^ 2 + (5490568/11125) * (x - (1/16)) ^ 2 * ((1/8) - x) ^ 1 + (38804/125) * (x - (1/16)) ^ 3 * ((1/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_8b (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ (1/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - (1 + (-200/89) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - 0 := by linarith
  have a2 : 0 ≤ (1/8) - x := by linarith
  have a3 : 0 ≤ (3488/125) * (x - 0) ^ 0 * ((1/8) - x) ^ 3 + (2531296/11125) * (x - 0) ^ 1 * ((1/8) - x) ^ 2 + (4055117/22250) * (x - 0) ^ 2 * ((1/8) - x) ^ 1 + (9701/250) * (x - 0) ^ 3 * ((1/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_9a (x : ℝ) (h0 : (1/8) ≤ x) (h1 : x ≤ (1/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((3824/3649) + (-9600/3649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/8) := by linarith
  have a2 : 0 ≤ (1/4) - x := by linarith
  have a3 : 0 ≤ (9701/250) * (x - (1/8)) ^ 0 * ((1/4) - x) ^ 3 + (174883897/912250) * (x - (1/8)) ^ 1 * ((1/4) - x) ^ 2 + (132357236/456125) * (x - (1/8)) ^ 2 * ((1/4) - x) ^ 1 + (8938/125) * (x - (1/8)) ^ 3 * ((1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_9b (x : ℝ) (h0 : (1/8) ≤ x) (h1 : x ≤ (1/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((3824/3649) + (-9600/3649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/8) := by linarith
  have a2 : 0 ≤ (1/4) - x := by linarith
  have a3 : 0 ≤ (9701/250) * (x - (1/8)) ^ 0 * ((1/4) - x) ^ 3 + (77283897/912250) * (x - (1/8)) ^ 1 * ((1/4) - x) ^ 2 + (23557236/456125) * (x - (1/8)) ^ 2 * ((1/4) - x) ^ 1 + (8938/125) * (x - (1/8)) ^ 3 * ((1/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_10a (x : ℝ) (h0 : (1/4) ≤ x) (h1 : x ≤ (3/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((8624/11849) + (-16000/11849) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/4) := by linarith
  have a2 : 0 ≤ (3/8) - x := by linarith
  have a3 : 0 ≤ (8938/125) * (x - (1/4)) ^ 0 * ((3/8) - x) ^ 3 + (516696136/1481125) * (x - (1/4)) ^ 1 * ((3/8) - x) ^ 2 + (1294834897/2962250) * (x - (1/4)) ^ 2 * ((3/8) - x) ^ 1 + (31501/250) * (x - (1/4)) ^ 3 * ((3/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_10b (x : ℝ) (h0 : (1/4) ≤ x) (h1 : x ≤ (3/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((8624/11849) + (-16000/11849) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/4) := by linarith
  have a2 : 0 ≤ (3/8) - x := by linarith
  have a3 : 0 ≤ (8938/125) * (x - (1/4)) ^ 0 * ((3/8) - x) ^ 3 + (247896136/1481125) * (x - (1/4)) ^ 1 * ((3/8) - x) ^ 2 + (557234897/2962250) * (x - (1/4)) ^ 2 * ((3/8) - x) ^ 1 + (31501/250) * (x - (1/4)) ^ 3 * ((3/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_11a (x : ℝ) (h0 : (3/8) ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((3956/8381) + (-5600/8381) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/8) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (31501/250) * (x - (3/8)) ^ 0 * ((1/2) - x) ^ 3 + (1081258993/2095250) * (x - (3/8)) ^ 1 * ((1/2) - x) ^ 2 + (638063284/1047625) * (x - (3/8)) ^ 2 * ((1/2) - x) ^ 1 + (25288/125) * (x - (3/8)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_11b (x : ℝ) (h0 : (3/8) ≤ x) (h1 : x ≤ (1/2)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((3956/8381) + (-5600/8381) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/8) := by linarith
  have a2 : 0 ≤ (1/2) - x := by linarith
  have a3 : 0 ≤ (31501/250) * (x - (3/8)) ^ 0 * ((1/2) - x) ^ 3 + (776858993/2095250) * (x - (3/8)) ^ 1 * ((1/2) - x) ^ 2 + (450863284/1047625) * (x - (3/8)) ^ 2 * ((1/2) - x) ^ 1 + (25288/125) * (x - (3/8)) ^ 3 * ((1/2) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_12a (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ (5/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((6356/19981) + (-7200/19981) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ (5/8) - x := by linarith
  have a3 : 0 ≤ (25288/125) * (x - (1/2)) ^ 0 * ((5/8) - x) ^ 3 + (1867231484/2497625) * (x - (1/2)) ^ 1 * ((5/8) - x) ^ 2 + (4269496993/4995250) * (x - (1/2)) ^ 2 * ((5/8) - x) ^ 1 + (75101/250) * (x - (1/2)) ^ 3 * ((5/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_12b (x : ℝ) (h0 : (1/2) ≤ x) (h1 : x ≤ (5/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((6356/19981) + (-7200/19981) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (1/2) := by linarith
  have a2 : 0 ≤ (5/8) - x := by linarith
  have a3 : 0 ≤ (25288/125) * (x - (1/2)) ^ 0 * ((5/8) - x) ^ 3 + (1600031484/2497625) * (x - (1/2)) ^ 1 * ((5/8) - x) ^ 2 + (3645096993/4995250) * (x - (1/2)) ^ 2 * ((5/8) - x) ^ 1 + (75101/250) * (x - (1/2)) ^ 3 * ((5/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_13a (x : ℝ) (h0 : (5/8) ≤ x) (h1 : x ≤ (3/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((37424/166049) + (-35200/166049) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (5/8) := by linarith
  have a2 : 0 ≤ (3/4) - x := by linarith
  have a3 : 0 ≤ (75101/250) * (x - (5/8)) ^ 0 * ((3/4) - x) ^ 3 + (43584973097/41512250) * (x - (5/8)) ^ 1 * ((3/4) - x) ^ 2 + (24391145936/20756125) * (x - (5/8)) ^ 2 * ((3/4) - x) ^ 1 + (52538/125) * (x - (5/8)) ^ 3 * ((3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_13b (x : ℝ) (h0 : (5/8) ≤ x) (h1 : x ≤ (3/4)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((37424/166049) + (-35200/166049) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (5/8) := by linarith
  have a2 : 0 ≤ (3/4) - x := by linarith
  have a3 : 0 ≤ (75101/250) * (x - (5/8)) ^ 0 * ((3/4) - x) ^ 3 + (40287373097/41512250) * (x - (5/8)) ^ 1 * ((3/4) - x) ^ 2 + (22522345936/20756125) * (x - (5/8)) ^ 2 * ((3/4) - x) ^ 1 + (52538/125) * (x - (5/8)) ^ 3 * ((3/4) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_14a (x : ℝ) (h0 : (3/4) ≤ x) (h1 : x ≤ (7/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((51824/310649) + (-41600/310649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/4) := by linarith
  have a2 : 0 ≤ (7/8) - x := by linarith
  have a3 : 0 ≤ (52538/125) * (x - (3/4)) ^ 0 * ((7/8) - x) ^ 3 + (55216142636/38831125) * (x - (3/4)) ^ 1 * ((7/8) - x) ^ 2 + (121697026097/77662250) * (x - (3/4)) ^ 2 * ((7/8) - x) ^ 1 + (140501/250) * (x - (3/4)) ^ 3 * ((7/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_14b (x : ℝ) (h0 : (3/4) ≤ x) (h1 : x ≤ (7/8)) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((51824/310649) + (-41600/310649) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (3/4) := by linarith
  have a2 : 0 ≤ (7/8) - x := by linarith
  have a3 : 0 ≤ (52538/125) * (x - (3/4)) ^ 0 * ((7/8) - x) ^ 3 + (52867342636/38831125) * (x - (3/4)) ^ 1 * ((7/8) - x) ^ 2 + (116479426097/77662250) * (x - (3/4)) ^ 2 * ((7/8) - x) ^ 1 + (140501/250) * (x - (3/4)) ^ 3 * ((7/8) - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_15a (x : ℝ) (h0 : (7/8) ≤ x) (h1 : x ≤ 1) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) - (1 - ((4289/33514) + (-1500/16757) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (7/8) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (140501/250) * (x - (7/8)) ^ 0 * (1 - x) ^ 3 + (7801430321/4189250) * (x - (7/8)) ^ 1 * (1 - x) ^ 2 + (4247873848/2094625) * (x - (7/8)) ^ 2 * (1 - x) ^ 1 + (90688/125) * (x - (7/8)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rl16_15b (x : ℝ) (h0 : (7/8) ≤ x) (h1 : x ≤ 1) : 0 ≤ (109/2000) * (1 + 25 * x ^ 2) + (1 - ((4289/33514) + (-1500/16757) * x) * (1 + 25 * x ^ 2)) := by
  have a1 : 0 ≤ x - (7/8) := by linarith
  have a2 : 0 ≤ 1 - x := by linarith
  have a3 : 0 ≤ (140501/250) * (x - (7/8)) ^ 0 * (1 - x) ^ 3 + (7603380321/4189250) * (x - (7/8)) ^ 1 * (1 - x) ^ 2 + (4139473848/2094625) * (x - (7/8)) ^ 2 * (1 - x) ^ 1 + (90688/125) * (x - (7/8)) ^ 3 * (1 - x) ^ 0 := by positivity
  linear_combination a3

/-- pomozno -/
theorem rq16 (x : ℝ) : (P (vo 16) fun i => R (vo 16 i)).eval x = 1 * x ^ 0 + (-3876218985722260225/170189292876156034) * x ^ 2 + (29951949586542901250/85094646438078017) * x ^ 4 + (-20294106941331000000/6545742033698309) * x ^ 6 + (99539441111400000000/6545742033698309) * x ^ 8 + (-274070012160000000000/6545742033698309) * x ^ 10 + (417250304000000000000/6545742033698309) * x ^ 12 + (-4230348800000000000000/85094646438078017) * x ^ 14 + (1310720000000000000000/85094646438078017) * x ^ 16 := by
  rw [← je_P (n := 16) (vo_inj 16 (by norm_num)) (p := C 1 * X ^ 0 + C (-3876218985722260225/170189292876156034) * X ^ 2 + C (29951949586542901250/85094646438078017) * X ^ 4 + C (-20294106941331000000/6545742033698309) * X ^ 6 + C (99539441111400000000/6545742033698309) * X ^ 8 + C (-274070012160000000000/6545742033698309) * X ^ 10 + C (417250304000000000000/6545742033698309) * X ^ 12 + C (-4230348800000000000000/85094646438078017) * X ^ 14 + C (1310720000000000000000/85094646438078017) * X ^ 16) (by compute_degree) (by
    intro i; fin_cases i <;> norm_num [vo, R])]
  simp

/-- Rungejeva funkcija, n = 16: največja napaka polinoma in največja napaka lomljene črte.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#runge-polinom-16
besedilo: »| 16 | 14,4 | 0,054 |« -/
theorem runge_16 : |sSup ((fun x => |R x - (P (vo 16) fun i => R (vo 16 i)).eval x|) '' Icc (-1) 1) - (72/5)| ≤ (1/20) ∧
    |sSup ((fun x => |R x - lom R 16 x|) '' Icc (-1) 1) - (27/500)| ≤ (1/2000) := by
  constructor
  · refine sup_bl _ _ _ (fun x hx => ?_) (967/1000) (by norm_num) (by rw [rq16]; norm_num [R, abs_of_nonneg, abs_of_neg, le_abs])
    have hu : x ^ 2 ≤ 1 := by nlinarith [hx.1, hx.2]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    have a := ru16a (x ^ 2) (sq_nonneg x) hu
    have b := ru16b (x ^ 2) (sq_nonneg x) hu
    rw [rq16, R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    constructor <;> linarith
  · refine sup_bl _ _ _ (fun x hx => ?_) (51/1000) (by norm_num) (by
      have : ⌊(((51/1000) : ℝ) + 1) * (16 : ℕ) / 2⌋₊ = 8 := by rw [Nat.floor_eq_iff (by norm_num)]; norm_num
      norm_num [lom, this, lin, R, le_abs])
    obtain ⟨i, hi, h1, h2, e⟩ := lom_kos R 16 (by norm_num) x hx
    rw [e]
    have hp : 0 < 1 + 25 * x ^ 2 := by positivity
    rw [R, div_sub' hp.ne', abs_div, abs_of_pos hp, div_le_iff₀ hp, abs_le]
    interval_cases i
    · norm_num at h1 h2
      have a := rl16_0a x (by linarith) (by linarith)
      have b := rl16_0b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_1a x (by linarith) (by linarith)
      have b := rl16_1b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_2a x (by linarith) (by linarith)
      have b := rl16_2b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_3a x (by linarith) (by linarith)
      have b := rl16_3b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_4a x (by linarith) (by linarith)
      have b := rl16_4b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_5a x (by linarith) (by linarith)
      have b := rl16_5b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_6a x (by linarith) (by linarith)
      have b := rl16_6b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_7a x (by linarith) (by linarith)
      have b := rl16_7b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_8a x (by linarith) (by linarith)
      have b := rl16_8b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_9a x (by linarith) (by linarith)
      have b := rl16_9b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_10a x (by linarith) (by linarith)
      have b := rl16_10b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_11a x (by linarith) (by linarith)
      have b := rl16_11b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_12a x (by linarith) (by linarith)
      have b := rl16_12b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_13a x (by linarith) (by linarith)
      have b := rl16_13b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_14a x (by linarith) (by linarith)
      have b := rl16_14b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith
    · norm_num at h1 h2
      have a := rl16_15a x (by linarith) (by linarith)
      have b := rl16_15b x (by linarith) (by linarith)
      norm_num [lin, R]; constructor <;> linarith

/-- pomozno – spodnja in zgornja meja za exp r, 0 ≤ r ≤ 1 -/
noncomputable def elo (r : ℝ) : ℝ := ∑ m ∈ Finset.range 9, r ^ m / m !
/-- pomozno -/
noncomputable def ehi (r : ℝ) : ℝ := elo r + r ^ 9 * 10 / (9 ! * 9)

/-- pomozno -/
theorem emeje (r : ℝ) (h0 : 0 ≤ r) (h1 : r ≤ 1) (k : ℕ) : elo r ^ k ≤ exp (k * r) ∧ exp (k * r) ≤ ehi r ^ k := by
  have hl : elo r ≤ exp r := Real.sum_le_exp_of_nonneg h0 9
  have hu : exp r ≤ ehi r := by have := Real.exp_bound' h0 h1 (n := 9) (by norm_num); norm_num [ehi, elo] at this ⊢; linarith
  have hp : 0 ≤ elo r := Finset.sum_nonneg fun _ _ => by positivity
  rw [Real.exp_nat_mul]
  exact ⟨pow_le_pow_left₀ hp hl k, pow_le_pow_left₀ (Real.exp_pos r).le hu k⟩

/-- pomozno -/
theorem lmeje (z A B : ℝ) (hz : 0 < z) (hA : 0 ≤ A) (hA' : A ≤ 4) (hB : 0 ≤ B) (hB' : B ≤ 4) (h1 : ehi (A / 4) ^ 4 < z) (h2 : z < elo (B / 4) ^ 4) :
    A < Real.log z ∧ Real.log z < B := by
  have a := (emeje (A / 4) (by linarith) (by linarith) 4).2
  have b := (emeje (B / 4) (by linarith) (by linarith) 4).1
  rw [show ((4 : ℕ) : ℝ) * (A / 4) = A by push_cast; ring] at a
  rw [show ((4 : ℕ) : ℝ) * (B / 4) = B by push_cast; ring] at b
  exact ⟨(Real.lt_log_iff_exp_lt hz).mpr (a.trans_lt h1), (Real.log_lt_iff_lt_exp hz).mpr (h2.trans_le b)⟩

/-- Uvod: premica najmanjših kvadratov skozi pet meritev, napovedi pri 6 in pri 0.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#uvod-premica
besedilo: »Pri $6$ napove $421{,}1\,\mathrm{MPa}$, pri $0$ pa $0{,}5\,\mathrm{MPa}$.« -/
theorem uvod_premica : k₀ (![1, 2, 3, 4, 5] : Fin 5 → ℝ) ![72, 138, 213, 279, 352] = 0.5 ∧ k₁ (![1, 2, 3, 4, 5] : Fin 5 → ℝ) ![72, 138, 213, 279, 352] = 70.1 ∧
    (0.5 + 70.1 * 6 : ℝ) = 421.1 ∧ (0.5 + 70.1 * 0 : ℝ) = 0.5 := by
  have h : k₁ (![1, 2, 3, 4, 5] : Fin 5 → ℝ) ![72, 138, 213, 279, 352] = 70.1 := by simp [k₁, Fin.sum_univ_five]; norm_num
  refine ⟨?_, h, by norm_num, by norm_num⟩
  rw [k₀, h]; simp [Fin.sum_univ_five]; norm_num

/-- Popravek srednje meritve za 10 MPa: premik napovedi polinoma in premice pri 6 (za poljubne podatke).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#popravek-meritve
besedilo: »Polinom napoved pri $6$ premakne za $100\,\mathrm{MPa}$, premica pa le za $2\,\mathrm{MPa}$.« -/
theorem popravek (y : Fin 5 → ℝ) :
    (P ![1, 2, 3, 4, 5] (y + ![0, 0, 10, 0, 0])).eval 6 - (P ![1, 2, 3, 4, 5] y).eval 6 = 100 ∧
    (k₀ ![1, 2, 3, 4, 5] (y + ![0, 0, 10, 0, 0]) + k₁ ![1, 2, 3, 4, 5] (y + ![0, 0, 10, 0, 0]) * 6) -
      (k₀ ![1, 2, 3, 4, 5] y + k₁ ![1, 2, 3, 4, 5] y * 6) = 2 := by
  constructor
  · rw [(polinom_6 _).1, (polinom_6 _).1]; simp; ring
  · simp only [k₀, k₁, Fin.sum_univ_five]; simp; norm_num; ring

/-- pomozno – nosilec -/
theorem nos (a b : ℝ) : S (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] a b = 4 * (a - 0.5 + 2.5 * (b - 1.4)) ^ 2 + 5 * (b - 1.4) ^ 2 + 0.2 := by
  simp [S, Fin.sum_univ_four]; ring

/-- Nosilec: vsota kvadratov pri začetnih vrednostih drsnikov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#nosilec-zacetek
besedilo: »Pri $a = 1$, $b = 1$ je $S = 2$.« -/
theorem nosilec_11 : S (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] 1 1 = 2 := by rw [nos]; norm_num

/-- Nosilec: najmanjša vrednost 0,2 in ena sama premica.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#nosilec-najmanj
besedilo: »Nižje od $0{,}2$ ne boš prišel, vrednost $0{,}2$ pa doseže ena sama premica.« -/
theorem nosilec_min (a b : ℝ) : 0.2 ≤ S (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] a b ∧
    (S (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] a b = 0.2 ↔ a = 0.5 ∧ b = 1.4) := by
  rw [nos]
  refine ⟨by nlinarith [sq_nonneg (a - 0.5 + 2.5 * (b - 1.4)), sq_nonneg (b - 1.4)], fun h => ?_, fun ⟨ha, hb⟩ => by rw [ha, hb]; norm_num⟩
  have h1 : (b - 1.4) ^ 2 = 0 := by nlinarith [sq_nonneg (a - 0.5 + 2.5 * (b - 1.4)), sq_nonneg (b - 1.4)]
  have h2 : b = 1.4 := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h1)
  subst h2
  have h3 : (a - 0.5) ^ 2 = 0 := by nlinarith
  exact ⟨sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h3), rfl⟩

/-- Linearizacija eksponentnega modela.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#linearizacija
besedilo: »pomaga logaritem, saj velja $\ln y = \ln A + b x$.« -/
theorem linearizacija (A b x y : ℝ) (hA : 0 < A) (h : y = A * exp (b * x)) : Real.log y = Real.log A + b * x := by
  rw [h, Real.log_mul hA.ne' (Real.exp_ne_zero _), Real.log_exp]

example := linearizacija 1 0 0 1 one_pos (by simp)

/-- Primer 1, korak 1: uteži.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-1-utezi
besedilo: »Utež prvega vozla: $\frac{540 - 600}{500 - 600} = 0{,}6$. Utež drugega: $\frac{540 - 500}{600 - 500} = 0{,}4$. Vsota je $1$, kot mora biti.« -/
theorem p1_utezi : ((540 : ℝ) - 600) / (500 - 600) = 0.6 ∧ ((540 : ℝ) - 500) / (600 - 500) = 0.4 ∧ (0.6 + 0.4 : ℝ) = 1 := by norm_num

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-1-vrednost
besedilo: »$$p(540) = 0{,}78 \cdot 0{,}6 + 0{,}47 \cdot 0{,}4 = 0{,}656$$« -/
theorem p1_vrednost : lin 500 600 0.78 0.47 540 = 0.78 * 0.6 + 0.47 * 0.4 ∧ (0.78 * 0.6 + 0.47 * 0.4 : ℝ) = 0.656 := by norm_num [lin]

/-- Primer 1, korak 3: prirastek temperature.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-1-prirastek
besedilo: »zato je potreben prirastek temperature $100 \cdot \frac{0{,}18}{0{,}31} \approx 58{,}1$.« -/
theorem p1_prirastek : (0.78 - 0.47 : ℝ) = 0.31 ∧ (0.78 - 0.60 : ℝ) = 0.18 ∧ |(100 * (0.18 / 0.31) : ℝ) - 58.1| < 0.05 := by norm_num [abs_lt]

/-- Primer 1, odgovor: vrednost 0,60 je dosežena natanko pri eni temperaturi, približno 558 °C.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-1-odgovor
besedilo: »pri $540\,^\circ\mathrm{C}$ ostane $65{,}6\,\%$ trdnosti, vrednost $0{,}60$ pa je dosežena pri približno $558\,^\circ\mathrm{C}$.« -/
theorem p1_odgovor : lin 500 600 0.78 0.47 540 = 65.6 / 100 ∧ (∀ x, lin 500 600 0.78 0.47 x = 0.60 ↔ x = 500 + 100 * (0.18 / 0.31)) ∧
    |(500 + 100 * (0.18 / 0.31) : ℝ) - 558| < 0.5 := by
  refine ⟨by norm_num [lin], fun x => ?_, by norm_num [abs_lt]⟩
  norm_num [lin]; constructor <;> intro h <;> linarith

/-- pomozno – trije vozli -/
theorem tri (a b c x : ℝ) : (L ![a, b, c] (0 : Fin (2 + 1))).eval x = (x - b) / (a - b) * ((x - c) / (a - c)) ∧
    (L ![a, b, c] (1 : Fin (2 + 1))).eval x = (x - a) / (b - a) * ((x - c) / (b - c)) ∧
    (L ![a, b, c] (2 : Fin (2 + 1))).eval x = (x - a) / (c - a) * ((x - b) / (c - b)) := by
  simp [Lv, p3]

/-- pomozno -/
theorem triP (a b c u v w x : ℝ) : (P ![a, b, c] ![u, v, w]).eval x = u * ((x - b) / (a - b) * ((x - c) / (a - c))) +
    v * ((x - a) / (b - a) * ((x - c) / (b - c))) + w * ((x - a) / (c - a) * ((x - b) / (c - b))) := by
  rw [lagrangeov, s3, (tri a b c x).1, (tri a b c x).2.1, (tri a b c x).2.2]; simp

/-- Primer 2, korak 1: bazni polinomi v x = 3.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-utezi
besedilo: »$L_0(3) = \frac{(3-2)(3-5)}{(1-2)(1-5)} = -\frac{1}{2}$, $L_1(3) = \frac{(3-1)(3-5)}{(2-1)(2-5)} = \frac{4}{3}$, $L_2(3) = \frac{(3-1)(3-2)}{(5-1)(5-2)} = \frac{1}{6}$.« -/
theorem p2_utezi : ((L ![1, 2, 5] (0 : Fin (2 + 1))).eval 3 = (3 - 2) * (3 - 5) / ((1 - 2) * (1 - 5)) ∧ ((3 - 2) * (3 - 5) / ((1 - 2) * (1 - 5)) : ℝ) = -(1 / 2)) ∧
    ((L ![1, 2, 5] (1 : Fin (2 + 1))).eval 3 = (3 - 1) * (3 - 5) / ((2 - 1) * (2 - 5)) ∧ ((3 - 1) * (3 - 5) / ((2 - 1) * (2 - 5)) : ℝ) = 4 / 3) ∧
    ((L ![1, 2, 5] (2 : Fin (2 + 1))).eval 3 = (3 - 1) * (3 - 2) / ((5 - 1) * (5 - 2)) ∧ ((3 - 1) * (3 - 2) / ((5 - 1) * (5 - 2)) : ℝ) = 1 / 6) := by
  rw [(tri 1 2 5 3).1, (tri 1 2 5 3).2.1, (tri 1 2 5 3).2.2]; norm_num

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-preizkus
besedilo: »Preizkus uteži: $-\frac{1}{2} + \frac{4}{3} + \frac{1}{6} = 1$.« -/
theorem p2_preizkus : (-(1 / 2) + 4 / 3 + 1 / 6 : ℝ) = 1 := by norm_num

/-- Primer 2, korak 3: prispevki vozlov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-prispevki
besedilo: »Prispevki treh vozlov so $2{,}0 \cdot \left(-\frac{1}{2}\right) = -1$; $2{,}4 \cdot \frac{4}{3} = 3{,}2$ in $3{,}0 \cdot \frac{1}{6} = 0{,}5$.« -/
theorem p2_prispevki : (2.0 * (-(1 / 2)) : ℝ) = -1 ∧ (2.4 * (4 / 3) : ℝ) = 3.2 ∧ (3.0 * (1 / 6) : ℝ) = 0.5 := by norm_num

/-- Primer 2, vrednost pri treh letih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-p3
besedilo: »$$p(3) = -1 + 3{,}2 + 0{,}5 = 2{,}7$$« -/
theorem p2_p3 : (P ![1, 2, 5] ![2.0, 2.4, 3.0]).eval 3 = -1 + 3.2 + 0.5 ∧ (-1 + 3.2 + 0.5 : ℝ) = 2.7 := by rw [triP]; norm_num

/-- Primer 2, korak 4: uteži pri 15 letih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-utezi-15
besedilo: »$L_0(15) = \frac{13 \cdot 10}{4} = 32{,}5$, $L_1(15) = -\frac{14 \cdot 10}{3} = -\frac{140}{3}$, $L_2(15) = \frac{14 \cdot 13}{12} = \frac{91}{6}$.« -/
theorem p2_utezi_15 : ((L ![1, 2, 5] (0 : Fin (2 + 1))).eval 15 = 13 * 10 / 4 ∧ (13 * 10 / 4 : ℝ) = 32.5) ∧
    ((L ![1, 2, 5] (1 : Fin (2 + 1))).eval 15 = -(14 * 10 / 3) ∧ (-(14 * 10 / 3) : ℝ) = -(140 / 3)) ∧
    ((L ![1, 2, 5] (2 : Fin (2 + 1))).eval 15 = 14 * 13 / 12 ∧ (14 * 13 / 12 : ℝ) = 91 / 6) := by
  rw [(tri 1 2 5 15).1, (tri 1 2 5 15).2.1, (tri 1 2 5 15).2.2]; norm_num

/-- Primer 2, korak 5: prispevki pri 15 letih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-prispevki-15
besedilo: »Prispevki so $2{,}0 \cdot 32{,}5 = 65$; $-2{,}4 \cdot \frac{140}{3} = -112$ in $3{,}0 \cdot \frac{91}{6} = 45{,}5$.« -/
theorem p2_prispevki_15 : (2.0 * 32.5 : ℝ) = 65 ∧ (-2.4 * (140 / 3) : ℝ) = -112 ∧ (3.0 * (91 / 6) : ℝ) = 45.5 := by norm_num

/-- Primer 2, vrednost pri 15 letih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-2-p15
besedilo: »$$p(15) = 65 - 112 + 45{,}5 = -1{,}5$$« -/
theorem p2_p15 : (P ![1, 2, 5] ![2.0, 2.4, 3.0]).eval 15 = 65 - 112 + 45.5 ∧ (65 - 112 + 45.5 : ℝ) = -1.5 := by rw [triP]; norm_num

/-- Primer 3, korak 1: logaritmi napetosti.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-logaritmi
besedilo: »Vrednosti $z_i = \ln U_i$ so $2{,}313$; $1{,}856$; $1{,}459$; $1{,}030$.« -/
theorem p3_logaritmi : |Real.log 10.1 - 2.313| < 0.0005 ∧ |Real.log 6.4 - 1.856| < 0.0005 ∧ |Real.log 4.3 - 1.459| < 0.0005 ∧ |Real.log 2.8 - 1.030| < 0.0005 := by
  have a := lmeje 10.1 2.3125 2.3135 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])
  have b := lmeje 6.4 1.8555 1.8565 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])
  have c := lmeje 4.3 1.4585 1.4595 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])
  have d := lmeje 2.8 1.0295 1.0305 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])
  simp only [abs_lt]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2]

/-- Primer 3: lineariziran model praznjenja.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-model
besedilo: »$\ln U = c_0 + c_1 t$, kjer je $c_0 = \ln U_0$ in $c_1 = -\frac{1}{\tau}$« -/
theorem p3_model (U U₀ t τ : ℝ) (hU : 0 < U₀) (h : U = U₀ * exp (-t / τ)) : Real.log U = Real.log U₀ + -(1 / τ) * t := by
  rw [h, Real.log_mul hU.ne' (Real.exp_ne_zero _), Real.log_exp]; ring

example := p3_model 1 1 0 1 one_pos (by simp)

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-vsote
besedilo: »Vsote: $\sum t_i = 12$, $\sum t_i^2 = 56$ in $\sum z_i = 6{,}658$.« -/
theorem p3_vsote : ∑ i, (![0, 2, 4, 6] : Fin 4 → ℝ) i = 12 ∧ ∑ i, (![0, 2, 4, 6] : Fin 4 → ℝ) i ^ 2 = 56 ∧ ∑ i, (![2.313, 1.856, 1.459, 1.030] : Fin 4 → ℝ) i = 6.658 := by
  simp [Fin.sum_univ_four]; norm_num

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-zmnozki
besedilo: »Zmnožki $t_i z_i$ so $0$; $3{,}712$; $5{,}836$; $6{,}180$, zato je $\sum t_i z_i = 15{,}728$.« -/
theorem p3_zmnozki : (0 * 2.313 : ℝ) = 0 ∧ (2 * 1.856 : ℝ) = 3.712 ∧ (4 * 1.459 : ℝ) = 5.836 ∧ (6 * 1.030 : ℝ) = 6.180 ∧
    ∑ i, (![0, 2, 4, 6] : Fin 4 → ℝ) i * (![2.313, 1.856, 1.459, 1.030] : Fin 4 → ℝ) i = 15.728 := by
  simp [Fin.sum_univ_four]; norm_num

/-- Primer 3, korak 4: naklon.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-naklon
besedilo: »$$c_1 = \frac{4 \cdot 15{,}728 - 12 \cdot 6{,}658}{4 \cdot 56 - 12^2} = \frac{-16{,}984}{80} = -0{,}2123$$« -/
theorem p3_naklon : k₁ (![0, 2, 4, 6] : Fin 4 → ℝ) ![2.313, 1.856, 1.459, 1.030] = (4 * 15.728 - 12 * 6.658) / (4 * 56 - 12 ^ 2) ∧
    ((4 * 15.728 - 12 * 6.658) / (4 * 56 - 12 ^ 2) : ℝ) = -16.984 / 80 ∧ (-16.984 / 80 : ℝ) = -0.2123 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  simp [k₁, Fin.sum_univ_four]; norm_num

/-- Primer 3, korak 5: začetna vrednost.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-zacetna
besedilo: »Začetna vrednost: $c_0 = \frac{6{,}658 + 0{,}2123 \cdot 12}{4} = 2{,}3014$.« -/
theorem p3_zacetna : k₀ (![0, 2, 4, 6] : Fin 4 → ℝ) ![2.313, 1.856, 1.459, 1.030] = (6.658 + 0.2123 * 12) / 4 ∧ ((6.658 + 0.2123 * 12) / 4 : ℝ) = 2.3014 := by
  refine ⟨?_, by norm_num⟩
  rw [k₀, p3_naklon.1]; simp [Fin.sum_univ_four]; norm_num

/-- pomozno -/
theorem e23 : 9.985 < exp 2.3014 ∧ exp 2.3014 < 9.995 ∧ 5.275 < exp 1.6645 ∧ exp 1.6645 < 5.285 := by
  have a := emeje (2.3014 / 4) (by norm_num) (by norm_num) 4
  have b := emeje (1.6645 / 4) (by norm_num) (by norm_num) 4
  rw [show ((4 : ℕ) : ℝ) * (2.3014 / 4) = 2.3014 by norm_num] at a
  rw [show ((4 : ℕ) : ℝ) * (1.6645 / 4) = 1.6645 by norm_num] at b
  exact ⟨lt_of_lt_of_le (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) a.1, a.2.trans_lt (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]), lt_of_lt_of_le (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) b.1, b.2.trans_lt (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])⟩

/-- Primer 3, korak 6.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-konstanti
besedilo: »$U_0 = e^{2{,}3014} \approx 9{,}99\,\mathrm{V}$ in $\tau = \frac{1}{0{,}2123} \approx 4{,}71\,\mathrm{s}$.« -/
theorem p3_konstanti : |exp 2.3014 - 9.99| < 0.005 ∧ |(1 / 0.2123 : ℝ) - 4.71| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [e23.1, e23.2.1]

/-- Primer 3, korak 7: kapacitivnost v faradih in mikrofaradih.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-kapacitivnost
besedilo: »$C = \frac{4{,}71\,\mathrm{s}}{10^5\,\Omega} = 4{,}71 \cdot 10^{-5}\,\mathrm{F}$, torej približno $47\,\mathrm{\mu F}$« -/
theorem p3_c : (4.71 / 10 ^ 5 : ℝ) = 4.71 * 10⁻¹ ^ 5 ∧ |(4.71 * 10⁻¹ ^ 5 / 10⁻¹ ^ 6 : ℝ) - 47| < 0.5 := by norm_num [abs_lt]

/-- Primer 3, korak 8.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-napoved
besedilo: »Pri $3\,\mathrm{s}$ je eksponent $2{,}3014 - 0{,}2123 \cdot 3 = 1{,}6645$, zato $U = e^{1{,}6645} \approx 5{,}28\,\mathrm{V}$. Točka leži med meritvami.« -/
theorem p3_napoved : (2.3014 - 0.2123 * 3 : ℝ) = 1.6645 ∧ |exp 1.6645 - 5.28| < 0.005 ∧ 4.3 < exp 1.6645 ∧ exp 1.6645 < 6.4 := by
  refine ⟨by norm_num, ?_, by linarith [e23.2.2.1], by linarith [e23.2.2.2]⟩
  rw [abs_lt]; constructor <;> linarith [e23.2.2.1, e23.2.2.2]

/-- Primer 3: po času τ ostane približno 37 % napetosti.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-3-37
besedilo: »časovna konstanta (čas, v katerem napetost pade na približno $37\,\%$)« -/
theorem p3_37 (U₀ τ : ℝ) (hτ : τ ≠ 0) : U₀ * exp (-τ / τ) = U₀ * exp (-1) ∧ |exp (-1) - 0.37| < 0.005 := by
  refine ⟨by rw [neg_div, div_self hτ], ?_⟩
  have a := emeje 1 zero_le_one le_rfl 1
  rw [Nat.cast_one, one_mul, pow_one, pow_one] at a
  have h0 : 0 < exp 1 := Real.exp_pos 1
  have h1 : (2.7 : ℝ) < exp 1 := lt_of_lt_of_le (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) a.1
  have h2 : exp 1 < 2.73 := a.2.trans_lt (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])
  rw [Real.exp_neg, abs_lt, ← one_div, neg_lt_sub_iff_lt_add, sub_lt_iff_lt_add, div_lt_iff₀ h0, ← sub_lt_iff_lt_add', lt_div_iff₀ h0]
  constructor <;> linarith

example := p3_37 1 1 one_ne_zero

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-4-vsote
besedilo: »Vsote: $\sum x_i = 100$, $\sum y_i = 1{,}20$, $\sum x_i^2 = 3000$.« -/
theorem p4_vsote : ∑ i, (![10, 20, 30, 40] : Fin 4 → ℝ) i = 100 ∧ ∑ i, (![0.13, 0.23, 0.37, 0.47] : Fin 4 → ℝ) i = 1.20 ∧ ∑ i, (![10, 20, 30, 40] : Fin 4 → ℝ) i ^ 2 = 3000 := by
  simp [Fin.sum_univ_four]; norm_num

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-4-zmnozki
besedilo: »Zmnožki $x_i y_i$ so $1{,}3$; $4{,}6$; $11{,}1$; $18{,}8$, zato je $\sum x_i y_i = 35{,}8$.« -/
theorem p4_zmnozki : (10 * 0.13 : ℝ) = 1.3 ∧ (20 * 0.23 : ℝ) = 4.6 ∧ (30 * 0.37 : ℝ) = 11.1 ∧ (40 * 0.47 : ℝ) = 18.8 ∧
    ∑ i, (![10, 20, 30, 40] : Fin 4 → ℝ) i * (![0.13, 0.23, 0.37, 0.47] : Fin 4 → ℝ) i = 35.8 := by
  simp [Fin.sum_univ_four]; norm_num

/-- Primer 4: naklon.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-4-naklon
besedilo: »$$c_1 = \frac{4 \cdot 35{,}8 - 100 \cdot 1{,}20}{4 \cdot 3000 - 100^2} = \frac{23{,}2}{2000} = 0{,}0116$$« -/
theorem p4_naklon : k₁ (![10, 20, 30, 40] : Fin 4 → ℝ) ![0.13, 0.23, 0.37, 0.47] = (4 * 35.8 - 100 * 1.20) / (4 * 3000 - 100 ^ 2) ∧
    ((4 * 35.8 - 100 * 1.20) / (4 * 3000 - 100 ^ 2) : ℝ) = 23.2 / 2000 ∧ (23.2 / 2000 : ℝ) = 0.0116 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  simp [k₁, Fin.sum_univ_four]; norm_num

/-- Primer 4: koeficient raztezka.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#primer-4-koeficient
besedilo: »Deljeno s $1000\,\mathrm{mm}$ je to $1{,}16 \cdot 10^{-5}\,\mathrm{K^{-1}}$« -/
theorem p4_koeficient : (0.0116 / 1000 : ℝ) = 1.16 * 10⁻¹ ^ 5 := by norm_num

/-- Zamenjana vozla v imenovalcu: pri n faktorjih se pojavi (−1)ⁿ, pri lihem n torej napačen predznak.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#napaka-zamenjan-imenovalec
besedilo: »Kdor zapiše $x_j - x_i$, dobi pri lihem številu faktorjev napačen predznak.« -/
theorem nap_predznak {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin (n + 1)) (x : ℝ) : ∏ j ∈ Finset.univ.erase i, (x - v j) / (v j - v i) = (-1) ^ n * (L v i).eval x ∧
    (Odd n → ∏ j ∈ Finset.univ.erase i, (x - v j) / (v j - v i) = -(L v i).eval x) := by
  have h : ∏ j ∈ Finset.univ.erase i, (x - v j) / (v j - v i) = (-1) ^ n * (L v i).eval x := by
    have hc : (-1 : ℝ) ^ n = ∏ _j ∈ Finset.univ.erase i, (-1 : ℝ) := by
      rw [Finset.prod_const, Finset.card_erase_of_mem (Finset.mem_univ i)]; simp
    rw [bazni, hc, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [← neg_sub (v i) (v j), div_neg, neg_one_mul]
  exact ⟨h, fun ho => by rw [h, ho.neg_one_pow, neg_one_mul]⟩

example := (nap_predznak (![0, 1]) 0 2).2 odd_one

/-- Vsota kvadratov in kvadrat vsote.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#napaka-vsota-kvadratov
besedilo: »Pri $x = 1$; $2$; $3$; $4$ je prvo $30$, drugo $100$.« -/
theorem nap_kvadrat : 1 ^ 2 + 2 ^ 2 + 3 ^ 2 + 4 ^ 2 = 30 ∧ (1 + 2 + 3 + 4) ^ 2 = 100 := by norm_num

/-- Pozabljena vrnitev iz logaritma.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#napaka-logaritem
besedilo: »Rezultat $2{,}30\,\mathrm{V}$ namesto $9{,}99\,\mathrm{V}$ bi moral zbuditi sum« -/
theorem nap_log : |(2.3014 : ℝ) - 2.30| < 0.005 ∧ |exp 2.3014 - 9.99| < 0.005 := ⟨by norm_num [abs_lt], p3_konstanti.1⟩

/-- Naloga 1 (a), korak 1: polinom za ln x z vozli 1, 2, 3.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-polinom
besedilo: »$$p(x) = \ln 2 \cdot L_1(x) + \ln 3 \cdot L_2(x)$$« -/
theorem n1_p (x : ℝ) : Real.log 1 = 0 ∧ (P ![1, 2, 3] ![Real.log 1, Real.log 2, Real.log 3]).eval x =
    Real.log 2 * (L ![1, 2, 3] (1 : Fin (2 + 1))).eval x + Real.log 3 * (L ![1, 2, 3] (2 : Fin (2 + 1))).eval x := by
  refine ⟨Real.log_one, ?_⟩
  rw [triP, (tri 1 2 3 x).2.1, (tri 1 2 3 x).2.2, Real.log_one]; ring

/-- Naloga 1 (a): bazna polinoma.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-bazna
besedilo: »Tu je $L_1(x) = -(x-1)(x-3)$ in $L_2(x) = \frac{1}{2}(x-1)(x-2)$.« -/
theorem n1_bazna (x : ℝ) : (L ![1, 2, 3] (1 : Fin (2 + 1))).eval x = -((x - 1) * (x - 3)) ∧ (L ![1, 2, 3] (2 : Fin (2 + 1))).eval x = 1 / 2 * ((x - 1) * (x - 2)) := by
  rw [(tri 1 2 3 x).2.1, (tri 1 2 3 x).2.2]; constructor <;> ring

/-- Naloga 1 (a), korak 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-vrednosti
besedilo: »$L_1(1{,}5) = 0{,}5 \cdot 1{,}5 = 0{,}75$ in $L_2(1{,}5) = \frac{0{,}5 \cdot (-0{,}5)}{2} = -0{,}125$.« -/
theorem n1_vrednosti : ((L ![1, 2, 3] (1 : Fin (2 + 1))).eval 1.5 = 0.5 * 1.5 ∧ (0.5 * 1.5 : ℝ) = 0.75) ∧
    ((L ![1, 2, 3] (2 : Fin (2 + 1))).eval 1.5 = 0.5 * (-0.5) / 2 ∧ (0.5 * (-0.5) / 2 : ℝ) = -0.125) := by
  rw [(n1_bazna _).1, (n1_bazna _).2]; norm_num

/-- Naloga 1 (a), korak 3 z danima vrednostma logaritmov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-priblizek
besedilo: »Člena sta $0{,}75 \cdot 0{,}693147 \approx 0{,}519860$ in $0{,}125 \cdot 1{,}098612 \approx 0{,}137327$. Njuna razlika da $p(1{,}5) \approx 0{,}382534$.« -/
theorem n1_priblizek : |(0.75 * 0.693147 : ℝ) - 0.519860| ≤ 0.0000005 ∧ |(0.125 * 1.098612 : ℝ) - 0.137327| ≤ 0.0000005 ∧ |(0.75 * 0.693147 - 0.125 * 1.098612 : ℝ) - 0.382534| ≤ 0.0000005 := by norm_num [abs_le]

/-- pomozno – odvodi logaritma -/
theorem log_odv (k : ℕ) : iteratedDeriv (k + 1) Real.log = fun x : ℝ => (-1 : ℝ) ^ k * (k ! : ℝ) * x ^ (-1 - k : ℤ) := by
  rw [iteratedDeriv_succ', Real.deriv_log', iteratedDeriv_eq_iterate]
  exact iter_deriv_inv' k

/-- pomozno -/
theorem log_gl {a b : ℝ} (ha : 0 < a) (k : ℕ) : ContDiffOn ℝ k Real.log (Icc a b) :=
  fun _ hx => (Real.contDiffAt_log.mpr (ha.trans_le hx.1).ne').contDiffWithinAt

/-- pomozno -/
theorem log_odvW {a b : ℝ} (ha : 0 < a) (hab : a < b) (k : ℕ) {x : ℝ} (hx : x ∈ Icc a b) :
    iteratedDerivWithin (k + 1) Real.log (Icc a b) x = iteratedDeriv (k + 1) Real.log x :=
  iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc hab) (Real.contDiffAt_log.mpr (ha.trans_le hx.1).ne') hx

/-- Naloga 1 (b), korak 4: tretji odvod in meja.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-tretji-odvod
besedilo: »$f'''(x) = \frac{2}{x^3}$. Na $[1;\ 3]$ pada, zato je $|f'''(x)| \le 2$.« -/
theorem n1_odvod : (∀ x : ℝ, iteratedDeriv 3 Real.log x = 2 / x ^ 3) ∧ StrictAntiOn (fun x : ℝ => 2 / x ^ 3) (Icc 1 3) ∧ ∀ x ∈ Icc (1 : ℝ) 3, |2 / x ^ 3| ≤ 2 := by
  refine ⟨fun x => ?_, fun x hx y hy hxy => ?_, fun x hx => ?_⟩
  · rw [log_odv 2]; norm_num [zpow_neg, div_eq_mul_inv, Nat.factorial]
  · have := hx.1; have h0 : 0 < x := by linarith
    simp only; gcongr
  · have h0 : 0 < x := by linarith [hx.1]
    rw [abs_of_pos (by positivity), div_le_iff₀ (by positivity)]; linarith [one_le_pow₀ hx.1 (n := 3)]

example := n1_odvod.2.2 1 (by norm_num)

/-- Naloga 1 (b), korak 5: zmnožek razdalj.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-omega
besedilo: »$$|\omega(1{,}5)| = 0{,}5 \cdot 0{,}5 \cdot 1{,}5 = 0{,}375$$« -/
theorem n1_omega : |ω ![1, 2, 3] 1.5| = 0.5 * 0.5 * 1.5 ∧ (0.5 * 0.5 * 1.5 : ℝ) = 0.375 := by
  rw [ω, p3]; norm_num [abs_of_pos]

/-- Naloga 1 (b): ocena napake po izreku o napaki interpolacije.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-ocena
besedilo: »Torej je napaka največ $\frac{2}{6} \cdot 0{,}375 = 0{,}125$.« -/
theorem n1_ocena : |Real.log 1.5 - (P ![1, 2, 3] ![Real.log 1, Real.log 2, Real.log 3]).eval 1.5| ≤ 2 / 6 * 0.375 ∧ (2 / 6 * 0.375 : ℝ) = 0.125 := by
  refine ⟨?_, by norm_num⟩
  obtain ⟨ξ, hξ, h⟩ := napaka (n := 2) (a := 1) (b := 3) (by norm_num) ![1, 2, 3] (by intro i j; fin_cases i <;> fin_cases j <;> norm_num)
    (by intro i; fin_cases i <;> norm_num) Real.log (log_gl one_pos 3) 1.5 (by norm_num)
  have e : (fun i => Real.log ((![1, 2, 3] : Fin (2 + 1) → ℝ) i)) = ![Real.log 1, Real.log 2, Real.log 3] := by ext i; fin_cases i <;> rfl
  have hd : |iteratedDerivWithin (2 + 1) Real.log (Icc 1 3) ξ| ≤ 2 := by
    rw [log_odvW one_pos (by norm_num) 2 hξ, n1_odvod.1]; exact n1_odvod.2.2 ξ hξ
  rw [e] at h
  rw [h, abs_mul, n1_omega.1, n1_omega.2, abs_div, show |(((2 + 1)! : ℕ) : ℝ)| = 6 by norm_num [Nat.factorial]]
  gcongr

/-- Naloga 1 (b), korak 6: dejanska napaka z danimi vrednostmi in iz točnih logaritmov (na pol zadnje decimalke).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-dejanska
besedilo: »Razlika $0{,}405465 - 0{,}382534$ da dejansko napako $0{,}022931$.« -/
theorem n1_dejanska : (0.405465 - 0.382534 : ℝ) = 0.022931 ∧
    |Real.log 1.5 - (P ![1, 2, 3] ![Real.log 1, Real.log 2, Real.log 3]).eval 1.5 - 0.022931| < 0.0000005 := by
  refine ⟨by norm_num, ?_⟩
  have h3 := lmeje 3 1.09861228 1.09861230 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]) (by norm_num [elo, Finset.sum_range_succ, Nat.factorial])
  have h2 := Real.log_two_gt_d9
  have h2' := Real.log_two_lt_d9
  have e : Real.log 1.5 = Real.log 3 - Real.log 2 := by rw [← Real.log_div (by norm_num) (by norm_num)]; norm_num
  rw [(n1_p 1.5).2, n1_vrednosti.1.1, n1_vrednosti.2.1, e, abs_lt]
  constructor <;> norm_num at * <;> linarith

/-- Naloga 1 (c), korak 7: drugi odvod in M₂ = 1 (dosežen pri x = 1).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-m2
besedilo: »$f''(x) = -\frac{1}{x^2}$, zato je $M_2 = 1$.« -/
theorem n1_M2 : (∀ x : ℝ, iteratedDeriv 2 Real.log x = -(1 / x ^ 2)) ∧ (∀ x ∈ Icc (1 : ℝ) 3, |-(1 / x ^ 2)| ≤ 1) ∧ |-(1 / (1 : ℝ) ^ 2)| = 1 := by
  refine ⟨fun x => ?_, fun x hx => ?_, by norm_num⟩
  · rw [log_odv 1]; norm_num [zpow_neg]
  · rw [abs_neg, abs_of_nonneg (by positivity), div_le_one (by have := hx.1; positivity)]; exact one_le_pow₀ hx.1

example := n1_M2.2.1 1 (by norm_num)

/-- Naloga 1 (c), korak 7: največji korak.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-korak
besedilo: »Pogoj $\frac{h^2}{8} \le 10^{-4}$ da $h \le \sqrt{8 \cdot 10^{-4}} \approx 0{,}02828$.« -/
theorem n1_h : (∀ h : ℝ, 0 ≤ h → (h ^ 2 / 8 ≤ 10⁻¹ ^ 4 ↔ h ≤ √(8 * 10⁻¹ ^ 4))) ∧ |√(8 * 10⁻¹ ^ 4) - 0.02828| < 0.000005 := by
  refine ⟨fun h hh => ?_, ?_⟩
  · rw [Real.le_sqrt hh (by positivity), div_le_iff₀ (by norm_num), mul_comm]
  · have a : 0.028275 < √(8 * 10⁻¹ ^ 4) := Real.lt_sqrt_of_sq_lt (by norm_num)
    have b : √(8 * 10⁻¹ ^ 4) < 0.028285 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := n1_h.1 0 le_rfl

/-- Naloga 1 (c), korak 8: najmanjše število podintervalov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-stevilo
besedilo: »Število podintervalov je vsaj $\frac{2}{0{,}02828} \approx 70{,}7$, torej $71$.« -/
theorem n1_stevilo : |(2 / 0.02828 : ℝ) - 70.7| < 0.05 ∧ ∀ N : ℕ, 0 < N → (1 * ((3 - 1) / N : ℝ) ^ 2 / 8 ≤ 10⁻¹ ^ 4 ↔ 71 ≤ N) := by
  refine ⟨by norm_num [abs_lt], fun N hN => ?_⟩
  have h : (0 : ℝ) < N := by exact_mod_cast hN
  have e : (1 * ((3 - 1) / N : ℝ) ^ 2 / 8 ≤ 10⁻¹ ^ 4) ↔ (5000 : ℝ) ≤ N ^ 2 := by
    rw [show (1 * ((3 - 1) / N : ℝ) ^ 2 / 8) = (1 / 2) / N ^ 2 by field_simp; norm_num, div_le_iff₀ (by positivity)]
    constructor <;> intro h <;> norm_num at * <;> linarith
  rw [e]
  constructor
  · intro h; by_contra hc
    have h5 : 5000 ≤ N ^ 2 := by exact_mod_cast h
    have : N ≤ 70 := by omega
    nlinarith
  · intro h; have : (71 : ℝ) ≤ N := by exact_mod_cast h
    nlinarith

example := n1_stevilo.2 1 one_pos

/-- Naloga 1, odgovor (c): tabela z 71 podintervali korak zagotovi napako največ 10⁻⁴ na vsakem podintervalu.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-1-odgovor
besedilo: »tabela potrebuje $71$ podintervalov oziroma $72$ vrednosti.« -/
theorem n1_odgovor : (71 + 1 = 72) ∧ ∀ i : ℕ, i < 71 → ∀ x ∈ Icc (1 + i * (2 / 71 : ℝ)) (1 + i * (2 / 71) + 2 / 71),
    |Real.log x - lin (1 + i * (2 / 71)) (1 + i * (2 / 71) + 2 / 71) (Real.log (1 + i * (2 / 71))) (Real.log (1 + i * (2 / 71) + 2 / 71)) x| ≤ 10⁻¹ ^ 4 := by
  refine ⟨rfl, fun i _ x hx => ?_⟩
  have h0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  have h1 : (1 : ℝ) ≤ 1 + i * (2 / 71) := by linarith [mul_nonneg h0 (by norm_num : (0 : ℝ) ≤ 2 / 71)]
  refine (ocena_lin Real.log (1 + i * (2 / 71)) (2 / 71) 1 (by norm_num) (log_gl (by linarith) 2) (fun t ht => ?_) x hx).trans (by norm_num)
  have ht1 : 1 ≤ t := h1.trans ht.1
  rw [log_odvW (by linarith) (by linarith) 1 ht, n1_M2.1, abs_neg, abs_of_nonneg (by positivity), div_le_one (by positivity)]
  exact one_le_pow₀ ht1

example := n1_odgovor.2 0 (by norm_num) 1 (by norm_num)

/-- Naloga 2 (a), korak 1: vsote potenc.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-vsote
besedilo: »Zaradi simetričnih $x_i$ sta $\sum x_i = 0$ in $\sum x_i^3 = 0$; poleg tega je $\sum x_i^2 = 10$ in $\sum x_i^4 = 34$.« -/
theorem n2_vsote : ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i = 0 ∧ ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i ^ 3 = 0 ∧ ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i ^ 2 = 10 ∧ ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i ^ 4 = 34 := by
  simp [Fin.sum_univ_five]; norm_num

/-- Naloga 2 (a), korak 2: desne strani.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-desne
besedilo: »$\sum y_i = 5{,}52$; $\sum x_i y_i = 0{,}07$; $\sum x_i^2 y_i = 10{,}35$.« -/
theorem n2_desne : ∑ i, (![0.99, 1.15, 1.20, 1.16, 1.02] : Fin 5 → ℝ) i = 5.52 ∧ ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i * (![0.99, 1.15, 1.20, 1.16, 1.02] : Fin 5 → ℝ) i = 0.07 ∧
    ∑ i, (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) i ^ 2 * (![0.99, 1.15, 1.20, 1.16, 1.02] : Fin 5 → ℝ) i = 10.35 := by
  simp [Fin.sum_univ_five]; norm_num

/-- Naloga 2 (a), korak 3: normalni sistem.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-sistem
besedilo: »enačba $5c_0 + 10c_2 = 5{,}52$, enačba $10c_1 = 0{,}07$ in enačba $10c_0 + 34c_2 = 10{,}35$.« -/
theorem n2_sistem (c₀ c₁ c₂ : ℝ) : NS₂ ![-2, -1, 0, 1, 2] ![0.99, 1.15, 1.20, 1.16, 1.02] c₀ c₁ c₂ ↔ 5 * c₀ + 10 * c₂ = 5.52 ∧ 10 * c₁ = 0.07 ∧ 10 * c₀ + 34 * c₂ = 10.35 := by
  simp only [NS₂, Fin.sum_univ_five]; simp
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Naloga 2 (a), korak 4: rešitev sistema (edina).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-resitev
besedilo: »dobimo enačbo $14c_2 = -0{,}69$, zato $c_2 \approx -0{,}04929$. Nato je $c_0 = \frac{5{,}52 + 0{,}4929}{5} \approx 1{,}2026$.« -/
theorem n2_resitev (c₀ c₁ c₂ : ℝ) : (5 * c₀ + 10 * c₂ = 5.52 ∧ 10 * c₁ = 0.07 ∧ 10 * c₀ + 34 * c₂ = 10.35 ↔ c₀ = (5.52 + 6.9 / 14) / 5 ∧ c₁ = 0.007 ∧ 14 * c₂ = -0.69) ∧
    |(-0.69 / 14 : ℝ) - -0.04929| < 0.000005 ∧ |((5.52 + 0.4929) / 5 : ℝ) - 1.2026| < 0.00005 ∧ |((5.52 + 6.9 / 14) / 5 : ℝ) - 1.2026| < 0.00005 := by
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩, fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩⟩, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Naloga 2 (b): koeficient pri x² in težni pospešek.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-pospesek
besedilo: »je $c_2 = -\frac{1}{2} g \cdot 0{,}01$, torej $g = -200\,c_2 \approx 9{,}86\,\mathrm{m/s^2}$.« -/
theorem n2_pospesek : (∀ y₀ v₀ g c₀ c₁ c₂ : ℝ, (∀ x : ℝ, y₀ + v₀ * (0.1 * x) - 1 / 2 * g * (0.1 * x) ^ 2 = c₀ + c₁ * x + c₂ * x ^ 2) →
      c₂ = -(1 / 2) * g * 0.01 ∧ g = -200 * c₂) ∧ |(-200 * (-0.69 / 14) : ℝ) - 9.86| < 0.005 := by
  refine ⟨fun y₀ v₀ g c₀ c₁ c₂ h => ?_, by norm_num [abs_lt]⟩
  have a := h 0; have b := h 1; have c := h (-1)
  norm_num at a b c
  constructor <;> linarith

example := n2_pospesek.1 0 0 0 0 0 0 (by simp)

/-- Naloga 2 (c), korak 6: ostanki parabole in vsota njihovih kvadratov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-ostanki
besedilo: »Ostanki so približno $-0{,}0014$; $0{,}0037$; $-0{,}0026$; $-0{,}0003$; $0{,}0006$ (m). Vsota njihovih kvadratov je $S \approx 2{,}3 \cdot 10^{-5}\,\mathrm{m^2}$.« -/
theorem n2_ostanki : |(0.99 - ((5.52 + 6.9 / 14) / 5 + 0.007 * (-2) + -0.69 / 14 * (-2) ^ 2) : ℝ) - -0.0014| < 0.00005 ∧
    |(1.15 - ((5.52 + 6.9 / 14) / 5 + 0.007 * (-1) + -0.69 / 14 * (-1) ^ 2) : ℝ) - 0.0037| < 0.00005 ∧
    |(1.20 - ((5.52 + 6.9 / 14) / 5 + 0.007 * 0 + -0.69 / 14 * 0 ^ 2) : ℝ) - -0.0026| < 0.00005 ∧
    |(1.16 - ((5.52 + 6.9 / 14) / 5 + 0.007 * 1 + -0.69 / 14 * 1 ^ 2) : ℝ) - -0.0003| < 0.00005 ∧
    |(1.02 - ((5.52 + 6.9 / 14) / 5 + 0.007 * 2 + -0.69 / 14 * 2 ^ 2) : ℝ) - 0.0006| < 0.00005 ∧
    |S₂ (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) ![0.99, 1.15, 1.20, 1.16, 1.02] ((5.52 + 6.9 / 14) / 5) 0.007 (-0.69 / 14) - 2.3 * 10⁻¹ ^ 5| < 0.05 * 10⁻¹ ^ 5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first | (norm_num [abs_lt]; done) | (simp [S₂, Fin.sum_univ_five]; norm_num [abs_lt])

/-- Naloga 2 (c), korak 7: najboljša premica, njeni ostanki in primerjava vsot.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-premica
besedilo: »Njeni ostanki so $-0{,}100$; $0{,}053$; $0{,}096$; $0{,}049$; $-0{,}098$, vsota kvadratov pa $0{,}034\,\mathrm{m^2}$, približno $1500$-krat večja.« -/
theorem n2_premica : (NS (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) ![0.99, 1.15, 1.20, 1.16, 1.02] 1.104 0.007 ∧ (5.52 / 5 : ℝ) = 1.104) ∧
    ((0.99 - (1.104 + 0.007 * (-2)) : ℝ) = -0.100 ∧ (1.15 - (1.104 + 0.007 * (-1)) : ℝ) = 0.053 ∧ (1.20 - (1.104 + 0.007 * 0) : ℝ) = 0.096 ∧
      (1.16 - (1.104 + 0.007 * 1) : ℝ) = 0.049 ∧ (1.02 - (1.104 + 0.007 * 2) : ℝ) = -0.098) ∧
    |S (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) ![0.99, 1.15, 1.20, 1.16, 1.02] 1.104 0.007 - 0.034| < 0.0005 ∧
    |S (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) ![0.99, 1.15, 1.20, 1.16, 1.02] 1.104 0.007 / S₂ (![-2, -1, 0, 1, 2] : Fin 5 → ℝ) ![0.99, 1.15, 1.20, 1.16, 1.02] ((5.52 + 6.9 / 14) / 5) 0.007 (-0.69 / 14) - 1500| < 50 := by
  refine ⟨⟨by simp [NS, Fin.sum_univ_five]; norm_num, by norm_num⟩, by norm_num, ?_, ?_⟩
  · simp [S, Fin.sum_univ_five]; norm_num [abs_lt]
  · simp [S, S₂, Fin.sum_univ_five]; norm_num [abs_lt]

/-- Naloga 2, odgovor: odstopanje od tabelirane vrednosti.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-2-odgovor
besedilo: »kar je $0{,}5\,\%$ nad tabelirano vrednostjo $9{,}81\,\mathrm{m/s^2}$.« -/
theorem n2_odgovor : |((9.86 - 9.81) / 9.81 * 100 : ℝ) - 0.5| < 0.05 := by norm_num [abs_lt]

/-- Naloga 3 (a): polinom stopnje največ 7 zadene vseh osem meritev, vsota kvadratov je 0 za poljubne vrednosti.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#naloga-3-osem-dni
besedilo: »zato je $n = 7$ in polinom največ sedme stopnje zadene vseh osem meritev.« -/
theorem n3 (v : Fin (7 + 1) → ℝ) (hv : Function.Injective v) (y : Fin (7 + 1) → ℝ) :
    (P v y).natDegree ≤ 7 ∧ (∀ i, (P v y).eval (v i) = y i) ∧ ∑ i, (y i - (P v y).eval (v i)) ^ 2 = 0 :=
  have h := fun i => (v_vozlih v y hv i).2.2
  ⟨(stopnja v y hv).2, h, Finset.sum_eq_zero fun i _ => by rw [h i]; ring⟩

example := n3 (fun i => ((i : ℕ) : ℝ)) (fun _ _ h => Fin.ext (Nat.cast_injective (R := ℝ) h)) 0

/-- Korak za korakom 1.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-stevec
besedilo: »Števec: $4 \cdot 47 - 10 \cdot 16 = 28$.« -/
theorem d_stevec : 1 * 2 + 2 * 3 + 3 * 5 + 4 * 6 = 47 ∧ 2 + 3 + 5 + 6 = 16 ∧ 4 * 47 - 10 * 16 = 28 := by norm_num

/-- Korak za korakom 2.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-imenovalec
besedilo: »Imenovalec: $4 \cdot 30 - 10^2 = 20$.« -/
theorem d_imenovalec : 4 * 30 - 10 ^ 2 = 20 := by norm_num

/-- Korak za korakom 3.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-naklon
besedilo: »Naklon: $c_1 = \frac{28}{20} = 1{,}4$ (milimetra na kilonewton).« -/
theorem d_naklon : k₁ (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] = 28 / 20 ∧ (28 / 20 : ℝ) = 1.4 := by
  refine ⟨?_, by norm_num⟩
  simp [k₁, Fin.sum_univ_four]; norm_num

/-- Korak za korakom 4.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-zacetna
besedilo: »Začetna vrednost: $c_0 = \frac{16 - 1{,}4 \cdot 10}{4} = 0{,}5$ (mm).« -/
theorem d_zacetna : k₀ (![1, 2, 3, 4] : Fin 4 → ℝ) ![2, 3, 5, 6] = (16 - 1.4 * 10) / 4 ∧ ((16 - 1.4 * 10) / 4 : ℝ) = 0.5 := by
  refine ⟨?_, by norm_num⟩
  rw [k₀, d_naklon.1]; simp [Fin.sum_univ_four]; norm_num

/-- Korak za korakom, preizkus z ostanki.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-ostanki
besedilo: »Premica napove $1{,}9$; $3{,}3$; $4{,}7$; $6{,}1$. Ostanki so $0{,}1$; $-0{,}3$; $0{,}3$; $-0{,}1$.« -/
theorem d_ostanki : ((0.5 + 1.4 * 1 : ℝ) = 1.9 ∧ (0.5 + 1.4 * 2 : ℝ) = 3.3 ∧ (0.5 + 1.4 * 3 : ℝ) = 4.7 ∧ (0.5 + 1.4 * 4 : ℝ) = 6.1) ∧
    (2 - 1.9 : ℝ) = 0.1 ∧ (3 - 3.3 : ℝ) = -0.3 ∧ (5 - 4.7 : ℝ) = 0.3 ∧ (6 - 6.1 : ℝ) = -0.1 := by norm_num

/-- Korak za korakom, vsoti ostankov in kvadratov.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-vsota
besedilo: »Njihova vsota je $0$, vsota kvadratov pa $0{,}01 + 0{,}09 + 0{,}09 + 0{,}01 = 0{,}2$.« -/
theorem d_vsota : (0.1 + -0.3 + 0.3 + -0.1 : ℝ) = 0 ∧ (0.1 ^ 2 + (-0.3) ^ 2 + 0.3 ^ 2 + (-0.1) ^ 2 : ℝ) = 0.01 + 0.09 + 0.09 + 0.01 ∧ (0.01 + 0.09 + 0.09 + 0.01 : ℝ) = 0.2 := by norm_num

/-- Korak za korakom, točka povprečij.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#tabela-povprecji
besedilo: »Točka povprečij $(2{,}5; 4)$ leži na premici, saj je $0{,}5 + 1{,}4 \cdot 2{,}5 = 4$.« -/
theorem d_povprecji : (10 / 4 : ℝ) = 2.5 ∧ (16 / 4 : ℝ) = 4 ∧ (0.5 + 1.4 * 2.5 : ℝ) = 4 := by norm_num

/-- Kviz 1: števec in imenovalec vsakega faktorja sta v svojem vozlu enaka, zato je L_i(x_i) = 1.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-1-vozel
besedilo: »To velja vedno: v $x_i$ sta števec in imenovalec vsakega faktorja enaka.« -/
theorem kviz_1_a {n : ℕ} (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) (i : Fin (n + 1)) : (L v i).eval (v i) = 1 ∧ ∀ j ≠ i, (v i - v j) / (v i - v j) = 1 :=
  ⟨(v_vozlih v 0 hv i).2.1, fun _ hj => div_self (sub_ne_zero.mpr fun h => hj (hv h).symm)⟩

example := kviz_1_a (![0, 1]) (inj2 zero_ne_one) 0
example := (kviz_1_a (![0, 1]) (inj2 zero_ne_one) 0).2 1 (by decide)

/-- Kviz 1: v drugih vozlih je L_i enak 0.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-1-drugi-vozli
besedilo: »To velja vedno: v vozlu $x_j$ je faktor $x - x_j$ enak nič.« -/
theorem kviz_1_b {n : ℕ} (v : Fin (n + 1) → ℝ) (i j : Fin (n + 1)) (hij : j ≠ i) : v j - v j = 0 ∧ (L v i).eval (v j) = 0 :=
  ⟨sub_self _, Lagrange.eval_basis_of_ne hij.symm (Finset.mem_univ j)⟩

example := kviz_1_b (![0, 1]) 0 1 (by decide)

/-- Kviz 1: vsota interpolira konstantne podatke 1.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-1-vsota
besedilo: »To velja vedno: vsota interpolira podatke, ki so vsi enaki $1$, torej je konstanta $1$.« -/
theorem kviz_1_c {n : ℕ} (v : Fin (n + 1) → ℝ) (hv : Function.Injective v) : ∑ i, L v i = 1 := (vsota_interpolant v hv).1.trans (vsota_interpolant v hv).2

example := kviz_1_c (![0, 1]) (inj2 zero_ne_one)

/-- Kviz 1, razlaga: pri dveh vozlih sta uteži med vozloma med 0 in 1, pri treh je lahko utež negativna (x = 3 leži med vozloma 2 in 5).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-1
besedilo: »Že pri treh je lahko utež negativna, na primer $L_0(3) = -\frac{1}{2}$ v Primeru 2.« -/
theorem kviz_1 : (∀ a b x : ℝ, a < b → x ∈ Icc a b → (L ![a, b] (0 : Fin (1 + 1))).eval x ∈ Icc (0 : ℝ) 1 ∧ (L ![a, b] (1 : Fin (1 + 1))).eval x ∈ Icc (0 : ℝ) 1) ∧
    (L ![1, 2, 5] (0 : Fin (2 + 1))).eval 3 = -(1 / 2) ∧ (-(1 / 2) : ℝ) < 0 := by
  refine ⟨fun a b x hab hx => ?_, p2_utezi.1.1.trans p2_utezi.1.2, by norm_num⟩
  have h : 0 < b - a := sub_pos.mpr hab
  have h1 := hx.1; have h2 := hx.2
  have e0 : (L ![a, b] (0 : Fin (1 + 1))).eval x = (b - x) / (b - a) := by simp [Lv, p2]; rw [← neg_div_neg_eq, neg_sub, neg_sub]
  have e1 : (L ![a, b] (1 : Fin (1 + 1))).eval x = (x - a) / (b - a) := by simp [Lv, p2]
  rw [e0, e1]
  exact ⟨⟨div_nonneg (by linarith) h.le, (div_le_one h).mpr (by linarith)⟩, div_nonneg (by linarith) h.le, (div_le_one h).mpr (by linarith)⟩

example := kviz_1.1 0 1 0 one_pos (by norm_num)

/-- Kviz 2: linearna interpolacija med zadnjima vozloma da 5.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-2-linearna
besedilo: »To je linearna interpolacija med zadnjima vozloma.« -/
theorem kviz_2_a : lin 1 3 5 5 2 = 5 := by norm_num [lin]

/-- Kviz 2: izgubljeni minus da približno 7,33.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-2-minus
besedilo: »$(2-1)(2-3)$ je $-1$, zato je $L_0(2) = -\frac{1}{3}$.« -/
theorem kviz_2_b : ((2 - 1) * (2 - 3) : ℝ) = -1 ∧ (L ![0, 1, 3] (0 : Fin (2 + 1))).eval 2 = -(1 / 3) ∧ |(2 * (1 / 3) + 5 + 5 / 3 : ℝ) - 7.33| < 0.005 := by
  rw [(tri 0 1 3 2).1]; norm_num [abs_lt]

/-- Kviz 2, razlaga.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-2
besedilo: »$L_0(2) = -\frac{1}{3}$, $L_1(2) = 1$, $L_2(2) = \frac{1}{3}$, zato je $p(2) = -\frac{2}{3} + 5 + \frac{5}{3} = 6$.« -/
theorem kviz_2 : ((L ![0, 1, 3] (0 : Fin (2 + 1))).eval 2 = -(1 / 3) ∧ (L ![0, 1, 3] (1 : Fin (2 + 1))).eval 2 = 1 ∧ (L ![0, 1, 3] (2 : Fin (2 + 1))).eval 2 = 1 / 3) ∧
    (P ![0, 1, 3] ![2, 5, 5]).eval 2 = -(2 / 3) + 5 + 5 / 3 ∧ (-(2 / 3) + 5 + 5 / 3 : ℝ) = 6 := by
  rw [triP, (tri 0 1 3 2).1, (tri 0 1 3 2).2.1, (tri 0 1 3 2).2.2]; norm_num

/-- Kviz 3, razlaga: kvadriranje.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-3
besedilo: »Desetkrat večji ostanek prispeva k $S$ stokrat več.« -/
theorem kviz_3 (r : ℝ) : (10 * r) ^ 2 = 100 * r ^ 2 := by ring

/-- Kviz 4: vsote.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-4-vsote
besedilo: »Vsote so pravilne: $0 + 4 + 16 = 20$ in $0 + 8 + 36 = 44$.« -/
theorem kviz_4_a : 0 + 2 + 4 = 6 ∧ 1 + 4 + 9 = 14 ∧ (0 ^ 2 + 2 ^ 2 + 4 ^ 2 = 0 + 4 + 16 ∧ 0 + 4 + 16 = 20) ∧ 0 * 1 + 2 * 4 + 4 * 9 = 0 + 8 + 36 ∧ 0 + 8 + 36 = 44 := by norm_num

/-- Kviz 4: števec naklona.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-4-stevec
besedilo: »Števec $N\sum x_i y_i - \sum x_i \sum y_i$ je izračunan pravilno.« -/
theorem kviz_4_b : 3 * 44 - 6 * 14 = 48 := by norm_num

/-- Kviz 4: začetna vrednost za te meritve.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-4-c0
besedilo: »iz prve normalne enačbe sledi $c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$.« -/
theorem kviz_4_c (c₀ c₁ : ℝ) (h : NS (![0, 2, 4] : Fin 3 → ℝ) ![1, 4, 9] c₀ c₁) : c₀ = (14 - 6 * c₁) / 3 := by
  have := h.1
  simp [Fin.sum_univ_three] at this; linarith

example := kviz_4_c (2 / 3) 2 (by simp [NS, Fin.sum_univ_three]; norm_num)

/-- Kviz 4, razlaga.
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-4
besedilo: »Imenovalec je $60 - 36 = 24$, naklon pa $c_1 = \frac{48}{24} = 2$.« -/
theorem kviz_4 : 3 * 20 - 6 ^ 2 = 60 - 36 ∧ 60 - 36 = 24 ∧ k₁ (![0, 2, 4] : Fin 3 → ℝ) ![1, 4, 9] = 48 / 24 ∧ (48 / 24 : ℝ) = 2 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  simp [k₁, Fin.sum_univ_three]; norm_num

/-- Kviz 5, korak 4 in razlaga: časovna konstanta iz naklona (c₁ = −1/τ).
trditev: UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija#kviz-5
besedilo: »Časovna konstanta sledi šele iz naklona, preverjanje pa potrebuje končni model.« -/
theorem kviz_5 (τ c₁ : ℝ) (h : c₁ = -(1 / τ)) : τ = -(1 / c₁) := by rw [h]; simp

example := kviz_5 1 (-1) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_NUMVAR.InterpolacijaInAproksimacija
