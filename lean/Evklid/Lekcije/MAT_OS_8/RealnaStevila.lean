/-
vir: content/lessons/MAT-OS-8/realna-stevila.md
sha256: a2e8aaf6349e55ee334d44d658129c1f2678832111a126707112c248d694313c
Model: splošen decimalni zapis je z + ∑ cₙ/10ⁿ⁺¹ s celim z in števkami cₙ ∈ {0, …, 9} (`ostanek c 0`); pri x ≥ 0 je z
celi del. `Periodicen c`: od nekega mesta naprej je cₙ₊ₗ = cₙ (končen zapis je tak: same ničle). Zapisi 0,333…,
0,121212… in 1/7 so tudi vrste Σ p/(10ᴸ)ᵏ⁺¹ = p/(10ᴸ − 1).
Ni v Leanu: vprašanja in ponujeni odgovori kviza ter vprašanja v »Premisli«; pri 1/7 in √2 v vprašanju lekcija piše »=«
za zaokrožen zaslon (dokazana je napaka zaokrožitve). Številska premica in povečevalno steklo kot sliki: »natanko ena točka za vsako realno število« in
»iracionalna števila zapolnijo luknje« sta geometrija premice (dokazane so lege kot neenakosti); risba in
simulacija kot sliki; zgodbe (kalkulator, nalepka, ura, pametna ura, fotografije, ikona) kot modeli:
dokazani so računi in da je stranica kvadrata s ploščino S edino pozitivno število a z a² = S, a = √S;
»približno« (≈) je dokazano kot ocena med dvema decimalnima številoma, iz katere sledi zaokrožitev; da
kalkulator kaže deset mest, je opis naprave. Besedilo napačnih odgovorov kviza (dokazano je, da napačne
vrednosti niso pravilne). Naravna števila lekcije so 1, 2, 3, … (v Leanu ℕ vsebuje 0, zato je množica ℕ
lekcije zapisana kot {n : n ≥ 1}); racionalno število je `Set.range (Rat.cast)`, `Irrational x` pomeni
x ∉ ℚ. √ je `Real.sqrt` (za negativne vrednosti v Leanu 0; vsi koreni v lekciji so od pozitivnih števil).
Decimalna števila so točni racionalni zapisi v ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.RealnaStevila

open Real

/-! ## Pomožne trditve -/

/-- Pomožno: če je y > 0 in y² = x, je √x = y.
pomozno – orodje: y > 0, y² = x ⇒ √x = y -/
theorem koren (x y : ℝ) (hy : 0 < y) (h : y ^ 2 = x) : √x = y := by
  rw [← h]; exact Real.sqrt_sq hy.le

/-- Predpostavki `koren` se dasta izpolniti (y = 3, x = 9). -/
example : (0 : ℝ) < 3 ∧ (3 : ℝ) ^ 2 = 9 := by norm_num

