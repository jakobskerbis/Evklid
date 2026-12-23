/-
vir: content/lessons/MAT-SS-3/graf-polinoma.md
sha256: 8cac40e4f6641bcfb9520a6ce4e29aff6e0c785b4156396403a7496377f4f279
Model: stopnja ničle je `rootMultiplicity`; »seka / dotakne se« je menjava / ohranitev predznaka ob ničli (`stopnja_nicle`), v
Primeru 3 deljivost s faktorjem (x − c) oz. (x − c)². »p(x) ≈ aₙxⁿ« je asimptotska enakovrednost (količnik gre proti 1) na obeh koncih,
kraka sta limiti v ±∞. Decimalna števila so točna (ℝ), npr. −0,04 kot `-0.04 : ℝ`; »≈« je meja na polovico zadnjega mesta. Enote
(°C, h, cm, mg/l) so izpuščene.
Ni v Leanu: simulacija »Graf polinoma: ničle in njihova stopnja«, risba in besedni opisi skic (Primer 1 korak 6, Naloga 2 b »skica«,
delfin, črka U); postopek skice in sestavljanja modela (navodila); presoje smiselnosti modelov (»jezero ne bo naraščalo v nedogled«,
»brez nove tablete«; dokazano je le, da funkcija raste oz. gre v +∞); »pri stopnji 3 ali več se graf ob ničli splošči« (opis oblike);
»graf stopnje n ima največ n − 1 obratov« (lekcija napove dokaz pri odvodih); definicija modela T(t) v uvodu, besedila nalog,
vprašanja in ponujeni odgovori, točkovanje.
-/
module

public import Mathlib
public section
namespace Evklid.Lekcije.MAT_SS_3.GrafPolinoma

open Polynomial Filter
/-! ## Splošna pravila -/

/-- Razlaga 2: graf polinoma je neprekinjen, zato je na intervalu brez ničel predznak stalen (poljubni točki `x`, `y` z intervala dasta
vrednosti istega predznaka, torej zadošča ena testna točka).
trditev: MAT-SS-3/graf-polinoma#predznak-stalen
besedilo: »Zato ima polinom na vsakem intervalu med sosednjima ničlama en sam predznak. Za vsak interval zadošča ena testna točka.« -/
theorem predznak_stalen (p : ℝ[X]) (a b : ℝ) (h : ∀ x ∈ Set.Ioo a b, p.eval x ≠ 0) (x y : ℝ) (hx : x ∈ Set.Ioo a b) (hy :
    y ∈ Set.Ioo a b) : 0 < p.eval x * p.eval y := by
  by_contra hn
  have h0 : (0:ℝ) ∈ Set.uIcc (p.eval x) (p.eval y) := by
    rw [Set.mem_uIcc]
    rcases mul_nonpos_iff.mp (not_lt.mp hn) with ⟨a, b⟩ | ⟨a, b⟩
    exacts [Or.inr ⟨b, a⟩, Or.inl ⟨a, b⟩]
  obtain ⟨z, hz, hz0⟩ := intermediate_value_uIcc (p.continuous.continuousOn) h0
  exact h z (Set.ordConnected_Ioo.uIcc_subset hx hy hz) hz0

/-- Razlaga 3, Bolj natančno in Ustno vprašanje 1: če je `p(x) = (x − c)ᵏ s(x)` in `s(c) ≠ 0` (ničla stopnje `k`), ima `s` blizu `c`
predznak `s(c)`; pri sodem `k` ima `p` na obeh straneh `c` isti predznak (graf se osi dotakne), pri lihem `k` se predznak zamenja (graf
os seka). Produkt s `s(c)` meri, ali ima `p(x)` predznak `s(c)`.
trditev: MAT-SS-3/graf-polinoma#stopnja-nicle
besedilo: »Če je $c$ ničla stopnje $k$, je $p(x) = (x - c)^k s(x)$, kjer je $s(c) \ne 0$. Blizu $c$ polinom $s$ nima ničel, zato ima povsod tam isti predznak kot $s(c)$. Predznak $p$ se torej zamenja natanko takrat, ko se zamenja predznak $(x - c)^k$, to pa je pri lihem $k$.« -/
theorem stopnja_nicle (s : ℝ[X]) (c : ℝ) (k : ℕ) (hs : s.eval c ≠ 0) :
    ∃ δ > 0, ∀ x, |x - c| < δ → x ≠ c →
      (Even k → 0 < (x - c) ^ k * s.eval x * s.eval c) ∧
      (Odd k → (x < c → (x - c) ^ k * s.eval x * s.eval c < 0) ∧
        (c < x → 0 < (x - c) ^ k * s.eval x * s.eval c)) := by
  have hcont : Continuous fun x => s.eval x * s.eval c := s.continuous.mul continuous_const
  have hpos : 0 < s.eval c * s.eval c := mul_self_pos.mpr hs
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuous_iff.mp hcont c _ hpos
  refine ⟨δ, hδ, fun x hx hxc => ?_⟩
  have hsx : 0 < s.eval x * s.eval c := by
    have := hδ' x (by rwa [Real.dist_eq])
    rw [Real.dist_eq] at this
    linarith [(abs_lt.mp this).1]
  simp only [mul_assoc]
  refine ⟨fun hk => mul_pos (hk.pow_pos (sub_ne_zero.mpr hxc)) hsx, fun hk => ⟨fun h => ?_, fun h => ?_⟩⟩
  · exact mul_neg_of_neg_of_pos (hk.pow_neg (sub_neg.mpr h)) hsx
  · exact mul_pos (pow_pos (sub_pos.mpr h) k) hsx
/-- Predpostavke trditve `stopnja_nicle` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := stopnja_nicle (hs := (show (1 : ℝ[X]).eval 0 ≠ 0 by simp))

/-- Razlaga 3, obrat (Primer 3, Naloga 3 a): če `p(x) = (x − c)ᵏ s(x)` (`s(c) ≠ 0`) blizu `c` levo in desno od `c` nima nasprotnih
predznakov (graf se osi le dotakne), je stopnja ničle `k` soda.
trditev: MAT-SS-3/graf-polinoma#dotik-soda-stopnja
besedilo: »Dotik pomeni sodo stopnjo, najmanjša je $2$« -/
theorem dotik_soda_stopnja (s : ℝ[X]) (c : ℝ) (k : ℕ) (hs : s.eval c ≠ 0)
    (h : ∃ δ > 0, ∀ x y, c - δ < x → x < c → c < y → y < c + δ →
      0 < ((x - c) ^ k * s.eval x) * ((y - c) ^ k * s.eval y)) : Even k := by
  by_contra hk
  have hk' := Nat.not_even_iff_odd.mp hk
  obtain ⟨δ, hδ, hp⟩ := h
  obtain ⟨ε, hε, he⟩ := stopnja_nicle s c k hs
  have hm : 0 < min δ ε / 2 := by positivity
  have hmδ : min δ ε / 2 < δ := by linarith [min_le_left δ ε]
  have hmε : min δ ε / 2 < ε := by linarith [min_le_right δ ε]
  set m := min δ ε / 2
  have h1 := ((he (c - m) (by rw [abs_lt]; constructor <;> linarith) (by linarith)).2 hk').1 (by linarith)
  have h2 := ((he (c + m) (by rw [abs_lt]; constructor <;> linarith) (by linarith)).2 hk').2 (by linarith)
  have h3 := hp (c - m) (c + m) (by linarith) (by linarith) (by linarith) (by linarith)
  nlinarith [mul_neg_of_neg_of_pos h1 h2, mul_nonneg h3.le (sq_nonneg (s.eval c))]
/-- Predpostavke trditve `dotik_soda_stopnja` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ[X]).eval 0 ≠ 0 ∧ ∃ δ > (0:ℝ), ∀ x y : ℝ, 0 - δ < x → x < 0 → 0 < y → y < 0 + δ → 0 < ((x - 0) ^ 2 * (1 : ℝ[X]).eval x) * ((y - 0) ^ 2 * (1 : ℝ[X]).eval y) := by
    refine ⟨by simp, 1, one_pos, fun x y _ hx hy _ => ?_⟩
    simp only [eval_one, mul_one, sub_zero]
    exact mul_pos (by nlinarith) (by nlinarith)
  dotik_soda_stopnja (hs := w.1) (h := w.2)

/-- Pomožna trditev: produkt `(x − x₁)^k₁ (x − x₂)^k₂ ⋯` je moničen polinom stopnje `k₁ + k₂ + ⋯`.
pomozno -/
theorem razcep_monicen (l : List (ℝ × ℕ)) : (l.map fun (e : ℝ × ℕ) => (X - C e.1) ^ e.2).prod.Monic ∧ (l.map fun (e :
    ℝ × ℕ) => (X - C e.1) ^ e.2).prod.natDegree = (l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    have hm : ((X - C e.1) ^ e.2).Monic := (monic_X_sub_C _).pow _
    refine ⟨hm.mul ih.1, ?_⟩
    rw [hm.natDegree_mul ih.1, ih.2, natDegree_pow, natDegree_X_sub_C, mul_one]

/-- Razlaga 4: polinom `a (x − x₁)^k₁ (x − x₂)^k₂ ⋯` (`a ≠ 0`) ima stopnjo `k₁ + k₂ + ⋯` in vodilni koeficient `a`.
trditev: MAT-SS-3/graf-polinoma#stopnja-iz-razcepa
besedilo: »4. Stopnja polinoma iz razcepa.** Če vse oklepaje zmnožiš, dobiš vodilni člen $a\,x^{k_1 + k_2 + \dots}$. Stopnja polinoma je zato vsota stopenj vseh ničel (kadar je razcepljen na same linearne faktorje), vodilni koeficient pa je število $a$ pred oklepaji.« -/
theorem stopnja_iz_razcepa (a : ℝ) (ha : a ≠ 0) (l : List (ℝ × ℕ)) : (C a * (l.map fun (e :
    ℝ × ℕ) => (X - C e.1) ^ e.2).prod).natDegree = (l.map Prod.snd).sum ∧ (C a * (l.map fun (e :
    ℝ × ℕ) => (X - C e.1) ^ e.2).prod).leadingCoeff = a := by
  obtain ⟨hm, hd⟩ := razcep_monicen l
  refine ⟨by rw [natDegree_C_mul ha, hd], ?_⟩
  rw [leadingCoeff_mul, leadingCoeff_C, hm.leadingCoeff, mul_one]
/-- Predpostavke trditve `stopnja_iz_razcepa` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := stopnja_iz_razcepa (ha := (one_ne_zero : (1:ℝ) ≠ 0))

/-- Razlaga 3 in Povzetek: v razcepu a(x − x₁)^k₁(x − x₂)^k₂⋯ z različnimi x₁, x₂, … (množica `s`, stopnje `k`) je xᵢ ničla stopnje kᵢ;
drugih ničel ni.
trditev: MAT-SS-3/graf-polinoma#razcep-stopnje-nicel
besedilo: »$p(x) = a\,(x - x_1)^{k_1}(x - x_2)^{k_2}\cdots$« -/
theorem razcep_stopnje_nicel (a : ℝ) (ha : a ≠ 0) (s : Finset ℝ) (k : ℝ → ℕ) (p : ℝ[X]) (hp : p = C a * ∏ x ∈ s, (X - C x) ^ k x) :
    (∀ x : ℝ, p.eval x = a * ∏ y ∈ s, (x - y) ^ k y) ∧ (∀ x ∈ s, rootMultiplicity x p = k x) ∧ ∀ x : ℝ, p.eval x = 0 → x ∈ s := by
  classical
  have hv : ∀ x : ℝ, p.eval x = a * ∏ y ∈ s, (x - y) ^ k y := fun x => by simp [hp, eval_prod]
  refine ⟨hv, fun x hx => ?_, fun x hx => ?_⟩
  · have e : p = (X - C x) ^ k x * (C a * ∏ y ∈ s.erase x, (X - C y) ^ k y) := by
      rw [hp, ← Finset.mul_prod_erase s _ hx]; ring
    have hg : (C a * ∏ y ∈ s.erase x, (X - C y) ^ k y).eval x ≠ 0 := by
      simp only [eval_mul, eval_C, eval_prod, eval_pow, eval_sub, eval_X]
      refine mul_ne_zero ha (Finset.prod_ne_zero_iff.mpr fun y hy => pow_ne_zero _ (sub_ne_zero.mpr ?_))
      exact (Finset.ne_of_mem_erase hy).symm
    have h0 : (C a * ∏ y ∈ s.erase x, (X - C y) ^ k y) ≠ 0 := by intro h; rw [h] at hg; simp at hg
    rw [e, rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero x)) h0),
      rootMultiplicity_X_sub_C_pow, rootMultiplicity_eq_zero hg, add_zero]
  · rw [hv] at hx
    obtain ⟨y, hy, h⟩ := Finset.prod_eq_zero_iff.mp ((mul_eq_zero.mp hx).resolve_left ha)
    have h0 : k y ≠ 0 := by intro h0; simp [h0] at h
    rwa [sub_eq_zero.mp ((pow_eq_zero_iff h0).mp h)]
/-- Predpostavke trditve `razcep_stopnje_nicel` se dajo izpolniti (−3·x(x − 2)², ničla 2 stopnje 2). -/
example := (razcep_stopnje_nicel (-3) (by norm_num) {0, 2} (fun x => if x = 2 then 2 else 1) _ rfl).2.1 2 (by simp)

/-- Pomožna trditev: obnašanje levega kraka `p` je obnašanje desnega kraka `p(−x)`.
pomozno -/
theorem levi_krak (p : ℝ[X]) (l : Filter ℝ) (h : Tendsto (fun y => (p.comp (-X)).eval y) atTop l) :
    Tendsto (fun x => p.eval x) atBot l := by
  have := h.comp tendsto_neg_atBot_atTop
  convert this using 1
  ext x
  simp [eval_comp]

/-- Razlaga 5 (tabela krakov) in Ustno vprašanje 2: za polinom stopnje `n ≥ 1` z vodilnim koeficientom `aₙ`: sod `n`, `aₙ > 0`: levo in
desno `+∞`; sod `n`, `aₙ < 0`: levo in desno `−∞`; lih `n`, `aₙ > 0`: levo `−∞`, desno `+∞`; lih `n`, `aₙ < 0`: levo `+∞`, desno `−∞`.
trditev: MAT-SS-3/graf-polinoma#kraka
besedilo: »| $n$ sod, $a_n > 0$ | $+\infty$ | $+\infty$ | | $n$ sod, $a_n < 0$ | $-\infty$ | $-\infty$ | | $n$ lih, $a_n > 0$ | $-\infty$ | $+\infty$ | | $n$ lih, $a_n < 0$ | $+\infty$ | $-\infty$ |« -/
theorem kraka (p : ℝ[X]) (hn : 0 < p.natDegree) :
    (Even p.natDegree → 0 < p.leadingCoeff →
      Tendsto (fun x => p.eval x) atBot atTop ∧ Tendsto (fun x => p.eval x) atTop atTop) ∧
    (Even p.natDegree → p.leadingCoeff < 0 →
      Tendsto (fun x => p.eval x) atBot atBot ∧ Tendsto (fun x => p.eval x) atTop atBot) ∧
    (Odd p.natDegree → 0 < p.leadingCoeff →
      Tendsto (fun x => p.eval x) atBot atBot ∧ Tendsto (fun x => p.eval x) atTop atTop) ∧
    (Odd p.natDegree → p.leadingCoeff < 0 →
      Tendsto (fun x => p.eval x) atBot atTop ∧ Tendsto (fun x => p.eval x) atTop atBot) := by
  have hd : 0 < p.degree := natDegree_pos_iff_degree_pos.mp hn
  have hdq : 0 < (p.comp (-X)).degree := by rw [degree_comp_neg_X]; exact hd
  have hlq := comp_neg_X_leadingCoeff_eq p
  refine ⟨fun he hl => ⟨levi_krak p _ ?_, p.tendsto_atTop_of_leadingCoeff_nonneg hd hl.le⟩,
    fun he hl => ⟨levi_krak p _ ?_, p.tendsto_atBot_of_leadingCoeff_nonpos hd hl.le⟩,
    fun ho hl => ⟨levi_krak p _ ?_, p.tendsto_atTop_of_leadingCoeff_nonneg hd hl.le⟩,
    fun ho hl => ⟨levi_krak p _ ?_, p.tendsto_atBot_of_leadingCoeff_nonpos hd hl.le⟩⟩
  · apply (p.comp (-X)).tendsto_atTop_of_leadingCoeff_nonneg hdq
    rw [hlq, he.neg_one_pow, one_mul]; exact hl.le
  · apply (p.comp (-X)).tendsto_atBot_of_leadingCoeff_nonpos hdq
    rw [hlq, he.neg_one_pow, one_mul]; exact hl.le
  · apply (p.comp (-X)).tendsto_atBot_of_leadingCoeff_nonpos hdq
    rw [hlq, ho.neg_one_pow]; linarith
  · apply (p.comp (-X)).tendsto_atTop_of_leadingCoeff_nonneg hdq
    rw [hlq, ho.neg_one_pow]; linarith
/-- Predpostavke trditve `kraka` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kraka (hn := (show 0 < (X : ℝ[X]).natDegree by simp))

/-- Razlaga 5, prva vrstica tabele: n ≥ 1 sod in aₙ > 0: levo +∞, desno +∞.
trditev: MAT-SS-3/graf-polinoma#krak-sod-poz
besedilo: »| $n$ sod, $a_n > 0$ | $+\infty$ | $+\infty$ |« -/
theorem krak_sod_poz (p : ℝ[X]) (hn : 0 < p.natDegree) (h : Even p.natDegree) (ha : 0 < p.leadingCoeff) :
    Tendsto (fun x => p.eval x) atBot atTop ∧ Tendsto (fun x => p.eval x) atTop atTop := (kraka p hn).1 h ha
/-- Predpostavke trditve `krak_sod_poz` se dajo izpolniti (x²). -/
example := krak_sod_poz (X ^ 2) (by simp) (by simp) (by simp)

/-- Razlaga 5, druga vrstica tabele: n ≥ 1 sod in aₙ < 0: levo −∞, desno −∞.
trditev: MAT-SS-3/graf-polinoma#krak-sod-neg
besedilo: »| $n$ sod, $a_n < 0$ | $-\infty$ | $-\infty$ |« -/
theorem krak_sod_neg (p : ℝ[X]) (hn : 0 < p.natDegree) (h : Even p.natDegree) (ha : p.leadingCoeff < 0) :
    Tendsto (fun x => p.eval x) atBot atBot ∧ Tendsto (fun x => p.eval x) atTop atBot := (kraka p hn).2.1 h ha
/-- Predpostavke trditve `krak_sod_neg` se dajo izpolniti (−x²). -/
example := krak_sod_neg (-X ^ 2) (by simp) (by simp) (by simp)

/-- Razlaga 5, tretja vrstica tabele: n lih in aₙ > 0: levo −∞, desno +∞.
trditev: MAT-SS-3/graf-polinoma#krak-lih-poz
besedilo: »| $n$ lih, $a_n > 0$ | $-\infty$ | $+\infty$ |« -/
theorem krak_lih_poz (p : ℝ[X]) (h : Odd p.natDegree) (ha : 0 < p.leadingCoeff) : Tendsto (fun x => p.eval x) atBot atBot ∧
    Tendsto (fun x => p.eval x) atTop atTop := (kraka p h.pos).2.2.1 h ha
/-- Predpostavke trditve `krak_lih_poz` se dajo izpolniti (x³). -/
example := krak_lih_poz (X ^ 3) (by simp; decide) (by simp)

/-- Razlaga 5, četrta vrstica tabele: n lih in aₙ < 0: levo +∞, desno −∞.
trditev: MAT-SS-3/graf-polinoma#krak-lih-neg
besedilo: »| $n$ lih, $a_n < 0$ | $+\infty$ | $-\infty$ |« -/
theorem krak_lih_neg (p : ℝ[X]) (h : Odd p.natDegree) (ha : p.leadingCoeff < 0) : Tendsto (fun x => p.eval x) atBot atTop ∧
    Tendsto (fun x => p.eval x) atTop atBot := (kraka p h.pos).2.2.2 h ha
/-- Predpostavke trditve `krak_lih_neg` se dajo izpolniti (−x³). -/
example := krak_lih_neg (-X ^ 3) (by simp; decide) (by simp)

/-- Razlaga 5: polinom p ≠ 0 daleč levo in daleč desno (za |x| > M) nima več ničel.
trditev: MAT-SS-3/graf-polinoma#dalec-ni-nicel
besedilo: »Daleč levo in daleč desno ni več ničel.« -/
theorem dalec_ni_nicel (p : ℝ[X]) (hp : p ≠ 0) : ∃ M : ℝ, ∀ x : ℝ, M < |x| → p.eval x ≠ 0 := by
  refine ⟨∑ r ∈ p.roots.toFinset, |r|, fun x hx h => ?_⟩
  have hm : x ∈ p.roots.toFinset := by simpa [hp] using h
  exact absurd (Finset.single_le_sum (f := fun r : ℝ => |r|) (fun r _ => abs_nonneg r) hm) (not_le.mpr hx)
