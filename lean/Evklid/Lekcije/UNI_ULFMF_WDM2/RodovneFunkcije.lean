/-
vir: content/lessons/UNI-ULFMF-WDM2/rodovne-funkcije.md
sha256: 3877f1dadd36af7a9ef3c39673075a84f34b9abca4227db8a4e11391ddf55840
Model: rodovna funkcija je formalna potenčna vrsta nad ℚ (`PowerSeries ℚ`): navadna `mk a`, eksponentna `egf a`; e^{cx} je `E c`,
cosh x in sinh x sta `ch` in `sh` (vrsti s samo sodimi oziroma lihimi členi), √(1 − 4x) je `koren`, edina vrsta s kvadratom
1 − 4x in konstantnim členom 1. Koda dolžine n iz m znakov je funkcija `Fin n → Fin m` (A, B, C, D = 0, 1, 2, 3), `st f a` je število
znakov a. Profil leta je `DyckWord` (U = G, D = D) ali seznam dvigov in spustov (`leti n`); Catalanovo število je `catalan`.
Rokovanje je razdelitev oseb v pare (`pari`), križanje `krizaSe`; triangulacija je množica nesekajočih se diagonal.
Ni v Leanu: splošno štetje oklepajev, triangulacij in rokovanj za poljuben n (preverjeni so primeri iz lekcije), dvojiška
drevesa in splošna Knuthova trditev o skladu (preverjeni so trije elementi), eksponentna formula za povezane strukture,
posplošeni binomski izrek kot konvergentna vrsta, zgodbe, risbe, navodila in vprašanja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_WDM2.RodovneFunkcije

open PowerSeries Finset
open scoped Nat

/-! ## Vrste -/

/-- Eksponentna rodovna funkcija zaporedja a. -/
@[expose] noncomputable def egf (a : ℕ → ℚ) : ℚ⟦X⟧ := mk fun n => a n / n !
/-- e^{cx}. -/
@[expose] noncomputable def E (c : ℚ) : ℚ⟦X⟧ := egf fun n => c ^ n
/-- cosh x = 1 + x²/2! + x⁴/4! + … -/
@[expose] noncomputable def ch : ℚ⟦X⟧ := egf fun n => if Even n then 1 else 0
/-- sinh x = x + x³/3! + … -/
@[expose] noncomputable def sh : ℚ⟦X⟧ := egf fun n => if Even n then 0 else 1
/-- C(x) = Σ Cₙ xⁿ. -/
@[expose] noncomputable def Cv : ℚ⟦X⟧ := mk fun n => (catalan n : ℚ)

/-- Koeficienti eksponentne rodovne funkcije.
pomozno -/
theorem egf_k (a : ℕ → ℚ) (n : ℕ) : coeff (R := ℚ) n (egf a) = a n / n ! := coeff_mk _ _
/-- Fakulteta ni nič.
pomozno -/
theorem fz (n : ℕ) : (n ! : ℚ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
/-- egf enoličo določa zaporedje.
pomozno -/
theorem egf_inj (a b : ℕ → ℚ) : egf a = egf b ↔ ∀ n, a n = b n := by
  constructor
  · intro h n
    have := congrArg (coeff (R := ℚ) n) h
    rw [egf_k, egf_k] at this
    exact (div_left_inj₀ (fz n)).mp this
  · intro h
    congr 1
    exact funext h
/-- Vsota eksponentnih rodovnih funkcij.
pomozno -/
theorem egf_add (a b : ℕ → ℚ) : egf a + egf b = egf fun n => a n + b n := by
  ext n; rw [map_add, egf_k, egf_k, egf_k, add_div]
/-- Večkratnik eksponentne rodovne funkcije.
pomozno -/
theorem egf_smul (c : ℚ) (a : ℕ → ℚ) : c • egf a = egf fun n => c * a n := by
  ext n; rw [coeff_smul, egf_k, egf_k, smul_eq_mul, mul_div_assoc]
/-- Produkt eksponentnih rodovnih funkcij je binomska konvolucija.
pomozno -/
theorem egf_mul (a b : ℕ → ℚ) :
    egf a * egf b = egf fun n => ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) := by
  ext n
  rw [coeff_mul, egf_k, Nat.sum_antidiagonal_eq_sum_range_succ fun i j => coeff (R := ℚ) i (egf a) * coeff (R := ℚ) j (egf b), sum_div]
  refine sum_congr rfl fun k hk => ?_
  have hk : k ≤ n := by have := mem_range.mp hk; omega
  rw [egf_k, egf_k, Nat.cast_choose ℚ hk]
  have h1 := fz k; have h2 := fz (n - k); have h3 := fz n
  field_simp
/-- e^{ax} e^{bx} = e^{(a+b)x}.
pomozno -/
theorem E_mul (a b : ℚ) : E a * E b = E (a + b) := by
  unfold E
  rw [egf_mul, egf_inj]
  intro n
  rw [add_pow]
  exact sum_congr rfl fun k _ => by ring
/-- e^{0x} = 1.
pomozno -/
theorem E_zero : E 0 = 1 := by
  ext n
  rw [E, egf_k, coeff_one]
  rcases n with _ | n <;> simp
/-- cosh in sinh z eksponentno funkcijo.
pomozno -/
theorem ch_sh : ch = (1 / 2 : ℚ) • (E 1 + E (-1)) ∧ sh = (1 / 2 : ℚ) • (E 1 - E (-1)) := by
  have hs : E 1 - E (-1) = E 1 + (-1 : ℚ) • E (-1) := by rw [neg_one_smul, sub_eq_add_neg]
  rw [hs]
  unfold ch sh E
  rw [egf_smul, egf_add, egf_add, egf_smul, egf_smul, egf_inj, egf_inj]
  constructor <;> intro n <;> rcases Nat.even_or_odd n with h | h
  · simp [h]; norm_num
  · simp [Nat.not_even_iff_odd.mpr h, h.neg_one_pow]
  · simp [h]
  · simp [Nat.not_even_iff_odd.mpr h, h.neg_one_pow]; norm_num

/-! ## Kode -/

/-- Število znakov a v kodi f. -/
@[expose] def st {n m : ℕ} (f : Fin n → Fin m) (a : Fin m) : ℕ := (univ.filter (f · = a)).card
/-- Kode dolžine n iz A, B, C s sodo mnogo A. -/
@[expose] def sodeA (n : ℕ) : Finset (Fin n → Fin 3) := univ.filter fun f => Even (st f 0)
/-- Kode dolžine n iz A, B, C z liho mnogo A. -/
@[expose] def liheA (n : ℕ) : Finset (Fin n → Fin 3) := univ.filter fun f => ¬ Even (st f 0)
/-- Kode iz A, B, C s sodo mnogo A in liho mnogo B. -/
@[expose] def kodeAB (n : ℕ) : Finset (Fin n → Fin 3) := univ.filter fun f => Even (st f 0) ∧ ¬ Even (st f 1)
/-- Kode iz A, B, C, D s sodo mnogo A, sodo mnogo B in vsaj enim C. -/
@[expose] def kodeABC (n : ℕ) : Finset (Fin n → Fin 4) :=
  univ.filter fun f => (Even (st f 0) ∧ Even (st f 1)) ∧ 1 ≤ st f 2

/-- Vsota produktov po vseh kodah.
pomozno -/
theorem vsota {m : ℕ} (n : ℕ) (g : Fin m → ℤ) : ∑ f : Fin n → Fin m, ∏ i, g (f i) = (∑ a, g a) ^ n :=
  (Fintype.sum_pow g n).symm
/-- Predznak štetja znaka a.
pomozno -/
theorem predznak {n m : ℕ} (f : Fin n → Fin m) (a : Fin m) :
    ∏ i, (if f i = a then (-1 : ℤ) else 1) = (-1) ^ st f a := by simp [prod_ite, st]
/-- Kazalec sodosti.
pomozno -/
theorem sod_kaz (k : ℕ) : (if Even k then (2 : ℤ) else 0) = 1 + (-1) ^ k := by
  rcases Nat.even_or_odd k with h | h
  · simp [h]
  · simp [Nat.not_even_iff_odd.mpr h, h.neg_one_pow]

/-- Število kod s sodo mnogo A: 2 · število = 3ⁿ + 1.
pomozno -/
theorem st_sodeA (n : ℕ) : 2 * (sodeA n).card = 3 ^ n + 1 := by
  have h : (2 * (sodeA n).card : ℤ) = ∑ f : Fin n → Fin 3, (∏ _i : Fin n, (1 : ℤ) + ∏ i, if f i = 0 then -1 else 1) := by
    rw [sodeA, card_filter]
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun f _ => ?_
    rw [predznak, prod_const_one, ← sod_kaz]
    split_ifs <;> norm_num
  rw [sum_add_distrib, vsota n fun _ => (1 : ℤ), vsota n fun a : Fin 3 => if a = 0 then (-1 : ℤ) else 1] at h
  simp [Fin.sum_univ_three] at h
  exact_mod_cast h
/-- Vseh kod je 3ⁿ.
pomozno -/
theorem st_liheA (n : ℕ) : (sodeA n).card + (liheA n).card = 3 ^ n := by
  rw [sodeA, liheA, card_filter_add_card_filter_not]; simp
/-- Število kod s sodo mnogo A in liho mnogo B.
pomozno -/
theorem st_kodeAB (n : ℕ) : (4 * (kodeAB n).card : ℤ) = 3 ^ n - (-1) ^ n := by
  have h : (4 * (kodeAB n).card : ℤ) = ∑ f : Fin n → Fin 3, (∏ _i : Fin n, (1 : ℤ) + (∏ i, if f i = 0 then -1 else 1) -
      (∏ i, if f i = 1 then -1 else 1) - ∏ i, (if f i = 0 then -1 else 1) * (if f i = 1 then -1 else 1)) := by
    rw [kodeAB, card_filter]
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun f _ => ?_
    rw [prod_mul_distrib, predznak, predznak, prod_const_one]
    have h0 := sod_kaz (st f 0)
    have h1 := sod_kaz (st f 1)
    have : (1 : ℤ) + (-1) ^ st f 0 - (-1) ^ st f 1 - (-1) ^ st f 0 * (-1) ^ st f 1 =
      (1 + (-1) ^ st f 0) * (2 - (1 + (-1) ^ st f 1)) := by ring
    rw [this, ← h0, ← h1]
    by_cases a : Even (st f 0) <;> by_cases b : Even (st f 1) <;> simp [a, b]
  rw [sum_sub_distrib, sum_sub_distrib, sum_add_distrib, vsota n fun _ => (1 : ℤ),
    vsota n fun a : Fin 3 => if a = 0 then (-1 : ℤ) else 1, vsota n fun a : Fin 3 => if a = 1 then (-1 : ℤ) else 1,
    vsota n fun a : Fin 3 => (if a = 0 then (-1 : ℤ) else 1) * (if a = 1 then -1 else 1)] at h
  simp [Fin.sum_univ_three] at h
  linarith
/-- Število kod s sodo mnogo A, sodo mnogo B in vsaj enim C.
pomozno -/
theorem st_kodeABC (n : ℕ) (hn : 1 ≤ n) : (4 * (kodeABC n).card : ℤ) = 4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n := by
  have hz : ∀ f : Fin n → Fin 4, (∏ i, if f i = 2 then (0 : ℤ) else 1) = if 1 ≤ st f 2 then 0 else 1 := by
    intro f
    split_ifs with h
    · obtain ⟨i, hi⟩ := card_pos.mp h
      exact prod_eq_zero (Finset.mem_univ i) (by simp [(mem_filter.mp hi).2])
    · refine prod_eq_one fun i _ => ?_
      have : f i ≠ 2 := fun hi => h (card_pos.mpr ⟨i, by simp [hi]⟩)
      simp [this]
  let a : Fin 4 → ℤ := fun x => if x = 0 then -1 else 1
  let b : Fin 4 → ℤ := fun x => if x = 1 then -1 else 1
  let z : Fin 4 → ℤ := fun x => if x = 2 then 0 else 1
  have h : (4 * (kodeABC n).card : ℤ) = ∑ f : Fin n → Fin 4, (∏ _i : Fin n, (1 : ℤ) + ∏ i, a (f i) + ∏ i, b (f i) + ∏ i, a (f i) * b (f i)
      - ∏ i, z (f i) - ∏ i, a (f i) * z (f i) - ∏ i, b (f i) * z (f i) - ∏ i, a (f i) * b (f i) * z (f i)) := by
    rw [kodeABC, card_filter]
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun f _ => ?_
    simp only [prod_mul_distrib, prod_const_one, a, b, z]
    rw [predznak, predznak, hz]
    have h0 := sod_kaz (st f 0)
    have h1 := sod_kaz (st f 1)
    have : ∀ u v w : ℤ, 1 + u + v + u * v - w - u * w - v * w - u * v * w = (1 + u) * (1 + v) * (1 - w) := fun u v w => by ring
    rw [this, ← h0, ← h1]
    by_cases p : Even (st f 0) <;> by_cases q : Even (st f 1) <;> by_cases r : 1 ≤ st f 2 <;> simp [p, q, r]
  simp only [sum_sub_distrib, sum_add_distrib] at h
  rw [vsota n fun _ => (1 : ℤ), vsota n a, vsota n b, vsota n fun x => a x * b x, vsota n z, vsota n fun x => a x * z x,
    vsota n fun x => b x * z x, vsota n fun x => a x * b x * z x] at h
  simp [Fin.sum_univ_four, a, b, z, zero_pow (show n ≠ 0 by omega)] at h
  rw [h, pow_succ]
  ring