/-- Pomožno: če je 0 ≤ a, a² < x < b² in b > 0, je a < √x < b.
pomozno – orodje: a² < x < b² ⇒ a < √x < b -/
theorem med (x a b : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (h1 : a ^ 2 < x) (h2 : x < b ^ 2) : a < √x ∧ √x < b :=
  ⟨(Real.lt_sqrt ha).mpr h1, (Real.sqrt_lt' hb).mpr h2⟩

/-- Predpostavke `med` se dajo izpolniti (x = 2, a = 1, b = 2). -/
example : (0 : ℝ) ≤ 1 ∧ (0 : ℝ) < 2 ∧ (1 : ℝ) ^ 2 < 2 ∧ (2 : ℝ) < 2 ^ 2 := by norm_num

/-- Pomožno: naravno število n med zaporednima kvadratoma k² < n < (k + 1)² ni popolni kvadrat.
pomozno – orodje: število med zaporednima kvadratoma ni popolni kvadrat -/
theorem ni_popolni_kvadrat (n k : ℕ) (h1 : k ^ 2 < n) (h2 : n < (k + 1) ^ 2) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  rcases Nat.lt_or_ge k r with h | h
  · have := Nat.mul_le_mul h h
    nlinarith
  · have := Nat.mul_le_mul h h
    nlinarith

/-- Predpostavki `ni_popolni_kvadrat` se dasta izpolniti (n = 7, k = 2). -/
example : (2 : ℕ) ^ 2 < 7 ∧ 7 < (2 + 1) ^ 2 := by norm_num

/-- Pomožno: periodični decimalni zapis z dobo p dolžine L (0,ppp…) je vrsta Σ p/(10ᴸ)ᵏ⁺¹ in je enak
ulomku p/(10ᴸ − 1).
pomozno – orodje: periodični zapis kot geometrijska vrsta -/
theorem periodicni (p : ℝ) (L : ℕ) (hL : 0 < L) :
    ∑' k : ℕ, p / (10 ^ L) ^ (k + 1) = p / (10 ^ L - 1) := by
  have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) hL.ne'
  have hpos : (0 : ℝ) < 10 ^ L := by positivity
  have hr0 : (0 : ℝ) ≤ 1 / 10 ^ L := by positivity
  have hr1 : (1 : ℝ) / 10 ^ L < 1 := by rw [div_lt_one hpos]; exact h1
  have hf : (fun k : ℕ => p / (10 ^ L) ^ (k + 1)) = fun k => (p / 10 ^ L) * (1 / 10 ^ L) ^ k := by
    funext k
    rw [pow_succ, one_div_pow]
    field_simp
  rw [hf, tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
  have : (10 : ℝ) ^ L - 1 ≠ 0 := by linarith
  field_simp

/-- Predpostavka `periodicni` se da izpolniti (L = 1). -/
example : 0 < 1 := Nat.one_pos

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: kalkulator pokaže √2 ≈ 1,414213562 (1,414213562 < √2 < 1,414213563); kvadrat
prikazanega števila je 1,99999999894…, ne natanko 2.
trditev: MAT-OS-8/realna-stevila#kalkulator
besedilo: »Dobiš $1{,}99999999894\ldots$, ne pa natanko $2$.« -/
theorem kalkulator :
    (1.414213562 : ℝ) < √2 ∧ √2 < 1.414213563 ∧ (1.99999999894 : ℝ) < 1.414213562 ^ 2 ∧
      (1.414213562 : ℝ) ^ 2 < 1.99999999895 ∧ (1.414213562 : ℝ) ^ 2 ≠ 2 := by
  obtain ⟨h1, h2⟩ := med 2 1.414213562 1.414213563 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h1, h2, by norm_num, by norm_num, by norm_num⟩

/-- Zakaj se tega učimo: kvadratna nalepka s ploščino 2 cm² ima stranico √2 cm: √2 je edino pozitivno
število a z a² = 2; √2 je iracionalen.
trditev: MAT-OS-8/realna-stevila#nalepka
besedilo: »Kvadratna nalepka za telefon s ploščino $2\,\text{cm}^2$ ima stranico $\sqrt{2}\,\text{cm}$.« -/
theorem nalepka (a : ℝ) (ha : 0 < a) : (a ^ 2 = 2 ↔ a = √2) ∧ Irrational √2 := by
  refine ⟨⟨fun h => (koren 2 a ha h).symm, fun h => by rw [h]; exact Real.sq_sqrt (by norm_num)⟩,
    irrational_sqrt_two⟩

/-- Predpostavka `nalepka` se da izpolniti (a = 1). -/
example := nalepka (√2) (by positivity)

/-! ## Razlaga 1: racionalna števila -/

/-- Razlaga 1: število je racionalno (x ∈ ℚ) natanko tedaj, ko ga zapišemo kot m/n z m celim in n
naravnim (n ≥ 1).
trditev: MAT-OS-8/realna-stevila#racionalno
besedilo: »Število je **racionalno**, če ga lahko zapišemo kot ulomek $\dfrac{m}{n}$, kjer je $m$ celo število, $n$ pa naravno število.« -/
theorem racionalno_iff (x : ℝ) : (∃ q : ℚ, (q : ℝ) = x) ↔ ∃ m : ℤ, ∃ n : ℕ, 0 < n ∧ x = m / n := by
  constructor
  · rintro ⟨q, rfl⟩
    exact ⟨q.num, q.den, q.pos, Rat.cast_def q⟩
  · rintro ⟨m, n, -, rfl⟩
    exact ⟨m / n, by push_cast; ring⟩

/-- Razlaga 1: 5 = 5/1, −3 = −3/1, 0,75 = 3/4; hitra preizkušnja: −1,5 = −3/2.
trditev: MAT-OS-8/realna-stevila#racionalni-primeri
besedilo: »Sem sodijo naravna števila ($5 = \dfrac{5}{1}$), cela števila ($-3 = \dfrac{-3}{1}$), ulomki, končna decimalna števila ($0{,}75 = \dfrac{3}{4}$)« -/
theorem racionalni_primeri :
    (5 : ℝ) = (5 : ℤ) / (1 : ℕ) ∧ (-3 : ℝ) = (-3 : ℤ) / (1 : ℕ) ∧ (0.75 : ℝ) = (3 : ℤ) / (4 : ℕ) ∧
      (-1.5 : ℝ) = (-3 : ℤ) / (2 : ℕ) := by
  norm_num

/-- Razlaga 1 in Pogoste napake 2: periodično število 0,333… = 3/10 + 3/100 + … = 1/3 je racionalno.
trditev: MAT-OS-8/realna-stevila#nic-cela-tri
besedilo: »Zapis $0{,}333\ldots$ je neskončen, a periodičen, zato je to $\dfrac{1}{3}$.« -/
theorem nic_cela_tri : ∑' k : ℕ, (3 : ℝ) / (10 ^ 1) ^ (k + 1) = 1 / 3 := by
  rw [periodicni 3 1 (by norm_num)]; norm_num

/-! ## Razlaga 2: iracionalna števila -/

/-- Razlaga 2: število je iracionalno natanko tedaj, ko ga ni mogoče zapisati kot ulomek m/n.
trditev: MAT-OS-8/realna-stevila#iracionalno
besedilo: »Število je **iracionalno**, če ga **ni mogoče** zapisati kot ulomek.« -/
theorem iracionalno_iff (x : ℝ) : Irrational x ↔ ¬ ∃ m : ℤ, ∃ n : ℕ, 0 < n ∧ x = m / n := by
  rw [← racionalno_iff]; rfl

/-- Razlaga 2 in Povzetek: √2, √3 in π so iracionalni; √2 = 1,41421356…, √3 = 1,7320508…,
π = 3,14159265…
trditev: MAT-OS-8/realna-stevila#iracionalni-primeri
besedilo: »Primeri: $\sqrt{2} = 1{,}41421356\ldots$, $\sqrt{3} = 1{,}7320508\ldots$, $\pi = 3{,}14159265\ldots$« -/
theorem iracionalni_primeri :
    Irrational √2 ∧ Irrational √3 ∧ Irrational π ∧
      ((1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357) ∧ ((1.7320508 : ℝ) < √3 ∧ √3 < 1.7320509) ∧
      ((3.14159265 : ℝ) < π ∧ π < 3.14159266) := by
  refine ⟨irrational_sqrt_two, irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 3 1 (by norm_num)
    (by norm_num)), irrational_pi, med 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    med 3 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, ?_⟩
  · have := Real.pi_gt_d20; linarith
  · have := Real.pi_lt_d20; linarith

/-- Razlaga 2 (hitra preizkušnja): 0,121212… = 12/100 + 12/10000 + … = 12/99 = 4/33 je periodično in
racionalno, ne iracionalno.
trditev: MAT-OS-8/realna-stevila#nic-cela-dvanajst
besedilo: »(Ne, vzorec $12$ se ponavlja, zato je periodično.)« -/
theorem nic_cela_dvanajst : ∑' k : ℕ, (12 : ℝ) / (10 ^ 2) ^ (k + 1) = 4 / 33 ∧
    ¬ Irrational (∑' k : ℕ, (12 : ℝ) / (10 ^ 2) ^ (k + 1)) := by
  have h : ∑' k : ℕ, (12 : ℝ) / (10 ^ 2) ^ (k + 1) = 4 / 33 := by
    rw [periodicni 12 2 (by norm_num)]; norm_num
  refine ⟨h, ?_⟩
  rw [h]
  exact fun hi => hi ⟨4 / 33, by push_cast; ring⟩

/-- Razlaga 2 (premisli): pri 1/7 se skupina 142857 ponavlja v nedogled (1/7 = 0,142857142857…), zaslon
pa zapis le zaokroži (|1/7 − 0,1428571429| < 10⁻¹⁰); √2 je iracionalen.
trditev: MAT-OS-8/realna-stevila#ena-sedmina
besedilo: »Pri $\dfrac{1}{7}$ se skupina števk $142857$ ponavlja v nedogled; zaslon je zapis le zaokrožil. Pri $\sqrt{2}$ se tudi za zaslonom noben vzorec ne ponavlja.« -/
theorem ena_sedmina :
    ∑' k : ℕ, (142857 : ℝ) / (10 ^ 6) ^ (k + 1) = 1 / 7 ∧ |(1 / 7 : ℝ) - 0.1428571429| < 1 / (2 * 10 ^ 10) ∧
      Irrational √2 := by
  refine ⟨?_, ?_, irrational_sqrt_two⟩
  · rw [periodicni 142857 6 (by norm_num)]; norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Vrednost 0,c₀c₁c₂… decimalnega zapisa s števkami c m, c (m + 1), … za vejico: ∑ c (m + n) / 10ⁿ⁺¹. -/
noncomputable def ostanek (c : ℕ → Fin 10) (m : ℕ) : ℝ := ∑' n : ℕ, ((c (m + n)).val : ℝ) / 10 ^ (n + 1)

/-- Ostanek zapisa leži med 0 in 1, množenje z 10 pa izlušči prvo števko.
pomozno -/
theorem ostanek_dejstva (c : ℕ → Fin 10) (m : ℕ) : 0 ≤ ostanek c m ∧ ostanek c m ≤ 1 ∧
    10 * ostanek c m = (c m).val + ostanek c (m + 1) := by
  have h9 : ∀ n : ℕ, (9 : ℝ) / 10 ^ (n + 1) = 9 / 10 * (1 / 10) ^ n := fun n => by
    rw [pow_succ, one_div_pow]; field_simp
  have s9 : Summable fun n : ℕ => (9 : ℝ) / 10 ^ (n + 1) := by
    simp_rw [h9]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have t9 : ∑' n : ℕ, (9 : ℝ) / 10 ^ (n + 1) = 1 := by
    simp_rw [h9]; rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  have h0 : ∀ n : ℕ, 0 ≤ ((c (m + n)).val : ℝ) / 10 ^ (n + 1) := fun n => by positivity
  have hle : ∀ n : ℕ, ((c (m + n)).val : ℝ) / 10 ^ (n + 1) ≤ 9 / 10 ^ (n + 1) := fun n => by
    gcongr; exact_mod_cast Nat.le_of_lt_succ (c (m + n)).isLt
  have s := Summable.of_nonneg_of_le h0 hle s9
  refine ⟨tsum_nonneg h0, t9 ▸ s.tsum_le_tsum hle s9, ?_⟩
  rw [ostanek, s.tsum_eq_zero_add, mul_add, ostanek, ← tsum_mul_left]
  congr 1
  · simp; ring
  · refine tsum_congr fun n => ?_
    rw [show m + (n + 1) = m + 1 + n by ring, pow_succ]; field_simp

/-- Premik vejice za k mest: 10ᵏ · 0,cₘcₘ₊₁… = celo število + ostanek po k mestih.
pomozno -/
theorem ostanek_premik (c : ℕ → Fin 10) (m k : ℕ) : ∃ A : ℤ, 10 ^ k * ostanek c m = A + ostanek c (m + k) := by
  induction k with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨A, hA⟩ := ih
    refine ⟨10 * A + (c (m + k)).val, ?_⟩
    have := (ostanek_dejstva c (m + k)).2.2
    rw [pow_succ, mul_right_comm, hA, add_mul, mul_comm (ostanek c (m + k)), this]
    push_cast; ring_nf

/-- Decimalni zapis je periodičen (ali končen): od nekega mesta N naprej se števke ponavljajo s periodo L ≥ 1. -/
def Periodicen (c : ℕ → Fin 10) : Prop := ∃ N L : ℕ, 0 < L ∧ ∀ n, N ≤ n → c (n + L) = c n

/-- Število z + 0,c₀c₁c₂… je racionalno natanko tedaj, ko je zapis končen ali periodičen.
pomozno -/
theorem racionalno_iff_periodicno (z : ℤ) (c : ℕ → Fin 10) :
    (∃ q : ℚ, (q : ℝ) = z + ostanek c 0) ↔ Periodicen c := by
  unfold Periodicen
  constructor
  · rintro ⟨q, hq⟩
    have hb : (0 : ℝ) < q.den := by exact_mod_cast q.pos
    have hT0 : (q.den : ℝ) * ostanek c 0 = q.num - q.den * z := by
      have h1 : (q : ℝ) * q.den = q.num := by exact_mod_cast Rat.mul_den_eq_num q
      have : ostanek c 0 = q - z := by linarith
      rw [this]; linarith
    have hf : ∀ k : ℕ, ∃ j : Fin (q.den + 1), (q.den : ℝ) * ostanek c k = j.val := by
      intro k
      obtain ⟨A, hA⟩ := ostanek_premik c 0 k
      rw [zero_add] at hA
      obtain ⟨h0, h1, -⟩ := ostanek_dejstva c k
      have hz : (q.den : ℝ) * ostanek c k = ((10 ^ k * (q.num - q.den * z) - q.den * A : ℤ) : ℝ) := by
        push_cast; rw [← hT0]; linear_combination (-(q.den : ℝ)) * hA
      generalize (10 ^ k * (q.num - q.den * z) - q.den * A : ℤ) = B at hz
      have hB0 : 0 ≤ B := by exact_mod_cast hz ▸ mul_nonneg hb.le h0
      have hB1 : B ≤ q.den := by exact_mod_cast hz ▸ mul_le_of_le_one_right hb.le h1
      exact ⟨⟨B.toNat, by omega⟩, by rw [hz]; exact_mod_cast (Int.toNat_of_nonneg hB0).symm⟩
    choose f hf using hf
    obtain ⟨N, M, hNM, he⟩ := Finite.exists_ne_map_eq_of_infinite f
    wlog hlt : N < M generalizing N M
    · exact this M N hNM.symm he.symm (by omega)
    obtain ⟨L, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    have hT : ostanek c N = ostanek c (N + (L + 1)) := by
      have : (q.den : ℝ) * ostanek c N = q.den * ostanek c (N + (L + 1)) := by
        rw [hf, he, ← hf]; rfl
      exact mul_left_cancel₀ hb.ne' this
    by_cases hk : ∃ k, ostanek c k = 0 ∨ ostanek c k = 1
    · obtain ⟨k, hk⟩ := hk
      have hs : ∀ j, (ostanek c (k + j) = 0 → (c (k + j)).val = 0 ∧ ostanek c (k + j + 1) = 0) ∧
          (ostanek c (k + j) = 1 → (c (k + j)).val = 9 ∧ ostanek c (k + j + 1) = 1) := by
        intro j
        obtain ⟨-, -, h⟩ := ostanek_dejstva c (k + j)
        obtain ⟨h0, h1, -⟩ := ostanek_dejstva c (k + j + 1)
        have hc := Nat.cast_nonneg (α := ℝ) (c (k + j)).val
        have hc9 : ((c (k + j)).val : ℝ) ≤ 9 := by exact_mod_cast Nat.le_of_lt_succ (c (k + j)).isLt
        refine ⟨fun e => ⟨?_, by linarith⟩, fun e => ⟨?_, by linarith⟩⟩
        · have : ((c (k + j)).val : ℝ) = 0 := by linarith
          exact_mod_cast this
        · have : ((c (k + j)).val : ℝ) = 9 := by linarith
          exact_mod_cast this
      refine ⟨k, 1, one_pos, fun n hn => ?_⟩
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
      rcases hk with hk | hk
      · have hj : ∀ j, ostanek c (k + j) = 0 := fun j => by
          induction j with
          | zero => exact hk
          | succ j ih => exact ((hs j).1 ih).2
        exact Fin.ext (((hs (j + 1)).1 (hj _)).1.trans ((hs j).1 (hj j)).1.symm)
      · have hj : ∀ j, ostanek c (k + j) = 1 := fun j => by
          induction j with
          | zero => exact hk
          | succ j ih => exact ((hs j).2 ih).2
        exact Fin.ext (((hs (j + 1)).2 (hj _)).1.trans ((hs j).2 (hj j)).1.symm)
    · push Not at hk
      have hkor : ∀ i j, ostanek c i = ostanek c j → c i = c j ∧ ostanek c (i + 1) = ostanek c (j + 1) := by
        intro i j e
        obtain ⟨-, -, hi⟩ := ostanek_dejstva c i
        obtain ⟨-, -, hj⟩ := ostanek_dejstva c j
        obtain ⟨a0, a1, -⟩ := ostanek_dejstva c (i + 1)
        obtain ⟨b0, b1, -⟩ := ostanek_dejstva c (j + 1)
        have a0' := lt_of_le_of_ne a0 (hk (i + 1)).1.symm
        have b0' := lt_of_le_of_ne b0 (hk (j + 1)).1.symm
        have a1' := lt_of_le_of_ne a1 (hk (i + 1)).2
        have b1' := lt_of_le_of_ne b1 (hk (j + 1)).2
        have h1 : ((c i).val : ℝ) < (c j).val + 1 := by linarith
        have h2 : ((c j).val : ℝ) < (c i).val + 1 := by linarith
        have h1' : (c i).val < (c j).val + 1 := by exact_mod_cast h1
        have h2' : (c j).val < (c i).val + 1 := by exact_mod_cast h2
        have hc : (c i).val = (c j).val := by omega
        refine ⟨Fin.ext hc, ?_⟩
        rw [hc] at hi; linarith
      refine ⟨N, L + 1, Nat.succ_pos L, fun n hn => ?_⟩
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
      have hj : ∀ j, ostanek c (N + j) = ostanek c (N + j + (L + 1)) := fun j => by
        induction j with
        | zero => exact hT
        | succ j ih =>
          have := (hkor _ _ ih).2
          rw [show N + (j + 1) + (L + 1) = N + j + (L + 1) + 1 by ring]; exact this
      exact (hkor _ _ (hj j)).1.symm
  · rintro ⟨N, L, hL, h⟩
    have hT : ostanek c (N + L) = ostanek c N := tsum_congr fun n => by
      rw [show N + L + n = N + n + L by ring, h _ (Nat.le_add_right N n)]
    obtain ⟨A, hA⟩ := ostanek_premik c 0 N
    obtain ⟨B, hB⟩ := ostanek_premik c N L
    rw [zero_add] at hA
    rw [hT] at hB
    have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) hL.ne'
    refine ⟨z + (A + B / (10 ^ L - 1)) / 10 ^ N, ?_⟩
    have hN : ostanek c N = B / (10 ^ L - 1) := by
      rw [eq_div_iff (by linarith)]; linarith
    push_cast
    rw [← hN, ← hA]; field_simp

/-- Povzetek: racionalno število je ulomek m/n (n ≥ 1); vsako realno število ima decimalni zapis z + 0,c₀c₁c₂…, in število je
racionalno natanko tedaj, ko je njegov zapis končen ali periodičen.
trditev: MAT-OS-8/realna-stevila#racionalno-zapis
besedilo: »Racionalno število ($\mathbb{Q}$) lahko zapišemo kot ulomek; njegov decimalni zapis je končen ali periodičen.« -/
theorem racionalno_zapis :
    (∀ x : ℝ, (∃ q : ℚ, (q : ℝ) = x) ↔ ∃ m : ℤ, ∃ n : ℕ, 0 < n ∧ x = m / n) ∧
      (∀ x : ℝ, ∃ c : ℕ → Fin 10, x = ⌊x⌋ + ostanek c 0) ∧
      ∀ (z : ℤ) (c : ℕ → Fin 10), (∃ q : ℚ, (q : ℝ) = z + ostanek c 0) ↔ Periodicen c := by
  refine ⟨racionalno_iff, fun x => ⟨Real.digits (Int.fract x) 10, ?_⟩, racionalno_iff_periodicno⟩
  have h := Real.ofDigits_digits (b := 10) (x := Int.fract x) (by norm_num) ⟨Int.fract_nonneg x, Int.fract_lt_one x⟩
  have e : ostanek (Real.digits (Int.fract x) 10) 0 = Real.ofDigits (Real.digits (Int.fract x) 10) :=
    tsum_congr fun n => by rw [Real.ofDigitsTerm, zero_add, div_eq_mul_inv]; push_cast; rfl
  rw [e, h]; exact (Int.floor_add_fract x).symm

/-- Razlaga 2: število je iracionalno natanko tedaj, ko njegov decimalni zapis ni periodičen (in torej ni končen: od nobenega
mesta naprej niso vse števke enake 0).
trditev: MAT-OS-8/realna-stevila#iracionalno-zapis
besedilo: »Njegov decimalni zapis je neskončen in **neperiodičen**: noben vzorec števk se ne ponavlja v nedogled.« -/
theorem iracionalno_zapis (z : ℤ) (c : ℕ → Fin 10) :
    (Irrational (z + ostanek c 0) ↔ ¬ Periodicen c) ∧
      ¬ (Irrational (z + ostanek c 0) ∧ ∃ N, ∀ n, N ≤ n → c n = 0) := by
  have h : Irrational (z + ostanek c 0) ↔ ¬ Periodicen c := by rw [← racionalno_iff_periodicno z c]; rfl
  refine ⟨h, fun ⟨hi, N, hN⟩ => h.1 hi ⟨N, 1, one_pos, fun n hn => ?_⟩⟩
  rw [hN n hn, hN (n + 1) (by omega)]

/-- Zgled za `iracionalno_zapis`: decimalni zapis √2 obstaja in ni periodičen. -/
example : ∃ (z : ℤ) (c : ℕ → Fin 10), √2 = z + ostanek c 0 ∧ ¬ Periodicen c := by
  obtain ⟨c, hc⟩ := racionalno_zapis.2.1 √2
  exact ⟨_, c, hc, (iracionalno_zapis (⌊√2⌋) c).1.1 (hc ▸ irrational_sqrt_two)⟩

/-- Povzetek: iracionalnega števila ni mogoče zapisati kot ulomek, njegov zapis ni ne končen ne periodičen; √2, √3 in π so
iracionalna.
trditev: MAT-OS-8/realna-stevila#iracionalno-povzetek
besedilo: »Iracionalnega števila ne moremo zapisati kot ulomek; zapis je neskončen in neperiodičen. Primeri: $\sqrt{2}$, $\sqrt{3}$, $\pi$.« -/
theorem iracionalno_povzetek :
    (∀ x : ℝ, Irrational x ↔ ¬ ∃ m : ℤ, ∃ n : ℕ, 0 < n ∧ x = m / n) ∧
      (∀ (z : ℤ) (c : ℕ → Fin 10), Irrational (z + ostanek c 0) ↔ ¬ Periodicen c) ∧
      Irrational √2 ∧ Irrational √3 ∧ Irrational π :=
  ⟨iracionalno_iff, fun z c => (iracionalno_zapis z c).1, iracionalni_primeri.1, iracionalni_primeri.2.1,
    iracionalni_primeri.2.2.1⟩

/-- Hitra preizkušnja: −1,5 = −3/2 je racionalno.
trditev: MAT-OS-8/realna-stevila#minus-ena-pet
besedilo: »(Da, $-1{,}5 = \dfrac{-3}{2}$.)« -/
theorem minus_ena_pet : (-1.5 : ℝ) = ((-3 : ℤ) : ℝ) / ((2 : ℕ) : ℝ) ∧ ¬ Irrational (-1.5) :=
  ⟨by norm_num, fun h => h ⟨-3 / 2, by norm_num⟩⟩

/-! ## Razlaga 3: kdaj je koren iracionalen -/

/-- Razlaga 3 in Povzetek: za naravni n je √n naravno število, če je n popolni kvadrat, sicer je √n
iracionalno; Primer 1 (formula): √n je racionalen natanko tedaj, ko je n popolni kvadrat.
trditev: MAT-OS-8/realna-stevila#koren-naravnega
besedilo: »$\sqrt{n}$ za naravni $n$ je naravno število, če je $n$ popolni kvadrat, sicer je iracionalno.« -/
theorem koren_naravnega (n : ℕ) :
    (IsSquare n → ∃ k : ℕ, √(n : ℝ) = k) ∧ (¬ IsSquare n → Irrational √(n : ℝ)) ∧
      (¬ Irrational √(n : ℝ) ↔ IsSquare n) := by
  refine ⟨?_, irrational_sqrt_natCast_iff.mpr, by rw [irrational_sqrt_natCast_iff, not_not]⟩
  rintro ⟨k, rfl⟩
  exact ⟨k, by push_cast; exact Real.sqrt_mul_self (Nat.cast_nonneg k)⟩
/-- Predpostavke trditve `koren_naravnega` se dajo izpolniti. -/
example : (∃ k : ℕ, √((9 : ℕ) : ℝ) = k) ∧ Irrational √((7 : ℕ) : ℝ) :=
  ⟨(koren_naravnega 9).1 ⟨3, rfl⟩, (koren_naravnega 7).2.1 (ni_popolni_kvadrat 7 2 (by norm_num) (by norm_num))⟩

/-- Razlaga 3: popolni kvadrati 1, 4, 9, 16, 25 so 1², 2², 3², 4², 5²; √16 = 4; hitra preizkušnja:
√36 = 6 ni iracionalno.
trditev: MAT-OS-8/realna-stevila#popolni-kvadrati
besedilo: »Če je $n$ popolni kvadrat ($1$, $4$, $9$, $16$, $25$, …), je $\sqrt{n}$ naravno število, na primer $\sqrt{16} = 4$.« -/
theorem popolni_kvadrati :
    ((1 : ℕ) = 1 ^ 2 ∧ (4 : ℕ) = 2 ^ 2 ∧ (9 : ℕ) = 3 ^ 2 ∧ (16 : ℕ) = 4 ^ 2 ∧ (25 : ℕ) = 5 ^ 2) ∧
      √(16 : ℝ) = 4 ∧ √(36 : ℝ) = 6 ∧ ¬ Irrational √(36 : ℝ) := by
  have h36 : √(36 : ℝ) = 6 := koren 36 6 (by norm_num) (by norm_num)
  refine ⟨by norm_num, koren 16 4 (by norm_num) (by norm_num), h36, ?_⟩
  rw [h36]; exact fun hi => hi ⟨6, by norm_num⟩

/-- Hitra preizkušnja: √36 = 6 (6² = 36), zato √36 ni iracionalno.
trditev: MAT-OS-8/realna-stevila#koren36
besedilo: »(Ne, $\sqrt{36} = 6$.)« -/
theorem koren36 : ¬ Irrational √(36 : ℝ) ∧ √(36 : ℝ) = 6 ∧ (6 : ℝ) ^ 2 = 36 :=
  ⟨popolni_kvadrati.2.2.2, popolni_kvadrati.2.2.1, by norm_num⟩

/-- Razlaga 3: √2, √7 in √10 so iracionalni (2, 7, 10 niso popolni kvadrati).
trditev: MAT-OS-8/realna-stevila#iracionalni-koreni
besedilo: »Če $n$ ni popolni kvadrat, je $\sqrt{n}$ iracionalno, na primer $\sqrt{2}$, $\sqrt{7}$, $\sqrt{10}$.« -/
theorem iracionalni_koreni : Irrational √(2 : ℝ) ∧ Irrational √(7 : ℝ) ∧ Irrational √(10 : ℝ) :=
  ⟨irrational_sqrt_two,
    irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 7 2 (by norm_num) (by norm_num)),
    irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 10 3 (by norm_num) (by norm_num))⟩