/-- Predpostavke trditve `dalec_ni_nicel` se dajo izpolniti (x³). -/
example := dalec_ni_nicel (X ^ 3) (by simp)

/-- Razlaga 5 in Bolj natančno: za zelo velike `|x|` je `p(x) ≈ aₙ xⁿ` (asimptotska enakovrednost na obeh koncih: količnik gre proti
1).
trditev: MAT-SS-3/graf-polinoma#vodilni-clen-prevlada
besedilo: »$$p(x) \approx a_n x^n \quad \text{za zelo velike } |x|.$$« -/
theorem vodilni_clen_prevlada (p : ℝ[X]) : Asymptotics.IsEquivalent atTop (fun x => p.eval x) (fun x => p.leadingCoeff * x ^
    p.natDegree) ∧ Asymptotics.IsEquivalent atBot (fun x => p.eval x) (fun x => p.leadingCoeff * x ^ p.natDegree) :=
  ⟨p.isEquivalent_atTop_lead, p.isEquivalent_atBot_lead⟩

/-- Ustno vprašanje 2: za n ≥ 1 je p(x) ≈ aₙxⁿ na obeh koncih; aₙ > 0: desni krak v +∞, aₙ < 0: v −∞; pri sodem n gre levi krak v isto
smer kot desni, pri lihem v nasprotno.
trditev: MAT-SS-3/graf-polinoma#ustno2
besedilo: »Za zelo velike $|x|$ vodilni člen prevlada nad drugimi, zato je $p(x) \approx a_n x^n$. Predznak vodilnega koeficienta $a_n$ pove, kam gre desni krak: pri $a_n > 0$ v $+\infty$, pri $a_n < 0$ v $-\infty$. Pri sodi stopnji $n$ gre levi krak v isto smer kot desni. Pri lihi stopnji $n$ gre levi krak v nasprotno smer.« -/
theorem ustno2 (p : ℝ[X]) (hn : 0 < p.natDegree) :
    (Asymptotics.IsEquivalent atTop (fun x => p.eval x) (fun x => p.leadingCoeff * x ^ p.natDegree) ∧
      Asymptotics.IsEquivalent atBot (fun x => p.eval x) (fun x => p.leadingCoeff * x ^ p.natDegree)) ∧
    (0 < p.leadingCoeff → Tendsto (fun x => p.eval x) atTop atTop) ∧
    (p.leadingCoeff < 0 → Tendsto (fun x => p.eval x) atTop atBot) ∧
    (Even p.natDegree → (Tendsto (fun x => p.eval x) atTop atTop → Tendsto (fun x => p.eval x) atBot atTop) ∧
      (Tendsto (fun x => p.eval x) atTop atBot → Tendsto (fun x => p.eval x) atBot atBot)) ∧
    (Odd p.natDegree → (Tendsto (fun x => p.eval x) atTop atTop → Tendsto (fun x => p.eval x) atBot atBot) ∧
      (Tendsto (fun x => p.eval x) atTop atBot → Tendsto (fun x => p.eval x) atBot atTop)) := by
  have hd : 0 < p.degree := natDegree_pos_iff_degree_pos.mp hn
  have h0 : p.leadingCoeff ≠ 0 := by rw [Ne, leadingCoeff_eq_zero]; rintro rfl; simp at hn
  have hP : 0 < p.leadingCoeff → Tendsto (fun x => p.eval x) atTop atTop :=
    fun h => p.tendsto_atTop_of_leadingCoeff_nonneg hd h.le
  have hN : p.leadingCoeff < 0 → Tendsto (fun x => p.eval x) atTop atBot :=
    fun h => p.tendsto_atBot_of_leadingCoeff_nonpos hd h.le
  have hNP : ∀ f : ℝ → ℝ, Tendsto f atTop atTop → Tendsto f atTop atBot → False := fun f h1 h2 =>
    h1.not_tendsto disjoint_atTop_atBot h2
  have hp1 : Tendsto (fun x => p.eval x) atTop atTop → 0 < p.leadingCoeff :=
    fun h => (lt_or_gt_of_ne h0).resolve_left fun h' => hNP _ h (hN h')
  have hn1 : Tendsto (fun x => p.eval x) atTop atBot → p.leadingCoeff < 0 :=
    fun h => (lt_or_gt_of_ne h0).resolve_right fun h' => hNP _ (hP h') h
  exact ⟨vodilni_clen_prevlada p, hP, hN, fun he => ⟨fun h => ((kraka p hn).1 he (hp1 h)).1,
    fun h => ((kraka p hn).2.1 he (hn1 h)).1⟩, fun ho => ⟨fun h => ((kraka p hn).2.2.1 ho (hp1 h)).1,
    fun h => ((kraka p hn).2.2.2 ho (hn1 h)).1⟩⟩
/-- Predpostavke trditve `ustno2` se dajo izpolniti (x³: levi krak v −∞). -/
example := ((ustno2 (X ^ 3) (by simp)).2.2.2.2 (by simp; decide)).1 ((ustno2 (X ^ 3) (by simp)).2.1 (by simp))

/-- Bolj natančno: za x ≠ 0 je p(x) = aₙxⁿ(1 + aₙ₋₁/(aₙx) + … + a₀/(aₙxⁿ)).
trditev: MAT-SS-3/graf-polinoma#izpostavljen-vodilni
besedilo: »$$p(x) = a_n x^n \left(1 + \dfrac{a_{n-1}}{a_n x} + \dots + \dfrac{a_0}{a_n x^n}\right)$$« -/
theorem izpostavljen_vodilni (p : ℝ[X]) (hp : p ≠ 0) (x : ℝ) (hx : x ≠ 0) :
    p.eval x = p.leadingCoeff * x ^ p.natDegree *
      (1 + ∑ i ∈ Finset.range p.natDegree, p.coeff i / (p.leadingCoeff * x ^ (p.natDegree - i))) := by
  have h0 : p.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hp
  rw [eval_eq_sum_range, Finset.sum_range_succ, mul_add, mul_one, add_comm, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  have e : x ^ p.natDegree = x ^ i * x ^ (p.natDegree - i) := by
    rw [← pow_add, Nat.add_sub_cancel' (Finset.mem_range.mp hi).le]
  rw [e]; field_simp
/-- Predpostavke trditve `izpostavljen_vodilni` se dajo izpolniti (x² + 2 pri x = 3). -/
example := izpostavljen_vodilni (X ^ 2 + C 2) (X_pow_add_C_ne_zero (by norm_num) 2) 3 (by norm_num)

/-- Bolj natančno: vsak ulomek aᵢ/(aₙxⁿ⁻ⁱ) (i < n) gre proti 0, zato gre oklepaj 1 + ∑ … proti 1, ko gre x v +∞ ali v −∞.
trditev: MAT-SS-3/graf-polinoma#oklepaj-proti-1
besedilo: »Vsak ulomek v oklepaju ima v imenovalcu potenco $x$, zato gre proti $0$, ko $|x|$ raste. Oklepaj gre proti $1$ in $p(x)$ se obnaša kot $a_n x^n$.« -/
theorem oklepaj_proti_1 (p : ℝ[X]) (l : Filter ℝ) (hl : l = atTop ∨ l = atBot) :
    (∀ i < p.natDegree, Tendsto (fun x => p.coeff i / (p.leadingCoeff * x ^ (p.natDegree - i))) l (nhds 0)) ∧
    Tendsto (fun x => 1 + ∑ i ∈ Finset.range p.natDegree, p.coeff i / (p.leadingCoeff * x ^ (p.natDegree - i)))
      l (nhds 1) ∧ Asymptotics.IsEquivalent l (fun x => p.eval x) (fun x => p.leadingCoeff * x ^ p.natDegree) := by
  have hi : Tendsto (fun x : ℝ => x⁻¹) l (nhds 0) := by
    rcases hl with rfl | rfl
    exacts [tendsto_inv_atTop_zero, tendsto_inv_atBot_zero]
  have h : ∀ i < p.natDegree,
      Tendsto (fun x => p.coeff i / (p.leadingCoeff * x ^ (p.natDegree - i))) l (nhds 0) := fun i hin => by
    have h1 := (hi.pow (p.natDegree - i)).const_mul (p.coeff i / p.leadingCoeff)
    rw [zero_pow (by omega), mul_zero] at h1
    refine h1.congr fun x => ?_
    rw [inv_pow, ← div_eq_mul_inv, div_div]
  refine ⟨h, ?_, ?_⟩
  · have h2 := (tendsto_finsetSum (Finset.range p.natDegree) fun i hin => h i (Finset.mem_range.mp hin)).const_add 1
    simpa using h2
  · rcases hl with rfl | rfl
    exacts [(vodilni_clen_prevlada p).1, (vodilni_clen_prevlada p).2]
/-- Predpostavke trditve `oklepaj_proti_1` se dajo izpolniti (x² + 2, i = 0, x → −∞). -/
example := (oklepaj_proti_1 (X ^ 2 + C 2) atBot (Or.inr rfl)).1 0 (by rw [natDegree_X_pow_add_C]; norm_num)

/-- Razlaga 6 in Povzetek: graf seka os `y` v točki `(0, p(0))`, `p(0)` je prosti člen.
trditev: MAT-SS-3/graf-polinoma#presecisce-y
besedilo: »Presečišče z osjo $y$.** To je točka $(0, p(0))$, kjer je $p(0)$ prosti člen.« -/
theorem presecisce_y (p : ℝ[X]) : p.eval 0 = p.coeff 0 := (coeff_zero_eq_eval_zero p).symm

/-- Razlaga 8 in Preveri se 6: polinom stopnje največ `n` je določen z vrednostmi v `n + 1` različnih točkah.
trditev: MAT-SS-3/graf-polinoma#dolocen-s-tockami
besedilo: »Polinom stopnje $n$ ima $n + 1$ koeficientov, zato ga določa $n + 1$ točk z različnimi $x$.« -/
theorem dolocen_s_tockami (n : ℕ) (f g : ℝ[X]) (s : Finset ℝ) (hs : s.card = n + 1) (hf : f.natDegree ≤ n) (hg :
    g.natDegree ≤ n) (h : ∀ x ∈ s, f.eval x = g.eval x) : f = g := by
  apply eq_of_degrees_lt_of_eval_finset_eq s _ _ h
  · rw [hs]; exact (degree_le_of_natDegree_le hf).trans_lt (by exact_mod_cast Nat.lt_succ_self n)
  · rw [hs]; exact (degree_le_of_natDegree_le hg).trans_lt (by exact_mod_cast Nat.lt_succ_self n)
/-- Predpostavke trditve `dolocen_s_tockami` se dajo izpolniti. -/
example := dolocen_s_tockami 1 X X {1, 2} (by norm_num) (by simp) (by simp) (fun _ _ => rfl)

/-- Razlaga 8: za `n + 1` različnih točk in poljubne vrednosti obstaja polinom stopnje največ `n`, ki ima v teh točkah dane vrednosti
(Lagrangeev interpolacijski polinom).
trditev: MAT-SS-3/graf-polinoma#obstaja-skozi-tocke
besedilo: »Polinom stopnje $n$ ima $n + 1$ koeficientov, zato ga določa $n + 1$ točk z različnimi $x$.« -/
theorem obstaja_skozi_tocke (n : ℕ) (s : Finset ℝ) (hs : s.card = n + 1) (v : ℝ → ℝ) : ∃ f : ℝ[X], f.natDegree ≤ n ∧
    ∀ x ∈ s, f.eval x = v x := by
  classical
  have hinj : Set.InjOn id (s : Set ℝ) := Set.injOn_id _
  refine ⟨Lagrange.interpolate s id v, ?_, fun x hx => Lagrange.eval_interpolate_at_node v hinj hx⟩
  have hd := Lagrange.degree_interpolate_lt v hinj
  rw [hs] at hd
  exact natDegree_le_iff_degree_le.mpr (Order.le_of_lt_succ (by exact_mod_cast hd))
/-- Predpostavke trditve `obstaja_skozi_tocke` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := obstaja_skozi_tocke (hs := (show ({0} : Finset ℝ).card = 0 + 1 by simp))

/-- Preveri se 6: s štirimi meritvami polinoma četrte stopnje ne določimo enolično: za vsak polinom stopnje 4 in vsake štiri točke
obstaja drug polinom stopnje 4 z enakimi vrednostmi v teh točkah.
trditev: MAT-SS-3/graf-polinoma#stiri-ne-zadoscajo
besedilo: »Polinom četrte stopnje ima pet koeficientov, od $a_4$ do $a_0$; vsaka meritev da le eno enačbo.« -/
theorem stiri_ne_zadoscajo (p : ℝ[X]) (hp : p.natDegree = 4) (t₁ t₂ t₃ t₄ : ℝ) :
    ∃ q : ℝ[X], q ≠ p ∧ q.natDegree = 4 ∧
      q.eval t₁ = p.eval t₁ ∧ q.eval t₂ = p.eval t₂ ∧ q.eval t₃ = p.eval t₃ ∧ q.eval t₄ = p.eval t₄ := by
  obtain ⟨hrm, hrd⟩ := razcep_monicen [(t₁, 1), (t₂, 1), (t₃, 1), (t₄, 1)]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil, pow_one,
    mul_one] at hrm hrd
  set r : ℝ[X] := (X - C t₁) * ((X - C t₂) * ((X - C t₃) * (X - C t₄))) with hr
  have ha : p.leadingCoeff ≠ 0 := by rw [Ne, leadingCoeff_eq_zero]; rintro rfl; simp at hp
  refine ⟨p + C p.leadingCoeff * r, fun h => ?_, le_antisymm ?_ (le_natDegree_of_ne_zero ?_), by simp [hr]⟩
  · exact mul_ne_zero (C_ne_zero.mpr ha) hrm.ne_zero (by linear_combination h)
  · exact natDegree_add_le_of_degree_le (hp ▸ le_rfl) ((natDegree_C_mul_le _ _).trans hrd.le)
  · have h1 : r.coeff 4 = 1 := by have := hrm.coeff_natDegree; rwa [hrd] at this
    have h2 : p.coeff 4 = p.leadingCoeff := by rw [leadingCoeff, hp]
    rw [coeff_add, coeff_C_mul, h1, h2, mul_one, ← two_mul]
    exact mul_ne_zero two_ne_zero ha
/-- Predpostavke trditve `stiri_ne_zadoscajo` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := stiri_ne_zadoscajo (hp := (natDegree_X_pow 4 : (X ^ 4 : ℝ[X]).natDegree = 4))

/-- Bolj natančno: polinom lihe stopnje ima vsaj eno realno ničlo.
trditev: MAT-SS-3/graf-polinoma#liha-stopnja
besedilo: »Polinom lihe stopnje ima vedno vsaj eno realno ničlo, saj sta kraka na nasprotnih straneh osi $x$.« -/
theorem liha_stopnja (p : ℝ[X]) (hp : Odd p.natDegree) : ∃ x : ℝ, p.eval x = 0 := IsRealClosed.exists_isRoot_of_odd_natDegree hp
/-- Predpostavke trditve `liha_stopnja` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := liha_stopnja (hp := (show Odd (X : ℝ[X]).natDegree by rw [natDegree_X]; exact odd_one))

/-- Pomožna trditev: kvadrat neničelnega števila je pozitiven.
pomozno -/
theorem kvadrat_pozitiven (y : ℝ) (h : y ≠ 0) : 0 < y ^ 2 := lt_of_le_of_ne (sq_nonneg y) (Ne.symm (pow_ne_zero 2 h))

/-- Produkt a·y² je pozitiven natanko tedaj, ko je a > 0 in y ≠ 0.
pomozno -/
theorem produkt_s_kvadratom (a y : ℝ) : 0 < a * y ^ 2 ↔ 0 < a ∧ y ≠ 0 :=
  ⟨fun h => ⟨pos_of_mul_pos_left h (sq_nonneg _), by rintro rfl; simp at h⟩, fun h => mul_pos h.1 (kvadrat_pozitiven _ h.2)⟩

/-- Pomožna trditev: stopnja ničle `a` v `(x − b)ⁿ` je `n`, če `a = b`, sicer 0.
pomozno -/
theorem stopnja_v_potenci (a b : ℝ) (n : ℕ) : rootMultiplicity a ((X - C b) ^ n) = if a = b then n else 0 := by
  split_ifs with h
  · subst h; exact rootMultiplicity_X_sub_C_pow a n
  · apply rootMultiplicity_eq_zero
    simp [IsRoot, sub_eq_zero, h]

/-- Pomožna trditev: če moničen `q` deli `p ≠ 0` in `p` nima višje stopnje od `q`, je `p = a·q`.
pomozno -/
theorem enolicen_iz_deljivosti (p q : ℝ[X]) (hq : q.Monic) (hdvd : q ∣ p) (hp : p ≠ 0) (hd : p.natDegree ≤ q.natDegree) : ∃ a :
    ℝ, p = C a * q := by
  obtain ⟨r, rfl⟩ := hdvd
  have hr : r ≠ 0 := right_ne_zero_of_mul hp
  rw [hq.natDegree_mul' hr] at hd
  have hr0 : r.natDegree = 0 := by omega
  refine ⟨r.coeff 0, ?_⟩
  rw [mul_comm, ← eq_C_of_natDegree_eq_zero hr0]

/-! ## Zakaj se tega učimo (uganka) in razlaga -/

/-- Uganka: model T(t) = −0,04(t − 2)(t − 7)² da ob 18.00 (t = 0) 3,92, do 20.00 (t = 2) je T > 0, takrat pade na 0; ob 1.00 (t = 7) je
T spet natanko 0.
trditev: MAT-SS-3/graf-polinoma#uganka-podatki
besedilo: »Ob 18.00 je bilo $3{,}92\,^\circ\mathrm{C}$, ob 20.00 je temperatura padla na ledišče. Ob 1.00 ($t = 7$) je termometer spet pokazal natanko $0\,^\circ\mathrm{C}$.« -/
theorem uganka_podatki (T : ℝ → ℝ) (hT : ∀ t, T t = -0.04 * (t - 2) * (t - 7) ^ 2) : T 0 = 3.92 ∧ T 2 = 0 ∧ T 7 = 0 ∧
    ∀ t, 0 ≤ t → t < 2 → 0 < T t := by
  simp only [hT]
  refine ⟨by norm_num, by norm_num, by norm_num, fun t _ h => ?_⟩
  exact mul_pos (mul_pos_of_neg_of_neg (by norm_num) (by linarith)) (kvadrat_pozitiven _ (by linarith))
/-- Predpostavke trditve `uganka_podatki` se dajo izpolniti (T je model iz uganke, t = 1). -/
example := (uganka_podatki _ fun _ => rfl).2.2.2 1 (by norm_num) (by norm_num)

/-- Uganka: `T(t) = −0,04 (t − 2)(t − 7)²`; ob 18.00 `T(0) = 3,92`, ob 20.00 `T(2) = 0`, ob 1.00 `T(7) = 0`; rešitev uganke: `T(5) =
−0,04·3·4 = −0,48`.
trditev: MAT-SS-3/graf-polinoma#uganka-vrednosti
besedilo: »$T(5) = -0{,}04 \cdot 3 \cdot 4 = -0{,}48$« -/
theorem uganka_vrednosti :
    (-0.04:ℝ) * (0 - 2) * (0 - 7) ^ 2 = 3.92 ∧ (-0.04:ℝ) * (2 - 2) * (2 - 7) ^ 2 = 0 ∧
    (-0.04:ℝ) * (7 - 2) * (7 - 7) ^ 2 = 0 ∧
    (-0.04:ℝ) * (5 - 2) * (5 - 7) ^ 2 = -0.04 * 3 * 4 ∧ (-0.04:ℝ) * 3 * 4 = -0.48 := by norm_num

/-- Rešitev uganke: na `(2, 7)` in na `(7, 10]` je temperatura negativna, pri `t = 7` natanko 0; po 1.00 se do 4.00 ni otoplilo nad
ledišče (`T(t) ≤ 0` za `7 ≤ t ≤ 10`).
trditev: MAT-SS-3/graf-polinoma#uganka-resitev
besedilo: »Med $t = 2$ in $t = 7$ je temperatura negativna, npr. $T(5) = -0{,}04 \cdot 3 \cdot 4 = -0{,}48$. Zato je negativna tudi po $t = 7$. Ob 1.00 se je zrak le ogrel do ledišča in se spet ohladil, nad ledišče se do 4.00 ni dvignil.« -/
theorem uganka_resitev : (∀ t : ℝ, 2 < t → t < 7 → (-0.04:ℝ) * (t - 2) * (t - 7) ^ 2 < 0) ∧ (∀ t :
    ℝ, 7 < t → t ≤ 10 → (-0.04:ℝ) * (t - 2) * (t - 7) ^ 2 < 0) ∧ (∀ t : ℝ, 7 ≤ t → t ≤ 10 → (-0.04:ℝ) * (t - 2) * (t - 7) ^ 2 ≤ 0) :=
    by
  refine ⟨fun t h1 h2 => ?_, fun t h1 _ => ?_, fun t h1 _ => ?_⟩
  · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) (by linarith))
      (kvadrat_pozitiven _ (by linarith))
  · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) (by linarith))
      (kvadrat_pozitiven _ (by linarith))
  · exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (by linarith))
      (sq_nonneg _)