/-- 2 cosh x = eˣ + e⁻ˣ.
pomozno -/
theorem ch2 : 2 * ch = E 1 + E (-1) := by
  have h1 : ch + sh = E 1 := by
    unfold ch sh E
    rw [egf_add, egf_inj]
    intro n
    split_ifs <;> simp
  have h2 : E (-1) + sh = ch := by
    unfold ch sh E
    rw [egf_add, egf_inj]
    intro n
    rcases Nat.even_or_odd n with h | h
    · simp [h]
    · simp [Nat.not_even_iff_odd.mpr h, h.neg_one_pow]
  linear_combination h1 - h2
/-- Deljenje z naravnim številom.
pomozno -/
theorem del (k : ℕ) (hk : k ≠ 0) (A B : ℚ⟦X⟧) (h : (k : ℚ⟦X⟧) * A = B) : A = (1 / k : ℚ) • B := by
  subst h
  have : (k : ℚ) ≠ 0 := by exact_mod_cast hk
  rw [← nsmul_eq_mul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, one_div_mul_cancel this, one_smul]
/-- 2 sinh x = eˣ − e⁻ˣ.
pomozno -/
theorem sh2 : 2 * sh = E 1 - E (-1) := by
  have h : ch + sh = E 1 := by
    unfold ch sh E
    rw [egf_add, egf_inj]
    intro n
    split_ifs <;> simp
  linear_combination 2 * h - ch2
/-- Potence eksponentne funkcije.
pomozno -/
theorem Ee : E 1 * E 1 = E 2 ∧ E 1 * E 2 = E 3 ∧ E (-1) * E 2 = E 1 ∧ E 1 * E (-1) = 1 ∧ E (-1) * E (-1) = E (-2) ∧
    E 1 * E (-2) = E (-1) ∧ E 2 * E 2 = E 4 ∧ E (-2) * E 2 = 1 ∧ E (-2) * E 1 = E (-1) := by
  simp only [E_mul, ← E_zero]
  norm_num

/-! ## Uganka -/

/-- Uganka po primerih: 0, 2 ali 4 znaki A.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#uganka-rocno
besedilo: »Ročno gre po primerih. Brez A je kod $2^4 = 16$. Z dvema A izberemo njuni mesti na $\binom{4}{2} = 6$ načinov, preostali mesti zapolnimo z B ali C na $2^2 = 4$ načine, kar da $24$ kod. S štirimi A je koda ena sama. Skupaj $41$.« -/
theorem uganka_rocno : (univ.filter fun f : Fin 4 → Fin 3 => st f 0 = 0).card = 2 ^ 4 ∧ 2 ^ 4 = 16 ∧
    (powersetCard 2 (univ : Finset (Fin 4))).card = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 ∧ 2 ^ 2 = 4 ∧
    (univ.filter fun f : Fin 4 → Fin 3 => st f 0 = 2).card = 6 * 4 ∧ 6 * 4 = 24 ∧
    (univ.filter fun f : Fin 4 → Fin 3 => st f 0 = 4).card = 1 ∧ (sodeA 4).card = 41 ∧ 16 + 24 + 1 = 41 := by
  decide +kernel

/-- Uganka: formula (3ⁿ + 1)/2; pri n = 10 je 6 primerov (sodo število A), pri n = 100 jih je 51.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#uganka-formula
besedilo: »Pri dolžini $10$ bi bilo primerov šest, pri dolžini $100$ pa enainpetdeset. Obstaja krajša pot: vse odgovore hkrati zapakiramo v eno funkcijo in dobimo formulo $\frac{3^n + 1}{2}$. Za $n = 10$ to da $29\,525$ kod brez enega samega primera.« -/
theorem uganka_formula : (∀ n, (sodeA n).card = (3 ^ n + 1) / 2) ∧ (sodeA 10).card = 29525 ∧
    ((range 11).filter Even).card = 6 ∧ ((range 101).filter Even).card = 51 := by
  have h : ∀ n, (sodeA n).card = (3 ^ n + 1) / 2 := fun n => by have := st_sodeA n; omega
  exact ⟨h, by rw [h]; norm_num, by decide +kernel, by decide +kernel⟩

/-! ## Navadna in eksponentna rodovna funkcija -/

/-- Navadna rodovna funkcija: koeficient pri xⁿ je aₙ; vrsta je s koeficienti določena.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#navadna
besedilo: »$$A(x) = \sum_{n \ge 0} a_n x^n.$$« -/
theorem navadna (a : ℕ → ℚ) : (∀ n, coeff (R := ℚ) n (mk a) = a n) ∧ ∀ F : ℚ⟦X⟧, (∀ n, coeff (R := ℚ) n F = a n) → F = mk a :=
  ⟨fun n => coeff_mk n a, fun F h => by ext n; rw [h, coeff_mk]⟩

example := (navadna fun _ => 1).2 (mk fun _ => 1) fun n => coeff_mk n _

/-- Enicam pripada 1/(1 − x), inverz vrste 1 − x.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#enice
besedilo: »Zaporedju samih enic pripada $\frac{1}{1-x}$. Bistvo je produkt:« -/
theorem enice : (mk fun _ => (1 : ℚ)) * (1 - X) = 1 ∧ (mk fun _ => (1 : ℚ)) = (1 - X)⁻¹ := by
  have h : (mk fun _ => (1 : ℚ)) * (1 - X) = 1 := mk_one_mul_one_sub_eq_one ℚ
  exact ⟨h, (PowerSeries.eq_inv_iff_mul_eq_one (by simp)).mpr h⟩

/-- Produkt navadnih rodovnih funkcij je konvolucija.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#konvolucija
besedilo: »$$A(x)B(x) = \sum_{n} \Big(\sum_{k=0}^{n} a_k b_{n-k}\Big) x^n.$$« -/
theorem konvolucija (a b : ℕ → ℚ) : mk a * mk b = mk fun n => ∑ k ∈ range (n + 1), a k * b (n - k) := by
  ext n
  rw [coeff_mul, coeff_mk, Nat.sum_antidiagonal_eq_sum_range_succ fun i j => coeff (R := ℚ) i (mk a) * coeff (R := ℚ) j (mk b)]
  simp

/-- n enakih rezervoarjev v dva modula: n + 1 načinov.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#rezervoarji
besedilo: »Vsak modul dobi poljubno mnogo rezervoarjev na en način, to je $\frac{1}{1-x}$, zato produkt $\frac{1}{(1-x)^2}$ da $n+1$ načinov.« -/
theorem rezervoarji (n : ℕ) : coeff (R := ℚ) n (((1 - X)⁻¹ : ℚ⟦X⟧) ^ 2) = n + 1 ∧ (antidiagonal n).card = n + 1 := by
  rw [← enice.2, sq, konvolucija, coeff_mk]
  simp

/-- Eksponentna rodovna funkcija.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#eksponentna
besedilo: »$$\hat A(x) = \sum_{n \ge 0} a_n \frac{x^n}{n!}.$$« -/
theorem eksponentna (a : ℕ → ℚ) : ∀ n, coeff (R := ℚ) n (egf a) = a n / n ! ∧ a n = n ! * coeff (R := ℚ) n (egf a) := fun n => by
  rw [egf_k]
  exact ⟨rfl, by have := fz n; field_simp⟩

/-- Koeficient produkta pri xⁿ/n! je binomska konvolucija.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#binomska-konvolucija
besedilo: »$$\sum_{k=0}^{n} \frac{n!}{k!\,(n-k)!}\, a_k b_{n-k} = \sum_{k=0}^{n} \binom{n}{k} a_k b_{n-k}.$$« -/
theorem binomska_konvolucija (a b : ℕ → ℚ) (n : ℕ) :
    n ! * coeff (R := ℚ) n (egf a * egf b) = ∑ k ∈ range (n + 1), (n ! : ℚ) / (k ! * (n - k)!) * a k * b (n - k) ∧
    ∑ k ∈ range (n + 1), (n ! : ℚ) / (k ! * (n - k)!) * a k * b (n - k) =
      ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) := by
  have h : ∑ k ∈ range (n + 1), (n ! : ℚ) / (k ! * (n - k)!) * a k * b (n - k) =
      ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) :=
    sum_congr rfl fun k hk => by rw [Nat.cast_choose ℚ (Nat.lt_succ_iff.mp (mem_range.mp hk))]
  refine ⟨?_, h⟩
  rw [h, egf_mul, egf_k, mul_div_cancel₀ _ (fz n)]

/-- Tabela, vrsta za aₙ = 1; e^x je Mathlibova vrsta `exp`.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#tabela-enice
besedilo: »| $a_n = 1$ | $\frac{1}{1-x}$ | $e^x$ |« -/
theorem tabela_enice : (mk fun _ => (1 : ℚ)) = (1 - X)⁻¹ ∧ (egf fun _ => 1) = E 1 ∧ E 1 = PowerSeries.exp ℚ := by
  refine ⟨enice.2, by unfold E; simp, ?_⟩
  ext n
  rw [E, egf_k, coeff_exp]; simp

/-- Tabela, produkt.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#tabela-produkt
besedilo: »| produkt | $\sum a_k b_{n-k}$ | $\sum \binom{n}{k} a_k b_{n-k}$ |« -/
theorem tabela_produkt (a b : ℕ → ℚ) (n : ℕ) : coeff (R := ℚ) n (mk a * mk b) = ∑ k ∈ range (n + 1), a k * b (n - k) ∧
    n ! * coeff (R := ℚ) n (egf a * egf b) = ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) :=
  ⟨by rw [konvolucija, coeff_mk], (binomska_konvolucija a b n).1.trans (binomska_konvolucija a b n).2⟩

/-- Tabela, branje aₙ.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#tabela-branje
besedilo: »| branje $a_n$ | koeficient pri $x^n$ | $n! \cdot$ koeficient pri $x^n$ |« -/
theorem tabela_branje (a : ℕ → ℚ) (n : ℕ) : a n = coeff (R := ℚ) n (mk a) ∧ a n = n ! * coeff (R := ℚ) n (egf a) :=
  ⟨(coeff_mk n a).symm, (eksponentna a n).2⟩

/-- Rešitev uganke: del z A je cosh x, ostala mesta e^{2x}.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#uganka-dela
besedilo: »**Rešitev uganke.** Del z A ima sodo mnogo mest, ki jih zapolnimo na en sam način: $1 + \frac{x^2}{2!} + \frac{x^4}{4!} + \dots = \cosh x = \frac{e^x + e^{-x}}{2}$. Na vsakem ostalem mestu je B ali C, torej $2^m$ možnosti: $\sum 2^m \frac{x^m}{m!} = e^{2x}$. Produkt:« -/
theorem uganka_dela : (∀ n, n ! * coeff (R := ℚ) n ch = if Even n then 1 else 0) ∧ ch = (1 / 2 : ℚ) • (E 1 + E (-1)) ∧
    (∀ m : ℕ, Fintype.card (Fin m → Fin 2) = 2 ^ m) ∧ (egf fun m => 2 ^ m) = E 2 :=
  ⟨fun n => (eksponentna _ n).2.symm, ch_sh.1, fun m => by simp, rfl⟩