/-! ## Razlaga 4: realna števila -/

/-- Razlaga 4 in Povzetek: ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ (vsaka množica je strogo vsebovana v naslednji; primeri, ki
jih ni v manjši: −3, 2/3, √2); iracionalna števila so v ℝ, niso pa v ℚ. Hitra preizkušnja: vsako celo
število je realno.
trditev: MAT-OS-8/realna-stevila#n-z-q-r
besedilo: »Racionalna in iracionalna števila skupaj so realna števila: $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R}$.« -/
theorem N_Z_Q_R :
    {x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) = x} ⊂ Set.range (Int.cast : ℤ → ℝ) ∧
      Set.range (Int.cast : ℤ → ℝ) ⊂ Set.range (Rat.cast : ℚ → ℝ) ∧
      Set.range (Rat.cast : ℚ → ℝ) ⊂ (Set.univ : Set ℝ) ∧
      (∀ x : ℝ, Irrational x ↔ x ∉ Set.range (Rat.cast : ℚ → ℝ)) := by
  have h1 : {x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) = x} ⊆ Set.range (Int.cast : ℤ → ℝ) := by
    rintro x ⟨n, -, rfl⟩; exact ⟨n, by simp⟩
  have h2 : Set.range (Int.cast : ℤ → ℝ) ⊆ Set.range (Rat.cast : ℚ → ℝ) := by
    rintro x ⟨z, rfl⟩; exact ⟨z, by simp⟩
  refine ⟨(Set.ssubset_iff_of_subset h1).mpr ⟨-3, ⟨-3, by simp⟩, ?_⟩,
    (Set.ssubset_iff_of_subset h2).mpr ⟨2 / 3, ⟨2 / 3, by push_cast; ring⟩, ?_⟩,
    (Set.ssubset_iff_of_subset (Set.subset_univ _)).mpr ⟨√2, trivial, irrational_sqrt_two⟩,
    fun x => Iff.rfl⟩
  · rintro ⟨n, -, hn⟩
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  · rintro ⟨z, hz⟩
    have a : (0 : ℝ) < z := by rw [hz]; norm_num
    have b : (z : ℝ) < 1 := by rw [hz]; norm_num
    have a' : (0 : ℤ) < z := by exact_mod_cast a
    have b' : z < (1 : ℤ) := by exact_mod_cast b
    omega