/-- Predpostavke trditve `uganka_resitev` se dajo izpolniti (t = 5, 8, 7). -/
example := And.intro (uganka_resitev.1 5 (by norm_num) (by norm_num))
  (And.intro (uganka_resitev.2.1 8 (by norm_num) (by norm_num)) (uganka_resitev.2.2 7 (by norm_num) (by norm_num)))

/-- Razlaga 1: produkt polinomskih faktorjev je v točki c enak 0 natanko tedaj, ko je 0 vsaj eden od faktorjev.
trditev: MAT-SS-3/graf-polinoma#nicle-iz-razcepa
besedilo: »Če je polinom zapisan kot produkt faktorjev, so ničle na dlani: produkt je $0$, ko je $0$ vsaj en faktor.« -/
theorem nicle_iz_razcepa (faktorji : List ℝ[X]) (c : ℝ) : faktorji.prod.eval c = 0 ↔ ∃ f ∈ faktorji, f.eval c = 0 := by
  rw [eval_list_prod, List.prod_eq_zero_iff, List.mem_map]

/-- Razlaga 1, preizkus: `p(x) = 2(x + 1)(x − 4)` ima ničli natanko −1 in 4.
trditev: MAT-SS-3/graf-polinoma#preizkus1
besedilo: »Preizkus:* katere ničle ima $p(x) = 2(x + 1)(x - 4)$? *Odgovor:* $x = -1$ in $x = 4$.« -/
theorem preizkus1 (x : ℝ) : 2 * (x + 1) * (x - 4) = 0 ↔ x = -1 ∨ x = 4 := by
  rw [show 2 * (x + 1) * (x - 4) = 2 * ((x - -1) * (x - 4)) by ring, mul_eq_zero_iff_left two_ne_zero, mul_eq_zero,
    sub_eq_zero, sub_eq_zero]

/-- Razlaga 2, preizkus: med −1 in 4 je `2(x + 1)(x − 4)` negativen; testna točka `x = 0` da `2·1·(−4) = −8`.
trditev: MAT-SS-3/graf-polinoma#preizkus2
besedilo: »Preizkus:* kakšen predznak ima $p(x) = 2(x + 1)(x - 4)$ med $-1$ in $4$? *Odgovor:* testna točka $x = 0$ da $2 \cdot 1 \cdot (-4) = -8$, torej negativen.« -/
theorem preizkus2 : 2 * ((0:ℝ) + 1) * (0 - 4) = 2 * 1 * (-4) ∧ (2:ℝ) * 1 * (-4) = -8 ∧ ∀ x :
    ℝ, -1 < x → x < 4 → 2 * (x + 1) * (x - 4) < 0 := by
  refine ⟨by norm_num, by norm_num, fun x h1 h2 => ?_⟩
  exact mul_neg_of_pos_of_neg (by linarith) (by linarith)

/-- Razlaga 3, premisli: `q(x) = x²(x − 3)` je pod osjo pri 1 in tudi pri −1: `q(−1) = 1·(−4) = −4`.
trditev: MAT-SS-3/graf-polinoma#premisli-q
besedilo: »Račun potrdi: $q(-1) = 1 \cdot (-4) = -4$.« -/
theorem premisli_q : (1:ℝ) ^ 2 * (1 - 3) < 0 ∧ (-1:ℝ) ^ 2 * (-1 - 3) = 1 * (-4) ∧ (1:ℝ) * (-4) = -4 := by norm_num

/-- Razlaga 4, preizkus: `p(x) = −3x(x − 2)²` ima stopnjo `1 + 2 = 3` in vodilni koeficient −3.
trditev: MAT-SS-3/graf-polinoma#preizkus4
besedilo: »Preizkus:* stopnja in vodilni koeficient polinoma $p(x) = -3x(x - 2)^2$? *Odgovor:* stopnja $1 + 2 = 3$, vodilni koeficient $-3$.« -/
theorem preizkus4 : (-3 * X * (X - 2) ^ 2 : ℝ[X]).natDegree = 1 + 2 ∧ (-3 * X * (X - 2) ^ 2 : ℝ[X]).leadingCoeff = -3 := by
  have e : (-3 * X * (X - 2) ^ 2 : ℝ[X]) = -3 * X ^ 3 + 12 * X ^ 2 - 12 * X := by ring
  have hd : (-3 * X ^ 3 + 12 * X ^ 2 - 12 * X : ℝ[X]).natDegree = 3 := by compute_degree!
  rw [e, hd]
  refine ⟨rfl, ?_⟩
  rw [leadingCoeff, hd]; simp [coeff_X]

/-- Razlaga 5, tabela: `p(x) = x³ − 10x² + 5` ima `p(10) = 5`, `p(100) = 900 005`, `p(1000) = 990 000 005`; pri `x = 1000` se `p(x)` in
`x³` razlikujeta za manj kot odstotek.
trditev: MAT-SS-3/graf-polinoma#tabela-krakov
besedilo: »| $10$ | $5$ | $10^3$ | | $100$ | $900\,005$ | $10^6$ | | $1000$ | $990\,000\,005$ | $10^9$ | Pri $x = 10$ sta vrednosti še zelo različni, pri $x = 1000$ se razlikujeta le še za odstotek.« -/
theorem tabela_krakov : (10:ℝ) ^ 3 - 10 * 10 ^ 2 + 5 = 5 ∧ (100:ℝ) ^ 3 - 10 * 100 ^ 2 + 5 = 900005 ∧
    (1000:ℝ) ^ 3 - 10 * 1000 ^ 2 + 5 = 990000005 ∧ (100:ℝ) ^ 3 = 10 ^ 6 ∧ (1000:ℝ) ^ 3 = 10 ^ 9 ∧
    ((10:ℝ) ^ 9 - 990000005) / 10 ^ 9 < 1 / 100 := by norm_num

/-- Razlaga 5: pri x = 10 se p(x) = x³ − 10x² + 5 in x³ razlikujeta za 995 (od 1000), pri x = 1000 le še za odstotek (na stotinko
odstotka).
trditev: MAT-SS-3/graf-polinoma#razlika-odstotek
besedilo: »Pri $x = 10$ sta vrednosti še zelo različni, pri $x = 1000$ se razlikujeta le še za odstotek.« -/
theorem razlika_odstotek (p : ℝ → ℝ) (hp : ∀ x, p x = x ^ 3 - 10 * x ^ 2 + 5) : (10:ℝ) ^ 3 - p 10 = 995 ∧
    |((1000:ℝ) ^ 3 - p 1000) / 1000 ^ 3 - 0.01| < 0.0001 := by simp only [hp]; norm_num [abs_lt]
/-- Predpostavke trditve `razlika_odstotek` se dajo izpolniti (p je polinom iz tabele). -/
example := razlika_odstotek _ fun _ => rfl

/-- Razlaga 5, premisli: `p(x) = 7 + 2x − x⁴` ima stopnjo 4 in vodilni koeficient −1, zato gresta oba kraka v `−∞`.
trditev: MAT-SS-3/graf-polinoma#premisli-kraka
besedilo: »Oba navzdol, levo in desno $-\infty$. Vodilni člen je $-x^4$: stopnja $4$ je soda, vodilni koeficient $-1$ negativen.« -/
theorem premisli_kraka : (7 + 2 * X - X ^ 4 : ℝ[X]).natDegree = 4 ∧ (7 + 2 * X - X ^ 4 : ℝ[X]).leadingCoeff = -1 ∧
    Tendsto (fun x => (7 + 2 * X - X ^ 4 : ℝ[X]).eval x) atBot atBot ∧ Tendsto (fun x => (7 + 2 * X - X ^ 4 :
    ℝ[X]).eval x) atTop atBot := by
  have hd : (7 + 2 * X - X ^ 4 : ℝ[X]).natDegree = 4 := by compute_degree!
  have hl : (7 + 2 * X - X ^ 4 : ℝ[X]).leadingCoeff = -1 := by
    rw [leadingCoeff, hd]; simp [coeff_X]
  refine ⟨hd, hl, (kraka _ (by rw [hd]; norm_num)).2.1 (by rw [hd]; decide) (by rw [hl]; norm_num)⟩

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: v a(x − x₁)^k₁(x − x₂)^k₂(x − x₃)^k₃ da faktor (x − x₁)^k₁ ničlo x₁ stopnje k₁ (enako drugi); kraka določa aₙxⁿ
z n = k₁ + k₂ + k₃.
trditev: MAT-SS-3/graf-polinoma#primer1-obrazec
besedilo: »Faktor $(x - c)^k$ da ničlo $c$ stopnje $k$; kraka določa $a_n x^n$, kjer je $n = k_1 + k_2 + k_3$.« -/
theorem primer1_obrazec (a x₁ x₂ x₃ : ℝ) (k₁ k₂ k₃ : ℕ) (ha : a ≠ 0) (h12 : x₁ ≠ x₂) (h13 : x₁ ≠ x₃) (h23 : x₂ ≠ x₃) (p : ℝ[X]) (hp :
    p = C a * ((X - C x₁) ^ k₁ * (X - C x₂) ^ k₂ * (X - C x₃) ^ k₃)) : (rootMultiplicity x₁ p = k₁ ∧
    rootMultiplicity x₂ p = k₂ ∧ rootMultiplicity x₃ p = k₃) ∧ p.natDegree = k₁ + k₂ + k₃ ∧
    Asymptotics.IsEquivalent atTop (fun x => p.eval x) (fun x => a * x ^ (k₁ + k₂ + k₃)) ∧
    Asymptotics.IsEquivalent atBot (fun x => p.eval x) (fun x => a * x ^ (k₁ + k₂ + k₃)) := by
  have h := stopnja_iz_razcepa a ha [(x₁, k₁), (x₂, k₂), (x₃, k₃)]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil, mul_one,
    add_zero, ← mul_assoc, ← add_assoc] at h
  simp only [← mul_assoc] at hp
  rw [← hp] at h
  have hz : ∀ x : ℝ, ∀ k : ℕ, (X - C x : ℝ[X]) ^ k ≠ 0 := fun x k => pow_ne_zero _ (X_sub_C_ne_zero x)
  have hC : (C a : ℝ[X]) ≠ 0 := C_ne_zero.mpr ha
  have hE := vodilni_clen_prevlada p
  rw [h.1, h.2] at hE
  refine ⟨?_, h.1, hE⟩
  rw [hp]
  refine ⟨?_, ?_, ?_⟩ <;>
    rw [rootMultiplicity_mul (mul_ne_zero (mul_ne_zero (mul_ne_zero hC (hz _ _)) (hz _ _)) (hz _ _)),
      rootMultiplicity_mul (mul_ne_zero (mul_ne_zero hC (hz _ _)) (hz _ _)),
      rootMultiplicity_mul (mul_ne_zero hC (hz _ _)), rootMultiplicity_C, stopnja_v_potenci, stopnja_v_potenci,
      stopnja_v_potenci] <;> simp [h12, h13, h23, h12.symm, h13.symm, h23.symm]
/-- Predpostavke trditve `primer1_obrazec` se dajo izpolniti ((x + 2)(x − 1)²(x − 3)). -/
example := primer1_obrazec 1 (-2) 1 3 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) _ rfl

/-- Primer 1, korak 1: ničle `(x + 2)(x − 1)²(x − 3)` so −2, 1 in 3.
trditev: MAT-SS-3/graf-polinoma#primer1-nicle
besedilo: »Ničle: $-2$ (stopnja $1$), $1$ (stopnja $2$), $3$ (stopnja $1$), ker vsak faktor da svojo ničlo.« -/
theorem primer1_nicle (x : ℝ) : (x + 2) * (x - 1) ^ 2 * (x - 3) = 0 ↔ x = -2 ∨ x = 1 ∨ x = 3 := by
  rw [show x + 2 = x - -2 by ring, mul_eq_zero, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero, sub_eq_zero,
    sub_eq_zero, or_assoc]

/-- Primer 1, korak 1: stopnje ničel −2, 1, 3 so 1, 2, 1.
trditev: MAT-SS-3/graf-polinoma#primer1-stopnje
besedilo: »Ničle: $-2$ (stopnja $1$), $1$ (stopnja $2$), $3$ (stopnja $1$), ker vsak faktor da svojo ničlo.« -/
theorem primer1_stopnje : rootMultiplicity (-2) ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]) = 1 ∧
    rootMultiplicity 1 ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]) = 2 ∧ rootMultiplicity 3 ((X - C (-2)) * (X - C 1) ^ 2 * (X -
    C 3) : ℝ[X]) = 1 := by
  have h0 : ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _))) (X_sub_C_ne_zero _)
  have h1 := left_ne_zero_of_mul h0
  refine ⟨?_, ?_, ?_⟩ <;>
    (rw [rootMultiplicity_mul h0, rootMultiplicity_mul h1, stopnja_v_potenci,
      rootMultiplicity_X_sub_C, rootMultiplicity_X_sub_C]; norm_num)

/-- Primer 1, korak 2: stopnja je `1 + 2 + 1 = 4`, vodilni koeficient 1, zato gresta oba kraka v `+∞`.
trditev: MAT-SS-3/graf-polinoma#primer1-kraka
besedilo: »Stopnja polinoma je $1 + 2 + 1 = 4$, vodilni koeficient $1$. Soda stopnja in pozitiven koeficient: oba kraka gresta v $+\infty$.« -/
theorem primer1_kraka : ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]).natDegree = 1 + 2 + 1 ∧
    ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]).leadingCoeff = 1 ∧ Tendsto (fun x => ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) :
    ℝ[X]).eval x) atBot atTop ∧ Tendsto (fun x => ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]).eval x) atTop atTop := by
  have hd : ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]).natDegree = 1 + 2 + 1 := by
    rw [natDegree_mul (mul_ne_zero (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _)))
      (X_sub_C_ne_zero _), natDegree_mul (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _)),
      natDegree_pow, natDegree_X_sub_C, natDegree_X_sub_C, natDegree_X_sub_C]
  have hl : ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]).leadingCoeff = 1 :=
    (((monic_X_sub_C _).mul ((monic_X_sub_C _).pow 2)).mul (monic_X_sub_C _)).leadingCoeff
  refine ⟨hd, hl, (kraka _ (by rw [hd]; norm_num)).1 (by rw [hd]; decide) (by rw [hl]; norm_num)⟩

/-- Primer 1, koraki 3–5: `p(0) = 2·1·(−3) = −6`; predznaki: za `x > 3` pozitiven, na `(1, 3)` negativen, na `(−2, 1)` negativen, za `x
< −2` pozitiven; preizkus `p(2) = 4·1·(−1) = −4 < 0`.
trditev: MAT-SS-3/graf-polinoma#primer1-predznaki
besedilo: »$p(0) = 2 \cdot 1 \cdot (-3) = -6$, graf seka os $y$ v točki $(0, -6)$. 4. Predznaki od desne proti levi: za $x > 3$ pozitiven (desni krak). Pri $3$ (liha) se zamenja: med $1$ in $3$ negativen. Pri $1$ (soda) ostane: med $-2$ in $1$ negativen. Pri $-2$ (liha) se zamenja: za $x < -2$ pozitiven. 5. Preizkus s testno točko: $p(2) = 4 \cdot 1 \cdot (-1) = -4 < 0$« -/
theorem primer1_predznaki : ((0:ℝ) + 2) * (0 - 1) ^ 2 * (0 - 3) = 2 * 1 * (-3) ∧ (2:ℝ) * 1 * (-3) = -6 ∧ (∀ x :
    ℝ, 3 < x → 0 < (x + 2) * (x - 1) ^ 2 * (x - 3)) ∧ (∀ x : ℝ, 1 < x → x < 3 → (x + 2) * (x - 1) ^ 2 * (x - 3) < 0) ∧ (∀ x :
    ℝ, -2 < x → x < 1 → (x + 2) * (x - 1) ^ 2 * (x - 3) < 0) ∧ (∀ x : ℝ, x < -2 → 0 < (x + 2) * (x - 1) ^ 2 * (x - 3)) ∧
    ((2:ℝ) + 2) * (2 - 1) ^ 2 * (2 - 3) = 4 * 1 * (-1) ∧ (4:ℝ) * 1 * (-1) = -4 := by
  refine ⟨by norm_num, by norm_num, fun x h => ?_, fun x h1 h2 => ?_, fun x h1 h2 => ?_, fun x h => ?_,
    by norm_num, by norm_num⟩
  · exact mul_pos (mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))) (by linarith)
  · exact mul_neg_of_pos_of_neg (mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))) (by linarith)
  · exact mul_neg_of_pos_of_neg (mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))) (by linarith)
  · exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos (by linarith) (kvadrat_pozitiven _ (by linarith)))
      (by linarith)
/-- Predpostavke trditve `primer1_predznaki` se dajo izpolniti (x = 4, 2, 0, −3). -/
example := And.intro (primer1_predznaki.2.2.1 4 (by norm_num)) (And.intro
  (primer1_predznaki.2.2.2.1 2 (by norm_num) (by norm_num)) (And.intro
  (primer1_predznaki.2.2.2.2.1 0 (by norm_num) (by norm_num)) (primer1_predznaki.2.2.2.2.2.1 (-3) (by norm_num))))

/-- Primer 1, korak 3: p(0) = 2·1·(−3) = −6, graf seka os y v točki (0, −6).
trditev: MAT-SS-3/graf-polinoma#primer1-prosti
besedilo: »$p(0) = 2 \cdot 1 \cdot (-3) = -6$, graf seka os $y$ v točki $(0, -6)$.« -/
theorem primer1_prosti (p : ℝ → ℝ) (hp : ∀ x, p x = (x + 2) * (x - 1) ^ 2 * (x - 3)) : p 0 = 2 * 1 * (-3) ∧ p 0 = -6 ∧ ∀ y :
    ℝ, ((0, y) ∈ {t : ℝ × ℝ | t.2 = p t.1} ↔ y = -6) := by
  have h : p 0 = -6 := by rw [hp]; norm_num
  exact ⟨by rw [h]; norm_num, h, fun y => by simp [h]⟩
/-- Predpostavke trditve `primer1_prosti` se dajo izpolniti (p iz primera). -/
example := primer1_prosti _ fun _ => rfl

/-- Primer 1, korak 4: p(x) = (x + 2)(x − 1)²(x − 3) je pozitiven natanko za x < −2 ali x > 3, negativen natanko na (−2, 1) in (1, 3).
trditev: MAT-SS-3/graf-polinoma#primer1-vsi-predznaki
besedilo: »Predznaki od desne proti levi: za $x > 3$ pozitiven (desni krak). Pri $3$ (liha) se zamenja: med $1$ in $3$ negativen. Pri $1$ (soda) ostane: med $-2$ in $1$ negativen. Pri $-2$ (liha) se zamenja: za $x < -2$ pozitiven.« -/
theorem primer1_vsi_predznaki (x : ℝ) : (0 < (x + 2) * (x - 1) ^ 2 * (x - 3) ↔ 3 < x ∨ x < -2) ∧
    ((x + 2) * (x - 1) ^ 2 * (x - 3) < 0 ↔ (1 < x ∧ x < 3) ∨ (-2 < x ∧ x < 1)) := by
  have e : (x + 2) * (x - 1) ^ 2 * (x - 3) = (x - -2) * (x - 3) * (x - 1) ^ 2 := by ring
  constructor
  · rw [e, produkt_s_kvadratom, sub_mul_sub_pos_iff x (by norm_num), or_comm]
    exact ⟨fun h => h.1, fun h => ⟨h, by rcases h with h | h <;> intro h1 <;> linarith⟩⟩
  · rw [← neg_pos, e, ← neg_mul, produkt_s_kvadratom, neg_pos, sub_mul_sub_neg_iff x (by norm_num)]
    constructor
    · rintro ⟨h, h1⟩
      exact (lt_or_gt_of_ne h1).symm.imp (fun h2 => ⟨by linarith, h.2⟩) fun h2 => ⟨h.1, by linarith⟩
    · rintro (h | h)
      exacts [⟨⟨by linarith [h.1], h.2⟩, fun h1 => by linarith [h.1]⟩, ⟨⟨h.1, by linarith [h.2]⟩, fun h1 => by linarith [h.2]⟩]

