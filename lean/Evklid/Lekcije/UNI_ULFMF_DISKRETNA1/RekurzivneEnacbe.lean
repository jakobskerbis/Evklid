/-
vir: content/lessons/UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe.md
sha256: afedaa7061e53c390f1249630d789550ba1f49eaa93588778505c65203103d52
Model: zaporedje je funkcija `ℕ → ℝ` (števila zapisov in tlakovanj `ℕ → ℕ`). Rekurzija aₙ = … za n ≥ k je zapisana
premaknjeno: a (n + k) = … za vse n; homogena rekurzija reda k s koeficienti c₁, …, c_k je `resi c a`, kjer je `c i` koeficient
c_{i+1}. Rodovne funkcije so `PowerSeries`, ulomek je obrat vrste s prostim členom ≠ 0. Tlakovanja in vremenski zapisi so
seznami. φ = (1 + √5)/2, ψ = (1 − √5)/2. Približki so dokazani z mejami. Enote (gigatone) so izpuščene.
Ni v Leanu: gole definicije (rekurzija, p(r), A(x)), zgodbe in uporabe (algoritmi, filtri, finance), zgodovina, risbe,
obstoj rešitve za splošno (nelinearno) funkcijo F (dokazan je za linearne rekurzije), kompleksna korena in rešitvi
ρⁿcos nϑ, ρⁿsin nϑ, obrnljivost vrste s prostim členom ≠ 0 v splošnem, spremljevalna matrika, parcialni ulomki pri
Hanojskem stolpu, večkratni koren kratnosti m > 2 in da so to vse rešitve, splošna metoda nastavka za poljuben polinom P,
Jordanovi bloki, najmanjše število premikov pri Hanojskem stolpu (rekurzija je vzeta kot dana), naloge brez trditve, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.RekurzivneEnacbe

open Finset

/-- Tlakovanja poti dolžine n s ploščami 1 in 2 (seznam dolžin plošč, zadnja plošča je na začetku seznama). -/
@[expose] def tlak : ℕ → List (List ℕ)
  | 0 => [[]]
  | 1 => [[1]]
  | n + 2 => (tlak (n + 1)).map (1 :: ·) ++ (tlak n).map (2 :: ·)

/-- Pomožno: seznam `tlak n` vsebuje natanko zaporedja plošč 1 in 2 z vsoto n, vsako enkrat.
pomozno -/
theorem tlak_mem : ∀ (n : ℕ) (l : List ℕ), l ∈ tlak n ↔ (∀ x ∈ l, x = 1 ∨ x = 2) ∧ l.sum = n
  | 0, l => by
    cases l with
    | nil => simp [tlak]
    | cons a l =>
      rw [show tlak 0 = [[]] from rfl, List.mem_singleton]
      simp only [List.sum_cons, List.mem_cons, forall_eq_or_imp]
      constructor
      · intro h; cases h
      · rintro ⟨⟨h, -⟩, h2⟩; omega
  | 1, l => by
    cases l with
    | nil => simp [tlak]
    | cons a l =>
      have := tlak_mem 0 l
      rw [show tlak 0 = [[]] from rfl, List.mem_singleton] at this
      rw [show tlak 1 = [[1]] from rfl, List.mem_singleton]
      simp only [List.sum_cons, List.mem_cons, forall_eq_or_imp, List.cons.injEq]
      constructor
      · rintro ⟨rfl, rfl⟩; simp
      · rintro ⟨⟨h, h'⟩, h2⟩
        have ha : a = 1 := by omega
        exact ⟨ha, this.2 ⟨h', by omega⟩⟩
  | n + 2, l => by
    cases l with
    | nil => simp [tlak]
    | cons a l =>
      have h1 := tlak_mem (n + 1) l
      have h2 := tlak_mem n l
      simp only [tlak, List.mem_append, List.mem_map, List.cons.injEq, List.sum_cons, List.mem_cons, forall_eq_or_imp]
      constructor
      · rintro (⟨x, hx, rfl, rfl⟩ | ⟨x, hx, rfl, rfl⟩)
        · exact ⟨⟨by simp, (h1.1 hx).1⟩, by have := (h1.1 hx).2; omega⟩
        · exact ⟨⟨by simp, (h2.1 hx).1⟩, by have := (h2.1 hx).2; omega⟩
      · rintro ⟨⟨h | h, h'⟩, hs⟩
        · exact Or.inl ⟨l, h1.2 ⟨h', by omega⟩, h.symm, rfl⟩
        · exact Or.inr ⟨l, h2.2 ⟨h', by omega⟩, h.symm, rfl⟩

/-- Pomožno: v seznamu ni ponovitev.
pomozno -/
theorem tlak_nodup : ∀ n, (tlak n).Nodup
  | 0 => by simp [tlak]
  | 1 => by simp [tlak]
  | n + 2 => by
    refine List.Nodup.append ((tlak_nodup (n + 1)).map (List.cons_injective)) ((tlak_nodup n).map (List.cons_injective)) ?_
    intro x hx hy
    obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
    obtain ⟨b, -, h⟩ := List.mem_map.1 hy
    simp at h

/-- Število tlakovanj. -/
@[expose] def t (n : ℕ) : ℕ := (tlak n).length

/-- Pomožno: rekurzija za število tlakovanj.
pomozno -/
theorem t_rek (n : ℕ) : t (n + 2) = t (n + 1) + t n := by simp [t, tlak]

/-- Rekurzija za tlakovanja.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#tlakovanje
besedilo: »Pri tlakovanju naj bo $t_n$ število načinov za pot dolžine $n$. Zadnja plošča je dolžine $1$ (pred njo je pot dolžine $n - 1$) ali dolžine $2$ (pred njo pot dolžine $n - 2$), zato je $t_n = t_{n-1} + t_{n-2}$, $t_1 = 1$, $t_2 = 2$. Zaporedje je $1, 2, 3, 5, 8, 13, \ldots$« -/
theorem tlakovanje : (∀ (n : ℕ) (l : List ℕ), l ∈ tlak n ↔ (∀ x ∈ l, x = 1 ∨ x = 2) ∧ l.sum = n) ∧
    (∀ n, (tlak n).Nodup ∧ t n = (tlak n).length) ∧ (∀ n, t (n + 2) = t (n + 1) + t n) ∧ t 1 = 1 ∧ t 2 = 2 ∧
    (List.range 6).map (fun i => t (i + 1)) = [1, 2, 3, 5, 8, 13] :=
  ⟨tlak_mem, fun n => ⟨tlak_nodup n, rfl⟩, t_rek, by decide, by decide, by decide⟩

example := (tlakovanje.1 1 [1]).1 (by decide)