/-- Razlaga 4, tabela: 1, 7 in √9 = 3 so naravna (n ≥ 1); −3, 0, 7 cela; 2/3, −1,5 in 0,333… = 1/3
racionalna (0,333… kot vrsta je `nic_cela_tri`); √2, π in −√5 so realna, a iracionalna.
trditev: MAT-OS-8/realna-stevila#tabela-mnozic
besedilo: »| naravna | $\mathbb{N}$ | $1$, $7$, $\sqrt{9}$ | | cela | $\mathbb{Z}$ | $-3$, $0$, $7$ | | racionalna | $\mathbb{Q}$ | $\dfrac{2}{3}$; $-1{,}5$; $0{,}333\ldots$ | | realna | $\mathbb{R}$ | vsa zgoraj ter $\sqrt{2}$, $\pi$, $-\sqrt{5}$ |« -/
theorem tabela :
    ((1 : ℝ) = ((1 : ℕ) : ℝ) ∧ (7 : ℝ) = ((7 : ℕ) : ℝ) ∧ √(9 : ℝ) = ((3 : ℕ) : ℝ) ∧ 1 ≤ 1 ∧ 1 ≤ 7 ∧ 1 ≤ 3) ∧
      ((-3 : ℝ) = ((-3 : ℤ) : ℝ) ∧ (0 : ℝ) = ((0 : ℤ) : ℝ) ∧ (7 : ℝ) = ((7 : ℤ) : ℝ)) ∧
      √(9 : ℝ) = 3 ∧ (2 / 3 : ℝ) = (2 : ℤ) / (3 : ℕ) ∧ (-1.5 : ℝ) = (-3 : ℤ) / (2 : ℕ) ∧
      (1 / 3 : ℝ) = (1 : ℤ) / (3 : ℕ) ∧
      Irrational √2 ∧ Irrational π ∧ Irrational (-√5) := by
  have h9 := koren 9 3 (by norm_num) (by norm_num)
  refine ⟨⟨by norm_num, by norm_num, by rw [h9]; norm_num, by norm_num, by norm_num, by norm_num⟩,
    by norm_num, h9, by norm_num, by norm_num, by norm_num, irrational_sqrt_two, irrational_pi, ?_⟩
  exact (irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 5 2 (by norm_num) (by norm_num))).neg

/-! ## Razlaga 5: številska premica -/

/-- Razlaga 5: 1² = 1 < 2 < 4 = 2², zato je 1 < √2 < 2 (tudi Na sliki, brez povečave).
trditev: MAT-OS-8/realna-stevila#koren2-med-1-2
besedilo: »ker je $1^2 = 1 < 2 < 4 = 2^2$, je $1 < \sqrt{2} < 2$.« -/
theorem koren2_med_1_2 : (1 : ℝ) ^ 2 = 1 ∧ (2 : ℝ) ^ 2 = 4 ∧ (1 : ℝ) < √2 ∧ √2 < 2 := by
  obtain ⟨h1, h2⟩ := med 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by norm_num, by norm_num, h1, h2⟩

/-- Razlaga 5 (premisli) in Pogoste napake 4: 4 < 5 < 9, zato 2 < √5 < 3, √5 ≈ 2,24
(2,235 < √5 < 2,245); −√5 ≈ −2,24 leži levo od −2, med −3 in −2, in ne med 2 in 3.
trditev: MAT-OS-8/realna-stevila#minus-koren5
besedilo: »Levo. Ker je $4 < 5 < 9$, je $\sqrt{5}$ med $2$ in $3$, približno $2{,}24$. Nasprotno število $-\sqrt{5} \approx -2{,}24$ leži zrcalno čez $0$, torej levo od $-2$.« -/
theorem minus_koren5 :
    ((2 : ℝ) < √5 ∧ √5 < 3) ∧ ((2.235 : ℝ) < √5 ∧ √5 < 2.245) ∧ -√5 < -2 ∧ (-3 : ℝ) < -√5 ∧
      ¬ ((2 : ℝ) < -√5) := by
  obtain ⟨a, b⟩ := med 5 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := med 5 2.235 2.245 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨⟨a, b⟩, ⟨c, d⟩, by linarith, by linarith, by linarith⟩

/-! ## Razlaga 6: približki -/

/-- Razlaga 6, tabela: 1,4² = 1,96 < 2, 1,5² = 2,25 > 2, 1,41² = 1,9881 < 2, 1,42² = 2,0164 > 2; torej
1,41 < √2 < 1,42 (in √2 ≈ 1,41: 1,405 < √2 < 1,415, zato se zaokroži na 1,41; ne √2 = 1,41).
trditev: MAT-OS-8/realna-stevila#priblizki-koren2
besedilo: »| $1{,}4$ | $1{,}96$ | premalo | | $1{,}5$ | $2{,}25$ | preveč | | $1{,}41$ | $1{,}9881$ | premalo | | $1{,}42$ | $2{,}0164$ | preveč | Torej $1{,}41 < \sqrt{2} < 1{,}42$.« -/
theorem priblizki_koren2 :
    (1.4 : ℝ) ^ 2 = 1.96 ∧ (1.5 : ℝ) ^ 2 = 2.25 ∧ (1.41 : ℝ) ^ 2 = 1.9881 ∧ (1.42 : ℝ) ^ 2 = 2.0164 ∧
      (((1.41 : ℝ) < √2 ∧ √2 < 1.42) ∧ ((1.405 : ℝ) < √2 ∧ √2 < 1.415)) ∧ √2 ≠ 1.41 := by
  obtain ⟨a, b⟩ := med 2 1.41 1.42 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := med 2 1.405 1.415 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, ⟨⟨a, b⟩, ⟨c, d⟩⟩, by linarith⟩

/-- Hitra preizkušnja: √2 = 1,41 ne velja; √2 ≈ 1,41, ker je 1,405 < √2 < 1,415.
trditev: MAT-OS-8/realna-stevila#preizkus-priblizek
besedilo: »(Ne, pravilno je $\sqrt{2} \approx 1{,}41$.)« -/
theorem preizkus_priblizek : √2 ≠ 1.41 ∧ |√2 - 1.41| < 0.005 := by
  obtain ⟨⟨-, a, b⟩, h⟩ := priblizki_koren2.2.2.2.2
  exact ⟨h, by rw [abs_lt]; constructor <;> linarith⟩

/-- Razlaga 6 in Na sliki: postopek se nikoli ne konča s kvadratom natanko 2: noben končni decimalni
približek m/10ⁿ ni √2 (točka √2 nikoli ne pade natanko na oznako).
trditev: MAT-OS-8/realna-stevila#nikoli-natanko
besedilo: »Postopek lahko nadaljuješ, a se nikoli ne konča s kvadratom natanko $2$.« -/
theorem nikoli_natanko (m : ℤ) (n : ℕ) : √2 ≠ (m : ℝ) / 10 ^ n ∧ ((m : ℝ) / 10 ^ n) ^ 2 ≠ 2 := by
  have hq : ¬ Irrational ((m : ℝ) / 10 ^ n) := fun hi => hi ⟨m / 10 ^ n, by push_cast; ring⟩
  refine ⟨fun h => hq (h ▸ irrational_sqrt_two), fun h => ?_⟩
  have hx : 0 ≤ (m : ℝ) / 10 ^ n ∨ (m : ℝ) / 10 ^ n < 0 := le_or_gt 0 _
  rcases hx with hx | hx
  · have : √2 = (m : ℝ) / 10 ^ n := by rw [← h]; exact Real.sqrt_sq hx
    exact hq (this ▸ irrational_sqrt_two)
  · have : √2 = -((m : ℝ) / 10 ^ n) := by rw [← h, ← neg_sq]; exact Real.sqrt_sq (by linarith)
    have h3 : Irrational (-((m : ℝ) / 10 ^ n)) := this ▸ irrational_sqrt_two
    exact hq h3.of_neg

/-! ## Primer 1: razvrščanje števil -/