/-- Primer 1, korak 5: p(2) = 4·1·(−1) = −4 < 0, torej kot v koraku 4 negativen na (1, 3).
trditev: MAT-SS-3/graf-polinoma#primer1-testna
besedilo: »Preizkus s testno točko: $p(2) = 4 \cdot 1 \cdot (-1) = -4 < 0$, kar se ujema s korakom 4.« -/
theorem primer1_testna : ((2:ℝ) + 2) * (2 - 1) ^ 2 * (2 - 3) = 4 * 1 * (-1) ∧ (4:ℝ) * 1 * (-1) = -4 ∧ (-4:ℝ) < 0 ∧ (∀ x :
    ℝ, 1 < x → x < 3 → (x + 2) * (x - 1) ^ 2 * (x - 3) < 0) := ⟨by norm_num, by norm_num, by norm_num, primer1_predznaki.2.2.2.1⟩
/-- Predpostavke trditve `primer1_testna` se dajo izpolniti (x = 2). -/
example := primer1_testna.2.2.2 2 (by norm_num) (by norm_num)

/-- Primer 2, obrazec: cela ničla c polinoma v = d³ − 9d² + 24d − 20 deli −20; ko je v(c) = 0, je v(d) = (d − c)·k(d).
trditev: MAT-SS-3/graf-polinoma#primer2-obrazec
besedilo: »Cele ničle so med delitelji prostega člena $-20$; Hornerjev algoritem odcepi faktor $d - c$, ko je $v(c) = 0$.« -/
theorem primer2_obrazec (c : ℤ) (hc : c ^ 3 - 9 * c ^ 2 + 24 * c - 20 = 0) : c ∣ -20 ∧ ∃ k : ℤ[X], ∀ d :
    ℤ, d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - c) * k.eval d :=
  ⟨⟨-(c ^ 2 - 9 * c + 24), by linear_combination hc⟩,
    X ^ 2 + C (c - 9) * X + C (c ^ 2 - 9 * c + 24), fun d => by simp; linear_combination hc⟩
/-- Predpostavke trditve `primer2_obrazec` se dajo izpolniti (c = 2). -/
example := primer2_obrazec 2 (by norm_num)

/-- Primer 2, korak 1: kandidati za cele ničle so delitelji −20: `±1, ±2, ±4, ±5, ±10, ±20`.
trditev: MAT-SS-3/graf-polinoma#primer2-kandidati
besedilo: »Kandidati za cele ničle: $\pm 1, \pm 2, \pm 4, \pm 5, \pm 10, \pm 20$.« -/
theorem primer2_kandidati (a : ℤ) : a ∣ -20 ↔ a ∈ ({1, -1, 2, -2, 4, -4, 5, -5, 10, -10, 20, -20} : Finset ℤ) := by
  rw [dvd_neg]; constructor
  · intro h
    have h1 := Int.le_of_dvd (by norm_num) h
    have h3 : -20 ≤ a := by linarith [Int.le_of_dvd (by norm_num) (neg_dvd.mpr h)]
    interval_cases a <;> simp_all
  · intro h; simp only [Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num

/-- Primer 2, koraki 1–3: `v(1) = 1 − 9 + 24 − 20 = −4`, `v(2) = 8 − 36 + 48 − 20 = 0`; Horner z 2: 1, −7, 10, ostanek 0; `d² − 7d + 10
= (d − 2)(d − 5)` in `v(d) = (d − 2)²(d − 5)`.
trditev: MAT-SS-3/graf-polinoma#primer2-razcep
besedilo: »Velja $v(1) = 1 - 9 + 24 - 20 = -4$, $v(2) = 8 - 36 + 48 - 20 = 0$. Ničla je $2$. 2. Horner z $2$: koeficienti $1, -9, 24, -20$ dajo $1, -7, 10$ in ostanek $0$. Količnik je $d^2 - 7d + 10 = (d - 2)(d - 5)$. 3. Razcep: $v(d) = (d - 2)^2(d - 5)$.« -/
theorem primer2_razcep : (1:ℝ) ^ 3 - 9 * 1 ^ 2 + 24 * 1 - 20 = 1 - 9 + 24 - 20 ∧ (1:ℝ) - 9 + 24 - 20 = -4 ∧
    (2:ℝ) ^ 3 - 9 * 2 ^ 2 + 24 * 2 - 20 = 8 - 36 + 48 - 20 ∧ (8:ℝ) - 36 + 48 - 20 = 0 ∧ (1:ℝ) * 2 - 9 = -7 ∧
    (-7:ℝ) * 2 + 24 = 10 ∧ (10:ℝ) * 2 - 20 = 0 ∧ (∀ d : ℝ, d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - 2) * (d ^ 2 - 7 * d + 10)) ∧
    (∀ d : ℝ, d ^ 2 - 7 * d + 10 = (d - 2) * (d - 5)) ∧ (∀ d : ℝ, d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - 2) ^ 2 * (d - 5)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun d => by ring, fun d => by ring, fun d => by ring⟩

/-- Primer 2, korak 3: ničla 2 ima stopnjo 2, ničla 5 stopnjo 1.
trditev: MAT-SS-3/graf-polinoma#primer2-stopnje
besedilo: »Razcep: $v(d) = (d - 2)^2(d - 5)$. Ničla $2$ ima stopnjo $2$, ničla $5$ stopnjo $1$.« -/
theorem primer2_stopnje : rootMultiplicity 2 ((X - C 2) ^ 2 * (X - C 5) : ℝ[X]) = 2 ∧
    rootMultiplicity 5 ((X - C 2) ^ 2 * (X - C 5) : ℝ[X]) = 1 := by
  have h0 : ((X - C 2) ^ 2 * (X - C 5) : ℝ[X]) ≠ 0 :=
    mul_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero _)) (X_sub_C_ne_zero _)
  constructor <;>
    (rw [rootMultiplicity_mul h0, stopnja_v_potenci, rootMultiplicity_X_sub_C]; norm_num)

/-- Primer 2, korak 2: Horner z 2 na 1, −9, 24, −20 da 1, 1·2 − 9 = −7, −7·2 + 24 = 10 in ostanek 10·2 − 20 = 0; zato je v(d) = (d −
2)(d² − 7d + 10) in d² − 7d + 10 = (d − 2)(d − 5).
trditev: MAT-SS-3/graf-polinoma#primer2-horner
besedilo: »Horner z $2$: koeficienti $1, -9, 24, -20$ dajo $1, -7, 10$ in ostanek $0$. Količnik je $d^2 - 7d + 10 = (d - 2)(d - 5)$.« -/
theorem primer2_horner : (1:ℝ) * 2 - 9 = -7 ∧ (-7:ℝ) * 2 + 24 = 10 ∧ (10:ℝ) * 2 - 20 = 0 ∧ (∀ d :
    ℝ, d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - 2) * (1 * d ^ 2 + -7 * d + 10) + 0) ∧ ∀ d : ℝ, d ^ 2 - 7 * d + 10 = (d - 2) * (d - 5) :=
  ⟨by norm_num, by norm_num, by norm_num, fun d => by ring, fun d => by ring⟩

/-- Primer 2, koraki 4–6: za `0 ≤ d ≤ 7` je gladina nad običajno višino natanko za `5 < d ≤ 7`; preizkus `v(3) = 1·(−2) = −2`, `v(0) =
−20`; pri `d = 2` je odmik 0, okoli nje negativen.
trditev: MAT-SS-3/graf-polinoma#primer2-odgovor
besedilo: »Predznaki: vodilni koeficient $1$ je pozitiven, zato je za $d > 5$ odmik pozitiven. Pri $5$ (liha) se predznak zamenja: med $2$ in $5$ negativen. Pri $2$ (soda) ostane: od $0$ do $2$ negativen. 5. Preizkus: $v(3) = 1 \cdot (-2) = -2$ in $v(0) = -20$, oba negativna. 6. Odgovor: gladina je nad običajno višino šele po petem dnevu, za $5 < d \le 7$.« -/
theorem primer2_odgovor : (∀ d : ℝ, 0 ≤ d → d ≤ 7 → (0 < d ^ 3 - 9 * d ^ 2 + 24 * d - 20 ↔ 5 < d)) ∧ (∀ d :
    ℝ, 0 ≤ d → d < 5 → d ≠ 2 → d ^ 3 - 9 * d ^ 2 + 24 * d - 20 < 0) ∧ ((3:ℝ) - 2) ^ 2 * (3 - 5) = 1 * (-2) ∧ (1:ℝ) * (-2) = -2 ∧
    (0:ℝ) ^ 3 - 9 * 0 ^ 2 + 24 * 0 - 20 = -20 := by
  have e : ∀ d : ℝ, d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - 5) * (d - 2) ^ 2 := fun d => by ring
  refine ⟨fun d _ _ => ?_, fun d _ h5 h2 => ?_, by norm_num, by norm_num, by norm_num⟩
  · rw [e, produkt_s_kvadratom]
    exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, fun h1 => by linarith⟩⟩
  · rw [e]; exact mul_neg_of_neg_of_pos (by linarith) (kvadrat_pozitiven _ (sub_ne_zero.mpr h2))
/-- Predpostavke trditve `primer2_odgovor` se dajo izpolniti (d = 6 in d = 3). -/
example := And.intro (primer2_odgovor.1 6 (by norm_num) (by norm_num))
  (primer2_odgovor.2.1 3 (by norm_num) (by norm_num) (by norm_num))

/-- Primer 2, korak 4: vodilni koeficient je 1 > 0; odmik je pozitiven za d > 5, negativen na (2, 5) in na [0, 2).
trditev: MAT-SS-3/graf-polinoma#primer2-predznaki
besedilo: »Predznaki: vodilni koeficient $1$ je pozitiven, zato je za $d > 5$ odmik pozitiven. Pri $5$ (liha) se predznak zamenja: med $2$ in $5$ negativen. Pri $2$ (soda) ostane: od $0$ do $2$ negativen.« -/
theorem primer2_predznaki (d : ℝ) : (X ^ 3 - 9 * X ^ 2 + 24 * X - 20 : ℝ[X]).leadingCoeff = 1 ∧
    (5 < d → 0 < d ^ 3 - 9 * d ^ 2 + 24 * d - 20) ∧ (2 < d ∧ d < 5 → d ^ 3 - 9 * d ^ 2 + 24 * d - 20 < 0) ∧ (0 ≤ d ∧
    d < 2 → d ^ 3 - 9 * d ^ 2 + 24 * d - 20 < 0) := by
  have e : d ^ 3 - 9 * d ^ 2 + 24 * d - 20 = (d - 2) ^ 2 * (d - 5) := by ring
  refine ⟨?_, fun h => ?_, fun h => primer2_odgovor.2.1 d (by linarith) h.2 h.1.ne',
    fun h => primer2_odgovor.2.1 d h.1 (by linarith) h.2.ne⟩
  · have hd : (X ^ 3 - 9 * X ^ 2 + 24 * X - 20 : ℝ[X]).natDegree = 3 := by compute_degree!
    rw [leadingCoeff, hd]; simp [coeff_X]
  · rw [e]; exact mul_pos (kvadrat_pozitiven _ (by linarith)) (by linarith)
/-- Predpostavke trditve `primer2_predznaki` se dajo izpolniti (d = 6, 3, 1). -/
example := And.intro ((primer2_predznaki 6).2.1 (by norm_num))
  (And.intro ((primer2_predznaki 3).2.2.1 (by norm_num)) ((primer2_predznaki 1).2.2.2 (by norm_num)))

/-- Primer 2, korak 5: v(3) = 1·(−2) = −2 in v(0) = −20 sta negativna.
trditev: MAT-SS-3/graf-polinoma#primer2-preizkus
besedilo: »Preizkus: $v(3) = 1 \cdot (-2) = -2$ in $v(0) = -20$, oba negativna.« -/
theorem primer2_preizkus (v : ℝ → ℝ) (hv : ∀ d, v d = d ^ 3 - 9 * d ^ 2 + 24 * d - 20) :
    v 3 = 1 * (-2) ∧ v 3 = -2 ∧ v 0 = -20 ∧ v 3 < 0 ∧ v 0 < 0 := by simp only [hv]; norm_num
/-- Predpostavke trditve `primer2_preizkus` se dajo izpolniti (v iz primera). -/
example := primer2_preizkus _ fun _ => rfl

/-- Primer 2, korak 6: na 0 ≤ d ≤ 7 je v(d) > 0 natanko za 5 < d; do drugega dne gladina narašča do v(2) = 0, nato (do četrtega dne)
spet upada.
trditev: MAT-SS-3/graf-polinoma#primer2-gladina
besedilo: »Odgovor: gladina je nad običajno višino šele po petem dnevu, za $5 < d \le 7$. Drugi dan se je dvignila natanko do običajne višine in nato spet upadla.« -/
theorem primer2_gladina (v : ℝ → ℝ) (hv : ∀ d, v d = d ^ 3 - 9 * d ^ 2 + 24 * d - 20) : {d | 0 ≤ d ∧ d ≤ 7 ∧
    0 < v d} = Set.Ioc 5 7 ∧ StrictMonoOn v (Set.Icc 0 2) ∧ v 2 = 0 ∧ StrictAntiOn v (Set.Icc 2 4) := by
  have e : ∀ s t, v t - v s = (t - s) * (t ^ 2 + t * s + s ^ 2 - 9 * (t + s) + 24) := fun s t => by
    rw [hv, hv]; ring
  refine ⟨?_, fun s hs t ht h => ?_, by rw [hv]; norm_num, fun s hs t ht h => ?_⟩
  · ext d
    refine ⟨fun h => ⟨(primer2_odgovor.1 d h.1 h.2.1).1 (hv d ▸ h.2.2), h.2.1⟩, fun h => ?_⟩
    have h0 : (0:ℝ) ≤ d := by linarith [h.1]
    exact ⟨h0, h.2, hv d ▸ (primer2_odgovor.1 d h0 h.2).2 h.1⟩
  · have : 0 < t ^ 2 + t * s + s ^ 2 - 9 * (t + s) + 24 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hs.2) (sub_nonneg.mpr ht.2), sq_nonneg (2 - s), sq_nonneg (2 - t), ht.2]
    linarith [e s t, mul_pos (sub_pos.mpr h) this]
  · have : t ^ 2 + t * s + s ^ 2 - 9 * (t + s) + 24 < 0 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hs.1) (sub_nonneg.mpr hs.2), mul_nonneg (sub_nonneg.mpr ht.1)
        (sub_nonneg.mpr ht.2), mul_nonneg (sub_nonneg.mpr hs.1) (sub_nonneg.mpr ht.2)]
    linarith [e s t, mul_neg_of_pos_of_neg (sub_pos.mpr h) this]
/-- Predpostavke trditve `primer2_gladina` se dajo izpolniti (v iz primera). -/
example := primer2_gladina _ fun _ => rfl

/-- Primer 3, obrazec: v p(x) = a(x + 1)(x − 2)²(x − 4) pogoj p(0) = 8 natanko določi a = −0,5.
trditev: MAT-SS-3/graf-polinoma#primer3-obrazec
besedilo: »$p(x) = a\,(x + 1)(x - 2)^2(x - 4)$, število $a$ iz pogoja $p(0) = 8$« -/
theorem primer3_obrazec (a : ℝ) (p : ℝ → ℝ) (hp : ∀ x, p x = a * (x + 1) * (x - 2) ^ 2 * (x - 4)) : p 0 = 8 ↔ a = -0.5 := by
  rw [hp]; constructor <;> intro h <;> norm_num at * <;> linarith
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti (a = −0,5). -/
example := primer3_obrazec (-0.5) _ fun _ => rfl

/-- Primer 3, korak 3: p(0) = a·1·4·(−4) = −16a; to je 8 natanko tedaj, ko je −16a = 8.
trditev: MAT-SS-3/graf-polinoma#primer3-tocka
besedilo: »Vstavimo točko: $p(0) = a \cdot 1 \cdot 4 \cdot (-4) = -16a$, to mora biti $8$.« -/
theorem primer3_tocka (a : ℝ) (p : ℝ → ℝ) (hp : ∀ x, p x = a * (x + 1) * (x - 2) ^ 2 * (x - 4)) : p 0 = a * 1 * 4 * (-4) ∧
    p 0 = -16 * a ∧ (p 0 = 8 ↔ -16 * a = 8) := by
  have h : p 0 = -16 * a := by rw [hp]; ring
  exact ⟨by rw [h]; ring, h, by rw [h]⟩
/-- Predpostavke trditve `primer3_tocka` se dajo izpolniti (a = −0,5). -/
example := primer3_tocka (-0.5) _ fun _ => rfl

/-- Primer 3, koraka 3 in premisli: `p(0) = a·1·4·(−4) = −16a = 8` natanko pri `a = −0,5`.
trditev: MAT-SS-3/graf-polinoma#primer3-a
besedilo: »Iz $-16a = 8$ sledi $a = -0{,}5$.« -/
theorem primer3_a (a : ℝ) : a * (0 + 1) * (0 - 2) ^ 2 * (0 - 4) = a * 1 * 4 * (-4) ∧ a * 1 * 4 * (-4) = -16 * a ∧ (-16 * a = 8 ↔
    a = -0.5) := by
  refine ⟨by ring, by ring, ?_⟩
  constructor <;> intro h <;> norm_num at * <;> linarith

/-- Primer 3, koraki 1 in 2 (najmanjša stopnja in enoličnost): če graf polinoma `p ≠ 0` seka os pri −1 in 4 (faktorja `x + 1`, `x − 4`)
in se je dotakne pri 2 (faktor `(x − 2)²`), ima `p` stopnjo vsaj 4; pri stopnji 4 in `p(0) = 8` je `p(x) = −0,5 (x + 1)(x − 2)²(x −
4)`.
trditev: MAT-SS-3/graf-polinoma#primer3-polinom
besedilo: »Polinom: $p(x) = -0{,}5\,(x + 1)(x - 2)^2(x - 4)$.« -/
theorem primer3_polinom (p : ℝ[X]) (hp : p ≠ 0) (h1 : X - C (-1) ∣ p) (h2 : (X - C 2) ^ 2 ∣ p)
    (h4 : X - C 4 ∣ p) :
    4 ≤ p.natDegree ∧ (p.natDegree = 4 → p.eval 0 = 8 →
      p = C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4))) := by
  have hc : ∀ a b : ℝ, a ≠ b → IsCoprime (X - C a) (X - C b) := fun a b hab =>
    isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hab))
  have hc12 : IsCoprime (X - C (-1) : ℝ[X]) ((X - C 2) ^ 2) := (hc (-1) 2 (by norm_num)).pow_right
  have hc4 : IsCoprime ((X - C (-1)) * (X - C 2) ^ 2 : ℝ[X]) (X - C 4) :=
    IsCoprime.mul_left (hc (-1) 4 (by norm_num)) ((hc 2 4 (by norm_num)).pow_left)
  have hdvd : (X - C (-1)) * (X - C 2) ^ 2 * (X - C 4) ∣ p := hc4.mul_dvd (hc12.mul_dvd h1 h2) h4
  have hm : ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4) : ℝ[X]).Monic :=
    ((monic_X_sub_C _).mul ((monic_X_sub_C _).pow _)).mul (monic_X_sub_C _)
  have hd : ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4) : ℝ[X]).natDegree = 4 := by
    rw [natDegree_mul (mul_ne_zero (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _)))
      (X_sub_C_ne_zero _), natDegree_mul (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _)),
      natDegree_pow, natDegree_X_sub_C, natDegree_X_sub_C, natDegree_X_sub_C]
  refine ⟨hd ▸ natDegree_le_of_dvd hdvd hp, fun hp4 h0 => ?_⟩
  obtain ⟨a, ha⟩ := enolicen_iz_deljivosti p _ hm hdvd hp (by rw [hp4, hd])
  rw [ha] at h0 ⊢
  simp at h0
  congr 2
  norm_num at h0 ⊢
  linarith
/-- Predpostavke trditve `primer3_polinom` se dajo izpolniti. -/
example := primer3_polinom (C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4)))
  (mul_ne_zero (by norm_num) (mul_ne_zero (mul_ne_zero (X_sub_C_ne_zero _) (pow_ne_zero _ (X_sub_C_ne_zero _))) (X_sub_C_ne_zero _)))
  ((dvd_mul_of_dvd_left (dvd_mul_right _ _) _).mul_left _) ((dvd_mul_of_dvd_left (dvd_mul_left _ _) _).mul_left _)
  ((dvd_mul_left _ _).mul_left _)