/-- Rešitev uganke: produkt.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#uganka-produkt
besedilo: »$$\frac{e^x + e^{-x}}{2}\, e^{2x} = \frac{e^{3x} + e^{x}}{2}.$$« -/
theorem uganka_produkt : ((1 / 2 : ℚ) • (E 1 + E (-1))) * E 2 = (1 / 2 : ℚ) • (E 3 + E 1) := by
  rw [← ch_sh.1]
  refine del 2 two_ne_zero _ _ ?_
  push_cast
  linear_combination E 2 * ch2 + Ee.2.1 + Ee.2.2.1

/-- Rodovna funkcija kod s sodo mnogo A je ta produkt; aₙ = (3ⁿ + 1)/2, a₄ = 41.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#uganka-resitev
besedilo: »Ker je $e^{cx} = \sum c^n \frac{x^n}{n!}$, preberemo $a_n = \frac{3^n + 1}{2}$. Za $n = 4$ dobimo $41$, kot pri ročnem štetju.« -/
theorem uganka_resitev : (∀ (c : ℚ) (n : ℕ), coeff (R := ℚ) n (E c) = c ^ n / n !) ∧
    (egf fun n => ((sodeA n).card : ℚ)) = (1 / 2 : ℚ) • (E 3 + E 1) ∧
    (∀ n, ((sodeA n).card : ℚ) = (3 ^ n + 1) / 2) ∧ (sodeA 4).card = 41 := by
  have h : ∀ n, ((sodeA n).card : ℚ) = (3 ^ n + 1) / 2 := fun n => by
    have : (2 * (sodeA n).card : ℚ) = 3 ^ n + 1 := by exact_mod_cast st_sodeA n
    linarith
  refine ⟨fun c n => egf_k _ n, ?_, h, uganka_rocno.2.2.2.2.2.2.2.2.1⟩
  unfold E
  rw [egf_add, egf_smul, egf_inj]
  intro n
  rw [h, one_pow]; ring

/-- Liho mnogo A.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#liho-a
besedilo: »Liho mnogo: $x + \frac{x^3}{3!} + \dots = \sinh x = \frac{e^x - e^{-x}}{2}$. Produkt z $e^{2x}$ je $\frac{e^{3x} - e^x}{2}$, torej $a_n = \frac{3^n - 1}{2}$ in $a_4 = 40$. Kontrola: $41 + 40 = 81 = 3^4$, vse kode.« -/
theorem liho_a : (∀ n, n ! * coeff (R := ℚ) n sh = if Even n then 0 else 1) ∧ sh = (1 / 2 : ℚ) • (E 1 - E (-1)) ∧
    sh * E 2 = (1 / 2 : ℚ) • (E 3 - E 1) ∧ (egf fun n => ((liheA n).card : ℚ)) = sh * E 2 ∧
    (∀ n, ((liheA n).card : ℚ) = (3 ^ n - 1) / 2) ∧ (liheA 4).card = 40 ∧ 41 + 40 = 81 ∧ 81 = 3 ^ 4 := by
  have h : ∀ n, ((liheA n).card : ℚ) = (3 ^ n - 1) / 2 := fun n => by
    have h1 : (2 * (sodeA n).card : ℚ) = 3 ^ n + 1 := by exact_mod_cast st_sodeA n
    have h2 : ((sodeA n).card + (liheA n).card : ℚ) = 3 ^ n := by exact_mod_cast st_liheA n
    linarith
  have h2 : sh * E 2 = (1 / 2 : ℚ) • (E 3 - E 1) := by
    refine del 2 two_ne_zero _ _ ?_
    push_cast
    linear_combination E 2 * sh2 + Ee.2.1 - Ee.2.2.1
  refine ⟨fun n => (eksponentna _ n).2.symm, ch_sh.2, h2, ?_, h, by decide +kernel, by norm_num, by norm_num⟩
  rw [h2]
  ext n
  rw [egf_k, h, coeff_smul, map_sub, E, E, egf_k, egf_k, smul_eq_mul, one_pow]
  ring

/-! ## Catalanova števila -/

/-- Leta dolžine n: vsi seznami dvigov (true) in spustov (false). -/
@[expose] def vsi : ℕ → List (List Bool)
  | 0 => [[]]
  | n + 1 => (vsi n).map (true :: ·) ++ (vsi n).map (false :: ·)
/-- Višine med letom, z začetno vred. -/
@[expose] def visine : ℤ → List Bool → List ℤ
  | h, [] => [h]
  | h, true :: l => h :: visine (h + 1) l
  | h, false :: l => h :: visine (h - 1) l
/-- Profili leta dolžine 2n: nikoli pod tlemi, na koncu na tleh. -/
@[expose] def leti (n : ℕ) : List (List Bool) :=
  (vsi (2 * n)).filter fun l => (visine 0 l).all (0 ≤ ·) && (visine 0 l).getLast? == some 0

/-- V `vsi n` so natanko seznami dolžine n.
pomozno -/
theorem vsi_mem (n : ℕ) (l : List Bool) : l ∈ vsi n ↔ l.length = n := by
  induction n generalizing l with
  | zero => simp [vsi]
  | succ n ih =>
    rcases l with _ | ⟨b, l⟩
    · simp [vsi]
    · cases b <;> simp [vsi, ih]

/-- Vrednosti Catalanovih števil.
pomozno -/
theorem cv : catalan 4 = 14 ∧ catalan 5 = 42 ∧ catalan 6 = 132 ∧ catalan 7 = 429 ∧ catalan 10 = 16796 := by
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom]
  decide +kernel