/-- Primer 1, koraki 1–3 in 6: 7 = 7/1, −3 = −3/1, 0,5 = 1/2 so racionalni; √9 = 3 (3² = 9);
√(16/25) = 4/5 ((4/5)² = 16/25).
trditev: MAT-OS-8/realna-stevila#primer1-racionalni
besedilo: »$7 = \dfrac{7}{1}$ in $-3 = \dfrac{-3}{1}$ sta racionalni, ker sta celi števili. 2. $0{,}5 = \dfrac{1}{2}$ je racionalno, ker je končno decimalno število. 3. $\sqrt{9} = 3$, ker je $3^2 = 9$.« -/
theorem primer1_racionalni :
    (7 : ℝ) = (7 : ℤ) / (1 : ℕ) ∧ (-3 : ℝ) = (-3 : ℤ) / (1 : ℕ) ∧ (0.5 : ℝ) = (1 : ℤ) / (2 : ℕ) ∧
      (3 : ℝ) ^ 2 = 9 ∧ √(9 : ℝ) = 3 ∧ (4 / 5 : ℝ) ^ 2 = 16 / 25 ∧ √(16 / 25 : ℝ) = 4 / 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, koren 9 3 (by norm_num) (by norm_num),
    by norm_num, koren _ _ (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 1: vsako celo število m = m/1 je racionalno, zato tudi 7 = 7/1 in −3 = −3/1.
trditev: MAT-OS-8/realna-stevila#primer1-korak1
besedilo: »$7 = \dfrac{7}{1}$ in $-3 = \dfrac{-3}{1}$ sta racionalni, ker sta celi števili.« -/
theorem primer1_korak1 : (7 : ℝ) = ((7 : ℤ) : ℝ) / ((1 : ℕ) : ℝ) ∧ (-3 : ℝ) = ((-3 : ℤ) : ℝ) / ((1 : ℕ) : ℝ) ∧
    ∀ m : ℤ, ¬ Irrational (m : ℝ) := ⟨by norm_num, by norm_num, fun m => Int.not_irrational m⟩

/-- Primer 1, korak 2: 0,5 = 1/2; vsako končno decimalno število m/10ᵏ je racionalno.
trditev: MAT-OS-8/realna-stevila#primer1-korak2
besedilo: »$0{,}5 = \dfrac{1}{2}$ je racionalno, ker je končno decimalno število.« -/
theorem primer1_korak2 : (0.5 : ℝ) = 1 / 2 ∧ ¬ Irrational (0.5) ∧ ∀ (m : ℤ) (k : ℕ), ¬ Irrational ((m : ℝ) / 10 ^ k) :=
  ⟨by norm_num, fun h => h ⟨1 / 2, by norm_num⟩, fun m k h => h ⟨m / 10 ^ k, by push_cast; rfl⟩⟩

/-- Primer 1, korak 3: 3² = 9, zato √9 = 3; koren je torej lahko racionalno število.
trditev: MAT-OS-8/realna-stevila#primer1-korak3
besedilo: »$\sqrt{9} = 3$, ker je $3^2 = 9$. Koren torej še ne pomeni iracionalnega števila.« -/
theorem primer1_korak3 : (3 : ℝ) ^ 2 = 9 ∧ √(9 : ℝ) = 3 ∧ ¬ Irrational √(9 : ℝ) := by
  have h : √(9 : ℝ) = 3 := koren 9 3 (by norm_num) (by norm_num)
  exact ⟨by norm_num, h, by rw [h]; exact fun hi => hi ⟨3, by norm_num⟩⟩

/-- Primer 1, korak 6: (4/5)² = 16/25, zato √(16/25) = 4/5, kar je ulomek in racionalno število.
trditev: MAT-OS-8/realna-stevila#primer1-korak6
besedilo: »$\sqrt{\dfrac{16}{25}} = \dfrac{4}{5}$, ker je $\left(\dfrac{4}{5}\right)^2 = \dfrac{16}{25}$. To je ulomek, torej racionalno število.« -/
theorem primer1_korak6 : (4 / 5 : ℝ) ^ 2 = 16 / 25 ∧ √(16 / 25 : ℝ) = 4 / 5 ∧ ¬ Irrational √(16 / 25 : ℝ) := by
  have h : √(16 / 25 : ℝ) = 4 / 5 := koren _ _ (by norm_num) (by norm_num)
  exact ⟨by norm_num, h, by rw [h]; exact fun hi => hi ⟨4 / 5, by norm_num⟩⟩

/-- Primer 1, korak 4: 2² = 4 < 7 < 9 = 3², 7 ni popolni kvadrat, √7 je iracionalen.
trditev: MAT-OS-8/realna-stevila#primer1-koren7
besedilo: »$\sqrt{7}$ je iracionalno, ker $7$ ni popolni kvadrat: $2^2 = 4$ in $3^2 = 9$.« -/
theorem primer1_koren7 : (2 : ℕ) ^ 2 = 4 ∧ (3 : ℕ) ^ 2 = 9 ∧ ¬ IsSquare 7 ∧ Irrational √(7 : ℝ) :=
  ⟨by norm_num, by norm_num, ni_popolni_kvadrat 7 2 (by norm_num) (by norm_num), iracionalni_koreni.2.1⟩

/-- Primer 1, odgovor: od 7, −3, 0,5, √9, √7, π, √(16/25) sta iracionalni natanko √7 in π, vsa druga so
racionalna (vsa so realna).
trditev: MAT-OS-8/realna-stevila#primer1-odgovor
besedilo: »Odgovor: iracionalni sta le $\sqrt{7}$ in $\pi$, vsa druga števila so racionalna.« -/
theorem primer1_odgovor :
    ¬ Irrational 7 ∧ ¬ Irrational (-3) ∧ ¬ Irrational 0.5 ∧ ¬ Irrational √(9 : ℝ) ∧ Irrational √(7 : ℝ) ∧
      Irrational π ∧ ¬ Irrational √(16 / 25 : ℝ) := by
  rw [koren 9 3 (by norm_num) (by norm_num), koren (16 / 25) (4 / 5) (by norm_num) (by norm_num)]
  refine ⟨fun h => h ⟨7, by norm_num⟩, fun h => h ⟨-3, by norm_num⟩, fun h => h ⟨1 / 2, by norm_num⟩,
    fun h => h ⟨3, by norm_num⟩, iracionalni_koreni.2.1, irrational_pi, fun h => h ⟨4 / 5, by norm_num⟩⟩

/-! ## Primer 2: položaj na številski premici -/

/-- Primer 2, formula: če je k celo število in k² < x < (k + 1)², je k < √x < k + 1.
trditev: MAT-OS-8/realna-stevila#med-kvadratoma
besedilo: »Če je $k^2 < x < (k + 1)^2$, je $k < \sqrt{x} < k + 1$.« -/
theorem med_kvadratoma (k : ℤ) (x : ℝ) (h1 : (k : ℝ) ^ 2 < x) (h2 : x < ((k : ℝ) + 1) ^ 2) :
    (k : ℝ) < √x ∧ √x < k + 1 := by
  have hk : (0 : ℤ) ≤ k := by
    by_contra hneg
    have : (k : ℝ) ≤ -1 := by exact_mod_cast (by omega : k ≤ -1)
    nlinarith
  have hk' : (0 : ℝ) ≤ k := by exact_mod_cast hk
  exact med x k (k + 1) hk' (by linarith) h1 h2

/-- Predpostavki `med_kvadratoma` se dasta izpolniti (k = 7, x = 50). -/
example := med_kvadratoma 7 50 (by norm_num) (by norm_num)

/-- Primer 2, koraka 1–2: 7² = 49 < 50 < 64 = 8², zato 7 < √50 < 8; 7,07² = 49,9849, 7,08² = 50,1264, zato
7,07 < √50 < 7,08 in √50 ≈ 7,07 (7,065 < √50 < 7,075); √50 je bližje 7 kot 8.
trditev: MAT-OS-8/realna-stevila#primer2-koren50
besedilo: »Za $\sqrt{50}$: $7^2 = 49$ in $8^2 = 64$, torej $49 < 50 < 64$ in zato $7 < \sqrt{50} < 8$. 2. Število $50$ je zelo blizu $49$, zato je $\sqrt{50}$ blizu $7$. Preverimo: $7{,}07^2 = 49{,}9849$ in $7{,}08^2 = 50{,}1264$, torej $\sqrt{50} \approx 7{,}07$.« -/
theorem primer2_koren50 :
    (7 : ℝ) ^ 2 = 49 ∧ (8 : ℝ) ^ 2 = 64 ∧ ((7 : ℝ) < √50 ∧ √50 < 8) ∧ (7.07 : ℝ) ^ 2 = 49.9849 ∧
      (7.08 : ℝ) ^ 2 = 50.1264 ∧ ((7.07 : ℝ) < √50 ∧ √50 < 7.08) ∧ ((7.065 : ℝ) < √50 ∧ √50 < 7.075) ∧
      |√50 - 7| < |√50 - 8| := by
  obtain ⟨a, b⟩ := med_kvadratoma 7 50 (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := med 50 7.07 7.08 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨e, f⟩ := med 50 7.065 7.075 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  push_cast at a b
  refine ⟨by norm_num, by norm_num, ⟨a, by linarith⟩, by norm_num, by norm_num, ⟨c, d⟩, ⟨e, f⟩, ?_⟩
  rw [abs_of_pos (by linarith), abs_of_neg (by linarith)]
  linarith

/-- Primer 2, koraki 3–5: 4² = 16 < 20 < 25 = 5², zato 4 < √20 < 5; 4,47² = 19,9809, 4,48² = 20,0704,
√20 ≈ 4,47 (4,465 < √20 < 4,475); −5 < −√20 < −4, približno −4,47, bližje −4 kot −5.
trditev: MAT-OS-8/realna-stevila#primer2-koren20
besedilo: »Za $\sqrt{20}$: $4^2 = 16$ in $5^2 = 25$, torej $4 < \sqrt{20} < 5$. Ker je $4{,}47^2 = 19{,}9809$ in $4{,}48^2 = 20{,}0704$, je $\sqrt{20} \approx 4{,}47$. 4. Nasprotno število leži zrcalno čez $0$: $-5 < -\sqrt{20} < -4$, približno pri $-4{,}47$.« -/
theorem primer2_koren20 :
    ((4 : ℝ) < √20 ∧ √20 < 5) ∧ (4.47 : ℝ) ^ 2 = 19.9809 ∧ (4.48 : ℝ) ^ 2 = 20.0704 ∧
      ((4.47 : ℝ) < √20 ∧ √20 < 4.48) ∧ ((4.465 : ℝ) < √20 ∧ √20 < 4.475) ∧
      ((-5 : ℝ) < -√20 ∧ -√20 < -4) ∧ |-√20 - (-4)| < |-√20 - (-5)| := by
  obtain ⟨a, b⟩ := med_kvadratoma 4 20 (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := med 20 4.47 4.48 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨e, f⟩ := med 20 4.465 4.475 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  push_cast at a b
  refine ⟨⟨a, by linarith⟩, by norm_num, by norm_num, ⟨c, d⟩, ⟨e, f⟩, ⟨by linarith, by linarith⟩, ?_⟩
  rw [abs_of_neg (by linarith), abs_of_pos (by linarith)]
  linarith

/-- Primer 2, korak 1: 7² = 49 < 50 < 64 = 8², zato 7 < √50 < 8.
trditev: MAT-OS-8/realna-stevila#primer2-korak1
besedilo: »Za $\sqrt{50}$: $7^2 = 49$ in $8^2 = 64$, torej $49 < 50 < 64$ in zato $7 < \sqrt{50} < 8$.« -/
theorem primer2_korak1 : (7 : ℝ) ^ 2 = 49 ∧ (8 : ℝ) ^ 2 = 64 ∧ (49 : ℝ) < 50 ∧ (50 : ℝ) < 64 ∧ 7 < √(50 : ℝ) ∧
    √(50 : ℝ) < 8 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, primer2_koren50.2.2.1⟩

/-- Primer 2, korak 2: √50 je blizu 7 (|√50 − 7| < 0,1); 7,07² = 49,9849 < 50 < 50,1264 = 7,08², zato 7,07 < √50 < 7,08 in
√50 ≈ 7,07 (napaka pod 0,005).
trditev: MAT-OS-8/realna-stevila#primer2-korak2
besedilo: »Število $50$ je zelo blizu $49$, zato je $\sqrt{50}$ blizu $7$. Preverimo: $7{,}07^2 = 49{,}9849$ in $7{,}08^2 = 50{,}1264$, torej $\sqrt{50} \approx 7{,}07$.« -/
theorem primer2_korak2 : |√(50 : ℝ) - 7| < 0.1 ∧ (7.07 : ℝ) ^ 2 = 49.9849 ∧ (7.08 : ℝ) ^ 2 = 50.1264 ∧
    (7.07 < √(50 : ℝ) ∧ √(50 : ℝ) < 7.08) ∧ |√(50 : ℝ) - 7.07| < 0.005 := by
  obtain ⟨-, -, -, h1, h2, h3, ⟨a, b⟩, -⟩ := primer2_koren50
  refine ⟨?_, h1, h2, h3, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 2, korak 3: 4² = 16 < 20 < 25 = 5², zato 4 < √20 < 5; 4,47² = 19,9809 in 4,48² = 20,0704, zato √20 ≈ 4,47 (napaka
pod 0,005).
trditev: MAT-OS-8/realna-stevila#primer2-korak3
besedilo: »Za $\sqrt{20}$: $4^2 = 16$ in $5^2 = 25$, torej $4 < \sqrt{20} < 5$. Ker je $4{,}47^2 = 19{,}9809$ in $4{,}48^2 = 20{,}0704$, je $\sqrt{20} \approx 4{,}47$.« -/
theorem primer2_korak3 : (4 : ℝ) ^ 2 = 16 ∧ (5 : ℝ) ^ 2 = 25 ∧ (4 < √(20 : ℝ) ∧ √(20 : ℝ) < 5) ∧ (4.47 : ℝ) ^ 2 = 19.9809 ∧
    (4.48 : ℝ) ^ 2 = 20.0704 ∧ (4.47 < √(20 : ℝ) ∧ √(20 : ℝ) < 4.48) ∧ |√(20 : ℝ) - 4.47| < 0.005 := by
  obtain ⟨h0, h1, h2, h3, ⟨a, b⟩, -⟩ := primer2_koren20
  exact ⟨by norm_num, by norm_num, h0, h1, h2, h3, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 2, korak 4: −√20 leži zrcalno čez 0 (enaka razdalja od 0, druga stran), −5 < −√20 < −4, približno −4,47.
trditev: MAT-OS-8/realna-stevila#primer2-korak4
besedilo: »Nasprotno število leži zrcalno čez $0$: $-5 < -\sqrt{20} < -4$, približno pri $-4{,}47$.« -/
theorem primer2_korak4 : |-√(20 : ℝ)| = |√(20 : ℝ)| ∧ -√(20 : ℝ) < 0 ∧ (-5 < -√(20 : ℝ) ∧ -√(20 : ℝ) < -4) ∧
    |-√(20 : ℝ) - (-4.47)| < 0.005 := by
  obtain ⟨-, -, -, -, ⟨a, b⟩, h, -⟩ := primer2_koren20
  exact ⟨abs_neg _, by linarith, h, by rw [abs_lt]; constructor <;> linarith⟩

/-! ## Primer 3: zaslon pametne ure -/

/-- Primer 3, formula: stranica kvadrata s ploščino S je a = √S (edino pozitivno a z a² = S).
trditev: MAT-OS-8/realna-stevila#stranica
besedilo: »Stranica kvadrata je koren ploščine« -/
theorem stranica (a S : ℝ) (ha : 0 < a) : a ^ 2 = S ↔ a = √S := by
  constructor
  · intro h; exact (koren S a ha h).symm
  · intro h
    have hS : 0 < S := Real.sqrt_pos.mp (h ▸ ha)
    rw [h]; exact Real.sq_sqrt hS.le

/-- Predpostavka `stranica` se da izpolniti (a = 1). -/
example := stranica (√10) 10 (by positivity)

/-- Primer 3, koraki 1–3: √10 je iracionalen; 3,16² = 9,9856, 3,17² = 10,0489, √10 ≈ 3,162 (3,1615 <
√10 < 3,1625); π ≈ 3,1416 (3,14155 < π < 3,14165); 22/7 = 3,142857… (3,142857 < 22/7 < 3,142858).
trditev: MAT-OS-8/realna-stevila#primer3-priblizki
besedilo: »Ker $10$ ni popolni kvadrat, je to iracionalno število. 2. Približek: $3{,}16^2 = 9{,}9856$ in $3{,}17^2 = 10{,}0489$, torej je $3{,}16 < \sqrt{10} < 3{,}17$; natančneje $\sqrt{10} \approx 3{,}162$. 3. Ugibanja zapišemo z decimalkami: $3{,}1$; $\pi \approx 3{,}1416$; $\dfrac{22}{7} = 3{,}142857\ldots$« -/
theorem primer3_priblizki :
    Irrational √(10 : ℝ) ∧ (3.16 : ℝ) ^ 2 = 9.9856 ∧ (3.17 : ℝ) ^ 2 = 10.0489 ∧
      ((3.16 : ℝ) < √10 ∧ √10 < 3.17) ∧ ((3.1615 : ℝ) < √10 ∧ √10 < 3.1625) ∧
      ((3.14155 : ℝ) < π ∧ π < 3.14165) ∧ ((3.142857 : ℝ) < 22 / 7 ∧ (22 / 7 : ℝ) < 3.142858) := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  refine ⟨iracionalni_koreni.2.2, by norm_num, by norm_num,
    med 10 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    med 10 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    ⟨by linarith, by linarith⟩, by norm_num, by norm_num⟩

/-- Primer 3, koraki 4–6: 3,1 < π < 22/7 < √10; najbližje √10 je 22/7 (razlika približno 0,02:
0,015 < √10 − 22/7 < 0,025); 22/7 ni π.
trditev: MAT-OS-8/realna-stevila#primer3-vrstni-red
besedilo: »Po velikosti: $3{,}1 < \pi < \dfrac{22}{7} < \sqrt{10}$. 5. Najbližje $\sqrt{10}$ je največje ugibanje, $\dfrac{22}{7}$: razlika je le približno $0{,}02\,\text{cm}$.« -/
theorem primer3_vrstni_red :
    (3.1 : ℝ) < π ∧ π < 22 / 7 ∧ (22 / 7 : ℝ) < √10 ∧
      |√10 - 22 / 7| < |√10 - π| ∧ |√10 - π| < |√10 - 3.1| ∧
      ((0.015 : ℝ) < √10 - 22 / 7 ∧ √10 - 22 / 7 < 0.025) ∧ (22 / 7 : ℝ) ≠ π := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  obtain ⟨a, b⟩ := med 10 3.1615 3.1625 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c : (22 / 7 : ℝ) < √10 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  refine ⟨by linarith, by linarith, c, ?_, ?_, ⟨by linarith, by linarith⟩, ?_⟩
  · rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]; linarith
  · rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]; linarith
  · intro h
    exact irrational_pi (h ▸ ⟨22 / 7, by push_cast; ring⟩)

/-- Primer 3, korak 2: 3,16² = 9,9856 < 10 < 10,0489 = 3,17², zato 3,16 < √10 < 3,17; √10 ≈ 3,162 (napaka pod 0,0005).
trditev: MAT-OS-8/realna-stevila#primer3-korak2
besedilo: »Približek: $3{,}16^2 = 9{,}9856$ in $3{,}17^2 = 10{,}0489$, torej je $3{,}16 < \sqrt{10} < 3{,}17$; natančneje $\sqrt{10} \approx 3{,}162$.« -/
theorem primer3_korak2 : (3.16 : ℝ) ^ 2 = 9.9856 ∧ (3.17 : ℝ) ^ 2 = 10.0489 ∧ (3.16 < √(10 : ℝ) ∧ √(10 : ℝ) < 3.17) ∧
    |√(10 : ℝ) - 3.162| < 0.0005 := by
  obtain ⟨-, h1, h2, h3, ⟨a, b⟩, -⟩ := primer3_priblizki
  exact ⟨h1, h2, h3, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 3, korak 3: π ≈ 3,1416 (napaka pod 0,00005) in 22/7 = 3,142857142857… (periodična skupina 142857).
trditev: MAT-OS-8/realna-stevila#primer3-korak3
besedilo: »Ugibanja zapišemo z decimalkami: $3{,}1$; $\pi \approx 3{,}1416$; $\dfrac{22}{7} = 3{,}142857\ldots$« -/
theorem primer3_korak3 : |π - 3.1416| < 0.00005 ∧ (22 / 7 : ℝ) = 3 + ∑' k : ℕ, (142857 : ℝ) / (10 ^ 6) ^ (k + 1) := by
  obtain ⟨a, b⟩ := primer3_priblizki.2.2.2.2.2.1
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by rw [ena_sedmina.1]; norm_num⟩

/-- Primer 3, korak 4: 3,1 < π < 22/7 < √10.
trditev: MAT-OS-8/realna-stevila#primer3-korak4
besedilo: »Po velikosti: $3{,}1 < \pi < \dfrac{22}{7} < \sqrt{10}$.« -/
theorem primer3_korak4 : List.Pairwise (· < ·) [3.1, π, 22 / 7, √(10 : ℝ)] := by
  obtain ⟨a, b, c, -⟩ := primer3_vrstni_red
  simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨⟨a, by linarith, by linarith⟩, ⟨b, by linarith⟩, c, by simp, List.Pairwise.nil⟩

/-! ## Primer 4: fotografije -/

/-- Primer 4, obrazec: stranica kvadrata s S > 0 pikslov je √S in je naravno število le, če je S popolni kvadrat.
trditev: MAT-OS-8/realna-stevila#piksli-pravilo
besedilo: »$a$ je naravno število le, če je $S$ popolni kvadrat« -/
theorem piksli_pravilo (S : ℕ) (a : ℝ) (ha : 0 < a) (h : a ^ 2 = S) :
    a = √(S : ℝ) ∧ ((∃ n : ℕ, a = n) ↔ IsSquare S) := by
  have e := (stranica a S ha).1 h
  refine ⟨e, ?_, ?_⟩
  · rintro ⟨n, rfl⟩; exact ⟨n, by rw [← sq]; exact_mod_cast h.symm⟩
  · intro hs; rw [e]; exact (koren_naravnega S).1 hs
/-- Predpostavki trditve `piksli_pravilo` se dasta izpolniti (S = 2 250 000, a = 1500). -/
example := piksli_pravilo 2250000 1500 (by norm_num) (by norm_num)

/-- Primer 4, korak 2: kvadratna slika z 2 250 000 piksli ima natanko 1500 × 1500 pikslov.
trditev: MAT-OS-8/realna-stevila#piksli-prva
besedilo: »$1500^2 = 2\,250\,000$, zato je prva slika mogoča: $1500 \times 1500$ pikslov.« -/
theorem piksli_prva : (1500 : ℕ) ^ 2 = 2250000 ∧ ∀ a : ℕ, a * a = 2250000 ↔ a = 1500 := by
  refine ⟨by norm_num, fun a => ⟨fun h => ?_, fun h => by rw [h]⟩⟩
  exact Nat.mul_self_inj.1 (h.trans (by norm_num))

/-- Primer 4: 1500² = 2 250 000, zato je slika 1500 × 1500 mogoča (√2 250 000 = 1500); 1414² = 1 999 396
in 1415² = 2 002 225, zato 1414 < √2 000 000 < 1415; 2 000 000 ni popolni kvadrat (ni naravnega a z
a² = 2 000 000), √2 000 000 ≈ 1414,2 (1414,15 < √2 000 000 < 1414,25) je iracionalen.
trditev: MAT-OS-8/realna-stevila#primer4
besedilo: »$1414^2 = 1\,999\,396$ in $1415^2 = 2\,002\,225$, zato $1414 < \sqrt{2\,000\,000} < 1415$. Število $2\,000\,000$ ni popolni kvadrat, $\sqrt{2\,000\,000} \approx 1414{,}2$ je iracionalno.« -/
theorem primer4 :
    (1500 : ℕ) ^ 2 = 2250000 ∧ √(2250000 : ℝ) = 1500 ∧ (1414 : ℕ) ^ 2 = 1999396 ∧
      (1415 : ℕ) ^ 2 = 2002225 ∧ ((1414 : ℝ) < √2000000 ∧ √2000000 < 1415) ∧
      ¬ (∃ a : ℕ, a ^ 2 = 2000000) ∧ ((1414.15 : ℝ) < √2000000 ∧ √2000000 < 1414.25) ∧
      Irrational √(2000000 : ℝ) := by
  have hns : ¬ IsSquare 2000000 := ni_popolni_kvadrat 2000000 1414 (by norm_num) (by norm_num)
  refine ⟨by norm_num, koren _ _ (by norm_num) (by norm_num), by norm_num, by norm_num,
    med _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_,
    med _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    irrational_sqrt_ofNat_iff.mpr hns⟩
  rintro ⟨a, ha⟩
  exact hns ⟨a, by rw [← ha, sq]⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: ni vsak koren iracionalen: √16 = 4 in √0,49 = 0,7 sta racionalna.
trditev: MAT-OS-8/realna-stevila#napaka-koren
besedilo: »Toda $\sqrt{16} = 4$ in $\sqrt{0{,}49} = 0{,}7$ sta racionalni.« -/
theorem napaka_koren : √(16 : ℝ) = 4 ∧ √(0.49 : ℝ) = 0.7 ∧ ¬ Irrational √(0.49 : ℝ) := by
  have h : √(0.49 : ℝ) = 0.7 := koren _ _ (by norm_num) (by norm_num)
  refine ⟨koren _ _ (by norm_num) (by norm_num), h, ?_⟩
  rw [h]; exact fun hi => hi ⟨7 / 10, by norm_num⟩

/-- Pogoste napake 3: π ≠ 3,14, √2 ≠ 1,41 in 22/7 ≠ π (to so le približki).
trditev: MAT-OS-8/realna-stevila#napaka-priblizek
besedilo: »Zapisa $\pi = 3{,}14$ in $\sqrt{2} = 1{,}41$ sta napačna, ker sta to zaokrožena približka. Tudi $\dfrac{22}{7}$ ni $\pi$.« -/
theorem napaka_priblizek : π ≠ 3.14 ∧ √2 ≠ 1.41 ∧ (22 / 7 : ℝ) ≠ π :=
  ⟨by have := Real.pi_gt_d6; intro h; rw [h] at this; norm_num at this,
    priblizki_koren2.2.2.2.2.2, primer3_vrstni_red.2.2.2.2.2.2⟩

/-- Pogoste napake 5 in Preveri se 2: √70 ni okrog 35 (70 : 2), ampak 8² = 64 < 70 < 81 = 9², zato
8 < √70 < 9, približno 8,37 (8,365 < √70 < 8,375); ni med 7 in 8 in ni med 35 in 36.
trditev: MAT-OS-8/realna-stevila#koren70
besedilo: »$8^2 = 64$ in $9^2 = 81$, torej $64 < 70 < 81$ in zato $8 < \sqrt{70} < 9$ (približno $8{,}37$).« -/
theorem koren70 :
    ((8 : ℝ) < √70 ∧ √70 < 9) ∧ ((8.365 : ℝ) < √70 ∧ √70 < 8.375) ∧ (70 : ℝ) / 2 = 35 ∧ √70 ≠ 35 ∧
      ¬ (√70 < 8) ∧ ¬ ((35 : ℝ) < √70) := by
  obtain ⟨a, b⟩ := med 70 8 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨⟨a, b⟩, med 70 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num,
    by intro h; linarith, by intro h; linarith, by intro h; linarith⟩

/-! ## Drugače: Na sliki -/

/-- Pogoste napake 5: √70 je pozitivno število, ki pomnoženo samo s seboj da 70; polovica 35 to ni. 8² = 64 in 9² = 81, zato
8 < √70 < 9.
trditev: MAT-OS-8/realna-stevila#koren70-polovica
besedilo: »Koren je število, ki krat samo sebe da $70$: $8^2 = 64$ in $9^2 = 81$, torej je $\sqrt{70}$ med $8$ in $9$.« -/
theorem koren70_polovica : (∀ b : ℝ, 0 < b → (b * b = 70 ↔ b = √70)) ∧ (35 : ℝ) * 35 ≠ 70 ∧ (8 : ℝ) ^ 2 = 64 ∧
    (9 : ℝ) ^ 2 = 81 ∧ 8 < √(70 : ℝ) ∧ √(70 : ℝ) < 9 :=
  ⟨fun b hb => by rw [← sq]; exact stranica b 70 hb, by norm_num, by norm_num, by norm_num, koren70.1⟩
/-- Predpostavka trditve `koren70_polovica` se da izpolniti (b = √70). -/
example := koren70_polovica.1 (√70) (by positivity)

/-- Na sliki (povečevalno steklo): √2 je med 1 in 2, nato med 1,4 in 1,5, nato med 1,41 in 1,42.
trditev: MAT-OS-8/realna-stevila#povecava
besedilo: »Brez povečave vidiš le, da je točka $\sqrt{2}$ med $1$ in $2$. - Razdelek med $1$ in $2$ povečaš in razdeliš na deset delov: $1{,}1$; $1{,}2$; …; $1{,}9$. Točka $\sqrt{2}$ je med $1{,}4$ in $1{,}5$. - Povečaš še razdelek med $1{,}4$ in $1{,}5$: točka je med $1{,}41$ in $1{,}42$.« -/
theorem povecava : ((1 : ℝ) < √2 ∧ √2 < 2) ∧ ((1.4 : ℝ) < √2 ∧ √2 < 1.5) ∧ ((1.41 : ℝ) < √2 ∧ √2 < 1.42) :=
  ⟨med 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    med 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    med 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-! ## Drugače: Bolj natančno: zakaj √2 ni ulomek -/

/-- Bolj natančno, začetek dokaza: vsako racionalno število lahko zapišemo z okrajšanim ulomkom m/n (m in n nimata skupnega
delitelja, večjega od 1), zato to smemo predpostaviti.
trditev: MAT-OS-8/realna-stevila#okrajsan-ulomek
besedilo: »kjer je ulomek **okrajšan**: $m$ in $n$ nimata skupnega delitelja, večjega od $1$.« -/
theorem okrajsan_ulomek (x : ℝ) : (∃ q : ℚ, (q : ℝ) = x) ↔
    ∃ (m : ℤ) (n : ℕ), 0 < n ∧ (¬ ∃ d : ℕ, 1 < d ∧ (d : ℤ) ∣ m ∧ d ∣ n) ∧ x = m / n := by
  constructor
  · rintro ⟨q, rfl⟩
    refine ⟨q.num, q.den, q.pos, ?_, Rat.cast_def q⟩
    rintro ⟨d, hd, h1, h2⟩
    have := Nat.dvd_gcd (Int.natCast_dvd.1 h1) h2
    rw [q.reduced.gcd_eq_one] at this
    exact absurd (Nat.dvd_one.1 this) hd.ne'
  · rintro ⟨m, n, hn, -, h⟩
    exact (racionalno_iff x).2 ⟨m, n, hn, h⟩

/-- Bolj natančno, korak 1: če je √2 = m/n (n > 0), je 2 = m²/n², zato m² = 2n² in m² je sod. Dokazano: če je x = m/n
(n ≠ 0), je x² = m²/n² in x²·n² = m²; (√2)² = 2; vsak m² oblike 2j (tu j = n²) je sod.
trditev: MAT-OS-8/realna-stevila#dokaz-korak1
besedilo: »Kvadriramo: $2 = \dfrac{m^2}{n^2}$, torej $m^2 = 2n^2$. Zato je $m^2$ sodo število.« -/
theorem dokaz_korak1 : (∀ (x : ℝ) (m n : ℤ), n ≠ 0 → x = m / n → x ^ 2 = (m : ℝ) ^ 2 / n ^ 2 ∧ x ^ 2 * n ^ 2 = (m : ℝ) ^ 2) ∧
    √2 ^ 2 = 2 ∧ ∀ m j : ℤ, m ^ 2 = 2 * j → Even (m ^ 2) := by
  refine ⟨fun x m n hn h => ?_, Real.sq_sqrt (by norm_num), fun m j h => ⟨j, by rw [h]; ring⟩⟩
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [h]; exact ⟨by ring, by field_simp⟩
/-- Predpostavki trditve `dokaz_korak1` se dasta izpolniti (1,5 = 3/2). -/
example := dokaz_korak1.1 1.5 3 2 (by norm_num) (by norm_num)
/-- Predpostavka zadnjega dela trditve `dokaz_korak1` se da izpolniti (6² = 2 · 18). -/
example := dokaz_korak1.2.2 6 18 (by norm_num)

/-- Bolj natančno, korak 2: kvadrat lihega števila je lih, zato je m sod, če je m² sod.
trditev: MAT-OS-8/realna-stevila#sod-kvadrat
besedilo: »Kvadrat lihega števila je lih, zato mora biti sodo tudi $m$.« -/
theorem sod_kvadrat (m : ℤ) : (Odd m → Odd (m ^ 2)) ∧ (Even (m ^ 2) → Even m) := by
  refine ⟨fun h => h.pow, fun h => ?_⟩
  by_contra hm
  rw [Int.not_even_iff_odd] at hm
  exact (Int.not_even_iff_odd.mpr hm.pow) h
/-- Predpostavke trditve `sod_kvadrat` se dajo izpolniti. -/
example : Odd ((3 : ℤ) ^ 2) ∧ Even (6 : ℤ) := ⟨(sod_kvadrat 3).1 (by decide), (sod_kvadrat 6).2 (by decide)⟩

/-- Bolj natančno, korak 3: če je m = 2k, je m² = 4k², in 4k² = 2n² velja natanko tedaj, ko je n² = 2k²; vsako število n s
sodim kvadratom oblike n² = 2j je sodo.
trditev: MAT-OS-8/realna-stevila#dokaz-korak3
besedilo: »Vstavimo: $4k^2 = 2n^2$, po deljenju z $2$ pa $n^2 = 2k^2$. Torej je $n^2$ sodo in s tem tudi $n$.« -/
theorem dokaz_korak3 : (∀ k n : ℤ, (2 * k) ^ 2 = 4 * k ^ 2 ∧ (4 * k ^ 2 = 2 * n ^ 2 ↔ n ^ 2 = 2 * k ^ 2)) ∧
    ∀ n j : ℤ, n ^ 2 = 2 * j → Even (n ^ 2) ∧ Even n := by
  refine ⟨fun k n => ⟨by ring, by constructor <;> intro h <;> linarith⟩, fun n j h => ?_⟩
  have e : Even (n ^ 2) := ⟨j, by rw [h]; ring⟩
  exact ⟨e, (sod_kvadrat n).2 e⟩
/-- Predpostavka trditve `dokaz_korak3` se da izpolniti (n = 6, 36 = 2 · 18). -/
example := dokaz_korak3.2 6 18 (by norm_num)

/-- Bolj natančno, koraki 1–4: če bi bil √2 = m/n z okrajšanim ulomkom (m celo, n ≥ 1, brez skupnega
delitelja, večjega od 1), bi bilo m² = 2n², m = 2k, n² = 2k², zato m in n soda – protislovje.
trditev: MAT-OS-8/realna-stevila#koren2-ni-ulomek
besedilo: »Oba, $m$ in $n$, sta soda in imata skupni delitelj $2$. To nasprotuje predpostavki, da je ulomek okrajšan.« -/
theorem koren2_ni_ulomek (m : ℤ) (n : ℕ) (hn : 0 < n)
    (hokr : ∀ d : ℕ, 1 < d → ¬ ((d : ℤ) ∣ m ∧ (d : ℤ) ∣ (n : ℤ))) : √2 ≠ (m : ℝ) / n := by
  intro h
  have hn' : (n : ℝ) ≠ 0 := by positivity
  -- korak 1: kvadriramo, m² = 2n², m² je sod
  have h1 : (m : ℝ) ^ 2 = 2 * (n : ℝ) ^ 2 := by
    have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    rw [h, div_pow] at h2
    field_simp at h2
    linarith
  have h1z : m ^ 2 = 2 * (n : ℤ) ^ 2 := by exact_mod_cast h1
  have hm2 : Even (m ^ 2) := ⟨(n : ℤ) ^ 2, by rw [h1z]; ring⟩
  -- korak 2: m je sod, m = 2k
  obtain ⟨k, hk⟩ := (sod_kvadrat m).2 hm2
  -- korak 3: 4k² = 2n², n² = 2k², n je sod
  have h4 : 4 * k ^ 2 = 2 * (n : ℤ) ^ 2 := by rw [← h1z, hk]; ring
  have h3 : (n : ℤ) ^ 2 = 2 * k ^ 2 := by linarith
  have hn2 : Even ((n : ℤ) ^ 2) := ⟨k ^ 2, by rw [h3]; ring⟩
  obtain ⟨j, hj⟩ := (sod_kvadrat (n : ℤ)).2 hn2
  -- korak 4: skupni delitelj 2
  exact hokr 2 (by norm_num) ⟨⟨k, by rw [hk]; push_cast; ring⟩, ⟨j, by rw [hj]; push_cast; ring⟩⟩

/-- Predpostavke `koren2_ni_ulomek` se dajo izpolniti (m = 7, n = 5: okrajšan ulomek 7/5). -/
example := koren2_ni_ulomek 7 5 (by norm_num) fun d hd h => by
  have h1 : (d : ℤ) ∣ 3 * ((5 : ℕ) : ℤ) - 2 * 7 := dvd_sub (h.2.mul_left 3) (h.1.mul_left 2)
  have := Int.le_of_dvd (by norm_num) h1
  push_cast at this
  omega

/-- Bolj natančno, sklep: √2 ni racionalno število; podobno za koren vsakega naravnega števila, ki ni
popolni kvadrat (`koren_naravnega`).
trditev: MAT-OS-8/realna-stevila#koren2-iracionalen
besedilo: »Predpostavka je bila napačna, zato $\sqrt{2}$ ni racionalno število.« -/
theorem koren2_iracionalen : Irrational √2 := irrational_sqrt_two

/-! ## Preveri se -/

/-- Preveri se 1: √16 = 4 in 0,333… = 1/3 sta racionalna; √15 (15 ni popolni kvadrat) in π sta
iracionalna.
trditev: MAT-OS-8/realna-stevila#preveri1
besedilo: »$\sqrt{16} = 4$ in $0{,}333\ldots = \dfrac{1}{3}$ sta racionalni. $15$ ni popolni kvadrat, zato je $\sqrt{15}$ iracionalno, enako kot $\pi$.« -/
theorem preveri1 :
    ¬ Irrational √(16 : ℝ) ∧ ¬ Irrational (∑' k : ℕ, (3 : ℝ) / (10 ^ 1) ^ (k + 1)) ∧
      Irrational √(15 : ℝ) ∧ Irrational π := by
  rw [koren 16 4 (by norm_num) (by norm_num), nic_cela_tri]
  exact ⟨fun h => h ⟨4, by norm_num⟩, fun h => h ⟨1 / 3, by norm_num⟩,
    irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 15 3 (by norm_num) (by norm_num)), irrational_pi⟩

/-- Preveri se 1: √16 = 4 je naravno število, zato ni vsak koren iracionalen.
trditev: MAT-OS-8/realna-stevila#preveri1-koren16
besedilo: »$\sqrt{16} = 4$ je naravno število. Koren ni vedno iracionalen.« -/
theorem preveri1_koren16 : √(16 : ℝ) = ((4 : ℕ) : ℝ) ∧ ¬ ∀ x : ℝ, Irrational √x := by
  have h : √(16 : ℝ) = 4 := koren 16 4 (by norm_num) (by norm_num)
  exact ⟨by rw [h]; norm_num, fun hi => preveri1.1 (hi 16)⟩

/-- Preveri se 2: 8² = 64 < 70, zato je √70 večji od 8.
trditev: MAT-OS-8/realna-stevila#preveri2-vecji
besedilo: »$8^2 = 64$ je še manj kot $70$, zato je $\sqrt{70}$ večji od $8$.« -/
theorem preveri2_vecji : (8 : ℝ) ^ 2 = 64 ∧ (64 : ℝ) < 70 ∧ 8 < √(70 : ℝ) := ⟨by norm_num, by norm_num, koren70.1.1⟩

/-- Preveri se 3: 0,333… = 1/3 je racionalno, √2 ne; velikost ne odloča: 5,5 = 11/2 je racionalno,
√0,5 pa iracionalno.
trditev: MAT-OS-8/realna-stevila#preveri3
besedilo: »tudi $5{,}5$ je racionalno in $\sqrt{0{,}5}$ iracionalno.« -/
theorem preveri3 :
    ¬ Irrational (∑' k : ℕ, (3 : ℝ) / (10 ^ 1) ^ (k + 1)) ∧ Irrational √2 ∧ ¬ Irrational 5.5 ∧
      Irrational √(0.5 : ℝ) := by
  have h : √(0.5 : ℝ) = √2 / ((2 : ℕ) : ℝ) := by
    apply koren _ _ (by positivity)
    rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [nic_cela_tri, h]
  exact ⟨fun h => h ⟨1 / 3, by norm_num⟩, irrational_sqrt_two, fun h => h ⟨11 / 2, by norm_num⟩,
    irrational_sqrt_two.div_natCast (by norm_num)⟩

/-- Preveri se 3: periodičen zapis je ulomek (0,333… = 1/3), neperiodičen neskončen zapis pa ni ulomek m/n.
trditev: MAT-OS-8/realna-stevila#preveri3-zapis
besedilo: »Periodičen zapis lahko zapišemo kot ulomek ($0{,}333\ldots = \dfrac{1}{3}$); neperiodičnega neskončnega ne moremo.« -/
theorem preveri3_zapis : (∀ (z : ℤ) (c : ℕ → Fin 10),
      Periodicen c ↔ ∃ m : ℤ, ∃ n : ℕ, 0 < n ∧ (z : ℝ) + ostanek c 0 = m / n) ∧ ostanek (fun _ => 3) 0 = 1 / 3 := by
  refine ⟨fun z c => by rw [← racionalno_iff_periodicno z c, racionalno_iff], ?_⟩
  rw [← nic_cela_tri]; exact tsum_congr fun n => by norm_num

/-- Preveri se 4: 36 < 40 < 49, zato 6 < √40 < 7 in √40 je iracionalen; √50 je med 7 in 8 (ne med 6 in 7);
√49 = 7 ni iracionalen in ne leži med 6 in 7; 6,5 = 13/2 leži med 6 in 7, a je racionalen.
trditev: MAT-OS-8/realna-stevila#preveri4
besedilo: »$36 < 40 < 49$, zato $6 < \sqrt{40} < 7$. Ker $40$ ni popolni kvadrat, je $\sqrt{40}$ iracionalno.« -/
theorem preveri4 :
    ((6 : ℝ) < √40 ∧ √40 < 7) ∧ Irrational √(40 : ℝ) ∧ (7 : ℝ) < √50 ∧ √(49 : ℝ) = 7 ∧
      ¬ Irrational √(49 : ℝ) ∧ ¬ ((6 : ℝ) < √49 ∧ √(49 : ℝ) < 7) ∧ (6 : ℝ) < 6.5 ∧ (6.5 : ℝ) < 7 ∧ ¬ Irrational 6.5 := by
  have h49 : √(49 : ℝ) = 7 := koren _ _ (by norm_num) (by norm_num)
  refine ⟨med 40 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 40 6 (by norm_num) (by norm_num)),
    primer2_koren50.2.2.1.1, h49, ?_, by rw [h49]; norm_num, by norm_num, by norm_num, fun h => h ⟨13 / 2, by norm_num⟩⟩
  rw [h49]; exact fun h => h ⟨7, by norm_num⟩

/-- Preveri se 4: 49 < 50 < 64, zato 7 < √50 < 8 (ne med 6 in 7).
trditev: MAT-OS-8/realna-stevila#preveri4-koren50
besedilo: »$49 < 50 < 64$, zato je $\sqrt{50}$ med $7$ in $8$.« -/
theorem preveri4_koren50 : (49 : ℝ) < 50 ∧ (50 : ℝ) < 64 ∧ (7 < √(50 : ℝ) ∧ √(50 : ℝ) < 8) ∧ ¬ √(50 : ℝ) < 7 :=
  ⟨by norm_num, by norm_num, primer2_koren50.2.2.1, not_lt.2 primer2_koren50.2.2.1.1.le⟩

/-- Preveri se 4: √49 = 7 je naravno število, ni iracionalno in ne leži med 6 in 7.
trditev: MAT-OS-8/realna-stevila#preveri4-koren49
besedilo: »$\sqrt{49} = 7$ je naravno število, ne iracionalno, in ne leži med $6$ in $7$.« -/
theorem preveri4_koren49 : √(49 : ℝ) = ((7 : ℕ) : ℝ) ∧ ¬ Irrational √(49 : ℝ) ∧ ¬ (6 < √(49 : ℝ) ∧ √(49 : ℝ) < 7) :=
  ⟨by rw [preveri4.2.2.2.1]; norm_num, preveri4.2.2.2.2.1, preveri4.2.2.2.2.2.1⟩

/-- Preveri se 4: 6,5 = 13/2 leži med 6 in 7, a je racionalno.
trditev: MAT-OS-8/realna-stevila#preveri4-sest-pet
besedilo: »$6{,}5 = \dfrac{13}{2}$ leži med $6$ in $7$, a je racionalno.« -/
theorem preveri4_sest_pet : (6.5 : ℝ) = 13 / 2 ∧ (6 < (6.5 : ℝ) ∧ (6.5 : ℝ) < 7) ∧ ¬ Irrational 6.5 :=
  ⟨by norm_num, by norm_num, fun h => h ⟨13 / 2, by norm_num⟩⟩

/-- Preveri se 5: ikona s ploščino 8 cm² ima stranico √8 cm (edino pozitivno a z a² = 8), ki je
iracionalna, približno 2,83 (2,825 < √8 < 2,835); 4² = 16 ≠ 8 in 2,83² = 8,0089 ≠ 8.
trditev: MAT-OS-8/realna-stevila#preveri5
besedilo: »Stranica je $\sqrt{8}\,\text{cm}$. Ker $8$ ni popolni kvadrat, je to iracionalno število, približno $2{,}83\,\text{cm}$.« -/
theorem preveri5 (a : ℝ) (ha : 0 < a) :
    (a ^ 2 = 8 ↔ a = √8) ∧ Irrational √(8 : ℝ) ∧ ((2.825 : ℝ) < √8 ∧ √8 < 2.835) ∧ (4 : ℝ) ^ 2 = 16 ∧
      (2.83 : ℝ) ^ 2 = 8.0089 ∧ √(8 : ℝ) ≠ 2.83 := by
  refine ⟨stranica a 8 ha, irrational_sqrt_ofNat_iff.mpr (ni_popolni_kvadrat 8 2 (by norm_num) (by norm_num)),
    med 8 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num, ?_⟩
  intro h
  have := Real.sq_sqrt (show (0 : ℝ) ≤ 8 by norm_num)
  rw [h] at this; norm_num at this

/-- Predpostavka `preveri5` se da izpolniti (a = √8 > 0). -/
example := preveri5 (√8) (by positivity)

/-- Preveri se 5: 2,83² = 8,0089 ≠ 8; 2,83 je le približek za √8 (napaka pod 0,005).
trditev: MAT-OS-8/realna-stevila#preveri5-priblizek
besedilo: »$2{,}83$ je le približek: $2{,}83^2 = 8{,}0089$, ne natanko $8$.« -/
theorem preveri5_priblizek : (2.83 : ℝ) ^ 2 = 8.0089 ∧ (2.83 : ℝ) ^ 2 ≠ 8 ∧ |√(8 : ℝ) - 2.83| < 0.005 := by
  obtain ⟨a, b⟩ := (preveri5 1 one_pos).2.2.1
  exact ⟨by norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith⟩

end Evklid.Lekcije.MAT_OS_8.RealnaStevila