/-- Primer 3, premisli: `p(x) = −0,5 (x + 1)(x − 2)²(x − 4)` ima stopnjo 4 in vodilni koeficient −0,5, zato gresta oba kraka v `−∞`.
trditev: MAT-SS-3/graf-polinoma#primer3-kraka
besedilo: »Stopnja $4$ je soda, vodilni koeficient $-0{,}5$ negativen, zato gresta oba kraka v $-\infty$.« -/
theorem primer3_kraka : (C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4)) : ℝ[X]).natDegree = 4 ∧
    (C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4)) : ℝ[X]).leadingCoeff = -0.5 ∧
    Tendsto (fun x => (C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4)) : ℝ[X]).eval x) atBot atBot ∧
    Tendsto (fun x => (C (-0.5) * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4)) : ℝ[X]).eval x) atTop atBot := by
  have h := stopnja_iz_razcepa (-0.5) (by norm_num) [(-1, 1), (2, 2), (4, 1)]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    pow_one, mul_one] at h
  have e : ((X - C (-1)) * ((X - C 2) ^ 2 * (X - C 4)) : ℝ[X]) = (X - C (-1)) * (X - C 2) ^ 2 * (X - C 4) := by
    ring
  rw [e] at h
  obtain ⟨hd, hl⟩ := h
  refine ⟨hd, hl, (kraka _ (by rw [hd]; norm_num)).2.1 (by rw [hd]; decide) (by rw [hl]; norm_num)⟩

/-- Primer 3, korak 2: p(x) = a(x + 1)(x − 2)²(x − 4) (a ≠ 0) ima stopnjo 4.
trditev: MAT-SS-3/graf-polinoma#primer3-stopnja
besedilo: »Polinom je $p(x) = a\,(x + 1)(x - 2)^2(x - 4)$ in ima stopnjo $4$.« -/
theorem primer3_stopnja (a : ℝ) (ha : a ≠ 0) (p : ℝ[X]) (hp : p = C a * ((X - C (-1)) * (X - C 2) ^ 2 * (X - C 4))) : (∀ x :
    ℝ, p.eval x = a * (x + 1) * (x - 2) ^ 2 * (x - 4)) ∧ p.natDegree = 4 := by
  have h := primer3_kraka.1
  rw [natDegree_C_mul (by norm_num)] at h
  exact ⟨fun x => by simp [hp]; ring, by rw [hp, natDegree_C_mul ha, h]⟩
/-- Predpostavke trditve `primer3_stopnja` se dajo izpolniti (a = −0,5). -/
example := primer3_stopnja (-0.5) (by norm_num) _ rfl

/-- Primer 4, obrazec: model stopnje največ 3 je C(t) = a₃t³ + a₂t² + a₁t + a₀; meritev (t, c) da linearno enačbo za koeficiente.
trditev: MAT-SS-3/graf-polinoma#primer4-obrazec
besedilo: »$C(t) = a_3 t^3 + a_2 t^2 + a_1 t + a_0$; vsaka meritev $(t_i, C_i)$ da enačbo $C(t_i) = C_i$.« -/
theorem primer4_obrazec (f : ℝ[X]) (hf : f.natDegree ≤ 3) (t c : ℝ) : f.eval t = f.coeff 3 * t ^ 3 + f.coeff 2 * t ^ 2 + f.coeff 1 * t
    + f.coeff 0 ∧ (f.eval t = c ↔ f.coeff 3 * t ^ 3 + f.coeff 2 * t ^ 2 + f.coeff 1 * t + f.coeff 0 = c) := by
  have h : f.eval t = f.coeff 3 * t ^ 3 + f.coeff 2 * t ^ 2 + f.coeff 1 * t + f.coeff 0 := by
    rw [eval_eq_sum_range' (Nat.lt_succ_of_le hf)]; simp [Finset.sum_range_succ]; ring
  exact ⟨h, by rw [h]⟩
/-- Predpostavke trditve `primer4_obrazec` se dajo izpolniti (t³, meritev (2, 8)). -/
example := primer4_obrazec (X ^ 3) (natDegree_X_pow_le 3) 2 8

/-- Primer 4, korak 1: C(0) = 0 velja natanko tedaj, ko je a₀ = 0.
trditev: MAT-SS-3/graf-polinoma#primer4-prosti
besedilo: »Iz $C(0) = 0$ sledi $a_0 = 0$.« -/
theorem primer4_prosti (a₃ a₂ a₁ a₀ : ℝ) : a₃ * 0 ^ 3 + a₂ * 0 ^ 2 + a₁ * 0 + a₀ = 0 ↔ a₀ = 0 := by simp

/-- Primer 4, korak 2: pri a₀ = 0 so meritve (1, 25), (2, 32), (3, 27) enakovredne sistemu (druga in tretja enačba deljeni z 2 in 3).
trditev: MAT-SS-3/graf-polinoma#primer4-enacbe
besedilo: »Ostale tri meritve dajo sistem (drugo in tretjo enačbo smo delili z $2$ in $3$): $a_3 + a_2 + a_1 = 25$, $4a_3 + 2a_2 + a_1 = 16$, $9a_3 + 3a_2 + a_1 = 9$.« -/
theorem primer4_enacbe (a₃ a₂ a₁ : ℝ) (C : ℝ → ℝ) (hC : ∀ t, C t = a₃ * t ^ 3 + a₂ * t ^ 2 + a₁ * t + 0) : (C 1 = 25 ∧ C 2 = 32 ∧
    C 3 = 27) ↔ (a₃ + a₂ + a₁ = 25 ∧ 4 * a₃ + 2 * a₂ + a₁ = 16 ∧ 9 * a₃ + 3 * a₂ + a₁ = 9) := by
  simp only [hC]
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
/-- Predpostavke trditve `primer4_enacbe` se dajo izpolniti (1, −12, 36). -/
example := primer4_enacbe 1 (-12) 36 _ fun _ => rfl

/-- Primer 4, koraki 1–3: iz `C(0) = 0` je `a₀ = 0`; sistem `a₃ + a₂ + a₁ = 25`, `4a₃ + 2a₂ + a₁ = 16`, `9a₃ + 3a₂ + a₁ = 9` (po
deljenju z 2 in 3), razlike `3a₃ + a₂ = −9`, `5a₃ + a₂ = −7`, `2a₃ = 2`, ima edino rešitev `a₃ = 1`, `a₂ = −12`, `a₁ = 36`.
trditev: MAT-SS-3/graf-polinoma#primer4-sistem
besedilo: »Odštejemo zaporedni enačbi: $3a_3 + a_2 = -9$ in $5a_3 + a_2 = -7$. Od tod $2a_3 = 2$, torej $a_3 = 1$, $a_2 = -12$, $a_1 = 36$.« -/
theorem primer4_sistem (a₃ a₂ a₁ a₀ : ℝ) :
    (a₃ * 0 ^ 3 + a₂ * 0 ^ 2 + a₁ * 0 + a₀ = 0 ∧ a₃ * 1 ^ 3 + a₂ * 1 ^ 2 + a₁ * 1 + a₀ = 25 ∧
      a₃ * 2 ^ 3 + a₂ * 2 ^ 2 + a₁ * 2 + a₀ = 32 ∧ a₃ * 3 ^ 3 + a₂ * 3 ^ 2 + a₁ * 3 + a₀ = 27) ↔
    (a₃ = 1 ∧ a₂ = -12 ∧ a₁ = 36 ∧ a₀ = 0) := by
  constructor
  · rintro ⟨h0, h1, h2, h3⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-- Primer 4, koraka 4 in 5: `C(t) = t³ − 12t² + 36t = t(t − 6)²`; preizkus `C(4) = 4·4 = 16`.
trditev: MAT-SS-3/graf-polinoma#primer4-model
besedilo: »$C(t) = t^3 - 12t^2 + 36t = t\,(t - 6)^2$. 5. Preizkus s peto meritvijo: $C(4) = 4 \cdot 4 = 16$.« -/
theorem primer4_model : (∀ t : ℝ, t ^ 3 - 12 * t ^ 2 + 36 * t = t * (t - 6) ^ 2) ∧
    (4:ℝ) * (4 - 6) ^ 2 = 4 * 4 ∧ (4:ℝ) * 4 = 16 := ⟨fun t => by ring, by norm_num, by norm_num⟩

/-- Primer 4 (enoličnost): polinom stopnje največ 3 skozi `(0, 0)`, `(1, 25)`, `(2, 32)`, `(3, 27)` je natanko `t³ − 12t² + 36t`.
trditev: MAT-SS-3/graf-polinoma#primer4-enolicnost
besedilo: »$C(t) = t^3 - 12t^2 + 36t = t\,(t - 6)^2$.« -/
theorem primer4_enolicnost (f : ℝ[X]) (hf : f.natDegree ≤ 3) (h0 : f.eval 0 = 0) (h1 : f.eval 1 = 25) (h2 : f.eval 2 = 32) (h3 :
    f.eval 3 = 27) : f = X ^ 3 - 12 * X ^ 2 + 36 * X := by
  apply dolocen_s_tockami 3 f _ {0, 1, 2, 3} (by norm_num) hf (by compute_degree!)
  intro x hx
  simp only [Finset.mem_insert, Finset.mem_singleton] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> simp [h0, h1, h2, h3] <;> norm_num
/-- Predpostavke trditve `primer4_enolicnost` se dajo izpolniti. -/
example := primer4_enolicnost (X ^ 3 - 12 * X ^ 2 + 36 * X) (by compute_degree!) (by simp) (by simp; norm_num)
  (by simp; norm_num) (by simp; norm_num)

/-- Primer 4, koraka 6 in 7: `C(t) = 0` natanko pri `t = 0` in `t = 6` (6 je ničla stopnje 2); na `(0, 6)` je `C > 0`, za `t > 6` bi
koncentracija spet rasla.
trditev: MAT-SS-3/graf-polinoma#primer4-odgovor
besedilo: »Ničla $6$ je stopnje $2$: graf se osi dotakne in se obrne navzgor. Za $t > 6$ bi koncentracija spet rasla, česar brez nove tablete ni. 7. Odgovor: $C(t) = t\,(t - 6)^2$; po modelu zdravila v krvi ni več po $6$ urah, model velja za $0 \le t \le 6$.« -/
theorem primer4_odgovor : (∀ t : ℝ, t * (t - 6) ^ 2 = 0 ↔ t = 0 ∨ t = 6) ∧ rootMultiplicity 6 (X * (X - C 6) ^ 2 : ℝ[X]) = 2 ∧
    (∀ t : ℝ, 0 < t → t < 6 → 0 < t * (t - 6) ^ 2) ∧ (∀ s t : ℝ, 6 < s → s < t → s * (s - 6) ^ 2 < t * (t - 6) ^ 2) := by
  refine ⟨fun t => by rw [mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero], ?_,
    fun t h1 h2 => mul_pos h1 (kvadrat_pozitiven _ (by linarith)), fun s t hs hst => ?_⟩
  · have h0 : (X * (X - C 6) ^ 2 : ℝ[X]) ≠ 0 := mul_ne_zero X_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero _))
    rw [rootMultiplicity_mul h0, rootMultiplicity_X_sub_C_pow, rootMultiplicity_eq_zero (by simp)]
  · have h1 : (s - 6) ^ 2 < (t - 6) ^ 2 := by nlinarith
    nlinarith [sq_nonneg (s - 6)]
/-- Predpostavke trditve `primer4_odgovor` se dajo izpolniti (t = 1; 7 < 8). -/
example := And.intro (primer4_odgovor.2.2.1 1 (by norm_num) (by norm_num))
  (primer4_odgovor.2.2.2 7 8 (by norm_num) (by norm_num))

/-! ## Pogoste napake -/

/-- Primer 4, korak 5: model C(t) = t³ − 12t² + 36t da pri t = 4 vrednost 4·4 = 16, kot peta meritev (4, 16).
trditev: MAT-SS-3/graf-polinoma#primer4-preizkus
besedilo: »Preizkus s peto meritvijo: $C(4) = 4 \cdot 4 = 16$. Ujema se.« -/
theorem primer4_preizkus : (X ^ 3 - 12 * X ^ 2 + 36 * X : ℝ[X]).eval 4 = 4 * 4 ∧ (4:ℝ) * 4 = 16 := by constructor <;> norm_num

/-- Primer 4, korak 6: 6 je ničla stopnje 2 polinoma C(t) = t(t − 6)²; levo in desno od 6 je C > 0 (dotik), za t > 6 C strogo raste.
trditev: MAT-SS-3/graf-polinoma#primer4-dotik
besedilo: »Ničla $6$ je stopnje $2$: graf se osi dotakne in se obrne navzgor. Za $t > 6$ bi koncentracija spet rasla« -/
theorem primer4_dotik : rootMultiplicity 6 (X * (X - C 6) ^ 2 : ℝ[X]) = 2 ∧ (∀ t :
    ℝ, 0 < t → t ≠ 6 → 0 < t * (t - 6) ^ 2) ∧ StrictMonoOn (fun t : ℝ => t * (t - 6) ^ 2) (Set.Ici 6) := by
  refine ⟨primer4_odgovor.2.1, fun t h h6 => mul_pos h (kvadrat_pozitiven _ (sub_ne_zero.mpr h6)),
    fun s hs t _ hst => ?_⟩
  rcases (Set.mem_Ici.mp hs).eq_or_lt with rfl | h
  · simp only [sub_self]; nlinarith [mul_pos (by linarith : (0:ℝ) < t) (kvadrat_pozitiven (t - 6) (by linarith))]
  · exact primer4_odgovor.2.2.2 s t h hst
/-- Predpostavke trditve `primer4_dotik` se dajo izpolniti (t = 7). -/
example := primer4_dotik.2.1 7 (by norm_num) (by norm_num)

/-- Primer 4, korak 7: C(t) = t(t − 6)² je na 0 < t ≤ 6 prvič in edinkrat 0 po 6 urah; prej je C(t) > 0.
trditev: MAT-SS-3/graf-polinoma#primer4-koncni
besedilo: »Odgovor: $C(t) = t\,(t - 6)^2$; po modelu zdravila v krvi ni več po $6$ urah« -/
theorem primer4_koncni (C : ℝ → ℝ) (hC : ∀ t, C t = t ^ 3 - 12 * t ^ 2 + 36 * t) : (∀ t, C t = t * (t - 6) ^ 2) ∧ (∀ t, 0 < t ∧
    t ≤ 6 → (C t = 0 ↔ t = 6)) ∧ ∀ t, 0 < t ∧ t < 6 → 0 < C t := by
  have h : ∀ t, C t = t * (t - 6) ^ 2 := fun t => by rw [hC]; ring
  refine ⟨h, fun t ht => ?_, fun t ht => h t ▸ primer4_odgovor.2.2.1 t ht.1 ht.2⟩
  rw [h, primer4_odgovor.1, or_iff_right ht.1.ne']
/-- Predpostavke trditve `primer4_koncni` se dajo izpolniti (t = 1). -/
example := And.intro ((primer4_koncni _ fun _ => rfl).2.1 1 (by norm_num)) ((primer4_koncni _ fun _ => rfl).2.2 1 (by norm_num))

/-- Pogoste napake: pri `(x + 1)(x − 2)²` so predznaki od leve proti desni −, +, + (ne izmenično).
trditev: MAT-SS-3/graf-polinoma#napaka-predznaki
besedilo: »Pri $(x + 1)(x - 2)^2$ so predznaki od leve proti desni $-, +, +$.« -/
theorem napaka_predznaki : (∀ x : ℝ, x < -1 → (x + 1) * (x - 2) ^ 2 < 0) ∧ (∀ x : ℝ, -1 < x → x < 2 → 0 < (x + 1) * (x - 2) ^ 2) ∧
    (∀ x : ℝ, 2 < x → 0 < (x + 1) * (x - 2) ^ 2) := by
  refine ⟨fun x h => ?_, fun x h1 h2 => ?_, fun x h => ?_⟩
  · exact mul_neg_of_neg_of_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
  · exact mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
  · exact mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
/-- Predpostavke trditve `napaka_predznaki` se dajo izpolniti (x = −2, 0, 3). -/
example := And.intro (napaka_predznaki.1 (-2) (by norm_num)) (And.intro
  (napaka_predznaki.2.1 0 (by norm_num) (by norm_num)) (napaka_predznaki.2.2 3 (by norm_num)))

/-- Pogoste napake: pri `5 + 3x² − 2x³` odloča `−2x³`: desno `−∞`, levo `+∞`.
trditev: MAT-SS-3/graf-polinoma#napaka-kraka
besedilo: »Kraka iz prostega člena ali iz prvega zapisanega člena.** Pri $p(x) = 5 + 3x^2 - 2x^3$ kdo zagleda pozitivno $5$ in reče, da gre desni krak navzgor. Odloča pa člen z najvišjo potenco, $-2x^3$: desno $-\infty$, levo $+\infty$.« -/
theorem napaka_kraka : (5 + 3 * X ^ 2 - 2 * X ^ 3 : ℝ[X]).natDegree = 3 ∧ (5 + 3 * X ^ 2 - 2 * X ^ 3 :
    ℝ[X]).leadingCoeff = -2 ∧ Tendsto (fun x => (5 + 3 * X ^ 2 - 2 * X ^ 3 : ℝ[X]).eval x) atBot atTop ∧
    Tendsto (fun x => (5 + 3 * X ^ 2 - 2 * X ^ 3 : ℝ[X]).eval x) atTop atBot := by
  have hd : (5 + 3 * X ^ 2 - 2 * X ^ 3 : ℝ[X]).natDegree = 3 := by compute_degree!
  have hl : (5 + 3 * X ^ 2 - 2 * X ^ 3 : ℝ[X]).leadingCoeff = -2 := by
    rw [leadingCoeff, hd]; simp
  refine ⟨hd, hl, (kraka _ (by rw [hd]; norm_num)).2.2.2 (by rw [hd]; decide) (by rw [hl]; norm_num)⟩

/-- Pogoste napake: `(x − 1)²(x + 2)` ima dve različni ničli, a stopnjo 3.
trditev: MAT-SS-3/graf-polinoma#napaka-stopnja
besedilo: »Stopnja je enaka številu ničel.** Polinom $(x - 1)^2(x + 2)$ ima dve različni ničli, a stopnjo $3$.« -/
theorem napaka_stopnja : (∀ x : ℝ, (x - 1) ^ 2 * (x + 2) = 0 ↔ x = 1 ∨ x = -2) ∧ ((X - C 1) ^ 2 * (X - C (-2)) :
    ℝ[X]).natDegree = 3 := by
  refine ⟨fun x => by rw [mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero, add_eq_zero_iff_eq_neg], ?_⟩
  rw [natDegree_mul (pow_ne_zero _ (X_sub_C_ne_zero _)) (X_sub_C_ne_zero _), natDegree_pow, natDegree_X_sub_C,
    natDegree_X_sub_C]

/-- Pogoste napake (model velja povsod): `v(d) = d³ − 9d² + 24d − 20` gre za velike `d` v `+∞`.
trditev: MAT-SS-3/graf-polinoma#napaka-model
besedilo: »Polinom iz primera 2 gre za velike $d$ v $+\infty$« -/
theorem napaka_model : Tendsto (fun d => (X ^ 3 - 9 * X ^ 2 + 24 * X - 20 : ℝ[X]).eval d) atTop atTop := by
  have hd : (X ^ 3 - 9 * X ^ 2 + 24 * X - 20 : ℝ[X]).natDegree = 3 := by compute_degree!
  have hl : (X ^ 3 - 9 * X ^ 2 + 24 * X - 20 : ℝ[X]).leadingCoeff = 1 := by
    rw [leadingCoeff, hd]; simp [coeff_X]
  exact ((kraka _ (by rw [hd]; norm_num)).2.2.1 (by rw [hd]; decide) (by rw [hl]; norm_num)).2

/-! ## Za maturo -/

/-- Naloga 1 (in `<<RACUN`): `x³ − 4x² + 4x = x(x² − 4x + 4) = x(x − 2)²`; ničli 0 (stopnje 1) in 2 (stopnje 2); `x³ − 4x² + 4x ≤ 0`
natanko za `x ∈ (−∞, 0] ∪ {2}`.
trditev: MAT-SS-3/graf-polinoma#matura1
besedilo: »Razcep: $x^3 - 4x^2 + 4x = x(x^2 - 4x + 4) = x(x - 2)^2$. Ničli sta $0$ (stopnje $1$) in $2$ (stopnje $2$). 2. Vodilni koeficient je pozitiven, zato je za $x > 2$ polinom pozitiven. Pri $2$ (soda stopnja) se predznak ne zamenja: na $(0, 2)$ je pozitiven. Pri $0$ (liha stopnja) se zamenja: za $x < 0$ je negativen. 3. Polinom je negativen za $x < 0$, enak $0$ pa pri $x = 0$ in $x = 2$. 4. Odgovor: $x \in (-\infty, 0] \cup \{2\}$.« -/
theorem matura1 : (∀ x : ℝ, x ^ 3 - 4 * x ^ 2 + 4 * x = x * (x ^ 2 - 4 * x + 4) ∧
    x * (x ^ 2 - 4 * x + 4) = x * (x - 2) ^ 2) ∧ rootMultiplicity 0 (X * (X - C 2) ^ 2 : ℝ[X]) = 1 ∧
    rootMultiplicity 2 (X * (X - C 2) ^ 2 : ℝ[X]) = 2 ∧ ∀ x : ℝ, x ^ 3 - 4 * x ^ 2 + 4 * x ≤ 0 ↔ x ≤ 0 ∨ x = 2 := by
  have h0 : (X * (X - C 2) ^ 2 : ℝ[X]) ≠ 0 := mul_ne_zero X_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero _))
  have hX : (X : ℝ[X]) = X - C 0 := by simp
  refine ⟨fun x => ⟨by ring, by ring⟩, ?_, ?_, fun x => ?_⟩
  · rw [rootMultiplicity_mul h0, stopnja_v_potenci, hX, rootMultiplicity_X_sub_C]; norm_num
  · rw [rootMultiplicity_mul h0, stopnja_v_potenci, hX, rootMultiplicity_X_sub_C]; norm_num
  · rw [show x ^ 3 - 4 * x ^ 2 + 4 * x = x * (x - 2) ^ 2 by ring, ← not_lt, produkt_s_kvadratom, not_and_or, not_lt,
      not_not, sub_eq_zero]