/-- Dyckova pot dolžine 2n ima n dvigov in n spustov in ne gre pod tla; takih je Cₙ, za n = 3 pet.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#dyck
besedilo: »Tak profil dolžine $2n$ je **Dyckova pot** z $n$ dvigi (G) in $n$ spusti (D). Njihovo število je **Catalanovo število** $C_n$. Za $n = 3$ je poti pet:« -/
theorem dyck (n : ℕ) : (∀ p : DyckWord, p.semilength = n → p.toList.length = 2 * n ∧ p.toList.count .U = n ∧
      p.toList.count .D = n ∧ ∀ i, (p.toList.take i).count .D ≤ (p.toList.take i).count .U) ∧
    Fintype.card {p : DyckWord // p.semilength = n} = catalan n ∧ catalan 3 = 5 := by
  refine ⟨fun p h => ⟨?_, h, ?_, p.count_D_le_count_U⟩, DyckWord.card_dyckWord_semilength_eq_catalan n, catalan_three⟩
  · rw [← p.two_mul_semilength_eq_length, h]
  · rw [← p.semilength_eq_count_D, h]

example := (dyck 0).1 0 rfl

/-- Pet poti za n = 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#dyck-tri
besedilo: »GDGDGD, GDGGDD, GGDDGD, GGDGDD, GGGDDD.« -/
theorem dyck_tri : (leti 3).length = 5 ∧ ∀ l ∈ ([[true, false, true, false, true, false], [true, false, true, true, false, false],
    [true, true, false, false, true, false], [true, true, false, true, false, false],
    [true, true, true, false, false, false]] : List (List Bool)), l ∈ leti 3 := by decide +kernel

example := dyck_tri.2 _ (.head _)

/-- Prva vrnitev na tla: vsaka neprazna pot je na en sam način G P₁ D P₂.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#prva-vrnitev
besedilo: »Vsako neprazno pot razbijemo pri **prvi vrnitvi na tla**: pot $= $ G $P_1$ D $P_2$. Del $P_1$ ima $k$ dvigov in leži en nivo višje, $P_2$ ima preostalih $n-1-k$.« -/
theorem prva_vrnitev (p : DyckWord) (hp : p ≠ 0) : (∃! q : DyckWord × DyckWord, q.1.nest + q.2 = p) ∧
    ∃ P₁ P₂ : DyckWord, p.toList = .U :: P₁.toList ++ .D :: P₂.toList ∧
      P₂.semilength = p.semilength - 1 - P₁.semilength ∧ P₁.semilength ≤ p.semilength - 1 := by
  have h := p.nest_insidePart_add_outsidePart hp
  have hs := congrArg DyckWord.semilength h
  rw [DyckWord.semilength_add, DyckWord.semilength_nest] at hs
  refine ⟨⟨(p.insidePart, p.outsidePart), h, ?_⟩, p.insidePart, p.outsidePart, ?_, by omega, by omega⟩
  · rintro ⟨a, b⟩ hab
    have hab : a.nest + b = p := hab
    rw [← hab, DyckWord.insidePart_add DyckWord.nest_ne_zero, DyckWord.outsidePart_add DyckWord.nest_ne_zero, DyckWord.insidePart_nest,
      DyckWord.outsidePart_nest, zero_add]
  · conv_lhs => rw [← h]
    change (([DyckStep.U] ++ p.insidePart.toList ++ [DyckStep.D]) ++ p.outsidePart.toList) = _
    simp

example := prva_vrnitev (DyckWord.nest 0) DyckWord.nest_ne_zero

/-- Rekurzija.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#rekurzija
besedilo: »$$C_n = \sum_{k=0}^{n-1} C_k\, C_{n-1-k}, \qquad C_0 = 1.$$« -/
theorem rekurzija : (∀ n, 1 ≤ n → catalan n = ∑ k ∈ range n, catalan k * catalan (n - 1 - k)) ∧ catalan 0 = 1 := by
  refine ⟨fun n hn => ?_, catalan_zero⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [catalan_succ', Nat.sum_antidiagonal_eq_sum_range_succ fun x y => catalan x * catalan y]
  rfl

example := rekurzija.1 1 le_rfl

/-- C(x) = 1 + x C(x)², in to je edina taka potenčna vrsta.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#enacba-c
besedilo: »V jeziku rodovnih funkcij: $C(x) = 1 + x\,C(x)^2$.« -/
theorem enacba_c : Cv = 1 + X * Cv ^ 2 ∧ ∀ F : ℚ⟦X⟧, F = 1 + X * F ^ 2 ↔ F = Cv := by
  have h : Cv = 1 + X * Cv ^ 2 := by
    ext n
    rcases n with _ | n
    · simp [Cv]
    · rw [map_add, coeff_succ_X_mul, coeff_one, ite_eq_right (Nat.succ_ne_zero n), zero_add, sq, coeff_mul, Cv, coeff_mk, catalan_succ']
      push_cast
      exact sum_congr rfl fun _ _ => by rw [coeff_mk, coeff_mk]
  refine ⟨h, fun F => ⟨fun hF => ?_, fun hF => hF ▸ h⟩⟩
  have h1 : (F - Cv) * (1 - X * (F + Cv)) = 0 := by linear_combination hF - h
  rcases mul_eq_zero.mp h1 with h2 | h2
  · exact sub_eq_zero.mp h2
  · have := congrArg (coeff (R := ℚ) 0) h2
    simp at this

/-- √(1 − 4x) kot formalna potenčna vrsta. -/
@[expose] noncomputable def koren : ℚ⟦X⟧ := 1 - 2 * X * Cv

/-- `koren` je edina vrsta s kvadratom 1 − 4x in konstantnim členom 1.
pomozno -/
theorem koren_en : koren ^ 2 = 1 - 4 * X ∧ coeff (R := ℚ) 0 koren = 1 ∧ ∀ F : ℚ⟦X⟧, F ^ 2 = 1 - 4 * X → coeff (R := ℚ) 0 F = 1 → F = koren := by
  have h : koren ^ 2 = 1 - 4 * X := by unfold koren; linear_combination -4 * X * enacba_c.1
  have h0 : coeff (R := ℚ) 0 koren = 1 := by simp [koren, mul_assoc]
  refine ⟨h, h0, fun F hF hF0 => ?_⟩
  have h1 : (F - koren) * (F + koren) = 0 := by linear_combination hF - h
  rcases mul_eq_zero.mp h1 with h2 | h2
  · exact sub_eq_zero.mp h2
  · have := congrArg (coeff (R := ℚ) 0) h2
    rw [map_add, hF0, h0] at this
    norm_num at this

/-- C(x) = (1 − √(1 − 4x))/(2x), zapisano brez deljenja z x.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#zakljucena-c
besedilo: »$$C(x) = \frac{1 - \sqrt{1 - 4x}}{2x}.$$« -/
theorem zakljucena_c : 2 * X * Cv = 1 - koren ∧ koren ^ 2 = 1 - 4 * X ∧ ∀ F : ℚ⟦X⟧, 2 * X * F = 1 - koren ↔ F = Cv := by
  have h : 2 * X * Cv = 1 - koren := by unfold koren; ring
  refine ⟨h, koren_en.1, fun F => ⟨fun hF => ?_, fun hF => hF ▸ h⟩⟩
  have h1 := del 2 two_ne_zero (X * F) (1 - koren) (by push_cast; rw [← hF]; ring)
  have h2 := del 2 two_ne_zero (X * Cv) (1 - koren) (by push_cast; rw [← h]; ring)
  exact mul_left_cancel₀ X_ne_zero (h1.trans h2.symm)

/-- Predznak: s plusom ni potenčne vrste (števec se začne z 2), z minusom je števec 2x + … in C(0) = 1.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#predznak-korena
besedilo: »Pri $x \to 0$ je števec s plusom blizu $2$, ulomek pa raste kot $\frac{1}{x}$. To ni potenčna vrsta. Z minusom je števec $2x + \dots$ in $C(0) = 1 = C_0$, kot mora biti.« -/
theorem predznak_korena : coeff (R := ℚ) 0 (1 + koren) = 2 ∧ (¬ ∃ F : ℚ⟦X⟧, 2 * X * F = 1 + koren) ∧
    coeff (R := ℚ) 0 (1 - koren) = 0 ∧ coeff (R := ℚ) 1 (1 - koren) = 2 ∧ coeff (R := ℚ) 0 Cv = 1 ∧ 1 = catalan 0 := by
  have h0 : coeff (R := ℚ) 0 (1 + koren) = 2 := by rw [map_add, koren_en.2.1, coeff_one]; norm_num
  have h1 : ∀ F : ℚ⟦X⟧, coeff (R := ℚ) 0 (2 * X * F) = 0 := fun F => by simp [mul_assoc]
  refine ⟨h0, fun ⟨F, hF⟩ => ?_, by rw [← zakljucena_c.1, h1], ?_, by simp [Cv], by simp⟩
  · have := h1 F
    rw [hF, h0] at this
    norm_num at this
  · rw [← zakljucena_c.1, show 2 * X * Cv = X * (Cv + Cv) by ring, coeff_succ_X_mul]
    simp [Cv]; norm_num

/-- Zaključena oblika.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#zakljucena-oblika
besedilo: »$$C_n = \frac{1}{n+1}\binom{2n}{n}.$$« -/
theorem zakljucena_oblika (n : ℕ) : (catalan n : ℚ) = 1 / (n + 1) * (2 * n).choose n := by
  have h : ((n + 1) * catalan n : ℚ) = (2 * n).choose n := by exact_mod_cast succ_mul_catalan_eq_centralBinom n
  rw [← h]
  field_simp

/-- Prva Catalanova števila.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#prva-stevila
besedilo: »Prva števila: $1, 1, 2, 5, 14, 42, 132, 429$.« -/
theorem prva_stevila : (List.range 8).map catalan = [1, 1, 2, 5, 14, 42, 132, 429] := by
  simp [List.range_succ, cv, catalan_two, catalan_three]

/-! ## Primer 1 -/

/-- Formula in kontrola.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1-formula
besedilo: »$C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$, kontrola $C_n = \dfrac{1}{n+1}\dbinom{2n}{n}$« -/
theorem primer1_formula (n : ℕ) (hn : 1 ≤ n) : catalan n = ∑ k ∈ range n, catalan k * catalan (n - 1 - k) ∧
    (catalan n : ℚ) = 1 / (n + 1) * (2 * n).choose n := ⟨rekurzija.1 n hn, zakljucena_oblika n⟩

example := primer1_formula 4 (by norm_num)

/-- Primer 1, korak 1: 8-minutni let ima 4 dvige in 4 spuste.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1-n
besedilo: »Dvigov je toliko kot spustov, zato $n = 4$.« -/
theorem primer1_n (p : DyckWord) (h : p.toList.length = 8) : p.toList.count .U = p.toList.count .D ∧ p.semilength = 4 := by
  have := p.two_mul_semilength_eq_length
  exact ⟨p.count_U_eq_count_D, by omega⟩

example := primer1_n (DyckWord.nest (DyckWord.nest (DyckWord.nest (DyckWord.nest 0)))) rfl

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1-razbitje
besedilo: »Razbijemo pri prvi vrnitvi na tla: $C_4 = C_0C_3 + C_1C_2 + C_2C_1 + C_3C_0$.« -/
theorem primer1_razbitje : catalan 4 = catalan 0 * catalan 3 + catalan 1 * catalan 2 + catalan 2 * catalan 1 +
    catalan 3 * catalan 0 := by
  rw [rekurzija.1 4 (by norm_num)]; simp [sum_range_succ]

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1-racun
besedilo: »Vstavimo: $1 \cdot 5 + 1 \cdot 2 + 2 \cdot 1 + 5 \cdot 1 = 14$.« -/
theorem primer1_racun : 1 * 5 + 1 * 2 + 2 * 1 + 5 * 1 = 14 ∧ catalan 4 = 1 * 5 + 1 * 2 + 2 * 1 + 5 * 1 :=
  ⟨by norm_num, by rw [primer1_razbitje]; simp [catalan_two, catalan_three]⟩

/-- Primer 1, korak 4.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1-kontrola
besedilo: »Kontrola z zaključeno obliko: $\binom{8}{4} = 70$ in $\dfrac{70}{5} = 14$.« -/
theorem primer1_kontrola : Nat.choose 8 4 = 70 ∧ 70 / 5 = 14 ∧ 5 * 14 = 70 := by decide

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-1
besedilo: »Odgovor: raketa ima $14$ možnih profilov leta.« -/
theorem primer1 : Fintype.card {p : DyckWord // p.semilength = 4} = 14 ∧ (leti 4).length = 14 :=
  ⟨by rw [(dyck 4).2.1, cv.1], by decide +kernel⟩

/-! ## Primer 2 -/

/-- Primer 2, formula: gradniki.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-formula
besedilo: »Eksponentne rodovne funkcije: sodo $\to \cosh x$, liho $\to \sinh x$, poljubno $\to e^x$; $a_n = n! \cdot [x^n]$ produkta« -/
theorem primer2_formula (a : ℕ → ℚ) (n : ℕ) : n ! * coeff (R := ℚ) n ch = (if Even n then 1 else 0) ∧
    n ! * coeff (R := ℚ) n sh = (if Even n then 0 else 1) ∧ n ! * coeff (R := ℚ) n (E 1) = 1 ∧ a n = n ! * coeff (R := ℚ) n (egf a) :=
  ⟨(eksponentna _ n).2.symm, (eksponentna _ n).2.symm, by have := (eksponentna (fun n => 1 ^ n) n).2; rw [one_pow] at this; exact this.symm,
    (eksponentna a n).2⟩

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-prva-dva
besedilo: »Prva dva faktorja: $\frac{(e^x + e^{-x})(e^x - e^{-x})}{4} = \frac{e^{2x} - e^{-2x}}{4}$.« -/
theorem primer2_prva_dva : ch * sh = (1 / 4 : ℚ) • ((E 1 + E (-1)) * (E 1 - E (-1))) ∧
    (E 1 + E (-1)) * (E 1 - E (-1)) = E 2 - E (-2) := by
  refine ⟨del 4 (by norm_num) _ _ ?_, ?_⟩
  · push_cast
    rw [← ch2, ← sh2]; ring
  · linear_combination Ee.1 - Ee.2.2.2.2.1

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-produkt
besedilo: »Pomnožimo z $e^x$: $\frac{e^{3x} - e^{-x}}{4}$.« -/
theorem primer2_produkt : ch * sh * E 1 = (1 / 4 : ℚ) • (E 3 - E (-1)) := by
  refine del 4 (by norm_num) _ _ ?_
  have h : 4 * (ch * sh) = E 2 - E (-2) := by rw [← primer2_prva_dva.2, ← ch2, ← sh2]; ring
  push_cast
  linear_combination E 1 * h + Ee.2.1 - Ee.2.2.2.2.2.2.2.2

/-- Primer 2, korak 1: rodovna funkcija kod je cosh x · sinh x · eˣ.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-rodovna
besedilo: »Mesta so označena, zato množimo eksponentne funkcije: $\cosh x \cdot \sinh x \cdot e^x$.« -/
theorem primer2_rodovna : (egf fun n => ((kodeAB n).card : ℚ)) = ch * sh * E 1 := by
  rw [primer2_produkt]
  ext n
  have h : (4 * (kodeAB n).card : ℚ) = 3 ^ n - (-1) ^ n := by exact_mod_cast st_kodeAB n
  rw [egf_k, coeff_smul, map_sub, E, E, egf_k, egf_k, smul_eq_mul, ← sub_div, ← h]
  ring

/-- Primer 2, korak 4.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-an
besedilo: »Preberemo $a_n = \frac{3^n - (-1)^n}{4}$, ker $e^{cx}$ prispeva $c^n$.« -/
theorem primer2_an (n : ℕ) : ((kodeAB n).card : ℚ) = (3 ^ n - (-1) ^ n) / 4 ∧ ∀ c : ℚ, n ! * coeff (R := ℚ) n (E c) = c ^ n := by
  have h : (4 * (kodeAB n).card : ℚ) = 3 ^ n - (-1) ^ n := by exact_mod_cast st_kodeAB n
  exact ⟨by linarith, fun c => (eksponentna _ n).2.symm⟩

/-- Primer 2, korak 5.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-kontrola
besedilo: »Kontrola pri $n = 1$: $\frac{3 + 1}{4} = 1$, edina koda je »B«. Formula je smiselna.« -/
theorem primer2_kontrola : (3 + 1) / 4 = 1 ∧ kodeAB 1 = {fun _ => 1} := by decide +kernel

/-- Primer 2, korak 6.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-2-n6
besedilo: »Za $n = 6$: $\dfrac{729 - 1}{4} = 182$.« -/
theorem primer2_n6 : 3 ^ 6 = 729 ∧ (729 - 1) / 4 = 182 ∧ 4 * 182 = 729 - 1 ∧ (kodeAB 6).card = (729 - 1) / 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  have := st_kodeAB 6
  norm_num at this
  omega

/-! ## Primer 3 -/

/-- Vse razdelitve seznama oseb v pare (prva oseba izbere par, nato ostale). -/
@[expose] def pari : ℕ → List ℕ → List (List (ℕ × ℕ))
  | k + 1, a :: l => l.flatMap fun b => (pari k (l.erase b)).map ((a, b) :: ·)
  | _, _ => [[]]
/-- Roki (tetivi) se križata. -/
@[expose] def krizaSe (p q : ℕ × ℕ) : Bool := (p.1 < q.1 && q.1 < p.2 && p.2 < q.2) || (q.1 < p.1 && p.1 < q.2 && q.2 < p.2)
/-- Nekrižna rokovanja 2n oseb 0, …, 2n − 1 na krogu. -/
@[expose] def rokovanja (n : ℕ) : List (List (ℕ × ℕ)) :=
  (pari n (List.range (2 * n))).filter fun r => r.all fun p => r.all fun q => !krizaSe p q

/-- Primer 3, formula: rokovanja zadoščajo isti rekurziji (preverjeno do n = 5).
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3-formula
besedilo: »Ista rekurzija kot pri Dyckovih poteh: $C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$« -/
theorem primer3_formula : (∀ n, 1 ≤ n → catalan n = ∑ k ∈ range n, catalan k * catalan (n - 1 - k)) ∧
    (List.range 6).map (fun n => (rokovanja n).length) = (List.range 6).map catalan := by
  refine ⟨rekurzija.1, ?_⟩
  rw [show (List.range 6).map catalan = [1, 1, 2, 5, 14, 42] by simp [List.range_succ, cv, catalan_two, catalan_three]]
  decide +kernel

example := primer3_formula.1 5 (by norm_num)

/-- Primer 3, korak 2: na vsaki strani para (0, b) je sodo mnogo oseb; če je na eni k parov, je na drugi 4 − k.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3-strani
besedilo: »Na vsaki strani mora biti sodo mnogo ljudi, sicer bi kdo ostal brez para. Par astronavta $1$ porabi dve osebi, ostane jih $8$, torej $4$ pari. Če je na eni strani $k$ parov, je na drugi $4 - k$.« -/
theorem primer3_strani : (∀ r ∈ rokovanja 5, ∃ k ≤ 4, (0, 2 * k + 1) ∈ r ∧ (r.filter fun p => 0 < p.1 && p.2 < 2 * k + 1).length = k ∧
      (r.filter fun p => 2 * k + 1 < p.1).length = 4 - k) ∧ 10 - 2 = 8 ∧ 8 = 2 * 4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  have h : (rokovanja 5).all (fun r => (List.range 5).any fun k => r.contains (0, 2 * k + 1) &&
      ((r.filter fun p => 0 < p.1 && p.2 < 2 * k + 1).length == k) && ((r.filter fun p => 2 * k + 1 < p.1).length == 4 - k)) = true := by
    decide +kernel
  intro r hr
  have h1 := List.all_eq_true.mp h r hr
  simp only [List.any_eq_true, List.mem_range, Bool.and_eq_true, List.contains_iff_mem, beq_iff_eq] at h1
  obtain ⟨k, hk, ⟨h1, h2⟩, h3⟩ := h1
  exact ⟨k, by omega, h1, h2, h3⟩

example := primer3_strani.1 [(0, 1), (2, 3), (4, 5), (6, 7), (8, 9)] (by decide +kernel)

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3-vsota
besedilo: »Vsaka stran je spet enaka naloga, zato je število razdelitev $\sum_{k=0}^{4} C_k C_{4-k} = C_5$.« -/
theorem primer3_vsota : ∑ k ∈ range 5, catalan k * catalan (4 - k) = catalan 5 ∧ (rokovanja 5).length = catalan 5 :=
  ⟨(rekurzija.1 5 (by norm_num)).symm, by rw [cv.2.1]; decide +kernel⟩

/-- Primer 3, korak 4.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3-racun
besedilo: »Izračun: $1 \cdot 14 + 1 \cdot 5 + 2 \cdot 2 + 5 \cdot 1 + 14 \cdot 1 = 42$.« -/
theorem primer3_racun : 1 * 14 + 1 * 5 + 2 * 2 + 5 * 1 + 14 * 1 = 42 ∧
    catalan 5 = 1 * 14 + 1 * 5 + 2 * 2 + 5 * 1 + 14 * 1 :=
  ⟨by norm_num, by rw [cv.2.1]⟩

/-- Primer 3, korak 5.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3-kontrola
besedilo: »Kontrola: $\binom{10}{5} = 252$ in $\dfrac{252}{6} = 42$.« -/
theorem primer3_kontrola : Nat.choose 10 5 = 252 ∧ 252 / 6 = 42 ∧ 6 * 42 = 252 := by decide

/-- Primer 3, odgovor: med vsemi 945 razdelitvami v pare je nekrižnih 42.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-3
besedilo: »Odgovor: astronavti se lahko razdelijo na $42$ načinov.« -/
theorem primer3 : (pari 5 (List.range 10)).length = 9 * 7 * 5 * 3 * 1 ∧ (rokovanja 5).length = 42 := by decide +kernel

/-! ## Primer 4 -/

/-- Razporeditve n satelitov na dve orbiti, na vsaki vsaj eden. -/
@[expose] def orbiti (n : ℕ) : Finset (Fin n → Fin 2) := univ.filter Function.Surjective

/-- Število razporeditev z obema orbitama.
pomozno -/
theorem st_orbiti (n : ℕ) (hn : 1 ≤ n) : (orbiti n).card = 2 ^ n - 2 := by
  have h : (orbiti n)ᶜ = {fun _ => 0, fun _ => 1} := by
    ext f
    simp only [orbiti, mem_compl, mem_filter, Finset.mem_univ, true_and, mem_insert, mem_singleton]
    constructor
    · intro h
      by_contra hc
      push Not at hc
      apply h
      have two : ∀ x : Fin 2, x = 0 ∨ x = 1 := by decide
      have h0 : ∃ i, f i ≠ 0 := by by_contra h; push Not at h; exact hc.1 (funext h)
      have h1 : ∃ i, f i ≠ 1 := by by_contra h; push Not at h; exact hc.2 (funext h)
      obtain ⟨i, hi⟩ := h0
      obtain ⟨j, hj⟩ := h1
      intro x
      rcases two x with rfl | rfl
      · exact ⟨j, (two _).resolve_right hj⟩
      · exact ⟨i, (two _).resolve_left hi⟩
    · rintro (rfl | rfl) h
      · obtain ⟨i, hi⟩ := h 1; exact absurd hi (by simp)
      · obtain ⟨i, hi⟩ := h 0; exact absurd hi (by simp)
  have h2 : ((orbiti n)ᶜ).card = 2 := by
    rw [h, card_pair]
    intro h
    exact absurd (congrFun h ⟨0, hn⟩) (by decide)
  rw [card_compl] at h2
  have h3 : (orbiti n).card ≤ 2 ^ n := by simpa using (orbiti n).card_le_univ
  simp at h2
  omega

/-- Primer 4, formula: neprazna množica označenih objektov.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-4-formula
besedilo: »Neprazna množica označenih objektov: $e^x - 1$; dve orbiti: $(e^x - 1)^2$« -/
theorem primer4_formula : (egf fun n => if n = 0 then 0 else 1) = E 1 - 1 ∧
    (egf fun n => ((orbiti n).card : ℚ)) = (E 1 - 1) ^ 2 := by
  have h1 : (egf fun n => if n = 0 then 0 else 1) = E 1 - 1 := by
    ext n
    rw [map_sub, E, egf_k, egf_k, coeff_one]
    rcases n with _ | n <;> simp
  refine ⟨h1, ?_⟩
  ext n
  have : (E 1 - 1) ^ 2 = E 2 - E 1 - E 1 + 1 := by linear_combination Ee.1
  rw [this, map_add, map_sub, map_sub, E, E, egf_k, egf_k, egf_k, coeff_one]
  rcases n with _ | n
  · rw [show (orbiti 0).card = 0 by decide]; norm_num
  · rw [st_orbiti _ (by omega), Nat.cast_sub (by rw [pow_succ]; have := Nat.one_le_two_pow (n := n); omega)]
    push_cast
    ring

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-4-orbita
besedilo: »Na eno orbito gre $k \ge 1$ satelitov na en način, zato $\frac{x}{1!} + \frac{x^2}{2!} + \dots = e^x - 1$.« -/
theorem primer4_orbita : ∀ n, coeff (R := ℚ) n (E 1 - 1) = if 1 ≤ n then 1 / (n ! : ℚ) else 0 := by
  intro n
  rw [← primer4_formula.1, egf_k]
  rcases n with _ | n <;> simp

/-- Primer 4, korak 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-4-kvadrat
besedilo: »Sateliti so označeni, torej množimo: $(e^x - 1)^2 = e^{2x} - 2e^x + 1$.« -/
theorem primer4_kvadrat : (E 1 - 1) ^ 2 = E 2 - 2 * E 1 + 1 := by linear_combination Ee.1

/-- Primer 4, odgovor.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#primer-4
besedilo: »$a_n = 2^n - 2$ za $n \ge 1$, torej $a_5 = 32 - 2 = 30$. Vsak satelit izbere orbito ($2^5$), odštejemo dve razporeditvi s prazno orbito.« -/
theorem primer4 : (∀ n, 1 ≤ n → (orbiti n).card = 2 ^ n - 2) ∧ 2 ^ 5 = 32 ∧ (orbiti 5).card = 32 - 2 ∧ 32 - 2 = 30 :=
  ⟨st_orbiti, by norm_num, by rw [st_orbiti 5 (by norm_num)]; norm_num, by norm_num⟩

example := primer4.1 5 (by norm_num)

/-! ## Pogoste napake -/

/-- Navadni produkt pri n = 3 da 8 + 2 = 10 namesto 14.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#napaka-navadna
besedilo: »**Navadna funkcija pri označenih objektih.** »Kodo sestavim iz A-dela in ostanka, torej zmnožim navadni funkciji.« Tako dobiš $\sum a_k b_{n-k}$ in šteješ le, *koliko* je A, ne *kje* so. Za $n = 3$ in sodo mnogo A dobiš $8 + 2 = 10$ namesto $14$. Popravek: če so mesta ali objekti razločljivi, množi eksponentne funkcije.« -/
theorem napaka_navadna : coeff (R := ℚ) 3 ((mk fun n => if Even n then (1 : ℚ) else 0) * mk fun n => 2 ^ n) = 8 + 2 ∧
    (8 : ℚ) + 2 = 10 ∧ (sodeA 3).card = 14 := by
  refine ⟨?_, by norm_num, by decide +kernel⟩
  rw [konvolucija, coeff_mk]
  simp [sum_range_succ, show ¬ Even 3 by decide]
  norm_num

/-- Koeficient brez faktorja n! ni število objektov; že pri n = 3 ni celo število.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#napaka-fakulteta
besedilo: »**Pozabljen $n!$.** Koeficient pri $x^n$ v $\frac{e^{3x}+e^x}{2}$ je $\frac{3^n+1}{2\,n!}$, kar v splošnem ni niti celo število. Popravek: $a_n = n! \cdot [x^n]$. Če dobiš ulomek, kjer šteješ, si pozabil fakulteto.« -/
theorem napaka_fakulteta (n : ℕ) : coeff (R := ℚ) n ((1 / 2 : ℚ) • (E 3 + E 1)) = (3 ^ n + 1) / (2 * n !) ∧
    (¬ ∃ z : ℤ, coeff (R := ℚ) 3 ((1 / 2 : ℚ) • (E 3 + E 1)) = z) ∧ ∀ a : ℕ → ℚ, a n = n ! * coeff (R := ℚ) n (egf a) := by
  have h : ∀ n, coeff (R := ℚ) n ((1 / 2 : ℚ) • (E 3 + E 1)) = (3 ^ n + 1) / (2 * n !) := fun n => by
    rw [coeff_smul, map_add, E, E, egf_k, egf_k, smul_eq_mul, one_pow]
    have := fz n
    field_simp
  refine ⟨h n, fun ⟨z, hz⟩ => ?_, fun a => (eksponentna a n).2⟩
  rw [h, show ((3 : ℚ) ^ 3 + 1) / (2 * (3)!) = 7 / 3 by norm_num [Nat.factorial]] at hz
  have : (7 : ℚ) = 3 * z := by linarith
  have : (7 : ℤ) = 3 * z := by exact_mod_cast this
  omega

/-- Napačen imenovalec.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#napaka-imenovalec
besedilo: »**Napačen imenovalec pri Catalanu.** $\frac{1}{n}\binom{2n}{n}$ da za $n = 6$ vrednost $154$ namesto $132$. Popravek: imenovalec je $n+1$; preveri na $C_1 = 1$.« -/
theorem napaka_imenovalec : (1 / 6 : ℚ) * Nat.choose 12 6 = 154 ∧ catalan 6 = 132 ∧ catalan 1 = 1 ∧
    (1 / (1 + 1) : ℚ) * Nat.choose (2 * 1) 1 = 1 := by
  refine ⟨?_, cv.2.2.1, catalan_one, by norm_num⟩
  rw [show Nat.choose 12 6 = 924 by decide +kernel]; norm_num

/-- Zamik indeksov: vsota do n bi pri n = 1 dala 2C₁, kar ni C₁.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#napaka-indeksi
besedilo: »**Zamik indeksov.** $C_n = \sum_{k=0}^{n} C_k C_{n-k}$ je napačno: dodani par G…D porabi en par, zato dela skupaj nosita $n-1$ parov. Napačna formula da $C_1 = 2C_1$, kar je nesmisel.« -/
theorem napaka_indeksi : ∑ k ∈ range (1 + 1), catalan k * catalan (1 - k) = 2 * catalan 1 ∧ catalan 1 ≠ 2 * catalan 1 ∧
    ∀ n, 1 ≤ n → catalan n = ∑ k ∈ range n, catalan k * catalan (n - 1 - k) :=
  ⟨by simp [sum_range_succ], by simp, rekurzija.1⟩

example := napaka_indeksi.2.2 1 le_rfl

/-- Plus pred korenom ne da potenčne vrste.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#napaka-plus
besedilo: »**Plus pred korenom.** Rešitev $\frac{1+\sqrt{1-4x}}{2x}$ pri $x = 0$ eksplodira, zato ni rodovna funkcija zaporedja.« -/
theorem napaka_plus : coeff (R := ℚ) 0 (1 + koren) ≠ 0 ∧ ¬ ∃ F : ℚ⟦X⟧, 2 * X * F = 1 + koren :=
  ⟨by rw [predznak_korena.1]; norm_num, predznak_korena.2.1⟩

/-! ## Povzetek -/

/-- Povzetek 1.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#povzetek-navadna
besedilo: »Navadna rodovna funkcija $\sum a_n x^n$: produkt je konvolucija $\sum a_k b_{n-k}$, za neoznačene objekte.« -/
theorem povzetek_navadna (a b : ℕ → ℚ) (n : ℕ) : coeff (R := ℚ) n (mk a) = a n ∧
    coeff (R := ℚ) n (mk a * mk b) = ∑ k ∈ range (n + 1), a k * b (n - k) := ⟨coeff_mk n a, (tabela_produkt a b n).1⟩

/-- Povzetek 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#povzetek-eksponentna
besedilo: »Eksponentna rodovna funkcija $\sum a_n \frac{x^n}{n!}$: produkt je binomska konvolucija $\sum \binom{n}{k} a_k b_{n-k}$, za označene objekte (kode, razporeditve).« -/
theorem povzetek_eksponentna (a b : ℕ → ℚ) :
    egf a * egf b = egf fun n => ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) := egf_mul a b

/-- Povzetek 3: gradniki.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#povzetek-gradniki
besedilo: »Gradniki: $e^x$ (poljubno mnogo), $\cosh x$ (sodo), $\sinh x$ (liho), $e^x - 1$ (vsaj en); $a_n = n! \cdot [x^n]$.« -/
theorem povzetek_gradniki (a : ℕ → ℚ) (n : ℕ) : n ! * coeff (R := ℚ) n (E 1) = 1 ∧ n ! * coeff (R := ℚ) n ch = (if Even n then 1 else 0) ∧
    n ! * coeff (R := ℚ) n sh = (if Even n then 0 else 1) ∧ n ! * coeff (R := ℚ) n (E 1 - 1) = (if 1 ≤ n then 1 else 0) ∧
    a n = n ! * coeff (R := ℚ) n (egf a) := by
  have h := primer2_formula a n
  refine ⟨h.2.2.1, h.1, h.2.1, ?_, h.2.2.2⟩
  rw [primer4_orbita]
  have := fz n
  split_ifs
  · field_simp
  · simp

/-- Povzetek 4: Catalanova števila.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#povzetek-catalan
besedilo: »Catalanova števila: $C_0 = 1$, $C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$, $C(x) = \frac{1-\sqrt{1-4x}}{2x}$, $C_n = \frac{1}{n+1}\binom{2n}{n}$.« -/
theorem povzetek_catalan : catalan 0 = 1 ∧ (∀ n, 1 ≤ n → catalan n = ∑ k ∈ range n, catalan k * catalan (n - 1 - k)) ∧
    2 * X * Cv = 1 - koren ∧ koren ^ 2 = 1 - 4 * X ∧ ∀ n : ℕ, (catalan n : ℚ) = 1 / (n + 1) * (2 * n).choose n :=
  ⟨catalan_zero, rekurzija.1, zakljucena_c.1, koren_en.1, zakljucena_oblika⟩

example := povzetek_catalan.2.1 1 le_rfl

/-! ## Naloga 1 -/

/-- Kvadrat cosh x, krat 4.
pomozno -/
theorem ch_kv : 4 * ch ^ 2 = E 2 + 2 + E (-2) := by
  have : 4 * ch ^ 2 = (2 * ch) ^ 2 := by ring
  rw [this, ch2]
  linear_combination Ee.1 + 2 * Ee.2.2.2.1 + Ee.2.2.2.2.1

/-- Produkt vrst, krat 4.
pomozno -/
theorem nal_pr : 4 * (ch ^ 2 * (E 1 - 1) * E 1) = E 4 - E 3 + 2 * E 2 - 2 * E 1 + 1 - E (-1) := by
  linear_combination (E 1 - 1) * E 1 * ch_kv + (E 2 + 2 + E (-2)) * Ee.1 + Ee.2.2.2.2.2.2.1 - Ee.2.1 + Ee.2.2.2.2.2.2.2.1 -
    Ee.2.2.2.2.2.2.2.2

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-rodovna
besedilo: »Mesta v kodi so razločljiva, zato množimo eksponentne funkcije: A in B vsak $\cosh x$, C da $e^x - 1$, D da $e^x$. Torej $\hat A(x) = \cosh^2 x \cdot (e^x - 1) \cdot e^x$.« -/
theorem naloga1_rodovna : (egf fun n => ((kodeABC n).card : ℚ)) = ch ^ 2 * (E 1 - 1) * E 1 := by
  rw [del 4 (by norm_num) (ch ^ 2 * (E 1 - 1) * E 1) _ (by exact_mod_cast nal_pr)]
  ext n
  rw [egf_k, coeff_smul, map_sub, map_add, map_sub, map_add, map_sub, ← E_zero, two_mul, two_mul, map_add, map_add]
  simp only [E, egf_k, smul_eq_mul]
  have hf := fz n
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [show (kodeABC 0).card = 0 by decide]; norm_num
  · have h : (4 * (kodeABC n).card : ℚ) = 4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n := by exact_mod_cast st_kodeABC n hn
    rw [zero_pow (by omega), show ((kodeABC n).card : ℚ) = (4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n) / 4 by linarith]
    push_cast
    ring

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-kvadrat
besedilo: »Kvadrat: $\cosh^2 x = \frac{(e^x + e^{-x})^2}{4} = \frac{e^{2x} + 2 + e^{-2x}}{4}$.« -/
theorem naloga1_kvadrat : ch ^ 2 = (1 / 4 : ℚ) • (E 1 + E (-1)) ^ 2 ∧ (E 1 + E (-1)) ^ 2 = E 2 + 2 + E (-2) := by
  refine ⟨del 4 (by norm_num) _ _ (by rw [← ch2]; push_cast; ring), ?_⟩
  rw [← ch2, ← ch_kv]; ring

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-zadnja
besedilo: »Zadnja faktorja: $(e^x - 1)\,e^x = e^{2x} - e^x$.« -/
theorem naloga1_zadnja : (E 1 - 1) * E 1 = E 2 - E 1 := by linear_combination Ee.1

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-zmnozek
besedilo: »Zmnožimo člen za členom: $\hat A(x) = \frac{e^{4x} - e^{3x} + 2e^{2x} - 2e^{x} + 1 - e^{-x}}{4}$.« -/
theorem naloga1_zmnozek : ch ^ 2 * (E 1 - 1) * E 1 = (1 / 4 : ℚ) • (E 4 - E 3 + 2 * E 2 - 2 * E 1 + 1 - E (-1)) :=
  del 4 (by norm_num) _ _ (by exact_mod_cast nal_pr)

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-an
besedilo: »Ker $e^{cx}$ prispeva $c^n$, konstanta $1$ pa le k členu $n = 0$, je za $n \ge 1$: $a_n = \frac{4^n - 3^n + 2^{n+1} - 2 - (-1)^n}{4}$.« -/
theorem naloga1_an (n : ℕ) (hn : 1 ≤ n) : ((kodeABC n).card : ℚ) = (4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n) / 4 ∧
    coeff (R := ℚ) n (1 : ℚ⟦X⟧) = 0 ∧ coeff (R := ℚ) 0 (1 : ℚ⟦X⟧) = 1 := by
  have h : (4 * (kodeABC n).card : ℚ) = 4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n := by exact_mod_cast st_kodeABC n hn
  exact ⟨by linarith, by rw [coeff_one, ite_eq_right (by omega)], by simp⟩

example := naloga1_an 6 (by norm_num)

/-- Naloga 1, korak 6: pri n = 1 edina koda C, pri n = 2 kode CC, CD, DC.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-kontrola
besedilo: »Kontrola pri $n = 1$: $\frac{4 - 3 + 4 - 2 + 1}{4} = 1$, edina koda je »C«. Pri $n = 2$: $\frac{16 - 9 + 8 - 2 - 1}{4} = 3$, kode so CC, CD in DC.« -/
theorem naloga1_kontrola : ((4 : ℤ) - 3 + 4 - 2 + 1) / 4 = 1 ∧ kodeABC 1 = {![2]} ∧ ((16 : ℤ) - 9 + 8 - 2 - 1) / 4 = 3 ∧
    kodeABC 2 = {![2, 2], ![2, 3], ![3, 2]} := by decide +kernel

/-- Naloga 1, korak 7.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1-n6
besedilo: »Za $n = 6$: $\frac{4096 - 729 + 128 - 2 - 1}{4} = \frac{3492}{4} = 873$.« -/
theorem naloga1_n6 : (4 : ℤ) ^ 6 = 4096 ∧ (3 : ℤ) ^ 6 = 729 ∧ (2 : ℤ) ^ 7 = 128 ∧ (4096 : ℤ) - 729 + 128 - 2 - 1 = 3492 ∧
    (3492 : ℤ) / 4 = 873 ∧ 4 * 873 = 3492 ∧ (kodeABC 6).card = 873 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  have := st_kodeABC 6 (by norm_num)
  norm_num at this
  omega

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-1
besedilo: »Odgovor: $\hat A(x) = \cosh^2 x\,(e^x - 1)\,e^x$, $a_n = \frac{4^n - 3^n + 2^{n+1} - 2 - (-1)^n}{4}$ za $n \ge 1$ in $a_6 = 873$.« -/
theorem naloga1 : (egf fun n => ((kodeABC n).card : ℚ)) = ch ^ 2 * (E 1 - 1) * E 1 ∧
    (∀ n, 1 ≤ n → ((kodeABC n).card : ℚ) = (4 ^ n - 3 ^ n + 2 ^ (n + 1) - 2 - (-1) ^ n) / 4) ∧ (kodeABC 6).card = 873 :=
  ⟨naloga1_rodovna, fun n hn => (naloga1_an n hn).1, naloga1_n6.2.2.2.2.2.2⟩

example := naloga1.2.1 6 (by norm_num)

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1: dva vmesna dotika razrežeta pot dolžine 12 na tri neprazne kose.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2-n
besedilo: »Dolžina poti je $2n = 12$, torej $n = 6$.« -/
theorem naloga2_n : ∀ n : ℕ, 2 * n = 12 ↔ n = 6 := fun n => by omega

/-- Koeficienti C(x)².
pomozno -/
theorem kv_koef (m : ℕ) : coeff (R := ℚ) m (Cv ^ 2) = catalan (m + 1) := by
  have h := congrArg (coeff (R := ℚ) (m + 1)) enacba_c.1
  rw [map_add, coeff_succ_X_mul, coeff_one, ite_eq_right (Nat.succ_ne_zero m), zero_add] at h
  rw [← h, Cv, coeff_mk]

/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2-kvadrat
besedilo: »Iz $C(x) = 1 + x\,C(x)^2$ sledi $C(x)^2 = \frac{C(x) - 1}{x}$, zato je koeficient pri $x^m$ v $C(x)^2$ enak $C_{m+1}$: $1, 2, 5, 14$ za $m = 0, 1, 2, 3$.« -/
theorem naloga2_kvadrat : X * Cv ^ 2 = Cv - 1 ∧ (∀ m, coeff (R := ℚ) m (Cv ^ 2) = catalan (m + 1)) ∧
    (List.range 4).map (fun m => catalan (m + 1)) = [1, 2, 5, 14] :=
  ⟨by linear_combination -enacba_c.1, kv_koef, by simp [List.range_succ, cv, catalan_two, catalan_three]⟩

/-- Naloga 2, korak 5.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2-konvolucija
besedilo: »$C(x)^3 = C(x) \cdot C(x)^2$, zato je koeficient pri $x^3$ konvolucija: $C_0 \cdot 14 + C_1 \cdot 5 + C_2 \cdot 2 + C_3 \cdot 1$.« -/
theorem naloga2_konvolucija : Cv ^ 3 = Cv * Cv ^ 2 ∧
    coeff (R := ℚ) 3 (Cv ^ 3) = catalan 0 * 14 + catalan 1 * 5 + catalan 2 * 2 + catalan 3 * 1 := by
  refine ⟨by ring, ?_⟩
  rw [pow_succ', coeff_mul, Nat.sum_antidiagonal_eq_sum_range_succ fun i j => coeff (R := ℚ) i Cv * coeff (R := ℚ) j (Cv ^ 2)]
  simp only [kv_koef, sum_range_succ, range_zero, sum_empty]
  simp [Cv, cv, catalan_two, catalan_three]

/-- Naloga 2, korak 6.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2-racun
besedilo: »Izračun: $1 \cdot 14 + 1 \cdot 5 + 2 \cdot 2 + 5 \cdot 1 = 28$.« -/
theorem naloga2_racun : 1 * 14 + 1 * 5 + 2 * 2 + 5 * 1 = 28 ∧ coeff (R := ℚ) 3 (Cv ^ 3) = 28 :=
  ⟨by norm_num, by rw [naloga2_konvolucija.2]; norm_num [catalan_two, catalan_three]⟩

/-- Naloga 2, odgovor: višina 0 nastopi štirikrat (začetek, konec in dva dotika).
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2
besedilo: »Odgovor: takih profilov je $28$ (od vseh $C_6 = 132$).« -/
theorem naloga2 : ((leti 6).filter fun l => (visine 0 l).count 0 == 4).length = 28 ∧ (leti 6).length = 132 ∧
    catalan 6 = 132 := ⟨by decide +kernel, by decide +kernel, cv.2.2.1⟩

/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-2-funkcija
besedilo: »je rodovna funkcija iskanih poti $\big(x\,C(x)\big)^3 = x^3 C(x)^3$. Iščemo koeficient pri $x^6$, to je koeficient pri $x^3$ v $C(x)^3$.« -/
theorem naloga2_funkcija : (X * Cv) ^ 3 = X ^ 3 * Cv ^ 3 ∧ coeff (R := ℚ) 6 ((X * Cv) ^ 3) = coeff (R := ℚ) 3 (Cv ^ 3) ∧
    (((leti 6).filter fun l => (visine 0 l).count 0 == 4).length : ℚ) = coeff (R := ℚ) 6 ((X * Cv) ^ 3) := by
  have h : coeff (R := ℚ) 6 ((X * Cv) ^ 3) = coeff (R := ℚ) 3 (Cv ^ 3) := by rw [mul_pow, show 6 = 3 + 3 by rfl, coeff_X_pow_mul]
  refine ⟨mul_pow _ _ _, h, ?_⟩
  rw [h, naloga2_racun.2, naloga2.1]; norm_num

/-! ## Naloga 3 -/

/-- Naloga 3, definicija.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3-definicija
besedilo: »Definicija: eksponentna rodovna funkcija zaporedja $(a_n)_{n \ge 0}$ je formalna potenčna vrsta $\hat A(x) = \sum_{n \ge 0} a_n \frac{x^n}{n!}$. Člen $a_n$ je $n!$-kratnik koeficienta pri $x^n$.« -/
theorem naloga3_definicija (a : ℕ → ℚ) (n : ℕ) : coeff (R := ℚ) n (egf a) = a n / n ! ∧ a n = n ! * coeff (R := ℚ) n (egf a) := eksponentna a n

/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3-produkt
besedilo: »Produkt: $\hat A(x)\hat B(x) = \sum_{k \ge 0}\sum_{m \ge 0} a_k b_m \frac{x^{k+m}}{k!\,m!}$. Zberemo člene s $k + m = n$: koeficient pri $x^n$ je $\sum_{k=0}^{n} \frac{a_k b_{n-k}}{k!\,(n-k)!}$.« -/
theorem naloga3_produkt (a b : ℕ → ℚ) (n : ℕ) :
    coeff (R := ℚ) n (egf a * egf b) = ∑ q ∈ antidiagonal n, a q.1 * b q.2 / (q.1 ! * q.2 !) ∧
    coeff (R := ℚ) n (egf a * egf b) = ∑ k ∈ range (n + 1), a k * b (n - k) / (k ! * (n - k)!) := by
  have h : coeff (R := ℚ) n (egf a * egf b) = ∑ q ∈ antidiagonal n, a q.1 * b q.2 / (q.1 ! * q.2 !) := by
    rw [coeff_mul]
    exact sum_congr rfl fun q _ => by rw [egf_k, egf_k, div_mul_div_comm]
  exact ⟨h, h.trans (Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => a i * b j / ((i ! : ℚ) * j !)) n)⟩

/-- Naloga 3, korak 3.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3-konvolucija
besedilo: »Da dobimo koeficient pri $\frac{x^n}{n!}$, pomnožimo z $n!$: $c_n = \sum_{k=0}^{n} \frac{n!}{k!\,(n-k)!}\, a_k b_{n-k} = \sum_{k=0}^{n} \binom{n}{k} a_k b_{n-k}$. Torej je $\hat A(x)\hat B(x)$ eksponentna rodovna funkcija zaporedja $(c_n)$.« -/
theorem naloga3_konvolucija (a b c : ℕ → ℚ)
    (hc : ∀ n, c n = ∑ k ∈ range (n + 1), (n ! : ℚ) / (k ! * (n - k)!) * a k * b (n - k)) :
    (∀ n, c n = ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k)) ∧ egf a * egf b = egf c := by
  have h : ∀ n, c n = ∑ k ∈ range (n + 1), (n.choose k : ℚ) * a k * b (n - k) := fun n =>
    (hc n).trans (binomska_konvolucija a b n).2
  exact ⟨h, by rw [egf_mul, egf_inj]; exact fun n => (h n).symm⟩

example := naloga3_konvolucija (fun _ => 0) (fun _ => 0) (fun _ => 0) (by simp)

/-- Naloga 3, korak 4: urejeni pari struktur na razbitju n oznak na dva dela.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3-pomen
besedilo: »strukturo na $n$ oznakah sestavimo tako, da izberemo, katerih $k$ oznak dobi prvi del ($\binom{n}{k}$ načinov), na njih zgradimo strukturo prve vrste ($a_k$ načinov), na preostalih $n - k$ oznakah pa strukturo druge vrste ($b_{n-k}$ načinov). Seštejemo po vseh $k$.« -/
theorem naloga3_pomen (n : ℕ) (a b : ℕ → ℕ) :
    Fintype.card (Σ S : Finset (Fin n), Fin (a S.card) × Fin (b (n - S.card))) =
      ∑ k ∈ range (n + 1), n.choose k * a k * b (n - k) := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_prod, Fintype.card_fin]
  rw [← powerset_univ, sum_powerset_apply_card (fun k => a k * b (n - k))]
  simp [mul_assoc]

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3-uporaba
besedilo: »Uporaba: za $a_n = b_n = 1$ je $\hat A(x) = \hat B(x) = e^x$. Produkt je $e^x \cdot e^x = e^{2x} = \sum_{n \ge 0} 2^n \frac{x^n}{n!}$, po formuli iz koraka 3 pa je njegov koeficient $c_n = \sum_{k=0}^{n} \binom{n}{k}$.« -/
theorem naloga3_uporaba : (egf fun _ => 1) = E 1 ∧ E 1 * E 1 = E 2 ∧ E 2 = (egf fun n => 2 ^ n) ∧
    ∀ n, n ! * coeff (R := ℚ) n (E 1 * E 1) = ∑ k ∈ range (n + 1), (n.choose k : ℚ) := by
  refine ⟨tabela_enice.2.1, Ee.1, rfl, fun n => ?_⟩
  rw [← tabela_enice.2.1, (tabela_produkt _ _ n).2]
  simp

/-- Naloga 3, korak 6.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#naloga-3
besedilo: »Dve formalni potenčni vrsti sta enaki natanko tedaj, ko se ujemata v vseh koeficientih, zato $\sum_{k=0}^{n} \binom{n}{k} = 2^n$. Kombinatorično: vsaka od $n$ oznak gre v prvi ali v drugi del.« -/
theorem naloga3 (n : ℕ) : (∀ F H : ℚ⟦X⟧, F = H ↔ ∀ n, coeff (R := ℚ) n F = coeff (R := ℚ) n H) ∧
    ∑ k ∈ range (n + 1), n.choose k = 2 ^ n ∧ Fintype.card (Fin n → Fin 2) = 2 ^ n :=
  ⟨fun _ _ => PowerSeries.ext_iff, Nat.sum_range_choose n, by simp⟩

/-! ## Druge razlage -/

/-- Razbitje poti GDGGDD: prvi vrnitvi sledi GGDD, P₁ je prazen.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#slika-razbitje
besedilo: »Tu je $P_1$ prazen, $P_2$ pa je GGDD.« -/
theorem slika_razbitje (p : DyckWord) (h : p.toList = [.U, .D, .U, .U, .D, .D]) :
    ∀ a b : DyckWord, a.nest + b = p → a.toList = [] ∧ b.toList = [.U, .U, .D, .D] := by
  intro a b hab
  let q : DyckWord := DyckWord.nest (DyckWord.nest 0)
  have hq : (0 : DyckWord).nest + q = p := by ext1; rw [h]; rfl
  have hp : p ≠ 0 := by rw [← DyckWord.toList_ne_nil, h]; simp
  have h1 := (prva_vrnitev p hp).1.unique (y₁ := (a, b)) (y₂ := (0, q)) hab hq
  rw [Prod.mk.injEq] at h1
  rw [h1.1, h1.2]
  exact ⟨rfl, rfl⟩

example := slika_razbitje ((0 : DyckWord).nest + DyckWord.nest (DyckWord.nest 0)) rfl 0 _ rfl

/-- Diagonale m-kotnika z oglišči 0, …, m − 1. -/
@[expose] def diagonale (m : ℕ) : Finset (ℕ × ℕ) :=
  (range m ×ˢ range m).filter fun p => p.1 + 1 < p.2 ∧ ¬ (p.1 = 0 ∧ p.2 = m - 1)
/-- Triangulacije: m − 3 nesekajočih se diagonal. -/
@[expose] def triangulacije (m : ℕ) : Finset (Finset (ℕ × ℕ)) :=
  (powersetCard (m - 3) (diagonale m)).filter fun S => ∀ p ∈ S, ∀ q ∈ S, krizaSe p q = false

/-- Petkotnik ima 5 triangulacij, po eno za vsako oglišče (obe diagonali iz njega), šestkotnik 14.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#triangulacije
besedilo: »Petkotnik ima $C_3 = 5$ triangulacij: izberi oglišče, iz katerega potegneš obe diagonali. Vsako od petih oglišč da eno. Pri šestkotniku jih je že $14$« -/
theorem triangulacije_5_6 : (triangulacije 5).card = 5 ∧ catalan 3 = 5 ∧
    triangulacije 5 = (range 5).image (fun v => (diagonale 5).filter fun p => p.1 = v ∨ p.2 = v) ∧
    (triangulacije 6).card = 14 := ⟨by decide +kernel, catalan_three, by decide +kernel, by decide +kernel⟩

/-- Sklad: true potisne naslednji element, false vzame vrhnjega na izhod. -/
@[expose] def izhod : List Bool → ℕ → List ℕ → List ℕ
  | true :: l, k, s => izhod l (k + 1) (k :: s)
  | false :: l, k, a :: s => a :: izhod l k s
  | _, _, _ => []

/-- S skladom pri treh elementih dobimo pet od šestih vrstnih redov, le 3, 1, 2 ne; dreves z n vozlišči je Cₙ, C₁₀ = 16796.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#sklad
besedilo: »pri treh elementih pet od šestih, le $3, 1, 2$ ni dosegljiv. Ista števila štejejo dvojiška drevesa z $n$ vozlišči, torej možna razčlenitvena drevesa izraza z $n$ operatorji: pri $n = 10$ jih mora razčlenjevalnik razločiti že $16\,796$.« -/
theorem sklad : ((leti 3).map fun l => izhod l 1 []).toFinset = ([1, 2, 3].permutations'.toFinset).erase [3, 1, 2] ∧
    ((leti 3).map fun l => izhod l 1 []).toFinset.card = 5 ∧ [1, 2, 3].permutations'.toFinset.card = 6 ∧
    (∀ n, (BinaryTree.treesOfNumNodesEq n).card = catalan n) ∧ catalan 10 = 16796 :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, BinaryTree.treesOfNumNodesEq_card_eq_catalan, cv.2.2.2.2⟩

/-- Prepletanja: izberemo mesta prvega procesa.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#prepletanje
besedilo: »že dva procesa s po $10$ koraki imata $\binom{20}{10} = 184\,756$ prepletanj« -/
theorem prepletanje : (∀ n k, (powersetCard k (univ : Finset (Fin n))).card = n.choose k) ∧ Nat.choose 20 10 = 184756 :=
  ⟨fun n k => by simp, by decide +kernel⟩

/-- Posplošeni binomski koeficient (1/2 nad n). -/
@[expose] def pol (n : ℕ) : ℚ := (∏ i ∈ range n, (1 / 2 - (i : ℚ))) / n !

/-- Zaprta oblika (1/2 nad m + 1).
pomozno -/
theorem pol_zaprta (m : ℕ) : pol (m + 1) = (-1) ^ m / (2 ^ (2 * m + 1) * (m + 1)) * m.centralBinom := by
  induction m with
  | zero => norm_num [pol]
  | succ m ih =>
    have h1 : pol (m + 1 + 1) = pol (m + 1) * (1 / 2 - (m + 1)) / (m + 2) := by
      unfold pol
      rw [prod_range_succ _ (m + 1), Nat.factorial_succ (m + 1)]
      have := fz (m + 1)
      push_cast
      field_simp
      ring
    have h2 : ((m + 1) * (m + 1).centralBinom : ℚ) = 2 * (2 * m + 1) * m.centralBinom := by
      exact_mod_cast Nat.succ_mul_centralBinom_succ m
    have h3 : ((m + 1).centralBinom : ℚ) = 2 * (2 * m + 1) * m.centralBinom / (m + 1) := by
      rw [← h2]; field_simp
    rw [h1, ih, h3]
    push_cast
    rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 2 by ring, pow_add 2, pow_succ (-1 : ℚ)]
    field_simp
    ring

/-- Koeficienti korena.
pomozno -/
theorem koren_koef (m : ℕ) : coeff (R := ℚ) (m + 1) koren = -2 / (m + 1) * m.centralBinom := by
  have h : ((m + 1) * catalan m : ℚ) = m.centralBinom := by exact_mod_cast succ_mul_catalan_eq_centralBinom m
  rw [koren, map_sub, coeff_one, ite_eq_right (Nat.succ_ne_zero m), show 2 * X * Cv = X * (Cv + Cv) by ring, coeff_succ_X_mul,
    map_add, Cv, coeff_mk, ← h]
  field_simp
  ring

/-- Razvoj korena: √(1 − 4x) = Σ (1/2 nad n)(−4x)ⁿ in obe obliki koeficienta.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#razvoj-korena
besedilo: »Posplošeni binomski izrek da $\sqrt{1-4x} = \sum_{n \ge 0} \binom{1/2}{n}(-4x)^n$. Za $n \ge 1$ je $\binom{1/2}{n} = \frac{(-1)^{n-1}}{2^{2n-1}\,n}\binom{2n-2}{n-1}$ (v števcu $\frac12 \cdot (-\frac12) \cdots (\frac32 - n)$ izpostavi $2^{-n}$ in dopolni produkt lihih števil do fakultete), zato se koeficient poenostavi v $-\frac{2}{n}\binom{2n-2}{n-1}$. Zato je« -/
theorem razvoj_korena : koren = (mk fun n => pol n * (-4) ^ n) ∧ ∀ n : ℕ, 1 ≤ n →
    pol n = (-1) ^ (n - 1) / (2 ^ (2 * n - 1) * n) * (2 * n - 2).choose (n - 1) ∧
    pol n * (-4) ^ n = -(2 / n) * (2 * n - 2).choose (n - 1) := by
  have h : ∀ m : ℕ, pol (m + 1) * (-4) ^ (m + 1) = -(2 / (m + 1)) * m.centralBinom := fun m => by
    rw [pol_zaprta, show ((-4 : ℚ)) = (-1) * 2 ^ 2 by norm_num, mul_pow, ← pow_mul, show 2 * (m + 1) = 2 * m + 1 + 1 by ring,
      pow_succ 2 (2 * m + 1), pow_succ (-1 : ℚ)]
    have : ((-1 : ℚ) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow]; norm_num
    field_simp
    linear_combination (-(m.centralBinom : ℚ)) * this
  refine ⟨?_, fun n hn => ?_⟩
  · ext n
    rcases n with _ | m
    · rw [koren_en.2.1, coeff_mk]; norm_num [pol]
    · rw [koren_koef, coeff_mk, h]; ring
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have e : ((2 * (m + 1) - 2).choose (m + 1 - 1) : ℚ) = m.centralBinom := by
      rw [show 2 * (m + 1) - 2 = 2 * m by omega, Nat.add_sub_cancel]; rfl
    rw [e, h, pol_zaprta, show 2 * (m + 1) - 1 = 2 * m + 1 by omega, Nat.add_sub_cancel]
    push_cast
    exact ⟨rfl, rfl⟩

example := razvoj_korena.2 1 le_rfl

/-- Od korena do zaključene oblike.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#razvoj-c
besedilo: »$$\frac{1 - \sqrt{1-4x}}{2x} = \sum_{n \ge 1} \frac{1}{n}\binom{2n-2}{n-1} x^{n-1} = \sum_{m \ge 0} \frac{1}{m+1}\binom{2m}{m} x^m.$$« -/
theorem razvoj_c : (∀ n : ℕ, 1 ≤ n → coeff (R := ℚ) n (1 - koren) = 2 * (1 / n * (2 * n - 2).choose (n - 1))) ∧ 2 * X * Cv = 1 - koren ∧
    Cv = mk fun m => (1 : ℚ) / (m + 1) * (2 * m).choose m := by
  refine ⟨fun n hn => ?_, zakljucena_c.1, ?_⟩
  · rw [map_sub, coeff_one, ite_eq_right (by omega), razvoj_korena.1, coeff_mk, (razvoj_korena.2 n hn).2]
    ring
  · ext m
    rw [Cv, coeff_mk, coeff_mk, zakljucena_oblika]

example := razvoj_c.1 1 le_rfl

/-- 1/(1 − x) je inverz 1 − x v kolobarju formalnih vrst.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#inverz
besedilo: »Formalne potenčne vrste tvorijo kolobar; $\frac{1}{1-x}$ je inverz $1-x$ v tem kolobarju« -/
theorem inverz : (1 - X : ℚ⟦X⟧) * (1 - X)⁻¹ = 1 := PowerSeries.mul_inv_cancel _ (by simp)

/-! ## Preveri se -/

/-- Kviz 1.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-koeficient
besedilo: »$\hat A(x) = \sum a_n \frac{x^n}{n!}$, zato je koeficient pri $x^n$ enak $\frac{a_n}{n!}$ in $a_n = n! \cdot [x^n]$.« -/
theorem kviz_koeficient (a : ℕ → ℚ) (n : ℕ) : coeff (R := ℚ) n (egf a) = a n / n ! ∧ a n = n ! * coeff (R := ℚ) n (egf a) := eksponentna a n

/-- Kviz 1: enice.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-enice
besedilo: »To je navadna rodovna funkcija. Eksponentna za same enice je $e^x$.« -/
theorem kviz_enice : (mk fun _ => (1 : ℚ)) = (1 - X)⁻¹ ∧ (egf fun _ => 1) = PowerSeries.exp ℚ :=
  ⟨enice.2, tabela_enice.2.1.trans tabela_enice.2.2⟩

/-- Kviz 2.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-razdelitve
besedilo: »(I): $\frac{1}{(1-x)^2}$ da $n+1$ razdelitev. (II): $e^x \cdot e^x = e^{2x}$ da $2^n$ razporeditev.« -/
theorem kviz_razdelitve (n : ℕ) : coeff (R := ℚ) n (((1 - X)⁻¹ : ℚ⟦X⟧) ^ 2) = n + 1 ∧ E 1 * E 1 = E 2 ∧ n ! * coeff (R := ℚ) n (E 2) = 2 ^ n ∧
    Fintype.card (Fin n → Fin 2) = 2 ^ n :=
  ⟨(rezervoarji n).1, Ee.1, (eksponentna _ n).2.symm, by simp⟩

/-- Kviz 3: le ena rešitev enačbe je potenčna vrsta.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-resitev
besedilo: »Algebrsko obstajata obe, a le ena je potenčna vrsta s $C(0) = 1$.« -/
theorem kviz_resitev : (∃! F : ℚ⟦X⟧, F = 1 + X * F ^ 2) ∧ coeff (R := ℚ) 0 Cv = 1 ∧ ¬ ∃ F : ℚ⟦X⟧, 2 * X * F = 1 + koren :=
  ⟨⟨Cv, enacba_c.1, fun F hF => (enacba_c.2 F).mp hF⟩, predznak_korena.2.2.2.2.1, predznak_korena.2.1⟩

/-- Kviz 3: števec z minusom.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-minus
besedilo: »Z minusom je števec $1 - (1 - 2x - \dots) = 2x + \dots$, zato $C(0) = 1$.« -/
theorem kviz_minus : coeff (R := ℚ) 0 koren = 1 ∧ coeff (R := ℚ) 1 koren = -2 ∧ coeff (R := ℚ) 0 (1 - koren) = 0 ∧ coeff (R := ℚ) 1 (1 - koren) = 2 ∧
    coeff (R := ℚ) 0 Cv = 1 :=
  ⟨koren_en.2.1, by have := koren_koef 0; simpa using this, predznak_korena.2.2.1, predznak_korena.2.2.2.1,
    predznak_korena.2.2.2.2.1⟩

/-- Kviz 4: vsa zaporedja s šestimi oklepaji in šestimi zaklepaji.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-924
besedilo: »To je $\binom{12}{6}$, vsa zaporedja s šestimi »(« in šestimi »)«, tudi taka, ki »zaprejo«, preden odprejo.« -/
theorem kviz_924 : Nat.choose 12 6 = 924 ∧ (powersetCard 6 (univ : Finset (Fin 12))).card = Nat.choose 12 6 :=
  ⟨by decide +kernel, by simp⟩

/-- Kviz 4: napačen imenovalec.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-154
besedilo: »To je $\frac{1}{6}\binom{12}{6}$. Imenovalec je $n+1 = 7$, ne $n$.« -/
theorem kviz_154 : (154 : ℚ) = 1 / 6 * Nat.choose 12 6 ∧ 6 + 1 = 7 := ⟨napaka_imenovalec.1.symm, rfl⟩

/-- Kviz 4, odgovor.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-oklepaji
besedilo: »$C_6 = \frac{1}{7}\binom{12}{6} = \frac{924}{7} = 132$.« -/
theorem kviz_oklepaji : (catalan 6 : ℚ) = 1 / 7 * Nat.choose 12 6 ∧ (1 : ℚ) / 7 * Nat.choose 12 6 = 924 / 7 ∧ 924 / 7 = 132 ∧
    Fintype.card {p : DyckWord // p.semilength = 6} = 132 := by
  rw [(dyck 6).2.1, cv.2.2.1, show Nat.choose 12 6 = 924 by decide +kernel]
  norm_num

/-- Kviz 5: polovica od 27 ni celo število.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-polovica
besedilo: »Polovica od $27$ ni celo število. Sodih zaporedij je za eno več kot lihih: $\frac{27+1}{2}$.« -/
theorem kviz_polovica : (¬ ∃ k : ℕ, 2 * k = 27) ∧ (sodeA 3).card = (liheA 3).card + 1 ∧ (sodeA 3).card = (27 + 1) / 2 :=
  ⟨by omega, by decide +kernel, by decide +kernel⟩

/-- Kviz 5, odgovor.
trditev: UNI-ULFMF-WDM2/rodovne-funkcije#kviz-meritve
besedilo: »$\frac{e^{3x}+e^x}{2}$ da $\frac{3^3+1}{2} = 14$. Ročno: brez A $8$, z dvema A $3 \cdot 2 = 6$.« -/
theorem kviz_meritve : (egf fun n => ((sodeA n).card : ℚ)) = (1 / 2 : ℚ) • (E 3 + E 1) ∧ (3 ^ 3 + 1) / 2 = 14 ∧
    (sodeA 3).card = 14 ∧ (univ.filter fun f : Fin 3 → Fin 3 => st f 0 = 0).card = 8 ∧
    (univ.filter fun f : Fin 3 → Fin 3 => st f 0 = 2).card = 3 * 2 ∧ 3 * 2 = 6 :=
  ⟨uganka_resitev.2.1, by norm_num, by decide +kernel, by decide +kernel, by decide +kernel, by norm_num⟩

end Evklid.Lekcije.UNI_ULFMF_WDM2.RodovneFunkcije