/-- Pomožno: korena enačbe r² = r + 1.
pomozno -/
theorem korena_phi (r : ℝ) : r ^ 2 = r + 1 ↔ r = (1 + √5) / 2 ∨ r = (1 - √5) / 2 := by
  have h5 : √5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h : r ^ 2 - (r + 1) = (r - (1 + √5) / 2) * (r - (1 - √5) / 2) := by linear_combination (1 / 4) * h5
  rw [← sub_eq_zero, h, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Eno geometrijsko zaporedje ne zadošča obema začetnima pogojema.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#eno-geometrijsko
besedilo: »$r^n = r^{n-1} + r^{n-2}$, po deljenju z $r^{n-2}$ dobimo $r^2 = r + 1$ in $r = \frac{1 \pm \sqrt5}{2}$. Toda nobeno od zaporedij $r^n$ ne da $t_1 = 1$ in $t_2 = 2$ hkrati« -/
theorem eno_geometrijsko (r : ℝ) (hr : r ≠ 0) : ((∀ n : ℕ, r ^ (n + 2) = r ^ (n + 1) + r ^ n) ↔ r ^ 2 = r + 1) ∧
    (r ^ 2 = r + 1 ↔ r = (1 + √5) / 2 ∨ r = (1 - √5) / 2) ∧ ¬ (r ^ 1 = 1 ∧ r ^ 2 = 2) := by
  refine ⟨⟨fun h => by simpa using h 0, fun h n => by rw [pow_add, h]; ring⟩, korena_phi r, fun ⟨h1, h2⟩ => ?_⟩
  have _ := hr
  rw [pow_one] at h1
  rw [h1] at h2; norm_num at h2

example := eno_geometrijsko 1 one_ne_zero

/-- Homogena linearna rekurzija reda k: a (n + k) je vsota c i · a (n + k − 1 − i). -/
@[expose] def resi {k : ℕ} (c : Fin k → ℝ) (a : ℕ → ℝ) : Prop := ∀ n, a (n + k) = ∑ i, c i * a (n + (k - 1 - i))

/-- Pomožno: linearna kombinacija rešitev je rešitev.
pomozno -/
theorem resi_vsota {k m : ℕ} (c : Fin k → ℝ) (C : Fin m → ℝ) (a : Fin m → ℕ → ℝ) (h : ∀ j, resi c (a j)) :
    resi c fun n => ∑ j, C j * a j n := by
  intro n
  simp only [fun j => h j n, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

/-- Pomožno: rešitev je določena s prvimi k členi.
pomozno -/
theorem enolicnost {k : ℕ} (F : ℕ → (Fin k → ℝ) → ℝ) (a b : ℕ → ℝ) (ha : ∀ n, a (n + k) = F n fun i => a (n + (k - 1 - i)))
    (hb : ∀ n, b (n + k) = F n fun i => b (n + (k - 1 - i))) (h : ∀ i < k, a i = b i) : a = b := by
  funext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n k with hn | hn
    · exact h n hn
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
      rw [ha, hb]
      congr 1; funext i
      exact ih _ (by have := i.2; omega)

/-- Vsota rešitev je rešitev; dve konstanti zadoščata za dva začetna pogoja.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#sestevanje
besedilo: »Rešitve linearne rekurzije se dajo **seštevati**: vsota rešitev je spet rešitev. Pravilna rešitev je kombinacija obeh, $t_n = C_1 r_1^n + C_2 r_2^n$, in dve konstanti ravno zadoščata za dva začetna pogoja.« -/
theorem sestevanje : (∀ (k : ℕ) (c : Fin k → ℝ) (a b : ℕ → ℝ), resi c a ∧ resi c b → resi c fun n => a n + b n) ∧
    ∀ r₁ r₂ : ℝ, r₁ ^ 2 = r₁ + 1 ∧ r₂ ^ 2 = r₂ + 1 ∧ r₁ ≠ r₂ → ∃! C : ℝ × ℝ, ∀ n, (t n : ℝ) = C.1 * r₁ ^ n + C.2 * r₂ ^ n := by
  refine ⟨fun k c a b ⟨ha, hb⟩ n => ?_, fun r₁ r₂ ⟨h1, h2, hr⟩ => ?_⟩
  · simp only [ha n, hb n, mul_add, sum_add_distrib]
  · have hd : r₁ - r₂ ≠ 0 := sub_ne_zero.2 hr
    refine ⟨((1 - r₂) / (r₁ - r₂), (r₁ - 1) / (r₁ - r₂)), fun n => ?_, fun C hC => ?_⟩
    · induction n using Nat.twoStepInduction with
      | zero => simp [t, tlak]; field_simp; ring
      | one => simp [t, tlak]; field_simp; ring
      | more n i1 i2 =>
        rw [t_rek, Nat.cast_add, i1, i2, pow_add r₁ n 2, pow_add r₂ n 2, h1, h2]; ring
    · have e0 := hC 0
      have e1 := hC 1
      simp [t, tlak] at e0 e1
      refine Prod.ext ?_ ?_
      · simp only; rw [eq_div_iff hd]; linear_combination r₂ * e0 - e1
      · simp only; rw [eq_div_iff hd]; linear_combination e1 - r₁ * e0

example := sestevanje.1 0 (fun _ => 0) 0 0 ⟨fun n => by simp, fun n => by simp⟩

/-- Zaporedji z istima začetkoma in isto rekurzijo sta enaki.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#enolicnost-dokaz
besedilo: »zaporedji, ki se ujemata v prvih $k$ členih in zadoščata isti rekurziji, enaki.« -/
theorem enolicnost_dokaz {k : ℕ} (F : ℕ → (Fin k → ℝ) → ℝ) (a b : ℕ → ℝ)
    (ha : ∀ n, a (n + k) = F n fun i => a (n + (k - 1 - i))) (hb : ∀ n, b (n + k) = F n fun i => b (n + (k - 1 - i)))
    (h : ∀ i < k, a i = b i) : a = b := enolicnost F a b ha hb h

example := enolicnost_dokaz (k := 0) (fun _ _ => 0) 0 0 (by simp) (by simp) (by simp)

/-- Koeficienta rekurzije tₙ = tₙ₋₁ + tₙ₋₂. -/
@[expose] def kf : Fin 2 → ℝ := ![1, 1]

/-- Karakteristični polinom rekurzije. -/
@[expose] def p {k : ℕ} (c : Fin k → ℝ) (r : ℝ) : ℝ := r ^ k - ∑ i, c i * r ^ (k - 1 - i : ℕ)

/-- Pomožno: geometrijsko zaporedje reši rekurzijo natanko pri korenu p.
pomozno -/
theorem lema_koren {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (_hr : r ≠ 0) : (resi c fun n => r ^ n) ↔ p c r = 0 := by
  have e : ∀ n : ℕ, ∑ i, c i * r ^ (n + (k - 1 - i : ℕ)) = r ^ n * ∑ i, c i * r ^ (k - 1 - i : ℕ) := fun n => by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [pow_add]; ring
  unfold resi p
  simp only [e]
  constructor
  · intro h; have := h 0; simp only [zero_add, pow_zero, one_mul] at this; rw [this, sub_self]
  · intro h n; rw [pow_add, sub_eq_zero.1 h]

/-- Lema o korenu karakterističnega polinoma.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#lema
besedilo: »**Lema.** Za $r \ne 0$ je $a_n = r^n$ rešitev natanko tedaj, ko je $p(r) = 0$.« -/
theorem lema {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (hr : r ≠ 0) : (∀ n, r ^ (n + k) = ∑ i, c i * r ^ (n + (k - 1 - i))) ↔ p c r = 0 :=
  lema_koren c r hr

example := lema kf 1 one_ne_zero

/-- Dokaz leme: deljenje z neničelno potenco.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#lema-dokaz
besedilo: »**Dokaz.** Vstavimo in delimo z $r^{n-k} \ne 0$: $r^k = c_1r^{k-1} + \cdots + c_k$, kar je $p(r) = 0$.« -/
theorem lema_dokaz {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (hr : r ≠ 0) (n : ℕ) : r ^ n ≠ 0 ∧
    (r ^ (n + k) = ∑ i, c i * r ^ (n + (k - 1 - i)) ↔ r ^ k = ∑ i, c i * r ^ (k - 1 - i : ℕ)) ∧
    (r ^ k = ∑ i, c i * r ^ (k - 1 - i : ℕ) ↔ p c r = 0) := by
  have h0 := pow_ne_zero n hr
  have e : ∑ i, c i * r ^ (n + (k - 1 - i : ℕ)) = r ^ n * ∑ i, c i * r ^ (k - 1 - i : ℕ) := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [pow_add]; ring
  exact ⟨h0, by rw [e, pow_add, mul_right_inj' h0], by rw [p, sub_eq_zero]⟩

example := lema_dokaz kf 1 one_ne_zero 0

/-- Pomožno: izrek o različnih korenih, z enoličnimi konstantami.
pomozno -/
theorem razlicni {k : ℕ} (c r : Fin k → ℝ) (hr : ∀ i, r i ≠ 0 ∧ p c (r i) = 0) (hi : Function.Injective r) (a : ℕ → ℝ)
    (ha : resi c a) : ∃! C : Fin k → ℝ, ∀ n, a n = ∑ i, C i * r i ^ n := by
  have hd : IsUnit (Matrix.vandermonde r).det := isUnit_iff_ne_zero.2 (Matrix.det_vandermonde_ne_zero_iff.2 hi)
  have hb := (Matrix.vecMul_injective_iff_isUnit.2 ((Matrix.isUnit_iff_isUnit_det _).2 hd))
  have hs := (Matrix.vecMul_surjective_iff_isUnit.2 ((Matrix.isUnit_iff_isUnit_det _).2 hd))
  have hv : ∀ (C : Fin k → ℝ) (j : Fin k), Matrix.vecMul C (Matrix.vandermonde r) j = ∑ i, C i * r i ^ (j : ℕ) := fun C j => by
    simp [Matrix.vecMul, dotProduct, Matrix.vandermonde_apply]
  obtain ⟨C, hC⟩ := hs fun j => a j
  refine ⟨C, fun n => ?_, fun D hD => hb (funext fun j => ?_)⟩
  · refine congrFun (enolicnost (fun _ v => ∑ i, c i * v i) a (fun n => ∑ i, C i * r i ^ n) ha
      (resi_vsota c C (fun j n => r j ^ n) fun j => (lema_koren c _ (hr j).1).2 (hr j).2) fun i hi => ?_) n
    exact (congrFun hC ⟨i, hi⟩).symm.trans (hv C ⟨i, hi⟩)
  · show Matrix.vecMul D (Matrix.vandermonde r) j = Matrix.vecMul C (Matrix.vandermonde r) j
    rw [hv, ← hD j]; exact (congrFun hC j).symm

/-- Koeficienta rekurzije aₙ = 5aₙ₋₁ − 6aₙ₋₂. -/
@[expose] def k56 : Fin 2 → ℝ := ![5, -6]

/-- Korena 2 in 3. -/
@[expose] def r23 : Fin 2 → ℝ := ![2, 3]

/-- Pomožno: korena 2 in 3 rekurzije aₙ = 5aₙ₋₁ − 6aₙ₋₂.
pomozno -/
theorem korena23 : ∀ i, r23 i ≠ 0 ∧ p k56 (r23 i) = 0 := by
  intro i; fin_cases i <;> simp [p, k56, r23, Fin.sum_univ_two] <;> norm_num

/-- Pomožno: 2 in 3 sta različna.
pomozno -/
theorem inj23 : Function.Injective r23 := by
  intro i j h; fin_cases i <;> fin_cases j <;> simp_all [r23]

/-- Pomožno: 2ⁿ reši rekurzijo.
pomozno -/
theorem resi2 : resi k56 fun n => (2 : ℝ) ^ n := (lema_koren _ 2 two_ne_zero).2 (korena23 0).2

/-- Splošna rešitev pri različnih korenih.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#razlicni-koreni
besedilo: »$$a_n = C_1r_1^n + C_2r_2^n + \cdots + C_kr_k^n.$$« -/
theorem razlicni_koreni {k : ℕ} (c r : Fin k → ℝ) (hr : ∀ i, r i ≠ 0 ∧ p c (r i) = 0) (hi : Function.Injective r) (a : ℕ → ℝ) :
    resi c a ↔ ∃ C : Fin k → ℝ, ∀ n, a n = ∑ i, C i * r i ^ n := by
  refine ⟨fun ha => (razlicni c r hr hi a ha).exists, fun ⟨C, hC⟩ => ?_⟩
  rw [show a = fun n => ∑ i, C i * r i ^ n from funext hC]
  exact resi_vsota c C (fun j n => r j ^ n) fun j => (lema_koren c _ (hr j).1).2 (hr j).2

example := razlicni_koreni k56 r23 korena23 inj23 fun n => 2 ^ n

/-- Pomožno: dvojni koren karakterističnega polinoma da rešitev n·rⁿ.
pomozno -/
theorem dvojni {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (P : Polynomial ℝ)
    (hP : P = Polynomial.X ^ k - ∑ i, Polynomial.C (c i) * Polynomial.X ^ (k - 1 - i : ℕ)) (h0 : P.eval r = 0)
    (h1 : P.derivative.eval r = 0) (n : ℕ) : (Polynomial.X ^ n * P).eval r = 0 ∧
    (Polynomial.X ^ n * P).derivative.eval r = 0 ∧
    r * (Polynomial.X ^ n * P).derivative.eval r = ((n + k : ℕ) : ℝ) * r ^ (n + k) -
      ∑ i, c i * (((n + (k - 1 - i) : ℕ) : ℝ) * r ^ (n + (k - 1 - i))) ∧
    ((n + k : ℕ) : ℝ) * r ^ (n + k) = ∑ i, c i * (((n + (k - 1 - i) : ℕ) : ℝ) * r ^ (n + (k - 1 - i))) := by
  have a : (Polynomial.X ^ n * P).eval r = 0 := by rw [Polynomial.eval_mul, h0, mul_zero]
  have b : (Polynomial.X ^ n * P).derivative.eval r = 0 := by
    rw [Polynomial.derivative_mul, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_mul, h0, h1]; ring
  have e : ∀ m : ℕ, r * (Polynomial.X ^ m : Polynomial ℝ).derivative.eval r = (m : ℝ) * r ^ m := fun m => by
    cases m with
    | zero => simp
    | succ m => simp; ring
  have q : r * (Polynomial.X ^ n * P).derivative.eval r = ((n + k : ℕ) : ℝ) * r ^ (n + k) -
      ∑ i, c i * (((n + (k - 1 - i) : ℕ) : ℝ) * r ^ (n + (k - 1 - i))) := by
    have hq : Polynomial.X ^ n * P = Polynomial.X ^ (n + k) -
        ∑ i, Polynomial.C (c i) * Polynomial.X ^ (n + (k - 1 - i) : ℕ) := by
      rw [hP, mul_sub, ← pow_add, mul_sum]
      congr 1
      exact sum_congr rfl fun i _ => by rw [pow_add]; ring
    rw [hq, Polynomial.derivative_sub, Polynomial.eval_sub, mul_sub, e, Polynomial.derivative_sum,
      Polynomial.eval_finsetSum, mul_sum]
    congr 1
    refine sum_congr rfl fun i _ => ?_
    rw [Polynomial.derivative_C_mul, Polynomial.eval_mul, Polynomial.eval_C, ← e]; ring
  exact ⟨a, b, q, by rw [b, mul_zero] at q; exact (sub_eq_zero.1 q.symm)⟩

/-- Koeficienta rekurzije aₙ = 4aₙ₋₁ − 4aₙ₋₂. -/
@[expose] def k44 : Fin 2 → ℝ := ![4, -4]

/-- Polinom rekurzije aₙ = 4aₙ₋₁ − 4aₙ₋₂. -/
noncomputable def p44 : Polynomial ℝ := Polynomial.X ^ 2 - ∑ i, Polynomial.C (k44 i) * Polynomial.X ^ (2 - 1 - i : ℕ)

/-- Pomožno: polinom (x − 2)² ima dvojni koren 2.
pomozno -/
theorem dvojni44 : p44.eval 2 = 0 ∧ p44.derivative.eval 2 = 0 := by
  constructor <;> simp [p44, k44, Fin.sum_univ_two] <;> norm_num

/-- Dokaz za dvojni koren.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dvojni-dokaz
besedilo: »**Dokaz za $m = 2$.** Naj bo $q(x) = x^{n-k}p(x) = x^n - c_1x^{n-1} - \cdots - c_kx^{n-k}$. Ker je $r$ dvojni koren $p$, je tudi koren $q$ in $q'$, zato $rq'(r) = 0$. To je $nr^n - c_1(n-1)r^{n-1} - \cdots - c_k(n-k)r^{n-k} = 0$, kar pove ravno, da $a_n = nr^n$ zadošča rekurziji.« -/
theorem dvojni_dokaz {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (P : Polynomial ℝ)
    (hP : P = Polynomial.X ^ k - ∑ i, Polynomial.C (c i) * Polynomial.X ^ (k - 1 - i : ℕ)) (h0 : P.eval r = 0)
    (h1 : P.derivative.eval r = 0) : (∀ n : ℕ, (Polynomial.X ^ n * P).eval r = 0 ∧
      (Polynomial.X ^ n * P).derivative.eval r = 0 ∧
      r * (Polynomial.X ^ n * P).derivative.eval r = ((n + k : ℕ) : ℝ) * r ^ (n + k) -
        ∑ i, c i * (((n + (k - 1 - i) : ℕ) : ℝ) * r ^ (n + (k - 1 - i)))) ∧ resi c fun n => (n : ℝ) * r ^ n :=
  ⟨fun n => ⟨(dvojni c r P hP h0 h1 n).1, (dvojni c r P hP h0 h1 n).2.1, (dvojni c r P hP h0 h1 n).2.2.1⟩,
    fun n => (dvojni c r P hP h0 h1 n).2.2.2⟩

example := dvojni_dokaz k44 2 p44 rfl dvojni44.1 dvojni44.2

/-- Splošna rešitev nehomogene rekurzije je homogena plus partikularna.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#nehomogena
besedilo: »**Izrek.** Splošna rešitev nehomogene linearne rekurzije je $a_n = a_n^{(h)} + a_n^{(p)}$, kjer je $a_n^{(h)}$ splošna rešitev pripadajoče homogene, $a_n^{(p)}$ pa ena (partikularna) rešitev nehomogene.« -/
theorem nehomogena {k : ℕ} (c : Fin k → ℝ) (f ap : ℕ → ℝ) (hp : ∀ n, ap (n + k) = (∑ i, c i * ap (n + (k - 1 - i))) + f (n + k))
    (a : ℕ → ℝ) : (∀ n, a (n + k) = (∑ i, c i * a (n + (k - 1 - i))) + f (n + k)) ↔
      ∃ ah, resi c ah ∧ ∀ n, a n = ah n + ap n := by
  constructor
  · intro h
    refine ⟨fun n => a n - ap n, fun n => ?_, fun n => by ring⟩
    simp only [h n, hp n, mul_sub, sum_sub_distrib]; ring
  · rintro ⟨ah, h1, h2⟩ n
    simp only [h2, h1 n, hp n, mul_add, sum_add_distrib]; ring

example := nehomogena (k := 1) (fun _ => 1) 0 0 (by simp)

/-- Pomožno: rekurzija prvega reda.
pomozno -/
theorem prvi_red (q b : ℝ) (hq : q ≠ 1) (a : ℕ → ℝ) : (∀ n, a (n + 1) = q * a n + b) ↔
    ∀ n, a n = b / (1 - q) + (a 0 - b / (1 - q)) * q ^ n := by
  have h0 : 1 - q ≠ 0 := sub_ne_zero.2 hq.symm
  have hs : b / (1 - q) = q * (b / (1 - q)) + b := by field_simp; ring
  constructor
  · intro h n
    induction n with
    | zero => simp
    | succ n ih => rw [h, ih, pow_succ]; linear_combination -hs
  · intro h n
    rw [h (n + 1), h n, pow_succ]; linear_combination hs

/-- Negibna točka in formula za rekurzijo prvega reda.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#prvi-red-formula
besedilo: »Za rekurzijo prvega reda $a_{n+1} = qa_n + b$ s $q \ne 1$ je partikularna rešitev stalnica $a^* = b/(1 - q)$ (**negibna točka**), zato $a_n = a^* + (a_0 - a^*)q^n$.« -/
theorem prvi_red_formula (q b : ℝ) (hq : q ≠ 1) (a : ℕ → ℝ) : (∀ x : ℝ, x = q * x + b ↔ x = b / (1 - q)) ∧
    ((∀ n, a (n + 1) = q * a n + b) → ∀ n, a n = b / (1 - q) + (a 0 - b / (1 - q)) * q ^ n) := by
  have h0 : 1 - q ≠ 0 := sub_ne_zero.2 hq.symm
  refine ⟨fun x => ?_, (prvi_red q b hq a).1⟩
  rw [eq_div_iff h0]
  constructor <;> intro h <;> linear_combination h

example := (prvi_red_formula 2 1 (by norm_num) fun n => 2 ^ n - 1).2 (fun n => by ring)

/-- Formula iz podatkov.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#prvi-red-podatki
besedilo: »$a^* = \dfrac{b}{1 - q}$, $a_n = a^* + (a_0 - a^*)q^n$« -/
theorem prvi_red_podatki (q b A : ℝ) (hq : q ≠ 1) (hA : A = b / (1 - q)) (a : ℕ → ℝ) (h : ∀ n, a (n + 1) = q * a n + b) :
    A = q * A + b ∧ ∀ n, a n = A + (a 0 - A) * q ^ n := by
  subst hA
  exact ⟨((prvi_red_formula q b hq a).1 _).2 rfl, (prvi_red q b hq a).1 h⟩

example := prvi_red_podatki 2 1 (-1) (by norm_num) (by norm_num) (fun n => 2 ^ n - 1) (fun n => by ring)

/-- Povzetek za prvi red.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#prvi-red-povzetek
besedilo: »Prvi red: $a_{n+1} = qa_n + b$ ima negibno točko $b/(1 - q)$ in $a_n = a^* + (a_0 - a^*)q^n$.« -/
theorem prvi_red_povzetek (q b : ℝ) (hq : q ≠ 1) (a : ℕ → ℝ) (h : ∀ n, a (n + 1) = q * a n + b) :
    b / (1 - q) = q * (b / (1 - q)) + b ∧ ∀ n, a n = b / (1 - q) + (a 0 - b / (1 - q)) * q ^ n :=
  prvi_red_podatki q b _ hq rfl a h

example := prvi_red_povzetek 2 1 (by norm_num) (fun n => 2 ^ n - 1) (fun n => by ring)

open PowerSeries in
/-- Pomožno: geometrijska vrsta.
pomozno -/
theorem geo (r : ℝ) : (1 - C r * X) * PowerSeries.mk (fun n => r ^ n) = 1 := by
  ext n
  cases n with
  | zero => simp [sub_mul, mul_assoc]
  | succ n => simp [sub_mul, mul_assoc, coeff_succ_X_mul, coeff_one, pow_succ']

open PowerSeries in
/-- Pomožno: obrat iz produkta 1.
pomozno -/
theorem obrat (a b : PowerSeries ℝ) (h : a * b = 1) : a⁻¹ = b := by
  have h0 : constantCoeff a ≠ 0 := fun h0 => by
    have := congrArg constantCoeff h
    rw [map_mul, h0, zero_mul, map_one] at this; exact zero_ne_one this
  exact ((eq_inv_iff_mul_eq_one h0).2 (by rw [mul_comm]; exact h)).symm

open PowerSeries in
/-- Pomožno: kvadrat geometrijske vrste.
pomozno -/
theorem geo2 : ((1 - X) ^ 2 : PowerSeries ℝ) * PowerSeries.mk (fun n => (n + 1 : ℝ)) = 1 := by
  have h1 : (1 - X : PowerSeries ℝ) * PowerSeries.mk (fun n => (n + 1 : ℝ)) = PowerSeries.mk fun _ => 1 := by
    ext n
    cases n with
    | zero => simp [sub_mul]
    | succ n => simp [sub_mul, coeff_succ_X_mul]
  have h2 := geo 1
  simp only [map_one, one_mul, one_pow] at h2
  rw [pow_two, mul_assoc, h1, h2]

open PowerSeries in
/-- Geometrijska vrsta.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vrsta-1
besedilo: »$$\frac{1}{1 - rx} = \sum_{n \ge 0} r^nx^n,$$« -/
theorem vrsta_1 (r : ℝ) : (1 - C r * X)⁻¹ = PowerSeries.mk fun n => r ^ n := obrat _ _ (geo r)

open PowerSeries in
/-- Vrsta z dvojnim imenovalcem.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vrsta-2
besedilo: »$$\frac{1}{(1 - x)^2} = \sum_{n \ge 0} (n + 1)x^n.$$« -/
theorem vrsta_2 : ((1 - X) ^ 2 : PowerSeries ℝ)⁻¹ = PowerSeries.mk fun n => (n + 1 : ℝ) := obrat _ _ geo2

open PowerSeries in
/-- Utemeljitev razvojev in zamik.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vrsta-dokaz
besedilo: »Prvi sledi iz $(1 - rx)\sum r^nx^n = 1$, drugi z odvajanjem $\sum x^n = \frac{1}{1-x}$. Množenje z $x$ zamakne zaporedje: $xA(x) = \sum a_{n-1}x^n$.« -/
theorem vrsta_dokaz : (∀ r : ℝ, (1 - C r * X) * PowerSeries.mk (fun n => r ^ n) = 1) ∧
    (PowerSeries.derivative (PowerSeries.mk fun _ => (1 : ℝ)) = PowerSeries.mk (fun n => (n + 1 : ℝ)) ∧
      (1 - X : PowerSeries ℝ)⁻¹ = PowerSeries.mk fun _ => 1) ∧
    ∀ (a : ℕ → ℝ) (n : ℕ), coeff (n + 1) (X * PowerSeries.mk a) = a n ∧ coeff 0 (X * PowerSeries.mk a) = 0 := by
  refine ⟨geo, ⟨?_, ?_⟩, fun a n => ⟨by simp [coeff_succ_X_mul], by simp⟩⟩
  · ext n; simp [coeff_derivative]
  · have h2 := geo 1
    simp only [map_one, one_mul, one_pow] at h2
    exact obrat _ _ h2

/-- Pomožno: korenu r ustreza v obrnjenem polinomu faktor 1 − rx.
pomozno -/
theorem obrnjen {k : ℕ} (r : Fin k → ℝ) :
    (∏ i, (Polynomial.X - Polynomial.C (r i))).reverse = ∏ i, (1 - Polynomial.C (r i) * Polynomial.X) := by
  have h1 : ∀ s : ℝ, (Polynomial.X - Polynomial.C s).reverse = 1 - Polynomial.C s * Polynomial.X := fun s => by
    have h1 : (Polynomial.reverse (1 : Polynomial ℝ)) = 1 := by simpa using Polynomial.reverse_C (1 : ℝ)
    have h2 : (Polynomial.X : Polynomial ℝ).reverse = 1 := by
      have := Polynomial.reverse_mul_X (1 : Polynomial ℝ)
      rwa [one_mul, h1] at this
    rw [sub_eq_add_neg, ← Polynomial.C_neg, Polynomial.reverse_add_C, h2, Polynomial.natDegree_X, pow_one, Polynomial.C_neg]
    ring
  induction k with
  | zero => simpa using Polynomial.reverse_C (1 : ℝ)
  | succ k ih => rw [Fin.prod_univ_succ, Fin.prod_univ_succ, Polynomial.reverse_mul_of_domain, h1, ih]

open PowerSeries in
/-- Rodovni funkciji zaporedij 3ⁿ in n + 1; pri homogeni rekurziji je imenovalec obrnjeni karakteristični polinom.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vrsti-primera
besedilo: »$A(x) = \frac{1}{1 - 3x}$ in $B(x) = \frac{1}{(1-x)^2}$. Zaporedje $b_n = (1 + n)\cdot 1^n$ je rešitev rekurzije z dvojnim korenom $1$ ($b_n = 2b_{n-1} - b_{n-2}$), njen karakteristični polinom $(r - 1)^2$ pa se v imenovalcu pojavi kot $(1 - x)^2$: korenu $r$ ustreza faktor $1 - rx$.« -/
theorem vrsti_primera : PowerSeries.mk (fun n => (3 : ℝ) ^ n) = (1 - C 3 * X)⁻¹ ∧
    PowerSeries.mk (fun n => (n + 1 : ℝ)) = ((1 - X) ^ 2 : PowerSeries ℝ)⁻¹ ∧
    (∀ b : ℕ → ℝ, (∀ n, b n = (1 + n) * 1 ^ n) → ∀ n, b (n + 2) = 2 * b (n + 1) - b n) ∧
    (∀ r : ℝ, r ^ 2 - 2 * r + 1 = (r - 1) ^ 2) ∧
    ((Polynomial.X - Polynomial.C (1 : ℝ)) ^ 2).reverse = (1 - Polynomial.X) ^ 2 ∧
    ∀ (k : ℕ) (r : Fin k → ℝ), (∏ i, (Polynomial.X - Polynomial.C (r i))).reverse =
      ∏ i, (1 - Polynomial.C (r i) * Polynomial.X) :=
  ⟨(vrsta_1 3).symm, vrsta_2.symm, fun b h n => by simp only [h]; push_cast; ring, fun r => by ring,
    by simpa using obrnjen (k := 2) fun _ => 1, fun _ => obrnjen⟩

example := vrsti_primera.2.2.1 (fun n => (1 + n) * 1 ^ n) fun _ => rfl

/-- Negibna točka modela ogljika.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#ogljik-1
besedilo: »$a^* = 10/(1 - 0{,}98) = 10/0{,}02 = 500$. Pri tem presežku je vsrkanje ($2\,\%$ od $500$)« -/
theorem ogljik_1 : (10 / (1 - 0.98) : ℝ) = 10 / 0.02 ∧ (10 / 0.02 : ℝ) = 500 ∧ (0.02 * 500 : ℝ) = 10 := by norm_num

/-- Pomožno: formula modela ogljika.
pomozno -/
theorem ogljik (a : ℕ → ℝ) (h0 : a 0 = 250) (h : ∀ n, a (n + 1) = 0.98 * a n + 10) (n : ℕ) : a n = 500 - 250 * 0.98 ^ n := by
  rw [(prvi_red 0.98 10 (by norm_num) a).1 h n, h0]; norm_num; ring

/-- Formula modela ogljika.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#ogljik-2
besedilo: »Homogeni del je $Cq^n$ s $q = 0{,}98$; iz $a_0 = 250$ sledi $C = 250 - 500 = -250$. Torej $a_n = 500 - 250 \cdot 0{,}98^n$.« -/
theorem ogljik_2 (a : ℕ → ℝ) (h0 : a 0 = 250) (h : ∀ n, a (n + 1) = 0.98 * a n + 10) :
    (∀ C : ℝ, a 0 = 500 + C * 0.98 ^ 0 ↔ C = 250 - 500) ∧ (250 - 500 : ℝ) = -250 ∧ ∀ n, a n = 500 - 250 * 0.98 ^ n :=
  ⟨fun C => by rw [h0]; constructor <;> intro h <;> linarith, by norm_num, ogljik a h0 h⟩

/-- Presežek po 20 letih.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#ogljik-3
besedilo: »Po $20$ letih: $0{,}98^{20} \approx 0{,}668$, zato $a_{20} \approx 500 - 250 \cdot 0{,}668 \approx 333$.« -/
theorem ogljik_3 : |(0.98 : ℝ) ^ 20 - 0.668| < 0.0005 ∧ |(500 - 250 * 0.98 ^ 20 : ℝ) - (500 - 250 * 0.668)| < 0.1 ∧
    (500 - 250 * 0.668 : ℝ) = 333 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [abs_lt]; norm_num
  · rw [abs_lt]; norm_num
  · norm_num

/-- Pomožno: presežek preseže 400 natanko od leta 46.
pomozno -/
theorem prag (n : ℕ) : (500 - 250 * 0.98 ^ n : ℝ) > 400 ↔ 46 ≤ n := by
  constructor
  · intro h
    by_contra hn
    have h1 : (0.98 : ℝ) ^ 45 ≤ 0.98 ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    have h2 : (0.4 : ℝ) < 0.98 ^ 45 := by norm_num
    linarith
  · intro hn
    have h1 : (0.98 : ℝ) ^ n ≤ 0.98 ^ 46 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
    have h2 : (0.98 : ℝ) ^ 46 < 0.4 := by norm_num
    linarith

set_option exponentiation.threshold 1000 in
/-- Leto, ko presežek preseže 400.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#ogljik-4
besedilo: »$a_n > 400$ pomeni $0{,}98^n < 0{,}4$, torej $n > \ln 0{,}4/\ln 0{,}98 \approx 45{,}4$. Preizkus: $a_{45} \approx 399{,}3$, $a_{46} \approx 401{,}3$.« -/
theorem ogljik_4 : (∀ n : ℕ, ((500 - 250 * 0.98 ^ n : ℝ) > 400 ↔ (0.98 : ℝ) ^ n < 0.4) ∧
      ((0.98 : ℝ) ^ n < 0.4 ↔ (n : ℝ) > Real.log 0.4 / Real.log 0.98)) ∧
    |Real.log 0.4 / Real.log 0.98 - 45.4| < 0.05 ∧
    |(500 - 250 * 0.98 ^ 45 : ℝ) - 399.3| < 0.05 ∧ |(500 - 250 * 0.98 ^ 46 : ℝ) - 401.3| < 0.05 := by
  have hl : Real.log 0.98 < 0 := Real.log_neg (by norm_num) (by norm_num)
  refine ⟨fun n => ⟨by constructor <;> intro h <;> linarith, ?_⟩, ?_, ?_, ?_⟩
  · rw [gt_iff_lt, div_lt_iff_of_neg hl, ← Real.log_pow, Real.log_lt_log_iff (by positivity) (by norm_num)]
  · have a1 : 909 * Real.log 0.98 < 20 * Real.log 0.4 := by
      have := Real.log_lt_log (by positivity) (show (0.98 : ℝ) ^ 909 < 0.4 ^ 20 by norm_num)
      simpa [Real.log_pow] using this
    have a2 : 20 * Real.log 0.4 < 907 * Real.log 0.98 := by
      have := Real.log_lt_log (by positivity) (show (0.4 : ℝ) ^ 20 < 0.98 ^ 907 by norm_num)
      simpa [Real.log_pow] using this
    rw [abs_lt]
    constructor
    · have : 45.35 < Real.log 0.4 / Real.log 0.98 := by rw [lt_div_iff_of_neg hl]; linarith
      linarith
    · have : Real.log 0.4 / Real.log 0.98 < 45.45 := by rw [div_lt_iff_of_neg hl]; linarith
      linarith
  · rw [abs_lt]; norm_num
  · rw [abs_lt]; norm_num

/-- Odgovor modela ogljika.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#ogljik-5
besedilo: »Odgovor: $a_n = 500 - 250 \cdot 0{,}98^n$; po $20$ letih je presežek okoli $333$ gigaton, mejo $400$ preseže v letu $46$. Presežek se približuje $500$, ne raste neomejeno, dokler so izpusti stalni.« -/
theorem ogljik_5 (a : ℕ → ℝ) (h0 : a 0 = 250) (h : ∀ n, a (n + 1) = 0.98 * a n + 10) : (∀ n, a n = 500 - 250 * 0.98 ^ n) ∧
    |a 20 - 333| < 0.5 ∧ (∀ n, a n > 400 ↔ 46 ≤ n) ∧ Filter.Tendsto a Filter.atTop (nhds 500) ∧ ∀ n, a n < 500 := by
  have e := ogljik a h0 h
  refine ⟨e, ?_, fun n => by rw [e]; exact prag n, ?_, fun n => ?_⟩
  · rw [e, abs_lt]; norm_num
  · rw [show a = fun n => 500 - 250 * (0.98 : ℝ) ^ n from funext e]
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (0.98 : ℝ)) (by norm_num) (by norm_num)).const_mul 250
    simpa using this.const_sub 500
  · rw [e]; have : (0 : ℝ) < 0.98 ^ n := by positivity
    linarith

example := ogljik_2 (fun n => 500 - 250 * 0.98 ^ n) (by norm_num) (fun n => by ring)

example := ogljik_5 (fun n => 500 - 250 * 0.98 ^ n) (by norm_num) (fun n => by ring)

/-- Začetna vrednost t₀.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-1
besedilo: »Začetna vrednost $t_0 = 1$ se ujema z rekurzijo: $t_2 = t_1 + t_0 = 2$. ✓« -/
theorem binet_1 : t 0 = 1 ∧ t 2 = t 1 + t 0 ∧ t 2 = 2 := by decide

/-- Pomožno: meje za √5.
pomozno -/
theorem meje5 : 2.236 < √5 ∧ √5 < 2.2361 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Zlato število φ. -/
noncomputable abbrev φ : ℝ := (1 + √5) / 2

/-- Drugi koren ψ. -/
noncomputable abbrev ψ : ℝ := (1 - √5) / 2

/-- Korena karakterističnega polinoma tlakovanj.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-2
besedilo: »Korena: $r_{1,2} = \dfrac{1 \pm \sqrt5}{2}$, torej $\varphi \approx 1{,}618$ in $\psi \approx -0{,}618$; sta različna.« -/
theorem binet_2 : (∀ r : ℝ, r ^ 2 - r - 1 = 0 ↔ r = φ ∨ r = ψ) ∧ |φ - 1.618| < 0.0005 ∧ |ψ - -0.618| < 0.0005 ∧ φ ≠ ψ := by
  obtain ⟨h1, h2⟩ := meje5
  refine ⟨fun r => ?_, ?_, ?_, ?_⟩
  · rw [← korena_phi]; constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor <;> unfold φ <;> linarith
  · rw [abs_lt]; constructor <;> unfold ψ <;> linarith
  · unfold φ ψ; intro h; linarith

/-- Konstanti iz začetnih pogojev.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-3
besedilo: »Pogoja: $C_1 + C_2 = 1$ in $C_1\varphi + C_2\psi = 1$. Iz prve $C_2 = 1 - C_1$, vstavimo: $C_1(\varphi - \psi) = 1 - \psi$, $\varphi - \psi = \sqrt5$, $1 - \psi = \varphi$, zato $C_1 = \varphi/\sqrt5$ in $C_2 = -\psi/\sqrt5$.« -/
theorem binet_3 (C₁ C₂ : ℝ) : φ - ψ = √5 ∧ 1 - ψ = φ ∧ (C₁ + C₂ = 1 ∧ C₁ * φ + C₂ * ψ = 1 ↔ C₂ = 1 - C₁ ∧ C₁ * (φ - ψ) = 1 - ψ) ∧
    (C₁ + C₂ = 1 ∧ C₁ * φ + C₂ * ψ = 1 ↔ C₁ = φ / √5 ∧ C₂ = -ψ / √5) := by
  have h5 : √5 ≠ 0 := by positivity
  have a : φ - ψ = √5 := by unfold φ ψ; ring
  have b : 1 - ψ = φ := by unfold φ ψ; ring
  have c : C₁ + C₂ = 1 ∧ C₁ * φ + C₂ * ψ = 1 ↔ C₂ = 1 - C₁ ∧ C₁ * (φ - ψ) = 1 - ψ := by
    constructor
    · rintro ⟨x, y⟩; exact ⟨by linarith, by linear_combination y - ψ * x⟩
    · rintro ⟨x, y⟩; exact ⟨by linarith, by rw [x]; linear_combination y⟩
  refine ⟨a, b, c, c.trans ?_⟩
  rw [a, b, eq_div_iff h5, eq_div_iff h5]
  constructor
  · rintro ⟨x, y⟩; exact ⟨y, by rw [x]; linear_combination a - y - b⟩
  · rintro ⟨x, y⟩
    exact ⟨mul_right_cancel₀ h5 (by linear_combination y + x - a + b - b), x⟩

/-- Pomožno: Binetova formula za tlakovanja.
pomozno -/
theorem binet (n : ℕ) : (t n : ℝ) = (φ ^ (n + 1) - ψ ^ (n + 1)) / √5 := by
  have h5 : √5 ≠ 0 := by positivity
  have s : √5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h1 : φ ^ 2 = φ + 1 := (korena_phi _).2 (Or.inl rfl)
  have h2 : ψ ^ 2 = ψ + 1 := (korena_phi _).2 (Or.inr rfl)
  have a : φ - ψ = √5 := by unfold φ ψ; ring
  induction n using Nat.twoStepInduction with
  | zero => rw [zero_add, pow_one, pow_one, a, div_self h5]; simp [t, tlak]
  | one => rw [show 1 + 1 = 2 from rfl, h1, h2, eq_div_iff h5]; simp only [t, tlak, List.length_singleton, Nat.cast_one]; linear_combination -a
  | more n i1 i2 =>
    rw [t_rek, Nat.cast_add, i1, i2, eq_div_iff h5, add_mul, div_mul_cancel₀ _ h5, div_mul_cancel₀ _ h5]
    linear_combination (-φ ^ (n + 1)) * h1 + ψ ^ (n + 1) * h2

/-- Formula za tlakovanja.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-4
besedilo: »Formula: $t_n = \dfrac{\varphi^{n+1} - \psi^{n+1}}{\sqrt5}$ (to je Binetova formula, $t_n = F_{n+1}$).« -/
theorem binet_4 (n : ℕ) : (t n : ℝ) = (φ ^ (n + 1) - ψ ^ (n + 1)) / √5 ∧ t n = Nat.fib (n + 1) := by
  refine ⟨binet n, ?_⟩
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n i1 i2 => rw [t_rek, i1, i2, Nat.fib_add_two (n := n + 1), add_comm]

/-- Pomožno: člen s ψ je majhen.
pomozno -/
theorem psi_majhen (n : ℕ) : |ψ| < 1 ∧ |ψ ^ (n + 1) / √5| < 1 / 2 := by
  obtain ⟨h1, h2⟩ := meje5
  have a : |ψ| < 1 := by rw [abs_lt]; constructor <;> unfold ψ <;> linarith
  refine ⟨a, ?_⟩
  rw [abs_div, abs_pow, abs_of_pos (by positivity : (0 : ℝ) < √5), div_lt_iff₀ (by positivity)]
  have : |ψ| ^ (n + 1) ≤ 1 := pow_le_one₀ (abs_nonneg _) a.le
  linarith

/-- Pomožno: vrednost ψ¹¹ = 89ψ + 55.
pomozno -/
theorem psi11 : |ψ ^ 11 / √5| < 0.003 ∧ |φ ^ 11 / √5 - 88.998| < 0.0005 := by
  obtain ⟨h1, h2⟩ : 2.2360679 < √5 ∧ √5 < 2.236068 :=
    ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have s : √5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have e : ψ ^ 2 = ψ + 1 := (korena_phi _).2 (Or.inr rfl)
  have p11 : ψ ^ 11 = 89 * ψ + 55 := by
    have e4 : ψ ^ 4 = 3 * ψ + 2 := by linear_combination (ψ ^ 2 + ψ + 2) * e
    have e8 : ψ ^ 8 = 21 * ψ + 13 := by linear_combination (ψ ^ 4 + 3 * ψ + 2) * e4 + 9 * e
    have e3 : ψ ^ 3 = 2 * ψ + 1 := by linear_combination (ψ + 1) * e
    linear_combination ψ ^ 3 * e8 + (21 * ψ + 13) * e3 + 42 * e
  have b := binet 10
  rw [show t 10 = 89 by decide] at b
  have c : |ψ ^ 11 / √5| < 0.003 ∧ 0.0015 < -(ψ ^ 11 / √5) ∧ -(ψ ^ 11 / √5) < 0.0025 := by
    have h0 : (0 : ℝ) < √5 := by positivity
    have l : -0.0025 < ψ ^ 11 / √5 := by rw [lt_div_iff₀ h0, p11]; unfold ψ; linarith
    have u : ψ ^ 11 / √5 < -0.0015 := by rw [div_lt_iff₀ h0, p11]; unfold ψ; linarith
    exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith⟩
  refine ⟨c.1, ?_⟩
  rw [sub_div] at b
  norm_num at b
  rw [abs_lt]; constructor <;> linarith [c.2.1, c.2.2]

/-- Preizkus t₁₀ = 89.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-5
besedilo: »Preizkus z rekurzijo: $1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89$ za $n = 0, \ldots, 10$. Iz formule: $\varphi^{11}/\sqrt5 \approx 88{,}998$, $|\psi^{11}/\sqrt5| < 0{,}003$, razlika $(\varphi^{11} - \psi^{11})/\sqrt5$ je natanko $89$. ✓« -/
theorem binet_5 : (List.range 11).map t = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89] ∧ |φ ^ 11 / √5 - 88.998| < 0.0005 ∧
    |ψ ^ 11 / √5| < 0.003 ∧ (φ ^ 11 - ψ ^ 11) / √5 = 89 := by
  have b := binet 10
  rw [show t 10 = 89 by decide] at b
  exact ⟨by decide, psi11.2, psi11.1, by rw [← b]; norm_num⟩

/-- Zaokroževanje na najbližje celo število.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-6
besedilo: »Odgovor: $t_n = (\varphi^{n+1} - \psi^{n+1})/\sqrt5$; ker je $|\psi| < 1$, je $t_n$ kar $\varphi^{n+1}/\sqrt5$, zaokroženo na celo število.« -/
theorem binet_6 (n : ℕ) : (t n : ℝ) = (φ ^ (n + 1) - ψ ^ (n + 1)) / √5 ∧ |ψ| < 1 ∧ round (φ ^ (n + 1) / √5) = (t n : ℤ) := by
  refine ⟨binet n, (psi_majhen n).1, ?_⟩
  have h := (abs_lt.1 (psi_majhen n).2)
  have b := binet n
  rw [sub_div] at b
  rw [round_eq, Int.floor_eq_iff]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- Homogeni del.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-1
besedilo: »Homogeni del: $r^2 - 5r + 6 = (r - 2)(r - 3)$, zato $a_n^{(h)} = \alpha 2^n + \beta 3^n$.« -/
theorem res_1 (a : ℕ → ℝ) : (∀ r : ℝ, r ^ 2 - 5 * r + 6 = (r - 2) * (r - 3)) ∧
    ((∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n) ↔ ∃ α β : ℝ, ∀ n, a n = α * 2 ^ n + β * 3 ^ n) := by
  refine ⟨fun r => by ring, fun h => ⟨3 * a 0 - a 1, a 1 - 2 * a 0, fun n => ?_⟩, fun ⟨α, β, h⟩ n => by simp only [h]; ring⟩
  induction n using Nat.twoStepInduction with
  | zero => ring
  | one => ring
  | more n i1 i2 => rw [h, i1, i2]; ring

/-- Resonanca: nastavek C2ⁿ reši homogeno enačbo, Cn2ⁿ pa ustreza za C = −2.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-2
besedilo: »Desna stran $2^n$ ima $s = 2$, ki je enojni koren. Nastavek $C2^n$ bi bil rešitev homogene enačbe, zato vzamemo $a_n^{(p)} = Cn2^n$.« -/
theorem res_2 : (∀ C : ℝ, ∀ n : ℕ, C * 2 ^ (n + 2) = 5 * (C * 2 ^ (n + 1)) - 6 * (C * 2 ^ n)) ∧
    (¬ ∃ C : ℝ, ∀ n : ℕ, C * 2 ^ (n + 2) = 5 * (C * 2 ^ (n + 1)) - 6 * (C * 2 ^ n) + 2 ^ (n + 2)) ∧
    ∃ C : ℝ, ∀ n : ℕ, C * (n + 2) * 2 ^ (n + 2) = 5 * (C * (n + 1) * 2 ^ (n + 1)) - 6 * (C * n * 2 ^ n) + 2 ^ (n + 2) := by
  refine ⟨fun C n => by ring, fun ⟨C, h⟩ => ?_, -2, fun n => by ring⟩
  have := h 0; norm_num at this; linarith

/-- Določitev konstante C.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-3
besedilo: »Vstavimo in delimo z $2^{n-2}$: $4Cn = 10C(n-1) - 6C(n-2) + 4$, torej $4Cn = 4Cn + 2C + 4$, od koder $C = -2$.« -/
theorem res_3 (C : ℝ) (n : ℕ) (hn : 2 ≤ n) :
    (C * n * 2 ^ n = 5 * (C * (n - 1) * 2 ^ (n - 1)) - 6 * (C * (n - 2) * 2 ^ (n - 2)) + 2 ^ n ↔
      4 * C * n = 10 * C * (n - 1) - 6 * C * (n - 2) + 4) ∧
    (4 * C * n = 10 * C * (n - 1) - 6 * C * (n - 2) + 4 ↔ 4 * C * n = 4 * C * n + 2 * C + 4) ∧
    (4 * C * n = 4 * C * n + 2 * C + 4 ↔ C = -2) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have h2 : (2 : ℝ) ^ m ≠ 0 := by positivity
  refine ⟨?_, ?_, ?_⟩
  · rw [show m + 2 - 1 = m + 1 by omega, Nat.add_sub_cancel]
    have k : C * ((m + 2 : ℕ) : ℝ) * 2 ^ (m + 2) - (5 * (C * (((m + 2 : ℕ) : ℝ) - 1) * 2 ^ (m + 1)) -
        6 * (C * (((m + 2 : ℕ) : ℝ) - 2) * 2 ^ m) + 2 ^ (m + 2)) = 2 ^ m * (4 * C * ((m + 2 : ℕ) : ℝ) -
        (10 * C * (((m + 2 : ℕ) : ℝ) - 1) - 6 * C * (((m + 2 : ℕ) : ℝ) - 2) + 4)) := by ring
    rw [← sub_eq_zero, k, mul_eq_zero, or_iff_right h2, sub_eq_zero]
  · constructor <;> intro h <;> linear_combination h
  · constructor <;> intro h <;> linarith

example := res_3 1 2 le_rfl

/-- Pomožno: splošna rešitev z resonanco.
pomozno -/
theorem res_splosna (a : ℕ → ℝ) : (∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) ↔
    ∃ α β : ℝ, ∀ n, a n = α * 2 ^ n + β * 3 ^ n - n * 2 ^ (n + 1) := by
  constructor
  · intro h
    obtain ⟨α, β, k⟩ := (res_1 fun n => a n + n * 2 ^ (n + 1)).2.1 fun n => by simp only [h]; push_cast; ring
    exact ⟨α, β, fun n => by linear_combination k n⟩
  · rintro ⟨α, β, h⟩ n; simp only [h]; push_cast; ring

/-- Splošna rešitev.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-4
besedilo: »Splošna rešitev: $a_n = \alpha 2^n + \beta 3^n - 2n2^n = \alpha 2^n + \beta 3^n - n2^{n+1}$.« -/
theorem res_4 (a : ℕ → ℝ) : ((∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) ↔
      ∃ α β : ℝ, ∀ n, a n = α * 2 ^ n + β * 3 ^ n - 2 * n * 2 ^ n) ∧
    ∀ (α β : ℝ) (n : ℕ), α * 2 ^ n + β * 3 ^ n - 2 * n * 2 ^ n = α * 2 ^ n + β * 3 ^ n - n * 2 ^ (n + 1) := by
  have e : ∀ (α β : ℝ) (n : ℕ), α * 2 ^ n + β * 3 ^ n - 2 * n * 2 ^ n = α * 2 ^ n + β * 3 ^ n - n * 2 ^ (n + 1) :=
    fun α β n => by ring
  exact ⟨by simp only [e]; exact res_splosna a, e⟩

/-- Konstanti iz začetnih pogojev.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-5
besedilo: »Začetna pogoja: $a_0 = \alpha + \beta = 0$; $a_1 = 2\alpha + 3\beta - 4 = 1$, torej $2\alpha + 3\beta = 5$. Iz prve $\alpha = -\beta$, zato $\beta = 5$, $\alpha = -5$.« -/
theorem res_5 (α β : ℝ) : (α * 2 ^ 0 + β * 3 ^ 0 - (0 : ℕ) * 2 ^ (0 + 1) = α + β ∧
      α * 2 ^ 1 + β * 3 ^ 1 - (1 : ℕ) * 2 ^ (1 + 1) = 2 * α + 3 * β - 4) ∧
    (2 * α + 3 * β - 4 = 1 ↔ 2 * α + 3 * β = 5) ∧ (α + β = 0 ↔ α = -β) ∧
    (α + β = 0 ∧ 2 * α + 3 * β - 4 = 1 ↔ β = 5 ∧ α = -5) := by
  refine ⟨⟨by simp, by norm_num; ring⟩, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · constructor <;> rintro ⟨x, y⟩ <;> constructor <;> linarith

/-- Pomožno: rešitev začetnega problema.
pomozno -/
theorem res_resitev (a : ℕ → ℝ) : (a 0 = 0 ∧ a 1 = 1 ∧ ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) ↔
    ∀ n, a n = 5 * 3 ^ n - 5 * 2 ^ n - n * 2 ^ (n + 1) := by
  constructor
  · rintro ⟨h0, h1, h⟩ n
    induction n using Nat.twoStepInduction with
    | zero => rw [h0]; norm_num
    | one => rw [h1]; norm_num
    | more n i1 i2 => rw [h, i1, i2]; push_cast; ring
  · intro h
    exact ⟨by rw [h]; norm_num, by rw [h]; norm_num, fun n => by simp only [h]; push_cast; ring⟩

/-- Formula.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-6
besedilo: »Formula: $a_n = 5 \cdot 3^n - 5 \cdot 2^n - n2^{n+1}$.« -/
theorem res_6 (a : ℕ → ℝ) : (a 0 = 0 ∧ a 1 = 1 ∧ ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) ↔
    ∀ n, a n = 5 * 3 ^ n - 5 * 2 ^ n - n * 2 ^ (n + 1) := res_resitev a

/-- Preizkus za n = 2 in n = 3.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-7
besedilo: »Preizkus: iz rekurzije $a_2 = 5 \cdot 1 - 0 + 4 = 9$, $a_3 = 5 \cdot 9 - 6 \cdot 1 + 8 = 47$; iz formule $a_2 = 45 - 20 - 16 = 9$ in $a_3 = 135 - 40 - 48 = 47$. ✓« -/
theorem res_7 (a : ℕ → ℝ) (h : a 0 = 0 ∧ a 1 = 1 ∧ ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) :
    (a 2 = 5 * 1 - 0 + 4 ∧ (5 * 1 - 0 + 4 : ℝ) = 9) ∧ (a 3 = 5 * 9 - 6 * 1 + 8 ∧ (5 * 9 - 6 * 1 + 8 : ℝ) = 47) ∧
    (5 * 3 ^ 2 - 5 * 2 ^ 2 - 2 * 2 ^ 3 : ℝ) = 45 - 20 - 16 ∧ (45 - 20 - 16 : ℝ) = 9 ∧
    (5 * 3 ^ 3 - 5 * 2 ^ 3 - 3 * 2 ^ 4 : ℝ) = 135 - 40 - 48 ∧ (135 - 40 - 48 : ℝ) = 47 := by
  have e := (res_resitev a).1 h
  refine ⟨⟨by rw [e]; norm_num, by norm_num⟩, ⟨by rw [e]; norm_num, by norm_num⟩, ?_, ?_, ?_, ?_⟩ <;> norm_num

example := res_7 (fun n => 5 * 3 ^ n - 5 * 2 ^ n - n * 2 ^ (n + 1)) ((res_resitev _).2 fun _ => rfl)

/-- Hanojski stolp: formula.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#hanoi
besedilo: »Koeficient pri $x^n$ je $h_n = 2^n - 1$. Za $n = 3$: $7$ premikov, kar se ujema z $0, 1, 3, 7$ iz rekurzije.« -/
theorem hanoi (h : ℕ → ℕ) : ((h 0 = 0 ∧ ∀ n, h (n + 1) = 2 * h n + 1) ↔ ∀ n, h n = 2 ^ n - 1) ∧
    (List.range 4).map (fun n => 2 ^ n - 1) = [0, 1, 3, 7] := by
  refine ⟨⟨fun ⟨h0, hr⟩ n => ?_, fun e => ⟨by rw [e]; rfl, fun n => ?_⟩⟩, by decide⟩
  · induction n with
    | zero => rw [h0]; rfl
    | succ n ih => rw [hr, ih, pow_succ]; have := Nat.one_le_two_pow (n := n); omega
  · rw [e, e, pow_succ]; have := Nat.one_le_two_pow (n := n); omega

open PowerSeries in
/-- Rodovna funkcija Hanojskega stolpa.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#hanoi-vrsta
besedilo: »Leva stran je $H(x) - h_0 = H(x)$, prva vsota na desni $2xH(x)$, druga $\frac{x}{1-x}$. Zato $H(x)(1 - 2x) = \frac{x}{1-x}$ in $H(x) = \dfrac{x}{(1 - x)(1 - 2x)}$.« -/
theorem hanoi_vrsta (h : ℕ → ℝ) (h0 : h 0 = 0) (hr : ∀ n, h (n + 1) = 2 * h n + 1) :
    PowerSeries.mk h - C (h 0) = PowerSeries.mk h ∧ PowerSeries.mk h = 2 * X * PowerSeries.mk h + X * (1 - X)⁻¹ ∧
    PowerSeries.mk h * (1 - 2 * X) = X * (1 - X)⁻¹ ∧ PowerSeries.mk h = X * ((1 - X) * (1 - 2 * X))⁻¹ := by
  have g : (1 - X : PowerSeries ℝ)⁻¹ = PowerSeries.mk fun _ => 1 := vrsta_dokaz.2.1.2
  have e : PowerSeries.mk h = 2 * X * PowerSeries.mk h + X * (1 - X)⁻¹ := by
    rw [g, mul_assoc, show (2 : PowerSeries ℝ) = C 2 from (map_ofNat _ 2).symm]
    ext n
    cases n with
    | zero => simp [h0]
    | succ n => simp only [map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mk, hr]
  have e2 : PowerSeries.mk h * (1 - 2 * X) = X * (1 - X)⁻¹ := by linear_combination e
  have h2 : constantCoeff (1 - 2 * X : PowerSeries ℝ) ≠ 0 := by simp
  refine ⟨by rw [h0]; simp, e, e2, ?_⟩
  rw [PowerSeries.mul_inv_rev, mul_comm (1 - 2 * X)⁻¹, ← mul_assoc, ← e2, mul_assoc, PowerSeries.mul_inv_cancel _ h2, mul_one]

example := hanoi_vrsta (fun n => 2 ^ n - 1) (by norm_num) (fun n => by ring)

/-- Napačen nastavek pri resonanci.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#napaka-resonanca
besedilo: »Če je $s$ v $f(n) = s^n$ koren karakterističnega polinoma, nastavek $Cs^n$ da $0 = s^n$ in protislovje.« -/
theorem napaka_resonanca {k : ℕ} (c : Fin k → ℝ) (s : ℝ) (hs : s ≠ 0) (hp : p c s = 0) (C : ℝ) (n : ℕ) :
    C * s ^ (n + k) - ∑ i, c i * (C * s ^ (n + (k - 1 - i))) = 0 ∧
    C * s ^ (n + k) ≠ (∑ i, c i * (C * s ^ (n + (k - 1 - i)))) + s ^ (n + k) := by
  have e : C * s ^ (n + k) = ∑ i, c i * (C * s ^ (n + (k - 1 - i))) := by
    rw [show s ^ (n + k) = ∑ i, c i * s ^ (n + (k - 1 - i : ℕ)) from (lema_koren c s hs).2 hp n, mul_sum]; exact sum_congr rfl fun i _ => by ring
  refine ⟨sub_eq_zero.2 e, fun h => ?_⟩
  rw [← e] at h
  exact pow_ne_zero (n + k) hs (by linarith)

example := napaka_resonanca k56 2 two_ne_zero (korena23 0).2 1 0

/-- Povzetek: k začetnih vrednosti določi zaporedje.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#povzetek-red
besedilo: »Linearna rekurzija s konstantnimi koeficienti reda $k$: $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k} + f(n)$; $k$ začetnih vrednosti določi zaporedje.« -/
theorem povzetek_red {k : ℕ} (c : Fin k → ℝ) (f a b : ℕ → ℝ) (ha : ∀ n, a (n + k) = (∑ i, c i * a (n + (k - 1 - i))) + f (n + k))
    (hb : ∀ n, b (n + k) = (∑ i, c i * b (n + (k - 1 - i))) + f (n + k)) (h : ∀ i < k, a i = b i) : a = b :=
  enolicnost (fun n v => (∑ i, c i * v i) + f (n + k)) a b ha hb h

example := povzetek_red (k := 1) (fun _ => 1) 0 0 0 (by simp) (by simp) (by simp)

/-- Izrek o različnih korenih, enolične konstante.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dokaz-razlicni
besedilo: »Izrek: če ima $p(r) = r^k - c_1r^{k-1} - \cdots - c_k$ različne korene $r_1, \ldots, r_k$, je vsaka rešitev $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k}$ oblike $\sum C_ir_i^n$ z enolično določenimi konstantami.« -/
theorem dokaz_razlicni {k : ℕ} (c r : Fin k → ℝ) (hr : ∀ i, r i ≠ 0 ∧ p c (r i) = 0) (hi : Function.Injective r) (a : ℕ → ℝ)
    (ha : resi c a) : ∃! C : Fin k → ℝ, ∀ n, a n = ∑ i, C i * r i ^ n := razlicni c r hr hi a ha

example := dokaz_razlicni k56 r23 korena23 inj23 _ resi2

/-- Potence korenov in njihove kombinacije so rešitve.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dokaz-resitve
besedilo: »Vsak $r_i^n$ je rešitev (vstavimo, delimo z $r_i^{n-k}$, dobimo $p(r_i) = 0$); po linearnosti je rešitev tudi vsaka kombinacija.« -/
theorem dokaz_resitve {k m : ℕ} (c : Fin k → ℝ) (r : Fin m → ℝ) (hr : ∀ i, r i ≠ 0 ∧ p c (r i) = 0) (C : Fin m → ℝ) :
    (∀ i, resi c fun n => r i ^ n) ∧ resi c fun n => ∑ i, C i * r i ^ n := by
  have h : ∀ i, resi c fun n => r i ^ n := fun i => (lema_koren c _ (hr i).1).2 (hr i).2
  exact ⟨h, resi_vsota c C (fun j n => r j ^ n) h⟩

example := dokaz_resitve k56 r23 korena23 kf

/-- Vandermondova determinanta in enolična rešitev sistema.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dokaz-vandermonde
besedilo: »Za dane $a_0, \ldots, a_{k-1}$ rešimo sistem $\sum_i C_ir_i^j = a_j$, $j = 0, \ldots, k-1$. Njegova matrika je Vandermondova z determinanto $\prod_{i<l}(r_l - r_i) \ne 0$, zato ima natanko eno rešitev. Po izreku o enoličnosti je dobljena kombinacija prav iskano zaporedje; drugih rešitev ni.« -/
theorem dokaz_vandermonde {k : ℕ} (c r : Fin k → ℝ) (hr : ∀ i, r i ≠ 0 ∧ p c (r i) = 0) (hi : Function.Injective r)
    (a : ℕ → ℝ) (ha : resi c a) : (Matrix.vandermonde r).det = ∏ i, ∏ l ∈ Ioi i, (r l - r i) ∧
    (Matrix.vandermonde r).det ≠ 0 ∧ (∃! C : Fin k → ℝ, ∀ j : Fin k, ∑ i, C i * r i ^ (j : ℕ) = a j) ∧
    ∀ C : Fin k → ℝ, (∀ j : Fin k, ∑ i, C i * r i ^ (j : ℕ) = a j) → a = fun n => ∑ i, C i * r i ^ n := by
  have k2 : ∀ C : Fin k → ℝ, (∀ j : Fin k, ∑ i, C i * r i ^ (j : ℕ) = a j) → a = fun n => ∑ i, C i * r i ^ n := fun C hC =>
    enolicnost (fun _ v => ∑ i, c i * v i) a _ ha (dokaz_resitve c r hr C).2 fun i hi => (hC ⟨i, hi⟩).symm
  obtain ⟨C, hC, hu⟩ := razlicni c r hr hi a ha
  exact ⟨Matrix.det_vandermonde r, Matrix.det_vandermonde_ne_zero_iff.2 hi,
    ⟨C, fun j => (hC j).symm, fun D hD => hu D fun n => congrFun (k2 D hD) n⟩, k2⟩

example := dokaz_vandermonde k56 r23 korena23 inj23 _ resi2

/-- Dvojni koren (izpit).
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dokaz-dvojni
besedilo: »Dvojni koren: s $q(x) = x^{n-k}p(x)$ velja $q(r) = q'(r) = 0$. Iz $rq'(r) = 0$ sledi $nr^n = \sum_{j=1}^{k} c_j(n - j)r^{n-j}$, kar je rekurzija za $a_n = nr^n$.« -/
theorem dokaz_dvojni {k : ℕ} (c : Fin k → ℝ) (r : ℝ) (P : Polynomial ℝ)
    (hP : P = Polynomial.X ^ k - ∑ i, Polynomial.C (c i) * Polynomial.X ^ (k - 1 - i : ℕ)) (h0 : P.eval r = 0)
    (h1 : P.derivative.eval r = 0) (n : ℕ) : (Polynomial.X ^ n * P).eval r = 0 ∧
    (Polynomial.X ^ n * P).derivative.eval r = 0 ∧ r * (Polynomial.X ^ n * P).derivative.eval r = 0 ∧
    ((n + k : ℕ) : ℝ) * r ^ (n + k) = ∑ i, c i * (((n + (k - 1 - i) : ℕ) : ℝ) * r ^ (n + (k - 1 - i))) := by
  obtain ⟨a, b, -, d⟩ := dvojni c r P hP h0 h1 n
  exact ⟨a, b, by rw [b, mul_zero], d⟩

example := dokaz_dvojni k44 2 p44 rfl dvojni44.1 dvojni44.2 0

/-- Linearna neodvisnost rⁿ in n·rⁿ.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dokaz-neodvisnost
besedilo: »Neodvisnost: iz $\lambda r^n + \mu nr^n = 0$ za vse $n$ sledi pri $n = 0$ $\lambda = 0$ in pri $n = 1$ $\mu r = 0$; ker je $r \ne 0$ ($c_k \ne 0$), je $\mu = 0$. Rešitvi sta neodvisni.« -/
theorem dokaz_neodvisnost (r l m : ℝ) (hr : r ≠ 0) (h : ∀ n : ℕ, l * r ^ n + m * (n * r ^ n) = 0) : l = 0 ∧ m * r = 0 ∧ m = 0 := by
  have h0 := h 0
  have h1 := h 1
  norm_num at h0 h1
  rw [h0, zero_mul, zero_add] at h1
  exact ⟨h0, h1, (mul_eq_zero.1 h1).resolve_right hr⟩

example := dokaz_neodvisnost 1 0 0 one_ne_zero (by simp)

/-- Parcialni ulomki: enačba za koeficiente.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-2
besedilo: »Nastavek: $\dfrac{1}{(1-x)^2(1+x)} = \dfrac{K}{1 - x} + \dfrac{L}{(1 - x)^2} + \dfrac{M}{1 + x}$, torej $1 = K(1 - x)(1 + x) + L(1 + x) + M(1 - x)^2$.« -/
theorem kovanci_2 (K L M : ℝ) : (∀ x : ℝ, x ≠ 1 → x ≠ -1 → 1 / ((1 - x) ^ 2 * (1 + x)) = K / (1 - x) + L / (1 - x) ^ 2 + M / (1 + x)) ↔
    ∀ x : ℝ, x ≠ 1 → x ≠ -1 → 1 = K * (1 - x) * (1 + x) + L * (1 + x) + M * (1 - x) ^ 2 := by
  refine forall_congr' fun x => forall_congr' fun h1 => forall_congr' fun h2 => ?_
  have a : 1 - x ≠ 0 := sub_ne_zero.2 h1.symm
  have b : 1 + x ≠ 0 := fun h => h2 (by linarith)
  have e : K / (1 - x) + L / (1 - x) ^ 2 + M / (1 + x) =
      (K * (1 - x) * (1 + x) + L * (1 + x) + M * (1 - x) ^ 2) / ((1 - x) ^ 2 * (1 + x)) := by field_simp
  rw [e, div_left_inj₀ (by positivity)]

example := (kovanci_2 (1 / 4) (1 / 2) (1 / 4)).2 (fun x _ _ => by ring) 0

/-- Koeficienti parcialnih ulomkov.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-3
besedilo: »Pri $x = 1$: $1 = 2L$, $L = \tfrac12$. Pri $x = -1$: $1 = 4M$, $M = \tfrac14$. Pri $x = 0$: $1 = K + \tfrac12 + \tfrac14$, $K = \tfrac14$.« -/
theorem kovanci_3 (K L M : ℝ) : (∀ x : ℝ, 1 = K * (1 - x) * (1 + x) + L * (1 + x) + M * (1 - x) ^ 2) ↔
    L = 1 / 2 ∧ M = 1 / 4 ∧ K = 1 / 4 := by
  constructor
  · intro h
    have a := h 1; have b := h (-1); have c := h 0
    norm_num at a b c
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩ x; ring

/-- Plačila n evrov s kovanci za 1 in 2 evra: pari (število enic, število dvojk). -/
@[expose] def placila (n : ℕ) : Finset (ℕ × ℕ) := (range (n + 1) ×ˢ range (n + 1)).filter fun q => q.1 + 2 * q.2 = n

/-- Pomožno: število plačil.
pomozno -/
theorem st_placil (n : ℕ) : #(placila n) = n / 2 + 1 := by
  rw [← card_range (n / 2 + 1)]
  refine (card_bij (fun j _ => (n - 2 * j, j)) ?_ ?_ ?_).symm
  · intro j hj; simp only [mem_range] at hj; simp only [placila, mem_filter, mem_product, mem_range]; omega
  · intro i _ j _ h; exact (Prod.ext_iff.1 h).2
  · rintro ⟨x, y⟩ h
    simp only [placila, mem_filter, mem_product, mem_range] at h
    exact ⟨y, by simp only [mem_range]; omega, Prod.ext (by simp only; omega) rfl⟩

/-- Pomožno: formula pri sodem in pri lihem n.
pomozno -/
theorem kovanci_formula (n : ℕ) : (Even n → ((2 * n + 3 + (-1) ^ n) / 4 : ℝ) = (2 * n + 4) / 4 ∧ (n / 2 : ℕ) = (n / 2 : ℝ)) ∧
    (Odd n → ((2 * n + 3 + (-1) ^ n) / 4 : ℝ) = (2 * n + 2) / 4 ∧ (n / 2 : ℕ) = ((n - 1) / 2 : ℝ)) := by
  constructor
  · rintro ⟨k, rfl⟩
    refine ⟨by rw [Even.neg_one_pow ⟨k, rfl⟩]; ring, ?_⟩
    rw [show (k + k) / 2 = k by omega]; push_cast; ring
  · rintro ⟨k, rfl⟩
    refine ⟨by rw [Odd.neg_one_pow ⟨k, rfl⟩]; ring, ?_⟩
    rw [show (2 * k + 1) / 2 = k by omega]; push_cast; ring

/-- Formula za število plačil.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-4
besedilo: »Koeficient pri $x^n$: $b_n = \tfrac14 + \tfrac12(n + 1) + \tfrac14(-1)^n = \dfrac{2n + 3 + (-1)^n}{4}$.« -/
theorem kovanci_4 (n : ℕ) : (#(placila n) : ℝ) = 1 / 4 + 1 / 2 * (n + 1) + 1 / 4 * (-1) ^ n ∧
    (1 / 4 + 1 / 2 * (n + 1) + 1 / 4 * (-1) ^ n : ℝ) = (2 * n + 3 + (-1) ^ n) / 4 := by
  have e : (1 / 4 + 1 / 2 * (n + 1) + 1 / 4 * (-1) ^ n : ℝ) = (2 * n + 3 + (-1) ^ n) / 4 := by ring
  refine ⟨?_, e⟩
  rw [e, st_placil]; push_cast
  rcases Nat.even_or_odd n with h | h
  · rw [((kovanci_formula n).1 h).1, ((kovanci_formula n).1 h).2]; ring
  · rw [((kovanci_formula n).2 h).1, ((kovanci_formula n).2 h).2]; ring

/-- Sodi in lihi n.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-5
besedilo: »Za sod $n$: $b_n = \dfrac{2n + 4}{4} = \dfrac{n}{2} + 1$. Za lih $n$: $b_n = \dfrac{2n + 2}{4} = \dfrac{n + 1}{2} = \left\lfloor \dfrac n2 \right\rfloor + 1$. ✓« -/
theorem kovanci_5 (n : ℕ) : (Even n → (#(placila n) : ℝ) = (2 * n + 4) / 4 ∧ ((2 * n + 4) / 4 : ℝ) = n / 2 + 1) ∧
    (Odd n → (#(placila n) : ℝ) = (2 * n + 2) / 4 ∧ ((2 * n + 2) / 4 : ℝ) = (n + 1) / 2 ∧
      ((n + 1) / 2 : ℝ) = (⌊(n / 2 : ℝ)⌋₊ : ℝ) + 1) := by
  have h := (kovanci_4 n).1.trans (kovanci_4 n).2
  refine ⟨fun e => ⟨h.trans ((kovanci_formula n).1 e).1, by ring⟩, fun o => ⟨h.trans ((kovanci_formula n).2 o).1, by ring, ?_⟩⟩
  rw [show ⌊(n / 2 : ℝ)⌋₊ = n / 2 by have := Nat.floor_div_eq_div (K := ℝ) n 2; simpa using this, ((kovanci_formula n).2 o).2]; ring

example := (kovanci_5 2).1 (by decide)

/-- Vsa tlakovanja dolžine 4.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#stiri
besedilo: »Skupaj $t_4 = 3 + 2 = 5$. Leva skupina so vsa tlakovanja dolžine $3$ z dodano ploščo $1$, desna vsa tlakovanja dolžine $2$ z dodano ploščo $2$; nobeno tlakovanje ni šteto dvakrat.« -/
theorem stiri : t 4 = 3 + 2 ∧ 3 + 2 = 5 ∧ tlak 4 = (tlak 3).map (1 :: ·) ++ (tlak 2).map (2 :: ·) ∧ (tlak 4).Nodup := by decide

/-- Dvojni koren 2.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vaja-1
besedilo: »**Karakteristični polinom:** $r^2 - 4r + 4 = (r - 2)^2$, dvojni koren $2$.« -/
theorem vaja_1 : ∀ r : ℝ, r ^ 2 - 4 * r + 4 = (r - 2) ^ 2 ∧ (r ^ 2 - 4 * r + 4 = 0 ↔ r = 2) := fun r => by
  have e : r ^ 2 - 4 * r + 4 = (r - 2) ^ 2 := by ring
  exact ⟨e, by rw [e, sq_eq_zero_iff, sub_eq_zero]⟩

/-- Splošna rešitev z dvojnim korenom.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vaja-2
besedilo: »**Splošna rešitev:** $a_n = (C_1 + C_2n)2^n$.« -/
theorem vaja_2 (a : ℕ → ℝ) : (∀ n, a (n + 2) = 4 * a (n + 1) - 4 * a n) ↔ ∃ C₁ C₂ : ℝ, ∀ n : ℕ, a n = (C₁ + C₂ * n) * 2 ^ n := by
  refine ⟨fun h => ⟨a 0, a 1 / 2 - a 0, fun n => ?_⟩, fun ⟨C₁, C₂, h⟩ n => by simp only [h]; push_cast; ring⟩
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => push_cast; ring
  | more n i1 i2 => rw [h, i1, i2]; push_cast; ring

/-- Druga konstanta pri C₁ = 1.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vaja-4
besedilo: »**$n = 1$:** $(1 + C_2) \cdot 2 = 6$, torej $C_2 = 2$.« -/
theorem vaja_4 (C₂ : ℝ) : ((1 + C₂ * (1 : ℕ)) * 2 ^ 1 = (1 + C₂) * 2) ∧ ((1 + C₂) * 2 = 6 ↔ C₂ = 2) :=
  ⟨by norm_num, by constructor <;> intro h <;> linarith⟩

/-- Rešitev vaje.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vaja-5
besedilo: »**Rešitev:** $a_n = (1 + 2n)2^n$.« -/
theorem vaja_5 (a : ℕ → ℝ) : (a 0 = 1 ∧ a 1 = 6 ∧ ∀ n, a (n + 2) = 4 * a (n + 1) - 4 * a n) ↔ ∀ n : ℕ, a n = (1 + 2 * n) * 2 ^ n := by
  constructor
  · rintro ⟨h0, h1, h⟩ n
    induction n using Nat.twoStepInduction with
    | zero => rw [h0]; norm_num
    | one => rw [h1]; norm_num
    | more n i1 i2 => rw [h, i1, i2]; push_cast; ring
  · intro h
    exact ⟨by rw [h]; norm_num, by rw [h]; norm_num, fun n => by simp only [h]; push_cast; ring⟩

/-- Preizkus vaje.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#vaja-6
besedilo: »**Preizkus:** $a_2 = 4 \cdot 6 - 4 \cdot 1 = 20$ in $(1 + 4) \cdot 4 = 20$; $a_3 = 4 \cdot 20 - 4 \cdot 6 = 56$ in $(1 + 6) \cdot 8 = 56$. ✓« -/
theorem vaja_6 (a : ℕ → ℝ) (h : a 0 = 1 ∧ a 1 = 6 ∧ ∀ n, a (n + 2) = 4 * a (n + 1) - 4 * a n) :
    (a 2 = 4 * 6 - 4 * 1 ∧ (4 * 6 - 4 * 1 : ℝ) = 20 ∧ ((1 + 4) * 4 : ℝ) = 20) ∧
    (a 3 = 4 * 20 - 4 * 6 ∧ (4 * 20 - 4 * 6 : ℝ) = 56 ∧ ((1 + 6) * 8 : ℝ) = 56) := by
  have e := (vaja_5 a).1 h
  refine ⟨⟨by rw [e]; norm_num, by norm_num, by norm_num⟩, by rw [e]; norm_num, by norm_num, by norm_num⟩

example := vaja_6 (fun n => (1 + 2 * n) * 2 ^ n) ((vaja_5 _).2 fun _ => rfl)

/-- Rekurzija s kompleksnima korenoma je periodična s periodo 6.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#perioda
besedilo: »rešitve periodične s periodo $6$: na primer $1, 1, 0, -1, -1, 0, 1, \ldots$« -/
theorem perioda (a : ℕ → ℝ) (h : ∀ n, a (n + 2) = a (n + 1) - a n) : (∀ n, a (n + 6) = a n) ∧
    (a 0 = 1 ∧ a 1 = 1 → (List.range 7).map a = [1, 1, 0, -1, -1, 0, 1]) := by
  refine ⟨fun n => ?_, fun ⟨h0, h1⟩ => ?_⟩
  · linear_combination h (n + 4) + h (n + 3) - h (n + 1) - h n
  · have h2 := h 0; have h3 := h 1; have h4 := h 2; have h5 := h 3; have h6 := h 4
    norm_num at h2 h3 h4 h5 h6
    simp only [List.range, List.range.loop, List.map_cons, List.map_nil, h0, h1, h2, h3, h4, h5, h6]
    norm_num

example := (perioda 0 (by simp)).1 0

/-- Zlato število je manjše od 2, zato φⁿ raste počasneje.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kviz-phi
besedilo: »$\varphi^n$ raste počasneje od $2^n$, ker je $\varphi < 2$.« -/
theorem kviz_phi : φ < 2 ∧ Filter.Tendsto (fun n : ℕ => φ ^ n / 2 ^ n) Filter.atTop (nhds 0) := by
  obtain ⟨h1, h2⟩ := meje5
  have a : φ < 2 := by unfold φ; linarith
  refine ⟨a, ?_⟩
  simp only [← div_pow]
  exact tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by rw [div_lt_one two_pos]; exact a)

/-- 3ⁿ prehiti n2ⁿ.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kviz-rast
besedilo: »$n2^n/3^n = n(2/3)^n \to 0$, zato $3^n$ prehiti $n2^n$.« -/
theorem kviz_rast : (∀ n : ℕ, (n * 2 ^ n / 3 ^ n : ℝ) = n * (2 / 3) ^ n) ∧
    Filter.Tendsto (fun n : ℕ => (n * (2 / 3) ^ n : ℝ)) Filter.atTop (nhds 0) :=
  ⟨fun n => by rw [div_pow]; ring, tendsto_self_mul_const_pow_of_lt_one (by norm_num) (by norm_num)⟩

/-- Členi rekurzije aₙ = aₙ₋₁ + 2aₙ₋₂.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kviz-cleni
besedilo: »$a_2 = 1 + 2 = 3$, $a_3 = 3 + 2 = 5$, $a_4 = 5 + 6 = 11$, $a_5 = 11 + 10 = 21$.« -/
theorem kviz_cleni (a : ℕ → ℕ) (h : a 0 = 1 ∧ a 1 = 1 ∧ ∀ n, a (n + 2) = a (n + 1) + 2 * a n) :
    (a 2 = 1 + 2 ∧ 1 + 2 = 3) ∧ (a 3 = 3 + 2 ∧ 3 + 2 = 5) ∧ (a 4 = 5 + 6 ∧ 5 + 6 = 11) ∧ a 5 = 11 + 10 ∧ 11 + 10 = 21 := by
  obtain ⟨h0, h1, h⟩ := h
  have h2 := h 0; have h3 := h 1; have h4 := h 2; have h5 := h 3
  norm_num at h2 h3 h4 h5
  omega

example := kviz_cleni (fun n => (2 ^ (n + 1) + (if Even n then 1 else 0) - (if Even n then 0 else 1)) / 3)
  ⟨by decide, by decide, fun n => by
    have h3 : ∀ m : ℕ, 2 ^ (2 * m) % 3 = 1 := fun m => by rw [pow_mul, Nat.pow_mod]; simp
    rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
    · have := h3 m
      simp [Nat.even_add, pow_succ] at this ⊢; omega
    · have := h3 m
      simp [Nat.even_add, pow_succ] at this ⊢; omega⟩

open PowerSeries in
/-- Koeficient pri x⁴.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kviz-koeficient
besedilo: »$\frac{1}{(1-x)^2} = \sum (n + 1)x^n = 1 + 2x + 3x^2 + 4x^3 + 5x^4 + \cdots$, zato je koeficient $5$.« -/
theorem kviz_koeficient : ((1 - X) ^ 2 : PowerSeries ℝ)⁻¹ = PowerSeries.mk (fun n => (n + 1 : ℝ)) ∧
    (List.range 5).map (fun n => coeff n ((1 - X) ^ 2 : PowerSeries ℝ)⁻¹) = [1, 2, 3, 4, 5] := by
  refine ⟨vrsta_2, ?_⟩
  rw [vrsta_2]
  simp only [coeff_mk, List.range, List.range.loop, List.map_cons, List.map_nil]
  norm_num


/-- Pomožno: n·2ⁿ raste hitreje od 2ⁿ in od omejenega člena.
pomozno -/
theorem prevlada_pom (C₁ C₂ C₃ : ℝ) : Filter.Tendsto (fun n : ℕ => C₁ * 2 ^ n / (C₂ * n * 2 ^ n)) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun n : ℕ => C₃ * (-1) ^ n / (C₂ * n * 2 ^ n)) Filter.atTop (nhds 0) := by
  have h1 := tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)
  have h2 : Filter.Tendsto (fun n : ℕ => (-1 / 2 : ℝ) ^ n) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_abs_lt_one (by rw [abs_lt]; norm_num)
  constructor
  · have := h1.const_mul (C₁ / C₂)
    rw [mul_zero] at this
    refine this.congr fun n => ?_
    have : (2 : ℝ) ^ n ≠ 0 := by positivity
    rw [mul_div_mul_right _ _ this, div_mul_div_comm, mul_one]
  · have := (h1.mul h2).const_mul (C₃ / C₂)
    rw [mul_zero, mul_zero] at this
    refine this.congr fun n => ?_
    rw [div_pow, div_mul_div_comm, div_mul_div_comm, one_mul, mul_assoc]

/-- Pomožno: splošna rešitev rekurzije s karakterističnim polinomom (r − 2)²(r + 1).
pomozno -/
theorem prevlada_splosna (a : ℕ → ℝ) : (∀ n, a (n + 3) = 3 * a (n + 2) - 4 * a n) ↔
    ∃ C₁ C₂ C₃ : ℝ, ∀ n : ℕ, a n = (C₁ + C₂ * n) * 2 ^ n + C₃ * (-1) ^ n := by
  constructor
  · intro h
    refine ⟨a 0 - (a 2 - 4 * a 1 + 4 * a 0) / 9,
      (a 1 - 2 * (a 0 - (a 2 - 4 * a 1 + 4 * a 0) / 9) + (a 2 - 4 * a 1 + 4 * a 0) / 9) / 2,
      (a 2 - 4 * a 1 + 4 * a 0) / 9, fun n => ?_⟩
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      match n with
      | 0 => simp
      | 1 => norm_num; ring
      | 2 => norm_num; ring
      | n + 3 => rw [h, ih (n + 2) (by omega), ih n (by omega)]; push_cast; ring
  · rintro ⟨C₁, C₂, C₃, h⟩ n
    simp only [h]; push_cast; ring

/-- Splošna rešitev za (r − 2)²(r + 1) in prevlada člena C₂n2ⁿ.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#prevlada
besedilo: »$a_n = (C_1 + C_2n)2^n + C_3(-1)^n$. Za velike $n$ prevlada $C_2n2^n$ (če $C_2 \ne 0$), ker raste hitreje od $2^n$, člen $(-1)^n$ pa ostane omejen.« -/
theorem prevlada (a : ℕ → ℝ) : (∀ r : ℝ, r ^ 3 - (3 * r ^ 2 - 4) = (r - 2) ^ 2 * (r + 1)) ∧
    ((∀ n, a (n + 3) = 3 * a (n + 2) - 4 * a n) ↔
      ∃ C₁ C₂ C₃ : ℝ, ∀ n : ℕ, a n = (C₁ + C₂ * n) * 2 ^ n + C₃ * (-1) ^ n) ∧
    (∀ C₁ C₂ C₃ : ℝ, (∀ n : ℕ, a n = (C₁ + C₂ * n) * 2 ^ n + C₃ * (-1) ^ n) → C₂ ≠ 0 →
      Filter.Tendsto (fun n : ℕ => a n / (C₂ * n * 2 ^ n)) Filter.atTop (nhds 1)) ∧
    Filter.Tendsto (fun n : ℕ => (2 ^ n / (n * 2 ^ n) : ℝ)) Filter.atTop (nhds 0) ∧ ∀ n : ℕ, |(-1 : ℝ) ^ n| ≤ 1 := by
  refine ⟨fun r => by ring, prevlada_splosna a, fun C₁ C₂ C₃ h h2 => ?_, by simpa using (prevlada_pom 1 1 0).1, fun n => by simp⟩
  have := ((prevlada_pom C₁ C₂ C₃).1.add (prevlada_pom C₁ C₂ C₃).2).add_const 1
  rw [add_zero, zero_add] at this
  refine this.congr' ?_
  filter_upwards [Filter.eventually_gt_atTop 0] with n hn
  have hn' : (n : ℝ) ≠ 0 := by positivity
  rw [h]; field_simp; ring

example := (prevlada fun n => (0 + 1 * n) * 2 ^ n + 0 * (-1) ^ n).2.2.1 0 1 0 (fun _ => rfl) one_ne_zero

/-- Karakteristični polinom in oblika rešitve za tlakovanja.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#binet-podatki
besedilo: »$p(r) = r^2 - r - 1$, $t_n = C_1r_1^n + C_2r_2^n$« -/
theorem binet_podatki : (∀ r : ℝ, p kf r = r ^ 2 - r - 1) ∧ ∃ C₁ C₂ : ℝ, ∀ n, (t n : ℝ) = C₁ * φ ^ n + C₂ * ψ ^ n :=
  ⟨fun r => by simp [p, kf, Fin.sum_univ_two]; ring, φ / √5, -ψ / √5, fun n => by rw [binet]; ring⟩

/-- Nastavek pri enojnem korenu.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-podatki
besedilo: »$a_n = a_n^{(h)} + a_n^{(p)}$; $p(r) = r^2 - 5r + 6$; pri $f(n) = 2^n$ in enojnem korenu $2$: $a_n^{(p)} = Cn2^n$« -/
theorem res_podatki : (∀ r : ℝ, p k56 r = r ^ 2 - 5 * r + 6 ∧ r ^ 2 - 5 * r + 6 = (r - 2) * (r - 3)) ∧
    ∃ C : ℝ, ∀ a : ℕ → ℝ, (∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) ↔
      ∃ ah : ℕ → ℝ, (∀ n, ah (n + 2) = 5 * ah (n + 1) - 6 * ah n) ∧ ∀ n, a n = ah n + C * n * 2 ^ n := by
  refine ⟨fun r => ⟨by simp [p, k56, Fin.sum_univ_two]; ring, by ring⟩, -2, fun a => ⟨fun h => ?_, fun ⟨ah, h1, h2⟩ n => ?_⟩⟩
  · exact ⟨fun n => a n + 2 * n * 2 ^ n, fun n => by simp only [h]; push_cast; ring, fun n => by ring⟩
  · simp only [h2, h1]; push_cast; ring

/-- Odgovor naloge z resonanco; prevlada 5·3ⁿ.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#res-8
besedilo: »Odgovor: $a_n = 5 \cdot 3^n - 5 \cdot 2^n - n2^{n+1}$; za velike $n$ prevlada $5 \cdot 3^n$.« -/
theorem res_8 (a : ℕ → ℝ) (h : a 0 = 0 ∧ a 1 = 1 ∧ ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n + 2 ^ (n + 2)) :
    (∀ n, a n = 5 * 3 ^ n - 5 * 2 ^ n - n * 2 ^ (n + 1)) ∧
    Filter.Tendsto (fun n => a n / (5 * 3 ^ n)) Filter.atTop (nhds 1) := by
  have e := (res_resitev a).1 h
  refine ⟨e, ?_⟩
  have h1 : Filter.Tendsto (fun n : ℕ => (2 / 3 : ℝ) ^ n) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have h2 : Filter.Tendsto (fun n : ℕ => (n * (2 / 3) ^ n : ℝ)) Filter.atTop (nhds 0) :=
    tendsto_self_mul_const_pow_of_lt_one (by norm_num) (by norm_num)
  have := (h1.const_sub 1).sub (h2.const_mul (2 / 5))
  rw [mul_zero, sub_zero, sub_zero] at this
  refine this.congr fun n => ?_
  rw [e, div_pow]
  have : (3 : ℝ) ^ n ≠ 0 := by positivity
  field_simp; ring

example := res_8 (fun n => 5 * 3 ^ n - 5 * 2 ^ n - n * 2 ^ (n + 1)) ((res_resitev _).2 fun _ => rfl)

open PowerSeries in
/-- Vrsti iz podatkov.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#hanoi-podatki
besedilo: »$\sum_{n \ge 1} x^n = \dfrac{x}{1 - x}$, $\dfrac{1}{1 - rx} = \sum r^nx^n$« -/
theorem hanoi_podatki : PowerSeries.mk (fun n => if 1 ≤ n then (1 : ℝ) else 0) = X * (1 - X)⁻¹ ∧
    ∀ r : ℝ, (1 - C r * X)⁻¹ = PowerSeries.mk fun n => r ^ n := by
  refine ⟨?_, vrsta_1⟩
  rw [vrsta_dokaz.2.1.2]
  ext n
  cases n with
  | zero => simp
  | succ n => simp [coeff_succ_X_mul]

open PowerSeries in
/-- Vsota rekurzije Hanojskega stolpa po n ≥ 1.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#hanoi-vsota
besedilo: »Pomnožimo rekurzijo z $x^n$ in seštejemo za $n \ge 1$: $\sum_{n \ge 1} h_nx^n = 2x\sum_{n \ge 1} h_{n-1}x^{n-1} + \sum_{n \ge 1} x^n$.« -/
theorem hanoi_vsota (h : ℕ → ℝ) (hr : ∀ n, h (n + 1) = 2 * h n + 1) :
    PowerSeries.mk (fun n => if 1 ≤ n then h n else 0) =
      C 2 * X * PowerSeries.mk h + PowerSeries.mk (fun n => if 1 ≤ n then (1 : ℝ) else 0) := by
  ext n
  cases n with
  | zero => simp [mul_assoc]
  | succ n => simp [mul_assoc, coeff_succ_X_mul, hr]

example := hanoi_vsota (fun n => 2 ^ n - 1) (fun n => by ring)

/-- Povzetek homogene rekurzije.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#povzetek-homogena
besedilo: »korenom karakterističnega polinoma $p(r) = r^k - c_1r^{k-1} - \cdots - c_k$ ustrezajo rešitve $r^n$« -/
theorem povzetek_homogena {k : ℕ} (c : Fin k → ℝ) (r : ℝ) : (resi c fun n => r ^ n) ↔ r ^ k - ∑ i, c i * r ^ (k - 1 - i : ℕ) = 0 := by
  by_cases hr : r = 0
  · subst hr
    constructor
    · intro h; have := h 0; simpa [sub_eq_zero] using this
    · intro h n
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simpa [sub_eq_zero] using h
      · have z : ∀ m : ℕ, (0 : ℝ) ^ (n + m) = 0 := fun m => zero_pow (by omega)
        simp [z]
  · exact lema_koren c r hr

/-- Zapisi za n dni (0 sončno, 1 oblačno, 2 deževno; zadnji dan je na začetku seznama). -/
@[expose] def zapisi : ℕ → List (List ℕ)
  | 0 => [[]]
  | 1 => [[0], [1], [2]]
  | n + 2 => (zapisi (n + 1)).map (0 :: ·) ++ (zapisi (n + 1)).map (1 :: ·) ++
      ((zapisi n).map (fun l => 2 :: 0 :: l) ++ (zapisi n).map fun l => 2 :: 1 :: l)

/-- Dopusten zapis: oznake 0, 1, 2 in nikoli dva zaporedna deževna dneva. -/
@[expose] def dopusten (l : List ℕ) : Prop := (∀ x ∈ l, x < 3) ∧ l.IsChain fun x y => ¬ (x = 2 ∧ y = 2)

/-- Pomožno: dopustnost po prvem elementu.
pomozno -/
theorem dopusten_cons (x : ℕ) (l : List ℕ) : dopusten (x :: l) ↔
    dopusten l ∧ (x = 0 ∨ x = 1 ∨ (x = 2 ∧ ∀ y ∈ l.head?, y ≠ 2)) := by
  unfold dopusten
  cases l with
  | nil => simp; omega
  | cons y l =>
    simp only [List.mem_cons, forall_eq_or_imp, List.isChain_cons_cons, List.head?_cons, Option.mem_def, Option.some.injEq,
      forall_eq']
    constructor
    · rintro ⟨⟨h1, h2, h3⟩, h4, h5⟩; exact ⟨⟨⟨h2, h3⟩, h5⟩, by omega⟩
    · rintro ⟨⟨⟨h2, h3⟩, h5⟩, h6⟩; exact ⟨⟨by omega, h2, h3⟩, by omega, h5⟩

/-- Pomožno: `zapisi n` vsebuje natanko dopustne zapise dolžine n.
pomozno -/
theorem zapisi_mem : ∀ (n : ℕ) (l : List ℕ), l ∈ zapisi n ↔ l.length = n ∧ dopusten l
  | 0, l => by
    rw [show zapisi 0 = [[]] from rfl, List.mem_singleton, List.length_eq_zero_iff]
    exact ⟨fun h => ⟨h, by subst h; simp [dopusten]⟩, fun h => h.1⟩
  | 1, l => by
    rw [show zapisi 1 = [[0], [1], [2]] from rfl]
    constructor
    · intro h
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with rfl | rfl | rfl <;> simp [dopusten]
    · rintro ⟨h1, h2, -⟩
      obtain ⟨x, rfl⟩ := List.length_eq_one_iff.1 h1
      have : x < 3 := h2 x (by simp)
      interval_cases x <;> simp
  | n + 2, l => by
    have h1 := zapisi_mem (n + 1)
    have h2 := zapisi_mem n
    simp only [zapisi, List.mem_append, List.mem_map]
    constructor
    · rintro ((⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩) | (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩))
      · exact ⟨by simp [((h1 a).1 ha).1], (dopusten_cons _ _).2 ⟨((h1 a).1 ha).2, by simp⟩⟩
      · exact ⟨by simp [((h1 a).1 ha).1], (dopusten_cons _ _).2 ⟨((h1 a).1 ha).2, by simp⟩⟩
      · exact ⟨by simp [((h2 a).1 ha).1], (dopusten_cons _ _).2 ⟨(dopusten_cons _ _).2 ⟨((h2 a).1 ha).2, by simp⟩, by simp⟩⟩
      · exact ⟨by simp [((h2 a).1 ha).1], (dopusten_cons _ _).2 ⟨(dopusten_cons _ _).2 ⟨((h2 a).1 ha).2, by simp⟩, by simp⟩⟩
    · rintro ⟨hl, hd⟩
      match l, hl, hd with
      | x :: y :: l, hl, hd =>
        obtain ⟨d1, hx⟩ := (dopusten_cons _ _).1 hd
        obtain ⟨d2, hy⟩ := (dopusten_cons _ _).1 d1
        simp only [List.length_cons] at hl
        rcases hx with rfl | rfl | ⟨rfl, hx⟩
        · exact Or.inl (Or.inl ⟨y :: l, (h1 _).2 ⟨by simp; omega, d1⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨y :: l, (h1 _).2 ⟨by simp; omega, d1⟩, rfl⟩)
        · have hy2 : y ≠ 2 := hx y (by simp)
          rcases hy with rfl | rfl | ⟨rfl, -⟩
          · exact Or.inr (Or.inl ⟨l, (h2 _).2 ⟨by omega, d2⟩, rfl⟩)
          · exact Or.inr (Or.inr ⟨l, (h2 _).2 ⟨by omega, d2⟩, rfl⟩)
          · exact absurd rfl hy2

/-- Pomožno: v seznamu zapisov ni ponovitev.
pomozno -/
theorem zapisi_nodup : ∀ n, (zapisi n).Nodup
  | 0 => by simp [zapisi]
  | 1 => by simp [zapisi]
  | n + 2 => by
    have h1 := zapisi_nodup (n + 1)
    have h2 := zapisi_nodup n
    have i2 : ∀ x : ℕ, Function.Injective fun l : List ℕ => 2 :: x :: l := fun x a b h => by simpa using h
    simp only [zapisi]
    refine List.Nodup.append (List.Nodup.append (h1.map List.cons_injective) (h1.map List.cons_injective) ?_)
      (List.Nodup.append (h2.map (i2 0)) (h2.map (i2 1)) ?_) ?_
    · intro x hx hy
      obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
      obtain ⟨b, -, h⟩ := List.mem_map.1 hy
      simp at h
    · intro x hx hy
      obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
      obtain ⟨b, -, h⟩ := List.mem_map.1 hy
      simp at h
    · intro x hx hy
      rcases List.mem_append.1 hx with hx | hx <;> rcases List.mem_append.1 hy with hy | hy <;>
      · obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
        obtain ⟨b, -, h⟩ := List.mem_map.1 hy
        simp at h

/-- Število dopustnih zapisov. -/
@[expose] def w (n : ℕ) : ℕ := (zapisi n).length

/-- Pomožno: rekurzija za število zapisov.
pomozno -/
theorem w_rek (n : ℕ) : w (n + 2) = 2 * w (n + 1) + 2 * w n := by simp [w, zapisi]; ring

/-- Rekurzija za dopustne zapise.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-1
besedilo: »(a) Glej zadnji dan. Če je suh (sončen ali oblačen, $2$ možnosti), je pred njim katerikoli dopusten zapis za $n - 1$ dni. Če je deževen, mora biti dan pred njim suh ($2$ možnosti), pred tem pa katerikoli zapis za $n - 2$ dni. Zato $w_n = 2w_{n-1} + 2w_{n-2}$ za $n \ge 2$.« -/
theorem zapisi_1 : (∀ (n : ℕ) (l : List ℕ), l ∈ zapisi n ↔ l.length = n ∧ dopusten l) ∧
    (∀ n, (zapisi n).Nodup ∧ w n = (zapisi n).length) ∧
    (∀ (x : ℕ) (l : List ℕ), dopusten (x :: l) ↔ dopusten l ∧ (x = 0 ∨ x = 1 ∨ (x = 2 ∧ ∀ y ∈ l.head?, y ≠ 2))) ∧
    ∀ n, w (n + 2) = 2 * w (n + 1) + 2 * w n :=
  ⟨zapisi_mem, fun n => ⟨zapisi_nodup n, rfl⟩, dopusten_cons, w_rek⟩

example := (zapisi_1.2.2.1 0 []).1 (by simp [dopusten])

/-- Začetni vrednosti.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-2
besedilo: »$w_1 = 3$ (vse tri oznake), $w_2 = 2 \cdot 3 + 2 \cdot 1 = 8$; preizkus: od $9$ parov je prepovedan le »deževno, deževno«. ✓« -/
theorem zapisi_2 : w 1 = 3 ∧ w 2 = 2 * 3 + 2 * 1 ∧ 2 * 3 + 2 * 1 = 8 ∧
    ((range 3 ×ˢ range 3).filter fun q => [q.1, q.2] ∉ zapisi 2) = {(2, 2)} ∧ #(range 3 ×ˢ range 3) = 9 := by decide

/-- Pomožno: kvadrat √3.
pomozno -/
theorem s3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

/-- Pomožno: eksplicitna formula za število zapisov.
pomozno -/
theorem w_formula (n : ℕ) : (w n : ℝ) = (3 + 2 * √3) / 6 * (1 + √3) ^ n + (3 - 2 * √3) / 6 * (1 - √3) ^ n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [w, zapisi]; ring
  | one => simp [w, zapisi]; linear_combination (-2 / 3) * s3
  | more n i1 i2 =>
    rw [w_rek]; push_cast; rw [i1, i2]
    linear_combination (-(3 + 2 * √3) / 6 * (1 + √3) ^ n - (3 - 2 * √3) / 6 * (1 - √3) ^ n) * s3

/-- Korena in splošna rešitev.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-3
besedilo: »(b) $p(r) = r^2 - 2r - 2$, korena $r_{1,2} = 1 \pm \sqrt3$. $w_n = \alpha(1 + \sqrt3)^n + \beta(1 - \sqrt3)^n$.« -/
theorem zapisi_3 : (∀ r : ℝ, r ^ 2 - 2 * r - 2 = 0 ↔ r = 1 + √3 ∨ r = 1 - √3) ∧
    ∃ α β : ℝ, ∀ n, (w n : ℝ) = α * (1 + √3) ^ n + β * (1 - √3) ^ n := by
  refine ⟨fun r => ?_, _, _, w_formula⟩
  rw [show r ^ 2 - 2 * r - 2 = (r - (1 + √3)) * (r - (1 - √3)) by linear_combination s3, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Konstanti α in β.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-4
besedilo: »Iz $w_0 = 1$: $\alpha + \beta = 1$. Iz $w_1 = 3$: $(\alpha + \beta) + \sqrt3(\alpha - \beta) = 3$, torej $\alpha - \beta = 2/\sqrt3$. Sledi $\alpha = \dfrac{3 + 2\sqrt3}{6} \approx 1{,}077$, $\beta = \dfrac{3 - 2\sqrt3}{6} \approx -0{,}077$.« -/
theorem zapisi_4 (α β : ℝ) : (α * (1 + √3) ^ 0 + β * (1 - √3) ^ 0 = α + β ∧
      α * (1 + √3) ^ 1 + β * (1 - √3) ^ 1 = (α + β) + √3 * (α - β)) ∧
    (α + β = 1 → ((α + β) + √3 * (α - β) = 3 ↔ α - β = 2 / √3)) ∧
    (α + β = 1 ∧ (α + β) + √3 * (α - β) = 3 ↔ α = (3 + 2 * √3) / 6 ∧ β = (3 - 2 * √3) / 6) ∧
    |(3 + 2 * √3) / 6 - 1.077| < 0.0005 ∧ |(3 - 2 * √3) / 6 - -0.077| < 0.0005 := by
  have h0 : √3 ≠ 0 := by positivity
  obtain ⟨h1, h2⟩ : 1.732 < √3 ∧ √3 < 1.7321 :=
    ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  refine ⟨⟨by ring, by ring⟩, fun h => ?_, ?_, ?_, ?_⟩
  · rw [eq_div_iff h0]; constructor <;> intro k <;> linarith
  · constructor
    · rintro ⟨x, y⟩
      have z : α - β = 2 * √3 / 3 := by linear_combination (√3 / 3) * (y - x) - (α - β) / 3 * s3
      exact ⟨by linarith, by linarith⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by ring, by linear_combination (2 / 3) * s3⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

example := (zapisi_4 1 0).2.1 (by norm_num)

open PowerSeries in
/-- Rodovna funkcija zapisov.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-5
besedilo: »(c) Iz $W(x) - 2xW(x) - 2x^2W(x) = w_0 + (w_1 - 2w_0)x = 1 + x$ dobimo $W(x) = \dfrac{1 + x}{1 - 2x - 2x^2}$; imenovalec je $(1 - r_1x)(1 - r_2x)$.« -/
theorem zapisi_5 : (PowerSeries.mk (fun n => (w n : ℝ)) - 2 * X * PowerSeries.mk (fun n => (w n : ℝ)) -
      2 * X ^ 2 * PowerSeries.mk (fun n => (w n : ℝ)) = C (w 0 : ℝ) + C ((w 1 : ℝ) - 2 * w 0) * X ∧
      C (w 0 : ℝ) + C ((w 1 : ℝ) - 2 * w 0) * X = 1 + X) ∧
    PowerSeries.mk (fun n => (w n : ℝ)) = (1 + X) * (1 - 2 * X - 2 * X ^ 2)⁻¹ ∧
    (1 - C (1 + √3) * X) * (1 - C (1 - √3) * X) = 1 - 2 * X - 2 * X ^ 2 := by
  have h0 : (w 0 : ℝ) = 1 := by simp [w, zapisi]
  have h1 : (w 1 : ℝ) = 3 := by simp [w, zapisi]
  have c2 : (2 : PowerSeries ℝ) = C 2 := (map_ofNat _ 2).symm
  have e2 : C (w 0 : ℝ) + C ((w 1 : ℝ) - 2 * w 0) * X = 1 + X := by
    rw [h0, h1, show (3 - 2 * 1 : ℝ) = 1 by norm_num, map_one, one_mul]
  have e1 : PowerSeries.mk (fun n => (w n : ℝ)) - 2 * X * PowerSeries.mk (fun n => (w n : ℝ)) -
      2 * X ^ 2 * PowerSeries.mk (fun n => (w n : ℝ)) = 1 + X := by
    rw [c2, pow_two, mul_assoc, mul_assoc, mul_assoc]
    ext n
    match n with
    | 0 => simp [h0]
    | 1 => simp [coeff_succ_X_mul, coeff_one, h0, h1]; norm_num
    | n + 2 =>
      simp only [map_sub, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mk, coeff_one, coeff_X, w_rek]
      push_cast; simp
  have hc : constantCoeff (1 - 2 * X - 2 * X ^ 2 : PowerSeries ℝ) ≠ 0 := by simp
  refine ⟨⟨e1.trans e2.symm, e2⟩, ?_, ?_⟩
  · rw [← e1, show PowerSeries.mk (fun n => (w n : ℝ)) - 2 * X * PowerSeries.mk (fun n => (w n : ℝ)) -
      2 * X ^ 2 * PowerSeries.mk (fun n => (w n : ℝ)) = PowerSeries.mk (fun n => (w n : ℝ)) * (1 - 2 * X - 2 * X ^ 2) by ring,
      mul_assoc, PowerSeries.mul_inv_cancel _ hc, mul_one]
  · have h3 : (C √3 : PowerSeries ℝ) ^ 2 = 3 := by rw [← map_pow, s3, map_ofNat]
    simp only [map_add, map_sub, map_one]
    linear_combination (-X ^ 2) * h3

/-- Pomožno: vrednosti w do 10.
pomozno -/
theorem w_vred : (List.range 11).map w = [1, 3, 8, 22, 60, 164, 448, 1224, 3344, 9136, 24960] := by
  have a0 : w 0 = 1 := rfl
  have a1 : w 1 = 3 := rfl
  have a2 : w 2 = 8 := (w_rek 0).trans (by rw [show w (0 + 1) = 3 from a1, a0])
  have a3 : w 3 = 22 := (w_rek 1).trans (by rw [show w (1 + 1) = 8 from a2, a1])
  have a4 : w 4 = 60 := (w_rek 2).trans (by rw [show w (2 + 1) = 22 from a3, a2])
  have a5 : w 5 = 164 := (w_rek 3).trans (by rw [show w (3 + 1) = 60 from a4, a3])
  have a6 : w 6 = 448 := (w_rek 4).trans (by rw [show w (4 + 1) = 164 from a5, a4])
  have a7 : w 7 = 1224 := (w_rek 5).trans (by rw [show w (5 + 1) = 448 from a6, a5])
  have a8 : w 8 = 3344 := (w_rek 6).trans (by rw [show w (6 + 1) = 1224 from a7, a6])
  have a9 : w 9 = 9136 := (w_rek 7).trans (by rw [show w (7 + 1) = 3344 from a8, a7])
  have a10 : w 10 = 24960 := (w_rek 8).trans (by rw [show w (8 + 1) = 9136 from a9, a8])
  simp only [List.range, List.range.loop, List.map_cons, List.map_nil, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- Delež dopustnih zapisov za 10 dni.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-6
besedilo: »(d) Z rekurzijo: $1, 3, 8, 22, 60, 164$, nato $448, 1224, 3344, 9136, 24\,960$, torej $w_{10} = 24\,960$ (formula da isto). Vseh zapisov je $3^{10} = 59\,049$, delež $24\,960/59\,049 \approx 0{,}423$.« -/
theorem zapisi_6 : (List.range 11).map w = [1, 3, 8, 22, 60, 164, 448, 1224, 3344, 9136, 24960] ∧ w 10 = 24960 ∧
    Fintype.card (Fin 10 → Fin 3) = 3 ^ 10 ∧ 3 ^ 10 = 59049 ∧ |(24960 / 59049 : ℝ) - 0.423| < 0.0005 := by
  have h := congrArg (fun l : List ℕ => l[10]?) w_vred
  refine ⟨w_vred, by simpa using h, by simp, by norm_num, by rw [abs_lt]; norm_num⟩

open PowerSeries in
/-- Odgovor o dopustnih zapisih; delež pada proti 0.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#zapisi-7
besedilo: »Odgovor: $w_n = 2w_{n-1} + 2w_{n-2}$, $w_n = \frac{3 + 2\sqrt3}{6}(1 + \sqrt3)^n + \frac{3 - 2\sqrt3}{6}(1 - \sqrt3)^n$, $W(x) = \frac{1 + x}{1 - 2x - 2x^2}$; dopustnih je okoli $42\,\%$ zapisov za $10$ dni. Delež pada proti $0$, ker je $1 + \sqrt3 \approx 2{,}73 < 3$.« -/
theorem zapisi_7 : (∀ n, w (n + 2) = 2 * w (n + 1) + 2 * w n) ∧
    (∀ n, (w n : ℝ) = (3 + 2 * √3) / 6 * (1 + √3) ^ n + (3 - 2 * √3) / 6 * (1 - √3) ^ n) ∧
    PowerSeries.mk (fun n => (w n : ℝ)) = (1 + X) * (1 - 2 * X - 2 * X ^ 2)⁻¹ ∧
    |(w 10 / 3 ^ 10 : ℝ) - 0.42| < 0.005 ∧ (|1 + √3 - 2.73| < 0.005 ∧ 1 + √3 < 3) ∧
    Filter.Tendsto (fun n => (w n / 3 ^ n : ℝ)) Filter.atTop (nhds 0) := by
  obtain ⟨h1, h2⟩ : 1.732 < √3 ∧ √3 < 1.7321 :=
    ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  refine ⟨w_rek, w_formula, zapisi_5.2.1, ?_, ⟨by rw [abs_lt]; constructor <;> linarith, by linarith⟩, ?_⟩
  · rw [zapisi_6.2.1, abs_lt]; norm_num
  · have a := (tendsto_pow_atTop_nhds_zero_of_abs_lt_one (r := (1 + √3) / 3) (by rw [abs_lt]; constructor <;> linarith)).const_mul
      ((3 + 2 * √3) / 6)
    have b := (tendsto_pow_atTop_nhds_zero_of_abs_lt_one (r := (1 - √3) / 3) (by rw [abs_lt]; constructor <;> linarith)).const_mul
      ((3 - 2 * √3) / 6)
    have c := a.add b
    rw [mul_zero, mul_zero, add_zero] at c
    refine c.congr fun n => ?_
    rw [w_formula, div_pow, div_pow]; ring

/-- Začetni vrednosti določita α in β; pri β = 0 ostane le 2ⁿ.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kviz-zacetni
besedilo: »Začetni vrednosti določita le $\alpha$ in $\beta$; korena $2$ in $3$ sta lastnost rekurzije. Pri posebnih začetnih vrednostih je lahko $\beta = 0$ in zaporedje raste le kot $2^n$.« -/
theorem kviz_zacetni (a : ℕ → ℝ) (h : ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n) : (∀ r : ℝ, r ^ 2 - 5 * r + 6 = 0 ↔ r = 2 ∨ r = 3) ∧
    (∃! q : ℝ × ℝ, ∀ n, a n = q.1 * 2 ^ n + q.2 * 3 ^ n) ∧ (a 1 = 2 * a 0 → ∀ n, a n = a 0 * 2 ^ n) := by
  refine ⟨fun r => by rw [(res_1 a).1 r, mul_eq_zero, sub_eq_zero, sub_eq_zero], ?_, fun h1 n => ?_⟩
  · obtain ⟨α, β, k⟩ := (res_1 a).2.1 h
    refine ⟨(α, β), k, fun q hq => ?_⟩
    have a0 := k 0; have a1 := k 1; have b0 := hq 0; have b1 := hq 1
    norm_num at a0 a1 b0 b1
    exact Prod.ext (by simp only; linarith) (by simp only; linarith)
  · induction n using Nat.twoStepInduction with
    | zero => ring
    | one => rw [h1]; ring
    | more n i1 i2 => rw [h, i1, i2]; ring

example := (kviz_zacetni (fun n => 2 ^ n) (fun n => by ring)).2.2 (by norm_num)

open PowerSeries in
/-- Rodovna funkcija plačil s kovanci.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-1
besedilo: »Število dvojk $j$ in enic $n - 2j$ natanko določa plačilo. Rodovna funkcija: $B(x) = (1 + x + x^2 + \cdots)(1 + x^2 + x^4 + \cdots) = \dfrac{1}{(1 - x)(1 - x^2)} = \dfrac{1}{(1 - x)^2(1 + x)}$.« -/
theorem kovanci_1 : (∀ n j : ℕ, 2 * j ≤ n → (n - 2 * j, j) ∈ placila n ∧ ∀ x, (x, j) ∈ placila n → x = n - 2 * j) ∧
    PowerSeries.mk (fun n => (#(placila n) : ℝ)) =
      PowerSeries.mk (fun _ => (1 : ℝ)) * PowerSeries.mk (fun n => if Even n then (1 : ℝ) else 0) ∧
    PowerSeries.mk (fun n => (#(placila n) : ℝ)) = ((1 - X) * (1 - X ^ 2))⁻¹ ∧
    PowerSeries.mk (fun n => (#(placila n) : ℝ)) = ((1 - X) ^ 2 * (1 + X))⁻¹ := by
  have a : (1 - X : PowerSeries ℝ) * PowerSeries.mk (fun _ => (1 : ℝ)) = 1 := by
    have h2 := geo 1
    simp only [map_one, one_mul, one_pow] at h2; exact h2
  have b : (1 - X ^ 2 : PowerSeries ℝ) * PowerSeries.mk (fun n => if Even n then (1 : ℝ) else 0) = 1 := by
    rw [pow_two, sub_mul, mul_assoc, one_mul]
    ext n
    match n with
    | 0 => simp
    | 1 => simp [coeff_succ_X_mul, coeff_one]
    | n + 2 => simp [coeff_succ_X_mul, coeff_one, Nat.even_add]
  have c : ((1 - X) * (1 - X ^ 2) : PowerSeries ℝ) * PowerSeries.mk (fun n => (#(placila n) : ℝ)) = 1 := by
    rw [show ((1 - X) * (1 - X ^ 2) : PowerSeries ℝ) * PowerSeries.mk (fun n => (#(placila n) : ℝ)) =
      PowerSeries.mk (fun n => (#(placila n) : ℝ)) - X * PowerSeries.mk (fun n => (#(placila n) : ℝ)) -
      X * (X * PowerSeries.mk (fun n => (#(placila n) : ℝ))) + X * (X * (X * PowerSeries.mk (fun n => (#(placila n) : ℝ)))) by ring]
    ext n
    match n with
    | 0 => simp [st_placil]
    | 1 => simp [coeff_succ_X_mul, coeff_one, st_placil]
    | 2 => simp [coeff_succ_X_mul, coeff_one, st_placil]
    | n + 3 =>
      simp only [map_sub, map_add, coeff_succ_X_mul, coeff_mk, coeff_one, st_placil]
      have h : (n + 3) / 2 + n / 2 = (n + 2) / 2 + (n + 1) / 2 := by omega
      have h' : (((n + 3) / 2 : ℕ) : ℝ) + ((n / 2 : ℕ) : ℝ) = (((n + 2) / 2 : ℕ) : ℝ) + (((n + 1) / 2 : ℕ) : ℝ) := by
        exact_mod_cast h
      simp only [Nat.cast_add, Nat.cast_one]
      rw [show (if n + 3 = 0 then (1 : ℝ) else 0) = 0 by simp]
      linear_combination h'
  have c1 := obrat _ _ c
  refine ⟨fun n j hj => ⟨?_, fun x hx => ?_⟩, ?_, c1.symm, ?_⟩
  · simp only [placila, mem_filter, mem_product, mem_range]; omega
  · simp only [placila, mem_filter, mem_product, mem_range] at hx; omega
  · rw [← c1]
    exact obrat _ _ (by linear_combination (1 - X ^ 2) * PowerSeries.mk (fun n => if Even n then (1 : ℝ) else 0) * a + b)
  · rw [← c1]; congr 1; ring

example := kovanci_1.1 5 1 (by norm_num)

open PowerSeries in
/-- Odgovor o kovancih.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#kovanci-6
besedilo: »Odgovor: $B(x) = \frac{1}{(1-x)^2(1+x)}$ in $b_n = \lfloor n/2 \rfloor + 1$; na primer $5$ evrov plačaš na $3$ načine ($5 \times 1$, $2 + 3 \times 1$, $2 \cdot 2 + 1$).« -/
theorem kovanci_6 : PowerSeries.mk (fun n => (#(placila n) : ℝ)) = ((1 - X) ^ 2 * (1 + X))⁻¹ ∧ (∀ n, #(placila n) = n / 2 + 1) ∧
    placila 5 = {(5, 0), (3, 1), (1, 2)} ∧ #(placila 5) = 3 := ⟨kovanci_1.2.2.2, st_placil, by decide, by decide⟩

/-- Pomožno: rekurzija `resi c` kot Mathlibova linearna rekurzija (koeficienti v obratnem vrstnem redu). -/
@[expose] def rek {k : ℕ} (c : Fin k → ℝ) : LinearRecurrence ℝ := ⟨k, fun i => c i.rev⟩

/-- Pomožno: rešitve so iste.
pomozno -/
theorem rek_iff {k : ℕ} (c : Fin k → ℝ) (a : ℕ → ℝ) : (rek c).IsSolution a ↔ resi c a := by
  refine forall_congr' fun n => ?_
  show a (n + k) = ∑ i : Fin k, c i.rev * a (n + i) ↔ _
  rw [← Equiv.sum_comp Fin.revPerm (fun i : Fin k => c i * a (n + (k - 1 - i)))]
  refine iff_of_eq (congrArg _ (sum_congr rfl fun i _ => ?_))
  have : k - 1 - (i.rev : ℕ) = i := by rw [Fin.val_rev]; omega
  simp only [Fin.revPerm_apply, this]

/-- Prostor rešitev homogene linearne rekurzije reda k je vektorski prostor dimenzije k.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dimenzija
besedilo: »**Izrek (prostor rešitev).** Rešitve homogene linearne rekurzije reda $k$ tvorijo vektorski prostor dimenzije $k$.« -/
theorem dimenzija {k : ℕ} (c : Fin k → ℝ) :
    ∃ W : Submodule ℝ (ℕ → ℝ), (∀ a, a ∈ W ↔ resi c a) ∧ Module.rank ℝ W = k ∧ Module.finrank ℝ W = k := by
  have h : Module.rank ℝ (rek c).solSpace = k := (rek c).solSpace_rank
  exact ⟨(rek c).solSpace, fun a => ((rek c).is_sol_iff_mem_solSpace a).symm.trans (rek_iff c a), h,
    Module.finrank_eq_of_rank_eq h⟩

/-- Dokaz izreka o prostoru rešitev: linearnost in bijektivnost preslikave na prvih k členov.
trditev: UNI-ULFMF-DISKRETNA1/rekurzivne-enacbe#dimenzija-dokaz
besedilo: »Če sta $(a_n)$ in $(b_n)$ rešitvi, je zaradi linearnosti tudi $(\lambda a_n + \mu b_n)$ rešitev. Preslikava, ki rešitvi priredi njenih prvih $k$ členov, je linearna. Je surjektivna na $\mathbb{R}^k$, ker vsake začetne vrednosti rekurzija nadaljuje v rešitev, in po izreku o enoličnosti injektivna; torej je izomorfizem in dimenzija je $k$.« -/
theorem dimenzija_dokaz {k : ℕ} (c : Fin k → ℝ) :
    (∀ (a b : ℕ → ℝ) (l m : ℝ), resi c a → resi c b → resi c fun n => l * a n + m * b n) ∧
    (∀ v : Fin k → ℝ, ∃! a : ℕ → ℝ, resi c a ∧ ∀ i : Fin k, a i = v i) ∧
    ∃ W : Submodule ℝ (ℕ → ℝ), (∀ a, a ∈ W ↔ resi c a) ∧
      (∃ F : W ≃ₗ[ℝ] (Fin k → ℝ), ∀ (a : W) (i : Fin k), F a i = (a : ℕ → ℝ) i) ∧ Module.finrank ℝ W = k := by
  have hu : ∀ a b : ℕ → ℝ, resi c a → resi c b → (∀ i < k, a i = b i) → a = b := fun a b ha hb h =>
    enolicnost (fun _ v => ∑ i, c i * v i) a b ha hb h
  refine ⟨fun a b l m ha hb n => ?_, fun v => ?_, (rek c).solSpace,
    fun a => ((rek c).is_sol_iff_mem_solSpace a).symm.trans (rek_iff c a), ⟨(rek c).toInit, fun _ _ => rfl⟩,
    Module.finrank_eq_of_rank_eq (rek c).solSpace_rank⟩
  · simp only [ha n, hb n, mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by ring
  · have h1 : resi c ((rek c).mkSol v) := (rek_iff c _).1 ((rek c).is_sol_mkSol v)
    have h2 : ∀ i : Fin k, (rek c).mkSol v i = v i := (rek c).mkSol_eq_init v
    exact ⟨(rek c).mkSol v, ⟨h1, h2⟩, fun b hb => hu b _ hb.1 h1 fun i hi => (hb.2 ⟨i, hi⟩).trans (h2 ⟨i, hi⟩).symm⟩

example := (dimenzija_dokaz k56).1 _ _ 1 1 resi2 resi2

end Evklid.Lekcije.UNI_ULFMF_DISKRETNA1.RekurzivneEnacbe