/-- Naloga 1, korak 1: x³ − 4x² + 4x = x(x² − 4x + 4) = x(x − 2)²; 0 je ničla stopnje 1, 2 ničla stopnje 2.
trditev: MAT-SS-3/graf-polinoma#matura1-razcep
besedilo: »Razcep: $x^3 - 4x^2 + 4x = x(x^2 - 4x + 4) = x(x - 2)^2$. Ničli sta $0$ (stopnje $1$) in $2$ (stopnje $2$).« -/
theorem matura1_razcep : (∀ x : ℝ, x ^ 3 - 4 * x ^ 2 + 4 * x = x * (x ^ 2 - 4 * x + 4) ∧
      x * (x ^ 2 - 4 * x + 4) = x * (x - 2) ^ 2) ∧
    rootMultiplicity 0 (X ^ 3 - 4 * X ^ 2 + 4 * X : ℝ[X]) = 1 ∧
    rootMultiplicity 2 (X ^ 3 - 4 * X ^ 2 + 4 * X : ℝ[X]) = 2 := by
  rw [show (X ^ 3 - 4 * X ^ 2 + 4 * X : ℝ[X]) = X * (X - C 2) ^ 2 by simp only [map_ofNat]; ring]
  exact ⟨matura1.1, matura1.2.1, matura1.2.2.1⟩

/-- Naloga 1, korak 2: polinom x³ − 4x² + 4x je pozitiven za x > 2 in na (0, 2), negativen za x < 0.
trditev: MAT-SS-3/graf-polinoma#matura1-predznaki
besedilo: »Vodilni koeficient je pozitiven, zato je za $x > 2$ polinom pozitiven. Pri $2$ (soda stopnja) se predznak ne zamenja: na $(0, 2)$ je pozitiven. Pri $0$ (liha stopnja) se zamenja: za $x < 0$ je negativen.« -/
theorem matura1_predznaki (x : ℝ) : (2 < x → 0 < x ^ 3 - 4 * x ^ 2 + 4 * x) ∧ (0 < x ∧ x < 2 → 0 < x ^ 3 - 4 * x ^ 2 + 4 * x) ∧
    (x < 0 → x ^ 3 - 4 * x ^ 2 + 4 * x < 0) := by
  rw [show x ^ 3 - 4 * x ^ 2 + 4 * x = x * (x - 2) ^ 2 by ring]
  exact ⟨fun h => mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith)),
    fun h => mul_pos h.1 (kvadrat_pozitiven _ (by linarith)),
    fun h => mul_neg_of_neg_of_pos h (kvadrat_pozitiven _ (by linarith))⟩
/-- Predpostavke trditve `matura1_predznaki` se dajo izpolniti (x = 3, 1, −1). -/
example := And.intro ((matura1_predznaki 3).1 (by norm_num)) (And.intro ((matura1_predznaki 1).2.1 (by norm_num))
  ((matura1_predznaki (-1)).2.2 (by norm_num)))

/-- Naloga 1, korak 3: polinom je negativen natanko za x < 0, enak 0 natanko pri x = 0 in x = 2.
trditev: MAT-SS-3/graf-polinoma#matura1-nicle
besedilo: »Polinom je negativen za $x < 0$, enak $0$ pa pri $x = 0$ in $x = 2$.« -/
theorem matura1_nicle (x : ℝ) : (x ^ 3 - 4 * x ^ 2 + 4 * x < 0 ↔ x < 0) ∧ (x ^ 3 - 4 * x ^ 2 + 4 * x = 0 ↔ x = 0 ∨ x = 2) := by
  have h0 : x ^ 3 - 4 * x ^ 2 + 4 * x = 0 ↔ x = 0 ∨ x = 2 := by
    rw [show x ^ 3 - 4 * x ^ 2 + 4 * x = x * (x - 2) ^ 2 by ring, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero]
  refine ⟨⟨fun h => ?_, (matura1_predznaki x).2.2⟩, h0⟩
  rcases (matura1.2.2.2 x).1 h.le with h1 | h1
  · exact h1.lt_of_ne fun h2 => h.ne (h0.2 (Or.inl h2))
  · exact absurd (h0.2 (Or.inr h1)) h.ne

/-- Naloga 2 a) (in `<<RACUN`): Horner z 2 na `−1, 0, 3, 2`: −1, −2, −1, ostanek 0, torej `p(2) = 0`; količnik `−x² − 2x − 1 = −(x +
1)²` in `p(x) = −(x − 2)(x + 1)²`.
trditev: MAT-SS-3/graf-polinoma#matura2a
besedilo: »a) Hornerjev algoritem z $2$ na koeficientih $-1, 0, 3, 2$: $-1$; $-2$; $-1$; $0$. Ostanek $0$ pomeni $p(2) = 0$, količnik je $-x^2 - 2x - 1 = -(x + 1)^2$. 2. a) $p(x) = -(x - 2)(x + 1)^2$.« -/
theorem matura2a : (-1:ℝ) * 2 + 0 = -2 ∧ (-2:ℝ) * 2 + 3 = -1 ∧ (-1:ℝ) * 2 + 2 = 0 ∧ -((2:ℝ) ^ 3) + 3 * 2 + 2 = 0 ∧ (∀ x :
    ℝ, -x ^ 3 + 3 * x + 2 = (x - 2) * (-x ^ 2 - 2 * x - 1)) ∧ (∀ x : ℝ, -x ^ 2 - 2 * x - 1 = -(x + 1) ^ 2) ∧ (∀ x :
    ℝ, -x ^ 3 + 3 * x + 2 = -(x - 2) * (x + 1) ^ 2) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x => by ring, fun x => by ring, fun x => by ring⟩

/-- Naloga 2 a), korak 1: Horner z 2 na −1, 0, 3, 2 da −1, −2, −1, 0, torej p(2) = 0 in p(x) = (x − 2)(−x² − 2x − 1); količnik je −(x +
1)².
trditev: MAT-SS-3/graf-polinoma#matura2a-horner
besedilo: »a) Hornerjev algoritem z $2$ na koeficientih $-1, 0, 3, 2$: $-1$; $-2$; $-1$; $0$. Ostanek $0$ pomeni $p(2) = 0$, količnik je $-x^2 - 2x - 1 = -(x + 1)^2$.« -/
theorem matura2a_horner (p : ℝ → ℝ) (hp : ∀ x, p x = -x ^ 3 + 3 * x + 2) : ((-1:ℝ) * 2 + 0 = -2 ∧ (-2:ℝ) * 2 + 3 = -1 ∧
    (-1:ℝ) * 2 + 2 = 0) ∧ p 2 = 0 ∧ (∀ x, p x = (x - 2) * (-x ^ 2 - 2 * x - 1) + 0) ∧ ∀ x : ℝ, -x ^ 2 - 2 * x - 1 = -(x + 1) ^ 2 :=
  ⟨by norm_num, by rw [hp]; norm_num, fun x => by rw [hp]; ring, fun x => by ring⟩
/-- Predpostavke trditve `matura2a_horner` se dajo izpolniti (p iz naloge). -/
example := matura2a_horner _ fun _ => rfl

/-- Naloga 2 a), korak 2: p = −(x − 2)(x + 1)² (enakost polinomov).
trditev: MAT-SS-3/graf-polinoma#matura2a-razcep
besedilo: »a) $p(x) = -(x - 2)(x + 1)^2$.« -/
theorem matura2a_razcep : (-X ^ 3 + 3 * X + 2 : ℝ[X]) = -(X - 2) * (X + 1) ^ 2 := by ring

/-- Naloga 2 b): ničli −1 (stopnje 2) in 2 (stopnje 1); `p(0) = 2`; vodilni člen `−x³`: levi krak `+∞`, desni `−∞`.
trditev: MAT-SS-3/graf-polinoma#matura2b
besedilo: »b) Ničli: $-1$ stopnje $2$ (graf se osi dotakne) in $2$ stopnje $1$ (graf os seka). $p(0) = 2$, presečišče z osjo $y$ je $(0, 2)$. 4. b) Vodilni člen je $-x^3$: stopnja je liha, koeficient negativen, zato gre levi krak v $+\infty$, desni v $-\infty$.« -/
theorem matura2b : rootMultiplicity (-1) (C (-1) * (X - C 2) * (X - C (-1)) ^ 2 : ℝ[X]) = 2 ∧
    rootMultiplicity 2 (C (-1) * (X - C 2) * (X - C (-1)) ^ 2 : ℝ[X]) = 1 ∧ -((0:ℝ) ^ 3) + 3 * 0 + 2 = 2 ∧
    (-X ^ 3 + 3 * X + 2 : ℝ[X]).natDegree = 3 ∧ (-X ^ 3 + 3 * X + 2 : ℝ[X]).leadingCoeff = -1 ∧
    Tendsto (fun x => (-X ^ 3 + 3 * X + 2 : ℝ[X]).eval x) atBot atTop ∧ Tendsto (fun x => (-X ^ 3 + 3 * X + 2 :
    ℝ[X]).eval x) atTop atBot := by
  have h0 : (C (-1) * (X - C 2) * (X - C (-1)) ^ 2 : ℝ[X]) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by simp) (X_sub_C_ne_zero _)) (pow_ne_zero _ (X_sub_C_ne_zero _))
  have h1 := left_ne_zero_of_mul h0
  have hd : (-X ^ 3 + 3 * X + 2 : ℝ[X]).natDegree = 3 := by compute_degree!
  have hl : (-X ^ 3 + 3 * X + 2 : ℝ[X]).leadingCoeff = -1 := by
    rw [leadingCoeff, hd]; simp [coeff_X]
  refine ⟨?_, ?_, by norm_num, hd, hl,
    (kraka _ (by rw [hd]; norm_num)).2.2.2 (by rw [hd]; decide) (by rw [hl]; norm_num)⟩ <;>
  (rw [rootMultiplicity_mul h0, rootMultiplicity_mul h1, rootMultiplicity_C, stopnja_v_potenci,
      rootMultiplicity_X_sub_C]; norm_num)

/-- Naloga 2 b), korak 3: ničla −1 je stopnje 2 (blizu nje je p na obeh straneh pozitiven: dotik), ničla 2 stopnje 1 (predznak se
zamenja: sekanje), drugih ničel ni; p(0) = 2, presečišče z osjo y je (0, 2).
trditev: MAT-SS-3/graf-polinoma#matura2b-nicle
besedilo: »b) Ničli: $-1$ stopnje $2$ (graf se osi dotakne) in $2$ stopnje $1$ (graf os seka). $p(0) = 2$, presečišče z osjo $y$ je $(0, 2)$.« -/
theorem matura2b_nicle (p : ℝ[X]) (hp : p = -X ^ 3 + 3 * X + 2) : rootMultiplicity (-1) p = 2 ∧ rootMultiplicity 2 p = 1 ∧ (∀ x :
    ℝ, p.eval x = 0 ↔ x = -1 ∨ x = 2) ∧ (∀ x : ℝ, x < 2 ∧ x ≠ -1 → 0 < p.eval x) ∧ (∀ x : ℝ, 2 < x → p.eval x < 0) ∧ p.eval 0 = 2 := by
  have e : p = C (-1) * (X - C 2) * (X - C (-1)) ^ 2 := by
    rw [hp]; simp only [map_neg, map_one, map_ofNat]; ring
  have hv : ∀ x : ℝ, p.eval x = -(x - 2) * (x + 1) ^ 2 := fun x => by rw [hp]; simp; ring
  refine ⟨by rw [e]; exact matura2b.1, by rw [e]; exact matura2b.2.1, fun x => ?_, fun x h => ?_, fun x h => ?_,
    by rw [hv]; norm_num⟩
  · rw [hv, mul_eq_zero, pow_eq_zero_iff two_ne_zero, neg_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, or_comm]
  · rw [hv]
    exact mul_pos (by linarith [h.1]) (kvadrat_pozitiven _ fun h' => h.2 (add_eq_zero_iff_eq_neg.mp h'))
  · rw [hv]; exact mul_neg_of_neg_of_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
/-- Predpostavke trditve `matura2b_nicle` se dajo izpolniti (x = 0 in x = 3). -/
example := And.intro ((matura2b_nicle _ rfl).2.2.2.1 0 (by norm_num)) ((matura2b_nicle _ rfl).2.2.2.2.1 3 (by norm_num))

/-- Naloga 2 b): predznaki od desne: za `x > 2` negativen, na `(−1, 2)` pozitiven, za `x < −1` pozitiven.
trditev: MAT-SS-3/graf-polinoma#matura2b-predznaki
besedilo: »b) Predznaki od desne: za $x > 2$ negativen; pri $2$ se zamenja, na $(-1, 2)$ pozitiven; pri $-1$ (soda) ostane, za $x < -1$ pozitiven.« -/
theorem matura2b_predznaki : (∀ x : ℝ, 2 < x → -(x - 2) * (x + 1) ^ 2 < 0) ∧ (∀ x :
    ℝ, -1 < x → x < 2 → 0 < -(x - 2) * (x + 1) ^ 2) ∧ (∀ x : ℝ, x < -1 → 0 < -(x - 2) * (x + 1) ^ 2) := by
  refine ⟨fun x h => ?_, fun x h1 h2 => ?_, fun x h => ?_⟩
  · exact mul_neg_of_neg_of_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
  · exact mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
  · exact mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith))
/-- Predpostavke trditve `matura2b_predznaki` se dajo izpolniti (x = 3, 0, −2). -/
example := And.intro (matura2b_predznaki.1 3 (by norm_num)) (And.intro
  (matura2b_predznaki.2.1 0 (by norm_num) (by norm_num)) (matura2b_predznaki.2.2 (-2) (by norm_num)))

/-- Naloga 2 c) (in `<<RACUN`): `−x³ + 3x + 2 > 0` natanko za `x ∈ (−∞, −1) ∪ (−1, 2)`.
trditev: MAT-SS-3/graf-polinoma#matura2c
besedilo: »neenačba velja za $x \in (-\infty, -1) \cup (-1, 2)$« -/
theorem matura2c (x : ℝ) : 0 < -x ^ 3 + 3 * x + 2 ↔ x < -1 ∨ (-1 < x ∧ x < 2) := by
  rw [show -x ^ 3 + 3 * x + 2 = -(x - 2) * (x + 1) ^ 2 by ring, produkt_s_kvadratom]
  constructor
  · rintro ⟨h1, h2⟩
    exact (lt_or_gt_of_ne h2).imp (fun h => by linarith) fun h => ⟨by linarith, by linarith⟩
  · rintro (h | h)
    exacts [⟨by linarith, fun h1 => by linarith⟩, ⟨by linarith [h.2], fun h1 => by linarith [h.1]⟩]

/-- Naloga 2 c), korak 6: p(x) > 0 natanko za x < 2 in x ≠ −1.
trditev: MAT-SS-3/graf-polinoma#matura2c-levo
besedilo: »c) $p(x) > 0$ velja povsod levo od $2$, razen v ničli $-1$.« -/
theorem matura2c_levo (x : ℝ) : 0 < -x ^ 3 + 3 * x + 2 ↔ x < 2 ∧ x ≠ -1 := by
  rw [matura2c]
  constructor
  · rintro (h | h)
    exacts [⟨by linarith, h.ne⟩, ⟨h.2, h.1.ne'⟩]
  · rintro ⟨h2, h⟩
    exact (lt_or_gt_of_ne h).imp id fun h1 => ⟨h1, h2⟩

/-- Naloga 3 a) (in `<<RACUN`): `v(d) = a·d·(d − 8)²` in `v(2) = a·2·36 = 72a = 36` natanko pri `a = 1/2`.
trditev: MAT-SS-3/graf-polinoma#matura3a-a
besedilo: »a) Iz $v(2) = a \cdot 2 \cdot 36 = 72a = 36$ sledi $a = \frac{1}{2}$, torej $v(d) = \frac{1}{2}\,d\,(d - 8)^2$.« -/
theorem matura3a_a (a : ℝ) : a * 2 * (2 - 8) ^ 2 = a * 2 * 36 ∧ a * 2 * 36 = 72 * a ∧ (a * 2 * (2 - 8) ^ 2 = 36 ↔ a = 1 / 2) := by
  refine ⟨by norm_num, by ring, ?_⟩
  constructor <;> intro h <;> norm_num at * <;> linarith

/-- Polinom x(x − 8)² ima stopnjo 3.
pomozno -/
theorem stopnja_x_osem : (X * (X - C 8) ^ 2 : ℝ[X]).natDegree = 3 := by
  rw [natDegree_mul X_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero _)), natDegree_pow, natDegree_X_sub_C, natDegree_X]

/-- Polinom stopnje največ 3, deljiv z x in (x − 8)², je večkratnik polinoma x(x − 8)².
pomozno -/
theorem oblika_x_osem (v : ℝ[X]) (hv : v ≠ 0) (hd : v.natDegree ≤ 3) (h0 : X ∣ v) (h8 : (X - C 8) ^ 2 ∣ v) : ∃ a :
    ℝ, v = C a * (X * (X - C 8) ^ 2) := by
  have hco : IsCoprime (X : ℝ[X]) ((X - C 8) ^ 2) := by
    have := isCoprime_X_sub_C_of_isUnit_sub (R := ℝ) (a := 0) (b := 8) (isUnit_iff_ne_zero.mpr (by norm_num))
    simpa using this.pow_right (n := 2)
  exact enolicen_iz_deljivosti v _ (monic_X.mul ((monic_X_sub_C _).pow _)) (hco.mul_dvd h0 h8) hv (stopnja_x_osem ▸ hd)

/-- Naloga 3 a) (enoličnost): polinom tretje stopnje z ničlo 0 (`d ∣ v`), dotikom osi pri 8 (`(d − 8)² ∣ v`) in `v(2) = 36` je natanko
`v(d) = ½·d·(d − 8)²`.
trditev: MAT-SS-3/graf-polinoma#matura3a
besedilo: »a) Ničli sta $0$ in $8$. Dotik pri $8$ pomeni sodo stopnjo ničle, torej faktor $(d - 8)^2$. Polinom je tretje stopnje, zato ostane za ničlo $0$ faktor $d$: $v(d) = a\,d\,(d - 8)^2$. 2. a) Iz $v(2) = a \cdot 2 \cdot 36 = 72a = 36$ sledi $a = \frac{1}{2}$, torej $v(d) = \frac{1}{2}\,d\,(d - 8)^2$.« -/
theorem matura3a (v : ℝ[X]) (hd : v.natDegree = 3) (h0 : X ∣ v) (h8 : (X - C 8) ^ 2 ∣ v) (h2 : v.eval 2 = 36) :
    v = C (1 / 2) * (X * (X - C 8) ^ 2) := by
  obtain ⟨a, ha⟩ := oblika_x_osem v (by rintro rfl; simp at hd) hd.le h0 h8
  rw [ha] at h2 ⊢
  simp at h2
  congr 2
  norm_num at h2 ⊢
  linarith
/-- Predpostavke trditve `matura3a` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]).natDegree = 3 ∧ X ∣ (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]) ∧ (X - C 8) ^ 2 ∣ (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]) ∧ (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]).eval 2 = 36 := by
    refine ⟨?_, (dvd_mul_right _ _).mul_left _, (dvd_mul_left _ _).mul_left _, by simp; norm_num⟩
    rw [natDegree_C_mul (by norm_num), stopnja_x_osem]
  matura3a (hd := w.1) (h0 := w.2.1) (h8 := w.2.2.1) (h2 := w.2.2.2)

/-- Naloga 3 a), korak 1: polinom tretje stopnje z ničlama 0 in 8, pri čemer je stopnja ničle 8 soda (dotik), je a·d·(d − 8)².
trditev: MAT-SS-3/graf-polinoma#matura3a-oblika
besedilo: »a) Ničli sta $0$ in $8$. Dotik pri $8$ pomeni sodo stopnjo ničle, torej faktor $(d - 8)^2$. Polinom je tretje stopnje, zato ostane za ničlo $0$ faktor $d$: $v(d) = a\,d\,(d - 8)^2$.« -/
theorem matura3a_oblika (v : ℝ[X]) (hd : v.natDegree = 3) (h0 : v.eval 0 = 0) (h8 : v.eval 8 = 0) (he :
    Even (rootMultiplicity 8 v)) : (X - C 8) ^ 2 ∣ v ∧ ∃ a : ℝ, a ≠ 0 ∧ v = C a * (X * (X - C 8) ^ 2) := by
  have hv : v ≠ 0 := by rintro rfl; simp at hd
  have h1 : 0 < rootMultiplicity 8 v := (rootMultiplicity_pos hv).mpr h8
  have h2 : (X - C 8) ^ 2 ∣ v :=
    (pow_dvd_pow _ (by obtain ⟨k, hk⟩ := he; omega)).trans (pow_rootMultiplicity_dvd v 8)
  obtain ⟨a, ha⟩ := oblika_x_osem v hv hd.le (by rw [X_dvd_iff, coeff_zero_eq_eval_zero, h0]) h2
  exact ⟨h2, a, by rintro rfl; simp [ha] at hv, ha⟩
/-- Predpostavke trditve `matura3a_oblika` se dajo izpolniti (v = d(d − 8)²). -/
example := matura3a_oblika (X * (X - C 8) ^ 2)
  stopnja_x_osem (by simp) (by simp) (by
    rw [rootMultiplicity_mul (mul_ne_zero X_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero _))), rootMultiplicity_X_sub_C_pow,
      rootMultiplicity_eq_zero (by simp)]; decide)

/-- Naloga 3 b), c) (in `<<RACUN`): `v(5) = ½·5·9 = 22,5`; `v(4) = ½·4·16 = 32`; `v(d) = 32` je enakovredno `d³ − 16d² + 64d − 64 = 0`;
Horner s 4: 1, −12, 16, 0; `d(d − 8)² − 64 = (d − 4)(d² − 12d + 16)`.
trditev: MAT-SS-3/graf-polinoma#matura3bc
besedilo: »b) $v(5) = \frac{1}{2} \cdot 5 \cdot 9 = 22{,}5\,\mathrm{cm}$. 4. c) $v(4) = \frac{1}{2} \cdot 4 \cdot 16 = 32$, zato je $d = 4$ rešitev. Enačba $\frac{1}{2}\,d\,(d - 8)^2 = 32$ je enakovredna $d^3 - 16d^2 + 64d - 64 = 0$. 5. c) Horner s $4$ na $1, -16, 64, -64$: $1$; $-12$; $16$; $0$. Količnik je $d^2 - 12d + 16$.« -/
theorem matura3bc : (1 / 2 : ℝ) * 5 * (5 - 8) ^ 2 = 1 / 2 * 5 * 9 ∧ (1 / 2 : ℝ) * 5 * 9 = 22.5 ∧ (1 / 2 :
    ℝ) * 4 * (4 - 8) ^ 2 = 1 / 2 * 4 * 16 ∧ (1 / 2 : ℝ) * 4 * 16 = 32 ∧ (∀ d : ℝ, 1 / 2 * d * (d - 8) ^ 2 = 32 ↔
    d ^ 3 - 16 * d ^ 2 + 64 * d - 64 = 0) ∧ (1:ℝ) * 4 - 16 = -12 ∧ (-12:ℝ) * 4 + 64 = 16 ∧ (16:ℝ) * 4 - 64 = 0 ∧ (∀ d :
    ℝ, d * (d - 8) ^ 2 - 64 = (d - 4) * (d ^ 2 - 12 * d + 16)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun d => ?_, by norm_num, by norm_num,
    by norm_num, fun d => by ring⟩
  constructor <;> intro h <;> nlinarith [h]

/-- Naloga 3 b): v(5) = ½·5·9 = 22,5 za v(d) = ½·d·(d − 8)².
trditev: MAT-SS-3/graf-polinoma#matura3b
besedilo: »b) $v(5) = \frac{1}{2} \cdot 5 \cdot 9 = 22{,}5\,\mathrm{cm}$.« -/
theorem matura3b (v : ℝ → ℝ) (hv : ∀ d, v d = 1 / 2 * d * (d - 8) ^ 2) :
    v 5 = 1 / 2 * 5 * 9 ∧ v 5 = 22.5 := by simp only [hv]; norm_num
/-- Predpostavke trditve `matura3b` se dajo izpolniti (v iz naloge). -/
example := matura3b _ fun _ => rfl

/-- Naloga 3 c), korak 4: v(4) = ½·4·16 = 32, torej je d = 4 rešitev; enačba ½·d·(d − 8)² = 32 je enakovredna d³ − 16d² + 64d − 64 = 0.
trditev: MAT-SS-3/graf-polinoma#matura3c-enacba
besedilo: »c) $v(4) = \frac{1}{2} \cdot 4 \cdot 16 = 32$, zato je $d = 4$ rešitev. Enačba $\frac{1}{2}\,d\,(d - 8)^2 = 32$ je enakovredna $d^3 - 16d^2 + 64d - 64 = 0$.« -/
theorem matura3c_enacba : (1 / 2 : ℝ) * 4 * (4 - 8) ^ 2 = 1 / 2 * 4 * 16 ∧ (1 / 2 : ℝ) * 4 * 16 = 32 ∧ ∀ d :
    ℝ, 1 / 2 * d * (d - 8) ^ 2 = 32 ↔ d ^ 3 - 16 * d ^ 2 + 64 * d - 64 = 0 := ⟨by norm_num, by norm_num, matura3bc.2.2.2.2.1⟩

/-- Naloga 3 c) (in `<<RACUN`): `d² − 12d + 16 = 0` natanko pri `d = 6 ± 2√5`.
trditev: MAT-SS-3/graf-polinoma#matura3c-kvadratna
besedilo: »c) $d^2 - 12d + 16 = 0$ da $d = 6 \pm 2\sqrt{5}$,« -/
theorem matura3c_kvadratna (d : ℝ) : d ^ 2 - 12 * d + 16 = 0 ↔ d = 6 - 2 * Real.sqrt 5 ∨ d = 6 + 2 * Real.sqrt 5 := by
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hf : d ^ 2 - 12 * d + 16 = (d - (6 - 2 * Real.sqrt 5)) * (d - (6 + 2 * Real.sqrt 5)) := by
    linear_combination (4 : ℝ) * h5
  rw [hf, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Pomožna trditev: `2,236067 < √5 < 2,236068`.
pomozno -/
theorem sqrt5_meje : (2.236067 : ℝ) < Real.sqrt 5 ∧ Real.sqrt 5 < 2.236068 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Naloga 3 c), d) (in `<<RACUN`): `6 − 2√5 ≈ 1,5279`, `6 + 2√5 ≈ 10,4721 > 8` (zunaj območja), `2√5 − 2 ≈ 2,4721` dneva, `(2√5 −
2)·24 ≈ 59,33` h, zaokroženo 59 ur.
trditev: MAT-SS-3/graf-polinoma#matura3-priblizki
besedilo: »torej $d \approx 1{,}5279$ ali $d \approx 10{,}4721$. Druga rešitev je zunaj območja modela $0 \le d \le 8$. 7. d) Pri $d = 2$ je $v = 36 > 32$, zato je gladina vsaj $32\,\mathrm{cm}$ nad običajno med $d = 6 - 2\sqrt{5}$ in $d = 4$. Med $4$ in $8$ ni več nobene rešitve, zato tam ostane pod $32\,\mathrm{cm}$. 8. d) Trajanje: $4 - (6 - 2\sqrt{5}) = 2\sqrt{5} - 2 \approx 2{,}4721$ dneva $\approx 59{,}33\,\mathrm{h}$.« -/
theorem matura3_priblizki : |6 - 2 * Real.sqrt 5 - 1.5279| < 0.00005 ∧ |6 + 2 * Real.sqrt 5 - 10.4721| < 0.00005 ∧
    8 < 6 + 2 * Real.sqrt 5 ∧ |2 * Real.sqrt 5 - 2 - 2.4721| < 0.00005 ∧ |(2 * Real.sqrt 5 - 2) * 24 - 59.33| < 0.005 ∧
    |(2 * Real.sqrt 5 - 2) * 24 - 59| < 0.5 := by
  obtain ⟨h1, h2⟩ := sqrt5_meje
  refine ⟨?_, ?_, by linarith, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 3 c), d): na območju `0 ≤ d ≤ 8` je `v(d) = 32` natanko pri `d = 6 − 2√5` in `d = 4`, gladina je vsaj 32 cm nad običajno
natanko na `[6 − 2√5, 4]`, zapornica je odprta `4 − (6 − 2√5) = 2√5 − 2` dneva.
trditev: MAT-SS-3/graf-polinoma#matura3d
besedilo: »d) Pri $d = 2$ je $v = 36 > 32$, zato je gladina vsaj $32\,\mathrm{cm}$ nad običajno med $d = 6 - 2\sqrt{5}$ in $d = 4$. Med $4$ in $8$ ni več nobene rešitve, zato tam ostane pod $32\,\mathrm{cm}$. 8. d) Trajanje: $4 - (6 - 2\sqrt{5}) = 2\sqrt{5} - 2 \approx 2{,}4721$ dneva« -/
theorem matura3d : (∀ d : ℝ, 0 ≤ d → d ≤ 8 → (1 / 2 * d * (d - 8) ^ 2 = 32 ↔ d = 6 - 2 * Real.sqrt 5 ∨ d = 4)) ∧ (∀ d :
    ℝ, 0 ≤ d → d ≤ 8 → (32 ≤ 1 / 2 * d * (d - 8) ^ 2 ↔ 6 - 2 * Real.sqrt 5 ≤ d ∧ d ≤ 4)) ∧ (1 / 2 : ℝ) * 2 * (2 - 8) ^ 2 = 36 ∧
    (4:ℝ) - (6 - 2 * Real.sqrt 5) = 2 * Real.sqrt 5 - 2 := by
  obtain ⟨s1, s2⟩ := sqrt5_meje
  have key : ∀ d : ℝ, 1 / 2 * d * (d - 8) ^ 2 - 32 =
      (d - (6 - 2 * Real.sqrt 5)) * (d - 4) * (1 / 2 * (d - (6 + 2 * Real.sqrt 5))) := by
    intro d
    linear_combination (2 : ℝ) * (d - 4) * (Real.sq_sqrt (by norm_num) : Real.sqrt 5 ^ 2 = 5)
  have hb : ∀ d ≤ (8:ℝ), 1 / 2 * (d - (6 + 2 * Real.sqrt 5)) < 0 := fun d h => by linarith
  refine ⟨fun d _ h8 => ?_, fun d _ h8 => ?_, by norm_num, by ring⟩
  · rw [← sub_eq_zero, key, mul_eq_zero, or_iff_left (hb d h8).ne, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [← sub_nonneg, key]
    refine Iff.trans ⟨fun h => ?_, fun h => mul_nonneg_of_nonpos_of_nonpos h (hb d h8).le⟩
      (sub_mul_sub_nonpos_iff d (by linarith : 6 - 2 * Real.sqrt 5 ≤ 4))
    by_contra hc
    exact absurd h (not_le.mpr (mul_neg_of_pos_of_neg (not_le.mp hc) (hb d h8)))
/-- Predpostavke trditve `matura3d` se dajo izpolniti (d = 2). -/
example := And.intro (matura3d.1 2 (by norm_num) (by norm_num)) (matura3d.2.1 2 (by norm_num) (by norm_num))

/-- Naloga 3 d), korak 7: v(2) = 36 > 32; na [6 − 2√5, 4] je v ≥ 32, na (4, 8] enačba v(d) = 32 nima rešitve in je v < 32.
trditev: MAT-SS-3/graf-polinoma#matura3d-odprta
besedilo: »d) Pri $d = 2$ je $v = 36 > 32$, zato je gladina vsaj $32\,\mathrm{cm}$ nad običajno med $d = 6 - 2\sqrt{5}$ in $d = 4$. Med $4$ in $8$ ni več nobene rešitve, zato tam ostane pod $32\,\mathrm{cm}$.« -/
theorem matura3d_odprta (v : ℝ → ℝ) (hv : ∀ d, v d = 1 / 2 * d * (d - 8) ^ 2) : v 2 = 36 ∧ v 2 > 32 ∧
    (∀ d ∈ Set.Icc (6 - 2 * Real.sqrt 5) 4, 32 ≤ v d) ∧ ∀ d ∈ Set.Ioc (4:ℝ) 8, v d ≠ 32 ∧ v d < 32 := by
  simp only [hv]
  refine ⟨by norm_num, by norm_num, fun d hd => ?_, fun d hd => ?_⟩
  · exact (matura3d.2.1 d (by linarith [hd.1, sqrt5_meje.2]) (by linarith [hd.2])).2 hd
  · have h := (not_congr (matura3d.2.1 d (by linarith [hd.1]) hd.2)).2 fun h => absurd h.2 (not_le.mpr hd.1)
    exact ⟨(not_le.mp h).ne, not_le.mp h⟩
/-- Predpostavke trditve `matura3d_odprta` se dajo izpolniti (d = 2 in d = 5). -/
example := And.intro ((matura3d_odprta _ fun _ => rfl).2.2.1 2 ⟨by linarith [sqrt5_meje.1], by norm_num⟩)
  ((matura3d_odprta _ fun _ => rfl).2.2.2 5 ⟨by norm_num, by norm_num⟩)

/-- Naloga 3 d), korak 8: 4 − (6 − 2√5) = 2√5 − 2 ≈ 2,4721 dneva ≈ 59,33 h.
trditev: MAT-SS-3/graf-polinoma#matura3d-trajanje
besedilo: »d) Trajanje: $4 - (6 - 2\sqrt{5}) = 2\sqrt{5} - 2 \approx 2{,}4721$ dneva $\approx 59{,}33\,\mathrm{h}$.« -/
theorem matura3d_trajanje : (4:ℝ) - (6 - 2 * Real.sqrt 5) = 2 * Real.sqrt 5 - 2 ∧ |2 * Real.sqrt 5 - 2 - 2.4721| < 0.00005 ∧
    |(2 * Real.sqrt 5 - 2) * 24 - 59.33| < 0.005 := ⟨by ring, matura3_priblizki.2.2.2.1, matura3_priblizki.2.2.2.2.1⟩

/-- Naloga 3, odgovor: polinom iz naloge je ½·d·(d − 8)²; v(5) = 22,5; poleg 4 je na [0, 8] edina rešitev enačbe v(d) = 32 d = 6 − 2√5
≈ 1,53; zapornica je odprta (6 − 2√5 ≤ d ≤ 4) 2√5 − 2 dneva, približno 59 ur.
trditev: MAT-SS-3/graf-polinoma#matura3-odgovor
besedilo: »Odgovor: $v(d) = \frac{1}{2}\,d\,(d - 8)^2$; $v(5) = 22{,}5\,\mathrm{cm}$; druga rešitev v območju modela je $d = 6 - 2\sqrt{5} \approx 1{,}53$; zapornica je odprta približno $59$ ur.« -/
theorem matura3_odgovor (v : ℝ[X]) (hd : v.natDegree = 3) (h0 : X ∣ v) (h8 : (X - C 8) ^ 2 ∣ v) (h2 : v.eval 2 = 36) : (∀ d :
    ℝ, v.eval d = 1 / 2 * d * (d - 8) ^ 2) ∧ v.eval 5 = 22.5 ∧ (∀ d : ℝ, 0 ≤ d ∧ d ≤ 8 → (v.eval d = 32 ∧ d ≠ 4 ↔
    d = 6 - 2 * Real.sqrt 5)) ∧ |6 - 2 * Real.sqrt 5 - 1.53| < 0.005 ∧ |(4 - (6 - 2 * Real.sqrt 5)) * 24 - 59| < 0.5 := by
  have hv : ∀ d : ℝ, v.eval d = 1 / 2 * d * (d - 8) ^ 2 := fun d => by rw [matura3a v hd h0 h8 h2]; simp; ring
  obtain ⟨s1, s2⟩ := sqrt5_meje
  refine ⟨hv, by rw [hv]; norm_num, fun d h => ?_, ?_, ?_⟩
  · rw [hv, matura3d.1 d h.1 h.2]
    constructor
    · rintro ⟨h1 | h1, h4⟩
      exacts [h1, absurd h1 h4]
    · rintro rfl; exact ⟨Or.inl rfl, by linarith⟩
  all_goals rw [abs_lt]; constructor <;> linarith
/-- Predpostavke trditve `matura3_odgovor` se dajo izpolniti (v = ½·d·(d − 8)², d = 1). -/
example := (matura3_odgovor (C (1 / 2) * (X * (X - C 8) ^ 2)) (by
    rw [natDegree_C_mul (by norm_num), stopnja_x_osem]) ((dvd_mul_right _ _).mul_left _) ((dvd_mul_left _ _).mul_left _)
  (by simp; norm_num)).2.2.1 1 (by norm_num)

/-- Naloga 3 e): za `d > 8` sta `d` in `(d − 8)²` pozitivna, `v` raste, desni krak gre v `+∞`.
trditev: MAT-SS-3/graf-polinoma#matura3e
besedilo: »e) Za $d > 8$ sta $d$ in $(d - 8)^2$ pozitivna in desni krak gre v $+\infty$.« -/
theorem matura3e : (∀ d : ℝ, 8 < d → 0 < 1 / 2 * d * (d - 8) ^ 2) ∧ (∀ s t : ℝ, 8 < s → s < t → 1 / 2 * s * (s - 8) ^ 2 < 1 / 2 * t *
    (t - 8) ^ 2) ∧ Tendsto (fun d => (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]).eval d) atTop atTop := by
  refine ⟨fun d h => mul_pos (by linarith) (kvadrat_pozitiven _ (by linarith)), fun s t hs hst => ?_, ?_⟩
  · have h1 : (s - 8) ^ 2 < (t - 8) ^ 2 := by nlinarith
    nlinarith [sq_nonneg (s - 8)]
  · have hd : (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]).natDegree = 3 := by
      rw [natDegree_C_mul (by norm_num), stopnja_x_osem]
    have hl : (C (1 / 2) * (X * (X - C 8) ^ 2) : ℝ[X]).leadingCoeff = 1 / 2 := by
      rw [leadingCoeff_mul, leadingCoeff_C, (monic_X.mul ((monic_X_sub_C _).pow _)).leadingCoeff, mul_one]
    exact ((kraka _ (by rw [hd]; norm_num)).2.2.1 (by rw [hd]; decide) (by rw [hl]; norm_num)).2
/-- Predpostavke trditve `matura3e` se dajo izpolniti (d = 9; 9 < 10). -/
example := And.intro (matura3e.1 9 (by norm_num)) (matura3e.2.1 9 10 (by norm_num) (by norm_num))

/-! ## Ustna vprašanja, Bolj natančno -/

/-- Ustno vprašanje 1: ničlo c stopnje k izpostavimo kot p(x) = (x − c)ᵏs(x), s(c) ≠ 0; blizu c ima s stalen predznak; pri sodem k ima
p na obeh straneh c isti predznak (dotik), pri lihem k nasprotna (sekanje).
trditev: MAT-SS-3/graf-polinoma#ustno1
besedilo: »Če je $c$ ničla stopnje $k$, lahko polinom zapišemo kot $p(x) = (x - c)^k s(x)$, kjer je $s(c) \ne 0$. Blizu $c$ ima $s$ stalen predznak, zato se predznak $p$ zamenja natanko takrat, ko se zamenja predznak $(x - c)^k$. Pri lihi stopnji $k$ se predznak zamenja in graf seka os $x$. Pri sodi stopnji $k$ predznak ostane in se graf osi $x$ le dotakne.« -/
theorem ustno1 (p : ℝ[X]) (hp : p ≠ 0) (c : ℝ) : ∃ s : ℝ[X],
    p = (X - C c) ^ rootMultiplicity c p * s ∧ s.eval c ≠ 0 ∧ ∃ δ > 0,
      (∀ x, |x - c| < δ → 0 < s.eval x * s.eval c) ∧ ∀ x y, c - δ < x ∧ x < c ∧ c < y ∧ y < c + δ →
        (Even (rootMultiplicity c p) → 0 < p.eval x * p.eval y) ∧
        (Odd (rootMultiplicity c p) → p.eval x * p.eval y < 0) := by
  obtain ⟨s, hs, hn⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd p hp c
  have hsc : s.eval c ≠ 0 := fun h => hn (dvd_iff_isRoot.mpr h)
  generalize rootMultiplicity c p = k at hs ⊢
  obtain ⟨δ, hδ, h⟩ := stopnja_nicle s c k hsc
  obtain ⟨ε, hε, h'⟩ := stopnja_nicle s c 0 hsc
  have hsq : 0 < s.eval c * s.eval c := mul_self_pos.mpr hsc
  refine ⟨s, hs, hsc, min δ ε, lt_min hδ hε, fun x hx => ?_, fun x y hxy => ?_⟩
  · by_cases hxc : x = c
    · rw [hxc]; exact hsq
    · simpa using (h' x (hx.trans_le (min_le_right _ _)) hxc).1 (by simp)
  · obtain ⟨h1, h2, h3, h4⟩ := hxy
    have hm := min_le_left δ ε
    have hx := h x (by rw [abs_lt]; constructor <;> linarith) h2.ne
    have hy := h y (by rw [abs_lt]; constructor <;> linarith) h3.ne'
    have ev : ∀ z, p.eval z = (z - c) ^ k * s.eval z := fun z => by rw [hs]; simp
    rw [ev, ev]
    refine ⟨fun hk => ?_, fun hk => ?_⟩
    · have := mul_pos (hx.1 hk) (hy.1 hk)
      exact pos_of_mul_pos_left (by linarith : 0 < ((x - c) ^ k * s.eval x * ((y - c) ^ k * s.eval y)) *
        (s.eval c * s.eval c)) hsq.le
    · have := mul_neg_of_neg_of_pos ((hx.2 hk).1 h2) ((hy.2 hk).2 h3)
      by_contra hc
      have := mul_nonneg (not_lt.mp hc) hsq.le
      linarith
/-- Predpostavke trditve `ustno1` se dajo izpolniti (p = x³, c = 0). -/
example := ustno1 (X ^ 3) (by simp) 0

/-- Ustno vprašanje 3: `(x − 1)²(x + 2) > 0` natanko za `x ∈ (−2, 1) ∪ (1, ∞)`.
trditev: MAT-SS-3/graf-polinoma#ustno3
besedilo: »in rešitev je $(-2, 1) \cup (1, \infty)$.« -/
theorem ustno3 (x : ℝ) : 0 < (x - 1) ^ 2 * (x + 2) ↔ (-2 < x ∧ x < 1) ∨ 1 < x := by
  rw [mul_comm, produkt_s_kvadratom]
  constructor
  · rintro ⟨h1, h2⟩
    exact (lt_or_gt_of_ne h2).imp (fun h => ⟨by linarith, by linarith⟩) fun h => by linarith
  · rintro (h | h)
    exacts [⟨by linarith [h.1], fun h1 => by linarith [h.2]⟩, ⟨by linarith, fun h1 => by linarith⟩]

/-- Bolj natančno (faktorji brez ničel): `x² + 1 > 0`, zato ima `(x − 2)(x² + 1)` (stopnje 3) eno samo realno ničlo 2.
trditev: MAT-SS-3/graf-polinoma#faktor-brez-nicel
besedilo: »Faktorji brez ničel.** Faktor $x^2 + 1$ je vedno pozitiven, zato predznaka nikjer ne zamenja in grafa ne pripelje do osi. Polinom $(x - 2)(x^2 + 1)$ ima stopnjo $3$, a eno samo realno ničlo.« -/
theorem faktor_brez_nicel : (∀ x : ℝ, 0 < x ^ 2 + 1) ∧ (∀ x : ℝ, (x - 2) * (x ^ 2 + 1) = 0 ↔ x = 2) ∧
    ((X - C 2) * (X ^ 2 + C 1) : ℝ[X]).natDegree = 3 := by
  refine ⟨fun x => by positivity, fun x => ?_, ?_⟩
  · rw [mul_eq_zero, or_iff_left (by positivity), sub_eq_zero]
  · rw [natDegree_mul (X_sub_C_ne_zero _) (X_pow_add_C_ne_zero (by norm_num) 1), natDegree_X_sub_C, natDegree_X_pow_add_C]

/-! ## Preveri se -/

/-- Preveri se 2: `p(0) = −2·(−1)³·4² = −2·(−1)·16 = 32` za `p(x) = −2(x − 1)³(x + 4)²`; napačni odgovori −32 (`(−1)³` kot 1), 8 (`4²`
kot 4), −8 (oboje).
trditev: MAT-SS-3/graf-polinoma#kviz2
besedilo: »$p(0) = -2 \cdot (-1)^3 \cdot 4^2 = -2 \cdot (-1) \cdot 16 = 32$« -/
theorem kviz2 : -2 * ((0:ℝ) - 1) ^ 3 * (0 + 4) ^ 2 = -2 * (-1) ^ 3 * 4 ^ 2 ∧
    (-2:ℝ) * (-1) ^ 3 * 4 ^ 2 = -2 * (-1) * 16 ∧ (-2:ℝ) * (-1) * 16 = 32 ∧
    (-2:ℝ) * 1 * 16 = -32 ∧ (-2:ℝ) * (-1) * 4 = 8 ∧ (-2:ℝ) * 1 * 4 = -8 := by norm_num

/-- Preveri se 2, napačni odgovor −32: (0 − 1)³ = −1 in ne 1, ker je liha potenca negativnega števila negativna; p(0) ≠ −32.
trditev: MAT-SS-3/graf-polinoma#kviz2-minus-32
besedilo: »$(0 - 1)^3 = -1$, ne $1$: liha potenca negativnega števila je negativna.« -/
theorem kviz2_minus_32 : ((0:ℝ) - 1) ^ 3 = -1 ∧ ((0:ℝ) - 1) ^ 3 ≠ 1 ∧ (∀ (x : ℝ) (n : ℕ), x < 0 ∧ Odd n → x ^ n < 0) ∧
    -2 * ((0:ℝ) - 1) ^ 3 * (0 + 4) ^ 2 ≠ -32 := ⟨by norm_num, by norm_num, fun _ _ h => h.2.pow_neg h.1, by norm_num⟩
/-- Predpostavke trditve `kviz2_minus_32` se dajo izpolniti (x = −1, n = 3). -/
example := kviz2_minus_32.2.2.1 (-1) 3 ⟨by norm_num, by decide⟩

/-- Preveri se 2, napačni odgovor 8: brez kvadrata dobimo −2·(−1)³·4 = 8, a (0 + 4)² = 16 in ne 4; p(0) ≠ 8.
trditev: MAT-SS-3/graf-polinoma#kviz2-osem
besedilo: »Izpustil si kvadrat: $(0 + 4)^2 = 16$, ne $4$.« -/
theorem kviz2_osem : ((0:ℝ) + 4) ^ 2 = 16 ∧ ((0:ℝ) + 4) ^ 2 ≠ 4 ∧ -2 * ((0:ℝ) - 1) ^ 3 * (0 + 4) = 8 ∧
    -2 * ((0:ℝ) - 1) ^ 3 * (0 + 4) ^ 2 ≠ 8 := by norm_num

/-- Preveri se 3: za `(x + 1)(x − 2)²` je `p(−2) = (−1)·16 = −16` in `p(3) = 4·1 = 4 > 0` (Jana se je zmotila za `x > 2`; predznaki so
v `napaka_predznaki`).
trditev: MAT-SS-3/graf-polinoma#kviz3
besedilo: »Jana je predznake le izmenjevala. Ničla $2$ je sode stopnje, graf se osi samo dotakne. Preizkus: $p(3) = 4 \cdot 1 = 4 > 0$.« -/
theorem kviz3 : ((-2:ℝ) + 1) * (-2 - 2) ^ 2 = (-1) * 16 ∧ (-1:ℝ) * 16 = -16 ∧
    ((3:ℝ) + 1) * (3 - 2) ^ 2 = 4 * 1 ∧ (0:ℝ) < 4 * 1 := by norm_num

/-- Preveri se 3: p(−2) = (−1)·16 = −16 za p = (x + 1)(x − 2)²; Jana je imela prav, p je za vse x < −1 negativen.
trditev: MAT-SS-3/graf-polinoma#kviz3-testna
besedilo: »Testna točka $x = -2$ da $(-1) \cdot 16 = -16$, torej je Jana tu imela prav.« -/
theorem kviz3_testna : ((-2:ℝ) + 1) * (-2 - 2) ^ 2 = -1 * 16 ∧ (-1:ℝ) * 16 = -16 ∧
    ∀ x : ℝ, x < -1 → (x + 1) * (x - 2) ^ 2 < 0 := ⟨by norm_num, by norm_num, napaka_predznaki.1⟩
/-- Predpostavke trditve `kviz3_testna` se dajo izpolniti (x = −2). -/
example := kviz3_testna.2.2 (-2) (by norm_num)

/-- Preveri se 4: levi kraki `p(x) = x³ + 1000` in `q(x) = −x⁴ + x` gresta oba v `−∞`; `(−100)³ = −1 000 000`.
trditev: MAT-SS-3/graf-polinoma#kviz4
besedilo: »Pri $p$ je vodilni člen $x^3$ (lih, pozitiven): levo $-\infty$. Pri $q$ je $-x^4$ (sod, negativen): oba kraka v $-\infty$.« -/
theorem kviz4 : Tendsto (fun x => (X ^ 3 + 1000 : ℝ[X]).eval x) atBot atBot ∧ Tendsto (fun x => (-X ^ 4 + X :
    ℝ[X]).eval x) atBot atBot ∧ (-100:ℝ) ^ 3 = -1000000 := by
  have hd1 : (X ^ 3 + 1000 : ℝ[X]).natDegree = 3 := by compute_degree!
  have hl1 : (X ^ 3 + 1000 : ℝ[X]).leadingCoeff = 1 := by rw [leadingCoeff, hd1]; simp
  have hd2 : (-X ^ 4 + X : ℝ[X]).natDegree = 4 := by compute_degree!
  have hl2 : (-X ^ 4 + X : ℝ[X]).leadingCoeff = -1 := by rw [leadingCoeff, hd2]; simp [coeff_X]
  refine ⟨((kraka _ (by rw [hd1]; norm_num)).2.2.1 (by rw [hd1]; decide) (by rw [hl1]; norm_num)).1,
    ((kraka _ (by rw [hd2]; norm_num)).2.1 (by rw [hd2]; decide) (by rw [hl2]; norm_num)).1, by norm_num⟩

/-- Preveri se 4, napačna pot »prosti člen«: pri x = −100 je x³ = −1 000 000, zato je p(x) = x³ + 1000 tam (in za vse x < −10)
negativen kljub prostemu členu 1000.
trditev: MAT-SS-3/graf-polinoma#kviz4-prosti
besedilo: »Prosti člen pri velikih $|x|$ ne odloča: že pri $x = -100$ je $x^3 = -1\,000\,000$.« -/
theorem kviz4_prosti : (-100:ℝ) ^ 3 = -1000000 ∧ (-100:ℝ) ^ 3 + 1000 < 0 ∧ ∀ x : ℝ, x < -10 → x ^ 3 + 1000 < 0 :=
  ⟨by norm_num, by norm_num, fun x h => by nlinarith [sq_nonneg (x - 10), sq_nonneg (x + 5), sq_nonneg x]⟩
/-- Predpostavke trditve `kviz4_prosti` se dajo izpolniti (x = −100). -/
example := kviz4_prosti.2.2 (-100) (by norm_num)

/-- Preveri se 5: `T(t) = −0,1 (t − 1)²(t − 6)`, `0 ≤ t ≤ 7`: pod lediščem natanko za `t > 6`; `T(3) = 1,2`, `T(0) = 0,6`, `T(7) =
−3,6`, `T(1) = T(6) = 0`.
trditev: MAT-SS-3/graf-polinoma#kviz5
besedilo: »Za $t > 6$ je $(t - 6) > 0$ in $(t - 1)^2 > 0$, pred njima pa $-0{,}1$, zato $T < 0$; npr. $T(7) = -3{,}6\,^\circ\mathrm{C}$. Pri sodi ničli $1$ se predznak ne zamenja, zato je pred $t = 6$ temperatura nad lediščem.« -/
theorem kviz5 : (∀ t : ℝ, 0 ≤ t → t ≤ 7 → ((-0.1:ℝ) * (t - 1) ^ 2 * (t - 6) < 0 ↔ 6 < t)) ∧
    (-0.1:ℝ) * (3 - 1) ^ 2 * (3 - 6) = 1.2 ∧ (-0.1:ℝ) * (0 - 1) ^ 2 * (0 - 6) = 0.6 ∧
    (-0.1:ℝ) * (7 - 1) ^ 2 * (7 - 6) = -3.6 ∧ (-0.1:ℝ) * (1 - 1) ^ 2 * (1 - 6) = 0 ∧ (-0.1:ℝ) * (6 - 1) ^ 2 * (6 - 6) = 0 := by
  refine ⟨fun t _ _ => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [← neg_pos, show -((-0.1:ℝ) * (t - 1) ^ 2 * (t - 6)) = 0.1 * (t - 6) * (t - 1) ^ 2 by ring, produkt_s_kvadratom]
  exact ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, fun h1 => by linarith⟩⟩
/-- Predpostavke trditve `kviz5` se dajo izpolniti (t = 7). -/
example := kviz5.1 7 (by norm_num) (by norm_num)

/-- Preveri se 5, napačna pot »med 1 in 6«: ob ničli 1 (stopnje 2) se predznak ne zamenja, T > 0 na (0, 1) in na (1, 6), npr. T(3) =
1,2.
trditev: MAT-SS-3/graf-polinoma#kviz5-izmenicno
besedilo: »Tako dobiš, če predznake le izmenjuješ. Ničla $1$ je sode stopnje, zato se predznak tam ne zamenja: $T(3) = 1{,}2\,^\circ\mathrm{C}$.« -/
theorem kviz5_izmenicno : rootMultiplicity 1 (C (-0.1) * (X - C 1) ^ 2 * (X - C 6) : ℝ[X]) = 2 ∧ (∀ t : ℝ, t < 6 ∧
    t ≠ 1 → 0 < (-0.1:ℝ) * (t - 1) ^ 2 * (t - 6)) ∧ (-0.1:ℝ) * (3 - 1) ^ 2 * (3 - 6) = 1.2 := by
  refine ⟨?_, fun t h => ?_, by norm_num⟩
  · have h1 : (C (-0.1) * (X - C 1) ^ 2 : ℝ[X]) ≠ 0 :=
      mul_ne_zero (C_ne_zero.mpr (by norm_num)) (pow_ne_zero _ (X_sub_C_ne_zero _))
    rw [rootMultiplicity_mul (mul_ne_zero h1 (X_sub_C_ne_zero _)), rootMultiplicity_mul h1, rootMultiplicity_C,
      stopnja_v_potenci, rootMultiplicity_X_sub_C]; norm_num
  · exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos (by norm_num)
      (kvadrat_pozitiven _ (sub_ne_zero.mpr h.2))) (by linarith [h.1])
/-- Predpostavke trditve `kviz5_izmenicno` se dajo izpolniti (t = 3). -/
example := kviz5_izmenicno.2.1 3 (by norm_num)

/-- Preveri se 5, napačna pot »pred 1«: T(0) = 0,6 > 0, temperatura je ob 18.00 (in ves čas pred t = 1) nad lediščem.
trditev: MAT-SS-3/graf-polinoma#kviz5-zacetek
besedilo: »Ob 18.00 je $T(0) = 0{,}6\,^\circ\mathrm{C}$, torej nad lediščem. Tudi tu je predznak pri sodi ničli napačno zamenjan.« -/
theorem kviz5_zacetek : (-0.1:ℝ) * (0 - 1) ^ 2 * (0 - 6) = 0.6 ∧ (0:ℝ) < 0.6 ∧ ∀ t : ℝ, t < 1 → 0 < (-0.1:ℝ) * (t - 1) ^ 2 * (t - 6) :=
  ⟨by norm_num, by norm_num, fun t h => kviz5_izmenicno.2.1 t ⟨by linarith, h.ne⟩⟩
/-- Predpostavke trditve `kviz5_zacetek` se dajo izpolniti (t = 0). -/
example := kviz5_zacetek.2.2 0 (by norm_num)

/-- Preveri se 5, napačna pot »le ob 1 in 6«: T(t) = 0 natanko pri t = 1 in t = 6, tam ne velja T < 0.
trditev: MAT-SS-3/graf-polinoma#kviz5-ledisce
besedilo: »Takrat je temperatura natanko $0\,^\circ\mathrm{C}$. Pod lediščem pomeni $T < 0$.« -/
theorem kviz5_ledisce (t : ℝ) : ((-0.1:ℝ) * (t - 1) ^ 2 * (t - 6) = 0 ↔ t = 1 ∨ t = 6) ∧
    (t = 1 ∨ t = 6 → ¬ (-0.1:ℝ) * (t - 1) ^ 2 * (t - 6) < 0) := by
  have h : (-0.1:ℝ) * (t - 1) ^ 2 * (t - 6) = 0 ↔ t = 1 ∨ t = 6 := by
    rw [mul_eq_zero, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero, sub_eq_zero]; norm_num
  exact ⟨h, fun h1 => by rw [h.2 h1]; norm_num⟩
/-- Predpostavke trditve `kviz5_ledisce` se dajo izpolniti (t = 1). -/
example := (kviz5_ledisce 1).2 (Or.inl rfl)

/-- Preveri se 6: polinom četrte stopnje ima `4 + 1 = 5` koeficientov; pet meritev z različnimi časi ga določi (`dolocen_s_tockami`),
štiri ne (`stiri_ne_zadoscajo`).
trditev: MAT-SS-3/graf-polinoma#kviz6
besedilo: »Neznanih koeficientov je $4 + 1 = 5$, zato potrebujemo pet enačb, torej pet meritev.« -/
theorem kviz6 : (4:ℕ) + 1 = 5 ∧ ∀ s : Finset ℝ, s.card = 5 → ∀ v : ℝ → ℝ, ∃! f : ℝ[X], f.natDegree ≤ 4 ∧ ∀ x ∈ s, f.eval x = v x := by
  refine ⟨rfl, fun s hs v => ?_⟩
  obtain ⟨f, h1, h2⟩ := obstaja_skozi_tocke 4 s hs v
  exact ⟨f, ⟨h1, h2⟩, fun g hg => dolocen_s_tockami 4 g f s hs hg.1 h1 fun x hx => by rw [hg.2 x hx, h2 x hx]⟩
/-- Predpostavke trditve `kviz6` se dajo izpolniti (časi 0, 1, 2, 3, 4). -/
example := kviz6.2 {0, 1, 2, 3, 4} (by norm_num) fun t => t ^ 2

/-! ## Razcepi kot polinomi -/

/-- Razcepljene oblike, s katerimi so zgoraj izračunane stopnje ničel, so kot polinomi enake razvitim oblikam iz lekcije.
pomozno -/
theorem razcepi_kot_polinomi : ((X - C (-2)) * (X - C 1) ^ 2 * (X - C 3) : ℝ[X]) = (X + 2) * (X - 1) ^ 2 * (X - 3) ∧
    ((X - C 2) ^ 2 * (X - C 5) : ℝ[X]) = X ^ 3 - 9 * X ^ 2 + 24 * X - 20 ∧ (X * (X - C 6) ^ 2 :
    ℝ[X]) = X ^ 3 - 12 * X ^ 2 + 36 * X ∧ (X * (X - C 2) ^ 2 : ℝ[X]) = X ^ 3 - 4 * X ^ 2 + 4 * X ∧
    (C (-1) * (X - C 2) * (X - C (-1)) ^ 2 : ℝ[X]) = -X ^ 3 + 3 * X + 2 := by
  simp only [map_neg, map_one, map_ofNat]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-! ## `<<RACUN` (vrstice, ki niso že zgoraj) -/

/-- `<<RACUN`: `resi: a + b + c = 25, 8a + 4b + 2c = 32, 27a + 9b + 3c = 27` ima edino rešitev `a = 1, b = −12, c = 36`; `vrednost: 4(4
− 6)² = 16`; `vrednost: −(0³) + 3·0 + 2 = 2`.
pomozno -/
theorem racun (a b c : ℝ) :
    ((a + b + c = 25 ∧ 8 * a + 4 * b + 2 * c = 32 ∧ 27 * a + 9 * b + 3 * c = 27) ↔
      (a = 1 ∧ b = -12 ∧ c = 36)) ∧ (4:ℝ) * (4 - 6) ^ 2 = 16 ∧ -((0:ℝ) ^ 3) + 3 * 0 + 2 = 2 := by
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩, ?_⟩, by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl, rfl⟩; norm_num
/-- Predpostavke trditve `predznak_stalen` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ∀ x ∈ Set.Ioo (0:ℝ) 1, (X ^ 2 + 1 : ℝ[X]).eval x ≠ 0 := fun x _ => by simp; positivity
  predznak_stalen (h := w) (x := 1 / 2) (y := 1 / 2) (hx := by norm_num) (hy := by norm_num)
/-- Predpostavke trditve `preizkus2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  preizkus2.2.2 0 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_SS_3.GrafPolinoma
